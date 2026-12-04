local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "ptBR" then return end

local spells = {
["Deixa o Desforra"] = {
445855,
},
["Summon Spider [DNT]"] = {
445856,
},
["Essência Estilhaçada - Multicriação"] = {
445857,
1239984,
},
["Sinfonia da Enxameóloga"] = {
445858,
},
["[DNT] Shine On"] = {
445859,
},
["[DNT]Stomp Barrage"] = {
445862,
445863,
},
["Harmonia Sombria"] = {
445866,
},
["[DNT]Beam"] = {
445869,
},
["Disparágua X-tremo R.S."] = {
445874,
},
["Vapor de Espuma"] = {
445877,
445880,
460354,
463215,
},
["Preço Sombrio"] = {
445878,
},
["Trotadores Enlameados"] = {
445882,
445885,
},
["Bomba de Fumaça do Troço"] = {
445884,
445893,
450865,
},
["Evocar Capitão do Entalha-mundos"] = {
445887,
},
["Evocar Comandante Artrude"] = {
445899,
},
["<DNT> Fog Test"] = {
445900,
},
["Queda da Faca"] = {
445906,
},
["Disparágua X-tremoR.X."] = {
445919,
},
["Podridão Abissal"] = {
445920,
445921,
453345,
},
["Disparágua X-tremo A.M."] = {
445924,
},
["Seletor de Disparágua X-tremo"] = {
445930,
},
["Emboscada do Caos"] = {
445932,
445933,
446041,
446043,
1234018,
},
["Veneno Banecórdio"] = {
445935,
},
["Mostruário de Disparágua X-tremo"] = {
445938,
},
["Série de Abates"] = {
445943,
462139,
},
["Instintos Dracônicos"] = {
445958,
445959,
},
["Gestação Acelerada"] = {
445962,
445963,
446641,
},
["Indumentária: Traje do Cavalgaventos Profundo"] = {
445965,
},
["Indumentária: Traje do Cavalgaventos Frenético"] = {
445966,
},
["Indumentária: Traje do Cavalgaventos Campeão"] = {
445967,
},
["Indumentária: Traje do Cavalgaventos Faiscante"] = {
445968,
},
["Indumentária: Traje do Cavalgaventos Reluzente"] = {
445969,
},
["Indumentária: Traje do Cavalgaventos Chocante"] = {
445970,
},
["[DNT] Collect Stormrider Color Variants - Normal"] = {
445971,
},
["[DNT] Collect Stormrider Color Variants - Mythic"] = {
445972,
},
["Infestação de Ácaros"] = {
445973,
446111,
},
["Tocha Tremeluzente"] = {
445981,
},
["Tocha Esmaecida"] = {
445982,
},
["Arsenal: Martelos da Tempestade Escuros do Cavalgaventos"] = {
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
["Arsenal: Martelos da Tempestade Brônzeos do Cavalgaventos"] = {
445990,
},
["Bônus de Experiência"] = {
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
["Arsenal: Martelos da Tempestade Prateados do Cavalgaventos"] = {
445992,
},
["Moscaluz Consagrada"] = {
446004,
},
["[DNT] Scrit Returns to Camp"] = {
446007,
},
["Ilusão: Corrupção do Sha"] = {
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
["Marca da Essência"] = {
446012,
},
["Fênix Majestosa"] = {
446017,
},
["Perturbação de Brasamel"] = {
446020,
446028,
},
["Serpente do Imperador Astral"] = {
446022,
},
["Algibeira Triunfante de Brasões da Emissária Entalhados"] = {
446023,
},
["Bop"] = {
446024,
449347,
},
["[DNT] Q06 Accept Conversation"] = {
446025,
},
["Oop'lajax"] = {
446027,
},
["Peixinete Berinjela"] = {
446030,
},
["Pulante do Pântano Sombrio"] = {
446031,
},
["Segurar Martelo da Tempestade"] = {
446033,
446063,
},
["Pacote Comemorativo de Brasões da Emissária Rúnicos"] = {
446038,
},
["Geladeirinha Goblínica"] = {
446042,
450189,
},
["Aglomerado Glorioso de Brasões da Emissária Dourados"] = {
446045,
},
["Gira-gira"] = {
446046,
},
["Anub'nitin"] = {
446047,
},
["Teinha"] = {
446048,
},
["Mordicoça"] = {
446049,
},
["Peixinete Verdejante"] = {
446050,
},
["Expelir Lava"] = {
446051,
447257,
},
["Dirigível do Imersor"] = {
446052,
455563,
},
["Gosmícula Cáustica"] = {
446055,
},
["Gosmícula Sombria"] = {
446057,
},
["Gosma do Filho do Caos"] = {
446058,
},
["Transmutagênico Estrebuchante"] = {
446059,
},
["[DNT] Attack Me Aura"] = {
446061,
446062,
446116,
446118,
},
["Escavador"] = {
446077,
},
["[DNT] Skitterling Sitting & Eating Leech"] = {
446082,
},
["[DNT] Play Scene and timer"] = {
446083,
472978,
},
["Finalização Brutal"] = {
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
["Carrapato Torpe"] = {
446115,
},
["Carrapato Frenético"] = {
446119,
},
["Macacão de Murloc Pinafofo Verde"] = {
446137,
},
["[DNT]Cancel Husband Nerubian Summon - DEMON CREATOR"] = {
446149,
},
["Macacão de Murloc Pinafofo Roxo"] = {
446151,
},
["[DNT] Wenren Helped 2 Kill Credit"] = {
446152,
},
["Despedaçar do Gumedonte"] = {
446154,
},
["(DNT) Nerubian Taxi to Dornogal"] = {
446161,
},
["[DNT]Cast Klaskin Summons Aura and Helping Klaskin"] = {
446175,
},
["Grau 7"] = {
446178,
448929,
1260960,
1260961,
},
["Grau 8"] = {
446180,
448930,
1260963,
1260965,
},
["Grau 9"] = {
446181,
448931,
1260967,
1260968,
},
["Grau 10"] = {
446182,
448932,
1260970,
1260971,
},
["Fios Despedaçados"] = {
446184,
},
["[DNT] Threat Ping"] = {
446206,
1260601,
},
["Detecção de Anomalia"] = {
446208,
},
["Transmissor Traiçoeiro"] = {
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
["Feixe de Bolhas"] = {
446222,
1261775,
},
["Estrada Longa, Olhos Cansados"] = {
446223,
},
["(DNT) Teleport to Dornogal"] = {
446225,
},
["(DNT) Nerubian Taxi to Dornogal (MA)"] = {
446227,
},
["Explosão Repulsora"] = {
446230,
446232,
446254,
},
["Distração com Carniça"] = {
446235,
},
["[DNT] Test Deadmines"] = {
446241,
},
["Conservar Energia"] = {
446245,
},
["Caracol Musgoso"] = {
446247,
446248,
},
["Massa Devoradora"] = {
446249,
446251,
446329,
464621,
464624,
},
["Caracol Marinho Musgoso"] = {
446250,
},
["Influência de Beledar"] = {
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
["Grau 11"] = {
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
["Servobô Terrano"] = {
446291,
},
["Pólipo Abissal"] = {
446300,
446306,
446307,
446309,
446321,
},
["Choque de Tentáculo"] = {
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
["Tempestade de Penas"] = {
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
["Soro Volátil"] = {
446342,
452816,
},
["South Watcher"] = {
446343,
},
["Clareza Profunda"] = {
446345,
},
["Algibeira de Brasões da Emissária Entalhados"] = {
446346,
446407,
},
["Uma caveira em uma placa"] = {
446350,
},
["Erupção de Teia"] = {
446351,
},
["Retalhador de Ondas de Kezan Irado"] = {
446352,
},
["Collapsed Tunnel"] = {
446353,
},
["Pira Sacrificial"] = {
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
["Protocolo da Parede de Chamas"] = {
446401,
},
["Centelha de Beledar Fulgurante"] = {
446402,
},
["Chama Sacrificial"] = {
446403,
},
["Borrifo de Algas Marinhas"] = {
446409,
},
["<DNT> Dust"] = {
446411,
1295181,
},
["Dummy Area Aura"] = {
446412,
},
["Luminescência de Velalume"] = {
446413,
},
["<DNT> Impact"] = {
446414,
1295183,
},
["Secreção de Sacarose"] = {
446416,
446418,
446424,
446445,
446453,
},
["Destructible Explode (DNT)"] = {
446417,
},
["[DNT] Attack Ping"] = {
446421,
446443,
460784,
},
["Agarrão Baboso"] = {
446422,
446425,
446760,
446765,
},
["Last Flight of The Soundness"] = {
446423,
},
["Ova de Tranqueta Infestante"] = {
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
["Florescer Álgico"] = {
446430,
},
["Reconvoca Lisquinha"] = {
446431,
},
["Felpudo"] = {
446435,
},
["Cosmetic - Chain Lightning (single)"] = {
446436,
},
["<DNT> Abandon"] = {
446437,
446441,
446442,
},
["Pulapula"] = {
446438,
},
["A Weathered Tome"] = {
446439,
},
["Franja"] = {
446440,
},
["Chiste Provocativo"] = {
446447,
},
["Jogado Fora"] = {
446449,
},
["Grutalinho Gargarrubra"] = {
446452,
},
["[DNT] Cancel Button"] = {
446455,
446602,
},
["A Tattered Letter"] = {
446457,
},
["Trupica"] = {
446463,
},
["Zigueleta"] = {
446464,
},
["Gosma Rompente"] = {
446469,
446476,
446479,
446480,
},
["A Scout's Journal"] = {
446471,
},
["Ruptura Maior"] = {
446473,
},
["Reforços de Gosma"] = {
446474,
446484,
446485,
446488,
},
["Rodopio Habilidoso"] = {
446478,
},
["Proteção Régia"] = {
446481,
446482,
448565,
1228284,
},
["Ruptura Inferior"] = {
446486,
},
["Vermarado de Ébano"] = {
446490,
},
["Minhoca Touro Kaheti"] = {
446491,
},
["Vermarado Comum"] = {
446492,
},
["Pequeno Mascaosso"] = {
446493,
},
["Esporito"] = {
446496,
446497,
446499,
446502,
},
["Esporito Violeta"] = {
446498,
},
["Hemosporo"] = {
446500,
},
["Esporito Esmeralda"] = {
446501,
},
["Flawless Bug Disguise Instant [DNT]"] = {
446505,
},
["Mad Nerubian"] = {
446507,
},
["Aracnoide Alado"] = {
446510,
},
["Peçonhasa"] = {
446512,
},
["Cedutax"] = {
446513,
},
["Bebosso do Ninho Colunar"] = {
446514,
},
["Urro Irrefreável"] = {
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
["Pira Liberta"] = {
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
["Revestimento Embolorado"] = {
446532,
},
["Portal: Dornogal"] = {
446534,
446538,
},
["Azjol-Nerub Survivor"] = {
446539,
},
["Teleporte: Dornogal"] = {
446540,
},
["Efeito de Portal: Dornogal"] = {
446542,
1286852,
},
["[DNT] Player Control - Cast - Cancel All Helpful and Passive Auras"] = {
446544,
},
["Barrilete de Haimaz"] = {
446547,
},
["[DNT] Player Control - Aura - Disable and Clear Rest XP"] = {
446551,
},
["Teleporte para Dornogal"] = {
446554,
446557,
1213558,
1218710,
1295614,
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
["Arremessando Tochas"] = {
446571,
},
["[DNT] Vomit"] = {
446574,
},
["Moscaluz Chispousio"] = {
446583,
},
["Moscapisca Lazúli"] = {
446584,
},
["Moscaluz Vibrante"] = {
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
["Convocar Lisquinha"] = {
446608,
},
["Shadecaster: Nefferess"] = {
446614,
446647,
},
["Angariar Reforços"] = {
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
["Deixar Esfera de Sombras"] = {
446626,
},
["Worldbreaker Rampage [DNT]"] = {
446634,
},
["Códice Prismático"] = {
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
["Duplo Impacto"] = {
446646,
446664,
},
["Arremesso de Tocha (aterrissar) 2.0"] = {
446652,
},
["Acertou o Braseiro! 2.0"] = {
446654,
},
["<DNT> Invisible"] = {
446656,
467060,
},
["DUMMY - You're in Void! [DNT]"] = {
446659,
},
["<DNT> Summon Bomb"] = {
446680,
446781,
446808,
1232753,
},
["Bolsa de Brasões da Emissária Desgastados"] = {
446686,
},
["Mutação: Voraz"] = {
446690,
},
["Pacote de Brasões da Emissária Rúnicos"] = {
446691,
},
["Feromônios Frenéticos"] = {
446693,
459256,
},
["Mutação: Necrótica"] = {
446694,
},
["Ceravio"] = {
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
["Rastejante Magmacasco"] = {
446744,
},
["Cogumelo da Velocidade"] = {
446747,
1237227,
},
["[DNT] Chest Opening"] = {
446748,
},
["Lesmalume"] = {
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
["Lesma do Fundo"] = {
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
["Dartizapo Subterrâneo"] = {
446767,
},
["Troglorrã"] = {
446768,
},
["Carrying Bench [DNT]"] = {
446770,
},
["[DNT] Player Action - Cast - Smart AreaTrigger Attack - Example - Cover"] = {
446774,
},
["Sobreposição de Nome de Zezé"] = {
446775,
},
["[DNT] Player Action - Cast - Smart AreaTrigger Attack - Example - OnHit"] = {
446777,
},
["[DNT] Player Action - Cast - Smart AreaTrigger Attack - Spawn AreaTrigger"] = {
446778,
},
["Laringe do Orador Opressivo"] = {
446787,
446822,
},
["Pulante de Listra Viva"] = {
446791,
},
["[DNT] Cracker Open Visual"] = {
446795,
},
["Litanho Fragrante"] = {
446796,
},
["Limolã de Arenito"] = {
446797,
},
["Rosinha Musguinha"] = {
446798,
},
["Limolã Cobalto"] = {
446799,
},
["Limolã Xistosa"] = {
446800,
},
["Barrinho"] = {
446801,
},
["Sucos Deliciosos"] = {
446805,
},
["Serração Engrenangue"] = {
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
["Tramíneo de Rak-Ush"] = {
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
["Bile Infecciosa"] = {
446831,
446844,
446845,
446846,
},
["Infusão de Veneno"] = {
446832,
},
["Relíquia Amorfa"] = {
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
["Evocar Corventa"] = {
446857,
460615,
462790,
},
["Poleiro da Mariposa"] = {
446864,
},
["Espólios Desvinculados Abertos"] = {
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
["Ki'katal, a Ceifadora"] = {
446878,
},
["Fortitude Nerubiana"] = {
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
["Marsuul nos Ombros"] = {
446911,
},
["Dar Pérola Elemental"] = {
446914,
},
["Start Conversation: Noblegarden - Spring Collector - Talking Heads [DNT]"] = {
446922,
447217,
},
["Desfiamento"] = {
446926,
458494,
1248123,
1292242,
1296386,
1296390,
1296393,
1314014,
1314070,
},
["Rolo de Tecido Crepuscular"] = {
446927,
},
["Rolo de Tecido Alvorecente"] = {
446928,
},
["Rolo de Trama da Tecelã"] = {
446929,
},
["Guantes da Aurora Tecida"] = {
446930,
},
["Botinas da Aurora Tecida"] = {
446931,
},
["Luvas do Crepúsculo Tecido"] = {
446932,
},
["Sapatilhas do Crepúsculo Tecido"] = {
446933,
},
["Braçadeiras do Alvorecer Quente"] = {
446934,
457629,
},
["Braçadeiras do Entardecer Frio"] = {
446935,
455524,
},
["Sapatilhas Consagradas"] = {
446937,
},
["Manilhas Consagradas"] = {
446938,
},
["Cordão Consagrado"] = {
446939,
},
["Manto Consagrado"] = {
446940,
},
["Capuz Consagrado"] = {
446941,
},
["Veste Consagrada"] = {
446942,
},
["Perneiras Consagradas"] = {
446943,
},
["Dragonas Consagradas"] = {
446944,
},
["Luvas Consagradas"] = {
446945,
},
["Sapatilhas de Tecido do Pioneiro"] = {
446955,
},
["Manilhas de Tecido do Pioneiro"] = {
446956,
},
["Cordão Aperfeiçoado do Pioneiro"] = {
446957,
},
["Manto Aperfeiçoado do Pioneiro"] = {
446958,
},
["Capuz Aperfeiçoado do Pioneiro"] = {
446959,
},
["Veste de Tecido do Pioneiro"] = {
446960,
},
["Perneiras Aperfeiçoadas do Pioneiro"] = {
446961,
},
["Dragonas Aperfeiçoadas do Pioneiro"] = {
446962,
},
["Luvas Aperfeiçoadas do Pioneiro"] = {
446963,
},
["Chapéu de Jardinagem de Trama da Tecelã"] = {
446964,
},
["Casquete de Pesca de Trama da Tecelã"] = {
446965,
},
["Chapéu de Encantador de Trama da Tecelã"] = {
446966,
},
["Casaca de Alfaiate de Trama da Tecelã"] = {
446967,
},
["Veste do Alquimista de Trama da Tecelã"] = {
446968,
},
["Chapéu de Mestre-cuca de Trama da Tecelã"] = {
446969,
},
["Chapéu de Jardinagem de Artífice"] = {
446970,
},
["Chapéu do Pescador Artífice"] = {
446971,
},
["Chapéu do Encantador Artífice"] = {
446972,
},
["Veste do Alquimista Artífice"] = {
446973,
},
["Chapéu de Mestre-cuca de Artífice"] = {
446974,
},
["Casaco do Alfaiate Artífice"] = {
446975,
},
["Bolsa de Trama da Tecelã"] = {
446976,
},
["Sacola de Reagentes de Tecido Alvorecente"] = {
446977,
},
["Bolsa de Reagentes de Trama da Tecelã"] = {
446978,
},
["Bolsa de Tecido Crepuscular"] = {
446979,
},
["Carteira de Espagiria"] = {
446982,
},
["Algibeira de Ignição"] = {
446983,
455663,
},
["Bolsa de Trabalho do Moldacouro"] = {
446984,
455979,
},
["Mensageiro Magicamente \"Infinito\""] = {
446985,
456873,
},
["Caixa de Ferramentas do Prodígio"] = {
446986,
},
["Bolsa de Negraluna"] = {
446987,
455664,
464590,
},
["Algibeira de Sementes do Jardineiro"] = {
446988,
456164,
},
["Trouxa do Escavador"] = {
446989,
},
["Bolsa do Joalheiro"] = {
446990,
},
["Forro de Fio Alvorecente"] = {
446991,
457665,
457666,
457667,
457669,
},
["Forro de Fio Crepuscular"] = {
446992,
457674,
457675,
457677,
457681,
},
["Linha de Bordado de Preservação"] = {
446995,
},
["Flanela de Polimento Reluzente"] = {
446996,
},
["Linha de Bordado da Trama da Tecelã"] = {
446997,
},
["Flanela de Polimento Áspera"] = {
446998,
},
["Magilinha de Trama da Tecelã"] = {
446999,
457624,
457625,
457626,
},
["Magilinha do Por do Sol"] = {
447000,
457621,
457622,
457623,
},
["Magilinha do Amanhecer"] = {
447001,
457615,
457616,
457617,
457618,
457619,
457620,
},
["Bandagem de Trama da Tecelã"] = {
447002,
462166,
},
["[DNT] Ausgazur Holding Gems"] = {
447004,
},
["Reins [DNT]"] = {
447006,
},
["Açoitadeira Sangrenta Dócil"] = {
447008,
},
["Tumorito Noturno"] = {
447009,
},
["Ameaça Fungasmagórica"] = {
447010,
},
["Broto Pestilento"] = {
447012,
},
["Junk [DNT]"] = {
447013,
},
["Clóvis"] = {
447016,
},
["[DNT] Advance Waiting Miner"] = {
447017,
},
["Mandíbula Rachada"] = {
447018,
},
["Pescador Partido"] = {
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
["Indumentária: Traje de Praia Tropical Preto"] = {
447027,
},
["Indumentária: Tropical Azul"] = {
447028,
},
["Indumentária: Tropical Rosada"] = {
447029,
},
["Indumentária: Traje de Praia Tropical Ensolarado"] = {
447030,
},
["Pilar do Poder"] = {
447034,
447035,
447044,
447050,
447053,
447058,
447194,
},
["Forçar Evocador a Guiar Corventa"] = {
447038,
},
["[DNT] Thunder Elemental Alpha"] = {
447039,
},
["[DNT]Lit up Candle"] = {
447045,
447048,
},
["Ingrediente Secreto"] = {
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
["Vela Imensa"] = {
447055,
},
["Cinzabelha Fumegante"] = {
447057,
},
["Toxina Estilhassangue"] = {
447062,
447070,
447071,
},
["Começar Duelo"] = {
447063,
447065,
464146,
464147,
},
["(DNT) Horde Embassy Movers"] = {
447064,
},
["Piração do hidromel!"] = {
447072,
458830,
},
["Equipar Armadura Terrena"] = {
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
["Rochas Estilhaçadas"] = {
447074,
447078,
},
["Andar de Táxi"] = {
447077,
463681,
463697,
},
["Start Conversation if Both Quests Accepted [DNT]"] = {
447079,
},
["Volte às Ilhas do Eco"] = {
447083,
},
["Cogumelo de Radimata"] = {
447086,
},
["KCtP: Burial Stones Placed [DNT]"] = {
447087,
},
["NOT USED ANYMORE"] = {
447092,
},
["Escaravelho Voraz"] = {
447093,
447097,
447134,
},
["Câmera Espiã"] = {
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
["Passo Sinérgico (aplicações)"] = {
447114,
},
["Passo Sinérgico (Aura de Ajustar)"] = {
447115,
},
["Passo Sinérgico (Ajustar)"] = {
447118,
},
["Glóbulo de Veneno"] = {
447127,
447129,
447133,
1227458,
},
["Vegetação Viçosa"] = {
447131,
447132,
},
["Feromônios de Guerra"] = {
447137,
},
["Bote Pulverizante"] = {
447139,
447141,
447145,
},
["[PH] Firebee Mount (Grey Skin, Silver Saddle)"] = {
447149,
},
["Abelha-do-Hidromel Planadora"] = {
447151,
},
["Fios da Predação"] = {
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
["Cinzabelha Furiosa"] = {
447160,
},
["[PH] Firefly2 Mount (Yellow)"] = {
447161,
},
["Poção Umbrilhante da Força de Mil Patas"] = {
447168,
},
["Luminácaro Ancião"] = {
447173,
},
["Luminácaro Ciano"] = {
447176,
},
["[DNT] Recitation Active"] = {
447179,
},
["Fios Sufocantes"] = {
447180,
},
["[PH] Firefly2 Mount (Purple)"] = {
447181,
},
["Enxamito Água-marinha"] = {
447185,
},
["<DNT> Citizen"] = {
447186,
447191,
447196,
447197,
447199,
},
["Enxamito Aninhado"] = {
447189,
},
["Enxamito Obscuro"] = {
447190,
},
["[DNT] Cancel Recitation Auras - Demon"] = {
447192,
},
["[DNT] Cancel Recitation Auras"] = {
447193,
},
["Enxamito Predacéu"] = {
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
["Desfiar Mente"] = {
447216,
451807,
},
["Cerimônia de Evocação de Chefe"] = {
447218,
447220,
},
["In the Clear [DNT]"] = {
447219,
},
["Continuar Ouvindo"] = {
447221,
},
["Start Conversation: Noblegarden - Spring Gatherer - Talking Heads [DNT]"] = {
447222,
},
["[DNT] Recitation Override"] = {
447225,
},
["CdV"] = {
447227,
},
["See Treasures (DNT)"] = {
447229,
},
["Cria de Skarden RP"] = {
447230,
451728,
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
["Palavra Abençoada"] = {
447246,
},
["Hold Torch [DNT]"] = {
447248,
1304436,
},
["Aura Radiante"] = {
447250,
},
["[DNT] Summon Orweyna Q07b"] = {
447251,
447253,
},
["Desforra da Forja"] = {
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
["Vasculhar a Sucata"] = {
447310,
},
["Furtar Peças"] = {
447311,
},
["Inventar"] = {
447312,
},
["Desmontar Invenção"] = {
447313,
},
["Facilitador de Inteligência Acadêmica"] = {
447314,
},
["Gerador de Ideias Turbinado"] = {
447315,
},
["Estimulador de Pensamentos Supercarregado"] = {
447316,
},
["Inibidor de Distração Perigosa"] = {
447317,
},
["Braçadeiras Britadeiras"] = {
447318,
},
["Avambraços Ventilantes"] = {
447319,
},
["Munhecas Zumbidoras"] = {
447320,
},
["Manilhas Estrepitosas"] = {
447321,
},
["Tesoura de Tecido de Bismuto Elastomérica"] = {
447322,
},
["Tesoura de Tecido de Aqirita Elastomérica"] = {
447323,
},
["Projetor de Onda Mental de Bismuto"] = {
447324,
},
["Projetor de Onda Mental de Aqirita"] = {
447325,
},
["Amigo do Pescador de Bismuto"] = {
447326,
},
["Amigo do Pescador de Aqirita"] = {
447327,
},
["Grampos de Bismuto do Lapidário"] = {
447328,
},
["Grampos de Aqirita do Lapidário"] = {
447329,
},
["Capacete do Minerador de Bismuto"] = {
447330,
},
["Capacete do Minerador de Aqirita"] = {
447331,
},
["Rebimboca Movida a Bismuto"] = {
447332,
},
["Rebimboca Movida a Aqirita"] = {
447333,
},
["Amontoado de Bismuto do Minerador"] = {
447334,
},
["Amontoado de Aqirita do Minerador"] = {
447335,
},
["Punhado de Parafusos de Bismuto"] = {
447336,
},
["Fiação Extravagante"] = {
447337,
},
["Engrenagem Girante"] = {
447338,
},
["Chave de Segurança"] = {
447339,
},
["Circuito do Caos"] = {
447340,
},
["Amplificador de Entropia"] = {
447341,
},
["Poção de Bomba de Velocidade"] = {
447342,
453040,
453051,
},
["Poção de Bomba da Recuperação"] = {
447343,
453162,
453166,
},
["Poção de Bomba do Poder"] = {
447344,
453205,
453245,
},
["Gambiarra: Perfuratriz de Entrega Terrana"] = {
447350,
},
["Gambiarra: Injetor de Vida Mira-coração"] = {
447351,
},
["P0U x2"] = {
447352,
},
["Engrenagem Serrilhada"] = {
447353,
},
["Engrenagem Turbinada"] = {
447354,
},
["Engrenagem Impecável"] = {
447355,
},
["Engrenagem Ajustável"] = {
447356,
},
["Chave de Segurança Recalibrada"] = {
447357,
},
["Dispositivo de Redirecionamento de Culpa"] = {
447358,
454450,
454454,
},
["Caixa de Fusíveis Complicada"] = {
447360,
454455,
},
["Saquinho de Granadas de Bolso"] = {
447361,
453503,
453508,
},
["Módulo do Caos Oculto"] = {
447362,
},
["Farol de Redistribuição de Energia"] = {
447363,
455147,
455157,
455227,
455228,
},
["Botão Vermelho Irresistível"] = {
447364,
453949,
453959,
453964,
},
["Pilar de Pausa"] = {
447365,
452993,
453003,
},
["Cabo de Chupeta Convincentemente Crível"] = {
447366,
},
["Robô de Reparos Algari 11O"] = {
447367,
453942,
},
["Projetor de Possibilidades Profissionais Portátil"] = {
447368,
},
["Cápsula de Fuga com Defeito"] = {
447370,
452311,
},
["Câmera Sem Filme"] = {
447371,
455023,
},
["Gerador de Buraco de Minhoca: Khaz Algar"] = {
447372,
},
["Espanca-gente 2-30"] = {
447373,
448186,
},
["Caixa de Explosivos"] = {
447374,
},
["Óculos do Acólito"] = {
447375,
},
["Óculos do Espeleologista"] = {
447376,
},
["Óculos do Rastreador"] = {
447377,
},
["Óculos do Dragador"] = {
447378,
},
["M1R4 4UT0M4T1C4"] = {
447379,
},
["Pesadelo Fatal"] = {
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
["Reações Aleatórias do Reno"] = {
447393,
},
["[DNT] Cosmetic - Excavate Mind"] = {
447394,
},
["Cutilada Ígnea"] = {
447395,
},
["(DNT) Kill Credit: Alliance  Banner Placed"] = {
447398,
},
["Enxame Sentinela"] = {
447399,
},
["Gorja Infestadora"] = {
447400,
447404,
},
["[DNT]Slime Propagation"] = {
447402,
448037,
},
["Esfolador-celeste Cruel"] = {
447405,
449325,
},
["[DNT] Test Dire Maul East"] = {
447407,
},
["Retalhador de Ondas Goblínico Perolado"] = {
447413,
},
["[DNT] Cosmetic - Grimweave Cage"] = {
447414,
},
["[DNT]Slime Adherence"] = {
447416,
},
["Aderência Visgosa"] = {
447417,
448034,
448038,
448080,
},
["Varredura de Diagnóstico"] = {
447418,
},
["Scan Visual Test"] = {
447420,
},
["Evocar Piscina - Chefe Pessoal"] = {
447421,
},
["Evocar Piscina - Corpo a Corpo"] = {
447422,
},
["Evocar Piscina - Longo Alcance"] = {
447423,
},
["Evocar Piscina - Lançador"] = {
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
["Fenda Entrópica"] = {
447444,
447445,
447448,
450193,
459314,
},
["Trilha de Flores de Cerejeira"] = {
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
["Guinchado da Prolemadre"] = {
447458,
},
["Ondas Paralisantes"] = {
447462,
447492,
447529,
451607,
452086,
},
["[PH] MoleMount (Pink Skin, Blue Saddle, Teeth Rodent, Nose Large Pointed)"] = {
447466,
},
["Forçar Equipar"] = {
447467,
1246071,
},
["Indumentária: Traje de Banho Tropical Preto"] = {
447468,
},
["[DNT]Strength Potion Override"] = {
447470,
},
["Varredura Cognitiva"] = {
447473,
},
["Programa de Contenção"] = {
447474,
},
["(DNT) Alliance Embassy Movers"] = {
447476,
},
["Harmonização com as Profundezas"] = {
447479,
447489,
447904,
448241,
448242,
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
["<DNT> Fade to Black"] = {
447494,
1300210,
1300331,
},
["Borrifo de Ácido Volátil"] = {
447495,
},
["Varredura Despertante"] = {
447497,
},
["Céus Perigosos"] = {
447498,
456486,
},
["Agnolito Cobalto"] = {
447499,
},
["Queimadura Necrótica"] = {
447500,
1277777,
},
["Agnolito de Granito"] = {
447501,
},
["Batalito de Alabastro"] = {
447502,
},
["Batalito do Leito da Rocha"] = {
447503,
},
["Levando Sextante"] = {
447512,
},
["Destroçado"] = {
447513,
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
["Evocar Costeiro - Corpo a Corpo"] = {
447517,
},
["[DNT] Activate Scanner"] = {
447518,
},
["[DNT] Grimlurk Slain Ping"] = {
447520,
},
["Evocar Costeiro - Longo Alcance"] = {
447522,
},
["Evocar Costeiro - Lançador"] = {
447523,
},
["Evocar Costeiro - Chefe Pessoal"] = {
447526,
},
["Esconder Outros Jogadores"] = {
447535,
1323026,
1323028,
1328516,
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
["Sincronizar Gema de Engrenagem"] = {
447558,
},
["Sincronizar Metagema"] = {
447559,
},
["Sincronizar Gema de Gambiarra"] = {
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
["Baluarte do Boi Negro"] = {
447592,
447593,
447594,
447595,
447596,
447597,
447598,
447599,
},
["Kah, Rei do Fosso"] = {
447867,
},
["Tratado Algari sobre Escrivania"] = {
447868,
},
["Ovo em Pó Fino"] = {
447869,
},
["Espetinho de Tudo"] = {
447870,
},
["Trago Proteico"] = {
447871,
},
["Mistura Esponjosa"] = {
447872,
},
["Molho Secreto"] = {
447873,
},
["Biscoitos de Amiguinho"] = {
447874,
},
["Especialidade de Azj-Kahet"] = {
447875,
456578,
},
["Delícia de Peixe-carniçal"] = {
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
["Gororoba Infusa em Sombras"] = {
447878,
},
["Bolsa do Caça-pelego"] = {
447888,
456864,
},
["[DNT] Rescued Lisky Teleport in"] = {
447897,
},
["Magriço"] = {
447900,
},
["Dom Matreiro Mrrgglton Júnior"] = {
447902,
},
["Amálgama Umbrático"] = {
447903,
},
["[DNT] Recitation Complete - Demon"] = {
447905,
},
["Almofariz Incandescente"] = {
447909,
447918,
449153,
449154,
453059,
},
["[DNT] Ping Miners"] = {
447919,
},
["Batalito de Argila"] = {
447933,
},
["Agnolito de Arenito"] = {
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
["Rastaqueixo Feroz"] = {
447957,
},
["[PH] CaveBorerWormMount (Nocturne Skin, Red Saddle)"] = {
447958,
},
["Companhia de Montaria - Ativada"] = {
447959,
},
["Companhia de Montaria - Inativa"] = {
447960,
},
["Postura - Florescer Surekiano"] = {
447962,
},
["[DNT] Queue Advance"] = {
447964,
},
["Toque da Penumbra"] = {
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
},
["Chamas Unificantes"] = {
447968,
},
["Batenaz Roliço"] = {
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
["Poção Umbrilhante de Locomoção Veloz"] = {
447975,
},
["Poção Umbrilhante de Defesa Quitinosa"] = {
447976,
},
["[DNT]Defense Potion Override"] = {
447977,
},
["Postura - Dizimação Surekiana"] = {
447978,
},
["Impacto da Penumbra"] = {
447983,
},
["Canção Interior"] = {
447989,
},
["Protocolo de Expurgo de Anomalia"] = {
447992,
},
["Sono Profundo - Rancapele Alternativo"] = {
447994,
},
["Penumbra Irradiante"] = {
447999,
448006,
451445,
451459,
451460,
},
["Cosmetic - Submerged (Emerge on Cancel)"] = {
448003,
},
["Operar a Mesa"] = {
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
["Saco de Entranhas Alquímicas"] = {
448009,
462572,
},
["[DNT] Conditional Send Event"] = {
448011,
},
["[DNT] Ping Miners - Demon"] = {
448019,
},
["Peixe-leão Fraco"] = {
448022,
},
["Erupção Soturna"] = {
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
["Postura - Barragem Surekiana"] = {
448036,
},
["tobedeleted (DNT)"] = {
448039,
},
["Conceder Luz"] = {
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
["Sem Ataque Automático"] = {
448051,
},
["Cosmetic Aura: On Fire, No Smoke [DNT]"] = {
448052,
},
["Corrupção Abissal"] = {
448057,
448064,
},
["Bagata da Repugnância"] = {
448060,
448099,
448100,
},
["Ping do Esquife - Obj Concluído"] = {
448061,
},
["Clone Despawn [DNT]"] = {
448063,
},
["Impacto de Caos"] = {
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
["Cuspe Melífero"] = {
448067,
},
["Peixe-leão Fraco - Rastreamento de Tesouro"] = {
448073,
},
["[DNT] Haimaz Visible Aura"] = {
448079,
},
["Dizimação Surekiana"] = {
448090,
},
["Experiência do Jogador"] = {
448095,
448400,
1247234,
1260881,
1261502,
},
["Vórtice Crepuscular"] = {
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
["Armadilha de Seda"] = {
448111,
448116,
448250,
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
["Sublimação"] = {
448119,
},
["Indumentária: Traje de Banho da Alvorada Tropical"] = {
448120,
},
["Indumentária: Traje de Banho Tropical Rosado"] = {
448121,
},
["Indumentária: Traje de Banho Tropical Ensolarado"] = {
448123,
},
["Drenar Sangue Negro"] = {
448125,
},
["Gerar Buraco de Minhoca"] = {
448126,
1247149,
},
["Portal para Qualquer Lugar!"] = {
448127,
1247405,
},
["Portal para a Ilha de Dorn"] = {
448128,
},
["Portal para o Fosso Ressonante"] = {
448129,
},
["Portal para Pouso Santo"] = {
448130,
},
["Portal para Azj-Kahet"] = {
448131,
},
["Portal para a Inframina"] = {
448132,
474404,
1222984,
},
["Teleporte do Gerador de Buraco de Minhoca"] = {
448133,
},
["Expulsar"] = {
448147,
448151,
450149,
451408,
451410,
1218610,
1271142,
},
["Dissipar Ping"] = {
448153,
},
["Tremores de Onda de Choque"] = {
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
["Decoração Floral"] = {
448169,
},
["Orbes da Penumbra"] = {
448171,
448175,
448176,
448178,
462976,
462982,
},
["Teias Resistentes"] = {
448174,
},
["[DNT] Trollbane at End"] = {
448182,
},
["[DNT] Teleport to Boss Room"] = {
448183,
},
["Propagação de Lodo"] = {
448185,
},
["[DNT] Teleport Out Of Boss Room"] = {
448187,
464308,
},
["Unidade de Defesa Mecânica 1-11"] = {
448188,
},
["[DNT] Front of the Line"] = {
448189,
},
["Arremesso de Bola de Lava"] = {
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
["Mísseis Cósmicos"] = {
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
["Equipar Armas Terranas"] = {
448205,
459397,
},
["Obliterar Protótipo"] = {
448206,
},
["Drill Activate Explosion [DNT]"] = {
448209,
},
["Expelir Teias"] = {
448211,
448213,
448215,
},
["Refúgio Portátil"] = {
448212,
},
["Equipar Bolsas Terranas"] = {
448221,
448222,
},
["Borrifo de Muco"] = {
448224,
},
["Friendly Thak"] = {
448236,
},
["Salva Repugnante"] = {
448247,
448248,
},
["Spear Stalker Visual (Impact)"] = {
448252,
},
["[ASC] Cena da Aeronau Presa"] = {
448256,
},
["Estouro Enredante"] = {
448257,
},
["[DNT] Stop Earthen Trainee Duel"] = {
448258,
},
["[DNT] Arathi's End - Q03 - Area - Summon Monte Gazlowe"] = {
448264,
},
["[PH] Firebee Mount (Blue Variant)"] = {
448265,
},
["Thak Amistoso - Rastreamento de Tesouro"] = {
448266,
},
["[DNT] Arathi's End - Q03 - Faerin Lothar Guardian Aura"] = {
448267,
},
["[DNT] Arathi's End - Monte Gazlowe Guardian Aura"] = {
448268,
},
["Carga Entocante"] = {
448269,
448270,
448271,
448274,
1299130,
1299135,
1300083,
},
["Precisando de Ajuda"] = {
448272,
},
["Ping de Faerin"] = {
448273,
460266,
463144,
463424,
},
["Recarga da Luz"] = {
448275,
},
["Arsenal: Armamentos de Fogovil Fulgurante"] = {
448277,
},
["Quietude Interior"] = {
448278,
1271482,
},
["Chaga do Caos"] = {
448279,
1304949,
1304950,
1304951,
},
["Reordenar Anotações"] = {
448280,
448282,
},
["Revista de Medicina do Explorador"] = {
448286,
454578,
},
["Registro de Munição do Explorador"] = {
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
["Conexão Ecoante"] = {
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
["Acelerador de Aeronaus"] = {
448322,
465200,
1230352,
},
["[DNT] Slagshell Aggro Ping"] = {
448330,
},
["Coice!"] = {
448341,
1217638,
},
["Colocando Betiscos"] = {
448342,
},
["\"BOOM Treats!\" - Summon Bomb Beetle"] = {
448344,
},
["Canalizar: Magia da Água Negra, Pré-lançamento de Mãos, Em Si"] = {
448345,
},
["Detonação Glacial"] = {
448347,
449015,
},
["Vagonete em Chamas"] = {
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
["Bomba de Mirtilo"] = {
448360,
},
["Combo Tracker [DNT]"] = {
448361,
},
["Combo Tracker Cancel [DNT]"] = {
448363,
},
["Máscaras da Morte"] = {
448364,
},
["Mania de Mangoro"] = {
448367,
},
["L-apocalipse de Laranja"] = {
448368,
},
["Ostra O-strondosa"] = {
448369,
},
["Monstro Medonho"] = {
448371,
448382,
448453,
},
["Grã-mensageira Brinthe - Promoção - Sobreposição de Título"] = {
448373,
},
["Aprisionado pelo Destino"] = {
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
["Reputação"] = {
448388,
},
["Algibeira de Sementes Nascidas da Tempestade"] = {
448389,
},
["Experiência de Companheiro"] = {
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
["Preço de Compra"] = {
448426,
},
["Gigaestouro"] = {
448428,
449543,
},
["[DNT] 10FX Void Beam, Impact"] = {
448432,
},
["Graça Surekiana"] = {
448433,
448436,
},
["[DNT] Leash Credit"] = {
448437,
},
["Deslocamento de Chegada"] = {
448439,
},
["Deslocamento de Partida"] = {
448440,
},
["Grilhões Rúnicos"] = {
448444,
},
["[DNT] Scrit Combat Bark Ping"] = {
448454,
},
["[DNT] Player In Combat Periodic"] = {
448455,
},
["Grudento"] = {
448457,
448459,
468955,
},
["Apocalipse Cósmico"] = {
448458,
448460,
448461,
448464,
},
["Movimento de Provocação"] = {
448463,
448470,
},
["Holofeixe"] = {
448466,
},
["Guincho da Morte"] = {
448468,
448469,
},
["Bocada do Kaiju"] = {
448474,
448477,
},
["ForceCast to Taplist (DNT)"] = {
448475,
448478,
452004,
452005,
},
["Monstro Amedrontado!"] = {
448479,
448481,
},
["Chacina Sombria"] = {
448480,
448484,
450665,
450666,
},
["11.0 Z2 - Max Level - Q8 - PING - Zee-Zee Stationary - Quest Accept Conversation"] = {
448486,
},
["Proteção do Adorador"] = {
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
["Brutalidade Surekiana"] = {
448519,
},
["Livro da Inspiração da Luz"] = {
448521,
448527,
},
["Storm Elemental Spawn VFX [DNT]"] = {
448525,
},
["BUM!"] = {
448529,
448608,
448625,
473747,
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
["Visgo Pulsante"] = {
448568,
448615,
448628,
},
["[DNT] Kill Cred for Bros"] = {
448578,
469163,
},
["Rocha do Caos"] = {
448583,
},
["Canal de Caos"] = {
448586,
},
["O Chão é o Fundo do Mar"] = {
448587,
448605,
448611,
448801,
448804,
},
["Convocar Zangões"] = {
448588,
448599,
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
["Jogando Gambito da Luz"] = {
448597,
},
["[DNT] Trigger Phase Transition Cover"] = {
448598,
1224843,
},
["Esferas de Fogo Místico"] = {
448601,
449849,
},
["Esfera de Fogo Místico"] = {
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
["Sussurro Incitante"] = {
448607,
448616,
},
["Mácula do Caos"] = {
448609,
1214747,
},
["Entrega Descuidada"] = {
448619,
448920,
448935,
448983,
448987,
449090,
453827,
},
["[RP]Acender Vela"] = {
448620,
},
["Canalizar: Magia de Água Negra no Alvo, Alvo Potencializado"] = {
448626,
},
["Posição inimiga"] = {
448631,
},
["Sanha Protetora"] = {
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
["Tremores Entocados"] = {
448644,
448650,
},
["Eu consegui!"] = {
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
["Maldição de Skardyn"] = {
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
["Invocação: Fênix Arcana"] = {
448658,
},
["Fênix Arcana"] = {
448659,
},
["Seta Ácida"] = {
448660,
448665,
449836,
},
["[DNT] Cosmetic Hearts"] = {
448661,
},
["Mochila Bomba"] = {
448662,
},
["Jaula Kobyss"] = {
448664,
},
["Cabubum!"] = {
448666,
448681,
},
["Rajada de Combo"] = {
448667,
448668,
448670,
},
["Colheita Fantasma"] = {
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
["Rastejante da Viúva"] = {
448680,
},
["[PH] SpiderUndergroundMount (Green)"] = {
448682,
},
["[DNT] Axes"] = {
448683,
},
["Sacolejo"] = {
448684,
},
["Rastejante Tradicional"] = {
448685,
},
["Rastejante da Corte Real"] = {
448689,
},
["[DNT] Summon Chair"] = {
448719,
448720,
448721,
1252027,
1264960,
},
["Precipitação Ácida"] = {
448723,
448728,
},
["Limpar Sujeira"] = {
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
["Indumentária: Traje do Mergulhador Azul"] = {
448781,
},
["Indumentária: Traje do Mergulhador das Profundezas Abissais"] = {
448782,
},
["[DNT] Swabbies Slain"] = {
448783,
},
["Indumentária: Traje do Mergulhador Verde"] = {
448784,
},
["Indumentária: Traje do Mergulhador Cobre"] = {
448785,
},
["Carretel de Teia"] = {
448786,
448811,
448893,
449092,
449093,
449160,
449457,
449467,
},
["Antigos Textos Terranos"] = {
448788,
},
["[DNT] Dakash Knockback Prevention"] = {
448789,
},
["Toada Sagrada"] = {
448791,
1246749,
},
["Guia de Batalha Usado"] = {
448795,
},
["Poções Preservadas"] = {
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
["Potencialização da Fossa"] = {
448810,
},
["Vela Cauterizante"] = {
448815,
448819,
},
["Sapato Chulezento"] = {
448821,
448823,
450757,
450760,
},
["Sapatos Chulezentos"] = {
448822,
},
["Jaula de Toupeira"] = {
448825,
448826,
448827,
448829,
},
["Chispa"] = {
448836,
448838,
},
["Canalizar: Magia da Água Negra, Pré-lançamento de Mãos, Usar de Pé, Em Si"] = {
448839,
},
["Localizador de Grupos"] = {
448840,
},
["<DNT> Missile"] = {
448841,
1244530,
1245542,
},
["Crianças Arathi - Modo Difícil"] = {
448842,
},
["Antigo Peixe Divino Azul de Montaria"] = {
448845,
},
["O Observador das Ondas"] = {
448849,
},
["Kah, Lenda das Profundezas"] = {
448850,
},
["Beemote Corrompido Telúmino"] = {
448851,
},
["Explosão Profanadora"] = {
448852,
},
["[DNT] Range Circles 10,15,30"] = {
448853,
},
["Descarga do Alto"] = {
448855,
},
["Visgo Salino Atomizado"] = {
448856,
},
["Raiva Intrépida"] = {
448859,
450777,
},
["Ordens Juradas"] = {
448867,
},
["Poção Amaldiçoada da Sorte"] = {
448868,
459271,
},
["Feromônios Estranhos"] = {
448869,
},
["Esporão Rochoso"] = {
448870,
448877,
448882,
},
["Evocar Cataratas Antigas - Lançador"] = {
448871,
},
["Evocar Cataratas Antigas - Longo Alcance"] = {
448872,
},
["Evocar Cataratas Antigas - Corpo a Corpo"] = {
448874,
},
["Evocar Pedreira Velacera - Lançador"] = {
448875,
},
["Pisantes Fúngicos"] = {
448876,
448879,
448881,
},
["Evocar Pedreira Velacera - Corpo a Corpo"] = {
448878,
},
["Evocar Pedreira Velacera - Longo Alcance"] = {
448880,
},
["Evocar Cataratas Antigas - Chefe Pessoal"] = {
448883,
},
["Evocar Pedreira Velacera - Chefe Pessoal"] = {
448884,
},
["Frescor Fúngico"] = {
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
["Empurrão Covarde"] = {
448897,
},
["[DNT] Drop memory gem"] = {
448899,
},
["[DNT] Unseeming Shift Cosmetic - 20"] = {
448917,
},
["Potencialização da Vela"] = {
448918,
},
["Velachama"] = {
448919,
},
["Maravilha dos Olhos Arregalados"] = {
448924,
},
["Sombra da Dúvida"] = {
448934,
},
["Chapéu de Estimação"] = {
448937,
448938,
454301,
},
["Sombra Agrilhoada"] = {
448939,
},
["Cria de Beledar"] = {
448941,
},
["Carregar Barril de Cinzagris"] = {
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
["Lince Imperial Rubro"] = {
448978,
},
["Lince Imperial Inabalável"] = {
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
["Ressonância do Glifo de Pilotagem Aérea"] = {
448988,
},
["Coletar Magia"] = {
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
["Purgar Desaparecer"] = {
449002,
},
["Luz Radiante"] = {
449026,
449027,
449042,
449073,
449215,
449498,
449528,
449570,
449684,
449686,
449720,
449722,
451096,
453862,
453864,
465366,
471458,
1246136,
1246137,
1246138,
1263762,
1267096,
1267097,
1267110,
},
["<DNT> Channel Shield"] = {
449028,
},
["[DNT] Wax Giant Cosmetics"] = {
449030,
},
["Jogar Carrinho de Mão"] = {
449032,
},
["[DNT] Jaina Ice Beam"] = {
449035,
},
["Reparos Urgentes"] = {
449036,
},
["Trishi"] = {
449046,
},
["[DNT] Waxy Goo Aura Big"] = {
449052,
},
["Evocar Fosso Sacrificial - Lançador"] = {
449054,
},
["Evocar Fosso Sacrificial - Longo Alcance"] = {
449057,
},
["Evocar Fosso Sacrificial - Corpo a Corpo"] = {
449058,
},
["Evocar Fosso Sacrificial - Chefe Pessoal"] = {
449060,
},
["[DNT] Cosmetic - Thick Chains - Left Hand"] = {
449063,
},
["Butim"] = {
449066,
},
["[DNT] Cosmetic - Thick Chains - Right Hand"] = {
449067,
},
["Pavio Fulgurante"] = {
449071,
449089,
},
["Evocar Zangão"] = {
449074,
449077,
458273,
458274,
},
["[DNT] Iceberg Aura (RPS)"] = {
449075,
},
["Lançar Redes!"] = {
449385,
449387,
449388,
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
["Disparar Balista!"] = {
449087,
449105,
},
["Perícia Aguçada"] = {
449091,
},
["Empurrar No Lugar"] = {
449101,
},
["Arsenal: Lâminas Oceanatas de Quel'Serrar"] = {
449103,
},
["Arsenal: Lâminas Flamanatas de Quel'Serrar"] = {
449104,
},
["Barril de Cerveja Delicado"] = {
449106,
},
["Florescer da Artesania"] = {
449108,
},
["Batida do Carregador"] = {
449110,
},
["Tenacidade Forjada"] = {
449115,
},
["[DNT] Giant Robot Coming Through (RPS)"] = {
449119,
},
["Sabre-de-guerra Kor'kron"] = {
449126,
},
["Quebra do Barril"] = {
449127,
},
["Sabre-de-guerra da Rocha Negra"] = {
449132,
},
["[DNT] Nerubian - Carry Empty Extractor Bulb"] = {
449134,
},
["Açoite Impiedoso"] = {
449135,
449136,
449139,
},
["Lobo de Guerra Sentinela"] = {
449140,
},
["Defensor do Santuário de Goldrinn"] = {
449141,
},
["Lobo de Guerra Kaldorei"] = {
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
["Fogo + Fumaça + Som"] = {
449147,
},
["Coleta de Pertences de Terrano"] = {
449150,
},
["[DNT] Despawn Candlefly Mount"] = {
449151,
},
["Protocolo de Extermínio"] = {
449155,
449157,
453611,
453612,
},
["Estouro do Carregador"] = {
449156,
},
["Interpretando"] = {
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
["Memórias de Azeroth"] = {
449161,
},
["Graça da Máquina"] = {
449163,
},
["Cinco Vezes Mais Recompensas"] = {
449164,
},
["Desafio Mítico"] = {
449166,
},
["Definir Nível da Pedra-chave: 2"] = {
449168,
1289311,
},
["Assistindo à Aula"] = {
449170,
},
["Definir Nível da Pedra-chave: 6"] = {
449171,
},
["[DNT] Spawn Cosmetic"] = {
449172,
456053,
1268854,
1295937,
},
["Worgli, o Apreensivo"] = {
449173,
},
["Definir Nível da Pedra-chave: 4"] = {
449174,
},
["Definir Nível da Pedra-chave: 5"] = {
449175,
},
["Definir Nível da Pedra-chave: 7"] = {
449176,
},
["Definir Nível da Pedra-chave: 8"] = {
449177,
},
["Forja Interna"] = {
449178,
},
["Definir Nível da Pedra-chave: 9"] = {
449179,
},
["Definir Nível da Pedra-chave: 3"] = {
449180,
},
["Espírito de Ursoc"] = {
449182,
},
["Instintos da Garra"] = {
449184,
},
["História do Bosque"] = {
449185,
},
["Ilha de Dorn - Lançador"] = {
449186,
},
["Ilha de Dorn - Corpo a Corpo"] = {
449187,
},
["Ilha de Dorn - Longo Alcance"] = {
449188,
},
["Pele de Carvalho"] = {
449191,
},
["Esporos Aromáticos"] = {
449192,
},
["Forma Fluida"] = {
449193,
},
["Evoca Ilhas de Dorn - Chefe Pessoal"] = {
449194,
},
["Bolha Preciosa"] = {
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
["[DNT] finish Investigating pt. 3"] = {
449226,
},
["[DNT] Waves"] = {
449227,
},
["Larvas"] = {
449229,
},
["[DNT] Backflip Override Aura"] = {
449232,
},
["Presas Cáusticas"] = {
449235,
449236,
},
["[DNT] Backflip Override Aura Cancel"] = {
449237,
},
["Maestria em Transmutação de Khaz Algar"] = {
449238,
449949,
449950,
},
["Dagran - Para o Veio das Sombras - Aceitar Missão"] = {
449241,
},
["Ativar Objeto - Aberto"] = {
449244,
449338,
449360,
462870,
},
["Florescer Tóxico"] = {
449245,
},
["[DNT]Spiderling Ping Spell"] = {
449247,
},
["Arathi Captive Name Override [DNT]"] = {
449253,
},
["Reivindicação Entrópica"] = {
449254,
},
["Chamado da Aliança"] = {
449256,
},
["Trompete de Recruta"] = {
449257,
},
["Velha Toupeira Rufo"] = {
449258,
},
["[PH] MoleMount (Gray Skin, Purple Saddle, Teeth Tusks, Nose Base)"] = {
449260,
},
["Remoção"] = {
449262,
1301696,
1310740,
},
["[PH] MoleMountBasic (Yellow Skin, Blue Saddle, Teeth Rodent, Nose Large Pointed)"] = {
449265,
},
["Rinolama Carmesim"] = {
449269,
},
["[PH] MoleMountBasic (Blue Skin, Purple Saddle, Teeth Tusks, Nose Base)"] = {
449271,
},
["Cobertura Venenosa"] = {
449273,
},
["Fire Wall Visual [DNT]"] = {
449274,
},
["Potencialização Nascente"] = {
449275,
},
["Urru"] = {
449280,
},
["[PH] MoleMountBasic (Green Skin, Black Saddle, Teeth Tusks, Nose Star)"] = {
449283,
},
["Signo de Nortúndria Desgastado"] = {
449284,
},
["Cuspe Digestivo"] = {
449285,
456910,
471176,
1217441,
1217446,
1217526,
1236643,
1239793,
},
["Mannyzinho"] = {
449286,
},
["Cascata de Mana"] = {
449293,
449314,
449322,
},
["Carregando Suprimentos: Solo de Rak-Ush Nitrogenado"] = {
449294,
},
["[DNT] Carrying Supplies, Interrupted"] = {
449296,
449548,
449552,
},
["Debatimento Descontrolado"] = {
449298,
449321,
449451,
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
["Sombras da Tribulação"] = {
449318,
},
["[DNT]Toxic Egg Sac"] = {
449320,
},
["Explosão Química"] = {
449323,
464485,
},
["[DNT] Player Control - Aura - Force Visage Form - Dracthyr"] = {
449328,
},
["Um Mero Contratempo"] = {
449330,
449336,
460565,
1246023,
},
["Édito do Vigor"] = {
449340,
},
["Édito da Diligência"] = {
449341,
},
["Édito da Regeneração"] = {
449342,
},
["Édito da Raiva"] = {
449343,
},
["[DNT] Thread - Stat Upgrade - Visual"] = {
449345,
452255,
},
["Graça da Máquina - Dano do Impacto"] = {
449348,
},
["Execução Solfúria"] = {
449349,
},
["Salto do Portal do Caos"] = {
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
["Colocando Peitoral e Caixa Ignitora"] = {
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
["Fantasia de Thrall"] = {
449364,
},
["Esvaziar Convés!"] = {
449365,
449368,
},
["Entocador Rosado"] = {
449369,
},
["Sangue e Trovão!"] = {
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
["Códice dos Andassol"] = {
449382,
},
["Sede de Jornada"] = {
449383,
},
["Ascended Add Name Override [DNT]"] = {
449384,
},
["Fermentalização Sinergética"] = {
449386,
},
["[DNT] Name Override: Berrund"] = {
449389,
},
["Incandescência Gloriosa"] = {
449394,
451073,
451223,
},
["Fantasia de Illidan"] = {
449395,
1253947,
},
["Você não Está Preparado"] = {
449396,
},
["[DNT] Stormriders Despawn"] = {
449401,
},
["[DNT] Stormriders Fade"] = {
449402,
},
["Predador de Mascotes"] = {
449403,
},
["[DNT] Stormriders Trigger Fade"] = {
449404,
},
["Vignette Chest Spawn (DNT)"] = {
449405,
},
["Trompa de Guerra de Recruta"] = {
449406,
},
["Chamado da Horda"] = {
449407,
},
["[DNT] Spy Trail"] = {
449408,
},
["Patuá da Fera Subterrânea"] = {
449410,
449710,
},
["Ejeção Incendiária"] = {
449411,
451492,
},
["Saborear o Momento"] = {
449412,
},
["Agnolito de Ardósia"] = {
449415,
},
["Agnolito Pelumbro"] = {
449416,
},
["Agnolito de Xisto"] = {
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
["Teleporte para Scolomântia"] = {
449424,
},
["Teleporte para o Monastério Escarlate"] = {
449428,
},
["[DNT] Player Mounts Shraubendre - 10"] = {
449442,
},
["Ímpeto Derretido"] = {
449444,
449446,
449448,
449449,
449470,
449471,
},
["[DNT] \"Here's the Plan\" - Faerin Wearing Shield"] = {
449445,
},
["Parte-coração"] = {
449447,
},
["[DNT] Boss Cave Effect Aura"] = {
449450,
},
["Ninguém Segura o Amor"] = {
449452,
449453,
449459,
},
["Coração Roubado"] = {
449454,
},
["[DNT] Missing Object Gold Aura"] = {
449458,
},
["[DNT] Investigation Prompt"] = {
449460,
},
["Colocando..."] = {
449461,
1283828,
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
["Morcevil do Gladiador Forjado"] = {
449466,
},
["Coração Despedaçado"] = {
449469,
449476,
},
["Fungante Arisco"] = {
449472,
},
["Fuçar"] = {
449473,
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
["Centelha Incandescente"] = {
449474,
},
["Nariguim"] = {
449475,
},
["Touperito"] = {
449477,
},
["Bem me Quer"] = {
449480,
},
["Mal me Quer"] = {
449481,
},
["[DNT] Boss Room Area Aura"] = {
449482,
},
["Poça de Centelhas Incandescentes"] = {
449483,
},
["(DNT) Kill Credit: Nerubian Flyer Taken (MA)"] = {
449491,
},
["Carregando Suprimentos: Biscoitos de Bichos Matadores"] = {
449493,
},
["Carregando Suprimentos: Mapas do Levantamento não Redigidos"] = {
449500,
},
["Aglomerado do Místico Fungoriano"] = {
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
["Serviço de Retorno de Nostwin"] = {
449508,
449510,
1225968,
1225969,
},
["Ferrão Fervente de Cinzalenha"] = {
449511,
},
["[DNT] Remove Mirror"] = {
449512,
},
["Pica-fogo Brasamel"] = {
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
["Teleporte para o Trono do Conhecimento"] = {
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
["Encadeamento Incandescente"] = {
449535,
},
["Pronto para o Bote"] = {
449537,
449538,
},
["[DNT]Ping Nearby Worms"] = {
449539,
},
["Gancho Sangrento do Caçador das Profundezas"] = {
449541,
449877,
449885,
449886,
},
["[DNT] Player Detection Aura"] = {
449544,
},
["Investida Peçonhenta"] = {
449545,
449546,
},
["Carregando Suprimentos: Canela de Kobyss Salgada"] = {
449547,
},
["Bezerro Almiscarado"] = {
449550,
},
["[DNT] Cosmetic Bottle Throw"] = {
449557,
1227674,
},
["Incendiar o Futuro"] = {
449558,
},
["Meteorito"] = {
449559,
449560,
449562,
449569,
456137,
456139,
},
["Dardo Envenenado Nerubiano"] = {
449563,
449892,
},
["Chamas Restauradoras"] = {
449564,
},
["Filetar"] = {
449567,
},
["Plantas Mercuriais"] = {
449571,
},
["Plantas Agourentas"] = {
449572,
},
["Coalescência Mercurial"] = {
449573,
},
["Coalescência Agourenta"] = {
449574,
},
["Coalescência Volátil"] = {
449575,
},
["Carregando Suprimentos: Tora de Larvas"] = {
449576,
},
["Indumentária: Cabideiro do Aspirante Desenterrado"] = {
449577,
449755,
449773,
},
["Incubação Deliberada"] = {
449578,
},
["Talentos Heroicos"] = {
449579,
},
["Carregando Suprimentos: Sedabélica Contrabandeada"] = {
449580,
},
["Incubação Temerária"] = {
449581,
449593,
449594,
449595,
},
["Mais Leve Que o Ar"] = {
449582,
449586,
449590,
449609,
},
["Carregando Suprimentos: Material de Chantagem Caluniosa"] = {
449583,
},
["Corte Profundo"] = {
449584,
449585,
},
["Indumentária: Cabideiro do Gladiador Desenterrado"] = {
449588,
},
["Carregando Suprimentos: Pó Nutritivo de Octofruta"] = {
449589,
},
["Carregando Suprimentos: Acessórios de Carapaça Modular"] = {
449591,
},
["Web State VFX [DNT]"] = {
449592,
449652,
449656,
},
["Esferomancia"] = {
449596,
},
["Estripar e Trinchar"] = {
449604,
},
["Carregando Suprimentos: Geradores de Acasos Poliédricos"] = {
449605,
},
["Carregando Suprimentos: \"Peças de Cerâmica\" (INFLAMÁVEL)"] = {
449607,
},
["Carregando Suprimentos: Registros da Estalagem com Notas"] = {
449608,
},
["Carregando Suprimentos: Criação de Sanguessugas"] = {
449611,
},
["Carregando Suprimentos: Rédeas de Brutossauro"] = {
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
["Memória de Al'ar"] = {
449619,
},
["Ensinamentos de Necrólito"] = {
449620,
450563,
},
["Combinar Memórias"] = {
449621,
449623,
449628,
},
["Redeglota"] = {
449622,
},
["Anátema Anímico"] = {
449624,
450538,
},
["Serpentinha do Imperador Astral"] = {
449626,
},
["Aula de Debilitação"] = {
449627,
},
["Fervor do Demoníaco"] = {
449629,
},
["Ceifa Perversa"] = {
449631,
449826,
},
["Gravando Memória"] = {
449632,
},
["Vontade de Sataiel"] = {
449637,
},
["Memórias Infusas"] = {
449639,
},
["Swarm Area Trigger Visual [DNT]"] = {
449641,
},
["Fúria Selvagem"] = {
449645,
449646,
},
["Bomba do Cerco de Fogo"] = {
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
["Destruidor do Caos"] = {
449664,
},
["[DNT] Hold + Repair Titan Projector"] = {
449665,
},
["Óleo de Armas Ancestrais"] = {
449666,
451302,
451437,
463198,
},
["Spider wearing Bucket Hat [DNT]"] = {
449683,
},
["Maça Derretida"] = {
449687,
457539,
},
["[DNT] 11.0 Z1 - Guarding Against Quest Cheaters (RPS)"] = {
449688,
},
["Rastro Derretido"] = {
449689,
451965,
},
["Golpe Cortante Duplo"] = {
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
["[DNT] Summon - Done"] = {
449694,
},
["[DNT] Maintain Summons - Done"] = {
449695,
},
["Onda de Pavor Devastadora"] = {
449696,
449774,
},
["Lâminas Imbuídas"] = {
449697,
},
["Ferida Envenenada"] = {
449698,
},
["Amigos na Escuridão"] = {
449703,
},
["Ferida Caótica"] = {
449705,
449732,
},
["Servidão Eterna"] = {
449707,
},
["Sinaleiro do Enxame"] = {
449711,
449713,
449716,
},
["Teias do Abdutor"] = {
449712,
},
["Alimentando Larva"] = {
449714,
449717,
449728,
},
["Evocação da Caixa de Ferramentas"] = {
449718,
},
["Proteção do Guarda da Tempestade"] = {
449721,
449724,
},
["[DNT] Hitsquad Summon"] = {
449723,
449725,
449727,
449760,
},
["Clarão de Flamaluz"] = {
449726,
},
["Destruir Casulo"] = {
449730,
449745,
449746,
449748,
449749,
},
["Espasmos de Fome"] = {
449733,
449751,
449754,
449757,
449758,
},
["Erupção Ácida"] = {
449734,
452806,
462555,
},
["Liberação do Cano"] = {
449761,
},
["Comer Grama"] = {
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
["Emboscada Tóxica"] = {
449776,
449786,
},
["(DNT) Elemental Aura"] = {
449779,
},
["[DNT]Summon Worm"] = {
449787,
},
["Treinamento de Vermes"] = {
449789,
},
["Coalescência Cristalina"] = {
449792,
},
["Alma Suculenta"] = {
449793,
},
["Glintwick Candle Gems [DNT]"] = {
449794,
},
["Escalar"] = {
449796,
449802,
465806,
465814,
466610,
466611,
466613,
468800,
1215418,
},
["Estilhaço Skarmorak"] = {
449799,
},
["Halo Divino"] = {
449806,
},
["Durapaça Olho-de-rubi"] = {
449807,
},
["Belicasco de Rak-Ush"] = {
449808,
},
["Durapaça Verde"] = {
449809,
},
["Durapaça Castanha"] = {
449810,
},
["Rezar Para a Chama"] = {
449812,
449845,
},
["Areia Abrasiva"] = {
449815,
},
["Chamada de Emergência"] = {
449817,
449818,
449829,
449831,
},
["[DNT] Shadow Power Suit Death"] = {
449819,
},
["Poder Brutal"] = {
449821,
},
["Ataque Turbinado"] = {
449828,
},
["Salta-selva do Explorador"] = {
449833,
},
["Torrente Fervente"] = {
449834,
449835,
},
["[DNT] Volatile Fuel Barrel Smoke"] = {
449841,
},
["Bate-papo"] = {
449846,
449870,
449872,
449972,
1250558,
},
["Random Lightning Visual Effect"] = {
449847,
},
["Impaling Spike Visual"] = {
449850,
},
["Runa de Passagem do Inferninho"] = {
449854,
},
["Evento se os dois objetivos forem concluídos."] = {
449855,
},
["Lançar MM + Renome"] = {
449863,
},
["Lançar Recuo"] = {
449866,
},
["Carregando Mercadorias Arathi"] = {
449867,
449868,
},
["Compressão de Energia"] = {
449874,
},
["[DNT] 11.0 Z1 - Max Level - 12 - Teleport to Start"] = {
449875,
},
["Raio Carregado de Jade"] = {
449878,
},
["Barragem Venenosa"] = {
449888,
449889,
},
["Instinto Predatório"] = {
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
["Horizonte Obscurecido"] = {
449912,
},
["[DNT] Cosmetic - Black Cloud, Desaturate, Vertex - Geode (HCR)"] = {
449918,
},
["Caos Rebrilhante"] = {
449938,
},
["Apocalipse Ácido"] = {
449940,
449943,
449944,
449945,
449959,
449962,
},
["Instruções Crípticas"] = {
449946,
449948,
},
["Realinhamento de Convergência e Divergência do Nexus"] = {
449947,
},
["(DNT) Arcane Puzzle Solved"] = {
449951,
},
["Emissão Errante de Manaforja"] = {
449952,
462341,
},
["Cristal Arcano"] = {
449953,
},
["Transmissão Etérea"] = {
449954,
},
["Discussion - Available to Talk (DNT)"] = {
449955,
},
["Set Partner Var (DNT)"] = {
449956,
},
["Corte Fresco"] = {
449960,
},
["Táticas Demoníacas Aprimoradas"] = {
449961,
453800,
},
["[DNT] Ride Trap Vehicle"] = {
449963,
},
["Seta do Pântano"] = {
449965,
470582,
},
["Corda de Resgate"] = {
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
["Energia de Anub'arash"] = {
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
["Reiniciar Aura de Contador de Farpas"] = {
449989,
},
["[DNT]Raid Boss Conversation"] = {
449991,
},
["Semblante Corrompido"] = {
449992,
},
["Estouro Aguilhoante"] = {
449993,
},
["Explosão Sinfônica"] = {
450003,
},
["Centelha dos Magos"] = {
450004,
453898,
453911,
453912,
453925,
454016,
},
["Energia da Fia-novelo Takazj"] = {
450008,
},
["Evocar Profundezas Enlouquecedoras - Longo Alcance"] = {
450016,
},
["Evocar Profundezas Enlouquecedoras - Corpo a Corpo"] = {
450017,
},
["Evocar Profundezas Enlouquecedoras - Lançador"] = {
450018,
},
["Evocar Profundezas Enlouquecedoras - Chefe Pessoal"] = {
450019,
},
["Normalizando Transportador de Energon para o Mecaplex"] = {
450025,
},
["Esmagamento de Cristal"] = {
450037,
1251532,
},
["Zumbidor de Mel Voraz"] = {
450038,
456830,
469579,
},
["Salto Rasteiro"] = {
450039,
450045,
450061,
},
["Explosão de Entranhas"] = {
450055,
},
["Lançar Exploração: Ilha de Dorn"] = {
450056,
},
["[DNT] Clear Webs"] = {
450057,
464579,
},
["Lançar Exploração: Fosso Ressonante"] = {
450058,
},
["Lançar Exploração: Pouso Santo"] = {
450059,
},
["Lançar Exploração: Azj-Kahet"] = {
450060,
},
["Lançar Teatro"] = {
450062,
},
["Lançar Fungar"] = {
450063,
},
["Lançar Semeando a Luz"] = {
450064,
},
["Notoriedade"] = {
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
["Garra das Profundezas"] = {
450082,
450087,
},
["Maldição da Entropia"] = {
450095,
},
["Angústia Manifesta"] = {
450096,
454556,
},
["Sincronizar Gema Prismática"] = {
450099,
},
["[DNT] AFK Aura"] = {
450112,
},
["[DNT] Summon Fog Creature"] = {
450117,
},
["Golpe Sombrio de Nx"] = {
450119,
},
["[DNT] Summon Loader"] = {
450120,
},
["Ofensiva Tempestuosa"] = {
450121,
450124,
},
["[DNT] Player Mounts Shraubendre - 15"] = {
450123,
},
["Rajada de Peçonha"] = {
450125,
450126,
450127,
450764,
},
["Desolação Entrópica"] = {
450129,
},
["Visgo Seboso"] = {
450130,
},
["Protocolos Inerciais"] = {
450139,
},
["Talho Gélido de Vx"] = {
450151,
450158,
450340,
},
["Carga do Charcaçal"] = {
450153,
450177,
450178,
},
["Reflexos Acelerados"] = {
450154,
450156,
},
["[DNT] Blocking Aura"] = {
450160,
},
["Limpar Sobreposição de Nome de ZZ-01-47 ao Abandonar"] = {
450164,
},
["[DNT]Generic Power Bar Color - Rage"] = {
450167,
450168,
},
["Ressonância da Alma do Mundo"] = {
450173,
},
["Convicção Radiante"] = {
450179,
},
["[DNT] Generic Power Bar Color - Rage"] = {
450181,
},
["Salto Borbulhante"] = {
450182,
450186,
468003,
},
["Alinhamento Maior"] = {
450184,
},
["Bote Dilacerante"] = {
450196,
450200,
450205,
},
["Munições Etéreas"] = {
450206,
454004,
},
["Amplificação Estelar"] = {
450212,
450214,
},
["Liga de Núcleo"] = {
450216,
},
["Liga Carregada"] = {
450217,
},
["Liga Santificada"] = {
450218,
},
["Liga de Garraférrea"] = {
450219,
},
["Escarpes Semperforja"] = {
450220,
},
["Peitoral Semperforja"] = {
450221,
},
["Correão Semperforja"] = {
450222,
},
["Defensor Semperforja"] = {
450223,
},
["Elmo Semperforja"] = {
450224,
},
["Coxotes Semperforja"] = {
450225,
},
["Avambraços Semperforja"] = {
450226,
},
["Brafoneiras Semperforja"] = {
450227,
},
["Manoplas Semperforja"] = {
450228,
},
["Apunhalador Semperforja"] = {
450229,
},
["Adaga Semperforja"] = {
450230,
},
["Espada Longa Semperforja"] = {
450231,
},
["Glaive de Guerra Semperforja"] = {
450232,
},
["Maça Semperforja"] = {
450233,
},
["Machadão Semperforja"] = {
450234,
},
["Bagateira Carregada"] = {
450235,
},
["Acha Rúnica Carregada"] = {
450236,
},
["Quebra-fuça Carregado"] = {
450237,
},
["Espadão Carregado"] = {
450238,
},
["Alabarda Carregada"] = {
450239,
},
["Esmagador Carregado"] = {
450240,
},
["Invocador Carregado"] = {
450241,
},
["Fatiador Carregado"] = {
450242,
},
["Passos Santificados"] = {
450245,
455211,
455212,
455214,
},
["Baluarte de Beledar"] = {
450246,
457591,
457592,
457593,
},
["Estilete Sifonante"] = {
450250,
453573,
458624,
458630,
},
["Estilete de Garraférrea"] = {
450251,
},
["Punhal de Garraférrea"] = {
450252,
},
["Espada de Garraférrea"] = {
450253,
},
["Soqueira de Garraférrea"] = {
450254,
},
["Maça Grande de Garraférrea"] = {
450255,
},
["Machado de Garraférrea"] = {
450256,
},
["Machado Grande de Garraférrea"] = {
450257,
},
["Escarpes de Placa do Dragador"] = {
450258,
},
["Peitoral de Placa do Dragador"] = {
450259,
},
["Correão Desenvolvido do Dragador"] = {
450260,
},
["Defensor Desenvolvido do Dragador"] = {
450261,
},
["Elmo Desenvolvido do Dragador"] = {
450262,
},
["Coxotes Desenvolvidos do Dragador"] = {
450263,
},
["Avambraços de Placa do Dragador"] = {
450264,
},
["Brafoneiras Desenvolvidas do Dragador"] = {
450265,
},
["Manoplas Desenvolvidas do Dragador"] = {
450266,
},
["Gadanha Competente"] = {
450267,
},
["Picareta Competente"] = {
450268,
},
["Faca de Esfolamento Competente"] = {
450269,
},
["Conjunto de Agulhas Competente"] = {
450270,
},
["Faca do Coureiro Competente"] = {
450271,
},
["Jogo de Ferramentas do Coureiro Competente"] = {
450272,
},
["Martelo do Ferreiro Competente"] = {
450273,
},
["Caixa de Ferramentas do Ferreiro Competente"] = {
450274,
},
["Gadanha do Artífice"] = {
450275,
},
["Picareta do Artífice"] = {
450276,
},
["Faca de Esfolamento do Artífice"] = {
450277,
},
["Conjunto de Agulhas do Artífice"] = {
450278,
},
["Faca do Coureiro Artífice"] = {
450279,
},
["Jogo de Ferramentas do Coureiro Artífice"] = {
450280,
},
["Martelo do Ferreiro Artífice"] = {
450281,
},
["Caixa de Ferramentas do Ferreiro Artífice"] = {
450282,
},
["Martelo do Mestre Terrano"] = {
450283,
},
["Estrutura Forjada"] = {
450284,
},
["Pedra de Amolar Garraférrea"] = {
450285,
},
["Lamipetra Garraférrea"] = {
450286,
},
["Contrapeso Garraférrea"] = {
450287,
},
["Estrutura Ajustável"] = {
450288,
},
["Estrutura Temperada"] = {
450289,
},
["Martelo de Consertos Forjado no Âmago"] = {
450291,
455531,
},
["Chave-mestra Forjada no Âmago"] = {
450292,
455532,
},
["Viveiro"] = {
450294,
450305,
450315,
473232,
},
["Monastério"] = {
450295,
450306,
450316,
},
["Kobold"] = {
450296,
450307,
450317,
},
["[DNT] Rescue Rope Ping"] = {
450298,
1289677,
},
["[DNT] Rescue Rope Beam"] = {
450299,
1289725,
},
["Cidade das Tramas"] = {
450301,
450309,
450320,
},
["Hidromelaria Cinzagris"] = {
450302,
450310,
450321,
},
["Ara-Kara"] = {
450303,
450311,
450322,
},
["Máquina do Despertar"] = {
450314,
},
["Chefe Mundial + Raros"] = {
450326,
},
["Raide Normal"] = {
450328,
},
["Raide Heroico"] = {
450329,
},
["Embalo Atropelante"] = {
450334,
450335,
450342,
},
["Trama Régia"] = {
450337,
450341,
},
["Lançavela"] = {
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
["Sem Olhar Para Trás"] = {
450373,
451447,
},
["Disparos Extrapolados"] = {
450374,
},
["Precisão de Sentinela"] = {
450375,
},
["Soltar e Recarregar"] = {
450376,
},
["Atilho"] = {
450378,
450845,
},
["Pulso Revigorante"] = {
450379,
451173,
},
["Olhos Fechados"] = {
450381,
},
["Arsenal Sinfônico"] = {
450383,
451194,
},
["Wounded Militia Despawn Timer [DNT]"] = {
450396,
},
["Lâmina Impiedosa"] = {
450400,
},
["+20 de Pescaria de Khaz Algar"] = {
450401,
},
["Torceverme Sussurrante"] = {
450402,
},
["[DND] Talk"] = {
450413,
},
["Aura de Atraso"] = {
450414,
},
["Kill Credit: Warding Shadelings [DNT]"] = {
450415,
},
["Inspiração Umbrática"] = {
450418,
450419,
},
["[DNT] Puzzle Indicator Light Aura"] = {
450420,
450422,
450423,
},
["Gotejamento Viscoso"] = {
450424,
450425,
450439,
},
["Proficiência em Chi"] = {
450426,
},
["Instintos Marciais"] = {
450427,
},
["Salva de Saliva"] = {
450428,
450430,
},
["Ascensão Final"] = {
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
["Garras Peçonhentas"] = {
450441,
450442,
1269136,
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
["Paz e Prosperidade"] = {
450448,
},
["Carapaça Regenerativa"] = {
450449,
},
["Arremetida Selvagem"] = {
450450,
},
["Patada Esmagadora"] = {
450451,
455305,
},
["Rugido Tectônico"] = {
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
["Suéter Quentinho de Véu de Inverno"] = {
450467,
450525,
450649,
},
["Turma do Bate-bate"] = {
450468,
450549,
450555,
450556,
450557,
450562,
450768,
},
["Conjunto de Armas do Papai Inverno"] = {
450470,
450679,
450771,
},
["Conjunto do Trenzinho Veloz"] = {
450471,
},
["Arsenal: Clava da Flor do Inferno"] = {
450472,
},
["Arsenal: Martelo da Flor do Inferno"] = {
450474,
},
["Arsenal: Faca da Flor do Inferno"] = {
450475,
},
["Arsenal: Varinha da Flor do Inferno"] = {
450476,
},
["Arsenal: Arma de Haste da Flor do Inferno"] = {
450477,
},
["Arsenal: Escudo da Flor do Inferno"] = {
450478,
},
["Arsenal: Cajado da Flor do Inferno"] = {
450479,
},
["Arsenal: Arco da Flor do Inferno"] = {
450481,
},
["Arsenal: Glaive de Guerra da Flor do Inferno"] = {
450482,
},
["Arsenal: Espada da Flor do Inferno"] = {
450484,
},
["Arsenal: Montante da Flor do Inferno"] = {
450485,
},
["Arsenal: Machado da Flor do Inferno"] = {
450486,
},
["Arsenal: Galho da Flor do Inferno"] = {
450487,
},
["Béééé!"] = {
450488,
450490,
},
["11.0 Delves - Order of Night - NPCs Interact - Ad on Aura - Raise Fist and Kneel (Hufton)"] = {
450489,
},
["Levantando Pedra"] = {
450491,
},
["Channel: LootHold [DNT]"] = {
450494,
},
["[DNT] Rock Jump Knockback"] = {
450498,
},
["Cusparada Debilitante"] = {
450505,
472128,
},
["Aspecto da Harmonia"] = {
450508,
450521,
450526,
450531,
450567,
450711,
450763,
450769,
},
["Raiva Rodopiante"] = {
450513,
450515,
},
["Alcance do Vento"] = {
450514,
},
["Rede do Pescador"] = {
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
["Agilidade Expansiva"] = {
450520,
},
["Despedaçar Realidade"] = {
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
["Evocar Golens de Controle Remoto"] = {
450542,
},
["Égide Enredada"] = {
450546,
},
["Ao Aceitar Missão - Freyalenha - Ao Aceitar - Q2"] = {
450547,
},
["Passo de Jade"] = {
450552,
450553,
},
["Harmonia dos Céus"] = {
450558,
},
["Bomba do Foguim"] = {
450565,
452712,
452713,
},
["Chamar Terror da Teia"] = {
450568,
457949,
472002,
472158,
472159,
},
["Fluxo de Chi"] = {
450569,
450571,
450572,
450574,
450581,
450584,
450586,
},
["Terror da Teia"] = {
450573,
450575,
450578,
450592,
465878,
},
["Essência do Espírito"] = {
450595,
450596,
},
["Ejeção de Excreções"] = {
450605,
},
["Bala do Kano"] = {
450611,
452707,
452708,
},
["Pavio Flamejante"] = {
450613,
450616,
450619,
},
["Rajadas de Golpes"] = {
450615,
470670,
1309590,
1309591,
1309605,
1309621,
1309625,
},
["Rajada de Golpes"] = {
450617,
450620,
451250,
},
["Foguete do Moringa"] = {
450621,
452718,
452719,
},
["Arte Veloz"] = {
450622,
450627,
},
["Peça Concluída"] = {
450623,
},
["Escudo de Entropia"] = {
450628,
},
["Determinação Celestial"] = {
450638,
},
["Toxified Veins"] = {
450660,
},
["Reação Cáustica"] = {
450661,
},
["Runas Rompentes"] = {
450677,
450861,
450862,
450863,
},
["Farpas Serrilhadas"] = {
450681,
450710,
450712,
450714,
},
["Usando Balde de Minério"] = {
450683,
},
["Attack Duel [DNT]"] = {
450694,
},
["KCtP: Citizen Interviewed Tally [DNT]"] = {
450695,
},
["\"Os 50 Versos da Resiliência\""] = {
450696,
},
["\"Os 50 Versos da Radiância\""] = {
450699,
},
["Resiliência Interior"] = {
450706,
},
["Fúria Focalizada"] = {
450707,
},
["Proteção da Devoção"] = {
450719,
},
["Radiância Interior"] = {
450720,
},
["Ira da Devoção"] = {
450721,
},
["Dinamipotência"] = {
450726,
458302,
},
["Efusão de Raios"] = {
450729,
},
["Rocha Ígnea"] = {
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
["Escaldar"] = {
450746,
},
["[DNT] Kill Credit: Readying"] = {
450765,
},
["Seta de Mel"] = {
450766,
},
["Biscoito do Sobrevivencialista"] = {
450770,
},
["Patrulha"] = {
450772,
450839,
450841,
},
["Água Purificada do Sobrevivencialista"] = {
450774,
},
["Sistema de Imersão - Tesouro Saqueado"] = {
450776,
},
["[DNT] Haimaz Dismount Ladder"] = {
450778,
},
["Jorro Giratório"] = {
450779,
450785,
450788,
450797,
450799,
},
["Cheer [DNT]"] = {
450780,
},
["Golpe Com a Pá"] = {
450781,
},
["Trenzinho de Ligeirinho"] = {
450782,
450803,
},
["Lançamento de Perfume"] = {
450783,
450784,
450791,
},
["Salva de Cinzatóxica"] = {
450786,
},
["[DNT] Ore stack cast visuals"] = {
450787,
},
["Seta Entrópica"] = {
450790,
450792,
450795,
1254928,
},
["Poção de Cura do Sobrevivencialista"] = {
450794,
},
["Poção de Mana do Sobrevivencialista"] = {
450802,
},
["Chama Rápida"] = {
450807,
},
["Espingarda-foguete do Cavalgante Vermelho"] = {
450809,
450815,
450816,
450829,
},
["Pena Cinzenta"] = {
450813,
},
["Lancetar Mina"] = {
450817,
},
["Banho de Luz de Vela"] = {
450823,
},
["Umbrovisor de Patrulha do Vizir"] = {
450825,
},
["Ira do Fogo"] = {
450831,
453385,
},
["Hold Broom [DNT]"] = {
450833,
459530,
},
["Cicatriz Cósmica"] = {
450834,
},
["Umbrovisor de Patrulha do General"] = {
450837,
},
["Drenar Véu da Tempestade"] = {
450843,
},
["Umbrovisor de Patrulha da Fiandeira"] = {
450844,
},
["[DNT] Robot Approach Convo"] = {
450868,
},
["[DNT] Robot Takeoff Convo"] = {
450869,
},
["Gambito Harmônico"] = {
450870,
},
["11.0 Delves - Order of Night - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
450871,
},
["Espinhos Intermináveis"] = {
450872,
450873,
450886,
450887,
450898,
},
["Sinete do Priorado"] = {
450877,
},
["Travessia das Sombras"] = {
450878,
450879,
},
["See Chest (DNT)"] = {
450880,
},
["Fortalecido pela Luz"] = {
450882,
},
["Disparo de Ferracinza"] = {
450885,
},
["[DNT] Trigger Convos"] = {
450888,
450894,
},
["Estratagema Equilibrado"] = {
450889,
451508,
451514,
},
["Impacto do Queijo"] = {
450890,
},
["Jogar Queijo"] = {
450891,
},
["Grogue Interminável"] = {
450892,
},
["Veículo de Jogar Queijo"] = {
450893,
},
["Massuda"] = {
450895,
},
["[DNT] Conversation Auras"] = {
450896,
},
["Chamar a Colmeia"] = {
450899,
},
["Agarrão de Algas"] = {
450906,
},
["Tornado de Areia"] = {
450907,
},
["[DNT] Flap Upward Hint"] = {
450911,
},
["Caminho da Ressurgência"] = {
450912,
451084,
},
["Carapaça Infusa em Sangue"] = {
450914,
},
["Lasca de Luz Estilhaçante"] = {
450916,
450930,
},
["Aroma Fresco"] = {
450918,
1217574,
},
["11.0 Delves - Nerubian - NPCs Interact - Ad on Aura - OmniCast and Cower (Hufton)"] = {
450919,
},
["Luz Estilhaçante"] = {
450923,
450926,
450928,
},
["Agarrão da Montanha"] = {
450924,
450929,
451696,
},
["Ninhada Explosiva"] = {
450927,
},
["Spore Proc (DNT)"] = {
450932,
},
["Maldição do Mártir"] = {
450933,
},
["Pedágio da Perseguição"] = {
450939,
},
["Carga das Cinzas"] = {
450941,
450946,
450948,
450955,
},
["Definir Perícia de Todas as Profissões como 100"] = {
450951,
1260024,
},
["Jogue!"] = {
450953,
450954,
},
["Chão Chamuscado de Cinzas"] = {
450957,
},
["Especial do Troço"] = {
450959,
},
["[DNT] Drop 1 ore"] = {
450963,
},
["Caminho dos Mil Golpes"] = {
450965,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Player Detected - OUTSIDE POI 2. PING BACK TO VEHICLE"] = {
450966,
},
["11.0 Z2 - Max Level - CH3 - Q2 - OUTSIDE POI - Goblin Detect Kick"] = {
450967,
},
["Carrinho de Bate-bate"] = {
450968,
450971,
450975,
450977,
451012,
},
["Smash Crate [DNT]"] = {
450972,
},
["Vela Cospe-faísca"] = {
450974,
450995,
},
["Old God Aura to Boss"] = {
450976,
},
["Orgulho de Pandária"] = {
450979,
},
["Estilhaçar Existência"] = {
450980,
451016,
451080,
},
["Alto Impacto"] = {
450982,
451037,
451039,
},
["Proteger e Servir"] = {
450984,
},
["Linha de Frente"] = {
450985,
451058,
472743,
},
["Contra as Probabilidades"] = {
450986,
451061,
},
["Olho do Veterano"] = {
450987,
},
["Treinamento Eficiente"] = {
450989,
},
["Precisão Marcial"] = {
450990,
},
["Treinamento Preditivo"] = {
450992,
451230,
},
["Vigília Vigilante"] = {
450993,
451233,
},
["Sabedoria da Muralha"] = {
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
["Centelha dos Agouros Fraturada"] = {
450997,
},
["Feixe Subjugador"] = {
450998,
451001,
451004,
451005,
451010,
},
["Blazing Oil Summon [DNT]"] = {
450999,
},
["Cozinhando com as Golpeaço"] = {
451000,
451187,
452293,
},
["Óleo Fulgurante"] = {
451002,
},
["[DNT] Player Mounts Shraubendre - 11"] = {
451007,
},
["Influência do Orador Opressivo"] = {
451011,
},
["Clareza de Propósito"] = {
451017,
451181,
},
["[DNT] Kill Credit  - To Bridge Earth and Sky"] = {
451022,
},
["Força Sobrepujante"] = {
451024,
452225,
452333,
},
["[DNT] WQ Summon Skardyn T0"] = {
451025,
},
["Coletando Minério"] = {
451027,
},
["[DNT] Ping Haimaz"] = {
451028,
},
["Mantra da Tenacidade"] = {
451029,
},
["Mantra da Pureza"] = {
451036,
451253,
451452,
},
["Alma Arcana"] = {
451038,
453413,
1223522,
},
["Vigor do Tigre"] = {
451041,
},
["Rugido dos Céus"] = {
451043,
452701,
},
["Seta de Visgomel"] = {
451044,
},
["[DNT] Ore Timer Visual"] = {
451045,
},
["Dádiva da Generosidade"] = {
451046,
451051,
451054,
451056,
},
["[DNT] Dropped Ore Picked Up"] = {
451048,
},
["Veículo de Jogar Água"] = {
451053,
},
["Is Moving (DNT)"] = {
451059,
},
["Moving Check (DNT)"] = {
451062,
},
["Chapas do Mel"] = {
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
["Martelete Surekiano"] = {
451069,
451072,
451422,
451908,
},
["Raide LR"] = {
451081,
},
["Teias Entrópicas"] = {
451086,
},
["Delve Callout (DNT)"] = {
451087,
451088,
},
["Plantar Bomba Arathi"] = {
451091,
},
["Detonação da Bomba Arathi"] = {
451094,
},
["Derretendo"] = {
451095,
},
["Concha Sedosa"] = {
451097,
},
["Nova Pegajosa"] = {
451098,
},
["Fios Entrelaçantes"] = {
451099,
451100,
},
["Casulo Explosivo"] = {
451104,
451107,
},
["Raiva do Estrategista"] = {
451112,
},
["Sombra Solidificada"] = {
451114,
471662,
},
["Olhos de Immol'thar"] = {
451127,
},
["Descartar Fracotes"] = {
451130,
451131,
451702,
},
["Sobrecarga de Manutenção"] = {
451169,
},
["[DNT] Shadowvein Point Inn Area"] = {
451175,
},
["Reação Entrópica"] = {
451176,
},
["Estabilidade"] = {
451179,
},
["Pancada de 39,5 Toneladas"] = {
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
["Evocar Fogo 1"] = {
451191,
},
["Bicho-folha Marrom"] = {
451193,
},
["Desaparecimento do Fogo"] = {
451195,
},
["[DNT] Medium Stumble Periodic"] = {
451196,
},
["Sem Fogo"] = {
451197,
},
["[DNT] Heavy Stumble Periodic"] = {
451198,
},
["Relatório da Mestre Espiã"] = {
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
["Conduíte de Luz Estelar"] = {
451211,
},
["[DNT] Remove all stumbles"] = {
451212,
},
["Investida do Caos"] = {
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
["Invólucro de Chama Sombria"] = {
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
["Talho de Chama Sombria"] = {
451241,
},
["Acrescência Sombria"] = {
451248,
},
["Pandemônio Presente"] = {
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
["Surto Demoníaco"] = {
451258,
451263,
451266,
452402,
452416,
452435,
452443,
452449,
452452,
452462,
452463,
452489,
452491,
452492,
452493,
452499,
453323,
456641,
469995,
1238696,
1245496,
1245511,
1245514,
1245628,
1245630,
},
["Catalyzing Toxin"] = {
451260,
451282,
},
["Bota"] = {
451265,
},
["[DNT] Apply pickup trigger to dropped ore"] = {
451267,
},
["Holy Fire Flashbang - 1 [DNT]"] = {
451269,
},
["Pós-efeitos de Clarão de Fogo"] = {
451272,
451502,
},
["Toxina Concentrada"] = {
451278,
460804,
464640,
464736,
},
["Arma Surekiana"] = {
451279,
451283,
452055,
452056,
},
["Investida Apodrecida"] = {
451280,
451284,
451291,
},
["Lodo Apodrecido"] = {
451285,
451287,
},
["Holy Fire Flashbang - 2 [DNT]"] = {
451286,
},
["Inércia Estelar"] = {
451289,
},
["<DNT> Remembered"] = {
451290,
},
["<DNT> Name Override"] = {
451293,
1227201,
},
["Ganho de Impulso"] = {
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
["Profundidade das Sombras"] = {
451308,
},
["Olho da Rainha"] = {
451309,
},
["Kicked [DNT]"] = {
451316,
},
["Motor Derretido"] = {
451317,
},
["Knockdown Dust [DNT]"] = {
451318,
},
["Motor Errático"] = {
451319,
461325,
},
["Reactive Toxin"] = {
451320,
},
["Stolen Loader (DNT)"] = {
451322,
},
["Teletransporta-se para 5 m atrás do alvo"] = {
451323,
},
["Kick [DNT]"] = {
451325,
},
["Generic Timer [DNT]"] = {
451326,
},
["Excursão do Caos"] = {
451332,
451333,
451335,
451510,
},
["Esforço Extremo"] = {
451334,
},
["Converter Chapéu Tentacular"] = {
451336,
},
["Converter Chapéu Piscatório"] = {
451337,
},
["Converter Chapéu do Goró do Nat"] = {
451338,
},
["Converter Botas da Angra"] = {
451339,
},
["Converter Chapéu de Pescaria Usado"] = {
451340,
},
["Converter Botas Radicais de Pesca de Nat Pagle"] = {
451341,
},
["Converter Chapéu de Pescaria Gasto"] = {
451342,
},
["Converter Chapéu do Nat"] = {
451343,
},
["Converter Chapéu de Pescaria de Negraluna"] = {
451344,
},
["Converter Pisoteadores de Artur do Anzol"] = {
451345,
},
["Converter Galochas de Artur do Anzol"] = {
451346,
},
["Converter Botinas de Artur do Anzol"] = {
451347,
},
["Converter Sandálias de Artur do Anzol"] = {
451348,
},
["Conversa da Usina Hidráulica Restaurada"] = {
451363,
},
["Toxina Diluída"] = {
451366,
451720,
451727,
453615,
},
["Conforto da Vela"] = {
451367,
451368,
},
["Escuridão Potencializadora"] = {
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
["Estabilizar!"] = {
451372,
451373,
451374,
451375,
},
["Equilíbrio perfeito!"] = {
451376,
},
["[DNT] Stabilize! Override"] = {
451377,
},
["[DNT] Big Stumble"] = {
451388,
},
["[DNT] Lose Stability (minor)"] = {
451390,
},
["Perfuração Mental"] = {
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
["Beemote Sombrio"] = {
451417,
},
["Manual de Estratégia Autografado"] = {
451418,
},
["Só um Saco de Cera"] = {
451419,
},
["Radiating Gloom"] = {
451420,
451450,
},
["Barragem Diáfana"] = {
451423,
451426,
451427,
451428,
451429,
},
["Trabalho Realizado"] = {
451424,
},
["11.0 Delves - Fungarian - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
451431,
},
["Majestade da Fênix"] = {
451440,
453329,
},
["[DNT] Depositing Aura"] = {
451444,
},
["[DNT] Ore Deposited"] = {
451446,
},
["[DNT] Ore Deposit Visual"] = {
451449,
},
["Mistura Marcial"] = {
451454,
451457,
},
["Mrglo-urlu!"] = {
451461,
451464,
},
["Elementos Ordenados"] = {
451462,
451463,
451754,
},
["Passivo Defensivo Geral - Tecido"] = {
451472,
456228,
},
["Restauração Viscosa"] = {
451473,
},
["Pluglo-burglu!"] = {
451474,
451475,
},
["Beetle Breach [DNT]"] = {
451482,
451537,
},
["Túnel de Transposição"] = {
451483,
},
["Intensidade do Brigão"] = {
451485,
},
["Cindecéus Sureki"] = {
451486,
},
["Cindecéus Adestrado"] = {
451487,
},
["[PH] NerubianWarbeastMount (Orange)"] = {
451488,
},
["Siesbarg"] = {
451489,
},
["Cindecéus Ascendente"] = {
451491,
},
["Impulso Corajoso"] = {
451495,
},
["Batida da Anulação"] = {
451496,
451532,
451533,
451543,
},
["Emergindo..."] = {
451497,
},
["Gluglo-gluglo!"] = {
451501,
},
["Ataques Sequenciais"] = {
451515,
},
["[DNT] REMOVE Carrying Ore"] = {
451518,
},
["[DNT] Leper Gnome Setup"] = {
451520,
},
["Rodopio Revolvente"] = {
451524,
},
["Conhecimento do Templo Partido"] = {
451529,
451859,
},
["Aço Crescente"] = {
451530,
451531,
},
["[DNT] Ride Floating Vehicle"] = {
451535,
},
["Bolha Brincalhona"] = {
451538,
},
["Evocar Xistorno Casco Ligeiro Esquivo"] = {
451541,
},
["Evocar Cavuqueiro das Cavernas Esquivo"] = {
451542,
},
["Evocar Entocador Kaheti Esquivo"] = {
451547,
},
["Evocar Corvéolo Esquivo"] = {
451548,
},
["Evocar Deslizante Kaheti Esquivo"] = {
451549,
},
["Evocar Cinzabelha Fumegante Esquiva"] = {
451550,
},
["Evocar Rastejante Kaheti Esquivo"] = {
451551,
},
["Evocar Xistorno Esquivo"] = {
451552,
},
["Evocar Verme Profundaval Esquivo"] = {
451553,
},
["Evocar Crolusco Esquivo"] = {
451554,
},
["Evocar Lobo da Tempestade Esquivo"] = {
451555,
},
["Evocar Tocaieiro Esquivo"] = {
451556,
},
["Evocar Furapedra Kaheti Esquivo"] = {
451557,
},
["Evocar Corventa Esquiva"] = {
451558,
},
["Evocar Escavador Garra de Aço Esquivo"] = {
451559,
},
["Evocar Crolusco Presafio Esquivo"] = {
451560,
},
["Evocar Lobo de Voragem Esquivo"] = {
451561,
},
["Evocar Cinzabelha Esquiva"] = {
451562,
},
["Loot Enabler [DNT]"] = {
451563,
},
["Orbe de Teia"] = {
451567,
},
["Resistência Refratora"] = {
451568,
},
["Abraçar a Sombra"] = {
451569,
451571,
},
["Véu da Tempestade Protetor"] = {
451570,
},
["Jade Concentrado Singularmente"] = {
451573,
},
["Ferida em Batalha"] = {
451575,
},
["Comunhão com o Vento"] = {
451576,
},
["[DNT] Aggro Pull"] = {
451578,
},
["Jogar Salfagulhas"] = {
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
["Nascente de Luz"] = {
451592,
451595,
451597,
},
["Raio de Expulsão"] = {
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
["Passos Fluidos"] = {
451608,
},
["Alvo de Bomba de Teia"] = {
451611,
},
["Chama do Crepúsculo"] = {
451612,
451613,
451617,
},
["Brasa Crepuscular"] = {
451614,
451615,
451616,
},
["[DNT] Ausgazur Covered in Wax"] = {
451697,
},
["Energizar E.D.N.A."] = {
451705,
},
["Disfarce de Ajudante"] = {
451707,
451708,
},
["[DNT] Set Visual"] = {
451731,
},
["Alarme!"] = {
451732,
},
["Evocar Lobo de Voragem Couro de Ferro Esquivo"] = {
451733,
},
["Membrana Gosmenta"] = {
451734,
451736,
},
["Interrupção Bem-sucedida"] = {
451735,
},
["[DNT] Fog Effect"] = {
451737,
},
["[DNT] Void area hazard visual"] = {
451739,
},
["Distintivo de Voo do Cavalgaventos"] = {
451742,
451748,
451750,
},
["Tabardo Terrano"] = {
451744,
451745,
451746,
451747,
451749,
},
["Ping Pet Feeder [DNT]"] = {
451756,
},
["Criação de Crateras"] = {
451757,
},
["Engenhosidade Explosiva"] = {
451760,
},
["Food Toss [DNT]"] = {
451762,
},
["Chama Radiante"] = {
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
["Arremessar Engrenagem"] = {
451778,
},
["Shadowvein Power Substation INVESTIGATION Credit [DNT]"] = {
451780,
},
["Horror Infinito"] = {
451782,
451790,
451791,
451794,
451795,
451796,
451801,
},
["Ritual Tênue"] = {
451783,
451784,
451785,
451788,
451789,
},
["Destruir Escombros"] = {
451786,
},
["[DNT]Braunpyke Res Cosmetic"] = {
451787,
},
["Converter Chapéu de Selvatrama"] = {
451797,
},
["Converter Chapéu de Selvatrama Magistral"] = {
451798,
},
["Conduítes Abissais"] = {
451802,
},
["Verde Arsênico"] = {
451804,
451813,
},
["Estouro Pós-inchaço"] = {
451814,
451815,
},
["[DNT] hazard stop ping"] = {
451819,
},
["Tempestade Grudenta"] = {
451820,
451834,
451841,
},
["Aplicar Kit de Armadura Tempestuosa"] = {
451821,
451824,
451825,
},
["Batida Pulverizadora"] = {
451822,
},
["Ameaça Dupla"] = {
451823,
451835,
451839,
},
["Aplicar Kit de Armadura do Defensor"] = {
451826,
451827,
451828,
},
["Aplicar Kit de Armadura de Camada Dupla"] = {
451829,
451830,
451831,
},
["Evolução Cataclísmica"] = {
451832,
452488,
},
["Chave de Cofre Restaurada"] = {
451838,
453185,
1219467,
1239571,
1254739,
1269905,
1269906,
1280013,
},
["Devorar Matéria"] = {
451840,
451847,
},
["Foguetes de Teto"] = {
451842,
451852,
},
["Missão na Ravina Cargafunda"] = {
451844,
},
["Entusiasmo Aberrante"] = {
451845,
},
["Chave Rara da Imersão da Assembleia do Fosso comprada"] = {
451846,
},
["Roxo Real"] = {
451850,
451851,
},
["Vermelho Carmim"] = {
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
["Sombras Aberrantes"] = {
451866,
},
["[DNT] Wagon Event Wave 1"] = {
451867,
451870,
},
["Tremor em Massa"] = {
451871,
},
["Combustão Espontânea"] = {
451875,
},
["Condução do Caranguejo"] = {
451876,
},
["[DNT] Wagon Event Active"] = {
451879,
},
["Montar Robô"] = {
451883,
451890,
},
["Amarelo Ocre"] = {
451889,
451891,
},
["Orbe de Sinistrama"] = {
451893,
451913,
451936,
452041,
452045,
},
["Potencialização Aberrante"] = {
451895,
},
["[DNT]Grand Gluttony Energy"] = {
451899,
},
["Raio Faiscante"] = {
451900,
},
["Surekian Gavel (ground visual)"] = {
451907,
},
["Verme de Cera"] = {
451924,
},
["Graça de Beledar"] = {
451929,
451930,
451931,
},
["Surto de Azerita: III"] = {
451934,
},
["Diário de Pesca - Aprender - Barrigudinho"] = {
451935,
},
["Vento Umbrático"] = {
451939,
456539,
},
["[DNT] Wagon Event Credit"] = {
451941,
},
["Rapidez do Jade"] = {
451943,
},
["Diário de Pesca - Aprender - Perca Sangrenta"] = {
451944,
},
["Diário de Pesca - Aprender - Esturjão Cristalino"] = {
451945,
},
["Diário de Pesca - Aprender - Garoupa Bismuto"] = {
451946,
},
["Diário de Pesca - Aprender - Lúcio Dornês"] = {
451947,
},
["Diário de Pesca - Aprender - Robalo Fluvial Calmo"] = {
451948,
},
["Diário de Pesca - Aprender - Peixe-martelo de Arathor"] = {
451949,
},
["Diário de Pesca - Aprender - Cação do Cortiço de Azj-Kahet"] = {
451950,
},
["Diário de Pesca - Aprender - Truta Barbadouro"] = {
451951,
},
["Diário de Pesca - Aprender - Manjubinha Mordisqueira"] = {
451952,
},
["Diário de Pesca - Aprender - Cascudo Pálido"] = {
451953,
},
["Diário de Pesca - Aprender - Pintado Real"] = {
451954,
},
["Diário de Pesca - Aprender - Papa-tu Estrondoso"] = {
451955,
},
["Diário de Pesca - Aprender - Peixe Arco-íris Especular"] = {
451956,
},
["Diário de Pesca - Aprender - Miráster Sibilante"] = {
451957,
},
["Diário de Pesca - Aprender - Cação Sanguinolento"] = {
451958,
451967,
},
["Diário de Pesca - Aprender - Corvo do Mar Espinhoso"] = {
451959,
},
["Diário de Pesca - Aprender - Peixe-isca Régio"] = {
451960,
},
["Diário de Pesca - Aprender - Peixe-carniçal Amaldiçoado"] = {
451961,
},
["Diário de Pesca - Aprender - Kah, Rei do Fosso"] = {
451962,
},
["Diário de Pesca - Aprender - Entrada"] = {
451969,
},
["Punho de Lava"] = {
451971,
455136,
},
["Cancelar Vísceras Massudas"] = {
451973,
},
["Evocar Monstros Kobyss"] = {
451979,
},
["Trago Forte do Kreeg"] = {
451981,
},
["Assolador de Treino"] = {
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
["Acesso do Túnel"] = {
451993,
},
["Random Mount - Periodic [DNT]"] = {
451995,
},
["Forjar Machado"] = {
451996,
452017,
},
["Transbordamento Viscoso"] = {
451997,
},
["[DNT] Ride River Raft"] = {
451998,
},
["Fragmento de Luz"] = {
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
["Encorajar!"] = {
452002,
},
["Reiniciar Quebra-cabeça do Cano"] = {
452006,
},
["Inclinando"] = {
452007,
},
["[DNT] Shadowy Effect"] = {
452011,
},
["Encorajado Recentemente"] = {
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
["Chamas Opressoras"] = {
452023,
452024,
},
["Play Success Sound - Happy"] = {
452026,
},
["Indumentária: Paramentos Terranos de Cobre"] = {
452029,
},
["Acometida Tempestuosa"] = {
452031,
452033,
452035,
452044,
},
["Patada Negra"] = {
452032,
},
["[DNT]Large Egg Collision"] = {
452038,
452856,
},
["Coletando Entranhas"] = {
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
["Coagulação Viscosa"] = {
452054,
},
["[DNT] Raft Motor Cosmetic"] = {
452074,
},
["Decapitador Surekiano"] = {
452084,
452085,
452090,
452167,
},
["[DNT]Twilight Drake RP"] = {
452087,
},
["Zezé Religa a Usina de Força"] = {
452088,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Station Conversation 2"] = {
452089,
},
["Manipulação Viscosa"] = {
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
["Trevas Solidificadas"] = {
452099,
},
["Steam Summon [DNT]"] = {
452106,
452110,
},
["Marcador de Caminhada Temporal de Classic"] = {
452107,
454925,
472070,
},
["Em sincronia"] = {
452108,
},
["Defendido"] = {
452111,
},
["Memória de Mim"] = {
452114,
},
["Presa Sinistra"] = {
452118,
},
["[DNT] \"Special Assignment: A Pound of Cure\" - Stalactite Rockets 03 - Stalactite Falls"] = {
452120,
},
["Animar Sombras"] = {
452121,
452127,
452144,
452145,
},
["Selecionar Enguia de Elite Aleatória"] = {
452122,
},
["[DNT] Trigger Conversation"] = {
452123,
},
["Selecionar Esqueleto de Visgo de Elite Aleatório"] = {
452124,
},
["Selecionar Caranguejo de Elite Aleatório"] = {
452125,
},
["[DNT]I'm Listening"] = {
452126,
},
["[DNT]Get outta here!"] = {
452129,
},
["Selecionar Makrura de Elite Aleatório"] = {
452131,
},
["Selecionar Salamantra de Elite Aleatória"] = {
452132,
},
["Punhos Fulgurantes"] = {
452134,
452136,
},
["[DNT] Carrying Gear Aura"] = {
452138,
},
["Botada Neles!"] = {
452142,
},
["Lápide Nerubiana"] = {
452143,
},
["Bolsa de Ovos"] = {
452146,
452251,
452842,
452846,
452847,
452848,
452850,
},
["[DNT]Stop Yapping"] = {
452147,
},
["Jabe Rigoroso"] = {
452151,
},
["Isso Foi Muito Fácil!"] = {
452152,
},
["Escudo de Luz de Vela"] = {
452153,
},
["Forcado Enfurecido"] = {
452158,
},
["Borrifo Químico"] = {
452160,
},
["Teia Recompositora"] = {
452162,
},
["Surekian Decapitator (ground visual)"] = {
452163,
},
["Guincho Ensurdecedor"] = {
452169,
452176,
472980,
},
["Canção da Seda"] = {
452171,
},
["Leite de Mel de Fogo Imbuído"] = {
452172,
452182,
452202,
},
["[DNT] Placeholder Derby Aura"] = {
452175,
},
["Investida Fervorosa"] = {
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
["Sagacidade Encarquilhada"] = {
452183,
},
["Protocolo de Expulsão"] = {
452186,
},
["Visão do Meridiano"] = {
452187,
},
["Saco de Fungos Furiosos"] = {
452191,
452197,
452199,
452200,
},
["Sorvedor do Meridiano"] = {
452196,
453758,
},
["Eureca"] = {
452198,
},
["Explodindo de Luz"] = {
452203,
},
["[DNT]Black Blood Nozzle On"] = {
452211,
},
["Revoada Selecionada"] = {
452212,
452213,
},
["Varredura Anômala"] = {
452214,
},
["[DNT] Player Can See Ausgazur's Gems - Aura"] = {
452216,
},
["[DNT] AFK Aura - Checking"] = {
452217,
},
["Tundo"] = {
452223,
},
["Cosmetic - Reading Book - All Races [DNT]"] = {
452224,
454034,
},
["[DNT]Medium Egg Collision"] = {
452234,
452853,
},
["Guinchado do Rapinante"] = {
452235,
},
["[DNT] Spawn Fog Ambusher"] = {
452236,
},
["Sangue Coalhado"] = {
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
["RP de Aproximação"] = {
452249,
},
["Ampola de Sangue Negro"] = {
452261,
452262,
452263,
},
["Criatura Comendo/Cortando"] = {
452264,
453001,
453004,
},
["Cancel all Auras [DNT]"] = {
452265,
},
["Nível ??"] = {
452267,
},
["[DNT]Personal Tabard Kill Credit Spell"] = {
452268,
},
["Rosa de Silvafunda"] = {
452269,
},
["Artista da Troca Rápida"] = {
452271,
},
["11.0 Delves - Kobyss - NPCs Interact - Ad on Aura - Talk and Talk"] = {
452273,
},
["Visões Aberrantes"] = {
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
["Transferência de Lócus"] = {
452286,
452292,
},
["Fio do Lorde"] = {
452288,
},
["Escravizar a Terra"] = {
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
["Partidas de Montaria"] = {
452302,
},
["Cosmetic - Sleep Zzz - Break on Combat"] = {
452303,
},
["Tradição dos Terranos"] = {
452304,
},
["Trabalho de Lâmina Abençoado"] = {
452306,
452308,
452309,
},
["Signo do Passado"] = {
452307,
},
["Ejeção Infecta"] = {
452314,
452317,
452320,
},
["[DNT] Dummy Aura - Ribbon obtained"] = {
452322,
},
["Assistente de Montaria"] = {
452324,
452327,
},
["[DNT] Flap"] = {
452329,
},
["Chuva de Setas"] = {
452334,
},
["Fio dos Ascendidos"] = {
452337,
},
["[DNT] Kobyss Pause Animation"] = {
452338,
},
["Surto de Luz"] = {
452339,
452340,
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
["Eles Estão Observando..."] = {
452347,
},
["[DNT] Nerubian Pause Animation"] = {
452348,
},
["Horror Aberrante"] = {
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
["Fio da Rainha"] = {
452360,
},
["Fio dos Cindidos"] = {
452361,
452365,
452366,
452800,
452801,
452804,
},
["Evocar Silvigarra"] = {
452362,
},
["[DNT] DEPRECATED"] = {
452364,
},
["Fio dos Sábios"] = {
452367,
},
["Not Attacking Aura [DNT]"] = {
452373,
},
["Golpe Rígido"] = {
452378,
},
["Rocha Caótica"] = {
452379,
},
["Machado do Defensor da Tempestade"] = {
452381,
},
["[DNT]Void Rock smoke"] = {
452383,
},
["Combinar Fragmentos Combustíveis"] = {
452385,
},
["Stomp Beetles - Damage Spell [DNT]"] = {
452386,
},
["Cavalgante do Apocalipse - Feitiço de Dissolver - Chegada - GELO"] = {
452387,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry Special Egg"] = {
452388,
},
["Cavalgante do Apocalipse - Feitiço de Dissolver - Saída - GELO"] = {
452390,
},
["Cavalgante do Apocalipse - Feitiço de Dissolver - Chegada - SANGUE"] = {
452391,
},
["Cavalgante do Apocalipse - Feitiço de Dissolver - Saída - SANGUE"] = {
452393,
},
["Cavalgante do Apocalipse - Feitiço de Dissolver - Chegada - DECOMPOSIÇÃO"] = {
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
["Onda de Debilitação"] = {
452403,
453263,
},
["Perseguição Raivosa"] = {
452404,
},
["Ódio Concentrado"] = {
452405,
},
["Chamas da Dor"] = {
452406,
453286,
},
["Dilaceração da Alma Aprimorada"] = {
452407,
},
["Transformação Violenta"] = {
452409,
},
["Tormento Duradouro"] = {
452410,
453314,
},
["Fúria Desprendida"] = {
452411,
},
["Aprendiz do Sofrimento"] = {
452412,
453236,
453239,
},
["Ascensão Monstruosa"] = {
452414,
452550,
},
["Intensidade Demoníaca"] = {
452415,
},
["Explosão do Escorpião"] = {
452417,
},
["[DNT] Dynamite Summon"] = {
452420,
},
["Explosivos Terranos"] = {
452421,
},
["Anotações de Estudo"] = {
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
["Cisão da Alma"] = {
452436,
},
["Salva de Barragem Arcana"] = {
452438,
},
["Estoques de Fofocandeiro"] = {
452446,
},
["Tesouro: Estoques de Fofocandeiro"] = {
452447,
},
["Evocação Rápida"] = {
452450,
},
["Cavalgante do Apocalipse - Feitiço de Dissolver - Saída - DECOMPOSIÇÃO"] = {
452453,
},
["Cavalgante do Apocalipse - Feitiço de Dissolver - Chegada - PROFANO"] = {
452455,
},
["Aplauso"] = {
452458,
452461,
452471,
},
["Plantar Inseto"] = {
452465,
452510,
},
["Cavalgante do Apocalipse - Feitiço de Dissolver - Saída - PROFANO"] = {
452467,
},
["Restaurando a Terra"] = {
452468,
},
["Consertando as Rachaduras"] = {
452469,
},
["Cesta de Flores Dracônicas"] = {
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
["Flor Rubi"] = {
452480,
},
["Lírio Lazúli"] = {
452481,
},
["Flor Viridiana"] = {
452482,
},
["Íris de Obsidiana"] = {
452483,
},
["Margarida Tocada Pelo Tempo"] = {
452484,
},
["Desolação Vil"] = {
452486,
},
["Fogo Engolfante"] = {
452487,
456640,
},
["Signo da Ruína"] = {
452490,
462030,
469991,
},
["Luta Entre as Chamas"] = {
452494,
},
["Mirada Abissal"] = {
452497,
},
["[DNT] Caught That Kills You"] = {
452500,
},
["Captura que Mata Você"] = {
452501,
},
["Fervor Sombrio"] = {
452502,
},
["Designação de Interface"] = {
452504,
464242,
464243,
464244,
464245,
464246,
464247,
},
["Pacote da Fiandeira"] = {
452505,
},
["Baú de General"] = {
452507,
},
["Memoriais de Heróis"] = {
452508,
},
["Recompensas e Memoriais"] = {
452509,
},
["[DNT] Shalewing"] = {
452512,
},
["Ira Terrana"] = {
452514,
452518,
452890,
},
["[DNT] Greench Died"] = {
452517,
},
["Perspicácia do Inventor"] = {
452519,
},
["Evocar Colosso Litonato"] = {
452520,
},
["Evocar Impositora da Rainha"] = {
452521,
},
["Cofres do Vizir"] = {
452522,
},
["Troca Diplomática"] = {
452523,
},
["Disrupção e Escavação"] = {
452525,
},
["Cocooned - TESTING [DNT]"] = {
452527,
},
["Evocar Anciente T3"] = {
452531,
},
["Evocar Vigia Anciente"] = {
452534,
},
["Esfera Etérea"] = {
452535,
452547,
452554,
},
["Mão do Destino"] = {
452536,
},
["Moeda Destinada (Coroa)"] = {
452538,
452917,
},
["Moeda Destinada"] = {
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
["Marcar Temporizador"] = {
452551,
},
["Evocar Alma Corrompida"] = {
452553,
},
["Evocar Sentinela Sombria"] = {
452564,
},
["Intelecto Repulsivo"] = {
452565,
},
["Refugo Regurgitado"] = {
452567,
},
["Eligibility Aura [DNT]"] = {
452569,
1312040,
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
["Arrancando Taro"] = {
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
["Carretel de Fio Eterno"] = {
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
["Descascar Alho"] = {
452633,
},
["Cortar Taro em Cubos"] = {
452634,
},
["Picar Ervas"] = {
452635,
},
["Cortar Acelga"] = {
452636,
},
["Fazer Pergunta: Caverna?"] = {
452637,
},
["Fazer Pergunta: Receita?"] = {
452638,
},
["Fazer Pergunta: Legumes?"] = {
452639,
},
["[DNT] Sous override"] = {
452640,
},
["Grant Kill Credit: Question asked [any] [DNT]"] = {
452641,
},
["Hipogrifo Esfiapluma"] = {
452643,
},
["Area Trigger visual (Circle + Arrow) [DNT]"] = {
452644,
},
["Urso de Caça Amani"] = {
452645,
},
["[DNT] \"Here's the Plan\" - Listen to Faerin - Gossip Controller Aura"] = {
452646,
},
["Evocar Projetor de Possibilidades Profissionais Portátil"] = {
452647,
},
["KC: Helped Small - House [DNT]"] = {
452648,
},
["Borrifo de Bile"] = {
452651,
},
["[DNT] Credit: Fog Dispersed"] = {
452652,
},
["Bancada de Laboratório do Alquimista"] = {
452655,
},
["Antinevomático"] = {
452657,
},
["Evocar Klanker!"] = {
452658,
452659,
},
["Aparecimento da Memória"] = {
452660,
452663,
},
["Montar em Klanker"] = {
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
["Explosão Concentrada"] = {
452671,
},
["Water Pulse Trap (DNT)"] = {
452672,
},
["Forja do Ferreiro"] = {
452673,
},
["Atril do Encantador"] = {
452674,
},
["Bancada de Trabalho do Faz-tudo"] = {
452675,
},
["Mesa de Desenho do Escriba"] = {
452676,
},
["Bancada do Joalheiro"] = {
452677,
},
["Bancada de Ferramentas do Coureiro"] = {
452678,
},
["Mesa de Trabalho do Alfaiate"] = {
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
["Fogo para Cozinhar Perigoso"] = {
452697,
},
["[DNT] Volatile Barrel"] = {
452700,
},
["Cover Pulse (DNT)"] = {
452703,
452704,
},
["[DNT] Summon Guardian: Cave Chef"] = {
452709,
452710,
},
["Patusco"] = {
452711,
},
["Arcane Phoenix - Dissolve Delay and Transport"] = {
452714,
},
["Ermo das Serpes - Aura do Cenário do Cruzado Enredado"] = {
452717,
},
["11.0 Delves - Kobyss - Slippery Syphoner - Submerge and Emerge (Hufton)"] = {
452726,
},
["[DNT] Player In Cave"] = {
452728,
},
["Escorno Dominante"] = {
452730,
},
["Morte do Cruzado Enredado - Evocar Cruzado Liberto"] = {
452731,
},
["[DNT] Shortcut 01"] = {
452732,
},
["Morte do Cruzado Enredado - Evocar Emboscador"] = {
452734,
},
["Suporte do Andaferro"] = {
452735,
},
["[DNT] first taro pull ping"] = {
452744,
},
["Fake Bubble (DNT)"] = {
452747,
},
["Evocar Escamarraio Gigantesco Esquivo"] = {
452749,
},
["Bolha Necrótica"] = {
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
["Agarrando!"] = {
452762,
453032,
},
["Brilho Radiante"] = {
452764,
},
["Injetor de Vida Mira-coração"] = {
452767,
452831,
452832,
452833,
452871,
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
["Evocar Aguilumbra Esquivo"] = {
452773,
},
["Test Slot"] = {
452775,
452783,
},
["Evocar Aguilhão Terrorasa Esquivo"] = {
452776,
},
["[PH] NerubianBeetleLargeMount (Green)"] = {
452777,
},
["Goliathos de Marfim"] = {
452779,
},
["[PH] NerubianBeetleLargeMount (Purple)"] = {
452780,
},
["Raiva Sobrenatural"] = {
452785,
},
["Evocar Tanque de Batalha Kaheti Esquivo"] = {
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
["Catalisar Mutação"] = {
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
["Carapaça Cambiante"] = {
452810,
452812,
452813,
},
["Saltar para o Ponto"] = {
452811,
},
["[DNT] machine despawn ping"] = {
452814,
},
["Cavalo de Cristalba"] = {
452817,
},
["Glóbulo Cáustico"] = {
452818,
1289201,
1289993,
1290338,
},
["Memória de Armas Antigas"] = {
452819,
452859,
453554,
},
["Cavalo de Mograine"] = {
452820,
},
["Memory VFX"] = {
452821,
},
["Cavalo de Nazgrim"] = {
452822,
},
["Cavalo de Matatroll"] = {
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
["Fazer Amizade com Lince"] = {
452841,
},
["Evocar Âmbar"] = {
452843,
452844,
},
["Entregando Folheto"] = {
452849,
1306980,
},
["[DNT]Small Egg Collision"] = {
452854,
452855,
},
["Cara Agarrada"] = {
452858,
452875,
452877,
},
["Corpse Catcher [DNT]"] = {
452861,
452864,
},
["Gambiarras"] = {
452863,
},
["[DNT] Honey Barrel Spawn Conditional Visuals"] = {
452866,
},
["Eco do Quebra-medo"] = {
452867,
452872,
},
["Câmera S.E.L.F.I.E. Turbinada"] = {
452869,
},
["Perfuratriz de Entrega Terrana"] = {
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
["Tempestade Venenosa"] = {
452881,
},
["Nova Vaporosa"] = {
452884,
},
["[DNT] Puppet"] = {
452885,
},
["[DNT] murroch inkeeper movekit replacement"] = {
452889,
},
["Injetor de Vida Mira-coração {TESTE}"] = {
452891,
},
["[DNT] Puppet Strings"] = {
452892,
452908,
455442,
},
["[DNT] Cosmetic - Nerubian Carriage Reins to Beetle"] = {
452893,
},
["Táticas Demoníacas"] = {
452894,
},
["[DNT] Player Vehicle for Mole"] = {
452899,
},
["Injetor de Vida Mira-coração {TESTE2}"] = {
452900,
},
["Complete Objectives [DNT]"] = {
452901,
1303867,
},
["Artifício Veloz"] = {
452902,
},
["[DNT]Bugs Be Upon Ye"] = {
452906,
},
["Mandíbula Aniquilante"] = {
452910,
},
["Afeiçoado"] = {
452911,
452931,
},
["Veneno do Sangue Pétreo"] = {
452912,
},
["Proteção do Luminar"] = {
452915,
452918,
},
["Moeda Destinada (Cara)"] = {
452923,
456479,
},
["[DNT] Cosmetic - Purple Web Beam"] = {
452925,
},
["Pedra de Vida Demoníaca"] = {
452930,
},
["Atraindo Sombras"] = {
452932,
},
["Transformação em Skardyn"] = {
452933,
},
["[DNT]Achievement Tracker"] = {
452935,
1246717,
1272859,
},
["Matriz de Triangulação"] = {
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
["Fúria das Raízes"] = {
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
["Caos Sísmico"] = {
452980,
452981,
},
["Criar Pedra de Vida Demoníaca"] = {
452982,
452987,
},
["[DNT] Lisky and Skorthuz walk off (SRO)"] = {
452984,
},
["Raio Estabilizador"] = {
452989,
},
["[DNT]Void Beam Channel"] = {
452991,
},
["Suporte do Engrenador"] = {
452992,
},
["Chama AR-Q-MEDES!"] = {
452995,
},
["[DNT] Web Orb"] = {
452996,
},
["Familiar Energizado"] = {
452997,
454020,
},
["Toque dos Magos Aprimorado"] = {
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
["Raiva Contida"] = {
453027,
},
["Call Down Beam Visual"] = {
453033,
},
["Agonia Volátil"] = {
453034,
453035,
},
["Explosão de Poção de Bomba"] = {
453039,
},
["Perseguição Condutiva"] = {
453041,
453042,
453048,
453052,
},
["Limpando..."] = {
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
["Batida Maculada pelo Caos"] = {
453062,
453064,
},
["Bandana [DNT]"] = {
453065,
},
["Agonia Instável Potencializada"] = {
453070,
453077,
},
["Salva Pegajosa"] = {
453073,
},
["Forçar Evocador a Montar Corventa"] = {
453075,
462800,
},
["Tartaruga do Esgoto de Dalaran"] = {
453076,
},
["Knockback + 3 sec stun [DNT]"] = {
453078,
},
["Seta Sombria Aprimorada"] = {
453080,
},
["Abdicação"] = {
453083,
},
["Expelir Gosma"] = {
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
["Poça de Mel"] = {
453098,
453101,
},
["[DNT] Cosmetic - Ascended Nerubian Eating Leech"] = {
453104,
},
["Abraço do Evocador"] = {
453105,
},
["Rochas Serrilhadas"] = {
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
["Atirar Glóbulo"] = {
453129,
453130,
473918,
473921,
473923,
473933,
},
["Bola Cáustica"] = {
453131,
},
["Recompensa Cortada"] = {
453132,
},
["[DNT] Fury of N'Zoth"] = {
453133,
453186,
},
["[DNT] Q03 Draenei Conversation"] = {
453134,
},
["Carretel Enrolado"] = {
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
["Noite Colapsante"] = {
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
["Saraivada de Cinzatóxica"] = {
453144,
453145,
},
["[DNT] Cogwalker Anim Replacement"] = {
453148,
},
["Teia Diáfana"] = {
453149,
453152,
},
["[DNT] Cogwalker Mount Anim Replacement"] = {
453150,
},
["[DNT] Cogwalker Anim Replacement Auras"] = {
453151,
},
["Óculos Estilosos"] = {
453155,
},
["Harmonização de Beledar"] = {
453156,
},
["Tocha do Espeleologista"] = {
453163,
},
["Aguilhão Necrótico"] = {
453164,
453174,
},
["Crueldade Astuta"] = {
453172,
},
["Ponto de Defesa com Salto"] = {
453178,
},
["Contribuir com Cera"] = {
453180,
},
["[DNT]Smokey Soil"] = {
453181,
},
["Penhascos Fraturantes"] = {
453187,
453188,
453190,
453192,
},
["Bola de Fogo Fúngica"] = {
453191,
},
["Cetro da Brisa Boa"] = {
453193,
},
["Necro Warning (DNT)"] = {
453197,
},
["Tremor Ejetante"] = {
453200,
1217608,
},
["[DNT] Q04 Beckon Conversation"] = {
453201,
},
["Esmagar Pescoço"] = {
453202,
453203,
453262,
},
["[DNT] Cindering Wounds"] = {
453204,
},
["Eflúvios Duradouros"] = {
453211,
453377,
},
["Feixe Obsidiano"] = {
453212,
453213,
453214,
453275,
453310,
},
["Comenda da Irmandade do Tório"] = {
453215,
},
["Comenda da Tribo Zandalar"] = {
453217,
},
["Comenda dos Profanadores"] = {
453218,
},
["Comenda da Liga de Arathor"] = {
453219,
},
["Comenda da Aurora Argêntea"] = {
453220,
},
["Comenda do Domínio dos Presamatos"] = {
453221,
},
["Comenda dos Treinadores de Sabres-do-inverno"] = {
453223,
},
["Comenda dos Treinadores de Ravassauros"] = {
453225,
},
["Comenda do Clã Lobo do Gelo"] = {
453226,
},
["Comenda da Guarda de Lançatroz"] = {
453227,
},
["Comenda dos Senhores das Águas Hidraxianos"] = {
453228,
},
["Comenda dos Pioneiros do Brado Guerreiro"] = {
453229,
},
["Comenda das Sentinelas da Asa de Prata"] = {
453230,
},
["Comenda da Prole de Nozdormu"] = {
453231,
},
["[DNT] Player Can Move Through Cave Door"] = {
453238,
},
["Renovação de Raiz"] = {
453242,
453252,
},
["Coágulo Explosivo"] = {
453247,
},
["Tartaruga de Batalha de Ébano Selvagem"] = {
453255,
},
["Ride [DNT]"] = {
453256,
459719,
},
["[DNT] Fog Beast Effect"] = {
453269,
},
["Bomba de Esporos Trungais"] = {
453273,
453291,
453292,
},
["Concluir Recargas de Alquimia"] = {
453274,
},
["Personal Phase Aura [DNT]"] = {
453276,
},
["Esporos Trungais"] = {
453277,
},
["Algibeira do Mensageiro de Arathor"] = {
453281,
},
["Capitão dos Sureki"] = {
453287,
453288,
},
["[DNT] Wicklighter Stand anim change"] = {
453296,
},
["Ativando Protocolos de Retorno"] = {
453299,
},
["Evocar Engrenador"] = {
453300,
453301,
},
["Pedaço de Safira Imenso"] = {
453304,
},
["Tied Up (DNT)"] = {
453308,
},
["Disparo Sedoso"] = {
453309,
},
["Prisma de Pentaouro do Professor"] = {
453313,
},
["Abundante!"] = {
453315,
1273164,
},
["Ejetado da Cidade"] = {
453316,
453351,
453819,
459043,
459044,
},
["Na Teia"] = {
453317,
453318,
453349,
453818,
459041,
},
["Nerubian Swarmer - Carry Scroll [DNT]"] = {
453322,
},
["Cogumelos de Açúcar"] = {
453324,
},
["Saque Abandonado"] = {
453325,
},
["Teleporte: Máquina do Despertar"] = {
453336,
460387,
},
["Teleporte: Vestíbulo do Despertar"] = {
453337,
},
["[DNT] Arbauch's Ward Visual"] = {
453347,
},
["Placeholder"] = {
453350,
461147,
461148,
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
["Ouvinte de Conquistas"] = {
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
["Ardósia Polida pela Erosão"] = {
453381,
},
["Ok [DNT]"] = {
453382,
},
["Good [DNT]"] = {
453383,
},
["Memória de Espinhos"] = {
453386,
453390,
453396,
453559,
},
["[DNT] Ping Cogwalker - Walkoff"] = {
453389,
},
["Marca do Erradicador"] = {
453391,
453392,
454666,
454673,
454677,
},
["[DNT] Tending the Bar"] = {
453397,
},
["Memória de uma Batalha Frenética"] = {
453401,
453410,
},
["[DNT] Final Vanishing Stalker Slain"] = {
453402,
},
["Fogo Giratório"] = {
453405,
},
["Terra Giratória"] = {
453406,
},
["Água Giratória"] = {
453407,
465843,
},
["Ar Giratório"] = {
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
["Arrancando Plantas..."] = {
453417,
},
["Holograma de Docinho"] = {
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
["Sentindo os Efeitos Colaterais"] = {
453425,
453427,
},
["Sequência Fantástica"] = {
453428,
},
["Gosma Volátil"] = {
453429,
453431,
},
["Nerubian Priest - Hold Scroll [DNT]"] = {
453434,
},
["Encharcamento de Lava"] = {
453435,
453437,
},
["Mina de Gelo Goblínica"] = {
453436,
453438,
},
["Presença Instável"] = {
453439,
453442,
},
["[DNT]Dummy Test"] = {
453446,
},
["Vanguarda da Justiça"] = {
453451,
},
["Cair em Pé"] = {
453457,
},
["Punido Recentemente"] = {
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
["E o Vento Levou"] = {
453481,
},
["11.0 Delves - Nerubian - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
453483,
},
["Memória de Vida Preservada"] = {
453485,
453486,
453557,
},
["Fusíveis de Segurança Recalibrados"] = {
453488,
},
["[DNT] Drain Corpse"] = {
453489,
},
["Memória de Enganou a Morte"] = {
453490,
453492,
453555,
},
["Telefone Veicular"] = {
453491,
},
["Casco Ígneo"] = {
453493,
},
["Sicário"] = {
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
["Onda de Choque Sureki"] = {
453507,
453509,
},
["Granada de Bolso"] = {
453510,
453782,
},
["Redemoinho da Decomposição"] = {
453511,
453512,
453514,
},
["Batida da Decomposição"] = {
453513,
},
["[DNT] Summon Alternative Vignette Stalker"] = {
453515,
},
["[DNT] Start Scenario - Silithus"] = {
453516,
},
["Brinquedo Acorde Radiante"] = {
453517,
},
["Lança-sombras"] = {
453518,
},
["[DNT] Scenario - Send Event - Mid Boss Kill Credit"] = {
453520,
},
["Rasgo Dessangrante"] = {
453551,
},
["Memória de Batalha Frenética"] = {
453552,
},
["Pigmento Roxo Real"] = {
453558,
},
["Pigmentado de Vermelho Carmim"] = {
453561,
},
["Pigmentado de Verde Arsênico"] = {
453566,
},
["Pacto dos Ered'uin"] = {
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
["Bênção de Beledar"] = {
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
["Brado de Gelar os Ossos"] = {
453577,
},
["[DNT] Get POI Bunnies"] = {
453578,
},
["Salto Colisor"] = {
453585,
453586,
453589,
},
["Plaft!"] = {
453588,
453591,
},
["Demonarca"] = {
453590,
1251979,
},
["Traçando"] = {
453592,
},
["Caminhada Sangrenta"] = {
453595,
},
["[DNT] The Black Blood Power Bar Color"] = {
453596,
},
["Sacar!"] = {
453597,
},
["Debilitação Arcana"] = {
453598,
453599,
},
["Harmonia do Aéter"] = {
453600,
453601,
453602,
458388,
1243307,
},
["Ping Victory (DNT)"] = {
453603,
},
["Larica"] = {
453604,
},
["Vela de Mascote"] = {
453621,
},
["Monge, Mestre Cervejeiro, 11.0, Conjunto de Classe, 2 pç"] = {
453623,
},
["Monge, Mestre Cervejeiro, 11.0, Conjunto de Classe, 4 pç"] = {
453624,
},
["Monge, Andarilho do Vento 11.0, Conjunto de Classe, 4 pç"] = {
453625,
454505,
},
["Monge, Andarilho do Vento, 11.0, Conjunto de Classe, 2 pç"] = {
453626,
},
["Monge, Tecelão da Névoa, 11.0, Conjunto de Classe, 4 pç"] = {
453627,
},
["Monge, Tecelão da Névoa, 11.0, Conjunto de Classe, 2 pç"] = {
453628,
},
["Cavaleiro da Morte, Sangue, 11.0, Conjunto de Classe, 2 pç"] = {
453629,
},
["Cavaleiro da Morte, Sangue, 11.0, Conjunto de Classe, 4 pç"] = {
453630,
},
["Cavaleiro da Morte, Gelo, 11.0, Conjunto de Classe, 4 pç"] = {
453631,
},
["Cavaleiro da Morte, Profano, 11.0, Conjunto de Classe, 4 pç"] = {
453632,
},
["Cavaleiro da Morte, Profano, 11.0, Conjunto de Classe, 2 pç"] = {
453633,
},
["Cavaleiro da Morte, Gelo, 11.0, Conjunto de Classe, 2 pç"] = {
453634,
},
["Guerreiro Armas 11.0, Conjunto de Classe, 2 pç"] = {
453636,
},
["Guerreiro (Armas) 11.0, Conjunto de Classe, 4 pç"] = {
453637,
},
["Guerreiro, Fúria 11.0, Conjunto de Classe, 4 pç"] = {
453638,
},
["Guerreiro Fúria 11.0, Conjunto de Classe, 2 pç"] = {
453639,
},
["Guerreiro Proteção 11.0, Conjunto de Classe, 2 pç"] = {
453640,
},
["Guerreiro Proteção 11.0, Conjunto de Classe, 4 pç"] = {
453641,
},
["Bruxo, Suplício, 11.0, Conjunto de Classe, 4 pç"] = {
453642,
},
["Bruxo, Suplício, 11.0, Conjunto de Classe, 2 pç"] = {
453643,
},
["Bruxo, Demonologia, 11.0, Conjunto de Classe, 2 pç"] = {
453644,
},
["Bruxo, Demonologia, 11.0, Conjunto de Classe, 4 pç"] = {
453645,
},
["Bruxo, Destruição, 11.0, Conjunto de Classe, 4 pç"] = {
453646,
},
["Bruxo, Destruição, 11.0, Conjunto de Classe, 2 pç"] = {
453647,
},
["Caçador, Precisão, 11.0, Conjunto de Classe, 2 pç"] = {
453648,
},
["Caçador, Precisão, 11.0, Conjunto de Classe, 4 pç"] = {
453650,
},
["Caçador, Domínio das Feras, 11.0, Conjunto de Classe, 4 pç"] = {
453651,
},
["Caçador, Sobrevivência, 11.0, Conjunto de Classe, 2 pç"] = {
453652,
},
["Caçador, Sobrevivência, 11.0, Conjunto de Classe, 4 pç"] = {
453653,
},
["Caçador, Domínio das Feras, 11.0, Conjunto de Classe, 2 pç"] = {
453654,
},
["Paladino Retribuição 11.0, Conjunto de Classe, 2 pç"] = {
453655,
},
["Paladino Retribuição 11.0, Conjunto de Classe, 4 pç"] = {
453656,
},
["Paladino Proteção 11.0, Conjunto de Classe, 2 pç"] = {
453657,
},
["Paladino Sagrado 11.0, Conjunto de Classe, 2 pç"] = {
453658,
},
["Paladino, Sagrado, 11.0, Conjunto de Classe, 4 pç"] = {
453659,
},
["[DNT] Shortcut 1 Progress"] = {
453661,
},
["Paladino, Proteção, 11.0, Conjunto de Classe, 4 pç"] = {
453662,
},
["Druida, Guardião, 11.0, Conjunto de Classe, 4 pç"] = {
453664,
},
["Druida, Guardião, 11.0, Conjunto de Classe, 2 pç"] = {
453665,
},
["Druida, Equilíbrio, 11.0, Conjunto de Classe, 2 pç"] = {
453666,
},
["Druida, Equilíbrio, 11.0, Conjunto de Classe, 4 pç"] = {
453667,
},
["Druida, Restauração, 11.0, Conjunto de Classe, 4 pç"] = {
453668,
},
["Druida, Restauração, 11.0, Conjunto de Classe, 2 pç"] = {
453669,
},
["Druida, Feral, 11.0, Conjunto de Classe, 2 pç"] = {
453670,
},
["Conjurante de Aprimoramento 11.0 Conjunto de Classe de 4 Peças"] = {
453671,
456220,
456221,
},
["Conjurante de Aprimoramento 11.0 Conjunto de Classe de 2 Peças"] = {
453672,
},
["Conjurante, Preservação, 11.0, Conjunto de Classe, 2 pç"] = {
453673,
},
["Conjurante, Preservação, 11.0, Conjunto de Classe, 4 pç"] = {
453674,
},
["Conjurante, Devastação, 11.0, Conjunto de Classe, 4 pç"] = {
453675,
},
["Conjurante, Devastação, 11.0, Conjunto de Classe, 2 pç"] = {
453676,
},
["Sacerdote, Sagrado, 11.0, Conjunto de Classe, 2 pç"] = {
453677,
},
["Sacerdote, Sagrado, 11.0, Conjunto de Classe, 4 pç"] = {
453678,
},
["Sacerdote, Disciplina, 11.0, Conjunto de Classe, 4 pç"] = {
453679,
},
["Sacerdote, Disciplina, 11.0, Conjunto de Classe, 2 pç"] = {
453680,
},
["Sacerdote, Sombra, 11.0, Conjunto de Classe, 2 pç"] = {
453681,
},
["Sacerdote, Sombra, 11.0, Conjunto de Classe, 4 pç"] = {
453682,
},
["Xamã, Elemental, 11.0, Conjunto de Classe, 2 pç"] = {
453684,
},
["Xamã, Elemental, 11.0, Conjunto de Classe, 4 pç"] = {
453685,
},
["[DNT] Accepting Donations"] = {
453686,
},
["Completo Assassinato"] = {
453687,
453693,
},
["Tocado pelas Chamas"] = {
453699,
},
["Ferocidade de F'harg"] = {
453704,
},
["Xamã, Restauração, 11.0, Conjunto de Classe, 2 pç"] = {
453705,
},
["Xamã, Restauração, 11.0, Conjunto de Classe, 4 pç"] = {
453706,
},
["Caçador de Demônios, Vingança, 11.0, Conjunto de Classe, 2 pç"] = {
453707,
},
["Xamã, Aperfeiçoamento, 11.0, Conjunto de Classe, 4 pç"] = {
453708,
},
["Caçador de Demônios, 11.0, Vingança, Conjunto de Classe, 4 pç"] = {
453710,
},
["Caçador de Demônios, 11.0, Devastação, Conjunto de Classe, 2 pç"] = {
453711,
},
["Caçador de Demônios, 11.0, Devastação, Conjunto de Classe, 4 pç"] = {
453712,
},
["Ladino, Assassinato, 11.0, Conjunto de Classe, 2 pç"] = {
453713,
},
["Ladino, Assassinato, 11.0, Conjunto de Classe, 4 pç"] = {
453714,
},
["Ladino, Fora da Lei, 11.0, Conjunto de Classe, 2 pç"] = {
453715,
},
["Ladino, Subterfúgio, 11.0, Conjunto de Classe, 2 pç"] = {
453716,
},
["Ladino, Subterfúgio, 11.0, Conjunto de Classe, 4 pç"] = {
453717,
},
["Ladino, Fora da Lei, 11.0, Conjunto de Classe, 4 pç"] = {
453718,
},
["Mago, Gelo, 11.0, Conjunto de Classe, 2 pç"] = {
453719,
},
["Mago, Gelo, 11.0, Conjunto de Classe, 4 pç"] = {
453720,
},
["Mago, Fogo, 11.0, Conjunto de Classe, 4 pç"] = {
453721,
},
["Mago, Fogo, 11.0, Conjunto de Classe, 2 pç"] = {
453722,
},
["Mago, Arcano, 11.0, Conjunto de Classe, 2 pç"] = {
453723,
},
["Mago, Arcano, 11.0, Conjunto de Classe, 4 pç"] = {
453724,
},
["[DNT] Bombing Run Drake Guard Tracking Aura"] = {
453725,
},
["Palavra da Supremacia"] = {
453726,
},
["Ignição de Fogo Perene"] = {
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
["Chegada pelo Portal"] = {
453728,
},
["Alteração Ampliada"] = {
453729,
},
["Partida pelo Portal"] = {
453730,
},
["Canto Radiante"] = {
453731,
},
["Vômito Salobro"] = {
453732,
453733,
453747,
453748,
453757,
453760,
453761,
},
["Explosalga"] = {
453735,
453736,
453738,
453745,
453749,
458788,
},
["Chutar Sal"] = {
453739,
},
["Cão Fiel"] = {
453741,
},
["Orbes de Defesa Aérea"] = {
453742,
453743,
453750,
453756,
453767,
},
["Kit de Vela Ligeira de Paviligeiro"] = {
453753,
453759,
},
["Punição do Fogo Sagrado"] = {
453763,
},
["Nova de Fogo Sagrado"] = {
453766,
},
["Eco do Sorvedor do Meridiano"] = {
453770,
457507,
},
["Kill Credit: Kick Salt"] = {
453775,
},
["Chamas Titânicas"] = {
453776,
},
["Poder Manifesto"] = {
453783,
1245640,
},
["Agnolito do Ordeiro Terrano"] = {
453785,
},
["[DNT] Nerubian Carry Food Tray 01"] = {
453794,
},
["Surtos Potencializados"] = {
453799,
},
["Ferramentas de Coleta"] = {
453812,
463323,
},
["Componente do Caos Oculto"] = {
453813,
453817,
455326,
},
["[DNT] Cruisin' for a Bruisin'"] = {
453815,
453816,
453831,
},
["Fio Régio"] = {
453820,
453825,
},
["Recarga do Caos Oculto"] = {
453823,
},
["Ciclo de Energia"] = {
453828,
},
["Abort Conversations [DNT]"] = {
453842,
469374,
},
["Infusão Concentrada"] = {
453844,
},
["Energia Ressoante"] = {
453845,
453846,
453850,
},
["Periodic Webbing Aura [DNT]"] = {
453853,
},
["Salto da Montanha"] = {
453854,
453855,
},
["Vítima Encasulada"] = {
453856,
},
["Desforra do Oceano"] = {
453863,
453871,
455635,
},
["[DNT] Donating Aura"] = {
453866,
},
["Inspetor do Comércio"] = {
453873,
},
["Regurgitar Almas"] = {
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
["Cinzagris Reserva"] = {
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
["Giro da Seda"] = {
453888,
453889,
},
["[DNT] Alhainr Ghost Effect"] = {
453890,
},
["Informando"] = {
453893,
},
["Roxo Meia-noite"] = {
453894,
},
["[DNT] REMOVE Donating Aura"] = {
453895,
},
["Transformação de Haranir"] = {
453896,
456427,
468982,
474041,
},
["Canção do Esporo"] = {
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
["Brutalidade Demoníaca"] = {
453908,
},
["Geleca"] = {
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
["Morte lá de Baixo"] = {
453916,
},
["Forma Aperfeiçoada"] = {
453917,
},
["Gritos Incessantes"] = {
453918,
453936,
453943,
},
["Infusão Cósmica"] = {
453920,
1234571,
},
["Baú de Ornatos do Soberano"] = {
453922,
455871,
},
["Cuprum"] = {
453923,
},
["Teia - 5"] = {
453926,
},
["[DNT] Shortcut 1 Activation"] = {
453928,
},
["Saque do Equipamento de Batalha Vinculado ao Bando do Aventureiro"] = {
453929,
},
["Traje do Rei Esqueleto"] = {
453930,
},
["Grande Estrela"] = {
453932,
},
["Chave de Cofre Restaurada à Venda"] = {
453933,
467093,
1224304,
},
["Chave de Cofre Restaurada com Desconto"] = {
453934,
467087,
},
["Eclodindo..."] = {
453937,
},
["Agrilhoado pela Teia"] = {
453941,
},
["Teia - 10"] = {
453944,
},
["Mini ToS [DNT]"] = {
453952,
},
["Traje do Lorde Dourado"] = {
453961,
},
["Pilha de Cristais de Ressonância"] = {
453963,
467198,
},
["Traje de Aristocrata Sanguíneo"] = {
453966,
},
["Brado da Mãe-da-guerra"] = {
453967,
},
["Surgimento"] = {
453970,
},
["Raiva Sanguínea"] = {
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
["Evocar C.A.N.I.S."] = {
453977,
},
["C.A.N.I.S."] = {
453978,
453979,
453988,
},
["Evocar Fofura em Massa"] = {
453980,
},
["[DNT] Alhainr Nature Dissolve"] = {
453982,
},
["Administração de Poção"] = {
453985,
},
["[DNT] Stomp Slime"] = {
453991,
},
["[DNT] Despawn Summoned Spores"] = {
453992,
},
["Tomou Dose Recentemente"] = {
453996,
},
["Explosão Sobrepujante"] = {
453997,
},
["Garras de Alhanir"] = {
453998,
},
["Potência Duradoura"] = {
454001,
454002,
},
["C.A.N.I.S. Sonolento"] = {
454005,
},
["Lava Fervente"] = {
454013,
454215,
454216,
},
["[DNT] Faerin Sheathe"] = {
454018,
},
["Tempestário"] = {
454021,
},
["[DNT] Nature Dissolve Out + Transform Invis Stalker"] = {
454031,
},
["Designação Especial Desbloqueada"] = {
454041,
1240182,
1258416,
1271554,
1277255,
1278022,
1289808,
},
["Acordes Radiantes"] = {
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
["Refeição Substancial"] = {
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
["Substancialmente Bem Alimentado"] = {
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
["Dor Aguda"] = {
454192,
454193,
},
["Carga de Lodo"] = {
454198,
454201,
454205,
454206,
454212,
454213,
454304,
},
["Convocar Tempestade Relampejante"] = {
454200,
454202,
},
["Enraizamento Regenerativo"] = {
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
["Lava Raivosa"] = {
454283,
},
["[DNT] Lava Pit Visual"] = {
454284,
},
["Destino Induzido"] = {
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
["Tubulação do Encanador Terrano"] = {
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
["Segurar Baú"] = {
454309,
},
["Teias Farpadas"] = {
454311,
},
["[DNT] Thunderstorm Allowance"] = {
454313,
},
["Standing on the Tracks [DNT]"] = {
454315,
},
["Apito de Grande Felino"] = {
454320,
454490,
},
["Armadilha do Brejo"] = {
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
["Encanto da Chama"] = {
454349,
454354,
454356,
},
["Glória Radiante"] = {
454353,
458359,
462048,
},
["Correntes Rompantes"] = {
454372,
454376,
},
["Lodo Calcinante"] = {
454374,
},
["Arrebatamento Maléfico Aprimorado"] = {
454378,
},
["Concluir Recargas de Engenharia"] = {
454387,
},
["Picareta Amaldiçoada"] = {
454396,
454404,
454405,
461368,
},
["Rolo de Trama da Tecelã Requintada"] = {
454397,
},
["Ungá"] = {
454403,
454415,
454420,
454458,
},
["Clique do Grude de Seda de Aranha"] = {
454406,
},
["[DNT] 11.0 Z5 - Cosmetic - 11GFX_Web_BuffChest_State"] = {
454407,
},
["Criar para Torso"] = {
454408,
469461,
},
["Criar para Mão"] = {
454409,
469459,
},
["Criar para Cabeça"] = {
454410,
469458,
},
["Criar para Pernas"] = {
454411,
469457,
},
["Criar para Ombros"] = {
454412,
469456,
},
["Criar para Cintura"] = {
454413,
469455,
},
["Criar para Pulsos"] = {
454414,
469454,
},
["Grub fear aura [DNT]"] = {
454416,
454418,
},
["Realizar o Destino"] = {
454419,
454421,
},
["A Algibeira Cortada"] = {
454431,
},
["Marcha Inexorável"] = {
454432,
},
["Chegada da Morte"] = {
454433,
457333,
457343,
},
["Destino Definido"] = {
454435,
},
["Vômito Fedorento"] = {
454440,
},
["Tornando-se Pescador Algari"] = {
454441,
},
["Perícia em Pesca e Você"] = {
454442,
},
["Robalo Fluvial Calmo"] = {
454443,
},
["[DNT] WTF Storm"] = {
454444,
},
["Dar Peixe"] = {
454448,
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
["Bungá"] = {
454463,
},
["Flight Master (DNT)"] = {
454470,
},
["Aeronau: Asas 05 - Asa com Lanterna"] = {
454473,
},
["Aeronau: Traseira 02 - Multiescapamento"] = {
454474,
},
["Aeronau: Frente 05 - Lanterna"] = {
454475,
},
["Aeronau: Topo 03 - Zepelim"] = {
454476,
},
["Skardyn Jump - Rear Chasm 01 [DNT]"] = {
454477,
},
["Aeronau: Cor de Chassi 01 - Marrom"] = {
454478,
},
["Skardyn Jump - Rear Chasm 02 [DNT]"] = {
454479,
},
["Chuva da Cruzada"] = {
454481,
454486,
454487,
454500,
},
["[DNT] Wardstone Death"] = {
454482,
},
["Bênção Majestosa"] = {
454483,
454494,
},
["União com o Vento"] = {
454484,
},
["Golpes do Tigre"] = {
454485,
},
["Atirar Maçã Podre"] = {
454496,
454709,
454710,
},
["Garoupa com Tempero Crepuscular"] = {
454497,
455542,
},
["Ferocidade do Tigre"] = {
454502,
454508,
},
["Cisão Malformada"] = {
454521,
},
["Torrente Corrediça"] = {
454526,
454528,
454529,
454530,
454531,
},
["Salto Paralisante"] = {
454527,
},
["[DNT] Skardyn Kill Counter"] = {
454532,
456837,
},
["Theater Troupe: CANCEL OPT-IN Aura [DNT]"] = {
454538,
},
["Corte com Garra"] = {
454539,
},
["Pile of Barrels VFX [DNT]"] = {
454540,
},
["Rubble Spawned [DNT]"] = {
454545,
},
["Cifras Aprimoradas"] = {
454547,
},
["Trituração Aprimorada"] = {
454548,
},
["Tintas Aprimoradas"] = {
454549,
},
["Missivas Aprimoradas"] = {
454551,
},
["Runas Vantus Aprimoradas"] = {
454552,
},
["Baú do Ator Amador"] = {
454553,
},
["Baú do Ator Novato"] = {
454554,
},
["Baú do Ator Especialista"] = {
454555,
},
["Beijando"] = {
454567,
},
["Atirar Cálice"] = {
454572,
454573,
},
["Lançar Tapeçaria"] = {
454574,
454575,
},
["Waxbeard Charge No Provoke [DNT]"] = {
454581,
},
["Voo do Esquife"] = {
454582,
},
["[DNT] Choice Complete Credit"] = {
454590,
463432,
},
["Perseguição Devoradora"] = {
454596,
454598,
454599,
},
["Carregando Barril de Óleo"] = {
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
["Urrar"] = {
454610,
454611,
454612,
1214669,
1231044,
1264632,
1267112,
1311659,
},
["Falha Mecânica"] = {
454614,
454615,
454643,
454644,
},
["Demon Hunter Havoc 11.0 Class Set 2pc"] = {
454616,
},
["Transportando Bomba"] = {
454619,
1279688,
},
["Demon Hunter Havoc 11.0 Class Set 4pc"] = {
454626,
},
["Rapsódia de Lâminas"] = {
454628,
454665,
},
["Ativar ou Desativar Ímã de Sucata"] = {
454631,
},
["Flag Tracking  Quest [DNT]"] = {
454635,
},
["Meio-dia"] = {
454637,
},
["Coro Devorador"] = {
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
["Raio da Área de Impacto"] = {
454654,
1232886,
1263829,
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
["Nova Telúrica"] = {
454675,
},
["Skardyn Jump - Through Camp 01 [DNT]"] = {
454676,
},
["Bando Skardyn - Impacto no Solo da Investida com Salto"] = {
454678,
},
["<DNT> Arrow"] = {
454681,
455475,
},
["Pelino Tocado pelos Astros"] = {
454682,
},
["Oração"] = {
454689,
},
["Teleport to Ground Floor [DNT]"] = {
454692,
},
["Reerguer-se das Cinzas"] = {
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
["Fiando Teias"] = {
454700,
454722,
454751,
},
["Crosta Endurecida"] = {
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
["Descontrole Selvagem"] = {
454718,
454719,
},
["[DNT] Kill Me Ping"] = {
454723,
},
["Estilhaçamento Gravitacional"] = {
454725,
1229033,
1231937,
1238713,
1238726,
},
["Lince Segurando Carne"] = {
454727,
},
["Provendo Calor"] = {
454733,
},
["Saco de Ouro Tilintante"] = {
454738,
1282128,
},
["[DNT] Cosmetic - Nerubian Carry Food Tray 04"] = {
454739,
},
["Tamanho Amigável"] = {
454740,
},
["Babão"] = {
454741,
},
["Distribuindo Ingresso"] = {
454743,
},
["[DNT] Cosmetic - Nerubian Carry Food Cocktails"] = {
454745,
},
["Mordidinha Sem Querer"] = {
454764,
},
["Summoning (DNT)"] = {
454768,
},
["Teleportar para os Arquivos (MA)"] = {
454773,
},
["Fusão Anímica"] = {
454774,
},
["Teleportar de Volta para Dornogal (MA)"] = {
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
["Desfibrilação"] = {
454791,
},
["Bainha Elétrica"] = {
454792,
},
["Free Lamplighter from Webs [DNT]"] = {
454797,
},
["Elevação Mental"] = {
454798,
},
["Portador da Chama Tremeluzente"] = {
454799,
454954,
454961,
},
["[DNT] Kill Credit Scanner 3"] = {
454800,
},
["Bolsa de Engenharia"] = {
454801,
},
["Bolsa de Alquimia"] = {
454802,
},
["Bolsa de Joalheria"] = {
454803,
},
["Bolsa de Mineração"] = {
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
["Martelo da Oportunidade"] = {
454817,
454849,
454850,
454852,
},
["Enxame de Besouros"] = {
454818,
460034,
460047,
460048,
460050,
},
["Stone Beam [DNT]"] = {
454819,
},
["[DNT] Mole Rides Player"] = {
454820,
},
["Agarrão Imobilizante"] = {
454822,
454824,
},
["Mordisco Cruel"] = {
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
["Energia Inicial do Barão Hastanha"] = {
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
["Anular Magia"] = {
454842,
},
["Errou Só Por Um Tantão"] = {
454843,
454847,
},
["[DNT] Decrement Mole Count on Creator"] = {
454846,
},
["Carapaça Vestigial"] = {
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
["Ferida Infecciosa"] = {
454860,
472330,
},
["Feixe Escaldante"] = {
454861,
},
["Vivacidade do Fogo"] = {
454862,
},
["Carapaça Antimagia Inferior"] = {
454863,
},
["Espetos Terranos"] = {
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
["Impacto Treme-terra"] = {
454875,
454889,
454891,
},
["Teia Takt'ika"] = {
454876,
},
["Seta Takt'ika"] = {
454877,
},
["Glifo de Jabe"] = {
454885,
468603,
},
["Açoite Takt'iko"] = {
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
["Erguer a Mão"] = {
454895,
454896,
454898,
},
["Torre de Tesla"] = {
454899,
},
["Açoitador de Tesla"] = {
454900,
},
["Ira Cindida"] = {
454901,
454902,
454903,
454904,
454906,
},
["Carregando Bobina de Tesla"] = {
454908,
},
["Lançar Bobina de Tesla"] = {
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
["Surto Voltaico"] = {
454919,
},
["Nuvem de Poeira e Terra"] = {
454926,
464653,
},
["Acúmulo de Bile"] = {
454927,
454944,
},
["Força do Tigre"] = {
454943,
},
["Roda de Fiar da Vandateia"] = {
454947,
454956,
},
["Kill Credit: Tap List [DNT]"] = {
454952,
},
["Ronco - Som"] = {
454955,
},
["Presa Abatida"] = {
454957,
},
["Spawn Shadow Reward [DNT]"] = {
454958,
454959,
},
["Rumble - Sound + Visual"] = {
454960,
},
["Nota Harmônica"] = {
454963,
454966,
458031,
458063,
458064,
},
["Nota Harmônica Maior"] = {
454964,
454971,
},
["Show de Um Terrano Só"] = {
454967,
},
["Palco Central"] = {
454968,
},
["Memória do Monastério"] = {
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
["Vivacidade da Sombra"] = {
454975,
},
["Vivacidade da Natureza"] = {
454976,
},
["Vivacidade do Gelo"] = {
454977,
},
["Vivacidade da Luz"] = {
454978,
},
["Vivacidade do Arcano"] = {
454979,
},
["Vivacidade da Força"] = {
454980,
},
["Vivacidade da Feira"] = {
454982,
},
["Alcance Arcano"] = {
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
["Picareta do Competidor Algari"] = {
454997,
},
["Adaga do Competidor Algari"] = {
454998,
},
["Cetro do Competidor Algari"] = {
454999,
},
["Escudo do Competidor Algari"] = {
455000,
},
["Machado do Competidor Algari"] = {
455001,
},
["Espeto do Competidor Algari"] = {
455002,
},
["Montante do Competidor Algari"] = {
455003,
},
["Espada do Competidor Algari"] = {
455004,
},
["Rifle do Competidor Algari"] = {
455005,
},
["Lâmpada do Competidor Algari"] = {
455006,
},
["Pilar do Competidor Algari"] = {
455007,
},
["Cajado do Competidor Algari"] = {
455008,
},
["Tenacidade do Guardião"] = {
455011,
},
["<DNT> Marker"] = {
455014,
},
["[DNT] Scorching Beam Aura"] = {
455015,
},
["Mergulho Perverso"] = {
455016,
455027,
463272,
463274,
1309655,
1309701,
1309704,
},
["Cancelar Auras por Rótulo"] = {
455017,
},
["[DNT] Force Cast Auras"] = {
455018,
},
["Aniversário do WoW"] = {
455020,
},
["[DNT] Q03a/b/c - Quest Accept Conversation"] = {
455024,
},
["Rede Emaranhante"] = {
455026,
455032,
465615,
1218635,
},
["Evocar Bigodão"] = {
455029,
},
["Desaparecimento de Evocação"] = {
455030,
470536,
},
["Escuridão da Luz"] = {
455033,
},
["Evocar Espetadinha"] = {
455035,
455036,
},
["Evocar Fofinha"] = {
455037,
455038,
},
["Evocar Floquinho"] = {
455039,
455040,
},
["Evocar Gustavo"] = {
455041,
455042,
},
["Ataque ao Alvorecer"] = {
455043,
},
["Pegar Bandeira"] = {
455045,
},
["Bênçãos da Revoada Bronze"] = {
455050,
465631,
},
["Começar Trabalho"] = {
455055,
460809,
460922,
1224372,
},
["Eat Grub Achievement Aura [DNT]"] = {
455063,
},
["Costura Irritadiça"] = {
455065,
},
["Ping Caterpillar [DNT]"] = {
455067,
},
["Seta de Teia Voraz"] = {
455069,
},
["Poder da Floresta"] = {
455070,
},
["Injeção Rápida"] = {
455072,
},
["Infestado de Esporos"] = {
455073,
},
["Festerbloom Call [DNT]"] = {
455074,
},
["Free Pets [DNT]"] = {
455076,
},
["Perseverança do Senhor dos Escaravelhos"] = {
455078,
455080,
},
["Adepto do Boi Negro"] = {
455079,
},
["Guarda Elevada"] = {
455081,
},
["[DNT] Fog collector canceled warning"] = {
455082,
},
["Energizar Escaravelho Rachaconcha"] = {
455083,
},
["Portal NPC appearance - BC"] = {
455087,
455106,
},
["Tempestade Ampliada"] = {
455088,
455089,
},
["Montar no Fio"] = {
455092,
},
["[DNT] Golf Ball + Arrows"] = {
455095,
},
["Descarga Propagada"] = {
455096,
455097,
470532,
},
["Halo de Luz"] = {
455100,
},
["Ondas Esmagadoras"] = {
455102,
455133,
455155,
},
["Portal NPC appearance - DF"] = {
455103,
},
["Escuridão Serrilhada"] = {
455104,
},
["Portal NPC appearance - WoD"] = {
455105,
},
["Grânulo de Energia"] = {
455107,
},
["[DNT] Goblin Mole Cosmetic"] = {
455109,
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
["Maré Sombria"] = {
455120,
455125,
455127,
455128,
455175,
455275,
},
["Lanças de Permafrio"] = {
455122,
460590,
},
["Energia Condutora"] = {
455123,
},
["Despertando Tempestades"] = {
455129,
455130,
462131,
},
["Coração Sombrio"] = {
455131,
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
["Bênção da Fênix"] = {
455134,
455137,
},
["Magus Ameaçador"] = {
455135,
},
["Elixir da Determinação"] = {
455139,
455179,
455180,
},
["[DNT]Truffle Scented"] = {
455142,
},
["Golpes Acrobáticos"] = {
455143,
455144,
},
["[DNT] Collect Page"] = {
455145,
455151,
},
["Adotar Agnolito Marmocórdio"] = {
455146,
},
["Reiniciando o Console"] = {
455149,
},
["(DNT) Puzzle Solved, Credit"] = {
455150,
},
["Quebra Cruel"] = {
455153,
},
["[DNT]Energize Purple"] = {
455154,
},
["Convocar Ninhada"] = {
455158,
455164,
},
["Bruma Noturna"] = {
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
["Vingança Vivaz"] = {
455163,
},
["[DNT] EPE RTC"] = {
455165,
},
["Guia do Submundo"] = {
455171,
455172,
},
["[DNT]Energize Start"] = {
455173,
460179,
1216507,
1216983,
},
["Colisão Vulcânica"] = {
455174,
455178,
455181,
},
["Sorvedor Mental"] = {
455184,
},
["Onda Vivaz"] = {
455185,
},
["Destruição Vivaz"] = {
455187,
},
["Barragem Aniquiladora"] = {
455188,
455196,
455198,
456148,
},
["[DNT] Necropolis Visuals"] = {
455189,
456857,
},
["Broto da Morte"] = {
455190,
455192,
455230,
455231,
},
["[DNT] Thick Fog Aura"] = {
455193,
},
["Look At Me! (DNT)"] = {
455194,
},
["Mente Sorvida"] = {
455197,
455283,
},
["[DNT] Antifogmatic Override Aura"] = {
455200,
},
["Carne Caótica Condensada"] = {
455201,
},
["Esmagamento da Mina"] = {
455202,
455203,
},
["Alertar para Seguir"] = {
455205,
},
["Surto Desmontante"] = {
455207,
},
["[DNT] Kill Credit Golf Ball"] = {
455208,
},
["Poison Trap (DNT)"] = {
455210,
},
["Dando Petisco"] = {
455215,
},
["Golpes Drenantes"] = {
455223,
},
["[DNT] Tidal Guardian Lightning Cosmetic"] = {
455224,
},
["Cristais"] = {
455225,
455226,
},
["[DNT] Bunny Ping"] = {
455235,
},
["[DNT] Suspicious Rock Rumble"] = {
455240,
},
["Dragonblight - Lumber - Scenario Aura [DNT]"] = {
455243,
},
["Mod Speed 500%"] = {
455244,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry Dyed Silk Spool - Random Color"] = {
455246,
},
["Carregando Lenha Suspeitamente Leve"] = {
455247,
},
["Golpe com Lenha"] = {
455248,
},
["[DNT] Big Arrows"] = {
455254,
},
["Aglomerar"] = {
455256,
},
["Trommheim"] = {
455257,
},
["Val’sharah"] = {
455258,
},
["Estreito Tiragarde"] = {
455259,
472122,
},
["Campo Esporífero"] = {
455260,
455278,
455298,
455302,
},
["Drustvar"] = {
455261,
1262217,
},
["Vale Trovamare"] = {
455262,
},
["Revendreth"] = {
455264,
},
["Ardena"] = {
455265,
},
["Zereth Mortis"] = {
455266,
},
["Costa Desperta"] = {
455269,
},
["[DNT] Cask-cruncher Landing Knockback"] = {
455270,
},
["Chapada Ohn'ahrana"] = {
455271,
},
["Dádiva da Chama Pura"] = {
455272,
455429,
},
["Soco Abissal"] = {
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
["Mordida Infestada"] = {
455287,
},
["Eclipse Doce"] = {
455290,
455297,
455541,
},
["Constructo Antigo"] = {
455291,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry Crate 02"] = {
455292,
},
["Barreira Antiga"] = {
455293,
},
["Total de Pontos de Vida Curados"] = {
455294,
},
["Depositando..."] = {
455295,
455303,
},
["Total de Dano Causado"] = {
455296,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn06"] = {
455299,
},
["[DNT]Remove Potion Overrides"] = {
455300,
},
["Amassar"] = {
455301,
},
["Cura Pessoal a Ícaro Realizada"] = {
455306,
},
["[DNT] Cogwalker Projection pt 2"] = {
455309,
},
["[DNT] Q01 - Abandon Cover Spell"] = {
455311,
},
["Dano Pessoal Causado a Ícaro"] = {
455312,
},
["Veneno Revitalizante"] = {
455313,
},
["[DNT] Cogwalker Projection pt 1"] = {
455319,
},
["DpT Elevado Até Cancelado"] = {
455320,
},
["Acerto com Lenha"] = {
455321,
},
["[DNT] Q03a/b - Accept Spell"] = {
455324,
},
["Ensopado Tronco Sombrio"] = {
455325,
455331,
455335,
},
["Mina Caótica Revelada"] = {
455327,
455328,
},
["Determinação do Imersor"] = {
455329,
1249691,
},
["Maldição do Arroio Prateado"] = {
455330,
},
["Atropelando Tudo!"] = {
455333,
},
["Bater Carteira: Cera Borbulhante"] = {
455337,
},
["Interact 2 [DNT]"] = {
455341,
},
["Total de Pontos de Vida de Ícaro Curados"] = {
455347,
},
["Total de Dano Causado a Ícaro"] = {
455348,
},
["Interact 1 [DNT]"] = {
455349,
},
["Gelidez de Kx"] = {
455351,
},
["Espigões Ósseos Serrilhados"] = {
455352,
},
["Evocar Couraço Boca de Navalha Esquivo"] = {
455353,
},
["[DNT] Holding Bell"] = {
455356,
},
["Sombra de Nx"] = {
455361,
455362,
455364,
},
["Proclamação da Rainha"] = {
455363,
},
["[DNT] Time Extra Action"] = {
455379,
455381,
455382,
},
["Soco da Roda Dentada"] = {
455380,
},
["Toque Tóxico"] = {
455384,
},
["Nuvens de Feromônios"] = {
455385,
},
["Oferenda Condenada"] = {
455386,
},
["Reverberação Abissal"] = {
455387,
455416,
},
["Simbiose"] = {
455392,
455534,
455535,
455536,
455537,
463232,
463610,
},
["Infecções Vis"] = {
455396,
},
["Foice Purulenta"] = {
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
["Bandeira Terrana"] = {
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
["Degradação Atrófica"] = {
455415,
455598,
},
["[DNT] Tadpole Freed Counter"] = {
455418,
},
["Vela Minguante do Espeleologista"] = {
455419,
},
["Vela do Espeleologista"] = {
455420,
455427,
455440,
455444,
},
["[DNT] Test Mana-Tombs"] = {
455423,
},
["Músculo Eviscerado com Requinte"] = {
455424,
},
["Evocar Girinos"] = {
455425,
},
["Isca de Kobyss Ilusiva"] = {
455426,
},
["Difusão de Barreira"] = {
455428,
},
["Impacto de Arpão"] = {
455431,
1253047,
1293624,
1293638,
1293640,
1293643,
1293647,
},
["Insígnia de Arathor Rutilante"] = {
455432,
455433,
455434,
},
["Confidente de Vela"] = {
455435,
455445,
455448,
455453,
},
["Núcleo de Supertraje Instável"] = {
455436,
455441,
455454,
455455,
455456,
},
["Acender!"] = {
455443,
455480,
},
["Marca da Luz Drenante"] = {
455446,
},
["Chama Não Tão Suave"] = {
455447,
455479,
},
["Marca de Shatug"] = {
455449,
},
["Marco de F'harg"] = {
455450,
},
["Passo do Pavio da Pegadinha do Paviligeiro"] = {
455451,
},
["Emblema do Criassombras Kaheti"] = {
455452,
455467,
},
["Preservação Letal"] = {
455461,
455466,
455470,
455474,
},
["Ritual das Trevas do Criassombras Kaheti"] = {
455464,
},
["Evocar Canisvil das Trevas"] = {
455465,
},
["Luz Sifonada"] = {
455468,
},
["Vela Atroz Fétida"] = {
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
["Cera Nauseabunda"] = {
455481,
},
["Poder Subjugante"] = {
455483,
},
["Presa Removível"] = {
455484,
},
["Talho Lúgubre"] = {
455489,
455491,
},
["Alvoroço Sanguinário"] = {
455490,
},
["Coleção de Livros Arathi"] = {
455494,
},
["Sede Profunda"] = {
455495,
},
["Delay Credit Trigger [DNT]"] = {
455497,
455498,
},
["Estrategista Especialista"] = {
455499,
},
["Incensário Brilhodouro"] = {
455500,
},
["[DNT] Summon Wasp"] = {
455505,
},
["Dummy Ping Gossip [DNT]"] = {
455510,
},
["Relíquia Necrótica Inerte"] = {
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
["Aurora Tecida"] = {
455521,
455522,
457627,
},
["Crepúsculo Tecido"] = {
455523,
457628,
457630,
457655,
},
["Tecelagem Alvorecente"] = {
455526,
455527,
},
["Tecelagem Crepuscular"] = {
455529,
455530,
},
["[DNT] Test Underbog"] = {
455540,
},
["O Brotar do Deleite"] = {
455544,
},
["Espinhos Peçonhentos"] = {
455546,
1251556,
1251559,
},
["[DNT] Shurrai Weapon"] = {
455547,
},
["A Algibeira Rompida"] = {
455548,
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
["Coluna de Vento"] = {
455558,
},
["Furitérreo"] = {
455564,
},
["Oblação Diabólica"] = {
455569,
},
["Jogada do Mestre de Matilha"] = {
455572,
455611,
455615,
455621,
},
["Sombras de Prontidão"] = {
455573,
},
["Invocação do Sangue"] = {
455576,
},
["Sombras Fortalecedoras"] = {
455577,
},
["[DNT] Catch a Ride - Ping Prospera"] = {
455582,
},
["Caveira de Alhainr"] = {
455591,
},
["[DNT] Deepsflayer Patrol Ping Spell"] = {
455592,
},
["Relíquia Perdida no Tempo"] = {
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
["Relíquia Sanguínea de Zekvir"] = {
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
["Relíquia de Senciência"] = {
455602,
456708,
459108,
459109,
459112,
459113,
459116,
459117,
},
["Auxílio do Farim"] = {
455606,
455612,
1242351,
1242354,
},
["[DNT] Shurrai Energy"] = {
455608,
},
["Ataque da Manivela"] = {
455613,
455644,
},
["Call Niffen (DNT)"] = {
455614,
},
["[DNT] Cosmetic - 11GFX Web Root State - Base"] = {
455616,
},
["Guizol Gigazap"] = {
455618,
},
["Triangulando"] = {
455620,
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
["Chapéu Brilhabrilha"] = {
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
["Mortalha dos Afogados"] = {
455639,
455642,
},
["[DNT] Widget Controller"] = {
455645,
},
["Imperturbável e Umedecido"] = {
455646,
},
["Golpe da Legião Potencializado"] = {
455647,
},
["Esquife Roubado Apropriado"] = {
455648,
455652,
},
["Onda Sanguínea"] = {
455655,
},
["[DNT] Clean Up Q80566"] = {
455658,
},
["Andando no Esquife Roubado"] = {
455659,
},
["Sombras Aprisionantes"] = {
455662,
458840,
459541,
1225385,
},
["Localizador de História"] = {
455665,
},
["[DNT] Cogwalker Close to Rubble Ping"] = {
455668,
},
["Reforço de Luz"] = {
455669,
},
["[DNT] Force Summoner to Ping Energy Reading Bunny"] = {
455672,
},
["[DNT] Ping Energy Reading Bunny + Cogwalker"] = {
455673,
},
["Eco dos Azj'Aqir"] = {
455674,
},
["Scaling Skill Test (DNT)"] = {
455675,
},
["Ataque de Baixo"] = {
455676,
455682,
455686,
},
["Grade Umbrática"] = {
455679,
},
["Badulaque"] = {
455680,
456522,
456525,
},
["Intuição"] = {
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
["Escuridão Omissória"] = {
455793,
},
["Sussurros da Corte Sedosa"] = {
455794,
455796,
455798,
455807,
455811,
},
["[DNT] Void Dissolve + Transform Invis Stalker"] = {
455795,
},
["Poder de Cenarius"] = {
455797,
455801,
},
["Maldição dos Tentáculos"] = {
455800,
455802,
455806,
},
["Evocar Fenda"] = {
455809,
},
["Arrebentar Repolho"] = {
455812,
},
["Hold Bag [DNT]"] = {
455813,
1219444,
1253291,
},
["Colher Repolho"] = {
455815,
},
["Dragonas da Luz"] = {
455818,
},
["Impedimento do Ceifador"] = {
455819,
},
["Tesouro Incomum"] = {
455820,
455840,
},
["Injeção Impeditiva"] = {
455821,
},
["Tesouro Raro"] = {
455826,
},
["Tesouro Épico"] = {
455827,
},
["Linha de Tecelã Algari"] = {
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
["Desenterrando Trufas com um Durapaça"] = {
455845,
},
["Uma Bela Surra"] = {
455847,
},
["Marca da Paranoia"] = {
455849,
},
["Marca da Raiva"] = {
455850,
},
["Formação Instável"] = {
455854,
455856,
},
["Pisão Dissolvente"] = {
455860,
},
["Pancada de Peixe"] = {
455866,
},
["[DNT] Caustic Drone"] = {
455867,
},
["Espinhos Bioativos"] = {
455870,
457599,
},
["Forma Minúscula"] = {
455874,
},
["Nova da Reformação"] = {
455878,
},
["Torrente Ressonante"] = {
455879,
455883,
},
["[DNT] Clear Quest - Go Take Candle!"] = {
455880,
},
["Encontrar o Baú"] = {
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
463929,
},
["Peça de Odisseia Concluída"] = {
456287,
},
["[DNT] Weave-Rat Control - Resume Ping"] = {
455886,
},
["Tempestário Voltaico"] = {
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
["Ataque da Azerita"] = {
455893,
},
["Investida Ardente"] = {
455894,
},
["Ímpeto de Aço"] = {
455896,
},
["Verificador de Marca"] = {
455897,
455898,
},
["Estocada no Bucho"] = {
455901,
1283406,
},
["Estouro Trevoso"] = {
455902,
},
["Meleca Infiltrante"] = {
455904,
},
["Sopro Escaldante"] = {
455909,
455913,
},
["Ataque da Tempestade Voltaico"] = {
455910,
},
["[DNT] Weave-Rat Control - Stop Ping"] = {
455911,
},
["Meleca Solidificada"] = {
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
["Empalamento de Precisão"] = {
455923,
455925,
455926,
455930,
},
["Retornar ao Covil"] = {
455927,
455929,
459289,
},
["Salva de Chamas"] = {
455933,
455935,
455936,
},
["Carapaça do Comandante"] = {
455939,
456119,
},
["[DNT] Steam Aura"] = {
455942,
},
["Arroto Corrompido"] = {
455943,
},
["Remendando"] = {
455944,
469296,
1289298,
},
["Serenidade Absoluta"] = {
455945,
456499,
},
["[DNT] Patching SFX Aura"] = {
455947,
},
["[DNT] Patching SFX Periodic"] = {
455948,
},
["Bomba de Luz Roubada"] = {
455957,
455958,
},
["[DNT] Test Blood Furnace"] = {
455963,
},
["[DNT] Boss Cave Area Aura"] = {
455968,
},
["Pedra Fraturada"] = {
455971,
},
["[DNT] Danagh Holding Mem Gem"] = {
455973,
},
["[DNT] Console Sparks"] = {
455980,
1221056,
},
["Consertar console"] = {
455981,
456001,
456002,
456004,
456005,
456006,
},
["Encontrando um Baú"] = {
455982,
463933,
},
["[DNT] Ping Chive: Dig Spot A"] = {
455988,
},
["Perdição Gélida"] = {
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
["Fixo no Tempo"] = {
455995,
},
["Energia Inicial de Anub'arash"] = {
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
["Consertar Projetor de Possibilidades"] = {
456017,
},
["Subir aos Céus - Início"] = {
456020,
},
["[DNT] summon Chive"] = {
456022,
},
["[DNT] maintain summon Chive"] = {
456023,
},
["Pescador Presto"] = {
456024,
},
["[DNT] Set Pact Levels, All"] = {
456025,
},
["[DNT] Weave-Rat Control - Aura Cancel"] = {
456026,
},
["Troféu de Pesca"] = {
456034,
},
["Planador de Segurança Zum-zum"] = {
456035,
},
["Pacote Impulsionador Zum-zum"] = {
456036,
456041,
},
["Influência de Zekvir"] = {
456037,
464346,
},
["Mergulho Zum-zum"] = {
456039,
456040,
},
["Subir aos Céus - Confortável nas Alturas"] = {
456042,
},
["Subir aos Céus - Além do Infinito"] = {
456043,
},
["[DNT] Test The Botanica"] = {
456050,
},
["Missões Mundiais do Durapaça de Rak-Ush Desbloqueadas"] = {
456051,
},
["[DNT] Spawn Reverse Cast"] = {
456059,
},
["[DNT] Summoner Cosmetic Channel"] = {
456061,
},
["Carta de Negraluna Encrostada"] = {
456068,
},
["Fios Pegajosos"] = {
456072,
460789,
460798,
460799,
460808,
},
["Nível de Pesca"] = {
456078,
1258847,
1258989,
1269417,
1290196,
},
["Definhamento Abissal"] = {
456101,
},
["Tradução Polimórfica: Nerubiana"] = {
456122,
},
["Carapaça Farpada"] = {
456124,
},
["Jabe Venenoso"] = {
456125,
456198,
},
["Fio Buscador Algari"] = {
456126,
},
["Fio Pescador Algari"] = {
456127,
},
["Arremessando Temperos"] = {
456129,
},
["Remove Electrifying [DNT]"] = {
456134,
},
["Surto Ascendente Vulcânico"] = {
456142,
},
["O que é uma Linha de Tecelã Algari?"] = {
456150,
},
["Diário de Pesca - Aprender - O que é uma Linha de Tecelã Algari?"] = {
456151,
},
["Fio Buscador"] = {
456152,
},
["Diário de Pesca - Aprender - Fio Buscador"] = {
456153,
},
["Fio Pescador"] = {
456154,
},
["Diário de Pesca - Aprender - Fio Pescador"] = {
456155,
},
["Isquinha Habilidosa"] = {
456156,
1303623,
},
["Isca Sangrenta"] = {
456157,
458864,
},
["[DNT] Summon History Holder"] = {
456160,
},
["Meio Teleportado"] = {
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
["Erupção Subterrânea"] = {
456171,
456172,
},
["Analisando Anomalia"] = {
456173,
},
["[DNT]Grim Batol Death Plane Teleport"] = {
456175,
456196,
},
["Transposição Errática"] = {
456176,
},
["Pó Cadente"] = {
456177,
},
["[DNT] history de-summon ping"] = {
456178,
},
["Torneio de Pesca de Mereldar"] = {
456180,
},
["Diário de Pesca - Aprender - Torneio de Pesca de Mereldar"] = {
456181,
},
["Fúria da Cruzada"] = {
456183,
},
["Forçar Saque + Completar Missão"] = {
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
["Ilha de Dorn"] = {
456200,
456588,
459835,
},
["Fosso Ressonante"] = {
456201,
456589,
459814,
},
["Pouso Santo"] = {
456202,
456590,
},
["Azj-Kahet"] = {
456203,
456591,
},
["Caixa-de-céu do Sha da Raiva"] = {
456206,
456207,
},
["Pinça Dupla"] = {
456211,
},
["Marca de Gorribal"] = {
456214,
},
["Maldição do Peixe-carniçal"] = {
456216,
},
["[DNT] Arbauch Cogwalker Interact"] = {
456217,
},
["[DNT]Very Hungry Ploughworm"] = {
456218,
},
["Ativar Abotocatron"] = {
456225,
},
["Passivo Defensivo Geral - Couro"] = {
456226,
},
["Passivo Defensivo Geral - Malha"] = {
456227,
},
["Ondulação Oceânica"] = {
456229,
},
["Cuspir Carne Caótica"] = {
456233,
},
["Medidor de Escalada"] = {
456234,
},
["Delírio Aguilhoante"] = {
456235,
456245,
},
["Câmara Criogênica"] = {
456237,
456370,
456371,
},
["Hiperpirexia"] = {
456238,
458169,
},
["[DNT] kobold rummaging visual"] = {
456239,
},
["O Longo Inverno"] = {
456240,
},
["Pisão do Caos"] = {
456243,
},
["Abotocado"] = {
456247,
1216627,
},
["Despawn Clones, Cancel Conversations, Update Phases"] = {
456248,
},
["Acidente do Teleportador"] = {
456251,
456260,
},
["Corrupção Encadeada"] = {
456253,
},
["Fúria de Garras"] = {
456255,
},
["Esmagamento de Garra"] = {
456257,
456258,
},
["Sinalizador de Vaga-lume"] = {
456259,
462638,
462639,
},
["[DNT] Final Sting"] = {
456264,
},
["Surra Decepante"] = {
456265,
},
["Sucesso na Escalada"] = {
456266,
},
["Rápido, Rápido!"] = {
456267,
},
["Verificador de Escalada"] = {
456268,
},
["Punho de Algas"] = {
456269,
},
["Indução de Quebra"] = {
456270,
},
["Talho Heroico"] = {
456284,
},
["Peça de Duelo Concluída"] = {
456285,
},
["Peça de Comédia Concluída"] = {
456288,
},
["Peça de Melodrama Concluída"] = {
456289,
},
["Peça de Tragédia Concluída"] = {
456290,
},
["Salva do Feitor"] = {
456292,
456298,
},
["Sobrecarga de Depósito de Minério Enredado"] = {
456294,
},
["Evocar Aracnaranhas"] = {
456296,
},
["[DNT] Summon Superfan"] = {
456299,
},
["[DNT] Speed - Spawn Spell"] = {
456300,
},
["Talhonda"] = {
456302,
},
["[DNT] Superfan Waiting"] = {
456304,
},
["[DNT]Despawn Ping"] = {
456305,
},
["Aracnaranha"] = {
456307,
},
["Fragmentação Infernal"] = {
456310,
},
["\"Detector de Histórias\""] = {
456313,
},
["[DNT] History Finder override aura"] = {
456314,
},
["Bombardeio de Sinistrama"] = {
456317,
456324,
456329,
},
["[DNT] Evil Goat Trigger Aura"] = {
456318,
},
["Golpe da Escuridão"] = {
456319,
},
["Nova de Fogo Negro"] = {
456321,
},
["Espeto Venenoso"] = {
456326,
},
["Aglomerado de Cera"] = {
456331,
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
["Chuva da Morte"] = {
456338,
456340,
456342,
},
["[DNT] Debuff Kill Credit"] = {
456345,
},
["Evocar Horda Zumbi"] = {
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
["Potencializar Lacaios"] = {
456362,
},
["Cancel Scene (DNT)"] = {
456365,
467581,
},
["Criar Naco de Cera"] = {
456367,
},
["Normalização"] = {
456390,
},
["[DNT] Cave Aura"] = {
456391,
},
["Normalizar"] = {
456392,
},
["Pescador Prudente"] = {
456407,
},
["Jogar Peixe-carniçal"] = {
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
["Balanço Estilhaçante"] = {
456420,
458277,
458295,
464442,
},
["Dilema Arcaico"] = {
456421,
456422,
456423,
},
["[DNT] Titan Aura"] = {
456424,
},
["Ampola Torpe de Bile Kaheti"] = {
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
["Cera Aglomerada"] = {
456441,
},
["Bile da Ampola Torpe"] = {
456444,
},
["RedBerry Credit [DNT]"] = {
456446,
},
["[DNT] History attachment: shells"] = {
456448,
},
["Domo Arcano"] = {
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
["Alerta de Saída da Área"] = {
456460,
},
["[DNT]Abductor Web Beam"] = {
456462,
},
["Pontada Cítrica"] = {
456464,
},
["Nicky Wave Start Ping [DNT]"] = {
456465,
},
["Exaustão de Vagonete"] = {
456466,
},
["Channel (DNT)"] = {
456467,
456500,
456527,
456528,
462900,
},
["Golpeaço - Aura de Aparecimento"] = {
456469,
},
["[DNT] Clive tosses landmine"] = {
456475,
},
["Essência de Fogofrio"] = {
456476,
456534,
},
["[DNT] Cosmetic - Fire Wings"] = {
456490,
},
["Elemental (DNT)"] = {
456495,
},
["Ídolo da Força Bruta"] = {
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
["Ovo Marcado com Ácido"] = {
456501,
},
["Ovo Deformado"] = {
456502,
},
["Ovo Tremelicante"] = {
456503,
},
["Ovo Torpe"] = {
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
["KC: Evocar Reforço do Gêmeo Mau"] = {
456512,
},
["Prisão Frágil"] = {
456518,
},
["Pavio de Luz"] = {
456523,
},
["Badulaques de Combate"] = {
456542,
},
["Badulaques Utilitários"] = {
456543,
},
["Deleite de Píleo"] = {
456572,
},
["Tortinha Saborosa"] = {
456573,
},
["Golada Proteica"] = {
456576,
},
["Isquinha Perceptiva"] = {
456586,
1303624,
},
["Isca Real"] = {
456587,
},
["Tesouro de Cascudo"] = {
456592,
},
["Desacelerar!"] = {
456593,
},
["Velocidade Reduzida"] = {
456594,
},
["Sussurros das Profundezas"] = {
456595,
458863,
},
["Bênção de Barbadouro"] = {
456596,
},
["Coletando Gema Opaca"] = {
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
["Tratamento de Calor"] = {
456605,
},
["Circuito Vinculado"] = {
456606,
456607,
},
["[DNT] gem summon"] = {
456608,
},
["Tratando Gema com Calor"] = {
456610,
},
["Fila para a Rainha Ansurek"] = {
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
["Colocando Matriz"] = {
456624,
456631,
456633,
},
["Pilotar Esbordoador"] = {
456625,
460112,
},
["[DNT] Ping Gem: Aura expired"] = {
456628,
},
["Enteiamento Real"] = {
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
["Torrente de Tempestade Voltaica"] = {
456652,
},
["Bolsa de Itens Úteis"] = {
456660,
},
["[DNT] Root Mount"] = {
456661,
},
["Bolhas da Canalização"] = {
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
["Bênção Manchada de Sangue"] = {
456688,
459133,
459139,
459145,
},
["[DNT] Gem pickup summon"] = {
456693,
},
["Pisão Obsidiano"] = {
456696,
456697,
456701,
},
["Comandante Profano"] = {
456698,
},
["Ira Ascendente"] = {
456700,
},
["[DNT] Codex Appearance"] = {
456705,
},
["Caminhada Fásica"] = {
456717,
},
["Armadilha de Frio"] = {
456722,
},
["[DNT] Fire the Missiles"] = {
456724,
463317,
},
["Poder da Amizade!"] = {
456726,
456923,
456924,
456925,
456926,
456928,
},
["Cambaleado!"] = {
456727,
},
["Cães de Guerra!"] = {
456731,
456732,
},
["[DNT] \"Here's the Plan\" - Faerin's Shield Worn by Invisible Stalker"] = {
456733,
},
["Regeneração da Hidrocarapaça"] = {
456735,
},
["[DNT] Taxi Nodes Unlock"] = {
456738,
},
["Visão Etérea"] = {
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
["Retornando para a Chama"] = {
456750,
},
["Supergolpe Flamejante Vil!"] = {
456753,
},
["Rugido de Batalha!"] = {
456755,
},
["Pegar Vísceras"] = {
456757,
},
["Ira Elevada"] = {
456759,
},
["[DNT] Zone Selected"] = {
456761,
},
["Raiva Totem!"] = {
456763,
},
["Vento Crepuscular"] = {
456765,
456769,
456773,
},
["[DNT] Zone 1 Selected"] = {
456768,
},
["Carregando o Escudo de Faerin"] = {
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
["Versão da História Local do Gambito da Luz"] = {
456785,
},
["[DNT] Flag Intro + TP to Dornogal"] = {
456787,
},
["Borrifo!"] = {
456788,
456789,
456792,
456793,
472688,
1215906,
1215908,
},
["Lâmina Milhar"] = {
456790,
456791,
},
["Cofre de Sombrafuso"] = {
456794,
},
["Galhardete da Lenda Forjada"] = {
456798,
},
["Churrasqueira da Suzi"] = {
456800,
},
["[DNT] Cosmetic Channel - Chromie Channels at Codex"] = {
456802,
},
["Colisão Calamitosa"] = {
456803,
},
["Coletador de Reluzitas"] = {
456805,
},
["Mochila de Salto a Jato"] = {
456807,
456809,
},
["Poder Totêmico!"] = {
456808,
456821,
},
["Energia Inicial de E.D.N.A."] = {
456814,
},
["Salva de Punho Sísmico"] = {
456817,
456818,
},
["[DNT] Conversation: Codex Unstable"] = {
456819,
},
["Waxbeard RP Intro [DNT]"] = {
456822,
},
["Asas de Orweyna"] = {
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
["Cura da Bolha!"] = {
456833,
},
["Pintar a Cidade"] = {
456834,
},
["Mortalha do Além"] = {
456843,
},
["[DNT] Glimmer Moth Despawn"] = {
456846,
},
["Chutar Poeira"] = {
456847,
},
["Massacre de Macromísseis"] = {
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
["Projétil de Cera de Ouvido"] = {
456862,
},
["Bombas Gélidas"] = {
456863,
456870,
456871,
},
["Teia de Aterramento"] = {
456867,
},
["Dor de Azeroth"] = {
456872,
456887,
456890,
460807,
},
["Hidden Fear Aura [DNT]"] = {
456876,
},
["2 Martelos da Oportunidade"] = {
456878,
},
["Enmrgl!"] = {
456883,
1257926,
},
["Sedasa Régio"] = {
456885,
},
["[DNT]Ping Swarms"] = {
456886,
},
["Transferência Dimensional"] = {
456894,
},
["Salva Atrófica"] = {
456895,
},
["Forjar Maça"] = {
456900,
456901,
},
["Forjar Espadas"] = {
456902,
456904,
},
["Varredura Cerebral"] = {
456905,
1218051,
},
["Necklace Visual [DNT]"] = {
456906,
},
["[DNT] Q07b Kill Credits"] = {
456908,
},
["Túnel Kobold Destruído"] = {
456909,
457047,
},
["Kalec Anim [DNT]"] = {
456911,
},
["Salpicado"] = {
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
["Soslaio Sombrio"] = {
456938,
},
["Atrofia Virulenta"] = {
456939,
},
["Crueldade Demoníaca"] = {
456943,
1245633,
1245664,
},
["Maestria do Fogo Demoníaco"] = {
456946,
},
["[DNT] Scouting Map Zone 1 Abandon"] = {
456953,
},
["Dádiva do Rei Sol"] = {
456954,
},
["[DNT] Zone 1 Bread Crumb Completed Organically"] = {
456955,
},
["Ficar Bem Alimentado"] = {
456961,
1219179,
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
["Opção de Evento de Ilha"] = {
457024,
459846,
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
["Marca do Sicário"] = {
457052,
457129,
457157,
1273061,
},
["Foco Singular"] = {
457055,
457236,
1269406,
},
["Noite Preta"] = {
457058,
457280,
469637,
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
["Manto da Noite"] = {
457063,
},
["Fendas Instáveis"] = {
457064,
},
["Você venceu?"] = {
457065,
},
["Impulso do Desespero"] = {
457067,
457115,
},
["No Rastro do Sangue"] = {
457068,
},
["Towel in Hand [DNT]"] = {
457069,
},
["Arma no Ombro"] = {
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
["Chamas Indiscriminadas"] = {
457114,
},
["Alvo em Movimento"] = {
457116,
474293,
474296,
},
["<DNT> Aura"] = {
457121,
},
["[DNT] Shurrai Jump"] = {
457139,
},
["Canhão de Aguanegra"] = {
457140,
1213602,
},
["[DNT] Nerubian Sage - Cosmetic - Spools"] = {
457142,
},
["Fúria do Aspecto"] = {
457145,
},
["[DNT] Wagon Beckon Ping"] = {
457147,
},
["Impacto de Aguanegra"] = {
457148,
},
["Bandeira da Vitória Forjada"] = {
457156,
},
["Golpes Negros"] = {
457166,
457168,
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
["Vigor Gélido"] = {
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
["Fluxo da Batalha"] = {
457257,
457271,
},
["[DNT] Unseeming Enemy Active Aura"] = {
457261,
},
["[DNT] Cancel Unseeming Enemy Aura"] = {
457262,
},
["Raiva de Azeroth"] = {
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
["Propulsão para você!"] = {
457276,
464168,
},
["[DNT] Fragment Event Dome Visuals"] = {
457278,
},
["Dente de Tubarão Serrilhado"] = {
457304,
},
["[DNT] send boss spawn event on fail"] = {
457318,
},
["[DNT] Shurrai Land"] = {
457320,
},
["Vórtice da Raiva"] = {
457328,
457337,
},
["[DNT] Shurrai Spawn Cleanup"] = {
457330,
},
["[DNT] Test The Nexus"] = {
457340,
},
["Filhos da Chama"] = {
457341,
457348,
},
["[DNT] Summon Hot Rod 1"] = {
457346,
},
["Marcado para Colheita"] = {
457354,
457357,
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
["Indumentária: Drapeado de Cobre do Aventureiro Terrano"] = {
457395,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn02"] = {
457396,
},
["Regurgitar Mel"] = {
457398,
457462,
},
["Desconfiômetro"] = {
457399,
},
["Mordiscantes Picantes Substanciais"] = {
457401,
},
["Filé Caramelizado com Gengibre Substancial"] = {
457402,
},
["Velho Lobo do Mar Substancial"] = {
457403,
},
["Bolinho de Barbatana Substancial"] = {
457404,
},
["Sopa Adocicada Picante Substancial"] = {
457405,
},
["Peixe com Fritas Substancial"] = {
457406,
},
["Frutos do Mar Assados com Sal Substanciais"] = {
457407,
},
["Lombos Marinados Substanciais"] = {
457408,
},
["Assado de Mel Escaldante Substancial"] = {
457409,
},
["Pimentões da Caverna Recheados Substanciais"] = {
457410,
},
["Delícia do Pescador Substancial"] = {
457411,
},
["Costelas Pegajosas Substanciais"] = {
457412,
},
["Carne com Batata Substancial"] = {
457413,
},
["Almôndegas Agridoces Substanciais"] = {
457414,
},
["Carne-seca Crepuscular Tenra Substancial"] = {
457415,
},
["Peixe com Batatas Substancial"] = {
457416,
},
["Risoto de Micoflorescência Substancial"] = {
457417,
},
["Refeição Grau 1 Substancial"] = {
457418,
},
["Refeição Grau 2 Substancial"] = {
457419,
},
["Corrupção de Zekvir"] = {
457421,
},
["Grant Kill Credit: Earthen Tool [DNT]"] = {
457422,
},
["Conjurar Tempestade de Areia"] = {
457423,
},
["Sussurros Instáveis"] = {
457426,
},
["Evocando Espólios"] = {
457429,
463997,
},
["[DNT]Can Ride Hotrod"] = {
457433,
},
["Conjurar Redemoinho de Poeira"] = {
457434,
},
["Indumentária: Ornato Radiante do Senhor da Pilhagem"] = {
457435,
},
["Evocações do Éter"] = {
457438,
},
["[DNT] Hotrod Disable"] = {
457439,
},
["Tempestades da Maré"] = {
457442,
},
["Devora"] = {
457445,
},
["Ejeção Viscosa"] = {
457451,
457460,
},
["Armas da Dominação: Controlador"] = {
457453,
},
["Weapons of Conquest: On Aura Removed Start Quest"] = {
457454,
},
["Garras de Zekvir"] = {
457457,
},
["[DNT] Ride Recitation Seat Vehicle"] = {
457463,
},
["[DNT] Nerubian Sage - Cosmetic - Read - T3"] = {
457466,
},
["Fonte Umbrática"] = {
457470,
457498,
457501,
},
["Retorno da Rainha Ansurek"] = {
457471,
1214080,
},
["Corpo Fechado"] = {
457473,
},
["Summon Ping [DNT]"] = {
457474,
457477,
},
["Guarda do Chamaré"] = {
457481,
457493,
457496,
},
["Refeição Grau 4.2 Substancial"] = {
457482,
},
["[DNT] Maintain Stool Summon"] = {
457483,
},
["Caravaneiro de Serra Gris"] = {
457485,
},
["[DNT] Recitation Stool Summon"] = {
457486,
},
["Sopa de Entulho Substancial"] = {
457487,
},
["Asas do Lamento Estilhaçado"] = {
457489,
},
["[DNT] Create Conversation + Give Item"] = {
457492,
},
["Desfiar Fio"] = {
457497,
457500,
457634,
457635,
},
["Pilão"] = {
457506,
},
["[DNT] Cosmetic Elemental Shrink"] = {
457508,
457556,
},
["Jarro de Picles"] = {
457509,
},
["Tiro Rasgacaos"] = {
457510,
457511,
1220779,
1220780,
},
["Estratagema Sanguíneo"] = {
457512,
},
["Infestação de Zekvir"] = {
457516,
457519,
},
["[DNT] Nizrek Trail"] = {
457523,
},
["Hold Teacup [DNT]"] = {
457527,
},
["Palitinhos de Peixe Ardentes Substanciais"] = {
457528,
},
["Auxílio de Alleria"] = {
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
["Conjurar Glóbulo d'Água"] = {
457557,
},
["Conexão com Teia Sombria"] = {
457564,
},
["Cuspir Globos d'Água"] = {
457565,
},
["Confinamento Congelante"] = {
457567,
},
["Teleport Back (DNT)"] = {
457568,
},
["Revelação Arcaica"] = {
457577,
457579,
457580,
},
["[DNT] Cosmetic - Nerubian Skitterling Eating Leech"] = {
457581,
},
["Léxico dos Mistérios"] = {
457587,
457596,
},
["Iniciar Protocolo de Defesa"] = {
457588,
},
["Envolto em Luz"] = {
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
["Vísceras Embebidas de Bile"] = {
457597,
457598,
457900,
},
["Runa Vantus: Ulgrax, o Devorador"] = {
457610,
457611,
},
["Evocação da Rainha - Somente Som"] = {
457631,
},
["[DNT] Check Remove Extra Tunic"] = {
457632,
},
["Corrente do Corvatmo"] = {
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
["Crocolisco Dourado do Senhor da Pilhagem"] = {
457650,
},
["Câmera do Gambito da Luz"] = {
457653,
},
["Crocolisco Radiante do Barrileiro"] = {
457654,
},
["Crocolisco da Meia-noite do Senhor da Pilhagem"] = {
457656,
},
["Brasa Calcinante"] = {
457657,
457658,
1254645,
1254649,
},
["Crocolisco Desgastado do Senhor da Pilhagem"] = {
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
["Insígnia de Zelote Sureki"] = {
457683,
},
["Juramento de Zelote Sureki"] = {
457684,
457686,
},
["Bravura de Borraquilha"] = {
457685,
457687,
},
["Claudius"] = {
457689,
},
["Efeito de Corvatmo Recém-nascido"] = {
457691,
},
["(DNT) Kill Credit: Portal Stabilized"] = {
457701,
},
["(DNT) Kill Credit: Portal 02 Stabilized"] = {
457702,
},
["[DNT] Convoy Treasure - Dummy to PC"] = {
458177,
},
["(DNT) Kill Credit: Portal 03 Stabilized"] = {
457703,
},
["Other You [DNT]"] = {
457714,
1253073,
},
["Surto da Voragem"] = {
457727,
},
["Borralho Reluzente"] = {
457728,
457729,
},
["[DNT] Debug Profession Stats"] = {
457732,
},
["Ampola de Lampejo Caseira"] = {
457733,
},
["Shadow Teleport Visual Only [DNT]"] = {
457736,
},
["Bolsa Irrequieta do Enxame"] = {
457737,
457740,
},
["Dano Vil"] = {
457741,
},
["Enxameado"] = {
457742,
},
["[DNT] Excavating"] = {
457743,
},
["Bomba de Fusão Elemental"] = {
457757,
},
["Sair deste Lugar"] = {
457758,
},
["EXPLOSÃO"] = {
457768,
458421,
},
["Showoff (Arcane)>Applaud [DNT]"] = {
457772,
},
["Lendo em Voz Alta"] = {
457786,
},
["Esquife Roubado"] = {
457790,
457798,
},
["Kill Credit: Bombing Run"] = {
457791,
},
["Evocar Roboban Frenético"] = {
457793,
},
["Evocar Roboban Tático"] = {
457794,
},
["Evocar Roboban Utilitário"] = {
457795,
},
["Ataque Feroz"] = {
457796,
},
["Suprimentos de Batalha Portáteis"] = {
457800,
458829,
},
["Queimadura do Ritual"] = {
457804,
457813,
1297624,
},
["[DNT] Unseeming Shift - Check"] = {
457807,
},
["Pináculo Laçaventos"] = {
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
["Selo do Pacto Envenenado"] = {
457815,
457918,
},
["Cosmetic - Reading"] = {
457822,
},
["Carregando Sinalizador da Mão de Gob"] = {
457837,
},
["Acionar Mão de Gob"] = {
457838,
},
["Mão de Gob"] = {
457839,
457840,
457841,
},
["Beacon Laser - Cosmetic"] = {
457842,
},
["Incitar Trabalhadores"] = {
457853,
},
["Empalamento Espreitador"] = {
457858,
457867,
457868,
457869,
},
["Alto lá!"] = {
457875,
},
["Carapaça Ácida"] = {
457877,
},
["[DNT] Q07 Accept Event"] = {
457879,
},
["Memorial Kaheti"] = {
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
["Vento que te Guia"] = {
457913,
},
["Pináculo Laçaventos Portátil"] = {
457916,
},
["[DNT]Empowered Blood Parasites"] = {
457923,
},
["Recuperação Revigorante"] = {
457924,
},
["Potencial Peçonhento"] = {
457925,
},
["Estação de Recuperação Portátil"] = {
457926,
},
["Choque Peçonhento"] = {
457928,
},
["Barrilete de Recuperação"] = {
457929,
},
["[DNT] Give Access Aura to Threat List"] = {
457930,
},
["[DNT] Access Aura"] = {
457931,
},
["Indo Embora"] = {
457935,
},
["Eco Paralisante"] = {
457938,
},
["[DNT] Force Summon Reward to Threat List"] = {
457940,
},
["Terrores da Teia"] = {
457943,
},
["[DNT] Delay Reward Summon"] = {
457944,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_BookStack01"] = {
457946,
},
["Tornado Desmembrador"] = {
457947,
457948,
},
["Olhar Vigilante de Zekvir"] = {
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
["[DNT] World State Script - Skardyn Swarm - Breaker Complete Tally"] = {
457963,
},
["[DNT]Egg Glow"] = {
457964,
},
["Evocar Carango"] = {
457968,
},
["[DNT] Summon Grimla"] = {
457970,
},
["Fúria de Zekvir"] = {
457971,
457973,
},
["[DNT] Decrease Unseeming Enemy Aura"] = {
457976,
},
["Evocar Canhão Pesado"] = {
457980,
458851,
},
["Carretel de Fio Eterno Menor"] = {
457983,
},
["Carretel de Fio Eterno Inferior"] = {
457984,
},
["Carretel de Fio Eterno Maior"] = {
457986,
},
["Alucinação em Massa"] = {
457987,
},
["Fragmento Gotejante"] = {
457988,
458013,
},
["Agitação Glutônica"] = {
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
["Garra Mental"] = {
458003,
458004,
},
["[DNT] Cosmetic Spawn"] = {
458009,
458026,
},
["Feixe Transpositor"] = {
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
["Toque Maléfico"] = {
458029,
458131,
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
["Assombração Aprimorada"] = {
458034,
},
["Agouro Maligno"] = {
458041,
458043,
},
["[DNT] Spook Beetles - Ping Spell"] = {
458047,
},
["Elixir Nublacuca Semi-Deluxe"] = {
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
["Retalhador de Água"] = {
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
["Tormenta Marefúria"] = {
458069,
460072,
470516,
},
["Estouro da Crosta"] = {
458077,
458084,
458085,
458108,
},
["Carga do Cavalgaventos"] = {
458079,
458082,
458083,
458088,
458089,
458130,
458254,
},
["Batida Paralisante"] = {
458080,
458086,
},
["[DNT] Bile-Soaked Viscera"] = {
458081,
},
["Trabalho de Lâmina do Espreitador"] = {
458097,
},
["[DNT]Critter Despawn Aura"] = {
458100,
},
["Vidas Restantes"] = {
458103,
},
["[DNT] NPC Ride Hotrod"] = {
458105,
},
["Rasgo Glacial"] = {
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
["Rugido Assombroso"] = {
458113,
1281545,
1290801,
},
["[DNT] Wait a Minute Distract"] = {
458114,
},
["Malho Constritor"] = {
458115,
1281547,
},
["Chutar Objeto"] = {
458118,
458121,
},
["Passos de Caçador"] = {
458122,
458124,
458126,
},
["[DNT] Summon Convoy Treasure"] = {
458127,
},
["Feromônios do Quadrado Sedoso"] = {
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
["Influência do Vizir"] = {
458146,
},
["Salva Abrasadora"] = {
458147,
},
["Gêiser Cascateante"] = {
458149,
458157,
458165,
458181,
458185,
},
["Cataplasma de Polimorfia"] = {
458155,
458162,
},
["Disfarce da Fiandeira"] = {
458164,
},
["Grande Muralha"] = {
458167,
},
["Cidadão Privilegiado"] = {
458170,
},
["Removedor de Teias de Dahn Peçonhento"] = {
458171,
},
["Call CFP [DNT]"] = {
458172,
},
["Percepção do General"] = {
458174,
},
["Conhecimento de General"] = {
458175,
},
["Feromônio da Rainha"] = {
458178,
459199,
},
["Mapa de Boatos: Espionagem"] = {
458179,
},
["Coleira de Teia"] = {
458182,
},
["Mapa do Tesouro: Estoque de Fofocandeiro"] = {
458186,
},
["Mapa de Boatos: Recompensas"] = {
458187,
},
["Mapa do Tesouro: Memorial Abandonado"] = {
458188,
},
["Mapa de Boatos: Disrupção"] = {
458189,
},
["Mapa do Tesouro: Escavação Kaheti"] = {
458190,
},
["Guarda-conchas"] = {
458192,
458215,
458216,
},
["Ira das Marés"] = {
458193,
458206,
},
["Casca do Caos de Tala"] = {
458198,
458199,
},
["[DNT] Ouchpatcher Hock Hat Visual"] = {
458203,
},
["[DNT] Drendar Cosmetic Aura"] = {
458208,
},
["Lasers Sobrecarregados"] = {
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
["Ninho de Sedasa Régio"] = {
458229,
458230,
},
["Vigor de Zekvir"] = {
458238,
458243,
},
["Call Fareeya [DNT]"] = {
458251,
},
["Frost Channeling (DNT)"] = {
458255,
},
["Borrifo Espumante"] = {
458256,
458260,
},
["Arrancado da Realidade"] = {
458265,
458362,
460675,
},
["Projétil Irrompente"] = {
458266,
458267,
},
["Simulacro Cósmico"] = {
458272,
458340,
460452,
460453,
},
["Centelhas Descalibradas"] = {
458288,
},
["Dilatação da Morte"] = {
458289,
},
["Explosão da Fenda Sombria"] = {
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
["Conduíte da Penumbra"] = {
458301,
458303,
458356,
468584,
},
["Capitã Garrick"] = {
458306,
},
["[DNT] Venomous Crunch"] = {
458307,
},
["Escavar Marisco"] = {
458308,
},
["Senhora da Guerra Bekka Sinistracha"] = {
458309,
},
["Crenna Filha da Terra"] = {
458313,
},
["Henrique Garrick"] = {
458314,
},
["Aleatório"] = {
458315,
458317,
458341,
458379,
458380,
},
["Ball Roll [DNT]"] = {
458316,
},
["Impacto Titânico"] = {
458319,
458320,
458327,
458329,
},
["Seguidor"] = {
458324,
},
["Dança Evasiva"] = {
458325,
},
["<DNT> Dummy"] = {
458326,
459324,
},
["[DNT] Summon Renzik"] = {
458328,
},
["Traje de Meca de Diamante"] = {
458335,
},
["[DNT] Summon Gazlowe"] = {
458339,
},
["Mereida Caçaboa"] = {
458342,
},
["Shuya Sinistracha"] = {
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
["Evocar Carango, Reiniciar 1"] = {
458363,
},
["[DNT] \"Here's the Plan\" - Backup \"Listen to Faerin\" Conversation"] = {
458367,
},
["Espinhoso"] = {
458372,
458376,
458483,
459154,
},
["Defesa Montada"] = {
458374,
},
["Eco da Centelha dos Magos"] = {
458375,
},
["[DNT] Female Earthen/Dwarf Taking Notes"] = {
458385,
463562,
},
["Até Você Tem Limites"] = {
458386,
},
["Vapores Medonhos"] = {
458406,
458408,
},
["Céu Obscurecido"] = {
458416,
458417,
458418,
458419,
1234044,
1234047,
1234049,
1234050,
1234051,
1234052,
1236294,
1244354,
},
["Despawn Clones, Cancel Conversations, Update Phases, Leave Vehicles"] = {
458420,
},
["Molhar a Mão"] = {
458422,
},
["Retalhar!"] = {
458424,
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
["Infusão do Lótus"] = {
458431,
},
["Chifre Sombrio"] = {
458434,
},
["Intelecto Inspirado"] = {
458437,
},
["Controle de Tráfego Aéreo de Nerub-ar"] = {
458440,
},
["[DNT] Awakening The Machine - Wave Reward"] = {
458453,
},
["Hobgoblin Crate Hold [DNT]"] = {
458457,
},
["Tintura Torpe"] = {
458475,
},
["Tintura Trombótica"] = {
458476,
},
["Substituir Cor da Barra de Mana - Vermelho"] = {
458490,
},
["11.0 Z1 - Max Level - Spell - TEST (RPS)"] = {
458495,
},
["Lâminas de Peçonha"] = {
458504,
458505,
},
["[DNT] 11.0 Z1 - Max Level - 05 - Lufsela Totem Backpack (RPS)"] = {
458506,
},
["Reencadernando"] = {
458507,
},
["Rasgo Cósmico"] = {
458509,
1231097,
},
["[DNT] Generic - Creature - Alpha Fade Out (1 sec) - Immune + Uninteractible - Combat/Move Interrupts"] = {
458511,
},
["[DNT] Faction Change Cleanup"] = {
458515,
},
["Pedra Catalisadora Nerubiana Luminosa"] = {
458517,
},
["Montar Saltamata"] = {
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
["Anub'arash de Pelúcia"] = {
458562,
458622,
},
["Colecionador de Ossos"] = {
458572,
},
["Doce Favorito de Takazj"] = {
458596,
458779,
},
["Canto Hipnótico"] = {
458602,
458606,
458763,
458766,
},
["Resistir à Canção"] = {
458607,
},
["Botão Extra de Pelúcia"] = {
458609,
},
["Bolsa de Pedras da Bravura do Imersor"] = {
458611,
},
["Bolsa de Reagentes do Imersor"] = {
458612,
},
["Bolsa de Cristais de Ressonância do Imersor"] = {
458613,
},
["Bolsa de Ouro do Imersor"] = {
458614,
},
["Arremessar Pelúcia"] = {
458615,
},
["Presas Derretidas"] = {
458616,
458625,
},
["[DNT]Slime Burst"] = {
458618,
},
["Deixa Cozinhar"] = {
458627,
},
["Frying Pan Spawn [DNT]"] = {
458640,
458647,
},
["[DNT] Party Test Spell"] = {
458641,
},
["Embaralhador Sônico"] = {
458645,
458655,
458772,
},
["Nevoeiro de Maldição"] = {
458646,
458648,
},
["Salvar o Dia"] = {
458650,
},
["Girassol - Aura de Aparecimento"] = {
458652,
},
["Aurália - Aura de Aparecimento"] = {
458658,
},
["Bô"] = {
458660,
},
["Giralenha"] = {
458661,
},
["Arathi Capturado"] = {
458663,
},
["Caudacera Capturado"] = {
458664,
},
["Jurada Capturada"] = {
458665,
},
["Lasers Arcanos"] = {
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
["Runa Vantus: O Terror Sanguino"] = {
458701,
458709,
},
["Runa Vantus: Sikran, Capitão dos Sureki"] = {
458702,
458710,
},
["Runa Vantus: Rasha'nan"] = {
458703,
458711,
},
["Runa Vantus: Prolemante Ovi'nax"] = {
458704,
458712,
},
["Runa Vantus: Princesa do Nexus Ky'veza"] = {
458705,
458713,
},
["Runa Vantus: A Corte Sedosa"] = {
458706,
458714,
},
["Runa Vantus: Rainha Ansurek"] = {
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
["Grau ?"] = {
458732,
1260976,
},
["Carapaça Tocada pelo Caos"] = {
458735,
},
["Call Rannan  [DNT]"] = {
458736,
},
["Disfarce da Empreendimentos S.A."] = {
458737,
},
["Vitríolo Ossificado"] = {
458744,
458745,
},
["[DNT] Elemental Channel"] = {
458751,
},
["Seta Sulfúrica"] = {
458770,
},
["Botão Extra de Doce"] = {
458773,
},
["Jogar Doce"] = {
458774,
},
["Aura de Detecção de Amor"] = {
458789,
},
["Convocar Assolíneos"] = {
458792,
458795,
},
["Cancelar Vínculo de Amizade"] = {
458797,
},
["Terra Sobrecarregada"] = {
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
["Repreensão Calcinante"] = {
458804,
},
["Fazer Nublacuca Deluxe"] = {
458811,
},
["Elixir Nublacuca Infinito"] = {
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
["Título: Testemunha do Kirin Tor"] = {
458818,
},
["Reverse Ping Test [DNT]"] = {
458823,
458824,
},
["Visual: Unsheathe + Ready 2h"] = {
458825,
},
["Furor Etéreo"] = {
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
["Girassombra"] = {
458834,
458836,
},
["Estouro de Supressão"] = {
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
["Marca do Torneio"] = {
458859,
},
["IGNORAR CÉREBRO DE IA"] = {
458861,
},
["Mochila Voadora na Caixa"] = {
458865,
459017,
459045,
463760,
},
["Chamado Espreitador"] = {
458866,
458867,
458868,
458869,
458870,
458871,
},
["Liberdade Energizada"] = {
458887,
},
["[DNT] Spawn Ravageling Visual"] = {
458889,
},
["Frenesi Devastador"] = {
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
["Reforço Metálico"] = {
458915,
},
["Ferramenta Aprimorada Garraférrea"] = {
458929,
458930,
458931,
},
["Arma Afiada Garraférrea"] = {
458932,
458933,
458934,
},
["Arma Balanceada Garraférrea"] = {
458935,
458936,
458937,
},
["[DNT] Stormrook Overloaded Override - Narrow Cone"] = {
458957,
},
["Dissolução de Ilusão"] = {
458977,
},
["Indumentária: Golem Colheiteiro Roto"] = {
458981,
},
["[DNT] Test Gundrak"] = {
458995,
},
["[DNT] Slime drops gem visual"] = {
458997,
},
["Ímpeto da Liberdade"] = {
459001,
},
["Teia - Expandir e Encolher"] = {
459014,
},
["Aplaudir a Aliança"] = {
459018,
459019,
459020,
},
["Indumentária: Golem Colheiteiro Remendado"] = {
459021,
},
["Terraço da Majestade"] = {
459023,
},
["Websplode (DNT)"] = {
459040,
},
["Matar Visgos"] = {
459042,
},
["Empurrar Carrinho"] = {
459047,
459048,
},
["Evocar Vagonete de Minério"] = {
459057,
459062,
},
["Caixa Lacrada"] = {
459063,
},
["Backup Credit [DNT]"] = {
459077,
1255895,
},
["Urrar Horda"] = {
459078,
459079,
459080,
},
["Indumentária: Golem Colheiteiro Encardido"] = {
459081,
},
["Indumentária: Golem Colheiteiro Surrado"] = {
459082,
},
["Clear All Shapeshifts, Transforms and Mirror Images - Self [DNT]"] = {
459084,
},
["[DNT] Wagon Bot Aura"] = {
459167,
},
["[DNT] Parachute Failsafe"] = {
459169,
},
["Massacre da Val'kyr"] = {
459171,
459490,
459493,
},
["Acrescentar Afixo de Pedra-chave: Concentrada"] = {
459174,
},
["Acrescentar Afixo de Pedra-chave: Espinhosa"] = {
459175,
},
["Acrescentar Afixo de Pedra-chave: Imprudente"] = {
459176,
},
["Acrescentar Afixo de Pedra-chave: Harmonizada"] = {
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
["Tecegemas Nerubiano"] = {
459187,
},
["Mão de Reshkigaal"] = {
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
["Revestimento de Cera Reforçada"] = {
459206,
},
["Hologema Parcialmente Carregada"] = {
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
["Pergaminho de Impulso"] = {
459222,
459227,
},
["Ganhando Impulso"] = {
459224,
},
["[DNT] Dome Visuals"] = {
459226,
},
["Embalo Máximo"] = {
459228,
},
["Impacto em Alta Velocidade"] = {
459231,
},
["[DNT] RP Chat Bubble on Alleria"] = {
459237,
460447,
},
["[DNT] Rappelling Cosmetic"] = {
459243,
},
["Morto - Guarda do Comboio"] = {
459249,
},
["[DNT] Radlock End Battle Knockback 1. Target Discovery"] = {
459252,
},
["Boss End Battle Knockback 2. Knockback"] = {
459253,
464208,
},
["Sinal do Carregador"] = {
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
["Abate - Riquixacna"] = {
459262,
},
["Kobold Carry Goods [DNT]"] = {
459265,
},
["Say Ping [DNT]"] = {
459268,
459270,
},
["Estilhaços Cósmicos"] = {
459273,
},
["Coalescência Fortalecedora"] = {
459281,
},
["Entrar no Fosso Ressonante"] = {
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
["Inteligência Engarrafada"] = {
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
["Espalhadores de Teia"] = {
459307,
1224766,
},
["Confins Ascendentes"] = {
459311,
},
["Evocar Carango, Reiniciar 2"] = {
459317,
},
["[DNT] Pressure Plate Active VFX"] = {
459319,
},
["[DNT] Cancel Channel"] = {
459323,
},
["Arena de Kili-zar"] = {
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
["Maestria do Trilha-tempo"] = {
459337,
},
["[DNT] Summoner Missile"] = {
459339,
},
["[DNT]Rappeling Rope Channel (current target, Spell Hand Left caster, Chest target)"] = {
459346,
},
["Lamento da Prolemadre"] = {
459347,
459348,
459355,
},
["[DNT] Timeline Scene: Stay a While - Magni & Dagran"] = {
459351,
},
["Desaparecimento de Titã"] = {
459353,
},
["Kordac Combat Start RP [DNT]"] = {
459356,
},
["Parar de Escalar"] = {
459357,
},
["Ativando Umbrovisor"] = {
459363,
459364,
459366,
},
["[DNT] Acid Spit"] = {
459368,
},
["Sombra Coalescida"] = {
459391,
},
["Condição Crítica"] = {
459404,
},
["Agonias Vorazes"] = {
459440,
},
["Pifado"] = {
459443,
},
["Pilotar a Moto"] = {
459445,
},
["Escrivaninha do Feitor"] = {
459446,
459447,
},
["Armadura Acolchoada"] = {
459450,
},
["<DNT> Burst of Experience"] = {
459451,
},
["[DNT] Shortcut 02"] = {
459454,
},
["Instintos de Rastreador"] = {
459455,
},
["[DNT] Shortcut 2 Progress"] = {
459458,
},
["[DNT] Shortcut 2 Activation"] = {
459459,
},
["Aprisionamento com Piche"] = {
459460,
},
["Carga com Salto"] = {
459464,
},
["Traje Camuflado"] = {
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
["Momento Oportuno"] = {
459488,
1267208,
},
["[DNT] Ping Robot"] = {
459491,
},
["[DNT] Cancel Ping"] = {
459492,
},
["Enraizamento Aleatório do Reno"] = {
459500,
},
["Atordoamento Aleatório do Reno"] = {
459501,
},
["Pontas Serrilhadas"] = {
459502,
},
["Bomba Aleatória do Reno"] = {
459503,
},
["Bomba Cáustica"] = {
459504,
459505,
459510,
459516,
},
["Sinalizador Reluzente"] = {
459506,
},
["Instintos Territoriais"] = {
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
["Bálsamo de Emergência"] = {
459517,
459521,
},
["Dismount Rider [DNT]"] = {
459518,
},
["Investida com Salto de Proximidade"] = {
459519,
},
["[DNT] Lower Stability by 2"] = {
459520,
},
["Tear da Fiandeira"] = {
459523,
},
["Flecha Fatal"] = {
459524,
459772,
459773,
},
["Estouro Tecido"] = {
459525,
459526,
},
["Causas Não Naturais"] = {
459527,
459529,
},
["Mortalha do Infiltrador"] = {
459531,
},
["Bom de Briga"] = {
459533,
},
["Dedo no Gatilho"] = {
459534,
},
["[DNT] Test Shattered Halls"] = {
459536,
},
["[DNT] Test Forge of Souls"] = {
459540,
},
["Arsenal Especializado"] = {
459542,
},
["[DNT] Test Utgarde Keep"] = {
459543,
},
["[DNT] Test Azjol-Nerub"] = {
459544,
},
["Sem Ressentimentos"] = {
459546,
459547,
},
["[DNT] Wold Shutdown"] = {
459548,
},
["Na Jugular"] = {
459550,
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
["Extensão Fantasma"] = {
459559,
},
["Encontrar Ferramenta"] = {
459563,
1224323,
1224326,
},
["Mordida da Peçonha"] = {
459565,
},
["Mega-resgate 21 Mil-mais"] = {
459568,
},
["[DNT]Rappeling Rope Channel (current target, Chest caster, Chest target)"] = {
459570,
},
["Coleira de Basilisco"] = {
459571,
459575,
459597,
},
["[DNT] Hail Wagon"] = {
459573,
},
["Gancho Automático de Borraquilha"] = {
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
["Adquirir Escritura do Gallagio"] = {
459582,
},
["[DNT] Acquire Deed"] = {
459583,
},
["Mira Fatal"] = {
459585,
},
["Mega-resgate 21 Mil-maisindo"] = {
459588,
1224351,
},
["Fazer o Pessoal Falar"] = {
459629,
459630,
462598,
462599,
1227046,
1227047,
},
["Bigorna Nerubiana"] = {
459631,
459633,
},
["Holding Arathi Mug [DNT]"] = {
459634,
},
["Revestimento Quitinoso"] = {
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
["Joia Real Sureki"] = {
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
["Perfeição Enlouquecedora"] = {
459676,
},
["Jaula Fásica"] = {
459677,
},
["[DNT] Map Purchase Check"] = {
459680,
},
["Uno com o Fungo"] = {
459686,
459707,
},
["Peçonha Explosiva"] = {
459689,
},
["Cascos Trovejantes"] = {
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
["Caldeirão Necrótico"] = {
459720,
},
["[DNT] Scatter Treasure"] = {
459721,
459723,
459763,
459764,
},
["Redefinir Encanamento"] = {
459724,
},
["Brasas Derretidas"] = {
459725,
},
["Chamado do Mestre da Caça"] = {
459730,
459731,
},
["[DNT] Investigate"] = {
459732,
474674,
474675,
474676,
},
["Evocar Fenryr"] = {
459733,
459735,
},
["Evocar Hati"] = {
459738,
459739,
},
["Phase Trap [DNT]"] = {
459740,
},
["Reagentes Contagiosos"] = {
459741,
},
["[DNT] Clear Paperwork"] = {
459742,
},
["Recipiente de Sangue Negro"] = {
459744,
},
["[DNT] Conversation: Start 02"] = {
459745,
},
["[DNT] Conversation: Start 03"] = {
459746,
},
["Teleporte para o Porto de Ventobravo próximo"] = {
459749,
459750,
459752,
},
["Bombabola"] = {
459754,
465484,
465557,
1221380,
},
["Teleporte para a Barreira Dranosh'ar"] = {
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
["Resíduo Cósmico"] = {
459782,
459785,
459831,
},
["Tiros Penetrantes"] = {
459783,
},
["Cinzas de Al'Ar Douradas"] = {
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
["Barragem de Tiros Rápidos"] = {
459800,
},
["Caçador de Presas Pequenas"] = {
459802,
},
["[DNT] Quest Phase Interaction"] = {
459804,
},
["Poder do Rei Trovão"] = {
459809,
},
["Ajudando Goblin"] = {
459812,
459815,
459816,
459817,
},
["[DNT] Enter Coreway Hall"] = {
459813,
},
["Filamentos Cortados"] = {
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
["Bolsos Repletos de Enxofre"] = {
459828,
459830,
459834,
},
["Absorvendo Engenheiros"] = {
459833,
459836,
},
["Furacão Dardejante"] = {
459839,
459841,
},
["Concede Progresso do Companheiro"] = {
459840,
1222901,
},
["Soco Extrator"] = {
459842,
},
["Malabarismo com Granadas"] = {
459843,
470488,
470492,
1253246,
},
["Espetos Perfurantes"] = {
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
["Adicionar Página"] = {
459857,
459858,
},
["Teleport - Earthcrawl Mines (DNT)"] = {
459860,
},
["Flanco Exposto"] = {
459861,
459864,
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
["Adrenalina Simbiótica"] = {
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
["Ferocidade Primeva Implacável"] = {
459922,
459962,
},
["Maldição de Sedanera"] = {
459923,
},
["Garras Ceifantes"] = {
459925,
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
["Carregando Tábua"] = {
459928,
},
["[DNT] Horde Mug"] = {
459929,
},
["Detector GBBG"] = {
459930,
},
["Revirando o Lodo"] = {
459935,
},
["Peçonha de Terralém"] = {
459939,
459941,
459954,
},
["Chamar Motociclistas"] = {
459943,
},
["[DNT] Summon Bikers"] = {
459945,
},
["Passeio de Mochila Voadora"] = {
459946,
471596,
471597,
},
["[DNT] Update Phases and Zone Auras"] = {
459947,
},
["Reproduzir Cena [MMD]"] = {
459951,
460128,
},
["Wrest"] = {
459957,
459958,
},
["Vantagem do Flanqueador"] = {
459964,
},
["Troca de Figurino: Kobold"] = {
459965,
},
["Troca de Figurino: General Terrano"] = {
459966,
},
["(DNT) Credit for Map Choice"] = {
459967,
},
["Troca de Figurino: Luminar"] = {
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
["Bum Viagem!"] = {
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
["Tranquilizante de Kodo"] = {
459983,
},
["Kill Credit: Shipment Searched"] = {
459984,
},
["Manipulação"] = {
459985,
1262062,
},
["Enxame Irrompente"] = {
459986,
},
["Tranquilizante de Demossauro"] = {
459991,
},
["Sem Destino"] = {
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
["Pé-na-Tábua G-99"] = {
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
["Troca de Figurino: Kobyss"] = {
460019,
},
["Bile Túrbida"] = {
460023,
},
["Troca de Figurino: Herói Terrano"] = {
460025,
},
["Troca de Figurino: Skardyn"] = {
460029,
},
["Celebratory FX [DNT]"] = {
460030,
},
["(DNT) Kalecgos Arrives"] = {
460032,
},
["Questionário sobre Satisfação no Trabalho"] = {
460037,
460042,
},
["Manutenção de Choque"] = {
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
["Pegando Picareta"] = {
460054,
},
["[DNT] Pickaxe Interact"] = {
460055,
460078,
},
["[DNT] Buried Object"] = {
460062,
460067,
460068,
460069,
460071,
},
["[DNT] Torch Activation"] = {
460066,
},
["Tempestade da Ruína"] = {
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
["Caça-ficha"] = {
460077,
1224373,
},
["AMP Test Spell 3 [DNT]"] = {
460079,
},
["Áreas de Mineração"] = {
460080,
},
["Galhardete da Lenda Desvinculada"] = {
460082,
},
["Galhardete do Estrategista Desvinculado"] = {
460083,
},
["Real Oficial"] = {
460088,
460117,
},
["[DNT] AOE Snap"] = {
460089,
},
["[DNT] AOE Snapping"] = {
460090,
},
["Conferindo Classificação"] = {
460091,
},
["[DNT] Check Leaderboard"] = {
460093,
},
["Pela Horda"] = {
460095,
1277849,
},
["Matem Tudo o que se Mexer!"] = {
460096,
},
["Fantasia de Vol'jin"] = {
460097,
},
["[DNT] Ride Boat"] = {
460098,
},
["[DNT] Detective Transition"] = {
460101,
},
["Batida na Terra"] = {
460102,
},
["Queimar Cartaz"] = {
460104,
},
["Presas de Mannoroth"] = {
460105,
},
["Lok'tar Ogar!"] = {
460113,
460713,
},
["Que magia é essa?"] = {
460114,
},
["Suma"] = {
460115,
},
["Reparo"] = {
460116,
465953,
},
["Crafting Order - Kill Credit"] = {
460118,
},
["[DNT] Debt Marker Collected"] = {
460121,
},
["Carregar Recipiente"] = {
460125,
468668,
469892,
},
["Entregar Nota de Débito"] = {
460131,
},
["Tesouro Explosivo"] = {
460132,
},
["Devolver Notas de Débito"] = {
460137,
460139,
460141,
1221439,
1221440,
},
["Enxame de Minas Rastejantes"] = {
460138,
},
["Fantasia de Hadggar"] = {
460147,
},
["Lutaremos Juntos!"] = {
460148,
},
["Para com Isso"] = {
460149,
},
["Fantasia de Genn Greymane"] = {
460151,
},
["Esse Aqui É Meu!"] = {
460154,
},
["Não Dá pra se Esconder de Mim!"] = {
460155,
},
["Morteiro P.E.M."] = {
460159,
460163,
460165,
460178,
},
["Descarga Terrível"] = {
460164,
469993,
},
["Fantasia de Gallywix"] = {
460166,
},
["Que Isso Sirva de Lição!"] = {
460167,
},
["A Cidade É Minha"] = {
460168,
},
["Diga Olá pro meu Amiguinho!"] = {
460169,
},
["Combinação Vencedora"] = {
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
["Reproduzir Cena [MMC]"] = {
460192,
},
["Cometa Pré-histórico"] = {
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
["Distorção Sombria"] = {
460218,
},
["[DNT]Priory Murrpray Defeated B"] = {
460219,
},
["Important NPC [DNT]"] = {
460231,
},
["Trazida pela Água"] = {
460233,
460236,
},
["[DNT] Summon Pit Crew"] = {
460237,
460238,
473643,
},
["Cerita de Luz"] = {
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
["Véu de Brumas"] = {
460250,
},
["Tempestareia"] = {
460251,
},
["<DNT> Invisible then Fade In [Earth]"] = {
460252,
},
["[DNT] Gain Review Cards"] = {
460253,
},
["Solicitar Fichas de Avaliação Culinária"] = {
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
["Recuperar Ficha de Avaliação"] = {
460259,
},
["Grânulo de Raiva Implacável"] = {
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
["Golpe do Dragão Ascendente"] = {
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
["Recompensa do Imersor"] = {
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
["Ejeção de Fragmentos"] = {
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
["Guiar Veículo - Assento 2 - Ferro negro do alto"] = {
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
["Efusão Tóxica"] = {
460347,
460348,
460349,
460350,
},
["Grânulo de Paranoia Irascível"] = {
460356,
460357,
463502,
},
["Degeneração do Caos"] = {
460358,
460359,
},
["Evasão com Salto Ligeiro"] = {
460361,
},
["Limites Dimensionais"] = {
460378,
},
["Evocar Orweyna"] = {
460397,
460398,
1264634,
},
["Fantasia de Varian Wrynn"] = {
460404,
},
["[DNT] Bungee Jump Cooldown"] = {
460405,
},
["Centelhas Voláteis"] = {
460409,
460420,
},
["O Jogo Mudou"] = {
460410,
},
["Voltem de onde vieram!"] = {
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
["Limite das Teias Vinculantes"] = {
460425,
},
["[DNT] Beledar's Influence"] = {
460428,
},
["Óleo de Máquina"] = {
460429,
},
["Dissolve (DNT)"] = {
460434,
},
["[DNT] Found Scrapes"] = {
460437,
},
["Figurão!"] = {
460444,
},
["[DNT] Red Exclamation"] = {
460451,
},
["Ativar A.V.E."] = {
460463,
},
["Desativar A.V.E."] = {
460467,
},
["O Pancadão"] = {
460472,
},
["(DNT) Complete Objectives, Clear Props 2"] = {
460479,
},
["(DNT) Complete Objectives, Clear Props 3"] = {
460483,
},
["Jogar Ingredientes"] = {
460484,
460832,
460834,
1214692,
1214701,
},
["(DNT) Ingredients Credit"] = {
460488,
1214710,
},
["A.P.R.I.M.O.R.A.R."] = {
460491,
},
["Varredura de Conformidade de Segurança de Armas"] = {
460493,
},
["Atualizando os Dados"] = {
460495,
},
["Segurança de Integridade de Máquinas"] = {
460497,
},
["De-Energize [DNT]"] = {
460498,
460919,
},
["Armadura de Balde"] = {
460518,
460519,
},
["Balde de Camuflagem"] = {
460520,
},
["Fantasia de Mão Negra"] = {
460524,
},
["Golpe Furtante"] = {
460525,
},
["A Fornalha Vai Consumir Vocês!"] = {
460526,
},
["[DNT] Maintenance"] = {
460528,
460617,
1304336,
},
["Isso É o Máximo que Vocês Conseguem?"] = {
460530,
},
["Luz Estelar Dominada"] = {
460531,
},
["Vocês... TODOS VOCÊS VÃO QUEIMAR!"] = {
460532,
},
["Luz Estelar Exaurida"] = {
460536,
},
["Fantasia de Gul'dan"] = {
460538,
},
["Livre-me Destas Pestes!"] = {
460539,
},
["Troca de Figurino: Nerubiano"] = {
460540,
},
["Troca de Figurino: Mensageiro Mecânico"] = {
460541,
},
["Que o Fim do Jogo Comece!"] = {
460542,
},
["Polimento Ilegal"] = {
460544,
},
["Fantasia de Velen"] = {
460546,
},
["Carregando Chave"] = {
460547,
},
["Todos se Unem sob a Luz"] = {
460548,
},
["Mostrai-vos!"] = {
460549,
},
["Fantasia de Durotan"] = {
460552,
},
["[DNT] RP Chat Bubble on Turalyon"] = {
460554,
},
["Quanta Impulsividade!"] = {
460559,
},
["Fantasia de Kael'thas"] = {
460563,
},
["Isso Foi Brincadeira de Criança"] = {
460564,
},
["Fantasia de Arthas"] = {
460570,
},
["Cinzagris Triforte"] = {
460571,
460579,
460606,
},
["Gélido Lamento Tem Fome..."] = {
460572,
},
["Quanto Tempo Conseguem Resistir?"] = {
460573,
},
["A Esperança se Esvai..."] = {
460574,
},
["Lince de Batalha Endurecido"] = {
460575,
},
["Fantasia de Tirion"] = {
460578,
},
["Você Deve se Tornar... a Crematória..."] = {
460580,
},
["Me... ajude..."] = {
460581,
},
["Fungo Criminoso"] = {
460584,
},
["Fantasia do Professor Putricida"] = {
460586,
},
["Ótimas Notícias, Pessoal!"] = {
460588,
},
["Que Coisa Inesperada!"] = {
460589,
},
["Pane Mecânica"] = {
460603,
},
["Contrabando Abandonado"] = {
460604,
},
["[DNT] Cosmetic - Drink In Chair"] = {
460611,
},
["Lançamento de Cenoura"] = {
460618,
},
["Fantasia de Garrosh Grito Infernal"] = {
460626,
},
["Não Posso Ser Derrotado"] = {
460627,
},
["Eu Sou sua Morte"] = {
460628,
},
["[DNT] Kill Tracker Visual"] = {
460634,
},
["Fantasia de Chen Malte do Trovão"] = {
460644,
},
["Crianças! Comportem-se!"] = {
460645,
},
["Ah, já Chegamos?"] = {
460646,
},
["Vamos Lá!"] = {
460647,
},
["Teleport to Station [DNT]"] = {
460650,
},
["Capitã Lancecata"] = {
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
["Arremesso de Bomba Gelada"] = {
460668,
1214847,
1223814,
1239307,
},
["Grande Explosão!"] = {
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
["Corrente Terrestre do Golpe com Raio"] = {
460670,
},
["Você Tem que Parar"] = {
460681,
},
["Fantasia de Anduin Wrynn"] = {
460682,
},
["Evocar Zelador"] = {
460689,
},
["SOCORRO!"] = {
460691,
},
["Esse É o Preço que Vocês Pagam!"] = {
460695,
},
["Ping de Simulacro Cósmico"] = {
460696,
},
["RECUAR!"] = {
460701,
},
["Ping de Simulacro Cósmico (Movimento)"] = {
460702,
},
["Isso já É Ir Longe Demais!"] = {
460704,
},
["Fantasia de Baine Casco Sangrento"] = {
460705,
},
["Fantasia de Chifre de Ébano"] = {
460706,
},
["[DNT] Cover Summon Caretaker"] = {
460707,
},
["É Bom Continuarmos Andando"] = {
460708,
},
["Juntos, Baniremos a sua Escuridão!"] = {
460709,
},
["Fantasia de Saurfang"] = {
460710,
},
["Nós Somos o Verdadeiro Poder de Kalimdor"] = {
460711,
},
["Não Tenho mais Idade para Essas Bobagens"] = {
460712,
},
["Fantasia de Tyrande"] = {
460714,
},
["Nossos Inimigos Sentirão nossa Fúria"] = {
460715,
},
["Eluna-adore"] = {
460716,
},
["Nós Mataremos Todos Eles"] = {
460717,
},
["Fantasia de Magni"] = {
460718,
},
["Send Event, trigger spell with delay [DNT]"] = {
460719,
460721,
},
["Arranca Males"] = {
460720,
},
["Eu Vou Precisar do Meu Martelo"] = {
460722,
},
["Isso Não Soa Nada Bem..."] = {
460723,
},
["Lute por Azeroth"] = {
460729,
},
["Alguma Novidade?"] = {
460730,
},
["Fantasia de Bolvar"] = {
460731,
},
["Evocar Vinculado à Pedra"] = {
460732,
},
["[DNT] Cover Summon Stonebound"] = {
460733,
},
["Evocar Operário das Profundezas"] = {
460734,
},
["[DNT] Cover Summon Deeps Worker"] = {
460735,
},
["Evocar Pacificador"] = {
460736,
},
["[DNT] Cover Summon Peacekeeper"] = {
460737,
},
["Evocar Artífice"] = {
460738,
},
["[DNT] Cover Summon Artisan"] = {
460739,
},
["Evocar Cavalgaventos"] = {
460740,
},
["[DNT] Cover Summon Stormrider"] = {
460741,
},
["Evocar Mensageiro Mecânico"] = {
460743,
},
["[DNT] Cover Summon Machine Speaker"] = {
460744,
},
["Evocar Arquivista"] = {
460745,
},
["[DNT] Cover Summon Archivist"] = {
460746,
},
["Evocar Jurado de Freya"] = {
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
["Deflagração"] = {
460787,
460812,
460814,
461994,
},
["[DNT] Delayed Torch Activation"] = {
460792,
},
["Emissor de Holograma"] = {
460796,
},
["Tremer Câmera - Pequeno, mais sutil"] = {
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
["Marca de Orweyna"] = {
460817,
},
["Recompensa Descoberta"] = {
460818,
},
["[DNT] Cosmetic Aura - Blood Smash"] = {
460828,
460833,
},
["Vento Cosmético"] = {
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
["Bobina Superaquecida"] = {
460891,
472938,
},
["Evocar Caçador Vil (MA)"] = {
460897,
},
["Inibidor de Distância do Banco do Bando de Guerra"] = {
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
["Tecelagem Instável"] = {
460920,
},
["<DNT> Cancel Task"] = {
460921,
},
["[DNT] Cosmetic Blood Pool"] = {
460934,
1304333,
},
["Falar com o Andarilho das Lendas Cho"] = {
460935,
473765,
474136,
1215622,
},
["Sair da Trilha das Lendas"] = {
460937,
467538,
472432,
1271818,
1285819,
},
["[DNT] Data Bank"] = {
460943,
},
["Veio de Azerita"] = {
460944,
},
["Minerar Azerita"] = {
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
["Calibrar"] = {
460961,
},
["Clarão!"] = {
460967,
460968,
},
["Examinar Protótipo"] = {
460969,
},
["Pular Campanha de Ganho de Níveis"] = {
460971,
1279190,
1291689,
},
["Brilhar"] = {
460972,
},
["Corselete Forrado Escuro"] = {
460973,
460985,
},
["Fantasia de Theotar"] = {
460978,
},
["Que Tal um Dedinho de Chá?"] = {
460979,
},
["Que Grosseria!"] = {
460980,
},
["Fantasia de Denathrius"] = {
460981,
},
["Gargalhada Agourenta"] = {
460982,
},
["Ora, Ora, o que Temos Aqui?"] = {
460983,
},
["Clonar Conjunto de Ações"] = {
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
["Fantasia de Wrathion"] = {
460996,
},
["Pois Bem. Vamos Acabar com Isso"] = {
460997,
},
["[DNT] Teleport + Fade to Black"] = {
460998,
468192,
468307,
},
["Ugh. Eu Tenho Muco nas Minhas Botas. Que Nojo!"] = {
460999,
},
["[DNT] Energy Override"] = {
461000,
},
["(DNT) Maintain Water Elemental"] = {
461001,
},
["Fantasia de Nozdormu"] = {
461002,
},
["Outra Hora, Quem Sabe?"] = {
461003,
},
["O Tempo Urge"] = {
461004,
},
["Fantasia de Kalecgos"] = {
461007,
},
["Hoje Não!"] = {
461009,
},
["Céu Limpo e Vento Forte"] = {
461010,
},
["O regresso da pedra-brasa - Aceitar"] = {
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
["Controlando o Elemental da Água"] = {
461016,
},
["Nodo da História"] = {
461017,
},
["Nova Congelante Potencializada"] = {
461018,
},
["[DNT] Skip NO - Brann Response"] = {
461023,
},
["Gêiser Borbulhante/Acumulador de Relíquias"] = {
461024,
},
["[DNT] Skip YES - Brann Response"] = {
461025,
},
["(DNT) Summon Raging Gemsplitter"] = {
461026,
},
["Prestando respeito"] = {
461042,
},
["(DNT) Ping Elemental"] = {
461045,
},
["Girar para Vencer!"] = {
461060,
471720,
472102,
472180,
472181,
472182,
},
["Contemplação Silenciosa"] = {
461063,
},
["Vela de Operador"] = {
461066,
},
["Fraude Detectada!"] = {
461068,
464776,
},
["Torvelinho de Raios"] = {
461081,
461085,
},
["Recompensa: Choque e Chamas"] = {
461083,
464772,
},
["Recompensa: Choque e Bomba"] = {
461091,
464801,
},
["Fantasia de Jaina"] = {
461094,
},
["Já que Vocês Insistem"] = {
461095,
},
["Gêiser Borbulhante"] = {
461096,
},
["Recompensa: Moeda e Choque"] = {
461101,
464809,
},
["Favorecimento dos Deuses Antigos"] = {
461112,
},
["Vastidão Oscilante"] = {
461118,
461119,
467091,
},
["Favorecimento Perdido"] = {
461122,
},
["Cone of Webs - Silken Chain Weaver copy [DNT]"] = {
461136,
},
["Feixe Aetéreo"] = {
461141,
1227305,
1227306,
1245450,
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
["Acumulador de Relíquias"] = {
461175,
461182,
461184,
461186,
461204,
},
["Recompensa: Chamas e Bomba"] = {
461176,
464804,
},
["Feitiço Inicial da Fase 2"] = {
461194,
},
["Feitiço Inicial da Fase 3"] = {
461195,
},
["Energia de Anub'arash P2"] = {
461198,
},
["[DNT]11.0 Battle Pet Items and Unlock"] = {
461199,
},
["Energia da Fia-novelo Takazj P2"] = {
461200,
},
["Primeiro Loop da Energia da Fia-novelo Takazj P3"] = {
461201,
},
["Distorção Temporal Potencializada"] = {
461202,
},
["[DNT] Cancel Glow"] = {
461210,
},
["[DNT] Pre-Event Cosmetic Visuals"] = {
461211,
464093,
},
["Energia de Anub'arash P3"] = {
461212,
},
["Segundo Loop da Energia da Fia-novelo Takazj P3"] = {
461213,
},
["[TEMPLATE] UI Event Toast"] = {
461222,
},
["Light (DNT)"] = {
461234,
},
["Surgimento da Evocação"] = {
461236,
},
["Surgimento da Aranita Malévola"] = {
461238,
},
["Projéteis Carregados"] = {
461251,
1221926,
},
["(DNT) Kill Credit: Memento Placed"] = {
461255,
},
["Summon Boats (DNT)"] = {
461259,
},
["Miçanga do Consórcio"] = {
461260,
},
["Fluxo Etéreo"] = {
461264,
1233443,
1233452,
},
["Triunfo da Verdade"] = {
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
["Extricação"] = {
461278,
},
["Carrying Towels [DNT]"] = {
461286,
1304326,
},
["Emote Kneel Proto Ram [DNT]"] = {
461296,
},
["Transportando Sucata"] = {
461310,
},
["Coletor de Sucata"] = {
461311,
},
["[DNT] Fighting"] = {
461319,
},
["[DNT] Scrap VFX"] = {
461320,
},
["Pegar Sucata"] = {
461321,
},
["Start Conversation: Khadgar and Jaina Summon Boats (DNT)"] = {
461331,
},
["(DNT) Kill Credit: Player Picked Items"] = {
461332,
},
["Tocha de Pyrreth"] = {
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
["Indumentária: Traje da Nêmesis Eterno"] = {
461365,
},
["Indumentária: Armadura do Julgamento Eterna"] = {
461366,
},
["Indumentária: Armadura Dentessangue Eterna"] = {
461367,
},
["Indumentária: Equipamento de Batalha da Ira Eterno"] = {
461369,
},
["Indumentária: Equipamento de Batalha do Acólito Celestial Eterno"] = {
461370,
},
["Indumentária: Armadura Eterna do Guardião da Terra"] = {
461371,
},
["Indumentária: Armadura Eterna do Espreita-dragão"] = {
461372,
},
["Indumentária: Armadura das Dez Tempestades Eterna"] = {
461374,
},
["Indumentária: Vestimenta da Transcendência Eterna"] = {
461375,
},
["Indumentária: Paramentos do Vento Etéreo Eternos"] = {
461376,
},
["Indumentária: Armadura Tempesfúria Eterna"] = {
461377,
},
["Indumentária: Armadura Eterna do Espreitador Etéreo"] = {
461378,
},
["Indumentária: Armadura Eterna do Cavalgante Pálido"] = {
461379,
},
["Apply Phase [DNT]"] = {
461380,
},
["Cosmic Simulacrum Ping (Damage)"] = {
461385,
},
["Recompensa: Chamas e Moeda"] = {
461389,
464806,
},
["Chamas e Moeda"] = {
461390,
},
["Ventobravo"] = {
461393,
470994,
},
["Recompensa: Moeda e Bomba"] = {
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
["Nova Colapsante"] = {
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
["Panfleto Anti-Gallywix"] = {
461431,
},
["(DNT) Items Placed Kill Credit"] = {
461435,
},
["VK: Conversar com Mordibol"] = {
461436,
},
["Cera Livre"] = {
461440,
},
["Debug Vehicle Power [DNT]"] = {
461441,
},
["Portal para Dornogal"] = {
461443,
},
["Create Pamphlet [DNT]"] = {
461445,
},
["Lendo Panfleto"] = {
461448,
466422,
},
["(DNT) Toss Spanner Credit"] = {
461449,
},
["(DNT) Toss Bolts Credit"] = {
461450,
},
["Lasca de Rubi"] = {
461451,
},
["(DNT) Carry Kaja Credit"] = {
461452,
},
["Orbes Ressonantes"] = {
461453,
},
["Speed Bonus [DNT]"] = {
461455,
},
["Reconstituição Energética"] = {
461457,
},
["Calor Crescente"] = {
461460,
},
["Objeto Comprado"] = {
461462,
},
["Conditioned Kneel [DNT]"] = {
461468,
},
["Fuga Explosiva"] = {
461472,
461473,
},
["Entulho Rolante"] = {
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
["Prece de Nola"] = {
461481,
},
["[DNT] Nola's Last Wish"] = {
461483,
},
["Venenos Cultivados"] = {
461487,
461492,
461501,
461504,
461507,
461950,
},
["Esporos de Chapelito"] = {
461488,
},
["Pegar Bomba"] = {
461494,
},
["Pegar Sinalizador da Mão de Gob"] = {
461495,
},
["Pegar Tesla"] = {
461497,
},
["Puxar Corda"] = {
461503,
},
["Flame [DNT]"] = {
461509,
},
["Mushroom Visual [DNT]"] = {
461514,
},
["Nuvem Estática"] = {
461515,
},
["Water Visual [DNT]"] = {
461527,
},
["Visto!"] = {
461539,
},
["Pilha de Lixo"] = {
461545,
464850,
464853,
464854,
464856,
464859,
},
["Remoção de Armamento"] = {
461547,
},
["[DNT] Entry Sound"] = {
461548,
},
["Mais Entulho"] = {
461549,
},
["[DNT][DNT] Detect Sad Face Aura"] = {
461550,
},
["Fantasia de Alexstrasza"] = {
461556,
},
["Aceite a Esperança"] = {
461557,
},
["Você Acha que Eu Tenho um Jeitão de Mãe?"] = {
461558,
},
["Você Não Consegue Ver?"] = {
461560,
},
["Fantasia de Sylvana"] = {
461561,
},
["Conveniente"] = {
461562,
},
["Vamos Deixar a Aliança de Joelhos"] = {
461563,
},
["Alyx Zone [DNT]"] = {
461568,
},
["[DNT] Achievement Dummy"] = {
461573,
},
["Esmagamento Gosmento"] = {
461577,
461842,
461923,
461989,
},
["Controle de Tráfego Aéreo Nerubiano"] = {
461583,
},
["Dom dos Terrenos"] = {
461584,
461589,
},
["Corpse Catcher Teleport [DNT]"] = {
461585,
},
["Corpse Catcher Trigger [DNT]"] = {
461586,
},
["Ah, Meu Fiel Herói"] = {
461592,
},
["Eu Sempre Acerto o Alvo"] = {
461593,
},
["Mix Noggenfogger Deluxe Convo [DNT]"] = {
461595,
},
["Vocês Tiveram uma Chance de Fugir"] = {
461597,
},
["Eu Sei o que Precisa Ser Feito"] = {
461599,
},
["Catalogador Concluído"] = {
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
["Batalha Acirrada"] = {
461639,
},
["(DNT) Summon Jazz Mokkitz"] = {
461732,
},
["[DNT] Despawn Enzo"] = {
461745,
},
["Varinha Giratória"] = {
461757,
461759,
461774,
},
["G.G.P.F."] = {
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
["Reação Mortal"] = {
461788,
},
["[DNT][DNT] Fear Face Aura"] = {
461794,
},
["[DNT][DNT] Mad Face Aura"] = {
461795,
},
["Glifo do Pavor"] = {
461799,
461831,
461834,
461846,
},
["Encolhido!"] = {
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
["Enviando Sinais"] = {
461816,
},
["Dar Nublacuca Deluxe"] = {
461823,
},
["Verificador de Bomba de Teia"] = {
461832,
},
["(DNT) De-Summon QG Jazz"] = {
461835,
},
["[DNT] Whispers of Xal'atath"] = {
461837,
},
["Atordoamento Fásico"] = {
461838,
464121,
},
["Trigger Stun [DNT]"] = {
461840,
},
["[DNT]Xal'atath Keystone Start"] = {
461847,
},
["Atividade Semanal"] = {
461848,
1239744,
},
["Traição de Xal'atath"] = {
461852,
},
["Barganha de Xal'atath"] = {
461870,
},
["[DNT] Summon Ooze"] = {
461871,
},
["Transfusão Infiltrante"] = {
461876,
},
["Golpe de Machado"] = {
461882,
},
["Atirar Seta!"] = {
461883,
461912,
},
["Operar Balista"] = {
461887,
},
["Forjando um Pacto"] = {
461898,
},
["Credit Validation [DNT]"] = {
461901,
462651,
},
["Ensombrecendo"] = {
461908,
},
["[DNT]Xal'atath Timer Failed"] = {
461909,
},
["Carregada"] = {
461911,
},
["Solicitar Seta Cáustica"] = {
461915,
},
["Barganha de Xal'atath: Ascendente"] = {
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
["Solicitar Seta de Fragmento Gélido"] = {
461954,
},
["Solicitar Seta Farpada"] = {
461955,
},
["Seta Cáustica"] = {
461963,
461964,
462002,
462024,
462551,
471178,
},
["[DNT] 11.0 Raid - Sound Squisher"] = {
461965,
471295,
},
["Figurino Preciso"] = {
461967,
},
["Cancelar Sumir + Aparecer (Até o Cancelamento)"] = {
461969,
},
["Frenético"] = {
461978,
},
["[DNT]Xal'Atath Dissolve Out"] = {
461979,
461988,
},
["Contrato de Bando de Guerra"] = {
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
["Centelha dos Legados"] = {
462005,
},
["Seta de Fragmento Gélido"] = {
462006,
462016,
462025,
471179,
},
["[DNT][DNT] Remove Mail Aura"] = {
462013,
},
["Seta Farpada"] = {
462017,
462018,
462026,
471180,
},
["(DNT) Weaken Enemy Spell Override"] = {
462019,
},
["Sussurro de Azj-Kahet"] = {
462028,
462029,
},
["Armadilha Implosiva"] = {
462031,
462032,
462033,
},
["Masmorra"] = {
462046,
1242420,
},
["Cosmetic Zaps [DNT]"] = {
462047,
},
["Cascalho Ondanegra"] = {
462051,
462060,
},
["Rocha Alegre"] = {
462052,
},
["Kill Credit: Queen Ansurek"] = {
462054,
},
["Vela Brilhassol"] = {
462056,
462057,
},
["Caçador de Domínio das Feras"] = {
462079,
1256939,
},
["Vela Queima-inseto"] = {
462120,
462124,
},
["Cultura de Micoflorescência Borbulhante"] = {
462121,
},
["Pólvora de Pétala"] = {
462122,
},
["Luz Atenuada"] = {
462129,
},
["Canalização de Ajoelhar"] = {
462133,
},
["Mapa de Patrulha das Ilhas do Dragão"] = {
462136,
},
["Liquidar (Golpe de Misericórdia)"] = {
462140,
462239,
462240,
},
["Isca de Lampirídeos"] = {
462145,
},
["Aperfeiçoar o Movimento"] = {
462152,
},
["Usar Pedra de Vida"] = {
462156,
},
["Grant Healthstone [DNT]"] = {
462157,
},
["Semblante Terrível"] = {
462158,
462159,
},
["Pedra Lodosa"] = {
462169,
},
["Evocação Ordenada"] = {
462170,
},
["[DNT] Cover Summon Ordained"] = {
462171,
},
["Melhor Amigo"] = {
462172,
462173,
},
["Comes & Bebes"] = {
462177,
},
["Sushi Especial Substancial"] = {
462211,
},
["Banquete Substancial do Dia Divino"] = {
462212,
},
["Banquete Substancial do Baile de Máscaras da Meia-noite"] = {
462213,
},
["Chama Sombria Ardente"] = {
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
["Eviscerar (Golpe de Misericórdia)"] = {
462241,
462242,
462243,
462244,
462247,
462248,
},
["Descarga Sangrenta"] = {
462267,
463897,
464604,
464605,
464610,
464612,
464615,
464616,
},
["Carregando Seta Cáustica"] = {
462269,
},
["Carregando Seta de Fragmento Gélido"] = {
462270,
},
["Carregando Seta Farpada"] = {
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
["Imagens Espelhadas de Kalecgos"] = {
462300,
},
["[DNT]Place Retainer - Dog"] = {
462301,
},
["[DNT][DNT] 95.0 - Housing - Summon Dog Aura (RPS)"] = {
462303,
},
["O Irrevelado"] = {
462306,
},
["Busca por Sobreviventes"] = {
462313,
},
["Arachnophobia Confirmation [DNT]"] = {
462315,
},
["Cristalização Ígnea"] = {
462320,
462326,
462328,
462329,
462330,
},
["Exsudação"] = {
462327,
462332,
468485,
},
["Refluxo Pequeno"] = {
462336,
},
["Fluxo Pequeno"] = {
462338,
},
["[DNT] Finale Client Scene - will watch cutscene kill credit"] = {
462339,
},
["Aro de Circe"] = {
462342,
468666,
1215495,
1281243,
},
["Ambush! (DNT)"] = {
462343,
},
["Magma Vivo"] = {
462346,
462348,
469762,
469764,
},
["Bomba e Corrente"] = {
462347,
462436,
462437,
462451,
},
["Conceder Caldeirão de Cristal Forjado"] = {
462350,
},
["Magma Inundante"] = {
462351,
462352,
},
["Resistência Elemental"] = {
462368,
462568,
},
["Armadilha Fásica"] = {
462382,
1246577,
1246724,
},
["Coleta de Ornato de Nerub-ar"] = {
462389,
462390,
},
["[DNT] Kill Credit - Progress Bar"] = {
462406,
464959,
465103,
465257,
},
["Poção de Compreensão de Ratos"] = {
462407,
},
["Runas Anciãs"] = {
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
["Primeiro Ascendente"] = {
462440,
},
["Baú de Suprimentos do Rato de Porão"] = {
462442,
},
["Preeminência"] = {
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
["Proteção Reativa"] = {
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
["Empreendedor Ltda."] = {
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
["Rubi de Presente"] = {
462499,
},
["Energia Férrea Imbuída"] = {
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
["Oração Sombria"] = {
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
["Uivo do Bando"] = {
462515,
},
["Cancel Rats Transform [DNT]"] = {
462524,
},
["Citrino da Rainha de Guerra Urrante"] = {
462526,
462964,
469397,
},
["Citrino do Leviatã do Leito Marinho"] = {
462527,
462963,
468990,
},
["Citrino do Capitão Lendário"] = {
462528,
462962,
},
["Citrino Consagrado do Navegante"] = {
462530,
462960,
},
["Citrino Bárdico do Salgadão"] = {
462531,
462959,
},
["Citrino do Urdidor da Tempestade"] = {
462532,
462958,
468422,
},
["Citrino Rúnico do Cantavento"] = {
462534,
465963,
},
["Citrino Rúnico do Habitante das Profundezas"] = {
462535,
465962,
},
["Citrino Rúnico do Traztormenta"] = {
462536,
465961,
},
["Citrino do Feitor do Mar do Fundo"] = {
462538,
462953,
},
["Citrino do Marinheiro da Borrasca"] = {
462539,
462952,
},
["Citrino Estalante do Senhor do Trovão"] = {
462540,
462951,
},
["Ruptura Cósmica"] = {
462541,
462552,
462554,
462558,
462562,
462578,
462579,
},
["Sem Desaparecimento em Combate"] = {
462544,
},
["[DNT] Can Start Q05 Conversation"] = {
462550,
},
["Portal para o Bastião"] = {
462556,
},
["[DNT] Start Q05 Conversation"] = {
462557,
},
["11.1 - LS03 - Ping Humphrey for Rat Transform Conv [DNT]"] = {
462559,
},
["Precipitação Cósmica"] = {
462564,
462566,
462567,
},
["[DNT] High Hollows NPC Convo Proximity"] = {
462571,
},
["Portal para o Planalto do Crepúsculo"] = {
462573,
1244524,
},
["11.1 - LS03 - Ping Alley Rat for Gossip Response [DNT]"] = {
462574,
},
["[DNT]Q06 Proxy Convo"] = {
462575,
},
["Óculos Aracnofílicos"] = {
462576,
},
["Água Branca"] = {
462587,
},
["Modificador de Escala +80%"] = {
462591,
},
["Modificador de Escala +60%"] = {
462592,
},
["Pré-especialista Almada"] = {
462595,
},
["[DNT] In RP Combat"] = {
462597,
},
["Breakable WA2HIdle"] = {
462601,
},
["Modificador de Escala 20%"] = {
462602,
},
["[DNT] Arena Leash Trigger"] = {
462604,
},
["11.1 - LS03 - Ping Objective Rat for Quest Complete [DNT]"] = {
462606,
},
["Setas Farpadas"] = {
462607,
},
["Setas de Fragmento Gélido"] = {
462608,
},
["[DNT] Generic Dummy: Show Quest Item in Quest Frame"] = {
462610,
471084,
},
["Chega Mais, Peixada!"] = {
462612,
},
["Pode Carregar Balista"] = {
462613,
},
["Signal Flare Cosmetic"] = {
462616,
},
["Desfalecendo"] = {
462617,
},
["Portal para Luaprata"] = {
462618,
1234255,
1258128,
1262778,
1278017,
1286187,
},
["Dar o Foraaaa!"] = {
462624,
},
["Adentrando o Portal"] = {
462625,
462731,
},
["Reduce Size - Cosmetic - Kevin Is Hungry"] = {
462626,
},
["Balão de Bate-papo de RP de Moira (MMD)"] = {
462629,
},
["Dar o Fora!"] = {
462633,
},
["Salsicha no Palito"] = {
462641,
},
["Envolto em Escuridão"] = {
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
["[DNT]Shield"] = {
462662,
1279221,
},
["[DNT]Despawn Explosion"] = {
462669,
},
["Barganha de Xal'atath: Distorcido pelo Caos"] = {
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
["Agarre da Cera"] = {
462672,
462676,
},
["Aqua Beam [DNT]"] = {
462680,
},
["Cristal do Oblívio"] = {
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
["Contatando o Paviozinho"] = {
462682,
462683,
},
["Disoriented (DNT)"] = {
462688,
},
["Explosão Espontânea"] = {
462690,
462706,
},
["Comungar com Azeroth"] = {
462694,
462702,
463302,
},
["[DNT] Applying Honey Salve - Sound"] = {
462703,
},
["Saída do Paviozinho"] = {
462705,
},
["Veio de Cera Rico"] = {
462732,
462738,
462749,
462751,
},
["Paviozinho"] = {
462733,
},
["Golpes Infusos em Sangue"] = {
462735,
},
["Ferida de Sangue Negro"] = {
462737,
},
["(DNT) Complete Objectives, Clear Portals"] = {
462740,
},
["Proteção Golpe Trovejante"] = {
462742,
462757,
462760,
},
["Bando Skardyn"] = {
462743,
},
["Alice Grillspark Name [DNT]"] = {
462745,
},
["Fúria Frequencial"] = {
462747,
},
["Pedra e Rocha"] = {
462756,
462809,
462924,
},
["[DNT] Ethereal"] = {
462758,
},
["Frio Envolvente"] = {
462762,
1258862,
},
["Nevasca Ártica"] = {
462764,
462765,
462767,
},
["Balão de Bate-papo de RP de Moira (MMC)"] = {
462766,
},
["Julgamento da Luz Ardente"] = {
462768,
462783,
},
["Balão de Bate-papo de RP de Magni (MDH)"] = {
462769,
},
["Feixe Inspecionante"] = {
462770,
462771,
462776,
},
["Torreta de Defesa Defeituosa"] = {
462772,
462782,
462786,
462794,
462795,
},
["Note Read Credit"] = {
462773,
},
["Lendo..."] = {
462774,
},
["Targeting Trigger (DNT)"] = {
462775,
462777,
462789,
1232063,
},
["Ar Ascendente"] = {
462791,
},
["Imbuições Aprimoradas"] = {
462796,
},
["Send Event (DNT)"] = {
462798,
1236997,
1240346,
},
["Dissipar Polimorfia"] = {
462801,
},
["Repelir de Volta"] = {
462804,
},
["Create Kaja Can [DNT]"] = {
462805,
},
["Supremacia do Vizir"] = {
462806,
},
["Prodígio da Fiandeira"] = {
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
["Baluarte do General"] = {
462821,
462823,
},
["Carapaça Rachada"] = {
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
["Escudo do Senhor do Fogo"] = {
462836,
},
["Cosmetic - WABound02 (With Shackles) Breakable"] = {
462837,
},
["Fusão dos Elementos"] = {
462840,
},
["Barreira da Prolemadre"] = {
462842,
},
["Baluarte do Lich Rei"] = {
462849,
},
["Fúria Celeste"] = {
462854,
465660,
465661,
},
["Banquete Substancial"] = {
462857,
1232247,
},
["Tiro a Esmo"] = {
462859,
},
["Unidade Elemental"] = {
462866,
},
["Elementos Eternos"] = {
462867,
},
["Cofres da Rainha"] = {
462874,
},
["Abandon Titan Contaiment [DNT]"] = {
462876,
},
["Evocar Crog Pitti"] = {
462878,
},
["Crog Pitti"] = {
462880,
},
["Emaranhamento Arcano"] = {
462884,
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
["Criar Guarnição: Artefato, Aliança"] = {
462919,
},
["Criar Guarnição: Artefato, Horda"] = {
462920,
},
["[DNT] Medpack"] = {
462930,
},
["Jogar Kit Médico"] = {
462931,
},
["Aracnoforma"] = {
462934,
},
["Manutenção Rotineira"] = {
462936,
462938,
},
["Gizmo, o Puro"] = {
462942,
},
["[DNT] Area Triggers"] = {
462945,
1267071,
},
["[DNT] Run Detection"] = {
462946,
},
["Prole de Bael'gar"] = {
462966,
462967,
},
["Coração Derretido"] = {
462968,
463115,
463130,
463149,
},
["Elemental da Tempestade Primeva Inferior"] = {
462990,
},
["Elemental do Fogo Primevo Inferior"] = {
462991,
},
["Elemental do Fogo Inferior"] = {
462992,
},
["Elemental da Tempestade Inferior"] = {
462993,
},
["Infusão de Sangue Negro"] = {
462998,
},
["Filão Ceroso"] = {
463015,
463016,
463017,
463018,
463019,
463020,
463023,
},
["Recompensa Normal Já Recebida"] = {
463021,
},
["Grrloc Gigante"] = {
463025,
},
["Kill Credit to Party [DNT]"] = {
463046,
},
["Kill Credit to Self [DNT]"] = {
463047,
},
["Batida Retumbante"] = {
463052,
},
["Granada de Estilhaços de Aço"] = {
463055,
},
["Gargalhada Sanguissedenta"] = {
463058,
463061,
464996,
},
["Potencialização Entrópica"] = {
463062,
},
["Leal"] = {
463070,
},
["[DNT] You've done it now"] = {
463072,
},
["Grânulos da Alma do Mundo"] = {
463076,
463089,
},
["Parrlok"] = {
463079,
},
["Investida Treme-terra"] = {
463081,
463084,
463088,
463093,
463094,
463099,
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
["Fila de Lançamento: Relíquia de Uldum"] = {
463114,
},
["Tormenta Chama Fria"] = {
463133,
},
["Meadery Transition [DNT]"] = {
463147,
},
["Gummi"] = {
463148,
},
["Fila de Lançamento: Ovo Épico de Brann"] = {
463151,
},
["Coleira Dolorosa"] = {
463153,
},
["Escavação Kaheti"] = {
463166,
},
["Boiando"] = {
463167,
1217135,
},
["Dinamite Taca-fácil III"] = {
463169,
469796,
},
["Mana Bomb Channel - Scroll  (DNT)"] = {
463172,
},
["[DNT] Artifact Fragments Found"] = {
463174,
},
["Salto com Giro"] = {
463176,
},
["(DNT) Mana Bomb Puzzle Solved"] = {
463180,
},
["Ricochete Ígneo"] = {
463182,
463183,
},
["Bombardeio em Massa"] = {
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
["Sepultando"] = {
463196,
},
["Fila de Lançamento: Óleo de Armas Ancestrais"] = {
463197,
},
["Protetor das Brumas"] = {
463208,
},
["Max A fx Test - Defile"] = {
463211,
},
["Espólios Expedicionários"] = {
463212,
463213,
},
["Quebrar Carapaça"] = {
463216,
463222,
},
["Talho de Ânima"] = {
463217,
},
["Porta de Vento"] = {
463225,
},
["Abandon Vehicle and Return [DNT]"] = {
463226,
},
["Em Pedaços"] = {
463227,
1213707,
1213785,
1241149,
1289689,
},
["Caminho d'Água"] = {
463229,
463231,
1216701,
},
["Fila de Lançamento: Arnês de Batalha de Grifadin"] = {
463234,
},
["(DNT) Kill credit: Artifacts Destroyed"] = {
463235,
},
["Proteção da Bruma"] = {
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
["Habilidade Maior CDR"] = {
463240,
463241,
},
["Agitobô 9000"] = {
463242,
},
["Propulsão Vaporosa"] = {
463243,
463246,
},
["Relaxobô 9000"] = {
463251,
},
["Ajudar Orweyna"] = {
463259,
463279,
463282,
463284,
463421,
1219529,
},
["Ajudando Orweyna"] = {
463260,
463280,
463281,
463283,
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
["Desbloquear Pactos"] = {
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
["Vitalidade Dúbia"] = {
463329,
},
["Ritual de Orweyna"] = {
463333,
463340,
},
["Habilidade: Casulo Tecido"] = {
463343,
},
["Boatos da Cidade"] = {
463344,
463372,
463385,
},
["Feromônios: Altagrota"] = {
463345,
463386,
},
["Tesouros: Estoque de Fofocandeiro"] = {
463346,
},
["[DNT]Cancel Orweyna Summon Aura"] = {
463347,
},
["Pedido da Fiandeira"] = {
463348,
},
["Notoriedade Compensa"] = {
463349,
463378,
463390,
},
["Objetivo da IA Encontrado"] = {
463350,
},
["Sobrecarga de Tormenta"] = {
463351,
},
["Bônus Mundial: Prodígio da Fiandeira"] = {
463354,
},
["O Legado da Fiandeira"] = {
463355,
},
["Montaria: Rastejante da Viúva"] = {
463358,
},
["Título: Trovasseda"] = {
463359,
},
["Fio Cortado da Mestre Espiã"] = {
463360,
463493,
},
["Bônus Mundial: Tutela da Fiandeira"] = {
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
["Poção de Emoções Intensas"] = {
463364,
},
["Poção da Verdade"] = {
463368,
},
["Rasha'nan"] = {
463369,
463398,
},
["Marcador de Teste"] = {
463370,
},
["Habilidade: Armamento Pesado"] = {
463371,
},
["Feromônios: Meadas"] = {
463374,
},
["Tesouros: Memoriais Abandonados"] = {
463375,
},
["A Ordem do General"] = {
463376,
},
["Bônus Mundial: Falange do General"] = {
463377,
},
["Bônus Mundial: Baluarte do General"] = {
463379,
},
["A Convicção do General"] = {
463380,
},
["Montaria: Rastejante Tradicional"] = {
463381,
},
["Título: Anub"] = {
463382,
},
["Fio Cortado do Senhor da Cripta"] = {
463383,
463497,
},
["Habilidade: Mistura Instável"] = {
463384,
},
["Tesouros: Escavações Kaheti"] = {
463387,
},
["Solicitação do Vizir"] = {
463388,
},
["Bônus Mundial: Inteligência do Vizir"] = {
463389,
},
["Bônus Mundial: Supremacia do Vizir"] = {
463391,
},
["Determinação do Vizir"] = {
463392,
},
["Montaria: Rastejante da Corte Real"] = {
463393,
},
["Título: Mão do Vizir"] = {
463394,
},
["Fio Cortado do Executor"] = {
463395,
463498,
},
["[DNT] Zone Aura: Data Clean Up"] = {
463401,
468567,
1217006,
},
["Revivificador de Rocha"] = {
463405,
463623,
463947,
474679,
1216891,
1216896,
},
["Infusão de Gelo"] = {
463408,
},
["Cosmetic - Teleport - Bomb (Bigger)"] = {
463411,
},
["Glóbulo Gélido"] = {
463418,
463419,
463420,
},
["Macaco com a Macaca"] = {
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
["Ápice da Entropia"] = {
463459,
},
["Has Aura 01 - Crystal (DNT)"] = {
463460,
},
["Vulnerabilidade Entrópica"] = {
463461,
},
["Cancel Aura - 01 - Crystals (DNT)"] = {
463463,
},
["Vulnerabilidade Sísmica"] = {
463464,
},
["[DNT] Flag quest"] = {
463467,
},
["[DNT] Fog Cave Teleport Safety"] = {
463468,
},
["Evocar Gêiser de Chamas"] = {
463470,
463486,
463515,
},
["Clarão Agonizante"] = {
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
["Pedra de Regresso dos Fios Notórios"] = {
463481,
},
["Chapéu de Marinheiro de Lembrança"] = {
463483,
},
["[DNT] Gray Exclamation"] = {
463485,
},
["Cancel Aura - All Props (DNT)"] = {
463494,
},
["Vento Calcinante"] = {
463495,
463501,
463505,
463644,
463977,
},
["Limite da Visão"] = {
463508,
},
["Mesa de Profissão do Covil da Fiandeira"] = {
463509,
463510,
},
["[DNT] Button"] = {
463511,
},
["Mapa de Rumor"] = {
463513,
},
["Pacote do Mapa de Rumor"] = {
463514,
},
["Mapa do Tesouro do Pacto"] = {
463516,
},
["Pacote de Mapa do Tesouro"] = {
463517,
},
["[DNT] Flavor - Holding Ingot"] = {
463521,
},
["Bênção Prismática"] = {
463525,
},
["Bênção Rubi"] = {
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
["Muque!"] = {
463533,
},
["Bênção Obsidiana"] = {
463534,
},
["[DNT] Inspect Gem"] = {
463535,
},
["[DNT] Incorrect"] = {
463538,
463727,
},
["Pisoteado!"] = {
463539,
},
["[DNT] Alarm Visual"] = {
463540,
},
["Benção Esmeralda"] = {
463541,
463542,
},
["[DNT]Kordac Energy"] = {
463544,
},
["Bênção Lazúli"] = {
463545,
},
["Interferência Arcana"] = {
463547,
},
["1"] = {
463549,
463551,
},
["Gás Lacrimogêneo"] = {
463554,
463939,
472041,
1213476,
1217282,
1217283,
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
["Exibir Barra de Experiência"] = {
463583,
},
["Health Balancer [DNT]"] = {
463601,
},
["Veneno Coalescente"] = {
463602,
463603,
},
["[DNT] UI Dummy Spell"] = {
463614,
},
["Café"] = {
463616,
},
["Arca da Fiandeira"] = {
463619,
},
["Evocar Cascalho Inquieto"] = {
463630,
},
["Delete Items (DNT)"] = {
463635,
463636,
},
["Imunidade a Vapor"] = {
463637,
},
["Reviver Elemental"] = {
463642,
},
["Arrancar Esta Estátua Extravagante"] = {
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
["Observado"] = {
463658,
},
["Arca do General"] = {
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
["Arca do Vizir"] = {
463668,
},
["Play Conversation (DNT)"] = {
463671,
},
["Inserir Sequência"] = {
463672,
470840,
470841,
},
["Derruba!"] = {
463675,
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
["Detecção de Minas- Emergir"] = {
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
["Óculos de Visão de Estrelas"] = {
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
["Pacote Executivo"] = {
463769,
463899,
},
["Barganha de Xal'atath: Oblívio"] = {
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
["Pistola de Graxa"] = {
463777,
463780,
},
["Pancada Relâmpago"] = {
463798,
466178,
1217918,
1217933,
},
["Raio Fulminante"] = {
463800,
463803,
470056,
470064,
470129,
474712,
},
["(DNT) Spanner Carry Credit"] = {
463801,
},
["(DNT) Hold Down Ray Gun"] = {
463802,
},
["Evocar Pedras Inquietas"] = {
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
["Poça Química"] = {
463831,
464473,
464489,
},
["Bruma Venenosa"] = {
463833,
463837,
},
["Salva do Tamborilar Trovejante"] = {
463840,
},
["Superaceleração de Golem"] = {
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
["Carregando Jakamita"] = {
463880,
},
["Segurando a Arma de Raio"] = {
463882,
},
["[DNT] Anima Echo"] = {
463885,
},
["Teto Desmoronante"] = {
463891,
},
["Centelha Descontrolada"] = {
463894,
464531,
},
["Salva de Tambores Trovejantes"] = {
463900,
463909,
463910,
463912,
463913,
466224,
474322,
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
["Eletricidade Residual"] = {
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
["Testando a Perfuratriz"] = {
463922,
},
["Escolha de Trilha das Lendas"] = {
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
["Iniciar Xal'atath"] = {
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
["Retornar a Crona"] = {
463934,
463935,
463937,
463938,
472149,
},
["Feromônios Ligeiros da Aracninha"] = {
463940,
463954,
},
["[DNT] Teleport to Tirisfal"] = {
463941,
473061,
},
["Trilha das Lendas"] = {
463943,
467444,
467445,
1216497,
},
["Imbuída"] = {
463944,
},
["Parcialmente Encolhido"] = {
463950,
},
["[DNT] Orweyna Transform to Bat"] = {
463953,
},
["Glóbulo Ígneo"] = {
463956,
463974,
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
["Vaia"] = {
463976,
463978,
463979,
},
["[DNT] Teleport to Nyalotha"] = {
463980,
473065,
},
["Atendendo ao chamado"] = {
463984,
},
["Desbloqueio de Aparelho"] = {
463988,
},
["[DNT] Scenario - On Added"] = {
463990,
},
["Recusa Distribuída"] = {
463992,
464030,
},
["Pacote Largado"] = {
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
["A.V.E. Vigiando"] = {
464032,
464039,
},
["Fungal Footpads (DNT)"] = {
464033,
},
["Varredura em Andamento"] = {
464034,
464042,
},
["Tempo Fragmentado"] = {
464041,
464115,
},
["Cosmetic - Loot Sparkles"] = {
464044,
},
["Feitiço de Conclusão de \"O que há de mais fino\""] = {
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
["Apunhalada de Rubenstein"] = {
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
["Tacar Cachorro-quente"] = {
464082,
},
["Tacar Hambúrguer"] = {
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
["Ajudando Joel Fogardente"] = {
464104,
},
["Ajudando Noel Fogardente"] = {
464105,
},
["Relíquia de Conexões de Cristal"] = {
464106,
},
["<DNT> Cancel Auras"] = {
464107,
},
["Areias do Poder"] = {
464111,
464118,
},
["Portal para as Ilhas do Dragão"] = {
464117,
464137,
},
["Poluição Sonora"] = {
464120,
465570,
465573,
465795,
1216986,
1221226,
1221236,
},
["Explodentada"] = {
464140,
465114,
469452,
},
["Opália Após Aceitar"] = {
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
["Golens Desativados"] = {
464699,
},
["[DNT] Targeting Functionality Test Pt1 (DELETE ME)"] = {
464195,
},
["[DNT] Worldsoul Memory Reward"] = {
464196,
},
["Balão de Bate-papo de RP de Lufassela"] = {
464197,
},
["[DNT] Add 1 Point to Worldsoul Memory Score"] = {
464201,
},
["Pacote de Mapa do Tesouro do Pacto"] = {
464202,
464203,
464204,
},
["[DNT]Q013 Proxy Convo"] = {
464207,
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
["Ativar Armadilha Fásica"] = {
464217,
464221,
},
["Ray Gun Explodes Knockbback (DNT)"] = {
464219,
},
["Kaja Beam [DNT]"] = {
464237,
},
["Event + Convo [DNT]"] = {
464239,
},
["Lixo Quente"] = {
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
["Perfuratriz a Jato"] = {
464261,
},
["[DNT][DNT] Rep with Roasts and Boasts"] = {
464272,
},
["Estafermado"] = {
464273,
},
["KC: Joust Target [DNT]"] = {
464276,
},
["Posicionar Sentinela"] = {
464277,
},
["Corcel Toupeira"] = {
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
["Explosão do Estoque de Armas"] = {
464294,
},
["Arsenal: Brasões do Reino"] = {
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
["Justa com o Visgo"] = {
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
["Frio Implacável"] = {
464340,
464341,
466326,
},
["Palavra de Poder: Trégua"] = {
464344,
},
["Abrir Portais das Terras do Fogo"] = {
464372,
},
["Evocar Espírito Incandescente"] = {
464373,
464374,
465000,
470486,
470487,
},
["Evocar Flamívago"] = {
464377,
464378,
},
["Evocar Incendiário"] = {
464380,
464381,
470247,
},
["Granada de Estouro de Fogo"] = {
464394,
467415,
},
["Seleção Eletromagnética"] = {
464399,
464559,
464589,
465453,
},
["[DNT] Durability Checker"] = {
464400,
},
["Chama do Guardião"] = {
464417,
},
["Highlight Aura (DNT)"] = {
464419,
},
["Linha de Tiro"] = {
464431,
466658,
466663,
467419,
467423,
469940,
469943,
469944,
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
["Urso de Saudações Harmoniosas"] = {
464443,
},
["Pilha de Lixo Pequena"] = {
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
["Projétil Fora dos Limites"] = {
464471,
1216288,
},
["[DNT] Anima Echo Area"] = {
464472,
},
["Símbolo das Chamas"] = {
464475,
472812,
},
["Símbolo do Choque"] = {
464476,
472813,
},
["Fanfarra"] = {
464479,
468360,
},
["[DNT]Death and Decay"] = {
464481,
464503,
},
["Símbolo de Moeda"] = {
464482,
472811,
},
["Tornar Correia Popular"] = {
464483,
},
["Símbolo da Bomba"] = {
464484,
472809,
},
["(DNT) Knockback Self"] = {
464490,
1216098,
},
["Langor de Congelamento"] = {
464502,
464510,
},
["[DNT] A Winner Is You"] = {
464511,
},
["Zunido"] = {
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
["Cuspe Drenante"] = {
464523,
464526,
},
["KC: Polish Treasure [DNT]"] = {
464524,
},
["Estandarte do General"] = {
464533,
},
["[DNT]Ping Lumberjack"] = {
464535,
},
["Catalyst Widget (DNT)"] = {
464537,
},
["Desafio de Pugilato"] = {
464539,
465131,
465134,
1214484,
1214496,
1230946,
1230947,
1254103,
},
["Portal para a Ilha de Gnomecan"] = {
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
["Vitória no Pugilato"] = {
464544,
},
["Portal para Maldraxxus"] = {
464547,
1215143,
},
["Símbolo de Negação"] = {
464549,
},
["Vehicle Ride - Fade to Black [DNT]"] = {
464550,
1217491,
},
["Ray Gun Explodes Visual (DNT)"] = {
464551,
},
["Óbito Chocante"] = {
464552,
},
["Scatter Items Visual Spanner (DNT)"] = {
464553,
},
["Ícone de Choque"] = {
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
["Comandar os Mortos"] = {
464563,
464564,
464565,
464566,
464567,
464568,
464569,
},
["Talho no Pé"] = {
464570,
},
["Dance Aura (DNT)"] = {
464578,
},
["Hobgoblin Kaja Hold [DNT]"] = {
464580,
},
["Tiro de Bacamarte"] = {
464581,
},
["Retalhador de Ondas Goblínico Duvidoso"] = {
464582,
},
["Spotlight [DNT]"] = {
464583,
},
["Nuvem Sonora"] = {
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
["Investida de Lança"] = {
464600,
},
["Bomba de Grogue"] = {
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
["Lançamento de Nota"] = {
464632,
},
["Incenso Espiritual"] = {
464634,
},
["Lançamento de Faca"] = {
464635,
},
["Carregar Bomba"] = {
464637,
},
["Toxina Persistente"] = {
464643,
464646,
},
["Hidroexplosão Forçada"] = {
464647,
},
["Girar Cilindros"] = {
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
["Pausa para Efeito"] = {
464649,
},
["Continuar"] = {
464652,
1285473,
},
["Cilindros de Chamas"] = {
464660,
},
["Ídolo Cheio de Raiva"] = {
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
["Cilindros de Choque"] = {
464668,
},
["Cilindros de Moeda"] = {
464670,
},
["Cilindros-bomba"] = {
464671,
},
["Guincho Desafiador"] = {
464672,
},
["Cilindros da Negação"] = {
464674,
},
["Bakar Pup Summon [DNT]"] = {
464676,
469916,
},
["Cilindros de Raiva"] = {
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
["Limpeza de Escolta"] = {
464691,
},
["Ficha Dourada"] = {
464698,
},
["Balão de Ar Quente"] = {
464704,
464706,
},
["Bilhete Dourado"] = {
464705,
},
["Reiniciar as Roletas"] = {
464707,
},
["Esquadrão de Voo Alto"] = {
464708,
},
["Cabeçada Brutal"] = {
464710,
},
["[DNT]Ping Danath and Faerin"] = {
464713,
},
["[DNT]Danath Walk Kill Credit"] = {
464714,
},
["Mac Rámen"] = {
464721,
},
["Marquita Franjínea"] = {
464722,
},
["Ethereal Teleport Out [DNT]"] = {
464724,
},
["[DNT] Crystal Fragment"] = {
464740,
},
["Iniciar as Roletas"] = {
464742,
},
["Talho de Escorbuto"] = {
464744,
},
["Limpar as Roletas"] = {
464745,
},
["Retirada da Pá"] = {
464747,
468227,
468230,
},
["[DNT] Echo Trail Aura"] = {
464751,
},
["Queda Lenta de Mac Rámen"] = {
464752,
468262,
},
["Reunir Tripulação"] = {
464753,
},
["Esquadrão - Inativo"] = {
464754,
},
["Esquadrão - Ativo"] = {
464755,
},
["Urro Perverso"] = {
464757,
},
["Copiloto"] = {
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
["Fúria das Terras do Fogo"] = {
464769,
468304,
470493,
},
["[DNT]Ping Danath CLone"] = {
464770,
},
["Evocar Âncoras de Portal"] = {
464771,
464812,
},
["[DNT]Ping Faerin"] = {
464774,
464832,
},
["Abrir Portal das Terras do Fogo"] = {
464775,
},
["Fortalecer Aro de Circe"] = {
464797,
},
["Brrrgl"] = {
464798,
},
["Precipitação Persistente"] = {
464799,
464800,
},
["Aceitar o Golpe Mortal"] = {
464807,
464813,
},
["Guelr'el"] = {
464808,
},
["Desferir o Golpe Mortal"] = {
464811,
464952,
464979,
468504,
468596,
},
["Transporte de Fuga de Almada"] = {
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
["Radar de Saque"] = {
464820,
},
["Target Ping [DNT]"] = {
464821,
},
["Skarmorak Derrotado"] = {
464824,
},
["Pilha de Lixo Grande"] = {
464826,
466006,
},
["E.D.N.A. derrotada"] = {
464827,
},
["[DNT] Grant Quest from Gossip"] = {
464830,
},
["Gallygrana Polida"] = {
464833,
},
["Gallygrana Enferrujada"] = {
464834,
},
["Gallygrana Dourada"] = {
464835,
},
["Gallygrana Engraxada"] = {
464836,
},
["Gallygrana Ensanguentada"] = {
464837,
},
["Root [DNT]"] = {
464838,
1239344,
1270519,
},
["Cavalgante de Sombrafuso"] = {
464843,
464845,
1219508,
1219509,
},
["Meca de Perseguição de Sombrafuso"] = {
464844,
464846,
},
["Olhar para Trás"] = {
464848,
},
["Olhar para a Frente"] = {
464849,
470961,
470962,
},
["Entocado"] = {
464851,
1213885,
1285935,
},
["[DNT] Doomsplosive"] = {
464857,
},
["Mortexplosivo Descartado"] = {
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
["Fura-coração Infuso em Sangue"] = {
464870,
464871,
},
["Bombas de Artifício"] = {
464875,
},
["Goblin Drink  KajaCola [DNT]"] = {
464878,
},
["Ampliador Neural"] = {
464886,
},
["Muralha de Teia"] = {
464897,
},
["Goblin Sign hold [DNT]"] = {
464899,
},
["[DNT] Grip"] = {
464914,
},
["Lantha Viumbra"] = {
464927,
},
["Golpe Tenebroso"] = {
464928,
},
["Corrente Energizante"] = {
464934,
},
["Operacional"] = {
464940,
},
["Deslocamento Cristalino"] = {
464953,
},
["[DNT] Complete Quest Nearby"] = {
464954,
},
["Rogar por Bênção"] = {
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
["Corrente Miásmica"] = {
464966,
},
["Write Letter Sound [DNT]"] = {
464971,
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
["Eflúvio Maléfico"] = {
464984,
},
["Enviar"] = {
464985,
464986,
},
["Pulso de Distorção"] = {
464990,
},
["[DNT] Goblin Hold Broom + Sweep"] = {
464994,
},
["Documentar"] = {
465001,
468209,
474054,
1221221,
1262502,
},
["Câmera de Documentador"] = {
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
["Encarada Explosiva"] = {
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
["Urro Balbuciante"] = {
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
["Fazdinheiro"] = {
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
["Barganha de Xal'atath: Devorar"] = {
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
["Descer a Mão Nele"] = {
465055,
465058,
},
["Estalo de Magma"] = {
465065,
465067,
465068,
465321,
},
["Marca de Ferro"] = {
465070,
},
["Chuva de Magma"] = {
465072,
465073,
465074,
465329,
},
["Convocar Guarda Imperial"] = {
465077,
465078,
465556,
465558,
},
["Convocar Embaixador do Martelo do Crepúsculo"] = {
465079,
465081,
465126,
},
["Totem de Almada"] = {
465080,
465101,
465182,
},
["Evocar Flamiguarda Destruidor"] = {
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
["Aterrissagem Suave"] = {
465117,
465118,
467053,
1266289,
1297955,
},
["Rato no Palito"] = {
465125,
},
["Raça Aliada Terrana"] = {
465129,
},
["Onda Flamejante"] = {
465130,
465446,
465466,
465467,
470223,
470301,
471694,
1222312,
},
["Rato no PALITÃO"] = {
465133,
},
["Essência da Fenda"] = {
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
1224606,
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
["Colocando Isca..."] = {
465148,
},
["Impacto do Artefato Encolhedor"] = {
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
["Atirar Artefato Encolhedor"] = {
465153,
465154,
470319,
470320,
1221354,
1221355,
},
["Moeda e Bomba"] = {
465156,
465158,
},
["Chamas e Bomba"] = {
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
["Bandido de Um Braço"] = {
465163,
},
["Grande Final"] = {
465165,
465167,
466203,
1214182,
1214183,
},
["Espancamento Atroz"] = {
465166,
465168,
465174,
465177,
465189,
465272,
},
["[DNT]Drill Captain Say Random"] = {
465169,
},
["Pistola Gravitacional Goblínica"] = {
465170,
465171,
},
["Show de Explosões"] = {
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
["Ímpeto de Javali"] = {
465186,
465188,
},
["Sanguegrosso"] = {
465190,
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
["Avatar de Ragnaros"] = {
465209,
},
["Rogar ao Senhor do Fogo"] = {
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
["Bombabolas"] = {
465219,
1219493,
},
["Dádiva Valente"] = {
465222,
},
["Dízimo de Sangue"] = {
465223,
1305444,
1306199,
1306200,
1306201,
1306305,
1306317,
1306727,
},
["Ruptura Vascular"] = {
465228,
},
["Cabum Sônico"] = {
465232,
},
["Brutossauro Dourado do Comerciante"] = {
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
["Amplificação Gravitacional"] = {
465245,
465291,
465293,
},
["Rasgar Perna"] = {
465247,
},
["Rejuvenescimento Sanguíneo"] = {
465249,
},
["Spell: 12.0 Housing - Prototype - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
465253,
},
["Apresentar-se ao Monte Gasganete"] = {
465254,
},
["Apresentar-se a Rosebud"] = {
465255,
465409,
468194,
468202,
1223616,
},
["Fundação 1 - Gerar Aura"] = {
465256,
},
["Definir Dados"] = {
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
["Perfurar Carne"] = {
465261,
465370,
},
["Tiro no Coração"] = {
465271,
},
["Água da Barragem"] = {
465279,
468261,
468975,
},
["Jogar Bola de Sombra"] = {
465281,
},
["Procurando Contrabando"] = {
465282,
},
["[DNT] Summon Crab"] = {
465288,
},
["Pense rápido!"] = {
465297,
},
["[DNT] Summon Gnome"] = {
465299,
},
["[DNT] Clean-Up Bikes"] = {
465300,
},
["Mostrando Selo do Brejânio"] = {
465303,
},
["Trapacear pra Ganhar!"] = {
465309,
},
["Proteção do Guarda-costas"] = {
465310,
},
["[DNT] Ping Bikers"] = {
465311,
},
["Jogando a Bola"] = {
465312,
473391,
1217088,
},
["Quente, Quente, Quente"] = {
465322,
465325,
465388,
465457,
},
["Investida Raivosa"] = {
465328,
471442,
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
["Aspirador de Ânima"] = {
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
["Óbito Sangrento"] = {
465343,
1310571,
},
["[DNT] Jump Up"] = {
465345,
},
["Separado"] = {
465346,
1218180,
},
["Maintain Summon - Jojo [DNT]"] = {
465348,
465349,
465350,
},
["Dentro do Ponto de Reaparecimento"] = {
465353,
},
["[DNT] Summon Earthen Barricade"] = {
465355,
},
["[DNT] Build Barricade"] = {
465356,
},
["Leitura Diária"] = {
465357,
},
["[DNT] Attune Credit"] = {
465361,
},
["[DNT] Empower Credit"] = {
465364,
},
["Boss Emerge [DNT]"] = {
465367,
},
["Maldição de Gafanhotos"] = {
465369,
465373,
},
["Granada Cegante"] = {
465371,
465372,
465375,
465378,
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
["Fita de Reshii"] = {
465386,
},
["Projéteis Aglomerados"] = {
465387,
},
["[DNT] Ossirian Crystal"] = {
465390,
},
["[DNT] Jump Back 2 yd"] = {
465391,
},
["Fraqueza do Cristal"] = {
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
["Jogar Fora"] = {
465406,
},
["Construção Rápida"] = {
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
["Arremessar Tijolo"] = {
465426,
},
["[DNT] World Quest Cooldown Aura"] = {
465427,
},
["[DNT] High Ground Cancel"] = {
465431,
1224904,
},
["Máquinas Vinculadas"] = {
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
["Armadura Suprema Versão II"] = {
465444,
},
["[DNT]Faerin Tour Accept Phase Kill Credit"] = {
465445,
},
["Evocar Terrano"] = {
465448,
465449,
466594,
466595,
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
["Revirando o Lixo com a Pá"] = {
465460,
465465,
},
["SUCATA Iniciada"] = {
465473,
},
["Devolvendo Item de Valor..."] = {
465475,
},
["[DNT]Cower Aura"] = {
465476,
467104,
},
["Mestre de Matilha Morre"] = {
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
["Esmagamento Bolhoso"] = {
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
["Câmera de Paparazzi"] = {
465500,
},
["Câmera de Documentação"] = {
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
["Arsenal: Brasões Dourados do Reino"] = {
465518,
},
["Taco"] = {
465519,
},
["Increment Objective [DNT]"] = {
465520,
1213283,
1213774,
1213801,
},
["Aprontar Tacada"] = {
465523,
},
["Observação Atenta"] = {
465524,
},
["Caixote de Caddie"] = {
465527,
},
["Chuva Murchante"] = {
465529,
465530,
465531,
},
["Leitura de Cristal"] = {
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
["Dar uma Limpa na Papelada"] = {
465543,
},
["Tacadinha"] = {
465554,
},
["Tacadão"] = {
465555,
},
["[DNT]Move Downstairs Kill Credit"] = {
465560,
},
["[DNT]Move Upstairs Kill Credit"] = {
465564,
},
["Contribuir com a Grota do Calafrio"] = {
465565,
465578,
},
["[DNT] Marty Throws Deed"] = {
465566,
},
["Goblin Eat Hot Dog [DNT]"] = {
465569,
},
["Contribuir com o Escoadouro"] = {
465572,
465669,
},
["Contribuir com o Covil Inundado"] = {
465574,
465671,
},
["Modificador de Escala 30%"] = {
465575,
},
["Tacada Certeira"] = {
465577,
465579,
},
["Rendimento Distribuído"] = {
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
["Sorte Grande Explosiva"] = {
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
["Descarga de Bateria"] = {
465599,
465602,
465603,
1214538,
1216607,
1216610,
1216611,
1216612,
},
["Raio da Bateria"] = {
465604,
},
["Destroy Item [DNT]"] = {
465613,
},
["Título da Celebração Bronze: Trilheiro da Serra Gris"] = {
465629,
},
["Título da Celebração Bronze: Sobrevivente das Terras Pestilentas"] = {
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
["Flutuando por Aí"] = {
465638,
},
["Biju da Blizzard"] = {
465642,
},
["Balões de Aniversário"] = {
465643,
},
["Balão Azul-claro"] = {
465644,
},
["Balão Azul-escuro"] = {
465645,
},
["Balão Dourado"] = {
465646,
},
["Reproduzir Cena [ETS]"] = {
465656,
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
["Centelhofetada"] = {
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
["Inspeção-surpresa"] = {
465680,
465681,
465682,
},
["[DNT] Talk to Chromie"] = {
465689,
},
["Modo Desafio - Desativar Afixo Periódico"] = {
465692,
},
["Custódio Dracthyr - Gerar Aura"] = {
465695,
},
["Instrumento de Captura"] = {
465697,
471229,
471338,
},
["Filme do Dracthyr"] = {
465698,
},
["Chamado da Carniça"] = {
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
["Evocar Hiena Ignóbil"] = {
465711,
},
["Evocar Pássaro Cadáver"] = {
465712,
},
["Wattagem"] = {
465713,
},
["Anel de Teste"] = {
465714,
},
["Estouro Atordoante"] = {
465715,
465772,
465773,
},
["Guinchado Pavoroso"] = {
465718,
},
["Bênção do Caminho d'Água"] = {
465722,
},
["Correntes do Tormento"] = {
465724,
},
["Urro Resiliente"] = {
465740,
465749,
},
["Despejo de Lixo"] = {
465741,
465743,
},
["Mortexplosão Abafada"] = {
465747,
},
["Goivada de Bico"] = {
465751,
},
["Batida de Foca"] = {
465752,
},
["Stunner Cosmetic"] = {
465753,
},
["Dracthyr em Estase - Gerar Aura"] = {
465756,
},
["Proteção do Casco"] = {
465758,
472707,
472708,
472710,
},
["Event if Still Upstairs [DNT]"] = {
465759,
},
["Manipular o Jogo!"] = {
465761,
465769,
},
["[DNT]Fox Friends"] = {
465762,
},
["Vapores Calcinantes"] = {
465763,
},
["Ciclo de Manutenção"] = {
465765,
},
["Carvão Rolante"] = {
465767,
465770,
},
["[DNT] Spawn Litterlings"] = {
465768,
},
["Dança do Caranguejo"] = {
465771,
},
["Sequência de Anulação"] = {
465776,
465777,
467183,
},
["[DNT] Sniper Cosmetic"] = {
465778,
},
["Caça-níqueis"] = {
465792,
466089,
466214,
466216,
466217,
466218,
},
["Mandíbulas Mordedoras"] = {
465796,
},
["Concluir Objetivo de Retornar"] = {
465800,
},
["Veneno Penhalonga"] = {
465804,
},
["Destruir Magia"] = {
465805,
},
["[PH] Hover Loop"] = {
465809,
},
["[PH] Hover Loop Cancel"] = {
465810,
},
["Raiva Maternal"] = {
465811,
},
["[DNT] Reset Factions"] = {
465812,
},
["Peçonha Letárgica"] = {
465813,
},
["Cutilada Foiceante"] = {
465815,
},
["[DNT] Client - Dauntless Bombardment"] = {
465816,
},
["Partida do Inabalável"] = {
465817,
472311,
},
["Spawned (DNT)"] = {
465818,
},
["A Grande Fisgada"] = {
465823,
465825,
},
["Distorção Sanguínea"] = {
465827,
465830,
467906,
467937,
},
["[DNT] Scenario - Generic Object Interact - Credit"] = {
465831,
},
["Tenacidade Suína"] = {
465832,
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
["Siri"] = {
465844,
465845,
},
["Reproduzir Cena [ARS]"] = {
465846,
},
["Cascabomba"] = {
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
["Fantasia de \"Dogue-saron\""] = {
465854,
},
["Coalescer Sangue"] = {
465862,
465866,
465867,
469088,
469092,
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
["Canhão Arathi"] = {
465869,
},
["Cuspida Cáustica"] = {
465870,
},
["Impacto Sangrento"] = {
465871,
},
["Event if Player drops off before accepting quest [DNT]"] = {
465877,
},
["Iniciar Etéreos"] = {
465880,
468532,
468534,
468535,
468536,
469036,
1214124,
},
["Rugido Destrutivo"] = {
465881,
},
["[DNT] Summon Beholder"] = {
465883,
},
["Chama do Artista Arathi"] = {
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
["Ventania Ardente"] = {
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
["Gravimeleca"] = {
465917,
},
["Bando de Bomba Bombadona"] = {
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
["Gravigarra"] = {
465942,
465950,
465951,
465955,
465958,
466048,
466051,
},
["Corrente Flamejante"] = {
465954,
465956,
466556,
466559,
},
["Brasas Incendiadas"] = {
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
["Carregar Baterias"] = {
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
["Raio Turbo"] = {
465978,
465980,
465982,
466088,
466121,
1219724,
},
["Cilindros Viciados"] = {
465983,
},
["Ecologicamente Correto"] = {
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
["Rosnadora Couraçada Carmesim"] = {
465999,
},
["Nhocpactador de Sombrafuso"] = {
466000,
},
["Esmaga-ossos de Aguanegra"] = {
466001,
},
["Rosnadora Couraçada Violeta"] = {
466002,
},
["[DNT] Trigger Radius"] = {
466008,
},
["Flarendo, o Furioso"] = {
466011,
},
["Falha do Tambor Trovejante"] = {
466012,
},
["Foguete de Entrega Ocre"] = {
466013,
},
["Fornecedor de Bondebico"] = {
466014,
},
["Especial do Fineza"] = {
466016,
},
["Investigador de Inovação"] = {
466017,
},
["Demolidor de Sombrafuso"] = {
466018,
},
["Retalhador de Aguanegra Deluxe V2"] = {
466019,
},
["Goblin da S.U.C.A.T.A. Personalizado"] = {
466020,
},
["Retalhador Goblínico Violeta"] = {
466021,
},
["Gerente da Empreendimentos S.A."] = {
466022,
},
["Defensor de Ativos"] = {
466023,
},
["Bombardeiro de Borraquilha"] = {
466024,
},
["Manipulador de Margem"] = {
466025,
},
["Máquina Voadora do Gazilionário Goblin Recondicionada"] = {
466026,
},
["Vigilante de Sombrafuso"] = {
466027,
},
["Máquina Voadora Verde Matadora"] = {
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
["Respeito ao Teatro"] = {
466035,
},
["Bafo de Cão Morto-vivo"] = {
466043,
},
["Fogo Cadavérico"] = {
466044,
466045,
},
["Concentrar Surto"] = {
466050,
},
["Brann Barbabronze"] = {
466052,
},
["Robô"] = {
466053,
},
["Void Excursion [DNT]"] = {
466055,
},
["Mudança Gravitacional"] = {
466056,
},
["Evocar Vidro Caótico"] = {
466059,
},
["Estouro de Fogo da Morte"] = {
466060,
},
["Flamejador X-tremo"] = {
466067,
466068,
466069,
471703,
},
["Chapéu de Visgo"] = {
466070,
},
["Evocar Estilhaços do Caos"] = {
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
["Investida de Almísken"] = {
466101,
466102,
},
["Ativar Defesas"] = {
466105,
},
["Bomba de Cereja"] = {
466110,
466112,
466119,
466180,
},
["Defesa da Ficha Vermelha"] = {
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
["Transportando Carregamento"] = {
466115,
466567,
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
["Aerogoblin do Imersor"] = {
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
["Fazer Uma Pergunta ao Andarilho das Lendas Cho"] = {
466138,
},
["Morcevil do Gladiador Precioso"] = {
466144,
},
["Enguia Elétrica Cruel"] = {
466145,
466146,
},
["Barragem de Bomba Bombadona Bacanuda"] = {
466151,
1218546,
1218550,
1218554,
1218556,
},
["Bum Bichado Tardio"] = {
466153,
},
["Queimaduras de Explosões"] = {
466154,
},
["Bolsa de Sapador"] = {
466155,
466158,
},
["[DNT] Spawn Crystal With Delay"] = {
466157,
},
["[DNT] Check Crystals"] = {
466159,
},
["Energia de Cristal Residual"] = {
466160,
},
["Maldição dos Gafanhotos"] = {
466164,
466166,
466181,
},
["Bomba FALH-4 de 700 kg"] = {
466165,
466185,
466204,
466248,
466251,
468190,
468200,
},
["Defesa da Ficha Azul"] = {
466167,
466168,
466174,
466205,
466284,
466285,
466288,
},
["Defesa da Ficha Dourada"] = {
466170,
466171,
466176,
466209,
466238,
},
["Defesa da Ficha Roxa"] = {
466172,
466173,
466175,
466207,
466278,
466280,
},
["Vudazul"] = {
466179,
},
["Maldição das Úlceras"] = {
466182,
466186,
466187,
466191,
},
["Soco do Trovão"] = {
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
["Canalizando Essência do Caos"] = {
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
["Batendo uma Bombabola"] = {
466225,
},
["Choice Menu [DNT]"] = {
466226,
},
["Bandeira do Buraco"] = {
466231,
},
["Clear All [DNT]"] = {
466232,
1230199,
},
["Transferência Eletrônica"] = {
466235,
1218418,
1218419,
},
["[DNT] Cast on Player - Jump and Hide"] = {
466237,
},
["Coleta de Lixo"] = {
466239,
466244,
470445,
470446,
},
["Dourado"] = {
466240,
},
["Cinza"] = {
466241,
},
["Detonação Concentrada"] = {
466246,
1217291,
},
["[DNT][DNT] Daily Hint Timeout"] = {
466250,
},
["[DNT][DNT] Daily Hint"] = {
466253,
},
["Repulsão 499"] = {
466260,
},
["Bombas de Ferro Negro"] = {
466265,
},
["[DNT][DNT] Rain"] = {
466271,
},
["[DNT] Teleport to Vol'dun"] = {
466287,
466289,
},
["Tacada Explosiva"] = {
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
["Voltar para a História"] = {
466325,
},
["Tranca Eletrificada"] = {
466327,
1222872,
1222876,
1222877,
1222878,
},
["Sapeca Iá Iá"] = {
466338,
},
["Latas de Fragmentação"] = {
466340,
466345,
466419,
471603,
1213156,
},
["Latas Fundidas"] = {
466341,
466344,
466489,
466577,
},
["Latas de Tique-taque"] = {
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
["Presença Radiante"] = {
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
["Momento do Crepúsculo"] = {
466371,
},
["Cabeça Maioral"] = {
466376,
466679,
468927,
471055,
1215785,
1218994,
1221858,
1222407,
},
["Marra"] = {
466377,
466385,
},
["Assumindo o Comando"] = {
466378,
466433,
},
["Pedra Vulcânica"] = {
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
["Portal para K'aresh"] = {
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
["Bem Alimentado e Inspirado"] = {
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
["Estase Efêmera"] = {
466417,
466466,
},
["Line Advertisement (DNT)"] = {
466418,
466426,
},
["Foguete Instável"] = {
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
["Nuvem de Fedor"] = {
466429,
},
["Mordida de Sangue Negro"] = {
466432,
},
["Tranca Rearmada"] = {
466441,
1222871,
1222873,
1222874,
1222875,
},
["Cabeça Maioral: Mag"] = {
466459,
},
["Cabeça Maioral: Guila"] = {
466460,
},
["[DNT] Xal'aport"] = {
466463,
466465,
},
["Mochila-foguete Instável"] = {
466464,
},
["Botas Estilhagelo"] = {
466470,
466476,
1221079,
1223236,
1232971,
},
["[DNT]Brewston Area Trigger Kill Credit"] = {
466474,
},
["Lança Estilhagelo"] = {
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
["Mão Incandescente"] = {
466492,
466493,
},
["Calafrio da Hidra"] = {
466495,
},
["[ph] Detonate Bomb"] = {
466497,
},
["Palavra Sombria: Nêmesis"] = {
466502,
466504,
470604,
},
["Desfibriladores"] = {
466506,
},
["Detonar Bomba Incendiária"] = {
466507,
},
["Arma de Dedo da Fúria da Tempestade"] = {
466508,
466509,
467253,
470245,
1221302,
1225931,
1225933,
},
["Nuvem de Fúria da Tempestade"] = {
466515,
466516,
466517,
468052,
471023,
471031,
},
["Soqueira de Ouro Derretido"] = {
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
["Folha de Metal"] = {
466524,
},
["Hype na Banda"] = {
466527,
466534,
1218082,
1218083,
},
["Campeão Inspirado"] = {
466529,
},
["Foguete Guiado por Goblin"] = {
466532,
467379,
467380,
467381,
467418,
468817,
1216188,
},
["Minas Rastejantes Instáveis"] = {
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
["Eu Sou Gnomo"] = {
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
["Agitar Braços"] = {
466566,
},
["Ping Golem - Open Slime Valve [DNT]"] = {
466572,
},
["Ruininho"] = {
466575,
},
["Kazinho"] = {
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
["Seta Elétrica"] = {
466588,
},
["Desarmar Material Explosivo"] = {
466590,
466591,
466592,
},
["[DNT] All Complete"] = {
466598,
},
["Laser Caótico"] = {
466602,
},
["Reposicionar"] = {
466604,
1217879,
1266207,
1266214,
},
["[ph] Void Triple Laser Line"] = {
466605,
},
["Ativando..."] = {
466614,
466894,
466912,
},
["Revestimento Protetor"] = {
466615,
471500,
},
["[DNT]Ping Mage to Open Portal"] = {
466617,
},
["Teleporte para o Planalto Arathi"] = {
466618,
1260320,
},
["KCtP: Creating Portal [DNT]"] = {
466621,
},
["Worldsoul Memory Dismount [DNT]"] = {
466623,
},
["Combustível de Retalhador"] = {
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
["Test Aura"] = {
466639,
1236549,
1270729,
1270730,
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
["Apito dos Boxes da Vexie"] = {
466646,
},
["Balão de Bate-papo de RP de Artesão Arathi"] = {
466648,
},
["Teleporte: Tanaris"] = {
466651,
},
["Robô de Boxes Geringo"] = {
466652,
},
["Pouco Combustível"] = {
466654,
},
["Barragem de Foguetes do Caos"] = {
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
["Campo de Sucata 9001"] = {
466671,
},
["Vórtice de Campo de Sucata"] = {
466673,
},
["Portal para o Vale Trovamare"] = {
466678,
},
["Castelo de Cartas"] = {
466680,
466681,
},
["Tempos da Corrida: Escalada Estratosférica"] = {
466683,
},
["Tempos da Corrida: Montante das Montoeiras"] = {
466684,
},
["Tempos da Corrida: Sacode da Sucataria"] = {
466685,
},
["Tempos da Corrida: Rififi da Riqueza"] = {
466686,
},
["Traje-bomba Cromobustível"] = {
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
["Carregar Eco"] = {
466700,
},
["[DNT]Danath Start Conversation"] = {
466701,
},
["[DNT]Cancel Faerin Summon After Fight"] = {
466705,
},
["Fase Dois"] = {
466706,
1293480,
1293481,
},
["Mochila Voadora para o Mercado Exótico"] = {
466707,
470853,
},
["[DNT]Ping Guardian Faerin"] = {
466708,
},
["Deus Antigo"] = {
466712,
467277,
467284,
472348,
1237902,
},
["[DNT] K'aresh Trust Renown Unlock"] = {
466720,
},
["Totem-sentinela"] = {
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
["Mergulho na Lixeira"] = {
466725,
466737,
466742,
466743,
470986,
470988,
470989,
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
["Caminho do Escolhido"] = {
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
["Arrebenta Ferro-velho"] = {
466750,
},
["Descarga de Calor"] = {
466751,
466752,
1216775,
1228032,
},
["Estilhaçar Entrada da Caverna"] = {
466755,
},
["Kill Credit: Cave Collapse DNT"] = {
466757,
},
["Fuga Goblínica"] = {
466758,
},
["Lançamento Beta"] = {
466765,
},
["Indumentária: Almofre da Meia-noite do Predador"] = {
466766,
},
["[ph] Intermission Start Push"] = {
466767,
466780,
1225050,
},
["Ficha de Cassino Vermelha"] = {
466768,
466770,
},
["Comunicador de Ve'nari"] = {
466769,
466817,
467242,
467243,
},
["Balão de Bate-papo de RP de Angorla"] = {
466773,
},
["Indumentária: Almofre Lazúli do Predador"] = {
466775,
},
["Indumentária: Almofre Sépia do Predador"] = {
466776,
},
["Indumentária: Almofre Gramado do Predador"] = {
466777,
},
["Indumentária: Almofre Nublado do Predador"] = {
466778,
},
["Indumentária: Almofre Profundo do Predador"] = {
466779,
},
["Indumentária: Almofre Camuflado do Predador"] = {
466781,
},
["Indumentária: Almofre Atijolado do Predador"] = {
466782,
},
["Indumentária: Almofre Vivaz do Predador"] = {
466783,
},
["Indumentária: Almofre Desvanecido do Predador"] = {
466784,
},
["Indumentária: Almofre Gélido do Predador"] = {
466785,
},
["Indumentária: Almofre Rosa do Predador"] = {
466786,
},
["Indumentária: Almofre Cenoura do Predador"] = {
466787,
},
["Ficha de Cassino Azul"] = {
466788,
466795,
},
["Indumentária: Almofre Róseo do Predador"] = {
466789,
},
["Indumentária: Almofre Ameixa do Predador"] = {
466790,
},
["Indumentária: Almofre Carmesim do Predador"] = {
466791,
},
["Indumentária: Almofre Violeta do Predador"] = {
466792,
},
["Indumentária: Almofre Aquático do Predador"] = {
466793,
},
["Indumentária: Almofre Nevado do Predador"] = {
466796,
},
["Indumentária: Almofre Ensolarado do Predador"] = {
466797,
},
["Ficha de Cassino Roxa"] = {
466798,
466801,
},
["Ficha de Cassino Dourada"] = {
466803,
466805,
},
["Grifo Forjado no Caos"] = {
466811,
},
["Hipogrifo Forjado no Caos"] = {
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
["Ampolas Experimentais"] = {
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
["Barragem Chocante"] = {
466834,
466955,
},
["Terrorasa Forjado no Caos"] = {
466838,
},
["Mantícora Forjada no Caos"] = {
466845,
},
["Desgaste do Vento"] = {
466846,
},
["Equipe de Limpeza"] = {
466849,
},
["Obstáculo Aquático"] = {
466852,
466856,
1285145,
},
["Eu Sou da Banda!"] = {
466854,
},
["Luzes!"] = {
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
["Canto Ecoante"] = {
466866,
},
["Especialização Avícola"] = {
466867,
},
["Sopro de Sombras"] = {
466868,
467218,
467220,
472217,
},
["Marca de Rastreamento"] = {
466872,
471429,
1215057,
1219616,
1223759,
},
["Acrescentar Afixo de Pedra-chave: Barganha de Xal'atath: Ascendente"] = {
466873,
},
["Acrescentar Afixo de Pedra-chave: Barganha de Xal'atath: Distorcido pelo Caos"] = {
466874,
},
["Acrescentar Afixo de Pedra-chave: Barganha de Xal'atath: Oblívio"] = {
466875,
},
["Acrescentar Afixo de Pedra-chave: Barganha de Xal'atath: Devorar"] = {
466876,
},
["Acrescentar Afixo de Pedra-chave: Astúcia de Xal'atath"] = {
466877,
},
["Borrasca do Mar"] = {
466878,
466893,
},
["Acrescentar Afixo de Pedra-chave: Perigo do Desafiante"] = {
466879,
},
["[DNT] Floating Projections Bronze Effects"] = {
466884,
},
["Torrente de Sangue Negro"] = {
466889,
467031,
},
["Explosão N.U.C.L.E.A.R."] = {
466892,
466957,
},
["Aumenta o Retorno"] = {
466897,
},
["Vocais de Apoio"] = {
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
["Operações de Roadie"] = {
466900,
},
["Grito do Rapinante"] = {
466904,
},
["Perda da Conexão com a Realidade"] = {
466905,
},
["Estimulante"] = {
466908,
466929,
},
["SEM BIS"] = {
466911,
466915,
470469,
},
["Olho do Lança-runas"] = {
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
["Dispositivo N.U.C.L.E.A.R."] = {
466925,
466927,
467520,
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
["Segunda Chance"] = {
466934,
},
["[Do not Use][DNT]Ferocious Groundbreaker"] = {
466935,
468196,
471730,
471748,
471848,
},
["Reproduzir Cena [GTS]"] = {
466936,
},
["Teleportador de Emergência"] = {
466946,
},
["Sai Fora!"] = {
466949,
},
["[DNT]Update Phase Self"] = {
466952,
},
["[DNT]Phase out Faerin"] = {
466953,
},
["Segurada na Onda"] = {
466956,
466958,
467011,
1222542,
1223995,
1225926,
},
["Zap Defeituoso"] = {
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
["Pistola Goblínica"] = {
466973,
466974,
},
["Soqueiras de Ouro"] = {
466976,
},
["Balão de Bate-papo de RP de Artesão Goblínico"] = {
466988,
},
["[DNT]Ready 1H Breakable"] = {
466993,
},
["Pulso Lodoso"] = {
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
["Carregador de Jaka'Cola"] = {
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
["Granada Goblomagnética Quicante"] = {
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
["Matriz de Conversão de Impacto"] = {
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
["Fogo Ovado"] = {
467032,
},
["Radar S4qu3"] = {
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
["Bomba Goblínica Mortífera Feita com Engenharia Reversa"] = {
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
["Ímã Comicamente Grande"] = {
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
["Mecanismo de Foguete a Biocombustível"] = {
467036,
1214882,
1216676,
1216677,
1216678,
1216680,
1216681,
1216682,
},
["Chip de Aprimoramento Triangulado"] = {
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
["Carregar Lixo (Goblin)"] = {
467043,
},
["Proteção Maior do Casco"] = {
467054,
},
["Modify Aura Stacks [DNT]"] = {
467062,
},
["Propulsão para Você!"] = {
467063,
},
["Onda Segurada"] = {
467064,
1220835,
},
["Raiva do Recife"] = {
467065,
},
["Drenar Cristal"] = {
467069,
},
["Últimas Brasas"] = {
467070,
},
["Carona para o Juizado"] = {
467071,
467072,
467074,
471039,
},
["Aeronau Goblínica: Cor da Estrutura 01 - Verde"] = {
467076,
},
["Entrega de Pacote de Ve'nari"] = {
467078,
},
["Aeronau Goblínica: Topo 01 - Balão"] = {
467080,
},
["Aeronau Goblínica: Frente 01 - Arpão"] = {
467081,
},
["Aeronau Goblínica: Traseira 01 - Canos"] = {
467082,
},
["Aeronau Goblínica: Asas 01 - Lança-chamas"] = {
467083,
},
["Saque do Equipamento de Batalha Vinculado ao Bando do Veterano"] = {
467089,
1224320,
},
["Acampamento do Bando de Guerra - Santuário do Ocaso"] = {
467092,
},
["Voltagem Residual"] = {
467094,
467128,
1216966,
1217120,
1217122,
1217126,
1219022,
},
["Consertando o Cristal"] = {
467095,
},
["Imersobô 7001"] = {
467097,
},
["[DNT]Flagging Soldier Visual"] = {
467102,
},
["[DNT]Ready 1H Aura"] = {
467110,
},
["Engastar Anel"] = {
467111,
},
["Kill Credit: Socket Ring"] = {
467112,
},
["[DNT] Kill Credit: Unsocket Ring"] = {
467114,
},
["Desengastar Anel"] = {
467115,
},
["Guardião de Alaenra"] = {
467118,
467119,
},
["Químicos Eternos"] = {
467121,
467124,
467138,
},
["[DNT] Dead"] = {
467122,
1256365,
1271891,
},
["Sem-rosto"] = {
467134,
},
["After Supply Crate, Ping Nearby Creature [DNT]"] = {
467139,
},
["Título da Celebração Bronze: Entusiasta do Classic"] = {
467151,
},
["Título da Celebração Bronze: Entusiasta de Terralém"] = {
467152,
},
["Título da Celebração Bronze: Entusiasta de Nortúndria"] = {
467153,
},
["Título da Celebração Bronze: Entusiasta do Cataclismo"] = {
467154,
},
["Título da Celebração Bronze: Entusiasta de Pandária"] = {
467155,
},
["Título da Celebração Bronze: Entusiasta de Draenor"] = {
467156,
},
["Título da Celebração Bronze: Entusiasta das Ilhas Partidas"] = {
467157,
},
["Título da Celebração Bronze: Entusiasta de Zandalar"] = {
467158,
},
["Título da Celebração Bronze: Entusiasta de Kul Tiraz"] = {
467159,
},
["Título da Celebração Bronze: Entusiasta das Terras Sombrias"] = {
467160,
},
["Título da Celebração Bronze: Entusiasta das Ilhas do Dragão"] = {
467161,
},
["Apertando Botão"] = {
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
["Barragem de Bate-osso"] = {
467168,
467169,
467170,
467171,
467172,
467173,
467174,
467175,
},
["De Bandeja"] = {
467178,
467179,
467180,
},
["Falha ao Anular"] = {
467185,
},
["Anular Tentativa"] = {
467186,
},
["[DNT] Dramatic Failure"] = {
467187,
},
["Um Ovo?"] = {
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
["Gotejamento Dourado"] = {
467202,
},
["Reino Derretido"] = {
467210,
467212,
467213,
467215,
},
["Veloz como a Caçada"] = {
467222,
1215315,
1215316,
},
["Ouro Sólido"] = {
467225,
},
["Colocando no Jarro"] = {
467228,
},
["Queen in a Jar [DNT]"] = {
467229,
},
["Jogada de Risco"] = {
467231,
},
["Summon Queen [DNT]"] = {
467232,
},
["Dínamo de Nulificação"] = {
467233,
467286,
467287,
467289,
467291,
},
["Escuridão Enigmática"] = {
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
["Desconto Matador"] = {
467246,
467247,
},
["Signo do Quebra-feitiço"] = {
467248,
},
["Dr. Levante"] = {
467250,
467251,
474743,
474753,
},
["Visgo do Pé à Cabeça!"] = {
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
["Cancelar Perda da Conexão com a Realidade"] = {
467261,
},
["Insanidade Decrescente"] = {
467262,
},
["Quebra da Insanidade"] = {
467272,
},
["Incinerando"] = {
467273,
},
["Golpes Estilhaçantes"] = {
467274,
},
["Vitória Explosiva"] = {
467285,
467292,
},
["Mochila a Jato Experimental"] = {
467294,
467295,
469806,
469807,
469809,
469820,
1216418,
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
["Use a Invenção!"] = {
467300,
},
["Evocação Espectral"] = {
467302,
467313,
},
["Rachadura Aberta!"] = {
467303,
1215801,
},
["[DNT] FX - Hype Hustle!"] = {
467305,
},
["Chute do Vento Veloz"] = {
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
["Alimentar a Rainha"] = {
467314,
},
["[DNT] Debug - Blaring Drop"] = {
467315,
},
["Potencialização Jade"] = {
467316,
467317,
},
["Retroalimentação Incorpórea"] = {
467319,
},
["[DNT]Alveria STOP PLEASE"] = {
467322,
},
["[DNT]Alveria CALM YOURSELF"] = {
467323,
},
["Suplício Fantasmagórico"] = {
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
["Latas"] = {
467371,
467372,
1230346,
},
["[DNT] Forging Hammer"] = {
467377,
},
["Colocar Isca Caótica"] = {
467384,
},
["Caixa de Ferramentas Terrana"] = {
467392,
},
["Explosão do Chefe do Caos"] = {
467393,
},
["Planagob"] = {
467395,
},
["[DNT] Battlefield Creature LOD Cover Spell"] = {
467396,
},
["Banimento Premente"] = {
467397,
467433,
467434,
467517,
473681,
},
["[DNT] Demon"] = {
467402,
},
["Rastrear o Sinal"] = {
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
["Espreitador Capturado"] = {
467420,
},
["Creeper Lasso: Area Trigger Dummy"] = {
467421,
},
["Laço de Rastejante: Feitiço de Interação"] = {
467429,
},
["[DNT] Abandoned"] = {
467435,
},
["Outro Pouso Feliz"] = {
467436,
467438,
467439,
467462,
},
["[DNT] Scenario Completed Aura"] = {
467440,
},
["Sapatos de Cimento"] = {
467441,
1219399,
1219400,
},
["Sem Cho"] = {
467455,
},
["[DNT] Scenario - Show Player Score"] = {
467456,
},
["Anéis de Fogo"] = {
467458,
467463,
467464,
},
["Evocar Imersobô 7001"] = {
467465,
467470,
},
["Dr. Mirabela"] = {
467469,
467485,
1215637,
},
["Iupiii!"] = {
467481,
},
["Caixa de Cristal Arathi"] = {
467490,
},
["Limpeza Piratástica"] = {
467496,
467618,
1220433,
},
["Destruição em Massa"] = {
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
["Esmagamento Sônico"] = {
467501,
467510,
467560,
467564,
467565,
},
["Pintador de Alvo N.U.C.L.E.A.R."] = {
467516,
471518,
},
["Proteção do Éter"] = {
467521,
},
["Escala Descendente"] = {
467537,
467580,
467583,
467584,
467991,
467992,
473260,
1217928,
},
["Caminho da Usina Hidráulica"] = {
467546,
},
["Caminho da Refinaria de Azerita"] = {
467553,
467555,
},
["[DNT]Ping Faerin Soldier and Beggar (LAG)"] = {
467556,
},
["[DNT]Ping Faerin Sermon"] = {
467557,
},
["Dínamo"] = {
467558,
},
["[DNT] Anima Echo w/ Sparkles"] = {
467569,
},
["[DNT] Debug - Clear Mythic Shield"] = {
467573,
},
["Nuvem Repulsiva"] = {
467574,
467576,
},
["Estilhaço do Caos"] = {
467575,
},
["11.0.7 Área de Caos - Controle do Jogador - Tomar as Rédeas"] = {
467579,
},
["Estilhaço do Caos Volátil"] = {
467585,
467587,
},
["Posição de Bote"] = {
467589,
467593,
},
["Iniciar Elfos"] = {
467590,
467591,
467592,
1214128,
1229053,
1285851,
},
["Detonação de Estilhaço do Caos"] = {
467594,
},
["Pisada do Zumbi"] = {
467596,
467597,
},
["Tocha de Umbraforja"] = {
467601,
467607,
467622,
},
["Canhão de Som"] = {
467602,
467606,
467615,
469380,
},
["[DNT] Laser Temp Cosmetics"] = {
467610,
},
["Barreira da Mente"] = {
467616,
},
["[DNT] Spellvis for Scent Trail"] = {
467617,
},
["[DNT] End of Any Story"] = {
467625,
},
["Pronto para Rasgar"] = {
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
["Visão do Aéter"] = {
467633,
467634,
467636,
},
["Dobrar a Aposta"] = {
467635,
1216565,
1216569,
},
["Braseiro de Umbraforja"] = {
467640,
467643,
467645,
467649,
469950,
},
["Sinos que dobram"] = {
467644,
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
["Repulsão de Alerta"] = {
467662,
},
["Alerta do Coletor"] = {
467664,
},
["Indumentária: Armadura de Tecido do Aspirante Carmesim"] = {
467668,
},
["Indumentária: Armadura de Couro do Aspirante Carmesim"] = {
467669,
},
["Indumentária: Armadura de Malha do Aspirante Carmesim"] = {
467670,
},
["Indumentária: Armadura de Placa do Aspirante Carmesim"] = {
467671,
},
["Indumentária: Armadura de Cavaleiro da Morte do Gladiador Carmesim"] = {
467672,
},
["Indumentária: Armadura de Caçador de Demônios do Gladiador Carmesim"] = {
467673,
},
["Indumentária: Armadura de Druida do Gladiador Carmesim"] = {
467674,
},
["Indumentária: Armadura de Conjurante do Gladiador Carmesim"] = {
467675,
},
["Indumentária: Armadura de Caçador do Gladiador Carmesim"] = {
467676,
},
["Indumentária: Armadura de Mago do Gladiador Carmesim"] = {
467677,
},
["Indumentária: Armadura de Monge do Gladiador Carmesim"] = {
467678,
},
["Indumentária: Armadura de Paladino do Gladiador Carmesim"] = {
467679,
},
["Indumentária: Armadura de Sacerdote do Gladiador Carmesim"] = {
467680,
},
["Indumentária: Armadura de Ladino do Gladiador Carmesim"] = {
467681,
},
["Indumentária: Armadura de Xamã do Gladiador Carmesim"] = {
467682,
},
["Indumentária: Armadura de Bruxo do Gladiador Carmesim"] = {
467683,
},
["Indumentária: Armadura de Guerreiro do Gladiador Carmesim"] = {
467684,
},
["Indumentária de Elite: Armadura de Cavaleiro da Morte do Gladiador Carmesim"] = {
467685,
},
["Indumentária de Elite: Armadura de Caçador de Demônios do Gladiador Carmesim"] = {
467686,
},
["Indumentária de Elite: Armadura de Druida do Gladiador Carmesim"] = {
467687,
},
["Indumentária de Elite: Armadura de Conjurante do Gladiador Carmesim"] = {
467688,
},
["Indumentária de Elite: Armadura de Caçador do Gladiador Carmesim"] = {
467689,
},
["Indumentária de Elite: Armadura de Mago do Gladiador Carmesim"] = {
467690,
},
["Indumentária de Elite: Armadura de Monge do Gladiador Carmesim"] = {
467691,
},
["Indumentária de Elite: Armadura de Paladino do Gladiador Carmesim"] = {
467692,
},
["Indumentária de Elite: Armadura de Sacerdote do Gladiador Carmesim"] = {
467693,
},
["Indumentária de Elite: Armadura de Ladino do Gladiador Carmesim"] = {
467694,
},
["Indumentária de Elite: Armadura de Xamã do Gladiador Carmesim"] = {
467695,
},
["Indumentária de Elite: Armadura de Bruxo do Gladiador Carmesim"] = {
467696,
},
["Indumentária de Elite: Armadura de Guerreiro do Gladiador Carmesim"] = {
467697,
},
["Arsenal: Armas do Aspirante Carmesim"] = {
467698,
},
["Arsenal: Armas do Gladiador Carmesim"] = {
467699,
},
["Arsenal de Elite: Armas do Gladiador Carmesim"] = {
467700,
},
["Traje Mecatrônico ZX-11100"] = {
467705,
},
["[DNT]Refuge Point Entrance Kill Credit"] = {
467707,
},
["Lapada Doída"] = {
467709,
},
["[DNT]Aelthayste Walk Event"] = {
467710,
},
["Golpe Íntegro"] = {
467717,
},
["Flechas Sinistras"] = {
467718,
467749,
},
["Linha do Mecalango"] = {
467734,
467744,
},
["Canonizado"] = {
467750,
467759,
467761,
},
["Acionar Máquina Toupeira"] = {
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
["Lanterna do Vraikal Desgarrado"] = {
467767,
472360,
},
["[DNT] Debug - Spawn TRAP (Half Power)"] = {
467770,
},
["Vigor Virtuoso"] = {
467771,
},
["Novo Companheiro de Imersão"] = {
467772,
},
["Perseguição Devotada"] = {
467773,
467779,
467780,
1224540,
1224541,
},
["Soqueira Incandescente do Capo"] = {
467774,
473626,
},
["Equipe Flarendo"] = {
467775,
1221293,
},
["Tá Feito!"] = {
467776,
},
["Equipe Torq"] = {
467783,
1221300,
},
["Sobrecarregar Pilar"] = {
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
["Linha do Gorila"] = {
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
["Teleporte: Usina Hidráulica"] = {
467798,
},
["Incinerator"] = {
467802,
467811,
467817,
467822,
},
["Evocar Arraia de Mana"] = {
467806,
},
["Definir Mapa da Pedra-chave: Operação: Comporta"] = {
467808,
},
["[DNT] Lorewalking Teleport to Freehold"] = {
467812,
},
["Arremetida Interceptadora"] = {
467815,
1277785,
},
["[Do not Use][DNT]Chase"] = {
467816,
},
["[DNT] Lorewalking Teleport to Vol'dun"] = {
467825,
},
["11.0.7 Área de Caos - Imobilizar"] = {
467838,
},
["Summon Golem[DNT]"] = {
467842,
},
["[DNT] Echo Area Visual"] = {
467843,
},
["[DNT] Summon Xal'atath"] = {
467850,
},
["Segurando uma Bomba do Caos"] = {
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
["Retomar as Rédeas"] = {
467857,
467859,
},
["Lava-tudo Primavera"] = {
467860,
467865,
467872,
467874,
467979,
467984,
},
["Guerra de Comida"] = {
467862,
467876,
},
["Rebolado"] = {
467867,
467977,
467980,
},
["Armadilha dos Filhos do Deserto"] = {
467869,
},
["[DNT] Kill Guard"] = {
467878,
},
["[DNT] Arcane Shot Cosmetic - Impact"] = {
467881,
},
["Chamar Morto-vivo"] = {
467886,
468018,
468022,
},
["Nham-nham"] = {
467887,
},
["Investida Penitente"] = {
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
["Antorus, o Trono Ardente"] = {
467894,
},
["Zona Antigravidade"] = {
467895,
467898,
},
["Corda de Arco de Ébano"] = {
467897,
},
["Maior Fã de Flarendo"] = {
467901,
},
["Maior Fã de Torq"] = {
467903,
},
["APRIMORAR"] = {
467904,
467905,
},
["Caos Supurante"] = {
467907,
},
["Pólvora Sinistra"] = {
467911,
467912,
467913,
467914,
467922,
472084,
},
["Encharcado de Veneno"] = {
467918,
},
["Baú do Carango"] = {
467920,
},
["Dever Reavivado"] = {
467921,
467932,
467933,
},
["Dissipar Fissura do Caos"] = {
467923,
},
["Energização Ativa"] = {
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
["Água Reforçante"] = {
467931,
},
["Tempestade Purificante"] = {
467935,
468546,
},
["Mecalango Derrotado"] = {
467940,
},
["Indumentária: Armadura de Tecido do Aspirante Obsidiano"] = {
467943,
},
["Indumentária: Armadura de Couro do Aspirante Obsidiano"] = {
467944,
},
["Indumentária: Armadura de Malha do Aspirante Obsidiano"] = {
467945,
},
["Indumentária: Armadura de Placa do Aspirante Obsidiano"] = {
467946,
},
["Indumentária: Armadura de Cavaleiro da Morte do Gladiador Obsidiano"] = {
467947,
},
["Indumentária: Armadura de Caçador de Demônios do Gladiador Obsidiano"] = {
467948,
},
["Indumentária: Armadura de Druida do Gladiador Obsidiano"] = {
467949,
},
["Indumentária: Armadura de Conjurante do Gladiador Obsidiano"] = {
467950,
},
["Indumentária: Armadura de Caçador do Gladiador Obsidiano"] = {
467951,
},
["Indumentária: Armadura de Mago do Gladiador Obsidiano"] = {
467952,
},
["Indumentária: Armadura de Monge do Gladiador Obsidiano"] = {
467953,
},
["Indumentária: Armadura de Paladino do Gladiador Obsidiano"] = {
467954,
},
["Indumentária: Armadura de Sacerdote do Gladiador Obsidiano"] = {
467955,
},
["Indumentária: Armadura de Ladino do Gladiador Obsidiano"] = {
467956,
},
["Indumentária: Armadura de Xamã do Gladiador Obsidiano"] = {
467957,
},
["Indumentária: Armadura de Bruxo do Gladiador Obsidiano"] = {
467958,
},
["Indumentária: Armadura de Guerreiro do Gladiador Obsidiano"] = {
467959,
},
["Indumentária de Elite: Armadura de Cavaleiro da Morte do Gladiador Obsidiano"] = {
467960,
},
["Indumentária de Elite: Armadura de Caçador de Demônios do Gladiador Obsidiano"] = {
467961,
},
["Indumentária de Elite: Armadura de Druida do Gladiador Obsidiano"] = {
467962,
},
["Indumentária de Elite: Armadura de Conjurante do Gladiador Obsidiano"] = {
467963,
},
["Indumentária de Elite: Armadura de Caçador do Gladiador Obsidiano"] = {
467964,
},
["Indumentária de Elite: Armadura de Mago do Gladiador Obsidiano"] = {
467965,
},
["Indumentária de Elite: Armadura de Monge do Gladiador Obsidiano"] = {
467966,
},
["Indumentária de Elite: Armadura de Paladino do Gladiador Obsidiano"] = {
467967,
},
["Indumentária de Elite: Armadura de Sacerdote do Gladiador Obsidiano"] = {
467968,
},
["Indumentária de Elite: Armadura de Ladino do Gladiador Obsidiano"] = {
467969,
},
["Indumentária de Elite: Armadura de Xamã do Gladiador Obsidiano"] = {
467970,
},
["Indumentária de Elite: Armadura de Bruxo do Gladiador Obsidiano"] = {
467971,
},
["Indumentária de Elite: Armadura de Guerreiro do Gladiador Obsidiano"] = {
467972,
},
["Arsenal: Armas do Gladiador Obsidiano"] = {
467973,
467974,
},
["s[DNT] chloe movement force test"] = {
467981,
},
["Resgatando Juiz Landro"] = {
467985,
467986,
468007,
468010,
1223583,
},
["Disfarce de Gângster da Inframina"] = {
467987,
},
["[DNT] Codex Spawn Cosmetic Visual"] = {
467989,
},
["Gorila Derrotado"] = {
467993,
},
["Investida Borbulhante"] = {
468002,
},
["[DNT] Sonic Screen FX"] = {
468004,
470394,
},
["[INUTILIZAR]Arremessar Machado"] = {
468005,
468024,
468032,
},
["Arsenal de Elite: Armas do Gladiador Obsidiano"] = {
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
["Míssil Amarrado nas Costas"] = {
468016,
},
["Runa Tempestuosa do Lança-runa"] = {
468033,
472636,
472637,
},
["Orbe do Singramares Ondanegra"] = {
468034,
472336,
472337,
},
["Caveira de Pirata Amaldiçoado"] = {
468035,
472228,
472232,
},
["[DNT] Chromie Stabilize Codex"] = {
468036,
},
["Algibeira Triunfante de Brasões da Inframina Entalhados"] = {
468040,
},
["Ping Bees (DNT)"] = {
468042,
},
["[DNT] Chromie Maintains Codex: Chromie"] = {
468043,
},
["Pacote Comemorativo de Brasões da Inframina Rúnicos"] = {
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
["Sinal de Convocação"] = {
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
["Arpéu Goblínico"] = {
468063,
468064,
},
["Mecaímã da Lixomestra"] = {
468068,
},
["Para o Alto e Avante"] = {
468073,
},
["Salto do Zepelim"] = {
468081,
},
["[DNT] Send Event - Q02 Accepted"] = {
468082,
},
["[DNT] Beckon"] = {
468083,
},
["Indumentária: Armadura de Tecido do Aspirante Verdejante"] = {
468085,
},
["Indumentária: Armadura de Couro do Aspirante Verdejante"] = {
468086,
},
["Indumentária: Armadura de Malha do Aspirante Verdejante"] = {
468087,
},
["Indumentária: Armadura de Placa do Aspirante Verdejante"] = {
468088,
},
["Indumentária: Armadura de Cavaleiro da Morte do Gladiador Verdejante"] = {
468089,
},
["Indumentária: Armadura de Caçador de Demônios do Gladiador Verdejante"] = {
468090,
},
["Indumentária: Armadura de Druida do Gladiador Verdejante"] = {
468091,
},
["Indumentária: Armadura de Conjurante do Gladiador Verdejante"] = {
468092,
},
["Indumentária: Armadura de Caçador do Gladiador Verdejante"] = {
468093,
},
["Indumentária: Armadura de Mago do Gladiador Verdejante"] = {
468094,
},
["Indumentária: Armadura de Monge do Gladiador Verdejante"] = {
468095,
},
["Indumentária: Armadura de Paladino do Gladiador Verdejante"] = {
468096,
},
["Indumentária: Armadura de Sacerdote do Gladiador Verdejante"] = {
468097,
},
["Indumentária: Armadura de Ladino do Gladiador Verdejante"] = {
468098,
},
["Indumentária: Armadura de Xamã do Gladiador Verdejante"] = {
468099,
},
["Indumentária: Armadura de Bruxo do Gladiador Verdejante"] = {
468100,
},
["Indumentária: Armadura de Guerreiro do Gladiador Verdejante"] = {
468101,
},
["Indumentária de Elite: Armadura de Cavaleiro da Morte do Gladiador Verdejante"] = {
468102,
},
["Indumentária de Elite: Armadura de Caçador de Demônios do Gladiador Verdejante"] = {
468103,
},
["Indumentária de Elite: Armadura de Druida do Gladiador Verdejante"] = {
468104,
},
["Indumentária de Elite: Armadura de Conjurante do Gladiador Verdejante"] = {
468105,
},
["Indumentária de Elite: Armadura de Caçador do Gladiador Verdejante"] = {
468106,
},
["Indumentária de Elite: Armadura de Mago do Gladiador Verdejante"] = {
468107,
},
["Indumentária de Elite: Armadura de Monge do Gladiador Verdejante"] = {
468108,
},
["Indumentária de Elite: Armadura de Paladino do Gladiador Verdejante"] = {
468109,
},
["Indumentária de Elite: Armadura de Sacerdote do Gladiador Verdejante"] = {
468110,
},
["Indumentária de Elite: Armadura de Ladino do Gladiador Verdejante"] = {
468111,
},
["Indumentária de Elite: Armadura de Xamã do Gladiador Verdejante"] = {
468112,
},
["Indumentária de Elite: Armadura de Bruxo do Gladiador Verdejante"] = {
468113,
},
["Indumentária de Elite: Armadura de Guerreiro do Gladiador Verdejante"] = {
468114,
},
["Arsenal: Armas do Gladiador Verdejante"] = {
468115,
468116,
},
["Arsenal de Elite: Armas do Gladiador Verdejante"] = {
468117,
},
["Ecos Ressonantes"] = {
468119,
468120,
472714,
1213814,
1218694,
1221441,
},
["Perdido em Pensamentos"] = {
468122,
1293351,
},
["Fazer Uma Pergunta"] = {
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
["Dodói Ardido"] = {
468145,
},
["Bolsa de Brasões da Inframina Desgastados"] = {
468148,
},
["[DNT] Ping Duelist Boss"] = {
468150,
},
["Algibeira de Brasões da Inframina Entalhados"] = {
468151,
474279,
},
["Pacote de Brasões da Inframina Rúnicos"] = {
468153,
},
["Aglomerado Glorioso de Brasões da Inframina Dourados"] = {
468158,
},
["11.1 UM - LS03 - Q02 - Alley -> Vendor Full Path Version"] = {
468160,
},
["11.1 UM - LS03 - Q02 - CREDIT: Rat Underground Travel"] = {
468161,
},
["Machado do Leviatã"] = {
468162,
473656,
},
["Generic - Alpha 0% - No Aggro (30s) [DNT]"] = {
468163,
},
["Entregar Escritura do Gallagio"] = {
468171,
470946,
},
["Impacto de Chumbo Grosso"] = {
468173,
468176,
468933,
},
["[DNT] Summon Voidfire"] = {
468178,
},
["Virar Paçoca"] = {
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
["Que Tique-taque É Esse?"] = {
468193,
},
["Repulsão Veicular"] = {
468203,
},
["Cobra Celeste Lenhosa"] = {
468205,
},
["Fogo Incendiário"] = {
468207,
468214,
468216,
468223,
468486,
468487,
468489,
468490,
},
["Vulnerabilidade Detectada"] = {
468210,
1213370,
1213371,
1213372,
},
["[DNT]Zeppelin"] = {
468212,
},
["Usando Invenção"] = {
468213,
},
["Cobrinha Celeste Lenhosa"] = {
468228,
},
["Corte de Preços"] = {
468229,
},
["Surto Submerso"] = {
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
["Verificar Localização"] = {
468243,
468244,
468419,
468420,
468423,
468424,
},
["Procurando Novo Local para a Colmeia"] = {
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
["Barragem!"] = {
468276,
468608,
},
["Bota os Pés para Cima!"] = {
468290,
},
["Cadeira de Praia Confortável"] = {
468291,
},
["Rústico"] = {
468292,
},
["[DNT] Pillow"] = {
468296,
},
["Determinação de Azeroth"] = {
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
["Benevolência do Lata-de-peixe"] = {
468311,
},
["\"Applied Mixology\" - Finalize the concoction - Kill Credit with Label - Azerite Powder [DNT]"] = {
468313,
},
["\"Applied Mixology\" - Use Azerite Powder Controller [DNT]"] = {
468319,
},
["Sifoneira de Karazhan"] = {
468338,
},
["Vasculhando o Pacote..."] = {
468340,
},
["[DNT] Hey Everyone"] = {
468346,
},
["Tapete de Feititrama Encantado"] = {
468353,
},
["Hackeamento Mental"] = {
468355,
},
["\"Applied Mixology\" - Use Mana Cell Energy Controller [DNT]"] = {
468356,
},
["\"Applied Mixology\" - Use Void Essence Controller [DNT]"] = {
468357,
},
["Ativando Fissura"] = {
468366,
},
["Marca do Caçado"] = {
468370,
468371,
},
["Pilotar Cadeira"] = {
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
["Cena: O Mensageiro"] = {
468390,
},
["Agulheiro"] = {
468392,
},
["[DNT] Subwoofer Visual State"] = {
468396,
},
["Queen's Guardian [DNT]"] = {
468402,
468403,
},
["Empalamento Brutal"] = {
468405,
},
["Atualização da Rainha"] = {
468406,
468410,
},
["Ping na Rainha"] = {
468413,
},
["Impacto Eólico com Mira Certeira"] = {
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
["Mira Certeira do Patrulheiro"] = {
468426,
},
["Barril de Mercadorias"] = {
468432,
468437,
472292,
},
["Vento Corrente"] = {
468439,
468440,
468442,
471805,
1213229,
1213233,
1279961,
1279996,
},
["Au! Au!"] = {
468449,
},
["Além da Tumba"] = {
468450,
1289360,
},
["Sacrário da Dominação"] = {
468451,
},
["Carregar o Fardo"] = {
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
["Fazendo Bebida Energética Nova"] = {
468496,
},
["[DNT] Floating Book Aura"] = {
468497,
},
["Prova do Machado"] = {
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
["Açoite Miásmico"] = {
468518,
},
["\"Applied Mixology\" - Mana Cell Energy Use Visual [DNT]"] = {
468519,
},
["Tempestade Vorticial"] = {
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
["Prestes a Estourar"] = {
468549,
},
["[DNT] Trading Post Traker - Anniversary Title Obtained"] = {
468550,
},
["Evocar Andarilho Imaterial"] = {
468551,
},
["Duro de matar"] = {
468565,
},
["Esperança Forjada"] = {
468566,
},
["Ataque com Ferrovil"] = {
468569,
},
["Arauto das Tempestades"] = {
468571,
},
["Desastre Planejado"] = {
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
["[DNT] Quest End/Abandoned"] = {
468582,
},
["[DNT] Cone Slash"] = {
468583,
},
["Açoite Potencializador"] = {
468585,
},
["[DNT] Trading Post Tracker - HS Game Complete"] = {
468586,
},
["Maldição Naga"] = {
468589,
},
["[DNT] Darkfuse Demolitionist Cosmetic"] = {
468599,
},
["Escombros da Barragem"] = {
468604,
468606,
},
["Glifo de Palma do Tigre"] = {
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
["Centelha Saltitante"] = {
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
["Rugido Desafiador"] = {
468617,
},
["Corte Maior"] = {
468623,
},
["Rasgo Maior"] = {
468624,
},
["Conduíte Carregado"] = {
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
["Fio de Alarme dos Filhos do Deserto"] = {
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
["Desarmando Fio de Alarme"] = {
468650,
},
["Bombardeio de Sangue Negro"] = {
468651,
470302,
},
["Indicando"] = {
468652,
},
["[DNT]Summon Keets"] = {
468657,
},
["Chacina Elemental"] = {
468658,
468660,
472312,
},
["[DNT]Keets Explsion"] = {
468662,
},
["Calamidade Elemental"] = {
468663,
468665,
},
["[DNT]Keets Explosion Do Not Use"] = {
468664,
},
["[DNT]Explosion Effect"] = {
468669,
},
["Timer"] = {
468673,
},
["Abismo Rocha Negra (Raide Normal)"] = {
468675,
468676,
},
["Estouranguejo"] = {
468679,
468680,
},
["[DNT] Attune Explode"] = {
468681,
},
["Examinador de Cristais Fortalecido"] = {
468682,
471161,
},
["Chave de Boca Bumerangue"] = {
468691,
},
["Dinamite Ferro Negro"] = {
468692,
468795,
468796,
},
["Destruição Descontrolada"] = {
468694,
469708,
},
["Aljava de Couro de Cobra"] = {
468695,
},
["[DNT]Darkfuse Smuggler Attack"] = {
468699,
},
["Acertos Serpentinos"] = {
468701,
1282710,
},
["[DNT] Can See Renzik and Gazlowe End Loc 2"] = {
468702,
},
["Ritmo de Serpente"] = {
468703,
},
["Benção de Serpente"] = {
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
["Visgo Grudentinho Nojentinho"] = {
468716,
468721,
},
["Ignição Astral"] = {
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
["Plantar Carga de Cequatrum"] = {
468724,
468726,
},
["Carga de Cequatrum"] = {
468727,
},
["Mag Toma a Frente"] = {
468728,
},
["Batida Pegajosa"] = {
468730,
468734,
},
["[DNT] Summon Gold-Crazed Creatures"] = {
468731,
},
["Abrir Baú de Achados e Perdidos"] = {
468732,
},
["Trompa da Ruína do Martelo"] = {
468739,
},
["[DNT] Push Loot: Lost & Found Chest"] = {
468742,
},
["Estrelas Rodopiantes"] = {
468743,
},
["[DNT] Ping Vrykul Area Trigger"] = {
468744,
},
["Força Cristalina"] = {
468745,
},
["Bazooka Visual (DNT)"] = {
468752,
},
["[DNT] Crystalline Zap Visual"] = {
468753,
},
["Raio Cristalino"] = {
468754,
},
["Explosão de Bazuca"] = {
468755,
468756,
1225223,
},
["Bazooka Ping (DNT)"] = {
468760,
},
["Pisão Respingante"] = {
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
["Guila Toma a Frente"] = {
468794,
},
["Faixa Verde"] = {
468797,
},
["Trapaceando"] = {
468801,
},
["Agitação Viscosa"] = {
468803,
},
["[DNT] Ride Mana Ray"] = {
468804,
470256,
},
["Questão de Honra"] = {
468809,
},
["Gigafulminação"] = {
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
["Pelos Ares"] = {
468814,
},
["[DNT] Ping Duelists"] = {
468819,
},
["[DNT] Ping Duelists - On Death/Leave Combat"] = {
468821,
},
["Virar Sombra"] = {
468827,
},
["[DNT] Kill Credit: Open Chest"] = {
468834,
},
["[DNT]Q02 Turn In Proxy Convo"] = {
468835,
},
["Centelhas Saltitantes"] = {
468841,
468846,
},
["Cheer on Cast [DNT]"] = {
468847,
},
["Refresquinho"] = {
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
["L-E-Vador DeLuxe"] = {
468868,
},
["[DNT] Use Spring Taxi"] = {
468870,
468871,
},
["Asfalto Vermelho"] = {
468872,
469794,
469829,
1263617,
},
["Summon Vrykul [DNT]"] = {
468876,
469366,
},
["Tiro da Desgraça Dupla"] = {
468877,
469490,
469491,
469601,
1220398,
1220399,
1220447,
1223085,
},
["Xal'atath teleporting"] = {
468878,
},
["Tremor e Supressão"] = {
468886,
468907,
468920,
470656,
},
["\"Market Research\" - Hips Stand and Drink [DNT]"] = {
468905,
},
["Despertar Memórico"] = {
468906,
1217307,
},
["[DNT]Summon 3 Minus Slimes"] = {
468910,
},
["[DNT]Summon Random Slimes"] = {
468911,
},
["Estoura-tímpano"] = {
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
["Ordem Inflexível"] = {
468931,
468935,
},
["Bofetada com Chave de Boca"] = {
468932,
},
["Cogumelo Anélion"] = {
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
["SILÊNCIO!"] = {
468940,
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
["Olhar para Baixo"] = {
468957,
},
["Bola Mágica"] = {
468958,
468968,
468970,
473032,
473040,
},
["Impacto Astronômico"] = {
468960,
},
["Cosmetic - Void Beam"] = {
468961,
},
["[Do not use][DNT]Ferocious Slam"] = {
468972,
},
["Berserk [DNT]"] = {
468973,
},
["Desfazer Formação"] = {
468979,
468989,
468991,
468995,
470973,
},
["Decibéis Ensurdecedores"] = {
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
["Canos Ruidosos"] = {
469001,
469002,
},
["Canhão da Guarda Sombria"] = {
469003,
},
["Granizo de Estrelas"] = {
469004,
},
["[DNT] Remove Item: Jade Amulet"] = {
469007,
},
["Esquife da Guarda Sombria"] = {
469011,
},
["[DNT] Remove Item: Potion Bottle"] = {
469013,
},
["Ralia Busca-sonho"] = {
469014,
},
["Manter Recrutador dos Ingredientes"] = {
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
["Sinfonia de Gritos"] = {
469030,
},
["Mirada do Terror"] = {
469031,
469032,
},
["Palavra Sombria: Ansiedade"] = {
469034,
469099,
469035,
471266,
471268,
},
["Pavor Crescente"] = {
469038,
},
["Espasmo de Pânico"] = {
469039,
},
["[DNT] Echo Surveyor Blastoff"] = {
469040,
},
["Tortura Agonizante"] = {
469041,
469074,
469108,
469117,
469124,
},
["[DNT] Interrupt Proc"] = {
469042,
},
["Apply Goblin Mask [DNT]"] = {
469044,
},
["Título da Celebração Bronze: Prospector do Núcleo Derretido"] = {
469046,
},
["Título da Celebração Bronze: Graduado de Karazhan"] = {
469048,
},
["[DNT] Board Game Cosmetic"] = {
469050,
},
["On Quest Accept - Alleria Windrunner"] = {
469071,
},
["Sombras Congeladas"] = {
469072,
},
["Enjoo de Radiação"] = {
469076,
},
["[DNT] Battlefield Explosion - Trigger Random Explosion"] = {
469078,
},
["[DNT] Battlefield Explosion - 001"] = {
469089,
},
["Proteção Luminosa"] = {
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
["Runa Vraikal"] = {
469109,
469111,
},
["[DNT] Battlefield Explosion - 005"] = {
469116,
},
["[DNT]Q09 Proxy Convo"] = {
469118,
},
["Sonzeira de Arrepiar"] = {
469119,
},
["Ausência Cristalina"] = {
469120,
},
["[DNT] Chromie Transforms"] = {
469125,
},
["Power Acorde"] = {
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
["Destroços Mecânicos"] = {
469192,
},
["Etiqueta de Foguete Destruidor J-16"] = {
469196,
},
["[DNT]Q013 Turn In Proxy Convo"] = {
469197,
},
["Foguete Destruidor J-16"] = {
469200,
469281,
469282,
},
["Sucata do Alto!"] = {
469205,
469408,
},
["[DNT]Chain Beam"] = {
469207,
},
["Clavada Brutal"] = {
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
["Arremesso da Amostra"] = {
469242,
469243,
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
["Cartas"] = {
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
["Sacrifício Digno"] = {
469279,
469283,
},
["Gigabobinas"] = {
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
["Summon Hyena - Sound Only"] = {
469291,
},
["Summon T0 Slime (3) [DNT]"] = {
469292,
},
["Summon T1 Slime (1) [DNT]"] = {
469294,
},
["Controles Sabotados"] = {
469297,
1220669,
1220848,
},
["Summon Corpse Bird - Sound Only"] = {
469298,
},
["Corcel da Liberdade"] = {
469304,
},
["Carregando Fogos de Artifício"] = {
469307,
},
["[DNT] Combat Role Unset"] = {
469310,
},
["[DNT] No Curio Selected"] = {
469315,
},
["Lutar Contra o Mal"] = {
469317,
},
["Labareda Expurgante"] = {
469318,
469572,
},
["Veículo de Fogos de Artifício"] = {
469319,
},
["Proteção Íntegra"] = {
469321,
},
["Semblante da Luz"] = {
469325,
},
["Ingredient A - Visuals"] = {
469336,
},
["Cinzagris Imbuído"] = {
469338,
},
["Machado Envolto em Teias"] = {
469339,
},
["Reverberação Estilhaçante"] = {
469340,
},
["Machado do Guarda-tumba"] = {
469341,
},
["Nenúfar Opalino"] = {
469342,
},
["Pérola de Jade"] = {
469343,
},
["Trovão Derretido"] = {
469344,
469346,
1220842,
},
["[DNT] Shadowcrown Suicide Spell"] = {
469354,
},
["Gigabomba"] = {
469359,
469361,
1218983,
1218984,
1226627,
},
["Gigabomba Carregada"] = {
469360,
469362,
469373,
469390,
469395,
1218500,
},
["Jogar Gigabomba"] = {
469363,
471592,
1226597,
1226633,
1226634,
},
["[DNT] Trigger on Missile"] = {
469367,
},
["I'm Dead !(DNT)"] = {
469368,
},
["Transportando a Bombabola!"] = {
469381,
469412,
},
["Empurrar Bombabola"] = {
469383,
1225112,
1225119,
1225120,
1225121,
},
["Gigabomba Transportada"] = {
469387,
},
["Ferida Perfurante"] = {
469391,
469393,
},
["Grave Potente"] = {
469392,
},
["11.1 Undermine - WQ - Simple 07 - Bilgewater - Credit and Aura Remove [DNT]"] = {
469394,
},
["Return Boomball - COSMETIC"] = {
469398,
},
["Reverberação Improvisada"] = {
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
["GigaBUM!"] = {
469404,
1223905,
},
["Alô!"] = {
469405,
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
["Esporas Divinas"] = {
469409,
},
["Justa Recompensa"] = {
469411,
469413,
},
["Portaluz"] = {
469416,
469421,
},
["[DNT] Tracking Quest: Learn Where Cooktholomew Bunked from Kelsey"] = {
469419,
},
["[DNT] Tracking Quest: Learn Where Cooktholomew Bunked from Mrs.G"] = {
469423,
},
["Remover Fantasia"] = {
469424,
},
["Onda Ressoante"] = {
469425,
469426,
469427,
470964,
471221,
},
["Ondas Ressoantes"] = {
469429,
},
["Zéfiro de Circe"] = {
469431,
470168,
},
["[DNT] Cosmetic - Emote Reading Book [5sec]"] = {
469432,
},
["[DNT] Force Kelsey Yance: Read a Book"] = {
469438,
},
["Guarda Inspirado"] = {
469439,
},
["Alívio Sagrado"] = {
469445,
},
["Égide Absoluta"] = {
469447,
},
["PH.Cone"] = {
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
["Tiro de Mestre Sombrio"] = {
469473,
469474,
469594,
469595,
469625,
},
["Recôndito Divino"] = {
469476,
},
["[DNT] Low Breath Warning"] = {
469477,
},
["Garras Lodosas"] = {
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
["Aura de Caverna"] = {
469498,
469500,
},
["Talho Íntegro"] = {
469564,
469568,
},
["[DNT] Hammering"] = {
469565,
469567,
1260350,
},
["Passagem de Som"] = {
469573,
469631,
},
["[DNT][DNT] Random Teleport"] = {
469574,
},
["Inhyldir, a Amaldiçoada"] = {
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
["Ciclones Flamejantes"] = {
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
["Presa Sombria"] = {
469610,
},
["Estandarte dos Algari Temperado"] = {
469612,
},
["Estandarte dos Algari Precioso"] = {
469613,
},
["Estandarte dos Algari Desatado"] = {
469614,
},
["Estandarte dos Algari [Série]"] = {
469615,
},
["Estandarte Prestigioso do Campeão Forjado"] = {
469616,
},
["Estandarte Prestigioso do Campeão Precioso"] = {
469617,
},
["Estandarte Prestigioso do Campeão Astral"] = {
469618,
},
["Estandarte Prestigioso do Campeão [Série]"] = {
469619,
},
["Sombra Rastejante"] = {
469620,
},
["Carregar Miniamplificador"] = {
469639,
},
["Soltar Miniamplificador"] = {
469640,
469641,
},
["Teste de Armas"] = {
469645,
},
["Fúria de Orweyna"] = {
469649,
469747,
469810,
473911,
473952,
473968,
},
["Excesso de Hype..."] = {
469650,
469662,
1218045,
},
["Raízes Destrutivas"] = {
469654,
},
["Progresso da Poção"] = {
469655,
},
["Remove a Stack [DNT]"] = {
469656,
1270698,
1270777,
},
["Indumentária: Paramentos do Mesmerizador de Gelarra"] = {
469657,
},
["Loriga do Berserker de Jotunheim"] = {
469658,
},
["Loriga da Mortífera Ymarjar"] = {
469659,
},
["Indumentária: Kit do Batedor Brunnhildar"] = {
469660,
},
["Indumentária: Ornamentos do Espreitador Drakkari"] = {
469661,
},
["Indumentária: Vestimenta do Bruxo da Lua Negra"] = {
469663,
},
["Indumentária: Indumentária do Sacerdote Auchenai"] = {
469664,
},
["Indumentária: Indumentária do Anacoreta de Telhamat"] = {
469665,
},
["Indumentária: Equipamento de Batalha do Místico Punho de Pedra"] = {
469666,
},
["Indumentária: Equipamento de Batalha do Reparador Cenariano"] = {
469667,
},
["Eco Distorcido"] = {
469671,
469705,
},
["[DNT] Brawl Aura"] = {
469693,
},
["Atirar Cerveja"] = {
469694,
469695,
},
["[DNT]Stomp Termite"] = {
469696,
},
["[DNT]Termite Aura"] = {
469697,
},
["Temperado em Batalha"] = {
469701,
469703,
469704,
469814,
469822,
},
["Ponto de Agarre"] = {
469702,
},
["Queima Descontrolada"] = {
469715,
469719,
},
["[DNT] Invisible Vehicle"] = {
469720,
},
["Refluxo"] = {
469721,
469811,
469812,
1271740,
},
["Torrente Mental"] = {
469722,
469723,
469724,
},
["Gigacontroles"] = {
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
["Segurando Rojão"] = {
469749,
},
["Ingrediente Necessário!"] = {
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
["Magma Cauterizante"] = {
469765,
},
["Detonação da Gigabomba"] = {
469767,
469795,
469808,
},
["Coração de Pétror"] = {
469768,
},
["Força Ferrenha"] = {
469769,
},
["Chamado Abençoado"] = {
469770,
},
["Líder de Ofensiva"] = {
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
["Pela Aliança"] = {
469801,
472307,
1267100,
},
["Areia de Bolso"] = {
469802,
},
["Arroto Bolhoso"] = {
469816,
469818,
},
["Cataplum"] = {
469824,
},
["[DNT] Blood Stain Visual"] = {
469826,
},
["Transcrevendo Dados Científicos"] = {
469827,
},
["Presença na História - História 01"] = {
469830,
},
["Megabarragem de Lava"] = {
469833,
469835,
469842,
469851,
469864,
},
["Hipnotizado!"] = {
469834,
472298,
472299,
1218351,
},
["Anim Replacement - WAWalk over Walk"] = {
469836,
},
["Presença na História - História 02"] = {
469837,
},
["Presença na História - História 03"] = {
469838,
},
["[DNT]Gryphon Visual Spell"] = {
469839,
},
["Customspell02 > Customspell04 [DNT]"] = {
469844,
},
["Sentinela - Coruja - Dissolver"] = {
469845,
},
["Sentinela - Coruja - Esclarecer"] = {
469846,
},
["[DNT] Debug"] = {
469852,
},
["|cffFFD200Soltar Vela"] = {
469853,
},
["|cffFFD200Soltar Totem do Ar"] = {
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
["Abismo Rocha Negra (Raide LR)"] = {
469866,
469867,
469868,
},
["Ofensiva do Retalhador"] = {
469870,
},
["Pulso de Raio"] = {
469871,
},
["Voo Estável Rápido"] = {
469875,
},
["Escamas Farpadas"] = {
469880,
},
["Fogo Refinador"] = {
469882,
469883,
},
["Repreensão Autoritária"] = {
469886,
},
["Olho de Kezan"] = {
469888,
469889,
},
["Estilhaço de Fogofrio"] = {
469890,
},
["Nivelamento de Terra"] = {
469894,
},
["[DNT] Crystalline Charge Visual"] = {
469896,
},
["Carga Cristalina"] = {
469897,
},
["Fome Vil"] = {
469898,
},
["Descarte de Sucata"] = {
469900,
469901,
},
["[DNT] FX"] = {
469902,
},
["Arisco"] = {
469903,
},
["Caixa de Câmbio de Golem"] = {
469915,
},
["Runa do Chamado de Droga-rel"] = {
469922,
},
["[DNT] Fireworks"] = {
469923,
},
["Emboscada Fantasma"] = {
469924,
},
["Inimigo de Ferro Derretido"] = {
469933,
},
["Golpe de Magma"] = {
469934,
469935,
},
["Báculo-guia da Sabedoria"] = {
469936,
},
["Guiado pelo Acerto Crítico"] = {
469937,
},
["Guiado pela Aceleração"] = {
469938,
},
["Guiado pela Maestria"] = {
469941,
},
["Guiado pela Versatilidade"] = {
469942,
471531,
},
["Graça Persistente"] = {
469945,
469946,
469947,
469948,
},
["[DNT] Barge Interact"] = {
469949,
},
["[DNT] General Angerforge"] = {
469953,
},
["Infuso em Raio"] = {
469956,
},
["<DNT> Tier 2 Set"] = {
469958,
},
["[DNT]Teleport Void Fragment"] = {
469960,
469961,
},
["Fraturado"] = {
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
["Na Labuta"] = {
469977,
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
["Barreira Arrasa-quarteirão"] = {
469981,
472481,
1214843,
1214850,
1215504,
},
["[DNT]Rouse Worker"] = {
469983,
},
["Pelagem Endurecida da Tormenta"] = {
469989,
},
["[DNT][DNT] Select Scenario Step"] = {
470000,
},
["Borrifo Tropical"] = {
470008,
},
["Chute Heroico"] = {
470013,
},
["Evocar Subwoofer"] = {
470019,
},
["Feitiço Exclusivo"] = {
470021,
},
["[DNT] Dawnbreaker Interior Player Remover"] = {
470023,
470030,
},
["Pisada Ecoante"] = {
470025,
473689,
},
["Cipó Esganavalha"] = {
470038,
470039,
470041,
470043,
472794,
472819,
472858,
473508,
},
["Murro de Cristal"] = {
470040,
},
["Grande Botão Vermelho de Torq"] = {
470042,
470286,
},
["Periodic Check (DNT)"] = {
470045,
},
["Energy to 0 [DNT]"] = {
470048,
},
["D.A.E."] = {
470055,
},
["Labareda Voltaica"] = {
470057,
1259101,
},
["Fortificar"] = {
470062,
},
["Água Coalescente"] = {
470076,
470077,
},
["[DNT] Crash - Fade to Black"] = {
470083,
},
["[DNT] Phase Transition Cover"] = {
470084,
},
["Marcando Cartela de Bingo"] = {
470086,
},
["Poça de Ouro Derretido"] = {
470088,
470089,
1218432,
},
["Dupla Dividida"] = {
470090,
470091,
},
["[DNT] Reliquary Cosmetic Attachment"] = {
470093,
},
["Protótipo Instável"] = {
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
["Quebrando o Controle"] = {
470110,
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
["Espada e Escudo de Brinquedo."] = {
470119,
},
["Glaive de Guerra de Azzinoth"] = {
470130,
},
["[DNT]Flag Tracking Quest - Unexploded Firework"] = {
470133,
},
["Entregar Jornal"] = {
470135,
470139,
},
["Virtude Descendente"] = {
470137,
470138,
},
["Informed Citizen - Name Override [DNT]"] = {
470140,
},
["Cosmetic - Reading Scroll, Upper Only"] = {
470141,
},
["Caneca"] = {
470142,
},
["Serrinha"] = {
470143,
},
["Malinformed Citizen - Name Override [DNT]"] = {
470145,
},
["[DNT] Lightning Teleport Visual"] = {
470148,
},
["Abocanhado"] = {
470154,
},
["[DNT] Teleport to Ground"] = {
470155,
},
["Ferimento Repulsivo"] = {
470159,
},
["Infusão de Magma"] = {
470164,
},
["Superenergizado"] = {
470167,
},
["Ladrões da Sirena"] = {
470169,
},
["Asas da Sirena"] = {
470170,
},
["Esquadrão de Bombas"] = {
470172,
473075,
473077,
473078,
},
["[DNT]Flag Tracking Quest - Inert Plunger Activated"] = {
470174,
},
["Canal das Marés"] = {
470178,
},
["Tormenta Irrompente"] = {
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
["Bênção do Habitante do Mar"] = {
470197,
},
["Pulgas de Fogo"] = {
470200,
470209,
470228,
},
["Amarra Chocante"] = {
470202,
},
["Arremessar Magma"] = {
470210,
},
["Calor Corrosivo"] = {
470211,
},
["Projétil Mágico"] = {
470215,
},
["Jugo Lancinante"] = {
470217,
},
["Loucura Sussurrante"] = {
470221,
},
["Queimadura de Chama Sombria"] = {
470225,
},
["Magma Herético"] = {
470227,
},
["Canal de Lava Sombria"] = {
470229,
},
["Mensagem Divina"] = {
470231,
},
["Bird Purchase Event [DNT]"] = {
470232,
},
["Rede Aguanegra"] = {
470236,
},
["Creme para Pulgas"] = {
470238,
},
["Aeronau Arathi"] = {
470239,
},
["Evocar Incendiários"] = {
470244,
},
["Bagunça!"] = {
470248,
470251,
470252,
470253,
470254,
},
["[DNT] Empowering Visual"] = {
470249,
},
["Soco Frenético"] = {
470250,
},
["Dor Causada pela Visão"] = {
470255,
},
["[DNT] Cosmetics"] = {
470268,
},
["[DNT] Teleport to Store Location"] = {
470275,
},
["Gosma Negra"] = {
470276,
},
["[DNT] Q04a+b Complete Conv"] = {
470278,
},
["[DNT] Interact Condition Test Spell"] = {
470281,
},
["Evocar Chifre do Mar"] = {
470282,
470283,
},
["[DNT] Interact Condition Test Interaction Spell"] = {
470285,
},
["Seta de Lodo"] = {
470290,
1215414,
},
["Passo da Gorja"] = {
470291,
470292,
470293,
},
["[DNT] Intimidation"] = {
470299,
},
["Giro do Enxame"] = {
470303,
},
["[DNT] Trigger Aura"] = {
470304,
},
["Extração Forçada"] = {
470308,
470321,
},
["Servindo Comida"] = {
470309,
470311,
},
["Controlador de Uso de Barril de Creme para Pulgas"] = {
470313,
},
["Contador de Uso de Barril de Creme para Pulgas"] = {
470315,
},
["Combina-runas Ametista não Desvendado"] = {
470322,
},
["Para Trás"] = {
470323,
470333,
471872,
471892,
471929,
1213798,
1213799,
},
["Óbito Explosivo"] = {
470330,
},
["Entocamento Frenético"] = {
470335,
470336,
470339,
470357,
},
["Cancel Serving Food [DNT]"] = {
470342,
},
["Supercarregador"] = {
470347,
},
["Surto Esmagador"] = {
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
["Esfera d'Água"] = {
470371,
470372,
1293208,
1293209,
},
["Bate-estaca de Lixo"] = {
470382,
470384,
470385,
470393,
470906,
},
["Guinchado Alarmante"] = {
470397,
},
["Apertando botões!"] = {
470404,
},
["Cidadão Liberto"] = {
470407,
},
["Excavating [DNT]"] = {
470408,
470571,
},
["Posando para Pintura"] = {
470410,
},
["Cosmetic - Explode, then Burn (Small) [DNT]"] = {
470413,
},
["Elemental de Destaque Assistido"] = {
470418,
},
["Destaque do Raio"] = {
470419,
},
["Destaque da Cadeia de Raios"] = {
470420,
},
["Destaque do Choque Flamejante"] = {
470421,
},
["Destaque do Estouro de Lava"] = {
470422,
},
["Destaque do Choque Terreno"] = {
470423,
},
["Destaque do Terremoto"] = {
470424,
},
["Destaque do Guardião da Tempestade"] = {
470425,
},
["Destaque do Elemental da Tempestade"] = {
470426,
},
["Destaque da Ascendência"] = {
470427,
},
["Blood Visual [DNT]"] = {
470428,
},
["Evocar Zoatroides"] = {
470429,
470430,
470580,
},
["EXP Jornada do Imersor"] = {
470431,
1258137,
1309854,
},
["Conversação"] = {
470432,
},
["Última Etapa da Entrega"] = {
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
["Compactar Lixo"] = {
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
["Caçando com uma Raposa"] = {
470461,
470463,
470482,
},
["Desmontar Armadura"] = {
470464,
470465,
},
["Remontar Armadura"] = {
470467,
},
["[DNT] Wind Effect"] = {
470470,
},
["Golpe do Fogo Sagrado"] = {
470471,
},
["Penitência Calcinante"] = {
470472,
},
["Golpe Enredante"] = {
470473,
},
["Amarra Grudenta"] = {
470474,
},
["[DNT] Cancel All Barge Auras"] = {
470476,
},
["Corrosão Ácida"] = {
470477,
},
["[DNT] Trading Post Kill Credit"] = {
470485,
},
["Arremesso Perverso"] = {
470489,
},
["Tempestades Implacáveis"] = {
470490,
470491,
},
["Distribuir Sub-bombas"] = {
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
["Guardião Resplandecente"] = {
470511,
},
["Deixar a Tempestade"] = {
470514,
470530,
471413,
},
["Teia Aprisionante"] = {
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
["Triangular o Sinal"] = {
470520,
1219637,
1219638,
},
["Sair da Tempestade"] = {
470521,
1216157,
},
["Virou o Tempo"] = {
470523,
},
["Hunt Cancel [DNT]"] = {
470524,
},
["[DNT] Luke Geoset Change Test"] = {
470531,
},
["Suzi Fresaprego"] = {
470533,
},
["Channel: Earth Beam to Target [DNT]"] = {
470539,
},
["Folha Gêmea"] = {
470540,
},
["Ping Renzik [DNT]"] = {
470544,
},
["Recomposição Rápida Aprimorada"] = {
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
["Surto Renovador"] = {
470562,
},
["Controlar Mina"] = {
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
["Estouro de Fogofrio"] = {
470596,
},
["Palavra Sombria: Necrose"] = {
470599,
470600,
470601,
470625,
},
["Necrose Perene"] = {
470603,
},
["Infusão Radiante"] = {
470605,
470606,
470607,
470623,
},
["Queimadura Radiante"] = {
470608,
},
["Grito de Ruptura Mental"] = {
470609,
470610,
470611,
470615,
470616,
470617,
470618,
470619,
470620,
},
["Desaparecimento Periódico de Objeto do Jogo"] = {
470622,
},
["Necrose Pustulenta"] = {
470624,
},
["Espinhos Arcanos"] = {
470628,
},
["Adaga Calcinante"] = {
470634,
470636,
},
["Salva Vulcânica"] = {
470649,
470650,
470651,
470652,
},
["Choque Magmático"] = {
470658,
},
["Indução Forçada"] = {
470668,
},
["Caixa de Câmbio Goblínica"] = {
470673,
},
["Mecanonúcleo Goblínico"] = {
470674,
},
["Nublacuca Supremo Deluxe"] = {
470675,
},
["[DNT] Detective Vision Test"] = {
470681,
},
["[DNT] Detective Vision Target"] = {
470682,
},
["Impacto Flamejante de Grachama"] = {
470684,
},
["Mecadisparada"] = {
470686,
470691,
470693,
470695,
},
["Evocar Lacaio do Caos Aprisionado"] = {
470689,
},
["Sequestro"] = {
470694,
},
["Incursão do Caos"] = {
470697,
},
["[DNT] Winner Name Callout"] = {
470699,
470822,
},
["Projétil Centelhante"] = {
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
["Estilha Rebrilhante"] = {
470726,
},
["Difusor de Gás"] = {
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
["Feixe de Degelo"] = {
470760,
470761,
470794,
},
["Magibola"] = {
470762,
473034,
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
["Punhos de Jakamita"] = {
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
["Jakadentada"] = {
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
["Blablablá Entediante"] = {
470776,
470801,
},
["Alinhar Cristais"] = {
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
["Remover Citrino Cantante"] = {
470821,
},
["Gosma Tóxica"] = {
470831,
470839,
470843,
},
["Spawn cast [DNT]"] = {
470838,
},
["Salva de Baba"] = {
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
["Lança-sangue"] = {
470855,
473840,
1215532,
1215537,
},
["Phase Lock"] = {
470861,
470862,
},
["Remover Herói do Povo"] = {
470863,
},
["AI Say To Player (Override Points) to Demon Creator"] = {
470869,
},
["Goblin Work [DNT]"] = {
470870,
},
["Gancho Supurante"] = {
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
["Infestação de Pulgas"] = {
470877,
},
["Entrada Dramática"] = {
470878,
1251293,
1251350,
},
["Manto de Reshii"] = {
470879,
},
["Generic: Root Self for 10 Seconds (Hufton)"] = {
470880,
},
["Motor: Padrão Relé"] = {
470881,
},
["Motor: GNZ Aeromestre 9000"] = {
470882,
},
["Motor: G77C Ultra"] = {
470883,
},
["Abrir a Oficina"] = {
470884,
},
["Transition Start Spell [DNT]"] = {
470885,
},
["Manuseando Fogos de Artifício Extras"] = {
470888,
},
["[DNT] Forge Device"] = {
470893,
},
["<DNT> Area Trigger Visibility - O2a"] = {
470894,
},
["Desatando"] = {
470895,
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
["Golpes Fantasmas"] = {
470902,
470903,
1239906,
1239907,
},
["[DNT] Placed Crystal Scanner"] = {
470904,
},
["Fogos de Artifício Distribuídos"] = {
470905,
},
["Fuga da Prisão"] = {
470910,
},
["Registrando Documento"] = {
470911,
},
["Razeshi B."] = {
470914,
},
["Pacote de Jornais"] = {
470920,
},
["<DNT> Cancel Newspaper Delivery Aura"] = {
470921,
},
["Ping de Jornal Entregue"] = {
470922,
},
["Casco Explosivo"] = {
470925,
470930,
470953,
470954,
},
["Quebra Diária - Receptor da Nascente"] = {
470927,
1216902,
},
["Rodas: Pneus Roda-bem"] = {
470928,
},
["Rodas: Careca 22H"] = {
470929,
},
["Rodas: Avanço GE86"] = {
470931,
},
["Turbo: Pira-gás V0"] = {
470932,
},
["Coletar Escritura Registrada"] = {
470933,
},
["Turbo: Motorrotor"] = {
470934,
},
["Turbo: Fervivapor"] = {
470935,
},
["Superioridade Aérea"] = {
470937,
},
["Buzina Básica"] = {
470938,
},
["A Sirene"] = {
470939,
1223295,
},
["Orquestra Corneteira"] = {
470940,
1223299,
},
["Melodias Maníacas"] = {
470942,
1223296,
},
["Frenesi de Penas"] = {
470943,
},
["Aspecto da Hidra"] = {
470945,
},
["[DNT] Costumed"] = {
470951,
},
["Poder Dilacerante"] = {
470952,
},
["[DNT] Ice Rink"] = {
470956,
},
["[DNT] Scarab Gong Cooldown"] = {
470958,
},
["Clangor"] = {
470960,
},
["Pisada de Dragão"] = {
470967,
},
["Glifo de Familiar Arcano"] = {
470970,
470971,
},
["[DNT] Unbound Dissolve Out 2 sec"] = {
470972,
},
["<DNT> Learn Mount"] = {
470975,
},
["Eletroexplosão Sobrecarregada"] = {
470979,
},
["Flatulência Corrosiva"] = {
470981,
},
["Oficial do Departamento de Trânsito"] = {
470984,
},
["Ping de Colisão de Veículo"] = {
470985,
},
["[DNT] Void Heart Cosmetic"] = {
470987,
471158,
},
["<DNT> Cancel Vehicle Mod Aura"] = {
470991,
},
["Estabilizador do Biodomo"] = {
470993,
},
["Autorização da Escriba d'Alma"] = {
470996,
},
["[DNT] High Priest Cosmetic"] = {
470997,
},
["[DNT] High Priest Attach Cosmetic"] = {
470998,
},
["Alquimia de Midnight"] = {
471003,
471016,
},
["Ferraria de Midnight"] = {
471004,
471017,
},
["Culinária de Midnight"] = {
471005,
471018,
1257771,
},
["Encantamento de Midnight"] = {
471006,
471019,
},
["Engenharia de Midnight"] = {
471007,
471020,
},
["Pescaria de Midnight"] = {
471008,
471021,
1257770,
},
["Escrivania de Midnight"] = {
471010,
471025,
},
["Joalheria de Midnight"] = {
471011,
471026,
},
["Couraria de Midnight"] = {
471012,
471027,
},
["Mineração de Midnight"] = {
471013,
471028,
},
["Esfolamento de Midnight"] = {
471014,
471029,
},
["Alfaiataria de Midnight"] = {
471015,
471030,
},
["Herborismo de Midnight"] = {
471022,
},
["Act 2 - Q01 - K'aresh - Summoned Arator Guardian Aura [DNT]"] = {
471033,
},
["Act 2 - Q01 - Area - K'aresh - Summon Arator [DNT]"] = {
471035,
},
["Registrando Escritura"] = {
471049,
},
["Seguindo o Canto"] = {
471053,
471054,
471474,
},
["Luz-piloto do Flarendo"] = {
471057,
471142,
},
["Controle Remoto de Trincatraca"] = {
471058,
471059,
},
["Portal de K'areshi"] = {
471060,
471061,
471062,
},
["Vale Cada Níquel"] = {
471063,
},
["Highlight Blocker [DNT]"] = {
471065,
1229284,
},
["Ascendência Tradicional"] = {
471066,
},
["Glifo de Ascendência Tradicional"] = {
471067,
},
["[DNT] Dig Override"] = {
471068,
},
["[DNT] Crystal Scanner Missile"] = {
471069,
},
["Cachorro-bomba"] = {
471070,
471071,
471072,
},
["Armadilha de Caçador do Caos de Alleria"] = {
471079,
},
["Gorgolejo Extinto"] = {
471081,
471082,
},
["Atraca-calcanhar"] = {
471088,
471467,
471470,
471477,
},
["Equipar Vara de Pescar"] = {
471090,
},
["Destruição Gástrica"] = {
471091,
471093,
},
["<DNT> Arrow to Destination - T14 - O1"] = {
471092,
},
["Mascote 1"] = {
471094,
},
["Binoculars [DNT]"] = {
471095,
1228099,
1258397,
},
["Mascote 2"] = {
471099,
},
["Mascote 3"] = {
471100,
},
["[DNT] Root Cosmetic"] = {
471101,
},
["<DNT> Cancel Arrow to Destination - T14 - 01"] = {
471104,
},
["CANCELAR Mascote 1"] = {
471105,
},
["CANCELAR Mascote 2"] = {
471106,
},
["CANCELAR Mascote 3"] = {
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
["Gruncho"] = {
471121,
},
["[DNT] Push ActionSet O2c - Skedgit Cinderbangs"] = {
471122,
},
["Agente da Sirena"] = {
471123,
},
["Contrato: Cartéis da Inframina"] = {
471128,
471130,
471131,
471132,
},
["Ação de Limpeza do Personagem"] = {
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
["Apagando"] = {
471157,
},
["Alma Adoentada"] = {
471159,
},
["Act 2 - Q03 - Group Stealth 01 - Alleria's Stealth Area Trigger [DNT]"] = {
471171,
},
["(DNT) Lightning Beam"] = {
471172,
},
["Bargus Derruba Caverna"] = {
471173,
},
["[DNT] Rune VFX"] = {
471184,
},
["Uivando Horrivelmente"] = {
471187,
},
["Consertando a Bateria"] = {
471191,
1223933,
},
["Ladrão da Sirena"] = {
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
["Mega Ímã da Lixomestra"] = {
471211,
471212,
1219661,
1219662,
},
["Garrafada do Gallagio"] = {
471213,
471214,
},
["[DNT] Reshii Cloak Bark"] = {
471215,
},
["Complicaçãozinha"] = {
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
["Ao Aceitar Missão - Xal'atath"] = {
471220,
},
["Raio Penhalonga"] = {
471223,
},
["Canhão Giratório"] = {
471225,
1224669,
},
["[DNT] Capture Device - Impact"] = {
471230,
},
["Presa Elétrica"] = {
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
["Tempestade do Guardião"] = {
471240,
471241,
},
["Corre!"] = {
471242,
},
["Colher Sucata"] = {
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
["Tacada de Golfe"] = {
471256,
},
["Tiro de Alerta"] = {
471257,
},
["Com Defeito"] = {
471259,
474059,
},
["Antiaéreo do Caos"] = {
471262,
},
["Act 2 - Q03 - Spy on Shadowlord Vesheen - Kill Credit to Player Only [DNT]"] = {
471281,
},
["Garra Tocada pela Tempestade"] = {
471282,
},
["Act 2 - Q03 - Alleria's Void Portal - Teleport to Quest Completion [DNT]"] = {
471284,
},
["[DNT] Capture Device - Override Aura"] = {
471288,
},
["Mangual Grandioso"] = {
471293,
1232794,
},
["[DNT] Spellvis for Fireworks Hat"] = {
471297,
},
["Escaldador V2.0"] = {
471299,
471308,
},
["[DNT] Zuldazar To Undermine"] = {
471300,
},
["Metamorfose do Caos"] = {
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
["Agarrando-se Desesperadamente"] = {
471312,
471328,
},
["[DNT] Undermine to Ringing Deeps"] = {
471314,
1213682,
},
["Contaminação Torpe"] = {
471316,
473602,
},
["Mente de Aço 1"] = {
471317,
},
["Mente de Aço 2"] = {
471318,
},
["Mente de Aço 3"] = {
471320,
},
["Mente de Aço 4"] = {
471321,
},
["Mente de Aço 5"] = {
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
["PH.Arremessar Machado"] = {
471334,
},
["Instarbusto 9000"] = {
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
["No Alvo"] = {
471348,
474257,
},
["Diário de Pesca - Aprender - Peixinho \"Dourado\""] = {
471349,
},
["Ponta de Flecha de Obsidiana"] = {
471350,
},
["[DNT] Spellvis for Tub Fire"] = {
471353,
},
["Aprender Transmogrificação: Pá de Grumete"] = {
471354,
},
["Aprender Transmogrificação: Remo de Grumete"] = {
471356,
471357,
},
["Fúria Elétrica"] = {
471358,
471370,
},
["Peixinho \"Dourado\""] = {
471359,
},
["No Winner BCT [DNT]"] = {
471362,
},
["Inframina"] = {
471365,
},
["Corda de Arco Tênsil"] = {
471366,
},
["[DNT] Flag Tracking Quest - Simple 06 - Treasure Looted"] = {
471367,
},
["Troca de Peixinhos \"Dourados\" da Blair"] = {
471368,
},
["Detonação de Precisão"] = {
471369,
474199,
},
["Aprender Transmogrificação: Degolador Tempéstio do Senhor da Pilhagem"] = {
471377,
},
["Aprender Transmogrificação: Florete Tempéstio do Senhor da Pilhagem"] = {
471378,
},
["Aprender Transmogrificação: Alfanje Tempéstio do Senhor da Pilhagem"] = {
471379,
},
["Aprender Transmogrificação: Signo Tempéstio do Senhor da Pilhagem"] = {
471380,
},
["Aprender Transmogrificação: Canhão Portátil Tempéstio do Senhor da Pilhagem"] = {
471381,
},
["Pacote Preparado do Piloto de Teste"] = {
471383,
},
["Aprender Transmogrificação: Casquete Arrojado do Imediato"] = {
471384,
},
["Aprender Transmogrificação: Almofre Arrojado do Imediato"] = {
471385,
},
["Aprender Transmogrificação: Tricorne Tempéstio do Senhor da Pilhagem"] = {
471386,
},
["Aprender Transmogrificação: Tapa-olho Velho do Senhor da Pilhagem"] = {
471387,
},
["Aprender Transmogrificação: Chapéu Velho do Senhor da Pilhagem"] = {
471388,
},
["Aprender Transmogrificação: Espaldares Tempéstios do Senhor da Pilhagem"] = {
471389,
},
["Aprender Transmogrificação: Drapeado Tempéstio do Senhor da Pilhagem"] = {
471390,
},
["Aprender Transmogrificação: Colete Tempéstio do Senhor da Pilhagem"] = {
471391,
},
["Aprender Transmogrificação: Manilhas Tempéstias do Senhor da Pilhagem"] = {
471392,
},
["Aprender Transmogrificação: Afanadores Tempéstios do Senhor da Pilhagem"] = {
471393,
},
["Aprender Transmogrificação: Cilha Tempéstia do Senhor da Pilhagem"] = {
471395,
},
["Aprender Transmogrificação: Calçotes Tempéstios do Senhor da Pilhagem"] = {
471396,
},
["Aprender Transmogrificação: Raspadores de Lama Tempéstios do Senhor da Pilhagem"] = {
471397,
},
["Evocar Drone"] = {
471398,
1216105,
},
["Desastre Automotivo"] = {
471403,
471506,
471507,
471508,
471509,
471510,
471849,
471853,
},
["Pirata de Aguanegra"] = {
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
["Desaparecer Drone"] = {
471410,
},
["Arremessado pela Tempestade"] = {
471412,
},
["Garra Imbuída"] = {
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
["Revestimento Sombrio"] = {
471423,
1216557,
},
["Barragem Concentrada"] = {
471426,
},
["Otimização Aprimorada"] = {
471427,
},
["Precisão por Volume"] = {
471428,
},
["[DNT] Spellvis for Suspicious Book"] = {
471430,
},
["Channel: Broker Beam to Target [DNT]"] = {
471431,
1249241,
},
["[NYI] Nitro Boost"] = {
471448,
},
["Maldição da Legado Perdido"] = {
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
["Grelha de Fresaprego"] = {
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
["Estalachispa"] = {
471479,
473464,
},
["Aprender Feitiço: Estalachispa"] = {
471488,
},
["[DNT]Cosmic spawn missile"] = {
471489,
472796,
472826,
},
["Explosão de Flamaluz"] = {
471490,
},
["Proteção de Ursol"] = {
471491,
471492,
},
["Slime Bubble [DNT]"] = {
471496,
},
["Últimas Palavras"] = {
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
["Signo do Explorador"] = {
471521,
},
["Glifo de Ascendência Energética"] = {
471527,
},
["Ascendência Energética"] = {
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
["Abelhudo Oportuno"] = {
471538,
},
["Cancel Beam [DNT]"] = {
471539,
},
["Pote da Marra do Mag"] = {
471548,
474376,
},
["Lanterna Tremeluzente"] = {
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
["Mergulho Fásico"] = {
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
["Rei da Carnificina"] = {
471557,
1220677,
1220733,
},
["Leash Area Trigger [DNT]"] = {
471560,
},
["Thrayir, os Olhos da Sirena"] = {
471562,
},
["Rádio de Reverb"] = {
471567,
},
["Void Spark - Destroyed [DNT]"] = {
471569,
},
["[DNT]Player Ping"] = {
471581,
471582,
},
["Mobilizar Mecadrones"] = {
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
["Revolta!"] = {
471590,
},
["Enter Combat Phase [DNT]"] = {
471591,
},
["Cosmetic - Oily Smoke with Sparks (Chest)"] = {
471599,
},
["Expresso Altaforja"] = {
471605,
473705,
1293516,
},
["Mirada de Xal'atath"] = {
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
["Teleportar para Altaforja"] = {
471608,
},
["Disfarce de Corretor"] = {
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
["Rastreador de Morte do Chefe da Arena"] = {
471617,
},
["[DNT] Exhaust Vents Missiles"] = {
471618,
},
["Ímpeto da Tempestade"] = {
471620,
471621,
471622,
},
["Dummy Aura - Disable Costume VOs [DNT]"] = {
471624,
},
["Combo de Ataques"] = {
471633,
},
["Salva Celestial"] = {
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
["Infernizador 3000"] = {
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
["Transmitir Ordens"] = {
471652,
471659,
1216413,
},
["Poder de Escalada"] = {
471654,
},
["Iniciar Lich Rei"] = {
471655,
471656,
471657,
471658,
1214132,
1285800,
},
["Guarda Erguida"] = {
471660,
},
["Salva Prolongada"] = {
471663,
471670,
471674,
471677,
471678,
},
["Rápido como a Noite"] = {
471664,
471672,
472224,
472226,
472227,
},
["Ofensivo: Salva Celestial"] = {
471665,
},
["Membrana Viscosa"] = {
471669,
},
["Granada Carmesim"] = {
471671,
},
["Imunidade a Garra das Profundezas"] = {
471676,
},
["Marca de Portação de Ve'nari"] = {
471679,
1220617,
1224021,
1249518,
},
["Força das Profundezas"] = {
471681,
},
["On Quest Accept - Flying Segment"] = {
471686,
},
["Termocélula"] = {
471687,
471688,
},
["Usina de Energia"] = {
471689,
471690,
},
["Eletroscudo-3000"] = {
471692,
},
["Turbinar!"] = {
471693,
},
["Garragancho"] = {
471696,
},
["Aprender Feitiço: Garragancho"] = {
471697,
},
["Act 2 - Q07 - Summon Shadowlord Vesheen [DNT]"] = {
471700,
},
["Act 2 - Q07 - Summon Arator [DNT]"] = {
471702,
},
["Lança-foguetes Silenciado"] = {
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
["Recrescimento de Coral"] = {
471732,
},
["Algas Restaurativas"] = {
471733,
},
["[DNT] Test Sound Gold Bolt"] = {
471735,
},
["Atirar Alga"] = {
471736,
471738,
471739,
471740,
1217456,
},
["[DNT] Test Sound Gold Channel Omni"] = {
471737,
},
["Ar Marinho"] = {
471744,
},
["Aprender Feitiço: Crocolisco da Meia-noite do Senhor da Pilhagem"] = {
471747,
},
["Bateria Térmica"] = {
471749,
471856,
471869,
},
["Presente Portentoso"] = {
471751,
},
["Proteção do Imperador"] = {
471761,
},
["Indumentária: Armadura de Tecido do Aspirante Forjado"] = {
471764,
},
["Indumentária: Armadura de Couro do Aspirante Forjado"] = {
471765,
},
["Indumentária: Armadura de Malha do Aspirante Forjado"] = {
471766,
},
["Indumentária: Armadura de Placa do Aspirante Forjado"] = {
471767,
},
["Indumentária: Armadura de Cavaleiro da Morte do Gladiador Forjado"] = {
471768,
},
["Indumentária: Armadura de Caçador de Demônios do Gladiador Forjado"] = {
471769,
},
["Indumentária: Armadura de Druida do Gladiador Forjado"] = {
471770,
},
["Indumentária: Armadura de Conjurante do Gladiador Forjado"] = {
471771,
},
["Indumentária: Armadura de Caçador do Gladiador Forjado"] = {
471772,
},
["Indumentária: Armadura de Mago do Gladiador Forjado"] = {
471773,
},
["Indumentária: Armadura de Monge do Gladiador Forjado"] = {
471774,
},
["Indumentária: Armadura de Paladino do Gladiador Forjado"] = {
471775,
},
["Indumentária: Armadura de Sacerdote do Gladiador Forjado"] = {
471776,
},
["Indumentária: Armadura de Ladino do Gladiador Forjado"] = {
471777,
},
["Indumentária: Armadura de Xamã do Gladiador Forjado"] = {
471778,
},
["Indumentária: Armadura de Bruxo do Gladiador Forjado"] = {
471779,
},
["Indumentária: Armadura de Guerreiro do Gladiador Forjado"] = {
471780,
},
["Indumentária: Armadura de Cavaleiro da Morte do Gladiador Forjado de Elite"] = {
471781,
},
["Indumentária: Armadura de Caçador de Demônios do Gladiador Forjado de Elite"] = {
471782,
},
["Indumentária: Armadura de Druida do Gladiador Forjado de Elite"] = {
471783,
},
["Indumentária: Armadura de Conjurante do Gladiador Forjado de Elite"] = {
471784,
},
["Indumentária: Armadura de Caçador do Gladiador Forjado de Elite"] = {
471785,
},
["Indumentária: Armadura de Mago do Gladiador Forjado de Elite"] = {
471786,
},
["Indumentária: Armadura de Monge do Gladiador Forjado de Elite"] = {
471787,
},
["Indumentária: Armadura de Paladino do Gladiador Forjado de Elite"] = {
471788,
},
["Indumentária: Armadura de Sacerdote do Gladiador Forjado de Elite"] = {
471789,
},
["Indumentária: Armadura de Ladino do Gladiador Forjado de Elite"] = {
471790,
},
["Indumentária: Armadura de Xamã do Gladiador Forjado de Elite"] = {
471791,
},
["Indumentária: Armadura de Bruxo do Gladiador Forjado de Elite"] = {
471792,
},
["Indumentária: Armadura de Guerreiro do Gladiador Forjado de Elite"] = {
471793,
},
["Indumentária: Armadura de Tecido do Aspirante Precioso"] = {
471794,
},
["Indumentária: Armadura de Couro do Aspirante Precioso"] = {
471795,
},
["Indumentária: Armadura de Malha do Aspirante Precioso"] = {
471796,
},
["Parolo"] = {
471798,
473459,
},
["Aprender Feitiço: Parolo (Mascote)"] = {
471799,
},
["Tempos da Corrida: Pega do Pé-na-Tábua"] = {
471801,
},
["Tempos de Corrida: Férias no Ferro-velho"] = {
471802,
},
["Tempos da Corrida: Cruzeiro do Cassino"] = {
471803,
},
["Tempos da Corrida: Ataque Arenoso"] = {
471804,
},
["Flechas Turbulentas"] = {
471810,
472635,
474681,
1253977,
},
["Indumentária: Armadura de Placa do Aspirante Precioso"] = {
471812,
},
["Indumentária: Armadura de Cavaleiro da Morte do Gladiador Precioso"] = {
471813,
},
["Indumentária: Armadura de Caçador de Demônios do Gladiador Precioso"] = {
471814,
},
["Indumentária: Armadura de Druida do Gladiador Precioso"] = {
471815,
},
["Indumentária: Armadura de Conjurante do Gladiador Precioso"] = {
471816,
},
["Indumentária: Armadura de Caçador do Gladiador Precioso"] = {
471817,
},
["Indumentária: Armadura de Mago do Gladiador Precioso"] = {
471818,
},
["Indumentária: Armadura de Monge do Gladiador Precioso"] = {
471819,
},
["Indumentária: Armadura de Paladino do Gladiador Precioso"] = {
471820,
},
["Indumentária: Armadura de Sacerdote do Gladiador Precioso"] = {
471821,
},
["Indumentária: Armadura de Ladino do Gladiador Precioso"] = {
471822,
},
["Indumentária: Armadura de Xamã do Gladiador Precioso"] = {
471823,
},
["Indumentária: Armadura de Bruxo do Gladiador Precioso"] = {
471824,
},
["Indumentária: Armadura de Guerreiro do Gladiador Precioso"] = {
471825,
},
["Indumentária: Armadura de Cavaleiro da Morte do Gladiador Precioso de Elite"] = {
471826,
},
["Indumentária: Armadura de Caçador de Demônios do Gladiador Precioso de Elite"] = {
471827,
},
["Indumentária: Armadura de Druida do Gladiador Precioso de Elite"] = {
471828,
},
["Indumentária: Armadura de Conjurante do Gladiador Precioso de Elite"] = {
471829,
},
["Indumentária: Armadura de Caçador do Gladiador Precioso de Elite"] = {
471830,
},
["Indumentária: Armadura de Mago do Gladiador Precioso de Elite"] = {
471831,
},
["Indumentária: Armadura de Monge do Gladiador Precioso de Elite"] = {
471832,
},
["Indumentária: Armadura de Paladino do Gladiador Precioso de Elite"] = {
471833,
},
["Indumentária: Armadura de Sacerdote do Gladiador Precioso de Elite"] = {
471834,
},
["Indumentária: Armadura de Ladino do Gladiador Precioso de Elite"] = {
471835,
},
["Indumentária: Armadura de Xamã do Gladiador Precioso de Elite"] = {
471836,
},
["Indumentária: Armadura de Bruxo do Gladiador Precioso de Elite"] = {
471837,
},
["Indumentária: Armadura de Guerreiro do Gladiador Precioso de Elite"] = {
471838,
},
["Consertar Fiação"] = {
471841,
471845,
},
["Percolação Violenta"] = {
471843,
471846,
471847,
471850,
471854,
471855,
471857,
},
["Drenando Memórias"] = {
471859,
},
["On Quest Accept - Ch2 - start"] = {
471866,
},
["RP Cena 0002 Conversa"] = {
471871,
},
["[DNT] Inspect Crystal"] = {
471873,
},
["Emerge VFX"] = {
471874,
},
["Uivo do Líder da Alcateia"] = {
471876,
471877,
471878,
472324,
472325,
1223786,
},
["RP Cena Sem Cassino Selvagem"] = {
471880,
},
["Grito da Mantícora"] = {
471881,
1222271,
},
["RP Cena Caminho Errado Conversa"] = {
471883,
471884,
471885,
471886,
471887,
471888,
},
["RP Cena 0003 Conversa"] = {
471890,
},
["Modificador de Escala 95-105%"] = {
471891,
},
["Rato Astuto"] = {
471893,
},
["Rato de Laboratório"] = {
471895,
},
["Rato Encharcado de Ácido"] = {
471896,
},
["Baratoupeira"] = {
471897,
},
["Restos Alquímicos"] = {
471898,
1221526,
},
["Cascrec"] = {
471899,
},
["Quatro-olhos"] = {
471900,
},
["Kaska"] = {
471901,
},
["Encarregada"] = {
471902,
},
["Risadinha"] = {
471903,
},
["Throw Junk [DNT]"] = {
471905,
},
["Sucata com Potencial"] = {
471906,
},
["Vira-lata"] = {
471907,
},
["Caranguejo da Empreendimentos"] = {
471908,
},
["Caranguejo Cascabomba"] = {
471909,
},
["Caranguejo da Caverna"] = {
471910,
},
["Jakaranguejo"] = {
471911,
},
["Sapo Tropical"] = {
471912,
},
["Nada Além de Lixo"] = {
471913,
},
["Caranguejo Cascapálida"] = {
471917,
},
["Punho a Jato"] = {
471918,
},
["Barriqueiro de Aguanegra"] = {
471920,
},
["Prata da Casa da Empreendimentos"] = {
471921,
},
["Sr. IMERSOR"] = {
471922,
1213429,
},
["Sapador de Uso Pessoal"] = {
471923,
},
["Funcionário Exemplar de Bondebico"] = {
471924,
},
["Cata-lixo de Borraquilha"] = {
471925,
},
["Cano Vazante"] = {
471928,
473212,
},
["Borrifo Dissolvente"] = {
471931,
473328,
},
["Azucrinante V2"] = {
471932,
},
["Flarendo Diminuto"] = {
471933,
},
["Galobô Verde-limão"] = {
471934,
},
["Megameca-gorila"] = {
471935,
},
["Ultrapula EX"] = {
471937,
},
["Mecassauro Carmesim"] = {
471939,
},
["Professor Murro"] = {
471940,
},
["Mecasquilo"] = {
471941,
},
["Mecassauro Quebraondas"] = {
471942,
},
["Coaxatron Impulsionado por Mola"] = {
471943,
},
["Mecassauro Viridiano"] = {
471944,
},
["Torq Minúsculo"] = {
471945,
},
["Pintinho de Ferro"] = {
471946,
},
["Crocolopulência"] = {
471948,
},
["RP Cena 0004 Conversa"] = {
471949,
},
["RP Cena 0005 Conversa"] = {
471950,
},
["Chamas Viajantes"] = {
471953,
471957,
471992,
474731,
1223999,
},
["RP Cena 0006 Conversa"] = {
471955,
},
["RP Cena Metade Conversa"] = {
471956,
},
["RP Cena 0007 Conversa"] = {
471958,
471989,
},
["Indumentária: Armadura de Tecido do Aspirante Astral"] = {
471959,
},
["Indumentária: Armadura de Couro do Aspirante Astral"] = {
471960,
},
["Indumentária: Armadura de Malha do Aspirante Astral"] = {
471961,
},
["Indumentária: Armadura de Placa do Aspirante Astral"] = {
471962,
},
["Indumentária: Armadura de Cavaleiro da Morte do Gladiador Astral"] = {
471963,
},
["Indumentária: Armadura de Caçador de Demônios do Gladiador Astral"] = {
471964,
},
["Indumentária: Armadura de Druida do Gladiador Astral"] = {
471965,
},
["Indumentária: Armadura de Conjurante do Gladiador Astral"] = {
471966,
},
["Indumentária: Armadura de Caçador do Gladiador Astral"] = {
471967,
},
["Indumentária: Armadura de Mago do Gladiador Astral"] = {
471968,
},
["Indumentária: Armadura de Monge do Gladiador Astral"] = {
471969,
},
["Indumentária: Armadura de Paladino do Gladiador Astral"] = {
471970,
},
["Indumentária: Armadura de Sacerdote do Gladiador Astral"] = {
471971,
},
["Indumentária: Armadura de Ladino do Gladiador Astral"] = {
471972,
},
["Indumentária: Armadura de Xamã do Gladiador Astral"] = {
471973,
},
["Indumentária: Armadura de Bruxo do Gladiador Astral"] = {
471974,
},
["Indumentária: Armadura de Guerreiro do Gladiador Astral"] = {
471975,
},
["Indumentária: Armadura de Cavaleiro da Morte do Gladiador Astral de Elite"] = {
471976,
},
["Indumentária: Armadura de Caçador de Demônios do Gladiador Astral de Elite"] = {
471977,
},
["Indumentária: Armadura de Druida do Gladiador Astral de Elite"] = {
471978,
},
["Indumentária: Armadura de Conjurante do Gladiador Astral de Elite"] = {
471979,
},
["Indumentária: Armadura de Caçador do Gladiador Astral de Elite"] = {
471980,
},
["Indumentária: Armadura de Mago do Gladiador Astral de Elite"] = {
471981,
},
["Indumentária: Armadura de Monge do Gladiador Astral de Elite"] = {
471982,
},
["Indumentária: Armadura de Paladino do Gladiador Astral de Elite"] = {
471983,
},
["Indumentária: Armadura de Sacerdote do Gladiador Astral de Elite"] = {
471984,
},
["Indumentária: Armadura de Ladino do Gladiador Astral de Elite"] = {
471985,
},
["Indumentária: Armadura de Xamã do Gladiador Astral de Elite"] = {
471986,
},
["Indumentária: Armadura de Bruxo do Gladiador Astral de Elite"] = {
471987,
},
["Indumentária: Armadura de Guerreiro do Gladiador Astral de Elite"] = {
471988,
},
["Evocação do Urso"] = {
471990,
471993,
1225858,
},
["RP Cena 0008 Conversa"] = {
471991,
},
["RP Cena 0009 Conversa"] = {
471994,
},
["Mordida de Dente de Ouro"] = {
471996,
472069,
},
["Luz e Sombra"] = {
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
["RP Cena 0010 Conversa"] = {
472007,
},
["RP Cena 0011 Conversa"] = {
472008,
},
["Arsenal: Armas do Aspirante Forjado"] = {
472010,
},
["Arsenal: Armas do Gladiador Forjado"] = {
472011,
},
["Arsenal: Armas do Gladiador Forjado de Elite"] = {
472012,
},
["Arsenal: Armas do Aspirante Precioso"] = {
472013,
},
["Arsenal: Armas do Gladiador Precioso"] = {
472014,
},
["Arsenal: Armas do Gladiador Precioso de Elite"] = {
472015,
},
["RP Cena 0012 Conversa"] = {
472016,
},
["Reserva da Inframina"] = {
472017,
},
["Glutonaria Energética"] = {
472019,
},
["Arsenal: Armas do Aspirante Astral"] = {
472021,
},
["Arsenal: Armas do Gladiador Astral"] = {
472022,
},
["Arsenal: Armas do Gladiador Astral de Elite"] = {
472023,
},
["RP Cena 0013 Conversa"] = {
472024,
},
["RP Cena 0014 Conversa"] = {
472025,
},
["Void Spark - Complete [DNT]"] = {
472026,
},
["RP Cena 0015 Conversa"] = {
472027,
},
["Sangue-Sai"] = {
472028,
472177,
472179,
472183,
472193,
472203,
1219478,
1222347,
},
["RP Cena 0016 Conversa"] = {
472029,
},
["RP Cena 0017 Conversa"] = {
472033,
},
["RP Cena 0018 Conversa"] = {
472034,
},
["RP Cena 0019 Conversa"] = {
472037,
},
["[DNT] Xal'aport on Player"] = {
472040,
},
["[Do not use][DNT]Intrepid Strike"] = {
472055,
},
["Calor e Caos"] = {
472056,
472057,
},
["Runas Canoras"] = {
472065,
},
["Travado: Choque"] = {
472075,
},
["Travados: Moeda e Bomba"] = {
472076,
},
["Aceleração Instável"] = {
472077,
472085,
472086,
},
["Travado: Chamas"] = {
472078,
},
["Travado: Moeda"] = {
472079,
},
["Travado: Bomba"] = {
472080,
},
["Travados: Moeda e Choque"] = {
472082,
},
["Travados: Chamas e Bomba"] = {
472083,
},
["Travados: Chamas e Moeda"] = {
472087,
},
["Travados: Choque e Bomba"] = {
472088,
},
["Travados: Choque e Chamas"] = {
472089,
},
["Erguer Esqueletos"] = {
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
["Chefe Goblin"] = {
472100,
472101,
1216936,
},
["Sem Travamento"] = {
472123,
},
["Turbodreno 5000"] = {
472125,
472127,
472350,
472580,
},
["Propensão Singular para a Sanidade 3"] = {
472152,
},
["O Balaço"] = {
472153,
472169,
1322569,
},
["Commanding Roar [PH]"] = {
472155,
},
["Morcevil do Gladiador Astral"] = {
472157,
},
["Propensão Singular para a Sanidade 2"] = {
472160,
},
["Mente Expansiva 2"] = {
472163,
},
["Mente Expansiva 3"] = {
472164,
},
["Pulso Mental"] = {
472165,
},
["Sobrecarga do Campo de Sucata 9001"] = {
472167,
},
["[DNT] Ping Bargus"] = {
472168,
472690,
},
["Recarregando Campo de Sucata 9001"] = {
472170,
472171,
},
["Sobrecarga Iminente do Campo de Sucata 9001"] = {
472172,
},
["[DNT] Awaken Construct"] = {
472176,
},
["Quebrando a Determinação de Vesheen"] = {
472192,
},
["Manchinhas"] = {
472194,
},
["Lançado pela Tempestade"] = {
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
["Instalar Robô-içador"] = {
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
["Módulo de Realocamento"] = {
472219,
1215463,
1217281,
},
["Malevolência Virulenta"] = {
472220,
472222,
1221259,
1221791,
},
["Totem da Água Incompleto de Almada"] = {
472221,
},
["Malevolência Galvanizada"] = {
472223,
472225,
1221256,
1221790,
},
["Totem da Terra Novo de Almada"] = {
472230,
},
["Fornalha de Queima Explosiva"] = {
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
["Fortalecendo Alleria"] = {
472240,
},
["[DNT] - disable flying"] = {
472249,
},
["Fortalecer Alleria"] = {
472250,
},
["Poluentes em Quarentena"] = {
472251,
472252,
},
["Lançador Lunar"] = {
472253,
},
["add decor item test"] = {
472255,
},
["Totem do Fogo Consertado de Almada"] = {
472260,
},
["Sobreviver à Tempestade do Caos!"] = {
472262,
},
["Act 2 - Q08 - Void storm survived 04 - Trigger Spell on Missile Impact [DNT]"] = {
472268,
1221323,
},
["Act 2 - Q08 - Void storm survived 06 - Kill Credit with Label to Player Only [DNT]"] = {
472272,
},
["Reforçar Armadura"] = {
472273,
},
["Carregando Despoluidor"] = {
472275,
},
["Jogar Despoluidor"] = {
472276,
},
["[DNT] Raz'ida CDI change"] = {
472278,
},
["Stomp Trigger [DNT]"] = {
472279,
472280,
},
["Carregando Poluentes"] = {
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
["Empolgação"] = {
472291,
1214164,
},
["Ignição Espocante"] = {
472295,
472296,
472297,
472306,
1214687,
1218338,
},
["Ícone de Chamas"] = {
472308,
},
["Ícone de Moeda"] = {
472309,
},
["Ícone de Bomba"] = {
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
["Ajudar Arator"] = {
472318,
},
["Imersões de 11.0 - Nerubiana01 - Goblin Preso se Debatendo (Hufton)"] = {
472319,
},
["Veterano de Altaforja"] = {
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
["Resistindo ao Poder de Vesheen"] = {
472328,
472344,
},
["Ataque Ressentido"] = {
472329,
},
["Terreno Inspecionado"] = {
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
["Choque e Bomba"] = {
472346,
472347,
473030,
473140,
473141,
},
["Equipamento Pacifista"] = {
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
["Evocações Atrozes"] = {
472352,
},
["Procissão Divina"] = {
472361,
},
["Ponto de Vista do Brann"] = {
472362,
472422,
472964,
},
["[DNT] Unseeming Shift - +5 Stacks"] = {
472363,
},
["Saia Daí!"] = {
472365,
},
["Não Pise nas Teias"] = {
472366,
},
["Act 2 - Q08 - Arator Halfway to Shadowlord Vesheen 02 - Conversation [DNT]"] = {
472367,
},
["Jãozinho Manda-muito"] = {
472369,
},
["Totem do Ar Superutilizado de Almada"] = {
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
["Pausar História"] = {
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
["Surto Condutor"] = {
472389,
},
["Holding Clothes [DNT]"] = {
472427,
},
["Implosão de Força Perfurante"] = {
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
["Rosa Viva"] = {
472439,
},
["Teste do Gancho de Teia"] = {
472441,
472444,
},
["[DNT] Inner Sanctum Arcane Storm"] = {
472442,
},
["E Aí, Camarada!"] = {
472445,
},
["Carregando um Goblin Inconsciente"] = {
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
["Chapéu Confortável"] = {
472456,
1283801,
},
["Canal Naga"] = {
472459,
},
["Carregador de Mísseis"] = {
472460,
},
["Recolhedor de Sombrafuso"] = {
472461,
472462,
},
["Gancho Garratrônico 9000"] = {
472464,
},
["[DNT] Rage"] = {
472469,
},
["Combustível Torpe"] = {
472474,
472475,
472510,
472511,
},
["Fúria Ursina"] = {
472476,
472478,
},
["Indumentária: Omoplatas Realmente Comoventes"] = {
472477,
},
["Vassoura da Bruxa do Amor"] = {
472479,
},
["Modificadores de DPS"] = {
472483,
1266068,
1266075,
},
["Ativando o Portal"] = {
472486,
},
["Varredora de Luaprata"] = {
472487,
},
["Vassoura da Bruxa do Crepúsculo"] = {
472488,
},
["Vassoura da Bruxa do Firmamento"] = {
472489,
},
["Contratando"] = {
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
["Indumentária: Omoplatas Comoventes da Bruxa do Firmamento"] = {
472509,
},
["Indumentária: Omoplatas Comoventes da Bruxa do Crepúsculo"] = {
472514,
},
["Energize 2/s"] = {
472515,
},
["Runa Vantus: Inframina"] = {
472516,
1222234,
1222239,
},
["Runa Vantus: Libertação da Inframina"] = {
472517,
472534,
472535,
472951,
},
["[DNT] Lifeless"] = {
472520,
},
["Runa Vantus: Rei do Cromo Gallywix"] = {
472521,
472591,
},
["Imersões de 11.0 - Nerubianos01 - V05 - Atirar Arpão: Pt 2. Investida com Salto (Hufton)"] = {
472522,
},
["Prisão Treme-terra"] = {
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
["Imbuir Caos"] = {
472531,
472533,
},
["Raio Lêisio na Moringa"] = {
472532,
1216151,
},
["Marmaduque"] = {
472536,
},
["Runa Vantus: Vexie e os Trincatracas"] = {
472541,
472604,
},
["Arremesso de Jogador"] = {
472543,
},
["Garra Aniquilante"] = {
472544,
},
["Caos Volátil"] = {
472547,
472549,
},
["Fúria da Mantícora"] = {
472550,
472552,
},
["Desativador de Controle"] = {
472557,
472646,
},
["Limpando Lixo"] = {
472565,
472657,
474166,
},
["Meter a Mão no Botão Amarelo"] = {
472572,
},
["Meter a Mão no Botão Vermelho"] = {
472573,
},
["Meter a Mão no Botão Verde"] = {
472574,
},
["Meter a Mão no Botão Azul"] = {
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
["Protocolo de Desativação"] = {
472587,
},
["Failure Damage [DNT]"] = {
472588,
},
["Radiação Arcana"] = {
472589,
472767,
1219248,
},
["Caos Manifesto"] = {
472590,
472667,
474416,
474417,
474418,
},
["Runa Vantus: Mag'Guila, Chefes de Segurança"] = {
472592,
472598,
},
["Runa Vantus: Bandido de Um Braço"] = {
472593,
472599,
},
["Runa Vantus: Rebimbocador Travaguarda"] = {
472594,
472600,
},
["Runa Vantus: Stix Sucateiro"] = {
472595,
472601,
},
["Runa Vantus: Rik Reverb"] = {
472596,
472602,
},
["Runa Vantus: Caldeirão da Carnificina"] = {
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
["Avanço do Porco"] = {
472639,
472640,
},
["Acionar Mineradora M.A.X.I.lucros 9000"] = {
472641,
472643,
472644,
472645,
472851,
},
["Test Hotfix bug 10/2/24"] = {
472655,
},
["Recadinho"] = {
472659,
1224443,
},
["Golpe de Rajada"] = {
472663,
},
["Seta da Ventania"] = {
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
["Jogador Lançado"] = {
472684,
},
["Marcar Presença"] = {
472693,
},
["Potencializar Criação"] = {
472700,
},
["Onda Umbrática"] = {
472706,
474422,
474423,
474425,
1214546,
1214550,
1214608,
},
["Evento Repetível - Duplas da Discórdia - Placar de Pontuação"] = {
472711,
},
["Estilhaços"] = {
472712,
472727,
472728,
472751,
472755,
},
["Alto Risco"] = {
472718,
472720,
472721,
},
["Sapatos Ágeis"] = {
472719,
},
["Bombinha"] = {
472725,
},
["Correia de Crina"] = {
472729,
472731,
},
["Guincho Debilitante"] = {
472732,
472733,
472736,
472739,
472791,
474170,
1219491,
},
["Inspeção S3GU-R4NZ"] = {
472737,
472748,
},
["Puxar Surpresa"] = {
472738,
},
["Manada Furiosa!"] = {
472741,
1258338,
},
["Cuspe Salpicante"] = {
472745,
472746,
472747,
472754,
472758,
474129,
},
["Canção do Quebrador"] = {
472752,
},
["Picar em Nacos"] = {
472756,
},
["Arremessar Caixote Goblínico"] = {
472760,
},
["Extração do Caos"] = {
472764,
1322632,
},
["Salpico Lodoso"] = {
472768,
},
["[DNT] Anima Dissolve + Transform Invis Stalker - Fast"] = {
472769,
},
["Recipiente de Lodo Altamente Lucrativo"] = {
472770,
},
["[DNT] Anima Dissolve + Transform Invis Stalker - Slow"] = {
472771,
},
["Caixote de Lodo Mais ou Menos Lucrativo"] = {
472772,
},
["Caixa de Lodo Ligeiramente Lucrativo"] = {
472773,
},
["[DNT] Imbedded Crystal"] = {
472774,
},
["Leak Visual [DNT]"] = {
472775,
},
["Bile Respingada"] = {
472776,
472777,
},
["Spark Visual [DNT]"] = {
472778,
},
["Outline Validation [DNT]"] = {
472780,
},
["Ficha: Choque"] = {
472783,
},
["Raio Fulminante Detestável"] = {
472784,
},
["Segurando Pergaminhos"] = {
472786,
},
["Tempestade Carregada"] = {
472787,
},
["[DNT] Firebud Pollen Collect"] = {
472788,
},
["Summon Flametouched Mana Ray [DNT]"] = {
472789,
},
["Puxada Arfante"] = {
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
["Batidão do Brann"] = {
472803,
473634,
473645,
473646,
1213202,
},
["Crédito de Abate: Tabuleta"] = {
472804,
},
["Drenagem Avivante"] = {
472808,
},
["[DNT] Unraveling Cosmetic"] = {
472810,
},
["Mineradora M.A.X.I.lucros 9000"] = {
472814,
},
["Lança-chamas de DpT"] = {
472816,
},
["Channel: Carry Sack [DNT]"] = {
472820,
},
["[DNT] Issam Cosmetic"] = {
472823,
},
["Ficha: Chamas"] = {
472828,
},
["Moeda"] = {
472830,
1251089,
1251296,
1251591,
1254073,
},
["Ficha: Moeda"] = {
472832,
},
["Ficha: Bomba"] = {
472837,
},
["Puxada sem Sucesso"] = {
472841,
},
["Ruptura Esganavalha"] = {
472843,
},
["Truque com Corda Bacana"] = {
472848,
473716,
473721,
474076,
},
["Inserir Ficha de Bomba"] = {
472868,
},
["Utilitário: Rasgo do Caos"] = {
472869,
},
["Diário de Sobrevivência do Explorador"] = {
472873,
472874,
},
["Carga de Proximidade"] = {
472875,
472884,
472887,
472890,
},
["Limpar Todas as Gerações"] = {
472876,
},
["Insere a Ficha de Choque"] = {
472882,
},
["Undermine Arena Reaction Trigger - Low Health"] = {
472883,
},
["Undermine Arena Reaction Trigger"] = {
472885,
},
["Inserir Ficha de Chamas"] = {
472886,
},
["Machadada Óssea"] = {
472888,
474065,
},
["Inserir Ficha de Moeda"] = {
472889,
},
["Undermine Arena VO Cooldown Aura"] = {
472905,
},
["Luva G.R.A.V."] = {
472908,
472909,
472914,
473039,
473044,
473050,
},
["80 por Cento de Vida"] = {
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
["Caçador - Líder da Alcateia - Evocação de Urso - Dissolver"] = {
472934,
},
["[DNT] Ping Wastelanders for Barks"] = {
472936,
},
["Choque e Chamas"] = {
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
["Visual de Raio Arcano Aleatório"] = {
472950,
},
["Caixa-forte da Nêmesis"] = {
472952,
1239535,
1270179,
},
["Cast Spell if Condition Met [DNT]"] = {
472963,
},
["Barra do Veículo - Frente"] = {
472968,
},
["Grudar"] = {
472970,
473006,
473007,
473008,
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
["Queeeeima!"] = {
472989,
},
["Reputation"] = {
472995,
1249784,
1260591,
},
["Limpar Trilha das Lendas"] = {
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
["Portal para Mmarl"] = {
472997,
},
["Bobina Carregada de Dinamite"] = {
472999,
473027,
},
["Bobina de Moedas Premium"] = {
473002,
},
["[DNT] Mech Debuff"] = {
473003,
},
["[DNT] Q02a+b Complete Ping"] = {
473004,
},
["Estilhaços Explosivos"] = {
473009,
},
["Moeda Premium"] = {
473017,
},
["Indumentária: Vestimenta Brilhante dos Céus"] = {
473025,
},
["Indumentária: Vestimenta Radiante dos Céus"] = {
473026,
},
["Moeda e Choque"] = {
473029,
473142,
473143,
474664,
},
["Batidas Dominantes"] = {
473035,
473037,
1216646,
},
["Raiz Trespassante"] = {
473046,
473047,
},
["Avanço da Maré"] = {
473051,
473052,
},
["Em Busca de Acepipes"] = {
473056,
},
["Dissolvedor de Defuntos"] = {
473069,
},
["Despertar o Pântano"] = {
473070,
473081,
},
["Jorro Sanguíneo"] = {
473071,
473076,
},
["Sangue Negro Fervente"] = {
473072,
},
["Animando!"] = {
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
["Ácido Vazante"] = {
473086,
},
["Cascabombas Aninhados"] = {
473087,
},
["Flamingos Raivosos"] = {
473088,
},
["Comida Estragada"] = {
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
["Avalanche de Lama"] = {
473112,
473114,
473116,
473126,
1217802,
},
["Pá de Grumete"] = {
473118,
},
["Remo de Grumete"] = {
473120,
},
["Degolador Tempéstio do Senhor da Pilhagem"] = {
473121,
},
["Florete Tempéstio do Senhor da Pilhagem"] = {
473122,
},
["Alfanje Tempéstio do Senhor da Pilhagem"] = {
473123,
},
["Signo Tempéstio do Senhor da Pilhagem"] = {
473124,
},
["Canhão Portátil Tempéstio do Senhor da Pilhagem"] = {
473125,
},
["Canaz Rochoso Mica"] = {
473127,
},
["Papagaio Saqueado"] = {
473128,
},
["[DNT] TP To Player"] = {
473129,
},
["[DNT] Arcane Meltdown - NPC"] = {
473130,
},
["Pilha de Bombas"] = {
473132,
1214345,
},
["Aura [DNT]"] = {
473136,
},
["Retalhador de Ondas Vintage do Facin"] = {
473137,
},
["Alinhamento da Matriz Cristalina"] = {
473145,
},
["Complete Siren Isle Puzzle [DNT]"] = {
473146,
},
["Carregamento da Luz-piloto"] = {
473147,
},
["Explored (DNT)"] = {
473151,
},
["Pedra Engarrafada"] = {
473162,
473163,
},
["Hiperbobina"] = {
473164,
},
["Extração Rápida"] = {
473168,
473176,
473177,
},
["Gordurosamente Bem Alimentado"] = {
473173,
473181,
473183,
473184,
},
["Feixe Voltaico"] = {
473178,
},
["Soqueira"] = {
473179,
},
["Retalhador de Ondas Goblínico de Bronze"] = {
473188,
},
["Colocando Troféu"] = {
473204,
1226254,
1226257,
1226258,
},
["Estilhaçar Runa"] = {
473207,
},
["Summon Slimes [DNT]"] = {
473208,
},
["Ativando - Estilhaçar Runa"] = {
473210,
},
["Ataque Relâmpago de Cano de Atirar"] = {
473211,
},
["[DNT] Summon Void Creeper"] = {
473213,
473731,
},
["[DNT] Transform non party members"] = {
473225,
},
["Potência Máxima"] = {
473227,
},
["Evocar Carango, Reiniciar 3"] = {
473231,
},
["[DNT] Summon Distressed Fox"] = {
473236,
},
["Reunir Apoiadores"] = {
473239,
},
["Golpe da Manchete"] = {
473242,
473243,
473246,
},
["Mochilas Voadoras da Cena de RP 0001"] = {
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
["Dispersão de Multidão"] = {
473258,
},
["Evocar Rastejante Atado"] = {
473272,
},
["Evocar Observador Atado"] = {
473274,
},
["Ativar Invenções!"] = {
473276,
1215199,
1221320,
},
["Urso Marrom do Barbabronze"] = {
473280,
473281,
473521,
473703,
1222803,
1222804,
},
["Embaralhador de Ondas 2000"] = {
473282,
},
["Destroços Perigosos"] = {
473284,
},
["Eletrificação Excessiva"] = {
473287,
},
["Walk and Talk [DNT]"] = {
473292,
},
["[DNT] Boss Aura"] = {
473296,
},
["Andarilho Liu"] = {
473300,
},
["[DNT] Geological Report"] = {
473301,
},
["Marinheiro de Água Doce"] = {
473303,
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
["Vestimenta de Urso"] = {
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
["Ataque Relâmpago Amplificado"] = {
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
["Vestimenta de Mantícora"] = {
473340,
},
["o Estimado"] = {
473341,
},
["Set Bit [DNT]"] = {
473344,
},
["Voidstorm [DNT]"] = {
473345,
1223300,
},
["Projétil de Sangue Negro Periódico"] = {
473346,
},
["Liberação Sangrenta"] = {
473347,
473348,
1270258,
1270261,
},
["Eletroesmagamento"] = {
473351,
473836,
473838,
},
["Difusor de Feromônios"] = {
473352,
473353,
474033,
474034,
},
["[DNT] Container 1 Filled"] = {
473361,
},
["Portal para Cerro Oeste"] = {
473366,
474319,
},
["Precisão da Águia"] = {
473369,
},
["[DNT] Artifact Ping"] = {
473371,
473372,
473373,
},
["Voltagem Bifurcada"] = {
473376,
},
["Inferno Bélico"] = {
473378,
},
["Aquisição de Alvo"] = {
473379,
},
["[DNT] Artifact Visible"] = {
473381,
},
["Sem Mira"] = {
473385,
},
["Tiro de Sucata"] = {
473388,
1218448,
},
["Caos Protetor"] = {
473389,
},
["[DNT] Void Barrier"] = {
473393,
},
["Reconfigurando para Lançamento de Feitiços"] = {
473400,
},
["Reconfigurando para Combate Corpo a Corpo"] = {
473401,
},
["Trapaceando!"] = {
473402,
},
["G.O.L.E.M. Jr."] = {
473407,
},
["Campo Minado"] = {
473415,
1283525,
1283529,
1283552,
1283564,
1283614,
1289671,
1289750,
},
["Inspecionar Cristal"] = {
473418,
},
["Evocar Alleria Durante o Ataque"] = {
473422,
},
["Alleria Durante o Ataque"] = {
473423,
},
["Seguindo a Escuridão"] = {
473430,
},
["Velossuco"] = {
473434,
},
["Validation Aura - Recent [DNT]"] = {
473437,
},
["Teleporte - Portal do Sol Poente"] = {
473442,
473542,
},
["Teleporte - Palácio Mogu'shan"] = {
473444,
473559,
},
["Teleporte - Salões Escarlates"] = {
473445,
473560,
},
["Teleporte - Monastério Escarlate"] = {
473446,
473562,
},
["Teleporte - Scolomântia"] = {
473447,
473563,
},
["Teleporte - Monastério Shado-Pan"] = {
473452,
473564,
},
["Teleporte - Cerco ao Templo Niuzao"] = {
473455,
473565,
},
["Teleporte - Cervejaria Malte do Trovão"] = {
473456,
473566,
},
["Teleporte - Templo da Serpente de Jade"] = {
473457,
473567,
},
["Teleporte - Galerias Mogu'shan"] = {
473458,
473569,
},
["Teleporte - Coração do Medo"] = {
473460,
473571,
},
["Summon Wyvern - FX"] = {
473461,
},
["Teleporte - Terraço da Primavera Eterna"] = {
473462,
473572,
},
["Teleporte - Trono do Trovão"] = {
473463,
473573,
},
["Teleporte - Cerco a Orgrimmar"] = {
473465,
473575,
},
["Fedor de Putriguelra"] = {
473468,
},
["11.2 K'aresh - LS06 - Q03 - Flamethrower Backpack (SMART)"] = {
473470,
},
["Cancelar Seguindo a Escuridão"] = {
473471,
},
["Pilha de Lixo de Jani"] = {
473472,
},
["Putriguelra Pungente"] = {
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
["Sobrecarregando o Sifão"] = {
473489,
},
["Da Morte, a Vida"] = {
473491,
1221200,
},
["Roda a Roda"] = {
473492,
},
["Remédio do Mal"] = {
473494,
1244943,
},
["Trapaceou Recentemente"] = {
473497,
},
["Montar no Fura-céu"] = {
473502,
473503,
},
["Wave 2 Complete Ping [DNT]"] = {
473505,
},
["Encharcado de Óleo"] = {
473507,
},
["Wave 3 Complete Ping [DNT]"] = {
473509,
},
["Wave 4 Complete Ping [DNT]"] = {
473511,
},
["Banquete dos Malditos"] = {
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
},
["Aljava Correventos"] = {
473523,
},
["Tanque Vazio"] = {
473531,
1214332,
},
["Rajada de Socos"] = {
473539,
473541,
},
["Poço de Escuridão"] = {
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
["Liu Sonolento"] = {
473547,
},
["Nulabomba"] = {
473548,
1219334,
},
["A.R.M.O.N.A."] = {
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
["Elevador Descendo"] = {
473582,
},
["Runas da Partida"] = {
473585,
},
["Partida da Cripta"] = {
473586,
},
["Carregar Bateria"] = {
473587,
473807,
},
["Segurando Rifle de Franco-atirador"] = {
473593,
},
["Um tesouro!"] = {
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
["Caminhante Sombrio"] = {
473627,
},
["Jogar Bateria Carregada"] = {
473628,
473711,
473712,
},
["Event Choice Debugger [DNT]"] = {
473635,
},
["Alto Custo"] = {
473636,
473638,
},
["Arremesso de Frasco"] = {
473642,
473644,
473647,
},
["Frasco Estilhaçado"] = {
473648,
473649,
},
["Febre do Hype!"] = {
473655,
473797,
1218060,
},
["Lança do Caos"] = {
473661,
1223889,
},
["Guincho Pulsante"] = {
473663,
473668,
473672,
},
["[DNT] Lorewalking Teleport to Stormwind"] = {
473665,
},
["Disco Prismático"] = {
473675,
},
["Investida do Urso"] = {
473677,
473678,
},
["Pisada do Urso"] = {
473680,
473706,
474124,
},
["[DNT] Cosmetic Object"] = {
473682,
},
["Tempestade de Engrenagens"] = {
473684,
473686,
},
["Gel Explosivo Cinético"] = {
473688,
473690,
473713,
473719,
},
["Batida de Chave"] = {
473691,
},
["[DNT] Power Gain Lockout"] = {
473692,
},
["Engenhocas Eletrocarregadas"] = {
473707,
473708,
473709,
473710,
473720,
474082,
474357,
1215335,
},
["Pistola Eletrocarregada"] = {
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
["Explosivos Danificados"] = {
473738,
},
["Pelo-eriçado Miksi"] = {
473739,
},
["Escuridão Total"] = {
473740,
473769,
},
["Pata-macia Miksi"] = {
473741,
},
["Pata-andante Miksi"] = {
473743,
},
["Tufo-de-chá Miksi"] = {
473744,
},
["Rouba-infusão Miksi"] = {
473745,
},
["Usando Força"] = {
473746,
},
["Ativando Console - Lançamento da IA"] = {
473749,
},
["Treinamento de Decolagem"] = {
473760,
473761,
473762,
},
["pause for chat [DNT]"] = {
473766,
473771,
1217662,
},
["A Fuga - Desenlace"] = {
473767,
},
["Kill Credit - Biome D-28"] = {
473768,
},
["Pisar no Fogo"] = {
473770,
},
["Talho Fendente"] = {
473772,
},
["Vasculhando o Saco de Lixo"] = {
473773,
},
["[DNT] Abandon Teleport Pt 2 (JBO)"] = {
473774,
1214184,
},
["Traje Movido a Corda Cobalto"] = {
473777,
},
["Traje Movido a Corda Dourado"] = {
473778,
},
["Traje Movido a Corda Verde"] = {
473779,
},
["Traje Movido a Corda Violeta"] = {
473780,
},
["Usar Força - Lançamento da IA"] = {
473783,
},
["Resgatou o Gato!"] = {
473785,
},
["Bile Fétida"] = {
473788,
473789,
},
["Segurar Sombrinha"] = {
473790,
},
["Euforia do Hype"] = {
473791,
},
["Taplist Aura [DNT]"] = {
473792,
},
["Euforia do Hype!"] = {
473793,
473796,
},
["Spawn Rare [DNT]"] = {
473798,
},
["SUCATA Finalizada"] = {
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
["Soltar Bateria"] = {
473808,
473809,
},
["Aura do Fanatismo"] = {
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
["Ofensivo: Aura do Fanatismo"] = {
473811,
},
["Canalizando Caos"] = {
473829,
},
["Evocar Narathe"] = {
473833,
},
["Proteção de Narathe"] = {
473834,
1221590,
},
["Ventos a Bombordo"] = {
473842,
},
["Ventos a Estibordo"] = {
473843,
},
["Impulsão para Frente"] = {
473844,
},
["Tartaruga de Batalha de Alabastro Selvagem"] = {
473861,
},
["Pisão Globular"] = {
473876,
},
["Globulado"] = {
473878,
},
["Gold Counter [DNT]"] = {
473889,
473890,
473891,
473892,
473893,
},
["Reglobificar"] = {
473895,
473903,
473913,
1297306,
1297309,
1297310,
},
["Escudo de Globsorção"] = {
473904,
1297307,
},
["Anciente da Tradição"] = {
473909,
},
["Ativando Matriz de Defesa do Caos"] = {
473917,
},
["Coleção de Engenhocas de Corda Verdes"] = {
473926,
},
["Perseguição Vil"] = {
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
["Doguinho de Corda"] = {
473942,
},
["Auau de Corda"] = {
473945,
},
["Pilhagem de Essência"] = {
473949,
473950,
},
["\"Patinho Amigo\""] = {
473953,
},
["Acionar Laser Flamejante"] = {
473954,
473955,
},
["[DNT] Scene: Play Cinematic"] = {
473956,
},
["Tubarão do Carteado"] = {
473961,
473964,
473973,
},
["Busca de Essência"] = {
473967,
},
["[DNT] Lorewalking Teleport to Orgrimmar"] = {
473971,
},
["Sacerdote Kobold Amigo"] = {
473974,
},
["Jaka'Cola X-Trema"] = {
473977,
},
["Latão de Jaka'Cola X-Trema"] = {
473978,
},
["Pacotão de Jaka'Cola"] = {
473980,
473981,
473985,
},
["Casca Protetora"] = {
473992,
},
["Seta de Sangue Negro"] = {
473993,
},
["Expresso de Orgrimmar"] = {
473999,
474000,
1293517,
},
["Tremor da Broca"] = {
474004,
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
["Raios Frenéticos"] = {
474015,
474016,
474017,
474018,
474019,
1214327,
},
["Recipiente de Reclamantes 9000"] = {
474020,
474058,
},
["Substituto de Carne Ultrapasteurizado"] = {
474023,
474027,
1220579,
},
["Sentar no Caixote"] = {
474024,
474139,
},
["Caixote Arathi"] = {
474025,
},
["Arpões de Recuperação de Clientes"] = {
474029,
474030,
},
["Esmagamento Caótico"] = {
474031,
474032,
1239663,
1239667,
1240989,
},
["Energia do Caos Residual"] = {
474044,
},
["Expresso de Eira dos Montes"] = {
474066,
474077,
474078,
},
["Fila de Lançamento: Urso Marrom do Barbabronze"] = {
474067,
},
["Jorro Nóxio"] = {
474069,
474072,
},
["Fila de Lançamento: Elo Elétrico"] = {
474070,
},
["Bot Cleanup [DNT]"] = {
474071,
},
["Teleporte para Eira dos Montes"] = {
474073,
},
["Corte Ondeante"] = {
474075,
},
["Coletor de Sangue Negro"] = {
474081,
474083,
474090,
474167,
474172,
474288,
474290,
},
["Dracolisco Prismático"] = {
474086,
},
["11.1 Delves - Nerubians01 - V05 - Stuck Goblin Web Shackles (Hufton)"] = {
474088,
},
["Purificar Vela"] = {
474091,
474093,
474094,
474120,
},
["Vagalhão Séptico"] = {
474092,
474098,
474125,
},
["Licença de Tratamento de Resíduos"] = {
474096,
},
["Repulsão de Lixo"] = {
474097,
},
["Baú de Suprimentos de Pouso Santo"] = {
474100,
},
["Disparo de Sangue 3"] = {
474101,
},
["Maldição da Escuridão"] = {
474102,
474105,
474151,
1215803,
1215849,
1219505,
1253834,
},
["Petisco de Dracolisco Verde-água"] = {
474103,
},
["Petisco de Dracolisco Enlameado"] = {
474106,
},
["Petisco de Dracolisco Tintoso"] = {
474108,
},
["Petisco de Dracolisco Cozido com Jaka'Cola"] = {
474109,
},
["Petisco de Dracolisco Imbuído em Tempestade"] = {
474110,
},
["Petisco de Dracolisco Real"] = {
474111,
},
["Petisco de Dracolisco Carmesim"] = {
474112,
},
["Petisco de Dracolisco Amarelado"] = {
474113,
},
["Latas do Mecamentor"] = {
474119,
474130,
474140,
1216391,
},
["Chamar Pena Lufada"] = {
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
["Disparo de Moeda 3"] = {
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
["Soltar Caixote de Pouso Santo"] = {
474144,
},
["Atirar Caixote de Pouso Santo"] = {
474145,
},
["Noire Royal"] = {
474147,
1215104,
1215125,
1215147,
},
["Florescer em Massa"] = {
474149,
},
["Warbreaker FX TEST"] = {
474158,
},
["Mordida Viscosa"] = {
474160,
},
["Guincho Ruinoso"] = {
474163,
},
["Resíduos"] = {
474165,
},
["Soltar Sangue Negro"] = {
474200,
474205,
},
["Aditivos Tóxicos"] = {
474203,
474209,
474211,
474212,
},
["Criar Diário Kultireno Transcrito"] = {
474207,
},
["Mal Aguentando"] = {
474215,
474216,
},
["[DNT]Generic Power Bar Color - Purple/Shadow"] = {
474225,
},
["Infusão Ilícita"] = {
474238,
1216919,
1217464,
1230289,
1230557,
1230560,
},
["Estômago Vazio"] = {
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
["Sobrecarregar Torretas"] = {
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
["Perfurataque"] = {
474271,
},
["Kill Credit: Door Rune"] = {
474281,
},
["Fórmula Instável"] = {
474282,
474283,
},
["Chamar Peão"] = {
474284,
},
["Frenesi da Marra"] = {
474285,
},
["Volante de Inércia"] = {
474289,
474291,
474301,
474302,
},
["Pôr o Barril de Piche no Chão"] = {
474299,
},
["Cast Portal [DNT]"] = {
474303,
},
["Escuridão Absoluta"] = {
474305,
},
["Abate Instantâneo"] = {
474307,
},
["Garra Abissal"] = {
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
["Retalhação"] = {
474336,
474337,
1219721,
},
["Geração de Raiva"] = {
474340,
},
["Protocolo de Reabastecimento"] = {
474345,
},
["Kill Credit - Amirdrassil Quests (NJS)"] = {
474348,
},
["Laminosserra da Retalhação"] = {
474350,
474351,
},
["Elo Elétrico"] = {
474355,
1215128,
},
["[DNT]Void Wall"] = {
474358,
},
["Acionar Drones"] = {
474360,
474361,
474362,
},
["[DNT]Cosmetic Void Channel"] = {
474363,
},
["Enlouquecido pela Vileza"] = {
474365,
1229433,
},
["Alertar Mente Perdida para Seguir"] = {
474368,
},
["Empurra-empurra"] = {
474389,
},
["[DNT] Hold Device"] = {
474392,
},
["[DNT] Fishing Pole"] = {
474394,
},
["Atualizar Aura da Área de Mudança de Fase"] = {
474395,
1245303,
1245706,
},
["Desconjuntador Engrenomático"] = {
474406,
},
["[DNT] Knockup Hole Cosmetics"] = {
474409,
},
["Optional Credit [DNT]"] = {
474411,
},
["Espalhar Cinzas"] = {
474413,
},
["Absorvedor de Energia"] = {
474415,
},
["Disfarce do Imersor"] = {
474420,
},
["Radiação da Lata"] = {
474424,
},
["Evento Repetível - Duplas da Discórdia - Cenográfico - Palmeira 01"] = {
474427,
},
["Force Stand [DNT]"] = {
474428,
},
["Espalhando Cinzas"] = {
474433,
474443,
},
["Evento Repetível - Duplas da Discórdia - Cenográfico - Destruído"] = {
474434,
},
["Conversation Start if Condition Met [DNT]"] = {
474439,
1214249,
1214266,
1224127,
},
["Astúcia"] = {
474440,
1223171,
1285692,
},
["Pés de Pluma"] = {
474441,
},
["[DNT] zzVO - Test"] = {
474445,
},
["Invasor da Nêmesis Repelido"] = {
474446,
1255265,
},
["Detonação da Lata"] = {
474447,
},
["Impacto Retumbante"] = {
474448,
},
["[DNT] Cast Around a Player"] = {
474450,
474452,
},
["Dedos de Gul'dan"] = {
474457,
474462,
1218203,
},
["Que Elegância!"] = {
474460,
474468,
},
["Fulminação Restaurativa"] = {
474463,
},
["Levemente Irradiado"] = {
474467,
474470,
},
["Imunidade a Garra Abissal"] = {
474469,
},
["Capanga do Gallagio"] = {
474471,
},
["Cofre Bem-feito"] = {
474472,
474474,
},
["Chamariz do Caos"] = {
474475,
474482,
},
["Energia Inicial"] = {
474477,
1253889,
1253919,
},
["Energização de Reabastecimento"] = {
474479,
},
["Meca Instável"] = {
474480,
},
["Energizante"] = {
474488,
},
["Recém-enxuto"] = {
474491,
474493,
},
["Batida Repulsiva"] = {
474496,
},
["Kill Credit - Thalyssra Quests (NJS)"] = {
474505,
},
["Dispersor de Multidões"] = {
474514,
474517,
},
["Veneno Para-coração"] = {
474515,
1216589,
1216590,
1223560,
1223607,
1266545,
},
["Traje de Mergulho"] = {
474520,
474533,
},
["Mão da Aparição Aprisionante"] = {
474522,
474523,
474531,
474537,
},
["Ferimentos Atrozes"] = {
474526,
1223676,
1253954,
1278133,
1303804,
},
["Kill Credit - Stellagosa (NJS)"] = {
474529,
},
["Círculo da Natureza"] = {
474530,
},
["Supervoo"] = {
474535,
1218205,
},
["Evento Repetível - Duplas da Discórdia - Cenográfico - Ser Atingido"] = {
474538,
},
["Círculo dos Céus"] = {
474541,
},
["Vigor do Urso"] = {
474542,
},
["Assassinato na Travessa"] = {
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
["Terra Abalada"] = {
474551,
474554,
},
["Evento Repetível - Duplas da Discórdia - Cenográfico - Vaso 01"] = {
474555,
},
["[DNT] Black Blood Crates Back Attached"] = {
474556,
},
["Planador de Prata"] = {
474560,
},
["Planador Furtado"] = {
474566,
},
["[DNT] Noise Pollution"] = {
474569,
1213706,
},
["Implosão Maior"] = {
474575,
474647,
474649,
},
["Evento Repetível - Duplas da Discórdia - Cenográfico - Luz de Palmeira"] = {
474597,
},
["Send Event, 1A and 1B Accepted"] = {
474598,
},
["Kill Credit - Runas Quests (NJS)"] = {
474604,
},
["Botas Pneumáticas"] = {
474630,
},
["Blood Elves Teleport: Accept [DNT]"] = {
474632,
},
["Kill Credit - Lor'themar (NJS)"] = {
474636,
},
["Vestuário do Festival da Lua"] = {
474638,
},
["Vestuário do Festival da Lua - Rosa"] = {
474639,
},
["Vestuário do Festival da Lua - Roxo"] = {
474640,
},
["Vestuário do Festival da Lua - Verde-água"] = {
474641,
},
["[DNT] Blood of K'aresh Crust"] = {
474642,
},
["Utilitário: Evocar Pena Lufada"] = {
474653,
},
["[DNT] Trigger Delay"] = {
474661,
474720,
},
["[DNT] Send Event + Blocker"] = {
474663,
},
["Renovação de Aessina"] = {
474678,
474683,
},
["Pulso Eletrocarregado"] = {
474687,
},
["Desbloquear Rabugentino"] = {
474688,
},
["Kill Credit - Dentaria (NJS)"] = {
474689,
},
["Evocar Rabugentino"] = {
474690,
},
["Evocar Rabugentinos"] = {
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
["Caracol Venenoso"] = {
474700,
474702,
474709,
1217352,
},
["O Melhor Ataque"] = {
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
["Caos Purificado"] = {
474725,
},
["Influência de Alguém"] = {
474726,
},
["Aura Demoníaca"] = {
474741,
},
["Investida de Inhyldir"] = {
474745,
},
["Companheiro Solitário"] = {
474746,
474747,
474751,
},
["0.x.x - Quest - Template - Placeholder Scrolling Text RTC (Copy Me) [DNT]"] = {
474752,
},
["Escudo Eletrocarregado"] = {
474755,
1222948,
},
["Cena de Renzik e Gasganete"] = {
474761,
},
["Delve Bountiful Debug (DNT)"] = {
474764,
},
["Summon Vehicle [DNT]"] = {
474770,
},
["Foco da Súcubo"] = {
734275,
1213827,
},
["Revelações Rutilantes"] = {
936051,
1049296,
},
["Carga Vilinfusa"] = {
1201553,
1217099,
1217100,
1219631,
},
["Assustar Filhote de Penhalonga"] = {
1213135,
},
["Aura do Filhote de Mantícora Assustado"] = {
1213137,
},
["Azerita Pulsante"] = {
1213142,
},
["Ácido Putrefato"] = {
1213150,
1213151,
1213152,
},
["Score [DNT]"] = {
1213158,
1213186,
},
["Devolução de Ouro"] = {
1213162,
},
["Empalar com Arpão"] = {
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
["Recarregar Arpão"] = {
1213179,
1213182,
},
["Pressurizar Arpão"] = {
1213181,
},
["Aura Dourada"] = {
1213193,
},
["[DNT] Unstable Prototype Countdown"] = {
1213194,
},
["Arrogância Dourada"] = {
1213195,
1213197,
1213198,
1227600,
},
["Sniper Rifle Visual [DNT]"] = {
1213199,
},
["Pegar Fragmento"] = {
1213203,
1213216,
1213217,
1213219,
},
["Fracasso Experimental"] = {
1213205,
},
["Spinning Blade (DNT)"] = {
1213206,
},
["Ouro Encantado"] = {
1213239,
},
["[DNT] Ping Nearby"] = {
1213249,
1214074,
1223228,
1237126,
},
["Escavação Instável"] = {
1213285,
1213320,
},
["Tanque Pressurizador"] = {
1213292,
},
["Override Test [DNT]"] = {
1213302,
},
["Dr. Latanova"] = {
1213303,
1213423,
1213424,
1213431,
1214057,
1214140,
1214908,
},
["Granada de Luz"] = {
1213327,
},
["Frase de Imersão Clássica"] = {
1213330,
},
["Taça"] = {
1213338,
1217728,
1217729,
},
["Desligamento Manual"] = {
1213345,
},
["Piloto Sr. IMERSOR"] = {
1213350,
1220967,
1220969,
},
["Serra Tétrica"] = {
1213354,
},
["Kill Credit - Void Elf Quests (NJS)"] = {
1213359,
},
["Versão Alfa"] = {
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
["Choque Massivo"] = {
1213374,
},
["Balão de Bate-papo de RP de Gasganete"] = {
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
["Orbe de Fogovil"] = {
1213409,
1220578,
1220580,
1263156,
},
["Ping do Refém"] = {
1213416,
},
["Códice do Arquivista"] = {
1213428,
},
["Olhos Fortes"] = {
1213430,
},
["Lente do Salão de Espelhos"] = {
1213432,
1213433,
1213434,
1214603,
},
["Segurar Prancheta e Pena"] = {
1213435,
1217298,
1224427,
},
["Granada Visgoblínica"] = {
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
["Cápsula Sombria"] = {
1213469,
},
["Eu Tô Maluco"] = {
1213497,
1217971,
},
["Glifo do Tiro de Pistola do Crepúsculo"] = {
1213512,
1213567,
1213581,
},
["Glifo do Tiro de Pistola Dourada"] = {
1213514,
1213568,
1213582,
},
["Glifo do Tiro de Pistola do Almirante"] = {
1213515,
1213569,
1213583,
},
["Glifo do Tiro de Pistola Grimpagris"] = {
1213517,
1213556,
1213561,
},
["Canção da Fé"] = {
1213528,
},
["Teleporte para Inframina"] = {
1213535,
},
["[DNT] Can Travel Across Districts"] = {
1213542,
},
["Fenda Energizante"] = {
1213543,
},
["Modelo de Glifo Sempre-verde"] = {
1213549,
},
["Dispensador Automático de Futebomba"] = {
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
["Kit Monta-fácil de Mecassauro"] = {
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
["Observação Sagrada"] = {
1213557,
},
["Glifo do Tiro de Pistola Vela Sangrenta"] = {
1213570,
1213584,
},
["Lata"] = {
1213585,
1217284,
1217285,
1281743,
},
["Vehicle Ride - Create Conversation [DNT]"] = {
1213590,
1217478,
},
["Instintos Perfeitamente Aguçados"] = {
1213597,
},
["Interpretação Sagrada"] = {
1213612,
1213974,
},
["Estouro de Furtividade"] = {
1213615,
1213703,
1284123,
},
["Careca 22H"] = {
1213620,
},
["Foguetes Torrenciais"] = {
1213621,
1213642,
1213648,
1213654,
1213667,
1213668,
},
["Kit do Imersor Iniciante"] = {
1213630,
1246296,
1269869,
1298425,
},
["Bolsa de Surpresa Cosmética do Imersor"] = {
1213632,
1246295,
1269871,
1298426,
1316982,
},
["Caçador de Demônios Devorador"] = {
1213636,
1256964,
1256968,
},
["Campos Elétricos"] = {
1213652,
},
["Cliente Insatisfeito"] = {
1213658,
},
["Flamingo de Jardim Decorativo"] = {
1213663,
},
["Flagelotoxina"] = {
1213671,
},
["Perseguição do Poltergeist"] = {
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
["Fleuma Derretida"] = {
1213688,
1213690,
1214035,
},
["[DNT] Zeppelin Targeting Trigger"] = {
1213693,
},
["Quebra-rocha"] = {
1213694,
1213695,
1215850,
1215852,
},
["Add Decor 404 To Storage"] = {
1213697,
},
["Chamada Perdida"] = {
1213700,
1213838,
1289686,
1289687,
1289704,
},
["Bombardeio de Zepelim"] = {
1213704,
1213772,
1213790,
},
["[UNUSED] Jumbo Void Laser"] = {
1213750,
},
["Bússola do Sacradita"] = {
1213753,
},
["Unidade de Reciclagem de Núcleo"] = {
1213757,
1213758,
1213760,
1214704,
1214741,
},
["Robô Curador de Emergência"] = {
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
["Observação dos Arquivistas"] = {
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
["Maldição Desesperadora"] = {
1213776,
1289690,
},
["Bark Trigger [DNT]"] = {
1213777,
},
["Presença Espiritual"] = {
1213779,
1213780,
1250990,
1265128,
},
["Cancel Quest (DNT)"] = {
1213782,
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
["Pintado de Roxo"] = {
1213796,
1214333,
},
["Pregado"] = {
1213803,
},
["Pistola de Pregos"] = {
1213805,
},
["Pode Metamorfosear"] = {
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
["Rugistalo"] = {
1213821,
},
["Tinta de Elite"] = {
1213823,
1213824,
1213825,
},
["Mordejante"] = {
1213831,
},
["Kill Credit - Magic Message (NJS)"] = {
1213835,
},
["Evento Repetível - Duplas da Discórdia - Buchas - Destaque"] = {
1213836,
},
["Tranca de Energia"] = {
1213837,
1213847,
1213856,
1252116,
1252137,
},
["Indumentária: Panóplia de Ceratrama Não Acendida"] = {
1213839,
},
["Indumentária: Casco Micônico"] = {
1213840,
},
["Indumentária: Correntes do Mar Estígio"] = {
1213842,
},
["Indumentária: Égide das Estrelas Ocultas"] = {
1213843,
},
["FF - Devourer Attack - 3 - Boss Spawn - COSMETIC"] = {
1213846,
},
["Transbordamento de Correspondência"] = {
1213857,
},
["Arsenal: Armamento de Pouso Santo"] = {
1213858,
},
["Derramamento de Ódio"] = {
1213859,
1213860,
1214576,
},
["Saída Explosiva do Geringo"] = {
1213865,
},
["Beijinho, Beijo, Tchau, Tchau"] = {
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
["Distribuir Correio"] = {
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
["Domador Tufo-de-chá"] = {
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
["Cuspe Ignóbil"] = {
1213928,
1213932,
1213959,
1213961,
},
["Pata-andante Pança-cheia"] = {
1213933,
},
["Treasure - Complex 03 - Mail Chute 04 - Distribute Mail 01 - Override Spells [DNT]"] = {
1213940,
},
["Treasure - Complex 03 - Mail Chute 04 - Distribute Mail 03 - Mail Distributed Aura [DNT]"] = {
1213943,
},
["Dispersar Multidão"] = {
1213950,
},
["Andar no Retalhador de Ondas Goblínico Duvidoso"] = {
1213954,
},
["Canhão Derretido"] = {
1213965,
1213969,
1214043,
1216244,
1216275,
},
["Canhão de Sangue Negro"] = {
1213966,
1214025,
},
["Proteção Arquivística"] = {
1213973,
},
["Hino das Chamas"] = {
1213975,
},
["[DNT] The Cartels of Undermine Renown Unlock"] = {
1213980,
},
["Explosivos de Sombrafuso"] = {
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
["Detonação de Sombrafuso"] = {
1213988,
},
["[DNT] Panic Portal"] = {
1213989,
},
["Imagem Voltaica"] = {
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
["Eletroescudo"] = {
1214000,
},
["Goblin Eat Hot Dog, Sit Chair [DNT]"] = {
1214014,
},
["11.2 - FF - Devourer Attack - COSMETIC - Shadow Impact"] = {
1214018,
},
["Gancho Solto"] = {
1214023,
},
["Carregando Bomba de Teia"] = {
1214026,
},
["Destruir Alvos de Ataque"] = {
1214030,
1214031,
},
["Grilhões Etéreos"] = {
1214032,
1214034,
1214038,
1282054,
1282055,
},
["Pilhagem Marcada pela Tempestade"] = {
1214033,
},
["Conectado à Energia"] = {
1214044,
},
["Generic - Despawn if Aura Expired [DNT]"] = {
1214047,
},
["Desviar Energia para os Escudos"] = {
1214052,
1217667,
},
["Treasure - Complex 03 - Mail Chute 01 - Distribute Mail 02a - Activate Object [DNT]"] = {
1214054,
},
["Subdelegados de Brejânio"] = {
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
["Convocar Bando"] = {
1214078,
1214084,
},
["Guinchado Territorial"] = {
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
["Inframina - Jakamita - Lançador"] = {
1214106,
},
["Inframina - Jakamita - Corpo a Corpo"] = {
1214107,
},
["Inframina - Jakamita - Longo Alcance"] = {
1214108,
},
["Inframina - Cartéis - Longo Alcance"] = {
1214109,
},
["Inframina - Cartéis - Lançador"] = {
1214111,
},
["Inframina - Cartéis - Corpo a Corpo"] = {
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
["Evocar Inframina - Jakamita - Chefe Pessoal"] = {
1214116,
},
["Evocar Inframina - Cartéis - Chefe Pessoal"] = {
1214119,
},
["Bomba-relógio Chutável"] = {
1214126,
},
["[DNT] Maintain Summon Rat!"] = {
1214127,
},
["Músicas Fantarráticas"] = {
1214129,
1214134,
},
["Explosão Temporizada"] = {
1214130,
},
["Combinar Poderes do Megameca"] = {
1214131,
},
["Treasure - Complex 03 - P.O.S.T. Master 2.0 Teleport Back Impact [DNT]"] = {
1214141,
},
["Sonhos Natalinos"] = {
1214142,
},
["Silenciar com Gritos"] = {
1214144,
1214213,
},
["Lançador de Bomba-relógio"] = {
1214147,
1214148,
1214149,
1217885,
},
["Diamante Jastor"] = {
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
["ANTIGO ANTIGO"] = {
1214189,
},
["Test Removal (DNT)"] = {
1214191,
},
["Carregar Teia"] = {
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
["Mercadorias Roubadas"] = {
1214202,
1214231,
},
["Selar Relíquia"] = {
1214203,
1216190,
},
["Vapores Sombrios"] = {
1214209,
},
["11.1 Delves - Nerubians04 - V05 - Pickup Object + Load Ballista: Summon Object (Hufton)"] = {
1214211,
},
["[DNT]Bronze Dragon Sleep Aura"] = {
1214212,
},
["Craterização"] = {
1214217,
1214222,
1214226,
},
["Teleportador Remoto"] = {
1214227,
},
["Learn Warband Scene Test"] = {
1214228,
},
["Blindagem à Prova de Armagedom"] = {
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
["Muralha de Raízes"] = {
1214237,
},
["[DNT] Crab Spawn"] = {
1214243,
},
["[DNT] Covered in Kaja'mite"] = {
1214247,
},
["Jakaforça"] = {
1214250,
1214252,
1219679,
},
["Anotando Pedidos"] = {
1214253,
},
["Ping Ottuk (DNT)"] = {
1214255,
},
["Eufórico!"] = {
1214260,
},
["Feixe do Impacto Mental"] = {
1214262,
1214344,
},
["Gêiser de Visgo"] = {
1214264,
},
["Respingos de Sangue Negro"] = {
1214265,
1214267,
},
["Seletor de Efeito de Terreno"] = {
1214277,
},
["Black Blood Beam Cosmetic"] = {
1214282,
},
["Livro do Sacradita"] = {
1214287,
},
["Foco do Mestre Forjador"] = {
1214288,
},
["Coletor do Caos"] = {
1214311,
1214312,
},
["Coletor de Esporos do Caos"] = {
1214316,
},
["Raio Aterrador"] = {
1214317,
1214318,
1214319,
1214320,
},
["Removendo Dispositivo da Guarda Sombria"] = {
1214321,
},
["Estilhaços Miniatura de Relíquia Amorfa"] = {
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
["Estilhaço do Ídolo de Ponta de Flecha de Porcelana"] = {
1214336,
},
["Plantar Bombas"] = {
1214337,
},
["Explosão de Pilha de Bombas"] = {
1214338,
1214341,
1214343,
},
["Fragmentos do Ídolo de Ferro Não Tão Inquebrável"] = {
1214339,
},
["Estilhaços de Badulaque"] = {
1214342,
},
["Revolução!"] = {
1214346,
},
["Treasure (DNT)"] = {
1214348,
1248331,
1214356,
},
["Estilhaço Gigante de Relíquia Amorfa"] = {
1214350,
},
["Hobgoblin Crate Hold (Top Only) [DNT]"] = {
1214353,
},
["[DNT] Game Points"] = {
1214354,
},
["Deslocamento de Efêmera"] = {
1214358,
1214367,
},
["Goblin  Chest (DNT)"] = {
1214360,
},
["Onda de Sangue Negro"] = {
1214363,
1214412,
},
["Ping AWAY [DNT]"] = {
1214368,
},
["DESTRUIÇÃO TOTAL!!!"] = {
1214369,
1214448,
1214590,
1230347,
},
["[DNT] Cancel Maintain Danagh Summon"] = {
1214375,
},
["Segurando a Cerveja de Chon"] = {
1214396,
1214516,
1214517,
},
["Regeneração Sanguínea"] = {
1214404,
},
["Segurando a Cerveja de Chen"] = {
1214420,
1214514,
1214515,
},
["Repeatable Event - Dastardly Duos - First Run - Quest Credit"] = {
1214431,
},
["Ajustando o Controle"] = {
1214433,
1214452,
},
["Indumentária: Vestimenta do Escriba de Runas"] = {
1214435,
},
["Indumentária: Roupa do Batedor Sangrento"] = {
1214436,
},
["Indumentária: Paramentos do Esfolador de Hidras"] = {
1214437,
},
["Indumentária: Armadura Quebra-marés"] = {
1214438,
},
["Indumentária: Vestuário do Luminar Aventureiro"] = {
1214439,
},
["Indumentária: Vestuário do Viajante Sagrado"] = {
1214441,
},
["Infusão de Fogo Demoníaco"] = {
1214442,
},
["Indumentária: Roupas Confortáveis da Praia Paradisíaca"] = {
1214443,
},
["Indumentária: Roupas Banhadas pelo Sol"] = {
1214444,
},
["Indumentária: Roupa do Bordoeiro Enferrujado"] = {
1214445,
},
["Indumentária: Roupas Confortáveis do Cruzeiro pelos Mares do Sul"] = {
1214446,
},
["Indumentária: Farpela do Equipamento de Resgate"] = {
1214447,
},
["[DNT] Give Meat"] = {
1214449,
},
["Indumentária: Uniforme do Embaixador Desperto"] = {
1214450,
},
["Arthas Transform [DNT]"] = {
1214456,
1216626,
1218333,
},
["Virassangue"] = {
1214458,
1214812,
},
["Tiro de Mestre"] = {
1214464,
1214468,
1217723,
},
["Ping RETURN [DNT]"] = {
1214465,
},
["Coleira do Caos"] = {
1214469,
1247512,
1250719,
1282779,
1282783,
1285496,
},
["Oração de Cura"] = {
1214471,
},
["Ataque de Treinamento"] = {
1214474,
},
["Orgulho do Príncipe"] = {
1214476,
},
["Revés Magistral"] = {
1214478,
},
["Cobertura Sinistra"] = {
1214483,
},
["Ataque Sangrento"] = {
1214486,
},
["Aguardando o Pedido"] = {
1214487,
},
["Indumentária: Induto do Marujo de Porão"] = {
1214488,
},
["Indumentária: Induto do Marinheiro Furtado"] = {
1214489,
},
["Indumentária: Induto Manchado de Sal"] = {
1214490,
},
["Crítica Ferrenha"] = {
1214492,
1257877,
1257981,
},
["Não Pegando Fogo"] = {
1214498,
},
["Goblin Sign hold and Sit [DNT]"] = {
1214499,
},
["Canhão Sangrento"] = {
1214503,
1214505,
},
["Engenhosidade Goblínica"] = {
1214504,
},
["Efeito de Portal: Tempestade do Caos"] = {
1214506,
},
["Portal: Tempestade do Caos"] = {
1214507,
1225695,
},
["Acidente de Trabalho"] = {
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
["Escrivaninha-na-caixa"] = {
1214519,
},
["[DNT] Testing Dummy Anim Kit"] = {
1214524,
1233083,
1233087,
},
["Transformar em Energia Fásica"] = {
1214525,
1214526,
},
["Observador Fásico"] = {
1214528,
},
["Marcador de Caminhada Temporal de Cata"] = {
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
["Cilindros"] = {
1214544,
},
["Mirtilo Máximo de Luxo"] = {
1214551,
1248417,
},
["Salsicha no PALITÃO"] = {
1214552,
},
["Cilindros de Atordoamento"] = {
1214553,
},
["Ostra O-strondosa Ômega"] = {
1214555,
1248415,
},
["L-apocalipse de Laranja Absoluto"] = {
1214556,
1248410,
},
["Fixação Explosiva"] = {
1214558,
1214562,
},
["Cilindros de Caveira"] = {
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
["Mania de Mangoro Suprema"] = {
1214574,
1248416,
},
["Jaka'Clássica Sabor Original"] = {
1214575,
1248409,
},
["Abstinência de Jaka'Cola"] = {
1214577,
1248411,
},
["Pico de Glicose de Jaka'Cola"] = {
1214578,
1248412,
},
["Vulcão de Sabores de Jaka'Cola"] = {
1214579,
1248413,
},
["Jaka'Cola Extra Doce"] = {
1214580,
1248414,
},
["Grânulo do Caos"] = {
1214582,
1214610,
1214619,
},
["Apresentando a Guarda Goblínica Deluxe!"] = {
1214585,
},
["Chave Rúnica Turbulenta"] = {
1214587,
},
["Chave Rúnica Ciclônica"] = {
1214588,
},
["Chave Rúnica Torrencial"] = {
1214589,
},
["Chave Rúnica Rodopiante"] = {
1214592,
},
["Chave Rúnica Trovejante"] = {
1214593,
},
["Distintivo de Fã de Jaka'Cola"] = {
1214596,
},
["Grânulo do Caos A"] = {
1214597,
},
["Esnórquel Goblínico"] = {
1214605,
},
["Evocar Verme Vil"] = {
1214606,
1214613,
},
["Bombardeio Bombástico Bombadão"] = {
1214607,
1214611,
1214616,
1214642,
1216444,
1216445,
},
["Cancelar Aura: Carregando um Goblin Inconsciente"] = {
1214615,
},
["(DNT) Override - Put Down the Goblin"] = {
1214617,
},
["Reunião Barulhenta"] = {
1214620,
1214625,
},
["Bomba de Piscina"] = {
1214621,
},
["Ponto pra Dormir"] = {
1214626,
},
["Engaste de Grânulo do Caos"] = {
1214627,
},
["Almofada Pulapula"] = {
1214633,
1214635,
1214639,
1214648,
},
["Escorrega de Ouro"] = {
1214643,
},
["Luz Vil"] = {
1214646,
},
["Marcador da Caminhada Temporal de Mists"] = {
1214654,
},
["Esmagamento Sangrento"] = {
1214657,
},
["Essa Vale Ouro!"] = {
1214660,
},
["Tecnologia de Escudo Premium"] = {
1214670,
1214672,
},
["Tremor Secundário de Azerita"] = {
1214673,
},
["Projétil de Jakamita"] = {
1214674,
},
["Agitar e Borrifar"] = {
1214677,
},
["[DNT] Evolved Spawn Spell"] = {
1214678,
},
["Pancada com a Picareta"] = {
1214679,
},
["[DNT] Snapdragon Progress Update"] = {
1214684,
},
["Armas Eletrocarregadas"] = {
1214689,
},
["[DNT] Teleporter: Set Data Element"] = {
1214709,
},
["Marcador de Caminhada Temporal de Legion"] = {
1214713,
},
["[DNT] Devour"] = {
1214721,
1217636,
},
["Ping Supporter Gossip [DNT]"] = {
1214723,
},
["Borrifar Remédio"] = {
1214729,
1214732,
},
["Cosmic Empowerment"] = {
1214734,
},
["Provocação Desmoralizante"] = {
1214738,
1214739,
},
["Foguetes Sobrecarregados"] = {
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
["Orbe do Arquivista Defeituoso"] = {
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
["Distorção Máxima"] = {
1214780,
1214801,
},
["Goblin Hold Potion and Talk [DNT]"] = {
1214782,
},
["Transmogrificar"] = {
1214783,
1214790,
1214794,
},
["Goblin Hold Dynamite and Talk [DNT]"] = {
1214786,
},
["Amplificador de Mecanúcleo"] = {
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
["Evento Repetível - Duplas da Discórdia - Monstro - Contador de Dano"] = {
1214793,
},
["Rowdy Crowd (DNT)"] = {
1214795,
1220486,
},
["Cancelar Aura: Borrifar Remédio"] = {
1214797,
},
["Batida de Broca"] = {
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
["Entrar no Retalhador Antianticongelante"] = {
1214820,
1214821,
},
["Eu Que Fiz!"] = {
1214823,
},
["Não, Eu Que Fiz!"] = {
1214826,
},
["Nulificador de Realimentação"] = {
1214829,
},
["[DNT] A Threatening Letter"] = {
1214833,
},
["Erguer Recipiente"] = {
1214834,
},
["Bioimpressora Tridimensional"] = {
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
["Bomba Gelada"] = {
1214837,
1214838,
1214984,
},
["[DNT] Interrupt Proc Checker"] = {
1214840,
},
["[DNT] Misplaced Work Order"] = {
1214841,
},
["Poça de Imundície"] = {
1214842,
1214845,
},
["[DNT] Extractor Drill X-78 Safety Guide"] = {
1214846,
},
["Ventos da Fortuna Misteriosa"] = {
1214848,
1287282,
},
["Ninho Vazio"] = {
1214849,
},
["Pilotando Retalhador"] = {
1214854,
},
["Detonar Bomba Gelada"] = {
1214855,
1214870,
},
["Pintura: Neutra"] = {
1214860,
},
["Pintura: Azul de Rolagem"] = {
1214861,
},
["Pintura: Verde Goblínico"] = {
1214862,
},
["Míssil Antianticongelante"] = {
1214863,
1214877,
},
["Pintura: Vermelho Rubrificante"] = {
1214865,
},
["Pintura: Amarelo Bolo Amarelo"] = {
1214866,
},
["Fardo de Fogos Festivos"] = {
1214872,
1214878,
1214910,
},
["Manifestação Violenta"] = {
1214874,
},
["Ciclo de Ódio"] = {
1214887,
1214890,
},
["Pegadas Geladas"] = {
1214889,
},
["Biocombustível"] = {
1214892,
1216666,
1216667,
1216668,
1248433,
},
["Baixa Gravidade"] = {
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
["Evento Repetível - Duplas da Discórdia - Pontuação - Atual (durante a luta)"] = {
1214915,
},
["[DNT] Gallywix's Notes"] = {
1214916,
},
["Devastacéu do Ocaso"] = {
1214920,
},
["Coletar Lata"] = {
1214923,
},
["Sopro de Lesma"] = {
1214926,
1216468,
1216469,
},
["[DNT] Skip: 9.0 Campaign"] = {
1214929,
},
["Sem Igual"] = {
1214933,
},
["Encrenca em Dobro"] = {
1214934,
},
["Explodemaster3000"] = {
1214939,
1214941,
1214945,
1215195,
},
["Ripa-carne Ur'zul"] = {
1214940,
},
["Draga Sísmica"] = {
1214943,
1214952,
},
["Cria de Sinestra"] = {
1214946,
},
["Invocar Espírito"] = {
1214950,
},
["Soco Decisivo"] = {
1214953,
},
["Rasteira Decisiva"] = {
1214954,
},
["Chuva Ilegal"] = {
1214961,
1214962,
1214968,
1216938,
},
["[DNT] Boss Check"] = {
1214973,
},
["Quílen de Crina Cúprea"] = {
1214974,
},
["[DNT] Engulfing Flames"] = {
1214976,
1214983,
1214999,
},
["Arco Irrompente"] = {
1214991,
},
["Dedetização"] = {
1214992,
1214995,
1214997,
1214998,
1215000,
},
["Instrumento"] = {
1215001,
},
["Mapa"] = {
1215003,
1224752,
},
["Trompa do Alto-mar"] = {
1215004,
1215008,
},
["Forma de Energia Destruída"] = {
1215005,
},
["Torreta de Raios"] = {
1215006,
1218299,
},
["Forma de Energia Destruída - Teleporte"] = {
1215007,
},
["Ativar Tanqueiro de Visgo"] = {
1215009,
},
["Poção de Bomba"] = {
1215011,
},
["Guiando o Tanqueiro de Visgo"] = {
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
["É Esse, Chefe?"] = {
1215015,
},
["Aspirar Visgo"] = {
1215018,
1215019,
1215020,
1223213,
},
["Ventos de Ohn'ahrana"] = {
1215021,
},
["Criação de Grânulo"] = {
1215027,
1243126,
},
["Criação de Grânulo A"] = {
1215028,
},
["Criação de Grânulo B"] = {
1215029,
},
["Criação de Grânulo C"] = {
1215030,
},
["Criação de Grânulo D"] = {
1215031,
},
["Marca do Matador"] = {
1215032,
},
["Mísseis de Espoleta Longa"] = {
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
["Ativador de Emergência de Elo Vital"] = {
1215051,
1215066,
},
["Murro de Platina"] = {
1215065,
},
["Push Test (DNT)"] = {
1215069,
},
["RTC - Cancel All Player Actions (DNT)"] = {
1215070,
},
["Aceleração Desbloqueada"] = {
1215077,
},
["<DNT> Small Selected"] = {
1215079,
},
["Foguete Pacifista"] = {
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
["Coquetel de Sombrafuso"] = {
1215084,
},
["Chupetígnea"] = {
1215086,
1215982,
},
["[DNT] Electrified Water"] = {
1215088,
},
["Táticas Evasivas"] = {
1215090,
},
["11.1, Conjunto de Classe - DPS de Longo Alcance - 2pç"] = {
1215097,
},
["[DNT] In Rift Event"] = {
1215098,
},
["Mente de Aço - Ventobravo"] = {
1215113,
},
["[DNT] Rat Knife"] = {
1215123,
},
["Completion Cleanup [DNT]"] = {
1215126,
1215131,
},
["Poção de Silêncio"] = {
1215127,
1215134,
1215135,
1215272,
1215276,
1215287,
},
["Pouso Pacifista"] = {
1215129,
},
["Mago, Fogo, 11.1, Conjunto de Classe, 2 pç"] = {
1215132,
},
["Mago, Gelo, 11.1, Conjunto de Classe, 2 pç"] = {
1215133,
},
["Mago, Arcano, 11.1, Conjunto de Classe, 2 pç"] = {
1215136,
},
["Mente de Aço - Orgrimmar"] = {
1215138,
},
["Lança-chamas da Paz"] = {
1215139,
},
["Paraquedas Dourado"] = {
1215140,
1215144,
1215149,
},
["Bebida Derramada"] = {
1215153,
1215154,
1215158,
1215833,
},
["Invisibility [DNT]"] = {
1215162,
},
["Parasita de Sangue Negro"] = {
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
["Localizador de Equipamento Seguro Até Demais"] = {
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
["Estrelas do Chuva Ilegal"] = {
1215203,
},
["RP Cena 0013 Acidente de Tanque de Guerra"] = {
1215207,
},
["Área de Sabotagem"] = {
1215208,
1215209,
},
["Bússola da Expedição"] = {
1215211,
},
["Incensário do Priorado"] = {
1215214,
},
["Caixa Ignitora Arathi"] = {
1215215,
},
["Diagramas da Aeronau"] = {
1215216,
},
["Tocha do Luminar"] = {
1215217,
},
["Globo Fluvial do Jurado de Freya"] = {
1215219,
},
["Astroglobo Portátil"] = {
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
["Fingir de Morto Permanente (Sem Anim, Atordoamento, Não Rastreável)"] = {
1215236,
1217923,
},
["Nova Azul - Transmitindo"] = {
1215237,
},
["Taco Precioso do Papai"] = {
1215238,
1215321,
},
["Divindade"] = {
1215241,
1216314,
},
["WQ - Complex 03 - Throw Mail at Mailbox [DNT]"] = {
1215243,
},
["Santidade Eterna"] = {
1215245,
},
["[DNT] Oculeth Hungers"] = {
1215246,
},
["Indumentária: Vestimenta do Bosque Perverso"] = {
1215252,
},
["Indumentária: Loriga do Zelote do Crepúsculo"] = {
1215261,
},
["Indumentária: Socapa do Caçador do Crepúsculo"] = {
1215262,
},
["Indumentária: Paramentos do Acólito do Crepúsculo"] = {
1215263,
},
["Luz Dispersiva"] = {
1215265,
1215266,
},
["Geração de Forma de Energia - Teleporte"] = {
1215269,
},
["Blindagem Descartada"] = {
1215274,
},
["Celeridade Sagrada"] = {
1215275,
},
["Escudo Comicamente Grande"] = {
1215277,
1215331,
},
["Evento Repetível - Duplas da Discórdia - Abrir Portão"] = {
1215280,
},
["Evento Repetível - Duplas da Discórdia - Fechar Portão"] = {
1215282,
},
["Interrupting Potion Visual (DNT)"] = {
1215283,
},
["Alcance de N'Zoth"] = {
1215284,
1215285,
},
["Localizar Equipamento Seguro Até Demais"] = {
1215286,
},
["[DNT] Event Kill Count Increaser"] = {
1215290,
},
["[DNT] Event Kill Count Tracker Aura"] = {
1215291,
},
["Protótipo de Cilindro de Heroísmo"] = {
1215305,
1215320,
},
["Indumentária: Vestimenta do Sacerdote de Karabor"] = {
1215307,
},
["Indumentária: Paramentos do Artífice de Shattrath"] = {
1215310,
},
["Indumentária: Equipamento de Caça do Penhasqueiro de Gorgrond"] = {
1215311,
},
["Location Credit [DNT]"] = {
1215312,
},
["Indumentária: Placa de Guarda do Anacoreta da Lua Negra"] = {
1215314,
},
["Mecamiga Maya"] = {
1215317,
},
["Evento Repetível - Duplas da Discórdia - Widget de Tempo Restante"] = {
1215318,
},
["Sacerdote, Sagrado, 11.1, Conjunto de Classe, 2 pç"] = {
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
["Energia Turbulenta"] = {
1215325,
},
["Alerta de Escudo Versão 0.76"] = {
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
["Papai Ficaria Orgulhoso"] = {
1215336,
},
["Bomba Tilintadora"] = {
1215337,
},
["Indumentária: Socapa do Espreitador da Invasão"] = {
1215340,
},
["Indumentária: Equipamento do Reparador de Batalha da Costa Partida"] = {
1215342,
},
["Indumentária: Kit do Caçador de Dracos"] = {
1215343,
},
["Indumentária: Equipamento de Batalha do Guerreiro Drekirjar"] = {
1215344,
},
["Seguro!"] = {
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
["Transbordamento Caótico"] = {
1215350,
1270077,
1270078,
1270082,
1270084,
},
["Regoblinador Atômico"] = {
1215362,
},
["Atomicamente Regoblinado"] = {
1215363,
},
["Aquela Geladinha"] = {
1215364,
},
["Entusiasta da Jaka'Cola"] = {
1215373,
},
["Coquetel de Cardo"] = {
1215381,
},
["Reserva Especial Tocada pelo Sol"] = {
1215386,
1219516,
1219517,
1219518,
1223585,
},
["Cliente Impaciente"] = {
1215398,
},
["Projétil de Bebida"] = {
1215399,
},
["Pisada de Meca"] = {
1215401,
1215403,
},
["Indumentária: Paramentos do Terrano Desperto"] = {
1215407,
},
["Indumentária: Paramentos do Terrano Vinculado à Pedra"] = {
1215408,
},
["Corda do Zepelim"] = {
1215419,
},
["Chassis do Arquivista"] = {
1215422,
},
["Lanterna do Maquinista"] = {
1215458,
},
["Gema Cintilante"] = {
1215459,
},
["Sentar-se no Caixote"] = {
1215460,
1223054,
1244066,
1244080,
1281675,
},
["Caixote de Suprimentos Desperto"] = {
1215461,
},
["Banco de Dados do Arquivista"] = {
1215462,
},
["[DNT] Phase Crystal"] = {
1215466,
},
["[DNT] Phase Diving Summon"] = {
1215469,
1217497,
},
["Estilhaço da Câmara Cintilante"] = {
1215470,
1216785,
},
["[DNT] Summon Missile"] = {
1215471,
1254549,
},
["Pisantes do Vento"] = {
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
["Golpe Vorpal"] = {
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
["Sacerdote, Disciplina, 11.1, Conjunto de Classe, 2 pç"] = {
1215500,
},
["Druida, Restauração, 11.1, Conjunto de Classe, 2 pç"] = {
1215502,
},
["Convocar Chegados"] = {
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
["Paladino Sagrado 11.1, Conjunto de Classe, 2 pç"] = {
1215533,
},
["Xamã, Restauração, 11.1, Conjunto de Classe, 2 pç"] = {
1215538,
},
["Monge, Tecelão da Névoa, 11.1, Conjunto de Classe, 2 pç"] = {
1215543,
},
["Ferrado"] = {
1215547,
1216508,
1216509,
1216511,
1216513,
},
["Conjurante, Preservação, 11.1, Conjunto de Classe, 2 pç"] = {
1215549,
},
["<DNT> Disable Jobs"] = {
1215552,
},
["Fúria Desarmada"] = {
1215560,
},
["Fogos de Artifício na Iminência de Explodir"] = {
1215564,
},
["<DNT> Detect Turbo"] = {
1215565,
},
["Cortar o Fio!"] = {
1215566,
},
["<DNT> Not On Job"] = {
1215571,
},
["Espiráculos de Mana"] = {
1215572,
1215573,
},
["<DNT> Highlight Boost Small"] = {
1215575,
},
["Presente Explosivo"] = {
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
["Fiação Defeituosa"] = {
1215591,
1215595,
},
["[DNT]Arena Boss Energy"] = {
1215593,
},
["[DNT]Arena Boss Energy (Rage)"] = {
1215596,
},
["Ciclo da Predação"] = {
1215601,
},
["Fogos de Artifício Explosivos"] = {
1215603,
1215604,
},
["<DNT> Lock Mount"] = {
1215606,
},
["Monge, Tecelão da Névoa, 11.1, Conjunto de Classe, 4 pç"] = {
1215609,
},
["Conjurante, Preservação, 11.1, Conjunto de Classe, 4 pç"] = {
1215610,
},
["Xamã, Restauração, 11.1, Conjunto de Classe, 4 pç"] = {
1215611,
},
["Decidindo"] = {
1215612,
},
["Paladino, Sagrado, 11.1, Conjunto de Classe, 4 pç"] = {
1215613,
},
["Pronto para Pedir"] = {
1215614,
},
["Druida, Restauração, 11.1, Conjunto de Classe, 4 pç"] = {
1215619,
},
["Sacerdote, Disciplina, 11.1, Conjunto de Classe, 4 pç"] = {
1215621,
1217031,
},
["Sacerdote, Sagrado, 11.1, Conjunto de Classe, 4 pç"] = {
1215623,
},
["Mago, Arcano, 11.1, Conjunto de Classe, 4 pç"] = {
1215624,
},
["Mago, Gelo, 11.1, Conjunto de Classe, 4 pç"] = {
1215629,
},
["Mago, Fogo, 11.1, Conjunto de Classe, 4 pç"] = {
1215632,
},
["Caçador, Precisão, 11.1, Conjunto de Classe, 2 pç"] = {
1215633,
},
["Caçador, Domínio das Feras, 11.1, Conjunto de Classe, 2 pç"] = {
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
["Caçador, Domínio das Feras, 11.1, Conjunto de Classe, 4 pç"] = {
1215644,
},
["Caçador, Precisão, 11.1, Conjunto de Classe, 4 pç"] = {
1215645,
},
["Anotar o Pedido"] = {
1215646,
},
["Repeatable Event - Dastardly Duos - Powerup - Time Bomb (UNUSED)"] = {
1215649,
},
["Designador de Alvos"] = {
1215672,
},
["Xamã, Elemental, 11.1, Conjunto de Classe, 2 pç"] = {
1215675,
},
["Xamã, Elemental, 11.1, Conjunto de Classe, 4 pç"] = {
1215676,
},
["Bomba de Lodo"] = {
1215677,
1215684,
1215686,
},
["Bruxo, Suplício, 11.1, Conjunto de Classe, 2 pç"] = {
1215678,
},
["Bruxo, Demonologia, 11.1, Conjunto de Classe, 2 pç"] = {
1215679,
},
["Bruxo, Destruição, 11.1, Conjunto de Classe, 2 pç"] = {
1215680,
},
["Bruxo, Destruição, 11.1, Conjunto de Classe, 4 pç"] = {
1215681,
},
["Bruxo, Demonologia, 11.1, Conjunto de Classe, 4 pç"] = {
1215682,
},
["Bruxo, Suplício, 11.1, Conjunto de Classe, 4 pç"] = {
1215683,
},
["Conjurante, Devastação, 11.1, Conjunto de Classe, 2 pç"] = {
1215687,
},
["Conjurante de Aprimoramento 11.1 Conjunto de Classe de 2 Peças"] = {
1215689,
},
["Conjurante de Aprimoramento 11.1 Conjunto de Classe de 4 Peças"] = {
1215691,
},
["Conjurante, Devastação, 11.1, Conjunto de Classe, 4 pç"] = {
1215692,
},
["Impacto de Meleca"] = {
1215693,
},
["Druida, Equilíbrio, 11.1, Conjunto de Classe, 2 pç"] = {
1215695,
},
["Druida, Equilíbrio, 11.1, Conjunto de Classe, 4 pç"] = {
1215698,
},
["Sacerdote, Sombra, 11.1, Conjunto de Classe, 2 pç"] = {
1215702,
},
["Sacerdote, Sombra, 11.1, Conjunto de Classe, 4 pç"] = {
1215703,
},
["Escuridão Pulsante"] = {
1215705,
1215706,
1223211,
1223212,
},
["Paladino Retribuição 11.1, Conjunto de Classe, 2 pç"] = {
1215707,
},
["Paladino Retribuição 11.1, Conjunto de Classe, 4 pç"] = {
1215709,
},
["Xamã, Aperfeiçoamento, 11.1, Conjunto de Classe, 2 pç"] = {
1215710,
},
["Xamã, Aperfeiçoamento, 11.1, Conjunto de Classe, 4 pç"] = {
1215712,
},
["Guerreiro Armas 11.1, Conjunto de Classe, 2 pç"] = {
1215713,
},
["Guerreiro Fúria 11.1, Conjunto de Classe, 2 pç"] = {
1215714,
},
["Guerreiro, Fúria 11.1, Conjunto de Classe, 4 pç"] = {
1215715,
},
["Guerreiro (Armas) 11.1, Conjunto de Classe, 4 pç"] = {
1215716,
},
["Monge, Andarilho do Vento, 11.1, Conjunto de Classe, 2 pç"] = {
1215717,
},
["Monge, Andarilho do Vento 11.1, Conjunto de Classe, 4 pç"] = {
1215718,
},
["Ladino, Assassinato, 11.1, Conjunto de Classe, 2 pç"] = {
1215719,
},
["Ladino, Fora da Lei, 11.1, Conjunto de Classe, 2 pç"] = {
1215720,
},
["Ladino, Subterfúgio, 11.1, Conjunto de Classe, 2 pç"] = {
1215721,
},
["Ladino, Subterfúgio, 11.1, Conjunto de Classe, 4 pç"] = {
1215722,
},
["Ladino, Assassinato, 11.1, Conjunto de Classe, 4 pç"] = {
1215724,
},
["Ladino, Fora da Lei, 11.1, Conjunto de Classe, 4 pç"] = {
1215725,
},
["Cavaleiro da Morte, Profano, 11.1, Conjunto de Classe, 2 pç"] = {
1215726,
},
["Cavaleiro da Morte, Gelo, 11.1, Conjunto de Classe, 2 pç"] = {
1215727,
},
["Cavaleiro da Morte, Profano, 11.1, Conjunto de Classe, 4 pç"] = {
1215728,
},
["Cavaleiro da Morte, Gelo, 11.1, Conjunto de Classe, 4 pç"] = {
1215729,
1222722,
},
["Caçador, Sobrevivência, 11.1, Conjunto de Classe, 2 pç"] = {
1215730,
},
["Caçador de Demônios, 11.1, Devastação, Conjunto de Classe, 2 pç"] = {
1215731,
},
["Sacrifício Necessário"] = {
1215732,
1217055,
},
["Druida, Feral, 11.1, Conjunto de Classe, 2 pç"] = {
1215734,
},
["Druida, Feral 11,1, Conjunto de Classe, 4 pç"] = {
1215735,
},
["[DNT]Arena Boss Tracking Aura"] = {
1215746,
},
["Último Desejo"] = {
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
["Limolã Encharcada"] = {
1215759,
},
["Carga acumulada"] = {
1215761,
1215770,
},
["[DNT] grant item: Harvested Energy"] = {
1215767,
},
["Impacto Goblomagnético"] = {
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
["Carregando Baterias"] = {
1215775,
},
["Crepitações Arcanas"] = {
1215784,
},
["Recondicionamento Goblínico"] = {
1215789,
},
["Evento Repetível - Duplas da Discórdia - Aura de Pirotecnia"] = {
1215794,
},
["Foguete Muito Forte"] = {
1215806,
1215809,
},
["Herói do Povo"] = {
1215815,
1215821,
},
["Evento Repetível - Duplas da Discórdia - Câmera"] = {
1215827,
},
["Entidade Sombria"] = {
1215831,
1219590,
},
["Holding Plate [DNT]"] = {
1215832,
},
["[NOT USED] Push Loot: Welcome Bundle Drop"] = {
1215843,
},
["Coletar Energia Colhida"] = {
1215854,
},
["Surto Errático"] = {
1215855,
1237099,
1257103,
},
["Turn Guardian into NPC [DNT]"] = {
1215856,
1269447,
},
["Megamagnetização"] = {
1215858,
1216503,
1216504,
},
["Impacto de Rebimboca"] = {
1215870,
},
["Repeatable Event - Dastardly Duos - Camera Bunny - Approach Me"] = {
1215873,
},
["Gritando pro Chão"] = {
1215875,
},
["Fatia Cristalina"] = {
1215877,
},
["Evento Repetível - Duplas da Discórdia - Animatronic"] = {
1215882,
},
["Flutuante"] = {
1215883,
1222909,
},
["Evento Repetível - Duplas da Discórdia - Animatronic - Saída de Vapor"] = {
1215886,
},
["Raio Lêisio de Bolso"] = {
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
["Entropia Devoradora"] = {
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
["Imbuir Energia Colhida"] = {
1215900,
},
["Impacto Ofensivo"] = {
1215903,
},
["Canhão da Chacina"] = {
1215905,
1215907,
1215909,
},
["Vulnerabilidade a Entropia Devoradora"] = {
1215911,
},
["Evento Repetível - Duplas da Discórdia - Animatronic - Criar Equipamento"] = {
1215913,
},
["Evento Repetível - Duplas da Discórdia - Animatronic - Perder Equipamento"] = {
1215914,
},
["Bomba Nula"] = {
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
["Cortando Bife"] = {
1215955,
},
["Garra Estremecente"] = {
1215957,
},
["Cortando o Queijo"] = {
1215968,
},
["Bife"] = {
1215972,
},
["Queijo"] = {
1215974,
},
["Envenenar!"] = {
1215975,
1215979,
},
["Druida, Guardião, 11.1, Conjunto de Classe, 2 pç"] = {
1215986,
},
["Paladino Proteção 11.1, Conjunto de Classe, 2 pç"] = {
1215987,
},
["Druida, Guardião, 11.1, Conjunto de Classe, 4 pç"] = {
1215988,
},
["Paladino, Proteção, 11.1, Conjunto de Classe, 4 pç"] = {
1215989,
},
["Caçador de Demônios, Vingança, 11.1, Conjunto de Classe, 2 pç"] = {
1215990,
},
["Caçador de Demônios, 11.1, Vingança, Conjunto de Classe, 4 pç"] = {
1215991,
},
["Cavaleiro da Morte, Sangue, 11.1, Conjunto de Classe, 2 pç"] = {
1215992,
},
["Cavaleiro da Morte, Sangue, 11.1, Conjunto de Classe, 4 pç"] = {
1215993,
},
["Guerreiro Proteção 11.1, Conjunto de Classe, 2 pç"] = {
1215994,
},
["Guerreiro Proteção 11.1, Conjunto de Classe, 4 pç"] = {
1215995,
},
["Monge, Mestre Cervejeiro, 11.1, Conjunto de Classe, 2 pç"] = {
1215996,
},
["Monge, Mestre Cervejeiro, 11.1, Conjunto de Classe, 4 pç"] = {
1215997,
},
["Projétil Animador"] = {
1215998,
1224307,
},
["Anime-se!"] = {
1216001,
},
["[DNT] Summon Warp Stalker"] = {
1216037,
},
["[DNT]Arcane Beam to Broom"] = {
1216041,
},
["Salto de Rajada"] = {
1216042,
1283371,
},
["[DNT] Soup Spoon Dummy Bunny"] = {
1216045,
},
["[DNT]Arcane Beam to Spoon"] = {
1216046,
},
["Explosão de Nulidade"] = {
1216048,
},
["Goblin Hold Robot Toy and Talk [DNT]"] = {
1216052,
},
["Estouro de Entropia"] = {
1216055,
1271065,
1271066,
},
["Ve'nari Vê o Estilhaço de Alma"] = {
1216057,
},
["(DNT) General Credit"] = {
1216058,
},
["Tempestade de Plumas"] = {
1216059,
1216063,
1216087,
},
["Evento Repetível - Duplas da Discórdia - Pontuação - Pós-luta"] = {
1216060,
},
["{DNT] Void Decal 01"] = {
1216061,
},
["Caçador, Sobrevivência, 11.1, Conjunto de Classe, 4 pç"] = {
1216064,
},
["(DNT) Override - Deploy Bot 01"] = {
1216072,
},
["Lambança"] = {
1216073,
1216074,
1216077,
},
["Enjoado"] = {
1216076,
1223590,
1223594,
},
["Projétil de Comida"] = {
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
["Fisgando"] = {
1216089,
},
["Seahorn Knockback Area [DNT]"] = {
1216090,
},
["Entrar na Fila para o Rei do Cromo"] = {
1216094,
},
["Voltar do Rei do Cromo"] = {
1216095,
},
["Ornamentos da Borboleta Perolada"] = {
1216097,
},
["Chapéu de Fogos de Artifício"] = {
1216099,
1216102,
},
["Hobgoblin Incense hold [DNT]"] = {
1216100,
},
["Evento Repetível - Duplas da Discórdia - Holofote"] = {
1216101,
},
["WQ - Complex 04 - Uncollected Mana - Kill Credit to Player Only [DNT]"] = {
1216107,
},
["[DNT] Researcher Working"] = {
1216109,
},
["Lâmpada Especialmente Brilhante"] = {
1216112,
},
["Respingo da Fonte"] = {
1216116,
},
["Skiffrider Missile Aura [DNT]"] = {
1216120,
},
["Grito Desencarnado"] = {
1216124,
1216126,
1226783,
},
["Talhador de Armaduras"] = {
1216132,
},
["Armadura Dilacerante"] = {
1216133,
},
["[UNUSED]Mana Collection"] = {
1216134,
},
["Soltar Bomba Fedida"] = {
1216136,
},
["Perder as Cabeças"] = {
1216142,
1216143,
},
["Barragem do Ponto Sombrio"] = {
1216145,
1216146,
},
["Ideia Especialmente Brilhante"] = {
1216147,
},
["Ornamentos da Borboleta da Primavera"] = {
1216148,
},
["WQ - Complex 04 - Barrage Mana Forge 02a - Required Aura from Area Trigger [DNT]"] = {
1216149,
},
["Ornamentos da Monarca de Sangue"] = {
1216150,
},
["Ornamentos da Borboleta da Meia-noite"] = {
1216152,
},
["Mente de Aço"] = {
1216153,
},
["Potável Impotente"] = {
1216158,
},
["Bem-hidratado"] = {
1216159,
},
["Goblin hold Scroll [DNT]"] = {
1216160,
},
["Init"] = {
1216161,
},
["Colocar Detonador Explodido"] = {
1216162,
},
["[DNT] Void Lightning Pool"] = {
1216163,
},
["Detonador Explodido"] = {
1216166,
},
["Força Impressionante"] = {
1216167,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny A [DNT]"] = {
1216168,
},
["Dentes Envenenados"] = {
1216170,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny B [DNT]"] = {
1216171,
},
["Sangue Envenenado"] = {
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
["Sequência Vencedora!"] = {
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
["Dados Duráveis"] = {
1216185,
},
["Aumento"] = {
1216195,
},
["Caos Gotejante"] = {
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
["Eco de N'Zoth"] = {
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
["Baú Dourado"] = {
1216211,
1221100,
},
["No Hype"] = {
1216212,
},
["Azarado"] = {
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
["Escudo Estilhaçante"] = {
1216233,
},
["Artefatos Saqueados"] = {
1216235,
},
["WQ - Complex 04 - Northeast Mana Forge - Explosion Bunny B [DNT]"] = {
1216237,
},
["WQ - Complex 04 - Northeast Mana Forge - Explosion Bunny C [DNT]"] = {
1216238,
},
["Fragmentos Estilhaçados"] = {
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
["Flutuamingo Distrativo"] = {
1216285,
},
["Sorte do Ladrão"] = {
1216289,
},
["[DNT] Leave Area"] = {
1216295,
},
["Punguista"] = {
1216300,
},
["Munições de Megafragmentação"] = {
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
["Prova Grátis de Aguanegra"] = {
1216305,
},
["Glaive Carmesim"] = {
1216318,
1216502,
1216558,
1216918,
1229472,
1287453,
},
["Lanchar Sucata"] = {
1216334,
},
["Torreta de Piche"] = {
1216339,
1216344,
1216562,
},
["[DNT] Broker Hold Drink"] = {
1216392,
},
["Um toque da Luz"] = {
1216393,
1216394,
},
["Livro Tímido"] = {
1216398,
},
["Detido"] = {
1216400,
},
["Score Bonus Area Trigger"] = {
1216403,
},
["Bônus de Pontuação"] = {
1216405,
},
["[UNUSED] Prototype Volunteer"] = {
1216407,
1216408,
1216409,
1216410,
},
["Lançamento de Produto"] = {
1216411,
},
["Riding Pool Floaties + Drinking [DNT]"] = {
1216412,
},
["Feixe Fulgurante"] = {
1216414,
1216415,
},
["Serpente das Nuvens Deformada pelo Sha"] = {
1216422,
},
["Swimming + Cheering [DNT]"] = {
1216423,
},
["Romance Apimentado Inédito"] = {
1216424,
1216427,
},
["Swimming + Shouting [DNT]"] = {
1216426,
},
["Spoilers de Romances Apimentados!"] = {
1216428,
1216429,
},
["Tigre de Montaria Deformado pelo Sha"] = {
1216430,
},
["Conjunto de Chá Deformado pelo Sha"] = {
1216435,
},
["Funil de Poder"] = {
1216457,
},
["Sede de Sangue Efêmera"] = {
1216459,
},
["Corte Preciso"] = {
1216462,
},
["Lacerado"] = {
1216467,
},
["[DNT] Torch - In Combat"] = {
1216477,
},
["Holding Takeout Box [DNT]"] = {
1216478,
},
["Matriz Eletrocutante"] = {
1216491,
1216495,
1216524,
1217508,
1217766,
1217791,
1217793,
},
["11.1 Delves - Goblin - NPCs Interact - Ad on Aura - Laugh and Beg (Hufton)"] = {
1216496,
},
["Campo de Bombas"] = {
1216505,
1216515,
1216516,
1216619,
},
["Aplicar Kit de Armadura Carregado"] = {
1216517,
1216518,
1216519,
},
["Kit de Armadura Carregado"] = {
1216520,
},
["[DNT] Cosmetic Hat"] = {
1216530,
},
["Falcão de Fogo Real Fulgurante"] = {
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
["Faça com que Paguem"] = {
1216556,
},
["Crescimento de Pré-lançamento"] = {
1216560,
},
["Folia"] = {
1216564,
},
["Recarregar Sede de Sangue"] = {
1216567,
},
["Recarregar Golpe Furioso"] = {
1216568,
},
["Mísseis Vis"] = {
1216570,
1216571,
},
["Jornada Bombástica"] = {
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
["Bosque Sagrado"] = {
1216591,
},
["Ira de Kezan"] = {
1216593,
},
["Vigor de Kezan"] = {
1216594,
},
["Banca"] = {
1216601,
},
["Toxina Dente-de-rato"] = {
1216603,
1216604,
1216605,
1216606,
},
["Conditional AnimKit - Surrender [DNT]"] = {
1216616,
},
["Surrupiando"] = {
1216621,
},
["Unidade de Descarte de X-9"] = {
1216623,
1216688,
1216690,
1219401,
},
["Bebida Vermelha Duvidosa"] = {
1216625,
1216650,
},
["Aquário do Gallagio"] = {
1216628,
1216629,
},
["Descontaminar"] = {
1216631,
},
["Jogo do Baú"] = {
1216632,
},
["Pitiú"] = {
1216634,
1219402,
},
["Perto dos Peixes"] = {
1216635,
1216700,
},
["<DNT> Arrow Renderer"] = {
1216636,
},
["Giro Sangrento"] = {
1216637,
1216643,
1270805,
},
["Lança de Sharhata"] = {
1216644,
1216645,
},
["Armar Acampamento"] = {
1216648,
1217504,
1217505,
1217506,
1278769,
},
["Poluentes Excessivos"] = {
1216652,
1216656,
1216662,
},
["Revelar Intrusos"] = {
1216654,
1216659,
},
["Colocar Caixotes"] = {
1216664,
},
["Silence Potion (DNT)"] = {
1216665,
},
["Dormiu com os Peixes"] = {
1216669,
},
["Ouro em Mãos"] = {
1216671,
},
["Raio Caótico Jumbo"] = {
1216674,
1216679,
},
["Trigger Line [DNT]"] = {
1216689,
},
["Expulso"] = {
1216693,
},
["[DNT] Summon Windhunter"] = {
1216695,
1218204,
1221434,
},
["Evento Repetível - Duplas da Discórdia - Teleporte de Falagrum (50% dos Pontos de Vida)"] = {
1216704,
},
["Heroism Cannister (DNT)"] = {
1216711,
},
["Voltagem Abissal"] = {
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
["Alerta de Escudo"] = {
1216717,
},
["Travessia da Fissura"] = {
1216723,
},
["Lata de Combustível"] = {
1216731,
1216738,
1216739,
1216740,
},
["[DNT] Oil Canister Soak Visual"] = {
1216736,
},
["Surpresa da Caixa de Saques do Landro"] = {
1216746,
},
["Relógio Descartável"] = {
1216749,
},
["[DNT] Ping Locus"] = {
1216751,
},
["Canalizar: Ler Pergaminho"] = {
1216754,
},
["Relojão Descartável"] = {
1216761,
1238804,
},
["[DNT] Party Zone Visual - Rainbow"] = {
1216766,
},
["Óculos de Visgoleiro"] = {
1216771,
1218483,
},
["[DNT] Devouring Host - Void Terror Cosmetic"] = {
1216777,
},
["Pintura Nova"] = {
1216778,
1216779,
1216780,
1216781,
1216782,
},
["Investida Frontal"] = {
1216784,
1216790,
1216791,
1216792,
1216793,
},
["Caminho do Quebra-circuito"] = {
1216786,
},
["Carregando Óleo"] = {
1216788,
},
["Aura de Ouro"] = {
1216798,
},
["Aura Roxa"] = {
1216799,
},
["Aura!"] = {
1216800,
},
["Transportando Carga"] = {
1216801,
1223422,
1223430,
},
["Gerador de Polarização"] = {
1216802,
1216887,
1216893,
1217355,
1217357,
1217358,
},
["Transportando Prancheta"] = {
1216803,
},
["A Saída É Por Ali"] = {
1216806,
},
["[DNT] Battery Positive Charge Cosmetics"] = {
1216808,
},
["Batida do Gigafoguete"] = {
1216812,
},
["[DNT] Battery Negative Charge Cosmetics"] = {
1216814,
},
["Pulsar do Caos"] = {
1216815,
1216821,
1216853,
1216858,
1216943,
},
["Seta Fúngica"] = {
1216819,
1270461,
1300609,
},
["Abocanhar!"] = {
1216823,
1253148,
},
["Contorcer Sangue"] = {
1216826,
1216833,
},
["[DNT] Vexie Jump Charge"] = {
1216830,
1216835,
},
["Ruína Acídica"] = {
1216831,
1216834,
1216838,
1216842,
1216843,
},
["Tudo ou nada!"] = {
1216837,
1216841,
},
["Segurando uma chave de boca"] = {
1216846,
},
["Dardo Marcador"] = {
1216851,
},
["Raiva Lenhadora"] = {
1216852,
},
["Chamas Fortalecedoras"] = {
1216860,
1266253,
},
["Maintain Summon - Narathe [DNT]"] = {
1216861,
1216862,
},
["Bomba de Aplauso"] = {
1216867,
},
["Canalizar: Ler Livro"] = {
1216868,
},
["Canalizar: Evocar Rocha Caótica"] = {
1216869,
},
["Máscara Sem-rosto das Multidões"] = {
1216877,
1216878,
1216880,
},
["Ataque com Gosto"] = {
1216879,
},
["[DNT] PvP Override"] = {
1216883,
},
["Jaka'Cola Megalight"] = {
1216884,
},
["Deaths (DNT)"] = {
1216886,
},
["\"Remodelando\""] = {
1216894,
},
["Controle do Sonho - Reiniciar Rastreador"] = {
1216895,
},
["WQ - Complex 05 - Summon Assistant Engineer Om'vek [DNT]"] = {
1216897,
},
["[DNT] 11.2 K'aresh - Cosmetic - Broker - Carry 11ET_Ethereal_Storage_Crate01_Open"] = {
1216904,
},
["WQ - Complex 05 - Throw Random Tool [DNT]"] = {
1216908,
},
["Polarização Positiva"] = {
1216911,
1221001,
1223141,
},
["[DNT]Skardyn Spawn Cosmetic"] = {
1216912,
},
["Estagnação Flamejante"] = {
1216913,
},
["Banca Estendida"] = {
1216914,
},
["[DNT]Voidstone Cosmetic Spawn"] = {
1216915,
},
["Resíduo de Óleo Agourento"] = {
1216916,
1216921,
1216922,
},
["pontos de vida"] = {
1216920,
},
["Gigaimpulso"] = {
1216923,
},
["Conversation Aura: Talk/Point/Question/Showoff(SHADOW) [DNT]"] = {
1216924,
},
["Showoff(Shadow)>Applaud [DNT]"] = {
1216925,
},
["Redefinição de Especialização em Ferraria de Khaz Algar"] = {
1216927,
},
["Dispersão de Esporos"] = {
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
["Polarização Negativa"] = {
1216934,
1221002,
1223144,
},
["WQ - Complex 05 - Quest Item Loot Proc Aura [DNT]"] = {
1216935,
},
["Grande Entrada do Infrachefe"] = {
1216937,
},
["Estouro Fractal"] = {
1216941,
},
["Chama Vil Calcinante"] = {
1216945,
1287627,
},
["Chamas Nefastas"] = {
1216950,
},
["Colocando Cristal"] = {
1216952,
},
["Impacto de Polarização"] = {
1216965,
1216989,
},
["Impulso Sombrio"] = {
1216967,
1243942,
},
["[DNT] Amp Interact Toggle"] = {
1216969,
},
["De Volta ao Trabalho!"] = {
1216970,
},
["Sono (Zs maiores)"] = {
1216972,
1224672,
},
["DNT - Edge Glow Visual"] = {
1216975,
},
["Wattagem (Versão Lixo)"] = {
1216977,
},
["Danificada Recentemente pela Nevasca"] = {
1216988,
},
["[DNT]Energize Earth"] = {
1216990,
},
["Revelar o Oculto"] = {
1216991,
1216994,
1216995,
},
["Channel: Shadow Hands + Party Face and Kneel [DNT]"] = {
1216992,
},
["Bote Feroz"] = {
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
["Estilhaço de Alma de K'aresh"] = {
1216999,
},
["0.x.x - Quest - Template - Item Loot Proc Aura (Copy Me) [DNT]"] = {
1217002,
},
["Channel: Shadow Hands + Party Face and Channel Omni [DNT]"] = {
1217008,
},
["Redefinição de Especialização em Alquimia de Khaz Algar"] = {
1217009,
},
["Barganha de Xal'atath: Pulsar"] = {
1217015,
1217019,
1272894,
},
["Redefinição de Especialização em Encantamento de Khaz Algar"] = {
1217020,
},
["Redefinição de Especialização em Engenharia de Khaz Algar"] = {
1217022,
},
["Redefinição de Especialização em Herborismo de Khaz Algar"] = {
1217023,
},
["Redefinição de Especialização em Escrivania de Khaz Algar"] = {
1217024,
},
["Redefinição de Especialização em Joalheria de Khaz Algar"] = {
1217025,
},
["Redefinição de Especialização em Couraria de Khaz Algar"] = {
1217026,
},
["Redefinição de Especialização em Mineração de Khaz Algar"] = {
1217027,
},
["Redefinição de Especialização em Esfolamento de Khaz Algar"] = {
1217028,
},
["Redefinição de Especialização em Alfaiataria de Khaz Algar"] = {
1217029,
},
["Redefinição de Especialização em Ferraria de Midnight"] = {
1217033,
1306101,
},
["Redefinição de Especialização em Alquimia de Midnight"] = {
1217034,
1306100,
},
["Redefinição de Especialização em Encantamento de Midnight"] = {
1217035,
1306102,
},
["Redefinição de Especialização em Engenharia de Midnight"] = {
1217036,
1292554,
1306103,
},
["Redefinição de Especialização em Herborismo de Midnight"] = {
1217037,
1306104,
},
["Redefinição de Especialização em Escrivania de Midnight"] = {
1217038,
1306105,
},
["Redefinição de Especialização em Joalheria de Midnight"] = {
1217039,
1306106,
},
["Redefinição de Especialização em Couraria de Midnight"] = {
1217040,
1306107,
},
["Redefinição de Especialização em Mineração de Midnight"] = {
1217041,
1306108,
},
["Redefinição de Especialização em Esfolamento de Midnight"] = {
1217042,
1306109,
},
["Redefinição de Especialização em Alfaiataria de Midnight"] = {
1217043,
1306110,
},
["Redefinição de Especialização em Ferraria das Ilhas do Dragão"] = {
1217044,
},
["Redefinição de Especialização em Alquimia das Ilhas do Dragão"] = {
1217045,
},
["Redefinição de Especialização em Encantamento das Ilhas do Dragão"] = {
1217046,
},
["Redefinição de Especialização em Engenharia das Ilhas do Dragão"] = {
1217047,
},
["Redefinição de Especialização em Herborismo das Ilhas do Dragão"] = {
1217048,
},
["Redefinição de Especialização em Escrivania das Ilhas do Dragão"] = {
1217049,
},
["Redefinição de Especialização em Joalheria das Ilhas do Dragão"] = {
1217050,
},
["Redefinição de Especialização em Couraria das Ilhas do Dragão"] = {
1217051,
},
["Redefinição de Especialização em Mineração das Ilhas do Dragão"] = {
1217052,
},
["Redefinição de Especialização em Esfolamento das Ilhas do Dragão"] = {
1217053,
},
["Redefinição de Especialização em Alfaiataria das Ilhas do Dragão"] = {
1217054,
},
["Rebenta-pés"] = {
1217083,
1217115,
1217231,
1219004,
1219005,
1219054,
1219055,
},
["Energia Etérea"] = {
1217091,
},
["Bagata Devoradora"] = {
1217097,
},
["Ceifa Etérea"] = {
1217101,
1223417,
1223419,
1251545,
},
["Vantagem do Franco-atirador"] = {
1217102,
1217104,
},
["Reconstituição Etérea"] = {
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
["Queda do Vento"] = {
1217136,
},
["Galhardete da Lenda Preciosa"] = {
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
["Coletar Cadeira de Madeira Robusta"] = {
1217181,
},
["Area Limit [DNT]"] = {
1217183,
},
["[DNT]Underpin Player Entrance Conversation"] = {
1217187,
1217188,
},
["Chutar Lata"] = {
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
["Conduíte do Éter"] = {
1217199,
},
["[DNT] RP Chat Bubble on Aethas"] = {
1217208,
},
["Rolinhos Primavera"] = {
1217209,
},
["[DNT] Domesticated"] = {
1217210,
},
["[DNT] Eat or Drink - Boar"] = {
1217211,
},
["Baos Encorpados"] = {
1217212,
},
["Caranguejo com Molho"] = {
1217213,
},
["Lista da C.H.A.T.A."] = {
1217214,
1219071,
1219077,
1219079,
1219241,
1220582,
},
["Chapéu Normal"] = {
1217215,
},
["Well Feasted NOT USED"] = {
1217219,
},
["Laço de Necroarraia: Feitiço de Interação"] = {
1217220,
},
["[DNT] Kicked"] = {
1217221,
1217234,
},
["Necroray Lasso: Area Trigger Dummy"] = {
1217222,
},
["Barriga Satisfeita"] = {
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
["Tanquetalhador Carmesim"] = {
1217235,
},
["[DNT] RP Chat Bubble on Khadgar"] = {
1217238,
},
["Pegando a A.R.M.O.N.A. da Kiza"] = {
1217243,
},
["[DNT] Gun Visual"] = {
1217244,
},
["Quebrou a Banca!!!"] = {
1217245,
},
["A.R.M.O.N.A. da Kiza"] = {
1217246,
1217250,
1217253,
1217312,
1218380,
1218390,
},
["Bolsos Vazios"] = {
1217249,
},
["Travando..."] = {
1217251,
},
["DISPARAR!!!"] = {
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
["Bateria"] = {
1217260,
1234440,
},
["Ferrado!"] = {
1217261,
1220396,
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
["Mais um na Sacola"] = {
1217290,
1217837,
},
["Estalo de Ação Retardada"] = {
1217292,
1217293,
},
["[DNT] 8.0 Carry Sack New Anim"] = {
1217299,
},
["Orbe Fásico"] = {
1217305,
},
["E.S.F.E.R.A."] = {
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
["Chute na Canela"] = {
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
["Desatracado"] = {
1217321,
1217616,
1217623,
1313487,
},
["Set Element to see Random Hats (DNT)"] = {
1217323,
},
["Set Element to not see Random Hats (DNT)"] = {
1217324,
},
["Guincho Invasor"] = {
1217327,
1217330,
1217331,
1231850,
},
["Evocar Arator, o Redentor"] = {
1217332,
1217334,
},
["Paint - Green [DNT]"] = {
1217338,
},
["Égua Perdida da Feira Enlouquecida"] = {
1217340,
},
["Corcel Vivaz de Negraluna"] = {
1217341,
},
["Corcel Violeta de Negraluna"] = {
1217342,
},
["Corcel Nevado de Negraluna"] = {
1217343,
},
["Mordida no Tornozelo"] = {
1217344,
1235245,
},
["Onda Maléfica"] = {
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
["Escolhendo Filtro"] = {
1217354,
},
["Linha Direta de Capangas do Guila"] = {
1217356,
1217829,
},
["Adorações Inúteis"] = {
1217361,
1217362,
1217368,
1217369,
},
["Bobina de Proteção de Estoque"] = {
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
["Chamar Meu Agente"] = {
1217418,
1217433,
},
["Evocar Espírito de Odo, o Vigia Cego"] = {
1217423,
1217426,
1217442,
1217444,
},
["Convocar Jack Pou"] = {
1217427,
},
["Expurgo do Bando"] = {
1217429,
1217430,
},
["Convocar Ás de Bolso"] = {
1217431,
},
["Convocar Olhos de Cobra"] = {
1217432,
},
["Nascido para Matar"] = {
1217434,
},
["Chamar Meu Corretor"] = {
1217435,
1217449,
},
["Regurgitação Tóxica"] = {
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
["Chamar Minha Mãe"] = {
1217437,
1217452,
},
["Conversation: Shul'Ka Leaves [DNT]"] = {
1217448,
},
["Golden Ghost Visual"] = {
1217455,
1220632,
},
["Ordens do Capitão"] = {
1217461,
1217463,
},
["Ruptura no Espaço-tempo"] = {
1217462,
},
["Memórias de Eitrigg"] = {
1217469,
1217486,
1217534,
},
["Waves Done Ping LW [DNT]"] = {
1217473,
},
["Teleporte do Flashback de Eitrigg"] = {
1217483,
},
["Splish Splash"] = {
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
["Discagem Rápida"] = {
1217510,
},
["Foguete de Festas"] = {
1217512,
1217561,
1223122,
1223123,
1230349,
},
["Foguete Penetra de Festas"] = {
1217513,
1217514,
1223124,
1223126,
},
["Vestuário Enlameado do Aldeão da Floresta"] = {
1217517,
},
["[DNT] Trolltides Active"] = {
1217519,
},
["Eitrigg's Memories - Teleport"] = {
1217521,
},
["Cutilada Atroz"] = {
1217524,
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
["Aguilhões Peçonhentos"] = {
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
["Devoramento Vil"] = {
1217547,
},
["Turalyon's Tale - Teleport"] = {
1217557,
},
["Energizado!"] = {
1217564,
1217797,
1218233,
1220988,
},
["Ativando Provas Gratuitas"] = {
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
["Bem Conectado"] = {
1217583,
},
["História de Turalyon"] = {
1217585,
1217586,
1217599,
},
["Vestuário de Borboleta do Aldeão da Floresta"] = {
1217591,
},
["Vestuário Florescente do Aldeão da Floresta"] = {
1217592,
},
["Vestuário Enraizado do Aldeão da Floresta"] = {
1217593,
},
["Ondas Sussurrantes"] = {
1217598,
1217600,
1223524,
},
["Ruína de Lothar"] = {
1217609,
1217620,
1217621,
},
["Lança do Caos Energizada"] = {
1217611,
},
["[DNT] Mech Boss Stalker"] = {
1217612,
},
["Duplas da Discórdia"] = {
1217613,
1240336,
},
["Acelerador de Refinaria"] = {
1217614,
},
["Chamar Espreitador do Medo Maior"] = {
1217615,
},
["Fome Demoníaca"] = {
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
["Resiliência de Therazane"] = {
1217622,
},
["[DNT] Unmoored"] = {
1217624,
},
["RP Cena Tributo Conversa"] = {
1217628,
},
["[DNT] Gun Held"] = {
1217630,
},
["Fuga de Falcodraco"] = {
1217631,
},
["Seta Frenética"] = {
1217634,
},
["Devorar a Carne"] = {
1217635,
1217643,
},
["Evento Repetível - Duplas da Discórdia - Animatronic - Equipamento Pego"] = {
1217637,
},
["Introdução de Shadowlands"] = {
1217640,
},
["Facções de Shadowlands"] = {
1217641,
},
["Introdução de Dragonflight"] = {
1217642,
},
["Dragonflight - Amirdrasill Plantada"] = {
1217644,
},
["Dragonflight - Iridikron e o Coração Sombrio"] = {
1217645,
},
["Warlock Demonology 11.1 Class Set 4pc"] = {
1217647,
},
["Atomizador de Arcanomatriz"] = {
1217649,
1226331,
1231803,
1232268,
1235178,
1235822,
},
["Meleca em Solidificação"] = {
1217658,
1217659,
1217660,
},
["Coice Coice Coice!"] = {
1217665,
},
["Transformação de Fogo do Raptor Elemental"] = {
1217668,
},
["Transformação de Gelo do Raptor Elemental"] = {
1217669,
},
["Transformação de Raios do Raptor Elemental"] = {
1217670,
},
["Hobgoblin KajaCola Hold, Sit Ground [DNT]"] = {
1217671,
},
["Borrifacaos"] = {
1217673,
},
["Faca no Bucho"] = {
1217675,
},
["Leque de Facadas"] = {
1217676,
},
["Ferida Superficial"] = {
1217677,
},
["Add Decor 378 To Storage"] = {
1217678,
},
["TEMP BLOCKOUT PHASE AURA - npcs at amani pass end [DNT]"] = {
1217681,
},
["Estragado"] = {
1217685,
},
["[DNT] Snowball Orb Transform - Broker"] = {
1217690,
},
["Colocar Vela Encantada"] = {
1217691,
},
["Hora do Pancadão"] = {
1217695,
},
["[DNT] Hazard Missile"] = {
1217697,
},
["Hora da Punhalada"] = {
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
["Recolher Maço de Velas"] = {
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
["Hora de Atirar"] = {
1217721,
},
["[DNT] Water Cannon"] = {
1217726,
1217800,
},
["Cortando Torta"] = {
1217730,
},
["Rajada de Fogo Demoníaco"] = {
1217731,
},
["Bazuca do Falcão"] = {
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
["Rastro Fúngico"] = {
1217744,
1217745,
},
["Segurando Objeto"] = {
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
["Nascimento de Carniçal"] = {
1217759,
},
["O Gezão"] = {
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
["Sorte Grande!"] = {
1217769,
1217798,
1218033,
1218612,
1219034,
},
["Modificador de Velocidade -5% to 5%"] = {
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
["Caçador de Homens"] = {
1217788,
},
["Ferida Grave"] = {
1217789,
},
["Raivoso"] = {
1217803,
1298948,
},
["Segurar Totens"] = {
1217807,
},
["Colocar Totem do Ar"] = {
1217815,
},
["Bullies Deterred - Talked to Bully Conversation [DNT]"] = {
1217818,
},
["Esquadrão de Capangas, Rodar!"] = {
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
["Abrindo Fechadura"] = {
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
["Indumentária: Modelo"] = {
1217839,
},
["[DNT] Ground Slam - Force Summoner Cast"] = {
1217840,
},
["Criar Peças"] = {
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
["Ancore Aqui"] = {
1217871,
},
["[DNT] Void Crystal"] = {
1217886,
},
["[DNT] KC: Flying Target"] = {
1217887,
},
["Suplemento de GASOSA-Goblínica Experimental"] = {
1217891,
1218267,
1218268,
1218269,
1218270,
1218272,
},
["Coletar Tapete de Lã Circular"] = {
1217904,
},
["Evento Repetível - Duplas da Discórdia - Poder - Bomba de Aplauso - Ao Interagir"] = {
1217908,
},
["Add Decor 520 To Storage"] = {
1217909,
},
["[NOT USED] Open Mysterious Satchel"] = {
1217910,
},
["Abrir Algibeira Misteriosa"] = {
1217911,
1219030,
},
["[DNT] Ground Flyer Spawn Spell"] = {
1217912,
},
["Queimadura Sombria"] = {
1217913,
1217915,
},
["[DNT] Flyer Spawn Spell"] = {
1217914,
},
["Coletar Contrabando"] = {
1217916,
},
["Teia Grande"] = {
1217917,
1217919,
1217920,
1217921,
1217922,
},
["Estatísticas de Pontuação"] = {
1217924,
},
["Tarefa Cumprida!"] = {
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
["Liberar Demônio"] = {
1217937,
},
["Imbuído em Luz"] = {
1217938,
1239622,
1258659,
1258662,
},
["Passo Vivo"] = {
1217941,
},
["Lean [DNT]"] = {
1217957,
},
["Pistola Carregada"] = {
1217960,
1217963,
1217983,
},
["Pistola Escondida"] = {
1217961,
},
["Corredor Brumescente Livre"] = {
1217965,
},
["Look Here Visual [DNT]"] = {
1217967,
},
["Mortexplodido"] = {
1217975,
},
["Slime Pool [DNT]"] = {
1217976,
},
["Raiva da Estrada!"] = {
1217985,
},
["[DNT] Conditional CTR Aura"] = {
1217986,
},
["Combinação de Latas"] = {
1217987,
},
["Sorte da Extração!"] = {
1217990,
1218114,
1218115,
1218163,
1218553,
1218601,
1219012,
1226058,
},
["Arremessar Carregamento"] = {
1217991,
},
["Borboleta Perolada"] = {
1217994,
},
["Pulso de Luz"] = {
1217996,
},
["12.1 Drew Test"] = {
1217997,
},
["Goblin - Wearing Chef Hat [DNT]"] = {
1218000,
},
["Agente Mutagênico Potente"] = {
1218003,
1218004,
},
["Detector de Herege"] = {
1218005,
},
["[DNT] Void Cosmetic"] = {
1218006,
},
["Barragem de Caranguejo Bomba"] = {
1218008,
1218017,
1218021,
1218024,
1218029,
},
["Evento Repetível - Duplas da Discórdia - Holofote, Grande"] = {
1218011,
},
["Borboleta de Rubi"] = {
1218012,
},
["Borboleta da Primavera"] = {
1218013,
},
["Portador da Corte Noturna"] = {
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
["Cofre do Grumete"] = {
1218030,
},
["Ping Golem - Cancel Crates [DNT]"] = {
1218032,
},
["Demand-Ar"] = {
1218034,
1218037,
1230773,
1230775,
},
["Throw 11XP_Special_JunkYard_Bomb01 [DNT]"] = {
1218035,
},
["Tiro pela Culatra de Caranguejo Bomba!"] = {
1218036,
},
["Granadas Entrelaçadas"] = {
1218039,
1218041,
1218042,
1218043,
},
["KC: Flight Target [DNT]"] = {
1218040,
},
["Tempestade Primordial"] = {
1218047,
1218090,
1218125,
},
["Força do Esquadrão de Capangas"] = {
1218049,
},
["Gold [DNT]"] = {
1218058,
1218059,
},
["Pavio de Ouro"] = {
1218061,
},
["Estouro de Lava Pútrida"] = {
1218063,
},
["Lesma Esmeralda"] = {
1218069,
},
["Indumentária: Conjunto de Máscara Burlesca"] = {
1218079,
},
["Módulo de Refração"] = {
1218084,
},
["Tormenta Liberada"] = {
1218088,
},
["KC: Supplies Destroyed [DNT]"] = {
1218095,
},
["Rejeição da Multidão"] = {
1218096,
1218098,
1218102,
1219484,
},
["Teleporte: Operação: Comporta"] = {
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
["Acrescentar Afixo de Pedra-chave: Barganha de Xal'atath: Pulsar"] = {
1218110,
},
["Fogo Primordial"] = {
1218113,
},
["Gelo Primordial"] = {
1218116,
},
["Raio Primordial"] = {
1218118,
},
["KC: Portal Controller [DNT]"] = {
1218126,
},
["Serras de Sucata"] = {
1218127,
1218140,
},
["Velas Acesas"] = {
1218130,
1218131,
1218132,
1218133,
1218135,
},
["Pó Explosivo"] = {
1218150,
1218151,
},
["Destroços Flamejantes"] = {
1218153,
1219470,
},
["Estandarte do Cartel Bondebico"] = {
1218160,
},
["Estandarte do Cartel Aguanegra"] = {
1218161,
},
["Estandarte da Empreendimentos S.A."] = {
1218162,
},
["Add Decor 373 To Storage"] = {
1218165,
},
["Add Decor 374 To Storage"] = {
1218166,
},
["Coletar Lustre de Ferro Forjado para Três Velas"] = {
1218167,
},
["Add Decor 379 To Storage"] = {
1218168,
},
["Coletar Luminária de Piso de Ferro Forjado"] = {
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
["Coleta de \"Lixo\""] = {
1218173,
1218174,
},
["Pagamento"] = {
1218175,
},
["Disparo de Lixo"] = {
1218177,
},
["Detonação de Pira Imbuída em Caos"] = {
1218186,
1218190,
},
["[DNT] Cannister Cosmetics"] = {
1218188,
},
["Incrementar Dados da Conta"] = {
1218192,
},
["Incrementar Dados do Personagem"] = {
1218193,
},
["Óleo de Pira Imbuída em Caos"] = {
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
["Esmigalhamento Metálico"] = {
1218202,
},
["Evocar Terror do Caos Atado"] = {
1218206,
},
["[DNT] Summon Random Void Pet"] = {
1218207,
},
["Evocar Espreitador do Caos Atado"] = {
1218208,
},
["Escalonar 1"] = {
1218213,
},
["Escalonar 2"] = {
1218214,
},
["Escalonar 3"] = {
1218215,
},
["Canal de Latas"] = {
1218222,
},
["Alvoroço Magnético"] = {
1218224,
1218227,
1218231,
},
["Emersão"] = {
1218225,
},
["AICast [DNT]"] = {
1218228,
},
["Grifo Marcado pelo Caos"] = {
1218229,
},
["Fratura do Nexus"] = {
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
["Wattagem Descontrolada"] = {
1218250,
},
["Espirro Repulsivo"] = {
1218252,
1218261,
1218263,
1218265,
},
["Seta de Brinquedo Ardente"] = {
1218257,
},
["Soco Gigantesco"] = {
1218258,
},
["Acionar Sucateiro Mecânico"] = {
1218259,
},
["Seta de Fagulha de Brinquedo"] = {
1218260,
},
["Immune Toy [DNT]"] = {
1218262,
},
["Soquinho"] = {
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
["Chão Vil"] = {
1218290,
1224000,
1231192,
},
["[DNT] Search Credit"] = {
1218292,
},
["Infestação Mental"] = {
1218293,
},
["Tem Alguma Coisa Errada"] = {
1218294,
1218298,
1239126,
},
["Nublacuca Seleção CIMA"] = {
1218297,
},
["Nublacuca Seleção BAIXO"] = {
1218300,
},
["Protótipo de Autoanunciante"] = {
1218301,
1218304,
},
["Perfurado"] = {
1218302,
},
["Garanhão Forjado no Caos"] = {
1218305,
},
["Matriarca da Alcateia Marcada pelo Caos"] = {
1218306,
},
["Mantícora Marcada pelo Caos"] = {
1218307,
},
["Modelo de Teste de Eletroperfuração"] = {
1218310,
1218315,
},
["Pré-mix do Nublacuca Seleção"] = {
1218311,
},
["[DNT] Incense Cosmetic"] = {
1218312,
},
["Verme Sombrio Ny'alothano"] = {
1218314,
},
["Corrupção dos Aspectos"] = {
1218316,
},
["Pantera de Cristal do Caos"] = {
1218317,
1226650,
},
["Caosplosão"] = {
1218319,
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
["Gigazap"] = {
1218332,
},
["Indignação Trovejante"] = {
1218335,
1218336,
1218337,
},
["[DNT] Splatball Explosion"] = {
1218339,
1218340,
},
["Estilhaços Instáveis"] = {
1218342,
},
["Tecno-sangue Aprimorado"] = {
1218344,
},
["RTC [DNT]"] = {
1218346,
},
["Aparta-multidão"] = {
1218353,
1218354,
1218355,
1218356,
},
["Indumentária: Manto de Potencial Infinito"] = {
1218357,
},
["Andy Test Checklist Player Choice"] = {
1218359,
},
["Cleanup After Cutscene ERD [DNT]"] = {
1218362,
},
["Oficina Desorganizada"] = {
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
["Tremeluzir Temporal"] = {
1218368,
},
["[DNT] Time Flicker"] = {
1218369,
},
["Olho do Caos"] = {
1218378,
},
["Papagaio Marcado pelo Caos"] = {
1218379,
},
["Escorpídeo Marcado pelo Caos"] = {
1218381,
},
["Filhote de Moa Marcado pelo Caos"] = {
1218383,
},
["Add Decor 521 To Storage"] = {
1218384,
},
["[DNT] Diluted Potion of Celerity [Do Not Use]"] = {
1218387,
},
["Celeridade Misteriosa"] = {
1218388,
1296483,
},
["[DNT] Concentrated Potion of Celerity [Do Not Use]"] = {
1218389,
},
["Escolhendo Arma"] = {
1218391,
},
["Bazuca de Sombrafuso"] = {
1218392,
1218398,
},
["Bastão Elétrico de Sombrafuso"] = {
1218393,
1218399,
},
["Bombinhas de Sombrafuso"] = {
1218394,
1218400,
},
["Tirambaço de Sombrafuso"] = {
1218395,
1218401,
},
["Degoladora de Sombrafuso"] = {
1218396,
1218402,
},
["Call Xal'atath"] = {
1218404,
1218474,
1218480,
},
["Marcado como Presa"] = {
1218405,
1263168,
},
["Anteparo Ritual"] = {
1218407,
1259928,
},
["Evento Repetível - Duplas da Discórdia - Pontuação - Pontuação de Abate, Bônus (após a luta)"] = {
1218408,
},
["[DNT] Xal'atath - Skiff"] = {
1218410,
1218475,
1218481,
},
["Laminosserra de Arremesso"] = {
1218412,
1218413,
},
["Ensopado de Marisco Inframina Autêntico"] = {
1218414,
},
["Barcaça de Pesca Pessoal"] = {
1218420,
1218424,
1218425,
},
["Fogos de Artifício Esplêndidos"] = {
1218421,
},
["Faerin  Name Change [DNT]"] = {
1218430,
},
["Joseph Name Change [DNT]"] = {
1218434,
},
["Barraca Portátil"] = {
1218435,
1218436,
},
["Devorar Sucata"] = {
1218438,
},
["D.I.S.C.O."] = {
1218440,
1218446,
},
["Sorriso de Ferro do Gob Mecânico"] = {
1218442,
},
["Urro Fulminante"] = {
1218447,
},
["[DNT] Diluted Potion of Swiftstrike [Do Not Use]"] = {
1218453,
},
["Golpepresto Misterioso"] = {
1218454,
},
["[DNT] Concentrated Potion of Swiftstrike [Do Not Use]"] = {
1218456,
},
["Salva de Pilhas de Lixo"] = {
1218461,
1218462,
},
["Soluço do Gob Mecânico"] = {
1218463,
},
["Embaixo do Lixo"] = {
1218464,
},
["Atendente"] = {
1218465,
},
["Animador"] = {
1218467,
},
["Sorrisão do Gob Mecânico"] = {
1218469,
},
["Machine Gob's Iron Bonk"] = {
1218470,
},
["Gargalhada do Gob Mecânico"] = {
1218471,
},
["Profundezas da Barragem"] = {
1218472,
1218473,
},
["Geya'rah Name Change [DNT]"] = {
1218486,
},
["Latas de Bomba de Fragmentação"] = {
1218488,
1218489,
1218490,
1218491,
1218492,
1218493,
1220445,
1220446,
},
["Gigabomba Descarregada"] = {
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
["Tenacidade Misteriosa"] = {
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
["Resíduo de Gigaimpacto"] = {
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
["Gigacarga"] = {
1218519,
},
["[DNT] Flute!"] = {
1218520,
},
["Qualificado para o Bônus Diário"] = {
1218521,
},
["[DNT] Ineligible for First Kill of the Day Bonus [Tracker]"] = {
1218523,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
