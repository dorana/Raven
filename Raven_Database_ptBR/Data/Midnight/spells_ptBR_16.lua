local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "ptBR" then return end

local spells = {
["Congelamento Cerebral!"] = {
382730,
},
["Energia do Fruto do Dragão"] = {
382733,
392721,
},
["Guarda Aérea"] = {
382734,
},
["Acompanhado por Zorig"] = {
382736,
},
["Reflexos Defensivos"] = {
382741,
},
["Ataque-surpresa"] = {
382742,
385907,
430035,
},
["[DNT] Start Conversation 2"] = {
382743,
},
["[DNT] Chance to Start Conversation 2"] = {
382744,
},
["DNT Sanity Check Voracious Hunger"] = {
382745,
},
["Adaga de Bloqueio Aprimorada"] = {
382746,
},
["Açoite Gosmento"] = {
382749,
},
["Vício em Mana"] = {
382750,
},
["[DNT] Anti-Air in Range"] = {
382751,
401267,
},
["Baralho de Negraluna: Recarga Geral"] = {
382752,
},
["Na Mira"] = {
382753,
},
["Temporal Attunement [DNT]"] = {
382754,
382770,
},
["Evocar Zorig"] = {
382757,
},
["Conversation Aura: Talk Only [DNT]"] = {
382759,
},
["Conversation Amongst Everyone!"] = {
382760,
},
["Lançamento da Rede"] = {
382762,
},
["Matar e Falar!"] = {
382769,
},
["Amor Além da Morte!"] = {
382771,
},
["[DNT] Door Beam - 1 - Area Trigger"] = {
382772,
},
["[DNT] Door Beam - 2 - UI Override Button"] = {
382773,
},
["[DNT] Anti-Air Marker"] = {
382774,
},
["Create Fabric Scrap Conversation 1 [DNT]"] = {
382775,
},
["Bruma Protetora"] = {
382777,
412972,
},
["Casca Ardente"] = {
382778,
383060,
},
["Create Conversation [DNT]"] = {
382779,
383968,
409806,
410062,
410064,
410187,
467309,
467310,
1270647,
1306926,
},
["[DNT] Cancel Zorig Summons"] = {
382781,
},
["Transform: Visage -> Dragon (Red) [DNT]"] = {
382784,
382785,
},
["Garras da Decomposição"] = {
382787,
},
["Controle Desperto"] = {
382788,
},
["Matar com Amor!"] = {
382789,
},
["Canalização Arcana de Conservador Arcano"] = {
382793,
},
["Tripulação Incansável"] = {
382794,
394801,
},
["Scene: Dragons Arrival [DNT]"] = {
382797,
},
["Contágio Definhante"] = {
382798,
382802,
382808,
383087,
},
["Proteção Cumulativa"] = {
382800,
},
["Signal Flare (Red Dragon) [DNT]"] = {
382804,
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
["Ninhada de Tremeteia"] = {
382811,
},
["Wrathion & Ebyssian 01"] = {
382815,
},
["Wrathion & Ebyssian 02"] = {
382816,
},
["Açoite do Vento"] = {
382817,
},
["Summon Lillistrazsa [DNT]"] = {
382818,
382819,
},
["Velocidade Temporal"] = {
382824,
382826,
384360,
},
["Conduíte do Baluarte de Tyr"] = {
382825,
},
["Escolta do Pato Feliz"] = {
382828,
},
["Expunção Arcana"] = {
382829,
},
["Summon Lunker (BIGGER Lava)"] = {
382831,
},
["Cosmetic - Breath Bubbles (Bigger)"] = {
382834,
},
["Ás de Fogo"] = {
382835,
},
["Brutalizar"] = {
382836,
429277,
1300243,
1300244,
},
["Dois de Fogo"] = {
382837,
},
["Três de Fogo"] = {
382838,
},
["Quatro de Fogo"] = {
382839,
},
["Cinco de Fogo"] = {
382840,
},
["Seis de Fogo"] = {
382841,
},
["Sete de Fogo"] = {
382842,
},
["Oito de Fogo"] = {
382843,
},
["Ás de Gelo"] = {
382844,
},
["Dois de Gelo"] = {
382845,
},
["Três de Gelo"] = {
382846,
},
["Quatro de Gelo"] = {
382847,
},
["Cinco de Gelo"] = {
382848,
},
["Seis de Gelo"] = {
382849,
},
["Sete de Gelo"] = {
382850,
},
["Oito de Gelo"] = {
382851,
},
["Ás de Terra"] = {
382852,
},
["Dois de Terra"] = {
382853,
},
["Três de Terra"] = {
382854,
},
["Quatro de Terra"] = {
382855,
},
["Cinco de Terra"] = {
382856,
},
["Seis de Terra"] = {
382857,
},
["Sete de Terra"] = {
382858,
},
["Oito de Terra"] = {
382859,
},
["Ás de Ar"] = {
382860,
},
["Dois de Ar"] = {
382861,
},
["Três de Ar"] = {
382862,
},
["Quatro de Ar"] = {
382863,
},
["Cinco de Ar"] = {
382864,
},
["Seis de Ar"] = {
382865,
},
["Sete de Ar"] = {
382866,
},
["Oito de Ar"] = {
382867,
},
["Cannon Sphere (DNT)"] = {
382869,
},
["Canhão Arcano"] = {
382871,
},
["Unlock Chest Object [DNT]"] = {
382873,
398607,
405385,
},
["[DNT] Generic Pick a Spell by Random Luck"] = {
382874,
},
["Set Health 5%, Stop Regen - Self [DNT]"] = {
382875,
},
["Fatia de Bolo"] = {
382882,
},
["Decomposição Drenante"] = {
382883,
382887,
},
["Deleite!"] = {
382885,
},
["Decomposição Drenada"] = {
382891,
},
["Transform: Dragon -> Visage (Red) [DNT]"] = {
382892,
382893,
},
["Especialização em Arma de Uma Mão"] = {
382895,
},
["Especialização em Arma de Duas Mãos"] = {
382896,
},
["Transform: Visage -> Dragon (Blue) [DNT]"] = {
382898,
382901,
},
["Steria Knock Down [DNT]"] = {
382899,
},
["Especialização em Duas Armas"] = {
382900,
},
["[DNT] Start Conversation 3"] = {
382902,
},
["[DNT] Chance to Start Conversation 3"] = {
382903,
},
["Transform: Visage -> Dragon (Black) [DNT]"] = {
382905,
382917,
},
["Water Elemental Visual [DNT]"] = {
382906,
},
["[DNT] Kill Credit - Sundered Flame Clue Found"] = {
382907,
},
["Estrutura de Construção"] = {
382911,
},
["Caixa de Baralho de Escama de Bronze"] = {
382913,
},
["Defense Cleanup (DNT)"] = {
382914,
},
["Q70041 Abandoned (DNT)"] = {
382915,
},
["Transform: Visage -> Dragon (Green) [DNT]"] = {
382918,
382919,
},
["Transform: Visage -> Dragon (Bronze) [DNT]"] = {
382920,
382921,
},
["Aura de Restrição"] = {
382922,
385758,
},
["Transform: Visage -> Dragon (Generic) [DNT]"] = {
382923,
382924,
},
["Transform: Dragon -> Visage (Blue) [DNT]"] = {
382926,
382927,
},
["Transform: Dragon -> Visage (Black) [DNT]"] = {
382928,
382929,
406061,
406062,
},
["Transform: Dragon -> Visage (Green) [DNT]"] = {
382930,
382931,
},
["Transform: Dragon -> Visage (Bronze) [DNT]"] = {
382933,
382934,
},
["Set Health 50%, Stop Regen - Self [DNT]"] = {
382935,
},
["Transform: Dragon -> Visage (Generic) [DNT]"] = {
382936,
382937,
},
["Ensinamentos Adaptáveis"] = {
382938,
},
["Placa Reforçadas"] = {
382939,
},
["[DNT] Follow Me"] = {
382942,
},
["Experiência Habilidosa"] = {
382944,
383295,
389308,
},
["Tomar Sopa"] = {
382945,
388735,
412688,
412715,
424589,
1277452,
},
["Defesa do Ancestral"] = {
382947,
},
["Desafio Perfurante"] = {
382948,
},
["[DNT] Sound - Force Anim Fidget Test"] = {
382951,
},
["Kill Credit: Majordomo [DNT]"] = {
382952,
},
["Conversation Aura: Talk/Point [DNT]"] = {
382955,
},
["Baralho de Negraluna: Inferno"] = {
382957,
},
["Dragonflight Darkmoon Deck Shuffler (DNT)"] = {
382958,
},
["Fishing KID"] = {
382962,
},
["Test Spell - Trigger"] = {
382964,
},
["Prospecção: Kul Tiraz e Zandalar"] = {
382973,
},
["Prospecção: Legion"] = {
382975,
},
["Prospecção: Pandária"] = {
382977,
},
["Prospecção: Cataclysm"] = {
382978,
},
["Prospecção: Nortúndria"] = {
382979,
},
["Prospecção: Terralém"] = {
382980,
},
["Triturar Ervas: Ilhas do Dragão"] = {
382981,
},
["Triturar Ervas: Shadowlands"] = {
382982,
},
["Channel: Earth Pool + Throw Gems [DNT]"] = {
382983,
},
["Triturar Ervas: Kul Tiraz e Zandalar"] = {
382984,
},
["Triturar Ervas: Legion"] = {
382986,
},
["Triturar Ervas: Draenor"] = {
382987,
},
["Triturar Ervas: Pandária"] = {
382988,
},
["Triturar Ervas: Cataclysm"] = {
382989,
},
["Triturar Ervas: Nortúndria"] = {
382990,
},
["Triturar Ervas: Terralém"] = {
382991,
},
["Channel: Earth Pool + Throw Gems - Missile [DNT]"] = {
382992,
},
["Triturar Ervas: Classic"] = {
382994,
},
["Prospecção: Classic"] = {
382995,
},
["Exclusion Aura [dnt]"] = {
382999,
383000,
383001,
},
["Exclusion Aura Cancel [dnt]"] = {
383002,
383003,
383004,
},
["Cronoelo"] = {
383005,
},
["Kill Credit: Infirmary Firmed [DNT]"] = {
383006,
},
["Órbita Elemental"] = {
383010,
},
["Núcleo da Criação"] = {
383012,
},
["Antiveneno"] = {
383014,
383015,
403922,
},
["Totem do Ar Sereno"] = {
383019,
},
["Ar Sereno"] = {
383020,
395129,
},
["Channel: Bronze Beam to Target (From Base to Base) [DNT]"] = {
383021,
},
["Tombamento Temporal"] = {
383022,
},
["Spin! [DNT]"] = {
383023,
},
["time trouble [DNT]"] = {
383024,
},
["Marisco Espinhado Maçante"] = {
383026,
},
["Warning: Sendrax Despawned [DNT]"] = {
383028,
},
["Retroceder Dano"] = {
383033,
},
["Lethanak's Sword [DNT]"] = {
383035,
},
["Ping: Convo 2 [DNT]"] = {
383036,
},
["Ping: Convo 3 [DNT]"] = {
383037,
},
["Strange Whispers [DNT]"] = {
383038,
383042,
},
["Sussurros Estranhos"] = {
383039,
},
["Whispers [DNT]"] = {
383040,
383041,
394996,
394997,
394998,
394999,
},
["Pacote Impulsionador de Negraluna"] = {
383058,
},
["Preparar Farnel de Iguarias Dracônicas Crescente"] = {
383063,
},
["Janela de Construção: Farnel de Iguarias Dracônicas Crescente"] = {
383064,
},
["Soneca com Patinho"] = {
383065,
},
["Aura: Jeb's Climbing Gear [DNT]"] = {
383066,
},
["Irmão Furioso"] = {
383067,
},
["Solidariedade entre Irmãos"] = {
383068,
},
["Play RTC: Alexstrasza Meet [DNT]"] = {
383074,
},
["Conceder Habilidades da Linha"] = {
383077,
},
["[DND] Summon Area Trigger Bunny 01"] = {
383080,
},
["Panela de Cozinha Maruuk"] = {
383081,
},
["Treinamento Bárbaro"] = {
383082,
},
["Quebrar Prisão"] = {
383083,
},
["Surto Hídrico"] = {
383084,
},
["[DND] Quest Complete"] = {
383085,
},
["Isca de Mariposa do Mar Aileron"] = {
383090,
383093,
},
["[DND] Summon Mover"] = {
383091,
},
["Guarida Arcana"] = {
383092,
},
["Isca de Pexilha Dourada"] = {
383094,
383095,
},
["Golpe Lodoso"] = {
383097,
},
["RP Mundial Concluído"] = {
383099,
393794,
394086,
394089,
},
["[DNT] Decay Beam"] = {
383100,
387882,
1315973,
1315999,
},
["Algas Marinhas Estrangulantes"] = {
383102,
383105,
448162,
448166,
448167,
448173,
},
["[DNT] Decay Channeler"] = {
383109,
},
["Contribute Ingredients - Hoard of Draconic Delicacies (DNT)"] = {
383110,
383111,
383114,
383117,
383118,
383119,
383120,
383122,
383123,
383125,
383126,
383127,
},
["[DNT] RP Ping"] = {
383112,
383134,
383140,
433484,
},
["Ritual Drenante"] = {
383113,
},
["Golpes Concussivos"] = {
383115,
383116,
383124,
},
["[DNT] Honorary Dryad"] = {
383131,
},
["Velocidade de Voo"] = {
383137,
383437,
383438,
397214,
421983,
1264115,
},
["Farnel de Iguarias Dracônicas"] = {
383141,
},
["Channel: Hold Molten Ore in Tongs [DNT]"] = {
383142,
},
["Maldição da Debilitação"] = {
383143,
},
["[DNT] Kill Credit Jimothy"] = {
383144,
},
["[DNT] Kill Credit Jimothy Main"] = {
383145,
},
["Farnel de Iguarias Dracônicas Completo"] = {
383146,
},
["Infusão da Decomposição"] = {
383147,
383156,
383161,
},
["Centelha Divina"] = {
383153,
},
["Golpes a Esmo Aprimorados"] = {
383155,
},
["[DNT] Despawn Clones - 2"] = {
383157,
},
["Prisão de Teia"] = {
383158,
383752,
},
["Tsunami Estrondoso"] = {
383159,
383204,
383218,
387357,
387598,
387599,
387634,
388712,
427888,
427893,
},
["Amplificador Arcânico Lazúli"] = {
383166,
},
["[DND] Area Trigger Triggered Spell"] = {
383167,
},
["Amplificação Lazúli"] = {
383168,
},
["Ferradura da Sorte"] = {
383169,
},
["Attack1H>Death [DNT]"] = {
383170,
383176,
},
["Salute>SitGround Cycle [DNT]"] = {
383175,
},
["Shout>CustomSpell01 [DNT]"] = {
383179,
},
["ReadyUnarmed>ReadyUnarmed [DNT]"] = {
383180,
},
["Bow>Sleep Cycle [DNT]"] = {
383181,
},
["Escavação para a Liberdade"] = {
383183,
},
["Conversation Aura: Centaur with Dog [DNT]"] = {
383184,
},
["Iluminação Mística"] = {
383186,
383189,
383190,
384258,
384293,
387721,
387722,
387725,
387727,
},
["Yeti Sitting [DNT]"] = {
383187,
},
["Concha Particular"] = {
383188,
},
["Solas Carregadas"] = {
383201,
},
["Conversation Aura: Talk/Exclamation [DNT]"] = {
383207,
},
["Dummy Aura - For Sound - Apply Aura [DNT]"] = {
383209,
1222416,
},
["Channel: Read Floating Book (Dragon) (RedFX) [DNT]"] = {
383210,
},
["Dummy Aura - For Sound - Cancel Aura [DNT]"] = {
383211,
},
["Lamentavelmente Bem Alimentado"] = {
383212,
},
["\"Refeição\""] = {
383213,
},
["Khadgar Beam (DNT)"] = {
383214,
},
["Channel: Hold Planter [DNT]"] = {
383215,
},
["Golpes Eufóricos"] = {
383219,
383226,
391960,
391962,
},
["Churnbelly Tea Vomit Effect (DNT)"] = {
383220,
383221,
},
["Justiça Célere"] = {
383228,
},
["Explosão da Lesma"] = {
383229,
},
["[DND] Mover Periodic and Visual"] = {
383230,
},
["[DNT] AIcast Throw Rock"] = {
383234,
383239,
383246,
},
["Saraivada de Saliva"] = {
383236,
383238,
383240,
395860,
395861,
395862,
},
["Ferida Incandescente"] = {
383237,
},
["See Time Capsule [DNT]"] = {
383244,
},
["Canalizando Energia Temporal"] = {
383245,
},
["Conversation Aura: Talk/Roar/Laugh [DNT]"] = {
383247,
},
["[DNT] Summon Bronze Crystal Chunks - 4a"] = {
383248,
},
["Roar>Laugh [DNT]"] = {
383250,
},
["[DNT] Summon Bronze Crystal Chunks - 2a"] = {
383251,
},
["[DNT] Summon Bronze Crystal Chunks - 1"] = {
383252,
},
["[DNT] Weapon Rack Selector"] = {
383253,
},
["[DNT] In Gauntlet"] = {
383255,
},
["Muito bem equipado, obrigado"] = {
383257,
},
["[DNT] Summon Bronze Crystal Chunks - 2b"] = {
383258,
},
["Cruzado Veloz"] = {
383259,
},
["[DNT] Summon Bronze Crystal Chunks - 2c"] = {
383260,
},
["Lâmina da Condenação"] = {
383263,
},
["Evocar Bakar"] = {
383265,
383266,
396382,
396385,
},
["Dragon Riding: AdvFlyRoll [DNT]"] = {
383267,
},
["Bote Morsano"] = {
383268,
383279,
},
["[DNT] Gauntlet Controller Aura"] = {
383273,
},
["Evocar Ohuna"] = {
383277,
383278,
388720,
388763,
395193,
395198,
},
["Oportunidade Oculta"] = {
383281,
},
["Dragão de Montaria"] = {
383284,
},
["Evocar Dragão Vermelho"] = {
383285,
},
["Sanguificação"] = {
383287,
385703,
385704,
1265406,
},
["[DNT] Summon Sled"] = {
383288,
383289,
392313,
404692,
404702,
466136,
},
["Meneios Talhantes"] = {
383293,
},
["Evocar Trenó, Reiniciar"] = {
383294,
},
["Pensamento Crítico"] = {
383297,
389306,
392776,
},
["Marca Derretida"] = {
383298,
383301,
421597,
421606,
421608,
},
["Rastro de Jangada"] = {
383299,
},
["Arma da Voragem Aprimorada"] = {
383303,
},
["Create Time Capsule [DNT]"] = {
383306,
},
["Armamentos Reforçados"] = {
383308,
},
["Baú de Obsidiana"] = {
383309,
},
["[DNT] Kid Ride Sled (with you)"] = {
383318,
},
["Dragoneiro Fidalgo"] = {
383319,
},
["Evocar Criança"] = {
383320,
},
["[DND] Summon Visual"] = {
383321,
},
["Caixa de Baralho de Negraluna: Inferno"] = {
383325,
},
["Dragoneiro Temerário"] = {
383326,
},
["Em Transporte"] = {
383330,
},
["Caixa de Baralho de Escama de Brasa"] = {
383333,
},
["Graça Interior"] = {
383334,
383335,
},
["Caixa de Baralho de Escama Lazúli"] = {
383336,
},
["Caixa de Baralho de Escama de Jato"] = {
383337,
},
["Bravura Vitoriosa"] = {
383338,
},
["Caixa de Baralho de Escama de Sábio"] = {
383339,
},
["Healing Rain Visual"] = {
383343,
383345,
},
["Dragoneiro Espadachim"] = {
383348,
},
["Dragon Riding: AdvFlyDown (+AdvFlyDownEnd) [DNT]"] = {
383349,
},
["Energia Incansável"] = {
383352,
},
["[DNT] Kill Credit - Wounded Soldier Healed"] = {
383355,
},
["[DNT] Giant Despawn"] = {
383357,
},
["Cargas de Pilotagem Aérea"] = {
383359,
},
["Fúria de Liadrin"] = {
383361,
383362,
},
["Evocar Dragonete Esmeralda"] = {
383364,
383370,
},
["Evocar Dragonete Lazúli"] = {
383365,
383372,
},
["Cancelar Ejeção"] = {
383368,
},
["Arremessar Bola de Neve!"] = {
383369,
},
["Controles do Girocóptero"] = {
383371,
386969,
},
["Time Portal [DNT]"] = {
383373,
383393,
383400,
383413,
},
["Goulash Qalashi"] = {
383374,
383376,
383403,
},
["Você do Mal"] = {
383377,
383398,
383408,
383589,
},
["Remove ALL Gear Auras [DNT]"] = {
383380,
},
["Costa Avivada"] = {
383382,
},
["Surto Putrescente"] = {
383385,
383387,
383390,
383392,
383399,
},
["Vasta Lazúli"] = {
383386,
455268,
},
["Deixa Queimar"] = {
383391,
383395,
},
["Impacto da Natureza"] = {
383397,
383401,
421982,
421985,
422078,
},
["[DNT] Centaur Hyped"] = {
383402,
},
["Celebration [DNT]"] = {
383411,
469971,
},
["Encolhe-encolhe de Pantanol"] = {
383416,
},
["Exposition - Area Trigger [DNT]"] = {
383417,
},
["Elemental de Gelo Primevo"] = {
383422,
},
["Dracthyr Wings Close [DNT]"] = {
383425,
},
["Fustigo Mágico"] = {
383426,
383428,
},
["Conexão com Colecionador de Cristais"] = {
383431,
},
["Chamas Selantes"] = {
383432,
383433,
383435,
},
["[DNT] Get Pulled"] = {
383434,
392328,
},
["R.A.D. Kill bunny"] = {
383436,
},
["Instrumentos Contundentes"] = {
383442,
},
["Vire a Maré"] = {
383444,
383448,
},
["Treinamento de Dragonete"] = {
383450,
383453,
383475,
383483,
},
["Arachnophobia Accessibility Test (DNT)"] = {
383463,
},
["Dragonriding: AdvFlyFlapBig [DNT]"] = {
383464,
},
["R.A.D.D.E.R. Kill bunny"] = {
383467,
},
["Fúria Revigorante"] = {
383468,
385174,
},
["Decreto Radiante"] = {
383469,
384052,
},
["Grilhões Estáticos"] = {
383477,
},
["Trufa Selvagem"] = {
383480,
383487,
392749,
},
["Esmagar o Mal"] = {
383488,
},
["[DNT] Ping Dragon"] = {
383494,
},
["[DNT] Dragon Crystal Reverse Missile - West"] = {
383495,
},
["Tempestade Potencializada"] = {
383496,
387191,
391713,
},
["Mal Esmagado"] = {
383497,
},
["Reaction Minigame (DNT)"] = {
383498,
383500,
383505,
383557,
398934,
},
["[DNT] Set Health 50%, Stop Regen - Self"] = {
383506,
},
["Botão 01"] = {
383507,
},
["Botão 02"] = {
383508,
},
["Botão 03"] = {
383509,
},
["Pacote de Cartas: Ilhas do Dragão"] = {
383512,
},
["[DNT] Time Pull Complete - West"] = {
383514,
},
["Tratado Dracônico sobre Herborismo"] = {
383515,
},
["Tratado Dracônico sobre Mineração"] = {
383516,
},
["Tratado Dracônico sobre Ferraria"] = {
383517,
},
["[DNT] Crystal Beam - West - 2 - UI Override Button"] = {
383518,
},
["Tratado Dracônico sobre Couraria"] = {
383519,
},
["Tratado Dracônico sobre Alfaiataria"] = {
383520,
},
["Tratado Dracônico sobre Alquimia"] = {
383522,
},
["Tratado Dracônico sobre Encantamento"] = {
383523,
},
["Tratado Dracônico sobre Joalheria"] = {
383524,
},
["Runa Gorjeante"] = {
383525,
385330,
385581,
385582,
385583,
396142,
396143,
396144,
396147,
396148,
},
["Runa Zumbidora"] = {
383527,
385325,
385326,
385327,
},
["Runa Uivante"] = {
383529,
385575,
385576,
385577,
},
["Casca Retorcida Rúnica"] = {
383530,
},
["Runa Gelada"] = {
383531,
},
["Signo da Escama Lazúli"] = {
383533,
},
["Signo da Escama de Sábio"] = {
383534,
},
["Signo da Escama de Brasa"] = {
383535,
},
["Signo da Escama Bronze"] = {
383536,
},
["Antler Strike Tree (DNT)"] = {
383537,
},
["Signo da Escama Azeviche"] = {
383538,
},
["Compêndio do Explorador de Núcleos"] = {
383539,
},
["Códice Crepitante das Ilhas"] = {
383540,
},
["Pilar Iluminador das Ilhas"] = {
383541,
},
["Pilar Cinético das Ilhas"] = {
383542,
},
["Báculo de Casca Retorcida do Feitor"] = {
383543,
},
["Báculo de Casca Retorcida do Pioneiro"] = {
383544,
},
["Báculo do Explorador Ruído"] = {
383545,
386570,
386572,
},
["Runa Vantus: Câmara dos Encarnados"] = {
383546,
384154,
384248,
384306,
},
["Pena Laçada do Escriba"] = {
383547,
},
["Pena Resplandecente do Escriba"] = {
383548,
},
["Bastão de Mistura Resistente do Alquimista"] = {
383549,
},
["Bastão de Mistura Brilhante do Alquimista"] = {
383550,
},
["Rolo de Macarrão Liso do Chef"] = {
383551,
},
["Rolo de Macarrão Esplêndido do Chef"] = {
383552,
},
["Dracthyr Wings Close R ONLY [DNT]"] = {
383553,
},
["Missiva Dracônica da Aurora"] = {
383554,
},
["Missiva Dracônica da Febre Ardente"] = {
383555,
},
["Missiva Dracônica do Clarão de Fogo"] = {
383556,
},
["Dracthyr Wings Close L ONLY [DNT]"] = {
383559,
},
["Missiva Dracônica do Harmonioso"] = {
383560,
},
["Missiva Dracônica do Inigualável"] = {
383561,
},
["Missiva Dracônica do Gumepresto"] = {
383562,
},
["Sorte Fulgurante"] = {
383563,
},
["Pergaminho de Ilusão: Míssil de Magma"] = {
383565,
},
["Pergaminho de Ilusão: Torrente Aquática"] = {
383567,
},
["[DNT] Push Loot"] = {
383568,
463299,
464882,
469280,
473302,
473498,
473499,
473501,
473717,
1242700,
},
["Pergaminho de Ilusão: Brisa Rodopiante"] = {
383569,
},
["Pergaminho de Ilusão: Estouro Arcano"] = {
383570,
},
["Pergaminho de Ilusão: Vento Congelante"] = {
383571,
},
["Pergaminho de Ilusão: Escudo de Feitiços"] = {
383572,
},
["Pergaminho de Ilusão: Orbe Sombrio"] = {
383573,
},
["Dracarisco do Penhasco: Cabeça Cônica"] = {
383574,
},
["Dracarisco do Penhasco: Cabelo Ruivo"] = {
383575,
},
["Dracarisco do Penhasco: Chifres Frontais Triplos"] = {
383576,
},
["Draco do Planalto: Cabelo Preto"] = {
383577,
},
["Draco do Planalto: Cabeça Espinhada"] = {
383578,
},
["Draco do Planalto: Pescoço Espinhado"] = {
383579,
},
["Protodraco Renovado: Padrão de Predador"] = {
383580,
},
["Protodraco Renovado: Chifres Bovinos"] = {
383581,
},
["Protodraco Renovado: Crista Espinhada"] = {
383582,
},
["Velocidraco Pairavento: Pele Preta"] = {
383583,
},
["Velocidraco Pairavento: Cabeça Espinhada"] = {
383584,
},
["Velocidraco Pairavento: Padrão de Ventania"] = {
383585,
},
["Protodraco Renovado: Armadura Prata e Azul"] = {
383586,
},
["Protodraco Renovado: Armadura Aço e Amarelo"] = {
383587,
},
["Contrato: Morsanos de Iskaara"] = {
383588,
},
["Contrato: Acordo de Valdrakken"] = {
383590,
},
["Contrato: Centauros Maruuk"] = {
383591,
},
["Contrato: Consórcio do Artífice"] = {
383592,
384317,
384320,
384321,
454928,
454929,
454930,
},
["Contrato: Expedição Escama de Dragão"] = {
383593,
384468,
384469,
384470,
},
["Fishing Pool - VFX [DNT]"] = {
383594,
},
["Depenado"] = {
383598,
},
["Tempestade Envolvente"] = {
383600,
383601,
},
["Calcinar Aprimorado"] = {
383604,
383608,
},
["Rajada Frenética"] = {
383605,
},
["Evocar Armadurado Ancião Esquivo"] = {
383607,
},
["[DNT]Titan Ward Orb Reactivation Impact"] = {
383609,
},
["ARRANCAR ESPINHA"] = {
383611,
383612,
},
["Evocar Urso Garrageada Esquivo"] = {
383615,
},
["Evocar Astutícora Anciã Esquiva"] = {
383617,
383987,
},
["[DNT] Override Security"] = {
383619,
},
["Evocar Litodente Ancião Esquivo"] = {
383620,
},
["Evocar Lagarto-da-tempestade Esquivo"] = {
383621,
},
["Evocar Salamantra Primordial Esquiva"] = {
383622,
},
["Shiverweb Queen Cosmetic [DNT]"] = {
383623,
},
["Evocar Magmamute Macho Esquivo"] = {
383624,
},
["Duck Alarm [DNT]"] = {
383625,
},
["Evocar Astutícora Esquiva"] = {
383626,
},
["Evocar Lontruk Esquivo"] = {
383627,
},
["Evocar Petrifitante Esquivo"] = {
383628,
},
["Evocar Touro Esquivo"] = {
383629,
},
["Evocar Esquivo Cristalospinha"] = {
383630,
},
["Evocar Passochifre Esquivo"] = {
383631,
},
["Evocar Ohuna Esquiva"] = {
383632,
},
["Evocar Bakar Feral Esquivo"] = {
383633,
},
["Evocar Litodente Esquivo"] = {
383635,
},
["Duck Feathers [DNT]"] = {
383636,
},
["Channel: Water Spout [DNT]"] = {
383638,
},
["Evocar Dracolisco Esquivo"] = {
383639,
},
["Evocar Berramedo Fogoso Esquivo"] = {
383640,
},
["Evocar Magmamute Esquivo"] = {
383641,
},
["Evocar Fênix de Lava Esquiva"] = {
383642,
},
["Evocar Lagarto Trovejante Esquivo"] = {
383643,
},
["Evocar Protodragão Esquivo"] = {
383644,
},
["Evocar Vorquim Esquivo"] = {
383645,
},
["Evocar Salamantra Esquiva"] = {
383646,
},
["Evocar Protodragão Primordial Esquivo"] = {
383647,
},
["Refinar Serevita |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
383649,
},
["Exército Incandescente"] = {
383651,
383656,
385831,
},
["Chamas Fortificadas"] = {
383659,
},
["Mísseis Arcanos Aprimorados"] = {
383661,
},
["Jogo Concluído!"] = {
383662,
},
["Cosmetic - Reading Book, Dragon Tome, No frills, Sitting"] = {
383664,
},
["Erupções Incendiárias"] = {
383665,
},
["Holding Bottles [DNT]"] = {
383667,
},
["[DND] Area Trigger Tripped Impact"] = {
383672,
},
["[DND] Area Trigger Low Display"] = {
383674,
},
["Cosmetic - Cancel -  Reading Book, Dragon Tome, No frills, Sitting"] = {
383678,
},
["Sopro Granítico"] = {
383683,
383688,
383689,
},
["Evocar Ohuna de Guerra"] = {
383690,
},
["Chute Blecaute Aprimorado"] = {
383695,
},
["Cosmetic - Reading Book, Dragon Tome, No frills, Sitting, 20 seconds [DNT]"] = {
383699,
},
["Marca Fatal"] = {
383704,
383706,
},
["[DNT] Set Health 75-85%, Stop Regen - Self"] = {
383708,
},
["[DNT]Titan Ward Ball Kill Credit 2"] = {
383713,
},
["[DNT]Titan Ward Ball Kill Credit 3"] = {
383715,
},
["Cadáveres Ardentes"] = {
383716,
},
["[DNT] Kill Credit - Night Elf Healed"] = {
383723,
},
["Contenda"] = {
383725,
383867,
449319,
1217794,
1217801,
},
["[DNT] Temporal Deceleration - NPC - 1"] = {
383727,
},
["[DNT] Archmage Cleary Area Trigger"] = {
383732,
},
["Fique um Pouco"] = {
383734,
383737,
383740,
384091,
},
["Artilharia Pronta"] = {
383738,
386095,
},
["Explosão de Tartaruga"] = {
383742,
},
["[DNT] Temporal Deceleration - Crystal - 1"] = {
383744,
},
["Cavalete do Artista"] = {
383746,
384125,
384131,
384544,
385178,
},
["Evocar Mensageiro do Consórcio do Artífice"] = {
383747,
},
["Garrafa de Ventos Espiralantes"] = {
383751,
},
["[DNT]Investigate Wards Kill Credit"] = {
383755,
},
["Ventos Espiralantes"] = {
383756,
},
["Redução de Aplicação de Ventos Espiralantes"] = {
383758,
},
["Tratado Dracônico sobre Escrivania"] = {
383759,
},
["Chama da Vida Liberta"] = {
383761,
},
["Imunidade Mordaz"] = {
383762,
},
["Stay a While - Player (Reverse Cast) [DNT]"] = {
383763,
},
["Caixa de Baralho de Negraluna: Geada"] = {
383767,
},
["Bear Eat Corpse - Blood Spatter (DNT)"] = {
383769,
},
["Caixa de Baralho de Negraluna: Dança"] = {
383770,
},
["S.E.L.F.I.E."] = {
383771,
},
["Caixa de Baralho de Negraluna: Vigia"] = {
383772,
},
["Algeth'ar Puzzle Box Trigger"] = {
383777,
},
["[DNT] Dispel Rowdy in small radius"] = {
383778,
},
["Mascote Astuticorinha"] = {
383779,
},
["Enigma de Algeth'ar"] = {
383781,
},
["[DNT] Focusing"] = {
383784,
},
["Tinta Fulgurante"] = {
383786,
},
["Tinta Florescente"] = {
383787,
},
["Tinta Serena"] = {
383788,
},
["Planador de Escama de Vento"] = {
383789,
},
["Tinta Cósmica"] = {
383790,
},
["Tinta Lustrada"] = {
383791,
},
["Refinar Serevita |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
383792,
},
["Refinar Dracônio |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
383793,
},
["Comando Taivan"] = {
383794,
},
["Refinar Dracônio |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
383795,
},
["Refinar Khaz'gorita |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
383796,
},
["Refinar Khaz'gorita |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
383797,
},
["Apito de Treinador Esmeralda"] = {
383798,
398396,
},
["Hora de Brilhar!"] = {
383799,
},
["Técnico Estrela!"] = {
383803,
},
["Barreira da Prisão de Labaredas"] = {
383804,
1308636,
},
["Prisão de Labaredas"] = {
383805,
},
["[DNT] Kill Credit - Crowd Healed"] = {
383806,
},
["Channel: Tinker Titan Orb Seated [DNT]"] = {
383807,
},
["[DNT] Rift Channel"] = {
383808,
},
["Create Conversation - Peppers [DNT]"] = {
383809,
},
["Casca de Dragonete Rubi"] = {
383812,
389843,
},
["Calor do Rubi Sonolento"] = {
383813,
},
["Arremesso de Nova de Fogo"] = {
383814,
390234,
},
["Prisma da Paisagem Onírica"] = {
383815,
},
["Bússola do Atacamato"] = {
383817,
},
["O Caminho para a Sobrevivência?"] = {
383818,
},
["[DNT] Sentry Visuals"] = {
383822,
},
["Reunião do Clã"] = {
383823,
383824,
},
["In Fishing Hole: River [DNT]"] = {
383826,
},
["Tier 1 Lootable [DNT]"] = {
383827,
386900,
387087,
387100,
},
["Tier 2 Lootable [DNT]"] = {
383828,
386899,
387088,
387099,
},
["Net Cooldown Aura [DNT]"] = {
383829,
386898,
387089,
387098,
},
["Possess Yanikkutte [DND]"] = {
383830,
},
["Transform: Yanikkutte [DND]"] = {
383831,
},
["Possess Korave [DND]"] = {
383834,
},
["Transform: Korave [DND]"] = {
383835,
},
["Reconstrução Acelerada"] = {
383836,
},
["Barreira Ablativa"] = {
383840,
384020,
389726,
},
["Tratado Dracônico sobre Engenharia"] = {
383844,
},
["Recarga de Taivan"] = {
383847,
},
["Enfurecer Frenético"] = {
383848,
},
["Quasar Corrompido"] = {
383850,
383851,
383983,
},
["Alvoroço Aprimorado"] = {
383856,
},
["Confronto Revigorante"] = {
383857,
383859,
385472,
},
["Hipertermia"] = {
383860,
383874,
1242220,
},
["Vida Inicial"] = {
383861,
},
["Evocar Gotícula"] = {
383864,
},
["Dardo de Lava"] = {
383866,
},
["Digestão Parcial"] = {
383875,
},
["Julgamento Irrestrito"] = {
383876,
383970,
403064,
405278,
},
["Evocação Vomitória"] = {
383878,
},
["Comandar Taivan para Rebanho"] = {
383879,
},
["Comandar Taivan para Confronto"] = {
383881,
386972,
},
["Fúria do Rei Sol"] = {
383883,
},
["Armamentos Enraivecidos"] = {
383889,
388049,
},
["[DNT] Dragonspawn Holding Paper"] = {
383914,
},
["Penabrava Furiosa"] = {
383920,
387800,
389407,
},
["Create Nightborne Wine [DNT]"] = {
383924,
383933,
383938,
383943,
383946,
},
["Vínculo de Fogo e Chamas"] = {
383926,
},
["Tocha de Ferro do Viajante"] = {
383929,
},
["Táxi de Vigília de Merithra para o Santuário Sombreado Indisponível"] = {
383930,
},
["Globo de Gelo Serrilhado"] = {
383931,
388931,
433824,
},
["Forja do Guardião da Terra"] = {
383932,
},
["Coração Pulsante de Água"] = {
383934,
432692,
},
["Santuário Sombreado para Vigília de Merithra Disponível"] = {
383937,
},
["Tocha Curativa"] = {
383939,
},
["Poder Esfacelado"] = {
383941,
},
["[DNT] Activate All Buildings"] = {
383942,
},
["Quest End Scene (DNT)"] = {
383947,
},
["Táxi de Lunadane para o Santuário Sombreado Disponível"] = {
383948,
},
["Táxi do Santuário Sombreado para Lunadane Indisponível"] = {
383949,
},
["Equipamento de Jogos Dragônicos"] = {
383950,
386692,
386708,
386709,
386711,
386712,
386713,
},
["Centelha Reativa"] = {
383952,
383955,
},
["Uivo Lancinante"] = {
383953,
385479,
385636,
},
["Conversa Privada"] = {
383961,
383962,
383963,
411154,
},
["[DNT] Conversation: Brawl"] = {
383964,
},
["Queima Lenta"] = {
383967,
393036,
393037,
},
["Bombas de Granizo"] = {
383972,
383982,
384022,
384024,
396042,
},
["Evocar Tormenta Crescente"] = {
383975,
1264338,
},
["Pancada com o Casco"] = {
383976,
},
["Temporalidade Arcana"] = {
383980,
383997,
},
["Relâmpago Calamitoso"] = {
383981,
},
["Evocar Courálgido Ancião Esquivo"] = {
383988,
},
["Aura de Restrição de Início de Missão"] = {
383990,
},
["Evocar Projeção de Tyr"] = {
383998,
},
["[DNT] Sandy Death"] = {
383999,
384000,
},
["Barragem Enânica"] = {
384003,
384004,
},
["Summon Peppers [DNT]"] = {
384008,
},
["Pimentas Zandali Cruas"] = {
384009,
390482,
},
["Dracthyr Wings Close R ONLY Seated [DNT]"] = {
384010,
},
["Create Charred Peppers [DNT]"] = {
384011,
},
["Repor Peixes"] = {
384012,
386887,
},
["Cena do Adversário da Corrida"] = {
384013,
},
["Surto Estático"] = {
384014,
384015,
384016,
384021,
},
["Channel: Tinker Titan Orb [DNT]"] = {
384023,
},
["Jorro d'Água de Penagreste"] = {
384025,
},
["Expelir Estilhaços"] = {
384026,
384031,
384032,
},
["Projétil de Peixe"] = {
384034,
1266678,
},
["Forçar Lançamento de Projétil de Peixe"] = {
384040,
},
["Supercolidotron"] = {
384044,
384061,
384735,
385021,
454749,
},
["Fragmentação de Núcleo"] = {
384048,
384054,
384096,
384251,
},
["Injuriante"] = {
384049,
},
["Preço do Poder"] = {
384050,
},
["[DNT] Kill Credit: Get Raw Peppers"] = {
384055,
},
["Zandalari Male Hold Peppers [DNT]"] = {
384059,
},
["Pensamentos Iluminados"] = {
384060,
},
["Rapidez do Raptor"] = {
384062,
384084,
385469,
},
["Diligência Duradoura"] = {
384063,
},
["Quartzo Esmagador"] = {
384065,
},
["Vigor Concentrado"] = {
384067,
},
["Muro Impenetrável"] = {
384072,
},
["Evocar Mascote Águia do Vento - Mestre de Estábulo"] = {
384075,
},
["[DNT] Firestorm"] = {
384078,
},
["Esmagamento do Cristal"] = {
384079,
},
["Deslocador de Avião"] = {
384081,
454748,
},
["Arremesso Titânico"] = {
384090,
},
["Criatura Alvo de Investida"] = {
384093,
},
["Translocation Book Cosmetic"] = {
384094,
},
["Torretalarme"] = {
384098,
384119,
384122,
454747,
},
["Brado do Berserker"] = {
384100,
384102,
},
["Barreira Arcana Interrompida"] = {
384101,
},
["[DNT] Reset Counter"] = {
384103,
},
["[DNT] Cosmetic Transform: CDI 0 (Accepts Override Points)"] = {
384105,
},
["Energia do Escudo"] = {
384108,
},
["Arremesso Avassalador"] = {
384110,
394354,
},
["Os Paquímetros do Cartógrafo"] = {
384112,
},
["Talho da Tempestade"] = {
384113,
384117,
},
["Impacto de Precisão"] = {
384114,
467492,
},
["Murmúrio Vestigial"] = {
384116,
},
["[DNT] Attack"] = {
384123,
384188,
384189,
429624,
1253695,
1253701,
1266152,
1266155,
1266156,
1266164,
1266189,
1287921,
},
["Armado até os Dentes"] = {
384124,
},
["Restauração de Precisão"] = {
384126,
},
["[DNT] Detect Scorchling"] = {
384127,
},
["Estouro Sobrenatural"] = {
384128,
},
["Diligência das Aves"] = {
384130,
},
["Energia Sobrepujante"] = {
384132,
384625,
},
["[DNT] Timeline: Primalist RP"] = {
384133,
},
["Interagir (Evocar Megamamute Treinado)"] = {
384137,
},
["[DNT] Despawn Clones - 1"] = {
384142,
},
["Voragem Transbordante"] = {
384143,
384669,
410681,
},
["Voragem Concentrada"] = {
384146,
},
["Phase Blocker For Walk Back to Original Position [DNT]"] = {
384147,
},
["Voragem Ardente"] = {
384149,
},
["Mentoria Shikaar: Aceleração"] = {
384156,
},
["Partícula de Combustão"] = {
384158,
384161,
},
["Mentoria Shikaar: Acerto Crítico"] = {
384159,
},
["Determinação do Algoz"] = {
384162,
384173,
406937,
406940,
},
["Sopro da Chapada"] = {
384163,
},
["Create Conversation - Spawn Crabs [DNT]"] = {
384164,
},
["Favorecimento das Planícies"] = {
384165,
},
["Scene Transition (DNT)"] = {
384167,
},
["Mentoria Shikaar: Versatilidade"] = {
384168,
},
["Mentoria Shikaar: Maestria"] = {
384169,
},
["[DNT]Refti Run Away"] = {
384170,
},
["Criar Item: Vapores"] = {
384171,
},
["Fúria Terrana"] = {
384172,
387864,
388292,
},
["Holding Cooked Meat [DNT]"] = {
384175,
},
["[DNT] Channel Arcane Beam"] = {
384180,
384439,
389643,
},
["Peppers Name Override [DNT]"] = {
384181,
},
["Brisa Purificante"] = {
384182,
384281,
384282,
384285,
385440,
},
["Ventos Protetores"] = {
384183,
387081,
},
["Ventania Célere"] = {
384184,
387080,
},
["[DNT] Channel Staff"] = {
384190,
},
["Ponta de Flecha da Caçadora Shikaari"] = {
384191,
},
["Runa Vantus: Eranog"] = {
384192,
384195,
384200,
384201,
384202,
384203,
},
["Habilidade da Caçadora Shikaari"] = {
384193,
},
["Channel: Read Floating Book (Dragon) (BronzeFX) [DNT]"] = {
384196,
409191,
},
["Ping Dracthyr (DNT)"] = {
384204,
},
["Runa Vantus: Terros"] = {
384205,
384206,
384207,
384208,
384209,
384210,
},
["Runa Vantus: Conselho Primevo"] = {
384211,
384212,
384213,
384215,
384216,
},
["Runa Vantus: Amirdrassil"] = {
384214,
425358,
},
["Runa Vantus: Sennarth, o Sopro Frio"] = {
384217,
384218,
384219,
384220,
384221,
384222,
},
["Runa Vantus: Dathea, Ascendida"] = {
384224,
384225,
384226,
384227,
384228,
384229,
},
["Runa Vantus: Guarda-prole"] = {
384230,
384231,
384232,
384233,
384234,
384235,
},
["Runa Vantus: Kurog Temível Totem"] = {
384236,
384237,
384238,
384239,
384240,
384241,
},
["Runa Vantus: Raszageth"] = {
384242,
384243,
384244,
384245,
384246,
384247,
},
["10.0 Sound Effect Aura 1 - Strangle - Vehicle Test"] = {
384254,
},
["Mudança de Talentos"] = {
384255,
},
["Panela de Magma"] = {
384256,
},
["Pegar Fragmento de Núcleo"] = {
384259,
},
["Aplicar Botão de Impulsionamento"] = {
384263,
},
["Circuito Aterrado"] = {
384266,
395598,
395599,
395600,
},
["Pesar Esmeraldino"] = {
384270,
},
["Teleportar de Volta à Estátua"] = {
384274,
400326,
},
["[DNT] Cancel Emerald Grief"] = {
384275,
},
["Poder Cascateante"] = {
384276,
},
["Fragmento de Núcleo"] = {
384278,
},
["Pó Revigorante"] = {
384280,
},
["[DNT] Dead - Resurrect Aura"] = {
384283,
434445,
},
["[DNT] Arcane Stack Aura"] = {
384288,
},
["Impacto Tempestuoso Alfa"] = {
384291,
},
["Emboscada de Siki"] = {
384294,
},
["Ataque de Ponta Eletrificada"] = {
384296,
},
["Carga Zen"] = {
384299,
384301,
384387,
384429,
384504,
384570,
},
["Emboscada Vomitória"] = {
384302,
384325,
386168,
},
["Mini Pet Heart [DNT]"] = {
384303,
},
["Revoada Fulgurante Negra"] = {
384310,
384313,
},
["Revoada Fulgurante Bronze"] = {
384311,
384314,
},
["[DNT] Rejuvenation"] = {
384322,
},
["Lesma Rolante"] = {
384323,
384407,
},
["Projection Activates (Cosmetic)"] = {
384324,
385785,
},
["[DNT]Water Elemental Channel Titan Temple"] = {
384326,
},
["Surto Final"] = {
384329,
384332,
384333,
},
["Abate Instantâneo do Peixe Fora d'Água"] = {
384330,
},
["Smoky poof - area vfx [DNT]"] = {
384334,
},
["No NPC Damage Below Override Points% - Test (ERR)"] = {
384335,
},
["Fusíveis de Segurança de Gambiarra"] = {
384338,
},
["OnLunkerr Handler (Harpooned Cosmetic!)"] = {
384339,
},
["Witness Rellen [DNT]"] = {
384342,
384563,
384589,
},
["Tiro no Bucho"] = {
384343,
384353,
},
["[DNT]Water  Elementals Throwing Things"] = {
384344,
},
["[DNT] Cauldron Vis"] = {
384345,
},
["Armas Elementais"] = {
384355,
408390,
},
["Voragem Serpenteante"] = {
384359,
},
["[DNT] Time-Crazed"] = {
384381,
},
["Que Ratazana!"] = {
384383,
},
["Erro em Miniatura"] = {
384384,
},
["Revés Gélido"] = {
384385,
},
["Aura Required [DNT]"] = {
384386,
392824,
446633,
},
["Observar Rellen"] = {
384389,
384564,
384588,
},
["Surto de Arco Voltaico"] = {
384393,
},
["Remover Bateria"] = {
384394,
384399,
},
["Cancel - Aura Required [DNT]"] = {
384395,
},
["[DNT] Crafting a card"] = {
384398,
},
["Ingredientes Voláteis"] = {
384401,
},
["Voragem Primeva"] = {
384405,
},
["Attack2H>CombatWound [DNT]"] = {
384408,
},
["Sparring Aura: Attack2H/1H/Wound/Dodge"] = {
384409,
},
["Eat Cooked Meat [DNT]"] = {
384410,
384432,
1217200,
},
["Acumulação Estática"] = {
384411,
384437,
},
["Kill Credit: Energy Captured"] = {
384413,
},
["Capturando Energia"] = {
384414,
398044,
},
["[DNT] Dismount"] = {
384417,
400324,
434864,
},
["Criar Item: Garrafa Energizada"] = {
384420,
},
["[UNUSED] Blaze of Glory"] = {
384431,
384433,
},
["Vinho do Redemoinho"] = {
384435,
},
["Channel: Read Floating Book (Dragon) (BlueFX) [DNT]"] = {
384436,
},
["[DNT] Cauldron Vis - Cleansed"] = {
384440,
},
["Invocação de Thorim"] = {
384444,
1219461,
},
["Ancestralidade do Mandingueiro"] = {
384447,
},
["Burning - Periodic Damage [DNT]"] = {
384453,
},
["De Pé + Pescando"] = {
384458,
},
["Contrato: Morsano"] = {
384459,
384460,
384461,
},
["Contrato: Valdrakken"] = {
384462,
384463,
384464,
},
["Contrato: Centauros"] = {
384465,
384466,
384467,
},
["Cerdas Incandescentes"] = {
384471,
392218,
},
["Bolha Potencializadora"] = {
384475,
},
["Reforço de Barreira"] = {
384478,
},
["Revivendo o Conto de Tapionnuq"] = {
384480,
},
["[DNT] Periodic WS Check"] = {
384482,
386917,
388030,
},
["Senescal Selistra"] = {
384483,
},
["Cosmetic Spear Stack"] = {
384484,
384488,
},
["Pisantes Aderentes"] = {
384485,
},
["Invólucro de Capacitor Elastomérico"] = {
384489,
384491,
},
["Confronto dos Khans"] = {
384497,
},
["Just JumpCharged"] = {
384500,
},
["[DNT] Ghost Disappear"] = {
384502,
},
["[DNT] Ping Celormu 4"] = {
384505,
418285,
},
["[DNT] Ballista Checked"] = {
384506,
},
["Nuvem de Ouro"] = {
384509,
},
["Chama Primeva"] = {
384511,
384514,
384523,
397114,
},
["Hold Bucket [DNT]"] = {
384513,
},
["Quest Accept: Cover [DNT]"] = {
384517,
437058,
},
["[DNT] Backup Teleport Item"] = {
384521,
443279,
},
["Bênção de Ohn'ahra"] = {
384522,
393088,
},
["Punho Titânico"] = {
384524,
},
["Explicação"] = {
384525,
384526,
384527,
},
["Bênção do Vigia"] = {
384532,
384560,
},
["Alimentar Kilpi"] = {
384538,
},
["Trompete de Taivan"] = {
384539,
},
["Carregar Pônei Inflável"] = {
384540,
},
["Evocar Kilpi"] = {
384541,
},
["[DNT] Become Teera"] = {
384542,
},
["Pelo Aconchegante"] = {
384543,
},
["Repulsão da Cabeçada de Bode"] = {
384545,
},
["Forçar Lançamento de Cabeçada de Bode"] = {
384546,
},
["Frutos do Mar para Kilpi"] = {
384549,
},
["[DNT] Maintain Summon Teera Vehicle"] = {
384551,
},
["[DNT]Cancel Sack Carrying Aura"] = {
384556,
},
["Criar Equipamento para Especializações de Dragonaria"] = {
384557,
},
["[DND] Banner Planted Credit"] = {
384559,
},
["Alimentar-se"] = {
384561,
},
["[DNT] Forge Inspection"] = {
384562,
},
["Versatilidade do Quebra-draco"] = {
384565,
},
["[DNT]Sit Ground and Cheer"] = {
384567,
},
["Elmo Territorial"] = {
384571,
},
["[DNT]Cancel Bottle Drinking Aura"] = {
384572,
},
["Channel: Look Through Spyglass (Undead Female) [DNT]"] = {
384573,
},
["Evocar Monstro Marinho"] = {
384574,
},
["Periodic Damage - Generic [DNT]"] = {
384576,
},
["[DNT] Near the Dim Forge"] = {
384578,
},
["Lufadas Mortais"] = {
384580,
384584,
384650,
384654,
},
["Dummy ping [DNT]"] = {
384582,
384593,
386358,
401259,
},
["Determinação Inquebrantável"] = {
384583,
384986,
},
["Greet Kilpi [DND]"] = {
384586,
},
["Martelo Djaradin"] = {
384587,
},
["[DND] Summon Planted Banner"] = {
384592,
},
["Sangue da Guardakhan"] = {
384594,
384598,
384605,
},
["Bomba Antimagia"] = {
384595,
384596,
384601,
},
["Ready [DNT]"] = {
384600,
},
["[DNT]Earth Elemental Channel Titan Temple"] = {
384602,
},
["Channel: Carry Explorers Supplies (Crate,Barrel,Jug,Scrolls) [DNT]"] = {
384603,
},
["Carregando Lesma"] = {
384606,
},
["Tier 1 Rank Testing (DNT)"] = {
384609,
},
["Conversation: Wrathion Getting Ready [DNT]"] = {
384610,
},
["Sabedoria Prodigiosa"] = {
384612,
},
["Estátua Dragônica Ornada"] = {
384614,
384618,
},
["Coice Temporal"] = {
384617,
},
["Channel: Water Spout and Earth Spikes [DNT]"] = {
384619,
},
["Quac-ataque"] = {
384621,
},
["Rajada Relampejante"] = {
384622,
384626,
384634,
384642,
384647,
},
["Pisão da Forja"] = {
384623,
},
["Acariciando o Dragonetinho"] = {
384627,
},
["Comando do Alfa"] = {
384629,
},
["Consumir Vagens"] = {
384636,
},
["Área de Alta Velocidade dos Cascos Atropeladores"] = {
384639,
},
["Brasas Calcinantes de Kyrakka"] = {
384649,
},
["Sobrenatureza"] = {
384658,
},
["Bruma da Decomposição"] = {
384659,
},
["Força Debilitante"] = {
384660,
384677,
},
["Escama Perpétua de Granyth"] = {
384661,
433000,
434064,
434270,
},
["Berserk: Frenesi"] = {
384668,
},
["[DNT] Cosmetic - Sleep Zzz"] = {
384670,
1236801,
1236823,
},
["Berserk: Espreitador da Selva"] = {
384671,
},
["Espalhando Podridão"] = {
384672,
384673,
},
["Belongings Acquired [DNT]"] = {
384676,
},
["Totem Acquired [DNT]"] = {
384681,
},
["Depósito de Dracônio"] = {
384688,
},
["Depósito de Dracônio Derretido"] = {
384690,
},
["Depósito de Serevita"] = {
384692,
},
["Depósito de Dracônio Abundante"] = {
384693,
},
["Especialização de Ferraria Aprendida"] = {
384695,
},
["Rugido Cristalino"] = {
384696,
384697,
384699,
},
["Especialização de Alquimia Aprendida"] = {
384700,
},
["Especialização de Encantamento Aprendida"] = {
384701,
},
["Especialização em Engenharia Aprendida"] = {
384702,
},
["Especialização de Herborismo Aprendida"] = {
384703,
},
["Especialização de Joalheria Aprendida"] = {
384705,
},
["Especialização de Escrivania Aprendida"] = {
384708,
392652,
},
["Especialização de Alfaiataria Aprendida"] = {
384709,
},
["Escudo de Feitiços Ilusório"] = {
384710,
},
["Pergaminho de Feitiço Ilusório: Míssil de Magma"] = {
384711,
},
["[DNT] Check Summon Artisan's Courier"] = {
384712,
},
["[DNT] Summon Lava Snail"] = {
384714,
440027,
},
["Cobertura de Penas"] = {
384715,
384920,
386950,
399338,
399340,
399341,
},
["[DNT] Summon Magma Pot"] = {
384718,
},
["[DNT] Summon Hammer"] = {
384719,
},
["[DNT] Alchemy Spec Point Mentor"] = {
384722,
},
["Adicionar Evocação da Tempestade"] = {
384727,
384729,
},
["Incomum, Renomeie-me"] = {
384731,
},
["Comum, Renomeie-me"] = {
384732,
},
["Épico, Renomeie-me"] = {
384733,
},
["Smoky poof - Self [DNT]"] = {
384734,
},
["[DNT] Ping Boss"] = {
384737,
412759,
},
["Propulsores à Frente"] = {
384745,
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
["Evocar Invoca-trovão"] = {
384757,
},
["[DNT] Mirror Image"] = {
384762,
427424,
1217313,
},
["Espelhamento"] = {
384763,
384807,
},
["Quac"] = {
384766,
384767,
},
["Carregar Brinquedo Descartado"] = {
384769,
},
["Soltar Brinquedo Descartado"] = {
384770,
},
["Wild Arcana Summon (DNT)"] = {
384771,
384772,
},
["Ao Morrer - Ativação de Magia Selvagem"] = {
384774,
},
["Pesquisador do Caldeirão"] = {
384785,
384786,
384788,
},
["Coleta de Cartas de Negraluna"] = {
384787,
},
["Fragmentos de Navalha"] = {
384790,
385638,
388998,
},
["Death - instant - self [DNT]"] = {
384793,
},
["Bicho-da-seda Surpresa"] = {
384794,
},
["[DND] Summon Enchanted Debris"] = {
384795,
},
["Evasão do Caçador"] = {
384799,
},
["Conserto do Tambor"] = {
384800,
384814,
},
["Chave Ressonante"] = {
384802,
},
["[DNT] Ping Soldier to Attack"] = {
384805,
},
["Forçar Tesouro de Alquimia"] = {
384806,
},
["Vento Guardião"] = {
384808,
385753,
},
["Selo da Caridade"] = {
384810,
384815,
},
["[DNT] Humming Crystal 01"] = {
384811,
},
["[DNT] Humming Crystal 02"] = {
384812,
},
["[DNT] Humming Crystal 03"] = {
384813,
},
["Brincar com Comida"] = {
384816,
},
["Entrar na Brincadeira"] = {
384817,
},
["Criação de Conexões"] = {
384818,
},
["Slime Chest [DNT]"] = {
384819,
},
["Darkmoon Card Credit"] = {
384822,
},
["Compaixão do Piloto Aéreo"] = {
384824,
388376,
},
["Jogar Erva-dos-gatos"] = {
384825,
},
["[DND] Summon Faintly Enchanted Remains"] = {
384826,
},
["Chamar Hienas"] = {
384827,
384929,
385435,
394536,
394540,
},
["[DND] Crystal Visual"] = {
384833,
},
["Cosmetic Flavor[DNT]"] = {
384835,
1234759,
},
["[DNT] Aura - Rocket Base"] = {
384836,
},
["Spawn Chest [DNT]"] = {
384844,
384846,
390291,
397073,
397074,
401404,
},
["[DNT]Slimed Cub Effect"] = {
384845,
},
["Algibeira de Relicário Sem Fundo"] = {
384849,
},
["Peixada!"] = {
384853,
384854,
},
["Tirando a Poeira"] = {
384855,
},
["[DND] Enchanted"] = {
384856,
},
["[DNT] Curious Glyph. Remove Item and Cancel Aura (MJS)"] = {
384857,
},
["Salva de Orbes"] = {
384858,
384859,
384860,
},
["Pergaminho de Ilusão: Feitiço de Amor"] = {
384869,
},
["Travesseiro Roxo Macio"] = {
384870,
},
["Almofada Fina do Relicário"] = {
384871,
},
["Almofada Pequena Triangular"] = {
384872,
},
["Saguiri Cinzento"] = {
384874,
},
["Estandarte da Liga dos Exploradores"] = {
384875,
},
["Estandarte do Relicário"] = {
384876,
},
["Indumentária: Armadura de Tecido do Expedicionário Renomado"] = {
384877,
},
["Indumentária: Armadura de Couro do Expedicionário Renomado"] = {
384878,
},
["Indumentária: Armadura de Malha do Expedicionário Renomado"] = {
384879,
},
["Indumentária: Armadura de Placa do Expedicionário Renomado"] = {
384880,
},
["Totem de Torrente de Tempestade"] = {
384881,
384888,
386427,
},
["Raio de Torrente de Tempestade"] = {
384882,
384883,
},
["Overcharged Tesla Coil Active [DND]"] = {
384884,
},
["Corte do Cabo de Energia"] = {
384885,
384886,
384887,
},
["Colocar Totem"] = {
384889,
400932,
408697,
},
["Promissória"] = {
384890,
},
["Cabo de Chupeta Realista Convincente"] = {
384893,
384895,
384902,
384903,
},
["Disparo a Galope"] = {
384896,
384898,
384900,
},
["Selo da Misericórdia"] = {
384897,
384906,
},
["Salva de Virotes Ósteos"] = {
384899,
},
["Create Book [DNT]"] = {
384912,
404486,
},
["Nesingwary Conversation Trigger [DNT]"] = {
384915,
},
["Sufocamento I"] = {
384923,
},
["Sufocamento II"] = {
384925,
},
["Evocar Dragão Azul"] = {
384927,
},
["Fyrakk Aprisionado"] = {
384928,
},
["[DND] Banner Target"] = {
384932,
},
["Cancelar Sufocamento I"] = {
384934,
},
["Evocar Corta-rio, Reiniciar SI"] = {
384937,
},
["Impedido"] = {
384938,
391956,
},
["Cancelar Sufocamento II"] = {
384939,
},
["Fortuna Florescente"] = {
384948,
},
["Sorte Serena"] = {
384949,
},
["Slime Spawn Aura (Dummy)"] = {
384950,
},
["Slime Spawn Aura Remove Stack (Dummy)"] = {
384951,
},
["Táxi Dragônico para o Trono"] = {
384954,
392402,
},
["Evocar Dragão Verde"] = {
384955,
},
["[DNT] Crates Visual"] = {
384956,
},
["Semente Miasmática"] = {
384957,
384962,
395247,
395249,
},
["[DNT] Attach Rope to Hornswog"] = {
384959,
},
["Vorquim Guardião"] = {
384963,
},
["Eriçar Penas"] = {
384967,
},
["Repulsão de Eriçar Penas"] = {
384968,
},
["Palavras Trovejantes"] = {
384969,
},
["Carne com Cheiro"] = {
384970,
},
["[DNT] Trigger Ruriq to Despawn"] = {
384983,
},
["Conversation Cleanup [DNT]"] = {
384985,
},
["Portando um Estandarte"] = {
384988,
388150,
388179,
388191,
},
["Evocar Dragão bronze"] = {
384990,
},
["Mirada Lancinante"] = {
384993,
},
["Sopa Boa"] = {
384998,
},
["Infusão com Gelo"] = {
385001,
},
["Teste de Determinação"] = {
385002,
},
["Infusão com Terra"] = {
385004,
},
["Cura Acelerada"] = {
385015,
},
["Near Garden Water [DNT]"] = {
385018,
},
["Velocidade Mecânica"] = {
385030,
},
["Redefinir Recargas"] = {
385034,
},
["Potencialização Lazúli"] = {
385035,
},
["Aura Barrier (DNT)"] = {
385040,
},
["Infusão com Decomposição"] = {
385048,
},
["Infusão em Energias Titânicas"] = {
385049,
},
["Cosmetic [DNT]"] = {
385050,
418267,
472254,
472256,
1215839,
1239429,
},
["Permanent Feign Death (Cosmetic Only, Sleep Anim) [DNT]"] = {
385057,
},
["Mão Secundária de Fúria de Odyn"] = {
385061,
},
["Ambição Ardente"] = {
385063,
},
["Devastação Elétrica"] = {
385064,
385065,
387623,
388115,
391940,
},
["Investida com Salto do Gelo para a Terra"] = {
385066,
},
["Investida com Salto da Terra para o Gelo"] = {
385067,
},
["Cuidando do Dragonetinho"] = {
385070,
},
["Aulas de Reforço"] = {
385071,
},
["Evocar Emulador Ambiental"] = {
385085,
},
["Manter Dia Tranquilo"] = {
385087,
},
["Forja em Batalha"] = {
385088,
},
["Modo Imagem Arcana"] = {
385089,
},
["Dia Pacífico"] = {
385091,
452656,
},
["Evocar Totem Morsano - Somente Som"] = {
385094,
397396,
},
["S.E.L.F.I.E. Arcana"] = {
385095,
},
["Orbe do Sobrevento"] = {
385096,
},
["Tremores Ribombantes"] = {
385099,
},
["[DNT] Lava Beam"] = {
385101,
396755,
},
["Soneca"] = {
385103,
466728,
471904,
},
["Máquina de Chute"] = {
385105,
},
["Secar Semente"] = {
385108,
},
["Pináculo Estremecente"] = {
385109,
385124,
385158,
395242,
},
["Eagle Carrying Duckling [DNT]"] = {
385110,
},
["Manter Tempestavil"] = {
385112,
},
["Evocar Toluiqi"] = {
385113,
385114,
},
["Vorquim Encouraçado Majestoso"] = {
385115,
},
["Surpresa Sedosa"] = {
385116,
},
["[DNT] Ping Image"] = {
385117,
},
["[DNT] Proc Combat Ping Image"] = {
385118,
},
["Ar Arcano"] = {
385121,
},
["Ciclone Calmo"] = {
385123,
},
["Manter Ciclone Calmo"] = {
385128,
},
["Selo da Ordem"] = {
385129,
},
["Andarilho do Meridiano Vorquim Encouraçado"] = {
385131,
},
["Arcane Air Area Trigger (DNT)"] = {
385132,
},
["Vorquim Encouraçado Veloz"] = {
385134,
},
["Manter Coroa de Gelo"] = {
385136,
},
["Sopro Xistoso"] = {
385137,
},
["Tear de Tecido Dragônico Anciente"] = {
385139,
385150,
},
["Pináculos Estremecentes"] = {
385147,
},
["Céus em Chamas"] = {
385151,
427417,
427419,
427420,
427421,
},
["Manter Céus em Chamas"] = {
385152,
},
["Vórtice Crepitante"] = {
385153,
385159,
385267,
},
["Manter Espiral Etérea"] = {
385162,
},
["Seal of the Crusader [NYI]"] = {
385165,
},
["Gelo Perpétuo"] = {
385167,
},
["[DNT] Summon Warden"] = {
385175,
},
["Ancient Dragonweave Loom Credit"] = {
385180,
},
["Coaxado Sobrepujante"] = {
385181,
385187,
},
["Câmara dos Encarnados"] = {
385182,
},
["Segurando Conjunto de Chá"] = {
385184,
1232522,
},
["Sopro Pútrido"] = {
385186,
388060,
},
["Chamado do Fogo"] = {
385191,
},
["Petrescamas"] = {
385192,
},
["Nova de Podridão Definhante"] = {
385194,
},
["Repulsão da Bola de Neve"] = {
385195,
},
["Não Implementado"] = {
385196,
},
["Lista de Materiais do Foguete de Boomthyr"] = {
385201,
},
["Sussurro das Profundezas"] = {
385210,
385220,
385221,
385301,
385673,
},
["Sussurro do Destino"] = {
385213,
385219,
385222,
385358,
385664,
},
["Sussurro do Caos"] = {
385214,
385218,
385223,
385663,
},
["Sussurro da Raiva"] = {
385216,
385217,
385658,
},
["[DNT] Trigger Lava Beam"] = {
385224,
385287,
385288,
},
["Toque da Raiva"] = {
385225,
385370,
},
["Lava Spray [DNT]"] = {
385226,
},
["[DNT] Rising Tempest Spawn"] = {
385227,
},
["[DNT] Kill Credit: Brawl Complete"] = {
385230,
},
["[DNT] Kill Credit (Flowery 2)"] = {
385231,
},
["On Death Effect (Cosmetic)"] = {
385232,
},
["[DNT] Always Sheathed"] = {
385235,
},
["[DNT] Respawn Geode"] = {
385236,
},
["Empurrão Inicial dos Ventos Velozes"] = {
385237,
},
["Ponto de Táxi: Cidadela Obsidiana"] = {
385238,
},
["placeholder"] = {
385240,
},
["[DNT] Summon Wraith"] = {
385241,
},
["[DNT] Teleport FROM Seat of the Aspects"] = {
385242,
},
["Segurando Tabuleta"] = {
385244,
406947,
},
["Concentração do Vórtice Crepitante"] = {
385245,
},
["[DNT] Despawn Geode"] = {
385259,
},
["Ohuna Observadora Concedida"] = {
385260,
},
["Ohuna Quiroscuro"] = {
385262,
},
["Zenetinho"] = {
385266,
},
["[DNT] Lava Beam Counter"] = {
385268,
385278,
385279,
},
["Atordoamento do Crescente Aéreo"] = {
385269,
},
["Tremor Fraturante"] = {
385270,
385280,
385284,
385355,
386680,
},
["[DNT] Respawn Counter"] = {
385271,
},
["[DNT] Kill Credit (Flowery)"] = {
385272,
},
["Cifra da Tribuna"] = {
385274,
},
["Segurar Bola"] = {
385275,
},
["Carregando Barril Explosivo"] = {
385289,
},
["Trenó Mágico"] = {
385297,
385298,
},
["Item Purchase Credit [DNT]"] = {
385299,
},
["Armadilha Dentada"] = {
385302,
385303,
393864,
393865,
393867,
},
["Equipamento de Recriação"] = {
385304,
389190,
389191,
389192,
389193,
389194,
389195,
389196,
},
["Create Fabric Scrap Conversation 2 [DNT]"] = {
385306,
},
["Create Fabric Scrap Conversation 3 [DNT]"] = {
385307,
},
["Surto Violento"] = {
385329,
},
["Detonating Crystal Near Death Cosmetic"] = {
385332,
},
["Montar Tenda de Expedição da Expedição Escama de Dragão"] = {
385333,
},
["Stealth Trigger (DNT)"] = {
385334,
},
["Furtividade Arcana"] = {
385335,
},
["Espaço para Sobremesa"] = {
385336,
},
["Conjurar Sobremesa"] = {
385337,
},
["Medo Arcano"] = {
385341,
},
["Pisão Arcano"] = {
385344,
},
["[DNT] Hearthstone Bind Reporting"] = {
385345,
},
["Dardo Curativo"] = {
385350,
385375,
},
["Ping do Titã do Cristal"] = {
385357,
},
["Náusea da Podridão"] = {
385361,
},
["Descida à Fonte"] = {
385362,
},
["Make Gem [DNT]"] = {
385364,
385381,
},
["Portal do Evocador Dimensional"] = {
385365,
385366,
385367,
},
["Sobreposição de Bênção"] = {
385369,
},
["Aparência Arcana"] = {
385371,
385372,
405367,
405368,
},
["[DNT] Disappear"] = {
385374,
},
["Sendrax Smash [DNT]"] = {
385376,
},
["Projection Visual (Cosmetic)"] = {
385378,
},
["Estase Arcana"] = {
385379,
388852,
393315,
393321,
393441,
393442,
393446,
393448,
403586,
460162,
1244365,
1251164,
},
["Salto temporal"] = {
385384,
404977,
409464,
},
["Knockback Small [DNT]"] = {
385385,
},
["Golpe de Cauda"] = {
385386,
385905,
},
["Evocar Batedora Tomul"] = {
385388,
},
["Golpe com a Perna"] = {
385390,
},
["Soluços Temporais"] = {
385397,
},
["[DNT] Chance to Hiccup"] = {
385398,
},
["Destruição Incontida"] = {
385399,
388804,
},
["Evocar Guardakhan 1"] = {
385400,
},
["Corretores Vitais de Arco Voltaico"] = {
385403,
385404,
393795,
},
["Terrinércia"] = {
385407,
},
["Ai, ai, ai!"] = {
385409,
},
["Pós-imagem"] = {
385414,
391309,
400745,
431875,
},
["Aspiração da Divindade"] = {
385416,
385417,
},
["[DNT] Alter Time Poof Visual"] = {
385418,
},
["Orbe de Defesa do Constructo"] = {
385419,
},
["Frenesi Avassalador"] = {
385420,
385699,
},
["Selo da Diligência"] = {
385425,
},
["[DNT] Defense Orb Creation"] = {
385428,
},
["Vida Arcana"] = {
385429,
},
["Ataque do Golem Arcano"] = {
385431,
},
["Eflúvio Tóxico"] = {
385442,
385451,
},
["Sorte Arcana"] = {
385444,
},
["Você é da Ferraria!"] = {
385448,
385454,
},
["Selo do Poder"] = {
385450,
},
["Você é da Alquimia!"] = {
385452,
385453,
},
["Você é do Encantamento!"] = {
385455,
385458,
},
["Mapa Explosivo"] = {
385456,
385651,
385697,
385698,
},
["Sword Rested on Shoulder [DNT]"] = {
385457,
},
["Você é da Engenharia!"] = {
385459,
385592,
},
["Você é da Herborismo!"] = {
385460,
},
["Storm Punch [DNT]"] = {
385461,
},
["Você é da Escrivania!"] = {
385465,
385596,
},
["Ping Warpcaster Delandra"] = {
385466,
},
["Evocar Moreia de Mana"] = {
385467,
},
["Entrar no Pulante"] = {
385468,
},
["[DNT] Maintain Summons - Murloc Hopper"] = {
385470,
},
["Evocar Evocadora Dimensional Delandra"] = {
385471,
},
["Deleite com a Loucura"] = {
385473,
},
["Limpeza da Missão"] = {
385474,
386068,
431759,
},
["Pensando racionalmente..."] = {
385477,
},
["Táxi do Santuário Sombreado para Lunadane Indisponível [PESSOAL]"] = {
385480,
},
["Descanso da Arma"] = {
385485,
},
["[DNT] Summon - Murloc Hopper"] = {
385487,
},
["[DNT] Quest Complete: Send Event"] = {
385488,
},
["Jogar Bolinho de Dragão Conjurado"] = {
385491,
},
["Recuperação Cobáltica"] = {
385494,
},
["Evocar Bombardeiro da Tempestade"] = {
385495,
},
["Tyr's Shield (Area Trigger)"] = {
385496,
},
["Drink Potion [DNT]"] = {
385497,
1251318,
1252032,
1304122,
},
["Tyr's Shield (Visual)"] = {
385498,
},
["[DNT] Position Script"] = {
385499,
},
["Criar Mapa: Chapada Ohn'ahrana"] = {
385500,
},
["[DNT] Timeline: Balakar Mystic"] = {
385502,
},
["Despertar Rochedo"] = {
385506,
385516,
386059,
386794,
},
["Sopro de Neltharion"] = {
385519,
385520,
},
["[DNT] Maruuk War Stomp AI Aura"] = {
385521,
},
["Dracthyr Reaction Ping Orgrimmar [DNT]"] = {
385522,
},
["Dracthyr Reaction Aura Orgrimmar [DNT]"] = {
385523,
},
["Miasma Constritor"] = {
385527,
},
["Fishing (Nat Pagle Pole + Murloc  Bobber) [DNT]"] = {
385529,
},
["Cristais Detonadores"] = {
385530,
},
["Cascos Atropelantes"] = {
385533,
392908,
},
["Auxílio de Celormu"] = {
385534,
385535,
},
["Salva Flamejante"] = {
385536,
385567,
385568,
448947,
448950,
448957,
448963,
1305865,
1310625,
},
["Tapionnuq Cuddles Kilpi [DND]"] = {
385550,
},
["Channel: Lava Ball (With Pool) (VISUAL HIGHER UP) [DNT]"] = {
385552,
},
["[DNT] Centaur Spirits Ultimate AI Aura"] = {
385554,
},
["Golpes de Força Eólica"] = {
385559,
385560,
},
["[DNT] Cancel Centaur Ultimate AI Aura"] = {
385562,
},
["Perto de Raszageth"] = {
385565,
},
["[DNT] Teera Repelling Wind AI Aura"] = {
385566,
},
["Prisões titânicas"] = {
385570,
},
["Subjugar Aprimorado"] = {
385571,
},
["Asa da Tormenta"] = {
385574,
388659,
388665,
388876,
471564,
471565,
},
["Orbe Antigo"] = {
385578,
385579,
385781,
},
["Pergaminho de Feitiço Ilusório: Vento Congelante"] = {
385584,
},
["Pergaminho de Feitiço Ilusório: Estouro Arcano"] = {
385585,
},
["Você é da Joalheria!"] = {
385586,
385593,
},
["Você é da Couraria!"] = {
385587,
385594,
},
["Você é da Mineração!"] = {
385588,
385595,
},
["Você é do Esfolamento!"] = {
385589,
385597,
},
["Você é da Alfaiataria!"] = {
385590,
385598,
},
["Você é do Herborismo!"] = {
385599,
},
["Sinalizador de Fogo"] = {
385602,
},
["Aprendiz Profissional"] = {
385614,
},
["Pergaminho de Feitiço Ilusório: Brisa Rodopiante"] = {
385615,
},
["20% dos Pontos de Vida"] = {
385617,
419973,
},
["Evocar Primevistas"] = {
385618,
385630,
},
["Evocar Lutador Primevista"] = {
385619,
},
["Evocar Lançador Primevista"] = {
385620,
},
["[DNT] A Gift for Miguel - Clean Up"] = {
385622,
385623,
},
["Eat a Marmoset [DNT]"] = {
385624,
},
["Auras do Resoluto"] = {
385633,
},
["PvP Flare Gun (DNT)"] = {
385637,
385642,
385647,
385653,
},
["Auras da Rápida Vingança"] = {
385639,
},
["Enemy Projection Visual (Cosmetic)"] = {
385640,
},
["[DNT/Unused] Present Jar"] = {
385654,
},
["O Dragão Dorme"] = {
385656,
},
["Threat Ping"] = {
385661,
},
["Graça de Ohn'ahra"] = {
385665,
},
["Cerveja Rejuvenescedora"] = {
385693,
},
["[DNT/Unused] Present Dagger"] = {
385694,
},
["Patrulheiro"] = {
385695,
},
["Estado de Fluxo"] = {
385696,
390148,
1246922,
1249540,
1331597,
},
["Crumbling Elemental [DNT]"] = {
385702,
412170,
},
["[DNT/Unused] Present Watering Can"] = {
385705,
},
["Criar Mapa: Thaldraszus"] = {
385708,
386308,
386311,
},
["Concentração Intensa"] = {
385709,
},
["Eco de Tempestade"] = {
385714,
},
["[DNT] Ping - Deathwing Dead"] = {
385715,
},
["Knockback Area Trigger Aura"] = {
385717,
},
["Espoliação Inclemente"] = {
385718,
470068,
470070,
},
["Bolsos Cheios"] = {
385720,
},
["Conjurar Petisco"] = {
385721,
},
["Tempestade Silente"] = {
385722,
385727,
},
["Barricada da Fé"] = {
385724,
385726,
},
["Forçar Lançamento de Abate de Chefe Elemental"] = {
385729,
},
["Evocar Petisco"] = {
385730,
},
["Aura de Abate de Chefe Elemental"] = {
385731,
},
["Kill Random Target"] = {
385733,
},
["Seta Vaporosa"] = {
385734,
391948,
},
["Garracéu Temperamental"] = {
385738,
},
["Abate Coordenado"] = {
385739,
389879,
},
["Estouro de Ovelhas"] = {
385740,
},
["[DNT] Flight Over - Murloc Hopper"] = {
385741,
},
["Vermelho de Fome"] = {
385743,
1253981,
},
["Cosmetic Lightning Beam"] = {
385744,
},
["[DNT] Cancel Summons - Murloc Hopper"] = {
385746,
},
["Always Malfunction (DNT)"] = {
385749,
},
["[DNT] Teleport Check - Murloc Hopper"] = {
385750,
},
["[DNT] Cancel Everything - Murloc Hopper"] = {
385751,
},
["Jogar Doce de Javali Conjurado"] = {
385760,
},
["Criar Mapa: Costa Desperta"] = {
385763,
386262,
386268,
391957,
},
["Aplicar Caleidoscópio Giroscópico"] = {
385766,
385768,
385770,
},
["Aplicar Pinhão de Propulsão de Projétil"] = {
385772,
385773,
},
["Furious Dragon Ping Djaradin"] = {
385780,
},
["Pelagem Embaraçada"] = {
385786,
385787,
},
["[DNT] Permanent Feign Death"] = {
385788,
},
["Gostosura Conjurada"] = {
385789,
},
["Scalecracker Bonus Objective [DNT]"] = {
385791,
},
["Evocar Emissor Precipitador Centralizado"] = {
385792,
},
["Channel: FlySitGround [DNT]"] = {
385801,
},
["Arco de Caça"] = {
385804,
391194,
391213,
391214,
391216,
391994,
},
["Redemoinho Violento"] = {
385805,
388046,
},
["Teste de jogo Teleporte para Valdrakken"] = {
385808,
388916,
},
["Evocar S.A.L.V.A.D.O.R."] = {
385809,
385968,
385969,
},
["Frenesi Atroz"] = {
385810,
},
["Talho Aéreo"] = {
385812,
},
["Doença e Sofrimento"] = {
385815,
},
["Pergaminho de Feitiço Ilusório: Feitiço de Amor"] = {
385822,
},
["Pergaminho de Feitiço Ilusório: Orbe Sombrio"] = {
385823,
},
["Explosão de Decomposição"] = {
385828,
423687,
423692,
423694,
},
["Substituir Exibição de Energia"] = {
385829,
},
["Send Event: Summon Mana Wyrm"] = {
385837,
},
["Captain Exposition Flavor [DNT]"] = {
385839,
},
["Bravura Arcana"] = {
385841,
},
["Demonstração de força"] = {
385842,
385843,
},
["Equalizador Arcano"] = {
385844,
385845,
385846,
385847,
397091,
},
["Peixe Lançado pelo Ar"] = {
385853,
},
["Extra Button [DNT]"] = {
385854,
},
["[DNT] Professions Onboarding Skip"] = {
385855,
},
["[DNT] Personality Quiz Drop Aura"] = {
385858,
},
["Feixes de Peixe"] = {
385859,
385861,
},
["Baiacu Explosivo Tóxico"] = {
385862,
},
["Tempestífice Alertado"] = {
385863,
385866,
385873,
},
["Baiacu Explosivo Arcano"] = {
385865,
},
["Bolha Turva"] = {
385867,
},
["Ataque dos Azmurlocs"] = {
385869,
385870,
},
["[DNT] Azmurloc Charge Called"] = {
385872,
},
["[DNT] Summon Azmurloc - 3a"] = {
385874,
},
["[DNT] Summon Azmurloc - 3b"] = {
385875,
},
["[DNT] Summon Azmurloc - 3c"] = {
385876,
},
["Pináculo Fraturado"] = {
385879,
},
["Weekly Blocker Aura [DNT]"] = {
385880,
},
["Ensinamentos da Colheita Negra"] = {
385881,
},
["Na Moita"] = {
385882,
},
["Manutenção"] = {
385883,
392331,
1227334,
1227335,
},
["Garra Transgressora do Tempo"] = {
385884,
},
["Rigidez Maciça"] = {
385888,
385890,
},
["Iniciado Agitado"] = {
385894,
385895,
385896,
},
["Devastação Terrana"] = {
385898,
385913,
},
["Kill Credit: Injured Whelp Interact"] = {
385900,
},
["[DNT] Summon Companions"] = {
385901,
},
["Coração Fraturado de Umbracrânio"] = {
385902,
432699,
},
["Enjoo do Cristal"] = {
385903,
433522,
433768,
433786,
},
["[DNT] Ready2HL Arms only"] = {
385904,
},
["Estilhaçar Cristais"] = {
385906,
},
["Seiva da Árvore"] = {
385908,
385932,
},
["Manter Tempestade de Chuva"] = {
385910,
},
["Muralha de Vento"] = {
385911,
},
["Manter Tempestade de Neve"] = {
385915,
},
["Pisada Tectônica"] = {
385916,
397219,
1228308,
},
["Eu e Mais Ninguém"] = {
385917,
},
["Grow and Image (DNT)"] = {
385918,
},
["Estrela Dançante"] = {
385919,
385921,
},
["Golias Distorcido"] = {
385920,
385922,
385927,
},
["[DNT] Murloc Pilot Attire"] = {
385924,
},
["Manter Tempestade de Areia"] = {
385926,
},
["Cinzas Cadentes"] = {
385928,
},
["Manter Cinzas Caindo"] = {
385929,
},
["Fishing (Chief Telemancer Oculeth + Portal) [DNT]"] = {
385933,
},
["[DNT] RP Chat Bubble"] = {
385934,
424930,
424932,
424933,
424934,
424935,
435271,
436403,
441339,
443296,
443849,
445182,
446157,
450122,
463787,
469216,
469217,
469218,
469219,
1223636,
1226496,
1226902,
1226992,
1227101,
1227169,
1231780,
1231985,
1232092,
1232455,
1232602,
1232656,
1232658,
1232977,
1233294,
1233648,
1233696,
1233816,
1238955,
1239291,
1243688,
1243730,
1243750,
1247302,
1249978,
1250017,
1250018,
1250030,
1250245,
1260895,
1260920,
1260924,
1260925,
1277478,
1277481,
1278075,
1278077,
1278080,
1278801,
1278988,
1279620,
1289318,
1295012,
},
["[DNT] Injured Kneeling"] = {
385935,
},
["[DNT] Apply Aura"] = {
385936,
388208,
433980,
439485,
440453,
},
["Viagem pelo Pórtico"] = {
385938,
386435,
392960,
},
["Escolta do Pato da Sorte"] = {
385941,
},
["Projectile Propulsion Pinion Windup (DNT)"] = {
385943,
},
["Spawn Chest Missile [DNT]"] = {
385944,
},
["Martelo de Pimenta"] = {
385945,
},
["Mrltrgglgl Flmrgle"] = {
385947,
385950,
},
["Barreira de Dissipação"] = {
385955,
},
["Portal para a Entrada da Câmara Lazúli"] = {
385961,
},
["Cosmetic - SitGround and WAGuard03 Breakable"] = {
385962,
},
["Cosmetic - Kneel and Channel - Green"] = {
385964,
},
["[DND] Telemantic Fishing"] = {
385967,
},
["Infusão: Gelo"] = {
385972,
},
["Adoecido pelo Meridiano"] = {
385973,
},
["Infectado pelo Meridiano"] = {
385975,
},
["Vórtice Trovejante"] = {
385978,
385980,
385986,
},
["Maldição das Eras"] = {
385979,
386078,
1290985,
},
["Infusão: Terra"] = {
385982,
},
["Infusão: Decomposição"] = {
385984,
},
["Infusão: Titânica"] = {
385985,
},
["Efusão Arcana"] = {
385987,
386177,
390321,
390324,
390486,
390489,
390499,
390501,
390505,
390509,
390525,
390527,
390564,
390566,
405266,
405268,
},
["[DNT]Strunraan's Tempest"] = {
385991,
387742,
},
["Bônus de Velocidade dos Cascos Atropeladores"] = {
385992,
},
["Ocular Reveladora"] = {
385993,
},
["Olho-do-dragão Revelador"] = {
385994,
385996,
},
["Ressonância Inexorável"] = {
386000,
386001,
386087,
433772,
},
["Contrarressonância"] = {
386002,
},
["Defesa Inexorável"] = {
386003,
433770,
},
["Evocar Guardakhan 2"] = {
386004,
},
["Evocar Guardakhan 3"] = {
386005,
},
["Trigger Self and Summons + Phase Shift"] = {
386006,
},
["Prancha de Surfe Gorloc"] = {
386010,
386048,
},
["Especialização em Escudo"] = {
386011,
},
["Evocar Borrasca"] = {
386015,
},
["Dispersão Violenta"] = {
386018,
386019,
386021,
},
["Borrasca Instável"] = {
386022,
},
["Defesas Duradouras"] = {
386027,
},
["Tubarão!!!"] = {
386036,
},
["Cancel Quest Auras [DNT]"] = {
386038,
},
["Kill Credit: Otter [DNT]"] = {
386044,
},
["Phase Disqualifier"] = {
386047,
},
["Infusão de Massa"] = {
386050,
},
["Combat Phase 2 Aura"] = {
386052,
},
["Dádiva da Criança"] = {
386054,
},
["[DNT] Summon Bronze Crystal Chunks - 4b"] = {
386055,
},
["S.A.V.I.O.R. Sass (DNT)"] = {
386062,
},
["[DNT] Maruuk Frightful Roar AI Aura"] = {
386064,
},
["Aura Kill [DNT]"] = {
386065,
},
["Ping de Evocações para Desaparecer"] = {
386069,
},
["Conjurar Comida de Dragão"] = {
386072,
},
["Investida com Escudo Aprimorado"] = {
386073,
},
["Channel: Storm to Targets [DNT]"] = {
386074,
},
["Storm Stunned [DNT]"] = {
386080,
},
["[DNT] Validate on Boat"] = {
386083,
},
["[DNT] Ballistae Kill Credit"] = {
386086,
},
["Bolinho de Dragão Conjurado"] = {
386089,
},
["Energia Expansora"] = {
386090,
},
["[DNT] Teera Stop Jumping AI Aura"] = {
386091,
},
["Ressonador Inexorável"] = {
386092,
432995,
433759,
},
["Pegar Patofogo"] = {
386094,
},
["Evocar Dente-de-titã Feroz Esquivo"] = {
386098,
},
["Evocar Lagarto Tempestuoso Esquivo"] = {
386099,
},
["Summon Expanding Bunny"] = {
386100,
},
["Marca da Harpia"] = {
386102,
386103,
},
["Tomo Perdido de Tyr"] = {
386104,
},
["Maldições de Debilidade"] = {
386105,
},
["Mod Scale +25% [DNT]"] = {
386109,
},
["Passada Malévola"] = {
386110,
},
["Pacto Vil"] = {
386113,
387432,
387437,
},
["Evocar Salamantra Aguafunda Esquiva"] = {
386114,
},
["Cajado da Pré-história"] = {
386115,
},
["Restrained - Radza (DNT)"] = {
386117,
},
["Primalist Binding Eagle [DNT]"] = {
386123,
},
["Sparring Aura: DragonSpit (from Victim) [DNT]"] = {
386140,
},
["Proto-whelp Torment Rabbit [DNT]"] = {
386142,
},
["Evocar Protocelesterror Esquivo"] = {
386143,
},
["Create Letter [DNT]"] = {
386145,
449299,
},
["Conjurar Comida em Massa"] = {
386146,
},
["Energia Devorada"] = {
386148,
},
["Evocar Vorquim Penedonte Esquivo"] = {
386151,
},
["Leitura de Runas"] = {
386161,
386169,
386171,
386189,
386190,
},
["Transferindo Arcana"] = {
386162,
},
["Evocar Penaflor Florescente Esquivo"] = {
386166,
},
["Feixe de Peixe"] = {
386167,
386339,
386557,
},
["Pujar Espírito"] = {
386170,
},
["Bombas de Mana"] = {
386173,
},
["Treinamento de Aniquilano"] = {
386174,
386176,
},
["Ídolo dos Cascos Atropelantes"] = {
386175,
},
["Substituição de Área"] = {
386183,
},
["[DNT]Dapper"] = {
386184,
387454,
424711,
},
["Conhecimento Demoníaco"] = {
386185,
},
["[DNT] Tell Summoner to Shoot Bird"] = {
386186,
},
["Eagle Bound By Primalist [DNT]"] = {
386191,
},
["Receptáculo Aberto"] = {
386193,
},
["Tiro Rápido do Rosarães"] = {
386197,
},
["Vileza e Aço"] = {
386200,
},
["Mana Corrompido"] = {
386201,
},
["Eagle Free of Primalist [DNT]"] = {
386205,
},
["Moer em Incenso"] = {
386212,
},
["Rochafurna"] = {
386215,
},
["[DNT] Answer Correct"] = {
386218,
},
["Sobreposição de Poder"] = {
386220,
387592,
389103,
},
["Tormented [DNT]"] = {
386221,
},
["Clava Relampejante"] = {
386227,
386228,
},
["Extração Primeva: Fogo"] = {
386230,
},
["Crossing Fate - Quest Launch [DNT]"] = {
386231,
},
["Rugido Trovejante - TESTE"] = {
386235,
},
["2h Combat Ready - Quest Vis (DNT)"] = {
386236,
},
["Carrying Slyvern Kits [DNT]"] = {
386238,
},
["It's Just A Coin, What Could it Cost? - Quest Launch [DNT]"] = {
386241,
},
["Evocar Porta-almas"] = {
386244,
386256,
1264329,
},
["Limpeza da Concha"] = {
386249,
},
["Rochafurna Libertado"] = {
386250,
},
["Treinamento Shikaar"] = {
386257,
},
["Aljava de Foguetes Completamente Seguros"] = {
386260,
386299,
386305,
},
["Baluarte da Tormenta"] = {
386263,
386287,
},
["Combustão d'Alma"] = {
386265,
},
["Aparas de Peixe Salgado"] = {
386267,
386278,
},
["Míssil do Foguete Completamente Seguro"] = {
386271,
386298,
386302,
},
["Ira Titânica"] = {
386272,
397870,
},
["[DNT] Honey Plum Visual (LQM)"] = {
386280,
},
["[DNT] Summon Honey Plum"] = {
386281,
386314,
},
["Kit Auras Removed [DNT]"] = {
386282,
},
["Catalisar"] = {
386283,
399241,
},
["Poder do Campeão"] = {
386284,
386286,
},
["Slyvern Kit Jump [DNT]"] = {
386288,
},
["Convocação Fulgurante"] = {
386289,
386291,
},
["[DNT] Releasing"] = {
386290,
},
["Impacto do Foguete Completamente Seguro"] = {
386296,
386297,
386301,
},
["Criar Mapa: Vasta Lazúli"] = {
386300,
386303,
386307,
},
["Bênção de Merithra"] = {
386304,
386326,
394704,
1256577,
1256579,
1256581,
1256682,
1256688,
1256689,
},
["Explosão Barreira"] = {
386310,
},
["Barreira Explosiva"] = {
386312,
400977,
400978,
400979,
400980,
},
["Curiosidade Felina"] = {
386318,
395172,
},
["Rajadas Turbilhantes"] = {
386319,
},
["[DNT] Cancel Blessing of Merithra"] = {
386321,
},
["Tiro \"Certo\""] = {
386325,
},
["Baluarte do Campeão"] = {
386328,
},
["Ilusão da Areia"] = {
386334,
},
["Hit Self With Fruit [DNT]"] = {
386343,
},
["Revealed [DNT]"] = {
386345,
},
["Legado Ônix"] = {
386348,
},
["[DNT] Collect Honey Plum"] = {
386351,
},
["Iridescência: Vermelha"] = {
386353,
},
["Convocação Estremecente"] = {
386354,
386370,
},
["Vertex Color Black (100%) [DNT]"] = {
386359,
},
["Polymorphic Encyclopedia Cosmetic"] = {
386362,
393779,
},
["Channel: Read Floating Book (Dragon) Inherits Effects [DNT]"] = {
386369,
},
["Ilusão Arcana"] = {
386372,
},
["Escolha do 4ª Poder de Arcana Selvagem"] = {
386373,
},
["Fulminação!"] = {
386374,
},
["Convocação Tempestuosa"] = {
386375,
386376,
},
["Gerar Buraco de Serpe"] = {
386379,
},
["Surfar a Onda"] = {
386382,
},
["Portal para Qualquer Lugar"] = {
386384,
},
["Portal para a Costa Desperta"] = {
386385,
393331,
393335,
},
["Portal para a Chapada Ohn'ahrana"] = {
386386,
},
["Portal para a Vasta Lazúli"] = {
386387,
},
["Portal para Thaldraszus"] = {
386388,
},
["Portal para Região Ativa"] = {
386390,
},
["Morte da Ilusão da Areia"] = {
386391,
},
["Fishing (Mysterious Fisher Pole + Default  Bobber) [DNT]"] = {
386392,
},
["Olhos do Inquisidor"] = {
386393,
386396,
},
["Veterano com Cicatrizes de Batalha"] = {
386394,
386397,
456447,
457965,
457966,
},
["Destruir Item: Receptáculo de Arcana Energizado"] = {
386395,
},
["Iridescência: Azul"] = {
386399,
399370,
},
["Dragonwhelp Carry Dragonfruit [DNT]"] = {
386406,
},
["Dragonwhelp Wear Hat: Explorer's League [DNT]"] = {
386407,
},
["Pimenta Derretida"] = {
386412,
},
["Peixe Apimentado"] = {
386413,
386420,
},
["Algas Variadas"] = {
386414,
386421,
},
["Naco de Banha"] = {
386415,
386422,
},
["Chá Famoso de Napa"] = {
386416,
386423,
},
["Leite de Orca Pelando"] = {
386417,
386424,
},
["Anchooovas"] = {
386418,
386425,
},
["Osso de Leviatã Minúsculo"] = {
386419,
386426,
},
["[DNT] Teera Energize"] = {
386428,
},
["[DNT] Maruuk Energize"] = {
386429,
},
["Preparando a estação"] = {
386430,
},
["[DNT] Centaur Spirits Max Energy Aura"] = {
386431,
},
["Seleção de Habilidade de Granyth"] = {
386432,
},
["Aura da Canção do Vento"] = {
386433,
},
["Rastreamento de Balista"] = {
386434,
},
["Convocação Glacial"] = {
386440,
386661,
},
["Banquete da Comunidade"] = {
386441,
},
["Avanço Magmático"] = {
386443,
},
["Ballista Bolt VFX [DNT]"] = {
386450,
},
["Protosserpe Ninhálgida"] = {
386452,
},
["Teleporte do Gerador de Buraco de Serpe"] = {
386453,
},
["Carregando Ameixas-do-mel"] = {
386458,
},
["[DNT] Spawn Honey Plum Randomly Nearby"] = {
386472,
},
["Surto Primordial"] = {
386474,
387622,
396484,
408686,
},
["Força Extra"] = {
386480,
386483,
},
["Dedo Furado!"] = {
386481,
},
["KC: Destroy Totem Placed [DNT]"] = {
386484,
},
["Pórticos Antigos"] = {
386485,
},
["Kill Credit: Repair the Statue"] = {
386487,
},
["Administração de Medicamento"] = {
386489,
},
["Centelhas Arcanas"] = {
386492,
},
["Sorte Grande Arcana"] = {
386494,
},
["Mira com a Balista"] = {
386496,
},
["Baralho do Destino"] = {
386497,
},
["Grande Kinook"] = {
386505,
},
["10.0 - FX Test -  Breath MaxA"] = {
386506,
},
["Maestro Pato Mecânico"] = {
386508,
},
["Destroy Wagon [DNT]"] = {
386512,
},
["Arcana Crítica"] = {
386513,
},
["Consumição Arcana"] = {
386515,
386516,
},
["[DNT] Interrupt Immunity"] = {
386517,
},
["Chega!"] = {
386518,
386520,
},
["[DNT] Ch 4 - Combat Phase Aura Negate"] = {
386519,
},
["Orquestrião do Maestro Pato"] = {
386522,
},
["[DNT] EAB Add"] = {
386524,
},
["Pisão Nulo"] = {
386526,
386536,
},
["Fractalizador de Matéria Fatídico"] = {
386528,
},
["[DNT] Change Companion Color"] = {
386529,
},
["Lança Mata-dragões"] = {
386530,
386538,
},
["[DNT] EAB Area Trigger"] = {
386531,
},
["Ruína Desperta"] = {
386546,
386549,
},
["[DNT] Frost Shield"] = {
386550,
},
["[DNT] Summon Teera Vehicle"] = {
386552,
},
["Aura de Rocha"] = {
386554,
},
["Portal Relampejante"] = {
386555,
},
["Ascensão da Tempestade"] = {
386558,
},
["Montando Taivan"] = {
386560,
},
["Aplicar Botão do Arpão"] = {
386573,
},
["Opção de Essência Arcana"] = {
386574,
},
["Traco"] = {
386575,
},
["[DNT] Reaching Enflightenment"] = {
386576,
392965,
},
["Treinamento Concluído"] = {
386578,
389616,
},
["Remover Botão do Arpão"] = {
386580,
},
["[DNT] Get out of the Pot"] = {
386590,
386591,
386938,
},
["[DNT] Teera Exit Vehicle Spell"] = {
386592,
},
["Amuleto de Penas de Cinza"] = {
386599,
386605,
},
["Convocar Sincelo"] = {
386602,
},
["Bzzzzt"] = {
386607,
},
["Primalist Binding Ohn'ahra [DNT]"] = {
386616,
},
["Pacto Desesperado"] = {
386619,
},
["Pena de Cinza"] = {
386622,
},
["Geada do Despertar"] = {
386623,
386624,
},
["Granizo Frio"] = {
386625,
},
["Cosmetic: Slow Fly (20%) [DNT]"] = {
386626,
},
["Pendurada"] = {
386628,
},
["Challenge Defender [DNT]"] = {
386629,
},
["Evocar Totem de Purificação"] = {
386636,
},
["Keep Totem Handy [DND]"] = {
386637,
412503,
},
["Pergaminho de Feitiço Ilusório: Aquatorrente"] = {
386638,
},
["Cadáver Purificado"] = {
386639,
},
["Turning the Wheel - Quest Launch [DNT]"] = {
386641,
},
["Fate's Finale - Quest Launch [DNT]"] = {
386642,
},
["Discard Totem [DND]"] = {
386643,
},
["Banimento Maior"] = {
386651,
},
["Acordo Sombrio"] = {
386659,
},
["Fissura Irrompente"] = {
386660,
394154,
439021,
},
["Pegar Aura de Veículo"] = {
386663,
},
["Linfa dos Demônios"] = {
386664,
},
["Faz-tudo: Amplificador de Polaridade"] = {
386667,
},
["[DNT]Centaur Spirits Fight Area Visual"] = {
386668,
},
["Surto Atmosférico"] = {
386669,
386673,
386706,
},
["Granada de Graxa Taca-fácil"] = {
386670,
387903,
392614,
392615,
},
["Manter Polaridade"] = {
386674,
},
["Cronoprojétil"] = {
386675,
},
["Fishing (Abu'Gar Pole + Boat Bobber) [DNT]"] = {
386676,
},
["Positivamente Carregado"] = {
386677,
406900,
},
["Ativar Ímã"] = {
386681,
},
["[DNT]Lord Basilton Summon Zone Aura Version"] = {
386683,
},
["[DNT]Lord Basilton Guardian Zone Aura Version"] = {
386684,
},
["Doações Recorrentes"] = {
386686,
},
["Unidade Shikaar"] = {
386687,
},
["Pacto de Glutonaria"] = {
386689,
},
["[DNT] Trade Duck for Orchestrion"] = {
386695,
},
["Gelo Avassalador"] = {
386700,
1291706,
},
["[DNT] 10FX Ice Beam"] = {
386703,
},
["Convocação Primeva"] = {
386707,
386755,
386766,
386774,
386824,
396480,
396491,
396498,
396505,
},
["Fire Wall [DNT]"] = {
386710,
},
["Cabeça de Bagre"] = {
386717,
386764,
},
["Petisco Energético"] = {
386725,
},
["[DNT] 10FX Ice Beam -> STATE_OMNI"] = {
386727,
},
["Alimentar Petisco"] = {
386728,
},
["Petisco de Carne"] = {
386729,
},
["Poder descontrolado"] = {
386735,
},
["Wounded Centaur [DNT]"] = {
386736,
},
["Hiperimpacto"] = {
386737,
386808,
},
["Aura da Lontrinha"] = {
386740,
},
["Ventos Polares"] = {
386741,
386743,
},
["[DNT] Summon Rift - 5a - Arakkoa"] = {
386742,
},
["Carne de Peixe"] = {
386750,
386767,
},
["[DNT] Summon Rift - 1c - Quillboar"] = {
386751,
},
["[DNT] Summon Rift - 5b - Arakkoa + Timeling"] = {
386753,
},
["Corpo de Peixe"] = {
386758,
386769,
},
["Frio Congelante"] = {
386763,
386770,
394255,
431772,
1313391,
1313393,
1313395,
},
["Mascote Brutamontes Couraça-de-cristal"] = {
386772,
},
["[DNT] Spawn Kazoo Orchestrion"] = {
386779,
},
["Carregar Lontra Desidratada"] = {
386780,
},
["Cristal Detonador"] = {
386783,
},
["Soltar Filhote de Lontruk Desidratado"] = {
386784,
386788,
},
["Encolhendo-se de Medo"] = {
386785,
},
["Soltar Filhote de Lontruk Hidratado"] = {
386789,
},
["A.C.T."] = {
386793,
},
["Transferência Primeva"] = {
386795,
},
["Channel: Carry Explorers League Supplies (Crate,Barrel,Jug,Scrolls) [DNT]"] = {
386797,
},
["Covardia Contagiosa"] = {
386798,
386799,
386800,
},
["Força das Montanhas"] = {
386801,
},
["50% dos pontos de vida"] = {
386804,
},
["Carona para o Filhote"] = {
386805,
},
["Aceleração Nitrosa Turbinada"] = {
386806,
},
["Pontas de Aço Penitente"] = {
386818,
388293,
388294,
388400,
},
["Queda Livre"] = {
386819,
424277,
},
["Visalma Fraturada"] = {
386820,
388297,
388299,
388388,
388403,
388414,
},
["Empunhadura da Rainha Condenada"] = {
386821,
388285,
388390,
388391,
388408,
388415,
},
["Acompanhar Zorig"] = {
386822,
},
["Barreiras de Energia"] = {
386827,
386828,
},
["Event [DNT]"] = {
386829,
386830,
},
["[DNT]Assisting"] = {
386832,
},
["Channel: Hammer Molten Ore in Tongs (DWARF MALE) [DNT]"] = {
386834,
},
["Desafio do Carneiro"] = {
386846,
},
["Net Placed Controller [DNT]"] = {
386847,
},
["Assinatura de Quebramundo"] = {
386848,
},
["[DNT] Talking Head Conversation 1"] = {
386851,
},
["[DNT] Talking Head Conversation 2"] = {
386852,
},
["[DNT] Talking Head Conversation 3"] = {
386853,
},
["[DNT] Talking Head Conversation 4"] = {
386854,
},
["[DNT] Talking Head Conversation 5"] = {
386856,
},
["[DNT] Talking Head Conversation 6"] = {
386857,
},
["Work on Molten Ore (Dwarf Male) [DNT]"] = {
386863,
386926,
386935,
386939,
419565,
1217587,
},
["Lacaio Irascível"] = {
386864,
},
["Suco de Veneno"] = {
386866,
387348,
393859,
393861,
},
["Resiliência Vil"] = {
386869,
},
["Ajudante Brutal"] = {
386870,
},
["[DNT] Necromancy Cosmetic Aura"] = {
386871,
386882,
},
["Ganho de Energia Passivo"] = {
386873,
387593,
},
["Sugamana"] = {
386886,
386892,
},
["Mangangá Dorsálgido"] = {
386888,
386893,
},
["Grungo"] = {
386889,
386894,
},
["Peixe-clava"] = {
386890,
386895,
},
["Blênio Lakkamuk"] = {
386891,
386896,
},
["Desbloquear Rede Extra"] = {
386897,
},
["Net 04 Timer Aura [DNT]"] = {
386904,
},
["Esvaziar Caixa"] = {
386906,
},
["Sim, Chef!"] = {
386907,
386908,
},
["Chutar Pedra"] = {
386909,
},
["Nuvem de Torrente de Tempestade"] = {
386912,
},
["Totens de Torrente de Tempestade"] = {
386915,
},
["Raio Furioso"] = {
386918,
386919,
386920,
},
["Corrupção Agonizante"] = {
386922,
},
["Channel: Work on Molten Ore (Dwarf Male) [DNT]"] = {
386924,
},
["[DNT] Play Kazoo Song"] = {
386925,
},
["Mexa a panela"] = {
386933,
386934,
},
["Desbloqueio"] = {
386936,
},
["Barril e Bigorna"] = {
386937,
},
["[DNT] Bakar Pet"] = {
386944,
},
["Cerveja da Abundância"] = {
386949,
},
["Pulo do Pato"] = {
386955,
387030,
},
["Gratidão do Vento"] = {
386960,
386961,
},
["Cruzado Sagrado"] = {
386967,
403665,
},
["Cancelar Comandante Taivan"] = {
386970,
},
["Seta Fenecente"] = {
386976,
},
["[DNT] Impact"] = {
386983,
1321838,
},
["Amigo do Vento"] = {
386984,
},
["Pedrico"] = {
386985,
},
["Cosmetic - Holding a Tiny Stick"] = {
386987,
},
["Pressão de Vapor!"] = {
386989,
387008,
387451,
},
["Pressão da Água!"] = {
386990,
387163,
387507,
},
["Cuspir Magma"] = {
386991,
392283,
},
["Cancel Aura - upon quest abandon [DNT]"] = {
386996,
},
["Pacto da Mãe dos Diabretes"] = {
387001,
387003,
387005,
387032,
387541,
},
["Cuspe de Decomposição"] = {
387006,
},
["Cosmetic - Throw Stick [DNT]"] = {
387007,
},
["Pulso de Detecção de Jogador"] = {
387010,
414911,
417451,
430364,
461768,
1216234,
},
["[DNT] Area Trigger - Flavor Conversation Template"] = {
387015,
},
["Ceifa Sombria"] = {
387016,
387018,
1257052,
1257056,
1257065,
1270426,
},
["Atração do Centauro"] = {
387020,
},
["Feixe de Atração do Centauro"] = {
387031,
},
["[DNT] Awakened"] = {
387033,
},
["[DNT] Area Trigger - Flavor Conversation - Gelikyr Post - Flight Master"] = {
387034,
},
["Giro Ardente"] = {
387037,
},
["Fúria dos Nokhid"] = {
387039,
389947,
},
["Pacto de Aniquilan"] = {
387042,
1270693,
},
["Tremeluzir Fervente"] = {
387044,
},
["Malevolência de Aniquilan"] = {
387048,
},
["Soltando Dragonetes"] = {
387051,
},
["Carregar Potro"] = {
387053,
},
["Janta de Caranguejo"] = {
387054,
},
["Mob Channel[DNT]"] = {
387055,
},
["Queda do Potro"] = {
387057,
},
["Pacto dos Eredares"] = {
387061,
387062,
1270695,
},
["Saco de Ventos Furiosos"] = {
387068,
387094,
387117,
388239,
},
["Liderança Encorajadora"] = {
387069,
},
["Abraço das Chamas"] = {
387072,
},
["Liderança Rígida"] = {
387074,
},
["Crescente Atormentado"] = {
387075,
387077,
387079,
},
["Liderança"] = {
387076,
},
["Desenho do Grão-bruxo"] = {
387084,
},
["Imolação Aprimorada"] = {
387093,
},
["Pisotear Ermitão Cascamargo"] = {
387104,
},
["Aura de Ermitão Cascamargo"] = {
387105,
},
["[DNT] Supplies Destroyed"] = {
387107,
1272250,
},
["Evocar Piloto"] = {
387114,
},
["Evocação Jateante"] = {
387115,
},
["Evocar Pedaços"] = {
387116,
},
["Iniciar Diálogo, 1A e 1B Concluídos"] = {
387119,
408249,
},
["Iniciar Diálogo, 1A e 1B Aceitos"] = {
387120,
},
["Barreira Conjurada"] = {
387122,
},
["Golpe Trovejante"] = {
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
["[DNT] Instakill Rider"] = {
387126,
},
["[DNT] Teera Weapon Visual"] = {
387128,
},
["[DNT] Maruuk Weapon Visual"] = {
387129,
},
["Evocar Tropa da Lança"] = {
387131,
387132,
387133,
},
["Atum Barbatana-da-geada Podre"] = {
387136,
},
["Feixe Pesado em Movimento"] = {
387137,
},
["Cancelar Destroços Pesados Moventes"] = {
387138,
},
["Feixe em Movimento"] = {
387139,
},
["Cronotrama Trançada"] = {
387140,
393818,
393993,
},
["Instante no Tempo"] = {
387141,
},
["Aço liberado"] = {
387142,
},
["Sobrecarga Totêmica"] = {
387145,
387146,
387147,
387148,
},
["Devastador Gélido"] = {
387151,
387152,
},
["Reduzir a Cinzas"] = {
387153,
387154,
446663,
},
["Mestre Ritualista"] = {
387165,
},
["Fogo Demoníaco Ardente"] = {
387166,
},
["Dádiva dos Pactos"] = {
387168,
387169,
},
["Legado Empíreo"] = {
387170,
387178,
387441,
1241358,
},
["Brasas Diabólicas"] = {
387173,
},
["Steamy [DNT]"] = {
387175,
},
["Soltar Zapo-de-chifre Exausto"] = {
387182,
},
["Rolar Zapo-de-chifre"] = {
387183,
},
["Golpe Decrescente"] = {
387186,
},
["Surfabolha"] = {
387188,
},
["[DNT] Bone Piles Visual"] = {
387190,
},
["Ataque Aprisionante"] = {
387192,
},
["Entalhe do Vento"] = {
387193,
387194,
},
["Ira do Algoz"] = {
387196,
1265570,
1265575,
},
["[DNT] Brazier Visual"] = {
387197,
},
["Bênção Grandiosa"] = {
387198,
},
["Tormenta de Strunraan"] = {
387199,
},
["Faísca de Selvageria"] = {
387201,
},
["Despertar Intenso"] = {
387202,
},
["[DNT] Self Heal 100%"] = {
387203,
1224515,
},
["Evocação de Pinga"] = {
387204,
},
["Rasgo com Bico"] = {
387205,
},
["Esfregada"] = {
387206,
389052,
},
["[DNT] Necro Ash Visual"] = {
387213,
},
["[DNT] Area Trigger - Flavor Conversation - Gelikyr Post - Inn - Expedition Trio"] = {
387214,
},
["[DNT] Hidden Damage Reduction"] = {
387215,
},
["Choque Aquoso"] = {
387216,
468661,
468723,
468741,
},
["Andar com o Boi"] = {
387219,
},
["Aceleração Bronze"] = {
387222,
},
["Retroceder Ferimento"] = {
387224,
391542,
394806,
},
["Fortitude Primeva"] = {
387225,
},
["Enviar Ping a Comentário"] = {
387226,
},
["Fluidez do Movimento"] = {
387230,
},
["Armadurado do Granizo"] = {
387231,
},
["Seta Onírica"] = {
387232,
397300,
419520,
419521,
425290,
425291,
1251266,
},
["Crescimento da Espora"] = {
387236,
391837,
},
["Passo Gracioso"] = {
387240,
},
["Apply Visual Until Canceled"] = {
387242,
},
["Mrgl Grgl"] = {
387243,
},
["Vitalidade Roubada"] = {
387250,
387260,
},
["Convocar Tsunami"] = {
387253,
},
["Saída Graciosa"] = {
387254,
387256,
},
["Quebrando o Gelo..."] = {
387258,
},
["Erupção Fenecida"] = {
387264,
454588,
},
["Armas Naturais"] = {
387267,
},
["Legado de Gelarra"] = {
387270,
},
["Tauren Female - Holding Duck [DNT]"] = {
387272,
},
["Visionário Malévolo"] = {
387273,
453233,
},
["Throw Infused Egg [DNT]"] = {
387274,
},
["Caos Encarnado"] = {
387275,
},
["Aplicar Molinete no Botão"] = {
387292,
1263606,
},
["Alma Assombrada"] = {
387301,
387310,
},
["Jogar Núcleo Elemental"] = {
387309,
},
["Catador de Tecido Dracônico das Ilhas do Dragão"] = {
387313,
},
["Fogo Carmesim"] = {
387315,
},
["Calor Rubi"] = {
387316,
391896,
},
["Estado de Foco"] = {
387336,
},
["Escudo Tectônico"] = {
387337,
389779,
390979,
},
["Golpe Esbordoante"] = {
387341,
387344,
},
["Espeto Tectônico"] = {
387343,
398012,
},
["Diabretes do Vínculo Sanguíneo"] = {
387349,
},
["Chama Carmesim"] = {
387352,
394275,
},
["Turn-In Ping Summons [DNT]"] = {
387358,
},
["Carne para a Sopa"] = {
387361,
387367,
387370,
},
["Glóbulo Imbuído"] = {
387362,
387363,
387466,
387469,
387472,
387474,
},
["[DNT] Meat Explosion"] = {
387364,
387365,
404312,
},
["[DNT] Gravelord Safety Area Visual"] = {
387372,
},
["[DNT] Maruuk RP Visual"] = {
387374,
},
["Cabeça de Arpão de Serevita"] = {
387375,
},
["[DNT] Teera RP Visual"] = {
387376,
},
["[DNT] Cancel Aura - Time Traveling"] = {
387378,
},
["[DNT] Cancel Aura - Cooling Off"] = {
387380,
},
["Pedra Derretida"] = {
387388,
389423,
},
["[DNT] Gracus' Children"] = {
387389,
},
["Autolevel up to 68 (DNT)"] = {
387404,
},
["Lançamento Reverso de Guiar Veículo do Dragonete Faminto"] = {
387405,
},
["Terra em Erupção"] = {
387410,
395056,
395057,
428092,
428094,
428100,
},
["Salva de Setas da Morte"] = {
387411,
387412,
455839,
},
["[DNT] Sewing Hat"] = {
387415,
},
["Buff Clearer [DNT]"] = {
387421,
},
["Despertar Espíritos"] = {
387428,
387438,
},
["Força das Ilhas"] = {
387433,
},
["Água Cadente"] = {
387442,
},
["[DNT] Ping Soldiers to Final Locations"] = {
387443,
},
["[DND] Balloon Control"] = {
387444,
},
["Chefe da Gangue dos Diabretes"] = {
387445,
387458,
1250768,
1250772,
},
["[DNT]Falling Water - Targeting"] = {
387446,
},
["A.S.S.E.N.T.O."] = {
387447,
},
["Relembrar História"] = {
387448,
387449,
387453,
387498,
},
["[DNT] Summon Falling Water"] = {
387450,
387470,
},
["Isca Tempestuosa Versátil"] = {
387459,
387460,
387461,
},
["Dentões Afiados"] = {
387473,
},
["Canazes da Guerra"] = {
387488,
},
["Teleport to Safe Loc (DNT)"] = {
387489,
387499,
387505,
},
["Armamentos Antoranos"] = {
387494,
387496,
1250921,
1251000,
},
["Protocolo de Defesa"] = {
387497,
},
["Puxar Intestinos"] = {
387500,
},
["Feixe de Puxar Intestinos"] = {
387503,
},
["Rajada Bofeteante"] = {
387504,
454687,
},
["Peixe para a Sopa"] = {
387511,
387514,
387515,
387516,
387517,
387518,
},
["Chuva de Carne"] = {
387513,
},
["[DNT] Otter on Head"] = {
387519,
},
["Retornar ao Livro"] = {
387523,
392557,
},
["Vontade de Ner'zhul"] = {
387526,
421970,
},
["Spell [DNT]"] = {
387527,
388493,
399723,
399724,
399725,
399726,
401511,
463930,
1223232,
1223245,
1225379,
1225663,
1226510,
1226513,
1226514,
1226522,
1226523,
1226524,
1226526,
1226540,
1226629,
1226631,
},
["Pelego Reflexivo"] = {
387528,
387529,
},
["Bathoras makes potion [DNT]"] = {
387531,
},
["Bathoras holding potion [DNT]"] = {
387532,
},
["Kolgar holding gem [DNT]"] = {
387533,
391418,
},
["Terra Animada"] = {
387534,
},
["[DNT]Summon Meat"] = {
387536,
416188,
420228,
},
["Comando Infernal"] = {
387549,
387552,
},
["Despertar Violento"] = {
387550,
387553,
387558,
397213,
},
["Territorial"] = {
387554,
473066,
473096,
473110,
},
["Waterbolt: Target Selector [DNT]"] = {
387555,
},
["Glóbulos Imbuídos"] = {
387559,
388610,
388619,
},
["Esfrega"] = {
387562,
},
["Vapores Místicos"] = {
387564,
},
["Dilúvio Focalizado"] = {
387571,
},
["Entalhador Qalashi"] = {
387572,
},
["Usar Girocóptero Goblínico"] = {
387575,
387577,
},
["Ambição de Gul'dan"] = {
387578,
387590,
},
["Give Earned Week 1 Credit"] = {
387586,
},
["Dummy ping - pings shrine invis bunny to start precast vfx [DNT]"] = {
387591,
},
["Cabo de Arpão de Ferrárbol Reforçado"] = {
387594,
},
["Erupção Necrótica"] = {
387608,
387609,
387610,
387611,
387612,
395032,
474084,
474085,
474087,
474152,
1216242,
1225377,
},
["Cântico dos Mortos"] = {
387614,
396376,
},
["Abraço dos Mortos"] = {
387615,
387616,
1252586,
1252631,
},
["Bênção dos Pactos"] = {
387617,
},
["Vento Putrefato"] = {
387629,
436841,
},
["Queimadura Anímica: Drenar Vida"] = {
387630,
394810,
},
["Inspirar Assombro"] = {
387631,
},
["Queimadura Anímica: Círculo Demoníaco"] = {
387633,
},
["Queimadura Anímica: Pedra de Vida"] = {
387636,
},
["Veredito Selado"] = {
387640,
387643,
},
["Queimadura Anímica: Funil de Vida"] = {
387641,
419000,
419050,
},
["[DNT] Tuskarr Rescue Event - 001"] = {
387649,
},
["[DNT] Tuskarr Rescue Event - 002"] = {
387650,
},
["[DNT] Tuskarr Rescue Event - 003"] = {
387651,
},
["Sobrecarga de Magia Fervorosa"] = {
387653,
},
["Salto Quebraterra"] = {
387659,
387675,
387681,
387720,
387737,
393807,
},
["Manto das Muitas Faces"] = {
387661,
395130,
},
["[DND] Air Elemental Channel Audio"] = {
387662,
},
["[DNT] Tuskarr Rescue Event - 004"] = {
387663,
},
["Fingir de Morto Permanente (Poça de Sangue Negro Grande, sem anim)"] = {
387665,
},
["Kitten Time Bubble [DNT]"] = {
387666,
},
["Terra Volátil"] = {
387668,
387684,
},
["Insígnia do Caçador da Tempestade"] = {
387671,
},
["[DNT] Cancel Caravan 1"] = {
387676,
393080,
},
["Flrgl Sprgl"] = {
387677,
},
["Caçada do Dragoneiro"] = {
387678,
388339,
},
["Anotações do Estudo da Granada de Graxa Taca-fácil"] = {
387679,
},
["Misdirection [DNT]"] = {
387682,
},
["Entusiasta da Corrida de Bronze"] = {
387685,
},
["Feitiço da Obscuridade de Stéria"] = {
387686,
},
["[DNT] Blubberwall's Fury"] = {
387687,
},
["[DNT] Blubberwall's Charge"] = {
387688,
},
["Anotações do Estudo da Carga de Desconstrução Primeva Taca-fácil"] = {
387689,
},
["Confluência Elemental Instável"] = {
387690,
387767,
387790,
387863,
387865,
387866,
387874,
387876,
387877,
388037,
388242,
},
["Anotações do Estudo do Deslocador Gravitacional Taca-fácil"] = {
387692,
},
["Raio Eletromagnético 2000"] = {
387694,
388054,
},
["Bandeira"] = {
387695,
},
["Kneel [DNT]"] = {
387700,
},
["Say To Player [DNT]"] = {
387701,
387702,
390476,
},
["Centaur Use Sitting [DNT]"] = {
387704,
},
["[DNT] Cancel Caravan 2"] = {
387705,
393081,
},
["[DNT] Cancel Caravan 3"] = {
387706,
393082,
},
["Beber Taça de Dragão"] = {
387707,
},
["Ira de Tyr"] = {
387708,
387711,
387714,
387717,
387858,
387900,
400459,
1248710,
1248718,
1248721,
1272484,
1276831,
},
["[DNT] Treemouth defeated"] = {
387709,
},
["Carregando Trinchador"] = {
387710,
},
["[DNT] Gutshot defeated"] = {
387712,
},
["[DNT] Three bosses defeated"] = {
387713,
},
["Isso Vai Doer"] = {
387718,
},
["Soprando"] = {
387724,
387731,
},
["Muco Escorregadio"] = {
387729,
},
["Ping Duckling Summons Universal (This One Works) [DNT]"] = {
387733,
},
["Barragem Tectônica"] = {
387734,
388393,
388396,
},
["Lançamento Reverso de Montaria Assento 1 - Resgatar Centauro 1"] = {
387735,
},
["Eagle VFX [DNT]"] = {
387741,
},
["Chamar Taivan"] = {
387744,
},
["Ping sheep and summon dog - player uses whistle [DNT]"] = {
387745,
},
["Lava Emerge [DNT]"] = {
387747,
},
["[DNT] Cause a Hearth Cast"] = {
387751,
},
["Kill Credit: Historical Event"] = {
387753,
},
["Fúria do Banharal"] = {
387754,
387756,
},
["[DNT] Player Catch Fire - Area Trigger"] = {
387757,
},
["Panaceia"] = {
387761,
387763,
},
["Combat Phase 1 Aura"] = {
387771,
},
["[DNT] I Am Beam"] = {
387772,
},
["Ativando Localizador de Artefatos"] = {
387773,
},
["[DND] Jump Credit"] = {
387774,
},
["[DNT] Talk to Freshscale: Random Response"] = {
387776,
},
["Comando da Luz"] = {
387781,
},
["Barricada de Gnoll"] = {
387783,
},
["Whirlpool Visual Spell [DNT]"] = {
387785,
},
["Magia Regenerativa"] = {
387787,
},
["Páginas Errantes"] = {
387789,
387799,
},
["Vislumbre Divino"] = {
387805,
},
["Respingos!"] = {
387806,
387809,
},
["Manipulação Temporal"] = {
387807,
},
["Pedregulhos Massivos"] = {
387811,
387813,
387822,
387850,
387856,
},
["Timing Aura [DNT]"] = {
387816,
387817,
387818,
387819,
387820,
},
["Arma Vilinfusa"] = {
387824,
},
["Borrifo de Cisão"] = {
387826,
},
["Patuá de Osso de Peixe Voador"] = {
387827,
},
["Rede de Pesca Iskaarana"] = {
387828,
},
["Destroy Item if Item Cast [DND]"] = {
387829,
},
["Controlador de Energia Maruuk"] = {
387830,
},
["Arpão Iskaarano"] = {
387831,
},
["Machado de Gelo Iskaarano"] = {
387832,
},
["Bracelete de Basalto Polido"] = {
387833,
},
["Barrier Cosmetic"] = {
387834,
},
["Barrier Cosmetic Small"] = {
387835,
},
["Cabo de Arpão de Madeira de Ferrárbol"] = {
387836,
},
["[DNT] Cancel Centaur Spirits Max Energy Aura"] = {
387837,
},
["Targeting Test [DNT]"] = {
387840,
},
["[DNT] Azmerloth Teleport - Out of Bounds"] = {
387841,
},
["Bomba Astral"] = {
387843,
},
["Nova Astral"] = {
387848,
},
["Tempestade Coalescente"] = {
387849,
387857,
},
["Channel: Commune with Elements [DNT]"] = {
387853,
},
["Barreira do Destino"] = {
387854,
387855,
},
["Puxando Filhote"] = {
387860,
},
["Cosmetic - Beaver Kit Holding a Log [DNT]"] = {
387872,
},
["Repulsão de Aníquilus"] = {
387883,
},
["Evocar Curadora Selbekh"] = {
387884,
},
["[DNT] Dismount Gerithus"] = {
387887,
},
["Pontapé do Aniquilador"] = {
387888,
},
["Tática do Líder da Caça"] = {
387889,
387890,
},
["Filhos de Gracus"] = {
387892,
},
["Catástrofe"] = {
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
1242496,
1253769,
1255662,
1255663,
1256667,
1256676,
1258021,
1258039,
1273068,
},
["Ingot Leaves - Condition Check [DNT]"] = {
387901,
},
["Consume Primal Deconstruction Charge Q2 On Fail (DNT)"] = {
387908,
},
["Redemoinho Astral"] = {
387910,
387932,
1270331,
1270340,
1270346,
1270349,
1279630,
},
["[DNT]Warding Console Activation"] = {
387925,
},
["[DNT] Nokhud Force Reaction"] = {
387926,
},
["Esclarecimento Duradouro"] = {
387927,
},
["Artifact Fragments (DNT)"] = {
387929,
},
["Grânulos do Destino"] = {
387936,
},
["[DNT] Check for Quest"] = {
387938,
},
["Substituir Feitiços"] = {
387939,
},
["Feitiços de Substituição de Lançamento Atrasado"] = {
387940,
},
["Essência Redirecionada"] = {
387943,
387982,
387997,
388029,
388198,
388202,
397431,
},
["Arremessar Urso"] = {
387944,
},
["Construindo"] = {
387946,
387959,
387961,
388000,
388001,
388002,
1271420,
1272118,
1272129,
1272131,
1272135,
1285756,
1293012,
},
["[PH] Wind Proto-Drake"] = {
387948,
},
["Escudo Celestial"] = {
387955,
},
["Arremessar Míssil de Urso"] = {
387963,
},
["[DNT] Tuskarr Support"] = {
387964,
},
["Waterwhirl [DNT]"] = {
387967,
},
["[DND] Area Trigger Med Display"] = {
387968,
},
["[DND] Area Trigger High Display"] = {
387969,
},
["Paciência Celestial"] = {
387970,
},
["Ensinamentos dos Sátiros"] = {
387972,
},
["Ativar Escada de Veículo"] = {
387978,
},
["Carregar Filhote"] = {
387980,
},
["Jump to Center [DNT]"] = {
387981,
},
["Luz Infinda"] = {
387998,
394709,
1271221,
},
["Golpes Massacrantes"] = {
388004,
393931,
},
["Salvador Rutilante"] = {
388005,
},
["Avenging Wrath: Might (NYI)"] = {
388006,
},
["Defesas Dissolvidas"] = {
388016,
},
["Cancelar Montaria Taivan"] = {
388021,
},
["Ensinamentos Ancestrais"] = {
388023,
388024,
388025,
},
["Ensinamentos de Flamejade"] = {
388026,
467293,
},
["Sobrevivente Solitário"] = {
388039,
},
["Resistência da Natureza"] = {
388042,
},
["Coruja Sentinela"] = {
388045,
},
["[DNT] Waiting for High Five"] = {
388050,
},
["Time Punch: Force Normal [DNT]"] = {
388051,
395734,
},
["Vestimentas de Lazulinho"] = {
388055,
},
["Percepção da Sentinela"] = {
388056,
393774,
},
["Vestimenta de Lazulinho"] = {
388061,
388064,
393768,
393987,
},
["Corre, Patofogo, Corre!"] = {
388062,
},
["Runa da Câmara"] = {
388063,
388065,
388072,
},
["[DNT] Hold Cauldron"] = {
388066,
},
["[DNT] Hold Meat"] = {
388071,
388073,
},
["Indumentária: Vestimentas de Valdrakken Carmesins"] = {
388075,
},
["Indumentária: Vestimentas de Valdrakken Lazúli"] = {
388076,
},
["Indumentária: Vestimentas de Valdrakken Pretas"] = {
388077,
},
["Ring Out Bubble"] = {
388078,
388087,
388120,
},
["Indumentária: Vestimentas de Valdrakken Verdes"] = {
388079,
},
["Indumentária: Vestimentas de Valdrakken Bronze"] = {
388080,
},
["Jump to Platform [DNT]"] = {
388082,
},
["Escudo Glacial"] = {
388084,
},
["Mordiscador Mágico"] = {
388085,
},
["Protodragonete Carmesim"] = {
388086,
},
["Estandarte dos Dragões Vermelhos"] = {
388088,
},
["Estandarte dos Dragões Negros"] = {
388089,
},
["Estandarte dos Dragões Azuis"] = {
388090,
},
["Estandarte dos Dragões Bronze"] = {
388091,
},
["Estandarte dos Dragões Verdes"] = {
388092,
},
["[DNT] Centaur Spirits RP Visual"] = {
388093,
},
["Cosmetic - Stun (no Head Swirl)"] = {
388097,
},
["Vento Destrutivo"] = {
388100,
388101,
},
["[DNT] Out of Bounds - Safe"] = {
388102,
},
["Ritual de Profanação"] = {
388104,
389029,
395680,
},
["[DNT] Gravelord Area Trigger"] = {
388105,
},
["Cicatrizar Alma"] = {
388106,
390181,
},
["Iniciativa"] = {
388108,
391215,
1261044,
1261108,
},
["Coração de Fogovil"] = {
388109,
},
["Derrota Dolorosa"] = {
388110,
391369,
},
["Custe o que Custar"] = {
388114,
394486,
395020,
395039,
395040,
395041,
395042,
},
["[DNT] Charge to Random Nearby Loc"] = {
388117,
},
["Conheça seu Inimigo"] = {
388118,
},
["Olhar do Vigia Celeste"] = {
388119,
388142,
},
["[DNT] Start Conversation Page 1"] = {
388124,
},
["[DNT] Start Conversation Page 2"] = {
388130,
},
["[DNT] Start Conversation Page 3"] = {
388136,
},
["[DNT] Start Conversation Page 4"] = {
388138,
},
["[DNT] Start Conversation Page 5"] = {
388139,
},
["[DNT] Start Conversation Page 6"] = {
388140,
},
["[DNT] Start Conversation Page 7"] = {
388141,
},
["[DNT] OnAccept Line - 1 - Ping Hopper"] = {
388143,
},
["Heard: Story 1 [DNT]"] = {
388144,
},
["Heard: Story 2 [DNT]"] = {
388145,
},
["Heard: Story 3 [DNT]"] = {
388146,
},
["Heard: Story 4 [DNT]"] = {
388147,
},
["Heard: Story 5 [DNT]"] = {
388148,
},
["Heard: Story 6 [DNT]"] = {
388149,
},
["Rocha Escorregadia"] = {
388153,
389426,
396087,
},
["Slippery Rock: Target Selector [DNT]"] = {
388154,
},
["Unlock Next Story [DNT]"] = {
388155,
},
["Slippery Rock: Lose Grip [DNT]"] = {
388156,
},
["[DNT] Speak Line - 2 - Ping Pilot"] = {
388160,
},
["Próxima História de Tarjin"] = {
388161,
},
["Evocar Peixão - Zapo'ranka"] = {
388162,
},
["[DNT] Hold SOUP"] = {
388164,
},
["Relíquia dos Centauros Maruuk"] = {
388165,
388169,
},
["Artefato dos Morsanos de Iskaara"] = {
388167,
388171,
},
["Relíquia do Acordo de Valdrakken"] = {
388168,
388172,
},
["Desbloqueios de Dragonaria"] = {
388174,
},
["[DNT] OnSummon Line - Ping Pilot"] = {
388176,
413831,
413833,
},
["[DNT] Test Floating Accuracy"] = {
388178,
},
["Explosão do Cofre"] = {
388180,
},
["Puxar Cristalospinha"] = {
388181,
},
["Escudo de Estilhaços"] = {
388185,
388192,
},
["[DNT] Summon Pet Musken - Stablemaster"] = {
388186,
},
["Aprender Talentos de Dragonaria"] = {
388187,
},
["Chute no Escaravelho da Montanha"] = {
388188,
},
["Administer Medicine Gossip Cast [DNT]"] = {
388189,
},
["[DNT] Kid Eat SOUP"] = {
388190,
},
["Pisão Flamejade"] = {
388193,
388195,
388196,
388197,
388199,
388201,
388203,
388204,
388205,
388207,
457974,
1248812,
1248815,
1268808,
},
["Shard Shield Periodic [DNT]"] = {
388194,
},
["Shard Shield Death [DNT]"] = {
388200,
},
["Stay Awhile Available [DNT]"] = {
388209,
},
["[DNT] Decay Missile Visual"] = {
388210,
},
["Dádiva dos Celestiais"] = {
388212,
},
["Sobrecarga de Depósito Elemental"] = {
388213,
},
["Arbusto da Ocultação"] = {
388214,
401524,
},
["Levando Machados"] = {
388217,
},
["Coalescência Calmante"] = {
388218,
388219,
388220,
},
["Aura de Rastreamento de Besouro"] = {
388221,
},
["Bola de Neve Gigante"] = {
388225,
},
["Summon Emberthal [DNT]"] = {
388226,
388227,
403554,
407450,
},
["Boneco de Treinamento Morsano"] = {
388229,
},
["Energizar Vexamus"] = {
388230,
388462,
},
["Degradação e Desgaste"] = {
388231,
},
["Tablet 1 Ghosts Killed Ping Summons [DNT]"] = {
388232,
},
["Explosão do Girocóptero"] = {
388233,
},
["Dummy Copy 01"] = {
388234,
},
["Dummy Copy 02"] = {
388236,
},
["Feliz e Saudável"] = {
388237,
},
["Channel: Storm Eagle Drain Life [DNT]"] = {
388238,
},
["Enguia Cabeça-de-dragão"] = {
388240,
},
["Víbora-do-mar Defumada"] = {
388241,
},
["Indigestão..."] = {
388244,
},
["Gerar Reboque Tarasek"] = {
388246,
},
["Fragmento na Mão"] = {
388247,
},
["Ponta do Arpão de Serevita Serrilhada"] = {
388249,
},
["Corda de Arpão de Cipó do Mar"] = {
388250,
},
["Corda de Arpão de Cipó do Mar Trançada"] = {
388251,
},
["Pesos de Rede de Dracônio"] = {
388252,
},
["Pesos de Rede de Dracônio Denso"] = {
388253,
},
["Nó de Imbu"] = {
388254,
},
["Nó de Imbu Duplo"] = {
388255,
},
["[DNT] Whelp Sauna"] = {
388256,
},
["Indumentária: Armadura de Couro de Comerciante Morsano"] = {
388257,
},
["Panela de Sopa de Viagem Morsana"] = {
388258,
},
["Loucura do Pescador"] = {
388259,
395743,
395746,
395749,
395757,
395762,
395795,
395800,
395897,
395927,
},
["Apodrecendo"] = {
388260,
},
["Cabeça de Peixe de Borracha"] = {
388261,
},
["Pufe Coberto de Azul"] = {
388262,
},
["Trenó de Pacotes de Iskaara"] = {
388263,
},
["Baús Mágicos das Ilhas do Dragão"] = {
388264,
},
["Tesouro Enterrado e Pistas para Procurar"] = {
388265,
},
["Send Event - Bellocq"] = {
388266,
},
["Ferramentas de Topografia de Segunda Mão"] = {
388267,
},
["Carochalto Preto"] = {
388268,
},
["Mensagem Selada Magicamente"] = {
388270,
},
["Baluarte de Nefarian"] = {
388271,
},
["Pacotes de Batedor da Expedição Perdidos"] = {
388272,
},
["Vingança de Nefarian"] = {
388273,
},
["Extração: Fogo Desperto"] = {
388274,
},
["Bússola do Trilheiro"] = {
388275,
},
["Expedições de Catalogação"] = {
388276,
},
["Explorador Intrépido"] = {
388278,
},
["Pá da Expedição Robusta"] = {
388279,
},
["Extração: Gelo Desperto"] = {
388280,
},
["Extração: Terra Desperta"] = {
388281,
},
["Extração: Ar Desperto"] = {
388282,
},
["Evocar Lingote"] = {
388286,
388287,
},
["Test - Burning Chain"] = {
388289,
},
["[DND] Attempted to Reclaim Supplies"] = {
388298,
},
["Secura"] = {
388300,
},
["Rasgo Selvagem"] = {
388301,
},
["Estouro Furioso"] = {
388302,
388306,
388309,
425025,
},
["Relíquias Titânicas"] = {
388303,
},
["Atropelo Congelado"] = {
388305,
},
["Tratador do Peixão (Arpão!) (Pacificar)"] = {
388307,
},
["Tablet 3 Ghost Killed Ping Summons [DNT]"] = {
388311,
},
["Tablet 3 Ping Summons [DNT]"] = {
388312,
},
["Kalec Glowy [DNT]"] = {
388313,
},
["Taivan em Movimento"] = {
388315,
},
["Caixa de Madeira"] = {
388319,
},
["Ajuda de Kalecgos"] = {
388320,
394760,
396403,
},
["Pináculos Fraturados"] = {
388321,
388333,
},
["Evocar Imagem Espelhada de Kalecgos"] = {
388322,
},
["Keep Leather Ball Handy [DND]"] = {
388325,
},
["Taivan Interrompido"] = {
388326,
397183,
397201,
},
["Discard Ball [DND]"] = {
388327,
},
["Cultivo do Dragoneiro"] = {
388330,
388338,
},
["Cheiro de Planta Perfumada"] = {
388331,
},
["Overload - Hardened (DNT)"] = {
388336,
388394,
388554,
},
["Égide Crepuscular"] = {
388343,
},
["Cosmetic Taxi Path Stalker"] = {
388344,
},
["Evocar Peixão - Seereel"] = {
388351,
389394,
},
["Evocar Peixão – Moth'go"] = {
388352,
},
["[DND] Temporary Elemental Vessel Turn In at AT"] = {
388372,
388419,
},
["Guinchado Horripilante"] = {
388374,
400057,
433728,
},
["Compaixão do Dragoneiro"] = {
388380,
},
["Soco Morsano"] = {
388383,
},
["Palestra Monótona"] = {
388392,
},
["Preso por Viga Pesada"] = {
388395,
},
["[DNT] Dead Marker"] = {
388397,
388422,
388423,
},
["[DNT] Remove Pinned by Heavy Beam"] = {
388404,
388405,
388406,
},
["Pular na Panela"] = {
388417,
},
["Dilatações Coalescentes"] = {
388421,
},
["Mortalha Ruinosa"] = {
388431,
398817,
},
["Sopa de Iskaara"] = {
388434,
388441,
388442,
388443,
388444,
388445,
},
["Espírito da Partilha"] = {
388435,
388436,
388437,
388438,
388439,
388440,
},
["Fúria do Tempestário"] = {
388446,
388450,
388451,
388453,
398696,
398700,
},
["Tocha Lança-chamas"] = {
388464,
388465,
433178,
433433,
433707,
473036,
},
["Reapply Carrying Kit Aura and Stealth [DNT]"] = {
388466,
},
["Charred (DNT)"] = {
388470,
},
["Spark Banish - Visual Only"] = {
388476,
},
["Shaman 1 Kill Credit (DNT)"] = {
388482,
},
["Shaman 2 Kill Credit (DNT)"] = {
388483,
},
["Shaman 3 Kill Credit (DNT)"] = {
388484,
},
["Coletor de Semente"] = {
388487,
},
["Pesquisador da Escama de Dragão Amedrontado"] = {
388489,
},
["Resgatar Pesquisador da Escama de Dragão"] = {
388490,
},
["Companhia de Montaria"] = {
388501,
390106,
390107,
390108,
390109,
390110,
417771,
422797,
423827,
423828,
423829,
427495,
427496,
428018,
428020,
428080,
456820,
456869,
474226,
474227,
},
["Farpa Purulenta do Boca-de-árvore"] = {
388503,
395175,
395178,
},
["Proliferação Recompositora"] = {
388508,
388509,
388510,
},
["Chá de Fartura"] = {
388517,
388524,
388525,
393988,
},
["Chá da Serenidade"] = {
388518,
388519,
388520,
393460,
},
["Quebrar Armadilha"] = {
388521,
},
["Dragons! [DNT]"] = {
388530,
396892,
},
["Send Event, 3A and 3B Accepted"] = {
388531,
},
["Kolgar holding drink [DNT]"] = {
388533,
},
["Player holding drink [DNT]"] = {
388534,
},
["Selvagem Enlouquecido"] = {
388535,
388552,
},
["Canção de Zapo"] = {
388538,
},
["Rugido Gigante"] = {
388542,
394362,
},
["Quebra-cascas"] = {
388544,
},
["Enfaixando Traco"] = {
388553,
},
["Disparo Simples"] = {
388556,
},
["Tomo de Poder Instável"] = {
388559,
388560,
388583,
389343,
391290,
432777,
433915,
433954,
433956,
433957,
433958,
434233,
},
["[DNT] Player Vehicle Summon"] = {
388561,
},
["Bruma Acumulada"] = {
388564,
388566,
},
["Arco de Treinamento do Potro"] = {
388565,
},
["Overload - Molten (DNT)"] = {
388570,
},
["Bola de neve grande"] = {
388573,
},
["Libertar-se (teia)"] = {
388574,
},
["Mísseis de Carne"] = {
388575,
388584,
388605,
388971,
389273,
},
["[DNT] Push Quest - Siege on Dragonbane Keep"] = {
388576,
},
["Arcane Subterfuge [DNT]"] = {
388579,
},
["Garra de Marisco"] = {
388585,
},
["Arcane Escape [DNT]"] = {
388586,
},
["Carona"] = {
388588,
388598,
388599,
388600,
388602,
422785,
427487,
427490,
428079,
440734,
440751,
440773,
},
["Gnoll Back Banner [DNT]"] = {
388589,
},
["Arremessar \"Gostosura\" Enigmática"] = {
388590,
},
["Misturando \"Gostosura\" Enigmática"] = {
388591,
},
["Recomposição Pacífica"] = {
388593,
},
["Amarra Gélida"] = {
388595,
388757,
388767,
388769,
389953,
389954,
389960,
},
["[PH] Skill Increase"] = {
388597,
},
["Reverberação Ecoante"] = {
388604,
},
["[DNT] Decay Gnoll Beam"] = {
388607,
},
["MINI Projection Activates (Cosmetic)"] = {
388612,
},
["Ping dos Inimigos"] = {
388613,
388614,
},
["Restauro"] = {
388615,
},
["Unujaak water bubble [DNT]"] = {
388617,
},
["Poção de Vida"] = {
388620,
},
["Alma Tempestuosa"] = {
388621,
},
["Atribuição de Veículo"] = {
388627,
},
["Substituição de Passageiro"] = {
388632,
},
["Brado"] = {
388633,
454697,
454698,
454701,
},
["Corrente Volátil"] = {
388638,
388643,
388645,
388646,
388647,
388692,
389507,
389582,
389698,
389699,
},
["Saco de Tesouros do Zapo Regurgitado"] = {
388639,
},
["Atum Barbatana-da-geada Gelado"] = {
388640,
},
["Recognize Iskaaran Fishing Net [DND]"] = {
388641,
},
["Delayed Cast Recognize Iskaaran Fishing Net [DND]"] = {
388642,
},
["Propulsão Cruel"] = {
388644,
},
["Broto Volátil"] = {
388654,
},
["Cosmetic - SitChairMed (Lower Body Anim Kit) - Breakable [DNT]"] = {
388655,
},
["Traje de Ferraria"] = {
388658,
},
["Presença Tranquilizante"] = {
388664,
424526,
424530,
1234549,
},
["Channel: Sharpen Sword (T3) [DNT]"] = {
388666,
},
["Presas Congeladas"] = {
388669,
},
["Ar Pesado"] = {
388671,
},
["Iniciativa do Piloto Aéreo"] = {
388672,
},
["Ferocidade de Xuen"] = {
388674,
},
["Murloc"] = {
388675,
388678,
1291227,
1291228,
1291229,
1291230,
1292324,
},
["First bee warning [DNT]"] = {
388677,
},
["Névoas Esquivas"] = {
388681,
},
["Pronto para Disparar"] = {
388687,
},
["Mrgrglhjorn Superior"] = {
388689,
396963,
396965,
396966,
396968,
},
["Hidden Key [DNT]"] = {
388693,
388995,
388999,
},
["Estouro de Murlocs"] = {
388694,
388695,
388719,
},
["Dragon Chair Object Activation [DNT]"] = {
388697,
},
["Vigia Frenético"] = {
388698,
388708,
388714,
},
["Ping Duckling Summons (This One Works) [DNT]"] = {
388700,
390141,
390143,
390146,
},
["Transferência Arcana"] = {
388704,
},
["[DNT] Remove Quest Item"] = {
388705,
389528,
},
["Carregar Pacote de Pelagem"] = {
388709,
},
["Seta Enfeitiçante"] = {
388715,
},
["Water Vortex [DNT]"] = {
388718,
},
["[PH] Perception Increase"] = {
388723,
},
["Fish jump to net [DNT]"] = {
388725,
},
["[PH] Finesse Increase"] = {
388726,
},
["\"Gostosura\" Gorloc"] = {
388730,
},
["[DNT] Cosmetic Phase Aura - Drakonid"] = {
388732,
},
["[DNT] Brazier Necro Flame"] = {
388734,
},
["[DNT] Cosmetic Phase Aura - Djaradin"] = {
388736,
},
["[DNT] Brazier Soul Flame"] = {
388738,
},
["Decomposição Pura"] = {
388739,
393935,
},
["Concordância Antiga"] = {
388740,
389391,
},
["[DNT] I Am Pelt Bundle"] = {
388742,
},
["Inércia Arcana"] = {
388746,
388753,
388864,
},
["Kill Credit: Destroy Half Arch 1 [DNT]"] = {
388748,
},
["Kill Credit: Destroy Bone Pile [DNT]"] = {
388749,
},
["Kill Credit: Destroy Dragon Rubble [DNT]"] = {
388751,
},
["Kill Credit: Destroy Dragon Table 1 [DNT]"] = {
388752,
},
["10.0 Lowlands - Smoldering Perch - Q03 - Boss - Cygenoth Transformation (CCC)"] = {
388754,
},
["Flecha Caçadora de Almas"] = {
388755,
},
["[DNT] Escape Rope"] = {
388756,
},
["Ondas de Ladinos"] = {
388758,
388760,
388786,
388788,
},
["[DNT] Post Tyrhold Aura"] = {
388761,
},
["Manopla Imoral"] = {
388764,
},
["Kill Credit: Destroy Half Arch 1a [DNT]"] = {
388765,
},
["Montar em Ohuna"] = {
388766,
},
["Kill Credit: Destroy Dragon Table 2a [DNT]"] = {
388768,
},
["Miasma Opressor"] = {
388770,
388773,
388777,
},
["Kill Credit: Destroy Dragon Brazier [DNT]"] = {
388771,
},
["Sem-caranguejo"] = {
388774,
},
["[DNT] Granyth Energy"] = {
388776,
},
["[DNT] Granyth Energize (Fills in 27s)"] = {
388778,
},
["Caminho da Garça"] = {
388779,
389325,
389328,
},
["Forma de Murloc"] = {
388780,
413808,
},
["Disarm Aura [DNT]"] = {
388783,
},
["Weapon Visual Kolgar [DNT]"] = {
388784,
},
["Weapon Visual Duroz [DNT]"] = {
388785,
},
["Missão abandonada: Subir (Terra) (JDA)"] = {
388787,
},
["Açoitadeira Dormente"] = {
388789,
},
["Mensagem Urgente do Doutor Nana"] = {
388790,
},
["Maintain Aura: Doc Nanners [DNT]"] = {
388791,
},
["Despawn Instantly [DNT]"] = {
388792,
391010,
391355,
391364,
410665,
425520,
1279793,
},
["Kill Credit: Healed Whelp Interact"] = {
388793,
},
["Run Away [DNT]"] = {
388794,
391007,
391354,
391362,
410547,
425514,
1279782,
},
["Carregado com o Pacote de Pelagem"] = {
388795,
},
["Receita Dracônica Engarrafada"] = {
388800,
},
["Receita Antiga Engarrafada"] = {
388802,
},
["Throw Ball Back [DND]"] = {
388803,
},
["Radiante"] = {
388805,
},
["Catch [DND]"] = {
388806,
},
["Muralha Tempestuosa"] = {
388807,
388808,
},
["Graça da Garça"] = {
388811,
},
["Vivificação Vivaz"] = {
388812,
392883,
},
["Fortificação Rápida"] = {
388813,
},
["Cerveja Casco de Ferro"] = {
388814,
},
["Fragmentos de Pedra"] = {
388817,
},
["Compactação Arcana"] = {
388819,
},
["Vácuo de Poder"] = {
388820,
388821,
388822,
454362,
},
["Cosmetic - Baby Turtle Sitting on a Log [DNT]"] = {
388823,
},
["Channel: Watering Plants [DNT]"] = {
388824,
425256,
},
["Chamado de Habilidade: Erupção Arcana"] = {
388826,
},
["Potencial Iluminado"] = {
388828,
},
["Elementos Explosivos"] = {
388829,
},
["Ozoria Fala"] = {
388831,
},
["Chamas Escaldantes"] = {
388832,
},
["Duck Standing on Turtle [DNT]"] = {
388833,
},
["Chamado de Habilidade: Rugido Cristalino"] = {
388834,
388836,
388837,
},
["Gemido Angustiado"] = {
388835,
},
["[DNT] Summon Flame Sentry"] = {
388838,
},
["Chamado de Habilidade: Destruição Dispersa"] = {
388839,
},
["Chamado de Habilidade: Morte do Jogador"] = {
388840,
388842,
},
["Arma Enfeitiçada"] = {
388841,
1270098,
},
["Redemoinho Crescente"] = {
388846,
},
["Difusão Rápida"] = {
388847,
},
["Vórtice da Garça"] = {
388848,
},
["Punhos Reluzentes"] = {
388854,
},
["Pedra Canora em Miniatura"] = {
388855,
388860,
388878,
388879,
388880,
388881,
396588,
},
["Toque do Tigre"] = {
388856,
},
["Investida com Salto do Imbuidor"] = {
388859,
},
["RP Skip [DNT]"] = {
388861,
390125,
397821,
419704,
422749,
437087,
1287709,
},
["Correntes da Mrgrlação"] = {
388869,
},
["[DNT] Decay Gnoll Creature Death"] = {
388871,
},
["Desintoxicação Aprimorada"] = {
388874,
},
["Quebra-casco"] = {
388875,
426741,
},
["Kill Credit: Coneflower [DNT]"] = {
388890,
},
["Kill Credit: Shallowlily [DNT]"] = {
388891,
},
["Kill Credit: Water Vial [DNT]"] = {
388892,
},
["Cancelamento de Estase Arcano"] = {
388893,
},
["Escovar"] = {
388896,
464561,
1249545,
1249546,
1254957,
},
["Aura de Recarga de Dublagem do Campo de Testes Nokhidon"] = {
388904,
},
["Capricho do Destino"] = {
388905,
},
["Cleanup: Coneflower [DNT]"] = {
388907,
},
["Cleanup: Shallowlily [DNT]"] = {
388908,
},
["Talho Decepante"] = {
388911,
388912,
},
["Tempestadinha"] = {
388913,
},
["Push Potion [DNT]"] = {
388915,
},
["Mortalha Congelada"] = {
388918,
388920,
388949,
390306,
},
["Cancelar Prisão Arcana"] = {
388919,
},
["Duroz Axe Stalker Appearance [DNT]"] = {
388921,
},
["Acordo de Valdrakken"] = {
388922,
},
["Irromper"] = {
388923,
1217872,
1217884,
1217998,
},
["Totens Roubados"] = {
388926,
},
["Sopro Desesperado"] = {
388927,
},
["Salto Negativo"] = {
388928,
388936,
},
["Édito do Ataque Crítico"] = {
388930,
},
["[DNT] Summon Riding Bakar"] = {
388932,
388938,
388989,
388990,
388992,
388994,
391838,
391839,
391841,
},
["Damage Taken Reduced by 90% [DNT]"] = {
388937,
1245524,
},
["Detectado"] = {
388939,
},
["Emboscada Feroz"] = {
388940,
388942,
388982,
388984,
},
["1ª vez Descanso de Weyrn"] = {
388943,
},
["Cerco à Bastilha de Ruína Dragônica"] = {
388945,
},
["Missões Mundiais de Dragonaria"] = {
388947,
},
["Quebrar o Gelo"] = {
388948,
389317,
389319,
389323,
},
["Push Vessel [DNT]"] = {
388950,
},
["Bônus de Suprimentos I"] = {
388955,
},
["Linha de missão: Linha de Missão de Valdrakken 1"] = {
388956,
},
["Sopro da Fenda"] = {
388957,
388958,
388976,
},
["Banquetes da Comunidade"] = {
388961,
},
["Bocada do Potro"] = {
388962,
},
["Contos do Campeão Morsano"] = {
388964,
},
["Chifre de Nado em Lava Eterno"] = {
388966,
},
["Linha de missão: Linha de Missão de Valdrakken 2"] = {
388967,
},
["Pesqueiros"] = {
388968,
},
["Nokhudon Proving Grounds Reaction Trigger - Low Health"] = {
388969,
},
["Nokhudon Proving Grounds Reaction Trigger"] = {
388970,
},
["Bônus de Suprimentos II"] = {
388972,
},
["Chamar Família"] = {
388974,
420776,
424701,
424787,
},
["Convocar Salamantra"] = {
388977,
},
["Ao lado dos dragões"] = {
388978,
},
["Teleporte Tocado pelos Titãs"] = {
388983,
390398,
},
["Provisões de Pesca"] = {
388985,
},
["Hit By \"Treat\" [DNT]"] = {
388986,
},
["Weapon Visual Duroz- Hand [DNT]"] = {
388987,
},
["Bloqueio da Tempestade"] = {
388991,
389013,
389015,
},
["Alia Scene (DNT)"] = {
388993,
389004,
},
["Erupção de Energia"] = {
388996,
},
["[DNT] Throw Ingots"] = {
389000,
},
["[DNT] Throw Ingot"] = {
389003,
},
["Núcleo de Força de Irideus"] = {
389005,
398052,
},
["Cancelar Feitiços"] = {
389006,
},
["Credit: Attune the Power Core"] = {
389008,
},
["[DNT] Ping Angry Swog"] = {
389009,
},
["Kill Credit: Shallowlily Spawn [DNT]"] = {
389010,
},
["Kill Credit: Power Core Fully Attuned"] = {
389012,
},
["Modificador de Fúria de Odyn"] = {
389014,
},
["Dissonância de Comprimento de Onda"] = {
389016,
},
["Retorno a Maruukai"] = {
389017,
},
["Day Blocker Aura [DNT]"] = {
389018,
},
["Tempestade Bélica"] = {
389019,
389020,
468880,
471419,
471574,
},
["De Iskaara"] = {
389021,
},
["Núcleo de Força Totalmente Harmonizado"] = {
389023,
},
["Contos do Campeão das Ilha do Dragão"] = {
389024,
},
["Dual Weapon Visual Kolgar [DNT]"] = {
389025,
},
["Kill Credit: Stone With Hole [DND]"] = {
389026,
},
["Kill Credit: Strong Sea Kelp [DND]"] = {
389027,
},
["Tóxico"] = {
389032,
425526,
},
["Vento Primevo"] = {
389034,
},
["Ventos Malévolos"] = {
389037,
389038,
389039,
},
["Evocar Pedaços de Geodo"] = {
389041,
389042,
389043,
},
["Semente Incubadora"] = {
389049,
389053,
389311,
389329,
389331,
389334,
389520,
},
["Sorte de Iniciante"] = {
389051,
},
["Portal Tocado pelos Titãs"] = {
389057,
389127,
390400,
},
["[DNT] Summon Scale"] = {
389060,
},
["Faixas Auxiliares"] = {
389061,
},
["Kolgar Axe Stalker Appearance [DNT]"] = {
389062,
},
["Núcleo em 20% - Iniciar Diálogo"] = {
389063,
},
["Núcleo em 60% - Iniciar Diálogo"] = {
389064,
},
["Núcleo em 100% - Iniciar Diálogo"] = {
389065,
},
["Aplicar Botão de Puxar"] = {
389066,
},
["Puxar!"] = {
389067,
},
["Puxar! (limite)"] = {
389069,
},
["Kolgar Drink Beer [DNT]"] = {
389070,
},
["Trigger Summons and Cancel Hunting Party"] = {
389071,
},
["Coleção de Eus"] = {
389072,
389087,
389091,
389115,
},
["Gravação de Holograma de Fogo"] = {
389073,
},
["Granada Goblínica Generosa"] = {
389074,
},
["Zumbificado"] = {
389075,
413830,
},
["Chose Ale [DNT]"] = {
389076,
},
["Chose Wine [DNT]"] = {
389077,
},
["Chose Tea [DNT]"] = {
389078,
},
["Chose Fruity [DNT]"] = {
389079,
},
["Explosão de Moedas"] = {
389083,
389111,
},
["Mais uma Dose"] = {
389084,
389085,
},
["Mordida de Bakar"] = {
389086,
},
["Conjunto do Dragoneiro"] = {
389088,
389102,
},
["Gravação de Holograma de Gelo"] = {
389089,
},
["Odor Insuportável"] = {
389090,
389107,
},
["Arranque de Elos de Ajuda"] = {
389093,
},
["Gravação do Holograma do Vento"] = {
389094,
},
["Gravação do Holograma de Terra"] = {
389095,
},
["Seta de Gelo Amaldiçoada"] = {
389096,
},
["Seta Arcana Amaldiçoada"] = {
389098,
},
["Kite Fall [DNT]"] = {
389100,
},
["Calamidade de Valthrux"] = {
389101,
},
["Aplicar Botão do Núcleo de Força"] = {
389105,
},
["Kite Rope - Tuskarr [DNT]"] = {
389108,
},
["Bênção de Vento Cortante"] = {
389114,
},
["Talismã de Vento Cortante"] = {
389116,
},
["[DNT] End Story Ping"] = {
389121,
},
["Talhado"] = {
389122,
},
["Inserção de Núcleo de Força"] = {
389124,
},
["Cosmetic - Dragon's Breath"] = {
389126,
},
["Laço Passochifre"] = {
389130,
394296,
},
["Souls Freed Scene (DNT)"] = {
389132,
},
["Édito da Aceleração"] = {
389135,
449297,
},
["Édito de Maestria"] = {
389136,
},
["[DNT] End Story Ping - Scary"] = {
389137,
},
["Prisão Primevista"] = {
389140,
389142,
389156,
},
["Fishing Net In Bounds [DNT]"] = {
389141,
},
["Eco da Caverna"] = {
389143,
},
["Tormento Fulgurante"] = {
389144,
389148,
},
["Ottuk Ping [DNT]"] = {
389145,
},
["Nevoeiro de Pragas"] = {
389146,
},
["[DNT]Accelerated Aging"] = {
389147,
389299,
389309,
},
["Édito da Versatilidade"] = {
389151,
},
["Butterfly Visual [DNT]"] = {
389155,
},
["Tempestade Glacial"] = {
389158,
389159,
389287,
389289,
},
["Criar Equipamento de Batalha de Nokhid"] = {
389162,
},
["Visão Atemporal"] = {
389165,
389169,
},
["Crab Visual [DNT]"] = {
389167,
},
["Marcial Nokhid"] = {
389168,
},
["Capucho do Soprafogo"] = {
389171,
389173,
},
["Refeição Nutritiva de Almísken"] = {
389174,
},
["Essência Fulgurante"] = {
389175,
389233,
389235,
389236,
},
["Eca"] = {
389177,
},
["Velocidade Incendiária"] = {
389178,
},
["Chamas Erráticas"] = {
389182,
389183,
389184,
389188,
391705,
},
["First Rune Touched (DNT)"] = {
389185,
},
["Rune Drawing (DNT)"] = {
389186,
},
["Kill Credit: Burden Console [DNT]"] = {
389189,
},
["Kill Credit: Vigilance Console [DNT]"] = {
389197,
},
["Kill Credit: Judgment Console [DNT]"] = {
389198,
},
["Cristais de Gorloc"] = {
389199,
},
["Corante de Sino Branco"] = {
389200,
},
["Degelo Rápido"] = {
389204,
389205,
},
["[DNT] Transform"] = {
389206,
389207,
389208,
444613,
454707,
1300401,
},
["Pedra do Portal Congelada"] = {
389209,
},
["Evocar Beemote Congelado"] = {
389210,
389211,
389212,
},
["Conjured Goods [DNT]"] = {
389215,
},
["Conjured Goods Stolen Area Trigger [DNT]"] = {
389216,
},
["[DNT] Bleeding Out"] = {
389217,
},
["Conjured Goods Stolen Proc [DNT]"] = {
389218,
},
["Aparato de Contenção"] = {
389219,
},
["Expulsão da Ventania"] = {
389221,
},
["[DNT]Plant a Flower"] = {
389222,
389224,
389225,
389226,
389227,
389228,
389230,
389231,
},
["Conjured Goods Stolen Proc Event [DNT]"] = {
389223,
},
["Plantar uma Flor"] = {
389232,
389238,
},
["[DNT] Flower Planted"] = {
389237,
},
["[DNT] Sabellian Rep Turn-In"] = {
389241,
389256,
},
["Revés de Trovões"] = {
389242,
},
["Dardos Reluzentes"] = {
389245,
},
["Arcane Mana [DNT]"] = {
389248,
389252,
389340,
},
["Pétalas Serrilhadas"] = {
389251,
389253,
},
["[DNT] Wrathion Rep Turn-In"] = {
389254,
389305,
},
["Parede Derretida - Iniciar Diálogo"] = {
389259,
},
["[DNT]Give Fang Flap Fire Achievement"] = {
389265,
},
["IGC: Raszageth, a Devoradora de Tempestades (Repetir)"] = {
389281,
},
["[DNT] Incense Bowl"] = {
389282,
},
["Lançar Pato de Brinquedo"] = {
389283,
389288,
},
["Chaves de Mecanotoca"] = {
389290,
},
["Devoção de Ataque Crítico"] = {
389292,
},
["Devoção da Aceleração"] = {
389293,
},
["Devoção da Maestria"] = {
389294,
},
["Devoção da Versatilidade"] = {
389295,
},
["Édito de Evasão"] = {
389297,
389397,
},
["Édito de Sanguessuga"] = {
389298,
389398,
},
["Édito de Velocidade"] = {
389300,
},
["Devoção Evasiva"] = {
389301,
},
["Lembrança de Nultheria"] = {
389302,
},
["Devoção de Sanguessuga"] = {
389303,
},
["Devoção de Velocidade"] = {
389304,
},
["Horror Maculado pelo Caos"] = {
389307,
389310,
},
["Explosão Nula"] = {
389314,
1247419,
1247495,
1264295,
},
["[DNT] Yuma Stopped Walking"] = {
389315,
},
["[DNT] Teleport to Random Dragon Isles Location"] = {
389316,
389332,
389333,
389335,
389336,
389337,
389338,
389339,
389341,
389342,
389344,
389345,
389346,
389347,
389349,
389350,
389352,
389354,
389355,
390226,
},
["Ping Emberthal Summon Tablet 1 [DNT]"] = {
389318,
},
["Ping Emberthal Summon Tablet 2 [DNT]"] = {
389320,
},
["Ping Emberthal Summon Tablet 3 [DNT]"] = {
389321,
},
["Regressão Tremeluzente"] = {
389322,
401465,
},
["[DNT] Sound - Activate Test Sound Aura"] = {
389326,
},
["RP Cena Conversa Aproximação do Merídio"] = {
389330,
},
["Forçar Lançamento de Feitiço Evocação de Assassino"] = {
389348,
},
["RP Cena Conversa Derrota de Merídio"] = {
389351,
},
["[DNT] Teleport Target"] = {
389356,
},
["Eco do Inferno"] = {
389363,
},
["RP Cena Conversa Derrota Lamilazúli"] = {
389365,
},
["Sinergia Vil"] = {
389367,
389372,
},
["RP Cena Conversa Livro de Translocação"] = {
389369,
},
["RP Cena Conversa Derrota de Telash"] = {
389370,
},
["RP Cena Conversa Derrota de Umbracrânio"] = {
389371,
},
["[DNT] I Am Sheep or Taivan"] = {
389373,
},
["RP Cena Conversa Magia Selvagem"] = {
389374,
},
["Terceiro Ano do Experimento Octothorpe 302 Ponto 5"] = {
389375,
},
["[DNT] Summon Pickup"] = {
389377,
},
["Eco das Profundezas"] = {
389378,
},
["RP Cena Conversa de Aproximação de Telash Cinzala"] = {
389379,
},
["RP Cena Conversa de Aproximação de Umbracrânio"] = {
389380,
},
["Arpão ERRADO"] = {
389381,
},
["RP Cena Conversa Aproximação de Lamilazúli"] = {
389382,
},
["[DNT] Kill Credit - Yak Milk Pudding Purchased"] = {
389383,
},
["Eco das Alturas"] = {
389384,
},
["Bênção de Im'bunata"] = {
389385,
389392,
389408,
395060,
},
["Emberthal Fire Channel [DNT]"] = {
389386,
},
["Campo de Energia Mágica"] = {
389388,
},
["Valendo Dinheiro!"] = {
389393,
},
["Evocar Peixão - Moth'go"] = {
389396,
},
["Riquezas sob os Pés"] = {
389399,
},
["Édito da Velocidade"] = {
389400,
},
["Pé-quente"] = {
389402,
},
["Evasão Graciosa"] = {
389403,
389624,
389625,
389626,
},
["Sorver Regenerativo"] = {
389404,
389984,
389995,
389998,
},
["Velocidade Estanciada"] = {
389405,
390001,
390002,
390004,
},
["Depósito de Dracônio Tocado pelos Titãs"] = {
389406,
},
["Depósito de Dracônio Primevo"] = {
389409,
},
["Atributos Despertos"] = {
389410,
},
["Cristais Crescentes"] = {
389411,
},
["Depósito de Dracônio Endurecido"] = {
389413,
},
["Spider Ambient Scene (DNT)"] = {
389415,
},
["Agilidade Acelerada"] = {
389416,
390112,
390113,
390114,
},
["Reserva do Intelecto"] = {
389417,
390116,
390117,
390119,
},
["Depósito de Dracônio em Fúria"] = {
389420,
},
["Examine Explosives Clue (DNT)"] = {
389421,
},
["Bênção de Yu'lon"] = {
389422,
},
["Mascote Ohuna"] = {
389429,
},
["Chama Obstante"] = {
389431,
},
["Criar Centelha de Engenhosidade"] = {
389432,
391331,
},
["Maldição dos Dente Preto"] = {
389435,
},
["Ice Visual [DNT]"] = {
389436,
},
["Harmonização do Núcleo de Força"] = {
389437,
},
["[DNT] Test - Wolf Mask"] = {
389440,
},
["Recalibrando..."] = {
389444,
1217248,
},
["Núcleo Novo Instalado"] = {
389445,
},
["Pulso Nulificador"] = {
389446,
454600,
},
["Raio de Alerta"] = {
389447,
},
["RP Cena Teleporte da Derrota de Telash"] = {
389451,
},
["RP Cena Teleporte de Umbracrânio Derrotado"] = {
389452,
},
["Ice Power [DNT]"] = {
389453,
389454,
},
["[DNT] Teleporter to Academy - Area Trigger Visual"] = {
389455,
},
["Teleporte da Torre"] = {
389456,
},
["Cercado de Energia Mágica"] = {
389457,
},
["Jazida de Dracônio"] = {
389458,
},
["Depósito de Serevita Derretida"] = {
389459,
},
["Depósito de Serevita Abundante"] = {
389460,
},
["Depósito de Serevita Tocada pelos Titãs"] = {
389461,
},
["Depósito de Serevita Primeva"] = {
389462,
},
["Depósito de Serevita Endurecida"] = {
389463,
},
["Depósito de Serevita em Fúria"] = {
389464,
},
["Jazida de Serevita"] = {
389465,
},
["Steamy Romance Novel Signing [DNT]"] = {
389470,
},
["Toxina de Zapo Quente"] = {
389472,
389473,
389476,
},
["Aquanova"] = {
389474,
389475,
},
["Dilúvio Congelado"] = {
389477,
389482,
},
["Brisa do Corredor das Planícies"] = {
389479,
390098,
390099,
390100,
},
["Certeza do Cavalgante"] = {
389480,
390102,
390103,
390104,
},
["Meta da Labareda Calcinante"] = {
389481,
},
["Meta dos Ventos Velozes"] = {
389483,
},
["Greda do Vigilante"] = {
389484,
},
["[DNT] Spirit Form"] = {
389485,
},
["RP Cena Teleporte de Telash Derrotada"] = {
389491,
},
["Ventania Frontal"] = {
389495,
393550,
393551,
},
["Centelha dos Primevos"] = {
389498,
390529,
390546,
390579,
392038,
},
["Disjunção Mental"] = {
389499,
},
["Insígnia da Expedição Escama de Dragão"] = {
389500,
389664,
395658,
396830,
},
["Broche de Lealdade da Revoada Dragônica Vermelha"] = {
389501,
},
["Insígnia dos Morsanos de Iskaara"] = {
389502,
389667,
395659,
396832,
},
["Mascote Bakar"] = {
389503,
396532,
396648,
},
["Insígnia dos Centauros Maruuk"] = {
389504,
389668,
395660,
396835,
},
["Insígnia do Acordo de Valdrakken"] = {
389506,
389669,
395661,
396834,
},
["Destreza Dracônica"] = {
389508,
},
["Adejar Arcano"] = {
389509,
},
["Cercado de Magia"] = {
389510,
},
["Broche de Lealdade da Revoada Dragônica Bronze"] = {
389512,
},
["Finesse Dracônico"] = {
389513,
},
["Broche de Lealdade da Revoada Dragônica Negra"] = {
389516,
},
["Salto Pesado"] = {
389517,
389524,
389529,
},
["Engenhosidade Dracônica"] = {
389519,
},
["Broche de Lealdade da Revoada Dragônica Azul"] = {
389521,
},
["Percepção Dracônica"] = {
389525,
},
["Esmurramento Pedregoso"] = {
389526,
},
["Escamas Duradouras"] = {
389527,
389535,
396590,
},
["Desenvoltura Dracônica"] = {
389530,
},
["Estouro de Escamas"] = {
389533,
434069,
},
["Pisão de Fogo"] = {
389534,
},
["Broche de Lealdade da Revoada Dragônica Verde"] = {
389536,
},
["Édito Ardente"] = {
389537,
390164,
390165,
390167,
390168,
396768,
},
["Kill Credit: Makko Journal Page"] = {
389538,
},
["Édito Terrano"] = {
389540,
390170,
390172,
390183,
390190,
396784,
},
["Édito Sapiente"] = {
389542,
390215,
390216,
390217,
390219,
396791,
},
["Édito Gélido"] = {
389543,
390242,
390243,
390244,
390246,
396816,
},
["Édito Bafejante"] = {
389546,
390247,
390248,
390249,
390251,
396818,
},
["Devoção Ardente"] = {
389547,
390339,
390340,
390341,
390342,
390375,
396822,
},
["Devoção Terrana"] = {
389549,
390345,
390346,
390347,
390348,
396824,
},
["Devoção Sapiente"] = {
389550,
390222,
390224,
390227,
390229,
396811,
},
["Devoção Gélida"] = {
389551,
390350,
390351,
390352,
390353,
396826,
},
["RTC: PAA (DNT)"] = {
389554,
},
["Devoção Bafejante"] = {
389558,
390357,
390358,
390359,
390360,
396848,
},
["Gelo Amargo"] = {
389560,
},
["Bocada Venenosa"] = {
389564,
},
["[DNT] Shell basket"] = {
389565,
421372,
},
["Evocar Peixão - Lufabufo"] = {
389566,
},
["Batida Ampla"] = {
389567,
},
["Evocar Peixão - Skald"] = {
389568,
},
["[DNT] Bazual Flying Knockback"] = {
389569,
},
["Você que Arrebanhe!"] = {
389571,
389573,
},
["Dentro do Coração"] = {
389574,
389684,
},
["Dose Generosa"] = {
389575,
389685,
},
["Barganha Profana"] = {
389576,
394747,
},
["Retorno Rápido"] = {
389577,
390239,
1271484,
},
["Punhos Ressoantes"] = {
389578,
391400,
},
["Salve a Todos"] = {
389579,
390105,
},
["Cancelar Próprio Arrebanhamento"] = {
389580,
},
["[DNT]Goblin Wine Visuals"] = {
389585,
},
["[DNT] Orb Visual 2"] = {
389591,
},
["[DNT] Orb Visual 3"] = {
389593,
},
["[DNT] Yuma Turns Settogosa in to a Welp"] = {
389595,
},
["Kill Credit: Stone Fragment"] = {
389596,
},
["[DNT] Stubborn Ram Zone"] = {
389598,
},
["Kill Credit: Stone Fragment from HORNSWOG"] = {
389607,
},
["Andarilho do Abismo"] = {
389609,
389614,
},
["A Ajuda Vem de Cima"] = {
389610,
},
["Amiguinhos"] = {
389611,
},
["Caixa-de-céu Principal"] = {
389622,
},
["Determinação do Sanguinávido"] = {
389623,
},
["Mentoria Shikaar"] = {
389628,
},
["Relaxadas"] = {
389629,
400592,
},
["Glutonaria do Devorador de Almas"] = {
389630,
},
["Dragonete Deplorável"] = {
389632,
},
["[DNT] Drakonid Wearing Fancy Sunglasses"] = {
389639,
},
["Summon Bubbled Duckling 2 [DNT]"] = {
389646,
389647,
},
["Sangue da Cabeça aos Pés"] = {
389649,
395774,
},
["Tratador Mestre"] = {
389654,
424558,
},
["Summon Bubbled Duckling 3 [DNT]"] = {
389656,
389657,
},
["Summon Bubbled Duckling 4 [DNT]"] = {
389658,
389661,
},
["Mordida de Cobra"] = {
389660,
},
["Summon Bubbled Duckling 5 [DNT]"] = {
389662,
389663,
},
["Mísseis Corrompidos"] = {
389665,
389666,
},
["[DNT]Tina's Little Top Hat"] = {
389670,
},
["Espiral Corrompida"] = {
389671,
},
["Sem Amigos"] = {
389672,
},
["Garras Inexoráveis"] = {
389679,
389681,
},
["Teleport Taken Ping Summons [DNT]"] = {
389680,
},
["Loc 2 Net 1 Controller Aura [DNT]"] = {
389689,
},
["Set Fishing Net [DNT]"] = {
389690,
},
["Collect Fishing Net [DNT]"] = {
389691,
},
["Signos Estendidos"] = {
389697,
},
["Sobrecarga de Depósito Incandescente"] = {
389700,
},
["Sobrecarga de Depósito Endurecido"] = {
389701,
},
["Sobrecarga de Depósito Primevo"] = {
389702,
},
["Sobrecarga de Depósito Titânico"] = {
389703,
},
["Sobrecarga de Depósito Enfurecido"] = {
389704,
},
["Onda Combustiva"] = {
389710,
},
["[DNT] Allow Shikaar Enabler"] = {
389712,
},
["Reflexo"] = {
389713,
389714,
1266471,
1270829,
},
["Correntes da Ira"] = {
389715,
},
["Esmagamento Tremendo"] = {
389716,
},
["Crystallized Horror Spell [DNT]"] = {
389719,
},
["Aguilhões Calcificados"] = {
389720,
391171,
},
["Espinhos Estendidos"] = {
389721,
},
["Punho de Fogovil"] = {
389724,
1265751,
1265759,
},
["Cosmetic - SitHigh and Drink Breakable (10.0 Explorers Tankard)"] = {
389730,
},
["Removedor de Cristal"] = {
389731,
389735,
389739,
389740,
389742,
408430,
408432,
408433,
408436,
408437,
461178,
},
["Chamas Adentro"] = {
389732,
},
["Canção da Vida"] = {
389733,
393290,
393291,
393292,
393293,
},
["RTC: RTE (DNT)"] = {
389736,
},
["Destruir o Mal"] = {
389737,
},
["Kill Credit: Watcher Log Create Item Only"] = {
389738,
},
["[DNT] Primalist Tomorrow Wave 01 Start"] = {
389744,
},
["[DNT] Flag Quest"] = {
389746,
389747,
389749,
389750,
389751,
389752,
389753,
389754,
389755,
436533,
441562,
449004,
453050,
464288,
464289,
464675,
1252743,
1319262,
1319263,
1319264,
1319265,
1319266,
1319267,
1319268,
1326537,
},
["Braços Fortes"] = {
389757,
400198,
400803,
},
["[DNT] Primalist Tomorrow Wave 02 Start"] = {
389758,
},
["[DNT] Primalist Tomorrow Wave 03 Start"] = {
389759,
},
["[DNT] Primalist Tomorrow Wave 04 Start"] = {
389760,
},
["Suplício Maléfico"] = {
389761,
389845,
},
["Ilusão: Maestria Primeva"] = {
389768,
390839,
},
["Desencantar Jogador"] = {
389769,
},
["Portal para o Chefe da Câmara Lazúli 02"] = {
389770,
},
["Cosmetic Aura: Lasso [DNT]"] = {
389771,
1270783,
},
["[DNT] Dissolve"] = {
389772,
419119,
1314282,
},
["Portal para o Chefe da Câmara Lazúli 03"] = {
389773,
},
["Toque Medonho"] = {
389775,
389868,
},
["Cosmetic Aura: Rake [DNT]"] = {
389776,
},
["Ramo Ilusório: Incandescente"] = {
389777,
},
["Tubarão Escaldado"] = {
389780,
},
["Adorno Ilusório: Fogo"] = {
389782,
390951,
393457,
},
["[DNT] Flying Aura"] = {
389784,
},
["Fragmento de Irideus"] = {
389785,
},
["Portal de Atalho"] = {
389786,
},
["Evento Privado"] = {
389793,
389795,
392679,
392680,
},
["Signos Precisos"] = {
389799,
389828,
},
["Start Timer [DNT]"] = {
389800,
401483,
},
["Amálgama Sapiente"] = {
389801,
390831,
},
["Cosmetic Aura: Jar [DNT]"] = {
389802,
},
["Tomo Pesado"] = {
389804,
},
["Instintos Predatórios"] = {
389808,
},
["Ejeção Piroclástica"] = {
389814,
389825,
389826,
389829,
389830,
389851,
389854,
},
["Signo da Malevolência"] = {
389815,
389858,
389860,
390163,
},
["Lufada Curativa"] = {
389817,
390896,
},
["Sopro Reparador"] = {
389818,
390941,
},
["Sob Asas Vermelhas"] = {
389820,
},
["Carregando Pedra Rúnica"] = {
389821,
},
["Uldaman: Push Dungeon Quest [DNT]"] = {
389822,
},
["[DNT] Hands on Hips!"] = {
389832,
},
["Cosmetic Aura: Watering Can [DNT]"] = {
389833,
394839,
},
["10.0 Dragonriding - Lithragosa Enable Passengers"] = {
389834,
},
["10.0 Dragonriding - Lithragosa Disable Passengers"] = {
389836,
},
["Kill Credit: Tuskarr Incense [DNT]"] = {
389837,
},
["Kill Credit: Fish Offering [DNT]"] = {
389838,
},
["Perdido nas Trevas"] = {
389849,
},
["[DNT] Dragonspawn Holding Paper - Breakable"] = {
389852,
},
["Facility Escape Door Close [DNT]"] = {
389857,
},
["Raining [DNT]"] = {
389862,
},
["Baby's Gore Burst [DNT]"] = {
389863,
},
["Ipko Spirit [DNT]"] = {
389864,
},
["Barragem de Correventos"] = {
389866,
},
["Bombardeira"] = {
389880,
},
["Disparos Serrilhados"] = {
389882,
},
["Runa Flutuante"] = {
389883,
389884,
389885,
},
["Fire Burst (DNT)"] = {
389888,
389891,
389892,
389893,
389894,
},
["Lava Orb Summon (DNT)"] = {
389889,
},
["Zapo-de-chifre Obstruído"] = {
389895,
},
["Broken Fishing Pole Stalker Appearance [DNT]"] = {
389897,
},
["Convergência Arcana"] = {
389898,
1226260,
1232413,
1232414,
1232415,
1232590,
1232596,
1232598,
1232645,
},
["[DNT] Risen Heroes Weapon Kill Credit"] = {
389901,
},
["Desenergizar Prisão Titânica"] = {
389925,
},
["Orb Visual Updater [DNT]"] = {
389939,
},
["[DNT] Clap Ping"] = {
389940,
},
["Evocar Peixão (Futuro Banquete, Cozido)"] = {
389941,
},
["[DNT] Shock Water"] = {
389944,
},
["Recovering Lost Luggage [DNT]"] = {
389945,
},
["Expulsão Voltaica"] = {
389951,
390295,
},
["Illusion Despawn Visual [DNT]"] = {
389955,
},
["Evocar Peixão (Caranguejo)"] = {
389961,
},
["[DNT] Fetter"] = {
389974,
},
["Ignição em Massa"] = {
389979,
389980,
389981,
},
["Shocking Blow [NYI]"] = {
389982,
},
["[DNT] Ambush Event Conclusion"] = {
389983,
},
["Pulverização da Alma"] = {
389985,
1242284,
},
["[DNT] Grounding Spear"] = {
389989,
389993,
390494,
},
["[DNT] Summon Magic Broom"] = {
389990,
},
["Conhecimento e Poder"] = {
389991,
},
["Borda Sinistra"] = {
389992,
389996,
390097,
},
["[DNT] Create Thursday Item - Summon Fish - 1"] = {
389994,
},
["Fúria Temerária"] = {
389997,
},
["Vórtice Calcinante"] = {
389999,
},
["Motocicleta"] = {
390000,
},
["+4 Ferraria"] = {
390067,
},
["Tormento do Berserker"] = {
390123,
},
["Cetro do Espetáculo: Fogo"] = {
390124,
390149,
391196,
},
["Pórtico Antigo: Domínio de Rusza'thar"] = {
390126,
},
["Tormento Titânico"] = {
390135,
},
["Tormento do Espadachim"] = {
390138,
},
["Tormento do Senhor da Guerra"] = {
390140,
},
["Caçada Implacável"] = {
390142,
390212,
457054,
457193,
1235614,
},
["Batida Vulcânica"] = {
390151,
},
["Impacto de Convergência"] = {
390153,
390208,
390214,
},
["Golpes Edazes"] = {
390162,
},
["Maestria de Peste"] = {
390166,
},
["Hadggar do Acampamento Antônidas encontra Brasathal e Cinzala"] = {
390174,
},
["[DNT] Ping Mushroom"] = {
390199,
},
["Shielding players [DNT]"] = {
390201,
},
["[DNT] Shrinking"] = {
390206,
},
["Corrida Desenfreada"] = {
390207,
390355,
390496,
390502,
390531,
390537,
390593,
391739,
},
["Activate Vault Rune [DNT]"] = {
390209,
},
["Sobrecarga de Sangue"] = {
390211,
},
["Garras Congelantes"] = {
390223,
},
["Evocações Arcanas"] = {
390233,
},
["Cetro do Espetáculo: Gelo"] = {
390235,
390273,
391197,
},
["Vísceras Rompidas"] = {
390236,
1247379,
1280645,
},
["Plantar Cogumelo"] = {
390237,
},
["Inactive Vault Rune [DNT]"] = {
390238,
},
["Treinamento de Águia"] = {
390240,
390250,
},
["Lança de Ponta Venenosa"] = {
390245,
458425,
},
["Matéria Fúngica"] = {
390252,
},
["[DNT] Zorig goes home"] = {
390254,
},
["Trigger Explosives (DNT)"] = {
390257,
392616,
},
["Comandante dos Mortos"] = {
390259,
390260,
390264,
},
["Tempos da Corrida de Dragonaria"] = {
390261,
390429,
},
["Shocking Cosmetic"] = {
390265,
390266,
},
["Espiral da Devastação"] = {
390270,
390271,
},
["Contágio Torpe"] = {
390279,
},
["Voar Alto Aprimorado"] = {
390280,
390356,
},
["Descansando com sua Águia"] = {
390281,
390282,
},
["Bubbled Duckling Weekly Blocker [DNT]"] = {
390284,
},
["Descansando com seu Falcão"] = {
390285,
},
["Emersão da Água"] = {
390293,
441746,
},
["Forma de Encolhimento"] = {
390300,
},
["Escamas Enrijecidas"] = {
390301,
397516,
},
["In Fishing Hole: Grimtusk [DNT]"] = {
390304,
},
["Disjunção Arcana"] = {
390305,
},
["Schedule Mail [DNT]"] = {
390307,
},
["Gêiseres Frígidos"] = {
390323,
390327,
390328,
390331,
390332,
390333,
390334,
},
["Diálogo Introdutório do Pássaro"] = {
390325,
},
["Mirada Frígida"] = {
390326,
},
["Detonador do Manitiro"] = {
390349,
},
["Mascote Jovial"] = {
390363,
390391,
390395,
},
["[DNT] Apply Override"] = {
390369,
390477,
390729,
390733,
390737,
390741,
},
["Arcanismo Estabilizante"] = {
390372,
390728,
390732,
390736,
390740,
},
["Sacudir Jarra"] = {
390374,
},
["Talento Temporário"] = {
390376,
},
["Amplificador de Voo Autorizado"] = {
390379,
},
["[DNT] Titan Holographic Memory"] = {
390383,
397542,
},
["Fragmento de Orbe Ancestral"] = {
390384,
390461,
390462,
},
["Fúria dos Aspectos"] = {
390386,
397744,
431286,
},
["Cancel Drink Auras [DNT]"] = {
390387,
},
["Sobrecarga de Planta Elemental"] = {
390392,
},
["Water Funnel [DNT]"] = {
390394,
},
["Energia do Pórtico"] = {
390396,
},
["Channel: Elemental Beam [DNT]"] = {
390402,
},
["10.0 Explorers - Ch1Q6 - NPCs Move for Ch2"] = {
390405,
},
["Conduíte de Dissipação"] = {
390409,
},
["Decomposição Controlada"] = {
390418,
},
["Artefato Titânico Recuperado"] = {
390420,
},
["Dizimação com Granizo"] = {
390422,
390424,
390425,
390431,
390432,
390433,
394466,
394468,
394469,
394471,
394472,
394474,
},
["Pétalas Frígidas"] = {
390423,
},
["10.0. Blues flying to Thladrazsuz (YGR) [DNT]"] = {
390426,
},
["Martelo Quebrável 01"] = {
390427,
},
["Pelagem Muito Confortável"] = {
390444,
},
["Iniciar Missões da Fase 2 do Vale Nebuloso"] = {
390445,
},
["Amigo novo"] = {
390446,
397178,
},
["Ping de Aceitar Missão do Salão dos Aspectos"] = {
390447,
},
["Ativação Concluída"] = {
390448,
},
["Spray Water [DNT]"] = {
390452,
1219703,
},
["Pilha Confortável de Pelagens"] = {
390453,
},
["Escudo Titânico"] = {
390454,
},
["Conversation: Zeppelin Master [DNT]"] = {
390455,
},
["Holding Crab [DNT]"] = {
390456,
},
["Celeridade Titânica"] = {
390457,
},
["Portador da Torrente"] = {
390458,
390459,
390517,
},
["Casco do Evocador da Torrente"] = {
390460,
390497,
},
["Néctar de Panthis"] = {
390466,
},
["Cabeça de Chapelão Oleoso"] = {
390467,
},
["Sementes do Inferno"] = {
390468,
},
["Garras Glaciais"] = {
390469,
390470,
394479,
396708,
},
["Marca do Ártico"] = {
390471,
390472,
},
["Eflúvio Congelante"] = {
390473,
},
["Add Vigor [DNT]"] = {
390475,
},
["Sacudir Pote"] = {
390478,
390503,
390726,
390727,
390730,
390734,
390738,
390742,
441961,
},
["Pórtico Antigo: Observatório do Cimo Celeste"] = {
390491,
},
["Reforço de Cobalto"] = {
390493,
},
["Venderthvan Name Override [DNT]"] = {
390495,
},
["Pórtico Antigo: Vakthros"] = {
390498,
},
["Pórtico Antigo: Algeth'era"] = {
390504,
},
["Vermes e Podridão"] = {
390508,
},
["[DNT] Entrance RP Convo"] = {
390510,
},
["Terra Revolta"] = {
390511,
390512,
390513,
390514,
390541,
390542,
390543,
},
["Elevação Lazúli"] = {
390516,
390618,
390621,
},
["Kill Credit: Watcher Log Collected + Create Item ALT"] = {
390519,
},
["[DNT] Hold Nezzie"] = {
390520,
},
["Pórtico Antigo: Limiar do Éon"] = {
390522,
},
["Clarão Acalorado"] = {
390533,
},
["Arauto da Torrente"] = {
390540,
},
["Destaque do Surto à Frente"] = {
390550,
},
["Destaque de Subir aos Céus"] = {
390555,
},
["[DNT] Tremors - Targeting"] = {
390556,
},
["Jorro do Rio"] = {
390560,
391737,
},
["Mirada de Diurna"] = {
390561,
390569,
},
["Pet Saver Area Trigger"] = {
390562,
},
["A Galeria dos Ninhos"] = {
390573,
394212,
},
["Carregar Lança"] = {
390574,
},
["Paladin Hotfix Test A"] = {
390575,
390629,
},
["Paladin Hotfix Test B"] = {
390576,
390630,
},
["Mina Goblínica"] = {
390580,
398142,
401274,
401275,
},
["Verificação de Saída de Wrathion"] = {
390582,
},
["Corta-lenha"] = {
390583,
391736,
},
["Equipar Lança"] = {
390585,
},
["Pedra Ritual do Monarca"] = {
390592,
390638,
390643,
390646,
390652,
390764,
390827,
390828,
390829,
390830,
390862,
390863,
390866,
390867,
390884,
390886,
390887,
390890,
},
["[DNT] Humanoid Holding Paper"] = {
390594,
},
["Casulo de Teia"] = {
390609,
390791,
},
["Overload - Decay (DNT)"] = {
390611,
},
["Frenesi de Ossos"] = {
390613,
390624,
390805,
390819,
390836,
},
["Das Trevas Surge a Luz"] = {
390615,
390617,
},
["Rapsódia"] = {
390622,
390636,
425500,
},
["Chamado à Ação"] = {
390623,
},
["Doma de Lontruk"] = {
390631,
},
["Purificar Aprimorado"] = {
390632,
},
["Clamor Sísmico"] = {
390633,
396646,
},
["Concede + 1 Moeda: Renome 8"] = {
390634,
},
["Chuva de Destruição"] = {
390635,
390639,
390647,
390683,
390688,
1297093,
1297102,
1297104,
1297105,
1297107,
1297118,
},
["Brasathal do Arquivo Lazúli e Telash Conhece Sindragosa"] = {
390637,
},
["Facção Lazúli"] = {
390640,
},
["Fogos de Artifício Lazúli"] = {
390641,
},
["Punho do Monolito"] = {
390644,
394443,
396317,
428047,
},
["Concede + 1 Moeda: Renome 10"] = {
390645,
},
["Remove Pepper Override Spell [DNT]"] = {
390648,
},
["Terra Ressurgente"] = {
390650,
390653,
},
["Cristal Instável"] = {
390654,
},
["Bênção da Tartaruga de Pedra"] = {
390655,
},
["Concede + 1 Moeda: Renome 13"] = {
390656,
},
["Unstable Crystal (DNT)"] = {
390657,
},
["Concede + 1 Moeda: Renome 15"] = {
390658,
},
["Concede + 1 Moeda: Renome 17"] = {
390659,
},
["Arcana Explosiva"] = {
390660,
},
["In Fishing Hole: Roaring Dragonsprings [DNT]"] = {
390662,
},
["In Fishing Hole: Tyrhold [DNT]"] = {
390663,
},
["In Fishing Hole: Burning Ascent [DNT]"] = {
390664,
},
["Concede + 1 Moeda: Renome 20"] = {
390665,
},
["Grant +1 Currency: Renown 23"] = {
390666,
},
["Desvanecer Aprimorado"] = {
390670,
},
["Bolha de Saída do Ringue"] = {
390671,
},
["Cascalho do Monolito"] = {
390672,
390673,
394446,
394448,
396318,
396320,
428061,
428063,
},
["Caçada Tectônica"] = {
390678,
390679,
390680,
390681,
390801,
394430,
394431,
394432,
394433,
394434,
},
["Aprendiz Brilhante"] = {
390684,
},
["Punição Dolorosa"] = {
390686,
},
["Centelha Volátil"] = {
390690,
},
["Loc 2 Net 2 Controller Aura [DNT]"] = {
390694,
},
["Loc 3 Net 1 Controller Aura [DNT]"] = {
390695,
},
["Loc 3 Net 2 Controller Aura [DNT]"] = {
390698,
},
["Loc 4 Net 1 Controller Aura [DNT]"] = {
390699,
},
["Loc 4 Net 2 Controller Aura [DNT]"] = {
390700,
},
["Loc 5 Net 1 Controller Aura [DNT]"] = {
390701,
},
["Loc 5 Net 2 Controller Aura [DNT]"] = {
390702,
},
["Caule Carnudo"] = {
390703,
},
["Semente de Hidrovida"] = {
390704,
},
["Equilíbrio do Crepúsculo"] = {
390705,
390706,
390707,
},
["Fissura Ígnea"] = {
390715,
390717,
394832,
},
["Tarasek Flamescama"] = {
390716,
},
["Rede Extra - Fontes Dragônicas Rugientes"] = {
390723,
},
["Overload - Frozen (DNT)"] = {
390748,
},
["Overload - Frigid (DNT)"] = {
390751,
390754,
390768,
390769,
},
["Frio Sobrecarregado"] = {
390758,
},
["Verificação da Pedra Ritual da Terra da Tartaruga"] = {
390762,
},
["Energia Trovejante"] = {
390763,
390817,
},
["Esmagamento do Mamute"] = {
390766,
},
["Recuperação Abençoada"] = {
390767,
390771,
},
["Evocador do Caos"] = {
390770,
391218,
},
["Blue Dragonflight over Archives Trigger Aura [DNT]"] = {
390773,
},
["[DNT] Teleport to Camp Aylaag A"] = {
390774,
},
["[DNT] Teleport to Camp Aylaag B"] = {
390775,
},
["[DNT] Teleport to Camp Aylaag C"] = {
390776,
},
["Sindragosa do Arquivo Lazúli e Discussão com Telash"] = {
390779,
},
["Casco de Tartaruga Primeva"] = {
390785,
},
["Cuspe Elétrico"] = {
390788,
},
["Evocar Peixão - Urso de Gelo Primevo"] = {
390789,
},
["10.0 Unique - Azure Span - Tuskarr - Triggered - Elite - Ice Bear (PN)"] = {
390793,
},
["Cancel Aura - Blue Dragonflight over Archives Trigger Aura [DNT]"] = {
390795,
},
["Primal Avatar Cosmetic"] = {
390796,
},
["[DNT] Summon Spiderlings"] = {
390797,
390803,
456121,
463812,
},
["Destruir Item de Missão: Renome 8"] = {
390799,
},
["Destruir Item de Missão: Renome 10"] = {
390807,
},
["Sangue Chamejante Volátil"] = {
390808,
392997,
},
["Destruir Item de Missão: Renome 13"] = {
390810,
},
["Destruir Item de Missão: Renome 15"] = {
390812,
},
["Destruir Item de Missão: Renome 17"] = {
390813,
},
["Destruir Item de Missão: Renome 20"] = {
390814,
},
["Destroy Quest Item: Renown 23"] = {
390815,
},
["Anim Replace [DNT]"] = {
390816,
1239425,
},
["Create Imitation Crab [DNT]"] = {
390820,
},
["Bote Poderoso"] = {
390821,
390822,
391733,
},
["Bastão Rúnico de Dracônio"] = {
390823,
},
["Overload - Windswept (DNT)"] = {
390824,
390841,
390843,
},
["Bastão Rúnico de Khaz'gorita"] = {
390825,
},
["Verificação da Pedra Ritual do Fogo da Tartaruga"] = {
390833,
},
["Dilaceração Primeva"] = {
390834,
391734,
},
["Bênção da Tartaruga Flamejante"] = {
390835,
},
["Raiva da Tartaruga Primeva"] = {
390838,
},
["Veneno da Garra"] = {
390840,
},
["Missiva Dracônica da Engenhosidade"] = {
390847,
},
["Missiva Dracônica da Desenvoltura"] = {
390848,
},
["Missiva Dracônica da Multicriação"] = {
390849,
},
["Missiva Dracônica da Velocidade de Criação"] = {
390850,
},
["Missiva Dracônica da Finesse"] = {
390851,
},
["Missiva Dracônica da Percepção"] = {
390852,
},
["Missiva Dracônica da Destreza"] = {
390853,
},
["Bastão de Desencantamento de Hadggar"] = {
390855,
},
["Esporos Revigorantes"] = {
390856,
415252,
415375,
415377,
415383,
},
["[DNT] Drake Grotto WQ - 1 - Kill Credit"] = {
390857,
},
["Evocar Peixão - Elemental da Água Primeva"] = {
390858,
},
["Event Ping [DNT]"] = {
390859,
},
["Verificação da Pedra Ritual da Água da Tartaruga"] = {
390868,
},
["Bênção da Tartaruga Marinha"] = {
390869,
},
["Dance! [DNT]"] = {
390870,
390871,
390901,
},
["Garras Apodrecidas"] = {
390873,
390940,
},
["Abertura da Algibeira"] = {
390875,
},
["Planáguas Iskaaras"] = {
390876,
},
["Voo Aprimorado"] = {
390877,
390878,
392564,
},
["Estribilho Curativo"] = {
390881,
390885,
},
["[DNT] Throw Net - Override Button"] = {
390882,
},
["Envigoramento Elemental"] = {
390891,
},
["Varreforja"] = {
390892,
390897,
},
["Bolhas de Sabão"] = {
390894,
},
["Verificação da Pedra Ritual do Vento da Tartaruga"] = {
390898,
},
["Bênção da Tartaruga do Vento"] = {
390899,
},
["Arremessar Buquê"] = {
390907,
427700,
},
["Carga Duradoura"] = {
390911,
},
["Sementes Detonantes"] = {
390912,
390915,
},
["Salva Atroz"] = {
390916,
390922,
390923,
390924,
392135,
395654,
},
["Toque da Tartaruga Primeva"] = {
390917,
},
["Detonação de Semente"] = {
390918,
454312,
},
["Impacto Chocante"] = {
390920,
390921,
397341,
},
["Evocar Canaz das Cinzas 2"] = {
390928,
390931,
},
["Evocar Canaz das Cinzas 3"] = {
390929,
},
["Garras da Tempestade"] = {
390930,
},
["Saliva Escorregadia"] = {
390934,
391740,
},
["[DNT] Spell Active Aura - Eclipse Lake WQ 02"] = {
390935,
},
["Desejo da Tartaruga Primeva"] = {
390936,
},
["[DNT] Watergliders - Override Button"] = {
390937,
},
["Agitação"] = {
390938,
},
["Evocar Peixão (Futuro Banquete)"] = {
390939,
},
["Ferroada Dardejante"] = {
390942,
390944,
},
["Cataclismo Elétrico"] = {
390943,
390957,
390958,
390959,
390960,
390963,
390965,
391036,
},
["[DNT] Carefree Drakerider Rider"] = {
390945,
},
["Frozen Channel: Read Floating Book (Dragon) (BlueFX) [DNT]"] = {
390946,
},
["Prece"] = {
390947,
},
["Dragonriding: Reset [DNT]"] = {
390950,
},
["Dispersão de Magma"] = {
390952,
390953,
390955,
390969,
390970,
},
["Administração de Crises"] = {
390954,
},
["[DNT] Cancel Spells - Eclipse Lake WQ 02"] = {
390966,
},
["Ecos Prismáticos"] = {
390967,
},
["Frenesi Famélico"] = {
390968,
},
["Break Chains (DNT)"] = {
390973,
},
["Invocação Primeva"] = {
390975,
390986,
391075,
391076,
391122,
},
["Reticle [DNT]"] = {
390976,
},
["Orações dos Virtuosos"] = {
390977,
},
["Pontífice"] = {
390980,
390989,
},
["[DNT] Cancel Net - Eclipse Lake WQ 02"] = {
390985,
},
["Tecelume"] = {
390992,
390993,
},
["Voz da Harmonia"] = {
390994,
},
["RTC [DAO] Dracthyr Arrive at Orgrimmar [DNT]"] = {
390998,
},
["RTC [DAS] - Dracthyr Arrive at Stormwind [DNT]"] = {
390999,
},
["Evocar Podrinhos"] = {
391002,
391003,
},
["Recusa a Morrer"] = {
391006,
},
["Mensagem Urgente do Arauto"] = {
391008,
},
["Maintain Aura: Herald Flaps [DNT]"] = {
391009,
},
["Corsário"] = {
391012,
},
["Torrente Frígida"] = {
391019,
391020,
391021,
391022,
395873,
},
["Arcana Meio Estabilizada"] = {
391023,
391025,
},
["Orbe de Arcana"] = {
391024,
},
["Barreira de Nuvem de Tempestade"] = {
391031,
},
["Garras Primevas"] = {
391037,
393617,
},
["Nevasca Localizada"] = {
391038,
},
["Atmosfera Convergente"] = {
391039,
391040,
},
["Channel: Earth Orb [DNT]"] = {
391041,
},
["Pedra de Regresso do Sábio dos Ventos Ohn'ir"] = {
391042,
},
["Turbilhão Talhante"] = {
391043,
391044,
},
["Sangramento Aterrador"] = {
391045,
},
["Pistola"] = {
391046,
391819,
},
["Morsapalooza Feliz"] = {
391048,
391067,
391069,
391070,
391071,
391072,
391073,
391074,
},
["Escudo Tonante da Tormenta"] = {
391050,
391130,
1306373,
1306375,
1310355,
1310361,
1310363,
1311769,
},
["Harmonia Telúrica"] = {
391051,
},
["Peixepalooza dos Morsanos Felizes"] = {
391052,
391053,
391059,
391060,
391061,
391062,
391063,
391064,
391065,
},
["Domador de Feras"] = {
391080,
391349,
401913,
401924,
},
["Broto Preservador"] = {
391081,
},
["Fragmented Memory Missile [DNT]"] = {
391087,
},
["Refinar Plantas - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
391088,
438811,
},
["Refinar Plantas - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
391089,
438812,
},
["Borrifo Grande"] = {
391091,
391629,
414626,
},
["Seleção de Dano"] = {
391096,
418124,
},
["Empalamento Perfurante"] = {
391098,
391788,
},
["Evangelismo Negro"] = {
391099,
},
["Evitar Seleção"] = {
391100,
},
["Empurrar Bola de Neve"] = {
391103,
},
["Pegar Machado"] = {
391105,
1291451,
},
["Presença Aterradora"] = {
391107,
445268,
445275,
1258804,
1288624,
1288635,
},
["Cancel Axe [DNT]"] = {
391108,
},
["Duroz Axe Stalker Appearance 2 [DNT]"] = {
391111,
},
["Proteção dos Dragões Caídos"] = {
391117,
392255,
},
["Sopro de Gelo Mágico"] = {
391118,
391120,
},
["[DNT] Snowball Size"] = {
391119,
},
["Cutting Winds [DNT]"] = {
391121,
},
["Sombras Perfurantes"] = {
391125,
391128,
1316791,
1316802,
1316803,
1316804,
1316805,
},
["Conversation Aura: Talk/Cheer/Laugh [DNT]"] = {
391126,
},
["Conversation Aura: Talk/Laugh [DNT]"] = {
391127,
},
["[DNT] Area Aura - Drake Grotto"] = {
391131,
},
["Invocação Suprema"] = {
391132,
},
["Fish Bolts Away (cosmetic)"] = {
391135,
},
["[DNT] Centaur Chef's Hat"] = {
391139,
},
["Fish Bolts Away (cosmetic, lava)"] = {
391141,
},
["Zelote Inigualável"] = {
391142,
},
["[DNT] Dryad Waiter"] = {
391145,
},
["[DNT] Destroy Snowball"] = {
391146,
391342,
},
["Ninho de Ovos Obsidianos"] = {
391148,
391155,
395437,
},
["[DNT] Tremor"] = {
391149,
391150,
},
["[DNT] Free Guard - Ping"] = {
391153,
},
["Bola Rolando"] = {
391157,
391360,
},
["Dragonete Obsidiano"] = {
391162,
391163,
391164,
391167,
391168,
391169,
391317,
391332,
391334,
395439,
},
["Bisquius Visual [DNT]"] = {
391170,
},
["[DNT] Kill Credit - Rebellious Cliffs WQ"] = {
391173,
},
["Berserk: Coração do Leão"] = {
391174,
},
["Cosmetic - Hold Meat"] = {
391175,
},
["Varinha de Casca Retorcida Encantada"] = {
391176,
},
["Salva de Chamas Ancestrais"] = {
391177,
391180,
391182,
},
["Tocha do Despertar Primevo"] = {
391179,
},
["Landing RTC Blocker Aura [DNT]"] = {
391181,
},
["Landing RTC Blocker Aura Cancel [DNT]"] = {
391184,
},
["Extrato de Invocação Primevo"] = {
391185,
},
["Mexer"] = {
391187,
391188,
391190,
},
["Chama de Dragonete"] = {
391193,
395315,
411735,
},
["Ferver"] = {
391195,
},
["Transformação de Ovo Obsidiano"] = {
391199,
391201,
},
["Rupturas Sísmicas"] = {
391204,
391206,
391217,
391220,
467066,
},
["[DNT] Icy Boulder"] = {
391207,
},
["Orações Revitalizantes"] = {
391208,
},
["Ping do Dragonete Obsidiano"] = {
391210,
391211,
391212,
},
["[DNT] Storms - Not Valid For Storms"] = {
391219,
},
["Harmonização com Água Cadente"] = {
391222,
},
["Seated (Med Chair) Talk>Talk [DNT]"] = {
391224,
},
["Conversation Aura: Seated Talk/Exclamation [DNT]"] = {
391225,
},
["Begin Ritual Position [DNT]"] = {
391227,
},
["Toque Enlouquecedor"] = {
391228,
391232,
},
["Exclamation>Yes (Seated Med Chair) [DNT]"] = {
391229,
},
["Ira de Tarjin"] = {
391231,
},
["Serviço Divino"] = {
391233,
},
["Dispositivo de Imortalidade Limitada"] = {
391239,
},
["Imortalidade Limitada"] = {
391241,
397013,
},
["Estoque de Suprimentos"] = {
391245,
},
["Find Supply Laden Humanoids (DNT)"] = {
391248,
},
["Roll For Supply Laden (DNT)"] = {
391249,
391250,
391258,
391259,
},
["Engenho de Tyr Eletrizado"] = {
391252,
},
["Find Supply Laden Beasts  (DNT)"] = {
391256,
},
["Throw Orb [DNT]"] = {
391262,
},
["Ice Hole Freezing [DND]"] = {
391263,
},
["Ferido 30%"] = {
391266,
},
["Castigo Telúrico"] = {
391268,
391269,
},
["Reflexos Afiados"] = {
391271,
1271964,
},
["Tempestade Gelada"] = {
391272,
391376,
391425,
},
["Lâmina Acelerada"] = {
391275,
},
["Generic - Scale NPC by 70%"] = {
391276,
},
["[DNT] Snowman!"] = {
391277,
},
["Dracthyr Starting Experience - Stormwind Gate Scene Cancel [DNT]"] = {
391278,
},
["Dracthyr Starting Experience - Orgrimmar Gate Scene Cancel [DNT]"] = {
391279,
},
["Energia Desenfreada"] = {
391280,
392086,
},
["Espíritos Atormentados"] = {
391284,
},
["Armadura Trovejada"] = {
391285,
},
["Perigo Deslizante"] = {
391287,
},
["Dor da Morte"] = {
391288,
391371,
},
["Oferenda de Merithra"] = {
391289,
},
["Dragonete Chamuscado"] = {
391292,
391533,
411734,
},
["Garras da Violação Temporal"] = {
391293,
},
["Sombras Aprisionadas"] = {
391296,
},
["Catarse"] = {
391297,
391314,
391321,
405029,
},
["Estilhaço Elemental"] = {
391304,
},
["Precipitação Infusa"] = {
391306,
391592,
396351,
396412,
396538,
},
["Criar Cathan Próxima"] = {
391307,
},
["Brisa Crescente"] = {
391311,
},
["Embrulhado com Tecido"] = {
391312,
},
["Mergulho Rasante"] = {
391313,
391707,
391725,
},
["Reação Explosiva"] = {
391322,
396365,
},
["Nokhudon Proving Grounds VO Cooldown Aura Player Death"] = {
391325,
},
["Salva Sísmica"] = {
391326,
391328,
391329,
391333,
391856,
391858,
391859,
},
["Teleporte do Ataque Primevista ao Acampamento Antônidas"] = {
391335,
},
["Lançamento Inverso"] = {
391336,
412385,
},
["Insânia"] = {
391338,
},
["Renovar Potencializado"] = {
391339,
430538,
},
["Convocar Dragonete Obsidiano"] = {
391340,
},
["Rajada Poderosa"] = {
391341,
},
["The Boulder[DNT]"] = {
391343,
},
["[DNT] Snowball Periodic Scale"] = {
391344,
},
["O Pedregulho"] = {
391346,
391350,
391666,
391670,
391678,
391684,
391742,
},
["Rasgar e Cortar"] = {
391347,
468633,
1214614,
1231388,
1240436,
1287650,
},
["Alvo de Repulsão da Plataforma Lateral"] = {
391351,
},
["Cancelar Recebimento de Bênção da Água Cadente"] = {
391352,
},
["Mensagem dos Maruuk"] = {
391357,
},
["Maintain Aura: Hunting Bird [DNT]"] = {
391358,
},
["[test] Fire Breath RTPC"] = {
391361,
},
["Mensagem de Iskaara"] = {
391365,
},
["Maintain Aura: Rowie [DNT]"] = {
391366,
},
["Camouflage Visual"] = {
391372,
},
["Botão de Aplicação para Criação da Fagulha"] = {
391373,
},
["[DNT] Conditioned Shiny Visual"] = {
391375,
391377,
391379,
},
["Tempos de desespero"] = {
391381,
},
["Pés Pesados"] = {
391383,
},
["Pira Magmática"] = {
391384,
},
["Rasgo Incandescente"] = {
391385,
},
["Definir Nível da Pedra-chave: 36"] = {
391388,
},
["Definir Nível da Pedra-chave: 37"] = {
391390,
},
["Definir Nível da Pedra-chave: 38"] = {
391391,
},
["Definir Nível da Pedra-chave: 39"] = {
391392,
},
["Definir Nível da Pedra-chave: 40"] = {
391393,
},
["Weapon Visual Kolgar 2 [DNT]"] = {
391394,
},
["Coração Vil Errático"] = {
391397,
},
["Olho Injetado"] = {
391398,
},
["Irrupção da Insanidade"] = {
391399,
409129,
},
["Açoite Mental: Insanidade"] = {
391401,
391403,
},
["Cobertura de Decomposição"] = {
391404,
391463,
},
["Kolgar Conditional Transform [DNT]"] = {
391405,
},
["Hochenblume"] = {
391406,
},
["[teste] Feitiços Potencializados RTPC v2"] = {
391408,
},
["Harmonia da Flamejade"] = {
391412,
},
["Gnoll Back Banner x3 [DNT]"] = {
391413,
},
["Garras do Mar"] = {
391414,
461781,
},
["Hochenblume Exuberante"] = {
391415,
},
["[DNT] Salute!"] = {
391416,
1316701,
},
["Movimento do Oceano"] = {
391417,
391426,
391744,
461784,
},
["Loreweaver's Shield TBD"] = {
391420,
},
["Ocean's Motion[DNT]"] = {
391422,
},
["Hochenblume Levado pelo Vento"] = {
391431,
},
["Quebra-pedra"] = {
391441,
414552,
},
["[DNT] Gelikyr Overlook Ice Beam"] = {
391442,
},
["Wrath of the Sea[DNT]"] = {
391443,
391573,
461801,
},
["Papoula Borbulhante"] = {
391444,
},
["Ira do Mar"] = {
391445,
391449,
461785,
461789,
},
["Casca Retorcida"] = {
391447,
},
["Pick Renown Quest Giver Maintain Aura [DNT]"] = {
391448,
},
["Carta Evocada"] = {
391451,
},
["Limpeza de Palato"] = {
391453,
},
["Wrath of the Sea [DNT]"] = {
391455,
391456,
391462,
391464,
391465,
391466,
391467,
391468,
391469,
391478,
391483,
391484,
391486,
391487,
391490,
391494,
391569,
},
["Potencialização da Lava"] = {
391457,
},
["Solo Sanguíneo"] = {
391458,
391459,
},
["Hochenblume Frígido"] = {
391460,
},
["Cristal Levemente Gélido"] = {
391461,
},
["Esporos Purificantes"] = {
391471,
391577,
414883,
414884,
},
["Criação de Equipamentos de Pesca do Távio"] = {
391473,
},
["Area Trigger Death Count TEST"] = {
391474,
},
["Inalação Obsidiana"] = {
391482,
},
["Cancel Maintain Auras [DNT]"] = {
391485,
1279784,
},
["Poeira Reativa"] = {
391488,
391570,
},
["Obsidian Inhale Trigger"] = {
391489,
},
["Hochenblume Decomposto"] = {
391492,
},
["Minério Fumegante"] = {
391493,
},
["Hochenblume Tocado pelos Titãs"] = {
391496,
},
["Impacto de Dragonete"] = {
391497,
411736,
},
["Hochenblume em Fúria"] = {
391498,
},
["Quebra-pedra em Fúria"] = {
391499,
},
["Quebra-pedra Decomposta"] = {
391500,
},
["Quebra-pedra Frígida"] = {
391501,
},
["Quebra-pedra Exuberante"] = {
391502,
},
["Quebra-pedra Tocada pelos Titãs"] = {
391503,
},
["Quebra-pedra Levada pelo Vento"] = {
391504,
},
["Papoula Borbulhante em Fúria"] = {
391505,
},
["Casca Retorcida em Fúria"] = {
391506,
},
["Papoula de Bolha Decomposta"] = {
391507,
},
["Casca Retorcida Decomposta"] = {
391508,
},
["Papoula Borbulhante Frígida"] = {
391509,
},
["Casca Retorcida Frígida"] = {
391510,
},
["Papoula Borbulhante Exuberante"] = {
391511,
},
["Papoula Borbulhante Decomposta"] = {
391512,
},
["Papoula de Bolha Tocada pelos Titãs"] = {
391513,
},
["Casca Retorcida Tocada pelos Titãs"] = {
391514,
},
["Papoula de Bolha Levada pelo Vento"] = {
391515,
},
["Casca Retorcida Levada pelo Vento"] = {
391516,
},
["Papoula Borbulhante Levada pelo Vento"] = {
391520,
},
["Guepardo de Caça"] = {
391522,
391575,
},
["Guepardo Fugitivo"] = {
391523,
391579,
391580,
},
["Annoying Protowhelp: Target Selector [DNT]"] = {
391524,
},
["Bocarra Escancarada de Algeti"] = {
391525,
},
["Protodragonete Irritante"] = {
391526,
},
["Camuflagem Superior"] = {
391529,
},
["Fire Breath: Target Selector [DNT]"] = {
391530,
417199,
},
["Mão Cortada"] = {
391531,
},
["Murça de Emboscada"] = {
391532,
},
["Orientação de Ashamane"] = {
391538,
391548,
421440,
421442,
1244546,
},
["[DNT] [IGC] Return to the Seat of the Aspects"] = {
391543,
},
["Marcha das Trevas"] = {
391546,
391547,
},
["Sobrecarregar Planta Tocada pelos Titãs"] = {
391557,
},
["Sobrecarga de Planta em Fúria"] = {
391558,
},
["Sobrecarregar Planta Varrida pelo Vento"] = {
391560,
},
["Sobrecarga de Planta Congelada"] = {
391562,
},
["Fishing (Tuskarr Pole + Giant Bobber) [DNT]"] = {
391563,
},
["Sobrecarga de Planta Decomposta"] = {
391564,
},
["Calafrio Insidioso"] = {
391566,
391568,
},
["Tintura Dracônica"] = {
391574,
391662,
},
["Aura de Agro Reduzida"] = {
391576,
},
["[DNT] RP Combat aura - periodic"] = {
391583,
},
["Desaparecimento do Gelo"] = {
391587,
},
["Lit [DNT]"] = {
391588,
},
["Costeletas no Carvão"] = {
391589,
},
["Porter Calcinada"] = {
391590,
},
["Chá de Folha-prata com Limão"] = {
391594,
411178,
},
["Chá de Cinzanilha com Canela"] = {
391596,
},
["Ovo Rubi Nascente"] = {
391597,
391604,
391606,
391607,
394417,
394418,
394419,
394421,
394422,
},
["[DNT] Start PT Chest Scenario"] = {
391598,
},
["[DNT] Spawn PT Lootable Chest"] = {
391601,
},
["Torta de Amoras de Aruunem"] = {
391603,
},
["Fantasia de Centauro de Baixo Orçamento"] = {
391605,
391608,
},
["Criar Infusão Primeva Concentrada"] = {
391609,
},
["Ventos Aprisionantes"] = {
391610,
},
["Acúmulo Estático"] = {
391612,
1308442,
1308447,
1308486,
},
["Espeto de Flor das Torres de Pedra"] = {
391615,
},
["Salada dos Sonhos Druídica"] = {
391618,
412533,
},
["Soco da Fruta-do-dragão"] = {
391619,
},
["Lagosta Escaldada Azsuniana"] = {
391620,
},
["Nuvem de Veneno Ancestral"] = {
391621,
},
["Transports - Crew Runs On (DNT)"] = {
391623,
391691,
},
["Vinho Arcano Vintage Raro"] = {
391624,
},
["Sopro da Sombra"] = {
391625,
},
["Bagre Caramelizado do Capitão"] = {
391626,
},
["Coquetel de Camarão Mantídeo"] = {
391628,
},
["KC: Campfire [DNT]"] = {
391630,
},
["Leite de Cabra de Venrik"] = {
391635,
412535,
},
["[DNT] Dust Kick-up Passenger"] = {
391636,
},
["Essência do Vulto de Solethus"] = {
391637,
},
["[DNT] Cancel Dust Kick-up Passenger"] = {
391638,
},
["Ameaça a Todos os Jogadores"] = {
391639,
},
["[DNT] Start PT Timer"] = {
391640,
},
["Lámen de Névoa Marinha Grelhado"] = {
391641,
},
["Rolinhos do Imperador Fritos"] = {
391643,
},
["Frostbite's KC: Campfire Catch Up Aura [DNT]"] = {
391644,
},
["Pimentas Recheadas com Queijo Roquefort"] = {
391645,
412536,
},
["Channel: Red Magic [DNT]"] = {
391646,
},
["Channel: Red Magic Enchant [DNT]"] = {
391647,
},
["Atiradeira de Balas"] = {
391648,
},
["Bombas Grudentas"] = {
391650,
404439,
404442,
1262384,
1321570,
},
["Rápido no Gatilho"] = {
391651,
},
["Pórtico Antigo: Santuário Sombreado"] = {
391652,
},
["Bolo de Romã Picante"] = {
391653,
412537,
},
["Channel: Red Magic - Moving [DNT]"] = {
391654,
},
["[DNT] Elemental Spawn"] = {
391655,
394534,
},
["Deleite de Panacota de Fruta-corvo"] = {
391657,
},
["Coleta de Tintura Dracônica"] = {
391658,
},
["Fluxo de Gelo"] = {
391659,
},
["Estalagmite"] = {
391660,
},
["Channel: Carry Bookstack [DNT]"] = {
391661,
391663,
},
["Espresso Escolhido por Moira"] = {
391664,
},
["[DNT] Squish Bug"] = {
391665,
},
["Arremessar Tintura Dracônica"] = {
391667,
},
["Suprimentos Corrompidos"] = {
391672,
391674,
},
["Won't Light Until RP Is Done [DNT]"] = {
391675,
},
["Destroy Foci (DNT)"] = {
391676,
},
["Mutação Dracônica"] = {
391677,
},
["A bússola encantada"] = {
391679,
},
["Channel: Read Dragon Book (SitChair) [DNT]"] = {
391680,
},
["Poder Obsidiano"] = {
391681,
},
["Criar Infusão Primeva"] = {
391682,
},
["Eating Fish [DNT]"] = {
391687,
},
["Remover 1 Energia de Pórtico"] = {
391692,
},
["Bandeja de Queijos Finos Taladorianos"] = {
391693,
412534,
},
["Expelir Influxo"] = {
391694,
391699,
},
["Corrente Letal"] = {
391696,
391711,
411001,
413562,
},
["[DNT] Self Healing Aura"] = {
391698,
},
["Estraçalhar com Garras Duplas"] = {
391700,
},
["Fire Wall Protection (DNT)"] = {
391701,
},
["Gryphon Goggles & Engineering Gear [DNT]"] = {
391708,
},
["Ferocidade Desenfreada"] = {
391709,
391710,
},
["Card de Hearthstone na Mão"] = {
391712,
},
["Channel: Look Through Spyglass (Gnome Female) [DNT]"] = {
391721,
},
["Cristal Um Pouco Gélido"] = {
391728,
},
["Cristal Moderadamente Gélido"] = {
391729,
},
["Cristal Muito Gélido"] = {
391730,
},
["Golpe do Tufão"] = {
391732,
400355,
},
["Kill Credit: Watcher Log Collected + Create Item - OG"] = {
391745,
},
["Kill Credit: Watcher Log Collected Credit Only"] = {
391746,
},
["Pétalas de Riterém"] = {
391747,
},
["Farpas de Cardo Garrado"] = {
391748,
},
["Dádiva do Bosque"] = {
391749,
},
["Folhas de Terata"] = {
391750,
},
["Bulbos de Sino do Rio"] = {
391751,
},
["Pétalas de Presadente"] = {
391752,
},
["Frutinhas de Inverno"] = {
391753,
},
["Pragumelo"] = {
391754,
},
["Orbe Meridiano"] = {
391756,
},
["Fibras de Lactina"] = {
391758,
},
["Frutas de Cipestre"] = {
391759,
},
["Maldição do Tesouro do Dragão"] = {
391762,
},
["Extrato de Títia"] = {
391763,
},
["Extrato de Títia Magenta"] = {
391764,
},
["Carapaça de Magma"] = {
391765,
},
["Fibras de Flor de Trepadeira"] = {
391766,
},
["Semente de Gratona"] = {
391767,
},
["Raiz de Thaldraszus"] = {
391768,
},
["Erupção do Dragão"] = {
391769,
391770,
391771,
391772,
391773,
392540,
},
["Que beleza, o que vai ter hoje na mesa?"] = {
391775,
},
["Armário dos Mantos Infinitos"] = {
391776,
391777,
391789,
392003,
},
["[DNT] Flag Tracking Quest: Garden Party - 0X - Start"] = {
391778,
},
["[DNT] Flag Tracking Quest: Garden Party - XX - End"] = {
391779,
},
["Armário de Mantos de Wrathion"] = {
391780,
},
["Cortar Feridas Abertas"] = {
391785,
391786,
},
["[DNT] Fish Food"] = {
391787,
},
["Pisões Sísmicos"] = {
391790,
391794,
391795,
391801,
391820,
391826,
391827,
391829,
391830,
393340,
},
["Manto da Garça Fabuloso"] = {
391796,
},
["Dragonwhelp Wear Hat: Witch [DNT]"] = {
391797,
},
["Cetro do Espetáculo: Ar"] = {
391806,
393353,
393356,
},
["Cetro do Espetáculo: Terra"] = {
391807,
393369,
393370,
},
["Cetro do Espetáculo: Ordem"] = {
391808,
393373,
393375,
},
["Adorno Ilusório: Gelo"] = {
391809,
393410,
},
["Adorno Ilusório: Ar"] = {
391810,
393415,
},
["Adorno Ilusório: Terra"] = {
391811,
393422,
},
["Adorno Ilusório: Ordem"] = {
391812,
393440,
},
["Ilusão: Ar Primevo"] = {
391813,
392448,
},
["Ilusão: Terra Primeva"] = {
391814,
392469,
},
["Ilusão: Fogo Primevo"] = {
391815,
392473,
},
["Ilusão: Gelo Primevo"] = {
391816,
392475,
},
["Réplica da Mortalha da Determinação"] = {
391822,
},
["Gorloc Shore Field Experiment Cancel [DNT]"] = {
391824,
},
["Réplica de Xing-Ho, Sopro de Yu'lon"] = {
391831,
},
["Velocidraco Pairavento: Armadura Prata e Azul"] = {
391832,
},
["Draco do Planalto: Armadura Prata e Azul"] = {
391834,
},
["Xing-Ho, Sopro de Yu'lon"] = {
391835,
391843,
},
["Dracarisco do Penhasco: Armadura Prata e Azul"] = {
391836,
},
["Draco do Planalto: Armadura Aço e Amarelo"] = {
391845,
},
["Dracarisco do Penhasco: Armadura Aço e Amarelo"] = {
391846,
},
["Réplica de Jina-Kang, Bondade de Chi-Ji"] = {
391847,
},
["Velocidraco Pairavento: Armadura Aço e Laranja"] = {
391848,
},
["Jing-Kang, Bondade de Chi-Ji"] = {
391857,
},
["Réplica de Qian-Le, Coragem de Niuzao"] = {
391862,
},
["Qian-Le, Coragem de Niuzao"] = {
391863,
},
["Manto das Más Escolhas"] = {
391868,
},
["Tenacidade do Tigre"] = {
391872,
391873,
391874,
},
["Embalo Frenético"] = {
391875,
391876,
},
["Cancel (DNT)"] = {
391884,
391887,
391902,
397390,
397404,
468722,
1214900,
1266304,
},
["Manto Energizado"] = {
391886,
392079,
},
["Estalag-força"] = {
391893,
391895,
391899,
391905,
391907,
391912,
391917,
391920,
391921,
391922,
391923,
391924,
391925,
391927,
391928,
391929,
391930,
391931,
391932,
391933,
391935,
391936,
391937,
391938,
391941,
391942,
391943,
391945,
},
["Manto Roxo Poderoso"] = {
391897,
},
["Fist Weapon Visual - Drakonid Breaker [DNT]"] = {
391901,
},
["[DNT] Shrink"] = {
391904,
},
["Combinação de Capa e Capuz Pretos"] = {
391906,
},
["Investida Gargalhante"] = {
391913,
391919,
},
["Emboscada Elemental"] = {
391914,
},
["Flor de Fada Magicamente Mágica"] = {
391949,
},
["Manto Levemente Corrompido"] = {
391950,
},
["Escudo de Fada Magicamente Mágico"] = {
391952,
},
["Velocidade de Fada Magicamente Mágica"] = {
391954,
},
["Jogar Armadilha de Água"] = {
391963,
392244,
392247,
},
["Hold Stone Figure [DNT]"] = {
391966,
},
["Pingente Prestigioso de Proteção de Chispipo"] = {
391968,
},
["Escudo de Proteção do Vento de Chispipo"] = {
391973,
},
["Lâmina da Devoradora de Tempestade"] = {
391975,
},
["Pipspark's Wind Shield of Protection Dummy"] = {
391976,
},
["Sobressurto"] = {
391977,
445030,
},
["Rasgaveia"] = {
391978,
},
["Carry Rock [DNT]"] = {
391981,
},
["Evocar Portal Primevista"] = {
391984,
},
["Dragon Isles All Creatures Spawn Spell (DNT)"] = {
391986,
391987,
},
["Carregado pela Tempestade"] = {
391989,
394572,
394581,
439476,
},
["Investida Concentrada"] = {
391992,
394582,
},
["Carga Dispersa"] = {
391993,
392196,
394583,
395781,
},
["Boleadeiras Enredantes"] = {
391999,
},
["Raszageth Phase Transition Info Dummy"] = {
392000,
},
["Patinho Bem Alimentado"] = {
392001,
392004,
392005,
392157,
},
["Recompensa da Série de Missões: Essência Engarrafada"] = {
392002,
},
["Chifre Amassado de Grufoso"] = {
392008,
},
["Investida de Grufo"] = {
392009,
392011,
},
["Bode Surpresa"] = {
392010,
392064,
},
["Esmagamento de Golem"] = {
392013,
442924,
442928,
452009,
1239731,
},
["Perseguição Sísmica"] = {
392014,
392015,
392016,
392017,
},
["Clima Ígneo"] = {
392018,
392028,
},
["Ponto de ebulição"] = {
392021,
392022,
},
["Djaradin Sentado"] = {
392024,
},
["[DNT] Aggro VO Check"] = {
392026,
},
["Sobreposição de Exibição de Energia"] = {
392029,
},
["Jorros Escaldantes"] = {
392033,
392035,
392037,
392043,
},
["Ventania Condensada"] = {
392034,
392048,
392049,
},
["Arrasto do Orbe Estilhaçado"] = {
392039,
392040,
},
["Espírito Livre"] = {
392042,
},
["Clima Gélido"] = {
392044,
392045,
},
["Clima Tempestuoso"] = {
392046,
392050,
},
["[Debug de Raszageth] Desenergiza Prisões Titânicas em 10%"] = {
392047,
},
["Clima Terreno"] = {
392052,
392056,
},
["Batalha do Dragão"] = {
392057,
},
["Réplica de Gong-Lu, Força de Xuen"] = {
392067,
},
["Wind - centaur flavor [DNT]"] = {
392068,
392102,
392107,
392112,
},
["Gong-Lu, Força de Xuen"] = {
392069,
},
["Enviar Ping para Espírito Caído"] = {
392070,
},
["Flores da Fonte"] = {
392071,
},
["Manto Emplumado Fabuloso"] = {
392074,
},
["[DNT] Ping Softpaw"] = {
392076,
},
["[DNT] Generic Sound Squisher - Object Obliterator"] = {
392077,
1294001,
},
["[DNT]Energy Display Override Aura"] = {
392081,
},
["Célula Arcana Instável"] = {
392090,
392100,
392104,
392148,
},
["Série de Missões: Escalada"] = {
392092,
},
["Série de Missões: Catalogação"] = {
392095,
},
["Areias Erosivas"] = {
392097,
},
["Esmagador de Ferro"] = {
392098,
397432,
397442,
397443,
397444,
},
["Sono Estimulante"] = {
392099,
392101,
392103,
},
["Rugido das Areias"] = {
392106,
392113,
},
["Wearing Hot Springs Lei [DNT]"] = {
392109,
},
["[DNT] Summon Snowman Base"] = {
392114,
},
["Lenhocórdis Regenerativo"] = {
392116,
392117,
},
["Cancelar Disfarce"] = {
392120,
},
["[DNT] Achievement Credit - Earth"] = {
392121,
},
["[DNT] Match Size"] = {
392122,
},
["Flanco Muito Apimentado"] = {
392123,
412531,
},
["Abraço do Sonho"] = {
392124,
392146,
392147,
},
["Livro de Teleporte"] = {
392130,
392139,
},
["Wearing a Mud mask [DNT]"] = {
392134,
},
["Esfera Arcana Instável"] = {
392136,
392137,
392138,
},
["[DNT] Achievement Credit - Air"] = {
392140,
},
["Vazão de Lava"] = {
392141,
392145,
},
["[DNT] Achievement Credit - Fire"] = {
392142,
},
["[DNT] Achievement Credit - Water"] = {
392143,
},
["[DNT]Gazebo Junk Kill Credit Spell"] = {
392144,
},
["[DNT] Despawn Aura"] = {
392154,
433387,
1295344,
},
["[DNT] Pushed Snowball"] = {
392155,
},
["Aventureiro Patinho"] = {
392158,
392246,
},
["Pedra do Poder Lazúli"] = {
392164,
392165,
392166,
},
["Traje de Domingo do Tirisgarde"] = {
392169,
},
["Rosa do Vale"] = {
392170,
392171,
},
["DNT - Dragonscale Expedition - Rank 02 Unlock Quest"] = {
392172,
},
["DNT - Dragonscale Expedition - Rank 03 Unlock Quest"] = {
392173,
},
["DNT - Dragonscale Expedition - Rank 04 Unlock Quest"] = {
392174,
},
["DNT - Dragonscale Expedition - Rank 05 Unlock Quest"] = {
392175,
},
["DNT - Dragonscale Expedition - Rank 07 Unlock Quest"] = {
392176,
},
["DNT - Dragonscale Expedition - Rank 09 Unlock Quest"] = {
392177,
392178,
},
["DNT - Dragonscale Expedition - Rank 11 Unlock Quest"] = {
392179,
},
["DNT - Dragonscale Expedition - Rank 13 Unlock Quest"] = {
392180,
396930,
},
["DNT - Dragonscale Expedition - Rank 14 Unlock Quest"] = {
392181,
},
["DNT - Dragonscale Expedition - Rank 15 Unlock Quest"] = {
392182,
},
["DNT - Dragonscale Expedition - Rank 16 Unlock Quest"] = {
392183,
},
["DNT - Dragonscale Expedition - Rank 17 Unlock Quest"] = {
392184,
},
["DNT - Dragonscale Expedition - Rank 19 Unlock Quest"] = {
392185,
},
["DNT - Dragonscale Expedition - Rank 20 Unlock Quest"] = {
392186,
},
["DNT - Dragonscale Expedition - Rank 21 Unlock Quest"] = {
392187,
},
["DNT - Dragonscale Expedition - Rank 22 Unlock Quest"] = {
392188,
},
["DNT - Dragonscale Expedition - Rank 24 Unlock Quest"] = {
392189,
396932,
},
["DNT - Dragonscale Expedition - Rank 25 Unlock Quest"] = {
392190,
},
["Vínculo Ancestral"] = {
392197,
392198,
},
["Talismã de Sargha"] = {
392200,
392209,
392210,
},
["Varredura do Vento"] = {
392207,
},
["Pluma dos Esquecidos"] = {
392208,
},
["[DNT] Get Bone"] = {
392211,
392212,
},
["[DNT] Teleport Visuals"] = {
392213,
},
["Curso de Treinamento Nokhidon"] = {
392215,
},
["Dádiva do Grifo"] = {
392216,
},
["[DNT] Duckling"] = {
392219,
},
["Pisão Primevo"] = {
392222,
},
["Salva de Lava"] = {
392227,
392229,
392230,
},
["[DNT] Fishing Rod Kill Credit"] = {
392231,
},
["[DNT] Carry Sack"] = {
392234,
},
["Troféu do Caçador Experiente"] = {
392237,
},
["[DNT] Blue Dragon Missile Low"] = {
392240,
},
["Proteção dos Ventos"] = {
392241,
},
["[DNT] Wave Plush"] = {
392242,
},
["Planador do Spa Sereno"] = {
392245,
393800,
},
["[DNT] Get Plush"] = {
392249,
392251,
392252,
},
["Florescer Harmonioso"] = {
392256,
},
["Botas Sísmicas"] = {
392258,
392260,
},
["Caught in Water Trap [DNT]"] = {
392259,
392266,
},
["À Procura de Peixões"] = {
392270,
},
["Caçador contra Natureza"] = {
392271,
},
["Melhor Amigo do Caçador"] = {
392275,
},
["À Procura de Peixões, Cancelar"] = {
392276,
},
["Zelo pela Ninhada"] = {
392277,
392292,
},
["Barragem de Pedras"] = {
392280,
392289,
392307,
392308,
392309,
392314,
392662,
392668,
},
["Tessitura"] = {
392282,
392291,
},
["Peixão Encontrado"] = {
392286,
},
["Salva Aquosa"] = {
392293,
392294,
392295,
},
["Cuspe Reluzente"] = {
392298,
},
["Relva Profusa"] = {
392301,
},
["Puxando Trenó"] = {
392311,
},
["Solo Luxuriante"] = {
392315,
},
["Water Trap Visual [DNT]"] = {
392316,
},
["Nado no Rio"] = {
392317,
392320,
392321,
392596,
394028,
},
["Batida de Asa Devastadora"] = {
392323,
},
["Atração Cataclísmica"] = {
392324,
},
["Verdejar"] = {
392325,
392329,
},
["Escornar com Chifre"] = {
392330,
392332,
},
["Water Beam [DNT]"] = {
392333,
},
["Sufusão Tempestuosa"] = {
392335,
392339,
},
["Revés Potente"] = {
392338,
392341,
},
["Soco Cataclísmico"] = {
392340,
392359,
392376,
},
["Limpando"] = {
392342,
1248676,
},
["Beber Ohn Lite"] = {
392343,
},
["[DNT] Read Book"] = {
392344,
},
["[DNT] Get Book"] = {
392345,
},
["Questline Sinfall Completer [DNT]"] = {
392346,
},
["Batida de Lava"] = {
392347,
392472,
},
["[DNT] Have Book"] = {
392348,
},
["Dracthyr Wearing Sunglasses [DNT]"] = {
392350,
},
["Máscara de Lama Viva"] = {
392351,
},
["[DNT] Paige Test appearance"] = {
392353,
},
["Kill Credit: Dragonriding [DNT]"] = {
392354,
},
["Reflorestamento"] = {
392356,
392360,
},
["Traje de Meca"] = {
392357,
392361,
},
["Kill Credit: Spear [DNT]"] = {
392358,
},
["[DNT] Subscribed to Hyena Facts"] = {
392363,
},
["Storyteller Available [DNT]"] = {
392367,
},
["Heard: Sendrax Story [DNT]"] = {
392368,
},
["Esfacelamento"] = {
392369,
392372,
},
["[DNT] Create Item - The Black Locus"] = {
392374,
},
["Arma Terrana"] = {
392375,
},
["[DNT] Dracthyr Initial Login (Template Only)"] = {
392377,
},
["Lady Plumadiva"] = {
392380,
},
["Mistura Mortal"] = {
392384,
},
["Bocarra de Fogo"] = {
392394,
395292,
1217817,
1217819,
1217821,
},
["Mandíbula Trovejante"] = {
392395,
395303,
},
["Coleta de Tecidos das Ilhas do Dragão"] = {
392396,
},
["Prateleira de Pergaminhos"] = {
392397,
},
["Detonação de Nuvem de Tempestade"] = {
392398,
392399,
1313127,
},
["Cápsula de Mana Selada pelo Vento"] = {
392409,
392421,
},
["Estocada de Besouro"] = {
392411,
392412,
},
["Investida do Besouro"] = {
392413,
392414,
392416,
},
["Aplicações Gélidas"] = {
392417,
},
["Selo Solto"] = {
392418,
},
["Arco Maculado de Sartq"] = {
392419,
},
["Ajuda a Haab"] = {
392422,
392429,
},
["Controle do Barquinho Pop Pop com Rodinhas"] = {
392427,
},
["[DNT] Shield Equipped"] = {
392437,
},
["Patinho"] = {
392439,
392441,
},
["Esfolamento de Couro"] = {
392440,
},
["Fúria de Carneiro"] = {
392442,
},
["Combo"] = {
392443,
392444,
392446,
392447,
392483,
395026,
},
["Esfolamento de Escamas"] = {
392445,
},
["Batida no Terreno"] = {
392449,
},
["Indumentária: Malha de Ginete de Dragão Glorioso"] = {
392450,
},
["Desperta"] = {
392453,
},
["Veias Ardentes"] = {
392454,
},
["Cabeçada Furiosa"] = {
392455,
392458,
},
["Cri-cri"] = {
392456,
},
["Disparada Furiosa"] = {
392459,
392460,
392461,
392462,
392464,
},
["[DNT] Fear Self"] = {
392463,
},
["[DNT] Growlbossify Success"] = {
392468,
},
["Preparando Isca"] = {
392470,
},
["Infundir Terra"] = {
392474,
392519,
},
["Setting Bait Catch-Up [DNT]"] = {
392477,
392478,
392479,
},
["Espinha de Lava"] = {
392480,
},
["[DNT] Bow of Sartaq visual"] = {
392485,
},
["Bombardeio Espiritual"] = {
392492,
392497,
392512,
},
["[DNT] Summon Bread"] = {
392494,
},
["[DNT] Throw Bread"] = {
392495,
},
["Indumentária: Paramentos do Senhor das Runas Corrompido"] = {
392499,
},
["Indumentária: Loriga do Protetor de Val'Sharah"] = {
392500,
},
["[DNT] Achievement Credit - Nesingwary 001"] = {
392501,
},
["Indumentária: Couros do Espreitador Silvestre"] = {
392502,
},
["Patinho Alimentado"] = {
392504,
},
["Verificação do Barco na Água"] = {
392506,
},
["Morta-voz"] = {
392507,
},
["[DNT] Entrance Convo"] = {
392515,
},
["[DNT] Full Absorb Storm Damage"] = {
392516,
},
["Patinho de Pelúcia"] = {
392517,
},
["[DNT]Grimrail Assault Skip Protection"] = {
392518,
},
["Gole de Chá"] = {
392520,
392702,
1270881,
},
["Evocar Erupção do Dragão"] = {
392521,
},
["Indumentária: Malha de Anéis do Chamaré"] = {
392522,
},
["Decharge Essence [DNT]"] = {
392523,
},
["Seta de Essência"] = {
392524,
1261997,
1262001,
},
["Investida com Salto do Zapinho"] = {
392525,
},
["Indumentária: Indumentária Atada ao Caos"] = {
392526,
},
["[DNT] Climbing Gear"] = {
392527,
392544,
392546,
392547,
392548,
392549,
392550,
392552,
392553,
392554,
392555,
392556,
405310,
405311,
405312,
405314,
420308,
420309,
420310,
420311,
446316,
448181,
453610,
457661,
1255543,
1255544,
1289612,
},
["Contador de Conquistas"] = {
392528,
},
["Lança de Tolui Maculada"] = {
392531,
},
["[DNT] Spear of Tolui visual"] = {
392532,
},
["Helping A Haab Cancel [DNT]"] = {
392534,
},
["[DNT] Shikzar Talked To"] = {
392535,
},
["Tristeza e Fúria"] = {
392538,
},
["Erupção Terrana"] = {
392539,
392545,
394470,
394473,
394476,
397466,
412249,
412260,
412263,
412580,
412581,
},
["Machado de Guerra de Berke Maculado"] = {
392541,
},
["Indumentária: Equipamento de Batalha Atado ao Caos"] = {
392551,
},
["[DNT] Find Bread (Quest)"] = {
392558,
},
["Início do Trajeto"] = {
392559,
},
["Count Harpooners (DNT)"] = {
392560,
},
["Destruição Rodopiante"] = {
392561,
392563,
392565,
},
["[DNT] War Axe of Berke visual"] = {
392567,
},
["Sangue Incandescente"] = {
392569,
392570,
407706,
410643,
410651,
1306111,
},
["Ironwrought Smasher Cosmetic"] = {
392571,
},
["Evocar Nuvens de Tempestade Primeva"] = {
392573,
392574,
392575,
1307502,
1307511,
},
["Salto Quebra-pedra"] = {
392579,
392582,
392583,
402899,
},
["[DNT] Lean with Tuskarr LAdle"] = {
392580,
},
["[DNT] Achievement Credit - Hunt Steps"] = {
392581,
},
["Detector de Essência"] = {
392584,
},
["[DNT] Kill Credit: Chest Event"] = {
392585,
},
["[DNT] Cobalt Assembly Achievement Tracker"] = {
392587,
},
["[DND] Great Shot"] = {
392591,
},
["[DNT] Achievement Credit - Complete Grand Hunt"] = {
392593,
400426,
},
["Inflamar Armamentos"] = {
392594,
},
["Zarpar para Iskaara"] = {
392595,
},
["Colocar Código de Controle"] = {
392598,
},
["[DND] Legendary Shot"] = {
392600,
392602,
392605,
392606,
392607,
392608,
392609,
},
["Indumentária: Induto do Vigia Solene"] = {
392601,
},
["Compêndio do Amor"] = {
392603,
},
["[DNT] Controller 2 hour timer"] = {
392604,
},
["Cosmetic Fire Nova with Battle Roar (DNT)"] = {
392610,
},
["[DNT] Stop Looping Anim Kit"] = {
392611,
},
["Dragonspawn Channel Omni 50%, Blue [DNT]"] = {
392617,
407862,
},
["Desfrute do Canapé"] = {
392618,
423222,
},
["Desfrute da Bandeja de Frutas"] = {
392619,
423218,
},
["Gole de Vinho"] = {
392620,
},
["Escamas Cintilantes"] = {
392622,
},
["Transport Duration [DNT]"] = {
392623,
392771,
393980,
395100,
397102,
},
["[DNT]Cancel Achievement Auras"] = {
392628,
},
["Greeter Flowers Off [DNT]"] = {
392630,
},
["Sopro Pulverizante"] = {
392631,
392633,
392635,
},
["Greeter Flowers On [DNT]"] = {
392632,
},
["À Espera do Escama da Borrasca"] = {
392634,
},
["[DNT] Dragonspawn Cooking"] = {
392637,
},
["Feridas Cauterizadas"] = {
392638,
},
["Wearing Hot Springs Sunglasses [DNT]"] = {
392639,
},
["Muito fashion!"] = {
392643,
},
["Cosmetic Aura: Wind Swirl [DNT]"] = {
392644,
},
["Cosmetic Aura: Earth Swirl [DNT]"] = {
392645,
},
["Targeting Dummy [DNT]"] = {
392646,
},
["Néctar do Brilho Eterno"] = {
392647,
},
["Especialização de Couraria Aprendida"] = {
392654,
},
["Especialização de Mineração Aprendida"] = {
392655,
},
["[DNT] Flying from Archives to Assembly"] = {
392658,
392664,
392667,
},
["Troféu de Máscara do Djaradin"] = {
392661,
392690,
},
["Chamas Purgatórias"] = {
392670,
392673,
455334,
462802,
462811,
472991,
1259471,
1259491,
},
["Soltando Pipa da Esperança"] = {
392674,
392696,
392711,
392713,
392715,
392716,
392717,
392719,
392720,
392722,
},
["Aspersão Massiva"] = {
392675,
},
["Perform Actionset [DNT]"] = {
392676,
},
["Vórtice de Gelo"] = {
392681,
392682,
392684,
},
["Kite Rope [DNT]"] = {
392683,
},
["Impacto Ensurdecedor"] = {
392686,
392688,
392704,
},
["[DNT]Breath of Life AI Aura"] = {
392689,
},
["Cracktooth's Trophies [DNT]"] = {
392691,
},
["Arremessar Flor de Papoula"] = {
392693,
},
["Unique Creature Ping - 1 (DNT)"] = {
392694,
},
["Jaula de Almas Vazia"] = {
392697,
},
["Semente de Almas Renovadas"] = {
392700,
},
["[DNT] Frost Tomb Warning Aura"] = {
392705,
392723,
},
["Unique Creature Ping - 2 (DNT)"] = {
392706,
},
["Indumentária: Armadura de Malha de Equipamento de Batalha Dracthyr Obsidiano"] = {
392707,
},
["[DNT] Dragonspawn Taking Notes"] = {
392710,
},
["Chá de Sonoleia"] = {
392726,
},
["Chá de Papoula Borbulhante"] = {
392727,
},
["Talho Estraçalhante"] = {
392734,
404945,
},
["Efeito de Fogo"] = {
392736,
},
["Curando Feridas"] = {
392743,
},
["Lançamento da IA: Curar"] = {
392745,
},
["Efeito de Cura"] = {
392746,
},
["Indumentária: Armadura de Tecido da Vestimenta de Sabellian"] = {
392747,
},
["Love Heart - Generic, Low [DNT]"] = {
392748,
},
["[DNT] Training Course Tracking"] = {
392751,
392753,
392756,
392853,
},
["Iniciar Reforço"] = {
392752,
392886,
},
["Evocar Totem de Decomposição"] = {
392754,
392755,
},
["Sopro da Tormenta"] = {
392757,
1293154,
1293155,
1293167,
1293175,
1293176,
1293178,
},
["Estilhaço Elemental: Ar"] = {
392761,
},
["Salto do Carneiro"] = {
392762,
392764,
392765,
392766,
},
["FX - Test - ScreenEffect - SK"] = {
392767,
},
["Aguardando a Escama de Dragão Indócil"] = {
392770,
},
["Redemoinho Glacial"] = {
392772,
392773,
392774,
392804,
},
["Cover: Gossip Option [DNT]"] = {
392775,
392805,
392809,
392813,
},
["Berserker Espumante"] = {
392792,
392793,
},
["Unique Creature Ping - 3 (DNT)"] = {
392798,
},
["Elmo Prestadio de Chiflora"] = {
392799,
},
["Unique Creature Ping - 4 (DNT)"] = {
392801,
},
["Devoradora de Tempestade Localizada"] = {
392802,
},
["Bode Rebelde"] = {
392806,
392874,
},
["Disruptive Goat: Target Selector [DNT]"] = {
392807,
},
["Unique Creature Area Trigger (DNT)"] = {
392811,
},
["Estilhaço Elemental: Terra"] = {
392812,
},
["[DNT] Create Timed Item"] = {
392814,
},
["[DNT] Destroy Timed Item"] = {
392815,
},
["Unique Creature - Aura (DNT)"] = {
392818,
},
["Estilhaço Elemental: Fogo"] = {
392819,
},
["Estilhaço Elemental: Gelo"] = {
392820,
},
["Estilhaço Elemental: Ordem"] = {
392821,
},
["Puxar Arpão, Lava"] = {
392822,
},
["Release Fish [DNT]"] = {
392823,
},
["Gangue do Supercascokhan"] = {
392825,
392827,
},
["Interact  (Summon Trained Magamammoth )"] = {
392830,
392831,
392834,
},
["Banho de Lama"] = {
392832,
392833,
392835,
392836,
395941,
},
["[DNT] Toy Spell Visual"] = {
392837,
},
["[DNT] Block Test Phys/Ranged"] = {
392839,
},
["[DNT] Block Test Phys/Magic"] = {
392840,
},
["Bocarra Voraz"] = {
392841,
392855,
},
["[DNT] Block Test Phys+Fire/Magic"] = {
392842,
},
["[DNT] Block Test Phys+Fire/Ranged"] = {
392843,
},
["[DNT] Block Test Phys+Fire/Melee"] = {
392844,
},
["[DNT] Block Test Fire/Melee"] = {
392845,
},
["[DNT] Block Test Fire/Ranged"] = {
392846,
},
["[DNT] Block Test Fire/Magic"] = {
392847,
},
["[DNT] Block Test Fire/Magic - Unblockable"] = {
392848,
},
["[DNT] Block Test Phsyical/Magic - No Defense"] = {
392849,
},
["Indumentária: Correntes Atadas ao Caos"] = {
392850,
},
["[DNT] QA Test +5% Block Chance"] = {
392851,
},
["Evocar Peixão (caranguejo de gelo)"] = {
392861,
},
["[DNT] Cancel Conversation 1"] = {
392865,
},
["Balido Infernal"] = {
392867,
392870,
},
["Indumentária: Plastrão Atado ao Caos"] = {
392868,
},
["[DNT]Pull Centaur Interrupted"] = {
392872,
},
["Disruptive Goat Trigger [DNT]"] = {
392873,
},
["Pyrotechnics, Fire [DNT]"] = {
392875,
},
["[DNT] Block Test Fire/Magic - Ignores Armor"] = {
392877,
},
["[DND] Elemental Air Storm"] = {
392878,
},
["[DND] Elemental Earth Storm"] = {
392879,
},
["[DND] Elemental Fire Storm"] = {
392880,
},
["[DND] Elemental Water Storm"] = {
392881,
},
["Pyrotechnics, Storm [DNT]"] = {
392882,
},
["Forrageio Frenético"] = {
392884,
},
["Bar Gossip Suppression [DNT]"] = {
392887,
},
["Pânico no Piquenique"] = {
392889,
392892,
392893,
},
["Channel: Blue Beam to Target [DNT]"] = {
392890,
},
["[DNT] Kul Tiras Tankard Cosmetic"] = {
392895,
},
["Fortalecer Montanha"] = {
392896,
393756,
393758,
397185,
},
["Cosmetic Water Chain Restraint - Right (DNT)"] = {
392897,
},
["Cosmetic Water Chain Restraint - Left (DNT)"] = {
392898,
},
["Expulsão Vigorosa"] = {
392900,
},
["Channel: Spell Practice - Blue [DNT]"] = {
392901,
},
["[DNT]Stun Boss"] = {
392905,
408906,
},
["Cria da Montanha"] = {
392909,
},
["Réplica Profunda"] = {
392910,
},
["Lightning Shield Bunny [DNT]"] = {
392912,
},
["Goblin Trap Appearance [DNT]"] = {
392913,
},
["Intuição Divina"] = {
392914,
},
["Emergência Incendiária"] = {
392926,
},
["Dureza em Dobro"] = {
392927,
},
["Devoção de Tirion"] = {
392928,
414720,
415299,
},
["Fire Storm Trigger (DNT)"] = {
392929,
},
["[DNT] OOB Visual"] = {
392930,
397750,
},
["Passeio Emocionante"] = {
392932,
392933,
392934,
},
["Veneração"] = {
392938,
392939,
414407,
414408,
414411,
},
["Conversation Aura: Talk Only - upper body [DNT]"] = {
392942,
396209,
},
["Tratado Dracônico sobre Esfolamento"] = {
392944,
},
["Caos Flamejante"] = {
392945,
392971,
392977,
392981,
392984,
},
["Jogar Sal"] = {
392946,
392947,
},
["[DNT] Ping Slurpo to Spawn"] = {
392948,
},
["[DNT] Toss Salt"] = {
392949,
},
["Salvação Irrestrita"] = {
392951,
},
["Chama Ceifante"] = {
392953,
392955,
},
["Chute Desafiador"] = {
392957,
},
["Infusões Imbuídas"] = {
392961,
},
["Bloqueio de Feitiço"] = {
392966,
},
["[DNT] Timed Aura"] = {
392968,
},
["Hold Bowl of Meat [DNT]"] = {
392969,
},
["[DNT] Spawn Enkine"] = {
392974,
},
["[DNT] Timed Aura - Check"] = {
392976,
},
["Isca Apimentada"] = {
392978,
},
["[DNT] Standing in Fishing Spot"] = {
392980,
},
["Beira-céu"] = {
392991,
393048,
},
["Lava Silente"] = {
392992,
},
["Caminho de Jade"] = {
392994,
},
["Provisões com Estabilização Arcana"] = {
392998,
},
["Pança Borbulhante"] = {
393003,
393015,
},
["Pele Sensível"] = {
393008,
},
["Maestria: Invocação Astral"] = {
393014,
},
["[DNT] Council Aggro 1"] = {
393016,
},
["[DNT] Council Aggro 2"] = {
393017,
},
["[DNT] Council Aggro 3"] = {
393018,
},
["Fabulosidade Suprema"] = {
393021,
},
["Impor as Mãos Aprimorado"] = {
393027,
},
["Indumentária: Couros do Batedor Kvaldir"] = {
393028,
},
["Arremessos Furiosos"] = {
393029,
},
["Escudo Sagrado Aprimorado"] = {
393030,
},
["Indumentária: Plastrão do Berserker Helarjar"] = {
393032,
},
["Chá da Chama Serena"] = {
393034,
},
["Força na Adversidade"] = {
393038,
393071,
},
["Toque Celeste"] = {
393047,
405044,
},
["Exaustão de Toque Celeste"] = {
393050,
},
["Piranha de Mil-mordidas"] = {
393059,
},
["Peixe-espinho Cerúleo"] = {
393060,
},
["Mariposa do Mar Aileron"] = {
393061,
},
["Cabeça de Dragão Temporal"] = {
393062,
},
["Cavala de Bojo Escamoso"] = {
393063,
},
["Pexilha Dourada"] = {
393064,
},
["Tesouro Cintilante"] = {
393065,
},
["Atum Barbatana-da-geada"] = {
393066,
},
["Mangual de Magma"] = {
393067,
},
["Saltador Prismático"] = {
393068,
},
["[DNT] Ride Minecart Ready"] = {
393069,
},
["New Class Order"] = {
393070,
},
["Aprimoramento de Equipamento JxJ"] = {
393073,
},
["Medalha da Honra"] = {
393075,
432163,
},
["Misaligned [DNT]"] = {
393077,
393078,
},
["[DNT] Caravan 1 Kill Credit"] = {
393084,
},
["[DNT] Caravan 2 Kill Credit"] = {
393085,
},
["[DNT] Caravan 3 Kill Credit"] = {
393086,
},
["Complete Ley Line Crystal Cave Puzzle [DNT]"] = {
393090,
},
["[DNT] Drake Grotto WQ - 2 - Visual"] = {
393091,
},
["Twister Visual DNT"] = {
393092,
},
["Flex>Applaud[DNT]"] = {
393093,
},
["Realinhamento de Meridiano"] = {
393094,
},
["Kiss>Kiss[DNT]"] = {
393095,
},
["Conversation Aura: Talk/Question/Flex/Laugh/Kiss [DNT]"] = {
393096,
},
["[DNT] Opening Aggro - Kadros - PAH"] = {
393097,
},
["Técnica Proibida"] = {
393098,
393099,
},
["[DNT] Opening Aggro - Embar - PAH"] = {
393100,
},
["[DNT] Opening Aggro - Opalfang - PAH"] = {
393101,
},
["[DNT] Opening Aggro - Dathea - PAH"] = {
393102,
},
["Aligned [DNT]"] = {
393103,
},
["[DNT] Failure - Kadros - PAH"] = {
393104,
},
["[DNT] Failure - Embar - PAH"] = {
393106,
},
["[DNT] Failure - Opalfang - PAH"] = {
393109,
},
["[DNT] Failure - Dathea - PAH"] = {
393110,
},
["[DNT] Gender Swap"] = {
393111,
},
["Draenei Male Jewel Aura [DNT]"] = {
393113,
},
["Defensor Ardente Aprimorado"] = {
393114,
},
["Tratador do Peixão (Arpoado!) (Redução de Ameaça)"] = {
393119,
407575,
},
["Ciclone Movente"] = {
393122,
393204,
393211,
},
["Erupção de Lama"] = {
393143,
393148,
393149,
393207,
393209,
},
["[DNT] Expedition Backpack"] = {
393146,
},
["Centaur Sign Language: Continue On>No [DNT]"] = {
393147,
},
["Centaur Sign Language: Quest Accept>Quest Turn In [DNT]"] = {
393150,
},
["Guirlanda Tempestuosa"] = {
393151,
},
["Centaur Sign Language: Give Order>Salute [DNT]"] = {
393164,
},
["Centaur Sign Language: Present>AttackBow/Shout [DNT]"] = {
393165,
},
["Conversation Aura: Centaur Sign Language [DNT]"] = {
393166,
},
["DNT - Knowledge Purchase - Valdrakken Accord"] = {
393200,
},
["DNT - Knowledge Purchase - Dragonscale Expedition"] = {
393201,
},
["DNT - Knowledge Purchase - Iskaara Tuskarr"] = {
393202,
},
["DNT - Knowledge Purchase - Maruuk Centaur"] = {
393203,
},
["Teste do Raio do Arpão"] = {
393205,
},
["Exaustão Elemental"] = {
393208,
},
["Carregando Ovo de Ohuna"] = {
393210,
},
["Tempestade Flamejante"] = {
393213,
393215,
393217,
},
["[DNT] Stalker: Achievement Visual"] = {
393214,
},
["Begin Misty Vale Stage 7AB Quests"] = {
393216,
},
["Hellish Bleat [DNT]"] = {
393219,
},
["Depositar Ovo"] = {
393220,
},
["Caminho do Legado do Vigilante"] = {
393222,
},
["Todo Mundo Vibrando!"] = {
393223,
},
["[DNT] Drakonid Lifting"] = {
393247,
393257,
393260,
396871,
396878,
},
["Erguer Companheiro Pútrido"] = {
393250,
},
["Aceleração Frenética"] = {
393251,
},
["Aprendiz Iskaarano"] = {
393254,
393255,
},
["Caminho do Defensor da Ninhada"] = {
393256,
},
["Orientar Aprendiz"] = {
393261,
},
["Caminho das Planícies do Vento"] = {
393262,
},
["Seta Lúgubre"] = {
393265,
},
["Caminho do Bosque Podre"] = {
393267,
},
["Happy Hornswog [DNT]"] = {
393269,
},
["[DNT] Eclipse Lake - WQ 01 - Ping - 3"] = {
393272,
},
["Caminho do Diploma Dracônico"] = {
393273,
},
["[DNT] Worldstate Event periodic"] = {
393275,
},
["Caminho do Tesouro Obsidiano"] = {
393276,
},
["Caminho dos Segredos Arcanos"] = {
393279,
},
["[DNT] Instruct Apprentice - Override Button"] = {
393281,
},
["Caminha da Reserva Titânica"] = {
393283,
},
["[DNT] Eclipse Lake - WQ 01 - Accept"] = {
393284,
},
["[DNT] Eclipse Lake - WQ 01 - Abandon/Complete"] = {
393286,
},
["[DNT] Achievement: Vista 10"] = {
393287,
},
["[DNT] Achievement: Vista 01"] = {
393288,
},
["Sabedoria de Khadin"] = {
393294,
},
["Dominador Enregelado"] = {
393295,
},
["Castigo Gélido"] = {
393296,
393297,
},
["Punho de Chamas"] = {
393302,
426869,
},
["Barreira Telúrica"] = {
393305,
},
["Castigo Flamejante"] = {
393309,
393310,
393311,
393312,
393313,
},
["Erradicador Forjado em Chamas"] = {
393314,
},
["[DNT]Arctic Slam AI Aura"] = {
393316,
},
["Ovos Coletados"] = {
393317,
},
["Spineshell [DNT]"] = {
393318,
},
["Skullshell [DNT]"] = {
393319,
},
["Crustosteo's Skull Helmet [DNT]"] = {
393320,
},
["Incubação de ohuna"] = {
393322,
},
["[DNT] Tuskarr Apprentice Collecting"] = {
393323,
},
["Investida Nokhid"] = {
393324,
393325,
},
["Gelo Amaldiçoado"] = {
393326,
},
["Sopro Congelado"] = {
393327,
},
["Despawn Missiles (DNT)"] = {
393329,
},
["Protodragonete Obsidiano"] = {
393330,
},
["Tempestade Concentrada"] = {
393337,
393532,
393533,
471424,
471425,
},
["[DNT] Eclipse Lake - WQ 01 - Ping - 4"] = {
393338,
},
["[DNT] Eclipse Lake - WQ 01 - Ping - 5"] = {
393342,
},
["Depuração do Trajeto"] = {
393343,
},
["Marcha dos Patos"] = {
393345,
393346,
393347,
393352,
},
["Área no Cenário"] = {
393349,
},
["[DNT] Jump to Pedestal"] = {
393354,
},
["Espírito Tranquilo"] = {
393357,
},
["[DNT] Aura: In Area Trigger"] = {
393360,
397328,
397344,
},
["Essência da Tempestade Concentrada"] = {
393365,
},
["Desidratação"] = {
393366,
},
["Sopro Rasgaterra"] = {
393367,
393385,
},
["Protocolo de Desestabilização"] = {
393368,
},
["Orientação de Cenarius"] = {
393371,
393374,
393381,
393418,
},
["Bem Alimentado com Sustança"] = {
393372,
},
["Kill Credit: Rostrum [DNT]"] = {
393376,
},
["Checking If Player is on Rostrum: Periodic [DNT]"] = {
393377,
},
["Checking If Player is on Rostrum [DNT]"] = {
393378,
},
["[DNT] Get on the Pedestal or so help me"] = {
393383,
},
["Tracking Quest for Naming Whelp 01"] = {
393388,
},
["Tracking Quest for Naming Whelp 02"] = {
393389,
},
["Tracking Quest for Naming Whelp 03"] = {
393391,
},
["Tracking Quest for Naming Whelp 04"] = {
393392,
},
["Tracking Quest for Naming Whelp 05"] = {
393393,
},
["Gume Abrasador"] = {
393396,
},
["Surto de Chi"] = {
393400,
393786,
},
["Cancel Convo [DNT]"] = {
393401,
408236,
408352,
408353,
408354,
408360,
408361,
408455,
409078,
409082,
409084,
409097,
409098,
409100,
409101,
409103,
409104,
409105,
409106,
409107,
409108,
409113,
409114,
409115,
420032,
424380,
425504,
429383,
429388,
432191,
432193,
432195,
432197,
432207,
432208,
432209,
432210,
432211,
432212,
432213,
432214,
432215,
444289,
445534,
449399,
1217822,
1217824,
1217830,
1220585,
1221664,
1222998,
1255840,
1255911,
1320961,
1320962,
1326848,
},
["Aura Periodic Talk>Talk (STRINGID target) [DNT]"] = {
393402,
422473,
},
["Impacto do Draco"] = {
393403,
},
["Defensor de Dracônio"] = {
393404,
},
["Chama Roubada"] = {
393405,
},
["Ímpeto do Vento"] = {
393408,
393412,
},
["Dança do Vento"] = {
393413,
414132,
432180,
432181,
},
["Orientação de Ursoc"] = {
393414,
},
["Grande Machado de Dracônio"] = {
393416,
},
["[DND] Cancel Not Valid for Storms"] = {
393423,
},
["[DNT] Ping Crystalspine Winner"] = {
393424,
},
["Garras Reluzentes"] = {
393427,
},
["[DNT] Ping Crystalspine Winner's pet"] = {
393428,
},
["Castigo Tempestuoso"] = {
393429,
393431,
393452,
},
["Aprimoramento Dracônico"] = {
393438,
},
["Rajada Forte"] = {
393439,
},
["Crow's Nest [DNT]"] = {
393445,
393473,
},
["On Rugged Dragonscale [DNT]"] = {
393447,
},
["Voluntário da Atalaia"] = {
393450,
393474,
},
["Escamas Endurecidas"] = {
393453,
441180,
},
["Jorro Incandescente"] = {
393454,
},
["Devaneio Esmeralda"] = {
393455,
},
["Espoliador Forjado da Tempestade"] = {
393459,
},
["Disarm (visual)"] = {
393461,
},
["Anúncio de Hora da Corrida"] = {
393462,
393529,
},
["Represália Selvagem"] = {
393465,
},
["Don't Fight Me [DNT]"] = {
393466,
},
["Atalaia de Escama da Borrasca"] = {
393468,
},
["Voltar ao Convés"] = {
393469,
393477,
},
["Atalaia de Escama de Dragão Indócil"] = {
393475,
},
["On Defiant Dragonscale [DNT]"] = {
393479,
},
["Zona de Abate"] = {
393480,
459919,
459921,
1232952,
},
["Definir Mapa da Pedra-chave: Pico da Rocha Negra Superior"] = {
393481,
},
["Definir Mapa da Pedra-chave: A Floretérnia"] = {
393482,
},
["Definir Mapa da Pedra-chave: Sepulcrário da Lua Negra"] = {
393483,
},
["Definir Mapa da Pedra-chave: Auchindoun"] = {
393484,
},
["Definir Mapa da Pedra-chave: Minas de Escória do Malho Sangrento"] = {
393485,
},
["Definir Mapa da Pedra-chave: Beira-céu"] = {
393486,
},
["Definir Mapa da Pedra-chave: Templo da Serpente de Jade"] = {
393487,
},
["Definir Mapa da Pedra-chave: Cervejaria Malte do Trovão"] = {
393488,
},
["Definir Mapa da Pedra-chave: Portal do Sol Poente"] = {
393489,
},
["Definir Mapa da Pedra-chave: Monastério Shado-pan"] = {
393490,
},
["Definir Mapa da Pedra-chave: Cerco ao Templo Niuzao"] = {
393491,
},
["Definir Mapa da Pedra-chave: Palácio Mogu'shan"] = {
393492,
},
["Definir Mapa da Pedra-chave: Scolomântia"] = {
393493,
},
["Definir Mapa da Pedra-chave: Salões Escarlates"] = {
393494,
},
["Definir Mapa da Pedra-chave: Monastério Escarlate"] = {
393495,
},
["Definir Mapa da Pedra-chave: Academia Algeth'ar"] = {
393496,
},
["Definir Mapa da Pedra-chave: Salões da Infusão"] = {
393497,
},
["Definir Mapa da Pedra-chave: Clareira de Courambaia"] = {
393498,
},
["Definir Mapa da Pedra-chave: A Câmara Lazúli"] = {
393499,
},
["Definir Mapa da Pedra-chave: A Ofensiva Nokhid"] = {
393500,
},
["Definir Mapa da Pedra-chave: Neltharus"] = {
393501,
},
["Definir Mapa da Pedra-chave: Poços da Vida Rubi"] = {
393502,
},
["Definir Mapa da Pedra-chave: Uldaman: Legado de Tyr"] = {
393503,
},
["Armadilha Revertida"] = {
393507,
393508,
},
["[DNT] Whelpling Conditional Name Override"] = {
393509,
393664,
393732,
393736,
393737,
},
["Despejo Derretido"] = {
393510,
393511,
393512,
393526,
408635,
409091,
413075,
},
["Fingir Instabilidade"] = {
393515,
393516,
},
["Event if Q03a/b Both Done [DNT]"] = {
393517,
394039,
},
["Atropelo Acalorado"] = {
393521,
393522,
393524,
393525,
393552,
},
["Armadilha de Podridão"] = {
393527,
393535,
393545,
},
["Channel: Carry Bookstack Upper [DNT]"] = {
393530,
},
["Atmosfera Congelante"] = {
393531,
393544,
},
["[DNT] Scalewatch Caverns - WQ 01 - Kill Credit"] = {
393534,
},
["Arremesso de Lava"] = {
393538,
393540,
393542,
393543,
393553,
393554,
410609,
410641,
},
["10.0 Sound"] = {
393541,
},
["Revés de Ventania"] = {
393547,
},
["Inspiração Primeva"] = {
393549,
},
["Sopro Elétrico Encadeado"] = {
393556,
393557,
393559,
393560,
393564,
},
["Incendiador Cinderlasca"] = {
393573,
393576,
},
["Ignição das Chamas"] = {
393582,
},
["Martelo do Mestre"] = {
393583,
393853,
396958,
455533,
1224093,
},
["Golpe com Chifre"] = {
393584,
},
["Desaparecer Itens de Comerciante"] = {
393591,
},
["Expulsar Energia"] = {
393599,
393602,
},
["Evocar Núcleo de Energia Fragmentado"] = {
393600,
},
["Lança da Montanha"] = {
393601,
393610,
393615,
393616,
393619,
},
["Combustão Violenta"] = {
393604,
393612,
393749,
398204,
398985,
422484,
},
["Engolir Vida"] = {
393607,
},
["Trituração"] = {
393609,
460977,
471185,
1295398,
},
["Cavaleiro da Morte, Sangue, Conjunto de Classe, 2 pç"] = {
393621,
},
["Cavaleiro da Morte, Sangue, Conjunto de Classe, 4 pç"] = {
393622,
},
["Cavaleiro da Morte, Gelo, Conjunto de Classe, 2 pç"] = {
393623,
},
["Cavaleiro da Morte, Gelo, Conjunto de Classe, 4 pç"] = {
393624,
},
["[DNT] Scalewatch Caverns - WQ 01 - Take Key"] = {
393625,
},
["Cavaleiro da Morte, Profano, Conjunto de Classe, 2 pç"] = {
393626,
},
["Cavaleiro da Morte, Profano, Conjunto de Classe, 4 pç"] = {
393627,
394896,
},
["Caçador de Demônios, Devastação, Conjunto de Classe, 2 pç"] = {
393628,
},
["Caçador de Demônios, Devastação, Conjunto de Classe, 4 pç"] = {
393629,
},
["Caçador de Demônios, Vingança, Conjunto de Classe, 2 pç"] = {
393630,
},
["Caçador de Demônios, Vingança, Conjunto de Classe, 4 pç"] = {
393631,
},
["Druida, Equilíbrio, Conjunto de Classe, 2 pç"] = {
393632,
},
["Druida, Equilíbrio, Conjunto de Classe, 4 pç"] = {
393633,
},
["Druida, Feral, Conjunto de Classe, 2 pç"] = {
393635,
},
["Druida, Feral, Conjunto de Classe, 4 pç"] = {
393636,
},
["Druida, Guardião, Conjunto de Classe, 2 pç"] = {
393637,
},
["Druida, Guardião, Conjunto de Classe, 4 pç"] = {
393638,
},
["Druida, Restauração, Conjunto de Classe, 2 pç"] = {
393639,
},
["Druida, Restauração, Conjunto de Classe, 4 pç"] = {
393641,
},
["Conjurante, Devastação, Conjunto de Classe, 2 pç"] = {
393642,
},
["Conjurante, Devastação, Conjunto de Classe, 4 pç"] = {
393643,
},
["Conjurante, Preservação, Conjunto de Classe, 2 pç"] = {
393644,
},
["Conjurante, Preservação, Conjunto de Classe, 4 pç"] = {
393645,
},
["Caçador, Domínio das Feras, Conjunto de Classe, 2 pç"] = {
393646,
},
["Caçador, Domínio das Feras, Conjunto de Classe, 4 pç"] = {
393647,
},
["Caçador, Precisão, Conjunto de Classe, 2 pç"] = {
393648,
},
["Caçador, Precisão, Conjunto de Classe, 4 pç"] = {
393649,
},
["Caçador, Sobrevivência, Conjunto de Classe, 2 pç"] = {
393650,
},
["Caçador, Sobrevivência, Conjunto de Classe, 4 pç"] = {
393652,
},
["Mago, Arcano, Conjunto de Classe, 2 pç"] = {
393653,
},
["Mago, Arcano, Conjunto de Classe, 4 pç"] = {
393654,
},
["Mago, Fogo, Conjunto de Classe, 2 pç"] = {
393655,
},
["Mago, Fogo, Conjunto de Classe, 4 pç"] = {
393656,
},
["Mago, Gelo, Conjunto de Classe, 2 pç"] = {
393657,
},
["Mago, Gelo, Conjunto de Classe, 4 pç"] = {
393658,
},
["Monge, Mestre Cervejeiro, Conjunto de Classe, 2 pç"] = {
393659,
},
["Monge, Mestre Cervejeiro, Conjunto de Classe, 4 pç"] = {
393660,
},
["Monge, Tecelão da Névoa, Conjunto de Classe, 2 pç"] = {
393661,
},
["Monge, Tecelão da Névoa, Conjunto de Classe, 4 pç"] = {
393663,
},
["Monge, Andarilho do Vento, Conjunto de Classe, 2 pç"] = {
393666,
},
["Ruptura Montanhosa"] = {
393667,
393669,
393671,
393676,
393680,
393687,
393694,
},
["Monge, Andarilho do Vento, Conjunto de Classe, 4 pç"] = {
393668,
},
["Paladino, Sagrado, Conjunto de Classe, 2 pç"] = {
393670,
},
["Paladino, Sagrado, Conjunto de Classe, 4 pç"] = {
393672,
},
["Paladino, Proteção, Conjunto de Classe, 2 pç"] = {
393673,
393710,
},
["Paladino, Proteção, Conjunto de Classe, 4 pç"] = {
393674,
393711,
},
["Paladino, Retribuição, Conjunto de Classe, 2 pç"] = {
393675,
},
["Paladino, Retribuição, Conjunto de Classe, 4 pç"] = {
393677,
},
["Sacerdote, Disciplina, Conjunto de Classe, 2 pç"] = {
393679,
},
["Sacerdote, Disciplina, Conjunto de Classe, 4 pç"] = {
393681,
},
["Sacerdote, Sagrado, Conjunto de Classe, 2 pç"] = {
393682,
},
["Sacerdote, Sagrado, Conjunto de Classe, 4 pç"] = {
393683,
},
["Sacerdote, Sombra, Conjunto de Classe, 2 pç"] = {
393684,
},
["Sacerdote, Sombra, Conjunto de Classe, 4 pç"] = {
393685,
},
["Fragmento Estilhaçado"] = {
393686,
1236704,
1236713,
},
["Xamã, Elemental, Conjunto de Classe, 2 pç"] = {
393688,
},
["Xamã, Elemental, Conjunto de Classe, 4 pç"] = {
393690,
},
["Xamã, Aperfeiçoamento, Conjunto de Classe, 2 pç"] = {
393691,
},
["Xamã, Aperfeiçoamento, Conjunto de Classe, 4 pç"] = {
393693,
},
["Xamã, Restauração, Conjunto de Classe, 2 pç"] = {
393695,
},
["Conjurar Caldeira"] = {
393696,
394079,
394113,
},
["Xamã, Restauração, Conjunto de Classe, 4 pç"] = {
393697,
},
["Bruxo, Suplício, Conjunto de Classe, 2 pç"] = {
393698,
},
["Bruxo, Suplício, Conjunto de Classe, 4 pç"] = {
393699,
},
["Bruxo, Demonologia, Conjunto de Classe, 2 pç"] = {
393701,
},
["Bruxo, Demonologia, Conjunto de Classe, 4 pç"] = {
393702,
},
["Bruxo, Destruição, Conjunto de Classe, 2 pç"] = {
393703,
},
["Bruxo, Destruição, Conjunto de Classe, 4 pç"] = {
393704,
},
["Guerreiro, Armas, Conjunto, 2 pç"] = {
393705,
},
["Guerreiro, Armas, Conjunto, 4 pç"] = {
393706,
},
["Guerreiro, Fúria, Conjunto, 2 pç"] = {
393708,
},
["Guerreiro, Fúria, Conjunto, 4 pç"] = {
393709,
},
["Fura-coração"] = {
393718,
},
["Terra Tostada"] = {
393720,
393723,
},
["Rasante na Ventania"] = {
393722,
393772,
393773,
},
["Ladino, Assassinato, Conjunto de Classe, 2 pç"] = {
393724,
},
["Ladino, Assassinato, Conjunto de Classe, 4 pç"] = {
393725,
},
["Water Missile [DNT]"] = {
393726,
},
["Ladino, Fora da Lei, Conjunto de Classe, 2 pç"] = {
393727,
},
["Ladino, Fora da Lei, Conjunto de Classe, 4 pç"] = {
393728,
},
["Ladino, Subterfúgio, Conjunto de Classe, 2 pç"] = {
393729,
},
["Ladino, Subterfúgio, Conjunto de Classe, 4 pç"] = {
393730,
},
["Uivo de Batalha"] = {
393731,
},
["Dracthyr: Azure Strike [DNT]"] = {
393733,
},
["Martelo Calcinante"] = {
393735,
393739,
393743,
393747,
},
["Ping Fish [DNT]"] = {
393738,
},
["Dracthyr: Pyre (Impact) [DNT]"] = {
393740,
},
["Dracthyr: Pyre [DNT]"] = {
393741,
},
["Ejeções Fulgurantes"] = {
393742,
393754,
},
["Florescimento Lânguido"] = {
393744,
393750,
393753,
},
["Dracthyr: (TimeSpiral>ObsidianScales) [DNT]"] = {
393745,
},
["Sparring Aura: AzureStrike/Pyre/TimeSpiral/ObsidianScales [DNT]"] = {
393746,
},
["Crias da Montanha"] = {
393748,
},
["Fully Repair (DNT)"] = {
393757,
396604,
},
["Caminho da Dignidade"] = {
393764,
},
["Caminho do Grã-magistra"] = {
393766,
},
["Event if Expansion Live [DNT]"] = {
393770,
},
["Jorro de Magma"] = {
393783,
393784,
},
["Modo Aventura"] = {
393788,
},
["Faz-tudo: Corretores Vitais de Arco Voltaico"] = {
393796,
},
["Sistemas de Defesa Ativado"] = {
393798,
},
["[DNT] Coulisa Flavor - Entrance"] = {
393805,
},
["Torrente Terrana"] = {
393806,
393808,
},
["Borrifo Congelante"] = {
393810,
396738,
},
["Teia Congelada"] = {
393813,
},
["Water Spout (DNT)"] = {
393814,
},
["Protocolo de Observação"] = {
393816,
},
["Estilhaços Endurecidos"] = {
393817,
},
["Suingue de Chifre"] = {
393820,
},
["Putting on Hot Springs Sunglasses [DNT]"] = {
393821,
},
["Luta Interna"] = {
393822,
},
["Recarregando Corretores Vitais de Arco Voltaico"] = {
393829,
},
["Talho Incandescente"] = {
393830,
393842,
},
["Concha Asfixiante"] = {
393836,
395652,
395655,
},
["[DNT] Force Mount into Ready Anim"] = {
393837,
},
["Estraçalhasa Qalashi"] = {
393839,
394390,
},
["Ira of Ashkaz"] = {
393840,
393841,
},
["[DNT] Area Trigger - Flavor Conversation A"] = {
393844,
393845,
},
["[DNT] Area Trigger - Flavor Conversation B"] = {
393846,
393847,
},
["[DNT] Area Trigger - Flavor Conversation C"] = {
393848,
393849,
},
["[DNT] Area Trigger - Flavor Conversation D"] = {
393850,
393851,
},
["[DNT] Blind Visual"] = {
393852,
},
["Plataforma de Salto Titânica Desativada"] = {
393854,
},
["Convocar Sentinelas"] = {
393855,
393946,
393947,
393948,
},
["Water Elemental Stomp (DNT)"] = {
393857,
},
["Water Elemental Stomp - Jump Land (DNT)"] = {
393858,
},
["[DNT]Liang Test"] = {
393860,
},
["Plataforma de Salto Titânica - Terra para o Fogo"] = {
393863,
},
["Orbe da Escama Obsidiana"] = {
393866,
393893,
393896,
},
["Cura Célere Aprimorada"] = {
393870,
},
["[DNT] Ruby Gardener - Cosmetic"] = {
393871,
394107,
394397,
},
["Pick Renown Breadcrumb Quest Giver [DNT]"] = {
393872,
},
["Through the Nether (DNT)"] = {
393873,
},
["Procissão de Centauros da Ilha Esmeralda"] = {
393874,
},
["Summon Reverse Polymorphic Rune [DNT]"] = {
393875,
},
["[DNT] Ruby Gardener - Digging Action"] = {
393877,
393878,
},
["Chamas Varredoras"] = {
393880,
393881,
393882,
},
["Plataforma de Salto Titânica - Fogo para a Terra"] = {
393883,
},
["Liberto"] = {
393884,
},
["Zeldis Flung [DNT]"] = {
393885,
},
["Desespero Flamante"] = {
393886,
393892,
},
["Plataforma de Salto Titânica - Terra para o Gelo"] = {
393887,
},
["Plataforma de Salto Titânica - Gelo para a Terra"] = {
393889,
},
["Danos de Carta Reversa"] = {
393891,
},
["Elmo Assombrado"] = {
393900,
},
["Portal para o Chefe da Câmara Lazúli 01"] = {
393902,
},
["[DNT] All Whelpling Conditional Name Override"] = {
393904,
},
["Fragmentação Titânica"] = {
393907,
393908,
393909,
393910,
393911,
393912,
},
["Create Item [DNT]"] = {
393913,
459395,
461907,
464517,
464948,
468983,
469254,
471461,
471462,
471464,
471466,
1214510,
1219069,
1219109,
1235536,
1236297,
1236567,
1240487,
1240489,
1262031,
},
["[DNT]Molten Slash AI Aura"] = {
393916,
},
["Ordens de Guerra"] = {
393933,
},
["Barreira Defeituosa"] = {
393937,
},
["Comendo Banana"] = {
393938,
},
["Tece-estrelas"] = {
393940,
},
["Urdume do Tece-estrelas"] = {
393942,
},
["Urdidura do Tece-estrelas"] = {
393944,
},
["Abalo das Estrelas"] = {
393954,
},
["Crepúsculo Minguante"] = {
393956,
393957,
},
["[DNT] Drakonid Sitting/Reading - Left Hand"] = {
393975,
},
["Slyvern Mount Bought [DNT]"] = {
393976,
},
["Areias Fugazes"] = {
393977,
},
["Sem Areia"] = {
393978,
},
["Areias de Mercúrio"] = {
393979,
},
["Areias Claudicantes"] = {
393985,
},
["[DNT]Stealth"] = {
393986,
393990,
393996,
394099,
394105,
},
["Areias Bloqueadas Temporariamente"] = {
393989,
},
["[DNT] Hold Bomb"] = {
393992,
},
["Areias Fadigadas"] = {
393994,
},
["Colapso do Circuito"] = {
393998,
},
["Redirecionando"] = {
393999,
},
["Ornato Esculpe-couro"] = {
394001,
},
["Centelha da Loucura"] = {
394003,
},
["[DNT] Delayed Conditional Name"] = {
394004,
394020,
},
["Cores do Cultivador"] = {
394005,
},
["Equipamento de Mineração de Rochas"] = {
394006,
},
["Top de Linha"] = {
394007,
},
["Patuá do Olheiro"] = {
394008,
},
["Pescando Por Atenção"] = {
394009,
1303610,
},
["Vestido Para Matar"] = {
394011,
},
["Veículo Planador"] = {
394012,
},
["Visão Pro Que Brilha"] = {
394015,
},
["Roupas de Artista"] = {
394016,
},
["Técnicas Sombrias Aprimoradas"] = {
394023,
},
["[DNT] Throw Bomb"] = {
394024,
},
["[DNT] Drop Bomb"] = {
394025,
},
["Diversão Detectada"] = {
394040,
394042,
},
["Paraquedas de Carne"] = {
394041,
},
["[DNT] Scalewatch Caverns - WQ 01 - Give Key"] = {
394051,
},
["DNT - Iskaara Tuskarr - Rank 02 Unlock Quest"] = {
394052,
},
["Rastreador das Ilhas do Dragão"] = {
394053,
394077,
},
["Bênção da Água Cadente"] = {
394054,
},
["Determinação da Vanguarda"] = {
394056,
},
["DNT - Iskaara Tuskarr - Rank 15 Unlock Quest"] = {
394057,
},
["Conhecimento Anatômico"] = {
394059,
},
["Picada de Abelha"] = {
394060,
},
["[DNT] Kill Credit - Cirrus Flower"] = {
394064,
},
["Habitante do Sonho"] = {
394065,
394076,
},
["DNT - Valdrakken Accord - Rank 02 Unlock Quest"] = {
394071,
},
["[DNT] Garden Flavor - B"] = {
394075,
},
["Parada ao Acertar"] = {
394078,
394857,
395063,
397824,
},
["Amizade Feéria"] = {
394081,
394083,
},
["[DNT] Flappucino Aura"] = {
394091,
},
["Aguardando o Velho Belfyr"] = {
394092,
},
["Poeira ao Vento"] = {
394093,
},
["Firmamento Fendido"] = {
394094,
394103,
394106,
394108,
},
["[DNT] Garden Flavor"] = {
394096,
},
["[DNT] Garden Flavor - A"] = {
394097,
},
["[DNT] Garden Flavor - C"] = {
394098,
},
["[DNT] Garden Flavor - D"] = {
394100,
},
["Carga Aérea"] = {
394102,
394129,
394368,
394687,
},
["[DNT] Flappuccino Spell Aura"] = {
394117,
},
["Event (DNT)"] = {
394118,
396057,
},
["Carrying Flowers [DNT]"] = {
394134,
},
["Holding Jar [DNT]"] = {
394135,
},
["Erupção da Forja"] = {
394141,
},
["Heard [DNT]"] = {
394143,
394145,
394146,
394147,
394148,
394149,
},
["[DNT] Blazebound"] = {
394151,
},
["Área Aceita"] = {
394163,
},
["[DNT] Cygenoth's True Form"] = {
394166,
},
["[DNT] Gelikyr Kids Flavor Convos"] = {
394169,
},
["Plantar Semente das Ilhas do Dragão"] = {
394170,
},
["Vulnerabilidades de Ataque"] = {
394173,
},
["Chouriço de Bivigosa"] = {
394174,
},
["Tecelagem Lázuli"] = {
394176,
394177,
394178,
},
["[DNT] Pick Hooves"] = {
394179,
},
["Tecelagem Temporal"] = {
394180,
394181,
394182,
},
["Growler Artesanal do Abrigo"] = {
394184,
394185,
394196,
394197,
},
["Plantar Semente Decomposta das Ilhas do Dragão"] = {
394188,
},
["Bastão Rúnico de Serevita"] = {
394189,
},
["Proteção de Pesca"] = {
394202,
},
["Restauração de Bênção da Água Cadente"] = {
394204,
},
["Tenacidade de Tseg"] = {
394205,
},
["[DNT] Pickaxe Attack 1h Snow Poof"] = {
394206,
},
["Transmutação"] = {
394207,
},
["Plantar Semente Propagadora das Ilhas do Dragão"] = {
394208,
},
["[DNT] Yeti Wear Hard Construction Hat"] = {
394210,
},
["[DNT] Yeti Hold hobo Sack"] = {
394211,
},
["Lançamento de Sementino Propagador"] = {
394213,
394231,
394236,
394247,
394248,
394249,
394250,
394251,
394252,
},
["Inspiração Cruel"] = {
394215,
},
["Vorquim Carmesim"] = {
394216,
},
["Vorquim Safira"] = {
394218,
},
["Vorquim Bronze"] = {
394219,
},
["Vorquim Obsidiano"] = {
394220,
},
["[DNT] Gelikyr Flavor - Self Ping"] = {
394241,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 01"] = {
394245,
},
["Epifania Cruel"] = {
394253,
},
["Degolador de Cobalto"] = {
394258,
394259,
},
["Atirar Armadilha de Caranguejo"] = {
394261,
394266,
394270,
},
["Ira do Quebramundo"] = {
394262,
394267,
394268,
394269,
},
["Cutilada Cruel"] = {
394263,
394264,
394265,
432432,
},
["[DNT] Ensnaring Trap"] = {
394271,
},
["Armadilha de Caranguejo"] = {
394272,
},
["Plantar Semente Agitada das Ilhas do Dragão"] = {
394273,
},
["Posto Golem"] = {
394274,
},
["Criar Terra Estimulante"] = {
394276,
},
["Criar Fogo Estimulante"] = {
394277,
},
["Criar Ar Estimulante"] = {
394278,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 02"] = {
394279,
},
["Criar Ordem Estimulante"] = {
394280,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 03"] = {
394281,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 04"] = {
394282,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 05"] = {
394283,
},
["Criar Gelo Estimulante"] = {
394284,
},
["Criar Decomposição Estimulante"] = {
394285,
},
["Criar Ira Estimulante"] = {
394286,
},
["Espeto d'Água"] = {
394288,
},
["Marcado para Mgrlrggrrer"] = {
394291,
},
["Desestabilização Flamejante"] = {
394293,
394295,
},
["Bubbled [DNT]"] = {
394297,
406721,
},
["Comando Letal"] = {
394298,
},
["Memórias de um Combatente Atormentado"] = {
394304,
394305,
},
["Objeto Inamovível"] = {
394307,
},
["Morte Rápida"] = {
394309,
},
["Instigação"] = {
394311,
},
["Conjunto de Chá de Ossos de Baleia"] = {
394317,
},
["Conjunto de Chá de Dragão"] = {
394318,
},
["Estratagema Secreto"] = {
394320,
},
["Estratagema Maligno"] = {
394321,
},
["Explosivos da Expedição"] = {
394322,
},
["Eliminar Carga"] = {
394323,
},
["Brilho Tênue"] = {
394335,
},
["Espeto Salgado"] = {
394336,
},
["Rocha Reativa"] = {
394340,
394347,
},
["Drenar Água"] = {
394345,
394348,
},
["Review Box Positive response [DNT]"] = {
394353,
},
["Garra da Geada"] = {
394355,
},
["[DNT] Alvin the Anvil is, in fact, an Anvil"] = {
394363,
394364,
},
["Encontrar a Marca"] = {
394366,
},
["[DNT] 10FX Earth Beam"] = {
394370,
},
["Na Mosca"] = {
394371,
},
["[DNT] Eating Dragonfruit"] = {
394372,
},
["Que fashion, de novo!"] = {
394379,
},
["Monturo em Decomposição"] = {
394381,
394382,
394383,
},
["Mira Focalizadora"] = {
394384,
},
["Zeldis Sunglasses stolen [DNT]"] = {
394387,
},
["Barragem Bestial"] = {
394388,
},
["[DNT] Taivan has Stopped Self Version"] = {
394389,
},
["Melodias Esquecidas"] = {
394392,
},
["[DNT] Hold Watering Can"] = {
394396,
},
["Rugido Voraz"] = {
394399,
},
["Potencial Ilimitado"] = {
394402,
},
["Substituição de Passageiro Secundário"] = {
394407,
},
["Coleta de Material Estelar"] = {
394412,
},
["Raiva Voraz"] = {
394413,
1221133,
},
["Tocar o Cosmos"] = {
394414,
394451,
450356,
450360,
},
["Temperado Recentemente"] = {
394420,
},
["Olha a Água!"] = {
394424,
},
["Carga Invertida"] = {
394425,
394549,
},
["Estabilizar Chama"] = {
394427,
394482,
},
["Raiva Nokhid Selvagem"] = {
394429,
},
["[DNT] Ping Gerithus"] = {
394445,
},
["Toxinas Paralisantes"] = {
394450,
},
["Fulguração de Guarda-prole"] = {
394452,
394453,
},
["Barreira de Guarda-prole"] = {
394455,
394456,
},
["Ressonância do Glifo do Dragão"] = {
394458,
394515,
394517,
394518,
394521,
394522,
394523,
394526,
394529,
394537,
394538,
394539,
394541,
394542,
394543,
394545,
394546,
394547,
394548,
394551,
394553,
394554,
394555,
394556,
394557,
394592,
394594,
394600,
394601,
394605,
394611,
394612,
394626,
394627,
394629,
394630,
394631,
394632,
394633,
394634,
394635,
394636,
394637,
394638,
394650,
394655,
394656,
394657,
403266,
403310,
403312,
403314,
403316,
403322,
403324,
403328,
404998,
405023,
405026,
405027,
405031,
405033,
405034,
405037,
425984,
425985,
425987,
425988,
425989,
425990,
425991,
425993,
},
["Inspiração do Gelo e do Fogo"] = {
394460,
},
["Inspiração do Fogo e da Terra"] = {
394461,
},
["Inspiração do Gelo e da Terra"] = {
394462,
},
["Rugido Ardente"] = {
394464,
395427,
398981,
},
["Life Pools Landing Timeline Scene Cancel [DNT]"] = {
394481,
},
["Review Box Used [DNT]"] = {
394484,
},
["Rajada Retumbante"] = {
394485,
394838,
454945,
454948,
},
["Devastação Calcinante"] = {
394487,
394488,
394489,
},
["Não É o Barco que Você Está Procurando"] = {
394490,
394491,
},
["Pisada Eruptiva"] = {
394492,
394494,
394508,
394665,
1214190,
1221383,
},
["Revolta Vulcânica"] = {
394496,
394499,
394501,
394502,
394503,
462317,
462318,
462469,
},
["Cura Ensanguentada"] = {
394504,
},
["Códice Elemental do Poder Extremo"] = {
394505,
},
["Magma Rodopiante"] = {
394506,
394535,
},
["Placa Ardente"] = {
394509,
},
["Erupções do Caos"] = {
394512,
394513,
394516,
394519,
394524,
417890,
417891,
417893,
},
["Fluxo Veloz"] = {
394525,
394530,
},
["Chama Transbordante"] = {
394528,
394560,
394561,
394562,
},
["Força Luminosa"] = {
394550,
},
["Sangue Vital Vigoroso"] = {
394559,
394570,
},
["Rugido Violento"] = {
394563,
},
["Crescimento Crítico"] = {
394565,
},
["Sangue Vital Florescente"] = {
394571,
},
["Fúria Frígida"] = {
394573,
394708,
},
["[DNT] Sit + Eat Cooked Meat"] = {
394586,
394587,
},
["Erguer Canaz"] = {
394591,
},
["Rugido Atroz"] = {
394598,
},
["Barragem Berserk"] = {
394604,
394606,
395612,
},
["Tecelagem da Luz"] = {
394609,
},
["Sunglasses stolen slime pulse [DNT]"] = {
394613,
},
["Cosmetic - Eat"] = {
394615,
},
["Zeldis Ooze found [DNT]"] = {
394617,
},
["Torque do Tempo Passado"] = {
394621,
},
["Escudo da Absolvição"] = {
394624,
},
["Investida Rápida"] = {
394639,
},
["Zapo Tóxico"] = {
394642,
},
["Estripamento Impiedoso"] = {
394647,
},
["Jorro Pútrido"] = {
394649,
394654,
394659,
},
["Acumulação Sísmica"] = {
394651,
},
["Doença das Vísceras Gordurosas"] = {
394658,
},
["Colheita Venenosa"] = {
394660,
},
["Force: Return to Deck [DNT]"] = {
394661,
394739,
},
["Jorro das Entranhas"] = {
394662,
},
["Expelir Visgo"] = {
394663,
394666,
394668,
394690,
394691,
473924,
473925,
473927,
},
["Centelhuz"] = {
394667,
},
["Maestria Elemental"] = {
394670,
},
["Force: Teleport to Docks [DNT]"] = {
394671,
394742,
398440,
},
["Estouro!"] = {
394675,
1273102,
1273141,
1273305,
1273306,
},
["Voragem dos Elementos"] = {
394677,
},
["[DNT] Inside The Tower"] = {
394678,
},
["Voragem do Caos"] = {
394679,
},
["Fuga do Raio do Orbe"] = {
394682,
394684,
},
["Onda Incandescente"] = {
394685,
394688,
394694,
},
["Gelo Transbordante"] = {
394686,
394710,
394711,
394712,
},
["Despertar Alma"] = {
394692,
},
["Storm Announcement [DNT]"] = {
394695,
},
["Detonação Gélida"] = {
394705,
394706,
},
["Memória de Tyr"] = {
394713,
},
["Aliado da Luz"] = {
394714,
394715,
},
["Raiva do Rio"] = {
394717,
},
["Comenda de Tutaqan"] = {
394718,
},
["Ruptura de Barragem"] = {
394721,
},
["Luz Defletora"] = {
394727,
},
["Terra Transbordante"] = {
394728,
394732,
394734,
394735,
},
["Foco da Prece"] = {
394729,
},
["Inspiração Totêmica"] = {
394733,
},
["Exp"] = {
394736,
},
["Dente-de-sabre Cruel"] = {
394737,
394738,
},
["Raszageth Convo (DNT)"] = {
394740,
},
["Showdown (DNT)"] = {
394741,
},
["Messy Eating [DNT]"] = {
394744,
},
["Tempestade Transbordante"] = {
394748,
394751,
394752,
394753,
},
["Detonação da Tempestade"] = {
394749,
394750,
},
["Saída Breve"] = {
394754,
},
["Serviçal de Hadggar"] = {
394759,
},
["Sem Aura de Montaria"] = {
394761,
400539,
},
["Explosão Fluida"] = {
394762,
394764,
},
["Talho em Revés"] = {
394763,
},
["[DNT] Move Boss to Cosmetic Phase"] = {
394772,
},
["Cultivar"] = {
394774,
394798,
395015,
},
["Meteoro Fulgurante"] = {
394776,
},
["Tufão de Tuf'auhn"] = {
394779,
394782,
},
["Como Treinar Seu Draconiano"] = {
394788,
},
["Ritmo do Cervejeiro"] = {
394797,
},
["Ciclone Furioso"] = {
394807,
394814,
394817,
},
["Jabe Flamejante"] = {
394811,
},
["Desestabilização Gélida"] = {
394818,
394825,
396898,
},
["Rugido Aquecido"] = {
394824,
396610,
},
["[DNT] Cancel Primalist RP"] = {
394830,
},
["Vamos Aumentar o Perigo!"] = {
394831,
},
["Notificação de Glifo"] = {
394835,
},
["Kill Credit: Hunt Complete"] = {
394836,
},
["Desestabilização da Terra"] = {
394837,
394841,
396903,
},
["Terra Instável"] = {
394842,
394844,
394846,
394847,
426920,
},
["Deslizamento Rochoso"] = {
394843,
394853,
394865,
},
["Feridas Sépticas"] = {
394845,
},
["Maddened By Storm [DNT]"] = {
394850,
},
["Kill Credit: Dragonbane Keep Complete"] = {
394851,
},
["Bônus de Vitória em Confronto"] = {
394852,
395044,
395046,
395047,
395048,
},
["Desestabilização da Tempestade"] = {
394856,
394859,
396905,
},
["Tempestade Instável"] = {
394860,
394862,
394866,
394867,
396821,
},
["Rasante Bronze"] = {
394861,
},
["Infusão Torpe"] = {
394863,
},
["Estabilizar Gelo"] = {
394870,
394874,
},
["Mining Tool Equipped (DNT)"] = {
394872,
},
["Kill Credit: Feast Complete"] = {
394877,
},
["Estabilizar Terra"] = {
394878,
394880,
},
["Sequência Cruel"] = {
394879,
},
["Estabilizar Tempestade"] = {
394881,
394883,
},
["Ping de Kalendormu"] = {
394882,
394945,
},
["Carga Fraturante"] = {
394887,
394891,
394897,
394901,
394905,
394907,
394911,
},
["Oportunista Brutal"] = {
394888,
},
["Pular Cidadela Obsidiana"] = {
394889,
},
["Phase: NEVER [DNT]"] = {
394892,
},
["Clava Flamejante"] = {
394893,
394898,
410351,
410353,
410365,
410369,
410371,
},
["Carga Implacável"] = {
394895,
394900,
434920,
436200,
436203,
436217,
436220,
436255,
436256,
443293,
443299,
443382,
443412,
443493,
443495,
443497,
443768,
443776,
},
["Infusão Macabra"] = {
394899,
},
["Batida Ardente"] = {
394903,
415408,
415409,
},
["Erupção Congelante"] = {
394912,
},
["Old Gods! [DNT]"] = {
394913,
},
["Mining Gear Equipped (DNT)"] = {
394914,
},
["Reserve Shard: Transport (Horde) [DNT]"] = {
394915,
},
["[DNT] Searing Meat"] = {
394916,
},
["Reserve Shard: Transport (Alliance) [DNT]"] = {
394919,
},
["Destruição Estremecente"] = {
394921,
394922,
},
["Luz da Criação"] = {
394927,
395998,
},
["Nêmesis dos Céus"] = {
394928,
397118,
397119,
397478,
},
["Dança Dupla"] = {
394930,
},
["Em Busca de Emoção"] = {
394931,
},
["Caos Fervilhante"] = {
394934,
},
["Evocar Tempestade"] = {
394936,
394937,
},
["Eye of the Storm VFX"] = {
394939,
},
["Coaxo Repulsivo"] = {
394940,
394941,
394942,
},
["Chutes do Embalo Fluido"] = {
394944,
},
["Punhos do Embalo Fluido"] = {
394949,
394951,
},
["[DNT] Homeward Hound Vehicle Safety"] = {
394955,
},
["Dracthyr Stylish Hat [DNT]"] = {
394957,
},
["Almas Decrépitas"] = {
394958,
},
["[DNT] Earth Dissolve In"] = {
394960,
413400,
},
["Sombras Densas"] = {
394961,
},
["[DNT] Frost Dissolve In"] = {
394962,
},
["Devaneios Sombrios"] = {
394963,
},
["Impacto do Sincelo"] = {
394977,
},
["Estalactites Atordoantes"] = {
394982,
394987,
394989,
},
["Estocada Leve"] = {
394983,
},
["Piercing Whispers [DNT]"] = {
394990,
},
["Observing Whispers [DNT]"] = {
394991,
},
["Maddening Whispers [DNT]"] = {
394992,
},
["Toque do Gelo"] = {
394994,
},
["QA Combat Test Trinket 2 (On Use Effect)"] = {
394995,
},
["[DNT] Update Player Phase/Auras After 14 Sec"] = {
395000,
},
["[DNT] Transport: Create Area Trigger"] = {
395002,
},
["Finalização Magistral"] = {
395003,
},
["[DNT] Bud Check"] = {
395011,
},
["Espada de Vanguarda"] = {
395014,
},
["Dispersão de Lava"] = {
395016,
395017,
},
["[DNT] Flying Aggro Trigger"] = {
395030,
},
["[DNT] Flyer Enters Combat - Land Near Target"] = {
395031,
452248,
},
["[DNT] Scene 02 - Conversation"] = {
395033,
},
["[DNT] Ready Dragon"] = {
395034,
},
["[DNT] Not Ready"] = {
395036,
},
["[DNT] Force to Summon Dragon"] = {
395038,
},
["Alma Consumida"] = {
395045,
},
["Afugentar"] = {
395049,
},
["Espirro de Cerveja do Sincelo"] = {
395050,
},
["Keep Icicle Brew Handy [DND]"] = {
395051,
},
["Channel: Earth to Target (Stunned) (Between Hands) [DNT]"] = {
395053,
},
["Fogo Derretido"] = {
395054,
395243,
},
["[DNT] Conversation Aura"] = {
395055,
1303305,
},
["Cegueira Obsidiana"] = {
395058,
},
["Vínculo Telúrico"] = {
395061,
},
["[DNT] Granyth Energy Drain"] = {
395070,
},
["conversation test [DNT]"] = {
395071,
},
["Infinito"] = {
395074,
401218,
404159,
404163,
404377,
404390,
404398,
404399,
404401,
404412,
404414,
404416,
404567,
405653,
407257,
408021,
410510,
410815,
412028,
412335,
412336,
413624,
413659,
415478,
416276,
416277,
416960,
421685,
427924,
},
["[DNT] Tuskarr Holding Lantern"] = {
395075,
},
["Espigões de Escudo"] = {
395076,
395077,
},
["Expulsão Incandescente"] = {
395079,
395080,
395082,
395084,
395086,
395094,
},
["[DNT]Corrupt Soul"] = {
395083,
},
["[DNT] Khadgar Ready State"] = {
395089,
},
["Dragonetinho"] = {
395095,
},
["Garras Fulgurantes"] = {
395097,
},
["Aguardando Arvillo Perdido"] = {
395098,
},
["Caçador de Barganha"] = {
395099,
},
["Rasgo de Linguado"] = {
395103,
395104,
395105,
395106,
395107,
},
["Sola Mors"] = {
395108,
},
["Mordida Sinistra"] = {
395109,
},
["Céus Partidos"] = {
395110,
},
["De Guarda"] = {
395111,
},
["Mandíbula de Lava"] = {
395112,
395113,
},
["Arroto Chamejante"] = {
395115,
},
["Can Have Fallingwater Blessing Outside Misty Vale [DNT]"] = {
395120,
},
["Tremor Tonitruante"] = {
395121,
395125,
420149,
428140,
428143,
},
["Impacto Vaporoso"] = {
395122,
395123,
395159,
419823,
},
["DNT - Iskaara Tuskarr - Rank 03 Unlock Quest"] = {
395138,
},
["DNT - Iskaara Tuskarr - Rank 04 Unlock Quest"] = {
395139,
397062,
},
["DNT - Iskaara Tuskarr - Rank 06 Unlock Quest"] = {
395140,
},
["DNT - Iskaara Tuskarr - Rank 07 Unlock Quest"] = {
395141,
},
["DNT - Iskaara Tuskarr - Rank 09 Unlock Quest"] = {
395142,
},
["DNT - Iskaara Tuskarr - Rank 10 Unlock Quest"] = {
395143,
},
["DNT - Iskaara Tuskarr - Rank 11 Unlock Quest"] = {
395144,
397064,
},
["DNT - Iskaara Tuskarr - Rank 12 Unlock Quest"] = {
395145,
},
["DNT - Iskaara Tuskarr - Rank 13 Unlock Quest"] = {
395146,
},
["DNT - Iskaara Tuskarr - Rank 16 Unlock Quest"] = {
395147,
},
["Chamado do Vento"] = {
395148,
},
["Poder de Ébano"] = {
395152,
395296,
404269,
411349,
412707,
413654,
423803,
426404,
},
["Saco de Tesouros do Zapo Imaculado"] = {
395155,
},
["Saco de Tesouros do Zapo Pesado"] = {
395156,
},
["Golpe Surpresa!"] = {
395161,
},
["Prototremor"] = {
395163,
395164,
395165,
395166,
},
["Cancel Pulling Weeds [DNT]"] = {
395170,
},
["Wearing Several Hot Springs Lei [DNT]"] = {
395171,
},
["Tenazes Ardentes"] = {
395173,
395177,
},
["Display Campaign (DNT)"] = {
395176,
},
["Scriiii!"] = {
395179,
},
["Renome da Expedição Escama de Dragão"] = {
395181,
},
["Desenvoltura Arrojada"] = {
395183,
396749,
},
["Herbalism Tool Equipped (DNT)"] = {
395185,
},
["Estouro Tempestuoso"] = {
395203,
395204,
395206,
},
["Renome do Acordo de Valdrakken"] = {
395209,
},
["Sangramento Imprudente"] = {
395212,
},
["[DNT] Trapped Warden Cosmetic"] = {
395218,
},
["In Upper Seat of the Aspects [DNT]"] = {
395219,
},
["Chama Estilhaçante"] = {
395222,
395224,
395225,
395226,
395227,
395228,
},
["Reaparecimento de Comerciante"] = {
395223,
},
["[DNT] Kill Credit: Watched SotA IGC"] = {
395229,
},
["Tuskarr Weapon Ready [DNT]"] = {
395230,
},
["Investida Espiritual"] = {
395231,
395234,
395237,
395238,
1288300,
},
["[DNT] Colossal Causality - Death Cosmetic"] = {
395232,
},
["[DNT] Bloodelf hurt"] = {
395233,
1257109,
},
["Definir Perícia de Todas as Profissões 100"] = {
395235,
},
["Febre de Enkine"] = {
395240,
},
["Seta Verdejante"] = {
395244,
395245,
},
["Check Threat List for Wranglers [DNT]"] = {
395251,
},
["Tormenta Revolvente"] = {
395254,
395259,
395262,
},
["Orbes Trovejantes"] = {
395256,
},
["Orbe Trovejante"] = {
395260,
426748,
426757,
436742,
436789,
436794,
},
["Potencialização do Ar"] = {
395264,
},
["Minério Iridescente"] = {
395269,
},
["Ofensiva Arcana"] = {
395270,
395271,
395279,
395406,
395412,
395586,
395665,
395666,
395670,
395671,
395676,
395677,
395678,
395679,
},
["Intensidade da Tempestade"] = {
395272,
395341,
},
["Onirídea"] = {
395275,
},
["Turn in Convo [DNT]"] = {
395276,
},
["Teleporte: Valdrakken"] = {
395277,
},
["[DNT] Player Storm Buff"] = {
395280,
},
["Pelego Curioso"] = {
395282,
},
["Rajada Eletrificada"] = {
395285,
},
["Portal: Valdrakken"] = {
395286,
395289,
},
["Efeito de Portal: Valdrakken"] = {
395287,
},
["Manto do Fogo Interno"] = {
395290,
},
["Manto da Vida Deformado"] = {
395293,
},
["Explorers Wagon Light Load [DNT]"] = {
395294,
},
["Batida Titânica"] = {
395299,
395301,
},
["Catástrofe Lazúli"] = {
395300,
395302,
395304,
395309,
395310,
395312,
395314,
395334,
395337,
395338,
395339,
},
["Fishing [DNT]"] = {
395305,
397439,
},
["[DNT] Water Channel"] = {
395307,
},
["Area Trigger: Turn In (Circle + Arrow) [DNT]"] = {
395308,
451468,
466549,
1256034,
1259642,
},
["Emanação Arcana"] = {
395319,
395343,
395348,
395597,
395740,
395741,
},
["[DNT] RP Bed Jump"] = {
395320,
},
["Skinning Tool Equipped (DNT)"] = {
395335,
},
["Laço de Protodracos"] = {
395340,
},
["Remove Visible Aura [DNT]"] = {
395344,
},
["Armadilhas Explosivas"] = {
395346,
395347,
395359,
395361,
},
["Ser Fragmentado"] = {
395351,
395352,
395353,
},
["[DNT] Cancel Player Stormbuff"] = {
395356,
},
["Channel: Show-Off (Multiple Elements) [DNT]"] = {
395357,
},
["Renome dos Centauros Maruuk"] = {
395358,
},
["Morsano Libertado"] = {
395360,
},
["Feridas Salgadas"] = {
395362,
395364,
},
["[DNT] Drop Toy"] = {
395365,
},
["Repetir Defensor"] = {
395368,
395370,
},
["Fishing Tool Equipped (DNT)"] = {
395369,
},
["Boss Emote to Wranglers [DNT]"] = {
395371,
},
["Proteção de Filinto"] = {
395373,
},
["Ventania Rodopiante"] = {
395377,
395379,
395380,
395381,
395382,
395383,
},
["Estouro Primevo"] = {
395378,
397085,
397086,
397087,
},
["Ruína Rodopiante"] = {
395385,
395386,
395387,
},
["Acrescentar Afixo de Pedra-chave: Trovejante"] = {
395388,
},
["Blacksmithing Tool Equipped (DNT)"] = {
395392,
},
["Leatherworking Tool Equipped (DNT)"] = {
395393,
},
["Alchemy Tool Equipped (DNT)"] = {
395394,
},
["Cooking Tool Equipped (DNT)"] = {
395395,
},
["Tailoring Tool Equipped (DNT)"] = {
395396,
},
["Engineering Tool Equipped (DNT)"] = {
395397,
},
["Enchanting Tool Equipped (DNT)"] = {
395398,
},
["Jewelcrafting Tool Equipped (DNT)"] = {
395399,
},
["Inscription Tool Equipped (DNT)"] = {
395400,
},
["Pré-lançamento do Sopro"] = {
395403,
},
["[DNT] Destroyer Death Ping"] = {
395405,
},
["Iridikron Aprisionado"] = {
395409,
},
["[DNT] Destroyer Spawn Ping"] = {
395410,
},
["Vyranoth Aprisionada"] = {
395411,
},
["Marca Flamejade"] = {
395413,
395414,
},
["Remédio de Contato"] = {
395416,
395428,
},
["Adrenalina Aprimorada"] = {
395422,
395424,
},
["Mamute do grande roubo"] = {
395425,
},
["[DNT] Cancel Trouble with Taivan Auras"] = {
395430,
},
["Moldar Tormenta"] = {
395433,
395435,
},
["Botas de Peixe-arma"] = {
395436,
},
["Explosão das Botas de Peixe-arma"] = {
395438,
},
["Sapos Viscosos"] = {
395440,
395444,
395445,
},
["[DNT] Gunfish Boots - Override Button"] = {
395441,
},
["[DNT] Obtain Primal Bear Cub"] = {
395443,
},
["Signos da Alma"] = {
395446,
},
["Rugido Vorticial"] = {
395448,
395450,
395453,
395454,
},
["Interceptador"] = {
395452,
1300582,
},
["DNT - Dragonscale Expedition - Rank 06 Unlock Quest"] = {
395455,
},
["DNT - Dragonscale Expedition - Rank 08 Unlock Quest"] = {
395456,
},
["Quest Highlight Control [DNT]"] = {
395462,
},
["Impacto Ascendente"] = {
395464,
395480,
395486,
},
["Inscription Gear Equipped (DNT)"] = {
395467,
},
["Jewelcrafting Gear Equipped (DNT)"] = {
395468,
},
["Enchanting Gear Equipped (DNT)"] = {
395469,
},
["Engineering Gear Equipped (DNT)"] = {
395470,
},
["Tailoring Gear Equipped (DNT)"] = {
395471,
},
["Cooking Gear Equipped (DNT)"] = {
395472,
},
["Alchemy Gear Equipped (DNT)"] = {
395473,
},
["Leatherworking Gear Equipped (DNT)"] = {
395474,
},
["Blacksmithing Gear Equipped (DNT)"] = {
395475,
},
["Fishing Gear Equipped (DNT)"] = {
395476,
},
["Skinning Gear Equipped (DNT)"] = {
395477,
},
["Herbalism Gear Equipped (DNT)"] = {
395478,
},
["Selagem"] = {
395479,
395484,
395485,
395494,
395500,
},
["Ventos Implacáveis"] = {
395489,
395491,
395759,
},
["Aceleração Desdenhosa"] = {
395492,
395495,
395498,
},
["Raios Selvagens"] = {
395493,
395497,
395503,
395508,
},
["Processador"] = {
395499,
},
["[DNT] Back to the Seat of the Aspects"] = {
395502,
},
["Caos Trovejante"] = {
395504,
395509,
395511,
395513,
395514,
},
["Adoração Morosa"] = {
395505,
395516,
395517,
395518,
395532,
395535,
},
["Projétil Temporal"] = {
395506,
395507,
410819,
},
["Indumentária: Armadura de Placa do Aspirante Cósmico"] = {
395515,
},
["Indumentária: Armadura de Malha do Aspirante Cósmico"] = {
395520,
},
["Indumentária: Armadura de Couro do Aspirante Cósmico"] = {
395522,
},
["Indumentária: Armadura de Tecido do Aspirante Cósmico"] = {
395523,
},
["Indumentária: Armadura de Guerreiro do Gladiador Cósmico"] = {
395524,
},
["Indumentária: Armadura de Bruxo do Gladiador Cósmico"] = {
395525,
},
["Indumentária: Armadura de Xamã do Gladiador Cósmico"] = {
395526,
},
["Indumentária: Armadura de Ladino do Gladiador Cósmico"] = {
395527,
},
["Indumentária: Armadura de Sacerdote do Gladiador Cósmico"] = {
395528,
},
["Indumentária: Armadura de Paladino do Gladiador Cósmico"] = {
395529,
},
["Indumentária: Armadura de Monge do Gladiador Cósmico"] = {
395530,
},
["Indumentária: Armadura de Mago do Gladiador Cósmico"] = {
395533,
},
["Indumentária: Armadura de Caçador do Gladiador Cósmico"] = {
395534,
},
["Indumentária: Armadura de Druida do Gladiador Cósmico"] = {
395536,
},
["Indumentária: Armadura de Caçador de Demônios do Gladiador Cósmico"] = {
395537,
},
["Indumentária: Armadura de Cavaleiro da Morte do Gladiador Cósmico"] = {
395538,
},
["Indumentária: Armadura de Placa do Aspirante Desacorrentado"] = {
395539,
},
["Devoradora de Tempestade"] = {
395548,
395818,
395884,
395885,
395887,
395889,
},
["Inferno Vivo"] = {
395551,
395553,
395554,
395556,
},
["[DNT] Cosmetic Spawn State"] = {
395566,
},
["Indumentária: Armadura de Malha do Aspirante Desacorrentado"] = {
395575,
},
["Indumentária: Armadura de Couro do Aspirante Desacorrentado"] = {
395576,
},
["Indumentária: Armadura de Tecido do Aspirante Desacorrentado"] = {
395577,
},
["Indumentária: Armadura de Placa do Gladiador Desacorrentado"] = {
395579,
},
["Indumentária: Armadura de Malha do Gladiador Desacorrentado"] = {
395580,
},
["Indumentária: Armadura de Couro do Gladiador Desacorrentado"] = {
395581,
},
["[DNT] Generic - 10s Fear"] = {
395582,
},
["Indumentária: Armadura de Tecido do Gladiador Desacorrentado"] = {
395583,
},
["Renome dos Morsanos de Iskaara"] = {
395584,
},
["Indumentária: Armadura de Placa do Aspirante Pecaminoso"] = {
395585,
},
["Indumentária: Armadura de Malha do Aspirante Pecaminoso"] = {
395587,
},
["Indumentária: Armadura de Couro do Aspirante Pecaminoso"] = {
395588,
},
["Indumentária: Armadura de Tecido do Aspirante Pecaminoso"] = {
395589,
},
["Indumentária: Armadura de Placa do Gladiador Pecaminoso"] = {
395590,
},
["Indumentária: Armadura de Malha do Gladiador Pecaminoso"] = {
395591,
},
["Indumentária: Armadura de Couro do Gladiador Pecaminoso"] = {
395592,
},
["Indumentária: Armadura de Tecido do Gladiador Pecaminoso"] = {
395593,
},
["Escória de Lesma"] = {
395951,
},
["Arsenal: Armas do Gladiador Cósmico"] = {
395595,
},
["[DNT]Hunting Party - Zone 1 - Aura - Timer"] = {
395596,
},
["Tempo Preparado"] = {
395601,
395602,
395603,
},
["[DNT] Rocdrop Ping"] = {
395604,
},
["Guinchado de Pinocurto"] = {
395606,
},
["Arcane Energy [DNT]"] = {
395607,
},
["Tranca de Gelo"] = {
395608,
},
["Proteção das Chamas"] = {
395610,
},
["Arsenal: Armas do Aspirante Cósmico"] = {
395614,
},
["Arsenal: Armas do Gladiador Desacorrentado"] = {
395615,
},
["Arsenal: Armas do Aspirante Desacorrentado"] = {
395616,
},
["Arsenal: Armas do Aspirante Pecaminoso"] = {
395617,
},
["Arsenal: Armas de Revendreth do Gladiador Pecaminoso"] = {
395618,
},
["Arsenal: Armas de Maldraxxus do Gladiador Pecaminoso"] = {
395619,
},
["Arsenal: Armas do Bastião do Gladiador Pecaminoso"] = {
395620,
},
["Arsenal: Armas de Ardena do Gladiador Pecaminoso"] = {
395621,
},
["Aliada Penazul"] = {
395622,
395623,
},
["Lesma Agigantante"] = {
395626,
395632,
},
["[DNT] Send Event: Personal Clones"] = {
395631,
},
["[DNT] Card - Self (YGR)"] = {
395633,
},
["Horrific Conjuration [DNT]"] = {
395634,
},
["Scene [dnt]"] = {
395635,
},
["[DNT]Hunting Party - Zone 2 - Aura - Timer"] = {
395636,
},
["[DNT]Hunting Party - Zone 3 - Aura - Timer"] = {
395637,
},
["[DNT]Hunting Party - Zone 4 - Aura - Timer"] = {
395638,
},
["Conjuração Horrenda"] = {
395639,
395640,
395641,
395642,
395643,
395645,
395649,
},
["Forja do Frio"] = {
395646,
},
["Surto Flamejante"] = {
395647,
407573,
407577,
407579,
407586,
},
["Impacto Encharcado"] = {
395648,
453709,
},
["Soltar Bola"] = {
395657,
},
["Shatter Illustrious Insight (DNT)"] = {
395662,
},
["Combine Lesser Illustrious Insight (DNT)"] = {
395663,
},
["[DNT] Spawn State"] = {
395664,
},
["[DNT] Active State"] = {
395672,
430425,
},
["Dummy Aura Spawn [DNT]"] = {
395673,
398822,
399936,
},
["Preparar-se para a Batalha"] = {
395675,
},
["Testing [DNT]"] = {
395682,
400609,
},
["Animar Núcleo Terrano"] = {
395683,
395684,
},
["Bramido Brutal"] = {
395685,
},
["Brute Energize Aura [DNT]"] = {
395689,
},
["Raio Imbuído"] = {
395691,
408387,
471258,
},
["Brutalidade Selvagem"] = {
395692,
395697,
395699,
395704,
395708,
395709,
395710,
395711,
395712,
395713,
395714,
395747,
396017,
396244,
396245,
},
["Brute Energize Aura Viz [DNT]"] = {
395693,
},
["Mordida Assustada"] = {
395695,
},
["Trituração das Ilhas do Dragão"] = {
395696,
},
["Pelego de Escama Lustrosa"] = {
395700,
},
["Arcanocristais Mistos"] = {
395705,
},
["Pelego Denso"] = {
395706,
},
["Ascendência Primeva"] = {
395707,
395783,
},
["Inserir Moeda"] = {
395716,
},
["Shadowlands Selecionada"] = {
395719,
397733,
},
["Colocar Brinquedo 01 C1"] = {
395720,
},
["Brinquedo - AoSurgir"] = {
395723,
},
["Canhão de Arco Voltaico"] = {
395724,
395729,
397885,
},
["Ganho de Prêmio - Brinquedo 01"] = {
395726,
},
["Teleporte: Vale Alterac"] = {
395727,
},
["Anim Replacement Set"] = {
395731,
395732,
395733,
395748,
},
["Explorer Cat Hat [DNT]"] = {
395738,
},
["Retorno da Finalidade"] = {
395739,
},
["Black Dragon's Challenge Dummy"] = {
395752,
},
["Salva de Setas de Magma"] = {
395756,
},
["Reforja Incandescente"] = {
395763,
395764,
395765,
},
["Equipamentos de Arco Voltaico"] = {
395770,
},
["Prospectar Núcleo Rúnico"] = {
395772,
},
["Peixe Lançado pelo Gelo"] = {
395782,
},
["In Fishing Hole: Over Water [DNT]"] = {
395785,
},
["Poços da Vida Rubi"] = {
395786,
},
["[DNT]RP Player Range Check Area Trigger"] = {
395788,
},
["Prancha de Surfe Tubular"] = {
395789,
},
["Teleporte: Bastilha Lobo do Gelo"] = {
395790,
},
["Prancha de Surfe Nodosa"] = {
395791,
},
["Pedra de Regresso de Thrall"] = {
395792,
398099,
},
["Larapiado!"] = {
395794,
395858,
},
["Gelador"] = {
395797,
470208,
},
["Channel: Hold Surfboard Overhead (Kid) [DNT]"] = {
395801,
},
["Iniciar Escolha do Jogador"] = {
395806,
419532,
},
["Capuz Sazonal do Topógrafo"] = {
395807,
},
["Channel: Hold Surfboard On Side [DNT]"] = {
395808,
},
["Cordão Sazonal do Topógrafo"] = {
395809,
},
["Golpe Tritura-ossos"] = {
395810,
395811,
},
["Luvas Sazonais do Topógrafo"] = {
395813,
},
["Calças Sazonais do Topógrafo"] = {
395814,
},
["Omoplatas Sazonais do Topógrafo"] = {
395815,
},
["Núcleo Magmático"] = {
395816,
},
["Barreira Gélida"] = {
395817,
395820,
396005,
},
["Raiva Imortal"] = {
395819,
},
["Bênção do Gelo"] = {
395821,
395898,
},
["[DNT] Show Menu"] = {
395822,
},
["[DNT] Contribution Made (10)"] = {
395823,
},
["Cortes Feios"] = {
395824,
395832,
},
["onInteract with Toy (cap)"] = {
395825,
},
["Estripa Decepadora"] = {
395827,
},
["Beijo de Ohn'ahra"] = {
395830,
},
["Raio Dilacerante"] = {
395833,
},
["Coifa Resistente do Abre-trilhas"] = {
395839,
},
["Channel: Surfboard On Back [DNT]"] = {
395840,
},
["Cinto Encadeado Resistente do Abre-trilhas"] = {
395844,
},
["Guantes Resistentes do Abre-trilhas"] = {
395845,
},
["Guarda-pernas Resistente do Abre-trilhas"] = {
395847,
},
["Espeto Resistente do Abre-trilhas"] = {
395851,
},
["Caipedra"] = {
395854,
395856,
395857,
423912,
423915,
423916,
},
["Açoite Untuoso"] = {
395855,
},
["Grito Assombroso"] = {
395859,
},
["Cinto de Treino do Pioneiro"] = {
395863,
},
["Capucho de Treino do Pioneiro"] = {
395864,
},
["Luvas de Treino do Pioneiro"] = {
395865,
},
["Perneiras de Treino do Pioneiro"] = {
395867,
},
["Ombreiras de Treino do Pioneiro"] = {
395868,
},
["Solilóquio Sonâmbulo"] = {
395872,
},
["Wakeboarding Rope [DNT]"] = {
395876,
},
["[DNT] Spirit of Thunder Ridge Wisp Visual"] = {
395877,
},
["Manoplas Peritas do Explorador"] = {
395879,
},
["Espaldares Peritas do Explorador"] = {
395880,
},
["Grevas Peritas do Explorador"] = {
395881,
},
["Elmo Perito do Explorador"] = {
395883,
},
["Couraça de Placa do Explorador"] = {
395886,
},
["Surf Exit [DNT]"] = {
395890,
},
["[DNT] Hornswog Chorus Event Timer - Sound Only"] = {
395891,
},
["Leito Rochoso Irrompente"] = {
395893,
395894,
395895,
395896,
398067,
},
["Pisão Congelado"] = {
395899,
},
["Pés Firmes"] = {
395900,
},
["[DNT] Restrict Player Targeting"] = {
395901,
},
["Passo Gelado"] = {
395902,
395903,
},
["Fatiamento Congelante"] = {
395924,
},
["Malevolência da Tempestade"] = {
395929,
395930,
},
["Ar Desperto"] = {
395932,
},
["Auto-Grant Talent [DNT]"] = {
395933,
395945,
},
["Evocar Totem Necrótico"] = {
395934,
395935,
},
["Gelo Desperto"] = {
395940,
},
["Destroçada Deslizante"] = {
395942,
},
["Muco Abrasador"] = {
395943,
},
["Estouro Purulante"] = {
395947,
395949,
395950,
},
["Manatrama"] = {
395954,
395955,
395956,
395957,
},
["[DNT] Tuskarr Kid Wear Sunglasses"] = {
395958,
},
["Munhequeiras Aliadas do Companheirismo"] = {
395959,
},
["[DNT] Cancel All Private Conversations"] = {
395966,
},
["Retalhador de Aço"] = {
395967,
},
["Gelo Esfacelado"] = {
395969,
395970,
},
["Bênção do Cronomante"] = {
395971,
},
["Avanço Temporal"] = {
395972,
},
["Edge Highlight (Yellow) + Transparency [DNT]"] = {
395973,
},
["Usando óculos para proteger contra a claridade da neve"] = {
395978,
},
["[DNT] Kill Credit - Harleen Cued"] = {
395979,
},
["Armamentos Superaquecidos"] = {
395982,
},
["Armamentos da Escama Purificantes"] = {
395983,
},
["Supervisionado Corretamente"] = {
395985,
},
["James's Area Trigger Test"] = {
395986,
},
["Armamentos de Calor Pustuloso"] = {
395989,
},
["Colisão Torrencial"] = {
395991,
},
["[DNT] Restricted Player Targeting"] = {
395995,
},
["Exibição Territorialista"] = {
396001,
396003,
},
["Bicada Feroz"] = {
396007,
456147,
},
["Lágrimas da Dor"] = {
396008,
396009,
396010,
},
["Corrente de Ar Ascendente"] = {
396016,
},
["Ataque de Raiva"] = {
396018,
},
["Barreira Dourada"] = {
396020,
396021,
396029,
},
["Espetos Derretidos"] = {
396022,
},
["Rugido Incinerante"] = {
396023,
},
["Espeto Derretido"] = {
396024,
396025,
396026,
396028,
},
["Fissuras Derretidas"] = {
396030,
},
["Fissura Derretida"] = {
396031,
},
["Fissura Ígnea Maior"] = {
396033,
396094,
396099,
},
["Aura Calmante"] = {
396034,
},
["Impacto Surgente"] = {
396037,
396038,
},
["Capitão Flamescama"] = {
396039,
},
["Defesas Adamantinas"] = {
396041,
1227345,
1240833,
},
["Feito Irmãos de Ninhada"] = {
396043,
},
["Granizada"] = {
396044,
1307297,
},
["Coração Pervertido"] = {
396046,
},
["[DNT] Untargetable VFX"] = {
396048,
},
["[DNT] Play Movie - Dragonflight IKE"] = {
396049,
1240582,
},
["Isca de tartaruga"] = {
396053,
396095,
},
["Fogo Desperto"] = {
396055,
},
["Bandeira da Vitória do Rachador"] = {
396058,
},
["Totem Focalizador da Água"] = {
396059,
},
["Totem Focalizador da Água - Desativar"] = {
396060,
},
["Totem Focalizador da Água - Desativado"] = {
396064,
},
["Totem Fortalecido"] = {
396066,
},
["Aguilhões Terranos"] = {
396069,
},
["Cochilo de Gato"] = {
396073,
},
["[DNT] Abandon Quest - Cancel Conversation"] = {
396080,
},
["Edema Elemental"] = {
396084,
},
["Unidade Carregadora de Jaka'Cola"] = {
396086,
396427,
466391,
471916,
471919,
471954,
},
["[DNT] Conversation - Avethyra"] = {
396090,
},
["Dispensador de Jaka'Cola"] = {
396096,
396097,
},
["Jaka'Cola: Disparada"] = {
396100,
},
["Jaka'Cola: Dano"] = {
396103,
},
["Jaka'Cola: Defesa"] = {
396104,
},
["Chamas Famintas"] = {
396107,
},
["Update Phase Shift and Zone Auras (Demon Creator)"] = {
396110,
},
["Chuva Fétida"] = {
396115,
396116,
396117,
},
["Visão de Vorquim Esquivo"] = {
396118,
},
["Duplicador A.S.A.L.V.O. 76C"] = {
396119,
401312,
},
["[DNT] Generic Sound Squisher - RTC Audio Annihilator"] = {
396120,
},
["Teleporte: Grim Batol"] = {
396121,
},
["[DNT] Cancel RTC Sound Squisher Aura"] = {
396122,
},
["Teleporte: Ofensiva Nokhid"] = {
396123,
},
["Teleporte: Câmara Lazúli"] = {
396125,
},
["Teleporte: Academia Algeth'ar"] = {
396126,
},
["Teleporte: Uldaman - Legado de Tyr"] = {
396127,
},
["Teleporte: Neltharus"] = {
396128,
},
["Teleporte: Clareira de Courambaia"] = {
396129,
},
["Teleporte: Salões da Infusão"] = {
396130,
},
["Teleporte: Templo da Serpente de Jade"] = {
396132,
},
["Rações de Autoaquecimento"] = {
396133,
396404,
},
["Summon Predator (DND)"] = {
396134,
},
["Dispositivo de Deflexão de Banana"] = {
396135,
},
["Pensamentos Perigosos"] = {
396136,
396137,
396138,
396139,
},
["Inspiração Artística"] = {
396140,
},
["Completando Obra-prima"] = {
396141,
},
["Sentimento de Superioridade"] = {
396149,
396150,
396151,
396153,
396154,
},
["Sentimento de Inferioridade"] = {
396152,
},
["Arma Afiada Primeva"] = {
396155,
396156,
396157,
},
["[DNT] Clear Beaver Dam"] = {
396160,
},
["Khaz'gorita"] = {
396162,
},
["Dragon Isles Blacksmithing Knowledge (DNT)"] = {
396163,
},
["Spirit Totem Cosmetic Effect [DNT]"] = {
396165,
},
["Pedra com Carga Elemental"] = {
396169,
},
["Caçar umas raias"] = {
396170,
},
["Pólen Imbuído"] = {
396171,
},
["Enganar para ganhar"] = {
396172,
396210,
},
["Osso Saturado"] = {
396173,
},
["Areias da Perfeição Temporal"] = {
396176,
},
["Botão do Homem Morto"] = {
396181,
466313,
466520,
},
["Banquete Rubi Completo"] = {
396184,
},
["Conjurante de Aprimoramento"] = {
396186,
462074,
1256942,
},
["Bolsão Temporal"] = {
396190,
},
["Dilatação Temporal"] = {
396194,
},
["Aprimoramento de Engenharia"] = {
396199,
},
["[DNT] Ruby Food Check"] = {
396202,
},
["Estimulante Tóxico"] = {
396208,
396218,
},
["Pilha de Ouro Interessante"] = {
396213,
396214,
396215,
},
["Tempestade Perseguidora"] = {
396219,
},
["[DNT] Beaver Stuck Tracker"] = {
396221,
},
["Controle de Presença"] = {
396225,
},
["[DNT] Beaver Stuck Tracker - Set Five Stacks"] = {
396227,
},
["Hold Fish (DNT)"] = {
396228,
396619,
397009,
},
["[DNT] Beaver Stuck Tracker - Remove One Stack"] = {
396229,
},
["Pipa de Yennu"] = {
396236,
},
["Slip Away Land (DNT)"] = {
396237,
},
["Harmonização Primeva"] = {
396241,
396242,
396243,
397532,
},
["Estandarte dos Exploradores"] = {
396255,
396256,
396257,
408319,
409870,
},
["Detonando Pancada Pétrea"] = {
396264,
},
["Detonação da Pancada Pétrea"] = {
396265,
},
["Sofrimento Mortal"] = {
396266,
},
["Pancada Pétrea Letal"] = {
396267,
396268,
396269,
396271,
},
["DNT - Iskaara Tuskarr - Rank 17 Unlock Quest"] = {
396270,
},
["DNT - Iskaara Tuskarr - Rank 18 Unlock Quest"] = {
396272,
},
["DNT - Iskaara Tuskarr - Rank 19 Unlock Quest"] = {
396273,
},
["DNT - Iskaara Tuskarr - Rank 21 Unlock Quest"] = {
396274,
},
["DNT - Iskaara Tuskarr - Rank 23 Unlock Quest"] = {
396276,
},
["[DNT] Cancel Ruby Aura"] = {
396277,
},
["DNT - Iskaara Tuskarr - Rank 24 Unlock Quest"] = {
396279,
},
["Fish Out of Water (DNT)"] = {
396280,
},
["DNT - Iskaara Tuskarr - Rank 25 Unlock Quest"] = {
396281,
},
["DNT - Iskaara Tuskarr - Rank 27 Unlock Quest"] = {
396283,
},
["DNT - Iskaara Tuskarr - Rank 28 Unlock Quest"] = {
396285,
},
["DNT - Iskaara Tuskarr - Rank 29 Unlock Quest"] = {
396293,
},
["DNT - Iskaara Tuskarr - Rank 30 Unlock Quest"] = {
396294,
},
["Maintain Aura: Squire Torrick [DNT]"] = {
396295,
},
["Mensagem Clandestina"] = {
396296,
},
["Dragons Reunited Fade (DNT)"] = {
396297,
},
["Need Sparks of Life [DNT]"] = {
396298,
},
["Barrilete de Pólvora"] = {
396301,
},
["Bomba da Pólvora"] = {
396307,
396308,
},
["Indumentária da Guarda Leonina"] = {
396309,
},
["[DNT] Trigger Conversation + Ping Summon"] = {
396312,
1256082,
},
["Disseminar decomposição"] = {
396314,
},
["Salva do Boleadeiras"] = {
396316,
},
["Segurar bola"] = {
396319,
},
["[DNT] Under Lion's Pride"] = {
396321,
},
["[DNT] Teleport to Outside Titan Facility"] = {
396324,
},
["Sepultamento Gélido"] = {
396326,
396327,
396329,
396331,
396335,
396374,
},
["Pulso Estremecedor"] = {
396328,
},
["Golpe Tempestuoso"] = {
396330,
},
["Periodic Test [DNT]"] = {
396334,
},
["Fábrica de Bolso"] = {
396336,
396337,
1214986,
1214993,
1216210,
1216258,
1216259,
1216351,
1216352,
1216547,
1216548,
1216549,
1216550,
},
["Rajada de Sentinela"] = {
396341,
},
["Mastigada Fatal"] = {
396353,
},
["[DNT] Has Turtle Bait"] = {
396354,
},
["Dissipação Lazúli"] = {
396356,
396373,
},
["Fica Frio"] = {
396358,
},
["Talho Cegante"] = {
396360,
},
["Bomba de Semente"] = {
396362,
},
["Marca do Vento"] = {
396364,
},
["Tormento Frígido"] = {
396366,
},
["Kalecgos's Aid (DNT)"] = {
396368,
},
["Marca dos Raios"] = {
396369,
},
["Destruição Glacial"] = {
396370,
399653,
},
["Sementes Coletadas"] = {
396371,
},
["Poder Convocado"] = {
396375,
},
["[DNT]Root Creature for Seed Bomb"] = {
396378,
},
["Salmão Escorregadio"] = {
396381,
},
["Isca de Bakar"] = {
396383,
396387,
},
["Cristais Endurecidos"] = {
396384,
},
["Colisão Glacial"] = {
396388,
},
["Saudação Glacial"] = {
396393,
396394,
},
["Rustling Bush (DNT)"] = {
396397,
396433,
396636,
396655,
},
["Nevasca Frígida"] = {
396399,
396400,
396401,
},
["[DNT] Scene 07 - Conversation"] = {
396405,
396408,
},
["Velocidade Escorregadia"] = {
396407,
},
["Sobrecarga Primeva"] = {
396411,
},
["Dolphins [DNT]"] = {
396413,
},
["Impacto do Furacão"] = {
396415,
397109,
},
["Portal para a Floresta de Jade"] = {
396416,
},
["Highlight (DNT)"] = {
396419,
396420,
396422,
406537,
412016,
445543,
445592,
445595,
},
["Slippery Salmon Despawn Timer (DNT)"] = {
396421,
},
["Chamas Primevas"] = {
396432,
},
["Recrutar Lacaio"] = {
396436,
},
["Tecnologia de Deslizamento"] = {
396437,
},
["[DNT] Test: Area Trigger Print"] = {
396440,
},
["Chapéu do Explorador Enorme"] = {
396443,
396444,
},
["Infrator de Espaço Pessoal"] = {
396446,
},
["Voraxian visits a boat [DNT]"] = {
396448,
},
["Flashy Rocks Aura"] = {
396449,
},
["Lanterna de Borboleta"] = {
396450,
},
["[DNT] Butterfly Lantern"] = {
396453,
396456,
396458,
},
["Borrifo Cristalizante"] = {
396454,
},
["Poção de Velocidade Burlesca"] = {
396457,
},
["[DNT] Major Storms Cooldown Timer"] = {
396459,
},
["Whelp Sitting on Head [DNT]"] = {
396461,
},
["DNT - Valdrakken Accord - Rank 03 Unlock Quest"] = {
396465,
},
["Fonte Rejuvenescedora Descongelada"] = {
396466,
396472,
},
["Ruptura Terrana"] = {
396467,
396474,
396488,
396489,
396495,
396496,
396503,
},
["Quebra de Barreira"] = {
396469,
},
["DNT - Valdrakken Accord - Rank 05 Unlock Quest"] = {
396470,
},
["Stop Kal Highlight (DNT)"] = {
396471,
},
["Stop Dispel Highlight (DNT)"] = {
396473,
},
["Retalho de Bandagem Primordial"] = {
396481,
},
["Selecionando Bebida"] = {
396482,
},
["Fogo Convocado"] = {
396487,
},
["DNT - Valdrakken Accord - Rank 06 Unlock Quest"] = {
396490,
},
["Gelo Convocado"] = {
396494,
},
["DNT - Valdrakken Accord - Rank 07 Unlock Quest"] = {
396497,
},
["Highlight Check (DNT)"] = {
396499,
},
["Arremesso do Chapéu"] = {
396500,
421669,
},
["Runa Pedra Furada"] = {
396501,
},
["Terra Convocada"] = {
396502,
},
["Raio Convocado"] = {
396508,
},
["Experiência Desoxigenada"] = {
396509,
},
["Clear Highlights (DNT)"] = {
396510,
},
["Dragonriding Debug Glyph Test [DNT]"] = {
396516,
},
["Arremessar Lança!"] = {
396528,
396531,
396838,
396841,
396842,
},
["Fios de Alarme Eletrificados"] = {
396529,
396530,
396535,
396541,
396548,
},
["[DNT] Throw Spear!"] = {
396533,
396534,
396843,
},
["Dance até Morrer"] = {
396539,
},
["Frialdade"] = {
396540,
},
["[DNT] Near Raven Hill Mansion"] = {
396542,
},
["Bolsa de Moedas Sumida"] = {
396543,
},
["Solo Calcinado"] = {
396544,
},
["Ipko Ghost Transform [DNT]"] = {
396547,
},
["[DNT] Send Event: Play ARTC"] = {
396554,
},
["Estandarte de Guerra da Ira"] = {
396555,
396594,
397186,
},
["Céus Trovejantes"] = {
396559,
},
["[DND] Quest Flag"] = {
396561,
},
["[DNT] Molten Boulder"] = {
396564,
},
["Dragons Reunited Cancel Fade (DNT)"] = {
396567,
},
["Puxada de Corda!"] = {
396569,
396570,
396572,
396574,
},
["Escamas Temperadas"] = {
396571,
},
["DNT - Valdrakken Accord - Rank 09 Unlock Quest"] = {
396573,
},
["Arcane Ice [DNT]"] = {
396576,
},
["Chifre da Diligência"] = {
396577,
396579,
396584,
396585,
396586,
396587,
},
["Pele Xistosa"] = {
396578,
},
["[DNT] Crystallized Steelshard Cosmetic Desaturate"] = {
396583,
},
["Bebericando Kafa"] = {
396589,
},
["Teleporte: Costa Adornada"] = {
396591,
},
["Sonho com Wistera"] = {
396593,
},
["Frio Adormecente"] = {
396595,
},
["Ecos da Tempestade"] = {
396597,
},
["DNT - Valdrakken Accord - Rank 10 Unlock Quest"] = {
396598,
},
["[DNT]Leave Area, play RTC2"] = {
396602,
},
["Balido Guinchante"] = {
396605,
},
["Pinha da Fagulha"] = {
396606,
},
["Talentos de Guarnição de Desbloqueio de Conta"] = {
396612,
},
["Mordida Estilhaçante"] = {
396613,
},
["Peçonha da Pedra"] = {
396614,
1298417,
1298418,
},
["Dilaceração da Tormenta"] = {
396617,
},
["Tilápia Debatidiça"] = {
396621,
},
["Pinha de Fagulha"] = {
396622,
},
["Polimorfia - Cadeira Chique"] = {
396623,
},
["Fissura da Tempestade"] = {
396624,
396649,
396779,
396801,
},
["Jorro de Toxina"] = {
396625,
},
["[DNT] Apply Override Bag of Helpful Goods"] = {
396626,
},
["Procurar Bolsa de Itens Úteis"] = {
396627,
456663,
},
["DNT - Valdrakken Accord - Rank 12 Unlock Quest"] = {
396628,
},
["DNT - Valdrakken Accord - Rank 13 Unlock Quest"] = {
396630,
},
["DNT - Valdrakken Accord - Rank 17 Unlock Quest"] = {
396632,
},
["Evocar Peixão (caranguejo de gelo) - pesca no gelo"] = {
396633,
},
["Rustling Bush [DNT]"] = {
396634,
396662,
},
["DNT - Valdrakken Accord - Rank 18 Unlock Quest"] = {
396635,
},
["Bote Sangrento"] = {
396637,
396639,
411809,
427173,
427175,
427182,
},
["DNT - Valdrakken Accord - Rank 19 Unlock Quest"] = {
396638,
},
["Chamar Zapinhos"] = {
396642,
},
["[DNT] Timeless Sight"] = {
396644,
},
["Instinto Selvagem"] = {
396645,
},
["Torpor Esmeralda"] = {
396647,
},
["[DNT]Ice Bomb Area Trigger Spell Visual"] = {
396652,
},
["DNT - Valdrakken Accord - Rank 20 Unlock Quest"] = {
396656,
},
["DNT - Valdrakken Accord - Rank 15 Unlock Quest"] = {
396657,
},
["Setas Trovejantes"] = {
396659,
396660,
396661,
},
["DNT - Valdrakken Accord - Rank 21 Unlock Quest"] = {
396663,
},
["DNT - Valdrakken Accord - Rank 23 Unlock Quest"] = {
396664,
},
["Impacto Fulgurante"] = {
396665,
401340,
1214133,
1217351,
},
["Escorregadio quando molhado"] = {
396666,
396668,
},
["Segurar Muitos Cards de Hearthstone"] = {
396669,
},
["[DNT] Tuskarr Wear Bling Glasses"] = {
396670,
},
["DNT - Valdrakken Accord - Rank 25 Unlock Quest"] = {
396673,
},
["Talho de Ruptura"] = {
396674,
404907,
},
["Dilaceração Hemorrágica"] = {
396675,
},
["[DNT] ] Chargath Teleport"] = {
396677,
},
["Ventania Final"] = {
396681,
396691,
396929,
},
["Arvillo Perdido"] = {
396683,
},
["Tempestade de Insetos Ligeiros"] = {
396684,
396685,
},
["Nova de Magma"] = {
396689,
},
["Voo Ambíguo"] = {
396690,
},
["DNT - Valdrakken Accord - Rank 27 Unlock Quest"] = {
396692,
},
["Polimorfia - Poste de Luz"] = {
396693,
},
["Fire Infusion [DNT]"] = {
396694,
},
["Golpes Racha-terra"] = {
396695,
396696,
396697,
},
["Cápsula de Diligência de Ataque"] = {
396700,
},
["DNT - Valdrakken Accord - Rank 28 Unlock Quest"] = {
396701,
},
["DNT - Valdrakken Accord - Rank 29 Unlock Quest"] = {
396702,
},
["Oferecer Barril"] = {
396703,
396994,
397736,
397739,
},
["DNT - Valdrakken Accord - Rank 30 Unlock Quest"] = {
396704,
},
["Quest Cleanup"] = {
396705,
},
["[DNT]Volcano Spawn"] = {
396707,
},
["[DNT]Random Arcane Effect Trigger Spell"] = {
396711,
},
["Cascafarpa"] = {
396716,
},
["Flag Quest [DNT]"] = {
396726,
466227,
466228,
466229,
466230,
},
["Tocaieira da Câmara"] = {
396728,
396730,
396732,
},
["Andarilhos da Água de Iskaara"] = {
396729,
},
["Sala do Tesouro"] = {
396731,
398173,
408073,
1318775,
},
["[DNT] Waterwalkers - Override Button"] = {
396733,
},
["Mortalha Tempestuosa"] = {
396734,
},
["Cadáver Inchado"] = {
396735,
396745,
396750,
},
["[DNT]Volcanic Eruption"] = {
396736,
},
["Salto Colossal"] = {
396739,
396740,
},
["Pinçadinha"] = {
396742,
},
["Taivan Test [DNT]"] = {
396744,
},
["[DNT] Reward Baby Turtle"] = {
396747,
},
["Presas Glaciais"] = {
396751,
396759,
},
["Vislumbre de um Sonho"] = {
396753,
400736,
},
["Replay Conversation [DNT]"] = {
396754,
},
["Cronodeslocamento"] = {
396757,
},
["Dream Manifest [DNT]"] = {
396763,
},
["Usando Caminháguas"] = {
396764,
},
["Voo Icariano"] = {
396765,
396772,
},
["Usando Planáguas"] = {
396766,
},
["Remover Gambiarra"] = {
396767,
},
["Limpar Rastreamento"] = {
396773,
397589,
397591,
397614,
},
["Escudo de Sísmico"] = {
396774,
},
["Brutalidade Terrana"] = {
396775,
},
["Frasco da Renovação Poderoso"] = {
396776,
},
["Kit de Remoção de Gambiarra"] = {
396777,
},
["Esfregão Vertical Quebrável (Repete-se)"] = {
396778,
},
["Escudo Congelado"] = {
396780,
},
["Unidade de Transposição Plenária"] = {
396781,
},
["[DNT] Human Taking Notes"] = {
396785,
},
["Perseguição Gélida"] = {
396786,
396797,
396810,
397088,
397089,
397090,
},
["Manancial de Proteção das Chamas"] = {
396787,
396803,
},
["Geada Lufante"] = {
396788,
396789,
396792,
396794,
396795,
},
["Picada Cáustica"] = {
396796,
},
["Holofote Arcano"] = {
396799,
},
["[DNT] Chasing the Wind Convo Started"] = {
396800,
},
["Fonte Congelada"] = {
396804,
},
["Rugido Fura-tímpano"] = {
396805,
1271755,
},
["Shape Earth"] = {
396806,
},
["Estripamento Selvagem"] = {
396807,
},
["Skate Flutuante Arcano"] = {
396808,
},
["Invisibilidade Pessoal"] = {
396809,
},
["Impacto Místico"] = {
396812,
},
["Ofensiva Congelada"] = {
396814,
396820,
1227501,
1227503,
1227518,
},
["Polimorfia - Protodragonete"] = {
396815,
},
["Muco Congelante"] = {
396823,
396828,
396829,
},
["Raio do Inverno"] = {
396825,
},
["[DNT] Quest Accept: Start Conversation"] = {
396831,
1227203,
},
["[DNT]Open Arcane Tome"] = {
396833,
},
["[DNT] Summon Cecilia"] = {
396839,
396840,
},
["[DNT] Despawn Tomul Clone"] = {
396845,
},
["[DNT] Chasing the Wind backup Convo Started"] = {
396847,
},
["Extração de Conhecimento"] = {
396849,
},
["[DNT] Inside Raven Hill Mansion"] = {
396851,
},
["[DNT] Fire Cloud Area Trigger Spell Visual"] = {
396852,
},
["Rasgo da Essência"] = {
396854,
422559,
},
["Azureblade Leash Trigger"] = {
396855,
},
["Gás Aquecido"] = {
396858,
},
["Agulha Sísmica"] = {
396859,
},
["Garras Fortalecidas pelo Sha"] = {
396860,
396862,
},
["10.0.5 - Stormwind/Orgrimmar - A/H - Trading Post - Monthly - JZB [DND]"] = {
396864,
},
["Chá de Florervilha Cerúlea"] = {
396867,
},
["Estouro da Bolha d'Água"] = {
396874,
},
["Clessington Raven Hill Force Reaction (DNT)"] = {
396875,
},
["Jorro de Vapor"] = {
396879,
},
["[DNT]Water Bubble Reduction"] = {
396880,
},
["Baluarte Vaporoso"] = {
396881,
396882,
},
["Destruição Sísmica"] = {
396884,
396888,
},
["Fogo Pequeno (Cosmético) (Médio)"] = {
396885,
},
["Suppress Transforms [DNT]"] = {
396886,
},
["Teleportar Cadáveres"] = {
396893,
},
["Flame Destabilization"] = {
396894,
},
["Armamentos da Escama Estilhaçantes"] = {
396896,
},
["Armamentos Frágeis"] = {
396897,
},
["Cancel Blocker Aura [DNT]"] = {
396900,
1308845,
},
["Tratador dos Talentos de Guarnição de Desbloqueio de Conta"] = {
396901,
},
["Soup Scene [DNT]"] = {
396902,
},
["Sopro de Fogo Jade"] = {
396907,
},
["As graças de Odyn"] = {
396908,
396909,
},
["Frost Infusion [DNT]"] = {
396913,
},
["Earth Infusion [DNT]"] = {
396914,
},
["Air Infusion [DNT]"] = {
396915,
},
["Water Infusion [DNT]"] = {
396916,
},
["Fracturing Charge"] = {
396922,
},
["Suprimentos de Caça Abandonados"] = {
396923,
},
["Ventos Auspiciosos"] = {
396927,
},
["Convocar Bakar!"] = {
396928,
},
["[DNT] Ping Cecilia - Raven Hill"] = {
396933,
},
["[DNT] Bakar Companion"] = {
396935,
},
["War Mode: Get Bloody Token [DNT]"] = {
396945,
},
["Bloody Token [DNT]"] = {
396948,
},
["Dando Ignição"] = {
396954,
},
["Banqueteando-se"] = {
396959,
},
["Enormous Explorer's Hat [DNT]"] = {
396961,
},
["Frasco"] = {
396962,
431970,
},
["[DNT] In Bounds"] = {
396967,
400398,
},
["Impacto Impediente"] = {
396969,
396971,
396974,
},
["[DNT] In Bounds Heartbeat"] = {
396970,
396973,
},
["Refeição Compartilhada"] = {
396972,
},
["Battle Ready"] = {
396976,
},
["Summon invis bunny [DNT]"] = {
396978,
},
["Mestre da Caixa-de-céu do Evento"] = {
396980,
},
["[DNT] Storm Cloud"] = {
396982,
},
["[DNT]10.0 Dungeon - Centaur - Story - Drop PC Combat"] = {
396985,
},
["Cave Whelp Conversation  Suppression [DNT]"] = {
396988,
},
["Wave Boss Spawn Ping for Event Start Backup [DNT]"] = {
396992,
397000,
},
["DNT - Valdrakken Accord - Rank 26 Unlock Quest"] = {
396996,
},
["Kill Credit: Lithragosa [DNT]"] = {
396998,
},
["Kill Credit: Celormu [DNT]"] = {
396999,
},
["Estilha Companheira"] = {
397001,
397002,
},
["Lançar Rede!"] = {
397003,
397024,
},
["Despawn Summon [DNT]"] = {
397006,
},
["Robalo Salteante"] = {
397012,
},
["[DNT] Disable InGameNav Test"] = {
397015,
},
["White Out [DNT]"] = {
397016,
},
["[DNT] Cutting Winds Trigger Visual"] = {
397018,
},
["Nevascal Instável"] = {
397019,
397021,
},
["Empowering Updraft Visual [DNT]"] = {
397020,
},
["Ping Generic (DNT)"] = {
397025,
},
["[DNT] Throw Net!"] = {
397026,
},
["Pressão do Vento"] = {
397027,
},
["Evocar Hiena"] = {
397030,
397031,
465385,
},
["Atirar Comida de Hiena"] = {
397032,
397033,
397042,
},
["DNT - Iskaara Tuskarr - Rank 26 Unlock Quest"] = {
397034,
},
["Alinhamento de Matéria"] = {
397035,
397036,
},
["Rasgo Corpóreo"] = {
397040,
397041,
},
["[DNT] Summon Vanessa"] = {
397044,
397046,
},
["[DND] Alliance Firework"] = {
397047,
},
["[DND] The Storms Fury"] = {
397049,
},
["Controlador de Comerciante de Pedido de Criação"] = {
397053,
},
["[DNT] Freed the Tuskarr"] = {
397054,
},
["Chá de Rooibos Rubi"] = {
397055,
},
["Chá de Cevada Ambarina"] = {
397056,
},
["Spawn Ping Backup [DNT]"] = {
397057,
},
["Spell Ping Backup [DNT]"] = {
397058,
},
["Chá Verde Folhoso"] = {
397060,
},
["Café Preto"] = {
397061,
},
["DNT - Iskaara Tuskarr - Rank 05 Unlock Quest"] = {
397063,
},
["Lança de Osso de Baleia"] = {
397065,
397066,
},
["Chá Ancestral"] = {
397069,
},
["Apito do Caçador"] = {
397071,
},
["Complete (DNT)"] = {
397079,
397080,
397081,
397082,
397083,
397084,
397397,
446127,
},
["Chifre Empalador"] = {
397092,
397094,
458409,
},
["Amarras de Algas"] = {
397093,
397095,
},
["Teleporte para a Junção Cobáltica"] = {
397097,
},
["Teleporte para a Biblioteca de Cobalto"] = {
397098,
},
["Aguardando Jovem Belvo"] = {
397101,
},
["Égide do Defensor"] = {
397103,
},
["RP Scene Sundered Flame Intro"] = {
397106,
},
["Cena de RP de Saque à Câmara"] = {
397107,
},
["Barreira das Marés"] = {
397108,
},
["Devastação Primeva"] = {
397112,
},
["[DNT] Teach Taxi Nodes"] = {
397116,
},
["Trago de Tarasek"] = {
397120,
},
["Mistura da Revoada Guinchante"] = {
397121,
},
["Fruta Deliciosa"] = {
397122,
},
["Primal Blizzard [DNT]"] = {
397124,
397127,
},
["[DNT] Boulder Vehicle Area Trigger Visual"] = {
397126,
},
["Gravipedração"] = {
397128,
},
["[DNT] Boulder Roll"] = {
397136,
},
["Detonação do Pedregulho"] = {
397142,
},
["Azureblade Player Check [DNT]"] = {
397148,
397152,
},
["[DNT] Despawn Boulder"] = {
397149,
},
["[DNT] T2 Power Two"] = {
397150,
},
["[DNT] Boulder Distance Check"] = {
397153,
},
["Cosmetic Ice Chunks [DNT]"] = {
397154,
},
["[DNT]Boulder Spawn"] = {
397158,
},
["[DNT] Boulder Vehicle Aura Area Trigger (OJF)"] = {
397159,
},
["[DNT] Boulder Explosion Aura Area Trigger"] = {
397160,
},
["[DNT] Dirt Cloud Spell Visual"] = {
397162,
},
["[DNT] T3 Power Two"] = {
397164,
},
["Teach Taxi Node"] = {
397165,
397166,
397167,
397168,
397169,
397170,
397171,
397172,
},
["Spawn Viz [DNT]"] = {
397173,
397211,
398470,
406241,
406242,
411416,
411603,
411609,
},
["[DND] Horde Firework"] = {
397176,
},
["Estouro de Estalagmite"] = {
397177,
},
["Flag Weekly Tracking Quest [DNT]"] = {
397184,
},
["Water 2.0 Test 000"] = {
397196,
},
["[DNT] Static Discharge"] = {
397197,
},
["Vulnerabilidade Sônica"] = {
397210,
},
["Clear Sonic Vulnerability (DNT)"] = {
397212,
},
["[DNT] Storm Bolt"] = {
397218,
},
["Potencialização da Terra"] = {
397221,
},
["Spawn Area Trigger [DNT]"] = {
397263,
},
["[DNT] Major Storm Weather"] = {
397282,
},
["[DNT] T3 Power One"] = {
397283,
},
["[DNT] T3 Power Three"] = {
397284,
},
["[DNT] T2 Power One"] = {
397285,
},
["[DNT] T2 Power Three"] = {
397286,
},
["[DNT] T1 Power One"] = {
397287,
},
["[DNT] T1 Power Two"] = {
397288,
},
["[DNT] T1 Power Three"] = {
397289,
},
["Resmungo"] = {
397330,
397332,
397333,
397339,
397340,
397467,
},
["[DNT] Life Infusion"] = {
397355,
},
["[DNT] Nature Infusion"] = {
397357,
},
["Start Race: Short Duration [DNT]"] = {
397360,
},
["Upward Draft"] = {
397362,
397365,
},
["Indumentária: Ornamentos Rosados do Andarilho"] = {
397368,
},
["Indumentária: Panos Rosados do Vagante"] = {
397371,
},
["Draft"] = {
397372,
397373,
},
["[DNT] Clear Empower Cooldown"] = {
397374,
},
["Alvo de Frente para Mim"] = {
397375,
},
["Mortalha Destroçadora"] = {
397382,
},
["Mortalha Destroçada"] = {
397384,
},
["O Mergulho do Andarilho"] = {
397388,
},
["[DNT] Penalty Countdown"] = {
397389,
},
["Trovão Mortal"] = {
397394,
},
["Tenebrita do Sana-caos"] = {
397399,
},
["Dedão de Gorjóssea"] = {
397400,
},
["Barbilhão Maravilha"] = {
397406,
},
["Spawn FX [DNT]"] = {
397408,
},
["Dead FX [DNT]"] = {
397409,
},
["Indumentária: Ornamentos Fulgurantes do Errante"] = {
397413,
},
["Indumentária: Panos Fulgurantes do Vagante"] = {
397414,
},
["[DND] Mount Spawn Check"] = {
397415,
},
["Exit Vehicle [DNT]"] = {
397416,
},
["Khadgar Arrival [DNT]"] = {
397417,
},
["Fall Down [DNT]"] = {
397418,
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
["[DND] Mount Despawn Check"] = {
397426,
},
["Essência da Chama"] = {
397428,
},
["[DNT] Despawn Gust"] = {
397436,
},
["Post Climbing [DNT]"] = {
397437,
},
["[DNT] Kill Credit: In Primalist Future"] = {
397438,
},
["Manifestação do Ar"] = {
397445,
},
["Manifestação da Água"] = {
397446,
},
["Manifestação da Terra"] = {
397447,
},
["Manifestação do Fogo"] = {
397448,
1231013,
},
["[DNT] Eagle Healing Spell"] = {
397449,
397460,
397461,
397469,
},
["[DNT] Clessington Cast Nova"] = {
397452,
},
["Defias Westfall Force Reaction (DNT)"] = {
397453,
},
["Influência da Chama Dracônica"] = {
397454,
398311,
},
["Borrifo Ácido"] = {
397455,
},
["DEPRECATED"] = {
397456,
},
["(DNT) - Generic - Water Walk - No Visual"] = {
397459,
},
["Rugido Fulgurante"] = {
397468,
458675,
},
["[DNT] Summon Fire Lt"] = {
397472,
},
["[DNT] Summon Frost Lt"] = {
397473,
},
["[DNT] Storm Clickable Small"] = {
397484,
},
["[DNT] Wind Buff Aura"] = {
397485,
},
["Entrar no Bastilha Lobo do Gelo"] = {
397489,
},
["Cancelar Escuridão da Ilha do Crânio de Dragão"] = {
397490,
},
["Cogitação Incandescente"] = {
397507,
},
["Taxi"] = {
397508,
},
["Devastação Incandescente"] = {
397509,
406868,
408588,
},
["[DNT] Kagni Energy Controller"] = {
397512,
412097,
},
["[DNT] Ride Ignara"] = {
397513,
412201,
412734,
412736,
},
["Imolação Desesperada"] = {
397514,
405473,
409359,
},
["Rompimento Devastador"] = {
397515,
397534,
408109,
408967,
},
["Gelador Odioso"] = {
397518,
397519,
397520,
397531,
},
["Serenidade Rancorosa"] = {
397525,
400314,
},
["Channel: Fire Missiles 2. [DNT]"] = {
397529,
},
["Channel: Fire Missiles [DNT]"] = {
397530,
},
["Equipamento Básico"] = {
397536,
},
["Escombros da Caverna"] = {
397537,
400450,
406452,
406522,
407927,
408107,
},
["Égide dos Elementos"] = {
397538,
397539,
397540,
397541,
},
["Channel: Frost Missiles 2. [DNT]"] = {
397543,
},
["Channel: Frost Missiles [DNT]"] = {
397544,
},
["Gosma Ancestral"] = {
397547,
397548,
397552,
},
["Disabled [T1] [DNT]"] = {
397549,
},
["Disabled [T2] [DNT]"] = {
397550,
},
["Disabled [T3] [DNT]"] = {
397551,
},
["[DNT]Liang Test Spell 2"] = {
397555,
},
["[DNT]Cancel Aura Spell for Basilton"] = {
397561,
},
["[DNT]Kill Order"] = {
397572,
},
["Evocar Soldado"] = {
397584,
397585,
},
["Evocar Ladinos"] = {
397586,
397587,
},
["Channel: Frost Orb [DNT]"] = {
397588,
},
["Channel: Flame Thrower [DNT]"] = {
397590,
},
["Channel: Multiple Elements - Fire + Frost Orbs [DNT]"] = {
397594,
},
["Combat Phase [DNT]"] = {
397595,
414527,
463854,
466851,
},
["[DNT] Vexamus Voiceline Aura"] = {
397597,
},
["[DNT] Vancleef's Elixir of Speed"] = {
397606,
},
["Elixir da Velocidade de VanCleef"] = {
397607,
},
["[DNT] Good Students' Reward Chest"] = {
397615,
},
["Ossada Inquieta"] = {
397616,
397617,
},
["Intensidade Lendária"] = {
397618,
},
["[DNT] Player Pet Battle Storm Aura"] = {
397699,
},
["[DNT] Scene 08B - Conversation"] = {
397703,
},
["[DNT] Storm Fodder Beaten"] = {
397706,
},
["[DNT] Treant Freeze"] = {
397707,
},
["Transocular Celestial"] = {
397719,
398838,
398854,
},
["[DNT]Summon Servant"] = {
397724,
},
["Cancelamento da Guardiã Brasathal"] = {
397731,
398706,
},
["Palavras de um Aliado Digno"] = {
397734,
},
["[PH] Leave Tirisfal"] = {
397737,
412542,
},
["[PH] Finish Tirisfal"] = {
397738,
},
["[DNT] Give Kill Credit - TEMP"] = {
397742,
},
["Intensidade Épica"] = {
397748,
},
["Intensidade Dispersa"] = {
397749,
},
["Incense [DNT]"] = {
397751,
},
["[DNT] Hide Pet Boss"] = {
397756,
},
["[DNT] Storm Recharging Aura"] = {
397757,
},
["[DNT] Wratheye RP Missiles"] = {
397758,
397759,
397763,
},
["[DNT] Kill Credit to Party"] = {
397760,
},
["Embarque"] = {
397762,
},
["Manipulador com Energia da Tempestade"] = {
397767,
},
["Pedregulho Reverberante"] = {
397772,
397773,
397774,
},
["Fixate On Laser (DNT)"] = {
397776,
},
["[DNT]Quick Shot"] = {
397778,
397847,
},
["Fonte de Ondas"] = {
397784,
397787,
},
["Gêiser Corrompido"] = {
397788,
397789,
397790,
397791,
397792,
397793,
397800,
},
["[DNT] Tainted Waters"] = {
397794,
},
["Bruma Maculada"] = {
397795,
},
["Vórtice Corrompido"] = {
397796,
397797,
397798,
397799,
},
["Criar Equipamento de Batalha Nokhid"] = {
397802,
397803,
},
["Cancel [DNT]"] = {
397805,
},
["Pancada da Avalanche"] = {
397806,
397809,
397811,
397813,
397814,
397869,
398256,
398257,
398258,
398260,
398261,
398265,
398682,
398683,
398684,
398685,
398686,
398687,
398688,
398689,
},
["Comando: Agressão"] = {
397807,
401347,
401349,
401352,
},
["[DNT] Dragonwhelp Wear Glasses 2"] = {
397808,
},
["Event Pre Start [DNT]"] = {
397816,
},
["[DNT] Hit Flash"] = {
397817,
},
["Contribute: Thumper Part (1) [DNT]"] = {
397818,
},
["Contribute: Dragon Isles Supplies (20) [DNT]"] = {
397819,
},
["Open Window: Explorer- Seismic Survey Site [DNT]"] = {
397820,
},
["Entrar no Depósito"] = {
397822,
},
["Sair da Câmara"] = {
397823,
400692,
},
["Boias Gigantes"] = {
397827,
},
["Passar por Cima"] = {
397828,
397829,
397835,
397836,
397837,
397839,
397840,
397841,
397845,
406532,
431710,
431712,
431797,
461552,
461554,
461564,
461565,
461566,
461567,
461624,
461626,
461627,
},
["[DNT] Cosmetic Building Effects"] = {
397831,
},
["Súplica a Ursoc"] = {
397832,
},
["[DNT] Coalescing Storm"] = {
397833,
},
["Rustpine Cone Visibility Aura [DNT]"] = {
397834,
},
["[DNT] Raging Burst"] = {
397838,
},
["[DNT] Crosswinds"] = {
397842,
397852,
},
["[DNT] Jin'yu 2.0 Player Tester"] = {
397849,
397850,
},
["Cap. 1 de Vasta Lazúli Concluído"] = {
397851,
1291047,
},
["Essência Forjada em Aço Impressionante"] = {
397853,
},
["[DNT] Aerial Buffet"] = {
397854,
},
["Essência Forjada em Aço Notável"] = {
397855,
},
["Essência de Vero-aço Impressionante"] = {
397856,
},
["Essência de Vero-aço Notável"] = {
397857,
},
["Raspagraxa Travarroda Impressionante"] = {
397858,
},
["Raspagraxa Travarroda Notável"] = {
397859,
},
["Gatilho de Ferro Verdadeiro Impressionante"] = {
397860,
},
["Gatilho de Ferro Verdadeiro Notável"] = {
397861,
},
["Receita: Essência Polida Impressionante"] = {
397862,
},
["Essência Polida Notável"] = {
397863,
},
["Receita: Essência de Tramandinga Impressionante"] = {
397864,
},
["Essência de Tramandinga Notável"] = {
397865,
},
["Cristal de Arma Instável"] = {
397866,
},
["Cristal de Arma Notável"] = {
397867,
},
["[DNT] Zephyr Slam"] = {
397868,
},
["Event Start Conversation [DNT]"] = {
397873,
},
["Cascata Glacial"] = {
397874,
397893,
397896,
397900,
397901,
398211,
398212,
398216,
},
["Mote Conversation [DNT]"] = {
397877,
},
["Reverberação Maculada"] = {
397878,
},
["[DNT] Storm Boss Cosmetic Channel - Pet - Earth"] = {
397879,
},
["Dilúvio Assomante"] = {
397880,
397881,
},
["Visual da Chave"] = {
397884,
},
["Chute do Sol Poente"] = {
397904,
},
["Clear Disabled (DNT)"] = {
397906,
},
["3 portals convo blocker [DNT]"] = {
397909,
},
["Bruma Profanante"] = {
397914,
},
["Portal Reactivated convo blocker [DNT]"] = {
397915,
},
["Boss convo blocker [DNT]"] = {
397920,
},
["Tecnoleitores"] = {
398013,
414539,
417726,
},
["Óculos Baduláquicos Curiosos"] = {
398014,
417727,
},
["Análise"] = {
398015,
438802,
},
["VFX - questgiver npc summons portal [DNT]"] = {
398028,
},
["Rustpine Cone Area Trigger Aura [DNT]"] = {
398029,
},
["Rustpine Cone Kill Credit Giver [DNT]"] = {
398030,
},
["Na Corrida"] = {
398031,
400188,
400197,
403199,
405111,
405223,
},
["Just In Time [DNT]"] = {
398035,
},
["Furbolg wearing Flowers [DNT]"] = {
398043,
},
["Furbolg wearing Glasses [DNT]"] = {
398046,
},
["[PH] Maintain Summons Vehicle Tyr"] = {
398047,
},
["[DNT] - Summon Vehicle Tyr"] = {
398050,
},
["Furbolg wearing Hat [DNT]"] = {
398051,
398053,
},
["Feixe Invasor"] = {
398055,
},
["Talk to player [DNT]"] = {
398056,
},
["Talk to Player [DNT]"] = {
398057,
},
["[PH] Enter Vehicle Tyr - Empty"] = {
398058,
},
["[DNT] Frostwolf Fight Engaged"] = {
398059,
},
["[PH] Exit Vehicle Tyr - Empty"] = {
398060,
},
["[PH] Forced Exit Vehicle Tyr - Empty"] = {
398062,
},
["Aperfeiçoamento da Tempestade e das Chamas"] = {
398065,
},
["Aperfeiçoamento da Terra e do Gelo"] = {
398076,
},
["Poder dos Elementos"] = {
398078,
},
["[DNT] Remove Frostwolf Buffs"] = {
398080,
},
["Fonte de Calor Apagada"] = {
398083,
},
["Rolling Out Speed Tier 1 (DNT)"] = {
398087,
},
["Rolling Out Speed Tier 2 (DNT)"] = {
398088,
},
["Rolling Out Speed Tier 3 (DNT)"] = {
398089,
398122,
},
["Fonte de Calor - Ativada"] = {
398090,
},
["Ativar Notificação"] = {
398091,
},
["Informações"] = {
398108,
},
["[DNT] Test Object"] = {
398114,
},
["Acabar Feitiço"] = {
398119,
},
["Call Aethas [DNT]"] = {
398124,
},
["Trading Post Customer 2 [DNT]"] = {
398125,
},
["Trading Post Customer 3 [DNT]"] = {
398126,
},
["Trading Post Customer 4 [DNT]"] = {
398127,
},
["Trading Post Customer 5 [DNT]"] = {
398128,
},
["Trading Post Customer 1 [DNT]"] = {
398129,
},
["Call Gob Squad [DNT]"] = {
398136,
},
["Call Mankrik [DNT]"] = {
398137,
},
["Call Skeletal Trolls [DNT]"] = {
398138,
},
["Call Gamon [DNT]"] = {
398139,
},
["Armação de Medalhão em Camadas - Aprimoramento"] = {
398143,
398144,
411615,
411616,
411617,
412206,
412208,
412280,
412281,
427273,
427274,
427275,
427277,
427278,
427279,
427280,
453986,
453987,
453993,
453994,
453995,
},
["Foco Sinistro"] = {
398151,
1260008,
1260013,
},
["Grito de Angústia"] = {
398152,
398153,
398154,
},
["Forma de Pelurso Couro da Neve"] = {
398155,
398157,
398158,
398168,
},
["[DNT] Drakefire Torrent"] = {
398156,
},
["Rastro Arcano"] = {
398161,
398171,
398172,
398174,
398177,
1303858,
},
["Instruir Dionaessa"] = {
398167,
},
["Pairinho"] = {
398170,
},
["[DNT]The Raging Tempest Player Check"] = {
398175,
398176,
},
["Súplica a Ursol"] = {
398178,
},
["Call Pascal [DNT]"] = {
398179,
},
["Call Max [DNT]"] = {
398180,
},
["Call Sully [DNT]"] = {
398181,
},
["Call Cleardawn [DNT]"] = {
398182,
},
["Call Flynn [DNT]"] = {
398183,
},
["Tacha"] = {
398184,
398185,
},
["Estilhaçamento de Barreira"] = {
398186,
},
["Barreira Congelada"] = {
398187,
},
["Grânulo Primevo Estilhaçante"] = {
398188,
},
["[DNT]Cleansing Flames Mead Hall"] = {
398190,
398191,
398192,
},
["A Voz do Mestre"] = {
398193,
},
["Dumont"] = {
398194,
398195,
},
["[DNT] Move sand"] = {
398201,
},
["Teleport arrive visual [DNT]"] = {
398202,
},
["Invisibility aura - cosmetic [DNT]"] = {
398203,
407029,
410893,
448307,
450165,
1256760,
},
["[DNT] Void Hover"] = {
398207,
},
["[DNT] Whelp - Black"] = {
398210,
},
["[DNT] Whelp Energy Power Bar"] = {
398214,
},
["Summon Convo NPC [DNT]"] = {
398215,
398272,
398405,
448295,
470832,
470837,
1282603,
},
["Convocar Mantícoras"] = {
398217,
},
["[DNT] Whelp Energy Cache"] = {
398218,
},
["[DNT] Whelp Energy Charging"] = {
398219,
},
["[DNT] Fire One Ability One"] = {
398220,
},
["[DNT] Whelp Energy Ground Recharge"] = {
398221,
},
["[DNT] Whelp Daycare - Whelp Racing - Black - Launch (OJF)"] = {
398222,
},
["[DNT] Hellfire Barrage"] = {
398223,
},
["[DNT] Hide Crafting Equipment"] = {
398224,
398242,
},
["Teleport out visual [DNT]"] = {
398226,
},
["[DNT] Discovered"] = {
398227,
398229,
398550,
},
["Colocar Brinquedo 01 C2"] = {
398231,
},
["Colocar Brinquedo 01 C3"] = {
398232,
},
["[DNT] Hide Gathering Equipment"] = {
398237,
398243,
},
["[DNT] Hide Fishing Equipment"] = {
398239,
398244,
},
["[DNT] Summon Kids' Wind Rider"] = {
398240,
},
["Colocar Brinquedo 03 C1"] = {
398245,
},
["Colocar Brinquedo 02 C1"] = {
398246,
},
["[DNT] Fae Sign R Discovered"] = {
398247,
},
["Colocar Brinquedo 02 C2"] = {
398248,
},
["Colocar Brinquedo 02 C3"] = {
398249,
},
["Defensor dos Couro da Neve"] = {
398250,
398252,
},
["Esmagamento Furioso do Defensor Couro da Neve"] = {
398254,
},
["Criando"] = {
398268,
},
["[DNT] Remove Inert"] = {
398269,
},
["De Frente para Brinquedo mais Próximo"] = {
398270,
},
["Golpe do Defensor Couro da Neve"] = {
398271,
},
["Primazia do Inverno"] = {
398276,
398317,
398319,
398321,
398546,
398547,
398691,
398692,
398693,
398694,
398695,
399225,
399793,
400744,
},
["[DNT] Travard Channel Silver Scale"] = {
398277,
},
["[DNT] Koranos Channel Silver Scale"] = {
398278,
},
["[DNT] Cancel Wind Rider Aura"] = {
398279,
},
["Passos Ventaneiros"] = {
398280,
398283,
},
["Furbolg Option 1 [DNT]"] = {
398286,
398904,
},
["Furbolg Option 2 [DNT]"] = {
398287,
398907,
},
["Furbolg Option 3 [DNT]"] = {
398288,
398908,
},
["Furbolg Option 4 [DNT]"] = {
398289,
398910,
},
["[DNT] Ping Yzinia"] = {
398291,
},
["Totem Couro da Neve"] = {
398292,
398322,
},
["Bênção dos Couro da Neve"] = {
398293,
410507,
},
["Evocar Sha"] = {
398296,
398298,
},
["[DNT] Summon Sha"] = {
398297,
},
["[DNT] Sha of Doubt Teleport"] = {
398304,
},
["Furbolg Max Rep RP Event [DNT]"] = {
398305,
},
["[DNT] Drakefire Influence"] = {
398307,
},
["Senhor do Vento Furioso"] = {
398310,
398312,
398313,
},
["Furbolg Language 1st Pass Info Dump [DNT]"] = {
398314,
398315,
398316,
},
["[DNT] Kill Credit + Create Item"] = {
398318,
},
["Fúria dos Couro da Neve"] = {
398320,
},
["Dever do Guardião"] = {
398324,
398666,
398668,
398672,
398673,
399785,
400741,
},
["Mísseis da Tempestade de Vento"] = {
398325,
},
["Armar Tenda do Mercado"] = {
398327,
398328,
398329,
},
["[DNT] To Tomb of Tyr"] = {
398330,
},
["Armar Tenda da Expedição Escama de Dragão"] = {
398332,
398333,
398334,
},
["Explosão da Tempestade de Vento"] = {
398336,
},
["[DNT] Clessington Kill Credit"] = {
398340,
},
["Arremessar Moedas de Ouro"] = {
398341,
},
["Subornado!"] = {
398343,
},
["Focusing Aura [DNT]"] = {
398348,
},
["Tornado Flamejante"] = {
398366,
},
["Mordida Petrificante"] = {
398370,
398373,
},
["Gigaimpacto"] = {
398380,
469290,
469326,
469327,
471341,
471619,
1217953,
1218433,
},
["[DNT] Drakefire Control"] = {
398381,
},
["Batida do Totem de Recomposição"] = {
398393,
},
["Atualizando"] = {
398395,
398411,
398415,
398417,
398422,
398423,
398437,
},
["Garra Flamejante"] = {
398397,
},
["Garra Sulfúrea"] = {
398398,
398399,
},
["Evocação Furiosa"] = {
398400,
398401,
398412,
},
["Ride Wind of the Isles Kill Credit Giver [DNT]"] = {
398402,
},
["Perseguição Furiosa"] = {
398403,
},
["Supercorreção"] = {
398404,
},
["Força Furiosa"] = {
398406,
398410,
},
["+10 Esfolamento do Classic"] = {
398413,
},
["+10 Esfolamento de Cataclysm"] = {
398414,
},
["+10 Esfolamento de Draenor"] = {
398416,
},
["Lançar Poção"] = {
398419,
},
["+5 Mineração do Classic"] = {
398424,
},
["+4 Mineração de Pandária"] = {
398426,
},
["+10 Coleta de Nortúndria"] = {
398432,
},
["[DNT]Shatter Soul"] = {
398433,
398439,
398442,
},
["+10 Coleta de Draenor"] = {
398434,
},
["+5 Herborismo do Classic"] = {
398436,
},
["Sorbet de Aguardente"] = {
398438,
},
["Passada Arcana"] = {
398446,
431517,
},
["[DNT] Amulet RP Kill Credit"] = {
398454,
},
["Alex and Kal Arrive (DNT)"] = {
398455,
},
["Arroto de Magma"] = {
398461,
398462,
398463,
},
["Arroto de Cascalho"] = {
398464,
398465,
398467,
},
["[DNT] Clear Raszageth Auras on Players"] = {
398466,
},
["Vínculo Fraturado"] = {
398468,
398469,
},
["Departing (DNT)"] = {
398472,
},
["Ofensiva Galvânica"] = {
398473,
398474,
398477,
398483,
},
["Carregar Lanterna"] = {
398476,
408660,
},
["Arroto de Enxofre"] = {
398479,
398487,
},
["Conditional Emote - Ready [DNT]"] = {
398481,
1216615,
},
["Jogar Brinquedo 01 C1"] = {
398485,
},
["Presença Sobrepujante"] = {
398486,
398511,
398518,
},
["Jogar Brinquedo 01 C2"] = {
398489,
},
["Jogar Brinquedo 01 C3"] = {
398490,
},
["Jogar Brinquedo 02 C1"] = {
398491,
},
["Jogar Brinquedo 02 C2"] = {
398492,
},
["Jogar Brinquedo 02 C3"] = {
398493,
},
["Agulha de Magma"] = {
398494,
},
["Agulha Sulfurosa"] = {
398496,
},
["Agulha de Rocha"] = {
398497,
456851,
1246773,
},
["Presa de Lava"] = {
398500,
},
["Rusziona está Perto"] = {
398502,
},
["Presa Sulfúrica"] = {
398504,
398505,
},
["[DNT] Aura 1/2"] = {
398506,
},
["[DNT] Summon Rusziona"] = {
398510,
},
["[DNT] Summon Lasztak"] = {
398513,
398514,
},
["Teleportar para o Nexus"] = {
398516,
},
["Teleporte para o Arquivo Lazúli"] = {
398517,
399738,
399773,
407248,
407311,
410950,
},
["[DNT] Aura 2/3"] = {
398519,
},
["Pó Animado"] = {
398523,
},
["[DNT] Kill Credit: Bluebill Waddler"] = {
398524,
398525,
},
["[DNT] Aura 3/FIN"] = {
398529,
},
["Magma Borbulhante"] = {
398541,
398542,
398543,
401202,
401203,
401204,
411395,
417924,
417925,
417929,
},
["Aura de Esmagamento"] = {
398548,
},
["[DNT] Ping Birds G02"] = {
398549,
400547,
},
["Sent Event [DNT]"] = {
398551,
398663,
398664,
},
["[DNT] Ghost Visual"] = {
398552,
},
["Bênção do Desfiladeiro do Trovão"] = {
398555,
},
["[DNT] Conversation 1"] = {
398556,
},
["Cosmetic - Alpha State 1% (SMART)"] = {
398557,
},
["Malícia Condutora"] = {
398559,
},
["Dummy Aura [DNT]"] = {
398561,
406942,
422267,
433392,
1217889,
1232520,
1232663,
1236304,
1236305,
1307678,
},
["Remove Dummy Aura [DNT]"] = {
398562,
},
["Elemental Agressivo"] = {
398563,
398566,
398571,
398587,
},
["Dispositivo de Destruição Final com Defeito"] = {
398572,
},
["Lançar Dispositivo de Destruição"] = {
398573,
398577,
},
["[DNT] Convo Increment"] = {
398574,
},
["Transporte do Dispositivo de Destruição"] = {
398576,
},
["Trigger Ambush (DNT)"] = {
398580,
},
["Salva Penetrante"] = {
398581,
398582,
398583,
398584,
398586,
},
["Dia da Ruína"] = {
398585,
},
["Portal para Floresta do Canto Cristalino"] = {
398588,
},
["Ecolocalizador"] = {
398593,
},
["Carregando Tartaruga"] = {
398597,
},
["Abort Conversation [DNT]"] = {
398600,
399051,
400582,
403725,
406146,
422483,
422497,
423894,
424494,
438289,
452573,
454464,
467500,
468222,
469024,
469158,
474459,
1213651,
1213956,
1216900,
1219107,
1269178,
1269345,
1270107,
1300465,
1300472,
},
["[DNT] Sprout Trees"] = {
398601,
},
["[DNT] Trees Planted"] = {
398602,
},
["Complete Zone 01 Choice (DNT)"] = {
398605,
},
["Kill Credit for Zone Chosen (DNT)"] = {
398606,
398610,
399077,
400338,
403046,
},
["Escória de Chama Sombria"] = {
398611,
398612,
398613,
398614,
398797,
},
["[DNT] Spirit of Thunder Ridge Eye Visual"] = {
398615,
},
["[DNT] Raszageth Berserk Timer"] = {
398616,
},
["Quebrar Estase"] = {
398617,
398619,
398621,
398622,
399716,
399717,
},
["FX Testing - Enchant Visual - Sarah King [DNT]"] = {
398623,
},
["[DNT] Generic Wildlife Trigger"] = {
398624,
},
["[DNT] Generic Wildlife Area Trigger"] = {
398626,
},
["Espantado!"] = {
398627,
},
["Canalização Aérea"] = {
398628,
398748,
},
["Mod Phase Shift [DNT]"] = {
398633,
443801,
1302318,
},
["Truque Explosivo"] = {
398634,
1217869,
1217873,
1217929,
},
["[DnT] destroy amulet"] = {
398638,
},
["[DNT] Spawn Onyxia Visual"] = {
398641,
},
["Obter Novo Brinquedo"] = {
398642,
},
["Criar Livro"] = {
398645,
},
["Coleta do Sinete"] = {
398661,
},
["[DND] Frozen Imbued Vision"] = {
398675,
},
["Estoque Ensanguentado"] = {
398677,
},
["Rescue Research [DNT]"] = {
398680,
},
["Garras do Inverno"] = {
398681,
},
["Lufada Congelada"] = {
398690,
},
["[DNT] Ball Lightning"] = {
398701,
},
["[DNT] Encounter - Despawn unit if the summoner leaves combat (alive)"] = {
398702,
},
["\"Pesca\""] = {
398703,
},
["Armas Sedentes de Batalha"] = {
398704,
},
["Arma Faminta de Batalha"] = {
398705,
},
["Dispositivo Árquico"] = {
398714,
398774,
},
["Balista Ancestral"] = {
398717,
398718,
},
["Cerveja Restaurativa"] = {
398719,
398720,
},
["[DNT] Client Scene: Ambush SAM"] = {
398723,
},
["[DNT] Placeholder Broadcast: Finale"] = {
398724,
},
["[DNT] Give Kill Credit - Air"] = {
398725,
},
["[DNT] Give Kill Credit - Earth"] = {
398726,
},
["[DNT] Give Kill Credit - Fire"] = {
398727,
},
["[DNT] Give Kill Credit - Water"] = {
398728,
},
["[DNT] Summon Near Spike L"] = {
398731,
},
["[DNT] Summon Near Spike R"] = {
398732,
},
["[DNT] Summon Far Spike L"] = {
398743,
},
["[DNT] Summon Far Spike R"] = {
398744,
},
["onInteract Toy 01 T1"] = {
398745,
},
["Honra da Guarda Leonina"] = {
398746,
398747,
},
["[DNT] Spotlight"] = {
398752,
1297888,
1297889,
1297890,
1318364,
1318365,
1318366,
1318445,
1318446,
1318447,
1318566,
1318567,
1318568,
1318579,
1318580,
1318581,
1323051,
1326881,
1326882,
1326883,
},
["Corrente Farpada E"] = {
398758,
},
["onInteract Toy 01 T2"] = {
398761,
},
["onInteract Toy 01 T3"] = {
398762,
},
["+15 Pesca nas Ilhas do Dragão"] = {
398763,
},
["onInteract Toy 02 T1"] = {
398764,
},
["onInteract Toy 02 T2"] = {
398765,
},
["Corrente Farpada D"] = {
398766,
},
["onInteract Toy 02 T3"] = {
398767,
},
["Fazer Fogueira"] = {
398770,
},
["Ping Survey Target"] = {
398775,
},
["Push Actionset [DNT]"] = {
398778,
},
["Dragonspawn Glasses [DNT]"] = {
398781,
},
["Cancel All Drakefire Influence (DNT)"] = {
398783,
},
["Campeão dos Orcs"] = {
398785,
},
["[DNT] Inside Northshire Abbey"] = {
398802,
},
["Barreira Implacável"] = {
398815,
398816,
},
["Paisana Pitoresca"] = {
398819,
},
["Boss Is Active [DNT]"] = {
398820,
},
["Boss Is Inactive [DNT]"] = {
398821,
},
["Ping Survey Target Test"] = {
398823,
},
["[DNT] Karranisha Kill Credit"] = {
398824,
},
["[DNT] Raszageth Safe Fall"] = {
398825,
},
["Arremessar Pato"] = {
398827,
},
["[DNT] Beast Tracks Visual"] = {
398828,
},
["[DNT] Storm Boss Cosmetic Channel - Pet - Water"] = {
398831,
},
["[DNT] Storm Boss Cosmetic Channel - Pet - Air"] = {
398832,
},
["[DNT] Duck Toss"] = {
398833,
},
["Toys All Over [DNT]"] = {
398835,
},
["[DNT] Storm Boss Cosmetic Channel - Pet - Fire"] = {
398836,
},
["[DNT] Terrified Peon Kill Credit"] = {
398837,
},
["[DNT] Forbidden Reach Level Up Finished - Wrapper"] = {
398839,
},
["Criar Deleite de Pato Assado"] = {
398840,
398841,
},
["Glakis Spawn Viz [DNT]"] = {
398843,
},
["[DNT] Injured Youth Kill Credit"] = {
398844,
},
["[DNT] Ping Rusziona"] = {
398846,
398847,
},
["Surpresa Triste"] = {
398848,
},
["[DNT] Bag of Cactus Apples Visual"] = {
398850,
},
["Comida..."] = {
398851,
},
["[DNT] Beast Tracks Kill Credit"] = {
398853,
},
["[DNT] Send Event <Points> On Removed"] = {
398855,
},
["Axe Acquired [DNT]"] = {
398859,
},
["Seismodor Spawn Viz [DNT]"] = {
398861,
},
["[Debug de Raszageth] Desenergiza Prisões Titânicas em 1%"] = {
398863,
},
["Evocar: Protodraco"] = {
398864,
398865,
399002,
399003,
399011,
399012,
399026,
399027,
},
["Zalethgos está Perto"] = {
398866,
},
["[DNT] Summon Zalethgos"] = {
398867,
},
["Nimbulatus Spawn Viz [DNT]"] = {
398869,
},
["Afluxo"] = {
398871,
},
["[DNT] Push Loot - Water Storm Essence"] = {
398877,
},
["[DNT] Push Loot - Fire Storm Essence"] = {
398878,
},
["[DNT] Push Loot - Air Storm Essence"] = {
398879,
},
["[DNT] Push Loot - Earth Storm Essence"] = {
398880,
},
["Necklace Acquired [DNT]"] = {
398881,
438568,
},
["Cancelar Evocação: Protodraco"] = {
398885,
},
["Dignified Masquerade [DNT]"] = {
398886,
398905,
398913,
},
["[DNT] Start Conditioned Event - Wave 1"] = {
398888,
},
["Headdress Acquired [DNT]"] = {
398889,
},
["[DNT] Start Conditioned Event - Wave 2"] = {
398890,
},
["[DNT] Start Conditioned Event - Wave 3"] = {
398893,
},
["Portal para o Recôndito Proibido"] = {
398894,
1258181,
},
["[DNT] Dragonwhelp Wear Sunglasses"] = {
398896,
},
["[DNT] Dragonwhelp Wear Glasses 3"] = {
398898,
},
["[DNT] Dragonwhelp Wear Glasses 4"] = {
398899,
},
["Estocada Extra"] = {
398900,
398959,
},
["[DNT] Kill Credit: Try on Glasses"] = {
398903,
},
["Ganho de Primeira Moeda"] = {
398906,
},
["Usando Óculos Escuros de Vidrilho"] = {
398909,
},
["Estoura-magma"] = {
398912,
398915,
410555,
},
["Tinta de Sangue"] = {
398917,
},
["[DNT] Blood Pool Visual"] = {
398918,
},
["Usando Óculos Azul-escuros"] = {
398927,
},
["Usando Óculos Ofuscantes"] = {
398928,
},
["[DNT] Timing Aura"] = {
398929,
398935,
},
["Jaula Etérea"] = {
398930,
},
["Criação Arcana"] = {
398931,
},
["Dados de Negraluna"] = {
398932,
},
["Hover Disk (DNT)"] = {
398937,
},
["Channel: Arcane to Target [DNT]"] = {
398942,
399016,
399718,
},
["A Fúria de Fyrakk"] = {
398943,
},
["Fluido Corruptor Aberrante"] = {
398948,
},
["Fluido Resfriador Aberrante"] = {
398949,
},
["Fluido Derretedor Aberrante"] = {
398950,
},
["Fluido de Mistura Aberrante"] = {
398951,
},
["Fluido de Ventilação Aberrante"] = {
398952,
},
["[DNT] Switch Seats"] = {
398956,
398957,
},
["[DNT] Condition Check"] = {
398960,
417299,
430223,
},
["[DNT] Wallclimb"] = {
398964,
406218,
406261,
},
["[DNT] Summon Zhusadormu"] = {
398966,
},
["Zhusadormu está Perto"] = {
398967,
},
["[DNT] Vault"] = {
398968,
409234,
},
["Vínculos Arcanos"] = {
398970,
1255224,
},
["[DNT] Summon Lt. 1"] = {
398971,
},
["[DNT] Summon Lt. 2"] = {
398973,
},
["[DNT] Summon Lt. 3"] = {
398974,
},
["Arcane Erupt Delay (DNT)"] = {
398979,
},
["Barrier (DNT)"] = {
398982,
},
["Initiate Spec Traits On Spec Swap [DNT]"] = {
398986,
},
["[DNT] Summon Posidriss"] = {
398992,
},
["Posidriss está Perto"] = {
398993,
},
["[DNT] Summon Belastrasza"] = {
398994,
},
["Belastrasza está Perto"] = {
398995,
},
["[DNT] Cancel Chomp"] = {
398996,
},
["Cosmetic Aura: Book Creature [DNT]"] = {
398999,
},
["[DNT] Ducky"] = {
399005,
},
["[DNT] Cushion"] = {
399006,
407325,
},
["Teleportar para o Ossuário Velado"] = {
399008,
},
["Atualizar Auras de Fase e Área"] = {
399009,
},
["Atualizar Fase - Atrasar 10 s"] = {
399010,
},
["Ritual das Nagas"] = {
399018,
},
["Rede Extra - Boca do Rio"] = {
399019,
},
["Rede Extra - De Presatroz"] = {
399020,
},
["Rede Extra - Baluarte de Tyr"] = {
399021,
},
["Rede Extra - Ascensão Ardente"] = {
399022,
},
["[DNT] Gathered Propoganda Kill Credit"] = {
399023,
},
["[DNT] Alex Maldra Conversation Kill Credit"] = {
399030,
},
["Umbracinza"] = {
399031,
},
["Campo de Impregnação: Vento das Cinzas"] = {
399032,
},
["Curry de Caranguejo ao Coco"] = {
399034,
},
["Bife de Talbuque Selado com Pimenta"] = {
399035,
},
["Salmão Furiaustral Grelhado"] = {
399038,
},
["Banquete dos Ancestrais"] = {
399040,
},
["Bússola Perdida"] = {
399041,
},
["Remover Aura - Aprender Receitas Especiais - Tradição da Culinária Órquica"] = {
399043,
},
["Brinquedo do Ajudante - Peixe de Borracha - Lançar Bola"] = {
399046,
},
["Brinquedo do Ajudante - Bola de Buscar - Tem Peixe de Borracha"] = {
399048,
},
["Brinquedo do Ajudante - Bola de Buscar - Gatilho de Mudar Ação"] = {
399049,
},
["[DNT] Seeking Stormling"] = {
399055,
399056,
},
["Poder Indomável"] = {
399057,
},
["In Fishing Hole: Dragonskull Island [DNT]"] = {
399058,
},
["Loc 6 Net 1 Controller Aura [DNT]"] = {
399060,
},
["Agarrão do Caranguejo"] = {
399066,
436972,
436982,
},
["[DNT] Totem Visual"] = {
399070,
},
["Darting Sting Protection (DNT)"] = {
399072,
},
["[DNT] Warm Dragonfruit Pie"] = {
399074,
399075,
},
["[DNT] Lava Orb Visual"] = {
399078,
408449,
},
["Ruptura da Concha"] = {
399079,
399080,
},
["Carga Desintoxicante"] = {
399084,
},
["Raio de Lava Sombria"] = {
399086,
},
["[DNT] Catch Fish"] = {
399227,
},
["[DNT] Cosmetic Elemental Binding Water Chain Restraint - Rebel Dragonkin"] = {
399231,
},
["Throw Toy 03 T1"] = {
399232,
},
["Place Toy 03 T2"] = {
399233,
},
["Place Toy 03 T3"] = {
399234,
},
["Throw Toy 03 T2"] = {
399235,
},
["Throw Toy 03 T3"] = {
399236,
},
["onInteract Toy 03 T1"] = {
399237,
},
["onInteract Toy 03 T2"] = {
399238,
},
["onInteract Toy 03 T3"] = {
399239,
},
["Cosmetic Aura: Subdued Book Creature [DNT]"] = {
399243,
},
["[DNT] Get Token"] = {
399244,
399302,
399307,
399313,
},
["[DNT] Summon Lt. 4"] = {
399245,
},
["Place Toy 04 T1"] = {
399246,
},
["Throw Toy 04 T1"] = {
399247,
},
["Place Toy 04 T2"] = {
399248,
},
["Place Toy 04 T3"] = {
399249,
},
["Place Toy 05 T1"] = {
399250,
},
["Place Toy 05 T2"] = {
399251,
},
["Place Toy 05 T3"] = {
399252,
},
["Place Toy 06 T1"] = {
399253,
},
["Place Toy 06 T2"] = {
399254,
},
["Place Toy 06 T3"] = {
399255,
},
["[DNT] Potion Heal Impact"] = {
399256,
},
["Place Toy 07 T1"] = {
399257,
},
["Place Toy 07 T2"] = {
399258,
},
["Place Toy 07 T3"] = {
399259,
},
["Throw Toy 04 T2"] = {
399260,
},
["Throw Toy 04 T3"] = {
399261,
},
["Throw Toy 05 T1"] = {
399262,
},
["Throw Toy 05 T2"] = {
399263,
},
["Throw Toy 05 T3"] = {
399264,
},
["Throw Toy 06 T1"] = {
399265,
},
["Throw Toy 06 T2"] = {
399266,
},
["Throw Toy 06 T3"] = {
399267,
},
["Throw Toy 07 T1"] = {
399268,
},
["Throw Toy 07 T2"] = {
399269,
},
["Throw Toy 07 T3"] = {
399270,
},
["[DNT] Summon Lt. 5"] = {
399271,
},
["[DNT] Transition to Feast"] = {
399272,
},
["[DNT] Transition to Feast 2"] = {
399274,
},
["onInteract Toy 04 T1"] = {
399275,
},
["onInteract Toy 04 T2"] = {
399276,
},
["onInteract Toy 04 T3"] = {
399277,
},
["onInteract Toy 05 T1"] = {
399278,
},
["onInteract Toy 05 T2"] = {
399279,
},
["onInteract Toy 05 T3"] = {
399281,
},
["onInteract Toy 06 T1"] = {
399282,
},
["onInteract Toy 06 T2"] = {
399283,
},
["onInteract Toy 06 T3"] = {
399284,
},
["onInteract Toy 07 T1"] = {
399285,
},
["onInteract Toy 07 T2"] = {
399286,
},
["onInteract Toy 07 T3"] = {
399287,
},
["Rastro de Cheiro 1"] = {
399288,
},
["[DNT] Cleansed Refti"] = {
399290,
},
["[DNT] - Unused Tyr Ability 4"] = {
399293,
},
["Luz de Tyr"] = {
399294,
},
["[DNT] - Unused Tyr Ability 5"] = {
399296,
},
["Scent Trail 1 area trigger"] = {
399297,
},
["[DNT] Conversation - Saurfang Message - Durak"] = {
399298,
},
["Sinal do Reparador"] = {
399300,
399320,
399784,
404990,
},
["Hotspot Visual 1"] = {
399301,
},
["[DNT] Conversation - Saurfang Message - Thrall"] = {
399303,
},
["[DNT] Conversation - Saurfang Message - Eitrigg"] = {
399305,
},
["[DNT] Get Treasure"] = {
399309,
},
["[DNT] Pick Fight Ping"] = {
399315,
},
["[DNT] Remove Guest of Honor & Booterang"] = {
399317,
},
["[DNT] Bronze Dragon Magic Burst"] = {
399318,
},
["Evocar Diabrete Selvagem"] = {
399319,
},
["Reparador Dracthyr"] = {
399321,
399789,
},
["Create Mushroom Sample [DNT]"] = {
399323,
},
["Capture Aura [DNT]"] = {
399326,
},
["Poder do Pólen!"] = {
399327,
},
["Pollen Aura [DNT]"] = {
399328,
},
["Cancel Phase [DNT]"] = {
399329,
},
["Complete Zone 02 Choice (DNT)"] = {
399330,
},
["Complete Zone 03 Choice (DNT)"] = {
399331,
},
["Complete Zone 04 Choice (DNT)"] = {
399332,
},
["Complete Zone 05 Choice (DNT)"] = {
399333,
},
["Pollen Ping [DNT]"] = {
399334,
},
["Combo Estilhaçante"] = {
399335,
399336,
399343,
},
["Algo Não Cheira Bem"] = {
399337,
},
["Cavar!"] = {
399339,
},
["Percepção Insidiosa"] = {
399342,
},
["Laçar Caracol"] = {
399344,
},
["Maintain Summon - Kalecgos [DNT]"] = {
399345,
399350,
399490,
},
["Laço para Caracóis"] = {
399347,
},
["Evocar Objeto de Visgo"] = {
399348,
},
["[DNT] To Tyrhold"] = {
399351,
},
["Caldeirada Explosiva"] = {
399489,
399499,
},
["Saza Option 1 [DNT]"] = {
399492,
},
["[DNT] Get Keg"] = {
399493,
},
["[DNT] Delete Items"] = {
399495,
},
["[DNT] Complete Clan Tracking Quest"] = {
399498,
},
["Fungada Profunda"] = {
399500,
},
["Recalibrado Atomicamente"] = {
399502,
},
["Salva Gélida"] = {
399504,
},
["Reserva de Missão"] = {
399651,
},
["[DNT] Mid-quest Clan Removal"] = {
399652,
},
["Tinta por Toda Parte!"] = {
399654,
},
["Onda de Choque Física"] = {
399655,
},
["Salva de Lava Sombria"] = {
399656,
},
["Costelinhas de Fenoceronte no Bafo"] = {
399657,
},
["Destruindo Vínculos"] = {
399658,
},
["Consume Pollen [DNT]"] = {
399659,
},
["[DNT] Cancel Deep Sniff"] = {
399660,
},
["Bife de Talbuque Grelhado"] = {
399661,
},
["Gêiser de Lava Sombria"] = {
399662,
399663,
399664,
},
["Bee Pollen Accept Aura [DNT]"] = {
399665,
},
["Caudas de Lagostim do Oásis"] = {
399667,
},
["Iscas de Kimarok com Queijo"] = {
399669,
},
["Coxinhas de Pinote"] = {
399670,
},
["Assado de Javali"] = {
399671,
},
["Planador Morqut"] = {
399675,
},
["Nova de Lava Sombria"] = {
399678,
},
["Trocar Almas: Exalar"] = {
399685,
},
["Magma Engarrafado"] = {
399687,
399688,
399689,
},
["Rastro de Visgo"] = {
399694,
},
["Lançar Comida de Peixe"] = {
399695,
399700,
},
["Tornar-se Olie"] = {
399696,
399697,
},
["Paisana Pitoresca Elegante"] = {
399705,
},
["[DNT] Conversation - Q0 Accept"] = {
399706,
},
["Harmonização da Devoção Mágica"] = {
399707,
},
["Salamantra Tormentária"] = {
399708,
},
["Voragem Arcana"] = {
399719,
},
["Vínculo Elemental Fracassado"] = {
399720,
},
["Bombardeio Lazúli"] = {
399721,
399722,
399739,
},
["[DNT] Summon Healing Wing"] = {
399727,
399728,
},
["Tradição do Leão"] = {
399729,
399730,
399731,
399752,
},
["Tradição de Draenor"] = {
399732,
399734,
399735,
399753,
},
["Timeline Scene  (DNT)"] = {
399733,
399751,
399775,
400046,
403847,
},
["Event if LQ07 Q01/02 Both Accepted [DNT]"] = {
399736,
},
["Teleporte para Arquivos"] = {
399740,
},
["[DNT] Summon Tank Wing"] = {
399741,
399742,
},
["Evocar Cristal Dimensional"] = {
399744,
},
["Esconderijo"] = {
399745,
453373,
461865,
466199,
},
["Reforços de Distorção"] = {
399746,
399750,
},
["(DNT) Rolie Molie Olie: Override Spells"] = {
399747,
},
["Enter Scenario (DNT)"] = {
399749,
404055,
1239275,
1241231,
1248013,
},
["[DNT] Summon Red Dracthyr"] = {
399754,
399755,
},
["[DNT] Summon Blue Dracthyr"] = {
399756,
},
["[DNT] Summon Blue  Dracthyr"] = {
399757,
},
["Acompanhado por Alexstrasza"] = {
399760,
},
["Pulo de Caracol!"] = {
399761,
},
["Flor Vulcânica"] = {
399765,
},
["Get Brew Ingredients Herbs [DNT]"] = {
399766,
},
["Get Brew Ingredients Lichen [DNT]"] = {
399767,
},
["Get Brew Ingredients Meat [DNT]"] = {
399768,
},
["[DNT] Fire Enchant Visual"] = {
399769,
},
["Evocar Poça de Caracol"] = {
399771,
},
["Evocar Poça de Visgo"] = {
399772,
399776,
},
["Event if LQ07 Q01/02 Both Completed [DNT]"] = {
399778,
},
["[DNT] Boss Channel Knockback"] = {
399788,
},
["Portal Capture [DNT]"] = {
399934,
401332,
401333,
401334,
401682,
401686,
401694,
},
["Ride Vehicle - Break on Combat"] = {
399939,
},
["[DNT] Ping All Summons"] = {
399945,
},
["Interact Alpha [DNT]"] = {
399946,
},
["Chamas Totêmicas"] = {
399947,
411632,
},
["Captured Event [DNT]"] = {
399952,
},
["Dummy Despawn Aura [DNT]"] = {
399957,
},
["Dummy Despawn Aura Remove - Seis [DNT]"] = {
399958,
},
["Dummy Despawn Aura Remove - Modor [DNT]"] = {
399959,
},
["flag credits [dnt]"] = {
399964,
},
["Cesta de Peixes"] = {
399970,
400013,
410942,
},
["[DNT] First Rebel Conversation"] = {
399971,
},
["[DNT] Second Rebel Conversation"] = {
399972,
},
["[DNT] Third Rebel Conversation"] = {
399973,
},
["[DNT] Fourth Rebel Conversation"] = {
399974,
},
["[DNT] Fifth Rebel Conversation"] = {
399975,
},
["[DNT] Vehicle tells Climber to Abandon"] = {
399982,
},
["Ritual do Arauto das Chamas"] = {
399987,
},
["Summon Slime Game Object (DNT)"] = {
399988,
},
["[DNT] Complete Clean-up"] = {
399993,
},
["Chama Energizante"] = {
400006,
},
["Atordoamento do Peixe"] = {
400007,
},
["Ursol's Wisdom [DNT]"] = {
400008,
},
["Cavar Mais Rápido"] = {
400020,
},
["Escavação Profunda"] = {
400025,
411041,
},
["Medalhão do Combatente Carmesim"] = {
400026,
},
["Insígnia de Diligência do Combatente Carmesim"] = {
400027,
},
["Emblema do Combatente Carmesim"] = {
400028,
},
["Senegos Goodbye (DNT)"] = {
400047,
},
["Provador Hibercerva"] = {
400049,
},
["Bee Aggro Ping [DNT]"] = {
400051,
439529,
},
["Explosão Dissonante"] = {
400052,
},
["Véu do Orgulho"] = {
400053,
},
["Rapidez Cósmica"] = {
400059,
},
["Coletando Cálamo"] = {
400061,
},
["Pó Cristalino"] = {
400063,
},
["Channel: Arcane to Target AoE [DNT]"] = {
400064,
},
["Poeira Sonolenta"] = {
400066,
},
["[DNT] Skull Cosmetic Aura"] = {
400072,
},
["Lâminas Espancadoras"] = {
400073,
400206,
},
["[DNT] Ping Whelp"] = {
400074,
},
["[DNT] Kill Credit: Habitat pieces"] = {
400075,
400309,
},
["[DNT] Hozen Pirate Cosmetic Aura"] = {
400076,
},
["Resultado Diplomático"] = {
400087,
},
["(DNT) Rolie Molie Olie: Cancel Everything"] = {
400088,
},
["Lições de Shaohao"] = {
400089,
},
["Lição da Dúvida"] = {
400097,
},
["Preenchimento de Área com Rastro de Cheiro 1"] = {
400098,
},
["Lição do Desespero"] = {
400100,
400116,
400117,
},
["Lição do Medo"] = {
400103,
},
["Lição da Ira"] = {
400106,
400145,
400146,
},
["Sucesso da Diplomacia - Possibilidade de Paz"] = {
400107,
},
["Fracasso da Diplomacia - Lutar Até o Fim"] = {
400108,
},
["[DNT] Emote - Meditate Mists"] = {
400109,
},
["Pelos Não Voadores"] = {
400110,
},
["Teleport to Theramore and kill credit [DNT]"] = {
400114,
},
["Discussão Diplomática"] = {
400115,
},
["Ira Elemental"] = {
400120,
},
["Fúria dos Caracóis!"] = {
400121,
},
["10.0.5 - Generic - Storm - Weapon Enchant - High"] = {
400122,
},
["[DNT] Silverpine"] = {
400123,
},
["Controlador de Ping"] = {
400124,
408769,
437008,
},
["Caminhada pela Floresta"] = {
400126,
400129,
},
["Amarra Elemental"] = {
400128,
},
["Colocar Myrrit no Chão"] = {
400130,
},
["Carregando Myrrit"] = {
400133,
},
["Retalhador de Asas"] = {
400135,
400138,
400144,
400159,
400161,
},
["[DNT] Storm Clickable Medium - Water"] = {
400136,
},
["Amigo Farim"] = {
400137,
},
["Tempestade Incessante"] = {
400140,
},
["[DNT] Cleanup Action: Despawn Clones"] = {
400147,
},
["[DNT] Storm Clickable Medium - Fire"] = {
400148,
},
["[DNT] Storm Clickable Medium - Earth"] = {
400149,
},
["[DNT] Storm Clickable Medium - Air"] = {
400150,
},
["Teleport - return to quest start [DNT]"] = {
400152,
},
["[DNT] Dig - Activate Objects"] = {
400156,
},
["Coleta Selvagem"] = {
400157,
400162,
400164,
400172,
400173,
400230,
400234,
400436,
400940,
400942,
400945,
},
["Projétil das Épocas"] = {
400165,
1254720,
1254721,
},
["Give Rep [DNT]"] = {
400166,
},
["[DNT] Summon Treasure Chest (LQM)"] = {
400168,
},
["[DNT] Collect Debris Kill Credit"] = {
400175,
},
["[DNT] Place Niffen"] = {
400176,
},
["Orbe de Magma Volátil"] = {
400177,
400179,
400186,
400245,
400246,
400247,
},
["Salva Corrosiva"] = {
400180,
413606,
413607,
},
["[DNT] Follow - Summon"] = {
400182,
},
["Perambulando com Rupert"] = {
400189,
400302,
},
["[DNT] Push Keys"] = {
400195,
},
["Fruto do Medo"] = {
400196,
},
["[DNT] Drop Totem"] = {
400199,
},
["Finalizador Subjugante"] = {
400205,
},
["Ursoc's Strength [DNT]"] = {
400217,
},
["Espinhos de Ferro"] = {
400222,
400223,
},
["Any Artifact Collected [DNT]"] = {
400229,
},
["[DNT] Elemental Full of Snakes"] = {
400231,
},
["Create Orb Artifact [DNT]"] = {
400235,
},
["[DNT] Ebyssian Guardian"] = {
400236,
400238,
400503,
400504,
400780,
400782,
400907,
400910,
400988,
400989,
401036,
401037,
401062,
401063,
},
["Create Titan Artifact [DNT]"] = {
400237,
},
["Perambulando com Rupert Novamente"] = {
400242,
401251,
409023,
409079,
409080,
409081,
},
["ClearAllDebuffs"] = {
400259,
},
["Pó de Supressão Dracônico"] = {
400270,
400336,
},
["Noite sem Luar"] = {
400278,
400360,
},
["Armadura de Escória"] = {
400279,
414815,
414816,
},
["[DNT] Release Snake Missile"] = {
400281,
},
["[DNT] Summon Relocated Watersnakes"] = {
400282,
},
["Queimar a Dor"] = {
400283,
400284,
400286,
},
["Frost Channel with small blue fireballs [DNT]"] = {
400285,
},
["A Sabedoria Infinita de Instrutauro"] = {
400287,
},
["Hora do Pau"] = {
400289,
},
["Coleta da Cobra d'Água"] = {
400293,
},
["[DNT] Collect Watersnake"] = {
400294,
},
["Mod Speed Flight Bonus - Increase [DNT]"] = {
400297,
},
["A Room without a View [DNT]"] = {
400298,
},
["[DNT] Alexstrasza and Belaphon Conversation Credit"] = {
400299,
},
["Ossomerangue"] = {
400300,
400348,
400349,
400350,
400354,
403173,
403174,
403175,
403176,
403177,
403178,
},
["Chegada de Perambulando com Rupert"] = {
400304,
},
["Língua dos Pelursos"] = {
400307,
},
["Visão do Mata-dragões"] = {
400308,
408167,
408173,
},
["RP Party Timeline Scene [DNT]"] = {
400311,
417311,
},
["Diapasão de Cristal"] = {
400312,
400812,
},
["Bolsa de Temperos Faiscante"] = {
400319,
400807,
},
["Pedra Estremecedora Amplificada"] = {
400323,
},
["Caranguejo Coaxante Esquivo"] = {
400325,
},
["Marcador de Página de Cristal Brilhante"] = {
400327,
400809,
},
["Couro Imaculado Reforçado"] = {
400328,
400814,
},
["Cerveja Órquica"] = {
400329,
},
["Avalanche Desperta"] = {
400330,
400333,
400342,
},
["Armadilhas de Estacas"] = {
400334,
400335,
400344,
},
["[DNT] Djaradin Elder Energy Controller"] = {
400341,
},
["10.1 Ch.2 - Kill Credit Conversation - opening conversation"] = {
400343,
},
["Abrir Árvore de Especializações"] = {
400345,
400346,
400365,
400366,
},
["Criar Configuração de Especializações"] = {
400347,
413218,
467301,
1213236,
1224708,
1248638,
1248719,
1248722,
1298481,
},
["Sementes de Brotar da Vida Dormentes"] = {
400351,
},
["Teleport to Winterspring and kill credit [DNT]"] = {
400352,
},
["Runa de Dissipação Arcana"] = {
400353,
400811,
},
["Chamar Canaz Fumegante"] = {
400356,
432691,
},
["Tridente Cerimonial Antigo"] = {
400357,
400808,
},
["Batida Óssea"] = {
400358,
400362,
400371,
},
["Rádio Gnômico"] = {
400359,
400810,
},
["Desaparecimento de Tempestinhas"] = {
400361,
},
["Elo da Força Amalgamado"] = {
400364,
},
["Proteção de Pedra"] = {
400372,
400373,
400374,
400375,
400376,
400378,
400443,
},
["Rações Realocadas Cronologicamente"] = {
400379,
},
["Proteção de Tempestade"] = {
400380,
},
["Deslocador Posicional"] = {
400383,
400384,
400419,
400425,
400434,
},
["Osso Afiado de Animal"] = {
400388,
},
["[DNT] Raszageth - Corpse Transfer to Earth Platform"] = {
400389,
},
["[DNT] Elemental Release Snakes"] = {
400390,
},
["Pipa Morqut Tradicional"] = {
400391,
400815,
},
["Baluarte de Voraxiano"] = {
400396,
},
["Romper Selo do Pergaminho"] = {
400399,
400401,
400402,
400403,
},
["[DNT] Shaw Vanessa Stay awhile"] = {
400404,
},
["[DNT] Chat Bubble"] = {
400406,
435993,
435995,
443188,
470449,
1225777,
},
["Impacto de Devastação"] = {
400407,
400411,
401198,
},
["[DNT] Ping Vanessa"] = {
400408,
},
["[DNT] Shaw Vanessa Stay awhile START PING"] = {
400410,
400412,
400415,
},
["[DNT] Surigosa - Visage Transform"] = {
400414,
},
["Olho Vigilante de Voraxiano"] = {
400416,
400423,
405024,
},
["[DNT] Wallclimb VFX"] = {
400418,
},
["[DNT] Growth Area"] = {
400421,
},
["Crescimento Espiritual"] = {
400422,
},
["Relocação Posicional"] = {
400424,
408285,
},
["Raio do Inferno"] = {
400430,
400431,
400432,
402547,
404813,
},
["Corrida Dragoneira"] = {
400433,
},
["Wild Scavenging Aura [DNT]"] = {
400437,
},
["Coleta Encharcada"] = {
400440,
400444,
400446,
406187,
406189,
406191,
406193,
406195,
406197,
406199,
},
["Incandescência Flamejante"] = {
400441,
},
["Coleta Quente"] = {
400442,
400445,
400447,
406188,
406190,
406192,
406194,
406196,
406198,
406200,
},
["Portal Experimental"] = {
400448,
400451,
},
["[DNT] Call Climbers Center"] = {
400452,
409325,
},
["Teste de Veículo de Bola de Neve"] = {
400457,
400458,
},
["Fúria Titânica"] = {
400462,
},
["Parar de Assistir"] = {
400464,
},
["Encantamento de Amplificador de Espaço - Cinto"] = {
400465,
},
["Bomba de Sopa Apimentada"] = {
400466,
400467,
},
["Evocar Durak"] = {
400469,
400470,
},
["[DNT] Out of Bounds"] = {
400471,
1279405,
1280120,
1282447,
1286574,
},
["Recarregamento Tático"] = {
400472,
473522,
1301406,
},
["Lava Visual"] = {
400476,
},
["Portal para Vasta Lazúli"] = {
400477,
474465,
},
["Elemental Empowerment [DNT]"] = {
400479,
},
["Cutilada Estraçalhadora de Pedras"] = {
400481,
400482,
},
["[NYI] Start With Gold"] = {
400485,
},
["Fornalha Derretida"] = {
400486,
400487,
400488,
400490,
462950,
462969,
462971,
463143,
469813,
},
["Fincar Estandartes"] = {
400489,
400491,
407453,
},
["Brado do Mata-dragões"] = {
400492,
},
["Planador de Montaria"] = {
400494,
400496,
},
["[DNT] Ride Taxi Drake"] = {
400495,
},
["[DNT] Sabellian Guardian"] = {
400505,
400506,
400779,
400781,
400909,
400912,
401038,
401040,
},
["[DNT] Windburst Missiles"] = {
400507,
400508,
400509,
400510,
},
["Wither Will"] = {
400511,
},
["Calor Impossível"] = {
400512,
400514,
404372,
},
["Maintain Summon - Sindragosa [DNT]"] = {
400520,
400521,
400522,
},
["Caminhada das Ventanias"] = {
400523,
},
["Início da Missão"] = {
400524,
},
["Substituição de Mapa"] = {
400526,
400527,
},
["Abate do Líder"] = {
400530,
},
["Fluxo da Floresta"] = {
400531,
470581,
},
["[DNT] Ping Birds G03"] = {
400532,
400548,
},
["Síntese Selvagem"] = {
400533,
400534,
422381,
},
["[DNT] Cutscene"] = {
400535,
467533,
467535,
},
["[DNT] Play Movie"] = {
400536,
427377,
1243091,
},
["Poção Purificante"] = {
400537,
400538,
},
["[DNT] Ping Birds G01"] = {
400546,
427902,
},
["Armadura de Draco"] = {
400549,
},
["Notas da Expedição da Chama Partida"] = {
400550,
},
["Summon Vile Spirits Visual Periodic [DNT]"] = {
400556,
},
["Fingir de Morto Permanente (Poça de Sangue Negro Pequena, Sem Anim)"] = {
400557,
442423,
442425,
442426,
},
["Mergulho na Caverna!"] = {
400561,
401153,
401154,
401155,
401409,
401410,
401411,
401412,
401414,
},
["Batedores"] = {
400562,
},
["Eon Dummy [DNT]"] = {
400564,
},
["Mergulho de Retorno na Caverna!"] = {
400565,
},
["Enraizar a Si - com atraso"] = {
400566,
410982,
},
["Fonte de Calor"] = {
400568,
},
["Event Trigger [DNT]"] = {
400570,
},
["Incense Burner Interacted [DNT]"] = {
400581,
},
["Evocação Incontida"] = {
400583,
400584,
400607,
400611,
400612,
},
["Ritual VFX [DNT]"] = {
400590,
},
["[DNT] Elemental Summons in Area Trigger"] = {
400591,
},
["[DNT] Sawing"] = {
400595,
},
["[DNT] Map Marker"] = {
400596,
},
["Aniquilação Infinita"] = {
400597,
401463,
401482,
},
["[DNT] Teleport Race 001"] = {
400599,
},
["[DNT] Teleport Race 002"] = {
400600,
},
["[DNT] Teleport Race 003"] = {
400601,
},
["[DNT] Teleport Race 004"] = {
400602,
},
["[DNT] Teleport Race 005"] = {
400604,
},
["Dragonwhelp Carry Cheese [DNT]"] = {
400617,
},
["[DNT]Room Center Area Trigger"] = {
400627,
},
["[DNT]Room Conduit 1 Area Trigger"] = {
400628,
},
["Espírito do Boi"] = {
400629,
},
["Domínio do Mar"] = {
400631,
400633,
400664,
400793,
},
["Entrar no Campo da Quebra"] = {
400637,
},
["Sair do Campo da Quebra"] = {
400638,
},
["Concluir Ruptura do Chão"] = {
400639,
},
["Golpe Divisório"] = {
400641,
408239,
408242,
426890,
},
["Pedra do Juramento Drenante"] = {
400642,
402070,
408768,
408782,
410245,
},
["[DNT] Get Ingredients"] = {
400648,
},
["Centelha de Tyr"] = {
400649,
400679,
400680,
400681,
400683,
},
["Spawn In Visual [DNT]"] = {
400652,
},
["Grant 375 Artisan's Consortium Rep (DNT)"] = {
400654,
},
["Grant 125 Artisan's Consortium Rep (DNT)"] = {
400658,
},
["Grant 250 Artisan's Consortium Rep (DNT)"] = {
400660,
},
["Grant 500 Artisan's Consortium Rep (DNT)"] = {
400661,
},
["Arremesso do Atormentador"] = {
400662,
400663,
},
["Dragonaria"] = {
400666,
},
["Criar Espaldares"] = {
400673,
421765,
1270705,
},
["Entrar na Câmara"] = {
400675,
400689,
},
["[DNT] Tied"] = {
400677,
},
["Chuva da Devastação"] = {
400685,
400687,
400688,
458780,
458781,
458782,
458784,
458785,
},
["Criar Colar"] = {
400690,
421772,
1270707,
},
["[DNT]Missing Incense Ghost Aura"] = {
400694,
},
["Baiacu Temperado"] = {
400695,
400701,
400703,
},
["Queima Sombria"] = {
400697,
400753,
407867,
},
["Pó de Embelezamento Multiuso de Trambik"] = {
400698,
463429,
},
["[DNT] VanCleef's Elixir of Speed"] = {
400699,
},
["Arredores de Shaw em Cerro Oeste"] = {
400702,
},
["[DNT] Storm's Fury Event Completion"] = {
400704,
},
["[DNT] Grab Heat Source"] = {
400705,
},
["[DNT] Mark of Wind"] = {
400706,
},
["[DNT] Mark of Lightning"] = {
400707,
},
["Rastro de Magma"] = {
400712,
400713,
400714,
},
["Necessidade de IA: Ataque Amigável"] = {
400717,
},
["(DNT) Teleport to Zaralek Cavern"] = {
400718,
},
["(DNT) Falling"] = {
400720,
},
["Armamentos da Escama"] = {
400722,
},
["Retalhador-foguete 9001"] = {
400733,
},
["[DNT] Fire Orb + Rocks Spinning"] = {
400738,
},
["Laçando Caracóis"] = {
400739,
},
["[DNT]Cancel Snail Lasso Override Aura"] = {
400740,
},
["[DNT] WQ Suppression"] = {
400742,
},
["Segurança de Gambiarras"] = {
400743,
},
["[DNT] Begin Blubberwall's Charge!"] = {
400749,
400754,
},
["[DNT] In Imbu"] = {
400750,
},
["[DNT] Refresh Antidote"] = {
400755,
},
["Tempestade de Botas"] = {
400757,
404851,
404890,
404891,
404892,
404894,
},
["Coleta da Botarangue"] = {
400759,
},
["[DNT] Send Blue Crystal"] = {
400760,
},
["KCtP: Skip Funeral [DNT]"] = {
400765,
},
["KCtP: Lighting Pyre 1 [DNT]"] = {
400766,
},
["KCtP: Speak to Baine [DNT]"] = {
400767,
},
["Riquezas Animadas"] = {
400770,
400771,
400772,
},
["Juramento Infinito"] = {
400773,
},
["[DNT]Room Conduit 2 Area Trigger"] = {
400774,
},
["[DNT]Room Conduit 3 Area Trigger"] = {
400775,
},
["[DNT]Room Conduit 4 Area Trigger"] = {
400776,
},
["Precisão Arterial"] = {
400783,
},
["Keep Funeral Active [DNT]"] = {
400784,
1281585,
},
["Cena da Conversa de RP da Entrada de Aberrus 1"] = {
400785,
},
["[DNT] Spawn Spirits Event"] = {
400786,
400787,
},
["Corrupção Obsidiana"] = {
400790,
},
["[DNT] Conversation - Ancestor Spirits"] = {
400791,
},
["Espíritos Visitantes"] = {
400792,
},
["Lançamento da IA: Kalecgos Abre um Portal"] = {
400794,
},
["Golem de Pedra Inacabado"] = {
400797,
400798,
400799,
},
["Portal para Caverna Zaralek"] = {
400802,
411122,
},
["Espírito Inquebrantável"] = {
400804,
},
["Fricção do Tempo"] = {
400813,
},
["Funeral Pyre Fire VFX [DNT]"] = {
400817,
},
["Ruptura Entrópica"] = {
400818,
400819,
400824,
1239309,
1239310,
1239312,
1239316,
},
["[DNT] Summon Toxic Watersnakes"] = {
400821,
},
["Arremesso de Totem"] = {
400823,
},
["Forma de Dragão de Voraxiano"] = {
400825,
},
["Atirar Núcleos"] = {
400826,
400827,
},
["KCtP: Lighting Pyre 2 [DNT]"] = {
400830,
},
["[DNT] Totem Activated"] = {
400831,
},
["Arremesso Cosmético"] = {
400832,
},
["KCtP: Lighting Pyre 3 [DNT]"] = {
400833,
},
["KCtP: Lighting Pyre 4 [DNT]"] = {
400834,
},
["[DNT] Emberthal Scouts Kill Credit"] = {
400837,
},
["Infusão de Peste"] = {
400838,
404734,
},
["Arma de Fogo Indômito"] = {
400842,
400843,
400844,
400845,
400846,
},
["Lava Turbulenta"] = {
400848,
400858,
400859,
400860,
428388,
},
["Feixe do Arauto das Chamas"] = {
400850,
},
["Full [DNT]"] = {
400851,
},
["Expelir Poder"] = {
400852,
400853,
},
["Ajudar Ebyssian"] = {
400855,
400856,
400861,
},
["Bunny Cosmetic [DNT]"] = {
400862,
},
["Ebyssian Visual [DNT]"] = {
400863,
},
["Impacto Borbulhante"] = {
400864,
400878,
400887,
400889,
},
["Missões Secundárias"] = {
400865,
},
["Espirrão"] = {
400866,
400939,
400944,
400952,
},
["[NYI] Rerroller"] = {
400867,
},
["Mestre das Engenhocas"] = {
400868,
},
["[NYI] Resurrection Health Increase"] = {
400870,
},
["[DNT] Near Pringly"] = {
400871,
},
["Soltar Cobras d'Água"] = {
400872,
400873,
},
["[NYI] Potion Cooldown Reduction"] = {
400874,
},
["Proteção Lazúli"] = {
400875,
},
["Mordida com Fratura"] = {
400877,
},
["[NYI] Offensive Spell Slot"] = {
400880,
},
["[NYI] Utility Spell Slot"] = {
400881,
},
["Lava Sombria Borbulhante"] = {
400882,
400884,
400886,
},
["Agressão Inflamada"] = {
400883,
400936,
},
["[DNT] Living Bomb"] = {
400888,
},
["Totens do Clarividente"] = {
400890,
},
["Vigorizar"] = {
400893,
},
["Elevar Bolha"] = {
400895,
},
["Levante da Maré"] = {
400896,
400906,
},
["Bolhas Flutuantes"] = {
400898,
},
["Bolha Duradoura"] = {
400900,
447024,
},
["Fique um Pouco Mais"] = {
400902,
400903,
404337,
404338,
410989,
417802,
436178,
441114,
449068,
453613,
},
["[DNT] Whelp Race Clean Up"] = {
400904,
},
["Espuma Sufocante"] = {
400908,
400946,
400947,
},
["Vou Pegar Você!"] = {
400911,
400914,
},
["Relógio de Prata"] = {
400913,
},
["Poção de Invisibilidade Emprestada"] = {
400915,
},
["[DNT] Return To Daycare"] = {
400917,
},
["Percepção Fortuita"] = {
400919,
},
["Sinete do Caçador de Tesouros"] = {
400923,
},
["Gladiador Sanguissedento"] = {
400924,
},
["Mente Mecânica"] = {
400925,
},
["Aprimoramento de Arsenal"] = {
400927,
},
["Óculos Maneiros"] = {
400930,
404137,
},
["Radiação de Sifão"] = {
400937,
},
["Death Message [DNT]"] = {
400949,
},
["Rajada de Lava"] = {
400953,
400954,
},
["Gancho do Caos Zaqali"] = {
400955,
},
["Gancho Empalador"] = {
400956,
406558,
},
["Ardor Instável"] = {
400960,
400964,
},
["Medoplaca Durável"] = {
400962,
},
["[DNT] Titan Radiation"] = {
400967,
},
["Golpes Sulfúricos"] = {
400971,
},
["Attack [DNT]"] = {
400973,
400983,
406769,
409172,
409189,
},
["Agonia Derretida"] = {
400974,
},
["Fera-da-lua Rebrilhante"] = {
400976,
},
["Knockdown [DNT]"] = {
400981,
},
["Destruir Cajado"] = {
400984,
},
["Energia Sifonada"] = {
400985,
},
["Placas de Aço Infernal"] = {
400986,
411919,
411920,
411922,
},
["Evocar Projeção Elemental"] = {
400987,
},
["Rastro Irrompente"] = {
400991,
400992,
400993,
},
["Sair da Corrida"] = {
400997,
},
["Spear [DNT]"] = {
400998,
},
["[DNT] Whelp Race Complete"] = {
401000,
},
["Coletando Anel-sinete"] = {
401002,
401021,
401064,
401066,
},
["Segredo Distorcido"] = {
401003,
},
["[DNT] Whelp Race Fireworks"] = {
401008,
},
["[DNT] World - Generic Camera Pan - With UI"] = {
401009,
},
["[DNT] Elemental Projection Visual Effects"] = {
401011,
},
["Leva 3"] = {
401016,
},
["Golpe Calamitoso"] = {
401022,
401998,
406222,
410848,
412277,
},
["Changing Anims [DNT]"] = {
401023,
},
["Vínculos Restaurados"] = {
401026,
401027,
},
["Justiça de Baine"] = {
401029,
413972,
},
["Help [DNT]"] = {
401031,
},
["Disparos em Rajada"] = {
401033,
1277571,
},
["Indumentária: Armadura do Redemoinho de Poeira"] = {
401039,
},
["Indumentária: Equipamento de Batalha Ciclônico"] = {
401041,
},
["Indumentária: Paramentos da Explosão Nebulosa"] = {
401042,
},
["Recuperação Miraculosa"] = {
401043,
440674,
459151,
},
["Indumentária: Armadura da Tempestade de Fogo"] = {
401044,
},
["Prendas da Festa"] = {
401048,
401049,
},
["Celebração!"] = {
401050,
},
["Fire Stalker Visual - Small [DNT]"] = {
401052,
414769,
},
["Teleport to Questgiver [DNT]"] = {
401053,
},
["Fire Stalker Visual - Medium [DNT]"] = {
401054,
414772,
},
["Fire Stalker Visual - Large [DNT]"] = {
401055,
},
["[DNT] Minor Energy Visual"] = {
401056,
},
["[DNT] Major Energy Visual"] = {
401057,
},
["Energia Menor"] = {
401058,
},
["Energia Maior"] = {
401059,
},
["Olho de Batedor"] = {
401060,
},
["Braço Bom de Briga"] = {
401061,
},
["Ping Guardian [DNT]"] = {
401070,
},
["Rasteira Certeira"] = {
401071,
401072,
},
["Ebyssian Mana [DNT]"] = {
401073,
},
["Alarmobô de Proximidade 3000"] = {
401075,
},
["Cancel Guardian [DNT]"] = {
401076,
1214071,
},
["Guardião da Água"] = {
401081,
401082,
401083,
},
["Evocar Bunny Laser da Sentinela"] = {
401086,
405427,
},
["Proteção Arcana Reflexiva"] = {
401090,
401091,
},
["Dissolvedor de Pedra"] = {
401093,
401094,
401196,
},
["Vórtice de Chama Sombria"] = {
401096,
401098,
},
["Sussurros Sinistros"] = {
401097,
402747,
402750,
402762,
402763,
402765,
403585,
403588,
410827,
},
["Sobrecarga de Tempestade"] = {
401100,
443772,
443796,
443834,
1249380,
1289078,
1316422,
1316423,
},
["Cuspir Lava Sombria"] = {
401105,
401106,
401107,
401109,
},
["Impulso da Fênix"] = {
401108,
405876,
407681,
},
["[DNT] Kat Test Spell"] = {
401111,
444444,
},
["Mordida Agonizante"] = {
401113,
},
["[DNT] Progress Selector"] = {
401114,
401221,
},
["[DNT] Summon Murlocs"] = {
401115,
},
["Kill Credit: Major Pylon"] = {
401117,
},
["Evocar Rei da Pista"] = {
401118,
1275699,
},
["[DNT] Snail Mount Speed 1"] = {
401120,
1279235,
},
["[DNT] Summon Enemies Objective 2"] = {
401121,
},
["Tornado de Aço Selvagem"] = {
401123,
401336,
401337,
},
["Execução Zelosa"] = {
401124,
404271,
404277,
404301,
408659,
},
["Feras Corrompidas"] = {
401125,
409161,
},
["Traição Selvagem"] = {
401126,
},
["Grito Desesperado"] = {
401127,
404520,
404565,
},
["Pegada Selvagem"] = {
401128,
},
["Totem de Elemental da Sombra"] = {
401129,
402814,
409149,
},
["Espírito, Água e Decomposição"] = {
401132,
404788,
404801,
404808,
404809,
404814,
404827,
409121,
},
["Transformação Selvagem"] = {
401133,
405171,
},
["Sopro Selvagem"] = {
401135,
404402,
404428,
404429,
404430,
},
["Gelo Ancestral"] = {
401136,
},
["[DNT] Snail Mount Speed 2"] = {
401137,
1279237,
},
["[DNT] Snail Mount Speed 3"] = {
401138,
1279238,
},
["[DNT] Snail Mount Speed 4"] = {
401139,
1279239,
},
["[DNT] Summon Snakes"] = {
401141,
},
["Portal Ativo"] = {
401144,
},
["Fique um Pouco Mais e Comece a Conversa"] = {
401146,
},
["Terra Fumegante"] = {
401147,
401156,
401160,
401175,
403289,
406861,
},
["[DNT] - Summon Big Fish"] = {
401151,
},
["Mão Secundária de Draconídeo Bronze LT"] = {
401157,
},
["Evocar Matriz Titânica"] = {
401158,
},
["[DNT] Snail Yeah"] = {
401159,
},
["Comandante-de-escama Sarkareth"] = {
401164,
},
["Rostos Conhecidos"] = {
401172,
405279,
407504,
419340,
419364,
},
["[DNT] Elemental Snakes Check"] = {
401174,
},
["Luz Azul"] = {
401177,
1282436,
},
["Coração Derretido de Rashok"] = {
401183,
402314,
426908,
},
["Resplendor Derretido"] = {
401186,
409898,
},
["Transbordamento Derretido"] = {
401187,
},
["Cancel Quaking on Self"] = {
401188,
},
["Evento de Fyrakk - Chapada Ohn'ahrana"] = {
401189,
401225,
},
["Guardião do Caos"] = {
401190,
},
["Vórtice Iraventos"] = {
401191,
401194,
},
["[DNT] Whelp Daycare - Whelp Racing - Launch Boost - Black"] = {
401195,
},
["Distribuidor de Bombas de Fogo de Dragão"] = {
401201,
401208,
408667,
408671,
408675,
408682,
408694,
},
["Casco Farpado"] = {
401209,
},
["Despawn Summoned Vehicle and Cancel Auras [DNT]"] = {
401210,
},
["Reflexão de Cristal"] = {
401211,
401212,
},
["Vazio Entre as Estrelas"] = {
401215,
405833,
410667,
},
["Incenso Revigorante"] = {
401216,
},
["Sucata Aberrante"] = {
401220,
},
["Bacamarte Muito Complicado"] = {
401222,
},
["Carregado Eletricamente"] = {
401223,
},
["[DNT] Objective 1"] = {
401224,
},
["Chamas Aberrantes"] = {
401228,
},
["Ira de Fyrakk"] = {
401229,
401234,
403034,
405227,
405231,
},
["Agilidade Aberrante"] = {
401230,
},
["[DNT] Cameo Event Credit"] = {
401231,
},
["Vendomática"] = {
401235,
},
["Proteção Contorcente"] = {
401238,
},
["Proteção da Ira Sem-rosto"] = {
401239,
},
["Gosma Dourada"] = {
401240,
},
["Meneio Incandescente"] = {
401241,
},
["Corrupção Pulsante"] = {
401245,
401250,
},
["Ouro Gotejante"] = {
401246,
},
["Não tenho certeza"] = {
401247,
},
["Conversation: Ch05 Q02 Start [DNT]"] = {
401252,
},
["Estandarte Trovejante dos Aspectos"] = {
401253,
401262,
},
["Ira Contorcente"] = {
401257,
},
["Clava Pesada"] = {
401258,
408873,
},
["Parada da Pedra"] = {
401260,
},
["Determinação Terrana"] = {
401261,
},
["Fórmula Experimental"] = {
401265,
},
["Emergência do Raio"] = {
401266,
},
["Evocação Corrompida"] = {
401268,
409160,
},
["Ebyssian Transform: Visage to Dragon [DNT]"] = {
401269,
401276,
},
["Ensopado de Trufas e Vermes"] = {
401270,
},
["Rapidez dos Couro da Neve"] = {
401271,
},
["Força da Ninhada"] = {
401272,
},
["Quest Accepted [DNT]"] = {
401273,
404037,
444314,
},
["Mistura Estranha"] = {
401277,
1294242,
},
["Desmonte"] = {
401278,
413418,
},
["Mistura Pútrida"] = {
401281,
},
["Vida Erodida"] = {
401282,
},
["[DNT] Barrier Visual"] = {
401283,
},
["[DNT] Start Conditioned Event - Wave 4"] = {
401284,
},
["Leva 4"] = {
401285,
},
["Soltar!"] = {
401286,
401378,
},
["Chama Potencializada"] = {
401287,
401288,
401290,
418216,
},
["Essência Atemporal"] = {
401291,
401298,
401302,
},
["Ebyssian Transform: Dragon -> Visage [DNT]"] = {
401294,
401295,
},
["Bigorna de Bolso de Elemêntio"] = {
401303,
408513,
408534,
408535,
408536,
408537,
408538,
408539,
408540,
408584,
},
["Quebra-combo!"] = {
401307,
},
["Contrarrestauração"] = {
401310,
401311,
},
["Chacina de Aço Infernal"] = {
401316,
401318,
401319,
401328,
401331,
401335,
},
["Sequestrar Balista"] = {
401320,
},
["Revólver de Rajada"] = {
401321,
},
["Cosmético - Jorro do Peixe na Água"] = {
401323,
},
["Labareda Ecoada"] = {
401324,
},
["Chocar Viborazinhas"] = {
401341,
},
["Escuridão Interior"] = {
401344,
},
["Mandíbulas Incinerantes"] = {
401348,
401501,
401507,
401509,
401522,
404755,
404776,
404846,
408955,
408966,
},
["Ballista Destroy Self [DNT]"] = {
401351,
},
["Cuspe Amaldiçoado"] = {
401355,
},
["Explosão Combustiva"] = {
401362,
},
["Resgate das Épocas"] = {
401365,
411821,
416141,
416241,
416252,
},
["Mochila Dragônica Experimental"] = {
401367,
401375,
},
["Lago de Lava"] = {
401368,
401374,
404848,
412199,
},
["Juntar-se à Equipe da Escama de Dragão"] = {
401369,
401371,
401372,
},
["Garras Abissais"] = {
401370,
},
["Nozes Torradas"] = {
401376,
},
["Disparar Balista"] = {
401379,
1227901,
},
["Foco Fulgurante"] = {
401381,
410789,
410791,
},
["Uivo Opressor"] = {
401383,
401384,
401386,
},
["[DNT] Forbidden Memoire"] = {
401387,
},
["Fyrakk Approaching [DNT]"] = {
401388,
},
["Water [DNT]"] = {
401389,
401429,
401433,
401436,
},
["Recipiente da Sombra Calcinante"] = {
401395,
},
["Earth [DNT]"] = {
401396,
401424,
401434,
401437,
},
["Brilho Robótico"] = {
401402,
401406,
},
["Kill Credit: Djaradin Barricade [DNT]"] = {
401408,
},
["Start Dig: Puzzle 23 [DNT]"] = {
401413,
410209,
},
["Portal KC Ping [DNT]"] = {
401415,
},
["Air [DNT]"] = {
401416,
401430,
401435,
401438,
},
["Conduto do Ancião"] = {
401419,
411709,
},
["Pisão Arenoso"] = {
401420,
401421,
405813,
405817,
412907,
},
["Areias do Fenecimento"] = {
401425,
401794,
412944,
418420,
},
["Ocultar Jogador"] = {
401426,
},
["Chama Sombria Voraz"] = {
401428,
424320,
424324,
},
["[DNT]Conduit Energy WS Check"] = {
401439,
},
["Kill Credit: Djaradin Supplies [DNT]"] = {
401442,
},
["Pontos de Vida do Pilar - Menor"] = {
401446,
},
["Aura de Tempo da Sentinela Obsidiana"] = {
401453,
},
["Torreta Sentinela Obsidiana"] = {
401454,
},
["Impacto Obsidiano"] = {
401455,
425264,
425489,
},
["Terra Pervertida"] = {
401456,
401480,
401796,
402830,
402902,
407731,
409241,
409488,
},
["Kill Credit: Extinguish Fire [DNT]"] = {
401457,
406797,
},
["Fire [DNT]"] = {
401458,
405593,
409330,
442441,
},
["Combate a Incêndio"] = {
401461,
406809,
},
["Contra-aceleração"] = {
401464,
},
["Voo Ruidoso"] = {
401468,
401469,
},
["Ampola de Chamas"] = {
401470,
401471,
},
["Pontos de Vida do Pilar - Maior"] = {
401478,
},
["Fire Fighting Cancel [DNT]"] = {
401479,
},
["Rede Pega-caracol"] = {
401485,
401486,
},
["Isolamento"] = {
401493,
1259438,
1259440,
},
["[DNT] Cannot use Sacrifice"] = {
401494,
},
["Rato"] = {
401497,
},
["Defensor Persistente"] = {
401498,
},
["Bomba Calcinante"] = {
401500,
401527,
401528,
401531,
401598,
401603,
401621,
402165,
402171,
402172,
},
["Revirado"] = {
401505,
},
["Fissuras de Chama Sombria"] = {
401510,
404431,
408743,
409223,
},
["Orbe Cromático Cintilante"] = {
401513,
405620,
},
["Kill Credit: Primalist Portal [DNT]"] = {
401514,
},
["Ressonância Cromática"] = {
401515,
},
["Ressonância Rubi"] = {
401516,
},
["Ressonância Bronze"] = {
401518,
},
["Ressonância Lazúli"] = {
401519,
},
["Ressonância Esmeralda"] = {
401521,
},
["Ampola Vazia"] = {
401523,
401526,
408267,
},
["Kill Credit if LQ07 Q05 Artifacts have been checked [DNT]"] = {
401529,
},
["Fire Shield [DNT]"] = {
401530,
},
["Substituir Ficar em Pé por Dormir"] = {
401535,
},
["Foguete Completamente Seguro"] = {
401537,
401538,
401564,
407854,
408778,
},
["Enterrado na Neve"] = {
401540,
},
["Pilha de Neve"] = {
401541,
},
["[DNT] Abandon Quest - Let the Healing Begin"] = {
401542,
},
["Restaurar Joia Hakkari"] = {
401544,
},
["Relíquias de um Império Caído"] = {
401546,
},
["[DNT] Return to Book"] = {
401548,
},
["Kit de Sobrevivência"] = {
401557,
},
["Crédito de Abate de Criatura"] = {
401569,
},
["Crédito de Abate de Controlador"] = {
401571,
},
["Aroma de Gambalama"] = {
401577,
},
["Espírito Vigilante"] = {
401584,
},
["Vitalidade Dracônica"] = {
401614,
403267,
404576,
404577,
404637,
404638,
},
["Me Substitua"] = {
401626,
},
["Volume de Pesquisa"] = {
401637,
401782,
401783,
401784,
401786,
},
["Chaves do Girocóptero"] = {
401654,
},
["Impulso de Lançamento"] = {
401659,
},
["Armadilhas Temporais"] = {
401665,
401666,
405920,
405923,
406180,
406479,
406481,
407666,
},
["Estase do Tempo"] = {
401667,
402618,
417544,
},
["Adejo Ascendente"] = {
401671,
},
["Braseiro da Loucura"] = {
401672,
401692,
},
["Tunô Barril"] = {
401677,
},
["Pedra Esculpida pelo Vento"] = {
401678,
403071,
},
["Desintegrado"] = {
401718,
401801,
},
["Sucumbiu à Loucura"] = {
401721,
},
["Glifo da Glaive Escolhida"] = {
401756,
408277,
},
["Glaive Escolhida"] = {
401758,
},
["Armamento Erguido"] = {
401772,
},
["Glifo do Armamento Elevado"] = {
401773,
408273,
},
["Desaparecimento de Criador de Demônios"] = {
401781,
},
["Flutuar para Cima"] = {
401795,
1293119,
},
["Aterrissagem suave"] = {
401799,
},
["Sombra Corruptora"] = {
401809,
401854,
406441,
406729,
407112,
},
["Surto Lampejante"] = {
401810,
401811,
401819,
401822,
403047,
},
["Escudo Vulcânico"] = {
401858,
401866,
401867,
402066,
},
["Rocha Estilhaçada"] = {
401873,
401883,
},
["Blindagem de Aço Acoplável"] = {
401887,
},
["Como Um Relógio"] = {
401909,
},
["Ajudante"] = {
401935,
453809,
472701,
},
["Companheiro Perdido"] = {
401938,
},
["Gosma Elástica"] = {
401979,
401983,
401985,
402295,
407165,
},
["Loção Nojenta"] = {
401989,
},
["Aprimoramento de Feitiço"] = {
402060,
},
["Pesquisa Vingativa"] = {
402061,
},
["Comando: Proteção"] = {
402086,
402088,
402089,
402095,
},
["Área Descoberta"] = {
402110,
},
["Fissura Ecoante"] = {
402115,
402116,
402117,
402127,
403272,
403288,
411369,
},
["Elmo Gurubashi"] = {
402118,
},
["Terra em Colapso"] = {
402120,
},
["Entalhador Gurubashi"] = {
402123,
},
["Peçonhenta"] = {
402124,
1282281,
1282283,
1282287,
1291718,
1306635,
1306906,
},
["Atiçador Gurubashi"] = {
402125,
},
["Moedor Gurubashi"] = {
402126,
},
["Bagateiro Gurubashi"] = {
402128,
},
["Cetro de Sortilégio"] = {
402129,
},
["Esmagador Gurubashi"] = {
402130,
},
["Forcado da Insânia Mojo"] = {
402131,
},
["Assoladora Peçonhenta"] = {
402133,
},
["Arauto do Sangue"] = {
402134,
},
["Aniquilador do Sangrelorde"] = {
402135,
},
["Vingança Abrasadora"] = {
402136,
},
["Lâminas de Guerra dos Hakkari Renascidas"] = {
402137,
},
["Fatiador Gurubashi"] = {
402138,
},
["Recôndito do Escravo Mental"] = {
402139,
},
["Bastão Azarento Gurubashi"] = {
402140,
},
["Julgamento dos Gurubashi"] = {
402141,
},
["Cajado Cerimonial Gurubashi"] = {
402142,
},
["Palmilhas do Animista"] = {
402143,
},
["Guarda-pernas do Animista"] = {
402144,
},
["Luvas do Atormentador"] = {
402146,
},
["Manoplas Fúria da Mata"] = {
402147,
},
["Perneiras Fúria da Mata"] = {
402148,
},
["Garra de Gurubashi"] = {
402150,
},
["Abraço do Sangrelorde"] = {
402151,
},
["Manto de Pele de Tigre Gurubashi"] = {
402152,
},
["Experimento Oleoso"] = {
402153,
},
["Adereço de Cabeça Gurubashi"] = {
402155,
},
["Esquenta-pernas Ritualísticos"] = {
402156,
},
["Torrente Obsidiana"] = {
402170,
402188,
402225,
},
["Raio de Angústia"] = {
402187,
402191,
402207,
402219,
402253,
402260,
402299,
406303,
406550,
407150,
407218,
409256,
411925,
},
["[DNT] Cancel Cooking UI Aura"] = {
402199,
},
["Pepita de Ouro"] = {
402202,
402218,
},
["Visgo Irrompente"] = {
402209,
402212,
402214,
},
["Ressonância Obsidiana"] = {
402221,
},
["Urna do Conhecimento"] = {
402238,
402240,
402244,
},
["Cicatriz Derretida"] = {
402420,
402421,
407517,
},
["Fragmento de Aço Infernal"] = {
402461,
404419,
404420,
404555,
404587,
404588,
404589,
404591,
407491,
407493,
},
["Defenda!"] = {
402482,
},
["Nova Onda"] = {
402504,
402530,
},
["Conquistar a Vitória"] = {
402509,
},
["[DNT] The Remains of Tyr - Ping Aggro"] = {
402535,
},
["Carregando Malha de Caracol"] = {
402557,
},
["[DNT] - Exit Scenario on Delay"] = {
402559,
},
["An'shuul, o Errante Cósmico"] = {
402574,
402583,
},
["Diadema Energizado"] = {
402584,
402595,
},
["Oferecer Joias Hakkari Azuis"] = {
402586,
},
["[DNT] Cancel Snail Mail"] = {
402587,
},
["Oferecer Joias Hakkari Amarelas"] = {
402588,
},
["Oferecer Joias Hakkari Verdes"] = {
402590,
},
["Oferecer Joias Hakkari Vermelhas"] = {
402591,
},
["(DNT) Play Scene"] = {
402593,
},
["Cordão de Cabeças Enrugadas"] = {
402615,
},
["Ampola de Essência de Esporos"] = {
402636,
},
["Indumentária: Harúspice de Zandalar"] = {
402640,
},
["Essência de Esporos"] = {
402642,
},
["Indumentária: Predador de Zandalar"] = {
402650,
},
["Indumentária: Ilusionista de Zandalar"] = {
402651,
},
["Indumentária: Livre-pensador de Zandalar"] = {
402652,
},
["Indumentária: Confessor de Zandalar"] = {
402653,
},
["Indumentária: Lunático de Zandalar"] = {
402654,
},
["Indumentária: Áugure de Zandalar"] = {
402655,
},
["Indumentária: Demoníaco de Zandalar"] = {
402656,
},
["Indumentária: Vindicante de Zandalar"] = {
402657,
},
["Indumentária: Tecido Tingido de Sangue"] = {
402658,
},
["Indumentária: Couro Encharcado de Sangue"] = {
402659,
},
["Indumentária: Malha Manchada de Sangue"] = {
402660,
},
["Indumentária: Placa Impregnada de Sangue"] = {
402661,
},
["Baiacu de Lava Fumegante"] = {
402666,
},
["Cusparada de Magma"] = {
402674,
},
["Azia Vulcânica"] = {
402685,
},
["Chamas Ferventes do Ódio"] = {
402727,
402734,
},
["Golpes Incinerantes"] = {
402748,
},
["Retaliação Brutal"] = {
402766,
402767,
},
["Estilhaçamento dos Éons"] = {
402768,
402784,
402817,
403024,
403032,
403041,
403059,
403088,
413105,
413107,
413142,
413148,
418199,
438878,
},
["Trama de Paralisia"] = {
402769,
},
["Guincho Horripilante"] = {
402772,
},
["Pancadas Frenéticas"] = {
402775,
402776,
},
["Golpes Explosivos"] = {
402787,
402797,
},
["[DND] Increment Quests Completed Tracker"] = {
402788,
},
["Espeto Estilhaçante"] = {
402800,
402805,
402807,
},
["Energia Corrosiva"] = {
402812,
402815,
},
["Pedramar Ígnea"] = {
402813,
},
["Desbloquear Tarefas de Enviado da Expedição Escama de Dragão"] = {
402873,
},
["Desbloquear Tarefas de Enviado dos Morsanos de Iskaara"] = {
402874,
},
["Desbloquear Tarefas de Enviado dos Centauros Maruuk"] = {
402875,
},
["Desbloquear Tarefas de Enviado do Acordo de Valdrakken"] = {
402876,
},
["Runa 02 Ativada"] = {
402878,
},
["Runa 01 Ativada"] = {
402879,
},
["Runa 04 Ativada"] = {
402880,
},
["Runa 03 Ativada"] = {
402882,
},
["Buscar o Caos"] = {
402883,
},
["Atiçando as Chamas"] = {
402887,
402909,
402966,
},
["Perturbação Tórrida"] = {
402888,
402890,
402893,
402901,
402904,
402907,
402910,
402986,
406279,
},
["Sentinela de Pedra"] = {
402889,
},
["Efeito de Desaparecimento de Objeto do Jogo"] = {
402892,
469129,
470621,
},
["Maré Enchente Ígnea"] = {
402894,
},
["Teleporte para Fora da Câmara"] = {
402895,
},
["Maré Baixa Ígnea"] = {
402896,
},
["Fúria Ígnea"] = {
402897,
},
["Maré Vazante Ígnea"] = {
402898,
},
["Maré Alta Ígnea"] = {
402903,
},
["Causa Íntegra"] = {
402912,
402916,
},
["[DNT] 10.1 UG - Ch01 - D1 - Spot 1 (JSS)"] = {
402923,
},
["[DNT] 10.1 UG - Ch01 - D1 - Spot 2 (JSS)"] = {
402924,
},
["[DNT] 10.1 UG - Ch01 - D1 - Spot 3 (JSS)"] = {
402925,
},
["Pedra Imbuída de Tempestade"] = {
402928,
403087,
},
["Pedra do Trovão Ecoante"] = {
402929,
403094,
},
["Pedra Lambida de Chamas"] = {
402930,
403225,
},
["Pedra de Magma Furioso"] = {
402931,
403232,
403253,
404741,
},
["Pedra Fumegante Abrasadora"] = {
402932,
403257,
},
["[DNT] 10.1 UG - Ch01 - D1 - Sabellian Found (JSS)"] = {
402933,
},
["Pedra Vil Entrópica"] = {
402934,
},
["Pedra da Terra Indomável"] = {
402935,
403336,
},
["Pedra Obsidiana Brilhante"] = {
402936,
404941,
},
["Pedra de Ferro Rebrilhante"] = {
402938,
403376,
405001,
},
["Pedra Aquática Inundante"] = {
402939,
403381,
},
["Pedra de Gelo Congelante"] = {
402940,
403391,
},
["Pedra de Gelo Gélida"] = {
402941,
403392,
403393,
405273,
},
["Pedra de Vapor Emanante"] = {
402942,
403408,
405118,
},
["Pedra de Mana Faiscante"] = {
402943,
403503,
},
["Pedra de Mojo Rodopiante"] = {
402944,
403519,
403523,
},
["Pedra Arcana Murmurante"] = {
402947,
405206,
405209,
},
["Pedra Musical Harmônica"] = {
402948,
405236,
},
["Pedra de Espírito Selvagem"] = {
402949,
405235,
},
["Pedra da Morte Necromântica"] = {
402951,
405255,
405256,
},
["Pedra de Praga Pestilenta"] = {
402952,
405220,
405221,
405271,
},
["Pedra Pastel Obscura"] = {
402955,
405257,
},
["Pedra de Sangue Desejosa"] = {
402957,
404911,
405272,
},
["Pedra do Crepúsculo Profética"] = {
402959,
},
["Q06b - Quest Push"] = {
402960,
},
["[DNT] Play Onyxia RTC"] = {
402962,
},
["Catalisador de Tempestades"] = {
402963,
402965,
402967,
402970,
1291622,
1291677,
},
["Couraça Santificada"] = {
402964,
},
["[DNT] Emberthal Guardian Despawn"] = {
402978,
},
["[DNT] 10.1 UG - Ch01 - D1 - Reach Wrathion (JSS)"] = {
402980,
},
["Self-Delete [DNT]"] = {
402982,
},
["[DNT] End Quest"] = {
402990,
402991,
},
["Aprimorando"] = {
402993,
403239,
403240,
403241,
403279,
410840,
410842,
412882,
412894,
430161,
430163,
430165,
430166,
430167,
430169,
430566,
430735,
430736,
430741,
430810,
430858,
431792,
433679,
442451,
443227,
443228,
443229,
443230,
445891,
460277,
464036,
464123,
464228,
464230,
464234,
464236,
1224384,
1224599,
1224605,
1224640,
1225288,
1225290,
1233514,
1269527,
1269528,
1269529,
1269530,
1269531,
1298569,
1306138,
1306139,
1306140,
1306141,
1311021,
},
["[DNT] Dismount Windrider"] = {
403001,
},
["Ensopado Zaqali"] = {
403006,
403007,
},
["Campeão Abençoado"] = {
403010,
},
["Foco de Cristal"] = {
403011,
406518,
},
["Pesquisa Esquecida"] = {
403013,
403014,
403015,
},
["Ovos Rechonchudamente Recheados"] = {
403018,
},
["Evocar Pelomel"] = {
403019,
403022,
403058,
407457,
},
["Test Rock Wall Phase"] = {
403023,
},
["Cruzada Ardente"] = {
403026,
405289,
},
["Escudo Irrompente"] = {
403027,
403028,
},
["Corda do Bucaneiro"] = {
403031,
403035,
403037,
468799,
},
["Alívio do Cruzado"] = {
403042,
403044,
},
["Lança Imbuída"] = {
403048,
403051,
403056,
},
["Brynnsahce Ajudando!"] = {
403050,
403053,
403060,
403062,
407263,
},
["[DNT] Listening to Conversation"] = {
403052,
},
["Submissão à Corrupção"] = {
403057,
407048,
409453,
},
["Detonação Final"] = {
403061,
},
["Package Dropped - Kill Credit"] = {
403065,
},
["Forma de Dragão de Ebyssian"] = {
403068,
},
["Sapo Mecânico Dourado"] = {
403072,
},
["Martelo Quase Infundido"] = {
403079,
403080,
},
["[DNT] Summon Sprouting Trees"] = {
403083,
403085,
403086,
},
["[DNT] Clessington Encounter RP Kill Credit"] = {
403084,
},
["[DNT] 10.1 Ch 1 - Temp IGC"] = {
403089,
},
["[DNT] 10.1 - Ch 01 - IGC Ended"] = {
403091,
},
["Parada Aérea"] = {
403092,
403216,
403596,
},
["Recuperação no Ar"] = {
403093,
},
["Despawn Clones [DNT]"] = {
403104,
423101,
},
["Resíduo dos Éons"] = {
403106,
403255,
403486,
},
["Destruição Incandescente"] = {
403113,
},
["[DND] Summon Vehicle"] = {
403114,
},
["[DND] Teleport to Caldera Instantly"] = {
403116,
},
["[DNT] 10.1 UG - Ch01 - A2 - Speak with the Aspects"] = {
403119,
},
["Evocar Argali Áurico Esquivo"] = {
403121,
},
["Evocar Pelâmbar Frenético Esquivo"] = {
403122,
},
["Evocar Argali Esquivo"] = {
403123,
},
["[DNT] Test Sound Infinite Dragon Bolt"] = {
403124,
405018,
405019,
},
["Evocar Argali Ancião Esquivo"] = {
403125,
},
["(DNT) Kill Credit - Djaradin Forces Defeated"] = {
403126,
},
["Estandarte do Clã"] = {
403127,
},
["(DNT) Kill Credit - Dragon Nests Zone Inspected"] = {
403128,
},
["(DNT) Teleport to Dragon Nests"] = {
403129,
412077,
},
["[DND] Notify Player of Envoy Cooldown"] = {
403130,
},
["Amuleto Adornado do Combatente Obsidiano"] = {
403131,
},
["Sinete Adornado do Combatente Obsidiano"] = {
403132,
},
["Máscara Resiliente do Combatente Obsidiano"] = {
403133,
},
["Peito d'Armas Resiliente do Combatente Obsidiano"] = {
403134,
},
["Calçotes Resilientes do Combatente Obsidiano"] = {
403135,
},
["Ombreiras Resilientes do Combatente Obsidiano"] = {
403136,
},
["Luvas Resilientes do Combatente Obsidiano"] = {
403137,
},
["Botas Resilientes do Combatente Obsidiano"] = {
403138,
},
["Munhecas Resilientes do Combatente Obsidiano"] = {
403139,
},
["Cinto Resiliente do Combatente Obsidiano"] = {
403140,
},
["Capucho Adamantino do Combatente Obsidiano"] = {
403141,
},
["Malha de Anéis Adamantina do Combatente Obsidiano"] = {
403142,
},
["Perneiras Adamantinas do Combatente Obsidiano"] = {
403143,
},
["Palas Adamantinas do Combatente Obsidiano"] = {
403144,
},
["Manoplas Adamantinas do Combatente Obsidiano"] = {
403145,
},
["Botinas Adamantinas do Combatente Obsidiano"] = {
403146,
},
["Manilhas Adamantinas do Combatente Obsidiano"] = {
403147,
},
["Cinturão Adamantino do Combatente Obsidiano"] = {
403148,
},
["Manto de Selvatrama do Combatente Obsidiano"] = {
403149,
},
["Túnica de Selvatrama do Combatente Obsidiano"] = {
403150,
},
["Botinas de Selvatrama do Combatente Obsidiano"] = {
403151,
},
["Luvas de Selvatrama do Combatente Obsidiano"] = {
403152,
},
["Capuz de Selvatrama do Combatente Obsidiano"] = {
403153,
},
["Perneiras de Selvatrama do Combatente Obsidiano"] = {
403154,
},
["Ombreiras de Selvatrama do Combatente Obsidiano"] = {
403155,
},
["Faixa de Selvatrama do Combatente Obsidiano"] = {
403156,
},
["Embraces de Selvatrama do Combatente Obsidiano"] = {
403157,
},
["Guarda-braços de Dracônio do Combatente Obsidiano"] = {
403158,
},
["Peitoral de Dracônio do Combatente Obsidiano"] = {
403159,
},
["Manoplas de Dracônio do Combatente Obsidiano"] = {
403160,
},
["Grevas de Dracônio do Combatente Obsidiano"] = {
403161,
},
["Elmo de Dracônio do Combatente Obsidiano"] = {
403162,
},
["Brafoneiras de Dracônio do Combatente Obsidiano"] = {
403163,
},
["Escarpes de Dracônio do Combatente Obsidiano"] = {
403164,
},
["Cinta de Dracônio do Combatente Obsidiano"] = {
403165,
},
["Medalhão do Combatente Obsidiano"] = {
403166,
},
["Insígnia de Diligência do Combatente Obsidiano"] = {
403167,
},
["Emblema do Combatente Obsidiano"] = {
403168,
},
["Onda do Julgamento"] = {
403169,
},
["Investida Incontível"] = {
403170,
403171,
},
["Batida Profunda"] = {
403179,
},
["Water Phase Failure [DNT]"] = {
403180,
},
["Balde de Caracóis"] = {
403181,
},
["(DNT) Cancel Aura, End Client Scene"] = {
403182,
},
["[DNT] Cosmetic Aura: Shadowflame Ground Swirl 01"] = {
403183,
},
["[DNT] Cosmetic Aura: Shadowflame Ground Swirl 01 (2.00)"] = {
403184,
},
["[DNT] Create Clan Banner"] = {
403185,
},
["[DNT] Clear Clan and Set Frostwolf"] = {
403186,
},
["[DNT] Clear Clan and Set Warsong"] = {
403187,
},
["[DNT] Clear Clan and Set Blackrock"] = {
403188,
},
["[DNT] Clear Clan and Set Dragonmaw"] = {
403189,
},
["[DNT] Clear Clan and Set Bleeding Hollow"] = {
403190,
},
["[DNT] Clear Clan and Set Shattered Hand"] = {
403191,
},
["[DNT] Tar Pit"] = {
403198,
},
["Drones de Expulsão"] = {
403201,
},
["Transform - Invisible [DNT] TO DEPRECATE"] = {
403204,
},
["Lava Invasora"] = {
403206,
403229,
},
["Harmonizações Dracônicas"] = {
403208,
},
["Erodir Núcleo"] = {
403210,
},
["[DNT] Currency - DISABLED"] = {
403211,
},
["Moeda Extra"] = {
403220,
},
["[DNT] Remove Guest of Honor & Booterang & Fade Back"] = {
403226,
},
["[DNT] Transition to Feast Self"] = {
403227,
},
["Canalizar Energia Desconhecida"] = {
403234,
403236,
403237,
403238,
},
["Potencializado por Lava"] = {
403235,
},
["Abandon [DNT]"] = {
403242,
1232271,
1257083,
1284467,
1301773,
},
["Caixa de Ferramentas Autoguiada Volátil"] = {
403243,
},
["Aplicando Antídoto"] = {
403254,
},
["Explosão Residual"] = {
403259,
417480,
},
["Cristal Plano"] = {
403260,
403261,
403262,
403263,
},
["Harmonização Negra"] = {
403264,
403295,
},
["Harmonização Bronze"] = {
403265,
403296,
},
["Evocando Elemental"] = {
403268,
},
["[DNT] Summoning Elementals"] = {
403269,
},
["[DNT] Cover Spell"] = {
403271,
404828,
452184,
465430,
468729,
1225856,
},
["Brynnsahce Hold [DNT]"] = {
403274,
},
["Surto Desvinculado"] = {
403275,
},
["[DNT] Remove Aura Stack"] = {
403276,
},
["[DNT] 10.1 - Ch 01 - C1 - A - Start Boss RP"] = {
403278,
},
["Scenario Transition - 1 - Teleport"] = {
403280,
},
["[DNT] Summon Stone"] = {
403281,
},
["Carregar Pedregulho"] = {
403282,
409394,
},
["[DNT] Check Pet"] = {
403286,
403935,
411669,
411670,
411671,
411672,
411673,
411674,
411675,
411676,
411677,
411678,
411680,
411681,
411682,
},
["[DNT] Summon Fissure"] = {
403290,
},
["[DNT] Cancel Aura Nest Time"] = {
403291,
421870,
},
["[DNT] 10.1 UG - Ch01 - S1 - Battle RP Start"] = {
403293,
407137,
},
["Summon Monster [DNT]"] = {
403294,
424697,
424703,
1240255,
},
["Restaurar Brasão de Dragonetinho"] = {
403297,
},
["Troca de Cupom"] = {
403298,
},
["Magma Entrópico"] = {
403311,
},
["Restaurar Brasão da Chama Sombria de Draco"] = {
403313,
},
["Restaurar Brasão da Chama Sombria da Serpe"] = {
403315,
},
["[DNT] 10.1 UG - Ch01 - C3 - A - Earth Key"] = {
403317,
},
["Recuperar Brasão da Chama Sombria do Aspecto"] = {
403318,
},
["[DNT] 10.1 UG - Ch01 - C3 - A - Fire Key"] = {
403320,
},
["Fumaça Caótica"] = {
403321,
},
["Asas da Extinção"] = {
403326,
403655,
},
["[DNT] 10.1 UG - Ch01 - C3 - C - Grand Fire Portal Destroyed"] = {
403330,
},
["S1 - Step Completed - Kill Credit"] = {
403331,
},
["[DNT] 10.1 UG - Ch01 - C4 - A - Earth Pylon Destroyed"] = {
403334,
},
["[DNT] 10.1 UG - Ch01 - C4 - B - Fire Pylon Destroyed"] = {
403335,
},
["[DNT] 10.1 - Ch 01 - C5 - A - Start Boss Fight RP"] = {
403337,
},
["Cena da Conversa de RP da Entrada de Aberrus 2"] = {
403340,
},
["[DNT] Inside Northshire Abbey (for barrier vis)"] = {
403341,
},
["Play RTC: Sarkareth [DNT]"] = {
403342,
},
["[DNT] Snail Speed!"] = {
403346,
},
["Chamado ao Caos de Neltharion"] = {
403366,
},
["Chamado à Dominância de Neltharion"] = {
403368,
},
["Dragon transform swirly, blue [DNT]"] = {
403370,
},
["[DNT] Update Phases and Despawn Clones"] = {
403375,
},
["Chamado à Dominância"] = {
403380,
408485,
},
["Chamado ao Sofrimento de Neltharion"] = {
403385,
},
["Chamado ao Sofrimento"] = {
403386,
408469,
},
["Bandagens, Bandagens, Bandagens"] = {
403390,
},
["[DNT] Get Flower"] = {
403394,
},
["Sova de Ariok"] = {
403395,
},
["Coleta de Pergaminhos"] = {
403400,
403407,
},
["Ácido!"] = {
403401,
403411,
411804,
},
["Básica!"] = {
403402,
403410,
},
["Teleporte Disperso"] = {
403406,
},
["Cena da Conversa de RP da Entrada de Aberrus 3"] = {
403409,
},
["Poder Superincrível"] = {
403414,
},
["[DNT] All Terrain Snail Area Trigger"] = {
403420,
},
["Conduíte Vivo"] = {
403432,
405447,
},
["Pirate Time [DNT]"] = {
403438,
},
["[DNT]Elimination Protocol"] = {
403440,
},
["Barreira Focalizada"] = {
403441,
},
["[DNT] Ping Snail"] = {
403444,
},
["[DNT] Quest Push - D1"] = {
403447,
},
["Visgo Experimental"] = {
403449,
403682,
},
["Fofoca"] = {
403451,
},
["Erupção Catastrófica"] = {
403453,
408358,
408359,
411841,
},
["[DNT] Heritage Ceremony"] = {
403454,
403648,
},
["Cristais de Fuga"] = {
403455,
403457,
403458,
404194,
411793,
412522,
},
["Caos Coalescente"] = {
403459,
403499,
403559,
409403,
},
["Bênção Forjada a Luz"] = {
403460,
403479,
406468,
407467,
},
["[DNT] Snail Up"] = {
403461,
},
["[DNT] Ping Emberthal 1"] = {
403463,
},
["Pulverização Primordial"] = {
403464,
},
["[DNT] Ping Emberthal 2"] = {
403465,
},
["[DNT] Ping Emberthal 3"] = {
403466,
},
["[DNT] Ping Emberthal 4"] = {
403468,
},
["Percepção de Nasz'uro"] = {
403477,
403500,
403508,
405061,
405065,
411298,
},
["Olfato Mestre de Pelomel"] = {
403482,
403485,
},
["Elemêntio Instável"] = {
403483,
},
["Formação Astral"] = {
403484,
403490,
403493,
403496,
403497,
403510,
403527,
403623,
406974,
},
["Determinação Inabalável de Hraxiano"] = {
403491,
},
["Aura: Use Grinding Wheel [DNT]"] = {
403494,
},
["Ascensão Cósmica"] = {
403505,
403507,
403741,
403766,
403769,
403771,
403800,
403807,
403820,
403822,
403825,
461904,
461910,
},
["Fervor do Zelote"] = {
403509,
403512,
},
["Eternidade Expurgante"] = {
403513,
403618,
403625,
403626,
404205,
405591,
406538,
},
["Invisibilidade da Tirolesa"] = {
403514,
},
["Erupção Astral"] = {
403515,
},
["Abraço da Inexistência"] = {
403517,
403520,
403522,
403524,
403525,
403526,
405340,
},
["Batida Calcinante"] = {
403536,
405819,
405821,
405822,
405854,
405902,
406162,
406164,
406186,
406273,
407642,
408684,
408691,
411377,
467223,
1213692,
1213696,
},
["Cartão Perfurado Prismático"] = {
403541,
},
["Siphon [DNT]"] = {
403544,
406458,
},
["Chama Anciã"] = {
403545,
408821,
},
["Fúria do Dragão, o Descanso de Tarecgosa"] = {
403552,
},
["Repouso Lazúli"] = {
403553,
},
["Iniciar Ritual"] = {
403555,
405072,
405146,
405198,
405199,
406429,
408144,
408157,
408379,
408962,
412311,
427572,
},
["Maintain Summon: Emberthal [DNT]"] = {
403557,
407448,
},
["Aura: Emberthal in Trigger [DNT]"] = {
403558,
},
["Carregar Pedra Rúnica"] = {
403563,
},
["Elementais Sinalizadores"] = {
403565,
},
["Liberação Pírica"] = {
403566,
},
["Armadilhas de Estase"] = {
403567,
403568,
403569,
},
["Muralhas de Fogo do Inferno"] = {
403571,
403574,
403989,
},
["Confinamento Total"] = {
403576,
403577,
403580,
},
["[DNT] Return to Aberrus"] = {
403582,
},
["Spawn Tracking Test - Despawn Summons (ICR)"] = {
403590,
},
["Fantasia"] = {
403597,
},
["Traje Nobre"] = {
403599,
},
["Fantasia de Aventureiro"] = {
403609,
},
["Pegando Glifos"] = {
403610,
},
["Preparar Caldeirão de Frascos Dracônico"] = {
403613,
406000,
406001,
},
["Fantasia de Faz-tudo"] = {
403614,
},
["Evocar Azshara de Corda"] = {
403615,
403635,
},
["Janela de Construção: Caldeirão de Frascos Dracônico"] = {
403616,
},
["Magia Sombria de Bebericalma"] = {
403620,
403624,
},
["Fantasia de Vanguardista"] = {
403621,
},
["Fantasia de Sobrevivencialista"] = {
403622,
},
["Fantasia de Retalhador"] = {
403627,
},
["Sopro Eônico"] = {
403631,
403755,
403758,
409632,
409990,
442204,
},
["Fantasia de Pestígero"] = {
403633,
},
["Magia Espiritual de Bebericalma"] = {
403637,
},
["Magia da Ferocidade de Bebericalma"] = {
403638,
},
["[DNT] Kalecgos Casting"] = {
403639,
},
["Create Phial of Tepid Versatility Q1 (DNT)"] = {
403640,
},
["Create Phial of the Eye in the Storm Q1 (DNT)"] = {
403641,
},
["Create Phial of Still Air Q1 (DNT)"] = {
403642,
},
["Create Phial of Icy Preservation Q1 (DNT)"] = {
403643,
},
["Create Iced Phial of Corrupting Rage Q1 (DNT)"] = {
403645,
},
["Wounded Tauren [DNT]"] = {
403646,
},
["[DNT] Scenario Transition - Temp RTC"] = {
403647,
},
["Scenario Transition - 3 - Credit"] = {
403649,
},
["Create Phial of Charged Isolation Q1 (DNT)"] = {
403651,
},
["[DNT] Ceremony Flag Tracking Quest"] = {
403652,
},
["Idioma: Couro da Neve"] = {
403660,
404600,
},
["Conhecimento: Couro da Neve"] = {
403661,
},
["[DNT] Cancel Heritage Ceremony"] = {
403663,
},
["Pisada Subjugante"] = {
403671,
405105,
410199,
},
["Create Phial of Static Empowerment Q1 (DNT)"] = {
403672,
},
["Create Phial of Glacial Fury Q1 (DNT)"] = {
403673,
},
["Misturador de Matéria"] = {
403676,
403691,
404076,
},
["Sombra Avassaladora"] = {
403684,
403690,
403723,
403737,
},
["Celeridade da Luz"] = {
403698,
},
["Player Choice: Envoy Quests [DNT]"] = {
403700,
},
["Choose Dragonscale Expedition [DND]"] = {
403701,
},
["Choose Iskaara Tuskarr [DND]"] = {
403702,
},
["Choose Maruuk Centaur [DND]"] = {
403703,
},
["Choose Valdrakken Accord [DND]"] = {
403704,
},
["Sarkareth"] = {
403707,
408480,
410521,
410522,
410527,
412548,
412558,
},
["[DNT] Start Public or Private Conversation 1"] = {
403708,
},
["Barragem de Arremesso"] = {
403709,
403710,
403722,
405022,
405422,
405425,
405482,
405483,
405485,
405486,
405497,
411997,
},
["A Rainha Escarlate"] = {
403711,
403712,
},
["Apresentamos"] = {
403714,
},
["[DNT] My Conversation 1 was public!"] = {
403715,
},
["[DNT] CANCEL:  My Conversation 1 was public!"] = {
403716,
},
["Suporte de Sabellian"] = {
403717,
403719,
403720,
},
["[DNT] Start Public or Private Conversation 2"] = {
403721,
},
["Proteção da Revoada Ébano"] = {
403726,
},
["Ceifa à Esquerda"] = {
403731,
405228,
},
["A Dama dos Sonhos"] = {
403732,
403733,
},
["Força de Wrathion"] = {
403735,
403736,
403738,
},
["Rugido Incendiante"] = {
403740,
403747,
404975,
409853,
409854,
413546,
},
["[DNT] 10.1 UG - Ch01 - C1 - C - Grand Earth Portal Destroyed"] = {
403742,
},
["KCtP: Brave 1 Saved [DNT]"] = {
403744,
},
["Lâmina da Justiça Aprimorada"] = {
403745,
},
["Meteoro Flamejante"] = {
403748,
404732,
407253,
},
["Destruir Pilar da Terra"] = {
403750,
403764,
},
["Destruir Brinquedo"] = {
403751,
},
["Carregando Coração da Terra"] = {
403754,
},
["Destruir Míssil de Brinquedo"] = {
403757,
},
["Destruir Pilar de Fogo"] = {
403759,
403763,
},
["KCtP: Brave 2 Saved [DNT]"] = {
403761,
},
["Carregando Coração de Fogo"] = {
403762,
},
["Void Blossom - Test FX Max A"] = {
403768,
},
["O Atemporal"] = {
403770,
403773,
},
["Emanações Ácidas"] = {
403776,
},
["Darkmoon Deck Dance - Passive Aura (DNT)"] = {
403777,
},
["Emanações Básicas"] = {
403780,
},
["Pluma Incendiada"] = {
403786,
},
["Revés Cruel"] = {
403790,
},
["Ceifa à Direita"] = {
403794,
405230,
},
["Step 1D - Ending Conversation"] = {
403797,
},
["Step 2C - Ending Conversation - Boss"] = {
403798,
},
["KCtP: Brave 3 Saved [DNT]"] = {
403799,
},
["Step 3A - Fire Key Conversation"] = {
403802,
},
["Step 3C - Fire Portalkeeper Slain Conversation"] = {
403803,
},
["[DNT] Mining Boss Spawn Spell"] = {
403804,
},
["[PH] Conflagration"] = {
403806,
405952,
405954,
},
["Step 3B - Earth Key Acquired Conversation"] = {
403809,
},
["Começar Pesquisa!"] = {
403811,
},
["Step 4 - First Pylon Destroyed Conversation"] = {
403812,
},
["Arrume Tudo!"] = {
403813,
},
["Step 4C - Barrier Down Conversation"] = {
403817,
},
["Lâmina da Vingança"] = {
403826,
},
["Pisão Sombrio Enlouquecedor"] = {
403827,
},
["Step 5A - Boss Arena Entered Conversation"] = {
403829,
},
["Poder Sorvido"] = {
403838,
},
["[DNT] 10.1 UG - Ch01 - C4 - C1 - Pylons Destroyed"] = {
403849,
},
["[DNT] Fishing Boss Spawn Spell"] = {
403854,
},
["Breu Fulgurante"] = {
403855,
403856,
403857,
},
["Kill Credit: Ch05 Q05 End [DNT]"] = {
403865,
},
["Facilmente Assustável"] = {
403878,
403880,
403881,
411983,
},
["[DNT] Call Climbers at all Locations"] = {
403882,
},
["Taivan ao Resgate"] = {
403886,
403887,
403888,
},
["[DNT] Lap Marker Kill Credit"] = {
403889,
},
["Difusão Tóxica"] = {
403890,
403893,
},
["Mais Problemas!"] = {
403891,
403897,
403902,
404153,
},
["[DNT] Track Markers"] = {
403896,
},
["Cindir Realidade"] = {
403903,
403908,
403964,
407936,
},
["Napalm Garranegra"] = {
403906,
403907,
},
["(DNT) Play RTC"] = {
403909,
442339,
},
["Tempo em Declínio"] = {
403910,
405672,
},
["[DNT] Enchanting Boss Spawn Spell"] = {
403911,
},
["Tempo em Aceleração"] = {
403912,
405671,
},
["Absorvendo Lembranças Temporais"] = {
403913,
},
["Minerar Veio de Ouro"] = {
403914,
404003,
},
["[DNT] Arcane Missile Spawn"] = {
403915,
},
["Cosmetic - Fire + Smoke Trail"] = {
403916,
468393,
},
["Skip Scene (DNT)"] = {
403917,
},
["Lembrança Transmitida"] = {
403923,
},
["Titan Vault Personal Phase 1"] = {
403928,
},
["Ciclone Virulento"] = {
403940,
403947,
403948,
404317,
1309415,
1309416,
},
["Foco Galvânico"] = {
403941,
403943,
403950,
403959,
403974,
404004,
},
["Concentração Profunda"] = {
403949,
},
["[DNT] Leatherworking Boss Spawn Spell"] = {
403953,
},
["Martelo e Bigorna"] = {
403955,
433717,
433718,
433722,
1271674,
},
["Powering Shield [DNT]"] = {
403957,
},
["Cata-ouro"] = {
403958,
},
["Segurando Runa da Terra"] = {
403961,
403969,
403972,
403980,
},
["Ampola Alquímica"] = {
403965,
403990,
404020,
},
["Despertar dos Maré-férrea"] = {
403966,
403967,
},
["Ira do Inquisidor"] = {
403975,
403976,
},
["Fragmento Mental"] = {
403979,
403983,
403984,
403987,
403997,
},
["Galvanic Focus [DNT]"] = {
403981,
403985,
404024,
},
["[DNT] Summon Wrathion (Inside Aberrus)"] = {
403982,
},
["[DNT] Summon Sabellian (Inside Aberrus)"] = {
403986,
},
["[DNT] Wrathion"] = {
403991,
},
["[DNT] Sabellian"] = {
403994,
},
["Shield [DNT]"] = {
403995,
},
["Comida de Fogueira de Acampamento"] = {
403996,
},
["Step 1C - Portal Destroy Clue Conversation"] = {
403998,
},
["Fuga do Tanque"] = {
403999,
404006,
404025,
404031,
404032,
409184,
413030,
413088,
413255,
413256,
},
["[DNT] Tailoring Boss Spawn Spell"] = {
404001,
},
["Step 1C - Portal Destroy Clue Conversation Cancel"] = {
404005,
},
["Perdido no Espaço"] = {
404008,
},
["[DNT] Summon Scared Whelp"] = {
404009,
},
["(DNT) Start Conversation (Ignax)"] = {
404011,
1223257,
},
["Petisco de Dragonete Rubi"] = {
404012,
},
["Check Artifacts [DNT]"] = {
404013,
},
["Evocar Aberrações"] = {
404016,
},
["Bakar de Pelo Preto"] = {
404018,
},
["Virada da Maré"] = {
404019,
404072,
},
["Segurando Runa de Fogo"] = {
404026,
404028,
404029,
404030,
},
["Yellow Beam [DNT]"] = {
404034,
},
["Aniquilação Umbrática"] = {
404038,
404045,
404068,
405433,
405434,
405436,
},
["Green Beam [DNT]"] = {
404041,
},
["Start Niffen Cave Dive Tutorial [DNT]"] = {
404044,
},
["Martelos Abençoados"] = {
404047,
404139,
404140,
410640,
},
["Matar Guarda-portal Cindra"] = {
404049,
},
["[DNT] Spear Throw Random Location"] = {
404050,
},
["Segurando Chave do Fogo"] = {
404052,
404053,
404054,
},
["(DNT) Bomb Countdown"] = {
404058,
},
["Segurando Estilhaço de Guarda-portal do Fogo"] = {
404061,
404339,
},
["Segurando Chave da Terra"] = {
404064,
404065,
404066,
},
["Matar Guarda-portal Pedrani"] = {
404067,
},
["(DNT) Kill Credit - Djaradin Ballista Destroyed"] = {
404069,
},
["[DNT] Skinning Boss Spawn Spell"] = {
404071,
},
["[DNT] Drakonid Vat Spawn Slimes Ping"] = {
404073,
},
["Bênção da Tempestade e do Fogo"] = {
404074,
},
["Tanque Rompido"] = {
404075,
404082,
},
["[DNT] Blacksmithing Boss Spawn Spell"] = {
404077,
},
["Bênção do Gelo e da Terra"] = {
404078,
},
["Gerar Experimento Fracassado"] = {
404084,
404085,
},
["[DNT] End Scenario Transition - Kill Credit"] = {
404086,
},
["[DNT] Scenario Transition - Teleport"] = {
404087,
411845,
412587,
418541,
418542,
},
["Q05 - Finalizar Cenário RTC"] = {
404088,
},
["Pescoço de Piranha de Mil-mordidas"] = {
404089,
404113,
},
["Gurjão de Peixão"] = {
404090,
404114,
},
["Óleo de Fígado de Skrog"] = {
404091,
404115,
},
["Pó de Peixe \"Multiuso\" de Norukk"] = {
404092,
404116,
},
["Pasta de Cavala Fermentada"] = {
404093,
404117,
},
["Tinta de Lula das Profundezas"] = {
404094,
404118,
},
["Carne-seca de Caranguejo da Ilha"] = {
404095,
404119,
},
["Olho de Robalo"] = {
404096,
404120,
},
["Brúfalo aos Sete Temperos"] = {
404097,
404121,
},
["Argali Chama de Dragão"] = {
404098,
404122,
},
["Costela de Mamute Triplamente Torrada"] = {
404099,
404123,
},
["Pato \"Vulcão\""] = {
404100,
404124,
},
["Frutaverde"] = {
404101,
404125,
},
["Fruto do Dragão Fresco"] = {
404102,
404126,
},
["Baga Suculenta"] = {
404103,
404127,
},
["Lanceoada Calafrio Seca"] = {
404104,
404128,
},
["Batata Ohn'ahrana Deliciosa"] = {
404105,
404129,
},
["Massa Folhada"] = {
404106,
404130,
},
["Cacau em Pó Thaldrasziano Amargo"] = {
404107,
404131,
},
["Mistura de Quatro-queijos"] = {
404108,
404132,
},
["Rações: Escondidinho de Escorpídeo"] = {
404109,
404133,
},
["Rações: Ensopado de Marisco Inframina"] = {
404110,
404134,
},
["Rações: Ensopado de Cerro Oeste"] = {
404111,
404135,
},
["Rações: Chili Bafo de Dragão"] = {
404112,
404136,
},
["Cronodesvanecido"] = {
404141,
405478,
405696,
},
["Cronodesvanecimento"] = {
404142,
404193,
405448,
},
["Lança Removida"] = {
404145,
},
["[DNT] Rescue Aura Stack - Remove Single"] = {
404146,
},
["[DNT] Rescue Aura Stack"] = {
404147,
404150,
404151,
404174,
404175,
},
["[DNT] Rescue Obstacle Removed - Triple"] = {
404148,
},
["[DNT] Rescue Aura Stack - Rescued"] = {
404149,
},
["[DNT] Rescue Aura Stack - Remove Double"] = {
404155,
},
["[DNT] Rescue Aura Stack - Remove Triple"] = {
404156,
},
["Potencializar Artefato"] = {
404158,
404254,
},
["Void Missile (DNT)"] = {
404160,
},
["Step 2 complete (DNT)"] = {
404162,
},
["[DNT] Remove Object"] = {
404165,
},
["Carroça Removida"] = {
404166,
405094,
},
["[DNT] Rescue Obstacle Removed - Double"] = {
404168,
},
["Desaparecimento Caótico"] = {
404169,
},
["[DNT] Rescue Obstacle Removed - Single"] = {
404170,
},
["Wagon Removed - No Stack Removal"] = {
404177,
},
["Evocação Estática"] = {
404178,
404186,
},
["10.1 - Ch01 - B1 - Abandon Spell"] = {
404179,
},
["10.1 - Ch01 - B1 - Abandon Spell, Resets"] = {
404180,
},
["Black Dragon Missile (DNT)"] = {
404181,
},
["[DNT] 10.1 UG - Ch01 - B1 - Rescued Centaur"] = {
404182,
},
["Rasante no Solo"] = {
404183,
404184,
405280,
},
["Earth Beam [DNT]"] = {
404185,
409699,
},
["Lava Beam [DNT]"] = {
404187,
409701,
},
["Uivo do Litopele"] = {
404189,
},
["Desafio ao Destino"] = {
404195,
404196,
404197,
404240,
404381,
},
["[DNT] Inscription Boss Spawn Spell"] = {
404198,
},
["B-b-bombas! Na Minha Mochila?!"] = {
404201,
},
["[DNT] Herbalism Boss Spawn Spell"] = {
404202,
},
["Propulsão Iônica"] = {
404209,
},
["[DNT] D2 - Neltharian Relic 03 Conversation"] = {
404212,
},
["Tormenta Mágica"] = {
404216,
404266,
404619,
},
["Fratura do Caos"] = {
404218,
404246,
410642,
410648,
410650,
410698,
410700,
410701,
410703,
410704,
1296447,
1296455,
1296456,
},
["Julgamento Irrogado"] = {
404222,
},
["Gravação de Neltharion"] = {
404225,
404228,
404230,
},
["Pose (DNT)"] = {
404227,
},
["Cancel Pose (DNT)"] = {
404229,
},
["Lâminas à Sombra"] = {
404233,
},
["Elemental Start-up [DNT]"] = {
404234,
},
["[DNT] Crash Site"] = {
404236,
},
["Step 4 complete (DNT)"] = {
404242,
},
["Bênção da Terra"] = {
404243,
},
["[DNT] 10.1 Ch01 - D5 - ITN - Teleport"] = {
404244,
},
["[DNT] 10.1 Ch01 - D5 - ITN - Temp RTC"] = {
404245,
},
["Powering Shield 2 [DNT]"] = {
404247,
},
["[DNT] Engineering Boss Cosmetic Aura"] = {
404250,
},
["Puxada"] = {
404256,
404257,
404258,
},
["Ninhada Escorchante"] = {
404259,
404267,
404279,
404282,
404284,
404298,
},
["Pacote Lançado"] = {
404261,
404262,
404263,
404264,
407259,
407260,
407261,
407262,
409024,
},
["[DNT] Engineering Boss Spawn Spell"] = {
404268,
},
["Cosmetic - Stun (no Head Swirl) Self"] = {
404281,
},
["Squishable [DNT]"] = {
404285,
404287,
},
["[DNT] Kill Credit - Tell Ebyssian What Happened"] = {
404286,
},
["Pressão Infinita"] = {
404288,
407496,
},
["Wearing Goggles [DNT]"] = {
404289,
},
["E1 - Tell Ebyssian What Really Happened - Kill Credit"] = {
404290,
},
["[DNT] Alchemy Boss Spawn Spell"] = {
404291,
},
["Sussurros Afogados"] = {
404293,
404294,
404297,
404305,
404393,
404394,
404395,
},
["Alcance Interior"] = {
404295,
},
["Técnica da Mão Infinita"] = {
404296,
410239,
},
["Visgo Dissolvente"] = {
404299,
404664,
},
["Hackeável"] = {
404302,
404304,
},
["Juízo Divino"] = {
404306,
406975,
406983,
1306161,
1306162,
1306923,
1310461,
},
["[DNT] Cooking Boss Spawn Spell"] = {
404309,
},
["Remoção da Carne"] = {
404314,
},
["Essência Temporal"] = {
404315,
406523,
406528,
},
["[DNT] Jewelcrafting Boss Spawn Spell"] = {
404321,
},
["[DNT] Wall Crash"] = {
404323,
},
["Despawn Summons [DNT]"] = {
404324,
},
["S1 - Battle RP Starts, Companions Conversation"] = {
404325,
},
["Arremessar Runa da Terra"] = {
404326,
},
["Arremessar Runa de Fogo"] = {
404327,
},
["Segurando Pedaço de Terra"] = {
404328,
404329,
404330,
},
["Step 1D - Ending Conversation - Boss"] = {
404331,
},
["Step 2A - Pylon Clue Conversation"] = {
404332,
},
["Segurando Pedaço de Fogo"] = {
404333,
404334,
404335,
},
["(DNT) Explosion and Knockback"] = {
404336,
},
["(DNT) Explosion Trigger 01"] = {
404340,
},
["Segurando Estilhaço do Guarda-portal da Terra"] = {
404341,
404342,
},
["Abandon RP Conversation [DNT]"] = {
404343,
405758,
},
["(DNT) Explosion 02, Kill Credit"] = {
404355,
},
["(DNT) Explosion Trigger 02"] = {
404356,
},
["Prece Guiada"] = {
404357,
},
["Pegar a Gema"] = {
404359,
404699,
406939,
},
["Tremelique Mais Perto"] = {
404360,
},
["Distância Muito Grande"] = {
404361,
},
["Pegar Gema"] = {
404362,
404397,
404700,
406938,
},
["Ampulheta Vazia"] = {
404369,
},
["Interface de Feitiço de Visgo"] = {
404370,
404698,
},
["(DNT) Explosion 03, Kill Credit"] = {
404374,
},
["(DNT) Explosion 04, Kill Credit"] = {
404375,
},
["(DNT) Explosion 05, Kill Credit"] = {
404376,
},
["(DNT) Explosion Trigger 03"] = {
404378,
},
["(DNT) Explosion Trigger 04"] = {
404379,
},
["(DNT) Explosion Trigger 05"] = {
404380,
},
["Ajuda Zaqali"] = {
404382,
408567,
410207,
411767,
412818,
412820,
},
["Flor Desolada"] = {
404384,
404403,
404405,
404417,
404422,
404425,
411030,
},
["(DNT) Cancel Aura - B-b-bombs! In My Backpack?!"] = {
404386,
},
["Costumer"] = {
404387,
},
["Eclosão Explosiva"] = {
404388,
},
["Arpão dos Caçadores"] = {
404389,
},
["Free Kidnapped Niffen [DNT]"] = {
404391,
},
["Sangue de Assombração"] = {
404407,
404424,
404783,
404784,
404789,
404793,
407488,
408132,
408133,
},
["S1 - Start/Player Load In Conversation"] = {
404410,
},
["Investigate Rubble [DNT]"] = {
404413,
},
["Feitiços Aleatórios"] = {
404421,
},
["[DNT] 10FX Earth Energy Sphere"] = {
404432,
},
["[DNT] 10.1 UG - Ch01 - C1 - C - Grand Earth Portal Down - Bouldani Ping"] = {
404434,
},
["Luz da Justiça"] = {
404436,
},
["[DNT] Teleport to Lower Platform"] = {
404438,
},
["Sair do Visgo"] = {
404441,
404447,
},
["[DNT] 10.1 UG - Ch01 - C2 - B - Grand Fire Portal Down - Cimbra Ping"] = {
404444,
},
["Onda de Calor Escorchante"] = {
404445,
404448,
},
["Pilar da Restauração"] = {
404446,
407747,
},
["Disfarce de Aroma"] = {
404450,
404495,
},
["[DNT] Starter Pirate Gear"] = {
404455,
},
["Sopro Abissal"] = {
404456,
404458,
404474,
404499,
410243,
},
["Shrink into Vial [DNT]"] = {
404457,
404484,
},
["Arma Básica"] = {
404459,
},
["Almofada de Perguntas"] = {
404460,
404462,
},
["S1 - Discuss The Plan Conversation"] = {
404463,
},
["Estilo de Voo: Pilotagem Aérea"] = {
404464,
},
["Tentar Pegar"] = {
404466,
404649,
404662,
},
["Estilo de Voo: Estável"] = {
404468,
},
["Rajada Espiralante"] = {
404470,
404473,
404477,
404479,
404481,
404483,
404487,
404488,
404490,
404491,
404492,
404493,
404494,
},
["Mudança de Estilo de Luta"] = {
404471,
},
["Pesquisa de Campo Hostil"] = {
404475,
},
["Spawn Ghosts [DNT]"] = {
404476,
404625,
},
["Step 1C - Grand Earth Portal Destroy Clue Conversation Cancel"] = {
404478,
},
["[DNT] Cancel Summon Water Elemental Aura"] = {
404485,
},
["[DNT] Move Wrathion to Endpoint"] = {
404489,
},
["Drop Crystal [DNT]"] = {
404497,
},
["Combina-runas Safira"] = {
404498,
},
["Drop Crystal Aura [DNT]"] = {
404500,
},
["Recordação Vazia"] = {
404505,
404689,
},
["Vislumbre da Anulação"] = {
404507,
404691,
},
["Banho de Cristal"] = {
404509,
},
["Removendo Imagem"] = {
404510,
411047,
},
["Revogar Aroma de Farim"] = {
404511,
},
["Ira do Grão-lorde"] = {
404512,
},
["Pedras Primordiais"] = {
404518,
404861,
404864,
404865,
404866,
404867,
404868,
404869,
404870,
404871,
404872,
404873,
404874,
404875,
404876,
404877,
404878,
404879,
404880,
404881,
404882,
404883,
404884,
404885,
},
["Drop Rock  - Knockback  [DNT]"] = {
404524,
},
["Drop Rock [DNT]"] = {
404525,
},
["[DNT] Ground Shake"] = {
404527,
},
["Clarão Sombrio"] = {
404528,
},
["[DNT] Carry basket"] = {
404531,
},
["[DNT] Tyr Silver Hand"] = {
404532,
},
["Armadilha Eruptiva"] = {
404534,
404536,
404537,
404765,
404771,
},
["[DNT] Throw Crystal"] = {
404535,
},
["[DNT] Ping Rebel"] = {
404538,
},
["Águas Ressoantes"] = {
404539,
},
["Golpes Cruzadistas"] = {
404542,
406833,
406834,
408385,
1226662,
1307499,
},
["Fragmentos do Tempo"] = {
404544,
404650,
405431,
},
["Sobrecarga Elemental"] = {
404546,
},
["[DNT] Overcharged Squirrel Explosion"] = {
404549,
},
["Fragmentos de Aço Infernal"] = {
404553,
404593,
404595,
},
["Tracking Quest to Send Mailer [DNT]"] = {
404556,
},
["Combina-runas Musical"] = {
404559,
407945,
},
["Afunda-barcos"] = {
404562,
},
["Recipe Rat Escape Attempt (DNT)"] = {
404569,
404571,
404599,
407367,
407368,
407370,
},
["Carne-seca Questionável"] = {
404578,
},
["Create Jerky [DNT]"] = {
404580,
},
["Negociar"] = {
404583,
},
["Contraexplosão"] = {
404585,
410876,
},
["Pisão Tempestuoso"] = {
404586,
404601,
404624,
},
["[DNT] Snowball Animation Controller Aura"] = {
404590,
},
["Combinar Recortes de Receita"] = {
404592,
407373,
},
["[DNT] Snowball Animation - Freeze"] = {
404596,
},
["[DNT] Snowball Animation - Rotate"] = {
404597,
},
["Play RTC: 10.1 - Campaign - C2 - RTC A (YGR) [DNT]"] = {
404598,
},
["Play RTC: 10.1 - Campaign - C2 - RTC B (YGR) [DNT]"] = {
404602,
},
["Play RTC: 10.1 - Campaign - C2 - RTC C (YGR) [DNT]"] = {
404608,
},
["[DNT] Specimen Tank Breakout Spawns"] = {
404609,
},
["Equipamento de Rato de Receita"] = {
404614,
},
["Pedra Impenetrável"] = {
404615,
404631,
},
["Vitalidade Enfraquecida"] = {
404616,
},
["[DNT] Snowball - Critter Ride Vehicle"] = {
404618,
},
["Spawn Guard [DNT]"] = {
404623,
},
["Ciclone Fatiante"] = {
404626,
404627,
404629,
404630,
},
["Elemental do Vento"] = {
404628,
},
["Energização de Chama Sombria"] = {
404632,
406719,
},
["[DNT] Move Sabellian to Endpoint"] = {
404633,
},
["[DNT] Wrathion Jump"] = {
404635,
},
["Ventania Explosiva"] = {
404639,
},
["Saquear Metalizado, Externo"] = {
404641,
},
["Sifonar Poder Elemental"] = {
404642,
404696,
},
["Poder de Gholna"] = {
404645,
},
["Soco de Máquina"] = {
404648,
404659,
404665,
404678,
},
["Todo o Leme a Bombordo"] = {
404653,
404654,
404675,
},
["[DNT] Cancel Pull Aura"] = {
404656,
},
["[DNT] Sabellian Jump"] = {
404668,
},
["Desenrolar Metalizado de Prata"] = {
404670,
},
["Bomba de Fumaça de Effervesta"] = {
404671,
},
["Pegar Andorinha"] = {
404674,
},
["Poder de Vakan"] = {
404676,
},
["Combinar Visgo"] = {
404680,
},
["[DNT] Ride Serpent Drake"] = {
404682,
},
["Quest Hand in [DNT]"] = {
404684,
},
["[DNT] Cheat to Phase 2"] = {
404686,
},
["Contra-explosão"] = {
404687,
},
["[DNT] Kid hold sled"] = {
404693,
},
["(DNT) Start Conversation (To Dragon Nests)"] = {
404701,
},
["Chamar Mascote Maculada pelo Caos"] = {
404706,
},
["[DNT] Void Cosmetics"] = {
404714,
},
["Ebyssian Cleanup - Wrathion [DNT]"] = {
404716,
},
["Chama Mascote Tocada pela Raiva"] = {
404717,
},
["[DNT] Rage Cosmetics"] = {
404718,
},
["[DNT] Squirrel Missile"] = {
404719,
},
["Ebyssian Cleanup - Sabellian [DNT]"] = {
404720,
},
["Chama Evocada"] = {
404723,
},
["Knockback + 1 sec stun Self  [DNT]"] = {
404725,
},
["Ataques Lazúli"] = {
404726,
},
["Dracthyr Bully Name Override [DNT]"] = {
404729,
},
["[DND] Forbidden Racing: Reach North Complete Credit"] = {
404730,
},
["[DND] Forbidden Racing: Reach 01 Complete Credit"] = {
404731,
},
["Corrente Súbita"] = {
404737,
405215,
406025,
407255,
407256,
},
["Salva Salobra"] = {
404738,
404739,
},
["Esmagamento do Cataclismo"] = {
404740,
},
["AI!"] = {
404742,
},
["Aura de Fyrakk"] = {
404749,
},
["Instrumento Retaliatório"] = {
404752,
},
["Grito de Impacto"] = {
404754,
},
["Salva de Chama Viva"] = {
404756,
},
["Shimmermaw Trigger [DNT]"] = {
404761,
},
["Destroy [DNT]"] = {
404763,
413132,
1213650,
1235837,
1235838,
1235839,
},
["Motivação Gananciosa"] = {
404764,
404802,
404804,
412656,
412657,
412658,
412660,
1242381,
1242382,
1242383,
1242384,
1242386,
},
["Fogos de Wrathion"] = {
404766,
404767,
},
["10.1 - Ch01 - D3 - Abandon Spell"] = {
404768,
},
["Golpe Vazio"] = {
404769,
},
["Curso Intensivo"] = {
404770,
404772,
404773,
404774,
404777,
404781,
404795,
},
["[DNT] Summon Flying Squirrel"] = {
404775,
},
["Investida Executora"] = {
404778,
404782,
404785,
405428,
},
["Protocolo de Reconstrução"] = {
404779,
404799,
},
["Esmagar Terra"] = {
404780,
404938,
404962,
},
["Aproximação de Fyrakk"] = {
404790,
},
["[DNT] Cancel Release Snakes Button Aura"] = {
404791,
},
["Salva de Energia"] = {
404807,
},
["[DNT] Invis Tyr"] = {
404810,
},
["[DNT] Ping Wrathion - Antechamber - First Hallway Conversation"] = {
404811,
},
["Cantiga do Terror"] = {
404815,
},
["[DNT]Grant Effervesta Found Kill Credit"] = {
404816,
},
["[DNT] Ping Wrathion - Antechamber - Second Hallway Conversation"] = {
404817,
},
["Fluxo da Água"] = {
404818,
404824,
404826,
404914,
404915,
},
["[DNT] Ping Sabellian - Drained Djaradin Found Conversation"] = {
404822,
},
["[DNT]Trigger Queen to Walk"] = {
404823,
},
["Congelamento Estagnante"] = {
404831,
},
["[DNT] Root Self Cancel (Sabellian)"] = {
404832,
},
["Aniquilação Ígnea"] = {
404833,
},
["Poção de Fedor Reluzente"] = {
404840,
405832,
},
["Gather Evidence [DNT]"] = {
404842,
},
["[DNT] Ping Wrathion -  Upper Platform Entrance Staircase Conversation"] = {
404850,
},
["Resistência ao Vento"] = {
404853,
},
["Dano Aumenta Aura da Velocidade"] = {
404856,
},
["[DNT] Ping Wrathion - Lower Platform Staircase Conversation"] = {
404857,
},
["[DNT] Wind Resistance"] = {
404858,
},
["Conservação de Esporos"] = {
404859,
405727,
405728,
405729,
405734,
},
["Belligerent Dracthyr Ping [DNT]"] = {
404860,
},
["Botarangue da Tempestade de Botas"] = {
404862,
404888,
404893,
404895,
},
["[DNT] Updraft Trigger"] = {
404887,
},
["Espelho do Destino"] = {
404908,
412774,
413786,
},
["[DNT] Paint Pool"] = {
404918,
},
["Saraivada de Gêiseres"] = {
404919,
404924,
404928,
404934,
},
["Dever do Capitão"] = {
404922,
},
["Captain's Duty [DNT]"] = {
404926,
},
["Captain's Lament [DNT]"] = {
404927,
},
["Asas de Ébano"] = {
404930,
},
["Raiva do Capitão"] = {
404932,
},
["Combina-runas Ametista"] = {
404937,
},
["[DNT]Conduit Stalker Visual Aura"] = {
404944,
},
["Opção de Talento Adicional"] = {
404946,
},
["Dilaceração Devastadora"] = {
404947,
404951,
404978,
404979,
404980,
404981,
404982,
},
["Avião de Lava"] = {
404950,
},
["Evocar Pesquisador-chefe Sitoriano"] = {
404952,
},
["[DNT] Ping Wrathion - Talonstalker Kavia Conversation"] = {
404953,
},
["[DNT] Root Self Cancel (Wrathion)"] = {
404956,
},
["[DNT] Ping Kavia - Talonstalker Kavia Conversation"] = {
404963,
},
["Cancelar Estremecimento de Todos os Jogadores"] = {
404964,
},
["[DNT] Salute Cancel (Talonstalker Kavia)"] = {
404965,
},
["[DNT] Throw Rock Vehicle"] = {
404968,
},
["Jogar Estilhaço de Infusor"] = {
404970,
},
["[DNT] Infuser Shard Impact"] = {
404971,
},
["Burst [DNT]"] = {
404974,
},
["[DNT] Cancel Rock Vehicle Aura"] = {
404976,
},
["Recarga de Zapeacelera"] = {
404984,
},
["Ativar Totem"] = {
404989,
404991,
404992,
404993,
},
["Captain's Demise [DNT]"] = {
404994,
404997,
404999,
},
["Step 2A1 - Destroy Fire Portal Clue Conversation"] = {
405000,
},
["Step 2B - Grand Fire Portal Destroy Clue Conversation"] = {
405002,
},
["Sugador de Visgo 2000"] = {
405006,
405032,
405038,
405054,
405104,
405190,
405200,
405217,
},
["Evocar Voraxiano"] = {
405007,
},
["Puxar Pipa"] = {
405015,
},
["Detonação Umbrática"] = {
405016,
405036,
405082,
},
["[DNT] Pull Kite Beam"] = {
405017,
},
["Ira da Ordem"] = {
405020,
},
["[DNT] Shaman Elemental Totem Vis"] = {
405021,
},
["Channel: Shadowlava [DNT]"] = {
405028,
},
["[DNT] Kite Explode"] = {
405035,
},
["[DNT] Kite Missile - 001"] = {
405039,
},
["Ascensão Fulgurante"] = {
405040,
405041,
},
["Essência Instável"] = {
405042,
405063,
405074,
405077,
407327,
407452,
407499,
408462,
408486,
408559,
412045,
413550,
1232577,
1232578,
1292506,
},
["Arremessar Chama Sombria"] = {
405043,
405048,
},
["[DNT] Kite Missile - 002"] = {
405045,
},
["[DNT] Kite Missile - 003"] = {
405046,
},
["[DNT] Kite Missile - 004"] = {
405047,
},
["[DNT] Summon Wood Piece"] = {
405051,
},
["Cena da Conversa de RP da Entrada de Aberrus 5"] = {
405052,
},
["Test Spell - DJT"] = {
405053,
},
["Cena da Conversa de RP da Entrada de Aberrus 6"] = {
405060,
},
["Núcleo de Elemental Escurecido"] = {
405064,
},
["Núcleo de Orbe Zumbidor"] = {
405066,
405211,
},
["Area Trigger: Player Placement [DNT]"] = {
405071,
},
["Entrelace de Chama Sombria"] = {
405076,
405764,
405765,
405766,
406753,
406764,
406770,
},
["Chapéu Podre"] = {
405081,
},
["Umbra Duradoura"] = {
405083,
405084,
},
["Raiva Fumegante"] = {
405091,
406144,
406165,
411738,
411739,
},
["Água Restaurativa"] = {
405097,
419052,
420532,
},
["[DNT] Play Scene - Raid Finale"] = {
405106,
412925,
},
["Sorte do Evocador"] = {
405107,
405149,
405150,
405151,
405152,
405153,
405154,
405155,
405156,
405157,
405158,
405159,
405160,
405161,
405170,
405172,
405173,
405174,
405175,
405176,
405178,
405179,
405180,
405181,
405182,
405183,
},
["Escudo Cauterizante"] = {
405109,
},
["Bagata Crustácea"] = {
405115,
405122,
405137,
405143,
405283,
406675,
},
["Lampejo Gélido"] = {
405117,
},
["[DNT] Raid Finale Rewatch Complete"] = {
405119,
},
["Depósito de Serevita Metamórfico"] = {
405120,
},
["Depósito de Dracônio Metamórfico"] = {
405121,
},
["Hochenblume Bruxuleante"] = {
405123,
},
["Papoula Borbulhante Bruxuleante"] = {
405124,
},
["Quebra-pedra Bruxuleante"] = {
405126,
},
["Casca Retorcida Bruxuleante"] = {
405127,
},
["Sobrecarga de Depósito Metamórfico"] = {
405131,
405140,
},
["Sobrecarregar Planta Bruxuleante"] = {
405134,
},
["Sentidos de Cão de Guerra"] = {
405136,
},
["Generic Aura"] = {
405139,
423908,
423909,
424991,
426791,
426792,
426794,
1226686,
1226687,
1226688,
1227008,
1227015,
},
["[DNT] Critter Ping"] = {
405144,
},
["[DNT] Summon Chilled Squirrel"] = {
405145,
},
["Test Spell 1 [DNT]"] = {
405162,
415420,
1223653,
1231365,
},
["[DNT] Ping Sabellian - Djaradin Killed"] = {
405164,
},
["Núcleo Elemental de Bolso"] = {
405165,
},
["Fixação Fatal"] = {
405166,
},
["Explosão do Núcleo de Elemental Escurecido"] = {
405167,
},
["[DNT] Ping Wrathion - Before Final Room Conversation"] = {
405177,
},
["[DNT] Cosmetic State Dead"] = {
405186,
449719,
},
["[DNT] Play Scene - The Choosing"] = {
405188,
},
["[DNT] Portal Effect: Seat of the Aspects"] = {
405192,
},
["Portal: Trono dos Aspectos"] = {
405193,
},
["[DNT] Unstable Eruption"] = {
405195,
},
["[DNT] Credit: Portal taken to the Seat of the Aspects"] = {
405196,
},
["Zumbido Intensificado"] = {
405197,
},
["Orbe Ativado"] = {
405201,
405202,
},
["Urso de Pelúcia"] = {
405203,
405204,
},
["Suportes Quadrados"] = {
405205,
},
["Colisão Farpada"] = {
405207,
405213,
405214,
},
["[DNT] Mouse on Head"] = {
405208,
},
["[DNT] Intruders Become Aggressive (BRS)"] = {
405224,
},
["Adaptabilidade Esporádica"] = {
405226,
405232,
406793,
406795,
},
["[DNT]Banish Nevroll"] = {
405234,
},
["Sytorian Death [DNT]"] = {
405239,
},
["Cosmetic - Channel Omni"] = {
405243,
424449,
},
["Teleport to Reorient Player [DNT]"] = {
405254,
},
["Orb Visibility [DNT]"] = {
405258,
},
["Voraxian and Veritistrasz [DNT]"] = {
405259,
},
["Pórtico Antigo: Recôndito Proibido"] = {
405260,
},
["Simpatia da Escama de Dragão"] = {
405261,
},
["Cancel Envoy Rep Buffs [DND]"] = {
405262,
},
["Simpatia de Iskaara"] = {
405263,
},
["Simpatia de Maruukai"] = {
405264,
},
["Simpatia de Valdrakken"] = {
405265,
},
["Kill Credit: Shadowflame Spark [DNT]"] = {
405270,
},
["Pesca no Tanque Nojento"] = {
405274,
},
["Pesca no Tanque"] = {
405275,
},
["Soltar Sussurros"] = {
405282,
},
["Corta, Corta!"] = {
405288,
},
["Dummy Channel Aura [DNT]"] = {
405294,
},
["Crabby Totem Spawn [DNT]"] = {
405297,
405298,
405299,
},
["Evocar Tanque Nojento"] = {
405301,
},
["Patroclosa Dutiful Ping [DNT]"] = {
405302,
},
["s"] = {
405304,
},
["Erima Entra na Conversa"] = {
405308,
},
["Phase: Not in Combat [DNT]"] = {
405309,
1218437,
},
["Potencialização de Totem"] = {
405313,
},
["Squishable Aura [DNT]"] = {
405318,
},
["Enviar Ping para Passageiros 1 e 2"] = {
405323,
},
["Virtuosidade Sombria"] = {
405327,
},
["Cunhagem de Moedas"] = {
405328,
},
["Malícia Avivada"] = {
405330,
},
["Proteção do Mar"] = {
405331,
},
["Rugido Estremecedor"] = {
405332,
405336,
405349,
},
["Fortalecer Pedra Primordial"] = {
405335,
},
["Hold Shield [DNT]"] = {
405338,
},
["Tauren Name Change [DNT]"] = {
405339,
},
["Víbora das Pedras Agressiva"] = {
405342,
405344,
},
["Centaur Name Change [DNT]"] = {
405343,
},
["Cajado de Azuregos"] = {
405346,
},
["Infusão Esmeralda"] = {
405351,
405352,
},
["Drop Shield [DNT]"] = {
405354,
},
["Vestimenta da Revoada Dragônica Negra"] = {
405356,
},
["Scout Ping [DNT]"] = {
405357,
},
["Voar Alto!"] = {
405358,
},
["Lanceable [DNT]"] = {
405369,
405370,
1218595,
1218596,
1264504,
1264507,
},
["Arcane Appearance (DNT)"] = {
405373,
},
["Marcar Missões e Pular Campanha"] = {
405374,
},
["[DNT] Ground Shadow Aura"] = {
405376,
},
["Corrente Abaixada"] = {
405377,
405379,
405380,
405384,
405386,
405387,
405399,
405400,
405401,
405402,
405403,
405404,
},
["Teleporte para o Recôndito Proibido"] = {
405381,
},
["Patroclosa Guilty Ping [DNT]"] = {
405382,
},
["Contaminação da Chama Sombria"] = {
405394,
406779,
406780,
},
["Raiva Insaciável"] = {
405407,
438041,
},
["Brilho Verde"] = {
405408,
},
["[DNT] Mushroom Visual"] = {
405411,
414597,
},
["Totem de Jorro d'Água"] = {
405417,
405647,
406756,
406759,
},
["Jato Borrifante"] = {
405419,
},
["Infusão Carmesim"] = {
405420,
405421,
},
["Drenar Elementos"] = {
405424,
},
["Chapter Skip Prompt (DNT)"] = {
405429,
405585,
},
["Conflagração Soturna"] = {
405437,
405458,
405630,
407293,
},
["Destruição Tática"] = {
405438,
405439,
406202,
406205,
406206,
406207,
406354,
406356,
406361,
406457,
406512,
406678,
413378,
},
["Teleporte de Portal"] = {
405442,
405443,
405445,
406803,
406808,
406810,
407306,
407307,
407308,
},
["Infusão Temporal"] = {
405444,
405446,
},
["Infusão Prismática"] = {
405449,
405451,
},
["Infusão Primordial"] = {
405452,
405453,
},
["Infusão Pétrea"] = {
405454,
405455,
},
["Armadilhas de Fogo de Dragão"] = {
405459,
405462,
405466,
405731,
405736,
406539,
406704,
406709,
409480,
411188,
417223,
417225,
417229,
},
["Salto 4"] = {
405465,
},
["Pegando Ar"] = {
405467,
},
["Preso à Batalha"] = {
405468,
},
["Verminho-da-rocha"] = {
405469,
},
["Rockworm Hatchling: Target Selector [DNT]"] = {
405472,
},
["Gauntlet Checker [DNT]"] = {
405475,
},
["Acid Spit: Target Selector [DNT]"] = {
405476,
},
["Luz Rubi"] = {
405477,
},
["[DNT] Ambergrease Visual"] = {
405479,
},
["Ajuda da Revoada Dragônica Verde"] = {
405480,
405481,
405489,
405495,
},
["Submetendo-se à Corrupção"] = {
405484,
406562,
},
["Revoada Dragônica Rubi"] = {
405487,
},
["[DNT]Deactivate All Dragonfire Traps"] = {
405488,
},
["Jorro Volátil"] = {
405492,
405586,
405599,
405600,
405601,
410019,
413068,
},
["[DNT] Disintegrate"] = {
405494,
},
["Luz Obsidiana"] = {
405496,
},
["Revoada Negra"] = {
405498,
},
["Death Knight Blood 10.1 Class Set 2pc"] = {
405499,
},
["Death Knight Blood 10.1 Class Set 4pc"] = {
405500,
},
["Death Knight Frost 10.1 Class Set 2pc"] = {
405501,
},
["Death Knight Frost 10.1 Class Set 4pc"] = {
405502,
},
["Death Knight Unholy 10.1 Class Set 2pc"] = {
405503,
},
["Death Knight Unholy 10.1 Class Set 4pc"] = {
405504,
},
["Demon Hunter Havoc 10.1 Class Set 2pc"] = {
405505,
},
["Escolhendo Rosinha"] = {
405506,
},
["Demon Hunter Havoc 10.1 Class Set 4pc"] = {
405507,
},
["Demon Hunter Vengeance 10.1 Class Set 2pc"] = {
405508,
},
["Demon Hunter Vengeance 10.1 Class Set 4pc"] = {
405509,
},
["Druid Balance 10.1 Class Set 2pc"] = {
405510,
},
["Druid Balance 10.1 Class Set 4pc"] = {
405511,
},
["Druid Feral 10.1 Class Set 2pc"] = {
405512,
},
["Druid Feral 10.1 Class Set 4pc"] = {
405513,
},
["Druid Guardian 10.1 Class Set 2pc"] = {
405514,
},
["Druid Guardian 10.1 Class Set 4pc"] = {
405515,
},
["Druid Restoration 10.1 Class Set 2pc"] = {
405516,
},
["Druid Restoration 10.1 Class Set 4pc"] = {
405517,
},
["Evoker Devastation 10.1 Class Set 2pc"] = {
405518,
},
["Evoker Devastation 10.1 Class Set 4pc"] = {
405519,
},
["Evoker Preservation 10.1 Class Set 2pc"] = {
405520,
},
["Totem da Terra Morqut"] = {
405521,
},
["Evoker Preservation 10.1 Class Set 4pc"] = {
405522,
},
["Escolhendo Visgos"] = {
405523,
},
["Hunter Beast Mastery 10.1 Class Set 2pc"] = {
405524,
},
["Hunter Beast Mastery 10.1 Class Set 4pc"] = {
405525,
},
["Hunter Marksmanship 10.1 Class Set 2pc"] = {
405526,
},
["Hunter Marksmanship 10.1 Class Set 4pc"] = {
405527,
},
["Hunter Survival 10.1 Class Set 2pc"] = {
405528,
},
["Escolhendo Gregg"] = {
405529,
},
["Hunter Survival 10.1 Class Set 4pc"] = {
405530,
},
["Mage Arcane 10.1 Class Set 2pc"] = {
405532,
},
["Mage Arcane 10.1 Class Set 4pc"] = {
405533,
},
["Mage Fire 10.1 Class Set 2pc"] = {
405534,
},
["Mage Fire 10.1 Class Set 4pc"] = {
405535,
},
["Mage Frost 10.1 Class Set 2pc"] = {
405536,
},
["Mage Frost 10.1 Class Set 4pc"] = {
405538,
},
["Monk Brewmaster 10.1 Class Set 2pc"] = {
405539,
},
["Monk Brewmaster 10.1 Class Set 4pc"] = {
405540,
},
["Monk Mistweaver 10.1 Class Set 2pc"] = {
405541,
},
["Monk Mistweaver 10.1 Class Set 4pc"] = {
405542,
},
["Monk Windwalker 10.1 Class Set 2pc"] = {
405543,
},
["Monk Windwalker 10.1 Class Set 4pc"] = {
405544,
},
["Paladin Holy 10.1 Class Set 2pc"] = {
405545,
},
["Paladin Holy 10.1 Class Set 4pc"] = {
405546,
},
["Paladin Protection 10.1 Class Set 2pc"] = {
405547,
},
["Paladin Protection 10.1 Class Set 4pc"] = {
405548,
},
["Paladino Retribuição 10.1, Conjunto de Classe, 2 pç"] = {
405549,
},
["Paladino Retribuição 10.1, Conjunto de Classe, 4 pç"] = {
405550,
},
["Priest Discipline 10.1 Class Set 2pc"] = {
405551,
},
["Priest Discipline 10.1 Class Set 4pc"] = {
405553,
},
["Priest Holy 10.1 Class Set 2pc"] = {
405554,
},
["Priest Holy 10.1 Class Set 4pc"] = {
405556,
},
["Priest Shadow 10.1 Class Set 2pc"] = {
405557,
},
["Priest Shadow 10.1 Class Set 4pc"] = {
405558,
},
["Rogue Assassination 10.1 Class Set 2pc"] = {
405559,
},
["Rogue Assassination 10.1 Class Set 4pc"] = {
405560,
},
["Rogue Outlaw 10.1 Class Set 2pc"] = {
405561,
},
["Rogue Outlaw 10.1 Class Set 4pc"] = {
405562,
},
["Rogue Subtlety 10.1 Class Set 2pc"] = {
405563,
},
["Rogue Subtlety 10.1 Class Set 4pc"] = {
405564,
},
["Shaman Elemental 10.1 Class Set 2pc"] = {
405565,
},
["Shaman Elemental 10.1 Class Set 4pc"] = {
405566,
},
["Shaman Enhancement 10.1 Class Set 2pc"] = {
405567,
},
["Shaman Enhancement 10.1 Class Set 4pc"] = {
405568,
},
["Shaman Restoration 10.1 Class Set 2pc"] = {
405569,
},
["Shaman Restoration 10.1 Class Set 4pc"] = {
405570,
},
["Warlock Affliction 10.1 Class Set 2pc"] = {
405571,
},
["Warlock Affliction 10.1 Class Set 4pc"] = {
405572,
},
["Warlock Demonology 10.1 Class Set 2pc"] = {
405573,
},
["Warlock Demonology 10.1 Class Set 4pc"] = {
405574,
},
["Warlock Destruction 10.1 Class Set 2pc"] = {
405575,
},
["Warlock Destruction 10.1 Class Set 4pc"] = {
405576,
},
["Guerreiro Armas 10.1, Conjunto de Classe, 2 pç"] = {
405577,
},
["Guerreiro (Armas) 10.1, Conjunto de Classe, 4 pç"] = {
405578,
410191,
},
["Guerreiro Fúria 10.1, Conjunto de Classe, 2 pç"] = {
405579,
},
["Guerreiro, Fúria 10.1, Conjunto de Classe, 4 pç"] = {
405580,
},
["Guerreiro Proteção 10.1, Conjunto de Classe, 2 pç"] = {
405581,
},
["Guerreiro Proteção 10.1, Conjunto de Classe, 4 pç"] = {
405582,
},
["Evocar Rosinha"] = {
405583,
405584,
},
["Evocar Gregg"] = {
405587,
405588,
},
["Peças Recuperadas"] = {
405592,
408136,
},
["Luz Verdejante"] = {
405594,
},
["Transbordamento de Magma"] = {
405595,
405596,
405675,
405676,
405678,
405679,
405689,
405690,
405691,
},
["Revoada Dragônica Verde"] = {
405598,
},
["Luz Lazúli"] = {
405604,
},
["[DNT] Start Taxi Path"] = {
405605,
},
["Revoada Dragônica Lazúli"] = {
405606,
},
["Juiz, Júri e Carrasco"] = {
405607,
406157,
453433,
1253174,
1253175,
},
["Ressonância Esmeralda Menor"] = {
405608,
},
["Luz Bronze"] = {
405609,
},
["Revoada Dragônica Bronze"] = {
405610,
},
["Ressonância Lazúli Menor"] = {
405611,
},
["Ressonância Bronze Menor"] = {
405612,
},
["Ressonância Rubi Menor"] = {
405613,
},
["Alvo da Moeda"] = {
405614,
},
["Ressonância Obsidiana Menor"] = {
405615,
},
["Fúria de Ignara"] = {
405618,
406585,
},
["Black Dragonflight Cover [DNT]"] = {
405624,
},
["Estridente Celeste"] = {
405625,
},
["Cesta de Ovos"] = {
405628,
},
["Acionar Estridente Celeste"] = {
405629,
},
["Raiva Tempestuosa"] = {
405632,
},
["Loop de Feedback"] = {
405633,
1270061,
1270062,
1270064,
},
["\"Maravilhovidade\" de Dragonaria"] = {
405634,
},
["Pergaminho de Percepção de Relicários"] = {
405637,
},
["Essência de Adivinhação"] = {
405638,
},
["Cristal de Vidência Lazúli"] = {
405639,
},
["Combustão Lúgubre"] = {
405640,
},
["Crepúsculo Esturricante"] = {
405641,
405642,
405643,
},
["Calor Devorador"] = {
405644,
405645,
},
["Adorno Ilusório: Esporos"] = {
405650,
405658,
},
["Marcar Missões e Pular Campanha: Um abrigo dividido"] = {
405662,
},
["Teleporte para o Recôndito Proibido (Aldeia Morqut)"] = {
405664,
},
["ICR - Canalização Ígnea"] = {
405666,
},
["Create Test Ring Test"] = {
405667,
},
["Ódio Imutável"] = {
405670,
405681,
405685,
},
["Comando: Erupção"] = {
405693,
405694,
},
["Procurar Jogadores - 100 m - Verificação do Canal"] = {
405700,
},
["Chama Sombria Rodopiante"] = {
405702,
405704,
405709,
},
["Objeto Próximo"] = {
405703,
405725,
},
["[DNT] Kill Credit: Nest Pieces"] = {
405706,
405710,
405711,
405712,
405713,
},
["Presente de To'no"] = {
405714,
},
["Pó Extintor nas Mãos"] = {
405715,
},
["Jogar Pó Extintor"] = {
405716,
},
["Pote de Pedregulho"] = {
405718,
},
["Bomba Fedida dos Farins"] = {
405719,
405724,
405749,
405762,
},
["Quebrar Pedra Primordial"] = {
405721,
405774,
405777,
405906,
408818,
},
["Fundamentos da Montaria de Tatu"] = {
405722,
},
["Acelerar Motores"] = {
405726,
},
["Oferecer Joias Hakkari Prateadas"] = {
405730,
},
["Oferecer Joias Hakkari Douradas"] = {
405732,
},
["Oferecer Joias Hakkari Brônzeas"] = {
405733,
},
["Cannon Spawns [DNT]"] = {
405735,
405740,
405741,
405742,
405743,
405744,
405745,
},
["Revertendo Petrificação"] = {
405737,
},
["Oferecer Joias Hakkari Roxas"] = {
405738,
},
["Oferecer Joias Hakkari Laranja"] = {
405739,
},
["Ovo de Encantamento"] = {
405747,
},
["Ovo Chocado"] = {
405750,
},
["Mamute do Grande Roubo"] = {
405751,
405752,
405759,
},
["[DNT] Alexstrasza Advice Script"] = {
405753,
},
["Propulsão de Rolamento"] = {
405754,
},
["Salto Impulsivo"] = {
405755,
407755,
},
["Fogo de Bordo de Banana"] = {
405760,
405769,
405770,
406480,
406564,
406565,
406569,
406571,
406572,
406576,
406577,
406578,
406579,
406580,
406582,
406611,
406612,
406613,
406614,
406615,
406616,
406617,
406618,
406620,
406621,
406622,
406623,
406624,
406625,
406626,
406627,
406628,
406629,
406630,
406631,
406632,
406633,
},
["Retidão do Guardião Titânico"] = {
405761,
},
["[DNT] Enable Dark Whispers"] = {
405771,
},
["[DNT] Enable Twisted Earth"] = {
405772,
},
["[DNT] Enable Calamitous Strike"] = {
405773,
},
["[DNT] Enable Sweeping Shadows"] = {
405775,
},
["[DNT] Enable Touch of Corruption"] = {
405776,
},
["Ativar Cindir Realidade"] = {
405779,
},
["[DNT] Enable Quaking Fissure"] = {
405781,
},
["Carrying Body [DNT]"] = {
405782,
},
["Amadurecendo Rápido"] = {
405783,
},
["Jogar Fora!"] = {
405784,
},
["Ativar Aniquilação Umbrática"] = {
405785,
},
["Incêndios 4"] = {
405786,
},
["Incêndios 3"] = {
405787,
},
["Incêndios 2"] = {
405788,
},
["Inhaca!"] = {
405789,
},
["Ping de Desaparecimento"] = {
405791,
},
["Blue Dragonflight Cover [DNT]"] = {
405792,
},
["Fogo 1"] = {
405793,
},
["Bronze Dragonflight Cover [DNT]"] = {
405794,
},
["Mamute Desperto"] = {
405795,
},
["Green Dragonflight Cover [DNT]"] = {
405796,
},
["Summon Boarders [DNT]"] = {
405797,
},
["Chest Cover [DNT]"] = {
405800,
},
["Cacetete do Guarda de Esporos"] = {
405803,
},
["Remover Pedra Primordial"] = {
405805,
406002,
},
["Kaboom! (DNT)"] = {
405806,
},
["Lição de Shaohao - Ira"] = {
405807,
},
["Lição de Shaohao - Dúvida"] = {
405808,
},
["Lição de Shaohao - Medo"] = {
405809,
},
["Lição de Shaohao - Desespero"] = {
405810,
},
["[DNT] Disperse Shadowflame"] = {
405811,
405895,
},
["Animar Golens"] = {
405812,
405816,
405877,
405878,
408194,
},
["Previsão Sombria do Malaby"] = {
405815,
},
["[DNT] Ring Visual"] = {
405818,
},
["Talho Carregado"] = {
405824,
1236348,
},
["Archote de Conduíte"] = {
405828,
},
["[DNT] Whelp - Bronze"] = {
405836,
},
["[DNT] Whelp - Blue"] = {
405837,
},
["[DNT] Whelp - Green"] = {
405838,
},
["[DNT] Whelp - Red"] = {
405839,
},
["[DNT] Totem Despawn"] = {
405841,
413722,
},
["Evocar Pote de Pedregulho"] = {
405842,
411946,
411968,
411970,
411971,
},
["Evocar Jarra"] = {
405843,
},
["[DNT] Whelp Daycare - Whelp Racing - Bronze - Launch (OJF)"] = {
405844,
},
["[DNT] Whelp Daycare - Whelp Racing - Blue - Launch (OJF)"] = {
405845,
},
["[DNT] Whelp Daycare - Whelp Racing - Green - Launch (OJF)"] = {
405846,
},
["Transmutar: Dracotista"] = {
405847,
},
["[DNT] Whelp Daycare - Whelp Racing - Red - Launch (OJF)"] = {
405848,
},
["Ganhar Primeiro Metalizado"] = {
405852,
},
["Ficha de Presente"] = {
405853,
},
["[DNT] Has Thrown Jar of Gravel Recently"] = {
405855,
},
["Fazer Elogios"] = {
405857,
},
["Taming the Elderwing [DNT]"] = {
405858,
},
["Give Need to Self + Emote [DNT]"] = {
405859,
406107,
},
["Egg Basket WD"] = {
405864,
},
["Egg Basket VD"] = {
405865,
},
["Egg Basket PD"] = {
405866,
},
["Despejar Água"] = {
405872,
},
["[DNT] Periodic Summon"] = {
405875,
},
["Caldeirão de Podridão Extraída"] = {
405879,
405892,
},
["Jump Aura [DNT]"] = {
405880,
405881,
},
["Sair da Partida"] = {
405882,
},
["Ativar Armadilha de Fogo de Dragão"] = {
405883,
405884,
405886,
405891,
405912,
405919,
406130,
411125,
},
["[DNT] Fire Spot"] = {
405885,
},
["Redemoinho da Maré"] = {
405893,
456320,
},
["Chamas Retorcidas"] = {
405894,
},
["Rolling Out End Callout (DNT)"] = {
405897,
},
["Evocar Agrul"] = {
405898,
405899,
407152,
407153,
408819,
408820,
},
["Lançar!"] = {
405900,
405942,
405945,
436017,
436018,
436020,
436080,
440715,
440745,
440746,
},
["Persii"] = {
405901,
},
["[DNT] Summon Area Denial"] = {
405903,
},
["[DNT] Periodic Summon Area Denial"] = {
405904,
},
["Visão do Vento"] = {
405907,
},
["Rooted (DNT)"] = {
405910,
},
["Vulnerabilidade Definhante"] = {
405914,
413597,
},
["Create Phial of Elemental Chaos Q1 (DNT)"] = {
405916,
},
["Barragem Medonha"] = {
405917,
405921,
405922,
},
["Implosão Flamejante"] = {
405918,
},
["Cronobolso"] = {
405924,
405927,
},
["[DNT]Golem Dissolve In"] = {
405928,
},
["Calcificação"] = {
405930,
},
["[DNT] Smelly Location Visual"] = {
405932,
},
["Create Sheridon Hastle Effects  [DNT]"] = {
405935,
},
["Astúcia de Socrethar"] = {
405936,
},
["Matriz de Treinamento Titânica V"] = {
405937,
},
["Sombras em Colapso"] = {
405939,
},
["Mergulho Fervente"] = {
405940,
405961,
406059,
},
["Talho Temporal"] = {
405944,
406408,
},
["Cronorreação"] = {
405946,
},
["Descida Ruidosa"] = {
405948,
},
["Interromper Proteções"] = {
405949,
},
["Técnica dos Sargerei"] = {
405955,
},
["Desativar Armadilha de Fogo de Dragão"] = {
405956,
},
["Flame Trail [DNT]"] = {
405958,
},
["[DNT] Bronk ride cart"] = {
405959,
},
["Antecipação Ancestral"] = {
405960,
},
["Hálito Podre"] = {
405962,
},
["[DNT] Rare Announce"] = {
405964,
405973,
405975,
405978,
405979,
405980,
405981,
405982,
405983,
405984,
405985,
405986,
405987,
405988,
405989,
405990,
},
["Fragmentos dos Éons"] = {
405965,
405968,
405970,
406179,
},
["Abandon (DNT)"] = {
405966,
406117,
406181,
408456,
409336,
409407,
457960,
1290778,
},
["Salto Alado"] = {
405967,
},
["Bloqueio com Escamas"] = {
405969,
},
["Treinar com Amythera"] = {
405972,
},
["Sacola de Reagentes Couro da Neve Feita à Pata"] = {
405974,
},
["Arremesso de Destroços"] = {
405976,
},
["[DNT] Unearthed Smelly Visual"] = {
405977,
406037,
406039,
406040,
406048,
407626,
},
["[DNT] Carrying Sack"] = {
405991,
465013,
},
["Create Charged Phial of Alacrity Q1 (DNT)"] = {
406003,
},
["Create Phial of Tepid Versatility Q2 (DNT)"] = {
406004,
},
["Create Phial of the Eye in the Storm Q2 (DNT)"] = {
406005,
},
["Create Phial of Still Air Q2 (DNT)"] = {
406006,
},
["Create Phial of Icy Preservation Q2 (DNT)"] = {
406007,
},
["Create Iced Phial of Corrupting Rage Q2 (DNT)"] = {
406008,
},
["Create Phial of Charged Isolation Q2 (DNT)"] = {
406009,
},
["Create Phial of Static Empowerment Q2 (DNT)"] = {
406010,
},
["Create Phial of Glacial Fury Q2 (DNT)"] = {
406011,
},
["Create Phial of Elemental Chaos Q2 (DNT)"] = {
406012,
},
["Create Charged Phial of Alacrity Q2 (DNT)"] = {
406013,
},
["Create Phial of Tepid Versatility Q3 (DNT)"] = {
406014,
},
["Create Phial of the Eye in the Storm Q3 (DNT)"] = {
406015,
},
["Create Phial of Still Air Q3 (DNT)"] = {
406016,
},
["Create Phial of Icy Preservation Q3 (DNT)"] = {
406017,
},
["Create Iced Phial of Corrupting Rage Q3 (DNT)"] = {
406018,
},
["Create Phial of Charged Isolation Q3 (DNT)"] = {
406019,
},
["Create Phial of Static Empowerment Q3 (DNT)"] = {
406020,
},
["Create Phial of Glacial Fury Q3 (DNT)"] = {
406021,
},
["Create Phial of Elemental Chaos Q3 (DNT)"] = {
406022,
},
["Create Charged Phial of Alacrity Q3 (DNT)"] = {
406023,
},
["Air Rune [DNT]"] = {
406028,
},
["Rune Lock Aura Ping [DNT]"] = {
406029,
},
["Rune Lock Aura Clear All [DNT]"] = {
406030,
406063,
},
["Queda de Pedregulho"] = {
406031,
406035,
406667,
406683,
},
["Kit de Joalheiro Primordial"] = {
406032,
},
["[DNT] Shell"] = {
406033,
},
["Bigorna Primordial"] = {
406034,
},
["Estilhaçamento de Pedregulho"] = {
406036,
406038,
},
["Areias Nutritivas"] = {
406041,
406043,
406054,
},
["[DNT] Activate"] = {
406042,
},
["[DNT] Trigger VFX"] = {
406044,
406060,
},
["Earth Rune [DNT]"] = {
406045,
},
["Fire Rune [DNT]"] = {
406046,
},
["Water Rune [DNT]"] = {
406047,
},
["Atacando Verme-da-rocha"] = {
406049,
},
["[DNT] Fire Storm Boss Cosmetic Idle"] = {
406050,
},
["[DNT] Wind Gust"] = {
406051,
},
["[DNT] Smelly Location Agrul Ping"] = {
406052,
},
["Evocar Objeto Fedorento"] = {
406053,
},
["Wounded [DNT]"] = {
406056,
410173,
},
["[DNT] Totem Summon"] = {
406070,
},
["[DNT] Summon Weekly (ZCS)"] = {
406071,
},
["[DNT] Summon Bogg (ZCS)"] = {
406072,
},
["Dig Complete - ALL [DNT]"] = {
406075,
},
["Encontrado no Espaço"] = {
406076,
1288240,
},
["Trompa de Batalha de Obsidiana"] = {
406077,
},
["Fundamentos do Estridente Celeste"] = {
406079,
},
["Ascensão Rápida"] = {
406080,
},
["Manter Posição"] = {
406081,
},
["Acionar Asas de Planador"] = {
406082,
},
["[DNT] Launch Quest: Heritage Armors"] = {
406085,
},
["Acalmar o Lobo"] = {
406087,
406088,
406090,
406096,
413257,
},
["Air Marker [DNT]"] = {
406089,
},
["Earth Marker [DNT]"] = {
406091,
},
["Fire Marker [DNT]"] = {
406092,
},
["Water Marker [DNT]"] = {
406093,
},
["Potencializar Cálamo"] = {
406094,
},
["Rune Lock Aura Set Up [DNT]"] = {
406097,
},
["[DNT] Consume Buff"] = {
406099,
},
["Reação Temporal"] = {
406100,
429363,
},
["Agrul Move-se para Ping de Localização"] = {
406103,
},
["Cavar Aqui!"] = {
406104,
},
["Drogbar Prestativo"] = {
406105,
},
["Caldeirão de Frascos Dracônico"] = {
406106,
},
["Brasão da Chama Sombria do Dragonetinho Encantado"] = {
406108,
},
["Azuregos Arrives (DNT)"] = {
406115,
},
["[DNT] Tracking Quest: Human Heritage"] = {
406118,
},
["[DNT] Tracking Quest: Orc Heritage"] = {
406119,
},
["[DNT] Tracking Quest: Goblin Heritage"] = {
406121,
},
["[DNT] Tracking Quest: Worgen Heritage"] = {
406122,
},
["[DNT] Tracking Quest: Tauren Heritage"] = {
406123,
},
["[DNT] Tracking Quest: Gnome Heritage"] = {
406126,
},
["[DNT] Tracking Quest: Blood Elf Heritage"] = {
406127,
},
["[DNT] Tracking Quest: Dwarf Heritage"] = {
406128,
},
["Ilusão Horrenda"] = {
406133,
},
["[DNT] Loot Specialist Spawn Visual"] = {
406134,
},
["Canalizar Fogo"] = {
406138,
},
["Casulo de Chi"] = {
406139,
406220,
432772,
451299,
1260681,
},
["Saque Roubado!"] = {
406142,
473536,
},
["Inspecionando Saque"] = {
406143,
473535,
},
["Rajada de Lava Sombria"] = {
406145,
406332,
406333,
456711,
},
["KC: Papers 1 [DNT]"] = {
406148,
},
["KC: Papers 2 [DNT]"] = {
406149,
},
["KC: Papers 3 [DNT]"] = {
406150,
},
["Coração do Cruzado"] = {
406154,
},
["Ensinamentos da Luz"] = {
406156,
},
["Auxiliar Divinal"] = {
406158,
408386,
},
["Vórtice de Lava"] = {
406160,
406321,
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
["Câmera de Catalogação da Escama de Dragão"] = {
406174,
406175,
406176,
},
["Potencialização Primeva"] = {
406177,
406208,
406240,
406336,
},
["Talho no Tempo"] = {
406183,
},
["[DNT] Talking Head Conversation Step 1"] = {
406184,
},
["Proteção de Chama Sombria"] = {
406201,
},
["[DNT] Air Storm Boss Cosmetic Idle"] = {
406203,
},
["[DNT] Talking Head Conversation Step 2"] = {
406204,
406216,
},
["Lança de Vento"] = {
406209,
},
["Flor Curativa"] = {
406210,
},
["[DNT] Talking Head Conversation Step 20"] = {
406211,
},
["Kit de Armadura Bruxuleante"] = {
406214,
},
["Explosão Curativa"] = {
406217,
},
["Petrescamas Adaptativas"] = {
406219,
406921,
406927,
406928,
},
["Scene Over [DNT]"] = {
406223,
406239,
406245,
},
["Arfus"] = {
406225,
},
["[DNT] Water Storm Boss Cosmetic Idle"] = {
406230,
},
["Bone Attachment Aura [DNT]"] = {
406232,
},
["[DNT] Scenario Abandon"] = {
406235,
},
["[DNT] Abandon HAO Q01 Clean-up"] = {
406236,
},
["Esporos da Decomposição Eterna"] = {
406244,
407087,
407090,
},
["S1 - Battle RP Starts, Boss Conversation"] = {
406249,
},
["Chama Sombria Turbulenta"] = {
406251,
406254,
406889,
412547,
},
["Evidence Marker [DNT]"] = {
406256,
},
["Guarda-ombros de Colônia de Esporos"] = {
406266,
},
["Guarda-braços de Dracotista Adaptativo"] = {
406267,
},
["[DNT] Whelp Tag Aura"] = {
406270,
},
["[DNT] Tag Perimeter"] = {
406271,
},
["Fuga do Dragonete"] = {
406274,
406602,
},
["Remendo de Armadura Temperado com Chama Sombria"] = {
406275,
},
["[DNT] Summon Obsidian Hatchling"] = {
406277,
},
["Clique no Objeto do Saque no Mundo"] = {
406278,
},
["[DNT] Feeding"] = {
406281,
407333,
407334,
407335,
407336,
},
["Erupção Onírica"] = {
406282,
406288,
418095,
418113,
418114,
433832,
433850,
1246652,
},
["Pira Ruinosa"] = {
406283,
406360,
},
["Charged Whirl [DNT]"] = {
406285,
406339,
},
["[DNT] Endless Recompense"] = {
406290,
},
["[DNT] Lose/Gain Clothes Sound"] = {
406292,
},
["Colocação no Torneio Recebida"] = {
406293,
},
["Aplicar Kit de Armadura Bruxuleante"] = {
406295,
406298,
406299,
},
["Create Circle [DNT]"] = {
406296,
},
["Poder de Fogo de Dragão"] = {
406309,
},
["Iguaria Dracthyr Frutada"] = {
406312,
410188,
},
["[DNT] Djaradin Elder Energy Color Override"] = {
406316,
},
["Queimar Totalmente"] = {
406319,
406821,
},
["[DNT]Djaradin Elder Energy Power Up Visual"] = {
406320,
},
["Portal Detonation [DNT]"] = {
406323,
406340,
},
["[DNT] Cancel Terrified!"] = {
406325,
},
["Portal 01 Scene [DNT]"] = {
406327,
406462,
},
["Portal 02 Scene [DNT]"] = {
406328,
406463,
},
["Portal 03 Scene [DNT]"] = {
406329,
406464,
},
["Ancestor Ghost Visual"] = {
406331,
},
["Q04 - Cinzas em Chamas"] = {
406335,
412518,
},
["[DNT] Earth Storm Boss Cosmetic Idle"] = {
406337,
},
["[DNT] Summon Azure Hatchling"] = {
406341,
},
["Fim Cruel"] = {
406346,
406347,
406352,
},
["Correntes dos Esquecidos"] = {
406348,
406376,
},
["Coração da Serpe"] = {
406349,
406359,
},
["[DNT] DEBUG - Break Chain"] = {
406353,
},
["Totem Missiles [DNT]"] = {
406355,
406379,
},
["Salva de Chamas Sombrias"] = {
406366,
},
["[DNT] DEBUG - Ignara Flight Paths"] = {
406371,
},
["Vinculado à Vontade Dela"] = {
406378,
},
["Maestria: Andarilho do Tempo"] = {
406380,
},
["Criar Centelha de Chama Sombria"] = {
406381,
},
["Core Beams [DNT]"] = {
406386,
},
["[DNT] Summon Emerald Hatchling"] = {
406387,
},
["[DNT] Summon Bronze Hatchling"] = {
406388,
},
["[DNT] Summon Ruby Hatchling"] = {
406389,
},
["Agilidade Flutuante"] = {
406392,
},
["[DNT] Elemental Projection Despawn Visual"] = {
406394,
},
["Rastreador de Recompensa de Objetivo Público"] = {
406397,
406443,
406444,
406445,
406446,
406447,
},
["Área de Poder Lazúli"] = {
406399,
},
["[DNT] Ping Sabellian - First Djaradin Freed"] = {
406402,
},
["[DNT] Helped Moth"] = {
406403,
},
["Defesas Olfatórias"] = {
406404,
406405,
406406,
406407,
},
["[DNT] Choose Fire"] = {
406409,
},
["[DNT] Choose Air"] = {
406410,
},
["[DNT] Choose Earth"] = {
406411,
},
["[DNT] Choose Water"] = {
406412,
},
["Brasão da Chama Sombria da Serpe Encantado"] = {
406413,
},
["Poder Lazúli"] = {
406414,
},
["Grânulos do Oblívio"] = {
406416,
406427,
406428,
},
["Remove Fruit Aura [DNT]"] = {
406417,
},
["Brasão da Chama Sombria do Aspecto Encantado"] = {
406418,
},
["Tumba das Lágrimas"] = {
406423,
406426,
},
["[DNT] Balloon Ride End"] = {
406437,
},
["Algibeira de Esporos Curativos"] = {
406442,
406448,
406823,
},
["Rações de Carne Defumada"] = {
406450,
},
["Remove Meat Aura [DNT]"] = {
406451,
},
["Banquete Notável de Rommen"] = {
406453,
},
["Essência Volátil"] = {
406454,
406455,
406460,
1248980,
},
["Remove Feast Aura [DNT]"] = {
406456,
},
["Amizade Incensada"] = {
406459,
},
["Remoção de Intruso"] = {
406467,
406848,
},
["10.1 Campaign - Ch2 - Q1 - Kill Credit - Talk to Sabellian and Wrathion (YGR)"] = {
406469,
},
["Sol do Buraco Negro"] = {
406472,
406473,
406474,
406475,
406482,
406486,
406503,
406654,
406658,
406665,
406668,
406672,
406673,
411679,
},
["Armadura Escarlate"] = {
406476,
},
["Incensário da Amizade"] = {
406477,
},
["Saltos Vorazes"] = {
406478,
406493,
406499,
406500,
},
["Set Health 50%, No Regen - Self [DNT]"] = {
406483,
},
["Amizade Encorajadora"] = {
406485,
406542,
},
["Amizade Amável"] = {
406487,
406496,
406553,
},
["Amigo Zangado"] = {
406488,
406584,
},
["Amizade Gourmet"] = {
406489,
406548,
},
["Bombardeiro de Banana"] = {
406495,
},
["[DNT] Summoned Hozen Pirate Cosmetic Aura"] = {
406501,
},
["Handy Stalactite [DND]"] = {
406502,
407481,
},
["10.1 Campaign -  Ch2 - Q1 - Kill Credit - Kickoff conversation"] = {
406505,
},
["[DNT] Enable P3 Tank Combo"] = {
406509,
},
["Coalescência Arcana"] = {
406510,
},
["Mandando Bala"] = {
406513,
},
["[DNT] Have Stolen"] = {
406515,
},
["Fendas Pavorosas"] = {
406516,
407196,
407198,
407199,
407200,
},
["Fenda Pavorosa"] = {
406517,
406525,
406526,
407046,
411926,
},
["[DNT] Wave Event Area Trigger Aura"] = {
406520,
447069,
464151,
1288039,
1288148,
1288352,
1288426,
1295801,
1295802,
},
["[DND] Riding Sled"] = {
406521,
},
["Baluarte Arcano de Hadggar"] = {
406524,
},
["Fendalume"] = {
406530,
},
["Essência do Tempo"] = {
406533,
},
["Lazúli Potencializado"] = {
406534,
},
["Arremesso de Escombros da Caverna"] = {
406535,
},
["S4 - Complete"] = {
406536,
},
["[DNT] I'm on a Boat"] = {
406540,
425827,
426006,
},
["[DNT] Ping Boat"] = {
406546,
425828,
1216440,
},
["[DNT]Pipe Beams"] = {
406551,
},
["[DNT] Disembark"] = {
406552,
425831,
426002,
},
["Estalagmite de Cristal"] = {
406555,
406556,
406560,
406606,
},
["Timeline Scene [DNT]"] = {
406563,
419135,
},
["[DNT] Enable P3 Corruption"] = {
406570,
},
["[DNT] Enable Shatter Reality"] = {
406573,
},
["Dragon Breath [DNT]"] = {
406574,
406575,
},
["Miasma Ardente"] = {
406587,
},
["Aniquilação Lúgubre"] = {
406589,
},
["Chamar Ignara (Norte)"] = {
406590,
},
["Chamar Ignara"] = {
406591,
},
["Fusão Ruinosa"] = {
406592,
407608,
408070,
},
["Dano à Porta"] = {
406595,
},
["FX Testing - Aura State - Max A"] = {
406596,
},
["Regeneração Lazúli"] = {
406598,
},
["Proteção do Guardião da Terra"] = {
406600,
410728,
410729,
410730,
},
["[DNT] Bronze Tag Perimeter"] = {
406603,
},
["Memórias Antigas de Ferraria"] = {
406604,
407191,
},
["Rotas Aéreas Hostis"] = {
406608,
},
["Carregando um Pedregulho"] = {
406609,
407983,
408279,
},
["Tabuletas de Ostentação Djaradin"] = {
406610,
406635,
406711,
406726,
},
["[DNT] Power Drain Visual"] = {
406619,
},
["[DNT] P2 Exit"] = {
406636,
},
["Armadurado Infernal"] = {
406637,
},
["[DNT] Have Disguise"] = {
406638,
},
["Poço de Sofrimento"] = {
406640,
},
["Orbe Purificante"] = {
406641,
406642,
406643,
406644,
},
["[DNT] Remove Disguise"] = {
406645,
442321,
},
["Golpes Templários"] = {
406646,
406648,
406656,
406693,
408275,
1266331,
},
["Talho Templário"] = {
406647,
447142,
},
["[DNT] Give Disguise"] = {
406649,
},
["Fede Eles Tudo"] = {
406652,
406666,
},
["[DNT] Ping Footsoldier"] = {
406655,
},
["Piroclasto Ricocheteante"] = {
406659,
},
["Arrebatamento Templário"] = {
406661,
},
["Erradicar Inimigo"] = {
406671,
457046,
457048,
},
["Forjado a Fogo"] = {
406682,
406686,
406694,
},
["10.1 - Professions - Blacksmithing - Legendary - Unlearn Crafter Legendary Recipe"] = {
406684,
},
["Pronto para Erradicação"] = {
406690,
},
["Reset Phase [DNT]"] = {
406700,
408527,
408701,
408874,
408877,
408879,
408880,
408882,
408884,
408890,
408892,
408895,
408896,
408898,
424837,
425854,
441499,
1217098,
},
["Verificar Jogadores - 100 m"] = {
406702,
406703,
1309566,
1309571,
},
["Construct (DNT)"] = {
406707,
},
["Evocar Atendente"] = {
406708,
},
["Spawn Boss [DNT]"] = {
406710,
},
["A Vitória"] = {
406713,
},
["Pergaminho de Teleporte: Câmaras de Zskera"] = {
406714,
},
["Rachadura de Vapor"] = {
406724,
406727,
412979,
},
["Instabilidade do Crisol"] = {
406730,
},
["Paradoxo Espacial"] = {
406732,
406789,
407497,
415305,
},
["Evocar Aventureiro"] = {
406733,
},
["Espaço Afora"] = {
406734,
407521,
411215,
1234552,
1234553,
1241540,
1248181,
1255271,
1304198,
1304199,
},
["Revelar a Alma Dragônica"] = {
406737,
},
["[DNT] Sequenced Conversation"] = {
406738,
1292423,
1294950,
},
["[DNT] Arcane Teleport"] = {
406739,
},
["[DNT] First Taunt"] = {
406740,
},
["[DNT] Second Taunt"] = {
406741,
},
["[DNT] Third Taunt"] = {
406742,
},
["Gotícula Sulfúrica Suspensa"] = {
406743,
406747,
},
["Queimadura Sulfúrica"] = {
406744,
},
["[DNT] Despawn Djaradin Elder World Bosses"] = {
406751,
},
["Cone da Destruição"] = {
406752,
},
["Bola de Magma"] = {
406757,
406761,
406762,
406815,
407157,
408516,
408517,
412160,
412161,
},
["[DNT] Arcane Barrier"] = {
406763,
408695,
},
["Vontade Subjugada"] = {
406771,
},
["Open Window: Cave Dive Root [DNT]"] = {
406773,
},
["Chute Voador do Espírito"] = {
406774,
406775,
406776,
},
["Agressão Crescente"] = {
406778,
},
["[DNT] Arcane Spheres"] = {
406781,
1217230,
},
["Nuvem de Esporos Revigorante"] = {
406785,
},
["Canalização de Primevista da Terra"] = {
406786,
412167,
412590,
412605,
},
["Cesta de Ovos de DS"] = {
406787,
},
["Epilogue Scene (DNT)"] = {
406790,
},
["Memórias Antigas"] = {
406791,
},
["Levemente Animado"] = {
406796,
},
["Foco Predatório"] = {
406798,
406802,
448691,
448698,
},
["Teste do Larry"] = {
406805,
},
["TESTE de Bola de Magma"] = {
406807,
},
["Bastante Animado"] = {
406812,
},
["Extremamente Empolgado"] = {
406816,
411222,
},
["Marés Derretidas"] = {
406817,
406818,
406819,
406820,
406822,
406929,
},
["EOB Blocker"] = {
406825,
},
["S2 - Wrathion/Sabellian Banter A"] = {
406829,
},
["S3 - Wrathion/Sabellian Banter B"] = {
406830,
},
["S3 - Wrathion/Sabellian Banter C"] = {
406831,
},
["S4 - Wrathion/Sabellian Banter D"] = {
406832,
},
["Handy Hook [DND]"] = {
406836,
407114,
408010,
},
["Marca de um Campeão"] = {
406837,
},
["Canalização de Primevista de Fogo"] = {
406838,
412175,
412185,
412191,
412193,
412194,
412198,
412211,
412584,
},
["Wrathion Swoop - Kill Credit"] = {
406839,
},
["Handhold Mark [DND]"] = {
406841,
},
["[DND] Check Nearby Handhold Marks"] = {
406842,
},
["[DND] Remember Handhold Mark"] = {
406843,
406845,
406846,
},
["[DND] Forget Handhold Marks"] = {
406844,
},
["Feedback Negativo"] = {
406847,
410917,
410918,
410920,
410934,
},
["Campo de Batalha"] = {
406850,
406959,
406960,
415217,
415218,
415219,
415220,
417859,
420733,
},
["Acampamento de impregnação MM Diálogo 02"] = {
406853,
},
["Acampamento de impregnação MM Diálogo 03"] = {
406855,
},
["[DNT] Smell Choices Active"] = {
406856,
},
["[DNT] Cancel Phase Aura"] = {
406857,
},
["[DND] Grab Nearest Handhold"] = {
406866,
},
["Enviar Ping a Passageiro 4"] = {
406867,
},
["Resposta emergencial"] = {
406869,
},
["Morteiro de Adem"] = {
406870,
408230,
},
["Rapidez Arfante"] = {
406873,
406874,
406875,
406876,
406903,
},
["[DNT] Sniff - No Targets"] = {
406877,
},
["Infusão Corrosiva"] = {
406878,
406886,
407680,
408840,
},
["Presença Abrasadora"] = {
406879,
406885,
},
["[DNT] Summon Kelp Elemental"] = {
406880,
},
["[DNT] Summon Lasher"] = {
406881,
417629,
},
["[DNT] Summon Mechanical"] = {
406882,
},
["[DNT] Summon Badger"] = {
406883,
},
["[DNT] Summon Sulfur Worm"] = {
406884,
},
["Chama Sombria Atiçada"] = {
406887,
},
["Acordo Flamejade"] = {
406888,
},
["Surtos Selvagens"] = {
406890,
},
["[DNT] Close to Smell"] = {
406892,
},
["[DNT] Close to Smell 2"] = {
406893,
},
["Self-Kill [DNT]"] = {
406894,
472284,
},
["Acordo Feério"] = {
406896,
},
["Vulcanismo"] = {
406904,
},
["Bomba de Polaridade"] = {
406905,
406906,
407005,
},
["Quitina Regenerativa"] = {
406907,
},
["Fim Derretido"] = {
406908,
406909,
406910,
406926,
},
["Cauterização Brutal"] = {
406911,
},
["[DNT] Rune Effect"] = {
406912,
},
["Event if LQ07 Q03b/04 Both Accepted [DNT]"] = {
406913,
},
["Incendiar!"] = {
406914,
},
["[DNT] Kill Credit: Clue"] = {
406932,
},
["[DNT] Paint Pool Green"] = {
406948,
},
["Pintura Vermelha"] = {
406950,
},
["[DNT] Paint Pool Red"] = {
406952,
},
["[DND] Envoy Task Timer"] = {
406955,
},
["[DND] Envoy Task Timer Visible"] = {
406956,
},
["Percursos Temporais"] = {
406958,
406961,
409965,
410085,
412730,
413071,
413163,
413164,
413186,
413197,
413201,
413325,
413392,
413415,
413417,
413642,
413983,
413986,
414383,
415128,
415268,
415269,
415787,
415803,
415804,
415806,
415808,
416281,
416283,
417407,
417470,
417471,
417483,
417485,
417502,
417865,
418164,
419647,
419900,
419902,
419943,
420020,
420738,
420773,
421079,
424299,
454826,
},
["Criar Poção Elemental Fugaz do Poder Extremo"] = {
406966,
406967,
406968,
},
["Disparo de Arcobalista"] = {
406969,
406976,
411711,
411712,
411871,
},
["[DNT] Coalescing Soul"] = {
406987,
},
["Ejeção Corrosiva"] = {
406994,
406995,
406998,
407026,
407027,
},
["10.1 - Professions - Jewelcrafting - Legendary - Unlearn Crafter Legendary Recipe"] = {
406996,
},
["Evocar Orbe de Defesa Automatizada"] = {
407004,
},
["Bomba de Polaridade Taca-fácil"] = {
407006,
407019,
407020,
},
["Ventania Cruel"] = {
407009,
407017,
},
["Não é Comestível"] = {
407013,
468482,
},
["Linguado Proibido"] = {
407018,
},
["Kill Credit to Tap List [DNT]"] = {
407021,
},
["[DNT] Play Scene - UEP"] = {
407022,
413090,
},
["Tempestade de Fogo Fulgurante"] = {
407024,
407219,
407223,
407226,
},
["Bomba de Piche Grudento"] = {
407028,
407031,
407032,
407033,
},
["Fúria dos Zaqali"] = {
407030,
},
["Evocar Âmbar-gris"] = {
407034,
},
["Escondido no Caos"] = {
407036,
410200,
},
["Tocado pela Realidade"] = {
407037,
411518,
},
["(DNT) Scouting Scope"] = {
407038,
},
["Energizar Sombras"] = {
407039,
},
["Oração Cauterizante"] = {
407040,
407041,
407043,
},
["Tiro Fedorento"] = {
407045,
},
["Evocar Bolsa Malcheirosa"] = {
407052,
},
["Infiltração de Praga"] = {
407057,
407073,
407099,
407147,
445988,
},
["Despawn All Clones, Cancel Aura, Cancel Conversation [DNT]"] = {
407059,
},
["Chamas Reverentes"] = {
407060,
407061,
407062,
},
["Surpresa de Pedra"] = {
407063,
407066,
},
["Segurando Ingrediente"] = {
407064,
1276069,
},
["Impulso da Luz"] = {
407065,
407067,
},
["Raios de Angústia"] = {
407068,
407069,
},
["Q04 - Inspect Broken Spear - Kill Credit"] = {
407070,
},
["Q04 - Inspect Pile of Ashes - Kill Credit"] = {
407071,
},
["Q04 - Help Bury Centaur - Kill Credit"] = {
407072,
},
["Tracking Quest [DNT]"] = {
407075,
407076,
407078,
407079,
407083,
407084,
441842,
441843,
465734,
},
["Enterrando um Shikaar Corajoso"] = {
407081,
},
["Memória de um Ferreiro"] = {
407082,
},
["Cheddar Caridoso"] = {
407089,
407100,
407515,
},
["Início da Emboscada 001"] = {
407091,
},
["Esporos em Decomposição Imediata"] = {
407092,
},
["Fim da Emboscada 001"] = {
407094,
},
["(DNT) Carrying Crate"] = {
407103,
},
["[DNT] Summon Rock Worm"] = {
407104,
},
["Tremor Violento"] = {
407107,
407108,
407110,
},
["[DNT] Runestone"] = {
407113,
},
["Shadowflame RP bolt [DNT]"] = {
407115,
},
["[DND] Sheathe Grappling Hook"] = {
407117,
},
["[DND] Grappling Hook Visual"] = {
407118,
},
["[DND] Launch Grappling Hook"] = {
407119,
},
["Imolar"] = {
407121,
},
["Armadura da Forja Dracônica"] = {
407127,
},
["Drop Sword [DNT]"] = {
407128,
},
["Drop Helmet [DNT]"] = {
407133,
},
["[DNT] Bolster"] = {
407134,
},
["S1 - Battle RP Set Up - Credit"] = {
407135,
},
["Drop Breastplate [DNT]"] = {
407136,
},
["[DNT] RTC - TSC"] = {
407138,
},
["Drop Shoulder [DNT]"] = {
407139,
},
["Drop Gloves [DNT]"] = {
407141,
},
["Armas da Forja Dracônica"] = {
407143,
},
["Filhotinho de Pelâmbar Espoleta"] = {
407145,
},
["[DNT] Tracking Quest Check"] = {
407151,
},
["[DNT] Test Sound VO with Stereo Sweetener"] = {
407155,
},
["[DND] Special Handhold"] = {
407158,
},
["Apoderamento da Praga"] = {
407159,
},
["Trevas Velozes"] = {
407160,
407182,
407207,
407210,
407220,
407221,
410984,
413230,
},
["Dracotista Coalescente Imaculada"] = {
407161,
},
["Início da Emboscada 002"] = {
407162,
},
["Lançar Bolha de Cheiro"] = {
407163,
407190,
407349,
407352,
407423,
407425,
407435,
407438,
},
["Fim da Emboscada 002"] = {
407164,
},
["Recalibrador de Ordem Inspirado"] = {
407170,
},
["10.1 - Professions - Engineering - Legendary - Unlearn Crafter Legendary Recipe"] = {
407171,
},
["[DNT] Ping Wave Controller (Start)"] = {
407172,
},
["Teleportar para Floresta do Canto Cristalino"] = {
407175,
},
["Memória de um Joalheiro"] = {
407178,
},
["Memória de um Engenheiro"] = {
407179,
},
["Pegar Bolha de Cheiro"] = {
407183,
407350,
407424,
407436,
},
["Lançar Copo de Orvalho"] = {
407184,
},
["Kill Credit Backup [DNT]"] = {
407185,
},
["Teleport to Safety [DNT]"] = {
407186,
},
["Kill Credit: Wave Start [DNT]"] = {
407188,
},
["Memórias Antigas de Joalheria"] = {
407194,
},
["Memórias Antigas de Engenharia"] = {
407195,
},
["Morteiro Volátil"] = {
407204,
407205,
407312,
419637,
},
["Castiçal"] = {
407206,
},
["[DNT] Mushrooms in Box Visual"] = {
407209,
},
["Pegada de Garra"] = {
407211,
407212,
407230,
},
["Perda de Essência"] = {
407217,
},
["[DNT] Total Progress"] = {
407224,
},
["[DNT] 1 Current Bounces"] = {
407225,
},
["[DNT] Carrying Black Egg"] = {
407227,
},
["[DNT] Cancel Carrying Black Egg"] = {
407228,
},
["[DNT] Award Credit"] = {
407229,
},
["[DNT] Carrying Obsidian Hatchling"] = {
407231,
},
["[DNT] Cancel Carrying Black Egg + Summon"] = {
407232,
},
["Teleporte para Theramore"] = {
407233,
},
["Esporos Suspeitos"] = {
407237,
407240,
407241,
},
["[DNT] Bunny Periodic Backup Check"] = {
407238,
},
["[DNT] Client Scene: EEE"] = {
407239,
},
["Favorecimento dos Aspectos"] = {
407243,
},
["Favorecimento do Aspecto Bronze"] = {
407244,
},
["Ira dos Anciãos"] = {
407245,
407249,
407251,
407258,
},
["Redemoinho de Bananas"] = {
407250,
1240350,
},
["Kill Credit: Wave Complete [DNT]"] = {
407252,
},
["Favorecimento do Aspecto Negro"] = {
407254,
},
["Ativar Trevas Velozes"] = {
407265,
},
["[DNT] Carrying Red Egg"] = {
407266,
},
["[DNT] Cancel Carrying Red Egg"] = {
407267,
},
["[DNT] Carrying Ruby Hatchling"] = {
407268,
},
["Event if LQ07 Q06 Ready to Turn in [DNT]"] = {
407269,
},
["[DNT] Cancel Carrying Red Egg + Summon"] = {
407270,
},
["[DNT] Carrying Bronze Egg"] = {
407271,
},
["[DNT] Carrying Green Egg"] = {
407272,
},
["[DNT] Carrying Blue Egg"] = {
407273,
},
["[DNT] Cancel Carrying Bronze Egg"] = {
407274,
},
["Respeitado pela Angra do Butim"] = {
407275,
},
["[DNT] Cancel Carrying Green Egg"] = {
407276,
},
["[DNT] Cancel Carrying Blue Egg"] = {
407277,
},
["[DNT] Carrying Bronze Hatchling"] = {
407278,
},
["[DNT] Carrying Emerald Hatchling"] = {
407279,
},
["[DNT] Carrying Azure Hatchling"] = {
407280,
},
["[DNT] Cancel Carrying Bronze Egg + Summon"] = {
407281,
},
["[DNT] Cancel Carrying Green Egg + Summon"] = {
407282,
},
["[DNT] Cancel Carrying Blue Egg + Summon"] = {
407283,
},
["[DNT] Garrison: Fix-Up Script"] = {
407286,
},
["Leque de Facas Selvagens"] = {
407289,
},
["Wrathion Walkaway - Kill Credit"] = {
407291,
},
["Estouro Tenebroso"] = {
407292,
},
["Leave Vehicle Ping Summons [DNT]"] = {
407301,
},
["Explosão Imbuída"] = {
407302,
},
["Cosmetic - Void Elemental Spawn [DNT]"] = {
407305,
},
["Projétil de Estilhaços"] = {
407316,
407317,
},
["Lumepicho de Zaralek"] = {
407319,
},
["[DNT] Pressure Plate Activated"] = {
407322,
},
["Lumepó de Zaralek"] = {
407326,
},
["Pó Entorpecedor"] = {
407331,
407332,
},
["[DNT] Push Loot Key"] = {
407342,
409017,
},
["[DNT] Fenris Isle"] = {
407344,
},
["[DNT] 2 Current Bounces"] = {
407353,
},
["Pisar no Garra-de-magma Bebê"] = {
407355,
},
["Aura de Garra-de-magma Bebê"] = {
407356,
},
["Stasis [DNT]"] = {
407358,
},
["Explosão de Magma"] = {
407359,
407369,
407372,
},
["[DNT] Update"] = {
407360,
407727,
418111,
421584,
},
["S2 - Earth Portal 1 - Open"] = {
407361,
},
["S3 - Fire Portal 1 - Open"] = {
407362,
},
["S3 - Fire Portal 2 - Open"] = {
407363,
},
["Restos Erráticos"] = {
407364,
},
["S3 - Fire Portal 3 - Open"] = {
407365,
},
["[DNT] Debug Nelth Phase"] = {
407374,
},
["Kill Credit: Shield 1 [DNT]"] = {
407375,
},
["Conversa de Voraxiano"] = {
407376,
407384,
407386,
407387,
},
["Kill Credit: Shield 2 [DNT]"] = {
407377,
},
["Lepidez Tempestuosa"] = {
407378,
},
["Evocar Patrulheiro"] = {
407380,
407383,
},
["Lepidez Ígnea"] = {
407381,
},
["Fim do Kosh'harg"] = {
407382,
},
["Lepidez Telúrica"] = {
407385,
},
["Destroy Quest Item: Renown 11 (Forbidden Reach)"] = {
407388,
},
["Cataloger's Camera [DNT]"] = {
407392,
},
["[DNT] Kite Piece Invis"] = {
407394,
},
["[DNT]Trigger Cinnam to Walk"] = {
407397,
},
["Indumentária: Paramentos do Diplomata Marenato"] = {
407401,
},
["[DNT] Slow 60%"] = {
407403,
},
["[DNT] Ping Kite Piece 001"] = {
407407,
},
["[DNT] Ping Kite Piece 002"] = {
407408,
},
["[DNT] Ping Kite Piece 003"] = {
407409,
},
["Ferramenta de Mineração Titânica"] = {
407410,
},
["[DNT] Ping Kite Piece 004"] = {
407411,
},
["Carta de Controle Titânica"] = {
407418,
},
["Tremor Contínuo"] = {
407420,
},
["Distribuição de Pedregulho"] = {
407422,
},
["[DNT] 3 Current Bounces"] = {
407427,
},
["Lascardente Instável"] = {
407431,
},
["Atenuação do Fogo"] = {
407434,
},
["[DNT] 4 Current Bounces"] = {
407439,
},
["Anéis Vinculantes"] = {
407440,
},
["Left [DNT]"] = {
407443,
},
["Center [DNT]"] = {
407444,
},
["Right [DNT]"] = {
407445,
},
["Lascardente Temperado"] = {
407446,
},
["Honeypelt Hold Out Bait - Cosmetic"] = {
407447,
},
["Remove Visual [DNT]"] = {
407449,
},
["Pegar Isca Pungente"] = {
407451,
},
["[DNT] Award Credit 2"] = {
407454,
},
["[DNT] Ping Emberthal 5"] = {
407456,
},
["Q07a - Relic Name Override"] = {
407458,
},
["Q07a - Relic 1 - Kill Credit"] = {
407459,
},
["Q07a - Relic 2 - Kill Credit"] = {
407460,
},
["Q07a - Relic 3 - Kill Credit"] = {
407461,
},
["Water Wieldin' Inhibit [DNT]"] = {
407462,
},
["(DNT) Breadcrumb Blocker"] = {
407463,
},
["Horrores Espectrais"] = {
407469,
},
["Olho da Mente"] = {
407470,
},
["Titan Vault Personal Phase 2"] = {
407473,
},
["Despawn Personal Phase 2"] = {
407474,
},
["Golpe Templário"] = {
407480,
444722,
1260091,
},
["[DND] Fade To Black and Teleport to Caldera"] = {
407482,
},
["Mochila Impactante"] = {
407483,
407695,
},
["Perky Amberfur Pup: Target Selector [DNT]"] = {
407484,
},
["Obnoxious Assault [DNT]"] = {
407485,
},
["[DNT] Unlock"] = {
407489,
410846,
463756,
},
["Ataque de Filhotes"] = {
407490,
},
["Roland"] = {
407492,
},
["[DNT] Lock Chest"] = {
407494,
},
["[DNT] Complete Tutorial"] = {
407495,
},
["[DNT] Periodic Say Random"] = {
407498,
},
["Enterrando um Shikaar Caído"] = {
407500,
},
["Amostra de Saque"] = {
407505,
407511,
411196,
411199,
},
["Disruption [DNT]"] = {
407506,
},
["Carregando uma Amostra de Minério Curiosa"] = {
407510,
411213,
411214,
},
["Libertação Vinculada ao Calor"] = {
407512,
},
["Complete and Reset [DNT]"] = {
407513,
},
["Largar Peça"] = {
407518,
407520,
407525,
407526,
411185,
411190,
411192,
411193,
},
["Carregando uma Peça Titânica"] = {
407519,
411176,
},
["Foco do Bradachamas"] = {
407523,
407524,
407536,
},
["Acionar Planador"] = {
407527,
},
["Q05 - Finish Scenario - Kill Credit"] = {
407532,
},
["Party's Over [ DNT]"] = {
407533,
},
["Scenario Transition - 2 - RTC"] = {
407534,
},
["Acionar Sapadores Goblins"] = {
407535,
407592,
},
["Explosão de Bradachamas"] = {
407537,
},
["Q05 - End Scenario RTC"] = {
407538,
411844,
412426,
412616,
},
["[DNT] Mushrooms in Box Visual 1"] = {
407541,
},
["[DNT] Mushrooms in Box Visual 2"] = {
407557,
},
["[DNT] Mushrooms in Box Visual 3"] = {
407558,
},
["[DNT] Mushrooms in Box Visual 4"] = {
407559,
},
["[DNT] Mushrooms in Box Visual 5"] = {
407560,
},
["[DNT] Mushrooms in Box Visual 6"] = {
407561,
},
["Chama Astral"] = {
407562,
407564,
407576,
},
["Rivalidade Potencializada"] = {
407563,
407567,
},
["[DNT] Mushrooms in Box Visual 7"] = {
407565,
},
["[DNT] Fenris Keep"] = {
407574,
},
["Local to 0 [DNT]"] = {
407578,
},
["Chamas Amontoadas"] = {
407589,
},
["[DNT]Scent Trail 1 Area Fill"] = {
407598,
},
["Moldura Forjada em Magma"] = {
407600,
},
["Finish Niffen Cave Dive Tutorial [DNT]"] = {
407603,
},
["Pressure Plate Niffen Cave Dive Tutorial Kill Credit [DNT]"] = {
407604,
},
["Convergência de Sombras"] = {
407605,
407611,
407640,
},
["Lava Espumante"] = {
407606,
407607,
407609,
407622,
407629,
407633,
411825,
},
["Transferência Maligna"] = {
407612,
407616,
407623,
407630,
407637,
407825,
407826,
407830,
407860,
407923,
408355,
413416,
413422,
413454,
413457,
413463,
413466,
413468,
413469,
413471,
413472,
413535,
413537,
413543,
413614,
413615,
415085,
415097,
415099,
415106,
415108,
415109,
415114,
415116,
415118,
415120,
415121,
415122,
415123,
415124,
415125,
415126,
415127,
415139,
415576,
420247,
420249,
420258,
},
["Cave C Avoidance [DNT]"] = {
407625,
},
["Voando Livre"] = {
407638,
},
["[DNT] Drummer Cosmetic Aura"] = {
407639,
},
["Ira de Djaruun"] = {
407641,
},
["[DNT] Despawn Boss Time"] = {
407645,
1279736,
1280887,
},
["[DNT] Boss Time"] = {
407646,
1279732,
},
["Prerrogativa do Sapador"] = {
407651,
419639,
},
["Propagar Esporo"] = {
407659,
},
["[DNT] Myrrit Vehicle Test"] = {
407660,
},
["Phase 1 Detector"] = {
407661,
},
["Não Morra na Praia"] = {
407663,
407710,
407712,
407721,
},
["Phase 2 Detector"] = {
407664,
},
["Overload - Metamorphic (DNT)"] = {
407670,
},
["Earth Circle [DNT]"] = {
407671,
},
["Fire Circle [DNT]"] = {
407672,
},
["[DNT] Maintain Placed Myrrit"] = {
407674,
},
["Infusão de Lava"] = {
407678,
407692,
428472,
428473,
428589,
},
["Infusão de Terra"] = {
407679,
407693,
},
["[DNT] Sniff Highlight"] = {
407683,
},
["[DNT] Cancel Sniff Highlight"] = {
407685,
},
["Wave 1 Complete [DNT]"] = {
407686,
},
["(DNT) Player's a Friendly"] = {
407687,
},
["(DNT) Cosmetic Ready2H"] = {
407688,
},
["Wave 2 Complete [DNT]"] = {
407689,
},
["Wave 3 Complete [DNT]"] = {
407690,
},
["Wave 4 Complete [DNT]"] = {
407691,
},
["Channeling Fire [DNT]"] = {
407694,
419625,
421071,
421472,
422247,
428426,
},
["Channeling Earth [DNT]"] = {
407696,
},
["Parcialmente Evocado"] = {
407702,
},
["Pelego Ígneo"] = {
407704,
407768,
407770,
},
["Proteção de Aberrus"] = {
407707,
},
["[DNT]Aurantia Guardian Summon"] = {
407709,
},
["[DNT]Aurantia Guardian Maintain Aura"] = {
407711,
},
["Carregando um Estilhaço de Pilar"] = {
407723,
408200,
408289,
},
["Earth Incomplete [DNT]"] = {
407724,
},
["Fire Incomplete [DNT]"] = {
407725,
},
["[DNT]Aurantia Pre Guardian Conversation"] = {
407726,
},
["Sombra Partida"] = {
407728,
407842,
1244302,
1244303,
},
["Queda de Estilhaço de Pilar"] = {
407729,
408292,
},
["Queda de Pedra do Altar"] = {
407730,
408189,
},
["Selecionar um Chefe Djaradin"] = {
407732,
},
["Cheirovisão"] = {
407740,
415024,
},
["[DNT] Flag Niffen Cave Account Tracking"] = {
407744,
},
["talk to olaf credit [ DNT]"] = {
407746,
},
["Wave End Generate Event [DNT]"] = {
407748,
},
["Lamber Cristais"] = {
407749,
},
["Selecionar Vakan para Energizar"] = {
407752,
},
["[DNT] Start rando convo"] = {
407753,
},
["Selecionar Gholna para Energizar"] = {
407759,
},
["Baleog Found credit [ DNT]"] = {
407761,
},
["Baleog Poked credit [DNT]"] = {
407762,
},
["Fúria da Caldeira"] = {
407763,
},
["Feeding [DNT]"] = {
407764,
},
["Shadowflame RP bolt dummy aura [DNT]"] = {
407766,
413600,
},
["Finish [DNT]"] = {
407769,
},
["[DNT] Aggro Sporemoths"] = {
407773,
},
["(DNT) Fire Ballista A"] = {
407781,
},
["Cabeça Sorridente de Fyrakk"] = {
407785,
},
["Muralha Mágica"] = {
407789,
},
["Partir Sombra"] = {
407790,
407793,
},
["Fúria Fulgurante"] = {
407795,
407879,
407911,
411843,
455111,
455116,
455119,
455121,
455124,
},
["(DNT) Fire Ballista B"] = {
407807,
},
["(DNT) Fire Ballista C"] = {
407809,
},
["(DNT) Fire Ballista D"] = {
407810,
},
["Aprendiz de Alexstrasza"] = {
407814,
},
["Baluarte Fundido"] = {
407815,
407818,
},
["[DNT]Center Conduit Activate Visual"] = {
407824,
},
["Permissão de Barra Limpa"] = {
407827,
},
["Q06a - Spot 1 All Clear"] = {
407828,
},
["Q06a - Spot 2 All Clear"] = {
407829,
},
["Parada Guinchadora"] = {
407831,
407837,
407840,
},
["Q06a - Spot 1 - Mob Ping"] = {
407833,
},
["Q06a - Spot 2 - Mob Ping"] = {
407834,
},
["(DNT) Start Conversation (Ebyssian Start)"] = {
407843,
},
["Wake up! [ DNT]"] = {
407844,
},
["Rededicando"] = {
407846,
},
["[DNT] Instant Cooldowns"] = {
407849,
},
["Inspirado!"] = {
407850,
427578,
1264976,
},
["Channel: Carry Beastling [DNT]"] = {
407859,
},
["Penedo de Terra"] = {
407865,
407868,
},
["Planejamento do Futuro"] = {
407866,
420358,
},
["Anacronismo"] = {
407869,
},
["Atração dos Kobolds"] = {
407871,
407873,
},
["Picture Taken [ DNT]"] = {
407872,
},
["talk to Eric credit [ DNT]"] = {
407875,
},
["Eric Found credit [ DNT]"] = {
407877,
},
["Tracker Aura [DNT]"] = {
407882,
},
["Success Ping + KC [DNT]"] = {
407883,
},
["Sound [DNT]"] = {
407885,
407889,
407934,
},
["Câmera de Eric"] = {
407886,
407887,
407901,
},
["Rochas Drogbares"] = {
407895,
407896,
},
["[DNT]Effie Clues Kill Credit"] = {
407898,
},
["Pedras Drogbares"] = {
407903,
407904,
407907,
},
["[DEP]"] = {
407905,
},
["Entrega!"] = {
407908,
407910,
474768,
},
["[DNT]Cancel Aurantia Guardian"] = {
407909,
},
["Poder dos Drogbares"] = {
407913,
407914,
407939,
},
["Caos dos Kobolds"] = {
407916,
},
["Destruição de Ébano"] = {
407917,
408270,
408420,
},
["Chaminha"] = {
407918,
},
["Realidade Cindida"] = {
407919,
411575,
},
["Brasito"] = {
407921,
},
["Whelpling Shadowflame Crest Fragment Acquisition Kill Credit [DNT]"] = {
407922,
},
["Vazante"] = {
407924,
},
["Zapinho Lazúli"] = {
407926,
},
["[DNT] Kiln Tempering"] = {
407928,
},
["Zapinho Esmeralda"] = {
407930,
},
["Annuna"] = {
407932,
414181,
},
["Zapinho Carmesim"] = {
407933,
},
["Zapinho Bronze"] = {
407935,
},
["(DNT) Kill Credit - Dragon Nests Cage Opened"] = {
407941,
},
["Enter Prototype (DNT)"] = {
407943,
},
["Alface"] = {
407946,
},
["Foguetes de Chama Sombria"] = {
407949,
408011,
454750,
},
["Byrn"] = {
407955,
},
["Barra de Poção"] = {
407970,
407971,
},
["Materiais Impregnados"] = {
407974,
},
["[DNT] Key in Mouth Visual"] = {
407976,
},
["Ventos Necróticos"] = {
407978,
407996,
408003,
408006,
408007,
408008,
415254,
415259,
},
["Terra Fendida"] = {
407979,
407980,
407990,
},
["[DNT] Enable Ebon Destruction"] = {
407981,
},
["Lava Quente"] = {
407982,
},
["[DNT] Enable Sunder Shadow"] = {
407985,
},
["Crolusco Perturbado"] = {
407987,
},
["Maripó Perturbada"] = {
407997,
},
["Asaxisto Perturbado"] = {
407998,
},
["Statue Check [DNT]"] = {
407999,
},
["Estilhaços Contaminados"] = {
408000,
},
["Cascalhos Contaminados"] = {
408001,
},
["Lócus Tectônico"] = {
408002,
},
["Deslocamento de Impulso"] = {
408004,
408005,
},
["Burning Eyes [DNT]"] = {
408012,
},
["Impacto do Foguete de Chama Sombria"] = {
408015,
},
["Burning Breath [DNT]"] = {
408016,
},
["Mosquitante Jade"] = {
408023,
},
["Necrogelo"] = {
408026,
408029,
408038,
408044,
408051,
408084,
413605,
415448,
},
["Lorde Stantley"] = {
408027,
},
["Lagostrok Selvagem"] = {
408032,
},
["[DNT]Final Aurantia Move Spell"] = {
408033,
},
["Cheddar"] = {
408036,
},
["[DNT] Talking Head Conversation Step 2b"] = {
408037,
},
["Devorador de Lagostrok"] = {
408039,
},
["[DNT] Talking Head Conversation Step 11"] = {
408040,
},
["[DNT] Talking Head Conversation Step 13"] = {
408041,
},
["Ordenhada Recentemente"] = {
408045,
},
["Tocaieiro Abissal"] = {
408048,
},
["Gambiarra: Foguetes de Chama Sombria"] = {
408052,
},
["Q07b - Bait Placed"] = {
408053,
},
["Colocar Isca Pungente"] = {
408056,
},
["Q07b - Boss' Credit Catch Up"] = {
408057,
},
["Fixate [DNT]"] = {
408058,
},
["[DNT] Complete Treasure Mouse 1"] = {
408059,
},
["Djaradin em Atividade"] = {
408060,
408159,
408178,
408179,
},
["[DNT] Update Interactions"] = {
408061,
420198,
420208,
420209,
421238,
421270,
421500,
421730,
421742,
421743,
421786,
421802,
421822,
421824,
421874,
421895,
422317,
423589,
424244,
424245,
424246,
429044,
458742,
1320809,
},
["Tocaieiro Mordelisca"] = {
408062,
},
["[DNT] Complete Treasure Mouse 2"] = {
408065,
},
["Punho de M.L.S."] = {
408067,
408231,
},
["[DNT] Complete Treasure Mouse 3"] = {
408068,
},
["[DNT] Complete Treasure Mouse 4"] = {
408069,
},
["Fervor do Metamorfo"] = {
408071,
},
["[DNT] Burrow Highlight"] = {
408074,
},
["[DNT] Cancel Burrow Highlight"] = {
408075,
},
["[DNT] Place Highlight"] = {
408077,
},
["[DNT] Cancel Place Highlight"] = {
408078,
},
["Paulinho"] = {
408081,
},
["Burner Interact Blocked [DNT]"] = {
408082,
},
["Coalescência de Chama Sombria"] = {
408085,
},
["Pegar Chave do Baú"] = {
408086,
},
["Palavras Debilitantes"] = {
408087,
},
["Rango"] = {
408088,
},
["Doença Debilitante"] = {
408089,
},
["Enxame Debilitante"] = {
408090,
},
["Fogo Liberto"] = {
408094,
},
["[DNT] Apply Area Trigger"] = {
408098,
408174,
408369,
408841,
409068,
409102,
409117,
409120,
409123,
409133,
409135,
409138,
409140,
409142,
409143,
409144,
409145,
409150,
409151,
409153,
409154,
418434,
418546,
420590,
424977,
432668,
436804,
437225,
},
["Iniciar Teste de Ritual"] = {
408099,
},
["Miloh"] = {
408100,
},
["Aura de Rolamento"] = {
408101,
},
["Amador"] = {
408108,
},
["Lesk"] = {
408110,
},
["Cena da Conversa de RP da Entrada de Aberrus 7"] = {
408111,
},
["Cena da Conversa de RP da Entrada de Aberrus 8"] = {
408112,
},
["Cena da Conversa de RP da Entrada de Aberrus 9"] = {
408113,
},
["[DNT] Inside Bubble Limiter"] = {
408114,
},
["Play Incense Music [DNT]"] = {
408115,
},
["Cena da Conversa de RP da Entrada de Aberrus 10"] = {
408116,
},
["Justiça Caótica"] = {
408123,
},
["Cancel Fixate [DNT]"] = {
408125,
},
["Arcano Caótico"] = {
408126,
},
["Raiva Dragônica Caótica"] = {
408127,
},
["Fúria Caótica"] = {
408128,
},
["Jerrie"] = {
408130,
},
["Véu Rompido"] = {
408131,
410822,
},
["[DNT]Aura for POI Blob Condition A Bitter Pill to Swallow"] = {
408137,
},
["[DNT]Cancel Dead Swallow Aura"] = {
408138,
},
["Putribafo Incinerante"] = {
408139,
408140,
408141,
408177,
413596,
413616,
},
["Mostrar Ganhos"] = {
408143,
},
["[DNT] Crystal Visual"] = {
408145,
466156,
},
["Fusão Infernal"] = {
408147,
},
["[DNT] Revert Tutorial status"] = {
408148,
},
["Concha Diamante"] = {
408150,
},
["Cena da Conversa de RP da Entrada de Aberrus 11"] = {
408152,
},
["Tímido"] = {
408153,
},
["Cena da Conversa de RP da Entrada de Aberrus 13"] = {
408154,
},
["07b - final credit"] = {
408155,
408156,
},
["Thimblerig"] = {
408158,
},
["Matreiro"] = {
408161,
},
["Cena da Conversa de RP da Entrada de Aberrus 14"] = {
408162,
},
["Concha Rosa"] = {
408163,
},
["Cena da Conversa de RP da Entrada de Aberrus 15"] = {
408164,
},
["Leskee"] = {
408165,
},
["Cena da Conversa de RP da Entrada de Aberrus 16"] = {
408166,
},
["[DNT] Snail Mount Speed 100"] = {
408168,
},
["Cena da Conversa de RP da Entrada de Aberrus 17"] = {
408170,
},
["[DNT] Fight Credit"] = {
408175,
},
["[DNT] Cataloging Run Starting Point"] = {
408176,
},
["Bolha Sulfurosa"] = {
408180,
},
["Q06a - Stop Spot 3 Conversation"] = {
408181,
},
["Erupção Convergente"] = {
408182,
408190,
408193,
408215,
408219,
408225,
},
["Helpful Elemental - Summon [DNT]"] = {
408185,
417372,
417996,
422453,
},
["Helpful Elemental - Maintain[DNT]"] = {
408186,
417373,
417997,
422454,
},
["Cascalhos Perturbados"] = {
408187,
},
["Carregando uma Pedra Resiliente"] = {
408188,
408192,
408300,
408301,
},
["Elemental Furioso"] = {
408195,
408196,
408197,
439866,
},
["Restauração de Altar"] = {
408198,
},
["Ping Clones [DNT]"] = {
408199,
},
["Cena da Conversa de RP da Entrada de Aberrus 18"] = {
408205,
},
["Cena da Conversa de RP da Entrada de Aberrus 19"] = {
408206,
},
["Cena da Conversa de RP da Entrada de Aberrus 20"] = {
408207,
},
["Cena da Conversa de RP da Entrada de Aberrus 21"] = {
408208,
},
["Cena da Conversa de RP da Entrada de Aberrus 22"] = {
408209,
},
["Cena da Conversa de RP da Entrada de Aberrus 23"] = {
408210,
},
["Cena da Conversa de RP da Entrada de Aberrus 25"] = {
408211,
},
["Cena da Conversa de RP da Entrada de Aberrus 26"] = {
408212,
},
["Cena da Conversa de RP da Entrada de Aberrus 27"] = {
408213,
},
["Cena da Conversa de RP da Entrada de Aberrus 28"] = {
408214,
},
["Destruição Convergente"] = {
408216,
},
["Remover DpTs"] = {
408217,
416134,
416136,
416675,
416706,
},
["Dracoleante Sinuoso: Armadura Prata e Azul"] = {
408218,
},
["Dracoleante Sinuoso: Armadura Amarelo e Prata"] = {
408220,
},
["Dracoleante Sinuoso: Cabelo Branco"] = {
408221,
},
["Dracoleante Sinuoso: Chifre Curvado no Queixo"] = {
408222,
},
["Dracoleante Sinuoso: Placas de Garganta Pequenas"] = {
408223,
},
["Orbe Convergente"] = {
408224,
},
["10GFX_VoidCosmic_Shader"] = {
408232,
},
["Conceder Pedra-de-weyrn"] = {
408233,
410318,
410334,
410502,
410504,
410508,
410513,
},
["Ativar Pedra-de-weyrn"] = {
408234,
},
["[DNT] Test Sound Infinite Dragon Channel Beam"] = {
408235,
},
["[DNT] Test Sound Infinite Dragon Nova Heavy"] = {
408237,
},
["[DNT] Totem Visual 2"] = {
408238,
},
["[DNT] Test Sound Infinite Dragon Channel Omni"] = {
408243,
},
["Portal Cosmetic (5 sec duration)"] = {
408244,
},
["Asaxisto Crispado"] = {
408251,
},
["Asaxisto Borralheiro"] = {
408252,
},
["Asaxisto Voraz"] = {
408253,
},
["Devorador Asaxisto"] = {
408254,
},
["Demônios Dominantes"] = {
408256,
},
["Salvera"] = {
408257,
411721,
411722,
},
["Elementos Dominantes"] = {
408259,
},
["Técnica Dominante"] = {
408260,
},
["Feras Dominantes"] = {
408262,
},
["Skaarn"] = {
408264,
},
["Fragofídio de Jade"] = {
408265,
},
["Destruição de Essência"] = {
408268,
},
["Runa Sibilante"] = {
408271,
409654,
409659,
409660,
},
["Runa Vantus: Aberrus, o Crisol Sombrio"] = {
408272,
409611,
410290,
410291,
},
["[DNT] Blue Crystal Visual"] = {
408274,
},
["Contrato: Farins de Argília"] = {
408278,
409664,
409665,
409666,
},
["Guardian Transition [DNT]"] = {
408280,
408286,
408295,
408348,
408349,
408350,
408351,
408362,
408363,
408364,
408365,
413213,
413215,
413217,
413234,
413235,
419313,
419314,
419316,
424239,
424240,
424242,
},
["Liga Sombria"] = {
408282,
},
["Aniquilador Arrasador Sombrio"] = {
408283,
408711,
408753,
411024,
411594,
},
["[DNT] Water Bubble Channel Omni"] = {
408287,
},
["Fecho de Cinto Sombrio"] = {
408288,
409669,
409671,
409672,
},
["[DNT] Spawn Cosmetic Aura"] = {
408293,
439188,
},
["Revolvimento..."] = {
408294,
},
["Anel de Resgate Resistente a Calor"] = {
408299,
},
["Paraquedas Reserva"] = {
408304,
409838,
},
["Aquapó"] = {
408308,
},
["Estrela Colidente"] = {
408310,
468978,
468981,
},
["Mariposa Furacórdio"] = {
408311,
},
["Rei da Pista"] = {
408313,
},
["Teluriposa"] = {
408314,
},
["Burning Ice Water Visual"] = {
408315,
},
["Bandagem de Combate Imbuída em Esporos"] = {
408316,
},
["Mariposa Lacrimosa"] = {
408317,
},
["Manto de Esporos Ondulante"] = {
408318,
408391,
410230,
410231,
410232,
410233,
415571,
426944,
428427,
},
["[DNT] Yellow Crystal Visual"] = {
408320,
},
["Linha Temporal Sagrada"] = {
408321,
},
["[DNT] Send Yellow Crystal"] = {
408322,
},
["Rithro"] = {
408323,
},
["Nelthara"] = {
408325,
},
["Broquel de Impacto Sombrio"] = {
408326,
408392,
410227,
410228,
},
["Recuo da Hora de Ninar"] = {
408327,
},
["Sênega"] = {
408328,
},
["Axel"] = {
408330,
},
["Ping Passenger 2 [DNT]"] = {
408331,
},
["Kromos"] = {
408332,
},
["[DNT] Yellow Beam"] = {
408333,
},
["[DNT] Blue Beam"] = {
408334,
},
["[DNT] Encasing Crystal Shatter"] = {
408338,
},
["Sombras do Predador"] = {
408340,
},
["Capaz de Rolar Aura"] = {
408346,
},
["Força Vampírica"] = {
408356,
},
["[DNT] Marron sent home"] = {
408357,
},
["[DNT] Web Attachment"] = {
408366,
},
["Coração Infernal"] = {
408367,
408370,
408372,
408373,
},
["Ira da Serpe Gélida"] = {
408368,
},
["Teleporte: Pináculo do Vórtice"] = {
408371,
},
["Disfarce de Aroma Adiado"] = {
408374,
},
["Proclamador da Morte"] = {
408377,
},
["Prévia do Cone de Fogo"] = {
408378,
},
["No Local do Ritual"] = {
408380,
},
["Cristal Coberto"] = {
408381,
},
["Míssil Ritual"] = {
408382,
},
["[DNT] Hellsteel Bunker Buster"] = {
408389,
408764,
408772,
408774,
},
["Estatueta de Força Predita"] = {
408397,
},
["Estatueta da Tempestade Iminente"] = {
408398,
},
["Cronoportal"] = {
408401,
408402,
408405,
408406,
413860,
},
["[DNT] Summon Grummle Packer"] = {
408404,
},
["[DNT] Delay"] = {
408407,
421642,
1296187,
},
["Aceleração Lampejante"] = {
408408,
},
["Colocar Pedra Incandescente"] = {
408410,
},
["Prática"] = {
408413,
},
["Restauração Acelerada"] = {
408416,
},
["Restauração do Santuário"] = {
408417,
},
["Alert Security [DNT]"] = {
408418,
},
["Vento da Natureza"] = {
408421,
},
["Nuvem Rebrilhante"] = {
408445,
408463,
},
["Totem de Cura de Iskaara"] = {
408450,
408451,
},
["Marcador de Alvo"] = {
408452,
},
["Brilho!"] = {
408460,
},
["[DNT] Glimmerfish Trigger Area"] = {
408465,
412007,
412008,
},
["Apanhador Farim"] = {
408467,
},
["Predador Revelado"] = {
408468,
411344,
},
["Explosão Errática"] = {
408476,
},
["[DNT] Summon Yak Hide Stitcher"] = {
408489,
},
["Jump Forward [DNT]"] = {
408497,
},
["Mrrrgly Clrrrve"] = {
408499,
408502,
},
["[DNT] Summon Grummle Tanner"] = {
408500,
},
["Alavancagem"] = {
408503,
},
["Regeneração Furiosa"] = {
408504,
},
["Totem da Mina de Ouro"] = {
408512,
},
["[DNT] Water Float"] = {
408520,
},
["Guardião Indomável"] = {
408522,
},
["Chamado da Água"] = {
408526,
},
["Patroclosa Ending Ping [DNT]"] = {
408529,
},
["[DNT]General Trigger Periodic"] = {
408545,
},
["Florescer Tenaz"] = {
408546,
},
["Estilha Brilhosa"] = {
408547,
408564,
408565,
},
["Take Item (DNT)"] = {
408548,
408549,
420900,
420902,
420903,
},
["Emaranhando"] = {
408553,
408555,
408779,
},
["[DNT] Unstable Essence"] = {
408560,
},
["[DNT] Teleport for Vault failsafe"] = {
408561,
},
["Levar Carne"] = {
408563,
},
["[DNT]Stun"] = {
408566,
},
["[DNT] Add Vehicle"] = {
408569,
},
["Infusão Florescente"] = {
408571,
},
["Fogueira de Solstício"] = {
408573,
},
["Teleporte para Valdrakken"] = {
408574,
408746,
},
["Anel de Resgate"] = {
408580,
408814,
409286,
413395,
},
["Pontos de Desafio"] = {
408590,
},
["Step 4 Combat Critical  (DNT)"] = {
408594,
},
["Combinar Estilhaços de Dracotista"] = {
408595,
},
["Teleporte para Chama Sombria Viva"] = {
408596,
},
["Time of Day (DNT)"] = {
408597,
},
["Teleporte para Evolução dos Dracthyr"] = {
408598,
},
["Teleporte para Invasão Zaqali"] = {
408599,
},
["Teleporte para Rashok"] = {
408600,
},
["Teleporte para Zskarn"] = {
408601,
},
["Teleporte para Magmorax"] = {
408602,
},
["Teleporte para Neltharion"] = {
408603,
},
["Teleporte para Comandante-de-escama Sarkareth"] = {
408604,
},
["Impacto de Chama Viva"] = {
408605,
},
["10.1 Underground - Campaign - Ch 6 - Wrathion Seated COSMETIC (SMART)"] = {
408606,
},
["Globo Telúmino"] = {
408607,
408984,
},
["Estilhaço de Cristal Volátil"] = {
408609,
409002,
409003,
},
["[DNT] Spawn Booterang"] = {
408610,
},
["Carapaça de Azorrague Resistente"] = {
408612,
},
["Participante do Desafio"] = {
408615,
},
["10.1 Underground - Campaign - Ch 6 - Sabellian Seated COSMETIC (SMART)"] = {
408617,
},
["[DNT] Spawn Credit Trigger"] = {
408618,
411999,
},
["Rugido Calcinante"] = {
408620,
408624,
},
["Cálamo de Cristalospinha Fraturado"] = {
408625,
408903,
},
["Ventos da Vida"] = {
408626,
},
["Asaxisto Ígneo"] = {
408627,
},
["Water Nova [DNT]"] = {
408628,
},
["[DNT] Whelp Dash"] = {
408629,
408759,
},
["[DNT] Test Sound Shadowflame Bolt"] = {
408630,
408720,
408721,
},
["Patuá de Magma da Forja Dracônica"] = {
408631,
409096,
},
["Contenção Esmeralda"] = {
408632,
},
["Fendas Temporais"] = {
408633,
},
["Retornar ao Reservatório"] = {
408634,
},
["-"] = {
408638,
},
["Brasa do Crepúsculo Agitada"] = {
408641,
408644,
409067,
},
["Capaz de Impulsionar Aura"] = {
408642,
},
["O Reconciliador"] = {
408645,
},
["(DNT) Stun, No Casting, No Fall Dmg"] = {
408646,
1312169,
},
["Asaxisto Cobalto"] = {
408647,
},
["Asaxisto Esquentado"] = {
408648,
},
["Asaxisto de Chama Sombria"] = {
408649,
},
["Asaxisto Catalogado"] = {
408651,
},
["Uivo Fumegante"] = {
408652,
},
["Reboque de Pedregulho"] = {
408653,
},
["Asaxisto Arenoso"] = {
408654,
},
["Farejador de Petiscos"] = {
408655,
},
["Erguendo Peso de Pedra"] = {
408656,
},
["Q06a - Spot 3 - Despawn Clones"] = {
408657,
},
["Capaz de Desviar Aura"] = {
408658,
},
["Ride Aura Seat 1 - For Wrathion"] = {
408662,
},
["[DNT] Ping Wrathion - Mount Up"] = {
408663,
},
["[DNT] Ping Sabellian - Mount Up"] = {
408664,
},
["Brasas Carbonizantes"] = {
408665,
453122,
453338,
},
["Ride Aura Seat 1 - For Sabellian"] = {
408666,
},
["[DNT] Flag Remaining NPE Tutorial Complete"] = {
408669,
},
["Q07b - Start, Spawn Bait"] = {
408672,
},
["Calefação"] = {
408673,
408674,
},
["Guarda de Ferro"] = {
408676,
408677,
},
["Drop Chest [DNT]"] = {
408679,
},
["Minor Find - Bunny Visual [DNT]"] = {
408704,
},
["[DNT] Barrier"] = {
408705,
1314278,
1314279,
},
["[DNT] Channel to Artifact Bunny"] = {
408706,
},
["Fire Missiles to Shadowflame Vial [DNT]"] = {
408707,
408708,
},
["[DNT] Points Full Ping"] = {
408709,
411989,
},
["Pisão de Lesk"] = {
408710,
},
["Chamas Estilhaçadas"] = {
408712,
408713,
408714,
},
["Sombra Farpada"] = {
408715,
408716,
408717,
},
["[DNT] Open Treasure Chest"] = {
408722,
408733,
},
["Q07b - Placed Bait Invis Aura"] = {
408723,
},
["[DNT] Test Sound Shadowflame Channel Omni"] = {
408724,
},
["[DNT] Test Sound Shadowflame Nova Heavy"] = {
408725,
},
["[DNT] Test Sound Shadowflame Channel Beam"] = {
408726,
},
["[DNT] Test Sound Shadowlava Channel Beam"] = {
408727,
},
["[DNT] Test Sound Shadowlava Nova Heavy"] = {
408728,
},
["[DNT] Test Sound Shadowlava Channel Omni"] = {
408729,
},
["[DNT] Test Sound Shadowlava Bolt"] = {
408731,
408732,
408734,
},
["Recolher Papel"] = {
408735,
},
["Por Que Você Pularia Daqui?"] = {
408739,
408741,
},
["Paradoxo"] = {
408742,
413564,
414916,
417543,
417792,
},
["Assistente de Arqueologia"] = {
408745,
415914,
417676,
422161,
422694,
},
["Update Phases / Zone Auras - Nearby Units"] = {
408748,
},
["Mrrrgle Shrrlt"] = {
408749,
},
["Potencial Fervilhante"] = {
408754,
},
["[DNT] Ignara Teleport to Kagni"] = {
408756,
},
["Armada Carmesim"] = {
408760,
},
["Exaustão Rubi"] = {
408761,
},
["Totem Vulcânico"] = {
408767,
408786,
1228141,
1228162,
1230340,
1242036,
1262041,
},
["Lampejo de Inspiração"] = {
408770,
408773,
},
["Escorpiões da Caverna"] = {
408771,
408803,
408810,
},
["Ímpeto Ignífero"] = {
408775,
},
["Parar de Observar"] = {
408780,
},
["Q09/Q10 - Exit Clones - Event"] = {
408781,
},
["Ashkandur, a Queda da Irmandade"] = {
408790,
408791,
},
["Scareloc Viz Aura [DNT]"] = {
408792,
},
["Petiscos de Caracol"] = {
408794,
},
["[DNT] Sarkareth's Oathbinder"] = {
408796,
},
["Empanturrar o Caracol!"] = {
408797,
415048,
},
["Pulso de Lava"] = {
408798,
408799,
},
["Aflição"] = {
408800,
409406,
410498,
},
["[DNT] Channel to Totem"] = {
408812,
},
["Djaruun, Pilar da Chama Anciã"] = {
408815,
408832,
408836,
},
["Scareloc Trigger [DNT]"] = {
408816,
},
["Tunneling Rockborer [DNT]"] = {
408823,
408826,
},
["Montar Riquixá"] = {
408827,
},
["[DNT] Near Spores"] = {
408829,
},
["Colisão Tunelante"] = {
408830,
},
["[DNT] Summon Glowspore"] = {
408837,
},
["Bruma de Mana da Brumina"] = {
408842,
},
["Cosmético RP"] = {
408843,
},
["[DNT] Summon Drums"] = {
408844,
},
["[DNT] Spore Loc Kill Credit"] = {
408845,
},
["Q11 - Cancelar Feitiços"] = {
408846,
},
["Pólen Fúngico"] = {
408847,
408848,
},
["Ping Controller DONT USE ME"] = {
408849,
},
["Create Artifact Loot [DNT]"] = {
408852,
433090,
433091,
},
["Fé Absoluta"] = {
408853,
410183,
},
["Create Red Herring loot [DNT]"] = {
408854,
},
["Shadow Missiles to Shadowflame Vial [DNT]"] = {
408859,
408860,
},
["Fire to Shadowflame Vial Missiles [DNT]"] = {
408861,
408862,
408863,
},
["Shadow to Shadowflame Vial Missiles [DNT]"] = {
408864,
408865,
408866,
},
["Estação de Agrupamento"] = {
408867,
408868,
408943,
},
["Varredura..."] = {
408869,
},
["Voraxian Ping (DNT)"] = {
408870,
},
["[DNT] Aberrus - Sound Reducer - Sconce/Tank Volume Reduction"] = {
408871,
},
["Reforço Estimulante"] = {
408872,
},
["Missões Mundiais da Caverna Zaralek"] = {
408876,
},
["Amostra de Tecido"] = {
408886,
},
["Arremesso de Rocha"] = {
408888,
424328,
465337,
465338,
},
["Esterilização"] = {
408900,
},
["Chamas Concussivas"] = {
408901,
408904,
},
["[DNT] Drums Visual"] = {
408902,
},
["[DNT] Cast Summon Drums"] = {
408905,
},
["Andar na Carruagem do Sr. Sombra"] = {
408907,
409565,
},
["[DNT] Hold Potion"] = {
408908,
},
["[DNT] Excavation All Cooldown"] = {
408909,
},
["[DNT] Ping Wrathion's Mount - Start Flight Path"] = {
408910,
},
["Isca de Serpente de Magma Anciã"] = {
408912,
408913,
408919,
},
["[DNT] Spore Loc Found"] = {
408914,
},
["Isca de Magma"] = {
408915,
},
["Tocar Tambores de Pelego Feral"] = {
408918,
},
["[DNT] Power Stack Test + Credit Tracker"] = {
408922,
},
["Chamas Gêmeas"] = {
408923,
408927,
409647,
409648,
},
["[DNT] Reverse Cast Ride Seat 1 - Wrathion"] = {
408925,
},
["Chamas Incineradoras"] = {
408930,
408932,
408934,
},
["[DNT] Random Event Cooldown"] = {
408935,
},
["Recuperação do Guardião da Terra"] = {
408937,
},
["Rapidez Medida de Garram"] = {
408938,
},
["[DNT] Reverse Cast Ride Seat 1 - Sabellian"] = {
408941,
},
["Varredura Concluída"] = {
408942,
},
["Enter Prototype 02 (DNT)"] = {
408945,
},
["Sopro Purificante"] = {
408946,
408947,
408957,
},
["Rogguinho"] = {
408949,
},
["Scan Me [DNT]"] = {
408951,
},
["[DNT] Push Loot: Hearthstone"] = {
408952,
},
["[DNT] Hold Raw Gems"] = {
408954,
},
["Calm Gumm"] = {
408958,
},
["Pegando Vela"] = {
408963,
408965,
425110,
428568,
},
["Inspiração de Beleza de Fanília"] = {
408964,
},
["Sabellian Ch2 bridge to Ch3 Event"] = {
408968,
},
["Seta Dragônica"] = {
408970,
},
["Q09 - Market Event"] = {
408974,
},
["Dracoleante do Gladiador Obsidiano"] = {
408977,
},
["Q09 - Market Crystal Drop"] = {
408978,
408979,
408982,
},
["Q09 - Market - Kill Credit"] = {
408981,
},
["Harmonia Telúmina"] = {
408983,
},
["10.1 - Aura Stacks - FOR TESTING ONLY - pt 1 [DNT]"] = {
408986,
},
["10.1 - Aura Stacks - FOR TESTING ONLY - pt 2 [DNT]"] = {
408990,
},
["Q09 - Myrrit - Kill Credit"] = {
408997,
409424,
409430,
409431,
},
["[DNT] Summon Rock Viper"] = {
408998,
},
["Kill Credit - Blue Racer Won"] = {
408999,
},
["Dummy Spell Event"] = {
409006,
},
["Q09 - Boxers - Fight Offer Ping"] = {
409008,
},
["[DNT] Holding Shovel"] = {
409015,
},
["Meleca Infecta"] = {
409018,
409042,
},
["Escavado pelo Terremoto"] = {
409019,
},
["Rambling with Rupert - WQ [DNT]"] = {
409020,
409021,
},
["Kill Credit - Teal Racer Won"] = {
409025,
},
["Kill Credit - Roggy Racer Won"] = {
409027,
},
["Kill Credit - Orange Racer Won"] = {
409028,
},
["Emergência Farim"] = {
409029,
},
["Farim Submergindo"] = {
409031,
},
["Caracol de Guerra Cruel"] = {
409032,
409034,
},
["[DNT]Worldstate checker"] = {
409033,
},
["Faro para o Perigo"] = {
409035,
},
["Projétil de Deslocamento"] = {
409036,
409037,
410737,
410776,
},
["Massa Condensada"] = {
409041,
410357,
410360,
410361,
1263983,
1285807,
1287450,
},
["Threat Ping [DNT]"] = {
409043,
1283315,
},
["Realidade Distorcida"] = {
409044,
},
["Q06a - Abandon Cancels"] = {
409046,
},
["[DNT] Reset Myrrit to Entrance"] = {
409047,
},
["[DNT] RP"] = {
409048,
},
["Resgate de Wrathion"] = {
409049,
},
["Q06a - Rescue Wrathion"] = {
409050,
},
["Guiar Aura de Veículo"] = {
409052,
},
["[DNT] Pick Up Object"] = {
409053,
409055,
409061,
409118,
409695,
411998,
},
["Lava Infiltrante"] = {
409058,
},
["Poção da Cura"] = {
409065,
},
["[DNT] Invisibility Channel"] = {
409072,
},
["Importâncias dos Farins de Argília"] = {
409074,
},
["Celeridade do Crepúsculo"] = {
409077,
},
["[DNT] Whelp - Race - Black - Start - 001"] = {
409083,
},
["[DNT] Hold Up Shovel"] = {
409085,
},
["Gratidão Caloroso do Kilnmestre"] = {
409087,
},
["Q06a - Skip Ending RP"] = {
409088,
},
["Maestria: Mão de Luz"] = {
409089,
},
["Lembrança de Laços Reacendidos"] = {
409092,
},
["Evocações Cristalinas"] = {
409110,
},
["Q07a - Conditional POI Aura - Relic 3"] = {
409111,
},
["Q07a - Conditional POI Aura - Relic 1"] = {
409112,
},
["Kill Credit: Objective Complete - AoE [DNT]"] = {
409116,
},
["Vela Acesa"] = {
409119,
},
["[DNT] Summon Muster"] = {
409122,
},
["[DNT] Cast Summon Muster"] = {
409124,
},
["Bússola do Explorador Honorário"] = {
409125,
},
["Play Scene PH [DNT]"] = {
409130,
409131,
409162,
409178,
409180,
409182,
409208,
},
["[DNT] Holding Cloth"] = {
409132,
},
["Play RTC: 10.1 - Campaign - C2 - RTC C (YGR) [DNT] - PH"] = {
409134,
},
["Generosidade Respeitável de Rossmar"] = {
409136,
},
["Q06a - Player Opening Invis"] = {
409137,
},
["Pestilência Selvagem"] = {
409139,
409183,
},
["[DNT] Cancel Stun"] = {
409141,
},
["Play RTC: 10.1 - Campaign - C2 - RTC A (YGR) [DNT] - PH"] = {
409146,
},
["Luvetes de Escavação Farins"] = {
409147,
},
["Play RTC: 10.1 - Campaign - C2 - RTC B (YGR) [DNT] - PH"] = {
409148,
},
["Teste de Alex"] = {
409155,
},
["[DNT]Golem Clickable"] = {
409156,
},
["Q05 - Abandon Spell"] = {
409159,
},
["Petiscos do Tímido"] = {
409167,
409176,
409181,
},
["Petiscos do Matreiro"] = {
409168,
409203,
409204,
},
["Niffen Diggin' Mits [DNT]"] = {
409169,
},
["Petiscos de Leskee"] = {
409171,
409200,
409201,
},
["Petiscos do Rogguinho"] = {
409173,
409206,
409207,
},
["Infuso em Fogo"] = {
409175,
409185,
410671,
},
["Escuridão Engolfante"] = {
409177,
418134,
443831,
443833,
443842,
445980,
451409,
451411,
451412,
},
["[DNT] Kill Credit Ping"] = {
409179,
464738,
465359,
},
["Anim [DNT]"] = {
409186,
409202,
445170,
1216065,
1216103,
1216106,
1247561,
1279945,
1279947,
},
["Q02 - Abandon/Complete"] = {
409187,
},
["Superaceleração Elemental"] = {
409190,
},
["Totem - Periodic Energize Demon Creator [DNT]"] = {
409192,
},
["Q06a - Cancel Invis Phase"] = {
409194,
},
["Riverbed - Major Find - Clear All + Despawn [DNT]"] = {
409195,
},
["Infuso em Gelo"] = {
409196,
409198,
410674,
},
["Q06a - Player Opening Invis Aura"] = {
409197,
},
["Cosmetic - Stealth [DNT]"] = {
409199,
},
["Cosmetic - Conversation [DNT]"] = {
409205,
},
["Ping do Caracol"] = {
409209,
409344,
409376,
409380,
},
["Q06 - Accept Spell"] = {
409210,
409211,
409212,
},
["Seta Lazúli"] = {
409216,
},
["Bravura Lazúli"] = {
409217,
},
["Entregar Memórias Antigas"] = {
409218,
412255,
},
["[DNT] Room Screen Effect"] = {
409219,
409220,
409221,
},
["[DNT]Conduit Stalker Top Visual Aura"] = {
409222,
},
["Chassi de Manopla Recuperado"] = {
409224,
},
["Ch04 - Everyone Go [DNT]"] = {
409225,
},
["Poder Drenante"] = {
409226,
},
["Cosmetic - Defender Spawn [DNT]"] = {
409227,
},
["Orientação de Shalasar - Orbes"] = {
409229,
},
["Definir Missão"] = {
409236,
1234872,
},
["[DNT] Near Deephollow Lake"] = {
409237,
},
["Obter Cabeça"] = {
409244,
414972,
414980,
414981,
},
["Soltar Cabeça"] = {
409245,
},
["[DNT] Lifting"] = {
409246,
},
["Generic Blocker Aura [DNT]"] = {
409247,
460442,
464327,
},
["[DNT] Cave C Safety"] = {
409248,
409252,
},
["Head Respawn Trigger[DNT]"] = {
409253,
},
["Scareloc Quest Aura [DNT]"] = {
409254,
},
["[DNT] First Trip to Races"] = {
409255,
},
["Isca de Garra-de-magma"] = {
409257,
409265,
409269,
409296,
},
["Rajada da Extinção"] = {
409260,
409261,
409266,
409268,
410901,
414300,
416259,
419278,
419279,
419282,
},
["Personal Detection Area Trigger [DNT]"] = {
409262,
},
["Obter Esfera"] = {
409264,
},
["Grânulos de Possibilidade"] = {
409267,
409274,
419934,
419954,
},
["Espinhos da Terra Lacerantes"] = {
409283,
409287,
409288,
409297,
409590,
410903,
},
["Pesquisadores sob fogo"] = {
409284,
},
["Spray Tutorial [DNT]"] = {
409289,
},
["[DNT] Cursed"] = {
409290,
},
["[DNT] Magma Puddle"] = {
409294,
},
["Recarregar Ânimo"] = {
409295,
409302,
},
["Sombras Duradouras"] = {
409299,
},
["Cena da Conversa de RP da Entrada de Aberrus 12"] = {
409300,
},
["Soltar Esfera"] = {
409301,
},
["Sphere Respawn Trigger[DNT]"] = {
409303,
},
["[DNT] Zaralek Cavern - Ambience Controller for Loamm"] = {
409305,
},
["Bico Fulgurante"] = {
409307,
},
["Isca de Azorrague"] = {
409308,
409309,
},
["Q09 - Start Drogboxer Sparring"] = {
409310,
},
["Start Excavation Ping (DNT)"] = {
409312,
435221,
435226,
},
["Arrasar a Terra"] = {
409313,
},
["[DNT] Channel to Major Find"] = {
409314,
},
["Stop Excavation Ping (DNT)"] = {
409316,
},
["Test Kill Credit Spell [DNT]"] = {
409318,
},
["Modo de Observação"] = {
409319,
},
["Soltar Braço"] = {
409321,
},
["Obter Braço"] = {
409322,
},
["Arm Respawn Trigger[DNT]"] = {
409323,
},
["[DNT] Smelly Location Agrul Dig"] = {
409327,
},
["Chama Sombria Volátil"] = {
409328,
},
["Couro Reativo"] = {
409329,
410256,
},
["Infuso em Natureza"] = {
409332,
409334,
409384,
},
["Infuso em Arcano"] = {
409338,
409339,
410678,
472965,
1226638,
1244355,
1245322,
},
["Infuso em Sombra"] = {
409340,
409341,
410653,
},
["Infuso em Sagrado"] = {
409342,
409343,
410680,
},
["Scareloc Spawn Viz [DNT]"] = {
409345,
},
["Tenacidade do Azorrague"] = {
409347,
},
["Redefinir posição"] = {
409350,
},
["Óculos de Tecido do Combatente Obsidiano"] = {
409351,
},
["Asas Flamejantes"] = {
409352,
409358,
409363,
},
["Óculos de Couro do Combatente Obsidiano"] = {
409353,
},
["Águas do Esto"] = {
409354,
462424,
462425,
},
["Óculos de Malha do Combatente Obsidiano"] = {
409355,
},
["Óculos de Placa do Combatente Obsidiano"] = {
409356,
},
["[DNT] Carga dos Orbes Zumbidores"] = {
409357,
},
["In the Attunement Location [DNT]"] = {
409360,
},
["10.1.5 Warlock Expansion - Darkmoon Faire Teleport [DNT]"] = {
409366,
},
["Restauração Concluída"] = {
409369,
423447,
},
["Pronto para Suar"] = {
409370,
},
["Checagem de Limites"] = {
409371,
409586,
409588,
},
["Rompimento da Terra"] = {
409373,
409415,
},
["Terra Colapsante"] = {
409377,
},
["Sombra e Chama"] = {
409385,
410808,
1221620,
1221634,
1221647,
1221695,
1221698,
1221746,
1221747,
1221831,
1222390,
},
["Puxando Ferro"] = {
409389,
431718,
},
["Chuva Crescente"] = {
409391,
},
["Push Conversation [DNT]"] = {
409392,
},
["Estrondo Sísmico"] = {
409398,
},
["Shadow Power [DNT]"] = {
409399,
},
["Flame Power [DNT]"] = {
409400,
},
["Fiery Meteor Timer [DNT]"] = {
409401,
},
["Coalescing Void Timer [DNT]"] = {
409402,
},
["Package Dropped"] = {
409409,
409481,
},
["Frenesi da Bala Cristalizada!"] = {
409410,
},
["Searching Through Myrrit Treasure (DNT)"] = {
409419,
409421,
409426,
},
["Busca do Tesouro"] = {
409420,
409422,
409427,
},
["Searching Through Bag - Crystal Drop (DNT)"] = {
409425,
},
["Estrela Silenciosa"] = {
409434,
409600,
410762,
},
["Icor Calcinante"] = {
409437,
},
["Chamado da Voz"] = {
409442,
},
["Voz da Estrela Silenciosa"] = {
409443,
411780,
},
["Esmagamento Piroclástico"] = {
409445,
},
["Inside Tank [DNT]"] = {
409446,
},
["Poder Além da Imaginação"] = {
409447,
},
["Usurpação do Além"] = {
409449,
},
["[DNT] Spellvis for Staff"] = {
409452,
},
["Leave Area Reset [DNT]"] = {
409454,
},
["Q09 - Boxers - Cancel Conversation"] = {
409458,
},
["Q09 - Classroom - Cancel Conversation"] = {
409460,
},
["Q09 - Market - Cancel Conversation"] = {
409461,
},
["Defesas Reforçadas"] = {
409462,
},
["Espírito Amaldiçoado"] = {
409465,
},
["DNT - Loamm Niffen - Rank 19 Unlock Quest"] = {
409466,
},
["Espírito Envenenado"] = {
409470,
},
["Elmos de Draco"] = {
409471,
},
["Espírito Doente"] = {
409472,
},
["Expurgo de Lava"] = {
409473,
409474,
409476,
},
["Alma Aflita"] = {
409475,
409489,
1306913,
},
["Fúria de Fyrakk"] = {
409477,
409486,
409498,
409501,
410090,
410091,
410092,
},
["Palavra Inspirada"] = {
409479,
},
["Fios Envenenados"] = {
409483,
409587,
},
["Convo [DNT]"] = {
409484,
409485,
447147,
447163,
},
["Insígnia dos Farins de Argília"] = {
409490,
409643,
411580,
425591,
},
["Cosmetic - Sleep Zzz - Very Small Zs - Snail"] = {
409491,
},
["Clamor Aflito"] = {
409492,
},
["Dissipação do Caos"] = {
409496,
409505,
},
["[DNT] Spellvis for Ruby Observer"] = {
409497,
},
["[DNT] Spellvis for Hood"] = {
409500,
},
["Brasas Chamanegra"] = {
409502,
},
["[DNT] Spellvis for Shoulders"] = {
409506,
},
["[DNT] Aura: Combat Phase"] = {
409508,
409556,
},
["Posicionar Vela"] = {
409509,
409548,
},
["Andar na Motoca"] = {
409511,
409795,
},
["Acesso ao Relicário"] = {
409513,
},
["[DNT]Incense Herbs Aura"] = {
409514,
},
["Carregando Peças Titânicas"] = {
409518,
},
["[DNT]Incense Herbs"] = {
409523,
},
["Cancelamento de Aura e Crédito de Abate do Visgo de Incenso"] = {
409529,
},
["FX Test Shader [DNT]"] = {
409531,
422531,
1249816,
},
["[DNT] Enable Repair"] = {
409533,
},
["Assemble Scareloc [DNT]"] = {
409536,
},
["Carga Total"] = {
409539,
},
["Place Me (DNT)"] = {
409546,
},
["Tambores de Escamas Lustrosas"] = {
409555,
},
["Tambores de Pelego"] = {
409557,
},
["Ofensiva Esmagadora"] = {
409558,
414075,
},
["Ferida Temporal"] = {
409560,
409722,
409992,
409993,
409994,
},
["Boulder Visual"] = {
409577,
},
["Pré-carga do Cancelamento do Bloqueio"] = {
409591,
},
["Feixe do Elemento Fogo"] = {
409594,
410331,
410339,
410343,
},
["Fachada Esfacelada"] = {
409595,
409596,
409597,
409598,
},
["Indumentária: Uniforme de Laboratório do Dragão Negro Ornado"] = {
409603,
},
["Rasgo na Alma"] = {
409604,
},
["Pilhagem da Alma"] = {
409605,
409836,
},
["Rasgalma"] = {
409606,
},
["Teleporte: Azmerloth"] = {
409609,
},
["Teleporte: Reservatório do Baluarte de Tyr"] = {
409610,
},
["Runa Vantus: Eco de Neltharion"] = {
409617,
409618,
411490,
411491,
411536,
411537,
},
["Runa Vantus: Kazzara, a Forjada no Inferno"] = {
409619,
409620,
411469,
411470,
411471,
411507,
411513,
},
["Runa Vantus: Elemental da Chama Sombria"] = {
409621,
409622,
411476,
411477,
411514,
411515,
},
["Runa Vantus: Experimentos Esquecidos"] = {
409623,
409624,
411478,
411479,
411516,
411517,
},
["Runa Vantus: Invasão Zaqali"] = {
409625,
409626,
411480,
411481,
411523,
411526,
},
["Runas Vantus: Rashok"] = {
409627,
409628,
411483,
411485,
411527,
411528,
},
["[DNT] World Generic Dismount Pulse"] = {
409631,
},
["Exalação Pulverizante"] = {
409633,
409634,
409635,
409642,
409667,
409875,
417484,
},
["Runa Vantus: Zskarn, o Comissário Vigilante"] = {
409637,
409638,
411486,
411487,
411530,
411532,
},
["Runa Vantus: Magmorax"] = {
409639,
409640,
411488,
411489,
411534,
411535,
},
["Runa Vantus: Comandante-de-escama Sarkareth"] = {
409641,
409644,
411492,
411493,
411538,
411539,
},
["Chamas de Vileza"] = {
409645,
},
["Compensação da Expedição"] = {
409646,
},
["Preparando..."] = {
409650,
438979,
},
["Brasas de Umbraflama"] = {
409652,
},
["Harmonizar Rastreador de Itens"] = {
409653,
},
["Harmonizar Atiçador de Itens"] = {
409655,
409656,
},
["Smelly Disturbed Dirt [DNT]"] = {
409657,
},
["Attune Item Ping (DNT)"] = {
409661,
409662,
409663,
},
["Modo de Vidência"] = {
409668,
},
["Rugido do Dragão Negro"] = {
409670,
409673,
409674,
},
["Infusão Sagrada"] = {
409681,
414214,
},
["Encantar Fogo"] = {
409683,
},
["Essência do Gelo"] = {
409684,
},
["Congelamento Sombrio"] = {
409685,
411579,
},
["Encantar Gelo"] = {
409686,
},
["Essência de Sombra"] = {
409688,
},
["Encantar Sombra"] = {
409690,
},
["Estrategista Paciente"] = {
409692,
409729,
},
["Potencialização Incandescente"] = {
409696,
},
["[DNT]Incense Crystals"] = {
409700,
},
["[DNT]Incense Crystals Aura"] = {
409702,
},
["Baforada de Fogo Mórbido"] = {
409703,
409704,
},
["Ping de Agro"] = {
409705,
433867,
433893,
1287216,
},
["Arremesso!"] = {
409707,
},
["Fúria de Ruvaraad"] = {
409708,
},
["Fire Cast [DNT]"] = {
409709,
},
["Rastreador de Recompensa Semana de Nível 4 de Pesquisadores sob fogo"] = {
409710,
},
["Earth Cast [DNT]"] = {
409712,
},
["Rastreador de Recompensa Semana de Nível 3 de Pesquisadores sob fogo"] = {
409714,
},
["Rastreador de Recompensa Semana de Nível 2 de Pesquisadores sob fogo"] = {
409715,
},
["Rastreador de Recompensa Semana de Nível 1 de Pesquisadores sob fogo"] = {
409716,
},
["Q09 - End Drogboxer Sparring"] = {
409717,
},
["[DNT] Spell Fizzle"] = {
409718,
},
["Aura de Agro"] = {
409719,
},
["[DNT] Enchant Hat"] = {
409720,
},
["Sortilégio de Liberdade"] = {
409721,
},
["Proteção Mágica do Mestre Poeiro"] = {
409723,
},
["Rito de Ruvaraad"] = {
409725,
},
["Evocar Azorrague Esquivo"] = {
409726,
},
["Evocar Garrapétrea Esquiva"] = {
409727,
},
["Evocar Cortapedra Cristaloscama Esquivo"] = {
409728,
},
["Evocar Víbora Esquiva"] = {
409730,
409740,
},
["[DNT] Defender Aura"] = {
409732,
},
["Evocar Presalava Esquiva"] = {
409733,
},
["Evocar Magmanaja Esquiva"] = {
409734,
},
["Defensor de Brasathal"] = {
409735,
412541,
},
["Evocar Passofundo Esquivo"] = {
409736,
},
["Evocar Passofundo Colossal Esquivo"] = {
409739,
},
["Evocar Presaxisto Esquivo"] = {
409741,
},
["Evocar Passulfúreo Esquivo"] = {
409742,
},
["Evocar Passulfúreo Colossal Esquivo"] = {
409743,
},
["Tormenta Devastadora"] = {
409745,
409747,
},
["Palavra Sombria: Perfídia"] = {
409746,
},
["Ataque Estilhaçante"] = {
409757,
},
["Andando no Cóptero Teleguiado"] = {
409764,
409770,
},
["Enfermidade"] = {
409765,
458036,
458219,
},
["[DNT] Agrul Dig"] = {
409767,
},
["[DNT] Wearing Glasses"] = {
409771,
},
["Resguardo Glacial"] = {
409772,
411551,
},
["[DNT] Throw Seeds"] = {
409773,
},
["Estilhaços de Obsidiana"] = {
409776,
},
["[DNT] Book Visual"] = {
409777,
},
["[DNT] Hold Magnifying Glass"] = {
409790,
},
["Força Vulcânica"] = {
409833,
},
["Instintos Diabólicos"] = {
409835,
},
["Kit de Envoltório Médico"] = {
409839,
409923,
},
["Draconic Phial Cauldron Tracker (DNT)"] = {
409840,
409871,
},
["Drop Potion (DNT)"] = {
409841,
},
["Drop Fire Candle (DNT)"] = {
409844,
},
["Drop Rock (DNT)"] = {
409845,
},
["Estilhaços Fulgurantes"] = {
409848,
464392,
469043,
469052,
472333,
},
["Recriminação"] = {
409877,
},
["Pulverizando Criações"] = {
409879,
409882,
409883,
409884,
},
["Dispersão Pétrea"] = {
409881,
409969,
},
["Pisada Dilacerante"] = {
409885,
},
["[DNT] Smell-o-vision"] = {
409886,
},
["[DNT] Teleport for Vault failsafe 2"] = {
409887,
},
["Engenhosidade Fedorenta de Scridorsa"] = {
409888,
},
["Brasa de Chama Sombria Ardente"] = {
409891,
},
["Coleta de Essência"] = {
409896,
},
["Jogador"] = {
409897,
417800,
},
["Buff 1 [DNT]"] = {
409901,
},
["Buff 2 [DNT]"] = {
409902,
},
["Buff 3 [DNT]"] = {
409903,
},
["Pega-coisa"] = {
409912,
409926,
434664,
},
["Kit de Envoltório Médico - Primeiros Socorros"] = {
409915,
},
["Ataque Atordoante"] = {
409921,
},
["Punção Dimensional"] = {
409927,
409937,
409939,
411224,
},
["[DNT] Burrow and Teleport"] = {
409948,
},
["Push Loot [DNT]"] = {
409950,
421100,
421108,
421113,
421114,
421116,
421117,
425764,
1217832,
1231802,
1249048,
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
1265413,
1269188,
},
["Fúria da Chama"] = {
409964,
},
["[DNT] Neltharion Stats"] = {
409970,
},
["Carona para Tal'gurub"] = {
409982,
409985,
409986,
413838,
},
["Vitória Simbólica"] = {
409987,
457062,
457167,
},
["Abandono de Jogador"] = {
409989,
440972,
1269063,
},
["Flag Hat Negotiation Step 1 Complete [DNT]"] = {
409991,
},
["[DNT] Holding Fishing Rod"] = {
409995,
},
["[DNT] Practice Cast"] = {
409997,
},
["[DNT] Successful Cast"] = {
409998,
},
["[DNT] Burrow and Teleport 2"] = {
410000,
},
["Infusão de Presalma"] = {
410007,
},
["Fervor Viajante Maravilhoso de Scrybbil"] = {
410017,
},
["Celeridade Natural"] = {
410022,
},
["Encantamento Umbrático"] = {
410024,
411708,
},
["Anulamento"] = {
410031,
},
["Energy [DNT]"] = {
410066,
},
["Aiding the Accord - Cave - Quest Complete [DNT]"] = {
410067,
},
["Aiding the Accord - Suffusion - Quest Complete [DNT]"] = {
410068,
},
["Aiding the Accord - Researchers - Quest Complete [DNT]"] = {
410069,
},
["Liberar Chama Sombria"] = {
410070,
},
["Trilha do Flibusteiro"] = {
410071,
},
["Energia da Chama Sombria"] = {
410073,
410075,
410077,
410084,
},
["Trilha de Putrefação Purulenta"] = {
410074,
},
["Trilha do Guardião da Terra"] = {
410078,
},
["Trilha do Domínio do Vento"] = {
410080,
},
["Vitalidade de Presalma"] = {
410082,
},
["Dissonância do Vácuo"] = {
410087,
410088,
},
["Tambor de Dinn"] = {
410127,
},
["Drog Bar"] = {
410128,
},
["Meia-noite na Feira"] = {
410129,
},
["Tom"] = {
410130,
},
["Carrinho de Mão do Pesquisador"] = {
410132,
},
["Proteção da Linha do Tempo"] = {
410134,
410136,
410314,
410316,
414330,
414332,
414333,
414363,
414365,
414654,
414655,
},
["Ensopado Quente de Fiário"] = {
410135,
},
["Escama de Dragão Perdida"] = {
410137,
410148,
},
["Avanço Esmagador"] = {
410138,
411639,
411703,
},
["[DNT] Eat Stew"] = {
410141,
},
["[DNT] Horseman Cackle"] = {
410143,
410146,
},
["Rescue credit [DNT]"] = {
410149,
},
["[DNT] Control Aura"] = {
410150,
},
["[DNT] Cancel Control Aura"] = {
410151,
},
["Flag Player can see Hat in Vendor [DNT]"] = {
410152,
},
["Espírito de Chama Sombria"] = {
410153,
410159,
},
["10.1 Zaralek - Glimmerogg - Drogbar - Carry Torch (MDE)"] = {
410154,
},
["[DNT] Capture Mode"] = {
410155,
},
["Flag Hat Negotiation Step 2 Complete [DNT]"] = {
410157,
},
["Flag Hat Negotiation Step 3 Complete [DNT]"] = {
410158,
},
["[DNT] Hold Grub"] = {
410160,
},
["[DNT] Throw Cage - Default"] = {
410161,
},
["[DNT] Myrrit Ride Vehicle"] = {
410162,
410171,
},
["[DNT] Hold Snail"] = {
410164,
},
["[DNT] Myrrit Guardian"] = {
410165,
},
["[DNT] Quit Throw Mode"] = {
410166,
},
["[DNT] Hold Root"] = {
410168,
},
["[DNT] Hot Head"] = {
410170,
},
["Ritual Incandescente"] = {
410172,
410177,
410178,
411205,
412264,
412287,
},
["Colapso Iminente"] = {
410179,
410375,
410376,
410377,
410379,
410380,
410382,
410383,
410385,
410386,
410388,
410389,
410390,
410391,
410392,
410393,
410395,
410396,
410397,
410398,
410399,
410400,
410401,
410402,
410403,
410404,
410405,
},
["[DNT] Myrrit Interact"] = {
410180,
},
["Allowed in Caves [DNT]"] = {
410181,
},
["Fuga da Caverna"] = {
410184,
},
["Eject Player [DNT]"] = {
410185,
},
["Cartola Curiosa"] = {
410186,
410192,
},
["[DNT] Oathbinder"] = {
410197,
},
["Feixe do Elemento Gelo"] = {
410198,
410337,
410340,
410341,
},
["Feixe do Elemento Terra"] = {
410203,
410329,
410330,
410336,
},
["Feixe do Elemento Ar"] = {
410204,
410335,
410338,
410342,
},
["Vale de Tempo Compartilhado de Lumerogg"] = {
410206,
},
["[DNT] Cudgel Screenshake"] = {
410208,
},
["Death Plane [DNT]"] = {
410210,
410212,
411009,
411010,
424149,
424151,
},
["Start Dig [DNT]"] = {
410211,
},
["[DNT] Wallclimb Indicator Visual"] = {
410213,
410237,
},
["Parceiro de Escavação de Myrrit"] = {
410214,
},
["Burrow with Player [DNT]"] = {
410215,
},
["Tenacidade Telúrica"] = {
410218,
},
["Shadowflame Power [DNT]"] = {
410221,
},
["Gloom Conflagration Timer [DNT]"] = {
410222,
},
["[DNT] Test Spell for Area Fill"] = {
410224,
},
["Imolação Sombria"] = {
410226,
},
["Broquel de Impacto de Aço Infernal"] = {
410229,
455213,
},
["Creme Ponzo"] = {
410242,
410281,
},
["Mente Estilhaçada"] = {
410246,
410833,
},
["Pastoreio Magistral"] = {
410248,
410259,
},
["Barreira Radiante"] = {
410249,
414493,
415828,
1248847,
1248865,
1249595,
1261023,
},
["Destino Periculoso"] = {
410253,
439606,
},
["Lorde Supremo"] = {
410260,
1281364,
1281365,
},
["Acepipe Agonizante"] = {
410267,
468484,
},
["[DNT] Spellvis for Spectral State"] = {
410268,
},
["Boneco de Pato Acavalado"] = {
410269,
},
["Caos Aglutinante"] = {
410270,
410271,
1257597,
1257599,
1257602,
1257604,
1257610,
},
["Evocar Ajudante Drogbar"] = {
410273,
410274,
410282,
410283,
},
["Caroço Carnoso"] = {
410277,
410279,
410286,
1257612,
1257616,
1257720,
},
["Rato Farejante"] = {
410280,
},
["Pelo Chifre"] = {
410284,
},
["Extirpação"] = {
410285,
410287,
1257617,
1257724,
1257913,
},
["Garra Estalante"] = {
410288,
465735,
},
["Canal Alfa"] = {
410300,
410826,
},
["Armadura Forjada em Sangue"] = {
410301,
410305,
},
["Carga de Cristais"] = {
410306,
},
["[DNT] Personal Aura Test"] = {
410312,
},
["[DNT] Submerge"] = {
410313,
},
["[DNT] Personal Aura A"] = {
410317,
},
["Preservação Mágica"] = {
410320,
},
["Glóbulo de Escamas Brilhantes Grudentas"] = {
410322,
410323,
},
["Escamas Brilhantes Grudentas"] = {
410324,
},
["Carregando Murloquinho"] = {
410325,
410378,
410384,
410744,
410796,
},
["[DNT] Personal Aura B"] = {
410326,
},
["Arremessar Murloquinho"] = {
410328,
410381,
410387,
410746,
410794,
410797,
410799,
},
["Baba Profunda"] = {
410333,
},
["Ganhos"] = {
410345,
},
["Rejeição da Linha do Tempo"] = {
410349,
410356,
410359,
413976,
},
["Tempo Distendido"] = {
410352,
410355,
413924,
414356,
},
["Harmonização Selvagem"] = {
410354,
410406,
},
["[DNT] Personal Trainer Visual"] = {
410363,
},
["[DNT] Unearth Tablet"] = {
410366,
410367,
410368,
},
["Summon Shards [DNT]"] = {
410372,
},
["Bênção da Linha do Tempo"] = {
410407,
410411,
410413,
410415,
410416,
},
["Start Dig: Puzzle 24 [DNT]"] = {
410408,
410410,
},
["Scale Block Self Ping [DNT]"] = {
410419,
},
["Remove 1 Stack: Progress + Reaction (Ping Clones+Summon) [DNT]"] = {
410420,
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
["Área de Descanso"] = {
410499,
},
["Despawn All Personal Phases [DNT]"] = {
410505,
},
["Batida Catastrófica"] = {
410506,
410516,
410535,
410540,
},
["Calor Explosivo"] = {
410509,
451812,
},
["In Personal Phase (Waiting for Clean Up) [DNT]"] = {
410512,
},
["[DNT] Time Traps Stalker - Manage Despawn Aura"] = {
410514,
},
["Varinha de Fogo"] = {
410519,
},
["Start Dig: Puzzle 07 [DNT]"] = {
410523,
410525,
410974,
410976,
},
["Vapores Fúngicos Repulsivos"] = {
410533,
},
["Intro da Kazzara"] = {
410541,
},
["[DNT] P2 Energize"] = {
410545,
410619,
410628,
410656,
},
["[DNT] Follow - Summon - Puzzle 1"] = {
410548,
},
["[DNT] Myrrit Guardian - Puzzle 1"] = {
410549,
},
["[DNT] Follow - Summon - Puzzle 2"] = {
410550,
},
["[DNT] Follow - Summon - Puzzle 3"] = {
410551,
},
["[DNT] Myrrit Guardian - Puzzle 4"] = {
410552,
},
["[DNT] Follow - Summon - Puzzle 4"] = {
410553,
},
["[DNT] Myrrit Guardian - Puzzle 27"] = {
410554,
},
["[DNT] Myrrit Guardian - Puzzle 3"] = {
410556,
},
["[DNT] Follow - Summon - Puzzle 5"] = {
410557,
},
["[DNT] Myrrit Guardian - Puzzle 5"] = {
410558,
},
["[DNT] Follow - Summon - Puzzle 6"] = {
410560,
},
["[DNT] Myrrit Guardian - Puzzle 6"] = {
410561,
},
["[DNT] Follow - Summon - Puzzle 7"] = {
410562,
},
["[DNT] Myrrit Guardian - Puzzle 7"] = {
410563,
},
["[DNT] Follow - Summon - Puzzle 8"] = {
410564,
},
["[DNT] Follow - Summon - Puzzle 9"] = {
410565,
},
["[DNT] Follow - Summon - Puzzle 10"] = {
410566,
},
["[DNT] Follow - Summon - Puzzle 11"] = {
410567,
},
["[DNT] Follow - Summon - Puzzle 12"] = {
410568,
},
["[DNT] Follow - Summon - Puzzle 13"] = {
410569,
},
["[DNT] Follow - Summon - Puzzle 14"] = {
410570,
},
["[DNT] Follow - Summon - Puzzle 15"] = {
410571,
},
["[DNT] Follow - Summon - Puzzle 16"] = {
410572,
},
["[DNT] Follow - Summon - Puzzle 17"] = {
410573,
},
["[DNT] Follow - Summon - Puzzle 18"] = {
410574,
},
["[DNT] Follow - Summon - Puzzle 19"] = {
410575,
},
["[DNT] Follow - Summon - Puzzle 20"] = {
410576,
},
["[DNT] Follow - Summon - Puzzle 21"] = {
410577,
},
["[DNT] Follow - Summon - Puzzle 22"] = {
410578,
},
["[DNT] Follow - Summon - Puzzle 23"] = {
410579,
},
["[DNT] Follow - Summon - Puzzle 24"] = {
410580,
},
["[DNT] Follow - Summon - Puzzle 25"] = {
410581,
},
["[DNT] Follow - Summon - Puzzle 26"] = {
410582,
},
["[DNT] Follow - Summon - Puzzle 27"] = {
410583,
},
["[DNT] Follow - Summon - Puzzle 28"] = {
410584,
},
["[DNT] Myrrit Guardian - Puzzle 8"] = {
410585,
},
["[DNT] Myrrit Guardian - Puzzle 9"] = {
410586,
},
["[DNT] Myrrit Guardian - Puzzle 10"] = {
410587,
},
["[DNT] Myrrit Guardian - Puzzle 11"] = {
410588,
},
["[DNT] Myrrit Guardian - Puzzle 12"] = {
410589,
},
["[DNT] Myrrit Guardian - Puzzle 13"] = {
410590,
},
["[DNT] Myrrit Guardian - Puzzle 14"] = {
410591,
},
["[DNT] Myrrit Guardian - Puzzle 15"] = {
410592,
},
["[DNT] Myrrit Guardian - Puzzle 16"] = {
410593,
},
["[DNT] Myrrit Guardian - Puzzle 17"] = {
410594,
},
["[DNT] Myrrit Guardian - Puzzle 18"] = {
410595,
},
["[DNT] Myrrit Guardian - Puzzle 19"] = {
410596,
},
["[DNT] Myrrit Guardian - Puzzle 20"] = {
410597,
},
["[DNT] Myrrit Guardian - Puzzle 21"] = {
410599,
},
["[DNT] Myrrit Guardian - Puzzle 23"] = {
410600,
},
["[DNT] Myrrit Guardian - Puzzle 22"] = {
410601,
},
["[DNT] Myrrit Guardian - Puzzle 24"] = {
410602,
},
["[DNT] Myrrit Guardian - Puzzle 25"] = {
410603,
},
["[DNT] Myrrit Guardian - Puzzle 26"] = {
410604,
},
["[DNT] Myrrit Guardian - Puzzle 2"] = {
410605,
},
["[DNT] Myrrit Guardian - Puzzle 28"] = {
410606,
},
["Recipiente de Essência"] = {
410607,
410649,
410660,
410661,
413973,
414513,
414514,
414515,
414895,
414896,
415421,
415422,
},
["Pacote de Lava Derretida"] = {
410610,
},
["Findar Existência"] = {
410611,
410625,
},
["Marcador de Emanações Básicas"] = {
410612,
},
["Marcador de Emanações Ácidas"] = {
410613,
},
["[DNT]Soul Rip"] = {
410614,
410617,
410618,
410621,
},
["Send Myrrit prompt [DNT]"] = {
410620,
},
["Essência de Galakrond"] = {
410622,
410624,
},
["[DNT] P2 Energy Color"] = {
410623,
},
["Passar Avante para a Barra de Ações"] = {
410627,
},
["Passar Subir aos Céus para a Barra de Ações"] = {
410630,
},
["Passar Surto Rodopiante para a Barra de Ações"] = {
410632,
},
["Passar Trava Temporal Bronze para a Barra de Ações"] = {
410633,
},
["Passar Parada Aérea para a Barra de Ações"] = {
410634,
},
["Fratura Temporal"] = {
410635,
},
["Passar Feitiços de Dragonaria para a Barra de Ações"] = {
410637,
},
["Providência Radiante"] = {
410638,
},
["Send prompt success [DNT]"] = {
410645,
},
["Send wrong prompt [DNT]"] = {
410646,
},
["Quanto Brilho!"] = {
410652,
},
["Garras Lazúli"] = {
410655,
},
["[DNT] P1 Energy Controller"] = {
410663,
},
["[DNT] P3 Energy Controller"] = {
410666,
},
["O correio chegou!"] = {
410669,
},
["Maintain Aura: Newsy [DNT]"] = {
410670,
},
["[DNT] P1 Energy Color"] = {
410672,
},
["Tece-tempestade"] = {
410673,
},
["Perturbação do Receptáculo"] = {
410682,
},
["Florescer Simbiótico"] = {
410685,
410686,
},
["Prolongamento da Vida"] = {
410687,
},
["Conduíte Estilhaçado"] = {
410690,
410883,
410889,
},
["Antecipação Ardente"] = {
410692,
410693,
},
["Warrior Arms 10.1 Class Set 4pc"] = {
410694,
},
["Umbral Detonation Lockout [DNT]"] = {
410695,
},
["Blistering Twilight Lockout [DNT]"] = {
410696,
},
["Evocar Anomalia do Fluxo Temporal"] = {
410702,
},
["Generic - Cancel Private Conversations"] = {
410707,
},
["Fusão Incandescente"] = {
410713,
410734,
},
["Light Powered Right [DNT]"] = {
410716,
},
["Black Dragon Ready Spell Cosmetic"] = {
410723,
},
["Marcador de Escolta"] = {
410727,
},
["Canal Beta"] = {
410733,
410824,
},
["Murloc Atacante"] = {
410735,
},
["Light Powered Left [DNT]"] = {
410736,
},
["Redefinir Marcadores"] = {
410739,
},
["Filhote Renovado"] = {
410742,
},
["Summon Dark 01 [DNT]"] = {
410745,
},
["[DNT] Parachute"] = {
410763,
},
["Evocar Escuridão 02"] = {
410765,
},
["Summon Dark elementals [DNT]"] = {
410766,
},
["Summon Light [DNT]"] = {
410768,
},
["Redefinir Tudo"] = {
410772,
},
["Esferas Zen"] = {
410777,
1243554,
},
["Powered [DNT]"] = {
410778,
410779,
},
["[DNT] Wagon Area Trigger"] = {
410780,
},
["Congelamento do Tempo"] = {
410783,
},
["Ataque Ecoante"] = {
410784,
},
["Forçar Carregar Murloquinho"] = {
410785,
410798,
},
["[DNT] Ignore Terrain Phase"] = {
410786,
},
["Geomancia"] = {
410787,
},
["Cheiro Adocicado"] = {
410788,
411058,
},
["Tremores da Terra"] = {
410792,
411152,
},
["Marcador de Alvo de Murloc"] = {
410795,
},
["Fedor Caótico"] = {
410800,
411062,
},
["Portões da Guarnição"] = {
410801,
},
["[DNT] Garrison Defender Aura"] = {
410802,
},
["Egg Visual"] = {
410810,
},
["Puxando o Ovo Gigantesco"] = {
410811,
410818,
},
["Canal Ômega"] = {
410825,
},
["Progress Tracker [DNT]"] = {
410828,
},
["Beta Progress [DNT]"] = {
410830,
},
["Cancel Beta Progress [DNT]"] = {
410831,
},
["[DNT] Root and convo"] = {
410832,
},
["Omega Progress [DNT]"] = {
410834,
},
["Cancel Omega Progress [DNT]"] = {
410835,
},
["Pylon Progress [DNT]"] = {
410839,
},
["[DNT] Barrier Disabled"] = {
410844,
},
["[DNT] Credit: Onyx Laboratory Upper Platform Reached"] = {
410845,
},
["[DNT] Lock"] = {
410847,
410850,
},
["[DNT] Spell Visual"] = {
410849,
427322,
427338,
427491,
427577,
427647,
447426,
1216458,
},
["Guardian Protection [DNT]"] = {
410851,
},
["Movimento do Ovo"] = {
410852,
},
["[DNT] Ollie cast visual"] = {
410866,
},
["Mortalha Chamanegra"] = {
410871,
},
["Cosmetic - Sleep Zzz - Canceled Upon Combat [DNT]"] = {
410874,
420385,
},
["Golpe de Deslocamento"] = {
410875,
410890,
},
["Ebyssian Transform: Dragon -> Visage - NO ROAR VERSION [DNT]"] = {
410877,
},
["Mente Fraturada"] = {
410878,
},
["[DNT] ping ollie"] = {
410880,
},
["[DNT] Left Aura"] = {
410882,
},
["[DNT] Cancel Left"] = {
410884,
},
["[DNT] Right Aura"] = {
410885,
},
["[DNT] Cancel Right"] = {
410886,
},
["Event End [DNT]"] = {
410887,
},
["[DNT] Push Slime loot"] = {
410888,
446277,
},
["[DNT] Garrison Entrance"] = {
410892,
},
["Frost Breath [DNT]"] = {
410896,
},
["[DNT] Snail Slime Visual"] = {
410897,
},
["[DNT] Speed Increase"] = {
410898,
410899,
},
["Send Correct prompt D [DNT]"] = {
410902,
},
["Orbe do Infinito"] = {
410904,
410905,
410906,
410907,
417403,
},
["Nova do Infinito"] = {
410908,
},
["Herói Deslocado no Tempo"] = {
410911,
},
["[DNT] Geyser"] = {
410916,
410938,
},
["Monte de Peixes"] = {
410919,
430335,
},
["Eca, Que Inhaca"] = {
410930,
410932,
},
["Garra Estalante Vibrante"] = {
410931,
},
["Pele-de-visgo"] = {
410933,
410936,
},
["Lampejo Etéreo"] = {
410939,
410941,
},
["Pedra da Alma da Madame Sombra"] = {
410940,
411286,
412234,
413964,
413965,
},
["Invocar Sabedoria de Sênegos"] = {
410944,
},
["[DNT]Golem Dragonfire Power"] = {
410945,
},
["[DNT]Golem Power Bar Color"] = {
410946,
},
["Grimório da Madame Sombra"] = {
410952,
},
["Coração Vulcânico"] = {
410953,
410968,
413294,
},
["[DNT] Dirt Mound"] = {
410954,
},
["Newsy Balloon [DNT]"] = {
410956,
},
["Madam Shadow's Grimoire Cancel [DNT]"] = {
410957,
},
["[DNT] Grimoire Kill Credit"] = {
410959,
},
["Teste do Totem Corujante"] = {
410961,
},
["10.1.5 Warlock Expansion - Madam Shadow Teleport [DNT]"] = {
410963,
},
["Pulsação Vulcânica"] = {
410966,
},
["Irritated Visual"] = {
410967,
},
["[DNT] Enable Living Bomb"] = {
410969,
},
["[DNT] Return Smelly"] = {
410983,
},
["[DNT] Wrathion Bones Flying - Cosmetic"] = {
410985,
},
["[DNT] Q08 - Despawn Clone"] = {
410987,
},
["Cena da Conversa de RP da Entrada de Aberrus 4"] = {
410990,
},
["VFX de Príncipe das Nuvens"] = {
410991,
},
["Dissolução de Vento VFX"] = {
410992,
},
["VFX da Rajada Turbulenta"] = {
410993,
},
["Ímpeto Eólico"] = {
410998,
},
["Impacto Pressurizado"] = {
410999,
},
["Guarda da Nuvem"] = {
411000,
},
["Ciclone de Bomba"] = {
411004,
411005,
},
["Acrescentar Afixo de Pedra-chave: Enredante"] = {
411013,
},
["Acrescentar Afixo de Pedra-chave: Aflita"] = {
411014,
},
["Acrescentar Afixo de Pedra-chave: Incorpórea"] = {
411015,
},
["Magma da Intro da Kazzara"] = {
411020,
},
["Deslocamento no Tempo"] = {
411023,
416205,
418085,
418086,
418091,
419648,
},
["[DNT] Door"] = {
411026,
411027,
411033,
411042,
411086,
411147,
},
["VFX"] = {
411029,
1219495,
1259912,
1264103,
},
["Verificar Solução"] = {
411031,
},
["Verificar GUIDS"] = {
411035,
},
["Esfera de Esperança"] = {
411036,
},
["Esfera de Desespero"] = {
411038,
},
["Campo de Impregnação: Queimadura do Gelo"] = {
411039,
},
["Imunidade a Idioma"] = {
411040,
},
["Ouro Pesado"] = {
411045,
},
["Portal para Uldum"] = {
411046,
},
["Portal para os Ermos"] = {
411048,
},
["Portal para o Estreito Tiragarde"] = {
411052,
462565,
},
["Teste Hiperbárico - Cancelar/Descarregar"] = {
411053,
},
["Teste Hiperbárico - Pré-carregamento"] = {
411054,
},
["Teste Hiperbárico - Transferência"] = {
411056,
},
["Portal para Nazmir"] = {
411059,
},
["Fantástico Fármaco Farínico Tira-Fungada"] = {
411060,
},
["Viz Aura [DNT]"] = {
411061,
411175,
411202,
411206,
411208,
},
["Evocar Riqueza Enterrada"] = {
411064,
},
["Badalada do Sino - Ping"] = {
411072,
},
["Cancel Auras [DNT]"] = {
411074,
411358,
411699,
430579,
437001,
441024,
443350,
461973,
464935,
472798,
1225017,
1234704,
1235099,
1240477,
1240478,
1243001,
},
["Teleporte: Azelamento"] = {
411080,
},
["Presença de Malygos"] = {
411081,
411089,
},
["Badalada do Sino - Aura"] = {
411084,
},
["Badalada do Sino - Áudio"] = {
411085,
},
["Artefato Muito Pesado"] = {
411087,
411088,
},
["Acordo de Valdrakken - Grau 26 - Correção de Armadura de Dracoleante Sinuoso"] = {
411090,
},
["Murloquinho Cura Vigia"] = {
411095,
},
["Soltar Artefato"] = {
411096,
},
["Sacerdote Sagrado 10.1, Conjunto de Classe, 2 pç"] = {
411097,
},
["Golpes do Espírito da Tempestade"] = {
411098,
1250725,
},
["[DNT] Warnings"] = {
411099,
416228,
417363,
418428,
},
["Estilhaços de Artefato"] = {
411101,
},
["Concluir Ch 5 e Atraso para Ch 6"] = {
411104,
},
["Aurântia - Ping 1"] = {
411105,
},
["Aurântia - Ping 2"] = {
411106,
},
["Aurântia - Ping 3"] = {
411107,
},
["Idioma Nativo"] = {
411108,
},
["Protótipo Levitante"] = {
411109,
},
["Newsie"] = {
411110,
},
["Liberação Malcheirosa"] = {
411111,
},
["Bomba Olorosa"] = {
411112,
411114,
},
["Malhando"] = {
411113,
},
["Dilacerado"] = {
411116,
413064,
413065,
413066,
},
["Fase: Guardas Durante Fogo"] = {
411121,
},
["Fase: Guardas Fora do Fogo"] = {
411123,
},
["Campo de Impregnação Concluído"] = {
411135,
},
["Examinar Dispositivo"] = {
411137,
},
["Indumentária: Ornato de Renovação Lazúli"] = {
411139,
},
["Evocar Bolsa de Lembrancinhas"] = {
411142,
},
["Magma Explosivo"] = {
411149,
411182,
411848,
},
["Presença de Neltharion"] = {
411155,
411156,
},
["Cuspe da Natureza"] = {
411160,
},
["Erupção Dourada"] = {
411161,
},
["Terra Cuspida"] = {
411162,
},
["Chave Cinzelada a Luz"] = {
411170,
411171,
411181,
411200,
411204,
411228,
411229,
411232,
411233,
411234,
411235,
411259,
411261,
411262,
411264,
411265,
411277,
411278,
411382,
411384,
411390,
411391,
411392,
},
["Evocar Esquelethyr"] = {
411180,
},
["Evocar Gosma"] = {
411183,
},
["Cancel Viz Aura [DNT]"] = {
411197,
411207,
411209,
},
["Fazendo Carinho em Raidon"] = {
411198,
},
["Sal de Cheiro"] = {
411211,
},
["Borralho Derretido"] = {
411219,
411221,
411223,
411303,
411305,
},
["Chamas de Ignara"] = {
411230,
},
["Gelado!"] = {
411243,
},
["Aura de Caracol Indo para Casa"] = {
411244,
},
["Summon Elementals[DNT]"] = {
411245,
},
["Maintain  Elementals[DNT]"] = {
411246,
},
["Q06 - Aceitar Feitiço"] = {
411247,
411248,
},
["Equipe da Casa"] = {
411250,
},
["Equipe de Exploração"] = {
411252,
},
["Q06a - Remover Clone"] = {
411255,
},
["Ventos do Santuário"] = {
411256,
},
["Cancelar Aura de Cheirovisão"] = {
411257,
},
["Evocar Espírito Djaradin"] = {
411260,
},
["Remover Aura de Bandeira"] = {
411268,
},
["Gravação Holográfica de Neltharion"] = {
411271,
},
["[DNT] Warning"] = {
411273,
1247808,
},
["Transformação de Ebyssian - Semblante para Dragão"] = {
411274,
},
["Transformação de Ebyssian"] = {
411275,
},
["Cancelar Atraso de Guardião de Aurântia"] = {
411276,
},
["Laço de Bicho"] = {
411283,
411285,
411296,
411301,
411960,
},
["Alvo Atacável"] = {
411287,
},
["Cafungada Extravagante"] = {
411292,
411294,
},
["Evocar Matriz de Conhecimento Titânico"] = {
411293,
},
["Salva da Peixada"] = {
411300,
},
["Salva Cósmica"] = {
411302,
},
["Morcego Estridente e Zangado"] = {
411304,
},
["Expelimento Lítico"] = {
411306,
411310,
411313,
411321,
411324,
411328,
},
["[DNT] Random Events"] = {
411350,
416234,
417367,
418500,
421183,
},
["Parafuso Exposto"] = {
411351,
},
["Força de Tyr"] = {
411353,
411371,
},
["Farim Cava Túnel"] = {
411356,
412369,
},
["Abraçomelo"] = {
411357,
411403,
},
["Arremessar Orbe"] = {
411359,
412257,
},
["Reinicialização"] = {
411360,
},
["[DNT] Hugshroom"] = {
411361,
411362,
411363,
},
["GENÉRICO - Transformar Invisível, Não Interagível Durante Gatilho Periódico"] = {
411364,
},
["[DNT] Summon Bolt 001"] = {
411365,
},
["Cancelar Todas as Conversas Privadas"] = {
411366,
},
["Caracol de Lava Picante"] = {
411367,
413311,
},
["Alimentar Magmorax"] = {
411368,
},
["Evocar Dupla de Espíritos Djaradins - A"] = {
411373,
},
["Monge Andarilho do Vento 10.1, Conjunto de Classe, 4 pç"] = {
411375,
},
["Vulnerabilidade à Chama Sombria"] = {
411376,
},
["Imagem de Neltharion"] = {
411388,
411389,
},
["Jorro Aquático"] = {
411393,
},
["Alga Enredante"] = {
411394,
411396,
},
["Cristal Vil Potencializado"] = {
411398,
411456,
},
["Estouro Salobro"] = {
411399,
},
["Pancada Espectral"] = {
411404,
},
["Raiva Espiritual"] = {
411405,
},
["Barragem Borbulhante"] = {
411407,
411596,
411597,
411604,
411610,
},
["Pesadelo Concentrado"] = {
411408,
},
["Lambendo"] = {
411409,
},
["Largar Cristal Vil"] = {
411410,
411420,
},
["[DNT] Shady Individual Kill Credit"] = {
411411,
},
["Chá do Sr. Girassol"] = {
411412,
456854,
},
["Cristal Inconspícuo"] = {
411413,
411414,
412593,
412597,
},
["[DNT] Shadow Cosmetic"] = {
411415,
},
["Conversa de Reação do Sr. Girassol"] = {
411418,
},
["[DNT] Bolt Ride Peeved Vehicle"] = {
411419,
},
["Enter Delves (DNT)"] = {
411423,
},
["Evocar Dupla de Espíritos Djaradins - B"] = {
411425,
},
["Urna Djaradin dos Espíritos"] = {
411427,
},
["Varredura de Ordem"] = {
411428,
},
["Cronotessitura"] = {
411429,
411433,
411434,
},
["Meleca de Caracol"] = {
411431,
},
["Varredura de Alvo"] = {
411435,
},
["Lacerações Brutais"] = {
411437,
},
["Tremor de Tela da Batida"] = {
411440,
},
["[DNT] Summon Bolt 002"] = {
411441,
},
["[DNT] Summon Bolt 003"] = {
411442,
},
["[DNT] Summon Bolt 004"] = {
411443,
},
["[DNT] Summon Bolt 005"] = {
411444,
},
["[DNT] Summon Bolt 006"] = {
411446,
},
["Ritual of Summoning - Summon Portal [DNT]"] = {
411447,
415241,
},
["Ysergla"] = {
411448,
},
["Impacto de Calor"] = {
411449,
},
["[DNT] Peeved Despawn Bolts Ping"] = {
411450,
},
["Cosmético - Tomando Notas, Drogbar"] = {
411451,
},
["Velocidade de Caracol"] = {
411454,
411564,
},
["[DNT] Exposed Bolt Despawn"] = {
411455,
},
["Passos Viscosos"] = {
411459,
},
["Visgo de Azmerloth"] = {
411460,
},
["[DNT] Test Spell: Missile"] = {
411462,
},
["Ofensivas de Fyrakk: Pré-carregamento de Fumaça"] = {
411463,
},
["Enjoo Lesmento"] = {
411466,
},
["[DNT] Peeved Reboot Heal"] = {
411468,
},
["Desativando Elementos"] = {
411472,
},
["Fedor Horroroso"] = {
411473,
},
["Descartar Cascalho"] = {
411474,
},
["Cancelar Varredura de Alvo"] = {
411475,
},
["Poeira de Cascalho"] = {
411484,
},
["Puxar Parafuso Exposto"] = {
411495,
},
["Preparação do Cóptero"] = {
411497,
467448,
1298055,
1320593,
},
["[DNT] Pull Exposed Bolt Beam"] = {
411498,
},
["Revoada Fulgurante"] = {
411502,
},
["Efeito de Feitiço Dourado"] = {
411506,
},
["Evocar Gatilho de Objeto Fedorento"] = {
411522,
},
["Q07a - RP Aura Concluída"] = {
411524,
},
["[DNT] Exit"] = {
411525,
448798,
},
["Aura Sonora"] = {
411529,
1246509,
},
["Círculo de Rejuvenescimento"] = {
411541,
411544,
414599,
},
["Q07xa - Ao Aceitar"] = {
411543,
},
["Cronoporte para Lordaeron"] = {
411545,
},
["Placa de Pressão Ativada"] = {
411546,
},
["Placa de Pressão Desativada"] = {
411548,
},
["Cancelar Proxy de Interrupção"] = {
411549,
},
["Rebite"] = {
411550,
},
["Expedição Bem-Sucedida"] = {
411552,
},
["Entregar Mapa a Myrrit"] = {
411553,
414403,
},
["Cronoporte para Orla do Éon"] = {
411555,
},
["[DNT] Exposed Bolt 001 Removed Ping"] = {
411557,
},
["[DNT] Exposed Bolt 002 Removed Ping"] = {
411558,
},
["[DNT] Exposed Bolt 003 Removed Ping"] = {
411559,
},
["[DNT] Exposed Bolt 004 Removed Ping"] = {
411560,
},
["[DNT] Exposed Bolt 005 Removed Ping"] = {
411561,
},
["[DNT] Exposed Bolt 006 Removed Ping"] = {
411562,
},
["Escorpião de Cristal Vil"] = {
411565,
},
["Escaneando"] = {
411566,
},
["Eye of Kilrogg Cancel [DNT]"] = {
411567,
},
["Arremesso de Cristal Vil"] = {
411570,
411571,
},
["Marcar Cupom da Caverna Comrpado"] = {
411572,
},
["Magmostarda"] = {
411573,
},
["Altar of Storms Teleport [DNT]"] = {
411574,
},
["Escargulido"] = {
411581,
},
["Tempestade de Dinamite"] = {
411585,
411586,
411587,
},
["Toupeiratriz 3000"] = {
411588,
411589,
},
["Escaneado Recentemente"] = {
411592,
},
["Evocar Luz"] = {
411595,
},
["Nuvem Fedida"] = {
411598,
},
["Visuais de Kagni"] = {
411599,
},
["Odor Horroroso"] = {
411600,
},
["Símbolo da Amizade"] = {
411602,
},
["Fervendo"] = {
411607,
},
["Beta Despawn [DNT]"] = {
411611,
},
["Visual de Bigorna"] = {
411612,
},
["Definir Mapa da Pedra-chave: O Pináculo do Vórtice"] = {
411613,
},
["Crédito: Chegou à Entrada da Sala do Último Chefe"] = {
411620,
},
["Q08 - Cena de Entrada de Carroça"] = {
411621,
},
["Estouro Meridional"] = {
411625,
},
["Q08 - Cena de Entrada de Carroça - Abandonar"] = {
411627,
},
["Correntes Ardentes"] = {
411633,
},
["Escultor Vulcânico"] = {
411634,
},
["Enviar Ping a Evocações"] = {
411636,
},
["Ovo Mexido"] = {
411638,
},
["Paulada Encharcada"] = {
411644,
},
["Orbe Gélido"] = {
411645,
1313402,
1313448,
},
["Orbe do Fogo"] = {
411646,
427977,
428553,
428556,
428558,
443918,
},
["Visual de Vela"] = {
411651,
},
["FX de Porta"] = {
411652,
},
["Estandarte do Pesadelo"] = {
411653,
},
["Conversa > Conversa - Sentada (Chão)"] = {
411654,
},
["Aura de Conversa: Conversa Sentada - Farim"] = {
411655,
},
["Recuperar Desenhos"] = {
411656,
411662,
411663,
411665,
},
["Argumentos de Peso"] = {
411658,
411667,
},
["Baa'lial"] = {
411660,
411791,
},
["Arrogância Dominadora"] = {
411661,
},
["Introdução de Chamas - Seta"] = {
411664,
},
["Visual de Pergaminhos"] = {
411668,
},
["Experimentar Visual"] = {
411683,
},
["Conjurar Pena"] = {
411685,
},
["Cancelar Gelo"] = {
411686,
},
["Cancelar Fogo"] = {
411687,
},
["FX de Interruptor de Atalho"] = {
411689,
},
["Batuque Djaradin"] = {
411690,
},
["Progresso do Objetivo"] = {
411691,
},
["Evocar Verme de Cristal"] = {
411694,
},
["Gelo Antichamas"] = {
411696,
411702,
411768,
},
["Chama Antigelo"] = {
411698,
411705,
},
["Mordida Babada"] = {
411700,
},
["Formar Salvera"] = {
411706,
412013,
},
["Sentidos Primevos"] = {
411710,
},
["RP Aura Visual de Conduíte"] = {
411723,
},
["Cobertura Obsidiana"] = {
411725,
},
["[DNT] Summon Hearthstone Card"] = {
411726,
},
["Indumentária: Capuz e Manto da Hostilidade"] = {
411727,
},
["Combinar Fragmentos"] = {
411729,
411838,
450842,
},
["Evocar Djaruun"] = {
411740,
},
["Visão Real"] = {
411745,
420845,
421141,
},
["Specimen Vial Stalker RP Transform [DNT]"] = {
411746,
},
["Estilhaços de Elemêntio"] = {
411747,
411748,
411749,
411750,
},
["Verificação de Estado Global de Lixo"] = {
411751,
},
["Introdução de Chamas - Explosão"] = {
411752,
},
["VFX do Ministro do Ar"] = {
411753,
},
["Matar Lixo"] = {
411757,
411758,
},
["Introdução de Chamas - Aura de Seta"] = {
411759,
},
["Introdução de Sombra - Seta"] = {
411760,
},
["Introdução de Sombra - Aura de Seta"] = {
411761,
},
["Introdução de Sombra - Explosão"] = {
411762,
},
["Estouro Infinito"] = {
411763,
},
["Muuurrrrrrrrrrrrrrrrgle"] = {
411765,
},
["Visual: Leitura de Wrathion"] = {
411766,
},
["Tomo de Wrathion - Dá ao Jogador"] = {
411771,
},
["Tomo de Wrathion - Jogador Tem"] = {
411772,
},
["Deixar Lavabol"] = {
411776,
},
["Q02 - Remover Clone"] = {
411779,
},
["Cancelar Investida do Fogo"] = {
411781,
},
["Cancelar Investida de Gelo"] = {
411782,
},
["Pedra da Alma na Cabeça"] = {
411783,
},
["Abordado!"] = {
411786,
411790,
},
["Evocação de Teste"] = {
411788,
},
["Cancelar Invisibilidade"] = {
411789,
},
["Punição do Pilar"] = {
411792,
},
["Anel da Ostentação Flamejante"] = {
411794,
411826,
411827,
411831,
411833,
411846,
},
["[DNT] Pylon Knockback"] = {
411796,
},
["Pelomel Joga Isca"] = {
411797,
},
["Gosma Rastejante"] = {
411798,
411799,
},
["Partícula de Nasz'uro"] = {
411800,
412624,
412637,
},
["Escamas Envolventes de Voraxiano"] = {
411801,
},
["Básico!"] = {
411805,
},
["Verificação de Jogador"] = {
411806,
1310091,
1310093,
},
["Frenesi de Fyrakk"] = {
411807,
411810,
411812,
},
["Replay do Holograma de Neltharion"] = {
411815,
},
["Q07a - Ping de Sabellian"] = {
411816,
},
["10.1 Ofensivas de Fyrakk - Fyrakk está se Aproximando - Visual de Jogador (ZTO)"] = {
411818,
},
["Transição para Draconídeo Zskarn Mutante VO"] = {
411819,
},
["Transição para Dracthyr Zskarn VO"] = {
411820,
},
["Q07xa - Limpar Aura"] = {
411822,
},
["[DNT] Interact: Instigator Aura"] = {
411823,
},
["Neutralizar Cargas"] = {
411828,
411829,
},
["Pedrisco da Caverna"] = {
411834,
411835,
411836,
411840,
},
["Ruína Flamejante"] = {
411837,
411839,
411842,
},
["Evocar Verme de Magma"] = {
411847,
},
["[DNT] Swimming in Lava"] = {
411857,
},
["Teleporte para o Centro"] = {
411860,
},
["Teleporte para Sarkareth"] = {
411861,
},
["Bile Ácida"] = {
411862,
},
["IE"] = {
411863,
},
["See 1 [DNT]"] = {
411864,
},
["See 2 [DNT]"] = {
411865,
412319,
},
["See 3 [DNT]"] = {
411866,
},
["See 0 [DNT]"] = {
411867,
},
["Map Hint [DNT]"] = {
411868,
},
["[DNT] Aberrus - Rashok - Sound Boost - Test"] = {
411869,
},
["Pedriscos da Caverna"] = {
411870,
},
["Pouso Pavoroso"] = {
411872,
411873,
411874,
411877,
},
["Aplicar Fecho de Cinto Sombrio"] = {
411897,
411898,
411899,
},
["Fluido Lúgubre"] = {
411900,
},
["Recipiente de Sombras"] = {
411901,
411902,
411903,
411904,
},
["Fervura de Labareda"] = {
411905,
},
["Recipiente de Chamas"] = {
411906,
411907,
411908,
411909,
},
["Consumir Chama Sombria"] = {
411912,
},
["Exaustor de Chama Sombria"] = {
411913,
},
["Grand Vizier Ertan VFX"] = {
411915,
},
["Meneio de Fogo Mórbido"] = {
411916,
},
["Emissão de Fogo Mórbido"] = {
411917,
411918,
},
["Aço Infernal Despedaçado"] = {
411921,
413141,
},
["Boca de Broca"] = {
411923,
411924,
},
["Elevação Cósmica"] = {
411927,
411928,
412599,
412600,
},
["Proteína de Rochamora"] = {
411931,
},
["Ímã de Caos em Campo"] = {
411933,
},
["Motilidade Magnética"] = {
411934,
},
["Areias Revigorantes"] = {
411935,
411937,
},
["[DNT] Pylon Ping"] = {
411936,
},
["[DNT] Pylon Explosion"] = {
411939,
413792,
},
["[DNT] Robot Explosion"] = {
411941,
},
["<DNT> Main Console"] = {
411943,
},
["<DNT> Ore Processors"] = {
411945,
},
["Auxílio dos Milênios"] = {
411949,
411952,
412029,
},
["Tessitura do Portal"] = {
411954,
},
["[DNT]Shadowflame Aura Visual"] = {
411962,
},
["[DNT] Stink Cloud"] = {
411963,
424554,
},
["[DNT]Stun Self 5s"] = {
411967,
},
["Defesa dos Milênios"] = {
411969,
},
["Escamas Coletadas"] = {
411984,
},
["[DNT] Field Despair Bot Knockback"] = {
411986,
},
["Cronofusão"] = {
411994,
412393,
},
["[DNT]Self Damage"] = {
412006,
},
["Cosmetic Visual [DNT]"] = {
412010,
412648,
421433,
},
["Corpo a Corpo Cronorreforçado"] = {
412011,
412017,
},
["Fatia Temporal"] = {
412012,
412044,
},
["[DNT] Mass Disintegration"] = {
412014,
412069,
},
["Galhardete de Obsidiana"] = {
412015,
},
["À Espreita da Presa"] = {
412021,
412022,
415954,
1282382,
},
["[DNT] Test Sound VO Mono with Stereo Sweetener"] = {
412026,
},
["Cronoqueima"] = {
412027,
},
["Light Trigger - Player"] = {
412037,
},
["Aparecimento do Goblin do Tesouro!"] = {
412038,
},
["Light Maintain Aura - Player"] = {
412048,
},
["Rasgo Temporal"] = {
412052,
412055,
412060,
412063,
412065,
412099,
412110,
412111,
412125,
412126,
},
["Vínculo Infinito"] = {
412061,
},
["Análise Térmica"] = {
412062,
},
["Míssil de Sangue"] = {
412068,
412071,
},
["[DNT]Deactivate Dragonfire Traps Aura"] = {
412070,
},
["Contaminação"] = {
412074,
412075,
1242073,
1269352,
1269355,
},
["DNT Treasure Goblin Portal"] = {
412076,
},
["[DNT] Deep Breath"] = {
412082,
412085,
},
["[DNT] Evil Chromie Trash Gun Robot Spawn - Add Gun"] = {
412086,
},
["Draco Asa Etérea da Gruta"] = {
412088,
},
["Esfera de Purificação"] = {
412089,
412090,
412093,
412095,
},
["Pisotear Criatura"] = {
412094,
},
["Soulstone Cancel [DNT]"] = {
412098,
413956,
},
["[DNT] Player Cast Robot Magnet Aura - Enter"] = {
412102,
},
["Pesquisa Sísmica"] = {
412104,
412105,
412119,
412124,
},
["Resistência Magnética"] = {
412106,
},
["[DNT] Player Cast Robot Magnet Aura - Exit"] = {
412108,
},
["Turistando"] = {
412112,
412654,
},
["Incorporalidade"] = {
412127,
464370,
464749,
1240080,
1259073,
1260502,
1302132,
},
["Orbe da Contemplação"] = {
412128,
412129,
412130,
412131,
418418,
418435,
},
["Defensiva"] = {
412132,
412133,
412134,
412146,
412147,
412148,
412149,
},
["Cosmetic RP"] = {
412141,
412142,
412143,
412144,
412145,
412203,
412204,
412243,
412481,
412696,
412728,
412883,
},
["Acrescentar Afixo de Pedra-chave: Defensiva"] = {
412150,
},
["Raízes Agarrantes Profundas"] = {
412151,
412155,
412157,
412162,
412163,
412173,
},
["Sombras da Escuridão"] = {
412152,
412154,
},
["Unmarred Lasher Visual"] = {
412153,
},
["Cancelar Escuridão"] = {
412158,
},
["Resiliência Luminosa"] = {
412168,
},
["Mordiscar Incessante"] = {
412172,
},
["Deflexão Incandescente"] = {
412176,
},
["Jorro de Pedras"] = {
412177,
412186,
412187,
412213,
},
["Gigaexplosão Eletrobombada"] = {
412200,
412225,
},
["Tempestade de Areia Envolvente"] = {
412212,
412215,
412238,
412242,
412244,
412246,
412708,
412709,
414922,
},
["Rochas Colocadas"] = {
412216,
},
["Emberthal Ch2 Singed on accept Event"] = {
412217,
},
["Vantagem Sombria"] = {
412222,
},
["Visgo Viscoso"] = {
412226,
412227,
},
["Cura de Vigia Ferido"] = {
412229,
},
["Salva de Setas a Jato"] = {
412233,
412239,
},
["Envenenar Lâmina"] = {
412235,
412240,
},
["Corrida do Caixote"] = {
412241,
},
["Deslocamento Arcano"] = {
412252,
412275,
412276,
},
["Soco Viscoso"] = {
412262,
},
["[DNT] No Laughing Matter Guardian - Thomas"] = {
412266,
412267,
},
["Revolta Arcana"] = {
412284,
412289,
},
["Tempestade Chamanegra"] = {
412288,
412310,
412620,
},
["[DNT] Alt Faction You"] = {
412291,
412292,
412295,
},
["[DNT] Alt Faction Tabard"] = {
412297,
},
["Isca de Criatura Recém-colocada Aqui"] = {
412299,
},
["Feixe do Limpador de Impurezas"] = {
412301,
},
["Cálamos Chamanegra"] = {
412312,
412313,
412332,
},
["Limpador de Impurezas"] = {
412315,
},
["Sair Voando!"] = {
412320,
},
["Desjeitamento"] = {
412323,
},
["[DNT]Zskarn Achievement Tracker"] = {
412327,
},
["Capitão-do-céu Kragg"] = {
412329,
},
["Veneno Verde"] = {
412334,
},
["Acender Item Pessoal (5 Cargas)"] = {
412347,
},
["Teia Diáfana Temporal Potencializada"] = {
412350,
412359,
421447,
},
["[DNT] Death Transformation"] = {
412357,
},
["[DNT] Madam Shadow's Soulstone NPC Cast"] = {
412358,
},
["Estouro Calcificante"] = {
412360,
412361,
},
["Luz de Ático"] = {
412363,
426361,
},
["Terra Rompedora"] = {
412366,
412370,
412372,
412394,
420476,
420477,
420481,
},
["Telúmino Cegante"] = {
412368,
},
["Cobertura de Pó"] = {
412371,
},
["Areias Estonteantes"] = {
412378,
},
["[DNT]Curse Kill Credit"] = {
412380,
},
["Arremesso de Luz"] = {
412381,
412382,
},
["[DNT] Cancel Convo"] = {
412384,
412392,
412439,
},
["Blub"] = {
412389,
},
["Uivos Aterrorizantes"] = {
412402,
},
["Amálgama Volátil"] = {
412403,
413342,
},
["[DNT] Molten Vortex"] = {
412407,
},
["Hora da Pancada"] = {
412408,
},
["Alquimia Gastronômica"] = {
412414,
412415,
},
["Rádula Cristalina"] = {
412420,
412459,
},
["Imundície Repugnante"] = {
412431,
},
["Evacuação Gastronômica"] = {
412436,
},
["Salto Amplo"] = {
412441,
412444,
412446,
412460,
412463,
},
["DNT Countdown Timer"] = {
412445,
430559,
1238959,
1240032,
1320111,
},
["Atenção fixada."] = {
412447,
},
["Garras Esfolantes"] = {
412448,
412449,
},
["[DNT] Thomas Finds Stone Conversation"] = {
412451,
},
["Subjugação de Demônio"] = {
412453,
},
["Mescla"] = {
412454,
},
["Subjugate Cancel [DNT]"] = {
412458,
},
["Águas Revoltas"] = {
412471,
},
["[DNT] Cover Death Transformation"] = {
412472,
},
["Lançamento no Ar"] = {
412473,
430865,
},
["Sobrecarga Vulcânica"] = {
412474,
412476,
412482,
412490,
},
["Chapéu de Criomante"] = {
412484,
},
["Labaredas de Chamas"] = {
412486,
},
["Chapéu de Piromante"] = {
412487,
},
["Peixe Pança"] = {
412489,
},
["Chapéu de Arquimago"] = {
412491,
},
["Apocabíceps"] = {
412492,
412493,
412494,
},
["Pernas de Aço"] = {
412495,
412496,
},
["Poça Estagnante"] = {
412497,
412498,
},
["Uivo de Dragão"] = {
412500,
},
["Aura: Cheiro de Canela"] = {
412512,
},
["[DNT] Summon Legion You"] = {
412515,
},
["Aura: Cheiro Invisível"] = {
412517,
},
["[DNT] Cancel Legion You Aura"] = {
412520,
},
["Vencedor - Pulso"] = {
412523,
},
["Galhardete da Lenda Obsidiana"] = {
412530,
},
["Caminho dos Naarus"] = {
412555,
},
["Vencedor - Pose"] = {
412561,
421062,
},
["[DNT] Bell Toll - Aura"] = {
412565,
},
["[DNT] Bell Toll - Audio"] = {
412567,
},
["Vencedor - Pose B"] = {
412568,
},
["[DNT]Conduit Stalker Inactive Visual Aura"] = {
412575,
},
["[DNT] Kill Credit: Suzannah Soulstone"] = {
412576,
},
["[DNT] Thomas Reunites With Suzannah"] = {
412577,
},
["[DNT]Conduit Stalker Active Visual Aura"] = {
412578,
},
["(DNT) Travel Instantly to Valdrakken"] = {
412579,
},
["[DNT] Cultist Stuns Thomas"] = {
412588,
414012,
},
["Libertando alma"] = {
412592,
413009,
413032,
},
["[DNT] Kill Credit: Gina Soulstone"] = {
412594,
},
["[DNT] Kill Credit: Joel Soulstone"] = {
412596,
},
["Chapéu de Druida"] = {
412606,
},
["[DNT] Headless Horseman Spawn Cosmetic"] = {
412608,
},
["[DNT] Complete Quest Cancels"] = {
412615,
},
["[DNT] Shadowflame Tank Broken"] = {
412617,
},
["Passada Ebânea"] = {
412618,
},
["Dummy - Interact Spell on Creature Record [DNT]"] = {
412619,
},
["Jorro de Chama Sombria"] = {
412622,
412627,
412628,
},
["Derramamento de Chama Sombria"] = {
412625,
},
["Estandarte da Chama Partida"] = {
412626,
412631,
412633,
},
["[DNT] Laura's Test Spell"] = {
412630,
},
["Light Maintain Aura - Small"] = {
412634,
442506,
},
["Contribuir com Resquício Radiante"] = {
412635,
412638,
415778,
415780,
416073,
416074,
416100,
416859,
426045,
426083,
426092,
426119,
426128,
426135,
426139,
426163,
426164,
431254,
431257,
431260,
431261,
431262,
431945,
431947,
432019,
432020,
433208,
433209,
433210,
433321,
436872,
436873,
436877,
436912,
436914,
436915,
436916,
442523,
442524,
},
["Ajuste de Tamanho"] = {
412639,
442504,
},
["Light Trigger - Small"] = {
412640,
442563,
},
["[DNT] Legion You Active Aura"] = {
412641,
},
["Transmogrificador Etéreo"] = {
412643,
},
["Light Maintain Aura - Large"] = {
412646,
442514,
},
["Light Maintain Aura - Biggest"] = {
412647,
442515,
},
["Light Trigger - Large"] = {
412649,
442582,
},
["Light Trigger - Biggest"] = {
412650,
442586,
},
["[DNT] Legion You Gear"] = {
412659,
},
["Onda Destrutiva"] = {
412661,
},
["[DNT] Flame Additive"] = {
412663,
},
["[DNT] Shadow Additive"] = {
412664,
},
["Coletar Ouro"] = {
412665,
},
["Light Maintain Aura - Medium"] = {
412666,
442509,
},
["Light Trigger - Medium"] = {
412667,
442574,
},
["Belisquinho"] = {
412669,
},
["[DNT] Base Sword visual"] = {
412670,
},
["Pinçadas e Beliscos"] = {
412672,
412674,
},
["[DNT] Sword Transform Trigger"] = {
412676,
},
["Acúmulo de Aura"] = {
412677,
442519,
},
["Pinçadão"] = {
412678,
},
["Shandris Guardian [DNT]"] = {
412679,
412682,
412752,
412753,
},
["Temporizador de Acúmulo"] = {
412680,
442548,
},
["Removedor de Acúmulo"] = {
412681,
442549,
},
["Salma Saldean Breadbasket Guild Name Override [DNT]"] = {
412683,
},
["Farmer Saldean Breadbasket Guild Name Override [DNT]"] = {
412684,
},
["Evocação de Espada"] = {
412690,
},
["Fire Visual [DNT]"] = {
412691,
413261,
414776,
433755,
473693,
1218518,
},
["Perto o Bastante"] = {
412701,
},
["Cancelamento Perto o Bastante"] = {
412702,
},
["Fios Entrelaçados"] = {
412713,
},
["Mostre Sua Força"] = {
412716,
},
["[DND] Quest Credit Check"] = {
412717,
},
["Amanhã, Hoje"] = {
412723,
},
["Mortalha da Sentinela"] = {
412731,
412766,
412804,
},
["Domínio Obstinado"] = {
412733,
},
["Area Visual [DNT]"] = {
412739,
412743,
414060,
414061,
},
["Clone Testing [DNT]"] = {
412741,
},
["Visible Test Aura [DNT]"] = {
412742,
},
["X.X Hunter - Pet Model Test - Test Spell - SJC"] = {
412744,
},
["Point Visual [DNT]"] = {
412745,
},
["Removedor de Carga de Luz"] = {
412746,
},
["Luz Aprisionante"] = {
412747,
415223,
},
["Cargas de Luz"] = {
412748,
},
["Carregando Filhote Perdido no Tempo"] = {
412760,
},
["Encarnar"] = {
412761,
421830,
421831,
431905,
},
["[DNT] Spider Tank Death Explosion"] = {
412764,
},
["[DNT] AICast: Pings"] = {
412765,
},
["Cinco Brasões da Chama Sombria do Dragonetinho"] = {
412767,
},
["Decomposição Anacrônica"] = {
412768,
412769,
},
["[DNT] Cancel Bear Cub Aura"] = {
412771,
},
["Domínio Corrompido"] = {
412772,
412777,
412794,
},
["Dez Brasões da Chama Sombria do Dragonetinho"] = {
412773,
},
["Solo de Tambor"] = {
412775,
412778,
412781,
},
["Quinze Brasões da Chama Sombria do Dragonetinho"] = {
412776,
},
["Dez Brasões da Chama Sombria do Draco"] = {
412779,
},
["Cinco Brasões da Chama Sombria do Draco"] = {
412780,
},
["Quinze Brasões da Chama Sombria do Draco"] = {
412786,
},
["Garras Mais Afiadas"] = {
412795,
},
["Reflexos Mais Rápidos"] = {
412796,
},
["Cérebro Maior"] = {
412799,
},
["Junta Mais Leves"] = {
412801,
},
["Pele Mais Grossa"] = {
412802,
},
["Jorro de Praga"] = {
412803,
412806,
412810,
},
["[DNT] Set Daily Flag for WDC"] = {
412807,
},
["[DNT] Summon Guardian: Maiev Shadowsong"] = {
412808,
412809,
},
["[DNT] Pre-RP Transform"] = {
412812,
},
["[DNT] RP Transform"] = {
412813,
},
["Encantar a Multidão"] = {
412819,
},
["[DNT] On Platform"] = {
412821,
},
["Músculos Maiores"] = {
412828,
},
["Pelo Mais Fofo"] = {
412829,
},
["Glúteos Mais Fortes"] = {
412832,
412847,
412848,
417637,
417638,
},
["Visão Mais Aguçada"] = {
412833,
},
["Coração Mais Poderoso"] = {
412834,
},
["Revelação Escorchante"] = {
412837,
412838,
412927,
},
["Aceno para os Fãs"] = {
412844,
417109,
},
["Orbe Mutagênico de Ulderoth"] = {
412846,
},
["Pedrim Dissimulado!"] = {
412853,
412854,
},
["Fila para Câmaras Sorvedouras"] = {
412855,
},
["Fila para Relicário da Opulência"] = {
412856,
},
["Fila para Sangue da Pedra"] = {
412857,
},
["Fila para Audiência com Arrogância"] = {
412858,
},
["Fila para Vanguarda do Carcereiro"] = {
412859,
},
["Fila para Bastilha Sombria"] = {
412860,
},
["Fila para Grilhões do Destino"] = {
412861,
},
["Fila para Ajuste de Contas"] = {
412862,
},
["Fila para Pedra Angular da Criação"] = {
412863,
},
["Fila para Planícies Efêmeras"] = {
412864,
},
["Fila para Jugo da Dominação"] = {
412865,
},
["Fila para Plano Magistral"] = {
412866,
},
["Ritual [DNT]"] = {
412870,
},
["Umbral Detonation Achievement Aura [DNT]"] = {
412871,
},
["Penedo em Queda"] = {
412873,
412874,
},
["Fiery Meteor Achievement Aura [DNT]"] = {
412878,
},
["Saco de Resíduos da Chama Sombria"] = {
412880,
},
["Saco Grande de Resíduos da Chama Sombria"] = {
412881,
},
["Guarida das Chamas"] = {
412887,
},
["[DNT]Unstable Embers"] = {
412890,
413110,
},
["[DNT] Excavator Drill Emote"] = {
412896,
},
["Blistering Twilight Achievement Aura [DNT]"] = {
412899,
},
["Carregamento de Luz adicionado (adiciona 1 Carga) Pt. 2 (MDE)"] = {
412904,
},
["[DNT] Kill Credit: Cultist Appears"] = {
412908,
},
["Patuá da Inteligência"] = {
412909,
1239887,
1239890,
},
["Analisando Cálice"] = {
412910,
},
["Light Charging Missile (Visual) Pt1.  (MDE)"] = {
412911,
},
["Galhardete da Lenda Carmesim"] = {
412912,
},
["[DNT] Q01 - Relic Visual"] = {
412913,
},
["[DNT] Evil Chromie - Track Player Clones Spawned"] = {
412915,
},
["Carne e Osso"] = {
412916,
},
["Blacktalon Battleshout [DNT]"] = {
412917,
},
["Spawn Shadowflame Remnant [DNT]"] = {
412918,
},
["[DNT] Arcane Familiar - Visual"] = {
412919,
},
["Aprisionamento Imobilizante"] = {
412920,
412922,
412924,
},
["[DNT] Research Familiar - Split Up"] = {
412921,
412926,
412931,
},
["[DNT] Timeport to Feralas"] = {
412923,
},
["[DNT] Timeport to Everywhere Inn"] = {
412929,
419247,
419449,
},
["Summon Shadowflame Remnant [DNT]"] = {
412932,
},
["Conhecimento até a Tampa"] = {
412934,
420397,
420398,
},
["[DNT] Spider Tank Electric Emote"] = {
412940,
},
["Loa wearing Mask [DNT]"] = {
412942,
421522,
},
["Terra Derretida"] = {
412943,
},
["Reconstituição da Cena"] = {
412945,
412946,
414779,
414780,
415502,
415503,
415782,
415783,
415885,
415886,
415978,
415980,
416292,
416293,
416306,
416307,
416442,
416443,
416444,
416445,
416657,
416658,
416659,
416660,
418377,
418378,
418379,
418380,
418702,
418703,
418704,
418705,
421568,
421569,
421572,
421577,
},
["Obter Pista"] = {
412948,
412959,
412962,
413034,
413238,
413953,
413954,
415551,
415553,
415585,
415589,
415594,
415891,
415892,
415895,
415907,
415909,
416294,
416296,
416298,
416299,
416300,
416354,
416355,
416356,
416357,
416358,
416627,
416628,
416629,
416630,
416631,
418369,
418370,
418371,
418372,
418373,
418695,
418696,
418697,
418698,
418700,
421550,
421551,
421565,
421566,
421567,
},
["Indumentária: Fios Ensolarados do Vagabundo"] = {
412949,
},
["Indumentária: Fios Aquáticos do Vagabundo"] = {
412950,
},
["Indumentária: Fios Ameixa do Vagabundo"] = {
412951,
},
["Indumentária: Fios Desbotados do Vagabundo"] = {
412952,
},
["Indumentária: Fios Atijolados do Vagabundo"] = {
412953,
},
["Indumentária: Fios Camuflados do Vagabundo"] = {
412954,
},
["Indumentária: Fios Profundos do Vagabundo"] = {
412955,
},
["Indumentária: Fios Neblinosos do Vagabundo"] = {
412956,
},
["Indumentária: Fios Gramados do Vagabundo"] = {
412957,
},
["Indumentária: Fios Vivazes do Vagabundo"] = {
412958,
},
["Indumentária: Fios Sépia do Vagabundo"] = {
412960,
},
["Indumentária: Ornamentos Ensolarados do Errante"] = {
412966,
},
["Indumentária: Ornamentos Aquáticos do Errante"] = {
412967,
},
["Indumentária: Ornamentos Cor de Ameixa do Errante"] = {
412968,
},
["Indumentária: Ornamentos Desbotados do Errante"] = {
412969,
},
["Indumentária: Ornamentos Tijolo do Errante"] = {
412970,
},
["Indumentária: Ornamentos Camuflados do Errante"] = {
412971,
},
["Indumentária: Ornamentos Profundos do Errante"] = {
412973,
},
["Indumentária: Ornamentos Cor Neblinosos do Errante"] = {
412974,
},
["Indumentária: Ornamentos Gramados do Errante"] = {
412975,
},
["Indumentária: Ornamentos Vivazes do Errante"] = {
412976,
},
["Indumentária: Ornamentos Sépia do Errante"] = {
412977,
},
["Shadowflame Remnant Spawn Achievement Aura [DNT]"] = {
412978,
},
["Cronoporte para o Templo da Ordem"] = {
412980,
},
["Fire Specimen Vial Transform [DNT]"] = {
412981,
},
["Shadow Specimen Vial Transform [DNT]"] = {
412982,
},
["Shadowflame Specimen Vial Transform [DNT]"] = {
412983,
},
["Rogue Waves Precast VFX"] = {
412984,
412985,
},
["Cronoporte para o Baluarte de Tyr"] = {
412986,
413908,
418278,
},
["[DNT]Jump"] = {
412987,
413782,
413784,
},
["Peste do Cadáver"] = {
412989,
},
["[DNT] Zombie Explosion"] = {
412992,
},
["Light Trigger - Small +"] = {
412993,
442565,
},
["Light Maintain Aura - Small+"] = {
412994,
442508,
},
["[DNT] Zombie Aura"] = {
412996,
},
["Orbe de Proteção"] = {
412997,
412999,
},
["Light Maintain Aura - Biggest +"] = {
413006,
442518,
},
["Light Trigger - Biggest +"] = {
413007,
442593,
},
["Cronocorte"] = {
413013,
},
["[DNT] Kill Credit: First Soulstone"] = {
413016,
},
["Light Trigger - Medium +"] = {
413017,
442579,
},
["Light Maintain Aura - Medium +"] = {
413018,
442512,
},
["[DNT] Nerubian Caster Channel Emote"] = {
413022,
},
["Resplendor Ancestral"] = {
413023,
},
["Amuleto de Manequim"] = {
413025,
413036,
413038,
},
["Combinar Chamas"] = {
413033,
413037,
413040,
},
["[DNT] Ghoul Random Leap"] = {
413035,
},
["[DNT] Ghoul Leap"] = {
413039,
},
["Vida Talhada"] = {
413041,
416716,
},
["[DNT] Ghoul Kill and Eat"] = {
413042,
},
["Ecos Sombrios"] = {
413044,
413047,
},
["Pegada Medonha"] = {
413046,
},
["[DNT] ARTC - CAN"] = {
413048,
},
["[DNT] Timeport to Tiragarde Sound"] = {
413053,
},
["[DNT] Achievement Tracker"] = {
413056,
413077,
},
["Disfarce com Chapéu de Boralus"] = {
413057,
},
["[DNT] Cancel Hat Disguise Aura"] = {
413058,
},
["Apito da Sentinela"] = {
413061,
413062,
413063,
413092,
},
["[DNT] Djaruun Area Trigger"] = {
413067,
},
["[DNT]Golem Drain Spell"] = {
413069,
},
["Cancelar Ação de Repetição da IA"] = {
413081,
},
["Potencializar Essência Espectral"] = {
413086,
},
["[DNT] Jump to End Location"] = {
413087,
},
["[DNT] Dragon Isles - Sound Squisher - Wind Silencer"] = {
413101,
},
["[DNT] Trigger Despawn"] = {
413108,
},
["Armadilha Temporal!"] = {
413111,
413112,
},
["Realização do Ritual"] = {
413113,
417799,
},
["O Tempo Está Acabando!"] = {
413115,
},
["Lesma de Magma"] = {
413119,
},
["Mamute de Cerco"] = {
413121,
},
["Lança-setas Zaqali"] = {
413122,
},
["Pisão da Ruína"] = {
413123,
},
["Caracol-da-rocha"] = {
413125,
},
["Besouro da Caverna"] = {
413126,
},
["Adaga Rodopiante"] = {
413127,
413131,
413136,
},
["Rato Incandescente"] = {
413128,
},
["Jorro da Ruína"] = {
413129,
413130,
413137,
413138,
},
["Rugido Virulento"] = {
413133,
467176,
467177,
},
["Meneio da Lava Sombria"] = {
413134,
413135,
},
["Fragmento de Escudo de Ciclone"] = {
413157,
413158,
413159,
},
["[DNT] Kill Scarlet Cultist"] = {
413160,
},
["[DNT] Create Family Soulstones"] = {
413161,
},
["Sem Rumo nas Nuvens"] = {
413165,
413166,
413167,
},
["[DNT] Summon Aggro Helper"] = {
413173,
472749,
1213722,
},
["Salva Temporal"] = {
413177,
413193,
413194,
413195,
413196,
413202,
413220,
413222,
418328,
418331,
418338,
},
["[DNT] RTC - TGA"] = {
413180,
},
["[DNT] FREEDOM"] = {
413181,
},
["[DNT] Cancel Stuff"] = {
413183,
},
["Mount Hippogryph [DNT]"] = {
413185,
},
["[DNT] Hunter Killer Ping - Player Collision"] = {
413198,
},
["[DNT] Temporal Conflux"] = {
413200,
},
["Criar Especializações de Equipamento"] = {
413203,
},
["[DNT] Black Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413204,
},
["Antifase"] = {
413205,
},
["[DNT]Neldris Vat Break Periodic"] = {
413206,
},
["Evocar: Aranita Cega pelas Sombras"] = {
413207,
413216,
},
["Areia Levantada"] = {
413208,
},
["Alinhamento Fásico"] = {
413209,
},
["[DNT] Cancel Temporal Conflux"] = {
413210,
},
["Toque Temporal"] = {
413211,
},
["Carregar Teia Diáfana Temporal"] = {
413212,
413225,
413233,
},
["[DNT]Thadrion Vat Break Periodic"] = {
413214,
},
["Cronoexplosão"] = {
413219,
413315,
415554,
415769,
},
["Crona Normal"] = {
413221,
},
["[DNT] Red Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413226,
},
["[DNT] Bronze Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413227,
},
["[DNT] Blue Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413228,
},
["[DNT] Green Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413229,
},
["Acúmulo Máximo"] = {
413239,
},
["Evocação do Arauto"] = {
413240,
},
["Local Capturado"] = {
413241,
413398,
413437,
415442,
415473,
415486,
415511,
415540,
},
["Limpar Auras de Memórias Antigas"] = {
413244,
},
["[DNT] Rotpaw event"] = {
413245,
},
["Cronoporte para Salão das Sombras"] = {
413250,
},
["Reparar Ordem da Aurora Argêntea"] = {
413253,
},
["Tempestade Cadente"] = {
413262,
},
["Nova Cadente"] = {
413263,
413264,
},
["Eletricidade"] = {
413269,
413270,
413327,
},
["Impacto da Rajada Descendente"] = {
413271,
},
["Golpe Voltaico"] = {
413280,
413281,
413282,
413283,
413284,
413288,
413293,
413300,
},
["Pedras do Flagelo"] = {
413285,
},
["Rajada Descendente"] = {
413295,
413296,
413460,
413462,
},
["[DNT] Vat Break Explosion"] = {
413298,
413299,
413309,
413314,
},
["Mudança de Ventos"] = {
413313,
},
["[DNT] Jump Into Rift"] = {
413318,
},
["[DND] On Quest"] = {
413320,
},
["[DND] On Quest Cancel"] = {
413321,
},
["Reinicializar"] = {
413322,
},
["Destruir Proteção de Naxxramas"] = {
413328,
},
["[DNT] Stun Aura"] = {
413333,
},
["Chama Ata-feridas"] = {
413334,
},
["Meteoro de Chama Sombria"] = {
413339,
413340,
413341,
413343,
413345,
413346,
},
["[DNT] Land In Rift"] = {
413344,
},
["Ping de Cura"] = {
413347,
},
["Calor Recompositor"] = {
413348,
},
["Ejeção de Lava"] = {
413351,
413360,
413364,
413365,
413367,
413379,
},
["[DNT] Summon Prototype"] = {
413354,
},
["[DNT] Whirlwind Aura"] = {
413355,
},
["Cancel Order Hall Bypass [DNT]"] = {
413356,
},
["[DNT] Summon Poodad"] = {
413358,
},
["[DNT] Say to Player"] = {
413359,
},
["Angústia Terminal"] = {
413363,
},
["Rastreador de Jogador de Raszageth"] = {
413368,
413369,
},
["Send Event  [DNT]"] = {
413370,
461293,
},
["Saudação!"] = {
413371,
},
["Choro Proposital"] = {
413372,
417122,
},
["Mais Rugido!"] = {
413373,
417126,
},
["Vamos Ver Você Rir!"] = {
413374,
},
["Dance!"] = {
413375,
417128,
},
["[DNT]Tactical Destruction"] = {
413377,
},
["Face Player Area Trigger  [DNT]"] = {
413383,
},
["Sobrecarregar Campo de Aterramento"] = {
413385,
413386,
413465,
},
["Intermission Missiles to Shadowflame Vial [DNT]"] = {
413391,
},
["Visão Verdadeira"] = {
413394,
},
["Cronoporte para Dalaran"] = {
413401,
},
["[DNT] Power Stack Test + Credit Tracker (Minor Finds)"] = {
413408,
},
["Cavalgantes de Draco de Azeroth"] = {
413409,
},
["[DNT] Ride Urantwo"] = {
413412,
},
["Glifo do Shath'Yar"] = {
413413,
416125,
416137,
},
["[DNT] Conversation: Q02 Pre-Quest"] = {
413414,
},
["Coração do Trovão"] = {
413419,
},
["Pulso Trovejante"] = {
413423,
},
["Potencializar Ordem"] = {
413424,
},
["Hino Ondulante"] = {
413426,
},
["Feixe Temporal"] = {
413427,
413428,
},
["[DNT] Exit Urantwo"] = {
413435,
},
["Argola Infinita"] = {
413436,
},
["Iniciar 3ª Especialização do Conjurante"] = {
413441,
413484,
},
["Expulsão Sonolenta"] = {
413442,
426851,
},
["Proteção Vital"] = {
413443,
423459,
425794,
428983,
428984,
},
["Areias Deslocadas no Tempo"] = {
413444,
},
["Evocar Rastríctia da Morte"] = {
413450,
413531,
},
["Detecção de Presa do Dragão"] = {
413452,
},
["Intervalo do Gume da Tempestade"] = {
413455,
},
["Tessitura de Maldição"] = {
413458,
413464,
},
["Cronoporte para Dun Algaz"] = {
413459,
},
["Valunei Protegida"] = {
413461,
},
["Aplicações"] = {
413478,
442521,
},
["[DNT] Make it Bearable"] = {
413480,
},
["Ligação da Vida"] = {
413481,
413577,
420892,
420898,
420915,
420920,
423360,
423361,
423362,
423370,
423455,
423456,
425120,
425214,
},
["Chama de Ataque"] = {
413485,
},
["Atador do Sonho"] = {
413486,
413534,
413539,
413540,
413572,
422074,
422076,
422097,
422143,
422147,
422167,
423854,
},
["Chapéu Glacial"] = {
413490,
},
["Palas Glaciais"] = {
413491,
},
["Amarras Glaciais"] = {
413492,
},
["Perneiras Glaciais"] = {
413494,
},
["Calçados Glaciais"] = {
413495,
},
["Elmo Polar"] = {
413496,
},
["Espaldares Polares"] = {
413497,
},
["Cinto Polar"] = {
413498,
},
["Perneiras Polares"] = {
413499,
},
["Aquecedor de Pés Polar"] = {
413500,
},
["Coroa de Escama Gelada"] = {
413501,
},
["Ombreiras de Escama Gelada"] = {
413502,
},
["Banda de Escama Gelada"] = {
413503,
},
["Perneiras de Escama Gelada"] = {
413504,
},
["Pisoteadores de Escama Gelada"] = {
413505,
},
["Coifa da Perdição Gélida"] = {
413506,
},
["Dragonas da Perdição Gélida"] = {
413507,
},
["Cinta da Perdição Gélida"] = {
413508,
},
["Perneiras da Perdição Gélida"] = {
413509,
},
["Armífera do Castro das Flechas"] = {
413511,
},
["Punhal das Flechas"] = {
413512,
},
["Protetor da Vila das Flechas"] = {
413513,
},
["Canção de Ninar de Mirna"] = {
413514,
},
["Lasca Cambiante"] = {
413515,
},
["Elmo do Poder Perene"] = {
413516,
},
["Adereço de Cabeça da Fúria Celeste"] = {
413517,
},
["Força de Menethil"] = {
413518,
},
["Vidente de Almas"] = {
413519,
},
["Relva da Meia-noite"] = {
413520,
},
["Presa da Tecelã"] = {
413521,
},
["Pranto da Viúva"] = {
413522,
},
["Lâmina da Sombra"] = {
413523,
},
["Édito do Cruzado Redimido"] = {
413524,
},
["[DNT] Hot Potato Vehicle Aura"] = {
413526,
},
["Desviravolta"] = {
413529,
413532,
413536,
},
["Granada de Sucata Sobrecarregada"] = {
413530,
},
["[DNT] Check Unstable Essence Casts"] = {
413541,
},
["[DNT] Timeport to Naxxramas"] = {
413549,
},
["[DNT]  Check Unstable Essence Casts"] = {
413551,
},
["Piti Tempestuoso"] = {
413552,
413592,
},
["Arremessar Granada de Sucata Sobrecarregada"] = {
413553,
},
["[DNT] Demonic Eyes"] = {
413554,
413598,
413793,
},
["Puxar Alvo"] = {
413556,
},
["Mãe Esthra Suspensa"] = {
413558,
},
["[DNT] Summon Grenade"] = {
413559,
421109,
},
["Alertar Bot de IA para Seguir"] = {
413569,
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
["Assistência"] = {
413570,
426758,
1263600,
},
["Create Note [DNT]"] = {
413571,
},
["[DNT] Throw Potato At Rift"] = {
413574,
419786,
},
["[DNT] Throw Potato Select Target"] = {
413575,
},
["Quest Giver [DNT]"] = {
413576,
},
["[DNT] Threatening Roar"] = {
413578,
},
["Aranha Suspensa Grande"] = {
413581,
},
["Estouro Cromático"] = {
413585,
413767,
413768,
413769,
413776,
413777,
413781,
},
["Matriz Verdejante"] = {
413587,
418423,
420554,
420563,
423316,
423318,
424842,
425292,
425295,
425296,
426759,
426760,
426761,
427127,
},
["Ejeção Tóxica"] = {
413588,
413590,
},
["Ponderação da Pedra do Juramento"] = {
413595,
},
["[DNT] Heat Wave"] = {
413599,
},
["Mais Água"] = {
413601,
413707,
},
["Parar com a Água"] = {
413602,
},
["Conexão de Essência"] = {
413608,
413610,
415184,
},
["[DNT] Disarm"] = {
413609,
420662,
420675,
},
["Maldição Atemporal"] = {
413618,
413619,
413620,
413621,
},
["Devolver Páginas"] = {
413625,
},
["Brasathal"] = {
413645,
413646,
},
["[DNT] Extra Action Blocker Aura"] = {
413647,
},
["[DNT] Hot Potato Time Rift Aura"] = {
413649,
},
["[DNT] Time Rift Ping"] = {
413650,
},
["[DNT] Time Rift Impact"] = {
413653,
},
["Efeito de Tela da Fenda Temporal"] = {
413656,
},
["Cronastase"] = {
413657,
414262,
417460,
},
["Time Rift Spawn FX"] = {
413661,
417614,
417615,
},
["Time Rift Spawn FX (Large)"] = {
413662,
},
["Time Rift Spawn FX (Extra Large)"] = {
413663,
},
["Time Rift Spawn FX (Huge)"] = {
413665,
},
["Criar Gancho de Escalada"] = {
413666,
},
["Tic-toc!"] = {
413667,
},
["Armazenar Gancho de Escalada"] = {
413668,
},
["Augmentation Evoker NPC Booster"] = {
413669,
},
["[DNT] Capacitor Charge"] = {
413675,
},
["[DNT] Control Panel Stacks Up"] = {
413678,
},
["[DNT] Capacitor Ping On"] = {
413680,
},
["[DNT] Capacitor Ping Off"] = {
413681,
},
["Capacitor de Pancada"] = {
413682,
},
["Create Smelly Cheese  [DNT]"] = {
413691,
},
["[DNT] Control Panel Stacks Down"] = {
413696,
},
["Aprisionado no Tempo!"] = {
413699,
413705,
413706,
417136,
},
["Q05 - Abandonar Feitiço"] = {
413700,
},
["Elo Temporal"] = {
413701,
417352,
452924,
},
["Tacar!"] = {
413702,
},
["Tacar Brinquedos"] = {
413703,
413704,
414056,
},
["Widget Icons - Fire [DNT]"] = {
413708,
},
["[DNT]  Summon Rotpaw"] = {
413709,
},
["Fragmento Paracausal de Sesquenau"] = {
413710,
413711,
414838,
418896,
},
["[DNT] Hadwin Reacts to  Rotpaw Death"] = {
413713,
},
["[DNT] Update Phase Shift"] = {
413714,
},
["Decomposição Aprisionante"] = {
413717,
418550,
},
["[DNT] Shades of Scarlet Guardian"] = {
413718,
},
["[DNT] Shades  of Scarlet Guardian"] = {
413719,
},
["[DNT] Kill Credit: Speak to Fearful Crusader"] = {
413721,
},
["[DNT] Gear Distributed"] = {
413723,
},
["Distribuição de Equipamento"] = {
413724,
},
["[DNT] Kill Credit: Crusader Fades Away"] = {
413725,
},
["[DNT] Kill Credit: Speak to Dathrohan"] = {
413726,
},
["[DNT] Kill Credit: Dathrohan Fades Away"] = {
413727,
},
["[DNT] Travard goes to HQ"] = {
413728,
},
["[DNT] Kill Credit: Speak to Suzannah"] = {
413729,
},
["[DNT] Kill Credit: Suzannah Fades Away"] = {
413730,
},
["Indução Testemunhada"] = {
413731,
},
["[DNT]Lava Wave"] = {
413732,
},
["Soltar Chave de Boca"] = {
413734,
},
["Confluxo da Linha do Tempo"] = {
413737,
413809,
413810,
416888,
},
["Persuasor Nerubiano"] = {
413738,
},
["Lâmina do Poder Profano"] = {
413739,
},
["Machado de Osso Partido"] = {
413740,
},
["O Escarro Pestilento"] = {
413741,
},
["Braçadeiras da Vingança"] = {
413742,
},
["Gema dos Nerubianos"] = {
413743,
},
["O Último Sonho"] = {
413744,
},
["Cossolete de Placas do Constructo"] = {
413745,
},
["Lâmina do Serafim Caído"] = {
413746,
},
["Braceletes da Alma Ceifada"] = {
413747,
},
["Coração Frígido Encapsulado"] = {
413748,
},
["A Face da Ruína"] = {
413749,
},
["Precursor da Morte"] = {
413750,
},
["Olhar Frio da Serpe Gélida"] = {
413751,
},
["Encarada Frígida da Serpe Gélida"] = {
413752,
},
["Despertar da Perdição"] = {
413753,
},
["Brial Necrótico"] = {
413754,
},
["Manoplas do Implacável"] = {
413755,
},
["Botas do Deslocamento"] = {
413756,
},
["Jogo da Morte"] = {
413757,
},
["Cinto do Mentor"] = {
413758,
},
["Braço Substituto do Servo"] = {
413759,
},
["Solas Perdidas do Lucien"] = {
413761,
},
["[DNT] Controller Aura"] = {
413762,
},
["Passivo Defensivo Geral - Placa"] = {
413766,
463152,
1223210,
1226381,
},
["Encontro com Crona"] = {
413770,
},
["Criar Portal: Templo da Ordem"] = {
413773,
},
["Criar Portal: Repouso de Galakrond"] = {
413774,
},
["Criar Portal: Império Negro"] = {
413775,
},
["Mortalha de Magia Proibida"] = {
413788,
},
["[DNT] Kill Credit: Talthis and Valunei Through Portal"] = {
413789,
},
["[DNT] Charged Aura"] = {
413790,
},
["[DNT] Pylon Explosion Ping"] = {
413791,
},
["[DNT] Kill Credit: Thomas Turn-In Ready"] = {
413794,
},
["[DNT] RTC - MRC"] = {
413795,
},
["[DNT] Kill Credit: Hadwin and Nolaki Through Portal"] = {
413796,
},
["[DNT] Kill Credit: Travard Through Portal"] = {
413799,
},
["[DNT] Terrified Shade Conversation 01"] = {
413801,
},
["[DNT] Terrified Shade Conversation 02"] = {
413802,
},
["Bolha Curativa"] = {
413804,
},
["Forma de Tubarão Hediondo"] = {
413805,
},
["Bocada Atroz"] = {
413806,
413807,
},
["[DNT] Whisper to Player"] = {
413812,
},
["[DNT] Terrified Shade Conversation 03"] = {
413820,
},
["[DNT] Mad Shade Conversation 01"] = {
413821,
},
["[DNT] Berserk Energy"] = {
413822,
},
["[DNT] Antlered Skull"] = {
413823,
},
["Grão Pestilento"] = {
413824,
},
["Pterrordax Escarlate"] = {
413825,
},
["(DNT) Channel: Void Ray"] = {
413826,
},
["Grifo do Porto"] = {
413827,
},
["Coletar Grãos"] = {
413828,
},
["Colisão Coleante"] = {
413829,
417532,
},
["Viajando"] = {
413832,
418261,
418264,
424382,
},
["Conversão de Chamas"] = {
413840,
417840,
420056,
427135,
},
["Carrying Papers [DNT]"] = {
413842,
},
["Cancel Conversations [DNT]"] = {
413844,
1249955,
1282925,
1282927,
1282929,
1282938,
},
["Fire Conversation 01 [DNT]"] = {
413845,
},
["[DNT] Zul - Area Trigger"] = {
413846,
},
["Time Signature - Start Coffee Conversation [DNT]"] = {
413847,
},
["[DNT] Oil Puddle Visual"] = {
413849,
},
["Local Ameaçado"] = {
413855,
415441,
415471,
415487,
415538,
},
["Time Signature - Start Five-Eon Energy Conversation [DNT]"] = {
413856,
},
["Time Signature - Start Eonized Latte Conversation [DNT]"] = {
413857,
},
["[DNT] Start Escape"] = {
413858,
},
["Anorcstatus"] = {
413859,
},
["Esfregar Poça de Óleo"] = {
413862,
},
["Time Displaced Titanic Device 001 [DNT]"] = {
413863,
},
["Time Displaced Titanic Device 002 [DNT]"] = {
413864,
},
["Time Displaced Titanic Device 003 [DNT]"] = {
413865,
},
["[DNT] Oil Puddle - Control Aura"] = {
413866,
},
["[DNT] Summon Oil Creature"] = {
413867,
},
["[DNT] Oman Teleport Wrapper"] = {
413868,
},
["Revelar Pergaminho Antigo"] = {
413869,
413906,
},
["(DNT) Eyes of N'zoth"] = {
413870,
},
["Regeneração de IA/Crít"] = {
413873,
420130,
420181,
430779,
458019,
472912,
1232713,
},
["Chuva Tóxica"] = {
413875,
413885,
413887,
413888,
413947,
1300709,
1300710,
1300711,
1300712,
1300713,
1307316,
1307317,
1307318,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
