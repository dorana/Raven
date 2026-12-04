local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "ptBR" then return end

local spells = {
["Identificar Capacete"] = {
413876,
},
["Identificar Ombreiras"] = {
413877,
},
["Identificar Peito d'Armas"] = {
413878,
},
["Identificar Braçadeiras"] = {
413879,
},
["Identificar Manoplas"] = {
413880,
},
["Identificar Cinto"] = {
413881,
},
["Identificar Perneiras"] = {
413882,
},
["Identificar Botas"] = {
413883,
},
["Paredão de Fogo"] = {
413891,
413892,
413893,
413894,
},
["Líder do grupo"] = {
413899,
},
["Ativação do Farol"] = {
413901,
},
["Dragonas Glaciais Peculiares"] = {
413903,
},
["Colheitabô Animado"] = {
413907,
},
["Cabeçada Valente"] = {
413909,
},
["Party Imp Burning Rush [DNT]"] = {
413911,
},
["Diabrete da Festa"] = {
413912,
413913,
},
["Impulso Ardente da Madame Sombra"] = {
413914,
},
["Teleport to Current Target [DNT]"] = {
413915,
},
["[DND] Camera Flash"] = {
413916,
},
["Conversation Aura: Talk/Point/Question/Yes/No/ [DNT]"] = {
413917,
},
["Conceder Valentia"] = {
413918,
},
["Extrair Essência Perdida no Tempo"] = {
413920,
},
["Killed Fel Illidan [DNT]"] = {
413921,
414246,
},
["Valentia"] = {
413922,
432919,
},
["Party Hat[DNT]"] = {
413926,
},
["[DND] On Quest Complete"] = {
413929,
},
["[DNT] To the Black Empire Timeway"] = {
413930,
},
["[DNT] Kick Bot"] = {
413933,
},
["Barragem de Quebra-pedra"] = {
413943,
},
["Minor Find - Excavation Area Trigger [DNT]"] = {
413945,
},
["[DNT] Jaina Wand"] = {
413946,
},
["[DNT] Clue Spot - Spawn Spell"] = {
413948,
415550,
415890,
416295,
416359,
416632,
418368,
418701,
421549,
},
["Ativo Mecanicamente"] = {
413951,
},
["Tédio de Matar"] = {
413958,
},
["Cutucada Suave"] = {
413960,
},
["Burning Shader [DNT]"] = {
413963,
},
["Puxando Cipó"] = {
413970,
414125,
414226,
},
["[DNT] Subjugator Subjugate Demon Push"] = {
413971,
},
["Cancel Bunny Visual [DNT]"] = {
413974,
},
["Soul Despawn Visual"] = {
413980,
},
["[DNT] Kill Credit: First Black Empire Conversation"] = {
413985,
},
["Eye of Kilrogg Aura Cancel [DNT]"] = {
413988,
},
["Transações Mutuamente Benéficas"] = {
413989,
},
["Arrancar Açoitadeira Concluído"] = {
413990,
},
["[DNT] Dummy Aura - Combat Phase"] = {
413998,
},
["Time Rift Opens [DNT]"] = {
414002,
},
["Planta Arrancada"] = {
414005,
416826,
430465,
430466,
454771,
},
["[DNT] Kill Credit: Valunei & Iriska Black Empire Conversation"] = {
414006,
},
["[DNT] Magnifying Glass Visual"] = {
414008,
},
["Obter Pista Suculenta"] = {
414021,
414023,
414027,
414034,
415600,
415601,
415602,
415607,
415912,
415913,
415915,
415916,
416312,
416313,
416314,
416315,
416475,
416477,
416478,
416480,
416668,
416669,
416671,
416672,
418393,
418394,
418395,
418396,
418706,
418707,
418708,
418709,
421553,
421555,
421589,
421590,
},
["Café Lamental"] = {
414024,
},
["Altar of Storms Teleport Return [DNT]"] = {
414025,
},
["Tempo Errante"] = {
414031,
414032,
414033,
421012,
},
["Despertar da Terra"] = {
414035,
},
["Arremessar Wrathion"] = {
414043,
414054,
},
["Segurando o Wrathion Dragonete"] = {
414045,
},
["(DNT) Darkmoon Faire - Madam Shadow's Stagecoach (MA)"] = {
414048,
},
["Investigação da Pista"] = {
414051,
414733,
414735,
415788,
415981,
416305,
416348,
416622,
418362,
418712,
418713,
418714,
430539,
430541,
430903,
430904,
430925,
430926,
430937,
430938,
430945,
430946,
1284819,
},
["(DNT) Kill Credit: Leave the City (MA)"] = {
414052,
},
["(DNT) Darkmoon Faire Teleport - Periodic Trigger"] = {
414058,
},
["[DNT] Kill Credit: Iriska Illusion Dispelled"] = {
414063,
},
["Alvorada Gloriosa"] = {
414065,
461246,
},
["Ausência Temporal"] = {
414069,
419450,
},
["[DNT] Valunei vs Iriska"] = {
414072,
},
["Convicção da Luz"] = {
414073,
},
["Labareda Escorchante"] = {
414078,
414189,
},
["Desecrate Cloth Item (DNT)"] = {
414089,
},
["Desecrate Leather Item (DNT)"] = {
414092,
},
["Desecrate Mail Item (DNT)"] = {
414093,
},
["Desecrate Plate Item (DNT)"] = {
414094,
},
["Profanar com Tecido Amaldiçoado"] = {
414097,
},
["Profanar com Couro Combalido"] = {
414098,
},
["Profanar com Escamas Flageladas"] = {
414099,
},
["Profanar com Metal da Morte-viva"] = {
414100,
},
["Monte Fúngico"] = {
414101,
},
["Massa Fúngica"] = {
414102,
},
["Casquete do Pensamento Embelezado"] = {
414103,
},
["[DNT] Dowsing - Concord Observatory"] = {
414104,
},
["Purificar Capacete"] = {
414105,
},
["Purificar Omoplatas"] = {
414106,
},
["Purificar Peitoral"] = {
414107,
},
["Purificar Braçadeiras"] = {
414108,
},
["Purificar Manoplas"] = {
414109,
},
["Purificar Cinto"] = {
414110,
},
["Purificar Perneiras"] = {
414111,
},
["Purificar Botas"] = {
414112,
},
["Julgamento Íntegro"] = {
414113,
},
["Checkpoint 1 [DNT]"] = {
414115,
},
["Checkpoint 2 [DNT]"] = {
414116,
},
["Checkpoint 3 [DNT]"] = {
414117,
},
["Checkpoint 4 [DNT]"] = {
414118,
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
["Luz Transbordante"] = {
414127,
414133,
461244,
461499,
},
["Obter Nacos de Pista"] = {
414128,
414129,
414130,
414331,
415775,
415776,
415777,
415972,
415974,
415976,
416301,
416302,
416303,
416343,
416345,
416346,
416623,
416624,
416625,
418363,
418364,
418365,
418690,
418691,
418692,
421561,
421563,
421564,
},
["Adamanthia - Liberação"] = {
414134,
414137,
},
["Míssil da Terra Entocado"] = {
414135,
},
["Resplendor Fúlgido"] = {
414139,
461245,
1241805,
1241866,
},
["[DNT] TRAIN IF NEEDED"] = {
414142,
},
["Tira-fôlego"] = {
414145,
417048,
417335,
},
["10.1.5 Warlock Expansion - A Dark Summons Push - Alliance (NJS)"] = {
414146,
},
["[DNT] Flamethrower Turret Control Aura"] = {
414147,
},
["Raiz Parasidiosa"] = {
414148,
},
["[DNT] Lava Beam Main Aura Caster - Direction+"] = {
414149,
},
["[DNT] Flame Jet Periodic Aura"] = {
414150,
},
["[DNT] Rotate+"] = {
414151,
},
["[DNT] Flame Jet Area Trigger"] = {
414153,
},
["Time Rift Death FX"] = {
414156,
},
["Arremessar Wrathion Dragonete"] = {
414157,
},
["[DNT] Flame Jet Area Trigger - Rotated 90"] = {
414159,
},
["[DNT] Flame Jet Periodic Aura - Rotated 90"] = {
414160,
},
["[DNT] Flamethrower Explosion"] = {
414163,
},
["[DNT] Rotate-"] = {
414165,
},
["[DNT] Lava Beam Main Aura Caster - Direction-"] = {
414166,
},
["Ira Encarnada"] = {
414167,
414171,
414172,
414174,
},
["Time Rift Despawn FX"] = {
414168,
},
["Amanhecer"] = {
414170,
414176,
},
["Obliteração Cataclísmica"] = {
414177,
414182,
414183,
414184,
414205,
414241,
414243,
414285,
414482,
414483,
414652,
},
["Transcendência da Linha Temporal"] = {
414178,
414293,
417384,
417385,
},
["Surto Onírico Ascendente"] = {
414194,
418560,
421783,
422114,
},
["Soltar Bateria Carregada"] = {
414201,
},
["Spawn Titan Disc [DNT]"] = {
414202,
414209,
},
["Luz do Sol Nascente"] = {
414204,
461250,
1277651,
},
["Protetor Coletor"] = {
414210,
},
["Coração da Montanha"] = {
414212,
414223,
},
["[DNT] Destroy Creature"] = {
414215,
},
["Confluxo dos Percursos Temporais"] = {
414216,
},
["[DNT] Explode - Missile"] = {
414218,
},
["Pegadores Radiumbra"] = {
414219,
},
["Destroy Whistle [DNT]"] = {
414220,
},
["Spawn Mechanized Item [DNT]"] = {
414221,
414222,
},
["[DNT] Explode - Transform"] = {
414224,
},
["[DNT] Summon Bolts"] = {
414225,
},
["[DNT]Cancel Black Whelp Intro Conversation"] = {
414227,
},
["Ebyssian Dummy Nuke"] = {
414229,
},
["Teleporte para o Olho de Ysera"] = {
414231,
414233,
414236,
},
["(DNT) Darkmoon Faire Teleport - Periodic Trigger - Org"] = {
414232,
},
["Sonhos Cinzentos"] = {
414235,
414239,
414244,
414248,
},
["[DNT] Q03 - Small Clue Line Ping"] = {
414237,
},
["[DNT] Q03 - Clue Line Ping"] = {
414240,
},
["Blizzard [DNT]"] = {
414247,
},
["Pegadores de Raiz Sombria"] = {
414250,
},
["Grappling Hook [DNT]"] = {
414251,
},
["Spawn Murloc alexstrasza [DNT]"] = {
414252,
},
["Dados Pessimistas - Gerar Criatura com Enjoo Temporal"] = {
414258,
},
["Cronoporte para Tanaris"] = {
414260,
},
["Cronoporte de Tanaris"] = {
414261,
},
["Remover Cronastase"] = {
414263,
},
["Sonhador Cinzento"] = {
414264,
},
["[DNT] Periodic Fire the Missiles"] = {
414265,
},
["10.1.5 Warlock Expansion - A Dark Summons Push - Horde (NJS)"] = {
414270,
},
["[PH] Calibrate Thinking Hat"] = {
414272,
415588,
},
["Mão da Divindade"] = {
414273,
1242008,
},
["[DNT] Tint Aura - Blue"] = {
414274,
},
["[DNT] Thomas Ghostly Cosmetic"] = {
414275,
},
["Chama Acelerante"] = {
414279,
414282,
414284,
414286,
},
["[DNT] Ride Vehicle - Invisible Man"] = {
414283,
},
["10.0.7 Intro / 10.1.0 Intro Quest Launch"] = {
414287,
},
["[DNT] Grasp Family Clones"] = {
414295,
},
["Rock Transformation [DNT]"] = {
414296,
},
["Colheitadeira de Remy Evocada – Abandonar Veículo"] = {
414313,
},
["Bastão de Desativação de Bomba de Emergência"] = {
414314,
},
["Lobo de Guerra Branco"] = {
414316,
},
["Assadeira de Inseto"] = {
414317,
414318,
},
["Ídolo na Cabeça"] = {
414320,
},
["Direção do Ídolo"] = {
414322,
},
["Grifo Preto Voraz"] = {
414323,
},
["Albatroz Dedo-de-ouro"] = {
414324,
418938,
},
["[DNT] Create Quest Item"] = {
414325,
},
["Dragão Tempestavil"] = {
414326,
418941,
},
["Cão Sulfuroso"] = {
414327,
},
["Jaganata Aperfeiçoado"] = {
414328,
418890,
},
["Subjugador do Flagelo"] = {
414334,
},
["Salto de Remy"] = {
414335,
414344,
},
["Lâminas Ensopadas"] = {
414336,
414339,
414340,
414342,
},
["Ídolo de Ohn'ahra"] = {
414338,
459700,
},
["Soltar Bastão de Desativação de Bomba de Emergência"] = {
414341,
},
["Interagir (Ir de Mochila Voadora ao Convés do Celesfogo)"] = {
414345,
},
["Interagir (Ir de Mochila Voadora ao Convés do Navio da Horda)"] = {
414348,
},
["[DNT] Quest Credit"] = {
414352,
},
["Pouso de Remy"] = {
414354,
},
["[DNT] Doomsday Device - Control Aura"] = {
414355,
},
["Postura da Faca e Espada"] = {
414357,
},
["[DNT] Doomsday Device Expoision Aura"] = {
414358,
},
["Erguendo Elemental"] = {
414359,
},
["ShowOff(Shadow)>Applaud [DNT]"] = {
414360,
},
["Conversation Aura: Talk/Question/Exclaim/ShowOff(Shadow) [DNT]"] = {
414361,
},
["[DNT] Lightning Orb Attack"] = {
414362,
},
["[DNT] Lightning Orb Aura"] = {
414364,
},
["[DNT] Summon Raygun"] = {
414366,
},
["Tormento Crescente"] = {
414367,
414371,
},
["[DNT] Despawn Family Clones"] = {
414373,
414471,
},
["Chão Perfurado"] = {
414375,
414376,
},
["Rusziona"] = {
414377,
},
["Pedra Volante da Tempestade Ecoante"] = {
414380,
},
["Oman Letter Quest Push [DNT]"] = {
414384,
},
["Grifo Corrompido"] = {
414386,
},
["[DNT] Timeport to Val'sharah"] = {
414395,
},
["[DNT] Summon Smelly Bag"] = {
414398,
},
["Cosmetic Aura: Book Creature [DNT] - Fade Out"] = {
414402,
414404,
},
["[DNT] Dowsing - Dragonskull Cave"] = {
414405,
},
["Onda Refrescante"] = {
414409,
414410,
},
["[DNT] Slow Up Jump Test"] = {
414413,
414418,
414432,
414441,
424672,
424676,
424681,
425185,
},
["Interact with Jetpack [DNT]"] = {
414414,
},
["Abobrinha de Gancho"] = {
414415,
414417,
},
["Lança-bolhas"] = {
414419,
414636,
424612,
424636,
},
["[DNT] Slow Up Jump Test - fall to ground"] = {
414421,
424677,
425186,
},
["Off the Page Despawn Visual"] = {
414423,
414517,
},
["Lança Virulenta"] = {
414425,
414426,
414427,
414572,
414888,
424663,
424664,
425414,
426155,
426185,
426202,
426263,
427230,
427269,
},
["Belastrasza"] = {
414428,
},
["[DNT] Spellvis for Pitted Blade"] = {
414429,
},
["Retidão Rutilante"] = {
414443,
414444,
414445,
414448,
414450,
},
["[DNT] Summon Hostile Elemental"] = {
414453,
415415,
417203,
419317,
427703,
},
["Guelras Serrilhadas"] = {
414466,
},
["Bomba de Nanquim Verde"] = {
414468,
},
["Superfície de Distribuição de Pancadas"] = {
414473,
},
["Contrabando da Chama Partida"] = {
414474,
},
["Modo de Exibição de Fogo Doloroso"] = {
414475,
},
["Modo Gerador de Buraco de Minhoca"] = {
414477,
},
["[DNT] Firehurts Display Mode - Summon"] = {
414484,
},
["Killed HvA Varian [DNT]"] = {
414487,
},
["[DNT] Soulstone Cosmetic"] = {
414490,
414495,
},
["Fogos de Artifício de Fogo Doloroso"] = {
414491,
},
["Explosão de Fogo Doloroso"] = {
414492,
},
["Presença Inquietante"] = {
414501,
414505,
},
["[DNT] Kill Shade on Removal"] = {
414518,
},
["Marca de Fyr'alath"] = {
414532,
417443,
417457,
417630,
422805,
},
["Bombazul"] = {
414533,
},
["Barragem Quebra-pedra"] = {
414535,
414580,
414581,
414582,
414583,
414604,
414605,
414625,
414656,
416717,
416718,
416720,
},
["Rugido de Dor"] = {
414544,
414545,
},
["[DNT] Tracking Quest: Forsaken Heritage"] = {
414546,
},
["[DNT] Tracking Quest: Night Elf Heritage"] = {
414550,
},
["Metronógrafo de Melly"] = {
414551,
},
["Evocações Ardentes"] = {
414558,
414561,
},
["Adamanthia - Consequência"] = {
414563,
416033,
},
["Tecido Amaldiçoado"] = {
414564,
},
["Couro Combalido"] = {
414565,
},
["Escamas Flageladas"] = {
414566,
},
["Metal da Morte-viva"] = {
414567,
},
["Adamanthia - Limpeza"] = {
414568,
},
["Artifact Transformation [DNT]"] = {
414571,
415390,
417155,
417977,
419255,
427414,
427497,
428183,
428441,
},
["Hera Venenosa"] = {
414579,
},
["Trilha de Flores"] = {
414584,
414587,
414588,
424618,
},
["Magmabola"] = {
414586,
},
["Golpes Carregados de Eletricidade"] = {
414589,
414591,
},
["Esticadores de Canela"] = {
414590,
},
["Glimmer of Light"] = {
414593,
416618,
416619,
},
["Riverbed - Clear All + Despawn [DNT]"] = {
414594,
},
["Soprar Veneno"] = {
414595,
},
["[DNT] Thorny Vine Visual"] = {
414596,
},
["Chamas Avariantes de Asas"] = {
414603,
414606,
414608,
},
["Velocidade de Recarga"] = {
414611,
},
["Bandeira de Batalha"] = {
414612,
},
["Aprender Iggy"] = {
414631,
},
["Cobertura de Terra Total"] = {
414633,
415022,
},
["Cobertura de Terra Moderada"] = {
414637,
415101,
},
["Catcher 1 [DNT]"] = {
414638,
414639,
447436,
1255576,
1255578,
},
["Generic Ride Aura Seat 1 - 1000 yard range"] = {
414640,
},
["Cobertura de Terra Quase Inexistente"] = {
414641,
415103,
},
["Generic Ride Aura Seat 2 - 1000 yard range"] = {
414643,
},
["Generic Ride Aura Seat 3 - 1000 yard range"] = {
414645,
},
["Generic Ride Aura Seat 4 - 1000 yard range"] = {
414646,
},
["Empowering [DNT]"] = {
414648,
414649,
},
["Frio Enregelante"] = {
414658,
414659,
},
["Barreira Maciça"] = {
414660,
},
["Pancada Peixosa"] = {
414665,
},
["Suprimentos Encontrados"] = {
414667,
414682,
},
["Poção de Mana de Arathor"] = {
414668,
},
["Equipando Campeão Veraprata"] = {
414669,
414670,
},
["[DNT] Tint Aura - Frozen - Blue"] = {
414672,
},
["Evocar Abóbora Gigante"] = {
414674,
414676,
429477,
429478,
},
["Score Area Trigger"] = {
414675,
},
["[DNT] Area Trigger Enter Spell - Summon Clone"] = {
414681,
},
["Abóbora Gigante de Corda"] = {
414685,
},
["[DNT] Player Clone"] = {
414688,
1261929,
1261930,
},
["[DNT] Player Clone - Reverse Cast"] = {
414690,
},
["[DNT] Frozen Time Rift Spawn - No Missile"] = {
414699,
},
["Medidor de Porcas e Parafusos"] = {
414701,
},
["Foco Abençoado"] = {
414708,
},
["Killed Black Empire Boss [DNT]"] = {
414709,
},
["[DNT] Clone Summoned"] = {
414710,
},
["[DNT] Ping Lysander and Arko'narin in Stormwind"] = {
414712,
},
["Zéfiros do Surto Onírico"] = {
414731,
},
["Plataforma de Salto de Cogumelo"] = {
414744,
414745,
414746,
414781,
414797,
414997,
416776,
1269267,
1282870,
1282872,
},
["[DNT] 20% Ping"] = {
414749,
},
["[DNT] 40% Ping"] = {
414750,
},
["[DNT] 60% Ping"] = {
414752,
},
["[DNT] 80% Ping"] = {
414753,
},
["Colisão de Escória"] = {
414758,
414761,
414765,
},
["[DNT] Player Clone - Dracthyr"] = {
414759,
},
["Cobertura de Terra Substancial"] = {
414767,
415088,
},
["Chamar Infernais"] = {
414768,
},
["Tormento Virulento"] = {
414770,
},
["Tormento Perfurante"] = {
414777,
414834,
},
["[DNT] Research Familiar - Transfer Info"] = {
414788,
414790,
},
["Escorianamite Derretida"] = {
414793,
414794,
414795,
},
["Channel [DNT]"] = {
414798,
472042,
},
["Elemental Energize Ping - Minor Finds [DNT]"] = {
414804,
},
["Elemental De-Energize Ping - Minor Finds [DNT]"] = {
414805,
},
["[DNT] Channel to Minor Find"] = {
414807,
},
["Flame Intro Bolt Aura [DNT]"] = {
414810,
},
["Shadow Intro Bolt Aura [DNT]"] = {
414811,
},
["Sopro de Abóbora"] = {
414817,
414820,
414839,
414841,
414842,
414843,
414844,
414851,
},
["Dádiva do Broto da Vida"] = {
414819,
418783,
},
["[DNT] Summon Collider"] = {
414821,
414822,
416764,
},
["Transform: Visage -> Dragon (Vyranoth) [DNT]"] = {
414833,
414835,
419533,
419534,
},
["[DNT] Quest Launch"] = {
414840,
},
["Transform: Visage -> Dragon (Fyrakk) [DNT]"] = {
414845,
414846,
},
["[DNT] Suffusion Camp Complete"] = {
414847,
},
["Aura da Tocha"] = {
414848,
424115,
},
["Moeda Final"] = {
414849,
416275,
},
["Esconder Nome"] = {
414853,
},
["Fragmento Paracausal de Sulfuras"] = {
414856,
414857,
414858,
418894,
},
["Efeito"] = {
414859,
},
["Evocar Bambambã"] = {
414861,
},
["Salto de Cogumelo"] = {
414862,
422351,
},
["Boffins Following Player [DNT]"] = {
414863,
},
["Colisão de Sulfuras"] = {
414865,
},
["Impacto de Sulfuras"] = {
414866,
},
["Torch Aura (beam)"] = {
414868,
},
["Açoitadeira Oculta"] = {
414871,
},
["Fragmento Paracausal de Val'anyr"] = {
414872,
418892,
},
["Bênção dos Reis Eternos"] = {
414873,
},
["Toque do Fragmento de Val'anyr"] = {
414875,
414912,
},
["Torch Aura (Energized)"] = {
414876,
},
["Evoker Augmentation 10.1 Class Set 2pc"] = {
414877,
},
["Evoker Augmentation 10.1 Class Set 4pc"] = {
414878,
},
["Darkmoon Faire Teleport - Phineas [DNT]"] = {
414879,
},
["Seletor"] = {
414880,
},
["Olhar Fulgurante de Fyrakk"] = {
414885,
},
["[DNT] Ruska Ping - Artifact Found"] = {
414886,
},
["[DNT] Ruska Ping - Monster Found"] = {
414889,
},
["[DNT] Ruska Ping - Rock Found"] = {
414890,
},
["BIG Bunny Visual [DNT]"] = {
414894,
},
["[DNT] Ruska Ping - Unique Find Unearthed"] = {
414897,
},
["Barril de Diversão"] = {
414910,
},
["[DNT] Q07b - Despawn Clone"] = {
414927,
},
["Fragmento Paracausal do Martelo da Perdição"] = {
414928,
418898,
},
["Q03 - Abandon"] = {
414930,
},
["Conversa - Missão de Ironus 01"] = {
414931,
},
["Estouro de Poeira"] = {
414933,
},
["Princesa Vorquinstrasza"] = {
414934,
416679,
},
["Golpes Bélicos"] = {
414936,
414951,
},
["Killed Mite Event [DNT]"] = {
414941,
},
["Adorno Ilusório: Sonhos"] = {
414946,
414947,
},
["[PH] Torch Area Trigger (locked object)"] = {
414948,
},
["Torch Aura (beam) Locked Object"] = {
414954,
},
["Golpe Régio"] = {
414955,
},
["[DNT] Niffen Wagon - Full, Meat"] = {
414956,
},
["[DNT] Hologram Aura"] = {
414958,
1225831,
1259857,
},
["Espinhos de Chamas"] = {
414959,
},
["[DNT] Travard Returns"] = {
414960,
},
["[DNT] Summon Hologram"] = {
414961,
},
["Zhusadormu"] = {
414962,
},
["[DNT] Hologram Rotation"] = {
414963,
},
["[DNT] Ping Hologram Projector"] = {
414964,
},
["Tratar Cogumelos"] = {
414965,
414987,
415298,
415366,
},
["Fragmento Paracausal de Azzinoth"] = {
414968,
418899,
},
["Sonho da Primavera"] = {
414969,
},
["Ondulação Deslocada no Tempo"] = {
414970,
},
["[DNT] Test Glide Events Relative to Max Velocity Mod"] = {
414971,
},
["Zalethgos"] = {
414973,
},
["Raízes Escorchantes"] = {
414974,
417660,
417662,
417663,
418654,
422614,
},
["Fúria de Azzinoth"] = {
414976,
},
["Invisondulação Deslocada no Tempo"] = {
414978,
},
["Killed Titan Boss [DNT]"] = {
414984,
},
["Brasão Onírico do Dragonetinho Encantado"] = {
414985,
},
["Enxameador Real"] = {
414986,
},
["Brasão Onírico da Serpe Encantada"] = {
414988,
},
["Brasão Onírico do Aspecto Encantado"] = {
414989,
},
["Posidriss"] = {
414991,
},
["Ira Incandescente"] = {
414992,
422696,
423259,
424771,
},
["Orbe Ensopante"] = {
414998,
414999,
415000,
415017,
415145,
417269,
},
["Fragmento Paracausal da Gélido Lamento"] = {
415006,
418897,
},
["Marcha da Vinha"] = {
415009,
415011,
415047,
},
["Postura da Espada"] = {
415020,
},
["[DNT]Aurantia Summon Zone Aura Version"] = {
415026,
},
["[DNT]Aurantia Maintain Guardian Zone Aura Version"] = {
415027,
},
["[DNT]Ping Aurantia for Guardian"] = {
415030,
},
["Major Find Excavation Area Trigger [DNT]"] = {
415031,
416223,
417370,
},
["Forma de Lich"] = {
415033,
415133,
415170,
},
["Trégua Fria"] = {
415035,
},
["Tema pela Vida"] = {
415036,
415038,
},
["Eternus Explained [DNT]"] = {
415039,
},
["Toque do Lich"] = {
415052,
},
["Elemental Energize Ping [DNT}"] = {
415053,
},
["Kill Credit Timer [DNT]"] = {
415056,
415418,
417196,
417236,
417247,
420970,
427574,
430663,
472257,
},
["[DNT]Incense Brew Accept Aura"] = {
415060,
},
["[DNT]Cancel Incense Brew Aura"] = {
415061,
},
["[DNT]Cancel Incense Herbs Aura"] = {
415064,
},
["[DNT]Cancel Incense Crystals Aura"] = {
415065,
},
["[DNT]Cancel All Incense Auras"] = {
415067,
},
["[DNT]Incense Slime Mix In Kill Credit"] = {
415074,
},
["Escavação Iniciada!"] = {
415075,
},
["Postura do Machado"] = {
415090,
},
["Postura da Faca"] = {
415094,
},
["Retomar o Tempo"] = {
415095,
417816,
418758,
},
["Cobertura de Terra Leve"] = {
415102,
},
["Riverbed - Despawn De-Energize Objects [DNT]"] = {
415107,
},
["[DNT] Back En-masse"] = {
415110,
},
["[DNT] Valunei Hammer of Wrath Event"] = {
415111,
},
["Ejeção Maligna"] = {
415117,
415189,
},
["Morte Encarnada"] = {
415130,
415245,
},
["Gelo do Lich"] = {
415132,
},
["Acúmulo de Gelo"] = {
415136,
},
["[DNT] Torch Unlock"] = {
415137,
},
["Acalmando Vorquinzinho"] = {
415141,
},
["Time Signature - Q4/Q5 Complete Ping [DNT]"] = {
415146,
},
["Loucura Luniscante"] = {
415147,
415151,
},
["[DNT] Moonkin Summon 1"] = {
415148,
},
["Capturando Zigue-zigue"] = {
415149,
},
["Captura de Zapo-de-chifre Bebê"] = {
415152,
},
["Óculos Escuros Dourados Periódicos"] = {
415163,
},
["Portal para Exoramas"] = {
415164,
},
["Proteções Estabilizantes"] = {
415166,
},
["Pegar Livro \"Emprestado\""] = {
415167,
},
["Step 04 Weeds [DNT]"] = {
415171,
},
["General do Flagelo"] = {
415172,
415195,
},
["Acorde!"] = {
415174,
415177,
},
["Metronógrafo de Melly++"] = {
415175,
},
["Create Melly's Metronographer++ item [DNT]"] = {
415178,
},
["Comandar Morte-viva"] = {
415180,
},
["Spawn Mantid Item [DNT]"] = {
415181,
415183,
},
["Salto de Luniscante"] = {
415185,
415186,
},
["Tsunami Primevo"] = {
415187,
},
["Lunapoente"] = {
415188,
415190,
},
["Evocar Onda"] = {
415191,
},
["Lunexausto"] = {
415192,
},
["Lâminas Purulentas"] = {
415193,
415196,
415197,
415199,
},
["Killed Scourge Boss [DNT]"] = {
415194,
},
["Eye of Kilrogg Aura Cance - Selfl [DNT]"] = {
415198,
},
["Ordem Direta - \"Acabe com isso\""] = {
415200,
},
["Arrancando Planta"] = {
415201,
1277321,
},
["Arrancar Planta Concluído"] = {
415202,
},
["[DNT] Send Event: To Wisp"] = {
415203,
},
["[DNT] Tracking Quest"] = {
415206,
436735,
436766,
436768,
436777,
436778,
438930,
466959,
1232626,
},
["Entrelaçar Eterno"] = {
415207,
418220,
418491,
420889,
},
["Fios da Vida"] = {
415208,
415209,
418490,
420890,
423094,
423357,
425745,
425746,
425753,
425772,
425773,
425778,
425780,
425781,
426244,
427136,
427137,
427138,
427139,
427140,
427141,
427186,
427741,
427870,
},
["[DNT] Tracking Quest: Reset Quests"] = {
415210,
},
["[DNT] Ping Spell: Q03 Conversation"] = {
415211,
},
["Cadáver Maculado pela Vileza Purificado"] = {
415212,
},
["Ritual do Sortílego"] = {
415213,
},
["Floricárdio do Surto Onírico"] = {
415216,
415224,
415225,
415239,
},
["Conjurante de Aprimoramento 10.0 Conjunto de Classe de 4 Peças"] = {
415221,
},
["Conjurante de Aprimoramento 10.0 Conjunto de Classe de 2 Peças"] = {
415222,
},
["Vórtice de Vento"] = {
415226,
415227,
415228,
415229,
463170,
},
["Bala de Canhão de Refugo"] = {
415234,
415235,
},
["Contador de Ondas"] = {
415238,
},
["Ping do Portal"] = {
415248,
},
["Bomb Lobber Visual"] = {
415255,
},
["Escudo da Queima Perene"] = {
415256,
},
["Shrapnel Spreader Visual"] = {
415258,
},
["[DNT] Test Inebriation (Movement Only)"] = {
415261,
},
["Gargalhada Pérfida"] = {
415262,
415272,
418131,
418132,
418135,
422280,
},
["Flamethrower Visual"] = {
415271,
},
["Sniper Rifle Visual"] = {
415273,
},
["Chain Lightning Visual"] = {
415274,
},
["Hibernação do Surto Onírico"] = {
415275,
415277,
},
["Chaingun Visual"] = {
415276,
},
["[DNT] Despawn Phase"] = {
415283,
},
["Fragmento Paracausal de Pinatrom, Lâmina Embebida do Caça-marés"] = {
415284,
415410,
418893,
},
["Vine Visual [DNT]"] = {
415285,
},
["[DNT] Send Event: Conversation at Jaedenar"] = {
415286,
},
["Bomb Visual"] = {
415291,
},
["Eruption [DNT]"] = {
415293,
},
["Espalhar Sementes de Fogo"] = {
415294,
415296,
415302,
},
["Cabeça Quente"] = {
415295,
415300,
415301,
415313,
415314,
415316,
415318,
415329,
415330,
416342,
423621,
423623,
423626,
},
["Cronodeslocado"] = {
415303,
},
["Brotação Enredante"] = {
415307,
},
["Germinação Abrasadora"] = {
415310,
},
["[DNT] Dowsing - Igira's Watch"] = {
415317,
},
["Summon Murloc You [DNT]"] = {
415321,
415323,
},
["Evocar Você Murloc"] = {
415322,
415324,
},
["Kill Credit: Larodar [DNT]"] = {
415328,
},
["Cataclismo do Caça-marés"] = {
415339,
415395,
},
["Sonhos Exauridos"] = {
415349,
},
["Lâminas do Terror"] = {
415355,
415360,
415365,
415367,
},
["Tempo Caótico"] = {
415357,
415359,
},
["Summon (DNT)"] = {
415376,
418277,
461206,
1307514,
},
["Death Ping [DNT]"] = {
415379,
},
["Start Conversation: Talking Heads 4 [DNT]"] = {
415381,
},
["Start Conversation: Talking Heads 5 [DNT]"] = {
415382,
},
["Start Conversation: Talking Heads 8 [DNT]"] = {
415384,
},
["Start Conversation: Talking Heads 7 [DNT]"] = {
415385,
},
["Start Conversation: Talking Heads 6 [DNT]"] = {
415386,
},
["Start Conversation: Talking Heads 9 [DNT]"] = {
415387,
},
["Start Conversation: Talking Heads End [DNT]"] = {
415389,
},
["Mais Vibração"] = {
415393,
415394,
},
["Parar com a Vibração"] = {
415396,
415397,
},
["Tower - Clear All + Despawn [DNT]"] = {
415400,
},
["Minor Find Excavation Area Triggers [DNT]"] = {
415402,
417198,
422665,
},
["Lightning Conduit"] = {
415403,
},
["Temporal Fúngico"] = {
415404,
415406,
425293,
},
["Trovão do Caça-marés"] = {
415412,
},
["Benevolência"] = {
415416,
},
["History Viewed [DNT]"] = {
415417,
417249,
},
["Estrada Onírica da Chama"] = {
415419,
},
["Evocar Ácaro (SHY)"] = {
415432,
},
["Mancha de Peixe"] = {
415433,
415434,
},
["Projétil Infinito"] = {
415435,
},
["Areias Maculadas"] = {
415436,
},
["Canalização Arcana com Portal"] = {
415440,
},
["[DNT] Kill Credit: Bear Cleansed"] = {
415443,
},
["[DNT] Escort: Talked with Maiev"] = {
415447,
},
["Lâminas Astrais"] = {
415455,
415458,
415463,
415464,
},
["Carregando Balas de Canhão Pesado"] = {
415461,
},
["Retroceder!"] = {
415468,
},
["Bunny Visual + Area Trigger [DNT]"] = {
415476,
417152,
417972,
422633,
},
["Step 06 Mulch [DNT]"] = {
415477,
},
["Despawn De-Energize Objects [DNT]"] = {
415485,
},
["Desvanecimento do Portal da Fenda Temporal"] = {
415490,
},
["Carga Fúngica"] = {
415491,
415492,
415493,
415494,
415496,
},
["Fungo Glubado"] = {
415495,
},
["Vestimenta do Reparador de Fenda"] = {
415497,
},
["Destruir Bomba"] = {
415500,
415501,
415529,
},
["Medalhas"] = {
415504,
415655,
419953,
466687,
},
["[DNT] Kill Credit: Nolaki Freed"] = {
415505,
},
["Salto Fúngico"] = {
415508,
415509,
415510,
},
["Defendendo a Árvore"] = {
415512,
},
["[DNT] Tree Defender Aura"] = {
415514,
415542,
},
["Abraço do Andassonho"] = {
415516,
415649,
415651,
},
["Condução do Surto Onírico"] = {
415520,
415615,
415627,
415840,
415841,
420429,
420432,
420433,
420434,
420435,
420436,
420437,
420438,
420439,
420440,
},
["Mina de Estilhaços"] = {
415521,
415522,
415523,
415524,
},
["Limite de Ondas"] = {
415526,
},
["[DNT] Tree Defender"] = {
415527,
},
["[DNT] EAB Spot Rewind"] = {
415528,
},
["[DNT] Tree Defender 2"] = {
415534,
},
["Homem de Vime das Sombras"] = {
415536,
415547,
},
["Tempos da Corrida: Circuito do Santuário da Vida Rubi"] = {
415541,
},
["Guiar Veículo da Superflorada"] = {
415546,
},
["Portal Visual [DNT]"] = {
415548,
},
["Bomba de Cinzas"] = {
415555,
415556,
415557,
415559,
},
["Coração de Lobo"] = {
415558,
},
["[DNT] Wickerman of Shadows Cosmetic"] = {
415563,
},
["Arrow Visual [DNT]"] = {
415565,
415572,
},
["Prateado"] = {
415566,
},
["Poção de Cura do Andassonho"] = {
415569,
415628,
},
["[DNT] Summon Guardian: Lysander Starshade"] = {
415573,
415583,
418649,
418650,
},
["[DNT] Summon Guardian: Arko'narin Starshade"] = {
415574,
415580,
},
["Homem de Vime das Ilusões"] = {
415575,
415577,
},
["[DNT] Wickerman of Delusions Cosmetic"] = {
415578,
},
["[DNT] Skull of Guldan Aura"] = {
415579,
},
["Comunhão com a Pedra"] = {
415582,
},
["Binding Visual [DNT]"] = {
415584,
415586,
},
["Vigilância da Guardiã"] = {
415592,
415597,
},
["[DNT] Small Clue Line Ping"] = {
415595,
415910,
416309,
416460,
416661,
418376,
},
["Destino Encapsulado"] = {
415603,
421662,
},
["[DNT] Medium Clue Line Ping"] = {
415608,
415917,
416310,
416470,
416662,
418375,
},
["Homem de Vime dos Espinhos"] = {
415611,
415612,
},
["Destino Encapsulado Maior"] = {
415613,
415621,
415622,
417275,
417276,
},
["[DNT] Wickerman of Thorns Cosmetic"] = {
415618,
},
["Activate Murloc Heroes [DNT]"] = {
415619,
},
["[DNT] Spellvis for Djaradin Spear"] = {
415620,
},
["Trava-corações"] = {
415623,
415624,
415636,
426420,
426447,
},
["Homem de Vime das Brasas"] = {
415629,
415630,
},
["[DNT] Wicker man of Embers Cosmetic"] = {
415631,
},
["[DNT] Felemental Boss Aura"] = {
415634,
},
["Tempos da Corrida: Slalom da Reserva Selvagem"] = {
415638,
},
["Tempos de Corrida: Voo de Fluibrasa"] = {
415639,
},
["Tempos da Corrida: Disputa do Rio do Dossel do Ápice"] = {
415640,
},
["Tempos da Corrida: Montanha-russa de Uktulut"] = {
415641,
},
["Tempos da Corrida: Rotatória Pouso das Asas"] = {
415642,
},
["Tempos da Corrida: Sobrevoo do Gelo Súbito"] = {
415643,
},
["Tempos da Corrida: Circuito da Reserva Selvagem"] = {
415644,
},
["Como Foi Prenunciado"] = {
415646,
416874,
},
["Tempos da Corrida: Circuito do Arvoredo Verdelume"] = {
415650,
},
["Tempos da Corrida: Travessia do Charco"] = {
415652,
},
["Tempos da Corrida: Disputa do Rio da Ravina"] = {
415653,
},
["Tempos de Corrida: Encosta dos Jardins Esmeraldinos"] = {
415654,
},
["Tempos da Corrida: Arremetida de Maruukai"] = {
415656,
},
["Tempos da Corrida: Arremetida do Espelho do Céu"] = {
415657,
},
["Tempos da Corrida: Percurso das Corredeiras"] = {
415658,
},
["Tempos da Corrida: Disparada de Vasta Lazúli"] = {
415659,
},
["Tempos da Corrida: Slalom de Vasta Lazúli"] = {
415660,
},
["Tempos da Corrida: Encosta de Vakthros"] = {
415661,
},
["Tempos da Corrida: Rota de Iskaara"] = {
415662,
},
["Tempos da Corrida: Sobrevoo das Terras Gélidas"] = {
415663,
},
["Tempos da Corrida: Âmbito do Arquivo"] = {
415664,
},
["Tempos da Corrida: Revoada da Floresta Fluente"] = {
415665,
},
["Tempos da Corrida: Prova do Baluarte de Tyr"] = {
415666,
},
["Tempos da Corrida: Circuito do Penhasco"] = {
415668,
},
["Tempos da Corrida: Ascensão da Academia"] = {
415669,
},
["Tempos da Corrida: Jardim Gallivant"] = {
415670,
},
["Tempos da Corrida: Zigue-zague de Cavernas"] = {
415671,
},
["Saques"] = {
415678,
415679,
415680,
415681,
415682,
415683,
415684,
415685,
439757,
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
},
["Estante de Armas da Horda de Sangue"] = {
415686,
415687,
415688,
},
["Estante de Armas da Grande e Gloriosa Aliança"] = {
415689,
415690,
415691,
},
["Ronca-e-fuça do Fumacê"] = {
415692,
},
["Puxando a Bomba Gigante"] = {
415694,
415695,
},
["Movimentação da Bomba"] = {
415696,
},
["Mina de Sangue"] = {
415698,
415700,
415701,
415702,
},
["Escudo da Luz Impenetrável"] = {
415721,
415722,
},
["Salva de Projéteis Infinitos"] = {
415770,
},
["[DNT] Listener"] = {
415772,
},
["Detonação Temporal"] = {
415773,
1240105,
},
["[DNT] Large Clue Line Ping"] = {
415779,
415977,
416311,
416471,
416663,
418374,
},
["Tempos da Corrida: Circuito da Cratera Tormentalho"] = {
415789,
},
["Tempos da Corrida: Ascensão de Morqut"] = {
415790,
},
["Tempos da Corrida: Cruzeiro do Abismo do Ninho da Águia"] = {
415791,
},
["Tempos da Corrida: Rota do Recôndito Meridional"] = {
415792,
},
["Tempos da Corrida: Vaivém da Caldeira"] = {
415793,
},
["Tempos da Corrida: Rota do Recôndito Proibido"] = {
415794,
},
["Tempos da Corrida: Circuito de Cristal"] = {
415795,
},
["Tempos da Corrida: Cruzeiro da Caldeira"] = {
415796,
},
["Tempos da Corrida: Corrida do Enxofre"] = {
415797,
},
["Tempos da Corrida: Slalom Cintilante"] = {
415798,
},
["Tempos da Corrida: Andarilha de Argília"] = {
415799,
},
["Tempos da Corrida: Disparada Sulfurosa"] = {
415800,
},
["[DNT] Arcane Familiar - Split Up"] = {
415802,
415807,
415809,
415855,
415856,
415857,
416472,
416473,
416474,
416664,
416665,
416667,
418382,
418391,
418392,
418686,
418687,
418688,
},
["Poção dos Sonhos Desfeitos"] = {
415810,
423414,
423416,
},
["Armadura Cerimonial de Valhalas"] = {
415811,
},
["Cota da Disciplina"] = {
415814,
},
["Vestes do Vivificador"] = {
415823,
},
["Farpela Decorosa"] = {
415824,
},
["Feitiço Gerar Capitão da Guarda"] = {
415825,
444462,
},
["Triangular"] = {
415826,
},
["Passo Onírico"] = {
415827,
},
["[DNT] Horseman Aura A"] = {
415830,
},
["[DNT] Horseman Aura B"] = {
415831,
},
["[DNT] Horseman Aura C"] = {
415832,
},
["[DNT] Horseman Aura D"] = {
415833,
},
["[DNT] Horseman Aura E"] = {
415834,
},
["Relaxado"] = {
415842,
1269152,
1269167,
1269168,
1269170,
1269171,
},
["[DNT] Horseman Unique Auras"] = {
415844,
},
["Armagedom Sagrado"] = {
415847,
},
["Aqui Está, Camarada!"] = {
415849,
416105,
},
["Venoflama"] = {
415850,
},
["Maldição das Brasas"] = {
415858,
415861,
415862,
415865,
415923,
415925,
415930,
415941,
415944,
415949,
415955,
415956,
415957,
415958,
415960,
415961,
415984,
415985,
415987,
415990,
416019,
416021,
416022,
416024,
416164,
416165,
416167,
416168,
416172,
416173,
416175,
416177,
416178,
416179,
416180,
416181,
},
["[DNT] Earth Site Marker Aura"] = {
415859,
},
["[DNT] Water Site Marker Aura"] = {
415860,
},
["Sem Sincronia"] = {
415863,
},
["Sombra do Homem de Vime"] = {
415864,
},
["Tempos da Corrida: Treva da Selva Maleva"] = {
415866,
},
["Tempos da Corrida: Investida de Inverno"] = {
415867,
},
["Tempos da Corrida: Espiral de Nordrassil"] = {
415868,
},
["Tempos da Corrida: Raio de Hyjal"] = {
415869,
},
["Tempos da Corrida: Viagem da Foguetovia"] = {
415870,
},
["Tempos da Corrida: Grid do Vale Gris"] = {
415871,
},
["Tempos de Corrida: Tour de Durotar"] = {
415872,
},
["Tempos da Corrida: Rede de Tramateia"] = {
415873,
},
["Tempos da Corrida: Deriva de Desolação"] = {
415874,
},
["Tempos da Corrida: Disparada da Grande Divisória"] = {
415875,
},
["Tempos da Corrida: Zagaia do Urzal"] = {
415876,
},
["Tempos da Corrida: Linha de Mil Agulhas"] = {
415877,
},
["Tempos da Corrida: Escala das Ruínas de Feralas"] = {
415878,
},
["Tempos da Corrida: Circuito de Ahn'Qiraj"] = {
415879,
},
["Tempos da Corrida: Tour de Uldum"] = {
415880,
},
["Tempos da Corrida: Circuito da Cratera Un'Goro"] = {
415881,
},
["[DNT] Banshee Queen Aura"] = {
415882,
},
["Míssil do Teste"] = {
415884,
},
["Dádiva do Lobo de Guerra Branco"] = {
415887,
},
["Remove 1 Out of Sync Stack [DNT]"] = {
415888,
},
["[DNT] Dragon Isles - Sound Enabler- WAR Machine"] = {
415889,
},
["Lança-bomba"] = {
415893,
415894,
415951,
416725,
417214,
417215,
},
["Dispersor de Estilhaços"] = {
415896,
416476,
416726,
417227,
},
["(DNT) Shadow Channelling"] = {
415897,
},
["Canhão Elétrico"] = {
415900,
416556,
416728,
417243,
466574,
},
["Manitiro"] = {
415902,
415903,
415904,
415905,
416564,
416730,
},
["[DNT]Whelp: Sleep Zzz (small)"] = {
415911,
},
["Invisibilidade em Massa Aprimorada"] = {
415945,
},
["[DNT] Credit Event"] = {
415950,
},
["Time Slime Prime Combat Start Conversation [DNT]"] = {
415952,
},
["Aplicar Barra de Habilidade do Medidor de Porcas e Parafusos"] = {
415964,
},
["[PH] Cogs  Area Trigger"] = {
415965,
},
["Cervejantes Borbulhantes"] = {
415967,
415968,
1220448,
1220492,
1220502,
1220503,
},
["Cancelar Bolhas de Valdrakken"] = {
415969,
},
["Alertas do Conjurante"] = {
415970,
416016,
416025,
416026,
416107,
416110,
},
["[DNT] Spellvis for Tuskarr Scaling Knife"] = {
415979,
},
["[DNT] Spellvis for Kebab"] = {
415982,
},
["Entrar em Masmorra Pequena"] = {
415983,
},
["Chá de Botão-da-paz Sonolento"] = {
416001,
},
["[DNT] Kill Credit: Fel Portal Closed"] = {
416018,
},
["Sinal para Lysandre"] = {
416036,
},
["Devoção Onírica"] = {
416047,
416120,
416122,
416123,
416127,
416132,
},
["Espeto Torturante"] = {
416052,
426765,
},
["Consideração de Lysandre"] = {
416061,
416070,
},
["Poço Putrefato"] = {
416067,
416071,
416072,
},
["Phase Blocker [DNT]"] = {
416078,
},
["BIG Bunny Visual + Area Trigger [DNT]"] = {
416088,
418597,
418677,
},
["Combustível para o Fogo"] = {
416094,
},
["Sobrecarga Eônica"] = {
416096,
},
["[DNT] On the Move"] = {
416097,
417853,
434979,
441721,
441774,
444457,
447896,
},
["[DNT] Cancel On the Move"] = {
416098,
417854,
},
["Queda dos Sonhos do Surto Onírico"] = {
416101,
416103,
},
["Dádiva do Grifo Preto Voraz"] = {
416104,
},
["Recuperação Fúngica"] = {
416108,
},
["(DNT) Channel: Amber"] = {
416109,
},
["Marcando Alvo"] = {
416112,
},
["[DNT] Centaur Site Marker Aura"] = {
416119,
},
["Atrair Percursos Temporais"] = {
416121,
416130,
},
["Event Push [DNT]"] = {
416126,
424112,
424118,
425744,
425776,
427232,
427903,
428899,
429041,
430911,
431155,
431237,
431369,
431930,
432848,
434667,
436959,
437170,
454639,
455204,
458394,
458451,
458837,
458862,
459354,
459701,
460481,
461469,
464214,
464436,
468155,
470144,
472274,
472586,
472857,
472967,
473404,
474403,
1214045,
1222198,
1222200,
1223045,
1223208,
1223737,
1223849,
1224820,
1224846,
1225289,
1225821,
1227970,
1230625,
1252011,
1256669,
1261450,
1264647,
1265401,
1265975,
1266771,
1266959,
1267224,
1269174,
1270950,
1286811,
},
["RTC 1st Pass [DNT]"] = {
416129,
},
["(DNT) Summon Klaxxi Warriors"] = {
416131,
},
["Desarraigar Cipó Maltevil"] = {
416138,
},
["Sopro Temporal"] = {
416139,
},
["Colheitadeira – Falar"] = {
416140,
},
["Exposição à Peste"] = {
416142,
},
["Travessa de Festa Portátil"] = {
416145,
416149,
},
["Red Eyes [DNT]"] = {
416146,
},
["[DNT] Bloodfeast Aura"] = {
416147,
},
["Evocar Guardião Infinito"] = {
416148,
416152,
420049,
420058,
},
["Puxar Intestino"] = {
416159,
},
["Feixe de Puxar Intestino"] = {
416160,
},
["[DNT] Clue Spot, Jackpot"] = {
416161,
416163,
416169,
416176,
416193,
417001,
},
["(DNT) Amber Pool"] = {
416171,
},
["Resplendor da Linha do Tempo"] = {
416182,
416184,
416185,
},
["Perícia Demoníaca"] = {
416183,
},
["[DNT] Meat Missiles"] = {
416187,
},
["Desativar Saques"] = {
416190,
},
["Carregar Pedaço de Abominação"] = {
416191,
},
["[DNT] Infinite Summoner Enter Combat Lockout"] = {
416195,
},
["[DNT] Encounter: In Lower Floor Area Trigger"] = {
416202,
},
["[DNT] Test Mounting in Combat"] = {
416203,
},
["[DNT]Cancel Red Whelp Intro Conversation"] = {
416204,
},
["Jogar na Fenda"] = {
416208,
},
["[DNT] Meat Rift Impact"] = {
416211,
},
["Intervenções de Mau Gosto"] = {
416214,
},
["Fique Um Pouco Mais"] = {
416217,
1258030,
1258037,
1258063,
},
["[DNT] Send Event: Conversation in Shadow Hold's Lower Floor"] = {
416218,
},
["Pedra da Alma do Lorde Nihilus"] = {
416219,
416229,
416694,
},
["[DNT] Bloody Time Rift Aura"] = {
416222,
},
["Remédio Enânico"] = {
416224,
419775,
421373,
449197,
458119,
460909,
1226262,
},
["[DNT] Bloody Rift Explosion"] = {
416226,
},
["Projeção Temporal"] = {
416231,
},
["Tower - Major Find - Clear All + Despawn [DNT]"] = {
416235,
},
["Assistir ao Desenrolar da História"] = {
416240,
},
["[DNT]Cancel Bronze Whelp Intro Conversation"] = {
416243,
},
["Ping De-Energize Creature [DNT]"] = {
416248,
},
["De-Energize Stomp Aura [DNT]"] = {
416249,
},
["[DNT] Create Item: Waking Lotus"] = {
416253,
},
["[DNT] Dormant Temporal Rift"] = {
416260,
},
["Fenda Temporal em Colapso"] = {
416261,
},
["Corrupção Infinita"] = {
416263,
416264,
416265,
416266,
416290,
},
["Armadura Corroída"] = {
416268,
418345,
},
["RUA2"] = {
416269,
},
["Honra dos Renegados"] = {
416270,
},
["[DNT] RP Aura"] = {
416279,
435549,
},
["[DNT] Elemental Familiar - Split Up"] = {
416286,
416289,
416291,
},
["Cabeça Quente Amaldiçoada"] = {
416327,
416331,
416332,
416334,
416335,
},
["Grimório do Diabrete Vil do Fogo do Inferno"] = {
416330,
},
["Grimório do Diabrete Vil Tocado pelo Caos"] = {
416336,
},
["Grimório do Diabrete Vil Trapaceiro"] = {
416339,
},
["Grimório do Diabrete Bestial"] = {
416344,
},
["Grimório do Diabrete do Fogo Negro"] = {
416352,
},
["[DNT] Book Storm"] = {
416353,
},
["Grimório do Diabrete do Gelo Vil"] = {
416360,
},
["Acólito da Chama Sombria"] = {
416361,
},
["[DNT] Book Aura"] = {
416362,
},
["[DNT]Cancel Blue Whelp Intro Conversation"] = {
416363,
},
["Grimório do Diabrete do Fogo Mórbido"] = {
416364,
},
["[DNT]Cancel Green Whelp Intro Conversation"] = {
416365,
},
["Grimório do Diabrete Preso ao Éter"] = {
416366,
},
["[DNT] Book Storm Area Trigger FX"] = {
416367,
},
["Grimório do Diabrete Brasavil"] = {
416368,
},
["Gelo Cegante"] = {
416369,
},
["Pá Britadeira"] = {
416370,
},
["De-Energize Self [DNT]"] = {
416371,
},
["[DNT] Delusion Curse Visual"] = {
416479,
},
["Inferno Liberto"] = {
416506,
},
["[DNT] Delusion Clone Mirror"] = {
416555,
},
["[DNT] Area Trigger Ping"] = {
416559,
},
["Somnicerne Ardente"] = {
416560,
},
["Somnicerne Cinzento"] = {
416561,
},
["Somnicerne Fulgurante"] = {
416562,
},
["Somnicerne Assolado"] = {
416563,
},
["Somnicerne Seivoso"] = {
416565,
},
["[DNT] Ride Book Vehicle"] = {
416566,
},
["Rasgar Páginas"] = {
416592,
420230,
},
["Gambito de Xavius"] = {
416615,
},
["Evocar Berramedo"] = {
416616,
},
["[DNT] Nest Interact"] = {
416617,
},
["Flor de Perdição"] = {
416621,
416699,
},
["Pausado"] = {
416633,
420108,
424193,
424437,
},
["[DNT] Despawn Bunny"] = {
416666,
},
["[DNT] Delusions AT Cosmetic Despawn"] = {
416670,
416674,
416677,
416680,
416698,
416700,
416702,
416703,
416704,
416705,
},
["[DNT] Book Destroyed"] = {
416673,
},
["Aprender Princesa Vorquinstrasza"] = {
416678,
},
["Espadim Intrépido"] = {
416682,
},
["Espadim Valente"] = {
416683,
},
["Nexus de Arruinamago"] = {
416684,
},
["Lança-fogo Defumado"] = {
416685,
},
["Vigilante da Tempestade"] = {
416686,
},
["Guardião Sagrado"] = {
416687,
},
["Fatiador de Icor"] = {
416688,
},
["Porrete Rochacrânio"] = {
416689,
},
["Guia do Errante"] = {
416690,
},
["Purificador Remodelado"] = {
416691,
},
["Chapéu de Couro Santificado"] = {
416692,
},
["Aprender Annuna"] = {
416693,
},
["Aprender Collibrius"] = {
416695,
},
["Aprender Somnius"] = {
416696,
},
["Item Identificado"] = {
416697,
},
["Console da Legião Desativado"] = {
416701,
},
["[DNT] Test Required Mount Capability Flags"] = {
416707,
},
["[DNT] Ping: Start Ceremony"] = {
416711,
},
["[DNT] Play Scene: Facial Marking Runes"] = {
416712,
},
["Essência Necrótica"] = {
416713,
},
["Chama Intensificante"] = {
416714,
419800,
},
["Zona de Impacto"] = {
416719,
451755,
},
["[DNT] Slain"] = {
416723,
},
["Arma da Horda de Sangue"] = {
416731,
},
["Arma da Grande e Gloriosa Aliança"] = {
416732,
},
["[DNT] Facial Marking: Conversation Start"] = {
416733,
},
["[DNT] Facial Marking: Completed"] = {
416734,
},
["[DNT] Facial Marking: Cancel Scene"] = {
416735,
},
["Teleporte: Ulderoth"] = {
416736,
},
["Teleporte: Azerira"] = {
416737,
},
["Teleporte: Azq'roth"] = {
416738,
},
["Teleporte: Terras Bélicas"] = {
416739,
},
["Teleporte: A.Z.E.R.O.T.H."] = {
416740,
},
["Mandíbulas Venenosas"] = {
416744,
},
["Veneno de Anub'ar"] = {
416745,
},
["Arremesso Enredador"] = {
416750,
},
["Miasma da Peste"] = {
416751,
417220,
},
["[DNT] Test Sound Titan Nova Heavy"] = {
416755,
},
["[DNT] Test Sound Titan Channel Omni"] = {
416756,
442996,
},
["[DNT] Test Sound Titan Bolt"] = {
416757,
416758,
416759,
},
["[DNT] Ice Block Aura"] = {
416762,
},
["Traquinagem de Menethil"] = {
416766,
},
["Querela Gélida"] = {
416773,
},
["[DNT] Ghostly Cosmetic"] = {
416779,
423645,
},
["[DNT] Kick Ice Block Extra Action Aura"] = {
416781,
},
["[DNT] Infinite Summoner - Cosmetic Channel - Out of Combat"] = {
416783,
},
["Chutar Cristal Pulsante"] = {
416784,
},
["[DNT] Trigger Spot"] = {
416786,
},
["Quentinho"] = {
416787,
},
["Posicionar Tocha da Colheita"] = {
416791,
416794,
},
["Lança Devolvida"] = {
416795,
416823,
416824,
},
["Tocha da Colheita Reserva"] = {
416796,
},
["[DNT] Face Crystal"] = {
416797,
},
["[DNT] Ice Block Enters Portal"] = {
416801,
},
["[DNT] Fightin' Greens"] = {
416802,
419586,
421864,
},
["[DNT] Into the Portal"] = {
416808,
},
["Paulada do Pterrordax"] = {
416810,
},
["Criatura do Sonho"] = {
416811,
420351,
424811,
429610,
434250,
},
["Remover Itens Pinhões Vis"] = {
416815,
},
["Dizimação Infernal"] = {
416817,
},
["Explosão Devastadora"] = {
416819,
},
["[DNT] Ice Block Eject All Passengers"] = {
416821,
},
["[DNT] Exit Ice Block"] = {
416822,
},
["Eclipse da Lua"] = {
416827,
416833,
416845,
416855,
},
["Marca do Caos - Cópia"] = {
416829,
416830,
},
["Monstruosidade Maleável"] = {
416831,
},
["[DNT] Ride Frost Giant"] = {
416832,
},
["[DNT] Despawn Ping"] = {
416835,
429035,
433965,
1232525,
},
["10.1 Loamm Niffen Alt Rep Buff Quick Change [DNT]"] = {
416836,
417362,
},
["Tempos da Corrida: Gambito de Guilnéas"] = {
416839,
},
["Tempos da Corrida: Largada de Loch Modan"] = {
416840,
},
["Tempos da Corrida: Arrancada Abrasadora"] = {
416841,
},
["Tempos da Corrida: Circuito do Crepúsculo"] = {
416842,
},
["Tempos da Corrida: Viagem do Vento Morto"] = {
416843,
},
["Tempos da Corrida: Flash da Floresta de Elwynn"] = {
416844,
},
["Tempos da Corrida: Gala de Gurubashi"] = {
416846,
},
["Tempos da Corrida: Arranca-rabo de Altaforja"] = {
416847,
},
["Tempos da Corrida: Batalha da Barreira do Inferno"] = {
416848,
},
["Tempos da Corrida: Tertúlia das Terras Pestilentas"] = {
416849,
},
["Tempos da Corrida: Refrega da Angra do Butim"] = {
416850,
},
["Tempos da Corrida: Agrura de Fazfagulha"] = {
416851,
},
["Tempos da Corrida: Kombate dos Krazzodutos"] = {
416852,
},
["Tempos da Corrida: Circuito de Cristarrubra"] = {
416853,
},
["[DNT] Frost Giant Dissolve"] = {
416854,
},
["Maldição Sombria"] = {
416856,
416864,
416865,
416987,
416988,
417019,
417020,
417224,
417228,
417233,
470243,
},
["[DNT] Shadow Fire Cosmetic"] = {
416860,
},
["Senhor do Medo Polimorfado"] = {
416862,
},
["Assento do Ídolo - Obter Alvos"] = {
416866,
},
["Bênção da Forja da Luz"] = {
416871,
},
["Inspiração da Forja da Luz"] = {
416872,
416873,
},
["Harmonização do Sonho"] = {
416877,
422306,
422812,
426871,
426931,
426932,
426933,
427352,
},
["[PH] Interact with Idol Objective"] = {
416878,
},
["Sopro da Terra"] = {
416879,
416880,
},
["[DNT] Active Temporal Rift"] = {
416883,
},
["[DNT] Through the Rift"] = {
416884,
416885,
},
["[DNT] Open Rift"] = {
416886,
},
["Consertando Percursos Temporais"] = {
416959,
},
["Val'kyr Aprisionada"] = {
416961,
},
["Conceder Val'kyr Não Nascida"] = {
416985,
},
["Arremesso da Val'kyr"] = {
416986,
},
["[DNT] Summon Unborn"] = {
416989,
420227,
},
["[DNT] Grasp of Shadow Cosmetic"] = {
416992,
},
["[DNT] Rift Impact"] = {
416995,
},
["[DNT] Test Force Equip"] = {
416997,
},
["Fyr'alath, o Demolidor de Sonhos"] = {
417000,
420248,
},
["[DNT] Tracking Quest - Small"] = {
417005,
},
["[DNT] Tracking Quest - Medium"] = {
417006,
},
["[DNT] Tracking Quest - Large"] = {
417007,
},
["[DNT] On Death"] = {
417008,
},
["[DNT] Q03 - Medium Clue Line Ping"] = {
417009,
},
["[DNT] Q03 - Large Clue Line Ping"] = {
417010,
},
["Transmutar Informação"] = {
417012,
433811,
},
["10.1.5 Secrets - Idol - 00"] = {
417015,
},
["Bar Tab Covered [DNT]"] = {
417021,
},
["[DNT] Frozen Shackles"] = {
417022,
417031,
417032,
},
["Lâmina Selvagem"] = {
417033,
417121,
417125,
417129,
417248,
},
["Ingredient Game - Active"] = {
417034,
},
["Ingredient Game Active - Cancel"] = {
417036,
},
["Evocar Recrutador dos Ingredientes"] = {
417037,
417070,
420743,
420745,
433985,
433986,
444245,
444246,
469016,
1230669,
1230670,
1246613,
1246615,
1287491,
1287492,
},
["[DNT] Bolvar Exit Vehicle"] = {
417038,
},
["Bênção de Freya"] = {
417041,
},
["[DNT] Sentinel React"] = {
417047,
},
["Petrescama Profética"] = {
417049,
417050,
417069,
417139,
417290,
417356,
},
["Um Homem e Seu Cavalo Cavalgam"] = {
417055,
},
["Mostre-me Sua Força"] = {
417080,
},
["Continência!"] = {
417120,
},
["Ampulheta Infusa"] = {
417124,
417140,
417144,
417153,
417154,
417156,
},
["Quero Ver Você Rir!"] = {
417127,
},
["Vestimenta Lunamarca"] = {
417130,
},
["Fúria de Fyr'alath"] = {
417131,
417132,
417134,
417138,
420564,
424094,
},
["Pegar Ampulheta"] = {
417133,
},
["Colocar Ampulheta"] = {
417137,
},
["Add Ingredient D"] = {
417143,
},
["Secagem a Sopro"] = {
417150,
417151,
},
["Areia de Ampulheta Imbuída"] = {
417160,
},
["Add Ingredient C"] = {
417163,
},
["Add Ingredient B"] = {
417167,
},
["Add Ingredient A"] = {
417168,
},
["Rastreador de Progresso"] = {
417172,
456003,
1257904,
},
["Tiered Medallion Setting - Upgrade (DNT)"] = {
417175,
417176,
417177,
417178,
417179,
},
["Mais Brisa"] = {
417180,
417181,
},
["Remove a Stack"] = {
417183,
},
["Trigger Stalker D"] = {
417186,
},
["Ingredient A,B,C,D Visuals"] = {
417187,
1287750,
},
["Trigger Stalker C"] = {
417188,
},
["Trigger Stalker B"] = {
417189,
},
["Trigger Stalker A"] = {
417190,
},
["Sacerdote Inicial"] = {
417191,
},
["Parar com a Brisa"] = {
417193,
417194,
},
["Rewind Viewed [DNT]"] = {
417195,
},
["Minor Finds - Clear All Auras [DNT]"] = {
417197,
},
["Blistering Shalewing: Target Selector [DNT]"] = {
417200,
},
["Caixa da Realidade Alterada"] = {
417205,
},
["Caixa da Realidade Volátil"] = {
417207,
},
["Caixa da Realidade Colapsada"] = {
417208,
},
["[DNT] Banshee Aura"] = {
417209,
},
["[DNT] Summon Vereesa"] = {
417216,
},
["[DNT] Vereesa Spawn"] = {
417217,
},
["(DNT) Void Prison Breaking"] = {
417219,
},
["Morte de Inimigo Surgido na Base"] = {
417221,
},
["Despawn and Scene Cleanup [DNT]"] = {
417222,
},
["[DNT] Shadows Curse Visual"] = {
417232,
},
["Crashing Chaos"] = {
417234,
417282,
},
["Assistir ao Desenrolar dos Eventos"] = {
417235,
},
["Peixe de Guel'dan"] = {
417237,
417241,
417242,
},
["Spawn Scourge Item [DNT]"] = {
417238,
417239,
},
["Criar Glifo de Pedra da Alma do Lorde Nihilus"] = {
417240,
},
["Killed Death Knight You [DNT]"] = {
417244,
},
["Fenoceronte Ancestral"] = {
417245,
},
["Relaxa na Chapa"] = {
417246,
},
["Negócio Malcheiroso"] = {
417250,
},
["Evocar Fruta"] = {
417253,
417287,
417289,
417291,
422215,
422216,
},
["Visgo Perdido"] = {
417254,
417255,
417256,
417257,
417258,
417259,
},
["[DNT] Clearing the Skies Credit"] = {
417261,
},
["Encontro com Eternus"] = {
417268,
},
["[DNT] Dowsing - Academy Tutorial"] = {
417270,
},
["[DNT] Spellvis for Nirobin's Specs"] = {
417271,
},
["Pergaminho da Forma Líquida"] = {
417273,
417277,
},
["Filactério do Zelote"] = {
417274,
},
["[DNT] Travard flies to Brackenhide"] = {
417279,
},
["[DNT] Sky Time"] = {
417281,
},
["[DNT] Lich Aura"] = {
417284,
},
["[DNT] Marithos Chains"] = {
417286,
},
["Moinho Aquoso"] = {
417292,
},
["[DNT] Kill Credit: Travard Eternus Chromie"] = {
417295,
},
["Assistir à História... De Novo"] = {
417296,
},
["[DNT] Flower Wave"] = {
417298,
417588,
},
["Sopapo Ensopado"] = {
417301,
},
["[DNT] Dowsing - Tutorial - Zenata Specs Scene"] = {
417306,
},
["Pausando o Tempo"] = {
417309,
419298,
},
["Turbilhão Encharcado"] = {
417313,
417314,
},
["[DNT] Revive Ping"] = {
417317,
},
["Academy Tutorial Scene Complete [DNT]"] = {
417318,
},
["Glória à Aliança"] = {
417320,
417321,
417322,
417337,
},
["[DNT] Destroy Channel"] = {
417323,
},
["[DNT] Emberbloom Cosmetic Aura"] = {
417324,
417341,
},
["[DNT] Carrying Marithos"] = {
417328,
},
["Limpar Balde d'Água"] = {
417331,
},
["[DNT] Damage Phylactery"] = {
417334,
},
["[DNT] Phylactery Destroyed"] = {
417340,
},
["Tremor da Terra 2"] = {
417344,
},
["Waking Dream Visual"] = {
417351,
},
["Laçada"] = {
417358,
},
["Sem Paralelo"] = {
417360,
},
["Fuga do Espírito Cindido"] = {
417364,
417366,
},
["Cliffside - Major Find - Clear All + Despawn [DNT]"] = {
417369,
},
["Xamã Inicial"] = {
417374,
},
["[DNT] Air Site Marker Aura"] = {
417375,
},
["[DNT] Niffen Site Marker Aura"] = {
417376,
},
["[DNT] Dragonkin Site Marker Aura"] = {
417377,
},
["[DNT] Despawn EVERYTHING ping"] = {
417379,
434898,
434912,
},
["Notificação em Texto"] = {
417380,
},
["Druida Inicial"] = {
417382,
},
["Paladino Inicial"] = {
417383,
},
["Arremesso Sombrio"] = {
417386,
417496,
},
["Ordem da Aurora Argêntea Potencializada"] = {
417391,
},
["Fogo de Bordo Aéreo"] = {
417393,
417394,
417395,
417396,
},
["[DNT] Cancel Scene"] = {
417398,
422946,
},
["Cosmetic - Sleep Zzz Breakable (Dead Anim)"] = {
417399,
},
["Aura de Ativação do Piti Tempestuoso"] = {
417405,
},
["Veneno do Sangue"] = {
417406,
417409,
},
["Giving Farewell [DNT]"] = {
417408,
},
["Cicatriz Temporal"] = {
417412,
417413,
417414,
},
["Medoloc"] = {
417417,
417418,
},
["Poça de Visgo de Azmerloth"] = {
417420,
417421,
},
["[DNT] Dream Teleport"] = {
417422,
421619,
},
["Fonte Evolucionária"] = {
417423,
},
["[DNT] Peace Phase"] = {
417424,
421497,
},
["Forja de Purificação"] = {
417426,
417427,
},
["Mordida de Fyr'alath"] = {
417431,
417445,
417446,
421506,
},
["Desarraigar Cipó Maltevil Grande"] = {
417435,
},
["Surpresa Espinhosa"] = {
417436,
417889,
417896,
417897,
417898,
417900,
417901,
417905,
417907,
417908,
417910,
417922,
},
["Storm Snatch Target Aura Cancel [DNT]"] = {
417442,
},
["Ampulheta Acelerante"] = {
417449,
417452,
417456,
417458,
},
["Laceração Onírica"] = {
417455,
419161,
419217,
420644,
425481,
428956,
428957,
428958,
429002,
},
["Wrathion Invites to Valdrakken [DNT]"] = {
417459,
},
["Astutinha"] = {
417464,
},
["Indicator [DNT]"] = {
417465,
},
["Indicator Visible [DNT]"] = {
417466,
},
["Inflamar"] = {
417467,
},
["Suporte de Loszkeleth"] = {
417469,
},
["Barreira de Deslocamento"] = {
417474,
417475,
},
["Deslocar Cronossequência"] = {
417481,
},
["Confluxo da Linha Temporal"] = {
417482,
419379,
419380,
419383,
421080,
1291696,
1291697,
},
["Potencialização Frígida"] = {
417487,
417488,
},
["Explosão Entorpecente"] = {
417490,
},
["Criopatia"] = {
417491,
417492,
},
["Ruptura Ultragélida"] = {
417493,
},
["[DNT]Searing Slam Lockout Aura"] = {
417494,
},
["Marca de Escória"] = {
417497,
},
["Escória Incendiada"] = {
417498,
},
["Examinar Terra"] = {
417504,
417506,
422714,
422716,
422725,
422727,
422728,
422729,
422730,
422731,
422754,
422755,
422756,
422757,
422758,
422760,
422762,
422763,
422764,
422765,
422766,
422767,
422768,
422769,
422770,
422771,
422772,
422773,
422774,
422775,
422777,
422780,
422781,
423157,
423158,
423982,
423983,
424287,
424288,
},
["Ao Pó"] = {
417507,
1271098,
},
["Semente do Sonho Gigante"] = {
417508,
417526,
417550,
417867,
425848,
},
["Skardyn"] = {
417509,
},
["Ritual do Caçador Vil Gorjakaus"] = {
417510,
},
["To Dust (DNT)"] = {
417515,
},
["Checkpoint 5 Signpost [DNT]"] = {
417519,
},
["Visões de N'Zoth"] = {
417520,
},
["Dragonskull Island - Abereth Betrayal Scene [DNT]"] = {
417523,
},
["Abereth Betrayal Scene Complete [DNT]"] = {
417525,
},
["Clone Check [DNT]"] = {
417528,
419542,
444038,
444041,
1216724,
1216726,
},
["Grimório do Caçador Vil Zorothiano"] = {
417529,
},
["Trigger 1 [DNT]"] = {
417530,
419547,
},
["Trigger 2 [DNT]"] = {
417531,
419548,
},
["Retreat (Visual Only)"] = {
417533,
},
["Gambito do Ladrão do Tempo"] = {
417534,
417545,
},
["Aranha Esmagada!"] = {
417535,
417536,
},
["Aranha Esmagada - Cancelar"] = {
417538,
},
["[DNT] Ground Check"] = {
417541,
},
["(DNT) Aqir Egg Breaking"] = {
417542,
},
["Grimório do Caçador Vil Antorano"] = {
417546,
},
["Grimório da Vilgorja Voraz"] = {
417547,
},
["Protodraco dos Cavalgantes de Azeroth"] = {
417548,
},
["[DNT] Flame Beam"] = {
417551,
421127,
},
["Velocidraco dos Cavalgantes de Azeroth"] = {
417552,
},
["Dracarisco dos Cavalgantes de Azeroth"] = {
417554,
},
["Reconforto"] = {
417555,
455421,
470325,
470327,
470331,
470332,
},
["Dracoleante dos Cavalgantes de Azeroth"] = {
417556,
},
["Kill Credit: Solve the Mystery"] = {
417558,
418438,
},
["Fire on Eye of Ysera [DNT]"] = {
417559,
},
["Pegar Montaria"] = {
417560,
417563,
417564,
417565,
417566,
431051,
431052,
},
["Eligibility Check [DNT]"] = {
417562,
},
["Gurrbllluurrbbblluurrr Vil"] = {
417570,
417573,
417574,
},
["Canalização do Dragomorfo verde em ataque de fogo"] = {
417572,
},
["Credit Aura [DNT]"] = {
417576,
},
["Kill Credit: Larodar (Aura) [DNT]"] = {
417580,
},
["Presença Inflamável"] = {
417583,
417585,
},
["10.1.5 Secrets - Day 1 - Tutorial - Create Mystery Box"] = {
417584,
},
["Deslizar, Borrifar e Talhar"] = {
417586,
},
["Estandarte Fumegante dos Aspectos"] = {
417591,
},
["Ampulheta"] = {
417592,
},
["Véu Deslocado no Tempo"] = {
417593,
419566,
},
["Gancho Draconídeo"] = {
417594,
417597,
},
["Estouro Enlouquecedor"] = {
417598,
417626,
},
["Dreamseed Sapling - Unused"] = {
417599,
417601,
},
["Tap List - Reward World Text [DNT]"] = {
417603,
428149,
428201,
429764,
},
["Influenciando Primevista..."] = {
417607,
},
["Cálice Devolvido"] = {
417608,
},
["Que Abelhezura!"] = {
417609,
},
["[DNT] FX Test Spell"] = {
417613,
},
["Ampulheta de Um Minuto"] = {
417618,
},
["Drenar Blurrgggllbbluub"] = {
417619,
},
["Crescimento Envolvente"] = {
417622,
},
["Envoltório de Sombras"] = {
417623,
417651,
1308499,
},
["Baú"] = {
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
433669,
1281682,
},
["Caçando a Aliança"] = {
417635,
},
["Caçando a Horda"] = {
417636,
},
["Bacinete Quântico"] = {
417639,
},
["Semente do Sonho Pequena"] = {
417642,
417643,
417644,
417886,
425872,
},
["Semente do Sonho Roliça"] = {
417645,
417646,
417647,
417885,
425871,
},
["Força da Natureza Ígnea"] = {
417652,
417653,
417654,
422611,
426522,
},
["Time Rift Boss Visual"] = {
417655,
417657,
417658,
417659,
417661,
417669,
},
["Cosmetic - Dream Disperse [DNT]"] = {
417656,
},
["Arvoroso Ígneo"] = {
417666,
},
["Arvoroso Calcinado"] = {
417667,
1288354,
},
["Arvoroso Renovado"] = {
417668,
},
["Tentáculo Enorme"] = {
417671,
417673,
417674,
},
["Menu Epic A"] = {
417672,
},
["Blingrandecedor"] = {
417675,
},
["M.O.D.O. de Festa"] = {
417677,
},
["Abotocador Orgânico"] = {
417678,
},
["[DNT] Send Start Event"] = {
417679,
1263630,
},
["[DNT] Transform Cards"] = {
417681,
},
["Entrar em Aberrus"] = {
417682,
},
["Chamar Tentáculos"] = {
417683,
},
["Dissemina-dor Eletroacelerado"] = {
417689,
},
["[DNT] Hearthstone Card Pile"] = {
417690,
},
["Sair de Aberrus"] = {
417693,
},
["Evocações do Teleporte de Oman"] = {
417695,
417696,
},
["Jardim da Corrupção"] = {
417697,
417698,
417704,
417717,
418251,
418252,
418253,
418254,
},
["Você Não Está Reparado"] = {
417701,
417721,
},
["Reinício das Recargas"] = {
417703,
},
["Ninho de Dorso-do-trovão"] = {
417705,
},
["[DNT]DOES NOT WORK Closing Portal"] = {
417707,
},
["Grant Kill Credit"] = {
417708,
},
["Uma Transação Ponderada e Cordial"] = {
417709,
},
["Canalizar Poder"] = {
417711,
429116,
},
["Luz Crescente, Noite Cadente"] = {
417712,
},
["Luz Crescente, Noite Cadente - Dia"] = {
417714,
},
["Luz Crescente, Noite Cadente - Noite"] = {
417715,
},
["Squash!"] = {
417718,
},
["Mount, Flying - Proto-Dragon, fire [DNT]"] = {
417720,
},
["Lentes Oculares de Cristal"] = {
417722,
},
["Bar dos Tecnoleitores"] = {
417728,
},
["Autoajustando..."] = {
417729,
},
["Ambarma 2000, Patente Pendente"] = {
417732,
},
["Contribuir com Semente do Sonho Gigante"] = {
417734,
},
["Claraboia Micélica"] = {
417735,
},
["Atenção aos Joelhos"] = {
417738,
},
["Aba Coberta"] = {
417739,
},
["Contribuir com Orvalho Esmeralda"] = {
417746,
422824,
},
["Retaliação da Forja da Luz"] = {
417747,
},
["Vento Varredor"] = {
417748,
},
["Hiper Gigazapeador"] = {
417752,
417754,
417757,
},
["Hide A"] = {
417756,
},
["Descarnificador 3000"] = {
417763,
417765,
417767,
417770,
},
["Mordida Pavorosa Potencializada"] = {
417764,
},
["[DNT]Vapor Lord Power Bar Color"] = {
417766,
},
["Remover Óculos"] = {
417768,
417844,
},
["[DNT]Dreadstalker Power Bar"] = {
417769,
},
["Evocar Guarda Vil Potencializado"] = {
417774,
},
["Juntando as Peças"] = {
417775,
},
["Salvação Temporal"] = {
417776,
417842,
418093,
418176,
419928,
420114,
},
["Base de Fios"] = {
417779,
},
["Impacto do Raio"] = {
417780,
},
["Ímã Bem Grande"] = {
417781,
417813,
},
["Batida Impositora de Medo"] = {
417782,
},
["[DNT]Druid Portal Kill Credit"] = {
417783,
},
["IR PARA Dor"] = {
417784,
},
["Pingar Terra - Menor"] = {
417787,
},
["Pingar Terra - Maior"] = {
417788,
},
["Agonia Ceifadora"] = {
417791,
417794,
417797,
417798,
},
["Trevas..."] = {
417796,
},
["Menos de 20% dos pontos de vida"] = {
417801,
},
["NAK Test Spell 6 [DNT]"] = {
417804,
},
["Espírito de Cooperação"] = {
417805,
},
["Descarga Bifurcada"] = {
417808,
},
["Deslocamento do Sonho"] = {
417809,
},
["Hide B"] = {
417810,
},
["Hide C"] = {
417811,
},
["Trapaceiro Temporal"] = {
417814,
},
["Uma Amizade Previsível"] = {
417815,
},
["Item Push - Sundered Shackles Key [DNT]"] = {
417817,
},
["Hide A Cancel"] = {
417818,
},
["Hide B Cancel"] = {
417819,
},
["Hide C Cancel"] = {
417820,
},
["Hide D"] = {
417821,
},
["Hide E"] = {
417822,
},
["Hide F"] = {
417823,
},
["Hide G"] = {
417824,
},
["Hide H"] = {
417825,
},
["Hide I"] = {
417826,
},
["Hide J"] = {
417827,
},
["Hide D Cancel"] = {
417828,
},
["Hide E Cancel"] = {
417829,
},
["Hide F Cancel"] = {
417830,
},
["Hide G Cancel"] = {
417831,
},
["Hide H Cancel"] = {
417832,
},
["Hide I Cancel"] = {
417833,
},
["Retrocessão Interrompida"] = {
417834,
},
["Hide J Cancel"] = {
417835,
},
["Séquito de Wrathion"] = {
417837,
417841,
},
["Âncora de Fios"] = {
417839,
},
["Cheio de Pólen"] = {
417846,
},
["Transferir Pólen"] = {
417847,
},
["Voo da Abelha"] = {
417848,
},
["Fulgência"] = {
417855,
},
["Pó do Sonho"] = {
417860,
},
["Sonho Profundo"] = {
417861,
},
["Aiding the Accord - Time Rifts - Quest Complete [DNT]"] = {
417862,
},
["Baú Ativo"] = {
417863,
},
["(DNT) Darkness"] = {
417864,
},
["Pelespeto"] = {
417868,
},
["Vegetação Espontânea"] = {
417872,
417873,
417881,
},
["Cleanup A"] = {
417874,
432370,
},
["Time Bubble Visual [DNT]"] = {
417878,
},
["Diabretes Bestiais"] = {
417884,
},
["Cavalgaventos Algariano"] = {
417888,
},
["Garra Pútrida"] = {
417899,
},
["Ampulheta de Dois Minutos"] = {
417902,
},
["Ampulheta de Cinco Minutos"] = {
417903,
},
["Bênção do Guarda de Tyr"] = {
417904,
},
["Ampulheta de Dez Minutos"] = {
417906,
},
["Ampulheta de Trinta Minutos"] = {
417909,
},
["Ampulheta de Sessenta Minutos"] = {
417912,
},
["[DNT] Fel Corruption Title"] = {
417913,
},
["[DNT] Faction Traitor Title"] = {
417914,
},
["(DNT) Activate Beacon"] = {
417916,
},
["(DNT) Beacon Light, Dispell Darkness"] = {
417918,
},
["Semente do Sonho Ativa"] = {
417921,
},
["(DNT) Light"] = {
417923,
},
["Golpe Infuso da Ordem"] = {
417926,
417932,
417933,
417936,
},
["Cleanup B"] = {
417935,
432371,
},
["Morte Carmesim"] = {
417937,
},
["Ira da Bravura"] = {
417938,
418568,
418569,
418570,
418571,
418572,
},
["Tyrita Ecoante"] = {
417939,
417957,
417959,
417960,
417961,
417967,
418080,
418115,
418127,
418268,
418291,
},
["Gerithus channel on fire attack [DNT]"] = {
417942,
},
["[DNT] Change Bear Name"] = {
417943,
},
["Aproximar-se de uma Flor"] = {
417946,
},
["Cleanup C"] = {
417947,
432372,
},
["10.0.7 - promo - WAR Machine - TOY - Dissolve In"] = {
417951,
},
["Expurgar Forasteiros"] = {
417955,
418010,
},
["Green dragon channel, flight fly [DNT]"] = {
417956,
},
["Infuso com Lava"] = {
417958,
},
["Omoplatas Quânticas"] = {
417963,
},
["Luvas Quânticas"] = {
417964,
},
["Peito d'Armas Quântico"] = {
417965,
},
["Perneiras Quânticas"] = {
417966,
},
["Espada Quântica"] = {
417968,
1286293,
},
["Maça Quântica"] = {
417969,
1286292,
},
["Machado Quântico"] = {
417973,
1286291,
},
["Montante Quântico"] = {
417974,
1286290,
},
["Machadão Quântico"] = {
417975,
1286289,
},
["Martelão Quântico"] = {
417976,
1286288,
},
["Cajado Quântico"] = {
417978,
1286287,
},
["Arma de Haste Quântica"] = {
417979,
1286277,
},
["Parar com o Calor"] = {
417980,
417981,
422656,
422659,
},
["Arco Quântico"] = {
417982,
1286286,
},
["Besta Quântica"] = {
417983,
1286285,
},
["Arma de Fogo Quântica"] = {
417984,
1286284,
},
["Faca Quântica"] = {
417985,
1286283,
},
["Minor Find - Only Extra Action Area Triggers [DNT]"] = {
417986,
},
["Soqueira Quântica"] = {
417987,
1286282,
},
["Glaives de Guerra Quânticas"] = {
417988,
1286281,
},
["Varinha Quântica"] = {
417989,
1286280,
},
["Foco Quântico"] = {
417990,
1286279,
},
["Escudo Quântico"] = {
417991,
1286278,
},
["Calor Suave"] = {
417992,
417993,
},
["Tutorial - Clear All + Despawn [DNT]"] = {
417995,
},
["[DNT] Fire Site Marker Aura"] = {
417998,
},
["[DNT] Tutorial Site Marker Aura"] = {
417999,
437993,
},
["Amplificar Vida"] = {
418011,
418012,
},
["Aquisições Avaliativas"] = {
418013,
},
["Fazendo uma Devolução"] = {
418014,
},
["Cinzas do Crepúsculo"] = {
418016,
},
["Petisco de Piquenique"] = {
418023,
},
["Corrupção da Crematória"] = {
418024,
},
["Selo dos Corrompidos"] = {
418025,
},
["Filhote de Silvorno"] = {
418029,
418955,
},
["Chamado da Sentinela"] = {
418031,
},
["Aceitar as Trevas"] = {
418033,
},
["Kill Credit: Grapple Used [DNT]"] = {
418035,
},
["Guel'dan"] = {
418036,
418939,
},
["Espio"] = {
418038,
418931,
},
["Desgritos"] = {
418039,
418950,
},
["Evocar Árvore"] = {
418040,
418044,
418048,
424045,
},
["Robobate 9000"] = {
418041,
418905,
},
["Menu Rare A"] = {
418042,
},
["Menu Common A"] = {
418043,
},
["Dragonete de Guerra Obsidiano"] = {
418045,
418902,
},
["PELA HORDA!"] = {
418046,
},
["N'Rubi"] = {
418050,
418904,
},
["Atrator Comum"] = {
418052,
},
["Atrator Épico"] = {
418053,
},
["Atrator Raro"] = {
418055,
},
["Menu Rare B"] = {
418064,
},
["Menu Epic B"] = {
418066,
},
["Menu Common B"] = {
418067,
},
["Menu Rare C"] = {
418068,
},
["Decalque de Tabuleta"] = {
418069,
},
["Menu Epic C"] = {
418070,
},
["Sentidos de Batalha"] = {
418071,
419609,
419611,
419616,
},
["Menu Common C"] = {
418072,
},
["Espelho dos Amanhãs Fraturados"] = {
418076,
418527,
418773,
418774,
418775,
418776,
},
["Placeholder: Damage Debuff [DNT]"] = {
418077,
},
["Alpati"] = {
418078,
},
["Tobias"] = {
418079,
},
["Percursos Temporais Distorcidos"] = {
418083,
418092,
},
["Bala de Canhão Kultirena"] = {
418088,
},
["10.1.7 Prologue / 10.2.0 Intro Quest Launch"] = {
418090,
},
["Lançar Sonhos"] = {
418096,
},
["Força do Apanhador de Sonhos"] = {
418097,
},
["Devaneio Leve"] = {
418098,
},
["Triturado"] = {
418099,
},
["Catador de Sonhos"] = {
418100,
},
["Mana Potente"] = {
418101,
},
["Brecha Temporal"] = {
418102,
418103,
418148,
},
["Contribuição"] = {
418104,
418175,
418214,
418215,
418300,
430030,
430032,
},
["Nathanos Portal [DNT]"] = {
418106,
},
["Seleção de Dano a Tanque"] = {
418116,
},
["Forçar Moeda"] = {
418117,
418118,
},
["Current Target - Reward World Text [DNT]"] = {
418130,
},
["Glória à Aliança!"] = {
418137,
418152,
},
["Seleção Maior"] = {
418141,
},
["O Poder Deve Ser Meu"] = {
418145,
},
["Self - Reward World Text [DNT]"] = {
418146,
429425,
429840,
430259,
430268,
1235310,
1235474,
1240299,
1240515,
},
["Max A FX Test Priest less lesser shadowform"] = {
418150,
},
["Salto Cauterizante"] = {
418153,
418155,
},
["Tempestade de Laminosserras"] = {
418159,
418160,
418162,
418171,
},
["Nevasca Rigorosa"] = {
418161,
418163,
},
["Minor Find Tutorial Energize Area Trigger [DNT]"] = {
418165,
},
["Avivador"] = {
418166,
},
["Avivamento"] = {
418167,
418247,
},
["Minor Find Tutorial De-Energize Area Triggers [DNT]"] = {
418168,
},
["[DNT] Area Trigger: In Traitor's Rest"] = {
418170,
434914,
},
["Tutorial - Used Energize Ability [DNT]"] = {
418172,
},
["Tutorial - Used De-Energize Ability [DNT]"] = {
418173,
},
["[DNT] AA Collection - Surveying Relic 01; Riverbed"] = {
418174,
},
["[DNT] AA Collection - Dowsing Relic 01; Observatory"] = {
418177,
},
["Medo dos Fanáticos"] = {
418178,
},
["Placa do Vingador da Luz"] = {
418179,
},
["Armamentos do Vingador da Luz"] = {
418181,
},
["Segredos do Culto Inominado"] = {
418182,
},
["Lâminas de Ônix Sanguíneo"] = {
418183,
},
["Torch Area Trigger"] = {
418186,
423240,
423241,
423242,
423243,
423244,
423245,
423254,
423255,
423272,
423421,
423443,
423449,
423453,
423966,
1215465,
},
["Vileza Frígida"] = {
418188,
},
["Expurgo Vil"] = {
418192,
418193,
418194,
419244,
423012,
},
["[DNT] Kill Credit: Apply Heat"] = {
418196,
},
["[DNT] Kill Credit: Stop Heat"] = {
418197,
},
["Minor Find Tutorial Excavating Only Area Trigger [DNT]"] = {
418198,
},
["Queimadura Infinita"] = {
418200,
},
["Bolha de Chuva"] = {
418201,
},
["Mergulhar no Sonho"] = {
418203,
},
["Summon Dream Creature 1 [DNT]"] = {
418205,
},
["Force Cast Summon [DNT]"] = {
418206,
429850,
429851,
},
["Summon Dream Creature 2 [DNT]"] = {
418207,
},
["Negação de Área"] = {
418218,
},
["Catcher 2 [DNT]"] = {
418219,
418221,
447434,
},
["[DNT] Green Channel"] = {
418223,
},
["Combat Ready [DNT]"] = {
418224,
},
["Retalhamento do Flagelo"] = {
418225,
},
["Talho Infeccioso"] = {
418226,
},
["Florada"] = {
418227,
423710,
423714,
423717,
426692,
429860,
},
["Proteção do Homem de Vime"] = {
418228,
418230,
},
["Enxame Encarniçado"] = {
418233,
418234,
},
["[DNT] Controller: Area Trigger 01"] = {
418239,
},
["[DNT] Controller: Area Trigger 02"] = {
418242,
},
["[DNT] Controller: Ping from Area Trigger 01"] = {
418248,
},
["Rain Bubble Jump [DNT]"] = {
418255,
},
["Cutelo Vil"] = {
418257,
},
["We're Walking! [DNT]"] = {
418260,
418349,
},
["Esperando Frondepinho"] = {
418270,
},
["Espeto Ceifador"] = {
418271,
418330,
418414,
418415,
419769,
419809,
419811,
419812,
},
["Superflorada"] = {
418272,
430459,
},
["Override Aura DNT"] = {
418273,
466756,
467107,
467116,
},
["Marcado para o Tormento"] = {
418274,
418290,
422334,
422776,
422783,
422784,
422786,
422793,
422794,
422795,
422803,
422954,
422961,
424136,
425669,
425705,
425708,
426088,
426104,
426107,
430672,
430673,
430674,
},
["Estilhaçar Trava Temporal"] = {
418276,
},
["Kill Credit: Time Lock DNT"] = {
418279,
},
["Ataque do Lorde Supremo"] = {
418280,
},
["[DNT] Create Skip"] = {
418281,
},
["[DNT] Campaign Skip Check"] = {
418282,
},
["Serpe Arbórea Auspiciosa"] = {
418286,
},
["Dowsing - Igira's Watch - Trader Scene [DNT]"] = {
418293,
},
["Step 03 Focus [DNT]"] = {
418299,
},
["Summon Geology Textbook [DNT]"] = {
418301,
},
["Maintain Summoned Geology Textbook [DNT]"] = {
418303,
},
["Igira's Watch Scene Complete [DNT]"] = {
418305,
},
["Relembrando Garrosh Grito Infernal"] = {
418306,
},
["Pode Pedir!"] = {
418317,
},
["A Escuridão e como Atirá-la"] = {
418319,
},
["Triunfo de Gjalerbron"] = {
418329,
},
["Poder do Rei"] = {
418333,
},
["Ruína de Ymiron"] = {
418335,
},
["Martelo Forjado pelo Tempo"] = {
418340,
},
["Menu Epic D"] = {
418341,
},
["Cancel: Dream [DNT]"] = {
418342,
},
["[DNT] Fade Back"] = {
418343,
},
["[DNT] Transition to Party"] = {
418344,
},
["Surto Onírico"] = {
418351,
},
["Menu Epic E"] = {
418352,
},
["Menu Rare D"] = {
418353,
},
["Menu Rare E"] = {
418354,
},
["Menu Common D"] = {
418355,
},
["Menu Common E"] = {
418356,
},
["Bambambã"] = {
418357,
418416,
},
["Manter a Pressão"] = {
418359,
418360,
418361,
},
["Flor Mágica"] = {
418397,
422945,
},
["Rain Bubble Spawn [DNT]"] = {
418398,
},
["Chamando Chuva"] = {
418399,
422616,
},
["Summon Rain [DNT]"] = {
418400,
},
["Cleanup D"] = {
418401,
432373,
},
["Dádiva das Terras do Fogo"] = {
418402,
418403,
423050,
423052,
},
["Cancel: Rain [DNT]"] = {
418404,
},
["Espalhar Bolhas"] = {
418405,
419086,
419130,
},
["[DNT] Override Bubble Button"] = {
418407,
},
["[DNT] Final conversation complete"] = {
418409,
418994,
},
["Conduíte Verdejante"] = {
418410,
418523,
418562,
418579,
},
["When Revenge Burns Green - Blocker Aura [DNT]"] = {
418413,
},
["Alvejar Luz"] = {
418419,
},
["[DNT]Calamitous Strike"] = {
418421,
},
["Entrega do Bilhete"] = {
418422,
419099,
},
["Evocar Diabrete Fortalecido"] = {
418425,
},
["Evocar Caçador Vil Potencializado"] = {
418426,
},
["Tutorial - Major Find JUST Excavation Area Trigger [DNT]"] = {
418429,
},
["Cleanup E"] = {
418432,
432374,
},
["Fazer Tabuleta"] = {
418446,
},
["Marreta de Corda"] = {
418448,
},
["Tempestavil Potencializada"] = {
418453,
418455,
1279575,
},
["Traição Pontiaguda"] = {
418454,
},
["Mordida Sombria Potencializada"] = {
418467,
},
["Uivo Interruptivo"] = {
418474,
},
["[DNT] Flame Dryad Aura"] = {
418475,
},
["Nutrir Sonho"] = {
418478,
418482,
418484,
},
["Soltar Pedaço"] = {
418479,
},
["Drenar Almas"] = {
418493,
418497,
418498,
},
["Chuvisco"] = {
418499,
},
["Fogo na Biblioteca"] = {
418502,
},
["Tutorial - Major Find - Clear All + Despawn [DNT]"] = {
418504,
},
["Assign Kill Credit to Player Target ONLY - Points 0 [DNT]"] = {
418512,
},
["Alvo do Rosto do Ídolo"] = {
418517,
465853,
},
["[DNT] Start Scene"] = {
418519,
1223954,
1233371,
1281513,
},
["Farpas Inflamadas"] = {
418520,
418522,
},
["Salto do Caos"] = {
418526,
418528,
418553,
1234538,
1234555,
1248206,
1248207,
},
["[DNT]Make Druids Attack Player"] = {
418529,
},
["[DNT] Summon Unborn - Own Dest"] = {
418530,
},
["Vísceras Esmagadoras"] = {
418531,
418532,
418533,
419134,
424344,
424456,
426976,
429346,
430477,
430479,
430482,
},
["Casca Explosiva"] = {
418534,
418535,
418536,
418537,
418538,
431579,
},
["Teleporte para a Vindicaar"] = {
418549,
419500,
423208,
},
["Tutorial - Major Find Area Trigger [DNT]"] = {
418551,
},
["Teleport to Krokuun [DNT]"] = {
418552,
419594,
},
["Tutorial - Excavation Started For Real Ping [DNT]"] = {
418556,
},
["19º Aniversário do WoW"] = {
418563,
},
["Sementes da Corrupção"] = {
418564,
418565,
418574,
418575,
418586,
},
["Barrel Ride [DNT]"] = {
418567,
419264,
422468,
1219006,
1219008,
1219710,
1219718,
},
["Meia Parte"] = {
418573,
418577,
},
["Imolação do Caos"] = {
418578,
418582,
},
["Quarta Parte"] = {
418580,
418581,
},
["Metamorfose - Cópia de Alex S"] = {
418583,
},
["Cutilada Arenosa"] = {
418588,
},
["Rédeas Quânticas"] = {
418593,
},
["[DNT] Gnolls Defeated"] = {
418594,
},
["Assign Kill Credit to Player and Group - Points 0 [DNT]"] = {
418596,
},
["Visgo do Tempo"] = {
418602,
418603,
},
["Fogos-fátuos Prestativos"] = {
418604,
418739,
418751,
418762,
422449,
427362,
427363,
427364,
430777,
},
["Illusory Scroll of Youth - gossip adds to player bag [DNT]"] = {
418606,
},
["Fim Ruinoso"] = {
418610,
419048,
419100,
419125,
422177,
429607,
429620,
},
["Summon Disturbed Earth [DNT]"] = {
418612,
},
["Maintain Disturbed Earth [DNT]"] = {
418613,
},
["Plantando Sementes"] = {
418615,
},
["Armadura Vil Potencializada"] = {
418616,
},
["Backup Vindicaar Teleport [DNT]"] = {
418618,
},
["Fora de Sincronia"] = {
418619,
},
["[DNT] Rotpaw Engaged Credit"] = {
418620,
},
["Devoção Fanática"] = {
418621,
},
["Rajada Mandibular"] = {
418622,
418623,
},
["Cleanup F"] = {
418626,
432375,
},
["Menu Epic F"] = {
418627,
},
["Menu Common F"] = {
418628,
},
["Menu Rare F"] = {
418629,
},
["Trovessalto do Surto Onírico"] = {
418630,
418631,
418633,
418638,
},
["Contribute A"] = {
418634,
418646,
418648,
},
["Cancelar Lançamento"] = {
418643,
},
["Enjoo da Fenda"] = {
418644,
1250953,
1252698,
1252699,
1252740,
1252908,
},
["Flor-da-ira do Surto Onírico"] = {
418652,
},
["Barreira de Espinheiro Renovada"] = {
418653,
},
["Espinheiras Calcinadas"] = {
418655,
},
["Pegas do Surto Onírico"] = {
418656,
},
["Espinheiras Calcinantes"] = {
418657,
},
["Contribute B"] = {
418660,
418661,
418662,
},
["Contribute C"] = {
418663,
418664,
418665,
},
["Contribute D"] = {
418666,
418669,
418672,
},
["Contribute E"] = {
418667,
418670,
418673,
},
["Contribute F"] = {
418668,
418671,
418674,
418675,
},
["Soulstone CD Clear [DNT]"] = {
418678,
},
["[DNT] Departed Camp Credit"] = {
418679,
},
["Além do Limite"] = {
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
},
["Acionar Bombardeiros Enânicos"] = {
418684,
419634,
419643,
},
["Ajudantes do Surto Onírico"] = {
418694,
418699,
},
["Andar em R'owch"] = {
418715,
},
["Tempo Pausado"] = {
418718,
},
["Unpause [DNT]"] = {
418721,
},
["Combat Phase - Enter [DNT]"] = {
418722,
432506,
1227660,
},
["Unpause Timer [DNT]"] = {
418723,
},
["Cleanup G"] = {
418724,
432376,
},
["Combat Phase - Cancel [DNT]"] = {
418725,
432507,
1227661,
},
["Pause Timer [DNT]"] = {
418726,
},
["Menu Common G"] = {
418727,
},
["Contribute G"] = {
418728,
418734,
418737,
},
["Menu Rare G"] = {
418729,
},
["Menu Epic G"] = {
418730,
},
["Arzaal Guardian [DNT]"] = {
418731,
418732,
426049,
},
["Raio Fragmentador"] = {
418733,
418735,
1281789,
},
["Lockout A"] = {
418741,
},
["Lockout B"] = {
418742,
},
["Lockout C"] = {
418743,
},
["Aprendizado do Surto Onírico"] = {
418744,
},
["Lockout D"] = {
418745,
},
["Lockout E"] = {
418746,
},
["Lockout F"] = {
418747,
},
["Lockout G"] = {
418748,
},
["Lockout H"] = {
418749,
},
["Lockout I"] = {
418750,
},
["Lockout J"] = {
418752,
},
["Acalanto Potente"] = {
418754,
418756,
418759,
424613,
424682,
424683,
},
["Bloqueador de Polimorfia"] = {
418760,
},
["Passos Verdes do Surto Onírico"] = {
418769,
418770,
418777,
418786,
419077,
},
["[DNT] Summon T0 - Aura"] = {
418771,
},
["Cleanup H"] = {
418780,
432377,
},
["Cleanup I"] = {
418781,
432378,
},
["Cleanup J"] = {
418782,
432380,
},
["Menu Rare H"] = {
418785,
},
["Contribute H"] = {
418788,
418800,
418801,
},
["Menu Common H"] = {
418789,
},
["Arremesso de Lâmina"] = {
418790,
418791,
418792,
},
["Acesa"] = {
418798,
},
["Menu Epic H"] = {
418799,
},
["Defensor da Verdadeira Linha Temporal"] = {
418806,
},
["Private Conversation and Send Event [DNT]"] = {
418809,
},
["Lobos Solitários do Surto Onírico"] = {
418810,
},
["[DNT] Play Whelp Racing Client Scene"] = {
418811,
},
["Autossuficiência"] = {
418813,
418814,
418834,
418838,
},
["Artefato Perdido no Tempo"] = {
418815,
418832,
418840,
418959,
419114,
419187,
419188,
419189,
419190,
},
["[DNT] Teleport Race 001 - Repeatable"] = {
418817,
},
["[DNT] Teleport Race 002 - Repeatable"] = {
418818,
},
["[DNT] Teleport Race 003 - Repeatable"] = {
418819,
},
["[DNT] Teleport Race 004 - Repeatable"] = {
418820,
},
["[DNT] Teleport Race 005 - Repeatable"] = {
418821,
},
["[DNT] Delay Race Quit Teleport"] = {
418823,
},
["[DNT] Spellvis for Destroyed Spear"] = {
418825,
},
["Usando Óculos de Sol do Pedgi"] = {
418826,
},
["Menu Rare I"] = {
418839,
},
["Caçadores da Matilha do Surto Onírico"] = {
418842,
},
["Grant Pedgi's Sunglasses [DNT]"] = {
418845,
},
["Morrião do Fomentador da Guerra"] = {
418848,
},
["Veste do Fomentador da Guerra"] = {
418849,
},
["Estripador do Fomentador da Guerra"] = {
418850,
},
["Bolsa de Equipamento de Placa do Fomentador da Guerra"] = {
418851,
},
["Bolsa de Equipamentos de Placa do Fomentador da Guerra"] = {
418852,
},
["Bolsa de Armadura de Placa do Fomentador da Guerra"] = {
418853,
},
["Pantalonas do Fomentador da Guerra"] = {
418854,
},
["Bolsa de Equipamento de Malha do Fomentador da Guerra"] = {
418855,
},
["Bolsa de Equipamentos de Malha do Fomentador da Guerra"] = {
418856,
},
["Bolsa de Armadura de Malha do Fomentador da Guerra"] = {
418858,
},
["Coxotes do Fomentador da Guerra"] = {
418859,
},
["Guarda-pernas do Fomentador da Guerra"] = {
418860,
},
["Perneiras do Fomentador de Guerra"] = {
418861,
},
["Bolsa de Traje de Couro do Fomentador da Guerra"] = {
418862,
},
["Bolsa de Equipamento de Couro do Fomentador da Guerra"] = {
418863,
},
["Bolsa de Equipamentos de Couro do Fomentador da Guerra"] = {
418864,
},
["Bolsa de Armadura de Couro do Fomentador da Guerra"] = {
418865,
},
["Barrete do Fomentador da Guerra"] = {
418866,
},
["Grande Elmo do Fomentador da Guerra"] = {
418867,
},
["Bolsa de Utensílios de Tecido do Fomentador da Guerra"] = {
418868,
},
["Bolsa de Equipamentos de Tecido do Fomentador da Guerra"] = {
418869,
},
["Bolsa de Armadura de Tecido do Fomentador da Guerra"] = {
418870,
},
["Malha de Anéis do Fomentador da Guerra"] = {
418871,
},
["Casquete do Fomentador da Guerra"] = {
418872,
},
["Menu Epic I"] = {
418873,
},
["Peitoral do Fomentador da Guerra"] = {
418874,
},
["Tabardo do Flagelo Vitorioso"] = {
418875,
},
["Pacificador de Valhalas"] = {
418876,
},
["Furapeito de Valhalas"] = {
418877,
},
["Tabardo Utópico"] = {
418878,
},
["Lápide Erguida"] = {
418879,
},
["Braço do Horror Desconhecido"] = {
418880,
},
["Ampulheta Titânica"] = {
418881,
},
["Espadim do Vigia Titânico"] = {
418882,
},
["Coleira do Cão Sulfuroso"] = {
418883,
},
["Escudo do Subjugante"] = {
418884,
},
["Sistema de Trava com Ligas de Aço"] = {
418885,
},
["Parasita Serrilhado"] = {
418886,
},
["Rédeas do Subjugador do Flagelo"] = {
418887,
},
["Rédeas do Grifo Preto Voraz"] = {
418888,
},
["Báculo Tocado pela Peste"] = {
418889,
},
["Brafoneiras do Senhor do Fogo"] = {
418891,
421695,
421697,
421698,
421699,
421706,
421707,
421708,
421710,
421711,
421712,
421714,
421715,
421716,
421717,
421718,
421719,
421720,
421721,
421722,
421723,
421724,
421725,
421726,
421728,
421729,
421731,
421732,
421733,
421734,
421736,
421737,
421738,
421739,
},
["Fragmento Paracausal da Shalamayne"] = {
418895,
},
["Canhão Portátil Sobrecarregado"] = {
418900,
},
["Mecalâmina Movida a Ordem"] = {
418901,
},
["Balista Nortenha"] = {
418903,
},
["Fatiador do Chauvinista"] = {
418906,
},
["Veste do Chauvinista"] = {
418907,
},
["Bolsa de Utensílios de Placa do Chauvinista"] = {
418908,
},
["Bolsa de Equipamentos de Placa do Chauvinista"] = {
418909,
},
["Bolsa de Armadura de Placa do Chauvinista"] = {
418910,
},
["Pantalonas do Chauvinista"] = {
418911,
},
["Bolsa de Traje de Malha do Chauvinista"] = {
418912,
},
["Bolsa de Utensílios de Malha do Chauvinista"] = {
418913,
},
["Bolsa de Equipamentos de Malha do Chauvinista"] = {
418914,
},
["Bolsa de Armadura de Malha do Chauvinista"] = {
418915,
},
["Coxotes do Chauvinista"] = {
418916,
},
["Guarda-pernas do Chauvinista"] = {
418917,
},
["Perneiras do Chauvinista"] = {
418918,
},
["Bolsa de Utensílios de Couro do Chauvinista"] = {
418919,
},
["Bolsa de Equipamentos de Couro do Chauvinista"] = {
418920,
},
["Bolsa de Armadura de Couro do Chauvinista"] = {
418921,
},
["Capuz do Chauvinista"] = {
418922,
},
["Barrete do Chauvinista"] = {
418923,
},
["Grande Elmo do Chauvinista"] = {
418924,
},
["Corselete do Chauvinista"] = {
418925,
},
["Bolsa de Utensílios de Tecido do Chauvinista"] = {
418926,
},
["Bolsa de Equipamentos de Tecido do Chauvinista"] = {
418927,
},
["Bolsa de Armadura de Tecido do Chauvinista"] = {
418928,
},
["Casquete do Chauvinista"] = {
418929,
},
["Peitoral do Chauvinista"] = {
418930,
},
["Seu Olhar Concentrado"] = {
418932,
},
["Bastão de Inferna"] = {
418933,
},
["Trompa do Lobo de Guerra Branco"] = {
418934,
},
["Martelete Herético"] = {
418935,
},
["Corta-corações"] = {
418936,
},
["Mão da Ordem"] = {
418937,
},
["Invernáculo"] = {
418940,
},
["Divisor Vilinfesto"] = {
418942,
},
["Arma de Haste Vilinfusa"] = {
418943,
},
["Indumentária: Armadura Cerimonial de Valhalas"] = {
418944,
},
["Indumentária: Vestes do Vivificador"] = {
418945,
},
["Indumentária: Cota da Disciplina"] = {
418946,
},
["Indumentária: Farpela Decorosa"] = {
418947,
},
["Regulador de Projeção de Energia"] = {
418948,
},
["Faca de Força Energética"] = {
418949,
},
["Esmaga-ossos Demoníaco"] = {
418951,
},
["Ferramenta de Aposentar Defeitos"] = {
418952,
421659,
},
["Lâmina Amaldiçoada do Flagelo"] = {
418953,
},
["Garras Devoradoras"] = {
418954,
},
["Grão-malho Marcado"] = {
418956,
},
["Machadão Zefirosso"] = {
418957,
},
["Grande Arco Pestilento"] = {
418958,
},
["Evocar Sementinos Nóxios"] = {
418960,
},
["Menu Common I"] = {
418963,
},
["Time-Soaked Aura [DNT]"] = {
418964,
},
["Soltar Artefato Perdido no Tempo"] = {
418965,
},
["Mentalidade de Grupo"] = {
418966,
418970,
},
["[DNT]Cancel All Whelp Daycare Fetch Finale Convos"] = {
418968,
},
["[DNT] Kill Credit - Delay"] = {
418971,
},
["Menu Rare J"] = {
418979,
},
["Menu Epic J"] = {
418982,
},
["Quest - Downbeat Data - Abandon or Complete [DNT]"] = {
418983,
},
["Menu Common J"] = {
418984,
},
["Perseguição Veloz"] = {
418986,
},
["Ping Owlbear Cub [DNT]"] = {
418987,
},
["Transform into Adult Owlbear [DNT]"] = {
418989,
},
["Maldição dos Homens de Vime"] = {
418990,
},
["[DNT] Q03 - Dummy Aura"] = {
418998,
},
["Escudo de Areia"] = {
418999,
},
["Galhardete do Corredor de Bronze"] = {
419002,
},
["Amuleto Adornado do Combatente Verdejante"] = {
419004,
},
["Sinete Adornado do Combatente Verdejante"] = {
419005,
},
["Máscara Resiliente do Combatente Verdejante"] = {
419006,
},
["Peito d'Armas Resiliente do Combatente Verdejante"] = {
419007,
},
["Calçotes Resilientes do Combatente Verdejante"] = {
419008,
},
["Ombreiras Resilientes do Combatente Verdejante"] = {
419009,
},
["Luvas Resilientes do Combatente Verdejante"] = {
419010,
},
["Botas Resilientes do Combatente Verdejante"] = {
419011,
},
["Munhecas Resilientes do Combatente Verdejante"] = {
419012,
},
["Cinto Resiliente do Combatente Verdejante"] = {
419013,
},
["Capucho Adamantino do Combatente Verdejante"] = {
419014,
},
["Malha de Anéis Adamantina do Combatente Verdejante"] = {
419015,
},
["Perneiras Adamantinas do Combatente Verdejante"] = {
419016,
},
["Palas Adamantinas do Combatente Verdejante"] = {
419017,
},
["Manoplas Adamantinas do Combatente Verdejante"] = {
419018,
},
["Botinas Adamantinas do Combatente Verdejante"] = {
419019,
},
["Manilhas Adamantinas do Combatente Verdejante"] = {
419020,
},
["Cinturão Adamantino do Combatente Verdejante"] = {
419021,
},
["Manto de Selvatrama do Combatente Verdejante"] = {
419022,
},
["Túnica de Selvatrama do Combatente Verdejante"] = {
419023,
},
["Botinas de Selvatrama do Combatente Verdejante"] = {
419024,
},
["Luvas de Selvatrama do Combatente Verdejante"] = {
419025,
},
["Capuz de Selvatrama do Combatente Verdejante"] = {
419026,
},
["Perneiras de Selvatrama do Combatente Verdejante"] = {
419027,
},
["Ombreiras de Selvatrama do Combatente Verdejante"] = {
419028,
},
["Faixa de Selvatrama do Combatente Verdejante"] = {
419029,
},
["Embraces de Selvatrama do Combatente Verdejante"] = {
419030,
},
["Guarda-braços de Dracônio do Combatente Verdejante"] = {
419031,
},
["Peitoral de Dracônio do Combatente Verdejante"] = {
419032,
},
["Manoplas de Dracônio do Combatente Verdejante"] = {
419033,
},
["Grevas de Dracônio do Combatente Verdejante"] = {
419034,
},
["Elmo de Dracônio do Combatente Verdejante"] = {
419035,
},
["Brafoneiras de Dracônio do Combatente Verdejante"] = {
419036,
},
["Escarpes de Dracônio do Combatente Verdejante"] = {
419037,
},
["Cinta de Dracônio do Combatente Verdejante"] = {
419038,
},
["Medalhão do Combatente Verdejante"] = {
419039,
},
["Insígnia de Diligência do Combatente Verdejante"] = {
419040,
},
["Emblema do Combatente Verdejante"] = {
419041,
},
["Óculos de Tecido do Combatente Verdejante"] = {
419042,
},
["Óculos de Couro do Combatente Verdejante"] = {
419043,
},
["Óculos de Malha do Combatente Verdejante"] = {
419044,
},
["Óculos de Placa do Combatente Verdejante"] = {
419045,
},
["Fel Magic [DNT]"] = {
419049,
},
["Veneno Fundido"] = {
419054,
419056,
427052,
},
["Ping de Oman do Lorde Nihilus"] = {
419055,
},
["Fel Empowered [DNT]"] = {
419064,
},
["[DNT] To Headquarters"] = {
419065,
},
["Fel Channel Large [DNT]"] = {
419067,
},
["Cosmetic - Spit Water"] = {
419074,
},
["Decreto do Nomeado Supremo"] = {
419075,
},
["Defensores do Surto Onírico"] = {
419079,
419081,
419092,
419147,
419148,
419149,
419151,
},
["[DNT] - Area Trigger Spell"] = {
419083,
1219597,
1219720,
},
["Cancelar Pose"] = {
419085,
},
["Consumição Temporal"] = {
419087,
},
["[DNT] Grow Missile"] = {
419088,
},
["[DNT] Grow Aura"] = {
419090,
},
["Boss Cosmetic [DNT]"] = {
419093,
},
["Crystal Visual [DNT]"] = {
419096,
419366,
443807,
},
["Vencedor - Pose C"] = {
419098,
},
["Winner - Pose 1h"] = {
419101,
},
["[DNT] Kill Credit: Lord Hel'nurath Slain"] = {
419108,
},
["Crescendo Seráfico"] = {
419110,
},
["[DNT] RTC: Cinematic Canceled or Completed"] = {
419111,
},
["[DNT] Kill Credit: Lysander Protected"] = {
419112,
},
["Aprisionamento Silenciador"] = {
419116,
},
["Play Scene TBB [DNT]"] = {
419120,
},
["Queda da Chama"] = {
419123,
440473,
},
["Portador da Chama"] = {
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
["Brew Barrel Cosmetic [DNT]"] = {
419131,
},
["Travamento Temporal"] = {
419132,
},
["Rolling Barrel Cosmetic [DNT]"] = {
419133,
},
["Percurso Temporal em Contração"] = {
419136,
},
["[DNT] Kill Credit: Portal Closed"] = {
419137,
},
["[DNT] Exit Boss Instance Aura"] = {
419138,
},
["Glorious Vanguard - Sound Only"] = {
419139,
},
["Cancel Hammer [DNT]"] = {
419141,
},
["[DNT] Generic Sound Squisher - NPC Combat Reducer"] = {
419143,
},
["Charge Visual [DNT]"] = {
419145,
},
["10.1.5 Secrets - Idol Secret 1 - Complete Spell"] = {
419146,
},
["Palavra de Poder: Mrglflurg"] = {
419150,
},
["Area Trigger Circle Visual [DNT]"] = {
419152,
},
["Fanatismo Vil"] = {
419153,
},
["Trigger RTC [DNT]"] = {
419154,
419455,
431174,
432339,
1226884,
1227758,
1227940,
1227947,
1236509,
1255628,
},
["[DNT] Kill Credit: Moonwell Visited"] = {
419156,
},
["Brado Repreensivo"] = {
419157,
},
["Colisão Planetária"] = {
419158,
419507,
419508,
},
["[DNT] Teleport: To Moonwell"] = {
419159,
},
["Criar Centelha dos Sonhos"] = {
419168,
429179,
},
["Veneno Agonizante"] = {
419169,
419173,
},
["Ember Visual [DNT]"] = {
419170,
},
["[DNT] Quantum Teleport: Location 002"] = {
419171,
},
["[DNT] Quantum Teleport: Location 003"] = {
419172,
},
["Talho Caótico"] = {
419174,
},
["Spawn Visual [DNT]"] = {
419175,
464206,
464302,
473217,
474074,
1232171,
1244053,
1251518,
},
["Despawn Visual [DNT]"] = {
419176,
},
["[DNT] Quantum Teleport: Location 001"] = {
419177,
},
["Sedas do Culto Inominado"] = {
419178,
},
["Inspiração de Coragem"] = {
419179,
},
["[DNT] Quantum Teleport: Location 004"] = {
419180,
},
["[DNT] Summon T2 - Aura"] = {
419192,
},
["Play Scene TTT [DNT]"] = {
419193,
},
["Fogo-fátuo do Surto Onírico"] = {
419195,
},
["Mostre-me"] = {
419197,
},
["Andar do Fogo-fátuo"] = {
419198,
419222,
},
["Play Scene TPT [DNT]"] = {
419200,
},
["(DNT) Cancel Red Dragon Egg Carrying Aura (MA)"] = {
419208,
},
["Sopro Profanante"] = {
419210,
419211,
455931,
455932,
1217646,
1217648,
},
["[DNT] Fel Corrupted Champion Name"] = {
419213,
},
["Desbloqueia a Creche Draquinho Feliz"] = {
419215,
},
["[DNT] Fel Corrupted You"] = {
419218,
},
["Destruindo Pedra da Alma"] = {
419219,
419642,
419653,
419656,
419905,
420287,
420322,
420323,
},
["Uniforme de Ônix Sanguíneo"] = {
419220,
},
["Send Start Event [DNT]"] = {
419224,
},
["[DNT] No Laughing Matter Guardian - Suzannah"] = {
419225,
419226,
},
["Send Complete Event [DNT]"] = {
419227,
},
["Despausar!"] = {
419228,
419319,
},
["[DNT] EAB Spot Unpause"] = {
419233,
419318,
},
["Modo de Análise"] = {
419234,
423560,
},
["Exuberância do Surto Onírico"] = {
419236,
},
["Throw Forge Ember [DNT]"] = {
419238,
},
["Ventos Oníricos"] = {
419239,
},
["Surra Vil"] = {
419241,
},
["Arquivo Azerothiano"] = {
419242,
},
["Ironus Reforges [DNT]"] = {
419243,
},
["Fish Guardian [DNT]"] = {
419245,
},
["Carpa Corajosa"] = {
419246,
},
["Arcana do Alto Erudito"] = {
419249,
},
["Sword Visual [DNT]"] = {
419250,
},
["Holding Tongs [DNT]"] = {
419251,
},
["Bolha de Bravura"] = {
419253,
419272,
419947,
419948,
419950,
419951,
420589,
},
["Proteção de Ysera"] = {
419256,
},
["Hold Up Sword [DNT]"] = {
419257,
},
["Ysera's Ward - effect on invis bunny in temple [DNT]"] = {
419258,
},
["Ysera's Ward - effect on invis bunny in temple - FLOAT [DNT]"] = {
419260,
},
["Rasgo do Chefe Guerreiro"] = {
419261,
419262,
},
["Nova Horripilante"] = {
419263,
},
["Luz do Leão"] = {
419267,
419268,
},
["Rewinding Time [DNT]"] = {
419269,
},
["[DNT] Screen Effect: Blackout"] = {
419270,
},
["Cronostase"] = {
419271,
},
["Imolação Solar"] = {
419274,
},
["Time Charge [DNT]"] = {
419276,
},
["[DNT] Ping!: Fight Me"] = {
419283,
},
["[DNT] Ping!: Ignore Me"] = {
419284,
},
["[DNT] Area Trigger: Fight Arko'narin"] = {
419285,
},
["Missile Trail [DNT]"] = {
419286,
},
["[DNT] Suzannah Confronts Cultist"] = {
419291,
},
["Plant Seeds [DNT]"] = {
419293,
},
["Broca de Fogo Ativa"] = {
419295,
419296,
},
["Penitência Suprema"] = {
419305,
421256,
421354,
421434,
421453,
421543,
421544,
421602,
432154,
},
["[DNT] Marking: Timeline Warning"] = {
419310,
},
["[DNT] Remove 1 stack"] = {
419311,
},
["[DNT] Marking: Change Display"] = {
419312,
},
["10.1.5 Secrets - Thinking Cap Tutorial - Complete Spell"] = {
419320,
},
["10.1.5 Secrets - Thinking Cap Secret 1 - Complete Spell"] = {
419321,
},
["10.1.5 Secrets - Torch Tutorial - Complete Spell"] = {
419322,
},
["10.1.5 Secrets - Torch Secret 1 - Complete Spell"] = {
419323,
},
["10.1.5 Secrets - Idol Tutorial - Complete Spell"] = {
419324,
},
["Dar Lista"] = {
419325,
},
["Cisma Infinito"] = {
419327,
419328,
},
["Emanação Ardente"] = {
419329,
},
["Baluarte da Desordem"] = {
419337,
419338,
},
["Cisma Resplandecente"] = {
419339,
},
["Uivo Sangrento, o Poder do Chefe Guerreiro"] = {
419341,
},
["Possante Fantasmagórica da Eva"] = {
419345,
},
["Pronta"] = {
419346,
419347,
419348,
419349,
},
["Exalação Bronze"] = {
419351,
},
["Name Override [DNT]"] = {
419353,
429841,
1223559,
1260578,
1263646,
1263650,
1297864,
1297868,
1299259,
1299260,
1299261,
1299262,
},
["Pedravil Quebradiça"] = {
419355,
},
["Estilhaçamento Infernal"] = {
419356,
419509,
},
["Treant Spawn Spell [DNT]"] = {
419359,
},
["[DNT]Ping Buri to Walk Away"] = {
419361,
},
["Teleport Out [DNT]"] = {
419365,
443334,
},
["Patuá do Zela-sonhos"] = {
419368,
420740,
420750,
420751,
420754,
},
["[DNT]Make Portal Give Credit"] = {
419369,
},
["Alvo de Dragonaria"] = {
419371,
1235384,
},
["Ping Treant [DNT]"] = {
419372,
},
["[DNT] Ping!: Gotcha Back"] = {
419375,
},
["Substituição dos Óculos"] = {
419376,
},
["[DNT]Vyranoth Appear FX"] = {
419377,
},
["Ping Gardener [DNT]"] = {
419382,
},
["[DNT] Player: Portal to Stormwind"] = {
419384,
},
["Supremacia Aérea"] = {
419385,
},
["[DNT] Aerial Supremacy Credit"] = {
419387,
},
["[DNT] Sky Battle Time"] = {
419389,
432310,
},
["Calcinador Infernal"] = {
419390,
},
["Arcane Explosion Visual"] = {
419391,
455438,
1244362,
},
["Green Dragon Breath at Treant [DNT]"] = {
419392,
},
["Cast Grow at Treant [DNT]"] = {
419395,
},
["Hide K"] = {
419397,
},
["Hide L"] = {
419398,
},
["Hide M"] = {
419399,
},
["Hide N"] = {
419400,
},
["Hide O"] = {
419401,
},
["Hide P"] = {
419402,
},
["Hide Q"] = {
419403,
},
["Hide R"] = {
419404,
},
["Hide S"] = {
419406,
},
["Hide T"] = {
419407,
},
["Hide K Cancel"] = {
419408,
},
["O Calor da Batalha"] = {
419413,
419471,
},
["Place Crystal [DNT]"] = {
419414,
},
["Cast on Ember [DNT]"] = {
419415,
},
["[DNT]Kill Credit Vyranoth Appear"] = {
419418,
},
["Domínio Infinito"] = {
419421,
419423,
},
["Plant Seeds - Firehawk Intercept [DNT]"] = {
419426,
},
["Retaliação Flamejante"] = {
419429,
419437,
420337,
420420,
},
["[DNT]Lethka Leaves"] = {
419431,
},
["Fonte de Magma"] = {
419435,
419436,
419441,
419442,
419906,
420010,
420015,
},
["[DNT]Buri Flies Away to RTC"] = {
419438,
},
["Move Crystal [DNT]"] = {
419443,
},
["Radiância de Bronze"] = {
419447,
},
["Radiância Infinita"] = {
419448,
421057,
},
["Tosta da Tocha"] = {
419452,
},
["Confrontar Odyn"] = {
419454,
419887,
},
["Trigger Spell and Cancel Auras, conditioned [DNT]"] = {
419456,
424358,
},
["Mortificação da Carne"] = {
419457,
419462,
419465,
419468,
419469,
419470,
419472,
428596,
},
["Coalescência do Surto Onírico"] = {
419459,
430264,
},
["Option 1 [DNT]"] = {
419463,
},
["Option 2 [DNT]"] = {
419464,
},
["Option 3 [DNT]"] = {
419466,
},
["Fyrn"] = {
419467,
},
["Retaliação Demoníaca"] = {
419473,
},
["Ping Fyrakk [DNT]"] = {
419474,
},
["Bacinete Quântico de Placa"] = {
419476,
},
["Bacinete Quântico de Malha"] = {
419477,
},
["Bacinete Quântico de Couro"] = {
419478,
},
["Bacinete Quântico de Tecido"] = {
419479,
},
["Omoplatas Quânticas de Placa"] = {
419480,
},
["Omoplatas Quânticas de Malha"] = {
419481,
},
["Omoplatas Quânticas de Couro"] = {
419482,
},
["Omoplatas Quânticas de Tecido"] = {
419483,
},
["Dragon Breath at Gardener [DNT]"] = {
419484,
},
["Baluarte da Natureza"] = {
419485,
420906,
420926,
420953,
432326,
},
["Luvas Quânticas de Placa"] = {
419486,
},
["Luvas Quânticas de Malha"] = {
419487,
},
["Luvas Quânticas de Couro"] = {
419488,
},
["Luvas Quânticas de Tecido"] = {
419489,
},
["Peito d'Armas Quântico de Placa"] = {
419490,
},
["Peito d'Armas Quântico de Malha"] = {
419491,
},
["Peito d'Armas Quântico de Couro"] = {
419492,
},
["Peito d'Armas Quântico de Tecido"] = {
419493,
},
["Perneiras Quânticas de Placa"] = {
419494,
},
["[DNT] Play Scene 02"] = {
419495,
},
["Perneiras Quânticas de Malha"] = {
419496,
},
["[DNT] Play Scene 03"] = {
419497,
},
["Perneiras Quânticas de Couro"] = {
419498,
},
["Perneiras Quânticas de Tecido"] = {
419499,
},
["Ping Gardener - Firehawk Version [DNT]"] = {
419501,
},
["Calcinação Infernal"] = {
419510,
},
["Vínculo Temporal"] = {
419511,
419512,
},
["Erupção Cronal"] = {
419516,
419517,
},
["Introdução de SL"] = {
419518,
},
["Introdução de DF"] = {
419519,
},
["[DNT] Done"] = {
419522,
444463,
444992,
457884,
},
["Tempo Solto"] = {
419523,
419524,
419526,
419527,
},
["Emaranhado Purificador"] = {
419528,
419537,
419538,
419559,
419561,
},
["Manto Espinhoso do Surto Onírico"] = {
419530,
419535,
419563,
},
["[DNT]Vyranoth Breadcrumb Exit"] = {
419531,
},
["Sabor do Infinichá"] = {
419536,
},
["[DNT]Ping Vyranoth to Appear"] = {
419541,
},
["Consume Infinitea [DNT]"] = {
419543,
},
["[DNT]Trash the Camp Kill Credit Spell Game Object"] = {
419545,
},
["Concha Incandescente"] = {
419546,
},
["Metronógrafo de Melly+++"] = {
419549,
},
["Create Melly's Metronographer+++ item [DNT]"] = {
419551,
},
["[DNT]Boss Battle Ping Vyranoth Leave"] = {
419553,
},
["[DNT]Flame Prison Kill Credit"] = {
419556,
},
["Remove Melly's Metronographer+++ item [DNT]"] = {
419557,
},
["Gatinhos!"] = {
419560,
419562,
},
["Smithing Aura [DNT]"] = {
419564,
1214770,
},
["Gnorme Grrloc"] = {
419567,
},
["Adição de Anúncio"] = {
419568,
419592,
427149,
},
["Bartender Blob visual aura [DNT]"] = {
419570,
},
["Cantil"] = {
419583,
419662,
419698,
419699,
419819,
419830,
},
["[DNT] Research Familiar - Missile Test"] = {
419585,
},
["Conversation Trigger"] = {
419593,
},
["Soldado de Magma"] = {
419595,
},
["[DNT] Summon Whelp"] = {
419597,
419605,
419613,
419620,
419622,
},
["[DNT] Maintain Summon Whelp"] = {
419598,
419606,
419614,
419621,
419623,
},
["Animação Ociosa"] = {
419599,
},
["Evocar Vulcão"] = {
419601,
},
["Manoplas do Berserker"] = {
419607,
},
["[DNT] Generic: Blocker Aura"] = {
419608,
1226264,
},
["[DNT] Generic: Blocker Aura Cancel"] = {
419610,
},
["Transform into Cub Owlbear [DNT]"] = {
419612,
},
["[DNT]Friendly Check for Betrayal"] = {
419619,
},
["Escudo da Chama Sombria"] = {
419626,
},
["[DNT] Show Energy UI"] = {
419628,
},
["Foco do Explodista"] = {
419633,
419640,
},
["[DNT] Fire + Smoke Ground Pattern - Cosmetic Channel"] = {
419635,
},
["[DNT] Soulstone One Cooldown"] = {
419641,
},
["[DNT]Ping Suzska Return to Buri"] = {
419644,
},
["[DNT]Remove Peace Phase Aura"] = {
419645,
},
["Canal do Raio Caótico"] = {
419646,
},
["Kill Credit - Small [DNT]"] = {
419650,
433414,
},
["Kill Credit - Big [DNT]"] = {
419651,
},
["Monastério Escarlate de Outrora"] = {
419654,
},
["[DNT] Soulstone Three  Cooldown"] = {
419655,
},
["A Chave Escarlate"] = {
419657,
},
["Tempestade de Centelhas"] = {
419663,
419665,
419668,
419669,
419709,
},
["Luz Expurgante"] = {
419672,
419695,
},
["Acionando o 90"] = {
419674,
419701,
419706,
419707,
419708,
419842,
419861,
420180,
},
["[DNT] Inside Light"] = {
419676,
},
["Manequins Maravilhosos"] = {
419682,
419683,
},
["Nutrição das Chamas"] = {
419684,
419688,
419693,
},
["Bomba de Onda de Choque"] = {
419686,
419689,
419690,
419692,
419694,
1256550,
1256551,
1256552,
1256554,
},
["Attune Teleporter [DNT]"] = {
419687,
},
["[DNT] Gear Checker"] = {
419691,
},
["Equipamento"] = {
419696,
419717,
},
["Cabeça"] = {
419700,
419711,
419735,
419756,
420019,
420041,
420043,
420045,
},
["Transformação de Vyanoth"] = {
419703,
419705,
},
["Transformação de Vyranoth"] = {
419712,
419713,
},
["Evocar Blongobomba"] = {
419714,
419721,
},
["Terreno Elevado"] = {
419715,
465420,
1256574,
},
["Indumentária: Traje Adicional do Campeão Renegado"] = {
419716,
},
["Scene Cleanup [DNT]"] = {
419718,
},
["Unpause and Cleanup [DNT]"] = {
419719,
},
["Cronoporte para o Baluarte da Noite"] = {
419720,
},
["Anéis de Fumaça"] = {
419723,
},
["Sair do Cenário do Baluarte da Noite"] = {
419725,
},
["BlongoBUM!"] = {
419726,
},
["Default Stance"] = {
419729,
},
["Penosidade Máxima"] = {
419730,
1257208,
1257777,
},
["Finalizar Cenário do Baluarte da Noite"] = {
419733,
},
["Elo Impávido"] = {
419734,
},
["Solzinho"] = {
419736,
1256746,
},
["Amuleto San'layn"] = {
419738,
},
["Selo de Teurgo"] = {
419739,
},
["Evocar Elementais de Vapor"] = {
419740,
},
["Banana Mítica"] = {
419741,
419831,
},
["Nuvem Vaporosa"] = {
419742,
419746,
419749,
419753,
419804,
419805,
419821,
},
["[DNT] Cosmetic Visuals"] = {
419745,
1257186,
},
["Apertar o Passo"] = {
419748,
},
["Anomalia Dimensional"] = {
419751,
419993,
419994,
419998,
419999,
420192,
},
["Munição Harmonizada"] = {
419755,
},
["Enviar Ping a Nuo"] = {
419757,
},
["Ombros"] = {
419762,
419764,
419766,
419767,
420063,
420064,
420065,
420066,
},
["Barreira de Cascas"] = {
419763,
},
["[DNT] Soulstone Focus Cosmetic"] = {
419765,
},
["Tentacosquinhas"] = {
419768,
419772,
419777,
1257187,
1257188,
1257189,
1257215,
1257232,
},
["Asinha Gélida"] = {
419773,
},
["[DNT] Slime Glob Looted Event"] = {
419776,
},
["Torso"] = {
419778,
419781,
419783,
419784,
420068,
420069,
420070,
420071,
},
["[DNT] Buff 1 - Add 10"] = {
419779,
},
["[DNT] Buff 1 - Add 50"] = {
419780,
},
["[DNT] Buff 1 - Add 100"] = {
419782,
},
["[DNT] Kill Cultist Cosmetic"] = {
419785,
},
["Projéteis Vermelhos"] = {
419787,
419788,
},
["Redemoinho de Força Tempestuosa"] = {
419789,
419791,
},
["[DNT]Big Banana Missile"] = {
419799,
419801,
419814,
},
["Mark Elemental with Frost [DNT]"] = {
419802,
},
["Aquela Conferida!"] = {
419806,
420177,
},
["Catastrofashion"] = {
419807,
},
["[DNT]Big Banana Missile Target Stalker"] = {
419808,
},
["[DNT] On Looted Send Event"] = {
419813,
419816,
},
["Indumentária: Paramentos do Acólito Infinito"] = {
419820,
421485,
421486,
421487,
},
["Fogueira Avivada"] = {
419822,
},
["Ping Vyranoth [DNT]"] = {
419825,
},
["Vyranoth Breath at Elemental [DNT]"] = {
419827,
},
["Vyranoth Ping Elemental [DNT]"] = {
419828,
},
["Chama Ruinosa"] = {
419836,
},
["[DNT] Give 1 Stack"] = {
419837,
},
["[DNT] Give 15 Stacks"] = {
419838,
},
["Espanca!"] = {
419840,
419841,
},
["Projéteis Negros"] = {
419843,
419845,
},
["Golpe Pétreo"] = {
419846,
},
["Projéteis Bronze"] = {
419848,
419850,
},
["Tiro Infuso: Básico"] = {
419853,
},
["[DNT] Moon Pool"] = {
419854,
},
["Bebericar Bebida"] = {
419855,
},
["Bomba de Teleporte"] = {
419856,
419857,
419862,
419864,
},
["Tiro Infuso: Vermelho"] = {
419858,
},
["Tiro Infuso: Negro"] = {
419859,
},
["Conserto da Pá"] = {
419860,
},
["Tremor Sísmico"] = {
419868,
419873,
419888,
419897,
},
["Consertar Pá"] = {
419869,
},
["Arremetida Relâmpago"] = {
419870,
419871,
461590,
},
["Extinguindo Chamas"] = {
419872,
420360,
},
["Pá Plantada"] = {
419874,
419881,
},
["Aura Ecoante Bronze"] = {
419878,
},
["Tiro Infuso"] = {
419883,
},
["[DNT] Smoldering Bulb Visual"] = {
419884,
},
["Bomba Derretedora"] = {
419885,
419901,
419912,
419913,
419917,
},
["[DNT] Extingiushed Bulb Visual"] = {
419886,
},
["Cascas de Banana"] = {
419893,
419896,
419898,
},
["Casca de Banana"] = {
419899,
},
["[DNT] Update Interactions - Bulb"] = {
419904,
},
["Jogador em Retorno"] = {
419907,
},
["Girar!"] = {
419908,
419927,
},
["[DNT] Summon Rocks"] = {
419909,
419910,
419915,
},
["Carregando Fragmento de Pedregulho"] = {
419914,
},
["Jogador Retornando (Breve)"] = {
419916,
},
["Arremessar Fragmento de Pedregulho"] = {
419918,
},
["Potencialização do Surto Onírico"] = {
419919,
419921,
},
["A Tempestade"] = {
419920,
419923,
419924,
1256648,
1256649,
1256650,
},
["[DNT] Destroy Soulstone"] = {
419922,
},
["Interromper Ação"] = {
419925,
},
["[DNT] Hide World Effect"] = {
420384,
},
["[DNT] Time Rift Body Catcher Perimeter Area Trigger Visual"] = {
419932,
},
["[DNT] Chronoforged Hammer Ironus"] = {
419933,
},
["Para Baluarte de Tyr"] = {
419937,
},
["[DNT] Despawn Boulders"] = {
419939,
},
["Quac!"] = {
419940,
420409,
424323,
1257209,
},
["Talho Alado"] = {
419952,
},
["Folheando Tomo"] = {
419955,
},
["Vínculo Mental"] = {
419956,
},
["Organização dos Livros"] = {
419958,
419961,
419963,
419968,
},
["Canhão Hídrico"] = {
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
["Tiro Infuso: Bronze"] = {
419966,
},
["Colocando Tomo"] = {
419967,
},
["Trik Trak Boom"] = {
419977,
},
["Carga de Suprimentos"] = {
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
["Gosmidade"] = {
420001,
},
["Saqueadora Proscrita"] = {
420008,
1256544,
},
["Centelhas Corruptoras"] = {
420009,
420136,
},
["Kill Credit for Optional Item Use [DNT] - UNUSED"] = {
420014,
},
["Moringa do Glubi"] = {
420017,
420018,
1256656,
1256657,
},
["[DNT] Time Rifts Complete Cooldown Aura"] = {
420021,
},
["Quadrifoguete"] = {
420022,
420023,
420024,
420025,
1256651,
1256652,
1256653,
1256654,
},
["Eu Tenho um Balde"] = {
420026,
},
["[DNT] Begin Scenario"] = {
420031,
},
["Espancada da Banana"] = {
420033,
},
["Devorar os Mais Jovens"] = {
420035,
420060,
},
["Equipar Fyr'alath"] = {
420036,
},
["Retalhador Silvestre"] = {
420038,
},
["Fúria do Quacken"] = {
420039,
420093,
420109,
420112,
1257207,
1257212,
1257334,
1257335,
},
["Fragrâncias dos Esporos"] = {
420046,
},
["Encher o Balde"] = {
420048,
},
["Bálsamo Cenariano"] = {
420050,
},
["Evisceração"] = {
420051,
},
["Remover Imagens"] = {
420053,
},
["Tiro Ecoante"] = {
420055,
},
["Sanidade em Decadência"] = {
420059,
},
["Checkpoint 1 Aura [DNT]"] = {
420076,
},
["Medalha de Dominação"] = {
420078,
432160,
455075,
471864,
471865,
1263647,
1317434,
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
["Botão Cintilante"] = {
420085,
},
["Gelamundo Lazúli"] = {
420097,
},
["Encontro com o Eu Perdido no Tempo"] = {
420098,
},
["Sonho Semiformado"] = {
420105,
},
["Dominação Sussurrante"] = {
420110,
},
["Atirar Roupas!"] = {
420116,
420172,
420173,
420174,
},
["Disseminação de Conhecimento"] = {
420118,
420325,
420327,
},
["Regosmificação"] = {
420121,
420175,
1256178,
1256179,
},
["Battle for Azeroth selecionado"] = {
420122,
420123,
},
["[DNT] Chest Cosmetic"] = {
420126,
},
["[DNT]Ping Vyranoth to leave Defector Camp"] = {
420127,
},
["Empacotando Almoços"] = {
420132,
},
["Regando Planta"] = {
420134,
420153,
469643,
},
["Entregando Almoço"] = {
420135,
420140,
435801,
},
["Só uma Pedra"] = {
420137,
},
["Olha o Almoço!"] = {
420139,
420272,
},
["Rocha Arqueologicamente Significativa"] = {
420143,
},
["Erupção Espinhosa"] = {
420147,
420148,
420154,
1256772,
1256773,
1256775,
},
["Brilhantismo Fashion"] = {
420150,
},
["Rega da Planta"] = {
420151,
},
["Fragmentos Coletados"] = {
420155,
},
["DNT]Remove Override Spel Aura Barrier"] = {
420156,
},
["Transformar Espreitador"] = {
420160,
},
["[DNT]Vapor Lord Power Bar"] = {
420161,
},
["Lâmina da Maré"] = {
420162,
},
["Onda Irrompente"] = {
420163,
420165,
420270,
},
["Energizar Glorp"] = {
420166,
},
["Throw Rock [DNT]"] = {
420168,
},
["Nevasca Furiosa"] = {
420169,
},
["Gosmínea"] = {
420176,
1256193,
},
["Invenção Instável"] = {
420185,
420186,
420191,
},
["Parasitoide"] = {
420188,
420190,
},
["Anomalia Irrompente"] = {
420189,
},
["Hostil"] = {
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
["Emergência Parasitoide"] = {
420201,
},
["Toque Anômalo"] = {
420202,
},
["Evocar Contagem Regressiva"] = {
420204,
},
["Em Colapso"] = {
420207,
465547,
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
["Escuridão Recedente"] = {
420229,
},
["Flama Solar"] = {
420238,
420239,
420240,
428673,
},
["Fragmentos da Estrela"] = {
420241,
422503,
424945,
1240204,
},
["Erupção de Chama Sombria"] = {
420242,
420244,
420245,
429866,
},
["Vela"] = {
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
["Luz da Vela"] = {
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
435270,
1217779,
},
["Colheita de Gritos"] = {
420251,
},
["Almoçando"] = {
420255,
},
["Almoço na Pança"] = {
420261,
},
["Tigelas Vazias"] = {
420264,
},
["Throw Food [DNT]"] = {
420265,
420278,
},
["Incubação Anormal"] = {
420267,
420279,
420336,
420569,
},
["Tigela Vazia Largada"] = {
420268,
424547,
},
["Tyr Restaurado"] = {
420269,
},
["[TAC]"] = {
420271,
},
["[DNT] Cancel Auras/Summons"] = {
420273,
},
["Passiva de Xamã"] = {
420276,
},
["[DNT] Bee Haw"] = {
420280,
420909,
},
["Montar em Varespinho"] = {
420288,
420294,
},
["Talho Estático"] = {
420289,
},
["Lufadas Talhantes"] = {
420292,
420293,
},
["[DNT] Otter Familiar - Split Up"] = {
420302,
420303,
420304,
},
["Golpe das Cinzas"] = {
420306,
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
["Espalhando Fertilizante"] = {
420324,
420328,
},
["Pingo de Brasas"] = {
420326,
420331,
420332,
420339,
},
["[DNT] Plant Jokes - Set 1 - Random"] = {
420333,
},
["Reaparecimento de Inimigo Periódico"] = {
420338,
},
["[DNT] Tossing pineshrew"] = {
420341,
},
["Espelho da Humildade"] = {
420343,
},
["[DNT] Summon Pineshrew"] = {
420344,
},
["[DNT] Kill Credit Impact"] = {
420345,
},
["Espírito Barbabronze"] = {
420349,
},
["[DNT] Kill Cultist"] = {
420354,
},
["Asaxisto Virulento"] = {
420356,
},
["Vestimenta de Renascimento de Ashamane"] = {
420359,
},
["Bênçãos de Renascimento de Ashamane"] = {
420361,
},
["Exoesqueleto de Saronita Coberto de Teias"] = {
420362,
},
["[DNT] Summon Daughter"] = {
420364,
420523,
},
["Armamento de Saronita Coberto de Teias"] = {
420365,
},
["Chamas do Blasfemador de Nathreza"] = {
420366,
},
["Glaives do Blasfemador de Nathreza"] = {
420367,
},
["Socapa de Vigilante Possuído"] = {
420368,
},
["Arsenal de Vigilante Possuído"] = {
420369,
},
["Joias do Chamado Sedutor"] = {
420370,
},
["Instrumentos do Chamado Sedutor"] = {
420371,
},
["Troféus do Campeão Selvagem"] = {
420372,
},
["Agressão do Campeão Selvagem"] = {
420373,
},
["Reivindicação Corrosiva"] = {
420374,
420376,
421361,
},
["Blackened Bulb Visual"] = {
420375,
},
["Salva de Nozes"] = {
420377,
420382,
420446,
},
["Placeholder Advert"] = {
420383,
},
["[DNT] Summon Timeway Bunny"] = {
420386,
},
["[DNT] Timeway Bunny Time Tracker"] = {
420387,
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
["[ETE]"] = {
420402,
},
["Podridão Concentrada"] = {
420403,
},
["Max A Fx Test Raging Inferno Area Trigger No Decal"] = {
420404,
},
["Colisão de Escauda"] = {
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
["Pedra de Regresso Terrana das Profundezas"] = {
420418,
},
["Talho da Nuvem"] = {
420419,
},
["Max A Shader Test Spell - Shader"] = {
420427,
},
["Vulto Manifesto"] = {
420428,
420430,
420478,
420480,
420485,
420487,
},
["Quebrespinheira"] = {
420441,
426403,
},
["Rajada Glacial"] = {
420442,
420444,
},
["[DNT] 10.2.0 Mount Unlock - Stage 1 -> Stage 2 Tracking Quest Timer (SMART)"] = {
420447,
},
["Chão Corrompido"] = {
420457,
429546,
},
["Queda do Sincelo"] = {
420468,
},
["Pancada Espinhosa"] = {
420475,
420827,
422347,
422367,
422369,
},
["Maldição Indizível"] = {
420488,
},
["Fissura Entocante"] = {
420490,
},
["10.2.0 Mount Unlock - Dewy Sapling Cosmetic - Stage 3+"] = {
420491,
},
["Selo da Distorção"] = {
420492,
},
["Gerar O Impiedoso"] = {
420494,
},
["Defendendo os Druidas"] = {
420496,
},
["Pisão Ancestral"] = {
420500,
},
["Na Bolha"] = {
420503,
424675,
430912,
1306837,
1307022,
},
["Area Trigger Visual [DNT]"] = {
420505,
453107,
},
["Posição Defensiva"] = {
420508,
},
["Labareda Transbordante"] = {
420509,
420528,
420533,
459937,
459938,
},
["Vida Verde"] = {
420511,
},
["Runa Drenante"] = {
420512,
420514,
},
["Defendendo Anciente"] = {
420513,
},
["[DNT]Cancel Going Green"] = {
420515,
},
["Attacker Ping [DNT]"] = {
420516,
},
["Paramentos do Magíster Belicoso"] = {
420520,
},
["Encantamento do Magíster Belicoso"] = {
420521,
},
["[DNT] Maintain Summon Daughter"] = {
420522,
423542,
},
["Chicote de Estimação"] = {
420530,
421285,
433627,
450443,
},
["Atacando Rugirraiz"] = {
420534,
},
["Encarnação: Luniscante"] = {
420540,
422080,
},
["Perseguição Calcinante"] = {
420544,
420545,
420546,
420548,
420549,
424353,
},
["Poder Crescente do Sonho"] = {
420553,
},
["Inflorescência"] = {
420557,
422615,
422819,
423195,
428112,
429087,
429127,
429150,
429178,
430524,
430525,
},
["Atacando Canta Nuvens"] = {
420559,
},
["Atacando Ramancião"] = {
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
["Energia de Ja'serah"] = {
420573,
},
["Energia Inicial de Ja'serah"] = {
420574,
461582,
},
["Totem Druídico"] = {
420578,
},
["Escudo Perfeito"] = {
420579,
459279,
},
["Cultivar Aniquilação"] = {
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
["Drenar Veneno"] = {
420581,
},
["[DNT] 10.2.0 Mount Unlock - Druidic Totem - Create Area Trigger"] = {
420582,
},
["Garrafa de Relâmpago"] = {
420585,
459274,
},
["Raio de Aura"] = {
420586,
},
["Alvo do Totem Druídico"] = {
420587,
},
["Projétil da Drenagem de Totem Druídico"] = {
420591,
424761,
},
["Escamas do Acumulador de Prata"] = {
420596,
},
["Tesouro do Acumulador de Prata"] = {
420597,
},
["Camuflagem do Guerreiro Passochifre"] = {
420598,
},
["Preferência do Guerreiro Passochifre"] = {
420599,
},
["Iminência do Executor de Krag'wa"] = {
420600,
},
["Ferramentas do Executor de Krag'wa"] = {
420601,
},
["[DNT] Druid Totem Energy Release - COSMETIC"] = {
420607,
},
["Mordida Vilinfusa"] = {
420613,
},
["[DNT] Druid Totem Energy Release 1. Periodic Trigger"] = {
420614,
},
["Bálsamo de Purificação"] = {
420616,
421380,
433620,
434854,
434855,
452552,
452566,
457730,
},
["Atração Esmeralda"] = {
420617,
425413,
},
["[DNT] 10.2.0 Mount Unlock - Q3 Complete - Play Scene"] = {
420621,
},
["[DNT] 10.2.0 Mount Unlock - Q3 Complete - Scene Complete (SMART)"] = {
420622,
},
["Atacante Escamoso"] = {
420624,
},
["Menu Rare K"] = {
420627,
},
["Menu Epic K"] = {
420628,
},
["Menu Common K"] = {
420629,
},
["Cleanup K"] = {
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
["Hide L Cancel"] = {
420641,
},
["Lockout L"] = {
420642,
},
["Lockout K"] = {
420643,
},
["Firehawk Breath [DNT]"] = {
420647,
},
["Usar Notas de Austregésilo"] = {
420649,
},
["Poção de Ladino"] = {
420653,
},
["[DNT]  Prologue Skip Prompt"] = {
420654,
420655,
},
["Trigger Treasure check"] = {
420658,
},
["Mofos Inquietantes"] = {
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
["Florescer Nóxio"] = {
420671,
420690,
420701,
420713,
420714,
420715,
420722,
422130,
426402,
429119,
},
["Contínuo"] = {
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
["Ventos de Tornado"] = {
420679,
420680,
},
["Cera Derretida"] = {
420691,
420959,
420963,
421067,
},
["Velardente"] = {
420694,
420894,
420913,
421152,
421153,
421156,
455881,
455884,
463576,
},
["Lançar Chama Negra"] = {
420696,
421145,
421146,
421250,
453278,
},
["Entromorfo"] = {
420698,
},
["10.2.0 Mount Unlock - Dewy Sapling Cosmetic - Stage 2"] = {
420699,
},
["Ressonância Entrópica"] = {
420700,
},
["Sair de Imersões"] = {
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
["Chamas Solares"] = {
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
["Fogo para Ajudar a Sombra, Sombra para Ajudar o Fogo"] = {
420724,
},
["Tormento Sem Fim"] = {
420726,
},
["Lança de Plantíneo"] = {
420727,
422631,
},
["Chamas Doentias"] = {
420731,
463503,
463504,
},
["Pira Inextinguível"] = {
420734,
},
["[DNT] Teleport Near Suzannah"] = {
420735,
420736,
},
["Fadas Ígneas"] = {
420737,
},
["Investida Instável"] = {
420739,
464978,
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
["Cleanup L"] = {
420757,
432381,
},
["Borrasquita"] = {
420759,
},
["Pólen do Zela-sonhos"] = {
420762,
},
["Menu Common L"] = {
420763,
},
["Menu Epic L"] = {
420764,
},
["Menu Rare L"] = {
420765,
},
["Chamar Quirósporo"] = {
420777,
420778,
},
["Entrada de Imersões"] = {
420779,
},
["Chegada em Imersões"] = {
420780,
420786,
},
["Tempestade de Magma"] = {
420782,
420788,
420789,
421754,
421757,
421759,
},
["Golpe Repulsor"] = {
420797,
},
["Scenario Ready Prompt (DNT)"] = {
420800,
420801,
},
["Delves Arrival Debug"] = {
420809,
},
["Recuperação de Poder"] = {
420812,
},
["Fúria dos Kaldorei"] = {
420817,
},
["Influência do Asa da Morte"] = {
420821,
},
["Janela de Construção: Usar Notas de Austregésilo"] = {
420824,
},
["Aliados Invasivos"] = {
420826,
420837,
420838,
420842,
420852,
},
["Punho Arvoroso Esmagador"] = {
420828,
424937,
},
["Chamas Serpenteantes"] = {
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
["Transe Onírico"] = {
420834,
},
["[DNT] Push Ash's Recipe Book to Player"] = {
420835,
},
["Change Creature Display [DNT]"] = {
420839,
466139,
},
["Gerar Dragoleta"] = {
420841,
},
["[DNT] Despawn Events"] = {
420844,
},
["Mudança no Irrevelado"] = {
420847,
433486,
447478,
447485,
447545,
456836,
},
["Chamar Coruja do Sono"] = {
420851,
},
["Zagaia Venenosa"] = {
420856,
420857,
420858,
420859,
},
["Chamar Alexstrasza"] = {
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
["Arvoroso Encolhido"] = {
420874,
},
["Summon Lilian"] = {
420880,
420887,
421845,
421846,
},
["Pisada Vulcânica"] = {
420881,
420888,
},
["Trombada Grogue"] = {
420895,
},
["[DNT] Hide Suzannah and Thomas"] = {
420897,
},
["[DNT] Whelp Racing Tracking Aura"] = {
420905,
},
["Chuva Viridiana"] = {
420907,
420908,
420911,
422597,
},
["[DNT] Hold Your Horses"] = {
420916,
},
["Explosão Pulverizante"] = {
420921,
420925,
420942,
420945,
422570,
422581,
422752,
},
["[DNT] Prevent Soulstone Interaction"] = {
420927,
420928,
},
["Inundação das Terras do Fogo"] = {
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
["Pedaço de Cera"] = {
420932,
},
["[DNT] Nymue Effects"] = {
420936,
},
["Barragem Implacável"] = {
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
["Crescimento Súbito"] = {
420971,
420977,
423858,
424481,
424598,
425357,
429829,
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
["Janela de Construção: Continuação das Notas de Austregésilo"] = {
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
["Descontrole Irritado"] = {
421006,
},
["Ataque de Mal Humor"] = {
421015,
421017,
421052,
421055,
421059,
421061,
421902,
},
["Garras Agonizantes"] = {
421020,
421021,
421022,
},
["[DNT] Smoldering Bulb Cosmetic Visual"] = {
421025,
},
["Empurrão no Balde"] = {
421028,
},
["Canção do Dragão"] = {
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
["Enchendo o Balde"] = {
421030,
},
["Final Cativante"] = {
421032,
423488,
},
["Balde Cheio"] = {
421033,
},
["Canalizar Feixe da Natureza"] = {
421035,
},
["[DNT] Fill the Bucket - Aura"] = {
421036,
},
["Marcas de Brasa"] = {
421038,
425002,
},
["Carvão Farpado"] = {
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
["Lâminas Kaldorei do Tradicionalista"] = {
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
["Fervura Infernal"] = {
421082,
},
["[DNT] Picked"] = {
421083,
421086,
421087,
},
["Evocar Disco Titânico"] = {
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
["Recuperação de Artefato Eredar"] = {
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
["Contribute I"] = {
421124,
421125,
421126,
},
["Figurine Color (DNT)"] = {
421128,
},
["Contribute J"] = {
421129,
421130,
421132,
},
["[DNT] Channeling"] = {
421131,
421143,
421171,
},
["Proc (Attack)"] = {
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
["Contribute K"] = {
421139,
421144,
421157,
},
["Pedra de Regresso de Medivh"] = {
421147,
},
["Contribute L"] = {
421150,
421151,
421154,
},
["Transmurcado"] = {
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
["Menu Rare M"] = {
421168,
},
["Menu Epic M"] = {
421169,
},
["Menu Common M"] = {
421170,
},
["[DND] Eye 02"] = {
421172,
},
["[DND] Head 01"] = {
421174,
},
["Papoula Borbulhante Superdesenvolvida"] = {
421176,
},
["[DND] Accessory Selector"] = {
421178,
},
["Estiagem"] = {
421182,
},
["Cleanup M"] = {
421186,
432382,
},
["Lockout M"] = {
421187,
},
["Hide M Cancel"] = {
421193,
},
["Contribute M"] = {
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
["Hochenblume Superdesenvolvida"] = {
421224,
},
["Elaboração do Plano"] = {
421225,
},
["Quebra-pedra Superdesenvolvido"] = {
421226,
},
["Casca Retorcida Superdesenvolvida"] = {
421227,
},
["Círculo de Corrida"] = {
421230,
},
["Valunei Letter Quest Push [DNT]"] = {
421231,
},
["[DNT] Carpe Diem Complete Cancel Aura"] = {
421232,
},
["Colocar Pacote de Suprimentos"] = {
421234,
},
["Corredor do Percurso"] = {
421235,
},
["[DNT] Sylvan Slalom Abandon Cancel Aura"] = {
421237,
},
["Criador do Percurso"] = {
421240,
},
["[DND] Head 14"] = {
421243,
},
["Depósito de Serevita Vivo"] = {
421244,
},
["Rugido Sonado"] = {
421245,
421260,
},
["[DND] Head 15"] = {
421246,
},
["Depósito de Dracônio Vivo"] = {
421247,
},
["[DND] Back 01"] = {
421253,
},
["Chave Titânica de Tyr"] = {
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
["Picareta de Chama Negra"] = {
421274,
421277,
421282,
421283,
422648,
},
["[DND] Eye 12"] = {
421275,
},
["Parar de Procurar o Solo Ardente"] = {
421278,
},
["Sono Vulnerável"] = {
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
["Matagal Asfixiante"] = {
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
["Investida da Guarda de Tyr"] = {
421314,
},
["Cortina de Fogo Fumegante"] = {
421318,
421591,
429973,
},
["Terra Cinzenta"] = {
421319,
421320,
421834,
423690,
423691,
},
["Borboleta"] = {
421321,
},
["Chamado das Cinzas"] = {
421325,
421950,
421951,
422461,
},
["Lado Esquerdo"] = {
421330,
425611,
},
["Lado Direito"] = {
421331,
425612,
},
["Despertar Armamentos"] = {
421340,
421341,
},
["Marca da Danação"] = {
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
["Decoração Aprisionada no Tempo"] = {
421364,
},
["Channeling Fire Missiles - Pylon 2 [ DNT]"] = {
421365,
},
["Channeling Fire Missiles - Master [ DNT]"] = {
421366,
},
["Relíquia de Uldum"] = {
421376,
449326,
461281,
462761,
464467,
464802,
},
["Trinta Metros de Corda"] = {
421378,
423419,
433621,
},
["Channeling Fire Missiles - Pylon 3 [ DNT]"] = {
421379,
},
["Ovo Épico de Brann"] = {
421382,
432647,
432648,
433907,
},
["Coleira de Macaco"] = {
421387,
433402,
463413,
},
["Equipamentos de Emergência"] = {
421395,
432514,
432515,
433622,
433991,
464136,
},
["Arnês de Batalha de Grifadin"] = {
421397,
433428,
433603,
},
["Bolhas d'Água"] = {
421411,
},
["Primalist Attack [DNT]"] = {
421413,
},
["Coletar Fruta"] = {
421414,
},
["Primalist Pyremancer Attack [DNT]"] = {
421417,
421418,
},
["[DNT] 10.2.0 Mount Unlock - Q2 - Ash's Book Read"] = {
421426,
},
["Fel Beam [DNT]"] = {
421435,
},
["Pronta 2h"] = {
421444,
},
["Fel Smoke [DNT]"] = {
421445,
},
["Bênção de Mylune"] = {
421446,
},
["Marcado pela Labareda"] = {
421454,
},
["Memória do Fim de Ysera"] = {
421457,
},
["Memória da Recusa do Presente"] = {
421458,
},
["Memória do Reino do Tormento"] = {
421459,
},
["Memória do Pacto de Bwonsamdi"] = {
421460,
},
["Prisão nas Cinzas"] = {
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
["Memória de Revendreth"] = {
421464,
},
["Memória de Ardena"] = {
421465,
},
["Memória de Raszageth e Alexstrasza"] = {
421466,
},
["Memória de Segredos do Recôndito Proibido"] = {
421468,
},
["Channeling Fire Missiles - Generic Pylon [ DNT]"] = {
421471,
},
["Flor Protetora"] = {
421474,
423369,
429762,
},
["Chance de Evocar"] = {
421481,
421578,
},
["Fantasma Perturbado"] = {
421482,
433033,
},
["[DNT] Quest Complete: Send Letter"] = {
421483,
},
["Trabalho"] = {
421496,
421499,
425779,
},
["[DNT]RTC Kill Credit"] = {
421503,
465548,
},
["[DNT] Edge Area Trigger Visual"] = {
421504,
},
["Prender Corda"] = {
421509,
421523,
421524,
421529,
421530,
421531,
421533,
},
["Rope Pulling A Cancel"] = {
421511,
},
["Pulling Rope A"] = {
421512,
},
["Maggzinho"] = {
421516,
},
["[DNT] Triflesnatcher's Bounty"] = {
421519,
421559,
421574,
421620,
},
["Pulling Rope B"] = {
421520,
},
["Cancelar Puxar Corda"] = {
421521,
},
["Solo Fumegante"] = {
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
["Pulling Rope C"] = {
421542,
},
["Pulling Rope D"] = {
421546,
},
["Pulling Rope E"] = {
421547,
},
["Pulling Rope F"] = {
421548,
},
["[DNT] Area Trigger: Stand Here"] = {
421552,
},
["Observar a Cerimônia"] = {
421556,
421573,
},
["Barreira Milagrosa"] = {
421557,
421676,
},
["Coagulação de Sonhos"] = {
421562,
},
["Portal Primevista"] = {
421571,
},
["[DNT] Finale: Ceremony Witnessed"] = {
421576,
},
["Sufocação Fumegante"] = {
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
["Ampola de Água do Poço Lunar"] = {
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
["Encarnação: Coruja da Chama"] = {
421603,
425582,
427654,
},
["Participação no Calor da Batalha"] = {
421604,
},
["Vitória no Calor da Batalha"] = {
421605,
},
["10FX - Raid3 - KeeperOfFlame - Ash Shader"] = {
421607,
},
["Expulsão Vulcânica"] = {
421613,
421614,
421615,
421616,
421847,
421848,
421849,
},
["Fyrakk se Aproxima"] = {
421621,
},
["Borralho de Chamanegra"] = {
421622,
},
["Saraivada de Acende-pavio"] = {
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
["Colher Plantas...?"] = {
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
["Copa de Kalimdor"] = {
421640,
},
["Marca de Escoriabrasa"] = {
421643,
},
["Chapéu Cervahaha"] = {
421645,
},
["Cera Amaldiçoada"] = {
421648,
421653,
422079,
422087,
422088,
},
["Chapéu de DA"] = {
421649,
},
["Chapéu de VD"] = {
421650,
},
["Chapéu de PD"] = {
421651,
},
["Chapéu de DL"] = {
421652,
},
["Vento Forte"] = {
421654,
},
["Turbulência Gigantesca"] = {
421655,
},
["Ferida Cauterizada"] = {
421656,
},
["[DNT]Yeet Area Trigger Visual"] = {
421657,
},
["Tributo do Enviado"] = {
421658,
421660,
},
["Not in Use [DNT]"] = {
421663,
},
["Chama de Vela Atrativa"] = {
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
["Detonador de Rocha"] = {
421665,
422245,
422246,
},
["Indumentária: Adorno do Protetor Kaldorei"] = {
421666,
},
["Chapéu de Arqueólogo"] = {
421670,
421673,
},
["Fúria da Serpente"] = {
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
["Vértebras Ardentes"] = {
421674,
421675,
},
["Pôr Disco"] = {
421677,
},
["Discutir Plano B"] = {
421678,
},
["Moldagem do Surto Onírico"] = {
421679,
422680,
},
["Fuga do Percurso Temporal de Elisande"] = {
421680,
},
["Janela de Construção: Travessa de Festa Portátil"] = {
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
["Espírito de Coordenação"] = {
421691,
},
["Grifo da Tempestade da Caixa de Areia"] = {
421692,
},
["[DNT]AdvFlyFlapForward"] = {
421700,
},
["Ira da Serpente"] = {
421702,
421703,
421705,
},
["[ph] Root Fire Explosion"] = {
421704,
},
["Conselho Esmeralda"] = {
421713,
421748,
},
["Amirdrassil Queima"] = {
421741,
425231,
425232,
429870,
429871,
429872,
},
["Jorro de Magma Volátil"] = {
421746,
421747,
421749,
},
["Análise do Disco"] = {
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
["Recebeu cuidados recentemente"] = {
421771,
},
["[DNT] Ceremony: Create Trigger Aura"] = {
421774,
},
["Cuspe Cintilante"] = {
421777,
421778,
},
["Com os Loas"] = {
421781,
},
["Língua Terrana"] = {
421782,
},
["Fauna Frenética"] = {
421784,
},
["Subjugação das Chamas Sombrias"] = {
421785,
424916,
425257,
},
["Terreno Seguro"] = {
421791,
},
["[DNT] Combat: In Combat"] = {
421804,
},
["Viajar com Lukou"] = {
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
["Onda d'Água"] = {
421814,
},
["Insolação!"] = {
421819,
},
["Arsenal: Caixa de Armas Cósmica"] = {
421823,
},
["Arbustos"] = {
421837,
421877,
},
["Flor Irrompente"] = {
421838,
},
["Agonia Desenraizada"] = {
421840,
424734,
425083,
430324,
},
["Regador Encantado"] = {
421843,
},
["[DNT] Flame Teleport"] = {
421853,
},
["Calor da Batalha - Equipe Roxa"] = {
421854,
},
["Calor da Batalha - Equipe Dourada"] = {
421855,
},
["[Test] Guardian Summon Dismiss"] = {
421856,
},
["Essência Incendiada"] = {
421858,
421859,
},
["Viajar para Bambala"] = {
421861,
},
["[DNT]Buri and Vyranoth End of Convo Trigger"] = {
421866,
},
["Overgrown Bubble Poppy Visual"] = {
421868,
},
["Calor da Batalha - Mecânica de Início"] = {
421872,
},
["Kobolds às Armas"] = {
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
["Vendaval Esmeralda"] = {
421884,
426511,
},
["Lilian guardian trigger"] = {
421885,
},
["Nascentes Borbulhantes"] = {
421888,
421893,
421897,
},
["Cristal de Concentração Titânico"] = {
421889,
},
["Hand Fel [DNT]"] = {
421890,
},
["Chave de Bloqueio Titânico"] = {
421891,
},
["Cubo de Energia Titânica"] = {
421892,
},
["Capacitor Titânico Grande"] = {
421894,
},
["Pestilência Flamejante"] = {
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
["Viajar para Zul'Gurub"] = {
421900,
},
["[DNT]Wake Furbolg"] = {
421905,
},
["Rajada Extintora"] = {
421910,
422407,
422480,
422700,
423080,
423573,
429113,
1218321,
},
["Bolhas Duradouras"] = {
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
["Fantasia de Merithra Real Oficial"] = {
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
["Viajar para as Ilhas do Eco"] = {
421927,
},
["Pena Calcinante"] = {
421928,
421929,
424053,
424054,
424138,
},
["Coluna Calcinante"] = {
421930,
421939,
424052,
},
["Árvore Flamejante"] = {
421933,
422324,
422325,
424089,
},
["Orbes de Chama Sombria"] = {
421937,
430417,
},
["Chama Sombria Condensada"] = {
421940,
425485,
429931,
429933,
431975,
},
["Orbe de Chama Sombria"] = {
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
["Ping para Dragão"] = {
421949,
},
["Chama Negra!"] = {
421953,
425956,
425960,
426008,
},
["[DNT] Druid Energy Controller"] = {
421955,
},
["Evocar Yvelyn"] = {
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
["Respingo Cáustico"] = {
421975,
421976,
421979,
},
["Chama Fatal"] = {
421978,
},
["Capture Point Timer [DNT]"] = {
421980,
},
["Florada Maculada"] = {
421981,
421986,
},
["Chama Sombria Concentrada"] = {
421984,
},
["[DNT] Olivia Test Scenario Aura"] = {
421988,
},
["Dádiva da Vingança Ursina"] = {
421990,
434257,
},
["Kill Credit: Plushy Lasher"] = {
421991,
},
["Represália Ursina"] = {
421996,
},
["[DNT] Conversation Start Spell (RRN)"] = {
421997,
1270431,
1284753,
1284754,
},
["Avatar das Cinzas"] = {
421998,
},
["Medidor de Cerveja"] = {
421999,
},
["Memória da Batalha por Shattrath"] = {
422001,
},
["UNUSED Dummy Ping to Bunny [DNT]"] = {
422002,
},
["[DNT] Olivia Test Scenario - Join Scenario"] = {
422003,
},
["Memória de Thrall confronta Garrosh"] = {
422004,
},
["Memória do Final da Costa Partida da Aliança"] = {
422005,
},
["Memória do Final da Costa Partida da Horda"] = {
422006,
},
["Memória de Antorus Barbato"] = {
422007,
},
["Botando Chapéu Sorrateiramente"] = {
422008,
},
["[DNT] Olivia Test Scenario - Exit Scenario"] = {
422009,
},
["Memória do Terror da Costa Negra"] = {
422010,
},
["Memória da Desforra"] = {
422011,
},
["Memória das Visões de N'Zoth"] = {
422014,
},
["Fúria de Urctos"] = {
422016,
434251,
},
["Waxbeard/Mole Copy Damage Aura [DNT]"] = {
422019,
426098,
},
["Terra Calcinada Sombria"] = {
422023,
},
["Espíritos dos Kaldorei"] = {
422024,
422029,
422032,
428366,
431392,
431394,
431886,
},
["Grito Torturado"] = {
422026,
},
["Óbito"] = {
422030,
427645,
427646,
},
["Ira Interior"] = {
422033,
},
["Aplicar Aura: Carregar Baú"] = {
422035,
},
["Espírito do Sonho Angustiado"] = {
422036,
},
["Cutilada de Chama Sombria"] = {
422039,
424791,
429753,
},
["[DNT]Finish Lethka Vyranoth RP"] = {
422041,
},
["Aplicar Aura: Carregar Baú (Não exibido)"] = {
422047,
},
["[DNT]Night elf transform"] = {
422049,
},
["[DNT] Conversation Start Spell and Give Kill Credit(RRN)"] = {
422050,
},
["Espinhos da Sombra"] = {
422053,
422464,
422466,
},
["Invocação Sombria"] = {
422054,
},
["Volcoross"] = {
422056,
},
["Arauto Caótico"] = {
422057,
},
["[DNT] Summon Dream"] = {
422058,
},
["Iniciador de Teleportal"] = {
422059,
},
["Fardo do Tecelão"] = {
422066,
426519,
427721,
427722,
},
["Transformação de Yvelyn"] = {
422068,
422069,
},
["[DNT] Aura: Block Interaction"] = {
422073,
},
["Sorbet de Aguardente sem Açúcar"] = {
422075,
},
["Muda Fumegante"] = {
422081,
422083,
426566,
},
["[DNT] Aura: Cancel Block Interaction"] = {
422082,
},
["Mar Fervente"] = {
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
["Crisol da Serpente"] = {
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
["A Hora do Pesadelo"] = {
422108,
422109,
},
["Infernalpocalipse"] = {
422110,
},
["[DNT] Missile: Portal Ping"] = {
422113,
},
["Encarnação: Árvore da Chama"] = {
422115,
422120,
},
["Surto da Chama"] = {
422117,
470177,
},
["[DNT] Missile: Player Ping"] = {
422118,
},
["[DNT] enbiggen"] = {
422121,
},
["Sob a Maldição de Mueh'zala"] = {
422124,
},
["Ajudante do Caminho"] = {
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
["[DNT] Spriggan Reveal"] = {
422132,
},
["Mineração...?"] = {
422133,
422134,
422153,
422154,
423210,
},
["Belor'relos, a Invocadora do Sol"] = {
422141,
},
["Recrutar Um Elemental"] = {
422145,
422236,
},
["Voragem Solar"] = {
422146,
425417,
},
["Conserto do Fole"] = {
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
["Depositando Ingrediente"] = {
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
["Rgl! Rgl!"] = {
422170,
},
["Semente da Vida"] = {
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
["Pegar Semente"] = {
422181,
422456,
426543,
},
["Sufoco de Responsabilidades!"] = {
422182,
},
["Step 3: Spawn Elites [DNT]"] = {
422186,
429290,
429292,
},
["Engulfing Flames Near Visual"] = {
422191,
},
["Rain Bubble Interact [DNT]"] = {
422194,
},
["[DNT] Boss Emote - Rain Bubble"] = {
422196,
},
["Teleportal"] = {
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
},
["Talthonei Silvagris"] = {
422213,
422217,
},
["Celebrant Reaction [DNT]"] = {
422223,
},
["Adereço - Quatrolhos"] = {
422224,
},
["[DNT] Movement"] = {
422225,
423832,
},
["Molde da Arma"] = {
422226,
},
["Onda de Chama Sombria"] = {
422227,
422228,
422229,
},
["Esmagamento Cristalino"] = {
422233,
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
["Talho de Cinzel"] = {
422241,
},
["Adicionar Pelotas Vermelhas Empoeiradas"] = {
422248,
422252,
},
["Teleportal Experimental"] = {
422251,
422253,
},
["Adicionar Fluxo Ígneo"] = {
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
["[DNT] Don't Tread on Me"] = {
422262,
},
["Impacto de Chama Sombria"] = {
422264,
},
["Raízes em Chamas"] = {
422276,
422320,
422321,
422322,
},
["[DNT] Repairing The Bellows Cover"] = {
422281,
},
["Pedra de Regresso da Chama"] = {
422284,
},
["[DNT] Area Trigger: Eligible for Conversation"] = {
422286,
},
["[DNT] Cancel Shadows Curse Visual"] = {
422292,
},
["Sobrecarga de Planta Superdesenvolvida"] = {
422293,
},
["Veicublob - Montaria"] = {
422296,
},
["Cartucheira de Lâminas Curvas"] = {
422297,
},
["DNT TRAINING Apply Invisible Aura"] = {
422300,
},
["Espírito do Sonho Irado"] = {
422301,
},
["Inserir Lâmina"] = {
422303,
},
["Segurando Raiz Laranja"] = {
422304,
422391,
},
["Veicublob - Forçar Montaria"] = {
422307,
},
["[DNT] Phase: In Combat Area"] = {
422313,
},
["Cogumelo Fulgurante"] = {
422323,
423260,
423264,
424576,
424577,
424578,
424662,
},
["Orientação de Erden"] = {
422326,
423317,
},
["Orientação de Lydiara"] = {
422327,
424303,
},
["Orientação de Shalasar"] = {
422328,
424317,
},
["Limpar Auras de Artífices Mestres"] = {
422329,
},
["Punho de Lumesporos de Erden"] = {
422330,
},
["Centelha Inflamadora"] = {
422331,
422332,
},
["Orientação de Erden - Remover"] = {
422335,
},
["Orientação de Shalasar - Remover"] = {
422336,
},
["Runa de Vinculação de Lydiara"] = {
422337,
},
["Velino Sapiente de Shalasar"] = {
422338,
},
["Orientação de Lydiara - Remover"] = {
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
["Tempestade de Fúria"] = {
422352,
443725,
},
["Scorched [DNT]"] = {
422363,
422364,
},
["Açoite do Dragão"] = {
422365,
},
["Trégua da Lua"] = {
422371,
424424,
},
["Limpar-se com o Bico"] = {
422372,
423225,
},
["Terra Tóxica"] = {
422373,
424970,
},
["Dragoleta"] = {
422374,
},
["Explosão Feérica"] = {
422375,
},
["Marca de Vyranoth"] = {
422377,
},
["Arremetida de Esporo"] = {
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
["Raízes Cinzentas"] = {
422389,
422451,
422452,
422459,
},
["Chama Corrupta"] = {
422420,
},
["[DNT]Cancel Mark of Vyranoth"] = {
422422,
},
["Segurando Verduras Selvagens"] = {
422423,
422425,
},
["Segurando Melão Rubescama"] = {
422424,
422439,
},
["[DNT]Make Elementals Aggro"] = {
422436,
},
["Indumentária: Traje do Campeão Renegado"] = {
422437,
},
["[DNT] Channel: Read Floating Book, Subtle (Dracthyr)"] = {
422438,
},
["Galho do Anciente Atormentado"] = {
422440,
},
["Raízes do Anciente Atormentado"] = {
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
["Massacre Botânico"] = {
422443,
422444,
422445,
422448,
},
["Arvoroso Cinzento"] = {
422450,
},
["[DNT]Instant Kill adds"] = {
422455,
},
["Coração de Amirdrassil"] = {
422457,
425227,
425228,
425229,
425230,
426254,
426292,
429375,
},
["Coração Ardente"] = {
422458,
1264650,
1283067,
},
["Contribuinte do Surto Onírico"] = {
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
["Preparando Medicamento"] = {
422476,
},
["Marca do Sinete Cataclísmico"] = {
422479,
},
["Armadurado Verdejante"] = {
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
["Anciente Ígneo"] = {
422491,
422494,
424313,
},
["10.1.5 Segredos - Influente - Notificação - Pista Encontrada"] = {
422506,
},
["10.1.5 Segredos - Influente - Fogos de Artifício"] = {
422507,
},
["[DNT]Dummy Nuke"] = {
422508,
},
["Pena Potencializada"] = {
422509,
422510,
424372,
425095,
425646,
427651,
428629,
},
["10.1.5 Segredos - Influente - Área de Fogos de Artifício"] = {
422511,
},
["10.1.5 Segredos - Influente - Câmera"] = {
422512,
},
["10.1.5 Segredos - Influente - Panorâmica da Câmera"] = {
422513,
},
["10.1.5 Secrets - Influencer - Camera Pan Force Cast"] = {
422514,
},
["10.1.5 Secrets - Influencer - Camera Pan2"] = {
422515,
},
["Devastação de Chama Sombria"] = {
422516,
422524,
422525,
422526,
429956,
432388,
432389,
},
["Núcleo Pulsante"] = {
422517,
422523,
},
["Tempestade de Fogo Maior"] = {
422518,
422519,
422520,
422522,
},
["Os Grandes Dragões"] = {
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
["Drenar Luz"] = {
422541,
422692,
427176,
439010,
},
["Aumento de % na Evasão de Dano Recebido"] = {
422544,
},
["[DNT] Boom"] = {
422545,
},
["Desenho"] = {
422546,
},
["Campo de Decomposição"] = {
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
["Indumentária: Holóculos Cromaticamente Calibrados"] = {
422554,
},
["Sky Change [DNT]"] = {
422555,
},
["Indumentária: Óculos Escuros Matadores Bio-ópticos Cromaticamente Calibrados"] = {
422556,
},
["Indumentária: Armadura Retinal Cromaticamente Calibrada"] = {
422557,
},
["Forçar Missão do Reagente"] = {
422561,
422674,
},
["Devoramortos"] = {
422564,
422628,
457535,
457536,
457537,
},
["Início de Missão - Tocha Passada"] = {
422569,
},
["Phase: Guards NOT During Fire [DNT]"] = {
422571,
422575,
},
["[DNT] Scorching Slash"] = {
422576,
},
["Consequência Calcinante"] = {
422577,
422578,
},
["Indumentária: Canhões Cranianos Cromaticamente Calibrados"] = {
422579,
},
["Indumentária: Supralupas Ectoplásmicas Cromaticamente Calibradas"] = {
422580,
},
["Semente da Formação"] = {
422582,
422590,
422637,
422638,
426695,
426699,
427653,
},
["Reforço de Força Vital"] = {
422584,
426701,
},
["Fazer Anotações"] = {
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
1218459,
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
["Barreira de Força Vital"] = {
422605,
},
["Tempestade Incandescente"] = {
422606,
422608,
454744,
},
["Degelar"] = {
422617,
422632,
},
["[DNT] Shadow Hold: Conversation 001"] = {
422618,
},
["Devolvido"] = {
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
["Carregando as Nuvens"] = {
422642,
},
["[DNT] Abandon: Interrupt Conversation"] = {
422646,
},
["Coração Potente Maculado"] = {
422652,
},
["Mais Calor"] = {
422653,
422654,
},
["Indumentária: Traje do Cavalgaventos"] = {
422666,
},
["Forçar Missão do Reagente de Encantamento"] = {
422675,
},
["Dummy Close Spell"] = {
422676,
},
["Carregar Simbionte Calcinado"] = {
422677,
422678,
},
["[DNT] Override Weapon"] = {
422679,
},
["Armas Brutas"] = {
422682,
425555,
425565,
443694,
},
["Fogo Arrasador"] = {
422685,
},
["Bruma Sonífera"] = {
422686,
422687,
423773,
423775,
},
["[DNT] Prevention Aura"] = {
422688,
},
["Gêiseres de Lava"] = {
422691,
422742,
422823,
},
["Transferir Orbe do Poder"] = {
422695,
},
["[DNT] Beam: Nethus -> Sentinel"] = {
422697,
},
["Lançar Magma"] = {
422699,
},
["Release [DNT]"] = {
422705,
},
["Espírito do Sonho Purificado"] = {
422706,
425521,
},
["[DNT]Liang Test Spell 3"] = {
422712,
},
["Libertar Espírito do Sonho"] = {
422713,
},
["Pisada Magmática"] = {
422717,
422720,
},
["Florescer Radial"] = {
422721,
425370,
426848,
430309,
430311,
430312,
},
["Indumentária: Traje do Cavalgaventos Trovejante"] = {
422722,
},
["Ataque Combinado"] = {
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
["Teleporte para Cena"] = {
422736,
423053,
},
["Forçar Fuga dos Kobolds"] = {
422738,
},
["Combinar Restos de Elemental"] = {
422739,
},
["Power Collector - Area Trigger"] = {
422740,
},
["Instakill Rider [DNT]"] = {
422741,
},
["Contador do Coletor de Bolas Poderosas"] = {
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
["Raiva da Chama Sombria"] = {
422750,
425703,
},
["Frenesi Abrasador"] = {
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
["Tormento Despedaçador"] = {
422798,
430172,
},
["Tormento Cortante"] = {
422799,
},
["Tormento Esfolante"] = {
422800,
426527,
426534,
},
["Sobrecarga de Depósito Vivo"] = {
422809,
},
["Anotações Compiladas"] = {
422818,
},
["Push Shard [DNT]"] = {
422822,
},
["[DNT]Dismount"] = {
422827,
},
["Fogo Indômito Disseminado"] = {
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
["Escamas Ardentes"] = {
422836,
423704,
423705,
},
["Rugido do Apocalipse"] = {
422837,
422839,
},
["Aprender Receita Lendária - Couraria"] = {
422838,
},
["Cogumelo Saudável"] = {
422840,
},
["Barrier - Channel: Fire to Target [DNT]"] = {
422841,
},
["Cogumelo da Maestria"] = {
422842,
},
["Cogumelo Célere"] = {
422843,
},
["Nível de Item"] = {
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
["Distintivo de Amizade Esmeralda de Pip"] = {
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
["Conjurante, Devastação, 10.2, Conjunto de Classe, 2 pç"] = {
422870,
},
["Conjurante, Devastação, 10.2, Conjunto de Classe, 4 pç"] = {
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
["Bosques Flamejantes"] = {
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
["Partículas de Cobertor Quentinho"] = {
422934,
},
["Tempestade de Fogo Eterna"] = {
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
["Teleporte para o Baluarte de Tyr"] = {
422937,
},
["Coleta Realizada"] = {
422938,
},
["Reiniciar Forja"] = {
422942,
},
["Sementes de Amirdrassil"] = {
422944,
430427,
},
["Surge Countdown Timer [DNT]"] = {
422947,
},
["Barrier Channel: Flame Thrower [DNT]"] = {
422951,
},
["Fuso do Desenrolar de Nymue"] = {
422953,
422956,
427072,
},
["DNT TRAINING Apply Aura"] = {
422958,
},
["Energização do Barão Hastanha"] = {
422963,
},
["Runa da Frequência"] = {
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
["Colega de Estudo"] = {
422975,
},
["[DNT] Smolderon Power Bar Color"] = {
422977,
},
["Transbordamento Arcano"] = {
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
["Processo de confirmação"] = {
422985,
422987,
},
["Orbe de Rathmus"] = {
422986,
},
["Ira de Coração Congelado"] = {
422988,
},
["[DNT] Minor Find: Instigator Aura"] = {
422989,
},
["[DNT] Quest: Nethus Defeated"] = {
422990,
},
["Vínculo de Alma"] = {
422994,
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
["Escudo do Castigador"] = {
423015,
444731,
444732,
446645,
446649,
},
["Detonação do Castigador"] = {
423018,
423019,
},
["Superflorada Bem-sucedida"] = {
423020,
},
["Cinzas da Brasalma"] = {
423021,
426906,
426911,
427958,
},
["Menu Epic N"] = {
423022,
},
["Menu Rare N"] = {
423023,
},
["Menu Common N"] = {
423024,
},
["Menu Epic O"] = {
423025,
},
["Menu Rare O"] = {
423026,
},
["Menu Common O"] = {
423027,
},
["Semente do Sonho"] = {
423029,
425856,
429182,
429183,
},
["Menu Epic P"] = {
423030,
},
["Menu Rare P"] = {
423031,
},
["Menu Common P"] = {
423032,
},
["Confluência de Fogo Místico"] = {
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
["Mirada do Guardião"] = {
423034,
},
["[DNT] Minibloom"] = {
423043,
431270,
},
["Conjurar Flamavil"] = {
423048,
},
["Infusão de Flamavil"] = {
423049,
},
["Trilha de Sangue"] = {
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
["Barreira de Cura"] = {
423058,
},
["[DNT] Shaking Pineshrew"] = {
423060,
},
["Sacudindo Ratopinho"] = {
423061,
},
["Martelo da Pureza"] = {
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
["Indumentária: Indumentária de Amirdrassil"] = {
423067,
},
["Flamavil Corruptiva"] = {
423073,
},
["Cristal Cintilante"] = {
423074,
446749,
},
["Roubar Poder"] = {
423077,
},
["Dummy Aura for imbuement [DNT]"] = {
423083,
},
["[DNT] - Area Trigger Spell - Obstacle Effect - Stand"] = {
423090,
},
["Selecionar Alvo Toupeira"] = {
423095,
423096,
},
["10.1.5 Secrets - Influencer - Lightning Thief Spawn in"] = {
423098,
},
["Inferno Ateador"] = {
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
["Explosão de Fogo Indômito"] = {
423102,
423104,
423105,
423125,
},
["Golpe Desenfreado"] = {
423108,
423110,
},
["Bocarra do Cataclismo"] = {
423117,
423118,
423119,
424156,
424159,
},
["Augúrio da Chama Primeva"] = {
423124,
},
["Merithra"] = {
423126,
431679,
},
["[DNT] RP: Cancel Summon"] = {
423137,
423138,
423139,
},
["Verificação Periódica de Amiguinho"] = {
423141,
},
["Revolta Nula"] = {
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
["Hide N Cancel"] = {
423153,
},
["Lockout N"] = {
423154,
},
["Tranca"] = {
423155,
423275,
423276,
423289,
423290,
423291,
423292,
423293,
423295,
423296,
},
["Poder Desviado"] = {
423156,
423162,
423163,
423165,
441219,
},
["Celebrant Reaction - Warning [DNT]"] = {
423167,
},
["Cancel: Sprucecrown Walking Auras [DNT]"] = {
423169,
},
["Auras de Caminhada"] = {
423170,
},
["Chamar Ladrão"] = {
423171,
},
["Lightning Thief - Area Trigger and Aura"] = {
423172,
},
["Plantas Colhidas"] = {
423173,
423182,
423183,
423184,
},
["Trombada da Bola Poderosa"] = {
423180,
},
["Aura de Amiguinho"] = {
423181,
},
["Procurar o Convocador"] = {
423185,
},
["Cleanup N"] = {
423188,
432383,
432384,
},
["Cleanup O"] = {
423189,
432387,
},
["Cleanup P"] = {
423190,
432385,
},
["Caos Disperso"] = {
423196,
},
["Dispersar Caos"] = {
423197,
423221,
423230,
},
["Casco Fortificado"] = {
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
["Minério Coletado"] = {
423209,
},
["Sede de Sangue Furiosa"] = {
423211,
},
["Lockout O"] = {
423215,
},
["Hide O Cancel"] = {
423216,
},
["(DNT) Power Orb (generic)"] = {
423219,
},
["Lockout P"] = {
423223,
},
["Hide P Cancel"] = {
423224,
},
["Contribute N"] = {
423229,
423232,
423233,
},
["[DEBUG] Duck Polymorph"] = {
423231,
},
["Estraga-sonho Verdejante"] = {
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
["Transferência de Orbe do Poder Enorme"] = {
423248,
},
["Orbe do Poder Enorme"] = {
423249,
},
["Germinação Flamejante"] = {
423265,
423266,
423270,
427928,
},
["Labareda Fervilhante"] = {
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
["Florada Ígnea"] = {
423294,
},
["10.1.5 Secrets - Influencer - Fireworks Bunny Area"] = {
423297,
},
["Espírito do Urso Guardião"] = {
423306,
423315,
},
["Contribute P"] = {
423307,
423308,
423309,
424004,
},
["Contribute O"] = {
423310,
423311,
423312,
},
["Aprender Receita Lendária - Escrivania"] = {
423313,
},
["Aprender Receita Lendária - Encantamento"] = {
423314,
},
["Aura Perene"] = {
423320,
},
["Alquimia de Khaz Algar"] = {
423321,
423322,
},
["10.1.5 Secrets - Influencer -Firework Area Trigger  Bunny - pn"] = {
423325,
},
["The War Within Aura Autoajustável"] = {
423329,
1221149,
},
["Instant Shield [DNT]"] = {
423331,
},
["Ferraria de Khaz Algar"] = {
423332,
423344,
},
["Culinária de Khaz Algar"] = {
423333,
423345,
},
["Encantamento de Khaz Algar"] = {
423334,
423346,
},
["Engenharia de Khaz Algar"] = {
423335,
423347,
},
["Pescaria de Khaz Algar"] = {
423336,
423348,
},
["Escrivania de Khaz Algar"] = {
423338,
423350,
},
["Joalheria de Khaz Algar"] = {
423339,
423351,
},
["Couraria de Khaz Algar"] = {
423340,
423352,
},
["Mineração de Khaz Algar"] = {
423341,
423353,
},
["Esfolamento de Khaz Algar"] = {
423342,
423354,
},
["Alfaiataria de Khaz Algar"] = {
423343,
423355,
},
["Herborismo de Khaz Algar"] = {
423349,
},
["Time-Stuck Cosmetic Effect"] = {
423358,
},
["Desaparecer Clones e Cancelar Conversas"] = {
423372,
428395,
440741,
458805,
467129,
1314579,
},
["Arremessar Dinamite!"] = {
423374,
423384,
},
["Reverberação Sagrada"] = {
423377,
423379,
},
["Cristal de Dispersão"] = {
423385,
423680,
},
["[DNT]Cancel Heal Barrier Aura"] = {
423388,
},
["Sobrecarga de Depósito Potencializado"] = {
423394,
},
["Sobrecarga de Planta Potencializada"] = {
423395,
},
["Frenesi Incandescente"] = {
423396,
423397,
},
["[DNT] Area Trigger Warning"] = {
423398,
},
["Cristal de Dispersão Saqueado"] = {
423404,
},
["[DNT] Inflorescence (Melee Denial)"] = {
423405,
},
["Maré da Labareda"] = {
423407,
423476,
423494,
423897,
423898,
423899,
423900,
},
["Orbe Restaurado"] = {
423408,
},
["Envolver"] = {
423412,
},
["Redemoinho Ardente"] = {
423417,
423423,
},
["Flor de Amirdrassil"] = {
423418,
426678,
426718,
426726,
429204,
},
["Enigmamental"] = {
423425,
},
["[DNT] Despawn Player Clones"] = {
423426,
},
["[DNT] Despawn Area Triggers"] = {
423430,
435579,
},
["Harmonia do Chi"] = {
423439,
423458,
448392,
448554,
448555,
457013,
457110,
},
["Sono Reconfortante"] = {
423469,
},
["Transformação Ardente"] = {
423473,
423559,
424256,
429335,
},
["Seta Acende-pavio"] = {
423479,
425674,
428043,
441035,
},
["Carneiro Assado"] = {
423483,
},
["Concord Observatory - Attune Scene [DNT]"] = {
423486,
},
["Concord Observatory - Attune Scene COMPLETE [DNT]"] = {
423487,
},
["Onda Ardente"] = {
423491,
},
["[DNT] Horseman Skybox"] = {
423493,
},
["Bofetada de Cera"] = {
423498,
},
["Notas de Austregésilo"] = {
423499,
},
["Bofetada Animal"] = {
423501,
427955,
},
["[DNT] Relic Liftoff"] = {
423502,
},
["Combustão Final"] = {
423503,
},
["Cavalgaventos Algariano Couraçado Preto e Vermelho"] = {
423504,
},
["[DNT]Vyranoth Ping Cinder Summit"] = {
423505,
},
["Cavalgaventos Algariano Couraçado Dourado e Azul"] = {
423506,
},
["Cavalgaventos Algariano Couraçado Prata e Amarelo"] = {
423507,
},
["Cavalgaventos Algariano Couraçado Bronze e Roxo"] = {
423508,
},
["Reverência Sagrada"] = {
423510,
427810,
},
["Precipitação Ardente"] = {
423511,
423512,
423514,
430416,
},
["Anúncio do Historiador Honorário"] = {
423513,
},
["[DNT] Iskaara Tuskar Spirit - Chef Aura"] = {
423515,
},
["Erguendo Grande Garrastrito"] = {
423518,
},
["Patada da Agonia"] = {
423523,
},
["Boiando na Chuva"] = {
423525,
},
["[DNT] Award Kill Credit Periodic"] = {
423526,
},
["Desintegração Angustiada"] = {
423529,
},
["Uivo Atormentado"] = {
423531,
},
["Sussurros do Sonhar Fracos"] = {
423532,
},
["Potencialização Elemental!"] = {
423533,
},
["[DNT] Spawn Sentinel Ghost"] = {
423535,
},
["Sussurros do Sonhar Tangíveis"] = {
423537,
},
["Colisão Instável"] = {
423538,
429907,
443838,
},
["DNT Blob Vehicle - Riding"] = {
423540,
},
["Rajada Extravagante"] = {
423548,
423551,
},
["Retardar Salto no JxJ"] = {
423554,
424642,
},
["[DNT]Ping Vyranoth and Protos to Fly Away - Final"] = {
423555,
},
["Fragmentos Instáveis"] = {
423557,
443405,
},
["[DNT] 10.2.5 AA - Traitor's Rest - Cancel RUNE Analysis"] = {
423563,
},
["[DNT] Heal Flower Visual"] = {
423565,
},
["Blocker Trigger"] = {
423567,
},
["Frenesi Demoníaco"] = {
423576,
1294770,
1294774,
},
["Deixar Rastro"] = {
423578,
423581,
},
["Demônio da Ruína"] = {
423585,
},
["Ecos da Ira"] = {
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
["Semente Fulgurante"] = {
423598,
423720,
},
["[DNT] Seed of Amirdrassil - Pickup Trigger"] = {
423599,
},
["Semente de Amirdrassil"] = {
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
["Percurso Concluído"] = {
423609,
},
["Transportando Sopa"] = {
423616,
},
["Explosão de Seta Vil"] = {
423619,
},
["Evocar Seta Vil"] = {
423620,
},
["Distribuição de Sopa"] = {
423622,
424586,
424591,
},
["Elemento da Barra de Energia do Dragoneiro"] = {
423624,
},
["[DNT/UNUSED] Kill Credit"] = {
423625,
},
["Summon Firehawk Strafe [DNT]"] = {
423630,
},
["Poção de Andar sobre a Água Instável"] = {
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
["Perspicácia Graciosa"] = {
423647,
},
["Ejeção Explosiva"] = {
423648,
423650,
423651,
},
["Resquício Radiante"] = {
423652,
430843,
431966,
433279,
},
["Frenesi Esmeralda"] = {
423657,
},
["Ping Flamethrower Target [DNT]"] = {
423658,
},
["Frenesi Esmeralda Elevado"] = {
423659,
},
["Frenesi Esmeralda Massivo"] = {
423660,
},
["Mortalha da Imobilidade"] = {
423662,
},
["Abraçar a Luz"] = {
423664,
423665,
423682,
425011,
425014,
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
["Pé Leve"] = {
423683,
},
["[DNT] Local Event"] = {
423684,
},
["Esgotamento"] = {
423695,
},
["[DNT] AHHHH"] = {
423696,
},
["Fardo do Sonho"] = {
423697,
425323,
},
["Tormento Florescente"] = {
423699,
428628,
},
["Mistura Superior"] = {
423701,
},
["Tiro-certo"] = {
423703,
424254,
},
["Centelhas Abrasadoras"] = {
423711,
423712,
423713,
423715,
426150,
},
["Soco Rochoso"] = {
423718,
},
["Surto Onírico Semilembrado"] = {
423721,
},
["Light Maintain Aura - Kyron Warstone"] = {
423723,
},
["Light Trigger - Lamplighter"] = {
423724,
},
["Tormento da Morte"] = {
423726,
423760,
1240364,
},
["Salva de Setas Arruinadoras"] = {
423734,
1251989,
},
["Bênção de Athianne"] = {
423735,
423742,
423744,
},
["Forja de Machado"] = {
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
["Criar Adaga Voz-dos-espinhos"] = {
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
["Impacto de Dispersão"] = {
423753,
423768,
},
["[DNT] Discovered 33%"] = {
423756,
},
["Apanhador de Surto"] = {
423764,
},
["Archote de Umbraflama"] = {
423765,
},
["Arcos Rachados"] = {
423766,
},
["Sobreposição de Nome"] = {
423767,
423769,
423776,
},
["Phase Shift Normal"] = {
423770,
},
["Caia Morto"] = {
423777,
},
["Portable Party Platter Desserts (DNT)"] = {
423780,
},
["[DNT] Arena Phase Shift Normal"] = {
423782,
},
["[DNT]Suzska Water Missile to Random Target"] = {
423791,
},
["Benesse de Tyr"] = {
423792,
},
["[DNT]Periodic Trigger - Suzska Water Missiles"] = {
423794,
},
["Essencial da Festa"] = {
423797,
},
["[DNT]Buri Wind Missile to Random Target"] = {
423799,
},
["[DNT]Periodic Trigger - Buri Wind Missiles"] = {
423800,
},
["Evocar Cervo"] = {
423806,
},
["[DNT]Center Visual"] = {
423810,
},
["Partir Teia"] = {
423816,
440399,
440426,
460426,
},
["Cosmetic - WAGuard03 Breakable"] = {
423818,
},
["Raízes Carbonizantes Enredantes"] = {
423820,
423822,
},
["Barreira Prismática em Massa de Hadggar"] = {
423821,
},
["[DNT] Nightmare"] = {
423823,
},
["Polimorfia Coçante de Hadggar"] = {
423831,
},
["Raízes Aprisionantes do Arquidruida"] = {
423840,
},
["Talho Verdejante"] = {
423842,
429798,
},
["[DNT] Nymue RP Approach"] = {
423855,
},
["Substituir Tecla na Arremetida com Salto"] = {
423859,
},
["Conhecimento de Percursos Temporais"] = {
423860,
471543,
1229052,
1258529,
},
["Maestria dos Percursos Temporais"] = {
423861,
471544,
1229050,
1258528,
1269518,
},
["Defensores do Surto Fraterno"] = {
423865,
},
["Set Health 80%, No Regen - Self [DNT]"] = {
423866,
},
["Cervonírico Florescente"] = {
423871,
},
["Cleanup After Cutscene TTT [DNT]"] = {
423872,
},
["Cervonírico Tocado pelo Sol"] = {
423873,
},
["Evocar Guardião da Primavera"] = {
423875,
},
["Evocar Resistência do Inverno"] = {
423876,
},
["Cervonírico Reacendido"] = {
423877,
},
["Marca de Q'onzu"] = {
423878,
423895,
},
["Rodopio Infeccioso"] = {
423879,
},
["Guardião da Primavera"] = {
423880,
423881,
},
["Overload Test Deposit"] = {
423882,
},
["Você está ficando com sono..."] = {
423887,
423889,
431391,
},
["Cervonírico Lunar"] = {
423891,
},
["[DNT] Gotcha!"] = {
423892,
423922,
},
["Luz Fraca"] = {
423901,
},
["Resistência do Inverno"] = {
423902,
423903,
},
["Florações Oníricas Dançantes"] = {
423905,
423906,
},
["Grande Salto (Frente, Grande)"] = {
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
["Te Peguei!"] = {
423918,
454821,
454830,
},
["Rocha Favorita de Moragh"] = {
423920,
423932,
},
["Pena Verdejante de Ori"] = {
423921,
424141,
},
["Presa do Noctigarra Enfurecido"] = {
423923,
423925,
},
["Runa de Jubumbra"] = {
423926,
424173,
424175,
424177,
},
["Pitada de Magia Onírica"] = {
423927,
},
["Both _QID76389/76398 Complete [DNT]"] = {
423928,
},
["_QID76398 Complete Spell [DNT]"] = {
423929,
},
["Poço de cera"] = {
423931,
423934,
},
["10.2.0 [VCO] Frozen Area Decal - IGC"] = {
423938,
},
["Cola do Tecelão"] = {
423940,
},
["Açoite Venenoso"] = {
423941,
},
["Grande Salto (Frente, Grande, Outro)"] = {
423943,
},
["Grande Salto (Frente, Grande, Área)"] = {
423944,
},
["[DNT] Remove Auras"] = {
423946,
},
["Compartilhar Folha-de-sonho Despedaçada"] = {
423947,
},
["[DNT] Deputize Player - Leatherworking"] = {
423948,
423962,
},
["Montar em Fogo de Artifício"] = {
423949,
423955,
424049,
},
["Grande Salto (Frente, Reto)"] = {
423950,
},
["Grande Salto (Frente, Falha)"] = {
423952,
},
["[DNT] Deputize Player - Enchanting"] = {
423961,
423977,
},
["Eremita do Crepúsculo"] = {
423963,
},
["Kill Credit for Gnarlroot [DNT]"] = {
423964,
},
["Folha-de-sonho Despedaçada"] = {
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
["Agrilhoamento Sombrio"] = {
423972,
424931,
424946,
424947,
429906,
},
["Grilhão de Sombra Apertado"] = {
423973,
423974,
424812,
424830,
424832,
424843,
424844,
},
["Chama Sombria Rugiente"] = {
423975,
},
["Compartilhar Notas de Shalasar"] = {
423976,
},
["Colega de Estudo: Floco de Cinza Radiante"] = {
423978,
},
["Cleanup Q"] = {
423984,
432386,
},
["Lockout Q"] = {
423987,
},
["Hide Q Cancel"] = {
423988,
},
["Menu Epic Q"] = {
423989,
},
["Menu Rare Q"] = {
423990,
},
["Menu Common Q"] = {
423991,
},
["Exaustão Onírica"] = {
423993,
423994,
428480,
428481,
},
["[DNT] Infectious Whirl, Other"] = {
423996,
},
["Contribute Q"] = {
423998,
424001,
},
["[DNT] Hide"] = {
423999,
},
["Esporogênese"] = {
424002,
424003,
424773,
},
["Senhor do Fogo Rúnico"] = {
424009,
},
["Channel: Herbalism Loop Cosmetic [DNT]"] = {
424014,
},
["Perto de uma Arena de Corrida"] = {
424018,
},
["Canalização Natural da Chama"] = {
424020,
},
["Estandarte Comemorativo Gélido"] = {
424022,
424023,
},
["Punho de Lumesporos Simbióticos"] = {
424024,
425065,
425077,
427446,
429135,
},
["[DNT] Sparkle Ring Visual"] = {
424025,
},
["Gerente de Montaria"] = {
424026,
},
["Rastreamento de Estado de Voo Montado"] = {
424027,
},
["Semente do Sonho Atemporal"] = {
424029,
424031,
424042,
},
["Jogar Orbe do Poder"] = {
424032,
},
["Jogar Orbe do Poder Enorme"] = {
424033,
},
["<DNT> Health"] = {
424038,
424040,
},
["Autoenvio de Ping"] = {
424043,
441851,
453346,
1288334,
},
["Vantagem Desvantajosa"] = {
424044,
},
["Canal de Raios Ígneos"] = {
424046,
},
["[DNT] Poly Lockout"] = {
424048,
},
["Cordão de Iguarias"] = {
424051,
},
["Mortalha da Coruja do Sono"] = {
424056,
424408,
},
["Luar Infinito"] = {
424058,
425206,
425217,
425219,
428682,
},
["[DNT]Area Trigger Visuals - Green Column of Light"] = {
424059,
},
["Vantagem Desvantajosa (CeD)"] = {
424066,
},
["Tutorial do Menu"] = {
424068,
424098,
424099,
},
["Cris Ígneo de Fystia"] = {
424073,
424075,
},
["Chamuscar"] = {
424074,
},
["Vantagem Desvantajosa (Rajada de Lâminas)"] = {
424080,
},
["Vantagem Desvantajosa (Adrenalina)"] = {
424081,
},
["Saltos de Jato de Mimiron"] = {
424082,
},
["Fusão de Jato de Salto"] = {
424084,
},
["DNT Mimiron's Booster Part"] = {
424085,
},
["% dos Pontos de Vida"] = {
424088,
},
["DNT Lightning Thief Despawn Visual"] = {
424093,
},
["Detectar Inimigos"] = {
424096,
},
["Indumentária: Fardos Temporais"] = {
424097,
},
["Alívio da Escuridão"] = {
424100,
},
["10.1.5 Secrets - Toast - Found Clue"] = {
424103,
424232,
},
["Regeneração de Vigor Acelerada"] = {
424104,
},
["Raiz de Fogo"] = {
424105,
424107,
},
["Location Marker Visibility Aura [DNT]"] = {
424109,
},
["A Lua Eterna"] = {
424113,
},
["Cancel Location Marker Visibility Aura [DNT]"] = {
424114,
},
["[DNT] Rooted"] = {
424116,
424121,
},
["Eliminar Inimigos"] = {
424117,
},
["Nexus Point - BLUE ARROW and HEXAGON Marker [DNT]"] = {
424119,
},
["Evocar Zumbi de Luz"] = {
424122,
425021,
},
["Lembrança de Ursoc"] = {
424123,
424125,
424273,
424475,
},
["Caminho do Caçador de Maré"] = {
424142,
},
["WoW Remix: Mists of Pandaria"] = {
424143,
},
["Pronunciamentos de Fyrakk"] = {
424150,
},
["Caminho dos Horrores Ancestrais"] = {
424153,
},
["Transe Esmeralda"] = {
424155,
424402,
},
["Lembrança de L'ghorek"] = {
424157,
424158,
424231,
},
["Caminho do Senhor do Pesadelo"] = {
424163,
},
["Andar no Vagonete Terrano"] = {
424166,
424383,
},
["Caminho da Ruína do Coração"] = {
424167,
},
["NOODLING NOT FINAL - Summon Artifact Bunny 1 [DNT]"] = {
424171,
},
["NOODLING NOT FINAL - Maintain Artifact Bunny 1 [DNT]"] = {
424172,
},
["Explosão de Tempestade"] = {
424174,
},
["Colisão Ancestral"] = {
424176,
},
["Caminho da Tumba Dourada"] = {
424187,
},
["Restraining Ancient - Right Hand [DNT]"] = {
424188,
1286051,
},
["Caminho do Tempo Distorcido"] = {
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
["Lança da Natureza"] = {
424213,
424214,
},
["Bênção de L'ghorek"] = {
424215,
424216,
},
["Raiva Comburente"] = {
424218,
424221,
424222,
},
["Aplicar Suco de Fruta"] = {
424219,
},
["Barreira de Chama Sombria"] = {
424224,
424226,
},
["Pitada de Magia Onírica: Cervonírico"] = {
424228,
},
["Imagem Ruim"] = {
424229,
},
["Imagem Certa"] = {
424230,
},
["Explosão Cauterizada"] = {
424233,
424255,
},
["Indumentária: Fardos Temporais (B)"] = {
424247,
},
["Definir Mapa da Pedra-chave: Trono das Marés"] = {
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
["Pitada de Magia Onírica: Runurso"] = {
424272,
},
["Pitada de Magia Onírica: Samangarra"] = {
424274,
},
["Pitada de Magia Onírica: Sabre-do-sonho"] = {
424275,
},
["Pitada de Magia Onírica: Somnigarra"] = {
424276,
},
["PvP Rune Feather Visual (New)"] = {
424279,
},
["Resgate de Somnigarra"] = {
424281,
},
["[DNT] Summon Sabertooth"] = {
424282,
},
["Passive"] = {
424283,
},
["Raiva Abrasadora"] = {
424285,
},
["[DNT] Ballista Handles"] = {
424286,
},
["Empurrar a Balista"] = {
424294,
},
["[DNT] Push the Ballista - +1 Stack"] = {
424295,
},
["[DNT] Push the Ballista - -1 Stack"] = {
424296,
},
["Casaco Quentinho de Henri"] = {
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
["Chama Explosiva"] = {
424322,
426770,
426773,
426779,
469604,
},
["Urdidura do Destino"] = {
424325,
443374,
443568,
1219422,
1240695,
},
["Throw Wax [DNT]"] = {
424330,
},
["Artilharia Arcana"] = {
424331,
424624,
},
["Consecrating Light [DNT]"] = {
424332,
},
["Vagonete Enferrujado da Mina"] = {
424333,
424335,
},
["Bateria Arcana"] = {
424334,
1218253,
1218256,
},
["Kill Credit for Elderbranch [DNT]"] = {
424337,
},
["Saco de Petiscos para Garras"] = {
424341,
},
["Kill Credit for Cloudsong [DNT]"] = {
424349,
},
["[DNT] Freeze Thomas Guardian"] = {
424351,
},
["Barragem de Fogo Mórbido"] = {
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
["Fluxo Congelante"] = {
424379,
424384,
},
["Ordem Desvinculada"] = {
424385,
424388,
},
["Erupção de Cera"] = {
424387,
424389,
424393,
424422,
},
["Shadebough Knockback [DNT]"] = {
424390,
},
["Chamas Errantes"] = {
424391,
424396,
424398,
424415,
424416,
424418,
430285,
430286,
430287,
},
["[DNT] Conifera's Fishing Pole"] = {
424404,
},
["Garra de Clamaspinho"] = {
424406,
425177,
},
["Ordem Irrestrita (Outra, Lenta)"] = {
424409,
},
["Ordem Irrestrita (Outra, Média)"] = {
424412,
},
["Ordem Irrestrita (Outra, Rápida)"] = {
424413,
},
["Ordem Irrestrita (Pegar)"] = {
424417,
},
["Golpe Impiedoso"] = {
424423,
424425,
424426,
459868,
459870,
1217375,
1243770,
1249859,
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
["[DNT]Suzska Fly to Buri Event Spell"] = {
424452,
},
["Blecaute Reforçado"] = {
424454,
},
["Tempestade de Brasas"] = {
424460,
424462,
424463,
424466,
424467,
},
["Reserva das Marés"] = {
424461,
424464,
},
["Zapocórnio"] = {
424465,
426751,
426752,
426753,
},
["Emboscada do Admirador"] = {
424471,
424478,
424483,
},
["[DNT] Q03 Disconnect Protection - Horseman Returns"] = {
424473,
},
["Sabre-do-sonho do Crepúsculo Sombrio"] = {
424474,
},
["Sabre-do-sonho da Noite Invernal"] = {
424476,
},
["Sabre-do-sonho do Sol Noturno"] = {
424479,
},
["Sabre-do-sonho do Florescer Matinal"] = {
424482,
},
["Anu'relos, Guia das Chamas"] = {
424484,
},
["<DNT> Power Essence"] = {
424488,
424831,
},
["Eviscerar Sombrio"] = {
424491,
431297,
},
["Pólvora Sombria"] = {
424492,
431298,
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
["Cisma"] = {
424509,
},
["Sifão de Chamas"] = {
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
["Grau 2"] = {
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
["Despertar do Enviado"] = {
424524,
},
["Zapo-de-Chifre Enfurecido"] = {
424528,
424585,
},
["Remessa de Hochenblume"] = {
424529,
},
["Prevenir Carga Estática"] = {
424531,
},
["Fera Lunar Cruel"] = {
424534,
424535,
},
["Remessa de Plantas Incomuns"] = {
424538,
},
["Draco do Gladiador Dracônico"] = {
424539,
},
["Traje Formal do Capitão Celeste"] = {
424542,
},
["[DNT] Disconnect Test - Clones"] = {
424543,
},
["Traje de Baile do Capitão Celeste"] = {
424544,
},
["Dream Bolt - Impact [DNT]"] = {
424549,
},
["Propulsão Fétida"] = {
424551,
424560,
},
["Propulsão Malcheirosa"] = {
424552,
424555,
},
["Canalizar Mediação do Fogo"] = {
424559,
},
["Noz Explosiva"] = {
424565,
425245,
},
["Jogar Noz"] = {
424566,
425246,
},
["Cesto de Nozes Explosivas"] = {
424568,
425247,
},
["Paladin Retribution 10.2 Class Set 4pc"] = {
424572,
},
["Brasa Supressora"] = {
424579,
},
["Crescimento Ígneo"] = {
424581,
424712,
426207,
427339,
},
["Brasa Duradoura"] = {
424582,
},
["[DNT] Toy Racing Cleanup"] = {
424583,
},
["Açoite Enfurecido"] = {
424584,
1258391,
},
["Lua Menor"] = {
424588,
},
["Sanção Irascível"] = {
424590,
},
["[DNT] Root 2 Seconds"] = {
424593,
},
["Graça da Floresta"] = {
424599,
},
["Soco Venenoso"] = {
424600,
1221948,
1287629,
},
["Bakar Espinhento de Pelo Marrom"] = {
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
["Conectar Matriz"] = {
424620,
424623,
},
["Ataanya Welding [DNT]"] = {
424633,
},
["[PH] Torch Area Trigger"] = {
424639,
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
["Herói do Lorde Andestrasz"] = {
424668,
},
["Campeão do Lorde Andestrasz"] = {
424669,
},
["[DNT] Tracing Flourish"] = {
424670,
},
["Bolha Estourada"] = {
424673,
},
["Transbordamento Feral"] = {
424687,
424822,
424835,
},
["Cuidar dos Cogumelos"] = {
424688,
424692,
},
["Examinar Fruta"] = {
424691,
424693,
},
["Remessa de Serevita"] = {
424694,
},
["Remessa de Dracônio"] = {
424695,
},
["Acalmar Espírito"] = {
424702,
},
["Apunhaladas Cruéis"] = {
424704,
424710,
},
["Convocar Somnigarra"] = {
424705,
424707,
},
["Marca de D'ore"] = {
424717,
},
["[DNT] 10.2.0 Mount Unlock - Druidic Totem - Remove Corrupting Flames"] = {
424722,
},
["Cria de Skarden"] = {
424723,
424725,
424758,
424866,
448154,
},
["Trago de Fyrakk"] = {
424727,
},
["Raizeiro Atordoado"] = {
424729,
},
["Extrair Suco de Fruta"] = {
424730,
},
["Braseiro Auchenai"] = {
424731,
424733,
},
["Remessa de Peles"] = {
424736,
},
["Corrupção Caótica"] = {
424737,
424739,
424766,
461976,
462418,
},
["Esporos Infecciosos"] = {
424738,
424741,
424750,
440185,
440187,
},
["[DNT] Summon Daughter BACKUP"] = {
424740,
},
["Comandante do Campo de Batalha"] = {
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
["Dedo Verde"] = {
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
["Santuário da Luz da Vela"] = {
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
["Grudar no Alvo"] = {
424786,
1252094,
},
["Convocar Siritisco"] = {
424789,
424790,
},
["Ameixa-de-espinho"] = {
424792,
424802,
424813,
},
["Labareda Lunar"] = {
424793,
424808,
424819,
425796,
},
["Feixe Refrator"] = {
424795,
424805,
448207,
452738,
464888,
},
["Corça Chamuscada"] = {
424796,
},
["Vulnerabilidade Caótica"] = {
424797,
},
["Erupção por Inchaço"] = {
424798,
},
["Inchaço Instável"] = {
424801,
},
["Fiery Metamorphosis - PUBLIC - do not display auras [DNT]"] = {
424806,
},
["Remessa de Tecido"] = {
424810,
},
["Transportando Cera"] = {
424814,
},
["Colisão em Alta Velocidade"] = {
424815,
424817,
424818,
424821,
},
["Arremessar Cera"] = {
424816,
450330,
},
["Remessa de Comida"] = {
424823,
},
["Penas Fulgurantes"] = {
424825,
},
["Pena Fulgurante"] = {
424826,
424827,
424828,
424829,
},
["Memórias Torturantes"] = {
424833,
},
["Spawn Bosses [DNT]"] = {
424834,
},
["Cosmetic Aura: Dragons 1 [DNT]"] = {
424839,
},
["Prisão das Amarras Aprisionantes"] = {
424845,
424917,
},
["Devorador de Sonhos"] = {
424846,
},
["Visões do Além"] = {
424847,
426515,
427403,
},
["Sonhos Selvagens"] = {
424848,
425243,
},
["Pavor Demoníaco"] = {
424849,
},
["Sonhos Devastadores"] = {
424850,
427407,
},
["Augúrio Elemental"] = {
424851,
},
["Majestade Colossal"] = {
424852,
},
["Tenacidade de Kalimdor"] = {
424853,
},
["Reciclagem do Sonho"] = {
424854,
425127,
},
["Sonhos Subterrâneos"] = {
424855,
},
["Suprimentos Empilhados às Pressas"] = {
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
["Verduras dos Sonhos Arejadas"] = {
424871,
},
["Remessa de Khaz'gorita"] = {
424876,
},
["Escargot com Tempero Triplo"] = {
424877,
},
["Estilhaça-terra"] = {
424879,
448218,
448220,
},
["Remessa de Pelegos"] = {
424881,
},
["Cart Ride Dummy Aura [DNT]"] = {
424882,
428805,
428806,
428807,
428815,
},
["Lança de Cipó"] = {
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
["Remessa de Pexilhas Douradas"] = {
424899,
},
["Spawn Spell - Monster Bunny 2 [DNT]"] = {
424900,
427034,
427207,
},
["Espiral Aprisionante Estrita"] = {
424902,
},
["Espeto Volátil"] = {
424903,
424908,
424909,
448195,
452161,
},
["Ente Querido"] = {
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
["Bomba de Chama Sombria"] = {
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
["Tigela de Sopa Nutritiva"] = {
424927,
},
["Riddle H Correct [DNT]"] = {
424929,
},
["Cosmetic Aura: FISH [DNT]"] = {
424938,
},
["Soltar Fruta"] = {
424942,
424943,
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
["Exército de Um Dragão"] = {
424955,
},
["Vela Encantada"] = {
424956,
438363,
},
["Esmagar a Realidade"] = {
424958,
425113,
451843,
451868,
},
["Espírito do Espinho"] = {
424965,
},
["Ventos da desSabedoria"] = {
424974,
},
["Táticas Oníricas"] = {
424975,
},
["Exaurida"] = {
424981,
},
["Proteção de Merithra"] = {
424985,
},
["Guirlanda Flamejante"] = {
424986,
},
["Nada"] = {
424987,
},
["[DNT]Mellek Energy"] = {
424995,
},
["[DNT]Mellek Power Bar Color"] = {
424996,
},
["Parar de Perseguir a Semente do Sonho"] = {
425000,
},
["Luar"] = {
425004,
425006,
},
["[DNT]Summon Light Zombie Ping"] = {
425019,
},
["Folha-de-sonho Restaurada"] = {
425023,
425024,
},
["Frenesi Imolador"] = {
425033,
425034,
},
["Em Busca de Aliados"] = {
425036,
},
["Impacto Urdido"] = {
425038,
425039,
426147,
426154,
},
["Salva Decompositora"] = {
425040,
448276,
},
["faerie knock up [DNT]"] = {
425041,
},
["Onda de Esporos"] = {
425042,
},
["Trégua de Velen"] = {
425046,
425049,
1240363,
},
["Gravidade Sombria"] = {
425048,
425052,
426160,
},
["Entusiasta dos Acalantos"] = {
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
["Batida Ensombrecida"] = {
425062,
},
["[DNT] 10.2.0 Mount Unlock - All Stages - 120 Hours"] = {
425064,
},
["Criar Cera"] = {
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
["Carregado por Q'onzu"] = {
425087,
},
["Resíduo da Chama Sombria"] = {
425093,
425368,
},
["Grant Kill Credit: Skip Riddles [DNT]"] = {
425097,
},
["[DNT] Send Event for Vyranoth to Fly"] = {
425104,
425105,
},
["Cara de Um, Bico do Outro"] = {
425109,
},
["Arremesso de Fruta"] = {
425115,
},
["Minha Vela!"] = {
425116,
438654,
},
["Salva de Sementes"] = {
425117,
425118,
},
["Expelir Cera"] = {
425123,
443872,
},
["Transform into sprite [DNT]"] = {
425125,
},
["Pena de Fada de Q'onzu"] = {
425126,
},
["Reciclado Recentemente"] = {
425128,
},
["Imagem do Intruso"] = {
425129,
},
["Cosmetic - Q'onzu Disappear [DNT]"] = {
425130,
},
["Chama Afim"] = {
425132,
425134,
425144,
},
["Devolver Elemento Resolvido"] = {
425135,
},
["Recriar Equipamento"] = {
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
["Rugido Galvanizante"] = {
425152,
},
["Marca Cruel"] = {
425154,
425180,
},
["Marca Irradiante"] = {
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
["Teleportar-me"] = {
425175,
},
["Estouro de Espinhos"] = {
425181,
},
["[DNT ]Moonkin Jump Cancel All"] = {
425192,
},
["Tear Floramenal"] = {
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
["Marcação do Local"] = {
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
["Estabilidade Desperta"] = {
425240,
425244,
425248,
426924,
426927,
426928,
},
["Fogo Instável"] = {
425241,
},
["Portal para o Sonho Esmeralda"] = {
425242,
},
["Floração do Sonho"] = {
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
},
["Coruja do Sono"] = {
425250,
},
["Contrato: Guardiões do Sonho"] = {
425263,
425305,
425306,
425308,
},
["Fel Effects [DNT]"] = {
425278,
},
["Postura da Faca e do Machado"] = {
425282,
},
["Postura da Espada e do Machado"] = {
425283,
},
["Criar Vela"] = {
425288,
425289,
},
["Sonhos Calcinados"] = {
425298,
425299,
},
["Fungibomba"] = {
425315,
425318,
425319,
},
["Exaurir Vela"] = {
425324,
425328,
428230,
443870,
},
["Fascinadraco Florescente"] = {
425338,
},
["[DNT] Dream Surge Diminishing Returns Reset"] = {
425342,
},
["Chama de Fyr'alath"] = {
425345,
428960,
428961,
429014,
430442,
431300,
431301,
431302,
},
["Raízes de Amirdrassil"] = {
425346,
432427,
432428,
},
["Bombomba!"] = {
425347,
},
["Time dos Sonhos"] = {
425360,
425361,
425362,
425389,
},
["Fogo Cauterizante"] = {
425363,
},
["Geração de Arvoroso"] = {
425369,
},
["[DNT] Sleepy Sheep Kill Credit"] = {
425371,
},
["Bote Piroclásmico"] = {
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
["Pulso Fulgurante"] = {
425381,
425384,
},
["[DNT] Give players stuff for Seed Planting"] = {
425383,
},
["[DNT] Rambleshire Training Aura"] = {
425387,
},
["Coração do Inferno"] = {
425388,
425390,
},
["Estouros Flamejantes"] = {
425392,
425395,
425396,
430040,
},
["Sopro Extintor"] = {
425394,
425459,
},
["Controle Remoto do B.I.D.U."] = {
425399,
428367,
430206,
430227,
},
["Espinhos Oníricos"] = {
425402,
425407,
},
["Guardian Despawn Ping [DNT]"] = {
425404,
425405,
},
["Espírito do Lobo Guardião"] = {
425406,
425408,
},
["[DNT] Channel to De-Energize Object"] = {
425409,
},
["[DNT] Teleport to superbloom"] = {
425411,
},
["Dracoleante do Gladiador Verdejante"] = {
425416,
},
["Cobertura de Resina"] = {
425420,
},
["Espírito da Pantera Guardiã"] = {
425426,
425427,
},
["Espírito Guardião Alado"] = {
425432,
425434,
},
["Ramos Virulentos"] = {
425437,
},
["[DNT] Abominable Crush Target Visual"] = {
425439,
},
["Espinhos Fulgurantes"] = {
425441,
425448,
426203,
426206,
426209,
},
["Sargento Quacz"] = {
425454,
},
["Tempestade de Pétalas"] = {
425455,
425456,
425457,
1259716,
},
["Coração Maculado"] = {
425461,
},
["Em Necessidade"] = {
425471,
},
["Bênção do Sonho"] = {
425478,
425479,
426309,
429709,
},
["Brasas Negras"] = {
425484,
426375,
},
["Cheiro Forte"] = {
425488,
},
["[DNT] Reveal Yourself!"] = {
425490,
},
["[DNT] Go away!"] = {
425491,
},
["Gorja Infernal"] = {
425492,
425494,
429672,
},
["Forma de Pato"] = {
425493,
},
["Encurralamento Agressivo"] = {
425495,
425496,
},
["Semente em Rápido Crescimento"] = {
425503,
},
["[DNT] Rambleshire Training Aura 2"] = {
425505,
},
["Brasas Mutiladas"] = {
425509,
},
["Idle Ping [DNT]"] = {
425511,
},
["Impacto Onírico"] = {
425516,
},
["[DNT] Spawn a Smelly"] = {
425523,
},
["Tempestade de Fogo Rodopiante"] = {
425527,
425530,
429707,
},
["Fadiga do Sonho"] = {
425531,
},
["Mensagem Urgente de Melsysra"] = {
425532,
},
["Mordida Férvida"] = {
425534,
},
["[DNT] Clean-up"] = {
425535,
},
["Frenesi Toupeira"] = {
425536,
},
["Trégua do Vento"] = {
425537,
425663,
},
["Planagem Veloz"] = {
425539,
},
["Impacto Onírico Pesado"] = {
425540,
},
["Maintain Aura: Melsysra [DNT]"] = {
425542,
},
["[DNT] Recently Smelled"] = {
425543,
},
["A Chama Sagrada"] = {
425544,
},
["Protective Ward [DNT]"] = {
425545,
},
["Abordado"] = {
425546,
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
["Mordisco Maldito"] = {
425561,
427929,
},
["[DNT] Ultimate Solve Warning"] = {
425566,
},
["Muralha de Ódio"] = {
425571,
},
["Bomba Flamejante"] = {
425576,
425592,
425602,
425607,
425652,
433135,
},
["Recolher Cera"] = {
425577,
},
["Presença Protetora"] = {
425579,
425707,
425849,
425850,
425851,
},
["[DNT] Summon Ice Patch"] = {
425583,
},
["Insígnia dos Guardiões do Sonho"] = {
425586,
425587,
425588,
425590,
429240,
},
["Impacto Noturno"] = {
425594,
},
["[DNT] Cosmetic - Runebear Wear Glasses"] = {
425599,
},
["Left Beam [DNT]"] = {
425605,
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
["Lançar Bombombas!"] = {
425641,
},
["[DNT] Get Bombs"] = {
425642,
},
["Raízes da Ruína"] = {
425648,
425659,
425660,
},
["Toxina de Plantíneo"] = {
425650,
425658,
},
["Pluma Caída"] = {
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
["Projétil de Açoite de Chama Sombria"] = {
425664,
},
["Totem Pronto!"] = {
425665,
},
["Remove Corpse"] = {
425666,
},
["Evocar Totem de Ruska"] = {
425667,
},
["Right Beam [DNT]"] = {
425670,
},
["Runes [DNT]"] = {
425675,
},
["Evocar Noitarra Esquivo"] = {
425678,
},
["Evocar Noitarra Bico-de-ferro Esquivo"] = {
425679,
},
["Evocar Somnigarra Esquivo"] = {
425680,
},
["Evocar Fuscocerdo Esquivo"] = {
425682,
},
["Evocar Fuscocerdo Coururzal Esquivo"] = {
425683,
},
["Evocar Sabre-do-sonho Esquivo"] = {
425684,
},
["Evocar Cervo da Clareira Esquivo"] = {
425687,
},
["Evocar Sabre-do-sonho Presa Lunar Esquivo"] = {
425688,
},
["Evocar Cervo da Clareira Casco Ligeiro Esquivo"] = {
425689,
},
["Berço da Natureza"] = {
425693,
},
["[DNT] Look Normal"] = {
425696,
},
["Dissolução de Saída e de Entrada do Sonho"] = {
425699,
},
["Rastreador de Eventos"] = {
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
["Açoite de Chama Sombria"] = {
425701,
},
["Rastreador"] = {
425702,
},
["Murro Arcano"] = {
425706,
},
["Furor Crescente"] = {
425709,
},
["Decomposição das Cinzas"] = {
425719,
425721,
},
["Spawn Crystals [DNT]"] = {
425731,
},
["Cansaço Extremo"] = {
425739,
},
["Sem Rumo no Escuro"] = {
425751,
},
["Fruta-do-dragão Iridescente em Conserva"] = {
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
["Dádiva da Fusão Sombria"] = {
425769,
425775,
},
["Sabedoria da Experiência"] = {
425770,
},
["Passar Fôlego Renovado para Barra De Ações"] = {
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
["Sombreador de Memória"] = {
425788,
},
["Evocar Courespeto Florescente Esquivo"] = {
425792,
},
["Mortalha do Protetor"] = {
425795,
},
["Evocar Clardião Verdejante Esquivo"] = {
425799,
},
["Inferno Engolfante"] = {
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
["Garrafa de Luz"] = {
425813,
},
["Summon Dark Entity [DNT]"] = {
425814,
},
["Pólen Fulgurante"] = {
425816,
},
["Seiva Flamejante"] = {
425819,
425820,
},
["Queimadura do Pólen"] = {
425821,
},
["A Escuridão se Aproxima"] = {
425825,
449667,
451026,
451032,
453859,
},
["Golpes em Fúria"] = {
425830,
},
["Base Transmurcada"] = {
425837,
},
["Essência Incandescente"] = {
425838,
426327,
430170,
},
["[DND] Summon Magical Monument"] = {
425839,
},
["Viagem de Barco - Esmaecimento"] = {
425840,
425981,
},
["[DND] Magical Murloc Monument"] = {
425843,
},
["Murkmorfose"] = {
425846,
},
["Sopro do Sonho"] = {
425847,
},
["Wave Phase [DNT]"] = {
425852,
},
["Spawn Wave 1 [DNT]"] = {
425855,
},
["Alimentar a Escuridão"] = {
425875,
},
["Flag Account Tracking Quest"] = {
425878,
},
["Inferno Perseguidor"] = {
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
["Crescimento Ignígero"] = {
425888,
425889,
425890,
428636,
430020,
},
["Runa Vantus: Rugirraiz"] = {
425896,
425905,
425917,
425925,
425934,
425943,
},
["Runa Vantus: Igira, a Cruel"] = {
425897,
425906,
425918,
425926,
425935,
425944,
},
["Runa Vantus: Volcoross"] = {
425898,
425907,
425919,
425927,
425936,
425945,
},
["Runa Vantus: Conselho dos Sonhos"] = {
425899,
425908,
425920,
425928,
425937,
425946,
},
["Runa Vantus: Larodar"] = {
425900,
425909,
425921,
425929,
},
["Runa Vantus: Tindral Sapiopresto"] = {
425901,
425912,
425923,
425932,
425941,
425948,
},
["Runa Vantus: Abrasante"] = {
425902,
425911,
425931,
425940,
425950,
425951,
},
["Runa Vantus: Fyrakk, o Fulgurante"] = {
425903,
425913,
425924,
425933,
425942,
425949,
},
["Runa Vantus: Nymue"] = {
425904,
425910,
425922,
425930,
},
["Runa Vantus: Amirdrassil, a Esperança Onírica"] = {
425914,
425915,
425916,
425954,
},
["Runa Vantus: Larodar, Guardião da Chama"] = {
425938,
425947,
},
["Runa Vantus: Nymue, Tecelão do Ciclo"] = {
425939,
},
["[DNT] Reverse cast ring visual"] = {
425952,
},
["Filhote Resgatado"] = {
425953,
428261,
},
["Dracoleante Sinuoso: Queixo Peludo"] = {
425958,
},
["Draco Asa Etérea da Gruta: Mandíbula Espinhenta"] = {
425959,
},
["Draco Asa Etérea da Gruta: Tentáculos no Queixo"] = {
425961,
},
["Livro do Aprimoramento"] = {
425968,
},
["Projétil Natural"] = {
425970,
},
["[DNT] I'm on a Bird"] = {
425976,
429421,
},
["[DNT] Ping Bird"] = {
425979,
},
["Galhardete da Lenda Verdejante"] = {
425994,
},
["Potencialização da Efemeridade Ecoada"] = {
425996,
},
["Explosivos Instáveis"] = {
425997,
425998,
425999,
},
["Sonolência do Botão-da-paz"] = {
426001,
},
["Cleansed Dream Spirit"] = {
426009,
},
["Ruptura Vital"] = {
426017,
426032,
426056,
429174,
},
["Tempos da Corrida: Carreira de Ysera"] = {
426026,
},
["Tempos da Corrida: Disparada Enfumaçada"] = {
426027,
},
["Tempos da Corrida: Ventura Verde"] = {
426028,
},
["Tempos da Corrida: Serpentina Praiana"] = {
426029,
},
["Tempos da Corrida: Copa das Copas"] = {
426030,
},
["Tempos da Corrida: Marcha Esmeralda"] = {
426031,
},
["Devaneio"] = {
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
["Velen Beam [DNT]"] = {
426058,
},
["Hatuun Beam [DNT]"] = {
426059,
},
["Azulu"] = {
426060,
},
["Aroma Tóxico"] = {
426071,
},
["Sir Waxbeard/Mole Copy Damage Aura [DNT]"] = {
426073,
},
["Marca da Coruja do Sono Dormente"] = {
426075,
},
["Aiding the Accord - Superbloom - Quest Complete [DNT]"] = {
426077,
},
["Aiding the Accord - Emerald Bounty - Quest Complete [DNT]"] = {
426078,
},
["Salva de Toxina"] = {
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
["Retorno da Lâmina"] = {
426113,
},
["Lâmina Curva"] = {
426114,
426253,
427430,
},
["[DNT] Sleepy Sheep Charged"] = {
426118,
},
["[DNT] Ping Ducks"] = {
426120,
436279,
},
["Teleporte: Despertar do Infinito"] = {
426121,
},
["Definir Mapa da Pedra-chave: Despertar do Infinito: Ruína de Galakrond"] = {
426122,
},
["Definir Mapa da Pedra-chave: Despertar do Infinito: Ascensão de Murozond"] = {
426123,
},
["[DNT] Weapon Visual Cosmetic Aura"] = {
426124,
},
["Luz Negra"] = {
426127,
426152,
},
["Teleporte: Trono das Marés"] = {
426132,
426464,
},
["Druid of the Flame - Flamethrower"] = {
426134,
},
["Escaravelho do Sonho"] = {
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
["Mente Paranoica"] = {
426145,
},
["Casconeiro"] = {
426148,
},
["[DNT] Face Dest Top Down"] = {
426151,
},
["Hera"] = {
426156,
},
["Memori"] = {
426168,
},
["Criar Cordão de Penas de Coruja do Sono"] = {
426169,
},
["Test Target Cover Spell"] = {
426170,
},
["Explosão Caótica"] = {
426171,
},
["Criar Marca da Coruja do Sono Dormente"] = {
426172,
},
["[DNT ]Play Conversation"] = {
426177,
},
["Furtando Penas Cautelosamente"] = {
426183,
},
["Pestana"] = {
426187,
},
["Chameguim"] = {
426193,
},
["Statue Shrine Visual"] = {
426204,
},
["Revivido Recentemente"] = {
426208,
465627,
},
["Fluxo de Vida"] = {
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
["Coalescência Fulgurante"] = {
426242,
426249,
426256,
431314,
431315,
},
["[DNT] Beckon Trigger"] = {
426248,
},
["Atualizador de Interação"] = {
426250,
},
["Stone Credit [DNT]"] = {
426255,
},
["Piropunhos"] = {
426259,
426260,
440627,
},
["Chama Incessante"] = {
426261,
426265,
440625,
},
["Devaneio Ígneo de Larodar"] = {
426262,
},
["Chi-Ji, a Garça Vermelha"] = {
426268,
437072,
437108,
},
["Barreira de Espinheiro"] = {
426269,
426297,
426382,
},
["Depenada Recententemente"] = {
426272,
},
["Marés de Kul Tiraz"] = {
426274,
},
["Mata-leão de Uma Mão"] = {
426275,
426277,
426278,
426619,
440490,
443781,
448026,
},
["Bênção Selvagem de Zandalar"] = {
426276,
},
["Sussurros da Nortúndria"] = {
426279,
},
["Luz dos Reinos do Leste"] = {
426280,
},
["Traços da Nascente da Noite"] = {
426281,
},
["Maestria em Especiarias Pandarianas"] = {
426282,
},
["Finalização Lesiva"] = {
426284,
},
["Fogo na Vegetação"] = {
426285,
426286,
426290,
426305,
},
["Ilusões de Grandeza de Abrasante"] = {
426288,
},
["Raiva Fulgurante"] = {
426289,
426306,
},
["Amarras-labareda"] = {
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
["Infecção do Caos"] = {
426308,
426314,
},
["Quintessência do Sonhar"] = {
426312,
},
["Kal'andu"] = {
426319,
},
["Espinheiras Restaurativas"] = {
426321,
},
["Espinheiras Revigorantes"] = {
426322,
},
["Elmo do Sonho Florescente"] = {
426332,
426386,
},
["Party Visible [DNT]"] = {
426333,
},
["Marca de Jubumbra"] = {
426335,
},
["Apagar!"] = {
426337,
426342,
},
["Pesadelo Cruel de Igira"] = {
426339,
},
["[DNT] Gossip Ping"] = {
426340,
},
["Fantasia Vilanesca de Tindral"] = {
426341,
},
["Pontisco"] = {
426343,
},
["Explosão Contida"] = {
426344,
},
["Saraivada de Cristais"] = {
426345,
449069,
449070,
},
["Mau Agouro"] = {
426352,
1217882,
1217902,
},
["Marca do Sabre-do-sonho Olho-afiado"] = {
426354,
},
["Cisquim"] = {
426355,
},
["Cochilete"] = {
426357,
},
["Tocha da Caverna de Ático"] = {
426360,
443037,
},
["TEST - Fast AI Cooldown Rate Totem"] = {
426363,
},
["Escuridão Gélida"] = {
426365,
},
["[dnt] spawn visuals"] = {
426367,
},
["Cutilada Chamanegra"] = {
426368,
426369,
426370,
426371,
426373,
426374,
426392,
},
["Meias Festivas"] = {
426377,
426379,
},
["Frasco de Perfume Descartado"] = {
426380,
},
["Examinar Caixote Suspeito"] = {
426381,
},
["[DNT] Toxic Visual"] = {
426383,
},
["Raízes Protetoras"] = {
426385,
},
["Arbusto Espinhoso Calcinante"] = {
426387,
427160,
},
["Sonho Adormecido"] = {
426388,
426603,
},
["Pólen Corrosivo"] = {
426390,
},
["Sonho Florescente"] = {
426391,
426409,
426411,
426412,
},
["Torchsnarl Target [DNT]"] = {
426395,
426396,
},
["Metamorfose Ígnea"] = {
426398,
429143,
},
["Explosão de Espinhos"] = {
426405,
},
["Teleporte: Floretérnia"] = {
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
["Projeção no Sonho"] = {
426425,
426430,
427282,
427284,
429712,
429722,
},
["Marca do Sabre-do-sonho Sempre-verde"] = {
426426,
},
["Portal Onírico"] = {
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
["Habitante da Chama"] = {
426431,
426486,
},
["Asas Ardentes"] = {
426432,
426480,
426481,
},
["Vínculo Verdejante"] = {
426434,
426468,
426474,
426552,
426554,
},
["[DNT] Rambleshire Durzan Interaction"] = {
426435,
},
["Kobold Lt Redução de Dano de Lt"] = {
426436,
},
["Cosmetic - Fire (with Sound) - Small"] = {
426437,
},
["Dissipação em Massa Aprimorada"] = {
426438,
},
["Marca do Somnigarra Zibelino"] = {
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
["Recuperação da Explosão de Espinhos"] = {
426450,
},
["Marca da Matriarca Somnigarra"] = {
426455,
},
["Marca do Somnigarra Vicejante"] = {
426457,
},
["Escama do Peixe-de-bigode Prismático"] = {
426459,
},
["Marca do Fuscocerdo Verdejante"] = {
426460,
},
["Amostra de Pelo de Fuscocerdo Polenfuso"] = {
426462,
},
["Marca do Noitarra Argiloso"] = {
426465,
},
["Q'onzu Cave Name Override [DNT]"] = {
426471,
},
["Marca do Noitarra Nevado"] = {
426473,
},
["Marca do Cervonírico Luxuriante"] = {
426475,
},
["Marca do Cervonírico Áureo"] = {
426476,
427956,
},
["Marca do Cervonírico Fumegante"] = {
426477,
},
["Pena da Coruja do Sono Fulgurante"] = {
426478,
},
["Marca do Runurso Hibernante"] = {
426483,
},
["Runa Sobrecarregada"] = {
426484,
},
["Garra Abençoada pela Lua"] = {
426485,
},
["[DNT] Tracking Quest: Draenei Heritage"] = {
426497,
},
["[DNT] Send Local Event"] = {
426499,
430757,
},
["Raízes Nodosas"] = {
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
["Teste de Duende do Fogo"] = {
426528,
},
["Conversa do Fogo"] = {
426531,
426533,
426538,
429067,
429083,
429496,
},
["Geração de Açoitadeira"] = {
426532,
},
["Tormento Calcinante"] = {
426535,
},
["Fuças"] = {
426539,
},
["Elmer"] = {
426540,
},
["Projétil Rúnico"] = {
426541,
},
["[DNT] Show Gossip Ping"] = {
426542,
},
["Abeto"] = {
426544,
},
["Junípero"] = {
426545,
},
["Teleport to Q'onzu [DNT]"] = {
426546,
},
["Espinheira Calcinante"] = {
426548,
426616,
426617,
},
["[DNT] Music Aura"] = {
426550,
},
["Sinais de Alerta"] = {
426555,
},
["Amostra Grátis!"] = {
426556,
},
["Hidromel Cinzagris"] = {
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
["Vínculo Efêmero"] = {
426563,
},
["EM CHAMAS!"] = {
426565,
},
["Peste da Natureza"] = {
426568,
},
["Dor de Lukou"] = {
426572,
},
["Encontrar Vínculo"] = {
426573,
},
["Cura da Muda"] = {
426575,
},
["Explosão Peçonhenta"] = {
426581,
},
["Segredo Atordoante"] = {
426588,
},
["Bile Glutônica"] = {
426590,
},
["Criação Sombria"] = {
426594,
},
["[DNT] Heart Fireworks"] = {
426610,
},
["[DNT]Fire Beam Area Trigger Check"] = {
426615,
},
["Ataque Rastejante"] = {
426618,
428291,
},
["Hologema Reserva"] = {
426620,
426621,
426622,
},
["Agradecimento da Muda"] = {
426624,
426631,
},
["Braço Forte"] = {
426628,
426632,
},
["[DNT] Face Dest Client Cast Spell Aura"] = {
426634,
},
["Fuga Romântica"] = {
426636,
},
["Fuga Empolgante"] = {
426637,
},
["Fuga Relaxante"] = {
426638,
},
["Muda de Arvoroso Fumegante"] = {
426642,
427177,
},
["[DNT] Flower Kill Credit"] = {
426646,
},
["Melhor amigo de Pip"] = {
426647,
},
["Cajado Canoro da Garça"] = {
426648,
},
["Fuga da Serra Gris"] = {
426654,
},
["Fogo-fátuo Prestativo"] = {
426658,
},
["Mandíbulas de Navalha"] = {
426659,
426660,
1241278,
},
["[DNT] Flower Cleanup"] = {
426661,
},
["[DNT] Flower Random Encounters"] = {
426665,
},
["Cogumelos Selvagens"] = {
426669,
429680,
},
["[DNT] Summon Norana Morninglight"] = {
426671,
},
["Melhor amigo de Urctos"] = {
426672,
},
["Mandíbula Elétrica"] = {
426673,
426675,
426681,
448002,
},
["Melhor amigo de Aerwynn"] = {
426676,
},
["Seta de Velachama"] = {
426677,
},
["Poste de Coruja"] = {
426679,
},
["Cortiça de Amirdrassil"] = {
426680,
},
["Kobold Lt Ping [DNT]"] = {
426682,
},
["Projétil Volátil"] = {
426684,
426685,
},
["Borrifo Volátil"] = {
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
["Bicho Curioso"] = {
426709,
427314,
},
["Não Era uma Flor!"] = {
426711,
},
["Trevas Desmoronantes"] = {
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
["Destruição Crescente"] = {
426725,
},
["Naz'jar Spiritmender Cosmetics"] = {
426728,
},
["Emblema do Guardião do Sonho"] = {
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
["Assistência de Masmorra"] = {
426756,
},
["Câmera Emprestada"] = {
426767,
426769,
},
["Tirar Foto"] = {
426772,
1256054,
1283401,
},
["Naz'jar Tempest Witch Cosmetics"] = {
426774,
},
["Decomposição Sombria"] = {
426787,
426793,
451101,
451102,
},
["Impacto da Anulação"] = {
426796,
426797,
426808,
426835,
1254900,
1254910,
1254927,
1266971,
},
["Panela Destruída"] = {
426799,
426856,
426857,
},
["10.2 Raid - Dream - Critter - Firelands Moth - JZM"] = {
426807,
},
["Esporos Replicantes"] = {
426809,
},
["Dádiva de Urctos"] = {
426810,
432329,
},
["Corrupção da Chama Sombria"] = {
426815,
},
["Flor Inofensiva"] = {
426817,
},
["PH.Melee spell"] = {
426818,
},
["Orbe Obscuro"] = {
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
["Ídolo de Serpente Enroscada"] = {
426827,
426840,
427056,
427057,
427058,
},
["Distância"] = {
426828,
426829,
426830,
},
["Foice de Pouso Santo"] = {
426838,
426839,
429417,
429419,
432470,
},
["Fusão Gélida"] = {
426845,
426846,
426849,
},
["Câmara de Ar"] = {
426853,
460685,
462053,
1246744,
},
["Salva da Natureza"] = {
426854,
428995,
},
["Carne Fumegante"] = {
426858,
},
["Fuga de Nagrand"] = {
426859,
},
["Void earth elemental Cosmetic"] = {
426862,
},
["Dissolução da Espalhachama"] = {
426864,
426867,
426868,
426870,
},
["Grande Pique"] = {
426875,
426876,
},
["Greenstone Stalactite (DNT)"] = {
426877,
},
["Porta-cera"] = {
426879,
426885,
},
["Conversão Umbrática"] = {
426880,
},
["[DNT] Gift Delivery"] = {
426881,
},
["Algibeira Rebrilhante de Brasões Oníricos do Draco"] = {
426882,
},
["Fuga de Feralas"] = {
426886,
},
["Devorador da Luz"] = {
426887,
},
["Segurando uma Vela"] = {
426892,
426896,
1217692,
},
["Caos Paralisante"] = {
426893,
426938,
426968,
},
["Espada na Mão"] = {
426899,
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
["Harmonização Recente com"] = {
426910,
},
["Carta na Mão"] = {
426915,
},
["Flores na Mão"] = {
426918,
443809,
},
["Ar Instável"] = {
426921,
},
["Livro dos Favores na Mão"] = {
426922,
},
["Lascas de Peixe"] = {
426934,
428109,
},
["[DNT] Summon Nae'dra"] = {
426935,
},
["Carteira Cintilante de Brasões Oníricos da Serpe"] = {
426937,
},
["Buquê Verde de Brasões Oníricos do Aspecto"] = {
426939,
},
["Massa de Cera"] = {
426941,
},
["Voo de Peixe"] = {
426948,
},
["Keep Battlefield Active [DNT]"] = {
426949,
},
["Dentro do Túnel Secreto"] = {
426954,
},
["Somnigarra da Maré Viva"] = {
426955,
},
["Transform: Invisible Stalker + ImmunePC/NPC"] = {
426957,
},
["Dissolver Pedras da Memória"] = {
426959,
426960,
431426,
},
["Evocar Grânulo Onírico"] = {
426961,
},
["Consumido pelo Fogo"] = {
426962,
426963,
429777,
429778,
429779,
429780,
429783,
429784,
},
["Algibeira de Brasões Oníricos do Draco"] = {
426966,
},
["Whisper"] = {
426970,
426971,
},
["Perturbação Espacial"] = {
426974,
426982,
},
["Brasas Fulgurantes"] = {
426991,
},
["Carregando um Barril de Vinho"] = {
427003,
},
["[DNT] Sword Trigger"] = {
427004,
},
["Guiando um Cãozinho"] = {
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
["Comando do Pip"] = {
427016,
},
["[DNT] Polymorph Bomb Blocker"] = {
427018,
},
["Barreira do Sonho"] = {
427021,
},
["Spawn Spell - Artifact Bunny 2[DNT]"] = {
427029,
},
["Enxame em Frenesi"] = {
427035,
},
["[DNT] Despawn Puppy"] = {
427039,
},
["Somnigarra Ocre"] = {
427041,
},
["Somnigarra Fofaneve"] = {
427043,
},
["Totem do Vento de Ruska"] = {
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
["[DNT] Ping Current Target"] = {
427060,
},
["Ankh da Reencarnação"] = {
427064,
427071,
443858,
443988,
},
["Abraço de Fyr'alath"] = {
427075,
},
["[DNT]Dream Ephemera Infusion Kill Credit"] = {
427077,
},
["Quartzo Estalante"] = {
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
["Ronc"] = {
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
["Remessa de Gemas Raras"] = {
427109,
},
["Ata-sonhos, Tear do Grande Ciclo"] = {
427110,
},
["Remessa de Diamantes"] = {
427111,
},
["Teia de Sonhos"] = {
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
["Xena, o Peixe-de-bigode Fantástico"] = {
427125,
427126,
},
["Indumentária: Vestuário Exterior Elegante do Dragão Verde"] = {
427129,
},
["Essência de Peixe-lua"] = {
427130,
},
["Conexão"] = {
427132,
427133,
430366,
1237007,
},
["Essência de Peixe-sol"] = {
427134,
},
["Harmonização do Pescador"] = {
427145,
},
["[DNT] Sitting and Fishing"] = {
427146,
},
["Potencialização Radiante"] = {
427147,
427148,
},
["Potencialização Aterrorizante"] = {
427153,
427154,
},
["A Escuridão"] = {
427155,
427156,
473435,
},
["Chamar Cria das Trevas"] = {
427157,
427158,
},
["Metamorfose: Dente-de-sabre"] = {
427159,
},
["Ligação da Essência"] = {
427161,
427206,
},
["Metamorfose: Ohuna"] = {
427162,
},
["Canalizar Luz"] = {
427167,
1243706,
1243714,
1243718,
1243724,
1243735,
1252131,
1252160,
},
["Metamorfose: Tartalisca"] = {
427169,
},
["L1 Credit [DNT]"] = {
427171,
},
["Experimentação Selvagem"] = {
427174,
},
["Crystal Beams [DNT]"] = {
427178,
},
["Mistura"] = {
427179,
464885,
464887,
464889,
},
["Medo das Trevas"] = {
427180,
},
["Imbuir Mojo na Rush'kah"] = {
427181,
},
["Thunder Clap Visual Mod"] = {
427183,
},
["Pedra do Alquimista Algari"] = {
427185,
432421,
},
["Poder Potencializado"] = {
427187,
427192,
},
["Erupção Coleante"] = {
427197,
427201,
427204,
429184,
},
["[DNT] Charging Up That Hill Ending"] = {
427198,
},
["Ventos Vigorosos"] = {
427200,
427202,
427203,
},
["Definir Energia como 50%"] = {
427210,
},
["Chamas Eviscerantes"] = {
427211,
},
["Neutralizar Misturas"] = {
427214,
},
["Grilhões do Sonho"] = {
427215,
},
["Delíria"] = {
427222,
},
["Saraivada de Setas de Cinzas"] = {
427223,
427225,
},
["Garrant"] = {
427224,
},
["Cervostar"] = {
427226,
},
["Totem da Terra de Ruska"] = {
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
["Substitui Morte por Afogamento (Depois Congelar)"] = {
427239,
},
["[DNT] Intermission Teleport"] = {
427243,
427244,
},
["Punho Fúngico"] = {
427245,
1264111,
1264124,
1264132,
1264169,
},
["[DNT] Platform Portal Visual"] = {
427246,
},
["Conteúdo do Carrinho de Comida"] = {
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
["Pulo!"] = {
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
["Rasga-sonhos Cruel"] = {
427265,
},
["Proteção da Serpente Esmeralda"] = {
427266,
},
["Gargantilha Ouroboreal"] = {
427267,
},
["Proteção da Serpente Rubi"] = {
427268,
},
["Raiva de Raszageth"] = {
427270,
},
["Chama Gêmea"] = {
427271,
427276,
1265979,
1265980,
1265991,
},
["[DNT] Durzan Guardian"] = {
427281,
},
["Brasa Dimensional"] = {
427285,
460805,
},
["Cama de Folhas Improvisada"] = {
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
["Surto de Chamas"] = {
427297,
427298,
427311,
427544,
427547,
},
["[DNT] Platform Area Trigger Creation"] = {
427301,
434637,
434638,
},
["Visão de Vergônteo"] = {
427303,
},
["Portais do Caos"] = {
427315,
},
["[DNT] Conversation Visible"] = {
427320,
},
["Bombardeio Carregado"] = {
427323,
427325,
427331,
427332,
432595,
432605,
},
["Caçador Algoblin"] = {
427326,
},
["Um Fungo entre Nós"] = {
427328,
},
["Spirit Return [DNT]"] = {
427340,
430941,
},
["Sonho Projetado"] = {
427349,
427358,
},
["Ignorar"] = {
427355,
436736,
465239,
},
["Travessia da Lavesfera"] = {
427371,
},
["Posando para Foto"] = {
427375,
},
["Cicatrizes Sombrias"] = {
427378,
460135,
},
["Orbe Obscuro Potencializado"] = {
427379,
450857,
},
["[DNT] Spellvis for Drakonid Brush 01"] = {
427380,
},
["Cogumelo Bitelo"] = {
427381,
},
["Indumentária: Ornamentos do Zelote Escarlate"] = {
427383,
},
["Nada de Sorrir"] = {
427385,
},
["Flancos"] = {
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
["Esmagamento Crepitante"] = {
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
["Fusão à Sombra"] = {
427411,
427442,
},
["[DNT] Flower Gift Kill Credit"] = {
427412,
},
["Oposição Férvida"] = {
427413,
},
["Impacto Extintor"] = {
427415,
427416,
428997,
429000,
},
["[DNT] Dump Gifts"] = {
427418,
},
["À Caça de Comida"] = {
427428,
427454,
427457,
},
["Bolsa de Brasões Oníricos do Dragonetinho Nascente"] = {
427431,
},
["Unguento Refrescante Adaptativo"] = {
427434,
},
["Pelo-rútilo Carmesim"] = {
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
["Orientação da Luz"] = {
427445,
},
["Gosma Solidificada"] = {
427451,
427452,
427674,
},
["Despertar Gosma"] = {
427456,
429344,
},
["Florada Tóxica"] = {
427459,
427460,
},
["Carteira de Brasões Oníricos da Serpe"] = {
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
["Fúria Torrencial"] = {
427498,
427500,
},
["Spawn Spell - Repeatable -  Monster Bunny 1 [DNT]"] = {
427503,
},
["Fúria Terrestre"] = {
427508,
427509,
},
["Carga Nóxia"] = {
427510,
427511,
427512,
428477,
428478,
},
["Descarga Nóxia"] = {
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
["Amor Próprio"] = {
427521,
},
["Acepipe"] = {
427522,
428639,
428654,
428657,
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
["Mamito"] = {
427546,
},
["Sombra dos Loas"] = {
427548,
},
["Imaginasa"] = {
427549,
},
["[DNT] Check Self Care Credit"] = {
427550,
},
["[DNT]Area Aura"] = {
427551,
},
["Pouso Brusco"] = {
427554,
1313317,
1313319,
},
["[DNT] Sparkles"] = {
427561,
430983,
},
["Rachadura Borbulhante"] = {
427563,
427565,
427672,
},
["Fuga do Lago"] = {
427568,
},
["Aura Periodic Talk>Laugh (STRINGID target) [DNT]"] = {
427570,
448288,
},
["Ritual de Prova dos Loas"] = {
427573,
},
["Ritual Done [DNT]"] = {
427575,
},
["[DNT] Training Dummy Credit Aura"] = {
427582,
},
["Raiva Impávida"] = {
427585,
427590,
427591,
},
["Erupção de Escombros"] = {
427588,
427589,
427593,
427594,
427595,
},
["Selo da Fúria da Luz"] = {
427596,
427597,
},
["WAShovelLoop Channel"] = {
427598,
},
["Mount Mana Ray [DNT]"] = {
427600,
},
["Time dos Sonhos, em Formação"] = {
427604,
427605,
427606,
427607,
},
["Faction Override [DNT]"] = {
427608,
},
["Ampola Cheia"] = {
427610,
427615,
427617,
427618,
427619,
427620,
},
["Totem do Fogo de Ruska"] = {
427611,
427613,
428523,
428525,
428541,
},
["Barragem Energizada"] = {
427616,
429987,
},
["[DNT] Flower Crown"] = {
427624,
},
["Taxi Follower [DNT]"] = {
427636,
},
["Muque do Gorila"] = {
427638,
427666,
},
["Inércia"] = {
427640,
427641,
1215159,
},
["Esmagamento Primal"] = {
427656,
427657,
427658,
427659,
427660,
},
["Onda de Choque Supurante"] = {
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
["Relaxando"] = {
427679,
1298312,
},
["[DNT] Relax Kill Credit"] = {
427680,
428423,
},
["Onda de Impacto Abrasadora"] = {
427681,
},
["Wrathionzinho"] = {
427682,
},
["Reino da Tirania"] = {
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
["Pelagem de Cascalho"] = {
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
["Peguei Flores!"] = {
427701,
},
["Spawn Spell - Tutorial - Monster Bunny [DNT]"] = {
427704,
},
["Health Drain (DNT)"] = {
427705,
1217575,
},
["Correntes Fatais"] = {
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
["Salatranse"] = {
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
["Lembrança Roubada"] = {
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
["Surto do Inverno"] = {
427759,
427760,
427761,
427762,
427763,
},
["Gêiseres"] = {
427771,
},
["Uma Chama Interior"] = {
427775,
427918,
1224451,
},
["Dança Defletora"] = {
427776,
427901,
},
["Arraia de Mana Furacórdio"] = {
427777,
},
["[DNT] Heart Visuals"] = {
427778,
428645,
},
["Olhos Só para Você"] = {
427779,
},
["Evoca um Modulador de Simulação de Encontro"] = {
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
["Nunca Desista"] = {
427794,
},
["Fúria do Sonho"] = {
427795,
},
["Fígado de Javali Extremamente Raro de Perfeição Imaculadas"] = {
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
["Combinar as Ampolas"] = {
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
["Chama Disfarçada"] = {
427821,
},
["[DNT] Spellvis for Painter's Palette 01"] = {
427822,
},
["Julgamento Entrópico"] = {
427823,
427828,
427852,
427854,
},
["Estilhaço de Sarguerita"] = {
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
["Potencializar Imunidade"] = {
427836,
},
["Engrenangue"] = {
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
["Esporos Reativos"] = {
427842,
},
["[DNT] Boar Liver Scenario Marker"] = {
427843,
},
["Luar Coalescido"] = {
427844,
},
["[DNT] Reveal Clues"] = {
427847,
},
["Elmo Roubado"] = {
427849,
},
["[DNT] Technoscrying - WQ"] = {
427850,
},
["Crystal Visible [DNT]"] = {
427855,
},
["Caos Descontrolado"] = {
427865,
427869,
},
["Caos Exposto"] = {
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
["Ventilar a Forja"] = {
427894,
},
["Tempestade de Setas de Cinzas"] = {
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
["Pip Copia"] = {
427925,
427926,
427927,
},
["Crystal Location [DNT]"] = {
427935,
},
["Item 1 - Aplicar/Manter Aura"] = {
427936,
},
["10.2.5 AA Dowsing - Item 1 - 2. Summon"] = {
427937,
},
["Envenenamento"] = {
427938,
1265510,
1265516,
1265518,
1265520,
1265521,
1265522,
},
["Criadores de Traquinagem de Lunamora"] = {
427939,
},
["Item 2 - Aplicar/Manter Aura"] = {
427941,
},
["10.2.5 AA Dowsing - Item 2 - 2. Summon"] = {
427942,
},
["Item 3 - Aplicar/Manter Aura"] = {
427943,
},
["10.2.5 AA Dowsing - Item 3 - 2. Summon"] = {
427944,
},
["Primeira Luz"] = {
427946,
},
["Miasma Lúcido"] = {
427949,
428012,
428474,
},
["Selo das Chamas"] = {
427950,
427951,
427952,
1230657,
1230658,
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
["Vínculo Fulgurante"] = {
427964,
},
["Reveal Felspreaders [DNT]"] = {
427965,
},
["Investigação com Garrafuso"] = {
427966,
427967,
430204,
430205,
},
["Patuá de Kevo ya Siti"] = {
427968,
},
["Canalização de Raio Ígneo"] = {
427970,
427988,
},
["Evocar Zapos"] = {
427972,
427973,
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
["Sinalizador Sentinela"] = {
427993,
433949,
},
["Zapoeiros Crepitantes"] = {
427995,
},
["[DNT] Hakkar Scenario Marker"] = {
427997,
},
["[DNT] Prototype - Attack 02"] = {
427998,
},
["Fonte"] = {
428001,
},
["Entra no Salão do Despertar"] = {
428002,
459284,
},
["Escaravelho de Cobre Adornado"] = {
428005,
},
["Chamar Romuul"] = {
428007,
428008,
431236,
},
["Disparo de Luz"] = {
428011,
448158,
452204,
452206,
1264696,
},
["Incógnitro, o Ciclovil Indecifrável"] = {
428013,
},
["Marcha dos Zapos"] = {
428015,
428016,
},
["Sai do Salão do Despertar"] = {
428017,
},
["Fio de Poder"] = {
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
["Marca do Somnigarra Boreal"] = {
428045,
},
["Orbe Chocante"] = {
428046,
428048,
},
["Zapo no papo"] = {
428049,
},
["Marca do Somnigarra Auroral"] = {
428050,
},
["Escaravelho Régio Dourado"] = {
428060,
},
["Escaravelho de Safira Adornado"] = {
428062,
},
["Escaravelho de Jade Adornado"] = {
428065,
},
["Urro Subjugante"] = {
428066,
},
["Motobrasa Forjada em Ódio"] = {
428067,
},
["Mortecicleta do Fogo do Caos"] = {
428068,
1231057,
},
["Aparecer/Sumir"] = {
428070,
},
["Golpes da Tormenta"] = {
428071,
428078,
},
["[DNT] Dream Ephemera Reset"] = {
428073,
},
["Indumentária: Fardo da Justiça Implacável"] = {
428081,
},
["Fusão Glacial"] = {
428082,
428083,
428084,
},
["[DNT] Southshore vs Tarren Mill Scenario Marker"] = {
428085,
},
["Investida com Salto Murloc"] = {
428087,
428107,
},
["Heritage Troll 1st Pass Info Dump [DNT]"] = {
428091,
428093,
},
["Brasão Onírico do Dragonetinho"] = {
428095,
},
["[DNT] Fish 1 Ridden"] = {
428098,
},
["[DNT] Guardian: Scenario Summon"] = {
428099,
},
["Puxando..."] = {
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
["Lanchinho de Nae'dra"] = {
428110,
},
["Poça d'Água"] = {
428114,
},
["Self - Reward World Text [DNT] + Cooldown"] = {
428115,
},
["Cera Ilimitada"] = {
428117,
},
["[DNT] Prototype - Minus Attack"] = {
428118,
},
["Indumentária: Kit do Rastreador Errante"] = {
428119,
},
["Canhão de Lava"] = {
428120,
429114,
449129,
449130,
449167,
449169,
},
["Medalha da Honra Gloriosa"] = {
428121,
432165,
},
["Lente Feéria"] = {
428124,
},
["Camuflado."] = {
428125,
},
["[DNT] Bomb Credit"] = {
428127,
},
["[DNT] Spellvis for Dragon Sign Placard 01"] = {
428129,
},
["Batida Troante"] = {
428130,
},
["[DNT] Prototype - Attack 03"] = {
428136,
},
["Compressão Espacial"] = {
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
["Colisão em Baixa Velocidade"] = {
428147,
428152,
428156,
428157,
428159,
428163,
},
["Runa de Grilhão de Sombra Revolvente"] = {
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
["Sufocando."] = {
428168,
},
["[DNT] Scalding Mornbrew Scenario Marker"] = {
428176,
},
["Infestação Crescente"] = {
428177,
},
["Afinidade Instável"] = {
428179,
},
["Rabo-de-galo Escaldante"] = {
428180,
429916,
455019,
},
["Tempestade Omni"] = {
428181,
428197,
428198,
428199,
},
["[DNT] Summon Spiders"] = {
428185,
},
["Estouro de Aranhas"] = {
428186,
428187,
},
["Areias do Desate"] = {
428188,
428191,
436523,
436524,
},
["Ícone de Mueh'zala"] = {
428189,
},
["Chamar Lilian"] = {
428190,
},
["Mueh'zala's Icon [Remove] [DNT]"] = {
428192,
},
["[DNT] Q'onzu Revert Transformation"] = {
428193,
},
["Rédeas de Anu'relos, Guia das Chamas"] = {
428195,
},
["Rabo-de-galo Impactante"] = {
428196,
},
["Cântico da Sucata"] = {
428202,
428204,
428212,
428213,
428242,
428670,
430016,
430017,
},
["Aniquilação Aracnídea"] = {
428203,
},
["Imagem Esporífica"] = {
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
["Evocar Orbes"] = {
428215,
428217,
428870,
428875,
},
["Lilian está Seguindo"] = {
428216,
},
["Indumentária: Armadura de Placa do Quebra-draco"] = {
428218,
},
["Aura de Queimadura Anímica"] = {
428219,
428245,
},
["[DNT] Summon Daughter Validate"] = {
428220,
},
["Indumentária: Armadura de Placa do Guardescama"] = {
428222,
},
["Santuário da Vela"] = {
428225,
},
["Cicatrizes do Sofrimento"] = {
428232,
},
["Indumentária: Armadura de Malha do Quebra-draco"] = {
428234,
},
["Indumentária: Armadura de Malha do Guardescama"] = {
428236,
},
["Exaustores"] = {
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
["Indumentária: Armadura de Couro do Quebra-draco"] = {
428240,
},
["Pelego de Demônio"] = {
428241,
432671,
},
["[DNT] Summon Scalding Mornbrew Keg"] = {
428244,
},
["Indumentária: Armadura de Couro do Guardescama"] = {
428246,
},
["Indumentária: Armadura de Tecido do Quebra-draco"] = {
428247,
},
["Indumentária: Armadura de Tecido do Guardescama"] = {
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
["Cabo de Chupeta da Expedição"] = {
428256,
},
["Arsenal: Martelo Cravado do Quebra-draco"] = {
428259,
428262,
},
["Arsenal: Clavada do Quebra-draco"] = {
428260,
},
["Arsenal: Faca do Quebra-draco"] = {
428264,
},
["Arsenal: Glaive de Guerra do Quebra-draco"] = {
428265,
},
["Macetrilhos Desonestos"] = {
428268,
429093,
429138,
442334,
},
["Remodelar"] = {
428269,
},
["Arsenal: Machado do Quebra-draco"] = {
428270,
},
["Arsenal: Escudo do Quebra-draco"] = {
428272,
},
["Ressonância Urdida"] = {
428273,
},
["Arsenal: Arma de Haste do Quebra-draco"] = {
428274,
},
["Arsenal: Montante do Quebra-draco"] = {
428275,
},
["Arsenal: Báculo do Quebra-draco"] = {
428277,
},
["Diminuição Progressiva de Reinício de Plantar Semente"] = {
428280,
},
["Próprio - Diminuição Progressiva de Reinício de Plantar Semente"] = {
428282,
},
["Tutorial - Started Q02 [DNT]"] = {
428284,
},
["Arsenal: Mão secundária do Quebra-draco"] = {
428286,
},
["Arsenal: Varinha do Quebra-draco"] = {
428287,
},
["Accompanied by Vyranoth [dnt]"] = {
428288,
428290,
},
["Arsenal: Pistola do Quebra-draco"] = {
428289,
},
["Otimizar Seleção"] = {
428292,
},
["Rajada de Tridente"] = {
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
["Arsenal: Pistola do Guardescama"] = {
428301,
},
["Arsenal: Varinha do Guardescama"] = {
428302,
},
["[DNT] Spellvis for Djaradin - Brittle Leather 01"] = {
428303,
},
["Arsenal: Mão Secundária do Guardescama"] = {
428305,
},
["Arsenal: Báculo do Guardescama"] = {
428306,
},
["[DNT] Spellvis for Djaradin - Dessicated Scroll 01"] = {
428307,
},
["Arsenal: Montante do Guardescama"] = {
428308,
},
["[DNT] Spellvis for Djaradin - Necklace 01"] = {
428310,
},
["Arsenal: Arma de Haste do Guardescama"] = {
428311,
},
["[DNT] Spellvis for Djaradin - Amulet 01"] = {
428312,
},
["Arsenal: Escudo do Guardescama"] = {
428313,
},
["Accompanied by Vyranoth Cancel  [dnt]"] = {
428314,
},
["Arsenal: Machado do Guardescama"] = {
428315,
},
["[DNT] Spellvis for Djaradin - Trinket 01"] = {
428317,
},
["Arsenal: Glaive de Guerra do Guardescama"] = {
428318,
},
["Arsenal: Adaga do Guardescama"] = {
428319,
},
["[DNT] Leper Gnomes Scenario Marker"] = {
428320,
},
["Arsenal: Maça do Guardescama"] = {
428321,
},
["Arsenal: Clava do Guardescama"] = {
428322,
},
["Arsenal: Espada Curta do Guardescama"] = {
428323,
},
["[DNT] Cancel Order Up"] = {
428325,
},
["[DND] Altar Spawn In Effect"] = {
428330,
},
["Evocar Gnomos Leprosos"] = {
428333,
428335,
},
["Ferroada Incandescente"] = {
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
["Garras Incandescentes"] = {
428345,
},
["Evocar Chefe da Tinta"] = {
428346,
428347,
428348,
428349,
428356,
428357,
428590,
},
["Invocação Vil"] = {
428351,
},
["Pisão Fusionante"] = {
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
["Tormenta Concentrada"] = {
428374,
428375,
428376,
},
["Pontapé!"] = {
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
["Vela Roubada"] = {
428379,
453791,
},
["Kill Credit to Tap List - Prophet [DNT]"] = {
428385,
},
["Compasso Aterrorizante"] = {
428387,
428389,
},
["Prepare to Trigger FBB [DNT]"] = {
428390,
},
["Generic - Cannot Follow Player"] = {
428391,
},
["Reconstituição Detestável"] = {
428394,
},
["Barragem Borrante"] = {
428399,
428401,
428405,
428406,
428407,
},
["Núcleo Explosivo"] = {
428400,
1251837,
1251845,
},
["Limoso"] = {
428403,
428531,
},
["Escuridão Borrante"] = {
428404,
},
["Channel: Ancient Channel Green Magic [DNT]"] = {
428408,
},
["Evocar Tesouro"] = {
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
["É Hora do Sopapo!"] = {
428412,
},
["Pilequinho Borbulhante"] = {
428413,
428414,
},
["Visão dos Auchenai"] = {
428417,
430922,
},
["[DNT] Research - Site 02 - Aura"] = {
428419,
},
["Fui Pescar"] = {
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
["Bandagem do Trilha-tempo"] = {
428448,
},
["[DNT] Get Plagued"] = {
428449,
},
["Presença Infernal"] = {
428453,
428455,
},
["Arsenal: Martelos da Tempestade do Cavalgaventos"] = {
428460,
},
["Cancel All Candles [DNT]"] = {
428467,
430876,
},
["Dizimação Desperta"] = {
428471,
},
["Wind Tunnel Visual [DNT]"] = {
428475,
},
["Wind Cower Visual [DNT]"] = {
428476,
},
["Vulnerabilidade Lúcida"] = {
428479,
},
["Execução Arrebatadora"] = {
428486,
428487,
428488,
},
["Disposição Caótica"] = {
428492,
428493,
},
["[DNT] Rose Buff"] = {
428494,
},
["Rosa do Romance"] = {
428495,
},
["[DNT] Teleport to Scenario"] = {
428496,
433190,
465496,
},
["Crescente Fulgurante"] = {
428508,
428519,
428520,
428535,
},
["Ingredient A Visual"] = {
428509,
},
["Sombra Pulsante"] = {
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
["Ritual Diabólico"] = {
428514,
470479,
},
["Almas Fendidas"] = {
428517,
},
["Segredos do Conventículo"] = {
428518,
},
["Arte Demoníaca: Lorde Supremo"] = {
428524,
},
["Impacto de Tinta"] = {
428526,
},
["Shadow Aura (DNT)"] = {
428529,
},
["Cuspe de Lodo"] = {
428530,
470277,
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
["Verificador de Combate"] = {
428539,
437423,
1249144,
},
["[DNT] Mythic Add Energy Controller"] = {
428543,
},
["Arvorosos da Lua"] = {
428544,
},
["Sismosense"] = {
428546,
428551,
429264,
429276,
431696,
},
["Cubo de Sucata"] = {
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
["Signos Iluminados"] = {
428557,
428595,
},
["Tiki Mask Visual"] = {
428559,
},
["Lançar Banquete"] = {
428562,
},
["Impregnação de Chamas"] = {
428564,
428566,
},
["Evocar Mãe do Caos"] = {
428565,
},
["Evocar Lorde Supremo"] = {
428571,
},
["Lançar Caçada"] = {
428573,
},
["Lançar Cerco"] = {
428574,
},
["Lançar MM"] = {
428575,
},
["Lançar Câmaras"] = {
428576,
},
["Lançar Pesquisadores"] = {
428578,
},
["Lançar Busca Farejante"] = {
428579,
},
["Lançar Impregnação"] = {
428580,
},
["Lançar Fenda Temporal"] = {
428581,
},
["Lançar Surto Onírico"] = {
428582,
},
["Lançar Superflorada"] = {
428583,
},
["Lançar Dádiva Esmeralda"] = {
428584,
},
["[DNT] Green Hills Scenario Marker"] = {
428585,
},
["Fel Spreader Decal [DNT]"] = {
428586,
},
["Eco de Nihilam"] = {
428587,
},
["Som Irritante"] = {
428588,
},
["Sparring Aura: Attack2H [DNT] - interruptable"] = {
428592,
},
["Attack2H>CombatWound - interruptable"] = {
428593,
},
["Dilúvio de Escória"] = {
428594,
428616,
428617,
428618,
428619,
428632,
},
["Lançamento do Recuo"] = {
428599,
},
["Chama Ascendente"] = {
428603,
},
["Vida pela Glaive"] = {
428607,
428608,
},
["[DNT] Hold Camera"] = {
428614,
471546,
},
["Tinta Torrente"] = {
428621,
428627,
428809,
},
["Pena da Lua Vermelha de Fumaça"] = {
428622,
},
["Feixe de Crescimento Envolvente"] = {
428624,
},
["Stormrider Ping <DNT>"] = {
428630,
},
["[DNT] Giant Robo Rust"] = {
428635,
},
["Vestindo Rush'kah"] = {
428638,
448177,
},
["Bem-estar"] = {
428643,
},
["Sai dos Salões do Despertar"] = {
428649,
},
["Reação Calcinante"] = {
428650,
},
["Frenesi do Chocolate"] = {
428653,
},
["Suquinho"] = {
428656,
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
["Revelação de Agouros"] = {
428667,
},
["Fluxo Purificante"] = {
428668,
428672,
428674,
428694,
429332,
431368,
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
["Arsenal: Lâminas do Templo Sussurrante"] = {
428681,
},
["Event if Gilneas Reclaim Q3a/b Both Accepted [DNT]"] = {
428684,
},
["Respingo de Chama"] = {
428689,
},
["Bolha de Ar"] = {
428690,
430239,
465541,
1306514,
1306516,
},
["Jogar Fruta-do-sono"] = {
428702,
},
["A Máquina Chama"] = {
428704,
},
["[DNT]Create Mini-Boss Location"] = {
428705,
1226845,
1226846,
},
["Martelo Ígneo"] = {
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
["Anel de Erva"] = {
428725,
},
["Objective 2- Step 3 Event [DNT]"] = {
428727,
},
["Weed Ring Attacker Ping"] = {
428729,
},
["Harmonia do Bosque"] = {
428731,
428735,
428737,
},
["Indumentária: Herança dos Draeneis"] = {
428734,
1270287,
},
["Cinzal do Companheirismo"] = {
428736,
},
["Indumentária: Lembranças Adicionais de Telhamat"] = {
428742,
},
["Indumentária: Lembranças Adicionais de Embaaris Perdidos"] = {
428744,
},
["Indumentária: Resistência do Templo Telhamat"] = {
428745,
},
["Cria das Chamas"] = {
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
["Montar no Bloco"] = {
428760,
},
["Bomba de Penas"] = {
428765,
428766,
428767,
428770,
},
["Contas de Oração Divinas"] = {
428768,
},
["Ajudando o Acordo Aceita"] = {
428772,
},
["Uninteractible Dummy Spell"] = {
428777,
428778,
},
["Dragonete Resgatado"] = {
428781,
},
["Couraça do Escaravelho"] = {
428788,
},
["Suprimentos de Arqueologia"] = {
428790,
},
["Giganterizador"] = {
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
["Pingente do Tempo"] = {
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
["Somnigarras Dançantes"] = {
428814,
428883,
},
["Rosa da Amizade"] = {
428817,
},
["Generic Hint"] = {
428821,
},
["Erupção Verdejante"] = {
428822,
428823,
428825,
428834,
},
["Dancing Dreamtalon Kits Summon 1 N[DNT]"] = {
428824,
},
["Rosa da Pureza"] = {
428826,
},
["Rosa da Alegria"] = {
428827,
},
["Aterramento"] = {
428829,
428852,
428854,
428860,
443957,
1233239,
},
["Rosa da Independência"] = {
428830,
},
["Rosa dos Sonhos Realizados"] = {
428831,
},
["Rosa da Tragédia"] = {
428832,
},
["[DNT]Make the Kits Dance"] = {
428833,
},
["[DNT] Licking Salt"] = {
428835,
},
["Poder da Natureza"] = {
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
["Rugido Pútrido"] = {
428868,
},
["Ativar a Ventilação"] = {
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
["Arrebentar Rocha"] = {
428879,
},
["Supressão de Aterramento"] = {
428880,
},
["[DNT] Summon Tiger"] = {
428882,
},
["Tempestade de Estilhaços"] = {
428884,
},
["Entrega de Artefato para Zenata!"] = {
428891,
},
["Golpe Quebra-pedra"] = {
428894,
},
["Devastação Cinzenta"] = {
428896,
428901,
428902,
428904,
},
["Forsaken Attack [DNT]"] = {
428897,
},
["Baú Onírico da Brotação"] = {
428903,
},
["Baú Onírico em Botão"] = {
428905,
},
["Baú Onírico Florescente"] = {
428906,
},
["Página Leiloada"] = {
428910,
},
["Círculos Cinzelados por Almas"] = {
428911,
},
["Desenredamento"] = {
428913,
428974,
428977,
428979,
},
["[DNT] Apply Costume"] = {
428923,
471666,
},
["Constrição Tentacular"] = {
428926,
428939,
428942,
},
["Leilão em Massa"] = {
428928,
428978,
428981,
},
["Partida da Superflorada"] = {
428931,
},
["Premonição da Percepção"] = {
428933,
438734,
},
["Premonição da Consolação"] = {
428934,
438854,
443526,
459971,
},
["Cosmetic - Holy Precast and Holy Flash Cast [DNT]"] = {
428945,
},
["Corda de Segurança com Defeito"] = {
428947,
},
["Florescer Vibrante"] = {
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
["Vultos Chamanegra"] = {
428954,
430441,
},
["[DNT] Sprucecrown Beam"] = {
428955,
},
["Provação Derretida"] = {
428962,
428963,
428964,
},
["Manopla Sombria"] = {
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
["Vegetação Cruel"] = {
428987,
428992,
},
["Elemental Death [DNT]"] = {
428990,
},
["Saquear Página"] = {
429004,
},
["Decifrante"] = {
429005,
429027,
430348,
430506,
437075,
},
["Brilhantismo"] = {
429007,
444109,
453445,
},
["Prova dos Loas"] = {
429013,
448476,
},
["Presença da Mudança"] = {
429015,
},
["Lâminas Corruptivas"] = {
429016,
429017,
},
["Dispersão da Vela"] = {
429019,
},
["[DNT] Summon Mount Set [Dragonriding]"] = {
429022,
},
["Sobrecarga de Corrupção"] = {
429029,
},
["Chama Sempiterna"] = {
429032,
},
["Teleporte de Valdrakken para o Acampamento Central"] = {
429033,
},
["Portal para o Acampamento Central"] = {
429034,
},
["Totem de Rajada de Tempestade"] = {
429036,
429037,
},
["Stun Visuals - Cloudsong [DNT]"] = {
429042,
},
["Patinho Depenado"] = {
429053,
},
["Patinho Selvagem"] = {
429055,
},
["Ruineiro"] = {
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
["Folhagem Concentrada"] = {
429062,
},
["Cervo-meridiano"] = {
429064,
},
["Frustração Revivida"] = {
429066,
},
["Filhote de Fol'ya"] = {
429068,
},
["Papa-seiva"] = {
429070,
},
["Barreira Pétrea Derretida"] = {
429071,
},
["Urro de Aniquilan"] = {
429072,
},
["Escarlápode"] = {
429073,
},
["Cascogulho"] = {
429074,
},
["[DNT] Threat Assignment"] = {
429076,
},
["Stun Visuals - Gnarlroot [DNT]"] = {
429080,
},
["Aura de Mueh'zala"] = {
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
["Controlador de Cenário de Zona Mestre"] = {
429102,
},
["Avançar Cenário de Zona Mestre"] = {
429104,
},
["Batida Serrante"] = {
429108,
429180,
},
["Recuperando Metais"] = {
429109,
},
["Parafuso de Liga"] = {
429110,
},
["[DNT] Void Zone - Creature Control - Spawn Spell"] = {
429111,
},
["Encerrar Cenário de Zona Mestre"] = {
429112,
},
["Vitalidade Infernal"] = {
429115,
434559,
},
["Atropelando Tudo"] = {
429117,
429120,
429124,
429128,
429930,
459776,
459779,
460965,
460966,
461998,
470015,
470022,
472781,
1215616,
1216692,
1305749,
1305752,
1310760,
1310761,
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
["Baluarte Infernal"] = {
429130,
434561,
},
["Salva de Fogo"] = {
429131,
429134,
1250722,
1287790,
1287791,
1287792,
1287796,
},
["[DNT] Elemental Barrage - Fire"] = {
429132,
},
["Runa de Grilhão de Sombra"] = {
429136,
},
["Velino Sapiente Concentrado"] = {
429137,
429239,
},
["Glifo do Camaleão Lunar"] = {
429140,
429149,
},
["Camaleão Lunar"] = {
429141,
},
["[DNT] Update Phases on Aura Removed"] = {
429148,
},
["Chamusco Revolvente"] = {
429153,
},
["Set ImmuneNPC OFF"] = {
429161,
},
["Calor Astral"] = {
429166,
},
["Genuflexão"] = {
429175,
},
["Impacto Aquoso"] = {
429176,
},
["Evocar Mascate Língua de Serpe"] = {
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
["Pôr do Sol Romântico"] = {
429190,
},
["Manter Pôr do Sol Romântico"] = {
429191,
},
["Vaga-lumes à Meia-noite"] = {
429192,
},
["[DNT] Ram Brother Butting"] = {
429193,
},
["Manter Vaga-lumes à Meia-noite"] = {
429194,
},
["Manter Tempestade"] = {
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
["Campeão da Glaive"] = {
429211,
},
["Florescer do Andassol"] = {
429214,
429216,
436465,
},
["Florescer Abundante"] = {
429215,
},
["Bênção do Sonho Esmeralda"] = {
429219,
429223,
429226,
429929,
429943,
},
["[DNT] Sound Smoketest Beam"] = {
429220,
},
["Esporos Céleres"] = {
429225,
},
["Durabilidade da Natureza"] = {
429227,
},
["Escudo do Mestre-faz-tudo"] = {
429230,
429231,
429232,
436466,
},
["Ordem Irrestrita (Outra, Si)"] = {
429235,
},
["[DNT] Replay Conversation"] = {
429236,
463898,
},
["Sangue Coagulado de Genessauro"] = {
429244,
},
["Gênese Primeva"] = {
429246,
},
["Found Special Rock [DNT]"] = {
429253,
},
["Radiestesia de Aquos"] = {
429257,
},
["[DNT] Local Stories Quest Unlock"] = {
429258,
},
["Enriquecimento de Aquos"] = {
429262,
},
["Socoooorro!!!"] = {
429266,
},
["Defesa de Xeri'tac"] = {
429267,
429268,
429594,
429595,
},
["[DNT] Portal Active"] = {
429269,
},
["Lâmina do Arcanista"] = {
429270,
429273,
436459,
},
["Proteção Antiga"] = {
429271,
},
["Ressurgência Antiga"] = {
429272,
},
["Portal para Vashj'ir"] = {
429274,
},
["Chão Denso"] = {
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
["Entrega de Artefato para Ruska!"] = {
429291,
},
["Entrega de Artefato para Nirobin!"] = {
429293,
},
["Nirobin Delivery Conversation [DNT]"] = {
429294,
},
["Coragem do Lobo Solitário"] = {
429296,
},
["Desforra da Natureza"] = {
429297,
429300,
429324,
429326,
},
["Roska Delivery Conversation [DNT]"] = {
429299,
},
["Núcleo Calcinado"] = {
429301,
429700,
},
["Portal para Drustvar"] = {
429302,
},
["Ressonância do Sonho"] = {
429316,
429317,
429323,
429325,
},
["Portal para os Percursos Temporais"] = {
429322,
},
["Remover Auras de Couraria"] = {
429331,
},
["Remover Auras de Encantamento"] = {
429333,
},
["Remover Auras de Escrivania"] = {
429334,
},
["Remover Esquiva e Aparar"] = {
429342,
},
["Gilgoblin Cosmetics"] = {
429345,
},
["Return to Default Cosmetic"] = {
429362,
},
["Estandarte Onírico dos Aspectos"] = {
429364,
},
["Lembranças do Despreparo"] = {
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
["Expansividade"] = {
429399,
},
["Inspiração do Bosque"] = {
429402,
},
["[DNT] Defias Bandanas++"] = {
429403,
},
["Fogo da Vitória"] = {
429410,
429412,
436467,
},
["Bumeracha"] = {
429411,
429413,
},
["Bênção da Dríade"] = {
429415,
},
["Encantamentos Poderosos"] = {
429420,
},
["Tile"] = {
429423,
},
["Percepção do Lobo Solitário"] = {
429424,
},
["Totem de Estouro de Terra"] = {
429427,
},
["Estouro de Terra"] = {
429428,
1263871,
},
["Not Used"] = {
429430,
455992,
},
["Infusão de Flores"] = {
429433,
429438,
429474,
},
["Sítio Grande - Escavação - Cabeça Falante"] = {
429439,
429441,
429448,
429452,
429453,
429458,
},
["Sítio Grande - Tecnomancia - Cabeça Falante"] = {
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
["Sítio Grande - Pesquisa - Cabeça Falante"] = {
429443,
429445,
429446,
429450,
429451,
},
["A busca por conhecimento!"] = {
429461,
},
["[DNT] Defias Bandanas Quest Activate"] = {
429463,
},
["Sítio Grande - Prep para Chefe - Cabeça Falante"] = {
429465,
},
["[DNT] Any Quest Completed"] = {
429466,
},
["Indumentária: Herança dos Lançanegra"] = {
429468,
},
["Punhalada do Pesadelo"] = {
429476,
},
["Não Pega Vela"] = {
429479,
429480,
},
["Gancho de Abóbora"] = {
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
["Empurrar Pedras"] = {
429488,
},
["Abóbora Puxada"] = {
429489,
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
["Evocar Ácaro Sombrazedo"] = {
429517,
429518,
},
["Guardião da Lua"] = {
429520,
430581,
},
["Chamado Lunar"] = {
429523,
1253852,
},
["Unleash Corruption - (Reuse)"] = {
429525,
},
["Korgran walks back home"] = {
429527,
},
["Percepção Lunar"] = {
429530,
},
["Exposição Atmosférica"] = {
429532,
430589,
},
["Pelo Fúlgido"] = {
429533,
},
["[DNT] Gold Dust++"] = {
429534,
},
["[DNT] Love Letters++"] = {
429535,
},
["Percepção Astral"] = {
429536,
},
["Lunação"] = {
429539,
},
["Engrenagem da Censura"] = {
429545,
452897,
},
["[DNT] Love Letter"] = {
429554,
},
["Energizar Magnetita"] = {
429555,
},
["Botas da Pisadura"] = {
429558,
},
["Gear Area Trigger"] = {
429562,
429564,
429574,
},
["Trapaça Laranja!"] = {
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
["Domínio Abissal"] = {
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
["Poça de Sangue Venenoso"] = {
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
["Fiação Manifesta"] = {
429615,
429681,
429682,
429684,
429714,
429785,
},
["Totem de Bagata"] = {
429622,
429623,
},
["Schattensperrfeuer"] = {
429631,
429651,
},
["Poder Colossal"] = {
429634,
440989,
},
["Dominância do Colosso"] = {
429636,
},
["Especialista Marcial"] = {
429638,
},
["Abala-ossos"] = {
429639,
458480,
},
["Maré da Batalha"] = {
429641,
},
["Montanha de Músculos e Chagas"] = {
429642,
},
["Amigo da Dor"] = {
429644,
},
["Força Atrai Força"] = {
429645,
},
["Pulmões Potentes"] = {
429646,
},
["Golpes Treinados"] = {
429647,
},
["Imersão Aquosa"] = {
429648,
429649,
429650,
},
["[DNT] Cancel Summon Faerin and Anduin"] = {
429653,
},
["Sapatos Saqueados"] = {
429656,
},
["Som Enfurecedor"] = {
429664,
},
["[DNT]Award Currency 500 Beetle"] = {
429665,
},
["Comando Estelar"] = {
429668,
},
["[DNT] Loom Node"] = {
429669,
},
["Chama de Vela"] = {
429670,
429675,
429706,
431203,
},
["[DNT] Near a City Guard"] = {
429689,
},
["Café Frio"] = {
429691,
},
["[DNT] Marker Aura - Searing Gorge"] = {
429693,
},
["Evento do Teatro [NNF]"] = {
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
["Chamas Formantes"] = {
429710,
},
["Master Zone Scenario Pre-Event Boss + Advertising"] = {
429715,
445297,
450750,
},
["Pulo do Kobold"] = {
429717,
429718,
429727,
},
["Trombada do Caos"] = {
429728,
1264576,
1264581,
1264583,
1271976,
1272295,
1280326,
},
["[DNT] Void Zone Creature Init"] = {
429738,
},
["Remy"] = {
429739,
451914,
},
["Cristal Carregado"] = {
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
["Salva de Vento"] = {
429769,
429771,
},
["[DNT] Elemental Barrage - Air"] = {
429770,
},
["Salva de Terra"] = {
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
["Sanduíche de Soqueira de Latão"] = {
429799,
},
["Soqueira de Latão do Brax"] = {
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
["Montar em Besouro"] = {
429816,
},
["Conversa/Crédito de Abate"] = {
429817,
},
["[DNT]Egg Sac Spell Visual"] = {
429833,
},
["Lembranças de Teldrassil"] = {
429873,
},
["Espírito de Teldrassil"] = {
429874,
431585,
},
["Orbes Sombrios"] = {
429876,
},
["Desvencilhamento"] = {
429878,
},
["Santuário do Ar"] = {
429880,
430280,
443868,
443871,
452743,
452746,
},
["Ar Respirável"] = {
429881,
},
["Jogar Poção de Mana"] = {
429882,
429883,
},
["Início da Pesquisa"] = {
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
["[DNT] Surging Growth"] = {
429891,
429981,
430575,
},
["Toque de Rancora"] = {
429893,
},
["[DNT] Mythic Feather Dest Visual"] = {
429897,
},
["Melancolia de Nathreza"] = {
429899,
},
["[DNT] Ramulost Rumors Kill Credit Kiespuch"] = {
429901,
},
["Crueldade de Kerxan"] = {
429902,
},
["Agrilhoamento Flamejante"] = {
429903,
452413,
},
["Dagran Credit [DNT]"] = {
429904,
},
["[DNT] Angry Chicken - Auto Attack"] = {
429909,
},
["Usando Pedra da Alma"] = {
429911,
},
["Soulstone Visual [DNT]"] = {
429912,
},
["[DNT]Player Cast View Egg Sacs"] = {
429914,
},
["Máquina Infernal"] = {
429917,
},
["[DNT] Witherbark Raptor - Auto Attack"] = {
429918,
},
["Monte de Repolhos"] = {
429920,
},
["Criar Centelha do Despertar"] = {
429921,
},
["[DNT] Target Point"] = {
429922,
},
["Excesso de Cafeína"] = {
429924,
},
["Trem de Trogg!"] = {
429925,
},
["Colher Trufa Kaheti"] = {
429927,
},
["Repolho"] = {
429928,
429957,
},
["Jogar Antídoto"] = {
429935,
429938,
},
["Brasão Desperto da Serpe Encantada"] = {
429945,
},
["Brasão Desperto do Aspecto Encantado"] = {
429947,
},
["Brasão Desperto do Dragonetinho Encantado"] = {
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
["Monte de Cenouras"] = {
429971,
},
["[DNT] Awake"] = {
429977,
},
["[DNT]Make Beetle Animkit"] = {
429978,
},
["Cave, Besouro, Cave!"] = {
429979,
},
["[DNT] Impending Loom"] = {
429986,
430367,
430368,
430369,
430370,
430371,
430372,
},
["Mísseis Selvagens"] = {
429992,
429993,
},
["[DNT] Mysterious Entity"] = {
429994,
},
["[DNT] Slumbering Druid"] = {
429995,
},
["Sucata Flamejante"] = {
429996,
429999,
430000,
462373,
462376,
},
["Bagata Aquática"] = {
430001,
430634,
452528,
1242668,
},
["Relic Cosmetic [DNT]"] = {
430015,
},
["Puxar Lula Concluído"] = {
430022,
},
["Pás para Austregésilo!"] = {
430028,
},
["Livros para Austregésilo!"] = {
430033,
},
["Peixelança"] = {
430036,
430037,
430039,
},
["Berros Calcinantes"] = {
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
["Amuleto Adornado do Combatente Dracônico"] = {
430055,
},
["Sinete Adornado do Combatente Dracônico"] = {
430056,
},
["Máscara Resiliente do Combatente Dracônico"] = {
430057,
},
["Peito d'Armas Resiliente do Combatente Dracônico"] = {
430058,
},
["Calçotes Resilientes do Combatente Dracônico"] = {
430059,
},
["Ombreiras Resilientes do Combatente Dracônico"] = {
430060,
},
["Luvas Resilientes do Combatente Dracônico"] = {
430061,
},
["Botas Resilientes do Combatente Dracônico"] = {
430062,
},
["Munhecas Resilientes do Combatente Dracônico"] = {
430063,
},
["Cinto Resiliente do Combatente Dracônico"] = {
430064,
},
["Capucho Adamantino do Combatente Dracônico"] = {
430065,
},
["Malha de Anéis Adamantina do Combatente Dracônico"] = {
430066,
},
["Perneiras Adamantinas do Combatente Dracônico"] = {
430067,
},
["Palas Adamantinas do Combatente Dracônico"] = {
430068,
},
["Manoplas Adamantinas do Combatente Dracônico"] = {
430069,
},
["Botinas Adamantinas do Combatente Dracônico"] = {
430070,
},
["Manilhas Adamantinas do Combatente Dracônico"] = {
430071,
},
["Cinturão Adamantino do Combatente Dracônico"] = {
430072,
},
["Manto de Selvatrama do Combatente Dracônico"] = {
430073,
},
["Túnica de Selvatrama do Combatente Dracônico"] = {
430074,
},
["Botinas de Selvatrama do Combatente Dracônico"] = {
430075,
},
["Luvas de Selvatrama do Combatente Dracônico"] = {
430076,
},
["Capuz de Selvatrama do Combatente Dracônico"] = {
430077,
},
["Perneiras de Selvatrama do Combatente Dracônico"] = {
430078,
},
["Ombreiras de Selvatrama do Combatente Dracônico"] = {
430079,
},
["Faixa de Selvatrama do Combatente Dracônico"] = {
430080,
},
["Embraces de Selvatrama do Combatente Dracônico"] = {
430081,
},
["Guarda-braços de Dracônio do Combatente Dracônico"] = {
430082,
},
["Peitoral de Dracônio do Combatente Dracônico"] = {
430083,
},
["Manoplas de Dracônio do Combatente Dracônico"] = {
430084,
},
["Grevas de Dracônio do Combatente Dracônico"] = {
430085,
},
["Elmo de Dracônio do Combatente Dracônico"] = {
430086,
},
["Brafoneiras de Dracônio do Combatente Dracônico"] = {
430087,
},
["Escarpes de Dracônio do Combatente Dracônico"] = {
430088,
},
["Cinta de Dracônio do Combatente Dracônico"] = {
430089,
},
["Medalhão do Combatente Dracônico"] = {
430090,
},
["Insígnia de Diligência do Combatente Dracônico"] = {
430091,
},
["Emblema do Combatente Dracônico"] = {
430092,
},
["Óculos de Tecido do Combatente Dracônico"] = {
430093,
},
["Óculos de Couro do Combatente Dracônico"] = {
430094,
},
["Óculos de Malha do Combatente Dracônico"] = {
430095,
},
["Óculos de Placa do Combatente Dracônico"] = {
430096,
},
["[DNT] Death"] = {
430106,
430158,
430290,
1219173,
1330019,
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
["Kit de Reparos Encharcado"] = {
430115,
},
["Pilotagem Remota"] = {
430118,
433180,
436009,
446117,
1286576,
},
["Canhão Antikobyss"] = {
430119,
430137,
430162,
430176,
},
["[DNT] Challenge to Duel 2"] = {
430122,
},
["Assento Alternativo"] = {
430123,
},
["[DNT] Teleport to Golem Factory"] = {
430124,
},
["Escudo da Entropia"] = {
430125,
},
["Conserto de Emergência"] = {
430128,
430148,
},
["Fulminação Direcionada"] = {
430129,
430147,
},
["[DNT] Make Durzan Exhausted"] = {
430130,
},
["[DNT] Make Durzan Unexhausted"] = {
430132,
},
["Canhão-reserva"] = {
430138,
},
["Ramo de Cascasseca"] = {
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
["Criar Sedimento Elemental"] = {
430164,
},
["[DNT] Phase Start Teleport"] = {
430187,
},
["Kit Saqueado"] = {
430190,
},
["Progressão de Nível Orientada do Bando de Guerra"] = {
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
["Cart Control Capture Point Unit West"] = {
430216,
},
["Predadora Guilneana"] = {
430225,
},
["[DNT] Bone Pile Spawn Trigger"] = {
430233,
},
["Bubbles (DNT)"] = {
430235,
},
["[DNT] Create Box"] = {
430237,
},
["Cera e Chamas"] = {
430241,
},
["Purificação Zelosa"] = {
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
["Comandar o Caos"] = {
430256,
432638,
432914,
469962,
},
["Healed a Soldier [DNT]"] = {
430258,
},
["Lembranças de Guilnéas"] = {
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
["Emersão Gélida"] = {
430274,
},
["Curador Arathi"] = {
430281,
},
["Indumentária: Traje de Nobre Guilneano"] = {
430283,
},
["Purificação Ardente"] = {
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
["Escolha de Imersão"] = {
430308,
},
["Taumaturgia"] = {
430315,
},
["Imersões"] = {
430317,
1221194,
},
["Grau 1"] = {
430319,
448921,
461219,
1260938,
1260939,
1260940,
1286722,
},
["Grau 3"] = {
430320,
448923,
461221,
1260946,
1260947,
1260948,
1286967,
},
["Grau 4"] = {
430321,
448925,
457771,
1260950,
1260951,
1260952,
1287584,
},
["Grau 5"] = {
430322,
448926,
1260954,
1260955,
1287585,
},
["Grau 6"] = {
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
["Evocar Remy"] = {
430330,
},
["Jogar Marisco"] = {
430333,
},
["Monte de Mariscos"] = {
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
["Runas para Austregésilo!"] = {
430344,
},
["Experimentação Meticulosa"] = {
430345,
},
["Stomp Bugs - Damage Spell [DNT]"] = {
430349,
1246469,
1288327,
},
["Book Bug Stomp Aura [DNT]"] = {
430350,
},
["Instruções de Reparo"] = {
430351,
430765,
},
["Honey Collected [DNT]"] = {
430359,
},
["Pendurar-se"] = {
430360,
430450,
430451,
449973,
452765,
460783,
462621,
472805,
472821,
},
["Limpeza dos Ossos"] = {
430361,
},
["Charged Crystal [DNT]"] = {
430365,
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
["Teleportando..."] = {
430447,
430448,
},
["[DNT] Pirate Jump - Air Override Aura"] = {
430460,
},
["Runes Appear [DNT]"] = {
430461,
},
["Estilhaçamento Radiante"] = {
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
["Combustível Malevolente"] = {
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
["Barco do Amor Requintado"] = {
430487,
430488,
430489,
},
["Lodestone Interact [DNT]"] = {
430490,
},
["Proteção de Correventos"] = {
430498,
430500,
431428,
431429,
444048,
444049,
452425,
452429,
},
["Vômito de Chama Sombria"] = {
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
["Galhardete da Lenda Dracônica"] = {
430508,
},
["Mostrar a Luz"] = {
430509,
430551,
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
["Flora Efêmera"] = {
430533,
430563,
},
["[DNT] To Telogrus"] = {
430536,
},
["CM: Equipamento de Mineração"] = {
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
["10.2.5 HSAnn - Whizbang Portal"] = {
430556,
},
["Fenomênico Aparece!"] = {
430557,
},
["Mostrar o Lampião"] = {
430558,
},
["VK: Portão Aberto"] = {
430561,
},
["Enviar Ping - Recruta"] = {
430564,
},
["Evocar Valeir Disparaço"] = {
430567,
430568,
},
["[DNT] In Normal Phase"] = {
430569,
},
["Carregando Draenita"] = {
430572,
430578,
},
["Draenite Credit [DNT]"] = {
430577,
},
["Aura Germinante"] = {
430583,
430588,
},
["Poção de Cura Algari"] = {
430590,
431416,
},
["Poção de Mana Algari"] = {
430591,
431418,
},
["Alegria do Explorador de Cavernas"] = {
430592,
431419,
},
["Soro da Alma Adormecida"] = {
430593,
431422,
},
["Grogue das Ladrinas Silenciosas"] = {
430594,
},
["Grogue das Revelações Chocantes"] = {
430595,
431432,
431438,
},
["Ampola Grotesca"] = {
430596,
460074,
460076,
},
["Poção da Concentração Inabalável"] = {
430597,
431914,
},
["Poção da Linha de Frente"] = {
430598,
431925,
},
["Poção Temperada"] = {
430599,
431932,
},
["Poção do Guepardo Renascido"] = {
430600,
431941,
},
["Frasco da Agressão Temperada"] = {
430601,
431971,
},
["Frasco da Rapidez Temperada"] = {
430602,
431972,
},
["Frasco da Versatilidade Temperada"] = {
430603,
431973,
},
["Frasco da Maestria Temperada"] = {
430604,
431974,
},
["Frasco do Caos Alquímico"] = {
430605,
432021,
},
["Frasco Cruel dos Espíritos Clássicos"] = {
430607,
432403,
},
["Frasco Cruel da Honra"] = {
430608,
432430,
},
["Desarmando Depósito"] = {
430609,
},
["Frasco Cruel da Bola de Demolição"] = {
430611,
432452,
},
["Frasco das Graças Salvadoras"] = {
430612,
432473,
},
["Tubo de Engenhosidade Concentrada"] = {
430614,
432306,
},
["Tubo de Visão Verdadeira"] = {
430615,
432265,
},
["Tubo de Ambidestria Elevada"] = {
430616,
432304,
},
["Tubo das Estações Fartas"] = {
430617,
432286,
},
["Bênçãos Mercuriais"] = {
430618,
},
["Tempestades Mercuriais"] = {
430619,
},
["Tecelagem Volátil"] = {
430620,
},
["Pedra Volátil"] = {
430621,
},
["Chamado Agourento"] = {
430622,
},
["Penumbra Agourenta"] = {
430623,
},
["Glória Rebrilhante"] = {
430624,
},
["Scene Placeholder"] = {
430625,
},
["Mãos de Vela"] = {
430629,
},
["Geração de Ânimo"] = {
430633,
},
["Preservado"] = {
430635,
},
["Evocar Garet Velão"] = {
430637,
430639,
},
["Evocar Lália Reveluz"] = {
430640,
430641,
},
["[DNT] Take Gift"] = {
430642,
},
["Feromônios de Anub'azal"] = {
430649,
440812,
},
["Yeti Ventogelante Aparece!"] = {
430653,
432249,
},
["Dr. Cabum Aparece!"] = {
430654,
432251,
},
["Canhão de Aeronau Arathi"] = {
430655,
},
["Remendeiro Aparece!"] = {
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
["Signo das Tempestades Despertas"] = {
430666,
},
["Signos das Brasas Despertas"] = {
430668,
},
["Signo dos Sonhos Despertos"] = {
430669,
},
["[DNT] Clone clear"] = {
430670,
},
["Robomba Aparece!"] = {
430675,
430691,
430693,
},
["Add Boom Area Trigger"] = {
430676,
},
["Tempestade da Fissura do Caos"] = {
430679,
430683,
1252565,
1252577,
},
["Soul Ritual [DNT]"] = {
430680,
},
["Trovão Movente"] = {
430681,
430684,
},
["Chamado aos Loas"] = {
430682,
},
["Fissura do Caos Instável"] = {
430685,
1252578,
},
["Salto Cabum"] = {
430687,
},
["Soul Ritual Beam [DNT]"] = {
430688,
},
["Major Finds - Clear All Auras [DNT]"] = {
430689,
},
["Abraçar Entropia"] = {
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
["Abraçar as Sombras"] = {
430704,
442417,
},
["Cliffside Repeatable - Major Find - Clear All + Despawn + Trading Post [DNT]"] = {
430705,
},
["Tower Repeatable - Major Find - Clear All + Despawn + Trading Post [DNT]"] = {
430706,
},
["Canazes da Sombra"] = {
430707,
},
["Riverbed Repeatable - Major Find - Clear All + Despawn + Trading Post [DNT]"] = {
430708,
},
["Taxi Visual [DNT]"] = {
430710,
},
["Correntes Sombrias"] = {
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
["DxzsssPortal: Baile dos Presentes...?"] = {
430728,
},
["Portal: Baile dos Presentes...?"] = {
430729,
1216696,
1216697,
},
["[DNT] Attention Trigger"] = {
430730,
},
["Rizzi Está Falando"] = {
430731,
},
["Ela Continua Falando"] = {
430732,
},
["Quanto Tempo Isso Ainda Pode Prosseguir?"] = {
430733,
},
["Finalmente!"] = {
430734,
},
["Disfarce: Kobold"] = {
430737,
430738,
431011,
431012,
431023,
},
["Retorno do Chefe 2"] = {
430739,
},
["Teleporte do Retorno do Chefe 2"] = {
430740,
},
["[DNT] Pirate Double Jump - Knockback Dest"] = {
430743,
},
["Retorno do Chefe 3"] = {
430744,
},
["Teleporte do Retorno do Chefe 3"] = {
430745,
},
["Espere um Minuto..."] = {
430746,
448350,
458107,
},
["Verificação de Robomba"] = {
430749,
},
["Bolha Abissal"] = {
430750,
430761,
},
["Gerador de Robomba"] = {
430751,
},
["WQ - COMPLETE - Cancel Scrying AND Track for Trading Post [DNT]"] = {
430752,
},
["[DNT] Pirate Double Jump - Landing Recovery Aura"] = {
430753,
},
["Mergulho Quase no Fundo"] = {
430755,
},
["Grant Kill Credit: Taelloch Investigation [DNT]"] = {
430756,
},
["Smite [DNT]"] = {
430759,
},
["Trompa do Chamado Abissal"] = {
430760,
},
["[DNT] Throw Pillow"] = {
430763,
},
["Ping: Knock Door A [DNT]"] = {
430766,
},
["Tirolongo de Aubril"] = {
430770,
430772,
430775,
430778,
460610,
},
["Chapel Phase"] = {
430774,
},
["Essência"] = {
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
["Engenhoca de Exgi"] = {
430795,
430801,
430802,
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
["Inércia Entrópica"] = {
430799,
},
["Ping: Interact 6 - Slate [DNT]"] = {
430800,
},
["Ping de Vela"] = {
430804,
},
["[DNT] Pirate Jump - Jump Fall Override Aura"] = {
430807,
},
["Destruir Mesas de Jogo"] = {
430808,
},
["Atração das Sombras"] = {
430812,
430814,
430834,
},
["Loa Ritual Bwonsamdi [DNT]"] = {
430813,
},
["Está Ficando Escuro Aqui"] = {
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
["Mesa Destruída (Repulsão)"] = {
430824,
},
["Cano d'Água"] = {
430826,
430838,
},
["Barril de Água"] = {
430827,
},
["[DNT] Arcane Pop & Dissolve Effect"] = {
430829,
},
["Truque do Tecelão"] = {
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
["Alimentar Corvatmo"] = {
430862,
},
["[DNT] Gurnot Guardian Aura"] = {
430863,
},
["[DNT] Pirate Double Jump - Face Vehicle Air Tracker Aura"] = {
430869,
},
["Evocar Mesa de Jogo"] = {
430884,
},
["Teste das Imersões"] = {
430885,
1223297,
1224507,
1250727,
1265893,
},
["Perto de Outra Mesa"] = {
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
["Absorção de Cera"] = {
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
["Largar Sementes"] = {
430913,
430914,
},
["Fingir de Morto Permanente (Atordoar, Não Rastreável, Imune, WADead04 Loop a 0%)"] = {
430916,
},
["Jogar Pupila de Vidro"] = {
430921,
430924,
},
["Jogar Card Comum"] = {
430923,
},
["Plantio"] = {
430927,
430930,
},
["Decolagem Rápida"] = {
430935,
},
["Evocar Velão"] = {
430956,
},
["Na Companhia de Velão"] = {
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
["Vibração da Natureza"] = {
430966,
},
["Jogar Card Raro"] = {
430968,
},
["Jogar Card Épico"] = {
430969,
},
["Jogar Card Lendário"] = {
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
["Ajuda da Chispa"] = {
430977,
430978,
},
["Gosma de Memória"] = {
430980,
},
["Batendo à Porta"] = {
430982,
},
["[DNT] Evil Smashed"] = {
430986,
},
["[DNT] Despawn bugs"] = {
430987,
},
["Afofar"] = {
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
["Limpador de Teto"] = {
431013,
},
["Na Teia!"] = {
431014,
},
["Ping - Retirada!"] = {
431016,
},
["Jogar Card Livre"] = {
431019,
},
["10.2.5 HSAnn - HS Minion  - Transform - Grover Tender"] = {
431020,
},
["Cosmetic Aura: Crown"] = {
431021,
},
["Evocar Brinthe"] = {
431024,
431025,
432314,
432315,
},
["Evocar Moira"] = {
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
["Maestria do Fogofrio"] = {
431038,
},
["Maestria do Gelo"] = {
431039,
},
["Maestria do Fogo"] = {
431040,
},
["Draco Asa Etérea dos Cavalgantes de Azeroth"] = {
431049,
},
["Draco Fascinante dos Cavalgantes de Azeroth"] = {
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
["Lançar Estouro Reluzente Rosa"] = {
431058,
},
["Pendurar"] = {
431061,
431078,
431116,
436272,
448284,
},
["Afinidade de Fogofrio"] = {
431064,
},
["Proteção Imbuída"] = {
431066,
},
["Afinidade Elemental"] = {
431067,
},
["Graus Flutuantes"] = {
431068,
},
["Remanescentes Enredantes"] = {
431070,
455520,
},
["Evocar Peça do Jogo 1"] = {
431080,
},
["Teleporte de Fissura do Caos"] = {
431081,
431082,
431083,
431084,
431085,
431104,
431107,
456364,
},
["Núcleo Isotérmico"] = {
431095,
},
["Chama e Gelo"] = {
431105,
431112,
},
["Maintain Summon - Moira [DNT]"] = {
431113,
431114,
431115,
},
["Condicionamento Térmico"] = {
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
["[DNT] Pirate - Scale Aura"] = {
431128,
},
["[DNT] Starter Pirate Gear - Health Poition"] = {
431140,
},
["Mandíbula do Poltergeist"] = {
431141,
},
["Modo de Leitura"] = {
431142,
},
["Cancel Summon - Moira and Dagran [DNT]"] = {
431143,
},
["Talho com Troca"] = {
431149,
},
["[DNT] Kill Credit - Orders"] = {
431153,
},
["Cópia de Cera"] = {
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
["Chute Transferidor"] = {
431161,
},
["Infusão de Fogofrio"] = {
431166,
431171,
},
["Caçador, Precisão, Conjunto de Classe, 10.2, 2 pç"] = {
431168,
},
["Evocar Peça do Jogo 2"] = {
431170,
},
["Caçador, Precisão, Conjunto de Classe, 10.2, 4 pç"] = {
431172,
},
["Potencialização de Fogofrio"] = {
431176,
431177,
431186,
},
["Geladura-relâmpago"] = {
431178,
1278079,
},
["Estátua de Cera"] = {
431179,
454203,
},
["Summon Elemental [DNT]"] = {
431185,
},
["Steam - Cosmetic - All Versions"] = {
431188,
},
["Temperaturas Severas"] = {
431189,
431190,
},
["Sair do Veículo Atual para o do Alvo"] = {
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
["Vileza Incontrolável"] = {
431218,
},
["[DNT] 11.0 Z1 - Max Level - Storm Rook Sidewinder (RPS)"] = {
431234,
},
["[DNT] Void Zone - Cancel Racial Passives - BRUTE FORCE - Offset Racial Stats"] = {
431235,
},
["Clarão Caótico"] = {
431240,
431241,
431249,
431259,
434210,
434211,
},
["Candle Convo Ping 4 - All Out"] = {
431242,
},
["Lembrete de Disfarce"] = {
431243,
},
["Ping da Conversa Entrar na Sala de Cera"] = {
431244,
},
["Ping da Conversa Ceramaximus Morto"] = {
431245,
},
["Ping da Conversa Entrar na Sala do Trono"] = {
431246,
},
["Ping da Conversa Cerúmen Morre"] = {
431247,
},
["Ping da Conversa Ter Coroa"] = {
431248,
},
["Disparo de Canhão!"] = {
431255,
},
["Aura Ardente"] = {
431256,
},
["Cumpridor de Missão"] = {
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
["Batida - Desacelerar"] = {
431276,
},
["Repelido"] = {
431278,
465855,
465857,
},
["[DNT]Periodic Aura - Barn Dust Missiles"] = {
431279,
},
["Mapa do Bando de Guerra de Tudo Que É Lugar ao Mesmo Tempo"] = {
431280,
},
["Comenda Dracônica"] = {
431284,
},
["Archote Ardente"] = {
431285,
431288,
431295,
431353,
431643,
431700,
},
["Batida de Vela"] = {
431291,
},
["KCtP: Weapon Crate [DNT]"] = {
431292,
},
["Seta Noturna"] = {
431303,
463455,
},
["Banquisas Sombrias"] = {
431304,
431305,
},
["Ping Farmers to Equip via Event [DNT]"] = {
431306,
},
["Interact with Weapon Crate - Placing [DNT]"] = {
431307,
},
["Sombras Enredantes"] = {
431309,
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
431327,
431328,
},
["Bomba de Conhecimento"] = {
431318,
431321,
431343,
431344,
431361,
1219477,
},
["Braseiro Sombrio"] = {
431319,
},
["Projétil de Cera"] = {
431322,
461879,
},
["[DNT] Cosmic Void Channeling"] = {
431324,
443653,
1220963,
1252378,
},
["Indumentária: Paramentos Sombrios do Senhor do Medo"] = {
431325,
},
["Indumentária: Paramentos Venenosos do Senhor do Medo"] = {
431326,
},
["Indumentária: Traje da Bruxa do Amor"] = {
431329,
},
["Indumentária: Traje da Bruxa do Firmamento"] = {
431330,
},
["Indumentária: Traje da Bruxa do Crepúsculo"] = {
431331,
},
["Feixe Atormentador"] = {
431333,
},
["Inspeção da Enxada"] = {
431334,
},
["Atordoamento Congelado"] = {
431336,
},
["Braseiro Vil"] = {
431338,
},
["Braseiro Flamejante"] = {
431339,
},
["[DNT] To Eredath"] = {
431342,
1310415,
},
["Evento do Fogo"] = {
431345,
},
["Induto de Tishataan"] = {
431346,
},
["Dump Area Trigger"] = {
431347,
1220532,
},
["Erupção Tormentosa"] = {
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
["Raposa Amiga"] = {
431357,
},
["Raposa Celeste Planadora"] = {
431359,
},
["Predador do Céu Crepuscular"] = {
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
["Chance de Carregar"] = {
431370,
},
["Corda Enrolada"] = {
431371,
},
["Inspeção do Lampião"] = {
431374,
},
["Alvorecer"] = {
431377,
431380,
431381,
431382,
431399,
431460,
431522,
431581,
},
["Posto de Guarda"] = {
431378,
1279959,
1279960,
},
["Inspeção da Bolsa"] = {
431379,
},
["Verificação de Área"] = {
431385,
431387,
448641,
},
["Martelo Empíreo"] = {
431398,
431625,
},
["Salto do Táxi"] = {
431400,
431403,
},
["Para Cima!"] = {
431401,
446126,
446759,
},
["Luminosidade"] = {
431402,
},
["Graça Solar"] = {
431404,
},
["Vontade da Aurora"] = {
431406,
431462,
431467,
431752,
456779,
},
["Resplendor Duradouro"] = {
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
["Calcinação Solar"] = {
431413,
431414,
431415,
},
["10.2.5 HSAnn - Boss Fight - Trash Mob Dies"] = {
431417,
},
["Reanimar Restos"] = {
431420,
431421,
},
["Cuidado Onde Pisa"] = {
431424,
},
["Avatar do Sol"] = {
431425,
431907,
431910,
431911,
431939,
463073,
463074,
463075,
},
["Coleira de Lince"] = {
431430,
431465,
},
["Runic Circle [DNT]"] = {
431431,
},
["Induto Cerimonial Draenoriano"] = {
431434,
},
["Evocar Ronlock"] = {
431437,
431440,
},
["Grimório"] = {
431439,
1259550,
},
["Cronochama"] = {
431442,
431483,
431582,
431583,
431584,
1237591,
},
["Cronochamas"] = {
431443,
},
["Stone Trigger Visual [DNT]"] = {
431445,
},
["Sol Eterno"] = {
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
["Vindicação Zelosa"] = {
431463,
},
["Vigília do Templário"] = {
431464,
431469,
},
["Vileza"] = {
431470,
432611,
},
["Evocar Saltador Velado"] = {
431471,
431472,
},
["Teias Voadoras"] = {
431473,
},
["Hidden Aura [DNT]"] = {
431475,
},
["Raios Rebrilhantes"] = {
431480,
431481,
},
["Estrela da Manhã"] = {
431482,
431539,
431568,
},
["Matriz de Instabilidade"] = {
431484,
},
["Jogar Caixa Ignitora"] = {
431485,
},
["Luz da Torre da Aurora"] = {
431486,
441966,
},
["[DNT] 11.0 Z1 - Theater - Award Participation (RPS)"] = {
431490,
469235,
},
["Talho Maculado"] = {
431491,
},
["Laminegra"] = {
431493,
},
["Lâmina Negra"] = {
431494,
453860,
1233992,
},
["Isca Ilusória"] = {
431495,
431521,
431528,
445131,
445135,
445136,
463312,
463313,
},
["Enviar Ping para Veículo para Lançar Ilusão"] = {
431499,
445128,
},
["Esfera de Mana"] = {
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
["Memória Nascente"] = {
431503,
431506,
431509,
},
["Vapores Estranhos"] = {
431504,
431516,
},
["Testemunhar Memória"] = {
431505,
431507,
431508,
},
["Criatura Isca de Kobyss Alfa"] = {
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
["Recipiente Estranho"] = {
431530,
431545,
},
["Abalo Celestial"] = {
431533,
431536,
},
["[DNT] Holding Flowers"] = {
431535,
},
["Poder Preciso"] = {
431548,
},
["Brados da Redenção"] = {
431550,
},
["Descenso da Ira"] = {
431551,
},
["Jarra Saqueada"] = {
431553,
},
["Oprimir"] = {
431554,
431555,
431558,
431561,
440022,
440023,
440026,
},
["Quadril Quebrado"] = {
431569,
},
["Carne Devorada"] = {
431571,
442794,
},
["Calcificar Cordyceps"] = {
431578,
},
["Visual: Impaled Human"] = {
431580,
},
["Lança-convos"] = {
431590,
},
["Arquivo Azerothiano: Leito do Rio, Sítios do Observatório da Concórdia e do Ateneu Perdido"] = {
431591,
},
["Arquivo Azerothiano: Alcândor do Lorde-de-ala, Sítio do Recôndito Proibido"] = {
431592,
},
["Arquivo Azerothiano: Ilha do Crânio de Dragão, Sítio do Recôndito Proibido"] = {
431593,
},
["Arquivo Azerothiano: Vigília de Igira, Sítio da Caverna Zaralek"] = {
431594,
},
["Arquivo Azerothiano: Olho de Neltharion, Sítio da Caverna Zaralek"] = {
431595,
},
["Empurrando Carrinho"] = {
431596,
},
["Estilhaçar Resquício Radiante"] = {
431597,
431598,
},
["Evocar Companheiros"] = {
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
["Investida Umbrática"] = {
431637,
431638,
431660,
},
["Jabe Brutal"] = {
431639,
451238,
451239,
},
["Grant Kill Credit: Interact 5 - Slate [DNT]"] = {
431642,
},
["Pedra do Lar"] = {
431644,
},
["Grant Kill Credit: Interact 6 - Slate [DNT]"] = {
431646,
},
["Primazia"] = {
431654,
431657,
},
["Grant Kill Credit: Knock on Door E [DNT]"] = {
431661,
},
["Canalizar: Magia de Água Negra no Alvo"] = {
431665,
452280,
},
["Escalada de Parede"] = {
431667,
435425,
1226763,
},
["Void Zone - Loot Chest - Kill Credit and Object Tracker"] = {
431671,
},
["Cântico Trêmulo"] = {
431674,
},
["Feromônios Durapaça"] = {
431682,
},
["Feromônio Voador"] = {
431686,
},
["Chamado Superior"] = {
431687,
},
["Grilhões de Sinistrama"] = {
431697,
456866,
},
["[DNT] Challenge Arathi Recruit"] = {
431701,
},
["Escavar Mente"] = {
431702,
456748,
},
["Lançamento Reverso: Desafiar Recruta de Arathi"] = {
431703,
},
["Possibilidades Infinitas"] = {
431709,
1248240,
1248244,
},
["Arame Farpado Sedoso"] = {
431713,
431714,
},
["Adepto de Nozdormu"] = {
431715,
},
["Fio do Destino"] = {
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
["Mina Rastejante Evocada"] = {
431719,
},
["Explosivos Roubados"] = {
431721,
431722,
431723,
431724,
431726,
437759,
},
["[DNT] Theater - Carver (RPS)"] = {
431728,
},
["[DNT] Theater - Cancel Carver (RPS)"] = {
431729,
},
["Cruzada Sacrossanta"] = {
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
["Recrutando..."] = {
431739,
},
["Manto de Potencial Infinito"] = {
431760,
},
["Entalhando"] = {
431762,
453120,
458980,
1231428,
1266789,
},
["Grant Kill Credit: Investigate Cry for Help [DNT]"] = {
431763,
},
["Reproduzir RTC: Magni Protege Dagran"] = {
431764,
1267075,
},
["Canalização da Teia"] = {
431770,
},
["Membros Dormentes"] = {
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
["Gun - Nathan Test"] = {
431782,
},
["11.0 Z1 - Q02 - Accept - Korgran (YGR)"] = {
431786,
},
["Carteira de Brasões Despertos da Serpe"] = {
431789,
},
["Aplicação de Bálsamo"] = {
431794,
1226636,
1238193,
},
["Tempos da Corrida: Fagulha do Fogo do Inferno"] = {
431798,
},
["Tempos da Corrida: Peripécia Presacurva"] = {
431799,
},
["Tempos da Corrida: Lampejo da Lâmina Afiada"] = {
431800,
},
["Tempos da Corrida: Tentativa de Telaar"] = {
431801,
},
["Tempos da Corrida: Maratona do Morro Espinhoso"] = {
431802,
},
["Tempos da Corrida: Arrancada de Auchindoun"] = {
431803,
},
["Tempos da Corrida: Contenda da Bastilha da Tormenta"] = {
431804,
},
["Tempos da Corrida: Charme de Shattrath"] = {
431805,
},
["Tempos da Corrida: Lufada da Lua Negra"] = {
431806,
},
["Tempos da Corrida: Excursão do Ecodomo"] = {
431807,
},
["Tempos da Corrida: Escangalho de Guerramalho"] = {
431808,
},
["Tempos da Corrida: Esquenta de Skettis"] = {
431809,
},
["Tempos da Corrida: Páreo dos Poços Fétidos"] = {
431810,
},
["Coração em Erupção"] = {
431811,
},
["Update Player Phase/Auras and Tracking Quest [DNT]"] = {
431814,
},
["Encostando"] = {
431815,
1286439,
},
["O Ogro Punho de Pedra aparece!"] = {
431817,
432250,
},
["Aparecimento do Brutamontes"] = {
431818,
},
["Performance"] = {
431819,
},
["Evocar Esquife do Luminar"] = {
431822,
431823,
444969,
444971,
447507,
447509,
447511,
},
["Instruções do Caminho da Água"] = {
431824,
},
["Carteira Animada de Brasões Oníricos da Serpe Nascente Vívida"] = {
431825,
},
["Peça de Colheitadeira"] = {
431828,
431830,
431837,
},
["Evocar Esquife do Luminar, Reiniciar"] = {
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
["Mestre do Destino"] = {
431840,
431846,
436156,
},
["Locomoção"] = {
431844,
},
["Apimentar"] = {
431847,
},
["[DNT] EAB Spot Transport"] = {
431850,
432641,
432826,
432833,
447263,
},
["Equipamento de Controle Principal"] = {
431855,
},
["Cesta Tediosa de Brasões Despertos do Aspecto"] = {
431857,
},
["Algibeira Agitada de Brasões Despertos do Draco"] = {
431859,
},
["Máquina Imprevitoupeira"] = {
431860,
},
["Imutável"] = {
431864,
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
["Carteira Animada de Brasões Despertos da Serpe"] = {
431867,
},
["[DNT] Item Purchase Check"] = {
431869,
},
["Evocar Faerin"] = {
431871,
439068,
},
["Temporalidade"] = {
431872,
431873,
},
["Hora Extra"] = {
431874,
460688,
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
["Ímpeto Irrefreável"] = {
431881,
},
["[DNT] Starter Pirate Gear - Consumable"] = {
431882,
},
["Barril Rolante"] = {
431883,
},
["Constante"] = {
431885,
},
["[DNT] Blunted Weapons Collected"] = {
431889,
},
["[DNT] Theater - Weapon Collector (RPS)"] = {
431890,
},
["[DNT] Theater - Cancel Weapon Collector (RPS)"] = {
431891,
},
["Chama-chave Inferior"] = {
431892,
436047,
436048,
},
["Carregando Cinzagris"] = {
431895,
437165,
},
["Urro Arruaceiro"] = {
431896,
431897,
452418,
},
["Jogar Cinzagris"] = {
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
["Fungar"] = {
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
},
["Detecção Ascendida"] = {
431920,
},
["[DNT] Barrel Explosion - On Hit"] = {
431923,
},
["Remover Cera"] = {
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
["Desvencilhar-se de Teia"] = {
431934,
431935,
},
["Bênção do Luminar"] = {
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
["Ritual Diabólico: Lorde Supremo"] = {
431944,
},
["Clientes Valentões"] = {
431948,
1256706,
},
["Guarda-sol de Seda Delicado"] = {
431949,
},
["Cura do Luminar"] = {
431953,
},
["Cera Voadora"] = {
431968,
431997,
432000,
},
["Tubo"] = {
431969,
},
["[DNT] Win BULL-E"] = {
431976,
},
["[DNT] Win Barrels o' Fun"] = {
431977,
},
["Detector de Vagonete"] = {
431978,
},
["Phase Out"] = {
431979,
},
["Enviar Ping para a Área ao Redor"] = {
431983,
},
["Convergência Temporal"] = {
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
["Rosa dos Ventos"] = {
431992,
},
["Guarda-sol de Jade Delicado"] = {
431994,
},
["Guarda-sol Carmesim Delicado"] = {
431998,
},
["Guarda-sol de Ébano Delicado"] = {
432001,
},
["Oportunidade de Ouro"] = {
432004,
},
["Grânulos de Aceleração"] = {
432008,
432060,
432061,
432101,
},
["Enviar Ping para a Área ao Redor (2)"] = {
432010,
},
["Estilhaço de Carapaça"] = {
432026,
},
["Presa Brutal"] = {
432028,
},
["Presa Peçonhenta"] = {
432030,
1254032,
1299187,
},
["Sangue Aprisionante"] = {
432031,
433662,
},
["Ameaça Dilacerante"] = {
432035,
432036,
},
["Recomposição de Brilhavela"] = {
432037,
432038,
},
["Ler Livro"] = {
432040,
},
["Tempos da Corrida: Bafejo dos Biltres"] = {
432043,
},
["Tempos da Corrida: Dardo das Adagas"] = {
432044,
},
["Tempos da Corrida: Fervo do Rio Negro"] = {
432045,
},
["Tempos da Corrida: Zéfiro de Zul'Drak"] = {
432046,
},
["Tempos da Corrida: Maratona dos Criadores"] = {
432047,
},
["Tempos da Corrida: Crise no Canto Cristalino"] = {
432048,
},
["Tempos da Corrida: Serpejo do Ermo das Serpes"] = {
432049,
},
["Tempos da Corrida: Querela na Cidadela"] = {
432050,
},
["Tempos da Corrida: Choque de Sholazar"] = {
432051,
},
["Tempos da Corrida: Giro Geotérmico"] = {
432052,
},
["Faerin - Aura de Aparecimento"] = {
432053,
},
["Tempos da Corrida: Pista Rápida de Gundrak"] = {
432054,
},
["Tempos da Corrida: Subida de Gelarra"] = {
432055,
},
["[DNT] Void Zone - Creature Control - Aura - Rare Tracker"] = {
432057,
},
["Calcinação de Luz de Vela"] = {
432059,
456263,
},
["Gosma Contaminante"] = {
432073,
432074,
},
["[DNT] Whizbang Kill Credit"] = {
432081,
},
["Borrifador de Água"] = {
432090,
},
["[DNT] 10.2 - Weekly Seed Wrapper Quest Flagger"] = {
432102,
},
["Bem Regado"] = {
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
["Singularidade Cósmica"] = {
432117,
439680,
439683,
447504,
},
["Presa Emaranhada"] = {
432118,
444260,
},
["Cutilada Perversa"] = {
432120,
432220,
},
["10.2.5 HSAnn - HS Minion  - Transform - Ancient of Lore"] = {
432123,
},
["Secreção Tóxica"] = {
432124,
442621,
},
["10.2.5 HSAnn - HS Minion  - Transform - Baron Geddon"] = {
432126,
},
["Carapaça Envenenada"] = {
432127,
449896,
},
["10.2.5 HSAnn - HS Spell  - Buff - Blessing of Kings"] = {
432128,
},
["Teias Irrompentes"] = {
432130,
432132,
432161,
433843,
433844,
433845,
},
["Baluarte Brilhavela"] = {
432131,
432133,
},
["Jabe Enredado"] = {
432136,
},
["Talho Frígido"] = {
432141,
},
["Talho Peçonhento"] = {
432142,
},
["Dragonriding: AdvFlyFlapUp - Mounted (One-Shot) [DNT]"] = {
432157,
},
["Dragonriding: AdvFlyDown (+AdvFlyDownEnd) - Mounted [DNT]"] = {
432158,
},
["Alarme"] = {
432159,
},
["Event if Ch3 Q05a/b Both Accepted [DNT]"] = {
432169,
},
["Vamos cavalgar"] = {
432170,
},
["Sai Fora"] = {
432172,
},
["Direcionar Tropas"] = {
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
["Mel Quente"] = {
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
["Jorro Flamejante"] = {
432198,
432203,
},
["Horticultura Harmoniosa"] = {
432204,
},
["[DNT] Pick Up Loot Animation"] = {
432221,
},
["[DNT] Standing Still With Cane"] = {
432224,
},
["Salva de Peçonha"] = {
432227,
433841,
449031,
458104,
458369,
1291480,
1291482,
1291483,
1305396,
1317258,
},
["[DNT] Killed a Lynchpin"] = {
432230,
},
["Conservador de Memorial Livre"] = {
432244,
},
["Chamar Brann"] = {
432245,
433122,
440350,
440351,
},
["Na Carroça"] = {
432247,
432253,
},
["Caminho da Prisão Primeva"] = {
432254,
},
["Caminho do Legado Amargo"] = {
432257,
},
["Caminho do Sonho Calcinante"] = {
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
["Especialmente Observador"] = {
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
["[DNT] Creature - Attack Cooldown"] = {
432327,
},
["Guardian Brinthe Ping [DNT]"] = {
432331,
},
["Trovaférrea Ferido"] = {
432335,
432358,
},
["Almoço de Trabalhador"] = {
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
["Arsenal: Lâminas Caelonato de Quel'Serrar"] = {
432347,
},
["Teleport Cosmetic [DNT]"] = {
432349,
},
["Pular para a Última Etapa do Cenário"] = {
432350,
},
["Enviar Ping para Braseiro"] = {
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
["Resquício Gigantesco"] = {
432359,
432361,
432621,
432622,
443119,
443120,
443178,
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
["Bebidas Clássicas"] = {
432404,
},
["Concentração Espiritual"] = {
432405,
},
["Morde e Trava"] = {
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
["Açoite de Teia"] = {
432414,
},
["Golpe Traiçoeiro"] = {
432416,
},
["[DNT] Life Beam"] = {
432418,
},
["Frasco Cruel"] = {
432429,
},
["[DNT] Void Zone - Grant Experience - Kill Creature - T2 - Rare Elite"] = {
432436,
},
["Terror Incendiário"] = {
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
["Semente Estígia"] = {
432448,
432454,
},
["Ovos Nerubianos"] = {
432451,
459303,
},
["[DNT] Remove a Poster"] = {
432453,
},
["Tapete Voador Nobre"] = {
432455,
},
["Águas Pinicantes"] = {
432458,
},
["Vingador Arruinador"] = {
432460,
},
["Ruína do Martelo"] = {
432463,
1224051,
},
["10.2.5 HSAnn - HS Spell  - Buff - Preparation"] = {
432464,
},
["10.2.5 HSAnn - HS Spell  - Buff - Jive Insect"] = {
432469,
},
["Combinando Metades da Chave"] = {
432471,
},
["Graças Salvadoras"] = {
432475,
},
["[DNT] Read Message"] = {
432476,
},
["[DNT] Create Message"] = {
432477,
},
["Substituição de Armamento Sagrado"] = {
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
["Sarge"] = {
432486,
},
["[DNT] Ping Guardian Alleria"] = {
432489,
443000,
},
["Machado Calcinante"] = {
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
["Disfarce de Pato"] = {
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
["Frasco Cruel da Fúria Manifesta"] = {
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
["Montaria para o Estrangeiro"] = {
432503,
},
["Endireitar a Planta"] = {
432504,
432505,
},
["Barreira do Umbral"] = {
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
["Estrepes Explosivos"] = {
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
["Sumir nas Sombras"] = {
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
["Pavão do Firmamento Majestoso"] = {
432558,
},
["Pederneira e Lenha"] = {
432561,
1272120,
},
["Pavão do Raio Solar"] = {
432562,
},
["Fúria Manifesta"] = {
432563,
},
["Pavão do Crepúsculo Estrelado"] = {
432564,
},
["Granizo Negro"] = {
432565,
432603,
432606,
},
["Barreira Subaquática"] = {
432566,
432570,
},
["Sem Tarefas"] = {
432567,
432683,
},
["Saraivada do Caos"] = {
432569,
432592,
432596,
},
["[DNT] Return"] = {
432572,
},
["Raiva Diminuída"] = {
432574,
},
["Sala de Espera"] = {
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
["Montar no Farim"] = {
432590,
432591,
},
["Bucha de Canhão"] = {
432593,
},
["Forma Feérica"] = {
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
["Passochifre Escamargila"] = {
432610,
},
["Ira Infinita"] = {
432615,
452244,
},
["Contribuir com Resquício Gigantesco"] = {
432623,
432632,
},
["Veredito Incontestável"] = {
432626,
432629,
},
["Céus Sentenciosos"] = {
432630,
},
["Fora de combate"] = {
432631,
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
["Evocar Boca de Navalha"] = {
432670,
},
["Cosmetic Transform [DNT]"] = {
432672,
437483,
438307,
438314,
},
["Roubar Saque"] = {
432673,
},
["Evocar Saqueador"] = {
432676,
432677,
},
["Retirada Escavada"] = {
432678,
},
["Restos de Saques"] = {
432684,
432780,
},
["Nascente Congelada"] = {
432775,
},
["Arte Demoníaca: Mãe do Caos"] = {
432794,
},
["Arte Demoníaca: Lorde Abissal"] = {
432795,
},
["Solidariedade"] = {
432802,
},
["Periódico do Sarge"] = {
432803,
},
["Training Spell - Kill Credit"] = {
432808,
},
["Treinamento de Feitiço - Iniciar Convo"] = {
432809,
},
["Ataque Tático"] = {
432813,
439147,
439148,
439149,
},
["Ritual Diabólico: Mãe do Caos"] = {
432815,
},
["Ritual Diabólico: Lorde Abissal"] = {
432816,
},
["Testar Categoria de Alquimia"] = {
432817,
},
["Visual: Faerin Channeled shield"] = {
432819,
},
["Alerta de Emboscada de Tubarão"] = {
432820,
432823,
432853,
},
["Determinação Compartilhada"] = {
432821,
},
["Livrai-nos do Mal"] = {
432834,
1265541,
},
["Ídolo da Determinação Final"] = {
432842,
458053,
459028,
459029,
459033,
459034,
459038,
459039,
},
["Nelle"] = {
432844,
},
["Elo Sombrio"] = {
432847,
},
["Ping: Foreman's office found [DNT]"] = {
432849,
},
["Treinamento de Feitiço - Aura Visível"] = {
432850,
},
["Treinamento de Feitiço - Aura Invisível"] = {
432851,
},
["Treinamento de Feitiço - Efeitos Duplos"] = {
432852,
},
["Estilhaços Negros"] = {
432854,
432855,
432856,
},
["Jogar Flores"] = {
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
["Depondo as Armas"] = {
432866,
},
["Baluarte dos Fracos"] = {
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
["Cantofundo"] = {
432871,
},
["Orbe de Sangue Negro"] = {
432876,
443029,
443030,
443041,
},
["Preparar Caldeirão de Frascos Algari"] = {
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
["Janela de Construção: Caldeirão de Frascos Algari"] = {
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
["Besourinha"] = {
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
["Escuridão Viscosa"] = {
432909,
441216,
441222,
441289,
443150,
447146,
459961,
},
["Aura de Deus Antigo"] = {
432918,
},
["Ressonância de Cantofundo"] = {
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
["Grimório do Observador Ancestral"] = {
432954,
},
["Resgatar Terrano Ferido"] = {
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
["Caldeirão de Frascos Algari"] = {
432962,
},
["Caldeirão de Poções Algari"] = {
432963,
},
["Expor"] = {
432965,
435401,
438845,
1262501,
},
["Guinchado de Alerta"] = {
432967,
438476,
438494,
438495,
439040,
439046,
439059,
},
["Estocada Fase"] = {
432969,
435403,
435410,
446819,
},
["Prayer Visual [DNT]"] = {
432970,
},
["Cuspe Revoltante"] = {
432982,
439177,
},
["Gunked! [DNT]"] = {
432986,
},
["Corcel Implacável"] = {
432990,
442221,
442264,
},
["Vínculos de Irmandade"] = {
432992,
433710,
},
["Relíquia Otimizada"] = {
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
["Ataque Sequencial"] = {
433003,
},
["[DNT]End Fight"] = {
433004,
433005,
467189,
467190,
},
["Bênção da Forja"] = {
433011,
434132,
434255,
},
["Teleporte de Amirdrassil para Ventobravo"] = {
433012,
},
["Garantia Abençoada"] = {
433015,
433019,
},
["Sopro Drenante"] = {
433016,
433027,
},
["Teleporte de Amirdrassil para Hyjal"] = {
433017,
},
["Portal para o Monte Hyjal"] = {
433018,
},
["Teleporte para a Costa Negra"] = {
433020,
},
["Teleporte de Amirdrassil para a Costa Negra"] = {
433021,
433022,
},
["Portal para Costa Negra"] = {
433023,
},
["Teleporte de Amirdrassil para Val'sharah"] = {
433024,
},
["Nevoeiro Denso"] = {
433026,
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
["Teleporte da Costa Negra para Bel'ameth"] = {
433037,
444643,
},
["Portal para Bel'ameth"] = {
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
["Passo Ilusivo"] = {
433040,
444915,
444920,
},
["Ilusão Pálida"] = {
433041,
444928,
},
["Teleporte de Hyjal para Bel'ameth"] = {
433050,
444646,
},
["Fim Necrótico"] = {
433054,
433057,
445252,
445255,
},
["Teleporte de Val'sharah para Bel'ameth"] = {
433055,
444654,
},
["Mochila Cheia de Pedras"] = {
433061,
},
["Cancel Rock Backpack [DNT]"] = {
433062,
},
["Mistura Errada"] = {
433063,
},
["Carry Ribbon [DNT]"] = {
433069,
},
["Fishing (Blue Fishing Pole + Azsuna Bobber) [DNT]"] = {
433070,
},
["Vitória em Hearthstone"] = {
433071,
},
["Algo Errado"] = {
433072,
433648,
},
["Fishing (Blue Fishing Pole + Suramar Bobber) [DNT]"] = {
433073,
},
["Derrota em Hearthstone"] = {
433074,
},
["Fishing (Bamboo Fishing Pole + Valsharah Bobber) [DNT]"] = {
433075,
},
["Grimório do Tirano Torpe"] = {
433076,
},
["Grimório do Tirano da Fúria Sanguinária"] = {
433077,
},
["Grimório do Tirano da Crueza Vil"] = {
433081,
},
["Grimório do Tirano Andarilho do Éter"] = {
433083,
},
["Patinho Adorável"] = {
433085,
},
["Coragem Formulada"] = {
433087,
},
["10.2.5 HSAnn - HS Minion  - Transform - Ragnaros"] = {
433092,
},
["[DNT] Highlight Aura"] = {
433093,
1268725,
},
["Besouriz"] = {
433098,
},
["10.2.5 HSAnn - HS Minion  - Transform - Abomination"] = {
433101,
},
["10.2.5 HSAnn - HS Minion  - Deathrattle - Abomination"] = {
433103,
},
["Orientação Divina"] = {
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
["Bênção de Jani"] = {
433109,
},
["Ponto de Reaparecimento"] = {
433110,
1248809,
},
["Canalização do Olho"] = {
433111,
433487,
433489,
433491,
433494,
433497,
},
["Olho do Clique"] = {
433112,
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
["Copiar Armas"] = {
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
["Deixar que Terminem"] = {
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
["Jogar Card Não Colecionável"] = {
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
["Caiu na Rede, é Peixe"] = {
433170,
433650,
},
["Teleporte de Amirdrassil para a Plumaluna"] = {
433171,
},
["Portal para o Domínio de Plumaluna"] = {
433173,
},
["Teleporte de Plumaluna para Bel'ameth"] = {
433174,
444662,
},
["Lança-chamas Sagrado"] = {
433176,
},
["Minério Saqueado"] = {
433179,
},
["Inspecionar Batedor"] = {
433181,
},
["Excedentes de Poções"] = {
433187,
},
["Frascos Excedentes"] = {
433188,
},
["10.2.5 HSAnn - HS Minion  - Transform - Cairne Bloodhoof"] = {
433192,
},
["10.2.5 HSAnn - HS Minion  - Transform - Baine Bloodhoof"] = {
433193,
},
["Card de Hearthstone: Cruzada Escarlate"] = {
433197,
},
["Ondanegra"] = {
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
["Feixe Perigoso"] = {
433200,
442528,
462892,
462898,
462922,
},
["[DNT] Quest - Kill Credit - Picked Up - Item"] = {
433201,
},
["Card de Hearthstone: Palavra Sombria: Ruína"] = {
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
["Aura Visível"] = {
433223,
},
["Aura Invisível"] = {
433229,
},
["Excedentes de Tubos"] = {
433230,
},
["Conversation/Kill Credit"] = {
433231,
},
["Estalactite Esmagadora"] = {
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
["Evocar Noctigarra"] = {
433243,
433247,
},
["Explosão de Vagonete"] = {
433245,
},
["[DNT] Scenario Aura"] = {
433250,
},
["Explosion Timer [DNT]"] = {
433258,
433259,
},
["Vontade da Máquina"] = {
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
["Tartaruga de Batalha Azul Selvagem"] = {
433281,
},
["Arremesso de Minério"] = {
433285,
453857,
},
["Acerto com Comida"] = {
433286,
},
["Spider Kill Credit [DNT]"] = {
433289,
},
["Nebb and Snubjaw Conversation [DNT]"] = {
433291,
},
["Preparar Caldeirão de Poções Algari"] = {
433292,
433293,
433294,
},
["Janela de Construção: Caldeirão de Poções Algari"] = {
433295,
},
["Algari Potion Cauldron Tracker (DNT)"] = {
433296,
433297,
},
["Card de Hearthstone: Yeti Ventogelante"] = {
433298,
},
["Card de Hearthstone: Gato de Rua"] = {
433299,
},
["Card de Hearthstone: Mantenedora do Bosque"] = {
433300,
},
["Infestação Parasítica"] = {
433301,
},
["Card de Hearthstone: Abominação"] = {
433302,
},
["Card de Hearthstone: Golem Arcano"] = {
433303,
},
["Card de Hearthstone: Anciente da Tradição"] = {
433304,
},
["Card de Hearthstone: Hogger"] = {
433305,
},
["Card de Hearthstone: Barão Geddon"] = {
433306,
},
["Card de Hearthstone: Bênção dos Reis"] = {
433307,
},
["Holding an Egg [DNT]"] = {
433308,
},
["Card de Hearthstone: Mísseis Arcanos"] = {
433309,
},
["Card de Hearthstone: Explosão Arcana"] = {
433310,
},
["Card de Hearthstone: Tiro Arcano"] = {
433311,
},
["Card de Hearthstone: Ignimpacto"] = {
433312,
},
["Card de Hearthstone: Nevasca"] = {
433313,
},
["Pedra de Regresso Card: Retidão"] = {
433314,
},
["Card de Hearthstone: Preparação"] = {
433315,
},
["Card de Hearthstone: Demossauro Carregado"] = {
433316,
},
["Card de Hearthstone: Dance, Inseto"] = {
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
["Indumentária: Coleção de Cor de Lavanda do Folião da Primavera"] = {
433352,
},
["[DNT] Item - Rocket - Land"] = {
433353,
},
["Retornar à Entrada da Masmorra"] = {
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
["Muralha de Enxameões"] = {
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
["Extrair Gema"] = {
433397,
436521,
1223467,
},
["[DNT] Tutorial Complete"] = {
433399,
},
["Carga de Deslizantes"] = {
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
["Mina de Teia"] = {
433409,
433419,
},
["Guinchado Temível"] = {
433410,
},
["Evacuação"] = {
433413,
},
["Kill Credit - Large [DNT]"] = {
433415,
},
["Override Bar [DNT]"] = {
433416,
460465,
472569,
},
["Desmontar da Corventa"] = {
433420,
434516,
},
["Mina de Balão de Seda Nerubiana - Longa"] = {
433423,
},
["Evocar Grifadin"] = {
433424,
},
["Fade Web - 2.5"] = {
433429,
433437,
},
["Web - 2.5"] = {
433430,
},
["Marcador de Aparecimento de Cadáver"] = {
433431,
},
["Web - 5"] = {
433435,
},
["[DNT] Alleria holding blade"] = {
433439,
},
["Web - 10"] = {
433440,
},
["Fade Web - 10"] = {
433441,
},
["Lançamento de Teia"] = {
433448,
433449,
433450,
433513,
458982,
459000,
459004,
459006,
459012,
},
["Grimório do Observador Maldito"] = {
433451,
},
["Grimório do Observador Zeloso"] = {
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
["Grimório do Observador Empanturrado de Mana"] = {
433456,
},
["Grimório do Observador Atroz"] = {
433467,
},
["Grimório do Observador Pestilento"] = {
433468,
},
["Grimório do Observador Sussurrante"] = {
433469,
},
["[DNT] Revive Teammate - Override"] = {
433470,
},
["[DNT] Revive"] = {
433471,
},
["Lâminas Fase"] = {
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
["Clicar no Olho"] = {
433488,
433490,
433492,
433495,
433498,
},
["[DNT] Web Wall - Aura"] = {
433493,
},
["Subir no Voador de Fuga"] = {
433496,
442291,
},
["Tocha Saqueada"] = {
433500,
436338,
440810,
},
["Presas Cravadas"] = {
433509,
},
["Ressuscitação de Membro da Equipe"] = {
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
["Grimório do Clarão Sombrio Zorothiano"] = {
433532,
},
["Grimório do Clarão Sombrio Eredathiano"] = {
433533,
},
["Grimório do Clarão Sombrio Abissal"] = {
433534,
},
["Grimório do Clarão Sombrio Molda-Fendas"] = {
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
["Card de Hearthstone: Caerne Casco Sangrento"] = {
433543,
},
["Reserva de Ânimo"] = {
433547,
},
["Cristalização"] = {
433549,
433666,
433667,
433668,
433670,
433673,
453210,
453250,
},
["Rito da Santificação"] = {
433550,
433568,
},
["10.2.5 HSAnn - HS Minion  - Transform - Arcane Golem"] = {
433553,
},
["Puxando o Ovo de Ouro"] = {
433555,
433556,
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
["Movimento do Ovo de Ouro"] = {
433563,
443467,
},
["10.2.5 HSAnn - HS Minion  - Battlecry - Grover Tender"] = {
433564,
},
["Nebb Follower Maintain Aura [DNT]"] = {
433566,
},
["Entrada da Máquina Toupeira"] = {
433567,
},
["10.2.5 HSAnn - HS Minion  - Battlecry - Arcane Golem"] = {
433570,
},
["Rito da Adjuração"] = {
433583,
433584,
433682,
},
["Borrifado!"] = {
433600,
433651,
},
["10.2.5 HSAnn - HS Table - Table Turn Aura"] = {
433601,
},
["Flame Visual"] = {
433602,
},
["Fio de Acerto Crítico"] = {
433609,
443197,
443207,
443216,
452599,
452607,
452615,
463469,
},
["Fio de Aceleração"] = {
433610,
443195,
443205,
443214,
452593,
452601,
452609,
452617,
},
["Fio de Sorver"] = {
433611,
443194,
443204,
443213,
452594,
452602,
452610,
452618,
},
["Fio de Maestria"] = {
433612,
443193,
443202,
443212,
452595,
452603,
452611,
452619,
},
["Fio de Velocidade"] = {
433613,
443200,
443210,
443220,
452623,
452624,
452625,
452626,
},
["Fio de Vigor"] = {
433614,
443199,
443209,
443218,
452597,
452605,
452613,
452621,
},
["Fio de Versatilidade"] = {
433615,
443198,
443208,
443217,
452598,
452606,
452614,
452622,
},
["Por Quem os Sinos Dobram"] = {
433618,
},
["Indumentária: Traje de Cor de Lavanda do Folião da Primavera"] = {
433644,
},
["Alternate End [DNT]"] = {
433645,
},
["10.2.5 HSAnn - HS Minion  - Transform - Gnoll - Hogger End of Your Turn"] = {
433652,
},
["Tesouro Saqueado"] = {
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
["Totem da Água de Ruska"] = {
433676,
},
["Carregando Pedregulho"] = {
433678,
433702,
433703,
433704,
433705,
433706,
},
["[DNT] Clues Kill Credit"] = {
433680,
},
["Curvar-se"] = {
433684,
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
["Sair do Vagonete"] = {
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
["Channel: Show-Off (Shadow) [DNT]"] = {
433709,
},
["Rasgaterra"] = {
433712,
433714,
433715,
},
["Shadow Portal Visual"] = {
433713,
},
["Uno com a Escuridão"] = {
433716,
},
["Égide de Altaforja"] = {
433720,
434904,
463154,
},
["Água da Nascente Primeva"] = {
433726,
},
["Cortar a Teia"] = {
433727,
433756,
433836,
},
["Canalização de Cristal"] = {
433729,
},
["Água da Nascente Purificada"] = {
433734,
434218,
},
["[DNT] Eadweard Area"] = {
433735,
},
["Lançador de Gravidade Gnômico"] = {
433743,
433744,
433783,
433784,
433787,
433789,
433793,
433851,
},
["Enxame Incessante"] = {
433746,
433747,
433781,
450969,
450981,
1242046,
},
["Crescimento Protetor"] = {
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
["Ambição do Traidor Elevada"] = {
433763,
},
["Gryphon Ride [DNT]"] = {
433764,
433767,
439842,
1312039,
1312041,
},
["Olho do Enxame"] = {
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
["Talho Agarrador"] = {
433785,
},
["Immune to Prey [DNT]"] = {
433788,
},
["Algibeira de Brasões Despertos do Draco"] = {
433790,
},
["Raísso"] = {
433791,
},
["Energia Errática"] = {
433795,
433796,
433798,
1246224,
},
["Bolsa de Brasões Despertos do Dragonetinho"] = {
433800,
},
["Hap'he"] = {
433802,
},
["[DNT] Play Anduin Struggle RTC"] = {
433812,
},
["Derrota!"] = {
433816,
1227455,
},
["TEMP [DNT]"] = {
433818,
1217174,
},
["Indumentária: Kit da General Patrulheira Sombria"] = {
433822,
},
["Pele da Terra"] = {
433823,
},
["Gelo da Nascente"] = {
433826,
433829,
},
["Onda Onírica"] = {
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
["Olhos das Sentinelas"] = {
433839,
},
["Inspecionar Corpo"] = {
433842,
},
["Ritos da Chama"] = {
433846,
},
["Ritos do Relâmpago"] = {
433847,
},
["Ritos do Metal"] = {
433848,
},
["Teste de Ângulo"] = {
433849,
},
["Sleep Zzz [DNT]"] = {
433852,
},
["10.2.5 HSAnn - HS Spell  - Attack - Forbidden Words"] = {
433854,
},
["Lightning Strike - Impact [DNT]"] = {
433860,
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
["Habilidade de Companheiro"] = {
433878,
},
["Acelerar!"] = {
433881,
},
["10.2.5 HSAnn - HS Spell  - Attack - Shadow Word: Ruin"] = {
433886,
},
["Seta Infernal"] = {
433891,
434506,
},
["Golpe Vampírico"] = {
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
["Levantando o Felino"] = {
433904,
440657,
440659,
440660,
472374,
},
["Determinação do Profeta"] = {
433905,
},
["[DNT] Summon Cat"] = {
433906,
},
["Teleporte de Ventobravo para Bel'ameth"] = {
433910,
444656,
},
["Teleporte: Amirdrassil"] = {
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
["Barragem Instável"] = {
433930,
434021,
434022,
434070,
434071,
434072,
},
["Nature Beam [DNT]"] = {
433933,
},
["Transformação Recente"] = {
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
["Cálice do Dragão Pequetito"] = {
433944,
},
["Reforçado por Raio"] = {
433946,
},
["[DNT] Awakening The Machine Start/Teleport"] = {
433947,
},
["Histórico"] = {
433948,
},
["[DNT] Helm Credit - Elemental"] = {
433950,
},
["Aplicar Cataplasma"] = {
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
["Escavar!"] = {
433964,
},
["Bomba Arathi"] = {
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
["[DNT] Broadcast Text"] = {
433971,
},
["Chapéu de Explorador Pequetito"] = {
433972,
},
["Aquecedor de Ouvido Pequetito"] = {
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
["Forma Voadora de Worgen"] = {
434017,
},
["Prospecção: Algari"] = {
434018,
},
["Trituração Algari"] = {
434020,
},
["RAF No AI Re-evaluate"] = {
434023,
},
["Desbloquear Autoajuste de Conteúdo"] = {
434024,
434025,
1234839,
1234840,
},
["[DNT] Mechano-Hog Timer"] = {
434026,
},
["Missões Mundiais e Modo Aventura"] = {
434027,
1234841,
},
["[DNT] Player Tracker - Has Not Killed"] = {
434032,
},
["Chão Ensopado de Sangue"] = {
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
["Habilidade das Imersões"] = {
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
["Barragem de Fogo Negro"] = {
434049,
434053,
434109,
434116,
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
["Evocar Veículo Canhão"] = {
434068,
},
["Large Site - Pull Weeds 1 - Talking Head"] = {
434074,
},
["Large Site - Pull Weeds 2 - Talking Head"] = {
434076,
},
["Reverberação Sombria"] = {
434077,
434078,
},
["[DNT] Awakening The Machine End/Teleport"] = {
434082,
},
["10.2.5 HSAnn - HS Minion - Buff - Hand of Protection"] = {
434086,
},
["Card de Hearthstone: Mão da Proteção"] = {
434088,
},
["Fios da Fiandeira"] = {
434089,
434090,
434091,
434093,
434113,
439779,
439781,
439782,
439783,
439784,
439801,
442037,
442038,
451124,
456170,
459649,
465674,
},
["Tempo Engarrafado"] = {
434097,
434099,
434104,
434117,
434134,
},
["Conversation Aura - Sitting: Talk/Point/Question/Yes/No/Cry/Cheer [DNT]"] = {
434103,
},
["Segurar Guarda-sol"] = {
434106,
},
["Laçar Besouro"] = {
434115,
},
["Besouro Laçado"] = {
434118,
},
["Rompimento da Teia da Fiandeira"] = {
434119,
439778,
},
["[DNT]Cancel Beetle Lasso"] = {
434121,
},
["[DNT]Wrangle Beetle Kill Credit"] = {
434124,
},
["Fortitude Sangrenta"] = {
434136,
},
["Florada do Sonho"] = {
434141,
},
["Earthen Healing Pool VFX [DNT]"] = {
434142,
},
["Inflição do Lamento"] = {
434143,
434144,
460049,
},
["Lanches de Papagaio"] = {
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
["Dádiva dos San'layn"] = {
434152,
434153,
},
["Ordens de Serviço"] = {
434156,
434158,
434161,
},
["Força Visceral"] = {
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
["Bala de Draconídeo Antiga"] = {
434173,
},
["Dente Lascado"] = {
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
["Caos Ambiental"] = {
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
["Poder do Sonho"] = {
434220,
},
["Aplicar Feromônios"] = {
434225,
434232,
441850,
441852,
441853,
441857,
441955,
444978,
444980,
445199,
},
["Boneco de Neve Estranho"] = {
434228,
434243,
434247,
},
["Fera Sangrenta"] = {
434237,
439226,
460605,
},
["[DNT] Build the Set - Rock01"] = {
434241,
},
["Coágulo de Sangue"] = {
434242,
439209,
439210,
},
["Sangue é Vida"] = {
434246,
434260,
434273,
},
["Controle do Sonho"] = {
434249,
},
["Ímpeto Sombrio de Alleria"] = {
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
["Pacto dos San'layn"] = {
434261,
},
["[DNT]Complete Beetle Ranch Tracking Quests"] = {
434262,
},
["Cheiro Sanguíneo"] = {
434263,
},
["Erupção de Cinzagris"] = {
434264,
},
["Rope Beam [DNT]"] = {
434265,
},
["Mudança de Foco"] = {
434266,
},
["Chuá do Pato"] = {
434268,
434269,
},
["Descontrole Elemental"] = {
434271,
434272,
434276,
434282,
434287,
434290,
434297,
434305,
434306,
434307,
434308,
434309,
434331,
434332,
434333,
434334,
434335,
434336,
434342,
434343,
434344,
434345,
434346,
434347,
},
["Golpe de Lança de Faerin"] = {
434277,
},
["10.2.5 HSAnn - HS Table - Stool - Sit at Stool"] = {
434278,
},
["Segurando Pavio"] = {
434279,
450651,
450652,
450653,
},
["Eco do Renilace"] = {
434281,
434299,
},
["Transformação em Sombra"] = {
434283,
},
["[DNT]Ping Beetle Aura"] = {
434286,
},
["Lendo Catálogo"] = {
434292,
},
["Bombardeios"] = {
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
["Hospitalidade do Leste"] = {
434303,
},
["[DNT]Scarab Lord Power Bar Color"] = {
434304,
},
["Aranita Territorial"] = {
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
["Cristal de Cargafunda"] = {
434339,
},
["[DNT] Currency Reward"] = {
434340,
434341,
},
["Apply Poultice Poison Splash [DNT]"] = {
434349,
},
["Evocar Patos"] = {
434351,
434352,
},
["Vínculos Surekianos"] = {
434353,
441584,
441667,
442384,
442449,
442632,
442814,
442863,
},
["Clarão Abrasante"] = {
434360,
434362,
434363,
},
["[DNT] CTF Turn In Circle Visual"] = {
434368,
},
["[DNT] Horde Capture"] = {
434375,
},
["Barrilete de Hidromel Cinzagris"] = {
434378,
437172,
},
["Reprogramar Umbrovisor"] = {
434380,
},
["[DNT] Holographic Emitter Projection"] = {
434389,
},
["Onda Ácida"] = {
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
["Raide Desperto"] = {
434417,
},
["[DNT] Grave Res Monitor"] = {
434419,
},
["Ceifa Turbinada"] = {
434421,
},
["Batida com Gancho"] = {
434437,
468587,
},
["Waterworks Final Lever Activation Credit [DNT]"] = {
434440,
},
["Forma Oculta"] = {
434448,
},
["Rescue Arathi Villager  [DNT]"] = {
434450,
434472,
},
["Chefe Mundial - Strunraan"] = {
434451,
},
["Chefe Mundial - Basrikron"] = {
434452,
},
["Pôr Brasamel Grudento"] = {
434453,
},
["Chefe Mundial - Bazual"] = {
434455,
},
["Chefe Mundial - Liskanoth"] = {
434456,
},
["Chefe Mundial - Anciãos Zaqali"] = {
434457,
},
["Chefe Mundial - Aurostor"] = {
434458,
},
["Armadurado Infinito"] = {
434462,
},
["Rescue Arathi Villager [DNT]"] = {
434463,
},
["Pôr Cinzagris Fervente"] = {
434464,
},
["Pôr Pólen Explosivo"] = {
434467,
},
["Somnigarra Cruel"] = {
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
["Cenas Relativas"] = {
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
["Marca da Lua"] = {
434496,
434497,
434499,
434501,
},
["[DNT] Serving Cinderbrew"] = {
434502,
},
["Virar Cinzagris"] = {
434505,
},
["Cinzagris até a Tampa"] = {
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
["Pausar Preparação"] = {
434517,
},
["Armadurado!"] = {
434522,
},
["Remover Defesa"] = {
434525,
},
["WAShovelLoop Channel w/ Shovel"] = {
434529,
1251327,
},
["Âmbar Sólido"] = {
434536,
},
["Âmbar Mortal"] = {
434537,
},
["Âmbar Veloz"] = {
434538,
},
["Âmbar Primoroso"] = {
434539,
},
["Âmbar Versátil"] = {
434540,
},
["Esmeralda Mortal"] = {
434541,
},
["Esmeralda Veloz"] = {
434542,
},
["Esmeralda Primorosa"] = {
434543,
},
["Esmeralda Versátil"] = {
434544,
},
["Ônix Mortal"] = {
434545,
},
["Ônix Veloz"] = {
434546,
},
["Ônix Primoroso"] = {
434547,
},
["Ônix Versátil"] = {
434548,
},
["Rubi Mortal"] = {
434549,
},
["Rubi Veloz"] = {
434550,
},
["Rubi Primoroso"] = {
434551,
},
["Rubi Versátil"] = {
434552,
},
["Safira Mortal"] = {
434553,
},
["Safira Veloz"] = {
434554,
},
["Safira Primorosa"] = {
434555,
},
["[DNT] 11.0 Z1 - Theater - Award Participation - 3 (RPS)"] = {
434556,
},
["[DNT] RP Chat Bubble on Kalecgos"] = {
434557,
},
["Safira Versátil"] = {
434563,
},
["[DNT] Spider Vehicle"] = {
434564,
},
["Disparar Teia"] = {
434571,
1232646,
},
["Adjust Credit [DNT]"] = {
434572,
},
["Empurrar Vagonete Vazio"] = {
434575,
},
["Estupor Ácido"] = {
434576,
439787,
},
["Reset Credit [DNT]"] = {
434580,
},
["Águas Minerais"] = {
434581,
448314,
},
["Cancel Defense Scene [DNT]"] = {
434585,
},
["Evocar Demônio Superior"] = {
434587,
457578,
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
["Armadilhas de Aço"] = {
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
["Pena de Corventa"] = {
434625,
},
["[DNT] Mask Carved"] = {
434626,
454569,
},
["[DNT] 11.0 Z1 - Theater - Award Participation - 5 (RPS)"] = {
434629,
},
["Event if Ch3 Q02a/b Both Accepted [DNT]"] = {
434641,
435225,
},
["Banho Mineral"] = {
434646,
434647,
434648,
},
["Bombas Arathi"] = {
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
["Bomba Arathi Faiscante"] = {
434668,
},
["Soltar Bomba Arathi"] = {
434669,
},
["Dardo Necrótico"] = {
434673,
},
["[DNT] Drink Tray"] = {
434685,
},
["Medo do Batedor"] = {
434686,
},
["Coragem do Batedor"] = {
434687,
},
["Derrubar Bebidas"] = {
434692,
434694,
470006,
470007,
},
["Auxílio das Corventas"] = {
434696,
434708,
434843,
461849,
461868,
465354,
},
["Esmagamento Brutal"] = {
434697,
434702,
},
["Carregar Terrano"] = {
434699,
434719,
434720,
},
["Amaciado"] = {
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
["Feromônios de Azj-Kahet"] = {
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
["Bomba Incendiária Antifúngica"] = {
434736,
},
["Cumprimentos do Chef"] = {
434743,
434745,
},
["Jogar Cadeira"] = {
434756,
434758,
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
["Marca do Ceifeiro"] = {
434765,
436304,
439594,
439843,
448473,
},
["TBD Earthen DPS Trinket Spell"] = {
434768,
},
["Discurso Apocalíptico"] = {
434769,
434770,
},
["Caneca Malvada"] = {
434773,
},
["Transcendência: Espíritos Vinculados"] = {
434774,
},
["Disputa Carnívora"] = {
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
["Teia Abaixo"] = {
434781,
434783,
434785,
442227,
442243,
},
["Pólen Explosivo"] = {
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
["Pulito"] = {
434792,
},
["Barragem Ressoante"] = {
434793,
434796,
439347,
},
["Corda da Liga dos Exploradores"] = {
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
["Recuo do Enxameão"] = {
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
["Doutrinação Vociferante"] = {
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
["Aterrissagem Forçada!"] = {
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
["Trabalhar Canal com Picareta"] = {
434875,
},
["[DNT] Player Vehicle Aura - Barrel"] = {
434878,
},
["[DNT] Ride Party Leader"] = {
434879,
},
["Bomba Estelar"] = {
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
["Desprezo de Hekima"] = {
434884,
},
["[DNT] Teleport to Party Leader"] = {
434885,
},
["Item de Teste A"] = {
434886,
434891,
},
["Item de Teste B"] = {
434887,
434893,
434895,
434897,
434899,
},
["[DNT] Barrel Glider"] = {
434902,
},
["DNT In the game!"] = {
434911,
},
["Cheat to Hunger Phase"] = {
434913,
},
["Chapéu Dedetizador"] = {
434916,
},
["Zirix Credit [DNT]"] = {
434917,
},
["Acabar com Zirix!"] = {
434918,
},
["Rápido e Doloroso"] = {
434919,
443560,
469169,
},
["Fulminação Descalibrada"] = {
434921,
435516,
},
["Influência Duradoura"] = {
434923,
434926,
},
["Fulminação Recente"] = {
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
["Solidez das Montanhas"] = {
434970,
437152,
456303,
},
["P3 Health Trigger"] = {
434984,
434985,
},
["Farejar Trufas"] = {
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
["Carne para o Ar"] = {
434998,
434999,
435000,
435003,
435004,
},
["Ofensa Sufocante"] = {
435005,
},
["Torrente de Morte Gélida"] = {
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
["Deslindar"] = {
435028,
},
["Ampola de Óleo Essencial"] = {
435035,
435055,
455009,
},
["Discus Dourado"] = {
435044,
},
["Queima-bruma Mogu"] = {
435082,
},
["Surfista Celeste"] = {
435084,
},
["Bênção da Chama Sagrada"] = {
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
["Moer Tijolo de Barro"] = {
435096,
},
["[DNT] Kill Credit Clay"] = {
435098,
435529,
436300,
},
["Corcel da Ventania Arrojado"] = {
435103,
},
["Corcel da Ventania Silvestre"] = {
435107,
},
["Corcel da Ventania Chuvassol"] = {
435108,
},
["Surfa-ventos Emplumado"] = {
435109,
},
["Sem Dono"] = {
435114,
},
["Quílen Guardião"] = {
435115,
},
["Quílen Marmóreo"] = {
435118,
},
["[DNT]Feral Beetle Dig Visual"] = {
435121,
},
["Garça Áurea de Montaria"] = {
435123,
},
["Garça Luxuosa de Montaria"] = {
435124,
},
["Garça Tropical de Montaria"] = {
435125,
},
["Garça Prateada de Montaria"] = {
435126,
},
["Garça Rosa de Montaria"] = {
435127,
},
["Garça Clara de Montaria"] = {
435128,
},
["Tempero do Chef"] = {
435129,
435130,
435311,
},
["Bode de Montaria Nevado"] = {
435131,
},
["Bode de Montaria Capuzinho Vermelho"] = {
435133,
},
["Delicioso"] = {
435135,
},
["Açoite Peçonhento"] = {
435136,
},
["[DNT] Player In Ulgrax Arena"] = {
435137,
},
["Dentro da Máquina - Abandonar"] = {
435140,
},
["Pacto do Mortífero"] = {
435141,
440476,
443920,
},
["Dentro da Máquina - Abandonar - Teleporte"] = {
435142,
},
["Gritacéu Sangrento"] = {
435145,
},
["Pterrorasa Noturno"] = {
435146,
},
["Pterrordax Jade"] = {
435147,
},
["Jaganata de Cobalto"] = {
435149,
},
["Jaganata de Ferrovil"] = {
435150,
},
["Tigre de Montaria Shado-pan Roxo"] = {
435153,
},
["Segurar Mel de Fogo"] = {
435155,
},
["Emanação de Luz"] = {
435156,
},
["Mushan Andarrio"] = {
435160,
},
["Fera Mushan Alvapele"] = {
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
["Luz Cristalizada"] = {
435228,
435269,
},
["[DNT] Helm Credit - Dragonkin"] = {
435229,
},
["Blasfemita Perceptiva"] = {
435230,
435488,
},
["Evocar ZZ-01-47"] = {
435231,
435236,
441581,
441582,
441753,
441754,
},
["Quebra-medo"] = {
435238,
435240,
435242,
},
["Frenesi Podre"] = {
435239,
},
["Holo de Dagran Ativo"] = {
435264,
},
["11.0 Z2 - CH3 - Q8 - Dagran Holo Creation"] = {
435266,
},
["Cosmetic Swirl"] = {
435267,
},
["Lançar Freyabrisa"] = {
435273,
435773,
},
["Forçar Tranca"] = {
435274,
1254729,
},
["Flecha da Geada"] = {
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
["Skardyn Massa"] = {
435282,
},
["Shadowvein Power Substation Activation Credit [DNT]"] = {
435284,
},
["Modificadores de Tanque"] = {
435285,
1266066,
1266073,
},
["Indumentária: Fardo da Justiça Implacável Rebrilhante"] = {
435299,
},
["Indumentária: Fardo da Justiça Implacável do Brilho Lunar"] = {
435300,
},
["Emissão Tóxica"] = {
435301,
},
["Emissão Tóxica (Dano)"] = {
435302,
},
["Kill Credit and Summon"] = {
435303,
},
["Sombras Sorrateiras"] = {
435304,
435305,
435307,
435309,
},
["Eternal Flame Corrupted [DNT]"] = {
435306,
},
["Investida Leve"] = {
435308,
},
["Ramos Enlerdantes"] = {
435310,
},
["Speech Client Scene"] = {
435315,
},
["[DNT] Speech Client Scene - Unit Kill Credit"] = {
435316,
},
["Blasfemita Culminante"] = {
435318,
435500,
},
["Blasfemita Esquiva"] = {
435319,
435501,
},
["Pedra-sangrenta Perpétua"] = {
435320,
435550,
435551,
},
["Pedra-sangrenta Cognitiva"] = {
435321,
},
["Pedra-sangrenta Determinada"] = {
435322,
},
["Ampola Dourada"] = {
435323,
},
["Lapidador de Gemas Entalhado"] = {
435324,
},
["Lente Decorativa"] = {
435325,
},
["Pedra Marmorizada"] = {
435326,
},
["Prisma Invertido"] = {
435327,
},
["Areia de Caverna Peneirada"] = {
435329,
},
["Cristal de Energia Agourento"] = {
435330,
},
["Lentes Focalizadoras Elementais"] = {
435331,
461177,
461180,
461185,
461190,
461191,
461192,
461193,
},
["Pedra Nula Prismática"] = {
435332,
435992,
436023,
},
["Luz Estelar Capturada"] = {
435333,
460521,
460527,
460529,
},
["Engaste do Joalheiro Magnífico"] = {
435334,
438737,
},
["Prisma de Âmbar Algari"] = {
435337,
},
["Prisma de Esmeralda Algari"] = {
435338,
},
["Prisma de Rubi Algari"] = {
435339,
},
["[DNT] Play Faerin Rallying Speech RTC"] = {
435340,
},
["Plantar Semente de Khaz Algar"] = {
435343,
},
["[DNT] Kill Credit Combine Honey + Clay"] = {
435345,
},
["Misturar Mel e Barro"] = {
435347,
},
["[DNT] 11.0 Z1 - Max Level - 03A - Totem Backpack (RPS)"] = {
435364,
},
["[DNT] 11.0 Z1 - Max Level - 03A - Remove Totem (RPS)"] = {
435365,
},
["Tempostade"] = {
435366,
435367,
438549,
},
["Interagir com o Almofariz"] = {
435368,
},
["Prisma de Ônix Algari"] = {
435369,
},
["Prisma de Safira Algari"] = {
435370,
},
["Lupas Radiantes"] = {
435371,
},
["Lupas Extravagantes"] = {
435372,
},
["Estilhaço do Sortílego"] = {
435373,
},
["Cristal do Encantador"] = {
435374,
},
["Lupa para Destros"] = {
435375,
},
["Inspetor de Fonte do Forjador"] = {
435376,
},
["Óculos do Contador de Histórias"] = {
435377,
},
["Supralupas do Romancista"] = {
435378,
},
["Elo Maleável"] = {
435379,
},
["Pingente Maleável"] = {
435380,
},
["Vínculo da Vinculação"] = {
435382,
},
["Medalhão de Pedra Preciosa Fraturada"] = {
435383,
},
["Anel da Confecção Terrana"] = {
435384,
},
["Amuleto da Confecção Terrana"] = {
435385,
},
["Sinete do Competidor Algari"] = {
435386,
},
["Amuleto do Competidor Algari"] = {
435387,
},
["Pedra Memorial"] = {
435389,
435792,
},
["Íris do Embelezamento"] = {
435391,
435608,
},
["Blasfêmia Cúbica"] = {
435392,
438874,
},
["Noite Sem Estrelas"] = {
435405,
435411,
435413,
435414,
435415,
436705,
438113,
440709,
},
["Detonação do Cogumelo de Mina"] = {
435409,
},
["Agarrão no Inimigo"] = {
435412,
},
["Pressão Subindo..."] = {
435416,
},
["Trigger Aura"] = {
435417,
},
["E Subindo..."] = {
435421,
},
["Seleção Azul"] = {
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
["O Cristal Muda"] = {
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
["Eclosão Tóxica"] = {
435437,
435440,
},
["Aparecimento de Fingir de Morto (Coberto de insetos)"] = {
435438,
},
["Battery Visible [DNT]"] = {
435441,
},
["Micopsicose"] = {
435453,
},
["Pôr Mel de Fogo no Chão"] = {
435456,
},
["Barrilete de Cinzagris"] = {
435458,
},
["Companheiro de Primeira"] = {
435460,
},
["(DNT) Cancel Aura - Cinderbrew Keg"] = {
435464,
},
["Armadilha Abissal"] = {
435475,
440771,
441228,
441229,
},
["Flauta de Camaradinha Fúngico"] = {
435479,
},
["(DNT) Nerubian Burrow Explosion"] = {
435480,
},
["Tecelão de Corrente Sedosa"] = {
435482,
439897,
},
["[DNT] Area Target Aura"] = {
435483,
},
["Bomba Ferrenha"] = {
435485,
435499,
},
["Regicídio"] = {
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
["Soro do Prazer Irrestrito"] = {
435487,
438592,
},
["Apito de Huberta"] = {
435490,
},
["Concocção: Beijo da Morte"] = {
435493,
440235,
},
["Quebre a Perna!"] = {
435494,
436686,
},
["Cinto de Ampolas"] = {
435496,
},
["Faca Ritualística de Vínculo Sombrio"] = {
435502,
440389,
},
["Capa de Livro"] = {
435503,
},
["Garrafa de Cinzagris"] = {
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
["Canalizar: Culinária (Frigideira Arathi)"] = {
435519,
},
["Random Picker [DNT]"] = {
435521,
465280,
},
["Aplicar Bálsamo de Mel"] = {
435528,
},
["[DNT] 11.0 Z1 - Max Level - 03 Phasing"] = {
435553,
},
["[DNT] 11.0 Z1 - Max Level - 03A - Undo All (RPS)"] = {
435555,
},
["Ver Zona de Pouso no Lago Rachado"] = {
435559,
},
["Semear o Amor!"] = {
435560,
435566,
435567,
439517,
452705,
},
["[DNT] Kill Credit Throw Honey"] = {
435561,
},
["Mandíbula Esmagadora"] = {
435568,
},
["Ensemble: 5.0 - CLOTH_DUNGEONCLOTH_C_06 - Original"] = {
435574,
},
["Ensemble: 5.0 - CLOTH_DUNGEONCLOTH_C_06 - Purple"] = {
435575,
},
["Ensemble: 5.0 - CLOTH_DUNGEONCLOTH_C_06 - Red"] = {
435576,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_01 - Blue"] = {
435577,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_01 - Green"] = {
435578,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_01 - Red"] = {
435580,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_02 - Blue"] = {
435581,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_02 - Original"] = {
435582,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_02 - White"] = {
435587,
},
["[DNT] Cinderbrew Bomb"] = {
435588,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_L_01 - Green"] = {
435589,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_L_01 - Purple"] = {
435590,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_L_01 - Red"] = {
435591,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_M_01 - Blue"] = {
435592,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_M_01 - Green"] = {
435593,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_M_01 - Red"] = {
435594,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_N_01 - Blue"] = {
435595,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_N_01 - Original"] = {
435596,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_N_01 - Purple"] = {
435597,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_L_01 - Green"] = {
435598,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_L_01 - Red"] = {
435599,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_L_01 - Tan"] = {
435600,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_M_01 - Blue"] = {
435601,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_M_01 - Dark"] = {
435602,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_M_01 - Original"] = {
435603,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_N_01 - Discipline"] = {
435604,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_N_01 - Shadow"] = {
435605,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_N_01 - Holy"] = {
435606,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_L_01 - Green"] = {
435612,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_L_01 - Purple"] = {
435613,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_L_01 - Red"] = {
435614,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_M_01 - Brown"] = {
435616,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_M_01 - Purple"] = {
435617,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_M_01 - Grey"] = {
435618,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_N_01 - Gold"] = {
435619,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_N_01 - Red"] = {
435621,
},
["Que Chova a Saraivada!"] = {
435622,
436958,
442482,
442483,
442484,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_N_01 - Blue"] = {
435623,
},
["Ensemble: 5.0 - CLOTH_REPUTATION_C_01 - Black"] = {
435624,
},
["Ensemble: 5.0 - CLOTH_REPUTATION_C_01 - Blue"] = {
435625,
},
["Ensemble: 5.0 - CLOTH_REPUTATION_C_01 - Yellow"] = {
435626,
},
["Ensemble: 5.0 - CLOTH_SHADOWPAN_A_01 - Dark"] = {
435627,
},
["Ensemble: 5.0 - CLOTH_SHADOWPAN_A_01 - Original"] = {
435628,
},
["Ensemble: 5.0 - LEATHER_DUNGEONLEATHER_C_06 - Black"] = {
435629,
},
["Ensemble: 5.0 - LEATHER_DUNGEONLEATHER_C_06 - Original"] = {
435630,
},
["Ensemble: 5.0 - LEATHER_DUNGEONLEATHER_C_06 - Red"] = {
435631,
},
["Ensemble: 5.0 - LEATHER_DUNGEONLEATHER_C_06 - Yellow"] = {
435632,
},
["Constrição Fúngica"] = {
435633,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_01 - Dark"] = {
435634,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_01 - Light"] = {
435635,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_01 - Original"] = {
435636,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_01 - Red"] = {
435637,
},
["[DNT] Blow Up!"] = {
435639,
},
["[DNT] Shoot Bomb"] = {
435640,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_02 - Black"] = {
435641,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_02 - Brown"] = {
435642,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_02 - Crimson"] = {
435643,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_02 - Indigo"] = {
435644,
},
["Ensemble: 5.0 - LEATHER_PANPROG_B_01 - Blue (No Head / Shoulder)"] = {
435645,
},
["Ensemble: 5.0 - LEATHER_PANPROG_B_01 - Red (No Head / Shoulder)"] = {
435646,
},
["Ensemble: 5.0 - LEATHER_PANPROG_B_01 - White (No Head / Shoulder)"] = {
435647,
},
["Ensemble: 5.0 - LEATHER_REPUTATION_C_01 - Blue"] = {
435648,
},
["Ensemble: 5.0 - LEATHER_REPUTATION_C_01 - Brown"] = {
435650,
},
["Ensemble: 5.0 - LEATHER_REPUTATION_C_01 - Red"] = {
435652,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_L_01 - Aqua"] = {
435653,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_L_01 - Yellow"] = {
435654,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_L_01 - Red"] = {
435656,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_M_01 - Green"] = {
435658,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_M_01 - Red"] = {
435659,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_M_01 - Blue"] = {
435660,
},
["CinzaBUM!"] = {
435661,
435788,
435797,
435804,
436900,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_N_01 - Dark"] = {
435662,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_N_01 - Original"] = {
435663,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_N_01 - Light"] = {
435664,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_L_01 - White"] = {
435665,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_L_01 - Brown"] = {
435666,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_L_01 - Black"] = {
435667,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_M_01 - Yellow"] = {
435668,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_M_01 - Black"] = {
435669,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_M_01 - Red"] = {
435670,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_N_01 - Blue"] = {
435671,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_N_01 - Original"] = {
435672,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_N_01 - Red"] = {
435673,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_L_01 - Blue"] = {
435674,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_L_01 - Black"] = {
435675,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_L_01 - White"] = {
435676,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_M_01 - Original"] = {
435677,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_M_01 - Shadow"] = {
435678,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_M_01 - White"] = {
435679,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_N_01 - Green"] = {
435680,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_N_01 - Blue"] = {
435681,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_N_01 - Red"] = {
435682,
},
["Ensemble: 5.0 - MAIL_DUNGEONMAIL_C_06 - Black"] = {
435683,
},
["Ensemble: 5.0 - MAIL_DUNGEONMAIL_C_06 - Gold"] = {
435684,
},
["Ensemble: 5.0 - MAIL_DUNGEONMAIL_C_06 - Jade"] = {
435685,
},
["Ensemble: 5.0 - MAIL_KORKRONSHAMAN_D_01 - Cool"] = {
435686,
},
["Ensemble: 5.0 - MAIL_KORKRONSHAMAN_D_01 - Warm"] = {
435687,
},
["Ensemble: 5.0 - MAIL_KORKRONSHAMAN_D_01 - Yellow"] = {
435688,
},
["Ensemble: 5.0 - MAIL_PANDA_B_01 - Black"] = {
435689,
},
["Ensemble: 5.0 - MAIL_PANDA_B_01 - Gold"] = {
435690,
},
["Ensemble: 5.0 - MAIL_PANDA_B_01 - Green"] = {
435691,
},
["Ensemble: 5.0 - MAIL_PANDA_B_01 - White"] = {
435692,
},
["Ensemble: 5.0 - MAIL_PANDA_B_02 - Blue"] = {
435693,
},
["Ensemble: 5.0 - MAIL_PANDA_B_02 - Purple"] = {
435694,
},
["Ensemble: 5.0 - MAIL_PANDA_B_02 - Red"] = {
435695,
},
["Ensemble: 5.0 - MAIL_PANPROG_B_01 - Green (No Head / Shoulder)"] = {
435696,
},
["Ensemble: 5.0 - MAIL_PANPROG_B_01 - Red (No Head / Shoulder)"] = {
435697,
},
["Ensemble: 5.0 - MAIL_PANPROG_B_01 - Yellow (No Head / Shoulder)"] = {
435698,
},
["Ensemble: 5.0 - MAIL_REPUTATION_C_01 - Blue"] = {
435699,
},
["Ensemble: 5.0 - MAIL_REPUTATION_C_01 - Brown"] = {
435700,
},
["Ensemble: 5.0 - MAIL_REPUTATION_C_01 - Red"] = {
435701,
},
["Ensemble: 5.0 - MAIL_REPUTATION_C_01 - Yellow"] = {
435702,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_L_01 - Original"] = {
435703,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_L_01 - Black"] = {
435704,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_L_01 - Red"] = {
435705,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_M_01 - Red"] = {
435706,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_M_01 - Green"] = {
435707,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_M_01 - Blue"] = {
435708,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_N_01 - Grey"] = {
435709,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_N_01 - Black"] = {
435710,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_N_01 - Red"] = {
435711,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_L_01 - Green"] = {
435712,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_L_01 - Black"] = {
435713,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_L_01 - Red"] = {
435714,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_M_01 - Red"] = {
435715,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_M_01 - Black"] = {
435717,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_M_01 - Bronze"] = {
435719,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_N_01 - Green"] = {
435720,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_N_01 - Blue"] = {
435721,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_N_01 - Orange"] = {
435722,
},
["Ensemble: 5.0 - PLATE_DUNGEONPLATE_C_07 - Dark"] = {
435723,
},
["Ensemble: 5.0 - PLATE_DUNGEONPLATE_C_07 - Light"] = {
435724,
},
["Ensemble: 5.0 - PLATE_DUNGEONPLATE_C_07 - Original"] = {
435725,
},
["Ensemble: 5.0 - PLATE_PANDA_B_01 - Blue"] = {
435726,
},
["Ensemble: 5.0 - PLATE_PANDA_B_01 - Gold"] = {
435727,
},
["Ensemble: 5.0 - PLATE_PANDA_B_01 - Silver"] = {
435728,
},
["Ensemble: 5.0 - PLATE_PANDA_B_02 - Green"] = {
435730,
},
["Ensemble: 5.0 - PLATE_PANDA_B_02 - Purple"] = {
435732,
},
["Ensemble: 5.0 - PLATE_PANDA_B_02 - Red"] = {
435734,
},
["Ensemble: 5.0 - PLATE_PANDA_B_02 - Yellow"] = {
435735,
},
["Ensemble: 5.0 - PLATE_REPUTATION_C_01 - Black"] = {
435736,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Phasing Undo"] = {
435738,
},
["Ensemble: 5.0 - PLATE_REPUTATION_C_01 - Blue"] = {
435739,
},
["Ensemble: 5.0 - PLATE_REPUTATION_C_01 - Green"] = {
435740,
},
["Ensemble: 5.0 - PLATE_REPUTATION_C_01 - Red"] = {
435741,
},
["Ensemble: 5.0 - ROBE_PANDA_A_02 - Brown"] = {
435743,
},
["Ensemble: 5.0 - ROBE_PANDA_A_02 - Green"] = {
435744,
},
["Ensemble: 5.0 - ROBE_PANDA_A_02 - Red"] = {
435745,
},
["Ensemble: 5.0 - ROBE_PANDA_A_02 - Yellow"] = {
435746,
},
["Ensemble: 5.0 - ROBE_PANPROG_B_01 - Blue"] = {
435747,
},
["Ensemble: 5.0 - ROBE_PANPROG_B_01 - Green"] = {
435748,
},
["Ensemble: 5.0 - ROBE_PANPROG_B_01 - White"] = {
435749,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_L_01 - Blue"] = {
435750,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_L_01 - Original"] = {
435751,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_L_01 - Red"] = {
435752,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_M_01 - Green"] = {
435753,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_M_01 - Red"] = {
435754,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_M_01 - Blue"] = {
435755,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_N_01 - Green"] = {
435756,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_N_01 - Blue"] = {
435759,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_N_01 - Red"] = {
435760,
},
["Canalização de Mel em Chamas"] = {
435765,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_L_01 - Red"] = {
435766,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_L_01 - Black"] = {
435767,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_L_01 - White"] = {
435768,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_M_01 - White"] = {
435769,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_M_01 - Gold"] = {
435770,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_M_01 - Silver"] = {
435771,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_N_01 - Blue"] = {
435772,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_N_01 - Original"] = {
435774,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_N_01 - Dark"] = {
435775,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_L_01 - Gold"] = {
435776,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_L_01 - Black"] = {
435777,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_L_01 - Red"] = {
435778,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_L_01 - Silver"] = {
435779,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_M_01 - Gold"] = {
435780,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_M_01 - Silver"] = {
435781,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_M_01 - Dark"] = {
435782,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_N_01 - Purple"] = {
435783,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_N_01 - Red"] = {
435784,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_N_01 - Brown"] = {
435785,
},
["Gotas de Mel em Chamas"] = {
435786,
},
["Convo - Arm pt 1"] = {
435787,
},
["Feridas Gris"] = {
435789,
},
["Convo - Arm pt 2"] = {
435790,
},
["Estouro Grudento"] = {
435793,
439792,
439793,
},
["Conversa em Andamento"] = {
435795,
},
["Cancelar Aura de Conversa em Andamento"] = {
435796,
},
["Cancelar Todas as Conversas e Auras"] = {
435798,
},
["Bombardeio de Fogo Sagrado"] = {
435799,
},
["Convo - Arm pt 3"] = {
435805,
},
["Improvisado"] = {
435807,
},
["Cover  - Arm pt 3"] = {
435808,
},
["Cover  - Arm pt 2"] = {
435809,
},
["Cover  - Arm pt 1"] = {
435810,
},
["Micoflorescência"] = {
435811,
},
["Micoflorescência Exuberante"] = {
435812,
},
["Cover - Família Faerin"] = {
435814,
},
["Convo - Família Faerin"] = {
435815,
},
["Evento de Destruição"] = {
435817,
},
["Gotisca"] = {
435821,
},
["Orbinídea"] = {
435822,
},
["Flor da Bênção"] = {
435823,
},
["Convo - Império Faerin"] = {
435824,
},
["Cover - Império Faerin"] = {
435825,
},
["Lança de Arathor"] = {
435826,
},
["Gotisca Exuberante"] = {
435829,
},
["Orbinídea Exuberante"] = {
435830,
},
["Flor da Bênção Exuberante"] = {
435834,
},
["Lança de Arathor Exuberante"] = {
435836,
},
["Micoflorescência Cristalizada"] = {
435838,
},
["Micoflorescência Alterada"] = {
435840,
},
["Micoflorescência Irradiada"] = {
435843,
},
["Convo - Jogos de Tabuleiro de Anduin"] = {
435845,
},
["Cover - Jogos de Tabuleiro de Anduin"] = {
435846,
},
["Micoflorescência Esporoinfusas"] = {
435850,
},
["Micoflorescência Camuflada"] = {
435851,
},
["Convo - Jogos de Tabuleiro de Anduin Pt 2"] = {
435852,
},
["Cover - Jogos de Tabuleiro de Anduin Pt 2"] = {
435853,
},
["Convo - Jogos de Tabuleiro de Anduin Pt 3"] = {
435855,
},
["Cover - Jogos de Tabuleiro de Anduin Pt 3"] = {
435856,
},
["Gotisca Cristalizada"] = {
435857,
},
["Gotisca Alterada"] = {
435858,
},
["Gotisca Irradiada"] = {
435859,
},
["Gotisca Camuflada"] = {
435860,
},
["Gotisca Esporoinfusa"] = {
435861,
},
["Orbinídea Cristalizada"] = {
435862,
},
["Descida de Paraquedas"] = {
435863,
},
["Orbinídea Alterada"] = {
435864,
},
["Orbinídea Irradiada"] = {
435865,
},
["Orbinídea Camuflada"] = {
435866,
},
["Orbinídea Esporoinfusa"] = {
435867,
},
["Flor da Bênção Cristalizada"] = {
435870,
},
["Flor da Bênção Irradiada"] = {
435871,
},
["Flor da Bênção Camuflada"] = {
435872,
},
["Flor da Bênção Esporoinfusa"] = {
435873,
},
["Convo - Anduin Ventobravo"] = {
435875,
},
["Cover - Anduin Ventobravo"] = {
435876,
},
["Lança de Arathor Cristalizada"] = {
435877,
},
["Lança de Arathor Irradiada"] = {
435878,
},
["Lança de Arathor Camuflada"] = {
435879,
},
["Lança de Arathor Esporoinfusa"] = {
435880,
},
["Vela com Aroma de Café"] = {
435882,
435885,
435889,
},
["Convo - Anduin Wrathion"] = {
435887,
},
["Cover - Anduin Wrathion"] = {
435888,
},
["Tirando um Tempo"] = {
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
["Grumete Mestre do Anzol"] = {
436005,
},
["[DNT] Purchase Buckle"] = {
436007,
},
["[DNT] Conversation Begin"] = {
436010,
},
["Pelo Sargaço!"] = {
436012,
},
["[DNT] Conversation Finish"] = {
436015,
},
["[DNT] PvP Pit Recovery Stun Aura"] = {
436016,
},
["Gambito da Luz"] = {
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
["Correntes do Caçador"] = {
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
["Evocar Peça do Jogo 0"] = {
436034,
},
["Batedor Trilhelmo - Spawn Aura"] = {
436038,
},
["Evocar Peça do inimigo 1"] = {
436040,
457035,
457335,
},
["Anúncio do \"Chapéu Dedetizador\""] = {
436045,
},
["Explosão Divina"] = {
436051,
448427,
},
["Ataque Sagrado"] = {
436054,
436056,
436057,
436060,
449190,
},
["[DNT] Keg Leg Pose"] = {
436055,
},
["Arcane Debuff [DNT]"] = {
436058,
},
["Avanço do Caçador"] = {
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
["Gerar Flecha de Balista"] = {
436077,
440713,
},
["[DNT] Pincushion Pose"] = {
436079,
},
["Vincular Vínculo da Vinculação"] = {
436085,
436088,
},
["Guardião de Arcardente"] = {
436086,
436092,
},
["[DNT] Jib Pirate Pose"] = {
436087,
},
["Vínculo da Vinculação Vinculado"] = {
436089,
},
["Desvincular Vínculo da Vinculação"] = {
436090,
},
["[DNT] Gretchen Pose"] = {
436093,
},
["Largar Peça de Jogo"] = {
436095,
448594,
448767,
},
["Fogo Sagrado Colocado"] = {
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
["Magia Drenante"] = {
436106,
459462,
1257936,
},
["Base de Areia"] = {
436107,
},
["Generic Beam [DNT]"] = {
436109,
1282569,
},
["Raio d'Água Borbulhante"] = {
436110,
},
["Sandstorm Beam [DNT]"] = {
436111,
461619,
},
["[DNT] Cosmetic Lightning Beam"] = {
436113,
},
["Rasgo de Causalidade"] = {
436117,
},
["Fragmentação Inexplicável"] = {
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
["Sinalizador de Fumaça"] = {
436127,
},
["Expurgar Sombras"] = {
436130,
1218018,
1218019,
},
["Dádiva da Vinculação"] = {
436132,
},
["Picareta Quebra-solo"] = {
436133,
436134,
436151,
},
["Drenando Poder"] = {
436138,
1228500,
1228531,
1241141,
1241168,
1256097,
},
["Arcane Missile [DNT]"] = {
436140,
},
["Corrente Terrestre"] = {
436148,
},
["Poder de Thorim"] = {
436152,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Weapon Swaps (RPS)"] = {
436154,
},
["Ações Inimigas"] = {
436155,
457070,
457391,
},
["Dádiva do Vínculo"] = {
436159,
},
["Charadas..."] = {
436160,
},
["Setas Tempestuosas"] = {
436162,
},
["Jaina Teleport [DNT]"] = {
436163,
449029,
},
["Screen Shake [DNT]"] = {
436169,
},
["Fura-túnel"] = {
436170,
436171,
473948,
},
["Encharcamento de Feromônios Agressivos"] = {
436175,
441623,
},
["Ampola de Feromônio Agressivo"] = {
436176,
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
["Monstrão Ataca Chão"] = {
436188,
},
["[DNT] Trigger RTC"] = {
436196,
},
["[DNT] RP Spawn Trigger"] = {
436199,
},
["Pisada Possante"] = {
436205,
436246,
459229,
459230,
1238091,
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
["Fila de lançamento: Égide de Altaforja"] = {
436219,
},
["Trocar Peça"] = {
436222,
},
["[DNT[ Vomit"] = {
436253,
},
["Pancavala Tóxica"] = {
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
["Vislumbre do Renilace"] = {
436260,
436262,
436264,
},
["Teia Espreitadora"] = {
436261,
439502,
441451,
441452,
},
["Você venceu!"] = {
436266,
457584,
457585,
},
["Você perdeu?"] = {
436268,
448539,
458005,
},
["Você perdeu!"] = {
436270,
457582,
457583,
},
["Borrifo de Gigante da Montanha"] = {
436273,
},
["Despertar Belicoso"] = {
436275,
},
["Transform: Visage -> Dragon (Eternus, Infinite) [DNT]"] = {
436290,
},
["[DNT] Infinite Breath"] = {
436291,
},
["Eco Infinito"] = {
436292,
},
["Tensão da Água"] = {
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
["Aplicar Bálsamo Elemental"] = {
436302,
436845,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Remove Summoning Conversation Triggers (RPS)"] = {
436303,
},
["Botas da Luz"] = {
436305,
},
["Botas de Luz"] = {
436313,
436317,
436318,
},
["Investida da Luz"] = {
436314,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Rook Ritual Approach Convo (RPS)"] = {
436315,
},
["Batida Leve"] = {
436316,
},
["Reaplicar Botas da Luz"] = {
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
["Hiperprodutividade"] = {
436339,
},
["Robustez Titânica"] = {
436340,
},
["Ingestão de Minério"] = {
436341,
460840,
},
["Surto de Azerita"] = {
436344,
451897,
451903,
451940,
452128,
},
["Kill Credit - XSmall [DNT]"] = {
436350,
},
["Gema de Memória Há Tempos Esquecida"] = {
436352,
},
["Testemunhar os Momentos Finais"] = {
436354,
},
["Abrir o Chão"] = {
436356,
},
["Memory Gem Visual"] = {
436357,
},
["Ping do Armapíleo"] = {
436361,
},
["[DNT]Summon Bloodfeasters"] = {
436362,
},
["[DNT] Void Zone Tutorial Proc Aura"] = {
436363,
},
["Presença Mascarada"] = {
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
["AUGH!"] = {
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
["Mascarar Feromônios"] = {
436416,
},
["Kobyss Killed [DNT]"] = {
436417,
436418,
},
["Uivo Tempestuoso"] = {
436420,
436421,
},
["Bowblayze Armaments [DNT]"] = {
436423,
439063,
1250977,
},
["[DNT] Revived Spell"] = {
436424,
},
["Sobrepor Extrair Gema"] = {
436522,
},
["Sobrepor Areias do Desate"] = {
436525,
},
["Combinar Gemas"] = {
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
["Memória da Vingança"] = {
436583,
436584,
436585,
},
["Espalhar Vaga-lumes"] = {
436591,
},
["Canhão de Dinheiro"] = {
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
["Foguetes de Cola Goblínicos"] = {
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
["A Emboscada"] = {
436625,
436626,
436632,
436648,
436744,
436747,
436754,
436798,
443073,
443074,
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
["Fumaçando"] = {
436634,
},
["[DNT] Starter Pirate Gear - Offhand"] = {
436635,
},
["Conversa do Tutorial"] = {
436636,
436638,
},
["Ricochete Ardente"] = {
436637,
436640,
436642,
436644,
436646,
436647,
436662,
437857,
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
["Item de Teste C"] = {
436651,
},
["Duração da Tarefa Alternativa"] = {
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
["Delícia Quente"] = {
436661,
},
["Atirar Mel de Fogo"] = {
436681,
},
["Mandar Inimigo Iniciar Ações"] = {
436682,
},
["Nav Aura [DNT]"] = {
436683,
},
["[DNT] Invis Transform"] = {
436684,
},
["Seda Reparadora"] = {
436688,
},
["Farpas Devastadoras"] = {
436697,
436698,
436745,
436746,
436769,
},
["Engaste do Joalheiro Cruel"] = {
436700,
1261765,
},
["Engaste do Joalheiro Cruel - Aprimoramento"] = {
436701,
436702,
436725,
436726,
436727,
1280773,
1280775,
1280776,
},
["Engaste do Joalheiro Cruel - Sem Aprimoramentos"] = {
436703,
},
["Escuridão Invasora"] = {
436704,
},
["Zezé Investiga a Usina de Força"] = {
436716,
},
["Isca de Aranita"] = {
436717,
},
["AdE Enorme"] = {
436719,
},
["Varredura ZZ de Zezé"] = {
436721,
},
["Holo de Dagran - Usina de Força do Veio das Sombras"] = {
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
["Essência de Mana"] = {
436740,
},
["[DNT] 11.0 Z1 - Max Level - Equip the Earthen - Give Shield (RPS)"] = {
436752,
},
["Boca de Túmulo"] = {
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
["Pernas de Aranha"] = {
436775,
},
["Atacamato"] = {
436776,
436786,
},
["Void Crystal [DNT]"] = {
436780,
1218397,
},
["Enxame Infestador"] = {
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
["Ácido"] = {
436805,
437077,
437078,
441087,
449816,
449823,
452376,
},
["Aplausos Estrondosos"] = {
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
["Contribuir com Resquício Estilhaçado"] = {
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
["Alternar Estilo de Voo"] = {
436854,
459987,
459988,
460002,
460003,
},
["Advertência de Canalização de Decomposição"] = {
436857,
},
["Raining Gold Visual (DNT)"] = {
436860,
},
["Pedras Preciosas Fraturadas"] = {
436869,
},
["[DNT] 11.0 Z1 - Max Level - 06B - Give Player Rifle (RPS)"] = {
436871,
},
["Gemas Dormentes"] = {
436875,
},
["Esmeralda Potencializada"] = {
436878,
},
["Ônix Potencializado"] = {
436879,
},
["Rubi Potencializado"] = {
436880,
},
["Safira Potencializada"] = {
436881,
},
["Agitação Estranha"] = {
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
["Fio Lacerador"] = {
436905,
436910,
436911,
436921,
},
["Acesso pelo Túnel"] = {
436913,
436983,
},
["Strange Rumbling Visual [DNT]"] = {
436918,
},
["Tecelagem"] = {
436922,
},
["[DNT] 11.0 Z1 - Max Level - Equip the Earthen - Give Axe (RPS)"] = {
436924,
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
["Desenterrar Camaradinha Verde"] = {
436967,
},
["Strange Rumble Periodic Aura [DNT]"] = {
436974,
},
["Warband Bank Summon CD Reduction 2 (DNT)"] = {
436976,
},
["Plumagem da Esperança"] = {
436984,
437007,
437065,
437092,
},
["Ferramenta Arathi"] = {
436988,
},
["Estandarte de Guerra Sureki"] = {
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
["Conduzindo"] = {
437004,
},
["[DNT] Ushering"] = {
437006,
},
["Tempestade de Vida"] = {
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
["Covo de Caranguejo"] = {
437012,
437015,
},
["Marcar!"] = {
437013,
1255972,
},
["Estandarte de Guerra Kaheti"] = {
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
["Blasfemita Dormente"] = {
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
["Final do Teleporte"] = {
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
["Vida Sufocada"] = {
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
["Luz de Vela!"] = {
437052,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Ranged - Load (RPS)"] = {
437056,
},
["Crianças Arathi"] = {
437060,
437080,
1303863,
},
["[DNT] Dragonriding Tutorial 1"] = {
437061,
},
["Recrescimento Viscoso"] = {
437062,
},
["[DNT] Containment - Cover - Gliding"] = {
437066,
},
["Camaradinha Fúngico Verde"] = {
437069,
437196,
},
["Corroded Veins"] = {
437070,
437071,
},
["Leitura de Planos"] = {
437076,
437085,
},
["Céus Reluzentes"] = {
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
["Jogar Cola"] = {
437096,
},
["Garoupa Sombracega"] = {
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
["Balão de Bate-papo de RP de Umbric"] = {
437109,
},
["Canhoneio do Barrileiro"] = {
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
["Treinamento Valarjar"] = {
437111,
},
["Balão de Bate-papo de RP de do Andarilho Imaterial"] = {
437115,
},
["Incremento de Poder"] = {
437118,
437121,
},
["[DNT] Dragonriding Alt Skip"] = {
437119,
},
["Balão de Bate-papo de RP de Hadggar"] = {
437120,
},
["Mensageiro da Morte"] = {
437122,
440422,
440447,
441511,
},
["Ornamentos"] = {
437127,
},
["Aliviar Pressão"] = {
437129,
},
["Hates nerubians [DNT]"] = {
437130,
},
["Hates kobyss [DNT]"] = {
437131,
},
["Acenar para Jogador"] = {
437137,
1239781,
},
["Desenterrar Camaradinha Azul"] = {
437139,
},
["Desenterrar Camaradinha Vermelho"] = {
437140,
},
["Camaradinha Fúngico Azul"] = {
437141,
438702,
},
["Camaradinha Fúngico Vermelho"] = {
437142,
438800,
453024,
},
["[DNT] Korgran Lantern"] = {
437145,
},
["Cena de Evocação"] = {
437149,
},
["[DNT] Keg Leg's Cannonade Exclusion Aura"] = {
437150,
},
["[DNT] Beat Up"] = {
437154,
469607,
},
["Realinhar o Console!"] = {
437155,
437973,
},
["Estreitar o Encanamento!"] = {
437156,
437947,
},
["[DNT] Korgran Horn"] = {
437157,
},
["Verificar as Leituras!"] = {
437158,
437975,
},
["Liberar a Pressão!"] = {
437159,
437977,
},
["Consertos Concluídos"] = {
437160,
},
["Louro Rogério"] = {
437162,
},
["Aprender Feitiço: Louro Rogério"] = {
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
["Golpe das Galinhas"] = {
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
["Extraindo Glândulas de Veneno"] = {
437318,
},
["Baú Alterado"] = {
437334,
437338,
437391,
437392,
437421,
437501,
437542,
437593,
},
["Ruína Régia"] = {
437342,
437343,
437469,
448862,
463273,
463276,
470503,
},
["Aparição do Éter"] = {
437371,
438748,
471174,
1235278,
1235279,
},
["Bornal de Munição de Saque Rápido"] = {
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
["Minerador Evocado"] = {
437437,
441233,
},
["Balanço na Teia"] = {
437447,
437448,
},
["Saco de Petiscos"] = {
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
["Holo de Dagran - Aceitar Missão - Usina de Força do Veio das Sombras"] = {
437494,
},
["Metamorfosear Elementos"] = {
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
["Saco de Créditos Saqueado"] = {
437507,
},
["Baú de Créditos Saqueado"] = {
437510,
},
["Aprender Feitiço: Corcel da Maré Prateado"] = {
437516,
},
["Aprender Feitiço: Plumarinha Real"] = {
437517,
},
["Toxina Reativa"] = {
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
["Enviar Ping para Criatura com StringID perto de você"] = {
437548,
},
["Litificado"] = {
437550,
},
["Capturável"] = {
437578,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Station Conversation 1"] = {
437588,
},
["[DNT] Duck Boss Summon"] = {
437599,
},
["Glamurok"] = {
437601,
439955,
},
["Píncaro da Pilhagem"] = {
437606,
},
["[DNT] 11.0 Z1 - Max Level - 07 - Stray Kill Credit (RPS)"] = {
437608,
},
["Remover Escombros"] = {
437612,
},
["Reactive Froth"] = {
437614,
},
["Pulling Overgrowth KC [DNT]"] = {
437623,
},
["Puxar Profusão Verde"] = {
437624,
437626,
},
["Reação Tóxica"] = {
437625,
460133,
},
["Sinal de Fumaça de Pouso Santo"] = {
437628,
437643,
},
["Toxina Espumante"] = {
437632,
451703,
464638,
},
["Sinal de Fumaça do Inabalável"] = {
437636,
},
["Zezé ZZ Investiga a Sala de Tubulação"] = {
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
["Explosivo Sussurrante"] = {
437681,
},
["[PH] Explosive"] = {
437687,
},
["Batida Estremecente"] = {
437700,
438512,
438515,
447271,
447273,
447275,
},
["Ondas Tóxicas"] = {
437704,
438475,
438481,
441740,
457981,
464669,
464673,
},
["Cancelamentos de Guardião"] = {
437706,
},
["Disfarçador de Pato"] = {
437726,
},
["Baú de Batalha"] = {
437770,
437771,
437772,
},
["Calamidade do Ar"] = {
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
["Atomizado"] = {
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
["Bombardeio de Luz"] = {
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
["Raio Desgosmificador"] = {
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
["Desbloquear Disfarce de Pato Preto"] = {
437903,
},
["Desbloquear Disfarce de Pato Marrom"] = {
437910,
},
["Desbloquear Disfarce de Adem"] = {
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
["Inferno Irrompente"] = {
437956,
},
["Emissor Voltaico"] = {
437962,
},
["[DNT] Player Spawn Mount - Cancel Aura"] = {
437966,
},
["Desbloquear Disfarce de Pato Rosa"] = {
437967,
},
["Desbloquear Disfarce de Pato Branco"] = {
437970,
},
["Desbloquear Disfarce de Pato Amarelo"] = {
437974,
},
["Grumete"] = {
438007,
438037,
},
["Urros Famintos"] = {
438012,
458073,
458074,
},
["Hora do Lanche"] = {
438025,
438593,
438651,
1227444,
1227695,
},
["Imediato"] = {
438029,
},
["Bucaneiro"] = {
438034,
},
["Um Pequeno Tricorne Emplumado"] = {
438055,
},
["Void Aura [DNT]"] = {
438060,
},
["Rannan and the party are heading to the island [DNT]"] = {
438067,
},
["Massacre do Crepúsculo"] = {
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
["Chamar Mascavela"] = {
438174,
},
["[DNT] Timerunning Safe Zone"] = {
438209,
},
["Shadowvein - Rubble Cleared Credit [DNT]"] = {
438213,
},
["Corrente do Caos"] = {
438232,
},
["Enviar Ping para Vagonete de Mina"] = {
438242,
},
["Senhor do Enxame"] = {
438247,
},
["[DNT]Peaceful Beetle"] = {
438251,
},
["Potência do Portador"] = {
438253,
},
["Só Acaba Quando Termina!"] = {
438264,
},
["[DNT] On Fire!"] = {
438265,
446266,
},
["Granada de Odor"] = {
438274,
},
["[DNT] Fire Trail"] = {
438278,
},
["Evocar Bola de pelo"] = {
438281,
438284,
},
["Ping Orb [DNT] (reuse)"] = {
438311,
},
["[DNT]Niffen Kill Credit Spell"] = {
438315,
},
["Chuva Peçonhenta"] = {
438343,
438353,
438656,
454350,
},
["Entropia Cataclísmica"] = {
438355,
460629,
460630,
},
["Antitoxina"] = {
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
["Nuvem de Esporos Corruptivos"] = {
438392,
},
["Cerveja de Vida"] = {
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
["Aura de Tempo do Borrifador do Inferno"] = {
438444,
438500,
},
["Torreta do Borrifador do Inferno"] = {
438445,
},
["[DNT] Fire Explosion"] = {
438448,
},
["Ofensiva Diáfana"] = {
438473,
438954,
438958,
438959,
438960,
438966,
},
["Borrifador do Inferno"] = {
438483,
},
["Renome de Saque da Tripulação de Barrileiro"] = {
438485,
},
["Tremor Sentido"] = {
438486,
},
["Em Batalha"] = {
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
["Dama do Lago"] = {
438496,
},
["Vísceras Massudas"] = {
438502,
438503,
438504,
438632,
438657,
456764,
},
["Rannan e Tuberros estão animados com o orbe titânico."] = {
438509,
},
["Fracasso na Interação com Orbe"] = {
438510,
},
["Sucesso na Interação com Orbe"] = {
438511,
},
["[PH] Pheromones"] = {
438518,
438616,
},
["Feromônios Violentos"] = {
438519,
},
["Placa de Aviso Capenga"] = {
438546,
},
["Rainstorm [DNT]"] = {
438559,
468770,
},
["Guante do Trilha-tempo"] = {
438566,
438570,
},
["Treinamento de Voo"] = {
438573,
},
["Alvo do Míssil"] = {
438577,
},
["A Pá Presa na Pedra"] = {
438578,
},
["Sinalizar para Kelestra"] = {
438580,
},
["Trinado"] = {
438582,
},
["[DNT] Honey Barrel Spawn Cosmetics/Trigger"] = {
438585,
},
["Erupção em Massa"] = {
438587,
438588,
},
["Com os Pés no Chão"] = {
438590,
438591,
},
["Fogo Excessivo"] = {
438595,
438624,
},
["Estrago com Jabe"] = {
438599,
1242153,
},
["Gelo Excessivo"] = {
438600,
438611,
},
["Hologema Draenoriana"] = {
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
["Corveta à Prova de Tempestade"] = {
438619,
438791,
438836,
},
["[DNT]Niffen Exit Spell"] = {
438621,
},
["Amplificação!"] = {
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
["Ruptura Tóxica"] = {
438623,
438675,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Spawn Aura"] = {
438627,
},
["Toque Amigável"] = {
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
["Condenação Real"] = {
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
["Sepse Negra"] = {
438679,
438682,
438696,
445582,
},
["Alto Valor da Dor"] = {
438681,
438705,
438712,
},
["Toque Atencioso"] = {
438684,
},
["Brincadeira Bruta"] = {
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
["Premonição da Piedade"] = {
438733,
},
["[DNT] Lufsela Supercharges Rooks"] = {
438736,
},
["Engaste do Joalheiro Magnífico - Aprimoramento"] = {
438738,
438739,
438741,
438742,
438743,
},
["Engaste do Joalheiro Magnífico - Sem Aprimoramentos"] = {
438740,
},
["Andar de Abelhomóvel"] = {
438745,
},
["Indumentária: Armadura Rota do Gladiador"] = {
438746,
},
["Indumentária: Armadura Surrada do Gladiador"] = {
438747,
},
["Fixação de Escaravelho"] = {
438749,
465172,
},
["Web Channel [DNT]"] = {
438750,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Self Damage"] = {
438752,
},
["Trompa da Declaração"] = {
438753,
},
["[DNT]George Beetle Summon"] = {
438754,
},
["Desenterrando Trufas com Helioceros"] = {
438755,
},
["[DNT]Paul Beetle Summon"] = {
438756,
},
["Desenterrando Trufas com Raflesiana"] = {
438757,
},
["[DNT]John Beetle Summon"] = {
438758,
},
["Desenterrando Trufas com Titâniro"] = {
438759,
},
["[DNT]Ringo Beetle Summon"] = {
438760,
},
["Desenterrando Trufas com Bulbofil"] = {
438761,
},
["[DNT]Stuart Beetle Summon"] = {
438762,
},
["Bzzurro"] = {
438763,
438797,
438813,
439418,
},
["Desenterrando Trufas com Durânia"] = {
438764,
},
["[DNT]Yoko Beetle Summon"] = {
438765,
},
["Desenterrando Trufas com Estapélia"] = {
438766,
},
["[DNT] Client - Gate C"] = {
438774,
},
["Espetadinha"] = {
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
["Explodobrões"] = {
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
["Marca de Feromônios"] = {
438792,
},
["[DNT] Emote Salute"] = {
438793,
},
["Estilhaça-escudos"] = {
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
["Rastro Maculado"] = {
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
["Tem que Brilhar"] = {
438808,
438809,
438810,
},
["[DNT]Cancel Bug Auras"] = {
438820,
},
["Colisão Monetária"] = {
438821,
},
["Diabrete Diabólico"] = {
438822,
},
["Raio Diabólico"] = {
438823,
},
["Escuridão Gosmenta"] = {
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
["Espuma Reativa"] = {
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
["Desaparecimento de Amigo Verde"] = {
438851,
},
["Premonição de Clarividência"] = {
438855,
440725,
},
["Trama Umbrática"] = {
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
["Lançar Bomba Arathi"] = {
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
["Rato no Ombro"] = {
438887,
},
["Perneiras de Tecido do Competidor Algari"] = {
438889,
},
["Ombreiras de Tecido do Competidor Algari"] = {
438890,
},
["Botinas de Tecido do Competidor Algari"] = {
438891,
},
["Embraces de Tecido do Competidor Algari"] = {
438892,
},
["Capuz de Tecido do Competidor Algari"] = {
438893,
},
["Luvas de Tecido do Competidor Algari"] = {
438894,
},
["Túnica de Tecido do Competidor Algari"] = {
438895,
},
["Faixa de Tecido do Competidor Algari"] = {
438896,
},
["Manto de Tecido do Competidor Algari"] = {
438897,
},
["Botas de Couro do Competidor Algari"] = {
438898,
},
["Peito d'Armas de Couro do Competidor Algari"] = {
438899,
},
["Máscara de Couro do Competidor Algari"] = {
438900,
},
["Ombreiras de Couro do Competidor Algari"] = {
438901,
},
["Cinto de Couro do Competidor Algari"] = {
438902,
},
["Calçotes de Couro do Competidor Algari"] = {
438903,
},
["Luvas de Couro do Competidor Algari"] = {
438904,
},
["Munhecas de Couro do Competidor Algari"] = {
438905,
},
["Botinas Encadeadas do Competidor Algari"] = {
438906,
},
["Malha de Anéis do Competidor Algari"] = {
438907,
},
["Capucho Encadeado do Competidor Algari"] = {
438908,
},
["Palas Encadeadas do Competidor Algari"] = {
438909,
},
["Cinturão Encadeado do Competidor Algari"] = {
438910,
},
["Perneiras Encadeadas do Competidor Algari"] = {
438911,
},
["Manoplas Encadeadas do Competidor Algari"] = {
438912,
},
["Manilhas Encadeadas do Competidor Algari"] = {
438913,
},
["Peitoral de Placa do Competidor Algari"] = {
438914,
},
["Escarpes de Placa do Competidor Algari"] = {
438915,
},
["Manoplas de Placa do Competidor Algari"] = {
438916,
},
["Elmo de Placa do Competidor Algari"] = {
438917,
},
["Grevas de Placa do Competidor Algari"] = {
438918,
},
["Brafoneiras de Placa do Competidor Algari"] = {
438919,
},
["Cinta de Placa do Competidor Algari"] = {
438920,
},
["Guarda-braços de Placa do Competidor Algari"] = {
438921,
},
["Óculos de Tecido do Competidor Algari"] = {
438922,
},
["Óculos de Couro do Competidor Algari"] = {
438923,
},
["Óculos de Malha do Competidor Algari"] = {
438924,
},
["Óculos de Placa do Competidor Algari"] = {
438925,
},
["Braçadeiras de Tecido do Competidor Algari"] = {
438926,
},
["Braçadeiras de Couro do Competidor Algari"] = {
438927,
},
["Braçadeiras de Malha do Competidor Algari"] = {
438928,
},
["Braçadeiras de Placa do Competidor Algari"] = {
438929,
},
["Situação Grudenta"] = {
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
["Sobrecarga de Plantas Cristalizadas"] = {
438952,
},
["Sobrecarga de Planta Alterada"] = {
438953,
},
["Sobrecarga de Planta Irradiada"] = {
438955,
},
["Poças Ácidas"] = {
438957,
439776,
439777,
457444,
457467,
},
["Sobrecarga de Planta Esporoinfusa"] = {
438961,
},
["Desmembramento Instantâneo (Auto)"] = {
438964,
},
["Canal de Assédio"] = {
438967,
},
["Aguilhão Retalhador"] = {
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
["Arco da Capitã-patrulheira"] = {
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
["Acid"] = {
439000,
439943,
440130,
},
["Abaixar-se Ch01->Ch02"] = {
439004,
},
["Domada"] = {
439006,
},
["[DNT] Flight Course Complete"] = {
439007,
},
["Alyza Ping (DNT)"] = {
439008,
},
["Expurgo Destrutivo"] = {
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
["Aceitar Mensageiro Ausente"] = {
439018,
},
["Canal do Caos Skardyn"] = {
439019,
},
["Dor Singrante"] = {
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
["Cerveja Nocaute"] = {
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
["Estripar"] = {
439037,
474201,
1231311,
1242286,
1251585,
},
["Harmonização Azerothiana"] = {
439038,
441369,
},
["Portal Cristalino"] = {
439043,
439055,
441371,
441373,
},
["Terrano - Entalhe"] = {
439049,
},
["Beba"] = {
439050,
},
["Metagema"] = {
439052,
},
["Gema de Engrenagem"] = {
439053,
},
["[DNT] Bomb Target Strike"] = {
439057,
},
["Asa Pétrea do Despertar"] = {
439058,
},
["Asa Rubi do Despertar"] = {
439060,
},
["Polishing [DNT]"] = {
439062,
},
["Ativar Golem"] = {
439064,
},
["Jump to box [DNT]"] = {
439071,
457037,
457074,
461864,
},
["Caixote Pouco Suspeito"] = {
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
["Reunir as Forças"] = {
439137,
},
["Silvestrito Viajante"] = {
439138,
},
["Influência Arcana"] = {
439139,
439169,
439185,
439186,
},
["Terrano - Ferraria"] = {
439142,
449183,
},
["Terrano - Pá"] = {
439144,
},
["Terrano - Mineração"] = {
439146,
},
["[DNT] Stormrook Overloaded Override - Wider Cone"] = {
439150,
},
["Bolhinha!"] = {
439152,
},
["[DNT] Summon T3 Skardyn"] = {
439160,
},
["[DNT] Bronze Doorway"] = {
439161,
},
["Evocar Felpudo"] = {
439162,
439163,
},
["Segura Aqui!"] = {
439167,
439173,
},
["[DNT] Summon arcane visual"] = {
439168,
},
["Sobrecarga de Agente Mutagênico"] = {
439172,
441538,
},
["Coberto de Terra"] = {
439174,
439213,
},
["Covered in Dirt"] = {
439175,
439212,
},
["Puxando Seda"] = {
439178,
439180,
439184,
439206,
},
["[DNT] Cooking Pot"] = {
439179,
},
["Repulsão de Investida Toupeira"] = {
439181,
},
["Investida Toupeira"] = {
439182,
},
["Gear Palanquin Cosmetic"] = {
439187,
},
["Duplicação Arcana"] = {
439189,
439190,
},
["Duplicação Arcana - Micoflorescência"] = {
439192,
},
["Classe - Cavaleiro da Morte - Evocar - Fera Sangrenta"] = {
439193,
},
["Duplicação Arcana - Orbinídea"] = {
439194,
},
["Duplicação Arcana - Gotisca"] = {
439195,
},
["Duplicação Arcana - Flor da Bênção"] = {
439196,
},
["Duplicação Arcana - Lança de Arathor"] = {
439197,
},
["Peçonha Renitente"] = {
439198,
},
["Fio de Seda"] = {
439201,
443159,
},
["Fermentação Ardente"] = {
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
["Ascensão Recente"] = {
439211,
},
["[DNT] Fog Beast Red Visual"] = {
439225,
440039,
},
["[DNT] Fog Beast Black Visual"] = {
439227,
},
["Ampulheta Fugidia"] = {
439228,
},
["Pedra Brônzea Vivificada"] = {
439229,
},
["Cronógrafo Desacelerando"] = {
439230,
},
["Hiperesfera Efêmera"] = {
439231,
},
["Fio do Tempo Sincrônico"] = {
439232,
},
["Ídolo da Mãe Terra"] = {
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
["Coroa de Vela"] = {
439279,
439322,
439346,
439351,
},
["Lâminas de Teias"] = {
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
["Ídolo Tocado pela Luz"] = {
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
["Cambaleante"] = {
439328,
441711,
451174,
},
["Combat Ping [DNT]"] = {
439340,
},
["[DNT] Combat Protection"] = {
439344,
439345,
},
["Mira de Caça"] = {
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
["Aprender Transmogrificação: Elmo do Senhor da Pilhagem"] = {
439355,
},
["Periodic Bow Shoot [DNT]"] = {
439356,
439357,
},
["10.2.5 HSAnn - HS Table - Stool - Mirror Name"] = {
439358,
},
["Investida Esporoinfusa"] = {
439360,
439466,
},
["Zezé Sou Eu Agora!"] = {
439361,
},
["Periodic Smite [DNT]"] = {
439362,
439363,
},
["Ready Bow [DNT]"] = {
439364,
},
["Fermentação Esguichante"] = {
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
["Reunir as Forças!"] = {
439366,
439367,
},
["Aprender Transmogrificação: Veste do Senhor da Pilhagem"] = {
439370,
},
["Aprender Transmogrificação: Pés do Senhor da Pilhagem"] = {
439372,
},
["Aprender Transmogrificação: Cinto do Senhor da Pilhagem"] = {
439373,
},
["Aprender Transmogrificação: Pulseiras do Senhor da Pilhagem"] = {
439375,
},
["Aprender Transmogrificação: Mãos do Senhor da Pilhagem"] = {
439377,
},
["Aprender Transmogrificação: Perneiras do Senhor da Pilhagem"] = {
439378,
},
["Aprender Transmogrificação: Manto do Senhor da Pilhagem"] = {
439379,
},
["Aprender Transmogrificação: Omoplatas do Senhor da Pilhagem"] = {
439380,
},
["Convocando o Enxame"] = {
439381,
},
["Aprender Transmogrificação: Cajado do Senhor da Pilhagem"] = {
439382,
},
["Aprender Transmogrificação: Espada do Senhor da Pilhagem 1"] = {
439383,
},
["Aprender Transmogrificação: Espada do Senhor da Pilhagem 2"] = {
439384,
},
["Aprender Transmogrificação: Machado do Senhor da Pilhagem"] = {
439386,
},
["Aprender Transmogrificação: Arma do Senhor da Pilhagem"] = {
439388,
},
["Aprender Transmogrificação: Adaga"] = {
439389,
},
["Aprender Transmogrificação: Espada 1"] = {
439390,
},
["Aprender Transmogrificação: Espada 2"] = {
439391,
},
["Aprender Transmogrificação: Machado"] = {
439392,
},
["Aprender Transmogrificação: Luvas 1"] = {
439393,
439457,
},
["Aprender Transmogrificação: Luvas 2"] = {
439394,
439458,
},
["Evocar Zezé como Veículo"] = {
439400,
},
["Anomalias Cambiantes"] = {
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
["[DNT] Assent Bloke"] = {
439404,
},
["[DNT] Agree Gentleman"] = {
439405,
},
["[DNT] Concur Sir"] = {
439406,
},
["Vísceras Sombrias"] = {
439408,
439409,
1232116,
1232118,
},
["Rede Endurecida"] = {
439412,
455831,
},
["Coragem Inabalável"] = {
439413,
},
["Convocar Cavalgaventos"] = {
439416,
439425,
439433,
},
["Rede Espreitadora"] = {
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
["Infusão de Cristal"] = {
439426,
},
["Turbo Boost Cosmetic"] = {
439442,
},
["Aprender Transmogrificação: Elmo 1"] = {
439445,
},
["Aprender Transmogrificação: Elmo 2"] = {
439446,
},
["Aprender Transmogrificação: Pés 1"] = {
439448,
},
["Aprender Transmogrificação: Pés 2"] = {
439450,
},
["Aprender Transmogrificação: Perneiras 1"] = {
439451,
},
["Aprender Transmogrificação: Perneiras 2"] = {
439452,
},
["Aprender Transmogrificação: Baú"] = {
439453,
},
["Aprender Transmogrificação: Camisa"] = {
439454,
},
["Aprender Transmogrificação: Manto 1"] = {
439455,
},
["Aprender Transmogrificação: Manto 2"] = {
439456,
},
["Movimento Descendente"] = {
439467,
439468,
439474,
},
["Relíquia Perscrutadora Arcaica"] = {
439470,
439690,
459086,
459087,
459088,
459089,
459090,
459091,
},
["Aprender Feitiço: Feliz"] = {
439475,
},
["Aprender Feitiço: Bolhinha"] = {
439477,
},
["Aprender Feitiço: Glamurok"] = {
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
["Aprender Brinquedo: Placa de Aviso"] = {
439490,
},
["Barragem de Fogo Sagrado"] = {
439496,
439549,
439554,
1312162,
1312201,
1312202,
},
["[DNT] Maintain Teleport and Ride Aura"] = {
439499,
},
["Interact Blocker [DNT]"] = {
439508,
453354,
},
["Floreio do Capitão"] = {
439511,
},
["[DNT] Cancel Pandaria Event Shard"] = {
439514,
},
["Evocar Rastro de Sombras"] = {
439515,
439516,
443460,
1240990,
},
["Presas Gêmeas"] = {
439518,
439520,
450162,
1272139,
},
["[DN] Jump to Ground"] = {
439519,
439533,
441308,
441310,
},
["Passo Sinérgico"] = {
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
["Declínio Crepuscular"] = {
439523,
},
["Asa Esvoaçante"] = {
439524,
439586,
},
["Crescimento Próspero"] = {
439528,
},
["Floresceres Simbióticos"] = {
439530,
},
["Vinhas Sanguinárias"] = {
439531,
},
["Update Interactions [DNT]"] = {
439532,
440454,
},
["[DNT] Fog Beast Green Visual"] = {
439537,
},
["Varredura Ativa"] = {
439538,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Player Detected - 1. Ping Area Trigger Creator"] = {
439541,
},
["Motim!"] = {
439544,
},
["Web Blades"] = {
439547,
},
["Guiar Veículo e Mudar Reação"] = {
439550,
},
["Lançamento Reverso de Montaria Assento 1 (CRIADOR DE DEMÔNIOS) - Único"] = {
439551,
},
["Senhor da Pilhagem"] = {
439552,
},
["Senso de Dever"] = {
439556,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Goblin Detect Kick"] = {
439557,
},
["Nuvem de Esporos Infecciosos"] = {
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
["Fervilhando!"] = {
439565,
},
["Forja Rúnica"] = {
439568,
},
["Resíduo Devorador"] = {
439569,
450905,
1252064,
1252065,
},
["Resíduo Voraz"] = {
439570,
450903,
},
["Resíduo Faminto"] = {
439571,
450904,
},
["Lançador de Sinalizador Sentinela"] = {
439572,
439573,
},
["Adagas do Nexus"] = {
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
["Mensageiro Silenciado"] = {
439577,
457144,
},
["Nevoeiro Carmesim"] = {
439579,
440063,
},
["Wild Magic [DNT]"] = {
439580,
},
["Drenar Energia Periodicamente"] = {
439582,
},
["[DNT] Can Start Q01/02 Conversation"] = {
439583,
},
["Chamar Golem"] = {
439584,
},
["[DNT] Start Q01/02 Conversation"] = {
439585,
},
["Polinizar, Imolar"] = {
439592,
},
["[DNT] Flamethrower Trigger"] = {
439593,
},
["Coleta do Lança-chamas"] = {
439596,
},
["Amigo das Abelhas"] = {
439597,
},
["Atribuir"] = {
439602,
},
["[DNT] Flamethrower Visual"] = {
439603,
},
["Nevoeiro Verde"] = {
439604,
},
["Bruma Sombria"] = {
439605,
},
["Flower Cosmetic"] = {
439609,
450701,
450702,
450703,
450704,
450705,
},
["Liberar Feromônios"] = {
439610,
},
["Convocar as Forças"] = {
439611,
439612,
439613,
439614,
},
["[DNT]Valdrakken Citizen Kill Credit Spell"] = {
439615,
},
["Barragem de Foguetes (Linha)"] = {
439617,
439618,
439622,
},
["Gema de Memória Saqueada"] = {
439619,
},
["[DNT] Hit Reaction - VFX - Damage"] = {
439620,
},
["Ponto de Gancho"] = {
439625,
441183,
441728,
1239130,
},
["Atira-teia"] = {
439628,
440695,
},
["[DNT] Hit Confirmation - VFX - Damage"] = {
439631,
},
["[DNT] Hit Reaction - VFX - Poison"] = {
439633,
},
["Indumentária: Trapos do Bucaneiro Destemido"] = {
439634,
},
["[DNT] Hit Reaction - VFX - Knockback"] = {
439636,
},
["Vulto Ecoante"] = {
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
["Processo de Eliminação"] = {
439644,
439646,
439763,
439764,
},
["Thrall Leap [DNT]"] = {
439653,
439656,
},
["Distorção da Chama Sombria"] = {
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
["Ídolo de Ferro Inquebrável"] = {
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
["Evocar Miral Luva Letal"] = {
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
["Noctífera"] = {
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
["Projéteis do Caos"] = {
439702,
439706,
439730,
1282109,
1282112,
},
["Bismuto"] = {
439705,
},
["Aqirita"] = {
439707,
},
["Garraférrea"] = {
439708,
},
["Bismuto Abundante"] = {
439709,
},
["Aqirita Abundante"] = {
439710,
},
["Garraférrea Abundante"] = {
439711,
},
["Jazida de Bismuto"] = {
439712,
},
["Jazida de Aqirita"] = {
439713,
},
["Jazida de Garraférrea"] = {
439714,
},
["Bismuto Cristalizado"] = {
439715,
},
["Aqirita Cristalizada"] = {
439716,
},
["Garraférrea Cristalizada"] = {
439717,
},
["Bismuto Vertente"] = {
439718,
},
["Aqirita Vertente"] = {
439719,
},
["Garraférrea Vertente"] = {
439720,
},
["Bismuto Minera-fácil"] = {
439721,
},
["Aqirita Minera-fácil"] = {
439722,
},
["Garraférrea Minera-fácil"] = {
439723,
},
["Bismuto Camuflado"] = {
439724,
},
["Aqirita Camuflada"] = {
439725,
},
["Garraférrea Camuflada"] = {
439726,
},
["Bismuto Enredado"] = {
439727,
},
["Aqirita Enredada"] = {
439728,
},
["Garraférrea Enredada"] = {
439729,
},
["Tema Abundante"] = {
439735,
},
["Tema de Jazida"] = {
439736,
},
["Tema Cristalizado"] = {
439737,
},
["Tema Vertente"] = {
439738,
},
["Tema Minera-fácil"] = {
439739,
},
["Tema de Camuflagem"] = {
439740,
},
["Tema Enredado"] = {
439741,
},
["Sobrecarga de Cristalizados"] = {
439742,
},
["Sobrecarga de Vertentes"] = {
439743,
},
["Sobrecarga de Explosivos"] = {
439744,
},
["Sobrecarga de Depósitos Enredados"] = {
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
["Desequipar"] = {
439772,
},
["Aniquilação da Teia"] = {
439794,
439795,
445494,
},
["Queda Desacelerada"] = {
439802,
},
["[DNT] Celormu Up"] = {
439803,
},
["[DNT] Celormu Down"] = {
439804,
},
["Falar com Vanathia"] = {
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
["Borrifo Erosivo"] = {
439811,
440191,
448887,
448888,
451471,
451479,
451499,
},
["Cria Infestada"] = {
439812,
439815,
439817,
455284,
455373,
459658,
},
["Tumba Sedosa"] = {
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
["Sacudir Tocha"] = {
439816,
},
["Vela de Sangue Negro"] = {
439819,
},
["[DNT] Push Essence Tutorial"] = {
439828,
},
["Miasma Sangrento"] = {
439832,
1305735,
1305745,
1305769,
1305778,
},
["Abobrinha Saqueada A"] = {
439833,
441446,
},
["Réplica Gélida"] = {
439834,
439836,
439840,
},
["Bomba de Teia"] = {
439838,
439990,
439992,
449804,
451609,
451610,
454316,
1219640,
},
["Abobrinha Saqueada B"] = {
439839,
},
["Abobrinha Saqueada C"] = {
439844,
},
["Gemas de Memória Saqueadas"] = {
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
["Bota Velha Saqueada"] = {
439855,
},
["Relâmpago Violento"] = {
439856,
1257565,
1257566,
1257569,
1257576,
},
["Sermão Negro"] = {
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
["Caçada sob Céu Aberto"] = {
439868,
},
["Persistência do Espreitador Selvagem"] = {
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
["Florescer Resiliente"] = {
439880,
},
["[DNT] Reverse Cast Mirror Image"] = {
439881,
},
["Rede Raiz"] = {
439882,
439887,
439888,
},
["Infusão Estratégica"] = {
439890,
439891,
},
["Bombing Credits [DNT]"] = {
439892,
},
["Vórtice Enredante"] = {
439895,
},
["[DNT] Client Scene: Brinthe Becomes High Speaker"] = {
439896,
465025,
},
["Evocar Cavuqueiro de Duas Cabeças"] = {
439898,
},
["Portal do Verme"] = {
439899,
439900,
},
["Caminhada Florida"] = {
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
["Montar o Verme"] = {
439914,
439916,
439923,
439925,
},
["[DNT] Storm Sudden Death Aura - Intensity Four"] = {
439915,
},
["Adaga Mortal"] = {
439919,
},
["Arma Padrão"] = {
439921,
439952,
},
["Cutelo de Ferro Sangrento"] = {
439922,
},
["Espadão Calcificado"] = {
439924,
},
["Poder do Espreitador Selvagem"] = {
439926,
},
["Sabre de Aço Negro"] = {
439927,
},
["Signo Dourado do Senhor da Pilhagem"] = {
439928,
},
["Vínculo com a Natureza"] = {
439929,
},
["Florete Refinado do Senhor da Pilhagem"] = {
439930,
},
["Alfanje de Prata do Senhor da Pilhagem"] = {
439931,
},
["Degolador do Senhor da Pilhagem"] = {
439933,
},
["Escudo de Expulsão"] = {
439948,
440739,
},
["Canhão Portátil do Senhor da Pilhagem"] = {
439949,
},
["Canhão de Cobre"] = {
439950,
},
["Tiro Múltiplo Maravilhoso"] = {
439951,
},
["Bolhinha"] = {
439954,
},
["Decoy_OLD [DNT]"] = {
439957,
},
["[DNT] Niffen Clone"] = {
439962,
443289,
455579,
},
["Missões Diárias: Ancoradouro do Leão"] = {
439963,
439965,
},
["Missões Diárias: Ponto de Dominação"] = {
439964,
439966,
},
["Missões Diárias: Klaxxi"] = {
439967,
439969,
},
["[DNT] Reverse Cast Copy Brann"] = {
439968,
},
["[DNT] Undead Clone Shimmer"] = {
439970,
},
["Missões Diárias: Ordem da Serpente das Nuvens"] = {
439972,
439973,
},
["Missões Diárias: Ilha Perene"] = {
439974,
},
["Missões Diárias: Ilhe Perene"] = {
439975,
},
["Missões Diárias: Ilha do Trovão"] = {
439976,
439977,
439978,
439979,
},
["Evocar Clone Zumbi"] = {
439980,
},
["Barreira Flamejante"] = {
439984,
},
["Chuva Flamejante"] = {
439986,
440000,
},
["[DNT] Free Priest"] = {
439993,
},
["Evocar Braça"] = {
439994,
439999,
},
["Teias Vinculantes"] = {
440001,
464748,
},
["Engenho Fantástico"] = {
440003,
},
["Febre Sangrenta"] = {
440005,
440769,
},
["Chuva Terrana"] = {
440007,
440101,
440102,
},
["Vislumbrar a Paz"] = {
440008,
440016,
},
["Escova de Cabelo Empoeirada"] = {
440009,
},
["Blood Burst [DNT]"] = {
440011,
},
["[DNT] Priest Follow"] = {
440017,
},
["Removedor de Teias"] = {
440018,
},
["Beguiling Lure Aura [DNT]"] = {
440024,
},
["Isca Encantadora"] = {
440025,
},
["[DNT] Barrel Explosion - Cancel"] = {
440029,
},
["Amarras na Escuridão"] = {
440031,
443532,
},
["Domínio Tenaz"] = {
440033,
440035,
},
["Reduced Wild Wallop Damage [DNT]"] = {
440038,
},
["Crueldade de Xalan"] = {
440040,
},
["Alma Enegrecida"] = {
440043,
441638,
445731,
445736,
},
["Ferocidade de Xalan"] = {
440044,
},
["Marca de Peroth'arn"] = {
440045,
},
["Marca de Xavius"] = {
440046,
},
["Atividade Desperta Semanal"] = {
440047,
},
["Ritual da Fúria Odiosa"] = {
440048,
},
["Tática Cordúmbria"] = {
440051,
},
["Sementes da Morte"] = {
440055,
},
["Maldição do Sátiro"] = {
440057,
442804,
},
["Aura de Enfraquecimento"] = {
440059,
449587,
},
["Resiliência de Zevrim"] = {
440065,
},
["Desígnio de Cascopodre"] = {
440070,
},
["Remove Validation [DNT]"] = {
440075,
},
["[DNT] Pet Test"] = {
440076,
},
["Mel Gosmento"] = {
440082,
440087,
441171,
441179,
449702,
},
["Algibeira Grande de Brasões Oníricos do Draco"] = {
440088,
},
["Passo Xistoso"] = {
440099,
440100,
},
["Bolsa Grande de Brasões Despertos do Dragonetinho"] = {
440103,
},
["Enche Aí!"] = {
440104,
440147,
442108,
},
["Flight Aura [DNT]"] = {
440115,
460471,
1215271,
1256804,
},
["Constituição Harmoniosa"] = {
440116,
},
["Brotos Gêmeos"] = {
440117,
},
["Trepadeiras Vigorosas"] = {
440119,
},
["[DNT] Desecrated Ground"] = {
440125,
},
["Consagrar Solo"] = {
440126,
},
["[DNT] Command Priest Override Aura"] = {
440127,
},
["[DNT] Consecrate Ground"] = {
440128,
},
["Gadanhas de Gelo"] = {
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
["Marinada com Mel"] = {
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
["Explosão Ferrenha"] = {
440152,
449750,
},
["[DNT] Parrot Glider"] = {
440155,
},
["[DNT] Fall - Land- Explosion - Parrot"] = {
440157,
},
["Poça de Sangue Nerubiano"] = {
440165,
},
["Glifo de Pisão Feelino"] = {
440170,
},
["Coletor de Esporos"] = {
440173,
440174,
},
["Hora de Comer"] = {
440177,
},
["Impacto Implacável"] = {
440178,
},
["Potencialização Cristalina"] = {
440183,
},
["Toca Aqui!"] = {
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
["Erosão Perene"] = {
440193,
463428,
},
["[DNT] Ping Portal"] = {
440201,
},
["Linha de Bombardeio"] = {
440203,
},
["Causar Morte"] = {
440205,
470593,
},
["Notes Event Started Ping [DNT]"] = {
440209,
},
["[DNT] Summon Lava Slug"] = {
440211,
},
["Corroer Teia"] = {
440214,
},
["Veneno Horrendo"] = {
440215,
},
["Fingir de Morto (Sem Anim, Auto)"] = {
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
["Uma Bota Velha"] = {
440230,
},
["[DNT] Air Root Then Boost"] = {
440237,
},
["Aranhas de Cima a Baixo"] = {
440239,
},
["Se libertar da teia"] = {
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
["Carrinho de Mão"] = {
440244,
},
["Vassoura"] = {
440245,
},
["Rede de Kobold"] = {
440248,
445925,
},
["Glifo de Lança do Bastião"] = {
440250,
},
["Glifo da Caçada"] = {
440251,
},
["Glifo de Avivar as Chamas"] = {
440255,
},
["Glifo de Decreto Elísio"] = {
440256,
},
["Glifo de Jogos Mentais"] = {
440257,
},
["Glifo de Membro da Abominação"] = {
440258,
},
["Glifo de Chakram da Morte"] = {
440261,
},
["Glifo de Poder Cambiante"] = {
440262,
},
["Glifo de Fagulha Radiante"] = {
440264,
},
["Glifo de Armas de Ordem"] = {
440265,
},
["Glifo de Preço Divino"] = {
440267,
},
["Glifo de Bênção das Estações"] = {
440268,
},
["Glifo de Reprimenda Ecoante"] = {
440270,
},
["Glifo de Sepse"] = {
440272,
},
["Glifo de Flagelação"] = {
440275,
},
["Glifo de Onda Primordial"] = {
440276,
},
["Enfurecimento Poderoso"] = {
440277,
},
["Glifo de Apodrecimento d'Alma"] = {
440278,
},
["Abrir Grade"] = {
440280,
},
["Placas Entalhadas com Runas"] = {
440282,
440289,
440290,
},
["Glifo de Convocar Espíritos"] = {
440286,
},
["Glifo de Enxame Adaptável"] = {
440287,
},
["Uivo Energizante"] = {
440288,
},
["Peculiar Fungi"] = {
440294,
},
["Fungos Peculiares - Inspecionados"] = {
440298,
},
["Alchemy Event Started Ping [DNT]"] = {
440303,
},
["Pendente"] = {
440305,
1290353,
1290376,
},
["Estouros Sombrios"] = {
440308,
},
["Infiltrando"] = {
440319,
},
["Exfiltração"] = {
440320,
},
["Evocar Dispositivo de Veneno 01"] = {
440322,
440323,
440325,
},
["Dádiva de Xal'atath"] = {
440328,
1216944,
1221061,
1221063,
},
["Pergaminho Perene do Intelecto"] = {
440354,
},
["Pergaminho Perene da Fortitude"] = {
440355,
},
["[DNT] Tank"] = {
440356,
},
["[DNT] Assist"] = {
440358,
},
["Pergaminho Perene das Selvas"] = {
440361,
},
["Pergaminho Perene do Brado de Batalha"] = {
440364,
},
["Canhão de Banana do Fedo Fedido"] = {
440369,
440374,
},
["Visões Esporoinfusas"] = {
440371,
440379,
},
["Talhos do Caos"] = {
440377,
440403,
440407,
440413,
440521,
440566,
453683,
},
["Explosão Esporoinfusa"] = {
440378,
},
["Elekk Rosa: Veículo"] = {
440382,
},
["Polvilhado com Pó de Fungaçoite"] = {
440383,
},
["Coberto de Pó de Fungaçoite"] = {
440385,
},
["[DNT] Storm Sudden Death Aura - V2"] = {
440392,
},
["Vantagem do Trilha-tempo"] = {
440393,
},
["Carga de Elekk Rosa"] = {
440394,
},
["Tainted"] = {
440404,
440405,
},
["[DNT] Negatively Charged"] = {
440410,
},
["Shunpo das Sombras"] = {
440419,
440425,
440434,
440437,
},
["Paranoia Sombria"] = {
440420,
441285,
441286,
441391,
},
["Dosagem Experimental"] = {
440421,
440435,
442526,
442659,
442660,
},
["[DNT]Red Flower Kill Credit Spell"] = {
440428,
},
["Figurino Certo"] = {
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
["Esconde-esconde"] = {
440436,
440542,
448524,
448753,
448796,
1303800,
1303814,
1305377,
},
["Force Cast Ceaseless Flame [DNT]"] = {
440441,
},
["Forçar Lançamento de Murro Píreo"] = {
440443,
},
["Comedor de Almas de Zovaal"] = {
440444,
},
["Pisada Raivosa"] = {
440448,
},
["Destranca Terrana"] = {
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
["Terror da Morte"] = {
440466,
440469,
},
["Adaga da Geada"] = {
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
["Evocar 1x Besouro Nerubiano"] = {
440485,
},
["[DNT] Investigate Fail Ping"] = {
440500,
456315,
},
["Seta de Bolhas"] = {
440501,
440502,
},
["Erupção Empaladora"] = {
440503,
440504,
},
["Barragem de Bolhas"] = {
440506,
440508,
440509,
445412,
445415,
456780,
456783,
456784,
1243790,
1243792,
1243794,
},
["Espeto Empalador"] = {
440507,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe Ingress 1 Taxi"] = {
440512,
},
["<DNT> Start Conversation>"] = {
440515,
},
["Bolsão de Ar"] = {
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
["Detonar Mina"] = {
440519,
},
["Achei!"] = {
440525,
448799,
1303808,
},
["<DNT> Phase Shift"] = {
440530,
1226958,
},
["Escama do Despertar"] = {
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
["Abelha de Fogo"] = {
440544,
440546,
440548,
440565,
440568,
},
["Suprimentos nas Mãos"] = {
440550,
},
["Kobold Lt Death Ping [DNT]"] = {
440554,
},
["Evocar Isca Kobyss"] = {
440555,
},
["<DNT> Anduin Follow"] = {
440556,
440559,
},
["<DNT> Send Anduin to Turn in Spot"] = {
440570,
},
["Voador Nerubiano"] = {
440571,
},
["Desbloqueio de Mascote de WOTLK"] = {
440575,
},
["Corte Abismal"] = {
440576,
440577,
},
["Desbloqueio de Montaria de WOTLK"] = {
440578,
},
["Towing Egg Movement Check [DNT]"] = {
440582,
443462,
},
["[DNT] Drop Loot In Place"] = {
440587,
},
["Presença Acre"] = {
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
["Projétil de Teia"] = {
440619,
},
["Torre da Luz"] = {
440621,
},
["Luz do Lampião"] = {
440635,
442048,
},
["Evocação do Sangue Negro"] = {
440644,
},
["Vaga-fogo"] = {
440645,
440646,
442055,
},
["Tentativa e Erro"] = {
440647,
},
["Ordens Dadas"] = {
440649,
},
["Chamas Irrompentes"] = {
440652,
440653,
},
["Concluir Missão de Rastreamento"] = {
440654,
},
["Potencializado!"] = {
440655,
},
["Medidas Preventivas"] = {
440662,
},
["Salvar o dia"] = {
440669,
},
["Penas Divinas"] = {
440670,
},
["Cuidado Preventivo"] = {
440671,
},
["Não Perca Tempo"] = {
440681,
},
["[DNT] Holding Mug"] = {
440682,
},
["Pink Elekk Aura Cancel"] = {
440686,
},
["Salva de Mel"] = {
440687,
},
["[DNT]Emberthal Turn-in Conversation Aura"] = {
440688,
},
["Noite Eterna"] = {
440689,
442275,
442276,
442277,
442278,
442584,
464923,
},
["Bombardeio Alquímico"] = {
440691,
440694,
},
["Combinar Pedra Nula"] = {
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
["Varinha Diapasão"] = {
440716,
445550,
},
["Proteção Próxima"] = {
440717,
},
["[DNT] Node Kill Credit"] = {
440718,
1232053,
},
["Brinthe Takeoff [DNT]"] = {
440719,
},
["Alinhamento de Nodo"] = {
440723,
440736,
440737,
},
["Bandagens Coletadas"] = {
440729,
},
["Apoiar Prateleiras"] = {
440732,
},
["Prateleiras Soltas"] = {
440733,
},
["Aumentar Modificador de Aparência"] = {
440735,
},
["Circunstâncias Previstas"] = {
440738,
},
["[DNT] Cancel Beckon Conversation"] = {
440740,
},
["Visão Dupla"] = {
440742,
},
["Molda-sinas"] = {
440743,
},
["De Carona"] = {
440744,
440752,
440774,
},
["Alinhando"] = {
440749,
440753,
440755,
440756,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Decoy Detected - 1. Ping Area Trigger Creator"] = {
440750,
},
["[DNT] Void Zone - Grant Experience - Pirate Loot"] = {
440758,
},
["Teleporte para Algum Lugar"] = {
440765,
446148,
},
["Segurança Garantida"] = {
440766,
},
["Arrastando para Local Seguro"] = {
440767,
440770,
},
["Carona de Alekk Para Casa"] = {
440787,
},
["Arsenal: Armamento Maculado pelo Caos"] = {
440797,
},
["[DNT] Wenren Helped Kill Credit"] = {
440799,
},
["Abate Sombrio"] = {
440800,
440801,
454762,
457818,
458117,
458183,
},
["Esmagamento da Fenda Sombria"] = {
440805,
440806,
440807,
458849,
458850,
},
["Evocar Chave"] = {
440808,
440811,
},
["Portador de Pergaminhos"] = {
440814,
},
["No NPC Damage Below 100%"] = {
440816,
},
["Disparo do Esquife"] = {
440819,
},
["Fio de Experiência"] = {
440831,
443196,
443206,
443215,
452592,
452600,
452608,
452616,
},
["Bondade de Chi-Ji"] = {
440834,
440839,
},
["Raiva Desdenhosa"] = {
440849,
},
["[DNT] Unlearn Timerunning Utility Spells"] = {
440850,
},
["Pergaminho Perene do Caos"] = {
440851,
},
["Pergaminho Perene do Poder Místico"] = {
440852,
},
["Prece do Desespero Expurgado"] = {
440853,
},
["Prece da Dúvida Expurgada"] = {
440854,
},
["Prece do Medo Expurgado"] = {
440855,
},
["Pipe Cap [DNT]"] = {
440863,
},
["Gerar Combina-runas"] = {
440866,
},
["Portão Principal de Nerub-ar"] = {
440867,
},
["Bocarra Escancarada"] = {
440869,
},
["Aura de Barragem"] = {
440871,
440894,
},
["Put Me in the Water Aura [DNT]"] = {
440872,
440979,
},
["Sacrário de Nerub-ar"] = {
440875,
},
["Chuva de Mel"] = {
440876,
440880,
440881,
440887,
},
["Kill Trigger"] = {
440877,
},
["Quartel de Nerub-ar"] = {
440878,
},
["Ponte de Nerub-ar"] = {
440879,
},
["Carona até as Furnas"] = {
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
["Ponha-me na Água"] = {
440905,
440980,
},
["[DNT] Fearbreaker Aura"] = {
440907,
443627,
},
["Câmaras de Evolução de Nerub-ar"] = {
440908,
},
["Phase: Murmuring Guards [DNT]"] = {
440909,
},
["Salão Opulento de Nerub-ar"] = {
440910,
},
["Poças de Sangue de Nerub-ar"] = {
440911,
},
["Caos Atemporal"] = {
440916,
},
["Fist Weapons [DNT]"] = {
440918,
},
["Toque Perene"] = {
440920,
},
["Refinar Pelegos - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
440929,
},
["Campo de Gelo"] = {
440933,
},
["Refinar Pelegos - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
440934,
},
["Refinar Couro - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
440937,
},
["Refinar Couro - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
440938,
},
["Aderência Gélida"] = {
440939,
},
["Violência Expurgada"] = {
440940,
},
["Refinar Quitina - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
440942,
},
["Refinar Quitina - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
440943,
},
["Indumentária: Placa do Vingador Sagrado"] = {
440944,
},
["Indumentária: Sedas da Seita Abissal"] = {
440946,
},
["Indumentária: Uniforme de Ônix Ígneo"] = {
440947,
},
["Indumentária: Vestimenta de Renascimento de Ela'lothen"] = {
440948,
},
["Indumentária: Chamas do Blasfemo Aldrachi"] = {
440949,
},
["Indumentária: Socapa do Vigia Shado-Pan"] = {
440950,
},
["Indumentária: Joias do Chamado da Tentação"] = {
440952,
},
["Indumentária: Troféus do Campeão Fanático"] = {
440953,
},
["Indumentária: Exoesqueleto Forjado em Almas Enteiado"] = {
440954,
},
["Indumentária: Paramentos do Magíster Sin'dorei"] = {
440955,
},
["Indumentária: Escamas do Acumulador de Ouro"] = {
440956,
},
["Indumentária: Camuflagem do Caçador Berramedo"] = {
440957,
},
["Indumentária: Iminência do Discípulo de Krag'wa"] = {
440958,
},
["Arsenal: Armamentos do Vingador Sagrado"] = {
440959,
},
["Arsenal: Segredos da Seita Abissal"] = {
440961,
},
["Arsenal: Lâminas de Ônix Ígneo"] = {
440962,
},
["Arsenal: Bênçãos de Renascimento"] = {
440963,
},
["Arsenal: Glaives do Blasfemo Aldrachi"] = {
440964,
},
["Arsenal: Arsenal do Vigia Shado-Pan"] = {
440965,
},
["Arsenal: Instrumentos do Chamado da Tentação"] = {
440966,
},
["Arsenal: Agressão do Campeão Fanático"] = {
440967,
},
["Arsenal: Armamento Forjado em Almas Enteiado"] = {
440968,
},
["Arsenal: Encantamento do Magíster Sin'dorei"] = {
440969,
},
["Arsenal: Tesouro do Acumulador de Ouro"] = {
440970,
},
["Arsenal: Preferência do Caçador Berramedo"] = {
440971,
},
["Arsenal: Ferramentas do Discípulo de Krag'wa"] = {
440973,
},
["Vela Derretida"] = {
440974,
445484,
456363,
},
["Me Pegue"] = {
440976,
},
["Afiar a Faca"] = {
440977,
1223388,
},
["Porta-aeronaus Potencializado"] = {
440978,
},
["Destroy Fish On Abandon [DNT]"] = {
440982,
},
["Ataque: Flecha da Geada"] = {
440983,
},
["Repulsão da Ordem da Noite"] = {
440984,
440985,
440986,
},
["Cosmetic - EmoteWave Sitting"] = {
440988,
},
["Desbloquear Porta"] = {
440990,
440994,
},
["Enganchando"] = {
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
["Vitalidade Veterana"] = {
440993,
},
["Imobilização"] = {
440998,
},
["Pulso Envenenado"] = {
440999,
441145,
},
["Vista Aprimorada"] = {
441000,
},
["Me Veja!"] = {
441002,
1260813,
},
["Carregando Manto"] = {
441006,
},
["Carregando Luvas"] = {
441007,
},
["Carregando Dispositivo Titânico"] = {
441009,
},
["Holding Weapons [DNT]"] = {
441013,
},
["Feromônios Fortificantes"] = {
441015,
},
["Feromônio de Berserker"] = {
441016,
},
["Feromônios Rançosos"] = {
441019,
441021,
},
["Correntes Luminares"] = {
441020,
},
["Luminar"] = {
441022,
464575,
},
["Feromônios Nerubianos"] = {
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
["Entregar Manto"] = {
441026,
},
["Entregar Luvas"] = {
441027,
},
["Entregar Armas"] = {
441028,
},
["Entregar Dispositivo Titânico"] = {
441029,
441854,
},
["Garrafa Saqueada"] = {
441031,
},
["Deliver Cinderbrew KC [DNT]"] = {
441034,
},
["[DNT] Create Cinderbrew Sampler"] = {
441036,
},
["Feromônios Voláteis"] = {
441037,
441038,
441039,
441040,
},
["Ódio Expurgado"] = {
441046,
},
["Orgulho Expurgado"] = {
441048,
},
["Ira Expurgada"] = {
441050,
},
["Túnica com Marcações Rúnicas"] = {
441051,
},
["Pisantes com Marcações Rúnicas"] = {
441052,
},
["Agarres com Marcações Rúnicas"] = {
441053,
},
["Capuz com Marcações Rúnicas"] = {
441054,
},
["Culotes com Marcações Rúnicas"] = {
441055,
},
["Dragonas com Marcações Rúnicas"] = {
441056,
},
["Cintel com Marcações Rúnicas"] = {
441057,
},
["Embraces com Marcações Rúnicas"] = {
441058,
},
["Peitoral Gravado com Glifos"] = {
441059,
},
["Pisoteadores Gravados com Glifos"] = {
441060,
},
["Manoplas Gravadas com Glifos"] = {
441061,
},
["Socapa Gravada com Glifos"] = {
441062,
},
["Cuísses Gravadas com Glifos"] = {
441063,
},
["Palas Gravadas com Glifos"] = {
441064,
},
["Amarra Gravada com Glifos"] = {
441065,
},
["Avambraços Gravados com Glifos"] = {
441066,
},
["[DNT] Cancel Stealth"] = {
441071,
},
["Ímã de Memórias"] = {
441075,
441078,
441095,
},
["Tambores Perenes"] = {
441076,
},
["Ampola do Trilha-tempo"] = {
441079,
},
["Explosão Ácida"] = {
441080,
441083,
441084,
442111,
460782,
},
["Recuperação de Gemas"] = {
441085,
441086,
453472,
453473,
},
["Estouro Magnético"] = {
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
["Grogue de Poder do Trilha-tempo"] = {
441108,
},
["Grogue de Vida do Trilha-tempo"] = {
441109,
},
["Estratégias Antigas"] = {
441111,
},
["Gostosura de Draco"] = {
441117,
1225965,
},
["Bzz-uca"] = {
441119,
441123,
441344,
},
["Evocar Aranhas na Cara"] = {
441121,
},
["[DNT] Combat Section 1!"] = {
441122,
447530,
},
["Trinado da Ninhada Saciada"] = {
441131,
460613,
},
["Ovo Pequeno"] = {
441138,
444332,
452661,
453962,
457547,
},
["Weapon Visual [DNT]"] = {
441139,
},
["Vergões"] = {
441141,
},
["Ovo Médio"] = {
441142,
442723,
446400,
452664,
453968,
458956,
},
["Abelhas?"] = {
441148,
},
["Vale de Nostwin"] = {
441154,
1225967,
},
["Zezé ZZ-01-47 Resposta Normal"] = {
441156,
},
["Zezé ZZ-01-47 Resposta Rude"] = {
441158,
},
["Zezé ZZ-01-47 - Resposta Bip-bop"] = {
441159,
},
["Sabedoria das Eras"] = {
441167,
},
["Pergaminho de Evocação"] = {
441169,
},
["Ovo Grande"] = {
441174,
442691,
452665,
453969,
},
["Isca Skardyn"] = {
441178,
441218,
441220,
},
["Frenesi da Retidão"] = {
441197,
441198,
441199,
},
["Liderasa"] = {
441206,
},
["Mártir Sagrado"] = {
441207,
441208,
441209,
441210,
},
["Batalha Estendida"] = {
441212,
},
["Derramar Bebida"] = {
441214,
},
["Aura Pulsante"] = {
441217,
},
["Study the Altar [DNT]"] = {
441223,
441349,
441350,
},
["Perturbado"] = {
441224,
460927,
},
["Comparsa da Fiandeira"] = {
441227,
465376,
465720,
465721,
},
["Cosmetic - EmoteTalk Upper"] = {
441232,
441234,
},
["Cifra: Acerto Crítico"] = {
441236,
},
["Cifra: Aceleração"] = {
441237,
},
["Cifra: Maestria"] = {
441238,
},
["Cifra: Versatilidade"] = {
441239,
},
["Amostras Grátis?"] = {
441242,
},
["Cerco Implacável"] = {
441246,
441248,
},
["Reset Combat [DNT]"] = {
441249,
},
["Espelhos"] = {
441250,
},
["Kit de Reparos"] = {
441251,
446113,
},
["Voador Veloz"] = {
441253,
},
["Mel Rejuvenescedor"] = {
441254,
441311,
441627,
441646,
},
["Kill Ping [DNT]"] = {
441258,
},
["Arpão de Teia"] = {
441261,
},
["Boss Ping [DNT]"] = {
441262,
},
["Distrações Ardilosas"] = {
441263,
},
["Alvoroço Gigante"] = {
441264,
},
["Criatura da Caverna"] = {
441267,
},
["Cobertura Estática"] = {
441269,
},
["Zap [DNT]"] = {
441271,
463861,
},
["Golpes Surpreendentes"] = {
441273,
},
["Golpes Desnorteadores"] = {
441274,
},
["Kobold Escondido"] = {
441278,
},
["Kobold Evocado"] = {
441279,
},
["Skardyn Evocado"] = {
441280,
},
["Alarme Sonoro"] = {
441287,
441288,
444298,
},
["Catalyzing Froth"] = {
441291,
441293,
},
["[DNT] Burning Flames"] = {
441292,
441393,
},
["Gravar Picareta"] = {
441296,
},
["11.0 Z2 - Max Level - Ch 3 - Q02 - Detection Grace Period"] = {
441309,
},
["Ferida Lacerada"] = {
441314,
},
["Garras Afiadíssimas"] = {
441315,
},
["Frenesi Saltador"] = {
441316,
441319,
441341,
441343,
},
["Extraction [DNT]"] = {
441317,
},
["Forma Impecável"] = {
441321,
441326,
},
["[DNT] Investigation Success"] = {
441322,
},
["[DNT] Vehicle Test Spell"] = {
441323,
},
["Grifo Dourado Lembrado"] = {
441324,
},
["Mantícora Lembrada"] = {
441325,
},
["Veículo da Cadeira da Estalagem"] = {
441328,
},
["Ovo Delicioso"] = {
441330,
},
["Spawn Sound [DNT]"] = {
441331,
},
["[DNT] Attack2HL>CombatWound"] = {
441332,
},
["Esporos Corruptivos"] = {
441333,
442694,
},
["Despertar Explosivo"] = {
441334,
},
["[DNT] Zarein Zaps Victims"] = {
441338,
},
["Mil Cortes"] = {
441346,
},
["Ira do Enxame"] = {
441351,
441353,
},
["[DNT] Time Bubble"] = {
441356,
1241140,
},
["Ouvir a Canção"] = {
441358,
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
["Propaganda da Ordem da Noite"] = {
441366,
},
["Rajada Veloz"] = {
441367,
459497,
},
["Atordoamento dos Esporos"] = {
441374,
},
["[DNT] 11.0 Z1 - Max Level - 10 - Post RTC (RPS)"] = {
441386,
441411,
},
["Com Medo do Escuro"] = {
441390,
441633,
},
["Peçonha de Abelha"] = {
441394,
441397,
},
["Sem Escrúpulos"] = {
441398,
},
["Tão Matreiro"] = {
441403,
},
["Enlouquecimento pela Sombra"] = {
441405,
},
["[DNT] Countdown Aura"] = {
441407,
},
["Não Levante Suspeitas"] = {
441415,
},
["Broto Mortal"] = {
441422,
},
["Transição de Fase"] = {
441425,
1235601,
},
["Phase Transition P2 -> P1"] = {
441427,
},
["Cobertura Nublosa"] = {
441429,
441587,
},
["Aplicando Feromônios"] = {
441431,
445014,
},
["Lote Fracassado"] = {
441434,
441496,
441501,
441505,
},
["Modo Aracnofobia"] = {
441437,
},
["Inferninho do Mensageiro Mecânico"] = {
441438,
},
["Spawn Machine Speaker [DNT]"] = {
441440,
},
["Fartura da Luz"] = {
441442,
},
["Mexilhão Gostoso"] = {
441443,
},
["Saco de Temperos"] = {
441444,
},
["Phase Transition P1 -> P2"] = {
441445,
1230231,
},
["Empunhadura Abençoada para Arma"] = {
441460,
443743,
447005,
},
["Elo de Armadura Estrebuchante"] = {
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
["Gênese Feral"] = {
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
["Aspiradeiro"] = {
441488,
},
["Fim da História!"] = {
441494,
446746,
},
["Aspirado"] = {
441495,
441500,
441516,
441603,
},
["Esporoterapia"] = {
441503,
},
["<DNT> Start Private Conversation"] = {
441509,
},
["Bebida Explosiva"] = {
441518,
453810,
},
["Talheres"] = {
441521,
},
["Evocação de Talheres"] = {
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
["Vontade de Xalan"] = {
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
["Indumentária: Lealdade dos Lançanegra"] = {
441539,
},
["Visão do Arquimago"] = {
441541,
},
["Desentupir Ralo"] = {
441542,
441550,
},
["Remover Correntes"] = {
441544,
},
["Puxão da Teia"] = {
441546,
441547,
441548,
450900,
450901,
},
["Limpeza do Ralo Concluída"] = {
441549,
},
["Drain Area Trigger [DNT]"] = {
441552,
},
["Trauma Reativo"] = {
441554,
441692,
461638,
464628,
},
["Evocar Chefe da Alga"] = {
441555,
},
["Vapor Reativo"] = {
441556,
441703,
451275,
451315,
},
["Controlador de Remy"] = {
441563,
},
["Sobrecarga de Cifras"] = {
441573,
},
["Ataque Surekiano"] = {
441579,
441611,
441621,
},
["Aspirador Aéreo"] = {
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
["Domo de Raios"] = {
441608,
},
["Remover Aura de Deus Antigo"] = {
441610,
},
["Descarga Torpe"] = {
441612,
450394,
450395,
450522,
465175,
},
["Vórtice de Teia"] = {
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
["Holo de Dagran - Missão da Megamina Aceita"] = {
441632,
},
["[DNT]Ping Wife to Eat Husband"] = {
441637,
},
["Pata Molhada Lembrado"] = {
441643,
449777,
},
["Sede de Sangue Anormal"] = {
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
["Início da História"] = {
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
["Emanações Más"] = {
441653,
},
["Shadowvein Mine Final Lever Activation Credit [DNT]"] = {
441655,
},
["Balanço de Tela em Si Atrasado"] = {
441658,
},
["Magni?"] = {
441660,
},
["Granada de Feromônios"] = {
441663,
},
["Vela Encasulada"] = {
441664,
},
["Bainy, o Barril"] = {
441665,
},
["Ampola de Feromônios Agressivos"] = {
441670,
},
["Fonte de Força"] = {
441675,
},
["Plataforma de Salto do Elekk"] = {
441677,
},
["Maestria de Forma Selvagem"] = {
441678,
441685,
441686,
441688,
},
["PH.Deuses Antigos te odeiam"] = {
441687,
},
["Metamorfose Potencializada"] = {
441689,
},
["Surto de Poder Selvagem"] = {
441691,
441704,
442562,
},
["Motherlode Complete - Ping ZZ"] = {
441694,
},
["Potencial Ursino"] = {
441695,
441698,
},
["Holo de Dagran - Missão da Megamina Concluída"] = {
441697,
},
["Potencial Felino"] = {
441701,
441702,
},
["Poder da Revoada Negra"] = {
441705,
},
["Imagens Estranhas"] = {
441707,
441710,
},
["Cancelar Magni"] = {
441708,
},
["Parar Controle"] = {
441709,
},
["Integrante da Expedição Evocado"] = {
441713,
},
["Velocidade do Vencedor"] = {
441714,
},
["Teia Amortecedora"] = {
441715,
},
["[DNT] Q6 Client Scene"] = {
441718,
},
["Emboscada do Chamariz"] = {
441720,
},
["[DNT] Shraubendre Supercharge"] = {
441723,
},
["Coleira de Teias"] = {
441724,
},
["[DNT] Robot Attack Complete"] = {
441729,
},
["Projétil Enegrecido"] = {
441730,
},
["[DNT] 11.0 Z1 - Max Level - 15 - Teleport to Start"] = {
441734,
},
["Dinamite Minera-fácil"] = {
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
["Armadilha de Rã das Águas Paradas"] = {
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
["Feixe de Manutenção"] = {
441770,
441864,
442748,
},
["Acionamento da Armadilha"] = {
441771,
},
["Salva Entrópica"] = {
441775,
460599,
460600,
},
["[DNT] \"Go Loud\" Explosion Timeline Scene"] = {
441778,
},
["Fios da Realidade"] = {
441780,
441782,
445510,
},
["Lâmina Ascendente"] = {
441786,
},
["Investida por Terra"] = {
441790,
442084,
451328,
},
["Erupção Entocada"] = {
441791,
460360,
},
["Pterrordax Âmbar"] = {
441794,
},
["Véu de Feromônios"] = {
441795,
442178,
442185,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G1 - Final Wave Ready"] = {
441797,
},
["Queda da Rocha"] = {
441798,
441799,
},
["Explosivos Sombrios"] = {
441803,
},
["Investida de Luz"] = {
441804,
453563,
1248158,
},
["Relíquia Sombria"] = {
441805,
},
["Ferida Medonha"] = {
441809,
441812,
451177,
},
["Acidente Relacionado a Picareta"] = {
441813,
},
["Agressão Inclemente"] = {
441814,
441817,
},
["Cárcere Sombrio"] = {
441820,
},
["Golpes Mortíferos"] = {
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
["Agravar Feridas"] = {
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
["Alvoroço de Garras"] = {
441835,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G3 - Final Wave Ready"] = {
441836,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G4 - Final Wave Ready"] = {
441837,
},
["Cadeira de Praia Colorida"] = {
441839,
},
["Força Bestial"] = {
441841,
},
["Resistência do Bando"] = {
441844,
},
["Mirar no Coração"] = {
441845,
458724,
},
["Destronar os Poderosos"] = {
441846,
},
["Moldando"] = {
441849,
444278,
},
["[DNT] Finich combat section 1"] = {
441858,
},
["Grilhões Régios"] = {
441859,
441860,
441865,
441867,
441870,
441877,
441881,
441882,
},
["Enviar Ping ZZ para a Bateria"] = {
441863,
},
["[DNT] Finish combat either section"] = {
441866,
442121,
442148,
447525,
},
["Olho do Despertar"] = {
441871,
},
["Casulo Real"] = {
441872,
},
["Fantoche"] = {
441879,
},
["Carrying Y'tekhi[DNT]"] = {
441886,
},
["Fire - cosmetic [DNT]"] = {
441888,
},
["Envia um Ping para a Bateria Explodir"] = {
441889,
},
["Explosão de Bateria"] = {
441890,
},
["Teia da Mina com Nerubiano Pendurado Longa"] = {
441892,
},
["Definhamento"] = {
441894,
},
["[DNT] Whiskerlash Skull Hat"] = {
441898,
},
["Bomba de Cinzagris"] = {
441906,
441925,
442053,
},
["Embaixo da Pedra"] = {
441926,
},
["Boca-livre"] = {
441950,
},
["Disfarce Oculto"] = {
441952,
},
["Pegar Borboletas"] = {
441953,
},
["Borboleta Vivazes"] = {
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
["Seda Agarradora"] = {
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
["Pote de Bichos-centelha"] = {
441962,
442094,
442099,
442101,
442106,
},
["Habilidade de Pacto"] = {
441963,
},
["Técnicas Ancestrais"] = {
441965,
},
["Selvageria Antiga"] = {
441967,
},
["Rapidez Antiga"] = {
441968,
},
["Ataque: Rompe-terra"] = {
441970,
},
["Ataque: Redemoinho Ígneo"] = {
441971,
},
["Ataque: Escudo Sagrado"] = {
441972,
},
["Ataque: Esfera de Mana"] = {
441973,
},
["Ataque: Machado Calcinante"] = {
441974,
},
["Ataque: Ventos Cortantes"] = {
441975,
},
["Ataque: Bomba Estelar"] = {
441976,
},
["Fome Antiga"] = {
441977,
1233463,
1233464,
1233466,
},
["Ataque: Pancavala Tóxica"] = {
441978,
},
["Utilitário: Estrepes Explosivos"] = {
441979,
},
["Utilitário: Sumir nas Sombras"] = {
441980,
},
["Manobras Antigas"] = {
441981,
},
["Utilitário: Forma Feérica"] = {
441982,
},
["Utilitário: Correntes do Caçador"] = {
441983,
},
["Utilitário: Salto Estremecedor"] = {
441984,
},
["Utilitário: Rechace"] = {
441985,
},
["Utilitário: Monte de Neve"] = {
441986,
},
["Indumentária: Máscara de Lukou"] = {
441987,
},
["Indumentária: Máscara de Kevo ya Siti"] = {
441988,
},
["[DNT] Drain Cosmetic Phase"] = {
441989,
},
["Luz na Escuridão"] = {
441991,
1271817,
1271896,
1271934,
},
["Acesso ao Laboratório"] = {
441992,
},
["Maintain Pheromone Aura [DNT]"] = {
441993,
},
["Utilitário: Armadilhas de Aço"] = {
441995,
},
["Utilitário: Tempestade de Vento Localizada"] = {
441996,
},
["[DNT] Combat Section 2!"] = {
442000,
},
["[DNT] Finish combat section 2"] = {
442035,
},
["Detectar Ilusão"] = {
442036,
},
["Casulo Tecido"] = {
442039,
442040,
442303,
442305,
442323,
},
["Mistura Instável: Sono"] = {
442044,
},
["Esmagar Ilusões"] = {
442046,
444095,
},
["[DNT] Splash Visual"] = {
442051,
},
["Borrifo de Cisão Férreo"] = {
442052,
},
["Item: Tempo Engarrafado"] = {
442057,
},
["Item: Barril Rolante"] = {
442070,
},
["Item: Golpe das Galinhas"] = {
442071,
},
["Item: Lançador de Gravidade Gnômico"] = {
442072,
},
["Item: Foguetes de Cola Goblínicos"] = {
442073,
},
["Item: Canhoneio do Barrileiro"] = {
442074,
},
["Item: Mecanotoca"] = {
442075,
},
["Item: Lanches de Papagaio"] = {
442076,
},
["Pedido Pronto!"] = {
442077,
442078,
},
["Pedido Pronto"] = {
442079,
},
["Item: Baú Alterado"] = {
442080,
},
["Item: Bomba de Fumaça"] = {
442081,
},
["Item: Corveta à Prova de Tempestade"] = {
442082,
},
["Item: Boneco de Neve Estranho"] = {
442083,
},
["Item: A Emboscada"] = {
442085,
},
["Gerar Blocos de Minério"] = {
442086,
442087,
442088,
442089,
442090,
442091,
},
["Estilhaço Saqueado"] = {
442093,
},
["Liberar Essência da Vida"] = {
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
["Morte das Sombras"] = {
442114,
442115,
},
["Espumante"] = {
442117,
442122,
},
["Buraco Muito Alto"] = {
442118,
442165,
},
["[DNT] Awakening The Machine End/Teleport/Failstate"] = {
442120,
},
["Apresentando-se"] = {
442123,
},
["Buscando"] = {
442126,
1213822,
1225738,
1226635,
1250844,
},
["First Ascended Name Override [DNT]"] = {
442127,
},
["Mistura Instável: Murchamento"] = {
442128,
},
["Mistura Instável: Executar"] = {
442129,
},
["Mistura Instável: Rejuvenescer"] = {
442130,
},
["Mistura Instável: Sofrimento"] = {
442131,
},
["Mistura Instável: Indomável"] = {
442132,
},
["Mistura Instável: Voraz"] = {
442133,
442202,
},
["Estilhaço Chamejante"] = {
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
["[RP]Esfera de Caos"] = {
442143,
442151,
},
["Infecção Micótica"] = {
442146,
},
["<DNT> Send Event"] = {
442152,
},
["<DNT> Placeholder text"] = {
442160,
},
["Luz Suave"] = {
442167,
},
["Obscurecimento Sombrio"] = {
442169,
},
["Honrar Terrano Inerte"] = {
442170,
},
["Extração Elemental"] = {
442171,
},
["Cegueira da Luz"] = {
442172,
442173,
},
["Extração de Areia"] = {
442174,
442181,
},
["Extração de Algas"] = {
442175,
},
["Extração de Água"] = {
442176,
},
["Exorcizar"] = {
442179,
},
["Extração do Mar"] = {
442182,
},
["Extração Aquática"] = {
442183,
},
["Céus Ameaçados"] = {
442187,
},
["[DNT]Cancel Husband Nerubian Summon"] = {
442195,
},
["Barra Limpa!"] = {
442196,
},
["Ajuda a Klaskin"] = {
442198,
},
["Channel: Dark Water Magic to Target and cosmetic stun"] = {
442199,
},
["Summon Webslinger [DNT]"] = {
442200,
461340,
},
["Seringa do Conspurcador"] = {
442205,
},
["Teia Reativa"] = {
442208,
442228,
442229,
442230,
442231,
442232,
442234,
},
["Levantem!"] = {
442209,
},
["Contenções Sedosas"] = {
442210,
},
["[DNT] Player Mounts Shraubendre - 12"] = {
442220,
},
["Repreensão Desesperadora"] = {
442237,
},
["Estandarte Dracônico dos Aspectos"] = {
442240,
},
["Acendendo Incenso"] = {
442244,
1300835,
},
["Small Distraction - Credit"] = {
442245,
},
["Pavor Cascateante"] = {
442248,
442269,
442270,
442271,
},
["Convocar Maga da Teia"] = {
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
["Chamar Parasitas"] = {
442261,
},
["Energia a Cem"] = {
442262,
1311506,
},
["Mutação: Acelerado"] = {
442263,
458207,
},
["Despawn Me (DNT)"] = {
442265,
},
["Erupção do Cogumelo de Mina"] = {
442266,
442273,
442279,
},
["Sede de Sangue do Conspurcador"] = {
442267,
},
["Sangue Conspurcado"] = {
442268,
},
["Golpe Conspurcante"] = {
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
["Cobertura Corrompida"] = {
442285,
},
["[DNT]Coast is Clear Kill Credit"] = {
442286,
},
["Rajada Ascendida"] = {
442287,
},
["Embainhar Arma de Teste"] = {
442288,
},
["Fim Sangrento"] = {
442289,
},
["Arte da Glaive"] = {
442290,
444661,
444810,
},
["Glaive do Aniquilador"] = {
442294,
444686,
444764,
1283344,
},
["[DNT]Returned Husband Kill Credit Spell"] = {
442298,
},
["[DNT] Cosmetic Spell"] = {
442302,
},
["Reconhecimento do Bazar do Umbral"] = {
442308,
442310,
},
["Reconhecimento da Garganta Crispada"] = {
442312,
},
["[DNT] Haimaz Flower Hat"] = {
442314,
},
["Rios Conjurados"] = {
442315,
455493,
1282440,
},
["[DNT] 11.0 Z1 - Max Level - Stormriders Assessed"] = {
442317,
},
["Só Uma História"] = {
442318,
442322,
},
["[DNT] Healer Threat Reduction"] = {
442320,
},
["[DNT] Trigger Shraubendre"] = {
442325,
},
["Constructo Lembrado"] = {
442327,
},
["Refinar Bismuto |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
442328,
},
["Refinar Bismuto |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
442329,
},
["Refinar Aqirita |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
442330,
},
["Refinar Aqirita |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
442331,
},
["Refinar Minério de Garraférrea |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
442332,
},
["Refinar Minério de Garraférrea |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
442333,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 1 Egress - Teleport Version [DNT]"] = {
442335,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 2 Egress - Teleport Version [DNT]"] = {
442336,
},
["Criação Lembrada"] = {
442337,
},
["Iniciar Ilhas do Dragão"] = {
442340,
},
["[DNT]Ping Guardian Klaskin to Despawn"] = {
442341,
},
["Iniciar Caverna Zaralek e Fendas Temporais"] = {
442342,
},
["Iniciar Sonho Esmeralda"] = {
442343,
},
["[DNT]Ping Snack Klaskin to Teleport"] = {
442344,
},
["[DNT] Hearing Whispers"] = {
442346,
},
["Disparando o Canhão"] = {
442347,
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
["Mecatraje da Abóboda de Pedra"] = {
442358,
},
["[DNT]Aura for Player to see Snack Husband"] = {
442359,
},
["[DNT]Cancel Snack Husband Aura"] = {
442360,
},
["Saída Próxima Aleatória"] = {
442361,
},
["[DNT] Despawn Personal Clones"] = {
442365,
471708,
1265503,
1265946,
1278015,
},
["Evocar Elmo Semecórdio"] = {
442368,
442370,
},
["Baluarte de Raios"] = {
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
["Arremessar Brilho da Estrela"] = {
442388,
},
["Brilho da Estrela"] = {
442389,
},
["Controle"] = {
442390,
},
["<DNT> Delay Test"] = {
442394,
},
["Burrow Effect [DNT]"] = {
442398,
},
["Tomo do Despertar Dracônico"] = {
442401,
},
["Dádiva do Emissário"] = {
442408,
},
["Utilitário: Baluarte de Raios"] = {
442413,
},
["Lanceiro Teceferro"] = {
442418,
},
["Canaz Sombrio"] = {
442419,
},
["[DNT] Player Tracker - Teammate In Storm"] = {
442420,
},
["Muita Calma Nessa Hora!"] = {
442427,
},
["Pavio do Fogo Indômito"] = {
442429,
442801,
},
["Ingerir Sangue Negro"] = {
442430,
442432,
442437,
446848,
449128,
450545,
453953,
466895,
},
["Surpresa de Véu de Inverno"] = {
442433,
},
["Arconte da Tempestade"] = {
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
["Rajada de Glaives"] = {
442435,
},
["Caixa de Chutáveis"] = {
442444,
},
["Companheiro de Imersão"] = {
442446,
},
["KC: Helped Small [DNT]"] = {
442447,
},
["Jaula de Sinistrama"] = {
442453,
442455,
442457,
442493,
450754,
},
["Trompa Pétrea do Punho de Prata"] = {
442454,
},
["[DNT] Lightning Absorb"] = {
442458,
},
["Poder do Sangue Negro"] = {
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
["Fila para Queda de Theramore"] = {
442469,
442471,
},
["Fila para Adaga no Escuro"] = {
442470,
442472,
},
["Fila para Um Pouco de Paciência"] = {
442473,
442474,
},
["Fila para Batalha em Alto-mar"] = {
442475,
442476,
},
["Fila para Batalha em Alto-mar Heroico"] = {
442477,
442478,
},
["Fila para Ataque a Zan'vess"] = {
442479,
442480,
},
["KC: Helped Large [DNT]"] = {
442481,
},
["Fios de Proteção"] = {
442489,
},
["Arrombando"] = {
442490,
},
["Lâmina Incisiva"] = {
442492,
},
["[DNT]Trash RP Fear"] = {
442496,
},
["Confronto Acalorado"] = {
442497,
},
["Cruel [DNT]"] = {
442499,
442500,
},
["Estouro Férreo Tecido"] = {
442501,
442510,
},
["Voracidade da Lâmina de Guerra"] = {
442502,
442503,
442507,
463765,
},
["Limpando terranos musguentos"] = {
442513,
},
["Asperidade"] = {
442517,
453038,
},
["[DNT]Control Hulk"] = {
442520,
},
["Happy Hour"] = {
442525,
442542,
442545,
},
["Iluminação Luzente"] = {
442529,
},
["Chama Abrasadora"] = {
442533,
442534,
},
["Impacto de Sinistrama"] = {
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
["Sombras Corruptas"] = {
442553,
},
["Brilho Cintilante"] = {
442564,
},
["Quitina Lúgubre"] = {
442566,
},
["Couro Carregado pela Tempestade"] = {
442567,
},
["Convo Launcher - Midpoint [DNT]"] = {
442568,
},
["Carapaça sem Sol"] = {
442569,
},
["Maintain Summon - Batzvara [DNT]"] = {
442570,
442571,
},
["Pelego Trovejante"] = {
442572,
},
["[DNT] Time Boss Non Interactable"] = {
442576,
},
["Fingir de Morto (Sentado + Arma em Punho)"] = {
442588,
},
["Cera de Abelha"] = {
442589,
},
["Storm Energy [DNT]"] = {
442590,
442591,
},
["Descoser Sinistrama"] = {
442596,
},
["Selo Régio"] = {
442602,
},
["Teleport and sound Only [DNT]"] = {
442610,
},
["Indiferença"] = {
442611,
},
["Sem Misericórdia"] = {
442612,
442613,
444771,
472660,
},
["Atiçar Sentidos"] = {
442614,
},
["Feromônio de Revelação"] = {
442618,
},
["Marca do Aniquilador"] = {
442624,
442679,
},
["Qualificado em Afiação"] = {
442626,
1226060,
},
["Mestre em Afiação"] = {
442630,
1226061,
},
["Hemorragia Jorrante"] = {
442631,
442635,
442656,
442987,
445936,
454848,
464223,
},
["Ping do Atacante do Ringue de Batalha"] = {
442634,
467623,
1227591,
},
["Qualificado em Trincha"] = {
442637,
},
["Especialista em Trincha"] = {
442639,
},
["Mestre em Trincha"] = {
442640,
},
["Enxame Surpresa"] = {
442641,
442995,
},
["Que Isso?"] = {
442642,
442653,
},
["Isca de Peixe Arco-íris Especular"] = {
442644,
451523,
},
["Isca de Robalo Fluvial Calmo"] = {
442645,
451525,
},
["Isca de Lúcio Dornês"] = {
442646,
451526,
},
["Isca de Peixe-martelo de Arathor"] = {
442647,
451527,
},
["Isca de Papa-tu Estrondoso"] = {
442648,
451528,
},
["Infusão: Cristal"] = {
442649,
},
["Infusão: Esporos"] = {
442650,
},
["Infusão: Estrebuchante"] = {
442651,
},
["Isca Olfativa de Fera"] = {
442654,
442807,
},
["Isca de Fera Suprema"] = {
442655,
460482,
},
["Delve Key Pickup Credit"] = {
442658,
},
["Teia Restaurativa"] = {
442661,
442662,
},
["Fila para Derrubem a Muralha!"] = {
442667,
442668,
},
["Fila para Ancoradouro do Mar Revolto"] = {
442669,
},
["Fila para Ataque a Shaol'mara"] = {
442670,
},
["Fila para Ataque a Zeb'tula"] = {
442671,
},
["Fila para Para os Céus!"] = {
442672,
442673,
},
["Fila para A Queda de Shan Bu"] = {
442674,
442675,
},
["Fila para Tesouros do Rei Trovão"] = {
442676,
},
["Mole Target [DNT]"] = {
442677,
},
["Marker Guide [DNT]"] = {
442681,
},
["Infusão Cristalina"] = {
442682,
},
["Táticas Aldrachi"] = {
442683,
},
["Infusão Estrebuchante"] = {
442684,
},
["Esporoinfusão"] = {
442685,
},
["Emoção do Combate"] = {
442686,
442688,
442695,
1227062,
},
["Orientação de Xuen"] = {
442687,
},
["Alleria Timeline [DNT]"] = {
442692,
},
["Nascimento de Aranha Colossal"] = {
442696,
442697,
},
["AlleriaRemovedVoidBubble [ DNT]"] = {
442698,
443187,
},
["Larva Suculenta"] = {
442700,
},
["Espírito de Fogo Vingativo"] = {
442701,
443099,
443100,
443102,
},
["Alleria Caótica"] = {
442707,
},
["Sem Visitas!"] = {
442709,
},
["11.0 Z2 - Max Level - Ch 3 - Q11 - No Visitors Kick Back"] = {
442712,
},
["Q06 Cancel [DNT]"] = {
442713,
},
["Exército de Um Só"] = {
442714,
},
["Proteção da Lâmina"] = {
442715,
},
["Fila para Encontrando o Ingrediente Secreto"] = {
442716,
},
["Fila para Hora do Macarrão"] = {
442717,
},
["Fúria dos Aldrachi"] = {
442718,
444806,
},
["Restaurar Equilíbrio"] = {
442719,
},
["Nascimento de Verme Voraz"] = {
442721,
442722,
},
["Explosão da Fornalha"] = {
442725,
469815,
},
["Nascimento de Parasitas Sanguíneos"] = {
442727,
442732,
442733,
442734,
442737,
463634,
},
["Parasitas Sanguíneos"] = {
442728,
},
["[DNT] Cosmetic Dust Visual Attack No Target"] = {
442729,
},
["Espírito Incorruptível"] = {
442736,
442788,
},
["Cesta de Ovos Silvestres"] = {
442741,
},
["Lições do Templo"] = {
442743,
},
["Lanchinho do Poder!"] = {
442746,
442751,
},
["Indumentária: Conhecimento do Educador Cardeal"] = {
442753,
},
["Indumentária: Conhecimento do Educador Lilás"] = {
442754,
},
["Indumentária: Conhecimento do Educador Folhoso"] = {
442755,
},
["Indumentária: Conhecimento do Educador Cobalto"] = {
442756,
},
["Indumentária: Conhecimento do Educador Trevoso"] = {
442757,
},
["Indumentária: Traje Cotidiano Areia"] = {
442758,
},
["Indumentária: Traje Cotidiano Castanho"] = {
442759,
},
["Indumentária: Traje Cotidiano Terroso"] = {
442760,
},
["Indumentária: Traje Cotidiano Tijolo"] = {
442761,
},
["Indumentária: Traje Cotidiano Cáqui"] = {
442762,
},
["Indumentária: Elegância do Cliente Rubro"] = {
442763,
},
["Indumentária: Elegância do Cliente Régio"] = {
442764,
},
["Indumentária: Elegância do Cliente Verdejante"] = {
442765,
},
["Indumentária: Elegância do Cliente Celeste"] = {
442766,
},
["Indumentária: Elegância do Cliente Cortesão"] = {
442767,
},
["Indumentária: Berloques do Mascate Versátil"] = {
442768,
},
["Indumentária: Berloques do Mascate Arcano"] = {
442769,
},
["Indumentária: Berloques do Mascate Curioso"] = {
442770,
},
["Indumentária: Berloques do Mascate Peculiar"] = {
442771,
},
["Indumentária: Berloques do Mascate Oculto"] = {
442772,
},
["Indumentária: Uniforme do Labutador Cáqui"] = {
442773,
},
["Indumentária: Uniforme do Labutador Ocre"] = {
442774,
},
["Indumentária: Uniforme do Labutador Grená"] = {
442775,
},
["Indumentária: Uniforme do Labutador Bege"] = {
442776,
},
["Indumentária: Uniforme do Labutador Azul-marinho"] = {
442777,
},
["Indumentária: Talento do Artífice Formado"] = {
442778,
},
["Indumentária: Talento do Artífice Tecido"] = {
442779,
},
["Indumentária: Talento do Artífice Fundido"] = {
442780,
},
["Indumentária: Talento do Artífice Manchado"] = {
442781,
},
["Indumentária: Talento de Artífice Fuliginoso"] = {
442782,
},
["Indumentária: Orientação do Cartógrafo Açafrão"] = {
442783,
},
["Indumentária: Orientação do Cartógrafo Oceânico"] = {
442784,
},
["Indumentária: Orientação do Cartógrafo Carmesim"] = {
442785,
},
["Indumentária: Orientação do Cartógrafo Abismal"] = {
442786,
},
["Indumentária: Orientação do Cartógrafo Musguento"] = {
442787,
},
["11.0 Z2 - Ch 3 - Q11 - Boss - 2. Hold"] = {
442791,
},
["Emblema Terrano Estimado"] = {
442792,
443238,
},
["Transbordamento Sanguíneo"] = {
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
["Vítima Ferida"] = {
442806,
442808,
474339,
},
["Ataque: Arconte da Tempestade"] = {
442809,
},
["[DNT] War Golems Awaken [WGA]"] = {
442815,
},
["Plantar Semente de Khaz Algar Cristalina"] = {
442854,
},
["Plantar Semente de Khaz Algar Irradiada"] = {
442888,
},
["Plantar Semente de Khaz Algar Esporoinfusa"] = {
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
["Teleporte: Priorado da Chama Sagrada"] = {
442923,
},
["Teleporte: O Viveiro"] = {
442925,
},
["Teleporte: Abóboda de Pedra"] = {
442926,
},
["Teleporte: Cidade das Tramas"] = {
442927,
},
["Teleporte: Ara-Kara, a Cidade dos Ecos"] = {
442929,
},
["Teleporte: Fenda Chamanegra"] = {
442930,
},
["Teleporte: Alvorada"] = {
442931,
},
["Teleporte: Hidromelaria Cinzagris"] = {
442932,
},
["Definir Mapa da Pedra-chave: Priorado da Chama Sagrada"] = {
442933,
},
["Definir Mapa da Pedra-chave: O Viveiro"] = {
442934,
},
["Definir Mapa da Pedra-chave: Abóboda de Pedra"] = {
442935,
},
["Definir Mapa da Pedra-chave: Cidade das Tramas"] = {
442936,
},
["11.0 Z2 - Max Level - Climax - PERSONAL - War Golem Awaken"] = {
442937,
},
["Definir Mapa da Pedra-chave: Ara-Kara, a Cidade dos Ecos"] = {
442938,
},
["Definir Mapa da Pedra-chave: Fenda Chamanegra"] = {
442939,
},
["Definir Mapa da Pedra-chave: Alvorada"] = {
442940,
},
["Definir Mapa da Pedra-chave: Hidromelaria Cinzagris"] = {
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
["Tocha de Patrulha"] = {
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
["[DNT] Bronze Channeling"] = {
442979,
},
["Tutelagem da Fiandeira"] = {
442981,
},
["Falange do General"] = {
442982,
442999,
443026,
},
["Inteligência do Vizir"] = {
442983,
},
["[DNT] Test Sound Honey Bolt"] = {
442985,
442991,
442993,
},
["Húmus Mágico"] = {
442988,
443019,
1221179,
1223396,
},
["Húmus Imbuído"] = {
442989,
443023,
1221180,
1223395,
},
["Húmus Potencializado"] = {
442990,
443024,
1221181,
1223394,
},
["Enxame Incontido"] = {
442994,
443063,
443064,
},
["Recordar Memória"] = {
442997,
},
["Estouro de Sinistrama"] = {
442998,
450675,
},
["Seta de Teia Tóxica"] = {
443001,
456868,
},
["Faerin Combat Name Override [DNT]"] = {
443008,
},
["Faerin Override Force Reaction (DNT)"] = {
443009,
},
["Fio"] = {
443011,
},
["Companhia para a Eternidade"] = {
443013,
443025,
},
["Vagem Fúngica em Chamas"] = {
443018,
},
["Tornado Teceferro"] = {
443027,
443036,
},
["Conduíte Celestial"] = {
443028,
443038,
443039,
448380,
1248989,
1248992,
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
["Especialista em Sobrecarga"] = {
443047,
449025,
1223016,
1225600,
},
["Escafeder-se"] = {
443051,
},
["Batida Distorcente"] = {
443052,
},
["Batida do Predador"] = {
443054,
443057,
},
["[DNT] Invisible"] = {
443055,
1266671,
1290623,
1314304,
},
["Santuário de Jade"] = {
443059,
448508,
},
["Coleta do Cajado"] = {
443062,
},
["Peixes"] = {
443066,
},
["Ajudante de Pontapé"] = {
443067,
},
["Irrupção de Farpas"] = {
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
["Poço de Chamas"] = {
443069,
443075,
443080,
},
["Evocar Ajudantes"] = {
443077,
443078,
},
["Coragem do Tigre Branco"] = {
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
["Marisco"] = {
443097,
},
["[DNT] Ausgazur - Wax Gossip - START PING"] = {
443098,
},
["Puxar Ovo de Ouro"] = {
443101,
443103,
443307,
},
["[DNT] Set Thread Count to Expected"] = {
443104,
},
["[DNT] Brewery Cosmetic RP - Feed Bees"] = {
443108,
},
["Micélio Radiante-retorcido"] = {
443109,
},
["Investida de Carneiro"] = {
443114,
443185,
},
["Ram Charge"] = {
443115,
},
["Investida de Alce"] = {
443116,
443146,
},
["Moose Charge"] = {
443117,
},
["[DNT] Winter Veil Cracker - Push Loot"] = {
443121,
},
["Glutonaria Abissal"] = {
443124,
446067,
455162,
},
["Mandato da Rainha Louca"] = {
443128,
},
["Objeto da \"Derrota\""] = {
443129,
},
["Sem Chama-chave"] = {
443131,
},
["[DNT] See Bonus Objective"] = {
443132,
},
["Auto-arma"] = {
443133,
},
["Autofoguete"] = {
443134,
443135,
},
["[RP]Surgimento do Chefe"] = {
443136,
443257,
443261,
443262,
443266,
},
["Pulso Acobertante"] = {
443138,
443151,
443156,
443172,
},
["Evocar Ajudantes Pútridos do Inverno"] = {
443139,
443140,
443141,
},
["Evocar Yeti"] = {
443142,
},
["Evocar Bonequinho de Neve"] = {
443144,
443145,
},
["Evocar Greench Bebê"] = {
443148,
443149,
},
["[DNT] Remove Threat"] = {
443152,
},
["Desbloquear Ajudante Pútrido"] = {
443153,
},
["[DNT] Player Appearance Aura - Force Worgen Form"] = {
443155,
},
["Interact Dummy"] = {
443158,
1259454,
},
["[DNT] World State Script - Public Event - Skardyn Swarm Kill Increment"] = {
443160,
},
["Desbloquear Yeti Global"] = {
443161,
},
["Desbloquear Bonequinho de Neve"] = {
443164,
},
["Desbloquear Greench Bebê"] = {
443165,
},
["Dissipar Forma"] = {
443166,
},
["Soltar Fio"] = {
443167,
},
["Devoração Sombria"] = {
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
["Lâminas Dessacralizantes"] = {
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
["Feromônios Revelados"] = {
443190,
444905,
},
["Anub'zekt Insect RP [DNT]"] = {
443191,
},
["Chuva Carmesim"] = {
443203,
443305,
459953,
459955,
459956,
459969,
},
["Ajustando Equipamento"] = {
443219,
},
["Rastro de Corrupção"] = {
443222,
},
["Salve a Chama!"] = {
443231,
},
["Unguento Gelatinoso"] = {
443241,
443269,
443310,
},
["Elixir Turbulento"] = {
443242,
443268,
443271,
},
["Filtro Malodoroso"] = {
443243,
443270,
},
["Membrana Vulnerável"] = {
443245,
443258,
443298,
443304,
446003,
446016,
},
["Golpes Profanados"] = {
443246,
443247,
},
["Prepare and Port"] = {
443249,
443251,
},
["Preparar e Transportar"] = {
443250,
443252,
445903,
454035,
454036,
454038,
454039,
454520,
},
["Voo da Garça Vermelha"] = {
443255,
443263,
443272,
443611,
443614,
457459,
},
["Dádiva Titânica"] = {
443264,
},
["[DND] Neutral Firework"] = {
443267,
},
["Aderência Perdida"] = {
443277,
443306,
452994,
},
["Evocar Espirro"] = {
443280,
443281,
},
["[DNT] Ping POI blob bunny"] = {
443283,
1224483,
},
["Flechas Sombrias"] = {
443284,
443285,
443286,
443288,
},
["Batida Umbrática"] = {
443292,
},
["Coração da Serpente de Jade"] = {
443294,
443421,
443424,
443506,
443616,
456368,
1238904,
},
["Sonambulatividade"] = {
443301,
457026,
},
["Skardyn Jump [DNT]"] = {
443313,
454664,
},
["Perigo para Escaladores"] = {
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
["Munições de Aeronau"] = {
443326,
},
["Jogar Munição"] = {
443327,
},
["[DNT] Cancel Sleep"] = {
443332,
},
["Teleport Outside (DNT)"] = {
443335,
},
["Pluma de Corventa Carregada"] = {
443337,
448892,
460469,
},
["[DNT]Trash RP Sleep"] = {
443339,
},
["Skardyn em Bando - Pouso da Investida com Salto"] = {
443341,
},
["Figurino de Elemental do Vento"] = {
443343,
},
["Umbrovulto"] = {
443346,
443352,
443362,
},
["Map Icon Debug"] = {
443349,
},
["Mordida"] = {
443353,
450590,
470719,
1214771,
1231067,
1232605,
1243931,
1267024,
1276359,
},
["Posicionar Coletor de Névoa"] = {
443370,
},
["[RP]Atordoamento de RP Lixoso"] = {
443372,
},
["Faerin Vertex Alpha 0 [DNT]"] = {
443373,
},
["Aprender Transmogrificação: Tabardo do Senhor da Pilhagem"] = {
443375,
},
["Aprender Transmogrificação: Tapa-olho do Senhor da Pilhagem"] = {
443376,
},
["[DNT]Trash RP Cocoon"] = {
443377,
},
["Signo de Concordância Algari"] = {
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
["Núcleo Skardyn Entrópico"] = {
443380,
449259,
449267,
},
["Caneco de Cinzagris"] = {
443381,
446648,
446866,
450493,
450502,
450610,
},
["Agulha Tecida pelo Destino"] = {
443384,
},
["Espirro Soturno"] = {
443386,
443390,
443391,
443396,
},
["Zumbizão de Mel Voraz"] = {
443387,
448903,
448904,
448909,
},
["Lócus de Poder"] = {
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
["Fermentalizador Sinergético"] = {
443393,
449376,
449381,
449490,
},
["Bile Séptica"] = {
443398,
443402,
443777,
},
["Penumbra"] = {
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
["Torre Negra RTC"] = {
443400,
443406,
471096,
},
["Estilhaço de Skarmorak"] = {
443407,
443409,
},
["Lança-engrenangue"] = {
443411,
449842,
},
["Sinfonia de Canta-sucata"] = {
443414,
450002,
},
["Acreção do Grão-mensageiro"] = {
443415,
450921,
450922,
451247,
462035,
},
["Reverberação Elemental"] = {
443418,
},
["Carregando Carretel de Teia"] = {
443419,
},
["Irmandade Ancestral"] = {
443423,
},
["Embalo do Andarilho Espiritual"] = {
443425,
},
["Amarras Sedosas"] = {
443430,
443431,
443432,
},
["Distorcer Pensamentos"] = {
443433,
443434,
443435,
},
["Ataques Energizantes"] = {
443439,
443440,
},
["Comunhão Terrana"] = {
443441,
},
["Comunicação de Rotina"] = {
443445,
},
["Chamado Final"] = {
443446,
},
["Supremacia da Voragem"] = {
443447,
},
["Capacidade Primordial"] = {
443448,
},
["Sabedoria Oculta"] = {
443449,
},
["Oferenda do Além"] = {
443451,
},
["Rapidez Ancestral"] = {
443454,
448861,
448866,
},
["Prece da Ira Expurgada"] = {
443455,
},
["Prece do Orgulho Expurgado"] = {
443456,
},
["Prece do Ódio Expurgado"] = {
443457,
},
["Realce do Cóptero"] = {
443466,
},
["[DNT] Oil well go dark"] = {
443470,
},
["teste de missão marcada"] = {
443474,
},
["[DNT] Korgran CDI change"] = {
443476,
},
["Fingir de Morto Permanente (Poça de Sangue + flechas)"] = {
443479,
},
["Suicídio Lento"] = {
443480,
443481,
},
["Prece da Violência Expurgada"] = {
443483,
},
["[DNT] Summon - South"] = {
443484,
},
["[DNT] Maintain Summons - South"] = {
443485,
},
["Ciclo da Morte"] = {
443488,
1290864,
},
["[DNT] Safety Teleport"] = {
443489,
},
["[DNT] Q01 - Accept Cover Spell"] = {
443490,
},
["Erupção Cristalina"] = {
443494,
},
["[DNT] Giant Robot Calls Sundraskeld"] = {
443496,
},
["Definir Mapa da Pedra-chave: Grim Batol"] = {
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
["Águas Enraivecidas"] = {
443508,
},
["Fluxoflama 7000"] = {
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
["Apito do Condutor de Vela"] = {
443525,
450416,
450429,
450458,
450459,
450460,
},
["Cera Brasikon Entalhada"] = {
443527,
},
["Buril do Rei da Vela"] = {
443529,
451808,
451856,
462044,
},
["Resquício da Escuridão"] = {
443530,
451602,
},
["Luz Encorajadora"] = {
443531,
},
["Devoção do Tomo da Luz"] = {
443533,
443535,
450674,
},
["Lascaluz Estilhaçante"] = {
443536,
},
["Pedra-pacto do Caos"] = {
443537,
450962,
},
["Cristal Potencializador of Anub'ikkaj"] = {
443538,
},
["Dobre de Mereldar"] = {
443539,
450551,
450561,
450641,
},
["Bolsa de Ninhada Ara-Kara"] = {
443541,
},
["[DNT] Summon - East"] = {
443542,
},
["[DNT] Maintain Summons - East"] = {
443543,
},
["Módulo de Agressão Refrator"] = {
443544,
451779,
},
["Glândula de Enxame Incessante"] = {
443545,
},
["[DNT] Summon - North"] = {
443547,
},
["[DNT] Maintain Summons - North"] = {
443548,
},
["Oração Opressora"] = {
443552,
451015,
},
["Repulsão de Investida de Alce"] = {
443553,
},
["Instrumentos Presas Gêmeas"] = {
443556,
450044,
450157,
450204,
},
["Coáglama Viscoso"] = {
443557,
},
["Membrana Coagulada"] = {
443558,
},
["Concoctório Cirral"] = {
443559,
452368,
452371,
},
["Carregando Seringa Suspeita"] = {
443561,
},
["Carregando Tesoura de Costura"] = {
443562,
},
["Soltar Ferrugitos"] = {
443563,
},
["Morte Dolorosa"] = {
443564,
},
["Rapidez de Chi-Ji"] = {
443566,
443569,
},
["Lanterna Pétrea"] = {
443570,
453265,
},
["Bússola Interior"] = {
443571,
},
["Postura da Garça"] = {
443572,
},
["Postura do Boi"] = {
443574,
455068,
455071,
},
["Postura do Tigre"] = {
443575,
},
["Postura da Serpente"] = {
443576,
},
["Destino Urdido"] = {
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
1244029,
1244057,
},
["Despejamento de Toxina"] = {
443583,
},
["Dor Fatídica"] = {
443585,
},
["Unidade Interior"] = {
443589,
443591,
443592,
},
["Atear Fogo"] = {
443594,
},
["Figurino de Elemental da Água"] = {
443597,
},
["Jogar Beberagem Paralisante"] = {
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
["Vômito Repugnante"] = {
443612,
444363,
459801,
463968,
},
["Dornogal Portal Cosmetic [DNT]"] = {
443618,
},
["Figurino de Bruto Militar"] = {
443619,
461974,
},
["Figurino de Civil de Dornogal"] = {
443624,
461975,
},
["Conhecimento de Yu'lon"] = {
443625,
},
["Impacto Curativo"] = {
443628,
},
["Impacto Protegido"] = {
443629,
},
["[DNT] Fog Collector Override Aura"] = {
443633,
},
["Cumprimentado Recentemente"] = {
443642,
},
["Artilharia Titânica"] = {
443644,
444899,
},
["Artilharia Titânica - Início"] = {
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
["Mensageira Encantadora"] = {
443660,
},
["Fervor Nerubiano"] = {
443661,
},
["Explosão de Penumbra Infestada"] = {
443667,
443718,
},
["Vitória Brilhante"] = {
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
["Ermo das Serpes - Aura do Cenário de Sseratus"] = {
443687,
},
["Vela Sagrada"] = {
443688,
},
["Vitória Tóxica"] = {
443689,
443711,
},
["Gibão de Couro do Espeleologista"] = {
443695,
},
["Pisantes de Couro do Espeleologista"] = {
443696,
},
["Luvetes de Treino do Espeleologista"] = {
443697,
},
["Chapéu de Treino do Espeleologista"] = {
443698,
},
["Calcilhas de Treino do Espeleologista"] = {
443699,
},
["Omoplatas de Treino do Espeleologista"] = {
443700,
},
["Faixa de Treino do Espeleologista"] = {
443701,
},
["Embraces de Couro do Espeleologista"] = {
443702,
},
["Cota de Quitina do Rastreador"] = {
443703,
},
["Galochas de Quitina do Rastreador"] = {
443704,
},
["Protetores de Mão Resistentes do Rastreador"] = {
443705,
},
["Almofre Resistente do Rastreador"] = {
443706,
},
["Elos Resistentes do Rastreador"] = {
443707,
},
["Guarda-ombros Resistentes do Rastreador"] = {
443708,
},
["Cinturão Resistente do Rastreador"] = {
443709,
},
["Manilhas de Quitina do Rastreador"] = {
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
["Filhote da Penumbra"] = {
443720,
443723,
443726,
443728,
443733,
464936,
},
["Rastreador de Fera do Nevoeiro"] = {
443721,
},
["Tesouro Secreto"] = {
443732,
},
["Brasa Unificante"] = {
443735,
447303,
},
["Centelha de Beledar"] = {
443736,
446224,
446234,
},
["Chama Ritual"] = {
443737,
1218411,
1218431,
},
["11.0 Carregar Caixote - Arathi"] = {
443738,
},
["Feitiçaria Farpada"] = {
443739,
},
["Proteção de Sseratus"] = {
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
["Surto Adrenal"] = {
443762,
446108,
455571,
},
["Farpa Arcana"] = {
443763,
},
["Abraço da Cinzabelha"] = {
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
["Figurino de Civil de Gundargaz"] = {
443769,
461972,
},
["Teceventos"] = {
443770,
443771,
443787,
},
["Fúria da Corventa"] = {
443773,
449440,
449441,
},
["Tempestade Farpada"] = {
443783,
1247908,
},
["Reunindo Bênção"] = {
443791,
},
["Inacabado"] = {
443792,
},
["Defeito no Console"] = {
443799,
443800,
443802,
},
["[DNT] Summon Niffen"] = {
443805,
},
["Fulminação da Memória"] = {
443810,
443811,
445955,
445957,
},
["Nutrição de Freya"] = {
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
["Abastecendo"] = {
443823,
456429,
456430,
},
["Comunhão Afótica"] = {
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
["Tempestades Flamejantes"] = {
443835,
},
["Anúncio"] = {
443836,
446273,
447157,
447239,
447252,
448069,
448072,
453196,
453279,
454706,
454965,
455828,
455862,
459195,
459757,
459918,
460094,
462505,
462506,
},
["Surto Desolado"] = {
443839,
443840,
443841,
},
["Reuse [DNT] - DJT"] = {
443843,
},
["Dispersão do Purificador de Ar"] = {
443844,
},
["Gleaming [DNT]"] = {
443845,
},
["Recém-nutrida"] = {
443857,
},
["Dragonblight - Purge Corpses - Scenario Aura [DNT]"] = {
443859,
},
["Ar Purificado"] = {
443860,
443862,
1217812,
},
["Carregando Grânulos de Fogo"] = {
443865,
},
["Jogar Combustível"] = {
443867,
},
["Criar Totem"] = {
443874,
443875,
1217842,
1217860,
},
["O que me acertou?!"] = {
443876,
},
["[DNT] Remove Giant Auras"] = {
443883,
443884,
443885,
},
["Scourge Package Visual"] = {
443887,
},
["Infusão Abissal"] = {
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
["Farpas Metálicas"] = {
443913,
},
["Conduíte Abissal"] = {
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
["Garrote Teceferro"] = {
443924,
443926,
},
["[DNT] Disable Player Auto Attack"] = {
443927,
},
["[DNT] Player Idle Anim Replacement"] = {
443928,
},
["Buscando Escaravelhos"] = {
443929,
443943,
450364,
450365,
},
["[DNT] Deviate Fish Scenario Marker"] = {
443932,
},
["Desvinculado"] = {
443938,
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
["Munhecas de Pena de Corvo"] = {
443949,
},
["Grifas de Golpeforte Turbulento"] = {
443950,
},
["Colete da Frente Fria Gasto"] = {
443951,
},
["Soul Burst [DNT]"] = {
443955,
},
["Fivela da Abelha Atarefada"] = {
443958,
},
["Voadores com Cerdas Reforçadas"] = {
443960,
},
["Cota de Pólen Fumegante"] = {
443961,
},
["Brigada Sagrada"] = {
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
["Guardiões"] = {
443968,
443974,
},
["Rastreador do Nevoeiro"] = {
443970,
},
["Toxina Gelassangue"] = {
443978,
443981,
445974,
},
["Mel até a Tampa"] = {
443983,
},
["Envelope Arcano"] = {
443985,
},
["Summon: Disc [DNT]"] = {
443987,
},
["Tessitura Diáfana"] = {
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
["Campeão Cavalgante"] = {
444005,
},
["Teleport to Hillside [DNT]"] = {
444006,
},
["Teleport to HIllside (2s Delay) [DNT]"] = {
444007,
},
["Sobre um Cavalo Mais Pálido"] = {
444008,
444932,
444936,
445163,
448936,
455044,
},
["Investida Mortal"] = {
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
["Administração de Soro Antiparalisante"] = {
444021,
451574,
},
["[DNT] 11.0 Z1 - WQ - Giant Robot Fight - Teleport to Start - South"] = {
444026,
},
["Cultivo de Nuvens"] = {
444027,
},
["[DNT] Cloud Farming Credit"] = {
444028,
},
["Chama Perversa"] = {
444031,
},
["[DNT] Aggro Puppets"] = {
444032,
},
["Fome de Cristalba"] = {
444033,
},
["Sede Voraz"] = {
444037,
},
["Poder de Mograine"] = {
444047,
444505,
},
["Conquista de Nazgrim"] = {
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
["Dar Adeus"] = {
444061,
444062,
},
["Despawn Shadeling [DNT]"] = {
444064,
},
["[DNT]Fireworks Celebration"] = {
444065,
},
["Contrato do Anjo do Caos"] = {
444067,
448621,
448643,
},
["Avambraços da Escuridão Profunda"] = {
444068,
},
["Fúria dos Cavaleiros"] = {
444069,
},
["Fecho do Surto Adrenal"] = {
444070,
},
["Galochas da Chama Unificante"] = {
444071,
},
["Guantes do Tocheiro Santificado"] = {
444073,
},
["Amparo dos Cavaleiros"] = {
444074,
},
["Pelego Reforçado com Carapaça"] = {
444075,
},
["Pelego Cristalfuso"] = {
444076,
},
["Pelego Estrebuchante"] = {
444077,
},
["Pelego Coberto de Esporos"] = {
444078,
},
["Pelego Infuso de Meridiano"] = {
444079,
},
["[DNT] King Mosh Scenario Marker"] = {
444080,
},
["Pacto do Apocalipse"] = {
444083,
444726,
453773,
},
["[DNT] 11.0 Z1 - WQ - Giant Robot Fight - Teleport to Start - East"] = {
444084,
},
["Elo de Armadura Quitinosa"] = {
444086,
},
["Invólucro de Arma Tocado pela Tempestade"] = {
444087,
},
["Dragonblight - Rescue Tadpoles - Scenario Aura [DNT]"] = {
444092,
},
["[DNT] 11.0 Z1 - WQ - Giant Robot Fight - Teleport to Start - North"] = {
444093,
},
["Granizo Cáustico"] = {
444094,
456762,
456841,
456853,
},
["Fúria Gélida de Matatroll"] = {
444097,
444834,
},
["Ameaça Górjura"] = {
444099,
},
["Dominação Fúngica"] = {
444100,
},
["Kit de Armadura Tempestuosa"] = {
444102,
},
["Kit de Armadura do Defensor"] = {
444103,
},
["Kit de Armadura de Camada Dupla"] = {
444104,
},
["Casquete do Boticário"] = {
444105,
},
["Chapéu do Alquimista Nerubiano"] = {
444106,
},
["Avental do Ferreiro de Aço"] = {
444107,
},
["Avental do Mestre Forjador Terrano"] = {
444108,
},
["Luvas de Sucateiro"] = {
444110,
},
["Manoplas do Mestre Sucateiro Carregadas"] = {
444111,
},
["Cesta do Jardineiro"] = {
444112,
},
["Mochila de Herborista Vinculado à Pedra"] = {
444113,
},
["Avental do Lapidador"] = {
444114,
},
["Mantel do Joalheiro Terrano"] = {
444115,
},
["Murça do Moldacouro"] = {
444116,
},
["Guarda-pó do Coureiro Arathi"] = {
444117,
},
["Mochila do Caça-pelego"] = {
444118,
},
["Mochila do Rastreador Abismal"] = {
444119,
},
["Chapéu do Caça-pelego"] = {
444120,
},
["Chapéu do Rastreador Abismal"] = {
444121,
},
["Tambores Trovejantes"] = {
444122,
444257,
},
["[DNT] Summon Guardian: Noli Marlen"] = {
444125,
444126,
},
["Espírito Incansável"] = {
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
["Lâmina de Distorção do Anjo do Caos"] = {
444135,
},
["[DNT] King Gordok Scenario Marker"] = {
444138,
},
["Tempos da Corrida: Deriva de Dornogal"] = {
444141,
},
["Tempos da Corrida: Vista da Vigia da Tempestade"] = {
444142,
},
["Tempos da Corrida: Travessia da Bacia"] = {
444143,
},
["Tempos da Corrida: À Moda Urtiga"] = {
444144,
},
["Detonação Descontrolada"] = {
444145,
444173,
444175,
},
["Tempos da Corrida: Trilha Cabeça-de-trovão"] = {
444146,
},
["Tempos da Corrida: Meandros de Minerália"] = {
444147,
},
["Tempos da Corrida: Urdidura da Usina"] = {
444148,
},
["Tempos da Corrida: Passeio do Fosso Ressonante"] = {
444149,
},
["Tempos da Corrida: Átrio Trinante"] = {
444150,
},
["Tempos da Corrida: Cruzeiro do Rio das Cataratas"] = {
444151,
},
["Tempos da Corrida: Testilha de Taelloch"] = {
444152,
},
["Tempestade Pestífera"] = {
444153,
444160,
444172,
444174,
444177,
444180,
},
["Tempos da Corrida: Desponte do Ponto da Oportunidade"] = {
444154,
},
["Tempos da Corrida: Desvio de Dunelle"] = {
444155,
},
["Tempos da Corrida: Travessia de Tenir"] = {
444156,
},
["Tempos da Corrida: Descenso do Reduto da Luz"] = {
444157,
},
["Tempos da Corrida: Passagem das Águas Paradas"] = {
444158,
},
["Tempos da Corrida: Meandros de Mereldar"] = {
444159,
},
["Tempos da Corrida: Ventura de Velão"] = {
444161,
},
["Tempos da Corrida: Trilha da Cidade das Tramas"] = {
444162,
},
["Tempos da Corrida: Afundo do Abismo Alucinante"] = {
444163,
},
["Tempos da Corrida: Frenesi da Fiandeira"] = {
444164,
},
["Implementos Cruéis de Ky'veza"] = {
444166,
},
["Tempos da Corrida: Razia de Rak-Ahat"] = {
444167,
},
["Tempos da Corrida: Fundo do Fosso"] = {
444168,
},
["Tempos da Corrida: Fulgor do Forte do Cerco"] = {
444169,
},
["Gerar Durapaça Voraz"] = {
444170,
444179,
},
["Chama Viajante"] = {
444176,
},
["Triturar Ervas de Khaz Algar"] = {
444181,
},
["Tratado Algari sobre Herborismo"] = {
444182,
},
["Tratado Algari sobre Mineração"] = {
444183,
},
["Tratado Algari sobre Ferraria"] = {
444184,
},
["Tratado Algari sobre Couraria"] = {
444185,
},
["Tratado Algari sobre Alfaiataria"] = {
444186,
},
["Tratado Algari sobre Alquimia"] = {
444187,
},
["Tratado Algari sobre Encantamento"] = {
444188,
},
["Tratado Algari sobre Joalheria"] = {
444189,
},
["Lenhaverde Codificada"] = {
444190,
},
["Cifra Irrestrita"] = {
444191,
},
["Signo de Negraluna: Ascensão"] = {
444192,
},
["Signo de Negraluna: Resplendor"] = {
444193,
},
["Signo de Negraluna: Simbiose"] = {
444194,
},
["Signo de Negraluna: Vivacidade"] = {
444195,
},
["Tocha do Inquisidor"] = {
444196,
},
["Tocha do Vagabundo"] = {
444197,
},
["Bengala Cautelosa do Vagabundo"] = {
444198,
},
["Bastão Vinculante do Vagabundo"] = {
444199,
},
["Bengala do Inquisidor"] = {
444200,
},
["Bastão do Inquisidor"] = {
444201,
},
["Runa Vantus: Palácio Nerub-ar"] = {
444203,
457609,
458642,
458667,
458668,
458674,
458694,
},
["Pena do Escriba Leve"] = {
444204,
},
["Pena do Eloquente"] = {
444205,
},
["Bastão de Mistura do Alquimista Apressado"] = {
444206,
},
["Bastão de Mistura do Alquimista Paciente"] = {
444207,
},
["Rolo de Macarrão Queimado"] = {
444208,
},
["Rolo de Macarrão Inscrito"] = {
444209,
},
["Missiva Algari da Aurora"] = {
444210,
},
["Missiva Algari da Febre Ardente"] = {
444211,
},
["Missiva Algari do Clarão de Fogo"] = {
444212,
},
["Missiva Algari do Harmonioso"] = {
444213,
},
["Missiva Algari do Inigualável"] = {
444214,
},
["Missiva Algari do Gumepresto"] = {
444215,
},
["Contrato: Assembleia do Fosso"] = {
444217,
454934,
454935,
454936,
},
["Contrato: Arathi de Pouso Santo"] = {
444218,
454937,
454938,
454939,
},
["Contrato: Os Fios Cortados"] = {
444219,
454940,
454941,
454942,
},
["Contrato: Conselho de Dornogal"] = {
444220,
454931,
454932,
454933,
},
["Tinta Sombria"] = {
444221,
},
["Tinta Banhada de Sol"] = {
444222,
},
["Tratado Algari sobre Engenharia"] = {
444223,
},
["Transcrever: Ascensão"] = {
444224,
},
["Transcrever: Vivacidade"] = {
444225,
},
["Transcrever: Simbiose"] = {
444226,
},
["Transcrever: Resplendor"] = {
444227,
},
["Missiva Algari da Engenhosidade"] = {
444229,
},
["Missiva Algari da Desenvoltura"] = {
444230,
},
["Missiva Algari da Multicriação"] = {
444231,
},
["Missiva Algari da Velocidade de Criação"] = {
444232,
},
["Missiva Algari da Finesse"] = {
444233,
},
["Missiva Algari da Percepção"] = {
444234,
},
["Missiva Algari da Destreza"] = {
444235,
},
["Tratado Algari sobre Esfolamento"] = {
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
["Orbes Farpados"] = {
444256,
},
["Quelícera do Beemote Repugnante"] = {
444258,
},
["[DNT] Spider Eyes Scenario Marker"] = {
444262,
},
["Veneno Digestivo"] = {
444264,
},
["Bússola da Família Barbabronze"] = {
444265,
444266,
444312,
},
["[DNT] Desk Jump"] = {
444267,
444268,
},
["Voz de Azeroth"] = {
444270,
},
["Coágulo Crescente"] = {
444271,
444282,
},
["Ping: First fog trace hit [DNT]"] = {
444272,
},
["Arma de Fogo de Luminar"] = {
444274,
444277,
},
["Seringa Pavorosa"] = {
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
["Teleporte do Robô"] = {
444283,
463322,
},
["Arquivando Memórias"] = {
444287,
},
["Dardo de Teia"] = {
444288,
},
["Autoridade do Senhor do Enxame"] = {
444292,
},
["PushActionset Spawn Kobold Scrounger [DNT]"] = {
444295,
},
["Offers Sargerite [DNT]"] = {
444299,
},
["Desmontar do Fio"] = {
444305,
},
["Ampola Gélida"] = {
444308,
},
["Ampola de Feromônio"] = {
444311,
},
["[DNT] Cancel Beckon Conversation + Despawn Clones + Send Event"] = {
444315,
},
["Desmotivado"] = {
444317,
},
["[DNT] Rummaging"] = {
444320,
},
["[DNT] Become Active"] = {
444321,
},
["Cinzas Vitais"] = {
444322,
444323,
},
["Coração da Tempestade"] = {
444324,
444325,
444326,
444411,
},
["Veneno Nerubiano"] = {
444330,
444331,
},
["[DNT] Cloud Farming Time"] = {
444334,
},
["[DNT] Check for Mount"] = {
444335,
},
["Medalhão do Competidor Algari"] = {
444336,
},
["Insígnia de Diligência do Competidor Algari"] = {
444337,
},
["Emblema do Competidor Algari"] = {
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
["Detonar Cristais Combustíveis"] = {
444348,
},
["Ativação ao Morrer"] = {
444350,
},
["Need Sparks of War [DNT]"] = {
444352,
1305834,
},
["Centelha da Guerra"] = {
444353,
1305835,
},
["(DNT) Zen Pilgrimage"] = {
444357,
},
["Luz do Profeta"] = {
444358,
444361,
},
["[DNT] Unkillable"] = {
444359,
},
["Força dos Krokuls"] = {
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
["[DNT] Cosmetic - Black Cloud, Desaturate, Vertex (HCR)"] = {
444375,
449814,
},
["Hematêmese"] = {
444376,
1269127,
},
["[DNT] Alleria Defend Dive"] = {
444384,
},
["Ira do Mensageiro"] = {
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
["Investida Feroz"] = {
444415,
444421,
444422,
1214529,
1214530,
},
["Open Lock, Trigger Rummaging [DNT]"] = {
444417,
},
["Cidadã Honrada"] = {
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
["Guinchado Histérico"] = {
444473,
},
["[DNT] Fog teleport"] = {
444475,
},
["Tombar"] = {
444477,
444478,
444484,
},
["Salva de Fogo Negro"] = {
444479,
},
["Instintos Controlados"] = {
444483,
444487,
444720,
454214,
463192,
},
["[DNT] Quilboar Scenario Marker"] = {
444485,
},
["Órgão Corrosivo do Celesterror"] = {
444488,
},
["Marcado pelo Ácido"] = {
444489,
},
["Hidrobolha"] = {
444490,
},
["Zangão Aspirador de Mel"] = {
444491,
444657,
444729,
444730,
444745,
444753,
},
["Glutonaria Espumante"] = {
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
["PNJ Entra no Grupo do Jogador"] = {
444493,
},
["Invocar Terrores"] = {
444497,
444712,
},
["Lince Arathi"] = {
444498,
444499,
},
["Ler Convite do Vizir"] = {
444500,
444501,
},
["Colapso do Conduíte"] = {
444502,
},
["Turbocarga de Forjaflama"] = {
444503,
},
["Ejeções de Conduítes"] = {
444504,
444506,
444507,
444510,
},
["Disseminação de Feromônios"] = {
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
["Carregar Tocha Arathi"] = {
444572,
444630,
},
["Atiçar a Chama"] = {
444609,
444610,
444611,
444612,
460838,
460871,
460872,
},
["Calor da Chama Eterna"] = {
444614,
},
["[DNT] Science Magic"] = {
444615,
},
["Luz Purificadora Potencializada"] = {
444617,
444618,
444619,
},
["Artilharia Titânica - Míssil"] = {
444620,
},
["Proteção da Salvação"] = {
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
["Seta de Plasma Titânico"] = {
444638,
},
["Trigger aggro {DNT}"] = {
444639,
},
["Flechas Infinitas"] = {
444640,
444641,
444645,
444648,
444684,
},
["[DNT] Flame Emergence"] = {
444642,
},
["Erva-dos-linces"] = {
444650,
},
["Dá Patinha"] = {
444659,
444841,
},
["Discard Junk [DNT]"] = {
444660,
},
["Estilhaços Cambiantes"] = {
444675,
},
["Pelego de Pedra"] = {
444683,
1214697,
},
["Velocidade Arrebatadora"] = {
444685,
1217500,
},
["Salto Fraturante"] = {
444688,
444692,
444701,
},
["[DNT] Cave Escaped Credit"] = {
444689,
},
["Combinar Oferendas"] = {
444691,
},
["Ferida Selvagem"] = {
444697,
444702,
444704,
458067,
},
["[DNT] Summon Rare"] = {
444699,
},
["Invocar a Morte"] = {
444700,
},
["Evocar Orbe Titânico"] = {
444708,
444811,
},
["Choque de Orbe"] = {
444709,
444710,
444714,
},
["Carregando Mel de Fogo"] = {
444711,
},
["Movimento de Dorn"] = {
444718,
},
["Arrastando Dorn"] = {
444721,
444725,
},
["[DNT] Cave Escort ongoing"] = {
444723,
444724,
},
["Ira do Templário"] = {
444728,
},
["Objective Completed [DNT]"] = {
444742,
444744,
444748,
444750,
},
["Perda do Amor"] = {
444746,
},
["[PH] Summoning Eligibility"] = {
444749,
},
["Lançamento Escorregadio"] = {
444752,
444754,
},
["Cera Borbulhante"] = {
444755,
448000,
448001,
},
["Achô"] = {
444756,
},
["Conquista Apocalíptica"] = {
444763,
},
["Dominância do Matador"] = {
444767,
},
["Ímpeto da Morte"] = {
444770,
445630,
},
["Lâminas Sobrepujantes"] = {
444772,
},
["Sequência Brutal"] = {
444773,
455501,
458689,
},
["Ceifar a Tempestade"] = {
444775,
446005,
},
["Agilidade Cruel"] = {
444777,
},
["Ciclone de Abate"] = {
444778,
},
["Malícia do Exterminador"] = {
444779,
},
["Idle .5 sec - Explode [DNT]"] = {
444782,
1257686,
},
["Imagem Fantômica"] = {
444784,
},
["Perca Sangrenta"] = {
444785,
},
["Esturjão Cristalino"] = {
444786,
},
["Garoupa Bismuto"] = {
444787,
},
["Manjubinha Mordisqueira"] = {
444788,
},
["Miráster Sibilante"] = {
444789,
456158,
},
["Truta Barbadouro"] = {
444790,
},
["Peixe Arco-íris Especular"] = {
444791,
},
["Barrigudinho"] = {
444792,
},
["Lúcio Dornês"] = {
444793,
},
["Papa-tu Estrondoso"] = {
444794,
},
["Peixe-martelo de Arathor"] = {
444795,
456584,
456585,
},
["Pintado Real"] = {
444796,
},
["Cação do Cortiço Kaheti"] = {
444797,
},
["Cascudo Pálido"] = {
444798,
},
["Cação Sanguinolento"] = {
444799,
},
["Corvo do Mar Espinhoso"] = {
444800,
},
["Peixe-isca Régio"] = {
444801,
},
["Peixe-carniçal Amaldiçoado"] = {
444802,
},
["Celacanto despertado"] = {
444803,
},
["[DNT] Cancel All Convos + Update Phase + Zone Auras"] = {
444818,
},
["Arathi Carry Crate (DEPRECATED)"] = {
444819,
},
["Armadilha da Patrulheira Sombria"] = {
444820,
444824,
1228135,
},
["[DNT] Power Crystals Scenario Marker"] = {
444821,
},
["Terranos Também Torcem"] = {
444822,
},
["Memória Gravada"] = {
444823,
445897,
445898,
},
["Barreira Reativa"] = {
444827,
},
["Evocações da Rainha"] = {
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
["Evocar Vigilante Perdido"] = {
444830,
},
["Evocar Emissário Esquecido"] = {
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
["Pulmões Expandidos"] = {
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
["Ativando Console"] = {
444901,
473775,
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
["Colocar Isca"] = {
444903,
},
["Bênção da Chama"] = {
444912,
444914,
1290566,
},
["Redundant Update Zone Auras, Phase Shift, and Interactions"] = {
444913,
},
["Poder do Pilar"] = {
444924,
},
["Ação Evasiva"] = {
444926,
444929,
},
["Dragonblight - Jaraxxus - Scenario Aura [DNT]"] = {
444930,
},
["Disfarce de Inseto Impecável"] = {
444933,
},
["[DNT] Isle of Dorn - Sound Squisher - Zone Tone -12db"] = {
444934,
},
["Fincando Bandeira"] = {
444937,
},
["Tubos Especializados"] = {
444939,
},
["[DNT] Bug Disguise - Flappy"] = {
444942,
},
["[DNT] Bug Disguise - Sturdy"] = {
444948,
},
["Precipício da Loucura"] = {
444954,
444977,
444982,
444983,
1287686,
1290736,
},
["Golpe da Ventania"] = {
444957,
},
["Teia da Mestre Espiã"] = {
444958,
444959,
},
["Ira do Arquimago"] = {
444968,
},
["Proficiências Infalíveis"] = {
444974,
444976,
444981,
},
["Ataque Preventivo"] = {
444979,
444997,
},
["[DNT] Pheromone Cloud"] = {
444984,
444989,
444990,
},
["Quebra Venenosa"] = {
444985,
1278987,
1295940,
},
["Ensinamentos de Gelo Mágico"] = {
444986,
458411,
460568,
471742,
},
["[DNT] Web Rim Ring"] = {
444993,
},
["Priory Chest Spawn Ping [DNT]"] = {
444994,
},
["Totem de Irrupção"] = {
444995,
455593,
455630,
456356,
456359,
458600,
1221347,
1221348,
},
["Exoesqueleto Tóxico"] = {
444998,
445015,
},
["<DNT> In Aegwynn's Chamber"] = {
444999,
},
["Ser Pútrido"] = {
445001,
445005,
},
["Vitória Profundamente Sombria"] = {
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
["Batida Espectral"] = {
445016,
},
["Cassetete Lembrado"] = {
445018,
445057,
445058,
},
["Vitória Fúngica"] = {
445020,
445139,
445156,
},
["Detonação Nula"] = {
445021,
445915,
461478,
},
["[DND]Kill Credit"] = {
445022,
},
["Elementos Giratórios"] = {
445024,
453399,
453400,
453403,
453404,
},
["Repercussão Totêmica"] = {
445025,
458269,
458270,
},
["Totens Gigantes"] = {
445026,
458016,
},
["Revocação Veloz"] = {
445027,
457676,
457678,
457679,
457680,
},
["Maestria de Imbuição"] = {
445028,
},
["Núcleo de Amplificação"] = {
445029,
456369,
},
["Capacitor de Pulso"] = {
445032,
},
["Imbuições de Apoio"] = {
445033,
},
["Totens Vivazes"] = {
445034,
458101,
458221,
461242,
467306,
},
["Torrente Partida"] = {
445035,
},
["Coordenação Totêmica"] = {
445036,
},
["Lean Anim [DNT]"] = {
445044,
},
["Essência do Acólito"] = {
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
["Evocar Criança Misteriosa"] = {
445059,
445061,
},
["Removendo Sujeira"] = {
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
["Ermo das Serpes - Aura do Cenário de Thorim"] = {
445064,
},
["Ovo Mercurial de Ovi'nax"] = {
445066,
},
["Canalizar Tessitura de Teia"] = {
445067,
},
["Wax-coated [DNT]"] = {
445072,
},
["Forma da Chama"] = {
445074,
445075,
445134,
},
["Espetinho de Filé"] = {
445082,
},
["Ensopadinho"] = {
445083,
},
["Bife do Campo Sem Tempero"] = {
445084,
},
["Micoflorescência Assada"] = {
445085,
},
["Micoflorescência Grelhada"] = {
445086,
},
["Chili de Pouso Santo"] = {
445087,
},
["Kebab do Duto Central"] = {
445088,
},
["Filé de Ignição Instantânea"] = {
445089,
},
["Carne com Batata"] = {
445090,
},
["Costelas Pegajosas"] = {
445091,
},
["Almôndegas Agridoces"] = {
445092,
},
["Carne-seca Crepuscular Tenra"] = {
445093,
},
["Mordiscantes Picantes"] = {
445094,
},
["Palitinhos de Peixe Ardentes"] = {
445095,
},
["Filé Caramelizado com Gengibre"] = {
445096,
},
["Velho Lobo do Mar"] = {
445097,
},
["Bolinho de Barbatana"] = {
445098,
},
["Sopa Adocicada Picante"] = {
445099,
},
["Sushi Especial"] = {
445100,
457302,
},
["Peixe com Fritas"] = {
445101,
},
["Frutos do Mar Assados com Sal"] = {
445102,
},
["Lombos Marinados"] = {
445103,
},
["Assado de Mel Escaldante"] = {
445104,
},
["Risoto de Micoflorescência"] = {
445105,
},
["Pimentões da Caverna Recheados"] = {
445106,
},
["Delícia do Pescador"] = {
445107,
},
["Fartura de Beledar"] = {
445108,
},
["Despedida da Imperatriz"] = {
445109,
},
["Bandeja do Bufão"] = {
445110,
},
["Provisões de Viajante"] = {
445111,
},
["Banquete do Dia Divino"] = {
445112,
457283,
},
["Banquete do Baile de Máscaras da Meia-noite"] = {
445113,
457285,
},
["Sopa de Entulho"] = {
445115,
455960,
},
["Peixe com Batatas"] = {
445116,
457301,
},
["Micoflorescência em Pedaços"] = {
445117,
},
["Bife Porcionado"] = {
445118,
},
["Caldo de Carne Temperado"] = {
445119,
},
["Comida Substancial"] = {
445120,
1226167,
},
["Lança Incandescente"] = {
445122,
},
["Quebra Flamejante"] = {
445125,
},
["Filé Fresco"] = {
445127,
},
["Exoesqueleto Ígneo"] = {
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
["Carga de Demolição Arathi"] = {
445145,
445165,
446015,
},
["Spray de Feromônios"] = {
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
["Vitória à Luz de Vela"] = {
445169,
445179,
},
["[DNT] Kill Credit: Speak to Nebb"] = {
445172,
},
["Manifestar Horror"] = {
445174,
445197,
},
["[DNT] Bug Disguise Area Aura"] = {
445175,
},
["Excursão Astral"] = {
445176,
},
["Contenda Rastejante"] = {
445180,
454488,
454489,
},
["Aparecimento do Fogo"] = {
445186,
},
["Salva de Acende-pavio"] = {
445191,
445195,
},
["[DNT] Maintain Scrit Summon"] = {
445196,
},
["Arsenal Infinito de Sikran"] = {
445203,
447970,
},
["Aguilhoador Abrasador"] = {
445205,
445213,
},
["Carga de Fogo"] = {
445209,
445210,
445211,
445214,
},
["Concentrado!"] = {
445215,
},
["Ferroada Calcinante"] = {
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
["Aguilhão Estático"] = {
445236,
},
["Ofensiva Reverberante"] = {
445237,
445238,
445239,
445242,
445244,
445250,
},
["Cavando Carvão"] = {
445240,
},
["Barragem de Pinha Vil"] = {
445245,
445254,
445258,
},
["Montaria no Carneiro"] = {
445246,
},
["Disparágua X-tremo A.Z."] = {
445249,
},
["Mordida Rasgante"] = {
445251,
1270873,
1281713,
},
["Memória da Alma do Mundo"] = {
445256,
461913,
461941,
},
["Ídolo de Ponta de Flecha de Porcelana"] = {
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
["Caminho da Fundição Corrompida"] = {
445269,
},
["Lança de Luz de Faerin"] = {
445271,
},
["[DNT]Flag Pixy Defeated"] = {
445274,
},
["[DNT] Open Web Barrier"] = {
445277,
},
["Lança-chamas de Vela"] = {
445293,
},
["[DNT] Cancel All Conversations"] = {
445294,
464253,
},
["[DNT] Screen Smoke and Fire"] = {
445295,
},
["Avançar Cenário de Área Mestre"] = {
445296,
450753,
},
["Encerrar Cenário de Área Mestre"] = {
445298,
450751,
},
["Controlador de Cenário de Área Mestre"] = {
445299,
450755,
},
["[DNT] Marker Aura - Dustwallow Marsh"] = {
445300,
},
["Aura da Caixa Ignitora"] = {
445301,
},
["[DNT] Candle Credit"] = {
445302,
},
["Onda de Choque Atroz"] = {
445304,
445305,
},
["X-tremamente Disparaguado!"] = {
445306,
},
["Tenaz Retalhadora"] = {
445311,
},
["(DNT) Autopilot Return"] = {
445316,
},
["Fúria do Cavalgaventos"] = {
445317,
449095,
449096,
449097,
449099,
},
["Óleo da Graça de Beledar"] = {
445318,
451925,
451926,
451927,
451928,
451932,
451933,
},
["Encanto Espirituoso - Orc"] = {
445319,
1236477,
},
["Aceleração Radiante"] = {
445320,
},
["Força do Jurado"] = {
445321,
},
["Intelecto do Conselho"] = {
445322,
449436,
449437,
449438,
},
["Bastão Rúnico de Pedra Nula"] = {
445323,
462040,
},
["Varinha de Pau-de-lança Encantada"] = {
445324,
},
["Cântico do Sorvo Encouraçado"] = {
445325,
},
["Encanto Espirituoso - Troll"] = {
445326,
1236480,
},
["Adorno Ilusório: Cristal"] = {
445327,
463679,
},
["Finesse Algari"] = {
445328,
},
["Encanto Espirituoso - Vulpera"] = {
445329,
1236483,
},
["Cântico da Velocidade Encouraçada"] = {
445330,
},
["Autoridade do Ar"] = {
445331,
448830,
448831,
448832,
448833,
448834,
},
["Encanto Espirituoso - Goblin"] = {
445332,
1236468,
},
["Resplendor Cristalino"] = {
445333,
},
["Cântico da Evasão Encouraçada"] = {
445334,
},
["Marcha da Cavalaria"] = {
445335,
449433,
449434,
449435,
},
["Autoridade das Tempestades"] = {
445336,
449018,
449019,
449020,
449022,
449023,
449024,
},
["Adorno Ilusório: Sombra"] = {
445337,
463678,
},
["Óleo de Mana Algari"] = {
445338,
451869,
451873,
451874,
},
["Autoridade do Poder Radiante"] = {
445339,
448623,
448710,
448714,
448716,
448730,
448744,
},
["Versatilidade Luzente"] = {
445340,
},
["Autoridade das Profundezas"] = {
445341,
449218,
449221,
449222,
449223,
},
["Encanto Espirituoso - Kultireno"] = {
445342,
1236471,
},
["Encanto Espirituoso - Draenei Forjado a Luz"] = {
445343,
1236472,
},
["Sussurro da Evasão Sedosa"] = {
445344,
},
["Encanto Espirituoso - Troll Zandalari"] = {
445345,
1236485,
},
["Óleo de Toxinas Profundas"] = {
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
["Brasão da Emissária Rúnico Encantado"] = {
445347,
},
["Sussurro do Sorvo Sedoso"] = {
445348,
},
["Versatilidade Radiante"] = {
445349,
},
["Encanto Espirituoso - Morto-vivo"] = {
445350,
1236481,
},
["Tenacidade do Jurado"] = {
445351,
449116,
449117,
449118,
449120,
},
["Encanto Espirituoso - Humano"] = {
445352,
1236470,
},
["Agilidade do Cavalgaventos"] = {
445353,
},
["Brasão da Emissária Dourado Encantado"] = {
445354,
},
["Cetro de Magias Radiantes"] = {
445355,
},
["Encanto Espirituoso - Elfo Caótico"] = {
445356,
1236482,
},
["Encanto Espirituoso - Gnomecânico"] = {
445357,
1236474,
},
["Acerto Crítico Luzente"] = {
445358,
},
["Maestria Amaldiçoada"] = {
445359,
448331,
448332,
448333,
},
["Adorno Ilusório: Runas"] = {
445360,
463677,
},
["Bastão Rúnico de Bismuto"] = {
445361,
},
["Encanto Espirituoso - Gnomo"] = {
445362,
1236467,
},
["Encanto Espirituoso - Elfo Noturno"] = {
445363,
1236475,
},
["Destreza Algari"] = {
445364,
},
["Encanto Espirituoso - Pandaren"] = {
445365,
1236478,
},
["Encanto Espirituoso - Tauren"] = {
445366,
1236479,
},
["Encanto Espirituoso - Elfo Sangrento"] = {
445367,
1236461,
},
["Marcha do Batedor"] = {
445368,
},
["Atacar Ctar'nis"] = {
445369,
},
["Encanto Espirituoso - Orc Mag'har"] = {
445370,
1236473,
},
["Pó de Espelho"] = {
445371,
},
["Bastão Rúnico de Garraférrea"] = {
445372,
},
["Sussurro da Velocidade Sedosa"] = {
445373,
},
["Sussurro do Sorvo Encouraçado"] = {
445374,
},
["Maestria Radiante"] = {
445375,
},
["Sussurro da Velocidade Encouraçada"] = {
445376,
},
["Encanto Espirituoso - Tauren Altamontês"] = {
445377,
1236469,
},
["Engenhosidade Algari"] = {
445378,
},
["Astúcia do Conselho"] = {
445379,
449055,
449056,
449059,
449088,
},
["Percepção Algari"] = {
445380,
},
["Maestria Luzente"] = {
445381,
},
["Encanto Espirituoso - Terrano"] = {
445382,
1236594,
},
["Versatilidade Amaldiçoada"] = {
445383,
448326,
448327,
448328,
},
["Aceleração Luzente"] = {
445384,
455488,
},
["Talento Pétreo"] = {
445385,
449111,
449112,
449113,
449114,
},
["Cântico da Graça Alada"] = {
445386,
449735,
449736,
449737,
},
["Acerto Crítico Radiante"] = {
445387,
},
["Aceleração Amaldiçoada"] = {
445388,
448334,
448335,
448336,
},
["Cântico do Entocamento Rápido"] = {
445389,
449743,
449744,
449752,
},
["Encanto Espirituoso - Filho da Noite"] = {
445390,
1236476,
},
["Encanto Espirituoso - Draenei"] = {
445391,
1236465,
},
["Sussurro da Evasão Encouraçada"] = {
445392,
},
["Cântico das Presas Sorvedouras"] = {
445393,
449739,
449740,
449741,
},
["Acerto Crítico Amaldiçoado"] = {
445394,
448337,
448338,
448339,
},
["Concentrado da Concentração"] = {
445395,
},
["Marcha do Defensor"] = {
445396,
},
["Encanto Espirituoso - Worgen"] = {
445397,
1236484,
},
["Desenvoltura Algari"] = {
445398,
},
["Brasão da Emissária Desgastado Encantado"] = {
445399,
},
["Encanto Espirituoso - Anão Ferro Negro"] = {
445400,
1236463,
},
["Adorno Ilusório: Resplendor"] = {
445401,
463680,
},
["Encanto Espirituoso - Anão"] = {
445402,
1236466,
},
["Autoridade da Determinação Ígnea"] = {
445403,
449209,
449210,
449211,
449212,
449213,
},
["X-pecialista no Disparágua X-tremo!"] = {
445408,
},
["Urros Estridentes"] = {
445410,
445413,
},
["Caminho da Nau Capitânia Arathi"] = {
445414,
},
["Caminho da Ascensão Nerubiana"] = {
445416,
},
["Caminho da Cidade em Ruínas"] = {
445417,
},
["Caminho do Porto Sitiado"] = {
445418,
464256,
},
["Evocar Estridores"] = {
445421,
445425,
445524,
445583,
},
["Caos Voraz de Alleria"] = {
445423,
},
["Caminho da Fortaleza do Crepúsculo"] = {
445424,
},
["[DNT] Dread in the Den - Escape Aura"] = {
445427,
},
["Florescer Surekiano"] = {
445434,
},
["Caminho da Hidromelaria Flamejante"] = {
445440,
},
["Caminho das Velas de Proteção"] = {
445441,
},
["Caminho dos Cavalgaventos Tombados"] = {
445443,
},
["Caminho da Reverência da Luz"] = {
445444,
},
["Encantamento de Teste - MM"] = {
445445,
},
["Entocador Quitinoso"] = {
445450,
},
["[DNT] Berrund Summon Maintain"] = {
445469,
},
["Teia de Suspensão"] = {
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
["Barragem Surekiana"] = {
445475,
},
["[DNT] Stop Berrund"] = {
445476,
},
["Néctar Gris"] = {
445479,
456574,
},
["Pisa Fundo"] = {
445480,
456575,
462148,
},
["Shake de Avalanche"] = {
445482,
456413,
462176,
},
["Doce Grudento"] = {
445483,
456577,
},
["[DNT] Start Berrund"] = {
445485,
},
["Filhote Aracnoide"] = {
445486,
},
["Tramíneo Nerubiano"] = {
445487,
},
["Paterinha"] = {
445488,
},
["Saltalimo"] = {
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
["Ermo das Serpes - Aura do Cenário das Rãs"] = {
445512,
},
["[DNT] Despawn Summons"] = {
445515,
1263413,
},
["Barril de Demolição Arathi"] = {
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
["Cancelar Todos os Destaques"] = {
445546,
},
["Shake [DNT]"] = {
445547,
},
["Ajuste de Defesa"] = {
445549,
},
["Incubação Suspensa"] = {
445560,
},
["Delayed Shake [DNT]"] = {
445564,
},
["Coleira de Couro para Mascote"] = {
445569,
},
["Praga Irrevelada"] = {
445570,
},
["Martelo Ômega"] = {
445572,
445576,
},
["Enxame Frenético"] = {
445577,
},
["Golpe do Exterminador"] = {
445579,
},
["[DNT] Void Arrow Patch"] = {
445580,
},
["Descarte do Lixo"] = {
445586,
445590,
445596,
445604,
445612,
446290,
446302,
446323,
465612,
},
["[DNT] Carrying Keg"] = {
445587,
},
["[DNT] Play Scene ZKR"] = {
445588,
},
["Forja-encantos Aberrante"] = {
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
["Desvencilhamento!"] = {
445601,
445602,
453357,
453358,
},
["Atualizar Aparência do Manto"] = {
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
["Fios Glutônicos"] = {
445621,
445623,
},
["Precisão Titânica"] = {
445625,
},
["[DNT] Despawn Nebb Guardian"] = {
445626,
},
["[DNT] Cleanup Auras"] = {
445627,
},
["Modificadores de Curador"] = {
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
["Estalo da Garra"] = {
445704,
445705,
445745,
445746,
},
["<DNT> Area Trigger"] = {
445709,
445712,
445713,
463669,
},
["Martelo de Magma"] = {
445718,
},
["Eco Radiante"] = {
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
["5x Chaves do Acorde Radiante"] = {
445726,
},
["Desafio do Acorde Radiante"] = {
445727,
},
["[DNT] Spider Guardian Summon"] = {
445733,
},
["[DNT] Spider Guardian Summon Maintain"] = {
445734,
},
["Cuspe Gasoso"] = {
445764,
},
["Aura do Espreitador"] = {
445767,
},
["Surto de Bolhas"] = {
445771,
445772,
445776,
470590,
},
["Frenesi Espancador"] = {
445774,
445805,
},
["Beijo Arriscado"] = {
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
["Essência Estilhaçada"] = {
445798,
462700,
462704,
464756,
1235733,
},
["Essência Estilhaçada - Desenvoltura"] = {
445802,
1239983,
},
["Galinha de Arathi"] = {
445803,
},
["Ataque com Presas"] = {
445804,
445807,
445808,
445810,
445829,
451792,
451793,
},
["Golpes de Vômito"] = {
445806,
},
["Evocar Punhoforte do Entalha-mundos"] = {
445814,
},
["Galinha dos Prados"] = {
445815,
},
["Tibério"] = {
445823,
},
["Feijão"] = {
445824,
},
["Impacto da Nuvem de Poeira (Gigante)"] = {
445825,
},
["Baunilha"] = {
445826,
},
["Ermo das Serpes - Ponto de Lançamento de Expressão"] = {
445827,
},
["Argos"] = {
445828,
},
["[DNT] Send Event + Despawn"] = {
445831,
469287,
},
["Acumulação Alquímica"] = {
445833,
445844,
},
["Ilusão Afogada"] = {
445834,
445840,
445854,
},
["Consequência Alquímica"] = {
445835,
},
["Evocar Costaforte do Entalha-mundos"] = {
445842,
},
["Evocar Sábio do Entalha-mundos"] = {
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
["Ilusões Afogadas"] = {
445851,
445860,
},
["Essência Estilhaçada - Engenhosidade"] = {
445852,
1239986,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
