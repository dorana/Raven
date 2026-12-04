local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "itIT" then return end

local spells = {
["Tempo nella Città dei Panda Tristi - Leggero"] = {
108577,
},
["Force Summoner to Ride Vehicle"] = {
108583,
165986,
183066,
183432,
184069,
213505,
240481,
258827,
302158,
1226787,
},
["Attraversa le Rocce verso la Pozza del Riflesso Credito"] = {
108590,
},
["Parassita Corruttore"] = {
108597,
108601,
108649,
},
["Cosmetic - Fly"] = {
108599,
114243,
},
["Effetto Capriola del Panda Triste"] = {
108607,
},
["Cosmetic - Shadowstep Visual"] = {
108611,
108614,
197976,
},
["Ysera Good Dragon Soul Beam"] = {
108615,
},
["Sori Good Dragon Soul Beam"] = {
108616,
},
["Ox Cart Rope Left"] = {
108627,
108877,
111809,
115269,
120795,
},
["Rimpicciolimento del Veicolo"] = {
108628,
108641,
},
["Cosmetic - Purple Moonbeam"] = {
108642,
},
["Tira la Corda"] = {
108689,
},
["Ox Cart Rope Right"] = {
108691,
108878,
111810,
115270,
120801,
},
["Ox Cart Hay Bales"] = {
108692,
},
["See Quest Invis 19"] = {
108694,
124269,
},
["Balance Pole Visual, Short"] = {
108696,
},
["Balance Pole Exit Me Aura"] = {
108697,
},
["Balance Pole Ejection"] = {
108698,
},
["Creazione Loto Scintillante"] = {
108700,
},
["Evil Dragon Soul Beam (Deathwing)"] = {
108759,
},
["Salto dell'Aureola"] = {
108764,
108774,
},
["Time-Twisted Cosmetic Effect"] = {
108780,
},
["Distorto"] = {
108781,
},
["Evocazione: Mucchio di Canne"] = {
108786,
},
["Contraccolpo Parassitico"] = {
108787,
},
["Getta Barile"] = {
108793,
108810,
109567,
},
["Eruzione del Sangue Nero"] = {
108794,
108799,
},
["Jojo Headbash, Stack of Reeds Impact"] = {
108798,
},
["Rottura Barile"] = {
108800,
108803,
108816,
108817,
121975,
284268,
},
["Scudo di Seta"] = {
108801,
},
["Dummy Nuke Unit String ID"] = {
108802,
},
["Morte Apparente Permanente (Stordimento)"] = {
108806,
135781,
},
["Evocazione: Jojo Ciglia Dure"] = {
108808,
108830,
108845,
108857,
},
["Evil Dragon Soul Beam (Old God)"] = {
108809,
},
["Liberazione Cacciafalene"] = {
108811,
},
["Corruzione Instabile"] = {
108813,
147183,
147198,
147389,
147391,
214204,
214216,
214220,
214227,
214230,
214231,
312595,
429493,
429499,
1302756,
1302757,
1302761,
1314090,
1314091,
1314092,
1314093,
1315798,
},
["Evocazione: Creatura Vile della Seta"] = {
108815,
},
["Lacrime di Pandaria"] = {
108818,
},
["Sleeping Sleep"] = {
108821,
148789,
221098,
},
["Imbarilato"] = {
108825,
},
["Evil Dragon Soul Beam Explosion (Old God)"] = {
108826,
},
["Evocazione: Mucchio di Assi"] = {
108827,
},
["Jojo Headbash, Stack of Planks Impact"] = {
108831,
},
["Tyrygosa Image Effect"] = {
108841,
},
["Jojo Headbash, Stack of Blocks Impact"] = {
108846,
},
["Evocazione: Mucchio di Blocchi"] = {
108847,
},
["Sonno (Hozen)"] = {
108848,
},
["Trasporto - da Scalinata del Destino a Thrallmar"] = {
108849,
},
["Folata di Alamorte"] = {
108850,
},
["Dusty Explosion"] = {
108851,
152376,
184193,
},
["Evocazione: Posizione Tigre"] = {
108858,
},
["Lancio Mantra"] = {
108863,
},
["Evocazione: Mantra"] = {
108865,
},
["Calcio del Tuono"] = {
108866,
387748,
},
["Tyrygosa Intro"] = {
108867,
},
["Pozzanghera delle Rane"] = {
108870,
},
["Evocazione: Chen Triplo Malto"] = {
108871,
109483,
109507,
122969,
122974,
123010,
123066,
203737,
},
["Evocazione: Li Li"] = {
108872,
109484,
109508,
110414,
198322,
211890,
1257557,
1259854,
1285458,
1285943,
1286038,
},
["Evocazione: Pintapalta"] = {
108873,
109485,
109509,
110431,
111635,
111707,
111708,
111710,
111711,
115466,
},
["Ox Cart Invisibility"] = {
108887,
},
["Rimuovi Invisibilità Carretto con Yak"] = {
108888,
},
["Evocazione: Ashyo l'Astuto"] = {
108889,
},
["Evocazione: Kang Braccio Pruno"] = {
108890,
110110,
110111,
111678,
111681,
},
["Evocazione: Ghen-Ghen"] = {
108891,
},
["Evocazione: Lin Palmo Tenero"] = {
108892,
},
["Scelta Fazione Pandaren"] = {
108897,
},
["Credito Cure Shen-Zin Su"] = {
108898,
},
["Bastone del Maestro Shang Xi"] = {
108900,
126160,
126161,
},
["Strumento Finale"] = {
108905,
108913,
},
["Generic Guardian Aura"] = {
108907,
132021,
},
["Entrata nella Fossa"] = {
108919,
113212,
113213,
113216,
113219,
113224,
113227,
113228,
},
["Uscita dalla Fossa"] = {
108923,
113246,
213414,
},
["Evocazione: Immagine di Tyrygosa"] = {
108924,
},
["Attivatore Teletrasporto"] = {
108925,
131975,
},
["Blackout into Healed Phase"] = {
108926,
},
["Blackout into Healed Phase Timer Aura"] = {
108927,
},
["Teleport Arcurion Dead"] = {
108928,
},
["Teleport Asira Dead"] = {
108929,
},
["Teletrasporto Benedictus"] = {
108930,
},
["Evocazione: Yak, Relitto della Falcianubi > Tempio"] = {
108932,
},
["Evocazione: Carretto con Yak, Relitto della Falcianubi > Tempio"] = {
108933,
},
["Tuffo del Falco nella Terra"] = {
108935,
108955,
108971,
},
["Calcio Volante d'Ombra"] = {
108936,
108943,
108944,
},
["Colpo del Cucciolo di Elefante che fa il Bagno"] = {
108937,
108938,
},
["Fossa di Lunacupa"] = {
108941,
},
["Baluardo Angelico"] = {
108945,
114214,
114216,
},
["Piedi della Furia"] = {
108957,
108958,
},
["Transizione del Vuoto"] = {
108968,
118594,
134977,
},
["Evasione con Irruzione"] = {
108969,
},
["Summon Cosmetic Tentacle"] = {
108970,
},
["Modifica Livello Equipaggiamento (Solo PTR)"] = {
108972,
},
["Alterazione Temporale"] = {
108978,
110909,
127140,
342245,
342246,
342247,
347402,
348245,
348432,
348490,
},
["Evocazione: Spirito dell'Aria"] = {
108985,
},
["Evocazione: Fahrad"] = {
108987,
109913,
},
["Evocazione: Mostrasz"] = {
108988,
},
["Summon Controller Bunny"] = {
108989,
208954,
261576,
},
["Evocazione: Irathion"] = {
108990,
109914,
126714,
140019,
141646,
141745,
141809,
141860,
142122,
142652,
147214,
307524,
376347,
376351,
},
["Summon Cutscene Vehicle"] = {
108991,
109916,
110990,
},
["Summon Player Stunt Double"] = {
108993,
109915,
},
["See Fahrad on Balcony"] = {
109004,
},
["Faceless Reset"] = {
109016,
},
["Evocazione: Kohcrom"] = {
109017,
},
["See Fahrad in Map Room"] = {
109018,
},
["Sbarramento di Seta"] = {
109019,
},
["See Wrathion in Map Room"] = {
109020,
},
["Distruzione della Vita"] = {
109048,
},
["Doccia di Gelso"] = {
109058,
},
["Arco dei Pandaren \"Sono una Ragazza\""] = {
109060,
},
["Temporarily Hide Wrathion"] = {
109065,
},
["Minidrago dei Pandaren"] = {
109078,
131411,
},
["Prendilo!"] = {
109081,
},
["Sangue Coagulante"] = {
109082,
109087,
109089,
109091,
109102,
463730,
},
["Lotta tra Ubriachi"] = {
109084,
},
["Mirino Fatale di Ser Nerofumo"] = {
109085,
109086,
127115,
},
["Becco Affilato"] = {
109088,
117457,
167614,
278139,
464817,
},
["Fan the Flames: Throw Wood"] = {
109090,
},
["Mirino Speculare"] = {
109092,
109093,
127116,
},
["Barile di Polvere da Sparo del Mastro di Chiavi"] = {
109094,
127124,
},
["Fan the Flames: Blow Air"] = {
109095,
},
["Guardian Killed - Phase Shift/Aura Update/Master Ping"] = {
109096,
},
["Razzi Acquatici"] = {
109099,
131459,
},
["Lancio dei Fuochi!"] = {
109103,
109104,
},
["Fan the Flames: Blow Air Big"] = {
109105,
},
["Fan the Flames: Credit"] = {
109107,
},
["Fan the Flames: Blow Air Bigger"] = {
109109,
},
["Zero Mana + Zero Regen + 90 Max"] = {
109121,
},
["Immagini Speculari"] = {
109126,
118220,
183731,
183734,
183740,
183780,
183885,
184268,
187043,
187044,
282046,
282047,
282049,
424198,
424208,
1264095,
},
["Time-Twisted Huntress Anim Replacement Set"] = {
109127,
},
["Bombasqualo G91"] = {
109130,
124199,
127127,
},
["Scimmia Addosso!"] = {
109134,
109136,
119451,
},
["Keg Carry"] = {
109137,
},
["Drunk Keg Carry"] = {
109138,
109139,
},
["Huo Anim Replacement"] = {
109140,
},
["Distorsione del Fato"] = {
109142,
123254,
265258,
265259,
390972,
390978,
},
["Trigger Master Shang Xi Final Escort Say"] = {
109143,
},
["Force Trigger Master Shang Xi Final Escort Say"] = {
109144,
},
["Occhio di Zazzo"] = {
109156,
109374,
},
["Infiltrarsi a Gilneas"] = {
109157,
136229,
},
["See Zazzo in Gilneas"] = {
109158,
},
["Prosciugamento d'Ombra"] = {
109177,
458853,
1264328,
},
["Sparizione Spirito di Fuoco"] = {
109178,
},
["Summon Blackhowl Stalker"] = {
109179,
},
["Campana dei Mille Sussurri"] = {
109181,
},
["Eruzione di Luce"] = {
109186,
114255,
128654,
176640,
176666,
196812,
220285,
235510,
235511,
235512,
235518,
235520,
464047,
1243852,
1246583,
1246729,
1247200,
1282416,
},
["Ultraxion Achievement Aura"] = {
109188,
},
["Cancel Zazzo's Auras"] = {
109189,
109386,
},
["Occhio di Go'rath"] = {
109190,
},
["Artiglio di Go'rath"] = {
109191,
},
["Ultraxion HP Nerf"] = {
109192,
},
["Flagello di Go'rath"] = {
109193,
},
["Ultraxion Achievement Failed"] = {
109194,
},
["Rimuovi Sangue"] = {
109195,
},
["Lancio del Tentacolo"] = {
109197,
109214,
109233,
109237,
109238,
109240,
109241,
109243,
109258,
},
["Velocità di Fuga"] = {
109215,
118922,
441301,
},
["Teleport Back Timing Aura - Victory"] = {
109235,
109385,
},
["Off Hand Weapon Equipped Credit"] = {
109239,
},
["Ritorno al Cannone!"] = {
109244,
},
["Ship Fire"] = {
109245,
},
["Presenza dell'Anima del Drago"] = {
109247,
},
["Tiro Vincolante"] = {
109248,
117405,
117526,
117553,
285290,
292451,
},
["Potere degli Aspetti"] = {
109251,
109252,
109253,
109254,
109255,
109256,
109257,
},
["Falco di Ferro"] = {
109260,
},
["Archivio"] = {
109265,
109266,
109270,
109271,
109273,
109274,
109277,
109278,
109279,
109283,
109284,
109285,
109287,
109288,
109289,
109291,
109292,
109293,
},
["Cheer Up, Yi-Mo: Summon Yi-Mo Vehicle"] = {
109267,
},
["Summon Completion Event Bunny"] = {
109275,
109309,
109658,
109676,
},
["Cheer Up, Yi-Mo: Guardian Aura"] = {
109280,
},
["Cancella Aura di Ultraxion"] = {
109281,
},
["Stretta Ghiacciata"] = {
109295,
109296,
109305,
109307,
109317,
109318,
336445,
336468,
336469,
},
["Trasformazione: Alurmi"] = {
109297,
},
["Fuga Evasiva"] = {
109298,
115928,
128405,
136634,
190062,
190067,
190073,
205551,
205552,
205553,
228722,
229076,
298922,
},
["Impatto Capriola del Panda Triste"] = {
109300,
},
["See Zazzo in Karazhan"] = {
109320,
},
["Cannone ad Acqua"] = {
109322,
467568,
467570,
1217725,
1217727,
},
["Hour of Twilight: Launch"] = {
109323,
},
["Sparizione Terra e Acqua"] = {
109324,
},
["Fiocco di Gelo"] = {
109325,
},
["Tracciatore Impresa"] = {
109326,
},
["Fuoco dello Sha"] = {
109328,
130773,
},
["Barra di Assorbimento Sangue"] = {
109329,
},
["Cheer Up, Yi-Mo: Completion Ping"] = {
109330,
},
["Cheer Up, Yi-Mo: Completion Effect"] = {
109332,
},
["Corruzione Gelata"] = {
109333,
},
["Evocazione: Bastone da Cammino"] = {
109335,
},
["Trigger Walking Stick Blossom"] = {
109336,
},
["Trappola del Fiocco di Gelo"] = {
109337,
110316,
},
["Cheer Up, Yi-Mo: Completion Aura"] = {
109338,
},
["Occhio dell'Arcano"] = {
109366,
},
["Backup Evocazione: Mago"] = {
109370,
},
["Cheer Up, Yi-Mo: Intro Transition"] = {
109375,
},
["Infiltrarsi nelle Rovine di Karazhan"] = {
109376,
136230,
},
["Rimozione dell'Anima del Drago"] = {
109377,
},
["Random Item Equip"] = {
109388,
},
["Ultraxion Intro Cosmetic"] = {
109395,
},
["Sputo di Melma"] = {
109396,
},
["Ultraxion Intro Cosmetic Lightning"] = {
109397,
109399,
109402,
109403,
109404,
109407,
109408,
109412,
},
["Portali"] = {
109400,
109401,
},
["Cosmetico Ultraxion"] = {
109414,
},
["Fuori dai Confini!"] = {
109433,
225001,
378838,
378839,
406849,
},
["Evoluzione Eventi"] = {
109438,
109439,
109451,
109452,
109453,
109498,
109499,
109500,
109501,
109502,
109503,
109660,
109661,
109662,
109663,
110946,
110952,
},
["Fuoco sul Ponte"] = {
109445,
110095,
},
["Evocazione: Serpe da Guerra"] = {
109469,
127885,
},
["Generazione Fuoco sul Ponte"] = {
109470,
},
["Affronta Hagara"] = {
109474,
},
["Anima del Drago"] = {
109475,
109707,
109726,
467861,
},
["Visuale del Maelstrom Calmo"] = {
109480,
},
["Carretto Pieno di Birra"] = {
109481,
109493,
109494,
},
["Evocazione: Carretto della Birra"] = {
109486,
109510,
},
["Guida Carretto della Birra"] = {
109495,
},
["Palma Tonante"] = {
109497,
},
["Fenditura del Dubbio"] = {
109504,
},
["Evocazione: Controllo"] = {
109506,
111185,
111254,
122988,
123272,
135246,
154454,
162109,
163925,
164040,
},
["Evocazione: Ugga-Ugga"] = {
109511,
},
["Knocking B: Phase Aura"] = {
109514,
},
["Dialogo"] = {
109518,
109519,
109520,
109521,
109522,
109523,
109524,
109644,
109645,
109646,
109647,
109648,
109652,
109653,
109675,
110440,
334620,
},
["Apertura Portale Occhio dell'Eternità"] = {
109527,
},
["Benedizione di Manto Arioso"] = {
109536,
},
["Benedizione di Sorso Dorato"] = {
109537,
},
["Benedizione di Braccio Pruno"] = {
109538,
},
["Pilastro della Tempesta"] = {
109541,
109563,
},
["Despawn Mammoth Orphan"] = {
109555,
},
["Colonne della Tempesta"] = {
109557,
},
["Bussare alla Porta"] = {
109559,
},
["Furia di Giada"] = {
109643,
},
["Giadificazione - Pronta"] = {
109651,
},
["Rumore del Motore"] = {
109654,
},
["Resurrezione della Protettrice della Vita"] = {
109655,
},
["Sparizione Maestro Shang Xi e Aggiornamento Aure"] = {
109656,
},
["Volontà di Urlotetro"] = {
109664,
},
["Return to the Temple[PH ICON]"] = {
109668,
},
["Asce del Fulmine di Hagara"] = {
109670,
},
["Asce Gelate di Hagara"] = {
109671,
},
["Blackout"] = {
109672,
},
["Affondo del Ragno"] = {
109677,
},
["Generazione del Crepuscolo"] = {
109684,
109906,
},
["Maschera del Dubbio"] = {
109705,
148365,
},
["Rabbia di Urlotetro"] = {
109706,
},
["Trigger Aspect Yell"] = {
109708,
109727,
},
["Dummy Esplosione"] = {
109738,
},
["Vincolo della Vita"] = {
109756,
},
["Cleaning House: Defeated Mudmug, Blackout"] = {
109757,
},
["Cleaning House: Defeated Li Li, Blackout"] = {
109758,
},
["Cleaning House: Defeated Chen, Blackout"] = {
109759,
},
["Cleaning House: Enter Dungeon, Blackout"] = {
109760,
},
["Cheer Up, Yi-Mo: Summon Attacker"] = {
109768,
},
["Corruzione Portale"] = {
109809,
},
["Oggetto - Dragon Soul - Proc - Str Tank Sword LFR"] = {
109829,
},
["Oggetto - Anima del Drago - Proc - For Tank Spada Eroica"] = {
109832,
},
["Teleport Single - To Wyrmrest Summit"] = {
109835,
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
["Attivatore Evento Taxi di Bronzo"] = {
109845,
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
["Sussurro di Zon'ozz: Minaccia"] = {
109874,
},
["Sussurro di Zon'ozz: Introduzione"] = {
109875,
},
["Sussurro di Zon'ozz: Morte"] = {
109876,
},
["Sussurro di Zon'ozz: Assassinio"] = {
109877,
},
["Sussurro di Zon'ozz: Fase"] = {
109878,
},
["Sussurro di Zon'ozz: Ombre"] = {
109879,
},
["Sussurro di Zon'ozz: Vuoto"] = {
109880,
},
["Furto d'Armi Migliorato"] = {
109882,
109883,
},
["Arma Infusa d'Arcano"] = {
109886,
109887,
},
["Armatura Infusa d'Arcano"] = {
109892,
109893,
},
["Sussurro di Yor'sahj: Introduzione"] = {
109894,
},
["Sussurro di Yor'sahj: Minaccia"] = {
109895,
},
["Sussurro di Yor'sahj: Morte"] = {
109896,
},
["Sussurro di Yor'sahj: Assassinio"] = {
109897,
},
["Sussurro di Yor'sahj: Servitori"] = {
109898,
},
["Sussurro di Yor'sahj: Corruzione"] = {
109899,
},
["Mostrasz Speaks While Flying"] = {
109902,
},
["Fuga del Crepuscolo"] = {
109904,
},
["Generazione Minaccia Ridotta"] = {
109905,
},
["Vomit"] = {
109911,
120029,
},
["Furia di Irathion"] = {
109920,
},
["Ali Leggendarie"] = {
109921,
},
["Vera Forma di Fahrad"] = {
109922,
},
["Morte di Fahrad"] = {
109923,
},
["Vera Forma di Irathion"] = {
109924,
},
["Clean up Cutscene and Drop Phase"] = {
109925,
},
["Force Player to Clean Up Cutscene"] = {
109926,
},
["Assassino Passo nell'Ombra"] = {
109932,
109938,
},
["Corroborante di Lunacupa"] = {
109933,
185562,
},
["Vista dell'Assassino"] = {
109934,
109935,
},
["Cosmetic Visione dell'Assassino"] = {
109936,
109937,
},
["Oggetto - Pugnali Leggendari dell'Anima del Drago"] = {
109939,
109956,
109960,
},
["Distruzione Pilastro"] = {
109940,
},
["Ombre del Distruttore"] = {
109941,
},
["PNG Immune"] = {
109942,
},
["Sapore della Carne"] = {
109943,
},
["Geode Cristallino"] = {
109946,
151112,
},
["Geode Ricoperto d'Elementio"] = {
109947,
},
["Geode Perfetto"] = {
109948,
},
["Furia del Distruttore"] = {
109949,
109950,
},
["Lancio Cadavere"] = {
109952,
321331,
321863,
324443,
342787,
},
["Rivela le Ombre"] = {
109954,
},
["Involucro Spirituale"] = {
109964,
114908,
},
["Ombre Fiammeggianti"] = {
109968,
109969,
109970,
109980,
109981,
109988,
},
["Anima del Drago di Fuoco"] = {
109971,
110065,
},
["Alla Larga!"] = {
109972,
109976,
109977,
110966,
134810,
456632,
456650,
},
["Congeda Piccola Aiutante di Babbo Inverno"] = {
109978,
},
["Congeda Aiutante di Babbo Inverno"] = {
109979,
},
["Anti-Exploit LOS Check"] = {
109983,
109984,
},
["Bombe Instabili"] = {
109985,
109986,
},
["Bombe Stabili"] = {
109987,
},
["Dormire sul Lavoro"] = {
109989,
},
["Launch Quest - The Calculator"] = {
109991,
},
["Veil"] = {
109992,
},
["Gran Combattente della Fossa"] = {
109993,
109996,
120411,
},
["Combattente della Fossa"] = {
109994,
109995,
173455,
},
["Placeholder"] = {
109997,
109998,
453350,
461147,
461148,
},
["Rosary"] = {
109999,
110000,
},
["Velo"] = {
110002,
130705,
178888,
178892,
},
["Io Sono una Unità di Conservazione Arcana"] = {
110005,
},
["Difesa di Halthar"] = {
110006,
},
["Finta del Gran Sciamano"] = {
110007,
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
["Corrupted Night Elf Eyes"] = {
110048,
},
["Cuore degli Aspetti"] = {
110051,
},
["Gilneas Fail Teleport Cover"] = {
110059,
},
["Aspetti dell'Anima del Drago di Fuoco"] = {
110067,
},
["Blocco Distrai Demone"] = {
110082,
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
["Deck Fire Damage Periodic"] = {
110092,
},
["Fiamma Memoriale"] = {
110093,
},
["Artiglio d'Ombra"] = {
110098,
110549,
116128,
128059,
273653,
459210,
1271693,
},
["Ombre del Dubbio"] = {
110099,
443436,
443437,
448560,
448561,
},
["Distract Demons 2"] = {
110100,
},
["Vomito di Poltiglia"] = {
110102,
110297,
215667,
},
["Trigger Out of Bounds!"] = {
110104,
},
["Gancio della Corda"] = {
110108,
},
["Generazione Manifestazione dello Sha"] = {
110109,
},
["Presenza di Braccio Pruno"] = {
110113,
},
["Mirror Image Aura (With Weapons)"] = {
110115,
},
["Congeda Kang Braccio Pruno"] = {
110116,
},
["Dardi dello Sha"] = {
110117,
114999,
117009,
122034,
138681,
},
["Flagello dello Sha"] = {
110119,
},
["Nova dello Sha"] = {
110120,
129886,
145989,
},
["Distract Demon Missile"] = {
110121,
},
["Mostrasz Falls Down Stairs"] = {
110124,
},
["Risolutezza Infranta"] = {
110125,
307371,
397927,
397928,
},
["Acqua della Giovinezza"] = {
110126,
},
["See Wrathion in Combat Ring"] = {
110128,
},
["Viaggio nel Tempo"] = {
110134,
110135,
110136,
123979,
150683,
176111,
228447,
254169,
255152,
262016,
264606,
276824,
276827,
276950,
276954,
277427,
277430,
290245,
290246,
316193,
317785,
317928,
317931,
372329,
387377,
415082,
1213445,
1279798,
1279800,
},
["Vita per Vita"] = {
110145,
110148,
},
["Bordata"] = {
110153,
110157,
193356,
219015,
268246,
268260,
278439,
278441,
278443,
279577,
279585,
286409,
286437,
287937,
288067,
288070,
288077,
288078,
288209,
288211,
288212,
288214,
288218,
288220,
288223,
290242,
290881,
1239445,
1239486,
1239488,
},
["Jump Charge Dest"] = {
110159,
194000,
268593,
},
["(DND) Tonk Target Tracker (ENEMY VEHICLE)"] = {
110162,
},
["Posseduto dallo Sha"] = {
110164,
120398,
},
["Applicazione Maschera"] = {
110169,
110697,
115092,
},
["Corda di Seta"] = {
110171,
},
["Evocazione: Cucciolo Rosso"] = {
110172,
110573,
},
["Evocazione: Cucciolo Verde"] = {
110174,
110354,
110459,
110572,
127148,
},
["Evocazione: Cucciolo Blu"] = {
110175,
110353,
110458,
110571,
127149,
},
["Imprendibilità"] = {
110182,
126236,
169593,
169598,
253709,
253710,
253713,
257833,
257949,
318684,
318689,
338760,
404573,
},
["Con un Barile sulla Testa"] = {
110183,
},
["Barile Off"] = {
110184,
},
["Pop Tiny Bubble"] = {
110186,
},
["Piccola Bolla"] = {
110187,
},
["Scudo Acqueo"] = {
110189,
110190,
110198,
201268,
298826,
},
["Pop Eddy's Bubble"] = {
110199,
},
["Evocazione: Sha dell'Impossessamento"] = {
110203,
},
["Lesser Sha Spawn Visual"] = {
110204,
},
["Orphan Demon Cleanup"] = {
110205,
},
["Lame Piombate"] = {
110211,
},
["Manto Logorante"] = {
110214,
110215,
},
["See Monument in Combat Ring"] = {
110224,
},
["Legendary Replay Phase Aura"] = {
110225,
},
["Ping Roanlark"] = {
110229,
},
["Sostituisci Uovo di Serpe Rossa"] = {
110237,
},
["Sostituisci Uovo di Serpe Verde"] = {
110238,
},
["Sostituisci Uovo di Serpe Blu"] = {
110239,
},
["Pioggia di Banane"] = {
110240,
114143,
114144,
114145,
427661,
427662,
427663,
427664,
427665,
},
["Sostituisci Uovo di Serpe"] = {
110242,
},
["Demon Marching Sound, Loop"] = {
110249,
},
["Sha Corrotto"] = {
110253,
},
["Corruzione della Mente"] = {
110259,
114799,
},
["Attack Me [Do Not Translate]"] = {
110289,
},
["Parola dello Sha: Pena"] = {
110290,
},
["Parola dello Sha: Corruzione"] = {
110291,
},
["Parola dello Sha: Dubbio"] = {
110294,
},
["Noggenfogger Elixir [PH]"] = {
110298,
},
["Aspirazione Vitalità"] = {
110312,
350339,
1256883,
1256887,
},
["Siphon Vitality (DND)"] = {
110315,
},
["Cheer Up, Yi-Mo: Outro Transition Trigger"] = {
110318,
},
["Parola dello Sha: Sofferenza"] = {
110323,
},
["Sparizione degli Shandaren"] = {
110324,
110443,
110451,
110454,
115410,
},
["Parola dello Sha: Agonia"] = {
110326,
},
["Bombe Fumogene degli Shandaren"] = {
110331,
110347,
110348,
},
["Cheer Up, Yi-Mo: Outro Transition Effect"] = {
110333,
},
["Evocazione: Istruttore Spina Celeste"] = {
110338,
111047,
},
["Cresci Erba"] = {
110349,
},
["Evocazione: Uovo Blu"] = {
110350,
},
["Evocazione: Uovo Verde"] = {
110351,
},
["Evocazione: Uovo Giallo"] = {
110352,
},
["Evocazione: Prole Gialla"] = {
110355,
110460,
127147,
},
["Seme Misterioso DND"] = {
110366,
110369,
110370,
110371,
110372,
110373,
},
["Creazione Foglia di Tè Verde"] = {
110374,
141656,
},
["Creazione Papavero DND"] = {
110375,
110376,
},
["Sfera Esplosiva"] = {
110377,
},
["Maestro Zen Archeologo"] = {
110394,
},
["Evocazione: Manifestazione della Disperazione"] = {
110397,
},
["Maestro Zen Fabbro"] = {
110398,
},
["Maestro Zen Incantatore"] = {
110401,
},
["Maestro Zen Ingegnere"] = {
110404,
},
["Maestro Zen in Primo Soccorso"] = {
110408,
},
["Maestro Zen Pescatore"] = {
110412,
},
["Maestro Zen Erbalista"] = {
110415,
},
["Maestro Zen Runografo"] = {
110418,
},
["Maestro Zen Orefice"] = {
110421,
},
["Maestro Zen Conciatore"] = {
110424,
},
["Maestro Zen Sarto"] = {
110427,
},
["Barreling Along: Holding 3 Barrels"] = {
110429,
},
["Pass My GUID as Dot Variable"] = {
110432,
},
["Creazione Pettine di Falco Pescatore"] = {
110434,
},
["Apply Directly to the Forehead: Mask Kill Credit"] = {
110437,
},
["Apply Directly to the Forehead: Citizen Cured Script Cast"] = {
110438,
},
["Nuvola Rimpicciolimento Corruzione Sha"] = {
110441,
},
["Bomba Fumogena degli Shandaren"] = {
110444,
},
["Cosmetic - Loot Sparkles Med-Large (Mod Aura Vision 1)"] = {
110448,
},
["Respiro del Branzino"] = {
110449,
110450,
},
["General Trigger (Override Points) Demon Creator"] = {
110452,
},
["Apply Directly to the Forehead: Sha Repossess Citizen"] = {
110453,
},
["Nutrimento Cucciolo"] = {
110455,
264559,
},
["Creazione Carne di Dorsosalino"] = {
110456,
},
["Evocazione: Prole"] = {
110457,
110569,
127146,
},
["Apply Directly to the Forehead: Mask Visual"] = {
110461,
},
["Nalice Transform [INTERNAL ONLY]"] = {
110464,
},
["Evocazione: Bersaglio Cannone di Chufa"] = {
110465,
},
["Cannone Armatura di Chufa"] = {
110466,
110471,
110475,
},
["Sbarramento Armatura di Chufa"] = {
110467,
},
["Probabilità di Parata e di Blocco Ridotta 100%"] = {
110470,
},
["Zhu's Despair: Summon Epitome of Despair"] = {
110472,
},
["Zhu's Despair: Outro Transition 1"] = {
110473,
},
["Zhu's Despair: Outro Transition 2"] = {
110476,
},
["Evocazione: Api"] = {
110480,
278895,
},
["Salto dal Soffitto"] = {
110487,
},
["Dragon Soul Cosmetic (Charged)"] = {
110489,
},
["Evocazione: Cucciolo Veicolo"] = {
110511,
},
["Schianto"] = {
110514,
142996,
194469,
201152,
210213,
210214,
226689,
226695,
247996,
247997,
251089,
257279,
261527,
262367,
282245,
283394,
287796,
287797,
289302,
289316,
298587,
298588,
321035,
321036,
321090,
428775,
429117,
429120,
429124,
429128,
429930,
435457,
435513,
435514,
435737,
435742,
435761,
435763,
463316,
472834,
1242017,
1291226,
1293117,
1305749,
1305752,
1310760,
1310761,
},
["Visuale Polvere"] = {
110518,
},
["Ritorno Corporeo"] = {
110536,
110537,
110544,
},
["Zhu's Despair: Summon Ken-Ken"] = {
110552,
},
["Evocazione: Brojai lo Spaccasuolo"] = {
110553,
},
["[DNT] Force Cast Tried to Fly"] = {
110556,
},
["Lancio della Palla (Ombra)"] = {
110560,
465281,
},
["Evocazione: Sopravvivenza all'Imboscata di Krasarang"] = {
110561,
},
["Giocoliere"] = {
110562,
114718,
114743,
114744,
114745,
330579,
330584,
465264,
},
["Materia Medica Outro"] = {
110563,
},
["Why So Serious?: Outro"] = {
110564,
},
["Palla Persa!"] = {
110584,
465302,
},
["Area d'Ombra"] = {
110603,
110622,
},
["Evocazione: Bersaglio Nullo"] = {
110605,
465307,
},
["Evocazione: Attore Manifestazione della Disperazione (Perché Così Serio?)"] = {
110606,
},
["Sad Rain Cloud"] = {
110613,
},
["Why So Serious?: Ken's Freakout"] = {
110616,
},
["Why So Serious?: See Ken's Cower"] = {
110620,
},
["Visuale Sentinella"] = {
110623,
},
["Emote"] = {
110644,
131797,
154756,
227374,
465298,
},
["Maschera da Teschio Bizzarra"] = {
110648,
},
["Deathwing Buffeted Animkit"] = {
110649,
},
["Triplo Malto Fu"] = {
110653,
},
["Zhu's Despair: Summon Yi-Mo"] = {
110654,
},
["Unknown Evil Cosmetic Test"] = {
110656,
},
["Zhu's Despair: Intro Transition"] = {
110657,
},
["Tempo nella Città dei Panda Tristi - Medio"] = {
110666,
},
["Tempo nella Città dei Panda Tristi - Pesante"] = {
110667,
},
["Venti della Flotta"] = {
110668,
},
["Anello di Nuvole"] = {
110669,
110678,
110679,
},
["Zhu's Despair: GT to Ken"] = {
110670,
},
["Cloud Ring Visual"] = {
110671,
110672,
110673,
129282,
},
["Cosmetic - Freeze Anim"] = {
110674,
},
["Zhu's Despair: Abandon Cleanup"] = {
110676,
},
["Ping Nuvole"] = {
110677,
},
["Evocazione: Veicolo Serpe"] = {
110680,
110732,
110847,
110856,
},
["Evocazione: Serpe Verde"] = {
110682,
110734,
110858,
110949,
110978,
111045,
},
["Richiamo della Serpe"] = {
110688,
},
["Cavalca Serpe"] = {
110699,
},
["Zhu's Despair: GT to Yi-Mo"] = {
110703,
},
["Aquiloni"] = {
110723,
},
["Zhu's Despair: Yi-Mo Cured Credit"] = {
110729,
},
["Evocazione: Serpe Blu"] = {
110733,
110857,
110948,
110977,
111044,
},
["Evocazione: Serpe Rossa"] = {
110735,
110979,
111043,
},
["Evocazione: Istruttrice Lama Ventosa"] = {
110736,
110875,
110976,
111042,
},
["Evocazione: Rel'ara"] = {
110737,
},
["Presenza Inquietante"] = {
110740,
414501,
414505,
},
["Stella Divina"] = {
110744,
110745,
122121,
122128,
383356,
390845,
390981,
},
["Corda Guida"] = {
110749,
110757,
110759,
},
["Evocazione: Hemet Nesingwary Jr."] = {
110751,
},
["Evocazione: Hemet Nesingwary"] = {
110752,
},
["Forcecast Summon Hemet"] = {
110754,
},
["Reset Maestria dei Genitori"] = {
110756,
},
["Incanta Arma - Pandamonio"] = {
110764,
},
["Anguria in Faccia!"] = {
110770,
},
["Zucchino in faccia!"] = {
110771,
},
["Lancio Zucchino"] = {
110772,
},
["Zucca in Faccia!"] = {
110773,
},
["Lancio Zucca"] = {
110774,
286661,
286681,
},
["Verdure Mortali"] = {
110775,
111268,
},
["Zhu's Despair: Force Cast Summon Epitome of Despair"] = {
110776,
},
["Zhu's Despair: Force Cast GT to Yi-Mo"] = {
110777,
},
["Fallito"] = {
110779,
174995,
219296,
251312,
261380,
417173,
},
["Colpo al Buio"] = {
110781,
257505,
257506,
},
["Incantesimo Teletrasporto Nozdormu 1"] = {
110793,
},
["Incantesimo Teletrasporto Nozdormu 2"] = {
110794,
},
["Incantesimo Teletrasporto Nozdormu 3"] = {
110795,
},
["See Quest Invis 8 (Ken-Ken)"] = {
110796,
},
["Zhu's Despair: Force Cast See Ken-Ken Questgiver"] = {
110800,
},
["Prendi Bandiera 1"] = {
110815,
},
["Prendi Bandiera 2"] = {
110816,
},
["Prendi Bandiera 3"] = {
110817,
},
["Prendi Bandiera 4"] = {
110818,
},
["Prendi Bandiera 5"] = {
110819,
},
["Prendi Bandiera 6"] = {
110820,
},
["Prendi Bandiera 7"] = {
110821,
},
["Prendi Bandiera 8"] = {
110822,
},
["Prendi Bandiera 9"] = {
110823,
},
["Prendi Bandiera 10"] = {
110824,
},
["Bug Testo di combattimento"] = {
110834,
},
["La Bestia è Vicina"] = {
110845,
},
["Looping Sit Anim Kit (Special, Non-Meditating)"] = {
110846,
},
["Anima Sovraccaricata"] = {
110852,
111129,
},
["Evocazione: Serpe Gialla"] = {
110859,
110950,
},
["Evocazione: Cavaliere 1"] = {
110860,
},
["Evocazione: Cavaliere 1 Cavalcatura"] = {
110861,
},
["Evocazione: Cavaliere 2 Cavalcatura"] = {
110862,
},
["Evocazione: Cavaliere 3 Cavalcatura"] = {
110863,
},
["Evocazione: Cavaliere 4 Cavalcatura"] = {
110864,
},
["Evocazione: Cavaliere 5 Cavalcatura"] = {
110865,
},
["Evocazione: Cavaliere 5"] = {
110866,
},
["Evocazione: Cavaliere 4"] = {
110867,
},
["Evocazione: Cavaliere 3"] = {
110868,
},
["Evocazione: Cavaliere 2"] = {
110869,
},
["Posizionamento"] = {
110876,
169400,
178402,
184593,
184604,
184605,
219448,
223210,
223213,
226504,
226505,
230153,
233007,
235042,
241513,
242610,
251932,
254340,
260288,
261402,
262067,
265309,
276438,
277807,
285498,
285683,
285711,
290293,
291267,
291322,
291323,
291325,
291326,
295289,
295854,
300953,
303511,
311144,
311288,
311305,
311370,
313340,
313348,
315459,
315526,
316479,
317360,
321207,
323329,
323364,
327962,
331617,
331619,
334082,
334681,
334890,
336787,
338347,
343606,
344665,
346001,
350465,
354678,
354680,
354684,
354696,
354697,
354732,
359627,
360360,
361830,
363406,
367299,
369950,
372016,
374799,
374806,
374809,
375636,
387778,
388731,
388744,
391541,
397573,
398435,
398655,
398656,
398657,
398658,
399325,
400500,
400502,
403918,
406583,
406586,
410546,
411849,
423519,
426814,
427038,
430890,
430896,
434709,
436096,
436098,
437202,
443692,
443693,
446763,
448390,
448391,
449865,
450354,
450366,
452729,
454543,
455469,
458907,
463307,
464829,
467130,
468204,
471346,
473912,
1215536,
1221270,
1223535,
1223556,
1225326,
1226916,
1227658,
1227719,
1233238,
1237328,
1239460,
1239461,
1239635,
1240291,
1241855,
1246550,
1246670,
1246671,
1246672,
1246675,
1251292,
1251324,
1251325,
1254925,
1259723,
1266336,
1266517,
1272674,
1273069,
1273876,
1283705,
1289680,
1292864,
1295820,
1303118,
1310793,
1310984,
},
["Emote - VAI"] = {
110879,
},
["Primo Posto"] = {
110880,
242146,
},
["Secondo Posto"] = {
110881,
242147,
},
["Terzo Posto"] = {
110882,
242148,
},
["Quarto Posto"] = {
110883,
},
["Quinto Posto"] = {
110884,
},
["Sesto Posto"] = {
110885,
},
["Uscita Veicolo"] = {
110911,
301149,
325934,
332640,
338564,
344248,
},
["Aura Fuoco Orientale"] = {
110939,
},
["Evocazione: Fuoco Orientale"] = {
110940,
},
["Aura Ardente Piccola"] = {
110941,
},
["Water Nova"] = {
110943,
},
["Ricarica Anima"] = {
110945,
},
["Grido Cavernoso"] = {
110947,
},
["Track Master Auras"] = {
110951,
},
["Mani della Purezza"] = {
110953,
110954,
},
["Assalto Fanatico"] = {
110956,
},
["Evocazione: Fuoco Settentrionale"] = {
110957,
},
["Aura Fuoco Settentrionale"] = {
110958,
},
["Player Farm - Plots 1-4"] = {
110961,
},
["Fattoria del Personaggio - Evocazione: Terreno Coltivabile"] = {
110962,
},
["Fattoria del Personaggio - Evocazione: Terreno Incolto"] = {
110964,
},
["Player Farm - Summon Parched Green Cabbage"] = {
110965,
},
["Player Farm - Summon Growing Green Cabbage"] = {
110967,
},
["Player Farm - Summon Ripe Green Cabbage"] = {
110970,
},
["Aura Fuoco Meridionale"] = {
110971,
},
["Evocazione: Fuoco Meridionale"] = {
110972,
},
["Evocazione: Doza"] = {
110974,
},
["Evocazione: Dezco"] = {
110984,
},
["Evocazione: Nala"] = {
110985,
},
["Evocazione: Leza"] = {
110986,
},
["Evocazione: Kang"] = {
110987,
},
["Evocazione: Controfigura del Personaggio"] = {
110988,
},
["Evocazione: Bersaglio Camera"] = {
110989,
111188,
111257,
},
["Evocazione: Calcaguerra"] = {
110999,
},
["Forcecast Summon Warpath"] = {
111000,
111001,
},
["Dissodamento Terreno"] = {
111003,
115344,
},
["Ragnatela di Telacinerea"] = {
111009,
},
["Player Farm - Crop Where Am I?"] = {
111011,
},
["Player Farm - Plot You Are Here"] = {
111016,
},
["Prevenzione Fulmine Continuo"] = {
111018,
},
["Player Farm - Summon Plot 1"] = {
111019,
},
["Evocazione: Voce di Leza"] = {
111020,
},
["Player Farm - Summon Plot 2"] = {
111021,
},
["Fattoria del Personaggio - Storia 1 Bit A Bandiera"] = {
111022,
},
["Fattoria del Personaggio - Storia 1 Bit B Bandiera"] = {
111023,
},
["Fattoria del Personaggio - Storia 1 Mod Bit A Bandiera"] = {
111025,
},
["Fattoria del Personaggio - Storia 1 Mod Bit B Bandiera"] = {
111026,
},
["Fattoria del Personaggio - Storia 1 Bit A Rimozione"] = {
111027,
},
["Fattoria del Personaggio - Storia 1 Bit B Rimozione"] = {
111028,
},
["Fattoria del Personaggio - Storia 1 Mod Bit A Rimozione"] = {
111029,
},
["Fattoria del Personaggio - Storia 1 Mod Bit B Rimozione"] = {
111030,
},
["Fattoria del Personaggio - Coltivato"] = {
111034,
},
["Player Farm - Creator Check Heartbeat"] = {
111035,
},
["Evocazione: Anziana Anli"] = {
111048,
},
["Evocazione: Jenova"] = {
111049,
},
["Doccia di Fiori di Ciliegio"] = {
111083,
},
["Fattoria del Personaggio - Storia 2 Bit A Bandiera"] = {
111084,
},
["Fattoria del Personaggio - Storia 2 Bit A Rimozione"] = {
111085,
},
["Fattoria del Personaggio - Storia 2 Bit B Rimozione"] = {
111086,
},
["Fattoria del Personaggio - Storia 2 Bit B Bandiera"] = {
111087,
},
["Fattoria del Personaggio - Storia 2 Mod Bit A Bandiera"] = {
111088,
},
["Fattoria del Personaggio - Storia 2 Mod Bit A Rimozione"] = {
111089,
},
["Fattoria del Personaggio - Storia 2 Mod Bit B Rimozione"] = {
111090,
},
["Fattoria del Personaggio - Storia 2 Mod Bit B Bandiera"] = {
111091,
},
["Evocazione: Fuori"] = {
111092,
},
["Semina del Cavolo Verde"] = {
111102,
},
["Fattoria del Personaggio - Cavolo Verde Piantato"] = {
111105,
},
["Evocazione: Ragnetti Telacinerea"] = {
111106,
},
["Sentenza"] = {
111107,
1277005,
1277038,
1277046,
},
["Innaffiatura"] = {
111108,
273700,
274500,
428316,
1242776,
1253015,
},
["Curato"] = {
111109,
223347,
382183,
},
["Fattoria del Personaggio - Storia 1 Giornaliero Bit Bandiera"] = {
111114,
},
["Fattoria del Personaggio - Storia 1 Giornaliero Bit Rimozione"] = {
111115,
},
["Fattoria del Personaggio - Storia 2 Giornaliero Bit Bandiera"] = {
111116,
},
["Fattoria del Personaggio - Storia 2 Giornaliero Bit Rimozione"] = {
111117,
},
["Raccolta Cavolo Verde"] = {
111123,
},
["Fattoria del Personaggio - Raccolto"] = {
111126,
},
["Baby Front"] = {
111135,
},
["Muffin Cosmetic"] = {
111148,
},
["Evocazione: Personaggio 1"] = {
111175,
111244,
},
["Evocazione: Personaggio 2"] = {
111176,
111245,
},
["Evocazione: Personaggio 3"] = {
111177,
111246,
},
["Evocazione: Personaggio 4"] = {
111178,
111247,
},
["Evocazione: Personaggio 5"] = {
111179,
111248,
},
["Evocazione: Maestro 1"] = {
111180,
111249,
},
["Evocazione: Maestro 2"] = {
111181,
111250,
},
["Evocazione: Maestro 3"] = {
111182,
111251,
},
["Evocazione: Maestro 4"] = {
111183,
111252,
},
["Evocazione: Maestro 5"] = {
111184,
111253,
},
["Evocazione: Visuale Veicolo"] = {
111186,
111255,
},
["Portale: Massiccio del Kun-Lai"] = {
111194,
},
["Liberazione Prigioniero"] = {
111206,
166213,
166214,
167022,
167023,
170007,
170019,
170021,
170022,
170023,
172630,
172710,
172711,
172712,
172713,
197448,
197449,
211429,
236504,
240591,
241438,
257814,
265644,
312101,
326925,
},
["Presa Frigida"] = {
111209,
111239,
111856,
114886,
278542,
279684,
279685,
},
["Pelle della Serpe di Mare di Anduin"] = {
111214,
},
["Lame della Luce"] = {
111215,
111216,
111394,
112955,
193108,
403664,
},
["Estensione del Drago"] = {
111217,
},
["Evocazione: Anguria 1"] = {
111225,
},
["Evocazione: Anguria 2"] = {
111226,
},
["Evocazione: Anguria 3"] = {
111227,
},
["Muro di Ghiaccio"] = {
111231,
122443,
122449,
122450,
122451,
122482,
134587,
145314,
205161,
250732,
265041,
290445,
290446,
302457,
352278,
353703,
354036,
355623,
397239,
397240,
397241,
},
["Santuario dei Folletti"] = {
111235,
},
["Lato Cieco"] = {
111240,
121153,
141556,
141623,
328085,
},
["Foo Dog State"] = {
111241,
},
["Rinascita Guardiano"] = {
111242,
},
["Filatterio Riempito"] = {
111256,
},
["Evocazione: Esplosivi"] = {
111261,
},
["Lancio Uovo"] = {
111262,
111273,
141952,
466593,
1266874,
1284661,
},
["Mangia Uovo Piccolo"] = {
111265,
},
["Mangia Uovo Medio"] = {
111267,
},
["Punch Large Egg"] = {
111269,
},
["Zucchino Mortale"] = {
111270,
},
["Arcane Blast"] = {
111271,
},
["Zucca Mortale"] = {
111272,
},
["Punch Trigger"] = {
111274,
},
["Benda"] = {
111276,
142221,
194402,
194403,
204813,
239963,
293075,
},
["Anguria Mortale"] = {
111278,
},
["Evocazione: Uovo"] = {
111279,
161003,
242378,
242384,
},
["Evocazione: Uccello"] = {
111280,
},
["Attacco Maestro"] = {
111302,
},
["Tieni Uovo Piccolo"] = {
111313,
},
["Impatto Fiamma Memoriale"] = {
111314,
},
["Tieni Uovo Medio"] = {
111317,
},
["Armatura Pesante"] = {
111323,
113959,
235614,
},
["Scudo Rabbioso"] = {
111324,
},
["Carica del Cane PF"] = {
111335,
},
["Versamento dello Sha"] = {
111393,
111395,
111431,
},
["Roll Race Buff"] = {
111396,
},
["Abbandono della Salute"] = {
111398,
},
["Rapidità Bruciante"] = {
111400,
137205,
175370,
176092,
176106,
176115,
176117,
178204,
201270,
201276,
201286,
202541,
202542,
202543,
202544,
202545,
456728,
456729,
456730,
},
["Calmarsi"] = {
111406,
},
["Risolutezza Risoluta"] = {
111418,
},
["Riempi Filatterio"] = {
111441,
},
["Beneficio Velocità"] = {
111445,
},
["Salvataggio Inviato"] = {
111446,
},
["Evocazione: Yoon"] = {
111466,
111536,
114602,
},
["Passi di Ghiaccio"] = {
111524,
},
["Evocazione: Fuoco Occidentale"] = {
111525,
},
["Aura Fuoco Occidentale"] = {
111526,
},
["Smoke From Fire Wide"] = {
111534,
},
["Evocazione: Mung-Mung"] = {
111537,
114605,
},
["Evocazione: Fung"] = {
111538,
114604,
},
["Evocazione: Palmo Florido"] = {
111539,
114603,
},
["Raccolta Lucciola Palustre"] = {
111543,
},
["Cancel Intro Aura"] = {
111545,
},
["Presa della morte"] = {
111570,
111573,
},
["Tomo del Fuoco"] = {
111574,
},
["Cane Affamato"] = {
111578,
111581,
111582,
111589,
111598,
},
["Esplosione dello Sha"] = {
111579,
111812,
114340,
129696,
},
["Purificazione Ardente"] = {
111580,
},
["Incendio Sha"] = {
111588,
},
["Schianto dell'Anima"] = {
111594,
111596,
115438,
209980,
209981,
210038,
219811,
219814,
219818,
219819,
219820,
219821,
222797,
222798,
222799,
222802,
321126,
328955,
395035,
395037,
395043,
},
["Frantumazione Segreta"] = {
111595,
},
["Cauterizza Ferita"] = {
111601,
111632,
},
["Ira di Ghiaccio"] = {
111610,
111616,
},
["Loot Pomfruit Ping"] = {
111625,
},
["Force Pomfruit"] = {
111626,
},
["Inchiostro"] = {
111627,
185163,
195107,
314789,
314790,
},
["Tormento dell'Anima"] = {
111631,
111637,
114658,
321038,
334897,
1216298,
1253700,
1253703,
},
["Cane Cattivo"] = {
111638,
},
["Anima Fiammeggiante"] = {
111642,
235365,
238118,
389176,
411008,
422067,
423530,
426898,
},
["Inchiostro dei Sogni"] = {
111645,
},
["Inchiostro Stellare"] = {
111646,
},
["Cane Infuriato 1"] = {
111647,
},
["Cane Infuriato 2"] = {
111648,
},
["Angoscia Incontenibile"] = {
111649,
352013,
},
["Cane Infuriato 3"] = {
111650,
},
["Aura Pozza Turbinante"] = {
111651,
},
["The Great Water Hunt: Credit"] = {
111654,
},
["Aura Raccolta Pintapalta"] = {
111655,
},
["Evocazione: Carro Sabotato"] = {
111657,
},
["Fiuto del Cane, Applica"] = {
111658,
},
["Fiuto del Cane, Rimuovi Ultimo"] = {
111659,
},
["Fiuto del Cane, Rimuovi Tutto"] = {
111660,
},
["Spiaccica!"] = {
111662,
111666,
333679,
333682,
333687,
},
["Impulso Carro"] = {
111663,
111664,
},
["Fiuto del Cane, Rimuovi Fine"] = {
111665,
},
["Testata a Percussione"] = {
111668,
111671,
118685,
121468,
130772,
},
["Evocazione: Libri"] = {
111669,
141345,
141346,
205136,
},
["Requisito Resurrezione"] = {
111672,
},
["Assoggetta Non Morto"] = {
111673,
},
["Reset Cane"] = {
111674,
},
["Evocazione: Zannenere Furtivo"] = {
111675,
},
["The Great Water Hunt: Attack Player"] = {
111676,
},
["Aspirazione Globulo d'Acqua"] = {
111677,
},
["Evocazione: Camminatore Morsoumido"] = {
111679,
},
["Evocazione: Granchio delle Radure"] = {
111680,
},
["Visuale Vulnerabilità"] = {
111682,
},
["Fuoco Solare Turbinante"] = {
111683,
111720,
},
["Lilian Recombine Cosmetic"] = {
111687,
},
["Innaffia Esplosione Globulo"] = {
111689,
},
["Rituale di Purificazione"] = {
111690,
126848,
},
["The Great Water Hunt: Holding 2 Barrels"] = {
111692,
},
["The Great Water Hunt: Holding 3 Barrels"] = {
111693,
},
["The Great Water Hunt: Holding 1 Barrel"] = {
111694,
},
["Manichino Balestriero"] = {
111697,
111699,
},
["Apparizioni"] = {
111698,
112060,
1318749,
1318750,
1318751,
1318752,
},
["Evocazione: Portatore dello Sciame"] = {
111702,
},
["Verifica Paletto"] = {
111703,
111704,
},
["Ombroso"] = {
111705,
120767,
131234,
244816,
278370,
314787,
316646,
464040,
1215813,
1253899,
1268703,
},
["Spirit-Touched Water Effect"] = {
111709,
},
["Evocazione: Adds"] = {
111714,
111740,
144489,
154467,
156694,
160959,
181156,
181301,
182262,
230262,
},
["Servo Intrappolato"] = {
111715,
231394,
231398,
},
["Mantid Avvolgente Balestriero"] = {
111716,
111718,
},
["Potere Oscuro"] = {
111719,
136507,
180054,
180238,
185105,
185106,
187484,
},
["Patto Necrotico"] = {
111722,
},
["Esplosione Fuoco Solare"] = {
111737,
},
["Ping Haohan"] = {
111741,
},
["Incenerimento d'Ombra"] = {
111752,
},
["Rinforzi"] = {
111755,
111756,
167979,
167980,
192072,
192073,
196563,
239954,
239966,
242717,
242992,
242993,
354328,
},
["Ammaliamento del Tessicanto"] = {
111760,
},
["Ingaggia Balestriero"] = {
111763,
111767,
},
["Estrazione dello Sha"] = {
111764,
111768,
111806,
111807,
119613,
120030,
},
["Lancio Missione - La Cella Arcana"] = {
111765,
},
["Attivatore Periodico P2"] = {
111769,
},
["Cosmetic - Trapped Portal to Darnassus"] = {
111770,
},
["Varco Demoniaco"] = {
111771,
113886,
113890,
113895,
113896,
113899,
113900,
113902,
113904,
113942,
120729,
130935,
138649,
143251,
154934,
159326,
159720,
160035,
160036,
168039,
176726,
176729,
207940,
207944,
210230,
211596,
211751,
233153,
233154,
233249,
233299,
233301,
234298,
236671,
236762,
311699,
361652,
362227,
1214675,
1214730,
1214740,
1216137,
1216138,
1218104,
1218334,
1219353,
1264230,
1264231,
1264264,
1264266,
},
["Stilettata d'Ombra"] = {
111773,
111775,
276729,
},
["Sbarramento dello Spirito"] = {
111774,
125621,
125622,
134674,
168621,
168622,
168624,
256869,
256873,
256875,
256879,
329754,
},
["Shadow Shiv Vehicle Aura"] = {
111776,
},
["Esplosione della Carne"] = {
111778,
111779,
111780,
130618,
130620,
130621,
130622,
144378,
151953,
151954,
151957,
},
["Consegna Dono"] = {
111784,
},
["Evocazione: Carretto con Yak, Due Statue -> Villaggio"] = {
111788,
},
["Dai Dono Preferito"] = {
111791,
},
["Dona"] = {
111797,
111802,
111816,
111818,
111822,
111824,
111903,
111905,
},
["Lama Empia"] = {
111801,
},
["Passaggio Gratuito"] = {
111803,
},
["Evocazione: Cenere"] = {
111808,
},
["Forcecast Summon Ash"] = {
111811,
},
["Evocazione: Lyalia"] = {
111814,
111833,
},
["Osannato"] = {
111820,
},
["Veleno Antico"] = {
111826,
139888,
140441,
},
["Attivatore Inizio Consegna Carretto"] = {
111827,
},
["Lightning Channel"] = {
111828,
},
["Spirit-Touched Water Effect Trial  01"] = {
111829,
},
["Carta di Lunacupa Nebbiosa"] = {
111830,
},
["Evocazione: Sentinella dell'Incursione"] = {
111831,
111832,
},
["Forcecast Summon Incursion Sentinel"] = {
111834,
111835,
},
["Istinti del Branco"] = {
111837,
111839,
},
["Membro del Branco"] = {
111838,
317109,
},
["In Forma"] = {
111840,
1240647,
},
["Bevanda Rinfrescante"] = {
111841,
1265140,
1265145,
},
["Cibo Rinfrescante"] = {
111842,
},
["Evocazione: Vaeldrin"] = {
111843,
112872,
},
["Visione Mentale di Vaeldrin"] = {
111844,
},
["Impale Disarm Self"] = {
111846,
},
["Recupero Spada"] = {
111847,
},
["Rimuovi Impala"] = {
111848,
386952,
},
["Prigione di Fulmini"] = {
111850,
117398,
117436,
122874,
244044,
},
["Loot Sparkles (Mod Aura Vision 2)"] = {
111851,
},
["Detonazione Fuoco Solare"] = {
111853,
},
["Lama Arrugginita"] = {
111855,
222471,
},
["Creazione Mazzo di Lunacupa"] = {
111857,
},
["Dead Sleep (Mushan)"] = {
111858,
},
["Rito del Servizio: Imp"] = {
111859,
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
["Uccisione Spirito dei Pandaren"] = {
111893,
},
["Cibo per Cani"] = {
111894,
113098,
113099,
},
["Rito del Servizio: Ombra del Vuoto"] = {
111895,
},
["Rito del Servizio: Succube"] = {
111896,
},
["Rito del Servizio: Vilsegugio"] = {
111897,
},
["Rito del Servizio: Vilguardia"] = {
111898,
},
["Saporito"] = {
111900,
122913,
},
["Provoca Saporito"] = {
111901,
},
["Ventaglio Decorato"] = {
111908,
},
["Ventaglio Decorato di Giada"] = {
111909,
},
["Ventaglio Decorato Rosso"] = {
111910,
},
["Rapporto di Alynna"] = {
111914,
},
["Fuoco d'Artificio per la Raccolta di Pomi"] = {
111915,
},
["Bastone di Papavero"] = {
111917,
},
["Bastone della Gru Inciso"] = {
111918,
},
["Bastone della Serpe Inciso"] = {
111919,
},
["Bastone di Ectoferro"] = {
111920,
},
["Bastone della Tigre Inciso"] = {
111921,
},
["Blanche's Boomer Brew Power Bar"] = {
112038,
},
["Fuoco d'Artificio degli Shandaren"] = {
112039,
112875,
},
["Birra"] = {
112040,
1235477,
1236299,
1240540,
1240542,
},
["Esplosione Fuoco d'Artificio degli Shandaren"] = {
112041,
},
["Presenza Minacciosa"] = {
112042,
134477,
328203,
328205,
441181,
441201,
},
["Pergamena Runica della Fermezza III"] = {
112045,
},
["Evocazione: Razziatore Mogu"] = {
112050,
},
["Forcecast Summon Mogu Reaver"] = {
112051,
},
["Aura Piccola"] = {
112052,
},
["Aura Media"] = {
112053,
},
["Aura Grande"] = {
112054,
},
["Globo del Potere"] = {
112055,
116524,
121164,
121175,
121176,
121177,
125344,
125345,
125346,
125347,
127163,
127959,
141681,
383686,
399311,
422684,
},
["Vittima Cella Arcana"] = {
112056,
},
["Cosmetic Soul Rip (Lilian Voss)"] = {
112057,
112058,
},
["Incanta Torso - Resilienza Vigorosa - Test"] = {
112059,
},
["Credito Esploratore Shandaren Trovato"] = {
112061,
},
["Camo-vertex (pink-purple)"] = {
112062,
},
["Evocazione: Spirito di Lilian Voss"] = {
112063,
},
["Zona Piccola a Rettangolo"] = {
112072,
},
["Zona Media a Rettangolo"] = {
112073,
},
["Zona Ampia a Rettangolo"] = {
112074,
},
["Cane Molto Affamato"] = {
112075,
112076,
112077,
112090,
112093,
},
["Cosmetic Soul Rip Beam (Spirit)"] = {
112081,
},
["Shadowpan Scout Speak Ping"] = {
112083,
},
["Colpo di Sole"] = {
112085,
},
["Unsafe Passage: Kill Credit"] = {
112094,
},
["Zona Piccola a Sfera"] = {
112097,
},
["Zona Media a Sfera"] = {
112098,
},
["Zona Ampia a Sfera"] = {
112099,
},
["Glifo Abilità"] = {
112104,
},
["Imposta Glifo"] = {
112105,
},
["Glifo - Stormo di Falchi Famelici"] = {
112429,
115943,
},
["Glifo - Rabbia Ardente"] = {
112430,
115946,
},
["Glifo - Fulmine della Tigre Crepitante"] = {
112462,
125931,
},
["Glifo - Onore"] = {
112464,
125732,
},
["Glifo - Calcio della Tigre Nascente"] = {
112466,
125151,
},
["Glifo - Posizione di Combattimento"] = {
112469,
125872,
},
["Nuvole"] = {
112660,
},
["Stormo di Falchi Famelici"] = {
112792,
115944,
},
["Rabbia Ardente"] = {
112793,
115993,
405091,
406144,
406165,
411738,
411739,
},
["Alterazione Spettrale"] = {
112833,
119012,
119030,
119032,
},
["Area dell'Anello della Sopravvivenza: Esplosioni"] = {
112834,
},
["Cronometro dell'Anello della Sopravvivenza: Esplosioni"] = {
112836,
},
["Lancio Stella del Folletto"] = {
112837,
},
["Evocazione: Globo della Vallata del Potere"] = {
112839,
},
["Bozzolo"] = {
112844,
},
["Evocazione: Collisione Bozzolo"] = {
112845,
},
["Evocazione: Bozzolo"] = {
112846,
},
["Rimozione Bozzolo"] = {
112851,
},
["Infusione di Vaeldrin"] = {
112852,
},
["Sha-Colpito"] = {
112855,
},
["Stella da Lancio Avvelenata"] = {
112856,
},
["Veleno Aggressivo"] = {
112865,
},
["Evocazione: Signore del Vuoto"] = {
112867,
1254080,
},
["Evocazione: Shivarra"] = {
112868,
267994,
},
["Evocazione: Osservatore"] = {
112869,
168138,
180352,
},
["Evocazione: Guardia dell'Ira"] = {
112870,
159005,
184351,
202967,
267995,
360609,
},
["Attivatore Fuoco d'Artificio degli Shandaren"] = {
112876,
},
["Credito Successo Anello della Sopravvivenza Fiamma"] = {
112877,
},
["Nutrimento Primordiale"] = {
112879,
140741,
},
["Unsafe Passage: Begin"] = {
112881,
},
["Flying (DND)"] = {
112884,
},
["Unsafe Passage: Ambush 1"] = {
112886,
},
["Trappola Nuvola di Fumo degli Hozen"] = {
112895,
},
["Risucchio del Sangue"] = {
112896,
250031,
274787,
292349,
},
["Terreno di Scontro"] = {
112897,
292248,
292293,
297014,
442633,
1227534,
1227590,
},
["Ping Attaccante Terreno di Scontro"] = {
112898,
292301,
297015,
},
["Area Terreno di Scontro"] = {
112899,
},
["Unsafe Passage: Summon Ambusher A"] = {
112900,
},
["Unsafe Passage: Summon Ambusher B"] = {
112901,
},
["Unsafe Passage: Riverblade Volley"] = {
112903,
},
["Respinta Sconfitta"] = {
112905,
},
["Forcecast Defeated Knockback"] = {
112906,
292370,
292498,
292505,
},
["Proc Uccisione"] = {
112907,
},
["Santuario Terreno di Scontro"] = {
112909,
292465,
420518,
},
["+10 Punti Vittoria!"] = {
112910,
},
["Raffica d'Odio"] = {
112911,
343893,
343894,
},
["+3 Punti Vittoria!"] = {
112912,
},
["+4 Punti Vittoria!"] = {
112913,
},
["+5 Punti Vittoria!"] = {
112914,
},
["Rimuovi Anello da Battaglia"] = {
112915,
},
["Unsafe Passage: Arrow Visual"] = {
112916,
},
["Pozza delle Ombre"] = {
112918,
112929,
221212,
221213,
249469,
},
["Senza Armatura"] = {
112920,
113969,
113970,
116535,
153464,
},
["Evocazione: Abission"] = {
112921,
112922,
140762,
140763,
157214,
157216,
157899,
157904,
159562,
159569,
159603,
159610,
159613,
159617,
159655,
159656,
159657,
159658,
159659,
159660,
159681,
164508,
170046,
},
["Unsafe Passage: Summon Ambusher C"] = {
112923,
},
["Unsafe Passage: Summon Ambusher D"] = {
112924,
},
["Evocazione: Guardia Maligna"] = {
112926,
112927,
157897,
},
["Assalto Decapitante"] = {
112930,
},
["Anello della Malizia"] = {
112932,
112933,
112969,
131521,
131522,
},
["Vomito di Birra"] = {
112954,
},
["Evocazione: Rigurgito di Carote"] = {
112956,
},
["Unsafe Passage: Summon Refugees"] = {
112959,
},
["Open Keg Cosmetic"] = {
112960,
},
["Force Cast"] = {
112962,
153281,
153289,
153765,
154684,
154984,
155011,
155013,
155391,
155543,
155549,
155563,
155619,
155889,
156549,
156788,
157918,
161705,
161742,
161750,
161779,
162064,
164660,
164663,
164682,
164972,
164994,
165175,
165307,
165315,
165321,
165323,
165326,
165327,
167560,
169325,
181020,
181031,
181042,
182608,
182611,
200579,
202369,
202371,
209257,
212215,
216169,
216175,
},
["Venti Dispiegati"] = {
112992,
112993,
211419,
},
["Occhio della Legione"] = {
112994,
172119,
172120,
172133,
193456,
224804,
224805,
230150,
230152,
},
["Pergamena della Saggezza"] = {
112996,
},
["Unsafe Passage: Arrow Visual Until Canceled"] = {
113008,
},
["Rapporto di Nala"] = {
113010,
},
["Frecce di Fuoco Infernale"] = {
113017,
},
["Consegna Secchio di Cibo per Cani"] = {
113019,
},
["Tocco della Debolezza"] = {
113022,
},
["Unsafe Passage: Summon Refugee A"] = {
113026,
},
["Binan Village Intro Event: Summon Kun-Lai Refugee 000"] = {
113027,
},
["Lancio Secchio di Cibo per Cani"] = {
113029,
},
["Trigger Nearby Pandaren Spirit"] = {
113031,
},
["Unsafe Passage: Summon Refugee B"] = {
113032,
},
["Unsafe Passage: Summon Refugee C"] = {
113033,
},
["Unsafe Passage: Summon Refugee D"] = {
113034,
},
["Binan Village Intro Event: Summon Yaungol Invader 000"] = {
113035,
},
["Binan Village Intro Event: Kill Refugee 000"] = {
113036,
},
["Binan Village Intro Event: Kill Yaungol Invader 000"] = {
113038,
},
["Binan Village Intro Event: Summon Binan Warrior 000"] = {
113040,
},
["Unsafe Passage: Force Cast Ambush 1"] = {
113042,
},
["Iscrizione Segreta della Perla di Serpe"] = {
113044,
127022,
},
["Iscrizione Segreta della Gru Selvaggia"] = {
113045,
127023,
},
["Iscrizione Segreta dell'Artiglio della Tigre"] = {
113046,
127021,
},
["Iscrizione Segreta della Zanna della Tigre"] = {
113047,
127020,
},
["Iscrizione Segreta del Corno di Yak"] = {
113048,
127024,
},
["Unsafe Passage: Koro's Roll"] = {
113053,
},
["Calcare la Nebbia"] = {
113066,
},
["Binan Village Intro Event: Summon Kun-Lai Refugee 001"] = {
113070,
},
["Binan Village Intro Event: Summon Yaungol Invader 001"] = {
113071,
},
["Binan Village Intro Event: Summon Binan Warrior 001"] = {
113077,
},
["Binan Village Intro Event: Kill Refugee 001"] = {
113079,
},
["Binan Village Intro Event: Kill Yaungol Invader 001"] = {
113080,
},
["Evocazione: Rell Scurovento"] = {
113088,
},
["Force Demon Creator to Script Cast Points 0"] = {
113093,
},
["Aspetto del Cacciatore di Demoni"] = {
113095,
},
["Unsafe Passage: Cancel Ambusher A Aura"] = {
113096,
},
["Unsafe Passage: Cancel Ambusher B Aura"] = {
113097,
},
["Cani verso Luogo"] = {
113106,
},
["Cane Addormentato"] = {
113114,
},
["D'uuurps Cosmetic"] = {
113118,
},
["Cella Arcana"] = {
113119,
},
["Vildraco"] = {
113120,
},
["Ancestral Brewmaster Cosmetic"] = {
113124,
114955,
},
["Creazione Birra"] = {
113126,
},
["Unsafe Passage: Help Koro Up"] = {
113142,
},
["Generic Red Cat's Mark"] = {
113145,
},
["Unsafe Passage: GT to Koro"] = {
113146,
},
["Piccolo Bozzolo"] = {
113149,
113151,
113152,
113823,
113824,
},
["Unsafe Passage: Ambush 2"] = {
113153,
},
["Unsafe Passage: Force Cast Ambush 2"] = {
113154,
},
["Unsafe Passage: Summon Ambusher E"] = {
113155,
},
["Unsafe Passage: Summon Ambusher F"] = {
113156,
},
["Unsafe Passage: Waylayer Slide Effect"] = {
113157,
},
["Unsafe Passage: Waylayer Slide Trigger"] = {
113158,
},
["Uccisione Yaungol"] = {
113161,
},
["Call Out Their Leader: Summon Yaungol War Leader"] = {
113165,
},
["Cancel Generic Quest Invisibility Detection 2"] = {
113166,
},
["Unsafe Passage: Cancel Ambusher E Aura"] = {
113172,
},
["Unsafe Passage: Cancel Ambusher F Aura"] = {
113173,
},
["Bersaglio Mobile"] = {
113174,
457116,
474293,
474296,
},
["Unsafe Passage: Koro's Beatdown"] = {
113189,
},
["Unsafe Passage: Summon Scout Actor"] = {
113191,
},
["Cosmetic - Bloodlust (State Only)"] = {
113192,
},
["Serpe delle Nubi di Giada"] = {
113199,
},
["Call Out Their Leader: Area Aura"] = {
113243,
},
["Attivatore Incantesimo Scelta Fazione: Alleanza"] = {
113244,
},
["Attivatore Incantesimo Scelta Fazione: Orda"] = {
113245,
},
["Cosmetic - Fire"] = {
113258,
130483,
130492,
150436,
},
["Cosmetic - Smoke"] = {
113259,
185867,
329330,
},
["Generic Dummy Aura"] = {
113262,
114350,
119895,
130282,
131054,
135782,
136526,
143824,
288171,
},
["Indicatore PNG"] = {
113270,
},
["Pena Esplosiva"] = {
113280,
113312,
114882,
},
["Balsamo di Tigre"] = {
113285,
},
["Hit Medicine: Injured Binan Warrior Healing Tracker"] = {
113311,
},
["Intensità"] = {
113315,
113316,
113394,
246163,
246164,
434254,
1264649,
},
["Cerca Abitante Pinnavitrea"] = {
113343,
},
["Svenuto Ubriaco"] = {
113351,
},
["Nelle Terre Selvagge: Credito e Oggetto"] = {
113352,
},
["Scheggia Ristoratrice"] = {
113354,
},
["Baccello Fastidioso"] = {
113355,
},
["Launch Quest - Regroup"] = {
113358,
},
["Brucialibri"] = {
113364,
113366,
},
["Statuetta di Yak (Cosmetico)"] = {
113365,
},
["Permanent Feign Death (Stun) (No Visual)"] = {
113368,
},
["Nelle Terre Selvagge: Sono una Lancia"] = {
113371,
},
["Dissipazione"] = {
113379,
113819,
121094,
137105,
137187,
142522,
143592,
195993,
195997,
209360,
214369,
227379,
232896,
233167,
248602,
251806,
255602,
256068,
258626,
261191,
280002,
280292,
1279148,
1286963,
},
["Scansione Nemici"] = {
113384,
},
["Effetto del Portale: Alba Fiorita"] = {
113391,
},
["Lezione Severa"] = {
113395,
113420,
113473,
124003,
315254,
},
["Archery Target Dummy Vehicle Record"] = {
113399,
114877,
},
["Uccisione - Peiji Birra Furiosa"] = {
113431,
},
["Uccisione - Toya Birra Calda"] = {
113432,
},
["Copia nome"] = {
113435,
},
["Difesa Eroica"] = {
113436,
125574,
125575,
125576,
},
["Cosmetic - Monk Blackout Kick (State Only)"] = {
113443,
},
["Marchiato dalla Rabbia"] = {
113468,
},
["Crescita Fungo"] = {
113499,
},
["Dolore Scioccante"] = {
113501,
454192,
454193,
},
["Evocazione: Guerriero Hozen"] = {
113502,
},
["Assalto di Giada"] = {
113503,
126949,
},
["Spada del Vento"] = {
113504,
},
["Boss Emote - Emperor 1"] = {
113527,
},
["Boss Emote - Emperor 2"] = {
113528,
},
["Boss Emote - Emperor 3"] = {
113529,
},
["Boss Emote - Emperor 4"] = {
113530,
},
["Keg on Back"] = {
113532,
},
["Forcecast Player to Summon Flag"] = {
113538,
},
["Golden Lotus Banner, On The Ground"] = {
113540,
},
["Evocazione: Lu Birra Calda"] = {
113541,
113834,
},
["Golden Lotus Banner, Erect"] = {
113543,
},
["Golden Lotus Banner Interact Ping"] = {
113556,
},
["Campo dei Rifugiati Atto II: Inizio"] = {
113615,
},
["Libri in Fiamme"] = {
113616,
113620,
373919,
390521,
},
["Force Cast - Refugee Camp Act II: Begin"] = {
113617,
},
["Campo dei Rifugiati Atto II: Ping per Inizio"] = {
113619,
},
["Morbo di Malyrian"] = {
113624,
},
["Cosmetic - Loot Sparkles (2.00)"] = {
113628,
113994,
115909,
450113,
1304234,
},
["Raccolta Polvere"] = {
113635,
113640,
},
["Soffio del Drago Superiore"] = {
113641,
113653,
113657,
114795,
},
["Tiro Sbilanciante"] = {
113642,
},
["Tessitura d'Ossa"] = {
113647,
},
["Gerride della Volta"] = {
113649,
},
["Controllo Comandante Cacciatore"] = {
113670,
113688,
},
["Sacco di Grano"] = {
113671,
130197,
},
["Caduta Sacco di Grano"] = {
113681,
},
["Mente Accelerata"] = {
113682,
},
["Bruciore Bruciabudella"] = {
113684,
113698,
},
["Filatterio Distrutto"] = {
113685,
},
["Evocazione: Guardia d'Ossa Intrecciate"] = {
113686,
113803,
113820,
113821,
},
["Force Cast Free Mothfighter"] = {
113692,
},
["Boss Emote - Meditation Instruction"] = {
113693,
},
["Balzo Concentrato"] = {
113708,
124112,
},
["Intrappolato nella Seta"] = {
113715,
},
["Evocazione: Hozen"] = {
113716,
113717,
113718,
},
["Fate Benevole"] = {
113720,
114887,
},
["Dummy Tiro Sbilanciante"] = {
113725,
},
["Turbinio dell'Illusione"] = {
113730,
113737,
113774,
113775,
113808,
114048,
115130,
231622,
},
["Vomito Torbido"] = {
113732,
117682,
},
["Cambio Spirituale"] = {
113735,
184293,
184553,
},
["Pungo dei Palmo Bianco"] = {
113736,
},
["Stordimento dei Palmo Bianco"] = {
113738,
},
["Force Cast Summon"] = {
113743,
},
["Evocazione: Ren"] = {
113744,
},
["Force Cast Summon Ren"] = {
113745,
},
["Abbandono Aura"] = {
113748,
},
["Canalizzazione Folletto del Legno"] = {
113749,
},
["Vortice dell'Acqua"] = {
113762,
123807,
},
["Lame Rugginose"] = {
113763,
113765,
},
["Calcio della Tempesta di Fuoco"] = {
113764,
113766,
},
["Brucia la Fune"] = {
113771,
},
["Sbuffo di Fumo"] = {
113777,
234620,
},
["Evocazione: Potenziata"] = {
113782,
},
["Lancio Scudo Antisommossa"] = {
113783,
121628,
121629,
},
["Frammentazione del Crocolisco"] = {
113790,
},
["Lancio Bersaglio di Arcieria"] = {
113791,
},
["Trasformazione del Crocolisco"] = {
113793,
},
["Benedizione dell'Acqua"] = {
113797,
},
["Canalizzazione Folletto dell'Acqua"] = {
113798,
124134,
},
["Rivitalizzazione Naturale"] = {
113804,
113805,
123836,
},
["Tempesta dell'Ira"] = {
113806,
115831,
115832,
119915,
122302,
123862,
123863,
159033,
159034,
},
["Teletrasporto Anti-Exploit"] = {
113817,
},
["Pugno del Falcone"] = {
113826,
401292,
401293,
},
["Evocazione: Syra Birra Furiosa"] = {
113835,
},
["Evocazione: Attori"] = {
113837,
},
["Force Cast Summon Actors"] = {
113839,
},
["Force Cast Summon Syra Alerage"] = {
113840,
},
["Cosmetic - Ready Thrown (Upper Body) Anim Kit"] = {
113841,
},
["Marchio della Rabbia"] = {
113843,
455850,
},
["Tiro Perfetto"] = {
113845,
},
["Ultima Spiaggia"] = {
113846,
209258,
},
["Massacro dei Deboli"] = {
113847,
},
["Anima Oscura: Instabilità"] = {
113858,
},
["Anima Oscura: Miseria"] = {
113860,
},
["Trasporto Tesoro"] = {
113863,
113874,
113875,
113876,
363697,
387070,
387082,
},
["Brace Rituale dei Kunzen"] = {
113864,
},
["Scudo d'Ossa Migliorato"] = {
113865,
374715,
},
["Scoppio Lampo"] = {
113866,
160066,
195636,
219679,
255645,
271741,
},
["Raggio Rituale dei Kunzen"] = {
113870,
},
["Spiriti Rotanti"] = {
113871,
113872,
},
["Rimozione Talento"] = {
113873,
127649,
127650,
},
["Area Rituale dei Kunzen"] = {
113877,
},
["Danni Rituali dei Kunzen"] = {
113879,
},
["Aura Sparizione Strisciatore dei Muri dello Sha"] = {
113887,
},
["Unsafe Passage: Arrow Visual Until Canceled (NE)"] = {
113888,
},
["Unsafe Passage: Arrow Visual Until Canceled (TA)"] = {
113889,
},
["Calcia Brace"] = {
113891,
},
["Trasporto: da Villaggio dei Pinnavitrea ad Alba Fiorita"] = {
113893,
},
["Piazzamento Fuochi d'Artificio"] = {
113897,
},
["0 Green Charge"] = {
113930,
},
["0 Purple Charge"] = {
113931,
},
["Cannone Pronto"] = {
113933,
},
["Rimuovi Trasporto Tesoro"] = {
113940,
},
["Creazione Stufato"] = {
113950,
},
["Caduta Oro"] = {
113951,
113954,
113956,
},
["Pisolino"] = {
113955,
318073,
318074,
318075,
},
["Inspire Crane Wing Defender"] = {
113958,
},
["Tempio della Gru - Trasformazione in Tormento della Disperazione"] = {
113960,
},
["Effetto Gemito di Disperazione"] = {
113961,
},
["Frecciata d'Aculei"] = {
113967,
},
["Servizio da Tè dei Pandaren"] = {
113968,
},
["Scacchiera dei Pandaren"] = {
113971,
},
["Servizio di Boccali Gemelli del Padre della Birra Quan Tou Kuo"] = {
113972,
},
["Bastone di Bambù del Padre della Birra Ren Yun"] = {
113973,
},
["Barile Vuoto del Padre della Birra Xin Wo Yin"] = {
113974,
},
["Specchio di Bronzo Lavorato"] = {
113975,
},
["Statuetta Funeraria di Porcellana Intarsiata d'Oro"] = {
113976,
},
["Barattoli dello Speziale"] = {
113977,
},
["Perla di Yu'lon"] = {
113978,
},
["Stendardo di Niuzao"] = {
113979,
},
["Ombrello di Chi-Ji"] = {
113980,
},
["Lancia di Xuen"] = {
113981,
},
["Manette della Ribellione"] = {
113982,
},
["Pietra Runica Spaccata dei Mogu"] = {
113983,
},
["Braccio di Terracotta"] = {
113984,
},
["Frusta d'Ossa Pietrificata"] = {
113985,
},
["Fregio del Re del Tuono"] = {
113986,
},
["Editti del Re del Tuono"] = {
113987,
},
["Amuleto di Ferro"] = {
113988,
},
["Ferro per Marchiare del Signore della Guerra"] = {
113989,
},
["Moneta dei Mogu"] = {
113990,
},
["Libro Mastro del Monumento Consumato"] = {
113991,
},
["Statuetta Quilen"] = {
113992,
130486,
},
["Anatomical Dummy"] = {
113993,
},
["CLICCAMI!"] = {
113995,
},
["Gemito di Disperazione"] = {
113998,
},
["Aculeo Osseo"] = {
113999,
321654,
321662,
321756,
339642,
339647,
339650,
339652,
1292613,
1292615,
1292616,
1292617,
1305703,
1305704,
1305705,
1305767,
1305768,
1305771,
1311772,
},
["Lancio Perforante"] = {
114004,
114017,
114020,
114021,
114086,
114087,
},
["Ruggito Profondo"] = {
114006,
173585,
218117,
},
["Fendiarmatura"] = {
114011,
},
["Anticipazione"] = {
114015,
344994,
},
["Scatto del Toro"] = {
114016,
114019,
114031,
174460,
178948,
187406,
255654,
255723,
306398,
309655,
309659,
314371,
356457,
356458,
},
["Manto d'Occultamento"] = {
114018,
115834,
115851,
115855,
262176,
264521,
264599,
264888,
275302,
297000,
297001,
297095,
360316,
471143,
},
["Scaglia Statua"] = {
114022,
},
["Ferita Feroce"] = {
114026,
115774,
140274,
236020,
236021,
334960,
368651,
},
["Aura Controllo Maestro dei Segugi"] = {
114027,
},
["Maschera di Qu Mo"] = {
114033,
},
["Affaticamento Arcano"] = {
114034,
},
["Controllo Maestro dei Segugi, Pausa Cane"] = {
114036,
},
["Applicazione Maschera di Qu Mo"] = {
114037,
},
["Esorcismo Manifestazione della Rabbia"] = {
114040,
},
["Controllo Maestro dei Segugi, Pausa Transizione"] = {
114041,
},
["Controllo Maestro dei Segugi, Pausa Morte"] = {
114042,
},
["Grindelia"] = {
114054,
114058,
114060,
120013,
},
["Rimuovi Vuoti"] = {
114055,
},
["Visuale Fiamma dell'Anima"] = {
114057,
},
["Rapidità Fantasmagorica"] = {
114061,
114062,
},
["Flag Tracking Quest"] = {
114063,
118463,
234985,
267190,
278028,
286719,
371096,
423387,
423883,
425628,
425629,
425630,
425631,
428497,
428498,
428499,
428501,
428502,
428503,
428504,
428505,
428506,
428507,
431951,
432951,
447279,
1215022,
1246760,
},
["Rimuovi Tracciamento Missione"] = {
114064,
},
["Cavalca Yak"] = {
114065,
114793,
},
["Lava Yak"] = {
114067,
},
["Force Cast Wash Yak"] = {
114068,
},
["Post Celerità"] = {
114071,
},
["Profumo di Pino"] = {
114072,
},
["Osso (Cosmetico)"] = {
114076,
114077,
},
["DENTI GROSSI E AFFILATI!"] = {
114078,
114080,
114109,
},
["Turbine d'Osso"] = {
114079,
},
["Sequenza Malvagia"] = {
114085,
},
["Sferzata di Vento"] = {
114089,
147051,
},
["Coniglio di Lunacupa"] = {
114090,
},
["Sferzata di Vento Mano Secondaria"] = {
114093,
},
["Anima della Foresta"] = {
114107,
114108,
114113,
158476,
158477,
158478,
168250,
168255,
},
["Evocazione: Yak Rapito"] = {
114115,
},
["Cosmetic - Rope (Breath -> LeftHand, Demon Creator)"] = {
114116,
},
["Eccesso Scimmiesco"] = {
114117,
114140,
},
["Quest - Jade Forest (Gauging Our Progress: Shokia Credit)"] = {
114127,
},
["Quest - Jade Forest (Gauging Our Progress: Kiryn Credit)"] = {
114136,
},
["Attacco Yak"] = {
114137,
},
["Quest - Jade Forest (Gauging Our Progress: Rivett Credit)"] = {
114138,
},
["Brama di Sangue Ribollente"] = {
114141,
114148,
114155,
},
["Pozza di Rabbia Eruttante"] = {
114146,
},
["Slap Slap"] = {
114149,
},
["Incantesimo Abbandono Missione"] = {
114151,
},
["Spirito Indistruttibile"] = {
114154,
1256763,
1256765,
},
["Evocazione: Esposizione di Jombo"] = {
114156,
},
["Martello della Luce"] = {
114158,
114918,
114919,
122773,
135517,
158402,
158411,
158412,
160420,
160426,
215382,
215383,
414966,
427441,
427453,
429826,
1217116,
1235934,
1246643,
},
["Studio"] = {
114159,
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
392063,
392118,
392779,
392780,
392781,
392782,
392783,
392784,
392785,
392786,
392787,
392788,
392789,
392923,
393123,
393124,
393125,
393126,
393127,
393128,
393129,
393130,
393131,
393132,
393133,
393134,
393135,
393136,
393137,
393138,
393139,
393140,
393141,
393142,
393144,
393145,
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
409538,
409540,
409544,
409545,
409547,
409549,
409550,
409551,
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
453883,
454023,
454355,
454358,
454451,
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
1243844,
1250888,
1251165,
1251166,
1251168,
1251672,
1251673,
1251674,
1251675,
1258394,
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
1294802,
1294806,
1294808,
1294809,
1294810,
1294812,
1294813,
1294816,
1294818,
1294819,
1309200,
1309202,
},
["Quest - Jade Forest (Gauging Our Progress: Riko Credit)"] = {
114161,
},
["Prisma Sacro"] = {
114165,
114852,
114862,
114870,
114871,
121551,
121552,
},
["So Much Fury: Pool of Fury 01"] = {
114167,
},
["Evocazione: Mandria di Yak Consacrati"] = {
114169,
114501,
},
["Pastore di Yak"] = {
114171,
114534,
},
["Pozza di Rabbia"] = {
114172,
},
["Sparizione Mandria di Yak Consacrati"] = {
114173,
},
["Morte di Sgorio di Carne"] = {
114177,
},
["Sgorbio di Carne"] = {
114178,
},
["Suicidio Orrore di Carne"] = {
114179,
},
["So Much Fury: Pool of Anger 04"] = {
114180,
},
["Protezione Scarlatta"] = {
114185,
114219,
},
["Utilizzo Veicolo Sedile 1"] = {
114186,
},
["Timer Aura"] = {
114187,
},
["Sparizione Posto 2"] = {
114188,
},
["Lilian Voss Intro Beam Left"] = {
114194,
},
["So Much Fury: Cosmetic Beam to Jinyu Consumables"] = {
114195,
},
["Trasporta Giada"] = {
114196,
},
["Lilian Voss Intro Beam Right"] = {
114199,
},
["Lilian Voss Intro Beam Center"] = {
114200,
},
["Canalizzazione Introduzione Gandling"] = {
114201,
},
["So Much Fury: Cosmetic Shadowbolt to Fury Leviathan"] = {
114204,
},
["Stendardo Teschiato"] = {
114206,
385348,
385377,
},
["Trasporto: da Muraglia Serpeggiante a Cima della Statua"] = {
114210,
},
["Trasporto: da Cima della Statua a Muraglia Serpeggiante"] = {
114211,
},
["Disarcionamento"] = {
114215,
},
["Binan Village: Area Trigger A Talk Controller Aura"] = {
114217,
},
["Trasporto - da Colle dei Gruggatori a Altura di Ka Pao"] = {
114218,
},
["Binan Village: Area Trigger E Talk Controller Aura"] = {
114220,
},
["Dummy Evocazione"] = {
114221,
},
["Binan Village: Area Trigger Mayor Talk Controller Aura"] = {
114224,
},
["Fine Introduzione"] = {
114225,
},
["Lilian Cosmetic"] = {
114231,
},
["Carico di Giada"] = {
114233,
},
["Binan Village: Area Trigger G Talk Controller Aura"] = {
114240,
},
["Bocciolo di Morte"] = {
114241,
114242,
119887,
119888,
119890,
119944,
119945,
215761,
215763,
215836,
218415,
219196,
337651,
337653,
337655,
341693,
455190,
455192,
455230,
455231,
},
["Binan Village: Area Trigger Apothecary Talk Controller Aura"] = {
114244,
},
["Posizionamento Cimelio"] = {
114245,
},
["Cosmetic Channel"] = {
114252,
145431,
145479,
147392,
147449,
151839,
164714,
225782,
231433,
287547,
337217,
1225822,
1252439,
1252446,
1255201,
1271695,
1271696,
1271697,
},
["Pre-Battle Meditation Initialize"] = {
114253,
},
["Classe Congedata"] = {
114254,
},
["Kun-Lai Pass: Area Trigger Commander Talk Controller Aura"] = {
114256,
},
["Richiamo del Segugio"] = {
114259,
114260,
114390,
124927,
},
["Jinyu Mere: Area Trigger Questgivers Talk Controller Aura"] = {
114261,
},
["Boss Cane Affamato"] = {
114265,
},
["Colpa Opprimente"] = {
114272,
362481,
},
["Evocazione: Essenza dello Sha"] = {
114273,
},
["Effetto Genera Essenza dello Sha"] = {
114275,
},
["Trasformazione Essenza dello Sha"] = {
114276,
},
["So Much Fury: Fury Leviathan Dies"] = {
114277,
},
["Forma di Treant"] = {
114282,
176295,
201171,
},
["Orecchio Sanguinante"] = {
114283,
},
["Imposta Rimpiazzo Animazione Leproratto Saltante"] = {
114284,
},
["Viloscenità"] = {
114285,
},
["Blinking Explosion Cosmetic"] = {
114287,
114289,
},
["Piazzamento Munizioni"] = {
114288,
},
["Blinking Explosion Fuse"] = {
114290,
},
["Birra Esplosiva"] = {
114291,
116027,
441518,
453810,
},
["Evocazione: Capra da Battaglia"] = {
114292,
114294,
},
["Gravity Well Pet Trigger"] = {
114293,
},
["Energia Pura"] = {
114297,
126973,
},
["Tesla Arcs"] = {
114298,
114303,
114304,
},
["Forma Astrale"] = {
114302,
},
["Cosmetic - Stunned Sleep (Sleep Anim with Stun Head)"] = {
114305,
},
["Impatto Missile Tormento dello Sha"] = {
114306,
},
["Missile dello Sha"] = {
114307,
128790,
},
["Player Summon Paos"] = {
114315,
},
["Cosmetic - Heal (Kneeling)"] = {
114325,
},
["Spirit Camo"] = {
114326,
},
["Presa della Giada"] = {
114331,
},
["Tavola dell'Oracolo"] = {
114332,
114348,
},
["Presagio dell'Imperatore: Rivela Pannello 1"] = {
114334,
},
["Presagio dell'Imperatore: Rivela Pannello 2"] = {
114335,
},
["Detect Quest Invis 5"] = {
114336,
},
["Detect Quest Invis 6"] = {
114337,
},
["Ritirata!"] = {
114342,
114345,
153157,
191436,
191437,
191439,
},
["Jade Mines Arrival Event: Dust Explosion Effect"] = {
114343,
},
["Jade Mines Arrival Event: Dust Explosion Trigger"] = {
114344,
},
["Monkey Idol: Explode Idol 001"] = {
114346,
},
["Non Rimpicciolirmi Nuovamente"] = {
114347,
},
["Evocatore Cucciolo di Leproratto 1"] = {
114351,
114352,
},
["Evocatore Cucciolo di Leproratto 2"] = {
114353,
114354,
},
["Evocatore Cucciolo di Leproratto 3"] = {
114356,
114357,
},
["Evocatore Cucciolo di Leproratto 4"] = {
114358,
114359,
},
["Evocatore Cucciolo di Leproratto 5"] = {
114360,
114361,
},
["So Much Fury: Pool of Anger 05"] = {
114362,
},
["Evocatore Salterino (Esplosivo)"] = {
114363,
114364,
},
["Hoptallus Keg Scene"] = {
114366,
},
["Hoptallus Screech Sound"] = {
114367,
},
["Devastazione Suprema"] = {
114370,
},
["Evocazione: Pao 01"] = {
114375,
},
["Pa Pao Transform 01"] = {
114383,
},
["Fiamma Innata"] = {
114384,
114447,
},
["Carbonatazione"] = {
114386,
115003,
116162,
116164,
116168,
116170,
},
["Evocazione: Pao 02"] = {
114387,
},
["Evocazione: Pao 03"] = {
114388,
},
["Sha Ping Paos"] = {
114389,
},
["Pao Uccide Sha"] = {
114392,
},
["Scouting Report 02: Anduin Credit"] = {
114396,
},
["Candela Ardente"] = {
114399,
},
["Candela Nera"] = {
114400,
114411,
114412,
114473,
},
["Binan Village: Area Trigger Admiral Taylor Talk Controller Aura"] = {
114402,
},
["Tentacoli del Vuoto"] = {
114404,
131037,
131038,
131039,
189421,
245049,
251285,
277595,
369063,
1250691,
1269866,
1269878,
},
["Binan Village: Area Trigger General Nazgrim Talk Controller Aura"] = {
114405,
},
["Fiamma Crescente"] = {
114410,
114435,
440652,
440653,
},
["Ragni Infestanti"] = {
114418,
},
["Raggio della Meditazione"] = {
114420,
},
["Pei-Back: GT to Huanying"] = {
114421,
},
["Diserbante"] = {
114427,
},
["Controerbacce"] = {
114429,
},
["Semina delle Spore"] = {
114430,
},
["Bonifica Terreno"] = {
114431,
114483,
114624,
},
["Pei-Back: Cancel Spiritbound"] = {
114433,
},
["Rimozione Aura (Subset)"] = {
114436,
},
["Boss Emote - Cinematic"] = {
114438,
},
["Lancio Candela"] = {
114439,
189805,
211956,
261179,
407201,
407202,
456746,
461836,
},
["Pei-Back: GT to Pei-Zhi"] = {
114440,
},
["Cosmetic - Smoking Corpse (Chest)"] = {
114444,
},
["Rising Flame Visual 2"] = {
114445,
114446,
},
["Cura Mal di Pancia"] = {
114450,
},
["Cosmetic - On Fire"] = {
114452,
},
["Evocazione: Carretto con Yak, Fattorie -> Tempio"] = {
114453,
},
["Evocazione: Yak, Fattorie -> Tempio"] = {
114454,
},
["Raffica di Lame"] = {
114456,
217221,
217222,
217226,
221866,
221867,
221876,
222543,
222596,
222600,
222604,
222605,
222615,
222670,
222686,
222688,
222690,
257870,
257871,
279030,
280293,
280295,
325056,
325057,
325058,
325074,
325082,
329103,
},
["Impronte Sospette Identificate"] = {
114457,
},
["Bolla Frizzante"] = {
114458,
114459,
},
["Evocazione: Totem della Tempesta"] = {
114462,
127011,
},
["Muro di Schiuma"] = {
114466,
114467,
},
["Schiumata"] = {
114468,
114470,
},
["Granchi"] = {
114471,
},
["Baluardo di Lame"] = {
114472,
114476,
},
["Fiamma Lampeggiante"] = {
114474,
203949,
393308,
},
["Pelle come Cera"] = {
114479,
},
["Idle Anim Dummy"] = {
114485,
},
["Al Lavoro"] = {
114486,
186310,
189193,
255134,
263194,
446029,
453055,
469977,
1227346,
1278125,
1297042,
},
["Bersaglio Calcio Volante"] = {
114495,
},
["Afferra Carrozza"] = {
114496,
},
["Glassfin Village War Prep"] = {
114497,
},
["Bomba della Tigre: RIFLESSA"] = {
114498,
},
["Tiger Bomb Interact Summon"] = {
114499,
},
["Weed War II: Training Complete"] = {
114503,
},
["Salta sulla Marmotta"] = {
114505,
},
["Pest Problems: Summon Marmot N"] = {
114507,
},
["Pest Problems: Summon Marmot S"] = {
114508,
},
["Pest Problems: Summon Insects N"] = {
114509,
},
["Pest Problems: Summon Insects S"] = {
114510,
},
["Pest Problems: Get Sprayed"] = {
114511,
},
["[DNT] Quest Complete: A Fizzy Fusion TRACKER"] = {
114513,
},
["Evocazione: Cane Perduto"] = {
114514,
},
["Benedizione della iuta"] = {
114516,
128081,
},
["Problemi di Marmotte"] = {
114517,
114573,
},
["Pest Problems: Summon Marmot Close"] = {
114523,
},
["Pest Problems: Get Sprayed Visual"] = {
114525,
},
["Martello (Cosmetico)"] = {
114530,
114531,
114532,
},
["Hammer Cosmetic"] = {
114533,
},
["Incenso da Viaggio"] = {
114535,
},
["Essenza dei Grumyan"] = {
114536,
},
["[DNT] Quest Complete: Fun for the Little Ones TRACKER"] = {
114539,
},
["Imboscata sul Percorso della Iuta"] = {
114544,
},
["Dardo di Birra"] = {
114548,
115650,
115651,
115652,
116155,
118104,
147345,
},
["Evocatore Salterino (Martello)"] = {
114553,
114554,
},
["Evocazione: Cane da Guardia"] = {
114555,
},
["Purgatorio"] = {
114556,
123982,
235308,
},
["Tempesta Totemica"] = {
114562,
},
["Tank Target Summon Trigger"] = {
114563,
},
["Tank Target Summon"] = {
114564,
},
["Cannone della Grande Bessa"] = {
114565,
114568,
},
["Bersaglio della Macchina d'Assedio"] = {
114570,
},
["Pest Problems: Training Complete"] = {
114575,
},
["Lancio Melone"] = {
114576,
114593,
294510,
368425,
},
["Evocazione: Melone"] = {
114577,
},
["Pergamena in Fiamme"] = {
114580,
127401,
127403,
},
["Teleport to Scenario Start"] = {
114583,
},
["Dusty Spot"] = {
114584,
},
["Veleno di Yoon"] = {
114586,
},
["Aquilone di Fung"] = {
114587,
},
["Lightning Channel [BACKUP]"] = {
114588,
},
["Usa Melone"] = {
114590,
},
["Incantesimo Guanto"] = {
114595,
},
["Rimuovi Incantesimo Guanti"] = {
114596,
},
["Strillo dello Sha"] = {
114599,
122527,
},
["Offerta Maestro Shang Xi"] = {
114600,
},
["Aura Evento Finale"] = {
114606,
},
["Cancel Final Event Aura"] = {
114607,
},
["Move to First Cairn"] = {
114609,
},
["Fiamma del Maestro"] = {
114610,
},
["Creazione Fiamma del Maestro"] = {
114611,
},
["Incenso di Gelsomino"] = {
114612,
},
["The Master's Flame, Cosmetic"] = {
114613,
},
["Incenso di Ramargento"] = {
114618,
114619,
127769,
127771,
},
["Glassfin Village Training Ping"] = {
114622,
},
["Creazione Pagamento del Maestro delle Spezie Jin Jao"] = {
114623,
},
["Creazione Pagamento del Commerciante Hoda Fah-Re"] = {
114625,
},
["Creazione Pagamento del Locandiere Lei Lan"] = {
114627,
},
["Creazione Pagamento di Lolo Lio"] = {
114628,
},
["Money Matters: Threatening Stance"] = {
114630,
},
["Farmhand Freedom: Summon Yaungol Overseer"] = {
114631,
},
["Incenso Curativo"] = {
114632,
167281,
167282,
410250,
},
["Incenso Rabbioso"] = {
114633,
},
["Sha Can Awe: Summon Anduin Guardian"] = {
114640,
132342,
},
["Aura della Speranza"] = {
114644,
1289629,
},
["Sguardo Penetrante"] = {
114646,
114650,
128056,
183135,
269797,
269798,
278665,
278795,
297003,
297053,
297057,
300768,
300784,
300785,
336497,
},
["Rimedio della Foresta"] = {
114648,
},
["Ricevi Rimedio della Foresta"] = {
114649,
},
["Scarica di Speranza"] = {
114651,
},
["Gallina Perduta"] = {
114652,
},
["Round 'Em Up: Interaction Spell"] = {
114653,
},
["Illusione Acquosa Rimossa"] = {
114655,
},
["Illusione Ardente Rimossa"] = {
114656,
},
["Yak Catturato"] = {
114661,
},
["Elisir del Ripristino di Blanche"] = {
114663,
121951,
122076,
},
["Round 'Em Up: Area Trigger Dummy"] = {
114665,
},
["Consegna Gallina Perduta"] = {
114667,
},
["Allontanamento Gallo in Amore"] = {
114669,
},
["Gallo in Amore"] = {
114670,
},
["Calcia Gallina Selvaggia"] = {
114671,
},
["Gallina Selvaggia delle Praterie"] = {
114672,
},
["Salto del Pollo"] = {
114673,
},
["Totem della Tempesta Passivo"] = {
114674,
},
["Smascheramento Marmotta"] = {
114676,
},
["Marmotta Camuffata"] = {
114677,
},
["Inseguimento Pollo: Crea Pollo"] = {
114678,
},
["Trasporto - da Villaggio dei Pinnavitrea a Altura di Ka Pao"] = {
114679,
},
["Getto Fiammeggiante d'Ombra"] = {
114688,
},
["Bomba Acida"] = {
114697,
115110,
115455,
115457,
115458,
330496,
448675,
448678,
448679,
448722,
449839,
449848,
451994,
452027,
454000,
},
["Summon Amberleaf Troublemaker"] = {
114698,
},
["Nuova Granata Sacra della Resistenza"] = {
114706,
},
["Cosmetic - Chef's Hat visual for Yaungol"] = {
114707,
},
["Percent Stat Buff"] = {
114708,
},
["Forcecast Summon Amberleaf Troublemaker"] = {
114710,
},
["Beneficio di Tempra"] = {
114713,
},
["Zampa di Falco delle Pianure alla Griglia"] = {
114714,
},
["Liquore alla Mela"] = {
114715,
},
["Attack Power Buff"] = {
114716,
},
["Beneficio della Potenza Magica"] = {
114717,
},
["Beneficio della Celerità"] = {
114719,
},
["Beneficio di Velocità in Mischia e a Distanza"] = {
114720,
},
["Crit Buff"] = {
114721,
},
["Beneficio di Maestria"] = {
114722,
1245513,
},
["Vehicle: Hide Self and Passengers (Invis 1)(Broke)"] = {
114723,
},
["Spell Damage % Taken Debuff"] = {
114724,
},
["Reduce Armor 12 % Debuff"] = {
114727,
},
["Damage Taken % Debuff"] = {
114729,
},
["Reduce Damage Dealt Percent Debuff"] = {
114730,
},
["Reduce Cast Speed Percent Debuff"] = {
114732,
},
["Esplosione Barile di Petrolio"] = {
114737,
114890,
123767,
},
["Disattivazione Dono Giornaliere"] = {
114741,
},
["Brewback"] = {
114742,
},
["Snatch Master's Flame"] = {
114746,
},
["Leproratto Pestifero: Raccolta Radice"] = {
114747,
},
["Effetto Raggio Disperazione di Chi-Ji"] = {
114748,
},
["Leproratto Pestifero: Mangia Radice"] = {
114749,
},
["Attivazione Raggi Disperazione di Chi-Ji"] = {
114750,
},
["Pozione di Cura del Maestro"] = {
114752,
},
["Olio Sconsacrato"] = {
114761,
127562,
127563,
},
["Trasmutazione: Cuordifiume"] = {
114766,
},
["Trasmutazione: Giada Selvaggia"] = {
114767,
},
["Pozione di Mana del Maestro"] = {
114775,
},
["Trasmutazione: Onice Vermiglio"] = {
114776,
},
["Trasmutazione: Ametista Imperiale"] = {
114777,
},
["Trasmutazione: Radiosità del Sole"] = {
114778,
},
["Pozione della Fortuna"] = {
114779,
135855,
},
["Trasmutazione: Acciaio Vivente"] = {
114780,
},
["Trasmutazione: Diamante Primordiale"] = {
114781,
},
["Trasmutazione: Lingotto di Trillio"] = {
114783,
},
["Trasmutazione: Rubino Primordiale"] = {
114784,
},
["Evocazione: Tuffi"] = {
114788,
},
["Canto dell'Usignolo"] = {
114789,
},
["Lacrime di Piangente"] = {
114791,
},
["Hozen Piangente"] = {
114792,
},
["Graffio dei Pandaren"] = {
114796,
},
["Pozione Acida Poliformica"] = {
114800,
124293,
124294,
124295,
124934,
},
["Calcio Acrobatico"] = {
114805,
},
["Pugni Fiammeggianti"] = {
114807,
114808,
452134,
452136,
},
["Spruzzo Bolla"] = {
114811,
},
["Detonazione Acida Poliformica"] = {
114821,
},
["Testa della Tartaruga di Shen-Zin Su Emersa"] = {
114825,
},
["Serenata dell'Usignolo"] = {
114826,
},
["Rimuovi Uniforme"] = {
114839,
},
["Round 'Em Up: Flavor Yak Rope Channel"] = {
114840,
255536,
},
["Richiamo della Disperazione"] = {
114849,
},
["Effetto Richiamo della Disperazione"] = {
114850,
},
["Esplosione Colpo a Terra Impatto"] = {
114853,
},
["Call of Despair Target Picker [DNT]"] = {
114856,
},
["Esplosione Colpo a Terra"] = {
114861,
},
["Pozione della Forza Bruta"] = {
114874,
120125,
},
["Barile di Carburante"] = {
114875,
},
["Archery Target Dummy Ride Vehicle"] = {
114878,
},
["Squartamento Falco"] = {
114881,
},
["Consegna Missione"] = {
114883,
370565,
},
["See Shen-zin Su's Turtle Head Emerged"] = {
114885,
},
["See Shen-zin Su's Turtle Head Emerge"] = {
114888,
},
["Stone Bulwark Totem Passive"] = {
114889,
},
["See Shen-zin Su's Turtle Head Look Left"] = {
114892,
},
["Baluardo di Pietra"] = {
114893,
164597,
166584,
169732,
395871,
462844,
},
["Ammaliamento Daggin"] = {
114894,
},
["Launch Quest - Yakity Yak"] = {
114895,
117769,
},
["General Trigger to Shen-zin Su + Talk Anim 0"] = {
114898,
},
["Fine Combattimento Onorevole"] = {
114901,
},
["Lanciafiamme (Cosmetico)"] = {
114902,
},
["Cosmetic Flames"] = {
114904,
114905,
114910,
160132,
},
["Di Corsa"] = {
114907,
},
["Velocità della Tigre"] = {
114909,
138645,
138855,
},
["Chow Farmstead: Area Trigger Farmer Chow Talk Controller Aura"] = {
114912,
},
["Breakin' Stuff"] = {
114914,
},
["Tempesta Fatua"] = {
114923,
114954,
114956,
187250,
187254,
187255,
188537,
188551,
188558,
188561,
189893,
240763,
240782,
240784,
240790,
260324,
260325,
260326,
260327,
},
["Serpent's Spine Post Apacolypse"] = {
114926,
},
["Purificazione del Fulmine"] = {
114927,
},
["Cosmetic Earthquake (10s)"] = {
114928,
},
["Birra di Frumento Gonfiante"] = {
114929,
},
["Birra Rifermentata Ribollente"] = {
114931,
140393,
},
["Birra Rifermentata Lievitante"] = {
114932,
},
["Birra Nera Schiumante"] = {
114933,
119418,
},
["Birra Nera Frizzante"] = {
114934,
},
["Risolutezza della Iuta"] = {
114935,
},
["Transizione Eroica"] = {
114936,
120193,
},
["Player Farm - Plot 1 Guardian Aura"] = {
114937,
},
["Player Farm - Plot 2 Guardian Aura"] = {
114938,
},
["Marea Curativa"] = {
114941,
114942,
127942,
127944,
143477,
143478,
145556,
145557,
146725,
146726,
146754,
146755,
255021,
270495,
270496,
},
["Freeze Anim (Ready 2H)"] = {
114946,
},
["Freeze Anim (Ready 2HL)"] = {
114947,
},
["Pila di Cadaveri"] = {
114951,
320857,
321108,
334119,
334182,
335007,
335008,
1287896,
},
["Accensione Incenso"] = {
114957,
442244,
1270474,
1271538,
1271548,
1300835,
},
["Freeze Anim (Combat Wound)"] = {
114958,
},
["Freeze Anim (Stun)"] = {
114959,
},
["Incenso: Iuta Bruciata"] = {
114960,
114961,
},
["Player Farm - Tutorial Quest - Getting the Seeds"] = {
114968,
},
["Animato"] = {
114969,
124338,
205650,
208870,
},
["A Zandalari Troll?: Soulraiser's Channel"] = {
114970,
},
["Tiger Bomb Target Picker"] = {
114981,
},
["Venti Impetuosi"] = {
114994,
123633,
124069,
135570,
135583,
136161,
136574,
136590,
136591,
136592,
136596,
137654,
137656,
137710,
137711,
171471,
171475,
171476,
191792,
191794,
191797,
191798,
191805,
192649,
200908,
217947,
218124,
218141,
218144,
218145,
218537,
218539,
225149,
266015,
268187,
268188,
367243,
376346,
382118,
383871,
384910,
384935,
384940,
384946,
385154,
400142,
417368,
451380,
451381,
451382,
451383,
451384,
467341,
1254670,
},
["Ira Naturale"] = {
114997,
168040,
169574,
169575,
176264,
207674,
372381,
420334,
423862,
423863,
470478,
474150,
1258976,
},
["Torcia di Fulmini"] = {
114998,
},
["Evocazione: Odio Avvinghiante"] = {
115002,
},
["Debuff Spam Test"] = {
115005,
},
["Rabbia degli Hozen"] = {
115006,
},
["Dardo del Chi"] = {
115008,
118600,
118601,
119085,
119539,
253581,
},
["Energia Focalizzata"] = {
115009,
115433,
},
["Presa dell'Odio"] = {
115010,
},
["Raccolta Carico dei Grumyan"] = {
115011,
},
["Interazione Portatore"] = {
115012,
},
["Surclassalto"] = {
115013,
117917,
117918,
},
["Spore Mortali"] = {
115016,
116612,
},
["Gas delle Paludi"] = {
115017,
116560,
135494,
135495,
135496,
},
["Tocco Caricato"] = {
115020,
115021,
1236132,
1236161,
1236277,
1241242,
},
["Cavalca Raigonn"] = {
115022,
115023,
115085,
},
["Uovo Intatto di Gru"] = {
115027,
},
["Forma di Cavalcatura"] = {
115034,
210053,
},
["Viaggio da Erbalista di Ling-Ting"] = {
115037,
},
["Cattura Leproratto Dorato"] = {
115038,
},
["Devastazione della Terra"] = {
115039,
122142,
122143,
122144,
122145,
122146,
268078,
268079,
268216,
268218,
268219,
272758,
272759,
},
["Assalto degli Hozen"] = {
115041,
},
["Mogujia: Area Trigger Bao Jian Talk Controller Aura"] = {
115042,
},
["Uccisione - Uovo Intatto di Gru"] = {
115044,
},
["Player Farm - Tutorial Quest - Harvest"] = {
115047,
},
["Player Farm - Tutorial Quest - General Trigger to Yoon"] = {
115049,
},
["Great Wall Boss 3 Add Spawn Periodic Effect"] = {
115051,
},
["Great Wall Boss 3 Add Spawn Periodic Trigger"] = {
115052,
},
["Fattoria del Personaggio - Consigli Sparizione Cavolo Verde in Crescita"] = {
115053,
},
["Banchetto Feroce"] = {
115054,
115056,
126924,
126925,
134554,
134555,
314488,
443336,
443342,
443361,
443364,
443511,
450042,
450532,
1229474,
},
["Esplosivo"] = {
115055,
155612,
158371,
170518,
412651,
412652,
412653,
412662,
469987,
1239166,
1241182,
},
["Assalto della Birra Esplosiva"] = {
115058,
115075,
},
["Player Farm - Tutorial Summon Ripe Cabbage"] = {
115061,
},
["Raccolta Cavolo Verde Autofiorente"] = {
115063,
},
["Canto del Veggente del Fango"] = {
115065,
},
["Fattoria del Personaggio - Consigli Raccolta - Consigli Cavolo"] = {
115067,
},
["Grido di Frattaglia"] = {
115068,
},
["Noncuranza"] = {
115069,
124255,
322522,
324393,
},
["A Zandalari Troll?: Ribbon of Souls Fountain"] = {
115071,
},
["Espulsione del Dolore"] = {
115072,
115129,
122400,
122405,
123367,
322101,
322102,
322104,
344939,
451968,
},
["Coraggio Bruciante"] = {
115079,
},
["Artiglio Feroce"] = {
115083,
},
["Mount Speed Mod: 40% Ground Speed"] = {
115084,
},
["Veleno Furioso"] = {
115087,
},
["Sparkles Visual"] = {
115088,
},
["Player Farm - Criteria Debug - 00 All Untilled Soil"] = {
115089,
},
["Paura Frustrante"] = {
115093,
131375,
},
["Evocazione: Manifestazione della Paura"] = {
115094,
},
["Risucchio d'Acqua"] = {
115097,
124667,
},
["Ondata del Chi"] = {
115098,
132463,
132464,
132466,
132467,
173527,
173545,
282354,
282370,
282371,
282372,
282373,
283776,
283958,
283959,
283962,
283965,
450380,
450391,
},
["Blanche's Boomer Brew Power Button"] = {
115101,
},
["Evocazione: Sparizione Gran Sharlatano 001"] = {
115102,
},
["Evocazione: Guida Esperta"] = {
115115,
},
["Rianimazione Crociato Caduto"] = {
115139,
115140,
},
["Generazione Creatura - Mantid Volante"] = {
115141,
115142,
},
["Arciere Panda Uccisione Istantanea Mantid Volante"] = {
115146,
128514,
},
["Evocazione: Spiriti Potenzianti"] = {
115147,
},
["Summon Spirits Visual Periodic"] = {
115149,
},
["Evocazione: Effetto Spiriti"] = {
115150,
154272,
},
["Nebbia Curativa"] = {
115151,
119607,
119611,
125802,
126608,
127735,
130770,
144080,
148728,
239765,
263496,
347561,
387999,
448430,
1238851,
1242480,
1246150,
},
["Danza dell'Acqua"] = {
115152,
115153,
},
["Sospensione del Dolore"] = {
115155,
},
["Spirito Potenziante"] = {
115157,
},
["Fendente Rotante"] = {
115160,
115161,
156160,
156171,
156197,
156257,
},
["Permanent Feign Death (Drowned Anim Kit + Stun)"] = {
115162,
},
["Vedi Momo alla Muraglia Serpeggiante"] = {
115171,
},
["Nebbia del Sollievo"] = {
115175,
117899,
125759,
129952,
131121,
131572,
132218,
165129,
165510,
172826,
193778,
198533,
209195,
209525,
248887,
260170,
328283,
344239,
1260617,
1268958,
},
["Meditazione Zen"] = {
115176,
209153,
328682,
},
["Taxi Spline - Serpent's Spine to VotFW"] = {
115177,
},
["Ricongiunzione"] = {
115178,
157202,
217702,
217703,
461537,
},
["Apparizione Momo"] = {
115179,
},
["Ebbrezza"] = {
115180,
116330,
118022,
},
["Raffica d'Artigli"] = {
115183,
255211,
},
["Sfera della Paura (Passivo)"] = {
115187,
},
["Sfera della Paura"] = {
115188,
},
["Reazione Tossica"] = {
115195,
437625,
460133,
},
["Force Cast See Momo"] = {
115200,
},
["Monkey Idol Ritual Beam"] = {
115201,
115572,
115699,
},
["Birra Fortificante"] = {
115203,
120954,
122498,
201318,
243435,
292300,
325208,
388917,
458604,
},
["Sacrificio dello Sciamano Hozen"] = {
115206,
115256,
115257,
},
["Force Cast See Jade Serpent Ride"] = {
115207,
},
["Monkey Idol: Summon Hozen 001"] = {
115208,
},
["Sfere della Paura"] = {
115211,
},
["Taglio dei Tendini"] = {
115217,
322053,
},
["Preforma Idrolancia"] = {
115220,
},
["Evocazione: Rifugiato"] = {
115221,
115223,
115230,
115267,
115285,
},
["Disorientato"] = {
115226,
167831,
207342,
229600,
242085,
256050,
261435,
339683,
354330,
376392,
382025,
385185,
1243388,
1243389,
1287717,
1292702,
},
["Preforma Idrolancia Cima"] = {
115227,
},
["Sha Trash Visual"] = {
115228,
},
["Preforma Idrolancia Fondo"] = {
115229,
},
["Monkey Idol Impact"] = {
115235,
},
["Potenziamento Zombi"] = {
115239,
115249,
115250,
},
["Scudo del Vuoto Carica 1"] = {
115241,
},
["Scudo del Vuoto Carica 2"] = {
115242,
},
["Scudo del Vuoto Carica 3"] = {
115243,
},
["Player Farm - Despawn Crop"] = {
115244,
},
["Scudo dell'Ombra Carica 1"] = {
115245,
},
["Scudo dell'Ombra Carica 2"] = {
115246,
},
["Scudo dell'Ombra Carica 3"] = {
115247,
},
["Corruzione di Kunchon"] = {
115248,
},
["Monkey Idol: Explode Idol 002"] = {
115251,
},
["Monkey Idol: Explode Idol 003"] = {
115252,
},
["Spawn Visual"] = {
115253,
180976,
202679,
254267,
254273,
388314,
},
["Deposizione Uovo"] = {
115254,
134367,
255505,
340188,
},
["Trasformazione Potenziamento Zombi"] = {
115258,
},
["Deposizione Uova"] = {
115259,
255516,
367469,
367473,
368265,
1276388,
1276389,
1276390,
1313541,
1313542,
},
["Monkey Idol: Summon Hozen 002"] = {
115260,
},
["Monkey Idol: Summon Hozen 003"] = {
115261,
},
["Consuma Giovinezza"] = {
115263,
115280,
},
["Spear Fish - Miss"] = {
115264,
},
["Attivatore Inizio Carretto"] = {
115265,
},
["Forziere delle Anime Dimenticate"] = {
115272,
},
["Cauterizza Magie"] = {
115276,
173512,
},
["Barili sul Carretto con Yak"] = {
115283,
},
["Elisir Energizzante"] = {
115288,
},
["Ciclone dello Spirito"] = {
115289,
115290,
115291,
},
["Turbini"] = {
115292,
},
["Emersione dalla Neve - Kun-Lai"] = {
115293,
},
["Tè al Mana"] = {
115294,
115867,
115869,
173330,
197908,
459636,
},
["Guardia"] = {
115295,
128849,
171452,
173343,
263060,
263063,
272880,
385212,
395111,
1249564,
1253255,
1298064,
1304368,
1313549,
1319915,
1319916,
1324281,
1328705,
},
["Scaccianima"] = {
115297,
115299,
115304,
115305,
115548,
},
["Creatura - Incenso di Loto del Fuoco"] = {
115300,
},
["The Show Must Go On!: Surge Visual"] = {
115301,
},
["Quilen Freeze Standing Anim Kit"] = {
115302,
116412,
118468,
},
["Challenge Accepted: See Invis 15 Aura"] = {
115303,
},
["Birra di Pelleferrea"] = {
115308,
322119,
},
["Anima Scacciata"] = {
115309,
},
["Palingenesi"] = {
115310,
297850,
356722,
466806,
},
["Evocazione: Statua della Serpe di Giada"] = {
115313,
395487,
},
["Evocazione: Statua dello Yak Nero"] = {
115315,
163178,
},
["Stella da Lancio"] = {
115319,
},
["Stelle da Lancio"] = {
115320,
125512,
},
["Fattoria del Personaggio - Aura Area dei Consigli"] = {
115322,
},
["Codata"] = {
115326,
131626,
1249657,
},
["Player Farm - Tutorial Summon Untilled Soil"] = {
115327,
},
["Player Farm - Tutorial Summon Parched Cabbage"] = {
115329,
},
["Player Farm - Tutorial Summon Tilled Soil"] = {
115331,
},
["Player Farm - Tutorial Summon Growing Cabbage"] = {
115333,
},
["Evocazione: Ji"] = {
115335,
115336,
115494,
117597,
118500,
120749,
},
["Evocazione: Jojo"] = {
115337,
115338,
115495,
120345,
},
["Ping Jaluu"] = {
115342,
},
["Evocazione: Porta di Mandori PNG"] = {
115343,
},
["Trigger Mandori Gate NPCs"] = {
115345,
},
["Trigger Pei-Wu Gate NPCs"] = {
115346,
},
["Semina del Cavolo Verde Autofiorente"] = {
115347,
},
["Riduci Velocità di Movimento"] = {
115348,
115349,
},
["Ossessione Rabbiosa"] = {
115350,
127340,
},
["Evocazione: Porta della Foresta di Pei-Wu PNG"] = {
115351,
},
["Aura Guardiana Aysa"] = {
115352,
},
["Aura Guardiana Ji"] = {
115353,
},
["Aura Guardiana Jojo"] = {
115354,
},
["Zampata Ferina"] = {
115355,
385824,
},
["Assalto del Vento"] = {
115356,
115357,
145375,
262117,
1223950,
},
["Birichinata"] = {
115358,
},
["Evocazione: Assassino dei Mogu"] = {
115359,
115384,
},
["Assalto del Vento (Mano Secondaria)"] = {
115360,
},
["In Tents Channeling: Shield Generator"] = {
115367,
},
["Pesca con Lancia"] = {
115369,
},
["Suicidio Placido"] = {
115372,
149421,
163832,
167319,
173279,
177623,
186875,
204576,
241441,
241442,
245885,
257510,
257511,
257520,
257521,
257523,
257524,
258045,
258046,
265245,
265246,
283087,
283089,
290407,
291103,
291104,
291259,
291260,
298149,
325159,
328036,
328041,
331371,
339099,
344817,
346363,
349877,
349878,
349897,
352307,
352313,
352314,
361529,
361530,
361637,
362335,
362340,
362923,
363745,
363747,
366579,
373122,
373125,
456524,
1245160,
1245162,
1249819,
1250955,
1256755,
1256758,
1289091,
},
["Player Farm - Criteria Debug - All Tutorial Untilled"] = {
115383,
},
["Tutorial Seguito"] = {
115387,
},
["Morte della Carpa Guizzante"] = {
115389,
},
["Player Farm - Criteria Debug - All Tutorial Parched"] = {
115390,
},
["Player Farm - Criteria Debug - All Tutorial Growing"] = {
115391,
},
["Vampa di Mana"] = {
115394,
218449,
},
["Evocazione: Predone dei Mogu"] = {
115395,
},
["Birra dello Yak Nero"] = {
115399,
},
["Evocazione: Invocamorte dei Mogu"] = {
115400,
},
["Carrello Rifornimento di Ji-Lu"] = {
115402,
},
["Assalto dello Spirito di Giada"] = {
115405,
},
["Rimuovi Patto Necrotico"] = {
115406,
},
["Cortina d'Ombra"] = {
115407,
},
["Shadow Curtain Stalker Cosmetic"] = {
115409,
},
["Maledizione degli Shan'ze"] = {
115417,
},
["Forza Impetuosa"] = {
115419,
115421,
128137,
261825,
263776,
263777,
263778,
263779,
274822,
274829,
376467,
376475,
376755,
376760,
376767,
404461,
404465,
451580,
451582,
451585,
1251369,
1276798,
1289059,
1289062,
1289065,
1289086,
1289090,
1292460,
1310712,
1310713,
1310714,
1310715,
1310716,
1310717,
1311803,
1315239,
1327777,
},
["Trigger Hermit Hut NPCs"] = {
115420,
},
["Apparizione Spiritica Shan'ze"] = {
115423,
115432,
115434,
115439,
},
["Evocazione: He Piede Soffice"] = {
115424,
126846,
},
["Evocazione: Porta di Mandori"] = {
115426,
},
["Incantesimo Impresa Krastinovian"] = {
115427,
},
["Focus Energy Aura Canceller"] = {
115429,
},
["Cosmetic - Red Arrow"] = {
115431,
},
["Evocazione: Porta della Foresta di Pei-Wu"] = {
115435,
},
["Fendente Selvaggio"] = {
115436,
265019,
},
["Credito Porta di Mandori"] = {
115442,
},
["Credito Porta della Foresta di Pei-Wu"] = {
115443,
},
["Lilian Voss Achievement Spell"] = {
115444,
},
["Carretto di Ji-Lu"] = {
115445,
},
["See Quest Invis 29"] = {
115446,
128574,
},
["See Quest Invis 28"] = {
115447,
},
["See Quest Invis 27"] = {
115448,
},
["See Quest Invis 26"] = {
115449,
},
["Disintossicazione"] = {
115450,
173335,
209192,
218164,
},
["Liberazione Vecchio Gu Gu"] = {
115452,
116424,
},
["It Does You No Good In The Keg: Holding 8 Kegs"] = {
115454,
},
["It Does You No Good In The Keg: Holding 6 Kegs"] = {
115461,
},
["It Does You No Good In The Keg: Holding 4 Kegs"] = {
115462,
},
["It Does You No Good In The Keg: Holding 2 Kegs"] = {
115463,
},
["Sfera Curativa"] = {
115464,
123033,
123055,
125355,
128641,
128643,
128824,
163212,
202531,
205234,
224863,
386049,
386057,
},
["Evocazione: Carretto di Ji-Lu"] = {
115468,
},
["Carovana del Carretto sul Monte Neverest"] = {
115475,
},
["Muoviamoci"] = {
115479,
123733,
154955,
},
["Repellente d'Annata"] = {
115481,
},
["Malizia"] = {
115482,
147209,
147229,
1290779,
1290991,
1309774,
},
["Infestato!"] = {
115483,
},
["Player Farm - Summon Infested Green Cabbage"] = {
115484,
},
["Dimenante"] = {
115489,
203324,
203325,
},
["Fattoria del Personaggio - Evocazione: Cavolo Verde Dimenante"] = {
115490,
},
["Evocazione: Capanna dell'Eremita PNG"] = {
115491,
},
["In Tents Channeling: Jilvici Fire Beam"] = {
115499,
},
["Afferra Raccolto Dimenante"] = {
115503,
203311,
},
["Inizia Missione"] = {
115508,
234651,
},
["Pugno Tonante"] = {
115509,
455250,
},
["Trappola Spiritica Shan'ze"] = {
115510,
117741,
117743,
},
["Liberazione Grumyan"] = {
115512,
},
["Player Farm - Wiggling Demon Ping"] = {
115513,
},
["Evocazione: Yak di Ji-Lu"] = {
115514,
},
["Morte del Pesce Spinoso"] = {
115516,
},
["Balzo Incapacitante"] = {
115517,
115521,
},
["Player Farm - Summon Voracious Virmen"] = {
115518,
},
["Effetto Dimenante"] = {
115520,
},
["Spirito Frenetico"] = {
115523,
115524,
115542,
115570,
},
["Aura Attivatore Dimenante"] = {
115525,
},
["Evocazione: Yak di Ji-Lu 2"] = {
115526,
},
["Fuga del Pesce Spinoso"] = {
115527,
},
["Fendente Spirituale"] = {
115530,
},
["Catena Uncinata"] = {
115531,
115534,
138142,
151990,
151991,
152000,
152024,
156173,
156174,
156175,
176552,
178045,
178046,
},
["Cosmetic - Ball & Chain"] = {
115533,
},
["Evocazione: Aggressore dei Mogu"] = {
115538,
},
["Prigionieri Pandaren: Incantesimo Interazione"] = {
115540,
},
["Yak Muoviamoci"] = {
115541,
},
["Assalti Sbilancianti"] = {
115545,
273464,
273468,
273469,
387624,
387625,
389975,
},
["Istigazione"] = {
115546,
116189,
118635,
173338,
196727,
202517,
204181,
209892,
394311,
},
["Piazzamento Esplosivo"] = {
115550,
150459,
156329,
156360,
156361,
156362,
156364,
238699,
305538,
305558,
},
["Barrels of Fun: Wear Barrel Visual"] = {
115553,
},
["Rabbia dei Quilen"] = {
115561,
},
["Spinta Scimmia"] = {
115562,
},
["Player Farm - Wiggling Crop Complete Script Cast"] = {
115563,
},
["Sparizione Visuale"] = {
115564,
},
["Player Farm - Wiggling Crop Complete"] = {
115566,
},
["Monkey Idol: Explode Idol 004"] = {
115567,
},
["Explode Statue Demon Creator Forcecast"] = {
115568,
},
["Player Farm - Crop Appears Poof"] = {
115571,
},
["Evocazione: Esploratore Shandaren"] = {
115577,
},
["Lampo d'Acciaio"] = {
115579,
115581,
115582,
115614,
115615,
115616,
115617,
115627,
115629,
268352,
268355,
268356,
268357,
268359,
268373,
268408,
},
["Creatura - Visuale Neve dal Carro"] = {
115584,
},
["Trigger Snow Visual"] = {
115585,
},
["Lancio Amico"] = {
115587,
},
["Invitante"] = {
115588,
},
["Player Farm - Summon Alluring Cabbage"] = {
115589,
},
["Evocazione: Colosso Mantid"] = {
115590,
},
["Difendi Raccolto Invitante"] = {
115591,
},
["Dentro l'Insetto"] = {
115592,
},
["Player Farm - Summon Swooping Plainshawk"] = {
115594,
},
["Player Farm - Alluring Demon Ping"] = {
115595,
},
["Player Farm - Alluring Crop Complete Script Cast"] = {
115596,
},
["Player Farm - Alluring Crop Complete"] = {
115597,
},
["Colpisci Mogu in Faccia"] = {
115600,
},
["Evocazione: Combattente Hozen"] = {
115601,
},
["The Savior of Stoneplow: Bug Death"] = {
115603,
},
["Fanny"] = {
115605,
},
["The Savior of Stoneplow: Eye Injury"] = {
115608,
},
["Evocazione: Piccolo Sharlatano"] = {
115609,
},
["Auntie Stormstout Cosmetic"] = {
115618,
},
["Agguato del Bosco delle Maree"] = {
115619,
115620,
},
["Acque Conquistatrici"] = {
115622,
},
["Slogatura"] = {
115623,
},
["Jin'yu Corpse Cosmetic"] = {
115624,
},
["Difese Indebolite"] = {
115630,
159709,
167179,
418755,
},
["Maestria: Sequenza Combo"] = {
115636,
},
["Unstable Energy Cosmetic"] = {
115637,
},
["Sbavare"] = {
115639,
441517,
441519,
441529,
},
["Player Farm - Plot 1 Harvest Cooldown"] = {
115641,
},
["CSA Area Trigger Dummy Timer Aura, Self"] = {
115644,
118501,
},
["Player Farm - Plot 2 Harvest Cooldown"] = {
115645,
},
["Launch Quest - Silverback Payback"] = {
115653,
},
["Denti Affilati"] = {
115656,
115657,
126922,
170373,
175372,
},
["Saluto"] = {
115658,
146570,
146575,
146664,
148944,
175455,
191515,
191516,
213333,
213360,
220291,
220293,
220525,
220526,
241841,
377006,
402534,
444061,
444062,
454364,
454368,
454369,
466501,
1228429,
},
["Barrels of Fun: Explosion Check"] = {
115659,
},
["Colpo Speziato"] = {
115660,
},
["Schegge di Pietraverde"] = {
115661,
115662,
115663,
117761,
117762,
},
["Barrels of Fun: Eastern Oil Rig Kill Credit"] = {
115669,
},
["Monkey Idol: Abandon"] = {
115671,
},
["Arma Pilastro Animale"] = {
115672,
},
["Pogare"] = {
115674,
},
["Convinzione Sconfinata"] = {
115675,
},
["Attacco Ardito"] = {
115676,
115704,
115735,
115736,
115739,
115769,
120789,
120794,
120800,
120807,
120813,
122329,
122519,
122520,
220470,
220471,
261528,
261529,
351567,
433821,
},
["Barrels of Fun: Oil Gusher"] = {
115683,
},
["Barrels of Fun: Eastern Oil Rig Cosmetic Aura"] = {
115684,
},
["Barrels of Fun: Cosmetic Phasing Area Check"] = {
115685,
},
["Monkey Idol: Abandon 2"] = {
115686,
},
["Barrels of Fun: Southern Oil Rig Cosmetic Aura"] = {
115688,
},
["Barrels of Fun: Western Oil Rig Cosmetic Aura"] = {
115690,
},
["Impacchettamento Carico"] = {
115711,
},
["In Zattera"] = {
115716,
115841,
116032,
},
["Visuale Zattera, Base"] = {
115720,
},
["Lacrime dei Mogu"] = {
115724,
},
["Power Word: Barrier"] = {
115725,
146810,
},
["Player Farm - Summon Plump Green Cabbage"] = {
115726,
},
["Reversal: Lightning Fists"] = {
115730,
118302,
},
["Apertura Zipolo"] = {
115732,
},
["Evocazione: Portatore senza Carico"] = {
115737,
},
["Spirito della Lancia"] = {
115740,
},
["Spirito dello Scudo"] = {
115741,
},
["Spirito del Bastone"] = {
115742,
},
["Spirito del Pugno"] = {
115743,
},
["Rissa tra Ubriachi"] = {
115744,
},
["Pietra Solida"] = {
115745,
416233,
},
["Vildardo"] = {
115746,
130900,
131390,
173506,
174422,
174729,
181131,
181132,
181134,
181871,
183868,
186820,
193545,
195884,
199100,
200582,
211769,
215848,
215849,
217439,
217522,
217523,
217524,
217525,
217802,
224082,
229056,
229912,
230484,
230487,
235191,
235906,
235950,
236566,
237578,
238489,
238490,
239022,
240381,
240921,
241688,
241689,
241690,
241691,
248624,
248626,
249887,
254147,
389277,
423587,
1242355,
},
["Passo Falso"] = {
115747,
215655,
},
["Danza delle Lame"] = {
115748,
},
["Packless Packer Check"] = {
115749,
},
["Calcio Uragano"] = {
115753,
115754,
},
["Raffica di Scorte"] = {
115759,
115805,
115806,
116066,
},
["Detonazione del Chi"] = {
115761,
126644,
},
["Cappello da Pirata degli Hozen"] = {
115762,
},
["Imboscata d'Ombra"] = {
115763,
115765,
325245,
331818,
333353,
333442,
333443,
333444,
361189,
361191,
361192,
1272283,
},
["Vilsferzata"] = {
115770,
119913,
153234,
174872,
177120,
177121,
179652,
188011,
188125,
188505,
188512,
213447,
230403,
240914,
247604,
},
["Vera Forma"] = {
115771,
115791,
115792,
115827,
115828,
115829,
151334,
419661,
},
["Lame Scheggiate"] = {
115773,
},
["Grumyan Senza Carico"] = {
115777,
},
["Visuale Zattera, Procione"] = {
115779,
},
["Detonazione Ottica"] = {
115781,
119911,
133195,
133198,
133199,
169903,
170918,
173947,
173949,
173954,
174492,
174493,
174494,
174496,
174497,
174498,
211776,
211777,
211778,
219426,
253634,
253640,
253644,
},
["Packless Packer pack ping"] = {
115783,
},
["Packless Packer pack ping aura"] = {
115784,
},
["Creazione Innaffiatoio Arrugginito di Fung"] = {
115785,
},
["Barrels of Fun: Lit Fuse"] = {
115786,
},
["Sherp it Up Credit"] = {
115787,
},
["Astuzia"] = {
115788,
115809,
115812,
115813,
115814,
115816,
115825,
115826,
126750,
126751,
126752,
},
["Scudo Impervio di Ordo"] = {
115789,
},
["Creazione Repellente d'Annata"] = {
115794,
},
["Barrels of Fun: Southern Oil Rig Kill Credit"] = {
115795,
},
["Barrels of Fun: Western Oil Rig Kill Credit"] = {
115796,
},
["Ferite Mortali"] = {
115804,
201075,
201091,
213667,
246249,
378782,
410497,
1261062,
},
["Impatto Raffica di Scorte"] = {
115807,
115880,
115883,
},
["Ping Pacchi Grumyan"] = {
115810,
},
["Barriera Nullificatrice"] = {
115811,
115817,
115856,
120472,
156803,
163134,
163612,
183126,
183131,
264422,
462846,
462847,
462856,
},
["Controllo del Carrello"] = {
115815,
115900,
},
["Evocazione: Carnefice Mogu"] = {
115818,
115819,
115820,
115822,
},
["Inaridito"] = {
115824,
251787,
338137,
},
["Salvataggio Yombo"] = {
115835,
},
["Abilità della Matriarca"] = {
115838,
},
["Evocazione: Compagno di Yombo"] = {
115839,
},
["Sovraccarico di Cobalto"] = {
115840,
},
["Sovraccarico di Giada"] = {
115842,
},
["Sovraccarico di Diaspro"] = {
115843,
},
["Sovraccarico d'Ametista"] = {
115844,
},
["Credito per Salvataggio Yombo"] = {
115845,
},
["Easterly Rest: Area Trigger Shademaster Kiryn Talk Controller Aura"] = {
115847,
},
["Forcecast Yombo Rescue Credit"] = {
115849,
},
["Rapidità delle Corna Argentee"] = {
115850,
},
["Pietrificazione in Cobalto"] = {
115852,
115861,
115864,
131268,
},
["Ira dello Storno"] = {
115853,
},
["Yombo Yak: General Trigger to Yombo 01"] = {
115854,
},
["Tira!"] = {
115857,
},
["Player Farm - Summon Stubborn Weed"] = {
115858,
},
["Attivatore Periodico Cocciuto"] = {
115863,
},
["Cosmetic - Sit Chair High (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
115865,
},
["Rianimazione"] = {
115870,
149819,
155213,
180463,
180709,
180713,
203168,
210130,
210141,
210158,
210602,
228104,
229086,
234199,
250084,
259531,
280574,
287624,
287629,
302508,
307183,
307214,
307951,
307970,
307972,
310682,
311518,
319149,
323753,
323892,
328977,
346631,
376369,
376869,
386076,
386258,
386269,
386317,
410266,
420661,
420678,
424968,
426874,
1250009,
1250193,
1257716,
1257728,
1257729,
1311855,
},
["Evocazione: Kamu"] = {
115872,
},
["Risolutezza Furiosa"] = {
115876,
},
["Completamente Pietrificato"] = {
115877,
125091,
210138,
},
["Ragnetti Voraci"] = {
115878,
115881,
115884,
},
["Testarda"] = {
115894,
},
["Purificato col Fuoco"] = {
115895,
},
["Fuoco Purificatore"] = {
115896,
248422,
252066,
1266316,
1266618,
1312161,
1312290,
},
["Credito Missione Pastore di Yak"] = {
115897,
},
["Credito Pastore di Yak Forcecast"] = {
115898,
},
["Evocazione: Tigre Bianca"] = {
115901,
},
["Furia della Tigre Bianca"] = {
115903,
115960,
},
["Testa del Carrello"] = {
115904,
116488,
116490,
116491,
116492,
},
["Despawn Area Triggers"] = {
115905,
124044,
138175,
144200,
165609,
170844,
171034,
172595,
276861,
},
["Suolo Purificato"] = {
115906,
},
["Protezione del Santuario"] = {
115908,
117750,
117751,
},
["Manto del Rovesciamento"] = {
115911,
115958,
115972,
},
["Saggezza dei Quattro Venti"] = {
115913,
115916,
},
["Incenso da Viaggio - Evocazione: Incenso"] = {
115919,
},
["Yaungol Infestato dallo Sha: Infestato dallo Sha"] = {
115920,
},
["Snatch Master's Flame Say Trigger"] = {
115930,
},
["Catena Gnam Gnam"] = {
115938,
},
["Fendente Bestiale"] = {
115939,
118455,
118459,
268877,
433984,
433998,
},
["Ringhio Malvagio"] = {
115949,
},
["Preda"] = {
115957,
144285,
144286,
178503,
230383,
284586,
313193,
315043,
346188,
431332,
1225022,
1225026,
1225030,
1225157,
1225160,
1225173,
1225701,
1225784,
1227885,
1228279,
1228302,
1228315,
1228337,
1228340,
1230918,
1230922,
1231131,
1231134,
1235030,
1235035,
1237918,
1250947,
1256727,
1293476,
1296161,
},
["Salto sul Terreno Occupato"] = {
115961,
},
["Player Farm - Summon Squatting Virmen"] = {
115963,
},
["Mojo Vigoroso"] = {
115964,
},
["Protezione Cuccioli"] = {
115965,
115968,
},
["Player Farm - Occupied Demon Ping"] = {
115966,
},
["Player Farm - Occupied Soil Complete Script Cast"] = {
115967,
},
["Player Farm - Summon Occupied Soil"] = {
115969,
},
["Player Farm - Occupied Soil Complete"] = {
115970,
},
["Protetto"] = {
115971,
126741,
132103,
133249,
221484,
229584,
262305,
280072,
298013,
363582,
368860,
406304,
412754,
433412,
434396,
435443,
435584,
462132,
1250023,
1250061,
1312578,
},
["Unghiate Feline"] = {
115973,
},
["Fattoria del Personaggio - Evocazione: Cavolo Verde Ricoperto"] = {
115975,
},
["Ira della Serpe di Giada"] = {
115976,
115988,
},
["Crescita Eccessiva"] = {
115977,
151156,
167237,
172881,
172882,
172883,
173006,
173008,
173011,
203651,
203652,
219270,
227370,
322486,
322487,
328704,
328708,
337563,
337564,
337565,
338474,
338578,
344885,
344886,
344892,
359747,
359748,
359945,
419975,
422416,
429009,
441412,
441414,
441417,
441418,
441419,
441420,
441469,
1301989,
},
["Stretta Spirituale"] = {
115982,
116158,
118421,
},
["Player Farm - Summon Encroaching Weed"] = {
115985,
},
["Fulmine di Giada"] = {
115986,
116017,
117406,
120869,
126612,
},
["Player Farm - Reverse Cast Summon Encroaching Weed"] = {
115987,
},
["Ruggito Frantumante"] = {
115990,
146897,
147204,
155529,
158866,
175209,
176604,
211786,
211787,
211788,
211792,
},
["Player Farm - Smothered Crop Complete"] = {
115991,
},
["Erba Opprimente Tirata"] = {
115992,
},
["Bambole Vudù"] = {
115999,
116000,
},
["Porta della Carota"] = {
116005,
},
["Pietrificazione in Giada"] = {
116006,
116008,
116009,
131269,
},
["Pugno Folgorante"] = {
116007,
238131,
242387,
242390,
392985,
393565,
393566,
},
["Veleno della Luce di Giada"] = {
116010,
},
["Rabbia del Tuonapugni"] = {
116013,
},
["Epicentro"] = {
116018,
116040,
116937,
142551,
142552,
159043,
159044,
159045,
162277,
374819,
},
["Damage Self 30k"] = {
116020,
},
["Damage Self 100k"] = {
116021,
},
["Damage Self 10k"] = {
116022,
},
["Attivatore Sparizione Guida Esperta"] = {
116024,
},
["Sparizione Guida Esperta"] = {
116025,
},
["Febbre Gialla"] = {
116026,
183695,
256034,
},
["Grummle Threat Nuke"] = {
116028,
},
["Grummle Threat Nuke Aura"] = {
116029,
},
["Grummle Ambusher Threat Nuke"] = {
116030,
},
["Grummle Ambusher Threat Nuke Aura"] = {
116031,
},
["Ninna Nanna"] = {
116034,
},
["Rafting Visual, Bombs & Fishing Barrel"] = {
116035,
},
["Pietrificazione in Diaspro"] = {
116036,
116038,
116044,
131270,
},
["Player Farm - Summon Wild Green Cabbage"] = {
116037,
},
["Pietrificazione in Ametista"] = {
116057,
116060,
116063,
131255,
},
["Fiamme di Gormal"] = {
116070,
116071,
},
["Impatto Grande Idolo di Scimmia"] = {
116072,
},
["Flessione"] = {
116073,
306638,
306668,
311890,
466525,
},
["Sguardo Fiammeggiante della Scimmia Infuriata"] = {
116076,
},
["Evocazione: Rokko"] = {
116083,
},
["Colpo di Vite"] = {
116084,
},
["Controllo Visuale (Orda)"] = {
116085,
},
["Controllo Visuale (Alleanza)"] = {
116086,
},
["Incenso di Yak"] = {
116088,
},
["Evocazione: Yak Nero"] = {
116090,
142712,
},
["Forza dello Yak Nero"] = {
116091,
116096,
443110,
443112,
443113,
443127,
},
["Aldilà"] = {
116092,
117032,
196707,
273917,
322719,
334211,
334218,
334220,
334222,
334224,
334227,
},
["Incenso di Yak (Acceso)"] = {
116093,
},
["Inabilitazione"] = {
116095,
116706,
1254937,
1254938,
},
["Carica dello Yak"] = {
116098,
116099,
147385,
147386,
196728,
},
["The Hozen King: Summon Tassle"] = {
116101,
},
["The Hozen King: Summon Yakshoe 02"] = {
116102,
},
["The Hozen King: Summon Rabbitsfoot 01"] = {
116103,
},
["The Hozen King: Summon Exposition Controller"] = {
116104,
},
["The Hozen King: Summon Actors"] = {
116106,
},
["Player Farm - Wild Crop Dominated"] = {
116109,
},
["Player Farm - Wild Crop Complete"] = {
116110,
},
["Bomba da Pesca dei Goblin"] = {
116111,
},
["The Hozen King: Summon Chomp Chomp"] = {
116112,
},
["Impatto Bomba da Pesca dei Goblin"] = {
116113,
},
["Occupato"] = {
116114,
263998,
273302,
276034,
286945,
286975,
309515,
1282608,
},
["The Hozen King: Chomp Chomp Credit"] = {
116115,
},
["Player Farm - Summon Runty Green Cabbage"] = {
116116,
},
["Pigro"] = {
116117,
},
["Runty Crop Jump Proc Trigger"] = {
116118,
},
["Afferra Raccolto Pigro"] = {
116119,
},
["Runty Crop Complete"] = {
116120,
},
["Runty Crop Cleanup Aura"] = {
116137,
},
["Holed Up: Cosmetic Phasing Area Check"] = {
116138,
},
["Rabbia Sanguinosa"] = {
116140,
127953,
127955,
127956,
148295,
242952,
242953,
251937,
263187,
385827,
},
["Runty Crop Complete Script Cast"] = {
116141,
},
["Holed Up: Summon Jin Warmkeg"] = {
116145,
},
["Holed Up: Jin Warmkeg Aura"] = {
116146,
},
["Holed Up: Summon Mayor Firebough"] = {
116147,
},
["Holed Up: Summon Old Lady Fung"] = {
116149,
},
["Holed Up: Summon Sya Zhong"] = {
116151,
},
["Registro Veicolo Base del Maestro dei Segugi"] = {
116152,
},
["Potere Celestiale"] = {
116153,
},
["Pugni Fulminanti"] = {
116157,
116200,
116225,
116282,
116283,
116291,
116292,
116295,
118533,
118570,
124643,
},
["Runty Crop Boss Whisper"] = {
116159,
},
["Veleno Risplendente"] = {
116160,
},
["Trapasso"] = {
116161,
116166,
116195,
116260,
216094,
216108,
242866,
245205,
245213,
245249,
250841,
253032,
255441,
255442,
373025,
373026,
373033,
},
["Runty Visual: Cabbage"] = {
116165,
},
["Piccolo Sbuffo di Polvere"] = {
116169,
},
["Riposizionamento Cane 1"] = {
116171,
},
["Evocazione: Totem dello Spirito"] = {
116173,
116174,
116964,
},
["Schiuma"] = {
116178,
116179,
116182,
},
["Evocazione: Bambino 1"] = {
116190,
116196,
163602,
},
["Evocazione: Bambino 2"] = {
116191,
116197,
163603,
},
["Nebbia Tossica"] = {
116192,
116193,
116194,
117777,
117778,
144089,
300665,
300670,
300675,
},
["Cobalto Vivente"] = {
116199,
},
["Evocazione: Bambino 3"] = {
116201,
163604,
},
["Player Farm - Summon Tangled Green Cabbage"] = {
116215,
},
["Nebbia Soffocante"] = {
116217,
206702,
272004,
272005,
272006,
278823,
412331,
},
["CSA Area Trigger Dummy Timer Aura A"] = {
116219,
127973,
131599,
131654,
137519,
194571,
},
["CSA Area Trigger Dummy Timer Aura B"] = {
116220,
127974,
131600,
138041,
},
["CSA Area Trigger Dummy Timer Aura C"] = {
116221,
127975,
138053,
},
["Fendente Canino"] = {
116222,
},
["Schegge di Giada"] = {
116223,
},
["Denti Digrignati"] = {
116224,
357938,
},
["Lancio del Bottino"] = {
116226,
},
["Filo Sottile della Vita"] = {
116227,
121475,
},
["Riposizionamento Cane 2"] = {
116229,
},
["Aggrovigliato"] = {
116233,
203321,
},
["Pozza d'Ametista"] = {
116235,
130774,
132301,
},
["Raggio Viticcio Ingarbugliato"] = {
116236,
203320,
},
["Estirpazione Viticci"] = {
116242,
166522,
170025,
203318,
361589,
},
["Reverse Cast Tanglevine Beam"] = {
116243,
},
["Completa Raccolto Aggrovigliato"] = {
116248,
},
["Ali della Speranza"] = {
116252,
116253,
116254,
},
["Punta d'Odio"] = {
116255,
116256,
},
["Veleno di Smeraldo"] = {
116258,
},
["Yeast Spawn Cosmetic"] = {
116259,
},
["BLACKSMITHING TEMPLATE"] = {
116266,
},
["Incantesimo Impresa Leproratto Dorato"] = {
116270,
},
["Incantesimo Impresa Appiccicosa"] = {
116271,
},
["Esplosione Mina di Cobalto"] = {
116281,
},
["Schiaccia! Incantesimo Impresa"] = {
116286,
},
["Completamento Fase Finale"] = {
116289,
116290,
},
["Angoscia"] = {
116293,
202443,
202446,
239741,
239745,
239750,
305792,
305794,
306455,
309991,
317331,
326891,
356382,
356383,
357230,
357231,
1265650,
},
["Visuale Controllo"] = {
116296,
},
["Sparizione Cucciolo di Leproratto"] = {
116299,
},
["Giada Vivente"] = {
116301,
},
["Diaspro Vivente"] = {
116304,
},
["Evocazione: Leven Lamalborea"] = {
116306,
},
["Player Farm - Plots 5-8"] = {
116309,
},
["Player Farm - Summon Plot 3"] = {
116310,
},
["Player Farm - Summon Plot 4"] = {
116311,
},
["Player Farm - Summon Plot 5"] = {
116314,
},
["Player Farm - Summon Plot 6"] = {
116315,
},
["Player Farm - Summon Plot 7"] = {
116316,
},
["Scena Cambio Area Orda"] = {
116317,
},
["Leproratto Dorato (Cosmetico)"] = {
116320,
},
["Ametista Vivente"] = {
116322,
},
["Monkey Idol: Statue 1 Destroyed"] = {
116326,
},
["Monkey Idol: Idol Status Check"] = {
116327,
},
["Player Farm - Plot 3 Guardian Aura"] = {
116331,
},
["Player Farm - Plot 4 Guardian Aura"] = {
116332,
},
["Player Farm - Plot 5 Guardian Aura"] = {
116333,
},
["Player Farm - Plot 6 Guardian Aura"] = {
116334,
},
["Player Farm - Plot 7 Guardian Aura"] = {
116336,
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
["Animazione Nahassa Ferita"] = {
116342,
},
["Morso Febbrile"] = {
116343,
},
["Player Farm - Plots 9-12"] = {
116347,
},
["Morente"] = {
116348,
384640,
436197,
436198,
},
["Raccolta Lancia"] = {
116350,
116353,
1291452,
},
["Lancio Semi di Cavolo Verde"] = {
116356,
},
["Super Aratro"] = {
116357,
},
["Master Plow Effect - Untilled Soil"] = {
116358,
},
["Attivatore Carica Aratro"] = {
116359,
},
["Monkey Idol: Statue 2 Destroyed"] = {
116360,
},
["Monkey Idol: Statue 3 Destroyed"] = {
116361,
},
["Forza dello Spirito"] = {
116363,
274762,
274771,
274774,
387276,
},
["Velocità Arcana"] = {
116364,
116365,
116939,
},
["Boss Emote - PH"] = {
116368,
},
["Evocazione: Carpa Scarna"] = {
116369,
},
["Monkey Idol: Statue 5 Destroyed"] = {
116370,
},
["Pesca degli Hozen"] = {
116371,
119734,
},
["Trasporto Pesce"] = {
116375,
129661,
129722,
184091,
204006,
214064,
274513,
385849,
438942,
},
["USE ME"] = {
116391,
116395,
},
["Rimozione Portatore senza Carico"] = {
116400,
},
["Trigger Snow Visual (Off)"] = {
116402,
},
["The Show Must Go On!: Fire Rockets"] = {
116407,
},
["Pesce di Huck"] = {
116408,
},
["Forcecast Attack Me"] = {
116419,
},
["Physical Proc Trinket"] = {
116420,
},
["Barra Timer Meditazione"] = {
116421,
},
["Trinket Buff 1"] = {
116422,
},
["Hozen Scavenging Idle"] = {
116425,
},
["All Caster Proc Trinket"] = {
116426,
},
["Healer Proc Trinket"] = {
116427,
},
["Spell DPS Proc Trinket"] = {
116428,
},
["Medaglione del Grillo Canterino"] = {
116431,
116432,
117642,
117652,
},
["Medaglione della Vipera del Bosco"] = {
116435,
116436,
117643,
117653,
},
["Medaglione del Serpente Corallo"] = {
116437,
116438,
117644,
117654,
},
["The Show Must Go On!: Cannon A Aura"] = {
116440,
},
["The Show Must Go On!: Cannon A Kill Credit"] = {
116442,
},
["The Show Must Go On!: Reset Cannon Animation"] = {
116443,
},
["The Show Must Go On!: Cannon B Aura"] = {
116444,
},
["The Show Must Go On!: Cannon B Kill Credit"] = {
116445,
},
["The Show Must Go On!: Cannon C Aura"] = {
116446,
},
["The Show Must Go On!: Cannon C Kill Credit"] = {
116447,
},
["Medaglione dei Birra Calda"] = {
116448,
116449,
117645,
117655,
},
["Idolo di Vespa d'Ambra"] = {
116450,
116451,
117646,
117656,
},
["Emblema dal Guscio Perlato"] = {
116452,
116453,
117647,
117657,
},
["Emblema del Gerride Lacustre"] = {
116454,
116455,
117648,
117658,
},
["Emblema degli Zampa Verde"] = {
116456,
116457,
},
["Colpi della Vita"] = {
116460,
116461,
117650,
117660,
},
["Idolo di Giada Nebbiosa"] = {
116462,
116463,
117651,
117661,
},
["Pesce di Huck (Visuale)"] = {
116465,
129726,
},
["Holed Up: Goo Flow State Wheat Beer"] = {
116466,
},
["Negative Shark Grip Boss Emote"] = {
116861,
},
["Shado-Pan Retreat: Area Trigger Master Chong Talk Controller Aura"] = {
116469,
},
["Totem della Scimmia Infuriata"] = {
116470,
},
["Occhi dell'Idolo"] = {
116472,
121892,
122390,
},
["Evocazione: Mandria di Yak Grumyan"] = {
116473,
},
["Trappola a Spuntoni dei Lamasinuosa"] = {
116474,
},
["Prova Completata"] = {
116477,
188064,
},
["Evocazione: Carri"] = {
116478,
116479,
},
["Creazione Veicolo"] = {
116480,
160363,
},
["Esplosione Cestino"] = {
116482,
},
["Banana Dorata FX"] = {
116483,
},
["Banana Dorata"] = {
116484,
116485,
},
["Guida Veicolo"] = {
116489,
156336,
},
["Essenza Misteriosa"] = {
116497,
},
["Frammento Etereo"] = {
116498,
1222947,
},
["Cristallo Sha"] = {
116499,
},
["Disinnesco Trappola"] = {
116500,
},
["Abbandono Prova"] = {
116502,
},
["Bombe a Caduta"] = {
116503,
},
["Combattere per la Vita"] = {
116504,
116506,
},
["Piastrelle Energizzate"] = {
116505,
116507,
116509,
116541,
116542,
116561,
116579,
},
["Uccisione Grumyan"] = {
116511,
},
["Evocazione: Zhi"] = {
116517,
},
["Aura Zhi l'Armonioso"] = {
116519,
},
["Evocazione: Guerriero del Loto Dorato"] = {
116520,
116521,
},
["Lancio Zattera"] = {
116528,
},
["Disattivazione Potenza"] = {
116529,
127260,
127321,
263780,
311403,
1288117,
},
["Birra di Kobeyak"] = {
116532,
},
["Colpo allo Squalo"] = {
116533,
},
["Armatura Frontale"] = {
116537,
127479,
131421,
},
["Armatura Completa"] = {
116540,
},
["Visual: Punch Shark"] = {
116544,
},
["Esplosivi dei Troll"] = {
116545,
},
["Condotto Energetico"] = {
116546,
116598,
116604,
116661,
116663,
132265,
337724,
},
["Clear the Battlements: Spearthrower Spear Cosmetic"] = {
116547,
},
["Muro della Falange"] = {
116549,
135339,
},
["Frantumazione Energizzante"] = {
116550,
116556,
},
["Spostamento Scivolata"] = {
116552,
},
["Fuoco cannone"] = {
116553,
},
["Fuoco Contraerea"] = {
116554,
116555,
},
["Disattivazione Condotto Energetico"] = {
116558,
},
["Evocazione: Bomba dei Troll"] = {
116564,
},
["Lancia del Fulmine"] = {
116570,
116614,
116625,
},
["Benedizione del Gerride"] = {
116571,
},
["Armi Elettrificate"] = {
116580,
},
["Scintilla di Fuocobrado"] = {
116583,
116586,
116587,
116717,
116784,
116924,
116925,
},
["Ping Vecchio Gu Gu"] = {
116585,
},
["Cosmetic - Hiding Grummle Hat"] = {
116588,
},
["Aura Vecchio Gu Gu"] = {
116589,
},
["Nebbia del Ramingo della Sapienza"] = {
116590,
},
["Aura Ping Vecchio Gu Gu"] = {
116597,
},
["Reazione"] = {
116599,
272327,
290744,
290867,
300039,
300041,
300046,
},
["Reazione Rapida"] = {
116600,
},
["Timer Aura to Teleport"] = {
116601,
},
["Timer Aura to Update"] = {
116603,
},
["Corsa del Troll"] = {
116606,
116607,
116608,
120942,
},
["Scalata della Montagna"] = {
116609,
},
["Vedi Nebbia del Ramingo della Sapienza"] = {
116611,
},
["Vapori Turbinosi (Visual)"] = {
116613,
},
["Croc Tale: Summon Actor A"] = {
116618,
},
["Croc Tale: Summon Actor B"] = {
116619,
},
["Great Wall Boss 3 Big Add Spawn Periodic Effect"] = {
116620,
},
["Great Wall Boss 3 Big Add Spawn Periodic Trigger"] = {
116621,
},
["Croc Tale: Summon Actor C"] = {
116622,
},
["Croc Tale: Transform to Crocolisk"] = {
116623,
},
["Circolo di Giada"] = {
116624,
116632,
},
["Croc Tale: Transform to Fish"] = {
116626,
},
["Croc Tale: Transform to Shark"] = {
116627,
},
["Croc Tale: Transform to Hozen"] = {
116628,
},
["Croc Tale: Transform to Pandaren"] = {
116629,
},
["Croc Tale: Summon Controller"] = {
116630,
},
["Insegnamenti del Monastero"] = {
116645,
202090,
},
["Shark Ride Grip Aura"] = {
116668,
},
["Vivificazione"] = {
116670,
157851,
242693,
242694,
283006,
283775,
290817,
458601,
},
["Presa Salda"] = {
116671,
269442,
356151,
},
["Cervo Squalo"] = {
116672,
},
["Energia della Creazione"] = {
116673,
116805,
117734,
117735,
117766,
127758,
176794,
177478,
},
["Bersaglio Cascata d'Energia"] = {
116674,
},
["Shark Ride Periodic Energize Trigger"] = {
116679,
},
["Tè della Concentrazione del Tuono"] = {
116680,
231876,
},
["Shark Grip Periodic Controller Aura"] = {
116682,
},
["Spingi Margherita"] = {
116683,
},
["Aura Spingi Margherita"] = {
116684,
},
["Keg Bob-Omb!: Treelauncher Spear Cosmetic"] = {
116687,
},
["Avvertimento Getto d'Acqua"] = {
116695,
118029,
},
["Scarica Getto d'Acqua"] = {
116696,
118030,
},
["Trigger Random Water Spout"] = {
116697,
},
["Presenza di Chi-Ji"] = {
116701,
},
["Aura Presenza di Chi-Ji"] = {
116702,
},
["Cosmetic - Loot Sparkles LARGE (Mod Aura Vision 2)"] = {
116703,
},
["Dono Ceruleo della Gru Maestosa"] = {
116704,
},
["Compressione Tracheale"] = {
116705,
131772,
173320,
209150,
282315,
283774,
},
["Dono Bronzeo della Gru Maestosa"] = {
116707,
},
["Dono Cremisi della Gru Maestosa"] = {
116708,
},
["Dominio delle Fiamme"] = {
116711,
},
["Trinket Buff 2"] = {
116718,
},
["Trinket Buff 3"] = {
116719,
},
["Medaglione dell'Usurpatore"] = {
116720,
116763,
},
["Emblema dell'Usurpatore"] = {
116721,
116764,
},
["Medaglia dell'Usurpatore"] = {
116722,
116765,
},
["Fregio dell'Usurpatore"] = {
116723,
116766,
},
["Distintivo dell'Usurpatore"] = {
116724,
116767,
},
["Schianto di Fulmini"] = {
116725,
123795,
123798,
127252,
127467,
127552,
138271,
138272,
138273,
187874,
187878,
193730,
195592,
217856,
229471,
229479,
242284,
274085,
330757,
333964,
373487,
373494,
373535,
373555,
373557,
373565,
375451,
390361,
397358,
400635,
420301,
427514,
427515,
427516,
427517,
451456,
1252415,
1252433,
},
["Furia dei Denterotto"] = {
116738,
},
["Sacrificio dei Grumyan"] = {
116758,
},
["Calcio dell'Oscuramento!"] = {
116768,
},
["Difesa Concentrata"] = {
116778,
},
["Nube Tossica Titanica"] = {
116779,
116782,
116803,
118320,
118327,
},
["USEME"] = {
116780,
},
["Regaining Honor: Zhen's Banner - Player"] = {
116785,
},
["Fuoco di Archimonde"] = {
116787,
},
["Regaining Honor: Summon Zhen's Banner"] = {
116788,
},
["Imboscata della Scimmia"] = {
116792,
},
["Evocazione: Imboscata della Scimmia"] = {
116794,
116795,
116796,
},
["Cavalcatura degli Zandalari"] = {
116797,
116806,
116807,
116884,
},
["Cavalca Kher Shan"] = {
116798,
},
["Marchio Deposito di Kafa'goot"] = {
116799,
},
["Regaining Honor: Carrying Zhen's Banner"] = {
116800,
},
["AICast: Get Kafa'goot Beans"] = {
116801,
},
["Avatar di Giada"] = {
116802,
},
["Colpo Opportunistico"] = {
116808,
116809,
274254,
316322,
1217999,
},
["Evocazione: Getto d'Acqua"] = {
116810,
},
["Armatura Magnetica"] = {
116815,
117193,
},
["Infusione di Fuocobrado"] = {
116816,
116817,
116821,
116927,
116929,
116940,
271014,
271615,
460198,
},
["Magnetico"] = {
116818,
117195,
386756,
386773,
},
["Stato Imboscato"] = {
116820,
},
["Canale al Mondo degli Spiriti"] = {
116827,
122180,
122181,
},
["Regaining Honor: Zhen's Banner - Humongous"] = {
116828,
},
["Energia Concentrata"] = {
116829,
295246,
295248,
295251,
295252,
299335,
299337,
},
["Gruggamento"] = {
116830,
116831,
116832,
},
["Fendente Devastante"] = {
116835,
117003,
117005,
117006,
124946,
126032,
258186,
},
["Brama della Tigre"] = {
116841,
124009,
},
["Circolo di Pace"] = {
116844,
142895,
237371,
},
["Bananata"] = {
116845,
125311,
125317,
125321,
},
["Rolling Downhill: Quest Accept"] = {
116846,
},
["Tornado di Giada"] = {
116847,
148187,
163316,
163317,
237618,
261715,
281955,
443626,
451505,
},
["Consegna Barile Bomba"] = {
116848,
},
["Bozzolo di Vita"] = {
116849,
165128,
209194,
343744,
},
["Botta di Kafa"] = {
116863,
116958,
117164,
1254941,
1277385,
1277388,
},
["Calo di Kafa"] = {
116864,
116952,
},
["Effetto Pazzia da Kafa"] = {
116865,
},
["Pazzia da Kafa"] = {
116866,
116953,
},
["Teach Visual (DNT)"] = {
116882,
},
["Manto del Purgatorio"] = {
116888,
},
["Cambia Sedile -1"] = {
116891,
},
["Cambia Sedile -2"] = {
116894,
},
["Cambia Sedile -3"] = {
116895,
},
["Cambia Sedile -4"] = {
116896,
},
["Cambia Sedile -5"] = {
116897,
},
["Cambia Sedile -6"] = {
116898,
},
["Cambia Sedile -7"] = {
116899,
},
["Cambia Sedile -8"] = {
116900,
},
["Quest - Kun-Lai Summit - Summon Keg Bomb"] = {
116913,
},
["Barile Bomba"] = {
116914,
121010,
121011,
122425,
125279,
},
["Rolling Downhill: Keg Bomb Run -> Walk"] = {
116919,
},
["Rovesciamento: Scintilla di Fuocobrado"] = {
116922,
118307,
},
["Bomba della Tigre"] = {
116923,
117037,
117060,
},
["Keg Bob-Omb!: Keg Bomb Exit Spell"] = {
116928,
},
["Keg Bob-Omb!: Keg Bomb Exit Master"] = {
116930,
},
["Keg Bob-Omb!: Proximity Master"] = {
116933,
},
["Keg Bob-Omb!: Proximity Master Effect"] = {
116934,
},
["Mascotte Meccanica Armata"] = {
116935,
},
["Rovesciamento: Epicentro"] = {
116936,
118300,
},
["Rovesciamento: Velocità Arcana"] = {
116938,
118305,
},
["Evocazione: Gru Rossa"] = {
116941,
142716,
},
["Tiger Master Weapon Aura (Left)"] = {
116944,
},
["Tiger Master Weapon Aura (Right)"] = {
116945,
},
["Keg Bob-Omb!: Shoot Me Master"] = {
116950,
},
["Keg Bob-Omb!: Shoot Me Master Effect"] = {
116951,
},
["Pulsazione Energetica (Positiva)"] = {
116954,
},
["Pulsazione Energetica (Negativa)"] = {
116955,
},
["Teletrasporto Pandaren dell'Alleanza"] = {
116957,
},
["Keg Bob-Omb!: Cosmetic Shoot - Always Miss"] = {
116959,
},
["Fendente della Tigre del Vento"] = {
116960,
116961,
},
["Teletrasporto Pandaren dell'Orda"] = {
116962,
346952,
},
["Troll Grosso degli Zandalari"] = {
116966,
},
["Ali della Salvezza"] = {
116967,
},
["Arco Sinistro"] = {
116968,
},
["Morso Straziante"] = {
116970,
309801,
},
["Arco Destro"] = {
116971,
},
["Arco Centrale"] = {
116972,
},
["Cascata d'Energia"] = {
116973,
116975,
116976,
116978,
116991,
117318,
119722,
122198,
122199,
},
["Solchi degli Artigli"] = {
116974,
309760,
},
["Pietra Frantumante"] = {
116977,
309802,
334932,
},
["Gate of Winter's Blossom: Area Trigger Wu Kao Blake Talk Controller Aura"] = {
116979,
},
["Aura della Pietra Fortificante"] = {
116980,
},
["Ritorno Bomba della Tigre"] = {
116981,
},
["Frenesia Protettiva"] = {
116982,
145365,
161182,
175586,
},
["Gate of Winter's Blossom: Area Trigger Tiger Adept Leesa Li Talk Controller Aura"] = {
116983,
},
["Cradle of Chi-Ji: Summon Thelonius"] = {
116984,
},
["Cradle of Chi-Ji: Summon Kuo-Na"] = {
116986,
},
["Cradle of Chi-Ji: Summon Yan"] = {
116987,
},
["Gate of Winter's Blossom: Area Trigger Wu Kao Maikee Talk Controller Aura"] = {
116988,
},
["Trigger Ji Guardian Exit"] = {
116992,
},
["Fiamme d'Onice"] = {
116996,
},
["Diventa Ombra"] = {
116999,
},
["Ombra Evoluzione Boss"] = {
117001,
},
["Conversione nel Mondo degli Spiriti"] = {
117002,
},
["Avatar della Disperazione"] = {
117007,
},
["Rimpiazza Animazione Base"] = {
117008,
},
["Elementalista Primordiale"] = {
117013,
},
["Sal Chi-Chong"] = {
117015,
},
["Summon Aysa, Cave of Scrolls Intro COVER"] = {
117016,
},
["Challenge Accepted: See Invis 16 Aura"] = {
117017,
},
["Easterly Rest: Area Trigger Rivett Clutchpop Talk Controller Aura"] = {
117029,
},
["Trigger Jump to Front Right"] = {
117033,
},
["Trigger Jump to Front Left"] = {
117034,
},
["Trigger Jump to Back Right"] = {
117035,
},
["Trigger Jump to Back Left"] = {
117036,
},
["Trigger Continuous Water Spouts"] = {
117038,
},
["Easterly Rest: Area Trigger General Nazgrim Talk Controller Aura"] = {
117049,
},
["Casco Avanzato da Palombaro"] = {
117053,
},
["Credito Missione Getto d'Acqua"] = {
117054,
},
["Aura Geyser Getto d'Acqua"] = {
117057,
118031,
},
["Cradle of Chi-Ji: Friendly Aura"] = {
117074,
},
["Tigre del Vento"] = {
117078,
117079,
117089,
},
["Westerly Rest: Area Trigger Sully Talk Controller Aura"] = {
117082,
},
["Sogno del Somaro"] = {
117100,
},
["Westerly Rest: Area Trigger Mishka Talk Controller Aura"] = {
117107,
},
["Westerly Rest: Area Trigger Admiral Taylor Talk Controller Aura"] = {
117117,
},
["Scudo Aspirante"] = {
117203,
117209,
117240,
117716,
117717,
117736,
117740,
117744,
117754,
117763,
117781,
118071,
118384,
118523,
121296,
},
["Montante Destro"] = {
117215,
},
["Massa Critica"] = {
117216,
201668,
231630,
276900,
278407,
304841,
},
["Riflessi del Vuoto"] = {
117225,
},
["Furia Temperata"] = {
117275,
},
["Bomba della Tigre: ESPLOSIONE!"] = {
117279,
},
["Assalto del Mare Profondo"] = {
117287,
},
["Ritorno della Tigre del Vento"] = {
117298,
},
["Phase Transition (Shield)"] = {
117303,
},
["Capriola da Combattimento"] = {
117312,
117314,
117326,
},
["Cura Bramosa di Sangue"] = {
117313,
1283442,
},
["Evocazione: Cascata d'Energia"] = {
117338,
117339,
122200,
},
["Corruzione Opprimente"] = {
117351,
117353,
291233,
},
["Morsartiglio"] = {
117372,
129438,
},
["Fuga!"] = {
117380,
301902,
321371,
323420,
332128,
336171,
350180,
},
["Crogiolarsi nel Dolore"] = {
117385,
},
["Tiger Wind Target Picker"] = {
117391,
},
["Matrice Energetica (Negativa)"] = {
117393,
},
["Matrice Energetica (Positiva)"] = {
117394,
},
["A Fair Trade: Summon Kota Kon"] = {
117397,
},
["Summon Deep Sea Aggressor"] = {
117400,
},
["Forcecast Summon Deep Sea Aggressor"] = {
117403,
},
["A Fair Trade: Summon Burrberry"] = {
117404,
},
["Balzo Aggressivo"] = {
117407,
},
["A Fair Trade: Pick up Burrberry"] = {
117410,
},
["Drug Cookpot"] = {
117426,
},
["Torcia Roteante"] = {
117428,
},
["Bolle Verdi"] = {
117429,
},
["Visualizza Torcia Rotta"] = {
117432,
},
["Folgora Anguilla Dojan"] = {
117434,
},
["Desecration Sputter"] = {
117440,
},
["Perforazione del Mare Profondo"] = {
117456,
117467,
},
["Evocazione: Guardingo degli Acquitrini"] = {
117458,
},
["Evocazione: Torcia"] = {
117461,
174517,
174518,
},
["Raccolta Torcia"] = {
117469,
},
["Fiasca di Cura dei Pandaren"] = {
117472,
},
["Sta Venendo Verso di Noi!"] = {
117474,
117475,
},
["Rabbia Liquida"] = {
117476,
456933,
1304364,
},
["Attivatore Torcia"] = {
117477,
},
["Affondo Incombente"] = {
117485,
},
["Rubarma"] = {
117489,
},
["Scaglialance"] = {
117490,
1271948,
1277104,
1277108,
},
["Deep Sea Nightmare Completion, See Invis 10"] = {
117491,
},
["See Invis: Deep Sea Nightmare Completion"] = {
117492,
},
["Aysa Crashed Ship Guardian Aura"] = {
117496,
},
["A Fair Trade: Completion Event"] = {
117498,
},
["Forcecast Summon Aysa, Cinematic Intro"] = {
117499,
},
["Mistlurker Spawn"] = {
117502,
},
["Ombre Imperiture"] = {
117504,
117506,
117514,
117529,
250502,
250503,
},
["Xiao Li Healing Tracker Proc"] = {
117505,
},
["Xiao Heal Tracker Dummy"] = {
117508,
},
["Tocco dello Sha"] = {
117510,
117519,
181552,
},
["Phase Shift: Destroyed Fishing Village Intro State"] = {
117527,
},
["Quest - Kun-Lai Summit - Emergency Care:Award Heal Credit"] = {
117534,
},
["Ancient Evil Quest Abandon"] = {
117535,
},
["Fusione d'Ombra"] = {
117539,
117558,
117590,
391242,
391243,
391244,
},
["Xiao Follower Summon"] = {
117542,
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
["Riduci Accumulatore"] = {
117550,
117554,
},
["Deep Sea Boss Death Invis/Phase"] = {
117555,
},
["Cavalcami"] = {
117559,
117560,
117893,
117894,
369313,
369314,
},
["Fardello del Dubbio"] = {
117570,
117571,
362343,
},
["Ping Beast"] = {
117578,
134928,
},
["Mazzuola"] = {
117586,
259872,
288819,
},
["Evocazione di Golgoss: FX"] = {
117593,
},
["Ji Crashed Ship Guardian Aura"] = {
117598,
},
["Forcecast Summon Ji, Cinematic Intro"] = {
117600,
},
["Rabbia dello Sha"] = {
117609,
},
["Forcecast Cinematic Blackout"] = {
117610,
},
["Tiro Vincolante (Visuale)"] = {
117614,
118306,
},
["Cinematic End Credit/Teleport"] = {
117615,
},
["The Burlap Grind: Begin Ride"] = {
117621,
},
["Balzo Frantumante"] = {
117623,
117632,
444688,
444692,
444701,
},
["Suicide, No Blood, No Logging"] = {
117624,
290671,
},
["Quest - Kun-Lai Summit - Emergency Care:Escort Despawn Force"] = {
117641,
},
["Idolo degli Zampaverde"] = {
117649,
117659,
},
["Quest - Kun-Lai Summit - Emergency Care: Despawn Summons"] = {
117662,
},
["Evocazione: Piantine"] = {
117664,
119093,
131110,
},
["Vincolo del Dubbio"] = {
117665,
131498,
},
["Evocazione: Shadaren 1"] = {
117670,
},
["Spuntino di Hozen"] = {
117671,
117673,
},
["Hozen Snack - Stun and Trigger"] = {
117672,
},
["Utilizzo Veicolo Sedile 2"] = {
117674,
},
["Mano Pesante"] = {
117675,
117676,
156135,
156138,
179003,
179004,
416192,
1235088,
},
["Effetto Visuale Veleno"] = {
117678,
},
["Veleno di Scagliatorbida"] = {
117681,
},
["Ombre Cariche"] = {
117684,
117685,
},
["Trigger Ambush Event"] = {
117686,
},
["Evocazione: Guerriero Mogu"] = {
117689,
117742,
},
["Sha Mask - Anger"] = {
117691,
},
["Stendardo"] = {
117692,
255296,
378085,
394130,
394132,
394133,
394290,
394812,
394813,
394815,
421899,
422539,
422540,
422543,
},
["Frammento di Cristallo di Giada"] = {
117702,
},
["Evocazione: Sho Lien"] = {
117703,
},
["Bomba Fumogena!"] = {
117704,
},
["Urlo Esasperante"] = {
117708,
},
["Crush Trigger"] = {
117709,
},
["Vortice d'Energia"] = {
117713,
129472,
129473,
132233,
},
["Zampata della Disperazione"] = {
117715,
},
["Anima Fragile"] = {
117723,
},
["Carica Vortice"] = {
117727,
118965,
118983,
},
["Attraversamento Mortale"] = {
117730,
},
["Capobranco"] = {
117738,
117760,
140070,
197080,
202626,
202636,
289241,
317110,
345115,
452155,
452195,
},
["Alliance Hub Swap Scene"] = {
117745,
},
["Evocazione: Scintille Titaniche"] = {
117746,
},
["Aura Timer Teletrasporto"] = {
117755,
},
["Nazgrim Chat Timer Aura"] = {
117764,
},
["Trasporto - Picco Indomito -> Valle degli Imperatori"] = {
117768,
},
["Muro di Luce Pronto"] = {
117770,
117775,
},
["Mano Pesante (Passivo)"] = {
117771,
},
["Estrai Scudo"] = {
117776,
},
["Incornata!"] = {
117779,
},
["Ululato Selvaggio"] = {
117780,
155198,
155208,
},
["La guarigione di Shen-Zin Su"] = {
117783,
},
["Guarigione della Ferita di Shen-Zin Su"] = {
117784,
117932,
},
["Taylor Chat Timer Aura"] = {
117785,
},
["Macellazione Animale"] = {
117787,
},
["Energia Stabile"] = {
117789,
},
["Start Turtle Healed Scene"] = {
117790,
},
["Lancio Torce A"] = {
117792,
},
["Lancio Torce B"] = {
117794,
},
["Lancio Torce C"] = {
117796,
},
["Lancio Torce D"] = {
117798,
},
["Lancio Torce E"] = {
117800,
},
["Lancio Torce F"] = {
117802,
},
["Lancio Torce"] = {
117805,
446571,
},
["Wearing Torches"] = {
117806,
},
["Bastione del Potere"] = {
117809,
144569,
},
["Super-Desecration"] = {
117811,
},
["Jahesh Knockback"] = {
117813,
},
["Effetto Volontà dei Guardinghi degli Acquitrini"] = {
117815,
},
["Volontà dei Guardinghi degli Acquitrini"] = {
117817,
},
["Jahesh's Beam Shield"] = {
117820,
},
["Incenso di Iuta Acceso"] = {
117821,
},
["Cosmetic - Fireball to Random Loc"] = {
117822,
},
["Lancio della Birra"] = {
117830,
276213,
1238359,
},
["Pensiero Folle"] = {
117833,
},
["Delirio"] = {
117837,
222178,
233396,
233397,
249256,
295850,
},
["Zampata della Tigre"] = {
117840,
},
["Strengthened"] = {
117843,
},
["Remove Wreckage Ping"] = {
117848,
},
["Calcio dell'Ombra"] = {
117851,
117852,
},
["Ce l'ho!"] = {
117853,
},
["Opportunismo Crescente"] = {
117854,
132422,
},
["Relitto Abbandonato"] = {
117855,
},
["Summon Possessed Loose Wreckage"] = {
117857,
},
["Ox Target Summon"] = {
117859,
},
["Ox Target Summon Trigger"] = {
117860,
},
["Muro di Luce"] = {
117865,
117964,
117999,
},
["Campione della Luce"] = {
117866,
120268,
},
["Attacco dal Dorso Lucente"] = {
117867,
117872,
},
["Scatto dello Yak"] = {
117868,
117869,
},
["Tocco dei Titani"] = {
117870,
117874,
117875,
117876,
130287,
},
["Unbalanced Strike Periodic Check Forcecast"] = {
117871,
},
["Relitto Volante"] = {
117873,
},
["Lancia di Orbiss"] = {
117879,
},
["Evocazione: Calcio dell'Ombra"] = {
117883,
117884,
},
["Brew Bubble Visual"] = {
117890,
},
["Cibo per Pesci"] = {
117897,
117898,
222682,
},
["Blowing Off Steam"] = {
117900,
},
["Gather Steam"] = {
117901,
},
["Gather Steam Aura"] = {
117902,
},
["Visuale Spettrale"] = {
117904,
},
["Essenza Corrotta Superiore"] = {
117905,
118190,
},
["Maestria: Attaccabrighe Inafferrabile"] = {
117906,
},
["Maestria: Folata di Venti"] = {
117907,
},
["Ordine di Fiancheggiamento"] = {
117910,
},
["Flusso della Stabilità"] = {
117911,
117912,
},
["Annientamento Totale"] = {
117914,
129711,
132232,
},
["Energia Arcuata"] = {
117919,
117944,
117945,
258220,
258226,
1221483,
1221484,
},
["Attacchi Massicci"] = {
117920,
175745,
},
["Attacco Massiccio"] = {
117921,
175756,
},
["Ragazza Carina"] = {
117922,
},
["Evocazione: Taran"] = {
117927,
},
["Evocazione: Taoshi"] = {
117929,
119745,
121549,
121675,
121773,
122467,
124158,
125248,
129220,
129221,
138405,
138944,
302853,
},
["Soffio Paludoso"] = {
117931,
},
["Mists' Opportunity: Summon Orbiss"] = {
117937,
},
["Mists' Opportunity: Summon Golgoss"] = {
117938,
},
["Mists' Opportunity: Summon Arconiss"] = {
117939,
},
["Cosmetic - Caster Death"] = {
117940,
},
["Mists' Opportunity: Complete"] = {
117941,
},
["Espulsione Corruzione"] = {
117943,
117955,
117975,
144479,
144548,
145064,
258165,
258177,
258190,
258194,
},
["Cosmetic - Grummlecrate"] = {
117947,
},
["Circuito Chiuso"] = {
117949,
117951,
},
["Fighting Healer Rescued Aura"] = {
117950,
},
["Fulmine di Giada Crepitante"] = {
117952,
117953,
117959,
123333,
131576,
172724,
209181,
390255,
},
["Materializzazione Protettore"] = {
117954,
117958,
},
["Disarmo Trappole"] = {
117956,
},
["Soffio Celestiale"] = {
117960,
124947,
199640,
199641,
199656,
214411,
325210,
325212,
325213,
},
["Scudo Impervio"] = {
117961,
},
["Folgore di Giada Crepitante"] = {
117962,
449891,
},
["Quest - Start Funeral Event"] = {
117963,
},
["Quest - Kun-Lai Summit - Spawn Gravestone 2"] = {
117965,
},
["Quest - Kun-Lai Summit - Spawn Gravestone 3"] = {
117966,
},
["Quest - Kun-Lai Summit - Spawn Incense"] = {
117968,
},
["Shen-zin Su Pain Shake"] = {
117969,
},
["Quest - Kun-Lai Summit - Spawn Li Po"] = {
117970,
},
["Evocazione: Suna"] = {
117974,
},
["Quest - Kun-Lai Summit - Funeral:Escort Despawn Force"] = {
117978,
},
["Quest - Kun-Lai Summit - Funeral: Despawn Summons"] = {
117981,
},
["Veloce Come il Vento"] = {
117983,
195599,
195605,
260347,
},
["Troll Door Smasher Recoil"] = {
117985,
},
["Cancel Injured Sailor Rescue Aura"] = {
117987,
},
["Throw Loot"] = {
117995,
},
["Ruggito del Drago"] = {
118000,
163011,
167242,
177477,
189302,
290764,
412500,
},
["Controllo Visuale (Neutrale)"] = {
118001,
185401,
},
["Affronta Assalto"] = {
118002,
},
["Lancio della Banana"] = {
118006,
127412,
127413,
130803,
},
["Evocazione: Nuclei"] = {
118010,
118011,
118012,
118013,
118014,
118015,
118016,
},
["Abbandono Jung Duk"] = {
118017,
},
["Spectre Kill Credit"] = {
118020,
},
["Verifica Nucleo"] = {
118024,
},
["SpecialUnarmed w/ Gong Song"] = {
118026,
},
["Spruzzo d'Acqua di Shu"] = {
118027,
},
["Water Spout Laugh Trigger"] = {
118033,
128576,
},
["Risata dello Spirito dell'Acqua"] = {
118035,
},
["Sparizione Acqua e Terra"] = {
118037,
},
["Attaccamento alla Vita"] = {
118038,
236385,
315948,
},
["Terracotta Stone Cosmetic"] = {
118039,
138401,
},
["Terracotta Spawn Visual Spawned"] = {
118042,
},
["Morso Febbricitante"] = {
118043,
},
["Saccheggio"] = {
118045,
118047,
118049,
131190,
151797,
155380,
166787,
254389,
295637,
325798,
362928,
427300,
431680,
432526,
432527,
432528,
437470,
437639,
437682,
437683,
},
["Saccheggiato"] = {
118048,
118050,
118856,
},
["Controllo Nucleo"] = {
118052,
},
["Chomp Chomp Credit - Event"] = {
118056,
},
["Danni Vudù"] = {
118058,
118059,
},
["Terracotta Spawn Visual Skybeam Medium"] = {
118060,
},
["Permanent Feign Death (Sit High Anim Kit + Stun)"] = {
118062,
},
["Terracotta Spawn Visual Skybeam Small"] = {
118063,
},
["Terracotta Spawn Visual Skybeam Large"] = {
118065,
},
["Scimmia Infuriata!"] = {
118072,
},
["Ambulatorio Aperto"] = {
118076,
},
["Livello Equipaggiamento Modificato"] = {
118078,
},
["Incantesimo Servitore d'Ombra (Cosmetico)"] = {
118086,
138719,
},
["Evocazione: Sfera Servitore d'Ombra"] = {
118087,
},
["Gerride Azzurro"] = {
118089,
},
["Fumo negli Occhi"] = {
118090,
},
["Pursue Lowests Council"] = {
118095,
},
["Birrahaha"] = {
118099,
},
["Force Reaction Sparring Trainees BACKUP"] = {
118107,
},
["Force Reaction Jaomin Ro BACKUP"] = {
118108,
},
["Force Reaction Tushui Monks BACKUP"] = {
118109,
},
["Controllore Servitore della Paura"] = {
118110,
},
["Evocazione: Xiao Tu"] = {
118115,
118119,
},
["Alta Energia"] = {
118118,
},
["Carica del Nucleo"] = {
118120,
},
["Pioggia di Frecce"] = {
118121,
118122,
118138,
118151,
119525,
174632,
174633,
174635,
174637,
219287,
219288,
219289,
219291,
261572,
269324,
269325,
269334,
269338,
274937,
274939,
306774,
306777,
306779,
330102,
330103,
330111,
330112,
384476,
384477,
384479,
384866,
432239,
432353,
438965,
439559,
440021,
440032,
453258,
453261,
453264,
472537,
472546,
472548,
472556,
472567,
472570,
472632,
472634,
472668,
474668,
474669,
474671,
474686,
1216449,
1216450,
1216451,
1216454,
1261577,
1261590,
1261643,
1279950,
1279967,
1280012,
1297810,
1297811,
1297812,
},
["Tracciamento Nucleo"] = {
118124,
118129,
},
["Incenso al Giglio della Neve"] = {
118131,
118133,
127768,
127772,
},
["Vapori Stordenti del Giglio della Neve"] = {
118132,
},
["Evocazione: Servitore della Paura"] = {
118134,
},
["Intrappolato"] = {
118135,
118136,
118145,
136857,
263196,
265277,
269290,
346191,
364683,
408556,
408777,
412051,
440179,
463278,
1237380,
1247202,
1252101,
1259356,
1303827,
},
["Uccisione Istantanea Pioggia di Frecce"] = {
118137,
},
["Madre Rabbiosa"] = {
118139,
229904,
},
["Freccia Inchiodante"] = {
118141,
},
["Conchiglia Robusta"] = {
118142,
245638,
265133,
},
["Evocazione: Spirito della Valle"] = {
118143,
},
["Evocazione: Spirito Grato"] = {
118148,
},
["Evocazione: Spirito Turbolento"] = {
118149,
},
["Evocazione: Spirito della Tomba"] = {
118150,
},
["Gioco di Prestigio"] = {
118162,
145211,
295108,
341543,
381839,
391983,
397132,
413407,
},
["Fregato"] = {
118163,
},
["Terracotta Spawn Visual Spawn-In"] = {
118165,
},
["Transform: Invisible Stalker"] = {
118169,
228474,
271570,
},
["Cosmetic - Combat Attack Unarmed"] = {
118179,
153797,
},
["Cosmetic - Combat Attack Unarmed Special"] = {
118180,
},
["Cosmetic - Combat Attack Monk Off. Unarmed"] = {
118182,
},
["Cosmetic - Combat Attack Monk Off. Unarmed Off"] = {
118183,
},
["Cosmetic - Combat Attack Monk Off. Unarmed Special"] = {
118184,
},
["Impatto Bersaglio d'Allenamento"] = {
118185,
},
["Essenza della Paura Superiore"] = {
118186,
},
["Cosmetic - Combat Special Attack 2H"] = {
118187,
},
["Trigger Phase A1"] = {
118188,
},
["Trigger Phase A"] = {
118189,
},
["Essenza Corrotta"] = {
118191,
252061,
252062,
},
["Cosmetic - Combat Attack 2HL"] = {
118192,
},
["Rovesciamento: Risonanza Arcana"] = {
118194,
118304,
},
["Rovesciamento: Lancia Fiammeggiante"] = {
118197,
118308,
},
["Essenza della Paura"] = {
118198,
151137,
},
["Find Mei Kill Credit"] = {
118199,
},
["Find Wu Peng Kill Credit"] = {
118200,
},
["Cosmetic - Combat Attack Offhand (Thrust)"] = {
118201,
},
["Turtle Healed Cinematic Timer Aura"] = {
118202,
},
["Pipe Burst Visual"] = {
118203,
},
["Inactive Visual"] = {
118205,
119310,
},
["Rimuovi Attivazione"] = {
118219,
},
["Maschera dello Sha"] = {
118221,
},
["Lancio Perla"] = {
118222,
},
["Nebbie Logoranti"] = {
118223,
},
["Pozza dell'Armonia"] = {
118224,
118321,
118369,
},
["Luce Armoniosa"] = {
118226,
405799,
},
["Start Turtle Healed Stun/Phase Update"] = {
118232,
},
["Turtle Healed Phase Timer Aura"] = {
118233,
},
["Dispersione Misteriosa"] = {
118237,
},
["Frantumazione Eterea"] = {
118238,
},
["Frantumazione dello Sha"] = {
118239,
145944,
},
["Quest - Kiun-Lai Summit - Give Explosives"] = {
118245,
},
["Evocazione: Yalia"] = {
118246,
},
["Troll Scene - Reclaiming Thunder God"] = {
118249,
},
["Vaporizzatore"] = {
118251,
125899,
},
["The Mantidote: Mask Visual"] = {
118252,
},
["Visualizza Totem"] = {
118254,
},
["Generazione Pozza di Latte"] = {
118255,
},
["Presenza dello Sha"] = {
118258,
},
["Odio Cieco"] = {
118259,
145226,
145227,
145571,
145573,
145613,
},
["Pozzanghera Bollente"] = {
118260,
},
["Bitter Brew Aura"] = {
118262,
},
["Despawn Summons"] = {
118263,
207301,
208217,
230899,
230978,
358286,
},
["Cosmetic - Red Ghost Aura"] = {
118265,
},
["Abbandono"] = {
118266,
119069,
121971,
207860,
208172,
210060,
244753,
247473,
256159,
261941,
263068,
270440,
301903,
302724,
305283,
320849,
339678,
344491,
363512,
363513,
363862,
363863,
365525,
365526,
366630,
366637,
367566,
387078,
407845,
440945,
447223,
460640,
471000,
472431,
1217012,
1241919,
1260278,
1281871,
1293954,
1295829,
},
["Perdita Periodo di Attenzione"] = {
118269,
},
["Povere di Caffè"] = {
118270,
},
["Aroma di Caffè"] = {
118272,
118278,
},
["Periodo di Attenzione Perso"] = {
118274,
},
["Grandy"] = {
118276,
},
["Seeker's Folly Weather - Heavy Snow"] = {
118277,
},
["Combattimento d'Acqua"] = {
118279,
},
["Elementale del Fuoco Primordiale"] = {
118291,
383421,
},
["Evocazione: Mascotte da Combattimento"] = {
118301,
},
["Energie Radianti"] = {
118310,
118313,
118992,
122741,
},
["Scudo dei Mogu"] = {
118314,
121242,
},
["Quest - North Fissure Kill Credit"] = {
118315,
},
["Quest - East Fissure Kill Credit"] = {
118317,
},
["Quest - South Fissure Kill Credit"] = {
118318,
},
["Inactive Visual Freeze"] = {
118319,
},
["Elementale della Terra Primordiale"] = {
118323,
},
["Armonia"] = {
118329,
118332,
128182,
},
["Venti Favorevoli"] = {
118331,
198369,
198370,
},
["Acciaio Danzante DND"] = {
118333,
},
["Sussurro al Vento"] = {
118336,
},
["Massi di Neve"] = {
118338,
},
["Frusta di Vento"] = {
118339,
},
["Quest - The Fall of Shai Xu - Summon Lawspeaker"] = {
118341,
},
["Quest - Kun-Lai Summit - The Fall of Shai Xu: Despawn Summons"] = {
118344,
},
["Via del Vento"] = {
118346,
},
["Mastro Birraio Back Keg"] = {
118348,
},
["Scarica d'Odio"] = {
118349,
124257,
},
["Infusione Armoniosa"] = {
118351,
},
["Snow Boulder to Bounce"] = {
118352,
},
["Imboscata Rapida"] = {
118353,
118355,
},
["Whisperwind Periodic"] = {
118354,
},
["Generatore di Massi di Neve (Visuale)"] = {
118356,
},
["Quest - Unsettled Spirit - Kill Credit"] = {
118362,
},
["Snow Boulder to End"] = {
118363,
},
["Quest - Father and Son Reunion - Summon Wu-Peng"] = {
118364,
},
["Energizzazione 1/s"] = {
118365,
},
["Quest - Fall of Shai Hu - Unit Frame"] = {
118366,
},
["Assalto delle Cento Zampe"] = {
118367,
118368,
},
["Tagliagola"] = {
118370,
},
["Marchio Tracciante"] = {
118383,
},
["Assalto Rapido"] = {
118385,
128238,
141190,
141199,
246121,
246180,
257462,
333841,
442914,
442917,
},
["Rovesciamento: Scudo Aspirante"] = {
118386,
118389,
118464,
118465,
118471,
},
["Interiora di Ferro"] = {
118387,
},
["Blocco di Pancia"] = {
118388,
},
["Summon Sha Precast"] = {
118392,
118508,
118971,
119005,
},
["Evocazione: Sha"] = {
118393,
118422,
118970,
134439,
398296,
398298,
},
["Evocazione: Agnello Ribelle"] = {
118394,
},
["Fuori dai Confini -> Foresta di Giada (Alleanza)"] = {
118396,
},
["Fuori dai Confini -> Foresta di Giada (Orda)"] = {
118398,
},
["Fuga dalle Grinfie"] = {
118400,
},
["Boogaloo di Boom"] = {
118401,
140890,
},
["Lancio Boom Boom"] = {
118402,
140891,
},
["Boogaloo che fa Boom"] = {
118403,
140894,
},
["Consumato dall'Odio"] = {
118406,
127470,
128813,
},
["Giovane Castoro"] = {
118413,
},
["Istrice"] = {
118414,
},
["Giovane Procione"] = {
118417,
},
["Piccolo Gerride"] = {
118418,
},
["Piccola Lontra"] = {
118419,
},
["Cerca Difensori"] = {
118423,
},
["Raggio del Nucleo"] = {
118430,
},
["Potenziamento Rabbioso"] = {
118431,
},
["Hozen Boomstick Back Pack"] = {
118432,
140895,
},
["Primo Assalto"] = {
118434,
325069,
325381,
330681,
330783,
},
["Scatola Boom"] = {
118436,
},
["Esplosione d'Ombra (Cosmetico)"] = {
118437,
159167,
186854,
},
["Aura Guardiana Odio Ribollente"] = {
118439,
},
["Boom Boom in Scatola"] = {
118440,
},
["Nuvola di Polvere dell'Urna Rotta"] = {
118445,
},
["Evocazione: Lha-Po"] = {
118447,
},
["Quest - Kun-Lai Summit - Shai Hu Kill Credit"] = {
118453,
},
["Benedizione della Grande Madre"] = {
118454,
},
["Destinazione Finale"] = {
118469,
},
["Restart Engine"] = {
118476,
},
["Energizzazione Verga"] = {
118484,
118487,
118492,
118684,
118761,
118904,
},
["Phase Transition (Spear)"] = {
118485,
},
["Phase Transition (Staff)"] = {
118486,
},
["Attivazione Verga"] = {
118488,
},
["Desiderio Espresso"] = {
118496,
},
["Lancio Moneta"] = {
118497,
138170,
173930,
177475,
238566,
345053,
345055,
},
["Luccichio della Moneta"] = {
118498,
},
["Turbine di Braccio Pruno"] = {
118502,
},
["Morte dall'Alto"] = {
118505,
126743,
126744,
142232,
142263,
142264,
142265,
144126,
144208,
144210,
147010,
152150,
156327,
156527,
160156,
160157,
163786,
164061,
173021,
173022,
175245,
175246,
175247,
178070,
178153,
178236,
215212,
269512,
269513,
283019,
311767,
311774,
1216709,
1216734,
1216735,
1216743,
1216747,
1227426,
1227430,
1244098,
1250732,
1253310,
1277696,
},
["Ispirazione dello Sha"] = {
118507,
},
["Occhio Malvagio"] = {
118509,
118510,
161940,
1264005,
1276730,
},
["Cannoneer Spawn"] = {
118511,
},
["Colpo di Bastone"] = {
118512,
},
["Assalto Pietrificante"] = {
118514,
},
["Mogu Ghost Cosmetic"] = {
118516,
134090,
},
["Sputo di Seta"] = {
118518,
129916,
},
["Trappola di Seta"] = {
118519,
448111,
448116,
448250,
},
["Kill Credit - Kang Bramblestaff"] = {
118520,
},
["Posseduto dalla Rabbia"] = {
118521,
118775,
118987,
121154,
131901,
},
["Detonazione Elementale: Colpo Critico"] = {
118522,
},
["Schianto di rabbia"] = {
118525,
},
["Blocco di Pietra"] = {
118529,
177626,
196161,
204899,
204905,
313762,
313763,
313765,
},
["Dardo Spirituale"] = {
118530,
121224,
136509,
151253,
154450,
294453,
322767,
323057,
326319,
341084,
348020,
417310,
1216135,
1270408,
1299464,
1299465,
},
["Squarcio Infetto"] = {
118532,
222484,
277035,
396325,
},
["Celestial Boss Status Checker"] = {
118534,
118536,
},
["Eruzione dello Sha"] = {
118535,
118537,
118626,
118629,
130061,
130062,
130063,
130065,
130066,
130069,
133558,
133559,
133566,
133567,
133570,
135300,
395869,
397503,
},
["Dominio Rapido"] = {
118538,
118539,
129434,
},
["Evocazione: Odio dello Sha"] = {
118543,
},
["Assalto di Panico"] = {
118544,
},
["Benedizione dei Branchiafosca (Cosmetico)"] = {
118545,
},
["Evocazione: Onda della Serpe (N)"] = {
118549,
},
["Barile da Combattimento"] = {
118550,
131732,
},
["Evocazione: Onda della Serpe"] = {
118551,
},
["Da Carne in Pietra"] = {
118552,
127249,
129782,
203685,
250499,
300722,
309055,
314587,
314589,
314591,
319602,
319603,
327411,
328206,
},
["Colpo di Coda"] = {
118555,
127935,
130781,
196287,
232297,
275341,
381357,
383722,
385386,
385905,
405971,
1231061,
1299461,
},
["Pace"] = {
118559,
134875,
},
["Doppio Colpo"] = {
118561,
126556,
126568,
126572,
203412,
203414,
203486,
260402,
325232,
336963,
468877,
469490,
469491,
469601,
473370,
1220398,
1220399,
1220447,
1223085,
},
["Flusso di Vita"] = {
118564,
118566,
},
["General Trigger to Shen-zin Su + Talk Anim 1"] = {
118571,
},
["General Trigger to Shen-zin Su + Turn Head"] = {
118572,
},
["Digrigno"] = {
118573,
118576,
266288,
455487,
1323192,
1328843,
},
["Salto a Molla"] = {
118578,
118579,
130398,
},
["Liberazione Spirito"] = {
118580,
191316,
192615,
221859,
221860,
232027,
232073,
232074,
232075,
232076,
232077,
234833,
234834,
234836,
234837,
234838,
234839,
234841,
234842,
234843,
234844,
234845,
234846,
234847,
234849,
234850,
234851,
234852,
234854,
234855,
234856,
234857,
234858,
245096,
254041,
1292788,
},
["Portale dello Spirito"] = {
118581,
118661,
},
["Sguardo Accusatorio"] = {
118582,
118583,
352535,
},
["Kill Credit - Brewmaster Chani"] = {
118588,
},
["Quest - The Fall of Shai Xu - Summon Shai Hu"] = {
118589,
},
["Acqua (Cosmetico)"] = {
118595,
},
["Protezione di Zian"] = {
118596,
},
["Batosta!"] = {
118597,
},
["Lancio Sementi"] = {
118602,
},
["Kill Credit - The Streetfighter"] = {
118603,
},
["Medaglione dell'Incarnazione della Nebbia"] = {
118606,
118616,
},
["Medaglione Blu"] = {
118607,
118617,
},
["Medaglione Distintivo"] = {
118608,
118618,
},
["Medaglione del Mazzuolatore"] = {
118609,
118619,
},
["Medaglione della Gru Canterina delle Radure"] = {
118610,
118620,
},
["Intaglio della Creatura della Seta"] = {
118611,
118621,
},
["Emblema dell'Archivista"] = {
118612,
118622,
},
["Piuma della Gru Cacciatrice di Carpe"] = {
118613,
118623,
},
["Piuma delle Radure"] = {
118614,
118624,
},
["Idolo della Cacciatrice della Giungla"] = {
118615,
118625,
},
["Rianimazione Guardia Imperiale"] = {
118628,
},
["Olio di Guariss"] = {
118630,
118631,
},
["Bagno di Rabbia"] = {
118633,
},
["Medicinale della Giungla"] = {
118634,
},
["Scudo dell'Ira"] = {
118638,
205082,
},
["Sfera Curativa di Ashyo l'Astuto"] = {
118639,
118640,
},
["Kill Credit - Ken-Ken"] = {
118641,
},
["Ruthers Aura"] = {
118642,
},
["Violenza di Ghen-Ghen"] = {
118644,
118645,
},
["Presa del Lottatore"] = {
118647,
},
["All'Angolo!"] = {
118648,
},
["Afferrato con un Rampino!"] = {
118649,
},
["Crescita Gigante - 500%"] = {
118652,
141920,
},
["Forcecast Body Slam"] = {
118653,
},
["A terra!"] = {
118654,
},
["Lancio dell'Anguria"] = {
118657,
129088,
},
["Lancio Esplosione Perla"] = {
118659,
},
["Mossa Divincolante"] = {
118663,
},
["Coda Rotante"] = {
118665,
},
["Annullamento Verghe"] = {
118668,
},
["Mano alle Scorte"] = {
118671,
118673,
},
["Fase 1"] = {
118677,
1227401,
1273408,
},
["Danni Discepolo di Tian"] = {
118678,
},
["Onore al Santuario"] = {
118680,
},
["Corpo Estraneo!"] = {
118681,
},
["Putting My Foot Down!"] = {
118682,
},
["Coda a Molla"] = {
118686,
},
["Secchio Rinfrescante"] = {
118687,
},
["Graffio!"] = {
118693,
},
["Acqua Purificata"] = {
118714,
},
["Raffica del Berserker"] = {
118715,
118736,
212166,
212179,
},
["Fase 3"] = {
118716,
1225222,
1273378,
},
["Aquilone dei Pandaren"] = {
118737,
130985,
247124,
283673,
},
["Saltello Frenetico"] = {
118748,
118749,
},
["Medaglione della Foresta Scomparsa"] = {
118750,
118762,
},
["Emblema della Foresta Scomparsa"] = {
118751,
118763,
},
["Medaglia della Foresta Scomparsa"] = {
118752,
118764,
},
["Fregio della Foresta Scomparsa"] = {
118753,
118765,
},
["Distintivo della Foresta Scomparsa"] = {
118754,
118766,
},
["Passaggio sulla Carovana"] = {
118767,
268492,
},
["Lancio Padella"] = {
118781,
},
["Troll Scene - Resurrecting Thunder God"] = {
118786,
},
["Scoppio di Resina"] = {
118787,
},
["Espelli Passeggeri 1-4"] = {
118792,
},
["Attivazione Verga Ritardata"] = {
118794,
119497,
},
["Residuo di Resina"] = {
118795,
},
["Compimento Impresa"] = {
118797,
240382,
267613,
270325,
333096,
1276229,
},
["Oggetti Evocati"] = {
118812,
},
["Sbuffo di Polline"] = {
118819,
},
["Rotazione di Zin"] = {
118823,
118851,
},
["Attivazione Focus (Cosmetico)"] = {
118853,
118896,
118898,
},
["Update Zone Auras"] = {
118854,
245418,
259321,
269632,
305124,
306576,
309742,
309743,
344479,
},
["Inattivo (Visuale)"] = {
118861,
118862,
},
["Zampa di Codalesta Portafortuna"] = {
118866,
118876,
},
["Foglia di Folletto del Grano"] = {
118867,
118877,
},
["Coda di Volpe delle Ombre"] = {
118868,
118878,
},
["Corno di Mushan"] = {
118869,
118879,
},
["Dente di Zannalunga"] = {
118870,
118880,
},
["Ala di Creatura della Seta"] = {
118871,
118881,
},
["Piuma di Falco delle Pianure"] = {
118872,
118882,
},
["Zampa di \"Lepre\" Portafortuna"] = {
118873,
118883,
},
["Carapace di Mordichela"] = {
118874,
118884,
},
["Corna di Mantofulvo"] = {
118875,
118885,
},
["Visuale Carovana"] = {
118891,
},
["Furto Essenza"] = {
118894,
137799,
167844,
167845,
347045,
355646,
},
["Aura Guardiana Carovana"] = {
118900,
},
["Evocazione: Mushan"] = {
118901,
},
["Rope Left"] = {
118902,
},
["Maleficio Letargico"] = {
118903,
284470,
},
["Totem della Condensazione Elettrica"] = {
118905,
125720,
135622,
192058,
292164,
362919,
397230,
397231,
397232,
},
["Reclamo della Forza"] = {
118906,
118907,
129046,
},
["Evocazione: Carovana 2"] = {
118908,
},
["Ritardo Timer"] = {
118909,
},
["Evocazione: Mushan 2"] = {
118910,
},
["Kill Credit - Clever Ashyo"] = {
118911,
},
["Kill Credit - Master Boom Boom"] = {
118913,
},
["Lancio Shuriken"] = {
118914,
121300,
},
["Immolate (Blue) (Only visible to Caster)"] = {
118915,
},
["Cappello degli Hozen"] = {
118916,
},
["Dardo Nero"] = {
118917,
125238,
242471,
252438,
253932,
357083,
},
["Rispetto"] = {
118918,
279852,
279853,
279858,
279859,
279860,
279861,
279862,
279863,
279864,
279865,
279866,
472779,
},
["Smoke From Fire Slow, Small"] = {
118923,
},
["Conversazione con lo Spirito"] = {
118927,
},
["Kill Credit - The Wrestler"] = {
118928,
},
["Accecato dalla Rabbia"] = {
118937,
},
["Trappola della Rabbia Cieca"] = {
118938,
},
["Adeguamento Passivo"] = {
118939,
},
["Loremaster Happy Cloud"] = {
118943,
},
["Tablet Kill Credit"] = {
118949,
},
["Morte Solitaria"] = {
118950,
118951,
},
["Requiem"] = {
118952,
121297,
},
["The Tongue of Ba-Shon: Summon Lorewalker Cho"] = {
118953,
},
["The Tongue of Ba-Shon: Objective Complete"] = {
118957,
},
["Protezione di Ferro"] = {
118958,
235003,
235006,
},
["Difesa di Ferro"] = {
118960,
},
["Imposta Rimpiazzo Animazione Glintrok"] = {
118967,
},
["Scalpo"] = {
118972,
},
["Kill Credit - Master Windfur"] = {
118978,
},
["Vigore dei Comandanti"] = {
118982,
},
["Furto Maschera"] = {
118984,
},
["Add Steal Mask Spell"] = {
118985,
},
["Legge del più Forte"] = {
118986,
},
["Ispirazione Sprezzante"] = {
118988,
129262,
1234309,
},
["Morsicata"] = {
118990,
},
["Quest - Kun-Lai Summit - Malevolent Fury Killed"] = {
118991,
},
["Quest - Kun-Lai Summit - Malevolent Fury Leash"] = {
118993,
},
["Aura Impresa di Saurok"] = {
118994,
},
["ClearAllStringIDs"] = {
118995,
},
["The Tongue of Ba-Shon: Begin"] = {
118996,
},
["Effetto del Portale: Rifugio di Malogrido"] = {
118998,
},
["The Tongue of Ba-Shon: Cho's Meditation"] = {
118999,
},
["Effetto del Portale: Approdo della Discordia"] = {
119000,
},
["Attivazione Occultista"] = {
119003,
},
["Diretto Feroce"] = {
119004,
},
["Calcio Feroce"] = {
119006,
},
["ESEMPIO ALCHIMIA"] = {
119009,
},
["Calcio Malvagio"] = {
119010,
},
["Tomba di Lei Shen - Rimane Intatta"] = {
119011,
},
["Pozione Fantastica"] = {
119013,
},
["Seeker's Point: See Quest Invis 5"] = {
119016,
},
["The Tongue of Ba-Shon: Cancel See Cho Aura"] = {
119017,
},
["Trigger Phase B1"] = {
119020,
},
["Giara di Polvere da Sparo"] = {
119033,
119034,
},
["Cosmetic - Gunpowder Cask Smoke"] = {
119035,
},
["Esplosione Armi"] = {
119037,
},
["Arma di Mantid Volante"] = {
119038,
119039,
},
["Esplosione Uova"] = {
119043,
},
["Copy Threat List To Target"] = {
119044,
},
["Bandiera sul Cadavere"] = {
119045,
},
["Uova di Mantid Volante"] = {
119046,
},
["Fake Stealth Despawn"] = {
119047,
},
["Transcendence Clone Target"] = {
119051,
},
["Transcendence Clone Target Trigger"] = {
119052,
},
["Transcendence Clone Visual"] = {
119053,
},
["Ricezione Lingua di Ba-Shon"] = {
119056,
},
["Gran Sal To"] = {
119057,
},
["Aggiustamento Sfida"] = {
119058,
},
["Trasporto - Valle -> Altura dei Nuvola Soave"] = {
119059,
},
["Evocazione: Tai Ho"] = {
119061,
122092,
},
["Trasporto - da Altura dei Nuvola Soave a Zouchin"] = {
119066,
},
["Provocazione dello Sha"] = {
119067,
},
["Morte Apparente Permanente (Stordimento, Non Tracciabile)"] = {
119073,
133407,
154633,
},
["Cento Schiaffi"] = {
119074,
119075,
},
["Glintrok Scout Warning Visual"] = {
119076,
},
["Liquido Come l'Acqua"] = {
119077,
},
["Acque Chete"] = {
119078,
132225,
},
["Barricata Oscura"] = {
119083,
149601,
248804,
},
["Dardo Perforante"] = {
119086,
129075,
129077,
},
["Birra Esplosiva di Pietraverde"] = {
119090,
119091,
},
["Evocazione: Creature del Terrore"] = {
119108,
119312,
119317,
119370,
119371,
119372,
},
["Standard Protocol Explosion Aura"] = {
119295,
},
["Tazza dei Pandaren"] = {
119296,
},
["Carica d'Inferno"] = {
119299,
119405,
},
["Elementi Distorti"] = {
119300,
142296,
},
["Calcio Sprezzante"] = {
119301,
392957,
},
["Vilmeteora"] = {
119302,
169008,
169276,
169277,
169300,
178624,
178669,
180947,
182577,
186471,
186472,
187121,
187129,
199031,
199036,
199044,
199049,
212379,
214048,
214052,
214054,
214057,
214060,
218962,
218966,
218969,
222325,
1322286,
1322288,
1322290,
},
["Torcia dello Sfidante"] = {
119303,
},
["Rimozione Torcia dello Sfidante"] = {
119304,
},
["Flusso di Lame"] = {
119311,
119314,
119315,
119337,
119338,
123126,
123127,
123128,
124320,
124321,
},
["Giant Cave Bat Cosmetic"] = {
119319,
},
["Tesoro di Glintrok - Calice"] = {
119341,
},
["Bombe"] = {
119342,
167180,
274805,
274816,
282761,
},
["Tesoro di Glintrok - Cassa"] = {
119343,
},
["Shado-Pan Spike Trap Open"] = {
119344,
},
["Assedio"] = {
119345,
119346,
119347,
259615,
259619,
264290,
264301,
270875,
270876,
271223,
274125,
299987,
299993,
300032,
300037,
300080,
300101,
301596,
301598,
302450,
307904,
307907,
333172,
333174,
333176,
1227330,
1227331,
1227384,
1227470,
1227472,
1237120,
1247194,
},
["Trappola a Spuntoni degli Shandaren Piazzata"] = {
119348,
},
["Riarmamento Trappola"] = {
119349,
},
["Tesoro di Glintrok - Sacco"] = {
119350,
},
["Assalto dei Sik'thik"] = {
119354,
},
["Concentrazione Potenza"] = {
119358,
304951,
},
["Statua di Giada"] = {
119364,
},
["Attivazone Signore della Guerra"] = {
119375,
},
["Esplosivo d'Assedio"] = {
119376,
119377,
119380,
119386,
119388,
119393,
},
["Attivazione Bandito"] = {
119378,
},
["Attivazione Folle"] = {
119379,
},
["Calcio a Spazzata"] = {
119381,
128787,
164392,
174417,
285270,
292306,
397899,
458605,
},
["Slancio di Giada"] = {
119382,
131209,
},
["Slaver Slap"] = {
119389,
},
["Trappola a Spuntoni degli Shandaren"] = {
119391,
},
["Ondata di Carica dello Yak"] = {
119392,
121948,
123687,
125084,
},
["Schegge del Terrore"] = {
119394,
119401,
119402,
},
["Soffio di Paura"] = {
119414,
125786,
129098,
},
["Zero Energy + Custom Regen"] = {
119417,
120284,
133958,
},
["Shado-Pan Spike Trap Explosion Forcecast"] = {
119421,
},
["Shado-Pan Spike Trap Object Summon"] = {
119422,
},
["Stealth Mantid Transform"] = {
119423,
},
["Shado-Pan Spike Trap Summon Forcecast"] = {
119429,
},
["Bengala degli Shandaren"] = {
119431,
119432,
123193,
},
["Catena dello Schiavo Mogu"] = {
119435,
},
["Raise Lava (Splash)"] = {
119436,
},
["Benda di Zin'jun"] = {
119437,
119617,
},
["Kill Credit - Hackiss"] = {
119439,
},
["Kill Credit - Tankiss"] = {
119440,
},
["Applicazione Benda di Zin'jun"] = {
119441,
},
["Kill Credit - Healiss"] = {
119442,
},
["Rabbia Infinita"] = {
119446,
119586,
119587,
119592,
202296,
209459,
280283,
347416,
347417,
347519,
456105,
456106,
456107,
456108,
},
["Sui Talloni"] = {
119452,
119453,
},
["Update Stage"] = {
119461,
},
["Addestramento Mascotte"] = {
119467,
125610,
},
["Attivazione Capo Clan"] = {
119475,
},
["Barricata"] = {
119476,
158198,
160523,
160533,
204652,
265010,
265013,
270839,
279410,
373905,
373914,
381649,
395093,
1243715,
1301577,
1301578,
1301579,
1301580,
1301582,
1301583,
1301584,
1301585,
},
["Evocazione: Grayson"] = {
119484,
},
["Ira Scatenata"] = {
119488,
119489,
334938,
354049,
354223,
356004,
390781,
390782,
456281,
456283,
},
["Energizzazione -1/s"] = {
119490,
},
["Teschio Terrificante"] = {
119495,
119519,
119534,
},
["Cazzotto del Palmo"] = {
119496,
},
["Inizializzazione Incontro Capi Clan"] = {
119501,
},
["A Pugni"] = {
119504,
},
["A Calci"] = {
119506,
},
["Spezzaschiena"] = {
119510,
119511,
155518,
155519,
156113,
156130,
156144,
156163,
},
["Attacco Schiacciante"] = {
119513,
},
["Attacchi Schiaccianti"] = {
119514,
},
["Giravolta dello Scaricatore"] = {
119517,
119520,
119540,
},
["Cazzotto dello Scaricatore"] = {
119526,
},
["CPR: Breathe"] = {
119527,
},
["Attacco Clan Rivale"] = {
119533,
},
["Calcio della Vampa di Sole"] = {
119535,
119536,
},
["Creazione Caos"] = {
119537,
119679,
},
["Quest - Kun-Lai Summit - Sha Pool Effect"] = {
119542,
},
["Energizzazione 2/s"] = {
119545,
},
["Energizzazione -4/s"] = {
119546,
},
["Wounded Crewman Healing Tracker Proc"] = {
119550,
},
["Wounded Crewman Heal Tracker Dummy"] = {
119551,
},
["Tristezza Opprimente"] = {
119556,
},
["Ping Zin'Jun's Left Hand"] = {
119562,
},
["Quest - Kun-Lai Summit - Loremaster Staff Bunny Visual"] = {
119563,
},
["Benda Potente"] = {
119564,
},
["Assalti Violenti"] = {
119569,
180163,
180170,
190683,
190684,
},
["Despawn Persistent/Area Triggers"] = {
119581,
},
["Birra Purificatrice"] = {
119582,
},
["Quest - Kun-Lai Summit - Summon Staff Pers. Invis"] = {
119585,
},
["Quest - Kun-Lai Summit - Gorai Event Force Player Summon Staff"] = {
119588,
},
["Quest - Kun-Lai Summit - Jinyu Mere Staff Event Dummy"] = {
119591,
},
["Risatina Inquietante"] = {
119593,
119692,
119693,
129147,
129234,
129235,
129236,
},
["Pensieri Tristi"] = {
119601,
119610,
456639,
},
["Shadow on Ground Visual"] = {
119606,
122106,
},
["Quest - Kun-Lai Summit - Gorai Event Summon Sha"] = {
119614,
},
["Quest - Kun-Lai Summit - Gorai Event Force Player Summon Sha"] = {
119615,
},
["Evocazione: Esploratore Wei-Chin"] = {
119616,
},
["Quest - Kun-Lai Summit - Start Gorai Event"] = {
119621,
},
["Evocazione: Esploratore Jai-Gan"] = {
119623,
},
["Evocazione: Esploratore Ying"] = {
119624,
},
["Evocazione: Esploratore Long"] = {
119625,
},
["Comportamento Aggressivo"] = {
119626,
456291,
},
["Rune di Terra"] = {
119627,
},
["Scudi Riflettenti"] = {
119630,
119632,
},
["Quest - Kun-Lai Summit - Cancel Mei Stun"] = {
119631,
},
["Codardia"] = {
119634,
253714,
253723,
253873,
259911,
263115,
},
["It Takes A Village Quest Credit"] = {
119636,
},
["Helping Shu Quest Credit"] = {
119644,
},
["Helping Doshu Quest Credit"] = {
119646,
},
["Evocazione: Shomi"] = {
119648,
129570,
},
["Utilizzo Energia"] = {
119650,
},
["Utilizzo Mana"] = {
119651,
},
["Scudo Protettivo"] = {
119661,
126030,
130728,
133615,
142427,
155176,
219060,
225389,
225391,
225399,
251501,
295027,
422943,
1226097,
},
["Boom Fuse"] = {
119663,
},
["Furto del Tesoro!"] = {
119664,
},
["Cosmetic - Rope (Base -> Base)"] = {
119666,
},
["Trappola di Fuoco"] = {
119667,
120309,
155623,
155626,
},
["Lancio Tesoro"] = {
119668,
},
["Boom Defuse"] = {
119672,
},
["Boom Defuse Area"] = {
119680,
},
["Nell'Ugga Fino al Collo!"] = {
119681,
},
["Ugga il Villaggio!"] = {
119683,
},
["Forcecast Boom Defuse"] = {
119687,
},
["Sisma Sonico"] = {
119688,
119694,
},
["Freccia Formidabile"] = {
119695,
},
["Detonazione Instabile"] = {
119698,
121981,
121982,
121984,
121986,
128303,
128322,
128324,
128325,
128326,
178558,
259776,
259780,
310288,
329521,
329836,
329858,
351694,
367903,
389627,
424077,
424195,
1225306,
1240199,
1263816,
},
["Frecce Formidabili"] = {
119699,
},
["Benedizione dei Branchiafosca"] = {
119701,
},
["Bomba Armata"] = {
119702,
},
["Evocazione: Soldato Mantid"] = {
119706,
119781,
},
["Quest - Kun-Lai Summit - Cleansing the Mere: Trigger Waterspeaker"] = {
119718,
},
["Aura Respinta di Niuzao"] = {
119726,
},
["Respinta di Niuzao"] = {
119727,
},
["Lancio della Giada per Terra"] = {
119728,
},
["Quest - Kun-Lai Summit - Gorai Staff Quest Dummy"] = {
119729,
},
["Abandon \"Make A Fighter Out of Me\" Clean Up"] = {
119730,
},
["Rimozione Crea Veicolo"] = {
119735,
},
["Rimozione Combattere per la Vita"] = {
119736,
},
["Quest - Kun-Lai Summit - Cleansing Wounds Summon Sha"] = {
119737,
},
["Quest - Kun-Lai Summit - Cleansing Wounds Force Player Summon Sha"] = {
119738,
},
["Quest - Kun-Lai Summit - Gorai Staff Quest Kill Pool"] = {
119739,
},
["Vaso di Fuoco"] = {
119743,
},
["Taoshi Guardian Aura"] = {
119744,
129110,
},
["Sollevamento Mattone Allentato"] = {
119746,
},
["Trappola Fulminante"] = {
119747,
119748,
120354,
266483,
},
["Quest - Kun-Lai Summit - Accept Waterspeaker's Staff"] = {
119753,
},
["Attacco Lungo"] = {
119775,
144774,
290437,
},
["Quest - Kun-Lai Summit - Rescue Dissenter"] = {
119777,
},
["AICast Summon Taoshi"] = {
119779,
},
["Evocazione: Sfera Curativa"] = {
119796,
},
["Wounded NPC Healing Tracker Proc"] = {
119800,
},
["Wounded NPC Heal Tracker Dummy Aura"] = {
119802,
},
["Lama Dentellata"] = {
119840,
120166,
339230,
390154,
390155,
},
["CSA Area Trigger Dummy Timer Aura D"] = {
119844,
127976,
138066,
},
["CSA Area Trigger Dummy Timer Aura E"] = {
119846,
127977,
},
["Caduta Arma"] = {
119847,
119848,
},
["Anim Replacement - Walk to Sprint"] = {
119851,
},
["Interazione Torre"] = {
119854,
},
["Slow Bomb Visual"] = {
119863,
},
["Rotolamento"] = {
119865,
136823,
388329,
408506,
},
["Trigger Taoshi Final Exit"] = {
119868,
},
["Sha of Anger Clear-Out Spell Effect"] = {
119870,
},
["Sha of Anger Clear-Out Spell Main"] = {
119871,
},
["Trapped: Dusty SleepUp"] = {
119876,
},
["Quest - Kun-Lai Summit - Finish Gorai Event"] = {
119877,
},
["Quest - Kun-Lai Summit - Summon Mei for Event"] = {
119878,
},
["Faro dello Sha"] = {
119879,
},
["Chiave di Ectoferro"] = {
119880,
},
["Quest - Kun-Lai Summit - Clean Up Ritual Event"] = {
119882,
},
["Attivatore Bombe dei Mantid"] = {
119883,
},
["Evocazione: Xuen Finale"] = {
119889,
},
["Quest - The Fall of Shai Xu - Summon Lawspeaker (Area Version)"] = {
119891,
},
["Latte di Yak"] = {
119892,
},
["Raise Lava (No Splash)"] = {
119896,
},
["Trogg in Fiamme"] = {
119897,
},
["Ordine Demoniaco"] = {
119898,
214038,
},
["Cicatrizzazione"] = {
119899,
137179,
159017,
},
["Evocazione: Pesce Famiglio"] = {
119900,
119926,
},
["Getto di Lava Corrotto"] = {
119903,
},
["Annullamento Ordine Demoniaco"] = {
119904,
},
["Taoshi Force Stealth"] = {
119908,
},
["Pacca Leggera"] = {
119912,
},
["Offerta di Cibo"] = {
119916,
256177,
330113,
1239489,
},
["Piccola Gomitata"] = {
119917,
},
["Approccio Cauto"] = {
119918,
},
["Interazione con Ruthers"] = {
119919,
},
["Pozza della Vita"] = {
119920,
119921,
127957,
128011,
128016,
},
["Mann's Man: Summon Hao Rubble"] = {
119923,
},
["Bolla"] = {
119924,
144443,
147444,
172702,
195346,
221689,
228168,
255565,
255566,
258478,
260660,
260662,
262642,
267642,
273275,
273290,
273309,
273335,
276122,
281962,
299628,
397391,
397392,
427096,
427772,
429435,
429437,
430246,
452748,
469817,
469819,
469821,
1217453,
1217493,
1225808,
1244250,
},
["Debolezza"] = {
119925,
},
["Liberazione dal Dubbio"] = {
119934,
},
["Quest - Kun-Lai Summit - Shai-Hu Death Ping"] = {
119935,
},
["Pesca dei Jinyu"] = {
119936,
},
["Pozzanghera di Linfa"] = {
119939,
120591,
120593,
123112,
},
["Residuo di Linfa"] = {
119941,
120070,
},
["Nuvola Apparizione Momo"] = {
119947,
},
["Respinta di Ruthers"] = {
119950,
},
["Morso di Ruthers"] = {
119951,
},
["Arco di Luce"] = {
119952,
158409,
158410,
},
["Evocazione: Ruthers"] = {
119953,
120108,
},
["Evocazione: Sella Celeste"] = {
119954,
},
["Evocazione: Sacca Pesante"] = {
119955,
},
["Scarica di Terrore"] = {
119956,
119958,
119983,
119985,
120047,
},
["Quilen Pounce Targeting"] = {
119957,
},
["Benedizione dei Pinnavitrea"] = {
119966,
},
["Crollo Miniere di Giada"] = {
119967,
},
["Summon Experienced Guide (Gossip)"] = {
119968,
},
["Quest - Father and Son Reunion - Wu-Peng Rescued"] = {
119969,
},
["Quilen Pounce Recovery"] = {
119970,
},
["Polvere Crollo Miniere di Giada"] = {
119972,
},
["Trasfusione Runica"] = {
119975,
119980,
},
["Quest - Father and Son Reunion - Award Kill Credit"] = {
119977,
},
["Fire Lotus Incense (Visual)"] = {
119978,
},
["Derviscio Turbinante"] = {
119981,
119982,
119994,
120063,
121251,
121252,
135696,
261506,
261508,
261510,
261511,
},
["Zattera Jinyu"] = {
119987,
},
["Canna da pesca"] = {
119989,
150189,
225317,
},
["Evocazione: Linfina"] = {
119990,
119991,
120071,
},
["Trascendenza: Trasferimento"] = {
119996,
434766,
},
["Evocazione: Evento Tranciacarne Mogu"] = {
120012,
},
["La quiete prima della tempesta"] = {
120014,
},
["Suicidio Sanguinario"] = {
120022,
},
["Colpo Sismico"] = {
120024,
142849,
142851,
143586,
162228,
175289,
262054,
263692,
272433,
272434,
274018,
297746,
297747,
308454,
308455,
308463,
374073,
374075,
407502,
407503,
408543,
408544,
409397,
409438,
409601,
450183,
1276317,
1276320,
1276323,
1276863,
},
["Evasione di Prigione"] = {
120025,
470910,
},
["Quest - Father and Son Reunion - Summon Completion Wu-Peng"] = {
120028,
},
["Spirito di Giada (Passivo)"] = {
120033,
},
["Quest - Kun-Lai Summit - Gorai to Staff Beam Dummy"] = {
120039,
},
["Pantera d'Onice Ingioiellata"] = {
120043,
120045,
},
["Fresco Scene"] = {
120049,
120134,
132208,
},
["Carica Pesante"] = {
120051,
120052,
134526,
134527,
142587,
142588,
145079,
145081,
183802,
183805,
274951,
274952,
274954,
274955,
1232597,
1232600,
1232601,
1232603,
},
["Quest - Kun-Lai Summit - The Ritual - Cleansing Corpse Kill Credit + Phase"] = {
120058,
},
["Divoramento Trog"] = {
120064,
},
["Effluvio Muschiato"] = {
120066,
120067,
120068,
},
["Baruffa Micio Celestiale"] = {
120072,
},
["Quest - Kun-Lai Summit - Corpse Cleansing Dummy"] = {
120073,
},
["Squarcio Malvagio"] = {
120076,
},
["Colpo dello Yak"] = {
120077,
},
["Boss Emote - Emperor 5"] = {
120078,
},
["Lazo per Yak"] = {
120084,
},
["Quest - Kun-Lai Summit - Cleansing the Mere: Despawn Summons"] = {
120085,
},
["Esortazione Frenesia"] = {
120093,
206725,
},
["Evocazione: Lame"] = {
120094,
},
["Assalto Corrotto"] = {
120096,
206727,
},
["Esecuzione dei Mantid"] = {
120104,
},
["Quest - Kun-Lai Summit - Player Summon Quest Staff"] = {
120105,
},
["Adjules Chow Time"] = {
120113,
},
["Horde Intro Scene"] = {
120114,
},
["Quest - Kun-Lai Summit - Force Player Cleanup Sha"] = {
120116,
},
["Quest - Kun-Lai Summit - Cleanup Sha Pools"] = {
120121,
},
["Rastrelliera delle Armi"] = {
120122,
201315,
},
["Pozione della Forza Schiacciante"] = {
120127,
},
["What's Mined Is Yours: Completion"] = {
120128,
},
["Indicatore Blu Mantid"] = {
120130,
},
["Indicatore Rosso Mantid"] = {
120133,
},
["Indicatore Verde Mantid"] = {
120135,
},
["Quest - Kun-Lai Summit - Cleanup Sha Pool Visual"] = {
120138,
},
["Evocazione: Balestre"] = {
120139,
},
["Effetto del Portale: Dalaran, Antico"] = {
120144,
228507,
},
["Teletrasporto: Dalaran - Antica"] = {
120145,
120146,
121848,
221237,
228508,
},
["Wounded Defender Despawn Aura"] = {
120150,
},
["What's Mined Is Yours: Ping Foreman"] = {
120153,
},
["Evocazione: Ku-Mo"] = {
120154,
122096,
127968,
},
["Wounded Defender Heal Tracker Dummy Aura"] = {
120156,
},
["What's Mined Is Yours: Mann Love"] = {
120158,
},
["Trasformato in Pietra"] = {
120162,
319611,
1235273,
},
["Sprite Ejected"] = {
120164,
},
["Moneta delle Benedizioni"] = {
120171,
120181,
},
["Moneta della Serendipità"] = {
120172,
120182,
},
["Moneta della Fortuna"] = {
120173,
120183,
},
["Moneta della Speranza"] = {
120174,
120184,
},
["Moneta Portabene"] = {
120175,
120185,
},
["Marchio del Ramingo della Sapienza"] = {
120176,
120186,
},
["Emblema del Ramingo della Sapienza"] = {
120177,
120187,
},
["Sigillo del Ramingo della Sapienza"] = {
120178,
120188,
},
["Medaglione del Ramingo della Sapienza"] = {
120179,
120189,
},
["Fregio del Ramingo della Sapienza"] = {
120180,
120190,
},
["Cannone del Drago"] = {
120205,
120232,
120706,
120707,
125644,
125646,
},
["Forza Mortale"] = {
120215,
120783,
},
["Pura Luce (Visuale)"] = {
120216,
},
["Soffio d'Odio"] = {
120222,
120223,
120929,
},
["Track Switch Visual (Opened)"] = {
120228,
},
["Track Switch Visual (Closed)"] = {
120229,
},
["Spawn Fodder 01"] = {
120230,
120231,
},
["Spawn Fodder 02"] = {
120233,
120234,
},
["Spawn Fodder 03"] = {
120239,
120240,
},
["Spawn Fodder 04"] = {
120241,
120242,
},
["General Trigger - 30 - Self"] = {
120253,
},
["Marchio dello Scalatore"] = {
120254,
120259,
},
["Medaglia dello Scalatore"] = {
120255,
120260,
},
["Emblema dello Scalatore"] = {
120256,
120261,
},
["Fregio dello Scalatore"] = {
120257,
120262,
},
["Distintivo dello Scalatore"] = {
120258,
120263,
},
["Fiamme del Conquistatore"] = {
120266,
},
["Pece Corrosiva"] = {
120269,
120778,
121440,
121441,
121442,
121443,
126336,
128359,
},
["Rallentato"] = {
120270,
128358,
206826,
212600,
239448,
255304,
288560,
456594,
},
["Cannone del Drago AICast"] = {
120276,
},
["Jeweled Macaw Aura"] = {
120279,
},
["Jeweled Macaw Aggro"] = {
120280,
},
["Ping Jeweled Macaw"] = {
120281,
},
["Evocazione: Arto di Sik'thik"] = {
120282,
},
["Infestato"] = {
120283,
170423,
174761,
204504,
204506,
260477,
269781,
310620,
328418,
434500,
452250,
1245672,
1245742,
1255334,
1271961,
1292236,
1296338,
1296341,
1296345,
1296346,
},
["Trasferimento Luce"] = {
120285,
},
["Combattimento (Cosmetico)"] = {
120286,
120287,
},
["Dimensione del Terrore"] = {
120289,
},
["Completamento Pinnavitrea"] = {
120290,
},
["Bandiera Fuochi d'Artificio"] = {
120291,
120294,
120295,
},
["Invio Ondata"] = {
120293,
},
["Spawn Fodder Master"] = {
120297,
120307,
},
["Prole dell'Odio"] = {
120298,
},
["Bambola Vudù in 5"] = {
120299,
},
["Vincola Spirito"] = {
120300,
122024,
122025,
124822,
211967,
228394,
228395,
228470,
},
["Urlo Orrendo"] = {
120304,
120310,
},
["Quest - Kun-Lai Summit - Defense of Shado-Pan Completion Ping (NLC)"] = {
120311,
},
["Test Amber State"] = {
120313,
},
["Rilancio Bambola Vudù"] = {
120323,
},
["Marchio dell'Imperatore"] = {
120325,
120329,
120330,
120331,
},
["Quest - Arrow Visual"] = {
120326,
},
["Save Cliffhanger 1"] = {
120327,
},
["Save Cliffhanger 2"] = {
120328,
},
["Stormwind Pandaren Intro: Despawn Summons/Refresh Phase"] = {
120346,
},
["Trigger Fire Trap"] = {
120349,
},
["Evocazione: Varian"] = {
120352,
135297,
},
["Nave dell'Alleanza Periodico"] = {
120356,
},
["Gestore Bambola Vudù"] = {
120357,
},
["Sbarramento"] = {
120360,
120361,
150881,
150884,
173273,
173300,
185281,
185282,
185284,
186274,
188822,
216149,
216150,
216151,
218947,
218959,
264953,
264984,
279447,
285053,
285054,
312467,
312468,
312473,
459796,
1258489,
1258495,
1258499,
1260642,
1260643,
1260648,
1260701,
1290573,
1299830,
},
["Quest - Kun-Lai Summit - Light Incense Kill Credit"] = {
120362,
},
["Pura Luce"] = {
120363,
120366,
442960,
442961,
454653,
},
["Trappola Respingente"] = {
120365,
137744,
149489,
},
["La Prendo Io Questa!"] = {
120368,
},
["Trigger Zuni Whisper"] = {
120370,
},
["Spazzata Possente"] = {
120372,
},
["Incantesimo Selvaggio"] = {
120373,
},
["Mod Scale 105-110%"] = {
120374,
123169,
},
["Mod Scale 115-120%"] = {
120375,
123168,
},
["Trigger Guards to Jump"] = {
120376,
},
["Mod Scale 95-100%"] = {
120379,
123167,
},
["Challenge Mode Start - Send Event"] = {
120382,
},
["Assalto Possente"] = {
120383,
},
["Immersione Magnaw"] = {
120384,
},
["Set Spawn Location"] = {
120385,
},
["Reverse General Trigger 1"] = {
120386,
253614,
258014,
},
["Trigger Guards to Jump 1"] = {
120387,
},
["Ricerca della Luce"] = {
120388,
120392,
120441,
129122,
193116,
193117,
},
["Trigger Guard 3"] = {
120393,
},
["Tenebre Eterne"] = {
120394,
120406,
201153,
201172,
227179,
307048,
307533,
307540,
307547,
307808,
307809,
428266,
428267,
428276,
428283,
},
["Testuggine Draconica Verde"] = {
120395,
},
["Trigger Guard 4"] = {
120396,
},
["Dread Spawn Visual"] = {
120397,
},
["Sostegno Barile"] = {
120399,
},
["Sprite Holding Volatile Orb, Both Hands Holding"] = {
120401,
},
["Trasporto Pece Corrosiva"] = {
120402,
123032,
},
["Barrel Ride Vehicle, Ready"] = {
120403,
},
["Presa Barile"] = {
120405,
},
["Energia Piena"] = {
120409,
},
["Sprite Holding Volatile Orb"] = {
120412,
},
["Barile Pronto"] = {
120413,
},
["Lancio Globo Instabile"] = {
120416,
120429,
120430,
120495,
128184,
128219,
128225,
},
["Reverse General Trigger 3"] = {
120417,
},
["Varian's Phase/Invis Aura"] = {
120418,
},
["Transizione Interazione"] = {
120419,
},
["Lancio Spada degli Shandaren"] = {
120431,
120432,
},
["Rimozione Devastazione"] = {
120439,
},
["Salto dei Mogu"] = {
120443,
120444,
},
["Svuotamento Barile"] = {
120447,
120448,
120462,
120474,
},
["Prosciugamento"] = {
120450,
318242,
322065,
325737,
330746,
333584,
334732,
336180,
336181,
336192,
336193,
337276,
337371,
339460,
339472,
352909,
},
["Looney Toons Smoke Combat"] = {
120452,
},
["Evocazione: Prole del Terrore"] = {
120453,
132018,
},
["Challenge Mode Start - Channel"] = {
120454,
},
["Zero Energia"] = {
120470,
},
["Svuotamento Barile (Base)"] = {
120473,
},
["Shado-Pan Sword Flavor Aura"] = {
120486,
},
["Turbine di Lame"] = {
120487,
120489,
},
["Calcio Tantrico"] = {
120488,
},
["Sword Whirl Allowed Aura"] = {
120490,
},
["Trasporto: da Muraglia Serpeggiante a Tempio dell'Est"] = {
120491,
},
["Esecuzione Ultimi Riti"] = {
120492,
},
["Quest - Kun-Lai Summit - Shado-Pan Spirit Visuals"] = {
120493,
},
["Quest - Kun-Lai Summit - Shado-Pan Spirit Visuals pt. 2"] = {
120494,
},
["Quest - Kun-Lai Summit - Liu of the Thousand Blows Kill Credit"] = {
120496,
},
["Quest - Kun-Lai Summit - Summon Liu Spirit"] = {
120497,
},
["Quest - Kun-Lai Summit - Force Player to Summon Liu Spirit"] = {
120498,
},
["Selezione Bersaglio Onda d'Urto"] = {
120499,
},
["Evocazione: Mushan Incursore"] = {
120500,
},
["Drop Shado-Pan Sword"] = {
120503,
120504,
},
["Calcio al Barile"] = {
120505,
122419,
},
["Quest - Kun-Lai Summit - To The Wall! Flight Path"] = {
120506,
},
["Cucciolo di Zaffiro"] = {
120507,
131898,
},
["Forcecast Drain Barrel"] = {
120511,
120513,
},
["Aura Grande Blu"] = {
120518,
},
["Quest - Kun-Lai Summit - Shado-Master Zhiyao Kill Credit"] = {
120535,
},
["Quest - Kun-Lai Summit - Summon Zhiyao Spirit"] = {
120536,
},
["Quest - Kun-Lai Summit - Force Player to Summon Zhiyao Spirit"] = {
120537,
},
["Bottone Bomba"] = {
120538,
},
["Cacciata dalle Mura!"] = {
120546,
},
["Difensore della Porta"] = {
120547,
},
["Valley of Power Scenario: Skybox Effect"] = {
120549,
},
["Effetto Pugno della Serpe Crescente"] = {
120550,
},
["Umili Grumyan"] = {
120557,
},
["Protezione Bombardamento"] = {
120561,
},
["Transform to Grummle Effect"] = {
120565,
},
["Transform to Grummle"] = {
120566,
},
["Varian Gets Punched Scene"] = {
120568,
},
["Bende Intrise di Limone"] = {
120573,
},
["Lorewalker Story Actor"] = {
120576,
},
["Tempo delle Storie: Umili Grumyan"] = {
120580,
},
["Glifo - Nuvole"] = {
120581,
124433,
124466,
},
["Forcecast The Humble Grummle"] = {
120582,
},
["Spruzzo di Linfa"] = {
120586,
},
["Sovraccarico Detonazione Elementale"] = {
120588,
429697,
},
["Tempo delle Storie"] = {
120589,
1298009,
1301003,
},
["Resin Weave Cosmetic"] = {
120596,
},
["Posa"] = {
120613,
120650,
120651,
356358,
1289473,
},
["Quest - Kun-Lai Summit - Shiya Boldblade Kill Credit"] = {
120622,
},
["Quest - Kun-Lai Summit - Summon Shiya Spirit"] = {
120623,
},
["Quest - Kun-Lai Summit - Force Player to Summon Shiya Spirit"] = {
120625,
},
["Evocazione: Ragno Filatore Rampicante del Terrore"] = {
120627,
},
["Ammasso di Terrore"] = {
120629,
132608,
},
["Waterspout and Huddle Timing"] = {
120638,
},
["Bronzo"] = {
120661,
415564,
443452,
443453,
443520,
1229352,
1229353,
1229354,
1254431,
},
["Pietra"] = {
120663,
138155,
168975,
173540,
173584,
190832,
267336,
267377,
279973,
279976,
},
["Indifeso"] = {
120669,
131852,
131853,
250044,
360415,
},
["Horde Intro Cannonfire"] = {
120673,
},
["Evocazione: Globo dell'Anima Turbata"] = {
120674,
},
["Soul Severer Cosmetic Spell"] = {
120677,
131692,
},
["Bestia Feroce"] = {
120679,
120694,
121118,
122802,
122804,
122806,
122807,
122809,
122811,
126213,
126214,
126215,
126216,
132764,
138574,
138580,
139226,
139227,
149365,
170357,
170358,
170359,
170360,
170361,
170362,
170363,
170364,
191184,
204397,
204409,
204410,
204411,
204412,
204413,
204415,
204416,
204417,
204418,
204419,
204420,
204422,
204423,
204424,
204425,
204426,
204427,
204428,
204429,
204430,
204431,
204432,
204433,
204434,
204480,
204494,
204507,
204512,
204514,
204516,
204518,
204520,
204521,
204522,
204523,
204524,
204525,
204526,
204527,
204528,
204530,
204532,
204533,
204534,
204546,
204548,
204550,
204552,
204554,
204555,
204556,
204557,
204558,
204560,
204561,
204565,
204568,
204569,
204571,
204572,
204583,
204584,
204585,
204614,
204619,
204621,
204622,
204623,
204627,
204629,
204630,
204632,
204633,
204636,
212381,
212382,
212386,
212388,
212389,
212396,
212397,
215778,
219199,
224573,
224574,
224575,
224576,
224577,
224578,
255283,
281036,
290138,
290139,
290140,
290141,
290142,
290143,
290144,
290145,
290146,
290148,
304051,
306229,
306230,
347914,
347915,
347916,
347917,
347918,
347919,
347920,
347921,
459556,
459562,
459566,
459569,
459884,
1283814,
1283816,
1283817,
1283818,
1306960,
1308188,
},
["Essenza Fantasma"] = {
120681,
120764,
120805,
120808,
120943,
121109,
121131,
121132,
},
["Horde Intro Cannonfire HITS"] = {
120682,
},
["Sonno del Crocolisco"] = {
120683,
},
["Aura Colpiscimi"] = {
120685,
},
["Shadow Explosion, Cosmetic"] = {
120686,
},
["Lancio Mistura Esplosiva"] = {
120688,
},
["Shadow Explosion, Cosmetic (CREATURE)"] = {
120689,
},
["Zouchin Village - Zandalari Attack"] = {
120690,
},
["Fuochi di Rabbia"] = {
120698,
},
["Knockback, Area 150"] = {
120702,
},
["Transformation Smoke Visual"] = {
120704,
},
["Horde Intro Alliance Cannonfire"] = {
120705,
},
["Ritorno dell'Anima"] = {
120715,
364263,
},
["Spirito Rivitalizzato"] = {
120717,
},
["Reverse Cast Ride (Allow Aura While Dead)"] = {
120718,
},
["Cosmetic - Eat Raw Meat"] = {
120719,
129363,
},
["Lorewalker Stage Effect - Light Beam: Feralas Blue"] = {
120720,
},
["Dreadspinner Ping"] = {
120737,
},
["Evocazione: Yak - Carretto sul Monte Neverest - 1"] = {
120739,
},
["Evocazione: Yak - Carretto sul Monte Neverest - 2"] = {
120740,
},
["Evocazione: Carretto di Ji-Lu -> Veicolo"] = {
120741,
},
["Nuvola di Rabbia"] = {
120743,
120824,
142432,
},
["Odio Periodico"] = {
120744,
},
["Esercito dei Mantid"] = {
120745,
123463,
},
["Orgrimmar Pandaren Intro: Despawn Summons/Refresh Phase"] = {
120750,
},
["Archibugio del Drago degli Shandaren"] = {
120751,
120754,
120876,
120964,
129115,
129116,
},
["Lancio di Lame"] = {
120755,
120756,
120761,
121414,
135559,
135582,
136062,
196916,
213831,
273608,
273771,
275316,
275317,
289895,
289896,
424234,
1295035,
1295048,
1295060,
1309913,
},
["Combattente Frenetico"] = {
120757,
},
["Velocità Crescente"] = {
120758,
294264,
338395,
},
["Quest - Kun-Lai Summit - Taxi Path Off Wall"] = {
120762,
},
["Quest - Kun-Lai Summit - Summon Lao-Chen for Transition off Wall"] = {
120763,
},
["Amplificazione"] = {
120765,
120803,
120804,
120806,
146051,
179934,
236628,
1265423,
},
["Incanto d'Ambra"] = {
120766,
120814,
},
["Punte Acuminate"] = {
120769,
120770,
244829,
244830,
340666,
340668,
},
["Launch Quest - The Lorewalkers"] = {
120771,
},
["Caustic Tar Clear Boss Buff"] = {
120772,
},
["Piccola Canaglia"] = {
120776,
120777,
},
["Canalizzazione Fiamma"] = {
120784,
138432,
151131,
1293448,
1296446,
},
["Cascata"] = {
120786,
120840,
121135,
121146,
121148,
127628,
127630,
127631,
127632,
260883,
260884,
260885,
260886,
264014,
277190,
277191,
277192,
277197,
375250,
375274,
375275,
403529,
456274,
456277,
456280,
458452,
},
["Nope: Dragon Gun Area Flames"] = {
120796,
},
["Afflizione del Tormento"] = {
120810,
},
["Quest - Kun-Lai Summit - Keg Bomb Movement Tracker"] = {
120812,
},
["Implacabilità"] = {
120817,
196029,
240956,
316877,
326597,
336128,
391755,
393895,
},
["Testuggine Draconica Maestosa Rossa"] = {
120822,
},
["Immunità Mira"] = {
120832,
318060,
},
["Evocazione: Celeste il Fortunato"] = {
120833,
},
["Completamente Bombardato"] = {
120841,
},
["Accensione Barile"] = {
120842,
},
["Detonazione Barile"] = {
120843,
},
["Incanto d'Assenzio"] = {
120848,
120849,
},
["Incanto di Suono"] = {
120850,
120851,
120883,
120884,
},
["Incanto di Vento"] = {
120852,
120853,
},
["Pandaren Arrows 01 Stack"] = {
120856,
},
["Quest - Kun-Lai - Move Player Back to Start Point"] = {
120857,
},
["Frozengore's Knockback"] = {
120859,
},
["Frozengore's Knockback Aura"] = {
120860,
},
["Replace Stand with Dance"] = {
120861,
},
["Replace Stand with Cheer"] = {
120862,
},
["Replace Stand with Rude"] = {
120863,
},
["Replace Stand with Shout"] = {
120864,
},
["Replace Stand with Laugh"] = {
120866,
},
["Replace Stand with Applaud"] = {
120867,
},
["Nope: Pop Sound"] = {
120874,
},
["Nope: Dragon Gun Area Flames Hatchling"] = {
120889,
},
["Ping Aura"] = {
120915,
121256,
133481,
144354,
},
["Spawn Invisibility, 5 sec"] = {
120918,
},
["Spawn Invisibility, 8 sec"] = {
120919,
},
["Spawn Invisibility, 10 sec"] = {
120920,
},
["Spawn Invisibility, 2 sec"] = {
120921,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Lao-Chen (Start)"] = {
120922,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Ban"] = {
120923,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Suna"] = {
120924,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Lin"] = {
120925,
},
["Saurok MountSelf Anim"] = {
120927,
},
["Taglio!"] = {
120928,
458424,
},
["Quest - Generic Quest Ping"] = {
120931,
},
["Odio Esplosivo"] = {
120932,
},
["Quest - Kun-Lai Summit - Summon Barrel Bunny"] = {
120933,
},
["Quest - Kun-Lai Summit - Force Creator to Summon Barrel Bunny"] = {
120934,
},
["Rabbia Nascente"] = {
120935,
421994,
},
["Oscuramento!"] = {
120936,
},
["Quest - Kun-Lai Summit - Launch Yaungol Oil Barrel"] = {
120937,
},
["Aura Residua"] = {
120940,
},
["Piastrella del Pavimento"] = {
120941,
},
["Sha"] = {
120944,
},
["Succo Moo"] = {
120945,
},
["Guscio di Resina"] = {
120946,
120955,
121095,
},
["Vai Chu Chu Vai!"] = {
120947,
},
["Trappola Scivolosa"] = {
120950,
},
["Trappola Immobilizzante"] = {
120951,
},
["Quest - Generic Quest Ping 2"] = {
120952,
},
["Falling Down: Lann's Web"] = {
120953,
},
["Quest - Kun-Lai Summit - To the Last Man Event Cleanup"] = {
120956,
},
["Quest - Kun-Lai Summit - Force Demon Creator Cleanup"] = {
120957,
},
["Granata dei Pandaren Improvvisata"] = {
120963,
},
["Bomba Fumogena del Tempio dell'Est"] = {
120967,
},
["Quest - Kun-Lai Summit - To the Last Man Event Cleanup 2"] = {
120973,
},
["Individua Personaggio"] = {
120979,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Camera"] = {
120988,
},
["Quest - Kun-Lai Summit - Board Camera"] = {
120991,
},
["Quest - Kun-Lai Summit - Force Demon Creator Board Camera Vehicle"] = {
120992,
},
["Quest - Kun-Lai Summit - Camera Channel Beam"] = {
120999,
},
["Remove 85% Flag on Mantid"] = {
121001,
},
["Periodic Aura, Remove 85% Flag on Mantid"] = {
121002,
},
["Evocazione: Yeti d'Assalto"] = {
121003,
},
["Trigger Rampaging Yeti"] = {
121005,
},
["Calcio Barile Bomba"] = {
121009,
},
["Sintonizzazione del Mana"] = {
121039,
},
["Furia Opprimente"] = {
121073,
},
["Rimuovi Essenza Fantasma"] = {
121088,
},
["Quest - Generic Quest Ping 3"] = {
121096,
},
["Spazzata Squartacarne"] = {
121100,
},
["Quest - Kun-Lai Summit - Launch Finish This!"] = {
121108,
},
["Challenge Mode - 3 Second Warning"] = {
121110,
},
["Intreccio di Resina"] = {
121114,
},
["Incastonato nella Resina"] = {
121116,
121448,
},
["Hellscream's Gift: Teleport Out Blackout"] = {
121123,
},
["Notifica del Tocco della Morte"] = {
121125,
1221044,
},
["Guida Notifica del Tocco della Morte"] = {
121128,
},
["Imposta focus"] = {
121136,
},
["Focus di Tiro"] = {
121137,
},
["Force Summon Garrosh"] = {
121139,
},
["Quest - Kun-Lai Summit - Summon Suna for Transition"] = {
121140,
},
["Quest - Kun-Lai Summit - Summon Ban for Ride"] = {
121142,
},
["Quest - Kun-Lai Summit - Board Balloon"] = {
121143,
},
["Quest - Kun-Lai Summit - Force Demon Creator Board Baloon"] = {
121144,
},
["Quest - Kun-Lai Summit - Summon Baloon for Ride"] = {
121145,
},
["Quest - Kun-Lai Summit - Board Balloon Seat 3"] = {
121149,
},
["Quest - Kun-Lai Summit - Force Demon Creator Board Baloon Seat 3"] = {
121150,
},
["Quest - Kun-Lai Summit - End Baloon Ride"] = {
121151,
},
["Challenge Mode - 2 Second Warning"] = {
121155,
},
["Challenge Mode - 1 Second Warning"] = {
121156,
},
["Challenge Mode - 0 Second GO"] = {
121157,
},
["Challenge Mode - Completed Emote"] = {
121158,
},
["Challenge Mode - Difficulty Aura"] = {
121159,
},
["Lancio dello Scudo"] = {
121173,
},
["Eruzione di Fiamme"] = {
121174,
},
["Evocazione: Gu'jaw"] = {
121178,
},
["Evocazione: Gor'jaw"] = {
121179,
},
["Contemplazione"] = {
121183,
342175,
},
["Quest - Kun-Lai Summit - Summon Ban Guardian"] = {
121187,
},
["Summon Spawn of Gu'jaw"] = {
121191,
},
["Iscrizione Superiore della Zanna della Tigre"] = {
121192,
126997,
},
["Iscrizione Superiore dell'Artiglio della Tigre"] = {
121193,
126996,
},
["Iscrizione Superiore del Corno di Yak"] = {
121194,
126994,
},
["Iscrizione Superiore della Gru Selvaggia"] = {
121195,
126995,
},
["Paragon 5"] = {
121198,
},
["Quest - Kun-Lai Summit - Ban Summons Cleanup"] = {
121199,
},
["Trasporto Balla di Fieno"] = {
121202,
121204,
121206,
121207,
121208,
121209,
269149,
},
["Arrivo di Gor'jaw"] = {
121203,
},
["Quest - Kun-Lai Summit - Summon Ban for Monastery"] = {
121205,
},
["Trasporto Cestino da Picnic"] = {
121210,
121211,
121212,
121213,
121214,
121215,
},
["Trasporto Cestino di Grano"] = {
121216,
121218,
121222,
121225,
121226,
121227,
},
["Yellow Ball Aura"] = {
121217,
},
["Purple Ball Aura"] = {
121219,
},
["Green Ball Aura"] = {
121220,
},
["Orange Ball Aura"] = {
121221,
},
["Dardo Spirituale Inferiore"] = {
121229,
},
["Hawkmaster with Hawk Aura"] = {
121240,
},
["Into the Mists Scene"] = {
121243,
},
["Spirito della Furia"] = {
121244,
155636,
},
["Rabia Crescente"] = {
121246,
},
["Into the Mists MASTER"] = {
121248,
},
["Spintone!"] = {
121249,
},
["Quest - Kun-Lai Summit - Yaungol Oil Effect"] = {
121258,
},
["Lancio Balla di Fieno"] = {
121264,
},
["Lancio Cestino da Picnic"] = {
121266,
},
["Lancio Cestino di Grano"] = {
121269,
},
["Evocazione: Forzuto di Niuzao"] = {
121270,
},
["Spawn Mantid Fliers Aura"] = {
121276,
},
["Quest - Kun-Lai Summit - Ban Quest Ping"] = {
121277,
},
["Assalti Potenti"] = {
121283,
420792,
420793,
},
["Grummle Floot"] = {
121294,
140960,
},
["Colpo del Cannone di Nurong"] = {
121298,
121299,
},
["Mogu Spectre Visual"] = {
121303,
},
["Summon Personal Nurong's Gun Vehicle"] = {
121307,
},
["Nurong's Gun Vehicle Visual Aura"] = {
121321,
},
["Zouchin Village (Cloudy/Light Rain)"] = {
121323,
},
["Resina Malleabile"] = {
121421,
121422,
},
["Colpo Violento"] = {
121445,
},
["Resina a Presa Rapida"] = {
121447,
122063,
},
["Lama d'Ombra"] = {
121473,
200647,
200662,
274061,
277524,
},
["Shadow Blade Off-hand"] = {
121474,
},
["Benedizione dell'Oratore dell'Acqua"] = {
121483,
216528,
},
["Uggamento"] = {
121484,
},
["Diapason dei Klaxxi"] = {
121490,
121527,
122779,
122796,
126372,
126377,
},
["Sparizione Impulso Risonante"] = {
121493,
},
["ScaryCam"] = {
121529,
},
["Paura del Buio"] = {
121532,
296800,
307261,
430823,
441390,
441633,
1226941,
1266682,
1315479,
1315587,
},
["Vomito d'Ambra"] = {
121533,
123472,
},
["Ping Random Unburrow Bunny"] = {
121534,
},
["Archibugio di Precisione dei Ferroscuro"] = {
121535,
},
["Piuma Angelica"] = {
121536,
121557,
158624,
},
["See Quest Invis 05 (Paragon 1)"] = {
121537,
},
["Self Submerge Trigger"] = {
121538,
},
["Evocazione: Fei Li"] = {
121542,
},
["Into the Mists TELEPORT TIMER"] = {
121543,
},
["Into the Mists MASTER 02"] = {
121544,
},
["Into the Mists Scene - JF"] = {
121545,
},
["Jade Forest - Unlearned Flight to Cliffside 01"] = {
121553,
},
["Jade Forest - Unlearned Flight to Cliffside 02"] = {
121554,
},
["Jade Forest - Unlearned Flight to Cliffside 03"] = {
121555,
},
["Jade Forest - Unlearned Flight to Cliffside 04"] = {
121556,
},
["Replace Stand with No"] = {
121568,
},
["Replace Stand with Cry"] = {
121569,
},
["Replace Stand with Ready 1H"] = {
121571,
},
["Effetto Portale: Relitto della Furia di Malogrido"] = {
121574,
121606,
},
["Raffica di Cannone"] = {
121577,
121600,
121605,
121607,
121608,
121609,
121610,
121611,
121613,
127529,
127530,
127531,
142058,
148159,
156128,
156129,
168129,
168148,
168384,
168385,
168390,
168511,
168514,
168515,
168537,
168539,
168540,
168541,
168552,
168820,
168822,
168927,
168929,
169079,
172593,
172594,
172596,
172597,
173470,
173477,
173479,
175118,
175119,
175144,
175145,
176126,
176127,
176128,
176129,
176131,
256369,
256371,
256372,
257304,
257305,
257309,
257310,
257453,
257540,
257583,
257585,
257753,
257962,
257963,
257964,
257965,
258850,
259301,
260283,
260341,
260343,
260956,
274421,
274488,
274490,
275883,
280673,
280674,
280676,
280677,
280678,
280679,
281591,
281926,
282363,
282377,
282378,
284820,
286290,
347370,
433047,
1312590,
1312593,
1312594,
},
["Dardo di Rabbia"] = {
121596,
357135,
},
["Morso della Lucciola della Linfa"] = {
121602,
},
["Creazione Bersaglio dell'Arciere"] = {
121618,
},
["Galleon Anim Replacement Set"] = {
121619,
},
["Tra l'Incudine e il Saurok"] = {
121626,
},
["Forcecast Between a Saurok and a Hard Place"] = {
121627,
},
["Estrazione dell'Essenza"] = {
121631,
121644,
121880,
152325,
152328,
},
["The Klaxxi Council: Begin Taxi"] = {
121637,
},
["Tempo delle Storie: Tra l'Incudine e il Saurok"] = {
121643,
124938,
},
["Forcecast Riot Shield Throw Away"] = {
121649,
},
["Drop All Remaining Archery Targets"] = {
121654,
},
["Grunt Aura - Melee"] = {
121658,
},
["Grunt Reaction - Melee"] = {
121660,
},
["Grunt Reaction - Ranged"] = {
121661,
121724,
},
["Grunt Aura - Ranged"] = {
121662,
},
["Evocazione: Taran Zhu"] = {
121676,
122468,
125252,
129611,
130890,
130891,
130963,
131735,
131758,
141571,
208411,
},
["Cosmetic - Small Dust (Thunder King Tablet)"] = {
121684,
},
["Azzurro"] = {
121717,
},
["Mount/Morph World Impact Only"] = {
121720,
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
["Lancio di Detriti"] = {
121762,
322943,
322945,
322974,
323432,
346036,
},
["To Bridge Earth and Sky: Cancel Aura"] = {
121766,
},
["Destino dei Kor'thik"] = {
121774,
121782,
121784,
},
["Ring Worm Intro Teleport"] = {
121776,
},
["Start Ring Worm Intro Camera"] = {
121780,
},
["Ring Worm Intro Camrea Teleport Timer"] = {
121781,
},
["Ring Worm Intro Guardian Ping and Phase Update"] = {
121785,
},
["Ring Worm Quest Start Guardian Ping"] = {
121786,
},
["Fune degli Shandaren"] = {
121798,
130559,
},
["Destino dei Sra'thik"] = {
121802,
121803,
121804,
},
["Cavalcatura RAF III"] = {
121805,
},
["Destino degli Zar'thik"] = {
121807,
121809,
121812,
},
["Saggezza del Combattimento"] = {
121817,
129914,
453327,
453328,
453334,
},
["Alanotte d'Ossidiana"] = {
121820,
},
["Shado-Pan Rope Aura"] = {
121831,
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
["Raccolta Barile"] = {
121863,
305542,
},
["Raccolta Boccale"] = {
121864,
},
["Adesso ti Gancio!"] = {
121865,
127657,
127659,
},
["Evocazione: Barilotto di Polvere da Sparo"] = {
121868,
},
["Spawn Unga Totem Corpse"] = {
121869,
},
["Lancio Barilotto di Polvere da Sparo"] = {
121870,
206200,
},
["Lancio Mannaia"] = {
121871,
121872,
121888,
323471,
323489,
323496,
327389,
},
["Powder Keg Target State"] = {
121873,
},
["Prigione d'Ambra"] = {
121874,
121876,
121881,
121885,
127266,
129078,
417736,
417759,
417778,
417786,
},
["Sei Stato Ganciato!"] = {
121875,
},
["Effetto Arrivo Uncino"] = {
121877,
},
["Trasporto Birra Unga"] = {
121878,
130268,
},
["BA-BAM!"] = {
121879,
121918,
},
["Cuore del Caos"] = {
121884,
},
["Lancio della Birra Unga nel Calderone"] = {
121886,
},
["Eye Trigger Ping"] = {
121887,
},
["Powder Keg Targeting"] = {
121889,
},
["Occhi"] = {
121890,
167536,
},
["Lancio Bottiglia Rotta"] = {
121891,
},
["Primi Sintomi di Scorbuto"] = {
121893,
},
["Evocazione: Lory"] = {
121894,
},
["Evocazione: Arancia Anti Scorbuto"] = {
121895,
},
["Evocazione: Uccelli"] = {
121899,
},
["Evocazione: Arancia Anti Scorbuto (Giocatore)"] = {
121901,
},
["Cancel Throw Cleaver"] = {
121904,
},
["Presa Arancia"] = {
121905,
},
["Tazza Raccolta"] = {
121906,
},
["Barile Raccolto"] = {
121907,
131760,
},
["Consumo Arancia"] = {
121909,
},
["Scorbuto"] = {
121910,
121914,
141962,
},
["Richiamo degli Uccelli"] = {
121911,
},
["Vitamina C"] = {
121913,
141517,
142132,
},
["Calcio del Teschio"] = {
121915,
137707,
},
["Trasformazione Geist"] = {
121916,
127534,
},
["Unga Jungle Brew Keg Scaling Aura"] = {
121917,
},
["Evocazione: Fune"] = {
121919,
121944,
121952,
121956,
186906,
187364,
},
["Glifo - Corno Invernale"] = {
121920,
},
["Consumo Banana"] = {
121921,
121925,
393938,
1216998,
1217000,
},
["Break Amber: Initiate"] = {
121922,
132572,
},
["Respond to Orange Throw"] = {
121923,
},
["Respond to Orange Pickup"] = {
121924,
},
["Unga Brew Keg Scaling Aura Cover"] = {
121926,
},
["Force Player to Ping Throw"] = {
121927,
},
["Force Player to Ping Pickup"] = {
121928,
},
["Stordimento Capitano Gancino"] = {
121929,
},
["Fixate on Orange Carrier"] = {
121930,
},
["Cannon State"] = {
121932,
},
["Babam Keg Aura"] = {
121933,
},
["Birra Unga"] = {
121934,
},
["Totem dell'Isola delle Scimmie"] = {
121936,
},
["Sguardo della Scimmia Infuriata"] = {
121937,
},
["Drop Brew"] = {
121938,
122131,
123538,
130262,
},
["Evocazione: Birra"] = {
121939,
130263,
},
["Furto Arancia"] = {
121940,
},
["Rinfresco di Bo"] = {
121941,
},
["Barile del Boss Raccolto"] = {
121942,
},
["Unga Brew Progress Bar"] = {
121943,
},
["Send Event Cauldron Event Completion"] = {
121945,
},
["Babam Powder Kegs Aura"] = {
121946,
},
["Una mela al Giorno..."] = {
121947,
},
["Crescita Parassitica"] = {
121949,
122359,
123227,
123265,
123278,
123279,
123280,
123409,
123410,
123411,
123412,
123413,
123414,
123415,
124366,
124367,
124374,
124376,
168885,
},
["Frustrazione"] = {
121950,
1280821,
},
["Brewmaster Bo's Healing"] = {
121953,
},
["Razzo Ba-Bam"] = {
121954,
121958,
},
["Brewmaster Bo's Healing Aura"] = {
121955,
},
["Chihozen Binono - Costume"] = {
121959,
},
["Pugno Fendente"] = {
121960,
},
["Turbine di Raffica di Razzi"] = {
121962,
},
["Throw Spilled Unga Brew in Cauldron"] = {
121963,
},
["Spawn Pool of Bad Brew"] = {
121964,
},
["Bombardiere della Giungla"] = {
121965,
},
["Evocazione: Birra Spillata"] = {
121969,
123204,
},
["Lancio Esplosione Barile"] = {
121972,
},
["Cura per lo Scorbuto"] = {
121973,
},
["Spruzzo di Birra"] = {
121974,
193851,
},
["Chihozen Binono Keg Aura"] = {
121976,
},
["Sparizione Arancia"] = {
121977,
},
["Scorbuto Grave!"] = {
121978,
},
["Tornado Tropicale"] = {
121979,
121983,
121985,
},
["Remove Grab Aura"] = {
121980,
},
["Incanta Arma - Arma Magica"] = {
121988,
},
["Arma Magica"] = {
121992,
},
["Bisturi d'Ambra"] = {
121994,
121995,
},
["Ambra Fusa"] = {
122004,
122005,
},
["Enchantment Passive Test"] = {
122008,
},
["Lancio Boccale in Fiamme"] = {
122010,
122022,
},
["Mantid Wave Controller"] = {
122019,
},
["The Klaxxi Council: Taxi Broadcasts"] = {
122020,
},
["Mascotte"] = {
122026,
1244920,
1244922,
},
["Set Alternate Power to 0"] = {
122040,
},
["Hozen Pirate Ship Sail"] = {
122060,
},
["Resina Corrosiva"] = {
122064,
122123,
128425,
128427,
128428,
129005,
},
["Bro Grab"] = {
122068,
},
["The Klaxxi Council: Kill Credit"] = {
122070,
},
["Copia Salute"] = {
122074,
},
["Proc on Any Harmful Hit"] = {
122077,
},
["Paura della Morte"] = {
122078,
296810,
},
["Bomb Runner"] = {
122079,
},
["Bomba da Spiaggia"] = {
122080,
},
["The Klaxxi Council: Trigger Set 01"] = {
122084,
},
["The Klaxxi Council: Trigger Kil'ruk 01"] = {
122085,
},
["Kaboom della Bomba da Spiaggia"] = {
122087,
},
["Scorta in Corso"] = {
122088,
122089,
},
["Fiery Aura LARGE"] = {
122091,
},
["Bambuzzato"] = {
122099,
307819,
},
["Bengala da Cannone"] = {
122101,
},
["Cannon Impact"] = {
122103,
},
["Evocazione: Batu"] = {
122104,
},
["Prescelto di Elune"] = {
122114,
},
["Paura dell'Abbandono"] = {
122119,
},
["Paura dell'Altezza"] = {
122120,
1301304,
1301323,
1301325,
1301327,
1301329,
1302835,
1313538,
1321888,
1329772,
},
["Yak Gravemente Difettoso"] = {
122124,
},
["Pozza di Resina Corrosiva"] = {
122125,
},
["Throw Keg Visual"] = {
122129,
},
["Liberazione Serpe"] = {
122132,
},
["Guscio della Foresta"] = {
122134,
},
["Summon Ghosts from Urns - Summons"] = {
122137,
},
["Evocazione: Aggressore Unga"] = {
122148,
},
["Lestezza"] = {
122149,
},
["Aiuto di Rikkitun"] = {
122153,
},
["Depistaggio di Kil'ruk"] = {
122156,
},
["Artigli d'Acciaio"] = {
122157,
},
["Nuova Ossessione"] = {
122158,
123075,
131767,
},
["Zaino Birra dei Pandaren"] = {
122159,
},
["Razzia"] = {
122161,
142228,
142269,
142270,
142272,
148676,
148677,
148681,
157742,
157744,
157756,
354145,
354146,
354147,
400254,
449248,
449276,
449277,
449279,
1222466,
1222468,
},
["Motherseed Visual Aura"] = {
122162,
},
["Cavalcatura Barile"] = {
122163,
122169,
},
["Levitazione Semematerno"] = {
122165,
},
["Reverse Cast Reave"] = {
122166,
},
["Cosmetic - Loot Sparkles - GREEN"] = {
122170,
},
["Canto di Rikkitun"] = {
122171,
122957,
128415,
},
["Evocazione: Antica Caccia"] = {
122172,
},
["Forcecast Summon Ancient Haunt"] = {
122173,
},
["Evocazione: Grosso Uccello"] = {
122178,
},
["Globo dell'Ombra"] = {
122183,
429937,
1222895,
1222896,
1238920,
},
["Summon Barrel Stalker"] = {
122184,
125918,
},
["Inseguitore della Vita"] = {
122185,
},
["Effetto Portale: Unga Ingu"] = {
122186,
},
["Antico Rimedio degli Hozen"] = {
122190,
},
["Nebbia Rinvigorente di Bo"] = {
122192,
122194,
123898,
123908,
126667,
},
["Kill Credit WEST"] = {
122195,
},
["Kill Credit SOUTHEAST"] = {
122196,
},
["Kill Credit NORTHEAST"] = {
122197,
},
["Bersaglio Sonico"] = {
122201,
},
["Quest - Townlong Steppes - Destroy Yak"] = {
122202,
},
["Barrel Targeting"] = {
122205,
},
["Alcolico di Panza Forte"] = {
122206,
},
["Fiamma di Giada"] = {
122208,
122210,
},
["Richiamo del Razziatore del Vento"] = {
122209,
},
["Bruciore di Giada"] = {
122211,
},
["Fiamma di Giada Periodica"] = {
122212,
},
["Hui Gigante"] = {
122213,
},
["Set Anchor Point"] = {
122219,
},
["Reverse Cast Ride S3 (Seat 1 target)"] = {
122227,
},
["Reverse Cast Ride S4 (Seat 2 Target)"] = {
122228,
},
["Pece Cristallizzata"] = {
122246,
},
["Scansione Cannonieri"] = {
122247,
},
["Light's Hammer Cosmetic"] = {
122257,
122258,
158407,
158408,
338929,
},
["Birra Maledetta"] = {
122260,
},
["PRK Test II"] = {
122261,
},
["Horde Intro Alliance Cannonfire Trails"] = {
122262,
},
["Complete \"Make A Fighter Out of Me\" Clean Up"] = {
122264,
},
["Cancel Aura: Angel of Death Preview"] = {
122265,
},
["Reliquia della Terra Desolata"] = {
122266,
122273,
},
["Suggello della Terra Desolata"] = {
122267,
122274,
},
["Emblema della Terra Desolata"] = {
122268,
122275,
},
["Fregio della Terra Desolata"] = {
122269,
122276,
},
["Distintivo della Terra Desolata"] = {
122270,
122277,
},
["Shomi Kill Credit"] = {
122271,
124304,
124306,
},
["Shomi Quest Giver Record On"] = {
122272,
},
["Diminuzione del Dolore"] = {
122278,
123715,
175395,
},
["Elisir Curativo"] = {
122280,
122281,
427296,
428439,
467281,
},
["Hold Barrel"] = {
122297,
},
["Fei Li Guardian Aura"] = {
122298,
},
["Cancel Impaling Spear"] = {
122299,
},
["Psyfiend Visual"] = {
122300,
},
["Quest - Townlong Steppes - Summon Hopping Ghosts"] = {
122308,
},
["Marchio delle Catacombe"] = {
122309,
122319,
},
["Sigillo delle Catacombe"] = {
122310,
122320,
},
["Emblema delle Catacombe"] = {
122311,
122321,
},
["Medaglione delle Catacombe"] = {
122312,
122322,
},
["Simbolo delle Catacombe"] = {
122313,
122323,
},
["Sigillo della Compassione"] = {
122314,
122324,
},
["Sigillo della Fedeltà"] = {
122315,
122325,
},
["Sigillo della Grazia"] = {
122316,
122326,
},
["Sigillo della Pazienza"] = {
122317,
122327,
},
["Sigillo della Devozione"] = {
122318,
122328,
},
["Quest - Townlong Steppes - Summon Hopping Ghosts 4"] = {
122330,
},
["Quest - Townlong Steppes - Summon Hopping Ghosts 3"] = {
122331,
},
["Quest - Townlong Steppes - Summon Hopping Ghosts 2"] = {
122332,
},
["Sonic Ring Visual [DNT]"] = {
122334,
},
["Cosmetic - Soul Trap"] = {
122335,
},
["Anello Sonico"] = {
122336,
},
["Mille Pugni"] = {
122337,
},
["Scelta: Fei Li"] = {
122338,
},
["Scelta: Fior di Neve"] = {
122339,
},
["Scelta: Yalia Soffio Saggio"] = {
122340,
},
["Scene Timer 01"] = {
122341,
},
["Locate Paragon 4 Quest Credit"] = {
122342,
},
["Taglio in Nero"] = {
122343,
},
["Trasporto Barile"] = {
122345,
131820,
214133,
217059,
249732,
260516,
289024,
302318,
306708,
312430,
317266,
317397,
1235262,
1241997,
},
["Assegnamento Barile"] = {
122346,
122347,
130294,
},
["Aura Corrosiva"] = {
122348,
122349,
},
["Barili"] = {
122353,
},
["Evocazione: Fior di Neve"] = {
122356,
},
["Evocazione: Yalia Soffio Saggio"] = {
122357,
},
["Hozen Pirate Ship Sail Back"] = {
122361,
},
["Summon Sonic Rings - Tri Shot"] = {
122362,
},
["Clear Barrel Delivery"] = {
122363,
},
["Segmenti Mortali"] = {
122364,
140833,
140834,
140835,
140836,
140837,
140838,
157359,
},
["Summon Sonic Rings - 4 Diagonals"] = {
122365,
122366,
122367,
122368,
},
["Rimodellamento Vitale"] = {
122370,
122784,
124136,
},
["Flagello degli Hozen"] = {
122373,
},
["Forcecast Hozenbane"] = {
122374,
},
["Summon Sonic Rings - Sprial Clockwise"] = {
122375,
},
["Caduta Barile"] = {
122376,
},
["Summon Sonic Rings - Ripple"] = {
122377,
},
["Zhu's Despair: Quintessence Repo Yi-Mo"] = {
122384,
},
["Forcecast Barrel Drop"] = {
122385,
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
["Assalto d'Ambra"] = {
122389,
},
["Colpo di Balestra"] = {
122391,
165426,
182106,
265499,
269119,
276657,
325571,
329020,
346414,
350952,
361912,
376942,
377722,
458730,
},
["Ornamento Magico Ceruleo Superiore"] = {
122392,
125555,
},
["Ornamento Magico Perlescente Superiore"] = {
122393,
125554,
},
["Lotta per il Controllo"] = {
122395,
},
["Fire the Defender"] = {
122397,
},
["Esplosione d'Ambra"] = {
122398,
122402,
133603,
136123,
143967,
146511,
312095,
312246,
312257,
312261,
},
["Codardi!"] = {
122399,
},
["Frenesia Ittica"] = {
122404,
},
["Pioggia di Lame"] = {
122406,
122407,
239081,
239082,
239083,
393270,
393278,
393282,
393289,
},
["Assalto dei Kor'thik"] = {
122409,
123962,
123963,
},
["Lancio Mano Primaria"] = {
122410,
},
["Rig Rig Pazzo"] = {
122411,
},
["Fuoriuscita di Birra"] = {
122414,
},
["Fuoriuscita di Birra (Presa)"] = {
122417,
},
["Freccia Imbevuta di Pece"] = {
122423,
126328,
129119,
},
["Fuoco Birrario"] = {
122424,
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
["Scoppio del Tappo di Sughero"] = {
122436,
},
["Summon Sonic Rings - Quad Shot"] = {
122437,
},
["Sha Attivo"] = {
122438,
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
386941,
394514,
1252974,
1252975,
},
["Quest - Townlong Steppes - Summon Protector Yi"] = {
122441,
},
["Evocazione: Lao-Chin"] = {
122442,
122459,
122463,
125250,
},
["Energy Drain & 50% HP"] = {
122452,
},
["Oro Attivo"] = {
122453,
124176,
},
["Urto della Tartaruga"] = {
122462,
122466,
122469,
},
["Smaterializzazione"] = {
122464,
122465,
353361,
353362,
357819,
360560,
453199,
461456,
461498,
1235581,
1239327,
},
["Tocco del Karma"] = {
122470,
124280,
125174,
},
["Ping - Player is <= 50% Health"] = {
122471,
},
["Ping - Player is <= 25% Health"] = {
122472,
},
["Generic - Register with Demon Creator as Health Listener"] = {
122476,
},
["Ookie's Keg Aura"] = {
122478,
},
["Snatch Master's Flame Backup Aura Timer"] = {
122483,
},
["Forced Open Edict of Temperance"] = {
122484,
},
["Consumo Pesce"] = {
122485,
122493,
164468,
168473,
182518,
182520,
210187,
214223,
348925,
1295442,
1307051,
},
["Forced Open Edict of Temperance Aura"] = {
122486,
},
["Aspetto del Falco"] = {
122487,
204593,
204597,
},
["Aspetto del Ghepardo"] = {
122489,
186257,
186258,
186283,
203233,
263829,
343241,
356781,
391082,
391337,
},
["Aspetto del Branco"] = {
122490,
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
["Cosmetic Shadow Channel"] = {
122499,
177757,
184330,
184801,
},
["Ingrandimento"] = {
122500,
289023,
303011,
370276,
},
["Potere della Carota"] = {
122501,
},
["Riso Razzo"] = {
122502,
},
["Ambra Ardente"] = {
122503,
122504,
123020,
},
["Generic - Unregister with Demon Creator as Health Listener"] = {
122505,
},
["Trigger Lao-Chin Holdout Finished Line"] = {
122508,
},
["Summon Sonic Rings - Backwards"] = {
122511,
},
["Summon Sonic Rings - Forward and Back"] = {
122512,
},
["Consumo d'Ambra"] = {
122516,
123156,
},
["Clear Has Barrel"] = {
122518,
},
["Trigger Lao-Chin Holdout Turn-in Despawn"] = {
122521,
},
["Svuotamento Barile (Cima)"] = {
122522,
},
["Evocazione: Aura Boss Tiro a Segno dei Mantid"] = {
122525,
},
["Evocazione: Boss Tiro a Segno dei Mantid"] = {
122526,
},
["Spirito Fatato"] = {
122529,
122564,
122567,
123309,
123311,
},
["Rude Wakening: Boss Whisper 1"] = {
122530,
},
["Flying Boss Kill Credit"] = {
122533,
},
["Rude Wakening: Sonic Pulse"] = {
122536,
},
["Selezione Barile"] = {
122537,
230882,
},
["Carapace d'Ambra"] = {
122540,
},
["Rude Wakening: Malik Rises"] = {
122544,
},
["See Quest Invis 06 (Paragon 2)"] = {
122545,
},
["Quest - Brew Explosion Visual"] = {
122546,
},
["Boss Proximity Aura"] = {
122548,
},
["Teletrasporto: Festival di Birraluna"] = {
122549,
},
["Rude Wakening: Trigger Malik 01"] = {
122550,
},
["Pulizia del Ripiano"] = {
122553,
},
["The Challenger's Ring: Summon Snow Blossom Actor"] = {
122554,
},
["Mutazione Concentrata"] = {
122556,
},
["The Challenger's Ring: Summon Snow Blossom Fighter"] = {
122557,
},
["Generic - Timer Aura"] = {
122558,
},
["See Corpse Aura"] = {
122559,
},
["Invisible Corpse Aura"] = {
122560,
},
["Force Nearby Players to Phase Update"] = {
122561,
},
["Evocazione: Nurong"] = {
122563,
124159,
125249,
129162,
},
["Addestramento Shomi"] = {
122565,
},
["Start Spyglass Camera"] = {
122566,
},
["Elmo della Guardia Spiritica"] = {
122568,
},
["Spallacci della Guardia Spiritica"] = {
122569,
},
["Pettorale Corazzato della Guardia Spiritica"] = {
122570,
},
["Guanti Lunghi della Guardia Spiritica"] = {
122571,
},
["Gambali Corazzati della Guardia Spiritica"] = {
122572,
},
["Bracciali della Guardia Spiritica"] = {
122573,
},
["Stivali della Guardia Spiritica"] = {
122574,
},
["Cintura della Guardia Spiritica"] = {
122575,
},
["Elmo Ectoforgiato"] = {
122576,
},
["Spallacci Ectoforgiati"] = {
122577,
},
["Pettorale Corazzato Ectoforgiato"] = {
122578,
},
["Guanti Lunghi Ectoforgiati"] = {
122579,
},
["Gambali Corazzati Ectoforgiati"] = {
122580,
},
["Bracciali Ectoforgiati"] = {
122581,
},
["Stivali Ectoforgiati"] = {
122582,
},
["Cintura Ectoforgiata"] = {
122583,
},
["Elmo d'Acciaio Leggero"] = {
122584,
},
["Spallacci d'Acciaio Leggero"] = {
122585,
},
["Pettorale Corazzato d'Acciaio Leggero"] = {
122586,
},
["Guanti Lunghi d'Acciaio Leggero"] = {
122587,
},
["Gambali Corazzati d'Acciaio Leggero"] = {
122588,
},
["Bracciali d'Acciaio Leggero"] = {
122589,
},
["Stivali d'Acciaio Leggero"] = {
122590,
},
["Cintura d'Acciaio Leggero"] = {
122591,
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
["Elmo d'Acciaio Leggero Impeccabile"] = {
122608,
},
["Spallacci d'Acciaio Leggero Impeccabili"] = {
122609,
},
["Pettorale Corazzato d'Acciaio Leggero Impeccabile"] = {
122610,
},
["Guanti Lunghi d'Acciaio Leggero Impeccabili"] = {
122611,
},
["Gambali Corazzati d'Acciaio Leggero Impeccabili"] = {
122612,
},
["Bracciali d'Acciaio Leggero Impeccabili"] = {
122613,
},
["Stivali d'Acciaio Leggero Impeccabili"] = {
122614,
},
["Cintura d'Acciaio Leggero Impeccabile"] = {
122615,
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
122633,
130100,
},
["Scudo d'Acciaio Leggero"] = {
122635,
},
["Scudo della Guardia Spiritica"] = {
122636,
},
["Ascia di Filo Forgiato"] = {
122637,
},
["Lama Ectoforgiata"] = {
122638,
},
["Martello Ectoplasmico"] = {
122639,
},
["Lama Spiritica della Decimazione"] = {
122640,
},
["Scheggia Fantasma"] = {
122641,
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
["Saluto dei Abitanti"] = {
122657,
122658,
},
["Cosmetic - Drink In Chair"] = {
122659,
},
["JEWELCRAFTING TEMPLATE"] = {
122660,
},
["Vera di Lapislazzuli"] = {
122661,
},
["Collana d'Alessandrite"] = {
122662,
},
["Pietraladra della Divinazione"] = {
122663,
},
["Cuore della Terra"] = {
122664,
},
["Vera d'Ombra di Pietraladra"] = {
122665,
},
["Anello con Sigillo del Signore"] = {
122666,
},
["Anello del Leone"] = {
122667,
},
["Vera del Sangue"] = {
122668,
},
["Riflesso del Mare"] = {
122669,
},
["Amuleto dello Spaccagolem"] = {
122670,
},
["Catenina della Vedova"] = {
122671,
},
["Fede di Cielolustro"] = {
122672,
},
["Pendente di Opale Tigrato"] = {
122673,
},
["Occhio della Serpe Delicato"] = {
122674,
},
["Occhio della Serpe Ardito"] = {
122675,
},
["Occhio della Serpe Brillante"] = {
122676,
},
["Occhio della Serpe Sfavillante"] = {
122677,
},
["Occhio della Serpe Solido"] = {
122678,
},
["Occhio della Serpe Scaltro"] = {
122679,
},
["Occhio della Serpe Liscio"] = {
122680,
},
["Occhio della Serpe Rigido"] = {
122681,
},
["Occhio della Serpe Rapido"] = {
122682,
},
["Occhio della Serpe Preciso"] = {
122683,
},
["Occhio della Serpe Fratturato"] = {
122684,
},
["Occhio della Serpe Sfolgorante"] = {
122685,
},
["Reliquia del Verme del Terrore"] = {
122686,
122696,
},
["Talismano dei Dieci Canti"] = {
122687,
122697,
},
["Treccia dei Dieci Canti"] = {
122688,
122698,
},
["Cappio dei Dieci Canti"] = {
122689,
122699,
},
["Distintivo del Verme del Terrore"] = {
122690,
122700,
},
["Reliquia di Kypari Zar"] = {
122691,
122701,
},
["Sigillo di Kypari Zar"] = {
122692,
122702,
},
["Emblema di Kypari Zar"] = {
122693,
122703,
},
["Fregio di Kypari Zar"] = {
122694,
122704,
},
["Distintivo di Kypari Zar"] = {
122695,
122705,
},
["Rimozione Rumore"] = {
122706,
},
["Noise Cancelling"] = {
122707,
},
["Yak della Grande Spedizione"] = {
122708,
122729,
},
["Fervore e Brio"] = {
122713,
122718,
314333,
314385,
314431,
314432,
},
["Alacrità dei Raminghi della Sapienza"] = {
122714,
},
["Effetto del Portale: Guarnigione degli Shandaren"] = {
122716,
138816,
138819,
},
["Portale: Guarnigione degli Shandaren"] = {
122717,
138818,
},
["Raccolta dell'Ombra"] = {
122720,
122721,
122722,
122723,
122724,
},
["Emit Shade"] = {
122725,
},
["Portale: Shan'ze Dao"] = {
122726,
},
["Effetto del Portale: Shan'ze Dao"] = {
122727,
},
["A Cry in the Dark: Trigger Set 01"] = {
122728,
},
["Cavalcatura Yak"] = {
122730,
305789,
305928,
306306,
},
["Create Noise Cancelling Area Trigger"] = {
122731,
},
["Jade Raccoon Despawn Aura - HW"] = {
122732,
},
["Sparizione Procione di Giada"] = {
122733,
},
["Cones Broken"] = {
122737,
},
["The Challenger's Ring: Despawn Summons"] = {
122742,
},
["The Challenger's Ring: Summon Yalia Sagewhisper Fighter"] = {
122746,
},
["Richiamo degli Spiriti Afflitti"] = {
122747,
},
["Pesciolino"] = {
122748,
},
["Chiedi a Mistico Cappello Piumato di Andarsene"] = {
122750,
},
["Chiedi al Cugino Mani Lente di Andarsene"] = {
122751,
},
["Punto Debole"] = {
122757,
123235,
123423,
123424,
123425,
123426,
123427,
123428,
136780,
136781,
160734,
170967,
183239,
238068,
},
["Esalazione"] = {
122760,
122761,
418269,
418308,
},
["Abbandono Anello della Sfida"] = {
122762,
},
["Snow Blossom Guardian Aura"] = {
122765,
},
["Yalia Guardian Aura"] = {
122766,
},
["Ombre del Terrore"] = {
122767,
122768,
125843,
},
["Forcecast Ping Fighter"] = {
122772,
},
["Ping Fighter"] = {
122776,
},
["Dispersione della Magia"] = {
122783,
1243287,
},
["Raggio d'Ambra"] = {
122785,
128110,
},
["The Challenger's Ring: Summon Yalia Actor"] = {
122787,
},
["Aggiornamento Fasi e Evocazione: Rocce"] = {
122788,
},
["Ambra Ribollente"] = {
122790,
122977,
125719,
128912,
},
["Yi Guardian Aura"] = {
122793,
},
["Respinta d'Ambra"] = {
122798,
},
["Bound With Wood: Create Wood"] = {
122817,
},
["Polvere Frullante"] = {
122823,
122825,
122826,
122833,
},
["Test Vehicle"] = {
122824,
147984,
},
["Benda degli Shandaren"] = {
122829,
},
["Chao Guardian Aura"] = {
122830,
},
["Slap Flitterling"] = {
122834,
},
["Blasterboot Jump 02"] = {
122836,
},
["Evocazione: Kaz'tik Visuale"] = {
122837,
},
["Squarcio della Tempesta"] = {
122838,
122839,
122842,
122850,
122853,
122854,
125689,
125690,
125692,
472662,
},
["Sha Active Sky"] = {
122841,
},
["Blasterboot Jump 01"] = {
122846,
},
["Blasterboot Visual"] = {
122848,
},
["Ringhio del Cane"] = {
122849,
},
["Raid Warning: I'm Standing In Cleansing Waters"] = {
122851,
},
["Soffio di Sole"] = {
122855,
123105,
},
["I Cani mi Odiano"] = {
122856,
},
["Cancel Fixate Aura on Players"] = {
122859,
},
["Stendardo del Loto Dorato"] = {
122863,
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
["Provocazione del Cane"] = {
122875,
},
["QA Test Disarm"] = {
122876,
},
["QA Test Cyclone"] = {
122878,
},
["QA Test Incapacitate (Mez DR)"] = {
122879,
122880,
},
["Dardo Instabile"] = {
122881,
122907,
122938,
426684,
426685,
},
["QA Test Silence"] = {
122882,
},
["QA Test Charm"] = {
122883,
},
["QA Test 50% snare"] = {
122885,
},
["QA Test 70% Snare"] = {
122886,
},
["QA Test Interrupt"] = {
122887,
},
["QA Test 25% Heal Reduction"] = {
122889,
},
["QA Test Sprint"] = {
122891,
},
["QA Test Damage Absorb"] = {
122892,
},
["QA Test Heal Absorb"] = {
122893,
},
["Reliquia del Brulichio"] = {
122896,
122901,
},
["Suggello del Brulichio"] = {
122897,
122902,
},
["Emblema del Brulichio"] = {
122898,
122903,
},
["Fregio del Brulichio"] = {
122899,
122904,
},
["Distintivo del Brulichio"] = {
122900,
122905,
},
["QA Test -100% Energy Regen"] = {
122906,
},
["QA Test Cast 50% Speed Reduction"] = {
122909,
},
["QA Test Cast 100% Speed Reduction"] = {
122910,
},
["Pappa del Cane del Maestro dei Segugi"] = {
122911,
},
["Shinyseed Visual Aura"] = {
122915,
},
["Braun il Maestro dei Segugi Divorato"] = {
122916,
},
["Reliquia del Sogno Dorato"] = {
122917,
122922,
},
["Suggello del Sogno Dorato"] = {
122918,
122923,
},
["Emblema del Sogno Dorato"] = {
122919,
122924,
},
["Fregio del Sogno Dorato"] = {
122920,
122925,
},
["Distintivo del Sogno Dorato"] = {
122921,
122926,
},
["Balzo del Cane"] = {
122927,
122929,
122932,
},
["Clear Throat"] = {
122933,
},
["Raccolta Clorofilla"] = {
122934,
},
["Keg Delivery Credit"] = {
122935,
},
["Rescue Captive Spirit Ping"] = {
122937,
},
["Rocce Levitanti"] = {
122940,
},
["Evocazione: Kaz'tik"] = {
122943,
125924,
},
["Iyyokuk's Amber State"] = {
122945,
},
["Evocazione: Sha Instabile"] = {
122946,
122952,
122953,
122954,
},
["Statue Freeze Standing Anim Kit"] = {
122947,
},
["Assalto Invisibile"] = {
122949,
122982,
122994,
123017,
125242,
},
["Stato d'Ambra di Mamma Triplo Malto"] = {
122951,
},
["Ruggito d'Esortazione"] = {
122959,
309675,
},
["Elder Shu Bandage Visual"] = {
122961,
},
["Quest - Townlong Steppes - Summon Chao the Voice"] = {
122971,
},
["Salvaguardia"] = {
122972,
122973,
223657,
223658,
259121,
335196,
335198,
401467,
424654,
424655,
1251390,
1251392,
1251393,
1285978,
},
["Tempesta Celestiale"] = {
122976,
123013,
138634,
138637,
198053,
1234752,
},
["Evocazione: Terrore Incarnato"] = {
122995,
122996,
},
["Corruzione Celestiale"] = {
122997,
},
["Linguista Arcano"] = {
122998,
122999,
210086,
1235476,
1257704,
1302361,
},
["Turbamento"] = {
123011,
123012,
123018,
434779,
434808,
},
["Ambra Instabile"] = {
123014,
123198,
},
["Stato d'Ambra di Han"] = {
123015,
},
["Concentrazione Celestiale"] = {
123016,
},
["Bomba Sonica in Picchiata"] = {
123021,
123029,
123057,
123065,
128112,
},
["Evocazione: Terrorino"] = {
123026,
123027,
123038,
123508,
},
["Rabbia degli Shan'ze"] = {
123031,
},
["Globo Oscuro"] = {
123034,
123364,
123366,
302512,
302517,
302521,
302524,
302592,
302594,
426825,
426826,
426860,
426865,
426873,
450854,
450855,
450856,
450858,
450859,
450860,
},
["Barile dei Mantid Interazione"] = {
123035,
},
["Sussulto"] = {
123036,
},
["Player Throw Barrel"] = {
123039,
},
["Plagiamente"] = {
123040,
132604,
200174,
284485,
292573,
382109,
1230339,
1280137,
},
["Create Stunned White Petal Carp Item"] = {
123041,
},
["Verifica Combattimento"] = {
123042,
123650,
},
["Quest - Townlong Steppes - Summon Lao-Chin"] = {
123046,
},
["Lao-Chin Guardian Aura"] = {
123047,
},
["Evocazione: Han Triplo Malto"] = {
123048,
},
["Ritorno Potente"] = {
123050,
200010,
262484,
262485,
284621,
284622,
343727,
},
["Kaz'tik Emerges Ground Effect"] = {
123053,
},
["Evocazione: Carpa di Petalo Bianco Stordita"] = {
123056,
},
["Pesca di Ren"] = {
123061,
},
["Somministrazione Birra"] = {
123064,
},
["Pioggia Celestiale"] = {
123067,
125075,
},
["Divoramento Gazzella: Carne"] = {
123068,
},
["Divoramento Gazzella: Ossa"] = {
123069,
},
["Divoramento Gazzella"] = {
123070,
},
["Item - Death Knight T14 DPS 2P Bonus"] = {
123077,
},
["Item - Death Knight T14 DPS 4P Bonus"] = {
123078,
},
["Item - Death Knight T14 Blood 2P Bonus"] = {
123079,
},
["Item - Death Knight T14 Blood 4P Bonus"] = {
123080,
},
["Acredine"] = {
123081,
},
["Item - Druid T14 Balance 2P Bonus"] = {
123082,
},
["Item - Druid T14 Balance 4P Bonus"] = {
123083,
},
["Item - Druid T14 Feral 2P Bonus"] = {
123084,
},
["Item - Druid T14 Feral 4P Bonus"] = {
123085,
},
["Item - Druid T14 Guardian 2P Bonus"] = {
123086,
},
["Item - Druid T14 Guardian 4P Bonus"] = {
123087,
},
["Item - Druid T14 Restoration 2P Bonus"] = {
123088,
},
["Item - Druid T14 Restoration 4P Bonus"] = {
123089,
},
["Item - Hunter T14 2P Bonus"] = {
123090,
},
["Item - Hunter T14 4P Bonus"] = {
123091,
},
["Sonic Divebomb Visual"] = {
123094,
},
["Taran Zhu Kill - Achievement"] = {
123095,
},
["Master Snowdrift Kill - Achievement"] = {
123096,
},
["Item - Mage T14 2P Bonus"] = {
123097,
},
["Item - Mage T14 4P Bonus"] = {
123101,
},
["Item - Paladin T14 Holy 2P Bonus"] = {
123102,
},
["Item - Paladin T14 Holy 4P Bonus"] = {
123103,
},
["Item - Paladin T14 Protection 2P Bonus"] = {
123104,
},
["Item - Paladin T14 Protection 4P Bonus"] = {
123107,
},
["Item - Paladin T14 Retribution 2P Bonus"] = {
123108,
},
["Item - Paladin T14 Retribution 4P Bonus"] = {
123110,
},
["Item - Priest T14 Healer 2P Bonus"] = {
123111,
},
["Item - Priest T14 Healer 4P Bonus"] = {
123113,
},
["Item - Priest T14 Shadow 2P Bonus"] = {
123114,
},
["Item - Priest T14 Shadow 4P Bonus"] = {
123115,
},
["Item - Rogue T14 2P Bonus"] = {
123116,
},
["Sha Corruption Cosmetic"] = {
123117,
},
["Item - Rogue T14 4P Bonus"] = {
123122,
},
["Item - Shaman T14 Elemental 2P Bonus"] = {
123123,
},
["Item - Shaman T14 Elemental 4P Bonus"] = {
123124,
},
["Cosmetic Sha Corruption"] = {
123125,
},
["CK TEST STATE FX"] = {
123131,
},
["Item - Shaman T14 Enhancement 2P Bonus"] = {
123132,
},
["Item - Shaman T14 Enhancement 4P Bonus"] = {
123133,
},
["Item - Shaman T14 Restoration 2P Bonus"] = {
123134,
},
["Item - Shaman T14 Restoration 4P Bonus"] = {
123135,
},
["Item - Warlock T14 2P Bonus"] = {
123136,
},
["Furto di Birra"] = {
123137,
},
["Item - Warlock T14 4P Bonus"] = {
123141,
},
["Item - Warrior T14 DPS 2P Bonus"] = {
123142,
},
["Evocazione: Barile Rubato"] = {
123143,
},
["Item - Warrior T14 DPS 4P Bonus"] = {
123144,
},
["Birra del Terrore"] = {
123145,
},
["Item - Warrior T14 Protection 2P Bonus"] = {
123146,
},
["Item - Warrior T14 Protection 4P Bonus"] = {
123147,
},
["Creazione Birra del Terrore"] = {
123148,
},
["Item - Monk T14 Windwalker 2P Bonus"] = {
123149,
},
["Item - Monk T14 Windwalker 4P Bonus"] = {
123150,
},
["Versamento Birra del Terrore"] = {
123151,
},
["Item - Monk T14 Mistweaver 2P Bonus"] = {
123152,
},
["Item - Monk T14 Mistweaver 4P Bonus"] = {
123153,
},
["Fists of Fury Visual Target"] = {
123154,
},
["Vita Spericolata"] = {
123155,
123211,
123688,
127703,
127704,
128202,
266921,
},
["Item - Monk T14 Brewmaster 2P Bonus"] = {
123157,
},
["Item - Monk T14 Brewmaster 4P Bonus"] = {
123159,
},
["Gru Cavalcabile Cremisi"] = {
123160,
},
["Cosmetic - Sit Chair Med (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
123161,
},
["Kill Credit - Widow Greenpaw"] = {
123163,
},
["Pizzico di Polvere di Spiriti"] = {
123164,
},
["Evocazione: Lya"] = {
123172,
123186,
},
["Passo del Vento"] = {
123173,
123175,
123180,
123459,
123460,
123462,
166812,
166841,
166842,
175362,
175367,
175368,
377860,
},
["Kill Credit - Pandriarch Windfur"] = {
123174,
},
["Kill Credit - Pandriarch Bramblestaff"] = {
123176,
},
["Kill Credit - Pandriarch Goldendraft"] = {
123178,
},
["Yak di Kafa"] = {
123182,
},
["Protezione Attacco Ardito"] = {
123183,
},
["Campo di Dissonanza"] = {
123184,
123255,
123596,
123627,
124856,
124945,
128353,
},
["Attivatore Soffio di Sole"] = {
123185,
},
["Evocazione: Olon"] = {
123187,
},
["Evocazione: Vu"] = {
123188,
},
["Kill Credit 01"] = {
123190,
},
["Kill Credit 02"] = {
123191,
},
["Brewmaster 03 Stage 1 Complete"] = {
123195,
},
["Mastro Birraio Bo Scortato"] = {
123196,
123201,
},
["Lancio Barile Esplosivo"] = {
123199,
},
["Preserved in Amber: Summon Bunny"] = {
123200,
},
["Transform: Kil'ruk the Wind-Reaver"] = {
123202,
},
["Evocazione: Saurok Dominati"] = {
123203,
},
["Dominio degli Shao-Tien"] = {
123205,
125156,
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
["Crostaceo delle Rive"] = {
123212,
},
["Corvo Gilneano"] = {
123214,
},
["Barile dei Mantid Attivo"] = {
123215,
},
["Grazie Mille"] = {
123216,
123219,
123223,
},
["Barile dei Mantid Disattivo"] = {
123218,
},
["Iyyokuk's Mind Control Beam"] = {
123220,
},
["Evocazione: Quilen di Giada"] = {
123224,
},
["Forca della Rovina"] = {
123226,
},
["Raggio di Stasi dei Mantid"] = {
123228,
},
["Sha Can Awe: Anduin Guardian Controller"] = {
123230,
},
["Grummle Booth A"] = {
123236,
},
["Grummle Booth B"] = {
123240,
},
["Cho's Teapot MASTER"] = {
123246,
},
["Evocazione: Boss Saurok Dominati"] = {
123247,
},
["Litigio"] = {
123251,
123253,
193667,
202034,
217888,
288893,
288908,
},
["Annullamento Ombre del Terrore"] = {
123252,
},
["Evocazione: Papà Rikkitun"] = {
123256,
},
["Visuale Lama Forcuta"] = {
123261,
},
["Evocazione: Lama Forcuta"] = {
123264,
},
["Snow Mound State Visual"] = {
123269,
},
["Incanto di Rikkitun"] = {
123270,
},
["Mogu Ritual Beam"] = {
123271,
},
["Golden Mogu Statue Opened Aura"] = {
123276,
},
["Frantumazione Statua"] = {
123277,
123283,
123284,
123285,
},
["Golden Mogu Statue Closed Aura"] = {
123281,
},
["Summon Chao for Ring Transition"] = {
123282,
},
["Summon Chao for Fight"] = {
123286,
},
["Golden Mogu Statue Destroyed Aura"] = {
123291,
},
["Cancel Chao Fight Aura"] = {
123294,
},
["Evocazione: Attaccante Saurok"] = {
123295,
},
["Evocazione: Attaccante in Mischia Mogu"] = {
123296,
},
["Evocazione: Attaccante Magico Mogu"] = {
123297,
},
["Forcecast Summon Saurok Attacker"] = {
123298,
},
["Forcecast Summon Mogu Melee Attacker"] = {
123299,
},
["Forcecast Summon Mogu Caster Attacker"] = {
123300,
},
["Incenerimento Stendardo"] = {
123301,
179974,
378156,
},
["Libera Mascotte"] = {
123302,
},
["Rifinimento"] = {
123303,
123304,
},
["Albero Rifinito"] = {
123305,
},
["Albero Finito"] = {
123307,
},
["Vedi Albero senza Forma"] = {
123308,
},
["Vedi Albero Ben Formato"] = {
123310,
},
["Stay A While Scene"] = {
123312,
},
["Player Farm - Criteria Debug - All Parched Green Cabbage"] = {
123313,
},
["Force Player to Summon Scene"] = {
123314,
},
["Evocazione: Cacciatrice"] = {
123315,
},
["Player Farm Quest Invisibility 27"] = {
123316,
},
["Cielo Notturno"] = {
123318,
},
["Ping Cho: Avvio"] = {
123319,
},
["Ping Cho: Avvio Albero"] = {
123320,
},
["Ping Cho: Fine Albero"] = {
123321,
},
["Ping Cho: Avvio Quadro"] = {
123322,
},
["Ping Cho: Fine Quadro Anduin"] = {
123323,
},
["Ping Cho: Fine Quadro Sexy"] = {
123324,
},
["Ping Cho: Fine Quadro Astratto"] = {
123325,
},
["Ping Cho: Fine Quadro Eroico"] = {
123326,
},
["Ping Cho: Avvio Uccello"] = {
123327,
},
["Ping Cho: Fine Uccello"] = {
123328,
},
["Ping Cho: Non Usato"] = {
123329,
},
["Evocazione: Cho Personale"] = {
123331,
132354,
},
["Fattoria del Personaggio - Evocazione: Carota Croccosuccosa Inaridita"] = {
123335,
},
["Fattoria del Personaggio - Evocazione: Carota Croccosuccosa Infestata"] = {
123336,
},
["Ambush Quest Credit"] = {
123337,
},
["Fattoria del Personaggio - Evocazione: Carota Croccosuccosa Dimenante"] = {
123338,
},
["Fattoria del Personaggio - Evocazione: Carota Croccosuccosa Invitante"] = {
123339,
},
["Fattoria del Personaggio - Evocazione: Carota Croccosuccosa Ricoperta"] = {
123340,
},
["Fattoria del Personaggio - Evocazione: Carota Croccosuccosa Selvaggia"] = {
123341,
},
["Summon Lao-Chin for Ring Transition"] = {
123342,
},
["Quadro"] = {
123343,
123346,
123925,
123926,
123927,
},
["Visuale Ridotta: Carota"] = {
123345,
},
["Fattoria del Personaggio - Evocazione: Carota Croccosuccosa Pigra"] = {
123347,
},
["Quadro Dipinto 01"] = {
123348,
},
["Fattoria del Personaggio - Evocazione: Carota Croccosuccosa Aggrovigliata"] = {
123349,
},
["Fattoria del Personaggio - Evocazione: Carota Croccosuccosa in Crescita"] = {
123350,
},
["Summon Lao-Chin for Fight"] = {
123351,
},
["Quadro Dipinto 02"] = {
123352,
},
["Raccolta Carota Croccosuccosa"] = {
123353,
},
["Fattoria del Personaggio - Evocazione: Carota Croccosuccosa Matura"] = {
123354,
},
["Raccolta Cavolo Verde Paffuto"] = {
123355,
},
["Raccolta Carota Croccosuccosa Paffuta"] = {
123356,
},
["Fattoria del Personaggio - Evocazione: Carota Croccosuccosa Paffuta"] = {
123357,
},
["Fattoria del Personaggio - Evocazione: Cavolo Verde Rigoglioso"] = {
123358,
},
["Annulla Aura"] = {
123359,
228755,
228757,
229006,
229730,
},
["Fattoria del Personaggio - Evocazione: Carota Croccosuccosa Rigogliosa"] = {
123360,
},
["Semina della Carota Croccosuccosa"] = {
123361,
},
["Lancio Semi di Carota Croccosuccosa"] = {
123362,
},
["Activate General Lien Aura"] = {
123363,
},
["Rimozione Aura del Generale"] = {
123365,
},
["Visuale Ridotta: Scalogno"] = {
123370,
},
["Quadro Finito"] = {
123371,
123922,
123923,
123924,
},
["Fattoria del Personaggio - Evocazione: Scalogno Invitante"] = {
123372,
},
["Vedi Dipinto- Anduin"] = {
123373,
},
["Vedi l'Arte di Cho"] = {
123374,
},
["Raccolta Scalogno"] = {
123375,
},
["Fattoria del Personaggio - Evocazione: Scalogno Rigoglioso"] = {
123376,
},
["Fattoria del Personaggio - Evocazione: Scalogno in Crescita"] = {
123377,
},
["Fattoria del Personaggio - Evocazione: Scalogno Infestato"] = {
123378,
},
["Fattoria del Personaggio - Evocazione: Scalogno Inaridito"] = {
123379,
},
["Raccolta Scalogno Paffuto"] = {
123380,
},
["Fattoria del Personaggio - Evocazione: Scalogno Paffuto"] = {
123381,
},
["Fattoria del Personaggio - Evocazione: Scalogno Maturo"] = {
123382,
},
["Fattoria del Personaggio - Evocazione: Scalogno Pigro"] = {
123383,
},
["Fattoria del Personaggio - Evocazione: Scalogno Ricoperto"] = {
123384,
},
["Fattoria del Personaggio - Evocazione: Scalogno Aggrovigliato"] = {
123385,
},
["Fattoria del Personaggio - Evocazione: Scalogno Dimenante"] = {
123386,
},
["Fattoria del Personaggio - Evocazione: Scalogno Selvaggio"] = {
123387,
},
["Semina dello Scalogno"] = {
123388,
},
["Lancio Semi di Scalogno"] = {
123389,
},
["Quest - Townlong Steppes - Bravo Summon Lao-Chin"] = {
123396,
},
["Quest - Townlong Steppes - Bravo Summon Chao the Voice"] = {
123397,
},
["Quest - Townlong Steppes - Bravo Summon Protector Yi"] = {
123398,
},
["Bocciolo di Fuoco Rotante"] = {
123407,
202077,
},
["Armatura Distrutta"] = {
123417,
},
["Launch Capper Quest"] = {
123418,
128958,
},
["Distruzione Armatura"] = {
123419,
},
["Assalti Vitali"] = {
123421,
},
["Sanguinamento Arterioso"] = {
123422,
175611,
219182,
440995,
},
["Utilizzo Veicolo (Gamba Anteriore Destra)"] = {
123430,
},
["Utilizzo Veicolo (Gamba Anteriore Sinistra)"] = {
123431,
},
["Utilizzo Veicolo (Gamba Posteriore Sinistra)"] = {
123432,
},
["Utilizzo Veicolo (Gamba Posteriore Destra)"] = {
123433,
},
["Pressione alla Gola"] = {
123434,
},
["Fendente Velato"] = {
123437,
},
["Vai Via!"] = {
123441,
123461,
123467,
125348,
},
["Visuale Ridotta: Zucca dei Mogu"] = {
123442,
},
["Visuale Rianimazione"] = {
123443,
},
["Fattoria del Personaggio - Evocazione: Zucca dei Mogu Invitante"] = {
123444,
},
["Raccolta Zucca dei Mogu"] = {
123445,
},
["Fattoria del Personaggio - Evocazione: Zucca dei Mogu Rigogliosa"] = {
123446,
},
["Visuale Rianimazione Canale 1"] = {
123447,
},
["Fattoria del Personaggio - Evocazione: Zucca dei Mogu in Crescita"] = {
123448,
},
["Fattoria del Personaggio - Evocazione: Zucca dei Mogu Infestata"] = {
123449,
},
["Fattoria del Personaggio - Evocazione: Zucca dei Mogu Inaridita"] = {
123450,
},
["Raccolta Zucca dei Mogu Paffuta"] = {
123451,
},
["Fattoria del Personaggio - Evocazione: Zucca dei Mogu Paffuta"] = {
123452,
},
["Fattoria del Personaggio - Evocazione: Zucca dei Mogu Matura"] = {
123453,
},
["Fattoria del Personaggio - Evocazione: Zucca dei Mogu Pigra"] = {
123454,
},
["Fattoria del Personaggio - Evocazione: Zucca dei Mogu Ricoperta"] = {
123455,
},
["Prova"] = {
123456,
142210,
185404,
199479,
199480,
199482,
235657,
236758,
263427,
277254,
284099,
295015,
295219,
297248,
297250,
297251,
303089,
303094,
303927,
306308,
308568,
316514,
344828,
395073,
395384,
400000,
413223,
425698,
429238,
430146,
434267,
436653,
436685,
437545,
438951,
452025,
453352,
453789,
453795,
453805,
453806,
456471,
456678,
462293,
1232551,
1257743,
1272354,
1274960,
},
["Fattoria del Personaggio - Evocazione: Zucca dei Mogu Dimenante"] = {
123457,
},
["Fattoria del Personaggio - Evocazione: Zucca dei Mogu Selvaggia"] = {
123458,
},
["Evocazione: Cho"] = {
123464,
123630,
123932,
460936,
465799,
466137,
469064,
473781,
474134,
1215620,
},
["Distruzione Ambra"] = {
123469,
123786,
124106,
},
["Rafforzamento"] = {
123470,
123471,
132254,
},
["Assalto Opprimente"] = {
123474,
252331,
},
["Fattoria del Personaggio - Evocazione: Zucca dei Mogu Aggrovigliata"] = {
123478,
},
["Evocazione: Korven il Primigenio"] = {
123479,
123677,
},
["Mietitura Spirituale"] = {
123480,
123559,
},
["Evocazione: Lame Mantid"] = {
123482,
},
["Mantid Blades Visual"] = {
123484,
},
["Semina della Zucca dei Mogu"] = {
123485,
},
["Lancio Semi di Zucca dei Mogu"] = {
123486,
},
["Colpo alla Mascella"] = {
123490,
},
["Armatura del Ciclone"] = {
123491,
},
["Cura della Gamba"] = {
123495,
123796,
},
["Scudo Fulminante"] = {
123496,
},
["Venti di Forza Impetuosa"] = {
123497,
368463,
389600,
389617,
389633,
389962,
389967,
390176,
390182,
390187,
390202,
394066,
395187,
1306116,
},
["Ambra Vivente"] = {
123498,
123501,
291556,
},
["Getto di Vento"] = {
123499,
153719,
204147,
204475,
204477,
214812,
223114,
226872,
373201,
385098,
385106,
},
["Devozione Imperitura"] = {
123502,
1291727,
},
["Residuo d'Ambra"] = {
123503,
123674,
},
["Emissione Sonica"] = {
123504,
123506,
123591,
123592,
123593,
123594,
124729,
},
["Gu Cloudstrike Teleport Cosmetic"] = {
123507,
},
["Evocazione: Pandaren Dominato"] = {
123511,
125149,
},
["Visuale Ridotta: Porro Rosso"] = {
123512,
},
["Fattoria del Personaggio - Evocazione: Porro Rosso Invitante"] = {
123513,
},
["Trigger Controlled Pandaren Freedom"] = {
123515,
},
["Raccolta Albero del Bocciolo Invernale"] = {
123516,
},
["Fattoria del Personaggio - Evocazione: Porro Rosso Rigoglioso"] = {
123517,
},
["Fattoria del Personaggio - Evocazione: Porro Rosso in Crescita"] = {
123518,
},
["Controlled Pandaren Freedom Credit"] = {
123519,
},
["Fattoria del Personaggio - Evocazione: Porro Rosso Infestato"] = {
123520,
},
["Fattoria del Personaggio - Evocazione: Porro Rosso Inaridito"] = {
123521,
},
["Raccolta Porro Rosso Paffuto"] = {
123522,
},
["Fattoria del Personaggio - Evocazione: Porro Rosso Paffuto"] = {
123523,
},
["Raccolta Porro Rosso"] = {
123524,
},
["Fattoria del Personaggio - Evocazione: Porro Rosso Maturo"] = {
123525,
},
["Fattoria del Personaggio - Evocazione: Porro Rosso Pigro"] = {
123526,
},
["Fattoria del Personaggio - Evocazione: Porro Rosso Ricoperto"] = {
123527,
},
["Fattoria del Personaggio - Evocazione: Porro Rosso Aggrovigliato"] = {
123528,
},
["Fattoria del Personaggio - Evocazione: Porro Rosso Dimenante"] = {
123529,
},
["Sintonizzazione a Kypari Vos"] = {
123531,
},
["Fattoria del Personaggio - Evocazione: Porro Rosso Selvaggio"] = {
123532,
},
["Semina del Porro Rosso"] = {
123535,
},
["Lancio Semi di Porro Rosso"] = {
123537,
},
["Nutrimento della Bestia"] = {
123539,
128185,
},
["Visuale Ridotta: Rapa"] = {
123541,
},
["QA Test -100% Focus Regen"] = {
123543,
},
["Monolith 02 Master"] = {
123544,
},
["Monolith 02 Kill Credit"] = {
123546,
},
["Visuale Spirale Spirituale"] = {
123547,
},
["Raccolta Rapa"] = {
123548,
},
["Raccolta Rapa Paffuta"] = {
123549,
},
["Fattoria del Personaggio - Evocazione: Rapa Invitante"] = {
123550,
},
["Fattoria del Personaggio - Evocazione: Rapa Rigogliosa"] = {
123551,
},
["Fattoria del Personaggio - Evocazione: Rapa in Crescita"] = {
123552,
},
["Fattoria del Personaggio - Evocazione: Rapa Infestata"] = {
123553,
},
["Fattoria del Personaggio - Evocazione: Rapa Inaridita"] = {
123554,
},
["Fattoria del Personaggio - Evocazione: Rapa Paffuta"] = {
123555,
},
["Fattoria del Personaggio - Evocazione: Rapa Matura"] = {
123556,
},
["Fattoria del Personaggio - Evocazione: Rapa Pigra"] = {
123557,
},
["Fattoria del Personaggio - Evocazione: Rapa Ricoperta"] = {
123558,
},
["Fattoria del Personaggio - Evocazione: Rapa Aggrovigliata"] = {
123560,
},
["Fattoria del Personaggio - Evocazione: Rapa Dimenante"] = {
123561,
},
["Fattoria del Personaggio - Evocazione: Rapa Selvaggia"] = {
123562,
},
["Floating Vortex Effect"] = {
123563,
},
["Mutazione d'Ambra"] = {
123564,
128035,
128043,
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
["Visuale Ridotta: Rapa Bianca"] = {
123569,
},
["Raccolta Rapa Bianca"] = {
123570,
},
["Raccolta Rapa Bianca Paffuta"] = {
123571,
},
["Fattoria del Personaggio - Evocazione: Rapa Bianca Invitante"] = {
123572,
},
["Fattoria del Personaggio - Evocazione: Rapa Bianca Rigoglioso"] = {
123573,
},
["Fattoria del Personaggio - Evocazione: Rapa Bianca in Crescita"] = {
123574,
},
["+4 Competenza in Scuoiatura"] = {
124181,
},
["Fattoria del Personaggio - Evocazione: Rapa Bianca Infestata"] = {
123575,
},
["Fattoria del Personaggio - Evocazione: Rapa Bianca Inaridita"] = {
123576,
},
["Fattoria del Personaggio - Evocazione: Rapa Bianca Paffuta"] = {
123577,
},
["Fattoria del Personaggio - Evocazione: Rapa Bianca Matura"] = {
123578,
},
["Fattoria del Personaggio - Evocazione: Rapa Bianca Pigra"] = {
123579,
},
["Fattoria del Personaggio - Evocazione: Rapa Bianca Ricoperta"] = {
123580,
},
["Fattoria del Personaggio - Evocazione: Rapa Bianca Aggrovigliata"] = {
123581,
},
["Fattoria del Personaggio - Evocazione: Rapa Bianca Dimenante"] = {
123582,
},
["Fattoria del Personaggio - Evocazione: Rapa Bianca Selvaggia"] = {
123583,
},
["Summon Blue Puzzle Rune"] = {
123587,
},
["Monolith 01 Master"] = {
123589,
},
["Monolith 03 Master"] = {
123590,
},
["Summon Red Puzzle Rune"] = {
123595,
},
["Tempesta Scatenata"] = {
123597,
123598,
123599,
123600,
123616,
123639,
123640,
123643,
123644,
123645,
123805,
123814,
123815,
123820,
124023,
124024,
124025,
124033,
124305,
124324,
124783,
124785,
130908,
190782,
190783,
471382,
471394,
1218088,
1252373,
1252413,
1262713,
1262761,
1262830,
},
["Evocazione: Aquilone di Fung (Rosso)"] = {
123601,
},
["Salto dei Saurok"] = {
123603,
},
["Monolith 02 Stun"] = {
123606,
},
["Ritorno a Mezzocolle"] = {
123608,
147511,
},
["Riformazione"] = {
123609,
143469,
221230,
260384,
361282,
361442,
448718,
462126,
},
["Evocazione: Aquilone di Fung (Blu)"] = {
123611,
},
["Cancel Blue Rune Stack"] = {
123612,
},
["Blocco Runico"] = {
123613,
349813,
435211,
435255,
},
["Evocazione: Aquilone di Fung (Giallo)"] = {
123614,
},
["Cosmetic - Earth Channel Unburrying (Omni w/World effects)"] = {
123615,
287100,
},
["Evocazione: Aquilone di Fung (Verde)"] = {
123617,
},
["Ultimi Momenti"] = {
123619,
},
["Riflesso Rannuvolato"] = {
123620,
},
["Scatto Zelante"] = {
123622,
123626,
123638,
},
["Ping Cho - Monolith 02"] = {
123623,
},
["Impatto Rannuvolato"] = {
123625,
},
["Purifying Brew Cosmetic"] = {
123631,
},
["Super Purifying Brew Cosmetic"] = {
123634,
},
["Super Blackout Kick"] = {
123635,
},
["Shuffle Cosmetic"] = {
123636,
},
["Super Guard Cosmetic"] = {
123637,
},
["Sparizione Korven"] = {
123641,
},
["Elusive Brew Cosmetic"] = {
123642,
},
["Dampen Harm Cosmetic"] = {
123653,
},
["Colpo Traumatico"] = {
123655,
},
["Dizzying Haze Cosmetic"] = {
123656,
},
["(Cosmetico) Soffio di Fuoco"] = {
123657,
},
["Ox Statue Shield Cosmetic"] = {
123658,
},
["Keg Smash Cosmetic"] = {
123662,
},
["Summon Thunder Cleft Conversation Bunny 1"] = {
123666,
},
["Summon Thunder Cleft Conversation Bunny 2"] = {
123672,
},
["Individua Invisibilità 29"] = {
123678,
},
["Creazione Antico Manufatto dei Mogu"] = {
123681,
},
["Open Anim, Freeze on Final Frame"] = {
123683,
},
["Demon Creator Update Auras and Phases"] = {
123684,
},
["Bastone della Famiglia"] = {
123691,
},
["Risucchio della Piaga"] = {
123693,
123694,
},
["Carro da Guerra del Fuoco"] = {
123700,
},
["Ripulitura Pece Corrosiva"] = {
123701,
},
["Impulso Sonico"] = {
123703,
123704,
124673,
143226,
143227,
143228,
143229,
143230,
143231,
143232,
143233,
143234,
143236,
143237,
143238,
143240,
220150,
220152,
220154,
220155,
220157,
293986,
300628,
},
["Nebbia Spaventosa"] = {
123705,
123712,
123797,
},
["Occhi dell'Imperatrice"] = {
123707,
},
["Desaturazione"] = {
123708,
124663,
125650,
129290,
129291,
129292,
164429,
326120,
},
["Soffio di Mazu"] = {
123709,
123710,
},
["Servitore dell'Imperatrice"] = {
123713,
123723,
},
["Luce del Giorno"] = {
123716,
123717,
123816,
131988,
137401,
137403,
137432,
137493,
137494,
138801,
138803,
138804,
138822,
138823,
},
["Summon Sonic Rings - Three Spokes"] = {
123719,
},
["Evocazione: Daggle Bomba Vagante"] = {
123724,
},
["Script Cast Family Tree Spell"] = {
123732,
},
["Summon Whispercloud's Balloon -> Vehicle"] = {
123734,
},
["Stridio del Terrore"] = {
123735,
248831,
466063,
},
["Onde dello Stridio del Terrore"] = {
123743,
},
["Suona il Gong del Tempio della Tigre"] = {
123744,
},
["Vedi Orco"] = {
123749,
},
["Vedi Non Morto"] = {
123751,
},
["Vedi Tauren"] = {
123752,
},
["Vedi Troll"] = {
123753,
},
["Vedi Elfo del Sangue"] = {
123754,
},
["Vedi Goblin"] = {
123755,
},
["Vedi Pandaren"] = {
123756,
},
["Summon Whispercloud's Balloon -> Vehicle (Short Ride Down)"] = {
123758,
},
["Script See Invis - Race Specific"] = {
123759,
},
["+1 Tè al Mana"] = {
123760,
},
["Summon Whispercloud's Balloon -> Vehicle (Short Ride Up)"] = {
123769,
},
["Semina del Seme Dorato"] = {
123771,
},
["Semina del Seme dell'Armonia"] = {
123772,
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
["Semina della Soia"] = {
123776,
},
["Semina del Seme Inquietante"] = {
123777,
},
["Rapa Malefica"] = {
123778,
},
["Glifo - Scia Fiammeggiante"] = {
123779,
123781,
},
["Scia Fiammeggiante"] = {
123780,
197521,
231911,
231912,
376754,
376756,
388728,
388759,
},
["Piantumazione Albero del Bocciolo Autunnale"] = {
123782,
},
["Barili sulla Barca"] = {
123783,
},
["Grillo Rosso"] = {
123784,
},
["Spezza Ambra - Evocazione: Amber"] = {
123785,
124105,
},
["Urlo del Terrore"] = {
123788,
123792,
282690,
},
["Entrata nell'Arena"] = {
123789,
326132,
},
["Canzone dell'Imperatrice"] = {
123790,
123791,
123793,
127551,
130133,
132236,
218263,
314304,
314305,
314306,
},
["Trigger Lightning Trap"] = {
123800,
},
["Freccia della Primavera"] = {
123806,
125019,
},
["Feromoni dello Zelo"] = {
123811,
123812,
123833,
124018,
},
["Energia Sha"] = {
123819,
125296,
125464,
145809,
145810,
},
["Statue Frozen Kneel"] = {
123821,
},
["Statue Frozen Ready2H"] = {
123822,
},
["Statue Frozen Ready2HL"] = {
123823,
},
["Statue Frozen ReadyBow"] = {
123824,
},
["Statue Frozen Sheath"] = {
123825,
},
["Statue Frozen Special 2H, Ver 1"] = {
123826,
},
["Statue Frozen Special 2H, Ver 2"] = {
123827,
},
["FX Test - Missile - Target"] = {
123828,
},
["Damaged Threat Copy"] = {
123834,
123835,
},
["Vizier Death Line State"] = {
123837,
},
["Infusore di Prole"] = {
123838,
},
["Cuore della Paura"] = {
123840,
123845,
123846,
125638,
125639,
130680,
},
["Vizier Death Line 1"] = {
123841,
},
["Distorsione della Prole"] = {
123842,
},
["Vizier Death Line 2"] = {
123843,
},
["Vizier Death Line 3"] = {
123844,
},
["Carica Squartante"] = {
123849,
123985,
123988,
344922,
344950,
344951,
446533,
446535,
446537,
1302645,
1302649,
1302658,
},
["Evocazione: Mangiacarne Scagliafine"] = {
123850,
},
["Carica Schiacciante"] = {
123851,
159015,
159025,
159027,
160244,
160245,
160246,
163236,
175920,
175924,
262493,
262500,
262506,
265566,
299212,
302221,
302223,
302232,
302236,
368032,
368034,
368048,
368060,
436271,
447128,
447130,
447148,
447172,
447177,
465006,
465011,
},
["Squartato"] = {
123852,
124015,
136445,
136761,
255004,
255113,
},
["Visuale Silenziosa Immolazione"] = {
123853,
},
["Cosmetic - On Fire - Silent"] = {
123855,
},
["Cosmetic - Flame Patch - Small"] = {
123859,
},
["Smoke From Fire Fast - Small"] = {
123860,
},
["Ricerca di Bivalve"] = {
123864,
},
["Salto della Prole"] = {
123872,
},
["Incenerimento Bozzoli"] = {
123873,
123878,
123879,
123881,
},
["Farm Magic Dust Poof"] = {
123880,
},
["Scorpione d'Ambra"] = {
123886,
},
["Goat Twitch Trigger"] = {
123887,
},
["Aura Controllo Nebbia Rinvigorente di Bo"] = {
123888,
},
["Raffica Furente"] = {
124182,
124183,
124186,
124187,
124192,
368406,
368408,
},
["Ping Aura Controllo Nebbia Rinvigorente di Bo"] = {
123889,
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
["Semina del Bocciolo Primaverile"] = {
123893,
},
["Piantumazione Arboscello del Bocciolo Invernale"] = {
123894,
},
["Semina del Seme di Kyparite"] = {
123895,
},
["Summon Shomi (Balloon Ride)"] = {
123896,
},
["Summon Shomi (Force Cast)"] = {
123897,
},
["Trigger Shomi Ruins Response"] = {
123899,
},
["Invocazione: Xuen, la Tigre Bianca"] = {
123904,
331643,
358518,
},
["Sprite Sit"] = {
123906,
},
["Statue Frozen SitGround"] = {
123907,
},
["Serpe delle Facce"] = {
123909,
},
["Aggiornamento Impresa"] = {
123910,
123912,
},
["Trappola della Serpe Mangiafaccia"] = {
123913,
},
["Rabbia del Treant"] = {
123914,
},
["Distensione"] = {
123915,
},
["Trappola dei Fumi Indolenti"] = {
123917,
},
["See Painting - Sexy"] = {
123919,
},
["See Painting - Abstract"] = {
123920,
},
["See Painting - Hero"] = {
123921,
},
["Trottola di Pietra"] = {
123928,
123929,
},
["Irritabilità"] = {
123933,
},
["Barrel Explosion Periodic Trigger"] = {
123935,
},
["Ritorno Banana"] = {
123942,
},
["Blasting Barrel (Kick Me Visual)"] = {
123943,
},
["Birds Finished"] = {
123946,
},
["Desaturate 100%"] = {
123948,
},
["Throw Bird Seed"] = {
123949,
},
["Restringimento Globo d'Acqua"] = {
123950,
},
["Spawn Water Globe"] = {
123953,
},
["Autopaura Perpetua"] = {
123954,
},
["Cinta Ardente"] = {
123959,
123960,
},
["Cosmetic - Kneel and Use"] = {
123964,
230497,
281448,
},
["Scia di Fiamme"] = {
123968,
123969,
123970,
123971,
123972,
123973,
123975,
123976,
123977,
170114,
170118,
170772,
189799,
227778,
393833,
393838,
},
["Scala 95-120%"] = {
123978,
191450,
},
["Perdizione"] = {
123981,
199158,
1248726,
1328164,
1328184,
1328197,
1328199,
1328202,
1328204,
1328250,
},
["Hozen Faction Set"] = {
123984,
124141,
},
["Scarica del Chi"] = {
123986,
125817,
130654,
148135,
148729,
207533,
260535,
261682,
353938,
460485,
460490,
461404,
},
["AI Cast Hozen Faction"] = {
123989,
},
["Garalon Cosmetic Intro"] = {
123991,
},
["Serpe delle Nubi Azzurra"] = {
123992,
},
["Serpe delle Nubi Dorata"] = {
123993,
},
["Fulmine della Tigre Crepitante"] = {
123996,
125930,
125932,
},
["Fendenti Selvaggi"] = {
123997,
123998,
369563,
395753,
},
["Crackling Tiger Lightning Driver"] = {
123999,
},
["Piccolo Pesciolino"] = {
124000,
},
["Sterminatore di Hozen"] = {
124001,
124013,
},
["Cammino Sicuro"] = {
124005,
},
["Test - Holy Avenger Cosmetic"] = {
124006,
},
["Balzo della Tigre"] = {
124007,
163162,
},
["Ping Mogu Statue Mount Bunny"] = {
124008,
},
["Mogu Statue Falling Dust Explosion"] = {
124016,
136700,
},
["Rabbia Sanguinaria"] = {
124019,
134959,
134963,
134974,
135548,
142879,
142890,
151548,
172623,
175743,
253254,
257797,
259275,
259284,
371727,
},
["Mogu Statue Falling Start"] = {
124020,
136699,
},
["Mogu Statue Dummy Ping"] = {
124021,
},
["Storm Unleashed Ride Me"] = {
124026,
124027,
124258,
},
["Dardo Fiammeggiante"] = {
124028,
124030,
124139,
124140,
124793,
150997,
150999,
151000,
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
["Rafting Visual, Fishing Barrel"] = {
124035,
},
["Zattera da Pesca dei Lancialenza"] = {
124036,
},
["Quest - Kun-Lai - Move Player Back to Start Point (halfway)"] = {
124037,
},
["Agitazione Pozze"] = {
124039,
},
["Create Fire Trap Area Trigger"] = {
124042,
},
["Create Lightning Trap Area Trigger"] = {
124043,
},
["Create Cloud Trap Area Trigger"] = {
124045,
},
["Create Arrow Trap Area Trigger"] = {
124046,
},
["Tè al Ginseng"] = {
124052,
},
["Liquore della Strega di Giada"] = {
124053,
},
["Colazione del Birraio Folle"] = {
124054,
},
["Pheromone Cant Be Hit Aura"] = {
124056,
},
["Quest - Start Post-Barrel Yaungol Boss Scene"] = {
124057,
},
["Quest - Start Scene Event on Objective Completion"] = {
124059,
},
["Quest - End Post-Barrel Boss Cutscene"] = {
124063,
},
["Cosmetic - Reading Pandaren Book"] = {
124064,
},
["Catapult Channel"] = {
124067,
},
["Difensore Animoso"] = {
124071,
395182,
},
["Update Zone Auras and Phase Shift on Tap List"] = {
124074,
},
["DEBUG - Evaluate Condition"] = {
124076,
125338,
},
["Cosmetic - Camera State Visual"] = {
124078,
},
["Dawn's Blossom Conversation Starter 1"] = {
124079,
},
["Impulso Zen"] = {
124081,
198487,
388609,
388668,
405426,
405430,
405441,
446326,
446334,
},
["Dawn's Blossom Conversation Starter 2"] = {
124082,
},
["Catapult Precast"] = {
124083,
},
["Evocazione: Zefiro"] = {
124085,
189018,
189476,
190248,
},
["Evocazione: Cucciolo Curioso 1"] = {
124088,
},
["Potenziamento d'Armatura Sha"] = {
124091,
124628,
},
["Resina Appiccicosa"] = {
124092,
124095,
124097,
124310,
124695,
124706,
124748,
127875,
129150,
130136,
},
["Cosmetic - Pandaren Drink PA Gourd"] = {
124093,
},
["Cuccioli Curiosi"] = {
124094,
},
["Quest - Summon Ban's Balloon"] = {
124096,
},
["Test Project"] = {
124102,
},
["Zandalari Behemoth Kill Credit"] = {
124103,
},
["Ping Nazgrim"] = {
124109,
131591,
132358,
132405,
132619,
},
["Ping Nazgrim 02"] = {
124110,
},
["Quest - Kun-Lai Summit - Cancel Baloon Ride"] = {
124111,
},
["See Quest Invisibility 16"] = {
124113,
},
["Lorewalker Cho Tracking Quest Flagged"] = {
124114,
},
["Protezioni Indurite"] = {
124116,
124125,
},
["Sha Can Awe: Despawn Anduin Guardian"] = {
124117,
},
["Protezioni Infestate dallo Sha"] = {
124118,
124124,
},
["Protezioni Brutali"] = {
124119,
124126,
},
["Show Blacksmith Weapon"] = {
124120,
},
["Esaurimento Globo"] = {
124121,
},
["Quest - Kun-Lai Summit - Despawn Balloon"] = {
124122,
},
["Quest - Teleport Player to Vehicle Dest"] = {
124123,
},
["Evocazione: Cucciolo Curioso 2"] = {
124130,
},
["Evocazione: Cucciolo Curioso 3"] = {
124131,
},
["Evocazione: Cucciolo Curioso 4"] = {
124132,
},
["Evocazione: Cucciolo Curioso 5"] = {
124133,
},
["Stato Zaino"] = {
124143,
},
["Test Summon Current Area"] = {
124144,
},
["Emote Shout (No Sheathe)"] = {
124145,
},
["Cosmetic - Snowshoe on Foot"] = {
124148,
},
["Ricetta di Cucina"] = {
124149,
},
["Leproratto Ferino"] = {
124152,
130800,
},
["Urto Facciale"] = {
124156,
},
["Evocazione: Tenwu"] = {
124157,
},
["Manto del Ladro"] = {
124165,
},
["Manto dell'Assassino"] = {
124166,
},
["Manto di Wu Kao"] = {
124167,
127330,
},
["Exhausted Villagers Action Trigger"] = {
124168,
},
["Scelta: Tenwu"] = {
124169,
},
["Scelta: Taoshi"] = {
124170,
},
["Scelta: Nurong"] = {
124171,
},
["Volontà dell'Imperatrice"] = {
124172,
124173,
},
["Incenerimento Tenda degli Shao-Tien"] = {
124174,
},
["Spearthrower Cosmetic"] = {
124177,
},
["Apertura Gabbia degli Shao-Tien"] = {
124178,
},
["Trigger Shomi Ruins Response 01"] = {
124179,
},
["Summon Golden Lotus Captive, 2HL"] = {
124189,
},
["Evocazione: Rifornimenti"] = {
124191,
279143,
},
["Summon Golden Lotus Captive, Sword/Shield"] = {
124193,
},
["Summon Golden Lotus Captive, Healer"] = {
124194,
},
["Summon Golden Lotus Captive, Archer"] = {
124195,
},
["Bomba Velenosa"] = {
124201,
124205,
303382,
303384,
},
["Despawn Spawned Captive"] = {
124203,
},
["Cappello del Monaco Primate"] = {
124204,
},
["Ritorno a Klaxxi'vess"] = {
124206,
128697,
128698,
},
["Cosmetic - Rope (Base -> LeftHand, Demon Creator)"] = {
124209,
},
["Dolce di Riso Battuto"] = {
124223,
},
["Cagliata di Formaggio di Yak"] = {
124224,
},
["Pesce Tostato Essiccato"] = {
124225,
},
["Pesche Essiccate"] = {
124226,
},
["Funghi Chiodini Essiccati"] = {
124227,
},
["Pupa di Baco da Seta Bollita"] = {
124228,
},
["Panino di Fagioli Rossi"] = {
124229,
},
["Yogurt Forte"] = {
124230,
},
["Pesce al Curry Verde"] = {
124231,
},
["Torta di Pesche"] = {
124232,
},
["Funghi Chiodini Sbollentati"] = {
124233,
},
["Spiedino di Pollo alle Arachidi"] = {
124234,
},
["Strappo"] = {
124236,
267633,
348145,
353375,
353417,
353418,
353419,
353504,
353510,
353519,
358431,
391356,
410285,
410287,
443921,
444045,
451378,
1233984,
1233986,
1257617,
1257724,
1257913,
},
["Salvatore del Kun-Lai"] = {
124251,
},
["Evocazione: Xaril la Mente Velenosa"] = {
124256,
124435,
},
["Invocazione Fiamma"] = {
124260,
124270,
124284,
124286,
},
["Sra'vess Smoke"] = {
124272,
},
["Noncuranza Totale"] = {
124273,
},
["Noncuranza Moderata"] = {
124274,
},
["Noncuranza Parziale"] = {
124275,
},
["Evocazione: Toya"] = {
124276,
},
["Sra'vess Smoke, Small"] = {
124279,
},
["Contenimento"] = {
124281,
155185,
155265,
155266,
155267,
224182,
304179,
1231675,
},
["Consumo Fiala"] = {
124282,
124298,
124299,
315780,
315782,
315783,
315784,
315785,
},
["Assalti Malvagi"] = {
124292,
124296,
},
["Rabbia Rombante"] = {
124297,
128106,
},
["Piazzamento Bomba a Gas"] = {
124301,
},
["Tirapugni di Hui"] = {
124303,
},
["Trappola Velenosa di He"] = {
124308,
},
["Capo Clan Kargesh"] = {
124311,
},
["Referee Spawn Spell"] = {
124313,
},
["He's Poison Trap Credit"] = {
124314,
},
["Fumo della Bomba a Gas"] = {
124316,
},
["Balzo Saltellante"] = {
124319,
124322,
124666,
384529,
384531,
384558,
454527,
},
["Raccolta Occhio"] = {
124323,
},
["Teletrasporto: Palazzo Mogu'shan"] = {
124325,
124328,
473444,
473559,
},
["Creazione Occhio di Guardingo delle Paludi"] = {
124329,
},
["Trappola da Pesca dei Pandaren"] = {
124332,
},
["Piazzamento Esplosivi degli Shandaren"] = {
124340,
124369,
124370,
124371,
124391,
124392,
124393,
124394,
},
["Explode Statue A"] = {
124343,
},
["Evocazione: Vaso d'Ambra"] = {
124344,
124364,
},
["Pezzo di Roccia Volante"] = {
124345,
124346,
124358,
124361,
},
["Fiamme dell'Archibugio del Drago"] = {
124347,
},
["Flusso d'Ambra"] = {
124348,
},
["+4 Competenza in Estrazione"] = {
124349,
},
["+3 Competenza in Estrazione, Scuoiatura ed Erbalismo"] = {
124351,
},
["Mogu'shan Palace - Achievement - Jade Quilen - Success"] = {
124352,
},
["+4 Competenza in Erbalismo"] = {
124353,
},
["Sap Extractor"] = {
124354,
},
["Ectoestrazione"] = {
124357,
124360,
},
["Pezzo d'Ambra Volante"] = {
124362,
},
["Sporco"] = {
124368,
428403,
428531,
464536,
},
["Explode Statue B"] = {
124372,
},
["Explode Statue C"] = {
124373,
},
["Explode Statue D"] = {
124375,
},
["Vento Torcente"] = {
124378,
124380,
},
["Evocazione: Anziano Hou"] = {
124383,
},
["Evocazione: Anziana Chi"] = {
124384,
},
["Anglers Wharf - Saurok Camp - Panda Help AOE"] = {
124385,
},
["Evocazione: Tigre degli Hozen"] = {
124386,
},
["Pestatore"] = {
124387,
175737,
},
["Explode Tank A"] = {
124395,
},
["Explode Tank B"] = {
124396,
},
["Explode Tank C"] = {
124397,
},
["Explode Tank D"] = {
124398,
},
["Frontale del Carro Volante"] = {
124399,
124404,
},
["Corpo del Carro Volante"] = {
124400,
124405,
},
["Posteriore del Carro Volante"] = {
124401,
124406,
},
["Ruota del Carro Volante"] = {
124402,
124407,
},
["Set Glyph"] = {
124403,
},
["Serpe delle Nubi Tonante di Giada"] = {
124408,
},
["Enemies At Our Door - Abandon Clean Up"] = {
124410,
},
["Bengala di Segnalazione Blu"] = {
124411,
},
["Enemies At Our Door - Abandon Clean Up (Summon)"] = {
124413,
},
["Ignore Combat Until Hit by Player or Pet"] = {
124418,
},
["Trigger Shom Whisper"] = {
124419,
},
["Combat Attack Unarmed"] = {
124421,
},
["Quest - Kun-Lai Summit - Summon Farhmands pt. 1"] = {
124422,
},
["Quest - Kun-Lai Summit - Summon Farhmands pt. 2"] = {
124423,
},
["Quest - Kun-Lai Summit - Summon Farhmands pt. 3"] = {
124424,
},
["Quest - Kun-Lai Summit - Summon Farhmands pt. 4"] = {
124426,
},
["Polvere di Fungolo"] = {
124427,
},
["Periodic Grookin Ping"] = {
124437,
},
["Ping Grookin"] = {
124438,
},
["Vilincenerimento"] = {
124472,
128658,
179096,
182582,
182588,
182595,
184630,
184839,
219395,
230333,
233798,
236608,
238985,
},
["Concentrazione Zen"] = {
124487,
124488,
209583,
},
["Inseguimento Instancabile"] = {
124489,
125127,
},
["Urto dell'Occhio dell'Imperatrice"] = {
124493,
},
["Furtività dell'Occhio dell'Imperatrice"] = {
124496,
},
["Ping Target"] = {
124498,
193866,
241831,
327211,
330955,
333014,
344492,
},
["Scia di Feromoni dell'Occhio dell'Imperatrice"] = {
124499,
},
["Ping Paratrooper"] = {
124500,
},
["Dono dello Yak"] = {
124502,
124503,
124506,
124507,
178173,
213458,
213460,
213464,
213816,
214416,
214417,
214418,
214420,
219556,
},
["Hawk SitGround"] = {
124504,
},
["Apply Periodic"] = {
124509,
},
["Fuoco del Braciere"] = {
124510,
124512,
124513,
},
["Spegnimento Fuoco del Braciere"] = {
124511,
},
["Torcia!"] = {
124514,
},
["Raffica di Beccate"] = {
124515,
},
["Beccata Respingente"] = {
124517,
124522,
},
["Evocazione: Fuoco del Braciere"] = {
124518,
},
["Individuazione Feromone"] = {
124519,
124688,
},
["Pheromone Tracking Proc Aura"] = {
124520,
},
["Barile!"] = {
124523,
},
["Gemma Luminosa"] = {
124524,
},
["Evocazione: Barilotto di Calanebbia Rubato"] = {
124525,
},
["Meccanismo di Difesa Segreto"] = {
124527,
},
["Estinzione Fuochi dei Bracieri"] = {
124528,
},
["Nessun Rimpianto"] = {
124529,
},
["Captain Jack Summon Hozen"] = {
124530,
},
["Disattivazione Lame"] = {
124531,
124534,
124540,
},
["Serrata di Lame"] = {
124532,
127716,
},
["Distruzione Hozen"] = {
124533,
},
["Red Bang: Captain Jack"] = {
124535,
},
["Generic Mod Aura Vision Detection - Quest Zone-Specific 01"] = {
124536,
},
["Attivazione Meccanismo"] = {
124537,
},
["Trigger Shield Throw Away"] = {
124545,
},
["Draco del Crepuscolo del Gladiatore Cataclismico"] = {
124550,
},
["Marchio di Skeer"] = {
124555,
},
["Pecora Ubriaca Addormentata"] = {
124557,
},
["Rinforzi per Gambali Primordiali"] = {
124559,
124564,
124567,
},
["Rinforzi per Gambali Draconici"] = {
124561,
124566,
124569,
},
["Rinforzi per Gambali Pesanti"] = {
124563,
124565,
124568,
},
["Defenses Setup"] = {
124570,
},
["Elmo di Cuoio Esotico"] = {
124571,
},
["Spallaccio di Cuoio Esotico"] = {
124572,
},
["Corazza Foderata di Cuoio Esotico"] = {
124573,
},
["Guanti di Cuoio Esotico"] = {
124574,
},
["Gambiere di Cuoio Esotico"] = {
124575,
},
["Bracciali di Cuoio Esotico"] = {
124576,
},
["Stivali di Cuoio Esotico"] = {
124577,
},
["Cintura di Cuoio Esotico"] = {
124578,
},
["Elmo degli Scagliafuria"] = {
124579,
},
["Spallacci degli Scagliafuria"] = {
124580,
},
["Corazza Foderata degli Scagliafuria"] = {
124581,
},
["Guanti degli Scagliafuria"] = {
124582,
},
["Gambiere degli Scagliafuria"] = {
124583,
},
["Bracciali degli Scagliafuria"] = {
124584,
},
["Stivali degli Scagliafuria"] = {
124585,
},
["Cintura degli Scagliafuria"] = {
124586,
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
["Drappo di Cuoio Esotico"] = {
124635,
},
["Drappo degli Scagliafuria"] = {
124636,
},
["Mantello del Colpo Rapido"] = {
124637,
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
["Quest - General Trigger 1 to Farmhand QG"] = {
124646,
},
["Great Wall Corner B Destroyed"] = {
124656,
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
["Runa della Prigione dei Mogu"] = {
124665,
129579,
},
["Visuale Impulso Sonico"] = {
124668,
},
["Evocazione: Impulso Sonico"] = {
124669,
},
["Fine Adirata"] = {
124674,
131409,
},
["Stato Raggio della Fune"] = {
124676,
},
["Great Wall Bonfire Dummy Flame"] = {
124677,
},
["Fendente Violento"] = {
124678,
276887,
},
["Estratto d'Ambra"] = {
124679,
},
["Nebbia Avvolgente"] = {
124682,
125668,
125693,
209193,
212414,
227345,
231605,
274062,
317602,
344008,
344240,
},
["Odio Divorante"] = {
124683,
124685,
},
["Infetto"] = {
124689,
124696,
166628,
179711,
182098,
189030,
189031,
189032,
202167,
266008,
388461,
},
["Odio Puro"] = {
124690,
},
["Via della Griglia"] = {
124693,
124694,
145279,
},
["Posizionamento Birra della Giungla di Krasarang"] = {
124697,
124703,
},
["Evocazione: Verme d'Ambra"] = {
124699,
},
["Salto della Larva d'Ambra"] = {
124705,
},
["Arcobaleno di Nyan-Ti"] = {
124709,
},
["Lame Invalidanti"] = {
124710,
},
["Cancel Pheromone Tracking"] = {
124712,
},
["Stato di Nyan-Ti"] = {
124719,
},
["Quest - Krasarang Wilds - Anglers Fishing - Summon Shark"] = {
124720,
},
["Furto di Miele!"] = {
124735,
},
["Quest - Kun-Lai Summit - Round 'em Up Dummy Aura"] = {
124740,
},
["Burrow Cosmetic"] = {
124752,
},
["Mina dei Mantid"] = {
124774,
124776,
124780,
124781,
124788,
126739,
},
["Birra della Giungla di Krasarang"] = {
124782,
124791,
124792,
124853,
},
["Double Phase Update! What does it mean?!"] = {
124784,
},
["Puntura"] = {
124800,
131589,
143376,
143377,
144276,
144277,
167119,
259408,
260635,
261886,
267545,
270828,
275080,
275171,
316360,
},
["Disarticolazione"] = {
124809,
},
["Rifletti Incantesimo di Massa"] = {
124817,
172497,
},
["Resina Rigenerante"] = {
124820,
},
["Armatura Fradicia di Veleno"] = {
124821,
},
["Distruzione della Volontà"] = {
124824,
},
["Assalto della Birra"] = {
124825,
124828,
124830,
124831,
124834,
124848,
125263,
},
["Kaz'tik Force Cast on Player"] = {
124826,
},
["Fumi Velenosi"] = {
124827,
},
["Morso alla Caviglia"] = {
124832,
130306,
1217344,
1235245,
},
["Veleno Infuso"] = {
124833,
},
["Colpo di Chele"] = {
124839,
},
["Rabbia del Cucciolo"] = {
124840,
},
["Oscurità Accumulata"] = {
124842,
124843,
124844,
},
["Evocazione: Cuccioli di Morsogelido"] = {
124846,
},
["Terrore Divorante"] = {
124847,
124849,
125459,
},
["By The Sea Abandon Clean Up Master"] = {
124852,
},
["Barile di Fuochi d'Artificio"] = {
124858,
124901,
125035,
180802,
443461,
443465,
443475,
443478,
447369,
},
["Puntura Corrosiva"] = {
124859,
126312,
384474,
},
["Danza della Pioggia"] = {
124860,
124864,
124866,
124867,
290250,
1264306,
1264316,
1264317,
1264318,
},
["Visioni di Disfatta"] = {
124862,
124863,
124868,
140115,
140385,
154635,
154636,
},
["Posizionamento Barile di Fuochi d'Artificio"] = {
124870,
124871,
124900,
},
["NEW The Mission: Summon Stealth Bomber 1"] = {
124898,
},
["Esplosione Fuochi d'Artificio"] = {
124904,
},
["Sha della Paura"] = {
124905,
},
["Torcia degli Shao-Tien"] = {
124906,
},
["Estinzione Incendio Tetto"] = {
124907,
309357,
},
["Incendio Tetto"] = {
124908,
126857,
},
["Scintille Verdi"] = {
124909,
125143,
148188,
},
["Eco"] = {
127545,
384092,
208639,
211022,
213445,
219173,
219175,
219177,
219179,
235694,
364343,
364446,
},
["Super Detonazione del Chi"] = {
124910,
124911,
124914,
124970,
125267,
125337,
},
["Cosmetic - Drink On Ground"] = {
124918,
},
["Lorewalker Stage Effect - Gold Light"] = {
124919,
},
["Evocazione: Cucciolo di Morsogelido"] = {
124920,
124921,
124922,
124923,
124924,
},
["Mortar Team Active Visual"] = {
124925,
},
["Produzione Birra"] = {
124926,
},
["Sword Mount Special"] = {
124928,
},
["Grain Added Visual"] = {
124936,
},
["Water Added Visual"] = {
124937,
},
["Snot Added Visual"] = {
124941,
},
["Mortar Team Asleep Visual"] = {
124942,
},
["Squadra Mortaio"] = {
124943,
125280,
},
["Birra dei Pandaren"] = {
124950,
131798,
149021,
},
["Sputo Vile"] = {
124951,
140454,
140456,
140460,
140476,
178495,
178496,
242669,
242674,
250947,
251488,
256851,
260143,
319898,
328534,
328537,
423471,
1286778,
1286785,
1286869,
1286974,
1302936,
},
["Pozzanghera di Sputo"] = {
124952,
124953,
},
["Fire Mortar Periodic Trigger"] = {
124957,
},
["Utilizzo Mortaio"] = {
124958,
124961,
},
["Crab Trap Visual"] = {
124959,
},
["Collegamento Boa"] = {
124960,
218377,
},
["Evocazione: Pozzanghera di Sputo"] = {
124962,
},
["Detonazione Mortaio"] = {
124963,
144315,
144316,
144556,
145407,
146027,
148869,
148870,
148871,
148872,
156531,
159112,
159307,
160191,
},
["Give Ancient Pandaren Fishing Pole"] = {
124964,
124973,
},
["Quest - Shadow Detonation Targetting"] = {
124965,
},
["Veglia della Natura"] = {
124974,
124988,
124991,
199297,
},
["Evocazione: Quilen"] = {
124980,
},
["Visuale Foresta di Giada"] = {
124985,
},
["Posizionamento Generatore a Impulsi"] = {
124992,
125025,
125026,
},
["Great Wall Corner A Destroyed"] = {
124995,
},
["Rescue Cornerered Villager Ping"] = {
124996,
},
["Great Wall Corner C Destroyed"] = {
124999,
},
["Evocazione: Mietitori Schiavizzati"] = {
125002,
},
["Evocazione: Mietitore Schiavizzato"] = {
125003,
125006,
125007,
125008,
125009,
},
["Dardo del Fervore"] = {
125011,
211012,
233696,
},
["Merenda di Pinzalesta"] = {
125016,
},
["Dono d'Ambra"] = {
125021,
},
["Dog Food: Kill Credit"] = {
125022,
},
["Fatica"] = {
125024,
224033,
365483,
1312505,
},
["Generatore a Impulsi"] = {
125027,
125029,
125284,
},
["Quest - Deep Breath Targetting"] = {
125031,
},
["Impulso"] = {
125032,
125034,
142759,
142765,
182920,
194849,
194853,
194880,
196462,
202202,
213286,
214893,
215263,
215264,
268024,
357243,
357253,
357254,
1325811,
},
["Difensore"] = {
125037,
125285,
154027,
154051,
157945,
402500,
402678,
},
["Deep Breath Effect"] = {
125040,
},
["Defense Location"] = {
125041,
},
["Riporto"] = {
125048,
125050,
125056,
159192,
159193,
159194,
315107,
342952,
1250844,
},
["Tiro Denti di Squalo"] = {
125055,
},
["Test - Exorcism Cosmetic"] = {
125057,
},
["Into the Mists CANCEL"] = {
125060,
},
["Spazzata della Serpe"] = {
125063,
125990,
},
["Evocazione: Kaz'tik il Manipolatore"] = {
125064,
},
["Reunited Quest Abandon Clean-Up"] = {
125065,
},
["Risveglio Kovok"] = {
125066,
125636,
},
["Spaghetti Istantanei al Dente"] = {
125067,
},
["Sputo d'Ambra"] = {
125069,
125072,
},
["Tè d'Orzo Tostato"] = {
125078,
},
["Frappé al Tè"] = {
125080,
},
["Lanciarete"] = {
125082,
125086,
172775,
},
["Lanciarete Periodico"] = {
125083,
},
["Invasione Mentale"] = {
125088,
},
["Spruzzo d'Ambra"] = {
125093,
131655,
},
["Ritirata"] = {
125098,
125100,
125119,
191441,
226361,
268752,
329011,
413366,
423199,
1241601,
},
["Cancel Celestial Rain"] = {
125101,
},
["Taxi: East Temple to Grookin' Hill"] = {
125111,
},
["Evento Misticismo"] = {
125112,
},
["Pesche Tagliate"] = {
125117,
},
["Salmone Piccante"] = {
125120,
},
["Zuppa di Uccello Selvatico al Ginseng"] = {
125121,
},
["Budino di Riso"] = {
125122,
},
["Patatine di Verdure Piccanti"] = {
125123,
},
["Vortice del Quilen"] = {
125124,
},
["Quest - Shado-Pan Finale - Award Join Battle Credit"] = {
125131,
132765,
},
["Taxi: East Temple to Glassfin Village"] = {
125132,
},
["Give Ancient Pandaren Woodcutter"] = {
125134,
125135,
},
["Evocazione: Muckscale Hunter"] = {
125136,
},
["Set Power to 100%"] = {
125137,
},
["Evocazione: Muckscale Shaman"] = {
125138,
},
["Evocazione: Muckscale Ripper"] = {
125139,
},
["Evocazione: Muckscale Slayer"] = {
125140,
},
["Banchetto alla Griglia"] = {
125141,
126492,
126532,
},
["Gran Banchetto alla Griglia"] = {
125142,
126494,
},
["Stone Guard Bonus"] = {
125144,
},
["Stone Guard Loot"] = {
125145,
},
["Risolutezza di Tenwu"] = {
125146,
125295,
},
["Calcio della Tigre Nascente"] = {
125152,
},
["Estrazione Gemme dei Pandaren"] = {
125153,
},
["Trasporto Cernia"] = {
125157,
333952,
},
["Quest - Shado-Pan Finale - Update Zone Auras and Phase Shift to Tap List"] = {
125158,
},
["Dominated Pandaren Freedom Credit"] = {
125159,
},
["Quest - Shado-Pan Finale - Summon Induction Scene Bunny"] = {
125162,
},
["Antica Esca dei Pandaren"] = {
125164,
},
["Faretra d'Arciere di Zouchin"] = {
125165,
},
["Antico Talismano da Pesca dei Pandaren"] = {
125167,
},
["Stato d'Ambra dell'Eletto"] = {
125175,
},
["Benedizione della Serpe"] = {
125178,
125261,
137290,
},
["Forza Vitale"] = {
125179,
125180,
250030,
250043,
250048,
250467,
254269,
274149,
278891,
},
["Summon Villager 1"] = {
125181,
},
["Fendente Potente"] = {
125182,
146605,
},
["Evocazione: Tumbleweed"] = {
125183,
},
["Summon Villager 2"] = {
125184,
},
["Emissione Velenifera"] = {
125185,
},
["Bonus Roll Test"] = {
125186,
},
["Evocazione: Megabruto dell'Oscurità"] = {
125187,
},
["Forcecast Summon Megabrute"] = {
125190,
},
["Play Jade Forest Battle Movie"] = {
125191,
},
["Ultrabirra"] = {
125194,
125287,
},
["Brewmaster Bo Escort Started"] = {
125205,
},
["Zouchin Village Intro Tracking Quest Flagged"] = {
125208,
},
["Individuazione Rovine di Shomi"] = {
125210,
},
["Sono un Punto Debole"] = {
125211,
},
["Trigger Shomi Beach Response 01"] = {
125213,
},
["Individuazione Spiaggia di Shomi"] = {
125214,
},
["Trigger Shomi Strand Response 01"] = {
125216,
},
["Individuazione Riva di Shomi"] = {
125217,
},
["Nella Caverna"] = {
125235,
},
["Puntura Spiritica"] = {
125236,
},
["Grumyan Terrorizzato"] = {
125239,
},
["Tear through reality"] = {
125240,
},
["Nuvola del Vuoto"] = {
125241,
},
["Leviathan Weak Point Hit Confirm Face"] = {
125246,
},
["Pergamena del Guardiano delle Pergamene"] = {
125247,
},
["Evocazione: Ban Cuor Forte"] = {
125251,
},
["Rons's Test Misc"] = {
125255,
},
["Raccolta Pressa per Kafa"] = {
125264,
125266,
1244104,
},
["Prendi il Bottino e Scappa!"] = {
125265,
125772,
139812,
},
["Ordinanza di Dispersione"] = {
125274,
},
["Censura dell'Agonia"] = {
125278,
},
["Lancio Reti"] = {
125281,
},
["Potenziamento Kafa"] = {
125282,
450669,
1289374,
},
["Affondo a Doppia Lama"] = {
125286,
125288,
},
["Dita Prosciuganti"] = {
125290,
},
["Bossolo di Fuoco"] = {
125292,
},
["Inizializzazione Bombardamento Sha"] = {
125294,
},
["Accelerata"] = {
125297,
125298,
},
["Avanzata"] = {
125304,
125306,
125307,
},
["Leviathan Weak Point Hit Confirm Left"] = {
125308,
},
["Leviathan Weak Point Hit Confirm Right"] = {
125309,
},
["Palazzo Mogu'shan - Riflettore"] = {
125313,
},
["The Mariner's Revenge: Summon Mist-Hopper Jr."] = {
125319,
},
["Instakill Defense"] = {
125320,
},
["Imboscata di Alalesta"] = {
125323,
125326,
276903,
276904,
},
["Leviathan Weak Point Hit Confirm Rear"] = {
125328,
},
["Frantumazione dello Yeti"] = {
125330,
125331,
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
["Postura Furtiva dei Mantid"] = {
125336,
},
["Test - Crusader Strike Cosmetic"] = {
125339,
},
["Emergenza Barile Esplosivo"] = {
125341,
125342,
},
["Morso Fetido"] = {
125353,
319994,
323885,
},
["Studente della Cucina dei Pandaren"] = {
125354,
125356,
},
["Saliva Appiccicosa"] = {
125357,
125375,
},
["Risveglio Mentale"] = {
125360,
},
["Sentiero degli Yaungol"] = {
125364,
125366,
},
["Sudiceria"] = {
125365,
},
["Spezzagambe del Kun-Lai"] = {
125369,
},
["Gambe Spezzate del Kun-Lai"] = {
125371,
},
["Evocazione: Mishi"] = {
125374,
125747,
125796,
125812,
125821,
125944,
125952,
125966,
129254,
129260,
130259,
130549,
},
["Mishi Voluntary Exit - Blackout"] = {
125378,
},
["Fly and Invis"] = {
125380,
},
["Mishi Voluntary Exit - Master"] = {
125381,
},
["Veicolo Cavalcabile di Raggis"] = {
125386,
},
["Ascia di Qobi"] = {
125395,
125401,
125412,
125414,
125416,
},
["QUAD Wield Fishing"] = {
125396,
},
["Effetti dello Sha"] = {
125397,
},
["Burrow Charge - Pick a Target"] = {
125400,
},
["Linee di Fuoco"] = {
125404,
125405,
133610,
133611,
133614,
},
["Effetti Portale dello Sha"] = {
125406,
},
["Carica Rintanamento"] = {
125408,
},
["Evocazione: Gru Personale 1"] = {
125411,
},
["Fascia del Valore"] = {
125417,
125419,
125422,
125892,
128973,
},
["Chiazza di Petrolio"] = {
125418,
125421,
196749,
196750,
196751,
266975,
266976,
266979,
266985,
278087,
278089,
278100,
459679,
459683,
459685,
468129,
},
["Evocazione: Gru Personale 2"] = {
125420,
},
["Can Trim Tree"] = {
125423,
},
["Raccolta Lama Infusa di Giada"] = {
125424,
125425,
},
["Emanazione d'Ambra"] = {
125426,
125429,
},
["Tagliaossa"] = {
125431,
125436,
341127,
},
["Infusione d'Ambra"] = {
125432,
},
["Can Paint Picture"] = {
125434,
},
["Can Feed Birds"] = {
125435,
},
["Fucile di Cho"] = {
125437,
},
["Resuscita Mascotte"] = {
125439,
133994,
},
["Trigger Elder Chi"] = {
125442,
},
["Trigger Elder Hou"] = {
125443,
},
["Trigger Prisoner"] = {
125445,
},
["Interrogation Tracking"] = {
125447,
},
["Lancio Esplosivo dei Mantid"] = {
125448,
},
["Scissione Spiritica"] = {
125450,
125615,
125616,
125617,
125618,
},
["Corruzione Suprema"] = {
125451,
},
["Catapulta Esplosiva"] = {
125453,
},
["Spirito Scisso"] = {
125454,
},
["Reeltime Strategy: Summon Jiao Spawn"] = {
125455,
},
["Impatto del Cannone"] = {
125456,
270013,
436216,
},
["Reverse Cast Copy Damage with Summons"] = {
125457,
},
["Strattone"] = {
125460,
131712,
131715,
131718,
447411,
447440,
450191,
450199,
450343,
450345,
450357,
452096,
452100,
456519,
456521,
461820,
},
["Reeltime Strategy: AICast Tug Line 1"] = {
125461,
},
["Esplosione Portale"] = {
125463,
196084,
231916,
235046,
},
["Reeltime Strategy: General Trigger to Ju Lien"] = {
125465,
},
["Strategia di Pesca"] = {
125466,
},
["Radice Personale (Permanente)"] = {
125467,
},
["Reeltime Strategy: Objective Complete"] = {
125468,
},
["Lorewalker Cho Aura"] = {
125469,
},
["Eject Teleport  Boss Emote"] = {
125472,
},
["Delay Aura"] = {
125473,
254968,
},
["Secchiata di Olio Infiammabile"] = {
125475,
},
["Torcia degli Shandaren"] = {
125476,
128944,
128996,
},
["Olio Infiammabile"] = {
125477,
126369,
},
["Raccolta Giglio di Palude"] = {
125479,
},
["Fendente Cauterizzante"] = {
125480,
246444,
},
["Fontemagica"] = {
125487,
},
["Lucescura"] = {
125488,
},
["Puntura Incendiaria"] = {
125490,
},
["Colpo di Padella"] = {
125494,
},
["Globulo d'Ambra"] = {
125498,
125501,
142189,
142190,
},
["Segnalatore d'Ambra"] = {
125502,
},
["Ruota delle Stelle"] = {
125504,
},
["Ambrageddon"] = {
125508,
},
["Velocità del Jinja"] = {
125509,
125510,
},
["Clear Riot Shield"] = {
125514,
},
["Evocazione: Gong Personale"] = {
125515,
},
["Force Player to Summon Gong"] = {
125516,
},
["TAILORING TEMPLATE"] = {
125519,
},
["Cappuccio di Telaria"] = {
125523,
},
["Spallacci di Telaria"] = {
125524,
},
["Giubba di Telaria"] = {
125525,
},
["Guanti di Telaria"] = {
125526,
},
["Pantaloni di Telaria"] = {
125527,
},
["Bracciali di Telaria"] = {
125528,
},
["Stivali di Telaria"] = {
125529,
},
["Cintura di Telaria"] = {
125530,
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
["Rotolo di Telaria"] = {
125551,
},
["Ornamento Magico Perlescente"] = {
125552,
131863,
},
["Ornamento Magico Ceruleo"] = {
125553,
131862,
},
["Sacca Reale"] = {
125556,
},
["Seta Imperiale"] = {
125557,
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
385349,
385352,
385354,
},
["Cascata dei Saurok"] = {
125563,
},
["Cosmetic - Sleep Zzz - Small Zs"] = {
125567,
189742,
},
["Fendente Schiacciante"] = {
125568,
},
["Gathering Amber"] = {
125569,
125573,
},
["Ossessione Selvatica"] = {
125570,
},
["Clear Riot Shield Anims"] = {
125577,
},
["Calcio del Ciclone"] = {
125579,
125580,
},
["Nimbus"] = {
125581,
131685,
},
["Evocazione: Assalto Folgorante di Giada"] = {
125582,
},
["Cerchio"] = {
125583,
1286217,
1287263,
1288208,
},
["Via del Wok"] = {
125584,
125585,
145283,
},
["Via della Pentola"] = {
125586,
125590,
145281,
},
["Via della Vaporiera"] = {
125587,
125591,
145282,
},
["Via del Forno"] = {
125588,
125592,
145280,
},
["Via della Birra"] = {
125589,
125593,
145278,
},
["Banchetto al Wok"] = {
125594,
126495,
126541,
},
["Gran Banchetto al Wok"] = {
125595,
126496,
},
["Banchetto alla Pentola"] = {
125596,
126497,
126542,
},
["Gran Banchetto alla Pentola"] = {
125597,
126498,
},
["Banchetto alla Vaporiera"] = {
125598,
126499,
126543,
},
["Gran Banchetto alla Vaporiera"] = {
125599,
126500,
},
["Banchetto al Forno"] = {
125600,
126501,
126544,
},
["Gran Banchetto al Forno"] = {
125601,
126502,
},
["Banchetto alla Birra"] = {
125602,
126503,
126545,
},
["Gran Banchetto alla Birra"] = {
125603,
126504,
},
["Pioggia Fitta"] = {
125605,
246795,
},
["Bersaglio Acquisito!"] = {
125609,
},
["Razzo di Rug-Rug"] = {
125612,
125613,
},
["Kill Credit - Heal Battle Pets Quest"] = {
125614,
},
["Cart Control Capture Point Unit East"] = {
125620,
},
["Assalto Folgorante di Giada"] = {
125626,
},
["Cosmetic Jade Lightning"] = {
125628,
},
["Fontana della Corruzione dello Sha"] = {
125630,
125631,
125651,
125666,
},
["Lama Fumosa"] = {
125633,
125657,
},
["Richiamo per Nomi"] = {
125634,
},
["Barile di Pesce sulla Schiena"] = {
125635,
},
["Waking Kovok Trigger"] = {
125637,
},
["Evocazione: Kovok"] = {
125641,
125922,
125989,
},
["Kovok Force Cast Summon"] = {
125642,
},
["Decadenza Arcana"] = {
125645,
},
["Stretta di Parassiti"] = {
125652,
},
["The Mariner's Revenge: Phase Aura"] = {
125653,
},
["Emissive Bug Test"] = {
125682,
},
["Piccola Saltanebbie"] = {
125685,
},
["Rum alla Banana"] = {
125686,
126655,
},
["Cart Control Capture Point Unit North"] = {
125695,
},
["Cart Control Capture Point Unit South"] = {
125696,
},
["Player Vehicle Aura"] = {
125697,
},
["Uggesplosioni"] = {
125699,
125885,
125887,
},
["Fuochi d'Artificio di Cho"] = {
125700,
125923,
},
["Combinazione Resina Piccola"] = {
125701,
125703,
},
["Combinazione Resina Grande"] = {
125704,
125705,
},
["Canale di Corruzione"] = {
125706,
125713,
130022,
130023,
279189,
},
["The Mariner's Revenge: Summon Soggy"] = {
125709,
},
["Resin Trap Trigger"] = {
125711,
},
["Evocazione: Resina Grande"] = {
125712,
},
["Fendente del Vento"] = {
125714,
125716,
126419,
126421,
126426,
131594,
131595,
131596,
276901,
304167,
385315,
385711,
385716,
385719,
},
["Ping Victim"] = {
125715,
125925,
},
["Fervore della Corruzione"] = {
125718,
},
["Hot Oil Cauldron Torch (and Stun)"] = {
125721,
},
["Malaculeo"] = {
125722,
},
["Nuvola di Malaculeo"] = {
125723,
},
["Assalto Indifferente"] = {
125728,
},
["Delay Update"] = {
125729,
},
["Cancel Amber"] = {
125730,
},
["Finto Morto"] = {
125733,
279843,
443622,
},
["Passo Rapido"] = {
125734,
125741,
125742,
163683,
204149,
401013,
419959,
420084,
420086,
420100,
420113,
},
["Inchino Onorevole"] = {
125735,
},
["Terrori Notturni"] = {
125736,
125745,
1301313,
},
["Nazgrim Kill Credit Strip See Invis"] = {
125737,
},
["Roditore di Palude a Sorpresa"] = {
125738,
125749,
},
["Onore"] = {
125739,
274595,
381256,
},
["Individuazione Kovok"] = {
125743,
},
["The Mariner's Revenge: Boat Exit Spell"] = {
125744,
},
["Force Cast Summon (Vehicle Seat)"] = {
125746,
},
["Travestimento da Pecora"] = {
125748,
},
["The Mariner's Revenge"] = {
125750,
},
["The Mariner's Revenge: Reverse Cast Ride and Controller Aura"] = {
125751,
},
["Evocazione: Krungko"] = {
125752,
},
["Player Summon Nazgrim and Mishi"] = {
125757,
},
["Paura Opprimente"] = {
125758,
},
["test"] = {
125761,
127469,
162941,
163001,
244059,
},
["The Mariner's Revenge: Bow Destroyed"] = {
125776,
},
["The Mariner's Revenge: Port Side Destroyed"] = {
125777,
},
["The Mariner's Revenge: Starboard Side Destroyed"] = {
125778,
},
["The Mariner's Revenge: Stern Destroyed"] = {
125779,
},
["The Mariner's Revenge: Objectives Complete"] = {
125780,
},
["Heart of Fear - Zor'lok - Achievement - Loot Bug"] = {
125784,
},
["Parassita Zelante"] = {
125785,
},
["Test - Highlighting Test - Highlighting On"] = {
125788,
},
["Test - Highlighting Test - Highlighting Off"] = {
125789,
},
["Player Summon Kiryn and Mishi"] = {
125793,
},
["Test World FX Aura"] = {
125795,
},
["Guarigione Mascotte da Combattimento"] = {
125801,
},
["Trappola d'Ambra"] = {
125803,
125826,
127880,
129161,
129191,
},
["Kyrin Kill Credit Strip See Invis"] = {
125804,
},
["Suono Sbilanciante"] = {
125805,
276882,
},
["Player Summon Shokia and Mishi"] = {
125807,
},
["Assalto Quasi Invisibile"] = {
125809,
125810,
125811,
},
["Shokia Kill Credit Strip See Invis"] = {
125814,
},
["Player Summon Rivett and Mishi"] = {
125815,
},
["Rivett Kill Credit Strip See Invis"] = {
125818,
},
["Experienced Guide Despawn Aura"] = {
125819,
},
["Evocazione: Trappola d'Ambra"] = {
125823,
},
["Busto di Mazu"] = {
125828,
},
["Residuo Corrosivo"] = {
125830,
1296602,
1296667,
1306721,
},
["Per Brindare a un Incontro"] = {
125836,
},
["Uomo in Fiamme"] = {
125844,
125852,
125861,
},
["Gran Lavoratore"] = {
125864,
},
["Bombalveare Tossica"] = {
125865,
125866,
125875,
125876,
125908,
},
["High As A Kite"] = {
125868,
},
["Posizione di Combattimento"] = {
125874,
},
["Pane Fresco"] = {
125879,
},
["Caldo e Fragrante"] = {
125880,
},
["Volo Zen"] = {
125883,
195197,
223445,
},
["Evocazione: Nurong per la Transizione"] = {
125884,
},
["Lama Sonica"] = {
125886,
125888,
},
["Ricettario per Apprendisti"] = {
125889,
125890,
},
["Liberazione Sha dell'Odio"] = {
125891,
},
["Evocazione: Nurong per la Battaglia"] = {
125897,
},
["Ricettario per Praticanti"] = {
125898,
},
["Sha Cosmetic Smoke"] = {
125904,
},
["Scempio"] = {
125907,
237738,
},
["Evocazione: Barile di Birra Amara"] = {
125911,
},
["Utilizzo Barile di Birra Amara"] = {
125912,
125913,
},
["Sparo Demolitore"] = {
125914,
125915,
133432,
165980,
},
["Esplosione Birra Amara"] = {
125916,
},
["Gong di Ka Pao"] = {
125917,
},
["Bersaglio Barile di Birra Amara"] = {
125919,
},
["Affronta la Scimmia!"] = {
125921,
125926,
125929,
},
["Player Summon Taylor and Mishi"] = {
125928,
},
["Occhio Vigile"] = {
125933,
125935,
125936,
225346,
225347,
225348,
225349,
299066,
308658,
308660,
343922,
1226600,
1256692,
1256705,
1256779,
1257092,
1257356,
1259636,
1271580,
1271608,
1271609,
1271611,
1271612,
1282243,
1286027,
},
["Evocazione: Transizione di Cho"] = {
125934,
},
["Evocazione: Tenwu per la Transizione"] = {
125938,
},
["Evocazione: Tenwu per la Battaglia"] = {
125939,
},
["Abandon \"Kovok Training\" Clean Up"] = {
125940,
},
["Sudore Concentrato"] = {
125943,
},
["Evocazione: Pozzanghera di Sudore"] = {
125945,
},
["Passo Viscido"] = {
125946,
},
["Taylor Kill Credit Strip See Invis"] = {
125947,
},
["Player Summon Mishka and Mishi"] = {
125948,
},
["Intervento a Contatto"] = {
125951,
125954,
},
["Mishka Kill Credit Strip See Invis"] = {
125956,
},
["Vigilanza di Difeniss"] = {
125957,
},
["Pugno del Chi"] = {
125959,
},
["Overpacked Firework Launcher Ping"] = {
125961,
},
["Player Summon Sully and Mishi"] = {
125963,
},
["Firework Launcher Inactive"] = {
125964,
},
["Sully Kill Credit Strip See Invis"] = {
125968,
},
["Overpacked Firework Launcher Successful Ping"] = {
125969,
},
["AICast Overpacked Firework"] = {
125970,
},
["Colpo Terrestre"] = {
125971,
},
["Floot Toot"] = {
125975,
125976,
125977,
141559,
141563,
141564,
141565,
},
["Cuore Infranto di Kovok"] = {
125979,
},
["Bocciolo d'Acqua"] = {
125980,
125981,
125982,
125984,
147439,
147440,
147441,
147442,
},
["Fiamma Turbinante"] = {
125985,
125999,
126004,
404896,
404897,
404910,
1279180,
1279181,
},
["Lama Fiammeggiante"] = {
125987,
200570,
200573,
403594,
},
["Stordito dai Fuochi d'Artificio"] = {
125992,
},
["Somewhere Inside: Interaction Spell"] = {
125993,
},
["Feeding Kovok Credit"] = {
125994,
},
["Infradiciamento"] = {
126002,
1256857,
},
["Pozza di Fulmini"] = {
126006,
128141,
128142,
129655,
129657,
129695,
132020,
309667,
309668,
309669,
348606,
348608,
},
["Barile Esploso"] = {
126010,
126521,
130834,
},
["Incursione dell'Aria"] = {
126011,
126013,
126017,
},
["Attivazione Manufatto"] = {
126022,
172674,
},
["Spento"] = {
126025,
313594,
341601,
346619,
349274,
349912,
363447,
363448,
363449,
365591,
424820,
428516,
1217629,
},
["Gorejowl Sword Cosmetic"] = {
126028,
},
["Achievement Verification Aura"] = {
126029,
},
["Fiamme d'Immolazione"] = {
126031,
},
["Guscio Infranto"] = {
126035,
423246,
438773,
},
["Rissa"] = {
126037,
147117,
383725,
383867,
401573,
1217794,
1217801,
},
["Rune dei Mogu (Orizzontali)"] = {
126038,
},
["Daga Arrugginita"] = {
126042,
127513,
147645,
147694,
},
["Evocazione: Dafeng"] = {
126043,
},
["Sound Effect: Travel Form"] = {
126044,
},
["Salto di Malefauci"] = {
126047,
},
["Ira del Manipolatore"] = {
126049,
128853,
128854,
},
["Sound Effect: Stag Form"] = {
126056,
},
["Test Scia di Feromoni"] = {
126057,
},
["Filetto Delizioso!"] = {
126058,
},
["Mugghio Nebbioso"] = {
126061,
},
["Sole Rovente"] = {
126064,
},
["Runa Logorante"] = {
126065,
},
["Rapidità d'Aliante"] = {
126066,
},
["Test - Scale Stack Removal"] = {
126067,
},
["Difesa della Runa dei Mogu"] = {
126068,
},
["Test Dissoluzione Magica"] = {
126070,
},
["AICast: Socket Klaxxi Resonating Crystal"] = {
126071,
},
["Maglio Feroce"] = {
126072,
267637,
458096,
},
["Attivazione Ricerca Inseguitore"] = {
126073,
},
["Annebbiamento Ferreo"] = {
126076,
126078,
},
["Testa Dura"] = {
126077,
},
["Summon Chat Bunny"] = {
126081,
146345,
146719,
147627,
197566,
},
["Runa del Potere dei Mogu"] = {
126082,
},
["Runa Curativa"] = {
126085,
},
["Runa Blu dei Mogu"] = {
126092,
},
["Runa Rossa dei Mogu"] = {
126093,
},
["Glifo - Val'kyr"] = {
126094,
126696,
},
["Quilen Rianimato"] = {
126102,
},
["Artiglio Selvaggio"] = {
126105,
126106,
},
["Agguato Devastante"] = {
126107,
126108,
},
["Moneta Distraente"] = {
126109,
},
["Flag Wodin's Mantid Shanker"] = {
126110,
},
["Effetto Ambra Luminosa"] = {
126116,
},
["Uovo Marcio"] = {
126117,
286675,
},
["Dardo Letargico"] = {
126118,
},
["Campo di Dissonanza Corrotto"] = {
126121,
126122,
},
["Corruzione Campo di Dissonanza"] = {
126125,
130715,
},
["Fiamme del Dubbio"] = {
126128,
126130,
398300,
398301,
},
["Bird Perch"] = {
126129,
},
["Pozzo di Luce"] = {
126135,
126141,
372835,
372838,
439820,
440616,
},
["Fulmine Vincolato"] = {
126136,
},
["Attivatore Fonte di Luce"] = {
126137,
},
["Driver Fonte di Luce"] = {
126138,
},
["Dardo dello Sha"] = {
126139,
128872,
131376,
134826,
143290,
143293,
143295,
},
["Dubbio Crescente"] = {
126143,
126147,
325790,
},
["Birra dei Quattro Sensi"] = {
126144,
126654,
},
["Bird Eating"] = {
126146,
},
["Merenda di Crocolisco"] = {
126148,
126157,
126158,
126178,
},
["Dubbio Prepotente"] = {
126151,
},
["Talking Skull: Skull State Visual"] = {
126155,
},
["Lame Infallibili"] = {
126156,
},
["Summon Faction Choice Lead-in Controller"] = {
126162,
},
["Firework Cosmetic 1"] = {
126169,
267315,
},
["Keg Aura"] = {
126176,
},
["Assalto Dominante"] = {
126177,
126189,
126194,
169117,
169119,
},
["Frammenti Celesti Fusi"] = {
126180,
},
["Forza Prepotente"] = {
126181,
},
["Rimozione Protezioni"] = {
126182,
},
["Rune dei Mogu (Verticali)"] = {
126183,
},
["Richiamo dell'Anima Schiavizzata"] = {
126185,
},
["Bird Scratching"] = {
126186,
},
["Morsa delle Fauci"] = {
126187,
127620,
},
["Manto dei Nembi"] = {
126188,
},
["Richiamo delle Anime Schiavizzate"] = {
126190,
126192,
},
["Fauci Infauste"] = {
126195,
130311,
},
["Fervore Invisibile"] = {
126196,
},
["Skill Step Minimum"] = {
126197,
},
["Skill Step"] = {
126198,
},
["Laceranima"] = {
126199,
126224,
126230,
126231,
249921,
249923,
249924,
259145,
259182,
259186,
259187,
259190,
259191,
346330,
},
["Anima Turbata"] = {
126200,
126228,
206506,
229524,
229534,
230951,
230981,
267196,
267622,
278275,
},
["Squartanima"] = {
126202,
126203,
126206,
126390,
155008,
183132,
216387,
216391,
224541,
224542,
238144,
242834,
},
["Folgore dei Dieci Tuoni"] = {
126205,
},
["Martello dei Dieci Tuoni"] = {
126207,
},
["Lama Infusa di Giada"] = {
126208,
},
["Fuoco degli Yaungol"] = {
126211,
126212,
},
["Holding Mousy"] = {
126217,
},
["Evocazione: Mickey"] = {
126219,
},
["Lancio Mickey"] = {
126221,
},
["Gracchio Strillante"] = {
126223,
287174,
},
["Cooking Cheat"] = {
126225,
},
["Peso di Pietra"] = {
126226,
},
["Emote - Attack Unarmed State"] = {
126234,
},
["Celestial Experience MASTER"] = {
126238,
},
["Dominio degli Shao-Tien Superiore"] = {
126245,
},
["Cucciolo di Leproratto"] = {
126247,
},
["Clear Tracking Quests - A Celestial Experience ABANDON"] = {
126248,
},
["Gerride Acquatico"] = {
126249,
},
["Fine del Tempo delle Storie"] = {
126250,
},
["Tritaterra"] = {
126251,
},
["Combat Sound Loop"] = {
126252,
},
["Istinti Ferini"] = {
126254,
},
["Quest - Townlong Steppes - Give Stealth Daily Items"] = {
126258,
},
["Cuore di Fuoco"] = {
126260,
},
["Anime Irrefrenabili"] = {
126263,
126264,
126265,
126299,
},
["Impalamento Carne"] = {
126269,
},
["Fiala di Sangue di Icore"] = {
126270,
},
["Summon Event Bunny 00"] = {
126273,
},
["Ombre Crepitanti"] = {
126274,
},
["Puntura del Razziacorpi"] = {
126275,
126563,
},
["Summon Freezing Water Area Trigger"] = {
126280,
},
["Distruzione Elementale"] = {
126281,
126282,
126284,
168038,
},
["Acqua Congelante"] = {
126285,
},
["Quest - Townlong Steppes - Flag Wu Kao Loot Tracking Quest"] = {
126286,
},
["Rovina Fumante"] = {
126287,
126289,
126296,
},
["Archibugio del Drago dei Goblin, Modello II"] = {
126293,
126294,
127128,
},
["Scissione del Cranio"] = {
126295,
},
["Test - Townlong Steppes - Give Stealth Daily Items"] = {
126302,
},
["Ali dei Mantid"] = {
126303,
126315,
126320,
127498,
129605,
132272,
132273,
132274,
142480,
279559,
279630,
279633,
279967,
281330,
},
["Flagquest Xuen Chat"] = {
126306,
},
["Siero Paralizzante"] = {
126308,
126310,
},
["Trotto di Superficie"] = {
126311,
},
["Nuvola Corrosiva"] = {
126313,
},
["Quest - Townlong Steppes - Shado-Pan Stealth Daily Started"] = {
126314,
},
["Ali Verdi dei Mantid"] = {
126316,
},
["Suono del Corno"] = {
126318,
197828,
240288,
},
["Freccia Gelida"] = {
126321,
},
["Lancio Devastante"] = {
126322,
126876,
274860,
274861,
274862,
274890,
},
["Balzo Distruttivo"] = {
126323,
126329,
126334,
},
["Mistura Stranamente Saporita"] = {
126324,
},
["Sha Fight 01 MASTER"] = {
126327,
},
["Birra Vudù"] = {
126331,
127638,
127639,
},
["Teletrasporto: Luogo del Combattimento"] = {
126333,
},
["Sha Birth 01"] = {
126335,
},
["Fuori di Senno"] = {
126337,
126341,
128245,
128248,
128250,
},
["Assalto del Loto"] = {
126338,
},
["Vulnerabilità Esposta"] = {
126340,
},
["Maestro Raccoglitore"] = {
126342,
},
["Talking Skull: Gandling Dead"] = {
126343,
},
["Tocco Malefico"] = {
126344,
458029,
458131,
},
["Evocazione: Spirito della Violenza"] = {
126349,
},
["Holding Sword"] = {
126351,
},
["Lancio Spada"] = {
126352,
199574,
199577,
199578,
356154,
356157,
356162,
356163,
356165,
368661,
},
["Urlo di Guerra dell'Imperion"] = {
126353,
},
["Colpo Devastante"] = {
126356,
127492,
134688,
158301,
176727,
176728,
185509,
186974,
204235,
217238,
232209,
232210,
251096,
277273,
306377,
335097,
335098,
335100,
342395,
347221,
396752,
421865,
421867,
423431,
423432,
430113,
1215563,
1270646,
1299117,
1299144,
},
["Liquame Vermoso"] = {
126357,
126361,
126363,
},
["Manette"] = {
126359,
258313,
},
["Mille Colpi"] = {
126366,
126367,
},
["Flagquest Violence Kill"] = {
126368,
},
["Assalto Nascosto"] = {
126374,
126376,
},
["Tempesta di Corvi"] = {
126379,
126394,
126399,
126424,
1276366,
1276367,
1276370,
1276371,
1276374,
1276375,
1276376,
1276915,
},
["Cristallizzazione Insignificante"] = {
126380,
},
["Benedizione di Shek'zeer"] = {
126381,
},
["Hozen nella Nebbia"] = {
126382,
},
["Pesci Fuor d'Acqua"] = {
126383,
},
["Granito Rosso"] = {
126384,
},
["Il Lato Oscuro dei Mogu"] = {
126385,
},
["Per Che Cosa Vale la Pena Combattere"] = {
126386,
},
["La Canzone degli Yaungol"] = {
126387,
},
["La Regina dello Sciame"] = {
126388,
},
["Aliante dei Goblin"] = {
126389,
126392,
292427,
391616,
1217107,
1217113,
1217114,
1218606,
},
["TAR Pedestal - Trainer, Monk"] = {
126391,
},
["I Sette Fardelli di Shaohao"] = {
126395,
},
["La ballata del Vecchio Lang"] = {
126396,
},
["Attacco in Affondo"] = {
126397,
},
["Granito Verde"] = {
126401,
},
["Granito Blu"] = {
126405,
},
["Hesik Emerges Ground Effect"] = {
126407,
},
["Spinta in Avanti"] = {
126408,
144391,
168361,
185732,
222859,
226873,
256529,
274115,
299114,
334751,
336241,
351134,
352154,
352165,
352170,
352176,
352356,
352477,
352478,
352697,
354235,
354321,
393801,
405723,
408096,
408661,
456844,
469825,
473844,
1264272,
},
["Sha Fight 02 MASTER"] = {
126409,
},
["Zelo Sprezzante"] = {
126410,
},
["Sha Birth 02"] = {
126411,
},
["Non Cadere"] = {
126412,
278975,
},
["Evocazione: Spirito della Furia"] = {
126413,
},
["Zampe Fiammeggianti"] = {
126414,
},
["Zampa Fiammeggiante"] = {
126416,
},
["Frammentazione"] = {
126417,
126418,
126422,
194325,
194327,
194344,
194345,
194375,
194381,
194847,
198551,
225482,
250193,
260258,
302447,
302448,
302449,
302451,
302461,
302463,
303176,
303177,
312808,
312809,
312818,
336398,
377628,
377634,
401152,
},
["Flagquest Anger Kill"] = {
126425,
},
["Theramore Fire Bunny Visual A"] = {
126427,
},
["Flag Tracking for Hisek"] = {
126428,
},
["Theramore Fire Bunny Visual B"] = {
126431,
},
["Theramore Fire Bunny Visual C"] = {
126432,
},
["Campione Tushui"] = {
126434,
},
["Campione Huojin"] = {
126436,
},
["Gas Corrosivo"] = {
126437,
126441,
126442,
136216,
},
["Flag Tracking for Zarik"] = {
126438,
},
["Evocazione: Kor'ik"] = {
126439,
},
["Dread Wastes - Despawn All Summons & Update Auras"] = {
126446,
},
["Hesik Tracking Cleared"] = {
126447,
},
["Soffio del Principe Nero"] = {
126448,
126716,
131808,
131809,
136204,
136205,
136206,
},
["Soffocamento Rivolta"] = {
126455,
},
["Antinebbia"] = {
126457,
452657,
},
["Orotron 4000"] = {
126459,
127129,
},
["Rivolta dei Pandaren"] = {
126460,
},
["Incudine Termica"] = {
126462,
127131,
},
["Evocazione: Hisek (Versione 2)"] = {
126464,
},
["Trappola Spiritica"] = {
126466,
126485,
126486,
126510,
244322,
244323,
1287156,
},
["Energizzazione Mana"] = {
126467,
},
["Price of Progress - Item - Proc Mana Energize"] = {
126468,
},
["Oppressione del Debole"] = {
126471,
126479,
},
["Predazione"] = {
126473,
126476,
151171,
171161,
175673,
179185,
181399,
190809,
190810,
190811,
203719,
299843,
345071,
408738,
410251,
415678,
415679,
415680,
415681,
415682,
415683,
415684,
415685,
439757,
447061,
447066,
447068,
447076,
447085,
447091,
447111,
447140,
447207,
447208,
447231,
449121,
452956,
452957,
452958,
452959,
452960,
452961,
452962,
454516,
454517,
454518,
455191,
459932,
459936,
465050,
465774,
1218106,
1282123,
},
["Intelletto Affinato"] = {
126478,
},
["Vedere la Verità"] = {
126481,
},
["Item - Attacks Proc Haste"] = {
126482,
165821,
},
["Pagine Scombinate dal Vento"] = {
126483,
},
["Acciaio Lampeggiante"] = {
126484,
245998,
1276630,
},
["Theramore Embers Bunny Visual"] = {
126488,
},
["Item - Attack Crits Proc Agi"] = {
126490,
250075,
},
["Visuale Corda"] = {
126493,
169304,
191279,
191283,
},
["Rimozione Corruzione della Guerra"] = {
126505,
},
["Corruption Within Clean Up (Despawn Zarik)"] = {
126506,
},
["Razzo Kyparium Scarico"] = {
126507,
127138,
},
["Giramondo Geosincronizzato"] = {
126508,
127139,
},
["Carica del Kunchong"] = {
126512,
126515,
126517,
126518,
126560,
},
["Bilanciamento"] = {
126513,
},
["Item - Attacks Proc Crit"] = {
126516,
},
["Lezioni del Maestro Oscuro"] = {
126519,
250047,
},
["Gocciolio Velenoso"] = {
126523,
126527,
126529,
126574,
259146,
},
["Sha Fight 03 MASTER"] = {
126530,
},
["Avanzi Perpetui"] = {
126546,
126547,
},
["Sha Birth 03"] = {
126548,
},
["Evocazione: Spirito dell'Odio"] = {
126549,
126550,
},
["Utilizzo Corda"] = {
126553,
},
["Prontezza"] = {
126554,
143914,
145955,
146019,
146025,
389865,
},
["Campana del Vento degli Yaungol"] = {
126555,
},
["Carica degli Yaungol"] = {
126558,
},
["Chele Furiose"] = {
126561,
127601,
},
["Trasformazione di Garrosh"] = {
126562,
},
["Trasformazione di Varian"] = {
126564,
},
["Rimozione Campana del Vento degli Yaungol"] = {
126565,
},
["Evocazione: Pietra dell'Elmion Arcano"] = {
126566,
126589,
161986,
296255,
},
["Evocazione: Pietra dell'Elmion Ardente"] = {
126569,
126587,
},
["Evocazione: Pietra dell'Elmion Gelido"] = {
126570,
126586,
},
["Al fuoco!"] = {
126573,
},
["Evocazione: Pozza di Fiamme"] = {
126575,
},
["Braciere"] = {
126576,
269353,
},
["Acume Interiore"] = {
126577,
},
["Evocazione: Pietra dell'Elmion"] = {
126578,
},
["Item - Periodics Proc Int"] = {
126579,
},
["Colpo Paralizzante"] = {
126580,
166766,
338637,
338973,
395449,
395458,
395460,
},
["Freccia di Fuoco Infernale"] = {
126581,
},
["Vigore Incrollabile"] = {
126582,
},
["Ragnatele Appiccicose"] = {
126584,
434096,
436072,
436073,
436075,
439780,
},
["Segreti Arcani"] = {
126588,
},
["Item - Heals Proc Int"] = {
126590,
146315,
146321,
148912,
},
["Flagquest Hatred Kill"] = {
126592,
},
["Fendente di Precisione"] = {
126596,
},
["Statuetta di Giada: Signore della Guerra"] = {
126597,
},
["Marchio dei Traditori"] = {
126598,
},
["Carica della Spada"] = {
126601,
},
["Bocciolo"] = {
126605,
},
["Pergamena degli Antenati Onorati"] = {
126606,
},
["Quest - Townlong Steppes - Summon N Shado-Pan Trainee"] = {
126607,
},
["Quest - Townlong Steppes - Summon C Shado-Pan Trainee"] = {
126609,
},
["Pellepungente"] = {
126615,
},
["Salta Via"] = {
126617,
},
["Rotazione degli Zampatonante"] = {
126619,
126620,
},
["Abilità di Combattimento"] = {
126623,
},
["Quest - Townlong Steppes - Summon S Shado-Pan Trainee"] = {
126624,
},
["Esplosione d'Odio"] = {
126628,
},
["Turbine di Rabbia"] = {
126632,
126633,
},
["Cheliceri Veleniferi"] = {
126634,
126636,
129462,
},
["Summon Event Bunny 01"] = {
126635,
},
["Summon Event Bunny 02"] = {
126637,
},
["Summon Event Bunny 03"] = {
126638,
},
["Item - Heals Proc Versatility"] = {
126641,
},
["Cosmetic Flame"] = {
126642,
126645,
},
["Scoppio Carro da Guerra"] = {
126643,
},
["Item - Hits Proc Dodge"] = {
126647,
},
["Attacchi Implacabili"] = {
126649,
},
["Item - Hits Proc Critical Strike"] = {
126650,
},
["Trigger Hisek Farewell"] = {
126651,
},
["Richiamo Brulicatori"] = {
126652,
},
["Cosmetic Visual"] = {
126653,
138274,
138275,
154273,
266070,
311345,
435564,
435572,
435583,
1225828,
},
["Torcia della Forza"] = {
126656,
},
["Alacrità"] = {
126657,
193538,
193539,
318892,
339992,
374267,
1231608,
},
["Item - Hits Proc Haste"] = {
126658,
146295,
},
["Celerità di Parola"] = {
126659,
},
["Item - Spell Hits Proc Haste"] = {
126660,
138704,
},
["Warrior Charge Drop Fire Periodic"] = {
126661,
},
["Creazione Cristallo Echeggiante"] = {
126662,
},
["Sputo Velenoso"] = {
126669,
258945,
270479,
272699,
277201,
377335,
438618,
1249712,
1250640,
1256518,
1268707,
1268804,
1300393,
},
["Evocazione: Irathion A"] = {
126670,
135794,
135805,
},
["Evocazione: Irathion O"] = {
126671,
135795,
135806,
},
["Summon Correct Scene"] = {
126672,
173154,
},
["Evocazione: Tong"] = {
126673,
135793,
135803,
147322,
},
["Summon Main FX Bunny"] = {
126674,
126715,
},
["Pellespinosa"] = {
126675,
},
["Summon Rock FX Bunny"] = {
126676,
},
["Evocazione: Bandiera A"] = {
126677,
},
["Evocazione: Bandiera O"] = {
126678,
},
["Tong Holding a Tray"] = {
126680,
},
["Tong Holding Wrathion's Cup"] = {
126682,
},
["Wrathion Holds His Drink"] = {
126685,
},
["Globe FX Pre-Explosion"] = {
126686,
},
["Globe FX Spell 02"] = {
126688,
},
["Globe FX Spell Explosion"] = {
126689,
},
["Globe FX Rock Spell 01"] = {
126691,
},
["Globe FX Rock Spell 02"] = {
126692,
},
["Misc Event Spell 01"] = {
126693,
126711,
},
["Teeny Tiny Fel Meteors Visual"] = {
126694,
},
["Kill Credit and Cleanup"] = {
126698,
135792,
135802,
167842,
169319,
169472,
169746,
170199,
170590,
170610,
180336,
186593,
186787,
},
["Incantamento Serpe"] = {
126709,
},
["Kill Chat Bunny"] = {
126710,
},
["Quest Complete Trigger"] = {
126712,
135808,
},
["Finale Spell Effects Scene"] = {
126713,
},
["Raggio di Irathion"] = {
126717,
},
["Power Spell FX"] = {
126718,
186630,
},
["Wisdom Spell FX"] = {
126719,
},
["Dardo della Paura"] = {
126720,
},
["Spell FX State 01"] = {
126721,
},
["Spell FX State 02"] = {
126722,
},
["Wrathion's Spellcast"] = {
126723,
},
["Speaking with Wrathion"] = {
126724,
},
["Soffio di Fuoco di Irathion"] = {
126725,
},
["Cleanup and Kill Credit"] = {
126726,
},
["Trasformazione Irathion"] = {
126729,
190882,
372334,
373043,
373342,
373397,
373399,
373400,
},
["Rapidità della Natura"] = {
126730,
127316,
132158,
378081,
448898,
},
["Stendardo dei Saurok"] = {
126732,
},
["Forma del Vuoto"] = {
126733,
126738,
156955,
163715,
185916,
194249,
218413,
227386,
228260,
228264,
250844,
253253,
259404,
266301,
268305,
275135,
277605,
284508,
296549,
318538,
427168,
435080,
1223398,
1228072,
1235796,
1241877,
1244537,
},
["Connessioni Sinaptiche"] = {
126734,
},
["Presenza Rassicurante"] = {
126735,
},
["Rassicurato"] = {
126736,
},
["Detonazione Bombe"] = {
126737,
},
["Presenza Protettiva"] = {
126740,
},
["Esplosione Velenosa"] = {
126742,
131979,
146606,
216510,
224459,
396475,
},
["Glifo - Amici dell'Ombra"] = {
126745,
126800,
},
["Stoccata"] = {
126747,
131978,
186474,
189263,
277575,
337625,
355558,
},
["Marchio dei Klaxxi"] = {
126749,
},
["Sciame Fatato"] = {
126753,
209749,
},
["Pozza di Fiamme"] = {
126754,
},
["Tunnel Spaziotemporali: Pandaria"] = {
126755,
},
["Teleport (DNT)"] = {
126756,
126757,
126758,
126759,
126760,
126761,
126762,
126763,
126764,
126765,
126766,
126767,
126768,
126769,
126770,
126771,
126772,
126773,
126774,
126775,
126776,
126777,
126778,
126779,
126780,
126781,
126782,
126783,
126784,
126785,
169523,
169524,
169525,
169526,
169527,
169528,
169529,
169530,
169531,
169532,
169533,
169534,
169535,
169536,
169537,
169538,
169539,
169540,
169541,
169542,
169543,
169544,
169545,
169546,
169547,
169548,
169549,
169550,
169551,
169552,
169553,
169554,
169555,
169556,
169557,
169558,
169559,
169560,
169561,
169562,
284418,
288148,
288167,
289663,
289673,
289675,
301138,
305891,
312548,
319030,
322082,
342656,
346954,
346956,
351058,
351409,
352737,
354526,
357227,
359330,
359956,
363274,
371236,
371237,
372178,
373674,
404214,
404265,
405938,
411438,
418635,
438699,
467714,
467715,
467721,
467723,
467725,
467731,
468499,
468862,
468928,
472421,
474359,
474484,
474524,
474525,
474633,
474729,
1213243,
1213244,
1213340,
1213341,
1213653,
1213655,
1213789,
1213945,
1213948,
1213987,
1215651,
1215652,
1215654,
1215655,
1215657,
1215658,
1215661,
1215663,
1215664,
1215666,
1215667,
1215669,
1215670,
1215671,
1219303,
1240328,
1240583,
1240899,
1247771,
1255969,
1259832,
1259834,
1260875,
1261031,
1261651,
1261809,
1261810,
1285465,
1285984,
1286164,
1286189,
1286192,
1288209,
},
["Fendente del Loto"] = {
126786,
},
["Lame del Consacrato"] = {
126787,
126843,
},
["Unto Dust Thou Shalt Return: Summon High Inquisitor Whitemane's Corpse Spell Focus"] = {
126789,
},
["Sputo dello Sha"] = {
126790,
126792,
130914,
},
["Unto Dust Thou Shalt Return: Summon High Inquisitor Whitemane's Soul Target"] = {
126791,
},
["Zampata di Pietra"] = {
126793,
},
["Deviazione degli Sra'thik"] = {
126794,
},
["Unto Dust Thou Shalt Return: Soul Missile"] = {
126795,
},
["The Glow"] = {
126796,
},
["Amici dell'Ombra"] = {
126797,
},
["Assalto Tagliente"] = {
126799,
136680,
338962,
338967,
},
["Unto Dust Thou Shalt Return: Summon Unquenchable"] = {
126802,
},
["Apertura Gabbia dei Kunchong"] = {
126803,
},
["Canto"] = {
126804,
245524,
257795,
282952,
332343,
347182,
347183,
358428,
358429,
1246327,
1266760,
1290303,
1331099,
},
["Cosmetic - Arcane Blast (No Log - Impact Only)"] = {
126807,
},
["Spezza Senno"] = {
126808,
},
["Volontà Debole"] = {
126809,
136822,
335190,
},
["Instakill Other"] = {
126810,
147153,
},
["Scena del Cancello"] = {
126811,
},
["Speed Limit Minimum 75%"] = {
126812,
},
["Volontà Spezzata"] = {
126813,
181702,
211020,
235891,
235946,
357160,
},
["Campo d'Indebolimento"] = {
126816,
407428,
},
["Statue Frozen Slam Prep"] = {
126817,
139778,
288983,
},
["Ululato Assordante"] = {
126818,
214431,
296523,
318995,
},
["Frantumazione di Giada"] = {
126822,
},
["Richiamo Supporto Aereo"] = {
126823,
},
["Dissonanza Sonica"] = {
126825,
},
["Unto Dust Thou Shalt Return: Summon Hand of Providence"] = {
126832,
},
["Create Statue Smash Area Trigger"] = {
126836,
140171,
},
["Invia Tutto!"] = {
126838,
},
["Risonanza dei Klaxxi"] = {
126841,
},
["Ambralgesico"] = {
126842,
276888,
},
["Danza del Loto"] = {
126844,
126847,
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
["Torcia di Bataar"] = {
126860,
126897,
126898,
126899,
},
["Evocazione: Ren Lingua Calda"] = {
126861,
},
["Orange Achievement"] = {
126863,
},
["Rimozione Terra Bruciata"] = {
126868,
},
["Ectoferro Ripiegato"] = {
126869,
},
["Incremento di Velocità!"] = {
126870,
},
["Create Speed Boost Area Trigger"] = {
126871,
},
["Mina di Feromoni"] = {
126873,
126875,
},
["Disinnesco Ardito"] = {
126874,
126878,
},
["Sparkles, etc."] = {
126879,
130213,
},
["Forza di Granito"] = {
126880,
},
["Vigore del Re del Tuono"] = {
126881,
126883,
},
["Drone Taunt"] = {
126882,
},
["Drone Cleanup"] = {
126884,
},
["Miniserpe Volante Meccanica"] = {
126885,
127135,
},
["Squarcio Laterale"] = {
126887,
},
["Spezzatore d'Ali"] = {
126889,
},
["Antichi Insegnamenti del Monastero"] = {
126890,
337172,
347553,
347572,
},
["Pellegrinaggio Zen"] = {
126892,
126895,
126896,
194004,
194011,
200617,
239211,
293866,
},
["Zen Pilgrimage/Death Gate/Moonglade Storage Aura I"] = {
126893,
},
["I Can Have An Icon"] = {
126900,
},
["Squartamento Mortale"] = {
126901,
},
["Carica Distruttiva"] = {
126905,
126906,
},
["Furia delle Ombre"] = {
126911,
126914,
126916,
224529,
224530,
},
["Richiamo del Fulmine"] = {
126913,
126915,
126917,
224523,
224524,
299392,
377124,
377126,
377130,
1275866,
1293650,
1293651,
1293652,
},
["Aculeo Mentale"] = {
126919,
145550,
154415,
157043,
171852,
175812,
194519,
194527,
201038,
201039,
204028,
235825,
},
["Scudo di Anime"] = {
126920,
},
["Difesa della Guardia dello Sciame"] = {
126926,
},
["Grazia dell'Usignolo"] = {
126927,
},
["Carapace"] = {
126928,
},
["Canzone della Gru"] = {
126929,
126931,
},
["Imballaggio Manufatto Restaurato"] = {
126935,
196451,
196452,
},
["Magia Recuperata"] = {
126936,
126940,
},
["Raffica d'Ambra"] = {
126937,
126938,
126939,
126941,
},
["Taran Zhu Challenge Mode Credit"] = {
126942,
},
["Assalti Letali"] = {
126946,
126947,
310712,
311166,
311167,
311177,
311192,
311197,
311198,
311201,
},
["Strife+Peril Challenge Mode Credit"] = {
126948,
},
["Trial of the King Challenge Mode Credit"] = {
126952,
},
["Magnetite del Ramingo della Sapienza"] = {
126956,
126993,
},
["Mappa del Ramingo della Sapienza"] = {
126957,
126992,
},
["Tocco di Nalak'sha"] = {
126958,
126966,
},
["Corde di Rete"] = {
126964,
},
["Dono del Potere"] = {
126967,
126972,
126974,
212718,
1266972,
1279740,
1279753,
1290972,
1290973,
},
["Lamplighter Aura"] = {
126968,
126986,
},
["Furia del Custode"] = {
126970,
},
["Giada Liquida"] = {
126975,
126976,
},
["Ricostruzione Potenziata"] = {
126978,
126980,
},
["Ricostruzione Incompleta"] = {
126979,
},
["Birra di Ella"] = {
126987,
127141,
},
["Gru di Origami"] = {
126988,
126990,
130918,
},
["Rana di Origami"] = {
126989,
126991,
130957,
},
["Trasporto Lanterna della Festa"] = {
126998,
126999,
131104,
},
["Lancio Lanterna della Festa"] = {
127000,
},
["Visibilità Vortice"] = {
127005,
},
["Aquilone di Yu'lon"] = {
127006,
127007,
},
["Aquilone di Chi-Ji"] = {
127008,
127009,
},
["Iscrizione del Corno di Yak"] = {
127012,
127019,
},
["Iscrizione della Gru Selvaggia"] = {
127013,
127018,
},
["Iscrizione dell'Artiglio della Tigre"] = {
127014,
127017,
},
["Iscrizione della Zanna della Tigre"] = {
127015,
127016,
},
["Cesto di Cibo Pieno"] = {
127025,
127026,
127027,
127028,
127029,
127030,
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
127041,
127042,
127043,
127044,
127045,
127046,
127047,
127049,
127050,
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
127061,
127062,
127063,
127064,
127065,
127066,
127067,
140087,
},
["Sacchetto d'Ingredienti"] = {
127068,
},
["Apertura Sacchetto con Pesca dei Pandaren"] = {
127070,
},
["Apertura Sacchetto con Pepe Nero"] = {
127071,
},
["Apertura Sacchetto con Farina di Riso"] = {
127072,
},
["Apertura Sacchetto con Carne Macinata"] = {
127073,
},
["Apertura Sacchetto con Costato di Tigre"] = {
127074,
},
["Apertura Sacchetto con Carne di Mushan"] = {
127075,
},
["Apertura Sacchetto con Carne di Tartaruga Cruda"] = {
127076,
},
["Apertura Sacchetto con Carne di Granchio Cruda"] = {
127077,
},
["Apertura Sacchetto con Petto di Uccello Selvatico"] = {
127078,
},
["Apertura Sacchetto con Cavolo Verde"] = {
127079,
},
["Apertura Sacchetto con Carota Croccosuccosa"] = {
127080,
},
["Apertura Sacchetto con Zucca dei Mogu"] = {
127081,
},
["Apertura Sacchetto con Scalogno"] = {
127082,
},
["Apertura Sacchetto con Porro Rosso"] = {
127083,
},
["Apertura Sacchetto con Ginseng"] = {
127084,
},
["Apertura Sacchetto con Stregobacche"] = {
127085,
},
["Apertura Sacchetto con Zucchino di Giada"] = {
127086,
},
["Apertura Sacchetto con Melone Striato"] = {
127087,
},
["Apertura Sacchetto con Rapa"] = {
127088,
},
["Apertura Sacchetto con Rapa Bianca"] = {
127089,
},
["Apertura Sacchetto con Riso"] = {
127090,
},
["Apertura Sacchetto con Latte di Yak"] = {
127091,
},
["Apertura Sacchetto con Salsa di Soia Centenaria"] = {
127092,
},
["Apertura Sacchetto con Spaghetti Istantanei"] = {
127093,
},
["Apertura Sacchetto con Dipnoo di Giada"] = {
127094,
},
["Apertura Sacchetto con Gambero Mantide Gigante"] = {
127095,
},
["Apertura Sacchetto con Salmone Imperiale"] = {
127096,
},
["Apertura Sacchetto con Panciarossa Orientale"] = {
127097,
},
["Apertura Sacchetto con Gurami Tigrato"] = {
127098,
},
["Apertura Sacchetto con Danio"] = {
127099,
},
["Apertura Sacchetto con Polpo di Scogliera"] = {
127100,
},
["Apertura Sacchetto con Pesce Spatola di Krasarang"] = {
127101,
},
["Apertura Sacchetto con Carpa Dorata"] = {
127102,
},
["Apertura Sacchetto con Punta di Petto Tenera"] = {
127103,
},
["Apertura Sacchetto con Lombata"] = {
127104,
},
["Apertura Sacchetto con Pesce Scorpione"] = {
127105,
},
["Apertura Sacchetto con Carne di Mordichela"] = {
127106,
},
["Apertura Sacchetto con Funghi Chiodini"] = {
127107,
},
["Apertura Sacchetto con Pupa di Baco da Seta"] = {
127108,
},
["Apertura Sacchetto con Fagioli Rossi"] = {
127109,
},
["Apertura Sacchetto con Uovo di Fattoria"] = {
127110,
},
["Viti di Ectoferro"] = {
127113,
},
["Polvere da Sparo Altamente Esplosiva"] = {
127114,
},
["Armatura Retinale Leggera"] = {
127117,
},
["Armatura Retinale Agile"] = {
127118,
},
["Armatura Retinale Mimetica"] = {
127119,
},
["Armatura Retinale Mortale"] = {
127120,
},
["Armatura Retinale Energizzata"] = {
127121,
},
["Armatura Retinale Specializzata"] = {
127122,
},
["Armatura Retinale Rinforzata"] = {
127123,
},
["Visori Antinebbia"] = {
127130,
},
["Generatore di Tunnel Spaziotemporali: Pandaria"] = {
127132,
},
["Minidrago di Ectoferro"] = {
127134,
},
["Archibugio di Precisione di Trillio"] = {
127137,
},
["Barile del Mastro Birraio Onorario"] = {
127145,
305690,
},
["Esercizi per Prendilo!"] = {
127152,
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
["Disorientamento"] = {
127159,
156266,
},
["Teleport Out Of Pool"] = {
127160,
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
["Reputazione Antica Cassa di Guo-Lai"] = {
127172,
},
["Apertura Antica Cassa di Guo-Lai"] = {
127173,
},
["Gru Cavalcabile Azzurra"] = {
127174,
},
["Ho una Bomba!"] = {
127175,
127226,
127231,
127232,
127235,
127242,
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
["Assalto Devastante"] = {
127189,
158664,
160102,
230438,
258155,
296976,
319380,
335308,
355063,
},
["Ricordo di Ser Torello"] = {
127196,
127205,
127206,
127207,
129571,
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
["Attivazione Colpo Fatale"] = {
127234,
},
["[PH] Mogu Pain Barrier"] = {
127237,
},
["Kidnapped Puppy Cosmetic"] = {
127238,
127239,
127240,
127241,
},
["Evocazione: Guerriero di Terracotta"] = {
127247,
},
["Antica Conoscenza"] = {
127250,
221646,
221648,
},
["Vortice di Fulmini"] = {
127251,
189063,
},
["Spazzata di Fulmini"] = {
127253,
},
["Rombo di Tuono"] = {
127254,
161877,
161878,
161879,
161881,
312737,
312742,
312744,
313750,
313753,
313755,
384318,
397364,
},
["Schianto di Giada"] = {
127258,
},
["Urto di Giada"] = {
127259,
},
["Legapietra"] = {
127261,
236514,
},
["Attacchi di Dolore"] = {
127262,
},
["Antico Rituale"] = {
127263,
129861,
334280,
341387,
},
["Dolore"] = {
127264,
185244,
187724,
249194,
251810,
350766,
417784,
},
["Evocazione: Turbine di Lame"] = {
127265,
},
["Frenesia Perpetua"] = {
127269,
},
["Terapia Fulminante"] = {
127270,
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
["Marchiato per l'Esecuzione"] = {
127275,
1263355,
},
["[PH] Mogu Pain Barrier Periodic"] = {
127277,
},
["Gerride Dorato"] = {
127278,
},
["Pick Shock Therapy Target"] = {
127279,
},
["Morso dei Linguavile"] = {
127280,
},
["Magia Trafugata"] = {
127281,
},
["Liberazione Tornado"] = {
127282,
},
["Frenesia della Tempesta"] = {
127283,
399052,
399053,
462695,
},
["Crescita Simbiotica"] = {
127284,
129712,
129713,
129714,
129715,
129716,
129717,
129718,
129719,
129720,
129721,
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
["Goccia"] = {
127291,
},
["Vista Acquatica"] = {
127292,
196963,
},
["Testuggine Draconica Maestosa Verde"] = {
127293,
},
["Folgore del Ramingo della Sapienza"] = {
127294,
},
["Testuggine Draconica Maestosa Nera"] = {
127295,
},
["Spawn Flash 1"] = {
127296,
},
["Spawn Flash 2"] = {
127297,
},
["Spawn Flash 3"] = {
127298,
},
["Vigore Inarrestabile"] = {
127299,
},
["RP Event Spell 04"] = {
127300,
},
["RP Event Spell 05"] = {
127301,
},
["Testuggine Draconica Maestosa Blu"] = {
127302,
},
["Focus State Cosmetic - Initial Inactive State"] = {
127303,
},
["Focus State Cosmetic - Damaged State"] = {
127304,
},
["Focus State Cosmetic - Activate State"] = {
127305,
},
["Focus State Cosmetic"] = {
127306,
127307,
},
["Testuggine Draconica Maestosa Bruna"] = {
127308,
},
["Monile Trafugato"] = {
127309,
127312,
127317,
},
["Testuggine Draconica Maestosa Viola"] = {
127310,
},
["Evocazione: Esploratore da Guerra di Salyis"] = {
127311,
},
["Urlo di Guerra di Salyis"] = {
127313,
129867,
129868,
},
["Visuale Immagine"] = {
127315,
129803,
},
["Brezza Gentile"] = {
127318,
129659,
185224,
185227,
},
["Spirito della Valle"] = {
127319,
},
["Banana Magica"] = {
127320,
129618,
129620,
},
["Offerta di Pace"] = {
127322,
},
["Bagnante"] = {
127323,
130157,
130158,
},
["Evocazione: Wikky l'Aiutante"] = {
127325,
130195,
},
["Evocazione: Ragnetti Morsofervido"] = {
127326,
},
["Trigger Scenario Achievement 01"] = {
127327,
},
["Ondata di Dolore"] = {
127332,
363539,
1248191,
},
["Evocazione: Ondata di Dolore"] = {
127334,
},
["Scoppio dello Sha"] = {
127335,
127707,
128017,
128200,
131532,
131580,
131584,
},
["Vortice dello Sha"] = {
127336,
146024,
146029,
146034,
146037,
149142,
149220,
149221,
},
["Schianto dello Sha"] = {
127337,
134829,
134831,
},
["Vestigia d'Odio Risvegliato"] = {
127338,
},
["Sha della Lancia"] = {
127339,
},
["Anomalia Catastrofica"] = {
127341,
132256,
},
["Pozza di Bile"] = {
127343,
156351,
156352,
156355,
156356,
157537,
1277043,
1277045,
1277049,
},
["Rete di Sicurezza"] = {
127345,
127346,
127347,
127348,
174945,
203801,
203805,
203806,
246002,
246003,
246004,
246321,
255772,
256532,
320568,
321206,
329584,
334613,
343472,
},
["Nebbie Velenose"] = {
127349,
127350,
146996,
},
["Mi Ritorni in Mente"] = {
127351,
127355,
127811,
127822,
},
["Difesa a Falange"] = {
127352,
274834,
},
["Pergamena Esplosiva"] = {
127353,
127371,
127381,
},
["Pietra del Gerride"] = {
127354,
},
["Buoni o Cattivi"] = {
127356,
127357,
127358,
127359,
127859,
127860,
127861,
},
["Vigore del Terrore"] = {
127360,
},
["Tentacoli Ghermitori d'Energia"] = {
127362,
127364,
127366,
127367,
127369,
129724,
},
["Doccia Curativa"] = {
127363,
},
["Saggezza del Terrore"] = {
127365,
},
["Rapidità del Terrore"] = {
127368,
128282,
128803,
},
["Calma e Sangue Freddo"] = {
127370,
},
["Siero Instabile"] = {
127372,
127373,
127767,
170308,
170320,
170336,
446342,
452816,
},
["Salto dalla Rampa"] = {
127374,
},
["Vado al Massimo"] = {
127375,
127376,
},
["Quadro su Commissione"] = {
127378,
128924,
},
["Qualcosa di Grande"] = {
127379,
127794,
127795,
131324,
},
["Mi Fido di Te"] = {
127380,
127382,
129041,
129044,
129045,
129050,
129051,
129052,
129053,
129054,
129069,
129070,
},
["Pick Someone to Heal"] = {
127383,
},
["Pergamena Potenziante"] = {
127384,
127392,
},
["Area dell'Anello della Sopravvivenza: Lame"] = {
127385,
},
["Cronometro dell'Anello della Sopravvivenza: Lame"] = {
127386,
},
["Survival Ring Blades Success Credit"] = {
127387,
},
["Survival Ring Thunder Area"] = {
127388,
},
["Survival Ring Thunder Power Bar"] = {
127389,
},
["Survival Ring Thunder Success Credit"] = {
127390,
},
["Disco di Giada Inciso"] = {
127391,
128925,
},
["Lame Torcenti"] = {
127393,
127693,
127694,
},
["Palla Salterella"] = {
127394,
127696,
},
["Esplosivo degli Shandaren"] = {
127396,
},
["Fascio di Bombe a Miccia Lunga"] = {
127397,
127851,
},
["Rottura Gabbia dei Mantid"] = {
127400,
},
["Gabbia dei Mantid Rotta"] = {
127402,
},
["Lancia Dorata"] = {
127404,
},
["Keg Runner Achievement"] = {
127406,
},
["Spill No Evil Achievement"] = {
127407,
},
["Esplosivi Improvvisati"] = {
127408,
264955,
264970,
468988,
},
["Lancia di Fuoco"] = {
127409,
},
["Don't Shake the Keg Achievement"] = {
127410,
},
["Pacco da Sei Imprese"] = {
127411,
},
["Richiamo Primordiale"] = {
127414,
},
["Breccia"] = {
127417,
127418,
127419,
127420,
127421,
203952,
203954,
274570,
274571,
319818,
362200,
390362,
},
["Aura dell'Assalto Furioso"] = {
127423,
},
["Trappola a Freccia"] = {
127426,
127473,
127478,
220147,
298295,
298297,
},
["Calcio nello Stinco"] = {
127434,
332394,
},
["Furtivo"] = {
127438,
128434,
371492,
405756,
1238098,
},
["Tracce di Basilisco"] = {
127439,
127440,
},
["Tracce del Gerride"] = {
127441,
127442,
},
["Tracce Camminatore della Palude"] = {
127443,
127444,
},
["Tracce di Gru"] = {
127445,
127446,
},
["Tracce di Porcospino"] = {
127448,
127449,
},
["Tracce di Quilen"] = {
127451,
127452,
},
["Tracce di Caprone"] = {
127454,
127455,
},
["Tracce di Testuggine Draconica"] = {
127458,
127459,
},
["Tracce della Tigre Bianca"] = {
127460,
127461,
},
["Forza di Giada"] = {
127462,
},
["Evocazione: Martar"] = {
127464,
},
["Solidificazione Gelida"] = {
127465,
},
["Antica Magia"] = {
127466,
},
["Odio Irrefrenabile"] = {
127474,
},
["Inchiostro Rosso Sangue"] = {
127475,
128926,
},
["Lame Turbinanti del Sovrano"] = {
127476,
127477,
},
["Monumento con Dedica"] = {
127481,
128928,
},
["Torturamente"] = {
127483,
},
["Sottomissione alle Ombre"] = {
127484,
},
["Potenziamento d'Ombra"] = {
127485,
127486,
170579,
},
["Pioggia d'Ombra"] = {
127487,
127488,
},
["Presenza di Comando"] = {
127489,
127490,
127491,
},
["Eco di Zor'lok"] = {
127496,
127541,
127542,
127543,
127544,
130297,
130298,
136208,
},
["Corazza di Kyparite"] = {
127500,
},
["Quest - Kun-Lai Summit - Despawn Farmhands"] = {
127501,
132964,
},
["Trasformazione Uomo Invisibile"] = {
127503,
152821,
187027,
195056,
207185,
225199,
290274,
291066,
445839,
},
["Granata Sperimentale di Korven"] = {
127506,
},
["Duello all'Arma Bianca"] = {
127509,
127510,
},
["Trasformazione Esercito"] = {
127517,
},
["Banana Boat"] = {
127520,
127523,
},
["Trasformazione Ghoul Spinoso"] = {
127525,
},
["Trasformazione Super Zombi"] = {
127526,
},
["Trasformazione Scheletro"] = {
127527,
147157,
},
["Trasformazione Scheletro di Nordania"] = {
127528,
},
["Sedile Passeggero dello Yak B"] = {
127532,
},
["Trasformazione Bestia di Carne"] = {
127533,
},
["Lightning Trap Barker (TEST)"] = {
127537,
},
["Sedile Passeggero dello Yak A"] = {
127539,
},
["Munificenza"] = {
127549,
},
["Fato Condiviso"] = {
127557,
179907,
179908,
179909,
179910,
179914,
179924,
181085,
185053,
187859,
387467,
387471,
387477,
449704,
450591,
450593,
450630,
},
["Bananosità"] = {
127559,
},
["Assalti Frenetici"] = {
127560,
127561,
140148,
150380,
150382,
173897,
235926,
235928,
258398,
294029,
1217377,
},
["Mogu Runes (Pitch Forward 120) DNT"] = {
127566,
},
["Mogu Runes (Pitch Forward 180) DNT"] = {
127567,
},
["Riflettente"] = {
127569,
},
["Sussurro degli Spiriti"] = {
127570,
177592,
},
["Karma"] = {
127572,
},
["Item - Healing Proc Spellpower"] = {
127573,
},
["Perfezione"] = {
127575,
},
["Fumo Separatore"] = {
127576,
},
["Ultima Parola"] = {
127577,
144370,
199683,
199816,
215776,
263716,
319286,
},
["Famiglio Gru"] = {
127579,
},
["Famiglio - Porcospino"] = {
127580,
},
["Famiglio - Gerride"] = {
127581,
},
["Famiglio - Quilen"] = {
127582,
},
["Famiglio Caprone"] = {
127583,
},
["Famiglio Basilisco"] = {
127584,
},
["Suicidio dello Sha"] = {
127585,
},
["Difesa Critica"] = {
127586,
127587,
325070,
325374,
325601,
325612,
325613,
1240533,
},
["Disturbo Bulbo Sporamorta"] = {
127588,
},
["Visuale Sha della Rabbia"] = {
127589,
127592,
456206,
456207,
},
["Apertura Bulbo Sporamorta"] = {
127593,
},
["Corda Destra"] = {
127594,
},
["Mod Scale 95-120%"] = {
127595,
127596,
},
["Ancestral Brewmaster Cosmetic (Male Pandaren)"] = {
127600,
},
["Freeze Battle Helm"] = {
127602,
},
["Only Hover Idle [DNT]"] = {
127603,
},
["Activate Mogu Runes [DNT]"] = {
127605,
},
["Bulbo Sporamorta"] = {
127606,
},
["Scudo degli Shao-Tien"] = {
127607,
},
["Gear Icon"] = {
127610,
},
["Horde Hub Swap Cancel"] = {
127613,
},
["Horde Hub Swap Complete"] = {
127614,
},
["Alive Aura - Refresh (DNT)"] = {
127615,
},
["Dead Aura - Refresh (DNT)"] = {
127616,
},
["Bulbo Sporamorta: Evocazione Sha"] = {
127617,
},
["Deterioramento"] = {
127619,
145999,
185057,
241549,
243387,
313032,
313038,
1226272,
},
["Red Mogu Rune Statue Activation Marker"] = {
127624,
},
["Forcecast See Totems"] = {
127633,
},
["Schiavista d'Anime"] = {
127640,
},
["Base d'Ambra Infranta"] = {
127641,
128831,
},
["Reversecast Soul Fuse Missile"] = {
127644,
},
["Debolezza d'Ambra"] = {
127646,
},
["Ritardo Temporizzatore"] = {
127651,
127656,
},
["Emersione dello Sha"] = {
127653,
},
["Ritardo dell'Odio"] = {
127660,
127661,
},
["Sguardo dell'Assassino"] = {
127662,
},
["Fumo Rosso di Wu Kao"] = {
127664,
},
["Fumo Evasivo di Wu Kao"] = {
127669,
},
["Forcecast Timer Delay"] = {
127670,
127671,
},
["Summon He Softfoot"] = {
127673,
},
["Cage Capture Blackout Aura"] = {
127675,
128310,
},
["Forcecast Blackout"] = {
127677,
},
["Create Statue Aggro Area Trigger"] = {
127686,
},
["Summon Sha Precast Camera Shake"] = {
127689,
},
["Create Twirling Blade Area Trigger"] = {
127695,
},
["Tanking Proc Trinket"] = {
127697,
},
["Odio Ritardato"] = {
127698,
},
["Frost Visual"] = {
127700,
215533,
},
["Soffio dell'Odio"] = {
127706,
},
["Terracotta Army Force Into Arena Spell"] = {
127708,
127712,
},
["Anguria Bomba"] = {
127721,
128519,
128520,
},
["Ricoperto di Anguria"] = {
127723,
},
["Cosmetic Lightning Spell"] = {
127732,
},
["Generic - 3 Sec. Dummy Aura (Self)"] = {
127736,
},
["Sfera Maledetta"] = {
127737,
127741,
},
["Puntura della Matriarca"] = {
127742,
},
["Cosmetic Breakdown Spell"] = {
127743,
},
["Evocazione: Scorpide"] = {
127745,
127747,
127748,
127749,
127750,
127751,
127752,
127753,
},
["Evocazione: Scorpidi Matriarca"] = {
127746,
},
["Ammaliamento Creatura"] = {
127757,
},
["Console Rotta"] = {
127760,
},
["Jump to Boss Fight Position [DNT]"] = {
127761,
},
["Achievement Spell"] = {
127762,
},
["Avvolto da Ragnatele"] = {
127763,
139496,
191989,
200738,
262122,
297857,
303603,
319262,
328314,
433809,
434003,
435420,
438349,
445742,
445744,
445765,
445766,
1252477,
},
["Generazione Energia Infinita"] = {
127764,
},
["Evocazione: Energia Infinita"] = {
127765,
},
["Potenziamento Kafa Cuor Contento"] = {
127770,
},
["Acclimatazione"] = {
127773,
373926,
},
["Visuale Nebbia"] = {
127774,
},
["Character Procedural Effect Bug"] = {
127775,
},
["Force Cast Target to General Trigger on Summoned Wu-Peng"] = {
127779,
},
["Spawn Flash 3 Periodic"] = {
127781,
},
["Cura del Festival di Birraluna"] = {
127782,
},
["Spawn Flash 2 Periodic"] = {
127783,
},
["Torta dei Grumyan"] = {
127784,
127843,
},
["Spawn Flash 1 Periodic"] = {
127785,
},
["Birra Estiva dei Birra Calda"] = {
127787,
127788,
127791,
127844,
128444,
},
["Barile Estivo dei Birra Calda"] = {
127789,
},
["Trasformazione Energia Infinita"] = {
127790,
},
["Rapa Dipinta d'Arancione"] = {
127792,
127821,
},
["Barile di Riserva di Birra Furiosa"] = {
127793,
},
["Salto di Ferro"] = {
127798,
},
["Jeremy's Animkit Bug"] = {
127799,
},
["Rapa da Allenamento"] = {
127800,
},
["Compostaggio"] = {
127801,
},
["Spruzzavernice Arancione"] = {
127803,
},
["Forma di Giada"] = {
127804,
},
["Elegon Spawn Cosmetic"] = {
127808,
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
["Summon Roll Club Vehicle, Great Wall"] = {
127817,
},
["Rapa Dipinta"] = {
127819,
127820,
128521,
128522,
},
["Risolutezza del Battipista"] = {
127825,
},
["Equipaggiamento Marmotta da Lancio"] = {
127826,
},
["Marmotta da Lancio"] = {
127829,
},
["Puntamento Marmotta"] = {
127831,
127832,
127849,
131259,
133300,
},
["Imbalsamazione"] = {
127833,
1312569,
},
["Gancio Sonico"] = {
127840,
127867,
127869,
},
["Revive Pets - Pet Heal Visual"] = {
127841,
},
["Psycho Mantid: Summon Lann"] = {
127845,
},
["Beneficio del Terrore"] = {
127846,
},
["Luce di Birra Calda"] = {
127848,
},
["Aura del Taumaturgo"] = {
127850,
},
["Hozu Party Hat 2"] = {
127852,
},
["Hozu Party Hat 3"] = {
127853,
},
["Hozu Party Hat 4"] = {
127854,
},
["Barile Calciabile"] = {
127863,
127864,
},
["Flying Kick Dummy"] = {
127866,
},
["Barile Instabile"] = {
127868,
187308,
187309,
196827,
288240,
463218,
463220,
463223,
1232751,
},
["Sputacchiera di Shushen"] = {
127871,
127874,
},
["Sensazione Deliziosa"] = {
127881,
},
["Zuppa Deliziosa"] = {
127882,
},
["Marmotta di Classe"] = {
127888,
},
["1001 Punture"] = {
127889,
},
["Preserved in Amber: Tik Dies"] = {
127892,
},
["Preserved in Amber: Phase Transition"] = {
127893,
},
["Aura Sonica"] = {
127898,
},
["Preserved in Amber: Kil'ruk Waken 01"] = {
127899,
},
["Break Amber"] = {
127900,
},
["Sguardo Rovente del Gug"] = {
127902,
127978,
127979,
127980,
127981,
127982,
127983,
127984,
127985,
127986,
127988,
127989,
127990,
127991,
127993,
128018,
128024,
128054,
},
["Sguardo Concentrato"] = {
127903,
127912,
127916,
127921,
127994,
127995,
127996,
127997,
127998,
127999,
128000,
128001,
128002,
128004,
128005,
128007,
128008,
128009,
139340,
139344,
139345,
139347,
139532,
198006,
204996,
321384,
336068,
418932,
},
["Shattered Amber State"] = {
127904,
},
["Preserved in Amber: Objective Effect"] = {
127906,
},
["Fosforescenza"] = {
127907,
127913,
},
["Voce dell'Imperatrice"] = {
127908,
},
["Lama Devastante"] = {
127909,
},
["Kil'ruk Visual State"] = {
127911,
},
["esplosione Animale: Ossa"] = {
127917,
},
["Seeking Father: Summon Ku-Yao"] = {
127918,
},
["esplosione Animale: Carne"] = {
127919,
},
["Esplosione Animale: Carne Sanguinosa"] = {
127920,
},
["Onda Concussiva"] = {
127922,
},
["Scorticamento"] = {
127934,
},
["Hunter Fireworks Red Streak (DND)"] = {
127936,
},
["Hunter Fireworks Roman Candle (DND)"] = {
127937,
},
["Hunter Fireworks Yellow Rose (DND)"] = {
127951,
},
["Corruzione di Jiao"] = {
127954,
},
["Gekkan Challenge Mode Credit"] = {
127958,
},
["Ritorno alla Guarnigione del Sole Calante"] = {
127960,
},
["Hunter Fireworks Blue Dots (DND)"] = {
127961,
},
["Summon Guide Cast"] = {
127964,
},
["Summon Guide Force Cast"] = {
127965,
},
["Imparare le regole"] = {
127966,
},
["Evocazione: Ku-Yao"] = {
127969,
},
["Mantid Cryochamber State"] = {
127970,
},
["Roll Course Start Blackout Aura"] = {
127971,
},
["Morso Sanguinante"] = {
127987,
128013,
},
["Frenesia Sanguinaria"] = {
127992,
128006,
147300,
149336,
185554,
209037,
265633,
378739,
407412,
1265063,
},
["Teletrasporto al Committente"] = {
128003,
},
["Presa!"] = {
128010,
},
["Salto del Buco"] = {
128019,
},
["Roll Course End Blackout Aura"] = {
128020,
},
["Squarcio del Terrore"] = {
128022,
276876,
1257920,
},
["Sussistenza Simbiotica"] = {
128023,
},
["Artiglio del Terrore"] = {
128026,
},
["Summon Dream Brew Bunny"] = {
128029,
},
["Assalto Imperiale"] = {
128031,
},
["Sputo di Resina"] = {
128032,
},
["Rinomina Vilimp"] = {
128036,
},
["Alliance Hub Swap Cancel"] = {
128037,
},
["Rinomina Signore del Vuoto"] = {
128038,
},
["Rinomina Shivarra"] = {
128039,
},
["Alliance Hub Swap Complete"] = {
128040,
},
["Rinomina Osservatore"] = {
128041,
},
["Rinomina Guardia dell'Ira"] = {
128042,
},
["Assalti Rapidi"] = {
128046,
128047,
333839,
383459,
},
["Create Gap Jump Area Trigger"] = {
128048,
},
["Nebbia Nera"] = {
128049,
},
["Forcecast Mouthwatering Brew"] = {
128060,
},
["Fango e Pantano"] = {
128061,
128063,
},
["Create Tar Pool Area Trigger"] = {
128062,
},
["Veleno Pungente"] = {
128064,
257892,
257893,
275836,
},
["Pozza di Pece!"] = {
128065,
},
["Preserved in Amber: Kil'ruk Waken 02"] = {
128068,
},
["The Klaxxi Council: Kil'ruk Taxi Ride Aura"] = {
128069,
},
["Bile del Terrore"] = {
128075,
128076,
},
["Ragnatela del Terrore"] = {
128079,
},
["Bomba di Prossimità Alchemica"] = {
128086,
},
["Mangiucchio Feroce"] = {
128087,
},
["Immune AoE"] = {
128095,
},
["Gas del Pantano"] = {
128101,
128102,
154612,
154613,
154615,
},
["Tossina Velenosa"] = {
128103,
},
["Grido dei Cieli"] = {
128105,
},
["Sollevamento Terrestre"] = {
128107,
128116,
128117,
128121,
128125,
171923,
376343,
376484,
376487,
},
["Sferzatore delle Paludi"] = {
128108,
},
["Spazzata di Testa"] = {
128114,
},
["Carica del Mushan"] = {
128118,
128119,
},
["Sintonizzazione Sonica"] = {
128120,
},
["Alterazioni Chirurgiche"] = {
128122,
129023,
129027,
},
["Bersaglio Sollevamento Terrestre"] = {
128126,
128127,
},
["Sussurri Sonici"] = {
128133,
},
["Scarica d'Aria"] = {
128134,
153517,
153518,
158459,
215297,
256066,
},
["Kaz'tik Exit Trigger"] = {
128138,
},
["Kaz'tik Exit Force Cast"] = {
128139,
},
["Clear Gate Tracking Quest"] = {
128140,
},
["Lightning Pool Primer Aura"] = {
128147,
},
["Campo d'Ombra"] = {
128148,
128149,
128154,
},
["Conchiglia di Gokk'lok"] = {
128150,
128151,
128152,
},
["Klaxxi Councilor State"] = {
128155,
},
["Visione Mentale dei Klaxxi"] = {
128160,
},
["Trigger Shou Gossip"] = {
128161,
},
["Attivazione Cristallo Echeggiante di Zan'thik"] = {
128162,
},
["Trasporto Secchio"] = {
128164,
161095,
239387,
239397,
272333,
1239523,
},
["Albero del Ricordo"] = {
128165,
},
["Seme della Disperazione"] = {
128166,
},
["Trappola per Kunchong"] = {
128167,
128172,
},
["Vuoto della Disperazione"] = {
128170,
},
["Aura Sha dell'Odio"] = {
128175,
},
["Secchio di Cibo per Cani"] = {
128176,
128179,
},
["Gemma Spiritica degli Shan'ze"] = {
128178,
},
["Totem dell'Armonia"] = {
128180,
},
["Quest - Knockdown"] = {
128183,
},
["Promises of Gold: Launch"] = {
128186,
},
["Accerchiamento Bersaglio"] = {
128187,
},
["Nibbler Cosmetic"] = {
128188,
},
["Evocazione: Pipistrello"] = {
128189,
134027,
252163,
},
["Nurong's Gun Player Visual Aura"] = {
128190,
},
["Colpo di Pistola di Nurong"] = {
128191,
},
["Come ci Sono Arrivato?"] = {
128197,
},
["Brewery Re-Entry Jumpcharge"] = {
128198,
},
["Evocazione: Piccolo Sha"] = {
128204,
134679,
},
["Nephew Bentnail Dialog 1"] = {
128208,
},
["Force Cast 1"] = {
128209,
},
["Scatto del Trionfo"] = {
128211,
139803,
},
["Consumato dalla Paura"] = {
128212,
},
["Trigger Instruction"] = {
128214,
},
["Dodge Test"] = {
128215,
},
["See Invis: Sha of Hatred Completion"] = {
128221,
},
["Sha of Hatred Invis/Phase"] = {
128223,
},
["Staying Connected Clean-Up"] = {
128226,
},
["Fuoco d'Artificio del Cuore della Serpe"] = {
128227,
128262,
146641,
},
["Fuoco d'Artificio della Grande Celebrazione"] = {
128228,
128261,
146642,
},
["Fuoco d'Artificio Celestiale"] = {
128229,
128260,
146640,
1246888,
},
["Quest - Dread Wastes - Dreadspore Bulb Script Effect"] = {
128230,
},
["Unstable Energy Idle Cosmetic"] = {
128234,
128235,
},
["[DNT] Periodically Drop Bombs"] = {
128241,
},
["Cosmetic Wheat Brew Spawn"] = {
128242,
},
["Cosmetic Medium Brew Spawn"] = {
128243,
},
["Cosmetic Dark Brew Spawn"] = {
128244,
},
["Brew Finale Wheat Main"] = {
128253,
},
["Brew Finale Wheat Effect"] = {
128254,
},
["Brew Finale Medium Main"] = {
128255,
},
["Brew Finale Medium Effect"] = {
128256,
},
["Brew Finale Dark Main"] = {
128257,
},
["Brew Finale Dark Effect"] = {
128258,
},
["Cosmetic - Channel Omni, Orange"] = {
128263,
},
["Cosmetic - Channel Omni, Blue"] = {
128264,
},
["Cosmetic - Channel Omni, Red"] = {
128265,
},
["Sik'vess Door Opening Aura"] = {
128266,
},
["Dance Party Animkit"] = {
128271,
},
["Agguato della Tigre"] = {
128272,
128273,
},
["Mutazione"] = {
128276,
128284,
136178,
143336,
143337,
184894,
187153,
310092,
310118,
310119,
310120,
},
["Agguato del Cucciolo"] = {
128277,
},
["[DNT] Explosion"] = {
128280,
411297,
413199,
413439,
414291,
428774,
439521,
},
["Consumo Folletto"] = {
128283,
},
["Effetto Pattinaggio sul Ghiaccio"] = {
128285,
128976,
},
["Catena per Arma d'Acciaio Vivente"] = {
128286,
131929,
},
["Terrore Disteso"] = {
128287,
},
["Achievement Stone Guard Kill"] = {
128288,
},
["Picnic dei Pandaren"] = {
128289,
128321,
},
["Birra degli Sgugga Cattivi"] = {
128290,
},
["Scatto Impaziente"] = {
128291,
},
["Acque della Vita"] = {
128292,
},
["Mantid Potenziato dallo Sha"] = {
128293,
},
["Birra a Tripla Fermentazione"] = {
128295,
},
["Egg Clutch"] = {
128296,
},
["Terrore Paralizzante"] = {
128297,
},
["Birra di Jin Pinta Calda"] = {
128298,
128301,
128320,
},
["Potenza del Terrore"] = {
128299,
},
["Assalti Tremendi"] = {
128300,
},
["Misura Ansiogena"] = {
128302,
},
["[DNT] Roundhouse Picker"] = {
128306,
},
["Bevanda Effervescente"] = {
128307,
},
["Acqua Frizzante"] = {
128308,
128312,
},
["Firework Cosmetic 2"] = {
128313,
267318,
},
["Firework Cosmetic 3"] = {
128314,
267322,
},
["Firework Cosmetic 4"] = {
128315,
},
["Firework Cosmetic 5"] = {
128316,
},
["Firework Cosmetic 6"] = {
128317,
},
["Firework Cosmetic 7"] = {
128318,
},
["Firework Cosmetic 8"] = {
128319,
},
["Feeder 0 Gathered Aura"] = {
128323,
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
["R. P. Walker Interact Credit"] = {
128330,
},
["Feeder 1 Gathered Aura"] = {
128331,
},
["Feeder 2 Gathered Aura"] = {
128332,
},
["Feeder 3 Gathered Aura"] = {
128333,
},
["Feeder 4 Gathered Aura"] = {
128334,
},
["Feeder 5 Gathered Aura"] = {
128335,
},
["Tazza di Kafa"] = {
128337,
},
["Attraverso il Vuoto"] = {
128339,
128340,
182895,
182896,
241796,
},
["Mod Scale 95-120% + Sha Birth"] = {
128342,
},
["Energia del Vuoto"] = {
128343,
186072,
267255,
267260,
283173,
283174,
283179,
285973,
285980,
285982,
286314,
448403,
448405,
1225836,
1233771,
1233813,
1233998,
1234957,
1235498,
1235514,
1236143,
1236147,
1236149,
1238130,
1238150,
1238151,
1239478,
1239495,
1241895,
1241896,
1242124,
1242126,
1247040,
1253784,
1257097,
1259839,
1259840,
1260263,
1260725,
1261319,
1263529,
1263530,
1263531,
1263534,
1276169,
1281901,
},
["Esplosione Alchemica di Yuan"] = {
128345,
},
["Lancia Affilata dei Tuskarr"] = {
128357,
},
["Grido di Guerra"] = {
128360,
201597,
276873,
277203,
314217,
410496,
412479,
1299744,
},
["[DNT] Summon Mini Storm"] = {
128362,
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
["Animazione Distruttore Kor'thik"] = {
128369,
},
["In Her Clutch: Trigger Vor 01"] = {
128370,
},
["In Her Clutch: Trigger Vor 02"] = {
128372,
},
["In Her Clutch: Trigger Vor 03"] = {
128373,
},
["Pagoda Blackout Aura"] = {
128374,
},
["In Her Clutch: Completion Event"] = {
128375,
},
["Campo Sonico"] = {
128381,
128384,
128385,
129097,
151431,
151432,
151465,
152748,
},
["Cosmetic - Shadow Summon"] = {
128382,
},
["Veleno dei Mantid"] = {
128386,
128387,
},
["Vegetron 4000"] = {
128389,
128390,
128507,
},
["Giorno Soleggiato"] = {
128393,
128394,
128396,
},
["Ira dell'Imperatrice"] = {
128395,
},
["Theramore Scene Complete"] = {
128397,
},
["Scudo d'Ambra"] = {
128398,
},
["Barbiglio Avvelenato"] = {
128407,
277248,
},
["Salvaguardia del Contendente"] = {
128410,
128411,
},
["Trash Advance"] = {
128412,
},
["Folgore degli Hozen"] = {
128413,
},
["Esibizione di Furia"] = {
128414,
128416,
},
["Geyser d'Ombra"] = {
128417,
128420,
128421,
},
["Manrovescio Doppio"] = {
128424,
},
["Corno"] = {
128429,
350658,
351894,
},
["In Tents Channeling: Jilvici Fire Channel"] = {
128430,
},
["Calcio Rotatorio"] = {
128436,
},
["Asciugatura"] = {
128437,
},
["Sganciamento Bomba"] = {
128438,
},
["Quest - Hammer in Hand - Cosmetic"] = {
128439,
},
["Assalti Penetranti"] = {
128440,
},
["Monsone in Miniatura"] = {
128441,
},
["Sputafuoco"] = {
128443,
242580,
242581,
263401,
267517,
282034,
373272,
375698,
397625,
397626,
397627,
397628,
397629,
397630,
410843,
410865,
410867,
410869,
},
["Reliquia di Xuen"] = {
128445,
128989,
},
["Theramore Explosion Scene"] = {
128446,
},
["Deathknell - Monk Intro Trigger"] = {
128447,
},
["Flogisto"] = {
128448,
},
["Quilen da Guardia di Gurthan"] = {
128449,
},
["Gurthan's Watch Ping"] = {
128452,
},
["Schiaffo del Castoro"] = {
128459,
},
["Impeto Zuccherino"] = {
128465,
},
["Sputasemi"] = {
128466,
128484,
},
["Sputo Seme"] = {
128467,
},
["Osso Appuntito"] = {
128511,
329365,
},
["Ghiandola di Falenian"] = {
128524,
128525,
},
["Venti Nordici"] = {
128527,
128528,
128532,
131742,
},
["Flamelager Kegwell Despawn Aura"] = {
128529,
},
["Flamelager Keg Despawn"] = {
128530,
},
["Assorbimento Azzurro"] = {
128534,
},
["Carica Azzurro"] = {
128535,
128536,
},
["Cosmetic - Drink Undead Plague Brew"] = {
128537,
},
["Jade Raccoon Despawn Self"] = {
128539,
},
["Evocazione: Kor'ik e Personaggi"] = {
128546,
},
["Garalon Cosmetic Intro Done"] = {
128547,
},
["Instakill Panda Defender 1"] = {
128548,
},
["Garalon Cosmetic Intro Done 2"] = {
128549,
},
["Lancio Potente"] = {
128550,
},
["Evocazione: Aiutante"] = {
128552,
203387,
203391,
203426,
203431,
203432,
203434,
203435,
},
["Ambush Event Trigger"] = {
128553,
},
["Manipolazione dei Mantid"] = {
128554,
},
["Schiacciamento Massiccio"] = {
128555,
183001,
346813,
472896,
},
["Extending Our Coverage - Abandon"] = {
128556,
},
["Evocazione: Alafina 1"] = {
128557,
},
["Evocazione: Alafina 2"] = {
128558,
},
["Trigger Shek'zeer Wingblades"] = {
128559,
},
["Ambush Clean-Up Despawn"] = {
128561,
},
["Cosmetic - Loot Sparkles (5.00)"] = {
128571,
},
["Gurthan's Watch Aggro"] = {
128572,
},
["Bastone Grande"] = {
128575,
},
["Aura Combattimento"] = {
128577,
306787,
},
["Remove Fight Aura Stack"] = {
128578,
},
["Seme della Paura"] = {
128579,
},
["Colpo della Tigre!"] = {
128580,
},
["Trigger Kor'ik Despawn"] = {
128581,
},
["Evocazione: Monaco del Tempiod della Tigre"] = {
128585,
},
["Aysa Congrats Trigger Aura"] = {
128588,
},
["Aysa Congrats Timer"] = {
128589,
},
["Equipaggiamento Bastone Grande"] = {
128590,
},
["Richiamo Sfidante"] = {
128592,
},
["Gurthan's Watch Emote"] = {
128593,
},
["Combattimento Condizionato"] = {
128595,
},
["Weak Points Cosmetic"] = {
128596,
128599,
128600,
128601,
},
["Aysa Cave of Scrolls Comp Timer Aura"] = {
128598,
},
["Salto del Leproratto"] = {
128602,
128604,
128605,
},
["Quest - Kun-Lai Summit - The Fall of Shai Xu: Cancel Unit Frame"] = {
128618,
},
["The Savior of Stoneplow: Head Break"] = {
128619,
},
["Reazione Violenta"] = {
128620,
246724,
260231,
403694,
403845,
450664,
},
["Urlo del Leproratto"] = {
128621,
},
["Raccolta Ambra"] = {
128623,
},
["Runa del Sole"] = {
128624,
},
["Runa della Terra"] = {
128625,
375418,
},
["The Savior of Stoneplow: Eat Player"] = {
128626,
},
["The Savior of Stoneplow: Eye Injury State"] = {
128627,
},
["The Savior of Stoneplow: Head Break State"] = {
128628,
},
["Evocazione: Sciame Piccolo"] = {
128636,
128637,
},
["Sealed Plate Transform"] = {
128638,
},
["Possesso Rapa"] = {
128639,
},
["Omaggio del Sole"] = {
128642,
},
["Omaggio della Terra"] = {
128645,
},
["Defending Cart Aura"] = {
128646,
},
["Cucciolo Corrotto"] = {
128647,
},
["Evocazione: Sciame dei Mantid Lineare"] = {
128649,
},
["Three for Three Complete"] = {
128650,
},
["Trasporto verso Acquitrino Salmastro"] = {
128655,
},
["Cosmetic - Green Ghost Aura"] = {
128665,
},
["Self On Fire"] = {
128667,
},
["Trasporto verso Lago delle Stelle"] = {
128671,
},
["Raggio dello Sha"] = {
128676,
},
["Lancia dei Mantid"] = {
128677,
},
["Weapon Equip Timed Instruction Aura"] = {
128680,
},
["Scorte Rubate"] = {
128699,
283983,
438517,
},
["Evocazione: Sciame dei Mantid Piccolo"] = {
128707,
},
["Abandon The Poisoned Mind"] = {
128710,
},
["Abandon Dark Skies"] = {
128711,
},
["Amber Despawn"] = {
128713,
},
["[DNT]Change Seat - 3"] = {
128723,
},
["Captor Nuke"] = {
128724,
},
["Marmotta Solitaria"] = {
128725,
128727,
},
["Throw Panda From Tower"] = {
128726,
128728,
},
["Quest - Kun-Lai Summit - Summon Doshu"] = {
128729,
},
["Quest - Kun-Lai Summit - Summon Li Hai"] = {
128730,
},
["Quest - Kun-Lai Summit - Summon Elder Chi"] = {
128731,
},
["Quest - Kun-Lai Summit - Summon Shu"] = {
128732,
},
["Quest - Kun-Lai Summit - Summon Elder Hou"] = {
128733,
},
["Quest - Kun-Lai Summit - Summon Koa"] = {
128734,
},
["Quest - Kun-Lai Summit - Summon Liu Ze"] = {
128735,
},
["Quest - Kun-Lai Summit - Summon Lorewalker Cho"] = {
128736,
},
["Hisek Quest Giver Record - ON"] = {
128737,
},
["Balance Pole Landing Impact"] = {
128738,
},
["Pronti"] = {
128741,
267930,
},
["Sostituzione Incenso di Loto del Fuoco"] = {
128743,
},
["Commander Stand Ready"] = {
128744,
},
["Wrath of the Empress Periodic Impact"] = {
128745,
},
["Sha of Doubt Scene"] = {
128746,
},
["Vernice Rossa!"] = {
128751,
128753,
},
["The Klaxxi Council: Completion Event"] = {
128752,
},
["The Klaxxi Council: Trigger Set 02"] = {
128754,
},
["The Klaxxi Council: Trigger Set 03"] = {
128755,
},
["The Klaxxi Council: Trigger Kil'ruk 02"] = {
128756,
},
["The Klaxxi Council: Trigger Kil'ruk 03"] = {
128757,
},
["The Klaxxi Council: Trigger Vor 01"] = {
128758,
},
["The Klaxxi Council: Trigger Vor 02"] = {
128759,
},
["The Klaxxi Council: Trigger Vor 03"] = {
128760,
},
["Generic Ping"] = {
128761,
209849,
},
["Stoneplow Finale Scene"] = {
128763,
},
["Stoneplow Finale Scene: Leave Cinematic"] = {
128764,
},
["In Her Clutch: Malik Visual State"] = {
128765,
},
["In Her Clutch: Summon Malik"] = {
128767,
},
["Give Manipulator's Talisman"] = {
128769,
128770,
},
["In Her Clutch: Despawn Malik"] = {
128771,
},
["In Her Clutch: Abandon Cleanup"] = {
128772,
},
["Folla del Tempio della Tigre"] = {
128773,
},
["Status Checker"] = {
128775,
128776,
},
["Spawn Generator A (1)"] = {
128777,
},
["Prole della Rabbia"] = {
128778,
},
["Canale dello Sha"] = {
128779,
},
["Teletrasporto: Falò"] = {
128780,
},
["Spawn Generator A (0)"] = {
128781,
},
["Sha Imapct  State"] = {
128782,
},
["Ribaltamento"] = {
128783,
128855,
128857,
128876,
128877,
128878,
128879,
129338,
129339,
381682,
463176,
},
["In Her Clutch: AICast Waken Malik"] = {
128786,
},
["Visualizzazione Introduzione"] = {
128788,
},
["Mogu Caster Thrown Anim Replacement Set"] = {
128789,
},
["Evocazione: Zeppy"] = {
128791,
},
["Fuori dai Confini -> Valle dei Quattro Venti (Orda)"] = {
128792,
},
["Volpottero"] = {
128793,
},
["Fuori dai Confini -> Valle dei Quattro Venti (Alleanza)"] = {
128794,
},
["Evocazione: Volpottero"] = {
128797,
},
["Trigger Aysa Wind Chamber Rear, Summon"] = {
128801,
},
["Level to 86"] = {
128802,
},
["In Her Clutch: Dread Quickening Visual"] = {
128804,
},
["Rat Selection Aura"] = {
128805,
},
["Mogu Patrol Cosmetic"] = {
128807,
},
["Forcecast Summon Master Shang Xi, Dragon Fight Completion"] = {
128808,
},
["Orgoglio Ferito"] = {
128809,
144358,
},
["The Most Interesting Questgiver In The World"] = {
128811,
},
["Raggio della Breccia dello Sha"] = {
128812,
},
["AICast Summon Hot Air Balloon"] = {
128815,
},
["Trasporto Ambra del Terrore"] = {
128817,
},
["Sfere Curative"] = {
128822,
128825,
128826,
128828,
1243418,
},
["Teletrasporto: Tempio della Serpe di Giada"] = {
128832,
128833,
396132,
473457,
473567,
},
["Strafing Run Visual 2"] = {
128840,
},
["Strafing Run Visual Periodic 1"] = {
128841,
},
["Scontro"] = {
128843,
128844,
128845,
128846,
143027,
143028,
143030,
272028,
324312,
324382,
324383,
324384,
324385,
328975,
330909,
355919,
361143,
},
["Forcecast Summon Walking Stick, Blossoming"] = {
128850,
},
["Master Shang Spirit Transform"] = {
128851,
},
["Evocazione :Tavola Apparecchiata"] = {
128856,
},
["Melma Disgustosa di Qi'tar"] = {
128858,
},
["Pool of Life Progress Bar"] = {
128864,
},
["Richiamo della Morte"] = {
128865,
128869,
188375,
188398,
},
["Corruzione dello Sha di Qi'tar"] = {
128866,
},
["Sabotaggio Barile"] = {
128873,
},
["A Cry From Darkness: Trigger Qi'tar"] = {
128875,
},
["Velocità del Custode dello Sciame"] = {
128882,
128887,
},
["Antico Risveglio"] = {
128884,
128891,
128900,
128901,
211943,
315195,
315202,
},
["Quilen Freeze Sit Anim Kit"] = {
128886,
136704,
},
["Trigger Kovok Summon Visual"] = {
128892,
},
["Molestie"] = {
128893,
},
["Sha Sconfitto"] = {
128894,
},
["Kovok Summon Visual - Force Cast"] = {
128895,
},
["Furia del Bramasangue"] = {
128896,
128897,
},
["Aura Multi-Canceller"] = {
128898,
},
["Arrostimento Montone"] = {
128899,
},
["Contatore Montoni"] = {
128902,
},
["Corrotto dallo Sha"] = {
128906,
144941,
144942,
},
["Apertura Volta Antica"] = {
128908,
},
["Sha Hands Cosmetic"] = {
128909,
},
["Larva Mantid Potenziata dallo Sha"] = {
128915,
},
["Summon Restless Leng"] = {
128920,
},
["Pool of Life Credit"] = {
128921,
},
["Ritratto di Dama Goya"] = {
128922,
128927,
},
["Attivazione Guardie Quilen dell'Urna"] = {
128923,
},
["Lightning Trap (Create Area Trigger)"] = {
128929,
},
["Carica di Birra di Pelleferrea"] = {
128939,
},
["Tintura di Sangue di Tigre"] = {
128940,
},
["Mastro Birraio Bo Molestato"] = {
128941,
},
["Ispirazione Ciclonica"] = {
128943,
131526,
},
["Test Area Fill Spell (For Terrie)"] = {
128945,
},
["Evocazione: Egbert"] = {
128946,
},
["Luci Celestiali"] = {
128948,
165320,
},
["Portatore della Fiamma"] = {
128949,
419127,
433114,
466730,
466731,
466733,
467320,
467324,
467325,
1237817,
},
["East Temple Arrival Scene"] = {
128950,
},
["Frustata del Tormentatore"] = {
128954,
},
["Base Esplosione Sanguinosa"] = {
128956,
},
["In una scia di fumo"] = {
128959,
},
["Runa della Sofferenza"] = {
128962,
128964,
},
["Tigre Shandaren"] = {
128971,
},
["[DNT] Green Mist"] = {
128974,
},
["Boss Whisper to Tap List"] = {
128975,
},
["East Temple Arrival: Teleport Delay"] = {
128977,
},
["Spirito dello Sha"] = {
128980,
},
["[DNT] Fireflies"] = {
128981,
},
["Sciame di Klaxxi'vess"] = {
128983,
},
["Benedizione dei Celestiali"] = {
128984,
128985,
128986,
128987,
454483,
454494,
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
["Esplosione Mantid: Testa"] = {
128992,
},
["Esplosione Mantid: Gamba"] = {
128993,
},
["Esplosione Mantid: Chela"] = {
128994,
},
["Esplosione Mantid"] = {
128995,
},
["Reave: Cosmetic Attacks"] = {
129004,
},
["Angel of Death: Heartbeat Ping"] = {
129006,
},
["Puntura di Zijin"] = {
129007,
},
["Sonic Tower Fire"] = {
129008,
},
["Fantasma Saltellante"] = {
129010,
},
["[DNT]Paoquin Hollow - Zijin Hollowfly spawn spell"] = {
129011,
},
["Cappello da Leproratto"] = {
129015,
},
["Balzo della Vittoria"] = {
129017,
},
["Scena della Serpe di Giada"] = {
129021,
},
["Antica Runa dell'Assalto"] = {
129024,
129031,
129942,
},
["Rabbia Incontrollata"] = {
129025,
200856,
231854,
231881,
231896,
247403,
1286945,
1286946,
1301000,
1301007,
},
["Possesso Anguria"] = {
129026,
},
["Graffio Teso"] = {
129030,
167062,
},
["Graffio Turbinante"] = {
129034,
129036,
},
["Prigione della Runa dei Mogu"] = {
129039,
},
["Summon Tasty Keg"] = {
129047,
},
["Birra Gustosa"] = {
129048,
},
["Salvataggio Serpe"] = {
129049,
},
["Free Webbed Creature ON QUEST"] = {
129063,
},
["Free Webbed Creature NOT ON QUEST"] = {
129065,
},
["Cosmetic Sha Bolt"] = {
129067,
},
["Sha Cosmetic Casting"] = {
129072,
},
["Shuriken Mortale"] = {
129074,
},
["Trivella Arcana"] = {
129079,
412455,
412457,
412461,
412462,
412465,
},
["Beccata a Ripetizione"] = {
129081,
129083,
},
["Guardia dell'Imperatore"] = {
129085,
},
["Canalizzazione d'Ambra"] = {
129086,
},
["Scelta: Compagno Shandaren"] = {
129087,
},
["Misurazione Livello di Sha"] = {
129089,
},
["Taoshi Boss Summon Backup"] = {
129093,
},
["Zampe della Locusta"] = {
129099,
},
["Missile di Cristallo Sha"] = {
129102,
},
["Balzo della Locusta"] = {
129107,
129108,
},
["Sfondacranio"] = {
129111,
149183,
259298,
},
["Selettore Calcio dell'Oscuramento"] = {
129114,
},
["Consumo Pecora"] = {
129117,
},
["Caduta Pecora"] = {
129118,
129123,
},
["Vertex Color Rosso Scuro"] = {
129128,
},
["Tonfo della Pecora"] = {
129129,
},
["Drink Health Potion"] = {
129130,
},
["Trigger Lao-Chin Holdout Starting Line"] = {
129133,
},
["Ventaglio di Piume"] = {
129135,
129137,
},
["Trigger Lao-Chin Holdout Finished Line Timer"] = {
129136,
},
["Visuale Sha"] = {
129142,
},
["Cra!"] = {
129145,
129146,
1302099,
},
["Collateral Damage Aura"] = {
129151,
},
["Collateral Damage Credit"] = {
129152,
},
["Flying Boss Health Check"] = {
129158,
},
["Protezione delle Guardie Nere"] = {
129159,
},
["Benedizione di Piumabianca"] = {
129163,
},
["Pozza Polverosa"] = {
129165,
129167,
},
["Globo dello Sha"] = {
129178,
129183,
129187,
129189,
129190,
132214,
132220,
},
["Sha Energy Low Visual PH"] = {
129185,
},
["Combinazione Mentale Klaxxi"] = {
129204,
129226,
129231,
129238,
129239,
130281,
},
["Arcangelo Oscuro"] = {
129208,
197871,
197874,
1218211,
1250898,
1251080,
1251331,
1251343,
1263266,
1276051,
1276052,
},
["Klaxxi Mind Meld Sonic Missile"] = {
129217,
},
["Klaxxi Mind Meld Sonic Missile 02"] = {
129228,
},
["Klaxxi Mind Meld Sonic Missile 03"] = {
129230,
},
["Klaxxi Mind Meld Periodic 03"] = {
129233,
},
["Sweet as Honey: Force Reaction"] = {
129237,
},
["Scorched Earth Random Forcecast"] = {
129245,
},
["Scorched Earth Periodic Aura"] = {
129246,
129248,
},
["Scorched Earth Exclusion Aura"] = {
129247,
},
["Barile di Birra Instabile"] = {
129255,
129256,
},
["Lame Fradice di Veleno"] = {
129258,
314106,
314111,
},
["Cosmetic - Amber Bug Zap"] = {
129263,
130192,
},
["State Visual: Mogu Statue 01 Broken Base"] = {
129271,
},
["Jojo Headbash, Reeds Cast"] = {
129272,
},
["Mogu Statue Break: Head Missile"] = {
129273,
},
["Dest Dust Explosion"] = {
129274,
},
["Mogu Statue Break: Shoulder Missile"] = {
129275,
},
["Mogu Statue Break: Arm Missile"] = {
129276,
},
["AICast: Kick Vacant Destroyer"] = {
129278,
},
["Carica del Salto della Mascotte"] = {
129279,
},
["Salto negli Anelli"] = {
129280,
129312,
129313,
1300796,
},
["Carica della Mascotte"] = {
129281,
},
["Getting around with the Shado-Pan"] = {
129288,
},
["See Wrathion in Tavern"] = {
129289,
},
["Jojo Headbash, Planks Cast"] = {
129293,
},
["Jojo Headbash, Blocks Cast"] = {
129294,
},
["Mogu Statue Break: Weapon Missile"] = {
129295,
},
["Jojo Headbash, Pillar Cast"] = {
129297,
},
["Kill Credit: Blackguard Stalwart"] = {
129299,
},
["Kill Credit: Omnia Mage"] = {
129300,
},
["Kill Credit: Omnia Mage (frost)"] = {
129301,
},
["Kill Credit: Wu Kao Hawkmaster"] = {
129302,
},
["Kill Credit: Blackguard Battlemaster"] = {
129303,
},
["Jojo Knocked Out State"] = {
129304,
},
["Kill Credit: Omnia Priest"] = {
129305,
},
["Kill Credit: Wu Kao Rogue"] = {
129306,
},
["Mille Mordicchi"] = {
129307,
},
["Kill Credit: Blackguard Brewmaster"] = {
129308,
},
["Kill Credit: Wu Kao Assassin"] = {
129309,
},
["Evocazione: Anello di Nuvole"] = {
129314,
},
["Orc Carrying Bamboo"] = {
129315,
},
["Cuore d'Oro"] = {
129324,
},
["Lightning Storm Visual"] = {
129326,
138192,
138193,
138194,
},
["Evocazione: Giara d'Anime"] = {
129327,
},
["Missile Vincolaspiriti"] = {
129328,
},
["Lightning Visual"] = {
129329,
152476,
273906,
},
["Risonanza di Kypari"] = {
129331,
},
["Delora Yell Exclusion 1"] = {
129332,
},
["Delora Yell Exclusion 2"] = {
129333,
},
["Delora Yell Exclusion 3"] = {
129334,
},
["Delora Yell Exclusion 4"] = {
129335,
},
["Evocazione: Traguardo"] = {
129337,
129436,
},
["AICast Rescue Injured Sailor Based on Gender"] = {
129341,
},
["Su una Nuvola"] = {
129342,
},
["Yak Attack Credit"] = {
129344,
},
["Miele"] = {
129349,
},
["Posizionamento Miele"] = {
129350,
},
["Creazione Spirito dell'Armonia"] = {
129352,
},
["[DNT] Kick Players into Play"] = {
129353,
129354,
},
["[DNT] Jump into Play"] = {
129355,
},
["Sopraffatto dalla Rabbia"] = {
129356,
},
["Fire in the Yaung-Hole!"] = {
129358,
},
["Fire in the Yaung-Hole! Aura"] = {
129360,
},
["Yaungol Boss Scene"] = {
129361,
},
["Piazzamento Esplosivo di Wu Kao"] = {
129362,
},
["Evocazione: Attivatore Sha Ribollente"] = {
129364,
},
["Evocazione: Sha Ribollente"] = {
129365,
129366,
},
["Esplosione Bomba di Wu Kao"] = {
129367,
},
["Speranza di Lei"] = {
129368,
},
["Benedizione dello Yak Nero"] = {
129369,
},
["Fuse Sound"] = {
129370,
},
["Benedizione della Serpe di Giada"] = {
129371,
1238901,
},
["benedizione della Tigre Bianca"] = {
129372,
},
["Benedizione della Gru Rossa"] = {
129374,
},
["Cannone in Fiamme"] = {
129380,
},
["Creatura Aquilone"] = {
129387,
},
["Klaxxi Head Explode Event"] = {
129388,
},
["Lancio Saurok"] = {
129389,
},
["An Urgent Plea: Pick Up Staff"] = {
129390,
},
["Rimozione Vortice"] = {
129391,
},
["Surging Light Visual"] = {
129392,
},
["Stormcaller Channel"] = {
129393,
},
["Conversazione di Kai"] = {
129395,
},
["Stormcaller Skybox"] = {
129397,
},
["Klaxxi Head Explode Event Setup"] = {
129398,
},
["Forcecast Klaxxi'va Ik Head Explode"] = {
129400,
},
["Stormcaller Small Lightning Effect"] = {
129401,
},
["Stormcaller Destroyed Aura"] = {
129402,
},
["Stormcaller 1 Credit"] = {
129403,
},
["Stormcaller 2 Credit"] = {
129404,
},
["Stormcaller 3 Credit"] = {
129405,
},
["Stormcaller 4 Credit"] = {
129406,
},
["Stormcaller Destroyed Burst Visual"] = {
129407,
},
["Celestalon"] = {
129408,
148625,
},
["[DNT] Mantid Jump Into Fly"] = {
129414,
},
["To Bridge Earth and Sky: Abandon Cleanup"] = {
129416,
},
["Catena per Mascotte"] = {
129417,
},
["Risonanza del Terrore"] = {
129419,
},
["Raggio Mentale del Terrore"] = {
129420,
},
["Comunicazione del Terrore"] = {
129421,
},
["Missile Sonico Mentale del Terrore"] = {
129422,
},
["Mina di Cobalto"] = {
129424,
129425,
129426,
129428,
129455,
129460,
},
["Soffio e Sputo"] = {
129437,
},
["Seeker's Body Shrine Trigger"] = {
129446,
},
["Pei-Back: Trigger PZ Warn"] = {
129447,
},
["Seeker's Breath Shrine Trigger"] = {
129448,
},
["Lightning Torture"] = {
129450,
129451,
},
["Seeker's Heart Shrine Trigger"] = {
129452,
},
["Annulla Scelta Fazione"] = {
129454,
130099,
},
["Frantumazione Massiccia"] = {
129457,
267412,
355806,
1230087,
1230089,
1230091,
1230144,
1231195,
1242095,
1242096,
1242097,
1242822,
1249206,
},
["Nuvola del Salto dei Mogu"] = {
129458,
},
["Rete dei Saurok"] = {
129459,
},
["Cattura Granchio"] = {
129461,
},
["Calcio della Gru"] = {
129463,
},
["Cantaselva"] = {
129464,
},
["Scena del Cancello Celestiale"] = {
129465,
},
["Zattera a Remi"] = {
129466,
},
["Schiacciamento di Kunchong"] = {
129477,
129478,
},
["Rafting Wake (Small)"] = {
129479,
},
["See Tong in Tavern"] = {
129483,
},
["Trigger Cho Instructions"] = {
129484,
},
["Profumo Corrosivo"] = {
129488,
},
["Trigger Cho Instructions/Phase Update"] = {
129489,
},
["Tomb of Conquerors - Discovery Credit"] = {
129490,
},
["Cosmetic - Drink Pandaren Mug"] = {
129491,
},
["Agguato sulla Preda"] = {
129496,
},
["Agguato Feroce"] = {
129497,
354349,
1216996,
1217004,
1217010,
1217014,
1217021,
1253775,
1265305,
1265306,
1265308,
},
["Ambra Ristoratrice"] = {
129498,
},
["Paura a Lunga Portata"] = {
129499,
},
["Ululato Temibile"] = {
129502,
176603,
183303,
184076,
217462,
297018,
298844,
320600,
330438,
355212,
455013,
1258624,
},
["Agguato Interiore"] = {
129504,
129510,
},
["Zouchin Invasion"] = {
129506,
},
["Zouchin Invasion Clean-UP"] = {
129509,
},
["Trigger Cho Despawn"] = {
129511,
},
["Player Farm - Plot 8 Guardian Aura"] = {
129514,
},
["Player Farm - Plot 9 Guardian Aura"] = {
129516,
},
["Player Farm - Plot 10 Guardian Aura"] = {
129517,
},
["Player Farm - Plot 11 Guardian Aura"] = {
129518,
},
["Player Farm - Plot 12 Guardian Aura"] = {
129519,
},
["Player Farm - Plot 13 Guardian Aura"] = {
129520,
},
["Player Farm - Plot 14 Guardian Aura"] = {
129521,
},
["Player Farm - Plot 15 Guardian Aura"] = {
129522,
},
["Player Farm - Plot 16 Guardian Aura"] = {
129523,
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
["Dolore!"] = {
129531,
},
["Player Farm - Plot 15 Harvest Cooldown"] = {
129532,
},
["Player Farm - Plot 16 Harvest Cooldown"] = {
129533,
},
["VO Idle"] = {
129535,
},
["Schiocco!"] = {
129537,
},
["Gyrocopter Landing FX"] = {
129538,
},
["VO Idle ALLIANCE"] = {
129540,
},
["Player Farm - Summon Plot 8"] = {
129543,
},
["Player Farm - Summon Plot 9"] = {
129544,
},
["Player Farm - Summon Plot 10"] = {
129545,
},
["Player Farm - Summon Plot 11"] = {
129546,
},
["Player Farm - Summon Plot 12"] = {
129547,
},
["Player Farm - Summon Plot 13"] = {
129548,
},
["Player Farm - Summon Plot 14"] = {
129549,
},
["Player Farm - Summon Plot 15"] = {
129550,
},
["Player Farm - Summon Plot 16"] = {
129551,
},
["Fenice Cremisi dei Pandaren"] = {
129552,
},
["Runa della Paralisi dei Mogu"] = {
129554,
},
["Talloni in Fiamme!"] = {
129555,
129556,
},
["Portale: Kun-Lai"] = {
129557,
},
["Mani dello Sha"] = {
129558,
},
["Player Farm - Plots 13-16"] = {
129559,
},
["Trasporto - Zouchin -> Isola della Ricerca"] = {
129561,
},
["Cosmetic - Earth Channel (World Effect Only)"] = {
129563,
},
["Trasporto - Isola della Ricerca -> Zouchin"] = {
129565,
},
["Scarica di Fuoco"] = {
129567,
137703,
176760,
213760,
213761,
281925,
298902,
298903,
299281,
338439,
377365,
377366,
377934,
428521,
1295681,
},
["Sha-Struck"] = {
129572,
},
["Has Head"] = {
129573,
},
["Summon Golden Lotus Defender"] = {
129574,
},
["Catene della Tortura"] = {
129575,
129577,
},
["Evocazione: Lao Piede Soffice"] = {
129576,
},
["Canalizzazione Sha"] = {
129580,
129581,
134841,
},
["Ox Cart Cargo 1"] = {
129582,
},
["Ox Cart Lotuses 2"] = {
129583,
},
["Nuovo Livello!"] = {
129584,
},
["Cart Cargo Vehicle Record"] = {
129585,
},
["[DNT] Jump to Center"] = {
129588,
},
["Force Target to Summon Taran Zhu"] = {
129599,
},
["On a Cloud"] = {
129600,
},
["Bound with Wood: Withered Husk Interaction Spell"] = {
129604,
},
["Colpo Terrificante"] = {
129606,
},
["Dreadspore Bulb Trigger Effect"] = {
129607,
},
["Zasha's Stew - Calm"] = {
129610,
},
["Shao-Tien Bombardment"] = {
129613,
},
["Merenda di Pesce"] = {
129617,
},
["Semina del Seme di Cactus di Tagliavento"] = {
129623,
},
["Zasha's Stew - Splash"] = {
129625,
},
["Race Flag 1"] = {
129627,
},
["Semina del Seme di Foglia Carnivora"] = {
129628,
},
["Has Water Buckets"] = {
129629,
130837,
136008,
},
["Mini Bomba di Mana"] = {
129635,
129739,
},
["Assalto dei Cieli"] = {
129638,
129639,
129869,
},
["Race Flag 2"] = {
129640,
},
["Race Flag 3"] = {
129641,
},
["Race Flag 4"] = {
129642,
},
["Race Flag 5"] = {
129644,
},
["Race Flag 6"] = {
129645,
},
["Race Flag 7"] = {
129646,
},
["Race Flag 8"] = {
129647,
},
["Race Flag 9"] = {
129648,
},
["Race Flag 10"] = {
129649,
},
["Trasporto Legname"] = {
129651,
130846,
131791,
160888,
167958,
172044,
1232536,
},
["Ninna Nanna Calmante"] = {
129656,
133073,
},
["Player Farm - Summon Alluring Enigma Seed"] = {
129660,
},
["Player Farm - Summon Growing Enigma Seed"] = {
129662,
},
["Player Farm - Summon Infested Enigma Seed"] = {
129663,
},
["Player Farm - Summon Parched Enigma Seed"] = {
129664,
},
["Player Farm - Summon Runty Enigma Seed"] = {
129665,
},
["Player Farm - Summon Smothered Enigma Seed"] = {
129666,
},
["Player Farm - Summon Tangled Enigma Seed"] = {
129667,
},
["Player Farm - Summon Wiggling Enigma Seed"] = {
129668,
},
["Scagliapiuma"] = {
129669,
},
["Player Farm - Summon Wild Enigma Seed"] = {
129670,
},
["Lorewalker Achievement Reward"] = {
129671,
},
["Raccolta Loto Dorato"] = {
129673,
},
["Raccolta Fungo del Folle"] = {
129674,
},
["Raccolta Giglio della Neve"] = {
129675,
},
["Raccolta Erbaseta"] = {
129676,
},
["Pandaren Firework Cosmetic 1 Main"] = {
129677,
},
["Essenza Incantata"] = {
129678,
129688,
},
["Pandaren Firework Cosmetic 1"] = {
129679,
},
["Pandaren Firework Cosmetic 2"] = {
129680,
},
["Pandaren Firework Cosmetic 3"] = {
129681,
},
["Pandaren Firework Cosmetic 4"] = {
129682,
},
["Pandaren Firework Cosmetic 5"] = {
129683,
},
["Pandaren Firework Cosmetic 6"] = {
129684,
},
["Pandaren Firework Cosmetic 7"] = {
129685,
},
["Pandaren Firework Cosmetic 8"] = {
129686,
},
["Raccolta Foglia di Tè Verde"] = {
129687,
},
["Player Farm - Summon Golden Lotus"] = {
129689,
},
["Player Farm - Summon Fool's Cap"] = {
129690,
},
["Player Farm - Summon Green Tea Leaf"] = {
129691,
},
["Player Farm - Summon Silkweed"] = {
129692,
},
["Player Farm - Summon Snow Lily"] = {
129693,
},
["Evocazione: Mortaio per Fuochi d'Artificio"] = {
129694,
131984,
},
["Guarigione Zen"] = {
129700,
},
["Nebbia Strisciante"] = {
129701,
129729,
217119,
217121,
217122,
217125,
217126,
217130,
},
["Pandaren Firework Cosmetic 2 Main"] = {
129702,
},
["Pandaren Firework Cosmetic 3 Main"] = {
129703,
},
["Pandaren Firework Cosmetic Main"] = {
129704,
131982,
},
["Raccolta Papavero"] = {
129705,
},
["Player Farm - Summon Rain Poppy"] = {
129706,
},
["Pandaren Firework Cosmetic 4 Main"] = {
129707,
},
["Pandaren Firework Cosmetic 5 Main"] = {
129708,
},
["Pandaren Firework Cosmetic 6 Main"] = {
129709,
},
["Pandaren Firework Cosmetic 7 Main"] = {
129710,
},
["Kite Beam"] = {
129725,
194685,
194803,
},
["Fiamme Persistenti"] = {
129727,
129730,
244476,
244477,
244497,
244504,
244505,
244517,
244518,
245184,
356472,
356845,
356846,
359514,
409320,
422604,
},
["Corrupted Tower Visual"] = {
129728,
},
["Vello d'Oro Principale"] = {
129737,
},
["Golden Fleece Effect"] = {
129743,
},
["Golden Fleece Effect 2"] = {
129750,
},
["Golden Fleece Effect 3"] = {
129751,
},
["Golden Fleece Effect 4"] = {
129752,
},
["Transform: Male Strongarm Private"] = {
129753,
},
["Pietralegato"] = {
129755,
},
["Ryan's Test Spell"] = {
129756,
217827,
},
["Raccolta Radiserpe"] = {
129757,
},
["Ryan's Test Spell 2"] = {
129759,
232394,
},
["Player Farm - Summon Alluring Snakeroot"] = {
129760,
},
["Player Farm - Summon Growing Snakeroot"] = {
129761,
},
["Player Farm - Summon Infested Snakeroot"] = {
129762,
},
["Player Farm - Summon Parched Snakeroot"] = {
129763,
},
["Player Farm - Summon Snakeroot"] = {
129764,
},
["Player Farm - Summon Runty Snakeroot"] = {
129765,
},
["Player Farm - Summon Smothered Snakeroot"] = {
129766,
},
["Player Farm - Summon Tangled Snakeroot"] = {
129767,
},
["Player Farm - Summon Wiggling Snakeroot"] = {
129768,
},
["Player Farm - Summon Wild Snakeroot"] = {
129769,
},
["Pandaren Kid Carrying Sack"] = {
129770,
},
["Corsa Contro il Tempo"] = {
129772,
},
["Troll Scene - Resurrecting Thunder God - Clean-up"] = {
129774,
},
["Pozza di Miele"] = {
129775,
129776,
130134,
130135,
},
["Yaungol Boss Scene Cleanup"] = {
129778,
},
["Yaungol Boss Scene Fade Back"] = {
129779,
},
["Ispirazione Difensore del Tempio della Gru"] = {
129783,
129786,
129791,
},
["Statue Ritual Channel, Front Right"] = {
129784,
},
["Statue Ritual Channel, Back Right"] = {
129788,
},
["Statue Ritual Channel, Back Left"] = {
129789,
},
["Statue Ritual Channel, Front Left"] = {
129790,
},
["Statue Ritual Charging Aura"] = {
129792,
},
["Raccolta Magibulbo"] = {
129796,
},
["Player Farm - Summon Alluring Magebulb"] = {
129797,
},
["Player Farm - Summon Growing Magebulb"] = {
129798,
},
["Player Farm - Summon Infested Magebulb"] = {
129799,
},
["Player Farm - Summon Parched Magebulb"] = {
129800,
},
["Player Farm - Summon Runty Magebulb"] = {
129801,
},
["Player Farm - Summon Smothered Magebulb"] = {
129802,
},
["Player Farm - Summon Magebulb"] = {
129804,
},
["Player Farm - Summon Tangled Magebulb"] = {
129805,
},
["Player Farm - Summon Wiggling Magebulb"] = {
129806,
},
["Player Farm - Summon Wild Magebulb"] = {
129807,
},
["Suicidio della Statua Gigante"] = {
129808,
},
["Alpha Visual for Players in Spirit Realm"] = {
129810,
},
["Vuoto Spirituale"] = {
129811,
},
["Fame"] = {
129812,
143358,
165135,
180864,
213320,
302302,
359958,
360408,
437124,
437153,
438490,
439069,
439070,
439333,
1301385,
1301386,
1301387,
1301388,
1330111,
},
["Captive Pandaren Spirit Visual State"] = {
129813,
},
["Raccolta Cactus di Tagliavento"] = {
129814,
},
["Player Farm - Summon Alluring Windshear Cactus"] = {
129818,
},
["Player Farm - Summon Growing Windshear Cactus"] = {
129819,
},
["Player Farm - Summon Infested Windshear Cactus"] = {
129820,
},
["Player Farm - Summon Parched Windshear Cactus"] = {
129821,
},
["Player Farm - Summon Runty Windshear Cactus"] = {
129822,
},
["Player Farm - Summon Smothered Windshear Cactus"] = {
129823,
},
["Player Farm - Summon Windshear Cactus"] = {
129824,
},
["Player Farm - Summon Tangled Windshear Cactus"] = {
129825,
},
["Player Farm - Summon Wiggling Windshear Cactus"] = {
129826,
},
["Player Farm - Summon Wild Windshear Cactus"] = {
129827,
},
["Stun and Invis Player"] = {
129829,
},
["Clear Tracking Quest"] = {
129834,
},
["Melodia del Flauto di Pan"] = {
129836,
},
["Completamento Scena"] = {
129838,
154695,
},
["Avvicinamento"] = {
129839,
129840,
129841,
213375,
251283,
273287,
311756,
355114,
1262747,
1294585,
1294587,
1294588,
},
["Raccolta Foglia Carnivora"] = {
129843,
},
["Player Farm - Summon Alluring Raptorleaf"] = {
129845,
},
["Player Farm - Summon Growing Raptorleaf"] = {
129846,
},
["Player Farm - Summon Infested Raptorleaf"] = {
129848,
},
["Player Farm - Summon Parched Raptorleaf"] = {
129849,
},
["Player Farm - Summon Runty Raptorleaf"] = {
129850,
},
["Player Farm - Summon Smothered Raptorleaf"] = {
129852,
},
["Player Farm - Summon Raptorleaf"] = {
129853,
},
["Player Farm - Summon Tangled Raptorleaf"] = {
129854,
},
["Player Farm - Summon Wiggling Raptorleaf"] = {
129855,
},
["Player Farm - Summon Wild Raptorleaf"] = {
129856,
},
["Esplosione di Forza"] = {
129858,
},
["Semina del Seme di Fiorsonoro"] = {
129863,
},
["Distrazione di Salyis"] = {
129864,
},
["Break Board"] = {
129865,
129871,
},
["Test Beam"] = {
129870,
134893,
},
["Break Board: Wood"] = {
129872,
},
["Birrifico"] = {
129874,
},
["Evocazione: Grande Bao"] = {
129875,
},
["Evocazione: Ningna"] = {
129876,
},
["Evocazione: Qua-Ro"] = {
129878,
},
["Evocazione: Suchi"] = {
129879,
},
["Evocazione: Asso"] = {
129880,
},
["Evocazione: Kovok -> Veicolo"] = {
129882,
},
["Cura di Una"] = {
129884,
},
["Raccolta Fiorsonoro"] = {
129887,
},
["Captive Spirit Rescued Light Beam (CSA)"] = {
129890,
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
["PvP Power 300"] = {
129895,
},
["Resilience 600"] = {
129896,
},
["PvP Power 400"] = {
129897,
},
["Potenza PvP 1000"] = {
129898,
},
["Player Farm - Summon Alluring Songbell"] = {
129900,
},
["Player Farm - Summon Growing Songbell"] = {
129902,
},
["Player Farm - Summon Infested Songbell"] = {
129903,
},
["Player Farm - Summon Songbell"] = {
129904,
},
["Player Farm - Summon Parched Songbell"] = {
129905,
},
["Player Farm - Summon Runty Songbell"] = {
129906,
},
["Player Farm - Summon Smothered Songbell"] = {
129907,
},
["Player Farm - Summon Tangled Songbell"] = {
129908,
},
["Player Farm - Summon Wiggling Songbell"] = {
129910,
},
["Player Farm - Summon Wild Songbell"] = {
129911,
},
["Break Board: Stone"] = {
129912,
},
["Ira di Chi-Ji"] = {
129917,
},
["Serpe delle Nubi Tonante Maestosa"] = {
129918,
},
["Benedizione di Chi-Ji"] = {
129919,
},
["Create Mogu Rune Red Area Trigger"] = {
129920,
},
["Torrente della Disperazione"] = {
129921,
129930,
},
["Puntura Velenosa"] = {
129922,
293054,
298528,
313105,
313616,
313622,
1296003,
},
["Sha Transform FX Base"] = {
129925,
130458,
133945,
135634,
},
["Dono di Chi-Ji"] = {
129926,
129929,
159931,
},
["Starting Camera"] = {
129931,
},
["Tigre Cavalcabile Verde degli Shandaren"] = {
129932,
},
["Sha Transform FX Right Arm"] = {
129933,
130459,
135490,
},
["Tigre Cavalcabile Blu degli Shandaren"] = {
129934,
},
["Tigre Cavalcabile Rossa degli Shandaren"] = {
129935,
},
["Sha Transform FX Left Arm"] = {
129941,
130460,
},
["Trasformazione dello Sha"] = {
129943,
130461,
135633,
135635,
135636,
135637,
135639,
},
["Trappola Runica"] = {
129945,
139798,
287412,
353348,
},
["Quid Kill Credit"] = {
129949,
},
["Aetha Kill Credit"] = {
129950,
},
["Esplosione del Ripudio"] = {
129957,
129965,
},
["Flusso"] = {
129960,
407924,
},
["Evocazione: Ratto"] = {
129961,
270146,
412374,
412375,
412376,
},
["Sha Transform FX Bubbles"] = {
129967,
130462,
133977,
},
["Emote - '3'"] = {
129968,
},
["Emote - '2'"] = {
129969,
},
["Emote - '1'"] = {
129970,
},
["Thunder King Resurrection 2"] = {
129971,
},
["Ocean Teleport"] = {
129972,
130005,
130006,
130007,
130009,
},
["Semina delle Stregobacche"] = {
129974,
},
["Ultimo Respiro"] = {
129975,
180712,
183991,
183993,
322967,
322968,
356241,
1266500,
},
["Semina dello Zucchino di Giada"] = {
129976,
},
["Semina del Melone Striato"] = {
129978,
},
["Dinastia d'Acciaio"] = {
129980,
},
["Raccolta Stregobacche"] = {
129983,
},
["Raccolta Stregobacche Mature"] = {
129984,
},
["Ocean Blackout Aura"] = {
129986,
},
["Lama Turbinosa"] = {
129987,
139125,
139136,
},
["Tempo di Recupero Minaccia di Thassarian"] = {
129989,
132709,
},
["Tempo di Recupero di Vigore delle Distese Ghiacciate"] = {
129990,
},
["Player Farm - Summon Wild Witchberries"] = {
129991,
},
["Player Farm - Summon Wiggling Witchberries"] = {
129992,
},
["Player Farm - Summon Alluring Witchberries"] = {
129993,
},
["Player Farm - Summon Bursting Witchberries"] = {
129994,
},
["Player Farm - Summon Growing Witchberries"] = {
129995,
},
["Player Farm - Summon Infested Witchberries"] = {
129996,
},
["Player Farm - Summon Parched Witchberries"] = {
129997,
},
["Ocean Teleport NPC Phase"] = {
129998,
},
["Player Farm - Summon Plump Witchberries"] = {
129999,
},
["Player Farm - Summon Ripe Witchberries"] = {
130000,
},
["Player Farm - Summon Runty Witchberries"] = {
130001,
},
["Ocean Teleport NPC Ping"] = {
130002,
},
["Player Farm - Summon Smothered Witchberries"] = {
130003,
},
["Player Farm - Summon Tangled Witchberries"] = {
130004,
},
["Esplosione dello Sha Scatenato"] = {
130008,
},
["Every Day I'm Pand-A-Ren Tracking Aura"] = {
130010,
},
["Sfere del Dolore"] = {
130014,
130015,
130016,
130017,
130018,
130019,
130020,
},
["Sfera del Dolore"] = {
130021,
},
["Forza Propulsiva"] = {
130024,
},
["Raccolta Zucchino di Giada"] = {
130025,
},
["Raccolta Zucchino di Giada Maturo"] = {
130026,
},
["Pugno Combinato"] = {
130027,
},
["Player Farm - Summon Alluring Jade Squash"] = {
130028,
},
["Player Farm - Summon Bursting Jade Squash"] = {
130029,
},
["Player Farm - Summon Growing Jade Squash"] = {
130030,
},
["Player Farm - Summon Infested Jade Squash"] = {
130031,
},
["Player Farm - Summon Parched Jade Squash"] = {
130032,
},
["Player Farm - Summon Plump Jade Squash"] = {
130033,
},
["Player Farm - Summon Ripe Jade Squash"] = {
130034,
},
["Player Farm - Summon Runty Jade Squash"] = {
130035,
},
["Player Farm - Summon Smothered Jade Squash"] = {
130036,
},
["Player Farm - Summon Tangled Jade Squash"] = {
130037,
},
["Player Farm - Summon Wiggling Jade Squash"] = {
130038,
},
["Player Farm - Summon Wild Jade Squash"] = {
130039,
},
["Calcio Combinato"] = {
130040,
},
["Yaklavaggio"] = {
130041,
},
["Raccolta Melone Striato"] = {
130042,
},
["Raccolta Melone Striato Maturo"] = {
130043,
},
["Player Farm - Summon Alluring Striped Melon"] = {
130045,
},
["Player Farm - Summon Bursting Striped Melon"] = {
130046,
},
["Player Farm - Summon Growing Striped Melon"] = {
130047,
},
["Player Farm - Summon Infested Striped Melon"] = {
130048,
},
["Player Farm - Summon Parched Striped Melon"] = {
130049,
},
["Player Farm - Summon Plump Striped Melon"] = {
130050,
},
["Player Farm - Summon Ripe Striped Melon"] = {
130051,
},
["Player Farm - Summon Runty Striped Melon"] = {
130052,
},
["Player Farm - Summon Smothered Striped Melon"] = {
130053,
},
["Player Farm - Summon Tangled Striped Melon"] = {
130054,
},
["Player Farm - Summon Wiggling Striped Melon"] = {
130055,
},
["Player Farm - Summon Wild Striped Melon"] = {
130056,
},
["Terracotta Warrior Despawn Aura"] = {
130067,
},
["Terracotta Warrior Despawn"] = {
130068,
},
["Whirlwind of Blades Despawn Aura"] = {
130070,
},
["Whirlwind of Blades Despawn"] = {
130071,
},
["Lancio del Barile in Fiamme"] = {
130073,
131120,
131453,
131664,
131831,
131832,
131833,
},
["Stand On Balance Pole"] = {
130074,
130076,
131163,
},
["Thunder King Resurrection 1"] = {
130075,
},
["Carbonizzazione"] = {
130080,
},
["Casco da Immersione d'Emergenza Rubato"] = {
130082,
},
["Evocazione: Immagine"] = {
130085,
135179,
135180,
135181,
135182,
135183,
135184,
135185,
135186,
135187,
135188,
135189,
135190,
338400,
338402,
338403,
},
["Caprone Cavalcabile Bruno"] = {
130086,
},
["Add Counter"] = {
130090,
},
["Nuvoletta Rossa"] = {
130092,
},
["Ominous Seedling State"] = {
130093,
},
["Remove Add Counter"] = {
130094,
},
["Player Farm - Summon Ominous Seedling"] = {
130095,
},
["Monk Jab Override Glyph Clearing"] = {
130097,
},
["Image of Visual State"] = {
130101,
},
["Evocazione: Anji Fioca Luce"] = {
130102,
131176,
},
["Flag Quest to See Doors"] = {
130103,
},
["Evocazione: Kun Fioca Luce"] = {
130104,
131175,
},
["Evocazione: Sun Cuor Gentile"] = {
130105,
},
["Tracking Quest Timer Aura"] = {
130106,
},
["Martar Despawn"] = {
130107,
},
["Martar Despawn Aura"] = {
130108,
},
["Raccolta Rapa Malefica"] = {
130109,
},
["Player Farm - Summon Terrible Turnip"] = {
130110,
},
["Feverbite Despawn Aura"] = {
130112,
},
["Feverbite Despawn"] = {
130113,
},
["Presa della Paura"] = {
130115,
},
["Badilata"] = {
130116,
261730,
},
["Kidnapped Puppies Despawn"] = {
130118,
},
["Kidnapped Puppies Despawn Aura"] = {
130119,
},
["Terrore Scatenato"] = {
130120,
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
["Launch Wasps"] = {
130139,
130161,
},
["Raccolta Albero del Bocciolo Autunnale"] = {
130140,
},
["Soffio dello Sha"] = {
130142,
131027,
131627,
131631,
},
["Player Farm - Summon Autumn Blossom Tree"] = {
130143,
},
["Infestazione dei Ragni"] = {
130144,
},
["+10 Competenza in Cucina di Pandaria"] = {
130145,
130147,
130704,
},
["Evocazione: Germoglio Tranquillo"] = {
130146,
},
["Player Farm - Summon Autumn Blossom Sapling"] = {
130148,
},
["Summon Master Disarm"] = {
130152,
},
["Onda della Disperazione"] = {
130153,
},
["Tranquil Sprout Despawn"] = {
130155,
},
["Tranquil Sprout Despawn Aura"] = {
130156,
},
["Tocco Fatato"] = {
130159,
},
["Portabene"] = {
130160,
130165,
130166,
130169,
130180,
130182,
140971,
},
["Fuoco a Volontà"] = {
130163,
130630,
133705,
194224,
},
["Autumn Blossom Sapling Visual"] = {
130164,
},
["Spring Blossom Sapling Visual"] = {
130167,
},
["Raccolta Albero del Bocciolo Primaverile"] = {
130168,
1270358,
},
["Piantumazione Arboscello del Bocciolo Primaverile"] = {
130170,
},
["Player Farm - Summon Spring Blossom Sapling"] = {
130171,
},
["Player Farm - Summon Spring Blossom Tree"] = {
130172,
},
["Bambola Portabene"] = {
130173,
},
["Winter Blossom Sapling Visual"] = {
130174,
},
["Player Farm - Summon Winter Blossom Sapling"] = {
130175,
},
["Player Farm - Summon Winter Blossom Tree"] = {
130176,
},
["Chirurgia Razzo"] = {
130177,
},
["Follia Fatata"] = {
130178,
},
["Launch Wasp Martyrs"] = {
130179,
},
["Follettata"] = {
130181,
130184,
},
["Sugar Rupture"] = {
130183,
},
["Bisturi"] = {
130185,
},
["Wikky l'Aiutante"] = {
130186,
130194,
},
["Taglio di Sega"] = {
130187,
},
["The Final Power: Area Trigger Jaluu Warning Controller Aura"] = {
130190,
},
["The Final Power: Area Trigger Jaluu Has Wings Talk Controller Aura"] = {
130193,
},
["Helpful Wikky Kill Counter"] = {
130200,
},
["Player Farm - Tool - Cast Sprinkler 1"] = {
130204,
},
["Player Farm - Tool - Cast Sprinkler 2"] = {
130206,
},
["Lancio Grano"] = {
130207,
130208,
130209,
130212,
},
["Grido di Morte"] = {
130214,
},
["Quest Invis Detection"] = {
130215,
},
["Player Farm - Summon Tools"] = {
130217,
},
["Schiocchezze Incomprensibili"] = {
130218,
},
["Spaccaginocchia"] = {
130219,
130220,
},
["Aspetto della Bestia"] = {
130221,
191384,
199533,
},
["Player Farm - Tool - Summon Sprinkler 1"] = {
130222,
},
["Player Farm - Tool - Despawn Sprinkler 1"] = {
130223,
},
["Force Summon Master Disarm"] = {
130224,
},
["Player Farm - Tool - Summon Sprinkler 2"] = {
130225,
},
["Player Farm - Tool - Despawn Sprinkler 2"] = {
130226,
},
["Evocazione: Teng Malto Tonante"] = {
130229,
},
["Teng Thundermalt Guardian Aura"] = {
130230,
},
["Test - Summon Goober Personal Vis"] = {
130232,
},
["Cannon Explosion Reversecast"] = {
130233,
},
["Cannon Explosion Trigger"] = {
130234,
},
["Generatore a Impulsi 1"] = {
130235,
},
["Snow Pile Aggro Trigger"] = {
130236,
},
["Cannon Explosion"] = {
130237,
132807,
},
["Generatore a Impulsi 2"] = {
130240,
},
["Destroy + Destroyed Loop"] = {
130242,
},
["Parata di Rikkitun"] = {
130243,
},
["Player Farm - Criteria Debug - 02 All Infested"] = {
130244,
},
["Player Farm - Criteria Debug - 01 All Parched"] = {
130245,
},
["Barrel Explosion Reversecast"] = {
130246,
},
["Barrel Explosion Trigger"] = {
130247,
},
["Traslazione d'Ombra"] = {
130249,
130260,
449021,
472071,
},
["Leaking Beer"] = {
130251,
130255,
},
["Player Farm - Tool - Despawn Pulse Wave Emitter 1"] = {
130252,
},
["Player Farm - Tool - Summon Pulse Wave Emitter 1"] = {
130253,
},
["Player Farm - Tool - Summon Pulse Wave Emitter 2"] = {
130254,
},
["Player Farm - Tool - Despawn Pulse Wave Emitter 2"] = {
130256,
},
["Reverse Cast Ride Vehicle (Seat 2 Alliance, Seat 3 Horde)"] = {
130258,
},
["Dubbio"] = {
130267,
313189,
329438,
401492,
443438,
448562,
1278214,
},
["Summon Master Runaway"] = {
130270,
},
["Monk Quest Invis"] = {
130271,
},
["Summon Master Tod"] = {
130272,
},
["Summon Master Interrupt"] = {
130273,
},
["Summon Master Stun"] = {
130274,
},
["Summon Master Pullem"] = {
130275,
},
["Summon Master Roll"] = {
130276,
},
["Summon Balance Pole"] = {
130278,
},
["Summon Balance Pole Add"] = {
130279,
131471,
},
["Elegon Achievement Pulse"] = {
130284,
},
["Purge All Debuffs"] = {
130286,
},
["Turbinio Tenebroso"] = {
130288,
130289,
},
["Eruzione di Disperazione"] = {
130292,
130293,
},
["[DNT] Create Noise Cancelling Zone on Zor'lok"] = {
130296,
},
["Grugga il Fesso"] = {
130299,
},
["Grugga l'Idiota"] = {
130302,
},
["Create Bonus Noise Cancelling Area Trigger [DNT]"] = {
130303,
},
["Despawn All Summons (anglers shark quest)"] = {
130304,
},
["MoP: Horde Intro Movie Start Aura"] = {
130305,
},
["Despawn Taylor & Lusshan"] = {
130307,
},
["Zampe Sporche"] = {
130308,
130313,
},
["Sassata"] = {
130310,
270419,
},
["Fiamme Potenzianti"] = {
130317,
130388,
},
["The Mission: Teleport Player"] = {
130321,
},
["Crane Keg"] = {
130322,
},
["Evocazione: Girocottero della Fuoco Celeste"] = {
130323,
},
["Canzone dell'Armonia"] = {
130325,
},
["Segreti dell'Acciaio"] = {
130326,
},
["Attacco Aereo"] = {
130373,
275356,
275357,
275387,
275426,
275427,
275438,
275449,
},
["Paint Target"] = {
130374,
130375,
130376,
130377,
},
["Catene di Diaspro"] = {
130395,
130403,
130404,
},
["Aura del Vuoto"] = {
130397,
163535,
174857,
427555,
451695,
463270,
},
["Picconata"] = {
130406,
},
["Mistero delle Nebbie"] = {
130407,
},
["MoP: Horde Intro Movie PLAY"] = {
130409,
},
["Evocazione: Xhu'daggab"] = {
130410,
131868,
},
["Art of War Movie Aura"] = {
130412,
},
["Spararazzi di Nazgrim"] = {
130415,
130871,
},
["Cosmetic - HoldRifle and Kneel"] = {
130416,
},
["Doppio Taglio"] = {
130417,
299742,
},
["Attacco Eroico"] = {
130418,
135818,
273767,
},
["Spazzata di Scudo"] = {
130419,
},
["Pandaren Balloon Exit Movie"] = {
130420,
132212,
},
["Pandaren Balloon Exit Movie Timer Aura"] = {
130422,
132211,
},
["Push Peak of Serenity Quest"] = {
130425,
130426,
130427,
130428,
130429,
130430,
130431,
131473,
},
["Creazione Pozioni"] = {
130435,
},
["Riflessione Calma"] = {
130436,
},
["Autoimmolazione"] = {
130443,
},
["Effetto Spararazzi di Sully"] = {
130444,
130545,
},
["War Wagon Explode"] = {
130445,
},
["Evocazione: Torretta Girocottero"] = {
130446,
},
["Gyrocopter Anti-Bob Aura"] = {
130455,
},
["Xhu'daggab's Runes"] = {
130456,
},
["Rune dell'Imp Selvaggio"] = {
130457,
},
["Esplosione di Rabbia"] = {
130464,
130465,
147082,
},
["Sferzata Vigorosa"] = {
130466,
},
["Ivory Starling Cosmetic"] = {
130467,
},
["Spararazzi di Sully"] = {
130469,
130546,
},
["Morso Ribelle"] = {
130478,
},
["Contusione Proiettata"] = {
130479,
},
["Trigger Explosions Dummy"] = {
130482,
},
["Quilen Statuette Despawn Aura"] = {
130484,
},
["Quilen Statuette Despawn"] = {
130485,
},
["Attacco di Scudo"] = {
130488,
},
["Sguardo di Ga'trul"] = {
130489,
},
["Cosmetic - Combat Attack Unarmed Variant"] = {
130490,
},
["Cosmetic - Kneel (Force Tier)"] = {
130491,
},
["Fuoco d'Artiglieria"] = {
130495,
130496,
130497,
285669,
285670,
442710,
},
["Evocazione: Girocottero di Roger"] = {
130499,
},
["Achievement Passive [DNT]"] = {
130501,
},
["Esplosione Nave 1"] = {
130502,
},
["War Wagon Cargo"] = {
130504,
},
["Manichino Anatomico"] = {
130505,
},
["Root with Tinted Freeze"] = {
130508,
},
["Don't Cast On Me"] = {
130509,
},
["War Wagon Barrel Missile"] = {
130511,
},
["War Wagon Drunken Rockets"] = {
130512,
},
["Esplosione Nave"] = {
130513,
133555,
139560,
205995,
},
["Fuoco d'Artificio Esplosivo 3"] = {
130520,
},
["Mozzata"] = {
130521,
},
["Supplies Explode Effect"] = {
130523,
},
["Bersaglio Personaggio Casuale"] = {
130526,
},
["Salto nella Mischia"] = {
130528,
130530,
},
["Appiccare Incendi"] = {
130529,
135453,
},
["Sha Pillar Channel"] = {
130531,
},
["Esplosione Nave 2"] = {
130532,
},
["Esplosione Nave 3"] = {
130533,
},
["Rapidità dello Spirito"] = {
130534,
139794,
276266,
},
["Create Mogu Rune Green Area Trigger"] = {
130535,
},
["Esplosione Nave - Nave 10"] = {
130536,
},
["Esplosione Nave - Finale"] = {
130537,
},
["Raggio Visuale Frontale"] = {
130538,
},
["Esplosione Nave - Nave 11"] = {
130540,
},
["Esplosione Nave - Nave 8"] = {
130541,
},
["Esplosione Nave - Nave 9"] = {
130542,
},
["Barricata Esplosa"] = {
130547,
130867,
},
["Esplosione Legno"] = {
130548,
130556,
},
["Summon Barricade Missile Bunny 1"] = {
130553,
130862,
141299,
},
["Summon Barricade Missile Bunny 2"] = {
130554,
130876,
141300,
},
["Tende in Fiamme"] = {
130555,
},
["Kypari Pillars Channel"] = {
130557,
},
["Summon Barricade Explode Bunny 1"] = {
130558,
130864,
141302,
},
["Esplosione Barricata"] = {
130561,
},
["Esplosioni Rapide della Barricata"] = {
130562,
},
["Trasporto Munizioni"] = {
130563,
172396,
172469,
172581,
256496,
285497,
348494,
462521,
1241255,
},
["Vomito di Squalo"] = {
130564,
},
["Summoner Distance Despawn"] = {
130569,
},
["Evocazione: Pescatore Melmoso"] = {
130571,
},
["General Trigger 10 to Spies Leave Actors"] = {
130573,
},
["Force General Trigger 10 to Spies Leave Actors"] = {
130574,
},
["Mantid Summon Visual"] = {
130575,
},
["Mantid Scent Visual"] = {
130576,
},
["Lezzo Insopportabile"] = {
130577,
407189,
407351,
407426,
407437,
411940,
411947,
411950,
411964,
411965,
411966,
412049,
},
["Summon Barricade Missile Bunny 3"] = {
130579,
130879,
141304,
},
["Summon Barricade Missile Bunny 4"] = {
130580,
130880,
141305,
},
["Summon Barricade Explode Bunny 2"] = {
130581,
130882,
141307,
},
["Immolate - Self"] = {
130585,
},
["Evocazione: Arraffabirra Melmoso"] = {
130591,
},
["Trigger Barricade Missile Bunnies 1-2"] = {
130605,
130863,
141301,
},
["Trigger Barricade Missile Bunnies 3-4"] = {
130606,
130881,
141306,
},
["[DNT] Injured"] = {
130607,
},
["Valore degli Antichi"] = {
130609,
},
["Monaco"] = {
130610,
137022,
462088,
},
["[DNT] Dummy Heal"] = {
130612,
},
["Brewmaster Vendor Visual Aura"] = {
130619,
},
["Ga'trul Affrontato"] = {
130623,
},
["Teletrasporto al Circolo Demoniaco Superiore"] = {
130624,
},
["Teletrasporto di Ga'trul"] = {
130625,
},
["The Right Tool For The Job: Summon Ga'trul"] = {
130626,
},
["The Right Tool For The Job: Summon Rell"] = {
130627,
},
["Assalto all'Approdo Garrosh'ar"] = {
130628,
},
["Sail Knife"] = {
130632,
},
["Zipline Leaves"] = {
130633,
},
["Threaten Brewmaster Bo"] = {
130635,
},
["Avviso Intralciato"] = {
130638,
},
["Got A Big'un"] = {
130639,
130640,
},
["Horde Intro Alliance Cannonfire HITS"] = {
130641,
},
["Horde Intro Alliance Cannonfire HITS (VISUAL)"] = {
130642,
},
["The Ook Hook"] = {
130643,
131083,
},
["Dread Spray Marker (Cheng Kang)"] = {
130644,
},
["Dread Spray Marker (Yang Guoshi)"] = {
130645,
},
["Dread Spray Marker (Jinlun Kun)"] = {
130646,
},
["Spirito della Vita"] = {
130649,
},
["Spirito dell'Acqua"] = {
130650,
224204,
},
["Fortuna del Loto"] = {
130653,
},
["Pietraladra Tesa"] = {
130655,
},
["Pietraladra dell'Assassino"] = {
130656,
},
["Ametista Imperiale dell'Assassino"] = {
130657,
},
["Ametista Imperiale Tesa"] = {
130658,
},
["Jinyu: Holding 3 Barrels"] = {
130659,
},
["Jinyu: Holding 2 Barrels"] = {
130660,
},
["Jinyu: Holding 1 Barrel"] = {
130661,
},
["Shredder Anti-Air Fire"] = {
130663,
},
["Silk Spin"] = {
130665,
},
["Behemoth Ribelle"] = {
130678,
},
["Cleaning House: Jooga Barrel Aura Anim Kit"] = {
130681,
},
["Girocottero Distrutto"] = {
130682,
130894,
},
["Girocottero Distrutto 2"] = {
130683,
},
["General Trigger 7 to Hisek"] = {
130684,
},
["General Trigger 29 to Hisek"] = {
130685,
},
["Force General Trigger 7 to Kor'ik"] = {
130689,
},
["Force General Trigger 29 to Kor'ik"] = {
130694,
},
["Portale: Dolcemiele"] = {
130696,
},
["General Trigger 11 to Hisek"] = {
130697,
},
["Effetto Portale: Dolcemiele"] = {
130698,
},
["Force General Trigger 11 to Hisek"] = {
130699,
},
["Aura della Violenza"] = {
130700,
355841,
355849,
355855,
},
["Influenza Distruttiva"] = {
130701,
145075,
1307643,
1309811,
},
["Portale: Pan'don"] = {
130702,
},
["Effetto Portale: Pan'don"] = {
130703,
},
["Velato"] = {
130706,
367512,
367572,
371446,
},
["[DND] Tentacle Pet Movement"] = {
130707,
130708,
130709,
},
["Grillin'"] = {
130713,
},
["Horde Intro Alliance Cannonfire Trails SPECIAL"] = {
130717,
},
["Summon Skyfire Gyrocopter Master, Town South"] = {
130720,
},
["Cadavere Insanguinato di Mushan"] = {
130722,
},
["Into the Mists Scene End"] = {
130723,
},
["Saurok Poacher Chop"] = {
130724,
},
["Summon Skyfire Gyrocopter Master, Shredder 1"] = {
130725,
},
["Tentacolo di Giada"] = {
130726,
},
["Assault on Garrosh'ar Point"] = {
130729,
130797,
},
["Caprone Assuefatto al Kafa"] = {
130730,
},
["Spyro-Rockets"] = {
130731,
},
["Corruzione Larva"] = {
130744,
},
["Trying to Equip Bag"] = {
130747,
},
["Pedestal of Hope: Chi-Ji's Teleport for Ghosts"] = {
130751,
},
["Dome Balrissa: Chi-Ji's Teleport for Ghosts"] = {
130752,
},
["Angkhal Pavilion: Chi-Ji's Teleport for Ghosts"] = {
130753,
},
["Cosmetic Gunship Fires"] = {
130755,
},
["Parata Superiore"] = {
130758,
},
["Venus"] = {
130759,
},
["Kunzen Ritual Cosmetic"] = {
130765,
},
["The Mariner's Revenge: Jiao Wounded All"] = {
130771,
},
["Mother Moth Visual"] = {
130776,
},
["Il Mio Occhio!"] = {
130785,
},
["Malted Cave Barley"] = {
130787,
},
["Dammi i Pantaloni!"] = {
130788,
},
["Ping Sully"] = {
130789,
},
["HMC Dummy Effect Periodic Aura A"] = {
130792,
199826,
},
["Summon Skyfire Gyrocopter Master, Town Global"] = {
130794,
},
["Estinzione Fiamme"] = {
130795,
130796,
131202,
135567,
142023,
258814,
278366,
417330,
},
["Evocazione: Banana Trappola"] = {
130802,
},
["The King's Command Movie Aura"] = {
130804,
},
["MoP: Alliance Intro Movie PLAY"] = {
130805,
},
["Summon Ghosts from Urns - Master"] = {
130806,
},
["Cosmetic - HoldRifle and Kneel and Shoot"] = {
130808,
130809,
168048,
},
["Teleport Prep"] = {
130810,
130832,
},
["Cancel Blackout"] = {
130812,
190790,
},
["Exploding Barrels - Flying"] = {
130813,
},
["Envoy of the Alliance: Summon Mishka"] = {
130814,
},
["The Cost of War: Summon Rell"] = {
130815,
},
["Exploding Boxes - Flying"] = {
130816,
},
["Exploding Bags - Flying"] = {
130817,
},
["You No Take!"] = {
130818,
},
["Fedora"] = {
130819,
130820,
130822,
},
["Marcio"] = {
130825,
},
["Explosive Flaregun Effect"] = {
130826,
130873,
},
["Summon Skyfire Gyrocopter Master, Ship 1"] = {
130829,
},
["Che schifo!"] = {
130830,
},
["Esplosione Rapa Marcia"] = {
130831,
},
["Teletrasporto Demoniaco"] = {
130833,
130842,
211705,
211706,
221758,
},
["Throw Bucket of Water - Peons"] = {
130835,
},
["Rilassato"] = {
130836,
389629,
400592,
415842,
1269152,
1269167,
1269168,
1269170,
1269171,
},
["Quest - Shado-Pan Finale - Ping - Player is <= 25% Health"] = {
130839,
},
["Quest - Shado-Pan Finale - Ping - Player is <= 50% Health"] = {
130841,
},
["Tentacle Pet"] = {
130843,
},
["Summon Skyfire Gyrocopter Master, Ship 2"] = {
130847,
},
["Pioggia di Meteore"] = {
130848,
130849,
130850,
138042,
138045,
138107,
139248,
165864,
214553,
214560,
214561,
214564,
214565,
284408,
357271,
357274,
1264126,
1264128,
1264129,
1264130,
1288400,
1291767,
1291769,
1291770,
1291771,
},
["Ferito Seriamente"] = {
130852,
},
["Cosmetic - Warm Hands"] = {
130853,
369922,
},
["Indicatore Esplosivi"] = {
130856,
},
["Envoy of the Alliance: Ping Teng 01"] = {
130858,
},
["Envoy of the Alliance: Ping Sunke Khang"] = {
130859,
},
["Pattuglie Difensive della Fuoco Celeste"] = {
130860,
},
["Permanent Feign Death (Stun, Anim Only)"] = {
130865,
316839,
},
["Envoy of the Alliance: Completion Event"] = {
130866,
},
["Envoy of the Alliance: Summon Daniel"] = {
130868,
},
["Envoy of the Alliance: Summon Stanton"] = {
130869,
},
["Envoy of the Alliance: Carrying Marine 01"] = {
130870,
},
["Envoy of the Alliance: Carrying Marine 02"] = {
130872,
},
["Envoy of the Alliance: Carrying Marine 03"] = {
130874,
},
["Set Rogue Rep"] = {
130877,
},
["Turnip Splat"] = {
130878,
},
["Evocazione: Paracadute della Fuoco Celeste"] = {
130883,
},
["Summon Barricade Missile Bunny 5"] = {
130884,
},
["Summon Barricade Missile Bunny 6"] = {
130885,
},
["Trigger Barricade Missile Bunnies 5-6"] = {
130886,
},
["Summon Barricade Explode Bunny 3"] = {
130887,
},
["Yak Furioso"] = {
130895,
},
["Envoy of the Alliance: Ping Stanton"] = {
130901,
},
["Ghiaccio del Sollievo"] = {
130902,
130968,
},
["Envoy of the Alliance: Ping Daniel"] = {
130903,
},
["Envoy of the Alliance: Ping Mishka 01"] = {
130904,
},
["Envoy of the Alliance: Ping Mishka 02"] = {
130905,
},
["Dubbio Lancinante"] = {
130906,
130910,
130911,
130912,
259868,
},
["Envoy of the Alliance: Ping Teng 02"] = {
130907,
},
["Envoy of the Alliance: Ping Sunke Khang 02"] = {
130909,
},
["forcecast"] = {
130921,
},
["make the crane do something"] = {
130922,
},
["Rifiuto"] = {
130925,
207689,
254360,
254361,
474165,
1269304,
1270528,
1270529,
},
["Envoy of the Alliance: Clean Up"] = {
130927,
},
["Volo della Sfarfalla"] = {
130928,
130930,
130931,
130934,
},
["Immersione Zucca"] = {
130929,
130932,
},
["Demolish Demolishers"] = {
130933,
133089,
},
["Teletrasporto al Varco Demoniaco"] = {
130936,
130943,
130944,
130945,
130946,
130947,
},
["Gunship Crash Movie"] = {
130937,
},
["Ramo di Rovo"] = {
130939,
},
["flight"] = {
130941,
},
["Wrathion's Spellcast 02"] = {
130942,
},
["Deselect Self"] = {
130949,
},
["Wrathion's Spellcast 03"] = {
130950,
},
["Evocazione: Cannoniera dell'Alleanza"] = {
130951,
},
["Paracadute della Fuoco Celeste"] = {
130952,
185004,
186356,
},
["Cambio Fase di Ga'trul"] = {
130954,
},
["General Nazgrim Trigger 1"] = {
130959,
},
["Rappelling Rope"] = {
130960,
},
["Evocazione: Cannoniera dell'Alleanza - Uscita"] = {
130961,
},
["Figlio di Galeone"] = {
130965,
},
["Dispel 2"] = {
130967,
},
["Rappelling Rope Aura"] = {
130970,
131992,
261744,
},
["Polvere Esplosiva Circolare"] = {
130973,
130994,
},
["Sha Ground Effect 1"] = {
130974,
},
["Leproratto Addormentato"] = {
130979,
130983,
},
["Spirit Visual"] = {
130982,
},
["Maiale Felice"] = {
130984,
},
["Piggy Eat"] = {
130986,
},
["Maiale Sonnolento"] = {
130990,
},
["Doren Kill Credit"] = {
130992,
},
["Ping Doren"] = {
130993,
},
["Summon Gunship Turret, Left"] = {
130996,
},
["Summon Gunship Turret, Middle"] = {
130997,
},
["Summon Gunship Turret, Right"] = {
130998,
},
["Evocazione: Zin"] = {
131006,
},
["Cambio Fase di Konk"] = {
131008,
},
["Spider Egg Cosmetic"] = {
131009,
},
["Tentacoli dello Sha"] = {
131011,
131012,
},
["Egg Sac Splat"] = {
131013,
},
["Cut Scene - Naval Finale"] = {
131014,
},
["Gyrocopter Anim Set, MountFlightRun"] = {
131017,
},
["Gyrocopter Anim Set, MountFlightBackwards"] = {
131018,
},
["Gyrocopter Anim Set, CustomSpell01"] = {
131019,
},
["Gyrocopter Anim Set, Takeoff + MountFlightRun"] = {
131020,
},
["Prematuro"] = {
131021,
},
["Evocazione: Prole della Tela dell'Eco"] = {
131023,
},
["Gyrocopter Anim Set, Ground"] = {
131025,
},
["Punte dello Sha"] = {
131031,
131032,
},
["Tossina della Tela dell'Eco"] = {
131033,
},
["[DNT] Make Player Vehicle"] = {
131035,
},
["Cheliceri di Cenere"] = {
131036,
},
["Permanent Feign Death (Blood Pool and Flies)"] = {
131041,
},
["Gong della Sfida"] = {
131042,
},
["Contusione Tonante"] = {
131043,
139379,
289937,
369703,
},
["Carica dello Sha"] = {
131044,
},
["Player Farm - Harvest Rep"] = {
131047,
},
["Monk Ring"] = {
131048,
},
["Gongable"] = {
131049,
131050,
},
["Accensione Braciere Robusto"] = {
131051,
},
["Marchio di Korven"] = {
131052,
},
["The Mission Scene - JF"] = {
131057,
},
["The Mission Scene End"] = {
131059,
},
["Creazione Super Aratro"] = {
131060,
},
["Carry Pandaren Cannon State"] = {
131062,
},
["Possesso Repellente d'Annata"] = {
131063,
},
["Possesso Innaffiatoio"] = {
131064,
163424,
},
["Possesso Aratro"] = {
131065,
},
["Cazzotto di Voloardito"] = {
131066,
},
["Iniezione Tossina"] = {
131067,
131068,
},
["Assalto dello Scudo"] = {
131070,
135519,
135521,
204133,
204141,
},
["Richiamo Bombardamento"] = {
131071,
131072,
147120,
322798,
448017,
},
["Effetto Maestria Spirito Ferino"] = {
131073,
},
["Attacco Girocottero"] = {
131074,
131075,
},
["Possesso Ombrello"] = {
131076,
473790,
},
["Spirit Detection"] = {
131082,
},
["Corrosione d'Ambra"] = {
131085,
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
["Dubbio Devastante"] = {
131097,
131098,
282432,
282437,
287762,
322262,
327474,
336581,
1271463,
},
["Evocazione: Maestro dello Yak"] = {
131102,
},
["Dubbio Strisciante"] = {
131105,
131106,
131107,
},
["Morso di Squalo"] = {
131109,
142293,
223968,
268623,
268624,
},
["[DNT] Shark Attack"] = {
131111,
},
["Colpo di Barile"] = {
131124,
},
["Bolla di Birra"] = {
131127,
131143,
131157,
},
["Cosmetic - Parachute Back-Pack"] = {
131129,
},
["Squarcio Artigliato"] = {
131130,
400050,
},
["Riposo della Mascotte"] = {
131132,
},
["Chen Trasporta un Barile"] = {
131144,
},
["Preda Sanguinante"] = {
131145,
},
["Desiderio di Sangue"] = {
131147,
135544,
141851,
148655,
173414,
256313,
256315,
311343,
445406,
445407,
445419,
445452,
445909,
445916,
471186,
1285600,
1320602,
},
["Brew Bubble Summon Trigger"] = {
131148,
},
["Brew Bubble Summon Effect"] = {
131149,
},
["Frenesia Morbosa"] = {
131150,
},
["Marchio del Ghepardo"] = {
131151,
},
["Glifo - Ghepardo"] = {
131152,
},
["Bastoncino Pungolatore"] = {
131154,
265699,
},
["Mount Pole Dummy"] = {
131158,
},
["Brew Bubble Instakill"] = {
131161,
},
["Evocazione del Terrore"] = {
131164,
131167,
387391,
387392,
387393,
},
["Knock on Wood: Force Reaction"] = {
131165,
},
["Spaventapasseri dei Pandaren"] = {
131171,
131178,
},
["Veleno di Scagliagrama"] = {
131173,
},
["Forza del Terrore"] = {
131174,
},
["Announce Akkokoz Spawn"] = {
131179,
},
["Announce Shoxtik Spawn"] = {
131180,
},
["Announce Terror Spawn"] = {
131181,
},
["Schegge d'Ambra"] = {
131182,
131183,
131184,
131185,
131186,
},
["Sradicamento"] = {
131187,
143916,
184590,
184592,
212786,
212788,
246593,
264038,
275720,
276028,
278849,
356302,
411755,
418030,
1225826,
1225827,
1226033,
1239524,
1244277,
1244278,
1244316,
1244318,
1244325,
1245707,
1245711,
1245722,
1245723,
1245724,
1245726,
1245743,
1255205,
1266106,
1279200,
1287091,
},
["Possesso Badile"] = {
131188,
},
["Ship Explosion 4"] = {
131189,
},
["Airship Crash 1"] = {
131192,
},
["Summon Doren's Gyrocopter"] = {
131194,
},
["CreazioneBadile Ammaccato"] = {
131195,
},
["Evocazione: Malik"] = {
131196,
131427,
},
["Evocazione: Zor'lok"] = {
131197,
},
["Grido di Battaglia"] = {
131198,
369788,
392334,
405668,
418062,
424419,
426035,
448384,
448399,
1241562,
1275878,
1295161,
},
["Ululato della Madre dell'Antro"] = {
131199,
},
["Fuoco d'Artificio a Bocciolo di Giada"] = {
131200,
131258,
146649,
},
["Urlo di Zor'lok"] = {
131201,
},
["Sentiero della Serpe di Giada"] = {
131204,
},
["Sentiero del Birrificio"] = {
131205,
},
["Sentiero degli Shandaren"] = {
131206,
},
["Cosmetic Fire"] = {
131207,
},
["Lutto"] = {
131208,
},
["Fuoco d'Artificio a Fiore Autunnale"] = {
131210,
131256,
146651,
},
["Ingranaggio Meccanistico Sfolgorante"] = {
131211,
},
["Ingranaggio Meccanistico Fratturato"] = {
131212,
},
["Ingranaggio Meccanistico Preciso"] = {
131213,
},
["Ingranaggio Meccanistico Rapido"] = {
131214,
},
["Ingranaggio Meccanistico Rigido"] = {
131215,
},
["Ingranaggio Meccanistico Liscio"] = {
131216,
},
["Ingranaggio Meccanistico Sfavillante"] = {
131217,
},
["Ingranaggio Meccanistico Scaltro"] = {
131218,
},
["Teletrasporto Zen"] = {
131220,
},
["Zen"] = {
131221,
},
["Sentiero dell'Imperatore dei Mogu"] = {
131222,
},
["Runty Visual: Witchberries"] = {
131224,
},
["Sentiero del Sole Calante"] = {
131225,
},
["Runty Visual: Striped Melon"] = {
131227,
},
["Sentiero dello Yak Nero"] = {
131228,
},
["Sentiero della Mitra Scarlatta"] = {
131229,
},
["Raccolta Acqua Millenaria"] = {
131230,
},
["Sentiero della Lama Scarlatta"] = {
131231,
},
["Sentiero del Negromante"] = {
131232,
},
["Adombrato"] = {
131233,
449682,
461890,
469970,
1257880,
},
["Tra le Ombre"] = {
131235,
176519,
176521,
176522,
},
["Evocazione: Kil'ruk"] = {
131236,
},
["Runty Visual: Jade Squash"] = {
131237,
},
["Runty Visual: Enigma Seed"] = {
131238,
},
["Runty Visual: Magebulb"] = {
131239,
},
["Runty Visual: Raptorleaf"] = {
131240,
},
["Runty Visual: Snakeroot"] = {
131242,
},
["Runty Visual: Songbell"] = {
131243,
},
["Runty Visual: Windshear Cactus"] = {
131244,
},
["Sentiero dello Sfidante"] = {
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
["Canalizzazione Bocciolo di Giada"] = {
131254,
},
["Richiamo Lavoratori"] = {
131257,
368528,
368763,
},
["Summon Adds"] = {
131260,
131261,
1249706,
},
["Teletrasportato"] = {
131263,
131265,
131277,
1243416,
},
["Balzo dall'Ombra"] = {
131266,
131271,
131276,
},
["Summon Gina Mudclaw"] = {
131280,
},
["Vote 1 Complete"] = {
131281,
},
["Master Stalker"] = {
131283,
},
["Eruzione Sonica"] = {
131287,
131290,
131292,
},
["Protezione dalla Morte"] = {
131288,
},
["Gyrocopter Bombing Run Doppleganger"] = {
131291,
},
["Player Farm - Criteria Debug - 03 All Wiggling"] = {
131293,
},
["Player Farm - Criteria Debug - 04 All Alluring"] = {
131294,
},
["Player Farm - Criteria Debug - 05 All Smothered"] = {
131295,
},
["Player Farm - Criteria Debug - 06 All Wild"] = {
131296,
},
["Player Farm - Criteria Debug - 07 All Runty"] = {
131297,
},
["Player Farm - Criteria Debug - 08 All Tangled"] = {
131298,
},
["Player Farm - Criteria Debug - 09 All Bursting"] = {
131299,
},
["Player Farm - Criteria Debug - 10 All Growing"] = {
131300,
},
["Player Farm - Criteria Debug - 11 All Ripe"] = {
131301,
},
["Player Farm - Criteria Debug - 12 All Plump"] = {
131302,
},
["Monk Quest Invis (TEST)"] = {
131304,
},
["Player Farm - Criteria Debug - 00 All Tilled Soil"] = {
131305,
},
["Summon Debug Mob"] = {
131306,
},
["Dolcetto Magico per Mascotte"] = {
131307,
},
["Pieno di Dubbio"] = {
131308,
131812,
},
["Brew Splash"] = {
131309,
},
["Summon Mung-Mung"] = {
131310,
},
["Birra Spillata"] = {
131316,
},
["Fuoco d'Artificio dell'Alleanza"] = {
131317,
171072,
},
["Fuoco d'Artificio dell'Orda"] = {
131318,
171073,
},
["Potenziamento Lame"] = {
131320,
},
["Summon Fung"] = {
131321,
},
["Vote 3 Complete"] = {
131323,
},
["Dig Up Corpse"] = {
131325,
},
["Cattura del Leproratto"] = {
131327,
},
["Cattura del Falco delle Pianure"] = {
131328,
},
["Cattura del Tranciacorni"] = {
131330,
},
["Summon Nana Mudclaw"] = {
131332,
},
["Vote 4 Complete"] = {
131334,
},
["Pozione di Fuoco di Xaril"] = {
131337,
131340,
},
["Brawl Sound - Alliance, Fight (DNT)"] = {
131338,
},
["Cenci di Stoffa"] = {
131339,
},
["Priorities - Update Phases/Flag Tracking"] = {
131341,
},
["Priorities - Update Phases/Un-Flag Tracking"] = {
131342,
},
["Pozione di Cura di Xaril"] = {
131343,
131344,
},
["Meet the Mayor Credit"] = {
131345,
},
["Mano del Manipolatore"] = {
131346,
},
["Planata"] = {
131347,
196353,
197130,
197154,
220444,
230255,
257023,
320521,
358731,
358733,
358734,
358735,
358736,
369733,
465733,
471217,
1258009,
1266494,
1267209,
},
["Congealed Terror Visual"] = {
131348,
},
["Vote 5 Complete"] = {
131349,
},
["Vote 6 Complete"] = {
131351,
},
["Fuochi d'Artificio di Pandaria"] = {
131353,
},
["Airship Crash 2"] = {
131354,
},
["Polvere di Viticcio Ingarbugliato"] = {
131355,
203319,
},
["Terrore Coagulato"] = {
131356,
},
["Evocazione: Kai-Lin"] = {
131357,
},
["Airship Crash 3"] = {
131358,
},
["General Trigger 7 to Gi-Oh"] = {
131362,
},
["Force General Trigger 7 to Gi-Oh"] = {
131363,
},
["Evocazione: Guida"] = {
131365,
},
["Initiate Tour"] = {
131367,
},
["Evocazione: Gina"] = {
131373,
},
["Evocazione: Nana"] = {
131374,
},
["Tempo Storico"] = {
131378,
},
["Maledizione di Ga'trul"] = {
131379,
131380,
},
["Effetti dello Sha di Nazgrim"] = {
131382,
},
["Pozza di Feromoni"] = {
131383,
131384,
},
["Rovescio di Feromoni"] = {
131386,
},
["Scossa d'Assestamento"] = {
131388,
131389,
131393,
143712,
157853,
164933,
193167,
193171,
210712,
273221,
362025,
369650,
369651,
373500,
386398,
386400,
395667,
395668,
395669,
1260188,
1260190,
1273067,
1273077,
1273107,
1273108,
1273110,
1275549,
1275550,
1275551,
1276581,
1276583,
1276584,
1276588,
1276811,
1276812,
1276813,
1276817,
1276824,
1276828,
1276829,
1276830,
1276832,
1276833,
1276834,
1276835,
1283255,
1283920,
1299210,
1310500,
1310501,
1313690,
},
["Destino di Ga'trul"] = {
131391,
131392,
},
["Insetti Sciamanti"] = {
131394,
251730,
251735,
},
["Evocazione: Gi-Oh"] = {
131396,
131426,
},
["Evocazione: Gi-Oh Vicino a Ellie"] = {
131397,
},
["Posizione di Difesa"] = {
131399,
},
["World Generic Dismount/Cancel Shapeshift (Self)"] = {
131403,
},
["Polvere di Erba Testarda"] = {
131405,
},
["Punta d'Ambra"] = {
131407,
131408,
},
["Force Cast - Toss Barrel"] = {
131413,
},
["Encroaching Weed Buddy Aura"] = {
131416,
},
["Priorities - Gi-Oh Holding 1 Keg"] = {
131417,
},
["Priorities - Gi-Oh Holding 3 Kegs"] = {
131418,
},
["Priorities - Gi-Oh Holding 5 Kegs"] = {
131419,
},
["Priorities - Quest Credit"] = {
131423,
},
["Taglio dall'Alto"] = {
131424,
1283402,
},
["CKS Area Trigger Dummy Timer Aura, Self"] = {
131425,
131778,
},
["Odio di Voress'thalik"] = {
131428,
},
["Priorities - Gi-Oh Holding 2 Kegs"] = {
131433,
},
["Priorities - Gi-Oh Holding 4 Kegs"] = {
131434,
},
["Priorities - Gi-Oh Holding 6 Kegs"] = {
131435,
},
["Ship 1 Explosive Check Stacker"] = {
131439,
},
["Ship 2 Explosive Check Stacker"] = {
131443,
},
["Energie Vili"] = {
131446,
},
["Abandon \"Priorities\" Clean Up"] = {
131449,
},
["Campione di Nettare"] = {
131450,
},
["The Final Blow: General Trigger to Actors"] = {
131454,
},
["The Final Blow: General Trigger Convo Bunny"] = {
131456,
},
["Priorities - Gi-Oh - Idle Chatter"] = {
131457,
},
["Evocazione: Giglio di Palude"] = {
131461,
},
["Holding Archery Target"] = {
131462,
},
["Priorities - Completion Trigger"] = {
131463,
},
["Chiodatura di Ectoferro per Scudo"] = {
131464,
131465,
131928,
},
["Ping Honeydew Village Actors"] = {
131466,
},
["Ping Taran Zhu Completion Event"] = {
131470,
},
["Capper Boss Jump"] = {
131472,
},
["A Frustate"] = {
131485,
183751,
},
["Stuzzicante"] = {
131486,
},
["TVTB"] = {
131493,
},
["Player Farm - Initial Critiera Setup"] = {
131494,
},
["Pink Bow Cosmetic"] = {
131495,
},
["Jump To Wall"] = {
131496,
},
["Jump To Wal"] = {
131497,
},
["Delora Lionheart Healing Phase Ping Area Trigger"] = {
131501,
},
["Korga Strongmane Healing Phase Ping Area Trigger"] = {
131502,
},
["Acque che Parlano"] = {
131503,
143860,
},
["Fearless Enabler"] = {
131504,
},
["Turtle Rumble"] = {
131505,
},
["Shaplosione"] = {
131506,
},
["Prova Utilizzo Veicolo"] = {
131507,
},
["Esilio Incontrollato"] = {
131510,
},
["Pungere Come un'Ape"] = {
131511,
},
["Debug Mine Cart Speed"] = {
131518,
},
["Golden Dream State"] = {
131519,
},
["Pozione della Super Rapidità"] = {
131520,
},
["Ashyo's Vision: Summon Golden Dream Visual Bunny"] = {
131525,
},
["Alliance Insignia Visual"] = {
131527,
},
["Horde Insignia Visual"] = {
131528,
},
["Sha Shooter Spawn [DNT]"] = {
131531,
},
["Window Burst"] = {
131533,
},
["Airship Crash 1b"] = {
131535,
},
["Item - Druid PvP Set Balance 4P Bonus"] = {
131536,
},
["Item - Druid PvP Set Feral 4P Bonus"] = {
131537,
},
["The Golden Dream: Ping Yan 01"] = {
131539,
},
["The Golden Dream: Ping Yan 02"] = {
131540,
},
["The Golden Dream: Ping Yan 03"] = {
131541,
},
["Presa Implacabile"] = {
131542,
131547,
136410,
},
["Globo Ghiacciato"] = {
131543,
},
["Scheggia Ghiacciata"] = {
131545,
131546,
320771,
375876,
375877,
375878,
380179,
},
["Esplosione Tonante Migliorata"] = {
131549,
},
["Evocazione: Globi Ghiacciati"] = {
131550,
},
["Evocazione: Globo Ghiacciato"] = {
131551,
131552,
},
["Fulmine Infuocato"] = {
131553,
},
["Arma di Fuocogelo"] = {
131554,
},
["Difesa dello Spiritista"] = {
131557,
131558,
378077,
378078,
},
["Colonna di Ghiaccio"] = {
131559,
},
["Rimozione Tè al Mana"] = {
131561,
},
["Fist of Fury Range Bonus"] = {
131562,
},
["Kit del Meccanista"] = {
131563,
},
["Intensità Arcana"] = {
131564,
142978,
375618,
},
["Lancio Coltello Avvelenato"] = {
131565,
},
["Item - Priest PvP Set Discipline/Holy 4P Bonus"] = {
131566,
},
["Evocazione: Incursore delle Fattorie Kunzen"] = {
131573,
},
["Ascia di Nazgrim"] = {
131579,
},
["Fascia di Gusci di Bivalve"] = {
131582,
},
["Evocazione: Signore delle Chele"] = {
131583,
},
["Become Tapped by Target (1 dmg) - Current Target"] = {
131586,
},
["Dono delle Profondità"] = {
131587,
},
["Sha Twist[DNT]"] = {
131588,
},
["Spirito dell'Acqua dei Pandaren"] = {
131590,
},
["Cuordifiume"] = {
131593,
},
["[DNT] Sha Transform FX Both Weapons (Until Cancelled)"] = {
131598,
},
["Frenesia Indotta dallo Sha"] = {
131601,
131602,
},
["Eruzione d'Ambra"] = {
131614,
131620,
131622,
276871,
276930,
276931,
},
["Item - Mage PvP Set 2P Bonus"] = {
131618,
},
["Item - Mage PvP Set 4P Bonus"] = {
131619,
},
["Generic Dummy Aura 2"] = {
131621,
134577,
143823,
},
["Summon Doren"] = {
131625,
},
["Cosmetic Shield"] = {
131628,
131629,
},
["Tempesta Sonica"] = {
131630,
},
["Item - Warlock PvP Set 2P Bonus"] = {
131632,
},
["Item - Paladin PvP Set Retribution 2P Bonus"] = {
131633,
},
["Crociata"] = {
131634,
384392,
1253598,
},
["Theramore Scene Prevention Aura"] = {
131636,
},
["Stormo di Corvi"] = {
131637,
131894,
131900,
131951,
131952,
213835,
289738,
289739,
289741,
459759,
459760,
1232993,
},
["Pioggia di Sha"] = {
131640,
131641,
},
["Force General Trigger to Paratroopers"] = {
131645,
},
["Evocazione: Rogers"] = {
131647,
},
["Cambio Fase di Doren"] = {
131648,
},
["Nazgrim's Axe - Sheathed"] = {
131651,
},
["Pugno Frantumante"] = {
131652,
136146,
136147,
},
["Corruzione Concentrata"] = {
131653,
},
["Pugnalata Malvagia"] = {
131661,
131662,
},
["Sostituzione Bandiere"] = {
131663,
},
["Item - Paladin PvP Set Holy 4P Bonus"] = {
131665,
},
["Item - Warrior PvP Set 4P Bonus"] = {
131668,
133277,
},
["Liberazione Cani"] = {
131681,
},
["Rubino Primordiale"] = {
131686,
},
["Rossa"] = {
131687,
},
["Giada Selvaggia"] = {
131688,
},
["Onice Vermiglio"] = {
131690,
},
["Ametista Imperiale"] = {
131691,
},
["Runa delle Ombre"] = {
131696,
163143,
453744,
},
["Evocazione: Canaglia Scaglialance Rigonfia"] = {
131709,
},
["Reeltime Strategy: AICast Tug Line 2"] = {
131713,
},
["Reeltime Strategy: AICast Tug Line 3"] = {
131716,
},
["Reeltime Strategy: AICast Tug Line 4"] = {
131719,
},
["Dust Nova"] = {
131721,
},
["Reeltime Strategy: Summon Jiao Tentacle"] = {
131722,
},
["Reeltime Strategy: Summon Master Angler Ju Lien"] = {
131723,
},
["Giustizia Anfibia"] = {
131725,
},
["Fendente Corrotto"] = {
131726,
135728,
135807,
},
["Reeltime Strategy: Ju Lien's Catch"] = {
131728,
},
["Odio che Consuma"] = {
131729,
135776,
},
["Reeltime Strategy: Serpent Rod Missile"] = {
131730,
},
["Turbinio Cieco"] = {
131733,
131734,
},
["Reduced Ironbark Cooldown"] = {
131739,
},
["Reeltime Strategy: Ride Jiao Tentacle"] = {
131741,
},
["Assalto Velenoso"] = {
131743,
169170,
169171,
169172,
215319,
278090,
317443,
1302841,
1302843,
1307185,
},
["Reeltime Strategy: Summon Jiao Spawn 02"] = {
131746,
},
["Reeltime Strategy: Summon Jiao Spawn 03"] = {
131747,
},
["Reeltime Strategy: Summon Jiao Spawn 04"] = {
131748,
},
["Ten Foot Pole Vehicle Visual"] = {
131750,
},
["Psycho Mantid: Summon Tik vs Kree'zot Bunny"] = {
131751,
},
["Psycho Mantid: Ping Kree'zot 01"] = {
131752,
},
["Psycho Mantid: Ping Kree'zot 02"] = {
131753,
},
["Psycho Mantid: Ping Tik 01"] = {
131754,
},
["The Right Tool for the Right Job: General Trigger to Actors"] = {
131756,
},
["Segreti della Pietra"] = {
131759,
},
["Assalto a Due Mani"] = {
131762,
140112,
},
["Assalto a Una Mano"] = {
131763,
},
["Rapidità Felina"] = {
131768,
},
["Bloody Water Cosmetic"] = {
131770,
},
["Un Semplice Banano..."] = {
131775,
},
["Occhio della Serpe"] = {
131776,
},
["Saurok Oltremisura"] = {
131777,
},
["Teletrasporta Personaggio a Klaxxi'vess"] = {
131779,
},
["Evocazione: Kovok il Distruttore"] = {
131780,
},
["Abandon Test Drive"] = {
131782,
},
["Birrelmo"] = {
131785,
278290,
},
["The Mariner's Revenge: Ping Soggy 01"] = {
131789,
},
["The Mariner's Revenge: Ping Soggy 02"] = {
131793,
},
["The Mariner's Revenge: Ping Soggy 03"] = {
131794,
},
["The Mariner's Revenge: Ping Soggy 04"] = {
131795,
},
["The Mariner's Revenge: Ping Soggy 05"] = {
131796,
},
["Puntamento Getto d'Acqua"] = {
131799,
131802,
},
["The Mariner's Revenge: Summon Jiao Actor"] = {
131805,
},
["Lancio Birra dei Pandaren"] = {
131806,
},
["Despawn Kovok"] = {
131807,
},
["Febbre dell'Arpione"] = {
131810,
},
["The Mariner's Revenge: Ping Soggy 06 (Completion)"] = {
131811,
},
["Bomba di Vento"] = {
131813,
131814,
131830,
131835,
131836,
131842,
},
["The Mariner's Revenge: Jiao Lightning"] = {
131815,
},
["The Mariner's Revenge: Summon Lightning Bunny"] = {
131816,
},
["The Mariner's Revenge: Summon Lightning Bunny 2"] = {
131817,
},
["The Mariner's Revenge: Abandon Boat"] = {
131818,
},
["Birra Arzilla della Scimmia"] = {
131819,
148999,
},
["Barile di Birra Arzilla della Scimmia"] = {
131821,
},
["Mazu's Bounty: Summon Ju Lien"] = {
131822,
},
["Mazu's Bounty: Summon Ka'roz"] = {
131823,
},
["Mazu's Bounty: Completion"] = {
131824,
},
["Mazu's Bounty: Summon Ka'roz Amber"] = {
131825,
},
["Ka'roz Visual State"] = {
131826,
},
["Mazu's Bounty: Get off me, insolent crabs!"] = {
131827,
},
["Esplosione Dinamite"] = {
131838,
133215,
133986,
257863,
},
["Paragon Chat Reverse Cast"] = {
131839,
},
["Paragon Chat Ping - Kil'ruk and Ka'roz"] = {
131840,
},
["Paragon Chat - Kil'ruk and Ka'roz"] = {
131841,
},
["Impalato da una Lancia"] = {
131843,
},
["Impalato da una Spada"] = {
131846,
301093,
},
["Macchina da Guerra"] = {
131847,
262231,
262232,
},
["Rowboat Wake"] = {
131850,
},
["Teng Holding 1 Keg"] = {
131855,
},
["Teng Holding 2 Keg"] = {
131856,
},
["Teng Holding 3 Keg"] = {
131857,
},
["Teng Holding 4 Keg"] = {
131858,
},
["Teng Holding 5 Keg"] = {
131859,
},
["Teng Holding 6 Keg"] = {
131860,
},
["Defense Nuke"] = {
131864,
},
["Pelle Magnifica"] = {
131865,
},
["Evocazione: Girocottero di Rell"] = {
131866,
},
["Orco che Trasporta un Cannone"] = {
131870,
},
["Paragon Chat: Kil'ruk 01"] = {
131872,
},
["Paragon Chat: Kil'ruk 02"] = {
131873,
},
["Paragon Chat: Ka'roz 01"] = {
131874,
},
["Paragon Chat: GT to Kaz'tik"] = {
131875,
},
["Paragon Chat: GT to Rik'kal"] = {
131876,
},
["Paragon Chat: GT to Skeer"] = {
131877,
},
["Paragon Chat: GT to Xaril"] = {
131878,
},
["Paragon Chat: GT to Hisek"] = {
131879,
},
["Paragon Chat: GT to Korven"] = {
131880,
},
["Paragon Chat: GT to Iyyokuk"] = {
131881,
},
["Perdita"] = {
131882,
},
["Paragon Chat Ping - Rik'kal and Skeer"] = {
131884,
},
["Paragon Chat - Rik'kal and Skeer"] = {
131885,
},
["Paragon Chat Ping - Xaril and Hisek"] = {
131886,
},
["Paragon Chat Ping - Kaz'tik and Korven"] = {
131887,
},
["Paragon Chat Ping - Rik'kal and Kaz'tik"] = {
131888,
},
["Paragon Chat Ping - Skeer and Iyyokuk"] = {
131889,
},
["Ping Saurok"] = {
131892,
},
["Paragon Chat - Xaril and Hisek"] = {
131893,
},
["Assalto Squartante"] = {
131895,
},
["Assalti Squartanti"] = {
131896,
},
["Cattivo"] = {
131899,
},
["Paragon Chat - Kaz'tik and Korven"] = {
131902,
},
["Kearnen's Sniper Rifle"] = {
131904,
},
["Paragon Chat - Rik'kal and Kaz'tik"] = {
131906,
},
["Puzzino"] = {
131909,
328053,
},
["Afflitto"] = {
131911,
},
["Cattivo e Arrabbiato"] = {
131913,
},
["Afflitto e Puzzolente"] = {
131914,
},
["Arrabbiato e Afflitto"] = {
131917,
},
["Cattivo e Puzzolente"] = {
131918,
},
["Cattivo, Puzzolente, Arrabbiato e Afflitto"] = {
131920,
},
["Paragon Chat - Skeer and Iyyokuk"] = {
131921,
},
["Castigato"] = {
131924,
},
["[DNT] Shado-pan Jump"] = {
131927,
131937,
131938,
131939,
},
["Punti Valore +20"] = {
131933,
},
["Punti Valore +10"] = {
131935,
},
["Punti Valore +5"] = {
131936,
},
["Globo di Melma Appiccicosa"] = {
131940,
131941,
},
["Waterspeaker Staff Visual"] = {
131943,
},
["Alliance Intro Cannonfire"] = {
131945,
},
["Force Cast - Dummy to Rocks"] = {
131953,
},
["The Dissector Wakens: Summon Rik'kal"] = {
131958,
},
["The Dissector Wakens: Boss Whisper 1"] = {
131959,
},
["Trigger Force Cast - Summon Kaz'tik"] = {
131964,
},
["Force Cast - Summon Kaz'tik"] = {
131965,
},
["Kaz'tik Summon Kovok Trigger"] = {
131967,
},
["Force Cast - Summon Kovok - Feed or Be Eaten"] = {
131969,
},
["Grazia del Vento"] = {
131970,
131971,
131972,
382516,
414607,
414609,
414610,
414614,
414615,
414619,
414627,
},
["Teleport Player to Ji"] = {
131974,
},
["Ally/Horde Argument Trigger Aura"] = {
131983,
},
["Sputo di Ragnatele"] = {
131986,
},
["Summon Feast Visual"] = {
131989,
},
["Ninna Nanna Curativa"] = {
131990,
},
["Clear Buffs"] = {
131997,
},
["Clear Debuffs"] = {
131998,
},
["Falciata del Terrore"] = {
132000,
132007,
},
["Generic Area Trigger Aura"] = {
132001,
},
["Fiery Explosion w/ Projectile"] = {
132002,
133844,
},
["Capriola all'Indietro"] = {
132014,
},
["Scompigliati"] = {
132019,
},
["Become Tapped by Target's Passed GUID (1 dmg) - Current Target"] = {
132033,
},
["Serpe delle Nubi Tonante di Rubino"] = {
132036,
},
["General Trigger 3 to Raccoon"] = {
132038,
},
["Force General Trigger 3 to Raccoon"] = {
132039,
},
["Cancel Lordaeron Cutscene"] = {
132043,
},
["Growing Kovok - 5%"] = {
132049,
},
["Growing Kovok - 10%"] = {
132050,
},
["Growing Kovok - 15%"] = {
132051,
},
["Growing Kovok - 20%"] = {
132052,
},
["Growing Kovok - 25%"] = {
132053,
},
["Growing Kovok - 30%"] = {
132054,
},
["Jump to Combat Spot 02"] = {
132055,
},
["Player Farm - Horde Phase Cast"] = {
132056,
},
["Qobi's Axe Aura DNT"] = {
132057,
},
["Player Farm - Horde Phase 0"] = {
132058,
},
["Player Farm - Horde Phase 1"] = {
132059,
},
["Player Farm - Horde Phase 2"] = {
132060,
},
["Carica del Salto di Kovok"] = {
132062,
},
["Player Farm - Horde Phase 3"] = {
132063,
},
["Player Farm - Horde Phase 4"] = {
132064,
},
["Player Farm - Horde Phase 5"] = {
132065,
},
["Player Farm - Horde Phase 6"] = {
132066,
},
["Player Farm - Horde Phase 7"] = {
132067,
},
["Player Farm - Horde Phase 8"] = {
132068,
},
["Player Farm - Horde Phase 9"] = {
132069,
},
["Player Farm - Horde Phase 10"] = {
132070,
},
["Player Farm - Horde Phase 11"] = {
132071,
},
["Player Farm - Horde Phase 12"] = {
132072,
},
["Player Farm - Horde Phase 13"] = {
132073,
},
["Player Farm - Horde Phase 14"] = {
132074,
},
["Player Farm - Horde Phase 15"] = {
132075,
},
["Player Farm - Alliance Phase 0"] = {
132076,
},
["Player Farm - Alliance Phase 1"] = {
132077,
},
["Player Farm - Alliance Phase 2"] = {
132078,
},
["Player Farm - Alliance Phase 3"] = {
132079,
},
["Player Farm - Alliance Phase 4"] = {
132080,
},
["Player Farm - Alliance Phase 5"] = {
132081,
},
["Player Farm - Alliance Phase 6"] = {
132082,
},
["Player Farm - Alliance Phase 7"] = {
132083,
},
["Player Farm - Alliance Phase 8"] = {
132084,
},
["Player Farm - Alliance Phase 9"] = {
132085,
},
["Player Farm - Alliance Phase 10"] = {
132086,
},
["Player Farm - Alliance Phase 11"] = {
132087,
},
["Player Farm - Alliance Phase 12"] = {
132088,
},
["Player Farm - Alliance Phase 13"] = {
132089,
},
["Player Farm - Alliance Phase 14"] = {
132090,
},
["Player Farm - Alliance Phase 15"] = {
132091,
},
["Player Farm - Alliance Phase Cast"] = {
132092,
},
["Disperazione Coagulata"] = {
132093,
},
["Congealed Despair Visual"] = {
132094,
},
["Grido Disperato"] = {
132095,
1290984,
},
["Silent Assassin - Tracking Aura"] = {
132097,
},
["Via d'Uscita del Codardo"] = {
132098,
},
["Silent Assassin - Forcecast Tracking Aura"] = {
132100,
},
["Silent Assassin Credit"] = {
132101,
},
["Zone Restriction - Redridge"] = {
132108,
},
["Silent Assassin - Tracking Aura - Credit Ready"] = {
132110,
},
["Ritrovamento Libro"] = {
132111,
},
["[DNT] Clear .EchoLocation on my creator"] = {
132112,
},
["Adjunct Sha Spawn Visual"] = {
132114,
},
["Silent Assassin"] = {
132115,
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
["Jump to Combat Spot 01"] = {
132121,
},
["Jump to Combat Spot 03"] = {
132122,
},
["The Rumpus: Count Combatants"] = {
132126,
},
["The Debriefing 01: Credit"] = {
132159,
},
["Generic - Despawn Guardian when Aura Removed from Demon Creator"] = {
132160,
},
["Summon Zin'Jun - Area Aura"] = {
132161,
},
["Abandon - Clean Up All Spawns"] = {
132166,
},
["Airship Crash 1c"] = {
132170,
},
["Feng the Accursed Loot"] = {
132171,
},
["Gara'jal the Spiritbinder Loot"] = {
132172,
},
["Spirit Kings Loot"] = {
132173,
},
["Elegon Loot"] = {
132174,
},
["Will of the Emperor Loot"] = {
132175,
},
["Imperial Vizier Zor'lok Loot"] = {
132176,
},
["Blade Lord Tayak Loot"] = {
132177,
},
["Garalon Loot"] = {
132178,
},
["Wind Lord Mel'jarak Loot"] = {
132179,
},
["Amber-Shaper Un'sok Loot"] = {
132180,
},
["Grand Empress Shek'zeer Loot"] = {
132181,
},
["Protectors of the Endless Loot"] = {
132182,
},
["Tsulong Loot"] = {
132183,
},
["Lei Shi Loot"] = {
132184,
},
["Sha of Fear Loot"] = {
132185,
},
["Protectors of the Endless (Elite) Loot"] = {
132186,
},
["Sha of Anger Loot"] = {
132187,
132336,
},
["Galleon Loot"] = {
132188,
132335,
},
["Feng the Accursed Bonus"] = {
132189,
},
["Gara'jal the Spiritbinder Bonus"] = {
132190,
},
["Spirit Kings Bonus"] = {
132191,
},
["Elegon Bonus"] = {
132192,
},
["Will of the Emperor Bonus"] = {
132193,
},
["Imperial Vizier Zor'lok Bonus"] = {
132194,
},
["Blade Lord Tay'ak Bonus"] = {
132195,
},
["Garalon Bonus"] = {
132196,
},
["Wind Lord Mel'jarak Bonus"] = {
132197,
},
["Amber-Shaper Un'sok Bonus"] = {
132198,
},
["Grand Empress Shek'zeer Bonus"] = {
132199,
},
["Protectors of the Endless Bonus"] = {
132200,
},
["Tsulong Bonus"] = {
132201,
},
["Lei Shi Bonus"] = {
132202,
},
["Sha of Fear Bonus"] = {
132203,
},
["Protectors of the Endless (Elite) Bonus"] = {
132204,
},
["Sha of Anger Bonus"] = {
132205,
},
["Galleon Bonus"] = {
132206,
},
["Airship Crash 1e (aura)"] = {
132207,
},
["Visual Effect: Tree of Life"] = {
132213,
},
["Lorewalker Cho riding Cloud Despawn Ping"] = {
132216,
},
["Ping Zouchin Village Actors"] = {
132217,
},
["A Hit!"] = {
132219,
},
["FX_Uni_Zeppelin_Propeller_Blades_Loop"] = {
132221,
},
["Energie Destabilizzanti"] = {
132222,
},
["FX_AllianceGunship_Idle_Main_Loop"] = {
132223,
},
["FX_Hordegunship_Idle_Loop"] = {
132224,
},
["Oppresso"] = {
132230,
302529,
304547,
304586,
},
["Kypari Zar Sonar Tower"] = {
132231,
},
["Raggio Focalizzatore Empireo"] = {
132234,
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
["Creazione Clorofilla Viscosa"] = {
132251,
},
["Focalizzazioni Gemelle"] = {
132257,
132258,
},
["Rimozione Scena"] = {
132261,
},
["Paragon 09-  Force Cast Summon"] = {
132262,
},
["Annientamento"] = {
132275,
146503,
146504,
187893,
201427,
201428,
207256,
207620,
207625,
207630,
207631,
209140,
212497,
214672,
227518,
231255,
231257,
235597,
241763,
243035,
252635,
254353,
281238,
281327,
304348,
306982,
307403,
307421,
309774,
310224,
318194,
318459,
318460,
318461,
318462,
318463,
319260,
328789,
340805,
340807,
365728,
365743,
365795,
365796,
365797,
365798,
365799,
365800,
387508,
387942,
432807,
432812,
432814,
432818,
432828,
1224812,
1224814,
1224815,
1224816,
1232651,
1233492,
1233702,
},
["Reliquia di Guo-Lai"] = {
132278,
},
["Reliquia del Re del Tuono"] = {
132279,
},
["Teletrasporto Alleanza"] = {
132290,
},
["Dummy Nothing"] = {
132304,
132394,
132395,
132396,
132397,
132398,
},
["Old Age and Treachery: Ping Soggy 01"] = {
132309,
},
["Old Age and Treachery: Ping Soggy 02"] = {
132310,
},
["Old Age and Treachery: Ping Soggy 03"] = {
132311,
},
["Old Age and Treachery: Ping Soggy 04"] = {
132312,
},
["Old Age and Treachery: Ping Soggy 05"] = {
132313,
},
["Old Age and Treachery: Ping Soggy 06"] = {
132314,
},
["Old Age and Treachery: Ping Soggy 07"] = {
132315,
},
["Old Age and Treachery: Ping Soggy 08"] = {
132316,
},
["Old Age And Treachery: Completion Event"] = {
132317,
},
["Old Age and Treachery: Ping Soggy 09"] = {
132318,
},
["Old Age and Treachery: Ping Soggy 10"] = {
132320,
},
["Old Age and Treachery: Soggy Reading"] = {
132325,
},
["Cheer Up Yi-Mo Abandon"] = {
132326,
},
["Cancel Ashyo Invis Aura + Trigger Summon"] = {
132330,
},
["Shadow Hopper"] = {
132332,
},
["Cancel Ashyo Invis Aura + Trigger Summon (Vision)"] = {
132333,
},
["Sha Can Awe - Abandon Clean Up"] = {
132337,
},
["Player Farm - Alluring Crop Reset"] = {
132340,
},
["Player Farm - Alluring Crop Reset Script Cast"] = {
132341,
},
["Player Farm - Wiggling Crop Reset"] = {
132343,
},
["Player Farm - Wiggling Crop Reset Script Cast"] = {
132344,
},
["Increased Intellect 500"] = {
132346,
},
["Increased Strength 500"] = {
132348,
},
["Increased Agility 500"] = {
132349,
},
["FX_JF_SquadronBunny_Flavor"] = {
132350,
},
["Create Scrutiny Replacement"] = {
132351,
},
["Player Farm - Occupied Soil Reset"] = {
132352,
},
["Player Farm - Occupied Soil Reset Script Cast"] = {
132353,
},
["GO_TU_River_Blood_Loop"] = {
132373,
},
["GO_PA_TurtleShrine_01_Spell2_FireLoop"] = {
132376,
},
["GO_PA_TurtleShrine_01_Spell6_EarthLoop"] = {
132377,
},
["GO_PA_TurtleShrine_01_Spell8_AirLoop"] = {
132378,
},
["Cosmetic - Emote Death (Only Seen By Target)"] = {
132381,
},
["Gates of Grim Batol Quest Flagging, Alliance"] = {
132385,
},
["Clear Visit with Lorewalker Cho Quest [INTERNAL ONLY]"] = {
132386,
},
["Cleansing Breath [Do Not Translate]"] = {
132387,
},
["Dream Brew Scene"] = {
132401,
},
["Force Player to Enter Dream Cutscene [INTERNAL ONLY]"] = {
132426,
},
["What's Mined Is Yours: Summon Foreman Mann Actor"] = {
132427,
},
["Mantid Wings"] = {
132441,
},
["Kill Credit to Demon Creator"] = {
132447,
132448,
132449,
132450,
155480,
},
["Canzone del Liuto Solare"] = {
132452,
},
["Reverse Cast Ride Seat 3 (DEMON CREATOR)[INTERNAL ONLY]"] = {
132470,
},
["Lancio Pallone Ovale"] = {
132480,
},
["Ritorno del Pallone Ovale"] = {
132483,
},
["Summon Transition Cho - Clean Up"] = {
132562,
},
["Calcio al Pallone"] = {
132563,
1221338,
},
["Ritorno del Pallone da Calcio"] = {
132564,
},
["Soffio del Fischietto di Lunacupa"] = {
132568,
},
["Falena Imperiale"] = {
132574,
},
["Invocazione: Niuzao, lo Yak Nero"] = {
132578,
196729,
331642,
358520,
395267,
},
["Bozzolo di Baco da Seta"] = {
132579,
},
["Baco da Seta Imperiale"] = {
132580,
},
["Increased PVP Power (2H PVP Weapon Budget)"] = {
132586,
},
["Evocazione: Bersaglio Arcobaleno"] = {
132601,
},
["Sha-dowfiend"] = {
132602,
},
["Evocazione: Collision Object"] = {
132606,
196986,
},
["The Dissector Wakens: Rik'kal Guardian Aura"] = {
132611,
},
["Paragon 04 -  Force Cast Summon"] = {
132617,
},
["Portale: Vallata dell'Eterna Primavera"] = {
132620,
132622,
132624,
132626,
},
["Teletrasporto: Vallata dell'Eterna Primavera"] = {
132621,
132627,
},
["Effetto del Portale: Vallata dell'Eterna Primavera"] = {
132623,
132625,
},
["Teletrasporto Dentro"] = {
132629,
300738,
346256,
1230316,
1278086,
},
["Swarmling Anim Override"] = {
132631,
},
["Teletrasporto Fuori"] = {
132632,
142193,
245039,
247349,
248640,
257338,
300621,
389272,
1232027,
1248115,
},
["In the Arena (Fight)"] = {
132633,
},
["Coda Combattimento"] = {
132639,
},
["Announcer Control Aura"] = {
132640,
134727,
},
["Reset Forest Hozen to Hated"] = {
132645,
},
["Player Farm - 3am Update"] = {
132654,
},
["Raffica Fulminante"] = {
132673,
442142,
442922,
442943,
450925,
451129,
458958,
458959,
},
["Scudo dell'Isola"] = {
132675,
},
["Crashing Gyrocopter"] = {
132678,
},
["Raggio dello Scudo"] = {
132685,
132692,
151699,
241023,
265153,
},
["Fail Achievement"] = {
132688,
139052,
},
["Frutto Marcio"] = {
132689,
132690,
},
["Trasporto Cassa"] = {
132693,
145619,
162706,
163078,
163941,
163958,
167539,
169187,
171187,
171198,
171205,
172990,
173166,
178039,
178182,
184665,
185340,
188220,
189451,
193394,
229996,
237691,
244105,
249661,
261745,
261780,
262247,
262249,
263903,
263908,
264938,
268463,
268843,
268850,
268945,
279671,
280147,
287319,
295730,
296158,
299076,
306707,
308208,
310856,
312431,
313797,
317395,
319519,
319990,
326780,
326784,
333495,
372485,
373664,
377278,
377279,
382644,
390430,
390904,
399082,
407964,
453999,
457128,
457394,
460124,
472744,
1227920,
1229166,
1237805,
1244032,
1244040,
1247899,
1257167,
1303820,
},
["Nono Anniversario di Wow"] = {
132700,
},
["Pozzanghera d'Olio"] = {
132701,
269401,
},
["Scivolata sull'Olio"] = {
132702,
},
["Evocazione: Banco di Nebbia"] = {
132703,
},
["Orrore Strisciante"] = {
132704,
},
["Ira di Ogudei"] = {
132710,
},
["HaT Bot Combo Point Generator"] = {
132713,
},
["HaT Bot Trigger Buff Spell"] = {
132716,
},
["Reverse Cast Growing Aura"] = {
132727,
},
["Evocazione: Petrolio"] = {
132733,
},
["Lancio Petrolio"] = {
132734,
},
["Globo Curativo"] = {
132742,
132744,
139249,
274151,
354341,
354343,
354344,
354347,
354348,
1241959,
1241961,
1241964,
1241969,
},
["Rito Antico"] = {
132753,
},
["Cucciolo Spettrale"] = {
132759,
},
["Zampalunga di Lunacupa"] = {
132762,
132783,
132784,
134931,
},
["Incudine da Fabbro"] = {
132772,
132774,
},
["Lame Affilate"] = {
132775,
201457,
272911,
272913,
272916,
383341,
},
["Summon Rope Swing"] = {
132776,
132822,
132823,
141133,
},
["Lucciola di Lunacupa"] = {
132785,
},
["Salto a Bordo"] = {
132786,
137266,
},
["Evocazione: Scalatore con Rete"] = {
132787,
},
["Mistura Speciale"] = {
132790,
},
["Cacciatore di Tesori"] = {
132791,
},
["Cannon!"] = {
132808,
},
["Evocazione: Lupo Rapido"] = {
132813,
},
["Trasporto Rifornimenti"] = {
132816,
237292,
369548,
369550,
369835,
387871,
1239428,
},
["Interrupt Passenger 1"] = {
132819,
},
["Rope Swing Smawh"] = {
132824,
},
["Rope Swing Leap"] = {
132825,
},
["Evocazione: Ogudei"] = {
132826,
},
["Evocazione: Barca a Remi"] = {
132828,
217902,
284776,
},
["Torcia del Cannoniere"] = {
132830,
132831,
},
["Goblin Drop Pod"] = {
132933,
},
["Goblin Drop Pod Landed"] = {
132934,
},
["Three Quarter Circle Area Trigger"] = {
132937,
},
["Spadaccino"] = {
132941,
132942,
141438,
269297,
438036,
},
["Evocazione: Pappagallo"] = {
132944,
},
["Goblin Drill Boss Aura"] = {
132945,
},
["Mangiaspade"] = {
132948,
},
["Evocazione: Tiro di Corda"] = {
132949,
132968,
132969,
142852,
142853,
142854,
142886,
142887,
142888,
},
["Furia Bonus"] = {
132952,
138994,
138995,
147293,
417204,
},
["Tempo di Recupero Bonus"] = {
132953,
134001,
138997,
138998,
},
["Faretra di Picconi"] = {
132954,
},
["Rigenerazione Bonus"] = {
132958,
},
["Velocità Bonus"] = {
132959,
},
["Armatura Bonus"] = {
132960,
138852,
138861,
161393,
161394,
},
["Pozzo Anti-Gravitazionale"] = {
132970,
},
["Fuoco alle Vele"] = {
132973,
},
["Innesco"] = {
132977,
},
["Diminuzione Accuratezza"] = {
132978,
132979,
},
["Bomba!"] = {
132991,
132993,
133923,
133925,
208004,
208006,
412273,
412274,
466722,
468026,
470405,
1221231,
},
["Evocazione: Bomba a Gas"] = {
132992,
},
["Cannoni del Presidio del Dominio"] = {
132994,
},
["Schieramento Truppe"] = {
132997,
},
["Bomba Appiccicosa"] = {
132998,
132999,
141674,
191241,
191244,
220931,
220932,
275704,
275705,
275707,
275727,
391671,
391673,
1214715,
1214716,
1214718,
1214724,
1262390,
1262391,
},
["Goblin Call Down"] = {
133000,
},
["Evocazione: Guardia Curativa"] = {
133006,
133007,
134595,
134662,
},
["Zaino Bomba"] = {
133013,
283884,
},
["Evocazione: Mine Instabili"] = {
133015,
},
["Mina Instabile"] = {
133016,
133019,
},
["Protetto dalle Mine Instabili"] = {
133018,
},
["Low Hurdle"] = {
133020,
},
["Aquilone di Giada dei Pandaren"] = {
133023,
},
["Tubero Energetico"] = {
133024,
},
["Launch Quest: Ancient's Fall (H)"] = {
133025,
},
["Launch Quest: End of an Elder (H)"] = {
133026,
},
["Launch Quest: Colossal Victory (H)"] = {
133027,
},
["Launch Quest: Ancient's Fall (A)"] = {
133028,
},
["Launch Quest: End of an Elder (A)"] = {
133029,
},
["Launch Quest: Colossal Victory (A)"] = {
133030,
},
["Semina del Frammento"] = {
133036,
},
["Zot!"] = {
133038,
160184,
},
["Player Farm - Summon Unstable Portal Shard"] = {
133039,
},
["Portal Shard Visual"] = {
133041,
},
["Stabilizzazione Frammento del Portale"] = {
133043,
},
["Player Farm - Unstable Portal Shard Reset"] = {
133044,
},
["Sciame dei Saurok"] = {
133046,
133394,
},
["Evocazione: Trappola di Stasi"] = {
133047,
},
["Trappola di Stasi"] = {
133049,
133051,
133054,
133055,
247637,
247641,
248224,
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
362892,
362894,
362895,
363687,
364993,
365006,
365014,
403570,
1294835,
1294839,
},
["Guscio Colossale"] = {
133058,
133060,
},
["Modalità di Fuoco"] = {
133059,
1268661,
},
["Salvataggio Provviste dell'Orda"] = {
133061,
},
["Frantumazione Guscio"] = {
133064,
299774,
},
["Campo Folgorante"] = {
133065,
133150,
133156,
133159,
160197,
460474,
460576,
461008,
461021,
471745,
471746,
1216655,
},
["Kit per Ingegnere/Geniere"] = {
133067,
},
["Ninna Nanna Assordante"] = {
133068,
},
["Tiro Triplo"] = {
133083,
142222,
336727,
1296220,
1297854,
1297869,
1297876,
1298632,
1298633,
1307573,
},
["Tiro Doppio"] = {
133084,
},
["Paint Demolishers"] = {
133086,
},
["Demolitori della Testa di Ponte \"Testati\""] = {
133090,
},
["Summon Adds Dummy"] = {
133091,
},
["Send Trigger to Vol'jin"] = {
133092,
},
["Player Farm - Summon Portal Shard"] = {
133094,
},
["Tiro Quintuplo"] = {
133095,
},
["Force Vol'jin Reactions"] = {
133102,
},
["Raccolta Frammento del Portale"] = {
133106,
},
["Creazione Roccia"] = {
133107,
},
["Rock Projectile to Explosion"] = {
133108,
},
["Autocannone"] = {
133111,
133113,
133114,
133116,
133117,
133148,
133149,
133153,
},
["Geyser d'Acqua"] = {
133121,
142326,
221706,
},
["Legame Vitale Improvvisato"] = {
133124,
133125,
133304,
},
["Special Ability Dummy"] = {
133126,
},
["Send Explosion Trigger to Nearby Rocks"] = {
133127,
133894,
},
["Distract-o-matic 9000 - Bone Visual"] = {
133128,
},
["Illusionista"] = {
133129,
},
["In Trappola"] = {
133130,
133142,
133151,
181701,
225373,
251722,
253564,
272894,
285602,
287203,
287216,
287518,
289182,
305926,
307822,
329173,
330635,
332278,
334589,
346027,
360444,
365193,
370902,
372781,
372782,
383780,
383837,
383839,
383841,
383842,
383868,
384057,
429498,
453319,
453320,
453321,
453355,
1216466,
},
["Evocazione: Anziana Krasari"] = {
133132,
},
["Player Farm - Summon Stable Portal Shard"] = {
133134,
},
["Pioggia di Bombe"] = {
133135,
435465,
435468,
435469,
435557,
},
["Modalità Attesa"] = {
133136,
},
["Attivo"] = {
133137,
261065,
},
["Player Farm - Reverse Cast Summon Rift Stalker"] = {
133138,
},
["Player Farm - Summon Rift Stalker"] = {
133140,
},
["Autodistruzione Dispositivo Curativo"] = {
133141,
},
["Evocazione: Antica Gru della Corona di Sangue"] = {
133143,
},
["Distragg-O-Matic 9000"] = {
133144,
},
["Distract-O-Matic 9000 Clean Up"] = {
133145,
},
["Mana Pieno"] = {
133146,
},
["Campo di Rigenerazione"] = {
133147,
},
["Evocazione: Mordichela Colossale"] = {
133152,
},
["Uccisione Gnomo"] = {
133155,
},
["Sputo Contaminato"] = {
133157,
},
["Teletrasporto d'Emergenza"] = {
133161,
133162,
133264,
304941,
466946,
},
["Intrufolamento nel Presidio del Dominio"] = {
133163,
},
["Burrow in to Domination Point"] = {
133164,
},
["Attivazione Dispositivo"] = {
133166,
391240,
},
["Ultra-Tunneller Mk V"] = {
133170,
},
["Barcollamento Determinato"] = {
133171,
},
["Trap Crane Event (H)"] = {
133173,
},
["Trap Tiger Event (H)"] = {
133174,
},
["Wounded Alliance Healing Tracker Proc"] = {
133175,
},
["Trap Crab Event (H)"] = {
133177,
},
["Trap Crane Event (A)"] = {
133178,
},
["Trap Tiger Event (A)"] = {
133179,
},
["Trap Crab Event (A)"] = {
133180,
},
["Evocazione: Assedi-o-Matic 4000"] = {
133185,
},
["Assedi-o-Matic 4000"] = {
133186,
},
["Manto degli Occhi"] = {
133192,
},
["Trasformazione Occhio della Protezione"] = {
133193,
},
["Evocazione: Epicus Maximus"] = {
133200,
},
["Cancel Shroud of Eyes Visual"] = {
133201,
},
["Puro Rock'n Roll"] = {
133202,
133203,
133204,
133205,
},
["Sguardo Maligno"] = {
133206,
133207,
133208,
133210,
133211,
},
["Raffica di Razzi dei Goblin"] = {
133212,
133223,
133225,
133226,
133228,
133229,
133234,
},
["Raggio Energetico"] = {
133214,
1216342,
1300375,
},
["Spawn Boss Emote"] = {
133217,
},
["Shroud Down Boss Emote"] = {
133218,
},
["Mine dei Goblin"] = {
133219,
133220,
133221,
133235,
},
["Distruggilaser"] = {
133222,
133232,
133233,
133250,
234780,
1259725,
1259736,
1259780,
},
["Dispositivo dei Goblin"] = {
133227,
},
["Schianto a Terra"] = {
133238,
},
["Player Farm - Unstable Portal Shard Complete"] = {
133239,
},
["Player Farm - Unstable Portal Shard Complete Script Cast"] = {
133241,
},
["Player Farm - Unstable Portal Shard Reset Script Cast"] = {
133242,
},
["Player Farm - Unstable Demon Ping"] = {
133243,
},
["Caricamento Dati d'Assedio"] = {
133244,
},
["Configurazione Assedio"] = {
133245,
133257,
133301,
133337,
},
["Frammento del Portale di Orgrimmar"] = {
133247,
136259,
},
["Stand Variation 1 Loop"] = {
133252,
},
["Collisione"] = {
133254,
133255,
234501,
293544,
293545,
293720,
1228292,
1247198,
},
["Fenomeno Blu"] = {
133262,
133263,
1279412,
},
["Frammento del Portale di Roccavento"] = {
133266,
136258,
},
["Fuoco della Squadra Mortaio"] = {
133267,
133358,
133857,
},
["Evocazione: Ologramma Epicus"] = {
133269,
},
["Evocazione: Bersaglio Carica"] = {
133270,
},
["Frammento del Portale di Picco del Tuono"] = {
133271,
136257,
},
["Frammento del Portale di Sepulcra"] = {
133272,
136256,
},
["Frammento del Portale di Lunargenta"] = {
133273,
136253,
},
["Frammento del Portale di Forgiardente"] = {
133274,
136255,
},
["Frammento del Portale di Darnassus"] = {
133275,
136254,
},
["Frammento del Portale di Exodar"] = {
133276,
136252,
},
["Configure Siege - Clean Up"] = {
133280,
},
["Preparazione Immersione"] = {
133281,
},
["Messaggio di Meccatork"] = {
133283,
},
["Completamento Immersione"] = {
133284,
},
["Ping Jinyu"] = {
133285,
},
["Attizzatoi Roventi"] = {
133286,
133287,
},
["Segreti Sconvenienti"] = {
133288,
},
["Fiamme della Gloria Perduta"] = {
133289,
133292,
},
["Respiro della Gloria Perduta"] = {
133290,
133310,
133334,
},
["Fiamme Instabili"] = {
133294,
133299,
133303,
133430,
133531,
134740,
134744,
160639,
279899,
279900,
279902,
401394,
1309931,
1309932,
},
["Clear Smoke From Queue"] = {
133295,
},
["Riddoh Frenetico"] = {
133296,
},
["Fumetto"] = {
133297,
140584,
140722,
140812,
206770,
211565,
383101,
384528,
394090,
394125,
394142,
},
["Conseguenza del Raggio Riduttore"] = {
133306,
},
["Imbracatura del Soldato"] = {
133307,
},
["Progresso Costruzione dei Jinyu"] = {
133311,
},
["Raggio del Bersaglio"] = {
133316,
},
["Periodic Construction Check"] = {
133317,
133850,
134087,
134568,
135262,
},
["Costruzione Barra del Movimento"] = {
133318,
133852,
134088,
134569,
135270,
},
["Bombardamento a Tappeto"] = {
133329,
472627,
472628,
472629,
1231792,
},
["Effetto Respinta Indietro"] = {
133331,
},
["Evocazione: Ba-Bomba"] = {
133340,
133367,
},
["Kersplosione"] = {
133342,
},
["Folgore Vile"] = {
133345,
},
["Zona Oscura"] = {
133346,
133349,
},
["Morte del Custode di Terracotta"] = {
133353,
},
["Raggio Demolitore Fotoplasmico"] = {
133357,
133361,
},
["Fiamme Rabbiose"] = {
133359,
134543,
134545,
134717,
134718,
},
["Ricombinatore Megafantastico"] = {
133362,
},
["Dinamite Elettrica"] = {
133363,
133576,
1264968,
},
["Cervo Impilabile"] = {
133370,
136136,
},
["Evocazione: Cervo Impilabile"] = {
133371,
},
["Cancel Tenwu Fight Aura"] = {
133374,
},
["Cancel Nurong Fight Aura"] = {
133375,
},
["Cancel Lao-Chin Fight Aura"] = {
133376,
},
["Potere Travolgente"] = {
133379,
139368,
171480,
197432,
206623,
206657,
206658,
206664,
206665,
206668,
211927,
219823,
221655,
221656,
228770,
237139,
282914,
320780,
320782,
320785,
320786,
329605,
329607,
329831,
336225,
342359,
350146,
351064,
351086,
351108,
387279,
387283,
422594,
},
["Training Bell Pole Exit Exclusion Aura"] = {
133381,
},
["Ben Equipaggiato"] = {
133383,
134104,
134474,
134802,
134888,
158264,
283315,
},
["Infusione Potere"] = {
133384,
},
["Peasant w/ Wood Flee"] = {
133389,
},
["Fleeing Peasant Wood Summon"] = {
133390,
},
["Woodpile Transform"] = {
133391,
},
["Well Supplied Bunny Report"] = {
133392,
134108,
134625,
},
["Barilotti di Polvere"] = {
133393,
},
["Esplosione della Polvere da Sparo"] = {
133395,
},
["Evocazione: Cristalli Energetici"] = {
133398,
133399,
133639,
133648,
},
["Detonazione di Potere"] = {
133400,
},
["Clear Player Auras"] = {
133401,
},
["Distruzione Provviste dell'Orda"] = {
133402,
},
["Provviste in Fiamme"] = {
133403,
150426,
171861,
},
["Provviste dell'Orda"] = {
133404,
},
["Scintilla Meccanica"] = {
133405,
},
["Evocazione: Presenza della Gru"] = {
133409,
},
["Presenza della Gru"] = {
133410,
},
["Evocazione: Presenza del Granchio"] = {
133411,
},
["Presenza del Granchio"] = {
133412,
},
["Evocazione: Presenza della Tigre"] = {
133413,
},
["Presenza della Tigre"] = {
133414,
},
["Portale Instabile"] = {
133415,
133417,
133514,
133515,
133516,
133517,
207139,
226797,
255802,
255804,
255805,
464998,
464999,
1272599,
1272601,
1272602,
1272611,
},
["Refresh Purchasable Bonus"] = {
133416,
},
["Fuga del Grunt Korkog"] = {
133419,
},
["Teletrasporto: Approdo del Leone"] = {
133420,
},
["Teletrasporto: Accampamento dei Goblin"] = {
133421,
},
["Teletrasporto: Fuoco Celeste"] = {
133422,
192465,
},
["Teletrasporto: Presidio del Dominio"] = {
133423,
},
["Spruzzo di Catrame"] = {
133424,
},
["Luce del Guardiano"] = {
133426,
},
["Enchant Test Finding Instant Procs"] = {
133429,
},
["Well Fed Bunny Report - JINYU"] = {
133431,
},
["Backpack Visual"] = {
133445,
141258,
189107,
219748,
243686,
344606,
},
["Cave Discovery Trigger"] = {
133453,
},
["Water Walking Area Trigger"] = {
133454,
},
["Supremazia dell'Orda"] = {
133455,
134956,
},
["Supremazia dell'Alleanza"] = {
133456,
134946,
},
["Sovraccarico Esplosivo"] = {
133458,
133459,
439744,
},
["Eroe di Azeroth"] = {
133460,
},
["Frantumazione Cassa"] = {
133462,
170058,
},
["Razzo Esplosivo"] = {
133463,
},
["Aura Prevenzione"] = {
133466,
},
["Rivincita del Defunto"] = {
133467,
},
["Potere dei Mogu"] = {
133468,
133475,
133869,
138013,
138017,
},
["Oloproiettore del Principe del Commercio"] = {
133469,
},
["Potenziamento della Runa dei Mogu"] = {
133471,
},
["Potere dei Mogu Corrotto"] = {
133472,
133477,
134037,
134038,
136265,
},
["Spararpioni Infuocato"] = {
133473,
},
["Impatto Lancia delle Fiamme"] = {
133474,
},
["Robot Scavatore Modificato"] = {
133476,
134130,
},
["Generazione Brulicatori Corrotti"] = {
133478,
133490,
},
["Asfissiaspie"] = {
133479,
},
["Trasformazione Capo Paracadutista"] = {
133487,
},
["Jinyu Trap Attack - Boss Emote"] = {
133497,
},
["Protezione Oscura"] = {
133499,
133500,
263654,
270421,
366139,
},
["Viverna Esplosiva"] = {
133502,
},
["Trasformazione Paracadutista"] = {
133503,
},
["Viverna Morbida Esplosiva"] = {
133504,
},
["Bomba Incendiaria degli Acqualorda"] = {
133505,
},
["Bomba Incendiaria!"] = {
133507,
},
["Fill Fel Bar"] = {
133509,
},
["Cancel Fel Bar"] = {
133510,
},
["Fel Infusion: Kill Credit"] = {
133511,
},
["Docks Sentry Point Tracker Aura"] = {
133512,
},
["Test Area Trigger"] = {
133518,
},
["Mercenario Assoldato"] = {
133519,
133520,
133521,
133522,
133523,
133524,
133525,
133718,
133719,
133720,
133721,
133722,
133723,
133724,
},
["Inspired Bunny Report"] = {
133526,
133930,
134117,
135420,
},
["Armatura Instabile"] = {
133527,
133532,
},
["Barracks Floor 2 Sentry Point Tracker Aura"] = {
133528,
},
["Precious Resource: Oil Leak"] = {
133529,
},
["Precious Resource Trigger"] = {
133534,
},
["Piazzamento Sentinella"] = {
133536,
133543,
133544,
344266,
464277,
},
["Force Cast Attacker Summon"] = {
133537,
},
["Urlo di Battaglia Echeggiante"] = {
133540,
},
["Cenno di Lamalesta"] = {
133541,
},
["Vincolo del Giuramento Elementale"] = {
133545,
},
["Valor's Edge - Burning"] = {
133546,
},
["The Defiant - Burning"] = {
133547,
},
["Remove Mod Aura Vision"] = {
133549,
135487,
136974,
},
["Indicatore di Raggio"] = {
133550,
},
["Sabotaggio Deposito di Polvere da Sparo"] = {
133552,
},
["Boat Targeting Dummy"] = {
133553,
},
["Periodic Boat Targetting Dummy Trigger"] = {
133554,
},
["Teletrasporto: Santuario delle Due Lune"] = {
133560,
},
["Bersaglio Eruzione dello Sha"] = {
133561,
133562,
},
["Teletrasporto: Santuario delle Sette Stelle"] = {
133563,
},
["Visualizzazione Torcia"] = {
133569,
},
["Beach Explosion"] = {
133571,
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
["Fill Fel: Forcecast"] = {
133578,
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
["Warboat Wake"] = {
133583,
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
["Cast Water Walking on Self"] = {
133589,
},
["Banchetto del Presidio del Dominio"] = {
133590,
133591,
},
["Parassita Oscuro"] = {
133597,
},
["Raccolta Ferro"] = {
133599,
},
["Caduto"] = {
133600,
149860,
155068,
172631,
205515,
208774,
210728,
210729,
227567,
282514,
289548,
296829,
297911,
378118,
383718,
451306,
471265,
471269,
1293353,
},
["Penalità Durumu 2A"] = {
133601,
},
["Penalità Durumu 2B"] = {
133602,
},
["Tamburo a Sei Colpi"] = {
133604,
},
["Gathering Iron - Force Cast"] = {
133605,
},
["Cosmetic - Large Puff Of Smoke"] = {
133616,
},
["Egg Hatch Trigger"] = {
133620,
},
["Spawn Corrupted Swarmling"] = {
133621,
},
["Trigger Nearby Eggs"] = {
133622,
},
["Fuoco Cecchino Anti-aereo"] = {
133623,
},
["Allerta Cecchini"] = {
133624,
},
["If Flying, Alert Snipers"] = {
133625,
},
["Runnin' On Empty Trigger Gossip"] = {
133626,
},
["Perizia Acuta"] = {
133630,
},
["Item - Attacks Proc Mastery"] = {
133631,
146313,
165825,
},
["Lavoro Manuale"] = {
133632,
},
["Trigger JINYU Trap: Master"] = {
133637,
},
["Trappola dei Jinyu"] = {
133640,
133641,
133642,
133643,
133644,
133645,
},
["Tracciatore Missile"] = {
133646,
},
["Riduzione Minaccia Vol'jin"] = {
133647,
},
["Rooooooovina!"] = {
133649,
133650,
133651,
},
["Crate Visual"] = {
133652,
},
["Trigger Driver to Throw Bomb"] = {
133657,
},
["Summon Bubble-Trap Vehicle"] = {
133659,
},
["Trasformazione Chiazza di Sangue"] = {
133660,
},
["Placeholder Spell"] = {
133665,
133666,
133667,
133668,
133669,
},
["Luce Blu"] = {
133672,
133675,
133677,
133678,
134122,
134236,
136119,
139126,
401177,
1282436,
},
["Tracciamento Bachi"] = {
133673,
133674,
},
["Autodistruzione!"] = {
133679,
},
["Trap Prevention Aura"] = {
133680,
},
["Guardia Reclutata"] = {
133690,
133691,
133692,
133693,
133745,
133746,
133747,
133748,
134400,
134401,
134402,
134403,
203894,
},
["Reclutamento Guardie"] = {
133695,
133696,
133697,
133698,
134404,
134405,
},
["Summon Ambusher - Precious Resource"] = {
133699,
},
["Summon Ambusher - Runnin' On Empty"] = {
133701,
},
["Evocazione: Runa dei Mogu"] = {
133706,
},
["Vol'jin Boat Trigger"] = {
133709,
133761,
},
["Impatto del Fuoco di Contraerea"] = {
133710,
},
["Fuoco di Contraerea"] = {
133711,
},
["Accensione Fuoco di Segnalazione"] = {
133712,
},
["Uccisione Aggressore"] = {
133715,
},
["Banchetto dell'Approdo del Leone"] = {
133727,
133791,
},
["Luce Rossa"] = {
133731,
133732,
133733,
133734,
134123,
136120,
139128,
},
["Luce Gialla"] = {
133737,
133738,
133739,
133740,
134124,
136121,
139129,
},
["Indagine"] = {
133749,
133750,
138055,
138074,
242005,
242370,
242852,
243657,
244078,
253366,
256564,
272251,
272253,
272254,
286512,
314470,
314471,
314472,
315056,
315062,
315063,
326915,
326923,
330099,
330472,
342106,
342107,
342113,
342116,
350689,
352672,
356277,
357689,
370560,
372291,
372319,
374011,
374894,
382035,
383989,
384743,
384798,
403462,
403469,
406433,
410344,
411050,
412937,
432246,
433617,
435847,
440479,
451809,
456209,
459727,
469021,
473022,
473269,
1224502,
1226973,
1231283,
1231285,
1231286,
1241194,
1241196,
1241199,
1241200,
1241813,
1244868,
1245467,
1268821,
1269199,
1271450,
1271526,
1271808,
1286593,
1286594,
1286595,
1286597,
1286598,
1286600,
1286973,
1288807,
1291907,
1294529,
1297364,
1298252,
1303236,
},
["Sguardo Torvo"] = {
133765,
},
["Taglio Arterioso"] = {
133768,
278396,
},
["Petrifying Gaze"] = {
133769,
133770,
133772,
},
["Marker Dummy Aura"] = {
133773,
},
["Disintegration Beam"] = {
133775,
133776,
136316,
136317,
136318,
},
["Raggio Disintegratore"] = {
133778,
134169,
175275,
183653,
183656,
207980,
207981,
310341,
310347,
1215197,
1215226,
1215228,
1215481,
1215488,
1215517,
1215830,
1236979,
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
["Sguardo Persistente"] = {
133792,
133793,
134040,
134626,
138467,
140495,
194942,
194945,
194946,
196460,
196502,
196503,
196504,
201395,
201396,
392193,
1215490,
1215494,
1215585,
1296964,
1296965,
},
["Evocazione: Visioni"] = {
133797,
},
["Ping Gnomes"] = {
133799,
},
["Metallo Pesante"] = {
133800,
134955,
135078,
152517,
152519,
152770,
152772,
189266,
189267,
448416,
},
["Nova della Morte"] = {
133804,
318900,
344875,
456346,
1215096,
},
["Stendardo in Fiamme"] = {
133805,
255736,
},
["Apertura Tomo"] = {
133806,
},
["Spruzzo di Mercurio"] = {
133809,
133810,
},
["Scarica di Prossimità"] = {
133811,
},
["Evocazione: Paracadutista"] = {
133812,
136188,
},
["Evocazione: Trappola Serpente"] = {
133814,
},
["Evocazione: Assistente Goob"] = {
133815,
133862,
},
["Argentovivo"] = {
133816,
197479,
197481,
},
["Frantumazione Devastante"] = {
133817,
133819,
133820,
149599,
155992,
158053,
159142,
165944,
168766,
169736,
169737,
186777,
186779,
186780,
239439,
251921,
301135,
301145,
301146,
301148,
301150,
301156,
302964,
343911,
356306,
372730,
382592,
382593,
382723,
384400,
408969,
408972,
408973,
1218457,
1305213,
},
["Lancio Legna"] = {
133818,
258362,
443803,
443804,
},
["Stack 'Em High! - Quest Credit"] = {
133821,
},
["Stack 'Em High - Goob Carrying Lumber - 1"] = {
133824,
},
["Cono"] = {
133827,
133828,
133829,
1213927,
},
["Visage Tracker"] = {
133835,
},
["[DND] Wolf Elite Visual"] = {
133836,
},
["Scherno di Hekima"] = {
133837,
142623,
434884,
},
["Stack 'Em High - Goob Carrying Lumber - 2"] = {
133842,
},
["Stack 'Em High - Goob Carrying Lumber - 3"] = {
133846,
},
["Stack 'Em High - Goob Carrying Lumber - 4"] = {
133848,
},
["GNOME Construction Progress"] = {
133849,
},
["Stack 'Em High - Goob Carrying Lumber - 5"] = {
133851,
},
["Stack 'Em High - Goob Carrying Lumber - 6"] = {
133853,
},
["Stack 'Em High - Goob Carrying Lumber - 7"] = {
133854,
},
["Stendardi dell'Alleanza"] = {
134136,
134147,
},
["Stack 'Em High - Goob Carrying Lumber - 8"] = {
133855,
},
["Stack 'Em High - Goob Carrying Lumber - 9"] = {
133856,
},
["Harden Skin Check"] = {
133861,
},
["Abandon \"Stack 'Em High\" Clean Up"] = {
133863,
},
["\"Stack 'Em High\" - Completion Trigger"] = {
133864,
},
["Harden Skin Cancel"] = {
133865,
},
["Well Fed Bunny Report - GNOME"] = {
133866,
},
["Stack 'Em High - Completion Trigger"] = {
133867,
},
["Force Cast - Stack 'Em High - Completion Trigger"] = {
133868,
},
["Stack 'Em High - Completion Trigger to Trixel"] = {
133871,
},
["Force Cast - Stack 'Em High - Completion Trigger to Quickchop"] = {
133872,
},
["Lumber Collection Tracking Complete"] = {
133873,
},
["Ben Lubrificato"] = {
133876,
135075,
},
["Well Lubricated Bunny Report"] = {
133877,
},
["Raccolta Olio di Serpente"] = {
133878,
},
["Vesti Ratto Vile"] = {
133881,
},
["Meccanofulminatore Gnomesco"] = {
133882,
133885,
133886,
133934,
133935,
},
["Nave in Fiamme"] = {
133884,
222247,
236531,
},
["Raggio Curatore"] = {
133889,
},
["Campo di Protezione"] = {
133890,
285339,
303048,
331315,
331322,
331344,
341382,
341384,
341525,
341527,
348547,
},
["Fuochi della Furia"] = {
133893,
},
["Polvere di Lavoro"] = {
133906,
},
["Trasformazione Dispositivo"] = {
133907,
},
["Attivatore Bomba a Gas"] = {
133914,
},
["Summon Alliance Supply Drop"] = {
133921,
},
["Bombe!"] = {
133922,
277459,
277462,
},
["Gnome Trap Attack - Boss Emote"] = {
133924,
},
["Goblin Carrying Lumber"] = {
133927,
},
["Piazzamento Robobomba"] = {
133932,
},
["Così Circospetto"] = {
133936,
},
["Occhiali a Infrarossi \"Nuovi\" e \"Migliorati\""] = {
133937,
133938,
},
["Soffio Roccioso Furioso"] = {
133939,
133946,
},
["Remove Goggles Aura"] = {
133940,
},
["Trigger GNOME Trap: Master"] = {
133947,
},
["Trappola GNOMO"] = {
133948,
133949,
133950,
133951,
133952,
133953,
},
["Telecomando Esplosivo Universale"] = {
133955,
},
["Strillabacche"] = {
133956,
},
["Esplosione Orco"] = {
133959,
},
["Corto Circuito!"] = {
133961,
},
["Force Cast - Explode the Machine"] = {
133962,
},
["Scambio Arma"] = {
133966,
},
["Inherit Vehicle's Threat List"] = {
133967,
},
["Bombardiere"] = {
133968,
277255,
},
["Blocco del Guscio"] = {
133971,
140054,
},
["Goremaw Spawned - Boss Emote"] = {
133972,
},
["Morian Spawned - Boss Emote"] = {
133973,
},
["Guscio Rotante"] = {
133974,
134011,
140443,
},
["Fendente di Giada"] = {
133976,
},
["Soldier Area Trigger"] = {
133978,
},
["Detonatore"] = {
133979,
220131,
},
["Esplosione Detonatore"] = {
133980,
},
["Tocco Purificante"] = {
133985,
},
["Undo Sha Transform FX Right Arm"] = {
133987,
},
["Threat to All Players"] = {
133988,
},
["Undo Sha Transform FX Left Arm"] = {
133995,
},
["Non Hai Una Bella Cera..."] = {
133996,
},
["Accensione Carrello"] = {
133999,
},
["Varian Interact Spell"] = {
134009,
},
["Ricordo di Torvaluna"] = {
134013,
140217,
},
["Evocazione: Prole dell'Oscurità"] = {
134014,
},
["Jinyu Trap COMPLETION SPELL"] = {
134015,
},
["Gnome Trap COMPLETION SPELL"] = {
134016,
},
["Pandaren Trap COMPLETION SPELL"] = {
134017,
},
["Night Elf Trap COMPLETION SPELL"] = {
134018,
},
["Dwarf Trap COMPLETION SPELL"] = {
134019,
},
["Human Trap COMPLETION SPELL"] = {
134020,
},
["Bombardamento Aereo"] = {
134021,
338695,
338696,
338697,
440263,
440283,
},
["Aura Controllo Mortaio"] = {
134022,
},
["Ricordo di Spinaguzza"] = {
134023,
140216,
},
["Pietra del Ritorno di Vol'jin"] = {
134026,
},
["Sguardo"] = {
134029,
},
["Calcio al Guscio"] = {
134030,
134031,
134073,
},
["Fermezza della Birra"] = {
134033,
},
["Ricordo di Landa Fatua"] = {
134039,
140215,
},
["The Might of the Warchief: Gro'tash Kill Credit"] = {
134041,
},
["The Might of the Warchief: Trigger Garrosh - Gro'tash Found"] = {
134042,
},
["The Might of the Warchief: Trigger Garrosh - Grizzle Found"] = {
134043,
},
["Rabbia della Birra"] = {
134045,
},
["Evocazione: Favore della Tempesta"] = {
134047,
},
["Cavalcata della Tempesta"] = {
134048,
},
["The Might of the Warchief: Grizzle Kill Credit"] = {
134049,
},
["Velocità della Birra"] = {
134050,
},
["Forcecast Ride the Tempest"] = {
134051,
},
["Difesa della Birra"] = {
134052,
},
["Invasore di Darnassus"] = {
134053,
},
["The Horde is Family - Abandon"] = {
134054,
134669,
},
["Teletrasporto dei Predatori del Sole"] = {
134055,
},
["Ping Dwarves"] = {
134063,
},
["The Might of the Warchief: Summon Garrosh Guardian"] = {
134064,
},
["Hydra Boss Status Checker"] = {
134065,
},
["The Might of the Warchief: Trigger Gro'tash Salute"] = {
134067,
},
["The Might of the Warchief: Trigger Grizzle 01"] = {
134068,
},
["The Might of the Warchief: Trigger Grizzle 02"] = {
134069,
},
["Morte della Testa"] = {
134072,
134095,
},
["Stealing the Bells Phase"] = {
134074,
},
["Teletrasporto Rapido"] = {
134075,
},
["Darnassus Invasion: Credit"] = {
134076,
},
["Agopuntura"] = {
134077,
},
["The Might of the Warchief: Summon Garrosh Guardian Nearby"] = {
134078,
},
["Horde Safety Bubble Phase"] = {
134079,
},
["Focalizzata"] = {
134080,
134220,
134230,
},
["Vedi Agopuntura"] = {
134081,
},
["Domination Point: Horde Landing Cinematic [UNUSED]"] = {
134082,
},
["Domination Point: Teleport and Phase Update"] = {
134083,
},
["Vincolazione Spirituale"] = {
134084,
},
["Cosmetic - Crystalsong Sparkles (1.25)"] = {
134085,
},
["Progresso Costruzione dei Nani"] = {
134086,
},
["Meet the Scout: Garrosh Lands"] = {
134089,
136170,
},
["Concussione del Guscio"] = {
134091,
134092,
136431,
},
["Fornitura di Cibo"] = {
134093,
},
["Soluzione al Problema"] = {
134096,
},
["Well Fed Bunny Report - DWARF"] = {
134097,
},
["Distruzione Cosciotto Carnoso"] = {
134098,
},
["Distruzione Razioni da Battaglia"] = {
134100,
},
["Fornitura di Legna"] = {
134103,
},
["Distruzione Radice Fragile"] = {
134105,
},
["Rilevazione Impulso"] = {
134109,
},
["Ricerca di Intrusi"] = {
134110,
},
["Bubble Trap Death Aura"] = {
134114,
},
["Dwarf Trap Attack - Boss Emote"] = {
134115,
},
["Shield Channel Point State"] = {
134121,
},
["Distintivo dell'Approdo del Leone"] = {
134125,
},
["Distintivo del Presidio del Dominio"] = {
134126,
},
["Combattente dell'Orda"] = {
134127,
},
["Combattente dell'Alleanza"] = {
134128,
},
["Stendardi dell'Orda"] = {
134131,
134141,
},
["Cassa di Roditori"] = {
134132,
134137,
134142,
134148,
},
["Obelisco dell'Inganno"] = {
134133,
134138,
134143,
134149,
},
["Altare della Visione Mentale"] = {
134134,
134139,
134144,
134150,
},
["Robot Scavatori Modificati"] = {
134135,
134140,
134146,
134151,
},
["Teletrasporto Aeronave"] = {
134152,
},
["Fornitura Munizioni"] = {
134153,
267561,
},
["Carico per l'Orso"] = {
134155,
134160,
134479,
},
["Distruzione Palla di Cannone Inesplosa"] = {
134161,
},
["Loaded for Bear Bunny Report"] = {
134162,
},
["Teletrasporto Nave"] = {
134163,
},
["Tiro a Grappolo"] = {
134164,
246140,
246148,
246151,
246158,
248730,
268081,
268082,
},
["Selvaggia"] = {
134165,
134166,
134167,
134168,
134184,
134185,
134213,
134215,
137750,
137751,
137752,
137753,
},
["Effetto Raffica"] = {
134170,
},
["Evocazione: Testa Infuocata Principale"] = {
134176,
},
["Evocazione: Testa Gelida Principale"] = {
134177,
},
["Evocazione: Testa Velenosa Principale"] = {
134178,
},
["Evocazione: Testa Arcana Principale"] = {
134179,
},
["Osserva! Birra Metallica!"] = {
134180,
},
["Miniera di Mana dei Predatori del Sole"] = {
134181,
},
["Create Sunreaver Mana Mine Area Trigger"] = {
134182,
},
["Sunreaver Mana Mine Poke Trigger"] = {
134183,
},
["Calcio Volante della Scimmia"] = {
134187,
},
["Posto Riservato Testa"] = {
134189,
},
["Trigger DWARF Trap: Master"] = {
134190,
},
["Trappola NANO"] = {
134191,
134192,
134193,
134194,
134195,
134196,
},
["Movimento della Testa"] = {
134197,
},
["Ping Cannon 01"] = {
134198,
},
["Ping Cannon 02"] = {
134199,
},
["Ping Cannon 03"] = {
134200,
},
["Ping Cannon 00"] = {
134201,
},
["Rispettato dai Linguamorta"] = {
134206,
},
["Evocazione: Brandello d'Anima Famelico"] = {
134207,
},
["Fenditura dell'Anima"] = {
134208,
182954,
184591,
184606,
184611,
184619,
184628,
184631,
188288,
189247,
239001,
239004,
247957,
336806,
336807,
336809,
338599,
338601,
342328,
344864,
452436,
},
["Memoria del Reliquiario"] = {
134210,
},
["Generazione del Reliquiario"] = {
134211,
},
["Deaggro > 60yds"] = {
134218,
153565,
326652,
326653,
},
["Fronte della Testa"] = {
134221,
},
["Hopping Gost Summon Visuals"] = {
134226,
},
["Evocazione: Fantasma Saltellante"] = {
134227,
},
["Kill Credit: Anduin Escort"] = {
134228,
},
["Spirit Release"] = {
134229,
},
["Despawn Spirit Summon Bunnies"] = {
134231,
},
["Death Beam Visual"] = {
134238,
136217,
},
["Furia di Meng-Do"] = {
134240,
},
["Consapevolezza di Gen-Li"] = {
134241,
},
["Gelosia del Campione"] = {
134242,
},
["Teletrasporto Selvaggio"] = {
134243,
},
["Set Health Relative to Master"] = {
134246,
},
["Spazzata Tonante"] = {
134249,
},
["Impatto Folle"] = {
134250,
134478,
},
["Jump to target"] = {
134253,
140575,
},
["Evocazione: Maestro della Birra Metallica"] = {
134254,
},
["Insudiciato"] = {
134255,
1315378,
134256,
138309,
153413,
228650,
325994,
326437,
336415,
411117,
445811,
},
["Evocazione: Pozza di Bolo"] = {
134259,
139020,
139285,
139286,
140578,
},
["Percezione del Sapore"] = {
134261,
134262,
},
["Barile della Fratellanza"] = {
134263,
},
["Test Current Location"] = {
134264,
},
["Affondo Sferzante Hozen"] = {
134275,
},
["Kill Credit: The Monkey King"] = {
134276,
},
["Destroy All Punder"] = {
134278,
},
["Valutazione"] = {
134280,
418456,
},
["Profumo Gradevole"] = {
134281,
},
["Colonia Scadente"] = {
134282,
},
["Rubino Costoso"] = {
134283,
},
["Zaffiro Sfavillante"] = {
134284,
},
["Statuetta di Micio di Giada"] = {
134285,
},
["Collana di Rubino"] = {
134286,
},
["Collana di Pietra della Magia"] = {
134287,
},
["Anello con Diamante"] = {
134288,
137372,
},
["Anello di Rubino"] = {
134289,
},
["Anello d'Oro"] = {
134290,
},
["Piccola Pila di Monete d'Oro"] = {
134291,
},
["Grande Pila di Monete d'Oro"] = {
134292,
},
["Calice d'Oro"] = {
134293,
},
["Statua d'Alto Elfo"] = {
134294,
},
["Pozione d'Oro"] = {
134295,
},
["Piatto d'Oro"] = {
134296,
},
["Gomitolo"] = {
134297,
},
["Gioielli di Famiglia"] = {
134298,
},
["Ritratto Elaborato"] = {
134300,
},
["Manette di Corda"] = {
134301,
},
["Scudo Orchesco Antico"] = {
134302,
},
["Lama Runica"] = {
134303,
256921,
256922,
337680,
338469,
1244907,
1270858,
},
["Ping My Summoner"] = {
134317,
},
["Saccheggio!"] = {
134323,
},
["Covato"] = {
134335,
134347,
},
["Caduta Piume"] = {
134338,
140016,
},
["Ali di Dedalo"] = {
134339,
140014,
},
["Interrotto"] = {
134340,
},
["Fiducia di Akama"] = {
134342,
},
["Globo Acido"] = {
134343,
134344,
},
["Spawn - Ride Demon Creator Vehicle"] = {
134348,
},
["Golem dei Cieli"] = {
134359,
139192,
},
["Caduta Massi"] = {
134364,
134365,
134475,
134476,
134539,
134849,
134915,
140431,
208294,
208295,
441798,
441799,
442092,
442102,
442103,
442116,
442166,
462947,
462948,
462949,
463890,
463892,
463893,
463896,
1219236,
},
["Graffio d'Artiglio"] = {
134366,
163716,
203800,
251176,
259374,
264681,
270331,
271145,
311109,
317077,
330815,
331045,
331072,
340016,
384366,
1232354,
1264398,
},
["Corrente Discendente"] = {
134370,
199345,
199348,
199351,
214340,
214342,
215024,
220855,
396012,
396014,
396015,
},
["Dwarf Trap Complete - Boss Emote"] = {
134371,
},
["Culmine"] = {
134374,
},
["Stridio"] = {
134375,
138923,
138926,
152360,
153896,
153898,
158549,
158558,
166772,
166773,
166945,
167364,
167366,
167367,
167953,
176662,
176730,
223565,
248298,
255597,
256053,
256473,
256625,
271146,
311130,
311131,
311132,
330386,
331065,
385029,
392586,
1251461,
1271078,
1293755,
},
["Penne Taglienti"] = {
134380,
134381,
138052,
138620,
138638,
138639,
138650,
140801,
140934,
158540,
158542,
158564,
158567,
311110,
311112,
311117,
330699,
330702,
},
["Barone del Petrolio"] = {
134382,
},
["Ordine dei Mogu"] = {
134383,
134934,
},
["Bombafritz"] = {
134384,
134387,
},
["Evocazione: Bombafritz"] = {
134386,
},
["Teletrasporto Uscita dall'Aereo dell'Orda"] = {
134388,
},
["Cenere"] = {
134389,
134390,
134391,
184833,
186015,
316820,
355559,
356198,
393785,
405654,
405655,
},
["Traccia di Guano"] = {
134397,
134398,
142466,
196237,
196238,
},
["Attivatore Cenere"] = {
134406,
134629,
},
["Ray of Frost Trigger"] = {
134407,
134630,
},
["Attivatore Pioggia Acida"] = {
134408,
134631,
},
["Attivatore Bomba Fatua"] = {
134409,
134632,
},
["Permanent Feign Death (Death Var 1 Anim Kit + Stun)"] = {
134413,
},
["Radula Abrasiva"] = {
134414,
},
["Divorato"] = {
134415,
150892,
150983,
151330,
180018,
236014,
236066,
412422,
1232272,
1234344,
1247180,
1252049,
1276292,
1310096,
},
["Frantumazione Giada"] = {
134416,
},
["Release the Monkey King"] = {
134417,
134418,
},
["Marchio del Cacciatore Verde"] = {
134419,
},
["Fight the Jade Warlord"] = {
134420,
},
["Evocazione: Genn Mantogrigio"] = {
134435,
197648,
},
["Evocazione: Chiaroveggente Nobundo"] = {
134436,
217895,
},
["Evocazione: Tyrande Soffiabrezza"] = {
134437,
},
["Evocazione: Jaina Marefiero"] = {
134438,
},
["Force Cast Summon Farseer Nobundo"] = {
134441,
},
["Force Cast Summon Genn Greymane"] = {
134442,
},
["Force Cast Summon Jaina Proudmoore"] = {
134443,
},
["Force Cast Summon Tyrande Whisperwind"] = {
134444,
},
["Force Cast Summon Sha"] = {
134445,
},
["Generazione Larva"] = {
134446,
},
["Pietra Evolutiva Rara Elementale"] = {
134448,
},
["Destino Mutevole"] = {
134452,
},
["Evocazione: Re Varian"] = {
134468,
},
["Force Cast Summon King Varian"] = {
134469,
},
["Luciferasi"] = {
134470,
134472,
139536,
},
["Ping Pandaren"] = {
134471,
},
["Abbandono Cuore dell'Alleanza"] = {
134480,
},
["Corpse Spider Spawn"] = {
134481,
},
["Pietra Evolutiva Rara Bestiale"] = {
134482,
},
["Corpse Spider Web Spawn"] = {
134483,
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
["Completamento Cuore dell'Alleanza"] = {
134493,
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
["Head Recently Cast"] = {
134500,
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
["Head Trigger Cast"] = {
134507,
},
["Pietra Evolutiva Epica Acquatica"] = {
134508,
},
["Stasi Sha"] = {
134511,
},
["Pietra Evolutiva Epica Bestiale"] = {
134512,
},
["Generatore Sha"] = {
134513,
},
["Pietra Evolutiva Epica Animale"] = {
134514,
},
["Pietra Evolutiva Epica Dragoide"] = {
134515,
},
["Pietra Evolutiva Epica Elementale"] = {
134516,
},
["Pietra Evolutiva Epica Volante"] = {
134517,
},
["Pietra Evolutiva Epica Umanoide"] = {
134518,
},
["Pietra Evolutiva Epica Magica"] = {
134519,
},
["Pietra Evolutiva Epica Meccanica"] = {
134520,
},
["Pietra Evolutiva Epica Non Morta"] = {
134521,
},
["Vestito per Uccidere"] = {
134522,
222256,
394011,
},
["Ambient Corpse Spider Spawn"] = {
134523,
},
["Ambient Corpse Anchor Spawn"] = {
134529,
218079,
},
["Filo di Ragnatela"] = {
134531,
192703,
218072,
218203,
},
["Emozione Pura"] = {
134533,
},
["Spirito Rabbioso"] = {
134534,
},
["Scivoloso"] = {
134536,
142753,
229141,
},
["Micio Cinereo"] = {
134538,
},
["Muco Acido"] = {
134540,
},
["Segnalatore Bomba"] = {
134541,
},
["Urlo di Guerra di Malogrido"] = {
134542,
},
["Ruins Portal Click"] = {
134550,
},
["Spawn Conversation Stalker"] = {
134553,
134575,
135777,
},
["Party Trigger"] = {
134557,
},
["Musica dell'Orotron"] = {
134558,
134559,
},
["Evocazione: Discorso di Lor'themar"] = {
134560,
},
["Cancel Lor'themar Speech"] = {
134561,
},
["Sparkrocket Portal Click"] = {
134562,
},
["Borsellino del Combattente"] = {
134565,
},
["Borsellino Stracolmo del Combattente"] = {
134566,
},
["Progresso Costruzione dei Pandaren"] = {
134567,
},
["Destriero del Vento Rapido"] = {
134573,
},
["Ricordo della Sommità"] = {
134574,
},
["Icewall Spawn Spell"] = {
134576,
137361,
},
["Lion's Landing Defense Skybox"] = {
134578,
},
["Tracciatore Distanza"] = {
134579,
},
["5.1 Intro Quest - Horde"] = {
134582,
},
["5.1 Intro Quest - Alliance"] = {
134583,
},
["Barriera Emozionale"] = {
134584,
},
["Guanti di Bipsi"] = {
134585,
},
["Fine Muro di Ghiaccio"] = {
134586,
},
["Set S.Q.U.A.L.O."] = {
134590,
},
["Summon Conversation Stalker"] = {
134606,
135907,
146318,
147225,
148024,
149898,
151368,
151960,
151961,
154880,
155765,
163818,
165054,
165063,
169046,
},
["Abandon \"The Path Less Traveled\" Clean Up"] = {
134607,
},
["Ingresso nel Tempio Nero"] = {
134608,
},
["Uccisione di Fran e Riddoh"] = {
134612,
},
["Fuochino"] = {
134615,
149880,
},
["Destino di Dalaran"] = {
134617,
},
["The Fate of Dalaran - Credit"] = {
134618,
},
["Vehicle Setup"] = {
134620,
},
["Well Fed Bunny Report - PANDAREN"] = {
134622,
},
["Sfortuna Nera"] = {
134624,
},
["Effetto del Portale: Approdo del Leone"] = {
134627,
},
["+10% Esperienza Mascotte"] = {
134635,
},
["Evocazione: Anomalia Arcana"] = {
134638,
1230132,
},
["Richiamino"] = {
134642,
134701,
},
["Distruzione Barile Smarrito"] = {
134643,
},
["Pietra Evolutiva Rara"] = {
134644,
},
["Pietra Evolutiva Epica"] = {
134645,
},
["Braci Fiammeggianti"] = {
134648,
134756,
134758,
135052,
136330,
137668,
162476,
162477,
162478,
162498,
162558,
381866,
381868,
384773,
426991,
1312669,
},
["Anomaly Visual"] = {
134649,
},
["Muro di Difesa"] = {
134650,
},
["Lion's Landing: Teleport and Phase Update"] = {
134652,
},
["Lion's Landing: Cinematic Aura"] = {
134653,
},
["Detected (Sound)"] = {
134654,
},
["Distruzione Ferro Krasari"] = {
134655,
},
["Hair of the Dog Bunny Report"] = {
134657,
},
["Found Enemy"] = {
134659,
},
["Deposito Fuoco Liquido"] = {
134661,
},
["Raccolta Fuoco Liquido"] = {
134663,
},
["Smangiucchiamento"] = {
134668,
},
["Controllo Ingredienti del Calderone"] = {
134670,
134922,
},
["Creazione Sentinella"] = {
134671,
352660,
},
["Summon Sha - Random - Master"] = {
134672,
},
["Fornitura di Ingredienti del Calderone"] = {
134673,
134684,
134923,
},
["Evocazione: Grande Sha"] = {
134675,
},
["Distruzione Fuoco Liquido"] = {
134676,
},
["Evocazione: Sentinella"] = {
134677,
157546,
213210,
232157,
232166,
232167,
232168,
232172,
232191,
232409,
232416,
232423,
232446,
232447,
232465,
274933,
275634,
275655,
286697,
286707,
291921,
292402,
302473,
339631,
339641,
},
["Fornitura di Metallo"] = {
134680,
},
["Deposito Luppoli della Giungla"] = {
134681,
},
["Distruzione Luppoli della Giungla"] = {
134682,
},
["Evocazione: Frangianime"] = {
134683,
},
["Forcecast Summon Soulbreaker"] = {
134685,
},
["Deposito Acqua Baciata dallo Spirito"] = {
134686,
},
["Distruzione Acqua Baciata dallo Spirito"] = {
134687,
},
["Lucidità"] = {
134689,
134700,
134746,
276989,
349029,
1216178,
},
["Sonnellino"] = {
134690,
134702,
134747,
217017,
229596,
385103,
466728,
},
["Ray of Frost Area Trigger"] = {
134692,
},
["Risveglio Pandaren"] = {
134695,
},
["Effetto Risveglio Pandaren"] = {
134696,
134855,
},
["Mungitura"] = {
134697,
},
["Creazione Latte di Yak Fresco"] = {
134698,
},
["Brewing Visual"] = {
134703,
},
["Pandaren Trap ASLEEP - Boss Emote"] = {
134704,
},
["Update Phase Shift"] = {
134715,
384178,
1216840,
},
["Scommessa sull'Eroe"] = {
134719,
},
["Scommessa sul Mostro"] = {
134720,
},
["Scommessa Vinta"] = {
134723,
356778,
},
["Ricompensa dell'Allibratore"] = {
134724,
134725,
},
["Fatica da Battaglia"] = {
134732,
206868,
207650,
},
["Camuffamento da Kor'kron"] = {
134733,
134734,
134736,
141886,
141892,
141893,
},
["PvP Rules Enabled (HARDCODED)"] = {
134735,
},
["Pick Charge Target Summon Dest"] = {
134737,
},
["Seme Vivente"] = {
134743,
134745,
},
["Fioritura della Terra Benefica"] = {
134748,
},
["Zandalari Spell Focus Cosmetic"] = {
134749,
},
["Near Cone Slice"] = {
134751,
196308,
},
["Near Mid Cone Slice"] = {
134752,
196309,
},
["Mid Cone Slice"] = {
134753,
196310,
},
["Far Mid Cone Slice"] = {
134754,
196311,
},
["Irritazione Oculare"] = {
134755,
140502,
196306,
203064,
203065,
203066,
203067,
203068,
203069,
203070,
203071,
203072,
203073,
203074,
203075,
203076,
203077,
203079,
229954,
229967,
229968,
247330,
247332,
247358,
247360,
253703,
1249587,
},
["Schema Occhio della Sentinella"] = {
134757,
196303,
},
["Proc Test"] = {
134760,
381462,
},
["Pietra Evolutiva Pregiata Animale"] = {
134761,
},
["Begin Day E Questing"] = {
134764,
},
["Ripulitura Frangianime"] = {
134765,
},
["Armi Disponibili"] = {
134766,
},
["Catene della Fede"] = {
134767,
247702,
247730,
},
["Via da Me!"] = {
134772,
},
["Begin Day E Questing pt. 2"] = {
134773,
},
["Risucchio"] = {
134776,
180424,
180425,
180445,
180446,
181068,
187340,
202658,
202706,
202707,
202716,
202717,
212568,
214427,
215482,
216433,
216435,
222487,
222488,
247739,
247742,
266173,
267237,
308055,
314021,
326077,
326079,
326971,
326975,
329085,
332253,
346490,
360930,
365614,
392250,
392254,
399312,
409907,
409908,
416111,
455471,
469376,
1231833,
},
["Affondo Devastante"] = {
134777,
},
["Begin Day E Questing pt. 3"] = {
134783,
},
["Corvi di Izu"] = {
134784,
134785,
},
["Colpo Frantumante"] = {
134788,
147674,
244854,
244857,
244858,
244882,
254317,
359743,
391470,
1258435,
},
["Compagno Caduto"] = {
134789,
},
["Furia Piumata"] = {
134790,
},
["Orestes Guardian Aura"] = {
134792,
},
["Aenea Guardian Aura"] = {
134793,
},
["Grido Disorientante"] = {
134795,
},
["Chiamata a Raccolta di Re Varian Wrynn"] = {
134796,
},
["Baluardo di Re Varian Wrynn"] = {
134797,
},
["A King Among Men: Summon Varian Guardian"] = {
134798,
},
["A King Among Men: Summon Varian Guardian Nearby"] = {
134799,
},
["Condotto Elettrico"] = {
134800,
134803,
134808,
415403,
467778,
468226,
},
["Begin Day E Questing pt. 4"] = {
134801,
},
["Mentalità Brulicante"] = {
134805,
},
["Clear Death Beam Visual"] = {
134806,
},
["Tower Test"] = {
134807,
},
["Radius Marker (and Bomb)"] = {
134809,
},
["Far Cone Slice"] = {
134814,
196312,
},
["Test"] = {
134816,
149025,
155568,
161360,
163570,
182000,
186282,
186284,
187976,
194066,
200030,
202362,
210215,
220836,
222594,
226756,
227504,
235830,
241920,
243439,
249913,
250927,
255919,
258652,
264927,
269299,
275510,
276648,
288816,
293513,
300587,
307209,
307415,
309861,
311287,
321184,
324310,
361906,
361907,
361908,
416075,
416106,
427825,
469729,
1213284,
1225971,
1226643,
1233431,
1241798,
1256372,
1260213,
1290539,
1305954,
},
["A King Among Men: Trigger Varian - Troteman Found"] = {
134817,
136025,
},
["A King Among Men: Trigger Varian - Hilda Found"] = {
134818,
},
["Energia Scaricata"] = {
134820,
134821,
137446,
},
["Calcio Atterrante"] = {
134823,
189467,
197251,
214989,
},
["Scarica Visuale"] = {
134824,
134825,
134827,
},
["AK Test"] = {
134830,
},
["Iron Fisted Bunny Report"] = {
134834,
},
["Swarm Mentality Hidden Periodic Trigger Buff"] = {
134835,
},
["Swarm Mentality Creature Counter Hidden Spell"] = {
134836,
},
["A King Among Men: Troteman Kill Credit"] = {
134837,
},
["A King Among Men: Trigger Troteman 01"] = {
134838,
},
["A King Among Men: Trigger Troteman 02"] = {
134839,
},
["A King Among Men: Hilda Kill Credit"] = {
134840,
},
["A King Among Men: Trigger Hilda 01"] = {
134842,
},
["Energy Drain + Meter Visual"] = {
134843,
},
["A King Among Men: Trigger Hilda 02"] = {
134844,
},
["A King Among Men: Trigger Hilda 03"] = {
134845,
},
["A King Among Men: Trigger Hilda 04"] = {
134846,
},
["Robot della Festa"] = {
134847,
},
["Strana Energia"] = {
134850,
146427,
165313,
226944,
},
["Nuvola Cavalcabile"] = {
134854,
},
["Urlo di Guerra degli Zandalari"] = {
134856,
},
["Campo Temporale: Lento"] = {
134858,
},
["Kill Credit: Rommath"] = {
134861,
},
["Kill Credit: Aethas"] = {
134862,
},
["Pancia Esplosiva"] = {
134864,
134872,
},
["Memory Wine Scene"] = {
134866,
},
["Emozioni Incontrollate"] = {
134867,
},
["Memory Wine Scene: Init"] = {
134868,
},
["Memory Wine Scene: Dummy Aura"] = {
134869,
},
["Inizio Sorveglianza"] = {
134877,
},
["Dardi di Sha"] = {
134878,
},
["Sorveglianza"] = {
134879,
},
["Reverse Sha Channeling"] = {
134880,
135844,
},
["Boss Emote - Use Disguise"] = {
134881,
},
["Birresplosione"] = {
134884,
},
["Travestimento da Grumyan"] = {
134886,
},
["Fuoco del Cannone del Drago"] = {
134890,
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
["Trigger PANDAREN Trap: Master"] = {
134899,
},
["Trappola PANDAREN"] = {
134901,
134902,
134903,
134904,
134905,
134906,
},
["Via dalla Fiera!"] = {
134908,
},
["Guard Area Trigger"] = {
134909,
},
["POLPETTA FOLLE!"] = {
134911,
},
["Summon Belly Mage"] = {
134914,
},
["Teletrasporto: Luogo di Bort"] = {
134917,
},
["Pozza di Birra"] = {
134918,
},
["Urto Sismico"] = {
134920,
254168,
277599,
277734,
295741,
295742,
333827,
365961,
393406,
393419,
393420,
393436,
393437,
393472,
403788,
456942,
1257514,
1257517,
1257518,
1257563,
1260174,
1260175,
},
["Distruzione Olio di Serpente"] = {
134924,
},
["Lancia di Qon il Tenace"] = {
134927,
},
["Don't Trigger Again"] = {
134939,
},
["Aura del Gelo del Signor Bigolo"] = {
134940,
},
["Ping Garrosh"] = {
134942,
168783,
},
["Risolutezza del Coscritto"] = {
134944,
},
["Addestramento IR:7"] = {
134945,
},
["Venti Ululanti"] = {
134947,
136569,
143929,
143937,
288099,
288169,
288199,
289861,
289866,
290053,
290284,
290535,
341355,
341459,
341509,
341510,
},
["Presa dello Sha"] = {
134948,
},
["Shan Kien vs. Player Reverse Sha Channeling"] = {
134949,
},
["Evocazione: Garrosh Malogrido"] = {
134951,
},
["Fornitura di Metallo Pesante"] = {
134952,
},
["Tenacia del Grunt"] = {
134953,
},
["Élite Kor'kron"] = {
134954,
},
["Heavy Metal Bunny Report"] = {
134957,
},
["Ping Garrosh - Reaction"] = {
134960,
},
["Garrosh Smells You Area Trigger"] = {
134961,
},
["Balzo di Garrosh"] = {
134968,
},
["Assistenza Arcana"] = {
134969,
},
["Microspia Ben Camuffata"] = {
134970,
},
["Cosmetic - Heroic Leap Effect"] = {
134971,
},
["Certezza Assoluta"] = {
134976,
135080,
},
["Voice of the Gods Scene: Init"] = {
134978,
},
["Voice of the Gods Scene: Dummy Aura"] = {
134979,
},
["Voice of the Gods Scene"] = {
134980,
},
["Meet the Scout: Varian Lands"] = {
134985,
},
["Pozione della Potenza del Combattente"] = {
134986,
},
["Pozione della Scaltrezza del Combattente"] = {
134987,
},
["A King Among Men: Trigger Lynna Salute"] = {
134988,
},
["Pozione dell'Abilità del Combattente"] = {
134989,
},
["Decodifica"] = {
134993,
167981,
303556,
},
["Meet the Scout: Summon Hilda Actor"] = {
134996,
},
["A Naso"] = {
134997,
},
["Pozione di Cura del Combattente"] = {
134998,
},
["Tre Quarti di Torta"] = {
134999,
196307,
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
["Ray of Frost Cleanup"] = {
135010,
},
["Soluzione Chimica di Kafa Accelerante di Helix"] = {
135011,
},
["Ping Nero"] = {
135012,
},
["Signore della Guerra di Giada Sconfitto"] = {
135013,
},
["Lancio Frutti Marci"] = {
135014,
},
["Calcio di Garrosh"] = {
135020,
},
["Agent Townsley Credit"] = {
135021,
},
["Drago della Giostra"] = {
135022,
},
["Grifone della Giostra"] = {
135023,
},
["Evocazione: Lor'themar"] = {
135024,
135204,
138088,
138097,
139721,
282535,
282536,
298486,
301779,
301780,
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
["Clear Shan Kien Aura"] = {
135028,
},
["Arcane Cast Visual - Instant"] = {
135030,
},
["Evocazione: Cane"] = {
135037,
314487,
314496,
},
["Applicazione Rosa"] = {
135038,
},
["Fiore Bellissimo"] = {
135040,
},
["Applicazione Occhiali"] = {
135041,
},
["Applicazione Cappello Buffo"] = {
135042,
},
["Evocazione: Macchina della Festa"] = {
135043,
},
["Ping \"To Catch A Spy\" Actors - 1"] = {
135044,
},
["Ping \"To Catch A Spy\" Actors - 2"] = {
135045,
},
["Ping \"To Catch A Spy\" Actors - 3"] = {
135046,
},
["Ping \"To Catch A Spy\" Actors - 4"] = {
135047,
},
["Ping \"To Catch A Spy\" Actors - 5"] = {
135048,
},
["Ping \"To Catch A Spy\" Actors - 6"] = {
135049,
},
["See the Monkey King"] = {
135050,
},
["Catene del Prigioniero"] = {
135051,
},
["Sedia del Re"] = {
135054,
},
["Maniglia"] = {
135055,
},
["Salto Interdimensionale"] = {
135056,
},
["Assemblamento Martello"] = {
135057,
},
["Calcio!"] = {
135062,
},
["Consumo Bevanda: Mogujito"] = {
135063,
},
["Consumo Bevanda: Panda Libre"] = {
135064,
},
["Consumo Bevanda: Ginyu Fizz"] = {
135065,
},
["Create Drink - Pink Marmot"] = {
135066,
},
["Create Drink - Rusty Dagger"] = {
135067,
},
["Create Drink - Mogu Melon Twist"] = {
135068,
},
["Find Connelly - Kill Credit"] = {
135069,
},
["Evocazione: Connelly"] = {
135070,
},
["Teletrasporto Uscita dall'Aereo dell'Alleanza"] = {
135071,
},
["Invito nel Privé"] = {
135072,
},
["Pozione di Cura Ultra Potente del Combattente"] = {
135081,
},
["Incitamento Amichevole"] = {
135082,
},
["Martello Armonico"] = {
135087,
},
["Generatore d'Algoritmi Anti Attacchi"] = {
135088,
},
["The Harmonic Mallet - Clean-up"] = {
135089,
},
["Fragore del Tuono"] = {
135091,
135095,
135096,
135098,
199042,
199045,
213913,
217383,
217384,
220082,
255817,
257516,
263365,
284149,
358637,
358638,
376238,
392127,
396278,
396342,
1235657,
1242210,
1242356,
1242419,
},
["Antica Benedizione dei Pandaren"] = {
135094,
},
["Darnassus Dome Edge FX"] = {
135099,
},
["Accanimento sul Debole"] = {
135101,
135102,
135103,
},
["Autodisarmo"] = {
135104,
140569,
189017,
197795,
334662,
},
["Bomba Infuocata"] = {
135110,
217111,
217112,
217113,
217136,
},
["Estrazione Lancia"] = {
135111,
},
["Fiamme Estese"] = {
135112,
136309,
},
["Summon Sha from Energized Iron pt. 1"] = {
135113,
},
["Summon Sha from Rock pt. 2"] = {
135117,
},
["Evocazione: Sarannha"] = {
135119,
135126,
135198,
135208,
},
["Summon Ore from Energized Iron pt. 3"] = {
135122,
},
["Summon Ore from Energized Iron pt. 2"] = {
135123,
},
["Ruby Shards Visual"] = {
135125,
},
["Evocazione: Rommath"] = {
135127,
135128,
135130,
135131,
135192,
135195,
135202,
},
["Mano Magica"] = {
135129,
135173,
135174,
135177,
},
["Evocazione: Avartu"] = {
135135,
},
["Ego Rassicurato"] = {
135137,
},
["Instance Portal Dummy"] = {
135139,
135209,
},
["Resilienza Congelata"] = {
135142,
135144,
},
["Tuono Dirompente"] = {
135143,
135150,
135151,
135153,
396423,
397110,
436707,
1214324,
1214325,
1214326,
},
["Motore a Combustione Esterna"] = {
135148,
135149,
},
["Gioco sporco"] = {
135152,
},
["Rotazione della Palla di Cannone"] = {
135154,
135160,
},
["Cavalca Segacedi"] = {
135155,
},
["Lo Spalmatore"] = {
135156,
},
["Campo di Invisibilità"] = {
135157,
156136,
},
["Anim Replacement - Swim to Fall"] = {
135159,
},
["Completamento Fase Campana Divina"] = {
135165,
135167,
135231,
135232,
},
["Allarme"] = {
135166,
179822,
195349,
210261,
262483,
432159,
441287,
441288,
444298,
},
["Evocazione: Mago di Darnassus"] = {
135168,
},
["Campana Divina - Scena Alleanza"] = {
135169,
},
["Teletrasporto di Jaina"] = {
135170,
334184,
343882,
344947,
},
["Lancio Libri"] = {
135171,
},
["Jaina's Teleport Aura"] = {
135172,
},
["Lancio Pozioni"] = {
135175,
},
["Lancio Spade"] = {
135178,
},
["Fulmine d'Argento"] = {
135193,
},
["Teletrasporto: Fogne"] = {
135194,
},
["Evocazione: Aethas"] = {
135196,
135203,
135278,
138102,
139723,
195454,
},
["Dragofalco"] = {
135197,
1266372,
},
["Zona Morta: Sinistra"] = {
135199,
},
["Evocazione: Halduron"] = {
135205,
136045,
},
["Ping Night Elves"] = {
135210,
},
["Teletrasporto di Aryna"] = {
135211,
135221,
},
["Evocazione: Ishi"] = {
135212,
135214,
},
["Summon Orestes Area Aura"] = {
135215,
},
["Summon Aenea Area Aura"] = {
135216,
},
["Bombe del Razziatore"] = {
135219,
135222,
},
["Tiro Incantato"] = {
135220,
138781,
},
["Zona Morta: Destra"] = {
135223,
},
["Insetticida Spruzza Via"] = {
135224,
},
["Zona Morta: Dietro"] = {
135225,
159723,
},
["Evocazione: Frammenti Rocciosi"] = {
135226,
},
["Reazione Avversa"] = {
135227,
1286134,
},
["Summon Controller Delay"] = {
135247,
},
["Capo Ingu Ingu"] = {
135248,
},
["Coalizione d'Energie"] = {
135250,
},
["Addentamento"] = {
135251,
147568,
147569,
147589,
202293,
389562,
392733,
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
["Progresso Costruzione degli Elfi della Notte"] = {
135260,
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
["Sparo Raffica"] = {
135269,
161447,
},
["Colpo d'Ariete"] = {
135271,
212977,
212981,
},
["Evocazione: Jaina"] = {
135277,
135295,
135893,
139026,
139027,
139720,
298088,
302560,
302561,
302909,
302911,
356714,
},
["Evocazione: Predatore del Sole A"] = {
135280,
},
["Evocazione: Predatore del Sole B"] = {
135281,
},
["Evocazione: Predatore del Sole C"] = {
135282,
},
["Evocazione: Predatore del Sole D"] = {
135283,
},
["Evocazione: Predatore del Sole E"] = {
135284,
},
["Unghie e Denti"] = {
135286,
135288,
135601,
150479,
162245,
162246,
391602,
},
["Dynamite Visual"] = {
135290,
},
["Well Fed Bunny Report - NIGHT ELF"] = {
135291,
},
["Detonatore di Eplosivi"] = {
135292,
},
["Trappola di Pece"] = {
135299,
187698,
187699,
187700,
256678,
256679,
256682,
256688,
454591,
454592,
454593,
},
["Cittadino dei Predatori del Sole Evacuato"] = {
135301,
},
["Intimidazioni al Cittadino dei Predatori del Sole"] = {
135303,
},
["Molestie al Cittadino dei Predatori del Sole"] = {
135304,
},
["Ricerca Soldato Caduto"] = {
135305,
},
["Innestamento"] = {
135306,
},
["Innestato"] = {
135307,
135441,
},
["Grafted In Bunny Report"] = {
135308,
},
["Predatore in Fiamme"] = {
135311,
},
["Polvere di Fuoco"] = {
135314,
},
["Viverna Cavalcabile"] = {
135316,
274103,
306164,
},
["Riempimento Secchio"] = {
135317,
420048,
420052,
421030,
},
["Fill Bucket Effect"] = {
135319,
},
["Irrigazione"] = {
135320,
135437,
},
["Water Bucket Bunny Report"] = {
135321,
},
["Controllo Deposito Mucchio di Terra"] = {
135322,
},
["Fertilizzazione"] = {
135323,
222225,
222433,
223104,
255875,
},
["Slap Sunreaver Citizen"] = {
135324,
},
["Fertile Ground Bunny Report - NIGHT ELF"] = {
135326,
},
["Lacrima dei Sin'dorei"] = {
135330,
},
["HMC Dummy Effect Current Target 5"] = {
135332,
},
["HMC Dummy Effect Current Target 6"] = {
135333,
},
["HMC Dummy Effect Current Target 7"] = {
135334,
},
["HMC Dummy Effect Current Target 8"] = {
135335,
},
["Evocazione: Aquilone di Tug Tug B"] = {
135336,
},
["Gnam Gnam Gnam"] = {
135342,
204726,
235192,
235193,
},
["Coltelli Insanguinati"] = {
135343,
},
["Estrazione Corpo Estraneo"] = {
135344,
},
["Emorragia Interna"] = {
135345,
270343,
381627,
381628,
459444,
},
["Aiuto Alleato"] = {
135351,
},
["Formazione a Falange"] = {
135356,
},
["Difesa Impenetrabile"] = {
135360,
},
["Zona Morta: Davanti"] = {
135361,
},
["Phalanx Formation - Phalanx Wall Area Trigger"] = {
135363,
},
["Evocazione: Aquilone di Tug Tug C"] = {
135364,
},
["Evocazione: Aquilone di Tug Tug D"] = {
135365,
},
["Evocazione: Aquilone di Tug Tug E"] = {
135366,
},
["Evocazione: Aquilone di Tug Tug F"] = {
135367,
},
["Evocazione: Aquilone di Tug Tug H"] = {
135368,
},
["Evocazione: Aquilone di Tug Tug I"] = {
135369,
},
["Evocazione: Aquilone di Tug Tug L"] = {
135370,
},
["Perdente Arrabbiato"] = {
135372,
135379,
},
["Piccolama Turbinante"] = {
135374,
135375,
135402,
},
["Bottigliata"] = {
135376,
},
["Evocazione: Aquilone di Fennie C"] = {
135380,
},
["Incitamenti alla Folla"] = {
135387,
135408,
294312,
},
["Polvere del Sonno Incantata"] = {
135388,
},
["Evocazione: Aquilone di Fennie E"] = {
135390,
},
["Evocazione: Aquilone di Fennie F"] = {
135391,
},
["Evocazione: Aquilone di Fennie G"] = {
135392,
},
["Evocazione: Aquilone di Fennie H"] = {
135393,
},
["Evocazione: Aquilone di Fennie J"] = {
135394,
},
["Evocazione: Aquilone di Fennie L"] = {
135395,
},
["Hozen Brawler Ping"] = {
135398,
},
["Hozen Braler - Engaged"] = {
135399,
},
["Impatto Palla di Cannone"] = {
135400,
},
["Super Marmotta"] = {
135401,
},
["Ping Loose Soil"] = {
135409,
},
["Evocazione: Viticcio Selvatico"] = {
135410,
},
["Night Elf Trap Attack - Boss Emote"] = {
135411,
},
["Arcane Submission Bunny State"] = {
135412,
},
["Sottomissione Arcana"] = {
135413,
135482,
135485,
},
["Grifone Grande Corazzato"] = {
135416,
},
["Mitragliata"] = {
135417,
135465,
135466,
135467,
135468,
135469,
135470,
256990,
256993,
256994,
258352,
258381,
347366,
347367,
347371,
347373,
347375,
348246,
348247,
348317,
348318,
348322,
348323,
348324,
348325,
348327,
348328,
348329,
348331,
},
["Viverna Grande Corazzata"] = {
135418,
},
["Lorewalker Stage Effect - Light Beam: Feralas Green"] = {
135419,
},
["Carica Brutale"] = {
135421,
135427,
135429,
198493,
198497,
198803,
221140,
221141,
221143,
247183,
247186,
273429,
273431,
453950,
453951,
453954,
453955,
453958,
1214751,
1214752,
},
["Folgore del Telecomando Riconfigurato"] = {
135422,
},
["Ping the Jade Warlord"] = {
135423,
},
["Recupero Dragofalco"] = {
135424,
},
["Mira alle Gambe"] = {
135426,
},
["Hozen-Fu Effect"] = {
135430,
},
["Hozen-Fu"] = {
135432,
},
["Guardia d'Onore"] = {
135433,
},
["Calcio in Testa"] = {
135434,
135865,
},
["Lancio Mela Marcia"] = {
135445,
454496,
454709,
454710,
},
["Lancio Anguria Marcia"] = {
135446,
},
["Lancio Banana Marcia"] = {
135447,
},
["Puzzi!"] = {
135451,
},
["Abandon The Monkey King"] = {
135452,
},
["Carica Difensore principale"] = {
135454,
},
["Scampanata"] = {
135456,
135822,
260289,
268833,
307434,
308244,
316947,
317238,
327357,
327358,
327361,
345528,
351673,
351724,
351726,
351727,
351729,
351730,
351731,
351732,
353440,
},
["Lancio Esplosivo Instabile"] = {
135458,
},
["Aggiornamento Fasi"] = {
135460,
143944,
155164,
190978,
291217,
294488,
295441,
295442,
301081,
305888,
305889,
306183,
308363,
314835,
314836,
320693,
339484,
},
["Radius Marker (with arrow)"] = {
135464,
135913,
},
["Trigger NIGHT ELF Trap: Master"] = {
135471,
},
["Trappola degli Elfi della Notte"] = {
135474,
135475,
135476,
135477,
135478,
135479,
},
["Necessary Breaks Trigger"] = {
135480,
},
["Evocazione: Anduin 2"] = {
135481,
},
["Necessary Breaks: Oil Leak"] = {
135483,
},
["Kill Me Awesome"] = {
135488,
},
["Entangliing Root Visual"] = {
135489,
},
["Impatto Lama"] = {
135492,
},
["Twinbraid Kill Credit"] = {
135493,
},
["Alito Cattivo"] = {
135499,
135500,
142994,
184464,
188476,
200781,
200786,
200789,
208504,
208505,
219583,
219598,
221303,
221304,
253679,
},
["Periodic Abort Trigger"] = {
135501,
136793,
180212,
},
["Trigger Connelly Farewell"] = {
135505,
},
["Trigger Connelly Greeting"] = {
135506,
},
["Giochi Mentali"] = {
135507,
323673,
323701,
323705,
323706,
323707,
337051,
375901,
375902,
375903,
375904,
375905,
440339,
},
["Radici Antiche"] = {
135508,
},
["Pensieri Tormentati"] = {
135510,
},
["Exploding Crates - Flying"] = {
135512,
},
["Geyser di Petrolio"] = {
135514,
271735,
},
["All'Attacco!"] = {
135522,
},
["Impeto del Combattimento"] = {
135524,
},
["Corpo Riforgiato"] = {
135529,
},
["Quarrypounder Ejector Seat Landing"] = {
135530,
},
["Anima Riforgiata"] = {
135531,
},
["Mente Riforgiata"] = {
135532,
},
["Hot Oil Cauldron Ride Vehicle Aura"] = {
135539,
},
["Trasformazione Ishi"] = {
135541,
135543,
135638,
},
["Scudo Rotto"] = {
135542,
1294563,
},
["Barriera di Forza"] = {
135545,
227173,
},
["Missile Guidato"] = {
135546,
135547,
},
["Urto Fendente"] = {
135552,
135554,
135555,
135577,
135578,
135579,
},
["Fire Hose"] = {
135553,
},
["Reforged Marker"] = {
135556,
},
["Fendicieli"] = {
135563,
135564,
135580,
135581,
},
["Grazia della Caccia"] = {
135568,
},
["Mani Veloci"] = {
135569,
},
["Evocazione: Treant Selvaggi"] = {
135571,
},
["Tunnel Spaziotemporale Portatile"] = {
135572,
},
["Wormhole Pull Target"] = {
135573,
136095,
136096,
136097,
136308,
},
["War Boat Cosmetics"] = {
135575,
},
["Extra Action Button Cover Spell"] = {
135576,
},
["Transform - Cosmetic Visual"] = {
135586,
},
["Bomba Fulminante"] = {
135594,
136023,
136307,
257531,
257663,
257664,
257665,
257666,
257667,
265488,
265489,
265490,
272301,
273978,
},
["Fiume di Dolore"] = {
135595,
},
["Stage 2 - Boss Emote"] = {
135598,
},
["Mina Portatile"] = {
135599,
136106,
136107,
},
["Piazzamento Pecora Esplosiva"] = {
135604,
},
["Esplosione Pecora"] = {
135605,
},
["Segreti Imperituri"] = {
135607,
},
["Respiro di Fuoco"] = {
135612,
135613,
},
["Accensione Fiamma"] = {
135614,
},
["Pierre"] = {
135615,
138824,
139196,
},
["Attacco d'Artiglieria"] = {
135616,
141411,
141417,
141422,
141472,
141473,
141474,
141475,
141476,
141477,
141478,
141479,
160298,
160299,
162075,
162077,
164399,
188736,
217107,
217145,
246305,
246310,
252511,
252512,
252513,
252524,
252536,
253531,
253534,
253536,
254456,
262888,
278038,
278039,
278040,
285928,
},
["Impeto della Carica"] = {
135617,
},
["Colpo Vincente"] = {
135619,
},
["Gran Maleficio"] = {
135625,
135626,
},
["Periodic Garrosh Yell"] = {
135627,
},
["Increspatura dello Sha"] = {
135628,
135629,
135630,
136112,
136114,
136115,
},
["Cannalunga a Leva"] = {
135631,
135632,
},
["Ammaliamento Amber"] = {
135641,
},
["Ammaliamento Mishka"] = {
135642,
},
["Vendetta Imperitura"] = {
135643,
},
["Finale Completion Phase"] = {
135646,
135820,
},
["5.1 Finale Scene - Horde"] = {
135648,
},
["Proiettile da Cecchino"] = {
135651,
},
["Mira del Cecchino"] = {
135652,
},
["Ammaliamento Sully"] = {
135653,
},
["Piazzamento Razzi"] = {
135654,
},
["Piazzamento Bombe"] = {
135655,
220137,
220215,
220216,
220217,
474546,
1214337,
1233414,
},
["Piazzamento Cannalunga"] = {
135656,
},
["Evocazione: Bombe del Razziatore"] = {
135657,
},
["Evocazione: Cannalunga"] = {
135658,
},
["Evocazione: Razzi"] = {
135659,
},
["Time Expired Keep Working - Boss Emote"] = {
135660,
},
["Manual Labor Boss Emote"] = {
135661,
},
["Progress Rate Boss Emote"] = {
135662,
},
["A King Among Men: Varian Guardian Controller"] = {
135668,
},
["Thrall Guardian Aura"] = {
135669,
},
["Botta dello Yak"] = {
135675,
},
["Quest - Generic Quest Ping Self"] = {
135677,
},
["Distruzione dello Yak"] = {
135679,
135686,
},
["Catena di Diffusione"] = {
135681,
135990,
135991,
135992,
135993,
135994,
},
["Dardo Rimbalzante"] = {
135683,
136361,
136366,
136372,
136391,
136395,
138706,
389675,
389678,
},
["Evocazione: Sunny"] = {
135687,
},
["Legnetto da Riporto del Tenente Jacobson"] = {
135688,
},
["Legnetto da Riporto"] = {
135690,
},
["Plus Five Boss Emote"] = {
135697,
},
["Rabbia Scatenata"] = {
135698,
145212,
145214,
145216,
257911,
284883,
297925,
297929,
297931,
297936,
},
["Effetto del Portale: Presidio del Dominio"] = {
135702,
},
["Grand'Encomio dei Lancialenza"] = {
135704,
},
["Prevention Aura - Laborer's Tool"] = {
135706,
},
["Laborer's Tool Boss Emote"] = {
135708,
},
["Evocazione: Legnetto da Riporto"] = {
135709,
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
["Ride Vehicle - Lt Ethan Jacobson"] = {
135718,
},
["Grand'Encomio dei Klaxxi"] = {
135719,
275036,
},
["Ride Vehicle - Sunny"] = {
135720,
},
["Battle Rations Boss Emote"] = {
135721,
},
["Prevention Aura - Battle Rations"] = {
135722,
},
["A King Among Men: Complete"] = {
135723,
},
["Brittle Roots Boss Emote"] = {
135724,
},
["Prevention Aura - Brittle Roots"] = {
135725,
},
["Cosmetic - Lightning State"] = {
135727,
},
["Jungle Hops Boss Emote"] = {
135729,
},
["Prevention Aura - Jungle Hops"] = {
135730,
},
["Forcecast Summon Conversation Stalker"] = {
135735,
},
["Krasari Iron Boss Emote"] = {
135736,
},
["Prevention Aura - Krasari Iron"] = {
135737,
},
["Fiammata dello Sha"] = {
135738,
135750,
135753,
135766,
135767,
},
["Carica del Maestro di Spade"] = {
135739,
135749,
},
["Liquid Fire Boss Emote"] = {
135740,
},
["Prevention Aura - Liquid Fire"] = {
135741,
},
["Rotazione Squarciante"] = {
135742,
135743,
},
["Meaty Haunch Boss Emote"] = {
135744,
},
["Prevention Aura - Meaty Haunch"] = {
135745,
},
["Misplaced Keg Boss Emote"] = {
135747,
},
["Prevention Aura - Misplaced Keg"] = {
135748,
},
["Snake Oil Boss Emote"] = {
135751,
},
["Prevention Aura - Snake Oil"] = {
135752,
},
["Sha Blaze Effect Radius"] = {
135754,
},
["Salvezza del Protettore"] = {
135755,
135759,
135760,
135763,
},
["Spirit-Kissed Water Boss Emote"] = {
135756,
},
["Prevention Aura - Spirit-Kissed Water"] = {
135757,
},
["Summon Conversation Stalker 2"] = {
135758,
},
["Unexploded Cannonball Boss Emote"] = {
135761,
},
["Prevention Aura - Unexploded Cannonball"] = {
135762,
},
["Adorned Sceptre Boss Emote"] = {
135765,
},
["Soggy Journal Boss Emote"] = {
135768,
},
["Devastazione dello Sha"] = {
135769,
},
["Aura Tall - Yellow [BASE]"] = {
135770,
},
["Zona dello Sha"] = {
135771,
},
["See Thrall"] = {
135772,
},
["Dubbio Logorante"] = {
135773,
},
["Marchio di Oreste"] = {
135774,
},
["Disperazione Logorante"] = {
135775,
},
["Paura Logorante"] = {
135778,
},
["Tristezza Incessante"] = {
135779,
135784,
135811,
},
["Incubi Incessanti"] = {
135780,
135809,
},
["Bloodhilt Kill Credit"] = {
135785,
},
["Sconfitta del Maestro della Birra Metallica"] = {
135786,
},
["Battleground Kill Credit - Mine"] = {
135787,
},
["Battleground Kill Credit - Kotmogu"] = {
135788,
},
["Anduin - Guardian Aura"] = {
135789,
},
["Generic Effects Spell 01"] = {
135790,
135800,
},
["Generic Effects Spell 02"] = {
135791,
135801,
},
["See Tong's Food in Tavern"] = {
135796,
},
["Tong Holding Food"] = {
135797,
},
["Monkey King Statue Spell"] = {
135798,
},
["Alliance Epilogue Scene"] = {
135799,
},
["See Jewel Chest in Tavern"] = {
135804,
136145,
},
["Quest Completion Check"] = {
135812,
136398,
142214,
},
["Lion's Landing: Varian Scene - Summon Varian"] = {
135814,
},
["Launch Quest: The Sacred Mallet (tracking)"] = {
135819,
},
["Kill Credit: The Harmonic Ointment"] = {
135823,
},
["Costruzione Difesa"] = {
135824,
},
["Kill Credit: The Head"] = {
135825,
},
["Kill Credit: The Handle"] = {
135826,
},
["Rebuilding the Mallet - Clean-up"] = {
135827,
},
["Ricostruzione Martello"] = {
135828,
},
["Lion's Landing: Varian Scene - Summon Anduin"] = {
135829,
},
["Lion's Landing: Varian Scene - Summon Hilda"] = {
135830,
},
["Raffica di Mortaio di Bertha"] = {
135832,
135833,
135834,
135835,
135836,
135837,
135838,
},
["Disperazione Totale"] = {
135839,
135841,
135842,
136067,
},
["Quest - VoEB 5.1 - Sha Pool Effect"] = {
135840,
},
["Inevitabilità"] = {
135843,
182670,
253021,
278683,
279720,
305128,
321432,
328934,
328935,
328936,
330182,
330217,
337783,
407295,
407341,
407343,
407346,
407347,
407348,
411784,
},
["Accensione B.E.R.T.H.A."] = {
135845,
},
["Advice Prevention Aura"] = {
135846,
},
["Ondate Infinite"] = {
135847,
135848,
},
["Giorno"] = {
135850,
},
["Presagio"] = {
135852,
135853,
139250,
},
["Pub Discovery Credit"] = {
135854,
},
["Dissoluzione Bonus"] = {
135856,
},
["5.1 Finale Scene - Alliance"] = {
135858,
},
["Blade Frenzy Effect"] = {
135863,
},
["Frenesia di Lame"] = {
135864,
},
["Spazzata di Lame"] = {
135867,
248606,
},
["Scavo"] = {
135873,
135875,
135876,
150861,
150864,
168044,
168045,
168046,
168057,
168058,
168060,
168061,
168062,
168066,
168073,
169127,
190324,
215331,
267499,
267500,
274327,
274523,
291447,
315350,
369997,
369998,
370349,
370383,
370385,
370386,
370387,
370464,
372793,
373497,
374632,
376778,
386480,
386483,
390753,
400143,
403456,
408911,
411817,
413411,
413542,
415469,
421122,
421310,
432613,
432620,
433043,
434489,
441635,
455799,
455805,
457514,
457517,
457518,
457695,
457705,
457709,
457716,
457738,
457739,
457744,
457745,
457746,
457747,
457748,
457749,
457750,
457751,
457752,
457753,
457802,
459344,
464613,
464631,
465469,
467704,
471001,
1216541,
1240554,
1244389,
1247037,
1273297,
},
["Aroma dei Venti Curativi"] = {
135874,
},
["Incenso dei Venti Curativi"] = {
135877,
},
["Aroma della Tempesta Ululante"] = {
135879,
},
["Incenso della Tempesta Ululante"] = {
135880,
},
["Accensione Incenso dei Venti Curativi"] = {
135881,
},
["Accensione Incenso della Tempesta Ululante"] = {
135882,
},
["Rimprovero Condiscendente"] = {
135883,
},
["Bizmo's Boom Room Teleport Trap Call"] = {
135884,
},
["Evocazione: Portale per Darnassus"] = {
135888,
},
["Rimbalzato!"] = {
135891,
},
["What Had To Be Done"] = {
135894,
},
["What Had To Be Done - Scene, Clean-up"] = {
135895,
},
["Abbandono Campana Divina"] = {
135896,
},
["Bizmo's Boom Room Teleport Trap"] = {
135898,
},
["Sha Explosion"] = {
135902,
},
["Sparkly"] = {
135903,
},
["Evocazione: Fennie"] = {
135912,
},
["Domination Point: Garrosh Scene - Summon Garrosh"] = {
135915,
},
["Domination Point: Garrosh Scene - Summon Rak'gor"] = {
135916,
},
["Domination Point: Garrosh Scene - Summon Vol'jin"] = {
135917,
},
["Domination Point: Garrosh Scene - Summon Kor'kron Bodyguard"] = {
135919,
},
["One Last Grasp - Scene"] = {
135923,
},
["One Last Grasp - Scene Clean Up"] = {
135924,
},
["Parola Sacra: Punizione"] = {
135925,
},
["Scenario Breadcrumb - Horde"] = {
135926,
},
["Scenario Breadcrumb - Alliance"] = {
135927,
},
["Pentimento"] = {
135928,
135929,
246519,
332737,
341421,
},
["Potenza Scatenata"] = {
135931,
136038,
206477,
229511,
232697,
277340,
1226834,
1259196,
},
["Sfogo Emotivo"] = {
135932,
311537,
},
["A King Among Men: Summon Alliance Flag"] = {
135933,
},
["The Might of the Warchief: Summon Horde Flag"] = {
135934,
},
["Spuntini per Parassiti di Ella"] = {
135935,
},
["Alliance Fire Warning Area Trigger"] = {
135942,
},
["Horde Fire Warning Area Trigger"] = {
135943,
},
["Haters Gonna Hate Trigger"] = {
135947,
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
["Lion's Landing: Cinematic"] = {
135953,
},
["Domination Point: Horde Landing Cinematic"] = {
135954,
135955,
},
["JLR Hotfix 000"] = {
135956,
},
["JLR Hotfix 001"] = {
135957,
},
["JLR Hotfix 002"] = {
135958,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
