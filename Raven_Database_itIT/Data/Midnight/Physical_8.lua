local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Maree Infuriate"] = {
1283296,
1299530,
},
["Protezione della Polvere di Aln Ridotta"] = {
1283314,
},
["Controllo Santuario"] = {
1283317,
},
["Apatia di Luce"] = {
1283367,
},
["Subduer Cleanup [DNT]"] = {
1283369,
},
["Scheggia di Luce Benedetta"] = {
1283378,
},
["Sovraccarico Reliquia"] = {
1283381,
},
["[DNT] Gate Visual"] = {
1283383,
1283384,
},
["[DNT] Gather Zapgut Glands"] = {
1283388,
},
["Rigurgito di Mana"] = {
1283396,
1283397,
},
["Raggio Dislocante"] = {
1283411,
},
["12.1 Delves - TwilightsBlade01 - V04 - Placed T1s: Spawn [Periodic Missile]"] = {
1283408,
},
["AI Brain - Generic - Spell Visual: Sleep"] = {
1283415,
},
["Spostati Qui"] = {
1283417,
},
["Livello Massimo di Midnight"] = {
1283431,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro Taxi: Convo"] = {
1283438,
},
["Finestra a Comparsa di Livello Massimo"] = {
1283440,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro Taxi: Go T3 Patrol"] = {
1283450,
},
["[DNT] Ping Stray for Flee"] = {
1283452,
},
["Corridore degli Gnomi"] = {
1283453,
1283454,
},
["[DNT] Flying Ethereal Ping"] = {
1283456,
},
["Pioggia di Polvere di Aln"] = {
1283468,
},
["Protezione della Polvere di Aln"] = {
1283469,
},
["[dnt] Channel: Anguish Beam to Target (reversed)"] = {
1283472,
},
["Fede Estinta"] = {
1283473,
},
["[DNT] Clone Stray"] = {
1283516,
},
["[DNT] Stray Befriended"] = {
1283518,
},
["Scialuppa del Nexus"] = {
1283519,
},
["Randagio"] = {
1283524,
},
["[dnt] Imbuing"] = {
1283526,
},
["[DNT] Player Cred for Stray Dropoff"] = {
1283528,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - View Chest"] = {
1283532,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Summon"] = {
1283534,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Spawn [Periodic]"] = {
1283537,
},
["Retroazione del Nexus"] = {
1283538,
},
["Barriera del Nexus"] = {
1283539,
1283543,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Victory"] = {
1283548,
},
["Guida del Cucciolo"] = {
1283549,
1283550,
1310790,
1310791,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Summon"] = {
1283551,
},
["Infiltrazione!"] = {
1283556,
},
["Trasporto \"Ingrediente\" Strano"] = {
1283560,
1284223,
1284224,
1284225,
1307689,
1307693,
},
["12.1 Delves - TwilightsBlade01 - V04 - Oddball Ingredient, Boot: Summon"] = {
1283562,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Throw Ingredient, Boot"] = {
1283569,
},
["Trappola della Pozza di Veleno"] = {
1283609,
1283610,
1283617,
},
["Death Knight - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283621,
},
["Death Knight - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283622,
},
["[DNT] Talking Head: ZA Scenario C1 S2"] = {
1283624,
},
["Demon Hunter- Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283625,
},
["Demon Hunter- Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283628,
},
["Hunter- Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283629,
},
["Hunter- Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283630,
},
["Mage - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283634,
},
["Mage - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283635,
},
["Rogue - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283637,
},
["Rogue - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283639,
},
["Warlock - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283640,
},
["Warlock - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283641,
},
["Warrior - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283642,
},
["Warrior - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283643,
},
["Set Health 75%, No Regen - Self [DNT]"] = {
1283645,
},
["Druid - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283647,
},
["Druid - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283648,
},
["Druid - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283649,
},
["Druid - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283650,
},
["Evoker - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283651,
},
["Evoker - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283652,
},
["Evoker - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283653,
},
["Evoker - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283654,
},
["Shaman - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283655,
},
["Shaman - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283656,
},
["Shaman - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283657,
},
["Shaman - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283658,
},
["Paladin - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283659,
},
["Paladin - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283660,
},
["Giocattolo Preferitissimo"] = {
1283661,
},
["Paladin - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283662,
},
["Paladin - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283663,
},
["Monk - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283664,
},
["Monk - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283665,
},
["Monk - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283666,
},
["Monk - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283667,
},
["Priest - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283668,
},
["Priest - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283669,
},
["Priest - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283670,
},
["Priest - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283671,
},
["[DNT] Cage"] = {
1283674,
},
["[DNT] Vehicle 01 - Maintain"] = {
1283676,
1285887,
},
["[DNT] Vehicle 01 - Summon"] = {
1283677,
1285886,
},
["Generic: Turn-in Circle, Cyan"] = {
1283682,
},
["[PH] Fire Bomb"] = {
1283686,
1283688,
1283694,
},
["Martello del Nulla Ascendente"] = {
1283706,
1283779,
},
["[DNT] Poison Missile Cosmetic"] = {
1283714,
},
["Kapara Spacca"] = {
1283722,
},
["Controllo Randagio"] = {
1283724,
},
["Portal [DNT]"] = {
1283728,
},
["Teletrasporto: Santuario di Astalor"] = {
1283730,
},
["Scelta Trappola della Caccia all'Oggetto: Sfera del Vuoto"] = {
1283748,
},
["[DNT] Ping Stray for Follow"] = {
1283752,
},
["Frutto della Vittoria"] = {
1283753,
},
["Prezzo della Vittoria"] = {
1283754,
},
["Scelta Trappola della Caccia all'Oggetto: Trappola di Sabbia"] = {
1283759,
},
["Scelta Trappola della Caccia all'Oggetto: Fumo e Specchi"] = {
1283760,
},
["Scelta Trappola della Caccia all'Oggetto: Uccello Canterino"] = {
1283762,
},
["[dnt] Health reduction no regen"] = {
1283764,
},
["[DNT] Script-Spawned Creature Monitor"] = {
1283766,
},
["Trasmutazione Oblio Famelico"] = {
1283781,
},
["12.0.5 Prop Hunt - Reward Chest - No Reward"] = {
1283789,
},
["Bolla di Branchiasbuffo"] = {
1283803,
1283804,
},
["[DNT] Walkable Pup Poops"] = {
1283812,
},
["[DNT] Ping Walkable Pup"] = {
1283813,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Complete Spawn Spell"] = {
1283815,
},
["Cucciolo al Guinzaglio"] = {
1283819,
1287395,
},
["[DNT] Ping Leasher"] = {
1283820,
},
["Controllo Azzeramento"] = {
1283824,
1283827,
},
["[DNT] Player Cred for Poop Pickup"] = {
1283826,
},
["Spaccasce"] = {
1283832,
1283834,
1283836,
1283839,
1283840,
1283841,
1285017,
1301081,
1301111,
1301112,
1301113,
1301114,
1302130,
1311619,
1312846,
},
["Stazione dei Dolcetti Pronta"] = {
1283833,
},
["[DNT] Companion Roc Mount - Master - Audio"] = {
1283845,
},
["Guard Salute (DNT)"] = {
1283848,
},
["[DNT] Companion Roc Mount - Head - Avian"] = {
1283851,
},
["[DNT] Companion Roc Mount - Head - Feline"] = {
1283852,
},
["[DNT] Companion Roc Mount - Head - Draconic"] = {
1283853,
},
["[DNT] Cancel Function Auras"] = {
1284351,
},
["12.0.5 Event - Prop Hunt - Winner's Podium - Stats - Last Hider Traveled"] = {
1283859,
},
["Summon Attendant (DNT)"] = {
1283863,
1283864,
},
["12.0.5 Event - Prop Hunt - Winner's Podium - Stats - Highest Hider Traveled"] = {
1283865,
},
["Elementale della Terra Entusiasta Periodico"] = {
1283879,
},
["[DNT] Travel Pack"] = {
1283880,
},
["[DNT] Cooldown Always Secret Test Spell"] = {
1283884,
},
["[DNT] Cooldown Never Secret Test Spell"] = {
1283885,
},
["Creazione Griglia"] = {
1283886,
},
["Eruzione di Roccia"] = {
1283887,
1283889,
},
["[DNT] Aura Never Secret Test Spell"] = {
1283888,
},
["Creazione Griglia - Pezzo di Muro"] = {
1283890,
},
["Roccia Molto Grande"] = {
1283893,
},
["[DNT] Aura Always Secret Test Spell"] = {
1283894,
},
["[DNT] Spell Cast Always Secret Test Spell"] = {
1283895,
},
["[DNT] Spell Cast Never Secret Test Spell"] = {
1283896,
},
["12.0.5 Prop Hunt - Winner's Podium - LABEL - Last Hider Traveled"] = {
1283898,
},
["12.0.5 Prop Hunt - Winner's Podium - LABEL - Highest Hider Traveled"] = {
1283900,
},
["[DNT] Hawkstrider Packs"] = {
1283902,
},
["Invasione della Nemesi"] = {
1283918,
},
["Uso Ingresso Posteriore Hotel"] = {
1283927,
},
["[DNT] Accept Treats"] = {
1283931,
},
["Magia Condensata"] = {
1283942,
},
["Potenziamento Purificatore"] = {
1283944,
},
["Abbondanza di Salute"] = {
1283946,
},
["Magie Rapide"] = {
1283947,
},
["In Sella e Via"] = {
1283948,
},
["Resilienza Rituale"] = {
1283951,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Cancel Spawn Spell"] = {
1283953,
},
["12.1 Delves - TwilightsBlade01 - V04 - T1 Melee Dupe: Spawn Spell"] = {
1283957,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron 2: Throw Ingredient"] = {
1283967,
},
["Potere del Rituale"] = {
1283983,
},
["Boss dello Sciame Famelico"] = {
1283997,
},
["<DNT> Future Power"] = {
1284003,
1284004,
1284135,
1284136,
1284142,
1284143,
1284149,
1284150,
1284157,
1284158,
1284161,
1284162,
},
["Trasporto Cesto"] = {
1284028,
},
["Pozzo Spiranima"] = {
1284032,
1285620,
1285623,
1300735,
},
["Rito Spiranima"] = {
1284033,
1288780,
1290407,
},
["Rabbia Districata"] = {
1284034,
},
["Teletrasporto: Uldaman"] = {
1284037,
},
["[DNT] Dead Fish Poison Cosmetic"] = {
1284047,
},
["[DNT] Push Loot: Zapgut Gland"] = {
1284051,
},
["[DNT] Ping Zapgut Gland"] = {
1284052,
},
["[DNT] Summon Zapgut Gland"] = {
1284053,
},
["[DNT] Zapgut Gland Cosmetic"] = {
1284057,
},
["[DNT] Create Area Trigger @ Eel Dest"] = {
1284058,
},
["Ondata di Radiazione"] = {
1284059,
},
["[DNT] Push Loot: Zapgut Gland - Dummy Missile"] = {
1284065,
},
["Riflessi Dissonanti"] = {
1284081,
},
["Riflesso Dissonante"] = {
1284082,
1289906,
},
["[DNT] Alliance Pup Guardian"] = {
1284088,
},
["Cucciolo a Spasso"] = {
1284089,
1284100,
1291661,
1306222,
1306223,
},
["Mount Fix Up (DNT)"] = {
1284090,
},
["Nebulosa Vincolante"] = {
1284101,
1284104,
1284105,
1284106,
},
["[DNT] Horde Pup Guardian"] = {
1284099,
},
["Raffica di Possessioni"] = {
1284103,
1292055,
1306988,
},
["Colpi Dissacranti"] = {
1284110,
},
["Vuoto Interiore Parziale"] = {
1284120,
},
["Vuoto Interiore Totale"] = {
1284121,
},
["Vuoto Interiore ASSOLUTO"] = {
1284122,
},
["Presa del Tentacolo"] = {
1284130,
},
["Crescita Lenta"] = {
1284131,
},
["Cadaveri Rinsecchiti"] = {
1284132,
},
["Antitossine"] = {
1284133,
},
["Consegna Pergamena"] = {
1284134,
},
["Interferenza del Dono"] = {
1284137,
},
["Scambio di Beneficio"] = {
1284138,
},
["Protezione Opprimente"] = {
1284139,
},
["Versatilità Rituale"] = {
1284141,
},
["Sotto i Sorveglianti"] = {
1284144,
},
["Battaglia Generale"] = {
1284145,
},
["Farsi gli Affari Propri"] = {
1284146,
},
["Rimozione Pericolosa"] = {
1284147,
},
["Trasparenza Spirituale"] = {
1284151,
},
["Magie Inverse"] = {
1284152,
},
["Equilibrio dello Stendardo"] = {
1284153,
},
["Mettersi Contro un Esercito"] = {
1284154,
},
["Prestanza Rituale"] = {
1284155,
},
["Coscienza Mentale"] = {
1284160,
},
["Magie Meno Opprimenti"] = {
1284163,
},
["[DNT] Interstitial 02 - Complete"] = {
1284170,
},
["Intervalli Magici"] = {
1284171,
},
["Pericoli Aggiuntivi"] = {
1284172,
},
["Pericoli Ridotti"] = {
1284173,
},
["Caccia di Profondità al Tesoro"] = {
1284174,
},
["Tesoro Travolgente"] = {
1284175,
},
["[DNT] Arm Clue"] = {
1284184,
},
["[DNT] Collar Clue"] = {
1284185,
},
["Apparizione Fantasma"] = {
1284186,
},
["Aura: Possibile Cliccare Squame"] = {
1284187,
},
["Aura: Possibile Cliccare Interiora"] = {
1284188,
},
["Aura: Possibile Cliccare Perla"] = {
1284189,
},
["Mistura Acre"] = {
1284190,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron 3: Throw Ingredient"] = {
1284218,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron 5: Throw Ingredient"] = {
1284219,
},
["Benedizione del Potere Abissale"] = {
1284220,
},
["Potenza Abissale"] = {
1284226,
1284227,
},
["[DNT] Flag Havoc Tracking Event"] = {
1284233,
},
["Coagulo Velenoso"] = {
1284252,
1284429,
1284454,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Missile, Boot"] = {
1284283,
},
["Push Loot Hastily Written Note J (DNT)"] = {
1284284,
},
["Push Loot Hastily Written Note N (DNT)"] = {
1284285,
},
["Push Appropriate Letter (DNT)"] = {
1284286,
},
["[DNT] Talking Head: Scenario C4 S4"] = {
1284301,
},
["Lancio sul Fuoco"] = {
1284304,
},
["Aggiunta Ingredienti"] = {
1284342,
},
["[DNT] Ingredient Ping"] = {
1284354,
},
["[DNT] Ofi Summon"] = {
1284360,
},
["[DNT] No more Ofi"] = {
1284364,
},
["Preparazione Uovo"] = {
1284378,
},
["Pulcini"] = {
1284380,
},
["[DNT] Cosmetic Poof"] = {
1284387,
},
["[DNT] Ping Friends"] = {
1284388,
},
["Summoning VFX [DNT]"] = {
1284390,
},
["Shrine Missiles VFX [DNT]"] = {
1284391,
},
["Activate Summoning 1 [DNT]"] = {
1284392,
},
["Activate Summoning 2 [DNT]"] = {
1284393,
},
["Summoned Skeleton VFX [DNT]"] = {
1284395,
},
["Summoning Unit VFX [DNT]"] = {
1284396,
},
["Wave Event Convo 0 [DNT]"] = {
1284397,
},
["Vigore degli Amani"] = {
1284399,
},
["Play StayAwhile ERP 1 [DNT]"] = {
1284412,
},
["Play StayAwhile ERP 2 [DNT]"] = {
1284413,
},
["Play StayAwhile TRO 2 [DNT]"] = {
1284414,
},
["Play StayAwhile TRO 1 [DNT]"] = {
1284415,
},
["Abandon Quest / Complete Quest [DNT]"] = {
1284417,
},
["Cancel Tracker [DNT]"] = {
1284418,
},
["KC: 50% Bar Fill [DNT]"] = {
1284420,
},
["Gocce Tossiche"] = {
1284441,
1284443,
1284444,
1284447,
1284449,
1285799,
},
["Giocattolo Preferito"] = {
1284438,
},
["Contusione Potenziante"] = {
1284458,
1284459,
},
["[DNT]Bronze Affix Marker Spell"] = {
1284462,
},
["[DNT]Bronze Affix Odd Week Marker Aura"] = {
1284464,
},
["[DNT]Bronze Affix Even Week Marker Aura"] = {
1284465,
},
["Sangue Ammorbato"] = {
1284484,
},
["Tutorial Nucleo del Vuoto Nebuloso Accettato"] = {
1284478,
},
["Iniezione di Sanguemarcio"] = {
1284487,
},
["Marchio dell'Acido"] = {
1284494,
1284499,
},
["[DNT] BOSS 02 Aura"] = {
1284496,
},
["[DNT] BOSS 03 Aura"] = {
1284498,
},
["[DNT] BOSS 01 Teleport"] = {
1284507,
},
["[DNT] BOSS 02 Teleport"] = {
1284508,
},
["[DNT] BOSS 03 Teleport"] = {
1284509,
},
["[DNT] Destroy Priestess"] = {
1284518,
},
["[DNT] Encounter Event"] = {
1284520,
1285655,
1288553,
1289688,
1289997,
},
["[DNT] BOSS Stun"] = {
1284537,
},
["Evaluate [DNT]"] = {
1284538,
1291406,
},
["[DNT] Ping Trolls"] = {
1284544,
},
["Trasporto Melma Velenosa"] = {
1284546,
},
["Lancio Melma Velenosa"] = {
1284553,
},
["[DNT] Cancel Sniffenseeker Guardian"] = {
1284555,
},
["Vapore Tossico"] = {
1284563,
},
["[DNT] Cosmetic Venom Missile"] = {
1284562,
1284565,
1284585,
},
["[DNT] Circle Visual"] = {
1284568,
1284603,
},
["[DNT] Venomancer Cosmetic"] = {
1284570,
},
["[DNT] Reward Controller"] = {
1284571,
},
["Larva Morta"] = {
1284572,
},
["[DNT] Cancel Vehicle Auras"] = {
1284581,
},
["Trasporto Urna Spirituale"] = {
1284587,
},
["Stasi Vetriolica"] = {
1284610,
1284626,
1284719,
1284721,
1284735,
1284736,
},
["Tossine Elicoidali"] = {
1284799,
1284801,
1284802,
1284810,
1284940,
1288336,
1288341,
1301781,
1301782,
1301853,
1301854,
},
["[DNT] Unlocking"] = {
1284593,
},
["Lancio Urna Spirituale"] = {
1284596,
1284657,
},
["Nullaeus Spawn [DNT]"] = {
1284598,
},
["[DNT] Wild Witch Controller"] = {
1284600,
},
["Doomsayer Advert (DNT)"] = {
1284605,
},
["Trasporto Uovo Pietrificato"] = {
1284624,
},
["Lancio Uovo Pietrificato"] = {
1284629,
},
["[DNT] Lumber Mailer"] = {
1284630,
},
["[DNT] Send Mailer"] = {
1284637,
1284681,
1284682,
1284683,
1284684,
1284685,
1284686,
1284687,
1284688,
1284690,
1284691,
1284692,
},
["Cataclisma Cinereo Dorato"] = {
1284656,
},
["Melma Velenosa"] = {
1284651,
},
["Bloodsoaked FX"] = {
1284653,
},
["Uovo Pietrificato"] = {
1284654,
},
["Lancio Melma"] = {
1284660,
},
["Morte Familiare"] = {
1284662,
},
["Abbeveramento"] = {
1284663,
},
["Push event01 [DNT]"] = {
1284673,
},
["Push event02 [DNT]"] = {
1284674,
},
["Push event03 [DNT]"] = {
1284675,
},
["Push event04 [DNT]"] = {
1284676,
},
["[DNT] Teleport inside Temple"] = {
1284693,
1284694,
1284695,
},
["[DNT] All Objectives Complete"] = {
1284704,
},
["[DNT] Cancel Vehicle Auras + Teleport to Start"] = {
1284706,
},
["[DNT] First Area NOT Complete"] = {
1284707,
},
["Bomba di Mana Rimbalzante"] = {
1284714,
1284718,
},
["Pozza di Mana"] = {
1284715,
},
["Finta Magistrale"] = {
1284726,
1284730,
},
["Energia Vetriolica"] = {
1284729,
1285190,
},
["Condotto Instabile"] = {
1285384,
1285402,
},
["[DNT] Look At Testing - Ping Creature"] = {
1284742,
},
["Push Appropriate Convo (DNT)"] = {
1284755,
},
["Shrine Hex VFX [DNT]"] = {
1284757,
},
["Espulsione Tetra"] = {
1284785,
1284795,
},
["Espulsione Conflagrante"] = {
1284815,
},
["[DNT]Route Messaging"] = {
1284820,
1284821,
1284990,
},
["Matrice di Soppressione"] = {
1284933,
},
["[DNT]Lindormi Path Visual"] = {
1284944,
1284949,
},
["[DNT]Lindormi Path Visual (Missiles Version)"] = {
1284959,
1284960,
},
["[DNT] Conversation Start: Stage 02"] = {
1284974,
},
["[DNT] Conversation Start: Stage 02 -> Stage 03"] = {
1284975,
},
["Invio Gatto Perduto a Casa"] = {
1284979,
},
["[DNT] Cancel Conversations"] = {
1284982,
},
["Attivazione Scarica di Stordimento"] = {
1284991,
},
["+20 Pesca di Midnight"] = {
1284998,
},
["Endeavor Vendor [DNT]"] = {
1285005,
},
["[DNT] Collect lost animals"] = {
1285006,
},
["Rilascio Sfera dell'Anima"] = {
1285012,
1285597,
1285902,
1285946,
1291526,
1291527,
},
["Sfera dell'Anima"] = {
1285016,
1285029,
1285914,
1291523,
1291524,
1291572,
},
["Lancio di Jaina"] = {
1285045,
1285046,
1285048,
1285049,
},
["Evocazione: Volo Paranormale"] = {
1285050,
},
["Globo Gravitazionale"] = {
1285066,
},
["Initial Set Up Complete (DNT)"] = {
1286057,
},
["[DNT] Cosmetic Arrow Missile"] = {
1285125,
1285126,
1285127,
},
["[DNT] First Area Complete - Conversation"] = {
1285128,
},
["[DNT] Cancel Missiles"] = {
1285131,
},
["[DNT] Checkpoint Cosmetic Aura"] = {
1285136,
},
["Cuore di Spore di Fangorrido"] = {
1309012,
},
["[DNT] Ghost Effect"] = {
1285140,
},
["[DNT] Squish Eggs"] = {
1285142,
1285144,
},
["[DNT] Ramp Boost"] = {
1285143,
},
["Pericolo Acqua"] = {
1285145,
},
["Lancio Coltelli"] = {
1285148,
1285149,
1285150,
1285153,
1285167,
1285168,
1285169,
1285171,
1285396,
1295429,
},
["[DNT] Summon Spider - Knockback"] = {
1285152,
},
["[DNT] Smash Cosmetic Aura"] = {
1285154,
},
["[DNT] Smash Cover"] = {
1285156,
1293728,
},
["[DNT] Smash Jump Charge"] = {
1285157,
1293724,
},
["Celerità Postale"] = {
1285160,
},
["Nullify Guardian Attacks on Creature [DNT]"] = {
1285170,
},
["[DNT] Knife Visual"] = {
1285172,
},
["[DNT] Investigate Dagger"] = {
1285185,
},
["Generator - Aqir Egg - Summon Larva"] = {
1285194,
1285195,
1285200,
},
["[DNT] Talking Head: Scenario C1 S3"] = {
1285208,
},
["Invio Raptor Perduti a Casa"] = {
1285373,
},
["[DNT] Gathering Credit"] = {
1285382,
},
["Cacciatore di Demoni Iniziale"] = {
1285383,
},
["[DNT] Movement Test"] = {
1285391,
},
["Velo del Domanaar"] = {
1285392,
},
["[DNT] Smash Target Warning"] = {
1285399,
},
["Strappo del Velo"] = {
1285401,
1285404,
1297522,
},
["Consapevolezza del Domanaar"] = {
1285403,
},
["[DNT] Smash - Near Hit"] = {
1285406,
1293729,
},
["Preso dal Vuoto"] = {
1285418,
},
["[DNT] Homeowner is Present"] = {
1285424,
},
["[DNT] Weekly - Attend Gathering Area Aura"] = {
1285428,
},
["[DNT] Postal Race Complete - Cover"] = {
1285429,
1287479,
},
["[DNT] Go Go Go"] = {
1285431,
},
["[DNT] Blood+ Shadow Active Aura"] = {
1285456,
},
["[DNT] Snow Pile Interact"] = {
1285462,
},
["[DNT] Talking Head: Zul'Aman - Major 01 - Intro"] = {
1285466,
},
["[DNT] Elemental Progress Tracker - Player"] = {
1285467,
},
["Congelamento Totale"] = {
1285475,
},
["[DNT] Shadow + Fire Fountain Active Aura"] = {
1285483,
},
["[DNT] Cosmetic Spawnin Missile"] = {
1285484,
1285501,
},
["[DNT] Magic Snow Pile"] = {
1285485,
},
["Cascata Cosmica"] = {
1285580,
},
["Collare del Vuoto"] = {
1285496,
},
["Morsi Frenetici"] = {
1285499,
1286034,
},
["On Public Scenario 01 (DNT)"] = {
1285502,
},
["[DNT] Ramp Boost - Air Control"] = {
1285568,
},
["Passo a Rottadicollo"] = {
1285571,
},
["A Tutta Velocità"] = {
1285572,
},
["[DNT] Ley Lightning Visual"] = {
1285575,
},
["[DNT] Throwing Mail - Aura"] = {
1285577,
},
["[DNT] Active Fountain Aura"] = {
1285578,
1289049,
},
["[DNT] Speed Boost Charge"] = {
1285601,
},
["Faction Override - Horde to Alliance (DNT)"] = {
1285603,
},
["[DNT] Teleport to Base at End of Lorewalk"] = {
1285608,
},
["Ritorno alla Forma"] = {
1285609,
1285611,
1315104,
1315106,
},
["Guglia del Nexus"] = {
1285621,
},
["Balzo al Suolo"] = {
1285628,
},
["Sforzo Potenziato"] = {
1285629,
},
["[DNT] Tick - Spawn Idle"] = {
1285632,
},
["[DNT]Show Icons On Map"] = {
1285638,
},
["Marcia del Terrore"] = {
1285640,
1285643,
1285697,
1285711,
1285743,
1289900,
1297435,
1297437,
1312865,
1312866,
},
["Scorta Cucciolo di Kapara"] = {
1285642,
},
["Play StayAwhile AKW - 2 [DNT]"] = {
1285648,
},
["Play StayAwhile AKW - 1 [DNT]"] = {
1285649,
},
["Borsa Sospettosamente Mobile"] = {
1285650,
},
["Play TLS [DNT]"] = {
1285658,
1285675,
1296970,
1297097,
1297315,
1297347,
},
["Lancio di Tyr"] = {
1285666,
1285667,
1285668,
1285670,
1302913,
1302915,
1302916,
1302923,
1302924,
1302925,
},
["Corsa Potenziata"] = {
1285669,
1285686,
},
["Nascosto nella Borsa!"] = {
1285671,
},
["Annullamento Nascosto nella Borsa!"] = {
1285673,
},
["Accensione Spiranima"] = {
1285681,
1290569,
1293660,
1293664,
},
["[DNT] Klaxid Idle"] = {
1285682,
},
["[DNT] Arcane Aura"] = {
1285689,
},
["[DNT] Nexus Charged"] = {
1285690,
},
["[DNT] Siphoid Idle"] = {
1285694,
},
["Torio Abbagliante"] = {
1285705,
},
["[DNT] Ethereal Trail Aura"] = {
1285706,
},
["[DNT] Whirlwind Hazard"] = {
1285730,
1285731,
},
["Maelstrom Ululante"] = {
1301549,
1309058,
},
["Caduta Lenta + Caduta Sicura"] = {
1285736,
},
["Agguato Famelico"] = {
1285744,
1285746,
1285791,
},
["Fuga Serpeggiante"] = {
1285752,
1285759,
},
["Impatto Fuga Serpeggiante"] = {
1285753,
1285760,
},
["Fuga dei Serpenti!"] = {
1285755,
1285762,
},
["[DNT] Cosmetic Cast - Shadow"] = {
1285764,
1285765,
1285769,
1285802,
1286363,
1291456,
},
["[DNT] Highlight Sprint"] = {
1285767,
},
["Annulla Fotocamera Pin-o-Matic"] = {
1285768,
},
["RIUTILIZZO"] = {
1285773,
},
["Rilascio Bestie"] = {
1285794,
},
["12.1 Ulatek -  Campaign - Ch 1 - Cosmetic - Poison Beam Channel (RRN)"] = {
1285803,
},
["Pulizia Giocattolo"] = {
1285809,
},
["Evocazione Droni"] = {
1285810,
},
["[DNT][Not show]"] = {
1285822,
},
["[DNT] Toss Battery - Pylon Self Damage"] = {
1285837,
},
["Manifestazione del Terrore"] = {
1285840,
1285842,
1285844,
1285846,
1290316,
1308729,
},
["Inattaccabile"] = {
1285847,
},
["[DNT] Race Start"] = {
1285880,
1285881,
1293777,
1293779,
1293795,
},
["Fine Corsa"] = {
1285882,
},
["[DNT] Speed Zone"] = {
1285884,
},
["[DNT] Race Cancel"] = {
1285888,
},
["[DNT] Player On Race Course"] = {
1285889,
},
["Ritorno sul Percorso!"] = {
1285890,
},
["Event Send Test (DNT)"] = {
1285891,
},
["[DNT] Ping Sprint Charge Bunny"] = {
1285893,
},
["[DNT] Speed Pickup Cosmetic"] = {
1285899,
},
["Fixate Trigger"] = {
1285906,
},
["Modalità Cornice Ritratto"] = {
1285910,
},
["Ossessione Snervante"] = {
1285911,
1286178,
1298229,
1309403,
1310745,
1311682,
1311976,
1312635,
1312854,
},
["Modalità Cornice Quadrata"] = {
1285913,
},
["[DNT] Course Boundary 01"] = {
1285916,
},
["12.0.1 Devourer - Q07 - Override Name (SMART) [DNT]"] = {
1285917,
},
["Lancio Titani"] = {
1285927,
1285928,
1285929,
1285930,
},
["Void - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1285932,
},
["Esplosione Scialuppa"] = {
1285966,
1297371,
},
["Evocazioni Spettrali"] = {
1285971,
1286136,
},
["Evocazione: Spettri"] = {
1285972,
},
["Impeto Caustico"] = {
1285985,
},
["Missili di Veleno"] = {
1285980,
1289232,
1289241,
1289242,
1289243,
1295016,
1295021,
1295026,
1295027,
1295030,
},
["[DNT] Cosmetic - Shoot Bow and Set on Fire"] = {
1285993,
},
["Rune Vantus Perfezionate"] = {
1286013,
},
["Missive Perfezionate"] = {
1286014,
},
["Pestatura Perfezionata"] = {
1286015,
},
["Inchiostri Perfezionati"] = {
1286016,
},
["Contratti Perfezionati"] = {
1286017,
},
["Cifrari Perfezionati"] = {
1286018,
},
["[DNT] Aura - Collision"] = {
1286019,
},
["[DNT] Summon - Collision"] = {
1286020,
},
["Riparo"] = {
1286033,
1296226,
},
["[DNT] Cancel All"] = {
1286035,
},
["[DNT] Dirty Dogs"] = {
1286053,
},
["Kill Credit (DNT) + Hog Aggro"] = {
1286054,
},
["Teletrasporto: Tol Dagor O Base del Cammino della Storia"] = {
1286061,
},
["[DNT]Visual Improvement Aura"] = {
1286068,
},
["[DNT] Teleport to Uldaman"] = {
1286069,
},
["Mostra Meccanismo"] = {
1286088,
1286091,
},
["Aqir Spawn Action Cleanup (DNT)"] = {
1286093,
},
["[DNT] 12.1 Ulatek -  Campaign - Ch 1 - Cosmetic - Poison Beam Channel - Ulatek (RRN)"] = {
1286098,
},
["Kill Credit & Teleport (DNT)"] = {
1286103,
},
["Play movie [DNT]"] = {
1286108,
},
["Modifica Proporzioni Aspetto"] = {
1286105,
},
["[DNT] Old dont use"] = {
1286107,
},
["[DNT] Volitile Titan - Unstable Aura"] = {
1286129,
},
["[DNT] Fountain Type Visual Aura"] = {
1286130,
1286131,
1286132,
},
["[DNT] Runner Speed Boost + Cosmetic"] = {
1286147,
},
["[DNT] Runner Speed Boost Periodic"] = {
1286148,
},
["[DNT] Immune to Smash"] = {
1286149,
},
["[DNT] Frostbolt Target"] = {
1286159,
},
["Decadimento Frenetico"] = {
1286161,
1286168,
},
["Di Pietra!"] = {
1286180,
},
["Portale per Lunargenta"] = {
1286187,
},
["Generator - Aqir Larva - Mature into Drone"] = {
1286191,
},
["Generator - Aqir Egg - Summon Larva - Larva Aura"] = {
1286193,
1286235,
},
["Di Pietra 2!"] = {
1286198,
},
["Generator - Aqir Larva - Mature into Scarab"] = {
1286202,
},
["Invio Controllo"] = {
1286228,
},
["[DNT] Add to Scenario Big One"] = {
1286249,
},
["[DNT] Shadow Barrier"] = {
1286250,
1312875,
1317725,
1320510,
},
["[DNT] Abandon Q1"] = {
1286265,
},
["[DNT] Root Ghost"] = {
1286267,
},
["[DNT]Died and summon a ghost"] = {
1286268,
},
["Attivazione Rilevamento Fantasmi"] = {
1286269,
},
["[DNT] Cosmetic battle roar"] = {
1286270,
},
["Inseguimento Vendicativo"] = {
1286272,
1286274,
},
["[DNT] Cam Shake"] = {
1286302,
},
["Cosmetic - On Fire - 3 seconds current target [DNT]"] = {
1286307,
},
["Zannascura"] = {
1286308,
1286310,
1286324,
1286326,
},
["[DNT] Medium Event Selector"] = {
1286313,
},
["Ritardo Dissoluzione e Trasporto"] = {
1286314,
},
["Bastone delle Catene"] = {
1286315,
},
["Trasporto Bastone delle Catene"] = {
1286317,
1287067,
},
["[DNT Poison Breath"] = {
1286321,
},
["Scenario 01 Aura (DNT)"] = {
1286322,
},
["DNT - Shadowguard"] = {
1286328,
},
["DNT - Ethereal"] = {
1286329,
},
["Conto alla Rovescia all'Uscita"] = {
1286331,
},
["Carry Staff of Shackles [DNT]"] = {
1286332,
},
["Bonus Event (DNT)"] = {
1286336,
},
["Play conversation  [DNT]"] = {
1286341,
},
["The Stormwind Extraction Scenario Launch [DNT]"] = {
1286348,
},
["Reazione Sanguigna"] = {
1286355,
1291547,
},
["Trasporto Bastone del Veleno"] = {
1286359,
1286364,
},
["Bastone del Veleno"] = {
1286360,
},
["[DNT]  Fire + Blood Active Aura"] = {
1286365,
},
["Reazione Bruciante"] = {
1286368,
},
["Gocciolio Vile"] = {
1286369,
1286775,
1294652,
},
["[DNT] Shadow Fountain Pool"] = {
1286384,
},
["Accesso Archivi"] = {
1286385,
1286387,
1292074,
},
["Medicato di Recente"] = {
1286395,
1286401,
},
["Lamento di Terrore"] = {
1308011,
},
["Cosmic Void Poof [DNT]"] = {
1286405,
},
["Elusione del Fulmine"] = {
1286423,
1286428,
},
["[DNT] Profaned Sarcophagus Aura"] = {
1286429,
1286432,
},
["[DNT] Lightning"] = {
1286430,
1286431,
1286433,
},
["Danzatore Fulminante"] = {
1286434,
},
["Ghigno Spettrale"] = {
1286449,
1286498,
1310751,
},
["[DNT] 12.0 - Housing - Endeavors - Kun Lai - Spline Switch - Horde (RPS)"] = {
1286445,
},
["[DNT] Storyteller Conversation"] = {
1286450,
},
["[DNT] 12.0 - Housing - Endeavors - Kun Lai - Spline Switch - Alliance (RPS)"] = {
1286459,
},
["Benedizione della Vittoria Tenace"] = {
1286499,
},
["Spiranima Perfido"] = {
1286503,
},
["[DNT] Cosmetic Area Necrotic"] = {
1286505,
},
["[DNT] Add to Ritual Event"] = {
1286524,
1286528,
},
["[DNT] Venom Empowered Cosmetic"] = {
1286538,
1286544,
},
["[DNT] Cosmetic Channel - WAChant"] = {
1286539,
},
["[DNT] 12.0.5 Prop Hunt - End of Game, after looting reward chest (object)"] = {
1286550,
},
["[DNT] Remove Guardian Pup Aura"] = {
1286551,
},
["[DNT] RP Ongoing"] = {
1286555,
1286556,
},
["[DNT] Kill Credit: Barricade"] = {
1286561,
},
["[DNT] Fake You Guardian"] = {
1286564,
},
["[DNT] Fake You Guardian Aura - Alliance"] = {
1286567,
},
["Fenditura Spalancata"] = {
1286572,
},
["[DNT] Serpent-Caller Cosmetic"] = {
1286579,
},
["Toast Complete (DNT)"] = {
1286581,
1288515,
},
["Borsello di Emblemi della Nebbia del Veterano"] = {
1296002,
},
["Rabbia degli Aqir"] = {
1286619,
},
["Scissione del Grumo"] = {
1286621,
1286622,
1286626,
1286627,
1286630,
1286631,
},
["[DNT]Highlight + Quest DoT"] = {
1286624,
},
["[DNT] Teleport to Dalaran"] = {
1286625,
},
["Orsacchiotto"] = {
1289605,
1289806,
},
["[DNT] Spawn VFX"] = {
1286649,
},
["[DNT] Is Spawngroup Alive - Periodic"] = {
1286650,
},
["[DNT] Is Spawngroup Alive - Ping"] = {
1286651,
},
["[DNT] Citizens of Dalaran!"] = {
1286652,
},
["[DNT] Ping Brann"] = {
1286656,
1286657,
1290326,
1290328,
},
["Potere Preso In Prestito Dal Cantastorie"] = {
1286663,
},
["Termine Possessione"] = {
1286662,
1307883,
},
["Monete Illusorie"] = {
1286664,
},
["Teletrasporto: Esterno del Cancello Occidentale"] = {
1286676,
},
["Teletrasporto: Interno del Cancello Occidentale"] = {
1286678,
},
["[DNT] Spirit Flame Dunk"] = {
1286679,
1289315,
},
["Vivificazione dello Spirito"] = {
1286681,
1289369,
},
["[DNT] Add to Major01"] = {
1286684,
},
["Raccolta Banco di Pesci"] = {
1286691,
1286697,
1286698,
},
["Broken Amani Urn - Treasure Tracking"] = {
1286695,
},
["Pesca dei Pescatori dell'Abisso"] = {
1286703,
1286820,
1293613,
1293615,
1293618,
},
["Bolla dell'Abisso"] = {
1289603,
},
["Evocazione: Bolla dell'Abisso"] = {
1286705,
},
["On Boss Finale Scenario 01 (DNT)"] = {
1286707,
},
["Rallentamento Tossico"] = {
1286728,
1286731,
},
["A Tarnished Amani Glaive - Quest Tracking"] = {
1286732,
},
["Marchiato per il Sacrificio"] = {
1286734,
1291027,
1291030,
1291031,
},
["[DNT] Spirit Pyre Cosmetic"] = {
1286738,
},
["[DNT] Spirit Flame - Ping 01"] = {
1286739,
},
["[DNT] Spirit Flame - Ping 02"] = {
1286740,
},
["[DNT] Spirit Flame - Ping 03"] = {
1286741,
},
["[DNT] Spirit Flame - Bonfire Aura"] = {
1286742,
},
["[DNT] Summon Spirit Flame - Multi"] = {
1286750,
},
["[DNT] Summon Spirit Flame - Missile"] = {
1286751,
},
["Algalon"] = {
1286758,
1291177,
},
["[DNT] Summon Spirit Flame - Summon"] = {
1286759,
},
["[DNT] Spirit Flame - Summoned"] = {
1286761,
},
["Rituale Infuso d'Arcano"] = {
1286766,
},
["[DNT] Spirit Flame Summon - Ping"] = {
1286768,
},
["Supply Wagon Player Area Trigger [DNT]"] = {
1286771,
},
["[DNT] Summon Undead Buff - Multi"] = {
1286777,
},
["[DNT] Summon Undead Buff - Missile"] = {
1286779,
},
["[DNT] Summon Undead Buff - Summon"] = {
1286780,
},
["[DNT] Summon Vis"] = {
1286781,
},
["Scorta del Carro di Provviste"] = {
1286783,
},
["Trama Tremante"] = {
1286794,
1286843,
},
["[DNT] Spirit Flame - Bonfire Complete Aura"] = {
1286798,
},
["[DNT] Necromantic Blight Aura"] = {
1286821,
},
["Raccolta Bolla dell'Abisso"] = {
1286822,
},
["Imboscata del Branco"] = {
1286825,
},
["Annullamento Bombardiere"] = {
1286826,
1293619,
},
["Segnale Bolla di Pesca - Sparizione"] = {
1286830,
},
["Jaktu's Cursed Blade - Quest Tracking"] = {
1286836,
},
["Vincolo Tombale"] = {
1286837,
1286840,
},
["[DNT] Fire Dunk"] = {
1286844,
1286845,
},
["Infestazione Frigida"] = {
1286853,
1286861,
1286888,
1286891,
},
["[DNT] Fire Dissolve + transform invis stalker"] = {
1286848,
},
["Serpenti Cadavere Esplosivi"] = {
1286849,
},
["[DNT] Score - Fish Points V2"] = {
1286862,
},
["Profilo di Squadra"] = {
1286865,
},
["Carro di Provviste in Pericolo"] = {
1286870,
},
["Risata di Jaktu - Evento"] = {
1286879,
},
["Cast Feign Death (Poison FX)"] = {
1286882,
},
["Bombatetra"] = {
1286901,
1310881,
},
["Aura Spettrale"] = {
1286911,
},
["Velo del Crepuscolo"] = {
1286912,
},
["Tramonto Eterno"] = {
1310752,
1313534,
},
["Boss Finale Toast Complete (DNT)"] = {
1286920,
},
["Fiamme Glaciali"] = {
1286921,
1294562,
},
["Transfer into Scenario (DNT)"] = {
1286939,
1298359,
},
["Transfer back to Overworld (DNT)"] = {
1286941,
},
["Gancio dei Pescatori"] = {
1286943,
},
["Boa di Spore"] = {
1286950,
},
["[DNT] Test Screen Effect"] = {
1286952,
},
["[DNT] Test NPC Aura"] = {
1286956,
},
["d 12.0.7 Showdowns - Naigtal - Nagle Pool - WQ Floating Shroom Jump"] = {
1286962,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Visual"] = {
1286965,
},
["[DNT] Angler Grapple"] = {
1286968,
1287277,
1287279,
1289749,
1289752,
1289753,
1294265,
1294266,
},
["Marchio del Signore del Maleficio"] = {
1286971,
},
["Loa Trinket - Quest Tracking"] = {
1286976,
},
["School of Fish - Visual"] = {
1286981,
},
["Forniture per Riparazioni"] = {
1286983,
1287019,
1288212,
},
["Corda d'Arpione - Carica a Salto"] = {
1286995,
1293633,
},
["[DNT] Remove Item - Loa Trinket"] = {
1287016,
},
["Marea Velenosa"] = {
1287023,
1287024,
1288076,
1288078,
1288082,
1297613,
1297614,
1297616,
1313101,
1313109,
},
["12.1 Ulatek - Faction Feature - Temple - Major Event 02 - Repair Supplies 03 - Heal % [DNT]"] = {
1287030,
},
["[DNT] Fish - Glow Aura"] = {
1287031,
},
["Posizionamento Bastone del Veleno"] = {
1287040,
1287048,
},
["Cultista Latente"] = {
1287060,
1287198,
1287264,
1289180,
1289182,
1289183,
1289184,
1289985,
1307936,
},
["Posizionamento Bastone delle Catene"] = {
1287061,
1287062,
},
["Bastone dei Serpenti"] = {
1287066,
},
["Place Staff of Serpents [DNT]"] = {
1287068,
},
["Posizionamento Bastone dei Serpenti"] = {
1287069,
},
["Grazia del Loa"] = {
1287070,
},
["Protezione Aggiuntiva"] = {
1287079,
},
["Forgotten Mask - Quest Tracking"] = {
1287084,
},
["Cracked Skull - Quest Tracking"] = {
1287092,
},
["[DNT] Damaged Loa Trinket - Quest Tracking"] = {
1287097,
},
["Trasporto Bastone dei Serpenti"] = {
1287098,
1287163,
},
["Barriera Elementale"] = {
1287117,
},
["Riempimento Vita"] = {
1287119,
},
["[DNT] Shadow Fountain Pool area trigger"] = {
1287144,
},
["Reazione Ombrosa"] = {
1287145,
1287146,
},
["Fiamme Turbinanti"] = {
1287147,
1294018,
1294020,
},
["Ghiaccio Turbinante"] = {
1287148,
1294073,
1294074,
},
["Rituale del Vigore"] = {
1287153,
},
["[DNT] Banners of Might - Reduce Stack"] = {
1287154,
1288084,
},
["Strappo dei Cavi"] = {
1287159,
1288140,
},
["[DNT] Snake Shoulders"] = {
1287164,
},
["Cavi Strappati"] = {
1287166,
1288139,
},
["[DNT] Speak to Dying Warrior"] = {
1287167,
},
["Cuore di Med'jai"] = {
1287170,
},
["[DNT] Speak to Vengeful Spirit"] = {
1287179,
1289526,
},
["[DNT] Frost Grub Spawn Aura"] = {
1287188,
},
["Rinnovo del Serpente"] = {
1287189,
1312144,
1312145,
},
["Inspiration Banner - Area Trigger Visual [DNT]"] = {
1287192,
},
["[DNT] Signal Self"] = {
1287194,
},
["Pioggia di Sputi Nociva"] = {
1287195,
1287223,
},
["[DNT] Enrage"] = {
1287197,
1287212,
},
["Tossina Ammorbata"] = {
1287200,
1287222,
},
["[DNT] Speak to Scout"] = {
1287202,
},
["Marchiato dalla Brace"] = {
1287209,
1289240,
1289252,
},
["[DNT] Riding Yak - Summon 2"] = {
1287214,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Visual (Purple)"] = {
1287237,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump (Purple)"] = {
1287238,
},
["Spire Spettrali"] = {
1300012,
1300530,
},
["[DNT]Boss 1 Jump Charge"] = {
1287251,
1287253,
},
["[DNT] Gorger Mining"] = {
1287259,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump (Horizontal)"] = {
1287261,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump Visual (Horizontal)"] = {
1287262,
},
["Santuario delle Catene"] = {
1287269,
},
["Estrazione Digrignante"] = {
1287551,
1287553,
1287578,
1287878,
1287899,
1288784,
},
["[DNT] Mauler Digging"] = {
1287281,
},
["[DNT] Void Cosmic Precast Base State"] = {
1287283,
},
["Possessione di Zul'jan"] = {
1287284,
1287290,
1287673,
},
["Forza di Sargeras"] = {
1287291,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso"] = {
1287292,
},
["Slancio Venefico"] = {
1287312,
1287314,
1287316,
1287320,
},
["Squarciamento dell'Essenza"] = {
1287426,
1287983,
1287987,
},
["Detonazione di Gelo"] = {
1287815,
},
["Fessura di Gelo"] = {
1287337,
1287343,
1306285,
},
["[DNT] Player In Area"] = {
1287363,
},
["[DNT] React - Trigger"] = {
1287364,
},
["[DNT] React"] = {
1287365,
},
["[DNT] Flag Cooldown Quest"] = {
1287382,
},
["[DNT] Clear Cooldown Quest"] = {
1287383,
},
["[DNT] Adoption!"] = {
1287386,
},
["[DNT] Delayed Adoption"] = {
1287387,
},
["[DNT] Denied Adoption"] = {
1287388,
},
["[DNT] Diver - Boss Despawn"] = {
1287392,
1287393,
},
["[DNT] Cancel Guardian Pup"] = {
1287399,
},
["Ricarica di Fiato"] = {
1287404,
1287408,
},
["Riserva di Fiato - Aumento di 30"] = {
1287405,
},
["[DNT] Breath Refill B"] = {
1287406,
},
["[DNT] Breath Refill C"] = {
1287407,
},
["Precaricamento Allenamento"] = {
1287409,
1287410,
1287411,
1287412,
},
["Mostro della Barriera B3"] = {
1287415,
1287432,
},
["Mostro della Barriera B"] = {
1287416,
1287441,
},
["Mostro della Barriera C"] = {
1287423,
1287424,
},
["Globi Toccati dal Vuoto"] = {
1287425,
},
["Mostro della Barriera B2"] = {
1287429,
1287442,
},
["Vuoto Infranto"] = {
1287451,
},
["Supply Wagon Destination - Circle + Arrow [DNT]"] = {
1287473,
},
["[DNT] Summon Soulcoiler Soul - Missile"] = {
1287481,
},
["[DNT] Summon Soulcoiler Soul - Summon"] = {
1287482,
},
["Annientamento dell'Anima"] = {
1287486,
},
["Ping Soulcoiler Soul [DNT]"] = {
1287487,
},
["[DNT] Cancel Client Scene Aura"] = {
1287494,
},
["Scatto Aereo"] = {
1287500,
},
["[DNT] Destroying"] = {
1287501,
},
["Urto d'Uovo"] = {
1287505,
},
["send event (DNT)"] = {
1287510,
1287712,
},
["Spawn Feather [DNT]"] = {
1287532,
},
["Avanzata Tombale"] = {
1287558,
1288792,
},
["[DNT] Create Orange Swamp Leech"] = {
1287538,
},
["Cosmetico - Esplosione del Vuoto"] = {
1287554,
},
["Runa della Persistenza"] = {
1287555,
},
["Destroy Repair Supplies Items [DNT]"] = {
1287556,
},
["Evocazioni Oscure"] = {
1287562,
},
["Richiamo della Schiusa"] = {
1287563,
1287567,
1287577,
},
["Immagine Residua Arcana"] = {
1287566,
1287658,
1287694,
},
["Assalti Fulminanti"] = {
1287568,
1287575,
},
["Interruzione Possessione"] = {
1287572,
1287580,
},
["[DNT] Abandon Q3"] = {
1287589,
},
["[DNT] Abandon Q2"] = {
1287590,
},
["Rimbalzo Elastico"] = {
1287591,
},
["[DNT] Create Red Snap Lizard"] = {
1287604,
},
["[DNT] Create Green Python"] = {
1287605,
},
["[DNT] Create Blue Swamp Toad"] = {
1287606,
},
["[DNT] Create Dark Ferret"] = {
1287607,
},
["[DNT] Create Dark Capybara"] = {
1287608,
},
["[DNT] Create Yellow Python"] = {
1287609,
},
["[DNT] Create Caustic Writhling"] = {
1287610,
},
["Lancia Rituale Perduta"] = {
1287611,
1287703,
},
["Telecinesi di Pietra"] = {
1287615,
1287616,
1287636,
1288330,
1288331,
},
["[DNT] Time of Day - Midnight"] = {
1287630,
},
["Diffusione Corrosiva"] = {
1287641,
1287642,
1287644,
1287660,
1287661,
},
["[DNT] Collar"] = {
1287646,
},
["Colosso Scatenato"] = {
1287655,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso Missle/Beam"] = {
1287657,
},
["Troppa Furia per Morire"] = {
1287666,
},
["[DNT] Jan'alai"] = {
1287668,
},
["Esalazione di Morte"] = {
1287670,
},
["[DNT] Talking Head: Scenario C4 S3"] = {
1287674,
},
["Sete del Loa"] = {
1287676,
},
["Cosmetic - Necro Teleport In"] = {
1287691,
},
["Drago Carnivoro Inseguitore delle Profondità"] = {
1287693,
},
["Nome Casuale"] = {
1287697,
1287707,
1287757,
1287948,
},
["[DNT] Spellvis for Gal'fon's Bow"] = {
1287701,
},
["[DNT]Paladins Door"] = {
1287710,
},
["Respiro Epurante"] = {
1287715,
1287716,
1287724,
},
["[DNT]Paladins Door Visual"] = {
1287714,
},
["Essenza Ritrovata"] = {
1287718,
},
["Mandato del Vuoto"] = {
1287725,
},
["Mercante del Vicinato"] = {
1287726,
1288307,
},
["Abilità 1"] = {
1287736,
},
["Tomba della Terra"] = {
1287737,
1287743,
1287745,
1287746,
1287769,
},
["12.1 Ula'tek - LS5 - Q03b - Let'aka Fire Visual - Right Hand"] = {
1287749,
},
["[DNT] Summon Skeleton"] = {
1287751,
1287762,
1287776,
1287785,
},
["12.1 Ula'tek - LS5 - Q03b - Let'aka Fire Visual - Left Hand"] = {
1287753,
},
["Amante del Divertimento"] = {
1287755,
},
["Fenditura Impetuosa"] = {
1287761,
1287763,
1287764,
},
["Giocattolo Rustico"] = {
1287767,
},
["12.1 Ula'tek - LS5 - Q03b - Let'aka Honor Credit"] = {
1287775,
},
["[DNT] Talking Head: Scenario C1 S5"] = {
1287782,
},
["Immunità Aura Germinante Tindral"] = {
1287784,
},
["Tavola da Surf delle Secche di Salzanna"] = {
1287788,
},
["Scheletro Perduto"] = {
1287789,
},
["Taglio di Lama Venefica"] = {
1287794,
},
["<DNT> Slow Fall"] = {
1287795,
},
["<DNT> Remove Clone"] = {
1287800,
},
["<DNT> Cancel Invis"] = {
1287804,
},
["[DND] Invis Clone"] = {
1287816,
},
["Carne Raggelata"] = {
1287819,
},
["Marchiato dal Rituale"] = {
1287820,
},
["Stella Luminosa"] = {
1287843,
},
["Punto Casuale della Circonferenza Spina Dorsale"] = {
1287844,
},
["Punto Casuale della Circonferenza Osso Oscuro"] = {
1287846,
},
["Punto Casuale della Circonferenza Osso HD"] = {
1287848,
},
["Punto Casuale della Circonferenza Teschio Negromantico"] = {
1287850,
},
["Punto Casuale della Circonferenza Braccio Scheletrico"] = {
1287851,
},
["Punto Casuale della Circonferenza Teschio HD"] = {
1287852,
},
["Abilità 2"] = {
1287853,
},
["Attrazione Intergalattica"] = {
1287857,
1287862,
1287871,
},
["Fetta di Torta di Carne Abbondante con Pane Croccante"] = {
1287864,
},
["Richiamo Serpenti"] = {
1287866,
1287868,
1287869,
},
["Miele Turbo"] = {
1287870,
},
["Veleno Assuefacente"] = {
1287874,
},
["12.0.7 Showdowns - Naigtal - Skiff Ride"] = {
1287875,
1302200,
},
["Composizione Fiorita di Succulente"] = {
1287877,
},
["Abilità 3"] = {
1287880,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault"] = {
1287881,
},
["[DNT] Option - Angry"] = {
1287888,
},
["12.0.7 Showdowns - Naigtal - Skiff - Rider OLD"] = {
1287889,
},
["Nova Traslocazionale"] = {
1287892,
},
["12.0.7 Showdowns - Naigtal - Skiff - Rider - Ability 01"] = {
1287895,
},
["Abilità 4"] = {
1287898,
},
["Mojo'ito"] = {
1287902,
},
["12.0.7 Showdowns - Naigtal - Skiff - Start Route"] = {
1287903,
},
["Abilità 5"] = {
1287904,
},
["[DNT] Option - Overworked"] = {
1287906,
},
["[DNT] Option - Sad"] = {
1287907,
},
["Tappeto di Pelliccia di Lupo"] = {
1287909,
},
["Scarica di Colpi Cosmica"] = {
1287913,
},
["Evocazione: Visitatore Amani"] = {
1287914,
},
["Cosmetic - Titan Waygate Teleport [DNT]"] = {
1287916,
},
["Vuoto Assillante"] = {
1287917,
1287919,
},
["Cosmetic - Ofi Staff"] = {
1287928,
},
["Terremoto a Cascata"] = {
1287929,
1287930,
1287931,
1287932,
1288031,
1288032,
1288033,
1288034,
},
["Tempesta di Gusci"] = {
1287936,
1290357,
},
["Balzo Fulminante"] = {
1287954,
1287970,
},
["Entusiasta del Legno"] = {
1287958,
},
["Curioso"] = {
1287959,
},
["Appassionato di Botanica"] = {
1287965,
},
["Fanatico di Mobili"] = {
1287971,
},
["Estenuante"] = {
1287972,
},
["Marchio di Gral"] = {
1287977,
1288012,
1290337,
},
["Portale della Cripta"] = {
1287979,
1287981,
1287982,
1287984,
},
["[DNT] Survival Progress"] = {
1288009,
},
["Sopravvivenza allo Spazio del Nulla"] = {
1288010,
},
["Scultura di Cera"] = {
1288011,
1289472,
},
["Risucchio Necrotico"] = {
1288013,
},
["[DNT] Ping Wax Sculptor: Lyssabel Dawnpetal [cost: 1]"] = {
1288018,
},
["[DNT] Sculptor Working Channel"] = {
1288028,
},
["[DNT] Summon Banner"] = {
1288036,
1288051,
},
["Transition 1 Trigger"] = {
1288038,
},
["Transition 2 Trigger"] = {
1288040,
},
["Transition 3 Trigger"] = {
1288041,
},
["Transizione 1"] = {
1288042,
},
["[DNT] Ice Block - Mount"] = {
1288043,
1288109,
1288113,
1288114,
1288137,
},
["Transizione 2"] = {
1288044,
},
["Transizione 3"] = {
1288045,
},
["Gemelle"] = {
1288401,
1288425,
1292593,
1294225,
},
["Carica Centrale"] = {
1288048,
},
["Generic Targeting (DNT)"] = {
1288053,
1288067,
},
["Generic - Scale NPC by 20% (0.3 second)"] = {
1288059,
},
["[DNT] Dak'zor gets kidnapped Play Scene"] = {
1288066,
},
["[DNT] Change Name - Wax Sculpture"] = {
1288070,
},
["[DNT] Wax Blank"] = {
1288073,
},
["Fonte di Energia"] = {
1288077,
},
["[DNT] Banners of Might - Dissipate"] = {
1288085,
},
["Stivali Incantati dalla Lava"] = {
1288095,
},
["The Boots are Lava (DNT)"] = {
1288096,
},
["Acchiappa l'Aqir"] = {
1288098,
},
["Scarab Missile Launch (DNT)"] = {
1288100,
1288107,
},
["Portale del Vuoto Attivo"] = {
1288101,
},
["Sermone di Ula'tek"] = {
1288103,
1288124,
1298868,
1298873,
1298877,
1306239,
1309222,
1309229,
1309261,
1309267,
1309366,
1309374,
1309375,
},
["Portale del Vuoto Disattivo"] = {
1288106,
},
["Interruttore del Portale del Vuoto"] = {
1288108,
},
["What a Mole Summon (DNT)"] = {
1288110,
1288111,
1288112,
1288116,
},
["Lettura delle Ossa"] = {
1288122,
1288187,
},
["Eco di Ula'tek"] = {
1288125,
1298876,
},
["Ira di Ula'tek"] = {
1313418,
},
["Barricade Scaling Spawning 01 - Periodic Trigger [DNT]"] = {
1288129,
},
["Barricade Scaling Spawning 02 - Check For Players and Enemies [DNT]"] = {
1288130,
},
["Barricade Scaling Spawning 03a - Send Event to Spawn T1 [DNT]"] = {
1288134,
},
["Barricade Scaling Spawning 03b - Send Event to Spawn T3 [DNT]"] = {
1288135,
},
["Da-Nel's Arrival [DNT]"] = {
1288150,
},
["Scudo di Corna"] = {
1288178,
1288180,
},
["Cancel Aqir Special Abilities (DNT)"] = {
1288186,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun"] = {
1288188,
},
["Carica allo Stato Brado"] = {
1288190,
},
["Forma da Amico di Filippa"] = {
1290351,
},
["Frenata Aerea"] = {
1288217,
},
["Verrucomanzia di Woldo"] = {
1288218,
},
["Pausa Aerea"] = {
1288224,
},
["[DNT] Despawn Periodic"] = {
1288238,
},
["[DNT] Cursed Curios - Simulate NHS Choices"] = {
1288239,
},
["Fame di Boccalarga"] = {
1288241,
1290342,
},
["[DNT] NHS Controller Start"] = {
1288256,
},
["Fascia di Asteroidi"] = {
1288257,
},
["Impostazione Salute 25-45"] = {
1288258,
},
["Globo Maciullante di Mogor"] = {
1288262,
1290344,
},
["[DNT] Test Pit of Saron"] = {
1288267,
},
["[DNT] Transform 7TR_Tauren_Pot01"] = {
1288270,
},
["[DNT] Transform 11EA_Earthen_Cooking_Country_HoneyPot03"] = {
1288271,
},
["[DNT] Transform 11GO_Goblin_Decor_TikiCup01"] = {
1288273,
},
["[DNT] Transform 10DG_Dragon_Cup01"] = {
1288275,
},
["[DNT] Transform 12PH_Folk_Mirror_Wall01"] = {
1288277,
},
["[DNT] Transform 12PH_Opulent_Mirror_Wall01"] = {
1288279,
},
["[DNT] Transform 12BE_BloodElf_Lighting_LanternFloating02"] = {
1288280,
},
["[DNT] Transform 12PM_Primitive_Decor_KnickKnack03"] = {
1288281,
},
["[DNT] Transform 12PM_Primitive_Decor_KnickKnack04"] = {
1288283,
},
["[DNT] Transform 12PM_Primitive_Decor_KnickKnack07"] = {
1288284,
},
["[DNT] Transform 12PM_Primitive_Decor_KnickKnack08"] = {
1288285,
},
["[DNT] Transform 12PH_Opulent_TableLight02"] = {
1288286,
},
["[DNT] Transform 12TR_Amani_Ritual_FuneraryUrn04"] = {
1288287,
},
["[DNT] Transform 12PM_Primitive_Storage_Urn02"] = {
1288288,
},
["[DNT] Transform 12PM_Primitive_Defense_Axe01"] = {
1288289,
},
["[DNT] Snow Pile"] = {
1288299,
},
["[DNT] Snow Slow"] = {
1288303,
},
["Void Old God Shader - Visual - KM"] = {
1288308,
},
["[DNT] Goal"] = {
1288309,
1288311,
},
["Giocattolo di Legno"] = {
1288310,
},
["Ciotola d'Insalata con Agnello Croccante"] = {
1288312,
},
["conversation {DNT}"] = {
1288313,
1289742,
1289959,
1290190,
1290495,
},
["Composizione Fiorita"] = {
1288315,
},
["Latch (DNT)"] = {
1288316,
},
["Sidro Kafainato"] = {
1288317,
},
["Cuscino da Seduta Incantevole"] = {
1288318,
},
["Falling (DNT)"] = {
1288319,
1290559,
},
["Charge Area Trigger (DNT)"] = {
1288321,
1290441,
},
["Murlocalisse di Manalampo"] = {
1288323,
1288324,
1288337,
1290349,
},
["Biting Larvae Stomp [DNT]"] = {
1288329,
},
["Imbottitura in Pelle di Serpente"] = {
1296561,
},
["Cancel Latch (DNT)"] = {
1288338,
},
["Scenario Controller Skyriding (DNT)"] = {
1288351,
},
["Ghostly Object [DNT]"] = {
1288360,
1311569,
},
["[DNT] Ping boss"] = {
1288362,
},
["Interferenza Spettrale"] = {
1288376,
1288377,
},
["Vine Pull Complete [DNT]"] = {
1288382,
},
["Vine Pulling Sound [DNT]"] = {
1288384,
},
["Twisted Vine [DNT]"] = {
1288385,
},
["[DNT] Contribute Water"] = {
1288398,
},
["[DNT] Achievement Credit"] = {
1288399,
},
["Carry 12TR_AMANI_STORAGE_CRATE01 [DNT]"] = {
1288402,
},
["Final Leg Scaling Spawning 01 - Periodic Trigger [DNT]"] = {
1288436,
},
["Final Leg Scaling Spawning 02 - Check For Players and Enemies [DNT]"] = {
1288437,
},
["Final Leg Scaling Spawning 03a - Send Event to Spawn T1 [DNT]"] = {
1288439,
},
["Final Leg Scaling Spawning 03b - Send Event to Spawn T3 [DNT]"] = {
1288440,
},
["[DNT] Medium Event - PushLoot"] = {
1288442,
},
["Carica Turbinante"] = {
1288452,
},
["[DNT] Thrall Vehicle"] = {
1288453,
1288642,
1290659,
1290668,
1322093,
},
["Equipaggiamento Pezzo"] = {
1288454,
},
["Lancio Equipaggiamento"] = {
1288458,
1288459,
},
["[DNT] Small Repeatables Selector"] = {
1288460,
},
["Scared Recruit (DNT)"] = {
1288461,
},
["[DNT] Wax Sculpture Player Choice"] = {
1288463,
},
["Genuflessione"] = {
1288473,
},
["Assistenza Contrattualmente Vincolante di Niby"] = {
1288477,
},
["[DNT] Medium Event Scheduler - Upper"] = {
1288481,
},
["[DNT] Cosmetic Void Drain"] = {
1288482,
},
["Throw Equipment (DNT)"] = {
1288483,
1290612,
},
["[DNT] Kaldorei Spirit Heal %"] = {
1288489,
},
["[DNT] Ping Wax Sculptor: Tocho Cloudhide [cost: 1]"] = {
1288501,
},
["[DNT] Ping Wax Sculptor: TLA [cost: 1]"] = {
1288502,
},
["[DNT] Ping Wax Sculptor: Dire Kobold [cost: 1]"] = {
1288503,
},
["[DNT] Ping Wax Sculptor: Ancient Kobold [cost: 1]"] = {
1288504,
},
["[DNT] Ping Wax Sculptor: Waxtail Mole [cost: 1]"] = {
1288505,
},
["[DNT] Ping Wax Sculptor: Pet Candle [cost: 1]"] = {
1288506,
},
["[DNT] Ping Wax Sculptor: Fog Beast [cost: 1]"] = {
1288507,
},
["[DNT] Ping Wax Sculptor: Deepflayer [cost: 1]"] = {
1288509,
},
["[DNT] Ping Wax Sculptor: Thrall [cost: 5]"] = {
1288511,
},
["[DNT] Ping Wax Sculptor: Jaina [cost: 5]"] = {
1288512,
},
["[DNT] Ping Wax Sculptor: Sylvanas [cost: 5]"] = {
1288513,
},
["[DNT] Ping Wax Sculptor: Anduin [cost: 5]"] = {
1288514,
},
["Invocazione della Pietra del Fuoco"] = {
1288517,
1288520,
},
["Demoralized Aura (DNT)"] = {
1288519,
},
["(DNT) Ritual Sites"] = {
1288523,
},
["[DNT] stun"] = {
1288526,
},
["Astuzia del Monaco Tortolliano"] = {
1288528,
1288580,
},
["[DNT] Delay Cast Stun"] = {
1288531,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire"] = {
1288532,
},
["Gal'fon's Interact [DNT]"] = {
1288534,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire Impact"] = {
1288535,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire - Scatter"] = {
1288540,
},
["Tortini d'Emergenza"] = {
1288541,
1288544,
1288570,
},
["Oggetti Smarriti"] = {
1288543,
1288576,
1288579,
},
["[DNT] Void Assaults - Send Step 00 Credit"] = {
1288552,
},
["12.1.5  TLS/RTC Start [DNT]"] = {
1288557,
},
["[DNT] Medium Event - Upper Area"] = {
1288562,
},
["[DNT] Medium Event - Lower Area"] = {
1288563,
},
["[DNT] Cursed Curios - Scenario Entry - Legion"] = {
1288566,
},
["[DNT] Fishing Icon Bubble"] = {
1288594,
},
["Ping Leaves [DNT]"] = {
1288598,
1288601,
},
["Cavalcata Tranquilla"] = {
1288599,
1299969,
1299971,
},
["[DND] Pet Interact Check"] = {
1288600,
},
["[DNT] Rotleaf Pile"] = {
1288602,
},
["[DNT] Score - Update Current Points"] = {
1288621,
},
["Barricade Explosion 01 - Cover [DNT]"] = {
1288622,
},
["Barricade Explosion 02 - Missile [DNT]"] = {
1288623,
},
["Evocazione: Melma Velenosa"] = {
1288638,
},
["[DNT] Came from Razorwind"] = {
1288640,
},
["[DNT] Came from FP"] = {
1288641,
},
["[DNT] Hidden in Well"] = {
1288656,
},
["[DNT] Ping Flametender"] = {
1288678,
},
["Client Scene Linger (DNT)"] = {
1288681,
1292517,
},
["[DNT] Enemy Type Checker"] = {
1288685,
},
["Coda per Baluardo Primordiale"] = {
1288699,
},
["Coda per Caverne dell'Infusione"] = {
1288706,
},
["Coda per Furia della Tempesta"] = {
1288707,
},
["[DNT] Aura Removals"] = {
1288708,
},
["Coda per Lavori Scartati"] = {
1288710,
},
["Coda per Furia dei Giganti"] = {
1288714,
},
["Coda per Ombra di Neltharion"] = {
1288715,
},
["Coda per Orlo del Vuoto"] = {
1288716,
},
["Coda per Scia dell'Incarnazione"] = {
1288717,
},
["Coda per Trama Verdastra"] = {
1288718,
},
["Coda per Destino di Amirdrassil"] = {
1288720,
},
["Corruzione Contenuta"] = {
1288722,
1294253,
1294440,
1295156,
1299281,
1299282,
1299283,
1301813,
1301814,
},
["[DNT] Ping Tank for Despawn"] = {
1288724,
},
["Convo (DNT)"] = {
1288749,
1288756,
},
["Coda per Scorreria Fusa"] = {
1288750,
},
["[DNT] Reservation"] = {
1288754,
},
["Inspiration Banner 01 - Trigger Spell on Missile Impact [DNT]"] = {
1288770,
},
["Trappola d'Essenza"] = {
1288787,
1288788,
1288789,
1288790,
1288791,
1295913,
1295914,
1305614,
1305664,
1305665,
1305666,
1315062,
1315170,
},
["Idolo di Serpeventosa"] = {
1288794,
1288796,
1288797,
1288798,
1313649,
1314550,
1314570,
1314573,
},
["Totem dei Loa Polveroso"] = {
1288801,
1288802,
1288803,
1288804,
1288805,
1314952,
1314955,
1314971,
1314972,
1314973,
1314974,
1314978,
},
["Indagine sul Frammento del Potere"] = {
1288808,
},
["Cripte"] = {
1288825,
},
["Corrosione dello Spirito"] = {
1288829,
1288830,
1292723,
1292724,
1292725,
1292726,
1292727,
1292728,
1292729,
1292730,
1292731,
1292732,
1292733,
1292734,
1292735,
1292736,
1303258,
1303500,
1305036,
1314214,
},
["Guscio Esaurito"] = {
1288859,
1288861,
},
["[DNT] Use Shield"] = {
1288863,
},
["Fioritura Micellare"] = {
1288875,
},
["[DNT] Scenario: Cursed Keepsake"] = {
1288876,
},
["(DNT) Void Assaults - Hostile Activity"] = {
1288886,
},
["Matrice del Vuoto Galattico"] = {
1288902,
1296214,
},
["Sblocco Sfida: Tentacoli"] = {
1288893,
},
["Sblocco Sfida: Cadaveri Contaminati"] = {
1288895,
},
["Sblocco Sfida: Manifestazioni"] = {
1288900,
},
["[DNT] Summon Soulcoiler Elite - Summon"] = {
1288909,
},
["[DNT] Summon Soulcoiler Elite - Missile"] = {
1288911,
},
["Sblocco Sfida: Rinforzi"] = {
1288912,
},
["Ragnatela Appesa"] = {
1288913,
1288946,
},
["Ping Sarcophagus Bunny [DNT]"] = {
1288915,
},
["Sblocco Sfida: Campane d'Allarme Magiche"] = {
1288916,
},
["Sblocco Sfida: Pattuglie"] = {
1288917,
},
["Sblocco Sfide: Doni Malevoli"] = {
1288918,
},
["Sblocco Sfida: Braci"] = {
1288920,
},
["Ragnatela Angolare"] = {
1288922,
1288938,
},
["[DNT] Medium Event Scheduler - Lower"] = {
1288925,
},
["Cottura Pesce"] = {
1288927,
},
["Schizzo di Lava"] = {
1288929,
1288930,
},
["Pillar Emerge Effect [DNT]"] = {
1288958,
1289048,
1289054,
},
["Attivatore Area Grata dell'Ombra"] = {
1288960,
},
["Recently Demon Has Been Summoned [DNT]"] = {
1288970,
},
["[DNT] Venom  Creation - Shadow - Multi Summon- ENHANCED"] = {
1288997,
},
["Ragno Stanco"] = {
1289038,
},
["[DNT] Venom  Creation - Blood - ENHANCED"] = {
1289047,
},
["[DNT] 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - Treasure - Got Loot"] = {
1289050,
},
["[DNT] Summon Thaze'ala - Annihilation Time"] = {
1289066,
},
["Visuale Sparizione Pilastro"] = {
1289070,
1289071,
},
["GENERALE Fontana Potenziata Attiva"] = {
1289072,
},
["12.1 Ula'tek - LS5 - Q03a - Thaze'ala Attack 1"] = {
1289073,
},
["Fire Grate Area Trigger"] = {
1289074,
},
["12.1 Ula'tek - LS5 - Q03a - Kill Credit to Demon Creator: Soul Annihilated"] = {
1289075,
},
["[DNT] Venom Creation - Fire - ENHANCED"] = {
1289076,
},
["Rituale dell'Idra"] = {
1289093,
1289251,
},
["Defense (DNT)"] = {
1289094,
1289095,
1289096,
1289097,
},
["Manto di Veleno"] = {
1289098,
},
["Sputo del Tuono"] = {
1289587,
},
["[DO NOT USE]Thunder Breathing"] = {
1289110,
},
["Tuono Sfondacielo"] = {
1289111,
},
["Void Old God Dissolve - Visual - KM"] = {
1289120,
},
["Studio Particelle Oscure"] = {
1289146,
1289150,
},
["Dono di Ula'tek"] = {
1299890,
1303477,
},
["Anim Replace - Stand -> Ready2HL"] = {
1289151,
},
["[DNT] Add to Vaults"] = {
1289156,
},
["[DNT] Health Aura - Deduct -1"] = {
1289158,
},
["[DNT]Charge"] = {
1289163,
1289167,
1289209,
1290244,
1290245,
},
["Crescita di Radici"] = {
1289166,
1289170,
},
["Monile 4 Attivato"] = {
1289172,
1295028,
},
["Monile 3 Attivato"] = {
1289173,
1295023,
},
["Monile 2 Attivato"] = {
1289174,
1295020,
},
["Monile 1 Attivato"] = {
1289175,
1295014,
},
["[DNT] Deactivate Trinkets"] = {
1289176,
1295017,
},
["[DNT]RP Attack Area Trigger"] = {
1289189,
},
["[DNT] Ping Taplist -> Missile -> Summon"] = {
1289193,
},
["Cova Uova"] = {
1289206,
},
["[DNT]Summon Poison egg"] = {
1289207,
1289286,
},
["[DNT]Summon Sand egg"] = {
1289208,
1289293,
},
["[DNT]RP Void AoE"] = {
1289211,
},
["Zanna di Ula'tek"] = {
1308808,
},
["Ritorna a Lunargenta."] = {
1289222,
},
["[DNT]Blood Stain"] = {
1289233,
},
["[DNT]Bug Juice"] = {
1289235,
},
["Supplica Spirituale"] = {
1289239,
1289245,
},
["Visuale Sparizione Mostri"] = {
1289247,
},
["[DNT] I Don't Feel So Well..."] = {
1289257,
},
["Cascata Marcescente"] = {
1289268,
1289270,
},
["Veleno Solidificato"] = {
1289282,
},
["[DNT]Summon Poison"] = {
1289289,
},
["[DNT]Summon Sand"] = {
1289291,
},
["Barriera Velenosa"] = {
1298372,
},
["Passo Intrecciato"] = {
1289306,
1289828,
1293497,
},
["[DNT] Cosmetic Summon"] = {
1289309,
},
["[DNT]Blister Creep Visual Aura"] = {
1289314,
1290274,
},
["Met Grave Person (DNT)"] = {
1289324,
},
["Met Person A (DNT)"] = {
1289325,
},
["Met Person B (DNT)"] = {
1289326,
},
["Met Person C (DNT)"] = {
1289327,
},
["[DNT] Cosmetic Cast - Void"] = {
1289331,
1289669,
},
["Lancio Mantarapida"] = {
1289335,
1289337,
1289338,
},
["[DNT] Spirit Realm"] = {
1289340,
},
["[DNT] Small 09 Target"] = {
1289347,
1289348,
1289349,
},
["A Caccia di Vendetta"] = {
1289350,
},
["Manifestazione d'Angoscia"] = {
1289354,
},
["Raccolta Elemento Fisso per Alloggi: Porta della Casa sull'Albero del Giardino Lussureggiante"] = {
1289359,
},
["Raccolta Elemento Fisso per Alloggi: Tetto della Casa sull'Albero del Giardino Lussureggiante"] = {
1289361,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso Spell Override"] = {
1289368,
},
["[DNT] Rune 01"] = {
1289383,
1289491,
},
["[DNT] Rune 02"] = {
1289389,
1289492,
},
["[DNT] Rune 03"] = {
1289391,
1289493,
},
["Interruzione Lancio"] = {
1289398,
},
["[DNT] Conditional Visibility"] = {
1289399,
},
["Abisso Impetuoso"] = {
1289400,
},
["Potenziamento Corrosivo"] = {
1289423,
1292295,
1293602,
},
["Disco di Sicurezza di Tyr"] = {
1289424,
1298434,
1299904,
},
["<DNT> - Quest Credit"] = {
1289438,
1289439,
1289440,
1289441,
1289442,
1289443,
1289444,
1289445,
1289446,
},
["[DNT] Wax Statue EAB"] = {
1289454,
},
["[DNT] Ping Wax Sculptor: Alexstrasza [cost: 10]"] = {
1289456,
},
["[DNT] Ping Wax Sculptor: Candle Art [cost: 1]"] = {
1289457,
},
["[DNT] Ping Wax Sculptor: Dragon [cost: 10]"] = {
1289458,
},
["[DNT] Ping Wax Sculptor: Awakened Phalanx [cost: 5]"] = {
1289459,
},
["Commissionata da:"] = {
1289460,
},
["[DNT] Ping Wax Sculptor: Mushroom Lasher [cost: 1]"] = {
1289461,
},
["[DNT] Ping Wax Sculptor: Skipper [cost: 1]"] = {
1289462,
},
["[DNT] Ping Wax Sculptor: Strider [cost: 3]"] = {
1289463,
},
["[DNT] Ping Wax Sculptor: Wax Hulk [cost: 3]"] = {
1289464,
},
["[DNT] Ping Wax Sculptor: Torchsnarl [cost: 5]"] = {
1289465,
},
["[DNT] Ping Wax Sculptor: Wax Golem [cost: 10]"] = {
1289466,
},
["[DNT] Ping Wax Sculptor: Rock Snail [cost: 1]"] = {
1289467,
},
["[DNT] Ping Wax Sculptor: Lava Snail [cost: 3]"] = {
1289468,
},
["[DNT] Ping Wax Sculptor: Kobyss [cost: 3]"] = {
1289469,
},
["[DNT] Ping Wax Sculptor: Kobold Friend [cost: 1]"] = {
1289470,
},
["[DNT] Ping Wax Sculptor Special: You [cost: 10]"] = {
1289471,
},
["[DNT] Community Wax Player Choice"] = {
1289474,
},
["Donazione Cera della Comunità"] = {
1289475,
},
["Ricezione Cera della Comunità"] = {
1289476,
},
["Donazione di Cera Ricevuta di Recente"] = {
1289477,
},
["Cera Donata di Recente"] = {
1289478,
},
["[DNT] Wax Cauldron Bunny Donation Trigger"] = {
1289479,
},
["Nello Scaldacera!"] = {
1289480,
1291573,
},
["[DNT] Wax Cauldron Override"] = {
1289481,
},
["Più Luccicante!"] = {
1289482,
1289511,
},
["[DNT] Rune01 Active"] = {
1289485,
},
["[DNT] Rune02 Active"] = {
1289486,
},
["[DNT] Rune03 Active"] = {
1289487,
},
["[DNT] Periodic Rune Selector"] = {
1289488,
},
["[DNT] Rune01 Credit"] = {
1289494,
},
["[DNT] Rune02 Credit"] = {
1289495,
},
["[DNT] Rune03 Credit"] = {
1289496,
},
["[DNT] Ritual Completed"] = {
1289497,
},
["[DNT] Er'inye Spawn Spell"] = {
1289498,
},
["[DNT] Community Wax visuals"] = {
1289499,
},
["[DNT] Ritual Complete - NPC"] = {
1289502,
},
["[DNT] Ritual Complete - Player"] = {
1289507,
},
["[DNT] Hot/Cold - Summon"] = {
1289509,
},
["Sicurezza Celere"] = {
1289513,
},
["Venom Sigil [DNT]"] = {
1289517,
1289542,
},
["[DNT] Speak to Er'inye"] = {
1289524,
1289551,
1289857,
},
["[DNT] Speak to Tortured Spirit"] = {
1289528,
},
["[DNT] Crossbow Visual"] = {
1289529,
},
["[DNT] Teleport to Ashenvale"] = {
1289533,
},
["Met Final Person (DNT)"] = {
1289538,
},
["Met Chef Person (DNT)"] = {
1289539,
},
["Got Potion (DNT)"] = {
1289540,
},
["[DNT] Teleport to Durotar"] = {
1289541,
1322813,
},
["[DNT]Poison Spawn"] = {
1289544,
},
["[DNT]Sand Spawn"] = {
1289547,
},
["Looted the Treasure [DNT]"] = {
1289548,
},
["Cammino della Presenza"] = {
1289558,
1320553,
},
["[DNT] Jump Attack"] = {
1289559,
},
["Teletrasporto Presenza"] = {
1289560,
1320566,
},
["[DNT] Push Key"] = {
1289564,
},
["[DNT] Push Stew"] = {
1289565,
},
["[DNT] Push Potion"] = {
1289566,
},
["Kill Credit [DNT] Broadcast"] = {
1289569,
1296980,
},
["Segnale di Thrall"] = {
1289576,
1289703,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Firing Burst"] = {
1289581,
},
["[DNT] Artifact Channel"] = {
1289582,
},
["Emersione dal Sottosuolo"] = {
1289585,
},
["Soffio e Sangue"] = {
1289592,
1289593,
},
["12.0.7 Showdowns - Naigtal - Skiff - Transport Rider"] = {
1289599,
},
["[DNT] Add to Big Micro"] = {
1289601,
},
["[DNT] 12.0.7 Showdowns - Ethereal Transport Skiff - Transport Loot"] = {
1289604,
},
["[DNT] 12.0.7 Showdowns - Ethereal Transport Skiff - Transport Loot Interact"] = {
1289609,
},
["[DNT] Bear's Burden - Grasping Vines"] = {
1289614,
1290175,
1290176,
},
["[DNT] 12.0.7 Showdowns - Ethereal Transport Skiff - Transport Loot Interact Prompt"] = {
1289619,
},
["Cosmetic - Shadow Spawn"] = {
1289649,
},
["Visage Chosen Identity Tracker [DNT]"] = {
1289650,
},
["[DNT] Serpent Burrow Bunny"] = {
1289652,
},
["[DNT] Energy Missile"] = {
1289656,
1293582,
},
["[DNT] Void Decal 01"] = {
1289657,
},
["[DNT] Void Decal 02"] = {
1289658,
},
["[DNT] Void Decal 03"] = {
1289659,
},
["[DNT] Void Decal 04"] = {
1289660,
},
["[DNT] Void Decal 05"] = {
1289661,
},
["[DNT] Void Decal 06"] = {
1289662,
},
["Possesso Vaso di Cera"] = {
1289663,
},
["Ornamento a Perla"] = {
1289685,
},
["Legame del Risveglio"] = {
1289696,
1295196,
1306178,
1312137,
},
["[DNT] Empty Soul Spawn"] = {
1289701,
},
["[DNT] Death Spell"] = {
1289706,
1289708,
1289709,
},
["[DND] Firework - Red - Normal or Triburst"] = {
1289710,
},
["Progenie di Ula'tek"] = {
1289715,
1289770,
},
["[DND] Firework - Blue - Straight or Triburst"] = {
1289719,
},
["Aggiornamento Cambio Fasi e Aure Zona (Creatore Demone)"] = {
1289720,
},
["[DNT] Summon Large Rock Object"] = {
1289721,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 002 - Submerged Skiff"] = {
1289730,
},
["[DNT] Ritual Site OOB"] = {
1289732,
1289733,
},
["[DNT] Quest Start Ping"] = {
1289736,
},
["Imbracatura della Mamma Orsa da Guerra degli Scorzasecca"] = {
1289737,
1289799,
},
["Presa della Linfa di Ferro"] = {
1289743,
},
["[DNT] Large Rock Interact [4] Player is Carrying"] = {
1289748,
},
["Tiro Bonus Scrigno Fruttuoso"] = {
1289751,
},
["[DNT] Carry-Check Aura"] = {
1289763,
},
["12.0.7 Showdowns - Naigtal - Skiff - End Looping Route"] = {
1289765,
},
["Portale: Crocevia di Tokka"] = {
1289768,
},
["Sembianza Battagliera"] = {
1289789,
1293563,
},
["Amani Endeavor [DNT]"] = {
1289790,
},
["[DND] Firework - Green - Normal or Triburst"] = {
1289803,
},
["[DND] Firework - Pink - Triburst"] = {
1289816,
},
["[DND] Firework - Explosion"] = {
1289818,
},
["[DND] Firework - Anniversary"] = {
1289819,
},
["Kill Swarm - Damage Spell [DNT]"] = {
1289821,
},
["[DND] Firework - Alliance"] = {
1289823,
},
["[DND] Firework - Horde"] = {
1289824,
},
["[DNT] Ghost Shift"] = {
1289825,
},
["Raccolta Tomo dei Re"] = {
1302059,
},
["[DNT] Challenge Multiplier Tracker"] = {
1289827,
},
["[DNT] Small Repeatable Reset"] = {
1289834,
},
["[DNT] Add to medium06"] = {
1289850,
},
["Pira Famelica"] = {
1294742,
1305399,
1305421,
},
["Furia del Loa"] = {
1289870,
1289874,
},
["[DNT] Balloon"] = {
1289876,
1289877,
},
["[DNT] Rope Beam"] = {
1289878,
},
["[DNT] Balloon Scale"] = {
1289880,
1289881,
1299359,
},
["Scorta Segreta"] = {
1289883,
1289884,
1289885,
},
["[DNT] Balloon Scale - Periodic"] = {
1289887,
},
["Individuatore Distanza Scorta Segreta"] = {
1289893,
},
["[DNT] Toss Hot Wax"] = {
1289905,
1292677,
},
["Spaccatura"] = {
1289913,
},
["Incubo Eterno"] = {
1289915,
},
["Amani Irrequieto"] = {
1289919,
1290163,
1290173,
1290180,
1290322,
1295397,
},
["[DNT] Toss Wax Impact"] = {
1289920,
},
["Chiamata della Devozione"] = {
1289971,
1291558,
},
["Fetore dell'Invocaviticci"] = {
1289925,
1290166,
},
["[DNT] Demonic Language Comprehension"] = {
1289930,
},
["Determinazione Gelida"] = {
1289932,
},
["[DNT] Spilled Wax trigger visual"] = {
1289933,
},
["Cera Appiccicosa"] = {
1289935,
},
["[DNT] Toss Wax Miss Summon"] = {
1289936,
},
["[DNT] Wax Cauldron Active"] = {
1289952,
},
["[DNT] Speak to Quartermaster"] = {
1289956,
},
["Pergamena Accartocciata"] = {
1289960,
},
["Generic: Turn-in Circle, Dark Blue, 3x"] = {
1289961,
},
["Area Trigger Visual, Dark Red"] = {
1289963,
},
["Area Trigger Visual, Green"] = {
1289965,
},
["12.0.7 Showdowns - Naigtal - Skiff - Exit Skiff (with random delay)"] = {
1289969,
},
["[DNT] Knockback Aura"] = {
1289976,
},
["Fly Through Snakes - Normal [DNT]"] = {
1289977,
},
["Anime Perdute"] = {
1289978,
1290272,
1290310,
},
["Ghermitore di Anime"] = {
1290469,
},
["Cera nel Vaso!"] = {
1290027,
},
["Stretta Necrotica"] = {
1290032,
},
["Globulo Velenoso"] = {
1290033,
},
["Torrente Velenoso"] = {
1290179,
},
["[DNT] Recording Start"] = {
1290048,
},
["Pozione Scartata"] = {
1290049,
},
["Reliquia Abusata"] = {
1290053,
},
["Fotocamera da Ricognizione"] = {
1290055,
},
["Avviso Fuori Portata"] = {
1290062,
},
["Nuovamente a Portata"] = {
1290064,
},
["Avviso Troppo Vicino"] = {
1290087,
},
["Libertà dello Spirito"] = {
1290093,
},
["[DNT] Pot Pile Visuals"] = {
1290097,
},
["Nuovamente a Portata Ottimale"] = {
1290098,
},
["Vomito Proiettile Serpente"] = {
1290108,
},
["12.1 Ula'tek - LS5 - Name Override for Med'jai [DNT]"] = {
1290112,
},
["Esecuzione di \"SSuona Tutt'e Due\""] = {
1290141,
},
["Suona Tutt'e Due"] = {
1290142,
},
["Muoversi"] = {
1290143,
},
["Cuore Pieno di Musica"] = {
1290148,
1290204,
},
["In Attesa di Thromnil"] = {
1290158,
},
["Aggiornamento Cambio Fase e Interazioni"] = {
1290177,
},
["Start Conversation - Laborer 1"] = {
1290182,
},
["Supremazia di Ula'tek"] = {
1290189,
1290193,
},
["Raggio Evento Algalon"] = {
1290191,
1290309,
1290401,
},
["Climax Raggio Evento Algalon"] = {
1290192,
1290317,
1290402,
},
["Cosmetic - EmoteWave"] = {
1290200,
},
["Evento Accensione Faro"] = {
1290206,
},
["Grinta del Bocciolo di Viticci"] = {
1290208,
1290216,
1290217,
},
["Evento Climax"] = {
1290210,
},
["[DNT] Increment Soulcoil Rite"] = {
1290219,
},
["[DNT] Jump-Charge-Pull"] = {
1290220,
},
["[DNT] Candle Pot - Summon"] = {
1290233,
},
["[DNT] Wax Pot Cleanup"] = {
1290234,
},
["Vaso Pieno!"] = {
1290236,
1290247,
},
["[DNT] Major Event - PushLoot"] = {
1290237,
},
["Stoppino nel Vaso!"] = {
1290238,
},
["Cera Troppo Calda!"] = {
1290239,
},
["[DNT] Wick Pickup Visual"] = {
1290243,
},
["Vaso Spieno!"] = {
1290246,
},
["Vaso con Stoppino Caldo!"] = {
1290248,
},
["Vaso Raffreddato!"] = {
1290249,
},
["[DNT] Apply Wick in the Pot"] = {
1290251,
},
["[DNT] Add to Major02"] = {
1290252,
},
["[DNT] Major Event Scheduler"] = {
1290255,
},
["12.1 Ulatek -  WQ Complex 28 - Cataloging - Cosmetic - Poison Beam Channel (RRN)"] = {
1290257,
},
["Ricerca tra le Alghe"] = {
1290262,
},
["Qualcosa di Brutto Dentro"] = {
1290266,
},
["[DNT] Ping Public"] = {
1290277,
1290278,
1290279,
},
["[DNT] Ping Private"] = {
1290280,
1290281,
1290283,
},
["Vaso, Non Caldo!"] = {
1290305,
},
["[DNT] Add to WorldBoss01"] = {
1290311,
},
["[DNT] Add to WorldBoss02"] = {
1290313,
},
["[DNT] Add to WorldBoss03"] = {
1290314,
},
["[DNT] Hide Child"] = {
1290315,
},
["[DNT] Hide Self"] = {
1290325,
},
["[DNT] Tick - Swim Idle"] = {
1290340,
},
["[DNT] Energy to 100 (80s)"] = {
1290341,
},
["Spiranimato"] = {
1292751,
1292760,
1311788,
1313728,
},
["Ricerca Cespugli"] = {
1290359,
},
["Start Conversation - Fisher 1"] = {
1290362,
1290374,
},
["Start Conversation - Speed up"] = {
1290371,
},
["[DNT] Talking Head: Scenario C2 S2"] = {
1290372,
},
["Consegna Regalo 02"] = {
1290377,
},
["Tracciatore Fantasma"] = {
1290382,
},
["[DNT] Dalaran Skybox Change"] = {
1290384,
},
["[DNT] Skybox change cover"] = {
1290388,
},
["Start Conversation - End Route"] = {
1290389,
},
["[DNT] Area Visuals"] = {
1290411,
},
["Spegnimento Ombra Condensata"] = {
1290397,
},
["Aura Ombra Condensata"] = {
1290399,
},
["[DNT] Imperator Pertinax - Area Trigger - On Player Enter - Ping"] = {
1290404,
},
["Equipaggiamento Bellico della Manaforgia"] = {
1290406,
},
["Uova Esplosive"] = {
1290408,
},
["Carica Aqir"] = {
1290412,
},
["Aria Velenosa"] = {
1290415,
},
["Aiuto di Anduin e Faerin"] = {
1290416,
},
["Serata Nobiliare"] = {
1290417,
},
["Curiosità di Astalor"] = {
1290418,
},
["Egg Proc (DNT)"] = {
1290430,
},
["Collect Loot (DNT)"] = {
1290444,
},
["Sovraccarico Portale"] = {
1290452,
},
["Ricalibrazione Attenta"] = {
1290457,
},
["[DNT] Ger'Lok Cosmetic Idle"] = {
1290467,
},
["[DNT] Cosmetic Corpse"] = {
1290470,
},
["Districamento Filo Stoppino"] = {
1290474,
},
["[DNT] Exit Combat Phase"] = {
1290477,
},
["[DNT] Portal - Summon - Voidwalker"] = {
1290488,
},
["[DNT] Countdown Timer"] = {
1290496,
},
["Ascolto Conversazione"] = {
1290501,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Hide Phase (For Seekers)"] = {
1290503,
},
["12.0.7 - Lorewalking - Loa - Rampage - Cosmetic - Loot Sparkles (5.00)"] = {
1290519,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Hide Phase (For Hiders)"] = {
1290522,
},
["[DNT] Untangle Win"] = {
1290524,
},
["Fire Buff Area Trigger Visual [DNT]"] = {
1290527,
},
["[DNT]Player Detection Aura"] = {
1290529,
},
["[DNT]Hatch Single"] = {
1290535,
},
["[DNT]Hatch Multiple"] = {
1290540,
},
["[DNT]Player Detection Aura Multiple"] = {
1290541,
},
["Blood Grate Area Trigger"] = {
1290543,
},
["[DNT]Cobra Summon"] = {
1290545,
},
["Pioggia Mutagenica"] = {
1290548,
1290549,
1290551,
1290562,
},
["Ruggito Riverberante"] = {
1290552,
1290558,
},
["Scudo del Secondo"] = {
1290553,
1290640,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Seek Phase (For Hiders)"] = {
1290554,
},
["[DNT] Power Source Cosmetic Missile"] = {
1290555,
1290557,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Seek Phase (For Seekers)"] = {
1290556,
},
["Runa Vantus - Maree"] = {
1303170,
1303171,
},
["Client Scene (DNT)"] = {
1290563,
1290731,
},
["Doppio Morso"] = {
1290570,
1299067,
},
["Residuo di Ambragomma"] = {
1290572,
},
["Districamento..."] = {
1290580,
},
["Districato!"] = {
1290581,
},
["[DNT] Kill Credit: Medium Event"] = {
1290584,
},
["[DNT] Kill Credit: Major Event"] = {
1290585,
},
["[DNT] Small Repeatable Abandon All"] = {
1290586,
},
["Morte Instabile"] = {
1290632,
1290649,
1290658,
},
["[DNT] Ride Vehicle - SpawnGroup Only"] = {
1290607,
},
["Follia Brulicante"] = {
1290611,
},
["Pronto per Lavaggio Cuccioli"] = {
1290615,
},
["Fischietto d'Osso di Minzhi"] = {
1290626,
},
["Ping Gal'fon and Let'aka [DNT]"] = {
1290631,
},
["Ping Stage 1 Boss Corpse [DNT]"] = {
1290637,
},
["[DNT] Placing Fire"] = {
1290639,
},
["Misura del Campo d'Occultamento"] = {
1290653,
},
["Bolle di Veleno"] = {
1290655,
},
["Etichetta - Fase di Ricerca (con Ritardo)"] = {
1290657,
},
["Evocazione: Creatura Animale"] = {
1290660,
},
["Immersione -> Emersione"] = {
1290661,
},
["[DNT] Remove Agility Course Auras"] = {
1290664,
},
["Sputacovata"] = {
1290666,
1290676,
1290723,
1290960,
},
["[DNT] Fake You Guardian Aura - Horde"] = {
1290670,
},
["Legame Misurato"] = {
1290677,
},
["Sibilo Vendicativo"] = {
1290679,
},
["[DNT] sleep visual"] = {
1290681,
},
["Emerge -> Burst [DNT]"] = {
1290697,
},
["[DNT] East Graveyard"] = {
1290700,
},
["[DNT] Middle Graveyard"] = {
1290701,
},
["[DNT] North Graveyard"] = {
1290702,
},
["MountSpecial -> Brokenheart [DNT]"] = {
1290705,
},
["Invisibilità di Y'mera"] = {
1290707,
},
["Nova della Traslazione"] = {
1290711,
1290740,
1290742,
1290743,
1292793,
1292794,
1296021,
1296025,
},
["Nucleo Energetico Instabile"] = {
1290730,
},
["Strappo Spaziale"] = {
1324571,
},
["Inizio Missioni"] = {
1290739,
},
["Portale: Assalto dei Freddolesto"] = {
1290741,
},
["<DNT> Play Intro"] = {
1290745,
},
["Arator Combat (DNT)"] = {
1290746,
},
["Detonazione di Megaton"] = {
1290775,
},
["Halduron Combat (DNT)"] = {
1290752,
1290772,
},
["Apprendimento Raggio!"] = {
1290759,
},
["[DNT] Candlepot Despawn Ping"] = {
1290763,
},
["Dov'è il Portacandele?"] = {
1290764,
},
["Portale: Monte Mugamba"] = {
1290765,
},
["Invisibilità Legame Spezzata"] = {
1290768,
},
["Portale: Vol'dun"] = {
1290769,
},
["Raccolta Vaso di Cera"] = {
1290773,
},
["[DNT] Complete Conversation"] = {
1290776,
},
["[DNT] Pot aura cleanup"] = {
1290784,
},
["Presa Gattino"] = {
1290795,
},
["Realizzazione Candele!"] = {
1290796,
},
["Morso Fulminante"] = {
1290797,
},
["[DNT] candle making zone trigger visual"] = {
1290799,
},
["Deviazione Arcana"] = {
1290808,
},
["Sintonia Spettrale di Leona"] = {
1290807,
},
["[DNT] Controller"] = {
1291243,
1292030,
1332652,
1332654,
},
["Risveglio della Stirpe"] = {
1290815,
},
["[DNT] Void Creature Portal Grow"] = {
1290816,
},
["[DNT] Void Creature Portal Opening"] = {
1290821,
},
["[DNT]End of Dungeon Run Ping for BI"] = {
1290857,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Interact"] = {
1290869,
},
["Preparazione al Volo"] = {
1290874,
},
["[DNT] Spirit Eagle - Maintain"] = {
1290876,
},
["[DNT] Spirit Eagle - Summon"] = {
1290877,
},
["Sintonia Spettrale Ombrale"] = {
1290886,
1290971,
},
["Fato Inesorabile"] = {
1290890,
},
["Freddo Raggelante"] = {
1290894,
},
["Danza Davanti a Tutti"] = {
1290939,
1309902,
1309904,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Hub to Center [DNT]"] = {
1290958,
},
["Espulsione d'Inchiostro"] = {
1291021,
},
["Cosmetic - Arcane Teleport Out"] = {
1290970,
},
["Angered Ritualist - Name Override [DNT]"] = {
1290974,
},
["Angered Cryptguard - Name Override [DNT]"] = {
1290976,
},
["Proiezione di Decimus"] = {
1291025,
},
["Manifestazione Pergamena dei Ren'dorei"] = {
1291032,
},
["[DNT] Player Controlling Vehicle"] = {
1291066,
1311992,
},
["[DNT] Player Controlling Lynx"] = {
1291070,
},
["[DNT] Player Inside WMO"] = {
1291074,
},
["Piazzamento Reliquia sull'Altare"] = {
1291079,
},
["Possesso Reliquia: Lama Fiammeggiante"] = {
1291090,
},
["[DNT] Cosmetic Cosmic Missile - Complete Scenario"] = {
1291091,
},
["12.0.5 Event - Prop Hunt - Tagged Hider onSpawn"] = {
1291092,
},
["Ispezione Reliquia"] = {
1291094,
},
["Rilascio Reliquia"] = {
1291095,
},
["[DNT] Buffer"] = {
1291108,
},
["Phase Transition Stage 01 -> Intermission 01"] = {
1291111,
},
["Fixup [DNT]"] = {
1291122,
},
["Spinta al Volatile"] = {
1291123,
},
["Manichino d'Interazione"] = {
1291131,
},
["Anelli Tempestosi"] = {
1319391,
1319392,
1319393,
},
["Forziere della Ricerca"] = {
1291155,
},
["Rituale Profano"] = {
1291492,
},
["Sigillare i Boccaporti!"] = {
1291158,
},
["Lancio Zuppa!"] = {
1291159,
1291443,
},
["Bomba in Arrivo!"] = {
1291160,
1291161,
},
["Fire Powerup - Despawn [DNT]"] = {
1291740,
},
["12.1 Ula'tek - Temple Traversal - Eagle Cosmetic Signal Summon - 1. Maintain [DNT]"] = {
1291162,
},
["12.1 Ula'tek - Temple Traversal - Eagle Cosmetic Signal Summon - 2. Summon [DNT]"] = {
1291164,
},
["Segnale Aquile Invisibili"] = {
1291165,
},
["12.1 Ula'tek - Temple Traversal - Flightmaster Phase for Eagles [DNT]"] = {
1291166,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Hub to East Entrance [DNT]"] = {
1291171,
},
["Ghermitore di Anime - Espulsione"] = {
1291178,
},
["Rinforzi Abissali"] = {
1291221,
},
["Phase Transition Intermission 01 -> Stage 02"] = {
1291254,
},
["Phase Transition Stage 02 -> Intermission 02"] = {
1291255,
},
["Phase Transition Intermission 02 -> Stage 03"] = {
1291256,
},
["Intermezzo: Immersione"] = {
1291260,
},
["Posizionamento Ancora della Particella Oscura"] = {
1291263,
1291428,
},
["Raccolta Reliquia"] = {
1291265,
1291430,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Center to East Entrance [DNT]"] = {
1291270,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Center to Hub [DNT]"] = {
1291271,
},
["Possesso Reliquia: Pugnali"] = {
1291272,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - East Entrance to Hub [DNT]"] = {
1291279,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - East Entrance to Center [DNT]"] = {
1291288,
},
["Possesso Reliquia Grandascia"] = {
1291307,
},
["Possesso Reliquia: Lancia"] = {
1291314,
},
["[DNT] Hour of Need"] = {
1291332,
},
["Attraverso la Fenditura"] = {
1291336,
1291337,
1291401,
1291402,
1292912,
1297837,
1297841,
1303679,
},
["Fuoco in Buca!"] = {
1291348,
},
["Mantello del Velo di Luce"] = {
1291349,
1296516,
1297319,
1298067,
1300495,
1302114,
1303910,
},
["[DNT] Successful Hit On Pylon"] = {
1291370,
},
["[DNT] Moth Torch Summon"] = {
1291374,
},
["Grant Kill Credit: Candle Workshop [DNT]"] = {
1291376,
},
["[DNT] Summon Venom Pickup Multi"] = {
1291381,
},
["[DNT]Label Group 1"] = {
1291391,
},
["[DNT]Label Group 2"] = {
1291392,
},
["[DNT]Label Group 3"] = {
1291393,
},
["Emergenza Velenosa"] = {
1291397,
},
["Carica Serrata"] = {
1291399,
1291400,
},
["[DNT] Port to Acropolis"] = {
1291407,
1291408,
},
["[DNT] Port to Val"] = {
1291409,
1291410,
},
["Raccolta Lama"] = {
1291426,
},
["[DNT] Blood Barrier"] = {
1291439,
},
["Sfogo Tossico"] = {
1291440,
},
["[DNT] Blood Elf Orphan Time Paradox"] = {
1291447,
1293506,
1293509,
},
["[DNT] Blood Elf Orphan Time Paradox 2"] = {
1291450,
},
["Raccolta Pugnali"] = {
1291453,
},
["Nubifragio Acido"] = {
1291454,
1291462,
1291469,
1291470,
1291476,
1300504,
1300505,
1300506,
1300507,
1300511,
},
["Fumi Virulenti"] = {
1291461,
},
["[DNT] Find Walkable Pup"] = {
1291486,
},
["Aspetto Cucciolo Clone"] = {
1291487,
},
["[DNT] Agility Course End - Cover"] = {
1291490,
},
["[DNT]Dead Players Check"] = {
1291493,
},
["Spore Vili"] = {
1291512,
1291513,
1291607,
1291612,
},
["Dinamo Cronale"] = {
1291522,
},
["[DNT] Cancel Walkable Pup Only"] = {
1291528,
},
["Slime Encounter 2 Aura for Shadow Adds"] = {
1291529,
},
["Fermezza Sanguinosa"] = {
1291530,
},
["Slime Encounter 3 Aura for Fire Adds"] = {
1291531,
},
["Nuovo Profumo d'Anima"] = {
1291532,
1291533,
1291541,
1291550,
1297363,
},
["Collect Full_Layout_Human_Prefab_M01 room"] = {
1291546,
},
["Bile Nociva"] = {
1298880,
1298882,
1298884,
1311673,
},
["Piumaggio Instabile"] = {
1291559,
1291603,
1291610,
},
["Anima Corrosiva"] = {
1291561,
1301467,
1302212,
1302213,
1302258,
1302259,
1304717,
1304871,
1304882,
1304887,
},
["Swarmer Holding Egg [DNT]"] = {
1291577,
},
["Teletrasporto: Terrazza dei Magistri"] = {
1291578,
1312047,
},
["Fauce Ofidica"] = {
1303472,
},
["[DNT] Summon BBEG"] = {
1291582,
},
["[DNT] TEST May delete later"] = {
1291592,
},
["Corpse Extender [DNT]"] = {
1291606,
1292033,
},
["Esplosione Serpente"] = {
1291608,
},
["Kill Big Egg - Damage Spell [DNT]"] = {
1291609,
},
["Spora Vile"] = {
1291613,
},
["Ultimo Nascosto!"] = {
1291616,
},
["Spirito Vorticante"] = {
1291619,
1291620,
1291621,
1300468,
1309288,
1309541,
},
["Trasporto Reliquiario"] = {
1291623,
1292285,
1292286,
},
["[DNT] Resummon Walkable Pup"] = {
1291639,
},
["Aspetto Veicolo Cucciolo Clone"] = {
1291643,
},
["[DNT] Clone Pup Vehicle - Cover"] = {
1291645,
},
["Rilascio Vaso!"] = {
1291653,
},
["[UNUSE]Catalizzatore della Tempesta"] = {
1291654,
},
["Impostazione Velocità 2.5"] = {
1291655,
},
["Impostazione Velocità 10"] = {
1291656,
},
["Cerchio Verde"] = {
1291658,
},
["[DNT] Succeeded in Finding Forever Family"] = {
1291659,
},
["[DNT] Remove Succeeded in Finding Forever Family"] = {
1291660,
},
["[DNT] Cancel Fake Walking Aura"] = {
1291664,
},
["Area Trigger: Turn In (Circle) [DNT]"] = {
1291669,
},
["[DNT] Hide Adopted Pup"] = {
1291670,
},
["[DNT] Pot Pile Highlight"] = {
1291671,
},
["[DNT] Down with the Catch!"] = {
1291673,
1291680,
},
["Sbilanciamento e Stordimento"] = {
1291674,
},
["[DNT] Soul Channel"] = {
1291679,
1291681,
},
["Pietra Rituale del Cacciatore"] = {
1295897,
},
["[DNT] Blood Elf Orphan Time Paradox 3"] = {
1291684,
},
["Occhio di Serpente a Spirale"] = {
1297385,
},
["Ammolite Lucidata"] = {
1301037,
1301039,
},
["Raduno della Spira"] = {
1291693,
},
["Rimozione Candela!"] = {
1291695,
},
["Chiamata del Signore della Progenie"] = {
1291699,
1291703,
1291707,
1291708,
},
["Ala Corrosiva"] = {
1291863,
},
["[DNT] Arcantina Portal Visuals"] = {
1291713,
},
["Assalto di Icaro"] = {
1291722,
1291765,
1291766,
1291774,
},
["Presa Viperina"] = {
1291869,
1291878,
1291899,
1303471,
},
["Nube Mefitica"] = {
1303470,
},
["Sguardo delle Gorgoni"] = {
1302873,
1303469,
},
["Morso di Zul'jan"] = {
1291726,
},
["Nutrimento Pescelince"] = {
1291731,
},
["[DNT] Reset Key to Arcantina Cooldown"] = {
1291732,
},
["Scatto Corrotto"] = {
1291733,
},
["[DNT] Umbral Shell - Summons"] = {
1291757,
1291760,
},
["[DNT] Step Tracker"] = {
1291761,
},
["[DNT]Sunwing Death Marker"] = {
1291768,
},
["Diluvio di Veleno"] = {
1292032,
},
["Minzhi"] = {
1291781,
},
["Return to Location (DNT)"] = {
1291798,
},
["[DNT] PSU Dummy Phase"] = {
1291812,
},
["[DNT] Wick Winder channel"] = {
1291819,
},
["[DNT] Orweyna Leaves"] = {
1291820,
},
["[DNT] Wick Winder apply stack"] = {
1291821,
},
["Push Trigger (DNT)"] = {
1291823,
},
["Zanna Corrosiva"] = {
1291832,
},
["Ping Minchi [DNT]"] = {
1291835,
},
["Sguardo Corrosivo"] = {
1291861,
},
["Squame Corrosive"] = {
1291862,
},
["[DNT] Create Gear"] = {
1291874,
},
["Ricettacolo Rituale degli Spiranima"] = {
1307599,
},
["[DNT] Unlock Challenges"] = {
1291897,
},
["Assalti Incessanti"] = {
1291929,
1291930,
},
["[DNT] Workshop Ready Aura"] = {
1291936,
},
["Candela Bloccata!"] = {
1291937,
},
["Tu No Prende Candela!"] = {
1291938,
},
["Completamento Candela!"] = {
1291947,
},
["[DNT] Crafted Candle visual"] = {
1291948,
},
["[DNT] Candle Pull Success ping"] = {
1291956,
},
["Comunicazione"] = {
1291985,
1292496,
1292759,
},
["Filamento Appiccicoso"] = {
1291986,
1291995,
1292000,
},
["[DNT] Agility Course - End"] = {
1291988,
},
["[DNT] Swing Test"] = {
1291989,
1291992,
1291996,
},
["Cosmetic - Chef Hat - Amani [DNT]"] = {
1291994,
},
["Veleno Melmoso"] = {
1292007,
},
["[DNT] Cancel the Cancel Aura"] = {
1292014,
},
["Dardi Vili"] = {
1292018,
},
["[DNT] Reward Treats - 5"] = {
1292026,
},
["[DNT] Reward Treats - 10"] = {
1292027,
},
["Raccolta Rilevatore"] = {
1292037,
},
["Inventario"] = {
1292038,
1292632,
},
["Posizionamento Faro Telemetrico"] = {
1292045,
},
["[DNT] Placing Beacon"] = {
1292046,
1298140,
1298141,
1298142,
1298245,
1298246,
1298247,
},
["Barriera Legata"] = {
1292051,
1296065,
},
["Slancio Corrosivo"] = {
1292053,
},
["Vigore Eroico"] = {
1292058,
},
["Rimozione Inventario"] = {
1292061,
},
["Esca di Veleno"] = {
1292067,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 001 - bouncy mushrooms 1"] = {
1292075,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 001 - bouncy mushrooms 2"] = {
1292078,
},
["[DNT] Patrol Task Beacon"] = {
1292084,
},
["Resti Irrequieti"] = {
1292085,
},
["[DNT] cancel donation channel"] = {
1292090,
},
["Elementali dell'Acqua"] = {
1292093,
1292094,
1292095,
1292096,
},
["Rope [DNT]"] = {
1292097,
},
["[DNT] Shrine Cosmetic"] = {
1292103,
},
["Lancio del Fungo"] = {
1292104,
1292105,
1300378,
},
["Omnium Anamnesis"] = {
1292108,
},
["[DNT] Medium Event Scheduler - All Events"] = {
1292109,
},
["[DNT] Ice Elemental Channel"] = {
1292110,
},
["[DNT] Fade Effect"] = {
1292111,
},
["Presenza Corrosiva"] = {
1292112,
1292144,
},
["Scintilla dell'Omnium"] = {
1292113,
},
["Tempesta del Tormento"] = {
1292127,
1292128,
1292129,
1292140,
1292146,
1292178,
1292659,
1292663,
},
["Soffocato"] = {
1292151,
},
["Hekte Corrosivo"] = {
1292153,
},
["Piumaggio Litico"] = {
1292166,
1303467,
},
["Poison Cloud Obstacle - Area Trigger Visual [DNT]"] = {
1292161,
},
["Ritorno Devoto"] = {
1292162,
},
["Grant Kill Credit: Commission Sculpture [DNT]"] = {
1292187,
},
["Pergamene dei Tortolliani"] = {
1292189,
},
["12.0 Max Campaign - Ch 1 - Lightblood - Cosmetic Phase Add"] = {
1292192,
},
["Potere Furente"] = {
1292199,
},
["Colpi Infestanti"] = {
1292202,
1298972,
},
["Ferite Gravi"] = {
1292205,
1298984,
},
["Miasma Sgorgante"] = {
1292207,
},
["12.0.7 Showdowns - Naigtal - Transport Skiff - Portal Route"] = {
1292210,
},
["12.0.7 Showdowns - Naigtal - Transport Skiff - Portal Route - Start"] = {
1292216,
},
["Toccato dal Gelo"] = {
1292217,
},
["Totem del Risveglio"] = {
1292218,
1295150,
},
["Rete Miceliare"] = {
1292221,
},
["Scudi del Vuoto"] = {
1292224,
},
["Catene di Gravità"] = {
1293565,
1293843,
},
["Sacrificio Arcano"] = {
1292227,
1295987,
},
["Faucivuote"] = {
1292231,
1293947,
1294004,
},
["Legami Cosmici"] = {
1292232,
1294036,
1294037,
1294039,
1294040,
},
["Fungomanzia"] = {
1292238,
},
["Ciclo Uroborico"] = {
1292249,
1303468,
},
["[DNT] Relic Interact Blocker"] = {
1292259,
},
["Raccolta Ascia di Shadra'kor"] = {
1292269,
},
["Soffi di Vapore"] = {
1292271,
},
["Orrore Cosmico"] = {
1292272,
1294643,
},
["Quasar a Spirale"] = {
1292273,
1294681,
},
["Zolla di Primarfungo"] = {
1292275,
1297754,
1297755,
1297756,
},
["Sollevamento di Veleno"] = {
1292276,
1292544,
},
["Equilibrio d'Essenza"] = {
1292277,
1297829,
},
["Fire Aura - Boss Emote [DNT]"] = {
1292283,
},
["Capsula Galleggiante"] = {
1292288,
},
["Bolla di Residuo"] = {
1292290,
},
["[DNT] Reacting"] = {
1292294,
},
["Conchiglia Davvero Tagliente"] = {
1292299,
1308341,
},
["Totem Fragile di Torga"] = {
1292300,
},
["Acquisizione Lazo del Controllo Mentale"] = {
1292301,
},
["[DNT] Summon Reliquary"] = {
1292302,
1292335,
1292336,
},
["[DNT] Pot knock up"] = {
1292306,
},
["Eco di Jawae"] = {
1292313,
},
["Fiamma Indomabile"] = {
1292323,
},
["Raccolta Bastone della Veglia dell'Aquila"] = {
1292337,
},
["[DNT] Wake Up"] = {
1292341,
},
["Raccolta Braciere della Fiamma Incustodita"] = {
1292347,
},
["Raccolta Corona delle Sette Pretese"] = {
1292351,
},
["Controllo Mentale Divoratore - Lazo"] = {
1292354,
1292355,
},
["Raccolta Ossa del Trovavie"] = {
1292359,
},
["[DNT] Force Cast Tap List"] = {
1292362,
},
["Raccolta Lama del Riflesso di Zan'jali"] = {
1292364,
},
["Tok Tok, Chi Va Là?!?"] = {
1292366,
},
["[DNT] Time of Day - Sunset"] = {
1292370,
},
["[DNT] Time of Day - Sunrise"] = {
1292371,
},
["[DNT] Time of Day - Noon"] = {
1292372,
},
["[DNT] Time of Day - Revert"] = {
1292373,
},
["Occhi Malvagi"] = {
1292388,
1292752,
1292758,
1292761,
},
["[DNT] 12.1 Delves - Season 2 - Renown - 01 - Reward Rank 1 - Decor"] = {
1292393,
},
["Controllo Divoratore"] = {
1292408,
},
["Corsa della Morte"] = {
1292428,
1292429,
1292430,
1292431,
1292469,
1292529,
1292549,
1292550,
},
["[DNT] Boss Kill"] = {
1292438,
},
["Lancio del Pesce"] = {
1292439,
1292440,
1292470,
1292791,
1292792,
1295817,
1295819,
1295821,
},
["[DNT] Relic At Altar"] = {
1292444,
},
["[DNT] Ping Bunny"] = {
1292455,
},
["DNT"] = {
1292471,
1294759,
1294779,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 002 - Ethereal Gun"] = {
1292478,
},
["Arma da Fuoco"] = {
1292487,
},
["Pesce Disgustoso"] = {
1292490,
1296535,
1296872,
},
["[DNT] Erupt"] = {
1292492,
},
["Rilevatore di Pesce"] = {
1292494,
1295448,
},
["Lancia Antica"] = {
1292500,
1292501,
1292502,
1292504,
1292530,
},
["Elica del Vuoto"] = {
1292509,
1292511,
},
["Aura Scintillante Caotica"] = {
1292516,
},
["[DNT] Vehicle Entrance"] = {
1292520,
},
["[DNT] Create Acid Pool"] = {
1292527,
},
["Controllo Mucchio di Malefici"] = {
1292538,
},
["[DNT] Hex Pile Knock Over"] = {
1292542,
},
["Ghostly Ritual Circle Area Trigger Visual [DNT]"] = {
1292551,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Crashing Damage"] = {
1292555,
},
["Miasma dell'Alterazione Mentale"] = {
1292557,
},
["[DNT] Player Inside WMO - Corpse Catcher"] = {
1292559,
1292561,
},
["Spore di Naigtal"] = {
1292563,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Heavy Damage"] = {
1292565,
},
["Interruzione Controllo Mentale"] = {
1292584,
},
["[DNT] Hex Pile Knocked Over"] = {
1292589,
},
["Visuale Oggetto Cosmetico"] = {
1292595,
1293855,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Damage"] = {
1292599,
},
["Object Vehicle - Despawn on Exit [DNT]"] = {
1292600,
},
["12.0.7 Showdowns - Naigtal - Skiff Routes - Bombing Run Crash"] = {
1292620,
},
["12.0.7 Showdowns - Naigtal - Skiff Routes - Bombing Run Splash"] = {
1292624,
},
["Caricamento Inventario"] = {
1292631,
},
["[DNT] Active Participant Check"] = {
1292640,
},
["[DNT] Is Active Participant"] = {
1292641,
},
["Vincolo Sacrificale"] = {
1292643,
},
["Protezione di Med'jai"] = {
1292645,
1292664,
},
["[DNT] Safe Zone"] = {
1292646,
1293535,
1309832,
},
["Pazienza."] = {
1292658,
},
["[DNT] Ping Shrine"] = {
1292660,
},
["Strattone Molto Forte"] = {
1292661,
},
["Teletrasportato!"] = {
1292662,
},
["Spazzata Necrotica"] = {
1292665,
},
["[DNT] Heal Nearest Enemy - 2"] = {
1292667,
},
["[DNT] Is Active Participant - Cancel Aura"] = {
1292671,
},
["[DNT] Heal Ally"] = {
1292672,
},
["[DNT] Heal Nearest Enemy - 1"] = {
1292673,
},
["Teletrasporto Imminente"] = {
1292680,
},
["[DNT] Fear on Death"] = {
1292681,
},
["Fine Spaventosa"] = {
1292682,
},
["Provocatore di Rabbia"] = {
1292689,
},
["Shaja Gives Vial [DNT]"] = {
1292693,
},
["Baraonda Incantata"] = {
1292697,
},
["Pulsazione delle Professioni"] = {
1292704,
},
["Fiamma Incantata"] = {
1292740,
},
["Generic Blue - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1292741,
},
["Spazzata di Gelo"] = {
1292747,
},
["Influenza Corrompente"] = {
1292776,
},
["Trasformazione di Epu"] = {
1292784,
},
["Trasformazione di Nema"] = {
1292785,
},
["Trasformazione di Gebbo"] = {
1292786,
},
["Epu Sconfitta"] = {
1292787,
},
["Gebbo Sconfitto"] = {
1292789,
},
["Nema Sconfitto"] = {
1292790,
},
["Fiamma Glaciale"] = {
1292795,
},
["Fiamme Inquietanti"] = {
1292796,
},
["[DNT] 12.0.7 Event - Prop Hunt - Tutorial - Seeker"] = {
1292801,
},
["[DNT] Destroy Crab Tomalley"] = {
1292802,
},
["Benedizione di Shaja"] = {
1292803,
1302381,
},
["[DNT] Sky is Falling - 2"] = {
1292808,
},
["Scarica di Ghiaccio Immersiva"] = {
1292826,
},
["[DNT] Sky is Falling - 1"] = {
1292819,
},
["[DNT] Sky is Falling - Aura"] = {
1292821,
},
["Guscio Antiveleno"] = {
1292822,
},
["Sospeso"] = {
1292824,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff"] = {
1292825,
},
["[DNT] Obliteration Spheres - Damage Aura"] = {
1292827,
},
["[DNT] Rift Vortex - Effect Aura"] = {
1292830,
},
["[DNT] Obliteration Spheres - 2"] = {
1292837,
},
["[DNT] Obliteration Spheres - 1"] = {
1292839,
},
["[DNT] Obliteration Spheres - Aura"] = {
1292840,
},
["Bolas Appesantite"] = {
1292841,
1293095,
1293417,
1293419,
},
["Tossina Gelida"] = {
1292844,
},
["Posizionamento Ancora Focalizzante"] = {
1292845,
},
["Schioccatrappola Seghettata"] = {
1292848,
1292901,
1292903,
1293374,
1293406,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Enable ExtraAbilities"] = {
1292849,
},
["[DNT] Command Snakeoids"] = {
1292850,
},
["[DNT] Anchor Credit"] = {
1292854,
1292855,
1292856,
1293034,
},
["[DNT] Rift Vortex - 1"] = {
1292859,
},
["Connessione Ancora Focalizzante"] = {
1292860,
},
["[DNT] Rift Vortex - 2"] = {
1292861,
},
["[DNT] Rift Vortex - Aura"] = {
1292862,
},
["Caduta Spirituale"] = {
1292863,
1305692,
},
["Ectorallentato"] = {
1292867,
},
["Spirito Instabile"] = {
1292869,
},
["Connessione Ancorata"] = {
1292872,
1292877,
1292878,
1293037,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Camera Scene - Waiting to Launch"] = {
1292873,
},
["Impantanato"] = {
1292875,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Countdown - Nearby"] = {
1292876,
},
["12.0.7 Showdowns - Naigtal - Skiff - On Bombing Run"] = {
1292882,
},
["[DNT] Range Increase"] = {
1292884,
},
["12.0.7 Showdowns - Naigtal - Skiff - Show Health DISABLED"] = {
1292886,
},
["Passaggio Ancorato"] = {
1292888,
},
["Trivella Bruciante"] = {
1292889,
1292890,
1293004,
},
["Controllo Veleno"] = {
1292892,
},
["Trappole per l'Anima"] = {
1292905,
1293042,
1293104,
},
["Contratto Negoziabile"] = {
1292996,
},
["[DNT] Jump Back 4 yd"] = {
1293009,
},
["[DNT] Summon Decoy"] = {
1293016,
},
["Rivelazione del Vuoto"] = {
1293017,
},
["Pioggia Sssacrificale di Ula'tek"] = {
1293018,
},
["Divoratore Sotto Controllo"] = {
1293019,
},
["Corpse Trap - Visual"] = {
1293026,
},
["Malefiportato"] = {
1293029,
},
["[DNT] Decoy You"] = {
1293032,
},
["Diluvio del Tormento"] = {
1293043,
1293191,
},
["[DNT] Corpse Trap - 1"] = {
1293047,
1293081,
},
["Bufera Serpentina"] = {
1296895,
1296897,
1296899,
},
["Spirito della Ribellione"] = {
1293052,
1293055,
},
["Bomba Accelerante"] = {
1293054,
1293056,
1293060,
1293116,
},
["Anima Redenta"] = {
1293058,
},
["[DNT] Port to Transit Platform"] = {
1293061,
1293062,
1293089,
1293090,
},
["[DNT Dripping Water"] = {
1293064,
},
["[DNT] Waiting for Pick-Up"] = {
1293065,
},
["Veggenza del Vuoto"] = {
1293066,
},
["[DNT] Channeling Wax Cauldron"] = {
1293086,
},
["Capsula di Residuo"] = {
1293097,
},
["Attivazione Trappole per l'Anima"] = {
1293114,
},
["Trasporto Lama del Riflesso di Zan'jali"] = {
1293120,
},
["Saltazione"] = {
1293122,
},
["Serpente a Sonagli Letale"] = {
1298559,
1304527,
},
["[DNT] Clear Voidspire"] = {
1293124,
1294168,
1295592,
},
["Invocazione Tempestosa della Serpe"] = {
1293131,
},
["Fiala di Sangue"] = {
1293135,
1293138,
},
["12.0.7 Week 4 Timer Widget (DNT)"] = {
1293152,
},
["[DNT] Push Out Visual"] = {
1293192,
},
["Trasporto Ascia di Shadra'kor"] = {
1293193,
},
["Trasporto Bastone della Veglia dell'Aquila"] = {
1293195,
},
["Legami del Risveglio"] = {
1293197,
},
["Trasporto Braciere della Fiamma Incustodita"] = {
1293200,
},
["Trasporto Ossa del Trovavie"] = {
1293201,
},
["Trasporto Corona delle Sette Pretese"] = {
1293202,
},
["Caduta Lontana"] = {
1293203,
1293205,
},
["Profondità Ghermitrici"] = {
1293212,
1300470,
1300508,
},
["Smantellamento Protezione Magica"] = {
1293215,
1293364,
1293367,
},
["Globi di Ula'tek"] = {
1293216,
},
["Vortice del Rapimento"] = {
1293217,
1293226,
1293328,
},
["Combinazione Ingredienti"] = {
1293231,
},
["[DNT] Kill Credit - Destroy Ethereal Tools"] = {
1293234,
},
["[DNT] Destroy Harvester Machine"] = {
1293237,
},
["Ondata d'Angoscia"] = {
1293245,
1293250,
1293252,
1293253,
1293255,
1293269,
1293270,
1293271,
1293273,
1293275,
1293276,
1293281,
1293291,
},
["12.1 Delves - TwilightsBlade01 - V04 - Boss: Ping"] = {
1293246,
},
["[DNT] Ula'tek Wind Serpents"] = {
1293272,
},
["[DNT] Candle Yank Warning"] = {
1293279,
},
["[DNT] Bonus Event Eligible Aura"] = {
1293290,
},
["Stendardo da Guerra degli Amani Lacero"] = {
1295770,
},
["Neve Veloce"] = {
1293335,
},
["Esperimento Vile"] = {
1293338,
1293339,
},
["Rappresaglia Irrequieta"] = {
1293343,
},
["Perforavuoto"] = {
1293895,
1293915,
1293917,
},
["[DNT] Drop Any Relic"] = {
1293350,
},
["[DNT] Kill Credit: Hatch Egg"] = {
1293360,
},
["Autouccisione Istantanea - Veleno"] = {
1293365,
},
["Vigore del Veleno"] = {
1293366,
},
["[DNT] Wave of Anguish - Aura"] = {
1293372,
},
["[DNT] Scale"] = {
1293376,
},
["[DNT] Voided Venom"] = {
1293377,
1293900,
},
["Dentro Casa"] = {
1293382,
},
["[DNT] Visibility Booster"] = {
1293384,
},
["Override Display (DNT)"] = {
1293413,
},
["(DNT) Override"] = {
1293416,
},
["Al Timone!"] = {
1293430,
},
["Evocazione: Tokka"] = {
1293431,
},
["[DNT] Port to Cave"] = {
1293435,
1293436,
},
["[DNT] Port to Transit Hub"] = {
1293438,
1293439,
},
["Razzia del Carnefice"] = {
1293457,
},
["Rendere Omaggio"] = {
1293465,
1300043,
1300054,
},
["Calcio d'Inizio"] = {
1293466,
1293469,
},
["Compagnia di Thaze'ala"] = {
1293470,
1300158,
},
["Evocazione: Thaze'ala"] = {
1293471,
},
["12.1 Ula'tek - Warrior - Guardian - Thaze'ala - OnSpawn [DNT]"] = {
1293474,
},
["[DNT] Despawn Spell"] = {
1293488,
},
["[DNT] Energy to 100 (60s)"] = {
1293490,
},
["Infusione d'Essenza degli Hal'hadar"] = {
1293498,
},
["Ka'bubb"] = {
1293503,
1293504,
},
["Arcane Beam Generic - [DNT]"] = {
1293531,
},
["Processione"] = {
1293533,
},
["Protezione dell'Oratore delle Fiamme"] = {
1293534,
},
["Calcio alla Pallateschio"] = {
1293541,
1295252,
1295257,
1297411,
1297412,
1297415,
1297424,
},
["[DNT] Well Visual"] = {
1293547,
},
["Oscurità Traboccante"] = {
1293564,
},
["[DNT] Standing In Fishing Spot"] = {
1293572,
},
["Attivatore Marchio della Morte"] = {
1293579,
},
["[DNT] AreaTrigger Hit"] = {
1293580,
},
["[DNT] Grub Hit"] = {
1293581,
},
["[DNT] Worm Hit"] = {
1293585,
},
["Raccolta Canoa Rinforzata di Codatinta"] = {
1293587,
1293590,
},
["[DNT] Abyss Angler - Reward - Scaling"] = {
1293593,
},
["[DNT] Ride Aura"] = {
1293596,
},
["Illuminazione Lancio Demolitore"] = {
1293603,
},
["Illuminazione Lancio Frantumante"] = {
1293610,
},
["Energia Sfrenata"] = {
1293616,
},
["Espulsione Oscurità"] = {
1293614,
},
["[DNT] Fel Grub Spawn Aura"] = {
1293622,
},
["[DNT] Kill Credit: Find Hatchling"] = {
1293679,
},
["Raccolta Stoppino"] = {
1293680,
},
["[DNT] Freed Candle Channel"] = {
1293683,
},
["[DNT] Floating Candle Visuals"] = {
1293684,
},
["False Apparenze"] = {
1293691,
1293707,
},
["12.1 Delves - TwilightsBlade01 - V04 - Bottomless Pit: Change State"] = {
1293702,
},
["[DNT] Void Stone"] = {
1293703,
},
["Immunità a Rotazione"] = {
1293713,
1293715,
1293716,
1293717,
1293721,
1293723,
1293725,
},
["Ancora di Salvezza"] = {
1293731,
1293759,
},
["[DNT] Lifeline Connection"] = {
1293732,
},
["Ecco Un'Altra Storia"] = {
1293744,
1293766,
1321550,
1321551,
1321552,
1321553,
1321554,
1327160,
1327176,
1327189,
1327192,
1327195,
1327197,
},
["Riflusso Vile"] = {
1293749,
1302964,
1302966,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Bindsight"] = {
1293753,
},
["[DNT] Lifeline Rez"] = {
1293756,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Large, Tall"] = {
1293757,
},
["Dezi Throw Scrolls 01 - Periodic Trigger [DNT]"] = {
1293770,
},
["Dezi Throw Scrolls 02 - Missile [DNT]"] = {
1293773,
},
["[DNT] Wake of the Darkwell Completion RP"] = {
1293778,
},
["[DNT] Candle Workshop Start Notification"] = {
1293780,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 002 - Ethereal Gun Destroyed"] = {
1293791,
},
["Riparazione Scialuppa"] = {
1293797,
},
["[DNT] Remove Lifeline Connection"] = {
1293832,
},
["[DNT] Death World"] = {
1293837,
},
["Protetto dalla Vita"] = {
1293840,
},
["[DNT] Life Shielded Area Trigger"] = {
1293841,
},
["Canoa Malridotta"] = {
1293869,
1294083,
},
["Lancio Larva"] = {
1293873,
},
["Pozza del Potenziamento"] = {
1293879,
},
["[DNT] Empowerment Area Trigger"] = {
1293884,
},
["[DNT] Exited Vehicle"] = {
1293890,
},
["[DNT] Aggro Pulse"] = {
1293892,
},
["12.1 Delves - Fungarians03 - V04 - T3: Target Aura"] = {
1293893,
},
["Lancia da Guardia dello Spezzamagie"] = {
1293894,
},
["Modalità"] = {
1293896,
},
["Spinta Scelta Personaggio"] = {
1293897,
},
["Livello del Mondo - Eroico"] = {
1293898,
1295714,
},
["Livello del Mondo - Mitico"] = {
1293899,
1295715,
},
["12.1 Delves - Fungarians03 - V04 - Taxi: T3 Patrol A"] = {
1293903,
},
["Gemello Generato dal Veleno"] = {
1293910,
1294000,
},
["[DNT] Summon Canoe"] = {
1293912,
1294108,
},
["[DNT] Emerge Aura"] = {
1293913,
},
["[DNT] Ping Players"] = {
1293914,
},
["12.1 Delves - Fungarians03 - V04 - T3 Taxi: Anim Replace"] = {
1293916,
},
["Creazione Emetico di Dezi"] = {
1293933,
1293936,
},
["Epurazione Veleno"] = {
1293939,
1308203,
},
["Ricompensa Enigma"] = {
1293943,
},
["Balance Points Mini-Game 07 - Kill Credit to Player Only [DNT]"] = {
1293944,
},
["Aggiunta Veleno a Sinistra"] = {
1293951,
},
["Aggiunta Veleno al Centro"] = {
1293952,
},
["Aggiunta Veleno a Destra"] = {
1293953,
},
["Onda d'Urto Decimante"] = {
1293960,
},
["Convocazione del Vuoto"] = {
1293961,
1293963,
1293964,
},
["Cascata Avvizzente"] = {
1293974,
1293975,
1293976,
1293977,
},
["[DNT] Candle Shutdown Ping"] = {
1293984,
},
["[DNT] Waves of Anguish - Delay"] = {
1293993,
},
["[DNT] Waves of Anguish - Periodic"] = {
1293994,
},
["[DNT] Empowerment Tether - Delay"] = {
1293995,
},
["[DNT] Empowerment Tether - Periodic"] = {
1293996,
},
["[DNT] Creeping Rot - Delay"] = {
1293997,
},
["[DNT] Creeping Rot - Periodic"] = {
1293998,
},
["Morti Rituali"] = {
1294015,
},
["Tauren Male Mask - Kid Visual"] = {
1294016,
},
["[DNT] Ping Players - Aura"] = {
1294024,
},
["[DNT] Entry - Player Choice, Abundant Run x1 Cover"] = {
1294027,
},
["[DNT] Remove Powers and Inventory"] = {
1294038,
},
["NPC Juggle Torch (Juggling) - until canceled"] = {
1294044,
},
["Esplosione del Processore Fungino"] = {
1294049,
},
["Onde del Lamento"] = {
1294050,
1294394,
1294467,
1294469,
},
["[DNT] Empowerment Tether - Summon"] = {
1294052,
},
["Passo Spirituale"] = {
1294101,
},
["[DNT] Sky is Falling - Delay"] = {
1294061,
},
["[DNT] Brazier Aura"] = {
1294069,
1294158,
},
["Ghostly Circle Area Trigger Visual [DNT]"] = {
1294079,
},
["[DNT] Waves of Anguish - Random Locator"] = {
1294085,
},
["12.0.7 Showdowns - Naigtal - Skiff - Rider - Up Top"] = {
1294090,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire Top - Bomb"] = {
1294091,
},
["Protezione dal Veleno"] = {
1294117,
1294160,
1295264,
},
["[DNT] Sound - Test - RTPC - Player Altitude - Activate Sound Kit"] = {
1294096,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire - Bomb"] = {
1294097,
},
["[DNT] Creeping Rot - Random Locator"] = {
1294098,
},
["Guardian: Baraat The Longshot (DNT)"] = {
1294100,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Bomb - Fire Impact"] = {
1294102,
},
["Baraat l'Infallibile"] = {
1294103,
},
["Emetic Administered - Medic La'una Vomits [DNT]"] = {
1294118,
},
["[DNT] Brazier Aura 5 Count"] = {
1294139,
},
["[DNT] Brazier Aura 10 Count"] = {
1294142,
},
["Sobering Elixir 02 - Kill Credit to Player Only [DNT]"] = {
1294166,
},
["Alchimia Dimenticata"] = {
1294172,
},
["Rimozione Ragnatela"] = {
1294176,
},
["[DNT] Brazier Aura Trigger"] = {
1294181,
},
["[DNT] Naigtal Fungal Spores VFX"] = {
1294193,
},
["Scintilla delle Maree"] = {
1305974,
},
["Esorcismo della Corruzione"] = {
1294216,
},
["[DNT] Ghostly"] = {
1294224,
1310097,
},
["[DNT] Ghostly Slime Puddle"] = {
1294227,
},
["Sangue di Sszorak"] = {
1294235,
},
["Rabbia di Sszorak"] = {
1294237,
},
["Mistura di Vashnik"] = {
1294244,
1294250,
},
["Spinta degli Alaspirito"] = {
1294245,
1305697,
},
["[DNT] Nascent Objectives Passed"] = {
1294249,
},
["[DNT] Exit Stairs Attained"] = {
1294257,
},
["[DNT] Nascent Event Cleanup"] = {
1294262,
},
["[DNT] Crypt Exit"] = {
1294267,
},
["[DNT] Brazier Aura 50 Count"] = {
1294278,
},
["Talismano della Guida dell'Anima"] = {
1294286,
},
["Canalizzazione Cura Cosmetica"] = {
1294294,
},
["Bile di Sangue"] = {
1294296,
1294298,
1294306,
1295951,
},
["[DNT] Collect Full_Layout_BloodElf_Prefab_S02 Room"] = {
1294317,
},
["[DNT]Arcane Rift Visual"] = {
1294325,
},
["Oculus del Cercatore d'Impulsi"] = {
1296971,
},
["Fischietto d'Osso Ofidico"] = {
1296890,
},
["Veleno Laceraspirito"] = {
1297099,
},
["[DNT]Void Infusion"] = {
1294337,
},
["Bile Annerita"] = {
1294346,
1294355,
1294359,
1294553,
1295949,
},
["Attiva/Disattiva Punteggi"] = {
1294424,
},
["Distruzione Piattaforma Centrale"] = {
1294433,
1294434,
1300532,
1301513,
1307268,
1307521,
1312399,
1312411,
},
["Attacco al Vaso!"] = {
1294435,
1294436,
},
["[DNT] Sound - Test - RTPC - Test Dungeon Aura - Activate Aura on Player (No Visual)"] = {
1294437,
},
["[DNT] Sound - Test - RTPC - Player Has Test Dungeon Aura - Activate Sound Kit"] = {
1294438,
},
["12.1 Delves - All - Ula'tek Poison Pool - Spawn Spell: Small, Tall"] = {
1294439,
},
["Tempesta di Spore"] = {
1294464,
},
["[DNT] Vehicle Exit Spell"] = {
1294473,
},
["Fledgling Corpseburster 01 - Summon [DNT]"] = {
1294474,
},
["Ordine di Epidemia"] = {
1294478,
1294480,
},
["Tracciatore Corruzione Contenuta"] = {
1294479,
},
["[DNT] Vehicle Spawn Spell"] = {
1294484,
1294485,
},
["[DNT] Showdowns - Val - Start Conversation with Umbrawarden"] = {
1294486,
1299159,
1299160,
},
["[DNT] Lost Teleport"] = {
1294492,
1294505,
1294506,
1294507,
1294512,
1294526,
1294528,
1294554,
1299630,
},
["[DNT] Knockdown Blocker"] = {
1294495,
},
["Erbe Medicinali"] = {
1294511,
},
["DNT 12.0.5 Event - Prop Hunt - Seeking - Ability - 2 - Dispel Magic - NEW TEST Impact"] = {
1294627,
},
["[DNT] Kill Automaton"] = {
1294522,
},
["[PH] Spirit Vission"] = {
1294532,
},
["Potenziamento Fiammeggiante"] = {
1294539,
1294540,
1294542,
1294547,
},
["Rinascita Spirito"] = {
1294556,
1294558,
1294559,
1294560,
},
["Sibilo Penetrante"] = {
1294557,
},
["Creazione Pergamena Curativa"] = {
1294564,
},
["[DNT] Wick Pickup Highlight"] = {
1294576,
},
["[DNT] Carrying pot pile visual"] = {
1294577,
},
["[DNT] Dragging wick pile"] = {
1294578,
},
["[DNT] wick pile summon"] = {
1294579,
},
["[DNT] wick pile charge"] = {
1294580,
1312425,
},
["[DNT] wick pile rope channel"] = {
1294581,
},
["[DNT] Endeavor - summon wax slime"] = {
1294583,
},
["[DNT] Repel waxball"] = {
1294584,
},
["[DNT] Endeavor - summon wax ball"] = {
1294589,
},
["[DNT] waxphere anim"] = {
1294590,
},
["[DNT] Wax sphere scale stacks"] = {
1294593,
},
["[DNT] Wax sphere moving periodic"] = {
1294594,
},
["[DNT] wax sphere remove stacks"] = {
1294595,
},
["[DNT] Wax ball expire"] = {
1294596,
},
["12.1 Delves - Mixed01 - V04 - Book: Interact, Vertical"] = {
1294597,
},
["[DNT] Ping Wax Sculptor: Arator [cost: 5]"] = {
1294600,
},
["[DNT] Ping Wax Sculptor: Weird Chicken [cost: 1]"] = {
1294603,
},
["[DNT] Ping Wax Sculptor: Cappy [cost: 3]"] = {
1294606,
},
["[DNT] Ping Wax Sculptor Special: Surprise [cost: 3]"] = {
1294608,
},
["Ula'viscere"] = {
1294614,
},
["Mostruosità Indicibile"] = {
1294616,
},
["Rovina Travolgente"] = {
1294618,
},
["[DNT] Grant Corruption Reward"] = {
1294619,
1301830,
1301831,
1301832,
},
["12.1 Delves - Mixed01 - V04 - Skitterfly: Spell Visual"] = {
1294632,
},
["Annientamento Incombente"] = {
1294641,
},
["[DNT]Arcane Rift"] = {
1294647,
},
["Ondata Velenosa"] = {
1294654,
},
["[DNT] Capture Point Stacks"] = {
1294657,
1300081,
},
["[DNT] 12.1 Sound - RTPC - Activate Aura on Player (No Visual)"] = {
1294658,
},
["[DNT] Remove Capture Point Stacks"] = {
1294659,
1300080,
},
["[DNT] Capture Point Stacks - Cover"] = {
1294662,
1300071,
},
["12.1 Delves - Mixed01 - V04 - T3 Regurgitate: Summon"] = {
1294664,
},
["12.1 Delves - Mixed01 - V04 - T3 Regurgitate: Targeting"] = {
1294667,
},
["[PH] Horse with Hat"] = {
1294677,
},
["Aura Manichino"] = {
1294691,
},
["Hal'hadar in Trappola"] = {
1294733,
},
["Creatura in Trappola"] = {
1294734,
},
["Personaggio in Trappola"] = {
1294735,
},
["Schierabile"] = {
1294741,
},
["Vento Inflessibile del Re"] = {
1294745,
},
["[DNT] Ping Wax Sculptor: Junk Pile [cost: 1]"] = {
1294748,
},
["[DNT] Capture Point Aura"] = {
1294749,
1300053,
},
["Credit Aura (DNT)"] = {
1294753,
},
["[DNT] Capture Point Done"] = {
1294755,
1300084,
},
["Infuso di Veleno"] = {
1294756,
},
["Frenesia Venefica"] = {
1294762,
1294764,
},
["Generic: Interact"] = {
1294772,
},
["Sciame Rombante"] = {
1294775,
},
["[DNT]Warlock Visual"] = {
1294781,
},
["12.1 Delves - Mixed01 - V04 - Book: Interact, Horizontal"] = {
1294783,
},
["Pietrificazione Cristallina"] = {
1294784,
1294807,
},
["[DNT] Spawn Visual"] = {
1294787,
},
["[DNT] Kill Credit - North"] = {
1294790,
},
["[DNT] Kill Credit - East"] = {
1294791,
},
["[DNT] Kill Credit - South"] = {
1294792,
},
["[DNT] Kill Credit - West"] = {
1294793,
},
["Gas Venefico"] = {
1294797,
},
["12.0.7 Showdowns - Naigtal - Skiff - Enter Phase DISABLED"] = {
1294814,
},
["Skiff Rider Aura - Gun / Repair"] = {
1294817,
},
["Purificazione Veleno"] = {
1294829,
1296183,
1296329,
1296336,
},
["Sonaglio"] = {
1294849,
1294859,
1294876,
1294920,
},
["Artiglio Frigido"] = {
1294851,
1294852,
},
["Provocazione Umiliante"] = {
1294855,
1295117,
},
["Onda d'Urto Galattica"] = {
1294858,
},
["Egg Kill Credit [DNT]"] = {
1294863,
},
["Cosmetic - Small Squish [DNT]"] = {
1294865,
},
["Tartaruga da Guerra"] = {
1294871,
1295008,
1295011,
1299027,
1299036,
1299051,
1299058,
1299060,
1299105,
1299106,
},
["Creazione Pergamena Curativa, Secondo Tentativo"] = {
1294885,
},
["Risveglio del Crepuscolo"] = {
1294886,
},
["Skiff Rider Aura - Bomb"] = {
1294891,
},
["Eradicatore d'Infestazione di Ruma"] = {
1295253,
},
["Lanciatori di Gusci di Fuoco"] = {
1294908,
},
["Prestanza Impareggiabile"] = {
1294905,
},
["Foraggio Abbondante"] = {
1294926,
1297381,
},
["Fiamma Serpeggiante"] = {
1295395,
},
["Replica Impareggiabile"] = {
1294935,
},
["[DNT] First Recording"] = {
1294947,
},
["[DNT] Second Recording"] = {
1294948,
},
["[DNT] Third Recording"] = {
1294949,
},
["Bombardamento di Conchiglie"] = {
1294953,
1294955,
1300349,
},
["Azta'rec Spawn [DNT]"] = {
1294959,
},
["12.1 Delves - TwilightsBlade01 - V04 - T3 Taxi: Anim Replace"] = {
1294960,
},
["Annientamento della Tartaruga"] = {
1294962,
1294974,
},
["Kill Credit x30 (DNT)"] = {
1294970,
},
["Ora del Bagno"] = {
1294985,
},
["Arsenale Rivendicato"] = {
1294991,
},
["[DNT]RP Fel Channel"] = {
1294998,
},
["[DNT]  The Coiled Isle to Sanctum"] = {
1294999,
},
["[DNT] Sanctum to The Coiled Isle"] = {
1295001,
},
["[DNT]RP Fel Channel Fel Guard"] = {
1295007,
},
["Azta'rec"] = {
1295038,
1295148,
},
["Cancel Conversations & Update Phase Shift [DNT]"] = {
1295044,
1308570,
1299300,
},
["Rituale Ancorato"] = {
1295056,
},
["Cristallo Agitato"] = {
1295061,
},
["[DNT] Summon Battery"] = {
1295075,
},
["Infezione Esplosiva"] = {
1295082,
1295166,
1299949,
},
["Infezione Prosciugante"] = {
1295083,
1295214,
1295231,
1295244,
1295380,
1295382,
1295584,
1299941,
},
["[DNT] Void Channeling / Precast"] = {
1295088,
},
["[DNT] Bunny Aura"] = {
1295089,
},
["[DNT] Void Ground Indicator"] = {
1295098,
},
["Gemelli"] = {
1308193,
1308513,
},
["[DNT] Halduron Shoots Bow - Missile"] = {
1295108,
},
["Anticamera Meridionale"] = {
1295118,
},
["Bagliore Lucente"] = {
1295147,
},
["Esplorazione Dimenticata"] = {
1295151,
},
["[DNT] Break Targeting + Uninteractible"] = {
1295154,
},
["Fendente d'Artiglio"] = {
1295158,
},
["[DNT] Library Hallway"] = {
1295160,
},
["Prey Ghostly Cosmetic"] = {
1295172,
},
["[DNT] Boss Clickie"] = {
1295189,
1320757,
1320763,
1322056,
1325863,
},
["<DNT> Rock"] = {
1295199,
},
["Armatura di Stoffa"] = {
1295205,
},
["Ping Injured Soldiers [DNT]"] = {
1295206,
},
["[DNT] Moth Hunt Tracking Quest Display Counter"] = {
1295212,
},
["Create Alluring Nostrum (DNT)"] = {
1295215,
1295217,
},
["Create Liquid Luster (DNT)"] = {
1295216,
1295218,
},
["Armature di Cuoio"] = {
1295220,
},
["Armature di Maglia"] = {
1295221,
},
["Armatura a Piastre"] = {
1295222,
},
["[DNT] Teleport to Siege"] = {
1295241,
},
["Vapore Iniettato di Gelo"] = {
1295248,
},
["[DNT] Teleport to Baine Scenario"] = {
1295249,
},
["Stirred Warrior (DNT)"] = {
1295251,
},
["At Advert (DNT)"] = {
1295254,
},
["Vapore del Famelico del Vuoto"] = {
1295256,
1295575,
},
["Vapore di Spore Fungine"] = {
1295262,
},
["Ricettacolo del Risveglio"] = {
1295263,
1297631,
1297632,
1313131,
},
["Neutralizzazione del Veleno"] = {
1295265,
},
["Vapore Spezza-Legame"] = {
1295266,
1295536,
},
["Escape Rope [DNT]"] = {
1295291,
1310526,
},
["Corda per Fuga"] = {
1295292,
1295294,
1310528,
1310529,
},
["Proiettore della Barriera di Mana"] = {
1295295,
},
["Amplificatore di Onda d'Urto"] = {
1295296,
},
["Piuma di Alaspirito"] = {
1295297,
},
["Pallateschio"] = {
1295299,
1295300,
1295302,
1305887,
1305888,
},
["[DNT] Pause Energy"] = {
1295306,
},
["[DNT] slime prisoner EAB"] = {
1295309,
},
["Resistenza!"] = {
1295310,
},
["Palla Irregolare"] = {
1295317,
1295320,
},
["[DNT]Pull-In Orb Immunity Aura"] = {
1295319,
},
["[DNT] Spore Vehicle - Summon"] = {
1295334,
},
["[DNT] Spore Vehicle Creature Aura"] = {
1295339,
1295378,
1295379,
},
["[DNT] Shrink Aura"] = {
1295340,
},
["[DNT] Spore Knockback"] = {
1295352,
1295355,
},
["Stritolamento di Spora"] = {
1295372,
},
["[DNT] Spore Eject"] = {
1295391,
},
["[DNT] Exit Spore"] = {
1295394,
},
["Frenesia Territoriale"] = {
1295399,
},
["Pinzata Definitiva!"] = {
1295402,
},
["Istinto Anormale"] = {
1295403,
},
["Ciprinodonte Maculato"] = {
1295404,
1295412,
},
["Tlhapi Tossico"] = {
1295405,
1295413,
},
["Cannide di Ula'tek"] = {
1295406,
1295414,
},
["Pescemelma Solforoso"] = {
1295407,
1295415,
},
["Divorastelle a Spirale"] = {
1295408,
1295416,
},
["Guizzante Sporco"] = {
1295409,
1295417,
},
["Pesce Palla Inquinato"] = {
1295410,
1295418,
},
["Sciamamorbo"] = {
1295411,
1295419,
},
["Isola Serpeggiante"] = {
1295420,
},
["Pesca di Veleno"] = {
1295421,
1306775,
},
["Pesca nel Tempio"] = {
1295422,
1306779,
},
["Stella Marina Dorata"] = {
1295424,
},
["[DNT] Summon Wick"] = {
1295438,
},
["Veleno Klaxxide"] = {
1295446,
},
["Presenza Malevola"] = {
1295449,
},
["Trasporto di Mezza Estate"] = {
1295458,
1296289,
},
["Sollevazione Galattica"] = {
1295468,
},
["[DNT] Where Do I Go"] = {
1295461,
},
["Teletrasporto: Savane"] = {
1295466,
1297706,
},
["Accelerante del Vuoto"] = {
1295476,
},
["[DNT] Fungus Spawn Aura - Anim"] = {
1295478,
},
["[DNT] Fungus Bloom Aura"] = {
1295479,
},
["[DNT] Wick Shutdown Ping"] = {
1295480,
},
["[DNT] Fungus Spawn Aura - Fungus"] = {
1295485,
},
["[DNT]Dark Prayer Fixate Cancel"] = {
1295486,
},
["Gabbia del Vuoto"] = {
1295496,
1303942,
},
["[DNT] Void Corruption Aura"] = {
1295547,
},
["Scavo di Radice Avvizzita"] = {
1295573,
},
["Concentrazione di Ula'tek"] = {
1295582,
},
["Eco Angosciata"] = {
1295585,
1301407,
1301500,
},
["[DNT] No Take Candle! [OLD VERSION]"] = {
1295587,
},
["Propulsione a Razzo"] = {
1295593,
1295594,
},
["Intagliatore del Vuoto"] = {
1295599,
},
["Bombardamento Nebuloso"] = {
1295602,
1295642,
1295646,
1295648,
1295652,
},
["Fibbia"] = {
1295604,
1295605,
},
["Colpo Strisciante"] = {
1295619,
},
["Esplorazione del Labirinto Attiva"] = {
1295616,
},
["Caduta del Vespro"] = {
1295618,
},
["Completamento Stanze del Labirinto"] = {
1295620,
},
["Calore 2"] = {
1295625,
},
["Passo della Distorsione"] = {
1295631,
1295634,
1295637,
},
["Burrasca di Rinforzo"] = {
1295649,
},
["Maschera Antifungina"] = {
1295660,
1295686,
},
["Incantamenti Confortante"] = {
1295662,
},
["Freccia Rampino"] = {
1295677,
},
["[DNT] Pot Retaliate"] = {
1295680,
},
["Portale di Azta'rec"] = {
1295693,
},
["Pozza Nociva"] = {
1295702,
},
["Informazioni Codificate"] = {
1295709,
},
["Violazione Console"] = {
1295712,
},
["5 Minuti di Risucchio"] = {
1295726,
},
["Non Codardo"] = {
1295729,
},
["[DNT] Screen Effect - Legion"] = {
1295746,
},
["[DNT] Screen Effect - Scourge"] = {
1295747,
},
["Assalto Entropico"] = {
1295748,
},
["Attraversamento Distesa"] = {
1295750,
1295751,
},
["[DNT] Screen Effect - Void"] = {
1295755,
},
["[DNT] Screen Effect - War"] = {
1295757,
},
["[DNT] Screen Effect - Old Gods"] = {
1295759,
},
["[DNT] Screen Effect - Stormy"] = {
1295765,
},
["12.1 Delves - TwilightsBlade02 - V04 - Relics: Spawn"] = {
1295769,
},
["[DNT] Screen Effect - Titans"] = {
1295774,
},
["12.1 Delves - TwilightsBlade02 - V04 - Relic B: Spawn"] = {
1295786,
},
["Lancia di Veleno"] = {
1295790,
1295799,
1295800,
},
["Ondata Pestilenziale"] = {
1306875,
1312427,
},
["Dono Uroborico"] = {
1295803,
},
["Fiamme Zampillanti"] = {
1295806,
},
["Tecnologia Traslocata"] = {
1295810,
},
["[DNT] Earthen Hammer Work"] = {
1295813,
},
["Fazione delle Tempeste"] = {
1295827,
},
["Viticcio Elastico a Molla"] = {
1295830,
},
["[DNT] Vine Knockback"] = {
1295847,
1295849,
},
["[DNT] Vine Knockdown"] = {
1295850,
},
["Gas Soporifero"] = {
1295851,
1295877,
},
["Liberazione Viticcio a Molla"] = {
1295853,
},
["Schegge Tagliuzzanti"] = {
1295854,
},
["Torpore di Spore"] = {
1295855,
},
["Presa Viticcio a Molla"] = {
1295871,
},
["Raffica di Fuocogelo"] = {
1295886,
1295891,
1295895,
1295935,
1295945,
1295948,
},
["Ping Hungry Soldiers [DNT]"] = {
1295890,
},
["[DNT]Despawn time"] = {
1295894,
},
["Missiva Incantata del Magistro"] = {
1295896,
1303933,
1309638,
},
["Rituale Versatile"] = {
1295898,
},
["Rituale Critico"] = {
1295899,
},
["Rituale Celere"] = {
1295900,
},
["Rituale Magistrale"] = {
1295901,
},
["Mappa Stellare Proiettata"] = {
1295915,
1300236,
1303893,
},
["Multiguardia di Tokka"] = {
1305857,
},
["Dardo Prismatico"] = {
1295944,
1295946,
},
["Bagliore di Lindormi"] = {
1295927,
1295986,
},
["[DNT] Lindormi's Glow - Disable"] = {
1295932,
1295959,
},
["12.1 Delves - DevouringHost01 - V04 - T1: Missile"] = {
1295943,
},
["Esplosione Elementale"] = {
1309818,
},
["Nube di Tossine"] = {
1295955,
1309108,
},
["12.1 Delves - DevouringHost01 - V04 - Slime: Spawn"] = {
1295956,
},
["[DNT] Lindormi's Glow - Enable"] = {
1295957,
},
["Aquila Spettrale Rapida"] = {
1295958,
},
["[DNT] Pick Up Goober"] = {
1295982,
},
["Muori Per Me"] = {
1298270,
},
["Teletrasporto: Tempesta del Vuoto"] = {
1295992,
1295993,
1297765,
1297766,
},
["Comando Tossico"] = {
1295996,
},
["12.0 - Housing - Jukebox - Play Song from Criteria"] = {
1295999,
1296038,
},
["Ordine alla Bestia"] = {
1296000,
},
["Missile di Spore"] = {
1296007,
},
["Capibarriera"] = {
1296032,
},
["Riproduzione \"Leggende di Azeroth"] = {
1296033,
1296060,
},
["Maledizione degli Aqir"] = {
1296548,
1296549,
1296669,
1296903,
1296910,
1297366,
1312692,
},
["Spegnimento Musicofono"] = {
1296044,
1296074,
},
["Barriera Temporanea"] = {
1296064,
},
["Armamento Detonatore a Distanza"] = {
1296075,
},
["Riproduzione \"La Legione Infuocata"] = {
1296080,
1296081,
},
["Traslocazione Telemetrica"] = {
1296082,
},
["Protocollo di Salva"] = {
1296085,
1296086,
},
["Riproduzione \"L'Ira del Re dei Lich"] = {
1296090,
1296091,
},
["Riproduzione \"La Devastazione"] = {
1296096,
1296097,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: NE Stair, Periodic"] = {
1296098,
},
["Riproduzione \"Cuore di Pandaria"] = {
1296100,
1296101,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: NE Stair, Summon"] = {
1296102,
},
["Riproduzione \"Mondi assediati"] = {
1296103,
1296104,
1296112,
},
["[DNT] Jump Back 4 yd From StringID"] = {
1296106,
},
["[DNT] Jump Back 4 yd To StringID"] = {
1296108,
},
["Riproduzione \"Angelico"] = {
1296122,
1296123,
},
["Riproduzione \"Fantasma"] = {
1296125,
1296126,
},
["Piazzamento Detonatore a Distanza"] = {
1296127,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Intro Room Stair, Summon"] = {
1296131,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Intro Room Stair, Periodic"] = {
1296132,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: SE Stair, Summon"] = {
1296136,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: SE Stair, Periodic"] = {
1296137,
},
["Ping Underequipped Soldiers [DNT]"] = {
1296139,
},
["Forza Equipaggiamento Lancia degli Amani"] = {
1296142,
},
["Battle-Ready Amani Name Override [DNT]"] = {
1296144,
},
["Attivazione Detonatori"] = {
1296194,
1297375,
},
["Orgoglio del Soldato"] = {
1296209,
},
["Scatto Necrotico"] = {
1296213,
1296229,
1296230,
1296387,
1296436,
},
["Recupero Risorssse"] = {
1296216,
1298220,
1309522,
},
["[DNT]Physical Cone RP Impact"] = {
1296218,
},
["[DNT]Nature Cone RP Impact"] = {
1296224,
},
["Intensificazione Implacabile"] = {
1296227,
1296228,
},
["[DNT] Throw Umbral Attuning Shard"] = {
1296232,
},
["Trasferimento Dati"] = {
1296233,
},
["[DNT] Kill Credit Unused"] = {
1296234,
},
["Sorpresa Esplosiva"] = {
1296235,
1296245,
1296249,
1297625,
},
["Assegnazioni"] = {
1296236,
},
["Elusione e Tempismo"] = {
1296237,
},
["Identificazione dei Consumabili"] = {
1296239,
},
["Salute, Barriera e Cure"] = {
1296240,
},
["Energia e Focus"] = {
1296241,
},
["Rinforzi Nemici"] = {
1296242,
},
["Difese ed Elusione dei Danni"] = {
1296246,
},
["Badile Frantumante"] = {
1296251,
1296252,
},
["Evocazione: Uova"] = {
1296281,
},
["[DNT] Tortollan Collectible Visual"] = {
1296287,
},
["Teletrasporto: Regni Orientali"] = {
1296288,
1297353,
},
["(DNT) Showdowns"] = {
1296293,
},
["Protocollo di Protezione degli Hal'hadar"] = {
1296294,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp: Summon, Right"] = {
1296302,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Long Ramp, Periodic"] = {
1296303,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp: Summon, Left"] = {
1296304,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp, Left: Periodic"] = {
1296305,
},
["Veleno Desquamante"] = {
1296335,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: North Bridge, Summon, Right"] = {
1296357,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: North Bridge, Periodic"] = {
1296358,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: North Bridge, Summon, Left"] = {
1296360,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Top, Summon"] = {
1296367,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Top, Periodic"] = {
1296368,
},
["Preparazione all'Evacuazione"] = {
1296369,
1296384,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Middle, Summon"] = {
1296370,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Middle, Periodic"] = {
1296371,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Bottom, Summon"] = {
1296382,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Bottom, Periodic"] = {
1296383,
},
["Salma Eruttante"] = {
1296391,
},
["Lancia da Affondo"] = {
1296395,
1296411,
1296414,
1296417,
},
["UNUSED 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - unlock - level 1"] = {
1296399,
},
["[DNT]Cancel Cast Down Targeting Aura"] = {
1296406,
},
["Poltiglia Desquamante"] = {
1296415,
1299149,
},
["UNUSED 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - unlock - Grapple - level 1 (and 2)"] = {
1296421,
},
["Distruzione di Kith'ix"] = {
1296435,
1296437,
},
["[DNT] Observation"] = {
1296442,
},
["Praticamente Maiale"] = {
1296449,
},
["Proteina Vegetale"] = {
1296450,
},
["Fungo del Mistero"] = {
1296454,
1296457,
1296517,
},
["Fissazione Irrequieta"] = {
1296458,
1296459,
},
["Angoscia di Astalor"] = {
1296460,
1296463,
1308082,
},
["[DNT] Kill Credit: Hatch Single Egg"] = {
1296464,
},
["[DNT] Ritual Pole Destroyed"] = {
1296465,
},
["Grumo di Veleno Neutralizzato"] = {
1296472,
},
["Marchio di Astalor"] = {
1296474,
},
["Rapidità Misteriosa"] = {
1296480,
},
["Precisione Misteriosa"] = {
1296485,
},
["Torpore Misterioso"] = {
1296487,
},
["Salma Risorta"] = {
1296490,
},
["Potenziamento Rubanima"] = {
1296492,
1296552,
1296587,
},
["Distretto degli Alloggi"] = {
1296528,
1319119,
1319120,
},
["Portale: Nexus"] = {
1296530,
},
["Acque Burrascose"] = {
1296538,
},
["Sparizione Cloni delle Uova"] = {
1296547,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Periodic > Random Missile"] = {
1296595,
},
["[DNT] Scenario Setup"] = {
1296600,
1297089,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile, Random"] = {
1296623,
},
["Ritmo Sostenuto"] = {
1297033,
},
["Hunter Survival 12.1 Class Set 4pc"] = {
1296636,
},
["Death Knight Unholy 12.1 Class Set 2pc"] = {
1297063,
1297087,
},
["[DNT] Add Gold"] = {
1296668,
1296685,
1296703,
1296707,
1296711,
1296712,
1296725,
},
["[DNT] Stage 01 Summoner"] = {
1296678,
},
["12.1 Delves - Fungarians03 - V04 - Burrow: Periodic + Spell Visual"] = {
1296681,
},
["12.1 Delves - Fungarians03 - V04 - Burrow: Missile"] = {
1296684,
},
["12.1 Delves - Fungarians03 - V04 - Burrow: Summon"] = {
1296686,
},
["[DNT] Stage 01 Summoner - 2a. Summon Melee"] = {
1296690,
},
["[DNT] Stage 01 Summoner - 2b. Summon Ranged"] = {
1296691,
},
["[DNT] Crowd"] = {
1296698,
},
["[DNT] Coin Visual"] = {
1296709,
},
["Fede in Ula'tek"] = {
1296714,
},
["Trappole Sanguinarie"] = {
1296727,
},
["Conto alla Rovescia!"] = {
1296744,
},
["[DNT] Stage 01 Summoner - 3. Override Name & Item Drop"] = {
1296746,
},
["[DNT] Max Player Level"] = {
1296757,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Target Found, Missile"] = {
1296862,
},
["12.1 Delves - Fungarians03 - V04 - Atlar: Targeting, Player"] = {
1296863,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Area Trigger, Periodic > Targeting > Missile"] = {
1296864,
},
["[DNT] Collectible Get Missile"] = {
1296865,
},
["Protoveleno Mutevole"] = {
1297011,
},
["Scatto di Zanne"] = {
1296884,
},
["Ombre Eteree"] = {
1296891,
},
["[DNT] Tortollan Trinket Found Text"] = {
1296894,
},
["[DNT] Cosmetic Gear"] = {
1296904,
1296907,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Player Enters Trigger"] = {
1296922,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Player Leaves Trigger"] = {
1296923,
},
["Potere Cumulativo"] = {
1296930,
},
["Controllore Climatico dei Sacraonda"] = {
1296939,
},
["Nuvoloso"] = {
1296941,
},
["Comando di Mor'zahi"] = {
1296975,
1297022,
1297024,
},
["Dilatazione"] = {
1296976,
},
["Protoveleno"] = {
1296977,
1296978,
1299021,
1299030,
},
["[DNT]Cloud cosmetic"] = {
1296983,
},
["[DNT]Cloud lightning"] = {
1296984,
1296993,
1297007,
},
["[DNT] In-Phase Ch1 Q03"] = {
1296999,
},
["Mal Equipaggiato!"] = {
1297020,
},
["Eruzione Velenosa Purificata"] = {
1297021,
1297215,
},
["Applicazione Traslocatore"] = {
1297023,
},
["Affamato!"] = {
1297032,
},
["Light - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1297039,
},
["[DNT] End Cutscene - Update Zone Auras and Phase Shift"] = {
1297040,
},
["Segnalatore Manuale del Velo di Luce"] = {
1297041,
},
["Torcia dell'Ombra Accesa"] = {
1297043,
},
["Torcia Oscura Accesa"] = {
1297044,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Spell Visual, Hovering Orb"] = {
1297057,
},
["Dissoluzione Nova della Traslazione"] = {
1297059,
},
["[DNT]Arena Trigger Visual"] = {
1297072,
},
["Contusione Gravitazionale"] = {
1297116,
1297117,
},
["Anime degli Amani"] = {
1297114,
1297119,
},
["[DNT] Toxic Snare Heartbeat"] = {
1297146,
},
["[DNT] Pack Ambush Heartbeat"] = {
1297148,
},
["[DNT] Corpse Snake Summon"] = {
1297150,
},
["[DNT] Collectible Get RW 001"] = {
1297151,
},
["[DNT] Collectible Get RW 002"] = {
1297152,
},
["[DNT] Collectible Get RW 003"] = {
1297153,
},
["[DNT] Collectible Get RW 004"] = {
1297154,
},
["[DNT] Collectible Get RW 005"] = {
1297155,
},
["[DNT] Collectible Get RW 006"] = {
1297156,
},
["[DNT] Collectible Get RW 007"] = {
1297157,
},
["[DNT] Collectible Get RW 008"] = {
1297158,
},
["[DNT] Collectible Get RW 009"] = {
1297159,
},
["[DNT] Collectible Get RW 010"] = {
1297160,
},
["[DNT] Collectible Get RW 011"] = {
1297161,
},
["[DNT] Collectible Get RW 012"] = {
1297162,
},
["[DNT] Collectible Get RW 013"] = {
1297163,
},
["[DNT] Collectible Get RW 014"] = {
1297164,
},
["[DNT] Collectible Get RW 015"] = {
1297165,
},
["[DNT] Collectible Get RW 016"] = {
1297166,
},
["[DNT] Collectible Get RW 017"] = {
1297167,
},
["[DNT] Collectible Get RW 018"] = {
1297168,
},
["[DNT] Collectible Get RW 019"] = {
1297169,
},
["[DNT] Collectible Get RW 020"] = {
1297170,
},
["[DNT] Collectible Get RW 021"] = {
1297171,
},
["[DNT] Collectible Get RW 022"] = {
1297172,
},
["[DNT] Collectible Get RW 023"] = {
1297173,
},
["[DNT] Collectible Get RW 024"] = {
1297174,
},
["[DNT] Collectible Get RW 025"] = {
1297175,
},
["[DNT] Collectible Get RW 026"] = {
1297176,
},
["[DNT] Collectible Get RW 027"] = {
1297177,
},
["[DNT] Collectible Get RW 028"] = {
1297178,
},
["[DNT] Collectible Get RW 029"] = {
1297179,
},
["[DNT] Collectible Get RW 030"] = {
1297180,
},
["[DNT] Collectible Get RW 031"] = {
1297181,
},
["[DNT] Collectible Get RW 032"] = {
1297182,
},
["[DNT] Collectible Get RW 033"] = {
1297183,
},
["[DNT] Collectible Get RW 034"] = {
1297184,
},
["[DNT] Collectible Get RW 035"] = {
1297185,
},
["[DNT] Collectible Get RW 036"] = {
1297186,
},
["[DNT] Collectible Get RW 037"] = {
1297187,
},
["[DNT] Collectible Get RW 038"] = {
1297188,
},
["[DNT] Collectible Get RW 039"] = {
1297190,
},
["[DNT] Collectible Get RW 040"] = {
1297191,
},
["[DNT] Collectible Get RW 041"] = {
1297192,
},
["[DNT] Collectible Get RW 042"] = {
1297193,
},
["[DNT] Collectible Get RW 043"] = {
1297194,
},
["[DNT] Collectible Get RW 044"] = {
1297195,
},
["[DNT] Collectible Get RW 045"] = {
1297196,
},
["[DNT] Collectible Get RW 046"] = {
1297197,
},
["[DNT] Collectible Get RW 047"] = {
1297198,
},
["[DNT] Collectible Get RW 048"] = {
1297199,
},
["[DNT] Collectible Get RW 049"] = {
1297200,
},
["[DNT] Collectible Get RW 050"] = {
1297201,
},
["[DNT] Collectible Get RW 051"] = {
1297202,
},
["[DNT] Collectible Get RW 052"] = {
1297203,
},
["[DNT] Collectible Get RW 053"] = {
1297204,
},
["[DNT] Collectible Get RW 054"] = {
1297205,
},
["[DNT] Collectible Get RW 055"] = {
1297206,
},
["[DNT] Collectible Get RW 056"] = {
1297207,
},
["[DNT] Collectible Get RW 057"] = {
1297208,
},
["[DNT] Collectible Get RW 058"] = {
1297209,
},
["[DNT] Collectible Get RW 059"] = {
1297210,
},
["[DNT] Collectible Get RW 060"] = {
1297211,
},
["Tamburo di Guerra"] = {
1297225,
},
["Cate Test Aura"] = {
1297229,
},
["[DNT] Collectible Get FP 001"] = {
1297230,
},
["[DNT] Collectible Get FP 002"] = {
1297231,
},
["[DNT] Collectible Get FP 003"] = {
1297232,
},
["[DNT] Collectible Get FP 004"] = {
1297233,
},
["[DNT] Collectible Get FP 005"] = {
1297234,
},
["[DNT] Collectible Get FP 006"] = {
1297235,
},
["[DNT] Collectible Get FP 007"] = {
1297236,
},
["[DNT] Collectible Get FP 008"] = {
1297237,
},
["[DNT] Collectible Get FP 009"] = {
1297238,
},
["[DNT] Collectible Get FP 010"] = {
1297239,
},
["[DNT] Collectible Get FP 011"] = {
1297240,
},
["[DNT] Collectible Get FP 012"] = {
1297241,
},
["[DNT] Collectible Get FP 013"] = {
1297242,
},
["[DNT] Collectible Get FP 014"] = {
1297243,
},
["[DNT] Collectible Get FP 015"] = {
1297244,
},
["[DNT] Collectible Get FP 016"] = {
1297245,
},
["[DNT] Collectible Get FP 017"] = {
1297246,
},
["[DNT] Collectible Get FP 018"] = {
1297247,
},
["[DNT] Collectible Get FP 019"] = {
1297248,
},
["[DNT] Collectible Get FP 020"] = {
1297249,
},
["[DNT] Collectible Get FP 021"] = {
1297250,
},
["[DNT] Collectible Get FP 022"] = {
1297251,
},
["[DNT] Collectible Get FP 023"] = {
1297252,
},
["[DNT] Collectible Get FP 024"] = {
1297253,
},
["[DNT] Collectible Get FP 025"] = {
1297254,
},
["[DNT] Collectible Get FP 026"] = {
1297255,
},
["[DNT] Collectible Get FP 027"] = {
1297256,
},
["[DNT] Collectible Get FP 028"] = {
1297257,
},
["[DNT] Collectible Get FP 029"] = {
1297258,
},
["[DNT] Collectible Get FP 030"] = {
1297259,
},
["[DNT] Collectible Get FP 031"] = {
1297260,
},
["[DNT] Collectible Get FP 032"] = {
1297261,
},
["[DNT] Collectible Get FP 033"] = {
1297262,
},
["[DNT] Collectible Get FP 034"] = {
1297263,
},
["[DNT] Collectible Get FP 035"] = {
1297264,
},
["[DNT] Collectible Get FP 036"] = {
1297265,
},
["[DNT] Collectible Get FP 037"] = {
1297266,
},
["[DNT] Collectible Get FP 038"] = {
1297267,
},
["[DNT] Collectible Get FP 039"] = {
1297269,
},
["[DNT] Collectible Get FP 040"] = {
1297270,
},
["[DNT] Collectible Get FP 041"] = {
1297271,
},
["[DNT] Collectible Get FP 042"] = {
1297272,
},
["[DNT] Collectible Get FP 043"] = {
1297273,
},
["[DNT] Collectible Get FP 044"] = {
1297274,
},
["[DNT] Collectible Get FP 045"] = {
1297275,
},
["[DNT] Collectible Get FP 046"] = {
1297276,
},
["[DNT] Collectible Get FP 047"] = {
1297277,
},
["[DNT] Collectible Get FP 048"] = {
1297278,
},
["[DNT] Collectible Get FP 049"] = {
1297279,
},
["[DNT] Collectible Get FP 050"] = {
1297280,
},
["[DNT] Collectible Get FP 051"] = {
1297281,
},
["[DNT] Collectible Get FP 052"] = {
1297282,
},
["[DNT] Collectible Get FP 053"] = {
1297283,
},
["[DNT] Collectible Get FP 054"] = {
1297284,
},
["[DNT] Collectible Get FP 055"] = {
1297285,
},
["[DNT] Collectible Get FP 056"] = {
1297286,
},
["[DNT] Collectible Get FP 057"] = {
1297287,
},
["[DNT] Collectible Get FP 058"] = {
1297288,
},
["[DNT] Collectible Get FP 059"] = {
1297289,
},
["[DNT] Collectible Get FP 060"] = {
1297290,
},
["[DNT] Corpse Snake Heartbeat"] = {
1297304,
},
["Preda: Tormenti"] = {
1297318,
1311952,
},
["Scarica Mistica"] = {
1297344,
},
["[DNT] Kill Credit - Outpost"] = {
1297348,
},
["[DNT] Kill Credit - Fungal Processing"] = {
1297349,
},
["[DNT] Kill Credit - Fungal Forest"] = {
1297350,
},
["[DNT] Kill Credit - Transit Hub"] = {
1297351,
},
["[DNT] 12.0.7 Showdowns - Ch1 Q03 - Final - Kill Credit"] = {
1297383,
},
["Occhio Versatile"] = {
1297386,
},
["Occhio Critico"] = {
1297387,
},
["Occhio Celere"] = {
1297388,
},
["Occhio Magistrale"] = {
1297389,
},
["Al Massacro"] = {
1297414,
1298343,
1298344,
1299540,
1299592,
1301227,
},
["Percorso Aereo - Punta della Fondazione"] = {
1297419,
},
["Percorso Aereo - Sponde Brezza Aguzza"] = {
1297420,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Summon OnSpawn"] = {
1297423,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Summon Worshippers"] = {
1297425,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Periodic > Summon"] = {
1297426,
},
["Sleepy Time (DNT)"] = {
1297438,
},
["Riflessione Arcana"] = {
1297440,
},
["In Founders Point (DNT)"] = {
1297444,
1297452,
},
["Cosmetic - Reading Book (DNT)"] = {
1297447,
},
["Take Flight Path (DNT)"] = {
1297450,
},
["In Razorwind (DNT)"] = {
1297453,
},
["[DNT] Tortollan Collectible Visual - RW 001"] = {
1297456,
},
["[DNT] Tortollan Collectible Visual - RW 002"] = {
1297457,
},
["[DNT] Tortollan Collectible Visual - RW 003"] = {
1297458,
},
["[DNT] Tortollan Collectible Visual - RW 004"] = {
1297459,
},
["[DNT] Tortollan Collectible Visual - RW 005"] = {
1297460,
},
["[DNT] Tortollan Collectible Visual - RW 006"] = {
1297461,
},
["[DNT] Tortollan Collectible Visual - RW 007"] = {
1297462,
},
["[DNT] Tortollan Collectible Visual - RW 008"] = {
1297463,
},
["[DNT] Tortollan Collectible Visual - RW 009"] = {
1297464,
},
["[DNT] Tortollan Collectible Visual - RW 010"] = {
1297465,
},
["[DNT] Tortollan Collectible Visual - RW 011"] = {
1297466,
},
["[DNT] Tortollan Collectible Visual - RW 012"] = {
1297467,
},
["[DNT] Tortollan Collectible Visual - RW 013"] = {
1297468,
},
["[DNT] Tortollan Collectible Visual - RW 014"] = {
1297469,
},
["[DNT] Tortollan Collectible Visual - RW 015"] = {
1297470,
},
["[DNT] Tortollan Collectible Visual - RW 016"] = {
1297471,
},
["[DNT] Tortollan Collectible Visual - RW 017"] = {
1297472,
},
["[DNT] Tortollan Collectible Visual - RW 018"] = {
1297473,
},
["[DNT] Tortollan Collectible Visual - RW 019"] = {
1297474,
},
["[DNT] Tortollan Collectible Visual - RW 020"] = {
1297475,
},
["[DNT] Tortollan Collectible Visual - RW 021"] = {
1297476,
},
["[DNT] Tortollan Collectible Visual - RW 022"] = {
1297477,
},
["[DNT] Tortollan Collectible Visual - RW 023"] = {
1297478,
},
["[DNT] Tortollan Collectible Visual - RW 024"] = {
1297479,
},
["[DNT] Tortollan Collectible Visual - RW 025"] = {
1297480,
},
["[DNT] Tortollan Collectible Visual - RW 026"] = {
1297481,
},
["[DNT] Tortollan Collectible Visual - RW 027"] = {
1297482,
},
["[DNT] Tortollan Collectible Visual - RW 028"] = {
1297483,
},
["[DNT] Tortollan Collectible Visual - RW 029"] = {
1297484,
},
["[DNT] Tortollan Collectible Visual - RW 030"] = {
1297485,
},
["[DNT] Tortollan Collectible Visual - RW 031"] = {
1297486,
},
["[DNT] Tortollan Collectible Visual - RW 032"] = {
1297487,
},
["[DNT] Tortollan Collectible Visual - RW 033"] = {
1297488,
},
["[DNT] Tortollan Collectible Visual - RW 034"] = {
1297489,
},
["[DNT] Tortollan Collectible Visual - RW 035"] = {
1297490,
},
["[DNT] Tortollan Collectible Visual - RW 036"] = {
1297491,
},
["[DNT] Tortollan Collectible Visual - RW 037"] = {
1297492,
},
["[DNT] Tortollan Collectible Visual - RW 038"] = {
1297493,
},
["[DNT] Tortollan Collectible Visual - RW 039"] = {
1297494,
},
["[DNT] Tortollan Collectible Visual - RW 040"] = {
1297495,
},
["[DNT] Tortollan Collectible Visual - RW 041"] = {
1297496,
},
["[DNT] Tortollan Collectible Visual - RW 042"] = {
1297497,
},
["[DNT] Tortollan Collectible Visual - RW 043"] = {
1297498,
},
["[DNT] Tortollan Collectible Visual - RW 044"] = {
1297499,
},
["[DNT] Tortollan Collectible Visual - RW 045"] = {
1297500,
},
["[DNT] Tortollan Collectible Visual - RW 046"] = {
1297501,
},
["[DNT] Tortollan Collectible Visual - RW 047"] = {
1297502,
},
["[DNT] Tortollan Collectible Visual - RW 048"] = {
1297503,
},
["[DNT] Tortollan Collectible Visual - RW 049"] = {
1297504,
},
["[DNT] Tortollan Collectible Visual - RW 050"] = {
1297505,
},
["[DNT] Tortollan Collectible Visual - RW 051"] = {
1297506,
},
["[DNT] Tortollan Collectible Visual - RW 052"] = {
1297507,
},
["[DNT] Tortollan Collectible Visual - RW 053"] = {
1297508,
},
["[DNT] Tortollan Collectible Visual - RW 054"] = {
1297509,
},
["[DNT] Tortollan Collectible Visual - RW 055"] = {
1297510,
},
["[DNT] Tortollan Collectible Visual - RW 056"] = {
1297511,
},
["[DNT] Tortollan Collectible Visual - RW 057"] = {
1297512,
},
["[DNT] Tortollan Collectible Visual - RW 058"] = {
1297513,
},
["[DNT] Tortollan Collectible Visual - RW 059"] = {
1297514,
},
["[DNT] Tortollan Collectible Visual - RW 060"] = {
1297515,
},
["[DNT] Necro Beam"] = {
1297516,
},
["[DNT] Tortollan Collectible Visual - FP 001"] = {
1297525,
},
["[DNT] Tortollan Collectible Visual - FP 002"] = {
1297526,
},
["[DNT] Tortollan Collectible Visual - FP 003"] = {
1297527,
},
["[DNT] Tortollan Collectible Visual - FP 004"] = {
1297528,
},
["[DNT] Tortollan Collectible Visual - FP 005"] = {
1297529,
},
["[DNT] Tortollan Collectible Visual - FP 006"] = {
1297530,
},
["[DNT] Tortollan Collectible Visual - FP 007"] = {
1297531,
},
["[DNT] Tortollan Collectible Visual - FP 008"] = {
1297532,
},
["[DNT] Tortollan Collectible Visual - FP 009"] = {
1297533,
},
["[DNT] Tortollan Collectible Visual - FP 010"] = {
1297534,
},
["[DNT] Tortollan Collectible Visual - FP 011"] = {
1297535,
},
["[DNT] Tortollan Collectible Visual - FP 012"] = {
1297536,
},
["[DNT] Tortollan Collectible Visual - FP 013"] = {
1297537,
},
["[DNT] Tortollan Collectible Visual - FP 014"] = {
1297538,
},
["[DNT] Tortollan Collectible Visual - FP 015"] = {
1297539,
},
["[DNT] Tortollan Collectible Visual - FP 016"] = {
1297540,
},
["[DNT] Tortollan Collectible Visual - FP 017"] = {
1297541,
},
["[DNT] Tortollan Collectible Visual - FP 018"] = {
1297542,
},
["[DNT] Tortollan Collectible Visual - FP 019"] = {
1297543,
},
["[DNT] Tortollan Collectible Visual - FP 020"] = {
1297544,
},
["[DNT] Tortollan Collectible Visual - FP 021"] = {
1297545,
},
["[DNT] Tortollan Collectible Visual - FP 022"] = {
1297546,
},
["[DNT] Tortollan Collectible Visual - FP 023"] = {
1297547,
},
["[DNT] Tortollan Collectible Visual - FP 024"] = {
1297548,
},
["[DNT] Tortollan Collectible Visual - FP 025"] = {
1297549,
},
["[DNT] Tortollan Collectible Visual - FP 026"] = {
1297550,
},
["[DNT] Tortollan Collectible Visual - FP 027"] = {
1297551,
},
["[DNT] Tortollan Collectible Visual - FP 028"] = {
1297552,
},
["[DNT] Tortollan Collectible Visual - FP 029"] = {
1297553,
},
["[DNT] Tortollan Collectible Visual - FP 030"] = {
1297554,
},
["[DNT] Tortollan Collectible Visual - FP 031"] = {
1297555,
},
["[DNT] Tortollan Collectible Visual - FP 032"] = {
1297556,
},
["[DNT] Tortollan Collectible Visual - FP 033"] = {
1297557,
},
["[DNT] Tortollan Collectible Visual - FP 034"] = {
1297558,
},
["[DNT] Tortollan Collectible Visual - FP 035"] = {
1297559,
},
["[DNT] Tortollan Collectible Visual - FP 036"] = {
1297560,
},
["[DNT] Tortollan Collectible Visual - FP 037"] = {
1297561,
},
["[DNT] Tortollan Collectible Visual - FP 038"] = {
1297562,
},
["[DNT] Tortollan Collectible Visual - FP 039"] = {
1297563,
},
["[DNT] Tortollan Collectible Visual - FP 040"] = {
1297564,
},
["[DNT] Tortollan Collectible Visual - FP 041"] = {
1297565,
},
["[DNT] Tortollan Collectible Visual - FP 042"] = {
1297566,
},
["[DNT] Tortollan Collectible Visual - FP 043"] = {
1297567,
},
["[DNT] Tortollan Collectible Visual - FP 044"] = {
1297568,
},
["[DNT] Tortollan Collectible Visual - FP 045"] = {
1297569,
},
["[DNT] Tortollan Collectible Visual - FP 046"] = {
1297570,
},
["[DNT] Tortollan Collectible Visual - FP 047"] = {
1297571,
},
["[DNT] Tortollan Collectible Visual - FP 048"] = {
1297572,
},
["[DNT] Tortollan Collectible Visual - FP 049"] = {
1297573,
},
["[DNT] Tortollan Collectible Visual - FP 050"] = {
1297574,
},
["[DNT] Tortollan Collectible Visual - FP 051"] = {
1297575,
},
["[DNT] Tortollan Collectible Visual - FP 052"] = {
1297576,
},
["[DNT] Tortollan Collectible Visual - FP 053"] = {
1297577,
},
["[DNT] Tortollan Collectible Visual - FP 054"] = {
1297578,
},
["[DNT] Tortollan Collectible Visual - FP 055"] = {
1297579,
},
["[DNT] Tortollan Collectible Visual - FP 056"] = {
1297580,
},
["[DNT] Tortollan Collectible Visual - FP 057"] = {
1297581,
},
["[DNT] Tortollan Collectible Visual - FP 058"] = {
1297582,
},
["[DNT] Tortollan Collectible Visual - FP 059"] = {
1297583,
},
["[DNT] Tortollan Collectible Visual - FP 060"] = {
1297584,
},
["[DNT] Cosmetic Poison Aura"] = {
1297590,
1309629,
},
["[DNT] Spell Override - Infuse with Void"] = {
1297592,
},
["[DNT] Dummy Cast"] = {
1297595,
},
["Santuario dell'Abbondanza"] = {
1297609,
1297610,
},
["Disfatta Ritardata"] = {
1297618,
},
["Colpo Singolo"] = {
1297621,
},
["Trama d'Anima"] = {
1297633,
1303916,
1309624,
},
["Gemma dell'Anima Annerita"] = {
1297635,
},
["[DNT] Climb Ladder override"] = {
1297640,
},
["Educazione sulle Scale"] = {
1297643,
},
["Difesa Unita"] = {
1297644,
1297645,
1297646,
1300175,
},
["Diffusione Fiamme"] = {
1314061,
},
["Rito degli Hash'ey"] = {
1297651,
1297652,
1297654,
},
["Dummy Visual Spell"] = {
1297658,
},
["[DNT] Brain Channel - Channel Directed Anim - 2 sec"] = {
1297661,
},
["[DNT] Splashy Splashy"] = {
1297662,
},
["[DNT]Mirror Image Despawn Visual - ML"] = {
1297668,
},
["Affondo Punitivo"] = {
1297675,
1297677,
},
["Vigore Punitivo"] = {
1297676,
},
["[DNT]Cosmetic Fel Explosion"] = {
1297687,
1297688,
},
["[DNT] Entry - Player Choice, Abundant Run x2 Cover"] = {
1297717,
},
["[DNT] Entry - Player Choice, Abundant Run x4 Cover"] = {
1297718,
},
["[DNT] Entry - Player Choice, Abundant Run x8 Cover"] = {
1297719,
},
["[DNT] Vibes Control"] = {
1297736,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Surface Aura"] = {
1297747,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Underground Aura, D"] = {
1297750,
},
["Totem dell'Ondata di Cura"] = {
1297764,
},
["[DNT] Abundance - Area Trigger"] = {
1297768,
},
["Abbondanza - Missile"] = {
1297770,
},
["[DNT] Abundance - Area Trigger Visual"] = {
1297771,
},
["Risveglio Guardiano dell'Anima"] = {
1297772,
},
["Perforazione Improvvisa"] = {
1297779,
1297780,
1297781,
},
["ABBONDANZA GLORIOSA!"] = {
1297788,
1299207,
},
["Risonanza degli Spiranima"] = {
1297789,
1297949,
1297950,
1298033,
1298061,
1298062,
1298063,
},
["[DNT] Tortollan Umbrella"] = {
1297798,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile"] = {
1297799,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso Spell Override unlock quest"] = {
1297801,
},
["Conoscenza Gancio"] = {
1297804,
},
["[DNT]Shield Visual"] = {
1297805,
},
["Strana Forma di Dundun"] = {
1297815,
},
["Immunità Protezione Famiglio"] = {
1297826,
1297827,
1297830,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Underground Aura, C"] = {
1297834,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Underground Aura, B"] = {
1297835,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Underground Aura, A"] = {
1297838,
},
["Distruzione dell'Uovo"] = {
1297850,
},
["Tiro del Gancio del Velo di Luce"] = {
1297853,
1302777,
},
["[DNT] Interact Blocker"] = {
1297855,
},
["Scoppio Boa di Spore"] = {
1297857,
},
["Scoppio Boa di Spore Possibile"] = {
1297858,
},
["Disorientato dal Vuoto"] = {
1297862,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman: Summon at Point"] = {
1297865,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman: Periodic > Summon at Point"] = {
1297866,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Missile"] = {
1297874,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman: Approach Ping"] = {
1297879,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Area Trigger"] = {
1297882,
},
["Abbondantemente Fruttuoso"] = {
1297887,
},
["[DNT] 12.1 Delves - Season 2 - Renown - 04 - Reward Rank 4 - Decor"] = {
1297894,
},
["[DNT] 12.1 Delves - Season 2 - Renown - 06 - Reward Rank 6 - Decor"] = {
1297895,
},
["[DNT] 12.1 Delves - Season 2 - Renown - 08 - Reward Rank 8 - Decor"] = {
1297896,
},
["Sanguinamento Mortale"] = {
1297918,
},
["[DNT] Beach ball visual"] = {
1297927,
},
["Sazia"] = {
1297945,
},
["Atterraggio Leggero"] = {
1297955,
},
["[DNT] Beach ball charge"] = {
1297957,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman B: Summon"] = {
1297961,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman B: Missile"] = {
1297962,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman B: Periodic > Missile > Summon"] = {
1297963,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman B: Area Trigger"] = {
1297964,
},
["[DNT] Step 01 Completed Results"] = {
1297973,
},
["[DNT] Remove Immunity"] = {
1297975,
1297976,
1297979,
1297980,
1297981,
1298071,
1298072,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman C: Summon"] = {
1297982,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman C: Missile"] = {
1297983,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman C: Periodic > Missile > Summon"] = {
1297984,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman C: Area Trigger"] = {
1297985,
},
["Cover Spell [DNT]"] = {
1297991,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman D: Summon"] = {
1297995,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman D: Missile"] = {
1297996,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman D: Periodic > Missile > Summon"] = {
1297997,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman D: Area Trigger"] = {
1297998,
},
["Tossina di Rospo Esplosiva"] = {
1298001,
1305904,
1305906,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman E: Summon"] = {
1298003,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman E: Missile"] = {
1298004,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman E: Periodic > Missile > Summon"] = {
1298005,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman E: Area Trigger"] = {
1298006,
},
["Veleno di Cuorgelo"] = {
1298011,
1298137,
1305912,
1305914,
},
["Tossina di Spora Ectoplasmica"] = {
1298052,
1298149,
1305920,
1305924,
},
["Evocazione: Scorribot 8002"] = {
1298053,
},
["12.1 Delves - DevouringHost01 - V04 - Boss: Area Trigger"] = {
1298058,
},
["[DNT]Drum Left Playing"] = {
1298065,
},
["[DNT]Drum Right Playing"] = {
1298066,
},
["Conversation launch [DNT]"] = {
1298075,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Target Acquired"] = {
1298078,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile Targeting Aura"] = {
1298084,
},
["Jan'thrazet, la Zanna Spiritica"] = {
1305366,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Periodic > Missile Targeting Aura"] = {
1298086,
},
["Trasporto Legno da Barricata degli Amani"] = {
1298088,
},
["Prova Distruzione Piattaforma Principale"] = {
1298096,
},
["[DNT] Generic Timer (30 sec)"] = {
1298098,
},
["Arruolamento nella Ciurma del Primo Ufficiale Nema"] = {
1298099,
},
["[DNT] Generic Timer Expired"] = {
1298100,
},
["Salute 10%"] = {
1298115,
},
["Kill Credit x1 (DNT)"] = {
1298129,
},
["[DNT] Generic Timer (3 mins)"] = {
1298136,
},
["Sovrintendenti d'Élite"] = {
1298148,
},
["Presenza d'Élite - Legione di Stellanera"] = {
1298150,
},
["Presenza d'Élite - Calcadistorsione"] = {
1298151,
},
["[DNT] Quest Complete: WQ"] = {
1298164,
},
["[DNT] Quest Complete: Rare"] = {
1298165,
},
["[DNT] Quest Complete: Event"] = {
1298166,
},
["[DNT] Quest Complete: World Boss"] = {
1298168,
},
["[DNT] Quest Complete: Overseer/Affix"] = {
1298172,
},
["[DNT] Quest Complete: Elite Rival"] = {
1298176,
},
["Flauto dell'Araldo Vincolasquama"] = {
1298210,
},
["[DNT] Quest Complete: WQ - Grand Theft Kaiju"] = {
1298213,
},
["[DNT] Quest Complete: WQ - Citadel WQs - Apply Ice Cube Aura"] = {
1298214,
},
["[DNT] Quest Complete: WQ - Complete + Update Auras/Phases/Interactions"] = {
1298216,
},
["Ritorno Torbido"] = {
1298228,
},
["Missioni Mondiali di Val"] = {
1298232,
},
["Missioni Mondiali di Naigtal"] = {
1298233,
},
["[DNT] Quest Complete: World Boss Heroic - Val"] = {
1298234,
},
["[DNT] Quest Complete: World Boss Heroic - Naigtal"] = {
1298235,
},
["Presenza"] = {
1298244,
},
["Comando Glaciale"] = {
1298248,
},
["Comando Penetrante"] = {
1298249,
},
["Sciò"] = {
1298258,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Targeting KEN"] = {
1298272,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile KEN"] = {
1298274,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Spell Visual, Target Acquired"] = {
1298292,
},
["Squarcio Ammorbato"] = {
1298293,
1307279,
1307285,
1307335,
1307403,
1310746,
1310747,
1310748,
1312821,
1312822,
},
["12.1 Delves - Fungarians03 - V04 - Burrow A: Cleanse"] = {
1298298,
},
["[DNT] In Ragewater Springs"] = {
1298328,
},
["Duplice Morso"] = {
1298361,
1301065,
},
["Profanazione dell'Altare Serpeggiante"] = {
1298381,
1298391,
1298397,
1298399,
1298449,
1298452,
1298686,
1298690,
1298701,
1298767,
1300893,
},
["Lettura della Tavoletta degli Amani"] = {
1298382,
1303897,
},
["Tossina Corrotta"] = {
1298395,
},
["Baluardo del Protettore"] = {
1298401,
1298402,
1298403,
},
["Pattern Test (DNT)"] = {
1298408,
1313306,
},
["12.1 Delves - Fungarians03 - V04 - Fungal Pharmacon: Summon, Underground A"] = {
1298429,
},
["Corrosive Victory [DNT]"] = {
1298430,
},
["12.1 Delves - Fungarians03 - V04 - Fungal Pharmacon: Spawn Spell, Underground A"] = {
1298431,
},
["Vittoria Corrosiva"] = {
1298432,
},
["Eruzione di Mojo"] = {
1298444,
1298577,
1298635,
1300479,
1300491,
1301288,
1301294,
1301303,
1301554,
},
["[DNT] Reset Appetizing Stacks"] = {
1298447,
},
["Rimbalzo 2"] = {
1298524,
},
["[DNT] Beach ball charge 2"] = {
1298525,
},
["Barca Respingente"] = {
1298526,
},
["[DNT] Beach Bird Spin"] = {
1298530,
},
["[DNT] Generic Timer (10 sec)"] = {
1298532,
},
["[DNT] Quest Complete: Treasure"] = {
1298545,
},
["Ira di Nalorakk"] = {
1298549,
},
["Generic Darker Screen (50%, Until Cancelled)"] = {
1298552,
},
["Generic Darker Screen (75%, Until Cancelled)"] = {
1298553,
},
["[DNT] Wave Tracker"] = {
1298560,
},
["AI Brain - Ula'tek - NPCs Interact - Ad on Aura: Hand Thrust and Trance"] = {
1298562,
},
["AI Brain - Ula'tek - Frilled Spitter: Anim Replace"] = {
1298563,
},
["AI Brain - Ula'tek - NPCs Interact - Advertiser: Spell Visual"] = {
1298567,
},
["[DNT] Naga Boss Marker"] = {
1298572,
1298946,
1316767,
},
["AI Brain - Ula'tek - Spell Visual: Poison Puddle Barf"] = {
1298581,
},
["AI Brain - Ula'tek - Spell Visual: Poison Puddle Barf, Small"] = {
1298584,
},
["[DNT] Boss Marker Visual"] = {
1298589,
1298620,
},
["Destroy Shaja's Vial [DNT]"] = {
1298596,
},
["Soffio Biforcuto"] = {
1298603,
},
["Loh e Lento"] = {
1298617,
},
["AI Brain - Ula'tek - Responding Snakes"] = {
1298628,
},
["AI Brain - Ula'tek - Initiator: Hypnotize Snakes"] = {
1298629,
},
["[DNT] Pick Up Item"] = {
1298631,
},
["12.1 Delves - HexTrolls01 - V04 - Venom Vapor: Spell Visual"] = {
1298641,
},
["Ordine dell'Hash'ey"] = {
1298647,
1298656,
},
["Dezi's Emetic Created - Push Loot [DNT]"] = {
1298652,
},
["Teletrasporto: Naigtal"] = {
1298653,
1298655,
},
["Teletrasporto: Val"] = {
1298657,
1298658,
},
["Raffica d'Asce"] = {
1298668,
1298669,
1298670,
1298762,
1298765,
},
["Idrassalto"] = {
1298675,
1298677,
1298683,
},
["Fardello Residuo"] = {
1298697,
1298698,
1305993,
},
["[DNT] Uninteractible"] = {
1298720,
},
["[DNT] Tortollan Kid Dive"] = {
1298721,
},
["[DNT] Defender Shenanigans - 01"] = {
1298739,
},
["[DNT] Defender Cover - 01"] = {
1298740,
},
["[DNT] Enemy"] = {
1298742,
},
["[DNT] Defender Shenanigans - 02"] = {
1298743,
},
["[DNT] Defender Shenanigans - 03"] = {
1298744,
},
["[DNT] Defender Shenanigans - 04"] = {
1298745,
},
["[DNT] Defender Cover - 02"] = {
1298746,
},
["[DNT] Defender Cover - 03"] = {
1298747,
},
["[DNT] Defender Cover - 04"] = {
1298748,
},
["[DNT] Tortollan Kid anim replacement"] = {
1298752,
},
["[DNT] Dive splash"] = {
1298787,
},
["Spazzata Scagliante"] = {
1298789,
},
["Pergamena del Teletrasporto di Ruma"] = {
1298793,
1299297,
},
["Carica della Falange"] = {
1298834,
1298842,
1298973,
1300466,
},
["[DNT] Scan For Item"] = {
1298844,
1298857,
1299178,
},
["Eruzione Corrotta"] = {
1298859,
},
["Benedizione di Tok'jara"] = {
1298863,
},
["[DNT] 12.0.5 Event - Prop Hunt - Game Over - End Score"] = {
1298864,
},
["[DNT] Energy Init"] = {
1298890,
1311545,
},
["[DNT] Energy Drain"] = {
1298892,
},
["[DNT] Energy Full Restore"] = {
1298893,
},
["[DNT] Vine Grip Gradual Slow Aura"] = {
1298895,
},
["[DNT]Brawler - Periodic For RP Swing"] = {
1298897,
1298898,
},
["Contusioni Brutali"] = {
1298900,
1298901,
},
["Costrizione a Uscire"] = {
1298904,
},
["Cannone Girevole"] = {
1298926,
},
["Sonaglio Sincronico"] = {
1298931,
1298935,
},
["12.1 Delves - HexTrolls01 - V04 - Intro NPC: Talk to Me + Area Trigger"] = {
1298937,
},
["Dundunato"] = {
1298943,
1299019,
},
["Rabbioso"] = {
1298948,
},
["Falce Caudale"] = {
1298949,
},
["Dundunamento"] = {
1298950,
},
["Artigliere 195"] = {
1298954,
},
["Convincimento di Rommath"] = {
1298960,
1298966,
1298977,
1298979,
1298980,
1298981,
},
["[DNT] Corruption Source"] = {
1298961,
},
["[DNT] Corruption Cancellation - 5 yd"] = {
1298964,
},
["[dnt] Block - Scan For Item"] = {
1298969,
},
["Runa del Passo Salterino"] = {
1298970,
1302209,
},
["12.1 Delves - HexTrolls01 - V04 - Springstep Rune: Delayed Trigger [Feather Fall]"] = {
1298975,
},
["12.1 Delves - HexTrolls01 - V04 - Rune: Spell Visual"] = {
1298982,
},
["12.1 Delves - HexTrolls01 - V04 - Rune: Interact [event]"] = {
1298983,
},
["12.1 Delves - HexTrolls01 - V04 - Chest, Rune: Interact, Missile"] = {
1298986,
},
["12.1 Delves - HexTrolls01 - V04 - Chest, Rune: Summon"] = {
1298987,
},
["Protocolli Induriti"] = {
1298989,
},
["Collare con Innesto d'Ombra Ricondizionato"] = {
1298992,
1298993,
},
["12.1 Delves - HexTrolls01 - V04 - Gauntlet: Interact [event]"] = {
1299006,
},
["12.1 Delves - HexTrolls01 - V04 - Gauntlet: Spell Visual"] = {
1299007,
},
["[DNT] Elena Test Spell"] = {
1299012,
},
["12.1 Delves - HexTrolls01 - V04 - Chest, Gauntlet: Summon"] = {
1299028,
},
["12.1 Delves - HexTrolls01 - V04 - Chest, Gauntlet: Interact, Missile"] = {
1299029,
},
["A Lui Ci Penso Io Leggendario: Azta'rec"] = {
1299041,
1299681,
},
["Baluardo di Ula'tek"] = {
1299043,
},
["Rantolo di Morte"] = {
1299053,
1299080,
},
["Schianto Caotico"] = {
1299077,
1299078,
},
["Cosmetico - CavalcaturaSpeciale (con Bersaglio)"] = {
1299097,
},
["[DNT] Ancient Foe Slain Toast"] = {
1299102,
},
["[DNT] Medium Event Completed Toast"] = {
1299103,
},
["[DNT] Major Event Completed Toast"] = {
1299104,
},
["[DNT] Active Participant Check - Test"] = {
1299109,
},
["Balzo Feroce"] = {
1299125,
1299133,
},
["12.1 Delves - HexTrolls01 - V04 - Rune Chest: Targeting"] = {
1299152,
},
["Bersaglio di Fiamma Purificatrice"] = {
1299183,
1299198,
1299229,
1299231,
},
["Uccidi per Me!"] = {
1299217,
},
["Decorazione di Pepe"] = {
1299212,
},
["[DNT] Summon Treasure Dundun [N]"] = {
1299215,
},
["[DNT] Summon Treasure Dundun [E]"] = {
1299218,
},
["[DNT] Summon Treasure Dundun [S]"] = {
1299219,
},
["[DNT] Summon Treasure Dundun [W]"] = {
1299221,
},
["[DNT] Abundance - Impact Only"] = {
1299253,
},
["Abbondanza - Ritorno Missile"] = {
1299254,
},
["Ghigliottina Cupa"] = {
1299266,
1299267,
1299390,
1299392,
1299410,
1307652,
},
["[DNT] Defenders Bark"] = {
1299278,
},
["[DNT] Corruption Cancellation - 7 yd"] = {
1299279,
},
["[DNT] Corruption Cancellation - 10 yd"] = {
1299280,
},
["Visuale Q2"] = {
1299304,
},
["Quest Completion Clone Event Spell - Ruma's Satchel Teleport VFX [DNT]"] = {
1299305,
},
["Vetrina di Mezza Estate"] = {
1299311,
1299912,
1299928,
},
["[DNT] Cleansing Progress in Scenario"] = {
1299312,
},
["Visualizzazione Porte Lancia"] = {
1299319,
},
["12.1 Delves - HexTrolls01 - V04 - Intro NPC: End Second Taxi"] = {
1299320,
},
["Calcio alla Palla"] = {
1299338,
},
["Evocazione: Tesoro Abbondante"] = {
1299386,
1299387,
1299388,
},
["Zanna del Cobra"] = {
1299389,
},
["Trasporto Verga"] = {
1299394,
},
["Fendente del Cobra"] = {
1299409,
},
["[DNT] Val - Impotus - Post-Questline Title Change"] = {
1299412,
},
["Riparazione Protezione"] = {
1299442,
},
["[DNT] Val - Ch2Q03 - Turn in Cosmetic Phase"] = {
1299450,
},
["[DNT]Amani Ghost Stalker Spawner Left"] = {
1299451,
1299452,
1299454,
},
["[DNT] Generic Timer (1 min)"] = {
1299453,
},
["[DNT]Amani Ghost Stalker Spawner Right"] = {
1299455,
1299456,
1299460,
},
["Legame Vincolato al Reticolo"] = {
1299457,
1299458,
1299543,
},
["Contatore Ombrello"] = {
1299459,
},
["Controllo Fase"] = {
1299471,
},
["Rigenerazione Salute Boss tra Fasi"] = {
1299472,
},
["Fase Boss Zero Salute"] = {
1299473,
},
["[DNT] Knock Backwards (movement force) [no visual]"] = {
1299474,
},
["[DNT] Over the Net!"] = {
1299475,
},
["AI Brains - Talk, Question, Yes, No [SITTING GROUND] - Pt 01 - Breakable [DNT]"] = {
1299476,
},
["Modificatori Creature"] = {
1299478,
},
["(DNT) World Quests and Events"] = {
1299480,
1299482,
1299487,
1299489,
},
["(DNT) Rares and Elites"] = {
1299481,
1299483,
1299488,
1299490,
},
["Frantumassalto"] = {
1299493,
1299494,
},
["Dominio della Materia Oscura"] = {
1299496,
1299497,
},
["Simulacro dell'Omnium dei Solealto"] = {
1299503,
1300727,
},
["Giudizio Antico"] = {
1299506,
},
["Fungalino"] = {
1299508,
},
["Segnalatore del Focolare del Velo di Luce"] = {
1299514,
},
["Segnalatore di Richiamo del Velo di Luce"] = {
1300188,
1300189,
},
["Cuore Velenoso"] = {
1299526,
1318312,
},
["[DNT] Queue for Cursed Keepsake"] = {
1299529,
1308061,
1308075,
1308114,
1308261,
1308276,
},
["Sottomoneta Abbondante"] = {
1299537,
},
["ESP Compagno Abbondante"] = {
1299553,
},
["Decorazione Abbondante"] = {
1299554,
},
["Rifornimenti Abbondanti"] = {
1299555,
},
["Versamento Vitale"] = {
1299572,
},
["Terra e Acque Maledette"] = {
1299580,
},
["[DNT] Kite Ping"] = {
1299599,
},
["Messaggio"] = {
1299603,
1299649,
1299652,
1299653,
1299654,
1299655,
},
["Veleni Ristagnanti"] = {
1299619,
},
["Invocazione"] = {
1299673,
1299722,
},
["Abbeveratoio"] = {
1299690,
},
["Rilascio Spirito Amani"] = {
1299704,
1299706,
1299708,
1299709,
1299712,
1299747,
1299748,
},
["Simulatore di Decodifica Dati"] = {
1299723,
},
["Maledizione Spiranima"] = {
1303159,
},
["[DNT]Morzahi Checker"] = {
1299752,
},
["[DNT]Morzahi Intro"] = {
1299753,
},
["[DNT]Spirits Exit"] = {
1299755,
},
["Incubazione Tossica"] = {
1299759,
1299760,
1299761,
1299762,
1299763,
1300011,
},
["Dono della Madre"] = {
1299764,
},
["[DNT] Boss Delay"] = {
1299770,
1300377,
},
["[DNT] Return to Razorwind"] = {
1299771,
},
["12.1 Delves - All - Ula'tek Poison Pools: Aerial Conditioning"] = {
1299772,
},
["Teletrasporto: Ritorno dal Pegno Maledetto"] = {
1299774,
},
["Nubi Tossiche"] = {
1299777,
},
["Devastazione Ursina"] = {
1299828,
1299955,
1299959,
1300045,
1300769,
1304641,
1305055,
},
["Vortice di Scintille"] = {
1299860,
},
["[DNT] Water Splash"] = {
1299864,
},
["[DNT] Player Wave Tracker Hack"] = {
1299868,
},
["Quest Accept - Update Phase Shift if NOT in Tokka's Landing [DNT]"] = {
1299889,
},
["Quest Accept - Update Phase Shift if NOT in The Forum [DNT]"] = {
1299894,
},
["Lancio Disco"] = {
1299903,
},
["Vilsegreti: Scelta Specializzazione Divoratore"] = {
1299931,
},
["Massacro Vendicativo"] = {
1299940,
},
["Diluvio Tossico"] = {
1299960,
1299967,
1300126,
1300131,
1300142,
1309275,
1309277,
},
["Nucleo Bruciante"] = {
1299975,
},
["Immersione Testa di Ula'tek"] = {
1299977,
},
["Spira Immortale"] = {
1299988,
1300514,
1300521,
1300524,
1300976,
1301030,
1303157,
},
["Cosmetic - UseStanding Breakable (Holy)"] = {
1300007,
},
["Evocazione: Gal'fon"] = {
1300041,
},
["Protezione di Gal'fon"] = {
1300042,
1300159,
},
["Evocazione: Let'aka"] = {
1300056,
},
["Calore della Presenza di Let'aka"] = {
1300057,
1300160,
},
["Basilischi di Ula'tek"] = {
1300061,
},
["Stratagemma dell'Ombra"] = {
1300064,
1300067,
1300078,
1300079,
1304638,
1304837,
},
["<DNT> Eligible for Storytime"] = {
1300066,
},
["[DNT] Pathway Tile - Area Trigger"] = {
1300072,
},
["[DNT] Tile Activate"] = {
1300074,
},
["[DNT] Create Area Trigger - Cancel Nearby Player Baraat Guardian"] = {
1300077,
},
["Inganno del Predatore"] = {
1300088,
1300101,
1300105,
1300120,
1300122,
1300198,
1300218,
1300687,
1300765,
1301753,
1301761,
1301811,
},
["[DNT] Create Capture Point Area Trigger"] = {
1300091,
},
["[DNT] Random Amani Guardian Summon"] = {
1300092,
1307598,
},
["[DNT] Invalidate Baraat Guardian Aura"] = {
1300093,
},
["[DNT] Ping Bone Pile"] = {
1300095,
},
["[DNT] Bone Pile Area Aura"] = {
1300096,
},
["Complete Corpesburster Achievement [DNT]"] = {
1300100,
},
["Test Mantenimento Evocazione"] = {
1300113,
},
["Maintain Summon Test 2. Summoning"] = {
1300115,
},
["12.1 Delves - Ethereals02 - V04 - Snake: Spawn [Periodic, FX + Area Trigger]"] = {
1300123,
},
["Push Hidden Aura Actionset [DNT]"] = {
1300129,
},
["12.1 Curse Surge - Hidden Aura - Thaze'ala"] = {
1300132,
},
["12.1 Curse Surge - Hidden Aura - Gal'fon"] = {
1300134,
},
["12.1 Curse Surge - Hidden Aura - Let'aka"] = {
1300135,
},
["[DNT] Ping Minchi - Heart"] = {
1300144,
},
["Urto Melmoso"] = {
1300166,
},
["Runa Vantus - Fangorrido"] = {
1300173,
1300174,
},
["Nuvoletta GdR"] = {
1300208,
1302719,
1302722,
},
["[DNT] Talking Head Conversation Root of Survival"] = {
1300213,
},
["Elementi Fluenti"] = {
1300219,
},
["Sisma Rintanante"] = {
1300227,
1300228,
},
["Bocciolo Oscuro"] = {
1300260,
1300261,
},
["Ohn'ahran Plains Endeavor [DNT]"] = {
1300295,
},
["Rilascio Grosso Uovo"] = {
1300324,
},
["Squamafunesta Vorace"] = {
1300325,
1303405,
},
["Sigillo di Akil'zon"] = {
1300348,
1313740,
1313723,
},
["[DNT] Send Soul"] = {
1300363,
},
["Forza del Cavalcatore Implacabile"] = {
1300369,
},
["[DNT]Cosmetic missile"] = {
1300371,
1300379,
1306336,
1306339,
1306344,
1310492,
},
["Tempesta Nascente"] = {
1300374,
1300376,
1301993,
1304644,
},
["Vigilante Vacante"] = {
1300386,
},
["Testamento"] = {
1300397,
},
["Sputo Energizzato"] = {
1301229,
1301552,
},
["[DNT] Vine Grip Movement Force"] = {
1300421,
},
["Lame Sferzanti"] = {
1300463,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Stake: Spawn, FX"] = {
1300476,
},
["Immersione di Spore"] = {
1300482,
},
["Poltiglia Melmosa"] = {
1300486,
},
["[DNT] Showdowns - Val - Ch1 Q03 - On Abandon (JTL)"] = {
1300487,
},
["[DNT] Ping Soul Guardian"] = {
1300492,
},
["Caccia Perfida"] = {
1300503,
1308781,
},
["Teletrasporto: Fase 03 Punto d'Inizio"] = {
1300533,
1300534,
1300583,
1300584,
1314455,
},
["[DNT] Salty Souvenir - In Position"] = {
1300535,
1300537,
1300539,
},
["[SNT] Souvenir Salato"] = {
1300542,
},
["Attaccato"] = {
1300547,
1300555,
1300558,
1300574,
1300577,
1300651,
},
["Dono Offerto"] = {
1300559,
},
["Missile del Dono"] = {
1300572,
},
["[DNT] Grant Feather"] = {
1300600,
},
["[DNT] Q01 Ch03 - Step 01 Credit"] = {
1300607,
},
["[DNT] Despawn Split Snakes"] = {
1300619,
},
["Annullamento Missione Associata"] = {
1300645,
},
["[DNT] Mosquito Cosmetic"] = {
1300673,
1303889,
},
["Scudo della Rivincita"] = {
1300681,
},
["[DNT] Reform Boss Cosmetic"] = {
1300683,
1305417,
},
["Rimprovero Insanguinato"] = {
1300690,
},
["Pronto al Tiro: Tiro Esplosivo"] = {
1300701,
},
["Sferzaombre"] = {
1300702,
},
["Prova Rimozione Uova"] = {
1300741,
},
["[DNT] Place Tomalley"] = {
1300745,
},
["Evocazione: Dono Incombente"] = {
1300756,
},
["Segnale Dono Incombente"] = {
1300757,
},
["[DNT] Self-Stacking Slow"] = {
1300788,
},
["[DNT] Self-Stacking Slow (vehicle hierarchy target)"] = {
1300790,
},
["[DNT] Health Pickup"] = {
1300799,
},
["[DNT] Ping Health Pickup"] = {
1300801,
},
["[DNT] Hide Health Pickup"] = {
1300802,
},
["Colpo Contaminato"] = {
1300803,
},
["[DNT] Open Player Choice"] = {
1300826,
},
["Spegnimento Incenso"] = {
1300836,
},
["Prova Posizioni Spire Spettrali"] = {
1300845,
},
["[DNT] Scenario Paused"] = {
1300852,
},
["[DNT] Offered Escape"] = {
1300854,
},
["Forza Vitale Corrotta"] = {
1300869,
1300879,
1301021,
1301025,
1301026,
1301027,
1301029,
},
["Rituale della Zanna"] = {
1300872,
},
["[DNT] Open Portal"] = {
1300874,
},
["[DNT] Remove Escape Aura from Self"] = {
1300878,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower to Snake"] = {
1300880,
},
["Riconfigurazione..."] = {
1300889,
},
["Forza Vitale Purificata"] = {
1300906,
1302857,
1302859,
1303134,
1303138,
1303148,
1314094,
1314095,
},
["Consumo Forza Vitale"] = {
1300908,
1300944,
},
["[DNT] Widget Showing"] = {
1300911,
},
["12.1 Delves - Ethereals02 - V04 - Ping: Current Target"] = {
1300914,
},
["[DNT] Vine Grip Personal Success State"] = {
1300917,
},
["[DNT] Scenario Over"] = {
1300921,
},
["12.1 Delves - Ethereals02 - V04 - Snake: Stun"] = {
1300923,
},
["[DNT] Widget Not Showing"] = {
1300929,
},
["Maschera dell'Arena"] = {
1300989,
1300995,
1300998,
},
["[DNT] Ball Pop"] = {
1301004,
},
["Achievement Aura Fire"] = {
1301040,
1301042,
},
["Achievement Aura Shadow"] = {
1301044,
1301048,
},
["[DNT] Reapply Splash!"] = {
1301055,
},
["Impresa Tocco della Morte"] = {
1301056,
},
["Evocazione: Veleno di Serpente Solidificato"] = {
1301072,
},
["[DNT]Death Tracking Aura"] = {
1301082,
},
["[DNT]Visual Periodic"] = {
1301103,
},
["[DNT]Missiles"] = {
1301105,
},
["Eclissi Ottupla"] = {
1301108,
1305870,
1305873,
1310731,
},
["[DNT]Impact Check"] = {
1301109,
},
["Ululato Stigio"] = {
1301110,
},
["Distruzione..."] = {
1301132,
},
["[DNT] Jump Back 4 yd (high)"] = {
1301134,
},
["Simulacro"] = {
1301143,
1301152,
},
["Apoteosi Empia"] = {
1301295,
1329236,
},
["Congregazione Assetata di Sangue"] = {
1301149,
1301151,
1308478,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower to Stake"] = {
1301162,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Stake to Snake"] = {
1301164,
},
["[DNT] In Scenario"] = {
1301165,
},
["[DNT] Split Health"] = {
1301169,
},
["[DNT] Combine Health"] = {
1301171,
},
["[DNT] Capture Point Summon Stacks"] = {
1301173,
},
["[DNT] Summon Spirit"] = {
1301186,
1301239,
},
["Muta d'Ombra"] = {
1301190,
1301196,
1301197,
1301213,
1304819,
1304824,
1304915,
1304923,
1304924,
1320150,
},
["Emissioni Tossiche"] = {
1301191,
},
["Sacrificio Velenoso"] = {
1301192,
1301631,
1301646,
1301652,
},
["[DNT] Promoter Credit"] = {
1301238,
1319153,
},
["Agonia di Sethraliss"] = {
1301245,
1301254,
1301256,
},
["Prescelta della Luce"] = {
1301244,
1313959,
1313960,
1313961,
1313962,
},
["[DNT] Miniboss Totem Interact"] = {
1301246,
},
["Acquisizione Informazioni"] = {
1301248,
},
["Doni Corrosivi"] = {
1301266,
1304849,
1306440,
1310675,
1311162,
1311607,
},
["Codice Corrosivo"] = {
1301287,
1301290,
1301291,
1303004,
1303005,
1303006,
1310903,
1310913,
1310915,
1310916,
1310917,
1310918,
1310919,
1310920,
1310921,
1310922,
1310923,
1310924,
1311055,
1311091,
1311092,
1311093,
1311094,
1311095,
1311096,
1311097,
1311098,
1311099,
1311100,
1311101,
1311102,
1311103,
1311104,
1311105,
1311106,
1311107,
1311108,
1311109,
1311110,
1311111,
1311112,
1311113,
},
["Artigli Macchiati di Sangue"] = {
1301286,
},
["Spirito di Jan'alai"] = {
1301289,
1301344,
},
["12.1 Delves - Ethereals02 - V04 - Taxi, Entrance: Cancel Aura"] = {
1301297,
},
["12.1 Delves - Ethereals02 - V04 - Taxi, Midpoint: Cancel Aura"] = {
1301302,
},
["[DNT] Boss Controller"] = {
1301306,
1314903,
1314906,
},
["[DNT] Arena Controller"] = {
1301307,
},
["Tagli Netti"] = {
1301350,
1301353,
},
["Evocazioni Mostruose"] = {
1301360,
1301363,
1301364,
1301365,
1322493,
},
["Egida Amani"] = {
1301376,
1301380,
1301394,
},
["[DNT] Free Miniboss"] = {
1301377,
},
["[DNT] Bumper Blocker"] = {
1301399,
},
["Fendiosso"] = {
1301413,
1301416,
1301507,
1301508,
1301509,
},
["[DNT] Large Rock Interact [3]"] = {
1301473,
},
["Patata Bollente"] = {
1301477,
},
["Depositi Maledetti"] = {
1301480,
},
["Spiriti Vorticanti"] = {
1301487,
},
["Argento Brillante Maledetto"] = {
1301486,
},
["Rame Rifulgente Maledetto"] = {
1301492,
},
["Stagno Ombrale Maledetto"] = {
1301494,
},
["Sovraccarico Depositi Maledetti"] = {
1301495,
},
["Tossigenesi"] = {
1301498,
},
["[DNT] Spawn Ignedus"] = {
1301502,
},
["Metamorfosi Oscura"] = {
1301520,
1301521,
1301522,
1301523,
1301568,
1301570,
1301589,
1301602,
1301605,
1329562,
1329570,
},
["12.1 Delves - Ethereals02 - V04 - Waygate: Spawn [FX]"] = {
1301543,
},
["Dardo di Veleno Ristagnante"] = {
1301595,
},
["Denti Traballanti"] = {
1301586,
},
["Inizio Rituale Spettrale"] = {
1301596,
1301597,
},
["12.1 Curse Surge - Ritual Pole 3 Active - 2. Aura"] = {
1301610,
},
["Erbe Maledette"] = {
1301643,
},
["Argentemo Maledetto"] = {
1301647,
},
["Azeradice Maledetta"] = {
1301649,
},
["Giglio di Mana Maledetto"] = {
1301651,
},
["Rovosangue Maledetto"] = {
1301654,
},
["Bocciolo Tranquillo Maledetto"] = {
1301655,
},
["Sovraccarico Erba Maledetta"] = {
1301657,
},
["[DNT] Pathway Rock Bumper FX"] = {
1301660,
},
["Portiere"] = {
1301666,
1301671,
1301687,
},
["Mietitura di Sangue"] = {
1301686,
1301689,
},
["Parola Benedetta"] = {
1301732,
1301739,
},
["Occhi Aerei"] = {
1301740,
},
["[DNT] Spawn Health Pickup - 3"] = {
1301801,
},
["Difesa del Cuore"] = {
1301816,
1301820,
1317688,
},
["12.1 Curse Surge - Ritual Pole 2 Active - 2. Aura"] = {
1301825,
},
["12.1 Curse Surge - Ritual Pole 1 Active - 2. Aura"] = {
1301827,
},
["Ruggito del Campione"] = {
1301848,
},
["[DNT]Generic Power Bar Color - Green/Poison"] = {
1301884,
},
["[DNT] Push Bonus Objective"] = {
1301885,
1313554,
},
["[DNT]Generic Full Energy (60 sec)"] = {
1301886,
},
["Salvataggio Mascotte"] = {
1301889,
1323513,
},
["[DNT] Recently Dreadmarched Aura"] = {
1301895,
},
["Riottenimento Corruzione"] = {
1301908,
},
["[DNT] Spawn Uncontained Corruption"] = {
1301924,
},
["[DNT] Grant Corruption Reward - Hack"] = {
1301936,
},
["Exit Object - Return to Ghost Vehicle [DNT]"] = {
1301960,
},
["[DNT] Corruption Creep - 3 yd"] = {
1301972,
},
["[DNT] Corruption Creep - 5 yd"] = {
1301973,
},
["[DNT] Corruption Creep - 7 yd"] = {
1301975,
},
["[DNT] Corruption Creep - 10 yd"] = {
1301976,
},
["[DNT] Skip Totem Objective"] = {
1301979,
},
["[DND] Pet Mount"] = {
1301992,
1302002,
},
["Forza, Amani!"] = {
1302036,
},
["Apparizione Nodi"] = {
1302041,
},
["Test Thisalee And Zen'Tabra Scene (DNT)"] = {
1302044,
},
["Rigurgito Sanguinario"] = {
1302047,
},
["Tertius"] = {
1302055,
},
["[DNT] Venom Pool"] = {
1302058,
},
["Secundus"] = {
1302060,
},
["Primus"] = {
1302061,
},
["[DNT] Darkness - Room Atmosphere"] = {
1302074,
},
["Pronto a calciare..."] = {
1302080,
},
["Spirito Errante"] = {
1302081,
},
["Vehicle Casts: Wandering Spirit [DNT]"] = {
1302090,
1311125,
1311133,
},
["Rapido"] = {
1302091,
},
["[DNT] Phase Shift - Val - Ch3 Q03"] = {
1302097,
},
["|cnIQ4:Nucleo del Vuoto Nebuloso|h|R"] = {
1302116,
},
["[DNT] Check Totals"] = {
1302125,
},
["[DNT] Cleanse Corruption"] = {
1302126,
},
["Diffidente!"] = {
1302141,
1302146,
},
["[DNT] Spawn Health Pickup - 1"] = {
1302142,
},
["[DNT] Spawn Health Pickup - 2"] = {
1302143,
},
["[DNT] Cleansing Tracker Aura"] = {
1302148,
},
["Merendine!"] = {
1302149,
1302150,
1302159,
1302163,
},
["Via dagli Hash'ey"] = {
1302155,
1302156,
},
["[DNT] Player Cleansing Tracker Hack"] = {
1302157,
},
["[DNT] Apply Cleansing Tracker to Players"] = {
1302162,
},
["[DNT] Player Wave Mult"] = {
1302169,
},
["[DNT] Player Cleansing Mult"] = {
1302171,
},
["Presa..."] = {
1302187,
},
["12.1 Delves - Ethereals02 - V04 - Ula'tek Poison Pool, Summoned, Electrified: Spawn [FX]"] = {
1302188,
},
["Posizionamento Esca per Idra"] = {
1302234,
},
["Key to the Arcantina - KM Test [DNT]"] = {
1302235,
},
["Foglio dell'Omnium"] = {
1302265,
},
["Impeto del Tormento"] = {
1302287,
1302289,
},
["Assorbimento dei Deboli"] = {
1302291,
1302292,
1302298,
1302299,
1302300,
},
["Set Target 31 [DNT]"] = {
1302313,
},
["Set Target 32 [DNT]"] = {
1302314,
},
["Set Target 33 [DNT]"] = {
1302315,
},
["Set Target 34 [DNT]"] = {
1302316,
},
["Set Zone 5 [DNT]"] = {
1302317,
},
["Tessivuoto"] = {
1302335,
},
["[DNT] Club Promoted"] = {
1302373,
},
["[DNT] Remove Auras from Vehicle"] = {
1302377,
},
["Visita la Taverna Sottomarina!"] = {
1302395,
1302396,
},
["Generic - Kneel (Dismount, breaks on movement/combat/damage, Channeled) [DNT]"] = {
1302483,
},
["Galleggiamento Collettivo"] = {
1302494,
},
["Vincolo di Ula'tek"] = {
1302504,
1302505,
1303189,
1303347,
},
["Racconto di Valeera"] = {
1302509,
1302678,
1302694,
1303229,
},
["[DNT] Wave Multiplier Hack Aura"] = {
1302512,
},
["[DNT] Cleansing Multiplier Hack Aura"] = {
1302515,
},
["Oscurità Eterea"] = {
1302519,
},
["Protezione dell'Onda della Schiuma della Piaga"] = {
1302520,
},
["[DNT] Corruption Stacks Hack Aura"] = {
1302523,
},
["12.1 Delves - HexTrolls01 - V04 - Rune, Intro: Interact [no cast]"] = {
1302531,
},
["Ottenimento Corruzione"] = {
1302546,
},
["<DNT> 100"] = {
1302575,
},
["Muco Virulento"] = {
1302686,
1303473,
},
["<DNT> 200"] = {
1302579,
},
["Veleno Maledetto"] = {
1303474,
},
["<DNT> 300"] = {
1302581,
},
["<DNT> 400"] = {
1302582,
},
["<DNT> 500"] = {
1302583,
},
["<DNT> 600"] = {
1302585,
},
["<DNT> 700"] = {
1302586,
},
["<DNT> 800"] = {
1302587,
},
["<DNT> 900"] = {
1302588,
},
["<DNT> 1000"] = {
1302589,
},
["Manto del Crepuscolo"] = {
1302590,
1302592,
},
["Geyser del Miasma"] = {
1302831,
1302840,
1303476,
},
["Piaga della Corrosione"] = {
1303475,
},
["Carica Vile"] = {
1302619,
},
["Benedizione di Ula'tek"] = {
1302646,
},
["Uscita dalla Storia"] = {
1302647,
1302651,
1303434,
},
["[DNT]I See You"] = {
1302685,
},
["[DNT]Teleport Players To Self"] = {
1302688,
1302690,
},
["[DNT]Place Skull Right"] = {
1302713,
},
["[DNT]Place Skull Left"] = {
1302714,
},
["Destroy Door Cosmetic"] = {
1302755,
1302784,
},
["Tiro Rabbioso"] = {
1302778,
},
["Ping Ofi [DNT]"] = {
1302786,
},
["12.1 Delves - HexTrolls01 - V04 - Spellstorm Rift: Spawn [FX]"] = {
1302789,
},
["12.1 Delves - HexTrolls01 - V04 - Spellstorm Rift: Interact"] = {
1302790,
},
["12.1 Delves - HexTrolls01 - V04 - Spellstorm Rift: Summon (Hufton)"] = {
1302792,
},
["Trappole Putride"] = {
1302794,
1302795,
1302796,
},
["12.1 Delves - HexTrolls01 - V04 - Spellstorm Rift: FX"] = {
1302821,
},
["Blocco dei Loa"] = {
1302823,
},
["Scudo dell'Oscurità"] = {
1302825,
},
["[DNT] Visible"] = {
1302830,
},
["[DNT]Fire Venom Orbs"] = {
1302839,
},
["Bruciatura Tossica"] = {
1302842,
},
["[DNT] Apply Small Magnet"] = {
1302851,
},
["Blocco dei Loa: Halazzi"] = {
1302860,
},
["Blocco dei Loa: Akil'zon"] = {
1302861,
},
["Blocco dei Loa: Jan'alai"] = {
1302862,
},
["Blocco dei Loa: Nalorakk"] = {
1302863,
},
["Breccia Impalante"] = {
1302872,
},
["Un Mulo!"] = {
1302879,
},
["Ruggito Velenoso"] = {
1302884,
1302917,
},
["[DNT] Impotus Cage Despawn"] = {
1302889,
},
["[DNT] Swap Brazier Model to On"] = {
1302912,
},
["Accensione Braciere di Jan'alai"] = {
1302928,
1308381,
},
["Baluardo Rifulgente"] = {
1302952,
},
["Veditorsioni"] = {
1302965,
},
["<DNT> - In warning trigger"] = {
1302967,
},
["Prelievo di Veleno"] = {
1302969,
1302981,
1302984,
},
["josh test"] = {
1302975,
},
["[DNT] Curse of the Isle - Cancel"] = {
1302977,
},
["Preda: Maledizione dell'Isola"] = {
1302988,
},
["[DNT] Cosmetic - Eat Meat"] = {
1303025,
},
["Partecipazione"] = {
1303032,
},
["Push Loot - Treasure Picker [DNT]"] = {
1303035,
},
["[DNT] Dead Civilians"] = {
1303038,
},
["[DNT] Cosmetic - Drink"] = {
1303040,
},
["[DNT] Cosmetic - Right Arm, Head - Eat"] = {
1303041,
},
["12.1 Delves - Ethereals02 - V04 - Boss: Spawn [Area Trigger + FX]"] = {
1303043,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower to Boss"] = {
1303046,
},
["Discesa Venefica"] = {
1303047,
1303128,
1303442,
1305931,
1305934,
1305938,
1305940,
1306004,
},
["[DNT]Submerge"] = {
1303055,
},
["Maledizione di Jaktu"] = {
1303058,
},
["[DNT]Emerge"] = {
1303064,
},
["[DNT]Writhe Ready"] = {
1303068,
},
["The Imposter: Skip Stealth Gauntlet 02 [DNT]"] = {
1303076,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower Chest to Base"] = {
1303080,
},
["Spit out Rewards [DNT]"] = {
1303081,
},
["The Imposter: Skip Stealth Gauntlet 01 [DNT]"] = {
1303084,
},
["Ghostly Mixture [DNT]"] = {
1303088,
},
["Schianto Aereo"] = {
1303101,
1303105,
1303108,
1303111,
1303115,
1303120,
},
["Benedizione dell'Isola"] = {
1303107,
},
["[DNT]Pedestal Stalker Highlight Left"] = {
1303127,
},
["Attivazione Classe"] = {
1303137,
},
["[DNT]Pedestal Stalker Highlight Right"] = {
1303139,
},
["Stage 02 Ula'tek Rises"] = {
1303143,
},
["[DNT]Sarcophagus Checker"] = {
1303147,
},
["Sparizione!"] = {
1303150,
1303152,
1303191,
1303213,
},
["[DNT] Val - Ch1 Q02 - Wave Combat Aura"] = {
1303158,
},
["[DNT] Power Bar Color"] = {
1303167,
1305045,
},
["Radiosità Divina"] = {
1303168,
1303169,
1313963,
1314098,
1314099,
},
["Runa Vantus - Nek'zali la Spiranima"] = {
1303172,
1303180,
},
["Runa Vantus - Sentinelle Sepolte"] = {
1303173,
1303181,
},
["Runa Vantus - Esploratori Tortolliani"] = {
1303174,
1303182,
},
["Runa Vantus - Vashnik"] = {
1303175,
1303183,
},
["Runa Vantus - Sszorak"] = {
1303176,
1303184,
},
["Runa Vantus - Vexhul e Ithraz"] = {
1303177,
1303185,
},
["Runa Vantus - Zul'jan"] = {
1303178,
1303186,
},
["Runa Vantus - Ula'tek"] = {
1303179,
1303187,
},
["Cerca il Cercatore sulla riva!"] = {
1303203,
1303206,
},
["Incendio Offerta"] = {
1303221,
1303225,
},
["Offerta Misteriosa"] = {
1303259,
},
["Distruzione Dorata"] = {
1303268,
1303283,
1303288,
},
["[DNT] Time Remaining"] = {
1303277,
},
["Sentiero del Serpente"] = {
1303279,
},
["[DNT] Timer Removal"] = {
1303281,
},
["Flusso Accelerante"] = {
1303284,
},
["Nebbie Oscuranti"] = {
1303285,
},
["KC: Spoglie"] = {
1303287,
},
["Serpentogenesi"] = {
1303330,
1311499,
1311500,
},
["Spezzateschio"] = {
1303337,
1303342,
},
["Venomborne Boss Despawn [DNT]"] = {
1303341,
},
["[DNT] Cosmetic - Fishing"] = {
1303343,
},
["Prigione dell'Anima Cosmetica"] = {
1303349,
},
["[DNT] Clear Buffs"] = {
1303352,
},
["Oro Rovente"] = {
1303372,
},
["Baluardo Uncinato"] = {
1307346,
},
["[DNT]Hatchling Trigger Aura"] = {
1303384,
},
["[DNT]Hatchling Trigger Aura Right"] = {
1303387,
},
["[DNT]Hatchling Trigger Aura Left"] = {
1303390,
},
["Record Personale"] = {
1303395,
},
["Finestra di Costruzione: Banchetti"] = {
1303404,
},
["Difetto: Indebolimento"] = {
1303410,
},
["Fitta Pietrificante"] = {
1305163,
},
["Ritorno agli Inizi"] = {
1303438,
},
["Fuoco da Campo Accogliente"] = {
1303439,
},
["Squarcio Velenoso"] = {
1303443,
},
["[DNT] Invisible Corruption Source - Spawn"] = {
1303462,
},
["[DNT] Test Transfer 01"] = {
1303463,
},
["[DNT] Invisible Corruption Source - Spread"] = {
1303466,
},
["Rancore Rosso Sangue"] = {
1303479,
},
["Spettacolo Vergognoso"] = {
1303494,
},
["Pugnalata Brutale"] = {
1303496,
},
["Apparizione Pannelli"] = {
1303524,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower to Stake, Double Beam"] = {
1303527,
},
["Immunità alla Respinta"] = {
1303536,
},
["Funghi Rimbalzanti"] = {
1303546,
},
["Portale di Veleno"] = {
1303547,
},
["Lame Mutevoli"] = {
1303548,
},
["Aerospore"] = {
1303550,
},
["Pelle di Muta"] = {
1303601,
1303611,
1306480,
},
["Arpione della Forgia della Luce"] = {
1303597,
},
["Rete del Traslocatore della Manaforgia"] = {
1303600,
},
["Ponti del Portale"] = {
1303602,
},
["Saltafenditura"] = {
1303604,
},
["Merce dei Tecnomanti"] = {
1303605,
},
["[DNT] Maintain Summon: Pamphlet Vehicle"] = {
1303628,
1303629,
},
["Celebrità Acquatica"] = {
1303630,
},
["Crescita e Luminosità Uovo"] = {
1303668,
},
["Venomous Birthling Cosmetic"] = {
1303675,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Stake to Boss, Double Beam"] = {
1303718,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Stake to Stake, Double Beam"] = {
1303723,
},
["[DNT] Venom Snare Channel"] = {
1303725,
},
["Cosmetic Healing Touch Effect (Self)"] = {
1303792,
},
["Cosmetic Healing Touch (Channel)"] = {
1303795,
},
["Stanato!"] = {
1303808,
},
["[DNT] Fire Beam Channel"] = {
1303825,
},
["Possesso Coltello da Intaglio"] = {
1303828,
},
["Lancio Terra"] = {
1303831,
},
["Pulizia Pavimento (con spazzola + bolle) (Elfo)"] = {
1303850,
},
["[DNT] Frozen Anim Book Read, top only"] = {
1303855,
},
["Bambini Arathi"] = {
1303863,
},
["[DNT] Lamenting Spirit Phasing"] = {
1303919,
},
["[DNT] Ghostly Shader"] = {
1303949,
},
["Vincolo Agitato"] = {
1303955,
},
["[DNT] Green Shader"] = {
1303970,
},
["Flag Fishing Daily Blocker [DNT"] = {
1303993,
},
["Tornado di Veleno"] = {
1303995,
},
["Flag Fishing Daily Blocker + Clear All Quests [DNT]"] = {
1304011,
},
["Rigenerazione Spettrale"] = {
1304498,
1311082,
},
["Puntura della Mente"] = {
1304035,
},
["Orrori Inenarrabili"] = {
1304044,
1304045,
},
["Paura Travolgente"] = {
1308669,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Stake: Energized FX"] = {
1304074,
},
["Pool Visual Aura"] = {
1304115,
},
["[DNT] Sit + Eat Fish"] = {
1304128,
},
["[DNT] Keep Players In Combat"] = {
1304214,
},
["[dnt] gardener loop - spade dig"] = {
1304218,
},
["[DNT] Grid Test Spell"] = {
1304283,
},
["Aura Visuale del Tumore Maligno"] = {
1304329,
},
["Stridio Nocivo"] = {
1304373,
1304374,
},
["Ripudio Incruento"] = {
1304378,
},
["Interruzione Trasmissione Fase di 01 -> Fase 02"] = {
1304385,
},
["[DNT] Reset Totem Interacts Worldstate"] = {
1304476,
},
["[DNT]Serpent Ward Aura"] = {
1304486,
},
["[DNT]Blood Beam"] = {
1304501,
},
["Guarda Personaggio Casuale"] = {
1304503,
},
["Raggio Spirituale"] = {
1304586,
},
["Apparizione Blocchi"] = {
1304621,
1306001,
1307026,
},
["12.1 Delves - Ethereals02 - V04 - Boss: Step Begin"] = {
1304631,
},
["[DNT] Ancient Foe Slain"] = {
1304739,
},
["Urn Vehicle Visuals [DNT"] = {
1304742,
},
["Side 01"] = {
1304825,
1317236,
},
["Side 02"] = {
1304827,
},
["Urto Permeante"] = {
1304839,
},
["Arena Spettrale"] = {
1304852,
1306600,
},
["AI Brains - Attack 1H Breakable (DNT)"] = {
1304855,
},
["Gladiatori Spettrali"] = {
1304856,
},
["Immersione dell'Hash'ey"] = {
1304891,
},
["Emersione dell'Hash'ey"] = {
1304896,
},
["Possessione Urna"] = {
1304919,
},
["Sfregiavuoto"] = {
1304949,
},
["Follow Leaf Trail (DNT)"] = {
1304958,
},
["Spirito Corroso"] = {
1305004,
1310494,
},
["Controllo della Corrosione"] = {
1305026,
},
["[DNT] Miniboss Door Locked FX"] = {
1305060,
},
["[DNT] Miniboss Door Unlocked FX"] = {
1305062,
},
["Veleno Scagliato"] = {
1305068,
1307365,
},
["Venti Spettrali"] = {
1305075,
},
["Fuoco dei Silfi"] = {
1329030,
},
["Maestro della Progenie"] = {
1305084,
},
["Percorso delle Segrete"] = {
1305107,
},
["Richiamo Limaccioso"] = {
1305120,
},
["Orgoglio Splendente"] = {
1305147,
},
["Salmastro"] = {
1305160,
},
["Benedizione Serpeggiante"] = {
1305165,
},
["Colpi Terraforgiati"] = {
1305215,
},
["Ispirazione degli Amani"] = {
1305218,
},
["Assalti Tettonici"] = {
1305223,
},
["Voltastomaco"] = {
1305224,
1305354,
1305378,
1305380,
},
["Assalto Tettonico"] = {
1305225,
},
["[DNT]PTR Spotlight"] = {
1305298,
},
["[DNT]Dummy Despawn Ping"] = {
1305303,
},
["[DNT]Multiple Dummy Aura"] = {
1305326,
},
["[DNT]Place Skull Intro"] = {
1305345,
},
["Dono del Veleno"] = {
1305348,
},
["12.1 Delves - TwilightsBlade02 - V02 - Crypt Door: Spawn [FX]"] = {
1305349,
},
["Bambini Arathi Bersaglio 02"] = {
1305370,
},
["[DNT]Pedestal Stalker Highlight Intro"] = {
1305373,
},
["Divoramento Boccone"] = {
1305374,
},
["Forza Divorata"] = {
1305376,
},
["Tempesta Corrosiva"] = {
1305382,
1305383,
1305385,
1305386,
1305387,
1305404,
1305407,
},
["[DNT]Poison Tornado"] = {
1305406,
},
["[DNT] Create Grant Vine Grip Trigger"] = {
1305423,
},
["Grazia Luminosa"] = {
1305428,
},
["Esilio dell'Oscurità"] = {
1305430,
},
["Passo Avvelenato"] = {
1305440,
},
["Aviotrasporto degli Alaspirito"] = {
1305613,
},
["Attivazione Morte Nascosta"] = {
1305626,
},
["[DNT] Horizontal Jump Charge Vis"] = {
1305632,
},
["[DNT] Vertical Jump Charge Vis"] = {
1305636,
1305676,
},
["[DNT]Defeated Marker"] = {
1305652,
},
["Richiesta di Assistenza"] = {
1305655,
1305716,
},
["Sacche di Veleno Instabile"] = {
1305678,
1305710,
1305714,
1305717,
1305720,
},
["Distruzione Cosmetica"] = {
1305681,
1305685,
},
["[DNT] Transform 12PM_Primitive_Defense_Hammer01"] = {
1305691,
},
["[DNT] Transform 12PH_Opulent_Candelabra02"] = {
1305693,
},
["[DNT] Transform 12BE_BloodElf_Lighting_Candle02"] = {
1305694,
},
["[DNT] Transform 12PH_Folk_Candelabra02"] = {
1305695,
},
["[DNT] Transform 12TR_Amani_Cooking_Pitcher01"] = {
1305696,
},
["Teletrasporto Supporto Berserker V2"] = {
1305707,
},
["Piastrine Velenose"] = {
1305741,
1305744,
},
["[DNT] Squirrel Charge"] = {
1305750,
1305751,
1305760,
},
["[DNT] Carry Squirrel Aura"] = {
1305780,
1305807,
},
["[DNT] Squirrel Toss"] = {
1305800,
1305809,
},
["[DNT] Squirrel Charge - Pick Up"] = {
1305813,
1305814,
1305815,
},
["[DNT] Force Visible"] = {
1305816,
},
["Discesa Insanguinata"] = {
1305821,
1305825,
},
["Dardo Coagulante"] = {
1305826,
1305832,
1307614,
},
["Urto Serpentino"] = {
1305851,
1305852,
},
["[DNT] Roar"] = {
1305885,
1305886,
},
["AI Brain - Gnarldin - NPCs Interact: Initiator Behavior (Hufton)"] = {
1305892,
},
["AI Brain - Gnarldin - NPCs Interact - Ad on Aura: Talk and Talk (Hufton)"] = {
1305899,
},
["[DNT] Set Energy to 80"] = {
1305905,
},
["Sussurri dall'Aldilà"] = {
1305910,
},
["AI Brain - Gnarldin - NPCs Interact - Initiator: Submerge and AI Advert"] = {
1305925,
},
["[DNT] Large Rock Interact [1]"] = {
1305929,
},
["[DNT] Soulcoil FX - Uncoiling"] = {
1305932,
},
["Prole Assetata di Sangue"] = {
1305933,
},
["[DNT] Large Rock Interact [2]"] = {
1305935,
},
["Stendardo dei Figli di Ula'tek"] = {
1305961,
},
["[DNT] Out of Combat AreaTrigger Aura"] = {
1305970,
},
["[DNT] Out of Combat Boulder Toss Periodic Aura"] = {
1305971,
},
["Ghiozzo Melmoso"] = {
1305972,
1305984,
},
["Teschio Ridacchiante"] = {
1305973,
1305985,
},
["Storione Grottesco"] = {
1305975,
1305986,
},
["Platessa Multiocchio"] = {
1305976,
1305987,
},
["Nuclei del Vuoto Nebulosi"] = {
1305977,
},
["Pesce Trombetta Bicefalo"] = {
1305978,
1305988,
},
["Rana Pescatrice Spregevole"] = {
1305979,
1305989,
},
["Simbolo degli Stormi dei Draghi"] = {
1305981,
},
["[DNT] Uncoiling"] = {
1306010,
},
["[DNT] Soul Transfer"] = {
1306012,
},
["Attivazione Incantesimo Test"] = {
1306018,
},
["[DNT] Pathway Visual"] = {
1306066,
},
["Colpo d'Ala Selvaggio"] = {
1306074,
},
["Implosione Isolata"] = {
1309532,
},
["Titolo: Fedele della Luce"] = {
1306123,
1307647,
},
["Segnale Rimozione Sollevazione"] = {
1306130,
},
["Morsa"] = {
1306132,
1306134,
},
["AI Brain - Gnarldin, Boar - SpellVisual: EmoteWork w/ Dust Cloud"] = {
1306163,
},
["[DNT] GI Message Cleansing Complete"] = {
1306176,
},
["Ping Ritual Bunny [DNT]"] = {
1306179,
},
["[DNT] Playing"] = {
1306184,
1306188,
1306189,
1306190,
1306191,
},
["Despawn Ritual Bunny Clone [DNT]"] = {
1306187,
},
["[DNT] Trigger Orweyna VO Encounter Fail"] = {
1306196,
},
["[DNT] Trigger Orweyna VO Player Killed"] = {
1306198,
},
["[DNT] Sounding"] = {
1306215,
1306238,
},
["Mangiatrice Disordinata"] = {
1306226,
1306227,
1306307,
1306330,
},
["Espulsione di Decadimento"] = {
1306233,
1306244,
1306254,
},
["Not USED"] = {
1306236,
},
["[DNT] Find Walkable Pup - Perm"] = {
1306255,
},
["Evocazione: Eco di Azta'rec"] = {
1306256,
},
["Grazia di Kulzi"] = {
1306259,
1306260,
},
["Passi Pesanti"] = {
1306278,
},
["Nuovi Veleni"] = {
1306290,
},
["Veleno Contorto"] = {
1306298,
1306306,
},
["[DNT] Pong"] = {
1306296,
},
["[DNT] Doorway"] = {
1306302,
},
["[DNT] Bone Pile Boundary Trigger"] = {
1306313,
},
["Distruzione Uova della Piattaforma Centrale"] = {
1306334,
},
["[DNT] Talking - Stage 02"] = {
1306343,
},
["Nessun Supporto"] = {
1306348,
},
["Possessione Ciotola"] = {
1306365,
},
["Bowl Vehicle Visuals [DNT"] = {
1306367,
},
["Spill [UNUSED]"] = {
1306377,
},
["Fame Nascente"] = {
1306382,
1306383,
},
["Completamento Missione \"Potenziale prismatico\""] = {
1306427,
},
["[DNT] Ghostly Visage"] = {
1306435,
},
["Possessione Torcia"] = {
1306436,
},
["Torch Vehicle Visuals [DNT"] = {
1306439,
},
["[DNT] Talking - Stage 03"] = {
1306479,
},
["[DNT] Talking - Stage 04"] = {
1306481,
},
["Maleficio: Dragofalco"] = {
1306489,
1306491,
1307029,
},
["Raccolta Lama del Mastro Forgiatore Amani"] = {
1306496,
},
["Raccolta Rastrelliera del Mastro Forgiatore Amani"] = {
1306497,
},
["Raccolta Trota di Cantoeterno Incantata"] = {
1306500,
},
["Raccolta Arpione degli Amani a Spirale"] = {
1306501,
},
["Raccolta Bottiglia del Buon Capitano"] = {
1306502,
},
["Raccolta Lampada da Campo di Eterlume"] = {
1306503,
},
["Raccolta Lapislazzuli degli Amani Penetrante"] = {
1306504,
},
["Raccolta Rastrelliera in Pelle di Serpente Allungata"] = {
1306509,
},
["Raccolta Bacheca Ittica"] = {
1306510,
},
["Raccolta Sacca a Tracolla dei Tortolliani"] = {
1306512,
},
["[DNT] Increase Drumming"] = {
1306548,
},
["[DNT] Er'inye Quest Complete"] = {
1306552,
1306577,
},
["[DNT] Trigger Liadrin VO Ssscavenging"] = {
1306602,
},
["[DNT] Trigger Liadrin VO Fetid Roar"] = {
1306606,
},
["[DNT] Trigger Liadrin VO Regurgitate"] = {
1306612,
},
["[DNT] Trigger Liadrin VO Triple Shot"] = {
1306614,
},
["[DNT] Trigger Liadrin VO Encounter Failure"] = {
1306615,
},
["[DNT] Trigger Liadrin VO Encounter Success"] = {
1306616,
},
["[DNT] Trigger Liadrin VO Aggro"] = {
1306617,
},
["[DNT] Trigger Liadrin VO Player Killed"] = {
1306621,
},
["Ghigliottina Perfezionata"] = {
1306624,
},
["Tintura degli Alloggi Viola"] = {
1306629,
},
["Frammento Maledetto dal Veleno"] = {
1306630,
},
["12.1 Ulatek - L01 - Ground Pearl - Aura"] = {
1306633,
},
["Tintura degli Alloggi Nera"] = {
1306642,
},
["Serpente Sconfitto"] = {
1306643,
},
["[DNT]Zul'jan Transform"] = {
1306649,
},
["Amuleto di Naj'kula"] = {
1306655,
},
["[DNT] Boss 2 Trash Event Boss Invisible Cosmetic"] = {
1306658,
},
["[DNT] Boss 2 Trash Event Count Defeated Snakes"] = {
1306659,
},
["Spinning Weapon VFX"] = {
1306670,
1306671,
},
["Richiamo dell'Onda"] = {
1306673,
1306674,
1309613,
},
["Rilevatore d'Urto"] = {
1306688,
1310034,
1311983,
},
["Registro dei Tortolliani"] = {
1306716,
},
["[DNT]Mor'zahi Possession"] = {
1306741,
1306745,
},
["Totem Maligno"] = {
1306746,
1306818,
1306819,
1306820,
},
["[DNT]Iku Transform"] = {
1306747,
},
["[DNT]Cover Despawn"] = {
1306748,
1306752,
},
["[DNT] Increase Max Health"] = {
1306766,
1308849,
},
["Portale per l'Ammasso"] = {
1306774,
},
["Carica con Salto sulla Destinazione"] = {
1306782,
},
["[DNT]Beams To Coffins"] = {
1306791,
},
["Tintura degli Alloggi Blu"] = {
1306796,
},
["Tintura degli Alloggi Marrone"] = {
1306797,
},
["Tintura degli Alloggi Verde"] = {
1306799,
},
["Tintura degli Alloggi Arancione"] = {
1306801,
},
["Tintura degli Alloggi Rossa"] = {
1306802,
},
["Tintura degli Alloggi Bianca"] = {
1306803,
},
["Tintura degli Alloggi Gialla"] = {
1306804,
},
["Sigillo di Halazzi"] = {
1306805,
1313741,
},
["Sigillo di Nalorakk"] = {
1306806,
1313739,
},
["[DNT] Punch Tree"] = {
1306807,
},
["Sigillo di Jan'alai"] = {
1306808,
1313724,
},
["[DNT]Mummy Spawning"] = {
1306809,
},
["Venti Rigeneranti"] = {
1306823,
},
["Scarica di Emersione"] = {
1306830,
1306831,
},
["Energia del Vuoto Instabile"] = {
1306843,
},
["Conchiglie Perforanti"] = {
1306848,
1306849,
1306850,
1306851,
},
["Raggio Tossico"] = {
1306854,
1306855,
},
["Perdita di Controllo"] = {
1306861,
},
["Pozione del Ritorno Velenoso"] = {
1306865,
},
["Infestato dal Vuoto"] = {
1306868,
},
["Infestazione del Vuoto"] = {
1306869,
1307016,
},
["Pergamena dei Tortolliani Lacera"] = {
1306870,
},
["[DNT]Player leave combat trigger"] = {
1306874,
},
["[DNT] Circle Aura"] = {
1306882,
},
["[DNT]Zul'jan Ritual"] = {
1306883,
},
["[DNT]Amani Sacrifice"] = {
1306884,
1306885,
},
["Borgodoro"] = {
1306886,
},
["[DNT]Zul'jan Sacrifice Nova"] = {
1306887,
},
["Fase 2 - Fine"] = {
1306904,
},
["Sepulcra"] = {
1306910,
1322545,
1322546,
},
["[DNT] Afflicted Soul Push Loot"] = {
1306917,
},
["[DNT] Tormented Soul Push Loot"] = {
1306918,
},
["[DNT] Drum Sound"] = {
1306921,
},
["[DNT] Earth Empower Beam to Shaman"] = {
1306986,
},
["[DNT] Summon Secret Souvenir 26"] = {
1306995,
},
["Pesce Piccolo"] = {
1306999,
1307046,
},
["SCIAMI!"] = {
1307010,
},
["[DNT] Masked"] = {
1307012,
},
["Élite Aqir"] = {
1307015,
},
["Tessitela"] = {
1307017,
},
["[DNT]Orweyna Transform"] = {
1307034,
},
["Effetti Nascita dello Spirito"] = {
1307041,
},
["[DNT] Melee Damage Down"] = {
1307064,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp, Right: Periodic"] = {
1307069,
},
["Saccheggio delle Armi"] = {
1307085,
},
["Peso della Bramosia"] = {
1307091,
},
["[DNT] Stir Pot"] = {
1307094,
},
["Cieli Devastanti"] = {
1307102,
1307108,
1307142,
1307150,
},
["Evocazione: Cobra"] = {
1307122,
1307147,
},
["Alacrità del Predatore"] = {
1307141,
},
["Imperturbabile"] = {
1307145,
},
["Jeytha Dummy 02 (DNT)"] = {
1307149,
},
["Labyrinth Seamless Transfer Screen Effect (DNT)"] = {
1307158,
},
["Testi Ampollosi"] = {
1307164,
},
["Ventaglio di Zanne"] = {
1307169,
1307280,
},
["[DNT] Candle"] = {
1307219,
1307651,
},
["Cosmetic Holy Healing Touch Effect (Self)"] = {
1307249,
},
["Assalto Castigante"] = {
1307281,
},
["Raggio Tagliafaglia"] = {
1307422,
},
["Trigger Jeytha 02"] = {
1307355,
},
["TOGLIETEMELA!"] = {
1307357,
},
["Niente Più di un Grido"] = {
1307360,
},
["Istinti Omicidi"] = {
1307361,
},
["Tessitura Ragnatela"] = {
1307368,
},
["Gocciolamento"] = {
1307374,
1307378,
1307380,
1307381,
},
["[DNT] Ignited"] = {
1307377,
},
["Accensione torcia"] = {
1307379,
},
["Coda per il Cuore di Ula'tek"] = {
1307382,
},
["[DNT] Taplist Participant Ping"] = {
1307413,
},
["[DNT] Nearby Players are Active"] = {
1307414,
1307415,
},
["Tutto Pagato"] = {
1307424,
},
["[DNT] Fare Paid - Hub"] = {
1307429,
},
["Massacro Fervido"] = {
1307438,
1307539,
1307542,
1307550,
1312370,
1312371,
1312372,
1312374,
},
["Falange Militante"] = {
1307440,
1308807,
1320422,
1320468,
1320886,
},
["Inno degli Imperituri"] = {
1307522,
1307525,
1307528,
},
["[DNT] Fare Paid - East"] = {
1307456,
},
["Abilita Impresa"] = {
1307458,
},
["[DNT] Fare Paid - Center"] = {
1307459,
},
["Raffinamento Vetro Cristallino |A:Professions-ChatIcon-Quality-12-Tier2:20:20|a"] = {
1307462,
},
["Raffinamento Pietra Ammantata di Vespro |A:Professions-ChatIcon-Quality-12-Tier2:20:20|a"] = {
1307466,
},
["[DNT] Amani Windcaller Crouching"] = {
1307472,
},
["Pestatore Tonante"] = {
1307476,
},
["[DNT] Spiritwalk Cosmetic Ping"] = {
1307477,
},
["12.1.5 Labyrinth - Breakable - Ice Wall - ZGS"] = {
1307495,
},
["Rottura Muro di Ghiaccio"] = {
1307533,
},
["12.1 Delves - TwilightsBlade01 - V04 - Boss: Spawn [FX]"] = {
1307534,
},
["Maschera Bruciante"] = {
1307545,
},
["Colpi Spirituali"] = {
1307557,
1307563,
1307588,
1307595,
1307596,
},
["[DNT] Convert Water to Corruption"] = {
1307559,
},
["Barriera Spiranima"] = {
1307650,
},
["Rigurgito Bruciante"] = {
1307603,
},
["Uova Frementi"] = {
1307633,
},
["[DNT]Kings' Rest Teleport To Entrance"] = {
1307634,
},
["Innocuo"] = {
1307636,
},
["Influenza della Nemesi"] = {
1307638,
},
["(DNT) Vaults of Atal'Utek"] = {
1307645,
},
["Lama della Matriarca dei Cavalieri del Sangue"] = {
1307646,
},
["[DNT]Check encounter"] = {
1307648,
},
["AI Brain - Ula'tek, T3 - Spell Visual: Sleep"] = {
1307681,
},
["Skeleton Pirate Name Override [DNT]"] = {
1307682,
1307683,
1307684,
1307685,
1307686,
1307687,
},
["12.1 Delves - TwilightsBlade01 - V04 - Oddball Ingredient, Fish: Summon"] = {
1307688,
},
["12.1 Delves - TwilightsBlade01 - V04 - Oddball Ingredient, Banana: Summon"] = {
1307691,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Throw Ingredient, Banana"] = {
1307692,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Throw Ingredient, Fish"] = {
1307695,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Missile, Fish"] = {
1307705,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Missile, Banana"] = {
1307706,
},
["[DNT] Play Music"] = {
1307744,
1308015,
1308016,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Missile, Poison"] = {
1307756,
},
["Campi d'Addestramento dell'Arena"] = {
1307766,
},
["Push Actionset - Send Event [DNT"] = {
1307769,
},
["Fondina per Ascia Affilata"] = {
1307775,
1307776,
},
["[DNT] Invisible Relocate"] = {
1307777,
1307783,
},
["Trasferimento Oscuro"] = {
1307795,
},
["Jeytha Dummy 03 (DNT)"] = {
1307821,
},
["Caccia Velenosa"] = {
1307823,
},
["Volatilità Traboccante"] = {
1307833,
},
["Jeytha Dummy 04 (DNT)"] = {
1307844,
},
["Missioni Mondiali sull'Isola Serpeggiante"] = {
1307877,
},
["Errore del Rituale"] = {
1307878,
},
["Tortollan Endeavor [DNT]"] = {
1307884,
},
["Kobold Endeavor [DNT]"] = {
1307886,
},
["[DNT] Uncoiling Energy - Rite Controller"] = {
1307898,
},
["Colpo Critico Maledetto dal Veleno"] = {
1317036,
},
["Murloc di Peluche"] = {
1307929,
},
["Passa il Peluche"] = {
1307930,
1307932,
},
["Gioia"] = {
1307933,
},
["Gioioso"] = {
1307934,
},
["[DNT] Check Cultists"] = {
1307935,
},
["[DNT] Missed"] = {
1307937,
},
["[DNT] Cosmetic FX"] = {
1307938,
},
["Encomio di Abdumati"] = {
1308010,
},
["Pietra di Gral Liscia e Viscida"] = {
1308012,
},
["Salmone di Mezzanotte da 22 Chili"] = {
1308013,
},
["Pinnavuota Marcescente"] = {
1308014,
},
["Gestazione di Massa"] = {
1308038,
},
["[DNT] Cursed Curios - Scenario Entry - Scourge"] = {
1308062,
},
["Spinta di Massa"] = {
1308064,
1308078,
1320438,
},
["Jeytha Dummy 05 (DNT)"] = {
1308072,
},
["[DNT] Cursed Curios - Scenario Entry - Void"] = {
1308073,
},
["Jeytha Dummy 06 (DNT)"] = {
1308077,
},
["Scavaterra Aqir"] = {
1308083,
},
["Summon Affixes (DNT)"] = {
1308086,
},
["[DNT] Cursed Curios - Scenario Entry - Nerubian"] = {
1308112,
},
["Repeatable Treasure - Cover Spell [DNT"] = {
1308115,
},
["[DNT] Screen Effect - Nerubians"] = {
1308119,
},
["Scelta Modificatore"] = {
1308126,
},
["Test Fire Dest Cone"] = {
1308134,
},
["Test Fire Target Cone"] = {
1308135,
},
["Demoni Tessitela"] = {
1308139,
},
["Jeytha Dummy 07 (DNT)"] = {
1308150,
},
["Condotto del Sogno"] = {
1308176,
},
["[DNT] Cursed Curios - Scenario Entry - Dragonkin"] = {
1308260,
},
["(DNT)"] = {
1308262,
},
["[DNT] Cursed Curios - Scenario Entry - Old Gods"] = {
1308274,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, A"] = {
1308305,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, B"] = {
1308306,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, C"] = {
1308307,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, D"] = {
1308308,
},
["Malizia di Rappresaglia"] = {
1308311,
1308321,
},
["Ping Reset to Trapped Spirits on Boss Despawn [DNT]"] = {
1308312,
},
["Ping Reset to Trapped Thaze'ala on Boss Despawn [DNT]"] = {
1308313,
},
["Ping Reset to Dead Phase 1 Boss on Phase 2 Boss Despawn [DNT]"] = {
1308314,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, Event"] = {
1308315,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, Periodic"] = {
1308316,
},
["[DNT] Destroy Water and Corruption"] = {
1308322,
},
["12.1 Delves - Fungarians03 - V04 - Altar, Dupe: Area Trigger, Periodic > Targeting > Missile"] = {
1308331,
},
["[DNT] Holiday - Outfit"] = {
1308347,
},
["Incitazione della Stirpe"] = {
1308355,
},
["Vescovo del Sangue"] = {
1308368,
1322480,
1329151,
},
["Zainorazzo di Bullonaccio Fuori Fase"] = {
1308395,
},
["Jetpack (With Flames - Cast From Vehicle)"] = {
1308407,
},
["Annullamento: Zaino a Reazione"] = {
1308408,
},
["[DNT]Zul'jan Jump Charge"] = {
1308428,
1308431,
1308436,
},
["Missione dei Campi d'Addestramento"] = {
1308434,
1308654,
},
["Ascoltatore"] = {
1308448,
1308653,
},
["12.1 Delves - All - Fungal Pharmacon, Spawner: Missile"] = {
1308498,
},
["[DNT] Amani Exile's Words"] = {
1308500,
},
["[DNT] Worn Tablet"] = {
1308501,
},
["[DNT] Abandoned Tablet"] = {
1308502,
},
["[DNT] Message in a Bottle"] = {
1308504,
},
["[DNT] Oily Black Stone"] = {
1308505,
},
["[DNT] Forum Rules"] = {
1308506,
},
["[DNT] Survival Journals"] = {
1308507,
},
["[DNT] Zandalari Logbook"] = {
1308508,
},
["[DNT] Profaned Plaque"] = {
1308509,
},
["Guardiano Selvaggio Spiritico"] = {
1308522,
},
["[DNT] Ral'kala Treasure Table Push"] = {
1308525,
},
["Maledizione Espulsa"] = {
1308538,
1308549,
},
["[DNT] Push Action Set Check"] = {
1308541,
1308545,
},
["Fossa del Massacro"] = {
1308544,
},
["[DNT] Normal + Hard Unlock"] = {
1308554,
},
["Scaglia di Scheggia d'Ombra"] = {
1308745,
},
["Anim Replace - State_Ready1H"] = {
1308575,
},
["[DNT] Boss 2 Trash Creatures Stop Fighting WS"] = {
1308579,
},
["Ira Districata"] = {
1308583,
1308711,
},
["Pozione della Non Morte Liquida"] = {
1308590,
1308594,
},
["Gelo Antico"] = {
1308598,
},
["[DNT] Eat Heart"] = {
1308606,
},
["Apparizione Gioielli"] = {
1308613,
},
["Frammento dell'Eclissi"] = {
1308671,
1308672,
1308673,
1314849,
},
["Massacro Radicafuria"] = {
1308737,
1308747,
},
["Immunità Boss dell'Incursione - Effetto d'Immunità all'Epurazione"] = {
1308723,
},
["Espulsione Maledizione"] = {
1308755,
},
["[DNT] Set Weekly Bit"] = {
1308759,
},
["[DNT]Zul'jan RP Completed Checker"] = {
1308774,
},
["[DNT] Scenario Entry Credit"] = {
1308776,
},
["[DNT] Scenario Entry Credit Aura"] = {
1308780,
},
["[DNT]Nek'zali Spawn Checker"] = {
1308783,
1308787,
},
["[DNT] Corruption Cancellation - Cover"] = {
1308795,
},
["Famiglio della Maschera Malefica Bruciante"] = {
1308804,
},
["Evocazione: Famiglio della Maschera Malefica Bruciante"] = {
1308805,
},
["Sovraffaticamento"] = {
1308827,
},
["[DNT]Tortollans Spawn Checker"] = {
1308840,
},
["Exit Ghost Vehicle - Aura Check Cover Spell [DNT]"] = {
1308848,
},
["Annullamento Pioggia di Sangue"] = {
1308871,
},
["Portale del Nulla"] = {
1308872,
1308873,
1308878,
1308879,
},
["Schegge del Nulla"] = {
1308880,
},
["[DNT] Death Teleport Checker"] = {
1308925,
},
["[DNT] Death Teleport - 1"] = {
1308926,
},
["Open Index of Anguish (DNT)"] = {
1308928,
},
["[DNT] Death Teleport - 2"] = {
1308932,
},
["[DNT] Decor Proxy"] = {
1308941,
},
["[DNT] Heart Beam"] = {
1308948,
1308950,
1308954,
},
["Famiglio della Maschera Malefica Gelida"] = {
1308967,
1309122,
},
["Famiglio della Maschera Malefica Tonante"] = {
1308968,
},
["Evocazione: Famiglio della Maschera Malefica Tonante"] = {
1308972,
},
["Evocazione: Famiglio della Maschera Malefica Gelida"] = {
1308981,
1309121,
},
["Venti Gelidi di Atal'utek"] = {
1308984,
},
["Stretta Inesorabile"] = {
1309006,
1309008,
},
["Poltiglia Persuasiva"] = {
1309022,
},
["Interruzione Epurazione"] = {
1309065,
},
["[DNT] Cursed Curios - Get Status"] = {
1309084,
},
["[DNT] Cursed Sarcophagus Aura"] = {
1309087,
},
["[DNT] Curse Energy Deposit"] = {
1309095,
1309096,
},
["[DNT] Corruption Cancellation - 5"] = {
1309126,
},
["[DNT] Corruption Cancellation - 15"] = {
1309129,
},
["[DNT]Hidden Amani Spirit"] = {
1309130,
},
["[DNT] Corruption Cancellation - 25"] = {
1309131,
},
["[DNT] Corruption Cancellation - 35"] = {
1309132,
},
["[DNT] Corruption Cancellation - 45"] = {
1309133,
},
["[DNT] Corruption Cancellation - 55"] = {
1309134,
},
["[DNT] Corruption Cancellation - 65"] = {
1309136,
},
["[DNT] Corruption Cancellation - 75"] = {
1309137,
},
["Quest Generic - CoreFX Utility Stand Here - Quest Area Trigger [DNT]"] = {
1309138,
},
["Castone dell'Orefice Velenoso"] = {
1309156,
1309157,
1309160,
},
["[DNT] God Ray"] = {
1309155,
},
["Suggerimento"] = {
1309167,
},
["[DNT] Cursed Energy Deposited"] = {
1309173,
},
["Secrezione Caustica"] = {
1309174,
1309211,
1309218,
},
["Cisti Virulenta"] = {
1309255,
},
["Schianto Sismico"] = {
1309260,
1309264,
},
["Pietra Velenosa Ascendente"] = {
1309282,
},
["Guardia del Comandante"] = {
1309284,
1309285,
1318214,
1318215,
1318218,
},
["Velenforgiato Ascendente"] = {
1309290,
1309291,
1309292,
},
["[DNT] Disable Culture Interacts"] = {
1309294,
},
["[DNT]Su'mekaya Comforted"] = {
1309299,
},
["[DNT] 12.1 Raid - Sound Squisher"] = {
1309306,
},
["[DNT]Rah'ven Comforted"] = {
1309307,
},
["[DNT]Babooi'jin Comforted"] = {
1309308,
},
["[DNT]Vola'ni Comforted"] = {
1309311,
},
["Talismano dell'Inversione"] = {
1309312,
},
["[DNT]Momo'jin Comforted"] = {
1309313,
},
["[DNT]Haka'li Comforted"] = {
1309314,
},
["[DNT]Jino'ka Comforted"] = {
1309316,
},
["[DNT]Kora'man Comforted"] = {
1309317,
},
["Tempesta dello Sciame"] = {
1309352,
1309361,
1309367,
},
["[DNT]B'faloh Comforted"] = {
1309362,
},
["[DNT] Portal Part 1"] = {
1309363,
},
["[DNT] Portal Part 2"] = {
1309370,
},
["[DNT] Portal Part 3"] = {
1309372,
},
["[DNT] Candle 2. Blue Flame"] = {
1309384,
},
["[DNT] Brewfest Serving Platter"] = {
1309386,
},
["Soffocamento Serpente"] = {
1309387,
},
["Tortollan Glasses [DNT]"] = {
1309392,
},
["Pirate Crew (Bandana, Blue) [DNT]"] = {
1309393,
},
["Tortollan Eyepatch [DNT]"] = {
1309396,
},
["ESP dei Viaggi nel Labirinto"] = {
1309409,
},
["[DNT] Torch 2. Blue Flame"] = {
1309411,
},
["[DNT] Reverse Frog Missile"] = {
1309417,
},
["[DNT] Frog Storm"] = {
1309419,
1309650,
},
["[DNT] Plinth 2. Blue Flame"] = {
1309424,
},
["[DNT] Use Charm Indicator"] = {
1309427,
},
["[DNT] Miniboss Totem Check For Achievement Aura"] = {
1309433,
},
["Nightmare I [DNT]"] = {
1309444,
},
["Hard I [DNT]"] = {
1309447,
},
["Nightmare II [DNT]"] = {
1309448,
},
["Hard II [DNT]"] = {
1309449,
},
["Nightmare III [DNT]"] = {
1309453,
},
["Hard III [DNT]"] = {
1309456,
},
["[DNT] Naga Boss - Entrance Spell 01 - Jump"] = {
1309458,
},
["Pietre Velenose Ascendenti"] = {
1309508,
},
["[DNT] Naga Boss - Entrance Spell 01 - Landing"] = {
1309510,
},
["[DNT] Naga Boss - Entrance Spell 02"] = {
1309516,
},
["Peculiare"] = {
1309519,
},
["[DNT] Devolving"] = {
1309537,
1309538,
1313161,
},
["[DNT] Naga Boss - Entrance Spell 03"] = {
1309542,
1309543,
},
["[DNT] Null Space Entry"] = {
1309560,
1309561,
},
["[DNT] Necro Beam Sky Pillar"] = {
1309626,
},
["Pulizia Pesce"] = {
1309656,
},
["Furia Corrotta"] = {
1309670,
},
["Evocazione: Mutagenitore Minaccioso - Solo Suono"] = {
1309707,
},
["[DNT] Binding Snare"] = {
1309716,
},
["Mutazione Virulenta"] = {
1309738,
1309742,
1310544,
1310554,
1310555,
1312487,
1312496,
1312565,
},
["[DNT] Speach Blocker"] = {
1309743,
},
["Inginocchiamento e Possesso Torcia"] = {
1309750,
},
["Veleno Mutagenico"] = {
1309758,
1309953,
1309956,
1309959,
1310498,
},
["Resti Disturbanti"] = {
1309802,
1310094,
1310095,
},
["Ping Commander [DNT]"] = {
1309815,
},
["Push Loot - Corrosive Coin [DNT]"] = {
1309817,
},
["Blessed Victory [DNT]"] = {
1309825,
},
["Vittoria Benedetta"] = {
1309826,
},
["Supporto per Pensierini"] = {
1309839,
},
["Dardo Letale"] = {
1309845,
1315058,
},
["ESP dei Viaggi nelle Scorribande"] = {
1309854,
},
["Ping Er'inye [DNT]"] = {
1309859,
},
["Impedimento della Fine"] = {
1309963,
},
["Reagente Rituale"] = {
1309910,
},
["Starvation Effigy FX"] = {
1309911,
},
["[DNT] Tokens"] = {
1309912,
},
["<DNT> Enter Follower Dungeon - Altar of Fangs"] = {
1309915,
},
["[DNT] [NYI] Consecutive Bounce Count"] = {
1309920,
},
["[DNT] Fungal Missile"] = {
1309921,
1309922,
},
["Ghigliottinato"] = {
1309940,
1309944,
},
["[DNT] MawPowerTest"] = {
1309954,
},
["Ripulitura Fuoriuscite di Cera"] = {
1309960,
},
["Cera Ripulita"] = {
1309961,
},
["[DNT] Ping Wax Sculptor: Cool Rock [cost: 1]"] = {
1309966,
},
["[DNT] Ping Wax Sculptor: Boot [cost: 1]"] = {
1309968,
},
["[DNT] Ping Wax Sculptor: Cooler Rock [cost: 1]"] = {
1309971,
},
["[DNT] Ping Wax Sculptor: Cheese [cost: 1]"] = {
1309972,
},
["[DNT] Ping Wax Sculptor: Goblet [cost: 1]"] = {
1309974,
},
["[DNT] Spirit Cosmetic"] = {
1309977,
1310223,
},
["Disturbo delle Ossa"] = {
1309983,
},
["Elisir Mutante"] = {
1310271,
},
["[DNT]Sarcophagus Room Door Open"] = {
1310016,
},
["Maledizione Distorta"] = {
1310017,
},
["Inseguimento Impazzito"] = {
1310019,
},
["[DNT]Assign Left Doors With Entry String ID"] = {
1310024,
},
["Rottura della Reliquia"] = {
1310028,
1310031,
},
["Teletrasporto (Abbandono Combattimento)"] = {
1310035,
1310036,
1310037,
1310634,
},
["Teletrasporto (Successo in uno Scontro)"] = {
1310038,
1310039,
1310040,
},
["[DNT] Necro Fade"] = {
1310065,
},
["Daakajin Health Trigger"] = {
1310108,
},
["Barricata Settentrionale degli Amani"] = {
1310125,
},
["Bengala di Tracciamento"] = {
1310127,
1310130,
},
["Battaglia"] = {
1310134,
},
["[DNT] Book Channel"] = {
1310135,
},
["Avamposto Orientale degli Amani"] = {
1310136,
},
["[DNT] Cutscene Viewed"] = {
1310145,
},
["[DNT] Flightmaster Interact"] = {
1310172,
1310174,
1310175,
1310176,
1310177,
1310178,
},
["[DNT] Spirit Walk Cover"] = {
1310217,
},
["Altare della Corrosione"] = {
1310218,
},
["[DNT] Check Cursed Status"] = {
1310220,
},
["[DNT] Warm Hands"] = {
1310231,
},
["[DNT] Zul'jan Mod Scale"] = {
1310235,
},
["[DNT] Zul'jan Remove Mod Scale"] = {
1310237,
},
["Trasformazione Pietra del Ritorno Alvearide"] = {
1310241,
},
["[DNT] Read Book, Standing"] = {
1310246,
},
["Ricongelamento Rapido"] = {
1310248,
},
["Mistura Incompleta"] = {
1310259,
},
["[DNT] Herald Boss - Player Effects"] = {
1310273,
},
["[DNT] Herald Boss - Entrance Spell 01 - Boss Cast"] = {
1310279,
},
["[DNT] Herald Boss - Entrance Spell 02 - Boss Void Visual"] = {
1310298,
},
["Apparizione Bottino"] = {
1310312,
},
["Segrete di Atal'utek"] = {
1310359,
},
["Missioni Ripetibili"] = {
1310375,
},
["[DNT] 12.1 - Housing - Endeavor - The Ringing Deeps - Teleport (REM)"] = {
1310379,
1313457,
1313458,
1313464,
1313465,
},
["Modificatore Velocità 100%"] = {
1310383,
},
["Tentacolo dell'Orrore Contorto"] = {
1310830,
},
["[DNT] Cleaning Supplies Acquired"] = {
1310419,
},
["Impostazione Amichevole"] = {
1310432,
},
["Runa Vantus: Invocatrice dell'Onda Nymrissa"] = {
1310437,
1310439,
},
["Ghost Visual Cosmetics"] = {
1310452,
},
["Spirit Burst [DNT]"] = {
1310464,
},
["[DNT] Channel Necromancy"] = {
1310465,
},
["Luce Minore di Jan'alai"] = {
1310471,
},
["[DNT] Enervating Chill Blocker"] = {
1310472,
},
["[DNT] Fear the Light"] = {
1310475,
},
["Azzeramento Scontro con Mannoroth"] = {
1310545,
},
["Richiamo dello Skardyn"] = {
1310549,
},
["[DNT] Cancel Eligible for Storytime"] = {
1310618,
},
["Send Event - Boon Missile"] = {
1310626,
},
["[DNT] Icy Ghost Aura"] = {
1310635,
},
["Campi d'Addestramento"] = {
1310637,
},
["[DNT] Spawn In Ice Block"] = {
1310664,
},
["Preparazione del Sangue"] = {
1310665,
},
["Preparazione del Fuoco"] = {
1310670,
},
["Preparazione dell'Ombra"] = {
1310672,
},
["Reclutamento Gelido"] = {
1310674,
1310682,
1310688,
},
["[DNT] Herald Boss - Entrance Spell 03 - Boss Essence Visual"] = {
1310685,
},
["Faretra della Squadra d'Esplorazione Sette"] = {
1310689,
},
["Risonanza Malevola"] = {
1310732,
1310733,
1310734,
},
["[DNT]Bronze Affix Block Marker"] = {
1310743,
},
["[DNT] Arrow Renderer"] = {
1310749,
},
["[DNT] Arrow"] = {
1310750,
},
["Colpi Pesanti"] = {
1310754,
1310755,
},
["Raccolta Lacrima di Jan'alai"] = {
1310768,
},
["Trasporto Lacrima di Jan'alai"] = {
1310771,
1327707,
},
["Antipasto Croccante"] = {
1310824,
1310825,
},
["[DNT] Corrosive UI Test"] = {
1310896,
},
["Zuppa Splendida"] = {
1310952,
1310955,
},
["Ammasso Saporito"] = {
1310956,
1310957,
},
["Completamento Missione - Sblocco Pietra Velenosa"] = {
1310970,
},
["[DNT] AI - Advert - Aura - Start Chase"] = {
1310972,
},
["Dolce Tremolante"] = {
1310977,
1310978,
},
["Maschera del Loa Orso"] = {
1311005,
},
["Maschera del Loa Lince"] = {
1311006,
},
["Maschera del Loa Dragofalco"] = {
1311008,
},
["[DNT] Toss Ball"] = {
1311009,
},
["[DNT] Herald Boss - Entrance Spell 06 - Boss Landing Jump"] = {
1311013,
},
["[DNT] Herald Boss - Entrance Spell 06 - Boss Landing Finish"] = {
1311016,
},
["Pesca Maledetta"] = {
1311030,
},
["[DNT] Malacrass Mask"] = {
1311036,
},
["Possessione di Hoji"] = {
1311066,
1311078,
},
["[DNT] I dropped you"] = {
1311076,
},
["Unghia Affilata"] = {
1311136,
},
["[DNT] I dropped you 2.0"] = {
1311188,
},
["[DNT] Energy To Zero"] = {
1311538,
},
["Zul'jan"] = {
1311566,
},
["[DNT] Credit Visual Cover"] = {
1311577,
},
["[DNT] Credit Visual"] = {
1311578,
},
["[DNT] AI Controller"] = {
1311636,
},
["Impeto Torrenziale"] = {
1311644,
},
["Evocazione: Altare della Scorribanda"] = {
1311713,
},
["Globo del Disfacimento"] = {
1311726,
},
["Spolveratura Mani"] = {
1311761,
},
["Maledizione della Cooperazione"] = {
1311795,
1311798,
1311800,
},
["Controllore del Collegamento della Maschera"] = {
1311796,
},
["Gestore della Battaglia"] = {
1311811,
1311813,
1311816,
},
["Circolo del Sangue"] = {
1311843,
1311861,
1311867,
1330825,
1330826,
1330827,
},
["Rianimazione Macellaio"] = {
1311846,
},
["[DNT] Birth"] = {
1311856,
1313987,
1313988,
1313989,
1313990,
1314006,
1314008,
1322690,
1322691,
1322692,
1322693,
1322694,
},
["[DNT] THIS IS A TEST"] = {
1311905,
},
["Ingresso all'Incursione Abissi Velenosi in Modalità Storia"] = {
1311939,
},
["[DNT]Targeting CD"] = {
1311959,
},
["Raccolta Racconto del Primo Capoguerra"] = {
1311972,
},
["[DNT] Exit Vehicle Teleport"] = {
1311990,
1311991,
},
["[DNT] Cancel Staff"] = {
1311993,
1311994,
1311995,
1311996,
},
["Fase 2 Completata"] = {
1312000,
},
["Emote Casuale Schiacciata Uovo di Squamafunesta"] = {
1312001,
},
["[DNT] Dust-Hands [Marker]"] = {
1312003,
},
["[DNT] Highlight Drop Icon"] = {
1312004,
},
["[DNT] Clear Dust-Hands [Marker]"] = {
1312005,
},
["[DNT] Cancel Force Visible"] = {
1312006,
},
["[DNT] Cancel Carry Auras"] = {
1312014,
},
["[DNT] Shielded by Darkness"] = {
1312023,
},
["Ruggito dell'Anima"] = {
1312028,
},
["[DNT] Look At"] = {
1312029,
},
["[DNT] Look At - AIAdvert - Social - Conversation Advertise"] = {
1312058,
},
["Prima Transizione"] = {
1312088,
1312094,
},
["[DNT] Wave Event bypass"] = {
1312100,
},
["Velo Spiritico"] = {
1312131,
},
["Annullamento Colore Barra del Mana - Sacro"] = {
1312135,
},
["[DNT] No More Spells"] = {
1312136,
},
["Acidi Esplosivi"] = {
1312140,
1312141,
1312142,
},
["Contusione Risvegliante"] = {
1312148,
},
["[DNT]Summon Half-Finished Mummy"] = {
1312147,
},
["[DNT] Shovel"] = {
1312239,
},
["[DNT] Lantern"] = {
1312247,
},
["Dummy Cast on Area Trigger Creator"] = {
1312263,
},
["[DNT] Lighting"] = {
1312265,
},
["[DNT] Break Stone"] = {
1312322,
1312323,
},
["[DNT]Hoji Whirlwind"] = {
1312349,
},
["[DNT]Hoji Roll"] = {
1312350,
},
["[DNT]Hoji Confused"] = {
1312351,
},
["[DNT] DEBUG"] = {
1312365,
},
["Lame Divine"] = {
1312383,
},
["Postura d'Attacco"] = {
1312389,
},
["Purificazione delle segrete"] = {
1312393,
},
["Scudo Difettoso"] = {
1312409,
1317213,
1317215,
1317216,
},
["[DNT] Proximity Bubble"] = {
1312415,
},
["Sovraccarico Motore"] = {
1312418,
},
["Mascheramento Seguace"] = {
1312419,
1312422,
},
["[DNT] Shadow Tumor Lockout"] = {
1312421,
},
["Detonazione Sismica"] = {
1312481,
1313484,
},
["Infusione Finale [PH]"] = {
1312426,
},
["Preparazione Teletrasporto"] = {
1312471,
1315411,
},
["[DNT] Teleport - 1a"] = {
1312494,
},
["[DNT] Teleport - 2a"] = {
1312497,
},
["[DNT] Teleport - 2b"] = {
1312498,
},
["[DNT] Teleport - 2c"] = {
1312499,
},
["[DNT] Teleport - 3a"] = {
1312500,
},
["[DNT] Teleport - 3b"] = {
1312501,
},
["[DNT] Teleport - 3c"] = {
1312502,
},
["[DNT] Teleport - 3d"] = {
1312503,
},
["[DNT] Teleport - 3e"] = {
1312504,
},
["[DNT] Wave Aimer"] = {
1312568,
},
["[DNT] Targeted"] = {
1312601,
},
["[DNT] Shadow Door"] = {
1312652,
},
["[DNT] Poison Door"] = {
1312654,
},
["[DNT] Absorb Souls"] = {
1312691,
1312703,
1312708,
1312711,
},
["[DNT] F Off Centaurs"] = {
1312742,
},
["[DNT] VFX Ghost Gas"] = {
1312750,
},
["[DNT] Beacon"] = {
1312831,
},
["[DNT] Use Reagent Indicator"] = {
1312837,
},
["[DNT] Reagent Applied"] = {
1312844,
},
["Varco dell'Anima"] = {
1312937,
},
["Osservazione Personaggio"] = {
1312989,
},
["Visuale Roccia"] = {
1313032,
1313485,
},
["[DNT] No Spells After Fight"] = {
1313122,
},
["Unità Oscura"] = {
1313123,
1313125,
1313126,
},
["Richiamo della Vindicaar"] = {
1313124,
},
["[DNT] Venom Channel"] = {
1313132,
1313133,
1313134,
},
["Sigillo Venefico"] = {
1313135,
},
["Marchio di Ula'tek"] = {
1313213,
},
["[DNT] Vignette - Anise Bromel"] = {
1313214,
},
["[DNT] Vignette - Katarina Ovinya"] = {
1313215,
},
["[DNT] Cycle Scenario Propping"] = {
1313251,
},
["[DNT] Teach Flightpaths"] = {
1313285,
},
["Bosco Cardoverde"] = {
1313323,
},
["Bosco della Corte Notturna"] = {
1313325,
},
["Lidoscuro"] = {
1313326,
1318344,
1318345,
},
["Spedizione di Sciagrigia"] = {
1313327,
},
["Tratti"] = {
1313331,
},
["Gelo Raggelante"] = {
1313391,
1313395,
},
["Sangue Assottigliato"] = {
1313422,
1314178,
1314273,
},
["[DNT] Fresh Meat Blood Decal"] = {
1313441,
},
["[DNT] Soloability Active"] = {
1313466,
},
["[DNT] VFX Ghost Gas Red"] = {
1313468,
},
["Carica Trivellante"] = {
1313492,
1313498,
1313501,
1313581,
1313631,
1313634,
1313637,
1320759,
},
["Ologiunzione dei Draenei"] = {
1313520,
},
["Forgia della Luce Splendente"] = {
1313521,
},
["Banco da Lavoro dell'Artigiano di Eredath"] = {
1313522,
},
["Rotolo Decorativo di Fontemagica"] = {
1313524,
},
["Recipiente dei Forgialuce Luccicante"] = {
1313525,
},
["Lampada di Argunite a Sospensione"] = {
1313526,
},
["Segnalatore di Richiamo dei Forgialuce"] = {
1313527,
},
["Incubi Vaganti"] = {
1313565,
},
["[DNT] Chop Wood"] = {
1313590,
},
["[DNT] Storyteller Idle"] = {
1313599,
1332147,
1332148,
1332149,
1332210,
},
["[DNT] Begin Storyteller Encounter"] = {
1313600,
},
["[DNT] Bar Sweep"] = {
1313635,
},
["Artigli di Akil'zon"] = {
1313759,
1313761,
1319080,
1319081,
},
["Piaga Atroce"] = {
1316099,
},
["[DNT] Intro Sequence"] = {
1313780,
},
["Rifiuti Magici"] = {
1313800,
},
["Integrità della Barriera"] = {
1313802,
},
["Prosciugamento Barriera"] = {
1313804,
},
["Apparizione: Borsa dell'Antico Custode di Chiavi"] = {
1313829,
1313830,
},
["Chiave e Lucchetto"] = {
1313845,
},
["Rapidità di Akil'zon"] = {
1313937,
},
["[DNT] Sack Hold"] = {
1313869,
},
["[DNT] Storyteller Dissolve"] = {
1313870,
1323576,
},
["[DNT] Carry Book Stack"] = {
1313872,
},
["[DNT] Necromancer Spawn"] = {
1313874,
1313942,
},
["Ferocia di Nalorakk"] = {
1313938,
},
["[DNT] Barrel Hold"] = {
1313877,
},
["[DNT] Dardo del Terrore"] = {
1313909,
},
["[DNT] set seat 1 - 01 AH"] = {
1313930,
},
["Sollievo dalla Fatica"] = {
1313931,
1313934,
},
["[DNT] Check and Set Passenger Type"] = {
1313933,
},
["[DNT] Necromancer Idle"] = {
1313976,
1314388,
},
["[DNT] set seat 1 - 02 Mailbox"] = {
1313999,
},
["[DNT] set seat 1 - 03 Vendor/Repair"] = {
1314000,
},
["[DNT] set seat 1 - 04 Transmog"] = {
1314001,
},
["[DNT] Plague Froth"] = {
1314155,
},
["[DNT] set seat 2 - 01 AH"] = {
1314268,
},
["[DNT] set seat 2 - 02 Mailbox"] = {
1314270,
},
["[DNT] set seat 2 - 03 Vendor/Repair"] = {
1314271,
},
["[DNT] set seat 2 - 04 Transmog"] = {
1314272,
},
["[DNT] Naga - Cosmetic Eating"] = {
1314275,
},
["[DNT] Radiance"] = {
1314276,
1314277,
},
["[DNT] Dissolving"] = {
1314284,
},
["Condotto del Vento Spirituale"] = {
1314332,
},
["Corda Vecchia"] = {
1314334,
1314360,
},
["Potenziamento Maligno"] = {
1314345,
},
["Condotto della Terra Spirituale"] = {
1314346,
},
["Condotto della Nebbia Spirituale"] = {
1314353,
},
["Manto di Halazzi"] = {
1314390,
},
["[DNT] Bar Tend"] = {
1314385,
},
["Assalti del Falco"] = {
1315100,
},
["[DNT] Fountain Channeling"] = {
1314518,
1314521,
},
["[DNT] Mod Max Health 99%"] = {
1314595,
},
["[DNT] Look At - AI - Advert - Kid - Social - Conversation Advertise"] = {
1314706,
},
["[DNT] Kid - Conversation Aura"] = {
1314710,
},
["[DNT] Wander"] = {
1314711,
},
["[DNT] Ritual Summon"] = {
1314714,
1314746,
},
["[DNT] Big Shield"] = {
1314740,
},
["Aggressione alla Deriva"] = {
1314745,
1314751,
},
["[DNT] Den'Zara Death"] = {
1314757,
},
["Armamento Benedetto dei Loa"] = {
1314773,
1314812,
1314813,
1314814,
1314815,
1314816,
1314817,
1314818,
1314819,
1314820,
1314821,
},
["Veleno Indurito"] = {
1314837,
},
["[DNT] Teach Taxi Node"] = {
1314843,
},
["Condotti dello Spirito Loa"] = {
1314910,
},
["Camere del Labirinto"] = {
1314915,
},
["Kindo'jan"] = {
1314916,
1318593,
},
["Furia Insanguinata"] = {
1314932,
},
["Potenza dei Loa"] = {
1314933,
},
["Grazia dei Loa"] = {
1314938,
},
["[DNT] Burrowing Charge Overflow Cosmetics"] = {
1314949,
},
["[DNT] Set Passenger Type Cooldown Seat 1"] = {
1314966,
},
["[DNT] Set Passenger Type Cooldown Seat 2"] = {
1314967,
},
["[DNT] Storyteller Transform"] = {
1314980,
1314981,
1323665,
1323784,
1323834,
1323835,
},
["[DNT] Zzyg'ee"] = {
1315081,
},
["Pellegrama dell'Orso"] = {
1315094,
1315096,
},
["Occhio della Lince"] = {
1315099,
},
["[DNT] Gloombomb"] = {
1315157,
},
["Consumato dal Risentimento"] = {
1315202,
},
["Glifo - Ali della Matriarca"] = {
1315210,
},
["Salto Doppio!"] = {
1315219,
},
["Attacchi Nemici Interrompibili"] = {
1315220,
},
["Lancio con Tieni Premuto"] = {
1315221,
},
["[DNT] Mansion Road - Shrine Storm"] = {
1315262,
},
["Nascosto nella Nebbia"] = {
1315266,
},
["Frenesia Caotica"] = {
1315278,
1315279,
1315293,
},
["Incudine Potenziata dall'Animum"] = {
1315292,
},
["[DNT] Nightmare Visuals"] = {
1315306,
},
["[DNT] Hold Feed"] = {
1315324,
},
["[DNT] set seat 1 - 00 Empty"] = {
1315329,
},
["[DNT] set seat 2 - 00 Empty"] = {
1315331,
},
["Pergamena di Ramolunare dei Silfi"] = {
1315335,
},
["Fantasma Vacillante"] = {
1315374,
},
["[DNT] Ardenweald Screen and Weather Controller Spell - Cast"] = {
1315379,
},
["[DNT] Screen Effect 000"] = {
1315390,
},
["[DNT] Mount"] = {
1315404,
},
["[DNT] Sprite - Talk Loop"] = {
1315407,
},
["[DNT] Drained Vessel"] = {
1315415,
},
["Quest Completed (DNT)"] = {
1315418,
},
["Griglia per Fuoco da Campo del Nomade"] = {
1315426,
},
["[DNT] FlySleep"] = {
1315429,
},
["Sopraffazione!"] = {
1315430,
1315431,
1315432,
},
["[DNT] Broken Vessel"] = {
1315434,
},
["[DNT] Dancing Vessel"] = {
1315438,
1315441,
1315454,
1328399,
},
["[DNT] Clone Summoner, Ghostly"] = {
1315442,
},
["Cuscino Rotondo del Nomade"] = {
1315445,
},
["Pergamena dei Vulpera Chiusa"] = {
1315465,
},
["Forgia d'Acciaio del Nomade"] = {
1315468,
},
["[DNT] Bomb Crate Ping"] = {
1315470,
},
["[DNT] Submerge - Emerge Loop"] = {
1315472,
},
["[DNT] Crucible - Void Shrine"] = {
1315477,
1315478,
1315724,
},
["Devastato!"] = {
1315489,
},
["[DNT] Bomb Crate Lit"] = {
1315499,
},
["[DNT] Clear Cosmetic Auras"] = {
1315522,
},
["Spectral Coils"] = {
1315702,
1315705,
1315706,
},
["Potere dell'Anima"] = {
1315556,
},
["[DNT] Crucible - Void Shrine Death"] = {
1315658,
},
["Evocazione: Zah'ran"] = {
1315704,
},
["Prova dell'Anima"] = {
1315721,
},
["Tempo di Recupero della Postazione Destra"] = {
1315743,
},
["Tempo di Recupero della Postazione Sinistra"] = {
1315745,
},
["Bambola di Peluche Adorata"] = {
1315757,
},
["Introduzione Salto del Ragno"] = {
1315842,
},
["[DNT] Gnoll - Kicking Loop"] = {
1315860,
},
["<DNT> 12.0.7 Skip"] = {
1315888,
},
["[DNT] Hidden - Void Shrine"] = {
1315945,
1315951,
1316302,
1316309,
},
["Decreto di Shadra"] = {
1315949,
1316401,
1316411,
1316419,
},
["[DNT] Spawn Visuals - Murloc"] = {
1316060,
},
["Camuffamento da Misha"] = {
1316155,
},
["Camuffamento da Huffer"] = {
1316156,
},
["[DNT] CustomSpell02 Shadow Channel"] = {
1316283,
},
["[DNT] 12.1.5 Labyrinth - Door - Loa Seal - Bear - Error"] = {
1316287,
},
["[DNT] 12.1.5 Labyrinth - Door - Loa Seal - Eagle - Error"] = {
1316292,
},
["[DNT] Drust Monster CustomSpell01"] = {
1316293,
},
["[DNT] 12.1.5 Labyrinth - Door - Loa Seal - Lynx - Error"] = {
1316294,
},
["[DNT] 12.1.5 Labyrinth - Door - Loa Seal - DragonHawk - Error"] = {
1316295,
},
["[DNT] Abandon Vehicle and Teleport (AOC)"] = {
1316301,
},
["[DNT] Hidden Void Shrine"] = {
1316304,
},
["Biblioteca Levitante dei Lich"] = {
1316306,
},
["[DNT] Void Corpse"] = {
1316312,
},
["[DNT] Teleport to Lor'themar"] = {
1316321,
},
["Scaffale Alchemico dei Venthyr"] = {
1316323,
},
["[DNT] Play Drum"] = {
1316326,
},
["[DNT] Gnoll - Work"] = {
1316340,
},
["Aura d'Autorità"] = {
1316390,
},
["Delibera di Shadra"] = {
1316461,
},
["Interaction Test"] = {
1316468,
},
["[DNT] Decomposer Flier Channel"] = {
1316502,
},
["[DNT] Push Candy"] = {
1316525,
},
["[DNT] NAGA SHRINE - ACTIVATED"] = {
1316538,
1316691,
},
["[DNT] OLD GOD SHRINE - ACTIVATED"] = {
1316539,
1325215,
},
["[DNT] Decomposer Flier Self Channel"] = {
1316546,
},
["[DNT] Dream Visuals"] = {
1316593,
},
["[DNT] Summon Mushroom Pad"] = {
1316628,
1316630,
1316684,
},
["[DNT] Storm Channel"] = {
1316629,
1325203,
},
["[DNT] Knock Up"] = {
1316738,
},
["Filamenti della Disfatta"] = {
1316742,
1316747,
1316750,
1316784,
},
["[DNT] Seasworn Ritual"] = {
1316789,
},
["[DNT] 12.1.5 Labyrinth - Door - Final Boss Room - Area Trigger - Error"] = {
1316817,
},
["[DNT] 12.1.5 Labyrinth - Door - Final Boss Room - Area Trigger - Party Memebr - Error"] = {
1316819,
1320830,
},
["Ondata di Convinzione"] = {
1316859,
},
["Teleport (On Leave Combat)"] = {
1316834,
1316835,
},
["[DNT] Kill Credit: Potion"] = {
1316845,
},
["[DNT] Idle Aura"] = {
1316856,
},
["[DNT] Area Trigger Visual Tester"] = {
1316874,
},
["[DNT] Blood Rain"] = {
1316944,
},
["[DNT] AreaTrigger Spell"] = {
1316948,
},
["Apri Sarcofago"] = {
1316958,
1316960,
},
["[DNT] Hidden - Void Shrine - Complete (Void Missiles)"] = {
1316983,
},
["[DNT] Hidden - Void Shrine - Complete"] = {
1316987,
},
["Drust - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1317014,
},
["[DNT] Hidden - Void Shrine - Complete (Ringing Bell)"] = {
1317267,
1317277,
1318157,
1324910,
},
["[DNT] Puck - Dance"] = {
1317312,
1328269,
1329180,
},
["[DNT] Tales of Valor"] = {
1317325,
},
["[DNT] Outfitter Supplies"] = {
1317326,
1327005,
},
["[DNT] Lost Relic"] = {
1317327,
},
["Armamento Venerato dei Loa"] = {
1317339,
1317340,
1317342,
1317343,
1317344,
1317345,
1317346,
1317347,
1317348,
1317349,
1317350,
},
["Tavola da Ricerca dell'Archivista"] = {
1317428,
},
["Frammento dell'Anima Mitico"] = {
1317439,
},
["Lancia dell'Inseguitore"] = {
1317449,
},
["[DNT] Death Checker"] = {
1317585,
},
["Pungicuore"] = {
1317753,
},
["Giustiziere Dispotico"] = {
1317764,
1328137,
},
["[DNT] Shoot Villager"] = {
1317872,
},
["[DNT] Cower"] = {
1317878,
},
["[DNT] Die"] = {
1317886,
},
["[DNT] Guard - Kul Tiran - Male"] = {
1317891,
},
["Mina le Mine"] = {
1317917,
1317928,
1317935,
1317937,
1317939,
},
["[DNT] Crier with Scroll"] = {
1317953,
},
["Sentiero Virtuoso"] = {
1318021,
1320649,
1320881,
1320882,
},
["[DNT] Crusader Kneel"] = {
1318042,
},
["[DNT] Purifier Channel"] = {
1318044,
},
["[DNT] 12.1.5 Labyrinth - Sound Squisher"] = {
1318091,
1318375,
},
["[DNT] Fresh Meat Warning Aura"] = {
1318116,
},
["Grande Bum Bum"] = {
1318122,
},
["[DNT] Void Shrine - On Enter"] = {
1318141,
1318170,
},
["[DNT] Beg - Looping"] = {
1318142,
},
["Canna da Bum"] = {
1318149,
},
["[DNT] Kill Commoner"] = {
1318152,
},
["[DNT] ArtMainLoop"] = {
1318156,
},
["[DNT] SkinningLoop"] = {
1318158,
},
["Furtività Oscura"] = {
1318195,
1318197,
},
["[DNT] 12.1.5 Labyrinth - GENERIC - Rewards - Quest - Chamber Completion Tracker"] = {
1318241,
},
["[DNT] Backup Despawn"] = {
1318266,
},
["[DNT] Backup Despawn Check Aura"] = {
1318267,
},
["[DNT] Fall Damage Preventer"] = {
1318291,
},
["Benedizione della Protezione di Liadrin"] = {
1318298,
},
["[DNT] Gargoyle Loop"] = {
1318354,
},
["[DNT] Ash Vampire Wall Cling"] = {
1318358,
},
["[DNT] March of the Damned"] = {
1318378,
1318387,
},
["[DNT] Jump Charge Backwards - 8y - Ash Vampire 1. Charge"] = {
1318381,
},
["[DND] In Your Neighborhood During Holiday - Hallow's End"] = {
1318383,
},
["[DNT] Jump Charge Backwards - 8y - Ash Vampire 2. Charge Finish"] = {
1318392,
},
["[DNT] Vampire Channel"] = {
1318399,
},
["Creazione Equipaggiamento Fantasma"] = {
1318403,
},
["[DNT] Vampire Hover"] = {
1318405,
},
["Professions Sparks - Zone Aura: Data Cleanup [DNT]"] = {
1318413,
},
["A lui ci penso io leggendario: Kindo'jan"] = {
1318449,
},
["[DNT] Invis Transform + Stun"] = {
1318451,
},
["[DNT] Jump Charge - Forward - Rat Explosion"] = {
1318452,
},
["Arcanista"] = {
1318454,
1331604,
},
["Stilista"] = {
1318455,
1331586,
},
["Ristabilizzazione Esplosiva"] = {
1318473,
},
["[DNT] Giant Bat Eat"] = {
1318510,
},
["[DNT] Broom Deliveries - Customer"] = {
1318515,
},
["[DNT] Ultimate Controller"] = {
1318519,
1318546,
},
["[DNT] Vampire - Hold Skull"] = {
1318536,
},
["[DNT] Combat Controller"] = {
1318551,
},
["Antiquaria"] = {
1318564,
1331608,
},
["Scriba"] = {
1318577,
1331606,
},
["Egida dei Cavalieri del Sangue"] = {
1318606,
},
["Frantumazione Carapace"] = {
1318607,
1318613,
1318618,
},
["Personaggio Morto"] = {
1318717,
},
["[DNT] Start Storyteller Conversation"] = {
1318736,
1318739,
},
["Assalto Poderoso"] = {
1318796,
},
["[DNT] Wave Event - Ping Spawned Creature"] = {
1318809,
},
["Apparizione Personalizzata - Rana"] = {
1318812,
1318845,
},
["Stanza del Tesoro del Labirinto"] = {
1318816,
1318821,
1318830,
1319772,
1319790,
1319880,
1320089,
1320599,
1320600,
1320601,
},
["Professions Sparks - Zone Aura: Delete Spark [DNT]"] = {
1318842,
},
["Apparizione Personalizzata - Ragno"] = {
1318853,
1318854,
},
["[DNT] Conversation: Undead Defeated"] = {
1318862,
},
["Nebbia del Terrore"] = {
1318872,
1318873,
1318874,
1318876,
},
["[DNT] Cosmetic Phase Workers"] = {
1318968,
},
["[DNT] Cosmetic Phase Boss"] = {
1318974,
},
["[DNT] Cancel Cosmetic Worker Aura"] = {
1318988,
},
["[DNT] Ping: Run to Door"] = {
1318997,
},
["Recupero di Sangue"] = {
1319011,
1319015,
1319016,
},
["Hide sword [DNT]"] = {
1319018,
},
["Pepe Spaventapasseri"] = {
1319019,
},
["[DNT] Spider - Spray Web"] = {
1319059,
},
["[DNT] Leaving Neighborhood - Alliance"] = {
1319121,
},
["[DNT] Leaving Neighborhood - Horde"] = {
1319122,
},
["mc Labyrinth ScenarioCleanUp"] = {
1319139,
1319141,
},
["Play RTC [DNT]"] = {
1319186,
},
["Vortice Ronzante"] = {
1319192,
},
["[DNT] OJF - Override Geoset Visibility Test"] = {
1319194,
},
["Porcheria Tossica"] = {
1319270,
},
["Runa Vantus - Kith'ix"] = {
1319284,
1319286,
},
["Artigli dell'Impero"] = {
1319285,
1319287,
},
["[DNT] Ghost Tank Interact"] = {
1319301,
},
["12.1.0 Acquisition Event - Winds of Mysterious Fortune - Daily Login"] = {
1319312,
},
["[DNT] Toad Sleep"] = {
1319372,
},
["[DNT] Negation"] = {
1319546,
},
["[DNT] Botani Nature Channel"] = {
1319556,
},
["[DNT] Fungarian Submerge"] = {
1319559,
},
["[DNT] Fungal Lasher Submerge"] = {
1319564,
},
["Chiave dello Scrigno Ripristinata d'Esempio"] = {
1319581,
},
["[DNT] 12.1.5 Labyrinth - Door - Final Boss Room - Kindo'jan Unlock"] = {
1319738,
},
["Frammenti dell'Anima del Labirinto"] = {
1319741,
},
["[DNT] Mass Death Touch"] = {
1319752,
},
["Segugio da Caccia"] = {
1319857,
},
["[DNT] Tortollan Souvenirs Cleanup"] = {
1319865,
},
["Chiave degli Amani Arcaica"] = {
1319919,
},
["[DNT] Wave Event - Cam Shake"] = {
1319950,
},
["Ritorno a Fossalieve"] = {
1319976,
1327201,
},
["<REUSE>"] = {
1319978,
},
["[DNT] Reverse Blood Beam"] = {
1320118,
},
["[DNT] Channel Storm"] = {
1320165,
},
["[DNT] Story Mode"] = {
1320233,
},
["[DNT] Conversation: Wrong Door"] = {
1320406,
1320435,
},
["[DNT] Credit: Soul Jar Scenario Complete"] = {
1320414,
},
["[DNT] Credit: Soul Jar Boss Scenario Complete"] = {
1320415,
},
["[DNT] Conversation: Disrupt Vilebranch"] = {
1320423,
},
["[DNT] Conversation: Soul Jars"] = {
1320424,
},
["[DNT] Conversation: Soul Jars Complete"] = {
1320427,
},
["[DNT] Ping: Transition to Spawn"] = {
1320442,
},
["Artigiani di Fossalieve"] = {
1320450,
},
["[DNT] Seasworn Lantern"] = {
1320456,
},
["Puntamento Nemici"] = {
1320481,
},
["Morte e Resurrezione"] = {
1320500,
},
["Esperienza e Livelli"] = {
1320502,
},
["[DNT] Ping: Den'zara Warning"] = {
1320506,
},
["[DNT] Conversation: Examine Effigy"] = {
1320507,
},
["[DNT] Move Target"] = {
1320515,
1320516,
1320517,
1320518,
1320519,
1320520,
1320521,
1320522,
1320524,
1320525,
},
["[DNT] Ultimate Cooldown Controller"] = {
1320539,
1320540,
1320542,
},
["Abilità Suprema"] = {
1320712,
},
["Drilling Charge [DNT]"] = {
1320740,
},
["Buono della Tribù Amani"] = {
1320744,
},
["Buono degli Hara'ti"] = {
1320745,
},
["Buono della Corte di Lunargenta"] = {
1320747,
},
["Buono delle Forze di Zul'jarra"] = {
1320749,
},
["[DNT] Prelit Visual"] = {
1320767,
},
["[DNT] Murloc Channel"] = {
1320838,
},
["Ghostly Spawn In [DNT]"] = {
1320841,
},
["Cancel Convo and Exit Scenario [DNT]"] = {
1320964,
},
["Basta Fiocchi"] = {
1320999,
},
["[DNT] Tentacle Face Channel"] = {
1321011,
},
["[DNT] Intro Step 01"] = {
1321012,
},
["[DNT] Intro - Final Wave"] = {
1321015,
},
["[DNT] Faceless One Channel"] = {
1321018,
},
["[DNT] Umbral Champion"] = {
1321028,
},
["[DNT] Area Clear"] = {
1321129,
},
["Generatore"] = {
1321729,
1321793,
1321799,
},
["[DNT] Remove Soulcatcher"] = {
1321736,
},
["[DNT] Shoot"] = {
1321837,
1321839,
1321840,
},
["Mobog Spacca!"] = {
1321842,
1321872,
},
["Pino Roccioso"] = {
1321852,
1321853,
1321856,
},
["Afferramento Albero"] = {
1321858,
1321859,
1321925,
},
["[DNT] Thrall Personal Phase"] = {
1321939,
},
["[DNT] Wicker Man Channel"] = {
1321970,
},
["[DNT] Cancel Aura - Agitated Crystal"] = {
1321975,
},
["Ebrezza di Sangue"] = {
1322042,
},
["[DNT] Bramble Cooldown"] = {
1322048,
},
["[DNT] Swipe Cooldown"] = {
1322098,
},
["[DNT] Exit Labyrinth"] = {
1322117,
},
["[DNT] Head Mason's Tablet"] = {
1322323,
},
["[DNT] Knock Up - Vertical"] = {
1322504,
},
["[DNT] Boss's Intimidation"] = {
1322575,
1322576,
},
["[DNT] Player Checker"] = {
1322647,
},
["[DNT] Vampire Bishop FX"] = {
1322671,
1323037,
},
["[DNT] Drust King Shield"] = {
1322701,
},
["[DNT] Vampire Bishop RP Actions"] = {
1322723,
1322827,
1328737,
},
["[DNT] Summon Li Li"] = {
1322737,
},
["[DNT] Floating Corpse"] = {
1322741,
1322811,
},
["[DNT] Vampire Bishop Progress RP"] = {
1322762,
},
["[DNT] Vampire Bishop Increment RP"] = {
1322763,
},
["Eruzione Maligna"] = {
1322906,
1322910,
},
["[DNT] Nightmare King Shade"] = {
1322920,
},
["Taglio Netto d'Assedio"] = {
1322976,
},
["[DNT] Kneeling Corpse"] = {
1323040,
},
["[DNT] Sound - Test - RTPC - Alternate Power Bar"] = {
1323215,
},
["[DNT] Vampire Bishop Boss Intro"] = {
1323288,
1323317,
1323348,
1330557,
},
["[DNT] Vampire Bishop Boss Ready Channel"] = {
1323403,
},
["[DNT] Suppress Speed Limit"] = {
1323443,
},
["Eco Anemogena"] = {
1323444,
},
["Vincolo Anemogeno"] = {
1323450,
1323453,
1324718,
},
["[DNT] Weather and Screen Effects - Phase 2"] = {
1323531,
},
["[DNT] Clear Fatigue"] = {
1323653,
},
["[DNT] Warlord Idle"] = {
1323681,
},
["[DNT] Antiquarian Spotlight"] = {
1323896,
},
["[DNT] NPC Spotlight"] = {
1323981,
},
["[DNT] Boneguard Idle"] = {
1324052,
},
["[DNT] Reveal Boneguard"] = {
1324057,
1324076,
},
["[DNT] Swamp Beast Dissolve Out"] = {
1324086,
1324089,
},
["[DNT] Reverse Drust Missile"] = {
1324091,
},
["[DNT] Reverse Drust Missiles"] = {
1324132,
},
["[DNT] Boneguard Summons"] = {
1324589,
1324590,
1329122,
},
["12.1.5 Labyrinth - Chamber 2a - Scenario B - Drop Soul Jars - TSH"] = {
1324613,
},
["Exclusion {DNT}"] = {
1324800,
},
["Runa del Potenziamento"] = {
1324888,
},
["Runa della Massa Critica"] = {
1324904,
1325478,
},
["[DNT] Nightmare King Idle"] = {
1325098,
},
["Capitolo di Lidoscuro"] = {
1325157,
},
["[DNT] Cancel Tracker"] = {
1325175,
},
["Racconti del Cantastorie"] = {
1325221,
1325222,
1325223,
1325224,
},
["Capitolo di Cardoverde"] = {
1325242,
},
["Capitolo di Sciagrigia"] = {
1325247,
},
["[DNT] Sound Cast - Sad"] = {
1325303,
},
["Direzioni"] = {
1325378,
1325584,
},
["Scia"] = {
1325430,
1325551,
1325605,
},
["[DNT] Ambiance"] = {
1325437,
1325684,
1325702,
1326200,
1326219,
},
["Ricompensa Piena di Musica"] = {
1325472,
},
["[DNT] Wilds Witch Cosmetic - Crossroads Event - State"] = {
1325581,
},
["[DNT] Wilds Witch Cosmetic - Crossroads Event"] = {
1325591,
},
["Capitolo della Corte della Notte"] = {
1325621,
},
["[DNT] Wilds Witch Cosmetic - Crossroads Event - Appear"] = {
1325640,
},
["[DNT] Woods Witch Cosmetic - Crossroads Event - State"] = {
1325649,
},
["[DNT] Woods Witch Cosmetic - Crossroads Event - Appear"] = {
1325652,
},
["[DNT] Woods Witch Wisp - State"] = {
1325657,
},
["[DNT] Wilds  Witch Wisp - State"] = {
1325660,
},
["[DNT] Evening"] = {
1325694,
},
["Caduta Neve"] = {
1325695,
},
["[DND] Parachute Delay"] = {
1325698,
},
["[DNT] Unnerving Fixation"] = {
1325706,
},
["Dono della Brigata"] = {
1325741,
},
["[DNT] Sound Cast - Thinking"] = {
1325778,
},
["[DNT] Sound Cast - Tired"] = {
1325780,
},
["[DNT] Wave Spawner Sounds"] = {
1325796,
},
["[DNT] Convert Bound Silver"] = {
1326133,
},
["Pozione della Barriera"] = {
1326211,
1331901,
},
["[DNT] Woods Witch - Arena FX"] = {
1326246,
1326254,
},
["[DNT] Woods Witch - Spotlight - Disable Aura"] = {
1326255,
},
["[DNT] Sound Cast - Annoyed"] = {
1326352,
},
["[DNT] Sound Cast - Giggle"] = {
1326353,
},
["[DNT] Nightmare Despawn"] = {
1326489,
1326491,
},
["[DNT] Dream Spawn"] = {
1326496,
},
["[DNT] Wilds Witch - Fake Boss Disappear"] = {
1326500,
},
["[DNT]A Slightly Damp Gift"] = {
1326518,
},
["[DNT] Wisp Aura"] = {
1326542,
},
["[DNT] Cosmetic Crow Circle"] = {
1326558,
},
["[DNT] Sound Cast - Confused"] = {
1326580,
},
["[DNT] Ducats"] = {
1326592,
1328687,
},
["[DNT] Wilds Witch - Spawn"] = {
1326631,
1326913,
1326920,
},
["[DNT] Recovered Stolen Present - Canceled"] = {
1326759,
},
["[DNT] Wilds Witch - Crow Circle"] = {
1326855,
1327607,
},
["[DNT] Rifle Visual"] = {
1326873,
},
["[DNT] Open Chest"] = {
1326932,
},
["[DNT] Channel Ducats"] = {
1326935,
},
["[DNT] Ducat Missile"] = {
1326936,
},
["[DNT] Channel Silver"] = {
1326937,
},
["[DNT] Silver Missile"] = {
1326938,
},
["[DNT] Supply Missile"] = {
1326940,
1327215,
},
["[DNT] Supply Object"] = {
1326941,
},
["[DNT] Tale Object"] = {
1326943,
},
["[DNT] Tale Missile"] = {
1326944,
1327214,
},
["[DNT] Relic Object"] = {
1326945,
},
["[DNT] Relic Missile"] = {
1326946,
1327218,
},
["[DNT] Player Create"] = {
1326948,
1326949,
1326950,
},
["[DNT] Scribe Currency"] = {
1327150,
},
["[DNT] Murder in a Row"] = {
1327151,
},
["[DNT] Antiquarian Currency"] = {
1327152,
},
["[DNT] Hide Object"] = {
1327293,
},
["Destino di Fossalieve"] = {
1327486,
},
["[DNT] Teleport Finish"] = {
1327643,
},
["[DNT] Ignored By Targeting"] = {
1328378,
},
["[DND] Music"] = {
1328409,
1328410,
1328415,
1328416,
1328425,
},
["[DNT] Crusader Boss Entrance FX"] = {
1328690,
},
["[DNT] Vampire Missile"] = {
1328743,
1330561,
},
["Miscuglio Torbido"] = {
1328985,
1332154,
1332166,
1332167,
},
["[DNT] Boneguard Spotlight"] = {
1329138,
},
["Raccolta Antro Vilanima"] = {
1329320,
},
["[DNT] Level Up - Player Choice - Spell Visual"] = {
1329428,
},
["Paura dei Ragni"] = {
1329771,
},
["Paura dei Denti Caduti"] = {
1329773,
},
["(PH) Template Maw Power"] = {
1330014,
},
["Fiasche Caricate"] = {
1330028,
},
["Mistura Fortificante"] = {
1330031,
},
["[DNT] Start Combat Music"] = {
1330088,
},
["[DNT] End Combat Music"] = {
1330089,
},
["Tracciatore di Pozioni"] = {
1330107,
},
["Difesa Motivante"] = {
1330134,
1330136,
},
["[DNT] Guarding Tree Tutorial - Dropped Present"] = {
1330877,
},
["[DNT] Bird Taxi"] = {
1330910,
1330915,
},
["[DNT] Asked How to Help"] = {
1330978,
},
["Focus Vampirico"] = {
1331078,
},
["Castigo Vampirico"] = {
1331080,
},
["Esecuzione di \"Suona Tutt'e Due\""] = {
1331085,
},
["Sangue Torrenziale"] = {
1331263,
1331266,
1331274,
},
["[DNT] Delayed Aura Cancel"] = {
1331281,
},
["Nebbia dei Silfi"] = {
1331313,
1331342,
1331371,
1331372,
},
["Libagioni dei Silfi"] = {
1331344,
},
["Portale per Z5"] = {
1331355,
},
["Protezione dei Silfi"] = {
1331361,
},
["Nebbia Dilagante"] = {
1331432,
},
["Perso nella Nebbia"] = {
1331468,
1331470,
},
["Vitalità Spettrale"] = {
1331589,
},
["Globo del Focus"] = {
1331600,
1331603,
},
["[DNT] Heart Beat Controller Aura"] = {
1331614,
},
["[DNT] Portal Controller - Selected Portals - Save as Points"] = {
1331626,
},
["Focus Spettrale"] = {
1331714,
},
["Contusione Frenetica"] = {
1331731,
1331732,
},
["Potenziale Sbloccato"] = {
1331772,
1333366,
},
["[DNT] Event Tutorial Black Out"] = {
1331784,
},
["Tremori del Terrore"] = {
1331800,
1331802,
},
["[DNT] Sheathe"] = {
1332074,
1332075,
},
["[DNT] Cancel Tutorial Spell Highlights - Attacks"] = {
1332173,
},
["[DNT] Spell Tutorial Highlight Aura"] = {
1332177,
1332178,
1332181,
1332182,
1332183,
1332184,
1332217,
1332220,
1332221,
1332228,
1332230,
1332231,
},
["[DNT] Tutorial Highlight Spells - Basic Attacks"] = {
1332185,
},
["[DNT] Tutorial Highlight Spells - Spell 04"] = {
1332214,
},
["[DNT] Tutorial Highlight Spells - Spell 07"] = {
1332227,
},
["Gather Souls"] = {
1332607,
},
["[DNT] Beckon Periodic"] = {
1333093,
},
["Glass Cannon"] = {
1333209,
},
["Quickening Pulse"] = {
1333213,
1333217,
},
["Riposte"] = {
1333221,
1333222,
1333224,
},
["[DNT] The Heart - Supressed Aura"] = {
1333315,
},
["Comunione con l'Anima del Mondo"] = {
1302254,
},
["Lampo dell'Anima del Mondo"] = {
1302263,
},
["Collect Full_Layout_Rugged_Prn room"] = {
1294676,
},
["Collect Full_Layout_Prefab_S room"] = {
1294710,
},
["Evocazione: Runa del Potenziamento Consacrata alle Maree"] = {
1295330,
},
["[DND] Conjure Tidesworn Augment Rune"] = {
1295341,
},
["Buco nel Ghiaccio"] = {
1294446,
},
["Pesca nel Buco nel Ghiaccio"] = {
1294463,
},
["[DNT] Shen'dorei Windwell"] = {
1313400,
},
["Coperto di Budella"] = {
1315935,
},
["Nutrito Bene"] = {
1320490,
1320491,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
