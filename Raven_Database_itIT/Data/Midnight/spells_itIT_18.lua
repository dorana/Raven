local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "itIT" then return end

local spells = {
["Scarica Concentrata"] = {
452671,
},
["Water Pulse Trap (DNT)"] = {
452672,
},
["Forgia del Fabbro"] = {
452673,
},
["Leggio dell'Incantatore"] = {
452674,
},
["Banco da Lavoro del Meccanista"] = {
452675,
},
["Tavolo da Disegno del Runografo"] = {
452676,
},
["Panca da Orefice"] = {
452677,
},
["Panca con Attrezzi del Conciatore"] = {
452678,
},
["Tavolo da Lavoro da Sarto"] = {
452679,
},
["[DNT] Credit: Start Maintenance"] = {
452680,
},
["[DNT] Danagh Summon"] = {
452682,
},
["[DNT] Maintain Danagh Summon"] = {
452683,
},
["Event if Ch3 Q06.5 Both Completed [DNT]"] = {
452690,
},
["[DNT]Cosmetic Black Blood Missile - Medium"] = {
452691,
},
["[DNT]Cosmetic Black Blood Missile - Large"] = {
452692,
},
["[DNT] Spawn Ooze Send Event"] = {
452695,
},
["[DNT] Cancel Maintenance Auras"] = {
452696,
},
["Pericoli del Fuoco da Campo"] = {
452697,
},
["[DNT] Volatile Barrel"] = {
452700,
},
["Cover Pulse (DNT)"] = {
452703,
452704,
},
["Nebby"] = {
452706,
},
["[DNT] Summon Guardian: Cave Chef"] = {
452709,
452710,
},
["Zannetta"] = {
452711,
},
["Arcane Phoenix - Dissolve Delay and Transport"] = {
452714,
},
["Dracombra - Aura Scenario Crociato Immobilizzato"] = {
452717,
},
["11.0 Delves - Kobyss - Slippery Syphoner - Submerge and Emerge (Hufton)"] = {
452726,
},
["[DNT] Player In Cave"] = {
452728,
},
["Sbudellamento Dispotico"] = {
452730,
},
["Morte Crociato Immobilizzato - Evocazione: Crociato Liberato"] = {
452731,
},
["[DNT] Shortcut 01"] = {
452732,
},
["Morte Crociato Immobilizzato - Evocazione: Aggressore"] = {
452734,
},
["Supporto del Calcaferro"] = {
452735,
},
["[DNT] first taro pull ping"] = {
452744,
},
["Fake Bubble (DNT)"] = {
452747,
},
["Evocazione: Elettroscaglia Gigantesco Elusivo"] = {
452749,
},
["Bolla Necrotica"] = {
452750,
},
["[DNT]Dead Red Dragon Center"] = {
452751,
},
["Transform (DNT)"] = {
452756,
},
["Air Sanctuary (DNT)"] = {
452758,
453195,
},
["[DNT] Cosmetic - AI Face Target"] = {
452759,
},
["Ricerca Appiglio!"] = {
452762,
453032,
},
["Colpo Radioso"] = {
452764,
},
["Iniettore di Salute Centracuori"] = {
452767,
452831,
452832,
452833,
452871,
452891,
452900,
},
["[PH] NerubianBeetleLargeMount (Blue)"] = {
452768,
},
["[DNT]Shadow Channel Beam (Sparring)"] = {
452770,
},
["[DNT] Cancel Gear Carry"] = {
452771,
},
["Evocazione: Pungitetro Elusivo"] = {
452773,
},
["Test Slot"] = {
452775,
452783,
},
["Evocazione: Pungitore Alatruce Elusivo"] = {
452776,
},
["[PH] NerubianBeetleLargeMount (Green)"] = {
452777,
},
["Goliathus d'Avorio"] = {
452779,
},
["[PH] NerubianBeetleLargeMount (Purple)"] = {
452780,
},
["Rabbia Ultraterrena"] = {
452785,
},
["Evocazione: Difensore da Battaglia Kaheti Elusivo"] = {
452787,
},
["[DNT] Bountiful"] = {
452796,
463584,
463585,
463586,
463587,
463588,
463589,
463590,
463591,
463592,
463593,
463594,
466981,
469986,
1226982,
1240040,
},
["Mutazione Catalizzazione"] = {
452802,
453960,
},
["[DNT] Sparring Shadow Periodic Aura"] = {
452805,
},
["[DNT] Pause Wave Aura"] = {
452807,
},
["[DNT] Creator Pause Ping"] = {
452808,
},
["[DNT] Creator Start Ping"] = {
452809,
},
["Carapace Mutevole"] = {
452810,
452812,
452813,
},
["Salto sul Punto"] = {
452811,
},
["[DNT] machine despawn ping"] = {
452814,
},
["Cavallo di Biancachioma"] = {
452817,
},
["Globulo Caustico"] = {
452818,
1289201,
1289993,
1290338,
},
["Ricordo di Armi Antiche"] = {
452819,
452859,
453554,
},
["Cavallo di Mograine"] = {
452820,
},
["Memory VFX"] = {
452821,
},
["Cavallo di Nazgrim"] = {
452822,
},
["Cavallo di Cacciatroll"] = {
452823,
},
["Z2 - World Boss Area Trigger Aura"] = {
452825,
},
["Emptiness of the Void Targeting [DNT]"] = {
452826,
},
["[DNT] DONATE 5 Carrying Ore"] = {
452827,
},
["Emptiness of the Void visual  [DNT]"] = {
452829,
},
["Showoff (Spark/Machine Speaker)>Applaud [DNT]"] = {
452836,
},
["AMP Unit Condition Test Spell [DNT]"] = {
452838,
},
["Amicizia con la Lince"] = {
452841,
},
["Evocazione: Ambra"] = {
452843,
452844,
},
["Consegna Volantino"] = {
452849,
1306980,
},
["[DNT]Small Egg Collision"] = {
452854,
452855,
},
["Presa Facciale"] = {
452858,
452875,
452877,
},
["Corpse Catcher [DNT]"] = {
452861,
452864,
},
["Modifiche"] = {
452863,
},
["[DNT] Honey Barrel Spawn Conditional Visuals"] = {
452866,
},
["Eco di Spezzapaura"] = {
452867,
452872,
},
["Fotocamera S.E.L.F.I.E. Velocizzata"] = {
452869,
},
["Trivella da Consegna dei Terrigeni"] = {
452870,
452929,
452944,
452948,
452949,
},
["[DNT] Workshop Area Trigger"] = {
452873,
},
["[DNT] Machine Console Explosion"] = {
452874,
},
["[DNT] World State Script - Public Event - Skardyn Swarm Absorb Increment"] = {
452876,
},
["[DNT] Dead Dragon Visual"] = {
452879,
},
["Nova di Vapore"] = {
452884,
},
["[DNT] Puppet"] = {
452885,
},
["[DNT] murroch inkeeper movekit replacement"] = {
452889,
},
["[DNT] Puppet Strings"] = {
452892,
452908,
455442,
},
["[DNT] Cosmetic - Nerubian Carriage Reins to Beetle"] = {
452893,
},
["Tattiche Demoniache"] = {
452894,
},
["[DNT] Player Vehicle for Mole"] = {
452899,
},
["Complete Objectives [DNT]"] = {
452901,
1303867,
},
["Artificio Lesto"] = {
452902,
},
["[DNT]Bugs Be Upon Ye"] = {
452906,
},
["Fauci Frantumanti"] = {
452910,
},
["Affettuoso"] = {
452911,
452931,
},
["Veleno di Sangue di Pietra"] = {
452912,
},
["Protezione del Lampionaio"] = {
452915,
452918,
},
["Moneta Vincolafato (Testa)"] = {
452923,
456479,
},
["[DNT] Cosmetic - Purple Web Beam"] = {
452925,
},
["Pietra della Salute Demoniaca"] = {
452930,
},
["Trasformazione in Skardyn"] = {
452933,
},
["[DNT]Achievement Tracker"] = {
452935,
1246717,
1272859,
},
["Matrice di Triangolazione"] = {
452940,
},
["11.0 Delves - Kobold - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
452942,
},
["11.0 Delves - Kobold - NPCs Interact - Ad on Aura - Roar and Cower (Hufton)"] = {
452950,
},
["[DNT] Boss Golem Cosmetic"] = {
452951,
},
["[DNT] Murroch inkeeper ping"] = {
452952,
},
["Webbing [DNT]"] = {
452964,
},
["[DNT] Ogre Warlock Channel"] = {
452973,
},
["[DNT] AOE Cower"] = {
452974,
452975,
},
["Furia delle Radici"] = {
452977,
452983,
453031,
453106,
453368,
453415,
},
["[DNT] Corrupted Egg Periodic Aura"] = {
452979,
},
["Scossa del Vuoto"] = {
452980,
452981,
},
["Creazione Pietra della Salute Demoniaca"] = {
452982,
452987,
},
["[DNT] Lisky and Skorthuz walk off (SRO)"] = {
452984,
},
["[DNT]Void Beam Channel"] = {
452991,
},
["Supporto del Meccapasso"] = {
452992,
},
["Richiamo di AR-KI-MEDE!"] = {
452995,
},
["[DNT] Web Orb"] = {
452996,
},
["Elmion Energizzato"] = {
452997,
454020,
},
["Tocco del Magus Migliorato"] = {
453002,
},
["[DNT] Lihtgat Eating"] = {
453006,
},
["Nerubian Swarmer - Carry Spool [DNT]"] = {
453008,
},
["[DNT] Murroch repair dialogue 1"] = {
453011,
},
["[DNT] Energy Reading Override"] = {
453023,
},
["[DNT]  Energy Reading Area Trigger Aura"] = {
453026,
},
["Rabbia Contenuta"] = {
453027,
},
["Call Down Beam Visual"] = {
453033,
},
["Agonia Instabile"] = {
453034,
453035,
},
["Esplosione della Pozione Esplosiva"] = {
453039,
},
["Inseguimento Conduttivo"] = {
453041,
453042,
453048,
453052,
},
["Pulizia..."] = {
453047,
},
["[DNT] Mist Channel"] = {
453058,
},
["[DNT] Summon Cogwalker"] = {
453060,
},
["[DNT] Maintain Cogwalker Summon"] = {
453061,
},
["Contusione Venata di Vuoto"] = {
453062,
453064,
},
["Bandana [DNT]"] = {
453065,
},
["Afflizione Instabile Potenziata"] = {
453070,
453077,
},
["Raffica Appiccicosa"] = {
453073,
},
["Tartaruga delle Fogne di Dalaran"] = {
453076,
},
["Knockback + 3 sec stun [DNT]"] = {
453078,
},
["Dardo d'Ombra Migliorato"] = {
453080,
},
["Abbandonato"] = {
453083,
},
["Espulsione Melma"] = {
453084,
453088,
453093,
},
["Summon Balloon [DNT]"] = {
453089,
453111,
453312,
460186,
460188,
460189,
},
["Pozzanghera di Miele"] = {
453098,
453101,
},
["[DNT] Cosmetic - Ascended Nerubian Eating Leech"] = {
453104,
},
["Abbraccio dell'Evocatore"] = {
453105,
},
["Roccia Scheggiata"] = {
453116,
453119,
453121,
},
["[DNT] Puppetmaster Web Beam"] = {
453127,
},
["Kobyss Puzzle (DNT)"] = {
453128,
},
["Limite alle Ricompense"] = {
453132,
},
["[DNT] Fury of N'Zoth"] = {
453133,
453186,
},
["[DNT] Q03 Draenei Conversation"] = {
453134,
},
["Rocchetto Avvolto"] = {
453135,
1232286,
},
["[DNT] Q03 Goblin Conversation"] = {
453136,
},
["[DNT] Q03 Human Conversation"] = {
453137,
},
["[DNT] Q03 Orc Conversation"] = {
453138,
},
["Cancel Puzzle (DNT)"] = {
453139,
462932,
1216663,
},
["Notte Collassante"] = {
453140,
453141,
453153,
453154,
453171,
453173,
453184,
},
["[DNT] murroch saurolisk ping area"] = {
453143,
},
["Bombardamento di Velenbraci"] = {
453144,
453145,
},
["[DNT] Cogwalker Anim Replacement"] = {
453148,
},
["Ragnatela Finissima"] = {
453149,
453152,
},
["[DNT] Cogwalker Mount Anim Replacement"] = {
453150,
},
["[DNT] Cogwalker Anim Replacement Auras"] = {
453151,
},
["Occhiali Stilosi"] = {
453155,
},
["Sintonia di Beledar"] = {
453156,
},
["Torcia dello Speleologo"] = {
453163,
},
["Puntura Necrotica"] = {
453164,
453174,
},
["Crudeltà Scaltra"] = {
453172,
},
["Salto al Punto di Difesa"] = {
453178,
},
["Contributo in Cera"] = {
453180,
},
["[DNT]Smokey Soil"] = {
453181,
},
["Fratture Frantumanti"] = {
453187,
453188,
453190,
453192,
},
["Palla di Fuoco Fungina"] = {
453191,
},
["Scettro del Lato Positivo"] = {
453193,
},
["Necro Warning (DNT)"] = {
453197,
},
["Tremore d'Espulsione"] = {
453200,
1217608,
},
["[DNT] Q04 Beckon Conversation"] = {
453201,
},
["Schiacciamento della Trachea"] = {
453202,
453203,
453262,
},
["[DNT] Cindering Wounds"] = {
453204,
},
["Effluvi Persistenti"] = {
453211,
453377,
},
["Raggio di Ossidiana"] = {
453212,
453213,
453214,
453275,
453310,
},
["Encomio della Fratellanza del Torio"] = {
453215,
},
["Encomio della Tribù Zandalari"] = {
453217,
},
["Encomio dei Profanatori"] = {
453218,
},
["Encomio della Lega di Arathor"] = {
453219,
},
["Encomio dell'Alba d'Argento"] = {
453220,
},
["Encomio del Rifugio dei Mordilegno"] = {
453221,
},
["Encomio degli Addestratori delle Fiere Glaciali"] = {
453223,
},
["Encomio degli Istruttori di Devasauri"] = {
453225,
},
["Encomio del Clan Lupi Bianchi"] = {
453226,
},
["Encomio della Guardia dei Piccatonante"] = {
453227,
},
["Encomio dei Seguaci di Idraxis"] = {
453228,
},
["Encomio dei Predoni Cantaguerra"] = {
453229,
},
["Encomio delle Sentinelle Alargentea"] = {
453230,
},
["Encomio della Stirpe di Nozdormu"] = {
453231,
},
["[DNT] Player Can Move Through Cave Door"] = {
453238,
},
["Rinnovo della Radice"] = {
453242,
453252,
},
["Detonazione Coagulo"] = {
453247,
},
["Tartaruga da Battaglia d'Ebano Selvaggia"] = {
453255,
},
["Ride [DNT]"] = {
453256,
459719,
},
["Piccolo Fiammeo"] = {
453266,
},
["[DNT] Fog Beast Effect"] = {
453269,
},
["Bomba di Spore di Trungal"] = {
453273,
453291,
453292,
},
["Azzeramento Tempi di Recupero di Alchimia"] = {
453274,
},
["Personal Phase Aura [DNT]"] = {
453276,
},
["Spore di Trungal"] = {
453277,
},
["Borsa del Corriere di Arathor"] = {
453281,
},
["Capitano dei Sureki"] = {
453287,
453288,
},
["[DNT] Wicklighter Stand anim change"] = {
453296,
},
["Attivazione Protocolli di Ritorno"] = {
453299,
},
["Evocazione: Meccapasso"] = {
453300,
453301,
},
["Pezzo di Zaffiro Massiccio"] = {
453304,
},
["Tied Up (DNT)"] = {
453308,
},
["Prisma Pentadorato del Professore"] = {
453313,
},
["Fruttuosa!"] = {
453315,
},
["Espulso dalla Città"] = {
453316,
453351,
453819,
459043,
459044,
},
["Bozzolo di Ragnatela"] = {
453317,
453318,
453349,
453818,
459041,
},
["Nerubian Swarmer - Carry Scroll [DNT]"] = {
453322,
},
["Funghi di Zucchero"] = {
453324,
},
["Bottino Abbandonato"] = {
453325,
},
["Teletrasporto: Macchina del Risveglio"] = {
453336,
460387,
},
["Teletrasporto: Vestibolo del Risveglio"] = {
453337,
},
["[DNT] Arbauch's Ward Visual"] = {
453347,
},
["Web Visuals Despawn [DNT]"] = {
453361,
},
["Clear Web Cocoon [DNT]"] = {
453363,
},
["Clear Web Visuals [DNT]"] = {
453364,
},
["Web Eject [DNT]"] = {
453365,
},
["Ascoltatore di Imprese"] = {
453370,
},
["Awful [DNT]"] = {
453378,
},
["Shut Down Personal Phase [DNT]"] = {
453379,
},
["Poor [DNT]"] = {
453380,
},
["Ardesia Lucidata dall'Erosione"] = {
453381,
},
["Ok [DNT]"] = {
453382,
},
["Good [DNT]"] = {
453383,
},
["Ricordo di Spine"] = {
453386,
453390,
453396,
453559,
},
["[DNT] Ping Cogwalker - Walkoff"] = {
453389,
},
["Marchio dell'Eradicatore"] = {
453391,
453392,
454666,
454673,
454677,
},
["[DNT] Tending the Bar"] = {
453397,
},
["Ricordo della Battaglia Frenetica"] = {
453401,
453410,
453552,
},
["[DNT] Final Vanishing Stalker Slain"] = {
453402,
},
["Fuoco Turbinante"] = {
453405,
},
["Aria Turbinante"] = {
453409,
},
["Launch Quest - The Dragon Isles Await [DNT]"] = {
453412,
453519,
465294,
465296,
},
["Finalize Dish [DNT]"] = {
453414,
},
["Strappamento Erbacce..."] = {
453417,
},
["Ologramma di Ranuncolo"] = {
453419,
},
["Shut Down set Ping Aura [DNT]"] = {
453421,
},
["Check for Players [DNT]"] = {
453422,
},
["[DNT] Scenario - Send Event - Progress Increment 3"] = {
453423,
},
["Effetti Collaterali"] = {
453425,
453427,
},
["Serie Sfavorevole"] = {
453428,
},
["Melma Volatile"] = {
453429,
453431,
},
["Nerubian Priest - Hold Scroll [DNT]"] = {
453434,
},
["Bagno di Lava"] = {
453435,
453437,
},
["Mina di Gelo dei Goblin"] = {
453436,
453438,
},
["Presenza Instabile"] = {
453439,
453442,
},
["[DNT]Dummy Test"] = {
453446,
},
["Avanguardia della Giustizia"] = {
453451,
},
["Caso Limite"] = {
453457,
},
["Punito di Recente"] = {
453463,
},
["Summon Rook [DNT]"] = {
453470,
},
["Speak to Shipwright [DNT]"] = {
453476,
},
["Remove Cocoon [DNT]"] = {
453479,
},
["[DNT] Summon Mineral Elemental"] = {
453480,
},
["Via col Vento"] = {
453481,
},
["11.0 Delves - Nerubian - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
453483,
},
["Ricordo di Vita Sostenuta"] = {
453485,
453486,
453557,
},
["Fusibili di Sicurezza Ricalibrati"] = {
453488,
},
["[DNT] Drain Corpse"] = {
453489,
},
["Ricordo di Morte Ingannata"] = {
453490,
453492,
},
["Telefono per Auto"] = {
453491,
},
["Inseguitore della Morte"] = {
453494,
},
["Decay Spread (DNT)"] = {
453495,
},
["[DNT] Questline Complete Send Event"] = {
453500,
},
["Shroom Destroyed (DNT)"] = {
453502,
},
["11.0 Delves - Nerubian - Submerge and Emerge (Hufton)"] = {
453504,
},
["Onde d'Urto dei Sureki"] = {
453507,
453509,
},
["Granata Tascabile"] = {
453510,
453782,
},
["Vortice del Decadimento"] = {
453511,
453512,
453514,
},
["Contusione del Decadimento"] = {
453513,
},
["[DNT] Summon Alternative Vignette Stalker"] = {
453515,
},
["[DNT] Start Scenario - Silithus"] = {
453516,
},
["Giocattolo Accordo Radioso"] = {
453517,
},
["Mago d'Ombra"] = {
453518,
},
["[DNT] Scenario - Send Event - Mid Boss Kill Credit"] = {
453520,
},
["Ricordo della Morte Ingannata"] = {
453555,
},
["Tinto di Viola Regale"] = {
453558,
},
["Tinto di Rosso Carminio"] = {
453561,
},
["Tinto di Verde Arsenico"] = {
453566,
},
["Patto degli Ered'ruin"] = {
453568,
},
["[PH] Erupting Protection Seal"] = {
453569,
},
["[PH] Arathor Armor Patch"] = {
453570,
},
["[PH] Crystal Gazer's Gauntlets"] = {
453571,
},
["Benedizione di Beledar"] = {
453572,
466607,
466608,
466612,
},
["[PH] Avoiding Grasp"] = {
453574,
},
["[PH] Entangled Claymore"] = {
453576,
},
["[DNT] Get POI Bunnies"] = {
453578,
},
["Sbam!"] = {
453588,
453591,
473149,
1217638,
},
["Demone Guardiano"] = {
453590,
1251979,
},
["Passo di Sangue"] = {
453595,
},
["[DNT] The Black Blood Power Bar Color"] = {
453596,
},
["Disegno!"] = {
453597,
},
["Debilitazione Arcana"] = {
453598,
453599,
},
["Sintonia Eterea"] = {
453600,
453601,
453602,
458388,
1243307,
},
["Ping Victory (DNT)"] = {
453603,
},
["Languorino"] = {
453604,
},
["Protocollo di Sterminio"] = {
453611,
453612,
},
["Siediti e Ascolta"] = {
453613,
},
["Candela per Mascotte"] = {
453621,
},
["Monaco Mastro Birraio, Set di Classe 11.0, 2 Pezzi"] = {
453623,
},
["Monaco Mastro Birraio, Set di Classe 11.0, 4 Pezzi"] = {
453624,
},
["Monaco Impeto, Set di Classe 11.0, 4 Pezzi"] = {
453625,
454505,
},
["Monaco Impeto, Set di Classe 11.0, 2 Pezzi"] = {
453626,
},
["Monaco Misticismo, Set di Classe 11.0, 4 Pezzi"] = {
453627,
},
["Monaco Misticismo, Set di Classe 11.0, 2 Pezzi"] = {
453628,
},
["Cavaliere della Morte Sangue, Set di Classe 11.0, 2 Pezzi"] = {
453629,
},
["Cavaliere della Morte Sangue, Set di Classe 11.0, 4 Pezzi"] = {
453630,
},
["Cavaliere della Morte Gelo, Set di Classe 11.0, 4 Pezzi"] = {
453631,
},
["Cavaliere della Morte Empietà, Set di Classe 11.0, 4 Pezzi"] = {
453632,
},
["Cavaliere della Morte Empietà, Set di Classe 11.0, 2 Pezzi"] = {
453633,
},
["Cavaliere della Morte Gelo, Set di Classe 11.0, 2 Pezzi"] = {
453634,
},
["Guerriero Armi, Set di Classe 11.0, 2 Pezzi"] = {
453636,
},
["Guerriero Armi, Set di Classe 11.0, 4 Pezzi"] = {
453637,
},
["Guerriero Furia, Set di Classe 11.0, 4 Pezzi"] = {
453638,
},
["Guerriero Furia, Set di Classe 11.0, 2 Pezzi"] = {
453639,
},
["Guerriero Protezione, Set di Classe 11.0, 2 Pezzi"] = {
453640,
},
["Guerriero Protezione, Set di Classe 11.0, 4 Pezzi"] = {
453641,
},
["Stregone Afflizione, Set di Classe 11.0, 4 Pezzi"] = {
453642,
},
["Stregone Afflizione, Set di Classe 11.0, 2 Pezzi"] = {
453643,
},
["Stregone Demonologia, Set di Classe 11.0, 2 Pezzi"] = {
453644,
},
["Stregone Demonologia, Set di Classe 11.0, 4 Pezzi"] = {
453645,
},
["Stregone Distruzione, Set di Classe 11.0, 4 Pezzi"] = {
453646,
},
["Stregone Distruzione, Set di Classe 11.0, 2 Pezzi"] = {
453647,
},
["Cacciatore Precisione di Tiro, Set di Classe 11.0, 2 Pezzi"] = {
453648,
},
["Cacciatore Precisione di Tiro, Set di Classe 11.0, 4 Pezzi"] = {
453650,
},
["Cacciatore Affinità Animale, Set di Classe 11.0, 4 Pezzi"] = {
453651,
},
["Cacciatore Sopravvivenza, Set di Classe 11.0, 2 Pezzi"] = {
453652,
},
["Cacciatore Sopravvivenza, Set di Classe 11.0, 4 Pezzi"] = {
453653,
},
["Cacciatore Affinità Animale, Set di Classe 11.0, 2 Pezzi"] = {
453654,
},
["Paladino Castigo, Set di Classe 11.0, 2 Pezzi"] = {
453655,
},
["Paladino Castigo, Set di Classe 11.0, 4 Pezzi"] = {
453656,
},
["Paladino Protezione, Set di Classe 11.0, 2 Pezzi"] = {
453657,
},
["Paladino Sacro, Set di Classe 11.0, 2 Pezzi"] = {
453658,
},
["Paladino Sacro, Set di Classe 11.0, 4 Pezzi"] = {
453659,
},
["[DNT] Shortcut 1 Progress"] = {
453661,
},
["Paladino Protezione, Set di Classe 11.0, 4 Pezzi"] = {
453662,
},
["Druido Guardiano Ferino, Set di Classe 11.0, 4 Pezzi"] = {
453664,
},
["Druido Guardiano Ferino, Set di Classe 11.0, 2 Pezzi"] = {
453665,
},
["Druido Equilibrio, Set di Classe 11.0, 2 Pezzi"] = {
453666,
},
["Druido Equilibrio, Set di Classe 11.0, 4 Pezzi"] = {
453667,
},
["Druido Rigenerazione, Set di Classe 11.0, 4 Pezzi"] = {
453668,
},
["Druido Rigenerazione, Set di Classe 11.0, 2 Pezzi"] = {
453669,
},
["Druido Aggressore Ferino, Set di Classe 11.0, 2 Pezzi"] = {
453670,
},
["Evocatore Fortificazione, Set di Classe 11.0, 4 Pezzi"] = {
453671,
456220,
456221,
},
["Evocatore Fortificazione, Set di Classe 11.0, 2 Pezzi"] = {
453672,
},
["Evocatore Conservazione, Set di Classe 11.0, 2 Pezzi"] = {
453673,
},
["Evocatore Conservazione, Set di Classe 11.0, 4 Pezzi"] = {
453674,
},
["Evocatore Devastazione, Set di Classe 11.0, 4 Pezzi"] = {
453675,
},
["Evocatore Devastazione, Set di Classe 11.0, 2 Pezzi"] = {
453676,
},
["Sacerdote Sacro, Set di Classe 11.0, 2 Pezzi"] = {
453677,
},
["Sacerdote Sacro, Set di Classe 11.0, 4 Pezzi"] = {
453678,
},
["Sacerdote Disciplina, Set di Classe 11.0, 4 Pezzi"] = {
453679,
},
["Sacerdote Disciplina, Set di Classe 11.0, 2 Pezzi"] = {
453680,
},
["Sacerdote Ombra, Set di Classe 11.0, 2 Pezzi"] = {
453681,
},
["Sacerdote Ombra, Set di Classe 11.0, 4 Pezzi"] = {
453682,
},
["Sciamano Elementale, Set di Classe 11.0, 2 Pezzi"] = {
453684,
},
["Sciamano Elementale, Set di Classe 11.0, 4 Pezzi"] = {
453685,
},
["[DNT] Accepting Donations"] = {
453686,
},
["Assassinio Assoluto"] = {
453687,
453693,
},
["Ferocia di F'harg"] = {
453704,
},
["Sciamano Rigenerazione, Set di Classe 11.0, 2 Pezzi"] = {
453705,
},
["Sciamano Rigenerazione, Set di Classe 11.0, 4 Pezzi"] = {
453706,
},
["Cacciatore di Demoni Vendetta, Set di Classe 11.0, 2 Pezzi"] = {
453707,
},
["Sciamano Potenziamento, Set di Classe 11.0, 4 Pezzi"] = {
453708,
},
["Schianto Fradicio"] = {
453709,
},
["Cacciatore di Demoni Vendetta, Set di Classe 11.0, 4 Pezzi"] = {
453710,
},
["Cacciatore di Demoni Rovina, Set di Classe 11.0, 2 Pezzi"] = {
453711,
},
["Cacciatore di Demoni Rovina, Set di Classe 11.0, 4 Pezzi"] = {
453712,
},
["Ladro Assassinio, Set di Classe 11.0, 2 Pezzi"] = {
453713,
},
["Ladro Assassinio, Set di Classe 11.0, 4 Pezzi"] = {
453714,
},
["Ladro Fuorilegge, Set di Classe 11.0, 2 Pezzi"] = {
453715,
},
["Ladro Scaltrezza, Set di Classe 11.0, 2 Pezzi"] = {
453716,
},
["Ladro Scaltrezza, Set di Classe 11.0, 4 Pezzi"] = {
453717,
},
["Ladro Fuorilegge, Set di Classe 11.0, 4 Pezzi"] = {
453718,
},
["Mago Gelo, Set di Classe 11.0, 2 Pezzi"] = {
453719,
},
["Mago Gelo, Set di Classe 11.0, 4 Pezzi"] = {
453720,
},
["Mago Fuoco, Set di Classe 11.0, 4 Pezzi"] = {
453721,
},
["Mago Fuoco, Set di Classe 11.0, 2 Pezzi"] = {
453722,
},
["Mago Arcano, Set di Classe 11.0, 2 Pezzi"] = {
453723,
},
["Mago Arcano, Set di Classe 11.0, 4 Pezzi"] = {
453724,
},
["[DNT] Bombing Run Drake Guard Tracking Aura"] = {
453725,
},
["Parola di Supremazia"] = {
453726,
},
["Accensione Inestinguibile"] = {
453727,
453734,
453762,
453764,
453765,
453796,
453797,
453836,
453837,
453838,
453839,
},
["Alterazione Affinata"] = {
453729,
},
["Canto Radioso"] = {
453731,
},
["Vomito Brinoso"] = {
453732,
453733,
453747,
453748,
453757,
453760,
453761,
},
["Alghesplosione"] = {
453735,
453736,
453738,
453745,
453749,
458788,
},
["Calcio Salato"] = {
453739,
},
["Cane Fedele"] = {
453741,
},
["Globi di Difesa Aerea"] = {
453742,
453743,
453750,
453756,
453767,
},
["Kit Rapido per Candele di Micciaspiccia"] = {
453753,
453759,
},
["Punizione di Sacrofuoco"] = {
453763,
},
["Nova di Sacrofuoco"] = {
453766,
},
["Eco Bevifaglia"] = {
453770,
457507,
},
["Kill Credit: Kick Salt"] = {
453775,
},
["Fiamme Titaniche"] = {
453776,
},
["Potere Manifesto"] = {
453783,
1245640,
},
["Montone Litico dell'Ordinante Terrigeno"] = {
453785,
},
["[DNT] Nerubian Carry Food Tray 01"] = {
453794,
},
["Fusione di Luce e Pazzia"] = {
453799,
},
["Servitore"] = {
453809,
},
["Raccolta Attrezzi"] = {
453812,
463323,
},
["Componente Caotica Nascosta"] = {
453813,
453817,
455326,
},
["[DNT] Cruisin' for a Bruisin'"] = {
453815,
453816,
453831,
},
["Filo Regale"] = {
453820,
453825,
},
["Tempo di Recupero Caotico Nascosto"] = {
453823,
},
["Ciclo d'Energia"] = {
453828,
},
["Chiamata Risvegliante"] = {
453840,
453841,
},
["Abort Conversations [DNT]"] = {
453842,
469374,
},
["Infusione Concentrata"] = {
453844,
},
["Energia Risonante"] = {
453845,
453846,
453850,
},
["Impulso Adrenalinico"] = {
453848,
453852,
},
["Periodic Webbing Aura [DNT]"] = {
453853,
},
["Salto della Montagna"] = {
453854,
453855,
},
["Vittima Immobilizzata"] = {
453856,
},
["Giudizio dell'Oceano"] = {
453863,
453871,
455635,
},
["[DNT] Donating Aura"] = {
453866,
},
["Ispettore Commerciale"] = {
453873,
},
["Anime Rigurgitate"] = {
453875,
453882,
453885,
453892,
453965,
455667,
},
["Verde Militante"] = {
453876,
453878,
453879,
},
["Riserva di Idromele Cinereo"] = {
453877,
453971,
},
["[DNT] Alhainr Flower Aura"] = {
453881,
454604,
},
["Cancel Ribbon Spell Override Aura [DNT]"] = {
453886,
},
["Filatura Setosa"] = {
453888,
453889,
},
["[DNT] Alhainr Ghost Effect"] = {
453890,
},
["Informazione"] = {
453893,
},
["Viola di Mezzanotte"] = {
453894,
},
["[DNT] REMOVE Donating Aura"] = {
453895,
},
["Trasformazione degli Haranir"] = {
453896,
456427,
468982,
474041,
},
["Canzone delle Spore"] = {
453897,
453945,
453946,
453976,
454417,
454597,
1222734,
1222738,
},
["See Harronir Transformed Phase"] = {
453903,
},
["[DNT] Tornado"] = {
453904,
},
["Brutalità Demoniaca"] = {
453908,
},
["Mr. Gelatina"] = {
453913,
},
["Port to Zandalar [DNT]"] = {
453914,
462349,
},
["Port to Depot [DNT]"] = {
453915,
462345,
},
["Forma Perfezionata"] = {
453917,
},
["Urla Incessanti"] = {
453918,
453936,
453943,
},
["Infusione Cosmica"] = {
453920,
1234571,
},
["Scrigno di Sfarzosità del Sovrano"] = {
453922,
455871,
},
["Ramio"] = {
453923,
},
["[DNT] Shortcut 1 Activation"] = {
453928,
},
["Bottino da Battaglia Vincolato alla Brigata dell'Avventuriero"] = {
453929,
},
["Completo del Re Scheletro"] = {
453930,
},
["Chiave dello Scrigno Ripristinata Acquistabile"] = {
453933,
467093,
1224304,
},
["Chiave dello Scrigno Ripristinata Scontata"] = {
453934,
467087,
},
["Schiusura..."] = {
453937,
},
["Incatenato da una Ragnatela"] = {
453941,
},
["Mini ToS [DNT]"] = {
453952,
},
["Completo del Signore Dorato"] = {
453961,
},
["Grumo di Cristalli di Risonanza"] = {
453963,
467198,
},
["Completo dell'Aristocratico Rosso Sangue"] = {
453966,
},
["Grido della Madre della Guerra"] = {
453967,
},
["Rabbia Sanguigna"] = {
453972,
},
["[DNT]Shadow Visual"] = {
453973,
},
["Web Beam - Guard to Prisoners[DNT]"] = {
453974,
},
["Bubble Visual [DNT]"] = {
453975,
},
["Evocazione: F.U.F.F.I."] = {
453977,
},
["F.U.F.F.I."] = {
453978,
453979,
453988,
},
["Evocazione di Coccole di Massa"] = {
453980,
},
["[DNT] Alhainr Nature Dissolve"] = {
453982,
},
["Trattamento con Pozione"] = {
453985,
},
["[DNT] Stomp Slime"] = {
453991,
},
["[DNT] Despawn Summoned Spores"] = {
453992,
},
["Trattato di Recente"] = {
453996,
},
["Scarica Spezzavolontà"] = {
453997,
},
["Stretta di Alhainr"] = {
453998,
},
["Potenza Duratura"] = {
454001,
454002,
},
["F.U.F.F.I. Addormentato"] = {
454005,
},
["Lava Ribollente"] = {
454013,
454215,
454216,
},
["[DNT] Faerin Sheathe"] = {
454018,
},
["Invocatempeste"] = {
454021,
},
["[DNT] Nature Dissolve Out + Transform Invis Stalker"] = {
454031,
},
["Incarico Speciale Sbloccato"] = {
454041,
1240182,
1258416,
1271554,
1277255,
1278022,
1289808,
},
["Accordi Radiosi"] = {
454043,
},
["Barrel Collected [DNT]"] = {
454045,
},
["Tunnel Collapsed [DNT]"] = {
454046,
},
["Generic Ride Aura Seat 1 (DNT)"] = {
454048,
},
["Luch Convo (DNT)"] = {
454054,
},
["Rinfresco Abbondante"] = {
454094,
454096,
462660,
1233738,
1233739,
1233740,
1233741,
1233742,
1233743,
1233744,
1233745,
1233746,
1233747,
1233748,
1233749,
1233750,
1233751,
1233752,
1233753,
1233754,
1233755,
1233756,
1233757,
1233758,
1233759,
1233760,
1233761,
1233762,
1233763,
1233764,
1233765,
1233766,
1233767,
1233768,
1233769,
1233770,
1305159,
},
["Ben Nutrito Abbondante"] = {
454188,
462180,
462181,
462182,
462183,
462184,
462185,
462186,
462187,
462188,
462189,
462190,
462191,
462192,
462193,
462194,
462195,
462196,
462197,
462198,
462199,
462200,
462201,
462202,
462203,
462204,
462205,
462206,
462207,
462208,
462209,
462210,
1232076,
1232078,
1232080,
1232082,
1233703,
1233704,
1233705,
1233706,
1233707,
1233708,
1233709,
1233710,
1233711,
1233712,
1233713,
1233714,
1233715,
1233716,
1233717,
1233718,
1233719,
1233720,
1233721,
1233722,
1233723,
1233724,
1233725,
1233726,
1233727,
1233728,
1233729,
1233730,
1233731,
1233732,
1233733,
1284641,
1284642,
1284643,
1284644,
1284647,
1284648,
1284649,
1284650,
1285644,
1305150,
1305153,
1305155,
1305157,
},
["11.0 Delves - Order of Night - NPCs Interact - Ad on Aura - Force Choke and Strangle (Hufton)"] = {
454190,
},
["Carica di Fango"] = {
454198,
454201,
454205,
454206,
454212,
454213,
454304,
},
["Richiamo della Tempesta Tonante"] = {
454200,
454202,
},
["Radici Rigenerative"] = {
454211,
1308661,
},
["Cosmetic - Frozen Anim Book Read"] = {
454218,
},
["Teach Engineering Schematic (DNT)"] = {
454222,
454223,
454224,
454225,
454226,
454227,
454228,
454229,
454230,
454231,
454232,
454233,
454234,
454235,
454236,
454237,
454238,
454239,
454240,
454241,
454242,
454243,
454244,
454245,
454246,
454247,
454248,
454249,
454250,
454251,
454252,
454253,
454254,
454255,
454256,
454257,
454258,
454259,
454260,
454261,
454262,
454263,
454264,
454265,
454266,
454267,
454268,
454269,
454270,
454271,
454272,
454273,
454274,
454275,
454276,
454277,
454278,
454279,
454280,
454281,
459300,
461726,
},
["Lava Furente"] = {
454283,
},
["[DNT] Lava Pit Visual"] = {
454284,
},
["Sfida del Fato"] = {
454286,
},
["Void Missile - Cosmetic"] = {
454290,
454298,
1214007,
1214547,
1245590,
1258980,
},
["Condotto dell'Idraulico Terrigeno"] = {
454291,
},
["[DNT] Cosmetic - Desaturate, Vertex (HCR)"] = {
454302,
},
["[DNT] Force Summoner to Cast Radiant Crystal"] = {
454303,
},
["[DNT] Clear"] = {
454306,
},
["[DNT]Check Aura"] = {
454307,
},
["Ragnatele Uncinate"] = {
454311,
},
["[DNT] Thunderstorm Allowance"] = {
454313,
},
["Standing on the Tracks [DNT]"] = {
454315,
},
["Fischietto del Grande Felino"] = {
454320,
454490,
},
["Trappola Palustre"] = {
454340,
454724,
454742,
},
["[PH]Aura >=75"] = {
454346,
},
["[PH]75>Aura >=50"] = {
454347,
},
["[PH]50>Aura >=25"] = {
454348,
},
["Talismano della Fiamma"] = {
454349,
454354,
454356,
},
["Gloria Raggiante"] = {
454353,
458359,
462048,
},
["Correnti Impetuose"] = {
454372,
454376,
},
["Poltiglia Ardente"] = {
454374,
},
["Estasi Malefica Migliorata"] = {
454378,
},
["Azzeramento Tempi di Recupero di Ingegneria"] = {
454387,
},
["Piccone Maledetto"] = {
454396,
454404,
454405,
461368,
},
["Rotolo di Tessistoffa Raffinata"] = {
454397,
},
["Unga"] = {
454403,
454415,
454420,
454458,
},
["Clic su Larva di Seta di Ragno"] = {
454406,
},
["[DNT] 11.0 Z5 - Cosmetic - 11GFX_Web_BuffChest_State"] = {
454407,
},
["Grub fear aura [DNT]"] = {
454416,
454418,
},
["Gioco del Fato"] = {
454419,
454421,
},
["Borsa Recisa"] = {
454431,
455548,
},
["Marcia Inesorabile"] = {
454432,
},
["Arrivo della Morte"] = {
454433,
457333,
457343,
},
["Destino Scritto"] = {
454435,
},
["Vomito Puzzolente"] = {
454440,
},
["Diventare un Pescatore Algari"] = {
454441,
},
["Tu e la Competenza in Pesca"] = {
454442,
},
["Spigola di Fiume Quieta"] = {
454443,
},
["[DNT] WTF Storm"] = {
454444,
},
["[DNT] Droghun Cosmetic Cast"] = {
454449,
},
["[DNT] Highlight"] = {
454452,
1297325,
},
["[DNT] Clear the Bar"] = {
454456,
454459,
},
["[DNT] Gather Fuel Complete Credit"] = {
454460,
},
["Complete Event for Linked Quests [DNT]"] = {
454461,
469203,
},
["Bunga"] = {
454463,
},
["Flight Master (DNT)"] = {
454470,
},
["Aeronave: Ali 05 - Ala con lanterna"] = {
454473,
},
["Aeronave: Retro 02 - Multiscarico"] = {
454474,
},
["Aeronave: Muso 05 - Lanterna"] = {
454475,
},
["Aeronave: Tetto 03 - Zeppelin"] = {
454476,
},
["Skardyn Jump - Rear Chasm 01 [DNT]"] = {
454477,
},
["Aeronave: Colore Scafo 01 - Marrone"] = {
454478,
},
["Skardyn Jump - Rear Chasm 02 [DNT]"] = {
454479,
},
["Pioggia della Crociata"] = {
454481,
454486,
454487,
454500,
},
["[DNT] Wardstone Death"] = {
454482,
},
["Tutt'uno col Vento"] = {
454484,
},
["Assalti della Tigre"] = {
454485,
},
["Cernia Speziata del Crepuscolo"] = {
454497,
455542,
},
["Ferocia della Tigre"] = {
454502,
454508,
},
["Frammentazione Deformata"] = {
454521,
},
["[DNT] Skardyn Kill Counter"] = {
454532,
456837,
},
["Theater Troupe: CANCEL OPT-IN Aura [DNT]"] = {
454538,
},
["Pile of Barrels VFX [DNT]"] = {
454540,
},
["Rubble Spawned [DNT]"] = {
454545,
},
["Cifrari Migliorati"] = {
454547,
},
["Pestatura Migliorata"] = {
454548,
},
["Inchiostri Migliorati"] = {
454549,
},
["Contratti Migliorati"] = {
454550,
},
["Missive Migliorate"] = {
454551,
},
["Rune Vantus Migliorate"] = {
454552,
},
["Forziere dell'Attore Amatoriale"] = {
454553,
},
["Forziere dell'Attore Novizio"] = {
454554,
},
["Forziere dell'Attore Esperto"] = {
454555,
},
["Bacio"] = {
454567,
},
["Lancio Calice"] = {
454572,
454573,
},
["Lancio Arazzo"] = {
454574,
454575,
},
["Waxbeard Charge No Provoke [DNT]"] = {
454581,
},
["Volo in Scialuppa"] = {
454582,
},
["[DNT] Choice Complete Credit"] = {
454590,
463432,
},
["Inseguimento Divorante"] = {
454596,
454598,
454599,
},
["Trasporto Barile di Petrolio"] = {
454601,
},
["Template Aura Fixer"] = {
454603,
},
["Kill Passenger [DNT]"] = {
454607,
},
["[DNT] Dead Shredder Flower Cosmetc"] = {
454608,
454623,
454624,
},
["Avaria Meccanica"] = {
454614,
454615,
454643,
454644,
},
["Demon Hunter Havoc 11.0 Class Set 2pc"] = {
454616,
},
["Saluto Militare"] = {
454618,
454620,
454649,
},
["Demon Hunter Havoc 11.0 Class Set 4pc"] = {
454626,
},
["Rapsodia Tagliente"] = {
454628,
454665,
},
["Azionamento Magnete per Parti di Riciclo"] = {
454631,
},
["Flag Tracking  Quest [DNT]"] = {
454635,
},
["Mezzogiorno"] = {
454637,
},
["Coro Divorante"] = {
454638,
},
["[DNT] Dead Shredder Flower Cosmetic"] = {
454640,
},
["[DNT] Question 1 Icon Highlight"] = {
454641,
},
["[DNT] Question 2 Icon Highlight"] = {
454642,
},
["[DNT] Question 3 Icon Highlight"] = {
454645,
},
["VFX - Pile of Barrels Explosion [DNT]"] = {
454646,
},
["[DNT] remove highlight auras"] = {
454648,
},
["VFX - Rocks Falling [DNT]"] = {
454651,
},
["Barrel Explosion [DNT]"] = {
454652,
},
["Mostra Raggio d'Esplosione"] = {
454654,
1232886,
},
["[DNT] Alpha 12 Percent"] = {
454655,
},
["[DNT] Alpha 24 Percent"] = {
454656,
},
["[DNT] Alpha 36 Percent"] = {
454657,
},
["[DNT] Alpha 48 Percent"] = {
454658,
},
["[DNT] Alpha 60 Percent"] = {
454659,
},
["[DNT] Alpha 72 Percent"] = {
454660,
},
["[DNT] Alpha 84 Percent"] = {
454661,
},
["[DNT] Alpha 96 Percent"] = {
454662,
},
["[DNT] Summon Alhainr Ghost on Loot"] = {
454672,
},
["Skardyn Jump - Through Camp 02 [DNT]"] = {
454674,
},
["Nova della Terra"] = {
454675,
},
["Skardyn Jump - Through Camp 01 [DNT]"] = {
454676,
},
["Sciame di Skardyn - Impatto al Suolo Carica a Salto"] = {
454678,
},
["<DNT> Arrow"] = {
454681,
455475,
},
["Sofficiotto Astrale"] = {
454682,
},
["Teleport to Ground Floor [DNT]"] = {
454692,
},
["Rinascita dalle Ceneri"] = {
454693,
},
["[DNT] Alpha 0 Percent"] = {
454695,
},
["[DNT] Ping Spawngroup"] = {
454696,
1256511,
1290356,
},
["Ragnatele Rotanti"] = {
454700,
454722,
454751,
},
["Crosta Indurita"] = {
454705,
},
["[DNT] Idle Check"] = {
454712,
456978,
457009,
},
["Can See Lynx Treasure [DNT]"] = {
454713,
},
["Cat on a Walk [DNT]"] = {
454717,
},
["[DNT] Kill Me Ping"] = {
454723,
},
["Frantumazione della Gravità"] = {
454725,
1229033,
1231937,
1238713,
1238726,
},
["Possesso Carne di Lince"] = {
454727,
},
["Impeto Iperattivo"] = {
454729,
454732,
454736,
458133,
},
["Fornitura di Calore"] = {
454733,
},
["Sacchetto d'Oro Risonante"] = {
454738,
1282128,
},
["[DNT] Cosmetic - Nerubian Carry Food Tray 04"] = {
454739,
},
["Dimensioni Amichevoli"] = {
454740,
},
["Sbavante"] = {
454741,
},
["Distribuzione Biglietto"] = {
454743,
},
["[DNT] Cosmetic - Nerubian Carry Food Cocktails"] = {
454745,
},
["Ops, un Morso"] = {
454764,
},
["Summoning (DNT)"] = {
454768,
},
["Animafusa"] = {
454774,
},
["Teletrasporto: Ritorno a Dornogal"] = {
454775,
},
["[DNT] Cosmetic - Nerubian Mechanic - Suspension Web - Beam - 30' Range"] = {
454777,
},
["[DNT] Hallowfall Crystal Inverse Sound Squisher"] = {
454779,
},
["Powered Up (DNT)"] = {
454781,
1217854,
},
["Stomping Shoes (DNT)"] = {
454784,
},
["Free Lamplighter from Webs [DNT]"] = {
454797,
},
["Impulso Mentale"] = {
454798,
472165,
},
["Sostegno della Fiamma Lampeggiante"] = {
454799,
454954,
454961,
},
["[DNT] Kill Credit Scanner 3"] = {
454800,
},
["Sacca da Ingegnere"] = {
454801,
},
["Borsa di Alchimia"] = {
454802,
},
["Borsa di Oreficeria"] = {
454803,
},
["Sacca da minatore"] = {
454804,
},
["[DNT] Alhainr Summon Flowers"] = {
454805,
},
["[DNT] Alhainr Flower Aura - Targeting"] = {
454806,
},
["[DNT] Throw Mole"] = {
454811,
},
["[DNT] Mole Bite Cosmetic"] = {
454812,
},
["Vine Beam [DNT]"] = {
454814,
},
["Martello d'Opportunità"] = {
454817,
454849,
454850,
454852,
},
["Stone Beam [DNT]"] = {
454819,
},
["[DNT] Mole Rides Player"] = {
454820,
},
["Presa Soggiogante"] = {
454822,
454824,
},
["Mordicchiatura Brutale"] = {
454825,
},
["[DNT] Kick Out Blocker Aura"] = {
454827,
},
["[DNT] Ping Mole Trap"] = {
454828,
},
["[DNT] Mole Trap Area Trigger"] = {
454829,
},
["Avvio Energia del Barone Piccasolda"] = {
454834,
},
["[DNT] Mole Rider Count"] = {
454836,
},
["Shaman Enhancement 11.0 Class Set 2pc"] = {
454838,
},
["Druid Feral 11.0 Class Set 4pc"] = {
454839,
},
["Magia Nulla"] = {
454842,
},
["Mancato di Tanto Così"] = {
454843,
454847,
},
["[DNT] Decrement Mole Count on Creator"] = {
454846,
},
["Scudo Residuale"] = {
454851,
},
["[DNT] Beekeeper Room Audio Aura"] = {
454853,
},
["Can See Smuggler Treasure [DNT]"] = {
454854,
},
["Title Card [DNT]"] = {
454855,
},
["[DNT] Cancel Vicious Nibbling"] = {
454856,
},
["Raggio Bruciante"] = {
454861,
},
["Vivacità del Fuoco"] = {
454862,
},
["Scudo Antimagia Inferiore"] = {
454863,
},
["Infilzatura Terrigena"] = {
454864,
454870,
454872,
},
["Create Key [DNT]"] = {
454869,
},
["<DNT> Cancel Arrow 1"] = {
454874,
},
["Ragnatela Takt'ika"] = {
454876,
},
["Dardo Takt'iko"] = {
454877,
},
["Glifo - Diretto"] = {
454885,
468603,
},
["Sferzata Takt'ika"] = {
454888,
},
["[DNT] Kill Credit 02"] = {
454892,
},
["[DNT] Kill Credit 01"] = {
454893,
},
["[DNT] Kill Credit 03"] = {
454894,
},
["Mano Sollevata"] = {
454895,
454896,
454898,
},
["Torre Elettromagnetica"] = {
454899,
},
["Sferzata Elettromagnetica"] = {
454900,
},
["Ira Frammentata"] = {
454901,
454902,
454903,
454904,
454906,
},
["Trasporto Bobina Elettromagnetica"] = {
454908,
},
["Schieramento Bobina Elettromagnetica"] = {
454909,
},
["[DNT] Mole Nibble Effect"] = {
454913,
},
["[DNT] Remove Items 01"] = {
454914,
},
["[DNT] Remove Items 02"] = {
454915,
},
["[DNT] Remove Items 03"] = {
454916,
},
["[DNT] Low Harmony"] = {
454918,
},
["Impeto Voltaico"] = {
454919,
},
["Accumulo Bile"] = {
454927,
454944,
},
["Forza della Tigre"] = {
454943,
},
["Filatoio del Vandalo della Tela"] = {
454947,
454956,
},
["Carne Infilzata"] = {
454951,
},
["Kill Credit: Tap List [DNT]"] = {
454952,
},
["Fragore - Suono"] = {
454955,
},
["Preda Catturata"] = {
454957,
},
["Spawn Shadow Reward [DNT]"] = {
454958,
454959,
},
["Rumble - Sound + Visual"] = {
454960,
},
["Nota Armonica"] = {
454963,
454966,
458031,
458063,
458064,
},
["Nota Armonica Superiore"] = {
454964,
454971,
},
["Spettacolo Per Terrigeno Singolo"] = {
454967,
},
["Palco Principale"] = {
454968,
},
["Ricordo del Monastero"] = {
454969,
454970,
},
["[DNT] Lightspark Report Choice"] = {
454972,
},
["Spoken to (DNT)"] = {
454973,
},
["Mushroom (DNT)"] = {
454974,
},
["Vivacità dell'Ombra"] = {
454975,
},
["Vivacità della Natura"] = {
454976,
},
["Vivacità del Gelo"] = {
454977,
},
["Vivacità della Luce"] = {
454978,
},
["Vivacità dell'Arcano"] = {
454979,
},
["Vivacità della Forza"] = {
454980,
},
["Vivacità della Fiera"] = {
454982,
},
["Portata Arcana"] = {
454983,
},
["Summon Derill [DNT]"] = {
454984,
},
["Maintain Summon: Derill [DNT]"] = {
454985,
},
["[DNT] 11.0 Z1 - Giant Robot - Scorching Beam - 1 (RPS)"] = {
454992,
},
["[DNT] Surge Forward Hint"] = {
454993,
},
["[DNT] Whirling Surge Hint"] = {
454996,
},
["Piccone del Concorrente Algari"] = {
454997,
},
["Pugnale del Concorrente Algari"] = {
454998,
},
["Scettro del Concorrente Algari"] = {
454999,
},
["Scudo del Concorrente Algari"] = {
455000,
},
["Ascia del Concorrente Algari"] = {
455001,
},
["Spiedo del Concorrente Algari"] = {
455002,
},
["Granspada del Concorrente Algari"] = {
455003,
},
["Spada del Concorrente Algari"] = {
455004,
},
["Archibugio del Concorrente Algari"] = {
455005,
},
["Lampada del Concorrente Algari"] = {
455006,
},
["Pilastro del Concorrente Algari"] = {
455007,
},
["Bastone del Concorrente Algari"] = {
455008,
},
["Tenacia del Guardiano"] = {
455011,
},
["<DNT> Marker"] = {
455014,
},
["[DNT] Scorching Beam Aura"] = {
455015,
},
["Picchiata Malvagia"] = {
455016,
455027,
463272,
463274,
1309655,
1309701,
1309704,
},
["Rimozione Aure da Etichetta"] = {
455017,
},
["[DNT] Force Cast Auras"] = {
455018,
},
["Anniversario di WoW"] = {
455020,
},
["[DNT] Q03a/b/c - Quest Accept Conversation"] = {
455024,
},
["Rete Intrappolante"] = {
455026,
455032,
1292811,
1292817,
1293369,
1293454,
1293458,
},
["Sparizione Evocazione"] = {
455030,
470536,
},
["Oscurità dalla Luce"] = {
455033,
},
["Evocazione: Lincialo"] = {
455035,
455036,
},
["Evocazione: Morbidino"] = {
455037,
455038,
},
["Evocazione: Scintillino"] = {
455039,
455040,
},
["Evocazione: Gustavo"] = {
455041,
455042,
},
["Assalto all'Alba"] = {
455043,
},
["Raccolta Bandiera"] = {
455045,
},
["Benedizioni dello Stormo di Bronzo"] = {
455050,
465631,
},
["Eat Grub Achievement Aura [DNT]"] = {
455063,
},
["Cuciture Strette"] = {
455065,
},
["Ping Caterpillar [DNT]"] = {
455067,
},
["Dardo Telato Vorace"] = {
455069,
},
["Potere della Foresta"] = {
455070,
},
["Iniezione Rapida"] = {
455072,
},
["Infestato dalle Spore"] = {
455073,
},
["Festerbloom Call [DNT]"] = {
455074,
},
["Free Pets [DNT]"] = {
455076,
},
["Perseveranza del Signore degli Scarabei"] = {
455078,
455080,
},
["Adepto dello Yak Nero"] = {
455079,
},
["Guardia Acuita"] = {
455081,
},
["[DNT] Fog collector canceled warning"] = {
455082,
},
["Energizzazione Scarabeo Frangigusci"] = {
455083,
},
["Portal NPC appearance - BC"] = {
455087,
455106,
},
["Ondata di Tempesta"] = {
455088,
455089,
},
["Filo della Corsa"] = {
455092,
},
["[DNT] Golf Ball + Arrows"] = {
455095,
},
["Ondate Devastanti"] = {
455102,
455133,
455155,
},
["Portal NPC appearance - DF"] = {
455103,
},
["Portal NPC appearance - WoD"] = {
455105,
},
["Granulo di Energia"] = {
455107,
},
["Raffica Bruciante"] = {
455108,
},
["[DNT] Goblin Mole Cosmetic"] = {
455109,
},
["Furia Ardente"] = {
455111,
455116,
455119,
455121,
455124,
},
["Portal NPC appearance - MoP"] = {
455112,
},
["Portal NPC appearance - Legion"] = {
455113,
},
["Portal NPC appearance - BFA"] = {
455114,
},
["Portal NPC appearance - SL"] = {
455115,
},
["[DNT] Goblin Summon Mole Passenger"] = {
455118,
},
["Marea Oscura"] = {
455120,
455125,
455127,
455128,
455175,
455275,
},
["Lance di Permagelo"] = {
455122,
460590,
},
["Energia Conduttiva"] = {
455123,
},
["Tempeste Risvegliate"] = {
455129,
455130,
462131,
1238133,
},
["Cuortetro"] = {
455131,
},
["Benedizione della Fenice"] = {
455134,
455137,
},
["Magus Minaccioso"] = {
455135,
},
["Elisir della Determinazione"] = {
455139,
455179,
455180,
},
["[DNT]Truffle Scented"] = {
455142,
},
["Assalti Acrobatici"] = {
455143,
455144,
},
["[DNT] Collect Page"] = {
455145,
455151,
},
["Adozione Montone Litico Cuormarmoreo"] = {
455146,
},
["Riavvio della console"] = {
455149,
},
["(DNT) Puzzle Solved, Credit"] = {
455150,
},
["Sgranocchiamento Malvagio"] = {
455153,
},
["[DNT]Energize Purple"] = {
455154,
},
["Annebbiamento Notturno"] = {
455159,
},
["[DNT] Page Visual"] = {
455160,
},
["[DNT]Energize"] = {
455161,
460175,
1216506,
1216984,
1263535,
1283128,
},
["Vendetta Vivace"] = {
455163,
},
["[DNT] EPE RTC"] = {
455165,
},
["Guida del Mondo Sotterraneo"] = {
455171,
455172,
},
["[DNT]Energize Start"] = {
455173,
460179,
1216507,
1216983,
},
["Schianto Vulcanico"] = {
455174,
455178,
455181,
},
["Risucchio Mentale"] = {
455184,
},
["Ondata Vivace"] = {
455185,
},
["Distruzione Vivace"] = {
455187,
},
["Raffica d'Annientamento"] = {
455188,
455196,
455198,
456148,
},
["[DNT] Necropolis Visuals"] = {
455189,
456857,
},
["[DNT] Thick Fog Aura"] = {
455193,
},
["Look At Me! (DNT)"] = {
455194,
},
["Mente Risucchiata"] = {
455197,
455283,
},
["[DNT] Antifogmatic Override Aura"] = {
455200,
},
["Carne del Vuoto Coagulata"] = {
455201,
},
["Schiacciamento in Miniera"] = {
455202,
455203,
},
["Seguire l'Avviso"] = {
455205,
},
["Impeto Disarcionante"] = {
455207,
},
["[DNT] Kill Credit Golf Ball"] = {
455208,
},
["Poison Trap (DNT)"] = {
455210,
},
["Premietto"] = {
455215,
},
["Acque Contaminate"] = {
455219,
455220,
},
["Colpi Prosciuganti"] = {
455223,
},
["[DNT] Tidal Guardian Lightning Cosmetic"] = {
455224,
},
["Cristalli"] = {
455225,
455226,
},
["[DNT] Bunny Ping"] = {
455235,
},
["[DNT] Suspicious Rock Rumble"] = {
455240,
},
["Cappello a Cilindro"] = {
455574,
1305997,
},
["Dragonblight - Lumber - Scenario Aura [DNT]"] = {
455243,
},
["Modificatore Velocità 500%"] = {
455244,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry Dyed Silk Spool - Random Color"] = {
455246,
},
["Trasporto Legna Sospettosamente Leggera"] = {
455247,
},
["Affondo di Legna"] = {
455248,
},
["[DNT] Big Arrows"] = {
455254,
},
["Agglomerazione"] = {
455256,
},
["Stromheim"] = {
455257,
},
["Val'sharah"] = {
455258,
},
["Baia di Tiragarde"] = {
455259,
472122,
},
["Campo di Spore"] = {
455260,
455278,
455298,
455302,
},
["Drustvar"] = {
455261,
1262217,
},
["Valle dei Sacraonda"] = {
455262,
},
["Revendreth"] = {
455264,
},
["Selvarden"] = {
455265,
},
["Zereth Mortis"] = {
455266,
},
["[DNT] Cask-cruncher Landing Knockback"] = {
455270,
},
["Pianure di Ohn'ahra"] = {
455271,
},
["Dono della Pura Fiamma"] = {
455272,
455429,
},
["Pugno Abissale"] = {
455273,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Spool04"] = {
455276,
},
["[DNT] Spook Eagles - Ping Spell"] = {
455280,
},
["[DNT] Cask-cruncher Leap"] = {
455282,
},
["[DNT] High Jump"] = {
455285,
455286,
1217543,
},
["Morso Infestato"] = {
455287,
},
["Dolce Eclissi"] = {
455290,
455297,
455541,
},
["Costrutto Antico"] = {
455291,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry Crate 02"] = {
455292,
},
["Cure Totali Fornite"] = {
455294,
},
["Deposito..."] = {
455295,
455303,
},
["Danni Totali Inflitti"] = {
455296,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn06"] = {
455299,
},
["[DNT]Remove Potion Overrides"] = {
455300,
},
["Cure Personali Fornite a Icarus"] = {
455306,
},
["[DNT] Cogwalker Projection pt 2"] = {
455309,
},
["[DNT] Q01 - Abandon Cover Spell"] = {
455311,
},
["Danni Personali Inflitti a Icarus"] = {
455312,
},
["Veleno Rivitalizzante"] = {
455313,
},
["[DNT] Cogwalker Projection pt 1"] = {
455319,
},
["Danni Periodici Fino alla Cancellazione"] = {
455320,
},
["Colpo di Legna"] = {
455321,
},
["[DNT] Q03a/b - Accept Spell"] = {
455324,
},
["Zuppa di Gamboscuro"] = {
455325,
455331,
455335,
},
["Mina del Caos Individuata"] = {
455327,
455328,
},
["Determinazione delle Scorribande"] = {
455329,
1249691,
},
["Maledizione di Rioargento"] = {
455330,
},
["Schianto!"] = {
455333,
1231032,
},
["In alto!"] = {
455336,
455342,
455343,
},
["Borseggio: Cera Ribollente"] = {
455337,
},
["Interact 2 [DNT]"] = {
455341,
},
["Cure Totali Fornite a Icarus"] = {
455347,
},
["Danni Totali Inflitti a Icarus"] = {
455348,
},
["Interact 1 [DNT]"] = {
455349,
},
["Gelo di Kx"] = {
455351,
},
["Aculei Ossei Seghettati"] = {
455352,
},
["Evocazione: Faucilama Pellacciaio Elusivo"] = {
455353,
},
["[DNT] Holding Bell"] = {
455356,
},
["Ombra di Nx"] = {
455361,
455362,
455364,
},
["Proclamazione della Regina"] = {
455363,
},
["[DNT] Time Extra Action"] = {
455379,
455381,
455382,
},
["Pugno Dentato"] = {
455380,
},
["Giovinezza Tossica"] = {
455384,
},
["Nuvole di Feromoni"] = {
455385,
},
["Offerta Condannata"] = {
455386,
},
["Riverbero Abissale"] = {
455387,
455416,
},
["Simbiosi"] = {
455392,
455534,
455535,
455536,
455537,
463232,
463610,
},
["Infezioni Fetide"] = {
455396,
},
["Falce Putrescente"] = {
455397,
458123,
458128,
459238,
1235165,
1241077,
1241719,
1241732,
},
["[DNT] Generic - RP - General Trigger: 32 - Area Trigger (ELM)"] = {
455405,
},
["11.0 Delves - Evolved Nerubian - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
455407,
},
["Bandiera dei Terrigeni"] = {
455409,
},
["Blocker Aura 2 [DNT]"] = {
455410,
},
["Blocker Aura 1 [DNT]"] = {
455411,
1243377,
},
["Crystal Visual"] = {
455412,
},
["Degradazione Atrofica"] = {
455415,
455598,
},
["[DNT] Tadpole Freed Counter"] = {
455418,
},
["Candela Consumata dello Speleologo"] = {
455419,
},
["Candela dello Speleologo"] = {
455420,
455427,
455440,
455444,
},
["Conforto..."] = {
455421,
},
["Girini Liberati"] = {
455422,
},
["[DNT] Test Mana-Tombs"] = {
455423,
},
["Muscolo Attentamente Eviscerato"] = {
455424,
},
["Evocazione: Girini"] = {
455425,
},
["Esca per Kobyss Illusoria"] = {
455426,
},
["Dispersione Barriera"] = {
455428,
},
["Assalto dell'Arpione"] = {
455430,
},
["Impatto dell'Arpione"] = {
455431,
1253047,
1293624,
1293638,
1293640,
1293643,
1293647,
},
["Fregio Lucente di Arathor"] = {
455432,
455433,
455434,
},
["Confidente di Candela"] = {
455435,
455445,
455448,
455453,
},
["Nucleo di Armatura del Potere Instabile"] = {
455436,
455441,
455454,
455455,
455456,
},
["Bersaglio Ristretto"] = {
455439,
},
["Marchio di Luce del Prosciugamento"] = {
455446,
},
["Fiamma Non-Così-Delicata"] = {
455447,
455479,
},
["Marchio di Shatug"] = {
455449,
},
["Marchio di F'harg"] = {
455450,
},
["Passo di Miccia Spiccio di Micciaspiccia"] = {
455451,
},
["Emblema del Tessiombre Kaheti"] = {
455452,
455467,
},
["Preservazione Letale"] = {
455461,
455466,
455470,
455474,
},
["Rituale Oscuro del Tessiombre Kaheti"] = {
455464,
},
["Evocazione: Mastino Tenebroso"] = {
455465,
},
["Luce Aspirata"] = {
455468,
},
["Candela Feroce Puzzolente"] = {
455472,
},
["[DNT] Pause Anim"] = {
455473,
455492,
},
["<DNT> Cancel Arrow 2"] = {
455477,
},
["<DNT> Cancel All Arrows"] = {
455478,
460837,
1233032,
},
["Cera Maleodorante"] = {
455481,
},
["Vigore Dominante"] = {
455483,
},
["Zanna Staccabile"] = {
455484,
},
["Colpi Letali"] = {
455485,
1265932,
},
["Taglio Tenebroso"] = {
455489,
455491,
},
["Scatto d'Ira Sanguinario"] = {
455490,
},
["Collezione di Libri degli Arathi"] = {
455494,
},
["Sete Profonda"] = {
455495,
},
["Delay Credit Trigger [DNT]"] = {
455497,
455498,
},
["Stratega Esperto"] = {
455499,
},
["Incensiere di Luce Dorata"] = {
455500,
},
["Inseguimento Brutale"] = {
455501,
},
["[DNT] Summon Wasp"] = {
455505,
},
["Dummy Ping Gossip [DNT]"] = {
455510,
},
["Reliquia Necrotica Senza Vita"] = {
455511,
455512,
455514,
455516,
456699,
458279,
459092,
459093,
459094,
459095,
459096,
459097,
459098,
459099,
459100,
459101,
459102,
459103,
459104,
459105,
459106,
},
["Alba Intrecciata"] = {
455521,
455522,
457627,
},
["Vespro Intrecciato"] = {
455523,
457628,
457630,
457655,
},
["Tessitura dell'Alba"] = {
455526,
455527,
},
["Tessitura del Vespro"] = {
455529,
455530,
},
["[DNT] Test Underbog"] = {
455540,
},
["Delizia in fiore"] = {
455544,
},
["Spine Velenose"] = {
455546,
},
["[DNT] Shurrai Weapon"] = {
455547,
},
["[DNT] Shredder Launch"] = {
455550,
},
["[DNT] Ride Shredder"] = {
455556,
},
["[DNT] Ride Shredder - Aura"] = {
455557,
},
["Colonna di Vento"] = {
455558,
},
["Esplosivo ad Alto Potenziale"] = {
455559,
455560,
455562,
455565,
455567,
455568,
469386,
470033,
},
["Rabbia di Terra"] = {
455564,
},
["Oblazione Demoniaca"] = {
455569,
},
["Azzardo del Maestro dei Segugi"] = {
455572,
455611,
455615,
455621,
},
["Prontezza delle Ombre"] = {
455573,
},
["Invocazione di Sangue"] = {
455576,
},
["Ombre di Rinforzo"] = {
455577,
},
["[DNT] Catch a Ride - Ping Prospera"] = {
455582,
},
["Teschio di Alhainr"] = {
455591,
},
["[DNT] Deepsflayer Patrol Ping Spell"] = {
455592,
},
["Reliquia del Tempo Perduto"] = {
455597,
456659,
459067,
459068,
459071,
459072,
459075,
459076,
},
["[DNT] Scenario: Codex of Chromie Queue"] = {
455600,
},
["Reliquia di Sangue di Zekvir"] = {
455601,
456682,
456684,
456685,
456686,
459134,
459135,
459136,
459137,
459138,
459140,
459141,
459142,
459143,
459144,
459146,
459147,
459148,
459149,
459150,
},
["Reliquia della Senzienza"] = {
455602,
456708,
459108,
459109,
459112,
459113,
459116,
459117,
},
["Aiuto dei Niffen"] = {
455606,
455612,
1242351,
1242354,
},
["[DNT] Shurrai Energy"] = {
455608,
},
["Assalto dell'Albero a Camme"] = {
455613,
455644,
},
["Call Niffen (DNT)"] = {
455614,
},
["[DNT] Cosmetic - 11GFX Web Root State - Base"] = {
455616,
},
["Geezle Gigascossa"] = {
455618,
},
["[DNT] Triangulating VFX Small"] = {
455623,
},
["[DNT] Q01ab Accept Event"] = {
455624,
},
["[DNT] Triangulating VFX Large"] = {
455625,
},
["Show Cinderhoney [DNT]"] = {
455627,
},
["[DNT] Q06ab Accept Conversation"] = {
455628,
},
["[DNT] Q07ab Accept Conversation"] = {
455629,
},
["Venti Grezzi"] = {
455631,
},
["Fungo Lucelucente"] = {
455632,
},
["[DNT] Summon Triangulation Matrix"] = {
455633,
},
["[DNT] Triangulation Enemies Ping"] = {
455637,
},
["[DNT] Triangulation Enemies Aura"] = {
455638,
},
["Manto dell'Annegato"] = {
455639,
455642,
},
["Essenza Adombrata"] = {
455640,
455643,
455653,
455654,
455966,
},
["[DNT] Widget Controller"] = {
455645,
},
["Indisturbata e Idratata"] = {
455646,
},
["Assalto della Legione Potenziato"] = {
455647,
},
["Confisca della Scialuppa Rubata"] = {
455648,
455652,
},
["Ondata Sanguinaria"] = {
455655,
},
["Abbraccio Oscuro"] = {
455656,
},
["[DNT] Clean Up Q80566"] = {
455658,
},
["Guida della Scialuppa Rubata"] = {
455659,
},
["Ombre Ghermitrici"] = {
455662,
458840,
459541,
1225385,
},
["Trovatore di Storia"] = {
455665,
},
["[DNT] Cogwalker Close to Rubble Ping"] = {
455668,
},
["[DNT] Force Summoner to Ping Energy Reading Bunny"] = {
455672,
},
["[DNT] Ping Energy Reading Bunny + Cogwalker"] = {
455673,
},
["Eco degli Azj'aqir"] = {
455674,
},
["Scaling Skill Test (DNT)"] = {
455675,
},
["Assalto dal Basso"] = {
455676,
455682,
455686,
},
["Reticolo Ombrale"] = {
455679,
},
["Reperto"] = {
455680,
456522,
456525,
},
["Intuizione"] = {
455681,
455683,
1223797,
1223798,
1223799,
},
["[DNT] Read Scroll Statue"] = {
455684,
},
["[DNT] Name Override: Dormant Golem"] = {
455685,
},
["Grant Kill Credit: History found (any) [DNT]"] = {
455687,
},
["Prof Gear Skill Bonus (DNT)"] = {
455688,
455689,
455690,
455691,
455692,
455693,
455694,
455695,
455696,
455697,
455698,
455699,
455700,
455701,
455702,
455703,
455704,
455705,
455706,
455707,
455708,
455709,
455710,
455711,
455712,
455713,
455714,
455715,
455716,
455717,
455718,
455719,
455720,
455721,
455722,
455723,
455724,
455725,
455726,
455727,
455728,
455729,
455730,
455731,
455732,
455733,
455734,
455735,
455736,
455737,
455738,
455739,
455740,
455741,
455742,
455743,
455744,
455745,
455746,
455747,
455748,
455749,
455750,
455751,
455752,
455753,
455754,
455755,
455756,
455757,
455758,
455759,
455760,
455761,
455762,
455763,
455764,
455765,
455766,
455767,
455768,
455769,
455770,
455771,
455772,
455773,
455774,
455775,
455776,
455777,
455778,
455779,
455780,
455781,
455782,
455783,
455784,
455785,
455786,
455787,
455788,
455789,
455790,
455791,
1234137,
1234138,
1234139,
1234140,
1234141,
1234142,
1234143,
1234144,
1234145,
1234146,
1234147,
1234148,
1234149,
1234150,
1234151,
1234152,
1234153,
1234154,
1234155,
1234156,
1234157,
1234158,
1234159,
1234160,
1234161,
1234162,
1234163,
1234164,
1234165,
1234166,
1234167,
1234168,
1234169,
1234170,
1234171,
1234172,
1234173,
1234174,
1234175,
1234176,
1234177,
1234178,
1234179,
1234180,
1234181,
1234182,
1234183,
1234184,
1234185,
1234186,
1234187,
1234188,
1237933,
1237934,
1237935,
},
["Voidfield (DNT)"] = {
455792,
1218001,
},
["Sussurri dalla Corte della Seta"] = {
455794,
455796,
455798,
455807,
455811,
},
["[DNT] Void Dissolve + Transform Invis Stalker"] = {
455795,
},
["Vigore di Cenarius"] = {
455797,
455801,
},
["Maledizione dei Tentacoli"] = {
455800,
455802,
455806,
},
["Richiamo della Fenditura"] = {
455809,
},
["Frantumazione Cavolo"] = {
455812,
},
["Hold Bag [DNT]"] = {
455813,
1219444,
1253291,
},
["Raccolta Cavolo"] = {
455815,
},
["Manto della Luce"] = {
455818,
},
["Interdizione del Mietitore"] = {
455819,
},
["Tesoro Pregiato"] = {
455820,
455840,
},
["Iniezione Interdittiva"] = {
455821,
},
["Tesoro Raro"] = {
455826,
},
["Tesoro Epico"] = {
455827,
},
["Tessilenza degli Algari"] = {
455829,
455830,
455832,
456706,
},
["Give Severed Threads Rep [DNT]"] = {
455833,
},
["[DNT]Summon Neurbians"] = {
455834,
},
["Give Assembly of the Deeps Rep [DNT]"] = {
455835,
},
["Give Council of Dornogal Rep [DNT]"] = {
455836,
},
["Give Hallowfall Arathi Rep [DNT]"] = {
455837,
},
["[DNT]Unnamed Beetle Summon"] = {
455844,
},
["Estrazione Tartufo con Gusciocorno"] = {
455845,
},
["Livido e Malconcio"] = {
455847,
},
["Marchio della Paranoia"] = {
455849,
},
["Formazione Instabile"] = {
455854,
455856,
},
["Urto Dissolvente"] = {
455860,
},
["Botta di Pesce"] = {
455866,
},
["[DNT] Caustic Drone"] = {
455867,
},
["Spine Bioattive"] = {
455870,
457599,
},
["Forma Minuscola"] = {
455874,
},
["Nova di Riformazione"] = {
455878,
},
["Torrente Risonante"] = {
455879,
455883,
},
["[DNT] Clear Quest - Go Take Candle!"] = {
455880,
},
["Trova la Cassa"] = {
455882,
456056,
456063,
456066,
456071,
456075,
456080,
456085,
456093,
456096,
456099,
456104,
},
["[DNT] Weave-Rat Control - Resume Ping"] = {
455886,
},
["Invocatempeste Voltaico"] = {
455887,
455888,
},
["[DNT] Weave-Rat Control - Area Trigger"] = {
455889,
463996,
},
["[DNT] Weave-Rat Control - Summon"] = {
455890,
456055,
456062,
456065,
456070,
456074,
456079,
456084,
456092,
456095,
456098,
456103,
463993,
464012,
464013,
464014,
464015,
464016,
464018,
464019,
464020,
464021,
464022,
464023,
},
["Assalto d'Azerite"] = {
455893,
},
["Carica Bruciante"] = {
455894,
},
["Controllo Marchio"] = {
455897,
455898,
},
["Pugnalata Sbudellante"] = {
455901,
1283406,
},
["Viscidume Colante"] = {
455904,
},
["Soffio Bollente"] = {
455909,
455913,
},
["Assalto della Tempesta Voltaico"] = {
455910,
},
["[DNT] Weave-Rat Control - Stop Ping"] = {
455911,
},
["Viscidume Coagulato"] = {
455914,
455915,
},
["[DNT] Weave-Rat Control - Summon Object"] = {
455919,
456054,
456060,
456064,
456067,
456073,
456077,
456082,
456090,
456094,
456097,
456102,
},
["Impalamento di Precisione"] = {
455923,
455925,
455926,
455930,
},
["Ritorno alla Tana"] = {
455927,
455929,
459289,
},
["Puntura d'Ombra"] = {
455937,
455938,
},
["Carapace del Comandante"] = {
455939,
456119,
},
["[DNT] Steam Aura"] = {
455942,
},
["Rutto Corrotto"] = {
455943,
},
["Rattoppo"] = {
455944,
469296,
1289298,
},
["Serenità Assoluta"] = {
455945,
456499,
},
["[DNT] Patching SFX Aura"] = {
455947,
},
["[DNT] Patching SFX Periodic"] = {
455948,
},
["Bomba di Luce Rubata"] = {
455957,
455958,
},
["[DNT] Test Blood Furnace"] = {
455963,
},
["[DNT] Boss Cave Area Aura"] = {
455968,
},
["Pietra Infranta"] = {
455971,
},
["[DNT] Danagh Holding Mem Gem"] = {
455973,
},
["[DNT] Console Sparks"] = {
455980,
1221056,
},
["Riparazione Console"] = {
455981,
456001,
456002,
456004,
456005,
456006,
},
["Ritrovamento Cassa"] = {
455982,
463929,
463933,
},
["Pioggia di Schegge"] = {
455984,
455985,
455986,
456091,
},
["[DNT] Ping Chive: Dig Spot A"] = {
455988,
},
["Flagello del Gelo"] = {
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
["Fissato nel Tempo"] = {
455995,
},
["Gelo Frantumato"] = {
455996,
},
["Energia Iniziale di Anub'arash"] = {
455997,
},
["[DNT] Q05a+b Complete Ping"] = {
456000,
},
["[DNT] Smoke and Sparks on Console"] = {
456007,
456029,
456030,
456031,
456032,
456033,
},
["Riparazione Proiettore di Possibilità"] = {
456017,
},
["In alto nel Cielo - Inizi"] = {
456020,
},
["[DNT] summon Chive"] = {
456022,
},
["[DNT] maintain summon Chive"] = {
456023,
},
["Gara di Pesca"] = {
456024,
},
["[DNT] Set Pact Levels, All"] = {
456025,
},
["[DNT] Weave-Rat Control - Aura Cancel"] = {
456026,
},
["Trofeo di Pesca"] = {
456034,
},
["Aliante di Sicurezza Zoom-Zoom"] = {
456035,
},
["Pacco di Potenziamenti Zoom-Zoom"] = {
456036,
456041,
},
["Influenza di Zekvir"] = {
456037,
464346,
},
["Picchiata Zoom-Zoom"] = {
456039,
456040,
},
["In Alto nel Cielo - Comodo in Volo"] = {
456042,
},
["In Alto nel Cielo - Oltre l'Infinito"] = {
456043,
},
["[DNT] Test The Botanica"] = {
456050,
},
["Missioni Mondiali del Gusciocorno di Rak-Ush Sbloccate"] = {
456051,
},
["[DNT] Spawn Reverse Cast"] = {
456059,
},
["[DNT] Summoner Cosmetic Channel"] = {
456061,
},
["Carta di Lunacupa Incrostata"] = {
456068,
},
["Fili Appiccicosi"] = {
456072,
460789,
460798,
460799,
460808,
},
["Patimento Abissale"] = {
456101,
},
["Traslazione Polimorfica: Nerubiano"] = {
456122,
},
["Carapace Uncinato"] = {
456124,
},
["Diretto di Veleno"] = {
456125,
456198,
},
["Cercafilo Algari"] = {
456126,
},
["Pescafilo Algari"] = {
456127,
},
["Lancio Spezie"] = {
456129,
},
["Apparizione Illusioni"] = {
456130,
456131,
456132,
},
["Remove Electrifying [DNT]"] = {
456134,
},
["Cos'è una Tessilenza degli Algari?"] = {
456150,
},
["Cronache di Pesca - Apprendimento - Cos'è una Tessilenza degli Algari?"] = {
456151,
},
["Cercafilo"] = {
456152,
},
["Cronache di Pesca - Apprendimento - Cercafilo"] = {
456153,
},
["Pescafilo"] = {
456154,
},
["Cronache di Pesca - Apprendimento - Pescafilo"] = {
456155,
},
["Esca Esperta"] = {
456156,
1303623,
},
["Esca di Sangue"] = {
456157,
458864,
},
["[DNT] Summon History Holder"] = {
456160,
},
["Teletrasportato a Metà"] = {
456163,
},
["[DNT] History attachment: brick"] = {
456165,
},
["Local - Routine Maintenance - Feign Death (Sitting) [DNT]"] = {
456166,
},
["[DNT] poof"] = {
456167,
},
["[DNT] Arbauch Holo Effect"] = {
456168,
},
["Eruzione Sotterranea"] = {
456171,
456172,
},
["Scansione Anomalia"] = {
456173,
},
["[DNT]Grim Batol Death Plane Teleport"] = {
456175,
456196,
},
["Trasposizione Erratica"] = {
456176,
},
["[DNT] history de-summon ping"] = {
456178,
},
["Gara di Pesca di Mereldar"] = {
456180,
},
["Cronache di Pesca - Apprendimento - Gara di pesca di Mereldar"] = {
456181,
},
["Furia della Crociata"] = {
456183,
},
["Spinta Bottino + Completamento Missione"] = {
456185,
},
["[DNT] Golem Holding Memory Gem"] = {
456191,
},
["Vaelisia Ping (DNT)"] = {
456192,
},
["[DNT] Generic - Knockback (Points: 50, Horizontal Speed: 150) with Knockdown Visual"] = {
456199,
},
["Isola di Dorn"] = {
456200,
456588,
459835,
},
["Profondità Risonanti"] = {
456201,
456589,
459814,
},
["Precipizi Sacri"] = {
456202,
456590,
},
["Azj-Kahet"] = {
456203,
456591,
},
["Chela Doppia"] = {
456211,
},
["Marchio di Gorribal"] = {
456214,
},
["Maledizione del Pesce Ghoul"] = {
456216,
},
["[DNT] Arbauch Cogwalker Interact"] = {
456217,
},
["[DNT]Very Hungry Ploughworm"] = {
456218,
},
["Attivazione Tecno-Ricostituente"] = {
456225,
},
["Difensiva Passiva Generica - Cuoio"] = {
456226,
},
["Difensiva Passiva Generica - Maglia - Cacciatore"] = {
456227,
},
["Ondata dell'Oceano"] = {
456229,
},
["Sputo di Carne del Vuoto"] = {
456233,
},
["Conteggio Arrampicata"] = {
456234,
},
["Delirio Pungente"] = {
456235,
456245,
},
["Camera Criogenica"] = {
456237,
456370,
456371,
},
["Iperpiressia"] = {
456238,
458169,
},
["[DNT] kobold rummaging visual"] = {
456239,
},
["Lungo Inverno"] = {
456240,
},
["Ricombinato"] = {
456247,
1216627,
},
["Despawn Clones, Cancel Conversations, Update Phases"] = {
456248,
},
["Contrattempo del Teletrasporto"] = {
456251,
456260,
},
["Corruzione a Catena"] = {
456253,
},
["Schiacciamento d'Artiglio"] = {
456257,
456258,
},
["Segnalatore della Lucciola"] = {
456259,
462638,
462639,
},
["[DNT] Final Sting"] = {
456264,
},
["Falciata Squarciante"] = {
456265,
},
["Successo nell'Arrampicata"] = {
456266,
},
["Presto, Presto!"] = {
456267,
},
["Controllo Arrampicata"] = {
456268,
},
["Pugno d'Alga"] = {
456269,
},
["Induzione di Schianto"] = {
456270,
},
["Taglio Eroico"] = {
456284,
},
["Duello Completato"] = {
456285,
},
["Odissea Completata"] = {
456287,
},
["Commedia Completata"] = {
456288,
},
["Melodramma Completato"] = {
456289,
},
["Tragedia Completata"] = {
456290,
},
["Raffica del Sovrintendente"] = {
456292,
456298,
},
["Sovraccarico Deposito di Minerali Avvolto da Ragnatele"] = {
456294,
},
["Evocazione: Ragni del Fuso"] = {
456296,
},
["[DNT] Summon Superfan"] = {
456299,
},
["[DNT] Speed - Spawn Spell"] = {
456300,
},
["[DNT] Superfan Waiting"] = {
456304,
},
["[DNT]Despawn Ping"] = {
456305,
},
["Ragno del Fuso"] = {
456307,
},
["Frammentazione Infernale"] = {
456310,
},
["\"Rilevatore di Storia\""] = {
456313,
},
["[DNT] History Finder override aura"] = {
456314,
},
["Bombardamento di Tessitetro"] = {
456317,
456324,
456329,
},
["[DNT] Evil Goat Trigger Aura"] = {
456318,
},
["Nova di Fuocoscuro"] = {
456321,
},
["Infilzatura Avvelenata"] = {
456326,
},
["[DNT] Say Chive found something"] = {
456334,
},
["[DNT] It's a...."] = {
456335,
},
["[DNT] Rock!"] = {
456336,
},
["[DNT] Debuff Kill Credit"] = {
456345,
},
["Evocazione: Orda di Zombi"] = {
456350,
456351,
},
["Delve Seaon Credit (DNT)"] = {
456353,
},
["[DNT] Achievement Credit: Wave 10"] = {
456354,
},
["[DNT] Q06b Kill Credit"] = {
456355,
},
["Potenziamento Servitori"] = {
456362,
},
["Cancel Scene (DNT)"] = {
456365,
467581,
},
["Creazione Grumo di Cera"] = {
456367,
},
["Normalizzazione"] = {
456390,
456392,
},
["[DNT] Cave Aura"] = {
456391,
},
["Pescatore Sospettoso"] = {
456407,
},
["Lancio Pesce Ghoul"] = {
456408,
},
["[DNT] Ping Chive: Dig Spot B"] = {
456415,
},
["[DNT] Ping Chive: Dig Spot C"] = {
456416,
},
["[DNT] Ping Chive: Dig Spot D"] = {
456417,
},
["[DNT] Ping Chive: Dig Spot E"] = {
456418,
},
["[DNT] Ping Chive: Dig Spot F"] = {
456419,
},
["Spazzata Frantumante"] = {
456420,
458277,
458295,
464442,
},
["Dilemma Arcaico"] = {
456421,
456422,
456423,
},
["[DNT] Titan Aura"] = {
456424,
},
["Fiala Vile di Bile dei Kaheti"] = {
456431,
456442,
},
["[DNT] Old shell!"] = {
456432,
},
["[DNT] Clay pot!"] = {
456433,
},
["[DNT] Bit of wood!"] = {
456434,
},
["[DNT] Land mine!"] = {
456435,
},
["[DNT] Ping Fuel Bunny 01 for Credit"] = {
456436,
},
["[DNT] Rope?"] = {
456437,
},
["[DNT] Ping Fuel Bunny 02 for Credit"] = {
456439,
},
["[DNT] Ping Fuel Bunny 03 for Credit"] = {
456440,
},
["Bile della Fiala Vile"] = {
456444,
},
["RedBerry Credit [DNT]"] = {
456446,
},
["[DNT] History attachment: shells"] = {
456448,
},
["Cupola Arcana"] = {
456450,
1293036,
1293038,
1293039,
1304372,
},
["[DNT] History attachment: clay pot"] = {
456454,
},
["[DNT] History attachment: wood"] = {
456455,
},
["[DNT] History attachment: land mine"] = {
456456,
},
["[DNT] History attachment: rope"] = {
456457,
},
["Avviso Abbandono Area"] = {
456460,
},
["[DNT]Abductor Web Beam"] = {
456462,
},
["Tocco Agrumato"] = {
456464,
},
["Nicky Wave Start Ping [DNT]"] = {
456465,
},
["Sfinimento del Carrello"] = {
456466,
},
["Channel (DNT)"] = {
456467,
456500,
456527,
456528,
462900,
},
["Sfregiacciaio - Aura di Apparizione"] = {
456469,
},
["[DNT] Clive tosses landmine"] = {
456475,
},
["Essenza di Fuocogelo"] = {
456476,
456534,
},
["[DNT] Cosmetic - Fire Wings"] = {
456490,
},
["Elemental (DNT)"] = {
456495,
},
["Idolo della Forza Bruta"] = {
456497,
456498,
456517,
456520,
457967,
458460,
458461,
458462,
458463,
458464,
458465,
458466,
458467,
458468,
458469,
458470,
458471,
458472,
458473,
458474,
459528,
},
["Uovo Acido"] = {
456501,
},
["Uovo Corrotto"] = {
456502,
},
["Uovo Garrulo"] = {
456503,
},
["Uovo Vile"] = {
456504,
},
["[DNT] delayed kill credit: history found"] = {
456507,
},
["[DNT] Cosmetic - Body All Blue"] = {
456508,
},
["[DNT] Ping Chive: Dig Spot MONSTER"] = {
456510,
},
["U: Evocazione: Copia del Gemello Malvagio"] = {
456512,
},
["Prigione Fragile"] = {
456518,
},
["Miccia della Luce"] = {
456523,
},
["Reperti di Combattimento"] = {
456542,
},
["Reperti di Utilità"] = {
456543,
},
["Delizia del Pileo"] = {
456572,
},
["Tartina Tascabile Saporita"] = {
456573,
},
["Esca Perspicace"] = {
456586,
1303624,
},
["Esca Reale"] = {
456587,
},
["Tesoro dell'Ombropesce"] = {
456592,
},
["Rallentamento!"] = {
456593,
},
["Sussurri delle Profondità"] = {
456595,
458863,
},
["Benedizione di Branchiadoro"] = {
456596,
},
["Raccolta Gemma Smussata"] = {
456597,
},
["[DNT] Enemy Wave Alive Aura"] = {
456599,
},
["[DNT] Enemy Wave Alive Area Trigger"] = {
456600,
},
["[DNT] Question"] = {
456602,
},
["Grant Kill Credit: Gem treated [DNT]"] = {
456603,
},
["[DNT] Gem treatment override aura"] = {
456604,
},
["Trattamento a Caldo"] = {
456605,
},
["Circuito Collegato"] = {
456606,
456607,
},
["[DNT] gem summon"] = {
456608,
},
["Gemma del Trattamento a caldo"] = {
456610,
},
["Coda per la Regina Ansurek"] = {
456613,
},
["[DNT] Gem Jump"] = {
456616,
},
["Winner Announcement [DNT]"] = {
456618,
},
["[DNT] Fouled Coolant Spawn"] = {
456621,
},
["[DNT] Memory Leak Spawn"] = {
456622,
},
["Posizionamento Matrice"] = {
456624,
456631,
456633,
},
["Guida dello Stroncatore"] = {
456625,
460112,
},
["Pletora di Proiettili"] = {
456627,
456630,
456634,
456689,
},
["[DNT] Ping Gem: Aura expired"] = {
456628,
},
["Ragnatela Regale"] = {
456636,
456638,
456646,
456647,
},
["[DNT] Cosmetic - Submerge Emerge (Cave Borer)"] = {
456644,
},
["[DNT] Lava Summon"] = {
456645,
},
["Miniatura"] = {
456651,
459049,
459053,
459058,
472184,
},
["Sfogatempeste Voltaico"] = {
456652,
},
["Borsa di Oggetti Utili"] = {
456660,
},
["[DNT] Root Mount"] = {
456661,
},
["Distorto dal Tempo"] = {
456666,
459064,
459069,
459073,
},
["Canalizzazione di Bolle"] = {
456667,
},
["[DNT] Rallying Cry"] = {
456669,
},
["[DNT] Serrated Axe"] = {
456670,
},
["[DNT] Test Magisters' Terrace"] = {
456674,
},
["[DNT] Flag Intro Quests"] = {
456687,
},
["Benedizione Macchiata di Sangue"] = {
456688,
459133,
459139,
459145,
},
["[DNT] Gem pickup summon"] = {
456693,
},
["Urto d'Ossidiana"] = {
456696,
456697,
456701,
},
["Comandante Empio"] = {
456698,
},
["Ira Crescente"] = {
456700,
},
["[DNT] Codex Appearance"] = {
456705,
},
["Contusione di Furia"] = {
456714,
},
["Passo di Fase"] = {
456717,
1292239,
1296892,
1296893,
1296902,
1296905,
},
["Ferita d'Ombra"] = {
456719,
},
["Trappola di Freddo"] = {
456722,
},
["[DNT] Fire the Missiles"] = {
456724,
463317,
},
["Potere dell'Amicizia!"] = {
456726,
456923,
456924,
456925,
456926,
456928,
},
["Inciampato!"] = {
456727,
},
["Segugi di Guerra!"] = {
456731,
456732,
},
["[DNT] \"Here's the Plan\" - Faerin's Shield Worn by Invisible Stalker"] = {
456733,
},
["Rigenerazione Idroguscio"] = {
456735,
},
["[DNT] Taxi Nodes Unlock"] = {
456738,
},
["Visione Eterea"] = {
456739,
},
["[DNT] Achievement Credit: Wave 20"] = {
456741,
},
["[DNT] Achievement Credit: Wave 30"] = {
456742,
},
["[DNT] Achievement Credit: Wave 40"] = {
456743,
},
["[DNT] Achievement Credit: Wave 50"] = {
456744,
},
["Looted [DNT]"] = {
456749,
},
["Ritorno alla Fiamma"] = {
456750,
},
["Tentacolo Corrompente"] = {
456752,
},
["Super Colonna di Fuoco!"] = {
456753,
},
["Ruggito di Battaglia!"] = {
456755,
},
["Stretta delle Viscere"] = {
456757,
},
["Ira Acuita"] = {
456759,
},
["[DNT] Zone Selected"] = {
456761,
},
["Rabbia Totemica!"] = {
456763,
},
["Vento del Crepuscolo"] = {
456765,
456769,
456773,
},
["[DNT] Zone 1 Selected"] = {
456768,
},
["Trasporto Scudo di Faerin"] = {
456771,
},
["[DNT] Zone 2 Selected"] = {
456774,
},
["[DNT] Zone 3 Selected"] = {
456775,
},
["[DNT] Zone 5 Selected"] = {
456776,
},
["Versione della Storia Locale di Lotta per la Luce"] = {
456785,
},
["[DNT] Flag Intro + TP to Dornogal"] = {
456787,
},
["Vessillo della Leggenda Forgiata"] = {
456798,
},
["Barbeque di Suzie"] = {
456800,
},
["[DNT] Cosmetic Channel - Chromie Channels at Codex"] = {
456802,
},
["Schianto Funesto"] = {
456803,
},
["Raccolta Luccicante"] = {
456805,
},
["Zaino per Salto a Razzo"] = {
456807,
456809,
},
["Potenza Totemica!"] = {
456808,
456821,
},
["Energia Iniziale di E.D.N.A."] = {
456814,
},
["Pugni del Tremore"] = {
456817,
456818,
},
["[DNT] Conversation: Codex Unstable"] = {
456819,
},
["Waxbeard RP Intro [DNT]"] = {
456822,
},
["Ali di Orweyna"] = {
456824,
456922,
460596,
460598,
461167,
},
["[DNT] Conversation: Codex Break Knockback"] = {
456825,
},
["Paint the Town [DNT]"] = {
456826,
},
["[DNT] Conversation: Cancel Chromie Cast at Codex"] = {
456827,
},
["[DNT] Conversation: Cancel Codex Unstable Cosmetic"] = {
456828,
},
["[DNT] TP to Dornogal Delver's Headquarters"] = {
456832,
},
["Cura della Bolla!"] = {
456833,
},
["Dipingiamo la Città"] = {
456834,
},
["Manto dall'Aldilà"] = {
456843,
},
["[DNT] Glimmer Moth Despawn"] = {
456846,
},
["Calcio di Terra"] = {
456847,
},
["Massacro Macro-Missilistico"] = {
456856,
456903,
456934,
456935,
456944,
457106,
457138,
457141,
},
["Enslave Gronn Cosmetic"] = {
456859,
},
["[DNT] Hannan's Scythe"] = {
456860,
},
["Dardo di Cerume"] = {
456862,
},
["Bombe del Gelo"] = {
456863,
456870,
456871,
},
["Dolore di Azeroth"] = {
456872,
456887,
456890,
460807,
},
["Hidden Fear Aura [DNT]"] = {
456876,
},
["2 Martello d'Opportunità"] = {
456878,
},
["Rbbmrgl!"] = {
456883,
},
["Alaseta Reale"] = {
456885,
},
["[DNT]Ping Swarms"] = {
456886,
},
["Trasferimento Dimensionale"] = {
456894,
},
["Raffica Atrofica"] = {
456895,
},
["Forgiatura Mazza"] = {
456900,
456901,
},
["Forgiatura Spade"] = {
456902,
456904,
},
["Spazzata Celebrale"] = {
456905,
1218051,
},
["Necklace Visual [DNT]"] = {
456906,
},
["[DNT] Q07b Kill Credits"] = {
456908,
},
["Galleria dei Coboldi Distrutta"] = {
456909,
457047,
},
["Kalec Anim [DNT]"] = {
456911,
},
["Imbrattato"] = {
456912,
1282272,
},
["[DNT] Clean Up Q82143"] = {
456914,
},
["[DNT] Q80566 On Accept"] = {
456915,
},
["[DNT] Sparkles and Glow (SRO)"] = {
456916,
1226087,
},
["Missione d'Esplorazione"] = {
456918,
},
["[DNT] Scout Mission Time"] = {
456919,
},
["[DNT] Zone 2 Bread Crumb Completed Organically"] = {
456929,
},
["[DNT] Zone 3 Bread Crumb Completed Organically"] = {
456930,
},
["[DNT] Scouting Map Zone 2 Abandon"] = {
456931,
},
["[DNT] Scouting Map Zone 3 Abandon"] = {
456932,
},
["Atrofia Rovente"] = {
456939,
},
["Crudeltà Demoniaca"] = {
456943,
1245633,
1245664,
},
["Maestria del Fuoco Demoniaco"] = {
456946,
},
["[DNT] Scouting Map Zone 1 Abandon"] = {
456953,
},
["Dono del Re del Sole"] = {
456954,
},
["[DNT] Zone 1 Bread Crumb Completed Organically"] = {
456955,
},
["Teleport to Pocket Dimension (DNT)"] = {
456964,
},
["Screen Effect (DNT)"] = {
456974,
},
["[DNT] Nerubian Sage - Cosmetic - Read"] = {
457000,
},
["[DNT] Moth Killcredit"] = {
457011,
},
["[DNT] Complete Easy Tracking Quest"] = {
457014,
},
["[DNT] Complete Medium Tracking Quest"] = {
457015,
},
["[DNT] Complete Hard Tracking Quest"] = {
457016,
},
["Scelta dell'Evento sull'Isola"] = {
457024,
459846,
},
["Truffa"] = {
457034,
},
["Cancel Ribbon votes aura [DNT]"] = {
457045,
},
["[DNT] Scenario - Send Event - Progress Increment 5"] = {
457050,
},
["[DNT] Scenario - Send Event - Progress Increment 10"] = {
457051,
},
["Marchio dell'Inseguitore della Morte"] = {
457052,
457129,
457157,
1273061,
},
["Battuta di Caccia"] = {
457054,
457193,
},
["Unico Obiettivo"] = {
457055,
457236,
},
["Flame Rift [NYI]"] = {
457059,
},
["Lessons of Space-Time [NYI]"] = {
457060,
},
["Waxbeard Carts/Adds VO [DNT]"] = {
457061,
},
["Manto della Notte"] = {
457063,
},
["Fenditure Instabili"] = {
457064,
},
["Hai Vinto?"] = {
457065,
},
["Towel in Hand [DNT]"] = {
457069,
},
["Arma in Spalla"] = {
457084,
1304363,
},
["<DNT> Arrow to Destination"] = {
457086,
457092,
457098,
460811,
460836,
463664,
464081,
464101,
470378,
470386,
470716,
470886,
470917,
470982,
471134,
471252,
471324,
471371,
471493,
471601,
472031,
473590,
473600,
473603,
473604,
473605,
473606,
473607,
473608,
473609,
473610,
473611,
474263,
474426,
474454,
474509,
1222339,
1222856,
},
["[DNT] Nerubian Sage - Cosmetic - Scrolls"] = {
457087,
},
["Waxbeard Shut Up Aura [DNT]"] = {
457089,
},
["Magma Nascente"] = {
457090,
457260,
},
["<DNT> Cancel Arrow to Destination"] = {
457095,
457099,
457100,
463665,
464084,
464102,
470380,
470389,
470717,
470891,
470919,
470983,
471135,
471253,
471325,
471372,
471494,
471602,
472032,
473591,
473601,
473612,
473613,
473614,
473615,
473616,
473617,
473618,
473619,
473620,
1222342,
1225206,
1233033,
1233034,
1233035,
1233036,
1233043,
1233045,
1233046,
1233047,
1233048,
1233052,
1233053,
1233054,
1233056,
1233057,
1233058,
1233059,
1233060,
1233061,
1233062,
1233064,
1233065,
},
["[DNT] Push Guard Signpost Bark"] = {
457109,
},
["Death Anim Waxbeard [DNT]"] = {
457113,
},
["Fiamme Indiscriminate"] = {
457114,
},
["<DNT> Aura"] = {
457121,
},
["[DNT] Shurrai Jump"] = {
457139,
},
["Cannone degli Acquanera"] = {
457140,
1213602,
},
["[DNT] Nerubian Sage - Cosmetic - Spools"] = {
457142,
},
["Furia dell'Aspetto"] = {
457145,
},
["[DNT] Wagon Beckon Ping"] = {
457147,
},
["Esplosione degli Acquanera"] = {
457148,
},
["Bandiera della Vittoria Forgiata"] = {
457156,
},
["[DNT] Book Beetle - Cosmetic - Books"] = {
457182,
},
["[DNT] Summon Skitterlings Master"] = {
457184,
},
["[DNT] Summon Nerubians Master"] = {
457185,
},
["[DNT]Thread Beetle - Cosmetic - Spools"] = {
457188,
},
["Vigore Gelido"] = {
457189,
},
["[DNT] Collect Fragment"] = {
457190,
457197,
464145,
464148,
464169,
464170,
464171,
464172,
464173,
464174,
464175,
},
["[DNT] Clean Up Q80565"] = {
457194,
},
["[DNT] Q80565 On Accept"] = {
457195,
},
["[DNT] Scroll Beetle - Cosmetic - Spools"] = {
457196,
},
["Flusso della Battaglia"] = {
457257,
457271,
},
["[DNT] Unseeming Enemy Active Aura"] = {
457261,
},
["[DNT] Cancel Unseeming Enemy Aura"] = {
457262,
},
["Rabbia di Azeroth"] = {
457265,
457275,
457277,
457279,
},
["[DNT] Fragment Visual"] = {
457270,
1213184,
},
["Anub'zekt Insect RP 2 [DNT]"] = {
457274,
},
["[DNT] Fragment Event Dome Visuals"] = {
457278,
},
["Dente di Squalo Seghettato"] = {
457304,
},
["[DNT] send boss spawn event on fail"] = {
457318,
},
["[DNT] Shurrai Land"] = {
457320,
},
["Vortice di Rabbia"] = {
457328,
457337,
},
["[DNT] Shurrai Spawn Cleanup"] = {
457330,
},
["[DNT] Test The Nexus"] = {
457340,
},
["Figli della Fiamma"] = {
457341,
457348,
},
["Ascolto Attento"] = {
457345,
460991,
473360,
},
["[DNT] Summon Hot Rod 1"] = {
457346,
},
["Marchiato per la Mietitura"] = {
457354,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn05"] = {
457356,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn04"] = {
457360,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn03"] = {
457392,
},
["Set: Drappeggi di Rame dell'Avventuriero Terrigeno"] = {
457395,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn02"] = {
457396,
},
["Rigurgito di Miele"] = {
457398,
457462,
},
["Bocconcini Agrumati Abbondanti"] = {
457401,
},
["Filetto Glassato allo Zenzero Abbondante"] = {
457402,
},
["Lupo di Mare Abbondante"] = {
457403,
},
["Polpetta di Pinnafonda Abbondante"] = {
457404,
},
["Zuppa Dolce e Piccante Abbondante"] = {
457405,
},
["Pesce e Patatine Abbondanti"] = {
457406,
},
["Frutti di Mare in Crosta di Sale Abbondanti"] = {
457407,
},
["Filetti Marinati Abbondanti"] = {
457408,
},
["Arrosto al Miele Sfrigolante Abbondante"] = {
457409,
},
["Peperoncini di Caverna Ripieni Abbondanti"] = {
457410,
},
["Delizia del Pescatore Abbondante"] = {
457411,
},
["Costine Appiccichine Abbondanti"] = {
457412,
},
["Carne e Patate Abbondanti"] = {
457413,
},
["Polpette Agrodolci Abbondanti"] = {
457414,
},
["Carne Secca Tenera del Crepuscolo Abbondante"] = {
457415,
},
["Pesce Fritto e Patatine Abbondanti"] = {
457416,
},
["Risotto al Micofiore Abbondante"] = {
457417,
},
["Pranzo Tier 1 Abbondante"] = {
457418,
},
["Pranzo Tier 2 Abbondante"] = {
457419,
},
["Corruzione di Zekvir"] = {
457421,
},
["Grant Kill Credit: Earthen Tool [DNT]"] = {
457422,
},
["Evocazione: Tempesta di Sabbia"] = {
457423,
},
["Sussurri Instabili"] = {
457426,
},
["Evocazione: Spoglie"] = {
457429,
463997,
},
["[DNT]Can Ride Hotrod"] = {
457433,
},
["Set: Vesti Radiose del Signore del Saccheggio"] = {
457435,
},
["Evocazioni Fatue"] = {
457438,
},
["[DNT] Hotrod Disable"] = {
457439,
},
["Tempeste di Maree"] = {
457442,
},
["Espulsione Viscosa"] = {
457451,
457460,
},
["Armi della Conquista: Controllore"] = {
457453,
},
["Weapons of Conquest: On Aura Removed Start Quest"] = {
457454,
},
["Presa di Zekvir"] = {
457457,
},
["[DNT] Ride Recitation Seat Vehicle"] = {
457463,
},
["[DNT] Nerubian Sage - Cosmetic - Read - T3"] = {
457466,
},
["Fontana Ombrale"] = {
457470,
457498,
457501,
},
["Ritorno dalla Regina Ansurek"] = {
457471,
1214080,
},
["Summon Ping [DNT]"] = {
457474,
457477,
},
["Guardia dell'Invocatore delle Maree"] = {
457481,
457493,
457496,
},
["Pranzo Tier 4.2 Abbondante"] = {
457482,
},
["[DNT] Maintain Stool Summon"] = {
457483,
},
["Mastrobranco dei Colli Bradi"] = {
457485,
},
["[DNT] Recitation Stool Summon"] = {
457486,
},
["Stufato di Tutto Abbondante"] = {
457487,
},
["Ali del Dolore Infranto"] = {
457489,
},
["[DNT] Create Conversation + Give Item"] = {
457492,
},
["Sbrogliamento Filo"] = {
457497,
457500,
457634,
457635,
},
["Battipalo"] = {
457506,
},
["[DNT] Cosmetic Elemental Shrink"] = {
457508,
457556,
},
["Barattolo di Cetriolini"] = {
457509,
},
["Tiro Fendivuoto"] = {
457510,
457511,
1220779,
1220780,
},
["Stratagemma Sanguigno"] = {
457512,
},
["Infestazione di Zekvir"] = {
457516,
457519,
},
["[DNT] Nizrek Trail"] = {
457523,
},
["Hold Teacup [DNT]"] = {
457527,
},
["Bastoncini di Pesce Ardenti Abbondanti"] = {
457528,
},
["Aiuto di Alleria"] = {
457543,
457545,
},
["[DNT] Artifact Dig Treasure"] = {
457554,
457760,
457762,
457764,
457766,
457770,
457774,
457776,
457778,
457780,
457783,
457785,
},
["Evocazione: Globo d'Acqua"] = {
457557,
},
["Connessione della Tela Oscura"] = {
457564,
},
["Sputo di Globi d'Acqua"] = {
457565,
},
["Confinamento Congelante"] = {
457567,
},
["Teleport Back (DNT)"] = {
457568,
},
["Rivelazione Arcaica"] = {
457577,
457579,
457580,
},
["[DNT] Cosmetic - Nerubian Skitterling Eating Leech"] = {
457581,
},
["Dizionario dei Misteri"] = {
457587,
457596,
},
["Inizializzazione Protocollo di Difesa"] = {
457588,
},
["Avvolto nella Luce"] = {
457589,
457590,
457662,
462637,
462643,
463438,
463439,
463440,
463442,
},
["Viscere Zuppe di Bile"] = {
457597,
457598,
457900,
},
["Runa Vantus - Ul'grax il Divoratore"] = {
457610,
457611,
},
["Evocazione: Regina - Solo Audio"] = {
457631,
},
["[DNT] Check Remove Extra Tunic"] = {
457632,
},
["Spinta Aerea del Corvo delle Nubi"] = {
457636,
457637,
},
["[DNT] In Recitation Seat"] = {
457638,
},
["[DNT] Cancel: In Recitation Seat"] = {
457639,
},
["[DNT] Ping Creator for In Seat Aura"] = {
457640,
},
["[DNT] Recitation Seat Sparkle"] = {
457644,
},
["Crocolisco Dorato del Signore del Saccheggio"] = {
457650,
},
["Visuale di Lotta per la Luce"] = {
457653,
},
["Crocolisco Radioso di Gambafusto"] = {
457654,
},
["Crocolisco di Mezzanotte del Signore del Saccheggio"] = {
457656,
},
["Brace Rovente"] = {
457657,
457658,
1254645,
1254649,
},
["Crocolisco Logoro del Signore del Saccheggio"] = {
457659,
},
["[DNT] Excavating - Ping"] = {
457670,
470720,
},
["[DNT]Valion Charge To Ground"] = {
457671,
},
["[DNT] Steam and Fire Elemental Battle - Ping Spell"] = {
457672,
},
["[DNT] Excavating Treasure"] = {
457682,
457759,
457761,
457763,
457765,
457769,
457773,
457775,
457777,
457779,
457782,
457784,
},
["Fregio dello Zelota Sureki"] = {
457683,
},
["Giuramento dello Zelota Sureki"] = {
457684,
457686,
},
["Coraggio degli Acqualorda"] = {
457685,
457687,
},
["Claudius"] = {
457689,
},
["Effetto Corvo delle Nubi Rinato"] = {
457691,
},
["(DNT) Kill Credit: Portal Stabilized"] = {
457701,
},
["(DNT) Kill Credit: Portal 02 Stabilized"] = {
457702,
},
["(DNT) Kill Credit: Portal 03 Stabilized"] = {
457703,
},
["Other You [DNT]"] = {
457714,
1253073,
},
["Impeto di Maelstrom"] = {
457727,
},
["Braci Scintillanti"] = {
457728,
457729,
},
["Sgambetto Riuscito"] = {
457731,
},
["[DNT] Debug Profession Stats"] = {
457732,
},
["Fiala della Traslazione Casalinga"] = {
457733,
},
["Riverbero di Calore"] = {
457735,
458964,
},
["Shadow Teleport Visual Only [DNT]"] = {
457736,
},
["Sacca dello Sciame Divincolante"] = {
457737,
457740,
},
["Vildanni"] = {
457741,
},
["[DNT] Excavating"] = {
457743,
},
["Bomba di Fusione Elementale"] = {
457757,
},
["ESPLOSIONE"] = {
457768,
458421,
},
["Showoff (Arcane)>Applaud [DNT]"] = {
457772,
},
["Lettura ad Alta Voce"] = {
457786,
},
["Scialuppa Rubata"] = {
457790,
457798,
},
["Kill Credit: Bombing Run"] = {
457791,
},
["Evocazione: Sciamabot Frenetico"] = {
457793,
},
["Evocazione: Sciamabot Tattico"] = {
457794,
},
["Evocazione: Sciamabot di Utilità"] = {
457795,
},
["Rifornito"] = {
457797,
},
["Rifornimenti di Battaglia da Campo"] = {
457800,
458829,
},
["Bruciatura Rituale"] = {
457804,
457813,
1297624,
},
["[DNT] Unseeming Shift - Check"] = {
457807,
},
["Guglia Cattura-Vento"] = {
457808,
},
["[DNT] Nerubian - Carry Full Extractor Bulb"] = {
457809,
},
["Skitterling - Carry Full Extractor Bulb [DNT]"] = {
457810,
},
["[DNT] Cosmetic - Nerubian Beetle - Carry 11NB_Nerubian_Special_ExtractorMachine01_Bulb01"] = {
457811,
},
["Anello con Sigillo del Patto Avvelenato"] = {
457815,
457918,
},
["Cosmetic - Reading"] = {
457822,
},
["Trasporto Segnalatore della Mano di Gob"] = {
457837,
},
["Dispiegamento Mano di Gob"] = {
457838,
},
["Mano di Gob"] = {
457839,
457840,
457841,
},
["Beacon Laser - Cosmetic"] = {
457842,
},
["Esortazione dei Lavoratori"] = {
457853,
},
["Impalamento Guardingo"] = {
457858,
457867,
457868,
457869,
},
["Alt!"] = {
457875,
},
["Carapace Acido"] = {
457877,
},
["[DNT] Q07 Accept Event"] = {
457879,
},
["Memoriale dei Kaheti"] = {
457888,
457889,
457890,
457891,
457892,
457893,
457894,
457895,
457896,
457897,
457898,
457899,
},
["[DNT] 11.0 Z3 Hallowfall - Wasp/Bear Fighting Trigger Spell"] = {
457903,
457905,
},
["[DNT] Have Played Light's Gambit"] = {
457904,
},
["Vento alle Spalle"] = {
457913,
},
["Guglia Cattura-Vento da Campo"] = {
457916,
},
["[DNT]Empowered Blood Parasites"] = {
457923,
},
["Recupero Fresco"] = {
457924,
},
["Potenziale Velenoso"] = {
457925,
},
["Stazione di Recupero da Campo"] = {
457926,
},
["Barile di Recupero"] = {
457929,
},
["[DNT] Give Access Aura to Threat List"] = {
457930,
},
["[DNT] Access Aura"] = {
457931,
},
["Eco Soffocante"] = {
457938,
},
["[DNT] Force Summon Reward to Threat List"] = {
457940,
},
["Terrori della Tela"] = {
457943,
},
["[DNT] Delay Reward Summon"] = {
457944,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_BookStack01"] = {
457946,
},
["Tornado Squarta-arti"] = {
457947,
457948,
},
["Sguardo Vigile di Zekvir"] = {
457951,
457955,
457962,
},
["Jaina Portal [DNT]"] = {
457953,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_ScrollStack01"] = {
457957,
},
["[DNT] Parachute Failsafe"] = {
459169,
},
["[DNT] World State Script - Skardyn Swarm - Breaker Complete Tally"] = {
457963,
},
["[DNT]Egg Glow"] = {
457964,
},
["Evocazione: Razzomobile"] = {
457968,
},
["[DNT] Summon Grimla"] = {
457970,
},
["Furia di Zekvir"] = {
457971,
457973,
},
["[DNT] Decrease Unseeming Enemy Aura"] = {
457976,
},
["Evocazione: Cannone Pesante"] = {
457980,
458851,
},
["Rocchetto di Filo Eterno Minore"] = {
457983,
},
["Rocchetto di Filo Eterno Inferiore"] = {
457984,
},
["Rocchetto di Filo Eterno Superiore"] = {
457986,
},
["Allucinazione di Massa"] = {
457987,
},
["Frammento Colante"] = {
457988,
458013,
},
["Sollevazione Ingorda"] = {
457990,
457993,
458001,
458002,
458066,
1236576,
1236579,
1236580,
1236581,
1236582,
},
["[DNT] On Aura Removed Start Quest"] = {
457999,
},
["Sfregio Mentale"] = {
458003,
458004,
},
["[DNT] Cosmetic Spawn"] = {
458009,
458026,
},
["Raggio Spezzatore"] = {
458012,
},
["[DNT] Seeping Fragment"] = {
458014,
458159,
},
["Call adventurers [DNT]"] = {
458020,
},
["Call Liadrin [DNT]"] = {
458022,
},
["Guard Technique [DNT]"] = {
458023,
},
["Blade Technique [DNT]"] = {
458025,
},
["Call Dezco [DNT]"] = {
458030,
},
["Call Kyron [DNT]"] = {
458032,
},
["Circle Visual"] = {
458033,
458042,
},
["Tormento Migliorato"] = {
458034,
},
["Presagio Maligno"] = {
458041,
458043,
},
["[DNT] Spook Beetles - Ping Spell"] = {
458047,
},
["Elisir di Granstrippo Semi-Deluxe"] = {
458049,
458052,
458484,
458485,
458486,
464297,
464299,
464300,
},
["Teleport to Azj-Kahet (DNT)"] = {
458051,
},
["Tornado d'Acqua"] = {
458057,
458058,
458059,
458060,
458061,
},
["[DNT] 11.0 Z1 - Opalcreg - Opalcreg Worker Saved (DRM)"] = {
458062,
},
["[DNT] 11.0 Z1 - Opalcreg - Q05 - Opalcreg Worker (DRM)"] = {
458065,
},
["Tempesta di Furiamarina"] = {
458069,
460072,
470516,
},
["Spaccacrosta"] = {
458077,
458084,
458085,
458108,
},
["Carica dei Cavalcatempesta"] = {
458079,
458082,
458083,
458088,
458089,
458130,
458254,
},
["Contusione Vincolante"] = {
458080,
458086,
},
["[DNT] Bile-Soaked Viscera"] = {
458081,
},
["Lavoro di Lama del Predatore"] = {
458097,
},
["[DNT]Critter Despawn Aura"] = {
458100,
},
["Vite Rimaste"] = {
458103,
},
["[DNT] NPC Ride Hotrod"] = {
458105,
},
["Taglio Glaciale"] = {
458106,
},
["Remote Warband Bank Summon CD Reduction 1 (DNT)"] = {
458109,
},
["Remote Warband Bank Summon CD Reduction 2 (DNT)"] = {
458110,
},
["[DNT] Wait a Minute Ping"] = {
458111,
},
["Ruggito Infestante"] = {
458113,
1281545,
1290801,
},
["[DNT] Wait a Minute Distract"] = {
458114,
},
["Zampata Ghermitrice"] = {
458115,
1281547,
},
["Calcio Oggetto"] = {
458118,
458121,
},
["Passi del Cacciatore"] = {
458122,
458124,
458126,
},
["[DNT] Summon Convoy Treasure"] = {
458127,
},
["Feromoni della Piazza della Seta"] = {
458132,
},
["[DNT] Test Sky"] = {
458134,
1284542,
},
["Ping Catnapper [DNT]"] = {
458135,
},
["[DNT] Pheromone SFX Aura"] = {
458137,
},
["Ferofuga"] = {
458140,
458142,
458144,
},
["[DNT] Ping Waiting Miner Queue"] = {
458143,
},
["Influenza del Visir"] = {
458146,
},
["Geyser a Cascata"] = {
458149,
458157,
458165,
458181,
458185,
},
["Intruglio di Metamorfosi"] = {
458155,
458162,
},
["Facciata della Tessitrice"] = {
458164,
},
["Gran Bastione"] = {
458167,
},
["Cittadino Promettente"] = {
458170,
},
["Sfregatele del Dahn dei Veleni"] = {
458171,
},
["Call CFP [DNT]"] = {
458172,
},
["Consapevolezza del Generale"] = {
458174,
},
["Perizia del Generale"] = {
458175,
},
["[DNT] Convoy Treasure - Dummy to PC"] = {
458177,
},
["Feromoni della Regina"] = {
458178,
459199,
},
["Mappa delle Voci: Spionaggio"] = {
458179,
},
["Guinzaglio di Ragnatela per Mascotte"] = {
458182,
},
["Mappa del Tesoro: Cassa delle Tessispie"] = {
458186,
},
["Mappa delle Voci: Taglie"] = {
458187,
},
["Mappa del Tesoro: Memoriale Dimenticato"] = {
458188,
},
["Mappa delle Voci: Disgregazione"] = {
458189,
},
["Mappa del Tesoro: Scavi dei Kaheti"] = {
458190,
},
["Guardaguscio"] = {
458192,
458215,
458216,
},
["Oltraggio Mareale"] = {
458193,
458206,
},
["Guscio del Vuoto di Tala"] = {
458198,
458199,
},
["[DNT] Ouchpatcher Hock Hat Visual"] = {
458203,
},
["[DNT] Drendar Cosmetic Aura"] = {
458208,
},
["Laser Sovraccarichi"] = {
458209,
458217,
458220,
458695,
},
["Bed [DNT]"] = {
458210,
},
["Protector's Bolt [DNT]"] = {
458227,
},
["Nido di Alaseta Reale"] = {
458229,
458230,
},
["Brio di Zekvir"] = {
458238,
458243,
},
["Call Fareeya [DNT]"] = {
458251,
},
["Frost Channeling (DNT)"] = {
458255,
},
["Spruzzo Schiumante"] = {
458256,
458260,
},
["Strappato dalla Realtà"] = {
458265,
458362,
460675,
},
["Dardo Crescente"] = {
458266,
458267,
},
["Simulacro Cosmico"] = {
458272,
458340,
460452,
460453,
},
["Scintille Non Calibrate"] = {
458288,
},
["Esplosione della Fenditura Oscura"] = {
458293,
458304,
},
["<DNT> Stage 1"] = {
458294,
458330,
458334,
},
["Call Stelin [DNT]"] = {
458296,
},
["<DNT> Stage 2"] = {
458297,
458331,
458336,
},
["<DNT> Stage 3"] = {
458298,
458332,
458337,
},
["<DNT> Stage 4"] = {
458299,
458333,
458338,
},
["Ping Ball [DNT]"] = {
458300,
},
["Condotto delle Tenebre"] = {
458301,
458303,
458356,
468584,
},
["Capitana Garrick"] = {
458306,
},
["[DNT] Venomous Crunch"] = {
458307,
},
["Scavo di Bivalve"] = {
458308,
},
["Signora della Guerra Breka Asciatetra"] = {
458309,
},
["Figlia della Terra Crenna"] = {
458313,
},
["Henry Garrick"] = {
458314,
},
["Casuale"] = {
458315,
458317,
458341,
458379,
458380,
},
["Ball Roll [DNT]"] = {
458316,
},
["Impatto Titanico"] = {
458319,
458320,
458327,
458329,
},
["Seguace"] = {
458324,
},
["Danza Evasiva"] = {
458325,
},
["<DNT> Dummy"] = {
458326,
459324,
},
["[DNT] Summon Renzik"] = {
458328,
},
["Meccanotuta Adamantina"] = {
458335,
},
["[DNT] Summon Gazlowe"] = {
458339,
},
["Meredy Caccialesta"] = {
458342,
},
["Shuja Asciatetra"] = {
458346,
},
["Austin Huxworth"] = {
458348,
},
["Kybel"] = {
458349,
},
["Attack NPC [DNT]"] = {
458360,
},
["Evocazione: Razzomobile, Riavvio 1"] = {
458363,
},
["[DNT] \"Here's the Plan\" - Backup \"Listen to Faerin\" Conversation"] = {
458367,
},
["Trafitto da Spine"] = {
458372,
458376,
458483,
459154,
},
["Difesa su Cavalcatura"] = {
458374,
},
["Eco della Scintilla del Magus"] = {
458375,
},
["[DNT] Female Earthen/Dwarf Taking Notes"] = {
458385,
463562,
},
["Limiti Invalicabili"] = {
458386,
},
["Fumi del Terrore"] = {
458406,
458408,
},
["Corno Squartante"] = {
458409,
},
["Despawn Clones, Cancel Conversations, Update Phases, Leave Vehicles"] = {
458420,
},
["Looted Treasure (DNT)"] = {
458427,
472947,
472971,
472972,
1231246,
1232211,
1235217,
},
["Infusione del Loto"] = {
458431,
},
["Corno Oscuro"] = {
458434,
},
["Intelletto Ispirato"] = {
458437,
},
["Massacro delle Val'kyr"] = {
459171,
459490,
459493,
},
["Controllo Traffico Aereo di Nerub'ar"] = {
458440,
},
["[DNT] Awakening The Machine - Wave Reward"] = {
458453,
},
["Hobgoblin Crate Hold [DNT]"] = {
458457,
},
["Tintura Vile"] = {
458475,
},
["Tintura Trombotica"] = {
458476,
},
["Annullamento Colore Barra del Mana - Rosso"] = {
458490,
},
["11.0 Z1 - Max Level - Spell - TEST (RPS)"] = {
458495,
},
["Lame di Veleno"] = {
458504,
458505,
},
["[DNT] 11.0 Z1 - Max Level - 05 - Lufsela Totem Backpack (RPS)"] = {
458506,
},
["Squarcio Cosmico"] = {
458509,
1231097,
},
["[DNT] Generic - Creature - Alpha Fade Out (1 sec) - Immune + Uninteractible - Combat/Move Interrupts"] = {
458511,
},
["[DNT] Faction Change Cleanup"] = {
458515,
},
["Pietra Catalizzatrice Nerubiana Luminosa"] = {
458517,
},
["A Bordo del Risciò Brulicante"] = {
458518,
458546,
},
["[DNT] World State Script - Skardyn Swarm - Breaker EAST Complete"] = {
458519,
},
["[DNT] Faction Change Timeline Fix"] = {
458520,
},
["[DNT] World State Script - Skardyn Swarm - Breaker CENTER Complete"] = {
458521,
},
["[DNT] World State Script - Skardyn Swarm - Breaker WEST Complete"] = {
458522,
},
["Breaker ANY Complete Credit"] = {
458543,
},
["Peluche di Anub'arash"] = {
458562,
458622,
},
["Caramella Preferita di Takazj"] = {
458596,
458779,
},
["Canto Vincolante"] = {
458602,
458606,
458763,
458766,
},
["Resistenza al Canto"] = {
458607,
},
["Pulsante Aggiuntivo Peluche"] = {
458609,
},
["Sacchetto di Pietre del Valore delle Scorribande"] = {
458611,
},
["Sacchetto di Reagenti delle Scorribande"] = {
458612,
},
["Sacchetto di Cristalli di Risonanza delle Scorribande"] = {
458613,
},
["Sacchetto d'Oro delle Scorribande"] = {
458614,
},
["Lancio Peluche"] = {
458615,
},
["Zanne Fuse"] = {
458616,
458625,
},
["[DNT]Slime Burst"] = {
458618,
},
["A Fuoco Lento"] = {
458627,
},
["Frying Pan Spawn [DNT]"] = {
458640,
458647,
},
["[DNT] Party Test Spell"] = {
458641,
},
["Brucia Brucia Brucia!"] = {
458644,
},
["Disturbatore Sonico"] = {
458645,
458655,
458772,
},
["Girasole - Aura di Apparizione"] = {
458652,
},
["Auralia - Aura di Apparizione"] = {
458658,
},
["Bo"] = {
458660,
},
["Arathi Catturato"] = {
458663,
},
["Codacerata Catturato"] = {
458664,
},
["Ossequente Catturata"] = {
458665,
},
["Laser Arcani"] = {
458686,
458693,
458700,
458716,
458787,
458794,
459235,
},
["Call Auralia [DNT]"] = {
458691,
},
["[DNT] 11.0 Z5 - Achievement - \"Skittershaw Spin\" - 02 - Success --> Seat 3"] = {
458696,
},
["Runa Vantus - Orrore Vincolasangue"] = {
458701,
458709,
},
["Runa Vantus - Sikran, Capitano dei Sureki"] = {
458702,
458710,
},
["Runa Vantus - Rasha'nan"] = {
458703,
458711,
},
["Runa Vantus - Mutastirpe Ovi'nax"] = {
458704,
458712,
},
["Runa Vantus - Principessa del Nexus Ky'veza"] = {
458705,
458713,
},
["Runa Vantus - Corte della Seta"] = {
458706,
458714,
},
["Runa Vantus - Regina Ansurek"] = {
458707,
458715,
},
["Call Sunflower [DNT]"] = {
458708,
},
["Call Skitter [DNT]"] = {
458723,
},
["[DNT] 11.0 Z5 - Achievement - \"Skittershaw Spin\" - 01 - Periodic Dummy --> Seat 3"] = {
458727,
},
["Livello ?"] = {
458732,
},
["Carapace Toccato dal Vuoto"] = {
458735,
},
["Call Rannan  [DNT]"] = {
458736,
},
["Camuffamento della S.P.R. & Co."] = {
458737,
},
["Vetriolo Ossificato"] = {
458744,
458745,
},
["[DNT] Elemental Channel"] = {
458751,
},
["Dardo Sulfureo"] = {
458770,
},
["Pulsante Aggiuntivo Caramella"] = {
458773,
},
["Lancio Caramella"] = {
458774,
},
["Aura d'Individuazione dell'Amore"] = {
458789,
},
["Richiamo Distruttoidi"] = {
458792,
458795,
},
["Annullamento Vincolo d'Amicizia"] = {
458797,
},
["Terra Sovraccarica"] = {
458799,
},
["[DNT] 11.0 Z5 - Achievement - \"Skittershaw Spin\" - 01 - Periodic Dummy --> Seat 4"] = {
458801,
},
["[DNT] 11.0 Z5 - Achievement - \"Skittershaw Spin\" - 02 - Success --> Seat 4"] = {
458802,
},
["[DNT] 11.0 Z1 - Earthen Shoveling (RPS)"] = {
458803,
},
["Predica Rovente"] = {
458804,
},
["Miscelatura di Granstrippo Deluxe"] = {
458811,
},
["Elisir di Granstrippo Interminabile"] = {
458812,
},
["Interviewee Name Change [DNT]"] = {
458815,
},
["[DNT] Trigger Laugh"] = {
458817,
458892,
458893,
458895,
},
["Titolo: Testimone del Kirin Tor"] = {
458818,
},
["Reverse Ping Test [DNT]"] = {
458823,
458824,
},
["Visual: Unsheathe + Ready 2h"] = {
458825,
},
["Furia Eterea"] = {
458826,
459002,
},
["Reverse Ping [DNT]"] = {
458827,
458828,
458847,
463595,
463596,
472665,
472666,
1229281,
1229282,
1249159,
1249160,
1255436,
1255437,
},
["Rotazione d'Ombra"] = {
458834,
458836,
},
["Scarica di Soppressione"] = {
458838,
458844,
458845,
},
["[DNT] 11.0 Z5 - Arathi's End - Cosmetic Void Channeling"] = {
458839,
},
["Administering Test"] = {
458852,
},
["Throw Weapon [DNT]"] = {
458858,
},
["Marchio della Gara"] = {
458859,
},
["IGNORA CERVELLO IA"] = {
458861,
},
["Zaino a Reazione in Scatola"] = {
458865,
},
["Richiamo Guardingo"] = {
458866,
458867,
458868,
458869,
458870,
458871,
},
["Libertà Energizzata"] = {
458887,
},
["[DNT] Spawn Ravageling Visual"] = {
458889,
},
["Frenesia Devastante"] = {
458891,
},
["[DNT] Trigger Alliance Laughter"] = {
458894,
},
["[DNT] Trigger Horde Laughter"] = {
458896,
},
["[DNT] Ping Gem: Aura interrupted"] = {
458899,
},
["<Candles> [DNT]"] = {
458900,
},
["[DNT] gem treatment fail"] = {
458901,
},
["[DNT] Gem Jump to slime"] = {
458903,
},
["Egg Swell (DNT)"] = {
458906,
},
["[DNT] slime gem attachment"] = {
458908,
},
["Abandon Blocker Aura [DNT]"] = {
458914,
},
["Attrezzo di Grinfiaferro Potenziato"] = {
458929,
458930,
458931,
},
["Arma Affilata di Grinfiaferro"] = {
458932,
458933,
458934,
},
["Arma con Contrappeso di Grinfiaferro"] = {
458935,
458936,
458937,
},
["[DNT] Stormrook Overloaded Override - Narrow Cone"] = {
458957,
},
["Set: Golem Mietitore Cencioso"] = {
458981,
},
["[DNT] Test Gundrak"] = {
458995,
},
["[DNT] Slime drops gem visual"] = {
458997,
},
["Scatto di Libertà"] = {
459001,
},
["Ragnatela - Espansione e Contrazione"] = {
459014,
},
["Zaino a Reazione Fuori dalla Scatola"] = {
459017,
459045,
463760,
},
["Acclamazione dell'Alleanza"] = {
459018,
459019,
459020,
},
["Set: Golem Mietitore Rappezzato"] = {
459021,
},
["Terrazza della Maestà"] = {
459023,
},
["Websplode (DNT)"] = {
459040,
},
["Uccisione Poltiglie"] = {
459042,
},
["Evocazione: Carrello dei Minerali"] = {
459057,
459062,
},
["Backup Credit [DNT]"] = {
459077,
1255895,
},
["Ruggito dell'Orda"] = {
459078,
459079,
459080,
},
["Set: Golem Mietitore Sporco"] = {
459081,
},
["Set: Golem Mietitore Rovinato"] = {
459082,
},
["Clear All Shapeshifts, Transforms and Mirror Images - Self [DNT]"] = {
459084,
},
["[DNT] Wagon Bot Aura"] = {
459167,
},
["Aggiunta Modificatore Chiave del Potere: Concentrato"] = {
459174,
},
["Aggiunta Modificatore Chiave del Potere: Trafitto da Spine"] = {
459175,
},
["Aggiunta Modificatore Chiave del Potere: Avventato"] = {
459176,
},
["Aggiunta Modificatore Chiave del Potere: Sintonizzato"] = {
459177,
},
["[DNT] Earthen Laborer Carry Cosmetic"] = {
459180,
},
["[DNT] Wagon Hauler Summon"] = {
459181,
},
["[DNT] Wagon Maintain Hauler Summon"] = {
459182,
},
["Tessigemme Nerubiano"] = {
459187,
},
["Mano di Reshkigaal"] = {
459193,
},
["[DNT] Summon Hot Rod 2"] = {
459201,
},
["[DNT]Summon Hot Rod 2"] = {
459202,
},
["[DNT] Summon Grimla 2"] = {
459203,
},
["[DNT] Summon Renzik 2"] = {
459204,
},
["[DNT] Summon Gazlowe 2"] = {
459205,
},
["Rivestimento di Cera Rinforzato"] = {
459206,
},
["Ologemma Parzialmente Caricata"] = {
459211,
},
["[DNT] Wagon Test Aura"] = {
459212,
},
["[DNT] Ride Bot Hauler Wagon"] = {
459213,
},
["[DNT] Attack Players"] = {
459219,
459225,
},
["Pergamena dell'Impeto"] = {
459222,
459227,
},
["Accumulo Impeto"] = {
459224,
},
["[DNT] Dome Visuals"] = {
459226,
},
["Impeto Massimo"] = {
459228,
},
["Impatto ad Alta Velocità"] = {
459231,
},
["[DNT] RP Chat Bubble on Alleria"] = {
459237,
460447,
},
["[DNT] Rappelling Cosmetic"] = {
459243,
},
["Uccisione - Guardia del Convoglio"] = {
459249,
},
["[DNT] Radlock End Battle Knockback 1. Target Discovery"] = {
459252,
},
["Respinta in Battaglia Boss Finale"] = {
459253,
},
["Segnale del Caricatore"] = {
459254,
459263,
},
["[DNT] Pause Aura"] = {
459257,
},
["[DNT] Ping Spawngroup 02"] = {
459259,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Alchemy_Glass01_Full01"] = {
459260,
},
["Uccisione - Risciò Brulicante"] = {
459262,
},
["Kobold Carry Goods [DNT]"] = {
459265,
},
["Say Ping [DNT]"] = {
459268,
459270,
},
["Schegge Cosmiche"] = {
459273,
},
["Coalescenza Potenziante"] = {
459281,
},
["Ingresso nelle Profondità Risonanti"] = {
459287,
},
["[DNT] Ritual Preparation Visuals"] = {
459294,
},
["[DNT] Test Halls of Lightning"] = {
459297,
},
["[DNT] Ritual Summoning VFX"] = {
459298,
},
["Acume in Bottiglia"] = {
459299,
},
["[DNT] Lich Spawn Visuals"] = {
459301,
},
["[DNT] Teleport Out of Scenario Anytime"] = {
459304,
},
["KC: Candle Crown [DNT]"] = {
459306,
},
["Spargitele"] = {
459307,
1224766,
},
["Spiazzo dell'Ascesa"] = {
459311,
},
["Evocazione: Razzomobile, Riavvio 2"] = {
459317,
},
["[DNT] Pressure Plate Active VFX"] = {
459319,
},
["[DNT] Cancel Channel"] = {
459323,
},
["Arena di Kili-Zar"] = {
459325,
},
["[DNT] Spawn Bubble"] = {
459326,
},
["[DNT] Summon Hot Rod 3"] = {
459327,
},
["[DNT] Bubble Aura"] = {
459328,
},
["[DNT]Summon Hot Rod 3"] = {
459329,
},
["[DNT] Summon Grimla 3"] = {
459330,
},
["[DNT] Summon Renzik 3"] = {
459331,
},
["[DNT] Summon Gazlowe 3"] = {
459332,
},
["[DNT] Despawn Bubble"] = {
459336,
},
["Maestria del Corridore nel Tempo"] = {
459337,
},
["[DNT] Summoner Missile"] = {
459339,
},
["[DNT]Rappeling Rope Channel (current target, Spell Hand Left caster, Chest target)"] = {
459346,
},
["[DNT] Timeline Scene: Stay a While - Magni & Dagran"] = {
459351,
},
["Sparizione Titano"] = {
459353,
},
["Kordac Combat Start RP [DNT]"] = {
459356,
},
["Interruzione Arrampicata"] = {
459357,
},
["Attivazione Gettaombre"] = {
459363,
459364,
459366,
},
["[DNT] Acid Spit"] = {
459368,
},
["Globulo di Sangue"] = {
459379,
1300981,
},
["Ombra Condensata"] = {
459391,
},
["Condizioni Critiche"] = {
459404,
},
["Afflizioni Voraci"] = {
459440,
},
["Guasto Meccanico"] = {
459443,
460603,
},
["Guida Moto"] = {
459445,
},
["Scrivania del Sovrintendente"] = {
459446,
459447,
},
["Armatura Imbottita"] = {
459450,
},
["<DNT> Burst of Experience"] = {
459451,
},
["[DNT] Shortcut 02"] = {
459454,
},
["Istinti dell'Esploratore"] = {
459455,
},
["[DNT] Shortcut 2 Progress"] = {
459458,
},
["[DNT] Shortcut 2 Activation"] = {
459459,
},
["Vincoli Coperti di Pece"] = {
459460,
},
["Carica Balzante"] = {
459464,
},
["Tuta Mimetica"] = {
459466,
459468,
459470,
},
["Wild Magic Visual [DNT]"] = {
459476,
1304356,
},
["[DNT] Web Visual"] = {
459477,
},
["[DNT] Award Participation - 150"] = {
459480,
},
["[DNT] Quest Abandon"] = {
459482,
462605,
462977,
464573,
465793,
1239092,
1266138,
1266141,
1266416,
1266636,
1267109,
1277541,
1280080,
},
["[DNT] Mount Up on Supercharged Rook - South"] = {
459483,
470683,
},
["[DNT] Mount Up on Supercharged Rook - East"] = {
459484,
},
["Momento d'Opportunità"] = {
459488,
1267208,
},
["[DNT] Ping Robot"] = {
459491,
},
["[DNT] Cancel Ping"] = {
459492,
},
["Immobilizzazione Casuale di Reno"] = {
459500,
},
["Stordimento Casuale di Reno"] = {
459501,
},
["Punte Seghettate"] = {
459502,
},
["Bomba Casuale di Reno"] = {
459503,
},
["Bomba Caustica"] = {
459504,
459505,
459510,
459516,
},
["Bengala a Combustione"] = {
459506,
},
["Istinti Territoriali"] = {
459507,
462153,
},
["[DNT] Summon Infiltrator"] = {
459511,
},
["[DNT] Dueling Enemies"] = {
459513,
459514,
},
["Unguento d'Emergenza"] = {
459517,
459521,
},
["Dismount Rider [DNT]"] = {
459518,
},
["Vicinanza Carica del Salto"] = {
459519,
},
["[DNT] Lower Stability by 2"] = {
459520,
},
["Telaio della Tessitrice"] = {
459523,
},
["Freccia Fatale"] = {
459524,
459772,
459773,
},
["Scarica dell'Intreccio"] = {
459525,
459526,
},
["Cause Innaturali"] = {
459527,
459529,
},
["Manto dell'Infiltrato"] = {
459531,
},
["Attaccabrighe"] = {
459533,
},
["Dito sul Grilletto"] = {
459534,
},
["[DNT] Test Shattered Halls"] = {
459536,
},
["[DNT] Test Forge of Souls"] = {
459540,
},
["Arsenale Specializzato"] = {
459542,
},
["[DNT] Test Utgarde Keep"] = {
459543,
},
["[DNT] Test Azjol-Nerub"] = {
459544,
},
["Senza Rancore"] = {
459546,
459547,
},
["[DNT] Wold Shutdown"] = {
459548,
},
["[DNT] Explosion Cosmetic"] = {
459551,
459553,
1304355,
},
["[DNT] Gazlowe Throws Toolbox"] = {
459557,
459558,
},
["Presa Fantasma"] = {
459559,
},
["Ritrovamento Attrezzo"] = {
459563,
1224323,
1224326,
},
["Megafibrillatore 21 Personale"] = {
459568,
},
["[DNT]Rappeling Rope Channel (current target, Chest caster, Chest target)"] = {
459570,
},
["Collare del Basilisco"] = {
459571,
459575,
459597,
},
["[DNT] Hail Wagon"] = {
459573,
},
["Auto-Arpionatore degli Acqualorda"] = {
459577,
463907,
},
["[DNT] Cosmetic - Balloon String - Base --> Chest Blood Back"] = {
459578,
},
["[DNT] Summon Stationary Murloc Balloon (ELM)"] = {
459579,
},
["[DNT] Deed Thrown"] = {
459580,
459581,
468220,
},
["Acquisizione Atto di Proprietà del Gallagio"] = {
459582,
},
["[DNT] Acquire Deed"] = {
459583,
},
["Mira Fatale"] = {
459585,
},
["Megafibrillazione 21 Personalizzata"] = {
459588,
1224351,
},
["Chiacchiere della Gente"] = {
459629,
459630,
462598,
462599,
1227046,
1227047,
},
["Incudine Nerubiana"] = {
459631,
459633,
},
["Holding Arathi Mug [DNT]"] = {
459634,
},
["Rivestimento di Chitina"] = {
459637,
459638,
},
["[DNT] Wounded"] = {
459639,
1231787,
},
["[DNT] Notoriety Treasures - Trading Post Hook"] = {
459641,
},
["[DNT] Notoriety Rumor Task - Trading Post Hook"] = {
459642,
},
["[DNT] Notoriety Caravan - Trading Post Hook"] = {
459643,
},
["[DNT] Waterbending"] = {
459644,
},
["Cosmetic - Slime Trash"] = {
459645,
},
["[DNT] Shortcut 03"] = {
459647,
},
["[DNT] Coreway Transition"] = {
459650,
1279942,
},
["[DNT] Zipline beam visual"] = {
459651,
},
["[DNT] Shortcut 3 Progress"] = {
459653,
},
["[DNT] Shortcut 3 Activation"] = {
459654,
},
["Gioiello Reale Sureki"] = {
459655,
459664,
},
["[DNT] RP Chat Bubble on Anduin"] = {
459657,
},
["[DNT] Conversation: Start 01"] = {
459659,
},
["Mix Noggenfogger Deluxe Maintain [DNT]"] = {
459662,
},
["[DNT] Cancel Summon Veteran Slimediver"] = {
459663,
},
["[DNT] Broken Heart"] = {
459665,
},
["[DNT] cancel zipline aura"] = {
459675,
},
["Perfezione Dissennante"] = {
459676,
},
["Gabbia Fasica"] = {
459677,
},
["[DNT] Map Purchase Check"] = {
459680,
},
["Tutt'uno col Fungo"] = {
459686,
459707,
},
["Veleno Esplosivo"] = {
459689,
},
["Zoccoli Tonanti"] = {
459693,
},
["Kill Credit: Delivery Goblin 1"] = {
459696,
},
["Kill Credit: Delivery Goblin 2"] = {
459697,
},
["Kill Credit: Delivery Goblin 3"] = {
459698,
},
["[DNT]Klaskin Is Close Enough"] = {
459704,
},
["Guardians Aura [DNT]"] = {
459708,
},
["[DNT]Cancel Klaskin Close Enough"] = {
459711,
},
["Summon Gazlowe [DNT]"] = {
459715,
},
["Summon Renzik [DNT]"] = {
459716,
470506,
},
["Calderone Necrotico"] = {
459720,
},
["[DNT] Scatter Treasure"] = {
459721,
459723,
459763,
459764,
},
["Azzeramento Tubature"] = {
459724,
},
["Richiamo del Maestro Cacciatore"] = {
459730,
459731,
},
["[DNT] Investigate"] = {
459732,
474674,
474675,
474676,
},
["Evocazione: Fenryr"] = {
459733,
459735,
},
["Evocazione: Hati"] = {
459738,
459739,
},
["Phase Trap [DNT]"] = {
459740,
},
["Reagenti Contagiosi"] = {
459741,
},
["[DNT] Clear Paperwork"] = {
459742,
},
["Contenitore di Sangue Nero"] = {
459744,
},
["[DNT] Conversation: Start 02"] = {
459745,
},
["[DNT] Conversation: Start 03"] = {
459746,
},
["Teletrasporto: Porto di Roccavento"] = {
459749,
459750,
459752,
},
["Pallabomba"] = {
459754,
465484,
465557,
466225,
1221380,
},
["Teletrasporto: Barricata Dranosh'ar"] = {
459765,
459766,
459767,
},
["[DNT] Earthen Carry Cosmetic Random"] = {
459770,
463612,
},
["[DNT] Trigger Spell"] = {
459774,
},
["Pop [DNT]"] = {
459775,
1233275,
1233276,
},
["Residuo Cosmico"] = {
459782,
459785,
459831,
},
["Ceneri Dorate di Al'ar"] = {
459784,
},
["Ash Pile [DNT]"] = {
459786,
1225799,
},
["[DNT] Horde Skiff Crates"] = {
459788,
},
["[DNT] Horde Carry"] = {
459795,
},
["Sbarramento Rapido"] = {
459800,
},
["Caccia Piccola"] = {
459802,
},
["[DNT] Quest Phase Interaction"] = {
459804,
},
["Potenza del Re del Tuono"] = {
459809,
},
["Aiuto per Goblin"] = {
459812,
459815,
459816,
459817,
},
["[DNT] Enter Coreway Hall"] = {
459813,
},
["Filamenti Recisi"] = {
459819,
462513,
462517,
462875,
474748,
},
["Send Events [DNT]"] = {
459820,
1232139,
1232912,
},
["[DNT] Ballista fire"] = {
459825,
},
["[DNT] Ballista area trigger"] = {
459826,
},
["Tasche di Zolfo"] = {
459828,
459830,
459834,
},
["Assorbimento Ingegneri"] = {
459833,
459836,
},
["Uragano Sfrecciante"] = {
459839,
459841,
},
["Progresso Avventuriero"] = {
459840,
1222901,
},
["Pugno Guidato"] = {
459842,
},
["Giocoliere di Granate"] = {
459843,
470488,
470492,
1253246,
},
["Aculei Infilzanti"] = {
459849,
459852,
459853,
470388,
470399,
470402,
},
["[DNT] Credit send batch 2"] = {
459855,
},
["[DNT] Credit send Batch 3"] = {
459856,
},
["Aggiunta Pagina"] = {
459857,
459858,
},
["Teleport - Earthcrawl Mines (DNT)"] = {
459860,
},
["Teleport - Fungal Folly (DNT)"] = {
459863,
},
["Teleport - Kriegval's Rest (DNT)"] = {
459865,
},
["Teleport - Dread Pit - (DNT)"] = {
459866,
},
["Teleport - The Waterworks- (DNT)"] = {
459867,
},
["Colpo Spietato"] = {
459868,
459870,
1217375,
1243770,
1249859,
},
["Teleport - The Sinkhole - (DNT)"] = {
459869,
},
["Teleport - Mycomancer Cavern - (DNT)"] = {
459871,
},
["Teleport - Nightfall Sanctum - (DNT)"] = {
459872,
},
["Vendor Stalker [DNT]"] = {
459873,
},
["Teleport - Skittering Breach - (DNT)"] = {
459874,
},
["Adrenalina Simbiotica"] = {
459875,
},
["Teleport - Spiral Weave - (DNT)"] = {
459876,
},
["[DNT] High Hollows Proximity Convo"] = {
459879,
},
["Teleport - The Underkeep- (DNT)"] = {
459880,
},
["Teleport - Tak-Rethan Abyss - (DNT)"] = {
459882,
470816,
},
["[DNT] Block Out Of Bounds"] = {
459883,
},
["Alla Gola"] = {
459920,
461409,
1253137,
1253138,
},
["Ferocia Primordiale Implacabile"] = {
459922,
459962,
},
["Maledizione d'Ombroseta"] = {
459923,
},
["[DNT] Clear Hint Credit"] = {
459927,
462410,
463741,
465105,
465258,
468696,
469126,
472092,
},
["[DNT] Horde Mug"] = {
459929,
},
["Scanner GBBG"] = {
459930,
},
["Frugare nella Poltiglia"] = {
459935,
},
["Veleno delle Terre Esterne"] = {
459939,
459941,
459954,
},
["Richiamo Motociclisti"] = {
459943,
},
["[DNT] Summon Bikers"] = {
459945,
},
["Giro in Zaino a Reazione"] = {
459946,
471596,
471597,
},
["[DNT] Update Phases and Zone Auras"] = {
459947,
},
["Wrest"] = {
459957,
459958,
},
["Vantaggio del Fiancheggiatore"] = {
459964,
},
["Cambio di Costume: Coboldo"] = {
459965,
},
["Cambio di Costume: Generale Terrigeno"] = {
459966,
},
["(DNT) Credit for Map Choice"] = {
459967,
},
["Cambio di Costume: Lampionaio"] = {
459968,
},
["[DNT] Alliance Carry"] = {
459970,
},
["[DNT]Rappeling Rope Cosmetic (caster hand left to caster hand right)"] = {
459972,
1304343,
},
["[DNT] cancel Carrying Plank aura"] = {
459973,
},
["Buooom viaggio!"] = {
459974,
459978,
464841,
},
["Winner BCT [DNT]"] = {
459979,
},
["Pre-mount BCT [DNT]"] = {
459980,
},
["[DNT] Ping Clone"] = {
459981,
},
["Tranquillante per Kodo"] = {
459983,
},
["Kill Credit: Shipment Searched"] = {
459984,
},
["Manipolazione"] = {
459985,
1262062,
},
["Sciame Crescente"] = {
459986,
},
["Tranquillante per Gigantosauri"] = {
459991,
},
["Ruote Bollenti"] = {
459994,
459995,
459997,
459999,
460014,
460021,
460022,
466368,
466373,
1217853,
1217855,
1217858,
1217936,
1217939,
1217940,
},
["[DNT]Snail Drogbar 1"] = {
460000,
},
["[DNT] Boss Above Ground"] = {
460007,
},
["[DNT] Summon Skitterling 01"] = {
460009,
},
["[DNT] Summon Skitterling 02"] = {
460010,
},
["[DNT] Summon Skitterling 03"] = {
460011,
},
["[DNT]Snail Drogbar 2"] = {
460012,
},
["G-99 Rottadicollo"] = {
460013,
1215279,
1215281,
1218373,
1218376,
1225618,
},
["[DNT] Clone Cleanup"] = {
460015,
},
["[DNT] Summon Nerubian 01"] = {
460016,
},
["[DNT] Summon Nerubian 02"] = {
460017,
},
["Cambio di Costume: Kobyss"] = {
460019,
},
["Bile Torbida"] = {
460023,
},
["Cambio di Costume: Eroe Terrigeno"] = {
460025,
},
["Cambio di Costume: Skardyn"] = {
460029,
},
["Celebratory FX [DNT]"] = {
460030,
},
["(DNT) Kalecgos Arrives"] = {
460032,
},
["Sondaggio sulla Soddisfazione sul Luogo di Lavoro"] = {
460037,
460042,
},
["Manutenzione a Scossa"] = {
460044,
460046,
460061,
460454,
460489,
469273,
469428,
1215374,
1215773,
1215791,
1215792,
},
["Phase Shift [DNT]"] = {
460052,
},
["Raccolta Piccone"] = {
460054,
},
["[DNT] Pickaxe Interact"] = {
460055,
460078,
},
["Urto d'Artiglio"] = {
460057,
},
["[DNT] Buried Object"] = {
460062,
460067,
460068,
460069,
460071,
},
["Massacro Aereo"] = {
460063,
460065,
},
["[DNT] Torch Activation"] = {
460066,
},
["Tempesta della Rovina"] = {
460075,
460193,
462394,
462450,
462463,
462464,
463051,
472449,
472450,
472452,
472454,
},
["Estrazione Slot"] = {
460077,
460080,
1224373,
},
["AMP Test Spell 3 [DNT]"] = {
460079,
},
["Vessillo della Leggenda Svincolata"] = {
460082,
},
["Vessillo dello Stratega Svincolato"] = {
460083,
},
["Cosa Vera"] = {
460088,
460117,
},
["[DNT] AOE Snap"] = {
460089,
},
["[DNT] AOE Snapping"] = {
460090,
},
["Controllo Classifica"] = {
460091,
},
["[DNT] Check Leaderboard"] = {
460093,
},
["Per l'Orda"] = {
460095,
1277849,
},
["Accidete Qualunque Cosa Respiri"] = {
460096,
},
["Costume da Vol'jin"] = {
460097,
},
["[DNT] Ride Boat"] = {
460098,
},
["[DNT] Detective Transition"] = {
460101,
},
["Contusione di Terra"] = {
460102,
},
["Bruciatura Manifesto"] = {
460104,
},
["Zanne di Mannoroth"] = {
460105,
},
["Lok'tar Ogar!"] = {
460113,
460713,
},
["Che Razza di Magia è Questa?"] = {
460114,
},
["Vattene"] = {
460115,
},
["Crafting Order - Kill Credit"] = {
460118,
},
["[DNT] Debt Marker Collected"] = {
460121,
},
["Trasporto Recipiente"] = {
460125,
468668,
469892,
},
["Consegna Segnadebiti"] = {
460131,
},
["Tesoro Esplosivo"] = {
460132,
},
["Restituzione Segnadebiti"] = {
460137,
460139,
460141,
1221439,
1221440,
},
["Sciame di Mine Striscianti"] = {
460138,
},
["Costume da Khadgar"] = {
460147,
},
["Combatteremo Insieme!"] = {
460148,
},
["Smettila"] = {
460149,
},
["Costume da Genn Mantogrigio"] = {
460151,
},
["Questo è Mio!"] = {
460154,
},
["Non Puoi Nasconderti da Me"] = {
460155,
},
["Avvio"] = {
460156,
460158,
462314,
469974,
1213591,
},
["Mortaio E.M.P."] = {
460159,
460163,
460165,
460178,
},
["Scarico Sudicio"] = {
460164,
469993,
},
["Costume da Gallywix"] = {
460166,
},
["Che ti Serva di Lezione!"] = {
460167,
},
["Questa Città è Mia"] = {
460168,
},
["Saluta il Mio Amichetto!"] = {
460169,
},
["Linea Vincente"] = {
460181,
460418,
460424,
460427,
460619,
460620,
460621,
460635,
460638,
460660,
460672,
460674,
460779,
467942,
469982,
471407,
471408,
471411,
471414,
471415,
1215351,
1215352,
1215353,
},
["Cometa Preistorica"] = {
460196,
460202,
460204,
460206,
460224,
460225,
460226,
460227,
},
["[DNT] Time Dissolve In"] = {
460197,
},
["[DNT]Priory Entrance Conversation"] = {
460207,
},
["[DNT]Priory Entrance Conversation B"] = {
460208,
},
["[DNT]Priory Entrance Conversation C"] = {
460209,
460210,
},
["[DNT]Priory Dailcry LTs Defeated"] = {
460211,
},
["[DNT]Priory Dailcry Defeated"] = {
460212,
},
["Varco d'Ombra"] = {
460213,
460366,
460367,
460368,
460369,
460370,
460377,
461496,
461779,
462305,
462489,
},
["[DNT]Priory Braunpyke Defeated"] = {
460214,
},
["[DNT]Priory Braunpyke Defeated B"] = {
460215,
},
["[DNT]Priory Braunpyke Resurrected"] = {
460216,
},
["[DNT]Priory Murrpray Defeated"] = {
460217,
},
["Distorsione d'Ombra"] = {
460218,
},
["[DNT]Priory Murrpray Defeated B"] = {
460219,
},
["Important NPC [DNT]"] = {
460231,
},
["Trascinato a Riva"] = {
460233,
460236,
},
["[DNT] Summon Pit Crew"] = {
460237,
460238,
473643,
},
["Accensione Ceride"] = {
460239,
},
["[DNT] Noggenfogger's Recommendation"] = {
460242,
460243,
468883,
},
["[DNT] Bungee Jump Summon"] = {
460244,
460274,
460384,
460441,
},
["[DNT] Bungee Jump Ride"] = {
460245,
},
["[DNT] Create Recommendation"] = {
460246,
},
["Velo di Nebbia"] = {
460250,
},
["Bufera di Sabbia"] = {
460251,
},
["<DNT> Invisible then Fade In [Earth]"] = {
460252,
},
["[DNT] Gain Review Cards"] = {
460253,
},
["Richiesta Recensioni dei Clienti"] = {
460255,
},
["[DNT] Bungee Jump Beam"] = {
460256,
460270,
},
["[DNT] Create Diner Card"] = {
460257,
460260,
},
["Recupero Recensioni dei Clienti"] = {
460259,
},
["Granulo della Rabbia Irrefrenabile"] = {
460261,
460263,
460272,
},
["[DNT] fog field visual"] = {
460264,
},
["<DNT> Invisible - Teleport FX on cast then Fade In [Earth]"] = {
460268,
},
["Spazzata del Drago Nascente"] = {
460276,
460280,
},
["[DNT] Aemyra Gossip Reply"] = {
460279,
460284,
460292,
460293,
460294,
460295,
460296,
460297,
460299,
460300,
460301,
460302,
},
["[DNT] Stealth field Progress"] = {
460283,
},
["Bottino della Scorribanda"] = {
460285,
460823,
460824,
460825,
460826,
460829,
460830,
460831,
473218,
1246363,
},
["[DNT] Stealth field Activation"] = {
460287,
},
["[DNT] 11.0 Z1 - Max Level - Fight Circle Chosen - Kor (RPS)"] = {
460307,
},
["Frammenti a Espulsione"] = {
460308,
460311,
460315,
},
["Looted Priceless Pumpkin (DNT)"] = {
460309,
},
["[DNT] Ride Abandoned Minecart"] = {
460317,
},
["[DNT] Activate Dummy Scanner"] = {
460318,
},
["[DNT] Deactivate Dummy Scanner"] = {
460319,
},
["[DNT] Despawn Bungee Target Summon"] = {
460326,
},
["Guida Veicolo - Sedile 2 - Ferroscuro dall'Alto"] = {
460333,
},
["[DNT] Orweyna Bat Form Transform"] = {
460334,
1234234,
1234240,
},
["Ride Vehicle - Seat 3 - Dark Iron from Above [DNT]"] = {
460336,
},
["Pick Vehicle Seat Checking Creator [DNT]"] = {
460337,
},
["Effusione Tossica"] = {
460347,
460348,
460349,
460350,
},
["Granulo di Paranoia Eccessiva"] = {
460356,
460357,
463502,
},
["Degenerazione del Vuoto"] = {
460358,
460359,
},
["Elusione del Balzo Brulicante"] = {
460361,
},
["Vincoli Dimensionali"] = {
460378,
},
["Evocazione: Orweyna"] = {
460397,
460398,
1264634,
},
["Costume da Varian Wrynn"] = {
460404,
},
["[DNT] Bungee Jump Cooldown"] = {
460405,
},
["Scintille Instabili"] = {
460409,
460420,
},
["Il Gioco è Cambiato"] = {
460410,
},
["Torna da Dove sei Venuto!"] = {
460411,
},
["[DNT] Interrogation Aura"] = {
460412,
},
["[DNT] In cave Entrance"] = {
460414,
},
["[DNT] Abandon Bungee and Jump"] = {
460419,
},
["(DNT) Complete Objectives, Clear Props"] = {
460421,
},
["Bordo delle Ragnatele Vincolanti"] = {
460425,
},
["[DNT] Beledar's Influence"] = {
460428,
},
["Olio per Macchine"] = {
460429,
},
["Dissolve (DNT)"] = {
460434,
},
["[DNT] Found Scrapes"] = {
460437,
},
["Giocatore Incallito!"] = {
460444,
},
["[DNT] Red Exclamation"] = {
460451,
},
["Attivazione B.E.C.C.O."] = {
460463,
},
["Disattivazione B.E.C.C.O."] = {
460467,
},
["Imposizione della Provocazione"] = {
460468,
463161,
463164,
},
["Colpo Grosso"] = {
460472,
},
["(DNT) Complete Objectives, Clear Props 2"] = {
460479,
},
["(DNT) Complete Objectives, Clear Props 3"] = {
460483,
},
["Lancio Ingredienti"] = {
460484,
460832,
460834,
1214692,
1214701,
1265970,
1265972,
},
["(DNT) Ingredients Credit"] = {
460488,
1214710,
},
["A.U.G.M.E.N.T.I.S."] = {
460491,
},
["Scansione Conformità Sicurezza Armi"] = {
460493,
},
["Caricamento Dati"] = {
460495,
},
["Misuratore dell'Integrità di Sistema"] = {
460497,
},
["De-Energize [DNT]"] = {
460498,
460919,
},
["Armatura a Secchio"] = {
460518,
460519,
},
["Secchio Mimetizzante"] = {
460520,
},
["Costume da Manonera"] = {
460524,
},
["Assalto Derubante"] = {
460525,
},
["La Fornace vi Consumerà!"] = {
460526,
},
["[DNT] Maintenance"] = {
460528,
460617,
1304336,
},
["Non Sapete Fare di Meglio?"] = {
460530,
},
["Luce Stellare Imbrigliata"] = {
460531,
},
["Brucerete... Brucerete TUTTI!"] = {
460532,
},
["Luce Stellare Esaurita"] = {
460536,
},
["Fuoco e Fumo"] = {
460537,
},
["Costume da Gul'dan"] = {
460538,
},
["Sbarazzati di Questi Insetti!"] = {
460539,
},
["Cambio di Costume: Nerubiano"] = {
460540,
},
["Cambio di Costume: Oratore delle Macchine"] = {
460541,
},
["Che l'Ultimo Ballo Abbia Inizio!"] = {
460542,
},
["Lucido Illegale"] = {
460544,
},
["Costume da Velen"] = {
460546,
},
["Trasporto Chiave ad Arco"] = {
460547,
},
["Tutti Uniti nella Luce"] = {
460548,
},
["Mostratevi!"] = {
460549,
},
["Costume da Durotan"] = {
460552,
},
["[DNT] RP Chat Bubble on Turalyon"] = {
460554,
},
["Lok narash!"] = {
460558,
},
["Razza di Incosciente..."] = {
460559,
},
["Costume da Kael'thas"] = {
460563,
},
["Un Gioco da Ragazzi"] = {
460564,
},
["Solo un Contrattempo"] = {
460565,
},
["Costume da Arthas"] = {
460570,
},
["Idromele Cinereo Triplo"] = {
460571,
460579,
460606,
},
["Gelidanima ha Fame..."] = {
460572,
},
["Quanto Riuscirete a Resistere?"] = {
460573,
},
["La Speranza Svanisce..."] = {
460574,
},
["Lince da Battaglia Veterana"] = {
460575,
},
["Costume da Tirion"] = {
460578,
},
["Devi Diventare... il Nuovo Brandicenere..."] = {
460580,
},
["Aiutami..."] = {
460581,
},
["Fungo Criminale"] = {
460584,
},
["Costume da Professor Putricidio"] = {
460586,
},
["Buone Notizie, Gente!"] = {
460588,
},
["Questa non Me l'Aspettavo!"] = {
460589,
},
["Contrabbando Incustodito"] = {
460604,
},
["[DNT] Cosmetic - Drink In Chair"] = {
460611,
},
["Costume da Garrosh Malogrido"] = {
460626,
},
["Io non Posso Essere Sconfitto"] = {
460627,
},
["Io Sono la Vostra Morte"] = {
460628,
},
["[DNT] Kill Tracker Visual"] = {
460634,
},
["Costume da Chen Triplo Malto"] = {
460644,
},
["Bambini! Un Po' di Ritegno!"] = {
460645,
},
["Oh, Siamo Già Arrivati?"] = {
460646,
},
["Dai Forza!"] = {
460647,
},
["Teleport to Station [DNT]"] = {
460650,
},
["Capitana Lancekat"] = {
460655,
460678,
460679,
465886,
465894,
},
["[DNT] Cosmetic Aura"] = {
460662,
460667,
460924,
460929,
467781,
467853,
467858,
1224651,
1224652,
1224686,
1227651,
1263896,
1270401,
1270410,
1270415,
1270417,
1270433,
1275628,
1275629,
1277253,
1277254,
1287457,
1301086,
},
["Lancio di Scoppiogelo"] = {
460668,
1214847,
1223814,
1239307,
},
["Bel Bada BUM!"] = {
460669,
460781,
460854,
460867,
472664,
473524,
473526,
1221452,
1221454,
},
["Corrente Tellurica Folgorante"] = {
460670,
},
["Devi Smetterla"] = {
460681,
},
["Costume da Anduin Wrynn"] = {
460682,
},
["Evocazione: Sorvegliante"] = {
460689,
},
["AIUTO!"] = {
460691,
},
["Questo è il Prezzo che Devi Pagare!"] = {
460695,
},
["Segnale Simulacro Cosmico"] = {
460696,
},
["RITIRATA!"] = {
460701,
},
["Segnale Simulacro Cosmico (Movimento)"] = {
460702,
},
["Questo è Troppo!"] = {
460704,
},
["Costume da Baine Zoccolo Sanguinario"] = {
460705,
},
["Costume da Corna Nere"] = {
460706,
},
["[DNT] Cover Summon Caretaker"] = {
460707,
},
["Dovremmo Continuare a Muoverci"] = {
460708,
},
["Insieme, Annienteremo la Tua Oscurità!"] = {
460709,
},
["Costume da Faucisaure"] = {
460710,
},
["Noi Siamo la Vera Forza di Kalimdor"] = {
460711,
},
["Ah, Sono Troppo Vecchio per Queste Assurdità"] = {
460712,
},
["Costume da Tyrande"] = {
460714,
},
["I Nemici Conosceranno la Nostra Furia"] = {
460715,
},
["Elune-adore"] = {
460716,
},
["Li Uccideremo Tutti"] = {
460717,
},
["Costume da Magni"] = {
460718,
},
["Send Event, trigger spell with delay [DNT]"] = {
460719,
460721,
},
["Mi Servirà il Mio Martello"] = {
460722,
},
["Non Mi Piace Molto..."] = {
460723,
},
["Combatti per Azeroth"] = {
460729,
},
["Ci Sono Novità?"] = {
460730,
},
["Costume da Bolvar"] = {
460731,
},
["Evocazione: Legapietra"] = {
460732,
},
["[DNT] Cover Summon Stonebound"] = {
460733,
},
["Evocazione: Lavoratore delle Profondità"] = {
460734,
},
["[DNT] Cover Summon Deeps Worker"] = {
460735,
},
["Evocazione: Pacificatore"] = {
460736,
},
["[DNT] Cover Summon Peacekeeper"] = {
460737,
},
["Evocazione: Artigiano"] = {
460738,
},
["[DNT] Cover Summon Artisan"] = {
460739,
},
["Evocazione: Cavalcatempesta"] = {
460740,
},
["[DNT] Cover Summon Stormrider"] = {
460741,
},
["Evocazione: Oratore delle Macchine"] = {
460743,
},
["[DNT] Cover Summon Machine Speaker"] = {
460744,
},
["Evocazione: Archivista"] = {
460745,
},
["[DNT] Cover Summon Archivist"] = {
460746,
},
["Evocazione: Giurafrey"] = {
460747,
},
["[DNT] Cover Summon Freysworn"] = {
460748,
},
["[DNT] Candle King Ambushes Player at Dungeon - Cancel"] = {
460775,
},
["[DNT] Summon Enzo"] = {
460777,
},
["[DNT] Maintain Summon: Enzo"] = {
460778,
},
["[DNT] Biker Wall Aura"] = {
460780,
},
["[DNT] Player Out of Bounds"] = {
460785,
},
["[DNT] Hologram On"] = {
460786,
1303003,
},
["Deflagrazione"] = {
460787,
460812,
460814,
461994,
},
["[DNT] Delayed Torch Activation"] = {
460792,
},
["Tremore Visuale - Piccolo"] = {
460795,
},
["Proiettore di Ologrammi"] = {
460796,
},
["Tremore Visuale - Piccolo, Più Subdolo"] = {
460797,
},
["Theater Troupe: CANCEL FALLBACK TIMER Aura [DNT]"] = {
460801,
},
["Update Zone Auras [DNT]"] = {
460810,
},
["[DNT] Skip Level Up Campaign"] = {
460816,
},
["Marchio di Orweyna"] = {
460817,
},
["Bottino Scoperto"] = {
460818,
},
["[DNT] Cosmetic Aura - Blood Smash"] = {
460828,
460833,
},
["Vento Cosmetico"] = {
460841,
},
["[DNT] Skip Level Up Campaign + Launch Bread Crumb"] = {
460843,
},
["Cauldron Explosion (DNT)"] = {
460849,
},
["[DNT] Summon Sandworm"] = {
460853,
},
["[DNT] Rocket Shooter"] = {
460855,
1215472,
1215476,
},
["[DNT] Nerubian Cosmetic Aura"] = {
460857,
},
["Surveillance Target [DNT]"] = {
460861,
},
["Enhance Enable [DNT]"] = {
460870,
},
["Beach Trigger [DNT]"] = {
460874,
},
["Platform Trigger [DNT]"] = {
460875,
},
["Cave Trigger [DNT]"] = {
460876,
},
["[DNT] Match Minigame Visuals"] = {
460877,
},
["[DNT] Glow - All Classes"] = {
460882,
},
["[DNT] Heroes of Old Bronze Shader"] = {
460888,
},
["Bobina Surriscaldata"] = {
460891,
472938,
},
["Evocazione: Cacciatore Vile"] = {
460897,
},
["Antiseparatore della Banca della Brigata"] = {
460905,
465226,
},
["<DNT> On Task"] = {
460908,
},
["<DNT> Start Job"] = {
460911,
460915,
},
["Learn Warband Bank Distance Inhibitor (DNT)"] = {
460917,
465207,
},
["<DNT> Cancel Task"] = {
460921,
},
["[DNT] Cosmetic Blood Pool"] = {
460934,
1304333,
},
["Conversazione con il Ramingo della Sapienza Cho"] = {
460935,
473765,
474136,
1215622,
},
["Uscita dal Cammino della Storia"] = {
460937,
467538,
472432,
1271818,
1285819,
},
["[DNT] Data Bank"] = {
460943,
},
["Vena d'Azerite"] = {
460944,
},
["Estrazione d'Azerite"] = {
460945,
460946,
},
["[DNT] Data Brain"] = {
460947,
},
["[DNT] Check Paladins"] = {
460948,
},
["[DNT] Check Mages"] = {
460949,
},
["[DNT] Class Check Success"] = {
460950,
},
["[DNT] Check Warriors"] = {
460951,
},
["[DNT] Check Rogues"] = {
460952,
},
["[DNT] Check Hunters"] = {
460953,
},
["[DNT] Check Warlocks"] = {
460954,
},
["[DNT] Check Druids"] = {
460955,
},
["[DNT] Check Shamans"] = {
460956,
},
["[DNT] Check Priests"] = {
460957,
},
["[DNT] Boss Emote Passed Points 0 @ 300 yds"] = {
460958,
},
["[DNT] Spawn Warning"] = {
460959,
},
["Lampo!"] = {
460967,
460968,
},
["Esame del Prototipo"] = {
460969,
},
["Salto della Campagna di Progressione"] = {
460971,
1279190,
1291689,
},
["Splendore"] = {
460972,
},
["Corazza con Imbottitura Scura"] = {
460973,
460985,
},
["Costume da Teotar"] = {
460978,
},
["Ti Andrebbe una Tazza di Tè?"] = {
460979,
},
["Ma Insomma!"] = {
460980,
},
["Costume da Denathrius"] = {
460981,
},
["Risata Minacciosa"] = {
460982,
},
["Ebbene, Cos'Abbiamo Qui?"] = {
460983,
},
["Clonazione Azioni"] = {
460986,
},
["(DNT) Water Elemental - Summon"] = {
460987,
},
["[DNT]Kill everything"] = {
460993,
},
["Jaina Summons Water Elemental [DNT]"] = {
460994,
},
["[DNT] Teleport to Zee-Zee Start Location"] = {
460995,
},
["Costume da Irathion"] = {
460996,
},
["Bene, Diamoci da Fare"] = {
460997,
},
["[DNT] Teleport + Fade to Black"] = {
460998,
468192,
468307,
},
["Urgh! Ho del Fango sugli Stivali. Disgustoso!"] = {
460999,
},
["[DNT] Energy Override"] = {
461000,
},
["(DNT) Maintain Water Elemental"] = {
461001,
},
["Costume da Nozdormu"] = {
461002,
},
["Un'Altra Volta, Magari"] = {
461003,
},
["Il Tempo Stringe"] = {
461004,
},
["Costume da Kalecgos"] = {
461007,
},
["Non Oggi!"] = {
461009,
},
["Cieli Limpidi e Venti Forti"] = {
461010,
},
["Pietre e animi scaldati - Accettazione"] = {
461011,
},
["Screen Effect - Abandon ZZ Vehicle and Return [DNT]"] = {
461012,
},
["Cosmetic - Reading - Upper Only [DNT]"] = {
461014,
},
["Dark Iron From Above - Abandon [DNT]"] = {
461015,
},
["Controllo Elementale dell'Acqua"] = {
461016,
},
["Nodo della Storia"] = {
461017,
},
["Esplosione Gelida Potenziata"] = {
461018,
},
["[DNT] Skip NO - Brann Response"] = {
461023,
},
["Geyser di Bolle/Accaparratore di Reliquie"] = {
461024,
},
["[DNT] Skip YES - Brann Response"] = {
461025,
},
["(DNT) Summon Raging Gemsplitter"] = {
461026,
},
["Omaggio"] = {
461042,
1243274,
},
["(DNT) Ping Elemental"] = {
461045,
},
["Gira per Vincere!"] = {
461060,
471720,
472102,
472180,
472181,
472182,
},
["Contemplazione Tranquilla"] = {
461063,
},
["Candela dell'Operatore"] = {
461066,
},
["Frode Rilevata!"] = {
461068,
464776,
},
["Vortice Fulminante"] = {
461081,
461085,
},
["Ricompensa: Fulmine e Fiamma"] = {
461083,
464772,
},
["Ricompensa: Fulmine e Bomba"] = {
461091,
464801,
},
["Costume da Jaina"] = {
461094,
},
["L'Avete Voluto Voi"] = {
461095,
},
["Geyser di Bolle"] = {
461096,
},
["Ricompensa: Moneta e Fulmine"] = {
461101,
464809,
},
["Favore degli Dei Antichi"] = {
461112,
},
["Vastità Oscillanti"] = {
461118,
461119,
467091,
},
["Favore Perduto"] = {
461122,
},
["Cone of Webs - Silken Chain Weaver copy [DNT]"] = {
461136,
},
["Alleria's Void Portal [DNT]"] = {
461149,
},
["[DNT] Eye VFX"] = {
461157,
},
["[DNT] Eye Gouge"] = {
461159,
461160,
461161,
461162,
},
["[DNT] Lufsela speaks in unison"] = {
461169,
},
["(DNT) Kill Credit Repair Refiners"] = {
461171,
},
["Accaparratore di Reliquie"] = {
461175,
461182,
461184,
461186,
461204,
},
["Ricompensa: Fiamma e Bomba"] = {
461176,
464804,
},
["Fase 2 Inizio Incantesimo"] = {
461194,
},
["Fase 3 Inizio Incantesimo"] = {
461195,
},
["Energizzazione Anub'arash F2"] = {
461198,
},
["[DNT]11.0 Battle Pet Items and Unlock"] = {
461199,
},
["Energizzazione Tessigrovigli Takazj F2"] = {
461200,
},
["Energizzazione Tessigrovigli Takazj F3 Primo Giro"] = {
461201,
},
["Distorsione Temporale Potenziata"] = {
461202,
},
["[DNT] Cancel Glow"] = {
461210,
},
["[DNT] Pre-Event Cosmetic Visuals"] = {
461211,
464093,
},
["Energizzazione Anub'arash F3"] = {
461212,
},
["Energizzazione Tessigrovigli Takazj F3 Secondo Giro"] = {
461213,
},
["[TEMPLATE] Schermata Evento IU"] = {
461222,
},
["Light (DNT)"] = {
461234,
},
["Evocazione: Emersione"] = {
461236,
},
["Emersione Ragnetto Maligno"] = {
461238,
},
["Missili Caricati"] = {
461251,
1221926,
},
["(DNT) Kill Credit: Memento Placed"] = {
461255,
},
["Summon Boats (DNT)"] = {
461259,
},
["Bolla del Consorzio"] = {
461260,
},
["Flusso Fatuo"] = {
461264,
1233443,
1233452,
1245498,
},
["Verità Imperante"] = {
461273,
461529,
461546,
},
["Low Power Aura [DNT]"] = {
461274,
},
["Explode [DNT]"] = {
461275,
473755,
},
["Teleport to Undermine [DNT]"] = {
461277,
},
["Carrying Towels [DNT]"] = {
461286,
1304326,
},
["Emote Kneel Proto Ram [DNT]"] = {
461296,
},
["Trasporto Scarto"] = {
461310,
},
["Raccoglitore di Scarti"] = {
461311,
},
["[DNT] Fighting"] = {
461319,
},
["[DNT] Scrap VFX"] = {
461320,
},
["Raccolta Scarto"] = {
461321,
},
["Start Conversation: Khadgar and Jaina Summon Boats (DNT)"] = {
461331,
},
["(DNT) Kill Credit: Player Picked Items"] = {
461332,
},
["Torcia di Pyrreth"] = {
461356,
},
["Complete Tracking Quest"] = {
461360,
461363,
461364,
461405,
461406,
461426,
461484,
462392,
462393,
462403,
462674,
463352,
463353,
},
["Set: Divisa della Nemesi Eterna"] = {
461365,
},
["Set: Armatura del Giudizio Eterna"] = {
461366,
},
["Set: Armatura degli Zannacremisi Eterna"] = {
461367,
},
["Set: Tenuta Feroce dell'Ira Eterna"] = {
461369,
},
["Set: Tenuta Feroce dell'Accolito Venerabile Eterna"] = {
461370,
},
["Set: Armatura del Custode della Terra Eterna"] = {
461371,
},
["Set: Armatura del Predatore dei Draghi Eterna"] = {
461372,
},
["Set: Armatura delle Dieci Tempeste Eterne"] = {
461374,
},
["Set: Paramenti della Trascendenza Eterni"] = {
461375,
},
["Set: Vessillo di Ariafatua Eterno"] = {
461376,
},
["Set: Armatura di Grantempesta Eterna"] = {
461377,
},
["Set: Armatura dell'Inseguitore Fatuo Eterna"] = {
461378,
},
["Set: Armatura del Cavaliere Pallido Eterna"] = {
461379,
},
["Apply Phase [DNT]"] = {
461380,
},
["Cosmic Simulacrum Ping (Damage)"] = {
461385,
},
["Ricompensa: Fiamma e Moneta"] = {
461389,
464806,
},
["Fiamma e Moneta"] = {
461390,
},
["Roccavento"] = {
461393,
470994,
},
["Ricompensa: Moneta e Bomba"] = {
461395,
464810,
},
["[DNT][DNT] Sad Face Aura"] = {
461398,
},
["[DNT] UI Event Toast"] = {
461399,
461400,
461410,
461411,
461412,
461413,
461414,
461415,
461416,
1215264,
1215293,
1215294,
1215295,
1215296,
1215297,
1215298,
1215299,
1215300,
1215301,
1215302,
1215303,
},
["Nova Collassante"] = {
461401,
},
["Campaign [DNT]"] = {
461417,
},
["[DNT] Bounty Rumor - Completion"] = {
461418,
},
["[DNT] Bounty Rumor - Accept"] = {
461419,
},
["[DNT] Espionage Rumor - Accept"] = {
461420,
},
["[DNT] Espionage Rumor - Completion"] = {
461421,
},
["[DNT] Disruption Rumor - Accept"] = {
461422,
},
["[DNT] Disruption Rumor - Completion"] = {
461423,
},
["Convoy Conversation Timer [DNT]"] = {
461427,
},
["Quest Convo Push [DNT]"] = {
461428,
},
["Stagshell Pheromones - Triggered [DNT]"] = {
461429,
},
["Flyer Pheromone - Triggered [DNT]"] = {
461430,
},
["Opuscolo Anti-Gallywix"] = {
461431,
},
["(DNT) Items Placed Kill Credit"] = {
461435,
},
["Parla con Roditutto"] = {
461436,
},
["Liberazione Cera"] = {
461440,
},
["Debug Vehicle Power [DNT]"] = {
461441,
},
["Create Pamphlet [DNT]"] = {
461445,
},
["Lettura Opuscolo"] = {
461448,
466422,
},
["(DNT) Toss Spanner Credit"] = {
461449,
},
["(DNT) Toss Bolts Credit"] = {
461450,
},
["Pezzetto di Rubino"] = {
461451,
},
["(DNT) Carry Kaja Credit"] = {
461452,
},
["Globi Risonanti"] = {
461453,
},
["Speed Bonus [DNT]"] = {
461455,
},
["Ricostruzione d'Energia"] = {
461457,
},
["Calore Crescente"] = {
461460,
},
["Oggetto Acquistato"] = {
461462,
},
["Conditioned Kneel [DNT]"] = {
461468,
},
["Fuga Esplosiva"] = {
461472,
461473,
},
["Spazzatura Rotolante"] = {
461479,
461536,
464733,
465344,
465434,
465621,
465622,
465623,
465624,
465625,
465742,
465744,
465745,
465746,
465840,
465842,
467736,
1217684,
1217686,
1218325,
1218326,
1218327,
},
["Preghiera di Nola"] = {
461481,
},
["[DNT] Nola's Last Wish"] = {
461483,
},
["Veleni Coltivati"] = {
461487,
461492,
461501,
461504,
461507,
461950,
},
["Spore di Diminutivo"] = {
461488,
},
["Raccolta Bomba"] = {
461494,
},
["Raccolta Segnalatore della Mano di Gob"] = {
461495,
},
["Raccolta Bobina Elettromagnetica"] = {
461497,
},
["Flame [DNT]"] = {
461509,
},
["Mushroom Visual [DNT]"] = {
461514,
},
["Nube Statica"] = {
461515,
},
["Water Visual [DNT]"] = {
461527,
},
["Visto!"] = {
461539,
},
["Pila di Spazzatura"] = {
461545,
464850,
464859,
},
["Rimozione Armamento"] = {
461547,
},
["[DNT] Entry Sound"] = {
461548,
},
["Altra Spazzatura"] = {
461549,
},
["[DNT][DNT] Detect Sad Face Aura"] = {
461550,
},
["Costume da Alexstrasza"] = {
461556,
},
["Accogli la Speranza"] = {
461557,
},
["Credi che Abbia il Vigore di Una Vera Leader?"] = {
461558,
},
["Non lo Vedi?"] = {
461560,
},
["Costume da Sylvanas"] = {
461561,
},
["Comodo"] = {
461562,
},
["Metteremo in Ginocchio l'Alleanza"] = {
461563,
},
["Alyx Zone [DNT]"] = {
461568,
},
["[DNT] Achievement Dummy"] = {
461573,
},
["Frantumazione Melmosa"] = {
461577,
461842,
461923,
461989,
},
["Controllo Traffico Aereo Nerubiano"] = {
461583,
},
["Dono dei Tellurici"] = {
461584,
461589,
},
["Corpse Catcher Teleport [DNT]"] = {
461585,
},
["Corpse Catcher Trigger [DNT]"] = {
461586,
},
["Ah, Eccoti Qui"] = {
461592,
},
["Colpisco Sempre il Mio Bersaglio"] = {
461593,
},
["Mix Noggenfogger Deluxe Convo [DNT]"] = {
461595,
},
["Avete Avuto l'Occasione per Arrendervi"] = {
461597,
},
["So Cosa Dobbiamo Fare"] = {
461599,
},
["Completamento Catalogatore"] = {
461603,
461609,
461610,
461611,
465617,
465618,
465619,
465620,
},
["Kill Credit - Basalteous"] = {
461612,
},
["Battaglia Dura"] = {
461639,
},
["(DNT) Summon Jazz Mokkitz"] = {
461732,
},
["[DNT] Despawn Enzo"] = {
461745,
},
["Bacchetta a Mitraglia"] = {
461757,
461759,
461774,
},
["R.P.G.G."] = {
461780,
461790,
461792,
461793,
1216038,
1216039,
1216040,
},
["Jump! (DNT)"] = {
461786,
},
["Reazione Letale"] = {
461788,
},
["[DNT][DNT] Fear Face Aura"] = {
461794,
},
["[DNT][DNT] Mad Face Aura"] = {
461795,
},
["Glifo del Terrore"] = {
461799,
461831,
461834,
461846,
},
["Riduzione!"] = {
461800,
463881,
466065,
1249009,
},
["[DNT][DNT] Detect Mad Face Aura"] = {
461802,
},
["[DNT][DNT] Detect Fear Face Aura"] = {
461803,
},
["[DNT][DNT] Need Item Aura"] = {
461804,
},
["[DNT][DNT] Detect Need Item Aura"] = {
461806,
},
["(DNT) Instakill T0"] = {
461811,
},
["Invio Segnali"] = {
461816,
},
["Nutrimento di Granstrippo Deluxe"] = {
461823,
},
["Controllo Bomba Ragnatela"] = {
461832,
},
["(DNT) De-Summon QG Jazz"] = {
461835,
},
["[DNT] Whispers of Xal'atath"] = {
461837,
},
["Stordimento Fasico"] = {
461838,
464121,
},
["Trigger Stun [DNT]"] = {
461840,
},
["[DNT]Xal'atath Keystone Start"] = {
461847,
},
["Attività Settimanale"] = {
461848,
1239744,
},
["Tradimento di Xal'atath"] = {
461852,
},
["Patto di Xal'atath"] = {
461870,
},
["[DNT] Summon Ooze"] = {
461871,
},
["Trasfusione Colante"] = {
461876,
},
["Assalto d'Ascia"] = {
461882,
},
["Dardo di Fuoco!"] = {
461883,
461912,
},
["Presidio della Balista"] = {
461887,
},
["Forgiare un Patto"] = {
461898,
},
["Credit Validation [DNT]"] = {
461901,
462651,
},
["Adombramento"] = {
461908,
},
["[DNT]Xal'atath Timer Failed"] = {
461909,
},
["Richiamo del Dardo Caustico"] = {
461915,
},
["Patto di Xal'atath: Ascendente"] = {
461916,
461918,
461930,
461935,
461936,
1272893,
},
["[DNT]Xal'Atath Dissolve In"] = {
461952,
461987,
},
["Richiamo del Dardo di Scheggia Gelida"] = {
461954,
},
["Richiamo del Dardo Uncinato"] = {
461955,
},
["Dardo Caustico"] = {
461963,
461964,
462002,
462024,
471178,
},
["[DNT] 11.0 Raid - Sound Squisher"] = {
461965,
471295,
},
["Costume Accurato"] = {
461967,
},
["Annullamento Dissolvenza +/- (Fino alla Cancellazione)"] = {
461969,
},
["[DNT]Xal'Atath Dissolve Out"] = {
461979,
461988,
},
["Contratto della Brigata"] = {
461991,
},
["[DNT] Hardhead Mole Defeated Cosmetic"] = {
461995,
},
["[DNT][DNT] You've Got Mail Aura"] = {
461996,
},
["[DNT][DNT] Detect You've Got Mail Aura"] = {
461997,
},
["[DNT] Jetpack Flames"] = {
462000,
},
["Scintilla dei Retaggi"] = {
462005,
},
["Dardo di Scheggia Gelida"] = {
462006,
462016,
462025,
471179,
},
["[DNT][DNT] Remove Mail Aura"] = {
462013,
},
["Dardo Uncinato"] = {
462017,
462018,
462026,
471180,
},
["(DNT) Weaken Enemy Spell Override"] = {
462019,
},
["Sussurro di Azj-Kahet"] = {
462028,
462029,
},
["Trappola Implosiva"] = {
462031,
462032,
462033,
},
["Spedizione"] = {
462046,
1242420,
},
["Cosmetic Zaps [DNT]"] = {
462047,
},
["Ciottolo dei Foscamarea"] = {
462051,
462060,
},
["Roccia Felice"] = {
462052,
},
["Kill Credit: Queen Ansurek"] = {
462054,
},
["Candela Solare"] = {
462056,
462057,
},
["Cavaliere della Morte Sangue"] = {
462061,
1256916,
},
["Cavaliere della Morte Gelo"] = {
462063,
1256915,
},
["Cavaliere della Morte Empietà"] = {
462064,
1256918,
},
["Cacciatore di Demoni Rovina"] = {
462066,
1256955,
},
["Cacciatore di Demoni Vendetta"] = {
462067,
1256959,
},
["Druido Equilibrio"] = {
462068,
1256996,
},
["Druido Aggressore Ferino"] = {
462070,
1256992,
},
["Druido Guardiano Ferino"] = {
462071,
1256993,
},
["Druido Rigenerazione"] = {
462073,
1256995,
},
["Evocatore Devastazione"] = {
462076,
1256943,
1286123,
},
["Evocatore Conservazione"] = {
462078,
1256944,
},
["Cacciatore Affinità Animale"] = {
462079,
1256939,
},
["Cacciatore Precisione di Tiro"] = {
462081,
1256940,
},
["Cacciatore Sopravvivenza"] = {
462082,
1256941,
},
["Mago Fuoco"] = {
462085,
1256911,
},
["Mago Gelo"] = {
462086,
1256913,
1285457,
},
["Monaco Mastro Birraio"] = {
462087,
1256978,
1258153,
},
["Monaco Impeto"] = {
462091,
1222923,
1258122,
},
["Paladino Protezione"] = {
462095,
1256936,
1305063,
},
["Paladino Castigo"] = {
462096,
1258011,
},
["Sacerdote Disciplina"] = {
462098,
1256903,
},
["Sacerdote Sacro"] = {
462099,
1238052,
},
["Sacerdote Ombra"] = {
462101,
1256905,
},
["Ladro Assassinio"] = {
462102,
1256950,
},
["Ladro Scaltrezza"] = {
462105,
1256946,
},
["Sciamano Elementale"] = {
462107,
1231772,
},
["Sciamano Potenziamento"] = {
462108,
1214207,
},
["Sciamano Rigenerazione"] = {
462110,
1256945,
},
["Stregone Afflizione"] = {
462111,
1256906,
},
["Stregone Demonologia"] = {
462113,
1256907,
},
["Stregone Distruzione"] = {
462114,
1256908,
},
["Guerriero Armi"] = {
462115,
1256919,
},
["Guerriero Furia"] = {
462117,
1257520,
},
["Guerriero Protezione"] = {
462119,
1256935,
1258163,
},
["Candela Brucia-Insetti"] = {
462120,
462124,
},
["Coltura di Micofiori Ribollenti"] = {
462121,
},
["Polvere di Petalo"] = {
462122,
},
["Luce Soffusa"] = {
462129,
},
["Rumore"] = {
462130,
},
["Canalizzazione Inginocchiamento"] = {
462133,
},
["Mappa d'Esplorazione delle Isole dei Draghi"] = {
462136,
},
["Eliminazione (Colpo di Grazia)"] = {
462140,
462239,
462240,
},
["Esca per Lampiridi"] = {
462145,
},
["Flusso di Energia"] = {
462147,
},
["Affinamento del Movimento"] = {
462152,
},
["Uso Pietra della Salute"] = {
462156,
},
["Grant Healthstone [DNT]"] = {
462157,
},
["Aspetto Terribile"] = {
462158,
462159,
},
["Roccia Sporca"] = {
462169,
},
["Evocazione: Ordinato"] = {
462170,
},
["[DNT] Cover Summon Ordained"] = {
462171,
},
["Miglior Amico"] = {
462172,
462173,
},
["Specialità di Sushi Abbondante"] = {
462211,
},
["Banchetto del Giorno Divino Abbondante"] = {
462212,
},
["Banchetto della Mascherata di Mezzanotte Abbondante"] = {
462213,
},
["Ombrofuoco Ardente"] = {
462216,
462219,
462220,
},
["[DNT][DNT] Happy Face Aura"] = {
462217,
},
["[DNT][DNT] Detect Happy Face Aura"] = {
462218,
},
["Sputi Corrosivi"] = {
462231,
462232,
462233,
1240565,
1240566,
1240567,
},
["Sventramento (Colpo di Grazia)"] = {
462241,
462242,
462243,
462244,
462247,
462248,
},
["Trasporto del Dardo Caustico"] = {
462269,
},
["Trasporto del Dardo di Scheggia Gelida"] = {
462270,
},
["Trasporto del Dardo Uncinato"] = {
462271,
},
["[DNT] Gun"] = {
462284,
},
["Corpse Phase Viewer Aura [DNT]"] = {
462288,
},
["Corpse Phase Enabler Aura [DNT]"] = {
462290,
},
["[DNT][DNT] Needs Information Aura"] = {
462291,
},
["[DNT][DNT] Detect Needs Information Aura"] = {
462292,
},
["Trigger Phase Trap"] = {
462296,
462297,
462298,
462304,
},
["Immagini Speculari di Kalecgos"] = {
462300,
},
["[DNT]Place Retainer - Dog"] = {
462301,
},
["[DNT][DNT] 95.0 - Housing - Summon Dog Aura (RPS)"] = {
462303,
},
["Immanifesto"] = {
462306,
},
["Veggenza dei Sopravvissuti"] = {
462313,
},
["Arachnophobia Confirmation [DNT]"] = {
462315,
},
["Cristallizzazione Ignea"] = {
462320,
462326,
462328,
462329,
462330,
},
["Flusso Ridotto"] = {
462336,
},
["Corrente Ridotta"] = {
462338,
},
["[DNT] Finale Client Scene - will watch cutscene kill credit"] = {
462339,
},
["Cerchio di Cyrce"] = {
462342,
468666,
1215495,
1281243,
},
["Ambush! (DNT)"] = {
462343,
},
["Magma Vivente"] = {
462346,
462348,
469762,
469764,
},
["Bomba a Catena"] = {
462347,
462436,
462437,
462451,
},
["Fornitura Calderone Forgiato nel Cristallo"] = {
462350,
},
["Magma Torbido"] = {
462351,
462352,
},
["Resistenza Elementale"] = {
462368,
462568,
},
["Trappola di Fase"] = {
462382,
1246577,
1246724,
},
["Recupero Sfarzosità dei Nerub'ar"] = {
462389,
462390,
},
["[DNT] Kill Credit - Progress Bar"] = {
462406,
464959,
465103,
465257,
},
["Pozione della Comprensione dei Ratti"] = {
462407,
},
["Rune Antiche"] = {
462413,
462414,
462417,
},
["[DNT] Thoughtful Pursuits - Give Crystal Ocular Lenses"] = {
462420,
},
["[DNT]Q01 Proxy Convo"] = {
462421,
},
["[DNT]Q01 Accept Convo & Event Push"] = {
462427,
},
["[DNT] Gain Renown Rank"] = {
462431,
},
["Seahorn Credit [DNT]"] = {
462432,
462433,
},
["Primo Ascendente"] = {
462440,
},
["Cassa di Rifornimenti dei Ratti di Sentina"] = {
462442,
},
["Preminenza"] = {
462443,
},
["[DNT] Cancel Prismatic Codex"] = {
462444,
},
["[DNT] Thoughtful Pursuits - Give Thought Calculating Apparatus"] = {
462446,
},
["[DNT]Despawn self"] = {
462447,
},
["[DNT] Thoughtful Pursuits - Give Downy Helmet Liner"] = {
462448,
},
["RestartQuest [DNT]"] = {
462452,
},
["Protezione Reattiva"] = {
462454,
462477,
462479,
},
["[DNT] Earthen Metal Bar Cosmetic Aura"] = {
462456,
},
["[DNT]Q04 Copters Destroyed"] = {
462458,
},
["Imprenditori S.p.A."] = {
462465,
464720,
},
["[DNT] General - Level 5 Unlock"] = {
462466,
},
["[DNT] General - Level 6 Unlock"] = {
462468,
},
["[DNT] General - Level 7 Unlock"] = {
462470,
},
["[DNT] General - Level 8 Unlock"] = {
462471,
},
["[DNT] Vizier - Level 5 Unlock"] = {
462473,
},
["[DNT] Vizier - Level 6 Unlock"] = {
462474,
},
["[DNT] Vizier - Level 7 Unlock"] = {
462475,
},
["[DNT] Vizier - Level 8 Unlock"] = {
462476,
},
["Benatauk Zone [DNT]"] = {
462483,
},
["Nerubian Flyers Scene Static (DNT)"] = {
462487,
},
["[DNT] Weaver - Level 5 Unlock"] = {
462490,
},
["[DNT] Weaver - Level 6 Unlock"] = {
462491,
},
["[DNT] Weaver - Level 7 Unlock"] = {
462492,
},
["[DNT] Weaver - Level 8 Unlock"] = {
462493,
},
["[DNT] Ready to Interact"] = {
462496,
},
["Dono di Rubino"] = {
462499,
},
["Energia di Ferro Infusa"] = {
462500,
},
["[DNT] Summon Inventor"] = {
462502,
},
["[DNT] Maintain Summon Inventor"] = {
462503,
},
["[DNT] Cancel Summon Inventor"] = {
462507,
},
["Preghiera Oscura"] = {
462508,
462510,
462511,
462640,
462663,
464291,
472235,
},
["[DNT][DNT] Hearts"] = {
462512,
},
["Ululato del Branco"] = {
462515,
},
["Cancel Rats Transform [DNT]"] = {
462524,
},
["Citrino della Regina della Guerra Ruggente"] = {
462526,
462964,
469397,
},
["Citrino del Leviatano dei Fondali"] = {
462527,
462963,
468990,
},
["Citrino del Capobarca Leggendario"] = {
462528,
462962,
},
["Citrino Consacrato del Marinaio"] = {
462530,
462960,
},
["Citrino Bardico del Vecchio Lupo di Mare"] = {
462531,
462959,
},
["Citrino del Sarto della Tempesta"] = {
462532,
462958,
468422,
},
["Citrino Runico del Cantavento"] = {
462534,
465963,
},
["Citrino Runico del Varcabissi"] = {
462535,
465962,
},
["Citrino Runico dell'Araldo della Tempesta"] = {
462536,
465961,
},
["Citrino del Sovrintendente Sottomarino"] = {
462538,
462953,
},
["Citrino del Marinaio della Burrasca"] = {
462539,
462952,
},
["Citrino Crepitante degli Spaccatuono"] = {
462540,
462951,
},
["Perforazione Cosmica"] = {
462541,
462552,
462554,
462558,
462562,
462578,
462579,
},
["Sparizione Non in Combattimento"] = {
462544,
},
["[DNT] Can Start Q05 Conversation"] = {
462550,
},
["Dardi Caustici"] = {
462551,
},
["[DNT] Start Q05 Conversation"] = {
462557,
},
["11.1 - LS03 - Ping Humphrey for Rat Transform Conv [DNT]"] = {
462559,
},
["Ricaduta Cosmica"] = {
462564,
462566,
462567,
},
["[DNT] High Hollows NPC Convo Proximity"] = {
462571,
},
["Portale: Alture del Crepuscolo"] = {
462573,
1244524,
},
["11.1 - LS03 - Ping Alley Rat for Gossip Response [DNT]"] = {
462574,
},
["[DNT]Q06 Proxy Convo"] = {
462575,
},
["Occhiali Aracnofili"] = {
462576,
},
["Acqua Bianca"] = {
462587,
},
["Scala 80%"] = {
462591,
},
["Scala 60%"] = {
462592,
},
["Pre-Esperto Minadoro"] = {
462595,
},
["[DNT] In RP Combat"] = {
462597,
},
["WA2HIdle Rompibile"] = {
462601,
},
["Scala 20%"] = {
462602,
},
["[DNT] Arena Leash Trigger"] = {
462604,
},
["11.1 - LS03 - Ping Objective Rat for Quest Complete [DNT]"] = {
462606,
},
["Dardi Uncinati"] = {
462607,
},
["Dardi di Scheggia Gelida"] = {
462608,
},
["[DNT] Generic Dummy: Show Quest Item in Quest Frame"] = {
462610,
471084,
},
["Qualcosa Puzza!"] = {
462612,
},
["Signal Flare Cosmetic"] = {
462616,
},
["Fuoriii!"] = {
462624,
},
["Attraverso il Portale"] = {
462625,
462731,
},
["Reduce Size - Cosmetic - Kevin Is Hungry"] = {
462626,
},
["Fumetto di Chat GdR su Moira (MMD)"] = {
462629,
},
["Panino su un Bastone"] = {
462641,
},
["Avvolto nell'Oscurità"] = {
462642,
462646,
463441,
463443,
},
["[DNT] Arena Leash Cosmetics"] = {
462645,
},
["[DNT] Dummy Cosmetic Aura (KGR)"] = {
462648,
471261,
},
["Vincolamento del Vuoto"] = {
462661,
},
["[DNT]Shield"] = {
462662,
1279221,
},
["[DNT]Despawn Explosion"] = {
462669,
},
["Patto di Xal'atath: Vincolato dal Vuoto"] = {
462670,
462671,
462828,
463409,
463410,
1263417,
1263419,
1263422,
1272895,
},
["Presa di Cera"] = {
462672,
462676,
},
["Aqua Beam [DNT]"] = {
462680,
},
["Cristallo dell'Oblio"] = {
462681,
463693,
463703,
463704,
463705,
463770,
464002,
465532,
474316,
474324,
},
["Richiamo di Miccetta"] = {
462682,
462683,
},
["Disoriented (DNT)"] = {
462688,
},
["Esplosione Spontanea"] = {
462690,
462706,
},
["Comunione con Azeroth"] = {
462694,
462702,
463302,
},
["[DNT] Applying Honey Salve - Sound"] = {
462703,
},
["Miccetta Fuori"] = {
462705,
},
["Vena di Cera Ricca"] = {
462732,
462738,
462749,
462751,
},
["Miccetta"] = {
462733,
},
["Assalti Infusi di Sangue"] = {
462735,
},
["Ferita del Sangue Nero"] = {
462737,
},
["(DNT) Complete Objectives, Clear Portals"] = {
462740,
},
["Protezione di Tuonassalto"] = {
462742,
462757,
462760,
},
["Sciame di Skardyn"] = {
462743,
},
["Alice Grillspark Name [DNT]"] = {
462745,
},
["Furia di Frequenza"] = {
462747,
},
["Pietra e Roccia"] = {
462756,
462809,
462924,
},
["Freddo Avvolgente"] = {
462762,
1258862,
},
["Tempesta di Neve Artica"] = {
462764,
462765,
462767,
},
["Fumetto di Chat GdR su Moira (MMC)"] = {
462766,
},
["Prova della Luce Bruciante"] = {
462768,
462783,
},
["Fumetto di Chat GdR su Magni (MDH)"] = {
462769,
},
["Raggio di Sorveglianza"] = {
462770,
462771,
462776,
},
["Torretta Difensiva Malfunzionante"] = {
462772,
462782,
462786,
462794,
462795,
},
["Note Read Credit"] = {
462773,
},
["Lettura..."] = {
462774,
},
["Targeting Trigger (DNT)"] = {
462775,
462777,
462789,
1232063,
},
["Incidente con Fuga"] = {
462784,
462797,
1213890,
1219716,
},
["Aria Ascendente"] = {
462791,
},
["Infusioni Potenziate"] = {
462796,
},
["Send Event (DNT)"] = {
462798,
1236997,
1240346,
},
["Dissoluzione Metamorfosi"] = {
462801,
},
["Create Kaja Can [DNT]"] = {
462805,
},
["Supremazia del Visir"] = {
462806,
},
["Prodigio della Tessitrice"] = {
462810,
},
["[DNT] Quiet Suicide"] = {
462812,
1232041,
},
["[DNT] Player Detection"] = {
462819,
1217757,
},
["Baluardo del Generale"] = {
462821,
462823,
},
["Carapace Incrinato"] = {
462822,
1279516,
1280275,
},
["Breakable WAGuardStand 02"] = {
462825,
},
["0.x.x - Quest - Template - Uproot Interact (Copy Me) [DNT]"] = {
462829,
},
["Scudo del Signore del Fuoco"] = {
462836,
},
["Cosmetic - WABound02 (With Shackles) Breakable"] = {
462837,
},
["Fusione degli Elementi"] = {
462840,
},
["Barriera della Madre della Stirpe"] = {
462842,
},
["Barricata del Re dei Lich"] = {
462849,
},
["Furia del Cielo"] = {
462854,
465660,
465661,
},
["Colpo di Piatto"] = {
462859,
},
["Unità Elementale"] = {
462866,
},
["Elementi Eterni"] = {
462867,
},
["Scrigni della Regina"] = {
462874,
},
["Abandon Titan Contaiment [DNT]"] = {
462876,
},
["Evocazione: Crog il Bello"] = {
462878,
},
["Crog il Bello"] = {
462880,
},
["Intrappolamento Arcano"] = {
462884,
1231799,
},
["Cemetery Override (DNT)"] = {
462886,
},
["[DNT] Arcane Dome"] = {
462888,
1273122,
},
["[DNT] Idol Active But Mounted"] = {
462889,
},
["Creazione Guarnigione - Manufatto, Alleanza"] = {
462919,
},
["Creazione Guarnigione - Manufatto, Orda"] = {
462920,
},
["[DNT] Medpack"] = {
462930,
},
["Lancio Kit Medico"] = {
462931,
},
["Aracnoplasmatura"] = {
462934,
},
["Manutenzione di Routine"] = {
462936,
462938,
},
["Nastro l'Innocente"] = {
462942,
},
["[DNT] Area Triggers"] = {
462945,
1267071,
},
["[DNT] Run Detection"] = {
462946,
},
["Melma di Bael'gar"] = {
462966,
462967,
},
["Cuore Fuso"] = {
462968,
463115,
463130,
463149,
},
["Frantuma"] = {
462972,
462973,
},
["Assalto Gigante"] = {
462974,
466824,
},
["Elementale Minore della Tempesta Primordiale"] = {
462990,
},
["Elementale Minore del Fuoco Primordiale"] = {
462991,
},
["Elementale Minore del Fuoco"] = {
462992,
},
["Elementale Minore della Tempesta"] = {
462993,
},
["Infusione di Sangue Nero"] = {
462998,
},
["Vena Madre di Cera"] = {
463015,
463016,
463017,
463018,
463019,
463020,
463023,
},
["Ricompensa Normale Già Ottenuta"] = {
463021,
},
["Grrloc Immane"] = {
463025,
},
["Kill Credit to Party [DNT]"] = {
463046,
},
["Kill Credit to Self [DNT]"] = {
463047,
},
["Contusione Roboante"] = {
463052,
},
["Granata con Schegge d'Acciaio"] = {
463055,
},
["Ghigno Sanguinario"] = {
463058,
463061,
464996,
},
["Potenziamento Entropico"] = {
463062,
},
["Leale"] = {
463070,
},
["[DNT] You've done it now"] = {
463072,
},
["Granuli dell'Anima del Mondo"] = {
463076,
463089,
},
["Parrlok"] = {
463079,
},
["[DNT] Form Bounds Trigger"] = {
463091,
},
["[DNT] Applying Elemental Salve - Sound"] = {
463097,
},
["[DNT] Find Friend"] = {
463106,
463107,
},
["Coda di Lancio: Reliquia di Uldum"] = {
463114,
},
["Tempesta di Fiammafredda"] = {
463133,
},
["Meadery Transition [DNT]"] = {
463147,
},
["Gommy"] = {
463148,
},
["Coda di Lancio: Uovo Epico di Brann"] = {
463151,
},
["Rottura Guinzaglio"] = {
463153,
},
["Scavo dei Kaheti"] = {
463166,
},
["A Galla"] = {
463167,
1217135,
},
["Dinamite Maneggevole III"] = {
463169,
469796,
},
["Mana Bomb Channel - Scroll  (DNT)"] = {
463172,
},
["[DNT] Artifact Fragments Found"] = {
463174,
},
["(DNT) Mana Bomb Puzzle Solved"] = {
463180,
},
["Bombardamento di Massa"] = {
463184,
463185,
},
["[DNT] Attempt Dig"] = {
463187,
},
["[DNT] See"] = {
463188,
},
["[DNT] Dig"] = {
463189,
},
["Coda di Lancio: Olio per Armi Antiche"] = {
463197,
},
["Protettore delle Nebbie"] = {
463208,
},
["Max A fx Test - Defile"] = {
463211,
},
["Spoglie della Spedizione"] = {
463212,
463213,
},
["Rottura Scudo"] = {
463216,
463222,
},
["Sferzata d'Animum"] = {
463217,
},
["Abandon Vehicle and Return [DNT]"] = {
463226,
},
["Scheggiato"] = {
463227,
1241149,
},
["Coda di Lancio: Imbracatura da Battaglia di Grifadin"] = {
463234,
},
["(DNT) Kill credit: Artifacts Destroyed"] = {
463235,
},
["Protezione della Nebbia"] = {
463236,
463256,
463257,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Player Detected - INSIDE BAY 2. PING BACK TO VEHICLE"] = {
463237,
},
["Inside Bay - Teleport and Screen Effect [DNT]"] = {
463238,
},
["Inside Bay - Teleport to Pipe 1 [DNT]"] = {
463239,
},
["Agilità Maggiore CDR"] = {
463240,
463241,
},
["Fremibot 9000"] = {
463242,
},
["Potenziamento di Vapore"] = {
463243,
463246,
},
["Gelibot 9000"] = {
463251,
},
["Aiuto Orweyna"] = {
463259,
463260,
463279,
463280,
463281,
463282,
463283,
463284,
463421,
1219529,
},
["Play Video [DNT]"] = {
463263,
474079,
},
["[DNT] Reward Credit: Wave 5"] = {
463264,
},
["[DNT] Reward Credit: Wave 10"] = {
463266,
},
["[DNT] Reward Credit: Wave 15"] = {
463267,
},
["[DNT] Reward Credit: Wave 20"] = {
463268,
},
["Sblocco Patti"] = {
463271,
},
["Nature Cosmetic [DNT]"] = {
463277,
},
["[DNT] Terrors of Old Bronze Shader"] = {
463286,
},
["[DNT] Pre-Event Cosmetic Visuals (Boss)"] = {
463287,
},
["[DNT] Kel'Thuzad Spawn In"] = {
463288,
},
["[DNT] Chromie Cast Cosmetic"] = {
463289,
},
["[DNT] No Fall Damage"] = {
463290,
1237185,
},
["[DNT] Collect Projection"] = {
463291,
463292,
},
["[DNT] Player Choice"] = {
463296,
1225212,
},
["[DNT] Complete Quest"] = {
463305,
463306,
463309,
},
["[DNT] Weave-Rat Cache Complete"] = {
463314,
},
["Shutdown Personal Phase"] = {
463319,
},
["Orweyna Roots Spell Maintain [DNT]"] = {
463321,
463337,
},
["[DNT] Grant Talent"] = {
463326,
},
["Vitalità Dubbia"] = {
463329,
},
["Rituale di Orweyna"] = {
463333,
463340,
},
["Abilità: Bozzolo Intrecciato"] = {
463343,
},
["Voci della Città"] = {
463344,
463372,
463385,
},
["Feromoni: Alte Fosse"] = {
463345,
463386,
},
["Tesori: Casse delle Tessispie"] = {
463346,
},
["[DNT]Cancel Orweyna Summon Aura"] = {
463347,
},
["Richiesta della Tessitrice"] = {
463348,
},
["Notorietà Conveniente"] = {
463349,
463378,
463390,
},
["Obiettivo IA Trovato"] = {
463350,
},
["Beneficio Mondiale: Prodigio della Tessitrice"] = {
463354,
},
["Eredità della Tessitrice"] = {
463355,
},
["Cavalcatura: Strisciafondo della Vedova"] = {
463358,
},
["Titolo: Cantaseta"] = {
463359,
},
["Filo Reciso della Maestra delle Spie"] = {
463360,
463493,
},
["Beneficio Mondiale: Tutela della Tessitrice"] = {
463361,
},
["[DNT] Create Trait Config"] = {
463363,
463566,
463567,
1278802,
1279717,
1279726,
1284177,
1291789,
},
["Pozione delle Forti Emozioni"] = {
463364,
},
["Pozione della Verità"] = {
463368,
},
["Rasha'nan"] = {
463369,
463398,
},
["Indicatore di Prova"] = {
463370,
},
["Abilità: Ordigno Pesante"] = {
463371,
},
["Feromoni: Grovigli"] = {
463374,
},
["Tesori: Memoriali Dimenticati"] = {
463375,
},
["Ordine del Generale"] = {
463376,
},
["Beneficio Mondiale: Falange del Generale"] = {
463377,
},
["Beneficio Mondiale: Baluardo del Generale"] = {
463379,
},
["Convinzione del Generale"] = {
463380,
},
["Cavalcatura: Strisciafondo del Retaggio"] = {
463381,
},
["Titolo: Anub"] = {
463382,
},
["Filo Reciso del Signore delle Cripte"] = {
463383,
463497,
},
["Abilità: Mistura Instabile"] = {
463384,
},
["Tesori: Scavi dei Kaheti"] = {
463387,
},
["Supplica del Visir"] = {
463388,
},
["Beneficio Mondiale: Furbizia del Visir"] = {
463389,
},
["Beneficio Mondiale: Supremazia del Visir"] = {
463391,
},
["La volontà del Visir"] = {
463392,
},
["Cavalcatura: Strisciafondo della Corte Reale"] = {
463393,
},
["Titolo: La mano del Visir"] = {
463394,
},
["Filo Reciso dell'Esecutore"] = {
463395,
463498,
},
["[DNT] Zone Aura: Data Clean Up"] = {
463401,
468567,
1217006,
},
["Rianimatore Roccioso"] = {
463405,
463623,
463947,
474679,
1216891,
1216896,
},
["Infusione di Ghiaccio"] = {
463408,
},
["Cosmetic - Teleport - Bomb (Bigger)"] = {
463411,
},
["Globo Gelido"] = {
463418,
463419,
463420,
},
["Scimmia Cattiva"] = {
463427,
463431,
464124,
},
["[DNT] Confirmation"] = {
463450,
463451,
463452,
463453,
463454,
},
["Enrage Countdown Hidden Aura [DNT]"] = {
463456,
},
["11.1 - LS03 - Ping Alice the Rat for Non Rat Gossip Response [DNT]"] = {
463458,
},
["Apice dell'Entropia"] = {
463459,
},
["Has Aura 01 - Crystal (DNT)"] = {
463460,
},
["Vulnerabilità Entropica"] = {
463461,
},
["Cancel Aura - 01 - Crystals (DNT)"] = {
463463,
},
["Vulnerabilità Sismica"] = {
463464,
},
["[DNT] Flag quest"] = {
463467,
},
["[DNT] Fog Cave Teleport Safety"] = {
463468,
},
["Evocazione: Geyser di Fiamme"] = {
463470,
463486,
463515,
},
["Fiammella Morente"] = {
463472,
},
["[DNT] Dodge"] = {
463474,
},
["Has Aura 02 - Necklace (DNT)"] = {
463476,
},
["[DNT][DNT] Remove Beans from Inventory"] = {
463477,
},
["Has Aura 03 - Notes (DNT)"] = {
463478,
},
["Cancel Aura - 02 - Necklace (DNT)"] = {
463479,
},
["Cancel Aura - 03 - Notes (DNT)"] = {
463480,
},
["Pietra del Ritorno del Filo Famigerato"] = {
463481,
},
["Cappello Souvenir del Marinaio"] = {
463483,
},
["[DNT] Gray Exclamation"] = {
463485,
},
["Cancel Aura - All Props (DNT)"] = {
463494,
},
["Vento Ustionante"] = {
463495,
463501,
463505,
463644,
463977,
},
["Soglia della Visuale"] = {
463508,
},
["Tavolo da Lavoro dell'Antro della Tessitrice"] = {
463509,
463510,
},
["[DNT] Button"] = {
463511,
},
["Mappa delle Voci"] = {
463513,
},
["Mucchio di Mappe delle Voci"] = {
463514,
},
["Mappa del Tesoro del Patto"] = {
463516,
},
["Mucchio di Mappe del Tesoro"] = {
463517,
},
["[DNT] Flavor - Holding Ingot"] = {
463521,
},
["Benedizione Prismatica"] = {
463525,
},
["Benedizione di Rubino"] = {
463526,
463528,
},
["[DNT] Earthen Pitchfork Shoveling"] = {
463527,
},
["[DNT] Flavor - Holding Gem"] = {
463530,
},
["Flex! [DNT]"] = {
463532,
},
["Esibizione!"] = {
463533,
},
["Benedizione d'Ossidiana"] = {
463534,
},
["[DNT] Inspect Gem"] = {
463535,
},
["[DNT] Incorrect"] = {
463538,
463727,
},
["[DNT] Alarm Visual"] = {
463540,
},
["Benedizione di Smeraldo"] = {
463541,
463542,
},
["[DNT]Kordac Energy"] = {
463544,
},
["Benedizione Azzurra"] = {
463545,
},
["Interferenza Arcana"] = {
463547,
},
["1"] = {
463549,
463551,
},
["<DNT> Flag Tracking Quest"] = {
463559,
1243964,
1277864,
1277865,
1277866,
1277867,
},
["[DNT] Update Name"] = {
463575,
},
["Mostra Barra dell'Esperienza"] = {
463583,
},
["Health Balancer [DNT]"] = {
463601,
},
["Veleno Coalescente"] = {
463602,
463603,
},
["[DNT] UI Dummy Spell"] = {
463614,
},
["Caffè"] = {
463616,
},
["Tesoro della Tessitrice"] = {
463619,
},
["Evocazione: Ciottoli Irrequieti"] = {
463630,
},
["Delete Items (DNT)"] = {
463635,
463636,
},
["Immunità al Vapore"] = {
463637,
},
["Rinascita Elementale"] = {
463642,
},
["Abbattimento Statua Vistosa"] = {
463646,
1213781,
1224128,
},
["Void Stealth [DNT]"] = {
463647,
},
["Statue Kill Credit [DNT]"] = {
463648,
},
["Dummy Ping - Current Target [DNT]"] = {
463650,
1217465,
},
["AICast - Current Target [DNT]"] = {
463651,
1217466,
},
["[DNT] Coward Trigger"] = {
463653,
},
["Summon Hot Air Balloon [DNT]"] = {
463654,
1217467,
},
["Summon Aysa [DNT]"] = {
463655,
1217488,
},
["[DNT] Flag"] = {
463656,
464263,
464264,
464265,
464266,
1269781,
1282290,
1302814,
1302828,
1302855,
},
["[DNT] Unflag"] = {
463657,
1218065,
},
["Tesoro del Generale"] = {
463659,
},
["Reverse Cast Ride Vehicle, Seat 2 [DNT]"] = {
463660,
1217471,
},
["[DNT]Affix Version Picker"] = {
463662,
},
["[DNT] Silithus Skybox"] = {
463666,
},
["Tesoro del Visir"] = {
463668,
},
["Play Conversation (DNT)"] = {
463671,
},
["Inserimento Sequenza"] = {
463672,
470840,
470841,
},
["[DNT]Enemy Targeter"] = {
463687,
},
["Vehicle Ride - Dummy Ping [DNT]"] = {
463688,
1217468,
},
["Vehicle Ride - Teleport [DNT]"] = {
463689,
1217492,
},
["[DNT]Orb Summoner"] = {
463690,
},
["Individuazione Mina - Emersione"] = {
463696,
},
["[DNT] Treasure Found"] = {
463702,
},
["2"] = {
463707,
463716,
},
["3"] = {
463708,
463717,
},
["4"] = {
463709,
463718,
},
["5"] = {
463710,
463719,
},
["6"] = {
463711,
463720,
},
["7"] = {
463712,
463721,
},
["8"] = {
463713,
463722,
},
["9"] = {
463714,
463723,
},
["[DNT] Kill Drone"] = {
463729,
},
["(DNT) Jaina Summons Boats"] = {
463735,
},
["[DNT] RP Chat Bubble on Moira"] = {
463739,
},
["Reverse Cast Ride Vehicle, Seat 3 [DNT]"] = {
463744,
1217472,
},
["Reverse Cast Ride Vehicle, Seat 4 [DNT]"] = {
463745,
1217477,
},
["[DNT] Profession Table"] = {
463747,
463783,
463788,
463791,
463792,
463793,
463794,
463795,
},
["Occhiali Stellati"] = {
463749,
},
["[DNT] NPC Cast Cosmetic - Transform"] = {
463751,
},
["Shrink Spark Missile Cover Targeting (DNT)"] = {
463759,
},
["Shrink Spark Missile Periodic Trigger (DNT)"] = {
463761,
},
["Accept Gazlowe Quests [DNT]"] = {
463763,
},
["Turn In Both Bilgewater Quests [DNT]"] = {
463764,
},
["Pacchetto Esecutivo"] = {
463769,
463899,
},
["Patto di Xal'atath: Oblio"] = {
463774,
463927,
463928,
472287,
472288,
472300,
},
["Skiffrider Knockback Area [DNT]"] = {
463776,
},
["Pistola Ingrassatrice"] = {
463777,
463780,
},
["Urto Fulminante"] = {
463798,
466178,
1217918,
1217933,
},
["(DNT) Spanner Carry Credit"] = {
463801,
},
["(DNT) Hold Down Ray Gun"] = {
463802,
},
["Evocazione: Pietre Irrequiete"] = {
463807,
},
["Arms Execute FX Test"] = {
463814,
463815,
},
["Fury Execute FX Test"] = {
463816,
463818,
},
["Fury Execute Off-Hand FX Test"] = {
463817,
},
["Pozza Chimica"] = {
463831,
464473,
464489,
},
["Salva di Rullo di Tuono"] = {
463840,
463900,
463909,
463910,
463912,
463913,
466224,
474322,
},
["Attrazione Letale"] = {
463847,
463848,
463849,
464609,
},
["Sovraccarico del Golem"] = {
463852,
463853,
},
["Bird Scanning [DNT]"] = {
463857,
},
["Summon Chen [DNT]"] = {
463862,
1217489,
},
["Summon Li Li [DNT]"] = {
463863,
1217490,
},
["[DNT] Construct Table"] = {
463878,
},
["[DNT] Numbers"] = {
463879,
},
["Trasporto Kaja'mite"] = {
463880,
},
["Possesso Pistola Folgoratrice"] = {
463882,
},
["[DNT] Anima Echo"] = {
463885,
},
["Soffitto Pericolante"] = {
463891,
},
["Scintilla Fuori Controllo"] = {
463894,
464531,
},
["[DNT] RTC + Teleport"] = {
463902,
},
["[DNT] Summon Maru"] = {
463915,
},
["[DNT] Maintain Summon: Maru"] = {
463916,
},
["Ping Release [DNT]"] = {
463917,
465974,
},
["Elettricità Persistente"] = {
463919,
463925,
473991,
},
["Generic - Scale NPC by 50%"] = {
463920,
},
["Generic - Scale NPC by 20%"] = {
463921,
},
["Prova della Trivella"] = {
463922,
},
["Scelta del Cammino della Storia"] = {
463923,
},
["[DNT] Quest Start"] = {
463924,
469904,
469905,
469906,
469907,
469908,
469909,
469910,
469911,
469912,
469913,
469914,
},
["Lancio: Xal'atath"] = {
463926,
463932,
467482,
467493,
472434,
472435,
1214051,
1285470,
1285737,
1285749,
1285850,
},
["Ritorno da Cromie"] = {
463934,
463935,
463937,
463938,
472149,
},
["Feromoni Agili di Tessitino"] = {
463940,
463954,
},
["[DNT] Teleport to Tirisfal"] = {
463941,
473061,
},
["Cammino della Storia"] = {
463943,
467444,
467445,
1216497,
},
["Rilascio Vapore"] = {
463949,
},
["Parzialmente Ridotto"] = {
463950,
},
["[DNT] Orweyna Transform to Bat"] = {
463953,
},
["Boss Emote [DNT]"] = {
463959,
463982,
463985,
463986,
464491,
1213861,
1222935,
1225628,
1225866,
1233031,
1237845,
1250560,
1269332,
1271236,
1271262,
},
["Hot Dog! [DNT]"] = {
463962,
},
["Periodic Emotes [DNT]"] = {
463963,
463964,
},
["[DNT] Orweyna Transform to Normal"] = {
463969,
},
["Buuu!"] = {
463976,
463978,
463979,
},
["[DNT] Teleport to Nyalotha"] = {
463980,
473065,
},
["Risposta alla Chiamata"] = {
463984,
1232933,
1290448,
},
["[DNT] Scenario - On Added"] = {
463990,
},
["Negazione Distribuita"] = {
463992,
464030,
},
["Pacchetto Caduto"] = {
463994,
464712,
},
["Check for Player Distance (DNT)"] = {
463998,
},
["Trigger Play Scene Delay [DNT]"] = {
464017,
1225409,
1305915,
},
["Proc Test (DNT)"] = {
464026,
},
["Osservazione del B.E.C.C.O."] = {
464032,
464039,
},
["Fungal Footpads (DNT)"] = {
464033,
},
["Scansione in Corso"] = {
464034,
464042,
},
["Tempo Frammentato"] = {
464041,
464115,
},
["Completamento Incantesimo Gli Oggetti più Belli"] = {
464045,
},
["Goblin Crate Hold [DNT]"] = {
464048,
},
["Delayed Convo [DNT]"] = {
464053,
464054,
},
["[DNT] Trash Pile"] = {
464058,
464842,
},
["[DNT] Correct"] = {
464061,
1219426,
},
["Pugnalata di Rubenstein"] = {
464064,
},
["[DNT] Conveyor Weapon FX Test"] = {
464066,
464068,
464085,
},
["[DNT][DNT] Rep with Meerah"] = {
464067,
464069,
464070,
464071,
},
["(DNT) Throw Spanner Dummy"] = {
464072,
},
["[DNT] Conveyor Weapon Cannon FX Test"] = {
464074,
464075,
464076,
},
["[DNT][DNT] Reset Rep with Meerah"] = {
464077,
},
["(DNT) Throw Spanner Collect"] = {
464078,
},
["(DNT) Throw Bolt Dummy"] = {
464079,
},
["(DNT) Throw Bolt Collect"] = {
464080,
},
["Lancio Panino"] = {
464082,
},
["Lancio Polpetta"] = {
464083,
},
["<DNT> teleport"] = {
464089,
},
["Wind Tunnel Visuals"] = {
464092,
464290,
464292,
464318,
464326,
464355,
1219306,
},
["(DNT) Replace Shrunk! with Partially Shrunk"] = {
464094,
},
["Knocked Out [DNT]"] = {
464095,
},
["[DNT]Q05 Cache Proxy Convo"] = {
464096,
},
["[DNT] Lorewalking Icon"] = {
464097,
},
["Carry Target Visual (Circle + Arrow) [DNT]"] = {
464098,
},
["Burger! [DNT]"] = {
464100,
},
["[DNT] Skyriding Treasure Test (DELETE ME WHEN DONE)"] = {
464103,
},
["Aiuto per Joel Razzopronto"] = {
464104,
},
["Aiuto per Cole Razzopronto"] = {
464105,
},
["Reliquia delle Connessioni Cristalline"] = {
464106,
},
["<DNT> Cancel Auras"] = {
464107,
},
["Sabbie del Potere"] = {
464111,
464118,
},
["Portale: Isole dei Draghi"] = {
464117,
464137,
},
["Inquinamento Acustico"] = {
464120,
465570,
465573,
465795,
1216986,
1221226,
1221236,
},
["Esplosione Mandibolare"] = {
464140,
465114,
469452,
},
["Accettazione Opalaria"] = {
464143,
},
["[DNT]Reinforced"] = {
464144,
},
["[DNT]Vicious Bite"] = {
464152,
},
["Maintain Summon - Aysa [DNT]"] = {
464160,
464161,
},
["Maintain Summons - Aysa and Ji [DNT]"] = {
464162,
464864,
},
["[DNT] Floating Projections Jumpad Visuals"] = {
464167,
},
["[DNT] Dissolve Test"] = {
464177,
},
["[DNT] Worldsoul Memory Score Aura"] = {
464178,
},
["[DNT] Add 3 Points to Worldsoul Memory Score"] = {
464184,
},
["Counter Block [DNT]"] = {
464186,
},
["Summon Elemental Rumble (DNT)"] = {
464187,
},
["[DNT] Add 5 Points to Worldsoul Memory Score"] = {
464190,
},
["[DNT] Add 10 Points to Worldsoul Memory Score"] = {
464193,
},
["[DNT] Targeting Functionality Test Pt1 (DELETE ME)"] = {
464195,
},
["[DNT] Worldsoul Memory Reward"] = {
464196,
},
["Fumetto di Chat GdR su Lufsela"] = {
464197,
},
["[DNT] Add 1 Point to Worldsoul Memory Score"] = {
464201,
},
["Mucchio di Mappe del Tesoro del Patto"] = {
464202,
464203,
464204,
},
["[DNT]Q013 Proxy Convo"] = {
464207,
},
["Respinta 2 in Battaglia Boss Finale"] = {
464208,
},
["[DNT] RP Chat Bubble on Dagran in Vault of Mem"] = {
464211,
},
["[DNT] RP Chat Bubble on Merrix at Coreway"] = {
464213,
},
["Kill Credit and Push ActionSet [DNT]"] = {
464215,
},
["[DNT] Clean Up Worldsoul Memory Reward"] = {
464216,
},
["Attivazione Trappola Fasica"] = {
464217,
464221,
},
["Ray Gun Explodes Knockbback (DNT)"] = {
464219,
},
["Cuore Oscuro"] = {
464235,
1233494,
1233498,
1233503,
1234332,
1234339,
1234340,
1234341,
1234342,
1234439,
1235511,
1235512,
1240845,
},
["Kaja Beam [DNT]"] = {
464237,
},
["Event + Convo [DNT]"] = {
464239,
},
["Immondizia Calda"] = {
464248,
464249,
},
["[DNT] Stay Awhile"] = {
464252,
1224876,
1225770,
1250233,
1286646,
},
["Trivella Razzo"] = {
464261,
},
["[DNT][DNT] Rep with Roasts and Boasts"] = {
464272,
},
["KC: Joust Target [DNT]"] = {
464276,
},
["Destriero Talpa"] = {
464278,
464295,
464314,
},
["Season Widget (DNT)"] = {
464281,
1283626,
1283644,
1283675,
1283685,
},
["[DNT] No Placer Facing"] = {
464283,
},
["[DNT] Teleport to BfA"] = {
464284,
466484,
466485,
473062,
473063,
},
["[DNT] Weapons Stockpile Stalker"] = {
464293,
464303,
},
["Esplosione Deposito di Armi"] = {
464294,
},
["Arsenale: Emblemi del Regno"] = {
464296,
},
["[DNT] GO"] = {
464316,
},
["[DNT] RESET"] = {
464317,
},
["[DNT]Kneel and Use - 2s"] = {
464321,
},
["Poltiglia Giostrata"] = {
464322,
},
["[DNT]Carry Barrel"] = {
464323,
},
["Carry Barrel [DNT]"] = {
464324,
1253507,
},
["[DNT]Carry Torch"] = {
464325,
},
["[DNT] Jetpack Cosmetics"] = {
464328,
},
["Freddo Polare"] = {
464340,
464341,
466326,
},
["Parola del Potere: Tregua"] = {
464344,
},
["Apertura Portali: Terre del Fuoco"] = {
464372,
},
["Evocazione: Spirito Ardente"] = {
464373,
464374,
465000,
470486,
470487,
},
["Evocazione: Calcafiamme"] = {
464377,
464378,
},
["Evocazione: Piromane"] = {
464380,
464381,
470247,
},
["Scheggia Ardente"] = {
464392,
1301619,
},
["Granata dell'Esplosione di Fuoco"] = {
464394,
467415,
},
["Differenziazione Elettromagnetica"] = {
464399,
464559,
464589,
465453,
},
["[DNT] Durability Checker"] = {
464400,
},
["Fiamma del Custode"] = {
464417,
},
["Highlight Aura (DNT)"] = {
464419,
},
["Premonition (DNT)"] = {
464432,
},
["[DNT] High Durability"] = {
464433,
},
["[DNT] Medium Durability"] = {
464434,
},
["[DNT] Low Durability"] = {
464435,
},
["Cosmetic Sleep [DNT]"] = {
464440,
1223526,
},
["Orgrimmar"] = {
464441,
470995,
},
["Orso dei Saluti Armoniosi"] = {
464443,
},
["Piccola Pila di Immondizia"] = {
464447,
},
["[DNT] Haulbot Helmet"] = {
464454,
},
["[DNT] Anima Echo - No Fade"] = {
464455,
},
["[DNT][DNT] Rep with Lillistrasza"] = {
464457,
},
["Feeding Insurance [DNT]"] = {
464458,
},
["[DNT] Light"] = {
464461,
464462,
464463,
464464,
464465,
1280938,
1286632,
1318299,
},
["Missile Fuori dai Confini"] = {
464471,
1216288,
},
["[DNT] Anima Echo Area"] = {
464472,
},
["Simbolo della Fiamma"] = {
464475,
472812,
},
["Simbolo del Fulmine"] = {
464476,
472813,
},
["Fanfara"] = {
464479,
468360,
},
["[DNT]Death and Decay"] = {
464481,
464503,
},
["Simbolo della Moneta"] = {
464482,
472811,
},
["Rifornimento Nastro Trasportatore"] = {
464483,
},
["Simbolo della Bomba"] = {
464484,
472809,
},
["(DNT) Knockback Self"] = {
464490,
1216098,
},
["Apatia Coagulante"] = {
464502,
464510,
},
["[DNT] A Winner Is You"] = {
464511,
},
["Tinnito"] = {
464518,
},
["KC: Mole-nure [DNT]"] = {
464519,
},
["[DNT] Has Rope"] = {
464520,
},
["[DNT] Statue Interact"] = {
464521,
},
["Risucchio dello Sputo"] = {
464523,
464526,
},
["KC: Polish Treasure [DNT]"] = {
464524,
},
["Stendardo del Generale"] = {
464533,
},
["[DNT]Ping Lumberjack"] = {
464535,
},
["Catalyst Widget (DNT)"] = {
464537,
},
["Portale: Isola di Meccagon"] = {
464540,
},
["DNT Beledar's Blessing"] = {
464541,
464542,
464545,
464546,
},
["Shrink Spark Missile Cover (DNT)"] = {
464543,
},
["Vittoria a Duello"] = {
464544,
},
["Portale: Maldraxxus"] = {
464547,
1215143,
},
["Simbolo della Negazione"] = {
464549,
},
["Vehicle Ride - Fade to Black [DNT]"] = {
464550,
1217491,
},
["Ray Gun Explodes Visual (DNT)"] = {
464551,
},
["Disfatta Folgorante"] = {
464552,
},
["Scatter Items Visual Spanner (DNT)"] = {
464553,
},
["Icona del Fulmine"] = {
464554,
472095,
},
["Scatter Items Visual Bolts (DNT)"] = {
464556,
},
["Open Delves Page (DNT)"] = {
464557,
1281718,
1281719,
1281720,
1284068,
1295047,
},
["[DNT] Clear Hint Credit - Day 2"] = {
464562,
},
["Comando dei Morti"] = {
464563,
464564,
464565,
464566,
464567,
464568,
464569,
},
["Tagliadita"] = {
464570,
},
["Dance Aura (DNT)"] = {
464578,
},
["Hobgoblin Kaja Hold [DNT]"] = {
464580,
},
["Sparo Esplosivo"] = {
464581,
},
["Tagliaonde Inaffidabile dei Goblin"] = {
464582,
},
["Spotlight [DNT]"] = {
464583,
},
["Nuvola di Suoni"] = {
464584,
1213817,
},
["Spotlight Small [DNT]"] = {
464585,
},
["[DNT] Echoes Visible Aura"] = {
464596,
},
["[DNT] Cancel: Echoes Visible Aura"] = {
464598,
},
["[DNT]Complete Tracking Quest"] = {
464599,
},
["Carica con Lancia"] = {
464600,
},
["Bomba di Grog"] = {
464601,
},
["[DNT][DNT] Remove Sacks from Inventory"] = {
464602,
},
["[DNT] Take Ring"] = {
464603,
},
["[DNT] Surveying Override"] = {
464606,
465358,
},
["Cosmetic - Chef Hat [DNT]"] = {
464617,
},
["Lancio Nota"] = {
464632,
},
["Incenso Spirituale"] = {
464634,
},
["Tossina Persistente"] = {
464643,
464646,
},
["Idroscoppio Vigoroso"] = {
464647,
},
["Rulli Rotanti"] = {
464648,
464654,
464656,
464680,
464681,
464683,
464684,
464685,
464686,
464867,
465314,
465315,
465316,
465317,
465819,
465984,
1214554,
1214561,
1215918,
},
["Pausa a Effetto"] = {
464649,
},
["Ripristina"] = {
464652,
},
["Rulli con Fiamma"] = {
464660,
},
["Idolo Colmo di Rabbia"] = {
464661,
464662,
464664,
464665,
464693,
464694,
464695,
464777,
464778,
464781,
464782,
464783,
464784,
464785,
464786,
464787,
464788,
464789,
464790,
464791,
464792,
464793,
464794,
464795,
},
["11.1 - LS03 - Q05 Ping Humphrey Quest Complete [DNT]"] = {
464663,
},
["Rulli con Fulmine"] = {
464668,
},
["Rulli con Moneta"] = {
464670,
},
["Rulli con Bomba"] = {
464671,
},
["Strillo di Sfida"] = {
464672,
},
["Rulli con Negazione"] = {
464674,
},
["Bakar Pup Summon [DNT]"] = {
464676,
469916,
},
["Rulli con Rabbia"] = {
464677,
},
["Channel: Carry Potion  [DNT]"] = {
464678,
},
["Alice Note Read Credit [DNT]"] = {
464687,
},
["Carry Dog Toy [DNT]"] = {
464688,
},
["Azzeramento Scorta"] = {
464691,
},
["Gettone d'Oro"] = {
464698,
},
["Golem Disattivati"] = {
464699,
},
["Mongolfiera"] = {
464704,
464706,
},
["Biglietto Dorato"] = {
464705,
},
["Azzeramento dei Rulli"] = {
464707,
},
["Squadrone di Volteggio"] = {
464708,
},
["Testata Brutale"] = {
464710,
},
["[DNT]Ping Danath and Faerin"] = {
464713,
},
["[DNT]Danath Walk Kill Credit"] = {
464714,
},
["Spezzaspiccia"] = {
464721,
},
["Skedgit Scoppiabraci"] = {
464722,
},
["Ethereal Teleport Out [DNT]"] = {
464724,
},
["Aculei Affilati"] = {
464739,
},
["[DNT] Crystal Fragment"] = {
464740,
},
["Avvio dei Rulli"] = {
464742,
},
["Taglio Scorbutico"] = {
464744,
},
["Pulizia dei Rulli"] = {
464745,
},
["Trascinamento Badile"] = {
464747,
468227,
468230,
},
["[DNT] Echo Trail Aura"] = {
464751,
},
["Caduta Lenta di Spezzaspiccia"] = {
464752,
468262,
},
["Adunata della Ciurma"] = {
464753,
},
["Squadrone - Inattivo"] = {
464754,
},
["Squadrone - Abilitato"] = {
464755,
},
["Grido Funesto"] = {
464757,
},
["Squadrone"] = {
464758,
464759,
},
["[DNT]Ping Danath"] = {
464760,
},
["[DNT]Aura to See Danath"] = {
464762,
},
["[DNT]Cancel Danath Aura"] = {
464763,
},
["[DNT][DNT] Destroy Small Bag and Make Beans"] = {
464764,
},
["[DNT][DNT] Destroy Medium Bag and Make Beans"] = {
464766,
},
["[DNT][DNT] Destroy Large Bag and Make Beans"] = {
464767,
},
["Furia delle Terre del Fuoco"] = {
464769,
468304,
470493,
},
["[DNT]Ping Danath CLone"] = {
464770,
},
["Evocazione: Ancore del Portale"] = {
464771,
464812,
},
["[DNT]Ping Faerin"] = {
464774,
464832,
},
["Apertura Portale: Terre del Fuoco"] = {
464775,
},
["Rinforzo del Cerchio di Cyrce"] = {
464797,
},
["Brrrgl"] = {
464798,
},
["Ricaduta Persistente"] = {
464799,
464800,
},
["Accettazione del Colpo di Grazia"] = {
464807,
464813,
},
["Pinn'el"] = {
464808,
},
["Bolide da Fuga di Minadoro"] = {
464814,
464816,
465218,
465220,
471556,
473079,
},
["[DNT] Kill and Knockback from Dest"] = {
464815,
464818,
464823,
464828,
},
["Radar del Bottino"] = {
464820,
},
["Target Ping [DNT]"] = {
464821,
},
["Skarmorak Sconfitto"] = {
464824,
},
["Grossa Pila di Immondizia"] = {
464826,
466006,
},
["E.D.N.A. Sconfitta"] = {
464827,
},
["[DNT] Grant Quest from Gossip"] = {
464830,
},
["Gallybux Lucidato"] = {
464833,
},
["Gallybux Arrugginito"] = {
464834,
},
["Gallybux Dorato"] = {
464835,
},
["Gallybux Oliato"] = {
464836,
},
["Gallybux Insanguinato"] = {
464837,
},
["Root [DNT]"] = {
464838,
1239344,
1270519,
},
["Cavaliera dei Micciascura"] = {
464843,
464845,
1219508,
1219509,
},
["Robot da Inseguimento dei Micciascura"] = {
464844,
464846,
},
["Sguardo Indietro"] = {
464848,
},
["Sguardo Avanti"] = {
464849,
470961,
470962,
},
["Rintanato"] = {
464851,
1213885,
1285935,
},
["Pila di Immondizia"] = {
464853,
464854,
464856,
},
["[DNT] Doomsplosive"] = {
464857,
},
["Esplosivo Rovinoso Scartato"] = {
464858,
464863,
464865,
1217977,
},
["Maintain Summon - Ji [DNT]"] = {
464860,
464861,
},
["DNT Fishing Lure Dummy"] = {
464862,
},
["[DNT] Emote"] = {
464866,
1258373,
1258374,
1258375,
1258756,
1258758,
1258759,
1258760,
1258774,
1284951,
1286126,
1292329,
1292330,
1292331,
1298160,
1298162,
1298163,
1298169,
1298170,
1298171,
1298173,
1298174,
1298175,
1298178,
1298179,
1298180,
1298181,
1298186,
1298187,
1298188,
1298189,
1298190,
1298191,
1298192,
1298193,
1298194,
1298195,
1298196,
1298197,
1298198,
1298200,
1298201,
1298254,
1298255,
1298256,
1298259,
1298260,
1298275,
1298276,
1298283,
1298285,
1298286,
1298287,
1298310,
1298311,
1298316,
1298319,
1298320,
1298324,
1298342,
1298347,
1298350,
1298351,
1298352,
1298353,
1298354,
1298355,
1306442,
1306443,
1306444,
1306445,
1306446,
1315802,
1316090,
1316091,
1316095,
1316096,
1316282,
1316284,
1316285,
1316286,
1320884,
1320885,
1330342,
1330344,
1330347,
},
["Perforacuori Infuso di Sangue"] = {
464870,
464871,
},
["Opere di Bombardamento"] = {
464875,
},
["Goblin Drink  KajaCola [DNT]"] = {
464878,
},
["Allargatore Neurale"] = {
464886,
},
["Muro di Ragnatele"] = {
464897,
},
["Goblin Sign hold [DNT]"] = {
464899,
},
["[DNT] Grip"] = {
464914,
},
["Lantha Ombrogena"] = {
464927,
},
["Assalto Tenebroso"] = {
464928,
},
["Flusso Potenziante"] = {
464934,
},
["Operativo"] = {
464940,
},
["Dislocazione Cristallina"] = {
464953,
},
["[DNT] Complete Quest Nearby"] = {
464954,
},
["Supplica per un Favore"] = {
464955,
464956,
464957,
464964,
464965,
465002,
},
["Lucas TEST Spell [DNT]"] = {
464960,
},
["[DNT] Send Event - Q02a+b Completed"] = {
464962,
},
["Flusso Miasmatico"] = {
464966,
},
["Write Letter Sound [DNT]"] = {
464971,
},
["Petrolio in Fiamme"] = {
464973,
},
["Disable (DNT)"] = {
464974,
},
["[DNT] Q03 Accept"] = {
464975,
},
["Goblin hold luggage [DNT]"] = {
464976,
},
["[DNT] Burning Oil"] = {
464977,
},
["Emanazione Malefica"] = {
464984,
},
["Impulso di Distorsione"] = {
464990,
},
["[DNT] Goblin Hold Broom + Sweep"] = {
464994,
},
["Documentazione"] = {
465001,
468209,
474054,
1221221,
1262502,
},
["Fotocamera da Documentatori"] = {
465004,
465005,
468058,
468060,
474055,
474056,
1221222,
1221223,
},
["Conversation Aura: Exclaim>Laugh/Yes/No [DNT]"] = {
465008,
},
["Sguardo Esplosivo"] = {
465009,
465010,
466491,
467868,
467870,
},
["Goblin hold luggage or sack [DNT]"] = {
465014,
},
["Goblin Hold Clipboard/notes/paper [DNT]"] = {
465020,
},
["Goblin Hold Clipboard/notes/paper + write [DNT]"] = {
465021,
},
["Ruggito Farfugliante"] = {
465030,
465033,
},
["[DNT] Cleaning Rubble"] = {
465034,
},
["[DNT] Rat Tricks"] = {
465037,
465038,
465039,
465040,
},
["Macinasoldi"] = {
465041,
},
["[DNT] Fortune Marker - 00 - Main"] = {
465044,
},
["[DNT] Fortune Marker - 01 - Suit: Air"] = {
465045,
},
["[DNT] Fortune Marker - 01 - Suit: Fire"] = {
465046,
},
["[DNT] Fortune Marker - 01 - Suit: Frost"] = {
465047,
},
["[DNT] Fortune Marker - 01 - Suit: Earth"] = {
465048,
},
["Aggro Radius [DNT]"] = {
465049,
},
["Patto di Xal'atath: Voracità"] = {
465051,
465052,
465185,
465187,
1272896,
},
["[DNT] Generic - Devourer Beam"] = {
465053,
},
["[DNT][DNT] Boss Emote at Self"] = {
465054,
},
["Prendi Questo"] = {
465055,
465058,
},
["Marchio di Ferro"] = {
465070,
},
["Urto Scindente"] = {
465071,
465102,
},
["Pioggia di Magma"] = {
465072,
465073,
465074,
465329,
},
["Richiamo Guardia Imperiale"] = {
465077,
465078,
465556,
465558,
},
["Richiamo Ambasciatore del Martello del Crepuscolo"] = {
465079,
465081,
465126,
},
["Esplosione di Frammenti"] = {
465089,
},
["Evocazione: Guardia Distruttrice del Fuoco"] = {
465099,
465100,
},
["[DNT] AreaTrigger Visual"] = {
465104,
465227,
1287015,
1289988,
1294031,
1294520,
},
["[DNT] Skylance"] = {
465106,
465121,
},
["[DNT] Play Soundkit"] = {
465107,
1218251,
1224519,
1232217,
1242038,
1242077,
1291334,
},
["[DNT] War Tank Intro"] = {
465109,
},
["Ping Ringleader [DNT]"] = {
465113,
},
["HobGoblin KajaCola Hold [DNT]"] = {
465115,
},
["[DNT] Remove Reliquary Seal"] = {
465116,
},
["Ratto su un Bastone"] = {
465125,
},
["Razza Alleata dei Terrigeni"] = {
465129,
},
["Ondata Ardente"] = {
465130,
465446,
465466,
465467,
470223,
470301,
471694,
1222312,
},
["Ratto su un Bastone LUNGO"] = {
465133,
},
["Essenza di Fenditura"] = {
465136,
465140,
1280330,
},
["[DNT] Force Player Forward"] = {
465137,
},
["Eject Say [DNT]"] = {
465138,
},
["Dead Say [DNT]"] = {
465139,
},
["[DNT] Grilling"] = {
465142,
},
["[DNT] Anima Echo v2"] = {
465143,
},
["[DNT] Conversation Ping - Longer Delay - Longer Range"] = {
465144,
},
["Aura Periodic Talk>Talk (STRINGID target) [DNT] Longer Delay -Longer Range"] = {
465145,
},
["Posizionamento Esca..."] = {
465148,
},
["Impatto Dispositivo di Riduzione"] = {
465150,
470318,
1221353,
},
["11.1 - LS04 - Teleport Up from Sewer"] = {
465151,
},
["[DNT]Dummy Ping"] = {
465152,
},
["Lancio Dispositivo di Riduzione"] = {
465153,
465154,
470319,
470320,
1221354,
1221355,
},
["Moneta e Bomba"] = {
465156,
465158,
},
["Fiamma e Bomba"] = {
465159,
465160,
},
["[DNT]Cave Stalker Trigger"] = {
465161,
},
["Warp (DNT)"] = {
465162,
465164,
},
["Bandito con un Braccio Solo"] = {
465163,
},
["[DNT]Drill Captain Say Random"] = {
465169,
},
["Pistola Gravitazionale dei Goblin"] = {
465170,
465171,
},
["Dimostrazione Rovente"] = {
465176,
469415,
469417,
469420,
469422,
},
["[DNT]Ingest Black Blood"] = {
465178,
},
["Goblin Push Cart [DNT]"] = {
465181,
},
["[DNT] Footprint Credit - South"] = {
465197,
},
["[DNT] Southern Trail Credit"] = {
465198,
},
["[DNT] Footprint Credit - North"] = {
465199,
},
["Convo Launcher [DNT]"] = {
465206,
468822,
},
["[DNT] Shahata Stealth"] = {
465208,
},
["Avatar di Ragnaros"] = {
465209,
},
["Supplica al Signore del Fuoco"] = {
465210,
466332,
470598,
},
["Rescue Tenant [DNT]"] = {
465215,
},
["Goldmine's Totems [NYI]"] = {
465216,
465217,
},
["Pallabombe"] = {
465219,
1219493,
},
["Dono del Coraggioso"] = {
465222,
},
["Tributo di Sangue"] = {
465223,
1305444,
1306199,
1306200,
1306201,
1306305,
1306317,
1306727,
},
["Perforazione Vascolare"] = {
465228,
},
["Ba-Boom Sonico"] = {
465232,
},
["Brutosauro Dorato del Mercante"] = {
465235,
},
["[DNT]Accept Tour Kill Credit"] = {
465241,
},
["[DNT]Tour Credit 2"] = {
465242,
},
["[DNT]Ping Faerin Nials Danath and Brewston to Walk"] = {
465243,
},
["[DNT]Ping Brewston Faerin to Walk Tour 2"] = {
465244,
},
["Appesantimento Gravitazionale"] = {
465245,
465291,
465293,
},
["Squarcio alla Gamba"] = {
465247,
},
["Rinvigorimento Insanguinato"] = {
465249,
},
["Spell: 12.0 Housing - Prototype - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
465253,
},
["Rapporto a Monte Sparachiodi"] = {
465254,
},
["Presentazione a Rosebud"] = {
465255,
465409,
468194,
468202,
1223616,
},
["Fondazione 1 - Aura Apparizione"] = {
465256,
},
["Impostazione Dati"] = {
465259,
465260,
467726,
467727,
467728,
467729,
469068,
469070,
469073,
469079,
469080,
469081,
469082,
472943,
472958,
472959,
472960,
472961,
472962,
473397,
474035,
474036,
474037,
474038,
474039,
474040,
474045,
474046,
474047,
474048,
474049,
474050,
474051,
474254,
1216578,
1216579,
1216580,
1216581,
1216582,
1216583,
1216584,
1216585,
1216586,
1216587,
1219674,
1220451,
1220452,
1220453,
1220454,
1220456,
1220457,
1220459,
1220460,
1220461,
1220462,
1220463,
1220464,
1220465,
1220466,
1220471,
1220473,
1220474,
1220475,
1220476,
1220477,
1220478,
1220479,
1220480,
1221118,
1221119,
1221120,
1221121,
1221122,
1221123,
1225241,
1226447,
1235989,
1253730,
1253737,
},
["Perforazione della Carne"] = {
465261,
465370,
},
["Acqua della Diga"] = {
465279,
468261,
468975,
},
["Ricerca di Contrabbando"] = {
465282,
},
["[DNT] Summon Crab"] = {
465288,
},
["[DNT] Summon Gnome"] = {
465299,
},
["[DNT] Clean-Up Bikes"] = {
465300,
},
["Esposizione del Distintivo di Brewston"] = {
465303,
},
["Imbroglia per Vincere!"] = {
465309,
},
["Protezione Personale"] = {
465310,
},
["[DNT] Ping Bikers"] = {
465311,
},
["Gioco a Palla"] = {
465312,
473391,
1217088,
},
["Calore Caldo Caldo"] = {
465322,
465325,
465388,
465457,
},
["[DNT]Send Event - End of Tour Quest"] = {
465331,
},
["Maintain Summon - Mr. Crane [DNT]"] = {
465332,
465333,
},
["[DNT]Aura to See Brewston Leave"] = {
465334,
},
["[DNT]Cancel Brewston See Aura"] = {
465335,
},
["Aspiratore d'Animum"] = {
465336,
465340,
1221227,
1221228,
1249897,
1249905,
},
["[DNT] Final Echoes Visible"] = {
465342,
},
["Disfatta Insanguinata"] = {
465343,
1310571,
},
["[DNT] Jump Up"] = {
465345,
},
["Differenziata"] = {
465346,
1218180,
},
["Maintain Summon - Jojo [DNT]"] = {
465348,
465349,
465350,
},
["Entro il Punto di Ricomparsa"] = {
465353,
},
["[DNT] Summon Earthen Barricade"] = {
465355,
},
["[DNT] Build Barricade"] = {
465356,
},
["Lettura Quotidiana"] = {
465357,
},
["[DNT] Attune Credit"] = {
465361,
},
["[DNT] Empower Credit"] = {
465364,
},
["Maledizione delle Locuste"] = {
465369,
465373,
466164,
466166,
466181,
},
["[ph] Tank Mechanic"] = {
465381,
465382,
465428,
465442,
465454,
465493,
},
["[DNT][DNT] Create Lawn Gnome"] = {
465383,
},
["Nastro Reshii"] = {
465386,
},
["Missili in Formazione"] = {
465387,
},
["[DNT] Ossirian Crystal"] = {
465390,
},
["[DNT] Jump Back 2 yd"] = {
465391,
},
["Debolezza di Cristallo"] = {
465392,
466087,
},
["[DNT]Cain Tubal Event"] = {
465393,
},
["[DNT]Sheryl Grantower Event"] = {
465394,
},
["[DNT]Jacob Davis Event"] = {
465395,
},
["[DNT]Lily Gilbreath Event"] = {
465396,
},
["[DNT]Luma Noss Event"] = {
465397,
},
["[DNT]Matthew Fernigold Event"] = {
465398,
},
["[DNT][DNT] Create Tea Set"] = {
465399,
},
["[DNT]Eleanor Furthson Event"] = {
465400,
},
["[DNT] Jump Forward 2 yd"] = {
465401,
},
["[DNT] Player in Boss Cave"] = {
465405,
},
["Costruzione Rapida"] = {
465407,
465408,
},
["Maintain G.O.L.E.M. [DNT]"] = {
465415,
465416,
},
["[DNT] Spawn Crystal"] = {
465419,
},
["[DNT] Summon Echo Surveyor"] = {
465422,
},
["[DNT] Attuning Credit"] = {
465423,
},
["[DNT] Attuning Force Demon Creator Cast"] = {
465425,
},
["Lancio Mattone"] = {
465426,
},
["[DNT] World Quest Cooldown Aura"] = {
465427,
},
["[DNT] High Ground Cancel"] = {
465431,
1224904,
},
["Macchine Vincolate"] = {
465432,
465474,
465482,
473182,
473186,
473187,
473195,
474667,
1215347,
1215348,
1223399,
1223402,
},
["[DNT] Pet Saver"] = {
465433,
1222084,
},
["[DNT][DNT] Added to Calendar"] = {
465435,
},
["[DNT] Jump to Chair"] = {
465436,
},
["[DNT] Q07a+b Complete Ping"] = {
465437,
},
["[DNT]Send Event - Faerin Tour Accept"] = {
465443,
},
["Armatura Definitiva v2"] = {
465444,
},
["[DNT]Faerin Tour Accept Phase Kill Credit"] = {
465445,
},
["[DNT]Pickpocket Pouch Kill Credit"] = {
465450,
},
["Summon Water and Earth Spirits [DNT]"] = {
465452,
},
["Shovel Proc Counter [DNT]"] = {
465458,
},
["Spalatura Spazzatura"] = {
465460,
465465,
},
["SCARTO Iniziato"] = {
465473,
},
["Restituzione Oggetti di Valore..."] = {
465475,
},
["[DNT]Cower Aura"] = {
465476,
467104,
},
["Morte del Maestro dei Segugi"] = {
465477,
},
["[DNT]Ping Alveria to Fight"] = {
465479,
466645,
},
["[DNT] Riding the Bike"] = {
465480,
},
["[DNT] Bubbles Jump"] = {
465486,
},
["Frantumazione di Bollio"] = {
465487,
},
["Dig through Trash [DNT]"] = {
465490,
465491,
},
["Fire Event [DNT]"] = {
465494,
465525,
465526,
},
["Energy Controller [DNT]"] = {
465498,
470046,
},
["Fotocamera da Paparazzi"] = {
465500,
},
["Fotocamera da Documentazione"] = {
465501,
1249945,
},
["[DNT]Faerin Caught Someone"] = {
465513,
},
["[DNT]Spar"] = {
465514,
},
["[DNT]Spar 1"] = {
465515,
},
["[DNT]Moving to Danath"] = {
465516,
},
["[DNT] Echo Surveyor Location Marker"] = {
465517,
},
["Arsenale: Emblemi Dorati del Regno"] = {
465518,
},
["Putter"] = {
465519,
},
["Increment Objective [DNT]"] = {
465520,
1213283,
1213774,
1213801,
},
["Putter Pronto"] = {
465523,
},
["Sguardo Intenso"] = {
465524,
},
["Cassa del Caddie"] = {
465527,
},
["Pioggia Appassente"] = {
465529,
465530,
465531,
},
["Lettura dei Cristalli"] = {
465533,
466585,
466586,
},
["[DNT]Joseph Say Random"] = {
465535,
},
["<DNT> WoW Anniversary"] = {
465536,
},
["[DNT]Joseph Speak"] = {
465537,
},
["Rimozione Documenti"] = {
465543,
},
["Putt"] = {
465554,
},
["Drive"] = {
465555,
},
["[DNT]Move Downstairs Kill Credit"] = {
465560,
},
["[DNT]Move Upstairs Kill Credit"] = {
465564,
},
["Contributo alla Cavità Vibrante"] = {
465565,
465578,
},
["[DNT] Marty Throws Deed"] = {
465566,
},
["Goblin Eat Hot Dog [DNT]"] = {
465569,
},
["Contributo alle Fognature"] = {
465572,
465669,
},
["Contributo all'Antro Inondato"] = {
465574,
465671,
},
["Scala 30%"] = {
465575,
},
["Buca in Uno"] = {
465577,
465579,
},
["Elargizione Premi"] = {
465580,
465583,
473362,
473363,
473364,
473365,
473374,
473375,
},
["[DNT] Intro Quest Complete"] = {
465581,
},
["Jackpot Esplosivo"] = {
465587,
465687,
465688,
465690,
},
["Goblin Drink Pineapple Tiki [DNT]"] = {
465598,
1214005,
1225304,
},
["Scarica della Batteria"] = {
465599,
465602,
465603,
1214538,
1216607,
1216610,
1216611,
1216612,
},
["Dardo di Batteria"] = {
465604,
},
["Smaltimento Rifiuti"] = {
465612,
},
["Destroy Item [DNT]"] = {
465613,
},
["Tiro Intrappolante"] = {
465615,
1218635,
},
["Titolo della Celebrazione di Bronzo: Escursionista dei Colli Bradi"] = {
465629,
},
["Titolo della Celebrazione di Bronzo: Sopravvissuto alle Terre Infette"] = {
465630,
},
["[DNT]Throngus Unsheath"] = {
465632,
},
["<DNT> Daily Credit"] = {
465633,
465634,
465635,
465636,
465640,
470950,
470955,
470959,
1248217,
},
["[DNT] Dummy Cosmetic Aura - Mounted  (KGR)"] = {
465637,
},
["In Sospensione"] = {
465638,
},
["Anello Sfarzoso di Blizzard"] = {
465642,
},
["Palloncini dell'Anniversario"] = {
465643,
},
["Palloncino Azzurro"] = {
465644,
},
["Palloncino Blu"] = {
465645,
},
["Palloncino Dorato"] = {
465646,
},
["Libro"] = {
465654,
},
["[DNT] Trash Delivery"] = {
465662,
465728,
465731,
465732,
},
["[DNT] Dump Trash"] = {
465665,
},
["Scintilcolpo"] = {
465666,
},
["[DNT] Ground Pick Up"] = {
465667,
465670,
465678,
},
["[DNT][DNT] Rep with Flynn"] = {
465673,
},
["[DNT][DNT] Rep with Lillistrasza - No Hearts"] = {
465676,
},
["[DNT][DNT] Player Has Danced for Lilli"] = {
465677,
},
["[DNT][DNT] Gifted"] = {
465679,
},
["Ispezione a Sorpresa"] = {
465680,
465681,
465682,
},
["[DNT] Talk to Chromie"] = {
465689,
},
["Modalità Sfida - Disattivazione Modificatore Periodico"] = {
465692,
},
["Custode Dracthyr - Aura Apparizione"] = {
465695,
},
["Dispositivo di Cattura"] = {
465697,
471229,
471338,
},
["Filmato dei Dracthyr"] = {
465698,
},
["Chiamata della Carogna"] = {
465701,
465704,
465705,
465707,
},
["AI Brain - Riding Vehicle (DNT)"] = {
465708,
1226335,
1226336,
1226337,
},
["Dracthyr Custodian - Spawn Aura - Alliance"] = {
465709,
},
["Evocazione: Iena Miserabile"] = {
465711,
},
["Evocazione: Uccello Cadaverico"] = {
465712,
},
["Wattaggio"] = {
465713,
},
["Anello di Prova"] = {
465714,
},
["Scarica Stordente"] = {
465715,
465772,
465773,
},
["Benedizione del Cammino Acquatico"] = {
465722,
},
["Canto della Discordia"] = {
465723,
},
["Ruggito Resiliente"] = {
465740,
465749,
},
["Discarica"] = {
465741,
465743,
},
["Esplosione Rovinosa Attutita"] = {
465747,
},
["Sfregio di Becco"] = {
465751,
},
["Contusione Focide"] = {
465752,
},
["Stunner Cosmetic"] = {
465753,
},
["Dracthyr in Stasi - Aura Apparizione"] = {
465756,
},
["Protezione del Guscio"] = {
465758,
},
["Event if Still Upstairs [DNT]"] = {
465759,
},
["Partita Truccata!"] = {
465761,
465769,
},
["[DNT]Fox Friends"] = {
465762,
},
["Fumi Incandescenti"] = {
465763,
},
["Ciclo di Manutenzione"] = {
465765,
},
["Carbone Rotolante"] = {
465767,
465770,
},
["[DNT] Spawn Litterlings"] = {
465768,
},
["Danza del Granchio"] = {
465771,
},
["Annullamento Sequenza"] = {
465776,
465777,
467183,
},
["[DNT] Sniper Cosmetic"] = {
465778,
},
["Slot Machine"] = {
465792,
466089,
466214,
466216,
466217,
466218,
},
["Fauci Masticanti"] = {
465796,
},
["Completa Obiettivo di Ritorno"] = {
465800,
},
["Veleno di Cercarupi"] = {
465804,
},
["[PH] Hover Loop"] = {
465809,
},
["[PH] Hover Loop Cancel"] = {
465810,
},
["Rabbia Materna"] = {
465811,
},
["[DNT] Reset Factions"] = {
465812,
},
["Fendente Falciante"] = {
465815,
},
["[DNT] Client - Dauntless Bombardment"] = {
465816,
},
["Partenza Impavida"] = {
465817,
472311,
},
["Spawned (DNT)"] = {
465818,
},
["Fuoco Incrociato"] = {
465822,
465824,
465826,
},
["Effetto Rullo"] = {
465823,
465825,
},
["Sangue Distorto"] = {
465827,
465830,
467906,
467937,
},
["[DNT] Scenario - Generic Object Interact - Credit"] = {
465831,
},
["Tenacia Suina"] = {
465832,
},
["Scontro Colossale"] = {
465833,
465837,
465863,
465872,
465873,
468234,
469580,
469778,
469781,
469784,
469847,
470032,
470034,
470044,
473201,
473202,
1218441,
1219076,
1220626,
1220627,
1222074,
1222076,
},
["High Priest [DNT]"] = {
465834,
465987,
},
["Summon Ingredient Quest Giver [DNT]"] = {
465838,
},
["Maintain Ingredient Quest Giver [DNT]"] = {
465839,
},
["Granchietto"] = {
465844,
465845,
},
["Gusciobomba"] = {
465847,
466007,
1219588,
1219627,
1219628,
},
["[DNT] Temporal Distortion"] = {
465850,
467888,
1221671,
1235851,
},
["Dummy plant attack"] = {
465852,
},
["Costume da \"Yogg-Cagnon\""] = {
465854,
},
["[DNT] Start conversation"] = {
465868,
465892,
466057,
466257,
466321,
471277,
471278,
471279,
471280,
472425,
472426,
472807,
472879,
472945,
472969,
1218070,
1238280,
1262498,
1270387,
1272379,
1272449,
1286080,
1286259,
1286262,
1286412,
1286420,
1286979,
1287001,
1287052,
1287053,
1287308,
1287313,
1287340,
1287344,
1287346,
1287400,
1287467,
1291363,
1291364,
1292906,
1322752,
},
["Cannone degli Arathi"] = {
465869,
},
["Detonazione di Sangue"] = {
465871,
},
["Event if Player drops off before accepting quest [DNT]"] = {
465877,
},
["Lancio: Eterei"] = {
465880,
468532,
468534,
468535,
468536,
469036,
1214124,
},
["Ruggito Distruttivo"] = {
465881,
},
["[DNT] Summon Beholder"] = {
465883,
},
["Fiamma dell'Intrattenitore Arathi"] = {
465887,
465888,
466386,
1231504,
},
["[DNT][DNT] Roasts and Boasts Contribution"] = {
465890,
},
["[DNT] Check Death Knights"] = {
465895,
},
["[DNT] Check Monks"] = {
465896,
},
["[DNT] Check Demon Hunters"] = {
465897,
},
["[DNT] Check Evokers"] = {
465898,
},
["[DNT] - Destroy Item"] = {
465899,
465900,
466037,
466038,
},
["On Dance Proc (DNT)"] = {
465902,
465903,
},
["Burrasca Ardente"] = {
465904,
466375,
466888,
467040,
467041,
469611,
472124,
1217795,
},
["[DNT] Despawn Oil and Smoke"] = {
465906,
},
["[DNT] Cosmic Void"] = {
465908,
},
["Sporcizia Gravitazionale"] = {
465917,
},
["Mucchio di Bombe Grosse e Cattive"] = {
465938,
465952,
466029,
466148,
467373,
467374,
467934,
1223862,
1223946,
1224115,
1230353,
},
["Spinta Aerea Fiammeggiante"] = {
465954,
465956,
466556,
466559,
},
["Braci Accese"] = {
465957,
467120,
472118,
472121,
},
["[DNT] Generic Large Creature Poof"] = {
465959,
},
["[DNT] Bronze Vertical Impact"] = {
465960,
},
["[DNT] Bronze Nova Low"] = {
465965,
},
["Carica Batterie"] = {
465966,
},
["[DNT] Talking Head: Scenario"] = {
465970,
472129,
472131,
472132,
472134,
472135,
472136,
472137,
472138,
472139,
472140,
472141,
472142,
472143,
472144,
472145,
1215804,
1215805,
1215808,
1215811,
1215812,
},
["Turbomiccia"] = {
465978,
465980,
465982,
466088,
466121,
1219724,
},
["Rulli 7 Fortunato"] = {
465983,
},
["Ecologico"] = {
465989,
466763,
1214248,
1215326,
1223339,
},
["[DNT] Teleport to Netherstorm"] = {
465993,
},
["[DNT] Scrubbing"] = {
465995,
},
["[DNT] Fixate Enabled"] = {
465997,
},
["Ringhiatore Corazzato Cremisi"] = {
465999,
},
["Sgranocchiatore dei Micciascura"] = {
466000,
},
["Spaccaossa degli Acquanera"] = {
466001,
},
["Ringhiatore Corazzato Violetto"] = {
466002,
},
["[DNT] Trigger Radius"] = {
466008,
},
["Motorendo il Furioso"] = {
466011,
},
["Razzo Cilecca Tonante"] = {
466012,
},
["Razzo per Consegne Ocra"] = {
466013,
},
["Erogatore degli Spargifumo"] = {
466014,
},
["Speciale di Schiumacima"] = {
466016,
},
["Sperimentatore dell'Innovazione"] = {
466017,
},
["Demolitore dei Micciascura"] = {
466018,
},
["Segatutto Deluxe degli Acquanera v2"] = {
466019,
},
["S.C.A.R.T.O.M.A.N.T.E. Personalizzato dei Goblin"] = {
466020,
},
["Sbrindellatore Goblin Violetto"] = {
466021,
},
["Sprecatore della S.P.R. & Co."] = {
466022,
},
["Difensore del Patrimonio"] = {
466023,
},
["Bombardiera degli Acqualorda"] = {
466024,
},
["Manipolatore Marginale"] = {
466025,
},
["Macchina Volante Recuperata del Goblin Gazzilionario"] = {
466026,
},
["Occhio-Spia dei Micciascura"] = {
466027,
},
["Macchina Volante Verdognola"] = {
466028,
},
["[DNT] Idol Disabled"] = {
466032,
},
["[DNT] Torch Disabled"] = {
466033,
},
["[DNT] Cap Disabled"] = {
466034,
},
["Rispetto per il Teatro"] = {
466035,
},
["Alito di Cane Non Morto"] = {
466043,
},
["Fuoco Cadaverico"] = {
466044,
466045,
},
["Concentrazione Eruzione"] = {
466050,
},
["Brann Barbabronzea"] = {
466052,
},
["Robot"] = {
466053,
},
["Void Excursion [DNT]"] = {
466055,
},
["Cambio Gravitazionale"] = {
466056,
},
["Evocazione: Vuotovitreo"] = {
466059,
},
["Impeto di Fuocomorte"] = {
466060,
},
["Fuocodator Extremo"] = {
466067,
466068,
466069,
471703,
},
["Cappello di Poltiglia"] = {
466070,
},
["Evocazione: Schegge di Vuoto"] = {
466074,
},
["name :D"] = {
466082,
},
["On Combat Proc (DNT)"] = {
466085,
466090,
466092,
1284750,
},
["Spell: 12.0 Housing - Prototype - NPCs Interact - Ad on Aura - Play with Dog (Hufton)"] = {
466099,
},
["Carica del Musken"] = {
466101,
466102,
},
["Ciliegia Bomba"] = {
466110,
466112,
466119,
466180,
},
["Fiche Rossa di Difesa"] = {
466114,
466162,
466163,
466184,
466281,
466292,
466360,
466363,
466399,
466439,
466450,
466458,
466461,
466478,
},
["Trasporto Spedizione"] = {
466115,
466567,
1223428,
},
["[DNT] Lightning Floor Visuals"] = {
466120,
1225007,
},
["AI Brains - UseStanding Breakable (DNT)"] = {
466125,
},
["[DNT] Invisible Walls Visuals"] = {
466127,
},
["[DNT]Taskmaster Captain Say Random"] = {
466130,
},
["On Quest Accept - Outcast Hizfran"] = {
466131,
466318,
},
["Giramondo Goblin delle Scorribande"] = {
466133,
},
["[DNT] Summon Mishi"] = {
466135,
466267,
466268,
466274,
466275,
466510,
466512,
471376,
471561,
472871,
472872,
1213888,
1213889,
1222138,
1222139,
1222171,
1222172,
1238131,
1239771,
1239772,
1240186,
1240209,
1258272,
1258274,
1292881,
1292883,
1293409,
1293410,
},
["Domanda per il Ramingo della Sapienza Cho"] = {
466138,
},
["Vilpipistrello del Gladiatore Stimato"] = {
466144,
},
["Anguilla Elettrica Malvagia"] = {
466145,
466146,
},
["Raffica di Bombe Grossissime e Cattivissime"] = {
466151,
1218546,
1218550,
1218554,
1218556,
},
["Esplosione Ritardata"] = {
466153,
},
["Bruciature da Esplosione"] = {
466154,
},
["Borsa del Geniere"] = {
466155,
466158,
},
["[DNT] Spawn Crystal With Delay"] = {
466157,
},
["[DNT] Check Crystals"] = {
466159,
},
["Energia del Cristallo Residua"] = {
466160,
},
["Bomba \"Inesplosa\" da 1500 Kg"] = {
466165,
466185,
466204,
466248,
466251,
468190,
468200,
},
["Fiche Blu di Difesa"] = {
466167,
466168,
466174,
466205,
466284,
466285,
466288,
},
["Fiche Dorata di Difesa"] = {
466170,
466171,
466176,
466209,
466238,
},
["Fiche Viola di Difesa"] = {
466172,
466173,
466175,
466207,
466278,
466280,
},
["Bludù"] = {
466179,
},
["Maledizione del Bollore"] = {
466182,
466186,
466187,
466191,
},
["Pugno del Tuono"] = {
466188,
466189,
466190,
466197,
},
["FX - Test - ScreenEffect - Brennan"] = {
466192,
},
["AI Brains - Sit Breakable (DNT)"] = {
466194,
},
["Kill Credit - Priest Ritual"] = {
466198,
474705,
474707,
},
["AI Brains - Eat  Breakable (DNT)"] = {
466201,
},
["AI Brains - Kneel - Breakable (DNT)"] = {
466202,
},
["AI Brains - Talk - Breakable (DNT)"] = {
466206,
},
["AI Brains - Idle - Breakable (DNT)"] = {
466208,
1284803,
1284809,
},
["AI Brains - Kneel + UseStanding Breakable (DNT)"] = {
466210,
},
["Canalizzazione Essenza del Vuoto"] = {
466212,
},
["AI Brains - WALean Breakable (DNT)"] = {
466213,
},
["AI Brains - Read Breakable (DNT)"] = {
466215,
},
["[DNT] Jump to hiding spot"] = {
466221,
},
["AI Brains - Fishing Breakable (DNT)"] = {
466222,
},
["Choice Menu [DNT]"] = {
466226,
},
["Bandiera Bucata"] = {
466231,
},
["Clear All [DNT]"] = {
466232,
1230199,
},
["Trasferimento Elettronico"] = {
466235,
1218418,
1218419,
},
["[DNT] Cast on Player - Jump and Hide"] = {
466237,
},
["Raccolta Spazzatura"] = {
466239,
466244,
470445,
470446,
},
["Grigio"] = {
466241,
},
["Detonazione Concentrata"] = {
466246,
1217291,
},
["[DNT][DNT] Daily Hint Timeout"] = {
466250,
},
["[DNT][DNT] Daily Hint"] = {
466253,
},
["Respinta 499"] = {
466260,
},
["Bombe dei Ferroscuro"] = {
466265,
},
["[DNT][DNT] Rain"] = {
466271,
},
["[DNT] Teleport to Vol'dun"] = {
466287,
466289,
},
["Drive Esplosivo"] = {
466290,
},
["[DNT] Rollable Garbage"] = {
466295,
466300,
},
["[DNT] More Rubbish"] = {
466297,
},
["[DNT] Teleport to Crucible of Storms"] = {
466301,
473064,
},
["Learn Warband Map to Everywhere All At Once (DNT)"] = {
466302,
466304,
},
["Zapbolt Visual 50% Alpha [DNT]"] = {
466305,
},
["[DNT] Avoidance Warning"] = {
466306,
},
["[DNT]Barrel of Tar Kill Credit"] = {
466309,
},
["Move Spot 01  (DNT)"] = {
466310,
},
["[DNT] Dormant"] = {
466315,
469698,
},
["[DNT] Show teleport option"] = {
466320,
},
["[DNT] Summon and sit in bench vehicle"] = {
466322,
466323,
1258858,
1258860,
},
["[DNT] Summon Bench"] = {
466324,
1239703,
1248059,
1289549,
},
["Ritorno alla Storia"] = {
466325,
},
["Serratura Elettrificata"] = {
466327,
1222872,
1222876,
1222877,
1222878,
},
["Razzo a Zig-Zag"] = {
466338,
},
["Recipienti a Frammentazione"] = {
466340,
466345,
466419,
471603,
1213156,
},
["Recipienti Fusi"] = {
466341,
466344,
466489,
466577,
},
["Recipienti Ticchettanti"] = {
466342,
466578,
466580,
466581,
1223680,
1229328,
},
["Line Is Open (DNT)"] = {
466346,
},
["[DNT][DNT] Cosmetic - Hold Drink"] = {
466347,
},
["Move Spot 02  (DNT)"] = {
466348,
},
["Move Spot 03  (DNT)"] = {
466349,
},
["Move Spot 04  (DNT)"] = {
466350,
},
["Move Spot 05  (DNT)"] = {
466351,
},
["Presenza Radiosa"] = {
466352,
},
["Ping Line Owner (DNT)"] = {
466353,
},
["(DNT) Talk to Jazz Kill Credit"] = {
466358,
},
["Rocket Line Trigger"] = {
466359,
},
["[DNT] Idle"] = {
466361,
},
["Momento del Crepuscolo"] = {
466371,
},
["Honcho Capo"] = {
466376,
466679,
468927,
471055,
1215785,
1218994,
1221858,
1222407,
},
["Grinta"] = {
466377,
466385,
},
["Prendere il Comando"] = {
466378,
466433,
},
["Pietra Vulcanica"] = {
466382,
470646,
470661,
470662,
470663,
470664,
470666,
},
["Arrived in Line (DNT)"] = {
466383,
},
["Portale: K'aresh"] = {
466384,
},
["[DNT] Big Wind"] = {
466389,
},
["[DNT]Crash Lightning"] = {
466392,
},
["[UNUSED] Fire Laser"] = {
466397,
},
["Ben Nutrito e Ispirato"] = {
466400,
},
["[DNT] Soul"] = {
466401,
},
["[DNT]Faerin Summon 1"] = {
466402,
},
["[DNT] Maw 1"] = {
466403,
},
["[DNT]Faerin Tour 1 Maintain Summons"] = {
466404,
},
["[DNT] Maw 2"] = {
466405,
},
["Move Spot 06  (DNT)"] = {
466406,
},
["[DNT]Cancel Faerin Summon 1"] = {
466407,
},
["Move Spot 07  (DNT)"] = {
466408,
},
["[DNT] Item"] = {
466409,
},
["Move Spot 08 (DNT)"] = {
466410,
},
["Move Spot 09 (DNT)"] = {
466412,
},
["Move Spot 10 (DNT)"] = {
466413,
},
["[DNT] Success"] = {
466414,
1266956,
1266958,
},
["[DNT] Spirit Satisfied"] = {
466415,
},
["Stasi Effimera"] = {
466417,
466466,
},
["Line Advertisement (DNT)"] = {
466418,
466426,
},
["Razzo Instabile"] = {
466423,
466481,
},
["Line Holder (DNT)"] = {
466424,
},
["Hotel Line Trigger"] = {
466425,
},
["[DNT] Clear Cooldowns"] = {
466428,
},
["Nuvola di Puzza"] = {
466429,
},
["Bile di Sangue Nero"] = {
466432,
},
["Serratura Riprogrammata"] = {
466441,
1222871,
1222873,
1222874,
1222875,
},
["Honcho Capo: Mug"] = {
466459,
},
["Honcho Capo: Zee"] = {
466460,
},
["[DNT] Xal'aport"] = {
466463,
466465,
},
["Zainorazzo Instabile"] = {
466464,
},
["Stivali Spezzagelo"] = {
466470,
466476,
1221079,
1223236,
1232971,
},
["[DNT]Brewston Area Trigger Kill Credit"] = {
466474,
},
["Lancia Spezzagelo"] = {
466477,
466480,
1224674,
},
["[DNT]Ping Faerin when Meeting Brewston"] = {
466479,
},
["Ethereal Ghost Vis [DNT]"] = {
466482,
},
["[DNT]Bag of Parcels Spawntracking Credit"] = {
466483,
},
["[DNT] Cosmetic - Fire Wings, Small"] = {
466487,
466488,
},
["[Do not Use][DNT]Spinning Strike"] = {
466490,
466547,
466561,
466568,
466569,
466570,
466616,
468154,
},
["Mano Fusa"] = {
466492,
466493,
},
["Gelo dell'Idra"] = {
466495,
},
["[ph] Detonate Bomb"] = {
466497,
},
["Parola d'Ombra: Nemesi"] = {
466502,
466504,
470604,
},
["Defibrillatori"] = {
466506,
},
["Detonazione Bomba di Fuoco"] = {
466507,
},
["Pistola con le Dita della Furia della Tempesta"] = {
466508,
466509,
467253,
470245,
1221302,
1223254,
1225931,
1225933,
},
["Nube Furia della Tempesta"] = {
466515,
466516,
466517,
468052,
471023,
471031,
},
["Nocche d'Oro Fuso"] = {
466518,
466519,
467201,
},
["[DNT] Teleport to Drustvar"] = {
466522,
466523,
1238159,
1238160,
},
["Foglio di Metallo"] = {
466524,
},
["Entusiasmo per il Gruppo"] = {
466527,
466534,
1218082,
1218083,
},
["Campione Ispirato"] = {
466529,
},
["Razzo Guidato dei Goblin"] = {
466532,
467379,
467380,
467381,
467418,
468817,
1216188,
},
["Mine Striscianti Instabili"] = {
466536,
466537,
466538,
466539,
466540,
466541,
466573,
466597,
469061,
469062,
472061,
472339,
472446,
472458,
},
["[DNT]Speak With Citizen"] = {
466543,
},
["Ping Golem - Deliver Crates [DNT]"] = {
466548,
},
["[DNT]Guardian Faerin Leaves"] = {
466551,
},
["AI Brains - Rude (DNT)"] = {
466553,
},
["Sono uno Gnomo"] = {
466554,
},
["Cleanup After Cutscene FWO [DNT]"] = {
466557,
},
["[Do not Use][DNT]PH.Donut Shaped"] = {
466563,
},
["Ping Golem - Pick Up Crates [DNT]"] = {
466564,
},
["Agitamento Braccia"] = {
466566,
},
["Ping Golem - Open Slime Valve [DNT]"] = {
466572,
},
["Piccolo Rovyn"] = {
466575,
},
["Piccolo Kazzak"] = {
466576,
},
["[DNT] Check for Tichs"] = {
466582,
},
["Reset Phase + Teleport out of Vault [DNT]"] = {
466584,
},
["[DNT][DNT] Cloudy"] = {
466587,
},
["Dardo Elettrico"] = {
466588,
},
["Smaltimento Ordigno Esplosivo"] = {
466590,
466591,
466592,
},
["[DNT] All Complete"] = {
466598,
},
["Portale: Caverne del Tempo"] = {
466599,
466601,
},
["Laser del Vuoto"] = {
466602,
},
["[ph] Void Triple Laser Line"] = {
466605,
},
["Attivazione..."] = {
466614,
466894,
466912,
},
["Blindatura Protettiva"] = {
466615,
471500,
},
["[DNT]Ping Mage to Open Portal"] = {
466617,
},
["Teletrasporto: Altopiani d'Arathi"] = {
466618,
1260320,
},
["KCtP: Creating Portal [DNT]"] = {
466621,
},
["Worldsoul Memory Dismount [DNT]"] = {
466623,
},
["Carburante del Segatronchi"] = {
466628,
466644,
466649,
},
["[DNT][Do not use]Wreckless Leap"] = {
466633,
466664,
1216863,
1216864,
1216865,
1216866,
},
["[DNT] Ping Cho"] = {
466635,
468385,
468386,
472966,
},
["[DNT]Geyarah Wall Walk"] = {
466636,
},
["[DNT]Geyarah Walk Kill Credit"] = {
466637,
},
["[DNT]Faerin Summon 2"] = {
466641,
},
["[DNT]Faerin Tour 2 Maintain Summons"] = {
466642,
},
["[DNT]Cancel Faerin Summon 2"] = {
466643,
},
["Fischietto della Fossa di Vexie"] = {
466646,
},
["Fumetto di Chat su Artigiano Arathi"] = {
466648,
},
["Teletrasporto: Tanaris"] = {
466651,
},
["Fossabot Attrezzus"] = {
466652,
},
["Carburante Basso"] = {
466654,
},
["Senza Carburante"] = {
466656,
},
["Raffica di Razzi del Vuoto"] = {
466657,
466659,
466660,
466661,
},
["[Do not Use][DNT]PH.Cone"] = {
466667,
466702,
466714,
467733,
469669,
},
["Scartacampo 9001"] = {
466671,
},
["Vortice Scartacampo"] = {
466673,
},
["Portale: Valle dei Sacraonda"] = {
466678,
},
["Castello di Carte"] = {
466680,
466681,
},
["Tempi della Corsa: Scatto a Razzo"] = {
466683,
},
["Tempi della Corsa: Guizzo dei Cumuli"] = {
466684,
},
["Tempi della Corsa: Rincorsa del Rottamaio"] = {
466685,
},
["Tempi della Corsa: Pista dalle Stelle alle Stalle"] = {
466686,
},
["Tuta da Artificiere Cromobustibile"] = {
466693,
466810,
1217184,
},
["Slime Spout [DNT]"] = {
466694,
},
["Faceless One [DNT]"] = {
466696,
472211,
472212,
1215309,
},
["Ping Golem - Defend Gart[DNT]"] = {
466697,
},
["[DNT]Leaving Fight STRING ID"] = {
466698,
},
["Ping Golem - Follow [DNT]"] = {
466699,
},
["Carica dell'Eco"] = {
466700,
},
["[DNT]Danath Start Conversation"] = {
466701,
},
["[DNT]Cancel Faerin Summon After Fight"] = {
466705,
},
["Fase 2"] = {
466706,
1224404,
1224405,
1272966,
1280127,
1293480,
1293481,
},
["Zaino a Reazione per il Mercato Esotico"] = {
466707,
470853,
},
["[DNT]Ping Guardian Faerin"] = {
466708,
},
["Dio Antico"] = {
466712,
467277,
467284,
472348,
1237902,
},
["[DNT] K'aresh Trust Renown Unlock"] = {
466720,
},
["Totem Sentinella"] = {
466721,
466724,
466910,
466922,
466997,
467010,
471707,
471718,
473632,
473633,
474294,
474297,
474300,
474696,
},
["Picchiata nell'Immondizia"] = {
466725,
466737,
466742,
466743,
},
["Conversation send if Condition Met [DNT]"] = {
466727,
467398,
467515,
1216768,
1216903,
1220523,
1223609,
1224578,
},
["[DNT] Leave"] = {
466729,
},
["Cammino del Prescelto"] = {
466732,
466734,
466735,
466736,
467321,
471455,
471456,
472234,
472259,
1233662,
1237819,
},
["[DNT]Thoradin's Wall Send Event"] = {
466741,
},
["[DNT]Danath Faerin Wall Tracker Kill Credit"] = {
466744,
},
["Frantumazione della Discarica"] = {
466750,
},
["Frantumazione dell'Entrata della Caverna"] = {
466755,
},
["Kill Credit: Cave Collapse DNT"] = {
466757,
},
["Capsula di Salvataggio Goblin"] = {
466758,
},
["Pubblicazione della Beta"] = {
466765,
},
["Set: Copricapo di Mezzanotte del Predatore"] = {
466766,
},
["[ph] Intermission Start Push"] = {
466767,
466780,
1225050,
},
["Fiche del Casinò Rossa"] = {
466768,
466770,
},
["Comunicatore di Ve'nari"] = {
466769,
466817,
467242,
467243,
},
["Fumetto di Chat su Angorla"] = {
466773,
},
["Set: Copricapo Azzurro del Predatore"] = {
466775,
},
["Set: Copricapo Color Seppia del Predatore"] = {
466776,
},
["Set: Copricapo Erboso del Predatore"] = {
466777,
},
["Set: Copricapo Torbido del Predatore"] = {
466778,
},
["Set: Copricapo Profondo del Predatore"] = {
466779,
},
["Set: Copricapo Mimetico del Predatore"] = {
466781,
},
["Set: Copricapo Color Mattone del Predatore"] = {
466782,
},
["Set: Copricapo Vivace del Predatore"] = {
466783,
},
["Set: Copricapo Sbiadito del Predatore"] = {
466784,
},
["Set: Copricapo Gelido del Predatore"] = {
466785,
},
["Set: Copricapo Rosa del Predatore"] = {
466786,
},
["Set: Copricapo Arancione del Predatore"] = {
466787,
},
["Fiche del Casinò Blu"] = {
466788,
466795,
},
["Set: Copricapo Roseo del Predatore"] = {
466789,
},
["Set: Copricapo Color Prugna del Predatore"] = {
466790,
},
["Set: Copricapo Cremisi del Predatore"] = {
466791,
},
["Set: Copricapo Viola del Predatore"] = {
466792,
},
["Set: Copricapo Acquatico del Predatore"] = {
466793,
},
["Set: Copricapo Nevoso del Predatore"] = {
466796,
},
["Set: Copricapo Solare del Predatore"] = {
466797,
},
["Fiche del Casinò Viola"] = {
466798,
466801,
},
["Fiche del Casinò Dorata"] = {
466803,
466805,
},
["Grifone Forgiato dal Caos"] = {
466811,
},
["Ippogrifo Forgiato dal Caos"] = {
466812,
},
["[DNT]Phase Out Marrin Conversation"] = {
466813,
466816,
},
["[DNT]Phase Out Faerin Gives Chase"] = {
466814,
466818,
},
["[DNT]Start Marrin Conversation"] = {
466815,
},
["[DNT] Ping Guardian Earthen"] = {
466822,
472058,
},
["Fiale Sperimentali"] = {
466825,
466828,
466829,
466830,
466833,
466839,
466844,
466847,
466848,
},
["[DNT] Debug Active Bikers"] = {
466826,
},
["Ping Golem - Golem Breaks [DNT]"] = {
466831,
},
["Start Conversation + Ping Guardian [DNT]"] = {
466832,
},
["Raffica Folgorante"] = {
466834,
466955,
},
["Schianto Potente"] = {
466835,
466836,
466837,
472215,
},
["Alatorva Forgiato dal Caos"] = {
466838,
},
["Viverna dei Venti Forgiata dal Caos"] = {
466845,
},
["Consumato dal Vento"] = {
466846,
},
["Squadra di Pulizia"] = {
466849,
},
["Plunk"] = {
466852,
466856,
},
["Sono nel Gruppo!"] = {
466854,
},
["Luci!"] = {
466855,
474164,
474173,
474177,
474178,
},
["[DNT]Cancel Combat Phase"] = {
466861,
},
["[ph] Beam Trigger"] = {
466862,
},
["Summon Invasive Worms [DNT]"] = {
466864,
},
["Canto Echeggiante"] = {
466866,
},
["Specializzazione Aviaria"] = {
466867,
},
["Marchio dell'Osservatore"] = {
466872,
471429,
1215057,
1219616,
1223759,
},
["Aggiunta Modificatore Chiave del Potere: Patto di Xal'atath: Ascendente"] = {
466873,
},
["Aggiunta Modificatore Chiave del Potere: Patto di Xal'atath: Vincolato dal Vuoto"] = {
466874,
},
["Aggiunta Modificatore Chiave del Potere: Patto di Xal'atath: Oblio"] = {
466875,
},
["Aggiunta Modificatore Chiave del Potere: Patto di Xal'atath: Voracità"] = {
466876,
},
["Aggiunta Modificatore Chiave del Potere: Inganno di Xal'atath"] = {
466877,
},
["Burrasca Marina"] = {
466878,
466893,
},
["Aggiunta Modificatore Chiave del Potere: Pericolo dello Sfidante"] = {
466879,
},
["[DNT] Floating Projections Bronze Effects"] = {
466884,
},
["Flusso di Sangue Nero"] = {
466889,
467031,
},
["Altro Triampanello"] = {
466897,
},
["Cori"] = {
466898,
},
["Spell Cast if Condition Met [DNT]"] = {
466899,
467244,
474043,
474202,
1225180,
1225184,
1225185,
},
["Operazioni Tecniche"] = {
466900,
},
["Grido del Falco"] = {
466904,
},
["Distanza dalla Realtà"] = {
466905,
},
["Stimolante"] = {
466908,
466929,
},
["NIENTE BIS"] = {
466911,
466915,
470469,
},
["Occhio del Lanciarune"] = {
466916,
466917,
470857,
470864,
470865,
470892,
471858,
472051,
473750,
473751,
},
["[DNT] Floating Projections Area Trigger"] = {
466923,
467067,
},
["Dispositivo N.U.C.U.L.A.R.E."] = {
466925,
466927,
467516,
467520,
471518,
},
["Kill credit [DNT]"] = {
466928,
1214242,
1219736,
1272184,
},
["[ph] Stop Belt Periodic"] = {
466933,
},
["Mulligan"] = {
466934,
},
["[Do not Use][DNT]Ferocious Groundbreaker"] = {
466935,
468196,
471730,
471748,
471848,
},
["[DNT]Update Phase Self"] = {
466952,
},
["[DNT]Phase out Faerin"] = {
466953,
},
["Controllo Ego"] = {
466956,
466958,
467011,
1222542,
1223995,
1225926,
},
["Scossa Difettosa"] = {
466961,
466979,
466984,
466989,
467020,
467044,
467048,
467075,
467108,
467113,
467123,
467131,
467133,
},
["[DNT] Maintain Phase"] = {
466962,
},
["Nocche d'Oro"] = {
466976,
},
["Fumetto di Chat su Artigiano Goblin"] = {
466988,
},
["[DNT]Ready 1H Breakable"] = {
466993,
},
["Impulso di Liquame"] = {
466994,
467000,
},
["Accept Gazlowe Quest [DNT]"] = {
466995,
},
["Launch Quest [DNT] NOT USED"] = {
466996,
},
["[DNT]Flagging Loyalist"] = {
466998,
},
["[DNT]Frightened Citizen"] = {
466999,
},
["[DNT]Destroy Weapon Caches"] = {
467001,
},
["Ping Golem - Into Workshop[DNT]"] = {
467009,
},
["[DNT] Stone"] = {
467014,
},
["[DNT] Collect Legal Papers"] = {
467016,
},
["[DNT] Collect Legal Book"] = {
467017,
},
["[DNT] Collect Battle Plan"] = {
467018,
},
["[DNT] Moving Stone"] = {
467019,
},
["[DNT]Ambush Faerin Phase"] = {
467022,
},
["Generic - Alpha 0% [DNT]"] = {
467023,
},
["Contenitore di Kaja'Cola"] = {
467024,
1214434,
1214698,
1214699,
1214700,
1214703,
1214705,
1214707,
1248402,
},
["Granata Rimbalzante Globomagnetica"] = {
467026,
1215588,
1215594,
1215598,
1215627,
1215659,
1215795,
1215796,
1215797,
1215798,
1215799,
1215800,
1219018,
},
["[DNT]Phase Out Ambush"] = {
467027,
},
["Matrice di Conversione d'Impatto"] = {
467029,
1215304,
1215308,
1215341,
1215359,
1215426,
1215530,
1215542,
1215587,
1215631,
1215861,
1215863,
1215864,
1215919,
1215921,
1215928,
1216075,
},
["Fuoco delle Uova"] = {
467032,
},
["R4D4R D3L T3S0R-0"] = {
467033,
468187,
468233,
473679,
1213486,
1213487,
1213488,
1213493,
1213494,
1213495,
1219068,
},
["Bomba della Morte dei Goblin a Ingegneria Inversa"] = {
467034,
1214930,
1214932,
1214972,
1214975,
1214994,
1215105,
1215106,
1215107,
1215108,
1215109,
1215110,
1215111,
1215112,
1215114,
1215115,
1215116,
1215117,
1215118,
1215119,
1215120,
},
["Magnete Comicamente Grande"] = {
467035,
1215268,
1215273,
1215942,
1215946,
1215947,
1215948,
1215950,
1215951,
},
["Equipaggiamento Razzo a Biocarburante"] = {
467036,
1214882,
1216676,
1216677,
1216678,
1216680,
1216681,
1216682,
},
["Processore di Potenziamento Tracciato"] = {
467037,
1214502,
1214796,
1214802,
1214814,
1214827,
1214902,
1214903,
1214904,
1214905,
1214906,
1214907,
1227114,
},
["[DNT] Push Loot: Decoded Notes"] = {
467039,
},
["Trasporto Spazzatura (Goblin)"] = {
467043,
},
["Pozzanghera di Liquame"] = {
467046,
467051,
},
["Carapace Protettivo Superiore"] = {
467054,
},
["Modify Aura Stacks [DNT]"] = {
467062,
},
["Ego Controllato"] = {
467064,
1220835,
},
["Rabbia Corallina"] = {
467065,
},
["Risucchio Cristallo"] = {
467069,
},
["Ultime Braci"] = {
467070,
},
["Corsa in Tribunale"] = {
467071,
467072,
467074,
471039,
},
["Aeronave dei Goblin: Colore Corpo 01 - Verde"] = {
467076,
},
["Consegna Pacchetto di Ve'nari"] = {
467078,
},
["Aeronave dei Goblin: Sopra 01 - Mongolfiera"] = {
467080,
},
["Aeronave dei Goblin: Fronte 01 - Arpione"] = {
467081,
},
["Aeronave dei Goblin: Retro 01 - Condotti"] = {
467082,
},
["Aeronave dei Goblin: Ali 01 - Lanciafiamme"] = {
467083,
},
["Bottino da Battaglia Vincolato alla Brigata del Veterano"] = {
467089,
1224320,
},
["Campeggio della Brigata - Santuario del Tramonto"] = {
467092,
},
["Voltaggio Persistente"] = {
467094,
467128,
1216966,
1217120,
1217122,
1217126,
1219022,
},
["Riparazione Cristallo"] = {
467095,
},
["Scorribot 7001"] = {
467097,
},
["[DNT]Flagging Soldier Visual"] = {
467102,
},
["[DNT]Ready 1H Aura"] = {
467110,
},
["Incastonamento nell'Anello"] = {
467111,
},
["Kill Credit: Socket Ring"] = {
467112,
},
["[DNT] Kill Credit: Unsocket Ring"] = {
467114,
},
["Rimozione dal Castone dell'Anello"] = {
467115,
},
["Guardiano di Alaenra"] = {
467118,
467119,
},
["Prodotti Chimici Eterni"] = {
467121,
467124,
467138,
},
["[DNT] Dead"] = {
467122,
1256365,
1271891,
},
["Senzavolto"] = {
467134,
},
["After Supply Crate, Ping Nearby Creature [DNT]"] = {
467139,
},
["Dardo Sovraccaricato"] = {
467148,
467149,
467150,
},
["Titolo della Celebrazione di Bronzo: Entusiasta di Classic"] = {
467151,
},
["Titolo della Celebrazione di Bronzo: Entusiasta delle Terre Esterne"] = {
467152,
},
["Titolo della Celebrazione di Bronzo: Entusiasta di Nordania"] = {
467153,
},
["Titolo della Celebrazione di Bronzo: Entusiasta di Cataclysm"] = {
467154,
},
["Titolo della Celebrazione di Bronzo: Entusiasta di Pandaria"] = {
467155,
},
["Titolo della Celebrazione di Bronzo: Entusiasta di Draenor"] = {
467156,
},
["Titolo della Celebrazione di Bronzo: Entusiasta delle Isole Disperse"] = {
467157,
},
["Titolo della Celebrazione di Bronzo: Entusiasta di Zandalar"] = {
467158,
},
["Titolo della Celebrazione di Bronzo: Entusiasta di Kul Tiras"] = {
467159,
},
["Titolo della Celebrazione di Bronzo: Entusiasta delle Terretetre"] = {
467160,
},
["Titolo della Celebrazione di Bronzo: Entusiasta delle Isole dei Draghi"] = {
467161,
},
["Pressione Pulsante"] = {
467162,
},
["[DNT] Stink Smoke"] = {
467163,
},
["[DNT] Sparklesmoke"] = {
467164,
},
["[DNT] Aggro Enemy"] = {
467165,
471559,
1246255,
},
["Raffica Pestaossa"] = {
467168,
467169,
467170,
467171,
467172,
467173,
467174,
467175,
},
["Servizio in Bottiglia"] = {
467178,
467179,
467180,
},
["Fallimento Annullamento"] = {
467185,
},
["Tentativo d'Annullamento"] = {
467186,
},
["[DNT] Dramatic Failure"] = {
467187,
},
["Un Uovo?"] = {
467188,
},
["[DNT] Bird's Tail Complete"] = {
467196,
},
["[DNT] Show Complete"] = {
467197,
},
["Botanist Ping (DNT)"] = {
467200,
},
["Goccia Dorata"] = {
467202,
},
["Regno Fuso"] = {
467210,
467212,
467213,
467215,
},
["Veloce Come la Caccia"] = {
467222,
1215315,
1215316,
},
["Oro Solido"] = {
467225,
},
["Posizionamento nel Vaso"] = {
467228,
},
["Queen in a Jar [DNT]"] = {
467229,
},
["Tiro Azzardato"] = {
467231,
},
["Summon Queen [DNT]"] = {
467232,
},
["Oscurità Misteriosa"] = {
467234,
467236,
467238,
},
["[DNT]Healing Potion Kill Credit"] = {
467240,
},
["[DNT] Cosmetic - Sleep Zzz Breakable Death Anim"] = {
467245,
},
["Sconto Assassino"] = {
467246,
467247,
},
["Sigillo dello Spezzamagie"] = {
467248,
},
["Signor Polveri-Al-Fuoco"] = {
467250,
467251,
474743,
474753,
},
["Coperto di Poltiglia!"] = {
467252,
},
["[DNT] Cosmetic Fel Transform"] = {
467254,
},
["Sanity Decrease (DNT)"] = {
467256,
467257,
467258,
},
["Annullamento Distanza dalla Realtà"] = {
467261,
},
["Riduzione Pazzia"] = {
467262,
},
["Rottura dalla Pazzia"] = {
467272,
},
["Assalti Frantumanti"] = {
467274,
},
["Vittoria Esplosiva"] = {
467285,
467292,
},
["Zaino Razzo Sperimentale"] = {
467294,
469809,
469820,
1216418,
},
["Aliante Sperimentale"] = {
467295,
469806,
469807,
},
["[DNT] Cyan Beam"] = {
467296,
},
["Protection (DNT)"] = {
467298,
},
["[DNT]Signet Ring Answer Kill Credit"] = {
467299,
},
["Uso dell'Invenzione!"] = {
467300,
},
["Evocazione Spettrale"] = {
467302,
467313,
},
["Spaccato!"] = {
467303,
1215801,
},
["[DNT] FX - Hype Hustle!"] = {
467305,
},
["Calcio dei Venti Impetuosi"] = {
467307,
468179,
1250554,
1250566,
1269159,
},
["Create Invention [DNT]"] = {
467308,
},
["[DNT]Refuge Joseph Say Random"] = {
467311,
},
["Nutrimento della Regina"] = {
467314,
},
["[DNT] Debug - Blaring Drop"] = {
467315,
},
["Potenziamento di Giada"] = {
467316,
467317,
},
["Retroazione Incorporea"] = {
467319,
},
["[DNT]Alveria STOP PLEASE"] = {
467322,
},
["[DNT]Alveria CALM YOURSELF"] = {
467323,
},
["Afflizione Spettrale"] = {
467327,
467336,
467337,
467338,
467391,
},
["Ping Pitz - Golem Breaks [DNT]"] = {
467339,
},
["[DNT] Knife"] = {
467340,
},
["Ingredient B - Invention [DNT]"] = {
467342,
},
["[DNT] Lorewalking Teleport to Capital"] = {
467344,
1238290,
},
["Recipienti"] = {
467371,
467372,
1230346,
},
["[DNT] Forging Hammer"] = {
467377,
},
["Piazzamento Esca del Vuoto"] = {
467384,
},
["Cassetta degli Attrezzi dei Terrigeni"] = {
467392,
},
["Esplosione del Boss del Vuoto"] = {
467393,
},
["Gob-Aliante"] = {
467395,
},
["[DNT] Battlefield Creature LOD Cover Spell"] = {
467396,
},
["Esilio Obbligatorio"] = {
467397,
467433,
467434,
467517,
473681,
},
["[DNT] Demon"] = {
467402,
},
["Grappling Hook"] = {
467403,
},
["Tracciamento a Ritroso del Segnale"] = {
467406,
467408,
470518,
470519,
1218636,
1219648,
},
["[DNT] Enforce LOD 1 - Allow Dead"] = {
467416,
},
["[DNT] Enforce LOD 2 - Allow Dead"] = {
467417,
},
["Inseguitore Catturato"] = {
467420,
},
["Creeper Lasso: Area Trigger Dummy"] = {
467421,
},
["Lazo per Strisciante: Incantesimo d'Interazione"] = {
467429,
},
["Etichettatura"] = {
467431,
},
["[DNT] Abandoned"] = {
467435,
},
["Un Altro Atterraggio Felice"] = {
467436,
467438,
467439,
467462,
},
["[DNT] Scenario Completed Aura"] = {
467440,
},
["Scarpe di Cemento"] = {
467441,
1219399,
1219400,
},
["No Cho"] = {
467455,
},
["[DNT] Scenario - Show Player Score"] = {
467456,
},
["Anelli di Fuoco"] = {
467458,
467463,
467464,
},
["Evocazione: Scorribot 7001"] = {
467465,
467470,
},
["Signor Fuoco-Alle-Polveri"] = {
467469,
467485,
1215637,
},
["Yeee!"] = {
467481,
},
["Scatola di Cristalli degli Arathi"] = {
467490,
},
["Lavaggio Potente"] = {
467496,
467618,
1220433,
},
["Distruzione di Massa"] = {
467497,
1215733,
1249423,
1249424,
1249425,
1249433,
1249449,
1249453,
1251237,
},
["Schiacciamento Sonico"] = {
467501,
467510,
467560,
467564,
467565,
},
["Proteggifatuo"] = {
467521,
},
["Discesa Assordante"] = {
467537,
467580,
467583,
467584,
467991,
467992,
473260,
1217928,
},
["Strada dell'Acquedotto"] = {
467546,
},
["Strada della Raffineria d'Azerite"] = {
467553,
467555,
},
["[DNT]Ping Faerin Soldier and Beggar (LAG)"] = {
467556,
},
["[DNT]Ping Faerin Sermon"] = {
467557,
},
["Dinamo"] = {
467558,
},
["[DNT] Anima Echo w/ Sparkles"] = {
467569,
},
["[DNT] Debug - Clear Mythic Shield"] = {
467573,
},
["Nube Nauseabonda"] = {
467574,
467576,
},
["11.0.7 Zona del Vuoto - Controllo Personaggio - Prendere le Redini"] = {
467579,
},
["Scheggia del Vuoto Instabile"] = {
467585,
467587,
},
["Pronta al Balzo"] = {
467589,
467593,
},
["Lancio: Elfi"] = {
467590,
467591,
467592,
1214128,
1229053,
1285851,
},
["Detonazione della Scheggia del Vuoto"] = {
467594,
},
["Urto dello Zombi"] = {
467596,
467597,
},
["Torcia di Forgiascura"] = {
467601,
467607,
467622,
},
["Cannone Sonoro"] = {
467602,
467606,
467615,
469380,
},
["[DNT] Laser Temp Cosmetics"] = {
467610,
},
["Barriera Mentale"] = {
467616,
},
["[DNT] Spellvis for Scent Trail"] = {
467617,
},
["[DNT] End of Any Story"] = {
467625,
},
["Pronta a Squarciare"] = {
467626,
467628,
},
["[DNT] End of Story 01"] = {
467627,
},
["[DNT] End of Story 02"] = {
467629,
},
["[DNT] End of Story 03"] = {
467630,
},
["Vista Eterea"] = {
467633,
467634,
467636,
},
["Raddoppiamento"] = {
467635,
1216565,
1216569,
},
["Braciere di Forgiascura"] = {
467640,
467643,
467645,
467649,
469950,
},
["Rintocco della Campana"] = {
467644,
1232992,
},
["[Do not use][DNT]Whirlwind"] = {
467648,
467653,
467701,
468967,
471719,
471743,
},
["[DNT] Aggro Collector"] = {
467658,
},
["[DNT] Warning Collector"] = {
467660,
},
["Respinta d'Avvertimento"] = {
467662,
},
["Avvertimento del Collezionista"] = {
467664,
},
["Set: Stoffa del Pretendente Cremisi"] = {
467668,
},
["Set: Cuoio del Pretendente Cremisi"] = {
467669,
},
["Set: Maglia del Pretendente Cremisi"] = {
467670,
},
["Set: Piastre del Pretendente Cremisi"] = {
467671,
},
["Set: Armatura da Cavaliere della Morte del Gladiatore Cremisi"] = {
467672,
},
["Set: Armatura da Cacciatore di Demoni del Gladiatore Cremisi"] = {
467673,
},
["Set: Armatura da Druido del Gladiatore Cremisi"] = {
467674,
},
["Set: Armatura da Evocatore del Gladiatore Cremisi"] = {
467675,
},
["Set: Armatura da Cacciatore del Gladiatore Cremisi"] = {
467676,
},
["Set: Armatura da Mago del Gladiatore Cremisi"] = {
467677,
},
["Set: Armatura da Monaco del Gladiatore Cremisi"] = {
467678,
},
["Set: Armatura da Paladino del Gladiatore Cremisi"] = {
467679,
},
["Set: Armatura da Sacerdote del Gladiatore Cremisi"] = {
467680,
},
["Set: Armatura da Ladro del Gladiatore Cremisi"] = {
467681,
},
["Set: Armatura da Sciamano del Gladiatore Cremisi"] = {
467682,
},
["Set: Armatura da Stregone del Gladiatore Cremisi"] = {
467683,
},
["Set: Armatura da Guerriero del Gladiatore Cremisi"] = {
467684,
},
["Set: Armatura da Cavaliere della Morte d'Élite del Gladiatore Cremisi"] = {
467685,
},
["Set: Armatura da Cacciatore di Demoni d'Élite del Gladiatore Cremisi"] = {
467686,
},
["Set: Armatura da Druido d'Élite del Gladiatore Cremisi"] = {
467687,
},
["Set: Armatura da Evocatore d'Élite del Gladiatore Cremisi"] = {
467688,
},
["Set: Armatura da Cacciatore d'Élite del Gladiatore Cremisi"] = {
467689,
},
["Set: Armatura da Mago d'Élite del Gladiatore Cremisi"] = {
467690,
},
["Set: Armatura da Monaco d'Élite del Gladiatore Cremisi"] = {
467691,
},
["Set: Armatura da Paladino d'Élite del Gladiatore Cremisi"] = {
467692,
},
["Set: Armatura da Sacerdote d'Élite del Gladiatore Cremisi"] = {
467693,
},
["Set: Armatura da Ladro d'Élite del Gladiatore Cremisi"] = {
467694,
},
["Set: Armatura da Sciamano d'Élite del Gladiatore Cremisi"] = {
467695,
},
["Set: Armatura da Stregone d'Élite del Gladiatore Cremisi"] = {
467696,
},
["Set: Armatura da Guerriero d'Élite del Gladiatore Cremisi"] = {
467697,
},
["Arsenale: Armi del Pretendente Cremisi"] = {
467698,
},
["Arsenale: Armi del Gladiatore Cremisi"] = {
467699,
},
["Arsenale: Armi d'Élite del Gladiatore Cremisi"] = {
467700,
},
["Completo Meccanico ZX-11100"] = {
467705,
},
["[DNT]Refuge Point Entrance Kill Credit"] = {
467707,
},
["Affondo a Fondo"] = {
467709,
},
["[DNT]Aelthayste Walk Event"] = {
467710,
},
["Assalto Virtuoso"] = {
467717,
},
["Frecce Cupe"] = {
467718,
467749,
},
["Linea Meccalucertola"] = {
467734,
467744,
},
["Canonizzato"] = {
467750,
467759,
467761,
},
["Piazzamento Trivella"] = {
467755,
467756,
467757,
467758,
469955,
471465,
},
["[DNT] Debug - Spawn TRAP (Zero Power)"] = {
467760,
},
["Lanterna del Vrykul Ribelle"] = {
467767,
472360,
},
["[DNT] Debug - Spawn TRAP (Half Power)"] = {
467770,
},
["Nuovo Compagno delle Scorribande"] = {
467772,
},
["Inseguimento Devoto"] = {
467773,
467779,
467780,
1224540,
1224541,
1289949,
1289951,
1289981,
},
["Paranocche Fuse di Capo"] = {
467774,
473626,
},
["Team Motorendo"] = {
467775,
1221293,
},
["Finito!"] = {
467776,
},
["Team Torq"] = {
467783,
1221300,
},
["Pilone di Sovraccarico"] = {
467784,
1215531,
1215548,
1215556,
1215807,
1215819,
1215820,
1215822,
1215823,
1215824,
1222985,
1222986,
1222987,
},
["Linea Gorilla"] = {
467785,
},
["Summon Scene (DNT)"] = {
467786,
},
["[DNT] Debug - Spawn TRAP (Near MAX Power)"] = {
467791,
},
["[DNT] Lorewalking Teleport to Drustvar"] = {
467795,
},
["Teletrasporto: Acquedotto"] = {
467798,
},
["Incinerator"] = {
467802,
467811,
467817,
467822,
},
["Evocazione: Manta del Mana"] = {
467806,
},
["Impostazione Mappa Chiave del Potere: Operazione: Paratoia"] = {
467808,
},
["[DNT] Lorewalking Teleport to Freehold"] = {
467812,
},
["Carica d'Intercettazione"] = {
467815,
1277785,
},
["[Do not Use][DNT]Chase"] = {
467816,
},
["[DNT] Lorewalking Teleport to Vol'dun"] = {
467825,
},
["11.0.7 Zona del Vuoto - Immobilizzazione"] = {
467838,
},
["Summon Golem[DNT]"] = {
467842,
},
["[DNT] Echo Area Visual"] = {
467843,
},
["Fuoriuscita d'Olio"] = {
467844,
1215673,
1215674,
1216332,
1216333,
1216441,
1218516,
},
["[DNT] Summon Xal'atath"] = {
467850,
},
["Possesso Bomba del Vuoto"] = {
467851,
},
["[ph] Detonate Void Bomb"] = {
467854,
},
["Faction Override - Horde (DNT)"] = {
467855,
},
["[DNT] Void Sapperbot - Spawn Cosmetics"] = {
467856,
},
["Ripresa delle Redini"] = {
467857,
467859,
},
["Insaponatore dell'Alba"] = {
467860,
467865,
467872,
467874,
467979,
467984,
},
["Battaglia di Cibo"] = {
467862,
467876,
},
["Ballo con Ronzio"] = {
467867,
467977,
467980,
},
["Trappola dei Desertici"] = {
467869,
},
["[DNT] Kill Guard"] = {
467878,
},
["[DNT] Arcane Shot Cosmetic - Impact"] = {
467881,
},
["Richiamo dei Non Morti"] = {
467886,
468018,
468022,
},
["Gnamme"] = {
467887,
},
["Carica Penitente"] = {
467890,
467915,
1300843,
1300849,
1300850,
1300851,
1301141,
},
["[DNT] Wind Dissolve + Transform Invis Stalker"] = {
467893,
},
["Antorus, il Trono Infuocato"] = {
467894,
},
["Zona Antigravità"] = {
467895,
467898,
},
["Corda d'Ebano"] = {
467897,
},
["Il Più Grande Ammiratore di Motorendo"] = {
467901,
},
["Il Più Grande Ammiratore di Torq"] = {
467903,
},
["POTENZIAMENTO"] = {
467904,
},
["INGRANDIMENTO"] = {
467905,
},
["Vuoto Putrescente"] = {
467907,
},
["Polvere Cupa"] = {
467911,
467912,
467913,
467914,
467922,
472084,
},
["Intriso di Veleno"] = {
467918,
},
["Cassa della Razzomobile"] = {
467920,
},
["Dovere Ravvivato"] = {
467921,
467932,
467933,
},
["Dissolvimento della Fenditura del Vuoto"] = {
467923,
},
["Super Imbottito"] = {
467924,
467925,
},
["Cavo Sotto Tensione"] = {
467926,
467927,
467928,
468021,
472982,
472988,
472993,
473005,
473020,
},
["Acqua del Sostentamento"] = {
467931,
},
["Tempesta Purificante"] = {
467935,
468546,
},
["Meccalucertola Sconfitta"] = {
467940,
},
["Set: Stoffa del Pretendente d'Ossidiana"] = {
467943,
},
["Set: Cuoio del Pretendente d'Ossidiana"] = {
467944,
},
["Set: Maglia del Pretendente d'Ossidiana"] = {
467945,
},
["Set: Piastre del Pretendente d'Ossidiana"] = {
467946,
},
["Set: Armatura da Cavaliere della Morte del Gladiatore d'Ossidiana"] = {
467947,
},
["Set: Armatura da Cacciatore di Demoni del Gladiatore d'Ossidiana"] = {
467948,
},
["Set: Armatura da Druido del Gladiatore d'Ossidiana"] = {
467949,
},
["Set: Armatura da Evocatore del Gladiatore d'Ossidiana"] = {
467950,
},
["Set: Armatura da Cacciatore del Gladiatore d'Ossidiana"] = {
467951,
},
["Set: Armatura da Mago del Gladiatore d'Ossidiana"] = {
467952,
},
["Set: Armatura da Monaco del Gladiatore d'Ossidiana"] = {
467953,
},
["Set: Armatura da Paladino del Gladiatore d'Ossidiana"] = {
467954,
},
["Set: Armatura da Sacerdote del Gladiatore d'Ossidiana"] = {
467955,
},
["Set: Armatura da Ladro del Gladiatore d'Ossidiana"] = {
467956,
},
["Set: Armatura da Sciamano del Gladiatore d'Ossidiana"] = {
467957,
},
["Set: Armatura da Stregone del Gladiatore d'Ossidiana"] = {
467958,
},
["Set: Armatura da Guerriero del Gladiatore d'Ossidiana"] = {
467959,
},
["Set: Armatura da Cavaliere della Morte d'Élite del Gladiatore d'Ossidiana"] = {
467960,
},
["Set: Armatura da Cacciatore di Demoni d'Élite del Gladiatore d'Ossidiana"] = {
467961,
},
["Set: Armatura da Druido d'Élite del Gladiatore d'Ossidiana"] = {
467962,
},
["Set: Armatura da Evocatore d'Élite del Gladiatore d'Ossidiana"] = {
467963,
},
["Set: Armatura da Cacciatore d'Élite del Gladiatore d'Ossidiana"] = {
467964,
},
["Set: Armatura da Mago d'Élite del Gladiatore d'Ossidiana"] = {
467965,
},
["Set: Armatura da Monaco d'Élite del Gladiatore d'Ossidiana"] = {
467966,
},
["Set: Armatura da Paladino d'Élite del Gladiatore d'Ossidiana"] = {
467967,
},
["Set: Armatura da Sacerdote d'Élite del Gladiatore d'Ossidiana"] = {
467968,
},
["Set: Armatura da Ladro d'Élite del Gladiatore d'Ossidiana"] = {
467969,
},
["Set: Armatura da Sciamano d'Élite del Gladiatore d'Ossidiana"] = {
467970,
},
["Set: Armatura da Stregone d'Élite del Gladiatore d'Ossidiana"] = {
467971,
},
["Set: Armatura da Guerriero d'Élite del Gladiatore d'Ossidiana"] = {
467972,
},
["Arsenale: Armi del Gladiatore d'Ossidiana"] = {
467973,
467974,
},
["s[DNT] chloe movement force test"] = {
467981,
},
["Salvataggio del Giudice Landro"] = {
467985,
467986,
468007,
468010,
1223583,
},
["Camuffamento da Gangster di Cavafonda"] = {
467987,
},
["[DNT] Codex Spawn Cosmetic Visual"] = {
467989,
},
["Gorilla Sconfitto"] = {
467993,
},
["Anima Pura"] = {
467996,
},
["Scatto Ribollente"] = {
468002,
},
["[DNT] Sonic Screen FX"] = {
468004,
470394,
},
["Arsenale: Armi d'Élite del Gladiatore d'Ossidiana"] = {
468006,
},
["[DNT] Codex Overloaded Cosmetic Visual"] = {
468011,
468014,
468015,
468020,
},
["<DNT> Trading Post Credit"] = {
468013,
},
["Missile da Schiena"] = {
468016,
},
["Runa Tempestosa del Lanciarune"] = {
468033,
472636,
472637,
},
["Globo del Piegaonde Foscamarea"] = {
468034,
472336,
472337,
},
["Teschio del Pirata Maledetto"] = {
468035,
472228,
472232,
},
["[DNT] Chromie Stabilize Codex"] = {
468036,
},
["Borsa Trionfale di Emblemi di Cavafonda Intagliati"] = {
468040,
},
["Ping Bees (DNT)"] = {
468042,
},
["[DNT] Chromie Maintains Codex: Chromie"] = {
468043,
},
["Pacchetto Celebrativo di Emblemi di Cavafonda Runici"] = {
468045,
},
["[DNT] Trading Post Credit"] = {
468047,
1219007,
1288423,
1288435,
},
["Ping Bees Done (DNT)"] = {
468051,
},
["Grido di Adunata"] = {
468053,
468059,
468070,
468134,
468221,
469804,
469832,
470867,
472043,
472044,
472045,
472046,
1251211,
1251464,
1251472,
1283271,
},
["Rampino Goblin"] = {
468063,
468064,
},
["Robomagnete della Maestra dei Rottami"] = {
468068,
},
["Sempre Più in Alto"] = {
468073,
},
["Balzo dallo Zeppelin"] = {
468081,
},
["[DNT] Send Event - Q02 Accepted"] = {
468082,
},
["[DNT] Beckon"] = {
468083,
},
["Set: Stoffa del Pretendente Verdeggiante"] = {
468085,
},
["Set: Cuoio del Pretendente Verdeggiante"] = {
468086,
},
["Set: Maglia del Pretendente Verdeggiante"] = {
468087,
},
["Set: Piastre del Pretendente Verdeggiante"] = {
468088,
},
["Set: Armatura da Cavaliere della Morte del Gladiatore Verdeggiante"] = {
468089,
},
["Set: Armatura da Cacciatore di Demoni del Gladiatore Verdeggiante"] = {
468090,
},
["Set: Armatura da Druido del Gladiatore Verdeggiante"] = {
468091,
},
["Set: Armatura da Evocatore del Gladiatore Verdeggiante"] = {
468092,
},
["Set: Armatura da Cacciatore del Gladiatore Verdeggiante"] = {
468093,
},
["Set: Armatura da Mago del Gladiatore Verdeggiante"] = {
468094,
},
["Set: Armatura da Monaco del Gladiatore Verdeggiante"] = {
468095,
},
["Set: Armatura da Paladino del Gladiatore Verdeggiante"] = {
468096,
},
["Set: Armatura da Sacerdote del Gladiatore Verdeggiante"] = {
468097,
},
["Set: Armatura da Ladro del Gladiatore Verdeggiante"] = {
468098,
},
["Set: Armatura da Sciamano del Gladiatore Verdeggiante"] = {
468099,
},
["Set: Armatura da Stregone del Gladiatore Verdeggiante"] = {
468100,
},
["Set: Armatura da Guerriero del Gladiatore Verdeggiante"] = {
468101,
},
["Set: Armatura da Cavaliere della Morte d'Élite del Gladiatore Verdeggiante"] = {
468102,
},
["Set: Armatura da Cacciatore di Demoni d'Élite del Gladiatore Verdeggiante"] = {
468103,
},
["Set: Armatura da Druido d'Élite del Gladiatore Verdeggiante"] = {
468104,
},
["Set: Armatura da Evocatore d'Élite del Gladiatore Verdeggiante"] = {
468105,
},
["Set: Armatura da Cacciatore d'Élite del Gladiatore Verdeggiante"] = {
468106,
},
["Set: Armatura da Mago d'Élite del Gladiatore Verdeggiante"] = {
468107,
},
["Set: Armatura da Monaco d'Élite del Gladiatore Verdeggiante"] = {
468108,
},
["Set: Armatura da Paladino d'Élite del Gladiatore Verdeggiante"] = {
468109,
},
["Set: Armatura da Sacerdote d'Élite del Gladiatore Verdeggiante"] = {
468110,
},
["Set: Armatura da Ladro d'Élite del Gladiatore Verdeggiante"] = {
468111,
},
["Set: Armatura da Sciamano d'Élite del Gladiatore Verdeggiante"] = {
468112,
},
["Set: Armatura da Stregone d'Élite del Gladiatore Verdeggiante"] = {
468113,
},
["Set: Armatura da Guerriero d'Élite del Gladiatore Verdeggiante"] = {
468114,
},
["Arsenale: Armi del Gladiatore Verdeggiante"] = {
468115,
468116,
},
["Arsenale: Armi d'Élite del Gladiatore Verdeggiante"] = {
468117,
},
["Echi Risonanti"] = {
468119,
468120,
472714,
1213814,
1218694,
1221441,
},
["Domanda"] = {
468124,
1215711,
1242675,
1263291,
1281995,
1295002,
1295242,
1295250,
1295326,
1322965,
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
["[DNT] Debug - Amplification Sequence"] = {
468132,
},
["[DNT] Tracking: Identified Rogue's Thistle"] = {
468137,
},
["[DNT] Tracking: Identified Banana Rum Berries"] = {
468138,
},
["[DNT] Tracking: Identified Fire Breathing Chili Sac"] = {
468139,
},
["[DNT] Tracking: Identified Koatin's OIl"] = {
468140,
},
["[DNT] Tracking: Identified Deadwind Catfish"] = {
468141,
},
["[DNT] Tracking: Identified Giant Growth Fish"] = {
468142,
},
["[DNT] Tracking: Identified Sholazar Nettles"] = {
468143,
},
["[DNT] Tracking: Identified Highland Crawdaddies"] = {
468144,
},
["Bua che Brucia"] = {
468145,
},
["Borsello di Emblemi di Cavafonda Logori"] = {
468148,
},
["[DNT] Ping Duelist Boss"] = {
468150,
},
["Borsa di Emblemi di Cavafonda Intagliati"] = {
468151,
474279,
},
["Pacchetto di Emblemi di Cavafonda Runici"] = {
468153,
},
["Aggregato Glorioso di Emblemi di Cavafonda Dorati"] = {
468158,
},
["11.1 UM - LS03 - Q02 - Alley -> Vendor Full Path Version"] = {
468160,
},
["11.1 UM - LS03 - Q02 - CREDIT: Rat Underground Travel"] = {
468161,
},
["Ascia del Leviatano"] = {
468162,
473656,
},
["Generic - Alpha 0% - No Aggro (30s) [DNT]"] = {
468163,
},
["Consegna Atto di Proprietà del Gallagio"] = {
468171,
470946,
},
["Colpo a Pallettoni"] = {
468173,
468176,
468933,
},
["[DNT] Summon Voidfire"] = {
468178,
},
["Fegato Tritato"] = {
468180,
468182,
},
["Pulling"] = {
468185,
},
["Reven"] = {
468186,
},
["11.1 UM - LS03 - Q02 - Alley -> Vendor Abbreviated Path Version"] = {
468188,
},
["Rat Burrow - Alpha 0% - No Aggro (30s) [DNT]"] = {
468189,
},
["[DNT] Teleport to Burrow Exit"] = {
468191,
},
["Cos'è Questo Ticchettio?"] = {
468193,
},
["Respinta Veicolo"] = {
468203,
},
["Serpente Celeste Ligneo"] = {
468205,
},
["Fuoco Incendiario"] = {
468207,
468214,
468216,
468223,
468486,
468487,
468489,
468490,
},
["Vulnerabilità Individuata"] = {
468210,
1213370,
1213371,
1213372,
},
["[DNT]Zeppelin"] = {
468212,
},
["Utilizzo Invenzione"] = {
468213,
},
["Serpentello Celeste Ligneo"] = {
468228,
},
["Taglio dei Prezzi"] = {
468229,
},
["Impeto Sommerso"] = {
468231,
468232,
468250,
},
["[DNT]Switch Phase"] = {
468238,
},
["[Do not Use][DNT]Explosive Smash"] = {
468239,
},
["Throw Leftovers [DNT]"] = {
468241,
},
["Controllo Luogo"] = {
468243,
468244,
468419,
468420,
468423,
468424,
},
["Ricerca Nuova Posizione Alveare"] = {
468251,
},
["[Do not Use][DNT]PH.Summon"] = {
468257,
},
["Throw Oil [DNT]"] = {
468259,
},
["Throw Wrench [DNT]"] = {
468265,
},
["Diga!"] = {
468276,
468608,
},
["Su i Piedi!"] = {
468290,
},
["Sdraio Comoda"] = {
468291,
},
["Opaco"] = {
468292,
},
["[DNT] Pillow"] = {
468296,
},
["Risolutezza di Azeroth"] = {
468302,
},
["[DNT]Place Posters Kill Credit"] = {
468305,
},
["11.1 UM - LS03 - Q02 - Vendor -> Alley Abbreviated Path Version"] = {
468306,
},
["[DNT] Teleport to Burrow Entrance"] = {
468308,
},
["Favore di Pescelatta"] = {
468311,
},
["\"Applied Mixology\" - Finalize the concoction - Kill Credit with Label - Azerite Powder [DNT]"] = {
468313,
},
["\"Applied Mixology\" - Use Azerite Powder Controller [DNT]"] = {
468319,
},
["Succhiamana di Karazhan"] = {
468338,
},
["Rovistamento nello Zaino..."] = {
468340,
},
["[DNT] Hey Everyone"] = {
468346,
},
["Tappeto Volante Incantato"] = {
468353,
},
["Violazione Mentale"] = {
468355,
},
["\"Applied Mixology\" - Use Mana Cell Energy Controller [DNT]"] = {
468356,
},
["\"Applied Mixology\" - Use Void Essence Controller [DNT]"] = {
468357,
},
["Attivazione Fenditura"] = {
468366,
},
["Guida della Sedia"] = {
468374,
1252023,
1264958,
},
["Conversation Aura: Talk/Question/Salute [DNT]"] = {
468384,
},
["[DNT]Ping Goblin HOA for Chance Say Random"] = {
468389,
},
["Scena dell'Oratore"] = {
468390,
},
["Puntaspilli"] = {
468392,
},
["[DNT] Subwoofer Visual State"] = {
468396,
},
["Queen's Guardian [DNT]"] = {
468402,
468403,
},
["Impalamento Brutale"] = {
468405,
},
["Aggiornamento Regina"] = {
468406,
468410,
},
["Segnale Regina"] = {
468413,
},
["Colpo di Vento Perfetto"] = {
468421,
468429,
468435,
468444,
474736,
474739,
474749,
474762,
474769,
734277,
1213180,
1251788,
1251798,
1280001,
},
["Centro della Guardaboschi"] = {
468426,
},
["Barile di Beni"] = {
468432,
468437,
472292,
},
["Vento Vorticante"] = {
468439,
468440,
468442,
471805,
1213229,
1213233,
1279961,
1279996,
},
["Bau!"] = {
468449,
1238814,
1241247,
},
["Oltre la Tomba"] = {
468450,
1289360,
},
["Sanctum del Dominio"] = {
468451,
},
["Peso del Fardello"] = {
468454,
},
["[DNT] Despawn Passengers"] = {
468470,
},
["[DNT] Anima Echo v3"] = {
468476,
},
["[DNT] Wayshrine Sparkle"] = {
468480,
},
["Infusione Nuova Bevanda Energetica"] = {
468496,
},
["[DNT] Floating Book Aura"] = {
468497,
},
["Prova dell'Ascia"] = {
468501,
},
["[DNT] Soulbinder Boss Cosmetic"] = {
468502,
},
["[DNT] Cultivated Poisons"] = {
468506,
},
["Alleria Windrunner"] = {
468510,
468511,
},
["[DNT] Trading Post Tracking - Photo Booth"] = {
468514,
},
["[DNT] Trading Post Tracking - Vista Point Prop"] = {
468515,
},
["\"Applied Mixology\" - Azerite Powder Use Visual [DNT]"] = {
468516,
},
["[DNT] Aura Animkit - Open -> Stand Loop"] = {
468517,
},
["Sferzata di Miasma"] = {
468518,
},
["\"Applied Mixology\" - Mana Cell Energy Use Visual [DNT]"] = {
468519,
},
["Tempesta Vorticante"] = {
468520,
468521,
468524,
},
["\"Applied Mixology\" - Finalize the concoction - Kill Credit with Label - Mana Cell Energy [DNT]"] = {
468522,
},
["[DNT] Echo Device Missile Cosmetic"] = {
468525,
},
["\"Applied Mixology\" - Void Essence Use Visual [DNT]"] = {
468527,
},
["\"Applied Mixology\" - Finalize the concoction - Kill Credit with Label - Void Essence [DNT]"] = {
468529,
},
["[DNT] Echo Device Trail Scene"] = {
468530,
},
["[DNT] Boost Bunny Aura"] = {
468542,
},
["ReverseCast: Challenge Alpha [DNT]"] = {
468547,
468548,
},
["[DNT] Trading Post Traker - Anniversary Title Obtained"] = {
468550,
},
["Evocazione: Ramingo del Locus"] = {
468551,
},
["Non Ancora Morto"] = {
468565,
},
["Speranza Forgiata"] = {
468566,
},
["Assalto di Ferrovile"] = {
468569,
},
["Alfiere delle Tempeste"] = {
468571,
},
["Lava Eruttante"] = {
468574,
468615,
},
["Disastro Previsto"] = {
468575,
468802,
468818,
468820,
470484,
},
["Shattering Sweep [DNT]"] = {
468576,
468577,
},
["Frantumazione Doppia"] = {
468579,
468580,
},
["[DNT] Quest End/Abandoned"] = {
468582,
},
["[DNT] Cone Slash"] = {
468583,
},
["Sferzata Potenziante"] = {
468585,
},
["[DNT] Trading Post Tracker - HS Game Complete"] = {
468586,
},
["Maledizione dei Naga"] = {
468589,
},
["[DNT] Darkfuse Demolitionist Cosmetic"] = {
468599,
},
["Detriti della Diga"] = {
468604,
468606,
},
["Glifo - Palmo della Tigre"] = {
468605,
},
["Playing Ball [DNT]"] = {
468607,
473392,
1217089,
},
["Glyph Dummy Aura"] = {
468609,
},
["Cleanup After Cutscene MCS [DNT]"] = {
468610,
},
["[DNT]In Chains"] = {
468612,
},
["Scintilla Balzante"] = {
468613,
468616,
468618,
468619,
468647,
468648,
468844,
468845,
1218598,
},
["Ruggito Sprezzante"] = {
468617,
},
["Squartamento Maggiore"] = {
468623,
},
["Squarcio Maggiore"] = {
468624,
},
["Condotto Caricato"] = {
468625,
},
["[DNT] Water Cosmetic"] = {
468628,
},
["[DNT] Set World State"] = {
468629,
},
["KC: Civilian Rescued [DNT]"] = {
468634,
},
["[DNT] Tripwire"] = {
468636,
1242833,
1257118,
},
["[DNT] Tripwire Beam"] = {
468637,
},
["Filo Esplosivo dei Desertici"] = {
468640,
},
["[DNT]Q01 Belx Proxy Convo"] = {
468641,
},
["[DNT] Ping Tripwire Creator"] = {
468642,
1257120,
},
["[DNT] Attune Fizzle"] = {
468645,
},
["[DNT] Attune Success"] = {
468646,
},
["Disarmo Filo Esplosivo"] = {
468650,
},
["Bombardamento di Sangue Nero"] = {
468651,
470302,
},
["Indicazione"] = {
468652,
},
["[DNT]Summon Keets"] = {
468657,
},
["Massacro Elementale"] = {
468658,
468660,
472312,
},
["[DNT]Keets Explsion"] = {
468662,
},
["Calamità Elementale"] = {
468663,
468665,
},
["[DNT]Keets Explosion Do Not Use"] = {
468664,
},
["[DNT]Explosion Effect"] = {
468669,
},
["Sotterranei di Roccianera (Incursione Normale)"] = {
468675,
468676,
},
["Granchesplosione"] = {
468679,
468680,
},
["[DNT] Attune Explode"] = {
468681,
},
["Scanner di Cristalli Potenziato"] = {
468682,
471161,
},
["Brugola a Boomerang"] = {
468691,
},
["Dinamite di Ferroscuro"] = {
468692,
468795,
468796,
},
["Distruzione Incontrollata"] = {
468694,
469708,
},
["Faretra in Pelle di Serpente"] = {
468695,
},
["[DNT]Darkfuse Smuggler Attack"] = {
468699,
},
["Assalti Serpentini"] = {
468701,
1282710,
},
["[DNT] Can See Renzik and Gazlowe End Loc 2"] = {
468702,
},
["Ritmo Serpentino"] = {
468703,
},
["Benedizione Serpentina"] = {
468704,
},
["[DNT] Floating Projections Bronze Effects - Tanaris"] = {
468706,
},
["[DNT] Chromie Changes Codex CDI"] = {
468708,
},
["[DNT]Summon Glizza"] = {
468709,
},
["[DNT]Summon Razi"] = {
468711,
},
["[DNT] Pamsy's Crew"] = {
468712,
},
["[DNT] Chromie Changes Codex CDI - Passenger"] = {
468715,
},
["Poltiglia Schifolosa"] = {
468716,
468721,
},
["Accensione Astrale"] = {
468717,
},
["Balloon Burst (DNT)"] = {
468718,
474648,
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
["Carica di Nitronite"] = {
468727,
},
["Mug al Comando"] = {
468728,
},
["Contusione Appiccicosa"] = {
468730,
468734,
},
["[DNT] Summon Gold-Crazed Creatures"] = {
468731,
},
["Apertura Cassa di Oggetti Smarriti"] = {
468732,
},
["Corno di Requie del Martello"] = {
468739,
},
["[DNT] Push Loot: Lost & Found Chest"] = {
468742,
},
["Stelle Turbinanti"] = {
468743,
},
["[DNT] Ping Vrykul Area Trigger"] = {
468744,
},
["Forza Cristallina"] = {
468745,
},
["Bazooka Visual (DNT)"] = {
468752,
},
["[DNT] Crystalline Zap Visual"] = {
468753,
},
["Folgore Cristallina"] = {
468754,
},
["Colpo di Bazooka"] = {
468755,
468756,
1225223,
},
["Bazooka Ping (DNT)"] = {
468760,
},
["Urto a Spruzzo"] = {
468765,
},
["Special Assignment Unlocked"] = {
468772,
},
["[DNT] Ping Inert Guard Area Trigger"] = {
468786,
},
["Vrykul Spawn [DNT]"] = {
468787,
},
["[DNT] Cosmetic - Rummage Dirt"] = {
468788,
},
["Gigamorte"] = {
468791,
},
["Zee al Comando"] = {
468794,
},
["Fascia Verde"] = {
468797,
},
["Trucchi"] = {
468801,
},
["Sollevazione Viscosa"] = {
468803,
},
["[DNT] Ride Mana Ray"] = {
468804,
470256,
},
["Gigascossa"] = {
468811,
468812,
468813,
468815,
468824,
468831,
468863,
469083,
469084,
},
["[DNT] Ping Duelists"] = {
468819,
},
["[DNT] Ping Duelists - On Death/Leave Combat"] = {
468821,
},
["Scaccia le Ombre"] = {
468827,
},
["[DNT] Kill Credit: Open Chest"] = {
468834,
},
["[DNT]Q02 Turn In Proxy Convo"] = {
468835,
},
["Scintille Balzanti"] = {
468841,
468846,
},
["Cheer on Cast [DNT]"] = {
468847,
},
["Bibita"] = {
468855,
468857,
},
["[DNT]Flag Tracking Quest - Cauldron"] = {
468856,
},
["[DNT]Flag Tracking Quest - Abandoned Toolbox"] = {
468858,
},
["[DNT]Flag Tracking Quest - Unsupervised Takeout"] = {
468859,
},
["[DNT]Flag Tracking Quest - Golf Club"] = {
468860,
},
["[DNT]Flag Tracking Quest - Cocktail"] = {
468861,
},
["[DNT]Flag Tracking Quest - Kaja Cooler"] = {
468864,
},
["[DNT]Flag Tracking Quest - Barbecue"] = {
468865,
},
["[DNT]Flag Tracking Quest - Cards"] = {
468866,
},
["Ascensore Deluxe"] = {
468868,
},
["[DNT] Use Spring Taxi"] = {
468870,
468871,
},
["Asfalto Rosso"] = {
468872,
469794,
469829,
1263617,
},
["Trigger Event"] = {
468875,
},
["Summon Vrykul [DNT]"] = {
468876,
469366,
},
["Xal'atath teleporting"] = {
468878,
},
["Trema e Seda"] = {
468886,
468907,
468920,
470656,
},
["\"Market Research\" - Hips Stand and Drink [DNT]"] = {
468905,
},
["Risveglio Memorico"] = {
468906,
1217307,
},
["[DNT]Summon 3 Minus Slimes"] = {
468910,
},
["[DNT]Summon Random Slimes"] = {
468911,
},
["Spaccatimpani"] = {
468915,
},
["[DNT] Stave Bunny - Maintain Summon"] = {
468916,
},
["[DNT] Stave Bunny - Summon"] = {
468917,
},
["[DNT] Start Heaps Arrival Conversation"] = {
468918,
},
["[DNT]Summon 2 Regular Slimes"] = {
468921,
},
["[DNT]Summon 1 Big Slime"] = {
468922,
},
["Ordine Implacabile"] = {
468931,
468935,
},
["Batosta con Chiave Meccanica"] = {
468932,
},
["Fungo Cercasole"] = {
468936,
468938,
1280212,
},
["[DNT] Abandoned Quest: Lost & Found"] = {
468937,
},
["[DNT] In Own Plot"] = {
468939,
},
["SILENZIO!"] = {
468940,
},
["Dissigillo"] = {
468941,
1223691,
1223692,
1265303,
},
["[DNT] Stave Bunny Target - Maintain Summon"] = {
468943,
},
["[DNT] Stave Bunny Target - Summon"] = {
468944,
},
["Vrykul Spawn Memory Test [DNT]"] = {
468950,
},
["[DNT] Teleport Random"] = {
468956,
},
["Sguardo Basso"] = {
468957,
},
["Palla delle Meraviglie"] = {
468958,
468968,
468970,
470762,
473032,
473034,
473040,
},
["Impatto Astronomico"] = {
468960,
},
["[Do not use][DNT]Ferocious Slam"] = {
468972,
},
["Berserk [DNT]"] = {
468973,
},
["Decibel Strillanti"] = {
468980,
470701,
},
["[DNT] Remove Item: Well-Worn Journal"] = {
468992,
},
["[DNT]Phase Joseph Kill Credit"] = {
468996,
},
["[DNT] Spawn Wave Bunnies"] = {
468998,
},
["Condotti Lamentosi"] = {
469001,
469002,
},
["Cannone della Guardia dell'Ombra"] = {
469003,
},
["Bufera di Stelle"] = {
469004,
},
["[DNT] Remove Item: Jade Amulet"] = {
469007,
},
["Scialuppa della Guardia dell'Ombra"] = {
469011,
},
["[DNT] Remove Item: Potion Bottle"] = {
469013,
},
["Ralia Cacciasogni"] = {
469014,
},
["Mantenimento Committente Ingredienti"] = {
469017,
},
["[DNT] Remove Item: Mechanical Mouse"] = {
469018,
},
["[DNT] Remove Item: Ivory Locket"] = {
469019,
},
["[DNT] Mech Electric VFX"] = {
469022,
1217966,
},
["[DNT] Q07a - Echoes Visible"] = {
469027,
},
["Sinfonia di Grida"] = {
469030,
},
["Sguardo di Terrore"] = {
469031,
469032,
},
["Parola d'Ombra: Ansia"] = {
469034,
469035,
469099,
471266,
471268,
},
["Crescendo di Terrore"] = {
469038,
},
["Spasmo di Panico"] = {
469039,
},
["[DNT] Echo Surveyor Blastoff"] = {
469040,
},
["Tortura Agonizzante"] = {
469041,
469074,
469108,
469117,
469124,
},
["[DNT] Interrupt Proc"] = {
469042,
},
["Scheggia Rovente"] = {
469043,
469052,
472333,
},
["Apply Goblin Mask [DNT]"] = {
469044,
},
["Titolo della Celebrazione di Bronzo: Prospettore del Nucleo Ardente"] = {
469046,
},
["Titolo della Celebrazione di Bronzo: Laureato di Karazhan"] = {
469048,
},
["[DNT] Board Game Cosmetic"] = {
469050,
},
["On Quest Accept - Alleria Windrunner"] = {
469071,
},
["Ombre Congelate"] = {
469072,
},
["[DNT] Battlefield Explosion - Trigger Random Explosion"] = {
469078,
},
["[DNT] Battlefield Explosion - 001"] = {
469089,
},
["Protezione Luminosa"] = {
469095,
469098,
},
["[DNT] Can Start Q07/08 Conversation"] = {
469096,
},
["[DNT] Start Q07/08 Conversation"] = {
469097,
},
["[DNT] Trigger on Missle"] = {
469100,
},
["[DNT] Battlefield Explosion - 002"] = {
469102,
},
["[DNT] Battlefield Explosion - 003"] = {
469103,
},
["[DNT] Battlefield Explosion - 004"] = {
469104,
},
["Runa dei Vrykul"] = {
469109,
469111,
},
["[DNT] Battlefield Explosion - 005"] = {
469116,
},
["[DNT]Q09 Proxy Convo"] = {
469118,
},
["Scioglifaccia"] = {
469119,
},
["Assenza Cristallina"] = {
469120,
},
["[DNT] Chromie Transforms"] = {
469125,
},
["Sparizione Periodica Oggetto di Gioco"] = {
469130,
470622,
},
["Accordo Potente"] = {
469136,
469137,
},
["[DNT] Close to Durzan"] = {
469164,
},
["[DNT] Cancel Close to Durzan"] = {
469165,
},
["\"Market Research\" - Bakishroth Clone Name Change [DNT]"] = {
469171,
},
["[DNT] Tuning Stave Bunny Visual"] = {
469175,
},
["[DNT] Can Start Q010/011 Conversation"] = {
469176,
},
["[DNT] Start Q010/011 Conversation"] = {
469177,
},
["[DNT] Summon Stave"] = {
469178,
},
["[DNT] Maintain - Summon Stave"] = {
469179,
},
["\"An Eye for Trouble\" - Bakishroth the Empowered Flavor Beam [DNT]"] = {
469185,
},
["Detriti Meccanici"] = {
469192,
},
["Etichetta del Razzo Demolitore J-16"] = {
469196,
},
["[DNT]Q013 Turn In Proxy Convo"] = {
469197,
},
["Razzo Demolitore J-16"] = {
469200,
469281,
469282,
},
["Recupero dall'Alto!"] = {
469205,
469408,
},
["[DNT]Chain Beam"] = {
469207,
},
["Clava Brutale"] = {
469213,
469214,
469215,
1219406,
1219407,
1219418,
1219419,
},
["[DNT] Visiting Neighbor Plot"] = {
469226,
},
["Cleanup After Cutscene FWT [DNT]"] = {
469240,
},
["Cleanup After Cutscene FID [DNT]"] = {
469241,
},
["[DNT] Summon Guard"] = {
469244,
},
["[DNT] Ping Big Kinook"] = {
469249,
},
["[DNT] Ping Lorewalker Cho"] = {
469250,
},
["[DNT] Ping Maru"] = {
469251,
},
["[DNT] Ping Reshad"] = {
469252,
},
["[DNT] Ping Jepetto"] = {
469253,
},
["Lettere"] = {
469255,
469256,
},
["[DNT] Inert Area Trigger"] = {
469264,
469267,
469268,
469269,
},
["[DNT] Summon Companion"] = {
469275,
},
["Sacrificio Degno"] = {
469279,
469283,
},
["Bobine Giganti"] = {
469286,
469293,
469295,
1219100,
1224378,
},
["[DNT] Leaky Gasket Interact"] = {
469288,
469289,
},
["Detonazione Gigante"] = {
469290,
469326,
469327,
471341,
471619,
1217953,
1218433,
},
["Summon Hyena - Sound Only"] = {
469291,
},
["Summon T0 Slime (3) [DNT]"] = {
469292,
},
["Summon T1 Slime (1) [DNT]"] = {
469294,
},
["Comandi Sabotati"] = {
469297,
1220669,
1220848,
},
["Summon Corpse Bird - Sound Only"] = {
469298,
},
["Apparizione Detriti"] = {
469300,
469323,
},
["Destriero della Libertà"] = {
469304,
},
["Trasporto Fuochi d'Artificio"] = {
469307,
},
["[DNT] Combat Role Unset"] = {
469310,
},
["[DNT] No Curio Selected"] = {
469315,
},
["Contro ogni Male"] = {
469317,
},
["Fiammata d'Epurazione"] = {
469318,
469572,
},
["Veicolo di Fuochi d'Artificio"] = {
469319,
},
["Protezione Virtuosa"] = {
469321,
},
["Espressione della Luce"] = {
469325,
},
["Ingredient A - Visuals"] = {
469336,
},
["Idromele Cinereo Infuso"] = {
469338,
},
["Ascia Avvolta nella Ragnatela"] = {
469339,
},
["Ascia del Custode delle Tombe"] = {
469341,
},
["Giglio d'Opale"] = {
469342,
},
["Perla di Giada"] = {
469343,
},
["Tuono Fuso"] = {
469344,
469346,
1220842,
},
["[DNT] Shadowcrown Suicide Spell"] = {
469354,
},
["Bomba Gigante Carica"] = {
469360,
469362,
469373,
469390,
469395,
1218500,
},
["[DNT] Trigger on Missile"] = {
469367,
},
["I'm Dead !(DNT)"] = {
469368,
},
["Carico Esplosivo"] = {
469375,
469377,
469378,
469384,
469592,
470047,
470049,
470158,
},
["Trasporto Pallabomba!"] = {
469381,
469412,
},
["Tocco della Pallabomba"] = {
469383,
1225112,
1225119,
1225120,
1225121,
},
["Bomba Gigante Trasportata"] = {
469387,
},
["Ferita Perforante"] = {
469391,
469393,
},
["Bassi Potenti"] = {
469392,
},
["11.1 Undermine - WQ - Simple 07 - Bilgewater - Credit and Aura Remove [DNT]"] = {
469394,
},
["Return Boomball - COSMETIC"] = {
469398,
},
["Riverbero Improvvisato"] = {
469399,
},
["[DNT] Wastelanders Dissolve Out"] = {
469401,
},
["[DNT] Sand Camera Effect"] = {
469402,
},
["[DNT] Sand Dissolve Long"] = {
469403,
},
["BOOM Gigante!"] = {
469404,
1223905,
},
["[DNT] Wastelanders Dissolve Out - No Anim"] = {
469406,
},
["[DNT] Moira Thaurissan"] = {
469407,
469418,
469437,
469448,
469450,
469501,
469502,
469503,
469504,
469505,
469506,
469507,
469508,
469509,
469510,
469511,
469512,
469513,
469514,
469515,
469516,
469517,
469518,
469519,
469520,
469522,
469523,
469524,
469525,
469526,
469527,
469528,
469529,
469530,
469531,
469532,
469533,
469534,
469535,
469536,
469538,
469539,
469540,
469541,
469542,
469543,
469544,
469545,
469546,
469547,
469549,
469550,
469551,
469552,
469553,
469554,
469555,
469556,
469557,
469558,
469559,
469560,
469561,
469562,
469563,
},
["Speroni Divini"] = {
469409,
},
["Giusta Ricompensa"] = {
469411,
469413,
},
["Portaluce"] = {
469416,
469421,
},
["[DNT] Tracking Quest: Learn Where Cooktholomew Bunked from Kelsey"] = {
469419,
},
["[DNT] Tracking Quest: Learn Where Cooktholomew Bunked from Mrs.G"] = {
469423,
},
["Rimozione Costume"] = {
469424,
},
["Onda Risonante"] = {
469425,
469426,
469427,
470964,
471221,
},
["Onde Risonanti"] = {
469429,
},
["Zefiro di Cyrce"] = {
469431,
470168,
},
["[DNT] Cosmetic - Emote Reading Book [5sec]"] = {
469432,
},
["[DNT] Force Kelsey Yance: Read a Book"] = {
469438,
},
["Guardia Ispirata"] = {
469439,
},
["Tregua Sacra"] = {
469445,
},
["Egida Assoluta"] = {
469447,
},
["PH.Cono"] = {
469449,
},
["[DNT] In Area"] = {
469451,
},
["Ingredient B - Visuals"] = {
469453,
},
["Ingredient C - Visuals"] = {
469462,
},
["[DNT] Fortune Marker - 02 - Face: 01 Ace"] = {
469464,
},
["[DNT] Fortune Marker - 02 - Face: 02 Two"] = {
469465,
},
["[DNT] Fortune Marker - 02 - Face: 03 Three"] = {
469466,
},
["[DNT] Fortune Marker - 02 - Face: 04 Four"] = {
469467,
},
["Ingredient D - Visuals"] = {
469468,
},
["[DNT] Fortune Marker - 02 - Face: 05 Five"] = {
469469,
},
["[DNT] Fortune Marker - 02 - Face: 06 Six"] = {
469470,
},
["[DNT] Fortune Marker - 02 - Face: 07 Seven"] = {
469471,
},
["[DNT] Fortune Marker - 02 - Face: 08 Eight"] = {
469472,
},
["Colpolesto Nero"] = {
469473,
469474,
469594,
469595,
469625,
},
["Portata Divina"] = {
469476,
},
["[DNT] Low Breath Warning"] = {
469477,
},
["Artigli di Poltiglia"] = {
469478,
469479,
469480,
472878,
},
["[DNT][DNT] Earthen Female Spyglass"] = {
469482,
},
["[DNT] Wastelander Dissolve In"] = {
469483,
},
["[DNT] Crate"] = {
469485,
},
["[DNT] Writ-weaver Dissolve In"] = {
469488,
},
["[DNT] Summoner Reverse Cast"] = {
469494,
},
["[DNT] Ping Stave Bunnies"] = {
469495,
},
["Aura della Caverna"] = {
469498,
469500,
},
["Taglio Virtuoso"] = {
469564,
469568,
},
["[DNT] Hammering"] = {
469565,
469567,
1260350,
},
["Controllo del Suono"] = {
469573,
469631,
},
["[DNT][DNT] Random Teleport"] = {
469574,
},
["Inhyldir la Maledetta"] = {
469589,
469590,
},
["[DNT] Ale Spill"] = {
469591,
469603,
},
["[DNT] Wastelanders Dissolve Out 02"] = {
469596,
},
["[DNT] Wind Dissolve + Transform Invis Stalker - Fast"] = {
469598,
},
["[DNT] Mopping"] = {
469600,
},
["Vortici Fiammeggianti"] = {
469608,
469621,
469633,
470175,
470190,
470212,
1251260,
1283558,
1283559,
1283561,
1283566,
1310119,
},
["Door VFX"] = {
469609,
},
["Zanna d'Ombra"] = {
469610,
},
["Stendardo degli Algari Temprato"] = {
469612,
},
["Stendardo degli Algari Stimato"] = {
469613,
},
["Stendardo degli Algari Svincolato"] = {
469614,
},
["[Stagione] Stendardo degli Algari"] = {
469615,
},
["Stendardo Prestigioso del Campione Forgiato"] = {
469616,
},
["Stendardo Prestigioso del Campione Stimato"] = {
469617,
},
["Stendardo Prestigioso del Campione Astrale"] = {
469618,
},
["[Stagione] Stendardo Prestigioso del Campione"] = {
469619,
},
["Ombra Strisciante"] = {
469620,
},
["Trasporto Mini Amplificatore"] = {
469639,
},
["Rilascio Mini Amplificatore"] = {
469640,
469641,
},
["Prova Arma"] = {
469645,
},
["Furia di Orweyna"] = {
469649,
469747,
469810,
473911,
473952,
473968,
},
["Troppo Entusiasmo..."] = {
469650,
469662,
1218045,
},
["Radici Distruttive"] = {
469654,
},
["Progresso Pozione"] = {
469655,
},
["Remove a Stack [DNT]"] = {
469656,
1270698,
1270777,
},
["Set: Vessillo del Vincolamagie di Ibernia"] = {
469657,
},
["Corazza Feroce del Berserker di Jotunheim"] = {
469658,
},
["Corazza Feroce dell'Araldo della Morte degli Ymirjar"] = {
469659,
},
["Set: Completo da Esploratore di Brunnhildar"] = {
469660,
},
["Set: Ornamenti dell'Inseguitore Drakkari"] = {
469661,
},
["Set: Paramenti dello Stregone Torvaluna"] = {
469663,
},
["Set: Divisa del Sacerdote Auchenai"] = {
469664,
},
["Set: Divisa dell'Anacoreta di Telhamat"] = {
469665,
},
["Set: Tenuta Feroce del Mistico Rocciadura"] = {
469666,
},
["Set: Tenuta Feroce del Guaritore Cenariano"] = {
469667,
},
["Distorsione Echeggiante"] = {
469671,
469705,
},
["Pestaggio"] = {
469692,
},
["[DNT] Brawl Aura"] = {
469693,
},
["[DNT]Stomp Termite"] = {
469696,
},
["[DNT]Termite Aura"] = {
469697,
},
["Temprato in Battaglia"] = {
469701,
469703,
469704,
469814,
469822,
},
["Appiglio per Rampino"] = {
469702,
},
["Bruciatura Incontrollata"] = {
469715,
469719,
},
["[DNT] Invisible Vehicle"] = {
469720,
},
["Controlavaggio"] = {
469721,
469811,
469812,
},
["Torrente Mentale"] = {
469722,
469723,
469724,
},
["Comandi Giganti"] = {
469725,
469726,
469728,
469740,
470098,
1224019,
1225164,
},
["Cancel Arc Emitter [DNT]"] = {
469727,
},
["[DNT] Surveyor Destroy"] = {
469738,
},
["[DNT] Echo Surveyor Object Attachment"] = {
469745,
},
["[DNT] Balloon Aura - Trading Post - Light Blue"] = {
469748,
},
["Possesso Fuoco d'Artificio"] = {
469749,
},
["Ingrediente Necessario!"] = {
469750,
},
["[DNT] Balloon Aura - Trading Post - Light Blue - Trading Post Credit"] = {
469751,
},
["[DNT] Balloon Aura - Trading Post - Dark Blue - Trading Post Credit"] = {
469752,
},
["[DNT] Balloon Aura - Trading Post - Bronze - Trading Post Credit"] = {
469755,
},
["[DNT] Balloon Aura - Trading Post - Gold - Trading Post Credit"] = {
469756,
},
["[DNT] Balloon Aura - Trading Post - Dark Blue"] = {
469757,
},
["[DNT] Balloon Aura - Trading Post - Bronze"] = {
469760,
},
["[DNT] Balloon Aura - Trading Post - Gold"] = {
469763,
},
["Magma Cauterizzante"] = {
469765,
},
["Detonazione Bomba Gigante"] = {
469767,
469795,
469808,
},
["Cuore di Roccor"] = {
469768,
},
["Forza di Ferro"] = {
469769,
},
["Richiamo Benedetto"] = {
469770,
},
["Carica Potente"] = {
469780,
},
["Cosmetic - Goo Spash (Green) [DNT]"] = {
469782,
},
["Cosmetic - Goo Spash (Purple) [DNT]"] = {
469783,
},
["Cosmetic - Goo Spash (Blue) [DNT]"] = {
469785,
},
["11.1 Undermine - Bilgewater - Simple 06 - Cancel Firework Aura"] = {
469786,
},
["Cosmetic - Goo Spash (Red) [DNT]"] = {
469787,
},
["[DNT] Dance Party"] = {
469790,
},
["[DNT]Gryphon Corruption Beam"] = {
469791,
},
["Per l'Alleanza"] = {
469801,
472307,
1267100,
},
["Sabbia Tascabile"] = {
469802,
},
["Burp di Bolle"] = {
469816,
469818,
},
["Badabum"] = {
469824,
},
["[DNT] Blood Stain Visual"] = {
469826,
},
["Trascrizione Dati Scientifici"] = {
469827,
},
["Ascolto Storia - Storia 01"] = {
469830,
},
["Mega Sbarramento di Lava"] = {
469833,
469835,
469842,
469851,
469864,
},
["Ipnotizzato!"] = {
469834,
472298,
472299,
1218351,
},
["Anim Replacement - WAWalk over Walk"] = {
469836,
},
["Ascolto Storia - Storia 02"] = {
469837,
},
["Ascolto Storia - Storia 03"] = {
469838,
},
["[DNT]Gryphon Visual Spell"] = {
469839,
},
["Customspell02 > Customspell04 [DNT]"] = {
469844,
},
["Sentinella - Gufo - Dissolvenza in Entrata"] = {
469845,
},
["Sentinella - Gufo - Stato Esterno"] = {
469846,
},
["[DNT] Debug"] = {
469852,
},
["|cffFFD200Rilascio Candela"] = {
469853,
},
["|cffFFD200Rilascio Totem dell'Aria"] = {
469854,
},
["[DNT] Barge Visual"] = {
469856,
},
["[DNT] Ride Barge - Pt 3"] = {
469860,
},
["[DNT] Ride Barge - Pt 2"] = {
469861,
},
["[DNT] Ride Barge - Pt 0"] = {
469862,
},
["[DNT] Ride Barge - Pt 1"] = {
469863,
},
["Sotterranei di Roccianera (Incursione RI)"] = {
469866,
469867,
469868,
},
["Massacro della Mietitrice"] = {
469870,
},
["Volo Statico Rapido"] = {
469875,
},
["Scaglie Laceranti"] = {
469880,
},
["Fuoco Raffinante"] = {
469882,
469883,
},
["Predica Autoritaria"] = {
469886,
},
["Occhio di Kezan"] = {
469888,
469889,
},
["Scheggia di Fuocogelo"] = {
469890,
},
["Appiattimento Terra"] = {
469894,
},
["[DNT] Crystalline Charge Visual"] = {
469896,
},
["Carica Cristallina"] = {
469897,
},
["Vilfame"] = {
469898,
},
["Discarica di Scarti"] = {
469900,
469901,
},
["[DNT] FX"] = {
469902,
},
["Nervoso"] = {
469903,
1235802,
},
["Golem in Scatola"] = {
469915,
},
["Runa del Richiamo di Celen'rel"] = {
469922,
},
["[DNT] Fireworks"] = {
469923,
},
["Imboscata Spettrale"] = {
469924,
},
["Ferroavverso Fuso"] = {
469933,
},
["Assalto di Magma"] = {
469934,
469935,
},
["Bastone Guida della Saggezza"] = {
469936,
},
["Guidato dal Colpo Critico"] = {
469937,
},
["Guidato dalla Celerità"] = {
469938,
},
["Guidato dalla Maestria"] = {
469941,
},
["Guidato dalla Versatilità"] = {
469942,
471531,
},
["Grazia Persistente"] = {
469945,
469946,
469947,
469948,
},
["[DNT] Barge Interact"] = {
469949,
},
["Spuntone Ardente"] = {
469951,
},
["[DNT] General Angerforge"] = {
469953,
},
["Infuso di Fulmini"] = {
469956,
},
["<DNT> Tier 2 Set"] = {
469958,
},
["[DNT]Teleport Void Fragment"] = {
469960,
469961,
},
["Fratturato"] = {
469965,
469966,
469967,
},
["[DNT] Wounded Ray"] = {
469969,
},
["[DNT] Warp Stalker Emerge"] = {
469972,
},
["Give Lime [DNT]"] = {
469973,
},
["[DNT] Shahata - Summon"] = {
469975,
},
["[DNT] Shahata - Maintain Summon"] = {
469976,
},
["[DNT] Summon Shahata + Bunny"] = {
469978,
},
["[DNT] Spawn Warpstalker"] = {
469979,
},
["Holding Drink [DNT]"] = {
469980,
},
["Barriera Anti-Uccisioni"] = {
469981,
472481,
1214843,
1214850,
1215504,
},
["[DNT]Rouse Worker"] = {
469983,
},
["[DNT][DNT] Select Scenario Step"] = {
470000,
},
["Spruzzo Tropicale"] = {
470008,
},
["Calcio Eroico"] = {
470013,
},
["Evocazione: Subwoofer"] = {
470019,
},
["Incantesimo Distintivo"] = {
470021,
},
["[DNT] Dawnbreaker Interior Player Remover"] = {
470023,
470030,
},
["Urto Echeggiante"] = {
470025,
473689,
},
["Viticci Strangolotaglienti"] = {
470038,
470039,
470041,
470043,
472794,
472819,
472858,
473508,
},
["Contusione di Cristallo"] = {
470040,
},
["Grosso Pulsante Rosso di Torq"] = {
470042,
470286,
},
["Periodic Check (DNT)"] = {
470045,
},
["Energy to 0 [DNT]"] = {
470048,
},
["D.A.I."] = {
470055,
},
["Fiammata Voltaica"] = {
470057,
1259101,
},
["Acqua Coalescente"] = {
470076,
470077,
},
["[DNT] Crash - Fade to Black"] = {
470083,
},
["[DNT] Phase Transition Cover"] = {
470084,
},
["Annotazione Cartella del Bingo"] = {
470086,
},
["Pozza d'Oro Fuso"] = {
470088,
470089,
1218432,
},
["Duo Diviso"] = {
470090,
470091,
},
["[DNT] Reliquary Cosmetic Attachment"] = {
470093,
},
["Prototipo Instabile"] = {
470096,
470097,
470102,
470106,
470298,
470324,
470329,
470390,
470400,
473664,
473667,
474252,
1216404,
},
["[DNT] Cosmetic Channel Effect"] = {
470111,
},
["[DNT] Exit Mount Spell"] = {
470114,
1231026,
},
["[DNT] Disable Auto Attack"] = {
470115,
},
["Assalto Castigatore"] = {
470116,
},
["Spada e Scudo Giocattolo"] = {
470119,
},
["Ashbringer"] = {
470128,
},
["Doomhammer"] = {
470132,
},
["[DNT]Flag Tracking Quest - Unexploded Firework"] = {
470133,
},
["Consegna Giornale"] = {
470135,
470139,
},
["Disgrazia"] = {
470137,
470138,
},
["Informed Citizen - Name Override [DNT]"] = {
470140,
},
["Cosmetic - Reading Scroll, Upper Only"] = {
470141,
},
["Tazza"] = {
470142,
},
["Lama Rotante Piccola"] = {
470143,
},
["Malinformed Citizen - Name Override [DNT]"] = {
470145,
},
["[DNT] Lightning Teleport Visual"] = {
470148,
},
["Fissazione"] = {
470154,
},
["[DNT] Teleport to Ground"] = {
470155,
},
["Ferita Terribile"] = {
470159,
},
["Infusione di Magma"] = {
470164,
},
["Superpotenziato"] = {
470167,
},
["Ladri della Sirena"] = {
470169,
},
["Ali della Sirena"] = {
470170,
},
["Artificieri"] = {
470172,
473075,
473077,
473078,
},
["[DNT]Flag Tracking Quest - Inert Plunger Activated"] = {
470174,
},
["Canalizzazione delle Maree"] = {
470178,
},
["Tempesta Impetuosa"] = {
470183,
},
["[DNT] Test Black Rook Hold"] = {
470185,
},
["Act 1 - Q04a/b - Quest Accept Conversation [DNT]"] = {
470189,
},
["Bird Purchase Confirmed [DNT]"] = {
470192,
470193,
},
["Bird Purchase Maintain [DNT]"] = {
470195,
},
["Bird Summon [DNT]"] = {
470196,
},
["Benedizione dell'Abitante del Mare"] = {
470197,
},
["Pulci di Fuoco"] = {
470200,
470209,
470228,
},
["Legame Folgorante"] = {
470202,
},
["Cinigia"] = {
470203,
470356,
},
["Calore Corrosivo"] = {
470211,
},
["Missile Magico"] = {
470215,
},
["Stretta Straziante"] = {
470217,
},
["Follia Sussurrante"] = {
470221,
},
["Bruciatura d'Ombrofuoco"] = {
470225,
},
["Magma Eretico"] = {
470227,
},
["Canalizzazione di Ombrolava"] = {
470229,
},
["Messaggio Divino"] = {
470231,
},
["Bird Purchase Event [DNT]"] = {
470232,
},
["Rete degli Acquanera"] = {
470236,
},
["Ammazzapulci"] = {
470238,
},
["Aeronave degli Arathi"] = {
470239,
},
["Maledizione Oscura"] = {
470243,
},
["Evocazione: Piromani"] = {
470244,
},
["A tutta velocità!"] = {
470248,
470251,
470252,
470253,
470254,
},
["[DNT] Empowering Visual"] = {
470249,
},
["Pugno Convulso"] = {
470250,
},
["Sofferente per la Visione"] = {
470255,
},
["[DNT] Cosmetics"] = {
470268,
},
["[DNT] Teleport to Store Location"] = {
470275,
},
["[DNT] Q04a+b Complete Conv"] = {
470278,
},
["[DNT] Interact Condition Test Spell"] = {
470281,
},
["Evocazione: Corno Marino"] = {
470282,
470283,
},
["[DNT] Interact Condition Test Interaction Spell"] = {
470285,
},
["Dardo di Fango"] = {
470290,
1287586,
},
["Camminata nella Fauce"] = {
470291,
470292,
470293,
},
["[DNT] Intimidation"] = {
470299,
},
["Rotazione dello Sciame"] = {
470303,
},
["[DNT] Trigger Aura"] = {
470304,
},
["Servizio del Cibo"] = {
470309,
470311,
},
["Controller del Barile Ammazzapulci"] = {
470313,
},
["Conteggio Utilizzi del Barile Ammazzapulci"] = {
470315,
},
["Lucchetto Runico d'Ametista Insoluto"] = {
470322,
},
["Sconfitta Esplosiva"] = {
470330,
},
["Rintanamento Frenetico"] = {
470335,
470336,
470339,
470357,
},
["Cancel Serving Food [DNT]"] = {
470342,
},
["Supercaricatore"] = {
470347,
},
["Impeto Schiacciante"] = {
470351,
1293210,
},
["Gallywix"] = {
470365,
470444,
471584,
1214768,
1215244,
1215249,
1219113,
1219127,
1219128,
1219129,
1219130,
1219131,
1219132,
1219133,
1219134,
1219135,
1219136,
1219137,
1219138,
1219139,
1219140,
1219141,
1219142,
1219143,
1219144,
1219145,
1219146,
1219147,
1219148,
1219149,
1219151,
1219152,
1219282,
1222953,
1223277,
1223363,
1223393,
1223406,
1223408,
1223659,
1225712,
1225720,
1225721,
1225722,
1229312,
1229324,
1230798,
1241430,
},
["Sfera d'Acqua"] = {
470371,
470372,
1293208,
1293209,
},
["Schianto Spazzaturiale"] = {
470382,
470384,
470385,
470393,
470906,
},
["Strillo Allarmante"] = {
470397,
},
["Pressione Pulsanti!"] = {
470404,
},
["Cittadino Liberato"] = {
470407,
},
["Excavating [DNT]"] = {
470408,
470571,
},
["Posa per Ritratto"] = {
470410,
},
["Cosmetic - Explode, then Burn (Small) [DNT]"] = {
470413,
},
["Kill Credit: Posed for Painting [DNT]"] = {
470417,
},
["Illuminazione Assistita Sciamano Elementale"] = {
470418,
},
["Illuminazione Dardo Fulminante"] = {
470419,
},
["Illuminazione Catena di Fulmini"] = {
470420,
},
["Illuminazione Folgore del Fuoco"] = {
470421,
},
["Illuminazione Getto di Lava"] = {
470422,
},
["Illuminazione Folgore della Terra"] = {
470423,
},
["Illuminazione Terremoto"] = {
470424,
},
["Illuminazione Custode della Tempesta"] = {
470425,
},
["Illuminazione Elementale della Tempesta"] = {
470426,
},
["Illuminazione Ascesa"] = {
470427,
},
["Blood Visual [DNT]"] = {
470428,
},
["Evocazione: Zoatroidi"] = {
470429,
470430,
470580,
},
["ESP Viaggi nelle Scorribande"] = {
470431,
1258137,
},
["Potenza Spettrale"] = {
470433,
},
["Consegna dell'Ultimo Miglio"] = {
470434,
},
["[DNT] Reliquary Cosmetic Attachment - No Bubble"] = {
470436,
},
["[DNT] Projection Cosmetic"] = {
470437,
},
["[DNT] Knowledge"] = {
470439,
},
["[DNT] Fennad Chain - Left"] = {
470440,
},
["[DNT] Fennad Chain - Right"] = {
470443,
},
["Compattamento Spazzatura"] = {
470447,
471175,
471177,
471289,
},
["[DNT] Stay A While Aura"] = {
470448,
},
["<DNT> Launch Player Choice Menu"] = {
470450,
},
["Act 1 - Q04+ - Area - Oztan Isle - Summon Arator [DNT]"] = {
470452,
},
["Act 1 - Q04+ - Oztan Isle - Summoned Arator Guardian Aura [DNT]"] = {
470456,
},
["A Caccia con una Volpe"] = {
470461,
470463,
470482,
},
["Disassemblamento Armatura"] = {
470464,
470465,
},
["Riassemblamento Armatura"] = {
470467,
},
["[DNT] Wind Effect"] = {
470470,
},
["Assalto del Sacrofuoco"] = {
470471,
},
["Contrizione Rovente"] = {
470472,
},
["Assalto della Ragnatela"] = {
470473,
},
["Legame Appiccicoso"] = {
470474,
},
["[DNT] Cancel All Barge Auras"] = {
470476,
},
["Corrosione d'Acido"] = {
470477,
},
["[DNT] Trading Post Kill Credit"] = {
470485,
},
["Lancio Malvagio"] = {
470489,
},
["Tempeste Inarrestabili"] = {
470490,
470491,
},
["Distribuzione Bombette"] = {
470498,
470499,
470502,
470504,
},
["Guardian Aura [DNT]"] = {
470505,
470577,
},
["[DNT] Maw - Arator Guardian Aura"] = {
470507,
},
["[DNT] Area - The Maw - Summon Arator"] = {
470508,
},
["Guardiano Risplendente"] = {
470511,
},
["Allontanamento dalla Tempesta"] = {
470514,
470530,
471413,
},
["Presa di Ragnatela"] = {
470515,
470561,
470563,
470565,
470567,
470569,
470576,
470583,
470584,
470585,
470586,
470708,
470711,
},
["Triangolamento del Segnale"] = {
470520,
1219637,
1219638,
},
["Uscita dalla Tempesta"] = {
470521,
1216157,
},
["Disinnesco Bomba"] = {
470522,
470525,
470526,
470527,
470528,
470529,
},
["Avvicinamento Tempesta"] = {
470523,
},
["Hunt Cancel [DNT]"] = {
470524,
},
["[DNT] Luke Geoset Change Test"] = {
470531,
},
["Suzie Avvitachiodi"] = {
470533,
},
["Channel: Earth Beam to Target [DNT]"] = {
470539,
},
["Foglia Gemella"] = {
470540,
},
["Ping Renzik [DNT]"] = {
470544,
},
["Guarigione Immediata Migliorata"] = {
470549,
},
["Missile: Earth [DNT]"] = {
470550,
},
["Channel: Holy Beam to Target [DNT]"] = {
470551,
1225373,
1259354,
},
["Missile: Holy [DNT]"] = {
470552,
},
["Channel: Lava Beam to Target [DNT]"] = {
470553,
},
["Missile: Lava [DNT]"] = {
470554,
},
["Channel: Lightning Beam to Target [DNT]"] = {
470555,
},
["Missile: Lightning [DNT]"] = {
470557,
},
["12.0 Z2 - BESTIARY SPAWNS ACTIVE"] = {
470560,
},
["Eruzione Curatrice"] = {
470562,
},
["Comando Mina"] = {
470564,
},
["Choking on Smoke [DNT]"] = {
470572,
470573,
},
["Summon Alleria [DNT]"] = {
470578,
},
["Inspected [DNT]"] = {
470589,
},
["Scarica di Fuocogelo"] = {
470596,
},
["Parola d'Ombra: Necrosi"] = {
470599,
470600,
470601,
470625,
},
["Necrosi Persistente"] = {
470603,
},
["Infusione Radiosa"] = {
470605,
470606,
470607,
470623,
},
["Bruciatura Radiosa"] = {
470608,
},
["Grida della Frantumazione Mentale"] = {
470609,
},
["Grido della Frantumazione Mentale"] = {
470610,
470611,
470615,
470616,
470617,
470618,
470619,
470620,
},
["Necrosi Putrescente"] = {
470624,
},
["Aureola delle Fiamme"] = {
470626,
},
["Spine Arcane"] = {
470628,
},
["Daga del Barista"] = {
470631,
},
["Pugnale Rovente"] = {
470634,
470636,
},
["Raffica Vulcanica"] = {
470649,
470650,
470651,
470652,
},
["Folgore del Magma"] = {
470658,
},
["Induzione Forzata"] = {
470668,
},
["Scatola dei Goblin"] = {
470673,
},
["Nucleo Meccanico di Goblin"] = {
470674,
},
["Granstrippo Deluxe Definitivo"] = {
470675,
},
["[DNT] Detective Vision Test"] = {
470681,
},
["[DNT] Detective Vision Target"] = {
470682,
},
["Detonazione di Grasso Fiammeggiante"] = {
470684,
},
["Scatto Meccanico"] = {
470686,
470691,
470693,
470695,
},
["Evocazione: Servitore del Vuoto Vincolato"] = {
470689,
},
["Incursione del Vuoto"] = {
470697,
},
["[DNT] Winner Name Callout"] = {
470699,
470822,
},
["Scintildardo"] = {
470706,
},
["Ping Alleria [DNT]"] = {
470707,
1221567,
1221569,
},
["<DNT> Arrow to Destination - T07"] = {
470709,
},
["<DNT> Cancel Arrow to Destination - T07"] = {
470710,
1233037,
},
["Snuffling Weekly Tracker<DNT>"] = {
470714,
},
["Kill Credit: Fruit Jumped On (ERW)"] = {
470718,
},
["Jump on Fruit - Proc [DNT]"] = {
470721,
470767,
},
["Act 1 - Q04a - Combat Conversation Area Trigger [DNT]"] = {
470722,
},
["11.1 Delves - Goblin - NPCs Interact - Ad on Aura - Dance and Applaud (Hufton)"] = {
470725,
},
["Frantumazione Luccicante"] = {
470726,
},
["Diffusore di Gas"] = {
470734,
470740,
},
["Jump on Fruit - Boss Emote [DNT]"] = {
470741,
},
["<DNT> Fear Nearby"] = {
470742,
},
["<DNT> Knockback"] = {
470751,
471446,
1272064,
},
["<DNT> Bounce Nearby"] = {
470752,
},
["Ping Targets [DNT]"] = {
470754,
1239515,
1266119,
1295758,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - Discount 1"] = {
470757,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - Discount 3"] = {
470758,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - Discount 2"] = {
470759,
},
["Raggio d'Ablazione"] = {
470760,
470761,
470794,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - 1"] = {
470763,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - 3"] = {
470764,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - 2"] = {
470765,
},
["Pugni di Kaja'mite"] = {
470766,
},
["Cosmetic - BarPatronStand and Drink Breakable (Draenei Female, Bar Drink)"] = {
470768,
},
["[Do not Use][DNT]Earth Trap"] = {
470769,
470780,
470787,
470809,
470812,
470834,
470835,
472495,
472496,
472497,
472498,
472499,
},
["<DNT> Arrow to Destination - T08"] = {
470770,
},
["<DNT> Cancel Arrow to Destination - T08"] = {
470771,
1233038,
},
["Kaja'morso"] = {
470772,
},
["<DNT> Arrow to Destination - T09/T16"] = {
470774,
},
["<DNT> Cancel Arrow to Destination - T09/T16"] = {
470775,
1233039,
1233044,
},
["Chiacchiere Noiose"] = {
470776,
470801,
},
["Allineamento Cristalli"] = {
470777,
470779,
},
["[DNT] Loot Real Eel"] = {
470799,
470802,
},
["[DNT] Soul Sickness"] = {
470803,
},
["11.1 Delves - Goblin - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
470805,
},
["<DNT> Cancel Gas Diffuser Aura"] = {
470811,
},
["<DNT> Cancel Arrow to Destination AND Cancel Aura"] = {
470813,
470887,
470924,
470992,
474266,
1233040,
1233042,
},
["[DNT] UIAction Test"] = {
470819,
},
["Estrazione Citrino Risonante"] = {
470821,
},
["Melma Nociva"] = {
470831,
470839,
470843,
},
["Spawn cast [DNT]"] = {
470838,
},
["Raffica di Bava"] = {
470845,
470846,
470847,
},
["[Do not Use][DNT]Wild Bite"] = {
470851,
},
["Kill Credit: Crystal Aligned (ERW)"] = {
470852,
},
["Lanciasangue"] = {
470855,
473840,
1215532,
1215537,
},
["Phase Lock"] = {
470861,
470862,
},
["Rimozione Eroe della Gente"] = {
470863,
},
["AI Say To Player (Override Points) to Demon Creator"] = {
470869,
},
["Goblin Work [DNT]"] = {
470870,
},
["Montante Putrescente"] = {
470873,
},
["RP Chat Bubble on Xal'atath [DNT]"] = {
470874,
1217182,
1235748,
},
["Xal'atath Broken Dome Stay Awhile Heard [DNT]"] = {
470875,
},
["Infestazione di Pulci"] = {
470877,
},
["Entrata Teatrale"] = {
470878,
1251293,
1251350,
},
["Mantello Reshii"] = {
470879,
},
["Generic: Root Self for 10 Seconds (Hufton)"] = {
470880,
},
["Motore: Classico di Pozzik"] = {
470881,
},
["Motore: GNZ Mastrosprint 9000"] = {
470882,
},
["Motore: G77C Ultra"] = {
470883,
},
["Apertura Garage"] = {
470884,
},
["Transition Start Spell [DNT]"] = {
470885,
},
["Gestione Fuochi d'Artificio Aggiuntivi"] = {
470888,
},
["[DNT] Forge Device"] = {
470893,
},
["<DNT> Area Trigger Visibility - O2a"] = {
470894,
},
["<DNT> Area Trigger Visibility - O2b"] = {
470896,
},
["<DNT> Area Trigger Visibility - O2c"] = {
470897,
},
["<DNT> Cancel Arrow - O2a"] = {
470898,
},
["<DNT> Cancel Arrow - O2b"] = {
470899,
},
["<DNT> Cancel Arrow - O2c"] = {
470900,
},
["<DNT> Cancel All Auras and Channels - T11 - Party Time"] = {
470901,
1233041,
},
["Assalti Fantasma"] = {
470902,
470903,
1239906,
1239907,
},
["[DNT] Placed Crystal Scanner"] = {
470904,
},
["Fuochi d'Artificio Distribuiti"] = {
470905,
},
["Vidimazione Documento"] = {
470911,
},
["Razeshi B."] = {
470914,
},
["Fascio di Giornali"] = {
470920,
},
["<DNT> Cancel Newspaper Delivery Aura"] = {
470921,
},
["Segnale Consegna Giornale"] = {
470922,
},
["Prova dello Stile"] = {
470923,
},
["Pausa Giornaliera - Primavera"] = {
470927,
},
["Ruote: No-Minac"] = {
470928,
},
["Ruote: Gomme Lisce 22H"] = {
470929,
},
["Ruote: GE86 Pro"] = {
470931,
},
["Turbo: Selvabenza v0"] = {
470932,
},
["Raccolta Atto Vidimato"] = {
470933,
},
["Turbo: Manovella"] = {
470934,
},
["Turbo: Vaporardente"] = {
470935,
},
["Superiorità Aerea"] = {
470937,
},
["Clacson di Base"] = {
470938,
},
["Segnalatore Acustico"] = {
470939,
1223295,
},
["Banda di Ottoni al Gran Completo"] = {
470940,
1223299,
},
["Lento Vecchio Stile"] = {
470941,
1223294,
},
["Melodie Maniacali"] = {
470942,
1223296,
},
["Frenesia Piumata"] = {
470943,
},
["Aspetto dell'Idra"] = {
470945,
},
["[DNT] Costumed"] = {
470951,
},
["Potenza Tagliente"] = {
470952,
},
["[DNT] Ice Rink"] = {
470956,
},
["[DNT] Scarab Gong Cooldown"] = {
470958,
},
["Tintinnio"] = {
470960,
1290269,
1290977,
},
["Glifo - Elmion Arcano"] = {
470970,
470971,
},
["[DNT] Unbound Dissolve Out 2 sec"] = {
470972,
},
["<DNT> Learn Mount"] = {
470975,
},
["Protezione Fulminante"] = {
470976,
},
["Elettroesplosione Sovraccaricata"] = {
470979,
},
["Flatulenza Corrosiva"] = {
470981,
},
["Autorità di Transito Corsara"] = {
470984,
},
["Segnale Impatto del Veicolo"] = {
470985,
},
["Sciacallaggio nell'Immondizia"] = {
470986,
470988,
470989,
},
["[DNT] Void Heart Cosmetic"] = {
470987,
471158,
},
["<DNT> Cancel Vehicle Mod Aura"] = {
470991,
},
["Stabilizzazione della Biosfera"] = {
470993,
},
["Concessione della Scriba dell'Anima"] = {
470996,
},
["[DNT] High Priest Cosmetic"] = {
470997,
},
["[DNT] High Priest Attach Cosmetic"] = {
470998,
},
["Alchimia di Midnight"] = {
471003,
471016,
},
["Forgiatura di Midnight"] = {
471004,
471017,
},
["Cucina di Midnight"] = {
471005,
471018,
1257771,
},
["Incantamento di Midnight"] = {
471006,
471019,
},
["Ingegneria di Midnight"] = {
471007,
471020,
},
["Pesca di Midnight"] = {
471008,
471021,
1225340,
1257770,
},
["Runografia di Midnight"] = {
471010,
471025,
},
["Oreficeria di Midnight"] = {
471011,
471026,
},
["Conciatura di Midnight"] = {
471012,
471027,
},
["Estrazione di Midnight"] = {
471013,
471028,
},
["Scuoiatura di Midnight"] = {
471014,
471029,
},
["Sartoria di Midnight"] = {
471015,
471030,
},
["Erbalismo di Midnight"] = {
471022,
},
["Act 2 - Q01 - K'aresh - Summoned Arator Guardian Aura [DNT]"] = {
471033,
},
["Act 2 - Q01 - Area - K'aresh - Summon Arator [DNT]"] = {
471035,
},
["Vidimazione Atto"] = {
471049,
},
["Al Seguito del Canto"] = {
471053,
471054,
471474,
},
["Fiamma Pilota di Motorendo"] = {
471057,
471142,
},
["Telecomando del Pestaruote"] = {
471058,
471059,
},
["Varco dei K'areshi"] = {
471060,
471061,
471062,
},
["Leva della Slot"] = {
471063,
},
["Highlight Blocker [DNT]"] = {
471065,
1229284,
},
["Ascesa Tradizionale"] = {
471066,
},
["Glifo - Ascesa Tradizionale"] = {
471067,
},
["[DNT] Dig Override"] = {
471068,
},
["[DNT] Crystal Scanner Missile"] = {
471069,
},
["Cani Boom"] = {
471070,
471071,
471072,
},
["Trappola da Cacciatrice del Vuoto di Alleria"] = {
471079,
},
["Trillo Scomparso"] = {
471081,
471082,
},
["Stacca-Caviglie"] = {
471088,
471467,
471470,
471477,
},
["Equipaggiamento Canna da Pesca"] = {
471090,
},
["Distruzione Gastrica"] = {
471091,
471093,
},
["<DNT> Arrow to Destination - T14 - O1"] = {
471092,
},
["Famiglio 1"] = {
471094,
},
["Binoculars [DNT]"] = {
471095,
1228099,
1258397,
},
["Famiglio 2"] = {
471099,
},
["Famiglio 3"] = {
471100,
},
["[DNT] Root Cosmetic"] = {
471101,
},
["<DNT> Cancel Arrow to Destination - T14 - 01"] = {
471104,
},
["ANNULLAMENTO Famiglio 1"] = {
471105,
},
["ANNULLAMENTO Famiglio 2"] = {
471106,
},
["ANNULLAMENTO Famiglio 3"] = {
471107,
},
["<DNT> Arrow to Destination - T14 - O2a"] = {
471110,
},
["<DNT> Cancel Arrow to Destination - T14 - 02a"] = {
471111,
},
["<DNT> Arrow to Destination - T14 - O2b"] = {
471112,
},
["<DNT> Cancel Arrow to Destination - T14 - 02b"] = {
471113,
},
["<DNT> Arrow to Destination - T14 - O2c"] = {
471114,
},
["<DNT> Cancel Arrow to Destination - T14 - 02c"] = {
471115,
},
["<DNT> Cancel Arrow to Destination AND Cancel Auras"] = {
471116,
},
["[DNT] Push ActionSet O2a - Food Stall Vendor"] = {
471119,
},
["[DNT] Push ActionSet O2b - Cherry Garcia"] = {
471120,
},
["Grunch"] = {
471121,
},
["[DNT] Push ActionSet O2c - Skedgit Cinderbangs"] = {
471122,
},
["Agente della Sirena"] = {
471123,
},
["Contratto: Cartelli di Cavafonda"] = {
471128,
471130,
471131,
471132,
},
["Azione di Ripulitura del Personaggio"] = {
471129,
},
["[DNT] Waterwalk"] = {
471133,
},
["pscar test trinket 2"] = {
471140,
},
["[DND] Greench Pet Summon"] = {
471144,
},
["Cancellazione"] = {
471157,
},
["Malattia dell'Anima"] = {
471159,
},
["Act 2 - Q03 - Group Stealth 01 - Alleria's Stealth Area Trigger [DNT]"] = {
471171,
},
["(DNT) Lightning Beam"] = {
471172,
},
["Collasso della Caverna di Bargus"] = {
471173,
},
["[DNT] Rune VFX"] = {
471184,
},
["Lamento Orrendo"] = {
471187,
},
["Riparazione Batteria"] = {
471191,
1223933,
},
["Ladro della Sirena"] = {
471192,
},
["<DNT> Tutorial"] = {
471196,
},
["<DNT> Maintain Area Trigger"] = {
471201,
},
["Missile: Posion [DNT]"] = {
471202,
},
["Channel: Poison Beam to Target [DNT]"] = {
471203,
1270396,
1286540,
},
["Channel: Necromancy Beam To Target [DNT]"] = {
471204,
1223649,
},
["Missile: Nercromancy [DNT]"] = {
471205,
},
["Missile: Water [DNT]"] = {
471207,
},
["Channel: Water Beam to Target [DNT]"] = {
471208,
},
["[DNT] Ringing Deeps to Undermine"] = {
471209,
1213686,
},
["Megamagnete della Maestra dei Rottami"] = {
471211,
471212,
1219661,
1219662,
},
["Servizio in Bottiglia del Gallagio"] = {
471213,
471214,
},
["[DNT] Reshii Cloak Bark"] = {
471215,
},
["Zuffa in Miniatura"] = {
471218,
471219,
471714,
471716,
471721,
471723,
471724,
471725,
471756,
471757,
1215497,
1215869,
1215933,
1215938,
1215944,
1215945,
1215952,
1218235,
1218242,
1220991,
1220997,
1220999,
1221000,
1221006,
1221824,
1221825,
1221826,
},
["Accettazione Missione - Xal'atath"] = {
471220,
},
["Fulmine Cercarupi"] = {
471223,
},
["Cannone Mitragliatore"] = {
471225,
1224669,
},
["[DNT] Capture Device - Impact"] = {
471230,
},
["Zanna Fulminante"] = {
471232,
},
["[DNT] Capture Device - Channel, Self"] = {
471233,
},
["Act 2 - Q03 - Area - Fracture of Laacuna - Summon Arator [DNT]"] = {
471234,
},
["Act 2 - Q03 - Area - Fracture of Laacuna - Summon Alleria [DNT]"] = {
471235,
},
["Act 2 - Q03 - Fracture of Laacuna - Summoned Alleria Guardian Aura [DNT]"] = {
471237,
},
["[DNT] Capture Device - Dissolve"] = {
471238,
},
["Act 2 - Q03 - Fracture of Laacuna - Summoned Arator Guardian Aura [DNT]"] = {
471239,
},
["Tempesta Guardiana"] = {
471240,
471241,
},
["Raccolta Scarti"] = {
471243,
471254,
471255,
471260,
471292,
},
["Light Dash(DNT)"] = {
471244,
},
["[DNT] Flag Tracking Quest - Flame Gasket Closed"] = {
471248,
},
["[DNT] Flag Tracking Quest - Simple 05 - Treasure Looted"] = {
471249,
},
["[DNT]Flag Tracking Quest - Plunger Looted"] = {
471250,
},
["Hawker Cosmetic"] = {
471251,
},
["Lancio da Golf"] = {
471256,
},
["Colpo di Preavviso"] = {
471257,
},
["Dardo Infuso"] = {
471258,
},
["Antiaerea del Vuoto"] = {
471262,
},
["Act 2 - Q03 - Spy on Shadowlord Vesheen - Kill Credit to Player Only [DNT]"] = {
471281,
},
["Artiglio Toccato dalla Tempesta"] = {
471282,
},
["Act 2 - Q03 - Alleria's Void Portal - Teleport to Quest Completion [DNT]"] = {
471284,
},
["Frenesia Fulminante"] = {
471285,
},
["[DNT] Capture Device - Override Aura"] = {
471288,
},
["Flagello Gigantesco"] = {
471293,
1232794,
},
["[DNT] Spellvis for Fireworks Hat"] = {
471297,
},
["Ustionatore v2"] = {
471299,
471308,
},
["[DNT] Zuldazar To Undermine"] = {
471300,
},
["Metamorfosi del Vuoto"] = {
471306,
473671,
1217605,
1217607,
1225789,
1261907,
},
["Windy State [DNT]"] = {
471307,
},
["[DNT] Undermine to Zuldazar"] = {
471310,
1213698,
},
["Presa Disperata"] = {
471312,
471328,
},
["[DNT] Undermine to Ringing Deeps"] = {
471314,
1213682,
},
["Mente d'Acciaio 1"] = {
471317,
},
["Mente d'Acciaio 2"] = {
471318,
},
["Mente d'Acciaio 3"] = {
471320,
},
["Mente d'Acciaio 4"] = {
471321,
},
["Mente d'Acciaio 5"] = {
471322,
},
["Act 2 - Q03 - Devouring Seeker - Stealth Detection Circle [DNT]"] = {
471326,
},
["[DNT] Assist Crew - Wave Trigger Ping (REM)"] = {
471329,
},
["[DNT] Flag Tracking Quest - Simple 03 - Treasure Looted"] = {
471330,
},
["[DNT] Reverse Ping Player"] = {
471331,
},
["[DNT] Ping Importer"] = {
471332,
},
["PH.Lancio Ascia"] = {
471334,
},
["Cespuglio Istantaneo 9000"] = {
471336,
},
["Push Actionset - Suggest Names 01 [DNT]"] = {
471339,
},
["Push Actionset - Suggest Names 02 [DNT]"] = {
471340,
},
["Push Actionset - Suggest Names 03 [DNT]"] = {
471343,
},
["Sul Bersaglio"] = {
471348,
474257,
},
["Cronache di Pesca - Apprendimento - Pesce \"d'Oro\""] = {
471349,
},
["Punta di Freccia d'Ossidiana"] = {
471350,
},
["Rinvigorimento!"] = {
471352,
},
["[DNT] Spellvis for Tub Fire"] = {
471353,
},
["Apprendimento Trasmogrificazione: Badile del Mozzo"] = {
471354,
},
["Apprendimento Trasmogrificazione: Remo del Mozzo"] = {
471356,
471357,
},
["Rabbia Fulminante"] = {
471358,
471370,
},
["Pesce \"d'Oro\""] = {
471359,
},
["Missioni completate"] = {
471360,
},
["No Winner BCT [DNT]"] = {
471362,
},
["Cavafonda"] = {
471365,
},
["Corda Duttile"] = {
471366,
},
["[DNT] Flag Tracking Quest - Simple 06 - Treasure Looted"] = {
471367,
},
["Scambio Pesci \"d'Oro\" di Blair"] = {
471368,
},
["Apprendimento Trasmogrificazione: Ascia Tagliacollo Tempestosa del Signore del Saccheggio"] = {
471377,
},
["Apprendimento Trasmogrificazione: Stocco Tempestoso del Signore del Saccheggio"] = {
471378,
},
["Apprendimento Trasmogrificazione: Sciabola Tempestosa del Signore del Saccheggio"] = {
471379,
},
["Apprendimento Trasmogrificazione: Sigillo Tempestoso del Signore del Saccheggio"] = {
471380,
},
["Apprendimento Trasmogrificazione: Sparafuoco Tempestoso del Signore del Saccheggio"] = {
471381,
},
["Zaino Razzo di Prova del Pilota"] = {
471383,
},
["Apprendimento Trasmogrificazione: Cappello Sgargiante del Primo Ufficiale"] = {
471384,
},
["Apprendimento Trasmogrificazione: Copritesta Sgargiante del Primo Ufficiale"] = {
471385,
},
["Apprendimento Trasmogrificazione: Tricorno Tempestoso del Signore del Saccheggio"] = {
471386,
},
["Apprendimento Trasmogrificazione: Vecchia Benda per Occhio del Signore del Saccheggio"] = {
471387,
},
["Apprendimento Trasmogrificazione: Vecchio Cappello del Signore del Saccheggio"] = {
471388,
},
["Apprendimento Trasmogrificazione: Guardaspalle Tempestosi del Signore del Saccheggio"] = {
471389,
},
["Apprendimento Trasmogrificazione: Mantello Drappeggiato Tempestoso del Signore del Saccheggio"] = {
471390,
},
["Apprendimento Trasmogrificazione: Panciotto Tempestoso del Signore del Saccheggio"] = {
471391,
},
["Apprendimento Trasmogrificazione: Polsiere Tempestose del Signore del Saccheggio"] = {
471392,
},
["Apprendimento Trasmogrificazione: Guanti da Furfante Tempestosi del Signore del Saccheggio"] = {
471393,
},
["Apprendimento Trasmogrificazione: Cinta Tempestosa del Signore del Saccheggio"] = {
471395,
},
["Apprendimento Trasmogrificazione: Calzoni Tempestosi del Signore del Saccheggio"] = {
471396,
},
["Apprendimento Trasmogrificazione: Stivali Raschiafango Tempestosi del Signore del Saccheggio"] = {
471397,
},
["Evocazione: Drone"] = {
471398,
1216105,
},
["Massacro Meccanico Implacabile"] = {
471403,
471506,
471507,
471508,
471509,
471510,
471849,
471853,
},
["Pirata degli Acquanera"] = {
471404,
472090,
},
["[DNT] Stomp Dust"] = {
471405,
},
["[DNT] Roller Ball"] = {
471406,
},
["[DNT] Strange Storm"] = {
471409,
},
["Sparizione Drone"] = {
471410,
},
["Lanciato dalla Tempesta"] = {
471412,
},
["Sfregio Infuso"] = {
471416,
471417,
},
["Act 2 - Q03 - Gloom Hunter Transform + Name [DNT]"] = {
471418,
},
["[DNT] Curious Cloud"] = {
471420,
},
["[DNT] Ping Cloud Bunny"] = {
471422,
},
["Rivestimento Oscuro"] = {
471423,
1216557,
},
["Sbarramento Concentrato"] = {
471426,
},
["Flusso Continuo Migliorato"] = {
471427,
},
["Precisione per Volume"] = {
471428,
},
["[DNT] Spellvis for Suspicious Book"] = {
471430,
},
["Channel: Broker Beam to Target [DNT]"] = {
471431,
1249241,
},
["Ride Vehicle Hardcoded"] = {
471444,
},
["[NYI] Nitro Boost"] = {
471448,
},
["Maledizione del Retaggio Perduto"] = {
471449,
},
["Enter Riot Phase [DNT]"] = {
471451,
},
["Exit Riot Phase [DNT]"] = {
471452,
},
["<DNT> Test Bar"] = {
471457,
},
["Griglia di Avvitachiodi"] = {
471459,
471460,
471463,
471486,
},
["Player Copy [DNT]"] = {
471469,
471471,
471472,
472685,
472687,
472689,
1231068,
1231069,
1231071,
1231177,
1231180,
},
["Using Controller [DNT]"] = {
471475,
},
["Missile: Cosmic Void [DNT]"] = {
471476,
},
["Channel: Cosmic Void Beam to Target [DNT]"] = {
471478,
1231209,
1240150,
1256248,
1259353,
1263864,
1269129,
1269131,
1269132,
1269133,
1269147,
1278122,
1286609,
},
["Brillachela"] = {
471479,
473464,
},
["Apprendimento Incantesimo: Brillachela"] = {
471488,
},
["[DNT]Cosmic spawn missile"] = {
471489,
472796,
472826,
},
["Detonazione di Fuocoluce"] = {
471490,
},
["Protezione di Ursol"] = {
471491,
471492,
},
["Slime Bubble [DNT]"] = {
471496,
},
["Dissoluzione del Marchio"] = {
471499,
},
["Parole Durature"] = {
471504,
},
["Act 2 - Q05a - Ancestral K'areshi Relic repossessed Kill Credit [DNT]"] = {
471515,
},
["<DNT> Energize"] = {
471519,
},
["<DNT> Energize Aura"] = {
471520,
},
["Marchio dell'Esploratore"] = {
471521,
},
["Glifo - Ascesa Energetica"] = {
471527,
},
["Ascesa Energetica"] = {
471528,
},
["Act 2 - Q05a/b - Quest Accept Conversation [DNT]"] = {
471529,
},
["[DNT] Ambush Jump"] = {
471532,
471533,
471534,
471540,
},
["Ronzante Tempestivo"] = {
471538,
},
["Cancel Beam [DNT]"] = {
471539,
},
["Contenitore Grintoso di Mug"] = {
471548,
474376,
},
["Lanterna Guizzante"] = {
471549,
},
["Summon: Void Spark [DNT]"] = {
471550,
},
["Enhance Zone [DNT]"] = {
471551,
471558,
},
["Channel: Necromancy Nova (Low) [DNT]"] = {
471552,
},
["Crates [DNT]"] = {
471553,
},
["Esplorazione Fasica"] = {
471554,
474435,
1214374,
1220442,
1228066,
1230109,
1232207,
1232742,
1236571,
1236777,
1237673,
1237674,
1237781,
1237787,
1240870,
1243380,
},
["Re del Massacro"] = {
471557,
1220677,
1220733,
},
["Leash Area Trigger [DNT]"] = {
471560,
},
["Thrayir, Occhi della Sirena"] = {
471562,
},
["Radio Riverbero"] = {
471567,
},
["Void Spark - Destroyed [DNT]"] = {
471569,
},
["[DNT]Player Ping"] = {
471581,
471582,
},
["Mobilitazione Meccadroni"] = {
471585,
471593,
471595,
472036,
472038,
472103,
472109,
472110,
472349,
472862,
473386,
473839,
},
["Act 2 - Q07 - Alleria Throw Trap 01 - Throw [DNT]"] = {
471586,
},
["Act 2 - Q07 - Alleria Throw Trap 03 - Demon Creator Summon Personal Invis Trap [DNT]"] = {
471589,
},
["Rivolta!"] = {
471590,
},
["Enter Combat Phase [DNT]"] = {
471591,
},
["Cosmetic - Oily Smoke with Sparks (Chest)"] = {
471599,
},
["Espresso per Forgiardente"] = {
471605,
473705,
1293516,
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
["[DNT] Xal'athat's Gaze"] = {
471607,
},
["Camuffamento da Alienatore"] = {
471610,
},
["[DNT] Bee on Head"] = {
471612,
},
["[DNT] Despawn Clone"] = {
471613,
},
["[DNT] Freeze Tag - Vulpin Cosmetics"] = {
471615,
},
["Tracciatore Morte Boss Arena"] = {
471617,
},
["[DNT] Exhaust Vents Missiles"] = {
471618,
},
["Scatto della Tempesta"] = {
471620,
471621,
471622,
},
["Dummy Aura - Disable Costume VOs [DNT]"] = {
471624,
},
["Attacco Combo"] = {
471633,
},
["Raffica Celestiale"] = {
471636,
471644,
471680,
471682,
471683,
471717,
471752,
471753,
471754,
471844,
471861,
472353,
472390,
472391,
472392,
472393,
472394,
472395,
472396,
472397,
472398,
472399,
472400,
472401,
472402,
472403,
472406,
472407,
472408,
472409,
472410,
472416,
472417,
472424,
472881,
1214831,
1214832,
},
["[DNT] Xal'atath's Gaze"] = {
471637,
471642,
},
["[DNT] Biker Weapons Destroyed Kill Credit"] = {
471639,
},
["Sparainferno 3000"] = {
471640,
471647,
},
["Act 2 - Q07 - Combat Start Area Trigger [DNT]"] = {
471649,
},
["[DNT] Accept Conversation"] = {
471651,
1220505,
1221777,
1223734,
1224010,
1272857,
1284000,
1285062,
},
["Trasmissione Ordini"] = {
471652,
471659,
1216413,
},
["Potenza Ascendente"] = {
471654,
},
["Lancio: Re dei Lich"] = {
471655,
471656,
471657,
471658,
1214132,
1285800,
},
["Guardia Alta"] = {
471660,
},
["Raffica Prolungata"] = {
471663,
471670,
471674,
471677,
471678,
},
["Veloce Come la Notte"] = {
471664,
471672,
472224,
472226,
472227,
},
["Attacco: Raffica Celestiale"] = {
471665,
},
["Membrana Viscida"] = {
471669,
},
["Granata Cremisi"] = {
471671,
},
["Immunità a Presa delle Profondità"] = {
471676,
},
["Piastrina di Teletrasporto di Ve'nari"] = {
471679,
1220617,
1224021,
1249518,
},
["Forza delle Profondità"] = {
471681,
},
["On Quest Accept - Flying Segment"] = {
471686,
},
["Cella Termica"] = {
471687,
471688,
},
["Centrale Elettrica"] = {
471689,
471690,
},
["Elettroscudo 3000"] = {
471692,
},
["Velocizzazione!"] = {
471693,
},
["Zampa d'Uncino"] = {
471696,
},
["Apprendimento Incantesimo: Zampa d'Uncino"] = {
471697,
},
["Act 2 - Q07 - Summon Shadowlord Vesheen [DNT]"] = {
471700,
},
["Act 2 - Q07 - Summon Arator [DNT]"] = {
471702,
},
["Spararazzo Silenziato"] = {
471704,
471705,
471709,
},
["[DNT] Force Cast Clone Despawn"] = {
471710,
},
["[DNT] Test Sound Gold Bolt Small"] = {
471712,
},
["[DNT] Test Sound Gold Bolt Medium"] = {
471713,
},
["Ricrescita Corallina"] = {
471732,
},
["Alga Ristoratrice"] = {
471733,
},
["[DNT] Test Sound Gold Bolt"] = {
471735,
},
["Lancio Alga"] = {
471736,
471738,
471739,
471740,
1217456,
},
["[DNT] Test Sound Gold Channel Omni"] = {
471737,
},
["Soffio del Mare"] = {
471744,
},
["Apprendimento Incantesimo: Crocolisco di Mezzanotte del Signore del Saccheggio"] = {
471747,
},
["Batteria Termale"] = {
471749,
471856,
471869,
},
["Regalo Portentoso"] = {
471751,
},
["Favore dell'Imperatore"] = {
471761,
},
["Set: Stoffa del Pretendente Forgiato"] = {
471764,
},
["Set: Cuoio del Pretendente Forgiato"] = {
471765,
},
["Set: Maglia del Pretendente Forgiato"] = {
471766,
},
["Set: Piastre del Pretendente Forgiato"] = {
471767,
},
["Set: Armatura da Cavaliere della Morte del Gladiatore Forgiato"] = {
471768,
},
["Set: Armatura da Cacciatore del Gladiatore Forgiato"] = {
471769,
471772,
},
["Set: Armatura da Druido del Gladiatore Forgiato"] = {
471770,
},
["Set: Armatura da Evocatore del Gladiatore Forgiato"] = {
471771,
},
["Set: Armatura da Mago del Gladiatore Forgiato"] = {
471773,
},
["Set: Armatura da Monaco del Gladiatore Forgiato"] = {
471774,
},
["Set: Armatura da Paladino del Gladiatore Forgiato"] = {
471775,
},
["Set: Armatura da Sacerdote del Gladiatore Forgiato"] = {
471776,
},
["Set: Armatura da Ladro del Gladiatore Forgiato"] = {
471777,
},
["Set: Armatura da Sciamano del Gladiatore Forgiato"] = {
471778,
},
["Set: Armatura da Stregone del Gladiatore Forgiato"] = {
471779,
},
["Set: Armatura da Guerriero del Gladiatore Forgiato"] = {
471780,
},
["Set: Armatura da Cavaliere della Morte d'Élite del Gladiatore Forgiato"] = {
471781,
},
["Set: Armatura da Cacciatore di Demoni d'Élite del Gladiatore Forgiato"] = {
471782,
},
["Set: Armatura da Druido d'Élite del Gladiatore Forgiato"] = {
471783,
},
["Set: Armatura da Evocatore d'Élite del Gladiatore Forgiato"] = {
471784,
},
["Set: Armatura da Cacciatore d'Élite del Gladiatore Forgiato"] = {
471785,
},
["Set: Armatura da Mago d'Élite del Gladiatore Forgiato"] = {
471786,
},
["Set: Armatura da Monaco d'Élite del Gladiatore Forgiato"] = {
471787,
},
["Set: Armatura da Paladino d'Élite del Gladiatore Forgiato"] = {
471788,
},
["Set: Armatura da Sacerdote d'Élite del Gladiatore Forgiato"] = {
471789,
},
["Set: Armatura da Ladro d'Élite del Gladiatore Forgiato"] = {
471790,
},
["Set: Armatura da Sciamano d'Élite del Gladiatore Forgiato"] = {
471791,
},
["Set: Armatura da Stregone d'Élite del Gladiatore Forgiato"] = {
471792,
},
["Set: Armatura da Guerriero d'Élite del Gladiatore Forgiato"] = {
471793,
},
["Set: Stoffa del Pretendente Stimato"] = {
471794,
},
["Set: Cuoio del Pretendente Stimato"] = {
471795,
},
["Set: Maglia del Pretendente Stimato"] = {
471796,
},
["Parlagallo"] = {
471798,
473459,
},
["Apprendimento Incantesimo: Parlagallo (Mascotte)"] = {
471799,
},
["Tempi della Corsa: Scatto a Rotta di Collo"] = {
471801,
},
["Tempi della Corsa: Scarico della Discarica"] = {
471802,
},
["Tempi della Corsa: Giro del Casinò"] = {
471803,
},
["Tempi della Corsa: Scatto Sabbioso"] = {
471804,
},
["Frecce Tumultuose"] = {
471810,
472635,
474681,
1253977,
},
["Petardo"] = {
471811,
},
["Set: Piastre del Pretendente Stimato"] = {
471812,
},
["Set: Armatura da Cavaliere della Morte del Gladiatore Stimato"] = {
471813,
},
["Set: Armatura da Cacciatore di Demoni del Gladiatore Stimato"] = {
471814,
},
["Set: Armatura da Druido del Gladiatore Stimato"] = {
471815,
},
["Set: Armatura da Evocatore del Gladiatore Stimato"] = {
471816,
},
["Set: Armatura da Cacciatore del Gladiatore Stimato"] = {
471817,
},
["Set: Armatura da Mago del Gladiatore Stimato"] = {
471818,
},
["Set: Armatura da Monaco del Gladiatore Stimato"] = {
471819,
},
["Set: Armatura da Paladino del Gladiatore Stimato"] = {
471820,
},
["Set: Armatura da Sacerdote del Gladiatore Stimato"] = {
471821,
},
["Set: Armatura da Ladro del Gladiatore Stimato"] = {
471822,
},
["Set: Armatura da Sciamano del Gladiatore Stimato"] = {
471823,
},
["Set: Armatura da Stregone del Gladiatore Stimato"] = {
471824,
},
["Set: Armatura da Guerriero del Gladiatore Stimato"] = {
471825,
},
["Set: Armatura da Cavaliere della Morte d'Élite del Gladiatore Stimato"] = {
471826,
},
["Set: Armatura da Cacciatore di Demoni d'Élite del Gladiatore Stimato"] = {
471827,
},
["Set: Armatura da Druido d'Élite del Gladiatore Stimato"] = {
471828,
},
["Set: Armatura da Evocatore d'Élite del Gladiatore Stimato"] = {
471829,
},
["Set: Armatura da Cacciatore d'Élite del Gladiatore Stimato"] = {
471830,
},
["Set: Armatura da Mago d'Élite del Gladiatore Stimato"] = {
471831,
},
["Set: Armatura da Monaco d'Élite del Gladiatore Stimato"] = {
471832,
},
["Set: Armatura da Paladino d'Élite del Gladiatore Stimato"] = {
471833,
},
["Set: Armatura da Sacerdote d'Élite del Gladiatore Stimato"] = {
471834,
},
["Set: Armatura da Ladro d'Élite del Gladiatore Stimato"] = {
471835,
},
["Set: Armatura da Sciamano d'Élite del Gladiatore Stimato"] = {
471836,
},
["Set: Armatura da Stregone d'Élite del Gladiatore Stimato"] = {
471837,
},
["Set: Armatura da Guerriero d'Élite del Gladiatore Stimato"] = {
471838,
},
["Riparazione Bobina"] = {
471841,
471845,
},
["Filtrazione Violenta"] = {
471843,
471846,
471847,
471850,
471854,
471855,
471857,
},
["Risucchio di Ricordi"] = {
471859,
},
["On Quest Accept - Ch2 - start"] = {
471866,
},
["RP Scene 0002 Convo"] = {
471871,
},
["[DNT] Inspect Crystal"] = {
471873,
},
["Emerge VFX"] = {
471874,
},
["Ululato del Capobranco"] = {
471876,
471877,
471878,
472324,
472325,
1223786,
},
["RP Scene No Casino Convo"] = {
471880,
},
["Grido della Viverna"] = {
471881,
1222271,
},
["RP Scene Wrong Way Convo"] = {
471883,
471884,
471885,
471886,
471887,
471888,
},
["RP Scene 0003 Convo"] = {
471890,
},
["Scala 95-105%"] = {
471891,
},
["Ratto Scaltro"] = {
471893,
},
["Ratto da Laboratorio"] = {
471895,
},
["Ratto Intriso di Acido"] = {
471896,
},
["Blattafonda"] = {
471897,
},
["Fuoriuscita Alchemica"] = {
471898,
1221526,
},
["Occhialetto"] = {
471900,
},
["Arruffio"] = {
471901,
},
["Caposghigno"] = {
471902,
},
["Smorfino"] = {
471903,
},
["Eepy"] = {
471904,
},
["Throw Junk [DNT]"] = {
471905,
},
["Rifiuti con un Potenziale"] = {
471906,
},
["Ienino"] = {
471907,
},
["Granchio della S.P.R. & Co."] = {
471908,
},
["Granchio Gusciobomba"] = {
471909,
},
["Granchio delle Caverne"] = {
471910,
},
["Granchio Kaja"] = {
471911,
},
["Rana Tropicale"] = {
471912,
},
["Solo Spazzatura"] = {
471913,
},
["Granchio Gusciopallido"] = {
471917,
},
["Pugnorazzo"] = {
471918,
},
["Spostabotti degli Acquanera"] = {
471920,
},
["Membro Leale della S.P.R. & Co."] = {
471921,
},
["Signor SCORRIBOT"] = {
471922,
1213429,
},
["Geniere a Uso Personale"] = {
471923,
},
["Tirapiedi degli Spargifumo"] = {
471924,
},
["Spostascarti degli Acqualorda"] = {
471925,
},
["Condotto Sgocciolante"] = {
471928,
473212,
},
["Spruzzo Dissolvente"] = {
471931,
473328,
},
["Caccianoci Modello II"] = {
471932,
},
["Motorendino"] = {
471933,
},
["Robochioccia Verde"] = {
471934,
},
["Gorilla Megameccanico"] = {
471935,
},
["Ultrabalzatore EX"] = {
471937,
},
["Meccasauro Cremisi"] = {
471939,
},
["Professor Cazzotto"] = {
471940,
},
["Meccatalpa"] = {
471941,
},
["Meccasauro Spezzaonde"] = {
471942,
},
["Cracratron a Molla"] = {
471943,
},
["Meccasauro Verdastro"] = {
471944,
},
["Torquccio"] = {
471945,
},
["Pulcino di Ferro"] = {
471946,
},
["Crocolopulenza"] = {
471948,
},
["RP Scene 0004 Convo"] = {
471949,
},
["RP Scene 0005 Convo"] = {
471950,
},
["RP Scene 0006 Convo"] = {
471955,
},
["RP Scene Halfway Convo"] = {
471956,
},
["RP Scene 0007 Convo"] = {
471958,
471989,
},
["Set: Stoffa del Pretendente Astrale"] = {
471959,
},
["Set: Cuoio del Pretendente Astrale"] = {
471960,
},
["Set: Maglia del Pretendente Astrale"] = {
471961,
},
["Set: Piastre del Pretendente Astrale"] = {
471962,
},
["Set: Armatura da Cavaliere della Morte del Gladiatore Astrale"] = {
471963,
},
["Set: Armatura da Cacciatore del Gladiatore Astrale"] = {
471964,
471967,
},
["Set: Armatura da Druido del Gladiatore Astrale"] = {
471965,
},
["Set: Armatura da Evocatore del Gladiatore Astrale"] = {
471966,
},
["Set: Armatura da Mago del Gladiatore Astrale"] = {
471968,
},
["Set: Armatura da Monaco del Gladiatore Astrale"] = {
471969,
},
["Set: Armatura da Paladino del Gladiatore Astrale"] = {
471970,
},
["Set: Armatura da Sacerdote del Gladiatore Astrale"] = {
471971,
},
["Set: Armatura da Ladro del Gladiatore Astrale"] = {
471972,
},
["Set: Armatura da Sciamano del Gladiatore Astrale"] = {
471973,
},
["Set: Armatura da Stregone del Gladiatore Astrale"] = {
471974,
},
["Set: Armatura da Guerriero del Gladiatore Astrale"] = {
471975,
},
["Set: Armatura da Cavaliere della Morte d'Élite del Gladiatore Astrale"] = {
471976,
},
["Set: Armatura da Cacciatore di Demoni d'Élite del Gladiatore Astrale"] = {
471977,
},
["Set: Armatura da Druido d'Élite del Gladiatore Astrale"] = {
471978,
},
["Set: Armatura da Evocatore d'Élite del Gladiatore Astrale"] = {
471979,
},
["Set: Armatura da Cacciatore d'Élite del Gladiatore Astrale"] = {
471980,
},
["Set: Armatura da Mago d'Élite del Gladiatore Astrale"] = {
471981,
},
["Set: Armatura da Monaco d'Élite del Gladiatore Astrale"] = {
471982,
},
["Set: Armatura da Paladino d'Élite del Gladiatore Astrale"] = {
471983,
},
["Set: Armatura da Sacerdote d'Élite del Gladiatore Astrale"] = {
471984,
},
["Set: Armatura da Ladro d'Élite del Gladiatore Astrale"] = {
471985,
},
["Set: Armatura da Sciamano d'Élite del Gladiatore Astrale"] = {
471986,
},
["Set: Armatura da Stregone d'Élite del Gladiatore Astrale"] = {
471987,
},
["Set: Armatura da Guerriero d'Élite del Gladiatore Astrale"] = {
471988,
},
["RP Scene 0008 Convo"] = {
471991,
},
["RP Scene 0009 Convo"] = {
471994,
},
["Morso del Dente d'Oro"] = {
471996,
472069,
},
["Luce e Ombra"] = {
471997,
471998,
472000,
},
["Global - Replace Stand With ReadyUnarmed (Spawn)"] = {
472003,
},
["Global - Replace Stand With Ready2H (Spawn)"] = {
472004,
},
["RP Scene 0010 Convo"] = {
472007,
},
["RP Scene 0011 Convo"] = {
472008,
},
["Arsenale: Armi del Pretendente Forgiato"] = {
472010,
},
["Arsenale: Armi del Gladiatore Forgiato"] = {
472011,
},
["Arsenale: Armi d'Élite del Gladiatore Forgiato"] = {
472012,
},
["Arsenale: Armi del Pretendente Stimato"] = {
472013,
},
["Arsenale: Armi del Gladiatore Stimato"] = {
472014,
},
["Arsenale: Armi d'Élite del Gladiatore Stimato"] = {
472015,
},
["RP Scene 0012 Convo"] = {
472016,
},
["Deposito di Cavafonda"] = {
472017,
},
["Ingordigia Energetica"] = {
472019,
},
["Arsenale: Armi del Pretendente Astrale"] = {
472021,
},
["Arsenale: Armi del Gladiatore Astrale"] = {
472022,
},
["Arsenale: Armi d'Élite del Gladiatore Astrale"] = {
472023,
},
["RP Scene 0013 Convo"] = {
472024,
},
["RP Scene 0014 Convo"] = {
472025,
},
["Void Spark - Complete [DNT]"] = {
472026,
},
["RP Scene 0015 Convo"] = {
472027,
},
["Smacchiasangue"] = {
472028,
472177,
472179,
472183,
472193,
472203,
1219478,
1222347,
},
["RP Scene 0016 Convo"] = {
472029,
},
["RP Scene 0017 Convo"] = {
472033,
},
["RP Scene 0018 Convo"] = {
472034,
},
["RP Scene 0019 Convo"] = {
472037,
},
["[DNT] Xal'aport on Player"] = {
472040,
},
["[Do not use][DNT]Intrepid Strike"] = {
472055,
},
["Caos Ardente"] = {
472056,
472057,
},
["Rune Risonanti"] = {
472065,
},
["Indicatore Viaggi nel Tempo di The Burning Crusade"] = {
472067,
},
["Indicatore Viaggi nel Tempo di Wrath of the Lich King"] = {
472068,
},
["Blocco: Fulmine"] = {
472075,
},
["Blocco: Moneta e Bomba"] = {
472076,
},
["Celerità Instabile"] = {
472077,
472085,
472086,
},
["Blocco: Fiamma"] = {
472078,
},
["Blocco: Moneta"] = {
472079,
},
["Blocco: Bomba"] = {
472080,
},
["Blocco: Moneta e Fulmine"] = {
472082,
},
["Blocco: Fiamma e Bomba"] = {
472083,
},
["Blocco: Fiamma e Moneta"] = {
472087,
},
["Blocco: Fulmine e Bomba"] = {
472088,
},
["Blocco: Fulmine e Fiamma"] = {
472089,
},
["Evocazione Scheletri"] = {
472093,
472105,
472106,
472107,
472108,
472119,
472147,
},
["[PH] Strengthen Cyrce's Circlet - REUSE"] = {
472099,
},
["Boss Goblin"] = {
472100,
472101,
1216936,
},
["Nessun Blocco"] = {
472123,
},
["Turbo-Risucchio 5000"] = {
472125,
472127,
472350,
472580,
},
["Eccezionale Perizia nella Sanitizzazione 3"] = {
472152,
},
["Tiro Grosso"] = {
472153,
472169,
1322569,
},
["Commanding Roar [PH]"] = {
472155,
},
["Vilpipistrello del Gladiatore Astrale"] = {
472157,
},
["Eccezionale Perizia nella Sanitizzazione 2"] = {
472160,
},
["Apertura Mentale 2"] = {
472163,
},
["Apertura Mentale 3"] = {
472164,
},
["Sovraccarico dello Scartacampo 9001"] = {
472167,
},
["[DNT] Ping Bargus"] = {
472168,
472690,
},
["Ricarica dello Scartacampo 9001"] = {
472170,
472171,
},
["Sovraccarico Imminente dello Scartacampo 9001"] = {
472172,
},
["[DNT] Awaken Construct"] = {
472176,
},
["Sgretolamento della Volontà di Vesheen"] = {
472192,
},
["Punty"] = {
472194,
},
["Lancio Tempestoso"] = {
472198,
472199,
472207,
},
["[DNT] Guide Flame"] = {
472200,
},
["[DNT] Guide Flame - Visual"] = {
472201,
},
["[DNT][DNT] Kill Aura Credit Test - Desolace"] = {
472202,
},
["Schieramento Sollevabot"] = {
472204,
472206,
472208,
},
["[DNT][DNT] Desolace Credit Check"] = {
472205,
},
["[DNT] Flag Tracking Quest 01"] = {
472209,
},
["Modulo di Rischieramento"] = {
472219,
1215463,
1217281,
},
["Rancore Sferzante"] = {
472220,
472222,
1221259,
1221791,
},
["Totem dell'Acqua Sospetto di Minadoro"] = {
472221,
},
["Rancore Galvanizzato"] = {
472223,
472225,
1221256,
1221790,
},
["Totem della Nuova Terra di Minadoro"] = {
472230,
},
["Cannone Ruggente Esplosivo"] = {
472231,
472233,
472237,
472242,
473154,
473219,
474602,
1218505,
1220510,
},
["Potenziamento di Alleria"] = {
472240,
472250,
},
["[DNT] - disable flying"] = {
472249,
},
["Inquinanti in Quarantena"] = {
472251,
472252,
},
["Lanciatore Lunare"] = {
472253,
},
["add decor item test"] = {
472255,
},
["Totem del Fuoco Riparato di Minadoro"] = {
472260,
},
["Sopravvivenza alla Tempesta del Vuoto!"] = {
472262,
},
["Act 2 - Q08 - Void storm survived 04 - Trigger Spell on Missile Impact [DNT]"] = {
472268,
1221323,
},
["Act 2 - Q08 - Void storm survived 06 - Kill Credit with Label to Player Only [DNT]"] = {
472272,
},
["Trasporto De-Inquinante"] = {
472275,
},
["Lancio De-Inquinante"] = {
472276,
},
["[DNT] Raz'ida CDI change"] = {
472278,
},
["Stomp Trigger [DNT]"] = {
472279,
472280,
},
["Trasporto Inquinanti"] = {
472281,
},
["Pickup Trigger [DNT]"] = {
472282,
472283,
},
["Small Visual [DNT]"] = {
472285,
},
["Large Visual [DNT]"] = {
472286,
},
["Spettacolo di Scintille"] = {
472295,
472296,
472297,
472306,
1214687,
1218338,
},
["Icona della Fiamma"] = {
472308,
},
["Icona della Moneta"] = {
472309,
},
["Icona della Bomba"] = {
472310,
},
["[DNT] Clear Zaps"] = {
472313,
},
["Act 2 - Q08 - Area - Shan'dorah - Summon Arator [DNT]"] = {
472314,
},
["Act 2 - Q08 - Arator's Resist Vesheen's Power Area Trigger [DNT]"] = {
472316,
},
["Supporto per Arator"] = {
472318,
},
["11.0 Delves - Nerubian01 - Stuck Goblin Flailing (Hufton)"] = {
472319,
},
["Veterano di Forgiardente"] = {
472321,
472650,
473169,
473233,
473234,
473237,
473241,
473250,
1223582,
},
["[NYI] Lasso Ability"] = {
472322,
},
["Resistenza al Potere di Vesheen"] = {
472328,
472344,
},
["Assalto Risentito"] = {
472329,
},
["Terreno Sorvegliato"] = {
472338,
},
["[DNT] Brother 01 Credit"] = {
472341,
},
["[DNT] Brother 02 Credit"] = {
472342,
},
["[DNT] Brother 03 Credit"] = {
472343,
},
["Fulmine e Bomba"] = {
472346,
472347,
473030,
473140,
473141,
},
["Attrezzatura da Pacifista"] = {
472351,
473021,
473031,
473033,
473041,
473045,
473048,
473055,
1213551,
1215044,
1215045,
1215050,
1215052,
1215054,
1215240,
1215958,
1215959,
1215960,
1215962,
1215963,
1215964,
1215970,
1221255,
1221261,
1221264,
1221285,
1221286,
1232541,
1232542,
1232684,
1232696,
1233162,
},
["Evocazioni Infauste"] = {
472352,
},
["Processione Divina"] = {
472361,
},
["Punto di Vista di Brann"] = {
472362,
472422,
472964,
},
["[DNT] Unseeming Shift - +5 Stacks"] = {
472363,
},
["Inizia"] = {
472364,
1215063,
1215064,
},
["Fuori da Qui!"] = {
472365,
},
["Non Stare sulle Ragnatele"] = {
472366,
},
["Act 2 - Q08 - Arator Halfway to Shadowlord Vesheen 02 - Conversation [DNT]"] = {
472367,
},
["Johnny Meraviglia"] = {
472369,
},
["Totem dell'Aria Sovrautilizzato di Minadoro"] = {
472371,
},
["Oil Splash [DNT]"] = {
472372,
},
["Counter Check [DNT]"] = {
472373,
472377,
1215764,
1215765,
1215777,
1215778,
},
["Completion Event [DNT]"] = {
472375,
1215763,
1215780,
},
["Preload (DNT)"] = {
472376,
472379,
473167,
473174,
473175,
1286940,
},
["Pausa nella Storia"] = {
472380,
},
["Missile [DNT]"] = {
472382,
1215935,
1232340,
},
["[DNT] Unbound Dissolve Out 3 sec"] = {
472383,
},
["[DNT] Flickering Lantern - NPC"] = {
472385,
},
["[DNT] Treasure - Complex 01 Complete"] = {
472386,
},
["Impeto Conduttivo"] = {
472389,
},
["Holding Clothes [DNT]"] = {
472427,
},
["Implosione di Forza Penetrante"] = {
472428,
1244993,
},
["Holding Cards [DNT]"] = {
472429,
},
["Holding Pool Floaties [DNT]"] = {
472430,
},
["Evangelismo"] = {
472433,
},
["[DNT] Sahra Color"] = {
472436,
},
["[DNT] Ghost Blue"] = {
472437,
},
["[DNT] Ghost Purple"] = {
472438,
},
["Rosa Vivente"] = {
472439,
},
["Prova Rampino per Ragnatele"] = {
472441,
472444,
},
["[DNT] Inner Sanctum Arcane Storm"] = {
472442,
},
["Ehilà!"] = {
472445,
},
["Trasporto Goblin Svenuto"] = {
472448,
},
["Cosmetic - Goblin - Sleep (Dead Anim+ZzZ)"] = {
472451,
},
["Bunny Arrow Visual"] = {
472455,
472473,
472494,
473588,
},
["Cappello Comodo"] = {
472456,
1283801,
},
["Canalizzazione Naga"] = {
472459,
},
["Caricatore Missile"] = {
472460,
},
["Riafferratore dei Micciascura"] = {
472461,
472462,
},
["Afferratutto 9000"] = {
472464,
},
["[DNT] Rage"] = {
472469,
},
["Carburante Vile"] = {
472474,
472475,
472510,
472511,
},
["Furia dell'Orso"] = {
472476,
472478,
},
["Set: Spallacci della Gratitudine Vera"] = {
472477,
},
["Scopa della Megera dell'Amore"] = {
472479,
},
["Modificatori Assaltatori"] = {
472483,
1266068,
1266075,
},
["Scopa di Lunargenta"] = {
472487,
1263739,
},
["Scopa della Megera del Crepuscolo"] = {
472488,
},
["Scopa della Megera del Cielo"] = {
472489,
},
["Assunzione"] = {
472491,
472612,
472613,
472614,
},
["[DNT]Radiant Light Cancel Flying Aura"] = {
472502,
},
["[DNT] Drain Reshii"] = {
472503,
},
["Set: Spallacci della Gratitudine della Megera del Cielo"] = {
472509,
},
["Set: Spallacci della Gratitudine della Megera del Crepuscolo"] = {
472514,
},
["Energize 2/s"] = {
472515,
},
["Runa Vantus - Cavafonda"] = {
472516,
1222234,
1222239,
},
["Runa Vantus - Liberazione di Cavafonda"] = {
472517,
472534,
472535,
472951,
},
["[DNT] Lifeless"] = {
472520,
},
["Runa Vantus - Re Cromato Gallywix"] = {
472521,
472591,
},
["11.1 Delves - Nerubians01 - V05 - Hookshot: Pt 2. Jump Charge (Hufton)"] = {
472522,
},
["Prigione Scuotiterra"] = {
472528,
472542,
472545,
472551,
472630,
472631,
474461,
1213676,
1215760,
1220769,
1221060,
},
["Act 2 - Q10 - Maw Gateway used 01 - Despawn Personal Invis Clones + AICast [DNT]"] = {
472529,
},
["[DNT] Crackling Activation"] = {
472530,
},
["Laserato in Modo Letale"] = {
472532,
1216151,
},
["Sansone"] = {
472536,
},
["Runa Vantus - Vexie e i Pestaruote"] = {
472541,
472604,
},
["Lancio Personaggio"] = {
472543,
},
["Furia della Viverna"] = {
472550,
472552,
},
["Controllo del Disinnesco"] = {
472557,
472646,
},
["Pulizia Spazzatura"] = {
472565,
472657,
474166,
},
["Premi il Pulsante Giallo"] = {
472572,
},
["Premi il Pulsante Rosso"] = {
472573,
},
["Premi il Pulsante Verde"] = {
472574,
},
["Premi il Pulsante Blu"] = {
472575,
},
["Gazlowe Hold Clipboard/notes/paper + write [DNT]"] = {
472579,
},
["Green Visual [DNT]"] = {
472581,
},
["Blue Visual [DNT]"] = {
472582,
},
["Red Visual [DNT]"] = {
472583,
},
["Yellow Visual [DNT]"] = {
472584,
},
["Submerged [DNT]"] = {
472585,
1229742,
},
["Protocollo di Disinnesco"] = {
472587,
},
["Failure Damage [DNT]"] = {
472588,
},
["Radiazione Arcana"] = {
472589,
472767,
1219248,
},
["Vuoto Manifesto"] = {
472590,
472667,
474416,
474417,
474418,
},
["Runa Vantus - Mug'zee, Capi della Sicurezza"] = {
472592,
472598,
},
["Runa Vantus - Bandito con un Braccio Solo"] = {
472593,
472599,
},
["Runa Vantus - Ingraniere Lockenstock"] = {
472594,
472600,
},
["Runa Vantus - Stix Tritabrande"] = {
472595,
472601,
},
["Runa Vantus - Rik Riverbero"] = {
472596,
472602,
},
["Runa Vantus - Calderone del Massacro"] = {
472597,
472603,
},
["[DNT] Wounded Broker Effect"] = {
472605,
},
["Replacement Hat"] = {
472624,
},
["11.1 Delves - Nerubians01 - V05 - Squishy Grub (Hufton)"] = {
472638,
},
["Calcacinghiale"] = {
472639,
472640,
},
["Schieramento Traiprofitti M.A.X. 9000"] = {
472641,
472643,
472644,
472645,
472851,
},
["Test Hotfix bug 10/2/24"] = {
472655,
},
["Estorsione"] = {
472659,
1224443,
},
["Assalto di Raffica"] = {
472663,
},
["Burrasca di Dardi"] = {
472671,
472672,
472682,
472691,
474528,
474552,
1282886,
1282893,
1282895,
1282911,
1283130,
},
["Holding Remote Control [DNT]"] = {
472680,
472698,
1215166,
},
["Personaggio Lanciato"] = {
472684,
},
["Creazione Potenziata"] = {
472700,
},
["Aiutante"] = {
472701,
},
["Realtà Strappata"] = {
472704,
472854,
472860,
472864,
},
["Ondata Ombrale"] = {
472706,
474422,
474423,
474425,
1214546,
1214550,
1214608,
},
["Guscio di Copertura"] = {
472707,
472708,
472710,
},
["Evento Ripetibile - Compari Ignobili - Placca del Punteggio"] = {
472711,
},
["Alzare la Posta"] = {
472718,
472720,
472721,
},
["Scarpe Lisce"] = {
472719,
},
["Tubo"] = {
472725,
},
["Vincolo in Crine di Cavallo"] = {
472729,
472731,
},
["Grido Debilitante"] = {
472732,
472733,
472736,
472739,
472791,
474170,
1219491,
},
["Verifica di 51CUR3ZZ-4"] = {
472737,
472748,
},
["Tiro Tubo"] = {
472738,
},
["Rigurgito Schizzante"] = {
472745,
472746,
472747,
472754,
472758,
474129,
},
["Canto del Demolitore"] = {
472752,
},
["Spezzettamento Insetti"] = {
472756,
},
["Lancio Cassa Goblin"] = {
472760,
},
["Spiaccico Viscido"] = {
472768,
},
["[DNT] Anima Dissolve + Transform Invis Stalker - Fast"] = {
472769,
},
["Cassa di Poltiglia Molto Remunerativa"] = {
472770,
},
["[DNT] Anima Dissolve + Transform Invis Stalker - Slow"] = {
472771,
},
["Cassa di Poltiglia Vagamente Remunerativa"] = {
472772,
},
["Scatola di Poltiglia Leggermente Remunerativa"] = {
472773,
},
["[DNT] Imbedded Crystal"] = {
472774,
},
["Leak Visual [DNT]"] = {
472775,
},
["Spruzzo di Melma"] = {
472776,
472777,
},
["Spark Visual [DNT]"] = {
472778,
},
["Outline Validation [DNT]"] = {
472780,
},
["Gettone: Fulmine"] = {
472783,
},
["Folgore Perfida"] = {
472784,
},
["Tempesta Caricata"] = {
472787,
},
["[DNT] Firebud Pollen Collect"] = {
472788,
},
["Summon Flametouched Mana Ray [DNT]"] = {
472789,
},
["Strattone Possente"] = {
472792,
472793,
472795,
472817,
472818,
472822,
472825,
472827,
472829,
472831,
472836,
472840,
474080,
474286,
474313,
1215845,
1219609,
1253305,
1269927,
1269932,
1270114,
1299667,
},
["COSMETIC - Flametouched Mana Ray [DNT]"] = {
472797,
},
["Grancontusione di Brann"] = {
472803,
473634,
473645,
473646,
1213202,
},
["Uccisione: Tavoletta"] = {
472804,
},
["Aspirazione dell'Innervazione"] = {
472808,
},
["[DNT] Unraveling Cosmetic"] = {
472810,
},
["Traiprofitti M.A.X. 9000"] = {
472814,
},
["Danni Periodici Lanciafiamme"] = {
472816,
},
["Channel: Carry Sack [DNT]"] = {
472820,
},
["[DNT] Issam Cosmetic"] = {
472823,
},
["Gettone: Fiamma"] = {
472828,
},
["Gettone: Moneta"] = {
472832,
},
["Gettone: Bomba"] = {
472837,
},
["Bombardamento Incendiario"] = {
472839,
472844,
472845,
472846,
472847,
},
["Strattone Mancato"] = {
472841,
},
["Perforazione Strangolotagliente"] = {
472843,
},
["Trucco della Corda"] = {
472848,
473716,
473721,
474076,
},
["Inserimento Gettone Bomba"] = {
472868,
},
["Utilità: Squarcio del Vuoto"] = {
472869,
},
["Diario di Sopravvivenza dell'Esploratore"] = {
472873,
472874,
},
["Carica di Prossimità"] = {
472875,
472884,
472887,
472890,
},
["Rimuovi tutte le creature"] = {
472876,
},
["Inserimento Gettone Fulmine"] = {
472882,
},
["Undermine Arena Reaction Trigger - Low Health"] = {
472883,
},
["Undermine Arena Reaction Trigger"] = {
472885,
},
["Inserimento Gettone Fiamma"] = {
472886,
},
["Frantumazione Ossea"] = {
472888,
474065,
},
["Inserimento Gettone Moneta"] = {
472889,
},
["Undermine Arena VO Cooldown Aura"] = {
472905,
},
["Guanto G.R.A.V."] = {
472908,
472909,
472914,
473039,
473044,
473050,
},
["Salute 80%"] = {
472911,
},
["Undermine Arena VO Cooldown Aura Player Death"] = {
472913,
},
["[DNT] Ping Ritual Site"] = {
472925,
},
["[DNT] Arcane Meltdown"] = {
472926,
},
["Cacciatore - Capobranco - Evocazione: Orso - Dissoluzione"] = {
472934,
},
["[DNT] Ping Wastelanders for Barks"] = {
472936,
},
["Fulmine e Fiamma"] = {
472944,
472948,
473139,
},
["[DNT] Arcane Explosion on Stave"] = {
472946,
},
["Random Arcane Visual Effect"] = {
472949,
1215890,
1269287,
},
["Visuale Raggio Arcano Casuale"] = {
472950,
},
["Forziere della Nemesi"] = {
472952,
1239535,
1270179,
},
["Cast Spell if Condition Met [DNT]"] = {
472963,
},
["Barra del Veicolo - Avanti"] = {
472968,
},
["Kill Credit Timer 01 [DNT]"] = {
472973,
},
["Kill Credit Timer 02 [DNT]"] = {
472976,
},
["[DNT] Boss Channeling Visual"] = {
472977,
},
["Bruciaaa!"] = {
472989,
},
["Reputation"] = {
472995,
1249784,
1260591,
},
["Rimozione Cammino della Storia"] = {
472996,
472998,
473000,
473001,
473759,
1256716,
1258360,
1285044,
1285664,
1285926,
},
["Portale: Mmarn"] = {
472997,
},
["Bobina Carica di Dinamite"] = {
472999,
473027,
},
["Bobina di Valuta Premium"] = {
473002,
},
["[DNT] Mech Debuff"] = {
473003,
},
["[DNT] Q02a+b Complete Ping"] = {
473004,
},
["Valuta Premium"] = {
473017,
},
["Set: Vesti dei Cieli Brillanti"] = {
473025,
},
["Set: Vesti dei Cieli Radiose"] = {
473026,
},
["Moneta e Fulmine"] = {
473029,
473142,
473143,
474664,
},
["Ritmo Dominante"] = {
473035,
473037,
1216646,
},
["Radice Infilzante"] = {
473046,
473047,
},
["Marea Rapida"] = {
473051,
473052,
},
["Ricerca Rinfreschi"] = {
473056,
},
["Pulitore di Cadaveri"] = {
473069,
},
["Risveglio delle Paludi"] = {
473070,
473081,
},
["Sangue Nero Ribollente"] = {
473072,
},
["Intrattenimento!"] = {
473073,
},
["[DNT] Blocker"] = {
473083,
473084,
1247021,
1249082,
},
["[DNT] Distance Tracker"] = {
473085,
473367,
473368,
1229071,
},
["Acido Fuoriuscito"] = {
473086,
},
["Piazzamento Gusciobombe"] = {
473087,
},
["Fenicotteri Rabbiosi"] = {
473088,
},
["Cibo Scaduto"] = {
473089,
},
["Cleanup A [DNT]"] = {
473094,
1218676,
1218677,
},
["Cleanup B [DNT]"] = {
473095,
1218678,
1218679,
},
["Cleanup C [DNT]"] = {
473097,
1218680,
1218681,
},
["Cleanup D [DNT]"] = {
473098,
1218682,
1218683,
},
["Cleanup E [DNT]"] = {
473099,
1218684,
1218685,
},
["Cleanup F [DNT]"] = {
473100,
1218686,
1218687,
},
["Cleanup G [DNT]"] = {
473101,
1218688,
1218689,
},
["Validation Aura - Credit [DNT]"] = {
473102,
},
["Acque Fangose"] = {
473112,
473114,
473116,
473126,
1217802,
},
["Badile del Mozzo"] = {
473118,
},
["Remo del Mozzo"] = {
473120,
},
["Ascia Tagliacollo Tempestosa del Signore del Saccheggio"] = {
473121,
},
["Stocco Tempestoso del Signore del Saccheggio"] = {
473122,
},
["Sciabola Tempestosa del Signore del Saccheggio"] = {
473123,
},
["Sigillo Tempestoso del Signore del Saccheggio"] = {
473124,
},
["Sparafuoco Tempestoso del Signore del Saccheggio"] = {
473125,
},
["Segugio delle Rocce Mica"] = {
473127,
},
["Pappagallo Saccheggiato"] = {
473128,
},
["[DNT] TP To Player"] = {
473129,
},
["[DNT] Arcane Meltdown - NPC"] = {
473130,
},
["Mucchio di Bombe"] = {
473132,
1214345,
},
["Aura [DNT]"] = {
473136,
},
["Tagliaonde d'Annata di Soweezi"] = {
473137,
},
["Allineamento Matrice del Cristallo"] = {
473145,
},
["Complete Siren Isle Puzzle [DNT]"] = {
473146,
},
["Ricarica Fiamma Pilota"] = {
473147,
},
["Riflettore (Scalato alla Creatura)"] = {
473150,
},
["Explored (DNT)"] = {
473151,
},
["Roccia in Bottiglia"] = {
473162,
473163,
},
["Iperbobina"] = {
473164,
},
["Ben Nutrito Unto"] = {
473173,
473181,
473183,
473184,
},
["Serie Voltaica"] = {
473178,
},
["Spolverino per Nocche"] = {
473179,
},
["Tagliaonde Bronzeo dei Goblin"] = {
473188,
},
["Eruzione d'Azerite"] = {
473196,
473198,
1213138,
1227386,
},
["Piazzamento Trofeo"] = {
473204,
1226254,
1226257,
1226258,
},
["Presenza Innaturale"] = {
473206,
},
["Frantumazione Runica"] = {
473207,
},
["Summon Slimes [DNT]"] = {
473208,
},
["Percosso!"] = {
473209,
},
["Attivazione - Frantumazione Runica"] = {
473210,
},
["Blitz di Cannalunga"] = {
473211,
},
["[DNT] Summon Void Creeper"] = {
473213,
473731,
},
["[DNT] Transform non party members"] = {
473225,
},
["Evocazione: Razzomobile, Riavvio 3"] = {
473231,
},
["[DNT] Summon Distressed Fox"] = {
473236,
},
["Incoraggiamento dei Sostenitori"] = {
473239,
},
["Contusione da Prima Pagina"] = {
473242,
473243,
473246,
},
["RP Scene 0001 Jetpacks"] = {
473247,
},
["[DNT] Spellguard Aura"] = {
473249,
},
["[DNT]TEST - Instant Mana Burn"] = {
473252,
},
["[DNT] Red Caution"] = {
473255,
},
["[DNT] INSTANT Power Burn Test AreaTrigger"] = {
473256,
},
["Dispersione Folla"] = {
473258,
474514,
474517,
},
["Evocazione: Strisciante Vincolato"] = {
473272,
},
["Evocazione: Osservatore Vincolato"] = {
473274,
},
["Attivazione Invenzioni!"] = {
473276,
1215199,
1221320,
},
["Orso Bruno di Barbabronzea"] = {
473280,
473281,
473521,
473703,
1222803,
1222804,
},
["Disturbaonde 2000"] = {
473282,
},
["Relitto Pericoloso"] = {
473284,
},
["Elettrificazione Eccessiva"] = {
473287,
},
["Walk and Talk [DNT]"] = {
473292,
},
["[DNT] Boss Aura"] = {
473296,
},
["Liu il Viandante"] = {
473300,
},
["[DNT] Geological Report"] = {
473301,
},
["D'Acqua Dolce"] = {
473303,
},
["Tempesta Cerebrale"] = {
473304,
473307,
473309,
1214748,
1215423,
1215424,
1217227,
},
["[DNT] Technician Report"] = {
473305,
},
["[DNT] Botanical Report"] = {
473306,
},
["[DNT] Reverse Cast Petting"] = {
473308,
},
["[DNT] Spellvis for Croc Trophy"] = {
473310,
},
["[DNT] Spellvis for Rat Trophy"] = {
473311,
},
["[DNT] Spellvis for Captain Trophy"] = {
473318,
},
["Nei Panni dell'Orso"] = {
473326,
},
["Move Position [DNT]"] = {
473329,
},
["Muco Viscoso"] = {
473330,
473332,
473343,
},
["\"Applied Mixology\" - Arcane Swirly State Visual [DNT]"] = {
473334,
},
["Assalto Amplificato"] = {
473335,
},
["Hide Feedback Effects (DNT)"] = {
473336,
},
["\"Applied Mixology\" - Azerite Swirly State Visual [DNT]"] = {
473337,
},
["\"Applied Mixology\" - Void Swirly State Visual [DNT]"] = {
473339,
},
["Nei Panni della Viverna"] = {
473340,
},
["Il Tesoriere"] = {
473341,
},
["Set Bit [DNT]"] = {
473344,
},
["Voidstorm [DNT]"] = {
473345,
1223300,
},
["Missile di Sangue Nero Periodico"] = {
473346,
},
["Rilascio di Sangue"] = {
473347,
473348,
1270258,
1270261,
},
["Elettrofrantumazione"] = {
473351,
473836,
473838,
},
["Dispersore di Feromoni"] = {
473352,
473353,
474033,
474034,
},
["[DNT] Container 1 Filled"] = {
473361,
},
["Portale: Marche Occidentali"] = {
473366,
474319,
},
["Accuratezza dell'Aquila"] = {
473369,
},
["[DNT] Artifact Ping"] = {
473371,
473372,
473373,
},
["Voltaggio Biforcato"] = {
473376,
},
["Inferno di Proiettili"] = {
473378,
},
["[DNT] Artifact Visible"] = {
473381,
},
["Senza Mirino"] = {
473385,
},
["Tiro di Scarti"] = {
473388,
1218448,
},
["Vuoto Protettivo"] = {
473389,
},
["[DNT] Void Barrier"] = {
473393,
},
["Riconfigurazione per Lancio d'Incantesimi"] = {
473400,
},
["Riconfigurazione per Combattimento in Mischia"] = {
473401,
},
["Imbroglio!"] = {
473402,
},
["G.O.L.E.M. Jr."] = {
473407,
},
["Campo Minato"] = {
473415,
1216505,
1216515,
1216516,
1216619,
1283525,
1283529,
1283552,
1283564,
1283614,
1289671,
1289750,
},
["Esame Cristallo"] = {
473418,
},
["Evocazione: Alleria Durante l'Attacco"] = {
473422,
},
["Alleria Durante l'Attacco"] = {
473423,
},
["Inseguimento dell'Oscurità"] = {
473430,
},
["Succo Sprint"] = {
473434,
},
["Validation Aura - Recent [DNT]"] = {
473437,
},
["Teletrasporto: Porta del Sole Calante"] = {
473442,
473542,
},
["Teletrasporto: Assedio al Tempio di Niuzao"] = {
473455,
473565,
},
["Teletrasporto: Birrificio Triplo Malto"] = {
473456,
473566,
},
["Teletrasporto: Segrete Mogu'shan"] = {
473458,
473569,
},
["Teletrasporto: Cuore della Paura"] = {
473460,
473571,
},
["Summon Wyvern - FX"] = {
473461,
},
["Teletrasporto: Terrazza dell'Eterna Primavera."] = {
473462,
473572,
},
["Teletrasporto: Regno del Tuono"] = {
473463,
473573,
},
["Teletrasporto: Assedio di Orgrimmar"] = {
473465,
473575,
},
["Puzzo di Putrobranchia"] = {
473468,
},
["11.2 K'aresh - LS06 - Q03 - Flamethrower Backpack (SMART)"] = {
473470,
},
["Annullamento Inseguimento dell'Oscurità"] = {
473471,
},
["Pila di Spazzatura di Jani"] = {
473472,
},
["Putrobranchia Pungente"] = {
473474,
473475,
},
["Active Event [DNT]"] = {
473483,
},
["Wave Start Backup [DNT]"] = {
473484,
},
["Wave Start Backup Credit [DNT]"] = {
473485,
},
["Wave 1 Complete Ping [DNT]"] = {
473486,
},
["Sovraccarico del Sifone"] = {
473489,
},
["Dalla Morte, la Vita"] = {
473491,
1221200,
},
["Giro di Rulli"] = {
473492,
},
["Medicina Cattiva"] = {
473494,
1244943,
},
["Imbrogliato di Recente"] = {
473497,
},
["Guida della Squarciacieli"] = {
473502,
473503,
},
["Wave 2 Complete Ping [DNT]"] = {
473505,
},
["Cosparso di Petrolio"] = {
473507,
},
["Wave 3 Complete Ping [DNT]"] = {
473509,
},
["Wave 4 Complete Ping [DNT]"] = {
473511,
},
["Banchetto dei Dannati"] = {
473513,
1215984,
},
["Kill Credit: Waves Complete [DNT]"] = {
473514,
473517,
473528,
},
["[DNT] Intro - Swap Amps"] = {
473515,
},
["Shhhhhh!"] = {
473518,
1223557,
1270750,
1270762,
1270763,
},
["Innesco Instabile"] = {
473520,
1301778,
},
["Faretra di Ventolesto"] = {
473523,
},
["Serbatoio Vuoto"] = {
473531,
1214332,
},
["Vortice di Pugni"] = {
473539,
473541,
},
["Pozzo dell'Oscurità"] = {
473540,
473576,
1222949,
1223803,
1223804,
},
["[DNT] Arathi Sprinter"] = {
473543,
},
["[DNT] Player Appearance Aura - Tier 4"] = {
473545,
},
["Liu il Sonnolento"] = {
473547,
},
["Bombavuota"] = {
473548,
1219334,
},
["A.B.C."] = {
473549,
473594,
473637,
473651,
1217652,
1217653,
1217743,
1217748,
1217751,
1218403,
},
["[DNT] Unreliable Goblin Waveshredder"] = {
473578,
},
["[DNT] Unreliable Goblin Waveshredder Explosion"] = {
473580,
},
["Ascensore Verso il Basso"] = {
473582,
},
["Rune della Ripartenza"] = {
473585,
},
["Ripartenza dalla Cripta"] = {
473586,
},
["Trasporto Batteria"] = {
473587,
473592,
473807,
1225953,
1225986,
1225991,
1225993,
1225997,
1225998,
1226003,
1226036,
1226050,
1294429,
},
["Possesso dell'Archibugio di Precisione"] = {
473593,
},
["Tesoro!"] = {
473597,
},
["Count Aura [DNT]"] = {
473599,
},
["Event Checker [DNT]"] = {
473623,
},
["Abandon To the Veiled Market [DNT]"] = {
473625,
},
["Camminatore Oscuro"] = {
473627,
},
["Lancio Batteria Carica"] = {
473628,
473711,
473712,
},
["Event Choice Debugger [DNT]"] = {
473635,
},
["Manutenzione Impegnativa"] = {
473636,
473638,
},
["Fiala Infranta"] = {
473648,
473649,
},
["Scartobomba"] = {
473650,
473652,
473653,
473654,
1213681,
1214083,
1217753,
1217755,
1217765,
1217773,
},
["Febbre Entusiastica!"] = {
473655,
473797,
1218060,
},
["Lancia del Vuoto"] = {
473661,
1223889,
},
["Grido Pulsante"] = {
473663,
473668,
473672,
},
["[DNT] Lorewalking Teleport to Stormwind"] = {
473665,
},
["Disco Prismatico"] = {
473675,
},
["Urto dell'Orso"] = {
473680,
473706,
474124,
},
["[DNT] Cosmetic Object"] = {
473682,
},
["Tempesta di Rotelle"] = {
473684,
473686,
},
["Gel Esplosivo Cinetico"] = {
473688,
473690,
473713,
473719,
},
["Contusione della Chiave ad Arco"] = {
473691,
},
["[DNT] Power Gain Lockout"] = {
473692,
},
["Dispositivi Caricati Elettricamente"] = {
473707,
473708,
473709,
473710,
473720,
474082,
474357,
1215335,
},
["Pistola Caricata Elettricamente"] = {
473718,
1216179,
},
["[DNT] Tool Rack Visual"] = {
473723,
473732,
473733,
473734,
473735,
},
["Hazard Counter [DNT]"] = {
473727,
},
["Hazard Counter - Remove [DNT]"] = {
473730,
},
["[DNT] Crash Explosion"] = {
473736,
473737,
},
["Esplosivi Danneggiati"] = {
473738,
},
["Arruffapelo Meeksi"] = {
473739,
},
["Oscurità Totale"] = {
473740,
473769,
},
["Zampamolle Meeksi"] = {
473741,
},
["Ruzzolazampa Meeksi"] = {
473743,
},
["Pelditè Meeksi"] = {
473744,
},
["Rubabirra Meeksi"] = {
473745,
},
["Uso della Forza"] = {
473746,
},
["Accensione Console - LancioIA"] = {
473749,
},
["Calcio Rapido"] = {
473753,
},
["Lancio Addestramento"] = {
473760,
473761,
473762,
},
["pause for chat [DNT]"] = {
473766,
473771,
1217662,
},
["Fuga Panoramica - Epilogo"] = {
473767,
},
["Kill Credit - Biome D-28"] = {
473768,
},
["Calpestamento Fuoco"] = {
473770,
},
["Taglio Fendente"] = {
473772,
},
["Ricerca nel Sacco della Spazzatura"] = {
473773,
},
["[DNT] Abandon Teleport Pt 2 (JBO)"] = {
473774,
1214184,
},
["Accensione Console"] = {
473775,
},
["Completo Meccanico Cobalto"] = {
473777,
},
["Completo Meccanico Dorato"] = {
473778,
},
["Completo Meccanico Verde"] = {
473779,
},
["Completo Meccanico Violetto"] = {
473780,
},
["Usa Forza - LancioIA"] = {
473783,
},
["Recupero del Gatto!"] = {
473785,
},
["Bile Fetida"] = {
473788,
473789,
},
["Frenesia Entusiastica"] = {
473791,
},
["Taplist Aura [DNT]"] = {
473792,
},
["Frenesia Entusiastica!"] = {
473793,
473796,
},
["Lame Velenose"] = {
473794,
473795,
},
["Spawn Rare [DNT]"] = {
473798,
},
["SCARTO Terminato"] = {
473799,
},
["Cleanup [DNT]"] = {
473800,
556605,
1231274,
1257082,
1264282,
},
["Hazard Starts [DNT]"] = {
473801,
},
["Hazard Ends [DNT]"] = {
473802,
},
["Enemies Spawn [DNT]"] = {
473803,
},
["One Minute Warning [DNT]"] = {
473804,
473805,
},
["Rilascio Batteria"] = {
473808,
473809,
},
["Aura del Fanatismo"] = {
473810,
473812,
473813,
473814,
473815,
473818,
473819,
473820,
473822,
473823,
473824,
473826,
473827,
473828,
1214919,
1223890,
1223891,
1223893,
1223894,
},
["Attacco: Aura del Fanatismo"] = {
473811,
},
["Colpo dello Zelota"] = {
473816,
473817,
473821,
473825,
1214911,
},
["Canalizzazione Vuoto"] = {
473829,
1251403,
},
["Evocazione: Narathe"] = {
473833,
},
["Protezione di Narathe"] = {
473834,
1221590,
},
["Oro Falso"] = {
473841,
473857,
473883,
473885,
},
["Venti di Babordo"] = {
473842,
},
["Venti di Tribordo"] = {
473843,
},
["Dilaniamento d'Ombra"] = {
473845,
473864,
473867,
473868,
473899,
473902,
473915,
473916,
1253800,
},
["Tartaruga da Battaglia d'Alabastro Selvaggia"] = {
473861,
},
["Urto della Melma"] = {
473876,
},
["Melmato"] = {
473878,
},
["Gold Counter [DNT]"] = {
473889,
473890,
473891,
473892,
473893,
},
["Rimelmificazione"] = {
473895,
473903,
473913,
1297306,
1297309,
1297310,
},
["Scudo d'Assorbimelmento"] = {
473904,
1297307,
},
["Antico del Sapere"] = {
473909,
},
["Posizionamento Matrice di Difesa del Vuoto"] = {
473917,
},
["Collezione di Congegni Meccanici Verdi"] = {
473926,
},
["Vilinseguimento"] = {
473928,
473969,
473986,
473987,
473988,
1218185,
1223664,
1223665,
1223668,
1224285,
},
["Bot Shovel [DNT]"] = {
473929,
},
["Bot Activated [DNT]"] = {
473936,
},
["Channel: Cosmic Void Hands [DNT]"] = {
473938,
1251891,
},
["Channel: Cosmic Void Ball (With Pool) [DNT]"] = {
473939,
},
["Channel: Cosmic Void Beam From Target [DNT]"] = {
473940,
},
["Channel: Cosmic Void Ball [DNT]"] = {
473941,
1220606,
},
["Fuffi a Carica Manuale"] = {
473942,
},
["Bauffo a Carica Manuale"] = {
473945,
},
["Saccheggio d'Essenza"] = {
473949,
473950,
},
["\"Amico Anatroso\""] = {
473953,
},
["Schieramento Laser Fiammante"] = {
473954,
473955,
},
["[DNT] Scene: Play Cinematic"] = {
473956,
},
["Squalo delle Carte"] = {
473961,
473964,
473973,
},
["Ricerca dell'Essenza"] = {
473967,
},
["[DNT] Lorewalking Teleport to Orgrimmar"] = {
473971,
},
["Amico Sacerdote Coboldo"] = {
473974,
},
["Kaja'Cola E-S-Trema"] = {
473977,
},
["Mega Lattina di Kaja'Cola E-S-Trema"] = {
473978,
},
["Confezione Multipla di Kaja'Cola"] = {
473980,
473981,
473985,
},
["Corteccia Protettiva"] = {
473992,
},
["Dardo di Sangue Nero"] = {
473993,
},
["Espresso per Orgrimmar"] = {
473999,
474000,
1293517,
},
["Scossa Sismica della Trivella"] = {
474004,
},
["Miscelatura"] = {
474005,
},
["Rigurgito di Sangue"] = {
474008,
},
["[DNT]Copy Appearance"] = {
474010,
474063,
},
["[DNT]Move to boss"] = {
474011,
},
["[DNT]Trigger"] = {
474012,
1219613,
1219614,
},
["[ph]Trigger effect"] = {
474014,
},
["Contenitore di Lamentele 9000"] = {
474020,
474058,
},
["Sostituto della Carne Ultrapastorizzato"] = {
474023,
474027,
1220579,
},
["Seduto sulla Cassa"] = {
474024,
474139,
1215460,
1223054,
1244066,
1244080,
1281675,
},
["Cassa degli Arathi"] = {
474025,
},
["Arpioni per Recupero Clienti"] = {
474029,
474030,
},
["Schiacciamento del Vuoto"] = {
474031,
474032,
1239663,
1239667,
1240989,
},
["Energia del Vuoto Residua"] = {
474044,
},
["Espresso per Colletorto"] = {
474066,
474077,
474078,
},
["Coda di Lancio: Orso Bruno di Barbabronzea"] = {
474067,
},
["Coda di Lancio: Collegamento Fulminante"] = {
474070,
},
["Bot Cleanup [DNT]"] = {
474071,
},
["Teletrasporto: Colletorto"] = {
474073,
},
["Mazzata Pesante"] = {
474075,
},
["Collettore di Sangue Nero"] = {
474081,
474083,
474090,
474167,
474172,
474288,
474290,
},
["Drago Carnivoro Prismatico"] = {
474086,
},
["11.1 Delves - Nerubians01 - V05 - Stuck Goblin Web Shackles (Hufton)"] = {
474088,
},
["Purificazione Candela"] = {
474091,
474093,
474094,
474120,
},
["Ondata Settica"] = {
474092,
474098,
474125,
},
["Licenza di Smaltimento dei Rifiuti"] = {
474096,
},
["Respinta Spazzatura"] = {
474097,
},
["Cassa di Rifornimenti dei Precipizi Sacri"] = {
474100,
},
["Missile di Sangue 3"] = {
474101,
},
["Maledizione dell'Oscurità"] = {
474102,
474105,
474151,
1215803,
1215849,
1219505,
1253834,
},
["Dolcetto per Drago Carnivoro Verde Acqua"] = {
474103,
},
["Dolcetto per Drago Carnivoro Fangoso"] = {
474106,
},
["Dolcetto per Drago Carnivoro Nero"] = {
474108,
},
["Dolcetto per Drago Carnivoro alla Kaja'Cola"] = {
474109,
},
["Dolcetto per Drago Carnivoro Infuso di Tempesta"] = {
474110,
},
["Dolcetto per Drago Carnivoro Regale"] = {
474111,
},
["Dolcetto per Drago Carnivoro Cremisi"] = {
474112,
},
["Dolcetto per Drago Carnivoro Beige"] = {
474113,
},
["Recipienti del Meccagenio"] = {
474119,
474130,
474140,
1216391,
},
["Richiamo di Buferapiumata"] = {
474121,
474372,
474603,
474644,
474645,
474650,
474651,
474652,
},
["Repeatable Event - Dastardly Duos - Score Placard - bunny"] = {
474128,
},
["Moneta Missile 3"] = {
474131,
474135,
},
["[DNT]Cosmic"] = {
474132,
},
["[DNT] Camp Assignment - Complete Spell"] = {
474137,
},
["11.1.7 Lorewalking - Elves - Kill Credit - Teldrassil Quests (NJS)"] = {
474138,
},
["Rilascio Cassa dei Precipizi Sacri"] = {
474144,
},
["Lancio Cassa dei Precipizi Sacri"] = {
474145,
},
["Nero Regale"] = {
474147,
1215104,
1215125,
1215147,
},
["Fioritura di Massa"] = {
474149,
},
["Warbreaker FX TEST"] = {
474158,
},
["Morso Viscido"] = {
474160,
},
["Grido Rovinoso"] = {
474163,
},
["Goccia di Sangue Nero"] = {
474200,
474205,
},
["Additivi Tossici"] = {
474203,
474209,
474211,
474212,
},
["Creazione Diario Trascritto di un Kul Tirano"] = {
474207,
},
["A Malapena Compatta"] = {
474215,
474216,
},
["[DNT]Generic Power Bar Color - Purple/Shadow"] = {
474225,
},
["Infusione Illecita"] = {
474238,
1216919,
1217464,
1230289,
1230557,
1230560,
},
["Stomaco Vuoto"] = {
474251,
},
["[UNUSED] Innovation Volunteer"] = {
474255,
474258,
474259,
474261,
474262,
},
["Kirin Tor Campaign Countdown Widget (DNT)"] = {
474256,
},
["Sovraccarico Torrette"] = {
474264,
},
["<DNT> Arrow to Destination 2"] = {
474265,
},
["<DNT> Cancel ALL Arrow to Destination AND Cancel Aura"] = {
474267,
474442,
474455,
474510,
1222858,
1233049,
1233050,
1233051,
},
["Pile of Barrels of Tar VFX [DNT]"] = {
474269,
},
["Assalto Trivellante"] = {
474271,
},
["Kill Credit: Door Rune"] = {
474281,
},
["Formula Instabile"] = {
474282,
474283,
},
["Frenesia di Grinta"] = {
474285,
},
["Ruota Volante"] = {
474289,
474291,
474301,
474302,
},
["Posizionamento Barile di Pece"] = {
474299,
},
["Cast Portal [DNT]"] = {
474303,
},
["Oscurità Assoluta"] = {
474305,
},
["Globo d'Energia"] = {
474308,
474396,
1244531,
},
["Stretta Abissale"] = {
474312,
474314,
474317,
474320,
474321,
474325,
474326,
474329,
474332,
1283937,
1283940,
1283941,
1283943,
1283945,
1303400,
1303406,
1303593,
1303595,
},
["[DNT] Reset Camp Assignment Quest Spell"] = {
474323,
},
["ReverseCast: Challenge Matriarch [DNT]"] = {
474327,
474328,
},
["Doccia di Sangue"] = {
474335,
},
["Sbrindellamento"] = {
474336,
474337,
1219721,
},
["Generazione Rabbiosa"] = {
474340,
},
["Protocollo di Rifornimento"] = {
474345,
},
["Kill Credit - Amirdrassil Quests (NJS)"] = {
474348,
},
["Lama Rotante dello Sbrindellamento"] = {
474350,
474351,
},
["Collegamento Fulminante"] = {
474355,
1215128,
},
["[DNT]Void Wall"] = {
474358,
},
["Schieramento Droni"] = {
474360,
474361,
474362,
},
["[DNT]Cosmetic Void Channel"] = {
474363,
},
["Vilisteria"] = {
474365,
1229433,
},
["Avviso Seguace Mente Perduta"] = {
474368,
},
["Spintoni e Gomitate"] = {
474389,
},
["[DNT] Hold Device"] = {
474392,
},
["[DNT] Fishing Pole"] = {
474394,
},
["Ingranaggi Tritanti"] = {
474406,
},
["[DNT] Knockup Hole Cosmetics"] = {
474409,
},
["Optional Credit [DNT]"] = {
474411,
},
["Spargimento delle Ceneri"] = {
474413,
474433,
474443,
},
["Assorbitore d'Energia"] = {
474415,
},
["Camuffamento dello Scorribandiere"] = {
474420,
},
["Radiazione del Recipiente"] = {
474424,
},
["Evento Ripetibile - Compari Ignobili - Oggetto - Palma 01"] = {
474427,
},
["Force Stand [DNT]"] = {
474428,
},
["Evento Ripetibile - Compari Ignobili - Oggetto - Distrutto"] = {
474434,
},
["Conversation Start if Condition Met [DNT]"] = {
474439,
1214249,
1214266,
1224127,
},
["Piede Piumato"] = {
474441,
},
["[DNT] zzVO - Test"] = {
474445,
},
["Invasore della Nemesi Respinto"] = {
474446,
1255265,
},
["Detonazione del Recipiente"] = {
474447,
},
["Impatto Roboante"] = {
474448,
},
["[DNT] Cast Around a Player"] = {
474450,
474452,
},
["Megadetonazione"] = {
474451,
474453,
},
["Dita di Gul'dan"] = {
474457,
474462,
1218203,
},
["Che Eleganza!"] = {
474460,
474468,
},
["Scossa Rigenerativa"] = {
474463,
},
["Leggermente Irradiato"] = {
474467,
474470,
},
["Immunità a Stretta Abissale"] = {
474469,
},
["Scagnozzo del Gallagio"] = {
474471,
},
["Scrigno Ben Fatto"] = {
474472,
474474,
},
["Esca del Vuoto"] = {
474475,
474482,
1227158,
1227174,
1235967,
},
["Energia Iniziale"] = {
474477,
1253889,
1253919,
},
["Energizzazione da Rifornimento"] = {
474479,
},
["Unità Meccanica Instabile"] = {
474480,
},
["Energizzatore"] = {
474488,
},
["Asciugato di Recente"] = {
474491,
474493,
},
["Schianto Repulsivo"] = {
474496,
},
["Kill Credit - Thalyssra Quests (NJS)"] = {
474505,
},
["Veleno Fermacuore"] = {
474515,
1216589,
1216590,
1223560,
1223607,
1266545,
},
["Tuta da Immersione"] = {
474520,
474533,
},
["Mano della Presa Spettrale"] = {
474522,
474523,
474531,
474537,
},
["Ferite Atroci"] = {
474526,
1223676,
1253954,
1278133,
1303804,
},
["Kill Credit - Stellagosa (NJS)"] = {
474529,
},
["Circolo Selvaggio"] = {
474530,
},
["Supervolo"] = {
474535,
1218205,
},
["Evento Ripetibile - Compari Ignobili - Oggetto - Colpo"] = {
474538,
},
["Circolo Celeste"] = {
474541,
},
["Omicidio di Fila"] = {
474545,
474635,
474714,
474737,
474740,
474763,
734276,
1218347,
1218348,
1222598,
1227012,
1323829,
},
["[DNT] Summon Boss"] = {
474547,
474549,
1294513,
1295549,
},
["Terra Scossa"] = {
474551,
474554,
},
["Evento Ripetibile - Compari Ignobili - Oggetto - Fioriera 01"] = {
474555,
},
["[DNT] Black Blood Crates Back Attached"] = {
474556,
},
["Meccaliante Argentato"] = {
474560,
},
["Meccaliante Rubato"] = {
474566,
},
["[DNT] Noise Pollution"] = {
474569,
1213706,
},
["Implosione Superiore"] = {
474575,
474647,
474649,
},
["Evento Ripetibile - Compari Ignobili - Oggetto - Luce Palma"] = {
474597,
},
["Send Event, 1A and 1B Accepted"] = {
474598,
},
["Kill Credit - Runas Quests (NJS)"] = {
474604,
},
["Stivali Pneumatici"] = {
474630,
},
["Blood Elves Teleport: Accept [DNT]"] = {
474632,
},
["Kill Credit - Lor'themar (NJS)"] = {
474636,
},
["Vesti della Celebrazione della Luna"] = {
474638,
},
["Vesti della Celebrazione della Luna - Rosa"] = {
474639,
},
["Vesti della Celebrazione della Luna - Viola"] = {
474640,
},
["Vesti della Celebrazione della Luna - Verde Acqua"] = {
474641,
},
["[DNT] Blood of K'aresh Crust"] = {
474642,
},
["Utilità: Richiamo di Buferapiumata"] = {
474653,
},
["[DNT] Trigger Delay"] = {
474661,
474720,
},
["[DNT] Send Event + Blocker"] = {
474663,
},
["Rinnovo di Aessina"] = {
474678,
474683,
},
["Impulso Caricato Elettricamente"] = {
474687,
},
["Sblocco Brontolino"] = {
474688,
},
["Kill Credit - Dentaria (NJS)"] = {
474689,
},
["Evocazione: Brontolino"] = {
474690,
},
["Evocazione: Brontolini"] = {
474691,
},
["Kill Credit - Auspicious Gathering"] = {
474692,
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
["[DNT] Test Sound Goblin Energy Channel Omni"] = {
474697,
},
["Lumaca Velenosa"] = {
474700,
474702,
1217352,
},
["Lumaca Venefica"] = {
474709,
},
["Il Miglior Attacco"] = {
474710,
},
["[DNT] Repeatable Quest Active Aura"] = {
474718,
},
["[DNT] Talking Head: Repeatable"] = {
474719,
474732,
474733,
474734,
474735,
},
["Vuoto Purificato"] = {
474725,
},
["Influenza di Qualcuno"] = {
474726,
},
["Aura Demoniaca"] = {
474741,
},
["Scatto di Inhyldir"] = {
474745,
},
["Famiglio Solitario"] = {
474746,
474747,
474751,
},
["0.x.x - Quest - Template - Placeholder Scrolling Text RTC (Copy Me) [DNT]"] = {
474752,
},
["Scudo Caricato Elettricamente"] = {
474755,
1222948,
},
["Scena di Renzik e Sparachiodi"] = {
474761,
},
["Delve Bountiful Debug (DNT)"] = {
474764,
},
["Consegna Lampo"] = {
474765,
474766,
556607,
},
["Summon Vehicle [DNT]"] = {
474770,
},
["Focus della Succube"] = {
734275,
1213827,
},
["Frustata"] = {
789793,
},
["Rivelazione Luminosa"] = {
936051,
1049296,
},
["Merce Vilinfusa"] = {
1201553,
1217099,
1217100,
1219631,
},
["Paura del Cucciolo di Cercarupi"] = {
1213135,
},
["Aura del Cucciolo di Viverna Spaventato"] = {
1213137,
},
["Azerite Pulsante"] = {
1213142,
},
["Acido Marcescente"] = {
1213150,
1213151,
1213152,
},
["Pavimento Elettrificato"] = {
1213153,
1213154,
},
["Score [DNT]"] = {
1213158,
1213186,
},
["Lanciarpioni"] = {
1213161,
1213286,
1213287,
1213311,
1213348,
},
["Restituzione dell'Oro"] = {
1213162,
},
["Impalamento Arpione"] = {
1213168,
},
["Traveling Gold 01 (DNT)"] = {
1213173,
1213183,
1213185,
1213187,
},
["Gold Missile to Boss (DNT)"] = {
1213178,
},
["Ricarica Arpione"] = {
1213179,
1213182,
},
["Ripressurizzazione Arpione"] = {
1213181,
},
["Aura Dorata"] = {
1213193,
},
["[DNT] Unstable Prototype Countdown"] = {
1213194,
},
["Superbia Dorata"] = {
1213195,
1213197,
1213198,
1227600,
},
["Sniper Rifle Visual [DNT]"] = {
1213199,
},
["Recupero del Frammento"] = {
1213203,
1213216,
1213217,
1213219,
},
["Fallimento Sperimentale"] = {
1213205,
},
["Spinning Blade (DNT)"] = {
1213206,
},
["Lama Seghettata"] = {
1213214,
1213222,
},
["Oro Incantato"] = {
1213239,
},
["Cosmetic - Attack1H (Target Parry)"] = {
1213247,
1253041,
},
["[DNT] Ping Nearby"] = {
1213249,
1214074,
1223228,
1237126,
},
["Trivella Perforatrice"] = {
1213270,
},
["Scavo Instabile"] = {
1213285,
1213320,
},
["Serbatoio Pressurizzato"] = {
1213292,
},
["Override Test [DNT]"] = {
1213302,
},
["Dottor Curascarto"] = {
1213303,
1213423,
1213424,
1213431,
1214057,
1214140,
1214908,
},
["Frase Classica delle Avventure"] = {
1213330,
},
["Collegato"] = {
1213337,
1215597,
},
["Vetro"] = {
1213338,
1217728,
1217729,
},
["Spegnimento Manuale"] = {
1213345,
},
["Pilota del Signor SCORRIBOT"] = {
1213350,
1220967,
1220969,
},
["Sega con Urlo"] = {
1213354,
},
["Kill Credit - Void Elf Quests (NJS)"] = {
1213359,
},
["Configurazione Alfa"] = {
1213363,
},
["Faction Override - Alliance (DNT)"] = {
1213368,
1216062,
1216164,
},
["[DNT] Forge Gather"] = {
1213373,
},
["Scossa Massiccia"] = {
1213374,
},
["RP Chat Bubble on Gazlowe"] = {
1213378,
},
["[DNT] Book"] = {
1213382,
1214291,
},
["Destroyed (DNT)"] = {
1213389,
},
["Generating Electricity (DNT)"] = {
1213394,
},
["Ping Cranky Nan - Pick Up Crates [DNT]"] = {
1213399,
},
["Ping Pitz - Pick Up Crates [DNT]"] = {
1213404,
},
["Globo di Vilfuoco"] = {
1213409,
1220578,
1220580,
1263156,
},
["Segnale dell'Ostaggio"] = {
1213416,
},
["Codice dell'Archivista"] = {
1213428,
},
["Occhi Forti"] = {
1213430,
},
["Lenti a Specchio"] = {
1213432,
1213433,
1213434,
1214603,
},
["Possesso Penna e Appunti"] = {
1213435,
1217298,
1224427,
},
["Granata Viscida dei Goblin"] = {
1213436,
1213437,
1213438,
1214609,
},
["WoW Remix: Legion"] = {
1213439,
},
["[DNT] Conveyor Area Trigger Visual"] = {
1213468,
1213472,
1213475,
},
["Proiettile Oscuro"] = {
1213469,
},
["Io Diventare Pazzo"] = {
1213497,
1217971,
},
["Glifo - Colpo di Pistola del Crepuscolo"] = {
1213512,
1213567,
1213581,
},
["Glifo - Colpo di Pistola Dorato"] = {
1213514,
1213568,
1213582,
},
["Glifo - Colpo di Pistola dell'Ammiraglio"] = {
1213515,
1213569,
1213583,
},
["Glifo - Colpo di Pistola dei Bracescura"] = {
1213517,
1213556,
1213561,
},
["Canto della Fede"] = {
1213528,
},
["Teletrasporto: Cavafonda"] = {
1213535,
},
["[DNT] Can Travel Across Districts"] = {
1213542,
},
["Fenditura Energizzante"] = {
1213543,
},
["Campione di Glifo Intramontabile"] = {
1213549,
},
["Distributore Automatico di Calciobombe"] = {
1213554,
1214572,
1214573,
1214581,
1214600,
1214604,
1214624,
1214667,
1216123,
1216129,
1216130,
1216169,
1216176,
1216177,
1225790,
1225791,
1234022,
1234025,
1234026,
1234217,
1248362,
1248372,
1248374,
},
["Kit da Costruzione Rapida del Meccasauro"] = {
1213555,
1215339,
1215365,
1215366,
1215367,
1215368,
1215369,
1215370,
1215574,
1215580,
1215581,
},
["Osservazione Sacra"] = {
1213557,
},
["Glifo - Colpo di Pistola dei Velerosse"] = {
1213570,
1213584,
},
["Autorespinta 20-50"] = {
1213574,
},
["Vehicle Ride - Create Conversation [DNT]"] = {
1213590,
1217478,
},
["Istinti Perfettamente Affinati"] = {
1213597,
},
["Interpretazione Sacra"] = {
1213612,
1213974,
},
["Elettroscarica"] = {
1213614,
1213618,
},
["Scarica Furtiva"] = {
1213615,
1213703,
1284123,
},
["Gomme Lisce 22H"] = {
1213620,
},
["Pioggia di Razzi"] = {
1213621,
1213642,
1213648,
1213654,
1213667,
1213668,
},
["Kit Introduttivo dello Scorribandiere"] = {
1213630,
1246296,
1269869,
1298425,
},
["Borsa a Sorpresa di Oggetti Cosmetici dello Scorribandiere"] = {
1213632,
1246295,
1269871,
1298426,
1316982,
},
["Cacciatore di Demoni Divoratore"] = {
1213636,
1256964,
1256968,
},
["Campi Elettrici"] = {
1213652,
},
["Cliente Insoddisfatto"] = {
1213658,
},
["Fenicottero da Giardino Decorativo"] = {
1213663,
},
["Tossinpiaga"] = {
1213671,
},
["Inseguimento del Poltergeist"] = {
1213672,
1213677,
1213684,
1213849,
1213855,
1213872,
},
["[DNT] Stealth Walk Anim Replacement"] = {
1213685,
},
["[DNT] Zuldazar to Undermine"] = {
1213687,
},
["Catarro Fuso"] = {
1213688,
1213690,
1214035,
},
["[DNT] Zeppelin Targeting Trigger"] = {
1213693,
},
["Add Decor 404 To Storage"] = {
1213697,
},
["Chiamata Non Risposta"] = {
1213700,
1213838,
1289686,
1289687,
1289704,
},
["Raffica dello Zeppelin"] = {
1213704,
1213772,
1213790,
},
["[UNUSED] Jumbo Void Laser"] = {
1213750,
},
["Bussola del Sacredita"] = {
1213753,
},
["Unità di Riciclaggio dei Nuclei"] = {
1213757,
1213758,
1213760,
1214704,
1214741,
},
["Curabot d'Emergenza"] = {
1213764,
},
["AI Brains - Talk, Question, Yes, No - Pt 02  [DNT]"] = {
1213765,
1282473,
},
["AI Brains - Talk, Question, Yes, No - Pt 01 - Breakable [DNT]"] = {
1213766,
1284816,
},
["Osservazione degli Archivisti"] = {
1213767,
},
["[UNUSED] Black Blood Boo-Boo"] = {
1213768,
},
["KC: Bilgewater Boss Spawn [DNT]"] = {
1213769,
},
["KC: Steamwheedle Boss Spawn [DNT]"] = {
1213770,
},
["Maledizione Disperata"] = {
1213776,
1289690,
},
["Bark Trigger [DNT]"] = {
1213777,
},
["Presenza Spirituale"] = {
1213779,
1213780,
1250990,
1265128,
},
["Cancel Quest (DNT)"] = {
1213782,
},
["Torre"] = {
1213783,
},
["Throw Goods [DNT]"] = {
1213784,
},
["[DNT] Unstable Prototype Ground State"] = {
1213786,
},
["Conversation Post Teleport [DNT]"] = {
1213788,
1215650,
1215653,
1215656,
1215662,
1215665,
1215668,
},
["FX Testing - Player Shader [DNT]"] = {
1213793,
},
["Tinto di Verde"] = {
1213794,
1214330,
},
["Tinto di Viola"] = {
1213796,
1214333,
},
["Inchiodato"] = {
1213803,
},
["Sparachiodi"] = {
1213805,
},
["Metamorfosi Demoniaca Disponibile"] = {
1213809,
},
["AI Brains - WALean01 Breakable (DNT)"] = {
1213811,
},
["Siphon - COSMETIC [DNT]"] = {
1213812,
},
["[DNT] Broker Read Scroll"] = {
1213819,
1213979,
},
["Gracchiaringhio"] = {
1213821,
},
["Tinto Forte"] = {
1213823,
1213824,
1213825,
},
["Morsolesto"] = {
1213831,
},
["Kill Credit - Magic Message (NJS)"] = {
1213835,
},
["Evento Ripetibile - Compari Ignobili - Nemici - In Evidenza"] = {
1213836,
},
["Blocco d'Energia"] = {
1213837,
1213847,
1213856,
1252116,
1252137,
},
["Set: Panoplia di Cerastoffa Fredda"] = {
1213839,
},
["Set: Guscio Miconico"] = {
1213840,
},
["Palla d'Energia"] = {
1213841,
1270479,
1270481,
1270483,
},
["Set: Catene del Mare Stigio"] = {
1213842,
},
["Set: Egida delle Stelle Nascoste"] = {
1213843,
},
["FF - Devourer Attack - 3 - Boss Spawn - COSMETIC"] = {
1213846,
},
["Sovraccarico di Posta"] = {
1213857,
},
["Arsenale: Armamenti dei Precipizi Sacri"] = {
1213858,
},
["Oltraggio Oleoso"] = {
1213859,
1213860,
1214576,
},
["Uscita Ardente di Attrezzus"] = {
1213865,
},
["Ciao Ciao"] = {
1213867,
1213868,
},
["11.2 K'aresh - Tazavesh - Treasure - Complex 03 - Area Trigger Visual [DNT]"] = {
1213876,
},
["[DNT]Flamethower Stalker Fixate"] = {
1213877,
1213878,
},
["Treasure - Complex 03 - Mail Chute 01 - Distribute Mail 01 - Override Spells [DNT]"] = {
1213882,
},
["Distribuzione Posta"] = {
1213883,
1213911,
1213920,
1213942,
},
["Treasure - Complex 03 - Mail Chute 01 - Distribute Mail 03 - Mail Distributed Aura [DNT]"] = {
1213887,
},
["[DNT] Hold Luggage"] = {
1213899,
},
["Domatore di Pelditè"] = {
1213903,
},
["Treasure - Complex 03 - Mail Chute 02 - Distribute Mail 01 - Override Spells [DNT]"] = {
1213905,
},
["Treasure - Complex 03 - Mail Chute 02 - Distribute Mail 03 - Mail Distributed Aura [DNT]"] = {
1213913,
},
["Treasure - Complex 03 - Mail Chute 03 - Distribute Mail 01 - Override Spells [DNT]"] = {
1213919,
},
["Treasure - Complex 03 - Mail Chute 03 - Distribute Mail 03 - Mail Distributed Aura [DNT]"] = {
1213921,
},
["Sputo Miserabile"] = {
1213928,
1213932,
1213959,
1213961,
},
["Ruzzolazampa Panciapiena"] = {
1213933,
},
["Treasure - Complex 03 - Mail Chute 04 - Distribute Mail 01 - Override Spells [DNT]"] = {
1213940,
},
["Treasure - Complex 03 - Mail Chute 04 - Distribute Mail 03 - Mail Distributed Aura [DNT]"] = {
1213943,
},
["Dispersione della Folla"] = {
1213950,
},
["Guida del Tagliaonde Inaffidabile dei Goblin"] = {
1213954,
},
["Cannone Fuso"] = {
1213965,
1213969,
1214043,
1216244,
1216275,
},
["Cannone di Sangue Nero"] = {
1213966,
1214025,
},
["Protocollo dell'Archivio"] = {
1213973,
},
["Inno della Fiamma"] = {
1213975,
},
["[DNT] The Cartels of Undermine Renown Unlock"] = {
1213980,
},
["Esplosivi dei Micciascura"] = {
1213981,
1213982,
},
["[DNT] Market Inspector Cosmetic"] = {
1213983,
},
["[DNT] Inspector Read Scroll"] = {
1213984,
},
["[DNT] Gazlowe Tinkering"] = {
1213985,
},
["Detonazione dei Micciascura"] = {
1213988,
},
["[DNT] Panic Portal"] = {
1213989,
},
["Immagine Voltaica"] = {
1213990,
1213991,
1213992,
1213993,
1213994,
1214009,
1214024,
1214513,
1215965,
1218613,
1224492,
},
["[DNT] Shady Deal Interrupt"] = {
1213995,
},
["Elettroscudo"] = {
1214000,
},
["Goblin Eat Hot Dog, Sit Chair [DNT]"] = {
1214014,
},
["11.2 - FF - Devourer Attack - COSMETIC - Shadow Impact"] = {
1214018,
},
["Gancio Allentato"] = {
1214023,
},
["Trasporto Bomba Ragnatela"] = {
1214026,
},
["Distruzione Bersagli dell'Assalto"] = {
1214030,
1214031,
},
["Catene Eteree"] = {
1214032,
1214034,
1214038,
1282054,
1282055,
},
["Bottino Bruciato dalla Tempesta"] = {
1214033,
},
["Alimentazione Collegata"] = {
1214044,
},
["Generic - Despawn if Aura Expired [DNT]"] = {
1214047,
},
["Dirottamento Energia sugli Scudi"] = {
1214052,
1217667,
},
["Treasure - Complex 03 - Mail Chute 01 - Distribute Mail 02a - Activate Object [DNT]"] = {
1214054,
},
["Vice di Brewston"] = {
1214056,
},
["Goblin Hold KajaCola and Talk [DNT]"] = {
1214062,
},
["[DNT] Take Meat"] = {
1214064,
},
["[DNT] Ping Gazlowe"] = {
1214065,
},
["Credito"] = {
1214066,
},
["Urlo Territoriale"] = {
1214099,
},
["Treasure - Complex 03 - Mail Chute 02 - Distribute Mail 02a - Activate Object [DNT]"] = {
1214103,
},
["Treasure - Complex 03 - Mail Chute 03 - Distribute Mail 02a - Activate Object [DNT]"] = {
1214104,
},
["Treasure - Complex 03 - Mail Chute 04 - Distribute Mail 02a - Activate Object [DNT]"] = {
1214105,
},
["Cavafonda - Kajamite - Incantatore"] = {
1214106,
},
["Cavafonda - Kajamite - Mischia"] = {
1214107,
},
["Cavafonda - Kajamite - Distanza"] = {
1214108,
},
["Cavafonda - Cartelli - Distanza"] = {
1214109,
},
["Cavafonda - Cartelli - Incantatore"] = {
1214111,
},
["Cavafonda - Cartelli - Mischia"] = {
1214112,
},
["[DNT] Ping Nearby Cops"] = {
1214113,
},
["[DNT] Rat!"] = {
1214114,
1214121,
1218545,
1218547,
1218548,
},
["Evocazione: Cavafonda - Kajamite - Boss Personale"] = {
1214116,
},
["Evocazione: Cavafonda - Cartelli - Boss Personale"] = {
1214119,
},
["Potere Ascendente"] = {
1214123,
1220717,
},
["Bomba a Tempo Lanciabile"] = {
1214126,
},
["[DNT] Maintain Summon Rat!"] = {
1214127,
},
["Sintonie Rattastiche"] = {
1214129,
1214134,
},
["Esplosione a Tempo"] = {
1214130,
},
["Combinazione di Poteri Megameccanici"] = {
1214131,
},
["Treasure - Complex 03 - P.O.S.T. Master 2.0 Teleport Back Impact [DNT]"] = {
1214141,
},
["Sogni Festivi"] = {
1214142,
},
["Lanciatore di Bomba a Tempo"] = {
1214147,
1214148,
1214149,
1217885,
},
["Diamante di Jastor"] = {
1214161,
1214822,
},
["Weapons [DNT]"] = {
1214167,
},
["[DNT] Give Snapdragon Treat"] = {
1214175,
},
["Abandon Teleport[DNT]"] = {
1214186,
},
["OLD OLD"] = {
1214189,
},
["Urto d'Eruzione"] = {
1214190,
1221383,
},
["Test Removal (DNT)"] = {
1214191,
},
["Caricamento Ragnatela"] = {
1214192,
},
["Mailroom Flavor - Mail Chute 01 - Activate Object [DNT]"] = {
1214193,
},
["Summon Object (DNT)"] = {
1214194,
},
["Mailroom Flavor - Mail Chute 02 - Activate Object [DNT]"] = {
1214195,
},
["Mailroom Flavor - Mail Chute 03 - Activate Object [DNT]"] = {
1214196,
},
["Mailroom Flavor - Mail Chute 04 - Activate Object [DNT]"] = {
1214197,
},
["Merci Rubate"] = {
1214202,
1214231,
},
["Sigillo Reliquia"] = {
1214203,
1216190,
},
["Fumi Oscuri"] = {
1214209,
},
["11.1 Delves - Nerubians04 - V05 - Pickup Object + Load Ballista: Summon Object (Hufton)"] = {
1214211,
},
["[DNT]Bronze Dragon Sleep Aura"] = {
1214212,
},
["Attivatore Periodico Aura di Fase"] = {
1214215,
},
["Craterizzazione"] = {
1214217,
1214222,
1214226,
},
["Teletrasporto Remoto"] = {
1214227,
},
["Learn Warband Scene Test"] = {
1214228,
},
["Rivestimento di Classe Armageddon"] = {
1214229,
},
["Remote Button (DNT)"] = {
1214230,
1225846,
},
["Ping Supporter Proximity [DNT]"] = {
1214232,
},
["Root Aura Bunny Aura [DNT]"] = {
1214235,
},
["Muro di Radici"] = {
1214237,
},
["Rinforzo Guscio"] = {
1214238,
},
["[DNT] Crab Spawn"] = {
1214243,
},
["[DNT] Covered in Kaja'mite"] = {
1214247,
},
["Kaja'potenza"] = {
1214250,
1214252,
1219679,
},
["Ordinazioni"] = {
1214253,
},
["Ping Ottuk (DNT)"] = {
1214255,
},
["Raggiante!"] = {
1214260,
},
["Raggio di Detonazione Mentale"] = {
1214262,
1214344,
},
["Geyser di Poltiglia"] = {
1214264,
},
["Schizzo di Sangue Nero"] = {
1214265,
1214267,
},
["Scelta Effetto Atterraggio"] = {
1214277,
},
["Black Blood Beam Cosmetic"] = {
1214282,
},
["Libro Mastro del Sacredita"] = {
1214287,
},
["Focus del Mastro Forgiatore"] = {
1214288,
},
["Raccoglitore di Vuoto"] = {
1214311,
1214312,
},
["Raccoglitore di Spore del Vuoto"] = {
1214316,
},
["Dardo Vincolante"] = {
1214317,
1214318,
1214319,
1214320,
},
["Rimozione Dispositivo della Guardia dell'Ombra"] = {
1214321,
},
["Schegge Minuscole della Reliquia Amorfa"] = {
1214334,
},
["[DNT] Destroy Items"] = {
1214335,
1214461,
1221459,
1221460,
1224575,
1246565,
},
["Scheggia dell'Idolo di Punta di Freccia di Porcellana"] = {
1214336,
},
["Esplosione del Mucchio di Bombe"] = {
1214338,
1214341,
1214343,
},
["Schegge dell'Idolo di Ferro Non Così Indistruttibile"] = {
1214339,
},
["Schegge di Reperti"] = {
1214342,
},
["Rivoluzione!"] = {
1214346,
},
["Treasure (DNT)"] = {
1214348,
1214356,
1248331,
},
["Schegge Massicce della Reliquia Amorfa"] = {
1214350,
},
["Hobgoblin Crate Hold (Top Only) [DNT]"] = {
1214353,
},
["[DNT] Game Points"] = {
1214354,
},
["Cambiamento di Effimero"] = {
1214358,
1214367,
},
["Goblin  Chest (DNT)"] = {
1214360,
},
["Ondata di Sangue Nero"] = {
1214363,
1214412,
},
["Ping AWAY [DNT]"] = {
1214368,
},
["DISTRUZIONE TOTALE!!!"] = {
1214369,
1214448,
1214590,
1230347,
},
["[DNT] Cancel Maintain Danagh Summon"] = {
1214375,
},
["Possesso della Birra di Chon"] = {
1214396,
1214516,
1214517,
},
["Rigenerazione Insanguinata"] = {
1214404,
},
["Possesso della Birra di Chen"] = {
1214420,
1214514,
1214515,
},
["Repeatable Event - Dastardly Duos - First Run - Quest Credit"] = {
1214431,
},
["Regolatore"] = {
1214433,
1214452,
},
["Set: Vesti dello Scriba Runico"] = {
1214435,
},
["Set: Completo dell'Esploratore del Sangue"] = {
1214436,
},
["Set: Vessillo dell'Idra Scorticatrice"] = {
1214437,
},
["Set: Armatura dello Sfondamarea"] = {
1214438,
},
["Set: Vesti dei Lampionai Avventurosi"] = {
1214439,
},
["Set: Vesti Sacre del Vagabondo"] = {
1214441,
},
["Infusione di Fuoco Demoniaco"] = {
1214442,
},
["Set: Abbigliamento da Spiaggia del Paradiso"] = {
1214443,
},
["Set: Vestiti Impregnati di Sole"] = {
1214444,
},
["Set: Completo Arrugginito del Buttafuori"] = {
1214445,
},
["Set: Abbigliamento da Crociera dei Mari del Sud"] = {
1214446,
},
["Set: Indumenti dell'Impianto di Recupero"] = {
1214447,
},
["[DNT] Give Meat"] = {
1214449,
},
["Set: Uniforme dell'Ambasciatore Risvegliato"] = {
1214450,
},
["Arthas Transform [DNT]"] = {
1214456,
1216626,
1218333,
},
["Torcisangue"] = {
1214458,
1214812,
},
["Colpolesto"] = {
1214464,
1214468,
},
["Ping RETURN [DNT]"] = {
1214465,
},
["Guinzaglio del Vuoto"] = {
1214469,
1247512,
1250719,
1282779,
1282783,
},
["Preghiera Curativa"] = {
1214471,
},
["Colpo d'Addestramento"] = {
1214474,
},
["Orgoglio del Principe"] = {
1214476,
},
["Manrovescio Esperto"] = {
1214478,
},
["Rivestimenti Sinistri"] = {
1214483,
},
["Assalto Insanguinato"] = {
1214486,
},
["In Attesa del Servizio"] = {
1214487,
},
["Set: Abiti del Mozzo di Sentina"] = {
1214488,
},
["Set: Abiti Rubati del Marinaio"] = {
1214489,
},
["Set: Abiti Sporchi di Sale"] = {
1214490,
},
["Recensione Critica"] = {
1214492,
1257877,
1257981,
},
["Non In Fiamme"] = {
1214498,
},
["Goblin Sign hold and Sit [DNT]"] = {
1214499,
},
["Cannone Sanguinolento"] = {
1214503,
1214505,
},
["Ingegno Goblin"] = {
1214504,
},
["Effetto del Portale: Tempesta del Vuoto"] = {
1214506,
},
["Portale: Tempesta del Vuoto"] = {
1214507,
1225695,
},
["Incidente sul Lavoro"] = {
1214508,
1217992,
1227480,
},
["Void Portal [DNT]"] = {
1214511,
1245870,
},
["Hold Pouch [DNT]"] = {
1214518,
},
["Scrivania in Scatola"] = {
1214519,
},
["Vuoto Banchettante"] = {
1214523,
},
["[DNT] Testing Dummy Anim Kit"] = {
1214524,
1233083,
1233087,
},
["Trasformazione in Energia di Fase"] = {
1214525,
1214526,
},
["Osservatore di Fase"] = {
1214528,
},
["Indicatore Viaggi nel Tempo di Cataclysm"] = {
1214533,
},
["Act 1 - Q03 - Play Scene - RTC - \"Vereesa's Radiant Song Vision\" [DNT]"] = {
1214534,
},
["[DNT] Flight Path: Explosion"] = {
1214542,
},
["Missile: Shadow Void [DNT]"] = {
1214543,
},
["Rulli"] = {
1214544,
},
["Bomba al Mirtillo Deluxe"] = {
1214551,
1248417,
},
["Panino su un Bastone LUNGO"] = {
1214552,
},
["Rulli con Stordimento"] = {
1214553,
},
["Ostricola Omega"] = {
1214555,
1248415,
},
["O-pocalisse all'Arancia Definitiva"] = {
1214556,
1248410,
},
["Ossessione Esplosiva"] = {
1214558,
1214562,
},
["Rulli con Teschio"] = {
1214560,
},
["[DNT] Skitterling Roll"] = {
1214563,
1214569,
},
["Channel: Shadow Void Beam to Target [DNT]"] = {
1214564,
},
["Channel: Shadow Void Beam From Target [DNT]"] = {
1214565,
},
["Channel: Shadow Void Ball [DNT]"] = {
1214566,
},
["Channel: Cosmic Shadow Ball (With Pool) [DNT]"] = {
1214567,
},
["Channel: Shadow Void Hands [DNT]"] = {
1214568,
},
["[DNT] ReadyRifle anim replacement"] = {
1214571,
1215024,
},
["Mangoro Mania Suprema"] = {
1214574,
1248416,
},
["Kaja'Classic Originale"] = {
1214575,
1248409,
},
["Schianto d'Energia della Kaja'Cola"] = {
1214577,
1248411,
},
["Carica di Zucchero della Kaja'Cola"] = {
1214578,
1248412,
},
["Impeto di Sapore della Kaja'Cola"] = {
1214579,
1248413,
},
["Picco di Dolcezza della Kaja'Cola"] = {
1214580,
1248414,
},
["Granulo del Vuoto"] = {
1214582,
1214610,
1214619,
},
["Ecco a Voi la Guardia Goblin Deluxe!"] = {
1214585,
},
["Chiave Runica Turbolenta"] = {
1214587,
},
["Chiave Runica Ciclonica"] = {
1214588,
},
["Chiave Runica Torrenziale"] = {
1214589,
},
["Chiave Runica Turbinante"] = {
1214592,
},
["Chiave Runica Tonante"] = {
1214593,
},
["Distintivo da Fan della Kaja'Cola"] = {
1214596,
},
["Granulo del Vuoto A"] = {
1214597,
},
["Boccaglio dei Goblin"] = {
1214605,
},
["Evocazione: Vilverme"] = {
1214606,
1214613,
},
["Esplosione di Bombe Più Grosse e Più Cattive"] = {
1214607,
1214611,
1214616,
1214642,
1216444,
1216445,
},
["Rimozione Aura: Trasporto Goblin Svenuto"] = {
1214615,
},
["(DNT) Override - Put Down the Goblin"] = {
1214617,
},
["Raduno Gridato"] = {
1214620,
1214625,
},
["Bomba della Piscina"] = {
1214621,
},
["Appoggio"] = {
1214626,
},
["Incavo del Granulo del Vuoto"] = {
1214627,
},
["Piattaforma di Rimbalzo"] = {
1214633,
1214635,
1214639,
1214648,
},
["Scivolata d'Oro"] = {
1214643,
},
["Luce Vile"] = {
1214646,
},
["Indicatore Viaggi nel Tempo di Mists of Pandaria"] = {
1214654,
},
["Frantumazione Sanguinante"] = {
1214657,
},
["Indicatore Viaggi nel Tempo di Warlords"] = {
1214658,
},
["Oro!"] = {
1214660,
},
["Tecnologia Protettiva Premium"] = {
1214670,
1214672,
},
["Scossa d'Assestamento d'Azerite"] = {
1214673,
},
["Dardo di Kaja'mite"] = {
1214674,
},
["Scuoti e Spruzza"] = {
1214677,
},
["[DNT] Evolved Spawn Spell"] = {
1214678,
},
["Colpo di Piccone"] = {
1214679,
},
["[DNT] Snapdragon Progress Update"] = {
1214684,
},
["Spettacoli Pirotecnici"] = {
1214688,
1215776,
},
["Armi Caricate Elettricamente"] = {
1214689,
},
["[DNT] Teleporter: Set Data Element"] = {
1214709,
},
["Indicatore Viaggi nel Tempo di Legion"] = {
1214713,
},
["[DNT] Devour"] = {
1214721,
1217636,
},
["Ping Supporter Gossip [DNT]"] = {
1214723,
},
["Spruzzo Medicina"] = {
1214729,
1214732,
},
["Cosmic Empowerment"] = {
1214734,
},
["Provocazione Demoralizzante"] = {
1214738,
1214739,
},
["Razzi Sovraccarichi"] = {
1214749,
1214750,
1214755,
1214756,
1214757,
1214758,
1214759,
1214760,
1214761,
1214762,
1214763,
1214764,
1214765,
1214766,
1214767,
1226489,
},
["Globo Difettoso dell'Archivista"] = {
1214753,
},
["Work on Molten Ore (Dwarf/Earthen Male) [DNT]"] = {
1214769,
},
["[DNT] Prologue Skip Prompt"] = {
1214773,
1301622,
1301624,
1301628,
1311820,
},
["Goblin Hold Candle and Talk [DNT]"] = {
1214775,
},
["Distorsione Massima"] = {
1214780,
1214801,
},
["Goblin Hold Potion and Talk [DNT]"] = {
1214782,
},
["Trasmogrificazione"] = {
1214783,
1214790,
1214794,
},
["Goblin Hold Dynamite and Talk [DNT]"] = {
1214786,
},
["Amplificatore del Nucleo Meccanico"] = {
1214787,
1214806,
1214807,
1214808,
1214810,
1216035,
1216036,
},
["Summon Arthas Bunny [DNT]"] = {
1214791,
},
["Summon Arthas Speaker [DNT]"] = {
1214792,
},
["Evento Ripetibile - Compari Ignobili - Mostro - Tracciatore Danni"] = {
1214793,
},
["Rowdy Crowd (DNT)"] = {
1214795,
1220486,
},
["Rimozione Aura: Spruzzo Medicina"] = {
1214797,
},
["Contusione della Trivella"] = {
1214804,
},
["[DNT] Summoning Dead Meat AI Advert"] = {
1214815,
},
["Lich King Transform [DNT]"] = {
1214816,
1215338,
1218632,
1218639,
1241426,
},
["Ingresso nel Segatronchi Anti-Antigelo"] = {
1214820,
1214821,
},
["Sono Stato Io!"] = {
1214823,
},
["No, Sono Stato Io!"] = {
1214826,
},
["Annullatore di Feedback"] = {
1214829,
},
["[DNT] A Threatening Letter"] = {
1214833,
},
["Lancio Contenitore"] = {
1214834,
},
["Biostampante Tridimensionale"] = {
1214836,
1214852,
1214857,
1214864,
1214873,
1215232,
1215247,
1215248,
1215251,
1215253,
1215254,
1215255,
1215256,
1215257,
1215258,
1216399,
1216401,
},
["Bomba di Scoppiogelo"] = {
1214837,
},
["Scoppiogelo"] = {
1214838,
1214984,
},
["[DNT] Interrupt Proc Checker"] = {
1214840,
},
["[DNT] Misplaced Work Order"] = {
1214841,
},
["Pozza Lercia"] = {
1214842,
1214845,
},
["[DNT] Extractor Drill X-78 Safety Guide"] = {
1214846,
},
["Venti della Fortuna Misteriosa"] = {
1214848,
1287282,
},
["Nido Vuoto"] = {
1214849,
},
["Guida del Segatronchi"] = {
1214854,
},
["Detonazione di Scoppiogelo"] = {
1214855,
1214870,
},
["Vernice: Neutrale"] = {
1214860,
},
["Vernice: Blu Rollio"] = {
1214861,
},
["Vernice: Verde Goblin"] = {
1214862,
},
["Missile Anti-Antigelo"] = {
1214863,
1214877,
},
["Vernice: Rosso Sottolineatura"] = {
1214865,
},
["Vernice: Giallo Taxi"] = {
1214866,
},
["Piropacchetto da Festa"] = {
1214872,
1214878,
1214910,
},
["Manifestazione Violenta"] = {
1214874,
},
["Passi Congelati"] = {
1214889,
},
["Biocarburante"] = {
1214892,
1216666,
1216667,
1216668,
1248433,
},
["Bassa Gravità"] = {
1214896,
1246566,
},
["[DNT] Rocket Drill Safety Manual"] = {
1214898,
},
["[DNT] Second Half of Noggenfogger's Journal"] = {
1214899,
},
["[DNT] First Half of Noggenfogger's Journal"] = {
1214912,
},
["<DNT> Cover Spell"] = {
1214914,
},
["Evento Ripetibile - Compari Ignobili - Punteggio - Attuale (durante lo scontro)"] = {
1214915,
},
["[DNT] Gallywix's Notes"] = {
1214916,
},
["Razziacieli di Notte Fonda"] = {
1214920,
},
["Raccolta Recipiente"] = {
1214923,
},
["Soffio del Lumacone"] = {
1214926,
1216468,
1216469,
},
["[DNT] Skip: 9.0 Campaign"] = {
1214929,
},
["Esemplare Unico"] = {
1214933,
},
["Doppio Avvertimento"] = {
1214934,
},
["Tripla Minaccia"] = {
1214935,
},
["Jackpot"] = {
1214937,
},
["Scoppiomastro 3000"] = {
1214939,
1214941,
1214945,
1215195,
},
["Squartacarne Ur'zul"] = {
1214940,
},
["Dragamoto"] = {
1214943,
1214952,
},
["Progenie di Sinestra"] = {
1214946,
},
["Pugno Decisivo"] = {
1214953,
},
["Spazzata Decisiva"] = {
1214954,
},
["Pioggia Illecita"] = {
1214961,
1214962,
1214968,
1216938,
},
["[DNT] Boss Check"] = {
1214973,
},
["Quilen dal Manto Ramato"] = {
1214974,
},
["[DNT] Engulfing Flames"] = {
1214976,
1214983,
1214999,
},
["Arco Crescente"] = {
1214991,
},
["Vermicidio"] = {
1214992,
1214995,
1214997,
1214998,
1215000,
},
["Strumento"] = {
1215001,
},
["Mappa"] = {
1215003,
1224752,
},
["Corno del Mare Aperto"] = {
1215004,
1215008,
},
["Forma d'Energia Distrutta"] = {
1215005,
},
["Torretta Fulminante"] = {
1215006,
1218299,
},
["Forma d'Energia Distrutta - Teletrasporto"] = {
1215007,
},
["Attivazione Melmatronchi"] = {
1215009,
},
["Pozione Bomba"] = {
1215011,
},
["Guida del Melmatronchi"] = {
1215012,
},
["Cosmetic - Hold Book"] = {
1215013,
},
["Abandon Cleanup [DNT]"] = {
1215014,
1226989,
1229297,
},
["Questo, Capo?"] = {
1215015,
},
["Aspirazione Melma"] = {
1215018,
1215019,
1215020,
1223213,
},
["Creazione Granulo"] = {
1215027,
1243126,
},
["Creazione Granulo A"] = {
1215028,
},
["Creazione Granulo B"] = {
1215029,
},
["Creazione Granulo C"] = {
1215030,
},
["Creazione Granulo D"] = {
1215031,
},
["Marchio Assassino"] = {
1215032,
},
["Missili a Miccia Lunga"] = {
1215033,
1215036,
1215037,
1215056,
1215058,
1215060,
1215062,
},
["Recently Stole Credit"] = {
1215043,
},
["Dead Slime [DNT]"] = {
1215046,
},
["Summon Puddle [DNT]"] = {
1215047,
},
["11.1 Delves - Nerubians01 - V05: TNT Barrel - Bot Ignore + Barrel Health (Hufton)"] = {
1215049,
},
["Attivatore d'Emergenza Vitale"] = {
1215051,
1215066,
},
["Flagello di Platino"] = {
1215065,
},
["Push Test (DNT)"] = {
1215069,
},
["RTC - Cancel All Player Actions (DNT)"] = {
1215070,
},
["Potenziamento Sbloccato"] = {
1215077,
},
["<DNT> Small Selected"] = {
1215079,
},
["Razzo da Pacifista"] = {
1215080,
1226609,
1226611,
1226612,
1226613,
1226614,
1226616,
1226617,
1226645,
},
["<DNT> Medium Selected"] = {
1215081,
},
["<DNT> Large Selected"] = {
1215083,
},
["Cocktail dei Micciascura"] = {
1215084,
},
["Sparafuoco Pacifico"] = {
1215086,
1215139,
1215982,
},
["[DNT] Electrified Water"] = {
1215088,
},
["Tattiche Evasive"] = {
1215090,
},
["11.1 Set di Classe - Assaltatore a Distanza - 2PZ"] = {
1215097,
},
["[DNT] In Rift Event"] = {
1215098,
},
["Mente d'Acciaio - Roccavento"] = {
1215113,
},
["[DNT] Rat Knife"] = {
1215123,
},
["Completion Cleanup [DNT]"] = {
1215126,
1215131,
},
["Pozione Silenziante"] = {
1215127,
1215134,
1215135,
1215272,
1215276,
1215287,
},
["Atterraggio da Pacifista"] = {
1215129,
},
["Mago Fuoco, Set di Classe 11.1, 2 Pezzi"] = {
1215132,
},
["Mago Gelo, Set di Classe 11.1, 2 Pezzi"] = {
1215133,
},
["Mago Arcano, Set di Classe 11.1, 2 Pezzi"] = {
1215136,
},
["Mente d'Acciaio - Orgrimmar"] = {
1215138,
},
["Paracadute Dorato"] = {
1215140,
1215144,
1215149,
},
["Bevanda Rovesciata"] = {
1215153,
1215154,
1215158,
1215833,
},
["Invisibility [DNT]"] = {
1215162,
},
["Parassita del Sangue Nero"] = {
1215165,
},
["[DNT] Void Zone - Player Drop - Spawn Initial Spell"] = {
1215169,
},
["Dugg Guardian [DNT]"] = {
1215170,
1215171,
},
["[DNT]Energy Gain"] = {
1215172,
1229345,
},
["Equipment Spot [DNT]"] = {
1215173,
},
["KCtP: Request Delivered [DNT]"] = {
1215175,
},
["Localizzatore di Equipaggiamento Troppo Sicuro"] = {
1215178,
},
["Equipment Ping [DNT]"] = {
1215181,
1215182,
1215183,
1215184,
1215185,
1215186,
},
["Stelle di Pioggia Illecita"] = {
1215203,
},
["RP Scene 0013 War Tank Crash"] = {
1215207,
},
["Zona di Sabotaggio"] = {
1215208,
1215209,
},
["Bussola della Spedizione"] = {
1215211,
},
["Incensiere della Prioria"] = {
1215214,
},
["Accendifiamma degli Arathi"] = {
1215215,
},
["Progetti dell'Aeronave"] = {
1215216,
},
["Torcia del Lampionaio"] = {
1215217,
},
["Globo del Fiume dei Giurafrey"] = {
1215219,
},
["Astroglobo Portatile"] = {
1215220,
},
["[DNT] Cancel Cosmetic Beams"] = {
1215221,
},
["[DNT] Om'nil Aura"] = {
1215223,
},
["Hover Cosmetic"] = {
1215224,
},
["[DNT] Whirlwind Knockback Fall Damage"] = {
1215225,
},
["Repeatable Event - Dastardly Duos - Player - Triggers and No Dur Loss"] = {
1215233,
},
["Quest Push: O'Thanagor [DNT]"] = {
1215234,
},
["Morte Apparente Permanente (Stordimento, No Anim, Non Tracciabile)"] = {
1215236,
1217923,
},
["Nova Blu - Trasmissione"] = {
1215237,
},
["Putter Preferito di Papà"] = {
1215238,
1215321,
},
["Divinità"] = {
1215241,
1216314,
},
["WQ - Complex 03 - Throw Mail at Mailbox [DNT]"] = {
1215243,
},
["Santità Eterna"] = {
1215245,
},
["[DNT] Oculeth Hungers"] = {
1215246,
},
["Set: Vesti del Boschetto Corrotto"] = {
1215252,
},
["Set: Corazza Feroce dello Zelota del Crepuscolo"] = {
1215261,
},
["Set: Completo del Cacciatore del Crepuscolo"] = {
1215262,
},
["Set: Vessillo dell'Accolito del Crepuscolo"] = {
1215263,
},
["Luce della Dispersione"] = {
1215265,
1215266,
},
["Energia dall'Apparizione - Teletrasporto"] = {
1215269,
},
["Rivestimento Scartato"] = {
1215274,
},
["Rapidità Sacra"] = {
1215275,
},
["Scudo Comicamente Grande"] = {
1215277,
1215331,
},
["Evento Ripetibile - Compari Ignobili - Apertura Cancello"] = {
1215280,
},
["Evento Ripetibile - Compari Ignobili - Chiusura Cancello"] = {
1215282,
},
["Interrupting Potion Visual (DNT)"] = {
1215283,
},
["Localizzazione Equipaggiamento Troppo Sicuro"] = {
1215286,
},
["[DNT] Event Kill Count Increaser"] = {
1215290,
},
["[DNT] Event Kill Count Tracker Aura"] = {
1215291,
},
["Recipiente dell'Eroismo Prototipo"] = {
1215305,
1215320,
},
["Set: Vesti del Sacerdote di Karabor"] = {
1215307,
},
["Set: Vessillo dell'Ingegnere di Shattrath"] = {
1215310,
},
["Set: Tenuta da Caccia del Calcarupi di Gorgrond"] = {
1215311,
},
["Location Credit [DNT]"] = {
1215312,
},
["Set: Guardapiastre dell'Anacoreta di Torvaluna"] = {
1215314,
},
["Maya Meccamica"] = {
1215317,
},
["Evento Ripetibile - Compari Ignobili - Meccanismo Tempo Restante"] = {
1215318,
},
["Sacerdote Sacro, Set di Classe 11.1, 2 Pezzi"] = {
1215319,
},
["[DNT] Summon Lieutenant"] = {
1215322,
},
["TEST invisible (Hufton)"] = {
1215323,
},
["[DNT] Summon Local Boss"] = {
1215324,
},
["Energia Torbida"] = {
1215325,
},
["Allerta Scudo Versione 0.76"] = {
1215327,
1215328,
1215332,
1215334,
},
["[DNT] Stabilizing Beam"] = {
1215330,
},
["<DNT> Unlock Hotrod"] = {
1215333,
},
["Papà Sarebbe Orgoglioso"] = {
1215336,
},
["Bomba dello Sferragliatore"] = {
1215337,
},
["Set: Completo degli Inseguitori dell'Invasione"] = {
1215340,
},
["Set: Tenuta del Guaritore da Battaglia della Riva Dispersa"] = {
1215342,
},
["Set: Kit del Cacciatore di Drachi"] = {
1215343,
},
["Set: Tenuta Feroce del Guerriero Drekirjar"] = {
1215344,
},
["Assicurazione!"] = {
1215349,
1215354,
1215503,
1215515,
1215518,
1215534,
1215535,
1215539,
1215540,
1215544,
1215545,
1215550,
1215553,
1217013,
},
["Inondazione Caotica"] = {
1215350,
},
["Rigoblinatore Atomico"] = {
1215362,
},
["Rigoblinato Atomicamente"] = {
1215363,
},
["Regali da Frigo"] = {
1215364,
},
["Entusiasta della Kaja'Cola"] = {
1215373,
},
["Cardo Torto"] = {
1215381,
},
["Riserva Speciale di Toccasole"] = {
1215386,
1219516,
1219517,
1219518,
1223585,
},
["Cliente Impaziente"] = {
1215398,
},
["Missile di Bevanda"] = {
1215399,
},
["Urto Meccanico"] = {
1215401,
1215403,
},
["Set: Vessillo dei Terrigeni Risvegliati"] = {
1215407,
},
["Set: Vessillo dei Terrigeni Legapietra"] = {
1215408,
},
["Dardo di Porcheria"] = {
1215414,
},
["Poltiglia Appiccicosa"] = {
1215415,
1216729,
},
["[DNT]Sleep Aura"] = {
1215416,
},
["Corda dello Zeppelin"] = {
1215419,
},
["Telaio dell'Archivista"] = {
1215422,
},
["Lanterna del Macchinista"] = {
1215458,
},
["Gemma Risplendente"] = {
1215459,
},
["Cassa di Rifornimenti Risvegliati"] = {
1215461,
},
["Banca Dati dell'Archivista"] = {
1215462,
},
["[DNT] Phase Crystal"] = {
1215466,
},
["[DNT] Phase Diving Summon"] = {
1215469,
1217497,
},
["Scheggia della Cripta Splendente"] = {
1215470,
1216785,
},
["[DNT] Summon Missile"] = {
1215471,
1254549,
},
["Venti Lesti"] = {
1215478,
},
["[DNT] Summon Reinforcements"] = {
1215479,
},
["<DNT> Highlight Mount Aura"] = {
1215480,
},
["<DNT> Driving"] = {
1215483,
},
["Assalto Vorpal"] = {
1215487,
},
["<DNT> Point to DRIVE"] = {
1215489,
},
["<DNT> Area Trigger Indicator"] = {
1215493,
1219618,
1219632,
1219652,
},
["Sacerdote Disciplina, Set di Classe 11.1, 2 Pezzi"] = {
1215500,
},
["Druido Rigenerazione, Set di Classe 11.1, 2 Pezzi"] = {
1215502,
},
["Segnale per i Soci"] = {
1215521,
1215522,
1215523,
1216434,
1216437,
1216438,
1217661,
1230645,
1230651,
},
["<DNT> Cancel Aura"] = {
1215525,
},
["[DNT]Croney Leap"] = {
1215526,
1215528,
1215570,
},
["<DNT> Drifting"] = {
1215527,
},
["Paladino Sacro, Set di Classe 11.1, 2 Pezzi"] = {
1215533,
},
["Sciamano Rigenerazione, Set di Classe 11.1, 2 Pezzi"] = {
1215538,
},
["Monaco Misticismo, Set di Classe 11.1, 2 Pezzi"] = {
1215543,
},
["Problema"] = {
1215547,
1216508,
1216509,
1216511,
1216513,
},
["Evocatore Conservazione, Set di Classe 11.1, 2 Pezzi"] = {
1215549,
},
["<DNT> Disable Jobs"] = {
1215552,
},
["Furia Disarmata"] = {
1215560,
},
["Fuochi d'Artificio sul Punto di Esplodere"] = {
1215564,
},
["<DNT> Detect Turbo"] = {
1215565,
},
["Taglia il Filo!"] = {
1215566,
},
["<DNT> Not On Job"] = {
1215571,
},
["Sfiati di Mana"] = {
1215572,
1215573,
},
["<DNT> Highlight Boost Small"] = {
1215575,
},
["Regalo Esplosivo"] = {
1215577,
1215584,
1215618,
},
["<DNT> Highlight Boost"] = {
1215579,
},
["<DNT> Highlight Boost Medium"] = {
1215582,
},
["<DNT> Highlight Boost Large"] = {
1215583,
},
["Cablaggio Difettoso"] = {
1215591,
1215595,
},
["[DNT]Arena Boss Energy"] = {
1215593,
},
["[DNT]Arena Boss Energy (Rage)"] = {
1215596,
},
["Ciclo della Predazione"] = {
1215601,
},
["Fuochi d'Artificio Esplosivi"] = {
1215603,
1215604,
},
["<DNT> Lock Mount"] = {
1215606,
},
["Monaco Misticismo, Set di Classe 11.1, 4 Pezzi"] = {
1215609,
},
["Evocatore Conservazione, Set di Classe 11.1, 4 Pezzi"] = {
1215610,
},
["Sciamano Rigenerazione, Set di Classe 11.1, 4 Pezzi"] = {
1215611,
},
["Pensieroso"] = {
1215612,
},
["Paladino Sacro, Set di Classe 11.1, 4 Pezzi"] = {
1215613,
},
["Pronto a Ordinare"] = {
1215614,
},
["Druido Rigenerazione, Set di Classe 11.1, 4 Pezzi"] = {
1215619,
},
["Sacerdote Disciplina, Set di Classe 11.1, 4 Pezzi"] = {
1215621,
1217031,
},
["Sacerdote Sacro, Set di Classe 11.1, 4 Pezzi"] = {
1215623,
},
["Mago Arcano, Set di Classe 11.1, 4 Pezzi"] = {
1215624,
},
["Mago Gelo, Set di Classe 11.1, 4 Pezzi"] = {
1215629,
},
["Mago Fuoco, Set di Classe 11.1, 4 Pezzi"] = {
1215632,
},
["Cacciatore Precisione di Tiro, Set di Classe 11.1, 2 Pezzi"] = {
1215633,
},
["Cacciatore Affinità Animale, Set di Classe 11.1, 2 Pezzi"] = {
1215634,
},
["Hobgoblin Paint Bucket Hold [DNT]"] = {
1215640,
1215648,
},
["Porta!"] = {
1215641,
1215642,
1215643,
1216670,
1216672,
1216673,
1221367,
1221368,
1221369,
},
["Cacciatore Affinità Animale, Set di Classe 11.1, 4 Pezzi"] = {
1215644,
},
["Cacciatore Precisione di Tiro, Set di Classe 11.1, 4 Pezzi"] = {
1215645,
},
["Ordinazione"] = {
1215646,
},
["Repeatable Event - Dastardly Duos - Powerup - Time Bomb (UNUSED)"] = {
1215649,
},
["Individuatore Bersaglio"] = {
1215672,
},
["Sciamano Elementale, Set di Classe 11.1, 2 Pezzi"] = {
1215675,
},
["Sciamano Elementale, Set di Classe 11.1, 4 Pezzi"] = {
1215676,
},
["Bomba di Poltiglia"] = {
1215677,
1215684,
1215686,
},
["Stregone Afflizione, Set di Classe 11.1, 2 Pezzi"] = {
1215678,
},
["Stregone Demonologia, Set di Classe 11.1, 2 Pezzi"] = {
1215679,
},
["Stregone Distruzione, Set di Classe 11.1, 2 Pezzi"] = {
1215680,
},
["Stregone Distruzione, Set di Classe 11.1, 4 Pezzi"] = {
1215681,
},
["Stregone Demonologia, Set di Classe 11.1, 4 Pezzi"] = {
1215682,
},
["Stregone Afflizione, Set di Classe 11.1, 4 Pezzi"] = {
1215683,
},
["Evocatore Devastazione, Set di Classe 11.1, 2 Pezzi"] = {
1215687,
},
["Evocatore Fortificazione, Set di Classe 11.1, 2 Pezzi"] = {
1215689,
},
["Puntamento di Precisione"] = {
1215690,
},
["Evocatore Fortificazione, Set di Classe 11.1, 4 Pezzi"] = {
1215691,
},
["Evocatore Devastazione, Set di Classe 11.1, 4 Pezzi"] = {
1215692,
},
["Detonazione di Porcheria"] = {
1215693,
},
["Druido Equilibrio, Set di Classe 11.1, 2 Pezzi"] = {
1215695,
},
["Druido Equilibrio, Set di Classe 11.1, 4 Pezzi"] = {
1215698,
},
["Sacerdote Ombra, Set di Classe 11.1, 2 Pezzi"] = {
1215702,
},
["Sacerdote Ombra, Set di Classe 11.1, 4 Pezzi"] = {
1215703,
},
["Oscurità Pulsante"] = {
1215705,
1215706,
1223211,
1223212,
},
["Paladino Castigo, Set di Classe 11.1, 2 Pezzi"] = {
1215707,
},
["Paladino Castigo, Set di Classe 11.1, 4 Pezzi"] = {
1215709,
},
["Sciamano del Potenziamento, Set di Classe 11.1, 2 Pezzi"] = {
1215710,
},
["Sciamano Potenziamento, Set di Classe 11.1, 4 Pezzi"] = {
1215712,
},
["Guerriero Armi, Set di Classe 11.1, 2 Pezzi"] = {
1215713,
},
["Guerriero Furia, Set di Classe 11.1, 2 Pezzi"] = {
1215714,
},
["Guerriero Furia, Set di Classe 11.1, 4 Pezzi"] = {
1215715,
},
["Guerriero Armi, Set di Classe 11.1, 4 Pezzi"] = {
1215716,
},
["Monaco Impeto, Set di Classe 11.1, 2 Pezzi"] = {
1215717,
},
["Monaco Impeto, Set di Classe 11.1, 4 Pezzi"] = {
1215718,
},
["Ladro Assassinio, Set di Classe 11.1, 2 Pezzi"] = {
1215719,
},
["Ladro Fuorilegge, Set di Classe 11.1, 2 Pezzi"] = {
1215720,
},
["Ladro Scaltrezza, Set di Classe 11.1, 2 Pezzi"] = {
1215721,
},
["Ladro Scaltrezza, Set di Classe 11.1, 4 Pezzi"] = {
1215722,
},
["Ladro Assassinio, Set di Classe 11.1, 4 Pezzi"] = {
1215724,
},
["Ladro Fuorilegge, Set di Classe 11.1, 4 Pezzi"] = {
1215725,
},
["Cavaliere della Morte Empietà, Set di Classe 11.1, 2 Pezzi"] = {
1215726,
},
["Cavaliere della Morte Gelo, Set di Classe 11.1, 2 Pezzi"] = {
1215727,
},
["Cavaliere della Morte Empietà, Set di Classe 11.1, 4 Pezzi"] = {
1215728,
},
["Cavaliere della Morte Gelo, Set di Classe 11.1, 4 Pezzi"] = {
1215729,
1222722,
},
["Cacciatore Sopravvivenza, Set di Classe 11.1, 2 Pezzi"] = {
1215730,
},
["Cacciatore di Demoni Rovina, Set di Classe 11.1, 2 Pezzi"] = {
1215731,
},
["Sacrificio Necessario"] = {
1215732,
1217055,
},
["Druido Aggressore Ferino, Set di Classe 11.1, 2 Pezzi"] = {
1215734,
},
["Druido Aggressore Ferino, Set di Classe 11.1, 4 Pezzi"] = {
1215735,
},
["[DNT]Arena Boss Tracking Aura"] = {
1215746,
},
["Ultime Volontà"] = {
1215747,
1215748,
},
["[DNT]Generic Power Override Energy -> Mana"] = {
1215749,
},
["[DNT]Generic Power Override Energy -> Rage"] = {
1215750,
},
["[DNT] Curious Cloud - Area Trigger Impact"] = {
1215751,
},
["[DNT] Cosmetic Arcane Beam"] = {
1215754,
1247278,
},
["AOE Kill Credit"] = {
1215758,
},
["Lanamuschio Spento"] = {
1215759,
},
["[DNT] grant item: Harvested Energy"] = {
1215767,
},
["Impatto Globomagnetico"] = {
1215768,
},
["[DNT] Run Away"] = {
1215769,
1215771,
1215802,
1215876,
1253876,
1257660,
},
["Trasporto Batterie"] = {
1215775,
},
["Crepitii Arcani"] = {
1215784,
},
["Riqualificazione Goblin"] = {
1215789,
},
["Evento Ripetibile - Compari Ignobili - Aura Spettacoli Pirotecnici"] = {
1215794,
},
["Razzo Davvero Turbolento"] = {
1215806,
1215809,
},
["Eroe della Gente"] = {
1215815,
1215821,
},
["Evento Ripetibile - Compari Ignobili - Videocamera"] = {
1215827,
},
["Entità Oscura"] = {
1215831,
1219590,
},
["Holding Plate [DNT]"] = {
1215832,
},
["[NOT USED] Push Loot: Welcome Bundle Drop"] = {
1215843,
},
["Convogliamento Energia Raccolta"] = {
1215854,
},
["Impeto Erratico"] = {
1215855,
1237099,
1257103,
},
["Turn Guardian into NPC [DNT]"] = {
1215856,
1269447,
},
["Megamagnetizzazione"] = {
1215858,
1216503,
1216504,
},
["Schianto Dentato"] = {
1215870,
},
["Repeatable Event - Dastardly Duos - Camera Bunny - Approach Me"] = {
1215873,
},
["Grido a Terra"] = {
1215875,
},
["Taglio Cristallino"] = {
1215877,
},
["Evento Ripetibile - Compari Ignobili - Animatronico"] = {
1215882,
},
["Gonfiabile"] = {
1215883,
1222909,
1298521,
},
["Evento Ripetibile - Compari Ignobili - Animatronico - soffio di vapore"] = {
1215886,
},
["Laser Letale Tascabile"] = {
1215887,
1215917,
1216251,
},
["Random Arcane Beam Visual"] = {
1215891,
},
["<DNT> Unlock Car Parts"] = {
1215892,
},
["Entropia Divorante"] = {
1215893,
1215896,
1215897,
1269629,
1269642,
1269647,
1284558,
},
["<DNT> Unlock Parts"] = {
1215894,
},
["Infusione Energia Raccolta"] = {
1215900,
},
["Impatto Tempestoso"] = {
1215903,
},
["Cannone del Massacro"] = {
1215905,
1215907,
1215909,
},
["Vulnerabilità all'Entropia Divorante"] = {
1215911,
},
["Evento Ripetibile - Compari Ignobili - Animatronico - creazione equipaggiamento"] = {
1215913,
},
["Evento Ripetibile - Compari Ignobili - Animatronico - perdita equipaggiamento"] = {
1215914,
},
["Bomba del Nulla"] = {
1215922,
1215929,
1215932,
1215937,
1215941,
1215949,
1243600,
1243619,
1244594,
},
["<DNT> Create Trait Config"] = {
1215936,
},
["Taglio Bistecca"] = {
1215955,
},
["Artiglio del Tremore"] = {
1215957,
},
["Taglio Formaggio"] = {
1215968,
},
["Bistecca"] = {
1215972,
},
["Formaggio"] = {
1215974,
},
["Succo!"] = {
1215975,
1215979,
},
["Druido Guardiano Ferino, Set di Classe 11.1, 2 Pezzi"] = {
1215986,
},
["Paladino Protezione, Set di Classe 11.1, 2 Pezzi"] = {
1215987,
},
["Druido Guardiano Ferino, Set di Classe 11.1, 4 Pezzi"] = {
1215988,
},
["Paladino Protezione, Set di Classe 11.1, 4 Pezzi"] = {
1215989,
},
["Cacciatore di Demoni Vendetta, Set di Classe 11.1, 2 Pezzi"] = {
1215990,
},
["Cacciatore di Demoni Vendetta, Set di Classe 11.1, 4 Pezzi"] = {
1215991,
},
["Cavaliere della Morte Sangue, Set di Classe 11.1, 2 Pezzi"] = {
1215992,
},
["Cavaliere della Morte Sangue, Set di Classe 11.1, 4 Pezzi"] = {
1215993,
},
["Guerriero Protezione, Set di Classe 11.1, 2 Pezzi"] = {
1215994,
},
["Guerriero Protezione, Set di Classe 11.1, 4 Pezzi"] = {
1215995,
},
["Monaco Mastro Birraio, Set di Classe 11.1, 2 Pezzi"] = {
1215996,
},
["Monaco Mastro Birraio, Set di Classe 11.1, 4 Pezzi"] = {
1215997,
},
["Missile di Prestazioni"] = {
1215998,
1224307,
},
["Prestazioni!"] = {
1216001,
},
["[DNT] Summon Warp Stalker"] = {
1216037,
},
["[DNT]Arcane Beam to Broom"] = {
1216041,
},
["Balzo della Burrasca"] = {
1216042,
1283371,
},
["[DNT] Soup Spoon Dummy Bunny"] = {
1216045,
},
["[DNT]Arcane Beam to Spoon"] = {
1216046,
},
["Esplosione Nulla"] = {
1216048,
1247419,
1247495,
},
["Goblin Hold Robot Toy and Talk [DNT]"] = {
1216052,
},
["Detonazione d'Entropia"] = {
1216055,
1271065,
1271066,
},
["Scheggia dell'Anima di Ve'nari"] = {
1216057,
},
["(DNT) General Credit"] = {
1216058,
},
["Piumafuria"] = {
1216059,
1216063,
1216087,
},
["Evento Ripetibile - Compari Ignobili - Punteggio - Dopo lo Scontro"] = {
1216060,
},
["{DNT] Void Decal 01"] = {
1216061,
},
["Cacciatore Sopravvivenza, Set di Classe 11.1, 4 Pezzi"] = {
1216064,
},
["(DNT) Override - Deploy Bot 01"] = {
1216072,
},
["Zona con Rovesciamento"] = {
1216073,
1216074,
1216077,
},
["Missile di Cibo"] = {
1216078,
1219115,
},
["(DNT) Override - Deploy Bot 02"] = {
1216079,
},
["(DNT) Override - Deploy Bot 03"] = {
1216081,
},
["(DNT) Override - Deploy Bot 04"] = {
1216082,
},
["(DNT) Override - Deploy Bot 05"] = {
1216084,
},
["(DNT) Override - Deploy Bot 06"] = {
1216085,
},
["[DNT] Light Beam"] = {
1216086,
},
["Seahorn Knockback Area [DNT]"] = {
1216090,
},
["Coda per il Re Cromato"] = {
1216094,
},
["Ritorno dal Re Cromato"] = {
1216095,
},
["Ornamenti della Farfalla Perlescente"] = {
1216097,
},
["Cappello d'Artificio"] = {
1216099,
1216102,
},
["Hobgoblin Incense hold [DNT]"] = {
1216100,
},
["Evento Ripetibile - Compari Ignobili - Riflettore"] = {
1216101,
},
["WQ - Complex 04 - Uncollected Mana - Kill Credit to Player Only [DNT]"] = {
1216107,
},
["[DNT] Researcher Working"] = {
1216109,
},
["Lampadina Particolarmente Luminosa"] = {
1216112,
},
["Spruzzo della Fontana"] = {
1216116,
},
["Skiffrider Missile Aura [DNT]"] = {
1216120,
},
["Urlo Disincarnato"] = {
1216124,
1216126,
1226783,
},
["Squarciatore d'Armature"] = {
1216132,
},
["Armatura Recisa"] = {
1216133,
},
["[UNUSED]Mana Collection"] = {
1216134,
},
["Rilascio Bomba Puzzolente"] = {
1216136,
},
["Furia Ambivalente"] = {
1216142,
1216143,
},
["Raffica del Presidio Ombrale"] = {
1216145,
1216146,
},
["Idea Particolarmente Brillante"] = {
1216147,
},
["Ornamenti della Farfalla Primaverile"] = {
1216148,
},
["WQ - Complex 04 - Barrage Mana Forge 02a - Required Aura from Area Trigger [DNT]"] = {
1216149,
},
["Ornamenti della Monarca di Sangue"] = {
1216150,
},
["Ornamenti della Farfalla di Mezzanotte"] = {
1216152,
},
["Mente d'Acciaio"] = {
1216153,
},
["Bevanda Impotente"] = {
1216158,
},
["Ben Idratato"] = {
1216159,
},
["Goblin hold Scroll [DNT]"] = {
1216160,
},
["Piazzamento Detonatore Esploso"] = {
1216162,
},
["[DNT] Void Lightning Pool"] = {
1216163,
},
["Detonatore Esploso"] = {
1216166,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny A [DNT]"] = {
1216168,
},
["Fauci Avvelenate"] = {
1216170,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny B [DNT]"] = {
1216171,
},
["Sangue Avvelenato"] = {
1216172,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny C [DNT]"] = {
1216173,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny D [DNT]"] = {
1216174,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny E [DNT]"] = {
1216175,
},
["[DNT]Brann Hat"] = {
1216181,
},
["Serie Vincente!"] = {
1216182,
1216552,
1216561,
1216813,
1216828,
1216859,
1216874,
1217003,
1217011,
1217078,
1217236,
1217897,
1218143,
1218439,
1218616,
1220706,
1224560,
},
["Dadi Durevoli"] = {
1216185,
},
["Vuoto Melmoso"] = {
1216203,
1219494,
1219567,
1225550,
1225551,
1225562,
1231754,
1231755,
},
["WQ - Complex 04 - Barrage Mana Forge 03  - Dummy to Mana Forge Bunny [DNT]"] = {
1216205,
},
["Hobgoblin Crystal Bucket Hold (Top Only) [DNT]"] = {
1216206,
},
["Eco di N'zoth"] = {
1216207,
1216213,
1216214,
1216215,
1216217,
1216218,
1216219,
1216221,
1216222,
1216223,
1216224,
1216225,
1216226,
},
["Scorta Dorata"] = {
1216211,
1221100,
},
["Entusiasta"] = {
1216212,
1234618,
},
["Sfortunato"] = {
1216216,
},
["[DNT]Generic Power Bar Color - Light Blue/Storm"] = {
1216220,
},
["[DNT]Generic Full Energy (45 sec)"] = {
1216227,
},
["Hobgoblin Crate02 Hold (Top Only) [DNT]"] = {
1216228,
},
["WQ - Complex 04 - Northeast Mana Forge - Explosion Bunny A [DNT]"] = {
1216232,
},
["Scudo Frantumante"] = {
1216233,
},
["Manufatti Saccheggiati"] = {
1216235,
},
["WQ - Complex 04 - Northeast Mana Forge - Explosion Bunny B [DNT]"] = {
1216237,
},
["WQ - Complex 04 - Northeast Mana Forge - Explosion Bunny C [DNT]"] = {
1216238,
},
["Schegge Spezzate"] = {
1216239,
1224342,
1224343,
1224375,
},
["WQ - Complex 04 - Northeast Mana Forge - Explosion Bunny D [DNT]"] = {
1216240,
},
["WQ - Complex 04 - Northeast Mana Forge - Explosion Bunny E [DNT]"] = {
1216241,
},
["WQ - Complex 04 - Northwest Mana Forge - Explosion Bunny A [DNT]"] = {
1216243,
},
["WQ - Complex 04 - Northwest Mana Forge - Explosion Bunny B [DNT]"] = {
1216245,
},
["WQ - Complex 04 - Northwest Mana Forge - Explosion Bunny C [DNT]"] = {
1216246,
},
["WQ - Complex 04 - Northwest Mana Forge - Explosion Bunny D [DNT]"] = {
1216247,
},
["WQ - Complex 04 - Northwest Mana Forge - Explosion Bunny E [DNT]"] = {
1216248,
},
["[DNT] Wastelander Smoke"] = {
1216249,
},
["[DNT] Nikki Despawn Timer"] = {
1216255,
},
["Rat Vial in Mouth [DNT]"] = {
1216257,
},
["Debug - Trait Test 1"] = {
1216268,
},
["Debug - Trait Test 2"] = {
1216270,
},
["Debug - Trait Test 3"] = {
1216271,
},
["Goblin KajaCola Hold, Sit medium [DNT]"] = {
1216281,
},
["Fenicottero Galleggiante Distraente"] = {
1216285,
},
["Fortuna del Borseggiatore"] = {
1216289,
},
["[DNT] Leave Area"] = {
1216295,
},
["Tagliaborse"] = {
1216300,
},
["Munizioni a Megagrappolo"] = {
1216302,
1216306,
1216307,
1216310,
1216312,
1216313,
1216315,
},
["[DNT] Ping Goblin"] = {
1216304,
},
["Prova negli Acquanera"] = {
1216305,
},
["Lama Cremisi"] = {
1216318,
1216502,
1216558,
1216918,
1229472,
1287453,
},
["Merenda di Scarti"] = {
1216334,
},
["Torretta del Catrame"] = {
1216339,
1216344,
1216562,
},
["[DNT] Broker Hold Drink"] = {
1216392,
},
["Tocco di Luce"] = {
1216393,
1216394,
},
["Libro Timido"] = {
1216398,
},
["Detenuto"] = {
1216400,
},
["Score Bonus Area Trigger"] = {
1216403,
},
["Punteggio Bonus"] = {
1216405,
},
["[UNUSED] Prototype Volunteer"] = {
1216407,
1216408,
1216409,
1216410,
},
["Distribuzione Prodotto"] = {
1216411,
},
["Riding Pool Floaties + Drinking [DNT]"] = {
1216412,
},
["Raggio Ardente"] = {
1216414,
1216415,
},
["Serpe delle Nubi Distorta dallo Sha"] = {
1216422,
},
["Swimming + Cheering [DNT]"] = {
1216423,
},
["Romanzo Rosa Inedito"] = {
1216424,
1216427,
},
["Swimming + Shouting [DNT]"] = {
1216426,
},
["Rivelazioni sul Romanzo Rosa!"] = {
1216428,
1216429,
},
["Tigre Cavalcabile Distorta dallo Sha"] = {
1216430,
},
["Set da Tè Distorto dallo Sha"] = {
1216435,
},
["Trasferimento di Potenza"] = {
1216457,
},
["Brama di Sangue Effimera"] = {
1216459,
},
["Taglio Preciso"] = {
1216462,
1277804,
},
["Lacerato"] = {
1216467,
},
["[DNT] Torch - In Combat"] = {
1216477,
},
["Holding Takeout Box [DNT]"] = {
1216478,
},
["Matrice Elettrizzante"] = {
1216491,
1216495,
1216524,
1217508,
1217766,
1217791,
1217793,
},
["Poltiglia del Lumacone"] = {
1216493,
},
["11.1 Delves - Goblin - NPCs Interact - Ad on Aura - Laugh and Beg (Hufton)"] = {
1216496,
},
["Incasso!"] = {
1216498,
1219264,
},
["Applicazione Potenziamento d'Armatura Caricato"] = {
1216517,
1216518,
1216519,
},
["Potenziamento d'Armatura Caricato"] = {
1216520,
},
["[DNT] Cosmetic Hat"] = {
1216530,
},
["Falco di Fuoco Regale Ardente"] = {
1216542,
},
["Emblem Acquired [DNT]"] = {
1216543,
},
["<DNT> Summon Sand Elemental"] = {
1216545,
},
["<DNT> Summon Random (LQM)"] = {
1216546,
},
["<DNT> Summon Treasure"] = {
1216551,
1251912,
1260327,
},
["[DNT] KC: Larger Interact"] = {
1216553,
},
["[DNT] KC: Small Interact"] = {
1216554,
},
["Rivalsa"] = {
1216556,
},
["Dislocazione Spaziale"] = {
1216559,
},
["Prelancio Crescita"] = {
1216560,
},
["Allegria"] = {
1216564,
},
["Azzeramento Sete di Sangue"] = {
1216567,
},
["Azzeramento Colpo Furente"] = {
1216568,
},
["Vilmissili"] = {
1216570,
1216571,
},
["Buooom Viaggio"] = {
1216574,
1216577,
1216870,
1218558,
},
["Gorilla Fan Cosmetic"] = {
1216575,
},
["[DNT]Generic Full Energy (35 sec)"] = {
1216588,
},
["Boschetto Sacro"] = {
1216591,
},
["Ira di Kezan"] = {
1216593,
},
["Vigore di Kezan"] = {
1216594,
},
["Finanziamento"] = {
1216601,
},
["Tossina di Zanna di Ratto"] = {
1216603,
1216604,
1216605,
1216606,
},
["Conditional AnimKit - Surrender [DNT]"] = {
1216616,
},
["Unità di Smaltimento dello Spione"] = {
1216623,
1216688,
1216690,
1219401,
},
["Bevanda Energetica Sospetta"] = {
1216625,
1216650,
},
["Acquario del Gallagio"] = {
1216628,
1216629,
},
["Gioco della Cassa"] = {
1216632,
},
["Pesce Stix"] = {
1216634,
1219402,
},
["Vicino ai Pesci"] = {
1216635,
1216700,
},
["<DNT> Arrow Renderer"] = {
1216636,
},
["Turbinio di Budella"] = {
1216637,
1216643,
1270805,
},
["Lancia di Shahata"] = {
1216644,
1216645,
},
["Allestimento Accampamento"] = {
1216648,
1217504,
1217505,
1217506,
1278769,
},
["Inquinanti in Eccesso"] = {
1216652,
1216656,
1216662,
},
["Rivelazione Intrusi"] = {
1216654,
1216659,
},
["Piazzamento Casse"] = {
1216664,
},
["Silence Potion (DNT)"] = {
1216665,
},
["A Fondo con i Pesci"] = {
1216669,
},
["Oro in Mano"] = {
1216671,
},
["Raggio del Vuoto Jumbo"] = {
1216674,
1216679,
},
["Fiamme Fiammeggianti"] = {
1216687,
},
["Trigger Line [DNT]"] = {
1216689,
},
["[DNT] Summon Windhunter"] = {
1216695,
1218204,
1221434,
},
["Evento Ripetibile - Compari Ignobili - Teletrasporto Glubtok (50% Salute)"] = {
1216704,
},
["Dadi Truccati"] = {
1216708,
},
["Heroism Cannister (DNT)"] = {
1216711,
},
["Volt Abissale"] = {
1216712,
1216770,
1216772,
1216773,
1216774,
},
["Ping Ray (DNT)"] = {
1216713,
},
["[DNT] Party Zone Visual - White"] = {
1216715,
},
["Avviso per Scudo"] = {
1216717,
},
["Recipiente di Petrolio"] = {
1216731,
1216738,
1216739,
1216740,
},
["[DNT] Oil Canister Soak Visual"] = {
1216736,
},
["Scatola del Bottino a Sorpresa di Landro"] = {
1216746,
},
["Cronometro Usa e Getta"] = {
1216749,
},
["[DNT] Ping Locus"] = {
1216751,
},
["Canalizzazione: Lettura Pergamena"] = {
1216754,
},
["GROSSO Cronometro Usa e Getta"] = {
1216761,
1238804,
},
["[DNT] Party Zone Visual - Rainbow"] = {
1216766,
},
["Visori da Sguazzamelma"] = {
1216771,
1218483,
},
["[DNT] Devouring Host - Void Terror Cosmetic"] = {
1216777,
},
["Verniciatura Nuova"] = {
1216778,
1216779,
1216780,
1216781,
1216782,
},
["Strada dell'Interruttore"] = {
1216786,
},
["Trasporto Petrolio"] = {
1216788,
},
["Aura d'Oro"] = {
1216798,
},
["Aura Viola"] = {
1216799,
},
["Aura!"] = {
1216800,
},
["Trasporto Carico"] = {
1216801,
1223422,
1223430,
},
["Generatore di Polarizzazione"] = {
1216802,
1216887,
1216893,
1217355,
1217357,
1217358,
},
["Trasporto Appunti"] = {
1216803,
},
["Ecco la Porta"] = {
1216806,
},
["[DNT] Battery Positive Charge Cosmetics"] = {
1216808,
},
["[DNT] Battery Negative Charge Cosmetics"] = {
1216814,
},
["Pulsar del Vuoto"] = {
1216815,
1216821,
1216853,
1216858,
1216943,
},
["Dardo Fungino"] = {
1216819,
1270461,
1300609,
},
["Contorsione del Sangue"] = {
1216826,
1216833,
},
["[DNT] Vexie Jump Charge"] = {
1216830,
1216835,
},
["Disfatta Acida"] = {
1216831,
1216834,
1216838,
1216842,
1216843,
},
["Tutto per Tutto"] = {
1216837,
1216841,
},
["Possesso Chiave Meccanica"] = {
1216846,
},
["Dardo di Individuazione"] = {
1216851,
},
["Rabbia Goffa"] = {
1216852,
},
["Fiamme di Rinforzo"] = {
1216860,
1266253,
},
["Maintain Summon - Narathe [DNT]"] = {
1216861,
1216862,
},
["Bomballegra"] = {
1216867,
},
["Canalizzazione: Lettura Libro Sospeso"] = {
1216868,
},
["Canalizzazione: Evocazione: Roccia del Vuoto"] = {
1216869,
},
["Maschera Senza Volto delle Moltitudini"] = {
1216877,
1216878,
1216880,
},
["[DNT] PvP Override"] = {
1216883,
},
["Kaja'Cola Mega-Leggera"] = {
1216884,
},
["Deaths (DNT)"] = {
1216886,
},
["\"Rimodellazione\""] = {
1216894,
},
["Controllo del Sogno - Tracciatore Azzeramento"] = {
1216895,
},
["WQ - Complex 05 - Summon Assistant Engineer Om'vek [DNT]"] = {
1216897,
},
["Pausa Giornaliera - Ferrfont"] = {
1216902,
},
["[DNT] 11.2 K'aresh - Cosmetic - Broker - Carry 11ET_Ethereal_Storage_Crate01_Open"] = {
1216904,
},
["WQ - Complex 05 - Throw Random Tool [DNT]"] = {
1216908,
},
["Polarizzazione Positiva"] = {
1216911,
1221001,
},
["[DNT]Skardyn Spawn Cosmetic"] = {
1216912,
},
["Stagnazione Fiammeggiante"] = {
1216913,
},
["Finanziamento Esteso"] = {
1216914,
},
["[DNT]Voidstone Cosmetic Spawn"] = {
1216915,
},
["Residuo d'Olio Dannoso"] = {
1216916,
1216921,
1216922,
},
["Potenziamento Gigante"] = {
1216923,
},
["Conversation Aura: Talk/Point/Question/Showoff(SHADOW) [DNT]"] = {
1216924,
},
["Showoff(Shadow)>Applaud [DNT]"] = {
1216925,
},
["Azzeramento Specializzazione Forgiatura di Khaz Algar"] = {
1216927,
},
["Dispersione delle Spore"] = {
1216929,
1216930,
1216959,
1216963,
1216974,
1258937,
1258938,
1258940,
},
["Add Decor 496 To Storage"] = {
1216931,
},
["Polarizzazione Negativa"] = {
1216934,
1221002,
1223141,
1223144,
},
["WQ - Complex 05 - Quest Item Loot Proc Aura [DNT]"] = {
1216935,
},
["Grande Entrata del Capofondo"] = {
1216937,
},
["Scarica Frattale"] = {
1216941,
},
["Vilfiamma Ustionante"] = {
1216945,
1287627,
},
["Chiamata all'Adunata"] = {
1216948,
1217093,
},
["Posizionamento Cristallo"] = {
1216952,
},
["Globi del Vuoto"] = {
1216964,
},
["Esplosione di Polarizzazione"] = {
1216965,
1216989,
},
["[DNT] Amp Interact Toggle"] = {
1216969,
},
["Al Lavoro!"] = {
1216970,
},
["Sonno (Z Grandi)"] = {
1216972,
1224672,
},
["DNT - Edge Glow Visual"] = {
1216975,
},
["Wattaggio (Versione Spazzatura)"] = {
1216977,
},
["Morso Perforante"] = {
1216985,
1271749,
},
["Danneggiato Recentemente da Tormenta"] = {
1216988,
},
["[DNT]Energize Earth"] = {
1216990,
},
["Rivelazione dell'Invisibile"] = {
1216991,
1216994,
1216995,
},
["Channel: Shadow Hands + Party Face and Kneel [DNT]"] = {
1216992,
},
["Frammento d'Anima di K'aresh"] = {
1216999,
},
["0.x.x - Quest - Template - Item Loot Proc Aura (Copy Me) [DNT]"] = {
1217002,
},
["Channel: Shadow Hands + Party Face and Channel Omni [DNT]"] = {
1217008,
},
["Azzeramento Specializzazione Alchimia di Khaz Algar"] = {
1217009,
},
["Patto di Xal'atath: Pulsar"] = {
1217015,
1217019,
1272894,
},
["Azzeramento Specializzazione Incantamento di Khaz Algar"] = {
1217020,
},
["Azzeramento Specializzazione Ingegneria di Khaz Algar"] = {
1217022,
},
["Azzeramento Specializzazione Erbalismo di Khaz Algar"] = {
1217023,
},
["Azzeramento Specializzazione Runografia di Khaz Algar"] = {
1217024,
},
["Azzeramento Specializzazione Oreficeria di Khaz Algar"] = {
1217025,
},
["Azzeramento Specializzazione Conciatura di Khaz Algar"] = {
1217026,
},
["Azzeramento Specializzazione Estrazione di Khaz Algar"] = {
1217027,
},
["Azzeramento Specializzazione Scuoiatura di Khaz Algar"] = {
1217028,
},
["Azzeramento Specializzazione Sartoria di Khaz Algar"] = {
1217029,
},
["Azzeramento Specializzazione Forgiatura di Midnight"] = {
1217033,
1306101,
},
["Azzeramento Specializzazione Alchimia di Midnight"] = {
1217034,
1306100,
},
["Azzeramento Specializzazione Incantamento di Midnight"] = {
1217035,
1306102,
},
["Azzeramento Specializzazione Ingegneria di Midnight"] = {
1217036,
1292554,
1306103,
},
["Azzeramento Specializzazione Erbalismo di Midnight"] = {
1217037,
1306104,
},
["Azzeramento Specializzazione Runografia di Midnight"] = {
1217038,
1306105,
},
["Azzeramento Specializzazione Oreficeria di Midnight"] = {
1217039,
1306106,
},
["Azzeramento Specializzazione Conciatura di Midnight"] = {
1217040,
1306107,
},
["Azzeramento Specializzazione Estrazione di Midnight"] = {
1217041,
1306108,
},
["Azzeramento Specializzazione Scuoiatura di Midnight"] = {
1217042,
1306109,
},
["Azzeramento Specializzazione Sartoria di Midnight"] = {
1217043,
1306110,
},
["Azzeramento Specializzazione Forgiatura delle Isole dei Draghi"] = {
1217044,
},
["Azzeramento Specializzazione Alchimia delle Isole dei Draghi"] = {
1217045,
},
["Azzeramento Specializzazione Incantamento delle Isole dei Draghi"] = {
1217046,
},
["Azzeramento Specializzazione Ingegneria delle Isole dei Draghi"] = {
1217047,
},
["Azzeramento Specializzazione Erbalismo delle Isole dei Draghi"] = {
1217048,
},
["Azzeramento Specializzazione Runografia delle Isole dei Draghi"] = {
1217049,
},
["Azzeramento Specializzazione Oreficeria delle Isole dei Draghi"] = {
1217050,
},
["Azzeramento Specializzazione Conciatura delle Isole dei Draghi"] = {
1217051,
},
["Azzeramento Specializzazione Estrazione delle Isole dei Draghi"] = {
1217052,
},
["Azzeramento Specializzazione Scuoiatura delle Isole dei Draghi"] = {
1217053,
},
["Azzeramento Specializzazione Sartoria delle Isole dei Draghi"] = {
1217054,
},
["Saltapiedi"] = {
1217083,
1217115,
1217231,
1219004,
1219005,
1219054,
1219055,
},
["Energia Eterea"] = {
1217091,
},
["Protezione Eterea"] = {
1217096,
1251553,
},
["Maleficio Logorante"] = {
1217097,
},
["Mietitura Eterea"] = {
1217101,
1223417,
1223419,
1251545,
},
["Vantaggio del Cecchino"] = {
1217102,
1217104,
},
["Ricostruzione Eterea"] = {
1217103,
1223440,
1223446,
1251549,
},
["[PH] Drain Interact"] = {
1217106,
},
["Test Spell 2 [DNT]"] = {
1217121,
},
["Maintain Summon - Air Spirit [DNT]"] = {
1217133,
1217134,
},
["Caduta Ventosa"] = {
1217136,
},
["Vessillo della Leggenda Stimata"] = {
1217166,
},
["Xal'atath Stay Awhile Heard [DNT]"] = {
1217168,
},
["Ethereal Trigger [DNT]"] = {
1217176,
},
["Add Decor 495 To Storage"] = {
1217177,
},
["Add Decor 497 To Storage"] = {
1217178,
},
["[DNT] Narathe - The Wastes - START PING"] = {
1217179,
},
["Raccolta Sedia di Legno Robusta"] = {
1217181,
},
["Area Limit [DNT]"] = {
1217183,
},
["[DNT]Underpin Player Entrance Conversation"] = {
1217187,
1217188,
},
["Calcio alla Lattina"] = {
1217193,
1217218,
1217233,
1218137,
1218138,
1218139,
1218144,
1218145,
1218146,
1218147,
},
["[DNT]Underpin Death"] = {
1217194,
},
["[DNT] Courier Visual"] = {
1217198,
},
["Condotto Fatuo"] = {
1217199,
},
["[DNT] RP Chat Bubble on Aethas"] = {
1217208,
},
["Involtini Primavera"] = {
1217209,
},
["[DNT] Domesticated"] = {
1217210,
},
["[DNT] Eat or Drink - Boar"] = {
1217211,
},
["Baozi Abbondanti"] = {
1217212,
},
["Granchio in Salsa"] = {
1217213,
},
["Lista C.I.H.T.T."] = {
1217214,
1219071,
1219077,
1219079,
1219241,
1220582,
},
["Cappello Normale"] = {
1217215,
},
["Well Feasted NOT USED"] = {
1217219,
},
["Lazo per Necromanta: Incantesimo Interazione"] = {
1217220,
},
["[DNT] Kicked"] = {
1217221,
1217234,
},
["Necroray Lasso: Area Trigger Dummy"] = {
1217222,
},
["Banchettato a Dovere"] = {
1217224,
},
["11.1 Renown - Delves - Purchaseable Rare Delve Key - 2"] = {
1217225,
},
["11.1 Renown - Delves - Purchaseable Rare Delve Key - 1"] = {
1217226,
},
["Cosmetic - Loot Sparkles (Base, 0.5)"] = {
1217228,
},
["Segatronchi di Difesa Cremisi"] = {
1217235,
},
["[DNT] RP Chat Bubble on Khadgar"] = {
1217238,
},
["Raccolta A.B.C. di Keeza"] = {
1217243,
},
["[DNT] Gun Visual"] = {
1217244,
},
["Grande Vincitore!"] = {
1217245,
},
["A.B.C. di Keeza"] = {
1217246,
1217250,
1217253,
1217312,
1218380,
1218390,
},
["Tasche Vuote"] = {
1217249,
},
["Aggancio..."] = {
1217251,
},
["FUOCO!!!"] = {
1217254,
1217258,
1218416,
1218417,
1218422,
1224131,
},
["Bullies Deterred - Start Conversation [DNT]"] = {
1217256,
},
["Bullies Deterred - Start Conversation OR Ping Golem [DNT]"] = {
1217257,
},
["Problematico!"] = {
1217261,
},
["[DNT] Promoter RP Intro"] = {
1217263,
1217270,
},
["Crates Moved - Start Conversation [DNT]"] = {
1217267,
},
["Crates Moved - Start Conversation OR Ping Golem [DNT]"] = {
1217269,
},
["[DNT] Despawn Timer Reset"] = {
1217271,
},
["Children Slimed - Start Conversation [DNT]"] = {
1217272,
},
["Children Slimed - Start Conversation OR Ping Golem [DNT]"] = {
1217273,
},
["[DNT] Malfunctioning"] = {
1217274,
},
["Kill Credit: Delivery Goblin 4"] = {
1217276,
},
["Nikki Kill Credit Aura [DNT]"] = {
1217277,
},
["Altro in Borsa"] = {
1217290,
1217837,
},
["Crepitio a Rilascio Ritardato"] = {
1217292,
1217293,
},
["[DNT] 8.0 Carry Sack New Anim"] = {
1217299,
},
["Globo di Fase"] = {
1217305,
},
["S.F.E.R.A."] = {
1217306,
},
["[DNT] Cosmetic Passenger"] = {
1217308,
},
["[DNT] Mirror Image Reverse Cast"] = {
1217309,
},
["[DNT] Ping Player Clone"] = {
1217310,
},
["Calcio sugli Stinchi"] = {
1217311,
},
["[DNT] Ride Vehicle Seat 2"] = {
1217314,
},
["[DNT] Summon Passenger"] = {
1217315,
},
["[DNT] Zeppelin"] = {
1217317,
1217588,
1218164,
},
["[DNT] Cancel Auras + Despawn Summons"] = {
1217318,
},
["Set Element to see Random Hats (DNT)"] = {
1217323,
},
["Set Element to not see Random Hats (DNT)"] = {
1217324,
},
["Scatto Selfie!"] = {
1217326,
},
["Strillo Invasore"] = {
1217327,
1217330,
1217331,
1231850,
},
["Evocazione: Arator il Redentore"] = {
1217332,
1217334,
},
["Paint - Green [DNT]"] = {
1217338,
},
["Giumenta Smarrita della Fiera della Follia"] = {
1217340,
},
["Gran Destriero Vivace di Lunacupa"] = {
1217341,
},
["Gran Destriero Violetto di Lunacupa"] = {
1217342,
},
["Gran Destriero Nevoso di Lunacupa"] = {
1217343,
},
["Ondata Malefica"] = {
1217345,
1217384,
1224478,
1226465,
1263424,
1315369,
},
["Hobgoblin Paint Bucket Dripping Hold (Left Hand) [DNT]"] = {
1217346,
},
["[DNT] Phase Diving Cosmetic"] = {
1217347,
},
["[DNT] Phase Saboteur Cosmetic"] = {
1217349,
1237904,
},
["Filtro di Raccolta"] = {
1217354,
},
["Linea Diretta Criminale di Zee"] = {
1217356,
1217829,
},
["Scarica Innescante"] = {
1217359,
},
["Adorazioni Inutili"] = {
1217361,
1217362,
1217368,
1217369,
},
["Bobina di Protezione del Deposito"] = {
1217378,
1217379,
},
["[DNT] Amp Aura Cancel"] = {
1217385,
},
["Tracking Quest - Pandaren Heritage - Alliance [DNT]"] = {
1217416,
},
["Tracking Quest - Pandaren Heritage - Horde [DNT]"] = {
1217417,
},
["Chiama \"Agente\""] = {
1217418,
1217433,
},
["Richiamo Spacca-Jack"] = {
1217427,
},
["Selezione del Branco"] = {
1217429,
1217430,
},
["Richiamo Asso Manik"] = {
1217431,
},
["Richiamo Ambassus"] = {
1217432,
},
["Nato per Uccidere"] = {
1217434,
},
["Chiama \"Intermediario\""] = {
1217435,
1217449,
},
["Rigurgito Tossico"] = {
1217436,
1217438,
1217439,
1227745,
1227748,
1244627,
1295653,
1302803,
1303992,
1304016,
1304022,
},
["Chiama \"Mamma\""] = {
1217437,
1217452,
},
["Stand Anim Replacement"] = {
1217447,
},
["Conversation: Shul'Ka Leaves [DNT]"] = {
1217448,
},
["Golden Ghost Visual"] = {
1217455,
1220632,
},
["Ordini del Capitano"] = {
1217461,
1217463,
},
["Perforazione dello Spazio-Tempo"] = {
1217462,
},
["Ricordi di Eitrigg"] = {
1217469,
1217486,
1217534,
},
["Waves Done Ping LW [DNT]"] = {
1217473,
},
["Teletrasporto: Ritorno dal Ricordo di Eitrigg"] = {
1217483,
},
["Splash Splash"] = {
1217496,
},
["[DNT] Eat"] = {
1217498,
},
["[DNT]Rare Killed"] = {
1217499,
},
["[DNT] Ping Summon - Speed Boost"] = {
1217501,
},
["[DNT] Ping Speed Boost Bunny"] = {
1217503,
},
["Hobgoblin SludgeContainer01 Hold [DNT]"] = {
1217507,
},
["Chiamata Rapida"] = {
1217510,
},
["Razzo da Festa"] = {
1217512,
1217561,
1223122,
1223123,
1230349,
},
["Razzo Guastafeste"] = {
1217513,
1217514,
1223124,
1223126,
},
["Completo Infangato dell'Abitante della Foresta"] = {
1217517,
},
["[DNT] Trolltides Active"] = {
1217519,
},
["Eitrigg's Memories - Teleport"] = {
1217521,
},
["Despawn Lava Waves [DNT]"] = {
1217527,
},
["[DNT] Ping Sphere Target"] = {
1217529,
},
["[DNT] Summoned Orb Area Trigger Creation"] = {
1217531,
},
["[DNT] Death Cosmetic"] = {
1217532,
},
["Pungiglioni Avvelenati"] = {
1217535,
1217549,
},
["[DNT] Summoned Orb Area Trigger Special Action Button Controller"] = {
1217540,
},
["[DNT] Ground Slam"] = {
1217541,
1217550,
},
["[DNT] Ground Slam - Ping"] = {
1217542,
},
["Vilingozzamento"] = {
1217547,
},
["Turalyon's Tale - Teleport"] = {
1217557,
},
["Ravvivato!"] = {
1217564,
1217797,
1218233,
1220988,
},
["Attivazione Prova"] = {
1217568,
},
["Health Boost (DNT)"] = {
1217576,
},
["Spore Proc V2 (DNT)"] = {
1217577,
},
["[DNT] Dummy Ping - Apply Costume"] = {
1217580,
},
["[DNT] Venture Barrel"] = {
1217581,
},
["Grow V2 (DNT)"] = {
1217582,
},
["Ben Connesso"] = {
1217583,
},
["Racconto di Turalyon"] = {
1217585,
1217586,
1217599,
},
["Vesti della Farfalla dell'Abitante della Foresta"] = {
1217591,
},
["Vesti dei Boccioli dell'Abitante della Foresta"] = {
1217592,
},
["Vesti delle Radici dell'Abitante della Foresta"] = {
1217593,
},
["Onde Sussurranti"] = {
1217598,
1217600,
1223524,
},
["Flagello di Lothar"] = {
1217609,
1217620,
1217621,
},
["Lancia del Vuoto Potenziata"] = {
1217611,
},
["[DNT] Mech Boss Stalker"] = {
1217612,
},
["Compari Ignobili"] = {
1217613,
1240336,
},
["Turbo della Raffineria"] = {
1217614,
},
["Richiamo Inseguitore Maligno Superiore"] = {
1217615,
},
["Fame Demoniaca"] = {
1217617,
},
["Goblin hold Broom [DNT]"] = {
1217618,
1223688,
1223690,
},
["[DNT] Sweep"] = {
1217619,
},
["Resilienza di Therazane"] = {
1217622,
},
["[DNT] Unmoored"] = {
1217624,
},
["RP Scene Tribute Convo"] = {
1217628,
},
["[DNT] Gun Held"] = {
1217630,
},
["Fuga Dragofalco"] = {
1217631,
},
["Dardo Frenetico"] = {
1217634,
},
["Evento Ripetibile - Compari Ignobili - Animatronico - Equipaggiamento Preso"] = {
1217637,
},
["Introduzione a Shadowlands"] = {
1217640,
},
["Fazioni di Shadowlands"] = {
1217641,
},
["Introduzione a Dragonflight"] = {
1217642,
},
["Dragonflight - Amirdrassil Piantato"] = {
1217644,
},
["Dragonflight - Iridikron e il Cuore Oscuro"] = {
1217645,
},
["Warlock Demonology 11.1 Class Set 4pc"] = {
1217647,
},
["Atomizzatore dell'Arcanomatrice"] = {
1217649,
1226331,
1231803,
1232268,
1235178,
1235822,
},
["Grumo Coagulante"] = {
1217658,
1217659,
},
["Grumo Coagulato"] = {
1217660,
},
["Sbam Sbam Sbam!"] = {
1217665,
},
["Trasformazione Raptor Elementale del Fuoco"] = {
1217668,
},
["Trasformazione Raptor Elementale del Gelo"] = {
1217669,
},
["Trasformazione Raptor Elementale del Fulmine"] = {
1217670,
},
["Hobgoblin KajaCola Hold, Sit Ground [DNT]"] = {
1217671,
},
["Spruzzo di Vuoto"] = {
1217673,
},
["Pugnalavisceri"] = {
1217675,
},
["Ventaglio di Pugnalate"] = {
1217676,
},
["Ferita nella Carne"] = {
1217677,
},
["Add Decor 378 To Storage"] = {
1217678,
},
["TEMP BLOCKOUT PHASE AURA - npcs at amani pass end [DNT]"] = {
1217681,
},
["[DNT] Snowball Orb Transform - Broker"] = {
1217690,
},
["Piazzamento Candela Incantata"] = {
1217691,
},
["Possesso Candele"] = {
1217692,
},
["Ora di Picchiare"] = {
1217695,
},
["[DNT] Hazard Missile"] = {
1217697,
},
["Ora di Accoltellare"] = {
1217698,
},
["[DNT] Hazard Periodic Aura"] = {
1217700,
},
["[DNT] Transmitter"] = {
1217701,
},
["Repeatable Event - Dastardly Duos - Score Placard - Area Trigger"] = {
1217702,
},
["[DNT] Hazard Impact"] = {
1217703,
},
["[DNT] Push Loot from Orb"] = {
1217706,
},
["Raccolta Cassa di Candele"] = {
1217708,
},
["[DNT] Harandir Ghost Effect"] = {
1217709,
1235544,
1235550,
},
["Demolition Dome - Summoned Public Client Scene Crowd [DNT]"] = {
1217710,
},
["[DNT] Malfuncitoning Equipment Cosmetic"] = {
1217712,
},
["[DNT] Transmitter Communication"] = {
1217713,
1217716,
},
["[DNT] Worm Idle"] = {
1217714,
},
["[DNT] Bio Worm Spawm Spell"] = {
1217717,
},
["[DNT] Bio Worm Idle Missile"] = {
1217718,
},
["Ora di Sparare"] = {
1217721,
},
["Tiro Ingannevole"] = {
1217723,
},
["[DNT] Water Cannon"] = {
1217726,
1217800,
},
["Taglio Torta"] = {
1217730,
},
["Raffica di Fuoco Demoniaco"] = {
1217731,
},
["Falco Bazooka"] = {
1217732,
},
["Torta"] = {
1217734,
},
["RP Skip Credit [DNT]"] = {
1217736,
},
["[DNT] Boss to Clip Beam Aura"] = {
1217737,
},
["[DNT] Cosmetic Arcane Lightning FX"] = {
1217738,
},
["[DNT] Prelaunch 01 Rift Event"] = {
1217741,
},
["[DNT] Clip Active Visual"] = {
1217742,
},
["Scia Fungina"] = {
1217744,
1217745,
},
["Possesso Oggetto"] = {
1217747,
},
["Hold Burger [DNT]"] = {
1217749,
1217764,
},
["(DNT) Knockback"] = {
1217754,
1233430,
1291830,
},
["Nascita Ghoul"] = {
1217759,
},
["Il Grande G"] = {
1217760,
},
["[DNT] Arcane Glow"] = {
1217761,
},
["Temp Candle aura (DNT)"] = {
1217767,
},
["Cosmetic - SitChairHigh (Lower Body Anim Kit) - Breakable [DNT]"] = {
1217768,
},
["Jackpot!"] = {
1217769,
1217798,
1218033,
1218612,
1219034,
},
["Mod Velocità -5% a 5%"] = {
1217770,
},
["{DNT} Arcaneform"] = {
1217777,
},
["[DNT] Cosmetic Death Nova"] = {
1217782,
},
["Trigger Circle [DNT]"] = {
1217785,
1248691,
1249496,
1249497,
1249498,
1281548,
},
["Cacciatore di Taglie"] = {
1217788,
},
["Evocazione: Scorie Fuse"] = {
1217804,
1217805,
1217806,
},
["Possesso Totem"] = {
1217807,
},
["Piazzamento Totem dell'Aria"] = {
1217815,
},
["Bullies Deterred - Talked to Bully Conversation [DNT]"] = {
1217818,
},
["Squadra di Scagnozzi, in Marcia!"] = {
1217823,
},
["Cancel Convo 1 [DNT]"] = {
1217825,
},
["Cancel Convo 2 [DNT]"] = {
1217826,
},
["Cancel Convo 3 [DNT]"] = {
1217827,
},
["Cancel Convo 4 [DNT]"] = {
1217828,
},
["Scassinamento"] = {
1217831,
},
["[DNT]Generic Power Bar Color - Blueish Black/Void"] = {
1217834,
},
["Eject!"] = {
1217836,
},
["[DNT] Patron Rename Spell"] = {
1217838,
},
["Set: Modello"] = {
1217839,
},
["[DNT] Ground Slam - Force Summoner Cast"] = {
1217840,
},
["Creazione Parti"] = {
1217841,
1217861,
},
["Rain [DNT]"] = {
1217845,
},
["[DNT] Bike Controller"] = {
1217849,
1217851,
},
["[DNT] News Hawker"] = {
1217850,
},
["[DNT] Clear Voltage"] = {
1217865,
},
["[DNT] Lost Tourist Helped"] = {
1217867,
},
["[DNT] Maintain Advert - I'm Lost"] = {
1217870,
},
["Cattivi Presagi"] = {
1217882,
1217902,
},
["[DNT] Void Crystal"] = {
1217886,
},
["[DNT] KC: Flying Target"] = {
1217887,
},
["Supplemento di CARBURANTE Goblin Sperimentale"] = {
1217891,
1218267,
1218268,
1218269,
1218270,
1218272,
},
["Raccolta Tappeto di Lana Circolare"] = {
1217904,
},
["Evento Ripetibile - Compari Ignobili - Potenziamento - Bomballegra - Interazione"] = {
1217908,
},
["Add Decor 520 To Storage"] = {
1217909,
},
["[NOT USED] Open Mysterious Satchel"] = {
1217910,
},
["Apertura Sacchetto Misterioso"] = {
1217911,
1219030,
},
["[DNT] Ground Flyer Spawn Spell"] = {
1217912,
},
["Bruciatura Oscura"] = {
1217913,
1217915,
},
["[DNT] Flyer Spawn Spell"] = {
1217914,
},
["Raccolta Contrabbando"] = {
1217916,
},
["Ragnatela Grande"] = {
1217917,
1217919,
1217920,
1217921,
1217922,
},
["Punteggio Statistiche"] = {
1217924,
},
["Incarico Completato!"] = {
1217931,
1217935,
1217944,
1217945,
1217946,
1217947,
1217955,
1219246,
1219249,
1219252,
1219256,
1219258,
1219262,
},
["Puntable Toy Area Trigger Aura [DNT]"] = {
1217934,
},
["Rilascio Demone"] = {
1217937,
},
["Infuso di Luce"] = {
1217938,
1258659,
1258662,
},
["Cammino della Vita"] = {
1217941,
},
["Lean [DNT]"] = {
1217957,
},
["Pistola Carica"] = {
1217960,
1217963,
1217983,
},
["Pistola Celata"] = {
1217961,
},
["Cavalcatore Brumaluce Libero"] = {
1217965,
},
["Look Here Visual [DNT]"] = {
1217967,
},
["Esplosione Rovinosa"] = {
1217975,
},
["Slime Pool [DNT]"] = {
1217976,
},
["Rabbia sulla Strada!"] = {
1217985,
},
["[DNT] Conditional CTR Aura"] = {
1217986,
},
["Combinazione Recipienti"] = {
1217987,
},
["Fortuna degli Audaci!"] = {
1217990,
1218114,
1218115,
1218163,
1218553,
1218601,
1219012,
1226058,
},
["Lancio Spedizione"] = {
1217991,
},
["Farfalla Perlescente"] = {
1217994,
},
["Impulso di Luce"] = {
1217996,
},
["12.1 Drew Test"] = {
1217997,
},
["Goblin - Wearing Chef Hat [DNT]"] = {
1218000,
},
["Mutageno Potente"] = {
1218003,
1218004,
},
["Rilevatore di Eresie"] = {
1218005,
},
["[DNT] Void Cosmetic"] = {
1218006,
},
["Raffica di Granchio-Bombe"] = {
1218008,
1218017,
1218021,
1218024,
1218029,
},
["Evento Ripetibile - Compari Ignobili - Riflettore, Grande"] = {
1218011,
},
["Farfalla di Rubino"] = {
1218012,
},
["Farfalla Primaverile"] = {
1218013,
},
["Corriere della Corte Notturna"] = {
1218014,
},
["[DNT] Summon Passenger - Maintain"] = {
1218015,
},
["Food Fight - Hamburger [DNT]"] = {
1218016,
},
["Food Fight - Fish [DNT]"] = {
1218020,
},
["Food Fight - Hotdog [DNT]"] = {
1218022,
},
["Food Fight - Mutton Leg [DNT]"] = {
1218023,
},
["Food Fight - Crab [DNT]"] = {
1218025,
},
["Food Fight - Mallet [DNT]"] = {
1218026,
},
["Food Fight - Orange Can [DNT]"] = {
1218027,
},
["Food Fight - Pink Can [DNT]"] = {
1218028,
},
["Scrigno del Mozzo"] = {
1218030,
},
["Ping Golem - Cancel Crates [DNT]"] = {
1218032,
},
["Paga & Respira"] = {
1218034,
1218037,
1230773,
1230775,
},
["Throw 11XP_Special_JunkYard_Bomb01 [DNT]"] = {
1218035,
},
["Ritorno di Fiamma della Granchio-Bomba!"] = {
1218036,
},
["Granate Intessute"] = {
1218039,
1218041,
1218042,
1218043,
},
["KC: Flight Target [DNT]"] = {
1218040,
},
["Forza della Squadra di Scagnozzi"] = {
1218049,
},
["Gold [DNT]"] = {
1218058,
1218059,
},
["Fusibile d'Oro"] = {
1218061,
},
["Getto di Lava Malato"] = {
1218063,
},
["Lumaca di Smeraldo"] = {
1218069,
},
["Pallottola"] = {
1218076,
1218077,
},
["Set: Maschera Sottosopra"] = {
1218079,
},
["Modulo di Rifrazione"] = {
1218084,
},
["KC: Supplies Destroyed [DNT]"] = {
1218095,
},
["Disapprovazione della Folla"] = {
1218096,
1218098,
1218102,
1219484,
},
["Teletrasporto: Operazione: Paratoia"] = {
1218105,
},
["(DNT) Knockback Self - Short"] = {
1218107,
},
["(DNT) Knockback Self - Medium"] = {
1218108,
},
["(DNT) Knockback Self - Long"] = {
1218109,
1245348,
},
["Aggiunta Modificatore Chiave del Potere: Patto di Xal'atath: Pulsar"] = {
1218110,
},
["Gelo Primordiale"] = {
1218116,
},
["KC: Portal Controller [DNT]"] = {
1218126,
},
["Segarifiuti"] = {
1218127,
1218140,
},
["Candele Brucianti"] = {
1218130,
1218131,
1218132,
1218133,
1218135,
},
["Polvere Esplosiva"] = {
1218150,
1218151,
},
["Rottami Fiammeggianti"] = {
1218153,
1219470,
},
["Stendardo del Cartello degli Spargifumo"] = {
1218160,
},
["Stendardo del Cartello degli Acquanera"] = {
1218161,
},
["Stendardo della S.P.R. & Co."] = {
1218162,
},
["Add Decor 373 To Storage"] = {
1218165,
},
["Add Decor 374 To Storage"] = {
1218166,
},
["Raccolta Lampadario in Ferro Battuto con Tre Candele"] = {
1218167,
},
["Add Decor 379 To Storage"] = {
1218168,
},
["Raccolta Lampada da Terra in Ferro Battuto"] = {
1218169,
},
["Add Decor 388 To Storage"] = {
1218170,
},
["Add Decor 389 To Storage"] = {
1218171,
},
["Add Decor 390 To Storage"] = {
1218172,
},
["Raccolta di \"immondizia\""] = {
1218173,
1218174,
},
["Giorno di Paga"] = {
1218175,
},
["Tiro di Spazzatura"] = {
1218177,
},
["Detonazione Olio Bruciapira Infuso di Vuoto"] = {
1218186,
1218190,
},
["[DNT] Cannister Cosmetics"] = {
1218188,
},
["Aggiunta Dati Account"] = {
1218192,
},
["Aggiunta Dati Personaggio"] = {
1218193,
},
["Olio Bruciapira Infuso di Vuoto"] = {
1218194,
1218217,
1218218,
},
["[DNT] Debug - Intermission Sequence"] = {
1218196,
1236808,
},
["[DNT] Cannister Channel"] = {
1218197,
},
["[DNT] Meet Kendo"] = {
1218200,
},
["[DNT] Meet Atom"] = {
1218201,
1218244,
},
["Sgranocchiamento Metallico"] = {
1218202,
},
["Evocazione: Terrore del Vuoto Vincolato"] = {
1218206,
},
["[DNT] Summon Random Void Pet"] = {
1218207,
},
["Evocazione: Inseguitore del Vuoto Vincolato"] = {
1218208,
},
["Aumento 1"] = {
1218213,
},
["Aumento 2"] = {
1218214,
},
["Aumento 3"] = {
1218215,
},
["Canalizzazione Recipiente"] = {
1218222,
},
["Furia Magnetica"] = {
1218224,
1218227,
1218231,
},
["AICast [DNT]"] = {
1218228,
},
["Grifone Sfregiato dal Vuoto"] = {
1218229,
},
["Frattura del Nexus"] = {
1218230,
1226341,
1226607,
1226608,
},
["Punt [DNT]"] = {
1218237,
},
["Cage Opened Ping [DNT]"] = {
1218245,
},
["Floating Skeleton [DNT]"] = {
1218247,
},
["Wattaggio Fuori Controllo"] = {
1218250,
},
["Starnuto Terribile"] = {
1218252,
1218261,
1218263,
1218265,
},
["Dardo Giocattolo Ardente"] = {
1218257,
},
["Pugno Gigante"] = {
1218258,
},
["Schieramento Riciclatore Meccanico"] = {
1218259,
},
["Dardo Giocattolo Scintillante"] = {
1218260,
},
["Immune Toy [DNT]"] = {
1218262,
},
["Pugnetto"] = {
1218273,
},
["Cancel All [DNT]"] = {
1218274,
},
["[DNT] Debug - Intermission Berserk Sequence"] = {
1218284,
},
["[DNT] End Combat Section - Ping"] = {
1218286,
},
["[DNT] Kill Count Stacks"] = {
1218287,
},
["[DNT] Intermission Player Cosmetics"] = {
1218288,
},
["[DNT] Place Aura on Demon Creator"] = {
1218289,
},
["Vilsuolo"] = {
1218290,
1224000,
1231192,
},
["[DNT] Search Credit"] = {
1218292,
},
["Bugbrain"] = {
1218293,
},
["Qualcosa di Strano"] = {
1218294,
1218298,
},
["SU della Selezione di Granstrippo"] = {
1218297,
},
["GIÙ della Selezione di Granstrippo"] = {
1218300,
},
["Prototipo di Inserzionista Automatico"] = {
1218301,
1218304,
},
["Trapassato"] = {
1218302,
},
["Stallone Forgiato dal Vuoto"] = {
1218305,
},
["Capobranco Sfregiata dal Vuoto"] = {
1218306,
},
["Viverna dei Venti Sfregiata dal Vuoto"] = {
1218307,
},
["Modello di Prova per l'Elettropuntura"] = {
1218310,
1218315,
},
["FRESCO della Selezione di Granstrippo"] = {
1218311,
},
["[DNT] Incense Cosmetic"] = {
1218312,
},
["Verme d'Ombra di Ny'alotha"] = {
1218314,
},
["Corruzione degli Aspetti"] = {
1218316,
},
["Pantera di Cristallo del Vuoto"] = {
1218317,
1226650,
},
["Create Bugbrain [DNT]"] = {
1218320,
},
["Gazlowe Places the Bombs"] = {
1218324,
},
["Remove Bombs"] = {
1218328,
},
["Shadow Chains [DNT]"] = {
1218331,
},
["Scossa Gigante"] = {
1218332,
},
["Oltraggio Tonante"] = {
1218335,
1218336,
1218337,
},
["[DNT] Splatball Explosion"] = {
1218339,
1218340,
},
["Scheggia Instabile"] = {
1218342,
},
["Tecnologia Sanguinaria Aggiornata"] = {
1218344,
},
["RTC [DNT]"] = {
1218346,
},
["Separatore di Folle"] = {
1218353,
1218354,
1218355,
1218356,
},
["Set: Mantello del Potenziale Infinito"] = {
1218357,
},
["Andy Test Checklist Player Choice"] = {
1218359,
},
["Cleanup After Cutscene ERD [DNT]"] = {
1218362,
},
["Officina Fuori Controllo"] = {
1218365,
1218377,
1218382,
1218385,
1218386,
1218703,
1220467,
1227423,
1227436,
1227437,
1227438,
1227439,
1227440,
},
["Sfarfallio Temporale"] = {
1218368,
},
["[DNT] Time Flicker"] = {
1218369,
},
["Occhio del Caos"] = {
1218378,
},
["Pappagallo Sfregiato dal Vuoto"] = {
1218379,
},
["Scorpide Sfregiato dal Vuoto"] = {
1218381,
},
["Cucciolo di Zampalunga Sfregiato dal Vuoto"] = {
1218383,
},
["Add Decor 521 To Storage"] = {
1218384,
},
["[DNT] Diluted Potion of Celerity [Do Not Use]"] = {
1218387,
},
["Celerità Misteriosa"] = {
1218388,
1296483,
},
["[DNT] Concentrated Potion of Celerity [Do Not Use]"] = {
1218389,
},
["Scelta Arma"] = {
1218391,
},
["Bazooka dei Micciascura"] = {
1218392,
1218398,
},
["Barra d'Urto dei Micciascura"] = {
1218393,
1218399,
},
["Petardi dei Micciascura"] = {
1218394,
1218400,
},
["Tiro Potente dei Micciascura"] = {
1218395,
1218401,
},
["Tagliacollo dei Micciascura"] = {
1218396,
1218402,
},
["Call Xal'atath"] = {
1218404,
1218474,
1218480,
},
["Marchiato come Preda"] = {
1218405,
1263168,
},
["Scudo Rituale"] = {
1218407,
1259928,
},
["Evento Ripetibile - Compari Ignobili - Punteggio - Punteggio Uccisione, Bonus (dopo lo scontro)"] = {
1218408,
},
["[DNT] Xal'atath - Skiff"] = {
1218410,
1218475,
1218481,
},
["Guazzetto di Bivalve Piccante Autentico"] = {
1218414,
},
["Chiatta da Pesca Personale"] = {
1218420,
1218424,
1218425,
},
["Fuochi d'Artificio Splendidi"] = {
1218421,
},
["Faerin  Name Change [DNT]"] = {
1218430,
},
["Joseph Name Change [DNT]"] = {
1218434,
},
["Bancarella in Scatola"] = {
1218435,
1218436,
},
["Masticamento Scarti"] = {
1218438,
},
["D.I.S.C.O."] = {
1218440,
1218446,
},
["Sorriso di Ferro del Goblin Macchina"] = {
1218442,
},
["Ruggito Fulmineo"] = {
1218447,
},
["[DNT] Diluted Potion of Swiftstrike [Do Not Use]"] = {
1218453,
},
["Colpolesto Misterioso"] = {
1218454,
},
["[DNT] Concentrated Potion of Swiftstrike [Do Not Use]"] = {
1218456,
},
["Raffica della Discarica"] = {
1218461,
1218462,
},
["Singhiozzo Goblin Macchina"] = {
1218463,
},
["Rifiutato"] = {
1218464,
1255775,
1255776,
},
["Cameriere"] = {
1218465,
},
["Intrattenitore"] = {
1218467,
},
["Buttafuori"] = {
1218468,
1219499,
1254486,
},
["Sorriso Ampio del Goblin Macchina"] = {
1218469,
},
["Machine Gob's Iron Bonk"] = {
1218470,
},
["Risata Fragorosa del Goblin Macchina"] = {
1218471,
},
["Profondità della Diga"] = {
1218472,
1218473,
},
["Geya'rah Name Change [DNT]"] = {
1218486,
},
["Recipienti a Frammentazione Esplosivi"] = {
1218488,
1218489,
1218490,
1218491,
1218492,
1218493,
1220445,
1220446,
},
["Bomba Gigante Scarica"] = {
1218494,
1218982,
1218985,
1218986,
1218987,
1218989,
1218990,
1218991,
1218992,
1226488,
},
["[DNT] Diluted Potion of Tenacity [Do Not Use]"] = {
1218496,
},
["Tenacia Misteriosa"] = {
1218497,
},
["[DNT] Concentrated Potion of Tenacity [Do Not Use]"] = {
1218498,
},
["[DNT] Diluted Potion of Revivification [Do Not Use]"] = {
1218501,
},
["[dnt] Mysterious Revivification"] = {
1218502,
},
["[DNT] Concentrated Potion of Revivification [Do Not Use]"] = {
1218503,
},
["Residuo della Detonazione Gigante"] = {
1218504,
1218513,
},
["[Do not use]Arcane Beam"] = {
1218510,
1218512,
1218544,
1218568,
1218588,
1218590,
1223618,
1224278,
1224280,
1224283,
1224284,
1224286,
1224288,
1224290,
1225034,
1225086,
1226393,
1228442,
1237198,
},
["[DNT] Object Interact Spell - Content 016 - Ballista"] = {
1218517,
},
["Carica Gigante"] = {
1218519,
},
["[DNT] Flute!"] = {
1218520,
},
["Idoneo per il Bonus Giornaliero"] = {
1218521,
},
["[DNT] Ineligible for First Kill of the Day Bonus [Tracker]"] = {
1218523,
},
["[DNT] Black Hole Implosion"] = {
1218524,
1218690,
1219320,
},
["Verga Variabile Pesante"] = {
1218526,
1218529,
1218607,
1219455,
},
["Raccolta Viscidume"] = {
1218530,
},
["Banchetto di Essenze"] = {
1218534,
1218538,
1221013,
},
["[DNT] Ballista Fire"] = {
1218535,
},
["Punteggio Statistiche, Bonus"] = {
1218536,
},
["Mazzo Truccato"] = {
1218537,
1219158,
},
["Muro di Guardia"] = {
1218539,
},
["Scodella"] = {
1218540,
},
["Evocazione di Zona"] = {
1218541,
},
["Non Idoneo per il Bonus Giornaliero Misterioso"] = {
1218542,
},
["Channel: Shadow Void Hands while Kneeling [DNT]"] = {
1218549,
},
["Zona d'Espulsione"] = {
1218552,
1218557,
1219466,
1219471,
1224082,
1246113,
},
["Scodella di Cibo"] = {
1218559,
1218571,
1218572,
1218580,
1218611,
1218628,
1218629,
1218630,
1218634,
1218637,
},
["[DNT] Object Interact Spell - Content 016 - Ballista - Load"] = {
1218560,
},
["Impatto della Balista dei Sureki"] = {
1218561,
},
["Necromanta al Lazo"] = {
1218562,
1218578,
},
["Conversation Aura: Talk/Point/Roar [DNT]"] = {
1218564,
},
["Rilascio Verga Variabile Pesante"] = {
1218565,
1218570,
1218573,
1218608,
1218615,
1219344,
1219345,
},
["Bivalve di Cavafonda"] = {
1218567,
},
["[DNT] Skitterling Aura - Has Missile"] = {
1218579,
},
["Lasso: Area Trigger Dummy"] = {
1218581,
},
["[Do not use]Shadow Corruption"] = {
1218584,
1227278,
1238444,
},
["Tranciatore Energetico"] = {
1218586,
1218593,
1218668,
1218669,
1237084,
1246104,
1247381,
},
["Kareshi Kutter Cosmetic Spell"] = {
1218591,
},
["[DNT] Charge to Ballista"] = {
1218594,
},
["[DNT] Load Ballista"] = {
1218597,
},
["Prototipo di Bobina Elettrica"] = {
1218600,
1218704,
1218706,
1219081,
1221324,
},
["[DNT] Ballista Missiles"] = {
1218602,
},
["Abbraccio Freddo della Morte"] = {
1218603,
},
["Bombardamento del Crepuscolo"] = {
1218604,
1218605,
1218609,
},
["Butta Fuori"] = {
1218610,
},
["Anima Vacillante"] = {
1218614,
},
["Contraerea d'Ombra"] = {
1218621,
1218633,
1219000,
1219002,
},
["Matrice di Dislocazione"] = {
1218625,
1218626,
1227910,
},
["Anima Logorata"] = {
1218627,
},
["Razzi del Caos"] = {
1218631,
1218696,
},
["[DNT] Xal'atath - Barrier"] = {
1218641,
},
["Chest Picker [DNT]"] = {
1218642,
1218670,
1218671,
1218672,
1218673,
1218674,
1218675,
},
["Sanguiniti"] = {
1218692,
1218698,
},
["Creazione Sanguinite"] = {
1218702,
},
["Ipercaricato"] = {
1218708,
},
["Mai Smettere di Esplodere"] = {
1218712,
},
["Adrenalina Esplosiva"] = {
1218713,
},
["Pacemaker di Nitronite Improvvisato"] = {
1218714,
},
["Interruzione Esplosioni"] = {
1218715,
},
["Sfiati di K.U.-J.O."] = {
1218716,
1219410,
},
["Ventilazione"] = {
1218717,
},
["Set: Vessillo del Defunto Prescelto"] = {
1218718,
1218719,
1218720,
1218721,
},
["Set: Catene Recuperate di Karazhan"] = {
1218734,
},
["Set: Vessillo della Conoscenza Inestinguibile"] = {
1218739,
1218740,
1218741,
1218742,
},
["Set: Paramenti del Purificatore"] = {
1218743,
1218744,
1218745,
1218746,
},
["Set: Retaggio di Azj'aqir"] = {
1218747,
1218748,
1218749,
1218750,
},
["Set: Paramenti della Seconda Vista"] = {
1218751,
1218752,
1218753,
1218754,
},
["Set: Abiti della Custode Astrale"] = {
1218755,
1218756,
1218757,
1218758,
},
["Set: Paramenti della Dissonanza Avvolta"] = {
1218759,
1218760,
1218761,
1218762,
},
["Set: Tenuta Feroce della Lama Spietata"] = {
1218763,
1218764,
1218765,
1218766,
},
["Set: Tenuta Feroce dell'Artiglio dell'Aquila"] = {
1218767,
1218768,
1218769,
1218770,
},
["Set: Vessillo degli Elementi Incatenati"] = {
1218771,
1218772,
1218773,
1218774,
1218775,
},
["Set: Tenuta da Battaglia del Dragone del Terrore"] = {
1218776,
1218777,
1218778,
1218779,
},
["Set: Tenuta da Battaglia del Gran Signore"] = {
1218780,
1218781,
1218782,
1218783,
},
["Set: Tenuta da Guerra dell'Aspetto di Ossidiana"] = {
1218784,
1218785,
1218786,
1218787,
},
["Set: Vessillo della Tempesta Arcana"] = {
1218788,
1218789,
1218790,
1218791,
},
["Set: Paramenti dell'Assoluzione Cieca"] = {
1218792,
1218793,
1218794,
1218795,
},
["Set: Divisa del Diabolico"] = {
1218796,
1218797,
1218798,
1218799,
},
["Set: Armatura Flagellademoni"] = {
1218800,
1218801,
1218802,
1218803,
},
["Set: Divisa di Cuor Tempesta"] = {
1218804,
1218805,
1218806,
1218807,
},
["Set: Tenuta Feroce di Xuen"] = {
1218808,
1218809,
1218810,
1218811,
},
["Set: Armatura dell'Omicida Zannuto"] = {
1218812,
1218813,
1218814,
1218815,
},
["Set: Armatura del Cacciaselve"] = {
1218816,
1218817,
1218818,
1218819,
},
["Set: Vessillo dello Spaccacieli"] = {
1218820,
1218821,
1218822,
1218823,
},
["Set: Armamenti del Custode delle Tombe"] = {
1218824,
1218825,
1218826,
1218827,
},
["Set: Armatura dell'Araldo della Luce Radioso"] = {
1218828,
1218829,
1218830,
1218831,
},
["Set: Armatura del Massacro Titanico"] = {
1218832,
1218833,
1218834,
1218835,
},
["Set: Vessillo Vincolato alle Rune"] = {
1218836,
1218837,
1218838,
1218839,
},
["Set: Divisa del Serafino Dorato"] = {
1218840,
1218841,
1218842,
1218843,
},
["Set: Vessillo dell'Inquisitore Tetro"] = {
1218844,
1218845,
1218846,
1218847,
},
["Set: Paramenti del Vilmietitore"] = {
1218848,
1218849,
1218850,
1218851,
},
["Set: Tenuta Feroce degli Orsomanto"] = {
1218852,
1218853,
1218854,
1218855,
},
["Set: Tenuta Feroce di Chi-Ji"] = {
1218856,
1218857,
1218858,
1218859,
},
["Set: Vessillo del Farabutto Ardito"] = {
1218860,
1218861,
1218862,
1218863,
},
["Set: Completo dell'Inseguitore di Serpenti"] = {
1218864,
1218865,
1218866,
1218867,
},
["Set: Abiti degli Spiriti Venerati"] = {
1218868,
1218869,
1218870,
1218871,
},
["Set: Armatura dei Destamorte"] = {
1218872,
1218873,
1218874,
1218875,
},
["Set: Tenuta da Battaglia dell'Avanguardia della Luce"] = {
1218876,
1218877,
1218878,
1218879,
},
["Set: Tenuta Feroce del Colosso Portentoso"] = {
1218880,
1218881,
1218882,
1218883,
},
["Set: Paramenti di Tessuto Vile"] = {
1218884,
},
["Set: Tenuta Feroce del Demonio Fatuo"] = {
1218885,
},
["Set: Scaglie di Maglia degli Ered'ruin"] = {
1218886,
},
["Set: Piastre Xorotiane"] = {
1218887,
},
["Set: Paramenti del Bruciato dal Mana"] = {
1218888,
},
["Set: Pannorrore della Megera del Mare"] = {
1218889,
},
["Set: Vesti degli Ombroluna"] = {
1218890,
},
["Set: Abiti da Battaglia dell'Inseguitore di Pelle Terrificante"] = {
1218891,
},
["Set: Mantello di Pelle Notturna"] = {
1218892,
},
["Set: Pelle d'Osso di Valambrata"] = {
1218893,
},
["Set: Catene dell'Abbraccio dell'Incubo"] = {
1218894,
},
["Set: Catene di Helheim"] = {
1218895,
},
["Set: Vincoli del Guardiano Oscuro"] = {
1218896,
},
["Set: Piastre d'Argento di Suramar"] = {
1218897,
},
["Set: Metallo del Sommozzatore di Jandvik"] = {
1218898,
},
["Set: Piastre Solari del Difensore della Linea di Faglia"] = {
1218899,
},
["Set: Abiti delle Anime Attinte"] = {
1218900,
},
["Set: Paramenti del Giuramento di Sangue"] = {
1218901,
},
["Set: Divisa della Notte Eterna"] = {
1218902,
},
["Set: Vincoli della Carne Famelica"] = {
1218903,
},
["Set: Pelli Assetate"] = {
1218904,
},
["Set: Completo del Cacciatore Furtivo"] = {
1218905,
},
["Set: Armatura del Prescelto del Padre Celeste"] = {
1218906,
},
["Set: Maglia di Corvacciaio"] = {
1218907,
},
["Set: Scaglie di Maglia della Notte Famelica"] = {
1218908,
},
["Set: Piastre Valorose Onorforgiate"] = {
1218909,
},
["Set: Tenuta da Battaglia Forgiata nel Sangue"] = {
1218910,
},
["Set: Vilpiastre Forgiate dalla Notte"] = {
1218911,
},
["Set: Vesti Verdeggianti dell'Incisione Onirica"] = {
1218912,
},
["Set: Vesti Fiammeggianti dell'Incisione Onirica"] = {
1218913,
},
["Set: Paramenti del Guardasogni"] = {
1218914,
},
["Set: Paramenti del Cercasogni"] = {
1218915,
},
["Set: Vesti della Runa Notturna"] = {
1218916,
},
["Set: Vesti della Runa Terrena"] = {
1218917,
},
["Set: Vesti della Runa Celeste"] = {
1218918,
},
["Set: Protezioni Cicatriziali Dorate del Carnefice"] = {
1218919,
},
["Set: Protezioni Cicatriziali Argentate del Carnefice"] = {
1218920,
},
["Set: Tenuta Feroce del Vilsangue"] = {
1218921,
},
["Set: Abiti da Battaglia dell'Incursore Marino"] = {
1218922,
},
["Set: Abiti da Battaglia dell'Incursore delle Radure"] = {
1218923,
},
["Set: Brigantina Celeste"] = {
1218926,
},
["Set: Brigantina Marina"] = {
1218928,
},
["Set: Scaglie da Guerra dello Jarl"] = {
1218929,
},
["Set: Kit del Cacciatore di Drachi di Smeraldo"] = {
1218930,
},
["Set: Kit del Cacciatore di Drachi di Rubino"] = {
1218931,
},
["Set: Scaglie Vilmarchiate"] = {
1218932,
},
["Set: Maglia Runica Solare"] = {
1218933,
},
["Set: Scaglie di Drago di Granvetta"] = {
1218934,
},
["Set: Scaglie di Drago del Bosconirico"] = {
1218935,
},
["Set: Scaglie di Drago dello Spaccaterra"] = {
1218936,
},
["Set: Scaglie di Drago del Verme Fiammante"] = {
1218937,
},
["Set: Corna da Battaglia dello Jarl"] = {
1218939,
},
["Set: Imbracatura da Guerra del Campione delle Tempeste"] = {
1218940,
},
["Set: Imbracatura da Guerra delle Val'kyr"] = {
1218941,
},
["Set: Guardapiastre di Smeraldo del Difensore del Sogno"] = {
1218942,
},
["Set: Piastre Alate del Campione di Valhalas"] = {
1218943,
},
["Set: Armatura Flagellademoni di Argus"] = {
1218944,
},
["Set: Pelli Stigie"] = {
1218945,
},
["Set: Paramenti del Sacrificio di Eredath"] = {
1218946,
},
["Set: Tenuta da Battaglia Dorata della Guardia degli Antoran"] = {
1218947,
},
["Set: Retaggio dei Draenei Forgialuce - Oro Sacro"] = {
1218949,
},
["Set: Retaggio dei Draenei Forgialuce - Ologemma"] = {
1218950,
},
["Set: Retaggio dei Draenei Forgialuce - Vendetta Cremisi"] = {
1218951,
},
["Set: Retaggio degli Shal'dorei - Rosso Vinaccia"] = {
1218952,
},
["Set: Vessillo dell'Oratore Runico di Hrydshal"] = {
1218953,
},
["Set: Divisa della Vallata della Mezzaluna"] = {
1218954,
},
["Set: Vesti Regali Porpora"] = {
1218955,
},
["Set: Vessillo dello Studioso di Linee di Faglia"] = {
1218956,
},
["Set: Pelli di Alto Monte"] = {
1218957,
},
["Set: Cuoio di Haustvelt"] = {
1218958,
},
["Set: Paramenti di Pelle di Zibellino"] = {
1218959,
},
["Set: Kit del Predatore di Llothien"] = {
1218960,
},
["Set: Tenuta Feroce delle Spine del Terrore"] = {
1218961,
},
["Set: Scaglie dell'Eternità Rimembrata"] = {
1218962,
},
["Set: Armatura Laminata Tempestosa"] = {
1218963,
},
["Set: Scaglie Fluviali di Alto Monte"] = {
1218964,
},
["Set: Guardie d'Ossa del Culmine del Tuono"] = {
1218965,
},
["Set: Rifiniture del Laureato di Nar'thalas"] = {
1218966,
},
["Set: Tenuta da Battaglia di Kal'delar"] = {
1218967,
},
["Set: Vessillo Lugubre dei Vrykul"] = {
1218968,
},
["Set: Stoffa del Cantarovina"] = {
1218969,
},
["Set: Cuoio del Custode di Arinor"] = {
1218970,
},
["Set: Maglia del Discepolo di Oronaar"] = {
1218971,
},
["Set: Piastre della Guardia del Pretorio"] = {
1218972,
},
["Set: Vessillo del Sacerdozio Spezzato"] = {
1218973,
},
["Set: Cuoio della Rovina Lunare"] = {
1218974,
},
["Set: Tenuta Feroce dello Spezzasacrari"] = {
1218975,
},
["Set: Tenuta da Guerra della Luna Spezzata"] = {
1218976,
},
["Set: Sete Stigie"] = {
1218977,
},
["Set: Tenuta da Battaglia dei Garothi"] = {
1218978,
},
["Positivizzato"] = {
1218999,
},
["[DNT] Pick Up Missile"] = {
1219001,
},
["Viaggio Tramite Trasportatore Arcano"] = {
1219009,
1219119,
1241535,
1241544,
},
["Negativizzato"] = {
1219011,
},
["Applicazione Aura Mostrata"] = {
1219015,
},
["Passeggero del G-99 Rottadicollo"] = {
1219017,
},
["[DNT]Boss check stack of aura"] = {
1219023,
},
["[Do not use][DNT]Summon"] = {
1219025,
1219027,
1219028,
1219048,
1219051,
},
["Controllore Movimento Setaccio Arcano"] = {
1219032,
1219033,
},
["Slancio Ardente"] = {
1219035,
},
["Warlock Affliction 11.1 Class Set 4pc"] = {
1219036,
},
["Esplosione Catastrofica Polarizzata"] = {
1219047,
},
["[Do not use]Soul Energy"] = {
1219049,
},
["Estrazione Raccolta"] = {
1219050,
},
["Riavvio Circuito"] = {
1219062,
1226890,
1226891,
},
["[DNT] Prelaunch 02 Rift Event"] = {
1219064,
},
["[DNT] Prelaunch Skybox Changer"] = {
1219065,
},
["[DNT] Mouthpiece Visual State"] = {
1219067,
},
["Evocazione: Myi Koo"] = {
1219070,
1228043,
},
["Breccia Abissale"] = {
1219074,
1219075,
1219078,
1219210,
1234562,
1234563,
1234811,
1234845,
},
["Evocazione: Tranciatore"] = {
1219084,
},
["Morso Rovente"] = {
1219088,
1219089,
},
["[Do not use]Follow my command"] = {
1219091,
},
["Esplosione Pianta"] = {
1219092,
},
["Lancio Cassonetto"] = {
1219094,
1219096,
1219097,
1219116,
1219117,
},
["Infangamento"] = {
1219102,
},
["Folgoratore di Gigascossa"] = {
1219103,
},
["Medicottero dei Micciascura"] = {
1219104,
1220488,
1220539,
1220592,
1220605,
1220641,
},
["Manovra Preventiva"] = {
1219122,
},
["Lappino"] = {
1219126,
},
["Ping Striders (DNT)"] = {
1219154,
},
["Bug"] = {
1219157,
},
["Taglio Sventrante"] = {
1219163,
},
["Evocazione: Residuo del Vuoto"] = {
1219167,
},
["Abisso Incessante"] = {
1219171,
},
["<DNT> area trigger summon maintain"] = {
1219177,
},
["[DNT] Ping Unit"] = {
1219186,
},
["Inserzionista dell'Oasi"] = {
1219196,
},
["Urto di Mi Koo"] = {
1219197,
},
["Guarda che Bello!"] = {
1219202,
1219203,
},
["Ruggito del Berserker"] = {
1219209,
1227751,
},
["Breccia dell'Anima"] = {
1219212,
},
["Adotta un Lappino!"] = {
1219213,
1219214,
},
["Donazioni!"] = {
1219215,
},
["Donazioni per l'Oasi!"] = {
1219216,
},
["Andiamo nell'Oasi"] = {
1219218,
},
["Andiamo nell'Oasi!"] = {
1219219,
},
["Venture Acts Up Timeline Scene"] = {
1219220,
},
["Atomizzazione"] = {
1219223,
1221110,
1226334,
1246120,
1260890,
},
["Blocco Mi Koo"] = {
1219251,
},
["Q4 Complete [DNT]"] = {
1219259,
},
["Arcanocannone dell'Annientamento"] = {
1219263,
1219346,
1219347,
1219439,
1233999,
1252407,
},
["Flagello degli Aspetti"] = {
1219265,
},
["Soundwave Cosmetic"] = {
1219268,
},
["Distruzione Amplificatore"] = {
1219271,
},
["Amp Destroyed"] = {
1219272,
},
["Breaking Control"] = {
1219273,
},
["[DNT] Vehicle Explodes"] = {
1219276,
1219277,
},
["Disinfestatore di Gallybux"] = {
1219278,
1219279,
1219280,
1219281,
1229331,
},
["Rivestimento Sperimentale"] = {
1219283,
1225927,
1225928,
},
["Richiamo Soci"] = {
1219284,
},
["DEBUG Attack Speed"] = {
1219285,
},
["Comandi della Carica Gigante"] = {
1219287,
},
["CoT Stratholme Skip [DNT]"] = {
1219292,
},
["Ultima Spiaggia del Pattumante"] = {
1219294,
1219296,
1219301,
1219314,
},
["Trasporto Barile di Carburante"] = {
1219297,
},
["Contratto a Doppia Retribuzione"] = {
1219298,
},
["Immondiziapocalisse"] = {
1219299,
},
["Nato dalla Fiamma"] = {
1219307,
},
["Dardi Sovraccarichi"] = {
1219309,
1219311,
1219313,
1230167,
},
["Summon Shadowguard Assassin"] = {
1219310,
1219371,
1219372,
},
["Mmm, Tacos..."] = {
1219312,
},
["[DNT] Swarm Summon"] = {
1219315,
},
["Evento: Apparizione Arthas"] = {
1219316,
},
["[DNT] Swarm Summon - Periodic Aura"] = {
1219317,
},
["Elettricità Radiosa"] = {
1219318,
1219319,
1219322,
1227443,
},
["Rovesciamento del Destino"] = {
1219323,
},
["Quest Push: Ascent of the Lich King [DNT]"] = {
1219324,
},
["Pompous Mage Add Name Override [DNT]"] = {
1219327,
},
["Evocazione: Massa del Vuoto"] = {
1219328,
},
["Detonazione Finale di Gallybux"] = {
1219331,
1219333,
},
["Swimming [DNT]"] = {
1219332,
},
["Pompous Mage Add Name Override Refresh [DNT]"] = {
1219335,
},
["Bombavuota - Inversa"] = {
1219336,
},
["Camuffamento da Commercialista"] = {
1219339,
},
["[DNT] Sylvanas Shoots Bow - Missile"] = {
1219341,
},
["Segnale per Assassino"] = {
1219349,
},
["Dardo di Rifiuti"] = {
1219350,
},
["Residuo di Mana Potente"] = {
1219354,
1223313,
},
["Atterraggio Ardente"] = {
1219366,
1252548,
},
["Raccolta Camino di Pietra Lavorata Adornato"] = {
1219380,
},
["Add Decor 81 To Storage"] = {
1219381,
},
["Razzi di Scarto"] = {
1219384,
1219385,
1219386,
},
["Rivincita del Pesce"] = {
1219391,
1219398,
},
["Caduta del Pesce"] = {
1219393,
1219395,
},
["Poltiglia Sbrodolante"] = {
1219405,
},
["Legame del Maestro delle Bestie"] = {
1219416,
1219417,
},
["Leghe a Bassa Entropia"] = {
1219430,
},
["Holding Kaja Pack [DNT]"] = {
1219431,
},
["Illuminazione della Prova"] = {
1219435,
},
["Add Decor 386 To Storage"] = {
1219437,
},
["Appiccatori del Fuoco"] = {
1219438,
1219442,
1219445,
1219446,
1219447,
1219448,
},
["Manifestazione delle Matrici"] = {
1219449,
1219450,
1219459,
1226752,
},
["[DNT] Diruj Void Glass Explode"] = {
1219451,
},
["Fuori di Qui!"] = {
1219452,
1220604,
},
["Holding Potion [DNT]"] = {
1219453,
},
["[DNT] Dismount Jump Charge"] = {
1219456,
},
["Speciale dello Chef"] = {
1219458,
},
["KCtP: Arrive at Arathi [DNT]"] = {
1219460,
},
["Cosmetic - Sleep Zzz (Breath)"] = {
1219463,
},
["Evento Ripetibile - Compari Ignobili - Insegna dello Zeppelin"] = {
1219464,
},
["Holding Bomb Up [DNT]"] = {
1219469,
},
["Goblin Hold KajaCola [DNT]"] = {
1219473,
1224479,
1224542,
},
["Bomba della \"Conoscenza\""] = {
1219477,
},
["Artigli del Varco"] = {
1219482,
1219535,
},
["[DNT]Disapproval of the Crowd"] = {
1219489,
1219490,
},
["Melma da Bere"] = {
1219492,
1219497,
},
["VFX"] = {
1219495,
1259912,
1264103,
},
["Weapons Visual [DNT]"] = {
1219498,
},
["Figura d'Ombra"] = {
1219514,
},
["Revolution Waiver [DNT]"] = {
1219525,
},
["Impressionato"] = {
1219527,
},
["[DNT]Chromatic Dragon Sleep Aura"] = {
1219530,
},
["Salva Eradicante"] = {
1219531,
1219532,
1219605,
1219607,
1219611,
1229387,
1229761,
1229762,
1241142,
1249211,
},
["Giavellotto Vincolante"] = {
1219536,
1219537,
1219704,
1220671,
1220691,
1221542,
1221544,
1221561,
1221562,
1231852,
1234857,
1234860,
1236126,
1236130,
1239487,
1244459,
},
["Assalto Distorto"] = {
1219542,
1220384,
1220386,
1220390,
1220427,
1220468,
1227137,
1227142,
1227144,
1227148,
1227152,
1227900,
1227918,
1228501,
1239281,
1240810,
1242061,
1242085,
},
["ReverseCast: Challenge"] = {
1219546,
},
["[DNT] Challenge"] = {
1219547,
},
["Repeatable Event - Dastardly Duos - Spotlight - Bunny"] = {
1219556,
},
["[DNT] Achievement Disqualified"] = {
1219559,
},
["Act 1 - Q05 - Stay Awhile RP Chat Bubble [DNT]"] = {
1219560,
},
["[DNT] Void Dissolve Out 3 sec"] = {
1219562,
},
["[DNT] Void Power Tracker"] = {
1219564,
},
["[DNT] Void Power - Summon Missile"] = {
1219565,
},
["[DNT] Void Power - On Death, Cast Summon X(Points) Times"] = {
1219582,
},
["[DNT] Void Power - Target Creature Dest"] = {
1219583,
},
["<DNT> Package"] = {
1219589,
},
["Traccia del Codice Inchiostrato"] = {
1219592,
},
["[DNT] Void Power Credit"] = {
1219593,
},
["[DNT] Void Power Visual"] = {
1219594,
},
["<DNT> Delay"] = {
1219595,
1219621,
1219622,
1219624,
1219695,
1220726,
1226751,
},
["[DNT] Void Power - Summon Void Orb"] = {
1219596,
},
["Rovescio Abissale"] = {
1219598,
1219599,
},
["Ingrossato da Ve'nari"] = {
1219606,
1219610,
1219615,
1219625,
},
["Pulsante dell'Uscita d'Emergenza"] = {
1219608,
},
["Strattone del Gancio"] = {
1219612,
1251320,
},
["11.2.9 - Housing Endeavors - Gather Dragon Isles - (JKM)"] = {
1219619,
},
["Frumpy Zampamolle"] = {
1219626,
},
["Compagno Grimorio"] = {
1219629,
1303857,
},
["[DNT] Summon Broodlings"] = {
1219635,
},
["[DNT] Send Event: Q04a+b Accepted"] = {
1219644,
},
["Bersaglio del Rovescio"] = {
1219645,
1219649,
},
["[DNT] Cosmetic - Chair Missile"] = {
1219651,
},
["[DNT] Cosmetic - Lightning Strike"] = {
1219654,
},
["Punch \"Ignifugo\""] = {
1219656,
},
["Abandon Accept - Flying Segment"] = {
1219659,
},
["[DNT] NI Underway"] = {
1219660,
},
["Soda \"Elettrifuga\""] = {
1219665,
},
["[DNT] AICast - Stabilizing"] = {
1219668,
},
["Fuori Percorso"] = {
1219672,
},
["Summon Lash'ir [DNT]"] = {
1219677,
},
["Maintain Summon: Lash'ir [DNT]"] = {
1219681,
},
["[DNT] Delayed Zone Aura Updater"] = {
1219683,
},
["Superbia"] = {
1219684,
1219685,
1219690,
},
["Automatron Acceso"] = {
1219687,
1223364,
},
["Leggenda delle Chiavi del Potere"] = {
1219688,
},
["Fail - Visual [DNT]"] = {
1219689,
},
["Fail - Message [DNT]"] = {
1219691,
},
["Enter Phase Diving"] = {
1219692,
},
["<DNT> Start Task"] = {
1219694,
},
["[DNT] NI - Desolace"] = {
1219697,
},
["Sotto il Suo Potere"] = {
1219699,
},
["Exit Phase Diving"] = {
1219701,
1233909,
},
["Port to Camp (visual on porter)"] = {
1219702,
},
["Caprone Cavalcabile Nero Maculato"] = {
1219705,
},
["Lancio: Arthas"] = {
1219709,
1285801,
},
["Fulmine Caricato"] = {
1219712,
},
["Repeatable Event - Dastardly Duos - Port to Camp (prompt)"] = {
1219714,
},
["Collisione Frontale"] = {
1219717,
},
["Celerità Azzurra"] = {
1219723,
},
["Ricerca..."] = {
1219725,
},
["Custode Om"] = {
1219730,
1219735,
},
["Act 2 - Q03 - Devouring Seeker - Searching for Enemies 01 [DNT]"] = {
1219734,
},
["Trigger KC after delay [DNT]"] = {
1219738,
},
["[DNT] Cancel Play Scene due to mountup"] = {
1219739,
},
["Caduta del Vuoto"] = {
1219746,
1258880,
1258881,
1258882,
1258883,
1266786,
1269160,
},
["[DNT] Scattered Rubbish"] = {
1219750,
1219765,
},
["Tim's Test Aoe Spell"] = {
1220373,
},
["11.2.7 - Horde Housing District - Test Endeavor - Reset Gather Quest - (JKM)"] = {
1220374,
},
["[DNT] Warrant Flyer"] = {
1220378,
1220383,
1220387,
1221185,
1222132,
},
["Rovescio Cristallino"] = {
1220379,
1227542,
},
["Fire Bolt (DNT)"] = {
1220380,
},
["[DNT] Energy"] = {
1220385,
1228866,
1230196,
1305046,
},
["Rivelazione Caotica"] = {
1220388,
1220389,
1220393,
},
["Co'latea Calda"] = {
1220391,
},
["Rovescio Frantumante"] = {
1220394,
1220395,
1227376,
1239848,
},
["Spacciato!"] = {
1220396,
},
["[DNT] Piloting Scouting Creature - Maintain"] = {
1220402,
1231304,
},
["[DNT] Piloting Scouting Creature - Summon"] = {
1220403,
1231306,
},
["[DNT] Override Name: Brave Revolutionary"] = {
1220404,
},
["[DNT] Override Name: Darkfuse Riotsquasher"] = {
1220405,
},
["[DNT] Piloting Scouting Creature - Flight Aura"] = {
1220412,
},
["Carica Turbo"] = {
1220413,
1220871,
},
["Cosmetic - Frozen Anim Book Read, top only"] = {
1220414,
},
["Turbo-Attuazione"] = {
1220415,
},
["[DNT] Return to Locus Point"] = {
1220417,
},
["Ethereal Anim Replacement [DNT]"] = {
1220440,
},
["Repeatable Event - Dastardly Duos - Gravestone"] = {
1220444,
},
["[DNT] Bag Counter - Purple"] = {
1220450,
},
["[DNT] Bag Counter - Green"] = {
1220455,
},
["[DNT] Bag Counter - Blue"] = {
1220458,
},
["Meteora del Vuoto"] = {
1220469,
1220484,
},
["Immondizia Putrida della Maestra dei Rottami"] = {
1220481,
1220483,
},
["Assalto Sovraccaricato"] = {
1220482,
1220485,
},
["Protocollo: Epurazione"] = {
1220487,
1220489,
1220512,
1220553,
1220554,
1220555,
1220589,
1220610,
1220618,
1220981,
1220982,
1224074,
1224205,
1224282,
1224296,
1224305,
1224420,
1228077,
},
["Saccheggiatore del Cartello Xy"] = {
1220493,
},
["Edificio Eruttante"] = {
1220494,
1220500,
},
["Annullamento Bolle di Forgiardente"] = {
1220495,
},
["Annullamento Bolle di Orgrimmar"] = {
1220504,
},
["Brutalità Urlante"] = {
1220506,
},
["Espulsione Abissale!"] = {
1220508,
1220644,
},
["Spellbook Death Replacement (DNT)"] = {
1220509,
},
["[DNT] Quest - Delay Aura"] = {
1220522,
},
["Raccolta Muro Stretto Interno di Orgrimmar"] = {
1220524,
},
["Raccolta Passaggio Interno di Orgrimmar"] = {
1220525,
},
["Raccolta Muro Interno di Orgrimmar"] = {
1220526,
},
["More Black Blood Timeline Scene"] = {
1220527,
},
["[DNT] Z2 Quest Accept"] = {
1220528,
},
["[DNT] Timer - Pause Aura"] = {
1220530,
},
["Uno di Troppo"] = {
1220531,
1220590,
},
["Bomba a Grappolo Instabile"] = {
1220541,
1220544,
1220549,
1220551,
1221224,
1228266,
},
["[DNT] RDDelve: Teleport"] = {
1220547,
},
["[DNT] RDDelve: Fade to Black"] = {
1220548,
},
["[DNT] Apply Stacking Buff - Monsters Only"] = {
1220569,
},
["Rimpinzato di Conflitti"] = {
1220570,
1220572,
},
["[DNT] Apply Void Power Tracking Buff - Players Only"] = {
1220571,
},
["[DNT] Void Power Applicator"] = {
1220573,
1266007,
},
["Raccolta Pilastro Interno Rotondo di Orgrimmar"] = {
1220575,
},
["Raccolta Pilastro Interno Quadrato di Orgrimmar"] = {
1220576,
},
["Sfida Torentia"] = {
1220583,
},
["Alle Steppe Ardenti"] = {
1220587,
},
["[DNT] Debug - Empty Amp Power"] = {
1220593,
},
["Cancel Activation Auras [DNT]"] = {
1220597,
},
["Raccolta Pilastro Interno di Roccavento"] = {
1220599,
},
["Raccolta Muro Stretto Interno di Roccavento"] = {
1220600,
},
["Raccolta Muro Interno di Roccavento"] = {
1220601,
},
["Raccolta Passaggio Interno di Roccavento"] = {
1220603,
},
["Act 2 - Q07 - Portation Tag Area Trigger [DNT]"] = {
1220607,
},
["Consumo Sigillo"] = {
1220609,
1220766,
},
["Potenza di Bronzo"] = {
1220615,
},
["Consumo Pozione"] = {
1220616,
},
["[DNT] Torentia Key Cosmetic"] = {
1220619,
},
["Lattina di Potenziamenti"] = {
1220620,
},
["Bottiglia dell'Invisibilità"] = {
1220621,
1234058,
},
["Consumo Sigillo di Torentia"] = {
1220622,
},
["Fiala della Guarigione"] = {
1220625,
},
["11.1 Raid - Undermine - Boss - Arena - Mechasaur - Sound Crusher"] = {
1220628,
},
["11.1.5 Repeatable Event - Dastardly Duos - Potion - Goblet"] = {
1220629,
},
["Kill Credit Timer 03 [DNT]"] = {
1220631,
},
["M.A.G.N.O. Spawn [DNT]"] = {
1220633,
},
["Channel: Cosmic Void Beam to Target Control Metal [DNT]"] = {
1220634,
},
["Scansione Identità"] = {
1220636,
1220638,
1220709,
1223908,
},
["Clonazione Identità"] = {
1220639,
},
["Logorato dal Vuoto"] = {
1220640,
},
["Chiavi del Potere Resilienti"] = {
1220643,
},
["Marchiato per \"Riciclo\""] = {
1220648,
},
["Sabbia del Tempo Orripilante"] = {
1220660,
},
["Sabbie del Tempo Orripilanti"] = {
1220661,
1220690,
1232931,
},
["Alleanza Corrotta"] = {
1220663,
},
["Contusione Sovraccaricata"] = {
1220664,
1220665,
},
["Flamestrike [DNT]"] = {
1220667,
1220673,
},
["[DNT] Cosmetic Weapon Enchant"] = {
1220676,
},
["Consumo Cibo Ordinato"] = {
1220681,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food - 01"] = {
1220682,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food - 02"] = {
1220688,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food - 03"] = {
1220689,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 01"] = {
1220692,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 02"] = {
1220695,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 03"] = {
1220696,
},
["[DNT] Eject Tarbonara"] = {
1220698,
},
["[DNT] Eject Landro"] = {
1220699,
1221737,
},
["[DNT] Eject End Ping"] = {
1220705,
},
["[DNT] Cosmetic Broker Nervous"] = {
1220710,
},
["[DNT] Undermine: Play IGC"] = {
1220713,
},
["[DNT] Teleport High Roller Suite"] = {
1220718,
},
["Add Decor 533 To Storage"] = {
1220719,
},
["Add Decor 534 To Storage"] = {
1220721,
},
["Add Decor 535 To Storage"] = {
1220724,
},
["Add Decor 536 To Storage"] = {
1220725,
},
["Glifo Arcano Instabile"] = {
1220727,
},
["Act 2 - Q08 - Cancel Quest Auras by Label [DNT]"] = {
1220728,
},
["Pietra del Ritorno Esplosiva"] = {
1220729,
},
["Scene Delay [DNT]"] = {
1220730,
1229054,
},
["[DNT] Devouring Host - Control Metalled"] = {
1220734,
1233171,
1233202,
1252514,
1278076,
1279587,
},
["Rivivificazione Misteriosa"] = {
1220736,
},
["[DNT] Singed"] = {
1220737,
},
["Barriera Sovralimentata"] = {
1220739,
1220755,
1220758,
1221107,
},
["Orso Equipaggiato"] = {
1220753,
},
["Torq Tascabile"] = {
1220759,
1220760,
},
["Recipienti del Mecchingegnere"] = {
1220761,
},
["[DNT] Cool Move"] = {
1220762,
1232022,
},
["Detonazione del Meccagenio"] = {
1220763,
},
["Motorendo Tascabile"] = {
1220767,
1220768,
},
["RP Chat Bubble on Gazlowe MBB"] = {
1220771,
},
["[DNT] Terminas Scry"] = {
1220774,
},
["Resisting Vesheen's Power - Send Event for Assist Arator Boss Whisper [DNT]"] = {
1220775,
},
["[DNT] Terminas Trap - Jump"] = {
1220778,
},
["Bloccaggio Automatico della Bomba"] = {
1220781,
1220784,
1220791,
},
["[DNT] Woozy"] = {
1220782,
},
["[DNT] Terminas Trap - Teleport + Credit"] = {
1220783,
},
["<DNT> Valid for Rewards"] = {
1220785,
},
["Cassa di Mance Socialmente Accettate"] = {
1220786,
},
["Cassa di Mance Generose"] = {
1220787,
},
["Cassa di Mance Stravaganti"] = {
1220789,
},
["Act 2 - Q08 - Resisting Vesheen's Power - Player Version 02 - Apply to Arator [DNT]"] = {
1220793,
},
["<DNT> Delay Procedural"] = {
1220794,
},
["<DNT> Delay T3"] = {
1220795,
},
["<DNT> Delay T4"] = {
1220796,
},
["<DNT> Delay T5"] = {
1220797,
},
["<DNT> Delay T6"] = {
1220798,
},
["<DNT> Delay T7"] = {
1220799,
},
["<DNT> Delay T8"] = {
1220800,
},
["<DNT> Delay T9/16"] = {
1220801,
},
["<DNT> Delay T10"] = {
1220802,
},
["<DNT> Delay T11"] = {
1220803,
},
["<DNT> Delay T12"] = {
1220804,
},
["<DNT> Delay T13"] = {
1220805,
},
["<DNT> Delay T14"] = {
1220806,
},
["[DNT] Toolbox Thrown"] = {
1220807,
1220831,
},
["<DNT> Delay T17"] = {
1220808,
},
["<DNT> Delay T18"] = {
1220809,
},
["<DNT> Delay T19"] = {
1220810,
},
["<DNT> Delay T20"] = {
1220811,
},
["<DNT> Delay T22"] = {
1220812,
},
["<DNT> Delay T23"] = {
1220813,
},
["<DNT> Delay T24"] = {
1220814,
},
["<DNT> Delay T25"] = {
1220816,
},
["<DNT> Delay T26"] = {
1220817,
},
["<DNT> Delay T27"] = {
1220818,
},
["<DNT> Delay T28"] = {
1220819,
},
["<DNT> Delay T30"] = {
1220820,
},
["<DNT> Delay T32"] = {
1220821,
},
["<DNT> Delay T33"] = {
1220822,
},
["<DNT> Delay T34"] = {
1220823,
},
["<DNT> Delay T36"] = {
1220824,
},
["<DNT> Delay T37"] = {
1220825,
},
["<DNT> Delay T38"] = {
1220826,
},
["<DNT> Delay T39"] = {
1220827,
},
["<DNT> Delay T40"] = {
1220828,
},
["Quota del Ritrovatore"] = {
1220833,
1220837,
1220838,
1220839,
},
["Deflagranchio"] = {
1220834,
},
["Reindirizzatore delle Condutture del Gallagio"] = {
1220840,
},
["Collasso dei Comandi"] = {
1220846,
},
["Act 2 - Q08 - Cancel Resisting Vesheen's Power - Player Version 02 - Apply to Arator [DNT]"] = {
1220852,
},
["Acaro della Spazzatura Affamato"] = {
1220857,
},
["Ripristino Aspetto Giocatore"] = {
1220860,
},
["[DNT] Teleport Aquarium"] = {
1220861,
},
["RP Chat Bubble on Grimla VAU"] = {
1220863,
},
["[DNT] Arena Force Reaction - Unfriendly"] = {
1220865,
},
["C.I.H.T.T."] = {
1220870,
1221183,
},
["Conflagrazione Misteriosa"] = {
1220872,
},
["[DNT] Player in Arena"] = {
1220875,
},
["[DNT] High Stacks"] = {
1220878,
},
["[DNT] Med Stacks"] = {
1220879,
},
["[DNT] Low Stacks"] = {
1220880,
},
["[DNT] Incorporeal"] = {
1220887,
1299285,
},
["Taglio Balzante"] = {
1220889,
},
["Shock Sistemico Misterioso"] = {
1220895,
},
["Shock Sistemico"] = {
1220896,
},
["Act 2 - Q09 - Stay Awhile RP Chat Bubble [DNT]"] = {
1220898,
},
["[DNT] Ready Spellcast"] = {
1220964,
1252369,
1252370,
1252371,
},
["[DNT] Void Craft"] = {
1220974,
1251803,
},
["[DNT] Attack Barge"] = {
1220975,
},
["Add Decor 562 To Storage"] = {
1220986,
},
["Pietraboom dello Scommettitore del Gallagio"] = {
1220989,
},
["Vincolagelo Misterioso"] = {
1220992,
},
["Vincolagelo"] = {
1220993,
},
["[DNT] Attack Barge - Periodic"] = {
1220995,
},
["[DNT] Holiday Hat"] = {
1221003,
1221004,
1221009,
},
["RP Chat Bubble on Soul-Scribe [DNT]"] = {
1221005,
},
["Schegge Tremanti Misteriose"] = {
1221007,
},
["Schegge Tremanti"] = {
1221008,
},
["Soul-Scribe Stay Awhile Heard [DNT]"] = {
1221011,
},
["Scheggia Tremante"] = {
1221014,
},
["Canalizzazione: Raggio Arcano su Bersaglio"] = {
1221015,
1252706,
1270441,
},
["Canalizzazione: Cattura dell'Ombra con l'Arcano"] = {
1221018,
1239085,
},
["Add Decor 64 To Storage"] = {
1221019,
},
["Add Decor 61 To Storage"] = {
1221020,
},
["Add Decor 63 To Storage"] = {
1221021,
},
["Add Decor 65 To Storage"] = {
1221022,
},
["Canalizzazione: Infusione dell'Area con l'Arcano"] = {
1221023,
},
["Prigione Eterea Catturata"] = {
1221024,
},
["Act 2 - Q10 - Maw Gateway used 04 - Clone Arator in the Maw [DNT]"] = {
1221025,
},
["Marchio della Tempesta di Fuoco"] = {
1221028,
},
["Don't Follow Me (DNT)"] = {
1221038,
},
["Despawn Self [DNT]"] = {
1221043,
},
["Clear Quest [DNT]"] = {
1221045,
1221046,
1221047,
1221048,
1221406,
1244513,
},
["Act 2 - Q10 - Maw Gateway used 03 - Detect PC Movement Aura [DNT]"] = {
1221049,
},
["[DNT] Legion Remix Off"] = {
1221053,
},
["[DNT] Rest - Boar"] = {
1221054,
},
["[DNT] Attack Barge - Impact"] = {
1221055,
},
["Interruzione Pacchetto da 6 di Kaja'Cola"] = {
1221059,
},
["Act 2 - Q08 - Arator - Spawn E - Ready2H State w/Observer Condition [DNT]"] = {
1221062,
},
["11.2 K'aresh - Campaign - Ch3 - Q6b - Wastelander Camp - Energy Pylon - VFX (MDE)"] = {
1221064,
},
["11.1.5 Repeatable Events - Dastardly Duos - Send Mailer"] = {
1221066,
},
["Zap Visual"] = {
1221067,
},
["Act 2 - Q10 - Maw Gateway 01 - AICast [DNT]"] = {
1221068,
},
["Act 2 - Q10 - Maw Gateway 03 - Dummy After Teleport Visual [DNT]"] = {
1221070,
},
["<DNT> Cancel Crate Carrying"] = {
1221072,
},
["Conversazione di Conferma"] = {
1221077,
},
["Sistema di Transito X-TREMO"] = {
1221078,
1221102,
1221138,
},
["Lacca Stimata del Conquistatore"] = {
1221088,
},
["Smalto Stimato del Conquistatore"] = {
1221091,
},
["Lintel Sprocket Cosmetic"] = {
1221108,
},
["[DNT] Rolling Rubbish"] = {
1221109,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food 99 (spell)"] = {
1221111,
},
["Disarcionamento Lenticchia Pignone"] = {
1221112,
},
["Polpetta di Manzo"] = {
1221113,
},
["Pesce Gamberetto \"Impegnativo\""] = {
1221114,
},
["11.1.5 Repeatable Event - Dastardly Duos - Eat Food 3 (Hot Dog)"] = {
1221115,
},
["Cosciotto Polposo"] = {
1221116,
},
["Torta da un Fan"] = {
1221117,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food 98 (spell)"] = {
1221125,
},
["[DNT]Machine go Melee"] = {
1221127,
},
["[DNT]time to spawn melee"] = {
1221128,
},
["[DNT]time to spawn range"] = {
1221129,
},
["K'arroc Risplendente"] = {
1221132,
},
["[DNT] Food Destroyed Credit"] = {
1221140,
},
["Fango Rituale Risonante"] = {
1221145,
},
["Eco del Fango"] = {
1221146,
1221151,
},
["[DNT] Captive Freed"] = {
1221148,
},
["Raccolta Ferro di Cavallo"] = {
1221153,
1221157,
1221158,
1221159,
},
["Prototipo A.S.M.R."] = {
1221155,
},
["Sabbia Turbinante"] = {
1221161,
1221164,
1221165,
},
["Metamorphosis Duration"] = {
1221169,
},
["Richiami di Lenticchia Pignone"] = {
1221175,
},
["Ferro di Cavallo Maledetto"] = {
1221176,
},
["[DNT] Dummy: Ping Spell"] = {
1221177,
},
["[DNT] Sewers: Threat Drop"] = {
1221178,
},
["[DNT] Sewers: Blocker Aura"] = {
1221182,
},
["Fonte di Saggezza Misteriosa"] = {
1221184,
},
["Sputo Oscuro"] = {
1221186,
},
["Spedizione Stagionale"] = {
1221188,
},
["Evento Ripetibile - Compari Ignobili - Punteggio - Durante lo Scontro"] = {
1221189,
},
["RP Chat Bubble on Arator [DNT]"] = {
1221193,
1261227,
},
["[DNT] Rapid Fire"] = {
1221197,
1221198,
},
["[DNT] Win"] = {
1221201,
1253290,
},
["Equipaggiamento di Sicurezza per Zo'kita"] = {
1221202,
1221271,
1221273,
},
["[DNT] Get Ready"] = {
1221203,
1221204,
},
["Adeguamento Aura Midnight"] = {
1221208,
},
["Arena Approach RP - Gorilla [DNT]"] = {
1221209,
},
["Arena Approach RP - Mecha [DNT]"] = {
1221210,
},
["Arena Approach Visual - Sky Darken [DNT]"] = {
1221211,
},
["[DNT] Show Temp Houses Housing"] = {
1221218,
},
["Attivazione Signor SCORRIBOT"] = {
1221220,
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
["Mostro..."] = {
1221232,
},
["La Tessitrice"] = {
1221233,
1238123,
1259730,
},
["Il Generale"] = {
1221234,
1238125,
1259734,
},
["Il Visir"] = {
1221235,
1238126,
1259735,
},
["Encomio dei Fili Recisi"] = {
1221237,
1238127,
1259728,
},
["Missione Mondiale di Cavafonda"] = {
1221239,
},
["[DNT] Debug - Blowout Knockback"] = {
1221240,
},
["Affondo Tempestoso"] = {
1221241,
1221242,
1221246,
1221247,
1221258,
},
["Forgiatura Scudo"] = {
1221243,
},
["Traveling Gold 05 (DNT)"] = {
1221245,
},
["Add Phase Capacitor (DNT)"] = {
1221249,
},
["Add Arcane Filter (DNT)"] = {
1221252,
},
["Add Quad-lateral Bypss System (DNT)"] = {
1221253,
},
["Add Screws (DNT)"] = {
1221254,
},
["[DNT] Ethereal Barrel"] = {
1221257,
},
["Trigger Remove Phase (DNT)"] = {
1221263,
},
["Esploratore di Cavafonda"] = {
1221265,
},
["Boss Esterni"] = {
1221269,
},
["Raccolta Frutto Zo'Kita"] = {
1221279,
},
["Evento Ripetibile - Compari Ignobili - Punteggio - Dopo lo Scontro, Bonus"] = {
1221280,
},
["Trigger Remove Filter  (DNT)"] = {
1221303,
},
["Trigger Remove Bypass  (DNT)"] = {
1221304,
},
["Trigger Remove Screw (DNT)"] = {
1221305,
},
["Trigger Arcane Filter Visual (DNT)"] = {
1221306,
},
["Trigger Bypass Visual (DNT)"] = {
1221307,
},
["Cavigliere Volanti"] = {
1221308,
},
["Flying High [DNT]"] = {
1221310,
},
["Trigger Screw Visual (DNT)"] = {
1221311,
},
["Ping Fans (DNT)"] = {
1221346,
},
["Ping Fans Start (DNT)"] = {
1221349,
},
["Biostampante I"] = {
1221350,
1221397,
1221398,
},
["Electric Missile [DNT]"] = {
1221351,
},
["Canalizzazione: Raggio del Vuoto sul Bersaglio"] = {
1221352,
1237344,
1245876,
1253987,
1258135,
},
["Set: Più Intelligente della Città"] = {
1221358,
},
["Lavato di Recente"] = {
1221374,
},
["Emblema Ufficiale del Gallagio"] = {
1221381,
},
["Cassa di Rifornimenti di Cavafonda"] = {
1221382,
},
["[DNT] Undermine Countdown Widget"] = {
1221387,
},
["Biostampante II"] = {
1221399,
1221400,
},
["Vincolo dell'Invocatore del Vuoto"] = {
1221401,
1221411,
},
["Cosmetic Cast [DNT]"] = {
1221412,
},
["Smoking [DNT]"] = {
1221419,
},
["[DNT] Summon Warp Stalkers"] = {
1221423,
1221424,
1221425,
},
["Sensazione di Fortuna"] = {
1221429,
1243749,
},
["[DNT] Ping Barge for Damage"] = {
1221436,
},
["PROVA"] = {
1221437,
},
["[DNT] Barge Damage Self"] = {
1221438,
},
["[DNT] Spawn H 2 loop"] = {
1221442,
},
["Set: Più Furbo della Città"] = {
1221443,
},
["Set: Più Creativo della Città"] = {
1221444,
},
["Set: Più Forte della Città"] = {
1221445,
},
["[DNT] Player is Drifting"] = {
1221447,
},
["[DNT] Spawn Unbound Soul"] = {
1221450,
},
["Guard Cleanup [DNT]"] = {
1221457,
1221461,
},
["[DNT] Spawn H loop 1"] = {
1221462,
},
["[DNT] Spawn M loop 2"] = {
1221463,
},
["Groviera di Conoscerti?"] = {
1221472,
},
["[DNT] Feed Rat"] = {
1221473,
},
["Scarica K'areshi"] = {
1221478,
1239229,
1242857,
},
["[DNT] Destroy Documents Visual"] = {
1221481,
1221482,
},
["[DNT] Arcing Energy"] = {
1221485,
1221615,
},
["[DNT] Bronze Orb - Loot"] = {
1221489,
},
["Vilbruciato"] = {
1221490,
},
["[DNT] Create Vigor Orb"] = {
1221505,
1221506,
},
["[DNT] Create Bronze Orb"] = {
1221508,
1221509,
1235853,
1235854,
},
["Aura Personaggio dei Racconti del Terrore"] = {
1221512,
},
["[DNT] Drop Loot"] = {
1221513,
1235849,
},
["Salute!"] = {
1221516,
},
["Genere Fluido"] = {
1221521,
},
["Hob-erato"] = {
1221522,
},
["[DNT] Q04a + b Accepted - Send Event"] = {
1221523,
},
["Modalità Ratto"] = {
1221524,
},
["Cosmetic Aura [DNT]"] = {
1221525,
},
["Rituale Erratico"] = {
1221532,
1221533,
1221536,
1244414,
1244415,
1244468,
1291762,
1291763,
},
["[DNT] Voluntary Barge Exit"] = {
1221537,
},
["[DNT] Create Shirt"] = {
1221538,
},
["Scrubbing Floor (w/ brush + bubbles) (Elf)"] = {
1221539,
},
["Poltiglia Cattiva"] = {
1221543,
},
["Despawn Timer [DNT]"] = {
1221545,
},
["Spostamento dell'Anima"] = {
1221556,
1221558,
1221559,
1236385,
},
["Black Blood Hold [DNT]"] = {
1221557,
},
["Intreccio dell'Anima"] = {
1221563,
1221565,
1236327,
1236376,
},
["[DNT] Ejection"] = {
1221564,
},
["Ping Grimla [DNT]"] = {
1221568,
1221570,
},
["[DNT] - Dummy"] = {
1221608,
},
["Vigore Infinito"] = {
1221613,
1250231,
},
["[DNT] Ready for Clone"] = {
1221616,
},
["Risveglio Fungino"] = {
1221622,
1221756,
1221758,
1221901,
1300034,
1300035,
},
["Fungoluccio"] = {
1221639,
},
["Presentazione della Prova"] = {
1221643,
1221683,
},
["Alleria Shoot [DNT]"] = {
1221663,
},
["[DNT] Spawn FX"] = {
1221673,
},
["Balzo del Cacciatore"] = {
1221676,
},
["Lancia della Spira di Luce"] = {
1221677,
1221678,
1221692,
1221696,
1221705,
1221706,
1221748,
},
["Balzo del Cacciatore d'Orizzonti"] = {
1221679,
1222183,
1229369,
},
["[DNT] Visual - Projection"] = {
1221681,
},
["Onboarding Training Spell Grants Kill Credit (DAS)"] = {
1221682,
},
["Segatronchi di Difesa Intraprendente"] = {
1221694,
},
["Ping Ethereals [DNT]"] = {
1221711,
},
["Tiromorbo"] = {
1221717,
},
["[DNT] Root"] = {
1221718,
1231835,
1252880,
1256112,
},
["Riparazione Trasmogrificatore"] = {
1221719,
},
["Onboarding Training Spell Starts Convo (DAS)"] = {
1221723,
},
["[DNT] Vehicle Ejection Visual"] = {
1221740,
1221741,
1221743,
1221744,
1221752,
},
["[DNT] Spawn Visuals - Swarmer"] = {
1221767,
1300030,
},
["Dolcezza Inaudita"] = {
1221768,
},
["Rilascio Cassa"] = {
1221775,
},
["Pugno Putrido"] = {
1221781,
1222289,
},
["Pustole Dirompenti"] = {
1221787,
1222278,
1281443,
},
["Arbalesta Benedetta dal Sole"] = {
1221809,
1221810,
1221811,
1221812,
1221816,
1259676,
},
["Onboarding Training Spell Applies Invisible Buff (DAS)"] = {
1221814,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Traffic Flyby - High"] = {
1221822,
1227337,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Traffic Flyby - High"] = {
1221827,
1227336,
},
["Evento Ripetibile - Compari Ignobili - Conferma Inizio Conto alla Rovescia"] = {
1221842,
},
["Evento Ripetibile - Compari Ignobili - Inizio Conto alla Rovescia"] = {
1221846,
},
["Raccolta Sella"] = {
1221859,
},
["[DNT] Hitstop Knockback"] = {
1221864,
},
["[DNT] Hitstop"] = {
1221865,
},
["Black Hole [DNT]"] = {
1221876,
},
["Raccolta Borsa"] = {
1221879,
},
["Equipaggiamento Lacero del Cavalcalupi"] = {
1221899,
},
["Esame del Tappeto"] = {
1221920,
},
["Mug'zee"] = {
1221941,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Traffic Flyby - Mid"] = {
1221952,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Traffic Flyby - Mid"] = {
1221953,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Traffic Flyby - Low"] = {
1221954,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Traffic Flyby - Low"] = {
1221955,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Car Alarm"] = {
1221959,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Car Alarm"] = {
1221960,
},
["Fungo dell'Esplosione"] = {
1221965,
1221974,
1286106,
},
["E Ti Condanno"] = {
1221973,
},
["Chiamata Fungina"] = {
1221990,
},
["Rimbalzospora"] = {
1222006,
1222011,
1222037,
1222124,
1222272,
},
["Self Ultra-Slow"] = {
1222022,
},
["Completo del Procione Boschivo"] = {
1222040,
},
["Completo Boschivo del Lupo Grigio"] = {
1222041,
},
["Completo della Volpe Rapida"] = {
1222043,
},
["Completo della Volpe di Gilneas"] = {
1222045,
},
["Spuntone Cosmico"] = {
1222085,
},
["Viticci Putrescenti"] = {
1222088,
1222091,
1222122,
1222125,
},
["Slancio Fatuo"] = {
1222098,
1222100,
1222103,
1222105,
1241224,
1241355,
1296901,
1298673,
},
["Tornado Arcobaleno"] = {
1222126,
1222128,
1222131,
1222133,
1222152,
},
["Viticci Contorti"] = {
1222129,
},
["Fauna del Distretto degli Alloggi dell'Orda Dorme"] = {
1222146,
},
["Logica"] = {
1222154,
},
["Fauna del Distretto degli Alloggi dell'Orda Mangia"] = {
1222156,
},
["Fauna del Distretto degli Alloggi dell'Orda Lavora"] = {
1222157,
},
["Prova Lampo Vignetta"] = {
1222170,
},
["[DNT] See Sky Rings"] = {
1222174,
},
["[DNT] No Sky Rings"] = {
1222175,
},
["Pustole Marcescenti"] = {
1222176,
1222284,
},
["Condivisione Cibo Gratuito"] = {
1222178,
},
["Check Bind (DNT)"] = {
1222186,
},
["Pungolo"] = {
1222210,
},
["Collera del Divoratore"] = {
1222232,
1224005,
1226269,
1226330,
1226367,
1226539,
1226768,
1245575,
1245578,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Distant Horns"] = {
1222252,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Distant Horns"] = {
1222253,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Tire Skid"] = {
1222257,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Tire Skid"] = {
1222258,
},
["Crescita Sporadica"] = {
1222264,
1222279,
1222513,
1295050,
},
["Vincolo Selvaggio"] = {
1222265,
},
["[DNT] Visual Hit React"] = {
1222267,
},
["Suona il Clacson!"] = {
1222275,
1223284,
1223285,
1223287,
1223288,
1223289,
},
["Sporafosca"] = {
1222286,
1222306,
1243167,
1243169,
1263307,
},
["Rituale Fungino"] = {
1222311,
1222316,
1222353,
1222405,
},
["Torrente Instabile"] = {
1222329,
},
["<DNT> Delay T15"] = {
1222340,
},
["Contusione Marcia"] = {
1222352,
1222368,
1222369,
},
["Aliante Razzo Rinnovato"] = {
1222357,
1222358,
},
["Cancel Stormwind TP (DNT)"] = {
1222359,
},
["Check Mount (DNT)"] = {
1222363,
1248597,
},
["Provocazione dello Strisciante"] = {
1222371,
1222382,
1222519,
},
["Prenditi una Pausa!"] = {
1222380,
1222381,
1222745,
},
["Idle: Ready1H"] = {
1222384,
},
["Spedizione e Gestione: Prova a Tempo"] = {
1222388,
},
["Spedizione e Gestione: Serie di Lavori"] = {
1222389,
},
["Honcho Capo: Mug'zee"] = {
1222408,
1225932,
},
["Sputo Infestato"] = {
1222470,
},
["Success Heal [DNT]"] = {
1222489,
},
["Fungo della Rovina Dirompente"] = {
1222495,
},
["Perdita di Fluido"] = {
1222510,
1222514,
1222515,
},
["Parata di Vernice"] = {
1222534,
},
["Schiaffo di Tentacolo"] = {
1222539,
},
["Cosmetic - Chef Hat (Cockroach) [DNT]"] = {
1222544,
},
["Funghi della Detonazione"] = {
1222566,
1222586,
1222594,
},
["NUOVA Patata che Scotta dei Goblin"] = {
1222622,
1222637,
},
["Artiglio Colossale"] = {
1222642,
},
["Fungo della Detonazione"] = {
1222654,
1222661,
},
["[DNT] Broker Portal Closed"] = {
1222656,
},
["Fertilizzazione Incrociata"] = {
1222684,
},
["Aura Tossica"] = {
1222692,
1222693,
1247420,
1247423,
},
["Frenesia Assassina"] = {
1222698,
},
["Batosta Fungina"] = {
1222718,
1222719,
1222730,
},
["Fight Ring [DNT]"] = {
1222725,
},
["Postura da Combattimento a Mani Nude"] = {
1222727,
},
["Postura da Combattimento Armato"] = {
1222733,
},
["Postura da Combattimento Magico"] = {
1222740,
},
["Start Random Private Conversation [DNT]"] = {
1222742,
},
["Postura da Combattimento Corpo a Corpo"] = {
1222744,
},
["Score Counter - 1 [DNT]"] = {
1222748,
},
["Score Counter - 2 [DNT]"] = {
1222749,
},
["Score Counter - 3 [DNT]"] = {
1222750,
},
["Contatore Punteggio"] = {
1222751,
},
["Rimozione Punto"] = {
1222754,
},
["Cascata del Vuoto"] = {
1222755,
1222756,
1222758,
1227247,
},
["Aggiunta Punto"] = {
1222757,
},
["[DNT] Time of Day Tracker"] = {
1222781,
},
["Onboarding Training Spell Starts Convo and Kill Credit (DAS)"] = {
1222790,
},
["[DNT] Cosmetic Immune Aura"] = {
1222797,
},
["[DNT] Day Night Aura"] = {
1222798,
},
["[DNT] Day Night Aura - Day"] = {
1222799,
},
["[DNT] Day Night Aura - Night"] = {
1222801,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Engine Rev"] = {
1222825,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Engine Rev"] = {
1222826,
},
["Bobine Sovraccariche"] = {
1222831,
1222842,
1222846,
},
["Panino Usa e Getta"] = {
1222833,
},
["Griglia Monouso"] = {
1222834,
},
["Polpetta Usa e Getta"] = {
1222835,
1224444,
1224445,
},
["Cassa di Cavafonda"] = {
1222837,
},
["Boccale di Cocktail all'Ananas Collezionabile"] = {
1222839,
},
["Asporto Smangiucchiato"] = {
1222840,
},
["[DNT] Cosmetic Molotov"] = {
1222854,
1222855,
1222859,
1222864,
},
["<DNT> Delay T21"] = {
1222857,
},
["Aculeo Glaciale!"] = {
1222865,
},
["Goblin Hold KajaCola + Sit [DNT]"] = {
1222866,
},
["Scena GdR 0013 Carro Armato da Guerra Distrutto"] = {
1222869,
},
["Galleggiante Razzo in Edizione Limitata"] = {
1222880,
},
["Scena GdR 0013 Salto dal Carro Armato da Guerra"] = {
1222881,
},
["Galleggiante Calice di Bibita Artigianale"] = {
1222884,
},
["Galleggiante di Filetto Biologico"] = {
1222888,
},
["Inspect Wrench [DNT]"] = {
1222889,
1225622,
1225625,
},
["<DNT> Arrow to Destination - T29"] = {
1222890,
},
["<DNT> Delay T29"] = {
1222892,
},
["<DNT> Cancel Arrow to Destination - T29"] = {
1222893,
1233055,
},
["Safety Detection (DNT)"] = {
1222898,
},
["Pray [DNT]"] = {
1222900,
},
["Kill Credit: Trash Jumped On (ERW)"] = {
1222902,
},
["Jump on Trash - Proc [DNT]"] = {
1222903,
},
["Jump on Trash - Boss Emote [DNT]"] = {
1222904,
},
["Teleport - Excavation Site 9 - (DNT)"] = {
1222905,
},
["Teleport - Sidestreet Sluice - (DNT)"] = {
1222906,
},
["Blessing [DNT]"] = {
1222908,
},
["Brama del Vuoto"] = {
1222911,
1222914,
1222927,
1255741,
1255742,
1271618,
1271644,
1271646,
1271672,
1277482,
},
["Bottino del Mare"] = {
1222913,
1227082,
},
["Brama del Vuoto Esaurita"] = {
1222915,
},
["Ratto Afferrato"] = {
1222916,
1222917,
1222918,
1222919,
1222920,
},
["Brama del Vuoto Ineffabile"] = {
1222921,
},
["Brama del Vuoto Incoraggiata"] = {
1222926,
},
["Sogni di Freya"] = {
1222954,
},
["Sfrecciarazzi di Mimiron"] = {
1222955,
},
["[DNT] Go Home"] = {
1222956,
1224953,
},
["Pascal il Cucciolo Meraviglia"] = {
1222968,
},
["Visualizzatore Ottico Sintonizzato sui Parassiti"] = {
1222969,
},
["Impostazione Elmo 01"] = {
1222973,
},
["Camuffamento da Murloc Verde"] = {
1222978,
},
["Camuffamento da Volpe Grigia"] = {
1222979,
},
["Camuffamento da Squalo Grigio"] = {
1222980,
},
["Teletrasporto Via"] = {
1222981,
1222983,
},
["Frantumazione a Cascata"] = {
1222999,
},
["Abbraccio di K'aresh"] = {
1223000,
1227001,
},
["<DNT> Random Line"] = {
1223003,
},
["Veicolo Uccisione Istantanea"] = {
1223004,
},
["[DNT] Set Energy & Run Replacement"] = {
1223005,
},
["Eruzione Rintanante"] = {
1223006,
1223007,
1223008,
1226289,
1226290,
1226291,
1227777,
1227779,
1227789,
},
["Teletrasporto: Accampamento (dalla Cupola)"] = {
1223011,
},
["Picchiata Aerea"] = {
1223012,
1223013,
1326525,
1326531,
},
["Sovraccarico Erba Infusa"] = {
1223014,
},
["Inattivo: ReadyFL"] = {
1223015,
},
["Generic: Dest Knockback - Heavy"] = {
1223017,
},
["Pistone a Balzo Sismico a Carica Singola"] = {
1223018,
},
["Set: Collezione di Triplo Malto"] = {
1223019,
},
["[DNT] Cancel Conversation!"] = {
1223028,
},
["[DNT] Broker Portal Open"] = {
1223035,
},
["Carta Fedeltà del Gallagio"] = {
1223041,
},
["K'arroc Protetto dal Vuoto"] = {
1223044,
},
["[DNT] Personal Phase Aura"] = {
1223050,
},
["[DNT] Phase Transition - Pt 03c - Vehicle Jump Charge"] = {
1223051,
},
["[DNT] Arena Phase Transition - Begin"] = {
1223053,
},
["Schemi Dettagliati"] = {
1223055,
},
["Turbina Arcana"] = {
1223056,
1232673,
},
["[DNT] Terminas Void Grab"] = {
1223057,
},
["Lanterna Stradale"] = {
1223058,
},
["[DNT] Arena Phase Transition - IN - Alleria"] = {
1223059,
},
["Putter di Pallabomba"] = {
1223060,
},
["[DNT] Arena Phase Transition - IN - Alleria - Jump Charge 02"] = {
1223061,
},
["[DNT] Phase Transition - Pt 04 - Knockback from Vehicle"] = {
1223063,
},
["Timbrare il Cartellino"] = {
1223067,
},
["[DNT] Phase Transition - OUT"] = {
1223070,
},
["[DNT]Adds Self Buff"] = {
1223074,
1223259,
},
["[DNT] Despawn Burrow"] = {
1223091,
},
["Evocazione: Nemesi"] = {
1223092,
1223094,
1223107,
},
["Bomba Fumante"] = {
1223093,
},
["Eccesso d'Ira Frantumante"] = {
1223096,
1225203,
},
["Bocciolo Tranquillo"] = {
1223099,
1223101,
},
["Rovosangue"] = {
1223104,
1223135,
},
["[DNT] Bomb Explosion"] = {
1223105,
1253985,
},
["Azeradice"] = {
1223106,
1223137,
},
["[DNT] Interrupt Transform on Combat"] = {
1223113,
},
["[DNT] Challenge Torentia Override"] = {
1223115,
},
["[DNT] Material Creation - Small"] = {
1223116,
1223117,
1223118,
1223127,
1258044,
1258053,
1258239,
1258241,
},
["[DNT] Enter Follower Dungeon"] = {
1223125,
1223241,
1228110,
},
["Argentemo"] = {
1223129,
1223138,
},
["Forza di Strom'kar"] = {
1223131,
},
["Giglio di Mana"] = {
1223132,
1223139,
},
["Sovraccarico Golem"] = {
1223133,
1231176,
},
["[Do not use]Soul Eruption"] = {
1223134,
1223143,
1223152,
1223153,
1223199,
1223200,
1223203,
1223495,
1223502,
1225607,
1225654,
},
["Erbe Lussureggianti"] = {
1223140,
},
["RTC Complete [DNT]"] = {
1223142,
1224207,
1235137,
},
["Argentemo Lussureggiante"] = {
1223146,
},
["Bocciolo Tranquillo Lussureggiante"] = {
1223148,
},
["Giglio di Mana Lussureggiante"] = {
1223149,
},
["Azeradice Lussureggiante"] = {
1223150,
},
["Rovosangue Lussureggiante"] = {
1223151,
},
["Miasma Entropico"] = {
1223160,
1225327,
},
["Rabbia Divina"] = {
1223161,
1223163,
},
["Ram Racing Vehicle [DNT]"] = {
1223162,
},
["Carica di Vuoto"] = {
1223164,
},
["Rialzo"] = {
1223170,
},
["Maschera Senza Volto della Nemesi"] = {
1223175,
1223189,
1223195,
},
["<DNT> Hide Breakneck Icon (LQM)"] = {
1223176,
},
["Entropic Conjunction NOT USED"] = {
1223177,
},
["Terrore delle Distese"] = {
1223187,
},
["Strappo del Circuito"] = {
1223188,
},
["Terrore della Notte"] = {
1223191,
},
["Oblio Incombente"] = {
1223196,
1223202,
1235042,
1235045,
1239650,
},
["Scarica di Vilfuoco"] = {
1223204,
1293157,
},
["Puntura del Vuoto"] = {
1223205,
1223206,
1223343,
},
["Congiunzione Entropica"] = {
1223209,
1223517,
1225938,
1228155,
1230610,
1240562,
1246806,
},
["Despawn Lava Pools [DNT]"] = {
1223214,
},
["[DNT] Vehicle Blocker Aura"] = {
1223218,
},
["Pulsazione Energetica Fuori Controllo"] = {
1223219,
},
["Combo Event Push [DNT]"] = {
1223230,
1223625,
1223708,
1235613,
1258678,
1258679,
},
["Poltiglia Arcana"] = {
1223234,
1223235,
},
["Esplosione Fuori Controllo"] = {
1223238,
},
["Grossa Esplosione Torretta"] = {
1223239,
},
["Semina del Seme di Mezzanotte"] = {
1223244,
},
["Offerta Arma"] = {
1223258,
},
["Sete di Potere"] = {
1223260,
1269942,
1279206,
1283393,
1283522,
},
["Furia Sfrenata del Custode della Terra"] = {
1223270,
},
["[DNT] Create Artifact Trait Tree Config"] = {
1223273,
},
["[DNT] Quest GENERIC"] = {
1223275,
},
["[DNT] Scouting Report Event + Conv"] = {
1223280,
},
["[DNT] Screen Effect: Fade to Black"] = {
1223286,
1231868,
},
["Chiaro e Tondo"] = {
1223292,
},
["Globi Gravitazionali"] = {
1223298,
1263982,
1310025,
},
["Squarcio nelle Tubazioni"] = {
1223302,
},
["Pausa!"] = {
1223304,
},
["<DNT> Honk Tracker"] = {
1223305,
},
["[DNT] Creature - Summon T0"] = {
1223308,
1242670,
1242984,
1243514,
},
["[DNT] Ping Creature"] = {
1223310,
1284056,
},
["[DNT] Jump to Ground"] = {
1223322,
1266294,
1284938,
},
["Legame Indistruttibile"] = {
1223323,
1298446,
},
["[DNT] Land Spell"] = {
1223326,
1266291,
1268781,
1286693,
1302729,
},
["Portale: Nagrand"] = {
1223329,
},
["RP Chat Bubble on Decimus [DNT]"] = {
1223331,
},
["Rischio Elettrostatico"] = {
1223332,
1223410,
},
["[DNT] Clear Void Power Auras"] = {
1223333,
},
["[DNT] Q04b - Ping Captive"] = {
1223338,
},
["Su uno Zampalesta"] = {
1223345,
},
["Annullamento Zampalesta"] = {
1223346,
},
["[DNT] Terminas Trap - Jump - NPCs"] = {
1223356,
},
["Seguace Bot"] = {
1223359,
},
["Override Hemet's Look [DNT]"] = {
1223361,
},
["Salvavita"] = {
1223362,
},
["[DNT] Goo Aura"] = {
1223365,
1266295,
},
["Applicazione Salvavita"] = {
1223378,
1223449,
1223509,
},
["Bile del Vuoto"] = {
1223390,
1225196,
},
["[DNT] Energy to 100"] = {
1223392,
1252214,
},
["Attivazione Fioritura di Luce"] = {
1223400,
1282188,
},
["Ingresso Battaglia del Ponte"] = {
1223409,
},
["Sfogo Radioso"] = {
1223414,
1225621,
},
["Guarigione Radiosa"] = {
1223415,
},
["Vuoto Travolgente"] = {
1223416,
1232957,
1242134,
1284468,
},
["Q02a/b - Quest Accept Conversation [DNT]"] = {
1223429,
1235812,
},
["Uscita Battaglia del Ponte"] = {
1223434,
},
["Ricerca tra le Cianfrusaglie"] = {
1223435,
1223438,
},
["Risveglio Selvaggio"] = {
1223436,
1223441,
1223444,
},
["Termine Battaglia del Ponte"] = {
1223439,
},
["[DNT] Light Orb Visual"] = {
1223447,
},
["Guardia Eterea"] = {
1223453,
},
["Trattato sulla Saggezza del Concilio"] = {
1223471,
1223472,
1223473,
},
["Aura Colonna A"] = {
1223483,
},
["Aura Colonna B"] = {
1223484,
},
["Aura Colonna C"] = {
1223485,
},
["Aura Colonna D"] = {
1223486,
},
["Aura Colonna E"] = {
1223489,
},
["Aura Colonna F"] = {
1223493,
},
["[DNT]Soul Eruption"] = {
1223500,
},
["[DNT] Scry Override Aura"] = {
1223501,
},
["[DNT] Cancel Scrying Auras + Teleport"] = {
1223505,
1231332,
},
["[DNT] Scrying Flight Path"] = {
1223507,
},
["Dislocatore di Precisione XL \"Innocuo\""] = {
1223510,
1223511,
},
["[DNT] Scrying Creature Visual"] = {
1223512,
},
["Portatore della Torcia"] = {
1223514,
1266113,
1266627,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 04"] = {
1223519,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 05"] = {
1223520,
},
["[DNT] Ping Eggs"] = {
1223525,
},
["[DNT] Show Temp Neighborhood Buildings"] = {
1223528,
},
["[DNT] Stop The Music"] = {
1223530,
},
["[DNT] Scrying Vehicle Visuals"] = {
1223531,
},
["Vuoto Destabilizzato"] = {
1223532,
1223549,
1223551,
1223623,
1225145,
},
["Vilpietra"] = {
1223534,
1223536,
1223537,
},
["Contaminante di Vuotovitreo"] = {
1223542,
},
["Agente Legante"] = {
1223543,
},
["Becher Profetico"] = {
1223544,
},
["Offerta Setosa"] = {
1223545,
},
["Marchio Maledetto Anelante"] = {
1223546,
},
["[DNT] Kill Torentia"] = {
1223550,
},
["[DNT] Void Dissolve In - Quick"] = {
1223552,
},
["Quadro Raffinato"] = {
1223553,
1223554,
1223555,
},
["Pugnale Fermacuore"] = {
1223562,
1223563,
},
["Uovo di Vildragone"] = {
1223569,
1223570,
1223571,
},
["Portale: Atrio"] = {
1223572,
},
["Kill Credit: Arrive at Sanctum of Light [DNT]"] = {
1223591,
},
["Cibo Caduto"] = {
1223593,
},
["Deviazione Energizzata"] = {
1223597,
},
["Dente di Skrog"] = {
1223600,
1223601,
1223603,
1223604,
},
["[DNT] Egg Explosion"] = {
1223605,
},
["Evocazioni della Luce"] = {
1223610,
1227747,
1227749,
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
["Sfinimento Etereo"] = {
1223611,
},
["Barriera Eterea"] = {
1223612,
1226567,
1226569,
},
["Barricata Eterea"] = {
1223614,
},
["Scarto Torcia"] = {
1223622,
},
["A Terra e Rotola"] = {
1223626,
},
["Convocazione"] = {
1223627,
},
["Prova Canalizzazione di Fuoco"] = {
1223632,
},
["Evocazione: Circolo"] = {
1223633,
},
["[DNT]Fireball"] = {
1223635,
},
["Q06 - Set Female Snake Name: Madame Noodles [DNT]"] = {
1223638,
},
["Q06 - Quest Abandon [DNT]"] = {
1223640,
},
["Q06 - Set Female Snake Name: Ember [DNT]"] = {
1223642,
},
["Q06 - Set Female Snake Name: Scarlet [DNT]"] = {
1223643,
},
["[DNT]Rend"] = {
1223644,
},
["[DNT]Hammer of Justice"] = {
1223648,
},
["Channel: Necromancy Beam To MANY Targets [DNT]"] = {
1223652,
},
["[DNT]Healing Wave"] = {
1223655,
},
["[DNT] Void Bait Override Aura"] = {
1223662,
},
["Nesso Sinaptico"] = {
1223670,
1223921,
1223936,
1244456,
},
["Q06 - Set Male Snake Name: Indigo [DNT]"] = {
1223673,
},
["Q06 - Set Male Snake Name: Slim [DNT]"] = {
1223674,
},
["Q06 - Set Male Snake Name: Mister Snuggles [DNT]"] = {
1223675,
},
["[DNT] Arator Healing Cosmetic"] = {
1223677,
},
["Strane Creature"] = {
1223678,
},
["Accarezzato di Recente"] = {
1223681,
1311821,
},
["Ambizione di Torentia"] = {
1223685,
},
["Fame di Severum"] = {
1223686,
},
["Amato ma Fuggito"] = {
1223693,
},
["Esplosione Solare Forzata"] = {
1223697,
1223700,
1223706,
1223735,
1223736,
1225825,
1226107,
},
["Arcane Projector - Aura Required [DNT] NOT USED"] = {
1223698,
},
["Arcane Projector [DNT] NOT USED"] = {
1223699,
1223703,
},
["Arsenale di Fuocobrado"] = {
1223701,
},
["[DNT] Phase Transition - OUT - Send Event"] = {
1223702,
},
["Arcane Projector - Cancel Everything [DNT]  NOT USED"] = {
1223704,
},
["Kill Credit [DNT] USE THIS"] = {
1223705,
},
["Q07a - Data Analysis complete Kill Credit with Label to Player Only [DNT]"] = {
1223713,
},
["Schizzo Oculare"] = {
1223721,
1223723,
},
["Tier 8 (Off Season Nemesis) (DNT)"] = {
1223724,
1257497,
1260964,
},
["Tier 11 (Off Season Nemesis) (DNT)"] = {
1223726,
1257496,
1260974,
},
["Q07b - Fragrant Dreaming Glory planted Kill Credit with Label to Player Only [DNT]"] = {
1223727,
},
["Interazione con la Console"] = {
1223729,
},
["Raggio dell'Annientamento"] = {
1223740,
1223743,
1223749,
1223750,
1223751,
},
["Barili Esplosivi"] = {
1223744,
},
["Problemi di Goblin"] = {
1223745,
},
["[DNT]Power Word: Shield"] = {
1223748,
},
["[DNT]Battle Shout"] = {
1223752,
},
["[DNT]Thunder Clap"] = {
1223754,
},
["[DNT]Consecration"] = {
1223756,
1223757,
},
["[DNT]Refreshing Wave"] = {
1223806,
1223807,
},
["[DNT]Meteor Swarm"] = {
1223808,
1223809,
},
["[DNT]Metor Swarm"] = {
1223810,
},
["[DNT] Scrying Bunny Visual"] = {
1223811,
},
["[DNT] Highlight Scout Ping"] = {
1223812,
},
["[DNT] Torentia Fight Active"] = {
1223816,
},
["[DNT] Torentia Fight Area Trigger"] = {
1223818,
},
["Esca per Serpenti"] = {
1223820,
},
["[DNT] Celestial Barrage Cooldown"] = {
1223821,
1223825,
1223826,
1223827,
},
["Mortaio dell'Occhio"] = {
1223828,
1223829,
1223831,
1223834,
1223837,
1223841,
},
["Teleport to Eagle Temple [DNT]"] = {
1223836,
},
["Triplice Copia"] = {
1223847,
1296205,
},
["[DNT] Void Dissolve + Transform Invis Stalker - Slow"] = {
1223851,
},
["Sfida della Selva"] = {
1223856,
1225756,
1310224,
},
["[DNT] Terminas Trap - Screen Fade"] = {
1223860,
},
["Inside Cave [DNT]"] = {
1223864,
},
["[DNT] Radiant Missiles"] = {
1223865,
},
["[Do not use]Whip of the Soul"] = {
1223866,
1223868,
1223979,
1223980,
1223983,
},
["[DNT] Radiant Missiles - Impact"] = {
1223867,
},
["[DNT] Creature - OnDeath T0"] = {
1223869,
},
["[DNT] Creature - Spawn Visual"] = {
1223871,
1226055,
1242430,
1243513,
1244281,
1247281,
1294635,
1294636,
1294675,
1302358,
},
["[DNT] Player Vehicle Aura - Crystals"] = {
1223873,
},
["[DNT] Cancel Vehicle Aura - Via Interact"] = {
1223876,
},
["[DNT] Crystal Cover Spell"] = {
1223877,
},
["Simbolo di Azeroth"] = {
1223878,
},
["Percezione Selvaggia"] = {
1223879,
1225704,
},
["Raffica dell'Occhio"] = {
1223880,
1223881,
1223882,
1223883,
1223885,
1245616,
},
["Estrazione dello Spirito"] = {
1223884,
},
["Tomo Benedetto dell'Abate"] = {
1223886,
1223887,
},
["[DNT] Quest - Push Quest/Scenario"] = {
1223895,
1242697,
1242874,
1243537,
},
["Abilità"] = {
1223896,
1241417,
},
["Tomo Benedetto dello Zelota"] = {
1223898,
1223899,
},
["[DNT] Rumble Precast"] = {
1223900,
},
["Tomo Benedetto del Crociato"] = {
1223901,
1223902,
},
["Tomo Benedetto del Chierico"] = {
1223903,
1223904,
},
["[DNT] Creature - OnDeath T3"] = {
1223912,
},
["Vietato Sprecare"] = {
1223918,
},
["Q09a - Summon Nagrand Snake [DNT]"] = {
1223922,
},
["[DNT] Summon Crystal - Vehicle Rider"] = {
1223926,
1223959,
1223960,
},
["Mano della Luce"] = {
1223935,
},
["Trasporto Residui Radiosi"] = {
1223938,
},
["Canalizzazione Vita"] = {
1223940,
1225832,
},
["Cosmetic Aura: Necromancy [DNT]"] = {
1223941,
},
["Banchetto di Fase"] = {
1223942,
1223943,
1223944,
1223949,
1223970,
1224009,
},
["Vita Canalizzata"] = {
1223945,
1224570,
},
["Evento Ripetibile - Compari Ignobili - Opzione Vinnie - Famoso"] = {
1223947,
},
["Channel: Show-Off (Necromancy) [DNT]"] = {
1223951,
},
["Devoto"] = {
1223952,
},
["[DNT] The Apothecary Area Trigger Visuals"] = {
1223956,
},
["Puntura Cosmica"] = {
1223957,
1223958,
1223961,
1283904,
1283913,
1284954,
1284958,
},
["[DNT] Crystal Catch"] = {
1223962,
},
["Rilascio Residui Radiosi"] = {
1223964,
},
["[DNT] RESET - Quests/Auras"] = {
1223966,
1242885,
1243539,
},
["Aggregazione d'Essenza"] = {
1223967,
},
["Acqua sul Serpente Inaridito"] = {
1223969,
},
["Innaffiato"] = {
1223971,
},
["Q09a/b - Quest Accept Conversation [DNT]"] = {
1223972,
},
["Acrimonia"] = {
1223976,
},
["Evento Ripetibile - Compari Ignobili - Potenziamento - Bomballegra - Quasi Famoso"] = {
1223977,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Rocket Fly By"] = {
1223985,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Rocket Fly By"] = {
1223986,
},
["[DNT] Guano Carry"] = {
1223991,
},
["Fuori Tempo"] = {
1223994,
1245304,
1247003,
},
["[DNT] Force Teleport"] = {
1223996,
1227928,
1246472,
},
["[DNT] Force Hearthstone"] = {
1223998,
},
["Evento Ripetibile - Compari Ignobili - Opzione Vinnie - Cari compari"] = {
1224008,
},
["Dardo Purificatore"] = {
1224018,
1241680,
1242130,
1251721,
},
["[DNT]Spawn H loop 4"] = {
1224022,
},
["Evento Ripetibile - Compari Ignobili - Opzione Vinnie- Cari compari, Sfavorito"] = {
1224023,
},
["Sferzata Mistica"] = {
1224025,
1224026,
1237607,
1237629,
1241100,
1245493,
1248464,
},
["Q10 - Kill Credit with Label to Player Only [DNT]"] = {
1224027,
},
["Set: Piastre del Razziascarti"] = {
1224030,
},
["Advert (DNT)"] = {
1224031,
1282577,
},
["Set: Armamenti della Genia Esplosiva"] = {
1224035,
},
["Set: Dotazione Nitrorivestita"] = {
1224038,
},
["Set: Imbracatura a Iniezione Nociva"] = {
1224040,
},
["Arsenale: Armamenti di Cavafonda"] = {
1224041,
},
["[Do not use]Mega Soul Eruption"] = {
1224042,
1224044,
},
["Innaffiatoio Magico"] = {
1224045,
},
["Innaffiatura Magica"] = {
1224047,
1303849,
},
["Sfioramana delle Scorribande"] = {
1224048,
},
["Disattivazione Console"] = {
1224049,
},
["Sabotaggio Condensatore"] = {
1224052,
},
["Vuoto Sovraccaricato"] = {
1224054,
1224056,
1224072,
1224073,
1224081,
1224099,
1225390,
1225411,
1225413,
1225418,
1225434,
1225436,
1283252,
1283258,
1283265,
1283323,
1283325,
1283326,
},
["Battleline Cosmetic"] = {
1224057,
},
["[DNT] Start Events"] = {
1224059,
},
["[DNT] Creature - OnDeath T2"] = {
1224060,
1229248,
1234353,
1241103,
1241104,
1241105,
},
["Rinvigorimento Radioso"] = {
1224063,
},
["Glifo - Strige"] = {
1224066,
1234336,
1234337,
1234338,
},
["BFA Timewalking Marker"] = {
1224077,
1224084,
},
["Set: Collezione Distorta dallo Sha di Triplo Malto"] = {
1224080,
},
["Evento Ripetibile - Compari Ignobili - Progresso Impresa - Connessioni"] = {
1224085,
},
["Secrezioni di Vuoto"] = {
1224088,
1224095,
1224100,
1224104,
1253851,
},
["(DNT) Ride M'arla"] = {
1224091,
1224092,
},
["Dissoluzione Camuffamenti"] = {
1224106,
},
["Muro Vicino"] = {
1224109,
},
["Lane Visual A"] = {
1224117,
},
["Carbone Conficcato"] = {
1224119,
},
["Evento Ripetibile - Compari Ignobili - Oggetto - Dono Connessioni"] = {
1224121,
},
["Stretta Astrale"] = {
1224129,
1224299,
1224337,
1224406,
},
["[DNT] Normal Slash One"] = {
1224130,
},
["[DNT] Normal Slash Two"] = {
1224134,
},
["[DNT] Spawn Check"] = {
1224135,
},
["[DNT] Normal Slash Three"] = {
1224281,
},
["Aeronave Eterea: Ali 1 - Recipiente"] = {
1224293,
},
["Aeronave Eterea: Retro 1 - Propulsori Energetici"] = {
1224294,
},
["Aeronave Eterea: Muso 1 - Emettitore"] = {
1224295,
},
["[DNT] Target Num"] = {
1224297,
},
["Aeronave Eterea: Cima 1 - Quadraliante"] = {
1224298,
},
["Q11a - Quest Interaction Teleport Visual - Comfy Snake Bed [DNT]"] = {
1224308,
},
["Prestazioni Speciali"] = {
1224309,
},
["Q11a - Quest Interaction Teleport Visual - Extra Cushiony Moss [DNT]"] = {
1224310,
},
["Q11a - Quest Interaction Teleport Visual - Cozy Heat Lamp [DNT]"] = {
1224311,
},
["Intrattenuto"] = {
1224312,
},
["[DNT] Dungeon Complete"] = {
1224318,
},
["Aeronave Eterea: Colore Corpo 1 - Vuoto"] = {
1224319,
},
["Racconti di Coraggio"] = {
1224321,
},
["Q11a - Ready to Turn In Flavor Event 01 [DNT]"] = {
1224325,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Ember [DNT]"] = {
1224327,
},
["Cote Rifulgente"] = {
1224328,
1224331,
1230758,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Scarlet [DNT]"] = {
1224329,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Madame Noodles [DNT]"] = {
1224330,
},
["Pietra da Contrappeso Rifulgente"] = {
1224332,
1224333,
1230759,
},
["Pietra Tagliente Rifulgente"] = {
1224334,
1224335,
1230760,
},
["Martello per Riparazioni Rifulgente"] = {
1224338,
1230764,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Indigo [DNT]"] = {
1224339,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Slim [DNT]"] = {
1224340,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Mister Snuggles [DNT]"] = {
1224341,
},
["[DNT] Ping Lock Bunny"] = {
1224344,
},
["[DNT] Fishing Rod"] = {
1224348,
},
["Pacificazione Serpenti Agitati"] = {
1224356,
},
["[DNT] Keep Talking"] = {
1224359,
},
["[DNT] Outfitter Currency"] = {
1224364,
},
["Q11b - Soothed Snake Clone Name Change [DNT]"] = {
1224365,
},
["[DNT] Keep Sitting"] = {
1224370,
1224999,
},
["Q11a/b - Quest Accept Conversation [DNT]"] = {
1224374,
},
["[DNT] Phase Transition Cosmetic"] = {
1224380,
},
["[DNT] Carry Water Bucket"] = {
1224381,
},
["[DNT] Acherus: Fade to Black"] = {
1224382,
1224383,
},
["Geniere Sovraccarico"] = {
1224386,
},
["Geniere Elettrico"] = {
1224387,
1225325,
1240361,
},
["[DNT] Arator's Shield"] = {
1224388,
},
["Varco del Vuoto"] = {
1224394,
1224395,
1224538,
1226313,
1226324,
1283270,
1283275,
1283328,
1283329,
},
["Cosmetico - Paracadute"] = {
1224396,
1224397,
1224398,
},
["Spruzzo Pirotecnico"] = {
1224399,
1224450,
},
["Instabilità Dimensionale"] = {
1224409,
1226326,
},
["Ancoraggio alla Realtà"] = {
1224413,
1224417,
1225521,
1225522,
},
["Chiamata a Cena"] = {
1224416,
},
["0.0 - Onboarding Training Spell - Spell Visuals - Book in hand (DAS)"] = {
1224418,
},
["Civile Soccorso"] = {
1224423,
},
["Ripulitura Macerie"] = {
1224424,
1224425,
1224426,
},
["Lancio Bomba Gravitazionale"] = {
1224433,
},
["[DNT] Burrow - Combat Leave Leash"] = {
1224435,
1224436,
1224437,
1224438,
},
["[DNT] Lightning Torrent Precast Area Trigger Visual"] = {
1224439,
},
["Cliente di Lunargenta"] = {
1224441,
1224442,
},
["Bar"] = {
1224448,
1224461,
},
["Taglio della Lama Maledetta"] = {
1224456,
},
["Scossa Sismica dell'Ombra"] = {
1224457,
1228149,
},
["Egida del Camminatore dell'Ombra"] = {
1224459,
1227803,
1227810,
},
["[Do not use]Void Corrosion"] = {
1224460,
},
["[Do not use]Soul Punch"] = {
1224462,
},
["Uno dei Devoti"] = {
1224463,
1234211,
1234212,
},
["[Do not use]Fragile Void Orb"] = {
1224466,
1224467,
1225243,
1225265,
1226250,
1226364,
},
["[Do not use]Abyssal Detonation"] = {
1224472,
1224474,
1224476,
1227149,
1227157,
1237110,
},
["Evocazione: Civile Soccorso"] = {
1224473,
1224485,
1224487,
},
["Evocazione: Cittadino Spaventato"] = {
1224475,
1224484,
1224486,
},
["[Do not use]Last Devotion"] = {
1224477,
},
["Ispirazione Radiosa"] = {
1224480,
},
["Evocazione: Civile Spaventato"] = {
1224488,
},
["Evocazione: Cittadino Salvato"] = {
1224489,
},
["Evento Ripetibile - Compari Ignobili - Paracadutismo"] = {
1224491,
},
["Evento Ripetibile - Compari Ignobili - Paracadutismo, Lancio"] = {
1224493,
},
["Paracadutismo"] = {
1224495,
},
["[DNT] Create AreaTrigger"] = {
1224496,
1224535,
},
["[DNT] Spawn Spell"] = {
1224500,
1253575,
1285034,
1285036,
1286957,
1289580,
1289664,
1290451,
1295165,
1295343,
1295866,
1316946,
1319721,
},
["[DNT] Hold the Line"] = {
1224501,
1254172,
},
["[DNT] Crystal Credit Spell"] = {
1224506,
},
["Evento Ripetibile - Compari Ignobili - Paracadutismo, Atterraggio"] = {
1224508,
},
["Toy Return Limiter [DNT]"] = {
1224509,
1227967,
},
["Toy Return Jump [DNT]"] = {
1224512,
},
["Lightbloom VFX [TEMP]"] = {
1224517,
1224524,
},
["Lightbloom VFX [DNT]"] = {
1224521,
1224525,
},
["[DNT] Name and Melee Weapon Override: Ferocious Pitfighter"] = {
1224531,
},
["Dominio di Terminas"] = {
1224533,
},
["Maschera Senza Volto della Vendetta"] = {
1224534,
1224537,
1224539,
},
["[DNT] Corrupted Crystal Credit - Destroy Crystal"] = {
1224536,
},
["[DNT] Phase Transition - Pt 03e - Conversation Event"] = {
1224543,
},
["Risonanza del Vuoto"] = {
1224544,
1242018,
1242021,
},
["Banchetto di Zecche"] = {
1224546,
1224558,
1224957,
},
["[DNT] Start Scene - DSU"] = {
1224547,
},
["[DNT] Start Scene - LBR"] = {
1224552,
},
["[DNT] Kill Credit: Portal Opened"] = {
1224554,
},
["[DNT] Kill Credit: Dungeon"] = {
1224555,
},
["Radici Putrescenti di Fioritura di Luce"] = {
1224562,
},
["Cosmetico"] = {
1224564,
1224566,
1290719,
},
["Tictoc l'Orocker Spaniel"] = {
1224569,
},
["[DNT] Conversation: The Dragon Isles Awaits"] = {
1224573,
},
["[DNT] Deadly Lunge"] = {
1224582,
1224601,
},
["Blocco Fasico"] = {
1224584,
1242978,
},
["Kill Credit Rescue"] = {
1224587,
},
["Cosmetico - Lettura Libro"] = {
1224600,
},
["Strangolamento della Luce"] = {
1224603,
},
["[DNT] Grigliata"] = {
1224606,
},
["Occhiali da Custode Decorativi"] = {
1224642,
},
["[DNT] Housing - On or Near Road"] = {
1224654,
},
["[DNT]9.0 Dungeon - Theater of Pain - Lich Boss - Door Visual - ML"] = {
1224655,
},
["Assalto degli Zergling"] = {
1224657,
1224666,
1224667,
},
["[DNT] Void Power T1 Stacker"] = {
1224683,
},
["[DNT] Void Power T0 Stacker"] = {
1224684,
},
["[DNT] Apply Void Power Tracking Buff - T1"] = {
1224685,
},
["<DNT> Summon"] = {
1224688,
1245887,
},
["[DNT] Refill Water Bucket"] = {
1224689,
},
["[DNT] Pour Water Bucket"] = {
1224691,
},
["Evocazione: Dragofalco del Pozzo Solare"] = {
1224696,
1224705,
},
["Riserva di Fiato"] = {
1224700,
1271613,
1271614,
1271615,
1271620,
1289396,
},
["Annullamento Aura Veicolo"] = {
1224709,
},
["[DNT] Carry Slop Bucket"] = {
1224710,
},
["[DNT] Carry Empty Water Bucket"] = {
1224711,
},
["Ombreggiatura del Vuoto"] = {
1224714,
1224717,
1236880,
1236881,
1245735,
1245736,
1253824,
1264285,
1264466,
1287728,
1304213,
},
["Impostazione Salute 10%"] = {
1224715,
},
["Frantumazione Epurante"] = {
1224719,
1224733,
},
["Frantumazione del Muro"] = {
1224720,
},
["[DNT] Tanner"] = {
1224725,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium"] = {
1224728,
},
["[DNT] Pour Slop Bucket"] = {
1224729,
},
["[DNT] Refill Slop Bucket"] = {
1224730,
},
["Decreto: Vincolato dal Giuramento"] = {
1224731,
1224734,
},
["Nucleo Protetto"] = {
1224736,
1224749,
1231234,
},
["Vincolato dal Giuramento"] = {
1224737,
1239997,
},
["Semina del Seme Resiliente Luminoso"] = {
1224738,
},
["[DNT] Fishkeeping"] = {
1224739,
},
["Dragofalco del Pozzo Solare"] = {
1224751,
},
["Semina del Seme Resiliente Primordiale"] = {
1224758,
},
["Semina del Seme Resiliente Selvaggio"] = {
1224759,
},
["Raffiche Arcane"] = {
1224762,
1224763,
1224765,
},
["Spergiuratore"] = {
1224764,
},
["Servo del Re"] = {
1224767,
1249240,
1252449,
},
["Evocazione: Buco del Vuoto"] = {
1224768,
1224772,
},
["[DNT] Holding Pitchfork"] = {
1224769,
1224770,
},
["Pesca nel Buco del Vuoto"] = {
1224771,
},
["Vortice Oceanico"] = {
1224773,
1303632,
},
["Luce Spiraleggiante"] = {
1224774,
1224821,
},
["Collana del Devoto"] = {
1224775,
},
["Regola del Soggiogamento"] = {
1224776,
},
["[DNT] Berserker Collar"] = {
1224779,
},
["Evocazione: Segnale Clone"] = {
1224786,
},
["Conquista"] = {
1224787,
1224791,
1224794,
1224795,
1232503,
1233491,
1247142,
1247150,
},
["Sorveglianza del Re del Nexus"] = {
1224792,
1234816,
1234819,
1234948,
1250899,
},
["Sussurri del Destino"] = {
1224793,
1224799,
1224808,
1224811,
1224813,
1224823,
1225215,
1228379,
1228480,
1236913,
1237187,
1240879,
1249985,
},
["Ordinazione Presa"] = {
1224805,
},
["Maintain Summon - Lor'themar [DNT] NOT USED"] = {
1224817,
},
["Maintain Summon - Lor'themar [DNT]"] = {
1224818,
1224819,
},
["Approvazione di Faol"] = {
1224826,
1228382,
1284956,
1291029,
},
["Frammento Toccato dal Vuoto"] = {
1224856,
1224916,
1224917,
1224918,
},
["Crystallized[NOT USED]"] = {
1224861,
},
["Recensione a Cinque Stelle!"] = {
1224863,
},
["Vincolato al Destino"] = {
1224865,
1225003,
1228380,
1245141,
},
["Immagini Frattali"] = {
1224867,
1225099,
1227760,
},
["Schegge del Destino"] = {
1224868,
1237184,
},
["[DNT] Q01 - Stay Awhile RP Chat Bubble"] = {
1224869,
},
["Sigillo dello Spezzanime"] = {
1224870,
1225149,
1225151,
},
["Carry Wood VFX [TEMP]"] = {
1224871,
1224873,
},
["Morte Apparente Permanente (Stordimento, Non Tracciabile, Immune, WADead06)"] = {
1224872,
},
["Phase Diving Puzzle - Start"] = {
1224875,
},
["Erbe Lucefuse"] = {
1224877,
},
["Erbe Primordiali"] = {
1224878,
},
["Erbe Selvagge"] = {
1224879,
},
["Erbe del Vuoto"] = {
1224880,
},
["Argentemo Lucefuso"] = {
1224882,
},
["Bocciolo Tranquillo Lucefuso"] = {
1224883,
},
["Giglio di Mana Lucefuso"] = {
1224884,
},
["Azeradice Lucefusa"] = {
1224885,
},
["Rovosangue Lucefuso"] = {
1224886,
},
["Argentemo Primordiale"] = {
1224887,
},
["Bocciolo Tranquillo Primordiale"] = {
1224888,
},
["Giglio di Mana Primordiale"] = {
1224889,
},
["Azeradice Primordiale"] = {
1224890,
},
["Rovosangue Primordiale"] = {
1224891,
},
["Argentemo Selvaggio"] = {
1224892,
},
["Bocciolo Tranquillo Selvaggio"] = {
1224893,
},
["Giglio di Mana Selvaggio"] = {
1224894,
},
["Azeradice Selvaggia"] = {
1224895,
},
["Rovosangue Selvaggio"] = {
1224896,
},
["Argentemo Vincolato dal Vuoto"] = {
1224897,
},
["Bocciolo Tranquillo Vincolato dal Vuoto"] = {
1224898,
},
["Giglio di Mana Vincolato dal Vuoto"] = {
1224899,
},
["Azeradice Vincolata dal Vuoto"] = {
1224900,
},
["Rovosangue Vincolato dal Vuoto"] = {
1224901,
},
["Ricettacolo del Ministro di Arathor"] = {
1224902,
},
["Zona di Soppressione"] = {
1224903,
1224992,
1225015,
1250098,
1250105,
},
["Invocazione del Giuramento"] = {
1224906,
},
["Chopping Wood VFX [TEMP]"] = {
1224908,
1224909,
},
["Carry Crate [DNT]"] = {
1224912,
1253477,
},
["Arco di Mana"] = {
1224913,
1224977,
1224980,
1225106,
1249800,
1249801,
1249803,
1249806,
},
["Sharpen Weapon [DNT]"] = {
1224914,
},
["[DNT] Umbric Struggling"] = {
1224954,
},
["[DNT] Torentia Wounded"] = {
1224955,
},
["[DNT] Carry Guts Bucket"] = {
1224956,
},
["[DNT] Carry Empty Bucket"] = {
1224958,
},
["[DNT] Severum Key Consume Override"] = {
1224966,
},
["Volo Cosmico"] = {
1224969,
1224971,
1224975,
},
["Caffè Stravagante"] = {
1224976,
},
["Q11a - Quest Interaction Teleport Visual - Fragrant Dreaming Glory [DNT]"] = {
1224997,
},
["Ordine al Draco"] = {
1225009,
},
["Ordine: Decapitazione"] = {
1225010,
1234904,
},
["Schegge Eteree"] = {
1225011,
1225028,
1225054,
1225078,
1225107,
1270352,
},
["Ordine: Assedio"] = {
1225016,
},
["Eroismi Sollevanti"] = {
1225018,
},
["[DNT] Severum's Hunger"] = {
1225019,
1225021,
},
["Lampo Epurante"] = {
1225025,
},
["Tributo"] = {
1225027,
1225035,
1225036,
1225037,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Exit"] = {
1225029,
},
["[DNT] Root Spell"] = {
1225071,
},
["Runa Inferiore della Devastazione del Crepuscolo"] = {
1225074,
},
["[DNT] Feign Death"] = {
1225075,
1304089,
1308028,
},
["Portale: Oasi"] = {
1225104,
},
["DNT  Podium Vehicle Rec"] = {
1225111,
},
["Scossa Energizzante"] = {
1225113,
1225125,
},
["Mina di Stasi"] = {
1225116,
1225136,
1225142,
},
["Guardian: Arator (DNT)"] = {
1225122,
1226344,
},
["Arator"] = {
1225123,
1226345,
},
["Estratto Malefico"] = {
1225126,
1226727,
1226728,
1226729,
1227578,
1227584,
1227585,
},
["Sovraccarico Erbe Lucefuse"] = {
1225128,
},
["[DNT] Exit Vehicle - Voluntary"] = {
1225129,
},
["[DNT] Exit Vehicle"] = {
1225134,
1253610,
},
["Sovraccarico Erba Primordiale"] = {
1225137,
},
["Getto Curativo"] = {
1225138,
},
["Sovraccarico Erba Vincolata dal Vuoto"] = {
1225144,
},
["Sovraccarico Erba Selvaggia"] = {
1225150,
},
["Salto sulla Fiala"] = {
1225152,
},
["[DNT] AreaTrigger"] = {
1225158,
1285141,
1285471,
1294523,
1295979,
},
["[DNT] Vehicle Ejected AreaTrigger Check"] = {
1225161,
},
["Pugnale Cerimoniale"] = {
1225162,
1225174,
1225175,
1225179,
},
["Scarica Anomala"] = {
1225163,
1225166,
1225167,
1225172,
},
["Repeatable Event - Dastardly Duos - Podium - bunny"] = {
1225165,
},
["[DNT] Res Spell"] = {
1225178,
},
["Freccia Gialla Media"] = {
1225181,
},
["Coda di Fenice Thalassiana"] = {
1225182,
},
["Fondazione 6 Ripetibile Completata"] = {
1225188,
},
["Fondazione 2 Ripetibile Completata"] = {
1225189,
},
["Fondazione 3 Ripetibile Completata"] = {
1225190,
},
["Fondazione 4 Ripetibile Completata"] = {
1225191,
},
["Fondazione 1 Ripetibile Completata"] = {
1225192,
},
["Ondata di Silenzio"] = {
1225193,
1225201,
1225205,
1244569,
1244570,
1296594,
},
["Fondazione 5 Ripetibile Completata"] = {
1225194,
},
["[DNT] Heal Injured Arathi"] = {
1225195,
},
["Fondazione 7 Ripetibile Completata"] = {
1225197,
},
["Anima Espulsa"] = {
1225199,
1242304,
},
["[DNT] Player AreaTrigger"] = {
1225202,
},
["Terrore dell'Ignoto"] = {
1225218,
1225221,
1225226,
1225308,
1235815,
1239691,
},
["Scarico di Mana"] = {
1225219,
},
["Cancello Fase 3"] = {
1225224,
},
["Prey [DNT]"] = {
1225229,
1229225,
1231697,
},
["Estratto sulle Evocazioni Oscure"] = {
1225232,
},
["Estratto sui Rituali Sacrificali"] = {
1225233,
1227565,
},
["Estratto sulla Morte Profetica"] = {
1225234,
1227551,
},
["Tenuta Feroce di Fiammafredda"] = {
1225236,
},
["Completo di Smeraldo della Lava"] = {
1225238,
},
["Tenuta da Battaglia della Lava"] = {
1225239,
},
["Completo di Citrino della Lava"] = {
1225242,
},
["Pescedragone"] = {
1225244,
},
["Brulicatore dei Sin'dorei"] = {
1225245,
1225259,
},
["Cacciatrice del Sangue"] = {
1225246,
1225274,
},
["Tetra Corrotta"] = {
1225247,
1225280,
},
["Pesce del Pozzo Solare"] = {
1225248,
1225278,
},
["Loa della Fortuna"] = {
1225249,
1225284,
},
["Cernia Cava"] = {
1225250,
1225267,
},
["Lumipinna Tenero"] = {
1225251,
1225281,
},
["Saggiola della Distorsione"] = {
1225252,
1225279,
1235207,
1235208,
1235210,
},
["Luccio Peldifungo"] = {
1225253,
1225276,
},
["Pescevuoto del Nulla"] = {
1225254,
1225268,
},
["Pesce Scorpione Luccicante"] = {
1225255,
1225272,
},
["Guizzapalla"] = {
1225256,
},
["Pescecanto Ripristinato"] = {
1225257,
1225277,
},
["Polpo Minaccioso"] = {
1225258,
1225273,
},
["Sanguinerola Fiorcoda"] = {
1225260,
1225266,
},
["Sirenaurea"] = {
1225261,
1225271,
},
["Bavosa Sanguinaria"] = {
1225262,
1225275,
},
["Pescelince"] = {
1225263,
1225270,
},
["Trota di Cantoeterno"] = {
1225264,
1225283,
},
["Granchio Radicale"] = {
1225269,
},
["Pescedragone Arcano"] = {
1225282,
},
["Fishing Journal - Looted - Learn - Entry"] = {
1225292,
},
["Cliente Fedele"] = {
1225298,
1225299,
1225300,
},
["Cibo Celere"] = {
1225301,
1225543,
},
["[DNT] Challenge Torentia Area Trigger"] = {
1225302,
},
["Balzo Cosmico"] = {
1225305,
},
["Respinta della Carica di Vuoto"] = {
1225307,
},
["Anomalia Stabile"] = {
1225309,
1225569,
},
["Entropic Consumption NOT USED"] = {
1225311,
},
["Accumulo di Brama del Vuoto"] = {
1225312,
},
["Frantumazione Galattica"] = {
1225315,
1225316,
1225317,
1225319,
1225321,
1225331,
1225631,
1226601,
1226602,
1226640,
1226647,
1226648,
1234817,
1234824,
1234896,
1248128,
1248132,
1248210,
},
["Instabilità Rinforzata"] = {
1225318,
},
["[DNT] Webbed State"] = {
1225320,
},
["Boschi di Cantoeterno"] = {
1225322,
},
["[DNT] Remove Web"] = {
1225324,
},
["Zul'aman"] = {
1225335,
},
["Harandar"] = {
1225337,
},
["Rame Rifulgente"] = {
1225343,
},
["Protezione di Arator"] = {
1225346,
1225401,
1225403,
1225446,
1231211,
1238155,
1260770,
},
["Stagno Ombrale"] = {
1225347,
},
["Argento Brillante"] = {
1225348,
},
["Rame Rifulgente Ricco"] = {
1225349,
},
["Vena di Rame Rifulgente"] = {
1225350,
},
["Rame Rifulgente Lucefuso"] = {
1225351,
},
["Rame Rifulgente Vincolato dal Vuoto"] = {
1225352,
},
["Rame Rifulgente Selvaggio"] = {
1225353,
},
["Rame Rifulgente Primordiale"] = {
1225354,
},
["Argento Brillante Ricco"] = {
1225355,
},
["[DNT] Beam Finished"] = {
1225356,
},
["Vena d'Argento Brillante"] = {
1225357,
},
["Argento Brillante Lucefuso"] = {
1225359,
},
["Argento Brillante Primordiale"] = {
1225361,
},
["Argento Brillante Vincolato dal Vuoto"] = {
1225362,
},
["Argento Brillante Selvaggio"] = {
1225363,
},
["Stagno Ombrale Ricco"] = {
1225365,
},
["Vena di Stagno Ombrale"] = {
1225366,
},
["Stagno Ombrale Lucefuso"] = {
1225367,
},
["Stagno Ombrale Selvaggio"] = {
1225368,
},
["Stagno Ombrale Primordiale"] = {
1225369,
},
["Stagno Ombrale Vincolato dal Vuoto"] = {
1225370,
},
["Ragnatela Afferrante"] = {
1225375,
},
["Proiezione del Gettaombre"] = {
1225380,
},
["Presidio di Arator"] = {
1225383,
},
["Aura Attivazione Arator"] = {
1225384,
},
["In Riparazione"] = {
1225386,
},
["[DNT] Kill Arena Combatant"] = {
1225388,
},
["Exploit Area Trigger Damage"] = {
1225391,
},
["Sovraccarico Deposito Infuso"] = {
1225392,
},
["Scelta Zona"] = {
1225400,
},
["Riscatto del Destino"] = {
1225404,
1225440,
1225450,
1226848,
},
["Distorsione di Fase"] = {
1225406,
1225408,
1225496,
1227884,
1228246,
1228251,
1228252,
1230338,
1232328,
1232524,
1232527,
1232528,
1232680,
1235068,
1242219,
1242221,
1242226,
1242374,
1242375,
1242377,
1242401,
1244116,
1247214,
1247601,
1250559,
1251629,
1251834,
1262124,
1278246,
},
["Egida del Destino"] = {
1225407,
1229040,
},
["Cancel Stun [DNT]"] = {
1225410,
},
["Follow Trail 01 (DNT)"] = {
1225421,
},
["Cancel Scene 01 (DNT)"] = {
1225422,
1305203,
1310619,
},
["Prey Trail [DNT]"] = {
1225424,
1289353,
},
["Guardian: Orweyna (DNT)"] = {
1225426,
1225608,
},
["Orweyna"] = {
1225427,
1225606,
1226320,
},
["Start Q08 (DNT)"] = {
1225431,
},
["Cancel Guardian (DNT)"] = {
1225432,
1225609,
1294104,
},
["Abandon Q08 (DNT)"] = {
1225433,
},
["Boss Skirt Knockback Visual"] = {
1225437,
},
["Respinta Gonna del Boss"] = {
1225441,
},
["RP Chat Bubble on Alleria [DNT]"] = {
1225463,
},
["Fuoco Sacro Ardente"] = {
1225466,
1265839,
},
["[DNT] Create Note"] = {
1225480,
},
["[DNT] Summon Rats"] = {
1225507,
1227134,
},
["Apertura Statuto del Vicinato"] = {
1225512,
},
["Cosmetic - Sleep"] = {
1225513,
},
["Interazione (Evocazione: Zampalesta Sellato)"] = {
1225514,
},
["[DNT] Gallagio Loyalty Rewards Renown Unlock"] = {
1225515,
},
["Esperimento Sconsiderato"] = {
1225518,
},
["Pozze di Sangue Nero"] = {
1225520,
},
["<DNT> Mark Optionals Complete"] = {
1225528,
},
["<DNT> Wrong Choice"] = {
1225531,
},
["[DNT] Cosmetic Fire Ghost"] = {
1225532,
1268812,
},
["Misericordia della Luce"] = {
1225535,
},
["<DNT> Take Increased Damage from Caster"] = {
1225539,
},
["Totem Logorante di Nalorakk"] = {
1225541,
},
["Furia di Nalorakk"] = {
1225545,
},
["Aiuto dei Loa"] = {
1225549,
1226000,
1226011,
},
["[DNT] TLS: Betrayal"] = {
1225552,
},
["[DNT] TLS: Betrayal - Delay"] = {
1225553,
},
["Riscossione Vincite"] = {
1225559,
},
["Ape Botanica sulla Testa"] = {
1225564,
},
["Vuoto Reciso"] = {
1225570,
},
["[DNT] Empower Arator Visual"] = {
1225571,
},
["Cammino della Visione"] = {
1225572,
1233096,
1233432,
1233433,
1242263,
1246035,
1246089,
1246139,
1248617,
1251530,
1251777,
1264436,
1264438,
1264606,
1280882,
},
["Dono di Aln'hara"] = {
1225578,
1225579,
1225580,
1225664,
1238438,
1238445,
},
["Richiamo dell'Anima"] = {
1225582,
1235213,
},
["Immagine Corporea"] = {
1225585,
1264625,
},
["Cast After Teleport Broker VFX [DNT]"] = {
1225588,
},
["Indicatore Colonna A"] = {
1225594,
},
["11.2 Renown - Delves - Purchasable Rare Delve Key - 1"] = {
1225596,
},
["11.2 Renown - Delves - Purchaseable Rare Delve Key - 2"] = {
1225597,
},
["Pescatore dell'Abisso"] = {
1225598,
1253064,
1256189,
1281946,
1294525,
1294534,
},
["Sparizione Corpo"] = {
1225599,
1233095,
1264612,
},
["Maintain Summon - Arator [DNT]"] = {
1225602,
1225604,
1227112,
1254253,
1254254,
},
["Riserva di Fiato - Perdita Passiva"] = {
1225603,
},
["Corruzione della Fioritura di Luce"] = {
1225605,
},
["Riserva di Fiato - 0%"] = {
1225610,
},
["[DNT] Slash Combo One - Range Check"] = {
1225612,
},
["Raggio di Scarico"] = {
1225613,
1225617,
1225627,
1225630,
1225639,
1225657,
1225698,
1233186,
},
["Diver - CANCEL ALL"] = {
1225614,
},
["Convergenza del Fuoco dell'Anima"] = {
1225616,
1225623,
1225624,
1225626,
1225629,
1235120,
1249065,
1249068,
},
["Mondo nel Crepuscolo"] = {
1225634,
1249203,
1249213,
1249216,
1249217,
1249234,
1249235,
},
["Visuale Pira"] = {
1225637,
1225661,
1225746,
1225747,
1225749,
},
["Oscurità Sovrana"] = {
1225642,
},
["Pronto alla Rissa"] = {
1225643,
1225653,
},
["Spuntoni del Crepuscolo"] = {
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
1251213,
1263130,
1263131,
1263136,
1263148,
1263149,
},
["Proibizione"] = {
1225675,
},
["Radiceo"] = {
1225678,
},
["[DNT] Area - Eversong Woods - Summon Orweyna"] = {
1225680,
},
["Viticci Primordiali"] = {
1225681,
},
["Indicatore Colonna B"] = {
1225682,
},
["Active A1 [DNT]"] = {
1225683,
},
["[DNT]Savage Mauling"] = {
1225685,
},
["Indicatore Colonna C"] = {
1225686,
},
["Indicatore Colonna D"] = {
1225687,
},
["Indicatore Colonna E"] = {
1225688,
},
["Indicatore Colonna F"] = {
1225689,
},
["Active A2 [DNT]"] = {
1225691,
},
["Cancel Everything and Active Puzzle Auras [DNT]"] = {
1225697,
1291175,
},
["[DNT] BOSS 01 Aura"] = {
1225703,
1301815,
},
["Kill Credit - Match A [DNT]"] = {
1225705,
1225706,
},
["Active B1 [DNT]"] = {
1225708,
},
["Active B2 [DNT]"] = {
1225709,
},
["Kill Credit - Match B [DNT]"] = {
1225710,
1225711,
},
["Active C1 [DNT]"] = {
1225713,
},
["Active D1 [DNT]"] = {
1225714,
},
["Send Event and Clean Up [DNT]"] = {
1225715,
1225727,
1225729,
1225730,
1225733,
1225801,
1225803,
1225805,
},
["[DNT] Slash Combo Two  - Range Check"] = {
1225716,
1225717,
},
["Temporaneamente in Difficoltà"] = {
1225718,
},
["Kill Credit - Match C [DNT]"] = {
1225723,
1225731,
},
["Kill Credit - Match D [DNT]"] = {
1225724,
1225732,
},
["Active D2 [DNT]"] = {
1225725,
},
["Active C2 [DNT]"] = {
1225726,
},
["[DNT] Deer Sleep + Create Advert channel"] = {
1225735,
},
["[DNT] Carry Empty Slop Bucket"] = {
1225737,
},
["[DNT] Turtle Sleep + Create Advert channel"] = {
1225739,
},
["[DNT] Discharge"] = {
1225741,
},
["Inizio Immersione"] = {
1225742,
1225743,
1256208,
},
["Vincolati dal Vuoto"] = {
1225745,
1225786,
},
["Teletrasporto nell'Area di Gioco [prototipo]"] = {
1225748,
},
["Occhio Aperto di Sethraliss"] = {
1225750,
1310696,
1310700,
1310701,
},
["[DNT] Material Node - Spawn Visual"] = {
1225751,
1242445,
1242682,
1243515,
1252073,
},
["Motore: Limitatore di Velocità"] = {
1225753,
},
["[DNT] Player Close Ping"] = {
1225755,
},
["Scuoiatura - Sparizione Segnale"] = {
1225757,
},
["[DNT] Delete Neighborhood Charter"] = {
1225765,
},
["Evocazione: Chihuahua - Visualizzazione Set"] = {
1225768,
},
["Locus d'Ombra"] = {
1225793,
},
["[DNT] Random Void Beam Periodic"] = {
1225797,
},
["[DNT] Random Void Beam"] = {
1225798,
},
["Accessibility Vehicle [DNT]"] = {
1225800,
},
["Potere Sovrastante"] = {
1225802,
},
["Placeholder Scrolling Text RTC"] = {
1225804,
1294190,
},
["Aura del Ricordo"] = {
1225806,
1225807,
},
["Rimborso"] = {
1225809,
},
["Update Phase Shift and Update Interaction [DNT]"] = {
1225812,
},
["Potenziamento Occhio"] = {
1225813,
},
["Clue Missile [DNT]"] = {
1225814,
},
["Sovraccarico Depositi Primordiali"] = {
1225817,
},
["Sovraccarico Depositi Lucefusi"] = {
1225818,
},
["Sovraccarico Depositi Selvaggi"] = {
1225819,
},
["Sovraccarico Depositi Vincolati dal Vuoto"] = {
1225820,
},
["Kill Credit - puzzle solved [DNT]"] = {
1225824,
},
["Energia della Fioritura di Luce"] = {
1225830,
},
["[DNT] Stay A while - AVL Begin"] = {
1225833,
},
["Add Decor 669 To Storage"] = {
1225837,
},
["Add Decor 670 To Storage"] = {
1225838,
},
["Add Decor 671 To Storage"] = {
1225839,
},
["Add Decor 672 To Storage"] = {
1225840,
},
["Pozione dell'Invulnerabilità"] = {
1225843,
1296728,
1331903,
},
["Sensazione di Trascinamento"] = {
1225844,
},
["[DNT] Hologram Aura - Transform - Crypt Lord"] = {
1225847,
},
["[DNT] Hologram Aura - Transform - Evolved"] = {
1225849,
},
["[DNT] Hologram Aura - Transform - Thaed"] = {
1225850,
},
["[DNT] Hologram Aura - Transform - Mylton"] = {
1225851,
},
["[DNT] Scale Down"] = {
1225854,
},
["[DNT] Cover Spell - Object"] = {
1225861,
},
["[DNT] Cover Spell - Hologram"] = {
1225862,
},
["Create Conversation + Send Game Event [DNT]"] = {
1225868,
1227568,
1227623,
},
["[DNT] Phase Transition Darkness"] = {
1225872,
},
["Runa Superiore del Vuoto Riecheggiante"] = {
1225873,
},
["Camuffamento da Murloc Viola"] = {
1225877,
},
["[DNT] Hologram Aura - Transform - Crypt Lord - Despawn"] = {
1225882,
},
["Camuffamento da Volpe Rossa"] = {
1225884,
},
["[DNT] Hologram Aura - Transform - Evolved - Despawn"] = {
1225885,
},
["Camuffamento da Squalo Blu"] = {
1225888,
},
["[DNT] Hologram Aura - Transform - Shrink Despawn"] = {
1225890,
},
["[DNT] Hologram Aura - Transform - Shrink Despawn - Impact"] = {
1225891,
},
["[DNT] Phase Transition Meteor"] = {
1225893,
1225905,
},
["Sradicamento dei Deboli"] = {
1225895,
1277402,
},
["Scaglie Temprate dal Vuoto"] = {
1225897,
},
["Cuoio Temprato dal Vuoto"] = {
1225901,
},
["Pelle Temprata dal Vuoto"] = {
1225902,
},
["Rivestimento Temprato dal Vuoto"] = {
1225903,
},
["Pelle Temprata dal Vuoto Fine"] = {
1225908,
},
["[DNT] Challenge Mode"] = {
1225909,
1225910,
},
["[DNT] Cancel Challenge Mode"] = {
1225912,
1225913,
},
["[DNT] Give Challenge Mode Credit"] = {
1225915,
1225916,
},
["Tecnomanzia Arcana"] = {
1225918,
},
["[DNT] 12.0 Z4 - Local 01 - Matrean eats meat (DAS)"] = {
1225936,
},
["Batteria Vuota"] = {
1225937,
1225973,
},
["Diffusore della Fioritura di Luce"] = {
1225939,
},
["Diffusore Primordiale"] = {
1225940,
},
["Diffusore Selvaggio"] = {
1225941,
},
["Diffusore del Vuoto"] = {
1225942,
},
["Esca Maestosa di Cantoeterno"] = {
1225943,
1226226,
},
["Esca Maestosa di Zul'aman"] = {
1225944,
1226227,
},
["Esca Maestosa di Harandar"] = {
1225945,
1226228,
},
["Esca Maestosa della Tempesta del Vuoto"] = {
1225946,
1226229,
},
["Lancio Missione: Cantoeterno"] = {
1225947,
},
["Esca per Bestie Superba"] = {
1225948,
1226230,
},
["Ira Virtuosa"] = {
1225949,
1253060,
},
["Lancio Missione: Zul'aman"] = {
1225957,
},
["Lancio Missione: Harandar"] = {
1225958,
},
["[DNT] Kid Reading Map"] = {
1225959,
},
["Lancio Missione: Tempesta del Vuoto"] = {
1225963,
},
["Lancio Missione: Arator"] = {
1225964,
},
["Traslocatore Arcuante"] = {
1225966,
},
["Viscidume Vorace"] = {
1225974,
1252058,
1303526,
},
["[DNT] Teleport: Dalaran"] = {
1225977,
},
["Protezione del Bronzo"] = {
1225990,
},
["Sutura"] = {
1225992,
1232549,
},
["Camuffamento di Halazzi"] = {
1225999,
},
["Fiamma di Jan'alai"] = {
1226010,
1235180,
1235507,
},
["Colpo Annientastelle"] = {
1226018,
1226024,
1226025,
1226347,
1226360,
1226442,
1226449,
1249037,
},
["[DNT] Face Terminas"] = {
1226020,
},
["Nova Annientastelle"] = {
1226042,
},
["[DNT] Summon Swiftsting"] = {
1226043,
},
["[DNT] Entry - Player Choice, Basic Run"] = {
1226047,
1242575,
1242683,
1243529,
1294022,
},
["[DNT] Entry - Player Choice, Abundant Run"] = {
1226049,
1242577,
1242684,
1243530,
},
["[DNT] Entry - Player Choice"] = {
1226051,
1242579,
1242685,
1243527,
},
["Sparizione Mante al Lazo"] = {
1226052,
1226054,
},
["[DNT] Entry - Player Choice, Door Open"] = {
1226056,
1242573,
1242686,
1243528,
},
["[DNT] Phase Transition Begin - Teleport"] = {
1226059,
},
["Nodulo Settario"] = {
1226062,
},
["Morso Deformato"] = {
1226064,
},
["Depositi Ricchi"] = {
1226065,
},
["Depositi Vena"] = {
1226066,
},
["Invite Menu [DNT]"] = {
1226067,
},
["Depositi Lucefusi"] = {
1226068,
},
["Depositi Selvaggi"] = {
1226069,
},
["Depositi Primordiali"] = {
1226070,
},
["Depositi Vincolati dal Vuoto"] = {
1226072,
},
["Orologio Arcano"] = {
1226081,
},
["Nexus di Cristallo Instabile"] = {
1226088,
},
["Nexus di Cristallo"] = {
1226089,
},
["Ritual Cast [DNT]"] = {
1226090,
},
["[DNT] Fire: Medium"] = {
1226094,
},
["[DNT] Fire: BIG"] = {
1226099,
},
["[DNT] Fire: HUGE"] = {
1226100,
},
["Void Empowerment Beam [DNT]"] = {
1226102,
},
["Onda d'Urto Polverizzante"] = {
1226104,
},
["Dono di Sethraliss"] = {
1226131,
},
["Send Event, conditioned [DNT] TO DEPRECATE"] = {
1226142,
1226374,
1227601,
1227611,
1227613,
},
["Cronocorsaro"] = {
1226144,
},
["Attivazione Collettore"] = {
1226152,
1231570,
},
["Azzeramento Collettore e Manaforgia"] = {
1226153,
1252435,
1254780,
},
["[DNT] Berserker Faction Override"] = {
1226155,
},
["[DNT] AOE Taunt - Periodic"] = {
1226156,
},
["Esca per Loa della Fortuna"] = {
1226157,
1235312,
1237964,
},
["Protezione del Pescatore Amani"] = {
1226159,
1237919,
1237920,
},
["Esca per Cacciatrice del Sangue"] = {
1226160,
1235486,
1237974,
},
["Esca per Polpo Minaccioso"] = {
1226161,
1237965,
},
["[DNT] Torentia Key Consume Override"] = {
1226162,
},
["Maintain Summon - Halduron [DNT]"] = {
1226163,
1226164,
},
["Razioni dei Lungopasso"] = {
1226166,
},
["Assortimento dei Quel'dorei"] = {
1226168,
1259657,
},
["Banchetto Fiorente"] = {
1226169,
1237104,
1259656,
},
["Bento da Campione"] = {
1226170,
},
["Arrosto Reale"] = {
1226171,
},
["Cacciatrice del Sangue Brasata"] = {
1226172,
},
["Calamari Cremisi"] = {
1226173,
},
["Tetra Affumicata Saporita"] = {
1226174,
},
["Celebrazione di Harandar"] = {
1226175,
1259658,
},
["Granchio Radicale Imburrato"] = {
1226176,
},
["Spiedini Luccicanti"] = {
1226177,
},
["Piatto di Nulla e Vuoto"] = {
1226178,
},
["Lumipinna Scottato dal Sole"] = {
1226179,
},
["Involtini di Pesce Baciati dal Vuoto"] = {
1226180,
},
["Ali di Saggiola Distorte"] = {
1226181,
},
["Filetto Vilbaciato"] = {
1226182,
},
["Cotolette Arcane"] = {
1226183,
},
["Assortimento del Pescatore del Crepuscolo"] = {
1226184,
},
["Filetto al Fuocoincanto"] = {
1226185,
},
["Code di Saggiola"] = {
1226186,
},
["Fiorcoda Fritta"] = {
1226187,
},
["Budino di Cantoeterno"] = {
1226188,
},
["Delizia del Pozzo Solare"] = {
1226189,
},
["Fichi di Vilbacca"] = {
1226190,
},
["Zuppa Calda del Focolare"] = {
1226191,
},
["Cotolette Avvolte nei Cardosangue"] = {
1226192,
},
["Tè di Giglio di Mana"] = {
1226193,
},
["Tè di Argentemo"] = {
1226194,
},
["Tè di Rovosangue"] = {
1226195,
},
["Tè di Bocciolo Tranquillo"] = {
1226196,
},
["Tè di Azeradice"] = {
1226197,
},
["Spiedini di Boccioli"] = {
1226198,
},
["Zuppa Infusa di Mana"] = {
1226199,
},
["Biscotti Speziati"] = {
1226200,
},
["Piatto Tradizionale di Lunargenta"] = {
1226201,
},
["Assortimento del Raccoglitore"] = {
1226202,
},
["Panino Veloce"] = {
1226203,
},
["Spuntino da Viaggio"] = {
1226204,
},
["Lame dell'Infinito"] = {
1226216,
1227671,
1227672,
1227675,
1227677,
1258746,
},
["Rune del Risveglio"] = {
1226222,
1226231,
1226233,
1226245,
1226249,
1226252,
1227667,
1227750,
},
["Infusore Cosmico"] = {
1226232,
1242255,
1242261,
1258761,
},
["Evocazione: Bestia Maestosa di Cantoeterno"] = {
1226234,
},
["Evocazione: Bestia Maestosa di Zul'aman"] = {
1226235,
},
["Evocazione: Bestia Maestosa di Harandar"] = {
1226236,
},
["Evocazione: Bestia Maestosa della Tempesta del Vuoto"] = {
1226237,
},
["Evocazione: Bestia Superba"] = {
1226238,
},
["<DNT> Conversation 1 Kill Credit"] = {
1226239,
},
["<DNT> Conversation 2 Kill Credit"] = {
1226240,
},
["<DNT> Conversation 3 Kill Credit"] = {
1226241,
},
["Fanatismo della Luce"] = {
1226256,
},
["Avvolto di Recente"] = {
1226266,
},
["Port to Staging Area (visual on self)"] = {
1226268,
},
["Play RTC: ETV [DNT]"] = {
1226271,
1239539,
},
["Play RTC: LTV [DNT]"] = {
1226273,
1239612,
},
["Play RTC: DTV [DNT]"] = {
1226274,
},
["[DNT] Force Amani Faction - Hostile"] = {
1226275,
},
["Battle for Azeroth Timewalking Marker"] = {
1226276,
},
["Ululato Entropico"] = {
1226277,
1270279,
},
["[DNT] Phase Transition Begin - Screen Fade -> Teleport"] = {
1226279,
},
["[DNT] Cosmetic - Amani Wagon Beast Reigns"] = {
1226283,
1256041,
1269207,
},
["Comando Atroce"] = {
1226285,
1226287,
},
["Ingresso Portale"] = {
1226293,
1226639,
1226642,
1226702,
1226706,
1226708,
},
["Abbaio d'Evocazione"] = {
1226294,
1226295,
1226297,
1226301,
1226302,
1226307,
1226329,
},
["Cucciolo Divorante"] = {
1226298,
},
["Consumante"] = {
1226299,
},
["Thrrrdgl"] = {
1226305,
},
["Legatura d'Infusione"] = {
1226311,
1226312,
1226314,
1226315,
1230505,
1237173,
1237891,
1238197,
1238751,
1238923,
1239800,
1243776,
},
["Arco Lungo di Rivafatua"] = {
1226316,
1242279,
1242281,
1242285,
1258844,
},
["Seta Vivente"] = {
1226318,
1226322,
1226366,
},
["Wave Event: Orweyna (DNT)"] = {
1226319,
},
["Icore Arcano"] = {
1226321,
1235797,
1243771,
1245318,
},
["Visione Titanica"] = {
1226323,
1226328,
1226338,
},
["Cancel Summon (DNT)"] = {
1226325,
},
["[DNT] 12.0 Z4 - Local 01 - The Void Peers Back - Q06 - Matrean transforms (DAS)"] = {
1226327,
},
["Sintonizzazione Titanica"] = {
1226333,
1226348,
},
["Morte Rotante"] = {
1226339,
1226587,
1226605,
1226610,
1226641,
},
["Bastone della Disintegrazione"] = {
1226342,
1227632,
1227636,
1227638,
1258836,
},
["Affettacarne Distorcente"] = {
1226351,
1241326,
1241328,
1241335,
1241341,
1258935,
},
["Encomio dell'Ordine delle Braci"] = {
1226352,
},
["Encomio dell'Ammiragliato dei Marefiero"] = {
1226353,
},
["Encomio dei Destatempesta"] = {
1226356,
},
["Encomio della VII Legione"] = {
1226361,
},
["Sfregio del Crepuscolo"] = {
1226362,
1226363,
},
["[DNT] Create Arena"] = {
1226370,
},
["Tether Break Trigger [DNT]"] = {
1226376,
},
["Encomio degli Ankoan Lamaonda"] = {
1226379,
},
["(DNT) Kill Credit"] = {
1226382,
},
["Orbita Oscura"] = {
1226384,
},
["Collettore Attivato"] = {
1226386,
},
["Scossa Errante"] = {
1226389,
1226398,
1237734,
1239139,
1244109,
},
["Encomio della Spedizione di Talanji"] = {
1226390,
},
["Encomio dei Voldunai"] = {
1226391,
},
["Encomio della Brigata dell'Onore"] = {
1226392,
},
["Scarica di Sovrinfusione"] = {
1226394,
1226395,
1236759,
1248318,
1250175,
},
["Magister - Common A [DNT]"] = {
1226397,
},
["Encomio dell'Impero degli Zandalari"] = {
1226399,
},
["Encomio dei Liberti"] = {
1226400,
},
["Vincolo di Massa"] = {
1226401,
1226427,
1226437,
1241901,
1241904,
1241905,
1241906,
1241910,
1241915,
1241918,
1241927,
1245489,
1254484,
1254487,
1254488,
1254489,
1254490,
},
["Encomio dei Campioni di Azeroth"] = {
1226403,
},
["Immagine del Sovrano"] = {
1226404,
},
["Encomio dei Cercatori Tortolliani"] = {
1226405,
},
["Encomio della Resistenza di Bullonaccio"] = {
1226410,
},
["[DNT]Cancel Astral Timepiece Aura"] = {
1226411,
},
["Ada la Più Cucciola"] = {
1226412,
},
["Spezzato dalle Stelle"] = {
1226413,
1226417,
1226418,
1226420,
},
["Encomio della Coalizione di Uldum"] = {
1226419,
},
["Lince Imperiale Radiosa"] = {
1226421,
},
["[DNT] Hover Cosmetic"] = {
1226425,
},
["Energy Controller 1 [DNT]"] = {
1226428,
},
["Perforazione Nulla"] = {
1226441,
1226443,
1227209,
},
["Destino Ferito"] = {
1226444,
},
["Egida Echeggiante"] = {
1226445,
1226505,
},
["Aspetto delle Scaglie"] = {
1226448,
},
["Aspetto delle Zanne"] = {
1226450,
},
["Potenziamento Malefico"] = {
1226469,
},
["Raccolta Cassa del Magazzino Benedetta dalla Luna"] = {
1226470,
},
["Add Decor 674 To Storage"] = {
1226471,
},
["Raccolta Paravento Cenariano"] = {
1226472,
},
["Raccolta Letto di Val'sharah Pregiato"] = {
1226473,
},
["Raccolta Tappeto Rettangolare Cenariano"] = {
1226474,
},
["[DNT] [AUTOGEN] Collect Cenarion Round Rug - do not use - new asset"] = {
1226475,
},
["Raccolta Scrivania dei Kaldorei"] = {
1226476,
},
["Riunione delle Anime"] = {
1226478,
1235769,
1243479,
1245957,
},
["Cava Dolce Cava"] = {
1226482,
},
["Scheggia dei Naaru"] = {
1226494,
},
["[DNT] Void Teleport In"] = {
1226506,
1266670,
},
["Ricciospino Primaverile"] = {
1226511,
},
["Zona Potenziata dal Sacro"] = {
1226512,
},
["Miniere Strisciaterra"] = {
1226516,
1226573,
},
["Viandante Boschivo Incantato"] = {
1226531,
},
["Ricciospino Invernale"] = {
1226532,
},
["Ricciospino Autunnale"] = {
1226533,
},
["11.1.5 Repeatable Events - Dastardly Duos - Bots - Enable"] = {
1226535,
},
["11.1.5 Repeatable Events - Dastardly Duos - Bots - Disable"] = {
1226536,
},
["Luogo Nascosto"] = {
1226541,
},
["Fossa del Terrore"] = {
1226542,
1226579,
},
["Breccia Brulicante"] = {
1226543,
1226577,
},
["Trama a Spirale"] = {
1226544,
1226583,
},
["Sottoforte"] = {
1226545,
1226570,
},
["Follia Fungina"] = {
1226546,
1226571,
},
["Caverna del Micomante"] = {
1226547,
1226575,
},
["Requie di Kriegval"] = {
1226548,
1226572,
},
["Acquedotto"] = {
1226549,
1226578,
},
["Voragine"] = {
1226550,
1226576,
},
["Tak-Rethan"] = {
1226551,
1226582,
},
["Santuario del Tramonto"] = {
1226552,
1226568,
},
["Canale Laterale"] = {
1226553,
1226588,
},
["Sito di Scavo 9"] = {
1226555,
1226584,
},
["Nascosto nell'Erba"] = {
1226556,
1226564,
},
["Assalto degli Archivi"] = {
1226558,
1226599,
},
["Modalità Immagine Eterea"] = {
1226559,
},
["S.E.L.F.I.E. Etereo"] = {
1226561,
},
["Cancel Aura: Phase Diving"] = {
1226581,
},
["[DNT] Send Event - 12.0 Z4 - Local 01 - Q6 Complete"] = {
1226592,
},
["Nuvola di Fumo dello Shul'ka"] = {
1226604,
},
["Rivelatore di Reazioni"] = {
1226622,
},
["Frammento Cosmico"] = {
1226656,
},
["[DNT] Tracking Data Flag: G-99 Breakneck Upgrade"] = {
1226661,
},
["Salsa Piccante dell'Incontinental"] = {
1226665,
1226666,
1226667,
1226668,
},
["Defibrillatore del Cartello"] = {
1226675,
1226676,
1226677,
1226678,
1226679,
1235399,
1235400,
},
["Create Rewards Card [DNT]"] = {
1226681,
},
["Nelle Fiamme"] = {
1226693,
1267045,
},
["[DNT] Boss Jump"] = {
1226698,
1226707,
},
["Anti-gravity Area Trigger (DNT)"] = {
1226704,
},
["Sostentamento del Pozzo Solare"] = {
1226712,
1226715,
1235787,
1235788,
1243066,
1245717,
1245732,
1264510,
1264511,
1264542,
},
["Evocazione: Stelume"] = {
1226714,
},
["Missile d'Ombra Periodico"] = {
1226717,
},
["Rallentamento di Seta"] = {
1226721,
},
["[DNT] Void Bait Boss Emote"] = {
1226723,
},
["[DNT] Lock Conversation Ping"] = {
1226732,
},
["Guardiano del Portale"] = {
1226733,
},
["Morte della Scriba dell'Anima"] = {
1226736,
},
["Cormera di Fiammafredda"] = {
1226740,
},
["Weechi"] = {
1226743,
},
["[DNT] Exit Vehicle - Involuntary"] = {
1226748,
},
["Tomo Benedetto"] = {
1226749,
1226754,
1226755,
1226756,
1226757,
},
["Calore della Fiamma"] = {
1226753,
},
["Eventi Ripetibili - Compari Ignobili - Cassa Ricompensa - Già Aperta"] = {
1226759,
},
["Grancorvo del Profeta"] = {
1226760,
},
["Evento Ripetibile - Compari Ignobili - Teletrasporto: Accampamento - dalla Cupola (prompt)"] = {
1226767,
},
["[DNT] Summon Blood Elf"] = {
1226769,
1226773,
},
["[DNT] Plunderstorm Mainline Power Push Loot"] = {
1226770,
1226960,
1227135,
},
["<DNT> Play RTC"] = {
1226772,
1278121,
},
["In Fuga!"] = {
1226776,
1255678,
1255681,
},
["Sguardo Titanico"] = {
1226777,
},
["[DNT] Pet Detection"] = {
1226784,
},
["Terrore Entropico"] = {
1226788,
},
["Toccato dalla Fenditura"] = {
1226790,
1226937,
},
["[Do not use]Astral Infusion Burst"] = {
1226817,
1226821,
1226824,
1228441,
},
["Summon Flying Mount [DNT]"] = {
1226818,
1285487,
1285492,
},
["Protezione di Wey'nan"] = {
1226822,
1226835,
1226987,
1228028,
},
["Rottura Scheggia di Chiarolegno"] = {
1226825,
},
["Globo Sfregianima"] = {
1226827,
1241090,
},
["[DNT] End Q02a"] = {
1226828,
},
["Destino Condiviso"] = {
1226830,
1226842,
},
["Schegge di Gemma"] = {
1226831,
},
["Melodia Funebre"] = {
1226839,
},
["Repeatable Event - Dastardly Duos - Rideable Vehicle - UNUSED"] = {
1226847,
},
["Cormera Vilnata"] = {
1226851,
},
["Cormera Fusa"] = {
1226855,
},
["Cormera della Lava"] = {
1226856,
},
["Contraccolpo del Nexus"] = {
1226859,
},
["Evento Ripetibile - Compari Ignobili - Veicolo Guidabile - Guida (Chiave Universale)"] = {
1226860,
},
["Tuonincanto Primordiale"] = {
1226862,
1226867,
1226875,
1226876,
1226877,
1226908,
1230115,
},
["Per la Cappella della Luce"] = {
1226872,
1226873,
},
["Collisione di Stelle"] = {
1226879,
},
["Private Conversation, conditioned [DNT]"] = {
1226880,
1266049,
},
["[DNT] In Scrying Area"] = {
1226885,
},
["[DNT] Leaving Scrying Area - Warning"] = {
1226886,
},
["Magia Sbiadita"] = {
1226887,
},
["[DNT] Leaving Scrying Area - Cancel Aura"] = {
1226888,
},
["[DNT] Leaving Scrying Area - Wrapper"] = {
1226889,
},
["Add Decor 714 To Storage"] = {
1226892,
},
["Add Decor 715 To Storage"] = {
1226893,
},
["Add Decor 716 To Storage"] = {
1226894,
},
["Add Decor 717 To Storage"] = {
1226895,
},
["Add Decor 718 To Storage"] = {
1226896,
},
["Add Decor 719 To Storage"] = {
1226897,
},
["Raccolta Telescopio del Reliquiario"] = {
1226898,
},
["Cubo di Seta"] = {
1226900,
},
["Coltello da Mietitura"] = {
1226903,
},
["Send Event - Quests Accepted"] = {
1226904,
},
["Spazio Slegato"] = {
1226906,
},
["Artigliata Dimensionale"] = {
1226909,
1227005,
1227020,
},
["Candela di Sicurezza di Zampetta"] = {
1226910,
1226914,
},
["Contenitore Pieno di Seta"] = {
1226911,
},
["Magister - Common B [DNT]"] = {
1226920,
},
["Magister - Uncommon [DNT]"] = {
1226921,
},
["Magister - Rare [DNT]"] = {
1226922,
},
["Magister - Epic [DNT]"] = {
1226923,
},
["Grado 1 + Trasferimento"] = {
1226925,
},
["Grado 2 + Trasferimento"] = {
1226926,
},
["Grado 3 + Trasferimento"] = {
1226927,
},
["Grado 4 + Trasferimento"] = {
1226928,
},
["Grado 5 + Trasferimento"] = {
1226929,
},
["Grado 6 + Trasferimento"] = {
1226930,
},
["Grado 7 + Trasferimento"] = {
1226932,
},
["Grado 8 + Trasferimento"] = {
1226933,
},
["Grado 9 + Trasferimento"] = {
1226934,
},
["Grado 10 + Trasferimento"] = {
1226935,
},
["Grado 11 + Trasferimento"] = {
1226936,
},
["Reazioni alla Polvere di Aln"] = {
1226939,
},
["Leggende Perdute - Riaccettazione"] = {
1226940,
},
["Signor Mans"] = {
1226942,
},
["Oscurità Intensa"] = {
1226943,
},
["<In Fase di Combattimento>"] = {
1226944,
},
["Follia Cieca"] = {
1226946,
},
["Scudo Tenebroso"] = {
1226948,
},
["<DNT> Channel Beam"] = {
1226953,
},
["Morsi Arcani"] = {
1226954,
1226955,
},
["Vampa Abissale"] = {
1226962,
1226964,
1226967,
1226968,
1226979,
},
["<DNT> Play ARTC"] = {
1226966,
},
["Conversation: Setup [DNT]"] = {
1226980,
1277273,
},
["Grancorvo dell'Arcimago"] = {
1226983,
},
["Con il Favore delle Tenebre"] = {
1226995,
},
["Altolà alla Crociata"] = {
1227000,
1227004,
},
["[DNT] Q02ab Accept Event"] = {
1227002,
},
["Luce di Liadrin"] = {
1227007,
1227009,
},
["Sabbie K'areshi"] = {
1227013,
1227014,
},
["Rallentamento del Vuoto"] = {
1227026,
},
["[DNT] Q02ab Turn In Event"] = {
1227027,
},
["Stendardo Ignobile"] = {
1227030,
},
["Coltivazione Arcana"] = {
1227031,
1231542,
1231699,
1231702,
},
["Shul'ka Event [DNT]"] = {
1227034,
},
["Canalizzazione Treccia Verde"] = {
1227041,
},
["Imboscata della Lama del Vuoto"] = {
1227048,
1227049,
1227050,
1227051,
1248979,
},
["Cosmetic - Explosion [DNT]"] = {
1227053,
},
["Manifestation Beam [DNT]"] = {
1227054,
},
["Podio del Vincitore"] = {
1227063,
},
["Copertura del Vuoto"] = {
1227065,
1232179,
},
["Birbante Peperina"] = {
1227066,
},
["[DNT] Devourer Vortex"] = {
1227068,
},
["Intuorlato"] = {
1227069,
1271972,
},
["Accompagnato da Zul'jarra"] = {
1227071,
},
["Podio del Vincitore, Miglior Punteggio"] = {
1227073,
},
["Ottenimento Misurazione: Livello Oggetto Medio"] = {
1227074,
},
["<DNT> Zul'jarra Summon"] = {
1227075,
},
["Tyrannotort"] = {
1227076,
},
["Nato dal Vuoto"] = {
1227078,
},
["[DNT] Cancel Sea's Bounty Aura"] = {
1227083,
},
["<DNT> Summon Zul'jarra"] = {
1227089,
},
["<DNT> Summon Zul'jin"] = {
1227090,
},
["<DNT> Summon Liadrin"] = {
1227091,
},
["<DNT> Followers"] = {
1227092,
},
["Lancio d'Incantesimi dal Taccuino Profanato"] = {
1227100,
},
["Corruzione Essenza"] = {
1227102,
1255438,
},
["12.0 Z4 - Local 01 - The Void Peers Back - Q06 - Doodad Spell Visual (DAS)"] = {
1227103,
},
["[DNT] Ride Through Maisara"] = {
1227104,
1227106,
1227116,
1227125,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger (Hufton)"] = {
1227105,
},
["Benedizione di Halazzi"] = {
1227122,
1235249,
1235499,
1250998,
},
["Protezione della Fiamma Sacra"] = {
1227124,
},
["Add Decor 721 To Storage"] = {
1227129,
},
["Add Decor 722 To Storage"] = {
1227130,
},
["Add Decor 723 To Storage"] = {
1227131,
},
["Add Decor 724 To Storage"] = {
1227132,
},
["Add Decor 725 To Storage"] = {
1227133,
},
["Ondata Inquieta"] = {
1227140,
1227163,
1227226,
1227227,
},
["Incremento Evento della Pietra Runica"] = {
1227143,
1233493,
1233593,
1238805,
1240398,
},
["Nel Tuo Vicinato"] = {
1227147,
},
["[DNT] Void Tug of War"] = {
1227173,
},
["Raccolta Lampadario in Ferro Battuto"] = {
1227187,
},
["Alfiere di Sa'bak"] = {
1227192,
},
["[DNT] Summon voidspawn"] = {
1227195,
},
["Schianto Cosmico"] = {
1227197,
1227264,
1300372,
},
["Runa Superiore delle Stelle Infinite"] = {
1227206,
},
["Scudo di Senn"] = {
1227208,
1232974,
},
["Portale: Centro degli Amani"] = {
1227213,
},
["Sollevazione Vorace"] = {
1227221,
1227224,
1227225,
1227233,
},
["[DNT] Boss Spawn in Visual"] = {
1227222,
},
["[DNT] Despawn RP Clone"] = {
1227230,
},
["Scudo di Bellamy"] = {
1227243,
},
["Capo"] = {
1227246,
},
["Passo Fasico"] = {
1227250,
},
["Benedetto di Sa'bak"] = {
1227251,
},
["Proiezione Magica"] = {
1227253,
},
["[DNT] Restart Quest"] = {
1227255,
1227260,
},
["Saliva Instabile"] = {
1227259,
},
["Filamento Penetrante"] = {
1227261,
1227263,
1227265,
1227742,
1237212,
1237907,
1245602,
1250388,
},
["Annientamento Logoranima"] = {
1227276,
1227277,
1227279,
1240197,
1240865,
1241357,
1246539,
},
["[Do not use]Mystic Orbstorm"] = {
1227281,
1227282,
1227283,
},
["Infusione Arcanorunica"] = {
1227284,
1227285,
1227329,
1237103,
},
["Scudo di Faol"] = {
1227287,
1232975,
},
["Runa Superiore della Ferita Zampillante"] = {
1227288,
},
["Runa Superiore dell'Appendice Distorta"] = {
1227294,
},
["Evento Ripetibile - Compari Ignobili - Riflettore, Inclinato"] = {
1227307,
},
["Runa Superiore del Rituale del Vuoto"] = {
1227311,
},
["Fase 4"] = {
1227318,
1239420,
1273446,
},
["Sole Spezzato Fase 4"] = {
1227320,
},
["Arcane Projector - Aura Required [DNT]"] = {
1227321,
},
["Proiettore Arcano"] = {
1227322,
1227324,
},
["Collettore Disattivato"] = {
1227323,
},
["Arcane Projector - Cancel Everything [DNT]"] = {
1227325,
},
["Collettore Energizzato"] = {
1227332,
},
["Apocalisse Incombente"] = {
1227338,
1227707,
},
["Sollevamento Sporcizia"] = {
1227341,
1227342,
},
["Raggio della Frenesia"] = {
1227344,
},
["Cataclisma Astrale"] = {
1227347,
1227348,
1237131,
1237134,
},
["Evocazione: Leona Calcabuio"] = {
1227356,
1227357,
1258569,
1258570,
1261656,
1261657,
},
["Campo di Fuoco"] = {
1227363,
1227366,
},
["Frangiguscio"] = {
1227367,
1227373,
},
["Involucro di Cristallo"] = {
1227378,
},
["Stendardo della Radiosità della Fiamma"] = {
1227383,
},
["[DNT] Summon Rare - Camp 002 - Rare 001"] = {
1227389,
},
["[DNT] Summon Rare - Camp 004 - Rare 002"] = {
1227396,
},
["Teletrasporto Fase 1"] = {
1227398,
},
["[DNT] Stack of aura visual"] = {
1227399,
1227402,
1227403,
1227404,
1227405,
},
["Ripristino Provocazione"] = {
1227407,
},
["[DNT] Summon Rare - Camp 007 - Rare 002"] = {
1227408,
},
["Gossip Ping [DNT]"] = {
1227411,
},
["Zap Filter [DNT]"] = {
1227412,
},
["Potenziamento Sfuggente"] = {
1227413,
1235627,
1235629,
},
["Disgregatore Arcano"] = {
1227414,
1227535,
1227537,
},
["[DNT] Summon Rare - Camp 021 - Rare 002"] = {
1227415,
},
["[DNT] Summon Rare - Camp 023 - Rare 002"] = {
1227418,
},
["[DNT] Summon Rare - Camp 024 - Rare 002"] = {
1227419,
},
["Presenza Famelica"] = {
1227420,
1251978,
},
["Sguardo dall'Alto"] = {
1227422,
1277434,
},
["[DNT] Xal'atath Dissolve In"] = {
1227424,
},
["[DNT] Xal'atath Dissolve Out"] = {
1227425,
1257596,
},
["Individuatore della Runa del Risveglio"] = {
1227428,
},
["Summon the Haranir [DNT]"] = {
1227445,
},
["Summon Shul'ka [DNT]"] = {
1227446,
},
["Summon Orweyna [DNT]"] = {
1227447,
},
["[DNT] Cosmetic - Invisible Channel (Always Face Target)"] = {
1227449,
},
["Distributore di Rune Guasto"] = {
1227451,
},
["Vinto!"] = {
1227452,
},
["Vinto alla Grande!"] = {
1227453,
},
["Vinto alla Grandissima!"] = {
1227454,
},
["Perso!"] = {
1227455,
},
["Perso alla Grande!"] = {
1227456,
},
["Trasformazione in Straziatore"] = {
1227461,
},
["Balzo dello Straziatore"] = {
1227465,
1227467,
},
["Evento Ripetibile - Compari Ignobili - Fuoco d'Artificio Difensore Discesa dalla Cavalcatura"] = {
1227473,
},
["11.2 Faction Feature - Set Level and Gear Level Boss Whisper Warning [DNT]"] = {
1227474,
},
["Tornado del Vuoto"] = {
1227482,
},
["Preparazione dell'Elisir"] = {
1227497,
1232845,
1304120,
},
["Evocazione: Orfano di Khaz Algar"] = {
1227498,
},
["Grido dello Straziatore"] = {
1227500,
},
["Play RTC: Shaladrassil Overrun [DNT]"] = {
1227505,
},
["Play RTC: Haranir Elders Refuse [DNT]"] = {
1227507,
},
["Feromoni Potenzianti"] = {
1227511,
},
["Trasporto Chiarolegno"] = {
1227519,
},
["Spuntoni dello Shul'ka"] = {
1227521,
},
["Intervento di Amarakk"] = {
1227523,
1227525,
},
["[DNT] Arcane Zap"] = {
1227526,
1227545,
},
["RP (DNT)"] = {
1227527,
},
["12.0 Delves - Eversong01 - Escape Rope: 2. Teleport (Hufton)"] = {
1227531,
},
["12.0 Delves - Eversong01 - Escape Rope: 1. Prompt (Hufton)"] = {
1227532,
},
["Morte Volante"] = {
1227533,
1275631,
},
["Evocazione Attaccante Terreno di Scontro"] = {
1227536,
},
["Giavellotto di Chiarolegno"] = {
1227538,
1227539,
1227588,
},
["[DNT] Arcane Ritual"] = {
1227544,
},
["Cosmo Divoratore"] = {
1227555,
1227556,
1227557,
1227559,
1238843,
1238865,
1238882,
1261387,
1261388,
},
["Gelo Avvizzente"] = {
1227560,
},
["Evento Ripetibile - Compari Ignobili - Giocattolo - Stendardo - Nella Cupola - Minaccia"] = {
1227561,
},
["Rabbia Implacabile"] = {
1227563,
},
["Trasporto Cassa dei Naga (Nuoto)"] = {
1227569,
},
["Turno di Guardia"] = {
1227570,
1227625,
},
["Ping Leona - Ramon'ta Sconfitto"] = {
1227575,
},
["Urto della Pianta"] = {
1227577,
},
["Assalti della Gemma"] = {
1227582,
},
["Assalto della Gemma"] = {
1227586,
},
["Ululato dell'Inverno"] = {
1227587,
},
["Play Camera Grab Scene (DNT)"] = {
1227592,
1247673,
1248494,
1251459,
1261105,
1263375,
1282948,
1284011,
1285590,
1290387,
1290403,
1296181,
1296186,
1302233,
},
["Play Timeline Scene (DNT)"] = {
1227593,
1235029,
1236995,
1237116,
1239499,
1239660,
1240327,
1242625,
1246380,
1250090,
1253626,
1277832,
1282853,
1283588,
1283782,
1285653,
1286062,
1286065,
1288669,
1288670,
1288882,
1292013,
1292835,
1298771,
1306210,
1306271,
1306309,
1308080,
1311088,
1317697,
1320989,
},
["Repeatable Event - Dastardly Duos - Mob - Widget - Survival Score (on player)"] = {
1227597,
},
["Distributore Allegro di Congiunzione Entropica"] = {
1227604,
},
["Energy Bar [DNT]"] = {
1227605,
1309059,
},
["Distributore Allegro di Indurimento Fatuo"] = {
1227607,
},
["Tentacolo di Dubbia Origine"] = {
1227612,
},
["[DNT] Kill Credit - Javelin Sharpened"] = {
1227614,
},
["[DNT] Legendary Cloak Talent Config"] = {
1227617,
},
["Repeatable Event - Dastardly Duos - Grant Credit - Win"] = {
1227620,
},
["Scala 200-300%"] = {
1227630,
},
["[DNT] Exclude Summon"] = {
1227634,
},
["Spostamento al Centro"] = {
1227640,
1227963,
},
["Sciò agli Zampalesta"] = {
1227643,
1233791,
},
["Cosmetic - Small Explosion [DNT]"] = {
1227644,
},
["combat target: Rutaani (DNT)"] = {
1227645,
},
["Cancel combat target (DNT)"] = {
1227646,
},
["Mite Kill Credit [DNT]"] = {
1227648,
},
["Inizio Fase del Rituale"] = {
1227649,
1227969,
},
["Dissolvitore dell'Ombra"] = {
1227652,
},
["Summon Mite Big Boys [DNT]"] = {
1227653,
},
["Trigger IGC [DNT]"] = {
1227654,
},
["Summon Mite [DNT]"] = {
1227655,
},
["Conversation: Payoff [DNT]"] = {
1227657,
},
["Pugni del Signore del Vuoto"] = {
1227659,
1227663,
1227665,
1227864,
1243053,
1243054,
1243055,
1243056,
1243057,
1244609,
1244610,
1252103,
},
["Cosmetic - Ward [DNT]"] = {
1227664,
},
["[DNT] Q05 Power Bar"] = {
1227670,
},
["Contusione della Scheggia"] = {
1227676,
},
["Trasporto Cassa dei Naga (Fermo)"] = {
1227678,
},
["Epurazione di Carl"] = {
1227679,
1227697,
1227701,
1227937,
1227938,
},
["[DNT] Dissolve Out"] = {
1227680,
},
["Taglio Famelico"] = {
1227681,
1227682,
1227685,
1239123,
1239127,
1239507,
1239519,
1239525,
1239541,
1239542,
},
["Blocco della Contusione della Scheggia"] = {
1227683,
},
["[DNT] Kill Credit - Wood Chopped"] = {
1227687,
},
["Oblio Instabile"] = {
1227688,
1227705,
1227757,
1227761,
1227763,
1227766,
1227767,
1227780,
1229334,
1229335,
1229379,
1233991,
1233993,
1234011,
1234012,
1235150,
1235152,
},
["Massacro Setoso"] = {
1227689,
},
["Entangling Roots Casting [DNT]"] = {
1227693,
},
["Inseguitore Bersaglio Rovescio"] = {
1227698,
},
["[DNT] Kill Credit - Javelin Placed"] = {
1227706,
},
["Applicazione Olio Cinereo di Dragofalco"] = {
1227708,
1227709,
1227711,
},
["[DNT] Ethereal Arcane Cloak"] = {
1227712,
},
["Condensazione Ala del Vuoto"] = {
1227715,
1227734,
1227891,
1227897,
1227898,
},
["Add Decor 744 To Storage"] = {
1227716,
},
["[DNT] Cosmetic - Coal Visual"] = {
1227717,
},
["Greater Alndust Spawn Spell [DNT]"] = {
1227718,
},
["Forma Spettrale"] = {
1227721,
1229378,
},
["Applicazione Polvere di Aln"] = {
1227725,
},
["[DNT] Cosmetic Light"] = {
1227726,
},
["Portale di Traslocazione"] = {
1227727,
1227890,
1227899,
1230367,
1230806,
1230808,
1233319,
1233363,
1233373,
1234803,
1239568,
1239573,
1239576,
1239580,
1239638,
1239639,
1240107,
1240149,
1240589,
1241130,
1247095,
1247630,
1247631,
1247697,
1247700,
1247704,
1247706,
1247707,
1247708,
1249898,
1249899,
1249900,
1249901,
1249902,
1250249,
1250250,
1251035,
1300340,
1301301,
1301630,
1301632,
},
["Conversation Aura: Talk/Salute [DNT]"] = {
1227731,
},
["Stun DR Tracker"] = {
1227732,
},
["Chiamata della Fiamma"] = {
1227740,
1227771,
},
["[DNT] Dismiss Summon"] = {
1227741,
},
["[DNT] Breadcrumb Questgiver Spawn Aura"] = {
1227743,
},
["[DNT] Shortsighted Darkness"] = {
1227744,
1239320,
},
["Pinging Guards [DNT]"] = {
1227762,
},
["Customer Controller - Alliance [DNT]"] = {
1227764,
},
["Prey Hunt Meter - Periodic Aura [DNT]"] = {
1227769,
1230202,
1231637,
},
["[DNT] Despawn Instantly"] = {
1227770,
},
["Prey Hunt Meter - Stacks [DNT]"] = {
1227773,
1230201,
1231135,
},
["Energy Controller 2 [DNT]"] = {
1227775,
},
["Riforgiatura della Maschera della Nemesi"] = {
1227781,
},
["Oltraggio Arcano"] = {
1227782,
1227784,
1233978,
1243908,
},
["Invasioni dall'Aldilà"] = {
1227786,
},
["Nessuna Sfida"] = {
1227787,
},
["[DNT] Void Debuffed"] = {
1227788,
},
["Potenziata dal Chiarolegno"] = {
1227797,
},
["Player Adverts (DNT)"] = {
1227801,
},
["[DNT] Material Collection - TEST POINTS"] = {
1227802,
},
["Vendicativo"] = {
1227821,
},
["Fermati e Valuta"] = {
1227822,
},
["[DNT] [AUTOGEN] Add Decor 749 To Storage"] = {
1227824,
},
["[DNT] [AUTOGEN] Add Decor 750 To Storage"] = {
1227825,
},
["Raccolta Tazza di Legno"] = {
1227826,
},
["[DNT] [AUTOGEN] Add Decor 752 To Storage"] = {
1227827,
},
["[DNT] [AUTOGEN] Add Decor 753 To Storage"] = {
1227828,
},
["[DNT] [AUTOGEN] Add Decor 754 To Storage"] = {
1227829,
},
["[DNT] [AUTOGEN] Add Decor 755 To Storage"] = {
1227830,
},
["[DNT] [AUTOGEN] Add Decor 756 To Storage"] = {
1227831,
},
["[DNT] [AUTOGEN] Add Decor 757 To Storage"] = {
1227832,
},
["[DNT] [AUTOGEN] Add Decor 758 To Storage"] = {
1227833,
},
["Raccolta Miniera di Dornic e Tagliere di Formaggi"] = {
1227834,
},
["[DNT] [AUTOGEN] Add Decor 760 To Storage"] = {
1227835,
},
["[DNT] [AUTOGEN] Add Decor 761 To Storage"] = {
1227836,
},
["[DNT] [AUTOGEN] Add Decor 762 To Storage"] = {
1227837,
},
["[DNT] [AUTOGEN] Add Decor 763 To Storage"] = {
1227839,
},
["[DNT] [AUTOGEN] Add Decor 764 To Storage"] = {
1227840,
},
["[DNT] [AUTOGEN] Add Decor 765 To Storage"] = {
1227841,
},
["Raccolta Tomo Aperto del Nichilismo del Crepuscolo"] = {
1227842,
},
["[DNT] [AUTOGEN] Add Decor 767 To Storage"] = {
1227843,
},
["Raccolta Tomo del Nichilismo del Crepuscolo"] = {
1227844,
},
["[DNT] [AUTOGEN] Add Decor 769 To Storage"] = {
1227845,
},
["Implosione d'Essenza"] = {
1227848,
1231059,
1239975,
1239976,
1239980,
1261800,
},
["[DNT] [AUTOGEN] Add Decor 770 To Storage"] = {
1227853,
},
["[DNT] [AUTOGEN] Add Decor 482 To Storage"] = {
1227854,
},
["[DNT] [AUTOGEN] Add Decor 483 To Storage"] = {
1227855,
},
["[DNT] [AUTOGEN] Add Decor 484 To Storage"] = {
1227856,
},
["[DNT] [AUTOGEN] Add Decor 487 To Storage"] = {
1227857,
},
["[DNT] [AUTOGEN] Add Decor 488 To Storage"] = {
1227858,
},
["[DNT] [AUTOGEN] Add Decor 492 To Storage"] = {
1227859,
},
["[DNT] [AUTOGEN] Add Decor 493 To Storage"] = {
1227860,
},
["[DNT] [AUTOGEN] Add Decor 771 To Storage"] = {
1227861,
},
["[DNT] [AUTOGEN] Add Decor 772 To Storage"] = {
1227862,
},
["[DNT] [AUTOGEN] Add Decor 773 To Storage"] = {
1227863,
},
["Massa in Eccesso"] = {
1227865,
1227866,
1228206,
},
["[DNT] Arcane Holo Cosmetic"] = {
1227869,
},
["Dialogo con Carl"] = {
1227872,
},
["11.1.7 Lorewalking - Elves - Sunwell Visual (AS)"] = {
1227873,
},
["Test Cone Explosion 2 Not USED"] = {
1227877,
},
["Onda d'Urto Entropica"] = {
1227881,
},
["Raggio della Reliquia"] = {
1227893,
1228101,
1228102,
},
["Pungiglione Caudale"] = {
1227902,
},
["[DNT] East Stave Spawngroup Event"] = {
1227903,
},
["[DNT] Central Stave Spawngroup Event"] = {
1227905,
},
["[DNT] West Stave Spawngroup Event"] = {
1227906,
},
["[DNT] Stun"] = {
1227908,
1231190,
},
["Volo Dinamico Basilare"] = {
1227912,
},
["Morte del Vuoto"] = {
1227913,
},
["Tritatutto 3000"] = {
1227923,
1227925,
1227932,
1227936,
},
["[DNT] Bronze Teleport Visual"] = {
1227924,
},
["Rotolo di Tramarcana"] = {
1227926,
},
["Corda da Rampino"] = {
1227927,
1227934,
},
["Membro dell'Equipaggio Sopravvissuto"] = {
1227929,
},
["Passo Radicante"] = {
1227930,
1227931,
1228145,
1238686,
1260226,
1260227,
1266797,
1307042,
1307043,
},
["Tessitura di Tramarcana"] = {
1227935,
1227943,
},
["Test Spell 3 [DNT]"] = {
1227939,
},
["teleport (DNT)"] = {
1227941,
1228522,
1287515,
1287560,
1292908,
},
["Test Spell 4 [DNT]"] = {
1227942,
1283444,
},
["Imboscata Sospetta"] = {
1227945,
},
["Scoria del Rituale"] = {
1227946,
1227951,
1227952,
1227953,
},
["Matrean Name Override [DNT]"] = {
1227949,
},
["Slegato"] = {
1227956,
},
["Evocazione: Cavalcatura degli Haranir"] = {
1227957,
1227960,
},
["Stato Maschera"] = {
1227959,
},
["Lancio Polvere di Aln"] = {
1227965,
},
["Interfaccia Bombardamento"] = {
1227966,
},
["Azzeramento Cavalcatura degli Haranir"] = {
1227968,
1286534,
},
["Trasporto Scheggia del Vuoto"] = {
1227972,
1227973,
1227974,
1240751,
},
["Blood Knight - Common A [DNT]"] = {
1227976,
},
["Farstrider - Common B [DNT]"] = {
1227977,
},
["Blood Knight - Epic [DNT]"] = {
1227978,
},
["Blood Knight - Rare [DNT]"] = {
1227979,
},
["Blood Knight - Uncommon [DNT]"] = {
1227980,
},
["Farstrider - Common A [DNT]"] = {
1227981,
},
["Blood Knight - Common B [DNT]"] = {
1227982,
},
["Farstrider - Epic [DNT]"] = {
1227983,
},
["Farstrider - Rare [DNT]"] = {
1227984,
},
["Farstrider - Uncommon [DNT]"] = {
1227985,
},
["Shadow - Common A [DNT]"] = {
1227986,
},
["Shadow - Common B [DNT]"] = {
1227987,
},
["Shadow - Epic [DNT]"] = {
1227988,
},
["Shadow - Rare [DNT]"] = {
1227989,
},
["Shadow - Uncommon [DNT]"] = {
1227990,
},
["Magister - Weekly Complete [DNT]"] = {
1227992,
},
["Stile Etereo"] = {
1227993,
},
["[DNT] [AUTOGEN] Add Decor 825 To Storage"] = {
1227994,
},
["[DNT] [AUTOGEN] Add Decor 826 To Storage"] = {
1227995,
},
["[DNT] [AUTOGEN] Add Decor 827 To Storage"] = {
1227996,
},
["Raccolta Amorino dell'Incontinental Ben Illuminato"] = {
1227997,
},
["Raccolta Divano dell'Incontinental Ben Illuminato"] = {
1227998,
},
["Start Conversation + Send Event if Condition is True[DNT]"] = {
1227999,
1244952,
1245290,
1249032,
1263302,
},
["[DNT] Quest Push: Create a Neighborhood"] = {
1228012,
},
["Aggiunta Polvere - Sinistra"] = {
1228013,
},
["Aggiunta Polvere a Sinistra"] = {
1228014,
},
["Aggiunta Ulteriore"] = {
1228015,
1228018,
1228022,
},
["Grande Aggiunta"] = {
1228016,
1228019,
1228023,
},
["Aggiunta Polvere al Centro"] = {
1228017,
},
["Aggiunta Polvere - Centro"] = {
1228020,
},
["Aggiunta Polvere a Destra"] = {
1228021,
},
["Aggiunta Polvere - Destra"] = {
1228024,
},
["Energizzazione Collettore"] = {
1228027,
},
["Sulla Runa"] = {
1228029,
},
["Presa Agonizzante"] = {
1228030,
1228031,
},
["[DNT] Legion Remix Designer"] = {
1228039,
},
["Override Spell Testing"] = {
1228040,
},
["Override Spell Testing 2"] = {
1228041,
},
["[DNT] RP Battlecry"] = {
1228042,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - High Score"] = {
1228057,
},
["Rabbia Svincolata"] = {
1228059,
1228069,
1228070,
1228144,
1240194,
1240215,
1240260,
1245693,
},
["Rotolo di Seta del Fuoco Solare"] = {
1228060,
},
["Tessitura di Seta del Fuoco Solare"] = {
1228062,
1228064,
},
["Adunata della Guardia dell'Ombra"] = {
1228065,
1230568,
},
["Principe del Nexus"] = {
1228067,
},
["Invite Rep Script [DNT]"] = {
1228071,
},
["Void Confluence [DNT]"] = {
1228073,
},
["Raggi del Nexus"] = {
1228075,
1228076,
1228080,
1228081,
1228082,
1232396,
},
["[DNT] Artifact Swap"] = {
1228078,
},
["Rituale Finale"] = {
1228084,
},
["Maintain Arator Guardian [DNT]"] = {
1228087,
},
["Summon Arator [DNT]"] = {
1228092,
},
["Summon Mel [DNT]"] = {
1228093,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Last Score"] = {
1228094,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Cap"] = {
1228096,
},
["Exclusion Aura [DNT]"] = {
1228097,
},
["Bonus Token [DNT]"] = {
1228104,
},
["Segnale Guardiano"] = {
1228106,
},
["Spezzafatuo"] = {
1228113,
1228114,
1228115,
1228116,
1228119,
1228156,
1228202,
1236873,
1237101,
},
["Maestria del Vincolatore Etereo"] = {
1228117,
1228147,
1228174,
1228201,
1243344,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Gear"] = {
1228124,
},
["Kill Credit to Player (DNT)"] = {
1228125,
},
["Tempesta di Mazze"] = {
1228126,
1228127,
1261645,
1261652,
1310309,
},
["Corno da Guerra Runico"] = {
1228128,
},
["Evento Ripetibile - Compari Ignobili - Podio - Scelta Misurazione - Punteggio Migliore"] = {
1228137,
},
["Evento Ripetibile - Compari Ignobili - Podio - Scelta Misurazione - Ultimo Punteggio"] = {
1228138,
},
["Reintroduzione Crocolisco"] = {
1228146,
},
["Blood Elf Hold Clipboard/notes/paper [DNT]"] = {
1228153,
},
["Entropic Conjunction Previs NOT USED"] = {
1228154,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Average iLvl"] = {
1228157,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Average iLvl"] = {
1228158,
},
["Il Cliente Vuole una Bevanda"] = {
1228159,
1240302,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
