local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "itIT" then return end

local spells = {
["Al Forte di Tyr"] = {
419937,
},
["[DNT] Despawn Boulders"] = {
419939,
},
["Qua!"] = {
419940,
420409,
424323,
1257209,
},
["Taglio Alato"] = {
419952,
},
["Lettura Tomo"] = {
419955,
},
["Smistamento Libri"] = {
419958,
419961,
419963,
419968,
},
["Idrocannone"] = {
419960,
419962,
419964,
419976,
1257190,
1257191,
1257193,
1257195,
},
["Frozen [DNT]"] = {
419965,
},
["Tiro Infuso: Bronzo"] = {
419966,
},
["Piazzamento Tomo"] = {
419967,
},
["Fucile a Pompa"] = {
419977,
},
["Carico di Rifornimenti"] = {
419981,
419987,
419990,
420011,
420012,
420111,
1256643,
1256644,
1256645,
1256646,
1256647,
1256671,
},
["Discobomba"] = {
419992,
419995,
419996,
1256658,
1256660,
1256661,
},
["Mucosità"] = {
420001,
},
["Depredatrice Rinnegata"] = {
420008,
1256544,
},
["Scintille Corrompenti"] = {
420009,
420136,
},
["Kill Credit for Optional Item Use [DNT] - UNUSED"] = {
420014,
},
["Goccio Rinfrescante"] = {
420017,
420018,
1256656,
1256657,
},
["[DNT] Time Rifts Complete Cooldown Aura"] = {
420021,
},
["Razzo Quadruplo"] = {
420022,
420023,
420024,
420025,
1256651,
1256652,
1256653,
1256654,
},
["Ho un Secchio"] = {
420026,
},
["[DNT] Begin Scenario"] = {
420031,
},
["Colpo di Banana"] = {
420033,
},
["Divoramento Piccoli"] = {
420035,
420060,
},
["Equipaggiamento Fyr'alath"] = {
420036,
},
["Taglio Silvano"] = {
420038,
},
["Furia del Quacken"] = {
420039,
420093,
420109,
420112,
1257207,
1257212,
1257334,
1257335,
},
["Fragranze delle Spore"] = {
420046,
},
["Unguento Cenariano"] = {
420050,
},
["Tiro Echeggiato"] = {
420055,
},
["Sanità Mentale Declinante"] = {
420059,
},
["Checkpoint 1 Aura [DNT]"] = {
420076,
},
["Medaglia della Conquista"] = {
420078,
432160,
455075,
471864,
471865,
1263647,
1317434,
},
["Gonfio di Sangue"] = {
420079,
},
["Checkpoint 2 Aura [DNT]"] = {
420080,
},
["Checkpoint 3 Aura [DNT]"] = {
420081,
},
["Checkpoint 4 Aura [DNT]"] = {
420082,
},
["Bocciolo Sfarfallante"] = {
420085,
},
["Congelamondi Azzurro"] = {
420097,
},
["Ricerca Temporale di Sé"] = {
420098,
},
["Sogno a Metà"] = {
420105,
},
["Dominazione Sussurrante"] = {
420110,
},
["Lancio Vestiti!"] = {
420116,
420172,
420173,
420174,
},
["Diffusione Conoscenza"] = {
420118,
420325,
420327,
},
["Ri-muco"] = {
420121,
420175,
1256178,
1256179,
},
["[DNT] Chest Cosmetic"] = {
420126,
},
["[DNT]Ping Vyranoth to leave Defector Camp"] = {
420127,
},
["Impacchettamento Pranzi"] = {
420132,
},
["Innaffiatura Pianta"] = {
420134,
420151,
420153,
469643,
},
["Consegna Pranzo"] = {
420135,
420140,
435801,
},
["Una Semplice Roccia"] = {
420137,
},
["Consegna Pranzo!"] = {
420139,
420272,
},
["Rocce d'Importanza Archeologica"] = {
420143,
},
["Eruzione Spinosa"] = {
420147,
420148,
420154,
1256772,
1256773,
1256775,
},
["Talento per la Moda"] = {
420150,
},
["Frammenti Raccolti"] = {
420155,
},
["DNT]Remove Override Spel Aura Barrier"] = {
420156,
},
["Inseguitore Trasformazione"] = {
420160,
1261167,
},
["[DNT]Vapor Lord Power Bar"] = {
420161,
},
["Lama Mareale"] = {
420162,
},
["Ondata Crescente"] = {
420163,
420165,
420270,
},
["Fiorellino"] = {
420164,
1256770,
},
["Energizzazione di Glorp"] = {
420166,
},
["Throw Rock [DNT]"] = {
420168,
},
["Tempesta di Neve Furiosa"] = {
420169,
},
["Calma Gelida"] = {
420170,
},
["Mucopsia"] = {
420176,
1256193,
},
["[DNT] Sputaproiettili di Flynn"] = {
420178,
},
["Invenzione Instabile"] = {
420185,
420186,
420191,
},
["Parassitoide"] = {
420188,
420190,
},
["Anomalia Eruttiva"] = {
420189,
},
["Ostile"] = {
420193,
},
["[DNT] Hallowed Darkness Cosmetic"] = {
420194,
},
["[DNT] Despawn"] = {
420199,
454196,
1216640,
1224565,
1259807,
1267042,
},
["[DNT] Spawn Script"] = {
420200,
},
["Emergenza Parassitoide"] = {
420201,
},
["Tocco Anomalo"] = {
420202,
},
["Evocazione: Conto alla Rovescia"] = {
420204,
},
["[DNT] Secrets - Toast - Found Clue"] = {
420213,
},
["[DNT] Hallow - Phase Check - Foci One"] = {
420214,
},
["[DNT] Secret Complete"] = {
420215,
470796,
471715,
},
["Contraccolpo dell'Oscurità"] = {
420229,
},
["Frammenti di Stella"] = {
420241,
422503,
424945,
1240204,
},
["Eruzione d'Ombrofuoco"] = {
420242,
420244,
420245,
429866,
},
["Candela"] = {
420243,
420246,
420408,
426082,
426824,
428620,
428626,
431086,
431090,
431094,
431096,
431097,
431098,
431108,
431110,
431219,
431221,
431223,
431225,
431227,
431229,
431231,
431233,
},
["Mietitura di Grida"] = {
420251,
},
["Pranzo"] = {
420255,
},
["Pranzo Finito"] = {
420261,
},
["Scodelle Vuote"] = {
420264,
},
["Throw Food [DNT]"] = {
420265,
420278,
},
["Incubazione Innaturale"] = {
420267,
420279,
420336,
420569,
},
["Consegna Scodella Vuota"] = {
420268,
424547,
},
["Tyr Ripristinato"] = {
420269,
},
["[TAC]"] = {
420271,
},
["[DNT] Cancel Auras/Summons"] = {
420273,
},
["Passiva dello Sciamano"] = {
420276,
},
["[DNT] Bee Haw"] = {
420280,
420909,
},
["In Sella a Rovofrusta"] = {
420288,
420294,
},
["Fendente Statico"] = {
420289,
},
["Folate Taglienti"] = {
420292,
420293,
},
["[DNT] Otter Familiar - Split Up"] = {
420302,
420303,
420304,
},
["Conversation Arrival Delay [DNT]"] = {
420317,
},
["Push conversation [DNT]"] = {
420318,
430690,
1256796,
1262275,
1262276,
1284611,
1284612,
},
["[DNT] Hallow - Phase Check - Foci Three"] = {
420319,
},
["Diffusione Fertilizzante"] = {
420324,
420328,
},
["Braci Gocciolanti"] = {
420326,
420331,
420332,
420339,
},
["[DNT] Plant Jokes - Set 1 - Random"] = {
420333,
},
["Riapparizione Periodica Nemico"] = {
420338,
},
["[DNT] Tossing pineshrew"] = {
420341,
},
["Specchio dell'Umiltà"] = {
420343,
},
["[DNT] Summon Pineshrew"] = {
420344,
},
["[DNT] Kill Credit Impact"] = {
420345,
},
["Spirito dei Barbabronzea"] = {
420349,
},
["[DNT] Kill Cultist"] = {
420354,
},
["Alaroccia Rovente"] = {
420356,
},
["Paramenti della Rinascita di Grigiomanto"] = {
420359,
},
["Benedizioni della Rinascita di Grigiomanto"] = {
420361,
},
["Esoscheletro Interconnesso di Saronite"] = {
420362,
},
["[DNT] Summon Daughter"] = {
420364,
420523,
},
["Armamenti Interconnessi di Saronite"] = {
420365,
},
["Fiamme del Blasfemo di Nathreza"] = {
420366,
},
["Lame del Blasfemo di Nathreza"] = {
420367,
},
["Vesti del Guardiano Posseduto"] = {
420368,
},
["Arsenale del Guardiano Posseduto"] = {
420369,
},
["Gioielli della Chiamata Irresistibile"] = {
420370,
},
["Strumenti della Chiamata Irresistibile"] = {
420371,
},
["Trofei del Campione Selvaggio"] = {
420372,
},
["Aggressione del Campione Selvaggio"] = {
420373,
},
["Requisizione Corrosiva"] = {
420374,
420376,
421361,
},
["Blackened Bulb Visual"] = {
420375,
},
["Raffica di Ghiande"] = {
420377,
420382,
420446,
},
["Placeholder Advert"] = {
420383,
},
["[DNT] Hide World Effect"] = {
420384,
},
["[DNT] Summon Timeway Bunny"] = {
420386,
},
["[DNT] Timeway Bunny Time Tracker"] = {
420387,
},
["Palla di Ghiaccio"] = {
420388,
420390,
420392,
420393,
420414,
420423,
},
["Raging Inferno Max A FX Test"] = {
420394,
},
["Max A FX Test Raging Inferno Radial"] = {
420395,
},
["[DNT] Spreading Knowledge - Cancel"] = {
420396,
420400,
},
["[FTE]"] = {
420402,
},
["Marciume Concentrato"] = {
420403,
},
["Max A Fx Test Raging Inferno Area Trigger No Decal"] = {
420404,
},
["Schianto di Codarsa"] = {
420410,
420411,
420412,
420415,
420421,
420424,
420425,
421356,
421359,
421684,
428137,
428142,
},
["Max A Fx Test Raging Inferno Halp"] = {
420416,
},
["Pietra del Ritorno Terrigena dell'Abitante del Profondo"] = {
420418,
},
["Fendente di Nubi"] = {
420419,
},
["Max A Shader Test Spell - Shader"] = {
420427,
},
["Ombra Manifesta"] = {
420428,
420430,
420478,
420480,
420485,
420487,
},
["Betullus"] = {
420441,
426403,
},
["Vortice Glaciale"] = {
420442,
420444,
},
["[DNT] 10.2.0 Mount Unlock - Stage 1 -> Stage 2 Tracking Quest Timer (SMART)"] = {
420447,
},
["Pavimento Corrompente"] = {
420457,
},
["Scheggia di Ghiaccio Cadente"] = {
420468,
},
["Frantumazione di Rovi"] = {
420475,
420827,
422347,
422367,
422369,
},
["Maledizione Indicibile"] = {
420488,
},
["Fessura Immersiva"] = {
420490,
},
["10.2.0 Mount Unlock - Dewy Sapling Cosmetic - Stage 3+"] = {
420491,
},
["Sigillo Distorto"] = {
420492,
},
["Apparizione Spietato"] = {
420494,
},
["Difesa dei Druidi"] = {
420496,
},
["Urto Antico"] = {
420500,
},
["Fiamme Aggroviglianti"] = {
420501,
},
["Area Trigger Visual [DNT]"] = {
420505,
453107,
},
["Fiammata Vibrante"] = {
420509,
420528,
420533,
459937,
459938,
},
["In Verde"] = {
420511,
},
["Runa Aspirante"] = {
420512,
420514,
},
["Difesa dell'Antico"] = {
420513,
},
["[DNT]Cancel Going Green"] = {
420515,
},
["Attacker Ping [DNT]"] = {
420516,
},
["Segnale Attaccante Terreno di Scontro"] = {
420519,
442634,
467623,
1227591,
},
["Vessillo del Magistro da Battaglia"] = {
420520,
},
["Incantamento del Magistro da Battaglia"] = {
420521,
},
["[DNT] Maintain Summon Daughter"] = {
420522,
423542,
},
["Frusta Fidata"] = {
420530,
421285,
433627,
450443,
},
["Attacco di Torciradice"] = {
420534,
},
["Incarnazione: Lunagufo"] = {
420540,
422080,
},
["Inseguimento Bruciante"] = {
420544,
420545,
420546,
420548,
420549,
424353,
},
["Potere Crescente del Sogno"] = {
420553,
},
["Attacco di Canto Grigio"] = {
420559,
},
["Attacco di Ramo Anziano"] = {
420560,
},
["[DNT] Override Button"] = {
420562,
431694,
433685,
436795,
454571,
455217,
455372,
1235488,
1240538,
},
["[DNT] Collect Essence"] = {
420565,
},
["[DNT] Give 100 Stacks"] = {
420566,
},
["[DNT] Growth Beam on Soil"] = {
420567,
},
["[DNT] Shield Break"] = {
420568,
},
["Energizzazione di Ja'serah"] = {
420573,
},
["Energia Iniziale di Ja'serah"] = {
420574,
461582,
},
["Totem Druidico"] = {
420578,
},
["Scudo Perfetto"] = {
420579,
459279,
},
["Coltivazione della Rovina"] = {
420580,
421013,
421090,
421421,
422366,
422370,
426623,
426652,
427005,
},
["Aspirazione Veleno"] = {
420581,
},
["[DNT] 10.2.0 Mount Unlock - Druidic Totem - Create Area Trigger"] = {
420582,
},
["Bottiglia Fulminante"] = {
420585,
459274,
},
["Aura Fulminante"] = {
420586,
},
["Bersaglio del Totem Druidico"] = {
420587,
},
["Missile di Prosciugamento del Totem Druidico"] = {
420591,
424761,
},
["Scaglie dell'Incettatore d'Argento"] = {
420596,
},
["Tesoro dell'Incettatore d'Argento"] = {
420597,
},
["Mimetizzazione del Lottatore Cornolesto"] = {
420598,
},
["Preferenza del Lottatore Cornolesto"] = {
420599,
},
["Imminenza dell'Esecutore di Krag'wa"] = {
420600,
},
["Attrezzi dell'Esecutore di Krag'wa"] = {
420601,
},
["[DNT] Druid Totem Energy Release - COSMETIC"] = {
420607,
},
["Morso Vilinfuso"] = {
420613,
},
["[DNT] Druid Totem Energy Release 1. Periodic Trigger"] = {
420614,
},
["Cecità Entropica"] = {
420615,
},
["Salva Purificante"] = {
420616,
421380,
433620,
434854,
434855,
452552,
452566,
457730,
},
["Trascinamento di Smeraldo"] = {
420617,
425413,
},
["[DNT] 10.2.0 Mount Unlock - Q3 Complete - Play Scene"] = {
420621,
},
["[DNT] 10.2.0 Mount Unlock - Q3 Complete - Scene Complete (SMART)"] = {
420622,
},
["Caricascaglia"] = {
420624,
},
["Menu Raro K"] = {
420627,
},
["Menu Epico K"] = {
420628,
},
["Menu Comune K"] = {
420629,
},
["Ripulitura K"] = {
420631,
432379,
},
["[DNT] Time Rift Boss Kill Credit to Taplist"] = {
420632,
420635,
},
["[DNT] Time Rift Boss Kill Credit Cast Self"] = {
420633,
420634,
420636,
420637,
420638,
420639,
420640,
},
["Rimozione Occultamento L"] = {
420641,
},
["Salvataggio L"] = {
420642,
},
["Salvataggio K"] = {
420643,
},
["Firehawk Breath [DNT]"] = {
420647,
},
["Impostazione Appunti di Eadward"] = {
420649,
},
["Pozione del Ladro"] = {
420653,
},
["[DNT]  Prologue Skip Prompt"] = {
420654,
420655,
},
["Trigger Treasure check"] = {
420658,
},
["Muffe Cupe"] = {
420659,
420665,
420676,
420677,
420918,
420919,
420949,
422119,
426011,
},
["Bocciolo Nocivo"] = {
420671,
420701,
420713,
420714,
420715,
420722,
422130,
426402,
429119,
},
["Continuum"] = {
420672,
420846,
420849,
421430,
421431,
421473,
422413,
423375,
423670,
425337,
428465,
428786,
428929,
428936,
},
["Venti di Tornado"] = {
420679,
420680,
},
["Boccioli Nocivi"] = {
420690,
},
["Cera Fusa"] = {
420691,
420959,
420963,
421067,
},
["Lancio del Piccone"] = {
420695,
421037,
421042,
421043,
421046,
},
["Lancio Fiammoscura"] = {
420696,
421145,
421146,
421250,
453278,
},
["Entromorfosi"] = {
420698,
},
["10.2.0 Mount Unlock - Dewy Sapling Cosmetic - Stage 2"] = {
420699,
},
["Risonanza Entropica"] = {
420700,
},
["Abbandono delle Scorribande"] = {
420703,
420706,
},
["[DNT] 10.2.0 Mount Unlock - Q2 - Fertilizer Complete Credit"] = {
420704,
},
["[DNT] Conversation: Cancel All"] = {
420705,
},
["[DNT] 10.2.0 Mount Unlock - Stage 2 -> Stage 3 Tracking Quest Timer (SMART)"] = {
420707,
},
["Fiamme Solari"] = {
420712,
422693,
},
["[DNT] 10.2.0 Mount Unlock - Stage 3->4 Tracking Quest Timer"] = {
420717,
},
["[DNT] 10.2.0 Mount Unlock - Q3 Scene Watch Complete"] = {
420720,
},
["[DNT] Teleport Near Horseman"] = {
420723,
420730,
},
["Fuoco per l'Ombra, Ombra per il Fuoco"] = {
420724,
},
["Lancia degli Sporoidi"] = {
420727,
422631,
},
["Fiamme Tisiche"] = {
420731,
463503,
463504,
},
["Pira Insaziabile"] = {
420734,
},
["[DNT] Teleport Near Suzannah"] = {
420735,
420736,
},
["Silfidi del Fuoco"] = {
420737,
},
["[DNT] Thomas Spawn-In Visual"] = {
420741,
},
["Summon Shandris"] = {
420747,
420748,
},
["[DNT] Summon Pet"] = {
420756,
427049,
427164,
427166,
},
["Ripulitura L"] = {
420757,
432381,
},
["Burraschio"] = {
420759,
},
["Polline del Curasogni"] = {
420762,
},
["Menu Comune L"] = {
420763,
},
["Menu Epico L"] = {
420764,
},
["Menu Raro L"] = {
420765,
},
["Richiamo Sporofago"] = {
420777,
420778,
},
["Ingresso delle Scorribande"] = {
420779,
},
["Arrivo nelle Scorribande"] = {
420780,
420786,
},
["Tempesta di Magma"] = {
420782,
420788,
420789,
421754,
421757,
421759,
},
["Lancio Colpo"] = {
420797,
},
["Scenario Ready Prompt (DNT)"] = {
420800,
420801,
},
["Delves Arrival Debug"] = {
420809,
},
["Riottenimento Potenza"] = {
420812,
},
["Furia dei Kaldorei"] = {
420817,
},
["Influenza di Alamorte"] = {
420821,
},
["Finestra di Costruzione: Impostazione Appunti di Eadward"] = {
420824,
},
["Alleati Sciamanti"] = {
420826,
420837,
420838,
420842,
420852,
},
["Pugno di Legno"] = {
420828,
424937,
},
["Spirale di Fiamme"] = {
420833,
421207,
421228,
421264,
421269,
421284,
421286,
421441,
421443,
422105,
423148,
424342,
424361,
424362,
424363,
424364,
},
["Trance Onirica"] = {
420834,
},
["[DNT] Push Ash's Recipe Book to Player"] = {
420835,
},
["Change Creature Display [DNT]"] = {
420839,
466139,
},
["Apparizione del Drago della Fiera"] = {
420841,
},
["[DNT] Despawn Events"] = {
420844,
},
["Sfasamento nell'Immanifesto"] = {
420847,
433486,
447478,
447485,
447545,
456836,
},
["Richiamo Sognagufo"] = {
420851,
},
["Giavellotto Velenoso"] = {
420856,
420857,
420858,
420859,
},
["Richiamo di Alexstrasza"] = {
420864,
},
["Extra Action Button [DNT]"] = {
420865,
438579,
468747,
1246108,
1264206,
1265525,
1266484,
1279229,
1286481,
},
["Alexstrasza Dragon Breath [DNT]"] = {
420869,
},
["Play Scene FBB [DNT]"] = {
420870,
},
["Cleanup After Cutscene FBB [DNT]"] = {
420871,
},
["Tremolio del Treant"] = {
420874,
},
["Summon Lilian"] = {
420880,
420887,
421845,
421846,
},
["Urto Vulcanico"] = {
420881,
420888,
},
["Colpo d'Intontimento"] = {
420895,
},
["[DNT] Hide Suzannah and Thomas"] = {
420897,
},
["[DNT] Whelp Racing Tracking Aura"] = {
420905,
},
["Pioggia Viridiana"] = {
420907,
420908,
420911,
422597,
},
["[DNT] Hold Your Horses"] = {
420916,
},
["Sfogo Polverizzante"] = {
420921,
420925,
420942,
420945,
422570,
422581,
422752,
},
["Radici Striscianti"] = {
420923,
420924,
},
["[DNT] Prevent Soulstone Interaction"] = {
420927,
420928,
},
["Inondazione delle Terre del Fuoco"] = {
420929,
420930,
420933,
420934,
420952,
421047,
421049,
421142,
422096,
},
["Pezzo di Cera"] = {
420932,
},
["[DNT] Nymue Effects"] = {
420936,
},
["Raffica Implacabile"] = {
420937,
421016,
421018,
421189,
421190,
},
["[DNT] Cancel Summon Daughter"] = {
420943,
423541,
},
["Crescita Impetuosa"] = {
420971,
420977,
423858,
424481,
424598,
425357,
429829,
429891,
429981,
429983,
430099,
430102,
430284,
},
["[DNT] Spawn Fearful Shade"] = {
420972,
420973,
},
["[DNT] Hallow - Phase Check - Fearful Crusader"] = {
420974,
},
["[DNT] Wisp Visibility"] = {
420980,
},
["In Tunnel [DNT]"] = {
420981,
},
["[DNT] Spawn Deception Shade"] = {
420982,
420983,
},
["[DNT] Hallow - Phase Check - Dathrohan"] = {
420984,
},
["[DNT] Spawn Guilt Shade"] = {
420985,
420987,
},
["[DNT] Hallow - Phase Check - Suzannah"] = {
420986,
},
["[DNT] 10.2 Legendary - Push Quest Starter"] = {
420991,
},
["[DNT] Summon Snaggle 1"] = {
420992,
},
["Ping Bunny [DNT]"] = {
420995,
422399,
424386,
},
["Finestra di Costruzione: Continuo degli Appunti di Eadward"] = {
420996,
420997,
421034,
421362,
421363,
421422,
421709,
},
["Exit Scenario [DNT]"] = {
420999,
427334,
},
["Flames [DNT]"] = {
421000,
421002,
421004,
},
["Flag Breadcrumb [DNT]"] = {
421003,
},
["Eccesso Irascibile"] = {
421006,
421015,
421017,
421052,
421055,
421059,
421061,
421902,
},
["Depotenziato"] = {
421009,
1228290,
},
["Artigli Agonizzanti"] = {
421020,
421021,
421022,
},
["[DNT] Smoldering Bulb Cosmetic Visual"] = {
421025,
},
["Spinta Secchio"] = {
421028,
},
["Canto del Drago"] = {
421029,
421031,
421236,
421252,
421261,
423036,
426956,
427097,
427098,
},
["Finale Accattivante"] = {
421032,
423488,
},
["Secchio Pieno"] = {
421033,
},
["Canalizzazione Raggio della Natura"] = {
421035,
},
["[DNT] Fill the Bucket - Aura"] = {
421036,
},
["Bruciato dalla Brace"] = {
421038,
425002,
},
["Schegge di Carbone"] = {
421045,
421064,
421350,
421427,
425957,
426287,
},
["[DNT] Summon Podling"] = {
421056,
},
["BCT Fire [DNT]"] = {
421066,
},
["Lame Kaldorei della Tradizione"] = {
421070,
},
["Channeling Fire From [DNT]"] = {
421073,
},
["[DNT] Kill Credit: Alexstrasza Nozdormu and Tyr"] = {
421074,
},
["[DNT] Summon Snaggle 2"] = {
421075,
},
["[DNT] Summon Snaggle 3"] = {
421076,
},
["[DNT] Dryad Daughter Spawn"] = {
421077,
},
["Inferno Ribollente"] = {
421082,
},
["[DNT] Picked"] = {
421083,
421086,
421087,
},
["Evocazione: Disco dei Titani"] = {
421085,
421101,
},
["[DNT] Kill Credit: Depart for HQ"] = {
421102,
},
["[DNT] 10.2.0 Mount Unlock - Q3 - Scene Watch Phasing 1. Cover/Delay Spell"] = {
421103,
},
["Drew Test Trigger"] = {
421105,
421106,
},
["Recupero del Manufatto degli Eredar"] = {
421107,
},
["[DNT] Kill Credit: Speak to Tyr"] = {
421111,
421313,
},
["Ping Elemental for VO [DNT]"] = {
421112,
},
["[DNT] Depart Tyrhold"] = {
421123,
},
["Contributo I"] = {
421124,
421125,
421126,
},
["Figurine Color (DNT)"] = {
421128,
},
["Contributo J"] = {
421129,
421130,
421132,
},
["[DNT] Channeling"] = {
421131,
421143,
421171,
},
["Attivazione (Attacco)"] = {
421133,
},
["[DND] Proc (Kill)"] = {
421134,
},
["[DND] Transmurked"] = {
421135,
},
["[DND] Proc Kill VFX"] = {
421137,
},
["Contributo K"] = {
421139,
421144,
421157,
},
["Pietra del Ritorno di Medivh"] = {
421147,
},
["Contributo L"] = {
421150,
421151,
421154,
},
["Murlocchizzazione"] = {
421158,
425176,
},
["[DNT] Kill Credit: Speak to Travard"] = {
421160,
},
["[DND] Face 01"] = {
421161,
},
["[DND] Face 02"] = {
421165,
},
["[DND] Eye 01"] = {
421167,
},
["Menu Raro M"] = {
421168,
},
["Menu Epico M"] = {
421169,
},
["Menu Comune M"] = {
421170,
},
["[DND] Eye 02"] = {
421172,
},
["[DND] Head 01"] = {
421174,
},
["Papavero Bolla In Fiore"] = {
421176,
},
["[DND] Accessory Selector"] = {
421178,
},
["Periodo di Secca"] = {
421182,
},
["Ripulitura M"] = {
421186,
432382,
},
["Salvataggio M"] = {
421187,
},
["Rimozione Occultamento M"] = {
421193,
},
["Contributo M"] = {
421194,
421195,
421198,
},
["[DND] Head 02"] = {
421196,
},
["[DND] Head 03"] = {
421199,
},
["[DND] Head 04"] = {
421200,
},
["[DND] Head 05"] = {
421201,
},
["[DND] Head 06"] = {
421202,
},
["[DND] Head 07"] = {
421203,
},
["[DNT] Fireball Cosmetic Aura"] = {
421204,
},
["[DNT] Firestorm Cosmetic Aura"] = {
421206,
},
["[DND] Head 08"] = {
421208,
},
["[DND] Head 09"] = {
421209,
},
["[DNT] Surging Bloom"] = {
421210,
},
["[DND] Head 10"] = {
421211,
},
["[DND] Head 11"] = {
421212,
},
["[DND] Head 12"] = {
421214,
},
["[DND] Head 13"] = {
421215,
},
["[DNT] Summon Clone"] = {
421217,
427302,
429720,
448595,
},
["[DNT] RC Mirror"] = {
421219,
427308,
429719,
448596,
1243498,
},
["Backup Krokuun Teleport [DNT]"] = {
421220,
},
["[DNT] Bubble Target Aura"] = {
421222,
},
["Fiery Ancient - Test Create Root"] = {
421223,
},
["Altofiore In Fiore"] = {
421224,
},
["Tracciamento Percorso"] = {
421225,
},
["Sassifraga In Fiore"] = {
421226,
},
["Scorzatorta In Fiore"] = {
421227,
},
["Anello da Corsa"] = {
421230,
},
["Valunei Letter Quest Push [DNT]"] = {
421231,
},
["[DNT] Carpe Diem Complete Cancel Aura"] = {
421232,
},
["Posizionamento Pacco di Soccorso"] = {
421234,
},
["Corridore"] = {
421235,
},
["[DNT] Sylvan Slalom Abandon Cancel Aura"] = {
421237,
},
["Tracciatore Percorso"] = {
421240,
},
["[DND] Head 14"] = {
421243,
},
["Deposito Vivente di Serevite"] = {
421244,
},
["Ruggito Assonnato"] = {
421245,
421260,
},
["[DND] Head 15"] = {
421246,
},
["Deposito Vivente di Draconium"] = {
421247,
},
["[DND] Back 01"] = {
421253,
},
["Chiave dei Titani di Tyr"] = {
421255,
},
["[DND] Back 02"] = {
421257,
},
["[DND] Back 03"] = {
421258,
},
["[DND] Eye 06"] = {
421259,
},
["[DNT]Clues Kill Credit"] = {
421263,
},
["[DND] Eye 07"] = {
421265,
},
["[DND] Eye 08"] = {
421266,
},
["[DND] Back 04"] = {
421267,
},
["[DND] Back 05"] = {
421272,
},
["[DND] Back 06"] = {
421273,
},
["Piccone di Fiammoscura"] = {
421274,
421277,
421282,
421283,
422648,
},
["[DND] Eye 12"] = {
421275,
},
["Interruzione Ricerca Terra Bruciata"] = {
421278,
},
["Torpore Vulnerabile"] = {
421279,
},
["[DND] Eye 13"] = {
421287,
},
["[DND] Eye 14"] = {
421288,
},
["Cancel Scene [DNT]"] = {
421290,
1221431,
1266121,
},
["Scene Credit [DNT]"] = {
421291,
426324,
433275,
433527,
440711,
460652,
463951,
471032,
1224984,
1266498,
},
["Boschetto Stritolante"] = {
421292,
421298,
421337,
},
["[DND] Face 03"] = {
421293,
},
["[DND] Face 04"] = {
421294,
},
["[DND] Face 05"] = {
421296,
},
["[DND] Face 06"] = {
421297,
},
["[DND] Face 07"] = {
421301,
},
["[DND] Face 08"] = {
421307,
},
["[DND] Face 09"] = {
421308,
},
["Excavate Dragon Bones [DNT]"] = {
421309,
},
["Carica della Guardia di Tyr"] = {
421314,
},
["Ritorno di Fiamma Infuocato"] = {
421318,
421591,
429973,
},
["Terra Cinerea"] = {
421319,
421320,
421834,
423690,
423691,
},
["Farfalla"] = {
421321,
},
["Cenere Rovente"] = {
421323,
421324,
421407,
421409,
},
["Chiamata Cinerea"] = {
421325,
421950,
421951,
422461,
},
["Lato Sinistro"] = {
421330,
425611,
},
["Lato Destro"] = {
421331,
425612,
},
["Armamenti Risvegliati"] = {
421340,
421341,
},
["Marchio della Dannazione"] = {
421343,
421429,
421450,
422048,
427969,
428036,
},
["Channeling Fire Missiles - Pylon 1 [ DNT]"] = {
421345,
},
["Destroy Communicator [DNT]"] = {
421349,
421353,
},
["[DNT] Check for Dragon"] = {
421358,
},
["Decorazione Intrappolata nel Tempo"] = {
421364,
},
["Channeling Fire Missiles - Pylon 2 [ DNT]"] = {
421365,
},
["Channeling Fire Missiles - Master [ DNT]"] = {
421366,
},
["Reliquia di Uldum"] = {
421376,
449326,
461281,
462761,
464467,
464802,
},
["Trenta Metri di Corda"] = {
421378,
423419,
433621,
},
["Channeling Fire Missiles - Pylon 3 [ DNT]"] = {
421379,
},
["Uovo Epico di Brann"] = {
421382,
432647,
432648,
433907,
},
["Guinzaglio della Scimmia"] = {
421387,
433402,
463413,
},
["Kit d'Emergenza"] = {
421395,
432514,
432515,
433622,
433991,
464136,
},
["Imbracatura da Battaglia di Grifadin"] = {
421397,
433428,
433603,
},
["Bolle d'Acqua"] = {
421411,
},
["Primalist Attack [DNT]"] = {
421413,
},
["Raccolta Frutta"] = {
421414,
},
["Primalist Pyremancer Attack [DNT]"] = {
421417,
421418,
},
["[DNT] 10.2.0 Mount Unlock - Q2 - Ash's Book Read"] = {
421426,
},
["Fauci a Sciabola"] = {
421432,
},
["Fel Beam [DNT]"] = {
421435,
},
["Pronto2h"] = {
421444,
},
["Fel Smoke [DNT]"] = {
421445,
},
["Benedizione di Mylune"] = {
421446,
},
["Marchiato dalla Fiammata"] = {
421454,
},
["Ricordo della Fine di Ysera"] = {
421457,
},
["Ricordo del Rifiuto del Dono"] = {
421458,
},
["Ricordo del Reame del Tormento"] = {
421459,
},
["Ricordo del Patto di Bwonsamdi"] = {
421460,
},
["Rinchiuso nella Cenere"] = {
421463,
426739,
426743,
426746,
426777,
426781,
427306,
427529,
427530,
427531,
427535,
427536,
427538,
427539,
427541,
427542,
427543,
},
["Ricordo di Revendreth"] = {
421464,
},
["Ricordo di Selvarden"] = {
421465,
},
["Ricordo di Raszageth e Alexstrasza"] = {
421466,
},
["Ricordo dei Segreti dell'Isola"] = {
421468,
},
["Channeling Fire Missiles - Generic Pylon [ DNT]"] = {
421471,
},
["Barriera Fiorente"] = {
421474,
423369,
429762,
},
["Probabilità di Evocazione"] = {
421481,
421578,
},
["Fantasma Disturbato"] = {
421482,
433033,
},
["[DNT] Quest Complete: Send Letter"] = {
421483,
},
["[DNT]RTC Kill Credit"] = {
421503,
465548,
},
["[DNT] Edge Area Trigger Visual"] = {
421504,
},
["Collegamento Corda"] = {
421509,
421523,
421524,
421529,
421530,
421531,
421533,
},
["Rimozione Tiro Corda A"] = {
421511,
},
["Tiro Corda A"] = {
421512,
},
["Piccolo Maggz"] = {
421516,
},
["[DNT] Triflesnatcher's Bounty"] = {
421519,
421559,
421574,
421620,
},
["Tiro Corda B"] = {
421520,
},
["Rimozione Tiro Corda"] = {
421521,
},
["Terreno Infuocato"] = {
421527,
421532,
425604,
427999,
},
["Transition Info Dummy"] = {
421528,
},
["[DNT] Kill Credit: Area Trigger Entered"] = {
421534,
},
["[DNT] Kill Credit: RTC Viewed"] = {
421536,
},
["Tiro Corda C"] = {
421542,
},
["Tiro Corda D"] = {
421546,
},
["Tiro Corda E"] = {
421547,
},
["Tiro Corda F"] = {
421548,
},
["[DNT] Area Trigger: Stand Here"] = {
421552,
},
["Osservazione Cerimonia"] = {
421556,
421573,
},
["Barriera Miracolosa"] = {
421557,
421676,
},
["Coagulazione dei Sogni"] = {
421562,
},
["Portale dei Primalisti"] = {
421571,
},
["[DNT] Finale: Ceremony Witnessed"] = {
421576,
},
["Soffocamento Infuocato"] = {
421594,
423787,
423807,
423814,
423834,
423838,
},
["On Proc - Trigger Emote by SD0"] = {
421595,
},
["Fiala di Acqua del Pozzo Lunare"] = {
421601,
421612,
422282,
422283,
422298,
422299,
422314,
422315,
426003,
426004,
},
["Incarnazione: Gufo delle Fiamme"] = {
421603,
425582,
427654,
},
["Partecipazione a Nel Vivo della Battaglia"] = {
421604,
},
["Vittoria a Nel Vivo della Battaglia"] = {
421605,
},
["10FX - Raid3 - KeeperOfFlame - Ash Shader"] = {
421607,
},
["Rigurgito Vulcanico"] = {
421613,
421614,
421615,
421616,
421847,
421848,
421849,
},
["Raffica di Micce Accese"] = {
421627,
421631,
421637,
421638,
421817,
422759,
},
["[DNT]Lord Banehollow Healing Increase"] = {
421629,
},
["Raccolta Erbe...?"] = {
421632,
421818,
422040,
422042,
422043,
422044,
422045,
422046,
},
["[DNT]Frost Ground State"] = {
421634,
},
["Coppa Kalimdor"] = {
421640,
},
["Marchio di Sfregioardente"] = {
421643,
},
["Birretto"] = {
421645,
},
["Cera Maledetta"] = {
421648,
421653,
422079,
422087,
422088,
},
["Cappello WD"] = {
421649,
},
["Cappello VD"] = {
421650,
},
["Cappello PD"] = {
421651,
},
["Cappello SD"] = {
421652,
},
["Vento Forte"] = {
421654,
},
["Turbolenza Massiccia"] = {
421655,
},
["Cauterizzazione Ferita"] = {
421656,
},
["[DNT]Yeet Area Trigger Visual"] = {
421657,
},
["Tributo dell'Inviato"] = {
421658,
421660,
},
["Not in Use [DNT]"] = {
421663,
},
["Candelfiamma Adescante"] = {
421664,
421816,
421842,
421844,
422162,
422163,
423039,
423693,
460839,
},
["Sfondaroccia"] = {
421665,
422245,
422246,
},
["Set: Ornamenti del Protettore Kaldorei"] = {
421666,
},
["Cappello Parasole dell'Archeologo"] = {
421670,
421673,
},
["Furia del Serpente"] = {
421671,
421672,
1285834,
1285836,
1297367,
1301161,
1305620,
1305621,
1305624,
1305680,
},
["Vertebre Ardenti"] = {
421674,
421675,
},
["Posizionamento Disco"] = {
421677,
},
["Discussione sul Secondo Piano"] = {
421678,
},
["Modello Sovronirico"] = {
421679,
422680,
},
["Fuga del Tempo di Elisande"] = {
421680,
},
["Finestra di Costruzione: Piatto di Gruppo Portatile"] = {
421681,
},
["[DNT] Dummy Nuke"] = {
421682,
458682,
},
["[DNT] World Quest Unlock"] = {
421687,
},
["[DNT] \"The Voice of Thunder\" Backup Credit"] = {
421690,
},
["Spirito della Coordinazione"] = {
421691,
},
["Grifone della Tempesta Giocattolo"] = {
421692,
},
["[DNT]AdvFlyFlapForward"] = {
421700,
},
["Ira del Serpente"] = {
421702,
421703,
421705,
},
["[ph] Root Fire Explosion"] = {
421704,
},
["Concilio di Smeraldo"] = {
421713,
421748,
},
["Amirdrassil in Fiamme"] = {
421741,
425231,
425232,
429870,
429871,
429872,
},
["Sputo di Magma Instabile"] = {
421746,
421747,
421749,
},
["Analisi Disco"] = {
421750,
},
["[DNT] Adamanthia Defeated"] = {
421751,
},
["[DNT] 10.2.5 AA - Traitor's Rest - Cancel Analysis"] = {
421768,
},
["Dummy Ping [DNT]"] = {
421769,
433147,
433235,
464855,
465287,
465351,
466682,
1224568,
1227141,
1246716,
1256740,
1281435,
},
["Curato di Recente"] = {
421771,
},
["[DNT] Ceremony: Create Trigger Aura"] = {
421774,
},
["Con il Loa"] = {
421781,
},
["Lingua: Terrigeno"] = {
421782,
},
["Fauna Frenetica"] = {
421784,
},
["Soggiogamento d'Ombrofuoco"] = {
421785,
424916,
425257,
},
["Terreno Sicuro"] = {
421791,
},
["[DNT] Combat: In Combat"] = {
421804,
},
["Viaggio con Lukou"] = {
421812,
431852,
432568,
432642,
432643,
432829,
432830,
432831,
432835,
447265,
447457,
},
["[DNT]Defector Camp Ping Vyranoth and Buri"] = {
421813,
},
["Ondata d'Acqua"] = {
421814,
},
["Surriscaldato!"] = {
421819,
},
["Arsenale: Cassa di Armi Cosmiche"] = {
421823,
},
["Cespugliamento"] = {
421837,
421877,
},
["Fioritura Impetuosa"] = {
421838,
},
["Agonia Sradicata"] = {
421840,
424734,
425083,
430324,
},
["Innaffiatoio Incantato"] = {
421843,
},
["Carica Galoppante"] = {
421851,
421852,
},
["[DNT] Flame Teleport"] = {
421853,
},
["Nel Vivo della Battaglia - Squadra Viola"] = {
421854,
},
["Nel Vivo della Battaglia - Squadra Oro"] = {
421855,
},
["[Test] Guardian Summon Dismiss"] = {
421856,
},
["Essenza Incendiata"] = {
421858,
421859,
},
["Viaggio per Bambala"] = {
421861,
},
["[DNT]Buri and Vyranoth End of Convo Trigger"] = {
421866,
},
["Overgrown Bubble Poppy Visual"] = {
421868,
},
["Nel Vivo della Battaglia - Inizio Meccanico"] = {
421872,
},
["Coboldi alle Armi"] = {
421875,
425348,
425349,
425350,
425352,
425354,
425355,
425356,
445629,
},
["Nightmare [DNT]"] = {
421878,
},
["Cancel Cast on Rider [DNT]"] = {
421880,
},
["Crystal Spawns [DNT]"] = {
421881,
},
["Crystal Despawns [DNT]"] = {
421882,
},
["Burrasca di Smeraldo"] = {
421884,
426511,
},
["Lilian guardian trigger"] = {
421885,
},
["Sorgenti Ribollenti"] = {
421888,
421893,
421897,
},
["Cristallo Focalizzante Titanico"] = {
421889,
},
["Hand Fel [DNT]"] = {
421890,
},
["Chiave del Blocco Titanico"] = {
421891,
},
["Cubo Energetico Titanico"] = {
421892,
},
["Condensatore Titanico Grande"] = {
421894,
},
["Pestilenza Fiammeggiante"] = {
421898,
421956,
421960,
421962,
425366,
425506,
427163,
427165,
429982,
},
["Viaggio: Zul'gurub"] = {
421900,
},
["[DNT]Wake Furbolg"] = {
421905,
},
["Raffica Estinguente"] = {
421910,
422407,
422480,
422700,
423080,
423573,
429113,
1218321,
},
["Bolle Persistenti"] = {
421911,
427707,
461106,
},
["Overgrown Hochenblume Visual"] = {
421917,
},
["Overgrown Saxifrage Visual"] = {
421918,
},
["Overgrown Writhebark Visual"] = {
421919,
},
["Costume Molto Autentico di Merithra"] = {
421920,
},
["Crystal Trail [DNT]"] = {
421921,
},
["Cancel Convos [DNT]"] = {
421926,
471037,
1221792,
},
["Viaggio per le Isole dell'Eco"] = {
421927,
},
["Piuma Bruciante"] = {
421928,
421929,
421930,
421939,
424052,
424053,
424054,
424138,
},
["Albero Fiammeggiante"] = {
421933,
422324,
422325,
424089,
},
["Globi dell'Ombrofuoco"] = {
421937,
430417,
},
["Ombrofuoco Condensato"] = {
421940,
425485,
429931,
429933,
431975,
},
["Globo dell'Ombrofuoco"] = {
421942,
},
["[DNT] AdvFlyDown"] = {
421943,
},
["[DNT]Create Edge"] = {
421945,
},
["[DNT]Create Flame Walls"] = {
421946,
},
["Aiding the Accord - Dreamsurge - Quest Complete [DNT]"] = {
421947,
},
["Segnale del Drago"] = {
421949,
},
["Fiammoscura!"] = {
421953,
},
["Ondate delle Fiamme"] = {
421954,
421961,
421969,
424918,
},
["[DNT] Druid Energy Controller"] = {
421955,
},
["Evocazione: Yvelyn"] = {
421959,
421963,
},
["[DNT] Forcecast Resolve"] = {
421964,
},
["Ride Mole Cosmetic Aura"] = {
421966,
},
["[DNT] Aura Removed"] = {
421967,
},
["Fiamma Fatale"] = {
421978,
},
["Capture Point Timer [DNT]"] = {
421980,
},
["Bocciolo Contaminato"] = {
421981,
421986,
},
["Ombrofuoco Concentrato"] = {
421984,
},
["[DNT] Olivia Test Scenario Aura"] = {
421988,
},
["Dono della Vendetta dell'Orso"] = {
421990,
434257,
},
["Kill Credit: Plushy Lasher"] = {
421991,
},
["Rappresaglia dell'Orso"] = {
421996,
},
["[DNT] Conversation Start Spell (RRN)"] = {
421997,
1270431,
1284753,
1284754,
},
["Avatar Cinereo"] = {
421998,
},
["Birrometro"] = {
421999,
},
["Ricordo della Battaglia per Shattrath"] = {
422001,
},
["UNUSED Dummy Ping to Bunny [DNT]"] = {
422002,
},
["[DNT] Olivia Test Scenario - Join Scenario"] = {
422003,
},
["Ricordo di Thrall Contro Garrosh"] = {
422004,
},
["Ricordo del Finale dell'Alleanza alla Riva Dispersa"] = {
422005,
},
["Ricordo del Finale dell'Orda alla Riva Dispersa"] = {
422006,
},
["Ricordo del Finale di Antorus"] = {
422007,
},
["Posizionamento Scaltro del Cappello"] = {
422008,
},
["[DNT] Olivia Test Scenario - Exit Scenario"] = {
422009,
},
["Ricordo del Terrore di Rivafosca"] = {
422010,
},
["Ricordo della Resa dei Conti"] = {
422011,
},
["Ricordo delle Visioni di N'zoth"] = {
422014,
},
["Furia di Urctos"] = {
422016,
434251,
},
["Waxbeard/Mole Copy Damage Aura [DNT]"] = {
422019,
426098,
},
["Terra Bruciata dall'Ombra"] = {
422023,
},
["Spiriti dei Kaldorei"] = {
422024,
422029,
422032,
428366,
431392,
431394,
431886,
},
["Urlo Torturato"] = {
422026,
},
["Disfatta"] = {
422030,
427645,
427646,
},
["Applicazione Aura: Trasporto Cassa"] = {
422035,
},
["Spirito del Sogno Angosciato"] = {
422036,
},
["Fendente d'Ombrofuoco"] = {
422039,
424791,
429753,
},
["[DNT]Finish Lethka Vyranoth RP"] = {
422041,
},
["Applicazione Aura: Trasporto (Non mostrato) Cassa"] = {
422047,
},
["[DNT]Night elf transform"] = {
422049,
},
["[DNT] Conversation Start Spell and Give Kill Credit(RRN)"] = {
422050,
},
["Spine d'Ombra"] = {
422053,
422464,
422466,
},
["Invocazione d'Ombra"] = {
422054,
},
["Volcoross"] = {
422056,
},
["Portatore del Caos"] = {
422057,
},
["[DNT] Summon Dream"] = {
422058,
},
["Avviatore del Teletrasporto"] = {
422059,
},
["Fardello del Tessitore"] = {
422066,
426519,
427721,
427722,
},
["Trasformazione di Yvelyn"] = {
422068,
422069,
},
["Preparativi"] = {
422072,
1243463,
},
["[DNT] Aura: Block Interaction"] = {
422073,
},
["Sorbetto all'Acquavite Senza Zucchero"] = {
422075,
},
["Piantina Infuocata"] = {
422081,
422083,
426566,
},
["[DNT] Aura: Cancel Block Interaction"] = {
422082,
},
["Mare Ribollente"] = {
422085,
422086,
},
["[DNT] Council of Dreams"] = {
422089,
422099,
422100,
},
["Flora Violenta"] = {
422102,
422136,
423856,
423857,
423864,
424329,
424477,
424936,
424940,
},
["Crogiolo del Serpente"] = {
422104,
423759,
424102,
429278,
430358,
432363,
},
["Summon Nightmare [DNT]"] = {
422107,
},
["Posseduto dall'Incubo"] = {
422108,
422109,
},
["Infernapocalisse"] = {
422110,
},
["[DNT] Missile: Portal Ping"] = {
422113,
},
["Incarnazione: Albero delle Fiamme"] = {
422115,
422120,
},
["Fiamma Impetuosa"] = {
422117,
470177,
},
["[DNT] Missile: Player Ping"] = {
422118,
},
["[DNT] enbiggen"] = {
422121,
},
["Maledetto da Mueh'zala"] = {
422124,
},
["Aiutante del Sentiero"] = {
422126,
},
["[DNT] Mod Phase Shift"] = {
422127,
453045,
464644,
},
["Romuul Working [DNT]"] = {
422128,
},
["Living Serevite Visual"] = {
422129,
},
["Avviso Seguace Bot IA"] = {
422131,
422354,
422355,
422356,
422357,
422358,
422359,
422360,
422361,
422362,
423677,
423678,
423679,
424126,
424127,
424129,
424130,
424131,
424133,
424134,
424135,
424533,
424561,
427219,
427220,
427221,
427257,
427562,
429401,
433117,
447082,
454720,
460984,
463694,
1232482,
1241150,
1243920,
1243927,
1244327,
1249713,
1268838,
},
["[DNT] Spriggan Reveal"] = {
422132,
},
["Estrazione...?"] = {
422133,
422134,
422153,
422154,
423210,
},
["Belor'relos, l'Invocasole"] = {
422141,
},
["Reclutamento Elementale"] = {
422145,
422236,
},
["Maelstrom Solare"] = {
422146,
425417,
},
["Riparazione dei Mantici"] = {
422148,
},
["[DND] Proc Kill Summon"] = {
422149,
},
["[DNT] Private Conversation"] = {
422151,
422214,
422239,
422240,
459564,
459807,
460028,
},
["[DND] Clean Up"] = {
422155,
},
["Living Draconium Visual"] = {
422160,
},
["Deposito Ingrediente"] = {
422164,
422418,
422431,
422433,
422434,
422435,
},
["[ph] Activate Lashers"] = {
422165,
425061,
},
["[DND] Player was killed proc"] = {
422166,
},
["Mrgl? Mrgl!"] = {
422170,
},
["Seme della Vita"] = {
422173,
422184,
426389,
426393,
426394,
426399,
426441,
426517,
426536,
426696,
},
["Assistant Archaeologist Name Override [DNT]"] = {
422180,
},
["Presa del Seme"] = {
422181,
422456,
426543,
},
["Sopraffatto dalla Responsabilità!"] = {
422182,
},
["Step 3: Spawn Elites [DNT]"] = {
422186,
429290,
429292,
},
["Rain Bubble Interact [DNT]"] = {
422194,
},
["[DNT] Boss Emote - Rain Bubble"] = {
422196,
},
["Talthonei Sussurracenere"] = {
422213,
422217,
},
["Celebrant Reaction [DNT]"] = {
422223,
},
["Oggetto - Occhiali"] = {
422224,
},
["[DNT] Movement"] = {
422225,
423832,
},
["Stampo per Arma"] = {
422226,
},
["Ondata d'Ombrofuoco"] = {
422227,
422228,
422229,
},
["Kill Credit: Forging 3"] = {
422235,
},
["Kill Credit: Forging 2"] = {
422237,
},
["Kill Credit: Forging 1"] = {
422238,
},
["Taglio Cesellato"] = {
422241,
},
["Aggiunta Palline Rossastre Impolverate"] = {
422248,
422252,
},
["Teletrasporto Sperimentale"] = {
422251,
422253,
},
["Aggiunta Flusso Igneo"] = {
422254,
422255,
},
["Cosmetic - Holding Relic"] = {
422256,
},
["[DND] Player got a kill"] = {
422257,
},
["[DNT] Completion: Lysander Leaves"] = {
422259,
},
["Scheggia di Cristallo"] = {
422261,
460974,
},
["[DNT] Don't Tread on Me"] = {
422262,
},
["Impatto d'Ombrofuoco"] = {
422264,
},
["[DNT] Repairing The Bellows Cover"] = {
422281,
},
["Pietra del Ritorno delle Fiamme"] = {
422284,
},
["[DNT] Area Trigger: Eligible for Conversation"] = {
422286,
},
["[DNT] Cancel Shadows Curse Visual"] = {
422292,
},
["Sovraccarico Erba In Fiore"] = {
422293,
},
["Veicolo Blob - In Sella"] = {
422296,
422307,
},
["Bandoliera delle Lame Distorte"] = {
422297,
},
["DNT TRAINING Apply Invisible Aura"] = {
422300,
},
["Spirito del Sogno Infuriato"] = {
422301,
},
["Lama Inglobata"] = {
422303,
},
["Possesso Radiciarancia"] = {
422304,
422391,
},
["[DNT] Phase: In Combat Area"] = {
422313,
},
["Fungo Ardente"] = {
422323,
423260,
423264,
424576,
424577,
424578,
424662,
},
["Guida di Erden"] = {
422326,
423317,
},
["Guida di Lydiara"] = {
422327,
424303,
},
["Guida di Shalasar"] = {
422328,
424317,
},
["Rimozione Aure Maestro Artigiano"] = {
422329,
},
["Impugnatura di Spore Luminose di Erden."] = {
422330,
},
["Guida di Erden - Rimozione"] = {
422335,
},
["Guida di Shalasar - Rimozione"] = {
422336,
},
["Runa Vincolante di Lydiara"] = {
422337,
},
["Vello Sofico di Shalasar"] = {
422338,
},
["Guida di Lydiara - Rimozione"] = {
422340,
},
["[DNT] Conversation: Start 001"] = {
422341,
},
["[DNT] Conversation: Start 002"] = {
422342,
},
["[DNT] Conversation: Start 003"] = {
422343,
},
["[DNT] Conversation: Start 004"] = {
422344,
},
["[DNT] Conversation: Start 005"] = {
422345,
},
["[DNT] Conversation: Start 006"] = {
422346,
},
["Tempesta di Furia"] = {
422352,
443725,
},
["Scorched [DNT]"] = {
422363,
422364,
},
["Sferzata del Drago"] = {
422365,
},
["Tregua della Luna"] = {
422371,
424424,
},
["Lisciatura Penne"] = {
422372,
423225,
},
["Terriccio Tossico"] = {
422373,
424970,
},
["Drago Fatato"] = {
422374,
},
["Detonazione Fatata"] = {
422375,
},
["Marchio di Vyranoth"] = {
422377,
},
["Slancio Sporico"] = {
422379,
},
["[DNT] Fearful Shade Conversation"] = {
422383,
},
["Cancel Stealth [DNT]"] = {
422384,
},
["[DNT] Deception Shade Conversation"] = {
422385,
},
["[DNT] Guilt Shade Conversation"] = {
422386,
},
["Radici Cineree"] = {
422389,
422451,
422452,
422459,
},
["Corruzione della Fiamma"] = {
422420,
},
["[DNT]Cancel Mark of Vyranoth"] = {
422422,
},
["Possesso Verdure Selvagge"] = {
422423,
422425,
},
["Possesso Melone di Scaglie di Rubino"] = {
422424,
422439,
},
["[DNT]Make Elementals Aggro"] = {
422436,
},
["Set: Vesti del Campione dei Reietti"] = {
422437,
},
["[DNT] Channel: Read Floating Book, Subtle (Dracthyr)"] = {
422438,
},
["Ramo dell'Antico Tormentato"] = {
422440,
},
["Radici dell'Antico Tormentato"] = {
422441,
425515,
425551,
425570,
425643,
425644,
425645,
},
["Dummy Aura - rare elite greedy gessie is active [DNT]"] = {
422442,
},
["Scatto d'Ira Botanico"] = {
422443,
422444,
422445,
422448,
},
["Treant Cinereo"] = {
422450,
},
["[DNT]Instant Kill adds"] = {
422455,
},
["Cuore di Amirdrassil"] = {
422457,
425227,
425228,
425229,
425230,
426254,
426292,
429375,
},
["Cuore Ardente"] = {
422458,
1264650,
1283067,
},
["Contributore al Sovronirico"] = {
422460,
},
["[DNT] Dream Channel"] = {
422463,
},
["[DNT] Conversation: Heard Spawn Conversation"] = {
422467,
},
["[DNT] Wall of Flame"] = {
422474,
},
["Rimedio Fermentato"] = {
422476,
},
["Marchio con Sigillo Cataclismico"] = {
422479,
},
["Coraceronte Verdeggiante"] = {
422486,
},
["[DNT]Instant Kill adds self"] = {
422489,
},
["[DNT] Override Display"] = {
422490,
422492,
422493,
},
["Antico Ardente"] = {
422491,
422494,
424313,
},
["10.1.5 Segreti - Influenzatore - Indizio Trovato"] = {
422506,
},
["10.1.5 Segreti - Influenzatore - Fuochi d'Artificio"] = {
422507,
},
["[DNT]Dummy Nuke"] = {
422508,
},
["Piuma Potenziata"] = {
422509,
422510,
424372,
425095,
425646,
427651,
428629,
},
["10.1.5 Segreti - Influenzatore - Area dei Fuochi d'Artificio"] = {
422511,
},
["10.1.5 Segreti - Influenzatore - Visuale"] = {
422512,
},
["10.1.5 Segreti - Influenzatore - Panoramica Visuale"] = {
422513,
},
["10.1.5 Secrets - Influencer - Camera Pan Force Cast"] = {
422514,
},
["10.1.5 Secrets - Influencer - Camera Pan2"] = {
422515,
},
["Devastazione d'Ombrofuoco"] = {
422516,
422524,
422525,
422526,
429956,
432388,
432389,
},
["Nucleo Pulsante"] = {
422517,
422523,
},
["Tempesta di Fuoco Superiore"] = {
422518,
422519,
422520,
422522,
},
["Grandi Draghi"] = {
422521,
430433,
430435,
430436,
430437,
430438,
430439,
430440,
430953,
},
["Risucchio di Luce"] = {
422541,
422692,
427176,
439010,
},
["Aumento Danni Subiti Elusione"] = {
422544,
},
["[DNT] Boom"] = {
422545,
},
["Disegno"] = {
422546,
},
["Campo del Decadimento"] = {
422550,
453506,
},
["[DNT] Override Name: Warden Commander"] = {
422551,
},
["[DNT] Override Name: Warden Initiate"] = {
422552,
},
["[DNT] Override Name: Novice Darnassian Mage"] = {
422553,
},
["Set: Visori Calibrati Cromaticamente"] = {
422554,
},
["Sky Change [DNT]"] = {
422555,
},
["Set: Occhiali Bio-Ottici Calibrati Cromaticamente"] = {
422556,
},
["Set: Armatura Retinica Calibrata Cromaticamente"] = {
422557,
},
["Missione d'Avanzamento del Reagente"] = {
422561,
422674,
},
["Mangiamorte"] = {
422564,
422628,
457535,
457536,
457537,
},
["Lancio Missione - Una torcia passata"] = {
422569,
},
["[DNT] Scorching Slash"] = {
422576,
},
["Conseguenze Infuocate"] = {
422577,
422578,
},
["Set: Cannoni Craniali Calibrati Cromaticamente"] = {
422579,
},
["Set: Visori Ectoplasmatici Calibrati Cromaticamente"] = {
422580,
},
["Seme della Formazione"] = {
422582,
422590,
422637,
422638,
426695,
426699,
427653,
},
["Potenziamento della Forza della Vita"] = {
422584,
426701,
},
["[DNT] Conversation: Start A2/S2"] = {
422592,
},
["[DNT] Cosmetic: Lysander Idle"] = {
422599,
},
["<DNT>"] = {
422602,
463086,
463129,
463131,
463132,
463136,
463138,
463140,
463156,
463157,
463158,
463613,
464398,
466902,
467852,
468121,
468123,
471523,
1223527,
1223574,
1223672,
1224014,
1224354,
1224511,
1224561,
1225186,
1225601,
1245538,
1270924,
1271483,
1298995,
1302978,
1306863,
1306864,
1307209,
1308842,
1308847,
1309257,
1309368,
1309893,
1309895,
1309896,
},
["Barriera della Forza della Vita"] = {
422605,
},
["Tempesta Fusa"] = {
422606,
422608,
},
["[DNT] Shadow Hold: Conversation 001"] = {
422618,
},
["Ritornato"] = {
422622,
422623,
},
["[DNT] Shadow Hold: Conversation 002"] = {
422625,
},
["[DNT] Shadow Hold: Conversation 003"] = {
422626,
},
["[DNT] Shadow Hold: Conversation 004"] = {
422627,
},
["[DNT] Shadow Hold: Conversation 005"] = {
422629,
},
["[DNT] Shadow Hold: Conversation 006"] = {
422630,
},
["Summon Cloud [DNT]"] = {
422636,
},
["Trasporto delle Nubi"] = {
422642,
},
["[DNT] Abandon: Interrupt Conversation"] = {
422646,
},
["Sferzata Bruciante"] = {
422649,
},
["Cuordirabbia Contaminato"] = {
422652,
},
["Più Calore"] = {
422653,
422654,
},
["Set: Vesti del Cavalcatempesta"] = {
422666,
},
["Missione d'Avanzamento del Reagente d'Incantamento"] = {
422675,
},
["Dummy Close Spell"] = {
422676,
},
["Carica Simbionte Bruciato"] = {
422677,
422678,
},
["[DNT] Override Weapon"] = {
422679,
},
["Armi Grezze"] = {
422682,
425555,
425565,
443694,
},
["Nebbia della Sonnolenza"] = {
422686,
422687,
423773,
423775,
},
["[DNT] Prevention Aura"] = {
422688,
},
["Trasferimento Globo del Potere"] = {
422695,
},
["[DNT] Beam: Nethus -> Sentinel"] = {
422697,
},
["Release [DNT]"] = {
422705,
},
["Spirito del Sogno Purificato"] = {
422706,
425521,
},
["[DNT]Liang Test Spell 3"] = {
422712,
},
["Liberazione Spirito del Sogno"] = {
422713,
},
["Urto del Magma"] = {
422717,
422720,
},
["Infiorescenza Radiale"] = {
422721,
425370,
426848,
430309,
430311,
430312,
},
["Set: Vesti del Cavalcatempesta Tonante"] = {
422722,
},
["Attacco Combinato"] = {
422734,
422735,
422745,
422782,
422801,
422804,
422808,
422814,
422816,
422817,
},
["Teletrasporto: Scena"] = {
422736,
423053,
},
["Fuga Forzata dei Coboldi"] = {
422738,
},
["Unione Resti dell'Elementale"] = {
422739,
},
["Power Collector - Area Trigger"] = {
422740,
},
["Instakill Rider [DNT]"] = {
422741,
},
["Contatore Collezionista di Palle"] = {
422743,
},
["[DNT] Olivia Test Scenario - Contribution Tracker"] = {
422744,
},
["Druid Feral 10.2 Class Set 2pc"] = {
422747,
},
["Druid Feral 10.2 Class Set 4pc"] = {
422748,
},
["Rabbia d'Ombrofuoco"] = {
422750,
425703,
},
["Frenesia Infuocata"] = {
422751,
},
["[DNT] Olivia Test Scenario Aura - Corpse Catcher Teleport"] = {
422753,
},
["[DNT] Immunity"] = {
422761,
425063,
1240065,
1249664,
},
["Tormento Mutilante"] = {
422798,
430172,
},
["Tormento Tagliente"] = {
422799,
},
["Tormento Scorticante"] = {
422800,
426527,
426534,
},
["Sovraccarico Deposito Vivente"] = {
422809,
},
["Note Compilate"] = {
422818,
},
["Push Shard [DNT]"] = {
422822,
},
["[DNT]Dismount"] = {
422827,
},
["Diffusione del Fuocobrado"] = {
422832,
},
["Spreading Fire [ DNT]"] = {
422833,
},
["[DNT] Target Guardian"] = {
422834,
422888,
},
["(DNT) Kill Credit - Cave Scuttler"] = {
422835,
},
["Scaglie Ardenti"] = {
422836,
423704,
423705,
},
["Ruggito dell'Apocalisse"] = {
422837,
422839,
},
["Apprendimento Ricetta Leggendaria - Conciatura"] = {
422838,
},
["Fungo Salutare"] = {
422840,
},
["Barrier - Channel: Fire to Target [DNT]"] = {
422841,
},
["Fungo della Maestria"] = {
422842,
},
["Fungo Rapido"] = {
422843,
446747,
},
["Livello Oggetto"] = {
422844,
},
["[DNT] KC: Felflame Brazier"] = {
422845,
},
["Barrier Channel: Fire Missiles 2. [DNT]"] = {
422846,
},
["Barrier Channel: Fire Missiles [DNT]"] = {
422847,
},
["Fire Missiles [DNT]"] = {
422848,
422931,
},
["[DNT]Fire Missiles 1"] = {
422849,
},
["Death Knight Blood 10.2 Class Set 2pc"] = {
422850,
},
["Death Knight Blood 10.2 Class Set 4pc"] = {
422851,
},
["Death Knight Frost 10.2 Class Set 2pc"] = {
422852,
},
["Death Knight Frost 10.2 Class Set 4pc"] = {
422853,
424350,
},
["Death Knight Unholy 10.2 Class Set 2pc"] = {
422854,
},
["Death Knight Unholy 10.2 Class Set 4pc"] = {
422855,
},
["Demon Hunter Havoc 10.2 Class Set 2pc"] = {
422857,
},
["Distintivo dell'Amicizia di Smeraldo di Pip"] = {
422858,
},
["Demon Hunter Havoc 10.2 Class Set 4pc"] = {
422859,
},
["Demon Hunter Vengeance 10.2 Class Set 2pc"] = {
422860,
},
["Demon Hunter Vengeance 10.2 Class Set 4pc"] = {
422861,
},
["Druid Balance 10.2 Class Set 2pc"] = {
422862,
},
["Druid Balance 10.2 Class Set 4pc"] = {
422863,
},
["Druid Guardian 10.2 Class Set 2pc"] = {
422864,
},
["Druid Guardian 10.2 Class Set 4pc"] = {
422865,
},
["Druid Restoration 10.2 Class Set 2pc"] = {
422866,
},
["Druid Restoration 10.2 Class Set 4pc"] = {
422867,
},
["Evoker Augmentation 10.2 Class Set 2pc"] = {
422868,
},
["Evoker Augmentation 10.2 Class Set 4pc"] = {
422869,
},
["Evocatore della Devastazione, Set di Classe, 10.2, 2 Pezzi"] = {
422870,
},
["Evocatore della Devastazione, Set di Classe, 10.2, 4 Pezzi"] = {
422871,
},
["Evoker Preservation 10.2 Class Set 2pc"] = {
422872,
},
["Evoker Preservation 10.2 Class Set 4pc"] = {
422873,
},
["Hunter Beast Mastery 10.2 Class Set 2pc"] = {
422874,
},
["Hunter Beast Mastery 10.2 Class Set 4pc"] = {
422875,
},
["Hunter Marksmanship 10.2 Class Set 2pc"] = {
422876,
},
["Hunter Marksmanship 10.2 Class Set 4pc"] = {
422877,
},
["Hunter Survival 10.2 Class Set 2pc"] = {
422878,
},
["Hunter Survival 10.2 Class Set 4pc"] = {
422879,
},
["Mage Arcane 10.2 Class Set 2pc"] = {
422880,
},
["Mage Arcane 10.2 Class Set 4pc"] = {
422881,
},
["Mage Fire 10.2 Class Set 2pc"] = {
422882,
},
["Mage Fire 10.2 Class Set 4pc"] = {
422883,
424289,
},
["Mage Frost 10.2 Class Set 2pc"] = {
422884,
},
["Mage Frost 10.2 Class Set 4pc"] = {
422885,
},
["Monk Brewmaster 10.2 Class Set 2pc"] = {
422886,
},
["Monk Brewmaster 10.2 Class Set 4pc"] = {
422887,
},
["Monk Mistweaver 10.2 Class Set 2pc"] = {
422889,
},
["Monk Mistweaver 10.2 Class Set 4pc"] = {
422890,
},
["Monk Windwalker 10.2 Class Set 2pc"] = {
422891,
},
["Monk Windwalker 10.2 Class Set 4pc"] = {
422892,
},
["Paladin Holy 10.2 Class Set 2pc"] = {
422893,
},
["Paladin Holy 10.2 Class Set 4pc"] = {
422894,
},
["Paladin Protection 10.2 Class Set 2pc"] = {
422895,
},
["Paladin Protection 10.2 Class Set 4pc"] = {
422896,
},
["Priest Discipline 10.2 Class Set 2pc"] = {
422899,
},
["Priest Discipline 10.2 Class Set 4pc"] = {
422900,
},
["Priest Holy 10.2 Class Set 2pc"] = {
422901,
},
["Priest Holy 10.2 Class Set 4pc"] = {
422902,
},
["Priest Shadow 10.2 Class Set 2pc"] = {
422903,
},
["Priest Shadow 10.2 Class Set 4pc"] = {
422904,
},
["Rogue Assassination 10.2 Class Set 2pc"] = {
422905,
},
["Rogue Assassination 10.2 Class Set 4pc"] = {
422906,
},
["Rogue Outlaw 10.2 Class Set 2pc"] = {
422907,
},
["Rogue Outlaw 10.2 Class Set 4pc"] = {
422908,
},
["Rogue Subtlety 10.2 Class Set 4pc"] = {
422909,
},
["Rogue Subtlety 10.2 Class Set 2pc"] = {
422910,
},
["Shaman Elemental 10.2 Class Set 2pc"] = {
422911,
},
["Shaman Elemental 10.2 Class Set 4pc"] = {
422912,
},
["Shaman Enhancement 10.2 Class Set 2pc"] = {
422913,
},
["Shaman Enhancement 10.2 Class Set 4pc"] = {
422914,
},
["Shaman Restoration 10.2 Class Set 2pc"] = {
422915,
},
["Shaman Restoration 10.2 Class Set 4pc"] = {
422916,
},
["Warlock Affliction 10.2 Class Set 2pc"] = {
422917,
},
["Warlock Affliction 10.2 Class Set 4pc"] = {
422918,
},
["Warlock Demonology 10.2 Class Set 2pc"] = {
422919,
},
["Warlock Demonology 10.2 Class Set 4pc"] = {
422920,
},
["Warlock Destruction 10.2 Class Set 2pc"] = {
422921,
},
["Warlock Destruction 10.2 Class Set 4pc"] = {
422922,
},
["Warrior Arms 10.2 Class Set 2pc"] = {
422923,
},
["Warrior Arms 10.2 Class Set 4pc"] = {
422924,
},
["Warrior Fury 10.2 Class Set 2pc"] = {
422925,
},
["Warrior Fury 10.2 Class Set 4pc"] = {
422926,
},
["Warrior Protection 10.2 Class Set 2pc"] = {
422927,
},
["Warrior Protection 10.2 Class Set 4pc"] = {
422928,
},
["Boschi Fiammeggianti"] = {
422929,
423722,
423728,
423824,
424090,
424091,
424092,
424302,
},
["[DNT]Fire Missiles 3"] = {
422930,
},
["[DNT] Fire Missiles 2"] = {
422933,
},
["Particelle di Coperta Calde"] = {
422934,
},
["Tempesta di Fuoco Eterna"] = {
422935,
423706,
423707,
423708,
423751,
425524,
425525,
429782,
432420,
},
["Kill Credit: Orb"] = {
422936,
422967,
},
["Teletrasporto: Forte di Tyr"] = {
422937,
},
["Azzeramento Forgia"] = {
422942,
},
["Semi di Amirdrassil"] = {
422944,
430427,
},
["Surge Countdown Timer [DNT]"] = {
422947,
},
["Barrier Channel: Flame Thrower [DNT]"] = {
422951,
},
["Fuso Srotolato di Nymue"] = {
422953,
422956,
427072,
},
["DNT TRAINING Apply Aura"] = {
422958,
},
["Energizzazione del Barone Piccasolda"] = {
422963,
},
["Runa della Frequenza"] = {
422968,
},
["[DNT]Ping Buri and Suzska Fly"] = {
422971,
},
["Frozenheart's Wrath - 1 [DNT]"] = {
422973,
},
["Frozenheart's Wrath - 3 [DNT]"] = {
422974,
},
["Compagno di Studi"] = {
422975,
},
["[DNT] Smolderon Power Bar Color"] = {
422977,
},
["Inondazione Arcana"] = {
422979,
422980,
422981,
1231408,
1231469,
1253597,
1253648,
},
["Frozenheart's Wrath - 2 [DNT]"] = {
422984,
},
["Appello"] = {
422985,
422987,
},
["Globo di Rathmus"] = {
422986,
},
["Ira della Cuorfreddo"] = {
422988,
},
["[DNT] Minor Find: Instigator Aura"] = {
422989,
},
["[DNT] Quest: Nethus Defeated"] = {
422990,
},
["[DNT] Creature Actions: Invisibility Trigger"] = {
422995,
},
["Shout>Laugh [DNT]"] = {
423006,
},
["Shout>Shout [DNT]"] = {
423007,
},
["Conversation Aura: Talk/Laugh/Shout [DNT]"] = {
423009,
},
["Scudo del Castigatore"] = {
423015,
444731,
444732,
446645,
446649,
},
["Detonazione del Castigatore"] = {
423018,
423019,
},
["Superfioritura Avvenuta"] = {
423020,
},
["Ceneri dell'Anima Ardente"] = {
423021,
426906,
426911,
427958,
},
["Menu Epico N"] = {
423022,
},
["Menu Raro N"] = {
423023,
},
["Menu Comune N"] = {
423024,
},
["Menu Epico O"] = {
423025,
},
["Menu Raro O"] = {
423026,
},
["Menu Comune O"] = {
423027,
},
["Seme del Sogno"] = {
423029,
429182,
429183,
},
["Menu Epico P"] = {
423030,
},
["Menu Raro P"] = {
423031,
},
["Menu Comune P"] = {
423032,
},
["Confluenza di Fuocoincanto"] = {
423033,
423035,
423038,
423040,
423041,
423042,
423044,
423045,
423059,
423084,
423085,
},
["Sguardo del Guardiano"] = {
423034,
},
["[DNT] Minibloom"] = {
423043,
431270,
},
["Evocazione: Vilfuoco"] = {
423048,
},
["Infusione di Vilfuoco"] = {
423049,
},
["Sentiero di Sangue"] = {
423054,
},
["[DNT]Barrier Magic Fly Ping"] = {
423056,
},
["[DNT] Area Trigger: Spell Visual"] = {
423057,
423600,
435014,
},
["Barriera di Cura"] = {
423058,
},
["[DNT] Shaking Pineshrew"] = {
423060,
},
["Soricide Tremante"] = {
423061,
},
["Martello della Purezza"] = {
423062,
423072,
423076,
423121,
446587,
446598,
458280,
458281,
458283,
458284,
},
["Passenger Aura [DNT]"] = {
423065,
425015,
426356,
438990,
440416,
443948,
448077,
453290,
457041,
459832,
460639,
461249,
1255186,
},
["Set: Divisa di Amirdrassil"] = {
423067,
},
["Vilfuoco Corrompente"] = {
423073,
},
["Cristallo Scintillante"] = {
423074,
446749,
},
["Furto del Potere"] = {
423077,
},
["Dummy Aura for imbuement [DNT]"] = {
423083,
},
["[DNT] - Area Trigger Spell - Obstacle Effect - Stand"] = {
423090,
},
["Bersaglio della Talpa Bersaglio"] = {
423095,
423096,
},
["10.1.5 Secrets - Influencer - Lightning Thief Spawn in"] = {
423098,
},
["Inferno Infiammante"] = {
423099,
423109,
423582,
423627,
423745,
429106,
443812,
443969,
1218308,
},
["Scarica di Fuocobrado"] = {
423102,
423104,
423105,
423125,
},
["Sferzata Malvagia"] = {
423108,
423110,
},
["Fauci del Cataclisma"] = {
423117,
423118,
423119,
424156,
424159,
},
["Divinazione della Fiamma Primordiale"] = {
423124,
},
["Merithra"] = {
423126,
431679,
},
["Individuazione Bersaglio"] = {
423132,
1299224,
},
["[DNT] RP: Cancel Summon"] = {
423137,
423138,
423139,
},
["Controllo Periodico Compagno di Gioco"] = {
423141,
},
["Sollevazione Terrestre Nulla"] = {
423145,
423305,
423356,
428126,
440207,
457972,
},
["Phase Change"] = {
423146,
},
["Rimozione Occultamento N"] = {
423153,
},
["Salvataggio N"] = {
423154,
},
["Potere Dirottato"] = {
423156,
423162,
423163,
423165,
},
["Celebrant Reaction - Warning [DNT]"] = {
423167,
},
["Cancel: Sprucecrown Walking Auras [DNT]"] = {
423169,
},
["Aure Vaganti"] = {
423170,
},
["Richiamo del Ladro"] = {
423171,
},
["Lightning Thief - Area Trigger and Aura"] = {
423172,
},
["Erbe Raccolte"] = {
423173,
423182,
423183,
423184,
},
["Perdita della Palla"] = {
423180,
},
["Aura Compagno di Gioco"] = {
423181,
},
["Ricerca Invocatore"] = {
423185,
},
["Ripulitura N"] = {
423188,
432383,
432384,
},
["Ripulitura O"] = {
423189,
432387,
},
["Ripulitura P"] = {
423190,
432385,
},
["Guscio Fortificato"] = {
423200,
423228,
426181,
426215,
426251,
429976,
439600,
445409,
452837,
452840,
},
["Auto-Adjuster Highlight - 2. Highlighting [DNT]"] = {
423201,
},
["[DNT] Seeker Mode Highlight"] = {
423202,
},
["Gerithus channel - post imbuement [DNT]"] = {
423203,
},
["Cancel Auto-Adjuster Highlight [DNT]"] = {
423204,
},
["[DNT] 10.2.5 AA - Dowsing - Tutorial - Q0 - Cancel Seeker Mode Highlight"] = {
423205,
},
["[DNT] Remove Goggles Highlight"] = {
423206,
},
["[DNT] 10.2.5 AA - Dowsing - Tutorial - Q0 - Cancel Remove Goggles Highlight"] = {
423207,
},
["Minerale Raccolto"] = {
423209,
},
["Brama di Sangue Furiosa"] = {
423211,
},
["Salvataggio O"] = {
423215,
},
["Rimozione Occultamento O"] = {
423216,
},
["(DNT) Power Orb (generic)"] = {
423219,
},
["Salvataggio P"] = {
423223,
},
["Rimozione Occultamento P"] = {
423224,
},
["Contributo N"] = {
423229,
423232,
423233,
},
["[DEBUG] Duck Polymorph"] = {
423231,
},
["Spezzasogni Verdeggiante"] = {
423234,
423250,
428764,
428769,
430379,
430381,
430382,
430384,
},
["[DNT] Trigger Every Curse"] = {
423235,
},
["[DNT] Remove Every Curse"] = {
423236,
},
["Observation Mode Highlight [DNT]"] = {
423238,
},
["Cancel Observation Mode Highlight [DNT]"] = {
423239,
},
["[DNT] Cancel All Harmful Auras"] = {
423247,
},
["Trasferimento Globo del Potere Massiccio"] = {
423248,
},
["Globo del Potere Massiccio"] = {
423249,
},
["Germinazione Fiammeggiante"] = {
423265,
423266,
423270,
427928,
},
["Incendio Ribollente"] = {
423267,
423268,
423269,
423286,
423287,
},
["Torch Aura (coming out of combat)"] = {
423271,
},
["10.1.5 Secrets - Influencer - Fireworks Bunny"] = {
423273,
},
["Fioritura Ardente"] = {
423294,
},
["10.1.5 Secrets - Influencer - Fireworks Bunny Area"] = {
423297,
},
["Spirito Guardiano dell'Orso"] = {
423306,
423315,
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
["Apprendimento Ricetta Leggendaria - Runografia"] = {
423313,
},
["Apprendimento Ricetta Leggendaria - Incantamento"] = {
423314,
},
["Aura Persistente"] = {
423320,
},
["Alchimia di Khaz Algar"] = {
423321,
423322,
},
["10.1.5 Secrets - Influencer -Firework Area Trigger  Bunny - pn"] = {
423325,
},
["Adeguamento Aura The War Within"] = {
423329,
1221149,
},
["Instant Shield [DNT]"] = {
423331,
},
["Forgiatura di Khaz Algar"] = {
423332,
423344,
},
["Cucina di Khaz Algar"] = {
423333,
423345,
},
["Incantamento di Khaz Algar"] = {
423334,
423346,
},
["Ingegneria di Khaz Algar"] = {
423335,
423347,
},
["Pesca di Khaz Algar"] = {
423336,
423348,
},
["Runografia di Khaz Algar"] = {
423338,
423350,
},
["Oreficeria di Khaz Algar"] = {
423339,
423351,
},
["Conciatura di Khaz Algar"] = {
423340,
423352,
},
["Estrazione di Khaz Algar"] = {
423341,
423353,
},
["Scuoiatura di Khaz Algar"] = {
423342,
423354,
},
["Sartoria di Khaz Algar"] = {
423343,
423355,
},
["Erbalismo di Khaz Algar"] = {
423349,
},
["Time-Stuck Cosmetic Effect"] = {
423358,
},
["Sparizione Cloni e Annullamento Conversazione"] = {
423372,
428395,
440741,
458805,
467129,
1314579,
},
["Lancio Dinamite!"] = {
423374,
423384,
},
["Riverbero Sarco"] = {
423377,
423379,
},
["Cristallo della Dispersione"] = {
423385,
423680,
},
["[DNT]Cancel Heal Barrier Aura"] = {
423388,
},
["Sovraccarico Deposito Potenziato"] = {
423394,
},
["Sovraccarico Erba Potenziata"] = {
423395,
},
["Frenesia Fusa"] = {
423396,
423397,
},
["[DNT] Area Trigger Warning"] = {
423398,
},
["Cristallo della Dispersione Depredato"] = {
423404,
},
["[DNT] Inflorescence (Melee Denial)"] = {
423405,
},
["Fiammata Mareale"] = {
423407,
423476,
423494,
423897,
423898,
423899,
423900,
},
["Globo Ripristinato"] = {
423408,
},
["Busta"] = {
423412,
},
["Turbine Ardente"] = {
423417,
423423,
},
["Bocciolo di Amirdrassil"] = {
423418,
426678,
426718,
426726,
429204,
},
["Enigmentale"] = {
423425,
},
["[DNT] Despawn Player Clones"] = {
423426,
},
["[DNT] Despawn Area Triggers"] = {
423430,
435579,
},
["Armonia del Chi"] = {
423439,
423458,
448392,
448554,
448555,
457013,
457110,
},
["Ripristinato"] = {
423447,
},
["Sonno Lenitivo"] = {
423469,
},
["Dardo Attizzamicce"] = {
423479,
425674,
428043,
441035,
},
["Montone Arrosto"] = {
423483,
},
["Concord Observatory - Attune Scene [DNT]"] = {
423486,
},
["Concord Observatory - Attune Scene COMPLETE [DNT]"] = {
423487,
},
["Ondata Bruciante"] = {
423491,
},
["[DNT] Horseman Skybox"] = {
423493,
},
["Botta Cerosa"] = {
423498,
},
["Appunti di Eadward"] = {
423499,
},
["Botta Selvaggia"] = {
423501,
427955,
},
["[DNT] Relic Liftoff"] = {
423502,
},
["Combustione Finale"] = {
423503,
},
["Cavalcatempesta Corazzato di Algar Nero e Rosso"] = {
423504,
},
["[DNT]Vyranoth Ping Cinder Summit"] = {
423505,
},
["Cavalcatempesta Corazzato di Algar Oro e Blu"] = {
423506,
},
["Cavalcatempesta Corazzato di Algar Argento e Giallo"] = {
423507,
},
["Cavalcatempesta Corazzato di Algar Bronzo e Viola"] = {
423508,
},
["Riverenza Sacra"] = {
423510,
427810,
},
["Ricaduta Bruciante"] = {
423511,
423512,
423514,
430416,
},
["Annuncio Storico Onorario"] = {
423513,
},
["[DNT] Iskaara Tuskar Spirit - Chef Aura"] = {
423515,
},
["Miccia Bruciante"] = {
423517,
},
["Sollevamento Grande Toposcaglia"] = {
423518,
},
["Spazzata dell'Agonia"] = {
423523,
},
["Sostenuto dalla Pioggia"] = {
423525,
},
["[DNT] Award Kill Credit Periodic"] = {
423526,
},
["Incurabilità Angosciata"] = {
423529,
},
["Lamento Tormentato"] = {
423531,
},
["Sussurri Deboli del Sogno"] = {
423532,
},
["Elementalmente Potenziato!"] = {
423533,
},
["[DNT] Spawn Sentinel Ghost"] = {
423535,
},
["Sussurri Tangibili del Sogno"] = {
423537,
},
["Schianto Instabile"] = {
423538,
429907,
443838,
},
["DNT Blob Vehicle - Riding"] = {
423540,
},
["Folata Bizzarra"] = {
423548,
423551,
},
["Salto Lento PvP"] = {
423554,
424642,
},
["[DNT]Ping Vyranoth and Protos to Fly Away - Final"] = {
423555,
},
["[DNT] 10.2.5 AA - Traitor's Rest - Cancel RUNE Analysis"] = {
423563,
},
["[DNT] Heal Flower Visual"] = {
423565,
},
["Mantello Ombroso"] = {
423566,
},
["Blocker Trigger"] = {
423567,
},
["Frenesia Demoniaca"] = {
423576,
1294770,
1294774,
},
["Lasciare Tracce"] = {
423578,
423581,
},
["Marchio Demoniaco"] = {
423583,
423584,
427216,
},
["Demonio della Rovina"] = {
423585,
},
["Echi dell'Ira"] = {
423590,
},
["[DNT] Abandon Quest: Teleport to Top of Shadow Hold"] = {
423594,
},
["[DNT] Area Trigger: Maiev Point At Me"] = {
423595,
423681,
},
["[DNT] Guardian: Teleport to Demon Creator"] = {
423597,
},
["Seme Fiammeggiante"] = {
423598,
423720,
},
["[DNT] Seed of Amirdrassil - Pickup Trigger"] = {
423599,
},
["Seme di Amirdrassil"] = {
423601,
423700,
423702,
423709,
429858,
429861,
429862,
430293,
},
["[DNT] Teleport: Back to Safety"] = {
423603,
423604,
},
["Trasporto Zuppa"] = {
423616,
},
["Esplosione del Vildardo"] = {
423619,
},
["Evocazione: Vildardo"] = {
423620,
},
["Distribuzione della Zuppa"] = {
423622,
424586,
424591,
},
["Barra dell'Energia del Cavalcadraghi"] = {
423624,
},
["[DNT/UNUSED] Kill Credit"] = {
423625,
},
["Summon Firehawk Strafe [DNT]"] = {
423630,
},
["Pozione del Cammino Acquatico Instabile"] = {
423637,
472467,
472470,
},
["Pepe Festivo"] = {
423638,
423641,
423674,
423698,
},
["Cosmetic Aura: Denizens 1 [DNT]"] = {
423644,
},
["Inganno Elegante"] = {
423647,
},
["Espulsione Esplosiva"] = {
423648,
423650,
423651,
},
["Residuo Radioso"] = {
423652,
430843,
431966,
433279,
},
["Frenesia di Smeraldo"] = {
423657,
},
["Ping Flamethrower Target [DNT]"] = {
423658,
},
["Frenesia di Smeraldo Superiore"] = {
423659,
},
["Frenesia di Smeraldo Massiccia"] = {
423660,
},
["Manto Saldo"] = {
423662,
},
["Impatto Schiantante"] = {
423663,
},
["Ignore"] = {
423666,
},
["[DNT] Area Trigger: Controller Spell"] = {
423667,
1226223,
1226224,
},
["On Fire [DNT]"] = {
423671,
},
["Minor Finds - Artifact Transformation Controller [DNT]"] = {
423672,
},
["Minor Finds - Kill Credit Controller [DNT]"] = {
423673,
},
["[DNT] Reveal Hr'qoth"] = {
423675,
},
["Piede Lesto"] = {
423683,
},
["[DNT] Local Event"] = {
423684,
},
["Stremato"] = {
423695,
},
["[DNT] AHHHH"] = {
423696,
},
["Fardello del Sogno"] = {
423697,
425323,
},
["Tormento Fiorente"] = {
423699,
428628,
},
["Mistura Superiore"] = {
423701,
},
["Mira Infallibile"] = {
423703,
424254,
},
["Scintille Roventi"] = {
423711,
423712,
423713,
423715,
426150,
},
["Mezzo-Ricordo del Sovronirico"] = {
423721,
},
["Light Maintain Aura - Kyron Warstone"] = {
423723,
},
["Light Trigger - Lamplighter"] = {
423724,
},
["Tormento della Morte"] = {
423726,
423760,
1240364,
},
["Raffica di Dardi della Rovina"] = {
423734,
1251989,
},
["Benedizione di Athianne"] = {
423735,
423742,
423744,
},
["Forgiatura Ascia"] = {
423736,
},
["[DNT]Barrier Primalist Random Fire Missiles"] = {
423740,
},
["Spawn Spell - Artifact Bunny 1[DNT]"] = {
423743,
427027,
427194,
},
["Creazione Pugnale dei Cantaspine"] = {
423747,
423748,
423749,
},
["Proximity Discovery - Highlight Aura [DNT]"] = {
423750,
},
["[DNT] Discovered 50%"] = {
423752,
},
["Detonazione Dispersiva"] = {
423753,
423768,
},
["[DNT] Discovered 33%"] = {
423756,
},
["Presa Sovronirica"] = {
423764,
},
["Combustione di Fuocombroso"] = {
423765,
},
["Colpi Fratturanti"] = {
423766,
},
["Sostituzione Nome"] = {
423767,
423769,
423776,
},
["Phase Shift Normal"] = {
423770,
},
["E Muori"] = {
423777,
},
["Portable Party Platter Desserts (DNT)"] = {
423780,
},
["[DNT] Arena Phase Shift Normal"] = {
423782,
},
["Test Aura"] = {
423784,
466639,
1236549,
1270729,
1270730,
},
["[DNT]Suzska Water Missile to Random Target"] = {
423791,
},
["Favore di Tyr"] = {
423792,
},
["[DNT]Periodic Trigger - Suzska Water Missiles"] = {
423794,
},
["Oggetti Essenziali da Festa"] = {
423797,
},
["[DNT]Buri Wind Missile to Random Target"] = {
423799,
},
["[DNT]Periodic Trigger - Buri Wind Missiles"] = {
423800,
},
["Evocazione: Cervo"] = {
423806,
},
["[DNT]Center Visual"] = {
423810,
},
["Rottura Ragnatela"] = {
423816,
440399,
440426,
460426,
},
["Cosmetic - WAGuard03 Breakable"] = {
423818,
},
["Radici di Carbone Striscianti"] = {
423820,
423822,
},
["Barriera Prismatica di Massa di Khadgar"] = {
423821,
},
["[DNT] Nightmare"] = {
423823,
},
["Metamorfosi Irritante di Khadgar"] = {
423831,
},
["Radici Vincolanti dell'Arcidruido"] = {
423840,
},
["Squartamento Verdeggiante"] = {
423842,
429798,
},
["[DNT] Nymue RP Approach"] = {
423855,
},
["Annullamento Tasto Salta e Scatta"] = {
423859,
},
["Conoscenza dei Flussi Temporali"] = {
423860,
471543,
1229052,
1258529,
1269517,
},
["Maestria dei Flussi Temporali"] = {
423861,
471544,
1229050,
1258528,
1269518,
},
["Difensori Sovramici"] = {
423865,
},
["Set Health 80%, No Regen - Self [DNT]"] = {
423866,
},
["Cervonirico Fiorente"] = {
423871,
},
["Cleanup After Cutscene TTT [DNT]"] = {
423872,
},
["Cervonirico Toccasole"] = {
423873,
},
["Evocazione: Custode della Primavera"] = {
423875,
},
["Evocazione: Supporto dell'Inverno"] = {
423876,
},
["Cervonirico Riacceso"] = {
423877,
},
["Marchio di Q'onzu"] = {
423878,
423895,
},
["Turbine Contagioso"] = {
423879,
},
["Custode della Primavera"] = {
423880,
423881,
},
["Overload Test Deposit"] = {
423882,
},
["Che sonno..."] = {
423887,
423889,
},
["Cervonirico Lunare"] = {
423891,
},
["[DNT] Gotcha!"] = {
423892,
423922,
},
["Luce Piccola"] = {
423901,
},
["Supporto dell'Inverno"] = {
423902,
423903,
},
["Boccioli del Sogno Danzanti"] = {
423905,
423906,
},
["Balzo Enorme (Frontale, Largo)"] = {
423911,
},
["_QID76398 Accept Spell [DNT]"] = {
423913,
},
["Cancel Maintain Summon [DNT]"] = {
423914,
425163,
428801,
444465,
},
["Ti ho preso!"] = {
423918,
454821,
454830,
},
["Roccia Preferita di Moragh"] = {
423920,
423932,
},
["Piuma Verdeggiante di Ori"] = {
423921,
424141,
},
["Zanna di Zannacupa Frenetica"] = {
423923,
423925,
},
["Runa di Crinierombra"] = {
423926,
424173,
424175,
424177,
},
["Pizzico di Magia del Sogno"] = {
423927,
},
["Both _QID76389/76398 Complete [DNT]"] = {
423928,
},
["_QID76398 Complete Spell [DNT]"] = {
423929,
},
["Pozza di Cera"] = {
423931,
423934,
},
["10.2.0 [VCO] Frozen Area Decal - IGC"] = {
423938,
},
["Colla del Tessitela"] = {
423940,
},
["Sferzata Avvelenata"] = {
423941,
},
["Balzo Enorme (Frontale, Largo, Altro)"] = {
423943,
},
["Balzo Enorme (Frontale, Largo, Area)"] = {
423944,
},
["[DNT] Remove Auras"] = {
423946,
},
["Condivisione Erbonirica Lacera"] = {
423947,
},
["[DNT] Deputize Player - Leatherworking"] = {
423948,
423962,
},
["In Sella al Fuoco d'Artificio"] = {
423949,
423955,
424049,
},
["Balzo Enorme (Frontale, Dritto)"] = {
423950,
},
["Cilecca!"] = {
423951,
},
["Balzo Enorme (Frontale, Cilecca)"] = {
423952,
},
["[DNT] Deputize Player - Enchanting"] = {
423961,
423977,
},
["Eremita del Crepuscolo"] = {
423963,
},
["Kill Credit for Gnarlroot [DNT]"] = {
423964,
},
["Erbonirica Lacera"] = {
423965,
},
["Cosmetic - Void Lightning"] = {
423968,
423969,
},
["<DNT> Hat"] = {
423970,
423971,
},
["Ombrovincolo"] = {
423972,
424931,
424946,
424947,
429906,
},
["Vincolo d'Ombra Teso"] = {
423973,
423974,
424812,
424830,
424832,
424843,
424844,
},
["Ombrofuoco Ruggente"] = {
423975,
},
["Condivisione Note di Shalasar"] = {
423976,
},
["Compagno di Studi: Macchia di Cenere Radiosa"] = {
423978,
},
["Ripulitura Q"] = {
423984,
432386,
},
["Salvataggio Q"] = {
423987,
},
["Rimozione Occultamento Q"] = {
423988,
},
["Menu Epico Q"] = {
423989,
},
["Menu Raro Q"] = {
423990,
},
["Menu Comune Q"] = {
423991,
},
["Scarico del Sogno"] = {
423993,
423994,
428480,
428481,
},
["[DNT] Infectious Whirl, Other"] = {
423996,
},
["Contributo Q"] = {
423998,
424001,
},
["[DNT] Hide"] = {
423999,
},
["Sporogenesi"] = {
424002,
424003,
424773,
},
["Signore del Fuoco Vincolato alle Rune"] = {
424009,
},
["Channel: Herbalism Loop Cosmetic [DNT]"] = {
424014,
},
["Vicino a un Anello della Corsa"] = {
424018,
},
["Canalizzazione Natura Infuocata"] = {
424020,
},
["Stendardo della Celebrazione Raggelante"] = {
424022,
424023,
},
["Impugnatura di Spore Luminose Simbiotiche"] = {
424024,
425065,
425077,
427446,
429135,
},
["[DNT] Sparkle Ring Visual"] = {
424025,
},
["Gestione Cavalcature"] = {
424026,
},
["Tracciamento Stato Volo su Cavalcatura"] = {
424027,
},
["Semonirico Senza Età"] = {
424029,
424031,
424042,
},
["Lancio Globo del Potere"] = {
424032,
},
["Lancio Globo del Potere Massiccio"] = {
424033,
},
["<DNT> Health"] = {
424038,
424040,
},
["Segnale Personale"] = {
424043,
441851,
453346,
1288334,
},
["Vantaggio Subdolo"] = {
424044,
},
["[DNT] Poly Lockout"] = {
424048,
},
["Filo di Delizie"] = {
424051,
},
["Manto di Sognagufo"] = {
424056,
424408,
},
["Chiaro di Luna Sconfinato"] = {
424058,
425206,
425217,
425219,
428682,
},
["[DNT]Area Trigger Visuals - Green Column of Light"] = {
424059,
},
["Cattura!"] = {
424061,
1226225,
1271084,
},
["Vantaggio Subdolo (Fendenti Furiosi)"] = {
424066,
},
["Tutorial Menu"] = {
424068,
424098,
424099,
},
["Kris Ardente di Fystia"] = {
424073,
424075,
},
["Sfregiata dalle Fiamme"] = {
424074,
},
["Vantaggio Subdolo (Vortice di Lame)"] = {
424080,
},
["Vantaggio Subdolo (Scarica d'Adrenalina)"] = {
424081,
},
["Saltarazzi di Mimiron"] = {
424082,
},
["Fusione del Saltarazzi"] = {
424084,
},
["DNT Mimiron's Booster Part"] = {
424085,
},
["Contusione Possente"] = {
424086,
1307116,
},
["Salute in Percentuale"] = {
424088,
},
["DNT Lightning Thief Despawn Visual"] = {
424093,
},
["Rilevazione Nemici"] = {
424096,
},
["Set: Fardelli Temporali"] = {
424097,
},
["Sollievo dall'Oscurità"] = {
424100,
},
["10.1.5 Secrets - Toast - Found Clue"] = {
424103,
424232,
},
["Rigenerazione del Vigore Accelerata"] = {
424104,
},
["Radice di Fuoco"] = {
424105,
424107,
},
["Location Marker Visibility Aura [DNT]"] = {
424109,
},
["Luna Eterna"] = {
424113,
},
["Cancel Location Marker Visibility Aura [DNT]"] = {
424114,
},
["[DNT] Rooted"] = {
424116,
424121,
},
["Nessun Nemico Rimasto"] = {
424117,
},
["Nexus Point - BLUE ARROW and HEXAGON Marker [DNT]"] = {
424119,
},
["Evocazione: Zombi di Luce"] = {
424122,
425021,
},
["Ricordo di Ursoc"] = {
424123,
424125,
424273,
424475,
},
["Sentiero del Cacciatore delle Maree"] = {
424142,
},
["WoW Remix: Mists of Pandaria"] = {
424143,
},
["Annunci di Fyrakk"] = {
424150,
},
["Sentiero degli Orrori Antichi"] = {
424153,
},
["Trance di Smeraldo"] = {
424155,
424402,
},
["Ricordo di L'ghorek"] = {
424157,
424158,
424231,
},
["Assalti Lampo"] = {
424161,
},
["Sentiero del Signore dell'Incubo"] = {
424163,
},
["Rabbia Congelante"] = {
424165,
},
["Trasporto Carrello Minerario dei Terrigeni"] = {
424166,
424383,
},
["Sentiero dell'Esilio del Cuore"] = {
424167,
},
["NOODLING NOT FINAL - Summon Artifact Bunny 1 [DNT]"] = {
424171,
},
["NOODLING NOT FINAL - Maintain Artifact Bunny 1 [DNT]"] = {
424172,
},
["Eruzione Tempestosa"] = {
424174,
},
["Schianto Antico"] = {
424176,
},
["Sentiero della Tomba Dorata"] = {
424187,
},
["Restraining Ancient - Right Hand [DNT]"] = {
424188,
1286051,
},
["Sentiero del Tempo Distorto"] = {
424197,
},
["NOODLING NOT FINAL - Summon Artifact Bunny 2 [DNT]"] = {
424200,
},
["NOODLING NOT FINAL - Maintain Artifact Bunny 2 [DNT]"] = {
424204,
},
["NOODLING NOT FINAL - Summon Monster Bunny 1 [DNT]"] = {
424206,
},
["NOODLING NOT FINAL - Maintain Monster Bunny 1 [DNT]"] = {
424207,
},
["Lancia delle Selve"] = {
424213,
424214,
},
["Benedizione di L'ghorek"] = {
424215,
424216,
},
["Rabbia Bruciante"] = {
424218,
424221,
424222,
},
["Applicazione Succo di Frutta"] = {
424219,
},
["Barriera d'Ombrofuoco"] = {
424224,
424226,
},
["Pizzico di Magia del Sogno: Cervonirico"] = {
424228,
},
["Immagine Errata"] = {
424229,
},
["Immagine Corretta"] = {
424230,
},
["Esplosione Cauterizzata"] = {
424233,
424255,
},
["Set: Fardelli Temporali (B)"] = {
424247,
},
["Impostazione Mappa Chiave del Potere: Trono delle Maree"] = {
424249,
},
["[DNT] Trigger Despawn - Cultist and Self"] = {
424257,
},
["Shadowflame Corpse Fire [DNT]"] = {
424262,
},
["Restraining Ancient - Left Hand [DNT]"] = {
424263,
1286049,
},
["Restraining Ancient - Chest Back [DNT]"] = {
424264,
1286047,
},
["Restraining Ancient - Chest Front [DNT]"] = {
424265,
1286048,
},
["Restraining Ancient - Breath [DNT]"] = {
424266,
1286046,
},
["Restraining Ancient - Mammoth [DNT]"] = {
424267,
1286045,
},
["[DEBUG] Noxious Blossoms"] = {
424268,
},
["Scivolosità"] = {
424269,
},
["Pizzico di Magia del Sogno: Orsorunico"] = {
424272,
},
["Pizzico di Magia del Sogno: Felceartiglio"] = {
424274,
},
["Pizzico di Magia del Sogno: Fieronirica"] = {
424275,
},
["Pizzico di Magia del Sogno: Sognartiglio"] = {
424276,
},
["PvP Rune Feather Visual (New)"] = {
424279,
},
["Salvataggio del Sognartiglio"] = {
424281,
},
["[DNT] Summon Sabertooth"] = {
424282,
},
["Passive"] = {
424283,
},
["Furia Rovente"] = {
424285,
},
["[DNT] Ballista Handles"] = {
424286,
},
["Lungimiranza"] = {
424293,
},
["Spinta della Balista"] = {
424294,
},
["[DNT] Push the Ballista - +1 Stack"] = {
424295,
},
["[DNT] Push the Ballista - -1 Stack"] = {
424296,
},
["Mantello Caldo di Henri"] = {
424297,
424316,
},
["[DNT] Eject Player"] = {
424298,
},
["[DNT] Plant Poems - Set 1 - Random"] = {
424300,
},
["[DNT] Client Scene: Dracthyr Reconciliations Capper"] = {
424304,
},
["[DNT] Opening"] = {
424305,
427979,
427982,
},
["[DNT] Ancient Freed"] = {
424306,
},
["Despawn Cleanup [DNT]"] = {
424311,
426907,
},
["Friendly Fire Protection Aura [DNT]"] = {
424312,
},
["Ombrofuoco Famelico"] = {
424320,
424324,
},
["Fiamma Esplosiva"] = {
424322,
426770,
426773,
426779,
469604,
},
["Tessitore del Fato"] = {
424325,
443374,
443568,
1219422,
1240695,
},
["Throw Wax [DNT]"] = {
424330,
},
["Artiglieria Arcana"] = {
424331,
424624,
},
["Consecrating Light [DNT]"] = {
424332,
},
["Carrello Minerario Arrugginito"] = {
424333,
424335,
},
["Batteria Arcana"] = {
424334,
1218253,
1218256,
},
["Kill Credit for Elderbranch [DNT]"] = {
424337,
},
["Sacchetto di Artigli Dolci"] = {
424341,
},
["Kill Credit for Cloudsong [DNT]"] = {
424349,
},
["[DNT] Freeze Thomas Guardian"] = {
424351,
},
["Raffica di Fuoco del Terrore"] = {
424352,
424355,
424366,
426106,
426108,
},
["[DNT] Clear Warden Aura"] = {
424356,
},
["[DNT] Spawn Area Trigger"] = {
424360,
441639,
456069,
},
["Kill Credit for Shadebough [DNT]"] = {
424365,
},
["BattleRoar>Cower [DNT]"] = {
424374,
},
["Sparring Aura: BattleRoar [DNT]"] = {
424375,
},
["Flusso Congelante"] = {
424379,
424384,
},
["Ordine Indomabile"] = {
424385,
424388,
},
["Eruzione della Scarica di Cera"] = {
424387,
424389,
424393,
},
["Shadebough Knockback [DNT]"] = {
424390,
},
["Fiamme Erranti"] = {
424391,
424396,
424398,
424415,
424416,
424418,
430285,
430286,
430287,
471953,
471957,
471992,
474731,
1223999,
},
["[DNT] Conifera's Fishing Pole"] = {
424404,
},
["Artiglio dell'Invocatore delle Spine"] = {
424406,
425177,
},
["Ordine Indomabile(Altro, Lento)"] = {
424409,
},
["Ordine Indomabile(Altro, Medio)"] = {
424412,
},
["Ordine Indomabile(Altro, Veloce)"] = {
424413,
},
["Ordine Indomabile(Cattura)"] = {
424417,
},
["Brace Detonante"] = {
424420,
},
["Scarica dell'Eruzione di Cera"] = {
424422,
},
["Assalto in Affondo"] = {
424423,
424425,
424426,
},
["[DND] Proc Kill response from followers"] = {
424427,
},
["[DNT]Aura for Vyranoth Phasing"] = {
424434,
},
["[DNT]Cancel aura for Vyranoth Phasing"] = {
424435,
},
["[DNT] Aura"] = {
424441,
463190,
463755,
},
["Manufatto Esplosivo"] = {
424444,
433283,
433681,
435478,
},
["[DNT]Suzska Fly to Buri Event Spell"] = {
424452,
},
["Rinforzi dell'Oscuramento"] = {
424454,
},
["Tempesta di Braci"] = {
424460,
424462,
424463,
424466,
424467,
454744,
},
["Bacino Mareale"] = {
424461,
424464,
},
["Corno Drosputo"] = {
424465,
426751,
426752,
426753,
},
["Imboscata dell'Ammiratore"] = {
424471,
424478,
424483,
},
["[DNT] Q03 Disconnect Protection - Horseman Returns"] = {
424473,
},
["Fieronirica del Vespro d'Ombra"] = {
424474,
},
["Fieronirica della Notte Invernale"] = {
424476,
},
["Fieronirica del Sole Serale"] = {
424479,
},
["Fieronirica della Fioritura Mattutina"] = {
424482,
},
["Anu'relos, Guida della Fiamma"] = {
424484,
},
["<DNT> Power Essence"] = {
424488,
424831,
},
["Sventramento d'Ombra"] = {
424491,
431297,
},
["Kill Credit for Air Defense Pylon 1 [DNT]"] = {
424500,
},
["Kill Credit for Air Defense Pylon 2 [DNT]"] = {
424501,
},
["Kill Credit for Air Defense Pylon 3 [DNT]"] = {
424502,
},
["[DNT] Whirlpool"] = {
424503,
},
["Scisma"] = {
424509,
},
["Aspirazione della Fiamma"] = {
424510,
},
["Paladin Retribution 10.2 Class Set 2pc"] = {
424513,
},
["[DNT] Water Trail"] = {
424514,
},
["[DNT] Disconnect Test - Conversation"] = {
424515,
},
["Grado 2"] = {
424519,
448922,
461220,
1260942,
1260943,
1260944,
1286723,
1321496,
1321497,
},
["Risveglio dell'Inviato"] = {
424524,
},
["Drospo Cornuto Frenetico"] = {
424528,
424585,
},
["Spedizione di Altofiore"] = {
424529,
},
["Prevenzione Carica Statica"] = {
424531,
},
["Bestia Lunare Malvagia"] = {
424534,
424535,
},
["Spedizione di Erbe Pregiate"] = {
424538,
},
["Draco del Gladiatore Draconico"] = {
424539,
},
["Completo Formale del Capitano dei Cieli"] = {
424542,
},
["[DNT] Disconnect Test - Clones"] = {
424543,
},
["Completo da Mascherata del Capitano dei Cieli"] = {
424544,
},
["Colpo di Torcia"] = {
424546,
},
["Dream Bolt - Impact [DNT]"] = {
424549,
},
["Propulsione Putrida"] = {
424551,
424560,
},
["Propulsione Puzzosa"] = {
424552,
424555,
},
["Canalizzazione della Mediazione del Fuoco"] = {
424559,
},
["Ghianda Esplosiva"] = {
424565,
425245,
},
["Lancio Ghianda"] = {
424566,
425246,
},
["Cestino di Ghiande Esplosive"] = {
424568,
425247,
},
["Paladin Retribution 10.2 Class Set 4pc"] = {
424572,
},
["Brace di Soppressione"] = {
424579,
},
["Crescita Ardente"] = {
424581,
424712,
426207,
427339,
},
["[DNT] Toy Racing Cleanup"] = {
424583,
},
["Sferzata Frenetica"] = {
424584,
1258391,
},
["Luna Minore"] = {
424588,
},
["Sanzione Iraconda"] = {
424590,
},
["[DNT] Root 2 Seconds"] = {
424593,
},
["Grazia della Foresta"] = {
424599,
},
["Colpo Velenoso"] = {
424600,
1221948,
1287629,
},
["Bakar Spinoso Marrone"] = {
424601,
},
["[DNT] Wall"] = {
424604,
},
["Taivan"] = {
424607,
457317,
},
["[PH] White-Furred Bakar"] = {
424608,
},
["[PH] Yellow-Furred Spiky Bakar"] = {
424610,
},
["[PH] YellowBlack-Furred Bakar"] = {
424611,
},
["Collegamento della Matrice"] = {
424620,
424623,
},
["Ataanya Welding [DNT]"] = {
424633,
},
["[PH] Torch Area Trigger"] = {
424639,
},
["Nel Panico!"] = {
424650,
},
["Spawn Spell - Artifact Bunny 2 [DNT]"] = {
424651,
427199,
},
["[DNT]Akritai Kagan Power Bar Color"] = {
424652,
},
["[DNT]Akritai Kagan Energy"] = {
424653,
},
["[DNT]Amira Devrim Energy"] = {
424656,
},
["[DNT]Tarkan Dogu Energy"] = {
424657,
},
["[DNT]Elina Eser Energy"] = {
424658,
},
["[DNT]Amira Devrim Power Bar Color"] = {
424659,
},
["[DNT]Tarkan Dogu Power Bar Color"] = {
424660,
},
["[DNT]Elina Eser Power Bar Color"] = {
424661,
},
["[DNT] Racing Flourish"] = {
424667,
},
["Eroe di Ser Andestrasz"] = {
424668,
},
["Campione di Ser Andestrasz"] = {
424669,
},
["[DNT] Tracing Flourish"] = {
424670,
},
["Bolla Scoppiata"] = {
424673,
},
["Eccesso Ferino"] = {
424687,
424822,
424835,
},
["Cura dei Funghi"] = {
424688,
424692,
},
["Esame Frutta"] = {
424691,
424693,
},
["Spedizione di Serevite"] = {
424694,
},
["Spedizione di Draconium"] = {
424695,
},
["Calma dello Spirito"] = {
424702,
},
["Pugnalate Malvagie"] = {
424704,
424710,
},
["Richiamo Sognartiglio"] = {
424705,
424707,
},
["Marchio di D'ore"] = {
424717,
},
["[DNT] 10.2.0 Mount Unlock - Druidic Totem - Remove Corrupting Flames"] = {
424722,
},
["Apparizione Skarden"] = {
424723,
424725,
424758,
424866,
447230,
448154,
451728,
},
["Fiasca di Fyrakk"] = {
424727,
},
["Curaradici Stordito"] = {
424729,
},
["Estrazione Succo di Frutta"] = {
424730,
},
["Braciere degli Auchenai"] = {
424731,
424733,
},
["Spedizione di Pelli"] = {
424736,
},
["Corruzione Caotica"] = {
424737,
424739,
424766,
461976,
462418,
},
["Spore Infettive"] = {
424738,
424741,
424750,
440185,
440187,
},
["[DNT] Summon Daughter BACKUP"] = {
424740,
},
["Comandante del Campo di Battaglia"] = {
424742,
424840,
},
["Candles Lit [DNT]"] = {
424745,
424747,
},
["Large Candle 1 [DNT]"] = {
424751,
},
["Medium Candle 1 [DNT]"] = {
424753,
},
["Small Candle 1 [DNT]"] = {
424754,
},
["Pollice Verde"] = {
424757,
424911,
439871,
1221172,
1270565,
},
["Riddle A Correct [DNT]"] = {
424763,
},
["Riddle A Wrong [DNT]"] = {
424764,
},
["Large Candle 2 [DNT]"] = {
424768,
},
["Large Candle 3 [DNT]"] = {
424769,
},
["Santuario Luce di Candela"] = {
424772,
},
["Medium Candle 2 [DNT]"] = {
424774,
},
["Medium Candle 3 [DNT]"] = {
424776,
},
["Medium Candle 4 [DNT]"] = {
424778,
},
["Small Candle 2 [DNT]"] = {
424780,
},
["Small Candle 3 [DNT]"] = {
424782,
},
["Grant Kill Credit: Riddle (any) [DNT]"] = {
424784,
},
["Attacco al Bersaglio"] = {
424786,
},
["Richiamo Morsicatore"] = {
424789,
424790,
},
["Prugna Spinosa"] = {
424792,
424802,
424813,
},
["Incendio Lunare"] = {
424793,
424808,
424819,
425796,
},
["Raggio Rifrangente"] = {
424795,
424805,
448207,
452738,
464888,
},
["Cerbiatta Bruciata"] = {
424796,
},
["Vulnerabilità Caotica"] = {
424797,
},
["Eruzione Rigonfia"] = {
424798,
},
["Gonfiore Instabile"] = {
424801,
},
["Fiery Metamorphosis - PUBLIC - do not display auras [DNT]"] = {
424806,
},
["Spedizione di Stoffa"] = {
424810,
},
["Trasporto Cera"] = {
424814,
},
["Collisione ad Alta Velocità"] = {
424815,
424817,
424818,
424821,
},
["Lancio Cera"] = {
424816,
450330,
},
["Spedizione di Cibo"] = {
424823,
},
["Piume Fiammeggianti"] = {
424825,
},
["Piuma Fiammeggiante"] = {
424826,
424827,
424828,
424829,
},
["Ricordi Torturanti"] = {
424833,
},
["Spawn Bosses [DNT]"] = {
424834,
},
["Cosmetic Aura: Dragons 1 [DNT]"] = {
424839,
},
["Legame Spiravincolo"] = {
424845,
424917,
},
["Mangiasogni"] = {
424846,
},
["Visioni dell'Aldilà"] = {
424847,
426515,
427403,
},
["Sogni Sfrenati"] = {
424848,
425243,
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
["Maestosità Colossale"] = {
424852,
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
["Rifornimenti Impilati in Fretta"] = {
424858,
424859,
424860,
424873,
424874,
424875,
424880,
424894,
},
["Riddle B Correct [DNT]"] = {
424861,
},
["Riddle B Wrong [DNT]"] = {
424862,
},
["Minor Finds - Monster Transformation Controller [DNT]"] = {
424865,
},
["Minor Finds - Rock Transformation Controller [DNT]"] = {
424867,
},
["Riddle C Correct [DNT]"] = {
424868,
},
["[DNT] AI Cast Cover"] = {
424869,
424878,
424928,
425761,
},
["Riddle C Wrong [DNT]"] = {
424870,
},
["Verdure del Sogno Leggere"] = {
424871,
},
["Spedizione di Khaz'gorite"] = {
424876,
},
["Lumaca alle Tre Spezie"] = {
424877,
},
["Frantumatore della Terra"] = {
424879,
448218,
448220,
},
["Spedizione di Cuoio"] = {
424881,
},
["Cart Ride Dummy Aura [DNT]"] = {
424882,
428805,
428806,
428807,
428815,
},
["Lancia di Viticci"] = {
424890,
424891,
424897,
424944,
424950,
424954,
},
["Spawn Spell - Monster Bunny 1 [DNT]"] = {
424898,
427032,
427205,
},
["Spedizione di Corifene delle Isole"] = {
424899,
},
["Spawn Spell - Monster Bunny 2 [DNT]"] = {
424900,
427034,
427207,
},
["Spiravincolo Stretto"] = {
424902,
},
["Spuntone Instabile"] = {
424903,
424908,
424909,
448195,
452161,
},
["Amato"] = {
424912,
1236669,
},
["Spawn Spell - Rock Bunny [DNT]"] = {
424914,
427036,
427213,
},
["Riddle D Correct [DNT]"] = {
424915,
},
["Bomba d'Ombrofuoco"] = {
424920,
424960,
425300,
425313,
425316,
430034,
},
["Riddle E Correct [DNT]"] = {
424922,
},
["Riddle F Correct [DNT]"] = {
424923,
},
["Riddle G Correct [DNT]"] = {
424926,
},
["Scodella di Zuppa Abbondante"] = {
424927,
},
["Riddle H Correct [DNT]"] = {
424929,
},
["Cosmetic Aura: FISH [DNT]"] = {
424938,
},
["Rilascio Frutta"] = {
424942,
424943,
},
["Amplificazione Danni"] = {
424949,
},
["Ride Taxi [DNT]"] = {
424952,
426358,
438989,
457039,
457082,
460642,
461247,
},
["Armata del Drago Solitario"] = {
424955,
},
["Candela Incantata"] = {
424956,
438363,
},
["Schiacciamento della Realtà"] = {
424958,
425113,
451843,
451868,
},
["Spirito delle Spine"] = {
424965,
},
["Venti della Stoltezza"] = {
424974,
},
["Tattiche del Sogno"] = {
424975,
},
["Protezione di Merithra"] = {
424985,
},
["Corona di Fiamme"] = {
424986,
1312160,
1312163,
1312164,
1312185,
},
["Niente"] = {
424987,
},
["[DNT]Mellek Energy"] = {
424995,
},
["[DNT]Mellek Power Bar Color"] = {
424996,
},
["Interruzione Ricerca Seme del Sogno"] = {
425000,
},
["[DNT]Summon Light Zombie Ping"] = {
425019,
},
["Erbonirica Ripristinata"] = {
425023,
425024,
},
["Sfogo Furioso"] = {
425025,
},
["Frenesia Immolante"] = {
425033,
425034,
},
["Detonazione di Fili"] = {
425038,
425039,
426147,
426154,
},
["faerie knock up [DNT]"] = {
425041,
},
["Ondata di Spore"] = {
425042,
},
["Tregua di Velen"] = {
425046,
425049,
1240363,
},
["Gravità Oscura"] = {
425048,
425052,
426160,
},
["Appassionato di Ninne Nanne"] = {
425051,
},
["[DNT] Join the Fight!"] = {
425053,
425058,
},
["[DNT] Plant Jokes - Set 2 - Random"] = {
425056,
},
["[DNT] Plant Poems - Set 2 - Random"] = {
425057,
},
["[DNT] Dummy Hit"] = {
425059,
},
["Contusione Caricata d'Ombra"] = {
425062,
},
["[DNT] 10.2.0 Mount Unlock - All Stages - 120 Hours"] = {
425064,
},
["Creazione Cera"] = {
425076,
425331,
428231,
443864,
443869,
},
["Cera"] = {
425084,
},
["Cosmetic Aura: TREE  [DNT]"] = {
425086,
},
["Trasportato da Q'onzu"] = {
425087,
},
["Residuo d'Ombrofuoco"] = {
425093,
425368,
1266976,
},
["Grant Kill Credit: Skip Riddles [DNT]"] = {
425097,
},
["[DNT] Send Event for Vyranoth to Fly"] = {
425104,
425105,
},
["Uccelli Gemelli"] = {
425109,
},
["Mia Candela!"] = {
425116,
438654,
},
["Raffica di Semi"] = {
425117,
425118,
},
["Apparizione di Cera"] = {
425123,
443872,
},
["Transform into sprite [DNT]"] = {
425125,
},
["Piuma Fatata di Q'onzu"] = {
425126,
},
["Recuperato di Recente"] = {
425128,
},
["Immagine dell'Intruso"] = {
425129,
},
["Cosmetic - Q'onzu Disappear [DNT]"] = {
425130,
},
["Restituzione Elemento Risolto"] = {
425135,
},
["Ricreazione Equipaggiamento"] = {
425136,
425137,
425138,
425139,
425140,
425142,
425143,
434019,
471040,
471041,
471042,
471043,
471044,
471045,
471046,
471047,
},
["Test WS Replacement"] = {
425150,
},
["Ruggito Galvanizzante"] = {
425152,
},
["Marchio Radiante"] = {
425156,
},
["Maintain Summons [DNT]"] = {
425157,
463219,
},
["Dummy Ping - Done [DNT]"] = {
425159,
},
["Trigger Spell, Controller [DNT]"] = {
425160,
},
["Sky Battle Time [DNT]"] = {
425161,
},
["Dummy Aura, validates client scene [DNT]"] = {
425162,
},
["Ping to cancel summoned dragon mount [DNT]"] = {
425164,
},
["Grant Kill Credit: Q'onzu Rumor [DNT]"] = {
425167,
},
["Abandon Spell - Cancel Aura [DNT]"] = {
425174,
434631,
436283,
436572,
1219042,
1220397,
},
["Esplosione di Spine"] = {
425181,
426405,
},
["[DNT ]Moonkin Jump Cancel All"] = {
425192,
},
["Telaio Superbo"] = {
425196,
},
["Velen Guardian [DNT]"] = {
425199,
425201,
},
["Hatuun Guardian [DNT]"] = {
425202,
425203,
},
["Destroy First Crystal [DNT]"] = {
425208,
},
["Marchio della Posizione"] = {
425220,
},
["Destroy Crystal [DNT]"] = {
425221,
425286,
425287,
425320,
425322,
},
["Cover [DNT]"] = {
425222,
425223,
1229006,
1229009,
1229010,
1229011,
1229012,
1251422,
1295931,
},
["Stabilità Risvegliata"] = {
425240,
425244,
425248,
426924,
426927,
426928,
},
["Portale: Sogno di Smeraldo"] = {
425242,
},
["Bocciolo del Sogno"] = {
425249,
425468,
425469,
425470,
425596,
425793,
425962,
425963,
425964,
426161,
426334,
434141,
},
["Sognagufo"] = {
425250,
},
["Contratto - Custodi del Sogno"] = {
425263,
425305,
425306,
425308,
},
["Fel Effects [DNT]"] = {
425278,
},
["Forma di Alce"] = {
425281,
1303884,
},
["Postura del Coltello ad Ascia"] = {
425282,
},
["Postura della Spada ad Ascia"] = {
425283,
},
["Creazione Candela"] = {
425288,
425289,
},
["Sogni Carbonizzati"] = {
425298,
425299,
},
["Linfa di Candela"] = {
425324,
425328,
428230,
443870,
},
["Stranodraco Rigoglioso"] = {
425338,
},
["[DNT] Dream Surge Diminishing Returns Reset"] = {
425342,
},
["Fiamma di Fyr'alath"] = {
425345,
428960,
428961,
429014,
430442,
431300,
431301,
431302,
},
["Radici di Amirdrassil"] = {
425346,
432427,
432428,
},
["Bon-Bomba!"] = {
425347,
},
["Squadra dei Sogni"] = {
425360,
425361,
425362,
425389,
},
["Fuoco Cauterizzante"] = {
425363,
},
["Apparizione Treant"] = {
425369,
},
["[DNT] Sleepy Sheep Kill Credit"] = {
425371,
},
["Agguato Piroclasmico"] = {
425374,
425376,
},
["[DNT] Make player eligible for superbloom"] = {
425375,
},
["[DNT] Rambleshire Conversation Starter"] = {
425377,
},
["[DNT] Overheated"] = {
425378,
427558,
},
["Impulso Fiammeggiante"] = {
425381,
425384,
},
["[DNT] Give players stuff for Seed Planting"] = {
425383,
},
["[DNT] Rambleshire Training Aura"] = {
425387,
},
["Cuore dell'Inferno"] = {
425388,
425390,
},
["Scariche di Fiamme"] = {
425392,
425395,
425396,
430040,
},
["Respiro di Spegnimento"] = {
425394,
425459,
},
["Controllo a Distanza di F.I.D.O."] = {
425399,
428367,
430206,
430227,
},
["Spine del Sogno"] = {
425402,
425407,
},
["Guardian Despawn Ping [DNT]"] = {
425404,
425405,
},
["Spirito Guardiano del Lupo"] = {
425406,
425408,
},
["[DNT] Channel to De-Energize Object"] = {
425409,
},
["[DNT] Teleport to superbloom"] = {
425411,
},
["Dracondoso del Gladiatore Verdeggiante"] = {
425416,
},
["Rivestimento di Resina"] = {
425420,
},
["Spirito Guardiano della Pantera"] = {
425426,
425427,
},
["Spirito Guardiano Alato"] = {
425432,
425434,
},
["Viticci Roventi"] = {
425437,
},
["[DNT] Abominable Crush Target Visual"] = {
425439,
},
["Spine Fiammeggianti"] = {
425441,
425448,
426203,
426206,
426209,
},
["Sergente Quaccherino"] = {
425454,
},
["Tempesta di Petali"] = {
425455,
425456,
425457,
1259716,
},
["In Difficoltà"] = {
425471,
},
["Benedizione del Sogno"] = {
425478,
425479,
426309,
429709,
},
["Braci Oscure"] = {
425484,
426375,
},
["Molto Profumato"] = {
425488,
},
["[DNT] Reveal Yourself!"] = {
425490,
},
["[DNT] Go away!"] = {
425491,
},
["Fauce Infernale"] = {
425492,
425494,
429672,
},
["Forma d'Anatra"] = {
425493,
},
["Aggressione alle Strette"] = {
425495,
425496,
},
["Seme a Crescita Rapida"] = {
425503,
},
["[DNT] Rambleshire Training Aura 2"] = {
425505,
},
["Braci Recise"] = {
425509,
},
["Idle Ping [DNT]"] = {
425511,
},
["Detonazione del Sogno"] = {
425516,
},
["Fervido"] = {
425517,
},
["[DNT] Spawn a Smelly"] = {
425523,
},
["Tempesta di Fuoco Turbinante"] = {
425527,
425530,
429707,
},
["Fatica del Sogno"] = {
425531,
},
["Messaggio Urgente di Melsysra"] = {
425532,
},
["Morso Fervido"] = {
425534,
},
["[DNT] Clean-up"] = {
425535,
},
["Frenesia della Talpa"] = {
425536,
},
["Tregua del Vento"] = {
425537,
425663,
},
["Rasoterra Rapido"] = {
425539,
},
["Detonazione del Sogno Pesante"] = {
425540,
},
["Maintain Aura: Melsysra [DNT]"] = {
425542,
},
["[DNT] Recently Smelled"] = {
425543,
},
["Protective Ward [DNT]"] = {
425545,
},
["[DNT] Spawn first clue"] = {
425558,
},
["[DNT] Spawn second clue"] = {
425559,
},
["[DNT] Spawn third clue"] = {
425560,
},
["Boccone Spregevole"] = {
425561,
427929,
},
["[DNT] Ultimate Solve Warning"] = {
425566,
},
["Muro di Odio"] = {
425571,
},
["Raccolta Cera"] = {
425577,
},
["Presenza Curativa"] = {
425579,
425707,
425849,
425850,
425851,
},
["[DNT] Summon Ice Patch"] = {
425583,
},
["Fregio dei Custodi del Sogno"] = {
425586,
425587,
425588,
425590,
429240,
},
["Detonazione Notturna"] = {
425594,
},
["[DNT] Cosmetic - Runebear Wear Glasses"] = {
425599,
},
["Left Beam [DNT]"] = {
425605,
},
["Fiamma Potenziante"] = {
425606,
425610,
},
["Cosmetic Aura: STINK [DNT]"] = {
425608,
},
["Cosmetic Aura: STINK 2 [DNT]"] = {
425613,
},
["[DNT] Sansok Greeting - Welcome"] = {
425620,
},
["[DNT] Sansok Greeting - Can you help?"] = {
425622,
},
["[DNT] Sansok Greeting - Thank you"] = {
425623,
},
["[DNT] Summon Spriggan"] = {
425625,
428328,
},
["Axe Corpse"] = {
425632,
},
["Sword Corpse"] = {
425633,
},
["Knife Corpse"] = {
425634,
},
["[DNT] First Clue Found"] = {
425635,
},
["[DNT] Second Clue Found"] = {
425636,
},
["[DNT] Third Clue Found"] = {
425637,
},
["[DNT] Their Moss Our Gain Kill Credit"] = {
425640,
},
["Bon-Bombardamento a Tappeto!"] = {
425641,
},
["[DNT] Get Bombs"] = {
425642,
},
["Radici della Rovina"] = {
425648,
425659,
425660,
},
["Tossina di Sporoide"] = {
425650,
425658,
},
["Piuma Caduta"] = {
425655,
425656,
425657,
427652,
429592,
429908,
},
["PvP Rune Stealth Visual (New)"] = {
425661,
},
["PvP Rune Cooldown Visual (New)"] = {
425662,
},
["Missile della Sferzata d'Ombrofuoco"] = {
425664,
},
["Totem Pronto!"] = {
425665,
},
["Remove Corpse"] = {
425666,
},
["Evocazione: Totem di Roska"] = {
425667,
},
["Right Beam [DNT]"] = {
425670,
},
["Runes [DNT]"] = {
425675,
},
["Evocazione: Artigliombra Elusivo"] = {
425678,
},
["Evocazione: Artigliombra Beccoforte Elusivo"] = {
425679,
},
["Evocazione: Sognartiglio Elusivo"] = {
425680,
},
["Evocazione: Pelobruno Elusivo"] = {
425682,
},
["Evocazione: Pelobruno Mantorovo Elusivo"] = {
425683,
},
["Evocazione: Fieronirica Elusiva"] = {
425684,
},
["Evocazione: Cervo di Bosco Elusivo"] = {
425687,
},
["Evocazione: Fieronirica Zannastrale Elusiva"] = {
425688,
},
["Evocazione: Cervo di Bosco Zoccololesto Elusivo"] = {
425689,
},
["Culla della Natura"] = {
425693,
},
["[DNT] Look Normal"] = {
425696,
},
["Dissolvenza Onirica"] = {
425699,
},
["Tracciatore Evento"] = {
425700,
465907,
465911,
465912,
465913,
465914,
465915,
465916,
465918,
465919,
465920,
465921,
465922,
465923,
465924,
465925,
465926,
465927,
465928,
465929,
465930,
465931,
465932,
465933,
465934,
465935,
465936,
465937,
},
["Sferzata d'Ombrofuoco"] = {
425701,
},
["Individuatore"] = {
425702,
},
["Smania Crescente"] = {
425709,
},
["Decadimento Cinereo"] = {
425719,
425721,
},
["Spawn Crystals [DNT]"] = {
425731,
},
["Molto Stanco"] = {
425739,
},
["Perduto nel Buio"] = {
425751,
},
["Frutto di Drago Iridescente in Salamoia"] = {
425763,
},
["Cancel Rider Cast [DNT]"] = {
425766,
},
["[DNT] Mass Cancel WAT"] = {
425767,
},
["De-Energize Object Clone Ping [DNT]"] = {
425768,
},
["Dono della Fusione delle Ombre"] = {
425769,
425775,
},
["Saggezza della Vecchiaia"] = {
425770,
},
["Spinta Aria di Sfida alla Barra delle Azioni"] = {
425783,
},
["[DNT] Caerheart 02 Phasing"] = {
425784,
},
["[DNT] Caerheart 02 Phasing Undo"] = {
425785,
},
["Collision Warning Trigger"] = {
425786,
},
["Ombreggiatura della Memoria"] = {
425788,
},
["Evocazione: Mantospino Germogliante Elusivo"] = {
425792,
},
["Manto del Protettore"] = {
425795,
},
["Evocazione: Salvaradure Verdeggiante Elusivo"] = {
425799,
},
["Inferno Avvolgente"] = {
425800,
425822,
},
["[DNT] Caerheart 04 Phasing"] = {
425802,
},
["[DNT] Caerheart 04 Phasing Undo"] = {
425803,
},
["[DNT] Received Tracing Instructions"] = {
425811,
},
["[DNT] Received Racing Instructions"] = {
425812,
},
["Bottiglia di Luce"] = {
425813,
},
["Summon Dark Entity [DNT]"] = {
425814,
},
["Polline Ardente"] = {
425816,
},
["Linfa Infuocata"] = {
425819,
425820,
},
["Bruciatura di Polline"] = {
425821,
},
["Oscurità Imminente"] = {
425825,
449667,
451026,
451032,
453859,
},
["Assalti Furiosi"] = {
425830,
},
["Murlocchizzazione Base"] = {
425837,
},
["Essenza Incandescente"] = {
425838,
426327,
430170,
},
["[DND] Summon Magical Monument"] = {
425839,
},
["Viaggio in Barca - Dissolvenza in Nero"] = {
425840,
425981,
},
["[DND] Magical Murloc Monument"] = {
425843,
},
["Murlocchizzato"] = {
425846,
},
["Wave Phase [DNT]"] = {
425852,
},
["Spawn Wave 1 [DNT]"] = {
425855,
},
["Semonirico"] = {
425856,
},
["Nutrimento Oscuro"] = {
425875,
},
["Flag Account Tracking Quest"] = {
425878,
},
["Inferno Perseguitante"] = {
425880,
425884,
425885,
426010,
426018,
426067,
426074,
426144,
426146,
428892,
430327,
},
["Innesco Crescita"] = {
425888,
425889,
425890,
428636,
430020,
},
["Runa Vantus - Torciradice"] = {
425896,
425905,
425917,
425925,
425934,
425943,
},
["Runa Vantus - Igira la Crudele"] = {
425897,
425906,
425918,
425926,
425935,
425944,
},
["Runa Vantus - Volcoross"] = {
425898,
425907,
425919,
425927,
425936,
425945,
},
["Runa Vantus - Concilio dei Sogni"] = {
425899,
425908,
425920,
425928,
425937,
425946,
},
["Runa Vantus - Larodar"] = {
425900,
425909,
425921,
425929,
},
["Runa Vantus - Tindral Saggiaspina"] = {
425901,
425912,
425923,
425932,
425941,
425948,
},
["Runa Vantus - Ardiron"] = {
425902,
425911,
425931,
425940,
425950,
425951,
},
["Runa Vantus - Fyrakk l'Ardente"] = {
425903,
425913,
425924,
425933,
425942,
425949,
},
["Runa Vantus - Nymue"] = {
425904,
425910,
425922,
425930,
},
["Runa Vantus - Amirdrassil, Speranza del Sogno"] = {
425914,
425915,
425916,
425954,
},
["Runa Vantus - Larodar, Custode della Fiamma"] = {
425938,
425947,
},
["Runa Vantus - Nymue, il Tessitore del Ciclo"] = {
425939,
},
["[DNT] Reverse cast ring visual"] = {
425952,
},
["Cucciolo Salvato"] = {
425953,
428261,
},
["Fiammanera!"] = {
425956,
425960,
426008,
},
["Dracondoso Serpeggiante - Mento Peloso"] = {
425958,
},
["Draco Alafatua della Grotta - Mascella Chiodata"] = {
425959,
},
["Draco Alafatua della Grotta - Tentacoli sul Mento"] = {
425961,
},
["Libro del Potenziamento"] = {
425968,
},
["Dardo della Natura"] = {
425970,
},
["[DNT] I'm on a Bird"] = {
425976,
429421,
},
["[DNT] Ping Bird"] = {
425979,
},
["Vessillo della Leggenda Verdeggiante"] = {
425994,
},
["Potenziamento Effimero Echeggiante"] = {
425996,
},
["Esplosivi Instabili"] = {
425997,
425998,
425999,
},
["Sonno di Sbocciapace"] = {
426001,
},
["Cleansed Dream Spirit"] = {
426009,
},
["Perforazione Vitale"] = {
426017,
426032,
426056,
429174,
},
["Tempi della Corsa: Palio di Ysera"] = {
426026,
},
["Tempi della Corsa: Scatto Infuocato"] = {
426027,
},
["Tempi della Corsa: Ventura Viridescente"] = {
426028,
},
["Tempi della Corsa: Tornante Costiero"] = {
426029,
},
["Tempi della Corsa: Curvatura della Giungla"] = {
426030,
},
["Tempi della Corsa: Solcata di Smeraldo"] = {
426031,
},
["Anatria"] = {
426037,
},
["[DNT] VS Mode Start"] = {
426041,
},
["[DNT] VS Mode Client Scene Aura"] = {
426046,
},
["Validation Aura [DNT]"] = {
426050,
440074,
465043,
1226626,
1231187,
},
["Kill Credit Send [DNT]"] = {
426051,
428132,
428133,
428134,
428135,
429156,
},
["Kill Credit Send Offering Choice [DNT]"] = {
426052,
},
["[DNT] Combat Threat Reset"] = {
426054,
426055,
},
["Altro da Sé"] = {
426057,
},
["Velen Beam [DNT]"] = {
426058,
},
["Hatuun Beam [DNT]"] = {
426059,
},
["Bluetto"] = {
426060,
},
["Aroma Tossico"] = {
426071,
},
["Sir Waxbeard/Mole Copy Damage Aura [DNT]"] = {
426073,
},
["Marchio del Sognagufo Dormiente"] = {
426075,
},
["Aiding the Accord - Superbloom - Quest Complete [DNT]"] = {
426077,
},
["Aiding the Accord - Emerald Bounty - Quest Complete [DNT]"] = {
426078,
},
["Raffica di Tossine"] = {
426079,
},
["[DNT] VS Mode Vehicle Interact"] = {
426081,
},
["[DNT] VS Mode Vehicle Controller Aura"] = {
426089,
},
["[DNT] Sleepy Sheep Renaming"] = {
426095,
},
["[DNT] VS Mode Vehicle Target Channel"] = {
426099,
},
["(DNT) Cargo - Crystal"] = {
426105,
},
["[DNT] Force Face Camera Creature"] = {
426112,
},
["Ritorno Lama"] = {
426113,
},
["[DNT] Sleepy Sheep Charged"] = {
426118,
},
["[DNT] Ping Ducks"] = {
426120,
436279,
},
["Teletrasporto: Alba degli Infiniti"] = {
426121,
},
["Impostazione Mappa Chiave del Potere: Alba degli Infiniti: Caduta di Galakrond"] = {
426122,
},
["Impostazione Mappa Chiave del Potere: Alba degli Infiniti: Ascesa di Murozond"] = {
426123,
},
["[DNT] Weapon Visual Cosmetic Aura"] = {
426124,
},
["Lucenera"] = {
426127,
426152,
},
["Druid of the Flame - Flamethrower"] = {
426134,
},
["Scarabeo Portato dal Sogno"] = {
426137,
},
["[DNT] Rambleshire Basilisk Sleep"] = {
426138,
},
["[DNT] Cone Attack"] = {
426141,
},
["[DNT] Periodic Attack Aura Cone"] = {
426142,
},
["Mente Paranoide"] = {
426145,
},
["Sognazoccoli"] = {
426148,
},
["[DNT] Face Dest Top Down"] = {
426151,
},
["Edera"] = {
426156,
},
["Memorì"] = {
426168,
},
["Creazione Filo di Piume di Sognagufo"] = {
426169,
},
["Test Target Cover Spell"] = {
426170,
},
["Creazione Marchio del Sognagufo Dormiente"] = {
426172,
},
["[DNT ]Play Conversation"] = {
426177,
},
["Strappo di Piume Attento"] = {
426183,
},
["Sonn"] = {
426187,
},
["Sonnacchiolo"] = {
426193,
},
["Statue Shrine Visual"] = {
426204,
},
["Rianimato di Recente"] = {
426208,
465627,
},
["Flusso della Vita"] = {
426211,
},
["Wolf Treasure Stalker [DNT]"] = {
426216,
},
["[DNT] Abort"] = {
426220,
},
["Velen Stone [DNT]"] = {
426222,
},
["Hatuun Stone [DNT]"] = {
426224,
},
["Romuul Stone [DNT]"] = {
426226,
},
["Ataanya Stone [DNT]"] = {
426227,
},
["Arzaal Stone [DNT]"] = {
426228,
},
["Boros Stone [DNT]"] = {
426229,
},
["Nobundo Stone [DNT]"] = {
426230,
},
["Ishanah Stone [DNT]"] = {
426231,
},
["Naielle Stone [DNT]"] = {
426234,
},
["Akama Stone [DNT]"] = {
426238,
},
["Coalescenza Fiammeggiante"] = {
426242,
426249,
426256,
431314,
431315,
},
["[DNT] Beckon Trigger"] = {
426248,
},
["Stone Credit [DNT]"] = {
426255,
},
["Piropugno"] = {
426259,
426260,
440627,
},
["Fiamma Incessante"] = {
426261,
426265,
440625,
},
["Fantasticheria Ardente di Larodar"] = {
426262,
},
["Chi-Ji, la Gru Rossa"] = {
426268,
437072,
437108,
},
["Barriera di Rovi"] = {
426269,
426297,
426382,
},
["Cuore Spezzato"] = {
426271,
},
["Spiumato di Recente"] = {
426272,
},
["Maree di Kul Tiras"] = {
426274,
},
["Presa alla Testa con Una Mano"] = {
426275,
426277,
426278,
426619,
440490,
443781,
448026,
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
["Ferita Finale"] = {
426284,
},
["Incendio Boschivo"] = {
426285,
426286,
426290,
426305,
},
["Manie di Grandezza di Ardiron"] = {
426288,
},
["Rabbia Fiammeggiante"] = {
426289,
426306,
},
["Legame Fiammante"] = {
426295,
},
["Flaming Tether [DNT]"] = {
426296,
},
["Strong-arm [DNT]"] = {
426299,
426300,
426635,
},
["Rising Flames [DNT]"] = {
426304,
},
["Infezione del Vuoto"] = {
426308,
426314,
},
["Quintessenza Onirica"] = {
426312,
},
["Kal'andu"] = {
426319,
},
["Rovi Rigeneranti"] = {
426321,
},
["Rovi Rinvigorenti"] = {
426322,
},
["Runa Attiva"] = {
426323,
426330,
},
["Elmo del Sogno Rigoglioso"] = {
426332,
426386,
},
["Party Visible [DNT]"] = {
426333,
},
["Marchio di Crinierombra"] = {
426335,
},
["Spegnimento!"] = {
426337,
426342,
},
["Incubo Crudele di Igira"] = {
426339,
},
["[DNT] Gossip Ping"] = {
426340,
},
["Fantasia di Folaga di Tindral"] = {
426341,
},
["Semignolo"] = {
426343,
},
["Esplosione Contenuta"] = {
426344,
},
["Salva di Cristalli"] = {
426345,
449069,
449070,
},
["Malocchio"] = {
426352,
},
["Marchio della Fieronirica Acuta"] = {
426354,
},
["Polverotto"] = {
426355,
},
["Sognello"] = {
426357,
},
["Torcia della Caverna di Attica"] = {
426360,
443037,
},
["TEST - Fast AI Cooldown Rate Totem"] = {
426363,
},
["Oscurità Fredda"] = {
426365,
},
["[dnt] spawn visuals"] = {
426367,
},
["Fendente di Fiammoscura"] = {
426368,
426369,
426370,
426371,
426373,
426374,
426392,
},
["Calzini Festivi"] = {
426377,
426379,
},
["Bottiglia di Profumo Scartata"] = {
426380,
},
["Esame della Cassa Sospetta"] = {
426381,
},
["[DNT] Toxic Visual"] = {
426383,
},
["Radici Protettive"] = {
426385,
},
["Rovospina Incandescente"] = {
426387,
427160,
},
["Sogno Addormentato"] = {
426388,
426603,
},
["Sogno Rigoglioso"] = {
426391,
426409,
426411,
426412,
},
["Torchsnarl Target [DNT]"] = {
426395,
426396,
},
["Metamorfosi Ardente"] = {
426398,
429143,
},
["Salva di Pietre"] = {
426407,
426408,
426417,
},
["Teletrasporto: Verdeterno"] = {
426410,
},
["[DNT]Empowered Feather Visual"] = {
426413,
432367,
},
["Sootsnout Target [DNT]"] = {
426418,
426419,
},
["Ostentazione"] = {
426423,
426479,
449231,
},
["Proiezione nel Sogno"] = {
426425,
426430,
427282,
427284,
429712,
429722,
},
["Marchio della Fieronirica Sempreverde"] = {
426426,
},
["Portale del Sogno"] = {
426427,
426428,
426529,
426530,
428959,
429343,
429849,
430411,
430412,
},
["Abitante delle Fiamme"] = {
426431,
426486,
},
["Su Ali Ardenti"] = {
426432,
426480,
426481,
},
["Vincolo Verdeggiante"] = {
426434,
426468,
426474,
426552,
426554,
},
["[DNT] Rambleshire Durzan Interaction"] = {
426435,
},
["Riduzione Danni del Tenente Coboldo"] = {
426436,
},
["Cosmetic - Fire (with Sound) - Small"] = {
426437,
},
["Dissoluzione di Massa Migliorata"] = {
426438,
},
["Marchio dello Sognartiglio Scuro"] = {
426439,
},
["[DNT] Conversation Trigger"] = {
426440,
428396,
428640,
428754,
428755,
428756,
1227057,
},
["Recupero dell'Esplosione di Spine"] = {
426450,
},
["Marchio della Matriarca Sognartiglio"] = {
426455,
},
["Marchio del Sognartiglio Fiorente"] = {
426457,
},
["Scaglia di Pescebaffo Prismatico"] = {
426459,
},
["Marchio del Pelobruno Verdeggiante"] = {
426460,
},
["Campione di Pelliccia di Pelobruno Infuso di Polline"] = {
426462,
},
["Marchio dell'Artigliombra Argilloso"] = {
426465,
},
["Q'onzu Cave Name Override [DNT]"] = {
426471,
},
["Marchio dell'Artigliombra Nevoso"] = {
426473,
},
["Marchio del Cervonirico Rigoglioso"] = {
426475,
},
["Marchio del Cervonirico Aureo"] = {
426476,
427956,
},
["Marchio del Cervonirico Infuocato"] = {
426477,
},
["Piuma del Sognagufo Fiammeggiante"] = {
426478,
},
["Marchio dell'Orsorunico in Letargo"] = {
426483,
},
["Runa Sovraccaricata"] = {
426484,
},
["Artiglio Benedetto dalla Luna"] = {
426485,
},
["[DNT] Tracking Quest: Draenei Heritage"] = {
426497,
},
["[DNT] Send Local Event"] = {
426499,
430757,
},
["Radici Nodose"] = {
426500,
426513,
426514,
463433,
},
["[DNT] Tracking Quest: Troll Heritage"] = {
426505,
},
["DNT - Valdrakken Accord - Rank 26 - Netherdrake and Whimsydrake Armor Fixup"] = {
426509,
},
["DNT - Loamm Niffen - Rank 19 - Netherdrake and Whimsydrake Helm Fixup"] = {
426510,
},
["[DNT] Beckon Ping"] = {
426518,
},
["Prova Folletto del Fuoco"] = {
426528,
},
["Conversazione sul Fuoco"] = {
426531,
426533,
426538,
429067,
429083,
429496,
},
["Apparizione Pianta Sferzante"] = {
426532,
},
["Mus"] = {
426539,
},
["Elmer"] = {
426540,
},
["Dardo Runico"] = {
426541,
},
["[DNT] Show Gossip Ping"] = {
426542,
},
["Abete"] = {
426544,
},
["Ginepro"] = {
426545,
},
["Teleport to Q'onzu [DNT]"] = {
426546,
},
["Rovo Ustionante"] = {
426548,
426616,
426617,
},
["[DNT] Music Aura"] = {
426550,
},
["Fiamma Annientante"] = {
426553,
426564,
},
["Segnali di Pericolo"] = {
426555,
},
["Campione Gratuito!"] = {
426556,
},
["Idromele Cinereo"] = {
426557,
426558,
426562,
434695,
},
["Gift>Cheer [DNT]"] = {
426559,
},
["Conversation Aura: Talk/Question/Gift [DNT]"] = {
426560,
},
["Legame Effimero"] = {
426563,
},
["IN FIAMME!"] = {
426565,
},
["Morbo della Natura"] = {
426568,
},
["Dolore di Lukou"] = {
426572,
},
["Ritrovamento del Legame"] = {
426573,
},
["Cura della Piantina"] = {
426575,
},
["Carica Fusa"] = {
426578,
},
["Segreto Stordente"] = {
426588,
},
["Bile Ingorda"] = {
426590,
},
["Manipolazione d'Ombra"] = {
426594,
},
["[DNT] Heart Fireworks"] = {
426610,
},
["[DNT]Fire Beam Area Trigger Check"] = {
426615,
},
["Assalto Serpeggiante"] = {
426618,
428291,
},
["Ologemma di Scorta"] = {
426620,
426621,
426622,
},
["Ringraziamenti della Piantina"] = {
426624,
426631,
},
["Braccio Forte"] = {
426628,
426632,
},
["[DNT] Face Dest Client Cast Spell Aura"] = {
426634,
},
["Fuga Panoramica Romantica"] = {
426636,
},
["Fuga Panoramica Entusiasmante"] = {
426637,
},
["Fuga Panoramica Rilassante"] = {
426638,
},
["Abbacchiato"] = {
426641,
},
["Piantina di Treant Infuocata"] = {
426642,
427177,
},
["[DNT] Flower Kill Credit"] = {
426646,
},
["Miglior Amico di Pip"] = {
426647,
},
["Bastone Canoro della Gru"] = {
426648,
},
["Fuga Panoramica sui Colli Bradi"] = {
426654,
},
["Fuoco Fatuo Benevolo"] = {
426658,
},
["Fauci Taglienti"] = {
426659,
426660,
},
["[DNT] Flower Cleanup"] = {
426661,
},
["[DNT] Flower Random Encounters"] = {
426665,
},
["Funghi Selvaggi"] = {
426669,
429680,
},
["[DNT] Summon Norana Morninglight"] = {
426671,
},
["Miglior Amico di Urctos"] = {
426672,
},
["Fauci Elettriche"] = {
426673,
426675,
426681,
448002,
},
["Miglior Amico di Aerwynn"] = {
426676,
},
["Dardo Candelfiamma"] = {
426677,
},
["Palo del Gufo"] = {
426679,
},
["Corteccia di Amirdrassil"] = {
426680,
},
["Kobold Lt Ping [DNT]"] = {
426682,
},
["Spruzzatore Instabile"] = {
426689,
},
["[DNT] Bee Flower"] = {
426704,
},
["[DNT] Lasher Flower"] = {
426705,
},
["[DNT] Critter Flower"] = {
426706,
},
["Animaletto Curioso"] = {
426709,
427314,
},
["Non Era un Fiore!"] = {
426711,
},
["Oscurità Collassante"] = {
426712,
426713,
426714,
426715,
426717,
426719,
426720,
426721,
426722,
426723,
426724,
445996,
446008,
},
["Distruzione Invadente"] = {
426725,
},
["Naz'jar Spiritmender Cosmetics"] = {
426728,
},
["Emblema dei Custodi del Sogno"] = {
426729,
427475,
427623,
428818,
428836,
428839,
428890,
428980,
428982,
},
["Fiamma Corrompente"] = {
426733,
427429,
},
["Spezzaguscio"] = {
426741,
},
["[DNT] Fiery Ancient Achievement Stalker - Spawn Cosmetics"] = {
426744,
},
["[DNT] Fiery Ancient Achievement Stalker - Area Trigger"] = {
426749,
},
["[DNT] Fiery Ancient Achievement Stalker - On Fire Aura"] = {
426750,
},
["[DNT] Despawn Sprucecrown and Clarelle"] = {
426755,
},
["Assistenza alla Spedizione"] = {
426756,
},
["Fotocamera Presa in Prestito"] = {
426767,
426769,
},
["Sfogo del Vuoto"] = {
426771,
426786,
},
["Scatto Foto"] = {
426772,
1283401,
},
["Naz'jar Tempest Witch Cosmetics"] = {
426774,
},
["Decadimento Ombroso"] = {
426787,
426793,
451101,
451102,
},
["Detonazione Nulla"] = {
426796,
426797,
426808,
426835,
445021,
445915,
461478,
1254900,
1254910,
1254927,
1266971,
},
["Vaso Distrutto"] = {
426799,
426856,
426857,
},
["10.2 Raid - Dream - Critter - Firelands Moth - JZM"] = {
426807,
},
["Spore Replicanti"] = {
426809,
},
["Dono di Urctos"] = {
426810,
432329,
},
["Corruzione d'Ombrofuoco"] = {
426815,
},
["Fiore Innocuo"] = {
426817,
},
["PH.Melee spell"] = {
426818,
},
["Idolo della Serpe Avviluppata"] = {
426827,
426840,
427056,
427057,
427058,
},
["Falce dei Precipizi Sacri"] = {
426838,
426839,
429417,
429419,
432470,
},
["Fusione a Freddo"] = {
426845,
426846,
426849,
},
["Sacca d'Aria"] = {
426853,
460685,
462053,
1246744,
},
["Raffica Naturale"] = {
426854,
428995,
},
["Carne Fumante"] = {
426858,
},
["Fuga Panoramica a Nagrand"] = {
426859,
},
["Void earth elemental Cosmetic"] = {
426862,
},
["Dissoluzione Spargifiamme"] = {
426864,
426867,
426868,
426870,
},
["Superscatto"] = {
426875,
426876,
},
["Greenstone Stalactite (DNT)"] = {
426877,
},
["Portacera"] = {
426879,
426885,
},
["Conversione Ombrale"] = {
426880,
},
["[DNT] Gift Delivery"] = {
426881,
},
["Borsa Riflettente di Emblemi Onirici del Draco"] = {
426882,
},
["Botta in Testa!"] = {
426883,
432135,
456823,
1233209,
},
["Fuga Panoramica a Feralas"] = {
426886,
},
["Mangiatore di Luce"] = {
426887,
},
["Proiettile Pesante"] = {
426891,
},
["Possesso Candela"] = {
426892,
426896,
},
["Vuoto Vincolante"] = {
426893,
426938,
426968,
},
["[DNT] Clone Despawn"] = {
426903,
427614,
445253,
1237034,
1245147,
1266352,
},
["[DNT] Durzan Stun"] = {
426904,
},
["[DNT] Durzan Fed"] = {
426909,
},
["Sintonizzato di Recente"] = {
426910,
},
["Possesso Lettera"] = {
426915,
},
["Aria Instabile"] = {
426921,
},
["Possesso del Libro dei Favori"] = {
426922,
},
["Fiocchi di Pesce"] = {
426934,
428109,
},
["[DNT] Summon Nae'dra"] = {
426935,
},
["Involucro Scintillante di Emblemi Onirici del Dragone"] = {
426937,
},
["Bouquet Viridescente di Emblemi Onirici dell'Aspetto"] = {
426939,
},
["Grumo di Cera"] = {
426941,
456331,
456441,
},
["Tenebre Crescenti"] = {
426943,
},
["Sollevamento Pesce"] = {
426948,
},
["Keep Battlefield Active [DNT]"] = {
426949,
},
["Dentro al Tunnel Segreto"] = {
426954,
},
["Sognartiglio Primaverile"] = {
426955,
},
["Transform: Invisible Stalker + ImmunePC/NPC"] = {
426957,
},
["Dissoluzione Pietre della Memoria"] = {
426959,
426960,
431426,
},
["Evocazione: Granulo del Sogno"] = {
426961,
},
["Consumato dal Fuoco"] = {
426962,
426963,
429777,
429778,
429779,
429780,
429783,
429784,
},
["Borsa di Emblemi Onirici del Draco"] = {
426966,
},
["Whisper"] = {
426970,
426971,
},
["Disgregazione Spaziale"] = {
426974,
426982,
},
["Calcacenere"] = {
426986,
426989,
1281525,
1281526,
},
["Barriera di Fiamme"] = {
426990,
467655,
467657,
},
["Trasporto Barile di Vino"] = {
427003,
},
["[DNT] Sword Trigger"] = {
427004,
},
["Guida al Guinzaglio"] = {
427006,
},
["[DNT] Cosmetic - Intermission FX"] = {
427008,
427019,
},
["[DNT] Puppy Trigger"] = {
427009,
},
["[DNT] Rum Trigger"] = {
427013,
},
["Ordine di Pip"] = {
427016,
},
["[DNT] Polymorph Bomb Blocker"] = {
427018,
},
["Barriera del Sogno"] = {
427021,
},
["Sciame Famelico"] = {
427028,
443507,
443509,
444301,
1234826,
1234827,
1234833,
1250079,
},
["Spawn Spell - Artifact Bunny 2[DNT]"] = {
427029,
},
["Frenesia dello Sciame"] = {
427035,
},
["[DNT] Despawn Puppy"] = {
427039,
},
["Sognartiglio Ocra"] = {
427041,
},
["Sognartiglio Nevoloso"] = {
427043,
},
["Totem del Vento di Roska"] = {
427046,
427048,
},
["Yvelyn"] = {
427050,
427051,
427827,
427839,
427845,
},
["Opportunista"] = {
427054,
427055,
436462,
444774,
456120,
},
["[DNT] Ping Current Target"] = {
427060,
},
["Ankh della Reincarnazione"] = {
427064,
427071,
443858,
443988,
},
["Abbraccio di Fyr'alath"] = {
427075,
},
["[DNT]Dream Ephemera Infusion Kill Credit"] = {
427077,
},
["Quarzo Crepitante"] = {
427079,
},
["[DNT]Player Lost Dream Infusion"] = {
427083,
},
["[DNT] Fungarian Mind Rot"] = {
427085,
427094,
427095,
},
["(DNT) Knockback!"] = {
427092,
},
["Ronff"] = {
427104,
},
["Blue Bandana [DNT]"] = {
427105,
},
["Red Bandana [DNT]"] = {
427107,
},
["Purple Bandana [DNT]"] = {
427108,
},
["Spedizione di Gemme Rare"] = {
427109,
},
["Vincolasogni, Telaio del Grande Ciclo"] = {
427110,
},
["Spedizione di Diamanti"] = {
427111,
},
["Ragnatela di Sogni"] = {
427113,
427209,
427212,
427796,
},
["Orange Bandana [DNT]"] = {
427115,
},
["[DNT] Nymue Energy Controller"] = {
427122,
},
["Xena, il Pescebaffo Bizzarro"] = {
427125,
427126,
},
["Set: Abbigliamento da Esterno Elegante dei Draghi Verdi"] = {
427129,
},
["Essenza di Pesceluna"] = {
427130,
},
["Essenza di Pescesole"] = {
427134,
},
["Pescatore Sintonizzato"] = {
427145,
},
["[DNT] Sitting and Fishing"] = {
427146,
},
["Potenziamento Radioso"] = {
427147,
427148,
},
["Potenziamento Terrificante"] = {
427153,
427154,
},
["L'Oscurità"] = {
427155,
427156,
},
["Richiamo Progenie Oscura"] = {
427157,
427158,
},
["Mutaforma: Tigre dai Denti a Sciabola"] = {
427159,
},
["Giunto d'Essenza"] = {
427161,
427206,
},
["Mutaforma: Ohuna"] = {
427162,
},
["Canalizzazione Luce"] = {
427167,
1243706,
1243714,
1243718,
1243724,
1243735,
1252131,
1252160,
1304211,
},
["Mutaforma: Morsicatore"] = {
427169,
},
["L1 Credit [DNT]"] = {
427171,
},
["Esperimento Selvaggio"] = {
427174,
},
["Crystal Beams [DNT]"] = {
427178,
},
["Paura delle Tenebre"] = {
427180,
},
["Infusione di Mojo sulla Rush'kah"] = {
427181,
},
["Thunder Clap Visual Mod"] = {
427183,
},
["Pietra Alchemica Algari"] = {
427185,
432421,
},
["Vigore Potenziato"] = {
427187,
427192,
},
["Impatto Terrestre Nuvola di Polvere"] = {
427193,
},
["Spirale Eruttante"] = {
427197,
427201,
427204,
429184,
},
["[DNT] Charging Up That Hill Ending"] = {
427198,
},
["Impostazione Energia 50%"] = {
427210,
},
["Fiamme Sventranti"] = {
427211,
},
["Neutralizzazione Misture"] = {
427214,
},
["Catene del Sogno"] = {
427215,
},
["Diluvion"] = {
427222,
},
["Salva di Dardi Cinerei"] = {
427223,
427225,
},
["Artigliont"] = {
427224,
},
["Brucastelle"] = {
427226,
},
["Totem della Terra di Roska"] = {
427228,
427229,
},
["[DNT] Seeking Inferno"] = {
427233,
},
["Cosmetic - Run, 500%"] = {
427236,
},
["10.2 Dream Wardens Alt Rep Buff Quick Change [DNT]"] = {
427237,
427240,
},
["Sostituzione di Morte con Annegamento (poi Congelamento)"] = {
427239,
},
["[DNT] Intermission Teleport"] = {
427243,
427244,
},
["Pugno Fungino"] = {
427245,
},
["[DNT] Platform Portal Visual"] = {
427246,
},
["Contenuti del Carrello del Cibo"] = {
427248,
430343,
},
["Commune Visual [DNT]"] = {
427249,
},
["[DNT] Durzan Go Away"] = {
427250,
},
["[DNT] Despawn Self"] = {
427251,
1223937,
},
["[DNT] Failure Teleport"] = {
427253,
},
["Rimbalzo!"] = {
427254,
427255,
},
["Arena"] = {
427256,
},
["[DNT] Intermission Precast Periodic"] = {
427261,
},
["[DNT] Lightning Aura"] = {
427264,
},
["Strappasogni Crudele"] = {
427265,
},
["Protezione del Serpente di Smeraldo"] = {
427266,
},
["Collanina dell'Uroboro"] = {
427267,
},
["Protezione del Serpente di Rubino"] = {
427268,
},
["Rabbia di Raszageth"] = {
427270,
},
["Fiamma Gemella"] = {
427271,
427276,
1265979,
1265980,
1265991,
},
["[DNT] Durzan Guardian"] = {
427281,
},
["Brace Dimensionale"] = {
427285,
460805,
},
["Letto di Foglie Improvvisato"] = {
427288,
},
["Mitzy"] = {
427289,
},
["[DNT] Durzan Guardian Aura"] = {
427291,
},
["[DNT] Spellvis for Garden Shears"] = {
427295,
},
["Impeto della Fiamma"] = {
427297,
427298,
427311,
427544,
427547,
},
["[DNT] Platform Area Trigger Creation"] = {
427301,
},
["Visione dello Spriggan"] = {
427303,
},
["[DNT] Conversation Visible"] = {
427320,
},
["Bombardamento Caricato"] = {
427323,
427325,
427331,
427332,
432595,
432605,
},
["Appoggio Naturale"] = {
427324,
},
["Cacciatore Branclin"] = {
427326,
},
["Un Fungo Tra Noi"] = {
427328,
},
["Spirit Return [DNT]"] = {
427340,
430941,
},
["Sogno Proiettato"] = {
427349,
427358,
},
["Ignora"] = {
427355,
436736,
465239,
},
["Traversata della Sfera di Lava"] = {
427371,
},
["In Posa"] = {
427375,
},
["Cicatrici Oscure"] = {
427378,
460135,
},
["Globo Oscuro Potenziato"] = {
427379,
450857,
},
["[DNT] Spellvis for Drakonid Brush 01"] = {
427380,
},
["Fungo Lungo"] = {
427381,
},
["Set: Ornamenti dello Zelota Scarlatto"] = {
427383,
},
["Non Sorridente"] = {
427385,
},
["Lati"] = {
427387,
},
["[DNT] Spellvis for Drakonid Cup"] = {
427388,
},
["[DNT] Spellvis for Drakonid Jar 01"] = {
427389,
},
["[DNT] Spellvis for Drakonid Bowl 01"] = {
427390,
},
["[DNT] Spellvis for Drafting Compass 01"] = {
427391,
},
["[DNT] Spellvis for Drakonid Fork"] = {
427392,
},
["[DNT] Spellvis for Drakonid Goblet 01"] = {
427393,
},
["Spawn Spell - Repeatable - Artifact Bunny 1[DNT]"] = {
427394,
427481,
427501,
},
["Spawn Spell - Repeatable - Artifact Bunny 2 [DNT]"] = {
427395,
427502,
},
["Spawn Spell - Repeatable - Monster Bunny 2 [DNT]"] = {
427398,
427488,
427504,
},
["Spawn Spell - Repeatable - Monster Bunny 1 [DNT]"] = {
427399,
427486,
},
["Spawn Spell - Repeatable - Rock Bunny [DNT]"] = {
427400,
427489,
427505,
},
["[DNT] Sunny Skies"] = {
427401,
},
["Schiacciamento Crepitante"] = {
427402,
},
["[DNT] Respect"] = {
427405,
},
["[DNT] Fight Aura"] = {
427408,
},
["[DNT] Vernon Kill Credit"] = {
427409,
},
["[DNT] Has Sword"] = {
427410,
},
["Fusione dell'Ombra"] = {
427411,
427442,
},
["[DNT] Flower Gift Kill Credit"] = {
427412,
},
["Opposizione Fervida"] = {
427413,
},
["Detonazione di Spegnimento"] = {
427415,
427416,
428997,
429000,
},
["[DNT] Dump Gifts"] = {
427418,
},
["Caccia al Cibo"] = {
427428,
427454,
427457,
},
["Borsello di Emblemi Onirici del Draghetto"] = {
427431,
},
["Unguento Raffreddante Adattivo"] = {
427434,
},
["Mantolume Cremisi"] = {
427435,
},
["Memory Credit [DNT]"] = {
427436,
},
["Major Finds - Artifact Transformation Controller [DNT]"] = {
427438,
},
["Spawn Spell - Repeatable - Unique Find Bunny [DNT]"] = {
427440,
427499,
428184,
},
["Major Finds - Kill Credit Controller [DNT]"] = {
427443,
},
["Guida della Luce"] = {
427445,
},
["Melma Coagulata"] = {
427451,
427452,
427674,
},
["Risveglio Melma"] = {
427456,
429344,
},
["Intruglio Viscoso"] = {
427458,
},
["Fioritura Tossica"] = {
427459,
427460,
449245,
},
["Involucro di Emblemi Onirici del Dragone"] = {
427476,
},
["Spawn Spell - Repeatable - Artifact Bunny 2[DNT]"] = {
427485,
},
["[DNT] Fury"] = {
427492,
},
["[DNT] Making Flower Crown"] = {
427493,
},
["Furia Torrenziale"] = {
427498,
427500,
},
["Spawn Spell - Repeatable -  Monster Bunny 1 [DNT]"] = {
427503,
},
["Carica Nociva"] = {
427510,
427511,
427512,
428477,
428478,
},
["Scarica Nociva"] = {
427513,
428459,
444919,
444953,
444956,
1244455,
1269169,
},
["[DNT] Conversation Debug"] = {
427520,
},
["Amor Proprio"] = {
427521,
},
["[DNT] Challenge to Duel"] = {
427523,
430121,
},
["[DNT] Matley Kill Credit"] = {
427524,
},
["[DNT] Choice: Challenge"] = {
427532,
},
["[DNT] Choice: Treats"] = {
427533,
},
["[DNT] Choice: Rest"] = {
427534,
},
["[DNT] Spellvis for Duck Carving 01"] = {
427537,
},
["[DNT] Spellvis for Magnifying Glass 01"] = {
427540,
},
["Mammyt"] = {
427546,
},
["Loa d'Ombra"] = {
427548,
},
["Alaforma"] = {
427549,
},
["[DNT] Check Self Care Credit"] = {
427550,
},
["[DNT]Area Aura"] = {
427551,
},
["Atterraggio Pesante"] = {
427554,
1313317,
1313319,
},
["[DNT] Sparkles"] = {
427561,
430983,
},
["Fessura Ribollente"] = {
427563,
427565,
427672,
},
["Fuga Panoramica sul Lago"] = {
427568,
},
["Aura Periodic Talk>Laugh (STRINGID target) [DNT]"] = {
427570,
448288,
},
["Rituale della Prova dei Loa"] = {
427573,
},
["Ritual Done [DNT]"] = {
427575,
},
["Ispirato!"] = {
427578,
},
["Urto Robusto"] = {
427580,
427581,
},
["[DNT] Training Dummy Credit Aura"] = {
427582,
},
["Rabbia Animosa"] = {
427585,
427590,
427591,
},
["Detriti Eruttanti"] = {
427588,
427589,
427593,
427594,
427595,
},
["Sigillo della Furia della Luce"] = {
427596,
427597,
},
["WAShovelLoop Channel"] = {
427598,
},
["Mount Mana Ray [DNT]"] = {
427600,
},
["Assemblamento della Squadra dei Sogni"] = {
427604,
427605,
427606,
427607,
},
["Faction Override [DNT]"] = {
427608,
},
["Fiala Piena"] = {
427610,
427615,
427617,
427618,
427619,
427620,
},
["Totem del Fuoco di Roska"] = {
427611,
427613,
428523,
428525,
428541,
},
["Raffica Energizzata"] = {
427616,
429987,
},
["[DNT] Flower Crown"] = {
427624,
},
["Taxi Follower [DNT]"] = {
427636,
},
["Muscoli da Gorilla"] = {
427638,
427666,
},
["Inerzia"] = {
427640,
427641,
1215159,
},
["Frantumazione Primordiale"] = {
427656,
427657,
427658,
427659,
427660,
},
["Onda d'Urto Putrescente"] = {
427668,
},
["[DNT] Durzan Stun Aura"] = {
427673,
},
["[DNT] Relaxation Zone"] = {
427675,
},
["Alara'shinu"] = {
427676,
},
["[DNT] Cancel Relax"] = {
427677,
},
["Relax"] = {
427679,
},
["[DNT] Relax Kill Credit"] = {
427680,
428423,
},
["Onda d'Urto Ardente"] = {
427681,
},
["Piccolo Irathion"] = {
427682,
},
["Regno della Tirannia"] = {
427684,
427687,
1276748,
},
["Superbloom: Flag Fruit Quests [DNT]"] = {
427685,
},
["[DNT] Generate Steamy Romance Novel"] = {
427689,
},
["Bersagliamento di Ciottoli"] = {
427690,
427692,
},
["[DNT] Generate Lore Book"] = {
427691,
},
["[DNT] Portal Aura"] = {
427695,
},
["Spawn Spell - Tutorial - Artifact Bunny 1[DNT]"] = {
427698,
},
["[DNT] Thunderstorm"] = {
427699,
},
["Ho Preso i Fiori!"] = {
427701,
},
["Spawn Spell - Tutorial - Monster Bunny [DNT]"] = {
427704,
},
["Health Drain (DNT)"] = {
427705,
1217575,
},
["Correnti Fatali"] = {
427708,
427709,
},
["Loaned Dragonriding Mount [DNT]"] = {
427716,
428350,
428352,
428353,
428354,
428355,
428365,
428440,
},
["[DNT] Aggro Spriggans"] = {
427720,
},
["Spawn Spell - Tutorial - Rock Bunny [DNT]"] = {
427723,
},
["Salatranza"] = {
427724,
},
["Start Convo [DNT]"] = {
427730,
428560,
428701,
436862,
436917,
436920,
},
["Pegno Depredato"] = {
427731,
},
["Fel Visual [DNT]"] = {
427734,
1253165,
},
["Distance Tracker [DNT]"] = {
427749,
435344,
435426,
435427,
438612,
1215177,
},
["Impeto Invernale"] = {
427759,
427760,
427761,
427762,
427763,
},
["Danza Deviante"] = {
427776,
427901,
},
["Manta del Mana Centracuori"] = {
427777,
},
["[DNT] Heart Visuals"] = {
427778,
428645,
},
["Occhi Solo per Te"] = {
427779,
},
["Evocazione: Simulatore Modulato di Appuntamenti"] = {
427782,
},
["Shooting Fire [DNT]"] = {
427784,
},
["Shoot Fire at Air Target [DNT]"] = {
427786,
},
["[DNT] Casting Rebirth"] = {
427787,
},
["[DNT] Donate 1"] = {
427788,
},
["[DNT] Donate 2"] = {
427789,
},
["[DNT] Donate 3"] = {
427790,
},
["[DNT] Donate 4"] = {
427791,
},
["Mai Dire Morto"] = {
427794,
},
["Furia del Sogno"] = {
427795,
},
["Fegato di Cinghiale Rarissimo e Perfettamente Intatto"] = {
427797,
427801,
},
["Moruud"] = {
427798,
},
["[DNT] Ringing Bell"] = {
427799,
},
["[DNT] Group Cheer"] = {
427806,
},
["[DNT] Defeated RP VO"] = {
427809,
},
["[DNT] Smolderon + Fyrakk Defeated RP Conversation"] = {
427811,
},
["Combinazione delle Fiale"] = {
427813,
},
["[DNT] Donate 4 - Tracker"] = {
427814,
},
["[DNT] Donate 3 - Tracker"] = {
427815,
},
["[DNT] Donate 2 - Tracker"] = {
427816,
},
["[DNT] World State Script"] = {
427818,
},
["[DNT] Create Item - Generic"] = {
427819,
},
["[DNT] Visible Aura"] = {
427820,
},
["Fiamma Camuffata"] = {
427821,
},
["[DNT] Spellvis for Painter's Palette 01"] = {
427822,
},
["Calcolo Entropico"] = {
427823,
427828,
427852,
427854,
},
["Scheggia di Sargerite"] = {
427824,
},
["[DNT] Smell Visual"] = {
427829,
},
["[DNT] Send O.D.I.E."] = {
427830,
},
["Crystal Ping [DNT]"] = {
427831,
427832,
427833,
427834,
427835,
},
["Potenziamento Immunità"] = {
427836,
},
["Ingranoomerang"] = {
427837,
427841,
427861,
427864,
427877,
427889,
},
["[DNT] Reset Kill Count"] = {
427838,
},
["Spore Reattive"] = {
427842,
1257006,
},
["[DNT] Boar Liver Scenario Marker"] = {
427843,
},
["Chiar di Luna Concentrato"] = {
427844,
},
["[DNT] Reveal Clues"] = {
427847,
},
["Elmo Depredato"] = {
427849,
},
["[DNT] Technoscrying - WQ"] = {
427850,
},
["Crystal Visible [DNT]"] = {
427855,
},
["Vuoto Sfrenato"] = {
427865,
427869,
},
["Vuoto Esposto"] = {
427872,
427879,
427880,
427882,
427883,
1226709,
1228151,
},
["[DNT] Stitches Scenario Marker"] = {
427874,
},
["Crystal Credit [DNT]"] = {
427881,
},
["Ventilazione della Forgia"] = {
427894,
},
["Tempesta di Dardi Cinerei"] = {
427899,
427919,
427920,
427921,
427922,
439640,
},
["[DNT] Pumpkin Scenario Marker"] = {
427923,
},
["Copie di Pip"] = {
427925,
427926,
427927,
},
["Crystal Location [DNT]"] = {
427935,
},
["Oggetto 1 - Applicazione/Mantenimento Aura"] = {
427936,
},
["10.2.5 AA Dowsing - Item 1 - 2. Summon"] = {
427937,
},
["Avvelenamento"] = {
427938,
1265510,
1265516,
1265518,
1265520,
1265521,
1265522,
},
["Combina Molti Guai di Baccaluna"] = {
427939,
},
["Oggetto 2 - Applicazione/Mantenimento Aura"] = {
427941,
},
["10.2.5 AA Dowsing - Item 2 - 2. Summon"] = {
427942,
},
["Oggetto 3 - Applicazione/Mantenimento Aura"] = {
427943,
},
["10.2.5 AA Dowsing - Item 3 - 2. Summon"] = {
427944,
},
["Prima Luce"] = {
427946,
},
["Miasma Lucido"] = {
427949,
428012,
428474,
},
["Current Target RP Point [DNT]"] = {
427953,
},
["[DNT] Aura - Disable Autoattack"] = {
427959,
},
["[DNT] Prototype - Attack 01"] = {
427961,
},
["Legame Ardente"] = {
427964,
},
["Reveal Felspreaders [DNT]"] = {
427965,
},
["Investigare con Catenaccio"] = {
427966,
427967,
430204,
430205,
},
["Talismano di Kevo ya Siti"] = {
427968,
},
["Evocazione: Drospini"] = {
427972,
427973,
},
["Globo di Fuoco"] = {
427977,
428553,
428556,
428558,
443918,
463956,
463974,
},
["Infusion Unlock Tracking Quest [DNT]"] = {
427978,
},
["[DNT] Hogger Scenario Marker"] = {
427981,
},
["[DNT] Prototype - Attack Generic"] = {
427990,
},
["Bengala Sentinella"] = {
427993,
433949,
},
["Drospini Sfrigolanti"] = {
427995,
},
["Fauci"] = {
427996,
},
["[DNT] Hakkar Scenario Marker"] = {
427997,
},
["[DNT] Prototype - Attack 02"] = {
427998,
},
["Ingresso alla Sala del Risveglio"] = {
428002,
459284,
},
["Scarabeo di Rame Ingioiellato"] = {
428005,
},
["Richiamo di Romuul"] = {
428007,
428008,
431236,
},
["Detonazione di Luce"] = {
428011,
448158,
452203,
452204,
452206,
1264696,
1282868,
},
["Incognitro, l'Indecifrabile Vilmoto"] = {
428013,
},
["Marcia del Drospo"] = {
428015,
428016,
},
["Uscita dalla Sala del Risveglio"] = {
428017,
},
["Filo della Potenza"] = {
428022,
443201,
443211,
443221,
452596,
452604,
452612,
452620,
},
["Please Clap [DNT]"] = {
428040,
},
["Generator Teleports [DNT]"] = {
428044,
},
["Marchio del Sognartiglio Boreale"] = {
428045,
},
["Globo Folgorante"] = {
428046,
428048,
},
["Campione Drospo"] = {
428049,
},
["Marchio del Sognartiglio Aurorale"] = {
428050,
},
["Scarabeo Regale Dorato"] = {
428060,
},
["Scarabeo di Zaffiro Ingioiellato"] = {
428062,
},
["Potenza Esplosiva"] = {
428064,
},
["Scarabeo di Giada Ingioiellato"] = {
428065,
},
["Ruggito Soverchiante"] = {
428066,
},
["Moto Fiammante Forgiata dall'Odio"] = {
428067,
},
["Mortociclo a Fuocovuoto"] = {
428068,
1231057,
},
["Apparizione/Sparizione"] = {
428070,
},
["Assalti della Tempesta"] = {
428071,
428078,
1296912,
},
["[DNT] Dream Ephemera Reset"] = {
428073,
},
["Paladino Sacro"] = {
428076,
462093,
1258016,
},
["Passo del Sogno"] = {
428077,
428102,
428641,
431820,
},
["Set: Fardello della Giustizia Implacabile"] = {
428081,
},
["Fusione Glaciale"] = {
428082,
428083,
428084,
},
["[DNT] Southshore vs Tarren Mill Scenario Marker"] = {
428085,
},
["Carica a Salto del Murloc"] = {
428087,
428107,
},
["Heritage Troll 1st Pass Info Dump [DNT]"] = {
428091,
428093,
},
["Emblema Onirico del Draghetto"] = {
428095,
},
["[DNT] Fish 1 Ridden"] = {
428098,
},
["[DNT] Guardian: Scenario Summon"] = {
428099,
},
["Trascinamento..."] = {
428101,
428123,
},
["[DNT] Fish 2 Ridden"] = {
428104,
},
["[DNT] Fish 3 Ridden"] = {
428105,
},
["[DNT] Fish 4 Ridden"] = {
428106,
},
["Spuntino per Nae'dra"] = {
428110,
},
["Pozza d'Acqua"] = {
428114,
},
["Self - Reward World Text [DNT] + Cooldown"] = {
428115,
},
["Cera Illimitata"] = {
428117,
},
["[DNT] Prototype - Minus Attack"] = {
428118,
},
["Set: Kit del Braccatore Nomade"] = {
428119,
},
["Cannone di Lava"] = {
428120,
429114,
449129,
449130,
449167,
449169,
},
["Medaglia d'Onore Gloriosa"] = {
428121,
432165,
},
["Lenti Fatate"] = {
428124,
},
["[DNT] Bomb Credit"] = {
428127,
},
["[DNT] Spellvis for Dragon Sign Placard 01"] = {
428129,
},
["[DNT] Prototype - Attack 03"] = {
428136,
},
["Compressione Spaziale"] = {
428139,
428148,
428207,
},
["[DNT] Summon Faerie Dragon"] = {
428141,
},
["[DNT]Dragon Green Cast Hand Low"] = {
428145,
},
["Collisione a Bassa Velocità"] = {
428147,
428152,
428156,
428157,
428159,
428163,
},
["Runa del Vincolo d'Ombra Agitata"] = {
428153,
},
["[DNT] Test Conversation"] = {
428154,
434615,
434617,
434618,
434619,
434620,
434621,
434623,
434813,
434815,
434816,
434817,
434818,
434819,
434821,
434822,
463983,
464222,
},
["[DNT] Prototype - Enemy Spell 01"] = {
428158,
},
["[DNT] Cinder Q'onzu Transformation"] = {
428162,
},
["[DNT] Guardian: Dagran Thaurissan II"] = {
428164,
428165,
},
["[DNT] Guardian: Magni Bronzebeard"] = {
428166,
428167,
},
["[DNT] Scalding Mornbrew Scenario Marker"] = {
428176,
},
["Infestazione Crescente"] = {
428177,
},
["Affinità Instabile"] = {
428179,
},
["Birra Calda"] = {
428180,
429916,
455019,
},
["Onnitempesta"] = {
428181,
428197,
428198,
428199,
},
["[DNT] Summon Spiders"] = {
428185,
},
["Scarica di Ragni"] = {
428186,
428187,
},
["Sabbie Disvelanti"] = {
428188,
428191,
436523,
436524,
1232807,
1232808,
},
["Icona di Mueh'zala"] = {
428189,
},
["Richiamo di Lilian"] = {
428190,
},
["Mueh'zala's Icon [Remove] [DNT]"] = {
428192,
},
["[DNT] Q'onzu Revert Transformation"] = {
428193,
},
["Redini di Anu'relos, Guida della Fiamma"] = {
428195,
},
["Lancio Birra Calda"] = {
428196,
},
["Monaco Misticismo"] = {
428200,
462090,
1258138,
},
["Canto di Scarti"] = {
428202,
428204,
428212,
428213,
428242,
428670,
430016,
430017,
},
["Annichilimento dell'Aracnide"] = {
428203,
},
["Spora Speculare"] = {
428205,
428206,
},
["[DNT] Reset"] = {
428210,
460431,
461729,
463600,
1266955,
},
["[DNT] Durzan Go Away Test"] = {
428211,
},
["[DNT] Prototype - Ability 2"] = {
428214,
428250,
},
["Evocazione: Globi"] = {
428215,
428217,
428870,
428875,
},
["Seguito da Lilian"] = {
428216,
},
["Set: Piastre dello Spezzadrachi"] = {
428218,
},
["Aura del Consumo d'Anima"] = {
428219,
428245,
},
["[DNT] Summon Daughter Validate"] = {
428220,
},
["Set: Piastre del Guardiascaglie"] = {
428222,
},
["Santuario della Candela"] = {
428225,
},
["Cicatrici della Sofferenza"] = {
428232,
},
["Set: Maglia dello Spezzadrachi"] = {
428234,
},
["Set: Maglia del Guardiascaglie"] = {
428236,
},
["Sfiati di Scarico"] = {
428239,
428819,
428820,
429467,
443954,
445541,
462372,
471583,
471646,
},
["Set: Cuoio dello Spezzadrachi"] = {
428240,
},
["[DNT] Summon Scalding Mornbrew Keg"] = {
428244,
},
["Set: Cuoio del Guardiascaglie"] = {
428246,
},
["Set: Stoffa dello Spezzadrachi"] = {
428247,
},
["Set: Stoffa del Guardiascaglie"] = {
428248,
},
["[DNT] Hide Me"] = {
428249,
},
["[DNT] Big Relax Kill Credit"] = {
428251,
},
["[DNT] Slippery Missiles"] = {
428253,
428254,
430357,
},
["Defibrillatore della Spedizione"] = {
428256,
},
["Arsenale: Martello Chiodato dello Spezzadrachi"] = {
428259,
428262,
},
["Arsenale: Clava dello Spezzadrachi"] = {
428260,
},
["Arsenale: Coltello dello Spezzadrachi"] = {
428264,
},
["Arsenale: Lame da Guerra dello Spezzadrachi"] = {
428265,
},
["Tattiche Subdole"] = {
428268,
429093,
429138,
442334,
},
["Arsenale: Ascia dello Spezzadrachi"] = {
428270,
},
["Arsenale: Scudo dello Spezzadrachi"] = {
428272,
},
["Risonanza Intrecciata"] = {
428273,
},
["Arsenale: Arma ad Asta dello Spezzadrachi"] = {
428274,
},
["Arsenale: Granspada dello Spezzadrachi"] = {
428275,
},
["Arsenale: Bastone dello Spezzadrachi"] = {
428277,
},
["Azzeramento Diminuzione degli Effetti della Semina"] = {
428280,
},
["Autoazzeramento Diminuzione degli Effetti della Semina"] = {
428282,
},
["Tutorial - Started Q02 [DNT]"] = {
428284,
},
["Arsenale: Mano Secondaria dello Spezzadrachi"] = {
428286,
},
["Arsenale: Bacchetta dello Spezzadrachi"] = {
428287,
},
["Accompanied by Vyranoth [dnt]"] = {
428288,
428290,
},
["Arsenale: Archibugio dello Spezzadrachi"] = {
428289,
},
["Ottimizzazione Configurazione"] = {
428292,
},
["Raffica di Colpi di Tridente"] = {
428293,
428294,
},
["[DNT] Spellvis for Djaradin - Broken Torch 01"] = {
428295,
},
["[DNT] Spellvis for Djaradin - Bloody Mug"] = {
428296,
},
["Dynamite Cosmetic [DNT]"] = {
428298,
},
["[DNT] Spellvis for Djaradin - Ancient Bolt 01"] = {
428299,
},
["[DNT] Spellvis for Djaradin - Deteriorated Banner 01"] = {
428300,
},
["Arsenale: Archibugio del Guardiascaglie"] = {
428301,
},
["Arsenale: Bacchetta del Guardiascaglie"] = {
428302,
},
["[DNT] Spellvis for Djaradin - Brittle Leather 01"] = {
428303,
},
["Arsenale: Mano Secondaria del Guardiascaglie"] = {
428305,
},
["Arsenale: Bastone del Guardiascaglie"] = {
428306,
},
["[DNT] Spellvis for Djaradin - Dessicated Scroll 01"] = {
428307,
},
["Arsenale: Granspada del Guardiascaglie"] = {
428308,
},
["Innaffiatura Fiore"] = {
428309,
},
["[DNT] Spellvis for Djaradin - Necklace 01"] = {
428310,
},
["Arsenale: Arma ad Asta del Guardiascaglie"] = {
428311,
},
["[DNT] Spellvis for Djaradin - Amulet 01"] = {
428312,
},
["Arsenale: Scudo del Guardiascaglie"] = {
428313,
},
["Accompanied by Vyranoth Cancel  [dnt]"] = {
428314,
},
["Arsenale: Ascia del Guardiascaglie"] = {
428315,
},
["[DNT] Spellvis for Djaradin - Trinket 01"] = {
428317,
},
["Arsenale: Lame da Guerra del Guardiascaglie"] = {
428318,
},
["Arsenale: Pugnale del Guardiascaglie"] = {
428319,
},
["[DNT] Leper Gnomes Scenario Marker"] = {
428320,
},
["Arsenale: Mazza del Guardiascaglie"] = {
428321,
},
["Arsenale: Clava del Guardiascaglie"] = {
428322,
},
["Arsenale: Spada Corta del Guardiascaglie"] = {
428323,
},
["[DNT] Cancel Order Up"] = {
428325,
},
["[DND] Altar Spawn In Effect"] = {
428330,
},
["Evocazione: Gnomi Contaminati"] = {
428333,
428335,
},
["Puntura Fusa"] = {
428338,
428339,
430044,
},
["[DNT] Scene: Play Placeholder"] = {
428340,
465231,
473863,
1213938,
1216165,
},
["Artigli Fusi"] = {
428345,
},
["Evocazione: Boss dell'Inchiostro"] = {
428346,
428347,
428348,
428349,
428356,
428357,
428590,
},
["Vilinvocazione"] = {
428351,
},
["Urto Fondente"] = {
428360,
},
["[DNT] Send O.D.I.E. Find Crown"] = {
428368,
},
["[DNT] Summon Scalding Mornbrew Keg - Steam 10+ Seconds (DTM)"] = {
428369,
},
["[DNT] Summon Scalding Mornbrew Keg - Steam 5+ Seconds (DTM)"] = {
428370,
},
["[DNT] Kill Credit: Departure Witnessed"] = {
428371,
},
["[DNT] Tour Credit"] = {
428372,
},
["Calcio Puntato!"] = {
428378,
428386,
428418,
430631,
430632,
443826,
454564,
460648,
1214313,
1214314,
1223347,
1223407,
1243709,
1249062,
1249063,
1250046,
1250047,
1252951,
1252977,
1253089,
1292522,
1330890,
},
["Candela Depredata"] = {
428379,
453791,
},
["Kill Credit to Tap List - Prophet [DNT]"] = {
428385,
},
["Passo Terrificante"] = {
428387,
428389,
},
["Prepare to Trigger FBB [DNT]"] = {
428390,
},
["Generic - Cannot Follow Player"] = {
428391,
},
["Ricostruzione Perfida"] = {
428394,
},
["Raffica Macchiante"] = {
428399,
428401,
428405,
428406,
428407,
},
["Nucleo Esplosivo"] = {
428400,
1251837,
1251845,
},
["Oscurità Macchiante"] = {
428404,
},
["Channel: Ancient Channel Green Magic [DNT]"] = {
428408,
},
["Evocazione: Tesoro"] = {
428411,
428432,
430742,
433657,
433661,
452835,
452851,
452852,
462631,
462632,
465330,
469206,
469335,
1213906,
1213907,
1213908,
1213909,
1216180,
1216854,
1217086,
1217428,
1238068,
1247231,
1247232,
1247238,
1247239,
1247240,
1247241,
1247242,
1247243,
1247245,
1247246,
1247248,
1257001,
1257002,
1259133,
1259134,
1259272,
1271461,
1278145,
1278146,
1280878,
1286133,
1294167,
1294169,
1298265,
1299575,
1309593,
1309594,
1309622,
1309623,
1309809,
1314035,
1317775,
1320397,
1322662,
1322663,
1322664,
1322665,
1322666,
},
["Ora dei Pugni!"] = {
428412,
},
["Bevanda Frizzante"] = {
428413,
428414,
},
["Visione degli Auchenai"] = {
428417,
430922,
},
["[DNT] Research - Site 02 - Aura"] = {
428419,
},
["Fuori a Pesca"] = {
428420,
},
["[DNT] Cancel Fishing"] = {
428421,
},
["[DNT] Goggles"] = {
428422,
},
["Maladaar Teleport [DNT]"] = {
428436,
},
["Rope Bindings - Akuda [DNT]"] = {
428443,
},
["[DNT] Pumpkin Ping"] = {
428445,
},
["Spawn Spell - Unique Find Bunny [DNT]"] = {
428446,
},
["Rope Bindings - Otharia [DNT]"] = {
428447,
},
["Bendaggio del Corridore nel Tempo"] = {
428448,
},
["[DNT] Get Plagued"] = {
428449,
},
["Presenza Infernale"] = {
428453,
428455,
},
["Arsenale: Martelli della Tempesta del Cavalcatempesta"] = {
428460,
},
["Fuoco alle Polveri"] = {
428464,
},
["Cancel All Candles [DNT]"] = {
428467,
430876,
},
["Decimazione del Risveglio"] = {
428471,
},
["Wind Tunnel Visual [DNT]"] = {
428475,
},
["Wind Cower Visual [DNT]"] = {
428476,
},
["Vulnerabilità Lucida"] = {
428479,
},
["Esecuzione Inebriante"] = {
428486,
428487,
428488,
},
["Disposizione Caotica"] = {
428492,
428493,
},
["[DNT] Rose Buff"] = {
428494,
},
["Rosa del Romanticismo"] = {
428495,
},
["[DNT] Teleport to Scenario"] = {
428496,
433190,
465496,
},
["Crescendo Ardente"] = {
428508,
428519,
428520,
428535,
},
["Ingredient A Visual"] = {
428509,
},
["Ombra Pulsante"] = {
428510,
},
["Ingredient B Visual"] = {
428511,
},
["Ingredient C Visual"] = {
428512,
},
["Ingredient D Visual"] = {
428513,
},
["Rituale Diabolico"] = {
428514,
470479,
},
["Anime Lacerate"] = {
428517,
},
["Segreti della Congrega"] = {
428518,
},
["Sfacelo"] = {
428522,
433885,
434635,
434636,
},
["Arte Demoniaca: Supremo"] = {
428524,
},
["Detonazione d'Inchiostro"] = {
428526,
},
["Shadow Aura (DNT)"] = {
428529,
},
["Sputo Torbido"] = {
428530,
},
["Cleanup After Cutscene TPT [DNT]"] = {
428534,
},
["10.2.5 AA Technoscrying - Scenario - Step 6578 - Conversation - Hidden Runes Instructions"] = {
428536,
},
["10.2.5 AA Technoscrying - Scenario - Step 6195 - Conversation - Relic Analysis Instructions"] = {
428537,
},
["Armonizzazione"] = {
428540,
447482,
456491,
457072,
457101,
1245447,
1245926,
},
["[DNT] Mythic Add Energy Controller"] = {
428543,
},
["Treant Lunari"] = {
428544,
},
["Sensibilità al Tremore"] = {
428546,
428551,
429264,
429276,
431696,
},
["Cubo di Scarti"] = {
428547,
428555,
},
["[DNT] Teleport Out of Scenario Completed"] = {
428550,
},
["Cancel Fire Totem [DNT]"] = {
428552,
},
["[DNT] RP Scene"] = {
428554,
1281314,
1282065,
},
["Sigilli Illuminati"] = {
428557,
428595,
},
["Tiki Mask Visual"] = {
428559,
},
["Lancio Banchetto"] = {
428562,
},
["Soffusione delle Fiamme"] = {
428564,
428566,
},
["Evocazione: Madre del Caos"] = {
428565,
},
["Evocazione: Supremo"] = {
428571,
},
["Lancio Caccia"] = {
428573,
},
["Lancio MM"] = {
428575,
},
["Lancio Segrete"] = {
428576,
},
["Lancio Ricercatori"] = {
428578,
},
["Lancio Fiutatutto"] = {
428579,
},
["Lancio Soffusione"] = {
428580,
},
["Lancio Fenditura del Tempo"] = {
428581,
},
["Lancio Sovronirico"] = {
428582,
},
["Lancio Superfioritura"] = {
428583,
},
["Lancio Dono di Smeraldo"] = {
428584,
},
["[DNT] Green Hills Scenario Marker"] = {
428585,
},
["Fel Spreader Decal [DNT]"] = {
428586,
},
["Eco di Nihilam"] = {
428587,
},
["Suono Irritante"] = {
428588,
},
["Sparring Aura: Attack2H [DNT] - interruptable"] = {
428592,
},
["Attack2H>CombatWound - interruptable"] = {
428593,
},
["Diluvio di Feccia"] = {
428594,
428616,
428617,
428618,
428619,
428632,
},
["Lancio di Ripiego"] = {
428599,
},
["Fiamma dell'Ascesa"] = {
428603,
},
["Forgiafiamma"] = {
428605,
},
["Chi di Lama Ferisce"] = {
428607,
428608,
},
["[DNT] Hold Camera"] = {
428614,
471546,
},
["Inchiostro Zampillante"] = {
428621,
428627,
428809,
},
["Piuma della Luna Rosso Fuoco"] = {
428622,
},
["Raggio della Crescita Invadente"] = {
428624,
},
["Stormrider Ping <DNT>"] = {
428630,
},
["[DNT] Giant Robo Rust"] = {
428635,
},
["Rush'kah Indossata"] = {
428638,
448177,
},
["Confortato"] = {
428643,
},
["Uscita dalla Sale del Risveglio"] = {
428649,
},
["Contraccolpo Ardente"] = {
428650,
},
["Frenesia al Cioccolato"] = {
428653,
},
["Cancel All Holding Ingredient Auras [DNT]"] = {
428662,
},
["[DNT]Cosmetic Salute"] = {
428664,
},
["[DNT]Cosmetic Fireball"] = {
428666,
},
["Rivelazione dei Presagi"] = {
428667,
},
["[DNT] Void Zone - Creature Control - Aura - Disable Autoattack"] = {
428671,
},
["[DNT]Cosmetic Flamestrike"] = {
428675,
428676,
428677,
},
["11.0 Dungeon - Kobold - Track Indicator - JZM"] = {
428678,
},
["Arsenale: Lame del Tempio Sussurrante"] = {
428681,
},
["Event if Gilneas Reclaim Q3a/b Both Accepted [DNT]"] = {
428684,
},
["Goccia Fiammante"] = {
428689,
},
["Lancio Fruttorpore"] = {
428702,
},
["Richiamo della Macchina"] = {
428704,
},
["[DNT]Create Mini-Boss Location"] = {
428705,
1226845,
1226846,
},
["Martello Igneo"] = {
428711,
},
["Group Visible [DNT]"] = {
428712,
},
["[DNT]Kagan Dummy"] = {
428714,
},
["Objective 1 - Step 3 Event [DNT]"] = {
428719,
},
["Anello d'Erba"] = {
428725,
},
["Objective 2- Step 3 Event [DNT]"] = {
428727,
},
["Segnale Attaccante Anello di Erba"] = {
428729,
},
["Armonia del Boschetto"] = {
428731,
428735,
428737,
},
["Set: Retaggio dei Draenei"] = {
428734,
1270287,
},
["Brace della Compagnia"] = {
428736,
},
["Set: Emblemi Aggiuntivi di Telhamat"] = {
428742,
},
["Set: Emblemi Aggiuntivi della Perduta Embaari"] = {
428744,
},
["Set: Vigore del Tempio di Telhamat"] = {
428745,
},
["Fiamma Brulicante"] = {
428748,
428749,
},
["[DNT] Ahh, Bees!"] = {
428752,
},
["[DNT] Druid Owl RP Ability"] = {
428757,
},
["Port [DNT]"] = {
428759,
},
["Blocco Cavalcatura"] = {
428760,
},
["Bomba di Piume"] = {
428765,
428766,
428767,
428770,
},
["Perle da Preghiera Divine"] = {
428768,
},
["Aiutare l'Accordo Accettata"] = {
428772,
},
["Uninteractible Dummy Spell"] = {
428777,
428778,
},
["Draghetto Salvato"] = {
428781,
},
["Guscio dello Scarabeo"] = {
428788,
},
["Rifornimenti d'Archeologia"] = {
428790,
},
["Gigantificatore"] = {
428791,
},
["Cancel Carrying Supplies [DNT]"] = {
428798,
},
["[DNT]Cosmetic Forge Blast"] = {
428799,
},
["[DNT]Forge Cosmetic Missile"] = {
428800,
},
["Collana del Tempo"] = {
428802,
428803,
},
["Purified [DNT]"] = {
428808,
},
["Dancing Dreamtalon Kits Summon 2 NE[DNT]"] = {
428810,
},
["Dancing Dreamtalon Kits Summon 3 NW[DNT]"] = {
428811,
},
["Purifier Death [DNT]"] = {
428812,
},
["Sognartigli Danzanti"] = {
428814,
428883,
},
["Rosa dell'Amicizia"] = {
428817,
},
["Generic Hint"] = {
428821,
},
["Eruzione Verdeggiante"] = {
428822,
428823,
428825,
428834,
},
["Dancing Dreamtalon Kits Summon 1 N[DNT]"] = {
428824,
},
["Rosa della Purezza"] = {
428826,
},
["Rosa della Gioia"] = {
428827,
},
["Vincolamento"] = {
428829,
428854,
428860,
443957,
},
["Rosa dell'Indipendenza"] = {
428830,
},
["Rosa dei Sogni Realizzati"] = {
428831,
},
["Rosa della Tragedia"] = {
428832,
},
["[DNT]Make the Kits Dance"] = {
428833,
},
["[DNT] Licking Salt"] = {
428835,
},
["Potenza della Natura"] = {
428859,
428866,
449001,
},
["[DNT] Superbloom Dome Area Trigger Visual"] = {
428862,
},
["Dancing Dreamtalon Kits Summon 1 N BUNNY"] = {
428867,
},
["Ruggito Putrido"] = {
428868,
},
["Attivazione Ventilazione"] = {
428871,
428877,
},
["[DNT]Dreamtalon Kit 1 Maintain"] = {
428873,
},
["[DNT]Dreamtalon Kit 2 Maintain"] = {
428874,
},
["[DNT]Dreamtalon Kit 3 Maintain"] = {
428876,
},
["Frantumazione Roccia"] = {
428879,
},
["Soppressione Vincolante"] = {
428880,
},
["[DNT] Summon Tiger"] = {
428882,
},
["Consegna Manufatto per Zenata!"] = {
428891,
},
["Assalto Spaccapietra"] = {
428894,
},
["Devastazione Cinerea"] = {
428896,
428901,
428902,
428904,
},
["Forsaken Attack [DNT]"] = {
428897,
},
["Tesoro Onirico Germogliante"] = {
428903,
},
["Tesoro Onirico Promettente"] = {
428905,
},
["Tesoro Onirico Fiorente"] = {
428906,
},
["Pagina all'Asta"] = {
428910,
},
["Circoli Incisi nell'Anima"] = {
428911,
},
["[DNT] Apply Costume"] = {
428923,
471666,
},
["Tentacoli Stringenti"] = {
428926,
428939,
428942,
},
["Lotto all'Asta"] = {
428928,
428978,
428981,
},
["Uscita dalla Superfioritura"] = {
428931,
},
["Premonizione di Consapevolezza"] = {
428933,
438734,
},
["Premonizione di Conforto"] = {
428934,
438854,
443526,
459971,
},
["Cosmetic - Holy Precast and Holy Flash Cast [DNT]"] = {
428945,
},
["Asfissia Cinerea"] = {
428946,
},
["Corda di Sicurezza Malfunzionante"] = {
428947,
},
["Infiorescenza Vibrante"] = {
428948,
428949,
428951,
},
["Zenata Delivery Conversationn [DNT]"] = {
428950,
},
["Waxbeard Kill Taunt [DNT]"] = {
428953,
},
["Ombre di Fiammoscura"] = {
428954,
430441,
},
["[DNT] Sprucecrown Beam"] = {
428955,
},
["Guanto Lungo Fuso"] = {
428962,
428963,
428964,
},
["Guanto Lungo d'Ombra"] = {
428965,
428966,
428967,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 0.75, Up 0.2) - Pets"] = {
428975,
},
["[DNT] Force Walk"] = {
428976,
},
["Boschetto Malvagio"] = {
428987,
428992,
},
["Elemental Death [DNT]"] = {
428990,
},
["Pagina Bottino"] = {
429004,
},
["Prova dei Loa"] = {
429013,
448476,
},
["Presenza del Cambiamento"] = {
429015,
},
["Lame Corrompenti"] = {
429016,
429017,
},
["Dispersione della Candela"] = {
429019,
},
["[DNT] Summon Mount Set [Dragonriding]"] = {
429022,
},
["Sovraccarico di Corruzione"] = {
429029,
},
["Teletrasporto di Valdrakken all'Accampamento Centrale"] = {
429033,
},
["Portale: Accampamento Centrale"] = {
429034,
},
["Totem del Vortice della Tempesta"] = {
429036,
429037,
},
["Stun Visuals - Cloudsong [DNT]"] = {
429042,
},
["Pioggia d'Oscurità"] = {
429046,
429047,
429049,
},
["Anatroccolo Deciso"] = {
429053,
},
["Anatroccolo Selvaggio"] = {
429055,
},
["Finacaro"] = {
429058,
},
["Delay for Stun Visuals - Cloudsong [DNT]"] = {
429059,
},
["[DNT] Fiery Entrance"] = {
429060,
429065,
},
["Transform Invisible [DNT]"] = {
429061,
1281991,
},
["Fogliame Concentrato"] = {
429062,
},
["Fagliuzza"] = {
429064,
},
["Sollievo dalla Frustrazione"] = {
429066,
},
["Cucciolo di Fol'ya"] = {
429068,
},
["Mordiresina"] = {
429070,
},
["Barriera di Pietra Fusa"] = {
429071,
},
["Grido dell'Annichilan"] = {
429072,
},
["Scarlopode"] = {
429073,
},
["Gusciopietra"] = {
429074,
},
["[DNT] Threat Assignment"] = {
429076,
},
["Stun Visuals - Gnarlroot [DNT]"] = {
429080,
},
["Aura di Mueh'zala"] = {
429081,
},
["Delay for Stun Visuals - Gnarlroot [DNT]"] = {
429082,
},
["Stun Visuals - Elderbranch [DNT]"] = {
429084,
},
["Delay for Stun Visuals - Elderbranch [DNT]"] = {
429085,
},
["Reset Trigger"] = {
429089,
},
["[DNT] Special Attack Enable Aura"] = {
429094,
},
["It's Gonna Blow! [DNT]"] = {
429095,
429096,
},
["[DNT] Invis Vision"] = {
429097,
473228,
},
["Lukou Aura (DNT)"] = {
429100,
},
["Controllo Scenario Zona Principale"] = {
429102,
445299,
450755,
},
["Avanzamento Scenario Zona Principale"] = {
429104,
445296,
450753,
},
["Ripristino Metalli"] = {
429109,
},
["Dardo di Lega"] = {
429110,
},
["[DNT] Void Zone - Creature Control - Spawn Spell"] = {
429111,
},
["Chiusura Scenario Zona Principale"] = {
429112,
445298,
450751,
},
["Vitalità Infernale"] = {
429115,
434559,
},
["[DNT] Periodic Scaling Spawn"] = {
429126,
429371,
429464,
429471,
432097,
432336,
432337,
432342,
433320,
433393,
433394,
436164,
436165,
436166,
436167,
440109,
440110,
440111,
440112,
445775,
445888,
463177,
464057,
1218296,
1234204,
1234205,
1234206,
1234207,
1237383,
},
["[DNT] Summon Envoy Spirit"] = {
429129,
},
["Baluardo Infernale"] = {
429130,
434561,
},
["[DNT] Elemental Barrage - Fire"] = {
429132,
},
["Runa del Vincolo d'Ombra"] = {
429136,
},
["Vello Sofico Concentrato"] = {
429137,
429239,
},
["Glifo - Camaleonte Lunare"] = {
429140,
429149,
},
["Camaleonte Lunare"] = {
429141,
},
["[DNT] Update Phases on Aura Removed"] = {
429148,
},
["Bruciatura Vorticosa"] = {
429153,
},
["Set ImmuneNPC OFF"] = {
429161,
},
["Calore Astrale"] = {
429166,
},
["Visione Terrificante"] = {
429172,
},
["Evocazione: Ricettatore Drachilingua"] = {
429181,
},
["[DNT] Blazing Soul"] = {
429185,
},
["[DNT] Normal Loot"] = {
429186,
429702,
},
["[DNT] Elite Loot"] = {
429187,
},
["[DNT] Rare Elite Loot"] = {
429188,
},
["[DNT] Zone Boss Loot"] = {
429189,
463134,
463142,
},
["Tramonto Romantico"] = {
429190,
},
["Mantenimento Tramonto Romantico"] = {
429191,
},
["Lucciole a Mezzanotte"] = {
429192,
},
["[DNT] Ram Brother Butting"] = {
429193,
},
["Mantenimento Lucciole a Mezzanotte"] = {
429194,
},
["Mantenimento Temporale"] = {
429197,
},
["Dancer Lukou Aura (DNT)"] = {
429203,
},
["Invisible Channel Beam [DNT]"] = {
429205,
},
["[DNT] Witness Ram Brothers Reunited"] = {
429208,
},
["Campione delle Lame"] = {
429211,
},
["Infiorescenza di Solealto"] = {
429214,
429216,
436465,
},
["Bocciolo Generoso"] = {
429215,
},
["Benedizione del Sogno di Smeraldo"] = {
429219,
429223,
429226,
429929,
429943,
},
["[DNT] Sound Smoketest Beam"] = {
429220,
},
["Spore Alacri"] = {
429225,
},
["Robustezza della Natura"] = {
429227,
},
["Scudo del Mastro Meccanista"] = {
429230,
429231,
429232,
436466,
},
["Ordine Indomabile (Altro, Sé)"] = {
429235,
},
["[DNT] Replay Conversation"] = {
429236,
463898,
},
["Sangue di Genesauro Coagulato"] = {
429244,
},
["Genesi Primordiale"] = {
429246,
},
["Found Special Rock [DNT]"] = {
429253,
},
["Rabdomanzia Acquea"] = {
429257,
429648,
429649,
429650,
},
["[DNT] Local Stories Quest Unlock"] = {
429258,
},
["Arricchimento Acqueo"] = {
429262,
},
["Aiuuuuuuto!!!"] = {
429266,
},
["Difesa di Xeri'tac"] = {
429267,
429268,
429594,
429595,
},
["[DNT] Portal Active"] = {
429269,
},
["Vantaggio dell'Arcanista"] = {
429270,
429273,
436459,
},
["Protezione Antica"] = {
429271,
},
["Rifioritura Antica"] = {
429272,
},
["Portale: Vashj'ir"] = {
429274,
},
["Brutalizzato"] = {
429277,
},
["Terreno Spesso"] = {
429279,
},
["Gnarlroot Name Change [DNT]"] = {
429285,
},
["Elderbranch Name Change [DNT]"] = {
429287,
},
["Cloudsong Name Change [DNT]"] = {
429289,
},
["Consegna Manufatto per Roska!"] = {
429291,
},
["Consegna Manufatto per Nirobin!"] = {
429293,
},
["Nirobin Delivery Conversation [DNT]"] = {
429294,
},
["Coraggio del Lupo Solitario"] = {
429296,
},
["Regolamento di Conti della Natura"] = {
429297,
429300,
429324,
429326,
},
["Roska Delivery Conversation [DNT]"] = {
429299,
},
["Nucleo Carbonizzato"] = {
429301,
429700,
},
["Portale: Drustvar"] = {
429302,
},
["Risonanza del Sogno"] = {
429316,
429317,
429323,
429325,
},
["Portale: Flusso Temporale"] = {
429322,
},
["Rimozione Aure di Conciatura"] = {
429331,
},
["Rimozione Aure d'Incantamento"] = {
429333,
},
["Rimozione Aure di Runografia"] = {
429334,
},
["Rimozione Schivata e Parata"] = {
429342,
},
["Gilgoblin Cosmetics"] = {
429345,
},
["Return to Default Cosmetic"] = {
429362,
},
["Stendardo Sognante degli Aspetti"] = {
429364,
},
["Ricordi Sottoequipaggiati"] = {
429376,
},
["[DNT] Hitch"] = {
429392,
},
["[DNT] Heart Visual Aura"] = {
429395,
429397,
},
["[DNT] Heart Visual"] = {
429396,
},
["Espansività"] = {
429399,
},
["Ispirazione del Boschetto"] = {
429402,
},
["[DNT] Defias Bandanas++"] = {
429403,
},
["Fuoco della Vittoria"] = {
429410,
429412,
436467,
},
["Benedizione della Driade"] = {
429415,
},
["Incantamenti Potenti"] = {
429420,
},
["Teino"] = {
429423,
},
["Consapevolezza del Lupo Solitario"] = {
429424,
},
["Totem della Scarica Terrestre"] = {
429427,
},
["Not Used"] = {
429430,
455992,
},
["Infusione Sbocciante"] = {
429433,
429438,
429474,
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
["Alla Ricerca della Conoscenza!"] = {
429461,
},
["[DNT] Defias Bandanas Quest Activate"] = {
429463,
},
["Sito Grande - Preparazione per il Boss - Testa Parlante"] = {
429465,
},
["[DNT] Any Quest Completed"] = {
429466,
},
["Set: Retaggio dei Lanciascura"] = {
429468,
},
["Pugnalata dell'Incubo"] = {
429476,
},
["Tu No Prendere Candela"] = {
429479,
429480,
},
["Gancio per Zucca"] = {
429481,
429561,
442382,
},
["[DNT] Alliance Approach Harbor"] = {
429482,
},
["Korgran stealthing to cave"] = {
429484,
},
["Fire Conversation [DNT]"] = {
429486,
429915,
429923,
},
["Spinta Rocce"] = {
429488,
},
["Zucca Trascinata"] = {
429489,
},
["Mucchio di Macerie"] = {
429490,
429494,
429495,
},
["[DNT] Devour Essence"] = {
429492,
},
["Teleport to Rubble [DNT]"] = {
429500,
440763,
},
["Rubble Pile Backup [DNT]"] = {
429502,
},
["Clear Rubble [DNT]"] = {
429506,
429508,
},
["Theater Troupe: OPT-IN Aura [DNT]"] = {
429507,
},
["Reset Auras [DNT]"] = {
429509,
453362,
},
["[DNT] Spellvis for Shovel 01"] = {
429510,
},
["Rock Eject [DNT]"] = {
429512,
},
["[DNT] Spellvis for Blacksmith Hammer 02"] = {
429513,
},
["Rubble Despawn [DNT]"] = {
429514,
},
["[DNT] Spellvis for Test Tube 02"] = {
429515,
},
["[DNT] Question Mark"] = {
429516,
},
["Evocazione: Acaro Inasprito dall'Ombra"] = {
429517,
429518,
},
["Richiamo Lunare"] = {
429523,
1253852,
},
["Unleash Corruption - (Reuse)"] = {
429525,
},
["Korgran walks back home"] = {
429527,
},
["Consapevolezza Lunare"] = {
429530,
},
["Esposizione Atmosferica"] = {
429532,
430589,
},
["Pelliccia Luccicante"] = {
429533,
},
["[DNT] Gold Dust++"] = {
429534,
},
["[DNT] Love Letters++"] = {
429535,
},
["Consapevolezza Astrale"] = {
429536,
},
["Polvere di Luna"] = {
429538,
},
["Lunazione"] = {
429539,
},
["Ingranaggio Censurante"] = {
429545,
452897,
},
["[DNT] Love Letter"] = {
429554,
},
["Energizzazione Magnetite"] = {
429555,
},
["Scarpe da Schianto"] = {
429558,
},
["Gear Area Trigger"] = {
429562,
429564,
429574,
},
["Allarme Arancione!"] = {
429569,
429885,
},
["[DNT] Gold Dust Quest Activate"] = {
429571,
},
["[DNT] Love Letters Quest Activate"] = {
429572,
},
["10.7 - promo - WAR Machine - Foil Heal up"] = {
429577,
},
["Dominio Abissale"] = {
429581,
456323,
},
["[DNT] Sleepy Sheep Zzzs"] = {
429584,
},
["[DNT] Spellvis for Drakonid Spoon 01"] = {
429585,
},
["[DNT] Spellvis for Drakonid Brush 02"] = {
429587,
},
["Pozza di Sangue Velenoso"] = {
429588,
},
["[DNT] Spellvis for Garden Shovel 02"] = {
429590,
},
["[DNT] Spellvis for Blacksmith Tongs 01"] = {
429591,
},
["[DNT] Summon Faerin and Anduin"] = {
429605,
},
["[DNT]Beetle Pen Rewards Medium"] = {
429606,
},
["[DNT] Summon Faerin"] = {
429609,
},
["[DNT] Relaxed Sit with Drink"] = {
429612,
430464,
},
["Telaio Incombente"] = {
429615,
429681,
429682,
429684,
429714,
429785,
429986,
430367,
},
["Provocazione Follia"] = {
429616,
455263,
},
["Totem del Maleficio"] = {
429622,
429623,
},
["Vigore Colossale"] = {
429634,
440989,
},
["Supremazia del Colosso"] = {
429636,
},
["Artista Marziale"] = {
429638,
},
["Frullaossa"] = {
429639,
458480,
},
["Sorti della Battaglia"] = {
429641,
},
["Montagna di Muscoli e Cicatrici"] = {
429642,
},
["Rullo Compressore"] = {
429643,
},
["Abitudine al Dolore"] = {
429644,
},
["La Forza Genera Forza"] = {
429645,
},
["Polmoni Potenti"] = {
429646,
},
["Assalti Esperti"] = {
429647,
},
["[DNT] Cancel Summon Faerin and Anduin"] = {
429653,
},
["Scarpe Depredate"] = {
429656,
},
["Suono Rabbioso"] = {
429664,
},
["[DNT]Award Currency 500 Beetle"] = {
429665,
},
["Comando Stellare"] = {
429668,
},
["[DNT] Loom Node"] = {
429669,
},
["Fiamma della Candela"] = {
429670,
429675,
429706,
431203,
},
["[DNT] Near a City Guard"] = {
429689,
},
["Caffè Freddo"] = {
429691,
},
["[DNT] Marker Aura - Searing Gorge"] = {
429693,
},
["Evento del Teatro"] = {
429698,
},
["[DNT] Void Zone - Ranged Attacker Behavior Area Trigger Aura"] = {
429703,
},
["[DNT]Snail Go Home Ping"] = {
429705,
},
["[DNT] Void Zone - Ranged Attacker Flee Aura"] = {
429708,
},
["Formazione Fiamme"] = {
429710,
},
["Scenario Zona Principale Boss Pre-evento + Pubblicità"] = {
429715,
445297,
450750,
},
["Salto dei Coboldi"] = {
429717,
429718,
429727,
},
["[DNT] Void Zone Creature Init"] = {
429738,
},
["Remy"] = {
429739,
451914,
},
["Cristallo Caricato"] = {
429741,
429744,
432902,
1236135,
1236169,
1236279,
1241240,
},
["[DNT] Beetle Health Reset"] = {
429745,
},
["Jaina Channel [DNT]"] = {
429751,
429752,
},
["[DNT]Award Small Amount of Beetle Currency"] = {
429755,
},
["[DNT] Elemental Barrage - Water"] = {
429767,
},
["Raffica d'Aria"] = {
429769,
429771,
},
["[DNT] Elemental Barrage - Air"] = {
429770,
},
["Raffica di Terra"] = {
429774,
429776,
},
["[DNT] Elemental Barrage - Earth"] = {
429775,
},
["[DNT] Summon ODIE"] = {
429786,
},
["[DNT] Trade District Aura"] = {
429789,
},
["Tirapugni Imbottito"] = {
429799,
},
["Paranocche d'Ottone di Brax"] = {
429802,
},
["Survivor Credit [DNT]"] = {
429810,
},
["Void Beam [DNT]"] = {
429814,
451443,
451810,
453198,
1254308,
1263483,
},
["[DNT] 10.2.5 AA Technoscrying - WQ - Cancel Scrying Mode"] = {
429815,
},
["Scarabeo Cavalcabile"] = {
429816,
},
["Conversazione / Uccisione"] = {
429817,
},
["[DNT]Egg Sac Spell Visual"] = {
429833,
},
["Aura di Fase"] = {
429852,
},
["Ricordi di Teldrassil"] = {
429873,
},
["Spirito di Teldrassil"] = {
429874,
431585,
},
["Globi dell'Ombra"] = {
429876,
},
["Santuario dell'Aria"] = {
429880,
430280,
443868,
443871,
452743,
452746,
},
["Aria Respirabile"] = {
429881,
},
["Lancio Pozione di Mana"] = {
429882,
429883,
},
["Inizializzazione Ricerca"] = {
429887,
430355,
430889,
430898,
430920,
430933,
},
["[DNT]Controller Cast See Egg Sac"] = {
429888,
},
["Tocco del Rancore"] = {
429893,
},
["Visuale Destinazione Piuma Mitica"] = {
429897,
},
["Tenebre di Nathreza"] = {
429899,
},
["[DNT] Ramulost Rumors Kill Credit Kiespuch"] = {
429901,
},
["Crudeltà di Kerxan"] = {
429902,
},
["Vincolafiamma"] = {
429903,
452413,
},
["Dagran Credit [DNT]"] = {
429904,
},
["[DNT] Angry Chicken - Auto Attack"] = {
429909,
},
["Utilizzo Pietra dell'Anima"] = {
429911,
},
["Soulstone Visual [DNT]"] = {
429912,
},
["[DNT]Player Cast View Egg Sacs"] = {
429914,
},
["Macchina Infernale"] = {
429917,
},
["[DNT] Witherbark Raptor - Auto Attack"] = {
429918,
},
["Mucchio di Cavoli"] = {
429920,
},
["Creazione Scintilla del Risveglio"] = {
429921,
},
["[DNT] Target Point"] = {
429922,
},
["Troppa Caffeina"] = {
429924,
},
["Treno dei Trogg!"] = {
429925,
},
["Cavolo"] = {
429928,
429957,
},
["Lancio Antidoto"] = {
429935,
429938,
},
["Emblema Risvegliato del Dragone Incantato"] = {
429945,
},
["Emblema Risvegliato dell'Aspetto Incantato"] = {
429947,
},
["Emblema Risvegliato del Draghetto Incantato"] = {
429948,
},
["Arcane Beam [DNT]"] = {
429954,
456511,
},
["[DNT] Ramulost Rumors Kill Credit 3X"] = {
429962,
},
["[DNT] Ramulost Rumors Kill Credit Kinnisant"] = {
429963,
},
["[DNT] Ramulost Rumors Kill Credit Langan"] = {
429964,
},
["[DNT] Ramulost Rumors Kill Credit Fuoleim"] = {
429965,
},
["[DNT] Ramulost Rumors Kill Credit Tofstrun"] = {
429966,
},
["[DNT] Ramulost Rumors Kill Credit Silbarspra"] = {
429967,
},
["[DNT] Ramulost Rumors Kill Credit Buhisan"] = {
429968,
},
["Mucchio di Carote"] = {
429971,
},
["[DNT]Make Beetle Animkit"] = {
429978,
},
["Scava, Scarabeo, Scava!"] = {
429979,
},
["Missili Selvaggi"] = {
429992,
429993,
},
["Entità Misteriosa"] = {
429994,
},
["Druido Addormentato"] = {
429995,
},
["Scarto Fiammeggiante"] = {
429996,
429999,
430000,
462373,
462376,
},
["Maleficio Acquatico"] = {
430001,
430634,
452528,
1242668,
},
["Relic Cosmetic [DNT]"] = {
430015,
},
["Trascinamento Calamaro Completato"] = {
430022,
},
["Badili per Eadweard!"] = {
430028,
},
["Libri per Eadweard!"] = {
430033,
},
["Pescelancia"] = {
430036,
430037,
430039,
},
["Urla Roventi"] = {
430051,
430052,
430053,
430444,
431887,
431888,
},
["[DNT] Talking Head"] = {
430054,
445173,
464218,
1241054,
1242029,
1245165,
},
["Amuleto Ingioiellato del Combattente Draconico"] = {
430055,
},
["Anello con Sigillo Ingioiellato del Combattente Draconico"] = {
430056,
},
["Maschera Resiliente del Combattente Draconico"] = {
430057,
},
["Corazza Resiliente del Combattente Draconico"] = {
430058,
},
["Calzoni Resilienti del Combattente Draconico"] = {
430059,
},
["Spalletti Resilienti del Combattente Draconico"] = {
430060,
},
["Guanti Resilienti del Combattente Draconico"] = {
430061,
},
["Stivali Resilienti del Combattente Draconico"] = {
430062,
},
["Bracciali Leggeri Resilienti del Combattente Draconico"] = {
430063,
},
["Cintura Resiliente del Combattente Draconico"] = {
430064,
},
["Copricapo Adamantino del Combattente Draconico"] = {
430065,
},
["Cotta di Maglia Adamantina del Combattente Draconico"] = {
430066,
},
["Gambiere Adamantine del Combattente Draconico"] = {
430067,
},
["Spalline Adamantine del Combattente Draconico"] = {
430068,
},
["Guanti Lunghi Adamantini del Combattente Draconico"] = {
430069,
},
["Stivaletti Adamantini del Combattente Draconico"] = {
430070,
},
["Polsiere Adamantine del Combattente Draconico"] = {
430071,
},
["Cinturone Adamantino del Combattente Draconico"] = {
430072,
},
["Mantello di Stoffabrada del Combattente Draconico"] = {
430073,
},
["Tunica di Stoffabrada del Combattente Draconico"] = {
430074,
},
["Stivaletti di Stoffabrada del Combattente Draconico"] = {
430075,
},
["Guanti di Stoffabrada del Combattente Draconico"] = {
430076,
},
["Cappuccio di Stoffabrada del Combattente Draconico"] = {
430077,
},
["Gambiere di Stoffabrada del Combattente Draconico"] = {
430078,
},
["Spalletti di Stoffabrada del Combattente Draconico"] = {
430079,
},
["Fascia di Stoffabrada del Combattente Draconico"] = {
430080,
},
["Fasce di Stoffabrada del Combattente Draconico"] = {
430081,
},
["Bracciali Foderati di Draconium del Combattente Draconico"] = {
430082,
},
["Pettorale Corazzato di Draconium del Combattente Draconico"] = {
430083,
},
["Guanti Lunghi di Draconium del Combattente Draconico"] = {
430084,
},
["Gambiere Rinforzate di Draconium del Combattente Draconico"] = {
430085,
},
["Elmo di Draconium del Combattente Draconico"] = {
430086,
},
["Paraspalle di Draconium del Combattente Draconico"] = {
430087,
},
["Calzari di Draconium del Combattente Draconico"] = {
430088,
},
["Cintura Foderata di Draconium del Combattente Draconico"] = {
430089,
},
["Medaglione del Combattente Draconico"] = {
430090,
},
["Fregio dell'Alacrità del Combattente Draconico"] = {
430091,
},
["Emblema del Combattente Draconico"] = {
430092,
},
["Occhiali di Stoffa del Combattente Draconico"] = {
430093,
},
["Occhiali di Cuoio del Combattente Draconico"] = {
430094,
},
["Occhiali di Maglia del Combattente Draconico"] = {
430095,
},
["Occhiali a Piastre del Combattente Draconico"] = {
430096,
},
["Working: Using Rope [DNT]"] = {
430111,
},
["Skardyn Void Visual"] = {
430112,
},
["Attack2HL Modified: Rope Pull [DNT]"] = {
430114,
},
["Kit di Riparazione Fradicio"] = {
430115,
},
["Utilizzo Remoto"] = {
430118,
433180,
436009,
446117,
1286576,
},
["Cannone Anti-Kobyss"] = {
430119,
430137,
430162,
430176,
},
["[DNT] Challenge to Duel 2"] = {
430122,
},
["Seduta Alternativa"] = {
430123,
},
["[DNT] Teleport to Golem Factory"] = {
430124,
},
["Scudo d'Entropia"] = {
430125,
450628,
},
["Riparazione d'Emergenza"] = {
430128,
430148,
},
["Scossa Precisa"] = {
430129,
430147,
},
["[DNT] Make Durzan Exhausted"] = {
430130,
},
["[DNT] Make Durzan Unexhausted"] = {
430132,
},
["Trasporto Tronco 8.0"] = {
430135,
},
["Cannone di Scorta"] = {
430138,
},
["Ramo di Scorzasecca"] = {
430142,
},
["Blizzcon 2023 Footage Phase (DTM)"] = {
430143,
},
["[DNT]Lost Whelp 1 RP Line Aura"] = {
430144,
},
["[DNT] Rubble Spawn Trigger"] = {
430145,
},
["Hacking Torment"] = {
430150,
},
["[DNT] Void Zone Pirate Captain Visuals"] = {
430151,
},
["[DNT]Lost Whelp 2 RP Line Aura"] = {
430152,
},
["[DNT]Lost Whelp 3 RP Line Aura"] = {
430153,
},
["[DNT]Lost Whelp 4 RP Line Aura"] = {
430154,
},
["[DNT]Lost Whelp 5 RP Line Aura"] = {
430155,
},
["[DNT]Lost Whelp 6 RP Line Aura"] = {
430156,
},
["Conversation Aura: Talk/Point/Cheer [DNT]"] = {
430159,
},
["Creazione Limo Elementale"] = {
430164,
},
["Detonazione Temprante"] = {
430171,
},
["Control Visual (Neutral)"] = {
430178,
},
["Inizio Fase Teletrasporto"] = {
430187,
},
["Kit Depredato"] = {
430190,
},
["Progressione Assistita della Brigata"] = {
430191,
},
["Mueh'zala Ritual (DNT)"] = {
430196,
},
["[DNT] Pogg Kill Credit"] = {
430198,
},
["[DNT] Make Sheep Unexposed"] = {
430200,
},
["[DNT] Rest Fail"] = {
430201,
},
["[DNT] Rest Success"] = {
430203,
},
["Conquista del Carrello"] = {
430207,
},
["Controllo Carrello Punto di Cattura Unità Est"] = {
430211,
},
["Controllo Carrello Punto di Cattura Unità Ovest"] = {
430216,
},
["Control Visual (Horde)"] = {
430220,
},
["Control Visual (Alliance)"] = {
430221,
},
["Controllo Condizione"] = {
430223,
},
["Predatore Gilneano"] = {
430225,
},
["[DNT] Bone Pile Spawn Trigger"] = {
430233,
},
["Bubbles (DNT)"] = {
430235,
},
["Creazione Scatola"] = {
430237,
},
["Di Cera e Fiamma"] = {
430241,
},
["Purificazione Zelante"] = {
430247,
430248,
430249,
430250,
430267,
430270,
430272,
430545,
430548,
},
["Fruttuosa"] = {
430253,
462453,
462939,
462940,
470387,
1239024,
1246779,
1279394,
},
["Ordine del Vuoto"] = {
430256,
432638,
432914,
469962,
},
["Healed a Soldier [DNT]"] = {
430258,
},
["Ricordi di Gilneas"] = {
430265,
},
["Ram Carrying Crate [DNT]"] = {
430269,
},
["Ram Pulling Wagon [DNT]"] = {
430271,
},
["[DNT] Bad Liver"] = {
430273,
},
["Emersione Gelida"] = {
430274,
},
["Guaritore Arathi"] = {
430281,
},
["Set: Completo da Nobile Gilneano"] = {
430283,
},
["[DNT] Death"] = {
430290,
1219173,
1330019,
},
["Purificazione Bruciante"] = {
430291,
430292,
},
["[PH] Spider"] = {
430294,
430295,
430296,
430297,
},
["[DNT] Reforge Started"] = {
430300,
},
["[DNT] Slag Scatter"] = {
430304,
430305,
430306,
430307,
},
["Scegli Scorribanda"] = {
430308,
},
["Taumaturgia"] = {
430315,
},
["Scorribande"] = {
430317,
1221194,
},
["Grado 1"] = {
430319,
448921,
461219,
1260938,
1260939,
1260940,
1286722,
},
["Grado 3"] = {
430320,
448923,
461221,
1260946,
1260947,
1260948,
1286967,
},
["Grado 4"] = {
430321,
448925,
457771,
1260950,
1260951,
1260952,
1287584,
},
["Grado 5"] = {
430322,
448926,
1260954,
1260955,
1287585,
},
["Grado 6"] = {
430323,
448927,
1260957,
1260958,
},
["[DNT] Sword Trigger - H"] = {
430326,
},
["[DNT] Hug"] = {
430328,
},
["[DNT] All Done"] = {
430329,
},
["Evocazione: Remy"] = {
430330,
},
["Lancio Bivalve"] = {
430333,
},
["Mucchio di Bivalve"] = {
430336,
},
["[DNT] Ringing Bell - Right Hand"] = {
430337,
},
["[DNT] Pirate Jump - Grounded Tracker Aura"] = {
430338,
},
["[DNT] Pirate Double Jump - Cast Aura - Calculate Destination"] = {
430339,
},
["Rune per Eadweard!"] = {
430344,
},
["Esperimento Meticoloso"] = {
430345,
},
["Scheggia di Fiamme"] = {
430346,
},
["Stomp Bugs - Damage Spell [DNT]"] = {
430349,
1246469,
1288327,
},
["Book Bug Stomp Aura [DNT]"] = {
430350,
},
["Istruzioni per la Riparazione"] = {
430351,
430765,
},
["Honey Collected [DNT]"] = {
430359,
},
["Ancoraggio"] = {
430360,
430450,
430451,
431061,
431078,
431116,
436272,
449973,
452765,
460783,
462621,
472805,
472821,
},
["Ossa Spazzolate"] = {
430361,
},
["Charged Crystal [DNT]"] = {
430365,
},
["[DNT] Impending Loom"] = {
430368,
430369,
430370,
430371,
430372,
},
["[DNT] Ram Brother Permanent FX"] = {
430418,
},
["[DNT] Summon Guardian: Magni Bronzebeard"] = {
430423,
430424,
},
["[DNT] Summon Guardian: Dagran Thaurissan II"] = {
430428,
430429,
},
["[DNT] Streamer Visual"] = {
430446,
},
["Teletrasporto..."] = {
430447,
430448,
},
["[DNT] Pirate Jump - Air Override Aura"] = {
430460,
},
["Runes Appear [DNT]"] = {
430461,
},
["Frantumazione Radiante"] = {
430462,
1280394,
},
["[DNT] Player Appearance Aura - Default"] = {
430467,
},
["[DNT] Pirate Double Jump - Jump Charge Dest"] = {
430468,
},
["Phase Shift Aura [DNT]"] = {
430469,
},
["Item Level"] = {
430470,
},
["Perfidia Fiammante"] = {
430474,
430478,
},
["L2 Credit [DNT]"] = {
430480,
},
["R1 Credit [DNT]"] = {
430481,
},
["R2 Credit [DNT]"] = {
430483,
},
["Barca dell'Amore Splendida"] = {
430487,
430488,
430489,
},
["Lodestone Interact [DNT]"] = {
430490,
},
["Protezione dei Ventolesto"] = {
430498,
430500,
431428,
431429,
444048,
444049,
452425,
452429,
},
["Vomito d'Ombrofuoco"] = {
430503,
430507,
430519,
431065,
431252,
431253,
},
["[DNT] ARTC - KAD"] = {
430505,
1248119,
},
["Vessillo della Leggenda Draconica"] = {
430508,
},
["Ragged Retch [DNT]"] = {
430514,
430520,
},
["[DNT] Ephemeral Flora"] = {
430521,
430531,
430547,
430553,
430560,
430562,
},
["[DNT] Smoking"] = {
430527,
},
["Auto-Adjuster Highlight 1. Delay Spell [DNT]"] = {
430528,
},
["Flora Effimera"] = {
430533,
430563,
},
["[DNT] To Telogrus"] = {
430536,
},
["Impianto Minerario"] = {
430540,
},
["10.2.5 HSAnn - HS Board - Minion Visual"] = {
430544,
},
["Crate Credit [DNT]"] = {
430552,
440439,
440472,
},
["Schianto Laterale"] = {
430555,
},
["10.2.5 HSAnn - Whizbang Portal"] = {
430556,
},
["Apparizione Frizzabombe!"] = {
430557,
},
["Lampada Incoraggiante"] = {
430558,
},
["Segnale - Recluta"] = {
430564,
},
["Evocazione: Valeir Tiracciaio"] = {
430567,
430568,
},
["[DNT] In Normal Phase"] = {
430569,
},
["Trasporto Draenite"] = {
430572,
430578,
},
["[DNT] Surging Growth"] = {
430575,
},
["Draenite Credit [DNT]"] = {
430577,
},
["Aura Germinante"] = {
430583,
430588,
},
["Pozione di Cura Algari"] = {
430590,
431416,
},
["Pozione di Mana Algari"] = {
430591,
431418,
},
["Delizia dell'Abitante delle Caverne"] = {
430592,
431419,
},
["Siero dell'Anima Addormentata"] = {
430593,
431422,
},
["Spina dei Calzari Silenti"] = {
430594,
},
["Spina delle Rivelazioni Scioccanti"] = {
430595,
431432,
431438,
},
["Fiala Grottesca"] = {
430596,
460074,
460076,
},
["Pozione del Focus Incrollabile"] = {
430597,
431914,
},
["Pozione della Prima Linea"] = {
430598,
431925,
},
["Pozione Temprata"] = {
430599,
431932,
},
["Pozione del Ghepardo Rinato"] = {
430600,
431941,
},
["Tonico dell'Aggressione Temprata"] = {
430601,
431971,
},
["Tonico della Rapidità Temprata"] = {
430602,
431972,
},
["Tonico della Versatilità Temprata"] = {
430603,
431973,
},
["Tonico della Maestria Temprata"] = {
430604,
431974,
},
["Tonico del Caos Alchemico"] = {
430605,
432021,
},
["Tonico Malvagio degli Spiriti Classici"] = {
430607,
432403,
},
["Tonico Malvagio dell'Onore"] = {
430608,
432430,
},
["Disarmo Cassa"] = {
430609,
},
["Tonico Malvagio della Demolizione"] = {
430611,
432452,
},
["Tonico delle Grazie Salvifiche"] = {
430612,
432473,
},
["Fiala di Ingegno Concentrato"] = {
430614,
432306,
},
["Fiala del Verosguardo"] = {
430615,
432265,
},
["Fiala dell'Ambidestrismo Potenziata"] = {
430616,
432304,
},
["Fiala delle Stagioni Fruttuose"] = {
430617,
432286,
},
["Benedizioni Mercuriali"] = {
430618,
},
["Tempeste Mercuriali"] = {
430619,
},
["Tessitura Instabile"] = {
430620,
460920,
},
["Pietra Instabile"] = {
430621,
},
["Chiamata Inquietante"] = {
430622,
},
["Tenebre Inquietanti"] = {
430623,
},
["Gloria Riflettente"] = {
430624,
},
["Scene Placeholder"] = {
430625,
},
["Mani di Candela"] = {
430629,
},
["Generazione Vigore"] = {
430633,
},
["Conservato"] = {
430635,
},
["Evocazione: Gaeret Velhan"] = {
430637,
430639,
},
["Evocazione: Lallie Mantodifuoco"] = {
430640,
430641,
},
["[DNT] Take Gift"] = {
430642,
},
["Feromoni di Anub'azal"] = {
430649,
440812,
},
["Apparizione Yeti di Ventofreddo!"] = {
430653,
432249,
},
["Apparizione Dott. Boom!"] = {
430654,
432251,
},
["Cannone dell'Aeronave degli Arathi"] = {
430655,
},
["Apparizione Sghigno!"] = {
430656,
432248,
},
["[DNT] Spellvis for Drakonid Blade"] = {
430660,
},
["[DNT] Spellvis for Drakonid Spyglass"] = {
430661,
},
["10.2.5 HSAnn - Whizbang - Despawn Visual"] = {
430662,
},
["[DNT] Credit send"] = {
430665,
437031,
445155,
446347,
448408,
459334,
463649,
463965,
1243625,
1243837,
1244948,
1247727,
1248188,
1252627,
1258674,
1258675,
1258821,
1264965,
1266780,
1275844,
},
["Simbolo delle Tempeste Risvegliate"] = {
430666,
},
["Simbolo delle Braci Risvegliate"] = {
430668,
},
["Simbolo dei Sogni Risvegliati"] = {
430669,
},
["[DNT] Clone clear"] = {
430670,
},
["Apparizione Robobomba!"] = {
430675,
430691,
430693,
},
["Add Boom Area Trigger"] = {
430676,
},
["Tempesta della Fenditura del Vuoto"] = {
430679,
430683,
1252565,
1252577,
},
["Soul Ritual [DNT]"] = {
430680,
},
["Tuono Errante"] = {
430681,
430684,
},
["Richiamo dei Loa"] = {
430682,
},
["Fenditura del Vuoto Instabile"] = {
430685,
1252578,
},
["Soul Ritual Beam [DNT]"] = {
430688,
},
["Major Finds - Clear All Auras [DNT]"] = {
430689,
},
["Abbraccio dell'Entropia"] = {
430692,
},
["Loa Ritual [DNT]"] = {
430695,
},
["Riverbed Repeatable- Clear All + Despawn + Trading Post Credit [DNT]"] = {
430697,
},
["Cliffside - Clear All + Despawn [DNT]"] = {
430698,
},
["Tower Repeatable- Clear All + Despawn + Trading Post Credit [DNT]"] = {
430699,
},
["Cliffside Repeatable- Clear All + Despawn + Trading Post Credit [DNT]"] = {
430700,
},
["Cliffside Repeatable - Major Find - Clear All + Despawn + Trading Post [DNT]"] = {
430705,
},
["Tower Repeatable - Major Find - Clear All + Despawn + Trading Post [DNT]"] = {
430706,
},
["Segugi Oscuri"] = {
430707,
},
["Riverbed Repeatable - Major Find - Clear All + Despawn + Trading Post [DNT]"] = {
430708,
},
["Cortina Fumogena"] = {
430709,
},
["Taxi Visual [DNT]"] = {
430710,
},
["Catene Oscure"] = {
430712,
442391,
442392,
442396,
442399,
},
["[DNT] Create Game Object"] = {
430724,
442540,
442796,
442911,
448414,
451972,
462378,
},
["[DNT] Flowers Trigger"] = {
430725,
430960,
},
["[DNT] Bront Kill Credit"] = {
430726,
},
["Portale: Gala dei Regali...?"] = {
430728,
430729,
1216696,
1216697,
},
["[DNT] Attention Trigger"] = {
430730,
},
["Rizzi sta Parlando"] = {
430731,
},
["Sta Ancora Parlando"] = {
430732,
},
["Quanto Ancora Può Andare Avanti?"] = {
430733,
},
["Finalmente!"] = {
430734,
},
["Camuffamento: Coboldo"] = {
430737,
430738,
431011,
431012,
431023,
},
["Ritorno al Boss 2"] = {
430739,
},
["Teletrasporto Ritorno al Boss 2"] = {
430740,
},
["[DNT] Pirate Double Jump - Knockback Dest"] = {
430743,
},
["Ritorno al Boss 3"] = {
430744,
},
["Teletrasporto Ritorno al Boss 3"] = {
430745,
},
["Aspetta un Momento..."] = {
430746,
448350,
458107,
},
["Controllo Robobomba"] = {
430749,
},
["Bolla Abissale"] = {
430750,
430761,
},
["Generatore di Robobombe"] = {
430751,
},
["WQ - COMPLETE - Cancel Scrying AND Track for Trading Post [DNT]"] = {
430752,
},
["[DNT] Pirate Double Jump - Landing Recovery Aura"] = {
430753,
},
["Picchiata Profonda"] = {
430755,
},
["Grant Kill Credit: Taelloch Investigation [DNT]"] = {
430756,
},
["Smite [DNT]"] = {
430759,
},
["Corno Invocatore dell'Abisso"] = {
430760,
},
["[DNT] Throw Pillow"] = {
430763,
},
["Ping: Knock Door A [DNT]"] = {
430766,
},
["Sparalungo di Auebry"] = {
430770,
430772,
430775,
430778,
460610,
},
["Chapel Phase"] = {
430774,
},
["Essenza"] = {
430780,
},
["Ping: Knock Door B [DNT]"] = {
430783,
},
["Ping: Knock Door C [DNT]"] = {
430784,
},
["Ping: Knock Door D [DNT]"] = {
430785,
},
["Ping: Knock Door E [DNT]"] = {
430786,
},
["Ping: AT 1 - Enter Town [DNT]"] = {
430787,
},
["Ping: AT 2 - Market Stall [DNT]"] = {
430788,
},
["Ping: AT 3 - Fountain [DNT]"] = {
430789,
},
["Ping: AT 4 - Rubble [DNT]"] = {
430790,
},
["Ping: AT 5 - Forge [DNT]"] = {
430791,
},
["Ping: AT 6 - Tools [DNT]"] = {
430792,
},
["Ping: Interact 1 - Slate [DNT]"] = {
430793,
},
["Ping: Interact 2 - Cart [DNT]"] = {
430794,
},
["Ingranaggio di Exgi"] = {
430795,
430801,
},
["Ping: Interact 3 - Slate [DNT]"] = {
430796,
},
["Ping: Interact 4 - Dead Wildlife [DNT]"] = {
430797,
},
["Ping: Interact 5 - Slate [DNT]"] = {
430798,
},
["Inerzia Entropica"] = {
430799,
},
["Ping: Interact 6 - Slate [DNT]"] = {
430800,
},
["Ingranaggio di Egzi"] = {
430802,
},
["Segnale Candela"] = {
430804,
},
["[DNT] Pirate Jump - Jump Fall Override Aura"] = {
430807,
},
["Distruzione Tavoli da Gioco"] = {
430808,
},
["Ombre Trascinanti"] = {
430812,
430814,
430834,
452932,
},
["Loa Ritual Bwonsamdi [DNT]"] = {
430813,
},
["Si Sta Facendo Buio"] = {
430815,
430819,
438868,
438873,
},
["Memory Despawn [DNT]"] = {
430821,
},
["[DNT] Pirate Double Jump - Face Dest"] = {
430822,
},
["Tavolo Distrutto (Respinta)"] = {
430824,
},
["Tubo dell'Acqua"] = {
430826,
430838,
},
["Barile d'Acqua"] = {
430827,
},
["[DNT] Arcane Pop & Dissolve Effect"] = {
430829,
},
["Sotterfugio della Tessitrice"] = {
430831,
430832,
},
["Teleport Visual Only"] = {
430837,
444737,
},
["Jani Aura (DNT)"] = {
430840,
},
["Korgran Running to Terrace"] = {
430842,
},
["KC: Weapon Crate [DNT]"] = {
430845,
},
["Ping Speaker [DNT]"] = {
430848,
431132,
},
["Interact with Weapon Crate [DNT]"] = {
430850,
},
["Lukou Impact (Impact Only - Large) [DNT]"] = {
430853,
},
["[DNT] Oops - H"] = {
430854,
},
["[DNT] Oops - A"] = {
430855,
},
["Ping Speaker via Event [DNT]"] = {
430857,
},
["[DNT] Arcane Pop & Dust Cloud"] = {
430860,
},
["Nutrimento Corvo delle Nubi"] = {
430862,
},
["[DNT] Gurnot Guardian Aura"] = {
430863,
},
["[DNT] Pirate Double Jump - Face Vehicle Air Tracker Aura"] = {
430869,
},
["Evocazione: Tavolo da Gioco"] = {
430884,
},
["Prova delle Scorribande"] = {
430885,
1223297,
1224507,
1250727,
1265893,
},
["Vicino a un Altro Tavolo"] = {
430887,
},
["10.2.5 HSAnn - HS Table - Child Channel"] = {
430891,
},
["Learn Empowered Soaring [DNT]"] = {
430892,
},
["Interact with Weapon Crate 1 [DNT]"] = {
430893,
},
["Assorbimento Cera"] = {
430894,
},
["[DNT] Letter Trigger"] = {
430897,
},
["[DNT] Yellow Tint"] = {
430899,
430971,
},
["[DNT] Pirate Double Jump - Uncontrollable Speed Air Dodge"] = {
430900,
},
["Interact with Weapon Crate 2 [DNT]"] = {
430901,
},
["Interact with Weapon Crate 3 [DNT]"] = {
430902,
},
["Large Candle Final [DNT]"] = {
430905,
},
["Medium Candle Final [DNT]"] = {
430906,
},
["Small Candle Final [DNT]"] = {
430907,
},
["[DNT] Pirate Double Jump - Land Recovery Impact - Ground"] = {
430908,
},
["[DNT] Pirate Double Jump - Land Recovery Impact - Water"] = {
430909,
},
["[DNT] Dragon Isles - Sound Squisher - Creature Crusher"] = {
430910,
443942,
},
["Rilascio Semi"] = {
430913,
430914,
},
["Morte Apparente Permanente (Stordimento, Non Tracciabile, Immune, WADead04 Looping at 0%)"] = {
430916,
},
["Lancio Pupilla di Vetro"] = {
430921,
430924,
},
["Gioca Carta Comune"] = {
430923,
},
["Decollo Accelerato"] = {
430935,
},
["Evocazione: Velhan"] = {
430956,
},
["In Compagnia di Velhan"] = {
430957,
},
["[DNT] Gave Flowers"] = {
430961,
},
["[DNT] Flowers in Hair"] = {
430962,
},
["[DNT] Fishing"] = {
430963,
1224346,
1224497,
},
["[DNT] Lush Bee Flower"] = {
430964,
},
["[DNT] Lush Lasher Flower"] = {
430965,
},
["Brivido della Selva"] = {
430966,
},
["Gioca Carta Rara"] = {
430968,
},
["Gioca Carta Epica"] = {
430969,
},
["Gioca Carta Leggendaria"] = {
430970,
},
["10.2.5 HSAnn - HS Minion  - Transform - Chillwind Yeti"] = {
430972,
},
["10.2.5 HSAnn - HS Table onSpawn"] = {
430973,
},
["[DNT] Void Zone - Grant Experience - Kill Player"] = {
430974,
449492,
449495,
449496,
449499,
},
["Aiuto di Zampetta"] = {
430977,
430978,
},
["Grumo di Memoria"] = {
430980,
},
["[DNT] Evil Smashed"] = {
430986,
},
["[DNT] Despawn bugs"] = {
430987,
},
["Sprimacciamento"] = {
430988,
},
["Aura Assassina"] = {
430993,
},
["[DNT] Proc Test Reaction"] = {
430994,
},
["[DNT] Aura - Proc Surge Forward"] = {
430995,
},
["[DNT] Knockback on Spawn"] = {
430997,
},
["[DNT] Fluff Pillow"] = {
430998,
},
["[DNT] Void Zone - Set Next Level Experience"] = {
431002,
},
["[DNT] Bugs"] = {
431004,
},
["[DNT] Aura - Proc Skyward Ascent"] = {
431006,
},
["[DNT] Aura - Proc Whirling Surge"] = {
431007,
},
["Create Item and Kill Credit [DNT]"] = {
431009,
},
["Spazzatore dei Soffitti"] = {
431013,
},
["Avvolto da Ragnatele!"] = {
431014,
},
["Segnale - Ritirata!"] = {
431016,
},
["Gioca Carta Selvaggia"] = {
431019,
},
["10.2.5 HSAnn - HS Minion  - Transform - Grover Tender"] = {
431020,
},
["Cosmetic Aura: Crown"] = {
431021,
},
["Evocazione: Brinthe"] = {
431024,
431025,
432314,
432315,
},
["Evocazione: Moira"] = {
431026,
431027,
435188,
435189,
},
["Candle Convo Ping 1"] = {
431028,
},
["Candle Convo Ping 2"] = {
431029,
},
["Holding Sargerite [DNT]"] = {
431036,
},
["10.2.5 HSAnn - HS Board - Minion Visual - Dies"] = {
431037,
},
["Maestria del Fuocogelo"] = {
431038,
},
["Maestria del Gelo"] = {
431039,
},
["Maestria del Fuoco"] = {
431040,
},
["Draco Alafatua dei Cavalieri di Azeroth"] = {
431049,
},
["Stranodraco dei Cavalieri di Azeroth"] = {
431050,
},
["[DNT] Motes of Storm Rooks"] = {
431053,
},
["[DNT] Stormrider Mount Up"] = {
431054,
},
["[DNT] Remove Motes of Storm Rooks"] = {
431055,
},
["[DNT] Spiral Triburst Fireworks"] = {
431056,
},
["[DNT] Pink Fireworks"] = {
431057,
},
["Lancio Scariche di Luce Rosa"] = {
431058,
},
["Affinità al Fuocogelo"] = {
431064,
},
["Protezione Infusa"] = {
431066,
},
["Affinità Elementale"] = {
431067,
},
["Gradi Oscillanti"] = {
431068,
},
["Residui di Telainfetta"] = {
431070,
455520,
},
["Evocazione: Miniatura da Gioco 1"] = {
431080,
},
["Teletrasporto: Fenditura del Vuoto"] = {
431081,
431082,
431083,
431084,
431085,
431104,
431107,
456364,
},
["Nucleo Isotermico"] = {
431095,
},
["Fiamme e Ghiaccio"] = {
431105,
431112,
},
["Maintain Summon - Moira [DNT]"] = {
431113,
431114,
431115,
},
["Condizionamento Termico"] = {
431117,
},
["Maintain Summon - Dagran [DNT]"] = {
431120,
431121,
431122,
},
["Maintain Summon - Apply both Moira and Dagran [DNT]"] = {
431123,
},
["Segnalazione Missione"] = {
431124,
431126,
431127,
431130,
1248019,
},
["[DNT] Pirate - Scale Aura"] = {
431128,
},
["[DNT] Starter Pirate Gear - Health Poition"] = {
431140,
},
["Fauci del Poltergeist"] = {
431141,
},
["Cancel Summon - Moira and Dagran [DNT]"] = {
431143,
},
["Taglio di Scambio"] = {
431149,
},
["[DNT] Kill Credit - Orders"] = {
431153,
},
["Copia di Cera"] = {
431158,
431160,
431163,
431180,
431211,
459963,
},
["Maintain Summon - stormrook mount 1 [DNT]"] = {
431159,
431502,
431512,
},
["Calcio di Scambio"] = {
431161,
},
["Infusione di Fuocogelo"] = {
431166,
431171,
},
["Bonus del Set da 2 Pezzi 10.2 del Cacciatore Precisione di Tiro"] = {
431168,
},
["Evocazione: Miniatura da Gioco 2"] = {
431170,
},
["Bonus del Set da 4 Pezzi 10.2 del Cacciatore Precisione di Tiro"] = {
431172,
},
["Potenziamento di Fuocogelo"] = {
431176,
431177,
431186,
},
["Bruciatura da Freddo"] = {
431178,
1278079,
},
["Statua di Cera"] = {
431179,
454203,
},
["Summon Elemental [DNT]"] = {
431185,
},
["Steam - Cosmetic - All Versions"] = {
431188,
},
["Temperature Rigide"] = {
431189,
431190,
},
["Abbandono Veicolo Attuale e Utilizzo Veicolo del Bersaglio"] = {
431193,
},
["Steam - Cosmetic - 0d rotation"] = {
431194,
},
["Steam - Cosmetic - 45d rotation"] = {
431196,
},
["Steam - Cosmetic - 90d rotation"] = {
431197,
},
["Steam - Cosmetic - 135d rotation"] = {
431198,
},
["Steam - Cosmetic - 225d rotation"] = {
431199,
},
["Steam - Cosmetic - 270d rotation"] = {
431201,
},
["Steam - Cosmetic - 315d rotation"] = {
431202,
},
["Steam - Cosmetic - Top Angle Versions"] = {
431204,
},
["[DNT] Random Fireworks"] = {
431208,
},
["Lightning Spark - Cosmetic - Top Angle Versions"] = {
431209,
},
["[DNT] Fireworks Glow"] = {
431210,
431215,
},
["Candle Convo Ping 3"] = {
431212,
},
["Create Backup Trigger [DNT]"] = {
431213,
},
["Spawn Portal [DNT]"] = {
431214,
},
["Spawn Portal Large [DNT]"] = {
431217,
},
["Diffusione del Vile"] = {
431218,
},
["[DNT] 11.0 Z1 - Max Level - Storm Rook Sidewinder (RPS)"] = {
431234,
},
["[DNT] Void Zone - Cancel Racial Passives - BRUTE FORCE - Offset Racial Stats"] = {
431235,
},
["Candle Convo Ping 4 - All Out"] = {
431242,
},
["Promemoria Camuffamento"] = {
431243,
},
["Segnale Ingresso Sala della Cera"] = {
431244,
},
["Segnale Morte Ceraximus"] = {
431245,
},
["Segnale Ingresso Sala del Trono"] = {
431246,
},
["Segnale Morte Orecchiolo"] = {
431247,
},
["Segnale Possesso Corona"] = {
431248,
},
["Colpo di Cannone!"] = {
431255,
},
["Completatore Missioni"] = {
431258,
},
["[DNT]Barn Debris Kill Credit"] = {
431265,
},
["[DNT] Summon Void Monsters"] = {
431267,
431269,
},
["[DNT]Barn Dust Missiles"] = {
431275,
},
["Colpo - Discesa Lenta"] = {
431276,
},
["[DNT]Periodic Aura - Barn Dust Missiles"] = {
431279,
},
["Mappa della Brigata: Ovunque Contemporaneamente"] = {
431280,
},
["Encomio Draconico"] = {
431284,
},
["Bengala Ardente"] = {
431285,
431288,
431295,
431353,
431643,
431700,
},
["Contusione della Candela"] = {
431291,
},
["KCtP: Weapon Crate [DNT]"] = {
431292,
},
["Lastroni Oscuri"] = {
431304,
431305,
},
["Ping Farmers to Equip via Event [DNT]"] = {
431306,
},
["Interact with Weapon Crate - Placing [DNT]"] = {
431307,
},
["[DNT] Large Fire"] = {
431310,
},
["[DNT] 11.0 Z1 - Giant Robot - Homing Missile (RPS)"] = {
431313,
},
["[DNT] Missile Target Strike"] = {
431316,
},
["Weapon Visual Swap [DNT]"] = {
431317,
431328,
431327,
},
["Bomba della Conoscenza"] = {
431318,
431321,
431343,
431344,
431361,
},
["Braciere d'Ombra"] = {
431319,
},
["Dardo di Cera"] = {
431322,
461879,
},
["[DNT] Cosmic Void Channeling"] = {
431324,
443653,
1220963,
1252378,
},
["Set: Vessillo Ombrale del Signore del Terrore"] = {
431325,
},
["Set: Vessillo Venefico del Signore del Terrore"] = {
431326,
},
["Set: Vesti della Megera dell'Amore"] = {
431329,
},
["Set: Vesti della Megera del Cielo"] = {
431330,
},
["Set: Vesti della Megera del Crepuscolo"] = {
431331,
},
["Raggio Tormentante"] = {
431333,
431364,
431365,
},
["Ispezione della Zappa"] = {
431334,
},
["Stordimento Congelato"] = {
431336,
},
["Vilbraciere"] = {
431338,
},
["Braciere delle Fiamme"] = {
431339,
},
["[DNT] To Eredath"] = {
431342,
1310415,
},
["Evento del Fuoco"] = {
431345,
},
["Abito del Tishataan"] = {
431346,
},
["Dump Area Trigger"] = {
431347,
1220532,
},
["Eruzione del Tormento"] = {
431349,
431350,
431352,
452972,
},
["[DNT] Pirate Double Jump - Landing Recovery Jump Override"] = {
431351,
},
["[DNT] Pirate Double Jump - Knockback Gravity"] = {
431356,
},
["Volpe Pelosona"] = {
431357,
},
["Volpe Celeste Volteggiante"] = {
431359,
},
["Predatore Celeste del Crepuscolo"] = {
431360,
},
["[DNT] Alleria Shoots Bow - Missile"] = {
431363,
443861,
443863,
443873,
1233608,
1233872,
},
["[DNT] Pirate Double Jump - Lock Player Jump Action"] = {
431367,
},
["Probabilità di Trasporto"] = {
431370,
},
["Corda Arrotolata"] = {
431371,
},
["Ispezione della Lampada"] = {
431374,
},
["Supporto della Guardia"] = {
431378,
1279959,
1279960,
},
["Ispezione della Borsa"] = {
431379,
},
["Controllo Area"] = {
431385,
431387,
448641,
},
["Che Sonno..."] = {
431391,
},
["Martello Empireo"] = {
431398,
431625,
},
["Salto nel Trasporto"] = {
431400,
431403,
},
["Spinta!"] = {
431401,
442209,
446126,
446759,
1299751,
},
["Grazia Solare"] = {
431404,
},
["Volontà dell'Alba"] = {
431406,
431462,
431467,
431752,
456779,
},
["Radiosità Persistente"] = {
431407,
},
["[DNT] Set Faction Reputation"] = {
431408,
431409,
434530,
434728,
434960,
434961,
434962,
434963,
436709,
436710,
436711,
436712,
436714,
442193,
442194,
444927,
},
["[DNT] Decoration"] = {
431410,
},
["[DNT] TEMPLATE - Set Faction Rep - Friendly"] = {
431411,
},
["[DNT] TEMPLATE - Set Faction Rep - Hostile"] = {
431412,
},
["10.2.5 HSAnn - Boss Fight - Trash Mob Dies"] = {
431417,
},
["Resti Rianimati"] = {
431420,
431421,
},
["Passo Leggero"] = {
431424,
},
["Avatar del Sole"] = {
431425,
431907,
431910,
431911,
431939,
463073,
463074,
463075,
},
["Guinzaglio della Lince"] = {
431430,
431465,
},
["Runic Circle [DNT]"] = {
431431,
},
["Abito Cerimoniale Draenoriano"] = {
431434,
},
["Evocazione: Fusacchio"] = {
431437,
431440,
},
["Grimorio"] = {
431439,
1259550,
},
["Cronofiamma"] = {
431442,
431483,
431582,
431583,
431584,
},
["Cronofiamme"] = {
431443,
1237591,
},
["Rivelazione Scioccante"] = {
431444,
},
["Stone Trigger Visual [DNT]"] = {
431445,
},
["Sole Eterno"] = {
431452,
},
["Guard Reassurance Choice Ping 01"] = {
431453,
},
["Guard Reassurance Choice Ping 02"] = {
431454,
},
["Guard Reassurance Choice Ping 03"] = {
431455,
},
["Guard Reassurance Choice Ping 04"] = {
431456,
},
["Rivendicazione Zelante"] = {
431463,
},
["Presidio dei Templari"] = {
431464,
431469,
},
["Vile"] = {
431470,
432611,
1320231,
},
["Evocazione: Saltaombra"] = {
431471,
431472,
},
["Lancio Ragnatele"] = {
431473,
},
["Hidden Aura [DNT]"] = {
431475,
},
["Raggi Abbaglianti"] = {
431480,
431481,
},
["Stella del Mattino"] = {
431482,
431539,
431568,
},
["Matrice d'Instabilità"] = {
431484,
},
["Lancio Accendifiamma"] = {
431485,
},
["Luce della Torre dell'Alba"] = {
431486,
441966,
},
["[DNT] 11.0 Z1 - Theater - Award Participation (RPS)"] = {
431490,
469235,
},
["Taglio Corrotto"] = {
431491,
},
["Lamanera"] = {
431493,
},
["Taglio Oscuro"] = {
431494,
453860,
},
["Esca Illusoria"] = {
431495,
431521,
431528,
445131,
445135,
445136,
463312,
463313,
},
["Segnale Veicolo per Lancio Illusione"] = {
431499,
445128,
},
["Sfera di Mana"] = {
431501,
431510,
431513,
431540,
431541,
431542,
432725,
432726,
432727,
432728,
432729,
432730,
432731,
432732,
432733,
432734,
432736,
432737,
432738,
432739,
432740,
432741,
432742,
432744,
440975,
},
["Ricordo Nascente"] = {
431503,
431506,
431509,
},
["Strani Fumi"] = {
431504,
431516,
},
["Visione del Ricordo"] = {
431505,
431507,
431508,
},
["Creatura Alfa Esca per Kobyss"] = {
431511,
452170,
},
["[DNT] Void Zone - Teleport - Lobby"] = {
431514,
},
["[DNT] Void Zone - Teleport - Game"] = {
431515,
},
["Maintain Summon - stormrook mount 2 [DNT]"] = {
431523,
431524,
431525,
},
["Contenitore Strano"] = {
431530,
431545,
},
["Far Tremare i Cieli"] = {
431533,
431536,
},
["[DNT] Holding Flowers"] = {
431535,
},
["Vigore Preciso"] = {
431548,
},
["Grida di Redenzione"] = {
431550,
},
["Discesa Iraconda"] = {
431551,
},
["Vaso Depredato"] = {
431553,
},
["Bullo"] = {
431554,
431555,
431558,
431561,
440022,
440023,
440026,
},
["Anca Spezzata"] = {
431569,
},
["Banchetto di Carne"] = {
431571,
442794,
1217635,
1217643,
},
["Calcificazione Cordyceps"] = {
431578,
},
["Visual: Impaled Human"] = {
431580,
},
["Pittura"] = {
431586,
431616,
444022,
445631,
445779,
1231753,
1239195,
1257125,
1272819,
},
["Lancio Conversazione"] = {
431590,
},
["Archivi Azerothiani: letto del fiume, Siti dell'Osservatorio del Concordato e dell'Ateneo Perduto"] = {
431591,
},
["Archivi Azerothiani: Trespolo del Signore Alato, Sito dell'Isola Proibita"] = {
431592,
},
["Archivi Azerothiani: Isola Teschio di Drago, Sito dell'Isola Proibita"] = {
431593,
},
["Archivi Azerothiani: Presidio di Igira, Sito della Caverna di Zaralek"] = {
431594,
},
["Archivi Azerothiani: Sguardo di Neltharion, Sito della Caverna di Zaralek"] = {
431595,
},
["Spinta del Carrello"] = {
431596,
459047,
459048,
},
["Frantumazione Residuo Radioso"] = {
431597,
431598,
},
["Evocazione: Compagni"] = {
431599,
},
["Dinamite!"] = {
431603,
431609,
447288,
},
["[DNT] Unpainted Scenery"] = {
431607,
},
["Ragnatela Vincolante"] = {
431612,
456867,
},
["Grant Kill Credit: Interact 1 - Slate [DNT]"] = {
431614,
},
["[DNT] Theater - Painter (RPS)"] = {
431626,
},
["[DNT] Theater - Cancel Painter (RPS)"] = {
431627,
},
["Grant Kill Credit: Interact 2 - Minecart [DNT]"] = {
431628,
},
["[DNT/UNUSED] AICast"] = {
431629,
},
["[DNT] Glitched"] = {
431631,
},
["Grant Kill Credit: Interact 3 - Slate [DNT]"] = {
431632,
},
["Grant Kill Credit: Interact 4 - Dead Creature [DNT]"] = {
431634,
},
["Scatto Ombrale"] = {
431637,
431638,
431660,
},
["Diretto Brutale"] = {
431639,
451238,
451239,
},
["Grant Kill Credit: Interact 5 - Slate [DNT]"] = {
431642,
},
["Pietra del Focolare"] = {
431644,
},
["Grant Kill Credit: Interact 6 - Slate [DNT]"] = {
431646,
},
["Grant Kill Credit: Knock on Door E [DNT]"] = {
431661,
},
["Canalizzazione: Magia dell'Acqua Oscura al Bersaglio"] = {
431665,
452280,
},
["Void Zone - Loot Chest - Kill Credit and Object Tracker"] = {
431671,
},
["Frinio"] = {
431674,
},
["Feromoni di Gusciocorno"] = {
431682,
},
["Feromone di Volatile"] = {
431686,
},
["Chiamata dall'Alto"] = {
431687,
},
["Catene di Tessitetro"] = {
431697,
456866,
},
["[DNT] Challenge Arathi Recruit"] = {
431701,
},
["Scavo Mentale"] = {
431702,
456748,
},
["ReverseCast: Challenge Arathi Recruit"] = {
431703,
},
["Possibilità Infinite"] = {
431709,
},
["Filamento di Seta Tagliente"] = {
431713,
431714,
},
["Adepto di Nozdormu"] = {
431715,
},
["Filo del Fato"] = {
431716,
432895,
432896,
443515,
443519,
443590,
},
["[DNT] Credit"] = {
431717,
460776,
462022,
464737,
1240317,
1253823,
1258369,
1266532,
1268776,
1286312,
1287502,
1293676,
},
["Mina Strisciante Evocata"] = {
431719,
},
["Esplosivi Rubati"] = {
431721,
431722,
431723,
431724,
431726,
},
["[DNT] Theater - Carver (RPS)"] = {
431728,
},
["[DNT] Theater - Cancel Carver (RPS)"] = {
431729,
},
["Crociata Sacrosanta"] = {
431730,
461867,
461885,
461926,
},
["Cliffside Complete - Clear All + Despawn [DNT]"] = {
431736,
},
["Tower Complete - Clear All + Despawn [DNT]"] = {
431737,
},
["Riverbed Complete - Clear All + Despawn [DNT]"] = {
431738,
},
["Reclutamento..."] = {
431739,
},
["Mantello del Potenziale Infinito"] = {
431760,
},
["Grant Kill Credit: Investigate Cry for Help [DNT]"] = {
431763,
},
["RTC: Magni Protegge Dagran"] = {
431764,
1267075,
},
["Canalizzazione Ragnatela"] = {
431770,
445067,
},
["Insensibilità agli Arti"] = {
431773,
},
["Create Area Trigger [DNT]"] = {
431780,
431784,
431787,
432066,
432067,
432166,
434703,
452878,
452880,
452886,
457019,
458202,
466711,
467288,
474405,
1215160,
},
["Pistola - Prova di Nathan"] = {
431782,
},
["11.0 Z1 - Q02 - Accept - Korgran (YGR)"] = {
431786,
},
["Involucro di Emblemi Risvegliati del Dragone"] = {
431789,
},
["Tempi della Corsa: Frenesia del Fuoco Infernale"] = {
431798,
},
["Tempi della Corsa: Capriole degli Spiraguzza"] = {
431799,
},
["Tempi della Corsa: Rissa a Spinaguzza"] = {
431800,
},
["Tempi della Corsa: Tragitto di Telaar"] = {
431801,
},
["Tempi della Corsa: Scatto dell'Altopiano di Tranciaspina"] = {
431802,
},
["Tempi della Corsa: Ottovolante di Auchindoun"] = {
431803,
},
["Tempi della Corsa: Spazzata di Forte Tempesta"] = {
431804,
},
["Tempi della Corsa: Volteggio di Shattrath"] = {
431805,
},
["Tempi della Corsa: Sfrecciata dei Torvaluna"] = {
431806,
},
["Tempi della Corsa: Escursione nell'Ecosfera"] = {
431807,
},
["Tempi della Corsa: Frenesia dei Fortemaglio"] = {
431808,
},
["Tempi della Corsa: Sfrecciata di Skettis"] = {
431809,
},
["Tempi della Corsa: Accelerata delle Fosse Vili"] = {
431810,
},
["Cuore Eruttante"] = {
431811,
},
["Update Player Phase/Auras and Tracking Quest [DNT]"] = {
431814,
},
["Apparizione Ogre Rocciadura!"] = {
431817,
432250,
},
["Apparizione Bruto"] = {
431818,
},
["In Esecuzione"] = {
431819,
},
["Evocazione: Scialuppa dei Lampionai"] = {
431822,
431823,
444969,
444971,
447507,
447509,
447511,
},
["Istruzioni per il Percorso Acquatico"] = {
431824,
},
["Involucro Vivace di Emblemi Onirici del Dragone"] = {
431825,
},
["Pezzo del Mietitore"] = {
431828,
431830,
431837,
},
["Evocazione: Scialuppa dei Lampionai, Azzeramento"] = {
431831,
442145,
442154,
447524,
447527,
447528,
448059,
448070,
},
["[DNT] Kobold Steals Sack"] = {
431836,
},
["[DNT] Player Appearance Aura - Party Leader"] = {
431838,
},
["Padrone del Destino"] = {
431840,
431846,
436156,
},
["Spezie"] = {
431847,
},
["[DNT] EAB Spot Transport"] = {
431850,
432641,
432826,
432833,
447263,
},
["Segnale di Combattimento"] = {
431854,
436276,
459361,
},
["Meccanismo di Controllo Principale"] = {
431855,
},
["Cestino Sbadigliante degli Emblemi Risvegliati dell'Aspetto"] = {
431857,
},
["Borsa Irrequieta degli Emblemi Risvegliati del Draco"] = {
431859,
},
["Trivella Imprevedibile"] = {
431860,
},
["Immutabile"] = {
431864,
},
["Concentrata"] = {
431865,
},
["[DNT] Summons Ride Skiff"] = {
431866,
441170,
441997,
442049,
442050,
447924,
447925,
},
["Involucro Vivace di Emblemi Risvegliati del Dragone"] = {
431867,
},
["[DNT] Item Purchase Check"] = {
431869,
},
["Animoso"] = {
431870,
},
["Evocazione: Faerin"] = {
431871,
439068,
},
["Temporalità"] = {
431872,
431873,
},
["Tempo Doppio"] = {
431874,
460688,
1240213,
1240214,
},
["[DNT] 11.0 Z1 - Theater - Award Participation to Target - 1 (RPS)"] = {
431877,
},
["[DNT] Void Zone - Grant Experience - Kill Creature - T0"] = {
431878,
},
["[DNT] Void Zone - Grant Experience - Kill Creature - T1"] = {
431879,
},
["[DNT] Void Zone - Grant Experience - Kill Creature - T2"] = {
431880,
},
["Filibustieri Robusti"] = {
431881,
},
["[DNT] Starter Pirate Gear - Consumable"] = {
431882,
},
["Barile Rotolante"] = {
431883,
1256058,
},
["Risoluto"] = {
431885,
},
["[DNT] Blunted Weapons Collected"] = {
431889,
},
["[DNT] Theater - Weapon Collector (RPS)"] = {
431890,
},
["[DNT] Creature - Attack Cooldown"] = {
432327,
},
["[DNT] Theater - Cancel Weapon Collector (RPS)"] = {
431891,
},
["Guardafiamma Minore"] = {
431892,
436047,
436048,
},
["Trasporto Idromele Cinereo"] = {
431895,
437165,
},
["Urlo Turbolento"] = {
431896,
431897,
452418,
},
["Lancio Idromele Cinereo"] = {
431902,
431906,
432179,
432182,
432183,
434573,
434704,
434706,
434707,
450393,
},
["Fiuta e Scruta"] = {
431908,
431909,
431922,
431959,
431961,
431967,
432025,
432482,
432485,
432488,
432516,
432517,
432518,
432523,
432578,
432583,
432612,
432614,
432617,
432618,
432653,
432654,
432657,
432659,
432660,
432666,
432667,
432792,
433227,
433228,
433270,
462622,
462677,
462678,
463026,
463027,
463028,
463029,
463030,
463031,
463032,
463033,
463034,
463035,
463036,
463037,
463038,
463039,
1287178,
1295428,
},
["Individuazione Ascesa"] = {
431920,
},
["[DNT] Barrel Explosion - On Hit"] = {
431923,
},
["Decerificazione"] = {
431924,
},
["Quest Objective Push [DNT]"] = {
431928,
431956,
},
["Convoy move Timer [DNT]"] = {
431929,
431955,
},
["[DNT] Trigger Faerin and Anduin to Despawn"] = {
431933,
},
["Disimpegno Telato"] = {
431934,
431935,
},
["Benedizione del Lampionaio"] = {
431936,
431937,
431963,
},
["[DNT] Pirate Double Jump - Lock Player Jump Action - Ground Cancel"] = {
431938,
},
["[DNT] Barrel Roll - Cancel"] = {
431940,
},
["[DNT] Barrel Roll - Area Trigger Collider"] = {
431943,
},
["Rituale Diabolico: Supremo"] = {
431944,
},
["Clienti Turbolenti"] = {
431948,
1256706,
},
["Parasole di Seta Delicato"] = {
431949,
},
["Balzo sulla Piattaforma"] = {
431952,
454402,
},
["Cura del Lampionaio"] = {
431953,
},
["Richiamo Fuchi"] = {
431960,
448588,
448599,
449072,
458271,
},
["Cera Volante"] = {
431968,
431997,
432000,
},
["Tonico"] = {
431970,
},
["[DNT] Win BULL-E"] = {
431976,
},
["[DNT] Win Barrels o' Fun"] = {
431977,
},
["Rilevatore Carrello Minerario"] = {
431978,
},
["Phase Out"] = {
431979,
},
["Segnale Area Circostante"] = {
431983,
},
["Convergenza Temporale"] = {
431984,
431991,
},
["[DNT] Theater - Set Striker (RPS)"] = {
431986,
},
["[DNT] 11.0 Z1 - Theater - Award Participation - 10 (RPS)"] = {
431987,
},
["[DNT] Theater - Cancel Striker (RPS)"] = {
431988,
},
["Phase Out (Delay Trigger)"] = {
431989,
},
["Rosa dei Venti"] = {
431992,
},
["Parasole di Giada Delicato"] = {
431994,
},
["Parasole Cremisi Delicato"] = {
431998,
},
["Parasole d'Ebano Delicato"] = {
432001,
},
["Occasione d'Oro"] = {
432004,
},
["Granuli d'Accelerazione"] = {
432008,
432060,
432061,
432101,
},
["Segnale Area Circostante (2)"] = {
432010,
},
["Scheggia del Carapace"] = {
432026,
},
["Zanna Brutale"] = {
432028,
},
["Sangue Ghermitore"] = {
432031,
433662,
},
["Minaccia Tagliente"] = {
432035,
432036,
},
["Guarigione Illuminata"] = {
432037,
432038,
},
["Lettura Libro"] = {
432040,
},
["Tempi della Corsa: Scivolata di Granfurto"] = {
432043,
},
["Tempi della Corsa: Scatto della Baia delle Daghe"] = {
432044,
},
["Tempi della Corsa: Tratto di Tetrorivo"] = {
432045,
},
["Tempi della Corsa: Zefiro di Zul'drak"] = {
432046,
},
["Tempi della Corsa: Maratona dei Creatori"] = {
432047,
},
["Tempi della Corsa: Crisi di Cristallo"] = {
432048,
},
["Tempi della Corsa: Giostra di Dracombra"] = {
432049,
},
["Tempi della Corsa: Uscita dalla Cittadella"] = {
432050,
},
["Tempi della Corsa: Sfrecciata di Sholazar"] = {
432051,
},
["Tempi della Corsa: Gita Geotermica"] = {
432052,
},
["Faerin - Aura di Apparizione"] = {
432053,
},
["Tempi della Corsa: Corsia Preferenziale di Gundrak"] = {
432054,
},
["Tempi della Corsa: Imbocco di Ibernia"] = {
432055,
},
["[DNT] Void Zone - Creature Control - Aura - Rare Tracker"] = {
432057,
},
["Bruciatura di Luce di Candela"] = {
432059,
456263,
},
["Calore Intensificato"] = {
432065,
},
["Liquame Contaminante"] = {
432073,
432074,
},
["[DNT] Whizbang Kill Credit"] = {
432081,
},
["Spruzzatore d'Acqua"] = {
432090,
},
["[DNT] 10.2 - Weekly Seed Wrapper Quest Flagger"] = {
432102,
},
["Ben Annaffiato"] = {
432103,
},
["[DNT] - Seedbloom Grant Spell"] = {
432104,
},
["[DNT] Creature Storm Aura"] = {
432107,
},
["[DNT] Hold Picket Sign - Right Arm"] = {
432108,
},
["[DNT] Creature Storm Aura Kill"] = {
432110,
},
["[DNT] Hold Picket Sign - Left Arm"] = {
432111,
},
["[DNT] Creature Storm Fly"] = {
432112,
},
["Singolarità Cosmica"] = {
432117,
439680,
439683,
447504,
},
["Zanna Intricata"] = {
432118,
444260,
},
["Lancio Formazione Rocciosa"] = {
432121,
432122,
},
["10.2.5 HSAnn - HS Minion  - Transform - Ancient of Lore"] = {
432123,
},
["Secrezione Tossica"] = {
432124,
442621,
},
["10.2.5 HSAnn - HS Minion  - Transform - Baron Geddon"] = {
432126,
},
["Carapace Avvelenato"] = {
432127,
449896,
},
["10.2.5 HSAnn - HS Spell  - Buff - Blessing of Kings"] = {
432128,
},
["Ragnatele Eruttive"] = {
432130,
432132,
432161,
433843,
433844,
433845,
},
["Baluardo Illuminato"] = {
432131,
432133,
},
["Diretto Avvolto da Ragnatele"] = {
432136,
},
["Taglio Frigido"] = {
432141,
},
["Taglio Venefico"] = {
432142,
},
["Dragonriding: AdvFlyFlapUp - Mounted (One-Shot) [DNT]"] = {
432157,
},
["Dragonriding: AdvFlyDown (+AdvFlyDownEnd) - Mounted [DNT]"] = {
432158,
},
["Event if Ch3 Q05a/b Both Accepted [DNT]"] = {
432169,
},
["Al Galoppo"] = {
432170,
},
["Direzionamento Truppe"] = {
432173,
},
["Mark Target (DNT)"] = {
432174,
432175,
},
["Carrying A Box [DNT]"] = {
432176,
},
["Dragonriding: AdvFlyRollEnd >AdvFlyDown (+AdvFlyDownEnd) - Mounted [DNT]"] = {
432184,
},
["Miele Caldo"] = {
432186,
432194,
432196,
},
["Unwanted Heroes Personal Phase [DNT]"] = {
432188,
},
["Channel Void Bubble [DNT]"] = {
432192,
432200,
432201,
465601,
},
["Rutto Fiammeggiante"] = {
432198,
432203,
},
["Orticoltura Armoniosa"] = {
432204,
},
["[DNT] Pick Up Loot Animation"] = {
432221,
},
["[DNT] Standing Still With Cane"] = {
432224,
},
["[DNT] Killed a Lynchpin"] = {
432230,
},
["Liberazione del Curatore del Memoriale"] = {
432244,
},
["Richiamo di Brann"] = {
432245,
433122,
440350,
440351,
},
["Sul Carro"] = {
432247,
432253,
},
["Sentiero della Prigione Primordiale"] = {
432254,
},
["Sentiero del Retaggio Amaro"] = {
432257,
},
["Sentiero del Sogno Rovente"] = {
432258,
},
["[DNT] Pirate Recovery Aura"] = {
432267,
},
["[DNT] Wheelchair"] = {
432278,
432279,
},
["[DNT] Wheels"] = {
432280,
},
["[DNT] Cancel Wheelchair"] = {
432282,
},
["[DNT] Wheelchair Moving"] = {
432283,
},
["[DNT] Wheelchair Still"] = {
432284,
},
["High Speaker Guard Ping [DNT]"] = {
432285,
},
["[DNT] Standing + Talking With Cane"] = {
432287,
},
["Whizbang Area Trigger"] = {
432307,
},
["Whizbang Track Taplist and Kill Credit"] = {
432309,
},
["[DNT] Cane Standing"] = {
432311,
},
["Particolarmente Osservante"] = {
432313,
},
["Carrying Crate [DNT]"] = {
432316,
432319,
435275,
436812,
464262,
1216926,
1297047,
},
["Channel: Lava Orb (Above Head - Omni) [DNT]"] = {
432318,
},
["[DNT] Adventurer Class Double Jump Visuals HARDCODED"] = {
432320,
},
["[DNT] Cane Walking"] = {
432321,
},
["[DNT] Cane"] = {
432322,
},
["Guardian Brinthe Ping [DNT]"] = {
432331,
},
["Cantaferro Ferito"] = {
432335,
432358,
},
["Pranzo del Lavoratore"] = {
432341,
},
["[DNT] Periodic Scaling Summons"] = {
432343,
432344,
432345,
432346,
1288017,
1288019,
1288022,
1288023,
1288025,
1288026,
},
["Arsenale: Lame Celesti Quel'Serrar"] = {
432347,
},
["Teleport Cosmetic [DNT]"] = {
432349,
},
["Salta all'Ultima Fase dello Scenario"] = {
432350,
},
["Segnale Braciere"] = {
432354,
432390,
440891,
440932,
},
["Azeek on Shoulder [DNT]"] = {
432355,
},
["Teleport Cosmetic to Shoulder [DNT]"] = {
432357,
},
["Residuo Massiccio"] = {
432359,
432361,
432621,
432622,
443119,
443120,
443178,
},
["Braciere Acceso"] = {
432391,
432392,
432397,
432398,
},
["[DNT] Convince Actor 01A"] = {
432395,
},
["[DNT] Convince Actor 02A"] = {
432396,
},
["[DNT] Theater - Cancel Actors Dispute (RPS)"] = {
432399,
},
["[DNT] Convince Actor 02B"] = {
432400,
},
["[DNT] Convince Actor 02C"] = {
432401,
},
["Spiriti Classici"] = {
432404,
},
["Concentrazione Spirituale"] = {
432405,
},
["Morso Serrante"] = {
432406,
},
["10.2.5 HSAnn - HS Spell  - Attack - Arcane Shot"] = {
432408,
},
["[DNT] Convince Actor 02D"] = {
432409,
},
["[DNT] Convince Actor 01B"] = {
432410,
},
["[DNT] Convince Actor 01C"] = {
432411,
},
["[DNT] Convince Actor 01D"] = {
432412,
},
["Sferzata Telata"] = {
432414,
},
["Colpo Traditore"] = {
432416,
},
["[DNT] Life Beam"] = {
432418,
},
["Tonico Malvagio"] = {
432429,
},
["Fendente Crudele"] = {
432432,
},
["[DNT] Void Zone - Grant Experience - Kill Creature - T2 - Rare Elite"] = {
432436,
},
["Terrore Incendiario"] = {
432437,
432438,
432441,
433360,
1249422,
1316407,
1316408,
1316409,
1316857,
},
["Seme Stigio"] = {
432448,
432454,
},
["Uova Nerubiane"] = {
432451,
459303,
},
["[DNT] Remove a Poster"] = {
432453,
},
["Tappeto Volante Nobile"] = {
432455,
},
["Acque Irritanti"] = {
432458,
},
["Vendicatore Distruttivo"] = {
432460,
},
["10.2.5 HSAnn - HS Spell  - Buff - Preparation"] = {
432464,
},
["10.2.5 HSAnn - HS Spell  - Buff - Jive Insect"] = {
432469,
},
["Unione Metà della Chiave"] = {
432471,
},
["Grazia Tempestiva"] = {
432475,
},
["[DNT] Read Message"] = {
432476,
},
["[DNT] Create Message"] = {
432477,
},
["Annullamento Armamenti Sacri"] = {
432478,
1289922,
1289943,
},
["Event to spawn mage [DNT]"] = {
432481,
436282,
},
["Mage Arrival [DNT]"] = {
432483,
},
["Burba"] = {
432486,
},
["[DNT] Ping Guardian Alleria"] = {
432489,
443000,
},
["Ascia Rovente"] = {
432490,
432493,
432751,
432752,
432753,
432754,
432755,
432756,
1256549,
},
["Camuffamento da Anatra"] = {
432494,
434348,
436280,
437723,
437729,
437731,
437735,
437736,
437738,
1292630,
},
["Tonico Malvagio della Furia Manifesta"] = {
432497,
},
["10.2.5 HSAnn - Table - Stool - Aura"] = {
432498,
},
["Trigger RTC and apply Combat Phase [DNT]"] = {
432500,
},
["Naaru Cosmetic [DNT]"] = {
432501,
},
["Volo Oltre Confine"] = {
432503,
},
["Raddrizzamento Pianta"] = {
432504,
432505,
},
["Ben di Mare"] = {
432519,
},
["Barriera Ombrale"] = {
432520,
432522,
1249714,
1251612,
},
["10.2 Dream - World Boss- Aurostor - Push Loot on WQ Complete [DNT] - UNUSED"] = {
432521,
},
["[DNT] Change Name"] = {
432524,
},
["[DNT] Actor Dispute Delay 01B"] = {
432533,
},
["[DNT] Actor Dispute Resolved 01"] = {
432534,
},
["[DNT] Actor Dispute Resolved 02"] = {
432535,
},
["[DNT] Actor Dispute Delay 02B"] = {
432536,
},
["Lancio di Cianfrusaglie"] = {
432540,
},
["Triboli Esplosivi"] = {
432541,
432542,
432544,
432758,
432759,
432761,
432762,
432763,
432764,
440628,
440629,
450015,
450024,
450026,
450027,
450028,
450029,
450030,
450032,
450033,
450035,
},
["[DNT] Despawn Channel Target"] = {
432543,
},
["Cultist Death [DNT]"] = {
432545,
},
["Dissolvenza in Ombra"] = {
432547,
432765,
432766,
432767,
},
["[DNT] Name/Title Override - Aspects"] = {
432548,
432552,
432554,
432556,
432557,
432560,
},
["Pavone Azzurro Maestoso"] = {
432558,
},
["Pietra Focaia ed Esca"] = {
432561,
1272120,
},
["Pavone Radioso Brillante"] = {
432562,
},
["Pavone del Crepuscolo Stellato"] = {
432564,
},
["Barriera Subacquea"] = {
432566,
432570,
},
["Nessun Incarico"] = {
432567,
432683,
},
["Salva di Caos"] = {
432569,
432592,
432596,
},
["[DNT] Return"] = {
432572,
},
["Fuoco Accogliente"] = {
432573,
458740,
1272119,
},
["Rabbia Placata"] = {
432574,
},
["Sala d'Attesa"] = {
432575,
},
["Guardian Ping [DNT]"] = {
432584,
432587,
432588,
1215187,
1215188,
1215189,
1215190,
1215191,
1215192,
},
["Utilizzo Niffen"] = {
432590,
432591,
},
["Carne da Cannone"] = {
432593,
},
["Forma da Silfo"] = {
432594,
432768,
432769,
432770,
448906,
},
["Dig Visual: Urn (Sm)"] = {
432599,
},
["[DNT] Kill Credit - Golden Egg"] = {
432604,
},
["Cornolesto Scagliargilla"] = {
432610,
},
["Ira Infinita"] = {
432615,
452244,
},
["Contributo Residuo Massiccio"] = {
432623,
432632,
},
["Sentenza Indiscussa"] = {
432626,
432629,
},
["Cieli Giudiziosi"] = {
432630,
},
["Fuori dal Combattimento"] = {
432631,
1247606,
},
["[DNT] Start RP"] = {
432634,
433370,
1223683,
1223684,
1224069,
1224071,
1254315,
1254316,
1271659,
1271664,
1271665,
1272156,
1279345,
1279346,
},
["[DNT] Lukou Visual"] = {
432635,
},
["[DNT] Lukou Transport Aura"] = {
432636,
},
["[DNT] Throw Rotten Apple"] = {
432649,
},
["[DNT] Weaver Rep Turn-In"] = {
432669,
434577,
434583,
434804,
434805,
434806,
434807,
},
["Evocazione: Faucilama"] = {
432670,
},
["Cosmetic Transform [DNT]"] = {
432672,
437483,
438307,
438314,
},
["Depredazione del Bottino"] = {
432673,
},
["Evocazione: Depredatore"] = {
432676,
432677,
},
["Scavo in Ritirata"] = {
432678,
},
["Depredazione dei Resti"] = {
432684,
432780,
},
["Arte Demoniaca: Madre del Caos"] = {
432794,
},
["Arte Demoniaca: Signore delle Fosse"] = {
432795,
},
["Solidarietà"] = {
432802,
},
["Burba Periodico"] = {
432803,
},
["Preavviso"] = {
432804,
},
["Training Spell - Kill Credit"] = {
432808,
},
["Incantesimo d'Addestramento - Inizio Conversazione"] = {
432809,
},
["Assalto Tattico"] = {
432813,
439147,
439148,
439149,
},
["Rituale Diabolico: Madre del Caos"] = {
432815,
},
["Rituale Diabolico: Signore delle Fosse"] = {
432816,
},
["Prova Categoria Alchimia"] = {
432817,
},
["Visual: Faerin Channeled shield"] = {
432819,
},
["Imboscata dello Squalo"] = {
432820,
432823,
432853,
},
["Risolutezza Condivisa"] = {
432821,
},
["Nessuna Paura del Male"] = {
432834,
1265541,
},
["Idolo della Volontà Finale"] = {
432842,
458053,
459028,
459029,
459033,
459034,
459038,
459039,
},
["Nella"] = {
432844,
},
["Legame d'Ombra"] = {
432847,
},
["Ping: Foreman's office found [DNT]"] = {
432849,
},
["Incantesimo d'Addestramento - Aura Visibile"] = {
432850,
},
["Incantesimo d'Addestramento - Aura Invisibile"] = {
432851,
},
["Incantesimo d'Addestramento - Doppi Effetti"] = {
432852,
},
["Schegge Nere"] = {
432854,
432855,
432856,
},
["Lancio Fiori"] = {
432857,
432859,
},
["[DNT] On Throw Flowers"] = {
432858,
},
["[DNT] Theater - Cancel Throw Flowers (RPS)"] = {
432860,
},
["Grant Kill Credit: Office object investigated [DNT]"] = {
432861,
},
["Deporre le Armi"] = {
432866,
},
["Baluardo dei Deboli"] = {
432868,
432870,
432874,
432905,
432953,
448352,
448354,
448370,
},
["10.2.5 HSAnn Send Mailer"] = {
432869,
},
["Cantofondo"] = {
432871,
},
["Globo di Sangue Nero"] = {
432876,
443029,
443030,
443041,
},
["Preparazione Calderone di Tonici Algari"] = {
432877,
432878,
432879,
},
["Dig Visual: Jaw Bone (Med)"] = {
432880,
},
["Dig Visual: Tuskarr Figurine (Lg)"] = {
432881,
},
["Dig Visual: Tuskarr Box (Sm)"] = {
432882,
},
["Dig Visual: Tuskarr Dummy (Med)"] = {
432883,
},
["Finestra di Costruzione: Calderone di Tonici Algari"] = {
432884,
},
["Dig Visual: Statue Foot (Lg)"] = {
432885,
},
["[DNT] Ping Arathi Captive"] = {
432886,
},
["Dig Visual: Smith Hammer (Med)"] = {
432887,
},
["Coccy"] = {
432888,
},
["Dig Visual: Djaradin Jar (Sm)"] = {
432889,
},
["Dig Visual: Djaradin Tablet (Lg)"] = {
432890,
},
["Algari Flask Cauldron Tracker (DNT)"] = {
432893,
432894,
},
["[DNT] Summon Guardians: Magni & Dagran"] = {
432900,
},
["Oscurità Viscosa"] = {
432909,
441216,
441222,
441289,
443150,
447146,
459961,
},
["Aura del Dio Antico"] = {
432918,
},
["Risonanza di Cantofondo"] = {
432926,
432928,
},
["Carry Egg basket [DNT]"] = {
432927,
441480,
},
["Create Flask of Tempered Aggression (DNT)"] = {
432930,
432937,
432944,
},
["Create Flask of Tempered Swiftness (DNT)"] = {
432931,
432938,
432945,
},
["Create Flask of Tempered Versatility (DNT)"] = {
432932,
432939,
432946,
},
["Create Flask of Tempered Mastery (DNT)"] = {
432933,
432940,
432947,
},
["Create Flask of Alchemical Chaos (DNT)"] = {
432934,
432941,
432948,
},
["Create Flask of Rampant Toxicity (DNT)"] = {
432935,
432942,
432949,
},
["Create Flask of Saving Graces (DNT)"] = {
432936,
432943,
432950,
},
["Rito dell'Osservatore Antico"] = {
432954,
},
["Salvataggio Terrigeno Ferito"] = {
432955,
},
["[DNT] Kevo ya Siti's Empowerment"] = {
432956,
432983,
},
["Drew's Test Reverse Cone"] = {
432958,
432961,
},
["Calderone di Tonici Algari"] = {
432962,
},
["Calderone di Pozioni Algari"] = {
432963,
},
["Stridio d'Allarme"] = {
432967,
},
["Affondo Fasico"] = {
432969,
435403,
435410,
446819,
},
["Prayer Visual [DNT]"] = {
432970,
},
["Sputo Ripugnante"] = {
432982,
439177,
},
["Gunked! [DNT]"] = {
432986,
},
["Destriero Implacabile"] = {
432990,
442221,
442264,
},
["Legami d'Amicizia"] = {
432992,
433710,
},
["Reliquia Ottimizzata"] = {
432994,
439688,
439732,
440951,
459121,
459122,
459123,
459124,
459125,
459126,
459127,
459128,
459129,
459130,
459131,
459132,
},
["[DNT] Activate Keg Taps"] = {
432996,
},
["[DNT] Deactivate Keg Taps"] = {
432997,
},
["Dardo Pestilenziale"] = {
432998,
},
["Assalto a Seguire"] = {
433003,
},
["[DNT]End Fight"] = {
433004,
433005,
467189,
467190,
},
["Benedizione della Forgia"] = {
433011,
434132,
434255,
},
["Teletrasporto di Amirdrassil: Roccavento"] = {
433012,
},
["Certezza Benedetta"] = {
433015,
433019,
},
["Soffio d'Aspirazione"] = {
433016,
433027,
},
["Teletrasporto di Amirdrassil: Hyjal"] = {
433017,
},
["Portale: Monte Hyjal"] = {
433018,
},
["Teletrasporto: Rivafosca"] = {
433020,
},
["Teletrasporto di Amirdrassil: Rivafosca"] = {
433021,
433022,
},
["Portale: Rivafosca"] = {
433023,
},
["Teletrasporto di Amirdrassil: Val'sharah"] = {
433024,
},
["[DNT] Safe Landing + Movement Slow"] = {
433032,
},
["[DNT] On Actor Dispute"] = {
433034,
},
["[DNT] Theater - Cancel Actor Dispute (RPS)"] = {
433035,
},
["[DNT] Void Zone Quest Step Complete"] = {
433036,
},
["Teletrasporto di Rivafosca: Bel'ameth"] = {
433037,
444643,
},
["Portale: Bel'ameth"] = {
433038,
433049,
433056,
433175,
433911,
444644,
444649,
444655,
444658,
444663,
1252942,
},
["[DNT] Large Site - Pick Stones - Rock Visual"] = {
433039,
},
["Passo Illusorio"] = {
433040,
444915,
444920,
},
["Illusione Pallida"] = {
433041,
444928,
},
["Teletrasporto di Hyjal: Bel'ameth"] = {
433050,
444646,
},
["Fine Necrotica"] = {
433054,
433057,
445252,
445255,
},
["Teletrasporto di Val'sharah: Bel'ameth"] = {
433055,
444654,
},
["Zaino Pieno di Rocce"] = {
433061,
},
["Cancel Rock Backpack [DNT]"] = {
433062,
},
["Errore di Miscela"] = {
433063,
},
["Vita da Poltiglia"] = {
433068,
433647,
453243,
453254,
453426,
},
["Carry Ribbon [DNT]"] = {
433069,
},
["Fishing (Blue Fishing Pole + Azsuna Bobber) [DNT]"] = {
433070,
},
["Vittoria di Hearthstone"] = {
433071,
},
["Qualcosa di Sbagliato"] = {
433072,
433648,
},
["Fishing (Blue Fishing Pole + Suramar Bobber) [DNT]"] = {
433073,
},
["Sconfitta di Hearthstone"] = {
433074,
},
["Fishing (Bamboo Fishing Pole + Valsharah Bobber) [DNT]"] = {
433075,
},
["Rito del Tiranno Vile"] = {
433076,
},
["Rito del Tiranno della Rabbia del Sangue"] = {
433077,
},
["Rito del Tiranno Vilbruto"] = {
433081,
},
["Rito del Tiranno Calcafatuo"] = {
433083,
},
["Anatroccolo Amoroso"] = {
433085,
},
["Coraggio Espresso"] = {
433087,
},
["10.2.5 HSAnn - HS Minion  - Transform - Ragnaros"] = {
433092,
},
["[DNT] Highlight Aura"] = {
433093,
1268725,
},
["Maia"] = {
433098,
},
["Putrido"] = {
433099,
433649,
},
["10.2.5 HSAnn - HS Minion  - Transform - Abomination"] = {
433101,
},
["10.2.5 HSAnn - HS Minion  - Deathrattle - Abomination"] = {
433103,
},
["Guida Divina"] = {
433106,
433807,
433808,
460822,
1228455,
1310389,
},
["[DNT] Character Fix"] = {
433108,
},
["Benedizione di Jani"] = {
433109,
},
["Punto di Ricomparsa"] = {
433110,
1248809,
},
["Canalizzazione dell'Occhio"] = {
433111,
433487,
433489,
433491,
433494,
433497,
},
["Occhio da Cliccare"] = {
433112,
433488,
433490,
433492,
433495,
433498,
},
["[DNT] Ping Arathi Area Trigger Holder"] = {
433118,
1224482,
1263290,
},
["[DNT] Teleport: Skip Scenario"] = {
433119,
},
["Rope Visual [DNT]"] = {
433121,
457576,
463436,
463553,
1253490,
},
["Minor Finds - Artifact Loot Controller [DNT]"] = {
433125,
},
["10.2.5 HSAnn - HS Minion  - Transform - Scarlet Crusader"] = {
433127,
},
["Copia Armi"] = {
433128,
1264619,
},
["Ping: Interrupt [DNT]"] = {
433129,
},
["Grant Kill Credit: conversation heard [DNT]"] = {
433130,
},
["[DNT] Interjection Override Aura"] = {
433131,
},
["Lasciali Finire"] = {
433132,
},
["10.2.5 HSAnn - HS Minion  - Divine Shield"] = {
433134,
},
["[DNT] Finish Investigating pt. 2"] = {
433136,
},
["[DNT] Finish Investigating pt. 1"] = {
433137,
},
["10.2.5 HSAnn - HS Minion  - Transform - Alleycat"] = {
433138,
},
["Ping: outbreak started [DNT]"] = {
433139,
},
["Grant Kill Credit: magni dagran retreated [DNT]"] = {
433140,
},
["[DNT] Delayed kill credit: magni & dagran retreat"] = {
433141,
},
["[DNT] MDD post-scene teleport"] = {
433142,
},
["[DNT] Attach investigation area trigger"] = {
433143,
},
["[DNT] Guardian Ping + Root w/anim + Remove leash"] = {
433145,
},
["[DNT] Fog Aura"] = {
433148,
},
["[DNT] Magni's Mystery Blast"] = {
433149,
},
["10.2.5 HSAnn - HS Minion  - Transform - Tabby Cat"] = {
433150,
},
["Gioca Carta Non Collezionabile"] = {
433151,
},
["Grant Kill Credit: Clue Slate 01 [DNT]"] = {
433153,
},
["Grant Kill Credit: Clue Slate 02 [DNT]"] = {
433154,
},
["Grant Kill Credit: Clue Slate 03 [DNT]"] = {
433155,
},
["Grant Kill Credit: Clue Slate 04 [DNT]"] = {
433156,
},
["Grant Kill Credit: Clue Slate 05 [DNT]"] = {
433157,
},
["Grant Kill Credit: Clue Slate 06 [DNT]"] = {
433158,
},
["Grant Kill Credit: Clue Slate 07 [DNT]"] = {
433159,
},
["Grant Kill Credit: Clue Slate 08 [DNT]"] = {
433160,
},
["Grant Kill Credit: Foreman scroll Found (any) [DNT]"] = {
433161,
},
["[DNT] Taelloch Cave COMBAT PHASE aura"] = {
433162,
},
["Ping: Blockage inspected [DNT]"] = {
433163,
},
["[DNT] blockage destroyed"] = {
433164,
},
["Grant Kill Credit: Memory viewed [DNT]"] = {
433165,
},
["[DNT] Timeline Scene: The Foreman's Memory"] = {
433166,
},
["Grant Kill Credit: gem examined [DNT]"] = {
433167,
},
["Ping: Q8 accepted [DNT]"] = {
433168,
},
["Pesce Fuor d'Acqua"] = {
433170,
433650,
},
["Teletrasporto di Amirdrassil: Piumaluna"] = {
433171,
},
["Ora della Storia"] = {
433172,
441492,
441793,
451240,
},
["Portale: Roccaforte di Piumaluna"] = {
433173,
},
["Teletrasporto di Piumaluna: Bel'ameth"] = {
433174,
444662,
},
["Lanciafiamme Sacro"] = {
433176,
},
["Minerale Depredato"] = {
433179,
},
["Ispezione dell'Esploratore"] = {
433181,
},
["Traboccamento di Pozioni"] = {
433187,
},
["Traboccamento di Tonici"] = {
433188,
},
["10.2.5 HSAnn - HS Minion  - Transform - Cairne Bloodhoof"] = {
433192,
},
["10.2.5 HSAnn - HS Minion  - Transform - Baine Bloodhoof"] = {
433193,
},
["Carta di Hearthstone: Crociata Scarlatta"] = {
433197,
},
["Foscamarea"] = {
433198,
433691,
442657,
448225,
466926,
466937,
467328,
467335,
1225399,
1230931,
1253569,
1258788,
1269636,
1279519,
1286883,
},
["Raggio Nocivo"] = {
433200,
442528,
462892,
462898,
462922,
1291924,
},
["[DNT] Quest - Kill Credit - Picked Up - Item"] = {
433201,
},
["Carta di Hearthstone: Parola d'Ombra: Rovina"] = {
433202,
},
["[DNT] Quest - Kill Credit - Picked Up - Spell"] = {
433203,
},
["[DNT] Theater - Builder (RPS)"] = {
433218,
},
["[DNT] Theater - Cancel Builder (RPS)"] = {
433222,
},
["Aura Visibile"] = {
433223,
},
["Aura Invisibile"] = {
433229,
},
["Traboccamento di Fiale"] = {
433230,
},
["Conversation/Kill Credit"] = {
433231,
},
["Frantumazione Stalattite"] = {
433236,
433238,
433260,
},
["[DNT] Darkness wave"] = {
433241,
433276,
},
["Rubble Credit [DNT]"] = {
433242,
},
["Evocazione: Zannacupa"] = {
433243,
433247,
},
["Esplosione Carrello Minerario"] = {
433245,
},
["[DNT] Scenario Aura"] = {
433250,
},
["Explosion Timer [DNT]"] = {
433258,
433259,
},
["Volontà della Macchina"] = {
433261,
},
["[DNT] Combat Phase - Aura"] = {
433262,
},
["Kuldas Channel [DNT]"] = {
433266,
},
["[DNT] Rocket Item"] = {
433268,
},
["[DNT] Rocket Item - Jump Charge"] = {
433269,
},
["[DNT] Rocket Item - Jump Charge - Land - Eject Passengers"] = {
433272,
},
["[DNT] Darkness wave visual"] = {
433277,
},
["Puntamento Bersaglio"] = {
433280,
},
["Tartaruga da Battaglia Blu Selvaggia"] = {
433281,
},
["Impatto del Cibo"] = {
433286,
},
["Spider Kill Credit [DNT]"] = {
433289,
},
["Inoculazione"] = {
433290,
},
["Nebb and Snubjaw Conversation [DNT]"] = {
433291,
},
["Preparazione Calderone di Pozioni Algari"] = {
433292,
433293,
433294,
},
["Finestra di Costruzione: Calderone di Pozioni Algari"] = {
433295,
},
["Algari Potion Cauldron Tracker (DNT)"] = {
433296,
433297,
},
["Carta di Hearthstone: Yeti di Ventofreddo"] = {
433298,
},
["Carta di Hearthstone: Gatto Randagio"] = {
433299,
},
["Carta di Hearthstone: Driade dei Boschi"] = {
433300,
},
["Infestazione Parassitica"] = {
433301,
},
["Carta di Hearthstone: Abominio"] = {
433302,
},
["Carta di Hearthstone: Golem Arcano"] = {
433303,
},
["Carta di Hearthstone: Antico del Sapere"] = {
433304,
},
["Carta di Hearthstone: Boccalarga"] = {
433305,
},
["Carta di Hearthstone: Barone Geddon"] = {
433306,
},
["Carta di Hearthstone: Benedizione dei Re"] = {
433307,
},
["Holding an Egg [DNT]"] = {
433308,
},
["Carta di Hearthstone: Missili Arcani"] = {
433309,
},
["Carta di Hearthstone: Esplosione Arcana"] = {
433310,
},
["Carta di Hearthstone: Tiro Arcano"] = {
433311,
},
["Carta di Hearthstone: Pirosfera"] = {
433312,
},
["Carta di Hearthstone: Tormenta"] = {
433313,
},
["Carta di Hearthstone: Rettitudine"] = {
433314,
},
["Carta di Hearthstone: Preparazione"] = {
433315,
},
["Carta di Hearthstone: Gigantosauro Folgorante"] = {
433316,
},
["Carta di Hearthstone: Scatenati, Insetto"] = {
433317,
},
["Not Visible Aura [DNT]"] = {
433318,
},
["Kill Credit and Conversation [DNT]"] = {
433319,
},
["Create Algari Mana Potion (DNT)"] = {
433322,
433332,
433342,
},
["Create Cavedweller's Delight (DNT)"] = {
433323,
433333,
433343,
},
["Create Slumbering Soul Serum (DNT)"] = {
433324,
433334,
433344,
},
["Create Draught of Silent Footfalls (DNT)"] = {
433325,
433335,
433345,
},
["Create Draught of Shocking Revelations (DNT)"] = {
433326,
433336,
433346,
},
["Create Grotesque Vial (DNT)"] = {
433327,
433337,
433347,
},
["Create Potion of Unwavering Focus (DNT)"] = {
433328,
433338,
433348,
},
["Create Frontline Potion (DNT)"] = {
433329,
433339,
433349,
},
["Create Tempered Potion (DNT)"] = {
433330,
433340,
433350,
},
["Create Potion of the Reborn Cheetah (DNT)"] = {
433331,
433341,
433351,
},
["Set: Collezione Color Lavanda del Festaiolo Primaverile"] = {
433352,
},
["[DNT] Item - Rocket - Land"] = {
433353,
},
["Ritorno all'Entrata della Spedizione"] = {
433367,
},
["[DNT] Item - Rocket - Mount"] = {
433372,
},
["[DNT] Item - Rocket - Boost"] = {
433379,
},
["[DNT] Item - Rocket - Boost - Start"] = {
433381,
},
["Muro di Spuntoni dello Sciame"] = {
433382,
433383,
433384,
433385,
},
["[DNT] Item - Rocket - Boost - Gravity"] = {
433386,
},
["[DNT] Bind"] = {
433388,
443315,
443316,
},
["[DNT] Tutorial Complete"] = {
433399,
},
["Carica del Ragnetto"] = {
433403,
433405,
433406,
450194,
450197,
450198,
},
["[DNT] Tracking"] = {
433404,
1245832,
1245944,
},
["Mina di Ragnatele"] = {
433409,
433419,
},
["Kill Credit - Large [DNT]"] = {
433415,
},
["Override Bar [DNT]"] = {
433416,
460465,
472569,
},
["Discesa dal Corvo della Tempesta"] = {
433420,
434516,
},
["Bozzolo di Seta Esplosivo Nerubiano - Lungo"] = {
433423,
},
["Evocazione: Grifadin"] = {
433424,
},
["Trasparenza Ragnatela - 2,5"] = {
433429,
433437,
},
["Ragnatela - 2,5"] = {
433430,
},
["Indicatore Apparizione Cadavere"] = {
433431,
},
["Ragnatela - 5"] = {
433435,
453926,
},
["[DNT] Alleria holding blade"] = {
433439,
},
["Ragnatela - 10"] = {
433440,
453944,
},
["Trasparenza Ragnatela - 10"] = {
433441,
},
["Lancio Ragnatela"] = {
433448,
433449,
433450,
433513,
434571,
458982,
459000,
459004,
459006,
459012,
1232646,
},
["Rito dell'Osservatore Devastato"] = {
433451,
},
["Rito dell'Osservatore Zelante"] = {
433452,
},
["Nerubiano"] = {
433453,
433454,
434110,
439808,
441551,
446312,
446315,
449503,
449699,
451030,
452752,
452753,
452763,
453240,
453501,
455388,
455390,
456681,
456683,
464869,
1295497,
},
["Rito dell'Osservatore Assetato di Mana"] = {
433456,
},
["Rito dell'Osservatore Infausto"] = {
433467,
},
["Rito dell'Osservatore Appestato"] = {
433468,
},
["Rito dell'Osservatore Sussurrante"] = {
433469,
},
["[DNT] Revive Teammate - Override"] = {
433470,
},
["[DNT] Revive"] = {
433471,
},
["Lame Fasiche"] = {
433475,
433517,
433518,
433519,
433869,
433877,
433880,
433897,
434155,
434860,
435143,
442984,
454721,
460161,
464224,
464225,
464227,
464231,
464232,
464233,
1235246,
1235576,
},
["Decor Item Test"] = {
433476,
},
["Teleport to Coreway [DNT]"] = {
433477,
},
["End Scene [DNT]"] = {
433478,
},
["[DNT] Web Wall - Aura"] = {
433493,
},
["Cavalcatura Volatile di Fuga"] = {
433496,
442291,
},
["Torcia Depredata"] = {
433500,
436338,
440810,
},
["Morso della Zanna"] = {
433509,
},
["Resurrezione Membro della Ciurma"] = {
433515,
434438,
436758,
},
["[DNT]Give Player Conch Whistle"] = {
433516,
},
["Frost Cosmetic [DNT]"] = {
433525,
},
["Rito del Lumenero Xorotiano"] = {
433532,
},
["Rito del Lumenero Eredathiano"] = {
433533,
},
["Rito del Lumenero Abissale"] = {
433534,
},
["Rito del Lumenero Bruciavarchi"] = {
433535,
},
["Kneel Working with Nail [DNT]"] = {
433538,
},
["Brushing [DNT]"] = {
433540,
471611,
1301524,
},
["Cosmetic - Reciting a Spell"] = {
433541,
},
["Carta di Hearthstone: Cairne Zoccolo Sanguinario"] = {
433543,
},
["Cassa del Vigore"] = {
433547,
},
["Rito della Santificazione"] = {
433550,
433568,
},
["10.2.5 HSAnn - HS Minion  - Transform - Arcane Golem"] = {
433553,
},
["Trascinamento Uovo Dorato"] = {
433555,
433556,
443101,
443103,
443307,
443308,
443463,
},
["10.2.5 HSAnn - HS Minion  - Transform - Hogger"] = {
433557,
},
["Golden Egg Visual"] = {
433561,
},
["Scrit Follower Summon [DNT]"] = {
433562,
},
["Movimento Uovo Dorato"] = {
433563,
443467,
},
["10.2.5 HSAnn - HS Minion  - Battlecry - Grover Tender"] = {
433564,
},
["Nebb Follower Maintain Aura [DNT]"] = {
433566,
},
["Ingresso Trivella"] = {
433567,
},
["10.2.5 HSAnn - HS Minion  - Battlecry - Arcane Golem"] = {
433570,
},
["Rito del Giuramento"] = {
433583,
433584,
433682,
},
["Spruzzato!"] = {
433600,
433651,
},
["10.2.5 HSAnn - HS Table - Table Turn Aura"] = {
433601,
},
["Flame Visual"] = {
433602,
},
["Filo del Colpo Critico"] = {
433609,
443197,
443207,
443216,
452599,
452607,
452615,
463469,
},
["Filo della Celerità"] = {
433610,
443195,
443205,
443214,
452593,
452601,
452609,
452617,
},
["Filo del Ritorno Vitale"] = {
433611,
443194,
443204,
443213,
452594,
452602,
452610,
452618,
},
["Filo della Maestria"] = {
433612,
443193,
443202,
443212,
452595,
452603,
452611,
452619,
},
["Filo della Velocità"] = {
433613,
443200,
443210,
443220,
452623,
452624,
452625,
452626,
},
["Filo della Tempra"] = {
433614,
443199,
443209,
443218,
452597,
452605,
452613,
452621,
},
["Filo della Versatilità"] = {
433615,
443198,
443208,
443217,
452598,
452606,
452614,
452622,
},
["Per Chi Suona la Campana"] = {
433618,
},
["Richiamo Trivella"] = {
433642,
433643,
435558,
1217905,
1217906,
},
["Set: Completo Color Lavanda del Festaiolo Primaverile"] = {
433644,
},
["Alternate End [DNT]"] = {
433645,
},
["10.2.5 HSAnn - HS Minion  - Transform - Gnoll - Hogger End of Your Turn"] = {
433652,
},
["Tesoro Depredato"] = {
433659,
436108,
436238,
436250,
},
["10.2.5 HSAnn - HS Minion - Buff - Taunt"] = {
433663,
},
["[DNT] Ozumat"] = {
433664,
},
["10.2.5 HSAnn - HS Minion  - End of Your Turn - Baron Geddon"] = {
433675,
},
["Totem dell'Acqua di Roska"] = {
433676,
},
["Carica del Sottosuolo"] = {
433677,
433683,
433688,
433689,
433731,
434284,
435095,
439506,
448537,
1237195,
1237199,
},
["[DNT] Clues Kill Credit"] = {
433680,
},
["[DNT] Player - Game Starting Aura"] = {
433686,
},
["Cancel Totem Marker Aura [DNT]"] = {
433687,
},
["Shadow Orb Visual"] = {
433690,
},
["Abbandono Carrello Minerario"] = {
433694,
},
["Despawn Totem Ping [DNT]"] = {
433695,
},
["Minor Find - Totem Area Trigger - Need Excavation Aura [DNT]"] = {
433696,
},
["[DNT] Pages Acquired"] = {
433697,
433698,
},
["10.2.5 HSAnn - HS Spell  - Ragnaros - EndYourTurn"] = {
433701,
},
["Spaccatutto!"] = {
433708,
},
["Channel: Show-Off (Shadow) [DNT]"] = {
433709,
},
["Fenditerra"] = {
433712,
433714,
433715,
},
["Shadow Portal Visual"] = {
433713,
},
["Tutt'uno con l'Oscurità"] = {
433716,
},
["Egida di Forgiardente"] = {
433720,
434904,
463154,
},
["Acqua di Sorgente Primordiale"] = {
433726,
},
["Taglio della Ragnatela"] = {
433727,
433756,
433836,
},
["Canalizzazione di Cristallo"] = {
433729,
},
["Acqua di Sorgente Purificata"] = {
433734,
434218,
},
["[DNT] Eadweard Area"] = {
433735,
},
["Lanciatore Gravitazionale Gnomesco"] = {
433743,
433744,
433783,
433784,
433787,
433789,
433793,
433851,
},
["Sciame Incessante"] = {
433746,
433747,
433781,
450969,
450981,
1242046,
},
["Crescita Protettiva"] = {
433748,
},
["[DNT]Pen Plant Kill Credit"] = {
433750,
},
["Holy Visual [DNT]"] = {
433754,
},
["10.2.5 HSAnn - HS Spell - Arcane Explosion"] = {
433760,
},
["Ambizione del Traditore Risorta"] = {
433763,
},
["Gryphon Ride [DNT]"] = {
433764,
433767,
439842,
1312039,
1312041,
},
["Occhio dello Sciame"] = {
433765,
433766,
433779,
434408,
435151,
},
["10.2.5 HSAnn - HS Minion  - Battlecry - Ancient of Lore"] = {
433775,
},
["[DNT] 10FX Void Beam, Cosmic -> STATE_OMNI"] = {
433782,
},
["Taglio Ghermitore"] = {
433785,
},
["Immune to Prey [DNT]"] = {
433788,
},
["Borsa di Emblemi Risvegliati del Draco"] = {
433790,
},
["Reese"] = {
433791,
},
["Energia Erratica"] = {
433795,
433796,
433798,
1246224,
},
["Borsello di Emblemi Risvegliati del Draghetto"] = {
433800,
},
["Hap'he"] = {
433802,
},
["[DNT] Play Anduin Struggle RTC"] = {
433812,
},
["TEMP [DNT]"] = {
433818,
1217174,
},
["Set: Kit della Generale dei Guardaboschi Oscuri"] = {
433822,
},
["Pelle della Terra"] = {
433823,
},
["Gelo della Sorgente"] = {
433826,
433829,
},
["Impeto del Sogno"] = {
433831,
},
["Huge Shadow Portal Visual"] = {
433833,
},
["Kill Credit and Dummy Ping [DNT]"] = {
433837,
455517,
1225374,
},
["Phase: Kobyss Stealthed"] = {
433838,
},
["Occhi delle Sentinelle"] = {
433839,
},
["Riti della Fiamma"] = {
433846,
},
["Riti del Fulmine"] = {
433847,
},
["Riti del Metallo"] = {
433848,
},
["Prova Angolare"] = {
433849,
},
["Sleep Zzz [DNT]"] = {
433852,
},
["10.2.5 HSAnn - HS Spell  - Attack - Forbidden Words"] = {
433854,
},
["Fireball"] = {
433855,
433856,
433858,
},
["Lightning Strike - Impact [DNT]"] = {
433860,
},
["Segnale di Minaccia"] = {
433867,
433893,
1287216,
},
["Currency Drop [DNT]"] = {
433870,
},
["Currency Award [DNT]"] = {
433872,
},
["Crystal Cover Just for Spell FX [DNT]"] = {
433876,
},
["Abilità del Compagno"] = {
433878,
},
["Turbo!"] = {
433881,
},
["10.2.5 HSAnn - HS Spell  - Attack - Shadow Word: Ruin"] = {
433886,
},
["Assalto Vampirico"] = {
433895,
433899,
433901,
434422,
434674,
445669,
},
["10.2.5 HSAnn - HS Spell  - Attack - Pyroblast"] = {
433902,
},
["Sollevamento Felino"] = {
433904,
440657,
440659,
440660,
472374,
},
["Volontà del Profeta"] = {
433905,
},
["[DNT] Summon Cat"] = {
433906,
},
["Teletrasporto di Roccavento: Bel'ameth"] = {
433910,
444656,
},
["Teletrasporto: Amirdrassil"] = {
433914,
},
["[DNT] Get Thread"] = {
433916,
439862,
},
["[DNT] Kuldas Machine Speaker Ritual - Cosmetic Channel"] = {
433923,
},
["Warlock Visual [DNT]"] = {
433926,
},
["Breakable WAHammer - Kneeling - 01"] = {
433927,
},
["Moonwell Prayer [DNT]"] = {
433929,
},
["Nature Beam [DNT]"] = {
433933,
},
["Trasformazione Recente"] = {
433934,
433981,
434493,
},
["Reading [DNT]"] = {
433937,
},
["[DNT] Play Restore the Flame RTC"] = {
433941,
},
["Calice del Drago Minuscolo"] = {
433944,
},
["[DNT] Awakening The Machine Start/Teleport"] = {
433947,
},
["Registro"] = {
433948,
},
["[DNT] Helm Credit - Elemental"] = {
433950,
},
["Applicazione Impiastro"] = {
433951,
434045,
},
["Mage Visual [DNT]"] = {
433952,
433959,
},
["[DNT] Summon - Random Chance"] = {
433953,
433960,
455506,
},
["Dissotterramento!"] = {
433964,
},
["Bomba degli Arathi"] = {
433966,
434670,
434671,
434675,
434676,
434677,
448462,
448465,
448630,
448835,
451077,
451089,
451090,
451093,
},
["[DNT] Alt Skip"] = {
433967,
},
["Veleno di Strisciatore"] = {
433968,
434080,
438941,
},
["[DNT] Broadcast Text"] = {
433971,
},
["Cappello da Esploratore Minuscolo"] = {
433972,
},
["Scaldaorecchie Minuscolo"] = {
433975,
},
["[DNT] Teleport: Vale of Eternal Blossoms"] = {
433979,
441157,
},
["Dragging Webbed Victim [DNT]"] = {
433999,
434002,
},
["10.2.5 HSAnn - HS Spell  - Buff - Righteousness"] = {
434016,
},
["Forma Volante Worgen"] = {
434017,
},
["Prospezione degli Algari"] = {
434018,
},
["Frantumazione degli Algari"] = {
434020,
},
["RAF No AI Re-evaluate"] = {
434023,
},
["[DNT] Mechano-Hog Timer"] = {
434026,
},
["Missioni Mondiali e Modalità Avventura"] = {
434027,
1234841,
},
["[DNT] Player Tracker - Has Not Killed"] = {
434032,
},
["Terreno Intriso di Sangue"] = {
434033,
434034,
},
["[DNT] Hold Dream Orb"] = {
434035,
},
["[DNT] Hold Nature Orb"] = {
434036,
},
["Widget Icons - Water [DNT]"] = {
434039,
},
["Widget Icons - Earth [DNT]"] = {
434040,
},
["Widget Icons - Air [DNT]"] = {
434041,
},
["Abilità delle Scorribande"] = {
434042,
434043,
434240,
},
["Targeting Trigger"] = {
434046,
434848,
436131,
436135,
436137,
442369,
462793,
},
["[DNT] Summon - Drakonid"] = {
434047,
},
["Trappola delle Fiamme"] = {
434048,
},
["Raffica di Fuocoscuro"] = {
434049,
434053,
434109,
434116,
444479,
},
["[DNT] Summon - Djaradin"] = {
434052,
},
["Summon Spiders from Grub Eggs [DNT]"] = {
434054,
},
["[DNT] Summon - Tuskarr A"] = {
434055,
},
["[DNT] Summon - Tuskarr B"] = {
434056,
},
["[DNT] Summon - Centaur"] = {
434057,
},
["[DNT] Summon - Scarabs"] = {
434058,
},
["[DNT] Summon - Gnolls"] = {
434059,
},
["10.2.5 HSAnn - HS Table - Stool - Your Turn"] = {
434066,
435764,
},
["10.2.5 HSAnn - HS Table - Stool - NOT Your Turn"] = {
434067,
},
["Evocazione: Veicolo Cannone"] = {
434068,
},
["Sito Grande - Erbacce Tirate 1 - Testa Parlante"] = {
434074,
},
["Sito Grande - Erbacce Tirate 2 - Testa Parlante"] = {
434076,
},
["Rimbalzo Oscuro"] = {
434077,
434078,
},
["[DNT] Awakening The Machine End/Teleport"] = {
434082,
},
["10.2.5 HSAnn - HS Minion - Buff - Hand of Protection"] = {
434086,
},
["Carta di Hearthstone: Imposizione: Protezione"] = {
434088,
},
["Tempo Imbottigliato"] = {
434097,
434099,
434104,
434117,
434134,
},
["Conversation Aura - Sitting: Talk/Point/Question/Yes/No/Cry/Cheer [DNT]"] = {
434103,
},
["Possesso Parasole"] = {
434106,
},
["Cattura Scarabeo"] = {
434115,
},
["Scarabeo Catturato"] = {
434118,
},
["Strappo di Ragnatele"] = {
434119,
439778,
},
["[DNT]Cancel Beetle Lasso"] = {
434121,
},
["[DNT]Wrangle Beetle Kill Credit"] = {
434124,
},
["Fermezza Sanguinaria"] = {
434136,
},
["Volante"] = {
434138,
434140,
434910,
446870,
455561,
455566,
455570,
455575,
455581,
455603,
455605,
455607,
},
["Earthen Healing Pool VFX [DNT]"] = {
434142,
},
["Imposizione del Dolore"] = {
434143,
434144,
460049,
},
["Stuzzichini per Pappagallo"] = {
434146,
434148,
434149,
434219,
434221,
434224,
},
["[DNT]Beetle Phase Kill Credit"] = {
434147,
435179,
},
["[DNT] Void Zone - Parrot Snacks - Spawn Setup"] = {
434150,
},
["Dono dei San'layn"] = {
434152,
434153,
},
["Incarichi di Lavoro"] = {
434156,
434158,
434161,
},
["Forza Viscerale"] = {
434157,
434159,
461130,
1234532,
1237848,
},
["[DNT] Research Site 02 - Complete Cover"] = {
434169,
},
["[DNT] Research Site 02 - Tracking"] = {
434170,
434171,
434172,
},
["Caramella dei Draconidi Antica"] = {
434173,
},
["Dente Fratturato"] = {
434174,
},
["[DNT] Research Site 01 - Tracking"] = {
434175,
434176,
434177,
},
["[DNT] Research Site 01 - Complete Cover"] = {
434178,
},
["[DNT] Research Site 03 - Tracking"] = {
434179,
434180,
434181,
},
["[DNT] Research Site 03 - Complete Cover"] = {
434182,
},
["[DNT] Research Site 04 - Tracking"] = {
434183,
434184,
434185,
},
["[DNT] Research Site 04 - Complete Cover"] = {
434186,
},
["[DNT] Research Site 05 - Tracking"] = {
434187,
434188,
434189,
},
["[DNT] Research Site 05 - Complete Cover"] = {
434190,
},
["[DNT] Research Site 06 - Tracking"] = {
434191,
434192,
434193,
},
["[DNT] Research Site 06 - Complete Cover"] = {
434194,
},
["Channel: Read Floating Book [DNT]"] = {
434195,
},
["[DNT] Weekly Wrapper - Complete Cover"] = {
434197,
434198,
434199,
434200,
434201,
434202,
434203,
434750,
434928,
434929,
434930,
434931,
434932,
434933,
434934,
434936,
434937,
434938,
434939,
434940,
434944,
434945,
},
["[DNT] Dummy Aura - VFX"] = {
434204,
434205,
434206,
434207,
},
["Vuoto Ambientale"] = {
434213,
},
["[DNT] Dome"] = {
434214,
1232898,
},
["[DNT] Player Tracker"] = {
434216,
434217,
},
["Potere del Sogno"] = {
434220,
},
["Applicazione Feromoni"] = {
434225,
434232,
441431,
441850,
441852,
441853,
441857,
441955,
444978,
444980,
445014,
445199,
},
["Strano Pupazzo di Neve"] = {
434228,
434243,
434247,
},
["Bestia di Sangue"] = {
434237,
439226,
460605,
},
["[DNT] Build the Set - Rock01"] = {
434241,
},
["Grumo di Sangue"] = {
434242,
439209,
439210,
1302517,
},
["Controllo del Sogno"] = {
434249,
},
["Scatto Oscuro di Alleria"] = {
434253,
},
["[DNT] Build the Set - Rock02"] = {
434256,
},
["[DNT] Build the Set - Haystack"] = {
434258,
},
["[DNT] Build the Set - Tree"] = {
434259,
},
["Patto dei San'layn"] = {
434261,
},
["[DNT]Complete Beetle Ranch Tracking Quests"] = {
434262,
},
["Eruzione di Idromele Cinereo"] = {
434264,
},
["Rope Beam [DNT]"] = {
434265,
},
["Cambio Focus"] = {
434266,
},
["Spruzzo Qua Qua"] = {
434268,
434269,
},
["Assalto della Lancia di Faerin"] = {
434277,
},
["10.2.5 HSAnn - HS Table - Stool - Sit at Stool"] = {
434278,
},
["Possesso Miccia"] = {
434279,
450651,
450652,
450653,
},
["Eco del Renilash"] = {
434281,
434299,
},
["Trasformazione Ombrale"] = {
434283,
},
["[DNT]Ping Beetle Aura"] = {
434286,
},
["Lettura Catalogo"] = {
434292,
},
["Assalto di Balista"] = {
434294,
434296,
434364,
434365,
434366,
445458,
},
["Bombardamenti"] = {
434300,
434301,
434319,
434473,
434481,
441661,
442161,
443788,
},
["[DNT]Scarab Lord Energy"] = {
434302,
},
["Ospitalità Orientale"] = {
434303,
},
["[DNT]Scarab Lord Power Bar Color"] = {
434304,
},
["Ragnetto Territoriale"] = {
434311,
440396,
1277788,
},
["[DNT] Actor Dispute Delay 01D"] = {
434328,
},
["[DNT] Actor Dispute Delay 02D"] = {
434329,
},
["[DNT] Ping Guardian"] = {
434337,
441389,
442326,
443587,
445939,
448320,
448945,
471224,
1238268,
1261479,
1268968,
},
["[DNT] 11.0 Z1 - Theater - Build the Set Increment (RPS)"] = {
434338,
},
["Cristallo di Cavafonda"] = {
434339,
},
["[DNT] Currency Reward"] = {
434340,
434341,
},
["Apply Poultice Poison Splash [DNT]"] = {
434349,
},
["Evocazione: Anatre"] = {
434351,
434352,
},
["Legami dei Sureki"] = {
434353,
441584,
441667,
442384,
442449,
442632,
442814,
442863,
},
["[DNT] CTF Turn In Circle Visual"] = {
434368,
},
["[DNT] Horde Capture"] = {
434375,
},
["Barilotto di Idromele Cinereo"] = {
434378,
437172,
},
["Sovrascrittura Gettaombre"] = {
434380,
},
["[DNT] Holographic Emitter Projection"] = {
434389,
},
["Acido Rotolante"] = {
434401,
434406,
434407,
434410,
434441,
439786,
439789,
439790,
439791,
455399,
459648,
},
["Event if Ch3 Q08a/b Both Accepted [DNT]"] = {
434411,
},
["Incursione Risvegliata"] = {
434417,
},
["[DNT] Grave Res Monitor"] = {
434419,
},
["Mietitura Velocizzata"] = {
434421,
},
["Assalto con Gancio"] = {
434437,
468587,
},
["Waterworks Final Lever Activation Credit [DNT]"] = {
434440,
},
["Forma Nascosta"] = {
434448,
},
["Rescue Arathi Villager  [DNT]"] = {
434450,
434472,
},
["Boss Esterno - Strunraan"] = {
434451,
},
["Boss Esterno - Basrikron"] = {
434452,
},
["Piazzamento Cenermiele Appiccicoso"] = {
434453,
},
["Boss Esterno - Bazual"] = {
434455,
},
["Boss Esterno - Liskanoth"] = {
434456,
},
["Boss Esterno - Anziani Zaqali"] = {
434457,
},
["Boss Esterno - Aurostor"] = {
434458,
},
["Coraceronte Infinito"] = {
434462,
},
["Rescue Arathi Villager [DNT]"] = {
434463,
},
["Posizionamento Idromele Cinereo Bollente"] = {
434464,
},
["Piazzamento Polline Esplosivo"] = {
434467,
},
["Sognartiglio Malvagio"] = {
434470,
434477,
},
["[DNT] RP Chat Bubble on Wrathion"] = {
434478,
},
["[DNT] Finale Client Scene - Unit Kill Credit"] = {
434480,
},
["Airship Client Scene"] = {
434483,
434797,
},
["Scene Relative"] = {
434490,
437144,
},
["[DNT] Scene Complete"] = {
434491,
1261257,
},
["Summon Spiders on Infested Worm Death [DNT]"] = {
434494,
},
["Marchio Lunare"] = {
434496,
434497,
434499,
434501,
},
["[DNT] Serving Cinderbrew"] = {
434502,
},
["Idromele a Garganella"] = {
434505,
},
["Pieno di Idromele Cinereo"] = {
434507,
},
["[DNT] Ladder Interact Kill Credit"] = {
434509,
},
["11.0 Z2 - Max Level - CH3 - Waterworks - Water Tornado"] = {
434510,
},
["Defense Credit [DNT]"] = {
434511,
},
["[DNT] Teleport Out Of Scenario"] = {
434513,
434515,
464530,
},
["Meadery Defense [DNT]"] = {
434514,
},
["Preparativi in Pausa"] = {
434517,
},
["Corazzato!"] = {
434522,
},
["Rimozione Difese"] = {
434525,
},
["WAShovelLoop Channel w/ Shovel"] = {
434529,
1251327,
},
["Ambra Solida"] = {
434536,
},
["Ambra Mortale"] = {
434537,
},
["Ambra Rapida"] = {
434538,
},
["Ambra Magistrale"] = {
434539,
},
["Ambra Versatile"] = {
434540,
},
["Smeraldo Mortale"] = {
434541,
},
["Smeraldo Rapido"] = {
434542,
},
["Smeraldo Magistrale"] = {
434543,
},
["Smeraldo Versatile"] = {
434544,
},
["Onice Mortale"] = {
434545,
},
["Onice Rapido"] = {
434546,
},
["Onice Magistrale"] = {
434547,
},
["Onice Versatile"] = {
434548,
},
["Rubino Mortale"] = {
434549,
},
["Rubino Rapido"] = {
434550,
},
["Rubino Magistrale"] = {
434551,
},
["Rubino Versatile"] = {
434552,
},
["Zaffiro Mortale"] = {
434553,
},
["Zaffiro Rapido"] = {
434554,
},
["Zaffiro Magistrale"] = {
434555,
},
["[DNT] 11.0 Z1 - Theater - Award Participation - 3 (RPS)"] = {
434556,
},
["[DNT] RP Chat Bubble on Kalecgos"] = {
434557,
},
["Uovo di Strisciatore"] = {
434558,
},
["Zaffiro Versatile"] = {
434563,
},
["[DNT] Spider Vehicle"] = {
434564,
},
["Adjust Credit [DNT]"] = {
434572,
},
["Spinta Carrello Vuoto"] = {
434575,
},
["Torpore Acido"] = {
434576,
439787,
},
["Reset Credit [DNT]"] = {
434580,
},
["Pozze Minerali"] = {
434581,
448314,
},
["Cancel Defense Scene [DNT]"] = {
434585,
},
["[DNT] Spiderling Summon"] = {
434590,
434591,
434592,
},
["[DNT] RP Chat Bubble on Shaw"] = {
434594,
},
["[DNT] Self Web Spinning"] = {
434596,
},
["Defense Blocker [DNT]"] = {
434597,
},
["Trappole d'Acciaio"] = {
434598,
434642,
434679,
434680,
434681,
434682,
434683,
434684,
449137,
449138,
449181,
449189,
449195,
450579,
1226270,
},
["[DNT] RP Chat Bubble on Emberthal"] = {
434601,
},
["[DNT] Summon Vehicle"] = {
434605,
436212,
},
["Teleport Down [DNT]"] = {
434616,
},
["Piuma di Corvo della Tempesta"] = {
434625,
},
["[DNT] Mask Carved"] = {
434626,
454569,
},
["[DNT] 11.0 Z1 - Theater - Award Participation - 5 (RPS)"] = {
434629,
},
["Attivazione Creazione Area Piattaforma"] = {
434637,
434638,
},
["Event if Ch3 Q02a/b Both Accepted [DNT]"] = {
434641,
435225,
},
["Bagno Minerale"] = {
434646,
434647,
434648,
},
["Bombe degli Arathi"] = {
434653,
434655,
434726,
},
["[DNT] Summon Nerubian"] = {
434658,
},
["Jump to Random Location [DNT]"] = {
434660,
},
["Cosmetic Blue Aura [DNT]"] = {
434663,
},
["View Telescope [DNT]"] = {
434665,
},
["Bomba degli Arathi Scintillante"] = {
434668,
},
["Rilascio Bomba degli Arathi"] = {
434669,
},
["[DNT] Drink Tray"] = {
434685,
},
["Paura dell'Esploratore"] = {
434686,
},
["Coraggio dell'Esploratore"] = {
434687,
},
["Caduta Bevande"] = {
434692,
434694,
470006,
470007,
},
["Favore dei Corvi della Tempesta"] = {
434696,
434708,
434843,
461849,
461868,
465354,
},
["Schiacciamento Brutale"] = {
434697,
434702,
},
["Trasporto Terrigeno"] = {
434699,
434719,
434720,
},
["Colpo Veloce"] = {
434701,
},
["Frollato"] = {
434705,
},
["Cancel Carry Earthen [DNT]"] = {
434716,
},
["Zekvir"] = {
434718,
463425,
464114,
470782,
},
["(DNT) Swirling Debris"] = {
434729,
},
["[DNT] Summon Rock Elementals"] = {
434730,
},
["Feromoni di Azj-Kahet"] = {
434733,
434977,
434978,
434980,
434981,
434982,
434983,
443240,
443248,
443295,
},
["P2 Health Trigger"] = {
434735,
434976,
},
["Bomba di Fuoco Anti-Fungina"] = {
434736,
},
["Omaggio dello Chef"] = {
434743,
434745,
},
["Lancio Sedia"] = {
434756,
434758,
1264263,
1264310,
1264315,
1264320,
},
["[DNT] Summon Elemental Visual"] = {
434759,
},
["[DNT] Aggro Ping"] = {
434760,
434810,
434811,
434812,
},
["TBD Earthen DPS Trinket effect"] = {
434764,
},
["Marchio della Mietitrice"] = {
434765,
436304,
439594,
439843,
442624,
442679,
448473,
},
["TBD Earthen DPS Trinket Spell"] = {
434768,
},
["Discorso Apocalittico"] = {
434769,
434770,
},
["Boccale Cattivo"] = {
434773,
},
["Trascendenza: Spiriti Vincolati"] = {
434774,
},
["Gara Carnivora"] = {
434776,
434778,
434799,
434803,
441155,
449268,
457668,
458129,
458458,
470667,
},
["Air Sand Elemental Channel [DNT]"] = {
434780,
},
["Abbattimento Ragnatela"] = {
434781,
434783,
434785,
442227,
442243,
},
["Polline Esplosivo"] = {
434784,
},
["Ground Credit [DNT]"] = {
434787,
},
["Large Credit [DNT]"] = {
434788,
},
["Play ATU Client Scene"] = {
434789,
434809,
474185,
},
["Flying Credit [DNT]"] = {
434790,
},
["Play ATU ARTC part 2"] = {
434791,
},
["Hoplet"] = {
434792,
},
["Raffica Risonante"] = {
434793,
434796,
439347,
},
["Corda della Lega degli Esploratori"] = {
434794,
443458,
444733,
444734,
444738,
444739,
446021,
459223,
1217163,
1220720,
1220722,
1247736,
},
["[DNT] Cancel Minigame"] = {
434795,
446037,
},
["Contraccolpo dello Spuntone dello Sciame"] = {
434798,
446036,
},
["[DNT] Passenger Ping"] = {
434820,
434823,
},
["Attack Blocker [DNT]"] = {
434825,
},
["Cancel Attack Blocker [DNT]"] = {
434826,
},
["Indottrinamento Infervorato"] = {
434829,
434832,
},
["10.2.5 HSAnn - HS Spell  - Wounded"] = {
434836,
},
["10.2.5 HSAnn - HS Minion  - Transform - Charged Devilsaur"] = {
434840,
},
["[DNT] 11.0 Z1 - Max Level - 01B - Phasing Undo"] = {
434845,
},
["Generic - WAHammer"] = {
434847,
},
["[DNT] 11.0 Z1 - Max Level - 01 - Triage Conversation"] = {
434850,
},
["TBD Earthen Flower"] = {
434852,
},
["[DNT] 11.0 Z1 - Max Level - Triage Conversation Ends"] = {
434853,
},
["[DNT] Void Zone - Teleport - Game - With Fall"] = {
434861,
},
["[DNT] Void Zone - Teleport - Game - With Glide"] = {
434862,
},
["Atterraggio d'Emergenza!"] = {
434863,
},
["[DNT] Fall - Land- Explosion"] = {
434866,
},
["[DNT] 11.0 Z1 - Max Level - Lufsela Cornered"] = {
434870,
},
["[DNT] Void Zone - Ride Squad Leader Vehicle"] = {
434872,
},
["[DNT] Webbed Up Visual"] = {
434873,
},
["[DNT] 11.0 Z1 - Max Level - Lufsela Recruitment Conversation Ends"] = {
434874,
},
["Canale Lavoro con Piccone"] = {
434875,
},
["[DNT] Player Vehicle Aura - Barrel"] = {
434878,
},
["[DNT] Ride Party Leader"] = {
434879,
},
["Bomba Stellare"] = {
434880,
434892,
434894,
434908,
434972,
434975,
435029,
435030,
435031,
435032,
435033,
435034,
1215075,
1215085,
},
["[DNT] Teleport to Party Leader"] = {
434885,
},
["Oggetto di Prova A"] = {
434886,
434891,
},
["Oggetto di Prova B"] = {
434887,
434893,
434895,
434897,
434899,
},
["[DNT] Barrel Glider"] = {
434902,
},
["Tristo Mietitore"] = {
434905,
441733,
443761,
},
["DNT In the game!"] = {
434911,
},
["Cheat to Hunger Phase"] = {
434913,
},
["Cappello Disinfestante"] = {
434916,
},
["Zirix Credit [DNT]"] = {
434917,
},
["Fine di Zirix!"] = {
434918,
},
["Rapido e Doloroso"] = {
434919,
443560,
469169,
},
["Scossa Non Calibrata"] = {
434921,
435516,
},
["Influenza Persistente"] = {
434923,
434926,
},
["Folgorato di Recente"] = {
434925,
},
["Void Swirl Visual [DNT]"] = {
434952,
},
["[DNT] Lufsela Guardian"] = {
434955,
},
["[DNT] Lufsela Guardian Aura"] = {
434956,
},
["[DNT] 11.0 Z1 - Max Level - 01C - Phasing Undo"] = {
434958,
},
["Vette Incrollabili"] = {
434970,
437152,
456303,
},
["P3 Health Trigger"] = {
434984,
434985,
},
["Fiuto per i Tartufi"] = {
434989,
},
["[DNT] 11.0 Z1 - Max Level - 01D - Phasing Undo"] = {
434991,
},
["[DNT] 11.0 Z1 - Max Level - 01 - Phasing Undo"] = {
434992,
},
["[DNT]Generic One-off Heart Visual"] = {
434997,
},
["Bistecche Volanti"] = {
434998,
434999,
435000,
435003,
435004,
},
["Attacco Asfissiante"] = {
435005,
},
["Torrente Letale di Ghiaccio"] = {
435010,
439539,
},
["[DNT] Hold"] = {
435019,
474099,
1216187,
1216857,
1217007,
1217319,
},
["[DNT] Absorb Time"] = {
435026,
},
["Fiala di Olio Essenziale"] = {
435035,
435055,
455009,
},
["Disco Dorato"] = {
435044,
},
["Sfreccianubi dei Mogu"] = {
435082,
},
["Solcacieli"] = {
435084,
},
["Benedizione della Fiamma Sacra"] = {
435088,
435093,
},
["Event if Ch3 Q08a/b Both Completed or ready to hand in [DNT]"] = {
435089,
},
["[DNT] 11.0 Z1 - Max Level - 01 - Fly and Talk Conversation"] = {
435090,
},
["[DNT] 11.0 Z1 - Shraubendre Corkscrew (RPS)"] = {
435092,
},
["(DNT) dont use"] = {
435094,
},
["Macinazione Mattone d'Argilla"] = {
435096,
},
["[DNT] Kill Credit Clay"] = {
435098,
435529,
436300,
},
["Destriero del Vento Scattante"] = {
435103,
},
["Destriero del Vento Boschivo"] = {
435107,
},
["Destriero del Vento della Tempesta Diurna"] = {
435108,
},
["Solcavento Piumato"] = {
435109,
},
["Nessun Proprietario"] = {
435114,
},
["Quilen Marmoreo"] = {
435118,
},
["[DNT]Feral Beetle Dig Visual"] = {
435121,
},
["Gru Cavalcabile Aurea"] = {
435123,
},
["Gru Cavalcabile Lussuosa"] = {
435124,
},
["Gru Cavalcabile Tropicale"] = {
435125,
},
["Gru Cavalcabile Argentea"] = {
435126,
},
["Gru Cavalcabile Rosa"] = {
435127,
},
["Gru Cavalcabile Chiara"] = {
435128,
},
["Condimento dello Chef"] = {
435129,
435130,
435311,
},
["Caprone Cavalcabile Nevoso"] = {
435131,
},
["Mini Caprone Cavalcabile Rosso"] = {
435133,
},
["Delizioso"] = {
435135,
},
["Sferzata Velenosa"] = {
435136,
},
["[DNT] Player In Ulgrax Arena"] = {
435137,
},
["Fuori dalla Macchina - Abbandono"] = {
435140,
},
["Patto dell'Araldo della Morte"] = {
435141,
440476,
443920,
},
["Nella Macchina - Abbandono - Teletrasporto"] = {
435142,
},
["Urlacieli Insanguinato"] = {
435145,
},
["Pterrordattilo Notturno"] = {
435146,
},
["Pterrordattilo di Giada"] = {
435147,
},
["Mastodonte di Cobalto"] = {
435149,
},
["Mastodonte di Vilferro"] = {
435150,
},
["Tigre Cavalcabile Viola degli Shandaren"] = {
435153,
},
["Possesso Mieldifuoco"] = {
435155,
},
["Espulsione di Luce"] = {
435156,
},
["Mushan Calcafiume"] = {
435160,
},
["Mushan Mantopallido"] = {
435161,
},
["[DNT] Bronze Hands"] = {
435170,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Phasing Undo"] = {
435171,
435554,
},
["[DNT] Spark"] = {
435172,
1285712,
},
["[DNT] Growing"] = {
435174,
},
["[DNT] Timerunning Spawn"] = {
435176,
},
["Respinta di Magni"] = {
435178,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Despawn Clones"] = {
435181,
},
["[DNT] Champion of Eternus"] = {
435182,
},
["[DNT] Summon Eternus"] = {
435183,
},
["[DNT]Niffen Researcher"] = {
435184,
},
["Shadow Whirl Visual"] = {
435194,
},
["[DNT] Fall - Land - Explosion - Damage"] = {
435202,
},
["Waterworks - Wax Left Destruction Credit [DNT]"] = {
435207,
},
["[DNT] Unwind Injury - Cover"] = {
435209,
},
["[DNT] Void Zone - Teleport with Facing Script Effect"] = {
435216,
},
["Sloshmuck Wet Impact Dummy"] = {
435220,
},
["Luce Cristallizzata"] = {
435228,
435269,
},
["[DNT] Helm Credit - Dragonkin"] = {
435229,
},
["Blasfemite Consapevole"] = {
435230,
435488,
},
["Evocazione: ZZ-01-47"] = {
435231,
435236,
441581,
441582,
441753,
441754,
},
["Spezzapaura"] = {
435238,
435240,
435242,
},
["Frenesia Marcia"] = {
435239,
},
["Eco Temporale"] = {
435263,
},
["Attivazione Ologramma di Dagran"] = {
435264,
},
["11.0 Z2 - CH3 - Q8 - Dagran Holo Creation"] = {
435266,
},
["Cosmetic Swirl"] = {
435267,
},
["Vento di Freya"] = {
435273,
435773,
},
["Forzatura Lucchetto"] = {
435274,
1254729,
},
["Freccia Brinosa"] = {
435276,
435278,
435287,
435288,
435289,
435290,
435293,
435295,
},
["Carrying Plank [DNT]"] = {
435277,
},
["Carrying Plank B [DNT]"] = {
435281,
},
["Massa Skardyn"] = {
435282,
},
["Shadowvein Power Substation Activation Credit [DNT]"] = {
435284,
},
["Modificatori Difensore"] = {
435285,
1266066,
1266073,
},
["Set: Fardello Scintillante della Giustizia Implacabile"] = {
435299,
},
["Set: Fardello Lunare della Giustizia Implacabile"] = {
435300,
},
["Emissione Tossica"] = {
435301,
},
["Emanazione Tossica (Danni)"] = {
435302,
},
["Kill Credit and Summon"] = {
435303,
},
["Ombre Dilaganti"] = {
435304,
435305,
435307,
435309,
},
["Eternal Flame Corrupted [DNT]"] = {
435306,
},
["Slancio Leggero"] = {
435308,
441804,
453563,
1248158,
},
["Intrappolamento di Viticci"] = {
435310,
},
["Speech Client Scene"] = {
435315,
},
["[DNT] Speech Client Scene - Unit Kill Credit"] = {
435316,
},
["Blasfemite Conclusiva"] = {
435318,
435500,
},
["Blasfemite Elusiva"] = {
435319,
435501,
},
["Sanguinite Persistente"] = {
435320,
435550,
435551,
},
["Sanguinite Cognitiva"] = {
435321,
},
["Sanguinite Determinata"] = {
435322,
},
["Fiala Dorata"] = {
435323,
},
["Tagliagemme Inciso"] = {
435324,
},
["Lenti Decorative"] = {
435325,
},
["Pietra Marmorizzata"] = {
435326,
},
["Prisma Invertito"] = {
435327,
},
["Sabbia di Caverna Setacciata"] = {
435329,
},
["Cristallo di Energia Inquietante"] = {
435330,
},
["Lenti del Focus Elementali"] = {
435331,
461177,
461180,
461185,
461190,
461191,
461192,
461193,
},
["Pietra del Nulla Prismatica"] = {
435332,
435992,
436023,
},
["Luce Stellare Catturata"] = {
435333,
460521,
460527,
460529,
},
["Castone dell'Orefice Magnifico"] = {
435334,
438737,
},
["Prisma d'Ambra Algari"] = {
435337,
},
["Prisma di Smeraldo Algari"] = {
435338,
},
["Prisma di Rubino Algari"] = {
435339,
},
["[DNT] Play Faerin Rallying Speech RTC"] = {
435340,
},
["Semina Seme di Khaz Algar"] = {
435343,
},
["[DNT] Kill Credit Combine Honey + Clay"] = {
435345,
},
["Miscela di Miele e Argilla"] = {
435347,
},
["[DNT] 11.0 Z1 - Max Level - 03A - Totem Backpack (RPS)"] = {
435364,
},
["[DNT] 11.0 Z1 - Max Level - 03A - Remove Totem (RPS)"] = {
435365,
},
["Interazione con Mortaio"] = {
435368,
},
["Prisma d'Onice Algari"] = {
435369,
},
["Prisma di Zaffiro Algari"] = {
435370,
},
["Lenti d'Ingrandimento Radiose"] = {
435371,
},
["Lenti d'Ingrandimento Stravaganti"] = {
435372,
},
["Scheggia dell'Incantatore"] = {
435373,
},
["Cristallo da Incantatore"] = {
435374,
},
["Lente d'Ingrandimento per Destrimani"] = {
435375,
},
["Ispettore di Caratteri del Forgiatore"] = {
435376,
},
["Occhiali nel Narratore"] = {
435377,
},
["Visori dello Scrittore"] = {
435378,
},
["Vera Malleabile"] = {
435379,
},
["Pendente Malleabile"] = {
435380,
},
["Vera del Vincolo"] = {
435382,
},
["Medaglione con Gemma Infranta"] = {
435383,
},
["Anello dell'Artigianato Terrigeno"] = {
435384,
},
["Amuleto dell'Artigianato Terrigeno"] = {
435385,
},
["Anello con Sigillo del Concorrente Algari"] = {
435386,
},
["Amuleto del Concorrente Algari"] = {
435387,
},
["Pietra della Rimembranza"] = {
435389,
435792,
},
["Iride dell'Abbellimento"] = {
435391,
435608,
},
["Blasfemite Cubica"] = {
435392,
438874,
},
["Notte Senzastelle"] = {
435405,
435411,
435413,
435414,
435415,
436705,
438113,
440709,
},
["Detonazione del Minafungo"] = {
435409,
},
["Afferrare il Nemico"] = {
435412,
},
["Pressione in Aumento..."] = {
435416,
},
["Ulteriore Aumento..."] = {
435421,
},
["Selezione Blu"] = {
435422,
},
["Fuse Warning [DNT]"] = {
435424,
},
["[DNT] Override Honey In Hands"] = {
435429,
},
["[TCC]"] = {
435433,
},
["Cambiamenti ai Cristalli"] = {
435434,
},
["[DNT] 11.0 Z1 - Max Level - 04B - Pilgrim Saved (RPS)"] = {
435435,
},
["Battery Ping [DNT]"] = {
435436,
435497,
435498,
},
["Apparizione Morte Apparente (Coperto di Insetti)"] = {
435438,
},
["Battery Visible [DNT]"] = {
435441,
},
["Micopsicosi"] = {
435453,
},
["Rilascio Mieldifuoco"] = {
435456,
},
["Barile di Idromele Cinereo"] = {
435458,
},
["Primo Ufficiale di Qualità"] = {
435460,
1257559,
},
["(DNT) Cancel Aura - Cinderbrew Keg"] = {
435464,
},
["Trappola Abissale"] = {
435475,
440771,
441228,
441229,
},
["Flauto dell'Amico Fungino"] = {
435479,
},
["(DNT) Nerubian Burrow Explosion"] = {
435480,
},
["Nodo Inanellato di Seta"] = {
435482,
439897,
},
["[DNT] Area Target Aura"] = {
435483,
},
["Bomba di Ferrofuso"] = {
435485,
435499,
},
["Regicidio"] = {
435486,
435534,
436596,
436606,
436663,
436664,
436665,
436666,
436671,
436677,
436787,
440676,
},
["Siero del Piacere Illimitato"] = {
435487,
438592,
},
["Fischietto di Huberta"] = {
435490,
},
["Mistura: Bacio della Morte"] = {
435493,
440235,
},
["In Bocca al Lupo!"] = {
435494,
436686,
},
["Cintura di Fiale"] = {
435496,
},
["Coltello Rituale Vincolaombra"] = {
435502,
440389,
},
["Bottiglia di Idromele Cinereo"] = {
435504,
435505,
451970,
},
["Apply Override Button (DNT)"] = {
435507,
},
["[DNT] NPC Credit"] = {
435508,
},
["Exclamation>Talk [DNT]"] = {
435517,
},
["Conversation Aura: Talk/Laugh/Exclaim [DNT]"] = {
435518,
},
["Canalizzazione: Cucina (Padella degli Arathi)"] = {
435519,
},
["Random Picker [DNT]"] = {
435521,
465280,
},
["Applicazione Unguento al Miele"] = {
435528,
},
["[DNT] 11.0 Z1 - Max Level - 03 Phasing"] = {
435553,
},
["[DNT] 11.0 Z1 - Max Level - 03A - Undo All (RPS)"] = {
435555,
},
["Visualizzazione Zona d'Atterraggio al Lago Spaccato"] = {
435559,
},
["Amore Ovunque!"] = {
435560,
435566,
435567,
439517,
452705,
},
["[DNT] Kill Credit Throw Honey"] = {
435561,
},
["Morso Mandibolare"] = {
435568,
},
["Set: 5.0 - CLOTH_DUNGEONCLOTH_C_06 - Originale"] = {
435574,
},
["Set: 5.0 - CLOTH_DUNGEONCLOTH_C_06 - Viola"] = {
435575,
},
["Set: 5.0 - CLOTH_DUNGEONCLOTH_C_06 - Rosso"] = {
435576,
},
["Set: 5.0 - CLOTH_PANDA_B_01 - Blu"] = {
435577,
},
["Set: 5.0 - CLOTH_PANDA_B_01 - Verde"] = {
435578,
},
["Set: 5.0 - CLOTH_PANDA_B_01 - Rosso"] = {
435580,
},
["Set: 5.0 - CLOTH_PANDA_B_02 - Blu"] = {
435581,
},
["Set: 5.0 - CLOTH_PANDA_B_02 - Originale"] = {
435582,
},
["Set: 5.0 - CLOTH_PANDA_B_02 - Bianco"] = {
435587,
},
["[DNT] Cinderbrew Bomb"] = {
435588,
},
["Set: 5.0 - CLOTH_RAIDMAGE_L_01 - Verde"] = {
435589,
},
["Set: 5.0 - CLOTH_RAIDMAGE_L_01 - Viola"] = {
435590,
},
["Set: 5.0 - CLOTH_RAIDMAGE_L_01 - Rosso"] = {
435591,
},
["Set: 5.0 - CLOTH_RAIDMAGE_M_01 - Blu"] = {
435592,
},
["Set: 5.0 - CLOTH_RAIDMAGE_M_01 - Verde"] = {
435593,
},
["Set: 5.0 - CLOTH_RAIDMAGE_M_01 - Rosso"] = {
435594,
},
["Set: 5.0 - CLOTH_RAIDMAGE_N_01 - Blu"] = {
435595,
},
["Set: 5.0 - CLOTH_RAIDMAGE_N_01 - Originale"] = {
435596,
},
["Set: 5.0 - CLOTH_RAIDMAGE_N_01 - Viola"] = {
435597,
},
["Set: 5.0 - CLOTH_RAIDPRIEST_L_01 - Verde"] = {
435598,
},
["Set: 5.0 - CLOTH_RAIDPRIEST_L_01 - Rosso"] = {
435599,
},
["Set: 5.0 - CLOTH_RAIDPRIEST_L_01 - Beige"] = {
435600,
},
["Set: 5.0 - CLOTH_RAIDPRIEST_M_01 - Blu"] = {
435601,
},
["Set: 5.0 - CLOTH_RAIDPRIEST_M_01 - Scuro"] = {
435602,
},
["Set: 5.0 - CLOTH_RAIDPRIEST_M_01 - Originale"] = {
435603,
},
["Set: 5.0 - CLOTH_RAIDPRIEST_N_01 - Disciplina"] = {
435604,
},
["Set: 5.0 - CLOTH_RAIDPRIEST_N_01 - Ombra"] = {
435605,
},
["Set: 5.0 - CLOTH_RAIDPRIEST_N_01 - Sacro"] = {
435606,
},
["Set: 5.0 - CLOTH_RAIDWARLOCK_L_01 - Verde"] = {
435612,
},
["Set: 5.0 - CLOTH_RAIDWARLOCK_L_01 - Viola"] = {
435613,
},
["Set: 5.0 - CLOTH_RAIDWARLOCK_L_01 - Rosso"] = {
435614,
},
["Set: 5.0 - CLOTH_RAIDWARLOCK_M_01 - Marrone"] = {
435616,
},
["Set: 5.0 - CLOTH_RAIDWARLOCK_M_01 - Viola"] = {
435617,
},
["Set: 5.0 - CLOTH_RAIDWARLOCK_M_01 - Grigio"] = {
435618,
},
["Set: 5.0 - CLOTH_RAIDWARLOCK_N_01 - Oro"] = {
435619,
},
["Set: 5.0 - CLOTH_RAIDWARLOCK_N_01 - Rosso"] = {
435621,
},
["Che Pioggia Sia!"] = {
435622,
436958,
442482,
442483,
442484,
},
["Set: 5.0 - CLOTH_RAIDWARLOCK_N_01 - Blu"] = {
435623,
},
["Set: 5.0 - CLOTH_REPUTATION_C_01 - Nero"] = {
435624,
},
["Set: 5.0 - CLOTH_REPUTATION_C_01 - Blu"] = {
435625,
},
["Set: 5.0 - CLOTH_REPUTATION_C_01 - Giallo"] = {
435626,
},
["Set: 5.0 - CLOTH_OMBRAPAN_A_01 - Scuro"] = {
435627,
},
["Set: 5.0 - CLOTH_OMBRAPAN_A_01 - Originale"] = {
435628,
},
["Set: 5.0 - LEATHER_DUNGEONLEATHER_C_06 - Nero"] = {
435629,
},
["Set: 5.0 - LEATHER_DUNGEONLEATHER_C_06 - Originale"] = {
435630,
},
["Set: 5.0 - LEATHER_DUNGEONLEATHER_C_06 - Rosso"] = {
435631,
},
["Set: 5.0 - LEATHER_DUNGEONLEATHER_C_06 - Giallo"] = {
435632,
},
["Costrizione Fungina"] = {
435633,
},
["Set: 5.0 - LEATHER_PANDA_B_01 - Scuro"] = {
435634,
},
["Set: 5.0 - LEATHER_PANDA_B_01 - Chiaro"] = {
435635,
},
["Set: 5.0 - LEATHER_PANDA_B_01 - Originale"] = {
435636,
},
["Set: 5.0 - LEATHER_PANDA_B_01 - Rosso"] = {
435637,
},
["[DNT] Blow Up!"] = {
435639,
},
["[DNT] Shoot Bomb"] = {
435640,
},
["Set: 5.0 - LEATHER_PANDA_B_02 - Nero"] = {
435641,
},
["Set: 5.0 - LEATHER_PANDA_B_02 - Marrone"] = {
435642,
},
["Set: 5.0 - LEATHER_PANDA_B_02 - Cremisi"] = {
435643,
},
["Set: 5.0 - LEATHER_PANDA_B_02 - Indaco"] = {
435644,
},
["Set: 5.0 - LEATHER_PANPROG_B_01 - Blu (No testa/spalle)"] = {
435645,
},
["Set: 5.0 - LEATHER_PANPROG_B_01 - Rosso (No testa/spalle)"] = {
435646,
},
["Set: 5.0 - LEATHER_PANPROG_B_01 - Bianco (No testa/spalle)"] = {
435647,
},
["Set: 5.0 - LEATHER_REPUTATION_C_01 - Blu"] = {
435648,
},
["Set: 5.0 - LEATHER_REPUTATION_C_01 - Marrone"] = {
435650,
},
["Set: 5.0 - LEATHER_REPUTATION_C_01 - Rosso"] = {
435652,
},
["Set: 5.0 - LEATHER_RAIDDRUID_L_01 - Aqua"] = {
435653,
},
["Set: 5.0 - LEATHER_RAIDDRUID_L_01 - Giallo"] = {
435654,
},
["Set: 5.0 - LEATHER_RAIDDRUID_L_01 - Rosso"] = {
435656,
},
["Set: 5.0 - LEATHER_RAIDDRUID_M_01 - Verde"] = {
435658,
},
["Set: 5.0 - LEATHER_RAIDDRUID_M_01 - Rosso"] = {
435659,
},
["Set: 5.0 - LEATHER_RAIDDRUID_M_01 - Blu"] = {
435660,
},
["Esplosione Cinerea!"] = {
435661,
435788,
435797,
435804,
436900,
},
["Set: 5.0 - LEATHER_RAIDDRUID_N_01 - Scuro"] = {
435662,
},
["Set: 5.0 - LEATHER_RAIDDRUID_N_01 - Originale"] = {
435663,
},
["Set: 5.0 - LEATHER_RAIDDRUID_N_01 - Chiaro"] = {
435664,
},
["Set: 5.0 - LEATHER_RAIDMONK_L_01 - Bianco"] = {
435665,
},
["Set: 5.0 - LEATHER_RAIDMONK_L_01 - Marrone"] = {
435666,
},
["Set: 5.0 - LEATHER_RAIDMONK_L_01 - Nero"] = {
435667,
},
["Set: 5.0 - LEATHER_RAIDMONK_M_01 - Giallo"] = {
435668,
},
["Set: 5.0 - LEATHER_RAIDMONK_M_01 - Nero"] = {
435669,
},
["Set: 5.0 - LEATHER_RAIDMONK_M_01 - Rosso"] = {
435670,
},
["Set: 5.0 - LEATHER_RAIDMONK_N_01 - Blu"] = {
435671,
},
["Set: 5.0 - LEATHER_RAIDMONK_N_01 - Originale"] = {
435672,
},
["Set: 5.0 - LEATHER_RAIDMONK_N_01 - Rosso"] = {
435673,
},
["Set: 5.0 - LEATHER_RAIDROGUE_L_01 - Blu"] = {
435674,
},
["Set: 5.0 - LEATHER_RAIDROGUE_L_01 - Nero"] = {
435675,
},
["Set: 5.0 - LEATHER_RAIDROGUE_L_01 - Bianco"] = {
435676,
},
["Set: 5.0 - LEATHER_RAIDROGUE_M_01 - Originale"] = {
435677,
},
["Set: 5.0 - LEATHER_RAIDROGUE_M_01 - Ombra"] = {
435678,
},
["Set: 5.0 - LEATHER_RAIDROGUE_M_01 - Bianco"] = {
435679,
},
["Set: 5.0 - LEATHER_RAIDROGUE_N_01 - Verde"] = {
435680,
},
["Set: 5.0 - LEATHER_RAIDROGUE_N_01 - Blu"] = {
435681,
},
["Set: 5.0 - LEATHER_RAIDROGUE_N_01 - Rosso"] = {
435682,
},
["Set: 5.0 - MAIL_DUNGEONMAIL_C_06 - Nero"] = {
435683,
},
["Set: 5.0 - MAIL_DUNGEONMAIL_C_06 - Oro"] = {
435684,
},
["Set: 5.0 - MAIL_DUNGEONMAIL_C_06 - Giada"] = {
435685,
},
["Set: 5.0 - MAIL_KORKRONSHAMAN_D_01 - Freddo"] = {
435686,
},
["Set: 5.0 - MAIL_KORKRONSHAMAN_D_01 - Caldo"] = {
435687,
},
["Set: 5.0 - MAIL_KORKRONSHAMAN_D_01 - Giallo"] = {
435688,
},
["Set: 5.0 - MAIL_PANDA_B_01 - Nero"] = {
435689,
},
["Set: 5.0 - MAIL_PANDA_B_01 - Oro"] = {
435690,
},
["Set: 5.0 - MAIL_PANDA_B_01 - Verde"] = {
435691,
},
["Set: 5.0 - MAIL_PANDA_B_01 - Bianco"] = {
435692,
},
["Set: 5.0 - MAIL_PANDA_B_02 - Blu"] = {
435693,
},
["Set: 5.0 - MAIL_PANDA_B_02 - Viola"] = {
435694,
},
["Set: 5.0 - MAIL_PANDA_B_02 - Rosso"] = {
435695,
},
["Set: 5.0 - MAIL_PANPROG_B_01 - Verde (No testa/spalle)"] = {
435696,
},
["Set: 5.0 - MAIL_PANPROG_B_01 - Rosso (No testa/spalle)"] = {
435697,
},
["Set: 5.0 - MAIL_PANPROG_B_01 - Giallo (No testa/spalle)"] = {
435698,
},
["Set: 5.0 - MAIL_REPUTATION_C_01 - Blu"] = {
435699,
},
["Set: 5.0 - MAIL_REPUTATION_C_01 - Marrone"] = {
435700,
},
["Set: 5.0 - MAIL_REPUTATION_C_01 - Rosso"] = {
435701,
},
["Set: 5.0 - MAIL_REPUTATION_C_01 - Giallo"] = {
435702,
},
["Set: 5.0 - MAIL_RAIDHUNTER_L_01 - Originale"] = {
435703,
},
["Set: 5.0 - MAIL_RAIDHUNTER_L_01 - Nero"] = {
435704,
},
["Set: 5.0 - MAIL_RAIDHUNTER_L_01 - Rosso"] = {
435705,
},
["Set: 5.0 - MAIL_RAIDHUNTER_M_01 - Rosso"] = {
435706,
},
["Set: 5.0 - MAIL_RAIDHUNTER_M_01 - Verde"] = {
435707,
},
["Set: 5.0 - MAIL_RAIDHUNTER_M_01 - Blu"] = {
435708,
},
["Set: 5.0 - MAIL_RAIDHUNTER_N_01 - Grigio"] = {
435709,
},
["Set: 5.0 - MAIL_RAIDHUNTER_N_01 - Nero"] = {
435710,
},
["Set: 5.0 - MAIL_RAIDHUNTER_N_01 - Rosso"] = {
435711,
},
["Set: 5.0 - MAIL_RAIDSHAMAN_L_01 - Verde"] = {
435712,
},
["Set: 5.0 - MAIL_RAIDSHAMAN_L_01 - Nero"] = {
435713,
},
["Set: 5.0 - MAIL_RAIDSHAMAN_L_01 - Rosso"] = {
435714,
},
["Set: 5.0 - MAIL_RAIDSHAMAN_M_01 - Rosso"] = {
435715,
},
["Set: 5.0 - MAIL_RAIDSHAMAN_M_01 - Nero"] = {
435717,
},
["Set: 5.0 - MAIL_RAIDSHAMAN_M_01 - Bronzo"] = {
435719,
},
["Set: 5.0 - MAIL_RAIDSHAMAN_N_01 - Verde"] = {
435720,
},
["Set: 5.0 - MAIL_RAIDSHAMAN_N_01 - Blu"] = {
435721,
},
["Set: 5.0 - MAIL_RAIDSHAMAN_N_01 - Arancione"] = {
435722,
},
["Set: 5.0 - PLATE_DUNGEONPLATE_C_07 - Scuro"] = {
435723,
},
["Set: 5.0 - PLATE_DUNGEONPLATE_C_07 - Chiaro"] = {
435724,
},
["Set: 5.0 - PLATE_DUNGEONPLATE_C_07 - Originale"] = {
435725,
},
["Set: 5.0 - PLATE_PANDA_B_01 - Blu"] = {
435726,
},
["Set: 5.0 - PLATE_PANDA_B_01 - Oro"] = {
435727,
},
["Set: 5.0 - PLATE_PANDA_B_01 - Argento"] = {
435728,
},
["Set: 5.0 - PLATE_PANDA_B_02 - Verde"] = {
435730,
},
["Set: 5.0 - PLATE_PANDA_B_02 - Viola"] = {
435732,
},
["Set: 5.0 - PLATE_PANDA_B_02 - Rosso"] = {
435734,
},
["Set: 5.0 - PLATE_PANDA_B_02 - Giallo"] = {
435735,
},
["Set: 5.0 - PLATE_REPUTATION_C_01 - Nero"] = {
435736,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Phasing Undo"] = {
435738,
},
["Set: 5.0 - PLATE_REPUTATION_C_01 - Blu"] = {
435739,
},
["Set: 5.0 - PLATE_REPUTATION_C_01 - Verde"] = {
435740,
},
["Set: 5.0 - PLATE_REPUTATION_C_01 - Rosso"] = {
435741,
},
["Set: 5.0 - ROBE_PANDA_A_02 - Marrone"] = {
435743,
},
["Set: 5.0 - ROBE_PANDA_A_02 - Verde"] = {
435744,
},
["Set: 5.0 - ROBE_PANDA_A_02 - Rosso"] = {
435745,
},
["Set: 5.0 - ROBE_PANDA_A_02 - Giallo"] = {
435746,
},
["Set: 5.0 - ROBE_PANPROG_B_01 - Blu"] = {
435747,
},
["Set: 5.0 - ROBE_PANPROG_B_01 - Verde"] = {
435748,
},
["Set: 5.0 - ROBE_PANPROG_B_01 - Bianco"] = {
435749,
},
["Set: 5.0 - PLATE_RAIDDEATHKNIGHT_L_01 - Blu"] = {
435750,
},
["Set: 5.0 - PLATE_RAIDDEATHKNIGHT_L_01 - Originale"] = {
435751,
},
["Set: 5.0 - PLATE_RAIDDEATHKNIGHT_L_01 - Rosso"] = {
435752,
},
["Set: 5.0 - PLATE_RAIDDEATHKNIGHT_M_01 - Verde"] = {
435753,
},
["Set: 5.0 - PLATE_RAIDDEATHKNIGHT_M_01 - Rosso"] = {
435754,
},
["Set: 5.0 - PLATE_RAIDDEATHKNIGHT_M_01 - Blu"] = {
435755,
},
["Set: 5.0 - PLATE_RAIDDEATHKNIGHT_N_01 - Verde"] = {
435756,
},
["Set: 5.0 - PLATE_RAIDDEATHKNIGHT_N_01 - Blu"] = {
435759,
},
["Set: 5.0 - PLATE_RAIDDEATHKNIGHT_N_01 - Rosso"] = {
435760,
},
["Canalizzazione Mieldifiamme"] = {
435765,
},
["Set: 5.0 - PLATE_RAIDPALADIN_L_01 - Rosso"] = {
435766,
},
["Set: 5.0 - PLATE_RAIDPALADIN_L_01 - Nero"] = {
435767,
},
["Set: 5.0 - PLATE_RAIDPALADIN_L_01 - Bianco"] = {
435768,
},
["Set: 5.0 - PLATE_RAIDPALADIN_M_01 - Bianco"] = {
435769,
},
["Set: 5.0 - PLATE_RAIDPALADIN_M_01 - Oro"] = {
435770,
},
["Set: 5.0 - PLATE_RAIDPALADIN_M_01 - Argento"] = {
435771,
},
["Set: 5.0 - PLATE_RAIDPALADIN_N_01 - Blu"] = {
435772,
},
["Set: 5.0 - PLATE_RAIDPALADIN_N_01 - Originale"] = {
435774,
},
["Set: 5.0 - PLATE_RAIDPALADIN_N_01 - Scuro"] = {
435775,
},
["Set: 5.0 - PLATE_RAIDWARRIOR_L_01 - Oro"] = {
435776,
},
["Set: 5.0 - PLATE_RAIDWARRIOR_L_01 - Nero"] = {
435777,
},
["Set: 5.0 - PLATE_RAIDWARRIOR_L_01 - Rosso"] = {
435778,
},
["Set: 5.0 - PLATE_RAIDWARRIOR_L_01 - Argento"] = {
435779,
},
["Set: 5.0 - PLATE_RAIDWARRIOR_M_01 - Oro"] = {
435780,
},
["Set: 5.0 - PLATE_RAIDWARRIOR_M_01 - Argento"] = {
435781,
},
["Set: 5.0 - PLATE_RAIDWARRIOR_M_01 - Scuro"] = {
435782,
},
["Set: 5.0 - PLATE_RAIDWARRIOR_N_01 - Viola"] = {
435783,
},
["Set: 5.0 - PLATE_RAIDWARRIOR_N_01 - Rosso"] = {
435784,
},
["Set: 5.0 - PLATE_RAIDWARRIOR_N_01 - Marrone"] = {
435785,
},
["Goccia di Mieldifiamme"] = {
435786,
},
["Conversazione - Braccio Parte 1"] = {
435787,
},
["Cenere sulle Ferite"] = {
435789,
},
["Conversazione - Braccio Parte 2"] = {
435790,
},
["Scarica Appiccicosa"] = {
435793,
439792,
439793,
},
["Conversazione in Corso"] = {
435795,
},
["Rimozione Aura Conversazione in Corso"] = {
435796,
},
["Rimozione Tutte le Conversazioni e le Aure"] = {
435798,
},
["Bombardamento di Sacrofuoco"] = {
435799,
},
["Conversazione - Braccio Parte 3"] = {
435805,
},
["Improvvisato"] = {
435807,
},
["Copertura - Braccio Parte 3"] = {
435808,
},
["Copertura - Braccio Parte 2"] = {
435809,
},
["Copertura - Braccio Parte 1"] = {
435810,
},
["Micofiore"] = {
435811,
},
["Micofiore Lussureggiante"] = {
435812,
},
["Copertura - Famiglia di Faerin"] = {
435814,
},
["Conversazione - Famiglia di Faerin"] = {
435815,
},
["Distruzione Evento"] = {
435817,
},
["Gocciaricca"] = {
435821,
},
["Orbinide"] = {
435822,
},
["Bocciolo della Benedizione"] = {
435823,
},
["Conversazione - Impero di Faerin"] = {
435824,
},
["Copertura - Impero di Faerin"] = {
435825,
},
["Lancia di Arathor"] = {
435826,
},
["Gocciaricca Lussureggiante"] = {
435829,
},
["Orbinide Lussureggiante"] = {
435830,
},
["Bocciolo della Benedizione Lussureggiante"] = {
435834,
},
["Lancia di Arathor Lussureggiante"] = {
435836,
},
["Micofiore Cristallizzato"] = {
435838,
},
["Micofiore Alterato"] = {
435840,
},
["Micofiore Irradiato"] = {
435843,
},
["Conversazione - Giochi da Tavolo di Anduin"] = {
435845,
},
["Copertura - Giochi da Tavolo di Anduin"] = {
435846,
},
["Micofiore Infuso di Spore"] = {
435850,
},
["Micofiore Mimetizzato"] = {
435851,
},
["Conversazione - Giochi da Tavolo di Anduin Parte 2"] = {
435852,
},
["Copertura - Giochi da Tavolo di Anduin Parte 2"] = {
435853,
},
["Conversazione - Giochi da Tavolo di Anduin Parte 3"] = {
435855,
},
["Copertura - Giochi da Tavolo di Anduin Parte 3"] = {
435856,
},
["Gocciaricca Cristallizzata"] = {
435857,
},
["Gocciaricca Alterata"] = {
435858,
},
["Gocciaricca Irradiata"] = {
435859,
},
["Gocciaricca Mimetizzata"] = {
435860,
},
["Gocciaricca Infusa di Spore"] = {
435861,
},
["Orbinide Cristallizzato"] = {
435862,
},
["Orbinide Alterato"] = {
435864,
},
["Orbinide Irradiato"] = {
435865,
},
["Orbinide Mimetizzato"] = {
435866,
},
["Orbinide Infuso di Spore"] = {
435867,
},
["Bocciolo della Benedizione Cristallizzato"] = {
435870,
},
["Bocciolo della Benedizione Irradiato"] = {
435871,
},
["Bocciolo della Benedizione Mimetizzato"] = {
435872,
},
["Bocciolo della Benedizione Infuso di Spore"] = {
435873,
},
["Conversazione - Anduin Roccavento"] = {
435875,
},
["Copertura - Anduin Roccavento"] = {
435876,
},
["Lancia di Arathor Cristallizzata"] = {
435877,
},
["Lancia di Arathor Irradiata"] = {
435878,
},
["Lancia di Arathor Mimetizzata"] = {
435879,
},
["Lancia di Arathor Infusa di Spore"] = {
435880,
},
["Candela al Caffè"] = {
435882,
435885,
435889,
},
["Conversazione - Anduin Irathion"] = {
435887,
},
["Copertura - Anduin Irathion"] = {
435888,
},
["Tempo Depredato"] = {
435987,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Thrall CDI Swap (RPS)"] = {
435988,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Olbarig CDI Swap (RPS)"] = {
435989,
},
["Parasitic Infestation Jump Dummy"] = {
435990,
},
["Mozzo Salmastro"] = {
436005,
},
["[DNT] Purchase Buckle"] = {
436007,
},
["[DNT] Conversation Begin"] = {
436010,
},
["Santo Cielo!"] = {
436012,
},
["[DNT] Conversation Finish"] = {
436015,
},
["[DNT] PvP Pit Recovery Stun Aura"] = {
436016,
},
["Lotta per la Luce"] = {
436019,
448612,
457033,
457040,
457332,
},
["[DNT] Anvil Spark"] = {
436021,
436022,
},
["Catene del Cacciatore"] = {
436029,
436031,
436049,
436052,
436062,
436173,
436174,
436211,
436213,
436215,
436223,
436224,
436229,
436231,
436232,
436233,
436234,
436240,
436241,
436242,
436243,
436244,
443253,
443778,
443780,
443782,
443789,
},
["Evocazione: Miniatura da Gioco 0"] = {
436034,
},
["Esploratore Guidavia - Aura Apparizione"] = {
436038,
},
["Evocazione: Miniatura Nemica 1"] = {
436040,
457035,
457335,
},
["Pubblicità del \"Cappello Disinfestante\""] = {
436045,
},
["Esplosione Divina"] = {
436051,
448427,
},
["[DNT] Keg Leg Pose"] = {
436055,
},
["Arcane Debuff [DNT]"] = {
436058,
},
["Avanzata del Cacciatore"] = {
436061,
436063,
436144,
436225,
436226,
436227,
436235,
436236,
436237,
436245,
436247,
436248,
},
["TalkNoSheathe>TalkNoSheathe [DNT]"] = {
436066,
},
["Conversation Aura: TalkNoSheathe/Exclamation [DNT]"] = {
436067,
},
["[DNT] Salty Sima Pose"] = {
436071,
},
["Apparizione Freccia di Balista"] = {
436077,
440713,
},
["[DNT] Pincushion Pose"] = {
436079,
},
["Vincolamento Vera del Vincolo"] = {
436085,
436088,
},
["Guardiano di Fiammarc"] = {
436086,
436092,
},
["[DNT] Jib Pirate Pose"] = {
436087,
},
["Vera del Vincolo Vincolata"] = {
436089,
},
["Rimozione della Vera del Vincolo"] = {
436090,
},
["[DNT] Gretchen Pose"] = {
436093,
},
["Abbandono Miniatura da Gioco"] = {
436095,
448594,
448767,
},
["Fuoco Sacro Posizionato"] = {
436099,
},
["Holding Healthstone [DNT]"] = {
436101,
},
["Fel Cosmetic [DNT]"] = {
436102,
},
["Burrow Spawn [DNT]"] = {
436105,
463265,
},
["Base di Sabbia"] = {
436107,
},
["Generic Beam [DNT]"] = {
436109,
1282569,
},
["Raggio dell'Acqua Effervescente"] = {
436110,
},
["Sandstorm Beam [DNT]"] = {
436111,
461619,
},
["[DNT] Cosmetic Lightning Beam"] = {
436113,
},
["Squarcio della Causalità"] = {
436117,
},
["Frammentazione Inspiegabile"] = {
436118,
436121,
436122,
436125,
436839,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Thrall Rename (RPS)"] = {
436119,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Olbarig Rename (RPS)"] = {
436120,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Thrall Axe Swap (RPS)"] = {
436123,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Olbarig Hammer Swap (RPS)"] = {
436126,
},
["Bengala Fumogeno"] = {
436127,
},
["Epurazione delle Ombre"] = {
436130,
1218018,
1218019,
},
["Dono del Vincolo"] = {
436132,
436159,
},
["Piccone Spaccaterra"] = {
436133,
436134,
436151,
},
["Raccolta del Potere"] = {
436138,
1228500,
1228531,
1241141,
1241168,
},
["Arcane Missile [DNT]"] = {
436140,
},
["Corrente Tellurica"] = {
436148,
},
["Vigore di Thorim"] = {
436152,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Weapon Swaps (RPS)"] = {
436154,
},
["Azioni Nemiche"] = {
436155,
457070,
457391,
},
["Sciarade..."] = {
436160,
},
["Dardi Tempestosi"] = {
436162,
},
["Jaina Teleport [DNT]"] = {
436163,
449029,
},
["Screen Shake [DNT]"] = {
436169,
},
["Trivellatore di Gallerie"] = {
436170,
436171,
473948,
},
["Ricoperto di Feromoni Aggressivi"] = {
436175,
441623,
},
["Fiala di Feromoni Aggressivi"] = {
436176,
441670,
455949,
456629,
},
["[DNT] Barrel Glider - Gravity Force"] = {
436184,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Post RTC (RPS)"] = {
436185,
},
["Very Dead [DNT]"] = {
436187,
},
["Attacco Terrestre del Colosso"] = {
436188,
},
["[DNT] Trigger RTC"] = {
436196,
},
["[DNT] RP Spawn Trigger"] = {
436199,
},
["Schiacciamento Feroce"] = {
436205,
436246,
459229,
459230,
},
["[DNT] Spawn Jump"] = {
436206,
439065,
1217329,
1217363,
},
["[DNT] Vehicle Anim"] = {
436210,
},
["Vehicle Power Bar [DNT]"] = {
436218,
436221,
436259,
},
["Coda di Lancio: Egida di Forgiardente"] = {
436219,
},
["Cambio Miniatura"] = {
436222,
},
["[DNT[ Vomit"] = {
436253,
},
["Sgombro Tossico"] = {
436254,
436298,
436307,
436308,
436309,
436310,
436311,
436312,
443991,
443994,
443996,
443997,
},
["Barlume del Renilash"] = {
436260,
436262,
436264,
},
["Ragnatele Predatorie"] = {
436261,
439502,
441451,
441452,
},
["Sputo Colloso"] = {
436263,
439459,
439498,
439504,
441575,
},
["Fuocoscuro"] = {
436265,
436267,
436269,
},
["Hai Perso?"] = {
436268,
448539,
458005,
},
["Spruzzo del Gigante di Montagna"] = {
436273,
},
["Risveglio Roboante"] = {
436275,
},
["Transform: Visage -> Dragon (Eternus, Infinite) [DNT]"] = {
436290,
},
["[DNT] Infinite Breath"] = {
436291,
},
["Eco Infinita"] = {
436292,
},
["Tensione dell'Acqua"] = {
436294,
},
["[DNT] Kobold Carry"] = {
436296,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Summoning Conversation Triggers (RPS)"] = {
436297,
},
["[DNT] Alt Skip - Teleport"] = {
436299,
},
["Applicazione Unguento Elementale"] = {
436302,
436845,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Remove Summoning Conversation Triggers (RPS)"] = {
436303,
},
["Potenziamento di Luce"] = {
436305,
455669,
},
["Stivali Leggeri"] = {
436313,
436317,
436318,
},
["Carica della Luce"] = {
436314,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Rook Ritual Approach Convo (RPS)"] = {
436315,
},
["Contusione Leggera"] = {
436316,
},
["Riapplicazione Potenziamento di Luce"] = {
436319,
},
["[DNT] Da'kash Idle Pose"] = {
436320,
},
["[DNT] Time Anomaly"] = {
436328,
},
["[DNT]Summon"] = {
436331,
1246967,
1259095,
1280325,
},
["[DNT] Trigger RP"] = {
436337,
},
["Iperproduttività"] = {
436339,
},
["Struttura Forgiata dai Titani"] = {
436340,
},
["Ingestione di Minerali"] = {
436341,
460840,
},
["Impeto di Azerite"] = {
436344,
451897,
451903,
451940,
452128,
},
["Kill Credit - XSmall [DNT]"] = {
436350,
},
["Gemma del Ricordo Dimenticato da Tempo"] = {
436352,
},
["Testimonianza degli Ultimi Momenti"] = {
436354,
},
["Spaccatura Terrestre"] = {
436356,
},
["Memory Gem Visual"] = {
436357,
},
["Segnale Trapporussola"] = {
436361,
},
["[DNT]Summon Bloodfeasters"] = {
436362,
},
["[DNT] Void Zone Tutorial Proc Aura"] = {
436363,
},
["Presenza Mascherata"] = {
436366,
},
["[DNT] Void Zone Tutorial - Use Item Kill Credit"] = {
436369,
},
["[DNT] Abandon Q6"] = {
436384,
},
["[DNT] 11.0 Z1 - Max Level - 06A - Trigger Sparring (RPS)"] = {
436388,
},
["[DNT] Void Zone Tutorial Complete"] = {
436389,
},
["[DNT] Alliance Movie + Port"] = {
436396,
},
["[DNT] 11.0 Z1 - Max Level - 07A - Trainee Rename (RPS)"] = {
436397,
},
["ARGH!"] = {
436401,
},
["[DNT] Detection Aura"] = {
436402,
458897,
},
["[DNT] Summon Ghost"] = {
436406,
442544,
},
["Summon Spiders on Egg Trap [DNT]"] = {
436407,
},
["[DNT] Ghost Spawn Spell"] = {
436409,
},
["[DNT] 11.0 Z1 - Max Level - Fight Circle Chosen (RPS)"] = {
436410,
},
["[DNT] Kobold Back Dynamite"] = {
436411,
},
["[DNT] Ghost Copy Appearance"] = {
436415,
},
["Mascheramento di Feromoni"] = {
436416,
},
["Kobyss Killed [DNT]"] = {
436417,
436418,
},
["Bowblayze Armaments [DNT]"] = {
436423,
439063,
1250977,
},
["[DNT] Revived Spell"] = {
436424,
},
["Annullamento Estrazione Gemma"] = {
436522,
},
["Annullamento Sabbie Disvelanti"] = {
436525,
},
["Unione Gemme"] = {
436535,
436544,
436546,
436547,
436548,
436549,
436550,
436551,
436552,
436553,
436554,
436555,
436556,
436557,
436558,
436559,
436560,
436561,
445307,
445308,
445309,
445310,
445313,
445315,
},
["Ricordo della Vendetta"] = {
436583,
436584,
436585,
},
["Sparpagliamento Lucciole"] = {
436591,
},
["Sparacontanti"] = {
436592,
436598,
436599,
436600,
436624,
436977,
436978,
436989,
},
["[DNT] Damage Proc Value Print"] = {
436593,
},
["[DNT] Coin Ricochet"] = {
436594,
},
["Razzi Colla dei Goblin"] = {
436601,
436602,
436603,
436604,
},
["[DNT] Captain Hozen Idle"] = {
436607,
},
["[DNT] Big Jim Idle"] = {
436613,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - 2HL1 (RPS)"] = {
436615,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - 2HL2 (RPS)"] = {
436616,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - 2HL3 (RPS)"] = {
436617,
},
["(DNT) Kill Credit: Burrow Collapsed"] = {
436618,
},
["[DNT]Wayward Niffen Kill Creddit"] = {
436628,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - S&B1 (RPS)"] = {
436629,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - S&B2 (RPS)"] = {
436630,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - S&B3 (RPS)"] = {
436631,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - S&B0 (RPS)"] = {
436633,
},
["[DNT] Starter Pirate Gear - Offhand"] = {
436635,
},
["Tutorial Conversazione"] = {
436636,
436638,
},
["Rimbalzo Ardente"] = {
436637,
436640,
436642,
436644,
436646,
436647,
436662,
437857,
463182,
463183,
},
["[DNT] Wargame Tutorial pt 1 kill credit"] = {
436639,
},
["(DNT) Wargame: Knight Spell Override"] = {
436649,
},
["[DNT]Ping Niffen to Talk"] = {
436650,
},
["Oggetto di Prova C"] = {
436651,
},
["Tiro Moneta"] = {
436654,
},
["Durata Incarico Alternativo"] = {
436656,
},
["[DNT] Learn Timerunning Utility Spells"] = {
436658,
},
["(DNT) Wargame: Cleric Spell Override"] = {
436659,
},
["(DNT) Wargame: Castle Spell Override"] = {
436660,
},
["Glassato e Infiammato"] = {
436661,
},
["Lancio Mieldifuoco"] = {
436681,
},
["Ordine di Inizio Azione al Nemico"] = {
436682,
},
["Nav Aura [DNT]"] = {
436683,
},
["[DNT] Invis Transform"] = {
436684,
},
["Artigli Oscuri"] = {
436687,
443586,
443595,
},
["Seta Riparante"] = {
436688,
},
["Spuntoni Devastanti"] = {
436697,
436698,
436745,
436746,
436769,
},
["Castone dell'Orefice Malvagio"] = {
436700,
1261765,
},
["Castone dell'Orefice Malvagio - Potenziamento"] = {
436701,
436702,
436725,
436726,
436727,
1280773,
1280775,
1280776,
},
["Castone dell'Orefice Malvagio - Fine Potenziamenti"] = {
436703,
},
["Indagini di Zeta-Zeta nella Stazione Energetica"] = {
436716,
},
["Esca per Ragnetti"] = {
436717,
},
["Area d'Effetto Immensa"] = {
436719,
},
["Scansione Zeta-Zeta ZZ"] = {
436721,
},
["Ologramma di Dagran - Stazione Energetica di Venadombra"] = {
436729,
},
["[DNT] Cosmetic Bite"] = {
436733,
},
["[DNT] Cosmetic Bite (Jump)"] = {
436734,
},
["[DNT] RP Detection Aura"] = {
436738,
1238032,
},
["Essenza di Mana"] = {
436740,
},
["[DNT] 11.0 Z1 - Max Level - Equip the Earthen - Give Shield (RPS)"] = {
436752,
},
["Bocca Cucita"] = {
436753,
},
["<DNT> Spawn Portal"] = {
436755,
},
["<DNT> Teleport"] = {
436756,
439607,
440200,
440284,
440302,
445008,
445009,
445010,
445011,
447493,
449041,
451057,
463308,
1223508,
1228300,
1228307,
1240261,
1270978,
1270984,
1270986,
1270987,
1300070,
1300498,
1311617,
1311621,
1311623,
1311625,
},
["[DNT] Sonic Channel RP"] = {
436760,
436761,
436767,
},
["On Quest Accept - Korgran"] = {
436765,
},
["[DNT]Taking it to go"] = {
436772,
},
["[DNT] Maintain Stasis"] = {
436773,
},
["[DNT]Wrapping it up"] = {
436774,
},
["Zampe di Ragno"] = {
436775,
},
["Colpo Cespuglioso"] = {
436776,
436786,
},
["Void Crystal [DNT]"] = {
436780,
1218397,
},
["Sciame Infestante"] = {
436781,
436782,
436783,
436784,
},
["[DNT] Cosmetic Explosion"] = {
436788,
},
["Holding Bottle [DNT]"] = {
436790,
},
["Holding Mead Mug [DNT]"] = {
436791,
439015,
442720,
457734,
},
["On Quest Accept - Urtago"] = {
436797,
},
["Liquefy"] = {
436801,
440883,
440885,
},
["[DNT] Override Button 2"] = {
436803,
},
["Acido"] = {
436805,
437077,
437078,
441087,
449816,
449823,
452376,
},
["Acclamazione Ruggente"] = {
436808,
},
["Infusing Honey [DNT]"] = {
436809,
},
["Carrying Keg [DNT]"] = {
436810,
},
["[DNT] Harmot Elemental Channel"] = {
436811,
},
["Contributo Residuo Infranto"] = {
436814,
436815,
},
["[DNT] Hold Earth Magic"] = {
436832,
464183,
464185,
},
["[DNT] Summon Elemental"] = {
436838,
465313,
1285463,
1285464,
},
["[DNT] 11.0 Z1 - Max Level - Equip the Earthen - Give Rifle (RPS)"] = {
436840,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Ranged - Fire (RPS)"] = {
436842,
},
["Vignette Jump Aura [DNT]"] = {
436843,
},
["[DNT] Brew Pick Ups"] = {
436846,
},
["Vignette Send Event Spawn [DNT]"] = {
436847,
},
["Cambio Stile di Volo"] = {
436854,
459987,
459988,
460002,
460003,
},
["Avviso Canalizzazione Decadimento"] = {
436857,
},
["Raining Gold Visual (DNT)"] = {
436860,
},
["Gemme Infrante"] = {
436869,
},
["[DNT] 11.0 Z1 - Max Level - 06B - Give Player Rifle (RPS)"] = {
436871,
},
["Gemme Dormienti"] = {
436875,
},
["Smeraldo Potenziato"] = {
436878,
},
["Onice Potenziato"] = {
436879,
},
["Rubino Potenziato"] = {
436880,
},
["Zaffiro Potenziato"] = {
436881,
},
["Strano Rumore"] = {
436883,
},
["[DNT] 11.0 Z1 - Max Level - 06B - Give Player Shield (RPS)"] = {
436884,
},
["[DNT] 11.0 Z1 - Max Level - 06B - Give Player Sword (RPS)"] = {
436885,
},
["[DNT] 11.0 Z1 - Max Level - 06B - Give Player Axe (RPS)"] = {
436886,
},
["Accept Ping [DNT]"] = {
436887,
439635,
},
["[DNT] 11.0 Z1 - Max Level - Equip the Earthen - Give Sword (RPS)"] = {
436888,
},
["Vignette Boss Rumble [DNT]"] = {
436894,
},
["Play Convo [DNT]"] = {
436898,
468254,
},
["Filo Straziante"] = {
436905,
436910,
436911,
436921,
},
["Accesso al Tunnel"] = {
436913,
436983,
451993,
},
["Strange Rumbling Visual [DNT]"] = {
436918,
},
["Tessitura"] = {
436922,
},
["[DNT] 11.0 Z1 - Max Level - Equip the Earthen - Give Axe (RPS)"] = {
436924,
},
["Intreccio"] = {
436925,
},
["Vignette Boss Alive Check [HCR]"] = {
436947,
},
["On Quest Accept - Fallside Outpost -  Q11"] = {
436948,
},
["Old God Aura stack = 1"] = {
436953,
},
["Old God Aura stack = 2"] = {
436954,
},
["Warband Bank Summon CD Reduction 1 (DNT)"] = {
436955,
},
["Old God Aura stack = 3"] = {
436957,
},
["Old God Aura stack = 4"] = {
436960,
441188,
},
["Old God Aura stack = 5"] = {
436961,
},
["[DNT] Award Approval"] = {
436962,
437453,
},
["[DNT] Bullet Ricochet"] = {
436965,
},
["Dissotterramento Amico Verde"] = {
436967,
},
["Strange Rumble Periodic Aura [DNT]"] = {
436974,
},
["Warband Bank Summon CD Reduction 2 (DNT)"] = {
436976,
},
["Piuma della Speranza"] = {
436984,
437007,
437065,
437092,
},
["Attrezzo degli Arathi"] = {
436988,
},
["Stendardo da Guerra Sureki"] = {
436991,
436994,
436995,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry Crate 01"] = {
436992,
},
["[DEPRECATED][DNT] Random Summon Cover"] = {
437000,
},
["[DNT] Ushering"] = {
437006,
},
["Segnale Controllore"] = {
437008,
},
["Tempesta di Vita"] = {
437011,
437014,
437016,
437064,
437084,
437125,
438313,
438829,
438831,
443338,
443340,
},
["Gabbia per Granchi"] = {
437012,
437015,
},
["Scappa e Prendi!"] = {
437013,
},
["Stendardo da Guerra Kaheti"] = {
437019,
437020,
437021,
},
["Nerubian Swarmer - Carry Mine [DNT]"] = {
437022,
},
["Temp Explosion [DNT]"] = {
437026,
},
["Blasfemite Dormiente"] = {
437034,
},
["[DNT] Portal to the Windward Isle"] = {
437035,
},
["[DNT] Portal to Paw'don Village"] = {
437036,
},
["[DNT] 11.0 Z1 - Max Level - 06A - Go Away Aura (RPS)"] = {
437037,
},
["Teletrasporto: Finale"] = {
437038,
},
["[DNT] Acquire Renewed Proto-Drake"] = {
437039,
},
["[DNT] Acquire Windborne Velocidrake"] = {
437040,
},
["[DNT] Acquire Highland Drake"] = {
437041,
},
["[DNT] Acquire Cliffside Wylderdrake"] = {
437042,
},
["Annegamento Vitale"] = {
437044,
437046,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Chosen (RPS)"] = {
437045,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Occupied by Rifle (RPS)"] = {
437047,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Occupied by 2H (RPS)"] = {
437048,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Occupied by S&B (RPS)"] = {
437049,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Occupied by Unarmed (RPS)"] = {
437050,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Occupied by Fight Circle (RPS)"] = {
437051,
},
["Luce di Candela!"] = {
437052,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Ranged - Load (RPS)"] = {
437056,
},
["Ragazzini Arathi"] = {
437060,
437080,
},
["[DNT] Dragonriding Tutorial 1"] = {
437061,
},
["Ricrescita Viscida"] = {
437062,
},
["[DNT] Containment - Cover - Gliding"] = {
437066,
},
["Amico Fungino Verde"] = {
437069,
437196,
},
["Corroded Veins"] = {
437070,
437071,
},
["Lettura Piani"] = {
437076,
437085,
},
["Cieli Lampeggianti"] = {
437079,
},
["[DNT] Containment - Aura"] = {
437081,
},
["[DNT] Dragonriding Tutorial 2"] = {
437082,
},
["[DNT] Containment - Gliding Force"] = {
437083,
},
["Noxious Rupture"] = {
437086,
437456,
},
["[DNT] Dragonriding Tutorial 3"] = {
437088,
},
["Cosmetic Channel - Sleep Zzz - Canceled Upon Combat [DNT]"] = {
437091,
},
["[DNT] Dragonriding Tutorial 4"] = {
437094,
},
["Lancio Colla"] = {
437096,
},
["Cernia Ciecombra"] = {
437097,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Unarmed - Trigger 01 (RPS)"] = {
437098,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Unarmed - Trigger 02 (RPS)"] = {
437099,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Unarmed - Trigger 03 (RPS)"] = {
437100,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Unarmed - Trigger 04 (RPS)"] = {
437101,
},
["Fumetto di Chat GdR su Umbric"] = {
437109,
},
["Cannoneggiamento di Gambafusto"] = {
437110,
437112,
437113,
437117,
437126,
437128,
437133,
437135,
437136,
},
["Addestramento da Valarjar"] = {
437111,
},
["Fumetto di Chat GdR su Ramingo del Locus"] = {
437115,
},
["[DNT] Dragonriding Alt Skip"] = {
437119,
},
["Fumetto di Chat GdR su Khadgar"] = {
437120,
},
["Messaggero di Morte"] = {
437122,
440422,
440447,
441511,
},
["Hates nerubians [DNT]"] = {
437130,
},
["Hates kobyss [DNT]"] = {
437131,
},
["Saluto al Personaggio"] = {
437137,
},
["Dissotterramento Amico Blu"] = {
437139,
},
["Dissotterramento Amico Rosso"] = {
437140,
},
["Amico Fungino Blu"] = {
437141,
438702,
},
["Amico Fungino Rosso"] = {
437142,
438800,
453024,
},
["[DNT] Korgran Lantern"] = {
437145,
},
["[DNT] Keg Leg's Cannonade Exclusion Aura"] = {
437150,
},
["[DNT] Beat Up"] = {
437154,
469607,
},
["Riallineamento della Console!"] = {
437155,
437973,
},
["Chiusura della Conduttura!"] = {
437156,
437947,
},
["[DNT] Korgran Horn"] = {
437157,
},
["Controllo delle Letture!"] = {
437158,
437975,
},
["Rilascio della Pressione!"] = {
437159,
437977,
},
["Riparazioni Completate"] = {
437160,
},
["Polly Roger"] = {
437162,
},
["Apprendimento Incantesimo: Polly Roger"] = {
437164,
},
["[DNT] Korgran Shutdown"] = {
437166,
},
["Conversation: NPCs Move"] = {
437178,
443366,
},
["[DNT] Spotlight On Me"] = {
437208,
},
["Pollaio"] = {
437263,
437273,
437274,
437279,
437282,
437290,
441225,
441226,
},
["[DNT] Horde Movie + Port"] = {
437288,
},
["[DNT] Portal to Honeydew Village"] = {
437297,
},
["[DNT] Client - Harvestbot - Rush"] = {
437298,
437408,
},
["Summary Text [DNT]"] = {
437308,
},
["Estrazione Ghiandole Velenifere"] = {
437318,
},
["Rovina della Regina"] = {
437342,
437343,
437469,
448862,
463273,
463276,
470503,
},
["Fantasma Fatuo"] = {
437371,
438748,
471174,
1235278,
1235279,
},
["Sacca per Munizioni Rapide"] = {
437373,
},
["[DNT] Jetpack"] = {
437414,
461893,
461999,
1219056,
},
["[DNT] Rigged Chest Stalker"] = {
437422,
},
["Minatore Evocato"] = {
437437,
441233,
},
["Ragnatela Oscillante"] = {
437447,
437448,
},
["Borsa di Merende"] = {
437460,
437591,
437879,
},
["[DNT] Cleaning Mug"] = {
437466,
444817,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Quest Pair Complete - Horde (RPS)"] = {
437484,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Quest Pair Complete - Alliance (RPS)"] = {
437485,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Quest Pair Started - Horde (RPS)"] = {
437486,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Quest Pair Started - Alliance (RPS)"] = {
437488,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Conversations - Start (RPS)"] = {
437492,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Conversations - End (RPS)"] = {
437493,
},
["Ologramma di Dagran - Accetta Missione - Stazione Energetica di Venadombra"] = {
437494,
},
["Elementi Mutanti"] = {
437495,
437655,
437727,
437750,
437929,
437979,
437989,
438005,
438120,
438384,
438389,
438390,
438484,
438489,
},
["Borsa di Monete Saccheggiata"] = {
437507,
},
["Cassa di Monete Saccheggiata"] = {
437510,
},
["Apprendi incantesimo: Destriero Mareale Argentato"] = {
437516,
},
["Apprendi Incantesimo: Piumarina Reale"] = {
437517,
},
["Tossina Reattiva"] = {
437534,
437586,
437592,
437602,
440462,
441622,
451321,
451324,
452219,
452220,
452258,
452278,
453786,
453787,
454044,
454866,
455946,
455950,
456012,
456623,
460820,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Quest Accept Conversation"] = {
437536,
},
["Energia dello Sha"] = {
437544,
},
["Segnala una creatura con uno StringID vicino."] = {
437548,
},
["Litificato"] = {
437550,
},
["Catturabile"] = {
437578,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Station Conversation 1"] = {
437588,
},
["[DNT] Duck Boss Summon"] = {
437599,
},
["Chelio"] = {
437600,
439954,
463209,
463233,
},
["Pinzia"] = {
437601,
439955,
},
["Eletto del Saccheggio"] = {
437606,
},
["[DNT] 11.0 Z1 - Max Level - 07 - Stray Kill Credit (RPS)"] = {
437608,
},
["Reactive Froth"] = {
437614,
},
["Fenditura del Fatuo"] = {
437620,
437839,
437960,
463609,
464259,
1245582,
1245586,
1245591,
1245594,
1245595,
1245596,
1245725,
},
["Pulling Overgrowth KC [DNT]"] = {
437623,
},
["Trascinamento Rampicanti"] = {
437624,
437626,
},
["Bengala di Segnalazione dei Precipizi Sacri"] = {
437628,
437643,
},
["Tossina di Schiuma"] = {
437632,
451703,
464638,
},
["Bengala di Segnalazione dell'Impavida"] = {
437636,
},
["Indagini di Zeta-Zeta sulla Stanza dei Condotti"] = {
437667,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Pipe Room Conversation"] = {
437672,
},
["[DNT] Void Zone - Grant Experience - Plunder Chest - Small"] = {
437675,
},
["[DNT] Void Zone - Grant Experience - Plunder Chest - Medium"] = {
437676,
},
["[DNT] Void Zone - Grant Experience - Plunder Chest - Large"] = {
437678,
},
["Esplosivo Sussurrante"] = {
437681,
},
["[PH] Explosive"] = {
437687,
},
["Contusione del Tremore"] = {
437700,
438512,
438515,
447271,
447273,
447275,
},
["Ondate Tossiche"] = {
437704,
438475,
438481,
441740,
457981,
464669,
464673,
},
["Annullamento Guardiano"] = {
437706,
},
["Camuffatore da Anatra"] = {
437726,
},
["Esplosivi Depredati"] = {
437759,
},
["Cassa da Battaglia"] = {
437770,
437771,
437772,
},
["Rancore Aereo"] = {
437777,
437798,
438814,
438815,
438816,
438817,
438818,
438819,
},
["(DNT) Kill Credit: Log Entry Found"] = {
437782,
},
["Atomizzato"] = {
437786,
437790,
1225444,
1225445,
1225448,
1231092,
1245758,
1245760,
1310026,
},
["Bombardamento di Luce"] = {
437815,
},
["[DNT] Client - Airship Bombardment"] = {
437816,
437946,
},
["Stand 0% at 0.6s"] = {
437826,
},
["[DNT] Containment Knockback - Cover"] = {
437827,
},
["[DNT] Containment Knockback - Knockback"] = {
437828,
},
["11.0 Z2 - Max Level - CH3 - Q3 - ZeeZee's De-Gunkifier"] = {
437836,
441586,
},
["Raggio Deporcherizzante"] = {
437842,
},
["Creating Storm [DNT]"] = {
437858,
437980,
},
["Timer [DNT]"] = {
437895,
1252182,
},
["Sblocco Camuffamento da Anatra Nera"] = {
437903,
},
["Sblocco Camuffamento da Anatra Marrone"] = {
437910,
},
["Sblocco Camuffamento da Germano Reale"] = {
437911,
},
["Get New Job [DNT]"] = {
437940,
},
["Fail Job [DNT]"] = {
437941,
},
["[DNT] Teleport - Distract - Face Center of Map"] = {
437942,
},
["[DNT] Break My Leg"] = {
437945,
},
["Inferno Eruttante"] = {
437956,
},
["Emettitore ad Arco"] = {
437962,
},
["[DNT] Player Spawn Mount - Cancel Aura"] = {
437966,
},
["Sblocco Camuffamento da Anatra Rosa"] = {
437967,
},
["Sblocco Camuffamento da Anatra Bianca"] = {
437970,
},
["Sblocco Camuffamento da Anatra Gialla"] = {
437974,
},
["Mozzo"] = {
438007,
},
["Grido Famelico"] = {
438012,
458073,
458074,
},
["Sfregiato dalla Luce"] = {
438015,
},
["Ora dello Spuntino"] = {
438025,
438593,
438651,
1227444,
1227695,
},
["Primo Ufficiale"] = {
438029,
},
["Bucaniere"] = {
438034,
},
["Marinaio"] = {
438037,
},
["Tricorno Piumato Minuscolo"] = {
438055,
},
["Void Aura [DNT]"] = {
438060,
},
["Rannan and the party are heading to the island [DNT]"] = {
438067,
},
["Massacro del Crepuscolo"] = {
438139,
438141,
438145,
438153,
438245,
440685,
1237106,
1237107,
1237108,
1237109,
},
["Richiamo Mordicandele"] = {
438174,
},
["[DNT] Timerunning Safe Zone"] = {
438209,
},
["Shadowvein - Rubble Cleared Credit [DNT]"] = {
438213,
},
["Catena del Vuoto"] = {
438232,
},
["Segnale Carrello Minerario"] = {
438242,
},
["Signore dello Sciame"] = {
438247,
},
["[DNT]Peaceful Beetle"] = {
438251,
},
["Trasporto Potenziato"] = {
438253,
440978,
},
["La Festa non è Finita!"] = {
438264,
},
["[DNT] On Fire!"] = {
438265,
446266,
},
["Granata di Profumo"] = {
438274,
},
["[DNT] Fire Trail"] = {
438278,
},
["Evocazione: Palla di Pelo"] = {
438281,
438284,
},
["Ping Orb [DNT] (reuse)"] = {
438311,
},
["[DNT]Niffen Kill Credit Spell"] = {
438315,
},
["Entropia del Cataclisma"] = {
438355,
460629,
460630,
},
["Antitossina"] = {
438357,
441887,
},
["[PH] Antitoxin"] = {
438359,
},
["[DNT] Out of Bounds!"] = {
438373,
443719,
452667,
},
["Portale: Lunargenta"] = {
438381,
462618,
1224058,
1225676,
1234255,
1248490,
1258128,
1259194,
1259200,
1262778,
1278017,
},
["Nube di Spore Corrompenti"] = {
438392,
},
["Birra della Salute"] = {
438407,
439354,
439399,
},
["[DNT] Match Quest Started"] = {
438411,
},
["[DNT] Match Quest Ended"] = {
438412,
},
["[DNT] Daily Bonus Quest Started"] = {
438417,
},
["[DNT] Daily Bonus Quest Ended"] = {
438418,
},
["Aura Temporale dello Spruzzatore Infernale"] = {
438444,
438500,
},
["Torretta dello Spruzzatore Infernale"] = {
438445,
},
["[DNT] Fire Explosion"] = {
438448,
},
["Ragnatela Massacrante"] = {
438473,
438954,
438958,
438959,
438960,
438966,
},
["Stridio d'Allerta"] = {
438476,
438494,
438495,
439040,
439046,
439059,
},
["Spruzzatore Infernale"] = {
438483,
},
["Bottino Fama della Ciurma di Gambafusto"] = {
438485,
},
["Senso del Tremore"] = {
438486,
},
["In Battaglia"] = {
438492,
449843,
449844,
450207,
450208,
450209,
450210,
462978,
462979,
462981,
463060,
465179,
465180,
1232997,
1232998,
1232999,
1233000,
1233001,
1233002,
1254065,
1254072,
1262399,
1263844,
1264641,
1301573,
},
["Dama del Lago"] = {
438496,
},
["Viscere Massicce"] = {
438502,
438503,
438504,
438632,
438657,
456764,
},
["Rannan e Tuberros sono entusiasti del Globo dei Titani"] = {
438509,
},
["Interazione col Globo: Fallimento"] = {
438510,
},
["Interazione col Globo: Successo"] = {
438511,
},
["[PH] Pheromones"] = {
438518,
438616,
},
["Feromoni Violenti"] = {
438519,
},
["Segnale di Pericolo Scuro"] = {
438546,
},
["Rainstorm [DNT]"] = {
438559,
468770,
},
["Presa del Corridore nel Tempo"] = {
438566,
438570,
},
["Addestramento di Volo"] = {
438573,
},
["Bersaglio del Missile"] = {
438577,
},
["La Pala nella Roccia"] = {
438578,
},
["Segnale per Kelestra"] = {
438580,
},
["Trillo"] = {
438582,
},
["[DNT] Honey Barrel Spawn Cosmetics/Trigger"] = {
438585,
},
["Grandine Acida"] = {
438586,
439673,
441184,
441195,
441200,
441202,
},
["Eruzione di Massa"] = {
438587,
438588,
},
["Piedi Saldi per Terra"] = {
438590,
438591,
},
["Eccesso di Fuoco"] = {
438595,
438624,
},
["Eccesso di Gelo"] = {
438600,
438611,
},
["Ologemma Draenoriana"] = {
438606,
},
["[DNT] Flight Aura Removals"] = {
438610,
470273,
470513,
},
["Itchy Waters Warning Visual"] = {
438613,
},
["[DNT] Sessile"] = {
438614,
},
["[DNT]Niffen Ride Vehicle"] = {
438617,
},
["Imbarcazione a Prova di Tempesta"] = {
438619,
438791,
438836,
},
["[DNT]Niffen Exit Spell"] = {
438621,
},
["Amplificazione!"] = {
438622,
464119,
466364,
473555,
473641,
473748,
1216111,
1216122,
1216230,
1216262,
},
["Perforazione Tossica"] = {
438623,
438675,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Spawn Aura"] = {
438627,
},
["Tocco Amichevole"] = {
438630,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Spawn Spell"] = {
438631,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Shed Treasure"] = {
438655,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Shrink Aura"] = {
438661,
},
["[DNT] Summon Bees Passive"] = {
438663,
438665,
},
["NPC Teleport [DNT]"] = {
438664,
438666,
},
["Condanna Regale"] = {
438667,
438970,
438974,
438976,
438983,
439028,
441213,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Shrink and Damage"] = {
438668,
},
["Abort Conversation + Reset Choice [DNT]"] = {
438670,
1248673,
},
["Sepsi Nera"] = {
438679,
438682,
438696,
445582,
},
["Tesoro nel Dolore"] = {
438681,
438705,
438712,
},
["Tocco Premuroso"] = {
438684,
},
["Zuffa"] = {
438685,
453022,
},
["[DNT] Client Scene: Meeting The High Speaker"] = {
438686,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Attack - Treasure Missile 2a Items"] = {
438703,
},
["[DNT] Client - Gate B"] = {
438707,
},
["[PH] Pheromone Ping"] = {
438709,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Attack - Treasure Missile 2b Spells"] = {
438711,
},
["Create Conversation, conditioned [DNT]"] = {
438729,
},
["Premonizione di Pietà"] = {
438733,
},
["[DNT] Lufsela Supercharges Rooks"] = {
438736,
},
["Castone dell'Orefice Magnifico - Potenziamento"] = {
438738,
438739,
438741,
438742,
438743,
},
["Castone dell'Orefice Magnifico - Fine Potenziamenti"] = {
438740,
},
["Utilizzo Vetturape"] = {
438745,
},
["Set: Armatura Lacera del Gladiatore"] = {
438746,
},
["Set: Armatura Rovinata del Gladiatore"] = {
438747,
},
["Ossessione dello Scarabeo"] = {
438749,
465172,
},
["Web Channel [DNT]"] = {
438750,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Self Damage"] = {
438752,
},
["Corno della Dichiarazione"] = {
438753,
},
["[DNT]George Beetle Summon"] = {
438754,
},
["Estrazione Tartufo con Elioceronte"] = {
438755,
},
["[DNT]Paul Beetle Summon"] = {
438756,
},
["Estrazione Tartufo con Rafflesian"] = {
438757,
},
["[DNT]John Beetle Summon"] = {
438758,
},
["Estrazione Tartufo con Arotitano"] = {
438759,
},
["[DNT]Ringo Beetle Summon"] = {
438760,
},
["Estrazione Tartufo con Bulbofillo"] = {
438761,
},
["[DNT]Stuart Beetle Summon"] = {
438762,
},
["Yeehaw!"] = {
438763,
438797,
438813,
439418,
},
["Estrazione Tartufo con Duranto"] = {
438764,
},
["[DNT]Yoko Beetle Summon"] = {
438765,
},
["Estrazione Tartufo con Stapellia"] = {
438766,
},
["[DNT] Client - Gate C"] = {
438774,
},
["Pungy"] = {
438775,
},
["[DNT] Maintain Summons 01"] = {
438776,
470441,
},
["[DNT] Summon - 01"] = {
438777,
470442,
},
["[DNT]Change Soil to Mushroom"] = {
438778,
},
["10.2.0 Mount Unlock - Flag Tracking Quest 77759"] = {
438779,
},
["Hold Opal Tongs [DNT]"] = {
438780,
},
["[DNT] DEBUG - Repel - AC"] = {
438782,
},
["Dobloni Esplosivi"] = {
438783,
},
["Despawn Grubtender [DNT]"] = {
438785,
},
["[DNT] 11.0 Z1 - Max Level - 10 - Teleport to Start"] = {
438786,
},
["[DNT] Client - Gate D"] = {
438788,
},
["[DNT] Wearing Quiver"] = {
438790,
},
["Marchio di Feromoni"] = {
438792,
},
["[DNT] Emote Salute"] = {
438793,
},
["Frantumatore di Gusci"] = {
438794,
},
["Ignite Hot Spring [DNT]"] = {
438796,
},
["[DNT] Candle King Ambushes Player at Dungeon"] = {
438798,
445589,
459241,
460018,
},
["[DNT] Magical Weapons"] = {
438799,
},
["Traccia Corrotta"] = {
438803,
438984,
438986,
1214853,
1232105,
},
["Cosmetic - WASit02 (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
438805,
},
["[DNT]Ping Eels"] = {
438806,
},
["[DNT]Cancel Bug Auras"] = {
438820,
},
["Colpo di Soldi"] = {
438821,
},
["Imp Diabolico"] = {
438822,
},
["Dardo Diabolico"] = {
438823,
},
["Oscurità Melmosa"] = {
438837,
438838,
438839,
438841,
438842,
439339,
461570,
461572,
461587,
1214371,
1214372,
1214401,
},
["Toss Dice [DNT]"] = {
438840,
1220507,
1249167,
1253097,
1253100,
},
["Lots of Box on board [DNT]"] = {
438843,
},
["Schiuma Reattiva"] = {
438844,
438846,
451312,
451701,
452242,
452257,
452277,
452287,
452300,
452370,
453768,
453811,
454305,
454308,
455953,
455954,
455955,
460150,
460791,
460794,
464642,
464723,
464922,
},
["Sparizione Amico Verde"] = {
438851,
},
["Premonizione di Chiaroveggenza"] = {
438855,
440725,
},
["Trama Ombrale"] = {
438860,
439323,
439324,
440803,
446717,
446718,
446719,
459877,
459881,
},
["[DNT] Target Emote Salute"] = {
438867,
},
["[DNT] Flavor Conversation"] = {
438869,
438876,
},
["[DNT] Conversation and Prevention Aura"] = {
438870,
},
["Lancio Bomba degli Arathi"] = {
438875,
438946,
464911,
},
["[DNT] Push Socket Gem Tutorial"] = {
438882,
},
["[DNT] Socket Gem Tutorial Credit"] = {
438884,
},
["Ratto da Spalla"] = {
438887,
},
["Gambiere di Stoffa del Concorrente Algari"] = {
438889,
},
["Spalletti di Stoffa del Concorrente Algari"] = {
438890,
},
["Stivaletti di Stoffa del Concorrente Algari"] = {
438891,
},
["Fasce di Stoffa del Concorrente Algari"] = {
438892,
},
["Cappuccio di Stoffa del Concorrente Algari"] = {
438893,
},
["Guanti di Stoffa del Concorrente Algari"] = {
438894,
},
["Tunica di Stoffa del Concorrente Algari"] = {
438895,
},
["Fascia di Stoffa del Concorrente Algari"] = {
438896,
},
["Mantello di Stoffa del Concorrente Algari"] = {
438897,
},
["Stivali di Cuoio del Concorrente Algari"] = {
438898,
},
["Corazza di Cuoio del Concorrente Algari"] = {
438899,
},
["Maschera di Cuoio del Concorrente Algari"] = {
438900,
},
["Spalletti di Cuoio del Concorrente Algari"] = {
438901,
},
["Cintura di Cuoio del Concorrente Algari"] = {
438902,
},
["Calzoni di Cuoio del Concorrente Algari"] = {
438903,
},
["Guanti di Cuoio del Concorrente Algari"] = {
438904,
},
["Bracciali Leggeri di Cuoio del Concorrente Algari"] = {
438905,
},
["Stivaletti Inanellati del Concorrente Algari"] = {
438906,
},
["Cotta Inanellata del Concorrente Algari"] = {
438907,
},
["Copricapo Inanellato del Concorrente Algari"] = {
438908,
},
["Spalline Inanellate del Concorrente Algari"] = {
438909,
},
["Cinturone Inanellato del Concorrente Algari"] = {
438910,
},
["Gambiere Inanellate del Concorrente Algari"] = {
438911,
},
["Guanti Lunghi Inanellati del Concorrente Algari"] = {
438912,
},
["Polsiere Inanellate del Concorrente Algari"] = {
438913,
},
["Pettorale Corazzato a Piastre del Concorrente Algari"] = {
438914,
},
["Calzari a Piastre del Concorrente Algari"] = {
438915,
},
["Guanti Lunghi a Piastre del Concorrente Algari"] = {
438916,
},
["Elmo a Piastre del Concorrente Algari"] = {
438917,
},
["Gambiere Rinforzate a Piastre del Concorrente Algari"] = {
438918,
},
["Paraspalle a Piastre del Concorrente Algari"] = {
438919,
},
["Cintura Foderata a Piastre del Concorrente Algari"] = {
438920,
},
["Bracciali Foderati a Piastre del Concorrente Algari"] = {
438921,
},
["Occhiali di Stoffa del Concorrente Algari"] = {
438922,
},
["Occhiali di Cuoio del Concorrente Algari"] = {
438923,
},
["Occhiali di Maglia del Concorrente Algari"] = {
438924,
},
["Occhiali a Piastre del Concorrente Algari"] = {
438925,
},
["Bracciali di Stoffa del Concorrente Algari"] = {
438926,
},
["Bracciali di Cuoio del Concorrente Algari"] = {
438927,
},
["Bracciali di Maglia del Concorrente Algari"] = {
438928,
},
["Bracciali a Piastre del Concorrente Algari"] = {
438929,
},
["Situazione Appiccicosa"] = {
438931,
438932,
438933,
},
["Push Loot - Nebb's Improved Poultice [DNT]"] = {
438936,
},
["Fog Wither Runaway Ping [DNT]"] = {
438939,
},
["Apply Poultice Healing Splash [DNT]"] = {
438943,
},
["Sovraccarico Erba Cristallizzata"] = {
438952,
},
["Sovraccarico Erba Alterata"] = {
438953,
},
["Sovraccarico Erba Irradiata"] = {
438955,
},
["Pozze Acide"] = {
438957,
439776,
439777,
457444,
457467,
},
["Sovraccarico Erba Infusa di Spore"] = {
438961,
},
["Massacro Istantaneo (Sé)"] = {
438964,
},
["Abuso Canalizzazione"] = {
438967,
},
["Puntura Squarciante"] = {
438971,
438975,
441410,
441413,
},
["Cliente C"] = {
438972,
},
["Kobold Insta-Gib Name Change [DNT]"] = {
438977,
},
["[DNT] Push Scrapping Tutorial"] = {
438978,
},
["Cliente B"] = {
438981,
},
["Cliente D"] = {
438982,
},
["Arco della Capitana dei Guardaboschi"] = {
438985,
},
["[DNT] Talk to Momentus"] = {
438991,
},
["Box on board [DNT]"] = {
438992,
441819,
450067,
1277433,
},
["Detonazione Tossica"] = {
438999,
439012,
439024,
},
["Acid"] = {
439000,
439943,
440130,
},
["Huddle Ch01->Ch02"] = {
439004,
},
["Addomesticato"] = {
439006,
},
["[DNT] Flight Course Complete"] = {
439007,
},
["Alyza Ping (DNT)"] = {
439008,
},
["Epurazione Distruttiva"] = {
439009,
},
["Kill Credit: Improved Poultice Acquired [DNT]"] = {
439011,
},
["[DNT] Missile Range Complete"] = {
439013,
},
["[DNT] Bombing Run Complete"] = {
439014,
},
["Accettazione Oratore Assente"] = {
439018,
},
["Canalizzazione del Vuoto degli Skardyn"] = {
439019,
},
["Traghetto Doloroso"] = {
439020,
439033,
},
["[DNT] Summon - 02"] = {
439022,
449653,
},
["[DNT] Maintain Summons 02"] = {
439023,
449654,
},
["[DNT] Summon - 03"] = {
439025,
},
["[DNT] Maintain Summons 03"] = {
439026,
},
["[DNT] Spawn Eggs"] = {
439027,
439034,
439039,
453216,
453222,
453224,
},
["Run From Fog Drogher Ping [DNT]"] = {
439030,
},
["Montante Basso"] = {
439031,
},
["[DNT] Endless Possbility Fixup Flag Account Quest"] = {
439032,
},
["[DNT] Screenshake"] = {
439035,
1217866,
1242569,
1266600,
1271395,
1275966,
1278153,
},
["Royal Condemnation"] = {
439036,
441235,
},
["Sintonia di Azeroth"] = {
439038,
441369,
},
["Portale Cristallino"] = {
439043,
439055,
441371,
441373,
},
["Terrigeni - Intaglio"] = {
439049,
},
["Gemma Meta"] = {
439052,
},
["Gemma Ingranaggio"] = {
439053,
},
["[DNT] Bomb Target Strike"] = {
439057,
},
["Ala di Pietra del Risveglio"] = {
439058,
},
["Risveglio Ala di Rubino"] = {
439060,
},
["Polishing [DNT]"] = {
439062,
},
["Jump to box [DNT]"] = {
439071,
457037,
457074,
461864,
},
["Evocazione: Mantenimento"] = {
439074,
},
["Cassa Difficilmente Sospetta"] = {
439075,
457038,
457358,
},
["[DNT] Summon Vignette"] = {
439076,
},
["Condemned"] = {
439136,
},
["Adunata delle Forze"] = {
439137,
},
["Selvante da Viaggio"] = {
439138,
},
["Influenza Arcana"] = {
439139,
439169,
439185,
439186,
},
["Terrigeni - Forgiatura"] = {
439142,
449183,
},
["Terrigeni - Badile"] = {
439144,
},
["Terrigeni - Estrazione"] = {
439146,
},
["[DNT] Stormrook Overloaded Override - Wider Cone"] = {
439150,
},
["Bolle!"] = {
439152,
},
["Tocco di Stile"] = {
439153,
},
["[DNT] Summon T3 Skardyn"] = {
439160,
},
["[DNT] Bronze Doorway"] = {
439161,
},
["Evocazione: Nuvola"] = {
439162,
439163,
},
["Tienilo!"] = {
439167,
439173,
},
["[DNT] Summon arcane visual"] = {
439168,
},
["Sovraccarico Mutageno"] = {
439172,
441538,
},
["Coperto di Sporco"] = {
439174,
439213,
},
["Covered in Dirt"] = {
439175,
439212,
},
["Estrazione Seta"] = {
439178,
439180,
439184,
439206,
},
["[DNT] Cooking Pot"] = {
439179,
},
["Respinta della Carica della Talpa"] = {
439181,
},
["Carica della Talpa"] = {
439182,
},
["Gear Palanquin Cosmetic"] = {
439187,
},
["Duplicazione Arcana"] = {
439189,
439190,
},
["Duplicazione Arcana - Micofiore"] = {
439192,
},
["Classe - Cavaliere della Morte - Evocazione: Bestia di Sangue"] = {
439193,
},
["Duplicazione Arcana - Orbinide"] = {
439194,
},
["Duplicazione Arcana - Gocciaricca"] = {
439195,
},
["Duplicazione Arcana - Bocciolo della Benedizione"] = {
439196,
},
["Duplicazione Arcana - Lancia di Arathor"] = {
439197,
},
["Filo di Seta"] = {
439201,
443159,
},
["Fermentazione Bruciante"] = {
439202,
439325,
439330,
},
["[DNT] Lobby Pirate Weapon Visual Swap"] = {
439204,
},
["[DNT] Lobby Pirate Weapon Idle"] = {
439207,
},
["Involucro di Seta"] = {
439208,
},
["Ascensione Recente"] = {
439211,
},
["[DNT] Fog Beast Red Visual"] = {
439225,
440039,
},
["[DNT] Fog Beast Black Visual"] = {
439227,
},
["Clessidra Sfuggente"] = {
439228,
},
["Pietrabronzea Rapida"] = {
439229,
},
["Cronografo Decelerante"] = {
439230,
},
["Ipersfera Effimera"] = {
439231,
},
["Filo Temporale Sincrono"] = {
439232,
},
["Idolo della Madre Terra"] = {
439237,
439256,
439668,
439818,
458916,
458917,
458918,
458919,
458921,
458922,
458923,
458924,
458925,
458926,
458927,
458928,
},
["[DNT] Lobby Pirate Weapon Disarm Ranged"] = {
439240,
},
["[DNT] Lobby Pirate Weapon Disarm Melee"] = {
439242,
},
["FX Poison Wave Test - SK [DNT]"] = {
439253,
},
["[DNT] Player Appearance Aura - Tier 1"] = {
439255,
},
["[DNT] Player Appearance Aura - Tier 2"] = {
439259,
},
["[DNT] Player Appearance Aura - Tier 3"] = {
439264,
},
["Corona Candela"] = {
439279,
439322,
439346,
439351,
},
["Lame di Ragnatela"] = {
439299,
439306,
439315,
439334,
439359,
439387,
439417,
439427,
439444,
439525,
439526,
439535,
439536,
439751,
439759,
},
["[DNT] Underwater Mount Rope Beam"] = {
439326,
},
["Idolo Toccato dalla Luce"] = {
439327,
439329,
439674,
458966,
458967,
458968,
458969,
458970,
458971,
458972,
458973,
458974,
},
["Combat Ping [DNT]"] = {
439340,
},
["Giuntura"] = {
439341,
},
["[DNT] Combat Protection"] = {
439344,
439345,
},
["Mirino da Caccia"] = {
439348,
439352,
439353,
439374,
445598,
459025,
459026,
459027,
459030,
459031,
459032,
459035,
459036,
459037,
},
["Apprendi Trasmogrificazione: Testa del Signore del Saccheggio"] = {
439355,
},
["Periodic Bow Shoot [DNT]"] = {
439356,
439357,
},
["10.2.5 HSAnn - HS Table - Stool - Mirror Name"] = {
439358,
},
["Scatto Infuso di Spore"] = {
439360,
439466,
},
["Ora Sono Zeta-Zeta!"] = {
439361,
},
["Periodic Smite [DNT]"] = {
439362,
439363,
},
["Ready Bow [DNT]"] = {
439364,
},
["Bevanda Zampillante"] = {
439365,
439645,
439649,
439650,
439652,
439654,
439657,
439988,
439991,
439997,
440019,
440020,
442042,
},
["Apprendi Trasmogrificazione: Torso del Signore del Saccheggio"] = {
439370,
},
["Apprendi Trasmogrificazione: Piedi del Signore del Saccheggio"] = {
439372,
},
["Apprendi Trasmogrificazione: Fianchi del Signore del Saccheggio"] = {
439373,
},
["Apprendi Trasmogrificazione: Polsi del Signore del Saccheggio"] = {
439375,
},
["Apprendi Trasmogrificazione: Mani del Signore del Saccheggio"] = {
439377,
},
["Apprendi Trasmogrificazione: Gambe del Signore del Saccheggio"] = {
439378,
},
["Apprendi Trasmogrificazione: Schiena del Signore del Saccheggio"] = {
439379,
},
["Apprendi Trasmogrificazione: Spalle del Signore del Saccheggio"] = {
439380,
},
["Apprendi Trasmogrificazione: Bastone del Signore del Saccheggio"] = {
439382,
},
["Apprendi Trasmogrificazione: Spada del Signore del Saccheggio 1"] = {
439383,
},
["Apprendi Trasmogrificazione: Spada del Signore del Saccheggio 2"] = {
439384,
},
["Apprendi Trasmogrificazione: Ascia del Signore del Saccheggio"] = {
439386,
},
["Apprendi Trasmogrificazione: Arma da Fuoco del Signore del Saccheggio"] = {
439388,
},
["Apprendi Trasmogrificazione: Pugnale"] = {
439389,
},
["Apprendi Trasmogrificazione: Spada 1"] = {
439390,
},
["Apprendi Trasmogrificazione: Spada 2"] = {
439391,
},
["Apprendi Trasmogrificazione: Ascia"] = {
439392,
},
["Apprendi Trasmogrificazione: Arma da Fuoco 1"] = {
439393,
},
["Apprendi Trasmogrificazione: Arma da Fuoco 2"] = {
439394,
},
["Evocazione: Zeta-Zeta Diventa Veicolo"] = {
439400,
},
["Anomalie Mutevoli"] = {
439401,
439415,
439481,
439483,
439486,
439501,
439513,
},
["Abandon ZZ Vehicle and Return [DNT]"] = {
439402,
},
["Promozione sul Campo"] = {
439403,
},
["[DNT] Assent Bloke"] = {
439404,
},
["[DNT] Agree Gentleman"] = {
439405,
},
["[DNT] Concur Sir"] = {
439406,
},
["Viscere Oscure"] = {
439408,
439409,
1232116,
1232118,
},
["Rete Indurita"] = {
439412,
455831,
},
["Coraggio Impavido"] = {
439413,
},
["Richiamo Cavalcatempesta"] = {
439416,
439425,
439433,
},
["Rete Predatoria"] = {
439419,
440987,
455816,
},
["Ring Visual [DNT]"] = {
439421,
1225674,
1226789,
1227273,
},
["Ring Credit [DNT]"] = {
439422,
453117,
1223738,
},
["Lightning Trail [DNT]"] = {
439424,
},
["Infusione di Cristallo"] = {
439426,
},
["Turbo Boost Cosmetic"] = {
439442,
},
["Apprendi Trasmogrificazione: Testa 1"] = {
439445,
},
["Apprendi Trasmogrificazione: Testa 2"] = {
439446,
},
["Apprendi Trasmogrificazione: Piedi 1"] = {
439448,
},
["Apprendi Trasmogrificazione: Piedi 2"] = {
439450,
},
["Apprendi Trasmogrificazione: Gambe 1"] = {
439451,
},
["Apprendi Trasmogrificazione: Gambe 2"] = {
439452,
},
["Apprendi Trasmogrificazione: Torso"] = {
439453,
},
["Apprendi Trasmogrificazione: Camicia"] = {
439454,
},
["Apprendi Trasmogrificazione: Schiena 1"] = {
439455,
},
["Apprendi Trasmogrificazione: Schiena 2"] = {
439456,
},
["Apprendi Trasmogrificazione: Mani 1"] = {
439457,
},
["Apprendi Trasmogrificazione: Mani 2"] = {
439458,
},
["Tendenza Discendente"] = {
439467,
439468,
439474,
},
["Reliquia Cercatrice Antica"] = {
439470,
439690,
459086,
459087,
459088,
459089,
459090,
459091,
},
["Apprendi incantesimo: Felice"] = {
439475,
},
["Apprendi incantesimo: Chelio"] = {
439477,
},
["Apprendi Incantesimo: Pinzia"] = {
439478,
},
["[DNT] Failsafe Match Teleport (OJF)"] = {
439487,
},
["Void Beam - Cosmetic [DNT]"] = {
439489,
443690,
444512,
},
["Apprendi Giocattolo: Segnale di Pericolo"] = {
439490,
},
["[DNT] Maintain Teleport and Ride Aura"] = {
439499,
},
["Interact Blocker [DNT]"] = {
439508,
453354,
},
["Abbondanza del Capitano"] = {
439511,
},
["[DNT] Cancel Pandaria Event Shard"] = {
439514,
},
["Evocazione: Traccia d'Ombra"] = {
439515,
439516,
443460,
1240990,
},
["Zanne Gemelle"] = {
439518,
439520,
450162,
1272139,
},
["Passo Sinergico"] = {
439522,
439534,
439983,
439985,
439989,
440049,
440153,
441381,
441384,
},
["Disfatta del Vespro"] = {
439523,
},
["Ala Volteggiante"] = {
439524,
439586,
},
["Crescita Fiorente"] = {
439528,
},
["Boccioli Simbiotici"] = {
439530,
},
["Viticci Succhiasangue"] = {
439531,
},
["Update Interactions [DNT]"] = {
439532,
440454,
},
["[DNT] Fog Beast Green Visual"] = {
439537,
},
["Scansione Attiva"] = {
439538,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Player Detected - 1. Ping Area Trigger Creator"] = {
439541,
},
["Ammutinamento!"] = {
439544,
},
["Web Blades"] = {
439547,
},
["Guida Veicolo e Cambio Reazione"] = {
439550,
},
["Reverse Cast Ride Seat 1 (DEMON CREATOR) - Unique"] = {
439551,
},
["Signore del Saccheggio"] = {
439552,
},
["Senso del Dovere"] = {
439556,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Goblin Detect Kick"] = {
439557,
},
["Nube di Spore Infettive"] = {
439561,
442372,
442381,
},
["Pit Lord - Cosmetic - Portal"] = {
439562,
441337,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Player Detected - INSIDE POI 2. PING BACK TO VEHICLE"] = {
439563,
},
["Periodic duck despawn [DNT]"] = {
439564,
},
["Rovente!"] = {
439565,
},
["Forgia delle Rune"] = {
439568,
},
["Residuo Divoratore"] = {
439569,
450905,
1252064,
1252065,
},
["Residuo Vorace"] = {
439570,
450903,
},
["Residuo Affamato"] = {
439571,
450904,
},
["Lanciatore di Bengala Sentinella"] = {
439572,
439573,
},
["Pugnali del Nexus"] = {
439576,
440149,
440197,
1245219,
1245240,
1245241,
1245242,
1245291,
1246203,
1250849,
1250850,
1250853,
1250854,
1250855,
1250938,
},
["Oratori Silenziati"] = {
439577,
457144,
},
["Nebbia Cremisi"] = {
439579,
440063,
},
["Wild Magic [DNT]"] = {
439580,
},
["Risucchio Energia Periodico"] = {
439582,
},
["[DNT] Can Start Q01/02 Conversation"] = {
439583,
},
["Richiamo Golem"] = {
439584,
},
["[DNT] Start Q01/02 Conversation"] = {
439585,
},
["Impollinazione, Immolazione"] = {
439592,
},
["[DNT] Flamethrower Trigger"] = {
439593,
},
["Raccolta Lanciafiamme"] = {
439596,
},
["Amico delle Api"] = {
439597,
},
["Assegnazione"] = {
439602,
},
["[DNT] Flamethrower Visual"] = {
439603,
},
["Nebbia Verde"] = {
439604,
},
["Flower Cosmetic"] = {
439609,
450701,
450702,
450703,
450704,
450705,
},
["Dispiegamento Feromoni"] = {
439610,
},
["Richiamo delle Forze"] = {
439611,
439612,
439613,
439614,
},
["[DNT]Valdrakken Citizen Kill Credit Spell"] = {
439615,
},
["Gemma del Ricordo Depredata"] = {
439619,
},
["[DNT] Hit Reaction - VFX - Damage"] = {
439620,
},
["Lacerazione dell'Ombra"] = {
439621,
439686,
439687,
},
["Lancia-Ragnatele"] = {
439628,
440695,
},
["[DNT] Hit Confirmation - VFX - Damage"] = {
439631,
},
["[DNT] Hit Reaction - VFX - Poison"] = {
439633,
},
["Set: Stracci del Bucaniere Temerario"] = {
439634,
},
["[DNT] Hit Reaction - VFX - Knockback"] = {
439636,
},
["Ombra Echeggiante"] = {
439637,
439647,
439746,
439752,
447254,
1227006,
1227010,
},
["[DNT] Hit Reaction - VFX - Stun"] = {
439638,
},
["[DNT] Hit Reaction - VFX - Pull"] = {
439639,
},
["[DNT] Hit Reaction - VFX - Slow"] = {
439641,
},
["[DNT] Hit Reaction - VFX - Silence"] = {
439642,
},
["Processo di Eliminazione"] = {
439644,
439646,
439763,
439764,
},
["Thrall Leap [DNT]"] = {
439653,
439656,
},
["Distorsione d'Ombrofuoco"] = {
439658,
439660,
},
["Summon Lilian [DNT]"] = {
439662,
},
["Summon Y'tekhi [DNT]"] = {
439664,
},
["Maintain Lilian + Y'tekhi Guardians [DNT]"] = {
439665,
},
["Stormrook Takeoff [DNT]"] = {
439666,
},
["Idolo di Ferro Indistruttibile"] = {
439669,
439837,
439883,
440997,
452727,
458046,
458939,
458940,
458941,
458942,
458943,
458945,
458946,
458947,
458948,
458949,
458951,
458952,
458953,
458954,
458955,
},
["Evocazione: Miral Zampaletale"] = {
439675,
439676,
},
["[DNT] Timerunning Test Spell"] = {
439677,
},
["[DNT] Summon Test Aura 2"] = {
439678,
},
["[DNT] Return to Dragonriding Tutorial"] = {
439679,
},
["Araldo del Vespro"] = {
439692,
439695,
439696,
439697,
},
["[DNT] Hit Reaction - Camera Shake - Extra Small"] = {
439699,
},
["[DNT] Hit Reaction - Camera Shake - Small"] = {
439700,
},
["[DNT] Catch"] = {
439701,
},
["Missili del Vuoto"] = {
439702,
439706,
439730,
1282109,
1282112,
},
["Bismuto"] = {
439705,
},
["Aqirite"] = {
439707,
},
["Grinfiaferro"] = {
439708,
},
["Bismuto Ricco"] = {
439709,
},
["Aqirite Ricca"] = {
439710,
},
["Grinfiaferro Ricco"] = {
439711,
},
["Vena di Bismuto"] = {
439712,
},
["Vena di Aqirite"] = {
439713,
},
["Vena di Grinfiaferro"] = {
439714,
},
["Bismuto Cristallizzato"] = {
439715,
},
["Aqirite Cristallizzata"] = {
439716,
},
["Grinfiaferro Cristallizzato"] = {
439717,
},
["Bismuto Piangente"] = {
439718,
},
["Aqirite Piangente"] = {
439719,
},
["Grinfiaferro Piangente"] = {
439720,
},
["Bismuto Esplosivo"] = {
439721,
},
["Aqirite Esplosiva"] = {
439722,
},
["Grinfiaferro Esplosivo"] = {
439723,
},
["Bismuto Mimetizzato"] = {
439724,
},
["Aqirite Mimetizzata"] = {
439725,
},
["Grinfiaferro Mimetizzato"] = {
439726,
},
["Bismuto Avvolto da Ragnatele"] = {
439727,
},
["Aqirite Avvolta da Ragnatele"] = {
439728,
},
["Grinfiaferro Avvolto da Ragnatele"] = {
439729,
},
["Tema Ricco"] = {
439735,
},
["Tema Vena"] = {
439736,
},
["Tema Cristallizzato"] = {
439737,
},
["Tema Piangente"] = {
439738,
},
["Tema Esplosivo"] = {
439739,
},
["Tema Mimetizzato"] = {
439740,
},
["Tema Avvolto da Ragnatele"] = {
439741,
},
["Sovraccarico Cristallizzato"] = {
439742,
},
["Sovraccarico Piangente"] = {
439743,
},
["Sovraccarico Depositi Avvolti da Ragnatele"] = {
439747,
},
["Aurora"] = {
439760,
},
["Silken Tomb"] = {
439762,
439769,
439835,
439846,
439847,
440665,
441929,
},
["Rimozione Equipaggiamento"] = {
439772,
},
["Razzia Telata"] = {
439794,
439795,
445494,
},
["Caduta Rallentata"] = {
439802,
},
["[DNT] Celormu Up"] = {
439803,
},
["[DNT] Celormu Down"] = {
439804,
},
["Discorso con Vanathia"] = {
439805,
},
["[DNT] Restart Tutorial"] = {
439806,
},
["[DNT] Restart Tutorial No Breadcrumb"] = {
439807,
},
["[DNT] Archaios is Alive"] = {
439810,
},
["Spruzzo Erosivo"] = {
439811,
440191,
448887,
448888,
451471,
451479,
451499,
},
["Prole Infestata"] = {
439812,
439815,
439817,
455284,
455373,
459658,
},
["Tomba di Seta"] = {
439813,
439814,
439825,
439827,
439829,
439852,
439865,
439869,
439932,
439934,
439935,
440229,
},
["Sventolamento Torcia"] = {
439816,
},
["Candela di Sangue Nero"] = {
439819,
},
["[DNT] Push Essence Tutorial"] = {
439828,
},
["Miasma Insanguinato"] = {
439832,
1305735,
1305745,
1305769,
1305778,
},
["Zucca A Depredata"] = {
439833,
441446,
},
["Risposta Gelida"] = {
439834,
439836,
439840,
},
["Zucca B Depredata"] = {
439839,
},
["Zucca C Depredata"] = {
439844,
},
["Gemme del Ricordo Depredate"] = {
439849,
},
["[DNT] Storm Sudden Death Aura - Intensity One"] = {
439850,
439936,
},
["[DNT] Storm Sudden Death Aura"] = {
439853,
439909,
439937,
439938,
},
["Vecchio Scarpone Depredato"] = {
439855,
},
["Fulmine Violento"] = {
439856,
1257565,
1257566,
1257569,
1257576,
},
["Sermone Oscuro"] = {
439857,
439858,
439861,
1301145,
1301146,
1301155,
},
["[DNT] Push Thread Tutorial"] = {
439863,
},
["[DNT] Scare Spiderlings"] = {
439864,
},
["Elementale Arrabbiato"] = {
439866,
},
["Caccia a Cielo Aperto"] = {
439868,
},
["Perseveranza del Cacciaselve"] = {
439874,
},
["KC: Tab News Delivered [DNT]"] = {
439876,
},
["KC: Bosh [DNT]"] = {
439877,
},
["KC: Tab Cleared [DNT]"] = {
439878,
},
["KC: Innkeeper [DNT]"] = {
439879,
},
["Fioritura Resiliente"] = {
439880,
},
["[DNT] Reverse Cast Mirror Image"] = {
439881,
},
["Rete di Radici"] = {
439882,
439887,
439888,
},
["Infusione Strategica"] = {
439890,
439891,
},
["Bombing Credits [DNT]"] = {
439892,
},
["Vortice Intrappolante"] = {
439895,
},
["[DNT] Client Scene: Brinthe Becomes High Speaker"] = {
439896,
465025,
},
["Evocazione: Trivellatore delle Caverne a Due Teste"] = {
439898,
},
["Portale Vermigeno"] = {
439899,
439900,
},
["Passo Fiorito"] = {
439901,
439902,
},
["KC: Shalea [DNT]"] = {
439906,
},
["KC: Valyka [DNT]"] = {
439907,
},
["KC: Svart [DNT]"] = {
439908,
},
["KC: Coal Delivered [DNT]"] = {
439910,
},
["KC: Tools Delivered [DNT]"] = {
439911,
},
["[DNT] Storm Sudden Death Aura - Intensity Two"] = {
439912,
},
["[DNT] Storm Sudden Death Aura - Intensity Three"] = {
439913,
},
["Guida del Verme"] = {
439914,
439916,
439923,
439925,
},
["[DNT] Storm Sudden Death Aura - Intensity Four"] = {
439915,
},
["Pugnale Letale"] = {
439919,
},
["Arma Predefinita"] = {
439921,
},
["Mannaia di Ferro Insanguinata"] = {
439922,
},
["Spadone Calcificato"] = {
439924,
},
["Potenza del Cacciaselve"] = {
439926,
},
["Sciabola d'Acciaio Nero"] = {
439927,
},
["Sigillo Dorato del Signore del Saccheggio"] = {
439928,
},
["Legame con la Natura"] = {
439929,
},
["Stocco Fine del Signore del Saccheggio"] = {
439930,
},
["Sciabola d'Argento del Signore del Saccheggio"] = {
439931,
},
["Ascia Tagliacollo del Signore del Saccheggio"] = {
439933,
},
["Passo Ombrale"] = {
439940,
439941,
440417,
440418,
},
["Scudo d'Espulsione"] = {
439948,
440739,
},
["Fucile del Signore del Saccheggio"] = {
439949,
},
["Cannone di Rame"] = {
439950,
},
["Archibugio Multiplo Meraviglioso"] = {
439951,
},
["Pistola Predefinita"] = {
439952,
},
["Decoy_OLD [DNT]"] = {
439957,
},
["[DNT] Niffen Clone"] = {
439962,
443289,
455579,
},
["Missioni Giornaliere: Approdo del Leone"] = {
439963,
439965,
},
["Missioni Giornaliere: Presidio del Dominio"] = {
439964,
439966,
},
["Missioni Giornaliere: Klaxxi"] = {
439967,
439969,
},
["[DNT] Reverse Cast Copy Brann"] = {
439968,
},
["[DNT] Undead Clone Shimmer"] = {
439970,
},
["Missioni giornaliere: Ordine della Serpe delle Nubi"] = {
439972,
439973,
},
["Missioni Giornaliere: Isola Senza Tempo"] = {
439974,
439975,
},
["Missioni Giornaliere: Isola del Tuono"] = {
439976,
439977,
439978,
439979,
},
["Evocazione: Clone Zombi"] = {
439980,
},
["Barriera Infuocata"] = {
439984,
},
["Pioggia Fiammante"] = {
439986,
440000,
},
["[DNT] Free Priest"] = {
439993,
},
["Evocazione: Fondalio"] = {
439994,
439999,
},
["Ragnatele Vincolanti"] = {
440001,
464748,
},
["Motore Fantastico"] = {
440003,
},
["Febbre del Sangue"] = {
440005,
440769,
},
["Pioggia Terrigena"] = {
440007,
440101,
440102,
},
["Sguardo della Pace"] = {
440008,
440016,
},
["Spazzola Impolverata"] = {
440009,
},
["Blood Burst [DNT]"] = {
440011,
},
["[DNT] Priest Follow"] = {
440017,
},
["Rimuovi-Tela"] = {
440018,
},
["Beguiling Lure Aura [DNT]"] = {
440024,
},
["Esca Ammaliante"] = {
440025,
},
["[DNT] Barrel Explosion - Cancel"] = {
440029,
},
["Stretta Tenace"] = {
440033,
440035,
},
["Reduced Wild Wallop Damage [DNT]"] = {
440038,
},
["Crudeltà di Xalan"] = {
440040,
},
["Anima Annerita"] = {
440043,
441638,
445731,
445736,
},
["Ferocia di Xalan"] = {
440044,
},
["Marchio di Peroth'arn"] = {
440045,
},
["Marchio di Xavius"] = {
440046,
},
["Attività Risvegliata Settimanale"] = {
440047,
},
["Rituali dei Furiatorva"] = {
440048,
},
["Strategie dei Cuorcupo"] = {
440051,
},
["Semi della Disfatta"] = {
440055,
},
["Maledizione del Satiro"] = {
440057,
442804,
},
["Aura della Debilitazione"] = {
440059,
449587,
},
["Resilienza di Zevrim"] = {
440065,
},
["Progetto di Malazampa"] = {
440070,
},
["Remove Validation [DNT]"] = {
440075,
},
["[DNT] Pet Test"] = {
440076,
},
["Miele Melmoso"] = {
440082,
440087,
441171,
441179,
449702,
},
["Borsa Grande di Emblemi Onirici del Draco"] = {
440088,
},
["Passo di Scisto"] = {
440099,
440100,
},
["Borsello Grande di Emblemi Risvegliati del Draghetto"] = {
440103,
},
["Flight Aura [DNT]"] = {
440115,
460471,
1215271,
1256804,
},
["Costituzione Armoniosa"] = {
440116,
},
["Germogli Gemelli"] = {
440117,
},
["Rampicanti Vigorosi"] = {
440119,
},
["[DNT] Desecrated Ground"] = {
440125,
},
["Consacrazione Terreno"] = {
440126,
},
["[DNT] Command Priest Override Aura"] = {
440127,
},
["[DNT] Consecrate Ground"] = {
440128,
},
["Falcetti di Ghiaccio"] = {
440129,
440132,
440135,
440136,
440145,
440218,
440234,
440238,
},
["[DNT] Call Priest"] = {
440133,
},
["Marinata al Miele"] = {
440134,
440138,
440140,
440141,
463746,
},
["Web Muck"] = {
440142,
440144,
},
["[DNT] Fire Impact Visual"] = {
440146,
},
["Esplosione di Ferrofuso"] = {
440152,
449750,
},
["[DNT] Parrot Glider"] = {
440155,
},
["[DNT] Fall - Land- Explosion - Parrot"] = {
440157,
},
["Pozza di Sangue Nerubiano"] = {
440165,
},
["Glifo - Urto di Silfaglia"] = {
440170,
},
["Raccoglitore di Spore"] = {
440173,
440174,
},
["Impatto Sconsiderato"] = {
440178,
},
["Potenziamento Cristallino"] = {
440183,
},
["Dammi il Cinque!"] = {
440186,
440198,
440199,
447014,
447015,
447459,
447463,
447505,
447534,
458653,
},
["[DNT] Player Vehicle Aura - Parrot"] = {
440190,
},
["Erosione Persistente"] = {
440193,
463428,
},
["[DNT] Ping Portal"] = {
440201,
},
["Linea di Bombardamento"] = {
440203,
},
["Notes Event Started Ping [DNT]"] = {
440209,
},
["[DNT] Summon Lava Slug"] = {
440211,
},
["Corrosione Ragnatela"] = {
440214,
},
["Veleno Orripilante"] = {
440215,
},
["Morte Apparente (No Animazione, Auto)"] = {
440216,
},
["[DNT] Juiced Up"] = {
440223,
440536,
},
["[DNT] Nature Beam"] = {
440228,
445267,
},
["Vecchio Scarpone"] = {
440230,
},
["[DNT] Air Root Then Boost"] = {
440237,
},
["Ricoperto di Ragnetti"] = {
440239,
},
["Liberazione dalla Ragnatela"] = {
440240,
},
["[DNT]Survey the Surveyors Kill Credit"] = {
440241,
},
["Event Ended Ping [DNT]"] = {
440242,
},
["<DNT> Despawn"] = {
440243,
1245460,
1287695,
},
["Carriola"] = {
440244,
},
["Scopa"] = {
440245,
1242527,
},
["Rete dei Coboldi"] = {
440248,
445925,
},
["Glifo - Lancia del Bastione"] = {
440250,
},
["Glifo - A Caccia"] = {
440251,
},
["Glifo - Carne alla Fiamma"] = {
440255,
},
["Glifo - Decreto Elisio"] = {
440256,
},
["Glifo - Giochi Mentali"] = {
440257,
},
["Glifo - Arto di Abominio"] = {
440258,
},
["Glifo - Chakram della Morte"] = {
440261,
},
["Glifo - Potere Mutevole"] = {
440262,
},
["Glifo - Scintilla Radiante"] = {
440264,
},
["Glifo - Armi dell'Ordine"] = {
440265,
},
["Glifo - Rintocco Divino"] = {
440267,
},
["Glifo - Benedizione delle Stagioni"] = {
440268,
},
["Glifo - Rimprovero Rimbombante"] = {
440270,
},
["Glifo - Sepsi"] = {
440272,
},
["Glifo - Flagellazione"] = {
440275,
},
["Glifo - Ondata Primordiale"] = {
440276,
},
["Glifo - Putrefazione d'Anima"] = {
440278,
},
["Apertura Grata"] = {
440280,
},
["Piastre Runiche"] = {
440282,
440289,
440290,
},
["Glifo - Convocazione degli Spiriti"] = {
440286,
},
["Glifo - Sciame Adattivo"] = {
440287,
},
["Ululato Potenziante"] = {
440288,
},
["Peculiar Fungi"] = {
440294,
},
["Funghi Peculiari - Ispezionati"] = {
440298,
},
["Alchemy Event Started Ping [DNT]"] = {
440303,
},
["Scariche dell'Ombra"] = {
440308,
},
["Esfiltrazione"] = {
440320,
},
["Evocazione: Dispositivo di Veleno 01"] = {
440322,
440323,
440325,
},
["Dono di Xal'atath"] = {
440328,
1216944,
1221061,
1221063,
},
["Pergamena Senza Tempo dell'Intelletto"] = {
440354,
},
["Pergamena Senza Tempo della Fermezza"] = {
440355,
},
["[DNT] Tank"] = {
440356,
},
["Sfogo Arcano"] = {
440357,
441312,
},
["[DNT] Assist"] = {
440358,
},
["Pergamena Senza Tempo della Selva"] = {
440361,
},
["Pergamena Senza Tempo dell'Urlo di Battaglia"] = {
440364,
},
["Visione Potenziata"] = {
440365,
},
["Sparabanane di Gug Dughem"] = {
440369,
440374,
},
["Visioni Infuse di Spore"] = {
440371,
440379,
},
["Sminuzzamenti del Vuoto"] = {
440377,
440403,
440407,
440413,
440521,
440566,
453683,
},
["Esplosione Infusa di Spore"] = {
440378,
},
["Elekk Rosa: Veicolo"] = {
440382,
},
["Spruzzo di Polvere di Sferzafungo"] = {
440383,
},
["Copertura di Polvere di Sferzafungo"] = {
440385,
},
["[DNT] Storm Sudden Death Aura - V2"] = {
440392,
},
["Vantaggio del Corridore nel Tempo"] = {
440393,
},
["Carica dell'Elekk Rosa"] = {
440394,
},
["Tainted"] = {
440404,
440405,
},
["[DNT] Negatively Charged"] = {
440410,
},
["Guida dell'Elekk Rosa"] = {
440415,
440423,
},
["Shunpo d'Ombra"] = {
440419,
440425,
440434,
440437,
},
["Paranoia Oscura"] = {
440420,
441285,
441286,
441391,
},
["Dose Sperimentale"] = {
440421,
440435,
442526,
442659,
442660,
},
["[DNT]Red Flower Kill Credit Spell"] = {
440428,
},
["Costume Corretto"] = {
440429,
443348,
},
["[DNT]Blue Flower Kill Credit Spell"] = {
440430,
},
["[DNT]Green Flower Kill Credit Spell"] = {
440431,
},
["[DNT]Bronze Flower Kill Credit Spell"] = {
440432,
},
["[DNT]Black Flower Kill Credit Spell"] = {
440433,
},
["Force Cast Ceaseless Flame [DNT]"] = {
440441,
},
["Forza Lancio Piropugno"] = {
440443,
},
["Mangiatore di Anime di Zovaal"] = {
440444,
},
["Sblocco Terrigeno"] = {
440450,
440463,
},
["Evidence Credit [DNT]"] = {
440455,
},
["Kobold Mini-boss Jump Charge Approach [DNT]"] = {
440457,
},
["[PH] Rescuing"] = {
440461,
},
["Web Beam - Left Hand [DNT]"] = {
440464,
},
["Hide and Seek Ping (DNT)"] = {
440465,
448535,
468333,
468334,
468335,
1303782,
1305355,
},
["Terrore di Morte"] = {
440466,
440469,
},
["Pugnale Brinato"] = {
440468,
441295,
441305,
},
["Web Beam - Right Hand [DNT]"] = {
440475,
},
["[DNT] Kill Credit - Provide Rations"] = {
440478,
},
["[DNT] Investigate Override Aura"] = {
440480,
},
["Teleport + Kill Credit [DNT]"] = {
440482,
},
["Evocazione: Scarabeo Nerubiano"] = {
440485,
},
["[DNT] Investigate Fail Ping"] = {
440500,
456315,
},
["Eruzione Impalante"] = {
440503,
440504,
},
["Spuntone Impalante"] = {
440507,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe Ingress 1 Taxi"] = {
440512,
},
["<DNT> Start Conversation>"] = {
440515,
},
["Tasca d'Aaria"] = {
440516,
},
["[DNT] Air Pocket Visuals"] = {
440517,
},
["<DNT> Play Scene"] = {
440518,
441593,
442155,
444955,
446026,
446855,
446875,
448196,
},
["Trovato!"] = {
440525,
448799,
},
["<DNT> Phase Shift"] = {
440530,
1226958,
},
["Scaglia del Risveglio"] = {
440532,
440537,
440572,
440573,
},
["Fire Blink Visual [DNT]"] = {
440534,
440540,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe Ingress - FPath Version"] = {
440535,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 1 Ingress - Teleport Version [DNT]"] = {
440539,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 2 Ingress - Teleport Version [DNT]"] = {
440541,
},
["Ape di Fuoco"] = {
440544,
440546,
440548,
440565,
440568,
},
["PvP Carico di Rifornimenti Aperto - Vittoria Alleanza"] = {
440545,
},
["PvP Carico di Rifornimenti Aperto - Vittoria Orda"] = {
440547,
},
["Possesso Rifornimenti"] = {
440550,
},
["Kobold Lt Death Ping [DNT]"] = {
440554,
},
["Evocazione: Esca per Kobyss"] = {
440555,
},
["<DNT> Anduin Follow"] = {
440556,
440559,
},
["<DNT> Send Anduin to Turn in Spot"] = {
440570,
},
["Volatile Nerubiano"] = {
440571,
},
["Sblocco Mascotte WOTLK"] = {
440575,
},
["Squarcio Abissale"] = {
440576,
440577,
},
["Sblocco Cavalcatura WOTLK"] = {
440578,
},
["Towing Egg Movement Check [DNT]"] = {
440582,
443462,
},
["[DNT] Drop Loot In Place"] = {
440587,
},
["Annullamento Colore Schermata"] = {
440590,
1217175,
1224574,
1225230,
1235414,
1236166,
1247531,
1251590,
1289861,
1289862,
},
["Presenza Acre"] = {
440607,
440608,
445281,
},
["[DNT] Positively Charged"] = {
440611,
},
["Cauldron as Spell Focus (DNT)"] = {
440612,
},
["[DNT]Intel Report Kill Credit Spell"] = {
440614,
},
["Missile di Ragnatela"] = {
440619,
},
["Torre della Luce"] = {
440621,
},
["Luce di Lampada"] = {
440635,
442048,
},
["Evocazione: Sangue Nero"] = {
440644,
},
["Lucciole di Fuoco"] = {
440645,
440646,
442055,
},
["Tentativi ed Errori"] = {
440647,
},
["Ordini"] = {
440649,
},
["Completamento Tracciamento Missione"] = {
440654,
},
["Potenziato!"] = {
440655,
},
["Visione Perfetta"] = {
440661,
},
["Misure Preventive"] = {
440662,
},
["Salvare la Situazione"] = {
440669,
458650,
},
["Piume Divine"] = {
440670,
},
["Profilassi"] = {
440671,
},
["Nessuno Spreco di Tempo"] = {
440681,
},
["[DNT] Holding Mug"] = {
440682,
},
["Pink Elekk Aura Cancel"] = {
440686,
},
["Raffica di Miele"] = {
440687,
},
["[DNT]Emberthal Turn-in Conversation Aura"] = {
440688,
},
["Bombardamento Alchemico"] = {
440691,
440694,
},
["Combinazione Pietra del Nulla"] = {
440698,
},
["Arcane Spell Visual"] = {
440706,
},
["Arcane Spell Visual 2"] = {
440708,
},
["Balista"] = {
440714,
1244182,
1244213,
1244615,
1254395,
1254396,
},
["Bacchetta della Sintonizzazione"] = {
440716,
445550,
},
["Protezione Vicina"] = {
440717,
},
["[DNT] Node Kill Credit"] = {
440718,
1232053,
},
["Brinthe Takeoff [DNT]"] = {
440719,
},
["Nodo d'Allineamento"] = {
440723,
440736,
440737,
},
["Bende Raccolte"] = {
440729,
},
["Scaffali Sicuri"] = {
440732,
},
["Scaffali Instabili"] = {
440733,
},
["Aumento Modificatore d'Aspetto"] = {
440735,
},
["Circostanze Previste"] = {
440738,
},
["[DNT] Cancel Beckon Conversation"] = {
440740,
},
["Vista Doppia"] = {
440742,
},
["Piegafato"] = {
440743,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Decoy Detected - 1. Ping Area Trigger Creator"] = {
440750,
},
["[DNT] Void Zone - Grant Experience - Pirate Loot"] = {
440758,
},
["Teletrasporto: Qualche Luogo"] = {
440765,
446148,
},
["Sicurezza Garantita"] = {
440766,
},
["Trascinamento in Salvo"] = {
440767,
440770,
},
["Corsa Verso Casa di Alekk"] = {
440787,
},
["Arsenale: Armamenti Toccati dal Vuoto"] = {
440797,
},
["[DNT] Wenren Helped Kill Credit"] = {
440799,
},
["Abbattimento Oscuro"] = {
440800,
440801,
454762,
457818,
458117,
458183,
},
["Frantumazione della Fenditura Oscura"] = {
440805,
440806,
440807,
458849,
458850,
},
["Evocazione: Chiave"] = {
440808,
440811,
},
["Portatore di Pergamene"] = {
440814,
},
["No NPC Damage Below 100%"] = {
440816,
},
["Sparo della Scialuppa"] = {
440819,
},
["Filo dell'Esperienza"] = {
440831,
443196,
443206,
443215,
452592,
452600,
452608,
452616,
},
["Gentilezza di Chi-Ji"] = {
440834,
440839,
},
["Rabbia Sprezzante"] = {
440849,
},
["[DNT] Unlearn Timerunning Utility Spells"] = {
440850,
},
["Pergamena Senza Tempo del Caos"] = {
440851,
},
["Pergamena Senza Tempo della Potenza Mistica"] = {
440852,
},
["Preghiera della Disperazione Purificata"] = {
440853,
},
["Preghiera del Dubbio Purificato"] = {
440854,
},
["Preghiera della Paura Purificata"] = {
440855,
},
["Scudo del Gelo"] = {
440857,
},
["Pipe Cap [DNT]"] = {
440863,
},
["Apparizione Lucchetto Runico"] = {
440866,
},
["Cancello Principale dei Nerub'ar"] = {
440867,
},
["Fauci Spalmanti"] = {
440869,
},
["Aura di Sbarramento"] = {
440871,
440894,
},
["Put Me in the Water Aura [DNT]"] = {
440872,
440979,
},
["Santuario dei Nerub'ar"] = {
440875,
},
["Pioggia di Miele"] = {
440876,
440880,
440881,
440887,
},
["Kill Trigger"] = {
440877,
},
["Caserma dei Nerub'ar"] = {
440878,
},
["Ponte dei Nerub'ar"] = {
440879,
},
["Corsa ai Cunicoli"] = {
440889,
440890,
440893,
440960,
},
["[DNT] Mount Up Kill Credit"] = {
440901,
},
["[DNT] Advance Objective and Start Client Scene"] = {
440902,
},
["Mettimi in Acqua"] = {
440905,
440980,
},
["[DNT] Fearbreaker Aura"] = {
440907,
443627,
},
["Camere Evolutive dei Nerub'ar"] = {
440908,
},
["Phase: Murmuring Guards [DNT]"] = {
440909,
},
["Sala dell'Opulenza dei Nerub'ar"] = {
440910,
},
["Pozze di Sangue dei Nerub'ar"] = {
440911,
},
["Caos Senza Tempo"] = {
440916,
},
["Fist Weapons [DNT]"] = {
440918,
},
["Tocco Senza Tempo"] = {
440920,
},
["Campo di Ghiaccio"] = {
440933,
},
["Presa del Gelo"] = {
440939,
},
["Violenza Purificata"] = {
440940,
},
["Raffinamento Chitina - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
440942,
},
["Raffinamento Chitina - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
440943,
},
["Set: Piastre del Vendicatore Sacro"] = {
440944,
},
["Set: Sete del Culto Abissale"] = {
440946,
},
["Set: Uniforme d'Onice Igneo"] = {
440947,
},
["Imprigionato nella Pietra"] = {
441779,
},
["Set: Paramenti della Rinascita di Ela'lothen"] = {
440948,
},
["Set: Fiamme del Blasfemo Aldrachi"] = {
440949,
},
["Set: Completo del Guardiano Shandaren"] = {
440950,
},
["Set: Gioielli della Chiamata della Tentazione"] = {
440952,
},
["Set: Trofei del Campione Fanatico"] = {
440953,
},
["Set: Esoscheletro Forgiato nell'Anima Avvolta"] = {
440954,
},
["Set: Vessillo del Magistro Sin'dorei"] = {
440955,
},
["Set: Scaglie dell'Incettatore d'Oro"] = {
440956,
},
["Set: Mimetizzazione del Cacciatore Nubetetra"] = {
440957,
},
["Set: Imminenza del Discepolo di Krag'wa"] = {
440958,
},
["Arsenale: Armamenti del Vendicatore Sacro"] = {
440959,
},
["Arsenale: Segreti del Culto Abissale"] = {
440961,
},
["Arsenale: Lame d'Onice Igneo"] = {
440962,
},
["Arsenale: Benedizioni della Rinascita"] = {
440963,
},
["Arsenale: Lame del Blasfemo Aldrachi"] = {
440964,
},
["Arsenale: Arsenale del Guardiano Shandaren"] = {
440965,
},
["Arsenale: Strumenti della Chiamata della Tentazione"] = {
440966,
},
["Arsenale: Aggressione del Campione Fanatico"] = {
440967,
},
["Arsenale: Armamenti Forgiati nell'Anima Avvolta"] = {
440968,
},
["Arsenale: Incantamento del Magistro Sin'dorei"] = {
440969,
},
["Arsenale: Tesoro dell'Incettatore d'Oro"] = {
440970,
},
["Arsenale: Preferenza del Cacciatore Nubetetra"] = {
440971,
},
["Arsenale: Attrezzi del Discepolo di Krag'wa"] = {
440973,
},
["Candela Sciolta"] = {
440974,
},
["Affilatura Coltello"] = {
440977,
1223388,
},
["Destroy Fish On Abandon [DNT]"] = {
440982,
},
["Attacco: Freccia Brinosa"] = {
440983,
},
["Respinta dell'Ordine della Notte"] = {
440984,
440985,
440986,
},
["Cosmetic - EmoteWave Sitting"] = {
440988,
},
["Vitalità da Veterano"] = {
440993,
},
["Impulso Avvelenato"] = {
440999,
441145,
},
["Guardami!"] = {
441002,
1260813,
},
["Trasporto Mantello"] = {
441006,
},
["Trasporto Guanti"] = {
441007,
},
["Trasporto Dispositivo dei Titani"] = {
441009,
},
["Holding Weapons [DNT]"] = {
441013,
},
["Feromoni Fortificanti"] = {
441015,
},
["Feromoni Berserker"] = {
441016,
},
["Feromoni Rancidi"] = {
441019,
441021,
},
["Catene del Lampionaio"] = {
441020,
},
["Lampionaio"] = {
441022,
464575,
},
["Feromoni Nerubiani"] = {
441023,
441428,
441430,
441507,
441508,
441690,
441696,
441700,
},
["Dressing [DNT]"] = {
441025,
},
["Consegna Mantello"] = {
441026,
},
["Consegna Guanti"] = {
441027,
},
["Consegna Dispositivo dei Titani"] = {
441029,
441854,
},
["Bottiglia Depredata"] = {
441031,
},
["Deliver Cinderbrew KC [DNT]"] = {
441034,
},
["[DNT] Create Cinderbrew Sampler"] = {
441036,
},
["Feromoni Instabili"] = {
441037,
441038,
441039,
441040,
},
["Odio Purificato"] = {
441046,
},
["Orgoglio Purificato"] = {
441048,
},
["Rabbia Purificata"] = {
441050,
},
["Giubba Marchiata con Rune"] = {
441051,
},
["Tiracalci Marchiati con Rune"] = {
441052,
},
["Guardamani Marchiati con Rune"] = {
441053,
},
["Cappuccio Marchiato con Rune"] = {
441054,
},
["Coprigambe Marchiati con Rune"] = {
441055,
},
["Coprispalle Marchiati con Rune"] = {
441056,
},
["Fusciacca Marchiata con Rune"] = {
441057,
},
["Antibracci Marchiati con Rune"] = {
441058,
},
["Pettorale Corazzato Inciso con Glifi"] = {
441059,
},
["Stivalacci Incisi con Glifi"] = {
441060,
},
["Guanti Lunghi Incisi con Glifi"] = {
441061,
},
["Maschera Incisa con Glifi"] = {
441062,
},
["Cosciali Incisi con Glifi"] = {
441063,
},
["Spalline Incise con Glifi"] = {
441064,
},
["Cinta Incisa con Glifi"] = {
441065,
},
["Avambracci Incisi con Glifi"] = {
441066,
},
["[DNT] Cancel Stealth"] = {
441071,
},
["Magnete dei Ricordi"] = {
441075,
441078,
441095,
},
["Tamburi Eterni"] = {
441076,
},
["Fiala del Corridore nel Tempo"] = {
441079,
},
["Recupero Gemma"] = {
441085,
441086,
453472,
453473,
},
["Scarica Magnetica"] = {
441098,
441101,
441104,
441105,
},
["[DNT]Send Event - Ping Kalecgos and Cindrethresh to Walk"] = {
441102,
},
["Lances Visual"] = {
441107,
},
["Fiasca del Potere del Corridore nel Tempo"] = {
441108,
},
["Fiasca di Salute del Corridore nel Tempo"] = {
441109,
},
["Strategie Antiche"] = {
441111,
},
["Dolcetto per Draco"] = {
441117,
1225965,
},
["Bapezuca"] = {
441119,
441123,
441344,
},
["Evocazione: Ragni in Faccia"] = {
441121,
},
["[DNT] Combat Section 1!"] = {
441122,
447530,
},
["Trillo della Prole Saziata"] = {
441131,
460613,
},
["Uovo Piccolo"] = {
441138,
444332,
452661,
453962,
457547,
},
["Weapon Visual [DNT]"] = {
441139,
},
["Lividi"] = {
441141,
},
["Uovo Medio"] = {
441142,
442723,
446400,
452664,
453968,
458956,
},
["Lama Invisibile"] = {
441144,
441146,
459485,
},
["Api?"] = {
441148,
},
["Buono di Nostwin"] = {
441154,
1225967,
},
["Risposta Normale Zeta-Zeta ZZ-01-47"] = {
441156,
},
["Risposta Brusca Zeta-Zeta ZZ-01-47"] = {
441158,
},
["Risposta BeepBoop Zeta-Zeta ZZ-01-47"] = {
441159,
},
["Pergamena d'Evocazione"] = {
441169,
},
["Uovo Grande"] = {
441174,
442691,
452665,
453969,
},
["Esca per Skardyn"] = {
441178,
441218,
441220,
},
["Frenesia Virtuosa"] = {
441197,
441198,
441199,
},
["Capo Squadriglia"] = {
441206,
},
["Martire Sacro"] = {
441207,
441208,
441209,
441210,
},
["Battaglia Estesa"] = {
441212,
},
["Versamento Bevanda"] = {
441214,
},
["Aura Pulsante"] = {
441217,
},
["Potere Deviato"] = {
441219,
},
["Study the Altar [DNT]"] = {
441223,
441349,
441350,
},
["Amico Tessitore"] = {
441227,
465376,
465720,
465721,
},
["Cosmetic - EmoteTalk Upper"] = {
441232,
441234,
},
["Codice: Probabilità di Critico"] = {
441236,
},
["Codice: Celerità"] = {
441237,
},
["Codice: Maestria"] = {
441238,
},
["Codice: Versatilità"] = {
441239,
},
["Campioni Gratuiti?"] = {
441242,
},
["Assedio Accanito"] = {
441246,
441248,
},
["Reset Combat [DNT]"] = {
441249,
},
["Specchi"] = {
441250,
},
["Kit per Riparazioni"] = {
441251,
446113,
},
["Volo Agile"] = {
441253,
},
["Miele Rinvigorente"] = {
441254,
441311,
441627,
441646,
},
["Kill Ping [DNT]"] = {
441258,
},
["Arpione di Ragnatela"] = {
441261,
},
["Boss Ping [DNT]"] = {
441262,
},
["Distrazioni Subdole"] = {
441263,
},
["Scatto d'Ira Gigante"] = {
441264,
},
["Creatura della Caverna"] = {
441267,
},
["Manto Statico"] = {
441269,
},
["Zap [DNT]"] = {
441271,
463861,
},
["Assalti a Sorpresa"] = {
441273,
},
["Assalti Disorientanti"] = {
441274,
},
["Coboldo Nascosto"] = {
441278,
},
["Coboldo Evocato"] = {
441279,
},
["Skardyn Evocato"] = {
441280,
},
["Catalyzing Froth"] = {
441291,
441293,
},
["[DNT] Burning Flames"] = {
441292,
441393,
},
["Incisione Piccone"] = {
441296,
},
["11.0 Z2 - Max Level - Ch 3 - Q02 - Detection Grace Period"] = {
441309,
},
["Ferita Lacerata"] = {
441314,
},
["Frenesia Balzante"] = {
441316,
441319,
441341,
441343,
},
["Extraction [DNT]"] = {
441317,
},
["Forma Impeccabile"] = {
441321,
441326,
},
["[DNT] Investigation Success"] = {
441322,
},
["[DNT] Vehicle Test Spell"] = {
441323,
},
["Ricordo di Grifone Dorato"] = {
441324,
},
["Viverna dei Venti Ricordata"] = {
441325,
},
["Veicolo Sedia della Locanda"] = {
441328,
},
["Uovo Delizioso"] = {
441330,
},
["Spawn Sound [DNT]"] = {
441331,
},
["[DNT] Attack2HL>CombatWound"] = {
441332,
},
["Spore Corrompenti"] = {
441333,
442694,
},
["Risveglio Esplosivo"] = {
441334,
},
["[DNT] Zarein Zaps Victims"] = {
441338,
},
["Mille Tagli"] = {
441346,
},
["Ira d'Ape Bestiale"] = {
441351,
441353,
},
["[DNT] Time Bubble"] = {
441356,
1241140,
},
["Ascolto del Canto"] = {
441358,
},
["Fremito Furente"] = {
441359,
},
["[DNT] Mechanohog Water Check"] = {
441361,
},
["Waterworks - Left Waterwheel Credit [DNT]"] = {
441363,
},
["Waterworks - Right Waterwheel Credit [DNT]"] = {
441364,
},
["Waterworks - Wax Right Destruction Credit [DNT]"] = {
441365,
},
["Propaganda dell'Ordine della Notte"] = {
441366,
},
["Raffica Lesta"] = {
441367,
459497,
},
["Stordito dalle Spore"] = {
441374,
},
["Barbiglio di Ghiaccio"] = {
441380,
441382,
441383,
441385,
},
["[DNT] 11.0 Z1 - Max Level - 10 - Post RTC (RPS)"] = {
441386,
441411,
},
["Veleno d'Ape"] = {
441394,
441397,
},
["Freddo Concentrato"] = {
441396,
441400,
441402,
},
["Senza Scrupoli"] = {
441398,
},
["Insidioso"] = {
441403,
},
["Matto per l'Ombra"] = {
441405,
},
["[DNT] Countdown Aura"] = {
441407,
},
["Nessun Sospetto"] = {
441415,
},
["Germoglio Letale"] = {
441422,
},
["Phase Transition P2 -> P1"] = {
441427,
},
["Copertura Nuvolosa"] = {
441429,
441587,
},
["Lotto Fallito"] = {
441434,
441496,
441501,
441505,
},
["Lancia della Luce"] = {
441435,
441815,
441816,
441818,
442124,
448053,
448054,
},
["Modalità Aracnofobia"] = {
441437,
},
["Bar Clandestino degli Oratori delle Macchine"] = {
441438,
},
["Spawn Machine Speaker [DNT]"] = {
441440,
},
["Ricompensa della Luce"] = {
441442,
},
["Cozza Appetitosa"] = {
441443,
},
["Sacca di Spezie"] = {
441444,
},
["Phase Transition P1 -> P2"] = {
441445,
1230231,
},
["Impugnatura dell'Arma Benedetta"] = {
441460,
443743,
447005,
},
["Legatura d'Armatura Informe"] = {
441461,
443902,
},
["[DNT] Infinites Disguise"] = {
441463,
441468,
},
["[DNT] Cosmetic Black Shadow Edge Glow"] = {
441473,
},
["Important Location [DNT]"] = {
441474,
},
["Feringenesi"] = {
441476,
},
["Start Conversation if conditions are true[DNT]"] = {
441484,
453330,
453449,
461813,
466942,
1225920,
},
["Winter Veil Suit [DNT]"] = {
441486,
},
["Macchina Sottovuoto"] = {
441488,
},
["Fine della Storia!"] = {
441494,
446746,
},
["Sottovuoto"] = {
441495,
441500,
441516,
441603,
},
["Terapia di Spore"] = {
441503,
},
["<DNT> Start Private Conversation"] = {
441509,
},
["Posate"] = {
441521,
},
["Evocazione: Posate"] = {
441523,
441524,
441528,
},
["Web Beam - Between Bombs [DNT]"] = {
441525,
},
["[DNT] Spellvis for Clogged Delve Drain"] = {
441526,
},
["Volontà di Xalan"] = {
441531,
},
["[DNT] Move to Shooting Vehicle"] = {
441533,
1216658,
},
["Noblegarden Suit [DNT]"] = {
441535,
},
["[DNT]Summon Husband"] = {
441536,
},
["[DNT]Husband Maintain Summons"] = {
441537,
},
["Set: Lealtà dei Lanciascura"] = {
441539,
},
["Visione dell'Arcimago"] = {
441541,
},
["Liberazione Prosciugamento"] = {
441542,
441550,
},
["Rimozione Catene"] = {
441544,
},
["Trascinamento Ragnatela"] = {
441546,
441547,
441548,
450900,
450901,
},
["Trascinamento Prosciugamento Completato"] = {
441549,
},
["Drain Area Trigger [DNT]"] = {
441552,
},
["Trauma di Reazione"] = {
441554,
441692,
461638,
464628,
},
["Evocazione: Boss Alga"] = {
441555,
},
["Vapore di Reazione"] = {
441556,
441703,
451275,
451315,
},
["Telecomando di Remy"] = {
441563,
},
["Codici di Sovraccarico"] = {
441573,
},
["Assalto dei Sureki"] = {
441579,
441611,
441621,
},
["Vuoto ad Aria Compressa"] = {
441580,
},
["Old God Aura stack = 0"] = {
441588,
},
["<DNT> KC"] = {
441592,
457131,
457499,
460844,
},
["Cupola Fulminante"] = {
441608,
},
["Rimozione Aura Dio Antico"] = {
441610,
},
["Vortice di Ragnatela"] = {
441624,
441626,
441634,
441644,
441788,
457327,
},
["Motherlode Accept - Ping ZZ"] = {
441629,
},
["Ologramma di Dagran - Missione Vena Madre Accettata"] = {
441632,
},
["[DNT]Ping Wife to Eat Husband"] = {
441637,
},
["Ricordo di Zampaumida"] = {
441643,
449777,
},
["Brama di Sangue Innaturale"] = {
441645,
},
["[DNT]Kill and Eat Husband"] = {
441648,
},
["KC: Shinies Collected [DNT]"] = {
441649,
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
["Inizio Storia"] = {
441651,
442246,
442546,
442978,
443072,
462299,
462302,
462323,
462324,
462325,
},
["Shadowvein Mine Final Lever Activation Credit [DNT]"] = {
441655,
},
["Movimento dello Schermo Ritardato"] = {
441658,
},
["Magni?"] = {
441660,
},
["Granata di Feromoni"] = {
441663,
},
["Candela Avvolta da Ragnatele"] = {
441664,
},
["Baeny il Barile"] = {
441665,
},
["Origine della Forza"] = {
441675,
},
["Piattaforma di Salto degli Elekk"] = {
441677,
},
["Maestria della Forma Selvatica"] = {
441678,
441685,
441686,
441688,
},
["Odio del Dio Antico"] = {
441687,
},
["Mutaforma Potenziata"] = {
441689,
},
["Impeto della Selva"] = {
441691,
441704,
442562,
},
["Motherlode Complete - Ping ZZ"] = {
441694,
},
["Potenzialità dell'Orso"] = {
441695,
441698,
},
["Ologramma di Dagran - Missione Vena Madre Completa"] = {
441697,
},
["Potenzialità Felina"] = {
441701,
441702,
},
["Vigore dello Stormo dei Draghi Neri"] = {
441705,
},
["Strane Immagini"] = {
441707,
441710,
},
["Rimozione Magni"] = {
441708,
},
["Membro della Spedizione Evocato"] = {
441713,
},
["Passo della Vittoria"] = {
441714,
},
["Caduta Avvolta da Ragnatele"] = {
441715,
},
["[DNT] Q6 Client Scene"] = {
441718,
},
["Imboscata con Esca"] = {
441720,
},
["[DNT] Shraubendre Supercharge"] = {
441723,
},
["Guinzaglio di Ragnatela"] = {
441724,
},
["[DNT] Robot Attack Complete"] = {
441729,
},
["[DNT] 11.0 Z1 - Max Level - 15 - Teleport to Start"] = {
441734,
},
["Dinamite Esplosiva"] = {
441736,
441737,
441738,
441750,
441901,
441902,
441903,
},
["[DNT] Damage Titan Construct"] = {
441743,
470509,
},
["Trappola per Rane di Pietraferma"] = {
441756,
441761,
},
["[DNT] Pass Damage"] = {
441758,
470510,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - Defunct Golem Interact"] = {
441768,
},
["Raggio di Manutenzione"] = {
441770,
441864,
442748,
},
["Scatto della Trappola"] = {
441771,
},
["Raffica Entropica"] = {
441775,
460599,
460600,
},
["[DNT] \"Go Loud\" Explosion Timeline Scene"] = {
441778,
},
["Filamenti di Realtà"] = {
441780,
441782,
445510,
},
["Lama Intensificata"] = {
441786,
},
["Carica Rintanata"] = {
441790,
442084,
451328,
},
["Eruzione Rintanata"] = {
441791,
460360,
},
["Pterrordattilo d'Ambra"] = {
441794,
},
["Velo di Feromoni"] = {
441795,
442178,
442185,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G1 - Final Wave Ready"] = {
441797,
},
["Esplosivi d'Ombra"] = {
441803,
},
["Reliquia d'Ombra"] = {
441805,
},
["Casco di Sicurezza"] = {
441807,
},
["Incidente Relativo al Piccone"] = {
441813,
},
["Aggressione Sfrenata"] = {
441814,
441817,
},
["Involucro d'Ombra"] = {
441820,
},
["Colpi Mortali"] = {
441824,
441825,
441827,
},
["Play Conversation [DNT]"] = {
441826,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G2 - Final Wave Ready"] = {
441828,
},
["Ferite Aggravate"] = {
441829,
},
["Send Event, conditioned [DNT]"] = {
441830,
459823,
459824,
464822,
1223920,
1238312,
1238314,
1251103,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G1 Ping to ZZ Interact"] = {
441831,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G2 Ping to ZZ Interact"] = {
441832,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G3 Ping to ZZ Interact"] = {
441833,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G4 Ping to ZZ Interact"] = {
441834,
},
["Artigli Furenti"] = {
441835,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G3 - Final Wave Ready"] = {
441836,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G4 - Final Wave Ready"] = {
441837,
},
["Sdraio Colorata"] = {
441839,
},
["Forza Bestiale"] = {
441841,
},
["Colpo al Cuore"] = {
441845,
458724,
465271,
},
["Abbattere i Giganti"] = {
441846,
},
["Modellazione"] = {
441849,
444278,
},
["[DNT] Finich combat section 1"] = {
441858,
},
["Catene Regali"] = {
441859,
441860,
441865,
441867,
441870,
441877,
441881,
441882,
},
["Segnale ZZ per Batteria"] = {
441863,
},
["[DNT] Finish combat either section"] = {
441866,
442121,
442148,
447525,
},
["Occhio del Risveglio"] = {
441871,
},
["Bozzolo Regale"] = {
441872,
},
["Marionetta"] = {
441879,
},
["Carrying Y'tekhi[DNT]"] = {
441886,
},
["Fire - cosmetic [DNT]"] = {
441888,
},
["Segnale Batteria per Esplosione"] = {
441889,
},
["Esplosione Batteria"] = {
441890,
},
["Raggio di Ragnatela"] = {
441891,
451034,
453981,
457711,
464226,
},
["Mina di Ragnatele Nerubiane Appesa"] = {
441892,
},
["Avvizzimento Intenso"] = {
441894,
},
["[DNT] Whiskerlash Skull Hat"] = {
441898,
},
["Bomba di Idromele Cinereo"] = {
441906,
441925,
442053,
},
["Schiacciato dalla Pietra"] = {
441926,
},
["Cibo Gratuito"] = {
441950,
},
["Camuffamento Invisibile"] = {
441952,
},
["Cattura Farfalle"] = {
441953,
},
["Farfalle Giocose"] = {
441954,
},
["<DNT> Play Conversation"] = {
441956,
442189,
451182,
451184,
451186,
451192,
1226078,
1226750,
1238146,
1272117,
1272386,
1272963,
1276297,
1276955,
},
["Seta Ghermitrice"] = {
441957,
441958,
460182,
460184,
460187,
460203,
464593,
468690,
468693,
},
["Vaso di Scintillucciole"] = {
441962,
442094,
442099,
442101,
442106,
},
["Abilità Patto"] = {
441963,
},
["Tecniche Antiche"] = {
441965,
},
["Ferocia Antica"] = {
441967,
},
["Rapidità Antica"] = {
441968,
},
["Attacco: Spaccaterra"] = {
441970,
},
["Attacco: Turbinio di Fuoco"] = {
441971,
},
["Attacco: Scudo Benedetto"] = {
441972,
},
["Attacco: Sfera di Mana"] = {
441973,
},
["Attacco: Ascia Rovente"] = {
441974,
},
["Attacco: Venti Taglienti"] = {
441975,
},
["Attacco: Bomba Stellare"] = {
441976,
},
["Fame Antica"] = {
441977,
1233463,
1233464,
1233466,
},
["Attacco: Sgombro Tossico"] = {
441978,
},
["Utilità: Triboli Esplosivi"] = {
441979,
},
["Utilità: Dissolvenza in Ombra"] = {
441980,
},
["Manovre Antiche"] = {
441981,
},
["Utilità: Forma da Silfo"] = {
441982,
},
["Utilità: Catene del Cacciatore"] = {
441983,
},
["Utilità: Balzo Sismico"] = {
441984,
},
["Utilità: Respinta"] = {
441985,
},
["Utilità: Cumulo di Neve"] = {
441986,
},
["Set: Maschera di Lukou"] = {
441987,
},
["Set: Maschera di Kevo ya Siti"] = {
441988,
},
["[DNT] Drain Cosmetic Phase"] = {
441989,
},
["Una Luce nell'Oscurità"] = {
441991,
},
["Accesso al Laboratorio"] = {
441992,
},
["Maintain Pheromone Aura [DNT]"] = {
441993,
},
["Utilità: Trappole d'Acciaio"] = {
441995,
},
["Utilità: Tempesta di Vento"] = {
441996,
},
["[DNT] Combat Section 2!"] = {
442000,
},
["[DNT] Finish combat section 2"] = {
442035,
},
["Individuazione Illusione"] = {
442036,
},
["Bozzolo Intrecciato"] = {
442039,
442040,
442303,
442305,
442323,
},
["Mistura Instabile: Sonno"] = {
442044,
},
["Schiacciamento Illusioni"] = {
442046,
444095,
},
["[DNT] Splash Visual"] = {
442051,
},
["Tagliaferro Separante"] = {
442052,
},
["Oggetto: Tempo Imbottigliato"] = {
442057,
},
["Oggetto: Barile Rotolante"] = {
442070,
},
["Oggetto: Pollaio"] = {
442071,
},
["Oggetto: Lanciatore Gravitazionale Gnomesco"] = {
442072,
},
["Oggetto: Razzi Colla dei Goblin"] = {
442073,
},
["Oggetto: Cannoneggiamento di Gambafusto"] = {
442074,
},
["Oggetto: Meccanomoto"] = {
442075,
},
["Oggetto: Stuzzichini per Pappagallo"] = {
442076,
},
["Ordine Pronto!"] = {
442077,
442078,
},
["Ordine Pronto"] = {
442079,
},
["Oggetto: Cassa Manomessa"] = {
442080,
},
["Oggetto: Bomba Fumogena"] = {
442081,
},
["Oggetto: Imbarcazione a Prova di Tempesta"] = {
442082,
},
["Oggetto: Strano Pupazzo di Neve"] = {
442083,
},
["Oggetto: Imboscata"] = {
442085,
},
["Apparizione Pezzi di Minerale"] = {
442086,
442087,
442088,
442089,
442090,
442091,
},
["Scheggia Depredata"] = {
442093,
},
["Essenza della Scarica della Vita"] = {
442105,
},
["[DNT] Summon Parrot"] = {
442109,
},
["Web Beam - Left Leg [DNT]"] = {
442110,
},
["Web Beam - Right Leg [DNT]"] = {
442112,
},
["[DNT] Summon Parrot - Only Summoner"] = {
442113,
},
["Uccisione d'Ombra"] = {
442114,
442115,
},
["Schiuma Compatta"] = {
442117,
442122,
},
["Scavo Troppo Alto"] = {
442118,
442165,
},
["[DNT] Awakening The Machine End/Teleport/Failstate"] = {
442120,
},
["A Rapporto!"] = {
442123,
},
["First Ascended Name Override [DNT]"] = {
442127,
},
["Mistura Instabile: Avvizzimento"] = {
442128,
},
["Mistura Instabile: Esecuzione"] = {
442129,
},
["Mistura Instabile: Rinvigorimento"] = {
442130,
},
["Mistura Instabile: Sofferenza"] = {
442131,
},
["Mistura Instabile: Indomabilità"] = {
442132,
},
["Mistura Instabile: Voracità"] = {
442133,
442202,
},
["Scheggia Brillante"] = {
442136,
},
["<DNT> Placeholder Text"] = {
442137,
472799,
473884,
1220652,
1223369,
1227871,
1235680,
1262285,
},
["Palla del Vuoto"] = {
442143,
442151,
},
["Infezione Micotica"] = {
442146,
},
["<DNT> Send Event"] = {
442152,
},
["<DNT> Placeholder text"] = {
442160,
},
["Luce Delicata"] = {
442167,
},
["Oscuramento Cupo"] = {
442169,
},
["Onore al Terrigeno Inerte"] = {
442170,
},
["Estrazione Elementale"] = {
442171,
},
["Accecamento alla Luce"] = {
442172,
442173,
},
["Estrazione della Sabbia"] = {
442174,
442181,
},
["Estrazione dell'Alga"] = {
442175,
},
["Estrazione dell'Acqua"] = {
442176,
},
["Estrazione del Mare"] = {
442182,
},
["Estrazione Acquatica"] = {
442183,
},
["Cieli Minacciosi"] = {
442187,
},
["[DNT]Cancel Husband Nerubian Summon"] = {
442195,
},
["Via Libera!"] = {
442196,
},
["Aiuto per Klaskin"] = {
442198,
},
["Channel: Dark Water Magic to Target and cosmetic stun"] = {
442199,
},
["Summon Webslinger [DNT]"] = {
442200,
461340,
},
["Siringa del Contaminatore"] = {
442205,
},
["Ragnatela Reattiva"] = {
442208,
442228,
442229,
442230,
442231,
442232,
442234,
},
["Catene di Seta"] = {
442210,
},
["[DNT] Player Mounts Shraubendre - 12"] = {
442220,
},
["Predica della Disperazione"] = {
442237,
},
["Stendardo Draconico degli Aspetti"] = {
442240,
},
["Small Distraction - Credit"] = {
442245,
},
["Richiamo Mago delle Tele"] = {
442249,
},
["[DNT] Cosmetic Spawn State Emerge Freeze"] = {
442252,
},
["[DNT]Hailing Klaskin"] = {
442256,
},
["[DNT] Clothing Shifter"] = {
442258,
},
["[DNT]Cancel Hail Klaskin Root Aura"] = {
442260,
},
["Apparizione Parassiti"] = {
442261,
},
["Energia a 100"] = {
442262,
1311506,
},
["Mutazione: Accelerata"] = {
442263,
458207,
},
["Despawn Me (DNT)"] = {
442265,
},
["Eruzione Minafungo"] = {
442266,
442273,
442279,
},
["Brama di Sangue del Contaminatore"] = {
442267,
},
["Sangue Contaminato"] = {
442268,
},
["Assalto Contaminante"] = {
442280,
},
["[DNT]Player Aura for Combat Tracking"] = {
442281,
},
["[DNT]Husband Aura for Combat Tracking"] = {
442282,
},
["[DNT]Cancel Combat Tracking Aura on Husband"] = {
442283,
},
["Strato Corrotto"] = {
442285,
},
["[DNT]Coast is Clear Kill Credit"] = {
442286,
},
["Raffica Ascesa"] = {
442287,
},
["Prova Rinfodero Arma"] = {
442288,
},
["Fine Insanguinata"] = {
442289,
},
["Arte delle Lame"] = {
442290,
444661,
444810,
},
["Lame del Razziatore"] = {
442294,
444686,
444764,
1283344,
},
["[DNT]Returned Husband Kill Credit Spell"] = {
442298,
},
["Disperato"] = {
442300,
},
["[DNT] Cosmetic Spell"] = {
442302,
},
["Avvolto nella Ragnatela"] = {
442304,
442309,
},
["Esplorazione Luogo"] = {
442307,
442311,
442313,
},
["Esplorazione Bazar Ombrale"] = {
442308,
442310,
},
["Esplorazione della Gola Contorta"] = {
442312,
},
["[DNT] Haimaz Flower Hat"] = {
442314,
},
["Fiumi Evocati"] = {
442315,
455493,
1282440,
},
["[DNT] 11.0 Z1 - Max Level - Stormriders Assessed"] = {
442317,
},
["Una Semplice Storia"] = {
442318,
442322,
},
["[DNT] Healer Threat Reduction"] = {
442320,
},
["[DNT] Trigger Shraubendre"] = {
442325,
},
["Ricordo di Costrutto"] = {
442327,
},
["Raffinamento Bismuto |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
442328,
},
["Raffinamento Bismuto |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
442329,
},
["Raffinamento Aqirite |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
442330,
},
["Raffinamento Aqirite |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
442331,
},
["Raffinamento Grinfiaferro |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
442332,
},
["Raffinamento Grinfiaferro |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
442333,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 1 Egress - Teleport Version [DNT]"] = {
442335,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 2 Egress - Teleport Version [DNT]"] = {
442336,
},
["Ricordo di Progenie"] = {
442337,
},
["Lancio delle Isole dei Draghi"] = {
442340,
},
["[DNT]Ping Guardian Klaskin to Despawn"] = {
442341,
},
["Lancio della Caverna di Zaralek e della Fenditura del Tempo"] = {
442342,
},
["Lancio del Sogno di Smeraldo"] = {
442343,
},
["[DNT]Ping Snack Klaskin to Teleport"] = {
442344,
},
["[DNT] Hearing Whispers"] = {
442346,
},
["Dummy Interact with Point Anim"] = {
442349,
},
["[DNT]Cancel Maintain Aura Klaskin"] = {
442350,
},
["Gossip NPC Appearance - Noblegarden"] = {
442352,
},
["Gossip NPC Appearance - Love is in the Air [DNT]"] = {
442353,
},
["[DNT]Ping Husband and Wife to Clone for RP"] = {
442356,
},
["[DNT] Talk and Fly Delay"] = {
442357,
},
["Meccanotuta della Volta di Pietra"] = {
442358,
},
["[DNT]Aura for Player to see Snack Husband"] = {
442359,
},
["[DNT]Cancel Snack Husband Aura"] = {
442360,
},
["Uscita Casuale Vicina"] = {
442361,
},
["[DNT] Despawn Personal Clones"] = {
442365,
471708,
1265503,
1265946,
1278015,
},
["Evocazione: Elmo Cuordiseme"] = {
442368,
442370,
},
["Scudo Barricata Fulminante"] = {
442371,
442379,
442380,
442402,
442403,
442404,
442405,
442406,
442407,
442409,
442410,
442411,
443239,
},
["Water - Cosmetic - 0d rotation"] = {
442374,
},
["Water - Cosmetic - 0d rotation - Red 1"] = {
442375,
},
["Water - Cosmetic - 0d rotation - Yellow 2"] = {
442376,
},
["Water - Cosmetic - 0d rotation - Blue 3"] = {
442377,
},
["<DNT> Choice"] = {
442383,
1261392,
1296066,
1301559,
1310051,
1310070,
},
["[DNT]Feign Death"] = {
442386,
},
["Lancio di Barlume Stellare"] = {
442388,
},
["Barlume Stellare"] = {
442389,
},
["<DNT> Delay Test"] = {
442394,
},
["Burrow Effect [DNT]"] = {
442398,
},
["Tomo del Risveglio Draconico"] = {
442401,
},
["Dono dell'Aralda"] = {
442408,
},
["Utilità: Scudo Barricata Fulminante"] = {
442413,
},
["Slancio!"] = {
442414,
442415,
443051,
1281715,
},
["Lancia di Filaferro"] = {
442418,
},
["Segugio Oscuro"] = {
442419,
},
["[DNT] Player Tracker - Teammate In Storm"] = {
442420,
},
["Miccia di Fuocobrado"] = {
442429,
442801,
},
["Ingestione di Sangue Nero"] = {
442430,
442432,
442437,
446848,
449128,
450545,
453953,
466895,
},
["Tubo di Grande Inverno"] = {
442433,
},
["Arconte della Tempesta"] = {
442434,
442445,
442485,
442486,
442494,
442550,
442551,
442552,
442575,
442594,
442597,
442598,
442599,
442600,
442601,
442816,
442819,
442820,
442821,
442822,
442823,
442824,
442825,
442826,
442827,
442828,
442829,
442830,
442831,
442832,
442833,
442834,
442835,
442836,
442837,
442838,
442839,
442840,
442841,
442842,
442843,
442844,
442845,
442846,
442855,
442856,
442857,
442858,
442859,
442860,
442861,
442862,
442864,
442865,
442866,
442867,
442868,
442869,
},
["Lame Vorticose"] = {
442435,
},
["Scatola di Lanciabili"] = {
442444,
},
["Compagno delle Scorribande"] = {
442446,
},
["KC: Helped Small [DNT]"] = {
442447,
},
["Gabbia di Tessitetro"] = {
442453,
442455,
442457,
442493,
450754,
},
["Cornopietra della Mano d'Argento"] = {
442454,
},
["[DNT] Lightning Absorb"] = {
442458,
},
["Potenza del Sangue Nero"] = {
442464,
},
["[DNT] Die Already"] = {
442467,
},
["[DNT] Summon Reward"] = {
442468,
457952,
457954,
458231,
458232,
458234,
458236,
458237,
458239,
458240,
458241,
458242,
},
["KC: Helped Large [DNT]"] = {
442481,
},
["Fili Protettivi"] = {
442489,
},
["Lama Incisiva"] = {
442492,
},
["[DNT]Trash RP Fear"] = {
442496,
},
["Ingaggio Tagliente"] = {
442497,
},
["Cruel [DNT]"] = {
442499,
442500,
},
["Scoppiaferro Intrecciato"] = {
442501,
442510,
},
["Fame di Lama Ostile"] = {
442502,
442503,
442507,
463765,
},
["Purificazione Terrigeno Muscoso"] = {
442513,
},
["Asperità"] = {
442517,
453038,
},
["[DNT]Control Hulk"] = {
442520,
},
["Aperitivo"] = {
442525,
442542,
442545,
},
["Luminosità Scintillante"] = {
442529,
},
["Fiamma Bruciante"] = {
442533,
442534,
},
["Detonazione di Tessitetro"] = {
442536,
},
["[DNT] Summon Sweets-smelling mole"] = {
442537,
},
["Cosmetic Piece"] = {
442538,
442554,
442555,
442556,
442557,
1248618,
1248634,
1248635,
1248654,
1248656,
1248778,
},
["[DNT] Batzvara - Terrace Randoms - START PING"] = {
442541,
},
["[DNT] Push Actionset"] = {
442547,
},
["Corruzione delle Ombre"] = {
442553,
},
["Luccichio Scintillante"] = {
442564,
},
["Chitina di Tenebre"] = {
442566,
},
["Cuoio Caricato dalla Tempesta"] = {
442567,
},
["Convo Launcher - Midpoint [DNT]"] = {
442568,
},
["Carapace Senzasole"] = {
442569,
},
["Maintain Summon - Batzvara [DNT]"] = {
442570,
442571,
},
["Pelle Tonante"] = {
442572,
},
["[DNT] Time Boss Non Interactable"] = {
442576,
},
["Morte Apparente (Seduto + Arma Fuori)"] = {
442588,
},
["Cera d'Api"] = {
442589,
},
["Storm Energy [DNT]"] = {
442590,
442591,
},
["Disfacimento Tessitetro"] = {
442596,
},
["Sigillo del Regnante"] = {
442602,
},
["Teleport and sound Only [DNT]"] = {
442610,
},
["Disinteresse"] = {
442611,
},
["Risveglio dei Sensi"] = {
442614,
},
["Rivelazione Feromoni"] = {
442618,
},
["Affilatore Abile"] = {
442626,
1226060,
},
["Affilatore Magistrale"] = {
442630,
1226061,
},
["Emorragia Sputacchiante"] = {
442631,
442635,
442656,
442987,
445936,
454848,
464223,
},
["Intagliatore Abile"] = {
442637,
},
["Intagliatore Esperto"] = {
442639,
},
["Intagliatore Magistrale"] = {
442640,
},
["Sorpresa Sciamante"] = {
442641,
442995,
},
["Che Cos'è?"] = {
442642,
442653,
},
["Esca per Pesce Arcobaleno Speculare"] = {
442644,
451523,
},
["Esca per Spigola di Fiume Quieta"] = {
442645,
451525,
},
["Esca per Luccio di Dorn"] = {
442646,
451526,
},
["Esca per Pesce Martello di Arathor"] = {
442647,
451527,
},
["Esca per Grandocchio Ruggente"] = {
442648,
451528,
},
["Infusione: Cristallo"] = {
442649,
},
["Infusione: Spore"] = {
442650,
},
["Infusione: Informe"] = {
442651,
},
["Odore dell'Esca per Bestie"] = {
442654,
442807,
},
["Esca per Bestie Suprema"] = {
442655,
460482,
},
["Delve Key Pickup Credit"] = {
442658,
},
["Ragnatela Rigenerativa"] = {
442661,
442662,
},
["Coda per \"Demolizione delle Mura\""] = {
442667,
442668,
},
["Coda per \"Approdo della Tempesta\""] = {
442669,
},
["Coda per \"Assalto a Shaol'mara\""] = {
442670,
},
["Coda per \"Assalto a Zeb'tula\""] = {
442671,
},
["Coda per \"Verso il Cielo!\""] = {
442672,
442673,
},
["Coda per \"La Caduta di Shan Bu\""] = {
442674,
442675,
},
["Coda per \"Tesori del Re del Tuono\""] = {
442676,
},
["Mole Target [DNT]"] = {
442677,
},
["Marker Guide [DNT]"] = {
442681,
},
["Infusione Cristallina"] = {
442682,
},
["Tattiche degli Aldrachi"] = {
442683,
},
["Infusione Informe"] = {
442684,
},
["Infuso di Spore"] = {
442685,
},
["Brivido della Lotta"] = {
442686,
442688,
442695,
1227062,
},
["Guida di Xuen"] = {
442687,
},
["Alleria Timeline [DNT]"] = {
442692,
},
["Nascita del Ragno Colossale"] = {
442696,
442697,
},
["AlleriaRemovedVoidBubble [ DNT]"] = {
442698,
443187,
},
["Larva Succosa"] = {
442700,
},
["Spirito del Fuoco Vendicativo"] = {
442701,
443099,
443100,
443102,
},
["Alleria Vuoto"] = {
442707,
},
["Niente Visitatori!"] = {
442709,
},
["11.0 Z2 - Max Level - Ch 3 - Q11 - No Visitors Kick Back"] = {
442712,
},
["Q06 Cancel [DNT]"] = {
442713,
},
["Cosa per \"Ingrediente Segreto\""] = {
442716,
},
["Coda per \"Spaghetti a Volontà\""] = {
442717,
},
["Furia degli Aldrachi"] = {
442718,
444806,
},
["Ripristino dell'Equilibrio"] = {
442719,
},
["Nascita del Verme Vorace"] = {
442721,
442722,
},
["Detonazione della Fornace"] = {
442725,
469815,
},
["Nascita dei Parassiti di Sangue"] = {
442727,
442732,
442733,
442734,
442737,
463634,
},
["Parassiti di Sangue"] = {
442728,
},
["[DNT] Cosmetic Dust Visual Attack No Target"] = {
442729,
},
["Spirito Incorruttibile"] = {
442736,
442788,
},
["Cestino per Uova Selvaggio"] = {
442741,
},
["Addestramento del Tempio"] = {
442743,
},
["Merenda Potente!"] = {
442746,
442751,
},
["Set: Conoscenza dell'Educatore Porpora"] = {
442753,
},
["Set: Conoscenza dell'Educatore Lilla"] = {
442754,
},
["Set: Conoscenza dell'Educatore Rigoglioso"] = {
442755,
},
["Set: Conoscenza dell'Educatore di Cobalto"] = {
442756,
},
["Set: Conoscenza dell'Educatore di Mezzanotte"] = {
442757,
},
["Set: Indumenti Quotidiani Sabbiosi"] = {
442758,
},
["Set: Indumenti Quotidiani Marroni"] = {
442759,
},
["Set: Indumenti Quotidiani Terrestri"] = {
442760,
},
["Set: Indumenti Quotidiani Bruni"] = {
442761,
},
["Set: Indumenti Quotidiani Tortora"] = {
442762,
},
["Set: Eleganza del Patrono Vermiglio"] = {
442763,
},
["Set: Eleganza del Patrono Regale"] = {
442764,
},
["Set: Eleganza del Patrono Verdeggiante"] = {
442765,
},
["Set: Eleganza del Patrono Celestiale"] = {
442766,
},
["Set: Eleganza del Patrono di Corte"] = {
442767,
},
["Set: Monili del Ricettatore Versatile"] = {
442768,
},
["Set: Monili del Ricettatore Arcano"] = {
442769,
},
["Set: Monili del Ricettatore Bizzarro"] = {
442770,
},
["Set: Monili del Ricettatore Peculiare"] = {
442771,
},
["Set: Monili del Ricettatore Occulto"] = {
442772,
},
["Set: Uniforme del Gran Lavoratore Cachi"] = {
442773,
},
["Set: Uniforme del Gran Lavoratore Ocra"] = {
442774,
},
["Set: Uniforme del Gran Lavoratore Borgogna"] = {
442775,
},
["Set: Uniforme del Gran Lavoratore Beige"] = {
442776,
},
["Set: Uniforme del Gran Lavoratore Blu"] = {
442777,
},
["Set: Talento dell'Artigiano Plasmato"] = {
442778,
},
["Set: Talento dell'Artigiano Intrecciato"] = {
442779,
},
["Set: Talento dell'Artigiano Scelto"] = {
442780,
},
["Set: Talento dell'Artigiano Macchiato"] = {
442781,
},
["Set: Talento dell'Artigiano Fuligginoso"] = {
442782,
},
["Set: Orientamento del Cartografo Zafferano"] = {
442783,
},
["Set: Orientamento del Cartografo Oceanico"] = {
442784,
},
["Set: Orientamento del Cartografo Cremisi"] = {
442785,
},
["Set: Orientamento del Cartografo Profondo"] = {
442786,
},
["Set: Orientamento del Cartografo Muschioso"] = {
442787,
},
["11.0 Z2 - Ch 3 - Q11 - Boss - 2. Hold"] = {
442791,
},
["Emblema di Stima dei Terrigeni"] = {
442792,
443238,
},
["Inondazione di Sangue"] = {
442795,
442799,
442802,
442810,
463067,
463071,
463096,
463295,
463318,
},
["[DNT] Summon Guidebian"] = {
442797,
},
["Quest Accept Timeline [DNT]"] = {
442798,
},
["11.0 Z2 - Ch 3 - Q11 - Boss - 1. Hold"] = {
442805,
},
["Preda Ferita"] = {
442806,
442808,
474339,
},
["Attacco. Arconte della Tempesta"] = {
442809,
},
["[DNT] War Golems Awaken [WGA]"] = {
442815,
},
["Dinastia Venerabile"] = {
442818,
442850,
},
["Semina Seme di Khaz Algar Cristallino"] = {
442854,
},
["Semina Seme di Khaz Algar Irradiato"] = {
442888,
},
["Semina Seme di Khaz Algar Infuso di Spore"] = {
442889,
},
["[DNT] Ping Beast Captive"] = {
442899,
},
["Keep Ending Scene Active [DNT]"] = {
442907,
},
["Cleave Trigger"] = {
442916,
},
["[DNT] The Water Flows"] = {
442920,
},
["Teletrasporto: Prioria della Fiamma Sacra"] = {
442923,
},
["Teletrasporto: Corveria"] = {
442925,
},
["Teletrasporto: Volta di Pietra"] = {
442926,
},
["Teletrasporto: Città dei Fili"] = {
442927,
},
["Teletrasporto: Ara-Kara, Città degli Echi"] = {
442929,
},
["Teletrasporto: Faglia di Fiammoscura"] = {
442930,
},
["Teletrasporto: Alba Infranta"] = {
442931,
},
["Teletrasporto: Idromelificio Cinereo"] = {
442932,
},
["Impostazione Mappa Chiave del Potere: Prioria della Fiamma Sacra"] = {
442933,
},
["Impostazione Mappa Chiave del Potere: Corveria"] = {
442934,
},
["Impostazione Mappa Chiave del Potere: Volta di Pietra"] = {
442935,
},
["Impostazione Mappa Chiave del Potere: Città dei Fili"] = {
442936,
},
["11.0 Z2 - Massimo Livello - Climax - PERSONALE - Risvegli Golem da Battaglia"] = {
442937,
},
["Impostazione Mappa Chiave del Potere: Ara-Kara, Città degli Echi"] = {
442938,
},
["Impostazione Mappa Chiave del Potere: Faglia di Fiammoscura"] = {
442939,
},
["Impostazione Mappa Chiave del Potere: Alba Infranta"] = {
442940,
},
["Impostazione Mappa Chiave del Potere: Idromelificio Cinereo"] = {
442941,
},
["[DNT] Robot Attack Conversation 04"] = {
442954,
},
["[DNT] Robot Attack Conversation 05"] = {
442955,
},
["[DNT] Robot Attack Conversation 06"] = {
442956,
},
["[DNT] Robot Attack Conversation 07"] = {
442957,
},
["[DNT] Robot Attack Conversation 08"] = {
442958,
},
["[DNT] Giant Robot Health Thresholds"] = {
442959,
},
["Torcia della Pattuglia"] = {
442962,
442963,
},
["[DNT] Ludwin VFX"] = {
442964,
},
["[DNT] Camera flash"] = {
442965,
1217569,
},
["[DNT] Fog 1"] = {
442966,
},
["[DNT] 11.0 Z1 - Max Level - 11 - Lufsela Rename (RPS)"] = {
442967,
},
["Preparazione Zuppa di Spaghetti di Riso"] = {
442972,
442973,
},
["Preparazione Zuppa di Spaghetti di Riso del Drago"] = {
442974,
442975,
},
["Preparazione Zuppa di Spaghetti di Riso del Tesoro"] = {
442976,
442977,
},
["[DNT] Bronze Channeling"] = {
442979,
},
["Tutela della Tessitrice"] = {
442981,
},
["Falange del Generale"] = {
442982,
442999,
443026,
},
["Furbizia del Visir"] = {
442983,
},
["[DNT] Test Sound Honey Bolt"] = {
442985,
442991,
442993,
},
["Concime Magico"] = {
442988,
443019,
1221179,
1223396,
},
["Concime Infuso"] = {
442989,
443023,
1221180,
1223395,
},
["Concime Potenziato"] = {
442990,
443024,
1221181,
1223394,
},
["Sciame Scatenato"] = {
442994,
443063,
443064,
},
["Richiamo del Ricordo"] = {
442997,
},
["Scarica di Tessitetro"] = {
442998,
450675,
},
["Dardo di Ragnatela Tossico"] = {
443001,
456868,
},
["Faerin Combat Name Override [DNT]"] = {
443008,
},
["Faerin Override Force Reaction (DNT)"] = {
443009,
},
["Filo"] = {
443011,
},
["Insieme nell'Assenza di Tempo"] = {
443013,
443025,
},
["Baccello Fungino Ardente"] = {
443018,
},
["Tornado di Filaferro"] = {
443027,
443036,
},
["Condotto Celestiale"] = {
443028,
443038,
443039,
448380,
1248989,
1248992,
},
["Stritolatore del Profondo"] = {
443031,
443042,
443053,
443061,
},
["[DNT] Weaver - Level 1 Unlock"] = {
443033,
},
["(DNT) Kill Credit: Horde Banner Placed"] = {
443035,
},
["[DNT] Weaver Minus 1500"] = {
443045,
},
["Sovraccaricatore Esperto"] = {
443047,
449025,
1223016,
1225600,
},
["Contusione Distorta"] = {
443052,
},
["Contusione Predatoria"] = {
443054,
443057,
},
["[DNT] Invisible"] = {
443055,
1266671,
1290623,
1314304,
},
["Santuario di Giada"] = {
443059,
448508,
},
["Raccolta Bastone"] = {
443062,
},
["Lancio Aiutante"] = {
443067,
},
["Eruzione di Spuntoni"] = {
443068,
443071,
443081,
443089,
443090,
443091,
443092,
451329,
451330,
451331,
},
["Pozzo di Fuoco"] = {
443069,
443075,
443080,
},
["Evocazione: Aiutanti"] = {
443077,
443078,
},
["Coraggio della Tigre Bianca"] = {
443087,
443088,
443106,
457917,
460127,
},
["[DNT] End Q03/04 Conversation"] = {
443094,
},
["[DNT] Can Start Q03/04 Conversation"] = {
443095,
},
["Bivalve"] = {
443097,
},
["[DNT] Ausgazur - Wax Gossip - START PING"] = {
443098,
},
["[DNT] Set Thread Count to Expected"] = {
443104,
},
["[DNT] Brewery Cosmetic RP - Feed Bees"] = {
443108,
},
["Micelio Corrotto dalla Radiosità"] = {
443109,
},
["Carica del Montone"] = {
443114,
443185,
},
["Ram Charge"] = {
443115,
},
["Carica dell'Alce"] = {
443116,
443146,
},
["Moose Charge"] = {
443117,
},
["[DNT] Winter Veil Cracker - Push Loot"] = {
443121,
},
["Ingordigia Abissale"] = {
443124,
446067,
455162,
},
["Mandato della Regina Folle"] = {
443128,
},
["\"Sconfitta\" Finta"] = {
443129,
},
["Nessuna Guardafiamma"] = {
443131,
},
["[DNT] See Bonus Objective"] = {
443132,
},
["Autosparo"] = {
443133,
},
["Autorazzo"] = {
443134,
443135,
},
["Impulso Ammantante"] = {
443138,
443151,
443156,
443172,
},
["Evocazione: Aiutanti Putridi"] = {
443139,
443140,
443141,
},
["Evocazione: Yeti"] = {
443142,
},
["Evocazione: Pupazzo di Neve Piccino"] = {
443144,
443145,
},
["Evocazione: Mini Greench"] = {
443148,
443149,
},
["[DNT] Remove Threat"] = {
443152,
},
["Sblocco Aiutante Putrido"] = {
443153,
},
["[DNT] Player Appearance Aura - Force Worgen Form"] = {
443155,
},
["[DNT] World State Script - Public Event - Skardyn Swarm Kill Increment"] = {
443160,
},
["Sblocco Yeti Misterioso"] = {
443161,
},
["Sblocco Pupazzo di Neve Piccino"] = {
443164,
},
["Sblocco Mini Greench"] = {
443165,
},
["Dissoluzione Forma"] = {
443166,
},
["Filo del Disimpegno"] = {
443167,
},
["Divoramento Oscuro"] = {
443170,
443171,
443175,
},
["Grant Kill Credit: Fog sample collected - ANY [DNT]"] = {
443173,
},
["[UNUSED] Viscous Darkness"] = {
443174,
},
["Lame Dissacranti"] = {
443179,
443181,
443182,
},
["(DNT) Kill Credit: Horde Decorations Placed"] = {
443180,
},
["SMAAAAASH! (Creature) [DNT]"] = {
443186,
},
["Feromoni Rivelati"] = {
443190,
444905,
},
["Anub'zekt Insect RP [DNT]"] = {
443191,
},
["Pioggia Cremisi"] = {
443203,
443305,
459953,
459955,
459956,
459969,
},
["Modifica Equipaggiamento"] = {
443219,
},
["Scia di Corruzione"] = {
443222,
},
["Gloria alla Fiamma!"] = {
443231,
},
["Unguento Gelatinoso"] = {
443241,
443269,
443310,
},
["Elisir Torbido"] = {
443242,
443268,
443271,
},
["Filtro Magico Maleodorante"] = {
443243,
443270,
},
["Membrana Vulnerabile"] = {
443245,
443258,
443298,
443304,
446003,
446016,
},
["Assalti Profanati"] = {
443246,
443247,
},
["Prepare and Port"] = {
443249,
443251,
},
["Preparazione e Trasporto"] = {
443250,
443252,
445903,
454035,
454036,
454038,
454039,
454520,
},
["Volo della Gru Rossa"] = {
443255,
443263,
443272,
443611,
443614,
457459,
},
["[DND] Neutral Firework"] = {
443267,
},
["Presa Perduta"] = {
443277,
443306,
452994,
},
["Evocazione: Dander"] = {
443280,
443281,
},
["[DNT] Ping POI blob bunny"] = {
443283,
1224483,
},
["Frecce d'Ombra"] = {
443284,
443285,
443286,
443288,
},
["Contusione Ombrale"] = {
443292,
},
["Cuore della Serpe di Giada"] = {
443294,
443421,
443424,
443506,
443616,
456368,
1238904,
},
["Corsa del Sonno"] = {
443301,
457026,
},
["Skardyn Jump [DNT]"] = {
443313,
454664,
},
["Pericolo per gli Scalatori"] = {
443314,
443477,
},
["[DNT] Timerunning - Set Bind to Hub 1"] = {
443317,
},
["[DNT] Tell Seagulls to Move"] = {
443318,
},
["SMAAAAASH! (Quest Object) [DNT]"] = {
443319,
},
["[DNT] Tell Seagulls to Disembark"] = {
443321,
},
["[DNT] Tell Seagulls to Board"] = {
443322,
},
["SMAAAAASH! (Helpful Spell-Giving Object) [DNT]"] = {
443323,
},
["Munizioni dell'Aeronave"] = {
443326,
},
["Lancio Munizioni"] = {
443327,
},
["[DNT] Cancel Sleep"] = {
443332,
},
["Teleport Outside (DNT)"] = {
443335,
},
["Piuma di Corvo della Tempesta Caricata"] = {
443337,
448892,
460469,
},
["[DNT]Trash RP Sleep"] = {
443339,
},
["Sciame di Skardyn - Atterraggio Carica a Salto"] = {
443341,
},
["Costume da Elementale del Vento"] = {
443343,
},
["Map Icon Debug"] = {
443349,
},
["Piazzamento Raccoglitore di Nebbia"] = {
443370,
},
["[RP]Trash RP Stun"] = {
443372,
},
["Faerin Vertex Alpha 0 [DNT]"] = {
443373,
},
["Apprendi Trasmogrificazione: Insegna del Signore del Saccheggio"] = {
443375,
},
["Apprendi Trasmogrificazione: Benda per Occhio del Signore del Saccheggio"] = {
443376,
},
["[DNT]Trash RP Cocoon"] = {
443377,
},
["Sigillo dell'Armonia Algari"] = {
443378,
452310,
452318,
452325,
452457,
452459,
452496,
452498,
},
["[DNT] Fog Collector summon"] = {
443379,
},
["Nucleo Entropico degli Skardyn"] = {
443380,
449259,
449267,
},
["Boccale di Idromele Cinereo"] = {
443381,
446648,
446866,
450493,
450502,
450610,
},
["Ago di Destintela"] = {
443384,
},
["Spruzzo di Tenebre"] = {
443386,
443390,
443391,
443396,
},
["Vespa del Miele Vorace"] = {
443387,
448903,
448904,
448909,
450038,
456830,
469579,
},
["Locus della Potenza"] = {
443389,
443408,
443410,
443413,
443417,
443426,
1316427,
1316430,
1316431,
},
["Materializzatore di Barili Sinergico"] = {
443393,
449376,
449381,
449490,
},
["Bile Settica"] = {
443398,
443402,
443777,
},
["Torre Oscura"] = {
443400,
443406,
471096,
},
["Scheggia di Skarmorak"] = {
443407,
443409,
449799,
},
["Lanciatore di Ingranarang"] = {
443411,
449842,
},
["Sinfonia del Cantascarti"] = {
443414,
450002,
},
["Concrezione del Gran Oratore"] = {
443415,
450921,
450922,
451247,
462035,
},
["Riverbero Elementale"] = {
443418,
},
["Trasporto Rocchetto di Ragnatela"] = {
443419,
},
["Comunione Antica"] = {
443423,
},
["Impeto dello Spiritista"] = {
443425,
},
["Vincolo di Seta"] = {
443430,
443431,
443432,
},
["Pensieri Distorti"] = {
443433,
443434,
443435,
},
["Assalti Energizzanti"] = {
443439,
443440,
},
["Comunione Terrestre"] = {
443441,
},
["Comunicazione Costante"] = {
443445,
},
["Supremazia del Maelstrom"] = {
443447,
},
["Capacità Primordiale"] = {
443448,
},
["Saggezza Latente"] = {
443449,
},
["Offerta dall'Aldilà"] = {
443451,
},
["Rapidità Ancestrale"] = {
443454,
448861,
448866,
},
["Preghiera della Rabbia Purificata"] = {
443455,
},
["Preghiera dell'Orgoglio Purificato"] = {
443456,
},
["Preghiera dell'Odio Purificato"] = {
443457,
},
["Evidenziazione Girocottero"] = {
443466,
},
["[DNT] Oil well go dark"] = {
443470,
},
["Prova Segnale Missione"] = {
443474,
},
["[DNT] Korgran CDI change"] = {
443476,
},
["Morte Apparente Permanente (Pozza di Sangue + Frecce)"] = {
443479,
},
["Suicidio Lento"] = {
443480,
443481,
},
["Preghiera della Violenza Purificata"] = {
443483,
},
["[DNT] Summon - South"] = {
443484,
},
["[DNT] Maintain Summons - South"] = {
443485,
},
["Ciclo della Morte"] = {
443488,
1290864,
},
["[DNT] Safety Teleport"] = {
443489,
},
["[DNT] Q01 - Accept Cover Spell"] = {
443490,
},
["[DNT] Giant Robot Calls Sundraskeld"] = {
443496,
},
["Impostazione Mappa Chiave del Potere: Grim Batol"] = {
443501,
},
["[DNT] Beehive Stalker Aura"] = {
443504,
},
["[DNT] Beehive"] = {
443505,
448243,
448254,
},
["Acque Vorticose"] = {
443508,
},
["Flussafiamme 7000"] = {
443512,
443513,
443514,
},
["[DNT] Mount Up on Supercharged Rook - North"] = {
443517,
},
["[DNT] Giant Robot Calls Austraskeld"] = {
443521,
},
["[DNT] Giant Robot Calls Nurdraskeld"] = {
443522,
},
["Fischietto del Portatore di Candela"] = {
443525,
450416,
450458,
450459,
450460,
},
["Cera di Ardikon Intagliata"] = {
443527,
},
["Bulino del Re delle Candele"] = {
443529,
451808,
451856,
462044,
},
["Residuo di Tenebra"] = {
443530,
451602,
},
["Luce di Rinforzo"] = {
443531,
},
["Tomo della Devozione alla Luce"] = {
443533,
443535,
450674,
},
["Scheggialuce Esplosiva"] = {
443536,
450916,
450930,
},
["Pietra del Patto del Vuoto"] = {
443537,
450962,
},
["Cristallo Potenziante di Anub'ikkaj"] = {
443538,
},
["Rintocco di Mereldar"] = {
443539,
450551,
450561,
450641,
},
["Sacca della Stirpe di Ara-Kara"] = {
443541,
},
["[DNT] Summon - East"] = {
443542,
},
["[DNT] Maintain Summons - East"] = {
443543,
},
["Modulo d'Aggressione Rifrangente"] = {
443544,
451779,
},
["Ghiandola di Sciame Incessante"] = {
443545,
},
["[DNT] Summon - North"] = {
443547,
},
["[DNT] Maintain Summons - North"] = {
443548,
},
["Orazione Opprimente"] = {
443552,
451015,
},
["Respinta della Carica dell'Alce"] = {
443553,
},
["Strumenti delle Zanne Gemelle"] = {
443556,
450044,
450157,
450204,
},
["Amalgama Coagulato Viscoso"] = {
443557,
},
["Membrana Coagulata"] = {
443558,
},
["Mistura Cirrale"] = {
443559,
452368,
452371,
},
["Trasporto Siringa Sospetta"] = {
443561,
},
["Trasporto Cesoie da Cucito"] = {
443562,
},
["Liberazione Acari della Ruggine"] = {
443563,
},
["Morte Dolorosa"] = {
443564,
},
["Rapidità di Chi-Ji"] = {
443566,
443569,
},
["Lanterna Legapietra"] = {
443570,
453265,
},
["Bussola Interiore"] = {
443571,
},
["Stile dello Yak"] = {
443574,
455068,
455071,
},
["Stile della Serpe"] = {
443576,
},
["Tessere il Fato"] = {
443578,
443579,
443580,
443581,
443582,
454360,
454363,
454398,
454399,
454400,
454401,
},
["Versamento Tossina"] = {
443583,
},
["Dolore Fatale"] = {
443585,
},
["Unità Interiore"] = {
443589,
443591,
443592,
},
["Costume da Elementale dell'Acqua"] = {
443597,
},
["Rabbia Incontrollabile"] = {
443598,
},
["Lancio Fiasca Paralizzante"] = {
443599,
443600,
443601,
},
["Swimmer Aura [DNT]"] = {
443607,
},
["[DNT] Ping Celle"] = {
443610,
},
["Rigurgito Macabro"] = {
443612,
444363,
459801,
463968,
},
["Dornogal Portal Cosmetic [DNT]"] = {
443618,
},
["Costume da Grunt Militare"] = {
443619,
461974,
},
["Costume da Civile di Dornogal"] = {
443624,
461975,
},
["Conoscenza di Yu'lon"] = {
443625,
},
["Impatto Curativo"] = {
443628,
},
["Impatto Protetto"] = {
443629,
},
["[DNT] Fog Collector Override Aura"] = {
443633,
},
["Salutato di Recente"] = {
443642,
},
["Contraerea Titanica"] = {
443644,
444899,
},
["Contraerea Titanica - Avvio"] = {
443645,
},
["[DNT] Giant Robot Cosmetic Cannon"] = {
443648,
},
["[DNT] Homing Missile Aura"] = {
443651,
},
["[DNT] Shield"] = {
443652,
1253693,
},
["Corriere Affascinante"] = {
443660,
},
["Zelo Nerubiano"] = {
443661,
},
["Scarica di Tenebre Infestata"] = {
443667,
443718,
},
["Vittoria Brillante"] = {
443669,
443671,
},
["[DNT] Weaver - Level 2 Unlock"] = {
443674,
},
["[DNT] Weaver - Level 3 Unlock"] = {
443675,
},
["[DNT] Weaver - Level 4 Unlock"] = {
443676,
},
["[DNT] General - Level 1 Unlock"] = {
443677,
},
["[DNT] General - Level 2 Unlock"] = {
443679,
},
["[DNT] General - Level 3 Unlock"] = {
443680,
},
["[DNT] General - Level 4 Unlock"] = {
443681,
},
["[DNT] Vizier - Level 1 Unlock"] = {
443682,
},
["[DNT] Vizier - Level 2 Unlock"] = {
443683,
},
["[DNT] Vizier - Level 3 Unlock"] = {
443684,
},
["[DNT] Vizier - Level 4 Unlock"] = {
443686,
},
["Dracombra - Aura Scenario Sseratus"] = {
443687,
},
["Candela Sacra"] = {
443688,
},
["Vittoria Tossica"] = {
443689,
443711,
},
["Giaco di Cuoio dello Speleologo"] = {
443695,
},
["Calzature di Cuoio dello Speleologo"] = {
443696,
},
["Mezziguanti Pratici dello Speleologo"] = {
443697,
},
["Cappello Pratico dello Speleologo"] = {
443698,
},
["Pantaloni Pratici dello Speleologo"] = {
443699,
},
["Spallacci Pratici dello Speleologo"] = {
443700,
},
["Fascia Pratica dello Speleologo"] = {
443701,
},
["Fasce di Cuoio dello Speleologo"] = {
443702,
},
["Usbergo di Chitina del Braccatore"] = {
443703,
},
["Stivali di Chitina del Braccatore"] = {
443704,
},
["Guardamani Foderati Rinforzati del Braccatore"] = {
443705,
},
["Copritesta Rinforzato del Braccatore"] = {
443706,
},
["Gambali Rinforzati del Braccatore"] = {
443707,
},
["Spallacci Foderati Rinforzati del Braccatore"] = {
443708,
},
["Cinturone Rinforzato del Braccatore"] = {
443709,
},
["Polsiere di Chitina del Braccatore"] = {
443710,
},
["Glamrok Pet Unlock <DNT>"] = {
443712,
},
["Title Unlock <DNT>"] = {
443713,
},
["Pepe Unlock <DNT>"] = {
443714,
},
["Toy Unlock <DNT>"] = {
443715,
},
["Quest Unlock <DNT>"] = {
443716,
},
["Ragnetto Tenebroso"] = {
443720,
443723,
443726,
443728,
443733,
464936,
},
["Individuatore di Bestie delle Nebbie"] = {
443721,
},
["Tesoro Segreto"] = {
443732,
},
["Brace Unificatrice"] = {
443735,
447303,
},
["Scintilla di Beledar"] = {
443736,
446224,
446234,
},
["Fiamma Rituale"] = {
443737,
1218411,
1218431,
},
["11.0 Trasporto Cassa - Arathi"] = {
443738,
},
["Magia Scheggiante"] = {
443739,
},
["Protezione di Sseratus"] = {
443741,
443746,
},
["[DNT] Play Fight"] = {
443744,
},
["Ping Stormguard Death [DNT]"] = {
443756,
},
["On Quest Accept - Urtago to Outpost"] = {
443757,
},
["Impeto Adrenalinico"] = {
443762,
446108,
455571,
},
["Particella Arcana"] = {
443763,
},
["Abbraccio dell'Ape di Cenere"] = {
443764,
451698,
451699,
451980,
451983,
},
["[DNT] Scorpion Boss Summon"] = {
443765,
},
["Glow Visual [DNT]"] = {
443767,
},
["Costume da Civile di Gundargaz"] = {
443769,
461972,
},
["Brigliavento"] = {
443770,
443771,
443787,
},
["Furia del Corvo della Tempesta"] = {
443773,
449440,
449441,
},
["Raccolta Benedizione"] = {
443791,
},
["Incompiuto"] = {
443792,
},
["Malfunzionamento Console"] = {
443799,
443800,
443802,
},
["[DNT] Summon Niffen"] = {
443805,
},
["Folgore del Ricordo"] = {
443810,
443811,
445955,
445957,
},
["Nutrimento di Freya"] = {
443814,
460657,
},
["[DNT] 11.0 Z1 - Ultra Rare Robot Attack - On Quest (RPS)"] = {
443815,
},
["[DNT] Cosmetic - Sleeping Giants"] = {
443817,
443821,
},
["[DNT] Giant Robot Fight Aura Removals"] = {
443818,
470512,
},
["[DNT] ARTC - ALW"] = {
443820,
},
["[DNT] Kill Credit Sheep"] = {
443822,
},
["Oscurità Inghiottente"] = {
443831,
443833,
443842,
445980,
451409,
451411,
451412,
},
["Comunione Afotica"] = {
443832,
445138,
449986,
450020,
450051,
450054,
450072,
450073,
450166,
450174,
461078,
461218,
},
["Tempeste Fiammeggianti"] = {
443835,
},
["Impeto Desolato"] = {
443839,
443840,
443841,
},
["Reuse [DNT] - DJT"] = {
443843,
},
["Dispersione Purificatore d'Aria"] = {
443844,
},
["Gleaming [DNT]"] = {
443845,
},
["Dragonblight - Purge Corpses - Scenario Aura [DNT]"] = {
443859,
},
["Aria Purificata"] = {
443860,
443862,
1217812,
},
["Trasporto Granuli di Fuoco"] = {
443865,
},
["Lancio Carburante"] = {
443867,
},
["Creazione Totem"] = {
443874,
443875,
1217842,
1217860,
},
["Cos'è Stato?!?"] = {
443876,
},
["[DNT] Remove Giant Auras"] = {
443883,
443884,
443885,
},
["Infusione Abissale"] = {
443888,
443891,
443896,
443903,
443905,
443906,
443907,
444011,
444297,
445941,
454037,
454040,
456811,
456812,
456815,
463936,
},
["[DNT] Slow"] = {
443890,
},
["Void Touched"] = {
443893,
443922,
},
["[DNT] Death Board Conversation"] = {
443894,
},
["Portalkeeper Visual [DNT]"] = {
443904,
1218711,
1238025,
},
["[DNT] Cover Spell Nourishment"] = {
443912,
},
["Schegge di Metallo"] = {
443913,
},
["Condotto Abissale"] = {
443915,
443919,
444306,
444309,
444310,
444356,
444429,
444456,
444460,
444495,
444690,
450850,
454028,
463667,
465007,
471319,
},
["Garrota di Filaferro"] = {
443924,
443926,
},
["[DNT] Disable Player Auto Attack"] = {
443927,
},
["[DNT] Player Idle Anim Replacement"] = {
443928,
},
["Scarabei Cercatori"] = {
443929,
443943,
450364,
450365,
},
["[DNT] Deviate Fish Scenario Marker"] = {
443932,
},
["Spirit Transform [DNT]"] = {
443946,
443989,
444003,
444012,
},
["Spirit Visual [DNT]"] = {
443947,
},
["Bracciali Leggeri di Piume di Corvo"] = {
443949,
},
["Artigli del Tuonassalto Roboante"] = {
443950,
},
["Veste Logora del Fronte Tempestoso"] = {
443951,
},
["Soul Burst [DNT]"] = {
443955,
},
["Fibbia dell'Ape Operosa"] = {
443958,
},
["Stivali Volanti Rinforzati"] = {
443960,
},
["Usbergo del Polline Infuocato"] = {
443961,
},
["Brigata Sacra"] = {
443962,
443963,
443965,
450909,
450964,
},
["Guardians: Baron (DNT)"] = {
443966,
},
["[DNT] Deviate Fish Buff Randomizer"] = {
443967,
444025,
},
["Guardiani"] = {
443968,
443974,
},
["Tracciatore di Nebbia"] = {
443970,
},
["Tossina Gelasangue"] = {
443978,
443981,
445974,
},
["Rimpinzato di Miele"] = {
443983,
},
["Busta Arcana"] = {
443985,
},
["Summon: Disc [DNT]"] = {
443987,
},
["Ondata di Ragnatele"] = {
443998,
444000,
444029,
444030,
},
["[DNT] Talk To Me"] = {
444004,
1215607,
1224470,
1261314,
1265796,
1273012,
1280619,
},
["Campione del Destriero"] = {
444005,
},
["Teleport to Hillside [DNT]"] = {
444006,
},
["Teleport to HIllside (2s Delay) [DNT]"] = {
444007,
},
["Cavalcata Inarrestabile"] = {
444008,
444932,
444936,
445163,
448936,
455044,
},
["Carica della Morte"] = {
444010,
444347,
461461,
},
["[DNT] Normal Phase"] = {
444013,
444014,
},
["Chest Blocker [DNT]"] = {
444015,
},
["Somministrazione Siero Antiparalisi"] = {
444021,
451574,
},
["[DNT] 11.0 Z1 - WQ - Giant Robot Fight - Teleport to Start - South"] = {
444026,
},
["Coltivazione tra le Nuvole"] = {
444027,
},
["[DNT] Cloud Farming Credit"] = {
444028,
},
["Fiamma Malvagia"] = {
444031,
},
["[DNT] Aggro Puppets"] = {
444032,
},
["Carestia di Biancachioma"] = {
444033,
},
["Sete Famelica"] = {
444037,
},
["Apocalisse Totale"] = {
444040,
444244,
},
["Conquista di Nazgrim"] = {
444052,
},
["Kill Credit: Drills Powered [DNT]"] = {
444053,
},
["[DNT] Shadowy Fog Beast"] = {
444058,
449478,
},
["[DNT] Giant Robot Fight Accessibility Aura Removals"] = {
444060,
},
["Despawn Shadeling [DNT]"] = {
444064,
},
["[DNT]Fireworks Celebration"] = {
444065,
},
["Contratto della Mietitrice del Vuoto"] = {
444067,
448621,
448643,
},
["Avambracci dell'Oscurità Crescente"] = {
444068,
},
["Furia dei Cavalieri"] = {
444069,
},
["Fibbia dell'Impeto Adrenalinico"] = {
444070,
},
["Stivaloni della Fiamma Unificatrice"] = {
444071,
},
["Paramani del Portatore della Torcia Benedetto"] = {
444073,
},
["Aiuto dei Cavalieri"] = {
444074,
},
["Pelle Rinforzata di Carapace"] = {
444075,
},
["Pelle Infusa di Cristalli"] = {
444076,
},
["Pelle Irrequieta"] = {
444077,
},
["Pelle Coperta di Spore"] = {
444078,
},
["Pelle Infusa di Faglia"] = {
444079,
},
["[DNT] King Mosh Scenario Marker"] = {
444080,
},
["Patto dell'Apocalisse"] = {
444083,
444726,
453773,
},
["[DNT] 11.0 Z1 - WQ - Giant Robot Fight - Teleport to Start - East"] = {
444084,
},
["Legatura d'Armatura di Chitina"] = {
444086,
},
["Fascia per Arma Toccata dalla Tempesta"] = {
444087,
},
["Dragonblight - Rescue Tadpoles - Scenario Aura [DNT]"] = {
444092,
},
["[DNT] 11.0 Z1 - WQ - Giant Robot Fight - Teleport to Start - North"] = {
444093,
},
["Pioggia Caustica"] = {
444094,
456762,
456841,
456853,
1308801,
1308835,
1308839,
1308841,
},
["Gabbia del Girino Pinnafredda Aperta - Lancio Giocatore"] = {
444096,
},
["Furia Gelida di Cacciatroll"] = {
444097,
444834,
},
["Minaccia dei Giurafauce"] = {
444099,
},
["Insediamento Fungino"] = {
444100,
},
["Potenziamento d'Armatura Tempestoso"] = {
444102,
},
["Potenziamento d'Armatura del Difensore"] = {
444103,
},
["Potenziamento d'Armatura a Doppio Strato"] = {
444104,
},
["Cappello dello Speziale"] = {
444105,
},
["Cappello dell'Alchimista Nerubiano"] = {
444106,
},
["Grembiule del Forgiacciaio"] = {
444107,
},
["Grembiule del Mastro Forgiatore Terrigeno"] = {
444108,
},
["Guanti del Forgiascarti"] = {
444110,
},
["Guanti Lunghi del Signore degli Scarti Caricati"] = {
444111,
},
["Cesto del Giardiniere"] = {
444112,
},
["Pacchetto dell'Erbalista Legapietra"] = {
444113,
},
["Grembiule del Tagliagemme"] = {
444114,
},
["Copertura del Gioielliere Terrigeno"] = {
444115,
},
["Copertura del Plasmapelli"] = {
444116,
},
["Camice del Conciatore Arathi"] = {
444117,
},
["Pacchetto del Cercapelle"] = {
444118,
},
["Pacchetto del Braccatore Profondo"] = {
444119,
},
["Cappello del Cercapelle"] = {
444120,
},
["Cappello del Braccatore Profondo"] = {
444121,
},
["Tamburi Tonanti"] = {
444122,
444257,
},
["[DNT] Summon Guardian: Noli Marlen"] = {
444125,
444126,
},
["Spirito Instancabile"] = {
444128,
444136,
444137,
455126,
},
["[DNT] Fog Tracer Override Aura"] = {
444129,
},
["Water Heal [DNT]"] = {
444130,
444133,
},
["Lama Distorta della Mietitrice del Vuoto"] = {
444135,
},
["[DNT] King Gordok Scenario Marker"] = {
444138,
},
["Tempi della Corsa: Deriva di Dornogal"] = {
444141,
},
["Tempi della Corsa: Perizia del Presidio della Tempesta"] = {
444142,
},
["Tempi della Corsa: Branca del Bacino"] = {
444143,
},
["Tempi della Corsa: Strade Sopraelevate"] = {
444144,
},
["Detonazione Incontrollata"] = {
444145,
444173,
444175,
},
["Tempi della Corsa: Cammino del Cumulonembo"] = {
444146,
},
["Tempi della Corsa: Curve di Mineralia"] = {
444147,
},
["Tempi della Corsa: Intrecci delle Officine Terrigene"] = {
444148,
},
["Tempi della Corsa: Escursione nelle Profondità Risonanti"] = {
444149,
},
["Tempi della Corsa: Atrio Brulicante"] = {
444150,
},
["Tempi della Corsa: Crociera nel Fiume Torrenziale"] = {
444151,
},
["Tempi della Corsa: Torsioni di Taelloch"] = {
444152,
},
["Tempesta di Morbo"] = {
444153,
444160,
444172,
444174,
444177,
444180,
},
["Tempi della Corsa: Passo del Presidio d'Opportunità"] = {
444154,
},
["Tempi della Corsa: Decorso di Dunelle"] = {
444155,
},
["Tempi della Corsa: Traversata di Tenir"] = {
444156,
},
["Tempi della Corsa: Discesa del Baluardo della Luce"] = {
444157,
},
["Tempi della Corsa: Passo di Pietraferma"] = {
444158,
},
["Tempi della Corsa: Meandri di Mereldar"] = {
444159,
},
["Tempi della Corsa: Avventura di Velhan"] = {
444161,
},
["Tempi della Corsa: Intreccio della Città dei Fili"] = {
444162,
},
["Tempi della Corsa: Immersione nelle Profondità Esasperanti"] = {
444163,
},
["Tempi della Corsa: Ala della Tessitrice"] = {
444164,
},
["Implementazioni Crudeli di Ky'veza"] = {
444166,
},
["Tempi della Corsa: Scatto di Rak-Ahat"] = {
444167,
},
["Tempi della Corsa: Tuffo nella Fossa"] = {
444168,
},
["Tempi della Corsa: Fuga dal Forte d'Assedio"] = {
444169,
},
["Comparsa Gusciocorno Vorace"] = {
444170,
444179,
},
["Fiamma Errante"] = {
444176,
},
["Pestatura di Khaz Algar"] = {
444181,
},
["Trattato Algari sull'Erbalismo"] = {
444182,
},
["Trattato Algari sull'Estrazione"] = {
444183,
},
["Trattato Algari sulla Forgiatura"] = {
444184,
},
["Trattato Algari sulla Conciatura"] = {
444185,
},
["Trattato Algari sulla Sartoria"] = {
444186,
},
["Trattato Algari sull'Alchimia"] = {
444187,
},
["Trattato Algari sull'Incantamento"] = {
444188,
},
["Trattato Algari sull'Oreficeria"] = {
444189,
},
["Legnoverde Codificato"] = {
444190,
},
["Cifrario Sterminato"] = {
444191,
},
["Sigillo di Lunacupa: Ascensione"] = {
444192,
},
["Sigillo di Lunacupa: Radiosità"] = {
444193,
},
["Sigillo di Lunacupa: Simbiosi"] = {
444194,
},
["Sigillo di Lunacupa: Vivacità"] = {
444195,
},
["Torcia dell'Inquisitore"] = {
444196,
},
["Torcia del Vagabondo"] = {
444197,
},
["Stampella Attenta del Vagabondo"] = {
444198,
},
["Bacchetta Vincolante del Vagabondo"] = {
444199,
},
["Stampella dell'Inquisitore"] = {
444200,
},
["Bacchetta dell'Inquisitore"] = {
444201,
},
["Runa Vantus - Palazzo dei Nerub'ar"] = {
444203,
457609,
458642,
458667,
458668,
458674,
458694,
},
["Piuma dello Scriba Leggera"] = {
444204,
},
["Piuma della Lingua d'Argento"] = {
444205,
},
["Verga da Mescolatura dell'Alchimista Lesto"] = {
444206,
},
["Verga da Mescolatura dell'Alchimista Paziente"] = {
444207,
},
["Mattarello Bruciato"] = {
444208,
},
["Mattarello Inciso"] = {
444209,
},
["Missiva Algari dell'Aurora"] = {
444210,
},
["Missiva Algari della Bramosia"] = {
444211,
},
["Missiva Algari della Folgore"] = {
444212,
},
["Missiva Algari dell'Armonia"] = {
444213,
},
["Missiva Algari dell'Impareggiabile"] = {
444214,
},
["Missiva Algari della Lama Veloce"] = {
444215,
},
["Contratto - Adunanza delle Profondità"] = {
444217,
454934,
454935,
454936,
},
["Contratto - Arathi dei Precipizi Sacri"] = {
444218,
454937,
454938,
454939,
},
["Contratto - Fili Recisi"] = {
444219,
454940,
454941,
454942,
},
["Contratto - Concilio di Dornogal"] = {
444220,
454931,
454932,
454933,
},
["Inchiostro d'Ombra"] = {
444221,
},
["Inchiostro Assolato"] = {
444222,
},
["Trattato Algari sull'Ingegneria"] = {
444223,
},
["Trascrizione: Ascensione"] = {
444224,
},
["Trascrizione: Vivacità"] = {
444225,
},
["Trascrizione: Simbiosi"] = {
444226,
},
["Trascrizione: Radiosità"] = {
444227,
},
["Missiva Algari dell'Ingegno"] = {
444229,
},
["Missiva Algari della Parsimonia"] = {
444230,
},
["Missiva Algari della Creazione Multipla"] = {
444231,
},
["Missiva Algari della Velocità di Creazione"] = {
444232,
},
["Missiva Algari della Precisione"] = {
444233,
},
["Missiva Algari della Percezione"] = {
444234,
},
["Missiva Algari della Destrezza"] = {
444235,
},
["Trattato Algari sulla Scuoiatura"] = {
444236,
},
["[DNT] Gahz'rilla Scenario Marker"] = {
444237,
},
["Ingredient A Visuals"] = {
444239,
1246523,
},
["Ingredient B Visuals"] = {
444240,
1246525,
},
["Ingredient C Visuals"] = {
444241,
1246526,
},
["Globi Scheggiati"] = {
444256,
},
["Chelicero del Behemoth Corrotto"] = {
444258,
},
["[DNT] Spider Eyes Scenario Marker"] = {
444262,
},
["Veleno Digestivo"] = {
444264,
},
["Bussola della Famiglia Barbabronzea"] = {
444265,
444266,
444312,
},
["[DNT] Desk Jump"] = {
444267,
444268,
},
["Voce di Azeroth"] = {
444270,
},
["Coagulo Strisciante"] = {
444271,
444282,
},
["Ping: First fog trace hit [DNT]"] = {
444272,
},
["Arma da Fuoco del Lampionaio"] = {
444274,
444277,
},
["Siringa Terrificante"] = {
444276,
452839,
},
["[DNT] Spider Eyes Credit Normal"] = {
444279,
444300,
},
["Kobold Carry Scrap [DNT]"] = {
444281,
},
["Teletrasporto Robot"] = {
444283,
463322,
},
["Archiviazione Ricordi"] = {
444287,
},
["Dardo di Ragnatela"] = {
444288,
},
["Autorità del Signore dello Sciame"] = {
444292,
},
["Segnale Bersaglio"] = {
444293,
},
["PushActionset Spawn Kobold Scrounger [DNT]"] = {
444295,
},
["Offers Sargerite [DNT]"] = {
444299,
},
["Discesa dal Filamento"] = {
444305,
},
["Fiala Congelata"] = {
444308,
},
["Fiala di Feromoni"] = {
444311,
},
["[DNT] Cancel Beckon Conversation + Despawn Clones + Send Event"] = {
444315,
},
["Demotivato"] = {
444317,
},
["[DNT] Rummaging"] = {
444320,
},
["[DNT] Become Active"] = {
444321,
},
["Braci Vitali"] = {
444322,
444323,
},
["Cuortonante"] = {
444324,
444325,
444326,
444411,
},
["Veleno Nerubiano"] = {
444330,
444331,
},
["[DNT] Cloud Farming Time"] = {
444334,
},
["[DNT] Check for Mount"] = {
444335,
},
["Medaglione del Concorrente Algari"] = {
444336,
},
["Fregio dell'Alacrità del Concorrente Algari"] = {
444337,
},
["Emblema del Concorrente Algari"] = {
444338,
},
["[DNT] Spawn Shadeling Event"] = {
444339,
},
["[DNT] Summon Shadeling Periodic Aura"] = {
444340,
},
["[DNT] Spider Eyes Credit Large"] = {
444342,
444343,
},
["[DNT] Spider Eyes Credit Small"] = {
444344,
444345,
},
["Detonazione Cristalli di Carburante"] = {
444348,
},
["Attivazione alla Morte"] = {
444350,
},
["Need Sparks of War [DNT]"] = {
444352,
1305834,
},
["Scintilla di Guerra"] = {
444353,
1305835,
},
["(DNT) Zen Pilgrimage"] = {
444357,
},
["Luce del Profeta"] = {
444358,
444361,
},
["[DNT] Unkillable"] = {
444359,
},
["Forza dei Krokul"] = {
444360,
444362,
},
["[DNT] Apply Volatile Fuel Periodic"] = {
444365,
},
["(DNT) Ride Earthen Power Suit"] = {
444367,
444371,
},
["[DNT] Volatile Fuel Dummy"] = {
444369,
},
["Veglia Oscura"] = {
444374,
},
["[DNT] Cosmetic - Black Cloud, Desaturate, Vertex (HCR)"] = {
444375,
449814,
},
["Ematemisi"] = {
444376,
},
["[DNT] Alleria Defend Dive"] = {
444384,
},
["Ira dell'Oratore"] = {
444408,
444438,
444442,
444446,
444451,
444452,
},
["Grant Kill Credit: Photo taken [DNT]"] = {
444412,
},
["Scarica Pestilenziale"] = {
444414,
},
["Carica Feroce"] = {
444415,
444421,
444422,
1214529,
1214530,
},
["Open Lock, Trigger Rummaging [DNT]"] = {
444417,
},
["Cittadino Onorato"] = {
444428,
},
["DNT Flag tracker"] = {
444437,
457755,
457812,
457823,
457824,
457825,
457826,
1279795,
1280735,
1280744,
1285663,
},
["[DNT] Event"] = {
444440,
1223233,
1223237,
1230107,
1244598,
1246373,
1300075,
},
["[DNT] Say"] = {
444441,
463524,
1266963,
},
["[DNT] Pause Idle Animation"] = {
444443,
},
["(DNT) Cancel Summons"] = {
444450,
1224103,
1231359,
1232476,
},
["Dragonblight - Champion's Call - Scenario Aura [DNT]"] = {
444459,
},
["Wave Spawn Blocker [DNT]"] = {
444472,
},
["Stridio Isterico"] = {
444473,
},
["[DNT] Fog teleport"] = {
444475,
},
["Istinti Controllati"] = {
444483,
444487,
444720,
454214,
463192,
},
["[DNT] Quilboar Scenario Marker"] = {
444485,
},
["Tempesta di Raffiche"] = {
444486,
},
["Organo Corrosivo del Terrore dei Cieli"] = {
444488,
},
["Marchiato dall'Acido"] = {
444489,
},
["Idrobolla"] = {
444490,
},
["Aspiratore di Fuchi del Miele"] = {
444491,
444657,
444729,
444730,
444745,
444753,
},
["Ingordigia Schiumante"] = {
444492,
445422,
445491,
445506,
445511,
445531,
445535,
445539,
445561,
445574,
445585,
445632,
445719,
445724,
445763,
445777,
445778,
445790,
445797,
445818,
445820,
445946,
445947,
445948,
445950,
445952,
454014,
458056,
460043,
462020,
},
["Ingresso del PNG nel Gruppo"] = {
444493,
},
["Invocazione Terrori"] = {
444497,
444712,
},
["Lince degli Arathi"] = {
444498,
444499,
},
["Lettura dell'Invito del Visir"] = {
444500,
444501,
},
["Collasso del Condotto"] = {
444502,
},
["Turbocarica di Forgiafuoco"] = {
444503,
},
["Espulsioni del Condotto"] = {
444504,
444506,
444507,
444510,
},
["Distribuzione Feromoni"] = {
444514,
},
["Stay a While [DNT]"] = {
444516,
1235106,
1240473,
1252763,
},
["Delayed Update Zone Auras and Phase Shift and Start Convo"] = {
444560,
444562,
444564,
},
["Trasporto Torcia degli Arathi"] = {
444572,
444630,
},
["Attizzamento Fiamma"] = {
444609,
444610,
444611,
444612,
460838,
460871,
460872,
},
["Calore della Fiamma Eterna"] = {
444614,
},
["[DNT] Science Magic"] = {
444615,
},
["Luce Purificante Potenziata"] = {
444617,
444618,
444619,
},
["Contraerea Titanica - Missile"] = {
444620,
},
["Protezione della Salvezza"] = {
444621,
444622,
444628,
444693,
445055,
},
["Symbiosis: Dummy Spell"] = {
444623,
},
["Vivacity: Dummy Spell"] = {
444627,
},
["Evolution: Dummy Spell"] = {
444629,
},
["Shine: Dummy Spell"] = {
444632,
},
["Aura - PushActionset Spawn Kobold Scrounger [DNT]"] = {
444635,
},
["Dardo di Plasma Titanico"] = {
444638,
},
["Trigger aggro {DNT}"] = {
444639,
},
["Frecce Infinite"] = {
444640,
444641,
444645,
444648,
444684,
},
["[DNT] Flame Emergence"] = {
444642,
},
["Erba Lincea"] = {
444650,
},
["Discard Junk [DNT]"] = {
444660,
},
["Festeggiamento!"] = {
444674,
444676,
},
["Schegge Mutevoli"] = {
444675,
},
["Velocità Inebriante"] = {
444685,
1217500,
},
["[DNT] Cave Escaped Credit"] = {
444689,
},
["Combinazione delle Offerte"] = {
444691,
},
["Ferita Selvaggia"] = {
444697,
444702,
444704,
458067,
},
["[DNT] Summon Rare"] = {
444699,
},
["Invocazione di Morte"] = {
444700,
},
["Evocazione: Globo dei Titani"] = {
444708,
444811,
},
["Folgore del Globo"] = {
444709,
444710,
444714,
},
["Trasporto Mieldifuoco"] = {
444711,
},
["Movimento di Dorn"] = {
444718,
},
["Traino di Dorn"] = {
444721,
444725,
},
["[DNT] Cave Escort ongoing"] = {
444723,
444724,
},
["Ira dei Templari"] = {
444728,
},
["Objective Completed [DNT]"] = {
444742,
444744,
444748,
444750,
},
["Perdita dell'Amore"] = {
444746,
},
["[PH] Summoning Eligibility"] = {
444749,
},
["Lancio Sfuggente"] = {
444752,
444754,
},
["Cera Ribollente"] = {
444755,
448000,
448001,
},
["Illusionismo"] = {
444756,
},
["Conquista Apocalittica"] = {
444763,
},
["Supremazia del Carnefice"] = {
444767,
},
["Disfatta Imminente"] = {
444769,
445606,
},
["Pulsione Mortale"] = {
444770,
445630,
},
["Lame Travolgenti"] = {
444772,
},
["Completamento Feroce"] = {
444773,
458689,
},
["Mietitempesta"] = {
444775,
446005,
},
["Agilità Brutale"] = {
444777,
},
["Ciclone Epurante"] = {
444778,
},
["Malizia del Carnefice"] = {
444779,
},
["Idle .5 sec - Explode [DNT]"] = {
444782,
1257686,
},
["Immagine Fantasma"] = {
444784,
},
["Persico Cruento"] = {
444785,
},
["Storione Cristallino"] = {
444786,
},
["Rodeo di Bismuto"] = {
444787,
},
["Sanguinerola Sgranocchiatrice"] = {
444788,
},
["Lucerna Sussurrante"] = {
444789,
456158,
},
["Trota Branchiadoro"] = {
444790,
},
["Pesce Arcobaleno Speculare"] = {
444791,
},
["Leucisco Procrastinatore"] = {
444792,
},
["Luccio di Dorn"] = {
444793,
},
["Grandocchio Ruggente"] = {
444794,
},
["Pesce Martello di Arathor"] = {
444795,
456584,
456585,
},
["Pseudocromide Regale"] = {
444796,
},
["Squalo dei Bassifondi Kaheti"] = {
444797,
},
["Ombropesce Pallido"] = {
444798,
},
["Pescecane Sanguinario"] = {
444799,
},
["Corvo di Mare Spinoso"] = {
444800,
},
["Pesce Lanterna della Regina"] = {
444801,
},
["Pesce Ghoul Maledetto"] = {
444802,
},
["Celacanto Risvegliato"] = {
444803,
},
["[DNT] Cancel All Convos + Update Phase + Zone Auras"] = {
444818,
},
["Arathi Carry Crate (DEPRECATED)"] = {
444819,
},
["Trappola della Guardaboschi Oscura"] = {
444820,
444824,
1228135,
},
["[DNT] Power Crystals Scenario Marker"] = {
444821,
},
["Gioia dei Terrigeni"] = {
444822,
},
["Registrazione Ricordo"] = {
444823,
445897,
445898,
449632,
},
["Barriera Reattiva"] = {
444827,
},
["Evocazioni della Regina"] = {
444829,
444833,
444907,
444908,
444910,
444911,
444940,
444965,
445037,
445045,
445047,
445049,
445050,
455288,
},
["Evocazione: Guardiano Perduto"] = {
444830,
},
["Evocazione: Araldo Dimenticato"] = {
444835,
},
["[DNT] Abandon Lamplighter's Duty"] = {
444837,
444838,
465149,
},
["[DNT] Abandon 2A or 2B"] = {
444839,
},
["Condotto della Fiamma"] = {
444843,
},
["Polmoni Potenziati"] = {
444845,
},
["Demon Visual [DNT]"] = {
444847,
},
["Flame Visual [DNT]"] = {
444848,
},
["[DNT] Lightning Bolt - Target Lock - Cone - A1"] = {
444897,
},
["[DNT] Lightning Bolt - Target Lock - Aura"] = {
444898,
},
["[DNT] Flak Bunny Aura"] = {
444900,
},
["<DNT> Cover"] = {
444902,
445519,
1300062,
1300499,
1311618,
1311622,
1311624,
1311626,
},
["Benedizione della Fiamma"] = {
444912,
444914,
1290566,
},
["Redundant Update Zone Auras, Phase Shift, and Interactions"] = {
444913,
},
["Alimentazione del Pilastro"] = {
444924,
},
["Azione Evasiva"] = {
444926,
444929,
},
["Dragonblight - Jaraxxus - Scenario Aura [DNT]"] = {
444930,
},
["Assalto Indisturbato"] = {
444931,
},
["Camuffamento da Insetto Impeccabile"] = {
444933,
},
["[DNT] Isle of Dorn - Sound Squisher - Zone Tone -12db"] = {
444934,
},
["Fiale Specializzate"] = {
444939,
},
["[DNT] Bug Disguise - Flappy"] = {
444942,
},
["Artigliata Tagliente"] = {
444944,
470383,
1216056,
1295274,
},
["[DNT] Bug Disguise - Sturdy"] = {
444948,
},
["Spira del Cristallo"] = {
444950,
},
["Baratro della Follia"] = {
444954,
444977,
444982,
444983,
1287686,
1290736,
},
["Ragnatela del Maestro delle Spie"] = {
444958,
444959,
},
["Ira dell'Arcimago"] = {
444968,
},
["Abilità Infallibile"] = {
444974,
444976,
444981,
},
["Assalto Preventivo"] = {
444979,
444997,
},
["[DNT] Pheromone Cloud"] = {
444984,
444989,
444990,
},
["Insegnamenti di Geloincanto"] = {
444986,
458411,
460568,
471742,
},
["Segnale Passeggero"] = {
444988,
},
["[DNT] Web Rim Ring"] = {
444993,
},
["Priory Chest Spawn Ping [DNT]"] = {
444994,
},
["Totem Crescente"] = {
444995,
455593,
455630,
456356,
456359,
458600,
1221347,
1221348,
},
["Esoscheletro Tossico"] = {
444998,
445015,
},
["<DNT> In Aegwynn's Chamber"] = {
444999,
},
["Essere Putrido"] = {
445001,
445005,
},
["Vittoria delle Profondità Oscure"] = {
445002,
445003,
},
["<DNT> Start Conversation"] = {
445004,
445520,
445873,
471840,
1226931,
},
["PvP War Mode Event Chest [DNT]"] = {
445007,
},
["[DNT] Run Script"] = {
445012,
463430,
},
["Contusione Spettrale"] = {
445016,
1331562,
1331571,
1331579,
},
["Ricordo del Manganello"] = {
445018,
445057,
445058,
},
["Vittoria Fungina"] = {
445020,
445139,
445156,
},
["[DND]Kill Credit"] = {
445022,
},
["Elementi Turbinanti"] = {
445024,
453399,
453400,
453403,
453404,
},
["Rimbalzo Totemico"] = {
445025,
458269,
458270,
},
["Totem Giganti"] = {
445026,
458016,
},
["Richiamo Lesto"] = {
445027,
457676,
457678,
457679,
457680,
},
["Maestria nelle Infusioni"] = {
445028,
},
["Nucleo d'Amplificazione"] = {
445029,
456369,
},
["Barriera di Vento"] = {
445031,
457387,
457390,
},
["Condensatore d'Impulsi"] = {
445032,
},
["Infusioni di Supporto"] = {
445033,
},
["Totem Vivaci"] = {
445034,
458101,
458221,
461242,
467306,
},
["Flusso Diviso"] = {
445035,
},
["Coordinazione Totemica"] = {
445036,
},
["Lean Anim [DNT]"] = {
445044,
},
["Essenza dell'Accolito"] = {
445051,
445079,
445129,
445152,
445161,
445162,
445164,
445177,
445208,
451848,
},
["[DNT] Lazy Peons Scenario Marker"] = {
445056,
},
["Evocazione: Bambina Misteriosa"] = {
445059,
445061,
},
["Rimozione Rottame"] = {
445060,
},
["[DNT] Waxy Goo Aura"] = {
445062,
},
["Fighter Ping [DNT]"] = {
445063,
450775,
450970,
450996,
451013,
},
["Dracombra - Aura Scenario Thorim"] = {
445064,
},
["Uovo Mercuriale di Ovi'nax"] = {
445066,
},
["Wax-coated [DNT]"] = {
445072,
},
["Forma della Fiamma"] = {
445074,
445075,
445134,
},
["Filetto allo Spiedo"] = {
445082,
},
["Stufato Semplice"] = {
445083,
},
["Bistecca Scondita"] = {
445084,
},
["Micofiore Arrosto"] = {
445085,
},
["Micofiore Rosolato"] = {
445086,
},
["Chili dei Precipizi Sacri"] = {
445087,
},
["Kebab dell'Arteria del Nucleo"] = {
445088,
},
["Filetto al Fuoco"] = {
445089,
},
["Carne e Patate"] = {
445090,
},
["Costine Appiccichine"] = {
445091,
},
["Polpette Agrodolci"] = {
445092,
},
["Carne Secca Tenera del Crepuscolo"] = {
445093,
},
["Bocconcini Agrumati"] = {
445094,
},
["Bastoncini di Pesce Ardenti"] = {
445095,
},
["Filetto Glassato allo Zenzero"] = {
445096,
},
["Lupo di Mare"] = {
445097,
},
["Polpetta di Pinnafonda"] = {
445098,
},
["Zuppa Dolce e Piccante"] = {
445099,
},
["Specialità di Sushi"] = {
445100,
457302,
},
["Pesce e Patatine"] = {
445101,
},
["Frutti di Mare in Crosta di Sale"] = {
445102,
},
["Filetti Marinati"] = {
445103,
},
["Arrosto al Miele Sfrigolante"] = {
445104,
},
["Risotto al Micofiore"] = {
445105,
},
["Peperoncini di Caverna Ripieni"] = {
445106,
},
["Delizia del Pescatore"] = {
445107,
},
["Dono di Beledar"] = {
445108,
},
["Addio dell'Imperatrice"] = {
445109,
},
["Tagliere del Buffone"] = {
445110,
},
["Provviste dello Straniero"] = {
445111,
},
["Banchetto del Giorno Divino"] = {
445112,
457283,
},
["Banchetto della Mascherata di Mezzanotte"] = {
445113,
457285,
},
["Stufato di Tutto"] = {
445115,
455960,
},
["Pesce Fritto e Patatine"] = {
445116,
457301,
},
["Micofiore Affettato"] = {
445117,
},
["Bistecca Porzionata"] = {
445118,
},
["Brodo di Carne Speziato"] = {
445119,
},
["Cibo Abbondante"] = {
445120,
1226167,
},
["Lancia Fusa"] = {
445122,
},
["Morso Infuocato"] = {
445125,
},
["Filetto Fresco"] = {
445127,
},
["Esoscheletro Ardente"] = {
445130,
445133,
},
["[DNT] 11.0 Z1 - Giant Robot - Homing Missile - 1 (RPS)"] = {
445137,
},
["(DNT) Rubble Explosion"] = {
445140,
},
["Kill Credit: Sturdy Disguise Chosen [DNT]"] = {
445141,
},
["Kill Credit: Spiky Disguise Chosen [DNT]"] = {
445142,
},
["Kill Credit: Flappy Disguise Chosen [DNT]"] = {
445143,
},
["[DNT] Clear Disguise Tracking Quests"] = {
445144,
},
["Carica per Demolizione degli Arathi"] = {
445145,
445165,
446015,
},
["Spruzzo di Feromoni"] = {
445146,
},
["[DNT] EAB Spot"] = {
445147,
},
["[DNT] Crawling Brawl"] = {
445150,
445224,
445225,
},
["[DNT] Credit Timer"] = {
445157,
448407,
459333,
463966,
1248189,
1264963,
},
["[DNT]4.0 Dungeon - Grim Batol - General Umbriss Cosmetic Visual - ML"] = {
445160,
},
["[DNT] 11.0 Z1 - Giant Robot - Homing Missile FX"] = {
445166,
},
["[DNT] Cute Animals Scenario Marker"] = {
445167,
},
["Vittoria Illuminata"] = {
445169,
445179,
},
["[DNT] Kill Credit: Speak to Nebb"] = {
445172,
},
["Orrore Manifesto"] = {
445174,
445197,
},
["[DNT] Bug Disguise Area Aura"] = {
445175,
},
["Escursione Astrale"] = {
445176,
},
["Rissa Strisciante"] = {
445180,
454488,
454489,
},
["Apparizione Fuoco"] = {
445186,
},
["Raffica Attizzamicce"] = {
445191,
445195,
},
["[DNT] Maintain Scrit Summon"] = {
445196,
},
["Arsenale Interminabile di Sikran"] = {
445203,
447970,
},
["Pungiglione Fuso"] = {
445205,
445213,
},
["Puntura Rovente"] = {
445217,
445218,
},
["(DNT) Kill Credit: Rubble Destroyed"] = {
445219,
},
["[DNT]Boss spawn Fire ball"] = {
445221,
445226,
},
["(DNT) Throwing Coal"] = {
445228,
},
["[DNT] Teleport VFX"] = {
445229,
448016,
},
["Chest Spawn Ping [DNT]"] = {
445231,
445232,
445233,
},
["[DNT] Summon Brawl"] = {
445234,
445241,
445243,
},
["Puntura Statica"] = {
445236,
},
["Massacro Riverberante"] = {
445237,
445238,
445239,
445242,
445244,
445250,
},
["Spalatura di Carbone"] = {
445240,
},
["Raffica di Vilpigne"] = {
445245,
445254,
445258,
},
["Scoppio d'Acqua!"] = {
445248,
},
["Acquadator Extremo B.L."] = {
445249,
},
["Morso Dirompente"] = {
445251,
1270873,
1281713,
},
["Ricordo dell'Anima del Mondo"] = {
445256,
461913,
461941,
},
["Idolo di Punta di Freccia di Porcellana"] = {
445259,
445260,
446839,
458441,
458442,
458443,
458445,
458446,
458447,
458448,
458449,
458450,
},
["Via della Fonderia Corrotta"] = {
445269,
},
["Lancia di Luce di Faerin"] = {
445271,
},
["[DNT]Flag Pixy Defeated"] = {
445274,
},
["[DNT] Open Web Barrier"] = {
445277,
},
["Lanciafiamme Candela"] = {
445293,
},
["[DNT] Cancel All Conversations"] = {
445294,
464253,
},
["[DNT] Screen Smoke and Fire"] = {
445295,
},
["[DNT] Marker Aura - Dustwallow Marsh"] = {
445300,
},
["Aura dell'Accendifiamma"] = {
445301,
},
["[DNT] Candle Credit"] = {
445302,
},
["Onda d'Urto Malvagia"] = {
445304,
445305,
},
["Devastato dall'Acqua!"] = {
445306,
},
["Taglio di Chela"] = {
445311,
},
["(DNT) Autopilot Return"] = {
445316,
},
["Furia dei Cavalcatempesta"] = {
445317,
449095,
449096,
449097,
449099,
},
["Olio della Grazia di Beledar"] = {
445318,
451925,
451926,
451927,
451928,
451932,
451933,
},
["Stile Gioioso - Orchi"] = {
445319,
1236477,
},
["Celerità Radiosa"] = {
445320,
},
["Forza degli Ossequenti"] = {
445321,
},
["Intelletto del Concilio"] = {
445322,
449436,
449437,
449438,
},
["Verga Runica di Pietra del Nulla"] = {
445323,
462040,
},
["Bacchetta di Legno Incantata"] = {
445324,
},
["Canto del Ritorno Vitale Corazzato"] = {
445325,
},
["Stile Gioioso - Troll"] = {
445326,
1236480,
},
["Ornamento Illusorio - Cristallo"] = {
445327,
463679,
},
["Precisione Algari"] = {
445328,
},
["Stile Gioioso - Vulpera"] = {
445329,
1236483,
},
["Canto della Velocità Corazzata"] = {
445330,
},
["Autorità dell'Aria"] = {
445331,
448830,
448831,
448832,
448833,
448834,
},
["Stile Gioioso - Goblin"] = {
445332,
1236468,
},
["Radiosità Cristallina"] = {
445333,
},
["Canto dell'Elusione Corazzata"] = {
445334,
},
["Marcia della Cavalleria"] = {
445335,
449433,
449434,
449435,
},
["Autorità delle Tempeste"] = {
445336,
449018,
449019,
449020,
449022,
449023,
449024,
},
["Ornamento Illusorio - Ombra"] = {
445337,
463678,
},
["Olio di Mana Algari"] = {
445338,
451869,
451873,
451874,
},
["Autorità della Potenza Radiosa"] = {
445339,
448623,
448710,
448714,
448716,
448730,
448744,
},
["Versatilità Luccicante"] = {
445340,
},
["Autorità delle Profondità"] = {
445341,
449218,
449221,
449222,
449223,
},
["Stile Gioioso - Kul Tirani"] = {
445342,
1236471,
},
["Stile Gioioso - Draenei Forgialuce"] = {
445343,
1236472,
},
["Sussurro dell'Elusione Setosa"] = {
445344,
},
["Stile Gioioso - Troll Zandalari"] = {
445345,
1236485,
},
["Olio delle Tossine Profonde"] = {
445346,
451882,
451901,
451902,
451904,
451905,
451909,
451910,
451911,
451912,
},
["Emblema dell'Aralda Runico Incantato"] = {
445347,
},
["Sussurro del Ritorno Vitale Setoso"] = {
445348,
},
["Versatilità Radiosa"] = {
445349,
},
["Stile Gioioso - Non Morti"] = {
445350,
1236481,
},
["Tenacia degli Ossequenti"] = {
445351,
449116,
449117,
449118,
449120,
},
["Stile Gioioso - Umani"] = {
445352,
1236470,
},
["Agilità dei Cavalcatempesta"] = {
445353,
},
["Emblema dell'Aralda Dorato Incantato"] = {
445354,
},
["Scettro delle Magie Radiose"] = {
445355,
},
["Stile Gioioso - Elfi del Vuoto"] = {
445356,
1236482,
},
["Stile Gioioso - Meccagnomi"] = {
445357,
1236474,
},
["Colpo Critico Luccicante"] = {
445358,
},
["Maestria Maledetta"] = {
445359,
448331,
448332,
448333,
},
["Ornamento Illusorio - Rune"] = {
445360,
463677,
},
["Verga Runica di Bismuto"] = {
445361,
},
["Stile Gioioso - Gnomi"] = {
445362,
1236467,
},
["Stile Gioioso - Elfi della Notte"] = {
445363,
1236475,
},
["Destrezza Algari"] = {
445364,
},
["Stile Gioioso - Pandaren"] = {
445365,
1236478,
},
["Stile Gioioso - Tauren"] = {
445366,
1236479,
},
["Stile Gioioso - Elfi del Sangue"] = {
445367,
1236461,
},
["Marcia dell'Esploratore"] = {
445368,
},
["Attacco contro Ctar'nis"] = {
445369,
},
["Stile Gioioso - Orchi Mag'har"] = {
445370,
1236473,
},
["Polvere Speculare"] = {
445371,
},
["Verga Runica di Grinfiaferro"] = {
445372,
},
["Sussurro della Velocità Setosa"] = {
445373,
},
["Sussurro del Ritorno Vitale Corazzato"] = {
445374,
},
["Maestria Radiosa"] = {
445375,
},
["Sussurro della Velocità Corazzata"] = {
445376,
},
["Stile Gioioso - Tauren di Alto Monte"] = {
445377,
1236469,
},
["Ingegno Algari"] = {
445378,
},
["Astuzia del Concilio"] = {
445379,
449055,
449056,
449059,
449088,
},
["Percezione Algari"] = {
445380,
},
["Maestria Luccicante"] = {
445381,
},
["Stile Gioioso - Terrigeni"] = {
445382,
1236594,
},
["Versatilità Maledetta"] = {
445383,
448326,
448327,
448328,
},
["Celerità Luccicante"] = {
445384,
455488,
},
["Artisticità dei Legapietra"] = {
445385,
449111,
449112,
449113,
449114,
},
["Canto della Grazia Alata"] = {
445386,
449735,
449736,
449737,
},
["Colpo Critico Radioso"] = {
445387,
},
["Celerità Maledetta"] = {
445388,
448334,
448335,
448336,
},
["Canto della Rapidità d'Immersione"] = {
445389,
449743,
449744,
449752,
},
["Stile Gioioso - Nobili Oscuri"] = {
445390,
1236476,
},
["Stile Gioioso - Draenei"] = {
445391,
1236465,
},
["Sussurro dell'Elusione Corazzata"] = {
445392,
},
["Canto delle Zanne Prosciuganti"] = {
445393,
449739,
449740,
449741,
},
["Colpo Critico Maledetto"] = {
445394,
448337,
448338,
448339,
},
["Concentrato di Concentrazione"] = {
445395,
},
["Marcia del Difensore"] = {
445396,
},
["Stile Gioioso - Worgen"] = {
445397,
1236484,
},
["Parsimonia Algari"] = {
445398,
},
["Emblema dell'Aralda Logoro Incantato"] = {
445399,
},
["Stile Gioioso - Nani Ferroscuro"] = {
445400,
1236463,
},
["Ornamento Illusorio - Radiosità"] = {
445401,
463680,
},
["Stile Gioioso - Nani"] = {
445402,
1236466,
},
["Autorità della Determinazione Ardente"] = {
445403,
449209,
449210,
449211,
449212,
449213,
},
["Maestro dell'Acquadator Extremo!"] = {
445408,
},
["Grida Acute"] = {
445410,
445413,
},
["Via dell'Ammiraglia degli Arathi"] = {
445414,
},
["Via dell'Ascensione Nerubiana"] = {
445416,
},
["Via della Città in Rovina"] = {
445417,
},
["Via del Porto Assediato"] = {
445418,
464256,
},
["Richiamo Alacuta"] = {
445421,
445425,
445524,
445583,
},
["Vuoto Famelico di Alleria"] = {
445423,
},
["Via della Fortezza Crepuscolare"] = {
445424,
},
["[DNT] Dread in the Den - Escape Aura"] = {
445427,
},
["Abbondanza dei Sureki"] = {
445434,
},
["Via dell'Idromelificio Fiammeggiante"] = {
445440,
},
["Via delle Candele Protettive"] = {
445441,
},
["Via dei Cavalcatempesta Caduti"] = {
445443,
},
["Via della Riverenza della Luce"] = {
445444,
},
["Incantamento di Prova - MM"] = {
445445,
},
["Scavaterra Chitinoso"] = {
445450,
},
["[DNT] Berrund Summon Maintain"] = {
445469,
},
["Ragnatela di Sospensione"] = {
445470,
445865,
459512,
464917,
},
["[DNT] Summon: Berrund"] = {
445471,
},
["Throw Rubble [DNT]"] = {
445473,
},
["Raffica dei Sureki"] = {
445475,
},
["[DNT] Stop Berrund"] = {
445476,
},
["Nettare Cinereo"] = {
445479,
456574,
},
["Sprintapasso"] = {
445480,
456575,
462148,
},
["Frappé di Frana"] = {
445482,
456413,
462176,
},
["Dolcetto Appiccicaticcio"] = {
445483,
456577,
},
["Barretta di Candela Sciolta"] = {
445484,
456363,
},
["[DNT] Start Berrund"] = {
445485,
},
["Cucciolo Aracnoide"] = {
445486,
},
["Ragnetto Filatore Nerubiano"] = {
445487,
},
["Brulicamalanni"] = {
445488,
},
["Saltatore del Muschio"] = {
445493,
},
["[DNT] Blood Shader"] = {
445499,
},
["[DNT] Crawling Brawl Protection"] = {
445500,
},
["[DNT] Maintain Summon - Lisky"] = {
445502,
},
["Maintain Summon - Lisky [DNT]"] = {
445503,
},
["Dracombra - Aura Scenario Rane"] = {
445512,
},
["[DNT] Despawn Summons"] = {
445515,
1263413,
},
["Barile di Demolizione degli Arathi"] = {
445516,
},
["Generic Cart Explode Despawn [DNT]"] = {
445521,
445562,
445568,
},
["[DNT] Finale Client Scene - Alleria Ability Kill Credit"] = {
445526,
},
["[DNT] Quest Accept Bundle"] = {
445529,
},
["Ping Zirix [DNT]"] = {
445533,
},
["Swarm Visuals [DNT]"] = {
445536,
},
["Impegnativo"] = {
445538,
1245827,
},
["Annullamento Momenti Salienti"] = {
445546,
},
["Shake [DNT]"] = {
445547,
},
["Sistemazione Difese"] = {
445549,
},
["Incubazione Sospesa"] = {
445560,
},
["Delayed Shake [DNT]"] = {
445564,
},
["Morbo dell'Immanifesto"] = {
445570,
},
["Martello Omega"] = {
445572,
445576,
},
["Sciame Frenetico"] = {
445577,
},
["[DNT] Void Arrow Patch"] = {
445580,
},
["Smaltimento Spazzatura"] = {
445586,
445590,
445596,
445604,
445612,
446290,
446302,
446323,
},
["[DNT] Carrying Keg"] = {
445587,
},
["[DNT] Play Scene ZKR"] = {
445588,
},
["Forgiamagie Aberrante"] = {
445593,
445619,
452030,
452037,
452057,
452059,
452060,
452061,
452062,
452063,
452064,
452065,
452066,
452067,
452068,
452069,
452070,
452071,
452072,
452073,
},
["[DNT] Webbed"] = {
445599,
},
["Light Maintain Aura - Nisa Cindersteel"] = {
445600,
1223719,
},
["Liberazione!"] = {
445601,
445602,
453357,
453358,
462633,
},
["Aggiornamento Aspetto Mantello"] = {
445605,
445607,
445608,
445609,
445610,
445611,
445613,
445614,
445615,
445617,
445618,
445620,
445634,
445635,
445636,
445637,
445638,
445639,
445640,
445641,
445642,
445643,
445644,
445645,
445646,
445647,
445648,
445649,
445650,
445651,
445652,
445653,
445654,
445655,
445656,
445657,
445658,
445659,
445660,
445661,
445662,
445663,
445664,
445665,
445666,
445667,
445668,
445670,
445671,
445672,
445673,
445674,
445675,
445676,
445677,
445678,
},
["[DNT] Clear Auras"] = {
445616,
1251808,
1284517,
1330881,
},
["Fili dell'Ingordigia"] = {
445621,
445623,
},
["Precisione Titanica"] = {
445625,
},
["[DNT] Despawn Nebb Guardian"] = {
445626,
},
["[DNT] Cleanup Auras"] = {
445627,
},
["Modificatori Guaritori"] = {
445633,
1266070,
},
["[DNT] Alpha Complete"] = {
445679,
},
["Oblivion Wave - (Reuse)"] = {
445680,
445681,
445682,
},
["Sparring Aura: AttackUnarmed/CombatWound [DNT]"] = {
445692,
},
["[DNT] Throwing Junk Aura"] = {
445694,
},
["Summon Effect [DNT]"] = {
445697,
},
["<DNT> Area Trigger"] = {
445709,
445712,
445713,
463669,
},
["Allentamento"] = {
445711,
},
["Martello di Magma"] = {
445718,
},
["Eco Radiosa"] = {
445722,
450146,
450147,
450372,
450377,
450382,
450386,
450388,
450390,
450392,
},
["5 Chiavi dell'Accordo Radioso"] = {
445726,
},
["Sfida dell'Accordo Radioso"] = {
445727,
},
["[DNT] Spider Guardian Summon"] = {
445733,
},
["[DNT] Spider Guardian Summon Maintain"] = {
445734,
},
["Sputo Gassoso"] = {
445764,
},
["Aura Inseguitore"] = {
445767,
},
["Impeto di Bolle"] = {
445771,
445772,
445776,
470590,
},
["Frenesia Falciante"] = {
445774,
445805,
},
["Bacio Rischioso"] = {
445784,
},
["[DNT] Hallowfall - Hidden Sound Aura"] = {
445786,
},
["[DNT] Caught by Candlefly"] = {
445787,
},
["[DNT] Scenario Reset Auras"] = {
445789,
},
["Despawn Trapper [DNT]"] = {
445792,
},
["Essenza Frantumata"] = {
445798,
462700,
462704,
464756,
1235733,
},
["Essenza Frantumata - Parsimonia"] = {
445802,
1239983,
},
["Gallina degli Arathi"] = {
445803,
},
["Balzo Zannuto"] = {
445804,
445807,
445808,
445810,
445829,
451792,
451793,
},
["Assalti Poltigliosi"] = {
445806,
},
["Evocazione: Pugnosaldo Tagliamondi"] = {
445814,
},
["Gallina delle Terre Verdi"] = {
445815,
},
["Tiberius"] = {
445823,
},
["Zampina"] = {
445824,
},
["Impatto Nuvola di Polvere (Gigante)"] = {
445825,
},
["Vaniglia"] = {
445826,
},
["Dracombra - Lancio Emote Puntamento"] = {
445827,
},
["Argo"] = {
445828,
},
["[DNT] Send Event + Despawn"] = {
445831,
469287,
},
["Accumulo Alchemico"] = {
445833,
445844,
},
["Illusione Annegata"] = {
445834,
445840,
445854,
},
["Conseguenze Alchemiche"] = {
445835,
},
["Evocazione: Schienasalda Tagliamondi"] = {
445842,
},
["Evocazione: Saggio Tagliamondi"] = {
445843,
},
["[DNT] Start Convo 1"] = {
445845,
},
["[DNT] Start Convo 2 Faerin"] = {
445847,
},
["[DNT] Start Convo 3 Alleria"] = {
445848,
},
["[DNT] Start Convo 4 End"] = {
445849,
},
["Illusioni Annegate"] = {
445851,
445860,
},
["Essenza Frantumata - Ingegno"] = {
445852,
1239986,
},
["Abbandono Resa dei Conti"] = {
445855,
},
["Summon Spider [DNT]"] = {
445856,
},
["Essenza Frantumata - Creazione Multipla"] = {
445857,
1239984,
},
["Sinfonia dell'Esperta dello Sciame"] = {
445858,
},
["[DNT] Shine On"] = {
445859,
},
["[DNT]Stomp Barrage"] = {
445862,
445863,
},
["Armonia Oscura"] = {
445866,
},
["[DNT]Beam"] = {
445869,
},
["Acquadator Extremo R.S"] = {
445874,
},
["Vapore di Schiuma"] = {
445877,
445880,
460354,
463215,
},
["Prezzo Oscuro"] = {
445878,
},
["Zampone Fangoso"] = {
445882,
445885,
},
["Pompa del Fumo di Pessimus"] = {
445884,
445893,
450865,
},
["Evocazione: Capitano Tagliamondi"] = {
445887,
},
["Evocazione: Comandante Artrude"] = {
445899,
},
["<DNT> Fog Test"] = {
445900,
},
["Caduta Coltello"] = {
445906,
},
["Acquadator Extremo V.L."] = {
445919,
},
["Marciume Abissale"] = {
445920,
445921,
453345,
},
["Acquadator Extremo G.L."] = {
445924,
},
["Selettore dell'Acquadator Extremo"] = {
445930,
},
["Imboscata del Vuoto"] = {
445932,
445933,
446041,
446043,
1234018,
},
["Veleno Cuorfunesto"] = {
445935,
},
["Supporto dell'Acquadator Extremo"] = {
445938,
},
["Serie di Uccisioni"] = {
445943,
462139,
},
["Istinti Draconici"] = {
445958,
445959,
},
["Gestazione Accelerata"] = {
445962,
445963,
446641,
},
["Set: Vesti del Cavalcatempesta Profondo"] = {
445965,
},
["Set: Vesti del Cavalcatempesta Frenetico"] = {
445966,
},
["Set: Vesti del Cavalcatempesta Campione"] = {
445967,
},
["Set: Vesti del Cavalcatempesta Scintillante"] = {
445968,
},
["Set: Vesti del Cavalcatempesta Fulgido"] = {
445969,
},
["Set: Vesti del Cavalcatempesta Elettrizzante"] = {
445970,
},
["[DNT] Collect Stormrider Color Variants - Normal"] = {
445971,
},
["[DNT] Collect Stormrider Color Variants - Mythic"] = {
445972,
},
["Infestazione di Acari"] = {
445973,
446111,
},
["Pompa del Fumo"] = {
445977,
445978,
445979,
450624,
450673,
454602,
},
["Torcia Guizzante"] = {
445981,
},
["Torcia Fiacca"] = {
445982,
},
["Arsenale: Martelli della Tempesta Oscuri del Cavalcatempesta"] = {
445983,
},
["Conversation Aura - Sitting: Talk Only [DNT]"] = {
445986,
},
["Forgotten Shadecaster"] = {
445989,
445997,
446014,
},
["Arsenale: Martelli della Tempesta di Bronzo del Cavalcatempesta"] = {
445990,
},
["Esperienza Bonus"] = {
445991,
445993,
452720,
452721,
452722,
452723,
452724,
452725,
463056,
1228143,
},
["Arsenale: Martelli della Tempesta d'Argento del Cavalcatempesta"] = {
445992,
},
["Fulgola Benedetta"] = {
446004,
},
["[DNT] Scrit Returns to Camp"] = {
446007,
},
["Illusione: Corruzione dello Sha"] = {
446009,
1251395,
},
["[DNT] Phase Transition Effect"] = {
446010,
1224844,
},
["[DNT] Isle of Dorn - Sound Squisher - Zone Tone - Inverse Crusher"] = {
446011,
},
["Essenza Sfregiata"] = {
446012,
},
["Fenice Venerabile"] = {
446017,
},
["Disturbo del Cenermiele"] = {
446020,
446028,
},
["Serpe dell'Imperatore Astrale"] = {
446022,
},
["Borsa Trionfale di Emblemi dell'Aralda Intagliati"] = {
446023,
},
["Apesto"] = {
446024,
449347,
},
["[DNT] Q06 Accept Conversation"] = {
446025,
},
["Oop'lajax"] = {
446027,
},
["Pescelesto Melanzana"] = {
446030,
},
["Salterino Paludombra"] = {
446031,
},
["Possesso Martello della Tempesta"] = {
446033,
446063,
},
["Pacchetto Celebrativo di Emblemi dell'Aralda Runici"] = {
446038,
},
["Minifrigo dei Goblin"] = {
446042,
450189,
},
["Aggregato Glorioso di Emblemi dell'Aralda Dorati"] = {
446045,
},
["Filatore"] = {
446046,
},
["Anub'rekyute"] = {
446047,
},
["Telino"] = {
446048,
},
["Pizzimorso"] = {
446049,
},
["Pescelesto Verdeggiante"] = {
446050,
},
["Dirigibile delle Scorribande"] = {
446052,
455563,
},
["Melmina Caustica"] = {
446055,
},
["Melmina Ombrosa"] = {
446057,
},
["Melma della Genia del Vuoto"] = {
446058,
},
["Trasmutageno Informe"] = {
446059,
},
["[DNT] Attack Me Aura"] = {
446061,
446062,
446116,
446118,
},
["[DNT] Skitterling Sitting & Eating Leech"] = {
446082,
},
["[DNT] Play Scene and timer"] = {
446083,
472978,
},
["Fine Brutale"] = {
446085,
446918,
},
["[DNT] Awaken Golem"] = {
446110,
},
["[DNT] 11.0 Z1 - Max Level - 01 - Trigger Stay a While (RPS)"] = {
446112,
},
["<DNT> Citizen of Dalaran"] = {
446114,
},
["Zecca del Sangue Vile"] = {
446115,
},
["Zecca del Sangue Frenetica"] = {
446119,
},
["Tutina da Murloc Pinnabbraccio Verde"] = {
446137,
},
["[DNT]Cancel Husband Nerubian Summon - DEMON CREATOR"] = {
446149,
},
["Tutina da Murloc Pinnabbraccio Viola"] = {
446151,
},
["[DNT] Wenren Helped 2 Kill Credit"] = {
446152,
},
["Sminuzzamento di Dentefino"] = {
446154,
},
["(DNT) Nerubian Taxi to Dornogal"] = {
446161,
},
["[DNT]Cast Klaskin Summons Aura and Helping Klaskin"] = {
446175,
},
["Grado 7"] = {
446178,
448929,
1260960,
1260961,
},
["Grado 8"] = {
446180,
448930,
1260963,
1260965,
},
["Grado 9"] = {
446181,
448931,
1260967,
1260968,
},
["Grado 10"] = {
446182,
448932,
1260970,
1260971,
},
["Filamenti Strappati"] = {
446184,
},
["[DNT] Threat Ping"] = {
446206,
1260601,
},
["Individuazione Anomalia"] = {
446208,
},
["Trasmittente Infida"] = {
446209,
},
["Course Debug"] = {
446211,
},
["[DNT] Kill Credit: Readying Interact"] = {
446216,
},
["[DNT] Bubbles"] = {
446218,
},
["Strada Lunga, Occhi Stanchi"] = {
446223,
},
["(DNT) Teleport to Dornogal"] = {
446225,
},
["(DNT) Nerubian Taxi to Dornogal (MA)"] = {
446227,
},
["Detonazione Respingente"] = {
446230,
446232,
446254,
},
["Diversivo per Carogne"] = {
446235,
},
["[DNT] Test Deadmines"] = {
446241,
},
["Conservazione Potenza"] = {
446245,
},
["Lumaca Muscosa"] = {
446247,
446248,
},
["Massa Divorante"] = {
446249,
446251,
446329,
464621,
464624,
},
["Lumaca di Mare Muscosa"] = {
446250,
},
["Coagulo"] = {
446255,
},
["Influenza di Beledar"] = {
446257,
446549,
452526,
452529,
},
["First Aid, Healing [DNT]"] = {
446259,
1315661,
},
["Arachnophobia Face Hider [DNT]"] = {
446262,
},
["[DNT] Berrund Stopped"] = {
446276,
},
["[DNT] Throw Glow Dust"] = {
446279,
},
["Grado 11"] = {
446280,
448933,
472931,
1226371,
1260973,
1260975,
1313197,
},
["Galan's Edict"] = {
446283,
},
["10FX - Weapon Enchant - Sha - All Weapons"] = {
446284,
},
["Servobot dei Terrigeni"] = {
446291,
},
["Polipi del Mare Profondo"] = {
446300,
446306,
446307,
446309,
446321,
},
["Folgore Tentacolare"] = {
446304,
},
["[DNT] Player Control - Aura - Disable Auto Attack"] = {
446318,
},
["[DNT] Player Control - Aura - Set Stats"] = {
446320,
},
["Titan Console"] = {
446324,
},
["Tempesta di Piume"] = {
446325,
},
["Turn In Convo [DNT]"] = {
446330,
},
["[DNT] Flyer Carrying Box"] = {
446331,
},
["Scrit Follower Summon 2 [DNT]"] = {
446333,
},
["Stone of The Unbound"] = {
446337,
},
["North Watcher"] = {
446340,
},
["[DNT] Light Nova Cosmetic"] = {
446341,
},
["South Watcher"] = {
446343,
},
["Lucidità Profonda"] = {
446345,
},
["Borsa di Emblemi dell'Aralda Intagliati"] = {
446346,
446407,
},
["Cartello con Teschio"] = {
446350,
},
["Eruzione di Ragnatela"] = {
446351,
},
["Tagliaonde Scalciante di Kezan"] = {
446352,
},
["Collapsed Tunnel"] = {
446353,
},
["Pira Sacrificale"] = {
446359,
446368,
446379,
1218149,
1225788,
1225816,
},
["[DNT] Camp Area Aura"] = {
446370,
},
["Submerged Sign"] = {
446371,
},
["Wax-Drenched Sign"] = {
446377,
},
["Worn-Down Sign"] = {
446380,
},
["[DNT] Toxic Fumes Proximity Warning"] = {
446381,
},
["[DNT] Kill cred for profession talk"] = {
446399,
},
["Protocollo del Muro di Fuoco"] = {
446401,
},
["Scintilla Fiammeggiante di Beledar"] = {
446402,
},
["Fiamma Sacrificale"] = {
446403,
},
["<DNT> Dust"] = {
446411,
1295181,
},
["Dummy Area Aura"] = {
446412,
},
["Luminescenza della Candellula"] = {
446413,
},
["<DNT> Impact"] = {
446414,
1295183,
},
["Secrezione Zuccherosa"] = {
446416,
446418,
446424,
446445,
446453,
},
["Destructible Explode (DNT)"] = {
446417,
},
["Frantumazione dell'Ombra"] = {
446419,
},
["[DNT] Attack Ping"] = {
446421,
446443,
460784,
},
["Stretta Salivante"] = {
446422,
446425,
446760,
446765,
},
["Last Flight of The Soundness"] = {
446423,
},
["Apparizione Infestatore Angosciante"] = {
446426,
446432,
446433,
},
["[DNT] Lisky Whistle 01 - Button"] = {
446428,
446600,
},
["Worn-Down Journal"] = {
446429,
},
["Richiamo di Lisky"] = {
446431,
446608,
},
["Saltinragno"] = {
446434,
},
["Nuvola"] = {
446435,
},
["<DNT> Abandon"] = {
446437,
446441,
446442,
},
["Salto Saltino"] = {
446438,
},
["A Weathered Tome"] = {
446439,
},
["Frang"] = {
446440,
},
["Scherno Provocatorio"] = {
446447,
},
["Buttato Fuori"] = {
446449,
1216693,
},
["Salterino Golarossa"] = {
446452,
},
["[DNT] Cancel Button"] = {
446455,
446602,
},
["A Tattered Letter"] = {
446457,
},
["Colpo Ampio"] = {
446462,
},
["Salticchio"] = {
446463,
},
["Saltorino"] = {
446464,
},
["Acquetto"] = {
446465,
},
["Melma Dirompente"] = {
446469,
446476,
446479,
446480,
},
["A Scout's Journal"] = {
446471,
},
["Perforazione Superiore"] = {
446473,
},
["Rinforzi di Melma"] = {
446474,
446484,
446485,
446488,
},
["Turbine Esperto"] = {
446478,
},
["Protezione Reale"] = {
446481,
446482,
448565,
1228284,
},
["Perforazione Inferiore"] = {
446486,
},
["Verme Agricolo d'Ebano"] = {
446490,
},
["Vermone Kaheti"] = {
446491,
},
["Verme Agricolo Comune"] = {
446492,
},
["Piccolo Tritaossa"] = {
446493,
},
["Microspora"] = {
446496,
446497,
446499,
446502,
},
["Microspora Viola"] = {
446498,
},
["Emospora"] = {
446500,
},
["Microspora di Smeraldo"] = {
446501,
},
["Flawless Bug Disguise Instant [DNT]"] = {
446505,
},
["Mad Nerubian"] = {
446507,
},
["Aracnoide Alato"] = {
446510,
},
["Alavenefica"] = {
446512,
},
["Sceaduthax"] = {
446513,
},
["Beviossa Nidiale"] = {
446514,
},
["Grido Impetuoso"] = {
446519,
},
["[DNT] Conduit Clues Kill Credit 01"] = {
446520,
},
["[DNT] Conduit Clues Kill Credit 02"] = {
446521,
},
["[DNT] Conduit Clues Kill Credit 03"] = {
446522,
},
["[DNT] Conduit Clues Kill Credit 04"] = {
446523,
},
["[DNT] Conduit Clues Kill Credit 05"] = {
446524,
},
["Pira Scatenata"] = {
446525,
},
["[DNT] Conduit Clues Kill Credit 06"] = {
446526,
},
["[DNT] Conduit Clues Kill Credit 07"] = {
446527,
},
["[DNT] Conduit Clues Kill Credit 08"] = {
446529,
},
["[DNT] Conduit Clues Kill Credit 09"] = {
446530,
},
["Imbottitura Ammuffita"] = {
446532,
},
["Portale: Dornogal"] = {
446534,
446538,
461443,
},
["Azjol-Nerub Survivor"] = {
446539,
},
["Teletrasporto: Dornogal"] = {
446540,
446554,
446557,
1213558,
1218710,
1295614,
},
["Effetto del Portale: Dornogal"] = {
446542,
1286852,
},
["[DNT] Player Control - Cast - Cancel All Helpful and Passive Auras"] = {
446544,
},
["Barile di Haimaz"] = {
446547,
},
["[DNT] Player Control - Aura - Disable and Clear Rest XP"] = {
446551,
},
["[DNT] Player Control - Aura - Mod Speed"] = {
446561,
},
["[DNT] Player Control - Aura - Mod Health Regen"] = {
446568,
},
["[DNT] Player Control - Cast - Cancel All Non Control Auras"] = {
446569,
},
["[DNT] Vomit"] = {
446574,
},
["Fulgola Paglierina"] = {
446583,
},
["Guizzibellula Azzurra"] = {
446584,
},
["Fulgola Vibrante"] = {
446585,
},
["First Sabotage [DNT]"] = {
446588,
},
["Second Sabotage [DNT]"] = {
446589,
},
["[DNT] Ride Bunny"] = {
446599,
},
["Shadecaster: Nefferess"] = {
446614,
446647,
},
["Accompagnamento Rinforzi"] = {
446615,
452444,
452578,
460223,
},
["[DNT] Character Control - Aura - Post Spell Recovery Stun"] = {
446616,
},
["[DNT] Character Control - Cast - Post Spell Recovery Stun - Cover"] = {
446617,
},
["[DNT] Aura Cleanup"] = {
446619,
},
["Abbandono Palla d'Ombra"] = {
446626,
},
["Worldbreaker Rampage [DNT]"] = {
446634,
},
["Codice Prismatico"] = {
446635,
446651,
449800,
454537,
462478,
1215222,
},
["Shadecaster: Anub'arak"] = {
446638,
},
["[DNT] Player Control - Aura - Jump Override"] = {
446642,
},
["[DNT] Player Control - Cast - Jump Override - Lock Jump"] = {
446643,
},
["[DNT] Player Control - Cast - Cancel All Control Auras"] = {
446644,
},
["Doppio Impatto"] = {
446646,
446664,
},
["Lancio Torcia (Terra) 2.0"] = {
446652,
},
["Bracieri Colpiti! 2.0"] = {
446654,
},
["<DNT> Invisible"] = {
446656,
467060,
},
["DUMMY - You're in Void! [DNT]"] = {
446659,
},
["Ridotto in Cenere"] = {
446663,
1314283,
},
["<DNT> Summon Bomb"] = {
446680,
446781,
446808,
1232753,
},
["Sfogo dell'Oscurità"] = {
446682,
446683,
446684,
446688,
446692,
446843,
455902,
},
["Borsello di Emblemi dell'Aralda Logori"] = {
446686,
},
["Mutazione: Vorace"] = {
446690,
},
["Pacchetto di Emblemi dell'Aralda Runici"] = {
446691,
},
["Feromoni Frenetici"] = {
446693,
459256,
},
["Mutazione: Necrotica"] = {
446694,
},
["Stoppetto"] = {
446734,
},
["[DNT] Clear Clues"] = {
446735,
},
["[DNT] Pilgrim Clue 01"] = {
446736,
},
["[DNT] Pilgrim Clue 02"] = {
446737,
},
["[DNT] Pilgrim Clue 03"] = {
446738,
},
["[DNT] Pilgrim Clue 03 Credit"] = {
446739,
},
["[DNT] Pilgrim Clue 02 Credit"] = {
446740,
},
["[DNT] Pilgrim Clue 01 Credit"] = {
446741,
},
["Strisciatore Gusciomagma"] = {
446744,
},
["[DNT] Chest Opening"] = {
446748,
},
["Bruciam"] = {
446750,
},
["Shimmering Crystal Summon (DNT)"] = {
446751,
1214429,
},
["On Death Proc (DNT)"] = {
446752,
465884,
465885,
465909,
},
["Strisciatore delle Profondità"] = {
446755,
},
["Knockdown and Quake [DNT]"] = {
446756,
},
["[DNT] Chest Closing"] = {
446757,
},
["Puntable Toy Summon CD [DNT]"] = {
446766,
},
["Lanciadardi Sotterraneo"] = {
446767,
},
["Troglorana"] = {
446768,
},
["Carrying Bench [DNT]"] = {
446770,
},
["[DNT] Player Action - Cast - Smart AreaTrigger Attack - Example - Cover"] = {
446774,
},
["Annullamento Nome Zeta-Zeta"] = {
446775,
},
["[DNT] Player Action - Cast - Smart AreaTrigger Attack - Example - OnHit"] = {
446777,
},
["[DNT] Player Action - Cast - Smart AreaTrigger Attack - Spawn AreaTrigger"] = {
446778,
},
["Laringe dell'Oratore Opprimente"] = {
446787,
446822,
},
["Salterino Striscianetta"] = {
446791,
},
["[DNT] Cracker Open Visual"] = {
446795,
},
["Pietragnello Profumato"] = {
446796,
},
["Lanamuschio d'Arenaria"] = {
446797,
},
["Rosetta Muschietta"] = {
446798,
},
["Lanamuschio di Cobalto"] = {
446799,
},
["Lanamuschio di Scisto"] = {
446800,
},
["Terriccino"] = {
446801,
},
["Succhi Appetitosi"] = {
446805,
},
["Dentatura dell'Ingranarang"] = {
446811,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 01 (RPS)"] = {
446812,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 02 (RPS)"] = {
446813,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 03 (RPS)"] = {
446814,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 04 (RPS)"] = {
446815,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 05 (RPS)"] = {
446816,
},
["[DNT] Hold Lantern"] = {
446818,
},
["Ragnetto Filatore di Rak-Ush"] = {
446820,
},
["[DNT] Brennok Summon"] = {
446825,
},
["[DNT] Maintain Brennok Summon"] = {
446826,
},
["Inky Blackness [DNT]"] = {
446827,
},
["Coreway Speed-Up FX"] = {
446828,
},
["[DNT] Cancel Inky Black"] = {
446829,
},
["(DNT) Jaina and Thrall arrive in Dornogal"] = {
446830,
},
["Bile Infettiva"] = {
446831,
446844,
446845,
446846,
},
["Infusione di Veleno"] = {
446832,
1288781,
1288782,
1288783,
1288785,
1288786,
1289295,
1289303,
1290035,
1290037,
1296184,
1296210,
1302935,
1304499,
1305686,
1305687,
1305688,
1305689,
1307817,
1315065,
1315187,
},
["Reliquia Amorfa"] = {
446835,
456620,
459051,
459052,
459055,
459056,
459060,
459061,
472120,
472195,
},
["[DNT] Stranded Pilgrim Aura"] = {
446840,
},
["[DNT] 11.0 Z1 - Max Level - 04B - Pilgrim Buddy (RPS)"] = {
446854,
},
["[DNT] Ping Rescuer"] = {
446856,
},
["Evocazione: Corvo della Tempesta"] = {
446857,
460615,
462790,
},
["Spazzata Turbinante"] = {
446862,
446863,
446872,
},
["Trespolo della Falena"] = {
446864,
},
["Apertura Spoglie Svincolate"] = {
446869,
},
["Detection (DNT)"] = {
446871,
},
["GENERIC - Cosmetic Use Standing Loop"] = {
446873,
},
["<DNT> Tracking"] = {
446874,
1299479,
},
["Alyza Ping - Go Home (DNT)"] = {
446876,
},
["Ki'katal la Mietitrice"] = {
446878,
},
["Aura del Marchio del Cacciatore"] = {
446883,
},
["Fermezza Nerubiana"] = {
446886,
446887,
},
["Elemental Pearl"] = {
446892,
},
["Carrying [DNT]"] = {
446895,
},
["Fungarian Chest (DNT)"] = {
446900,
},
["[DNT] Stranded Pilgrim Fade"] = {
446903,
},
["[DNT] Stranded Pilgrim Trigger Fade"] = {
446904,
},
["Alyza Can go on adventures (DNT)"] = {
446905,
},
["Alyza Ping - Quest Complete (DNT)"] = {
446907,
},
["[DNT] Council of Dornogal Renown Unlock"] = {
446910,
},
["Marsuul da Spalla"] = {
446911,
},
["Consegna Perla Elementale"] = {
446914,
},
["Start Conversation: Noblegarden - Spring Collector - Talking Heads [DNT]"] = {
446922,
447217,
},
["Sbrogliatura"] = {
446926,
1248123,
},
["Rotolo di Tessivespro"] = {
446927,
},
["Rotolo di Tessialba"] = {
446928,
},
["Rotolo di Tessistoffa"] = {
446929,
},
["Paramani dell'Alba Intrecciata"] = {
446930,
},
["Stivaletti dell'Alba Intrecciata"] = {
446931,
},
["Guanti del Vespro Intrecciato"] = {
446932,
},
["Pianelle del Vespro Intrecciato"] = {
446933,
},
["Bracciali dell'Alba Calda"] = {
446934,
457629,
},
["Bracciali del Vespro Fresco"] = {
446935,
455524,
},
["Pianelle Consacrate"] = {
446937,
},
["Polsiere Consacrate"] = {
446938,
},
["Fascione Consacrato"] = {
446939,
},
["Mantello Consacrato"] = {
446940,
},
["Cappuccio Consacrato"] = {
446941,
},
["Tonaca Consacrata"] = {
446942,
},
["Gambiere Consacrate"] = {
446943,
},
["Coprispalle Consacrati"] = {
446944,
},
["Guanti Consacrati"] = {
446945,
},
["Pianelle di Stoffa del Pioniere"] = {
446955,
},
["Polsiere di Stoffa del Pioniere"] = {
446956,
},
["Fascione Perfezionato del Pioniere"] = {
446957,
},
["Mantello Perfezionato del Pioniere"] = {
446958,
},
["Cappuccio Perfezionato del Pioniere"] = {
446959,
},
["Tonaca di Stoffa del Pioniere"] = {
446960,
},
["Gambiere Perfezionate del Pioniere"] = {
446961,
},
["Coprispalle Perfezionati del Pioniere"] = {
446962,
},
["Guanti Perfezionati del Pioniere"] = {
446963,
},
["Cappello da Giardinaggio di Tessistoffa"] = {
446964,
},
["Cappello da Pesca di Tessistoffa"] = {
446965,
},
["Cappello da Incantatore di Tessistoffa"] = {
446966,
},
["Camice da Sarto di Tessistoffa"] = {
446967,
},
["Tonaca dell'Alchimista di Tessistoffa"] = {
446968,
},
["Cappello da Chef di Tessistoffa"] = {
446969,
},
["Cappello da Giardinaggio Artigianale"] = {
446970,
},
["Cappello da Pesca Artigianale"] = {
446971,
},
["Cappello da Incantatore Artigianale"] = {
446972,
},
["Tonaca dell'Alchimista Artigianale"] = {
446973,
},
["Cappello da Chef Artigianale"] = {
446974,
},
["Camice da Sarto Artigianale"] = {
446975,
},
["Borsa di Tessistoffa"] = {
446976,
},
["Borsa dei Reagenti di Tessialba"] = {
446977,
},
["Borsa dei Reagenti di Tessistoffa"] = {
446978,
},
["Borsa di Tessivespro"] = {
446979,
},
["Borsetta del Miscelatore"] = {
446982,
},
["Borsa d'Accensione"] = {
446983,
455663,
},
["Borsa da Lavoro del Plasmapelli"] = {
446984,
455979,
},
["Messaggero Magicamente \"Infinito\""] = {
446985,
456873,
},
["Cassetta degli Attrezzi del Prodigio"] = {
446986,
},
["Borsone di Lunacupa"] = {
446987,
455664,
464590,
},
["Sacchetto di Semi da Giardiniere"] = {
446988,
456164,
},
["Sacca da Scavatore"] = {
446989,
},
["Borsellino da Orefice"] = {
446990,
},
["Imbottitura di Filodalba"] = {
446991,
457665,
457666,
457667,
457669,
},
["Imbottitura di Fildivespro"] = {
446992,
457674,
457675,
457677,
457681,
},
["Filo per Ricami di Mantenimento"] = {
446995,
},
["Stoffa per Lucidatura Brillante"] = {
446996,
},
["Filo per Ricami di Tessistoffa"] = {
446997,
},
["Stoffa per Lucidatura Granulosa"] = {
446998,
},
["Ornamento Magico di Tessistoffa"] = {
446999,
457624,
457625,
457626,
},
["Ornamento Magico del Tramonto"] = {
447000,
457621,
457622,
457623,
},
["Ornamento Magico del Chiarore dell'Alba"] = {
447001,
457615,
457616,
457617,
457618,
457619,
457620,
},
["Benda di Tessistoffa"] = {
447002,
462166,
},
["[DNT] Ausgazur Holding Gems"] = {
447004,
},
["Reins [DNT]"] = {
447006,
},
["Meek Sferzasangue"] = {
447008,
},
["Piantina Coltivanotte"] = {
447009,
},
["Minaccia dell'Ectofungo"] = {
447010,
},
["Bulbomorbo"] = {
447012,
},
["Junk [DNT]"] = {
447013,
},
["Chester"] = {
447016,
},
["[DNT] Advance Waiting Miner"] = {
447017,
},
["Mandibola Incrinata"] = {
447018,
},
["Pescatore Spezzato"] = {
447020,
},
["[DNT] Miner Wait"] = {
447021,
},
["[DNT] Stop Waiting Miner"] = {
447022,
},
["Kobyss Chest (DNT)"] = {
447026,
},
["Set: Costume da Spiaggia Tropicale Nero"] = {
447027,
},
["Set: Tropicale Blu"] = {
447028,
},
["Set: Tropicale Rosa"] = {
447029,
},
["Set: Costume da Spiaggia Tropicale Solare"] = {
447030,
},
["Pilastro del Vigore"] = {
447034,
447035,
447044,
447050,
447053,
447058,
447194,
},
["Obbligo Evocatore a Cavalcare Corvo della Tempesta"] = {
447038,
453075,
462800,
},
["[DNT] Thunder Elemental Alpha"] = {
447039,
},
["[DNT]Lit up Candle"] = {
447045,
447048,
},
["Ingrediente Segreto"] = {
447046,
447056,
447060,
447135,
447136,
447167,
447182,
447183,
},
["<DNT> Test"] = {
447052,
453293,
453295,
453297,
454580,
1245111,
},
["Candela Massiccia"] = {
447055,
},
["Ape di Cenere Infuocata"] = {
447057,
},
["Tossina Spezzasangue"] = {
447062,
447070,
447071,
},
["Inizio Duello"] = {
447063,
447065,
464146,
464147,
},
["(DNT) Horde Embassy Movers"] = {
447064,
},
["Ubriaco d'Idromele!"] = {
447072,
458830,
},
["Equipaggiamento Armatura dei Terrigeni"] = {
447073,
447080,
447084,
447089,
447090,
447116,
447117,
447121,
447122,
447123,
447124,
447125,
447126,
},
["Rocce Infrante"] = {
447074,
447078,
},
["Start Conversation if Both Quests Accepted [DNT]"] = {
447079,
},
["Ritorno alle Isole dell'Eco"] = {
447083,
},
["Cappello di Fittaradice"] = {
447086,
},
["KCtP: Burial Stones Placed [DNT]"] = {
447087,
},
["NOT USED ANYMORE"] = {
447092,
},
["Scarabeo Vorace"] = {
447093,
447097,
447134,
},
["Macchina Fotografica da Spia"] = {
447094,
449642,
449643,
},
["Abandon Vehicle [DNT]"] = {
447096,
447209,
448074,
1255173,
},
["KCtP: Barrowstone 1 Collected [DNT]"] = {
447098,
},
["KCtP: Barrowstone 2 Collected [DNT]"] = {
447100,
},
["KCtP: Barrowstone 3 Collected [DNT]"] = {
447101,
},
["KCtP: Barrowstone 4 Collected [DNT]"] = {
447102,
},
["Passo Sinergico (Accumuli)"] = {
447114,
},
["Passo Sinergico (Aura di Scala)"] = {
447115,
},
["Passo Sinergico (Scala)"] = {
447118,
},
["Globo di Veleno"] = {
447127,
447129,
447133,
1227458,
},
["Vegetazione Rigogliosa"] = {
447131,
447132,
},
["Feromoni di Guerra"] = {
447137,
},
["Agguato Polverizzante"] = {
447139,
447141,
447145,
},
["[PH] Firebee Mount (Grey Skin, Silver Saddle)"] = {
447149,
},
["Ape Volteggiante dell'Idromelificio"] = {
447151,
},
["Fili della Predazione"] = {
447153,
447165,
447170,
447175,
447178,
450192,
450195,
450213,
456526,
456529,
456531,
456537,
460687,
460693,
460694,
461821,
461822,
461983,
},
["[PH] Firebee Mount (White Skin, White Saddle)"] = {
447156,
},
["Ape di Cenere Furente"] = {
447160,
},
["[PH] Firefly2 Mount (Yellow)"] = {
447161,
},
["Pozione Ombralucida della Forza Pluriarto"] = {
447168,
},
["Luminacaro Anziano"] = {
447173,
},
["Luminacaro Ciano"] = {
447176,
},
["[DNT] Recitation Active"] = {
447179,
},
["Filamenti Soffocanti"] = {
447180,
},
["[PH] Firefly2 Mount (Purple)"] = {
447181,
},
["Acaro Sciamante d'Acquamarina"] = {
447185,
},
["<DNT> Citizen"] = {
447186,
447191,
447196,
447197,
447199,
},
["Acaro Sciamante Nidificante"] = {
447189,
},
["Acaro Sciamante Adombrato"] = {
447190,
},
["[DNT] Cancel Recitation Auras - Demon"] = {
447192,
},
["[DNT] Cancel Recitation Auras"] = {
447193,
},
["Acaro Sciamante Predacieli"] = {
447195,
},
["[DNT] Test Stratholme Live-Side (Main Gate)"] = {
447198,
},
["Cosmetic Aura: Crab on Head [DNT]"] = {
447200,
},
["<DNT> Ping"] = {
447201,
1229366,
1237580,
1270922,
},
["Pheromone Aura - Visuals [DNT]"] = {
447212,
},
["Alunira"] = {
447213,
},
["[PH] Gryphon_Air_Mount (White Skin, Gold Saddle)"] = {
447214,
},
["Disfacimento Mentale"] = {
447216,
451807,
},
["Cerimonia d'Evocazione del Boss"] = {
447218,
447220,
},
["In the Clear [DNT]"] = {
447219,
},
["Continua ad Ascoltare"] = {
447221,
},
["Start Conversation: Noblegarden - Spring Gatherer - Talking Heads [DNT]"] = {
447222,
},
["[DNT] Recitation Override"] = {
447225,
},
["See Treasures (DNT)"] = {
447229,
},
["[DNT] Pause Recitation"] = {
447234,
},
["Lost Mosswool"] = {
447235,
447410,
447428,
448292,
},
["Parola Sacra"] = {
447246,
},
["Hold Torch [DNT]"] = {
447248,
1304436,
},
["Aura Radiosa"] = {
447250,
},
["[DNT] Summon Orweyna Q07b"] = {
447251,
447253,
},
["Giudizio della Forgia"] = {
447258,
},
["RP Chat Bubble [DNT]"] = {
447276,
470112,
470120,
470123,
},
["[DNT] Barrel Hat"] = {
447277,
},
["Creature Chest (DNT)"] = {
447305,
},
["Kobold Chest (DNT)"] = {
447306,
},
["Nerubian Chest (DNT)"] = {
447307,
},
["Arathor Chest (DNT)"] = {
447308,
},
["Setacciamento tra gli Scarti"] = {
447311,
},
["Idea"] = {
447312,
},
["Invenzione da Smontaggio"] = {
447313,
},
["Acceleratore di Acume Erudito"] = {
447314,
},
["Generatore di Idee Velocizzato"] = {
447315,
},
["Potenziatore di Pensieri Supercaricato"] = {
447316,
},
["Inibitore di Distrazioni Pericoloso"] = {
447317,
},
["Bracciali Detonanti"] = {
447318,
},
["Avambracci Sfiatanti"] = {
447319,
},
["Bracciali Leggeri Ronzanti"] = {
447320,
},
["Polsiere Sferraglianti"] = {
447321,
},
["Forbici per Tessuto di Bismuto a Molla"] = {
447322,
},
["Forbici per Tessuto d'Aqirite a Molla"] = {
447323,
},
["Proiettore Cerebrale di Bismuto"] = {
447324,
},
["Proiettore Cerebrale d'Aqirite"] = {
447325,
},
["Pescamica di Bismuto"] = {
447326,
},
["Pescamica d'Aqirite"] = {
447327,
},
["Morsetti di Bismuto del Lapidario"] = {
447328,
},
["Morsetti d'Aqirite del Lapidario"] = {
447329,
},
["Copritesta del Minatore di Bismuto"] = {
447330,
},
["Copritesta del Minatore d'Aqirite"] = {
447331,
},
["Samoflago Alimentato a Bismuto"] = {
447332,
},
["Samoflago ad Aqirite"] = {
447333,
},
["Scorta di Bismuto del Minatore"] = {
447334,
},
["Scorta di Aqirite del Minatore"] = {
447335,
},
["Manciata di Bulloni di Bismuto"] = {
447336,
},
["Bobina Bizzarra"] = {
447337,
},
["Ingranaggio Girante"] = {
447338,
},
["Interruttore di Sicurezza"] = {
447339,
},
["Circuito del Caos"] = {
447340,
},
["Potenziatore di Entropia"] = {
447341,
},
["Pozione Esplosiva della Rapidità"] = {
447342,
453040,
453051,
},
["Pozione Esplosiva del Recupero"] = {
447343,
453162,
453166,
},
["Pozione Esplosiva della Potenza"] = {
447344,
453205,
453245,
},
["Modifica: Trivella da Consegna dei Terrigeni"] = {
447350,
},
["Modifica: Iniettore di Salute Centracuori"] = {
447351,
},
["P.0.W. x2"] = {
447352,
},
["Ingranaggio Dentellato"] = {
447353,
},
["Ingranaggio Velocizzato"] = {
447354,
},
["Ingranaggio Impeccabile"] = {
447355,
},
["Ingranaggio Regolabile"] = {
447356,
},
["Interruttore di Sicurezza Ricalibrato"] = {
447357,
},
["Dispositivo di Reindirizzamento Colpa"] = {
447358,
454450,
454454,
},
["Quadro Elettrico Complicato"] = {
447360,
454455,
},
["Borsello di Granate Tascabili"] = {
447361,
453503,
453508,
},
["Modulo Caotico Nascosto"] = {
447362,
},
["Segnalatore di Redistribuzione Energetica"] = {
447363,
455147,
455157,
455227,
455228,
},
["Pulsante Rosso Irresistibile"] = {
447364,
453949,
453959,
453964,
},
["Pilone di Pausa"] = {
447365,
452993,
453003,
},
["Riparabot degli Algari 11O"] = {
447367,
453942,
},
["Proiettore di Possibilità Professionale Portatile"] = {
447368,
},
["Capsula di Salvataggio Difettosa"] = {
447370,
452311,
},
["Fotocamera Senza Pellicola"] = {
447371,
455023,
},
["Generatore di Tunnel Spaziotemporali: Khaz Algar"] = {
447372,
},
["Pungolatore 2-30"] = {
447373,
448186,
},
["Occhiali dell'Accolito"] = {
447375,
},
["Occhiali dello Speleologo"] = {
447376,
},
["Occhiali del Braccatore"] = {
447377,
},
["Occhiali del Dragatore"] = {
447378,
},
["4UT0M1R4"] = {
447379,
},
["Incubo Fatale"] = {
447380,
447381,
447382,
447383,
462434,
462435,
},
["[DNT] Resting Miner Kill Credit"] = {
447384,
},
["Summon Goblin (DNT)"] = {
447387,
},
["Goblin Vignette Chest (DNT)"] = {
447388,
},
["Sette Fortunato"] = {
447389,
},
["Reazioni Casuali di Reno"] = {
447393,
},
["[DNT] Cosmetic - Excavate Mind"] = {
447394,
},
["(DNT) Kill Credit: Alliance  Banner Placed"] = {
447398,
},
["Sciame Sentinella"] = {
447399,
},
["Fauce Infestante"] = {
447400,
447404,
},
["[DNT]Slime Propagation"] = {
447402,
448037,
},
["Sfregiacieli Malvagio"] = {
447405,
449325,
},
["[DNT] Test Dire Maul East"] = {
447407,
},
["Tagliaonde Perlescente dei Goblin"] = {
447413,
},
["[DNT] Cosmetic - Grimweave Cage"] = {
447414,
},
["[DNT]Slime Adherence"] = {
447416,
},
["Aderenza della Poltiglia"] = {
447417,
448034,
448038,
448080,
},
["Scansione Diagnostica"] = {
447418,
},
["Scan Visual Test"] = {
447420,
},
["Evocazione: Pozza d'Acqua - Boss Personale"] = {
447421,
},
["Evocazione: Pozza d'Acqua - Mischia"] = {
447422,
},
["Evocazione: Pozza d'Acqua - Distanza"] = {
447423,
},
["Evocazione: Pozza d'Acqua - Incantatore"] = {
447424,
},
["[DNT] Kill Credit - Pheromones"] = {
447430,
},
["[DNT] Kill Credit - Broken Flask"] = {
447432,
},
["[DNT] Remove Item - Broken Venom Flask"] = {
447437,
},
["[DNT] Remove Item - Pheromones"] = {
447438,
},
["(DNT) Kill Credit: Alliance  Decorations Placed"] = {
447442,
},
["Fenditura Entropica"] = {
447444,
447445,
447448,
450193,
459314,
},
["Scia di Boccioli di Ciliegio"] = {
447446,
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
["[DNT] Cosmetic - Nerubian - Channel Webbing Effect - ChannelDirected from Flyer"] = {
447453,
},
["Strillo della Madre della Stirpe"] = {
447458,
},
["Ondate Paralizzanti"] = {
447462,
447492,
447529,
451607,
452086,
},
["[PH] MoleMount (Pink Skin, Blue Saddle, Teeth Rodent, Nose Large Pointed)"] = {
447466,
},
["Equipaggiamento Forzato"] = {
447467,
1246071,
},
["Set: Costume da Bagno Tropicale Nero"] = {
447468,
},
["[DNT]Strength Potion Override"] = {
447470,
},
["Scansione Cognitiva"] = {
447473,
},
["Programma di Contenimento"] = {
447474,
},
["(DNT) Alliance Embassy Movers"] = {
447476,
},
["Sintonizzato colnle Profondità"] = {
447479,
},
["[DNT] Containment Knockback - Cancel Vehicles"] = {
447481,
},
["[DNT] Play Scene 01"] = {
447484,
},
["[DNT] Cancel Play Scene 01"] = {
447488,
448523,
472979,
1217018,
},
["Sintonizzato con le Profondità"] = {
447489,
447904,
448241,
448242,
},
["<DNT> Fade to Black"] = {
447494,
1300210,
1300331,
},
["Spruzzo di Acido Volatile"] = {
447495,
},
["Scansione del Risveglio"] = {
447497,
},
["Cieli Pericolosi"] = {
447498,
456486,
},
["Montone Litico di Cobalto"] = {
447499,
},
["Bruciatura Necrotica"] = {
447500,
1277777,
},
["Montone Litico di Granito"] = {
447501,
},
["Rocciariete d'Alabastro"] = {
447502,
},
["Rocciariete Roccioso"] = {
447503,
},
["Trasporto Sestante"] = {
447512,
},
["Dummy Area Aura 2"] = {
447514,
},
["[DNT] Summon: Haimaz"] = {
447515,
},
["[DNT] Maintain Summon: Haimaz"] = {
447516,
},
["Evocazione: Costiero - Mischia"] = {
447517,
},
["[DNT] Activate Scanner"] = {
447518,
},
["[DNT] Grimlurk Slain Ping"] = {
447520,
},
["Canto Discordante"] = {
447521,
},
["Evocazione: Costiero - Distanza"] = {
447522,
},
["Evocazione: Costiero - Incantatore"] = {
447523,
},
["Evocazione: Costiero - Boss Personale"] = {
447526,
},
["[DNT] Deactivate Scanner"] = {
447536,
},
["[DNT] Unseeming Shift - 5 Stacks"] = {
447541,
447543,
457268,
},
["[DNT] Destroy Extractor"] = {
447542,
},
["[DNT] Name Override: Haimaz"] = {
447552,
},
["Sincronizzazione Gemma Ingranaggio"] = {
447558,
},
["Sincronizzazione Gemma Meta"] = {
447559,
},
["Sincronizzazione Gemma Modifica"] = {
447560,
},
["Healing"] = {
447574,
},
["Spotlight for Memory RP [DNT]"] = {
447575,
469015,
},
["Cancel RP and everything [DNT]"] = {
447576,
},
["Baluardo dello Yak Nero"] = {
447592,
447593,
447594,
447595,
447596,
447597,
447598,
447599,
},
["Kah, Re degli Abissi"] = {
447867,
},
["Trattato Algari sulla Runografia"] = {
447868,
},
["Polvere d'Uovo Fine"] = {
447869,
},
["Tutto su un Bastoncino"] = {
447870,
},
["Sorsata di Proteine"] = {
447871,
456576,
},
["Uova Strapazzate Spugnose"] = {
447872,
},
["Salsa Segreta"] = {
447873,
},
["Biscotti Piccoli Amici"] = {
447874,
},
["Speciale di Azj-Kahet"] = {
447875,
456578,
},
["Delizia di Pesce Ghoul"] = {
447876,
},
["NYI NAME NEEDED"] = {
447877,
447879,
447880,
447881,
447882,
447883,
447884,
447885,
447886,
447887,
},
["Gumbo Infuso d'Ombra"] = {
447878,
},
["Sporta del Cercapelle"] = {
447888,
456864,
},
["[DNT] Rescued Lisky Teleport in"] = {
447897,
},
["Secco"] = {
447900,
},
["Ser Losky Mrrgglton Junior"] = {
447902,
},
["Amalgama Ombrale"] = {
447903,
},
["[DNT] Recitation Complete - Demon"] = {
447905,
},
["Mortaio Fuso"] = {
447909,
447918,
449153,
449154,
453059,
},
["[DNT] Ping Miners"] = {
447919,
},
["Rocciariete d'Argilla"] = {
447933,
},
["Montone Litico d'Arenaria"] = {
447934,
},
["[DNT] Queue String 01"] = {
447936,
},
["[PH] CaveBorerWormMount (Blue Skin, Purple Saddle)"] = {
447938,
},
["[DNT] Queue String 02"] = {
447939,
},
["[DNT] Queue String 03"] = {
447940,
},
["[DNT] Queue String 04"] = {
447941,
},
["[DNT] Queue String 05"] = {
447942,
},
["[DNT] Queue String 06"] = {
447943,
},
["[DNT] Queue String 07"] = {
447944,
},
["[DNT] Queue String 08"] = {
447945,
},
["[DNT] Queue String 09"] = {
447946,
},
["[DNT] Queue String 10"] = {
447948,
},
["Weak Lionfish"] = {
447951,
},
["[PH] CaveBorerWormMount (Forest Skin, Blue Saddle)"] = {
447956,
},
["Strisciafauci Feroce"] = {
447957,
},
["[PH] CaveBorerWormMount (Nocturne Skin, Red Saddle)"] = {
447958,
},
["Viaggio in Compagnia - Attivo"] = {
447959,
},
["Viaggio in Compagnia - Inattivo"] = {
447960,
},
["Postura - Abbondanza dei Sureki"] = {
447962,
},
["[DNT] Queue Advance"] = {
447964,
},
["Tocco delle Tenebre"] = {
447965,
447967,
447972,
455086,
455091,
455099,
464055,
464056,
465111,
465112,
1245554,
1283711,
1283712,
},
["Fiamme Unificatrici"] = {
447968,
},
["Pinzalesta Carnoso"] = {
447969,
},
["[DNT] Gems Vendor Spawn Spell - Init"] = {
447971,
},
["[DNT]Speed Potion Override"] = {
447973,
},
["Name Change [DNT]"] = {
447974,
1241354,
1241471,
1241472,
1241473,
1241474,
1241475,
1241476,
1241477,
1241478,
1241479,
1241480,
1241481,
1241482,
1241483,
1241484,
1241485,
1241486,
1241487,
1241488,
1241489,
1241490,
1241491,
1241492,
1241493,
1241494,
1241495,
1241496,
1241497,
1241498,
1241499,
1254356,
},
["Pozione Ombralucida della Velocità Brulicante"] = {
447975,
},
["Pozione Ombralucida della Difesa Chitinosa"] = {
447976,
},
["[DNT]Defense Potion Override"] = {
447977,
},
["Postura - Decimazione dei Sureki"] = {
447978,
},
["Detonazione di Tenebre"] = {
447983,
},
["Canto Interiore"] = {
447989,
},
["Protocollo di Epurazione dell'Anomalia"] = {
447992,
},
["Sonno Dormiente - Alternativa Frustante"] = {
447994,
},
["Irradiazione di Tenebre"] = {
447999,
448006,
},
["Cosmetic - Submerged (Emerge on Cancel)"] = {
448003,
},
["Alla Scrivania"] = {
448004,
},
["[DNT] Test Zul'Farrak"] = {
448007,
},
["Arrow Visual"] = {
448008,
458426,
458428,
},
["Sacca di Interiora Alchemiche"] = {
448009,
462572,
},
["[DNT] Conditional Send Event"] = {
448011,
},
["[DNT] Ping Miners - Demon"] = {
448019,
},
["Pesce Leone Debole"] = {
448022,
},
["Eruzione di Tenebre"] = {
448033,
448041,
448046,
448089,
448848,
456215,
457032,
457075,
457088,
457096,
457146,
457338,
457400,
463042,
},
["Postura - Raffica dei Sureki"] = {
448036,
},
["tobedeleted (DNT)"] = {
448039,
},
["Dono di Luce"] = {
448040,
448086,
448087,
448088,
},
["[DNT] \"Here's the Plan\" - Bag of Betelsnax kill credit + conversation"] = {
448043,
},
["Delayed Credit [DNT]"] = {
448044,
448045,
},
["Nessun Attacco Automatico"] = {
448051,
},
["Cosmetic Aura: On Fire, No Smoke [DNT]"] = {
448052,
},
["Corruzione Abissale"] = {
448057,
448064,
},
["Maledizione della Ripugnanza"] = {
448060,
448099,
448100,
},
["Segnale Scialuppa - Obiettivo Completato"] = {
448061,
},
["Clone Despawn [DNT]"] = {
448063,
},
["Pesce Leone Debole - Tracciamento Tesoro"] = {
448073,
},
["[DNT] Haimaz Visible Aura"] = {
448079,
},
["Decimazione dei Sureki"] = {
448090,
},
["Esperienza Personaggio"] = {
448095,
448400,
1247234,
1260881,
1261502,
},
["Vortice del Crepuscolo"] = {
448101,
448103,
448104,
},
["[DNT] Throw Hammer and Shield - 1"] = {
448108,
},
["[DNT] Throw Hammer and Shield - 2"] = {
448110,
},
["[DNT] Throw Axe - 1"] = {
448112,
},
["[DNT] Throw Axe - 2"] = {
448113,
},
["[DNT] Throw Spear - 1"] = {
448114,
458156,
},
["[DNT] Throw Spear - 2"] = {
448115,
},
["[DNT] Throw Crossbow- 1"] = {
448117,
},
["[DNT] Throw Crossbow - 2"] = {
448118,
},
["Sublimazione"] = {
448119,
},
["Set: Costume da Bagno Tropicale Crepuscolare"] = {
448120,
},
["Set: Costume da Bagno Tropicale Rosa"] = {
448121,
},
["Set: Costume da Bagno Tropicale Solare"] = {
448123,
},
["Risucchio di Sangue Nero"] = {
448125,
},
["Generazione Tunnel Spaziotemporale"] = {
448126,
1247149,
},
["Portale: Isola di Dorn"] = {
448128,
},
["Portale: Profondità Risonanti"] = {
448129,
},
["Portale: Precipizi Sacri"] = {
448130,
},
["Portale: Azj-Kahet"] = {
448131,
},
["Portale: Cavafonda"] = {
448132,
474404,
1222984,
},
["Teletrasporto: Generatore di Tunnel Spaziotemporali"] = {
448133,
},
["Segnale Trasparenza"] = {
448153,
},
["Tremori dell'Onda d'Urto"] = {
448155,
},
["[DNT] Liadrin at End"] = {
448163,
},
["[DNT] Arathi's End - Q03 - Area - Summon Faerin Lothar"] = {
448164,
},
["[DNT] Shadow Dissolve In"] = {
448168,
},
["Decorazione Floreale"] = {
448169,
},
["Globi delle Tenebre"] = {
448171,
448175,
448176,
448178,
462976,
462982,
},
["Ragnatela Solida"] = {
448174,
},
["IA Lancio Area d'Effetto"] = {
448180,
453175,
472214,
1226424,
1312043,
1315320,
1315321,
1315397,
1315398,
1315400,
1315403,
1315416,
1315452,
1315461,
1315476,
1315597,
1315603,
1315606,
1315608,
1315610,
1315613,
1315616,
1315617,
1315621,
1315624,
1315625,
1315679,
1315729,
1315734,
1316519,
1316787,
1317572,
1320647,
},
["[DNT] Trollbane at End"] = {
448182,
},
["[DNT] Teleport to Boss Room"] = {
448183,
},
["Propagazione della Poltiglia"] = {
448185,
},
["[DNT] Teleport Out Of Boss Room"] = {
448187,
464308,
},
["Unità di Difesa della Macchina 1-11"] = {
448188,
},
["[DNT] Front of the Line"] = {
448189,
},
["Lancio del Globo di Lava"] = {
448190,
},
["Kill Credit: Priest Potion"] = {
448191,
},
["Kill Credit: Teacher Potion"] = {
448192,
},
["Kill Credit: Worker Potion"] = {
448193,
},
["Missili Cosmici"] = {
448194,
448234,
448237,
460056,
460344,
460345,
460346,
460380,
460381,
},
["Shadow Teleport Visual Only"] = {
448198,
},
["[DNT] Axe Aura"] = {
448201,
},
["[DNT] Spear Aura"] = {
448202,
},
["[DNT] Crossbow Aura"] = {
448203,
},
["[DNT] Hammer and Shield Aura"] = {
448204,
},
["Equipaggiamento Armi dei Terrigeni"] = {
448205,
459397,
},
["Disintegrazione Prototipo"] = {
448206,
},
["Drill Activate Explosion [DNT]"] = {
448209,
},
["Espulsione Ragnatele"] = {
448211,
448213,
448215,
},
["Rifugio nel Guscio"] = {
448212,
},
["Equipaggiamento Borse dei Terrigeni"] = {
448221,
448222,
},
["Spruzzo di Muco"] = {
448224,
},
["Friendly Thak"] = {
448236,
},
["Raffica Ripugnante"] = {
448247,
448248,
},
["Spear Stalker Visual (Impact)"] = {
448252,
},
["[ASC] Airship Stuck Cutscene"] = {
448256,
},
["Sfogo Avvolgente"] = {
448257,
},
["[DNT] Stop Earthen Trainee Duel"] = {
448258,
},
["Abbondanza Artigianale"] = {
449108,
},
["[DNT] Arathi's End - Q03 - Area - Summon Monte Gazlowe"] = {
448264,
},
["[PH] Firebee Mount (Blue Variant)"] = {
448265,
},
["Thak Amichevole - Tracciamento Tesoro"] = {
448266,
},
["[DNT] Arathi's End - Q03 - Faerin Lothar Guardian Aura"] = {
448267,
},
["[DNT] Arathi's End - Monte Gazlowe Guardian Aura"] = {
448268,
},
["Carica Sotterranea"] = {
448269,
448270,
448271,
448274,
1299130,
1299135,
1300083,
},
["Aiuto Urgente"] = {
448272,
},
["Segnale Faerin"] = {
448273,
460266,
463144,
463424,
},
["Tempo di Recupero della Luce"] = {
448275,
},
["Arsenale: Armamenti di Vilfuoco Ardente"] = {
448277,
},
["Quiete Interiore"] = {
448278,
1271482,
},
["Malovuoto"] = {
448279,
},
["Sistemazione Appunti"] = {
448280,
448282,
},
["Appiglio"] = {
448284,
},
["Diario Medico dell'Esploratore"] = {
448286,
454578,
},
["Diario di Munizioni dell'Esploratore"] = {
448287,
454579,
},
["[DNT] Ready to Sabotage"] = {
448290,
},
["[DNT] Sabotage"] = {
448291,
448296,
448299,
},
["2 Aura Periodic Talk>Laugh (STRINGID target) [DNT]"] = {
448293,
},
["2 [DNT] Conversation Ping"] = {
448294,
},
["[DNT] Bombing Run Lockout Aura"] = {
448298,
},
["Connessione Echeggiante"] = {
448300,
448303,
453990,
462692,
462693,
462698,
462699,
},
["Lost Mosswool - Treasure Tracking"] = {
448301,
},
["[DNT] Sabotaged"] = {
448302,
},
["Water Elementall - Treasure Tracking"] = {
448304,
},
["Ping Mount [DNT]"] = {
448316,
},
["[DNT] Teleport In - .5 sec In/Out Fade Black"] = {
448317,
},
["[DNT] Teleport Out - .5 sec In/Out Fade Black"] = {
448318,
464305,
},
["Mushroom Cap - Treasure Tracking"] = {
448319,
},
["Turbo Aeronave"] = {
448322,
465200,
1230352,
},
["[DNT] Slagshell Aggro Ping"] = {
448330,
},
["Percossa!"] = {
448341,
},
["Piazzamento Scaracibo"] = {
448342,
},
["\"BOOM Treats!\" - Summon Bomb Beetle"] = {
448344,
},
["Canalizzazione: Magia Acqua Scura, Prelancio Mani, Sé"] = {
448345,
},
["Ragnatela Caustica"] = {
448346,
},
["Carrello Ardente"] = {
448348,
448353,
448374,
448375,
448376,
448377,
448410,
448411,
448412,
448417,
448421,
},
["Start Ch1 [DNT]"] = {
448349,
},
["Marrlok"] = {
448355,
},
["Guardians: Theleon (DNT)"] = {
448356,
},
["[DNT] Test Stratholme Dead-Side (Service Entrance)"] = {
448357,
},
["Bomba al Mirtillo"] = {
448360,
},
["Combo Tracker [DNT]"] = {
448361,
},
["Combo Tracker Cancel [DNT]"] = {
448363,
},
["Maschere della Morte"] = {
448364,
},
["Mangoro Mania"] = {
448367,
},
["O-pocalisse all'Arancia"] = {
448368,
},
["Ostricola"] = {
448369,
},
["Mostro Spaventoso"] = {
448371,
448382,
448453,
},
["Gran Oratrice Brinthe - Promozione - Annullamento Titolo"] = {
448373,
},
["Legati dal Destino"] = {
448378,
448379,
448383,
448385,
462852,
462855,
},
["[DNT] Storm Circle Screen Effect"] = {
448386,
},
["Face Bunny"] = {
448387,
},
["Reputazione"] = {
448388,
},
["Borsa di Semi Tempestosi"] = {
448389,
},
["Esperienza del Compagno"] = {
448393,
461172,
461173,
461174,
464873,
1217109,
1217110,
1217111,
1217548,
1228437,
1239894,
1258623,
1258625,
1258626,
1258805,
1258939,
1258942,
1260883,
1261503,
1270604,
1277957,
1279348,
1286055,
},
["[DNT] Player In Combat"] = {
448413,
},
["Vehicle Preview [DNT]"] = {
448419,
},
["Teleport to Starting Loc (2s Delay) [DNT]"] = {
448422,
1248295,
},
["Teleport to Starting Loc [DNT]"] = {
448423,
1248296,
},
["[DNT] \"BOOM Treats!\" - Nerurbian Bomb Beetle - Visual - Bomb on Back"] = {
448425,
},
["Prezzo d'Acquisto"] = {
448426,
},
["Gigabotto"] = {
448428,
449543,
},
["[DNT] 10FX Void Beam, Impact"] = {
448432,
},
["Grazia dei Sureki"] = {
448433,
448436,
},
["[DNT] Leash Credit"] = {
448437,
},
["Traslocazione Dentro"] = {
448439,
},
["Traslocazione Fuori"] = {
448440,
},
["Catene Runiche"] = {
448444,
},
["[DNT] Scrit Combat Bark Ping"] = {
448454,
},
["[DNT] Player In Combat Periodic"] = {
448455,
},
["Apocalisse Cosmica"] = {
448458,
448460,
448461,
448464,
},
["Esibizione Provocatoria"] = {
448463,
448470,
},
["Raggio Olografico"] = {
448466,
},
["Strillo di Morte"] = {
448468,
448469,
},
["Morso di Kaiju"] = {
448474,
448477,
},
["ForceCast to Taplist (DNT)"] = {
448475,
448478,
452004,
452005,
},
["Mostro Spaventato!"] = {
448479,
448481,
},
["Carneficina Oscura"] = {
448480,
448484,
450665,
450666,
},
["11.0 Z2 - Max Level - Q8 - PING - Zee-Zee Stationary - Quest Accept Conversation"] = {
448486,
},
["Protezione dell'Adoratore"] = {
448488,
448489,
448494,
448505,
448512,
448617,
462514,
},
["[DNT]Guard Captain Suleyman Energy"] = {
448493,
},
["[DNT]High Priest Aemya Energy"] = {
448495,
},
["[DNT]Generic - Clear Energy"] = {
448497,
},
["[DNT] Cosmetic"] = {
448498,
449916,
452174,
464150,
1219302,
1221284,
1223427,
1223442,
1257985,
1297692,
1307580,
},
["[DNT]Generic Full Energy (15 sec)"] = {
448499,
},
["[DNT]Generic Full Energy (20 sec)"] = {
448500,
},
["[DNT]Generic Full Energy (25 sec)"] = {
448501,
},
["[DNT]Generic Full Energy (30 sec)"] = {
448502,
},
["[DNT]Generic Power Bar Color - Red/Rage"] = {
448503,
},
["[DNT]Generic Power Bar Color - Yellow/Energy"] = {
448504,
},
["[DNT]Generic Power Bar Color - Blue/Mana"] = {
448507,
},
["Skip Credit [DNT]"] = {
448513,
},
["Attacco Lanciato"] = {
448514,
},
["Brutalità dei Sureki"] = {
448519,
},
["Libro dell'Ispirazione della Luce"] = {
448521,
448527,
},
["Storm Elemental Spawn VFX [DNT]"] = {
448525,
},
["DEPRECATED Switch Piece"] = {
448544,
},
["Arrow 1 [DNT]"] = {
448550,
},
["Arrow 2 [DNT]"] = {
448551,
},
["Arrow 3 [DNT]"] = {
448552,
},
["Arrow 4 [DNT]"] = {
448553,
},
["Arrow Marker 2 [DNT]"] = {
448556,
},
["Arrow Marker 1 [DNT]"] = {
448557,
},
["Arrow Marker 3 [DNT]"] = {
448558,
},
["Arrow Marker 4 [DNT]"] = {
448559,
},
["Lane Beam [DNT]"] = {
448563,
},
["Poltiglia Pulsante"] = {
448568,
448615,
448628,
},
["[DNT] Kill Cred for Bros"] = {
448578,
469163,
},
["Roccia del Vuoto"] = {
448583,
452379,
},
["Pavimento Tentacolare"] = {
448587,
448605,
448611,
448801,
448804,
},
["[DNT] Heal Proc Value Print"] = {
448589,
},
["[DNT] Advance Waiting Trainee"] = {
448590,
},
["[DNT] Trainee Wait"] = {
448592,
},
["[DNT] Stop Waiting Trainee"] = {
448593,
},
["Gioco: Lotta per la Luce"] = {
448597,
},
["[DNT] Trigger Phase Transition Cover"] = {
448598,
1224843,
},
["Sfere di Fuocoincanto"] = {
448601,
449849,
},
["Sfera di Fuocoincanto"] = {
448604,
452321,
452323,
452326,
452328,
452331,
},
["[DNT] Dynamite"] = {
448606,
},
["Sussurro d'Esortazione"] = {
448607,
448616,
},
["Contaminazione del Vuoto"] = {
448609,
1214747,
},
["Frammento"] = {
448610,
},
["Consegna Avventata"] = {
448619,
448920,
448935,
448983,
448987,
449090,
453827,
},
["Canalizzazione: Magia Acqua Scura sul Bersaglio, Bersaglio Potenziato"] = {
448626,
},
["Posizione Nemica"] = {
448631,
},
["Impeto di Scudo"] = {
448635,
448639,
448640,
448962,
448975,
464896,
},
["[DNT] Drill Explosion Delay"] = {
448636,
},
["Tremori Sotterranei"] = {
448644,
448650,
},
["Traguardo!"] = {
448645,
},
["Floor is Lava Finished [dnt]"] = {
448646,
448844,
},
["[DNT] Correct Answer"] = {
448652,
},
["[DNT] The Assembly of the Deeps Renown Unlock"] = {
448654,
},
["Maledizione degli Skardyn"] = {
448655,
448690,
448713,
448715,
448780,
},
["[DNT] Remove Correct Answer Aura"] = {
448656,
},
["[DNT] Hallowfall Arathi Renown Unlock"] = {
448657,
},
["Invocazione: Fenice Arcana"] = {
448658,
},
["Fenice Arcana"] = {
448659,
},
["Dardo Acido"] = {
448660,
448665,
449836,
},
["[DNT] Cosmetic Hearts"] = {
448661,
},
["Pacco Riscaldato"] = {
448662,
},
["Gabbia dei Kobyss"] = {
448664,
},
["Kaboom!"] = {
448666,
448681,
},
["Raffica Combo"] = {
448667,
448668,
448670,
},
["Mietitura Fantasma"] = {
448669,
},
["[DNT] Hammer and Shield"] = {
448671,
},
["[DNT] Spears"] = {
448676,
},
["[DNT] The Severed Threads Renown Unlock"] = {
448677,
},
["Strisciafondo della Vedova"] = {
448680,
},
["[PH] SpiderUndergroundMount (Green)"] = {
448682,
},
["[DNT] Axes"] = {
448683,
},
["Strisciafondo del Retaggio"] = {
448685,
},
["Strisciafondo della Corte Reale"] = {
448689,
},
["[DNT] Summon Chair"] = {
448719,
448720,
448721,
1252027,
1264960,
},
["Ricaduta Acida"] = {
448723,
448728,
},
["Pulizia dello Sporco"] = {
448727,
},
["Delayed Kill Credit [DNT]"] = {
448738,
448743,
},
["Mimic Treasure Chest (DNT)"] = {
448762,
},
["[DNT] Black Blood Burst"] = {
448778,
},
["Set: Tuta da Sommozzatore Blu"] = {
448781,
},
["Set: Tuta da Sommozzatore di Profondità"] = {
448782,
},
["[DNT] Swabbies Slain"] = {
448783,
},
["Set: Tuta da Sommozzatore Verde"] = {
448784,
},
["Set: Tuta da Sommozzatore Ramata"] = {
448785,
},
["Rocchetto di Ragnatela"] = {
448786,
448811,
448893,
449092,
449093,
449160,
449457,
449467,
},
["Vecchi Testi dei Terrigeni"] = {
448788,
},
["[DNT] Dakash Knockback Prevention"] = {
448789,
},
["Rintocco Sacro"] = {
448791,
1246749,
},
["Guida da Battaglia Consunta"] = {
448795,
},
["Pozioni Conservate"] = {
448797,
},
["GUR Port (DNT)"] = {
448800,
448802,
448806,
},
["Bloodlust Proc Aura [DNT]"] = {
448803,
448805,
453582,
},
["[DNT]Braunpyke Resurrection"] = {
448808,
},
["Potenziamento Sbudellatore"] = {
448810,
},
["Candela Cauterizzante"] = {
448815,
448819,
},
["Scarpa Puzzolente"] = {
448821,
448823,
450757,
450760,
},
["Scarpe Puzzolenti"] = {
448822,
},
["Gabbia della Talpa"] = {
448825,
448826,
448827,
448829,
},
["Zampetta"] = {
448836,
448838,
},
["Canalizzazione: Magia Acqua Scura, Prelancio Mani, Supporto, Sé"] = {
448839,
},
["Ricerca Gruppi"] = {
448840,
},
["<DNT> Missile"] = {
448841,
1244530,
1245542,
},
["Ragazzini Arathi - Modalità Difficile"] = {
448842,
},
["Cavalcatura Ittica Dio Antico Blu"] = {
448845,
},
["Guardiano tra le Onde"] = {
448849,
},
["Kah, Leggenda delle Profondità"] = {
448850,
},
["Behemoth Corrotto di Sottoluce"] = {
448851,
},
["Sfogo Profanatore"] = {
448852,
},
["[DNT] Range Circles 10,15,30"] = {
448853,
},
["Rilascio Carico"] = {
448855,
},
["Poltiglia Salina Atomizzata"] = {
448856,
},
["Rabbia Scura"] = {
448859,
450777,
},
["Ordini degli Ossequenti"] = {
448867,
},
["Pozione Maledetta Fortunata"] = {
448868,
459271,
},
["Strani Feromoni"] = {
448869,
},
["Spuntone Roccioso"] = {
448870,
448877,
448882,
},
["Evocazione: Cascate Antiche - Incantatore"] = {
448871,
},
["Evocazione: Cascate Antiche - Distanza"] = {
448872,
},
["Evocazione: Cascate Antiche - Mischia"] = {
448874,
},
["Evocazione: Cava Candelica - Incantatore"] = {
448875,
},
["Calzature Fungine"] = {
448876,
448879,
448881,
},
["Evocazione: Cava Candelica - Mischia"] = {
448878,
},
["Evocazione: Cava Candelica - Distanza"] = {
448880,
},
["Evocazione: Cascate Antiche - Boss Personale"] = {
448883,
},
["Evocazione: Cava Candelica - Boss Personale"] = {
448884,
},
["Freschezza Fungina"] = {
448886,
},
["[DNT] Kick Hopper 1"] = {
448890,
},
["[DNT] Kick Hopper 2"] = {
448894,
},
["[DNT] Test Dire Maul West"] = {
448895,
},
["[DNT] Learn Evoker Quest Spells"] = {
448896,
},
["Spinta Codarda"] = {
448897,
},
["[DNT] Drop memory gem"] = {
448899,
},
["[DNT] Unseeming Shift Cosmetic - 20"] = {
448917,
},
["Potenziamento della Candela"] = {
448918,
},
["Candelfiamma"] = {
448919,
},
["Meraviglia della Scoperta"] = {
448924,
},
["Catalizzatore"] = {
448928,
1240814,
1266521,
1295818,
},
["Ombra del Dubbio"] = {
448934,
},
["Cappello Fidato"] = {
448937,
448938,
454301,
},
["Ombra Incatenata"] = {
448939,
},
["Prole di Beledar"] = {
448941,
},
["Trasporto Barile di Idromele Cinereo"] = {
448943,
},
["[DNT] Ping Haranir"] = {
448951,
},
["Smoke Visual [DNT]"] = {
448954,
},
["Recording Data [DNT]"] = {
448958,
},
["Table Work [DNT]"] = {
448968,
},
["Lince Imperiale Vermiglia"] = {
448978,
},
["Lince Imperiale Impavida"] = {
448979,
},
["[PH] ArathiLynxMount (Gold Fur, Yellow Armor)"] = {
448980,
},
["[PH] ArathiLynxMount (White Fur, Purple Armor)"] = {
448981,
},
["[PH] ArathiLynxMount (Black Fur, Black Armor)"] = {
448984,
},
["Risonanza dei Glifi di Volo Dinamico"] = {
448988,
},
["Raccolta Magia"] = {
448991,
},
["Shoveling [DNT]"] = {
448992,
1233777,
},
["Tending to Souls [DNT]"] = {
448993,
},
["[DNT] Unseeming Shift - 10 Stacks"] = {
448996,
448997,
457269,
},
["[DNT] Destroy Storage Rack"] = {
448998,
},
["[DNT] Near Boss"] = {
449000,
},
["Epurazione Sparizione"] = {
449002,
},
["<DNT> Channel Shield"] = {
449028,
},
["[DNT] Wax Giant Cosmetics"] = {
449030,
},
["Lancio Carriola"] = {
449032,
},
["[DNT] Jaina Ice Beam"] = {
449035,
},
["Riparazioni Urgenti"] = {
449036,
},
["Trishi"] = {
449046,
},
["[DNT] Waxy Goo Aura Big"] = {
449052,
},
["Evocazione: Fossa Sacrificale - Incantatore"] = {
449054,
},
["Evocazione: Fossa Sacrificale - Distanza"] = {
449057,
},
["Evocazione: Fossa Sacrificale - Mischia"] = {
449058,
},
["Evocazione: Fossa Sacrificale - Boss Personale"] = {
449060,
},
["[DNT] Cosmetic - Thick Chains - Left Hand"] = {
449063,
},
["[DNT] Cosmetic - Thick Chains - Right Hand"] = {
449067,
},
["Miccia Fiammeggiante"] = {
449071,
449089,
450613,
450616,
450619,
},
["Richiamo Fuco"] = {
449074,
449077,
458273,
458274,
},
["[DNT] Iceberg Aura (RPS)"] = {
449075,
},
["[DNT]Cosmetic - Invisible Channel Beam (No Interrupts)"] = {
449076,
},
["Ride Vehicle (DNT)"] = {
449079,
1236670,
},
["Conversation Aura: Talk/Point/Roarr to PET [DNT]"] = {
449082,
},
["Fuoco di Balista!"] = {
449087,
449105,
},
["Prestanza Affinata"] = {
449091,
},
["Spinta Senza Movimento"] = {
449101,
},
["Arsenale: Lame Marine Quel'Serrar"] = {
449103,
},
["Arsenale: Lame Infuocate Quel'Serrar"] = {
449104,
},
["Barile di Idromele Delicato"] = {
449106,
},
["Contusione del Caricatore"] = {
449110,
},
["Tenacia Forgiata"] = {
449115,
},
["[DNT] Giant Robot Coming Through (RPS)"] = {
449119,
},
["Sconvolto"] = {
449125,
449204,
},
["Fiera da Guerra dei Kor'kron"] = {
449126,
},
["Rottura del Barile"] = {
449127,
},
["Fiera da Guerra dei Roccianera"] = {
449132,
},
["[DNT] Nerubian - Carry Empty Extractor Bulb"] = {
449134,
},
["Sferzata Spietata"] = {
449135,
449136,
449139,
},
["Lupo da Guerra Sentinella"] = {
449140,
},
["Difensore del Sacrario di Goldrinn"] = {
449141,
},
["Lupo da Guerra dei Kaldorei"] = {
449142,
},
["Balista Nerubiana"] = {
449144,
462034,
462523,
},
["[DNT] Ride Candlefly Dangling"] = {
449146,
},
["Fuoco + Fumo + Suono"] = {
449147,
},
["Raccolta Effetti Personali Terrigeni"] = {
449150,
},
["[DNT] Despawn Candlefly Mount"] = {
449151,
},
["Scarica del Caricatore"] = {
449156,
},
["Interpretazione"] = {
449158,
449333,
453521,
453522,
453523,
453524,
453525,
453526,
453527,
453528,
453529,
453530,
453531,
453532,
453533,
453534,
453535,
453536,
453537,
453538,
453539,
453540,
453541,
453542,
453543,
453544,
453545,
453546,
453547,
453548,
453549,
453550,
453802,
453803,
455132,
466963,
466964,
466965,
466966,
466967,
466968,
466969,
466970,
466971,
466972,
473377,
1224273,
1224274,
1224275,
1224276,
1224277,
1224279,
1226426,
1226429,
1248425,
},
["Ping guardian (DNT)"] = {
449159,
},
["Ricordi di Azeroth"] = {
449161,
},
["Grazia della Macchina"] = {
449163,
},
["Ricompense Quintuplicate"] = {
449164,
},
["Sfida Mitica"] = {
449166,
},
["Impostazione Livello Chiave del Potere: 2"] = {
449168,
1289311,
},
["A Lezione"] = {
449170,
},
["Impostazione Livello Chiave del Potere: 6"] = {
449171,
},
["[DNT] Spawn Cosmetic"] = {
449172,
456053,
1268854,
1295937,
},
["Muorlic l'Apprensivo"] = {
449173,
},
["Impostazione Livello Chiave del Potere: 4"] = {
449174,
},
["Impostazione Livello Chiave del Potere: 5"] = {
449175,
},
["Impostazione Livello Chiave del Potere: 7"] = {
449176,
},
["Impostazione Livello Chiave del Potere: 8"] = {
449177,
},
["Forgia Interiore"] = {
449178,
},
["Impostazione Livello Chiave del Potere: 9"] = {
449179,
},
["Impostazione Livello Chiave del Potere: 3"] = {
449180,
},
["Spirito di Ursoc"] = {
449182,
},
["Istinti dell'Artiglio"] = {
449184,
},
["Storia del Bosco"] = {
449185,
},
["Isola di Dorn - Incantatore"] = {
449186,
},
["Isola di Dorn - Mischia"] = {
449187,
},
["Isola di Dorn - Distanza"] = {
449188,
},
["Pelle di Quercia"] = {
449191,
},
["Spore dal Profumo Dolce"] = {
449192,
},
["Forma Fluida"] = {
449193,
},
["Evocazione: Isola di Dorn - Boss Personale"] = {
449194,
},
["Bolla Preziosa"] = {
449196,
},
["Arachnophobia Cancel [DNT]"] = {
449199,
},
["[DNT] \"Making of a Monster\" - Approach Queen Screen Shake & Kill Credit"] = {
449205,
},
["Skitterling - Carry Empty Extractor Bulb [DNT]"] = {
449206,
},
["Flight: Ground Mount Only [DNT]"] = {
449207,
},
["Flight: Ground + Flying Mount [DNT]"] = {
449208,
},
["[DNT] Ping Jaina"] = {
449214,
},
["[DNT] Signal Icebergs"] = {
449220,
},
["[DNT] Signal Bunny"] = {
449224,
},
["Ologrammificazione"] = {
449225,
},
["[DNT] finish Investigating pt. 3"] = {
449226,
},
["[DNT] Waves"] = {
449227,
},
["Presa di Larva"] = {
449228,
},
["Larve"] = {
449229,
},
["[DNT] Backflip Override Aura"] = {
449232,
},
["Zanne Caustiche"] = {
449235,
449236,
},
["[DNT] Backflip Override Aura Cancel"] = {
449237,
},
["Maestria nella Trasmutazione di Khaz Algar"] = {
449238,
449949,
449950,
},
["Dagran - Verso Venadombra - Accettazione Missione"] = {
449241,
},
["Attivazione Oggetto - Aperto"] = {
449244,
449338,
449360,
462870,
},
["[DNT]Spiderling Ping Spell"] = {
449247,
},
["Tossina Intorpidente"] = {
449250,
},
["Arathi Captive Name Override [DNT]"] = {
449253,
},
["Requisizione Entropica"] = {
449254,
},
["Chiamata dell'Alleanza"] = {
449256,
},
["Tromba della Recluta"] = {
449257,
},
["Rufus la Vecchia Talpa"] = {
449258,
},
["[PH] MoleMount (Gray Skin, Purple Saddle, Teeth Tusks, Nose Base)"] = {
449260,
},
["Miccia"] = {
449264,
1264332,
1264335,
},
["[PH] MoleMountBasic (Yellow Skin, Blue Saddle, Teeth Rodent, Nose Large Pointed)"] = {
449265,
},
["Grugnofango Cremisi"] = {
449269,
},
["[PH] MoleMountBasic (Blue Skin, Purple Saddle, Teeth Tusks, Nose Base)"] = {
449271,
},
["Rivestimento Venefico"] = {
449273,
1307808,
1307809,
1307811,
},
["Fire Wall Visual [DNT]"] = {
449274,
},
["Potenziamento Nascente"] = {
449275,
},
["Edvige"] = {
449280,
},
["[PH] MoleMountBasic (Green Skin, Black Saddle, Teeth Tusks, Nose Star)"] = {
449283,
},
["Sigillo di Nordania Logoro"] = {
449284,
},
["Sputo Digestivo"] = {
449285,
456910,
471176,
1217441,
1217446,
1217526,
1236643,
1239793,
},
["Piccolo Manny"] = {
449286,
},
["Cascata di Mana"] = {
449293,
449314,
449322,
},
["Trasporto Rifornimenti: Terriccio di Rak-Ush Azotato"] = {
449294,
},
["[DNT] Carrying Supplies, Interrupted"] = {
449296,
449548,
449552,
},
["Editto della Celerità"] = {
449297,
},
["Thaumaturgy Decision Aura (DNT)"] = {
449301,
449302,
449303,
449304,
449305,
449306,
449307,
449309,
449310,
449311,
449312,
449313,
449391,
449392,
449393,
},
["[DNT] Player Control - Aura - Force Altered Form - Worgen"] = {
449315,
},
["[DNT] Player Control - Cast - Force Secondary  Form - Cover"] = {
449316,
},
["Ombre del Conflitto"] = {
449318,
},
["[DNT]Toxic Egg Sac"] = {
449320,
},
["Esplosione Chimica"] = {
449323,
464485,
},
["[DNT] Player Control - Aura - Force Visage Form - Dracthyr"] = {
449328,
},
["Contrattempo"] = {
449330,
449336,
1246023,
},
["Editto della Tempra"] = {
449340,
},
["Editto dell'Alacrità"] = {
449341,
},
["Editto della Rigenerazione"] = {
449342,
},
["Editto della Rabbia"] = {
449343,
},
["[DNT] Thread - Stat Upgrade - Visual"] = {
449345,
452255,
},
["Grazia della Macchina - Danni da Impatto"] = {
449348,
},
["Esecuzione della Furia del Sole"] = {
449349,
},
["Salto del Portale del Vuoto"] = {
449351,
449353,
},
["[DNT] Carrying Supplies, Delivery"] = {
449352,
449361,
449549,
449551,
449553,
449554,
},
["Piazzamento Pettorale Corazzato e Accendifiamma"] = {
449354,
},
["[DNT] Carrying Supplies, Delivery Aura"] = {
449357,
456282,
},
["[DNT] Security Protocol"] = {
449358,
},
["On Quest Accept - Fallside Outpost -  Q1"] = {
449363,
},
["Costume da Thrall"] = {
449364,
},
["Ripulitura Ponte!"] = {
449365,
449368,
},
["Scavaterra Pellerosa"] = {
449369,
},
["Sangue e Tuono!"] = {
449370,
},
["PH.Jump"] = {
449372,
},
["Ping Adds [DNT]"] = {
449373,
},
["Mushroom Bounce Enabled (DNT)"] = {
449375,
},
["Codice dei Solealto"] = {
449382,
},
["Ascended Add Name Override [DNT]"] = {
449384,
},
["Lanciare le Reti!"] = {
449385,
449387,
449388,
},
["Fermentazione Sinergica"] = {
449386,
},
["[DNT] Name Override: Berrund"] = {
449389,
},
["Incandescenza Gloriosa"] = {
449394,
451073,
451223,
},
["Costume da Illidan"] = {
449395,
1253947,
},
["Voi Non Siete Pronti"] = {
449396,
},
["[DNT] Stormriders Despawn"] = {
449401,
},
["[DNT] Stormriders Fade"] = {
449402,
},
["Famiglio Predatore"] = {
449403,
},
["[DNT] Stormriders Trigger Fade"] = {
449404,
},
["Vignette Chest Spawn (DNT)"] = {
449405,
},
["Corno da Guerra della Recluta"] = {
449406,
},
["Chiamata dell'Orda"] = {
449407,
},
["[DNT] Spy Trail"] = {
449408,
},
["Talismano della Bestia del Sottosuolo"] = {
449410,
449710,
},
["Espulsione Incendiaria"] = {
449411,
451492,
},
["Assaporare il Momento"] = {
449412,
},
["Montone Litico d'Ardesia"] = {
449415,
},
["Montone Litico Pelle d'Ebano"] = {
449416,
},
["Montone Litico di Scisto"] = {
449418,
},
["[PH] Proto Ram Earthen (White Skin, Grand Horns, White Saddle)"] = {
449419,
},
["[PH] Proto Ram Earthen (Sand Skin, Grand Horns, Dark Saddle)"] = {
449421,
},
["[DND] Generic Trading Post Quest Suppression"] = {
449423,
1232814,
},
["Teletrasporto: Scholomance"] = {
449424,
473447,
473563,
},
["Teletrasporto: Monastero Scarlatto"] = {
449428,
473446,
473562,
},
["[DNT] Player Mounts Shraubendre - 10"] = {
449442,
},
["[DNT] \"Here's the Plan\" - Faerin Wearing Shield"] = {
449445,
},
["[DNT] Boss Cave Effect Aura"] = {
449450,
},
["Usurpatore d'Amore"] = {
449452,
449453,
449459,
},
["Cuore Rubato"] = {
449454,
},
["[DNT] Missing Object Gold Aura"] = {
449458,
},
["[DNT] Investigation Prompt"] = {
449460,
},
["[DNT] Isle of Dorn - Sound Squisher - Game Object"] = {
449462,
},
["Cosmetic - Reading Book [DNT]"] = {
449464,
},
["[PH] Silver Armored Fel Bat Gladiator Mount"] = {
449465,
},
["Vilpipistrello del Gladiatore Forgiato"] = {
449466,
},
["Fiutatore Vivace"] = {
449472,
},
["Talpus"] = {
449473,
},
["Scintilla Fusa"] = {
449474,
},
["Sniff"] = {
449475,
},
["Guacamole"] = {
449477,
},
["M'Ama..."] = {
449480,
},
["Non M'Ama..."] = {
449481,
},
["[DNT] Boss Room Area Aura"] = {
449482,
},
["Pozza di Scintilla Fusa"] = {
449483,
},
["(DNT) Kill Credit: Nerubian Flyer Taken (MA)"] = {
449491,
},
["Trasporto Rifornimenti: Biscotti per Creature Assassine"] = {
449493,
},
["Trasporto Rifornimenti: Mappe Topografica Non Censurata"] = {
449500,
},
["Aggregato del Fungariano Mistico"] = {
449504,
449753,
449856,
},
["[DNT] Summon Adventurer"] = {
449506,
},
["[DNT] Image"] = {
449507,
},
["Servizio di Ritorno di Nostwin"] = {
449508,
449510,
1225968,
1225969,
},
["Aculeo Cocente di Cenerandia"] = {
449511,
},
["[DNT] Remove Mirror"] = {
449512,
},
["Pungibraci di Cenermiele"] = {
449513,
},
["[DNT]Lit up Candle02"] = {
449514,
},
["[DNT]Lit up Candle03"] = {
449515,
},
["[DNT]Lit up Candle04"] = {
449516,
},
["Steam Vent Channel [DNT]"] = {
449517,
},
["[DNT]Lit up Candle05"] = {
449518,
},
["[DNT]Lit up Candle06"] = {
449519,
},
["[DNT]Lit up Candle07"] = {
449521,
},
["[DNT]Lit up Candle08"] = {
449523,
},
["Teletrasporto: Archivio della Conoscenza"] = {
449526,
},
["[DNT]Cosmetic Flavor"] = {
449529,
},
["[DNT] Fuel Loot Credit"] = {
449533,
},
["[DNT] 11.0 Z1 - Max Level - 11 - Teleport to Start"] = {
449534,
},
["Catena Fusa"] = {
449535,
},
["Pronto a Scattare"] = {
449537,
449538,
},
["[DNT]Ping Nearby Worms"] = {
449539,
},
["Gancio Insanguinato del Cacciatore delle Profondità"] = {
449541,
449877,
449885,
449886,
},
["[DNT] Player Detection Aura"] = {
449544,
},
["Trasporto Rifornimenti: Stinco di Kobyss Sotto Sale"] = {
449547,
},
["Cucciolo di Palmo Muschiato"] = {
449550,
},
["[DNT] Cosmetic Bottle Throw"] = {
449557,
1227674,
},
["Futuro Ardente"] = {
449558,
},
["Meteorite"] = {
449559,
449560,
449562,
449569,
456137,
456139,
},
["Meteorite Incendiario"] = {
449561,
449566,
},
["Dardo Avvelenato dei Nerubiani"] = {
449563,
449892,
},
["Fiamme Riparanti"] = {
449564,
},
["Erbe Mercuriali"] = {
449571,
},
["Erbe Inquietanti"] = {
449572,
},
["Aggregazione Mercuriale"] = {
449573,
},
["Aggregazione Inquietante"] = {
449574,
},
["Aggregazione Instabile"] = {
449575,
},
["Trasporto Rifornimenti: Bastoncini di Larve"] = {
449576,
},
["Set: Rastrelliera dei Mantelli del Pretendente Insepolto"] = {
449577,
449755,
449773,
},
["Incubazione Deliberata"] = {
449578,
},
["Talenti Eroici"] = {
449579,
},
["Trasporto Rifornimenti: Setabellum di Contrabbando"] = {
449580,
},
["Incubazione Avventata"] = {
449581,
449593,
449594,
449595,
},
["Più Leggero dell'Aria"] = {
449582,
449586,
449590,
449609,
},
["Trasporto Rifornimenti: Materiale da Ricatto Diffamatorio"] = {
449583,
},
["Set: Rastrelliera dei Mantelli del Gladiatore Insepolto"] = {
449588,
},
["Trasporto Rifornimenti: Polvere Nutriente di Ottobacca"] = {
449589,
},
["Trasporto Rifornimenti: Accessori Modulari per Carapace"] = {
449591,
},
["Web State VFX [DNT]"] = {
449592,
449652,
449656,
},
["Sferomanzia"] = {
449596,
},
["Sciame Brulicante"] = {
449598,
},
["Sventramento e Incisione"] = {
449604,
},
["Trasporto Rifornimenti: Generatori di Probabilità Poliedrici"] = {
449605,
},
["Trasporto Rifornimenti: \"Parti per Ceramica\" (INFIAMMABILI)"] = {
449607,
},
["Trasporto Rifornimenti: Registri della Locanda con Appunti"] = {
449608,
},
["Trasporto Rifornimenti: Lumaconi di Sangue da Allevamento"] = {
449611,
},
["Trasporto Rifornimenti: Redini di Brutosauro"] = {
449612,
},
["Echoing Connection"] = {
449613,
452215,
},
["[DNT] Cosmetic - Woven Cocoon State"] = {
449618,
1232648,
},
["Ricordo di Al'ar"] = {
449619,
},
["Insegnamenti del Necrolita"] = {
449620,
450563,
},
["Unione Ricordi"] = {
449621,
449623,
449628,
},
["Parole di Tela"] = {
449622,
},
["Anatema dell'Anima"] = {
449624,
450538,
},
["Cucciolo di Serpe dell'Imperatore Astrale"] = {
449626,
},
["Lezioni di Spossatezza"] = {
449627,
},
["Fervore Demoniaco"] = {
449629,
},
["Mietitura Malvagia"] = {
449631,
449826,
},
["Volontà di Sataiel"] = {
449637,
},
["Ricordi Infusi"] = {
449639,
},
["Swarm Area Trigger Visual [DNT]"] = {
449641,
},
["Furia Selvaggia"] = {
449645,
449646,
},
["Bomba del Fuoco d'Assedio"] = {
449655,
449662,
449663,
},
["[DNT] Boss Defeat"] = {
449659,
},
["[DNT] Client Scene Start"] = {
449660,
},
["Sfondavuoto"] = {
449664,
},
["[DNT] Hold + Repair Titan Projector"] = {
449665,
},
["Olio per Armi Antiche"] = {
449666,
451302,
451437,
463198,
},
["Spider wearing Bucket Hat [DNT]"] = {
449683,
},
["Mazza Fusa"] = {
449687,
457539,
},
["[DNT] 11.0 Z1 - Guarding Against Quest Cheaters (RPS)"] = {
449688,
},
["Risveglio Fuso"] = {
449689,
451965,
},
["Assalto a Lame gemelle"] = {
449690,
449797,
449798,
},
["[DNT] Summon - 03 - Done"] = {
449691,
},
["[DNT] Maintain Summons 03 - Done"] = {
449692,
},
["Ululato Terrorizzante"] = {
449693,
},
["[DNT] Summon - Done"] = {
449694,
},
["[DNT] Maintain Summons - Done"] = {
449695,
},
["Onda di Terrore Devastante"] = {
449696,
449774,
},
["Lame Infuse"] = {
449697,
},
["Ferita della Lama Avvelenata"] = {
449698,
},
["Amici in Luoghi Oscuri"] = {
449703,
},
["Ferita della Lama del Vuoto"] = {
449705,
449732,
},
["Servitù Eterna"] = {
449707,
},
["Segnalatore dello Sciame"] = {
449711,
449713,
449716,
},
["Ragnatele del Rapitore"] = {
449712,
},
["Evocazione: Cassetta degli Attrezzi"] = {
449718,
},
["Protezione del Guardiatempesta"] = {
449721,
449724,
},
["[DNT] Hitsquad Summon"] = {
449723,
449725,
449727,
449760,
},
["Lampo di Fuocoluce"] = {
449726,
},
["Distruzione Bozzolo"] = {
449730,
449745,
449746,
449748,
449749,
},
["Morsi della Fame"] = {
449733,
449751,
449754,
449757,
449758,
},
["Pulizia Condotto"] = {
449761,
},
["Brucazione"] = {
449763,
1295094,
},
["Radiant Fuel Crystal [DNT]"] = {
449766,
459712,
},
["[DNT] Radiant Fuel Crystal Summon Visual"] = {
449775,
},
["Imboscata Tossica"] = {
449776,
449786,
},
["(DNT) Elemental Aura"] = {
449779,
},
["[DNT]Summon Worm"] = {
449787,
},
["Campo d'Addestramento per Vermi"] = {
449789,
},
["Coalescenza Cristallina"] = {
449792,
},
["Anima Succulenta"] = {
449793,
},
["Glintwick Candle Gems [DNT]"] = {
449794,
},
["Aureola Divina"] = {
449806,
},
["Gusciocorno Occhio di Rubino"] = {
449807,
},
["Dorsoguerra di Rak-Ush"] = {
449808,
},
["Gusciocorno Verde"] = {
449809,
},
["Gusciocorno Marrone"] = {
449810,
},
["Preghiera alla Fiamma"] = {
449812,
449845,
},
["Sabbia Abrasiva"] = {
449815,
},
["Richiesta di Soccorso"] = {
449817,
449818,
449829,
449831,
},
["[DNT] Shadow Power Suit Death"] = {
449819,
},
["Vigore Imponente"] = {
449821,
},
["Assalto Velocizzato"] = {
449828,
},
["Torrente Ribollente"] = {
449834,
449835,
},
["[DNT] Volatile Fuel Barrel Smoke"] = {
449841,
},
["Impaling Spike Visual"] = {
449850,
},
["Runa d'Accesso del Bar Clandestino"] = {
449854,
},
["Entrambi Obiettivi Completati"] = {
449855,
},
["Lancio MM + Fama"] = {
449863,
},
["Lancio Alternativo"] = {
449866,
},
["Trasporto Beni degli Arathi"] = {
449867,
449868,
},
["Compressione dell'Energia"] = {
449874,
},
["[DNT] 11.0 Z1 - Max Level - 12 - Teleport to Start"] = {
449875,
},
["Fulmine Caricato di Giada"] = {
449878,
},
["Cuorvuoto"] = {
449880,
449887,
},
["Istinto Predatorio"] = {
449895,
},
["Pheromone Cast [DNT]"] = {
449897,
},
["[DNT] Shooting Over"] = {
449906,
449917,
},
["[DNT] Rear Ouchpatcher Anim Aura"] = {
449909,
},
["Detonate Fuel Crystals Timer [DNT]"] = {
449910,
},
["Orizzonte Oscurante"] = {
449912,
},
["[DNT] Cosmetic - Black Cloud, Desaturate, Vertex - Geode (HCR)"] = {
449918,
},
["Ululato dell'Alfa"] = {
449937,
},
["Caos Abbagliante"] = {
449938,
},
["Apocalisse Acida"] = {
449940,
449943,
449944,
449945,
449959,
449962,
},
["Istruzioni Criptiche"] = {
449946,
449948,
},
["Riallineamento Divergenza Convergenza del Nexus"] = {
449947,
},
["(DNT) Arcane Puzzle Solved"] = {
449951,
},
["Emissione della Manaforgia Errante"] = {
449952,
462341,
},
["Cristallo Arcano"] = {
449953,
},
["Connessione di Potere Eterea"] = {
449954,
},
["Discussion - Available to Talk (DNT)"] = {
449955,
},
["Set Partner Var (DNT)"] = {
449956,
},
["Taglio Fresco"] = {
449960,
},
["Tattiche Demoniache Migliorate"] = {
449961,
453800,
},
["[DNT] Ride Trap Vehicle"] = {
449963,
},
["Dardo della Palude"] = {
449965,
470582,
},
["Corda di Emergenza"] = {
449968,
450300,
1289675,
},
["[DNT] Sinking Guard Rescued"] = {
449969,
},
["[DNT]Nexus Priestess Conversation"] = {
449971,
},
["[DNT] Rescue Guard Area Trigger Aura"] = {
449977,
},
["Energizzazione di Anub'arash"] = {
449981,
},
["[DNT] PING"] = {
449984,
452824,
457789,
1217186,
1226881,
1245327,
1263432,
},
["Flag Blocker Quest [DNT]"] = {
449988,
},
["Azzeramento Aura Tracciamento Scheggia"] = {
449989,
},
["[DNT]Raid Boss Conversation"] = {
449991,
},
["Aspetto Corrotto"] = {
449992,
},
["Scarica Pungente"] = {
449993,
},
["Esplosione Sinfonica"] = {
450003,
},
["Scintilla del Magus"] = {
450004,
453898,
453911,
453912,
453925,
454016,
},
["Energizzazione Tessigrovigli Takazj"] = {
450008,
},
["Evocazione: Profondità Esasperanti - Distanza"] = {
450016,
},
["Evocazione: Profondità Esasperanti - Mischia"] = {
450017,
},
["Evocazione: Profondità Esasperanti - Incantatore"] = {
450018,
},
["Evocazione: Profondità Esasperanti - Boss Personale"] = {
450019,
},
["Collettore di Energon Trasportatore Normalizzante"] = {
450025,
},
["Balzo Brulicante"] = {
450039,
450045,
450061,
},
["Sfogo d'Interiora"] = {
450055,
},
["Lancio Esplorazione Isola di Dorn"] = {
450056,
},
["[DNT] Clear Webs"] = {
450057,
464579,
},
["Lancio Esplorazione Profondità Risonanti"] = {
450058,
},
["Lancio Esplorazione Precipizi Sacri"] = {
450059,
},
["Lancio Esplorazione Azj-Kahet"] = {
450060,
},
["Lancio Teatro"] = {
450062,
},
["Lancio Fiuta e Scruta"] = {
450063,
},
["Lancio di Diffondere la Luce"] = {
450064,
},
["Notorietà"] = {
450065,
},
["[DNT] Backup Guardian"] = {
450068,
450069,
},
["Spawn Impact [DNT]"] = {
450070,
},
["Cancel Backup [DNT]"] = {
450071,
},
["Catturato in una Ragnatela"] = {
450075,
450076,
450808,
},
["Presa delle Profondità"] = {
450082,
450087,
},
["Maledizione dell'Entropia"] = {
450095,
},
["Angoscia Manifesta"] = {
450096,
454556,
},
["Sincronizzazione Gemma Prismatica"] = {
450099,
},
["[DNT] AFK Aura"] = {
450112,
},
["[DNT] Summon Fog Creature"] = {
450117,
},
["Assalto dell'Ombra di Nx"] = {
450119,
},
["[DNT] Summon Loader"] = {
450120,
},
["Massacro della Tempesta"] = {
450121,
450124,
},
["[DNT] Player Mounts Shraubendre - 15"] = {
450123,
},
["Desolazione Entropica"] = {
450129,
},
["Poltiglia Scivolosa"] = {
450130,
},
["Raffica Frigida"] = {
450134,
450135,
450136,
},
["Protocolli Inerziali"] = {
450139,
},
["Bruciatutto"] = {
450142,
450145,
450148,
},
["Taglio di Gelo di Vx"] = {
450151,
450158,
450340,
},
["Carica di Acquifango"] = {
450153,
450177,
450178,
},
["Riflessi Scattanti"] = {
450154,
450156,
},
["[DNT] Blocking Aura"] = {
450160,
},
["Rimozione Annullamento Nome ZZ-01-47"] = {
450164,
},
["[DNT]Generic Power Bar Color - Rage"] = {
450167,
450168,
},
["Risonanza dell'Anima del Mondo"] = {
450173,
},
["Convinzione Radiosa"] = {
450179,
},
["[DNT] Generic Power Bar Color - Rage"] = {
450181,
},
["Balzo Ribollente"] = {
450182,
450186,
468003,
},
["Allineamento Superiore"] = {
450184,
},
["Pugno Artigliante"] = {
450196,
450200,
450205,
},
["Munizioni Fatue"] = {
450206,
454004,
},
["Amplificazione Stellare"] = {
450212,
450214,
},
["Lega del Nucleo"] = {
450216,
},
["Lega Caricata"] = {
450217,
},
["Lega Santificata"] = {
450218,
},
["Lega di Grinfiaferro"] = {
450219,
},
["Calzari Eternoforgiati"] = {
450220,
},
["Pettorale Corazzato Eternoforgiato"] = {
450221,
},
["Grancintura Eternoforgiata"] = {
450222,
},
["Difensore Eternoforgiato"] = {
450223,
},
["Elmo Eternoforgiato"] = {
450224,
},
["Gambali Corazzati Eternoforgiati"] = {
450225,
},
["Avambracci Eternoforgiati"] = {
450226,
},
["Paraspalle Eternoforgiati"] = {
450227,
},
["Guanti Lunghi Eternoforgiati"] = {
450228,
},
["Daga Eternoforgiata"] = {
450229,
},
["Pugnale Eternoforgiato"] = {
450230,
},
["Spada Lunga Eternoforgiata"] = {
450231,
},
["Lame da Guerra Eternoforgiate"] = {
450232,
},
["Mazza Eternoforgiata"] = {
450233,
},
["Grandascia Eternoforgiata"] = {
450234,
},
["Spada Maledetta Carica"] = {
450235,
},
["Ascia Runica Carica"] = {
450236,
},
["Sfondafacce Carico"] = {
450237,
},
["Spadone Carico"] = {
450238,
},
["Alabarda Carica"] = {
450239,
},
["Frantumatore Carico"] = {
450240,
},
["Invocatore Carico"] = {
450241,
},
["Ascia Tagliente Caricata"] = {
450242,
},
["Passi Santificati"] = {
450245,
455211,
455212,
455214,
},
["Baluardo di Beledar"] = {
450246,
457591,
457592,
457593,
},
["Stiletto Aspirante"] = {
450250,
453573,
458624,
458630,
},
["Stiletto di Grinfiaferro"] = {
450251,
},
["Dirk di Grinfiaferro"] = {
450252,
},
["Spada di Grinfiaferro"] = {
450253,
},
["Tirapugni di Grinfiaferro"] = {
450254,
},
["Granmazza di Grinfiaferro"] = {
450255,
},
["Ascia di Grinfiaferro"] = {
450256,
},
["Grandascia di Grinfiaferro"] = {
450257,
},
["Calzari a Piastre del Dragatore"] = {
450258,
},
["Pettorale Corazzato a Piastre del Dragatore"] = {
450259,
},
["Grancintura Sviluppata del Dragatore"] = {
450260,
},
["Difensore Sviluppato del Dragatore"] = {
450261,
},
["Elmo Sviluppato del Dragatore"] = {
450262,
},
["Gambali Corazzati Sviluppati del Dragatore"] = {
450263,
},
["Avambracci a Piastre del Dragatore"] = {
450264,
},
["Paraspalle Sviluppati del Dragatore"] = {
450265,
},
["Guanti Lunghi Sviluppati del Dragatore"] = {
450266,
},
["Falcetto Efficace"] = {
450267,
},
["Piccone Efficace"] = {
450268,
},
["Coltello da Scuoiatore Efficace"] = {
450269,
},
["Set di Aghi Efficaci"] = {
450270,
},
["Coltello da Conciatore Efficace"] = {
450271,
},
["Attrezzi da Conciatore Efficaci"] = {
450272,
},
["Martello da Fabbro Efficaci"] = {
450273,
},
["Attrezzi da Fabbro Efficaci"] = {
450274,
},
["Falcetto Artigianale"] = {
450275,
},
["Piccone Artigianale"] = {
450276,
},
["Coltello da Scuoiatore Artigianale"] = {
450277,
},
["Set di Aghi Artigianali"] = {
450278,
},
["Coltello da Conciatore Artigianale"] = {
450279,
},
["Attrezzi da Conciatore Artigianali"] = {
450280,
},
["Martello da Fabbro Artigianale"] = {
450281,
},
["Attrezzi da Fabbro Artigianali"] = {
450282,
},
["Martello del Maestro Terrigeno"] = {
450283,
},
["Struttura Forgiata"] = {
450284,
},
["Cote di Grinfiaferro"] = {
450285,
},
["Pietra Tagliente di Grinfiaferro"] = {
450286,
},
["Pietra da Contrappeso di Grinfiaferro"] = {
450287,
},
["Struttura Regolabile"] = {
450288,
},
["Struttura Temprata"] = {
450289,
},
["Martello per Riparazioni Nucleoforgiato"] = {
450291,
455531,
},
["Chiave Universale Nucleoforgiata"] = {
450292,
455532,
},
["Corveria"] = {
450294,
450305,
450315,
473232,
},
["Monastero"] = {
450295,
450306,
450316,
},
["Coboldo"] = {
450296,
450307,
450317,
},
["Fonderia"] = {
450297,
450308,
450318,
},
["[DNT] Rescue Rope Ping"] = {
450298,
1289677,
},
["[DNT] Rescue Rope Beam"] = {
450299,
1289725,
},
["Città dei Fili"] = {
450301,
450309,
450320,
},
["Idromelificio Cinereo"] = {
450302,
450310,
450321,
},
["Ara-Kara"] = {
450303,
450311,
450322,
},
["Alba Infranta"] = {
450304,
450312,
450323,
463434,
463437,
463445,
},
["Macchina del Risveglio"] = {
450314,
},
["Boss Esterno + Rari"] = {
450326,
},
["Incursione (Normale)"] = {
450328,
},
["Incursione (Eroica)"] = {
450329,
},
["Trama Reale"] = {
450337,
450341,
},
["Lanciacandela"] = {
450344,
463577,
},
["[DNT] RP Chat Bubble on Merrix"] = {
450351,
},
["[DNT] End Conversation"] = {
450363,
450371,
471290,
471291,
},
["[DNT] RP Chat Bubble on Lufsela"] = {
450370,
},
["Non Guardarsi Indietro"] = {
450373,
451447,
},
["Tiri Estrapolati"] = {
450374,
},
["Precisione della Sentinella"] = {
450375,
},
["Rilascio e Ricarica"] = {
450376,
},
["Ostacolo"] = {
450378,
450845,
},
["Impulso Rinvigorente"] = {
450379,
451173,
},
["Occhi Chiusi"] = {
450381,
},
["Arsenale Sinfonico"] = {
450383,
451194,
},
["Wounded Militia Despawn Timer [DNT]"] = {
450396,
},
["+20 Pesca di Khaz Algar"] = {
450401,
},
["Vermevile Sussurrante"] = {
450402,
},
["[DND] Talk"] = {
450413,
},
["Ritardo Aura"] = {
450414,
},
["Kill Credit: Warding Shadelings [DNT]"] = {
450415,
},
["Ispirazione Ombrale"] = {
450418,
450419,
},
["[DNT] Puzzle Indicator Light Aura"] = {
450420,
450422,
450423,
},
["Sgocciolio Viscoso"] = {
450424,
450425,
450439,
},
["Padronanza del Chi"] = {
450426,
},
["Istinti Marziali"] = {
450427,
},
["Raffica di Saliva"] = {
450428,
450430,
},
["Collisione del Portatore di Candela"] = {
450429,
},
["Ascesa Finale"] = {
450435,
450436,
1292778,
1292779,
1292780,
1297075,
1297372,
1297380,
1298400,
},
["Percussive Maintanence [DNT]"] = {
450438,
},
["Spear Stalker Visual (Area Trigger)"] = {
450444,
},
["[DNT] Haywire Bot Knockback"] = {
450445,
},
["[DNT] Periodic Knockback Aura"] = {
450446,
},
["Pace e Prosperità"] = {
450448,
},
["Carapace Rigenerante"] = {
450449,
},
["Scatto Selvaggio"] = {
450450,
},
["Frantumazione Artigliata"] = {
450451,
455305,
},
["Ruggito Tettonico"] = {
450454,
450473,
},
["[DNT] Open Present"] = {
450455,
},
["[DNT] Present Selector"] = {
450456,
},
["[DNT] Present Visuals - Unopened"] = {
450465,
},
["Maglione Caldo di Grande Inverno"] = {
450467,
450525,
450649,
},
["Equipaggio Radiocomandato"] = {
450468,
450549,
450555,
450556,
450557,
450562,
450768,
},
["Set di Armi di Babbo Inverno"] = {
450470,
450679,
450771,
},
["Trenino Veloce"] = {
450471,
450782,
450803,
},
["Arsenale: Clava del Bocciolo Infernale"] = {
450472,
},
["Arsenale: Martello del Bocciolo Infernale"] = {
450474,
},
["Arsenale: Coltello del Bocciolo Infernale"] = {
450475,
},
["Arsenale: Bacchetta del Bocciolo Infernale"] = {
450476,
},
["Arsenale: Arma ad Asta del Bocciolo Infernale"] = {
450477,
},
["Arsenale: Scudo del Bocciolo Infernale"] = {
450478,
},
["Arsenale: Bastone del Bocciolo Infernale"] = {
450479,
},
["Arsenale: Arco del Bocciolo Infernale"] = {
450481,
},
["Arsenale: Lame da Guerra del Bocciolo Infernale"] = {
450482,
},
["Arsenale: Spada del Bocciolo Infernale"] = {
450484,
},
["Arsenale: Granspada del Bocciolo Infernale"] = {
450485,
},
["Arsenale: Ascia del Bocciolo Infernale"] = {
450486,
},
["Arsenale: Ramo del Bocciolo Infernale"] = {
450487,
},
["Beeeh!"] = {
450488,
450490,
},
["11.0 Delves - Order of Night - NPCs Interact - Ad on Aura - Raise Fist and Kneel (Hufton)"] = {
450489,
},
["Sollevamento Roccia"] = {
450491,
},
["Ruggito Orrendo"] = {
450492,
},
["Channel: LootHold [DNT]"] = {
450494,
},
["[DNT] Rock Jump Knockback"] = {
450498,
},
["Piè Sospinto"] = {
450503,
},
["Aspetto dell'Armonia"] = {
450508,
450521,
450526,
450531,
450567,
450711,
450763,
450769,
},
["Rabbia Turbinante"] = {
450513,
450515,
},
["Distanza del Vento"] = {
450514,
},
["Ragnatela del Pescatore"] = {
450519,
450524,
450537,
450540,
450544,
450676,
450682,
450685,
450691,
450693,
450725,
450727,
450733,
450735,
450736,
450737,
450745,
450758,
450773,
457881,
457887,
457921,
457922,
460661,
},
["Agilità Vincolante"] = {
450520,
},
["Realtà Artigliata"] = {
450530,
450543,
450582,
450822,
},
["[DNT] Push Quest"] = {
450533,
451134,
451135,
451136,
451138,
451139,
451140,
451141,
451142,
451143,
451144,
451145,
451146,
451147,
451148,
451149,
451150,
451151,
451152,
451153,
451154,
451155,
451156,
451157,
451158,
451159,
451161,
451162,
451163,
451164,
451165,
451166,
451167,
451168,
451170,
451171,
451172,
1246445,
},
["[DNT] Lure Credit"] = {
450539,
},
["Evocazione: Golem Controllati a Distanza"] = {
450542,
},
["Egida Avvolta da Ragnatele"] = {
450546,
},
["On Quest Accept - Freywold - on accept - Q2"] = {
450547,
},
["Passo di Giada"] = {
450552,
450553,
},
["Armonia dei Cieli"] = {
450558,
},
["Detonazione della Fiammella"] = {
450565,
452712,
452713,
},
["Richiamo Terrore della Tela"] = {
450568,
457949,
472002,
472158,
472159,
},
["Flusso del Chi"] = {
450569,
450571,
450572,
450574,
450581,
450584,
450586,
},
["Terrore della Tela"] = {
450573,
450575,
450578,
450592,
465878,
},
["Essenza dello Spirito"] = {
450595,
450596,
},
["Espulsione d'Escrementi"] = {
450605,
},
["Palla di Cano"] = {
450611,
452707,
452708,
},
["Assalti a Raffica"] = {
450615,
470670,
1309590,
1309591,
1309605,
1309621,
1309625,
},
["Assalto a Raffica"] = {
450617,
450620,
451250,
},
["Razzo Ciuf Ciuf"] = {
450621,
452718,
452719,
},
["Arte Agile"] = {
450622,
450627,
},
["Spettacolo Completato"] = {
450623,
},
["Determinazione Celestiale"] = {
450638,
},
["Toxified Veins"] = {
450660,
},
["Reazione Caustica"] = {
450661,
},
["Rune Dirompenti"] = {
450677,
450861,
450862,
450863,
},
["Barbigli Scheggiati"] = {
450681,
450710,
450712,
450714,
},
["Trasporto Secchio di Minerali"] = {
450683,
},
["Attack Duel [DNT]"] = {
450694,
},
["KCtP: Citizen Interviewed Tally [DNT]"] = {
450695,
},
["50 Versi di Resilienza"] = {
450696,
},
["50 Versi di Radiosità"] = {
450699,
},
["Resilienza Interiore"] = {
450706,
},
["Furia Concentrata"] = {
450707,
},
["Miccia Accesa"] = {
450716,
453207,
465559,
1218010,
},
["Protezione della Devozione"] = {
450719,
},
["Ira della Devozione"] = {
450721,
},
["Potenza Dinamitarda"] = {
450726,
458302,
},
["Effusione di Fulmini"] = {
450729,
},
["Roccia Ignea"] = {
450730,
450741,
450742,
450744,
},
["[DNT] Baelgrim's Fall Phase"] = {
450732,
},
["[DNT] Level 60 XP Amp"] = {
450740,
},
["Ululato Abissale"] = {
450756,
464930,
},
["[DNT] Kill Credit: Readying"] = {
450765,
},
["Dardo di Miele"] = {
450766,
},
["Biscotto del Survivalista"] = {
450770,
},
["Ricognizione"] = {
450772,
450839,
450841,
},
["Acqua Purificata del Survivalista"] = {
450774,
},
["Sistema delle Scorribande - Tesoro Depredato"] = {
450776,
},
["[DNT] Haimaz Dismount Ladder"] = {
450778,
},
["Getto Turbinante"] = {
450779,
450785,
450788,
450797,
450799,
},
["Cheer [DNT]"] = {
450780,
},
["Spazzata di Badile"] = {
450781,
},
["Raffica di Velenbraci"] = {
450786,
},
["[DNT] Ore stack cast visuals"] = {
450787,
},
["Dardo d'Entropia"] = {
450790,
450792,
450795,
},
["Pozione di Cura del Survivalista"] = {
450794,
},
["Pozione di Mana del Survivalista"] = {
450802,
},
["Fiammalesta"] = {
450807,
},
["Carabina Razzo ad Aria Compressa"] = {
450809,
450815,
450816,
450829,
},
["Mina a Fiocina"] = {
450817,
},
["Pioggia di Luce di Candela"] = {
450823,
},
["Gettaombre Esploratore del Visir"] = {
450825,
},
["Collera del Fuoco"] = {
450831,
453385,
},
["Hold Broom [DNT]"] = {
450833,
459530,
},
["Cicatrice Cosmica"] = {
450834,
},
["Gettaombre Esploratore del Generale"] = {
450837,
},
["Combinazione Schegge"] = {
450842,
},
["Aspirazione Veltempesta"] = {
450843,
},
["Gettaombre Esploratore della Tessitrice"] = {
450844,
},
["[DNT] Robot Approach Convo"] = {
450868,
},
["[DNT] Robot Takeoff Convo"] = {
450869,
},
["Mossa Armonica"] = {
450870,
},
["11.0 Delves - Order of Night - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
450871,
},
["Spine Incessanti"] = {
450872,
450873,
450886,
450887,
450898,
},
["Anello con Sigillo della Prioria"] = {
450877,
},
["Attraversamento delle Ombre"] = {
450878,
450879,
},
["See Chest (DNT)"] = {
450880,
},
["Rassicurato dalla Luce"] = {
450882,
},
["Lancio del Cinerago"] = {
450885,
},
["[DNT] Trigger Convos"] = {
450888,
450894,
},
["Stratagemma Equilibrato"] = {
450889,
451508,
451514,
},
["Impatto Formaggio"] = {
450890,
},
["Lancio Formaggio"] = {
450891,
},
["Fiasca Infinita"] = {
450892,
},
["Lancio Veicolo Formaggio"] = {
450893,
},
["Incerato"] = {
450895,
},
["[DNT] Conversation Auras"] = {
450896,
},
["Richiamo dell'Alveare"] = {
450899,
},
["Stretta d'Alga"] = {
450906,
},
["Tornado di Sabbia"] = {
450907,
},
["[DNT] Flap Upward Hint"] = {
450911,
},
["Via della Rinascita"] = {
450912,
451084,
},
["Carapace Infuso di Sangue"] = {
450914,
},
["Odore Fresco"] = {
450918,
1217574,
},
["11.0 Delves - Nerubian - NPCs Interact - Ad on Aura - OmniCast and Cower (Hufton)"] = {
450919,
},
["Presa della Montagna"] = {
450924,
450929,
451696,
},
["Sangue Esplosivo"] = {
450927,
},
["Spore Proc (DNT)"] = {
450932,
},
["Maledizione del Martire"] = {
450933,
},
["Tributo della Persecuzione"] = {
450939,
},
["Carica di Braci"] = {
450941,
450946,
450948,
450955,
},
["Terreno Bruciato dalle Braci"] = {
450957,
},
["Riserva di Pessimus"] = {
450959,
},
["[DNT] Drop 1 ore"] = {
450963,
},
["Via dei Mille Assalti"] = {
450965,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Player Detected - OUTSIDE POI 2. PING BACK TO VEHICLE"] = {
450966,
},
["11.0 Z2 - Max Level - CH3 - Q2 - OUTSIDE POI - Goblin Detect Kick"] = {
450967,
},
["Auto Sportiva Radiocomandata"] = {
450968,
450971,
450975,
450977,
451012,
},
["Smash Crate [DNT]"] = {
450972,
},
["Candela Sputascintille"] = {
450974,
450995,
},
["Old God Aura to Boss"] = {
450976,
},
["Orgoglio di Pandaria"] = {
450979,
},
["Frantumazione Esistenza"] = {
450980,
451016,
451080,
},
["Forte Impatto"] = {
450982,
451037,
451039,
},
["Proteggere e Servire"] = {
450984,
},
["Comando dalla Prima Linea"] = {
450985,
451058,
472743,
},
["Contro Ogni Probabilità"] = {
450986,
451061,
},
["Occhio da Veterano"] = {
450987,
},
["Addestramento Efficiente"] = {
450989,
},
["Precisione Marziale"] = {
450990,
},
["Addestramento Predittivo"] = {
450992,
451230,
},
["Veglia Vigile"] = {
450993,
451233,
},
["Saggezza del Muro"] = {
450994,
451242,
452684,
452685,
452688,
1250493,
1250495,
1250530,
1250961,
1272821,
},
["Scintilla dei Presagi Spaccata"] = {
450997,
},
["Raggio Spezzavolontà"] = {
450998,
451001,
451004,
451005,
451010,
},
["Blazing Oil Summon [DNT]"] = {
450999,
},
["Cucina con gli Sfregiacciaio"] = {
451000,
451187,
452293,
},
["Olio Fiammeggiante"] = {
451002,
},
["[DNT] Player Mounts Shraubendre - 11"] = {
451007,
},
["Influenza dell'Oratore Opprimente"] = {
451011,
},
["Chiarezza d'Intenti"] = {
451017,
451181,
},
["Carica di Raffica"] = {
451021,
1237196,
1262605,
},
["[DNT] Kill Credit  - To Bridge Earth and Sky"] = {
451022,
},
["Forza Travolgente"] = {
451024,
452225,
452333,
},
["[DNT] WQ Summon Skardyn T0"] = {
451025,
},
["[DNT] Ping Haimaz"] = {
451028,
},
["Mantra della Tenacia"] = {
451029,
},
["Mantra della Purezza"] = {
451036,
451253,
451452,
},
["Anima Arcana"] = {
451038,
453413,
1223522,
},
["Vigore della Tigre"] = {
451041,
},
["Ruggito dai Cieli"] = {
451043,
452701,
},
["Dardo di Poltiglia di Miele"] = {
451044,
},
["[DNT] Ore Timer Visual"] = {
451045,
},
["Regalo del Donare"] = {
451046,
451051,
451054,
451056,
},
["Risucchio di Salute"] = {
451047,
465568,
},
["[DNT] Dropped Ore Picked Up"] = {
451048,
},
["Veicolo Lancio Acqua"] = {
451053,
},
["Is Moving (DNT)"] = {
451059,
},
["Moving Check (DNT)"] = {
451062,
},
["Amici di Miele"] = {
451064,
451065,
},
["<DNT> Push Loot"] = {
451066,
451068,
463137,
463139,
463159,
463160,
},
["Martellaccio dei Sureki"] = {
451069,
451072,
451422,
451908,
},
["Incursione (RI)"] = {
451081,
},
["Ragnatele Entropiche"] = {
451086,
},
["Delve Callout (DNT)"] = {
451087,
451088,
},
["Piazzamento Bomba degli Arathi"] = {
451091,
},
["Detonazione Bomba degli Arathi"] = {
451094,
},
["Guscio di Seta"] = {
451097,
},
["Nova Tracciante"] = {
451098,
},
["Fili Aggroviglianti"] = {
451099,
451100,
},
["Bozzolo Esplosivo"] = {
451104,
451107,
},
["Rabbia dello Stratega"] = {
451112,
},
["Ombra Coagulata"] = {
451114,
471662,
},
["Occhi di Immol'thar"] = {
451127,
},
["Scarto dei Deboli"] = {
451130,
451131,
451702,
},
["Sovraccarico Manutenzione"] = {
451169,
},
["Inciampo"] = {
451174,
},
["[DNT] Shadowvein Point Inn Area"] = {
451175,
},
["Contraccolpo Entropico"] = {
451176,
},
["Stabilità"] = {
451179,
},
["Frantumazione da 39,5 Tonnellate"] = {
451183,
451185,
451188,
451202,
451216,
451217,
451219,
451220,
},
["[DNT] Light Stumble Periodic"] = {
451189,
},
["Evocazione: Fuoco 1"] = {
451191,
},
["Fillio Marrone"] = {
451193,
},
["Sparizione Fuoco"] = {
451195,
},
["[DNT] Medium Stumble Periodic"] = {
451196,
},
["Nessun Fuoco"] = {
451197,
},
["[DNT] Heavy Stumble Periodic"] = {
451198,
},
["Apporto del Maestro delle Spie"] = {
451199,
},
["Vine Cosmetic [DNT]"] = {
451200,
},
["[DNT] No Stumble dummy"] = {
451201,
},
["Fly Desync [DNT]"] = {
451205,
451206,
},
["[DNT] Cosmetic - Web Beam Channel --> Left Hand"] = {
451208,
},
["[DNT] Cosmetic - Web Beam Channel --> Right Hand"] = {
451209,
},
["Condotto di Luce Stellare"] = {
451211,
},
["[DNT] Remove all stumbles"] = {
451212,
},
["Scatto del Vuoto"] = {
451218,
451221,
451222,
451252,
451295,
460051,
1229175,
1232619,
1232621,
1232622,
1232628,
1235308,
},
["Ombrofuoco Avvolgente"] = {
451224,
},
["reuse"] = {
451225,
},
["[DNT] Cosmetic - Web Beam Channel --> Special 1"] = {
451226,
},
["[DNT] Grant Kill Credit"] = {
451228,
457355,
458649,
460522,
460533,
460534,
460535,
},
["[DNT] Innkeeper Cosmetic - Web Beam - Special 1"] = {
451229,
},
["[DNT] Innkeeper Cosmetic - Web Beam - Right Hand"] = {
451231,
},
["[DNT] Innkeeper Cosmetic - Web Beam - Left Hand"] = {
451232,
},
["Delves - Check Object (DNT)"] = {
451236,
},
["Cosmetic - Holding Light Orb [DNT]"] = {
451237,
},
["Taglio d'Ombrofuoco"] = {
451241,
},
["Accrescimento Ombroso"] = {
451248,
},
["Pandemonio di Regali"] = {
451249,
451251,
451254,
451455,
451465,
451467,
451469,
451470,
451476,
451477,
451478,
451480,
451481,
451493,
451494,
451503,
451506,
451509,
451521,
452188,
},
["Catalyzing Toxin"] = {
451260,
451282,
},
["Stivale"] = {
451265,
},
["[DNT] Apply pickup trigger to dropped ore"] = {
451267,
},
["Holy Fire Flashbang - 1 [DNT]"] = {
451269,
},
["Effetti della Vampafiamma"] = {
451272,
451502,
},
["Tempesta di Spuntoni"] = {
451273,
451277,
451362,
},
["Tossina Concentrata"] = {
451278,
460804,
464640,
464736,
},
["Arma dei Sureki"] = {
451279,
451283,
452055,
452056,
},
["Carica Marcescente"] = {
451280,
451284,
451291,
},
["Poltiglia Marcescente"] = {
451285,
451287,
},
["Holy Fire Flashbang - 2 [DNT]"] = {
451286,
},
["Baluardo Nero"] = {
451288,
451305,
451310,
459186,
},
["Inerzia Stellare"] = {
451289,
},
["<DNT> Remembered"] = {
451290,
},
["<DNT> Name Override"] = {
451293,
1227201,
},
["Potenziamento dell'Impeto"] = {
451294,
451297,
451298,
},
["Venom Reaction"] = {
451296,
},
["Visibility Aura 1"] = {
451300,
},
["Visibility Aura 2"] = {
451301,
},
["Order of Night Invisible [DNT]"] = {
451307,
},
["Occhio della Regina"] = {
451309,
},
["Evocazione: Apparizione"] = {
451314,
451700,
451860,
451861,
451862,
451864,
451865,
},
["Kicked [DNT]"] = {
451316,
},
["Motore Fuso"] = {
451317,
},
["Knockdown Dust [DNT]"] = {
451318,
},
["Motore Erratico"] = {
451319,
461325,
},
["Reactive Toxin"] = {
451320,
},
["Stolen Loader (DNT)"] = {
451322,
},
["Teletrasporto: 5 m Dietro il Bersaglio"] = {
451323,
},
["Kick [DNT]"] = {
451325,
},
["Generic Timer [DNT]"] = {
451326,
},
["Sforzo Faticoso"] = {
451334,
},
["Conversione Cappello con Tentacoli"] = {
451336,
},
["Conversione Cappello da Pesca Pregiata"] = {
451337,
},
["Conversione Cappello da Bevute di Nat"] = {
451338,
},
["Conversione Stivali della Baia"] = {
451339,
},
["Conversione Cappello da Pesca Consumato"] = {
451340,
},
["Conversione Stivali da Pesca Estrema di Nat Pagle"] = {
451341,
},
["Conversione Cappello da Pesca Consunto"] = {
451342,
},
["Conversione Cappello di Nat"] = {
451343,
},
["Conversione Cappello da Pesca di Lunacupa"] = {
451344,
},
["Conversione Stivalacci di Lenza Art"] = {
451345,
},
["Conversione Stivaloni di Lenza Art"] = {
451346,
},
["Conversione Stivaletti di Lenza Art"] = {
451347,
},
["Conversione Grancalzari di Lenza Art"] = {
451348,
},
["Conversazione Acquedotto Ripristinata"] = {
451363,
},
["Tossina Diluita"] = {
451366,
451720,
451727,
453615,
},
["Conforto della Candela"] = {
451367,
451368,
},
["Oscurità Potenziante"] = {
451369,
1237251,
1237593,
1238182,
1246912,
1261165,
1281454,
},
["[DNT] Stability new application"] = {
451370,
},
["[DNT] Remove Stability"] = {
451371,
},
["Stabilizzazione!"] = {
451372,
451373,
451374,
451375,
},
["Equilibrio Perfetto!"] = {
451376,
},
["[DNT] Stabilize! Override"] = {
451377,
},
["Tattica Avventata"] = {
451379,
},
["[DNT] Big Stumble"] = {
451388,
},
["[DNT] Lose Stability (minor)"] = {
451390,
},
["Perforazione Mentale"] = {
451391,
451392,
451393,
451394,
},
["[DNT] Lose Stability (medium)"] = {
451399,
},
["[DNT] Lose Stability (major)"] = {
451400,
},
["[DNT] WQ Summon Skardyn T2"] = {
451401,
},
["Invasive Sporecap (DNT)"] = {
451404,
},
["Blocker Aura 3 [DNT]"] = {
451416,
},
["Behemoth Oscuro"] = {
451417,
},
["Manuale di Strategia Autografato"] = {
451418,
},
["Solo una Borsa di Cera"] = {
451419,
},
["Radiating Gloom"] = {
451420,
451450,
},
["Raffica di Ragnatele"] = {
451423,
451426,
451427,
451428,
451429,
},
["Lavoro Riuscito"] = {
451424,
},
["11.0 Delves - Fungarian - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
451431,
},
["Maestosità della Fenice"] = {
451440,
453329,
},
["[DNT] Depositing Aura"] = {
451444,
},
["Tenebre Radianti"] = {
451445,
451459,
451460,
},
["[DNT] Ore Deposited"] = {
451446,
},
["[DNT] Ore Deposit Visual"] = {
451449,
},
["Mistura Marziale"] = {
451454,
451457,
},
["Turbingurgle!"] = {
451461,
451464,
},
["Elementi Ordinati"] = {
451462,
451463,
451754,
},
["Difensiva Passiva Generica - Stoffa"] = {
451472,
456228,
},
["Rigenerazione Viscosa"] = {
451473,
},
["Spurglelurgle!"] = {
451474,
451475,
},
["Beetle Breach [DNT]"] = {
451482,
451537,
},
["Breccia nella Galleria"] = {
451483,
},
["Intensità del Combattente"] = {
451485,
},
["Sferzacieli Sureki"] = {
451486,
},
["Sferzacieli Riaddestrato"] = {
451487,
},
["[PH] NerubianWarbeastMount (Orange)"] = {
451488,
},
["Siesbarg"] = {
451489,
},
["Sferzacieli Asceso"] = {
451491,
},
["Impulso Coraggioso"] = {
451495,
},
["Contusione Nulla"] = {
451496,
451532,
451533,
451543,
},
["Emersione..."] = {
451497,
},
["Rubalgurgle!"] = {
451501,
},
["Assalti in Sequenza"] = {
451515,
},
["Colto sul Fatto"] = {
451516,
451517,
451519,
},
["[DNT] REMOVE Carrying Ore"] = {
451518,
},
["[DNT] Leper Gnome Setup"] = {
451520,
},
["Turbine Rotante"] = {
451524,
},
["Conoscenza del Tempio in Rovina"] = {
451529,
451859,
},
["Acciaio Crescente"] = {
451530,
451531,
},
["[DNT] Ride Floating Vehicle"] = {
451535,
},
["Bolla Vivace"] = {
451538,
},
["Evocazione: Cornoroccia Zoccololesto Elusivo"] = {
451541,
},
["Evocazione: Trivellatore di Caverne Elusivo"] = {
451542,
},
["Evocazione: Scavaterra Kaheti Elusivo"] = {
451547,
},
["Evocazione: Corvo della Bufera Elusivo"] = {
451548,
},
["Evocazione: Saltatore Kaheti Elusivo"] = {
451549,
},
["Evocazione: Ape di Cenere Infuocata Elusiva"] = {
451550,
},
["Evocazione: Strisciafondo Kaheti Elusivo"] = {
451551,
},
["Evocazione: Cornoroccia Elusivo"] = {
451552,
},
["Evocazione: Verme Sondatempesta Elusivo"] = {
451553,
},
["Evocazione: Krolusk Elusivo"] = {
451554,
},
["Evocazione: Lupo della Tempesta Elusivo"] = {
451555,
},
["Evocazione: Guardingo Elusivo"] = {
451556,
},
["Evocazione: Scavapietra Kaheti Elusivo"] = {
451557,
},
["Evocazione: Corvo della Tempesta Elusivo"] = {
451558,
},
["Evocazione: Trivellatore Chelacciaio Elusivo"] = {
451559,
},
["Evocazione: Krolusk Zannaguzza Elusivo"] = {
451560,
},
["Evocazione: Lupo del Maelstrom Elusivo"] = {
451561,
},
["Evocazione: Ape di Cenere Elusiva"] = {
451562,
},
["Loot Enabler [DNT]"] = {
451563,
},
["Globo di Ragnatela"] = {
451567,
},
["Resistenza Rifrangente"] = {
451568,
},
["Veltempesta Protettivo"] = {
451570,
},
["Giada Insolitamente Concentrata"] = {
451573,
},
["Ferita in Battaglia"] = {
451575,
},
["[DNT] Aggro Pull"] = {
451578,
},
["Lancio Sali Scintillanti"] = {
451586,
},
["Hold Book [DNT]"] = {
451587,
1250404,
1253167,
1258328,
1258412,
},
["Surveying [DNT]"] = {
451588,
},
["Raggio d'Espulsione"] = {
451593,
451594,
451596,
451599,
451600,
451601,
452208,
464947,
468326,
471445,
471450,
},
["Cosmetic - Smoke / Spark - Base Attachment"] = {
451603,
},
["Passi Fluenti"] = {
451608,
},
["Bersaglio Bomba di Fuoco"] = {
451611,
},
["Fiamma del Crepuscolo"] = {
451612,
451613,
451617,
},
["Brace Crepuscolare"] = {
451614,
451615,
451616,
},
["[DNT] Ausgazur Covered in Wax"] = {
451697,
},
["Energizzazione E.D.N.A."] = {
451705,
},
["Camuffamento da Mascotte"] = {
451707,
451708,
},
["[DNT] Set Visual"] = {
451731,
},
["Evocazione: Lupo del Maelstrom Pellegrama Elusivo"] = {
451733,
},
["Membrana Appiccicosa"] = {
451734,
451736,
},
["Interruzione Riuscita"] = {
451735,
},
["[DNT] Fog Effect"] = {
451737,
},
["[DNT] Void area hazard visual"] = {
451739,
},
["Distintivo di Volo del Cavalcatempesta"] = {
451742,
451748,
451750,
},
["Insegna dei Terrigeni"] = {
451744,
451745,
451746,
451747,
451749,
},
["Ping Pet Feeder [DNT]"] = {
451756,
},
["Scavacrateri"] = {
451757,
},
["Ingegno Esplosivo"] = {
451760,
},
["Food Toss [DNT]"] = {
451762,
},
["Fiamma Radiosa"] = {
451763,
451764,
1254658,
1254659,
1254660,
1254661,
1254662,
1254663,
},
["[DNT]Blue Dragon Teleport In Cosmetic"] = {
451765,
},
["Scanner Teleport [DNT]"] = {
451768,
451942,
451992,
},
["[DNT] Reset Gnomes"] = {
451772,
},
["Lancio Ingranaggio"] = {
451778,
},
["Shadowvein Power Substation INVESTIGATION Credit [DNT]"] = {
451780,
},
["Orrore Infinito"] = {
451782,
451790,
451791,
451794,
451795,
451796,
451801,
},
["Rituale Fioco"] = {
451783,
451784,
451785,
451788,
451789,
},
["Distruzione Macerie"] = {
451786,
},
["[DNT]Braunpyke Res Cosmetic"] = {
451787,
},
["Conversione Cappello di Stoffabrada"] = {
451797,
},
["Conversione Cappello di Stoffabrada da Maestro"] = {
451798,
},
["Condotti Abissali"] = {
451802,
},
["Verde Arsenico"] = {
451804,
451813,
},
["Esplosione del Bubbone"] = {
451814,
451815,
},
["[DNT] hazard stop ping"] = {
451819,
},
["Tempesta Appiccicosa"] = {
451820,
451834,
451841,
},
["Applicazione Potenziamento d'Armatura Tempestoso"] = {
451821,
451824,
451825,
},
["Contusione Polverizzante"] = {
451822,
},
["Doppia Minaccia"] = {
451823,
451835,
451839,
},
["Applicazione Potenziamento d'Armatura del Difensore"] = {
451826,
451827,
451828,
},
["Applicazione Potenziamento d'Armatura a Doppio Strato"] = {
451829,
451830,
451831,
},
["Evoluzione Cataclismica"] = {
451832,
452488,
},
["Chiave dello Scrigno Ripristinata"] = {
451838,
453185,
1219467,
1239571,
1254739,
1269905,
1269906,
1280013,
},
["Divoramento Materia"] = {
451840,
451847,
},
["Razzi da Tetto"] = {
451842,
451852,
},
["Missione nella Gola Cavafonda"] = {
451844,
},
["Alacrità Aberrante"] = {
451845,
},
["Chiave delle Scorribande Rara dell'Adunanza delle Profondità Acquistata"] = {
451846,
},
["Viola Regale"] = {
451850,
451851,
},
["Rosso Carminio"] = {
451853,
451863,
},
["[DNT]Holy Cosmetic Missiles"] = {
451855,
451858,
},
["[DNT] Aemyra Gossip Script"] = {
451857,
},
["Ombre Aberranti"] = {
451866,
},
["[DNT] Wagon Event Wave 1"] = {
451867,
451870,
},
["Tremore di Massa"] = {
451871,
},
["Combustione Spontanea"] = {
451875,
},
["Guida del Crostaceo"] = {
451876,
},
["Fulmine Blu"] = {
451877,
451885,
},
["Amica Acqua"] = {
451878,
},
["[DNT] Wagon Event Active"] = {
451879,
},
["Assemblamento Robot"] = {
451883,
451890,
},
["Giallo Ocra"] = {
451889,
451891,
},
["Globo di Tessitetro"] = {
451893,
451913,
451936,
452041,
452045,
},
["Potenziamento Aberrante"] = {
451895,
},
["[DNT]Grand Gluttony Energy"] = {
451899,
},
["Dardo Scintilla"] = {
451900,
},
["Surekian Gavel (ground visual)"] = {
451907,
},
["Protezione di Cera"] = {
451924,
},
["Grazia di Beledar"] = {
451929,
451930,
451931,
},
["Impeto di Azerite III"] = {
451934,
},
["Cronache di Pesca - Apprendimento - Leucisco Procrastinatore"] = {
451935,
},
["Vento Ombrale"] = {
451939,
456539,
},
["[DNT] Wagon Event Credit"] = {
451941,
},
["Rapidità di Giada"] = {
451943,
},
["Cronache di Pesca - Apprendimento - Persico Cruento"] = {
451944,
},
["Cronache di Pesca - Apprendimento - Storione Cristallino"] = {
451945,
},
["Cronache di Pesca - Apprendimento - Rodeo di Bismuto"] = {
451946,
},
["Cronache di Pesca - Apprendimento - Luccio di Dorn"] = {
451947,
},
["Cronache di Pesca - Apprendimento - Spigola di Fiume Quieta"] = {
451948,
},
["Cronache di Pesca - Apprendimento - Pesce Martello di Arathor"] = {
451949,
},
["Cronache di Pesca - Apprendimento - Squalo dei Bassifondi di Azj-Kahet"] = {
451950,
},
["Cronache di Pesca - Apprendimento - Trota Branchiadoro"] = {
451951,
},
["Cronache di Pesca - Apprendimento - Sanguinerola Sgranocchiatrice"] = {
451952,
},
["Cronache di Pesca - Apprendimento - Ombropesce Pallido"] = {
451953,
},
["Cronache di Pesca - Apprendimento - Pseudocromide Regale"] = {
451954,
},
["Cronache di Pesca - Apprendimento - Grandocchio Ruggente"] = {
451955,
},
["Cronache di Pesca - Apprendimento - Pesce Arcobaleno Speculare"] = {
451956,
},
["Cronache di Pesca - Apprendimento - Lucerna Sussurrante"] = {
451957,
},
["Cronache di Pesca - Apprendimento - Pescecane Sanguinario"] = {
451958,
451967,
},
["Cronache di Pesca - Apprendimento - Corvo di Mare Spinoso"] = {
451959,
},
["Cronache di Pesca - Apprendimento - Pesce Lanterna della Regina"] = {
451960,
},
["Cronache di Pesca - Apprendimento - Pesce Ghoul Maledetto"] = {
451961,
},
["Cronache di Pesca - Apprendimento - Kah, Re degli Abissi"] = {
451962,
},
["Cronache di Pesca - Apprendimento - Annotazione"] = {
451969,
},
["Pugno Lavico"] = {
451971,
455136,
},
["Annullamento Viscere Massicce"] = {
451973,
},
["Evocazione: Mostri Kobyss"] = {
451979,
},
["Spina Robusta di Kreeg"] = {
451981,
},
["Consumo Alcolico"] = {
451982,
1304391,
},
["Devastatore d'Allenamento"] = {
451985,
451987,
451988,
},
["[DNT] Courier Hazard Knockdown"] = {
451986,
},
["[DNT] Apply knockdown area trigger"] = {
451990,
},
["Random Mount - Periodic [DNT]"] = {
451995,
},
["Forgiatura dell'Ascia"] = {
451996,
452017,
},
["Inondazione Viscosa"] = {
451997,
},
["[DNT] Ride River Raft"] = {
451998,
},
["Frammento di Luce"] = {
451999,
452001,
453956,
454051,
454299,
1248740,
},
["[DNT] Summon River Raft"] = {
452000,
},
["Incoraggiamento!"] = {
452002,
},
["Azzeramento Enigma del Condotto"] = {
452006,
},
["Nastro"] = {
452010,
},
["[DNT] Shadowy Effect"] = {
452011,
},
["Incoraggiato di Recente"] = {
452015,
},
["[DNT] Push Kobyss Loot"] = {
452020,
},
["Arcane Phoenix - Dissolve Spell - In"] = {
452021,
},
["Play Failure Sound - Sad or Annoyed"] = {
452022,
},
["Fiamme Opprimenti"] = {
452023,
452024,
},
["Play Success Sound - Happy"] = {
452026,
},
["Set: Vessillo del Terrigeno di Rame"] = {
452029,
},
["Agguato della Tempesta"] = {
452031,
452033,
452035,
452044,
},
["[DNT]Large Egg Collision"] = {
452038,
452856,
},
["Raccolta Interiora"] = {
452040,
},
["Arcane Phoenix - Dissolve Spell - State Out"] = {
452042,
},
["Aura Periodic Talk>Talk (STRINGID target) [DNT] Longer Delay"] = {
452046,
},
["[DNT] Conversation Ping - Longer Delay"] = {
452047,
},
["[DNT] Bungee Jump 01"] = {
452051,
},
["[DNT] Bungee Jump 02"] = {
452052,
},
["[DNT] Bungee Jump"] = {
452053,
},
["Coagulo Viscoso"] = {
452054,
},
["[DNT] Raft Motor Cosmetic"] = {
452074,
},
["Decapitatore dei Sureki"] = {
452084,
452085,
452090,
452167,
},
["[DNT]Twilight Drake RP"] = {
452087,
},
["Riavvio di Zeta-Zeta della Stazione Energetica"] = {
452088,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Station Conversation 2"] = {
452089,
},
["Manipolazione Viscosa"] = {
452091,
},
["[DNT] Lisky is with Player"] = {
452092,
},
["[DNT] Cancel Lisky is with player aura"] = {
452093,
},
["[DNT] Drake Trap Area Trigger"] = {
452095,
},
["[DNT] Jump In Place"] = {
452097,
452102,
},
["Oscurità Coagulata"] = {
452099,
},
["Steam Summon [DNT]"] = {
452106,
452110,
},
["Indicatore Viaggi nel Tempo di Classic"] = {
452107,
454925,
472070,
},
["In Sincronia"] = {
452108,
},
["Difeso"] = {
452111,
},
["Ricordo di Se Stessi"] = {
452114,
},
["Zanna Tetra"] = {
452118,
},
["[DNT] \"Special Assignment: A Pound of Cure\" - Stalactite Rockets 03 - Stalactite Falls"] = {
452120,
},
["Animazione Ombre"] = {
452121,
452127,
452144,
452145,
},
["Selezione Casuale Anguilla d'Élite"] = {
452122,
},
["[DNT] Trigger Conversation"] = {
452123,
},
["Selezione Casuale Poltiglia d'Élite"] = {
452124,
},
["Selezione Casuale Granchio d'Élite"] = {
452125,
},
["[DNT]I'm Listening"] = {
452126,
},
["[DNT]Get outta here!"] = {
452129,
},
["Selezione Casuale Makrura d'Élite"] = {
452131,
},
["Selezione Casuale Salamantera d'Élite"] = {
452132,
},
["[DNT] Carrying Gear Aura"] = {
452138,
},
["Calcione!"] = {
452142,
},
["Lapide Nerubiana"] = {
452143,
},
["[DNT]Stop Yapping"] = {
452147,
},
["Diretto Rigoroso"] = {
452151,
},
["È Stato Fin Troppo Facile!"] = {
452152,
},
["Scudo di Luce di Candela"] = {
452153,
},
["Forcone Furente"] = {
452158,
},
["Ragnatela Curativa"] = {
452162,
},
["Surekian Decapitator (ground visual)"] = {
452163,
},
["Canto della Seta"] = {
452171,
},
["Latte di Mieldifuoco Infuso"] = {
452172,
452182,
452202,
},
["[DNT] Placeholder Derby Aura"] = {
452175,
},
["Carica Fervente"] = {
452177,
452178,
},
["10.2.7 - Troll - Heritage - Northern Stranglethorn - Ward of Laze (ZCS)"] = {
452179,
},
["[DNT] Bubble Illusion"] = {
452180,
452181,
},
["Ingegno degli Anni"] = {
452183,
},
["Protocollo d'Espulsione"] = {
452186,
},
["Vista di Faglia"] = {
452187,
},
["Borsa di Funghi Arrabbiati"] = {
452191,
452197,
452199,
452200,
},
["Bevifaglia"] = {
452196,
453758,
},
["Eureka"] = {
452198,
},
["[DNT]Black Blood Nozzle On"] = {
452211,
},
["Dragonflight Selezionata"] = {
452212,
452213,
},
["Scansione Anomala"] = {
452214,
},
["[DNT] Player Can See Ausgazur's Gems - Aura"] = {
452216,
},
["[DNT] AFK Aura - Checking"] = {
452217,
},
["Tuony"] = {
452223,
},
["Cosmetic - Reading Book - All Races [DNT]"] = {
452224,
454034,
},
["Fionda-Ragno"] = {
452227,
},
["Ragnitudine"] = {
452229,
},
["[DNT]Medium Egg Collision"] = {
452234,
452853,
},
["Strillo del Cercaprede"] = {
452235,
},
["[DNT] Spawn Fog Ambusher"] = {
452236,
},
["Caglio di Sangue"] = {
452237,
452239,
452245,
452299,
452313,
},
["[DNT] REMOVE courier auras"] = {
452238,
},
["[DNT] Spooked Cow -  Ping Spell"] = {
452240,
},
["[DNT] Roaming Mongrel -  Ping Spell"] = {
452241,
456316,
},
["Build Stall [DNT]"] = {
452246,
460232,
},
["Avvicinamento RP"] = {
452249,
},
["Fiala di Sangue Nero"] = {
452261,
452262,
452263,
},
["Nutrimento/Taglio Creatura"] = {
452264,
453001,
453004,
},
["Cancel all Auras [DNT]"] = {
452265,
},
["Grado ??"] = {
452267,
1260977,
},
["[DNT]Personal Tabard Kill Credit Spell"] = {
452268,
},
["Rosa delle Profondità del Boschetto"] = {
452269,
},
["Artista Trasformista"] = {
452271,
},
["11.0 Delves - Kobyss - NPCs Interact - Ad on Aura - Talk and Talk"] = {
452273,
},
["Visioni Aberranti"] = {
452279,
},
["[DNT] Theater Area Trigger"] = {
452281,
},
["Titan Containment [DNT]"] = {
452282,
},
["[DNT] Sit + Eat Meat"] = {
452283,
1294730,
},
["Trasferimento del Locus"] = {
452286,
452292,
},
["Filo del Signore"] = {
452288,
},
["Schiavitù della Terra"] = {
452294,
},
["[DNT] Z'kaxt Area Trigger"] = {
452295,
},
["[DNT] Tox Area Trigger"] = {
452296,
},
["[DNT] Van'atka Area Trigger"] = {
452297,
},
["[DNT] Kahtex Area Trigger"] = {
452298,
},
["Abbinamenti Cavalcature"] = {
452302,
},
["Cosmetic - Sleep Zzz - Break on Combat"] = {
452303,
},
["Retaggio dei Terrigeni"] = {
452304,
},
["Lavoro di Lama Benedetto"] = {
452306,
452308,
452309,
},
["Segno del Passato"] = {
452307,
},
["Espulsione Infetta"] = {
452314,
452317,
452320,
},
["[DNT] Dummy Aura - Ribbon obtained"] = {
452322,
},
["Assistenza alla Cavalcatura"] = {
452324,
452327,
},
["[DNT] Flap"] = {
452329,
},
["Pioggia di Dardi"] = {
452334,
},
["Filo degli Ascesi"] = {
452337,
},
["[DNT] Kobyss Pause Animation"] = {
452338,
},
["[DNT] Arathi Pause Animation"] = {
452342,
},
["[DNT] Eyes Aura"] = {
452344,
},
["[DNT] Earthen Pause Animation"] = {
452345,
},
["Eyes Aura [DNT]"] = {
452346,
},
["Sotto Osservazione..."] = {
452347,
},
["[DNT] Nerubian Pause Animation"] = {
452348,
},
["Orrore Aberrante"] = {
452350,
},
["[DNT] Human Pause Animation"] = {
452352,
},
["[DNT] Goblin Pause Animation"] = {
452353,
},
["[DNT] Orc Pause Animation"] = {
452354,
},
["[DNT] Player Control - Aura - Disable Health Regen"] = {
452355,
},
["[DNT] Draenei Pause Animation"] = {
452357,
},
["[DNT]Flag Personal Tabard Tracking Quest"] = {
452358,
},
["Filo della Regina"] = {
452360,
},
["Filo del Frammentato"] = {
452361,
452365,
452366,
452800,
452801,
452804,
},
["Evocazione: Artiglio Selvaggio"] = {
452362,
},
["[DNT] DEPRECATED"] = {
452364,
},
["Filo del Saggio"] = {
452367,
},
["Not Attacking Aura [DNT]"] = {
452373,
},
["Assalto Teso"] = {
452378,
},
["Ascia del Difensore della Tempesta"] = {
452381,
},
["[DNT]Void Rock smoke"] = {
452383,
},
["Combinazione Schegge di Carburante"] = {
452385,
},
["Stomp Beetles - Damage Spell [DNT]"] = {
452386,
},
["Cavaliere dell'Apocalisse - Incantesimo Dissoluzione - Dentro - Gelo"] = {
452387,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry Special Egg"] = {
452388,
},
["Cavaliere dell'Apocalisse - Incantesimo Dissoluzione - Fuori - GELO"] = {
452390,
},
["Cavaliere dell'Apocalisse - Incantesimo Dissoluzione - Dentro - SANGUE"] = {
452391,
},
["Cavaliere dell'Apocalisse - Incantesimo Dissoluzione - Fuori - SANGUE"] = {
452393,
},
["Cavaliere dell'Apocalisse - Incantesimo Dissoluzione - Dentro - DECADIMENTO"] = {
452394,
},
["[DNT] Wagon Event Wave 2"] = {
452396,
452397,
},
["[DNT] Wagon Event Wave 3"] = {
452398,
452399,
},
["[DNT] Create Gales"] = {
452400,
},
["Ondata di Spossatezza"] = {
452403,
453263,
},
["In Cerca di Rabbia"] = {
452404,
},
["Odio Concentrato"] = {
452405,
},
["Fiamme di Dolore"] = {
452406,
453286,
},
["Lacerazione d'Anima Migliorata"] = {
452407,
},
["Trasformazione Violenta"] = {
452409,
},
["Tormento Persistente"] = {
452410,
453314,
},
["Furia Senza Limiti"] = {
452411,
},
["Studente della Sofferenza"] = {
452412,
453236,
453239,
},
["Mostro Nascente"] = {
452414,
452550,
},
["Intensità Demoniaca"] = {
452415,
},
["Esplosione dello Scorpione"] = {
452417,
},
["[DNT] Dynamite Summon"] = {
452420,
},
["Esplosivi dei Terrigeni"] = {
452421,
},
["Appunti di Studio"] = {
452422,
},
["[DNT] Activate Console"] = {
452426,
},
["[DNT] Deactivate Console"] = {
452427,
},
["11.0 Delves - Kobyss - NPCs Interact - Ad on Aura - Roar and Cower (Hufton)"] = {
452431,
},
["Casse delle Tessispie"] = {
452446,
},
["Tesoro: Casse delle Tessispie"] = {
452447,
},
["Evocazione Rapida"] = {
452450,
},
["Cavaliere dell'Apocalisse - Incantesimo Dissoluzione - Fuori - DECADIMENTO"] = {
452453,
},
["Cavaliere dell'Apocalisse - Incantesimo Dissoluzione - Dentro - EMPIETÀ"] = {
452455,
},
["Piazzamento Insetto"] = {
452465,
452510,
},
["Cavaliere dell'Apocalisse - Incantesimo Dissoluzione - Fuori - EMPIETÀ"] = {
452467,
},
["Terra Rigenerante"] = {
452468,
},
["Guarigione delle Fratture"] = {
452469,
},
["Cestino di Fiori Draconici"] = {
452473,
},
["[DNT] Ward Stone Aura 01"] = {
452477,
},
["[DNT] Ward Stone Aura 02"] = {
452478,
},
["[DNT] Ward Stone Aura 03"] = {
452479,
},
["Bocciolo di Rubino"] = {
452480,
},
["Giglio Azzurro"] = {
452481,
},
["Bocciolo Verdastro"] = {
452482,
},
["Iris d'Ossidiana"] = {
452483,
},
["Margherita Toccata dal Tempo"] = {
452484,
},
["Vildesolazione"] = {
452486,
},
["Fuoco Logorante"] = {
452487,
456640,
},
["Sigillo della Rovina"] = {
452490,
462030,
469991,
},
["Lotta tra le Fiamme"] = {
452494,
},
["Sguardo Abissale"] = {
452497,
},
["[DNT] Caught That Kills You"] = {
452500,
},
["Catturato e Ucciso"] = {
452501,
},
["Fervore Oscuro"] = {
452502,
},
["Assegnamento Interfaccia"] = {
452504,
464242,
464243,
464244,
464245,
464246,
464247,
},
["Pacco della Tessitrice"] = {
452505,
},
["Cassa da Guerra del Generale"] = {
452507,
},
["Memoriali dell'Eroe"] = {
452508,
},
["Taglie e Memoriali"] = {
452509,
},
["[DNT] Shalewing"] = {
452512,
},
["Ira Terrestre"] = {
452514,
452518,
452890,
},
["[DNT] Greench Died"] = {
452517,
},
["Astuzia dell'Inventore"] = {
452519,
},
["Evocazione: Colosso Litogeno"] = {
452520,
},
["Evocazione: Esecutrice della Regina"] = {
452521,
},
["Scrigni del Visir"] = {
452522,
},
["Scambio Diplomatico"] = {
452523,
},
["Disgregazione e Scavo"] = {
452525,
},
["Cocooned - TESTING [DNT]"] = {
452527,
},
["Evocazione: T3 Antico"] = {
452531,
},
["Dispetto Magico"] = {
452533,
1236603,
},
["Evocazione: Guardiano Antico"] = {
452534,
},
["Sfera Eterea"] = {
452535,
452547,
452554,
},
["Mano del Destino"] = {
452536,
},
["Moneta Vincolafato (Croce)"] = {
452538,
452917,
},
["Moneta Vincolafato"] = {
452542,
452544,
452555,
452557,
452558,
452559,
452740,
452741,
452742,
453010,
453012,
453014,
453016,
},
["[DNT]Dead Red Dragon"] = {
452549,
},
["Timer Bandiera"] = {
452551,
},
["Evocazione: Anima Corrotta"] = {
452553,
},
["Evocazione: Sentinella Oscura"] = {
452564,
},
["Intelletto Terribile"] = {
452565,
},
["Rifiuto di Vomito"] = {
452567,
},
["Eligibility Aura [DNT]"] = {
452569,
1312040,
},
["Update Phase Shift Zone Aura"] = {
452571,
},
["Start Event for Linked Quests [DNT]"] = {
452572,
454457,
467495,
468217,
469157,
474458,
1213953,
1216899,
1219106,
1269177,
1269344,
1270106,
},
["[DNT]Grim Batol Elementalist RP Channel"] = {
452577,
},
["Lumberjack Freed [DNT]"] = {
452579,
},
["[DNT]Rain of Fire RP"] = {
452580,
452581,
},
["[DNT] grant item: mangled taro"] = {
452582,
},
["Raccolta del Taro"] = {
452585,
452587,
},
["[DNT] grant item: pristine taro"] = {
452586,
},
["[DNT]Lava Burst"] = {
452588,
452589,
452628,
452629,
452630,
452631,
},
["Grant Kill Credit + item: garlic collected [DNT]"] = {
452590,
},
["Rocchetto di Filo Eterno"] = {
452591,
457985,
457989,
457992,
457994,
457995,
457996,
},
["[DNT]Lava Hand Visual"] = {
452627,
},
["Grant Kill Credit: Sous progress [DNT]"] = {
452632,
},
["Pelatura dell'Aglio"] = {
452633,
},
["Taglio del Taro"] = {
452634,
},
["Sminuzzatura delle Erbe"] = {
452635,
},
["Taglio della Bietola"] = {
452636,
},
["Domanda: Caverna?"] = {
452637,
},
["Domanda: Ricetta?"] = {
452638,
},
["Domanda: Verdure?"] = {
452639,
},
["[DNT] Sous override"] = {
452640,
},
["Grant Kill Credit: Question asked [any] [DNT]"] = {
452641,
},
["Ippogrifo Piumaribelle"] = {
452643,
},
["Area Trigger visual (Circle + Arrow) [DNT]"] = {
452644,
},
["Orso da Caccia Amani"] = {
452645,
},
["[DNT] \"Here's the Plan\" - Listen to Faerin - Gossip Controller Aura"] = {
452646,
},
["Evocazione: Proiettore di Possibilità Professionale Portatile"] = {
452647,
},
["KC: Helped Small - House [DNT]"] = {
452648,
},
["[DNT] Credit: Fog Dispersed"] = {
452652,
},
["Tavolo dell'Alchimista"] = {
452655,
},
["Richiamo Sferraglio!"] = {
452658,
452659,
},
["Apparizione Ricordo"] = {
452660,
452663,
},
["Guida Sferraglio"] = {
452662,
},
["[DNT]Cosmetic Black Blood Missile - Small"] = {
452668,
},
["[DNT] cooking done ping"] = {
452669,
},
["[DNT]Cosmetic Black Blood Missile"] = {
452670,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
