local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "ptBR" then return end

local spells = {
["[DNT] RTC Bastion"] = {
353277,
},
["Terminal de Teleportes"] = {
353278,
},
["Dispersão de Ânima"] = {
353281,
},
["Bênção dos Necrolordes"] = {
353287,
},
["Estouro Purificante"] = {
353312,
1253638,
},
["Tece-paz"] = {
353313,
353319,
},
["[DNT] Summon: Mawsworn"] = {
353318,
},
["Olhar Aguçado"] = {
353321,
353322,
353323,
353376,
353377,
353399,
353482,
353483,
353484,
353485,
353486,
353488,
353497,
353522,
353524,
353533,
353537,
353538,
355075,
355083,
355084,
355086,
355088,
355091,
355092,
355093,
},
["Pisão de Lesma"] = {
353324,
353326,
},
["Ruína d'Alma"] = {
353328,
},
["Truque da Lunamora: Lesma"] = {
353333,
},
["Descrição"] = {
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
},
["[DNT] Chaineling"] = {
353336,
353342,
353370,
},
["Trap rp [KRB]"] = {
353351,
},
["Portões Reforçados"] = {
353355,
},
["Sonho Arcano"] = {
353360,
},
["Kill Credit: Use Wand [DNT]"] = {
353363,
},
["Reinforcements [DNT]"] = {
353369,
},
["Tranquilizar"] = {
353371,
353479,
353541,
355862,
1234267,
},
["Missão Cumprida: Atormentador"] = {
353372,
},
["Astuta"] = {
353373,
353374,
353450,
},
["Extrapolação de Ânima"] = {
353378,
},
["Poder Efusivo"] = {
353379,
353382,
353383,
353384,
},
["Kill Credit: Treasure"] = {
353380,
360789,
365820,
},
["Remover Manopla"] = {
353387,
},
["Anomalia da Sina"] = {
353388,
353512,
},
["Remover Range-ossos"] = {
353389,
},
["Eye of the Jailer Summons (DNT)"] = {
353391,
353392,
353393,
},
["Impacto do Olho do Carcereiro"] = {
353394,
353395,
},
["Canalização do Olho do Carcereiro"] = {
353401,
},
["Summon Interactable Aquilon"] = {
353405,
353407,
},
["Summon: Guard [DNT]"] = {
353408,
},
["Maintain: Guard [DNT]"] = {
353409,
},
["Tática de Interrogatório"] = {
353411,
355145,
},
["Boss Summon"] = {
353412,
},
["Destroços Assolados"] = {
353413,
},
["Medida de Segurança"] = {
353424,
},
["Fardo do Destino"] = {
353431,
353432,
353433,
353434,
353516,
353927,
353928,
354889,
356733,
356734,
},
["Fardo Sobrepujante"] = {
353435,
353436,
},
["Dragonete Mecânico Perene"] = {
353442,
},
["Profanação Ardente"] = {
353443,
353444,
},
["Frenesi da Abominação"] = {
353447,
353546,
364754,
},
["Serpe Aetérea Dorso-de-cobre"] = {
353451,
},
["Cancel Auras By Label (DNT)"] = {
353454,
353494,
354525,
354563,
354567,
357468,
},
["Transformar Agrilhoador Górjuro Potencializado"] = {
353455,
},
["Vermeloque Rubi"] = {
353456,
},
["Vermeloque Turquesa"] = {
353457,
},
["Vermeloque Topázio"] = {
353458,
},
["[DNT] Uther Corrupted"] = {
353459,
},
["Gurgu"] = {
353460,
},
["Cancel Convo (DNT)"] = {
353461,
354509,
354523,
371262,
397506,
410370,
438648,
438649,
438650,
438652,
},
["Cancelar Transformação de Guardalma Górjuro Potencializado"] = {
353462,
},
["Template Trinket Proc Trigger"] = {
353463,
},
["Elo do Teleportador de Fluxo Anímico"] = {
353465,
},
["Júbilo Sádico"] = {
353466,
357588,
358095,
359168,
},
["Armadilha de Ácido"] = {
353467,
1265551,
},
["Armadilha de Livro Ácido!"] = {
353469,
353470,
},
["Template [DNT]"] = {
353473,
390484,
},
["[DNT] Ping Dests"] = {
353476,
},
["Blocker Aura: No Hint Conversation [DNT]"] = {
353478,
},
["In Darkness [DNT]"] = {
353487,
369760,
369761,
369764,
369766,
},
["Tomo Necromântico Proibido"] = {
353492,
356351,
},
["<DNT> Kel'Thuzad Mage Cheat Death"] = {
353495,
},
["Cancelar Caçando com Huln"] = {
353500,
},
["Cosmetic Maw Missile"] = {
353505,
},
["Summon: Cradle [DNT]"] = {
353520,
},
["Missão de Resgate de Thiernax"] = {
353521,
},
["Entregando Espíritos de Druida"] = {
353523,
},
["Gizmo"] = {
353525,
386356,
},
["Raridade"] = {
353528,
},
["Tragam-me um Golem de Ferro"] = {
353534,
356422,
356426,
356430,
},
["Fail Conversation Trigger"] = {
353536,
353539,
353563,
353564,
353565,
},
["Resgatar Espírito"] = {
353543,
},
["Portal para Korthia"] = {
353544,
},
["Eclodido"] = {
353550,
},
["Evocar Tirano da Revolta"] = {
353551,
353552,
353626,
},
["Imbuir Revolta"] = {
353554,
353562,
},
["Desvantagem"] = {
353567,
},
["Zumbidor Invasivo"] = {
353569,
},
["Aguilhoador Amarantino"] = {
353570,
},
["NAME"] = {
353571,
},
["Summon: Alpaca [DNT]"] = {
353572,
},
["Guardião dos Perdidos"] = {
353575,
},
["Summon: Cat [DNT]"] = {
353579,
},
["Summon: Corgi [DNT]"] = {
353580,
},
["Summon: Frog [DNT]"] = {
353581,
},
["Portal do Pânico"] = {
353582,
355819,
},
["Ride Cradle [DNT]"] = {
353585,
},
["Waiting for Cradle [DNT]"] = {
353586,
},
["Hook Swipe (Ride Vehicle)"] = {
353593,
},
["Enviar para Thiernax"] = {
353597,
},
["Ping Druid Spirits (Despawn) [DNT]"] = {
353598,
},
["Cancel Ethereal Cloak (DNT)"] = {
353599,
},
["Sonda do Adivinho"] = {
353603,
353604,
353605,
},
["Cegar o Olho"] = {
353606,
},
["Cleanup Spawns [DNT]"] = {
353612,
},
["Q03 - Quest Complete [DNT]"] = {
353613,
},
["Guard Stand 2/Ready 2HL"] = {
353615,
},
["Surging Orb 1"] = {
353616,
},
["Destruir Orbe"] = {
353619,
},
["Peste de Insetos"] = {
353621,
353633,
},
["Surging Orb 2"] = {
353623,
},
["Surging Orb 3"] = {
353624,
},
["Ping Druid Spirits (Kill Credit) [DNT]"] = {
353625,
},
["Queue Jump"] = {
353634,
},
["Portal Test (DNT)"] = {
353637,
},
["Manopla de Agarre"] = {
353638,
},
["Garrote-de-ferro"] = {
353639,
},
["Mawsworn Missile (DNT)"] = {
353641,
},
["Campo Envigorante"] = {
353642,
354175,
},
["Olho Dourado"] = {
353644,
},
["Bocanha"] = {
353645,
},
["Repulsão da Estrela em Colapso"] = {
353647,
},
["Olho do Onividente"] = {
353648,
},
["Olho do Extermínio"] = {
353649,
},
["Restaurando"] = {
353650,
360473,
375361,
399324,
401350,
401354,
409326,
409331,
409346,
409348,
},
["Cavaleiro Sombrio Dourado"] = {
353656,
},
["Lacaio Górjuro"] = {
353658,
},
["Mord'al Estrela Vespertina"] = {
353659,
},
["Torre"] = {
353661,
1213783,
},
["Espécime Korthiano"] = {
353663,
},
["Gromito Casaca-de-limo"] = {
353664,
},
["Aunian Doméstica"] = {
353665,
},
["Dente-que-range"] = {
353666,
},
["Seta Incitante"] = {
353667,
353669,
},
["[DNT] Guardian Stance"] = {
353670,
},
["Maw Beam [TBD / DNT]"] = {
353677,
353718,
},
["Reforjando"] = {
353683,
354232,
474698,
},
["Playtesting"] = {
353684,
354763,
354771,
365113,
367370,
367371,
381494,
381495,
381502,
381503,
381504,
},
["Acrescência Instável"] = {
353685,
353693,
353696,
354966,
},
["Mudança de Clima do Corretor Potencializado"] = {
353689,
356452,
},
["Estudo"] = {
353692,
392063,
392118,
},
["Worthy Check [DNT]"] = {
353698,
},
["Throw Ingredient (DNT)"] = {
353700,
1221262,
1253292,
},
["Poder Substituído/Máx"] = {
353702,
353776,
},
["[DNT] Visual Only"] = {
353704,
357432,
},
["Valentão"] = {
353706,
383765,
},
["[DNT] Leap"] = {
353707,
413611,
413644,
447281,
455267,
},
["Hunting Mawsworn: Spawn Attackers [DNT]"] = {
353712,
},
["Partículas de Lava"] = {
353713,
},
["Caçado pela Droman Aliothe"] = {
353717,
},
["Extração Sanguínea"] = {
353721,
353727,
353728,
353734,
353735,
353738,
353739,
353742,
},
["Blocker Aura: No Droman Aura [DNT]"] = {
353722,
},
["Açoite da Ruína"] = {
353724,
},
["Evocar Conduíte da Ruína"] = {
353730,
353751,
},
["Reforçado: Conduítes da Ruína"] = {
353736,
353757,
363207,
},
["Rastreamento de Ânima Guardada"] = {
353737,
},
["Gritos de Angústia"] = {
353741,
353752,
353754,
1243811,
1243813,
1243819,
1255898,
},
["Oribos Assault (DNT)"] = {
353750,
},
["Carrying Ilskahorn (DNT)"] = {
353755,
},
["Cutilada Sorvedora"] = {
353763,
},
["Kael'thas & Vashj Banter 001"] = {
353766,
353789,
},
["Kael'thas & Vashj Banter 002"] = {
353767,
},
["Kael'thas & Vashj Banter 003"] = {
353768,
353804,
},
["Kael'thas & Vashj Banter 004"] = {
353771,
},
["[DNT] Conduit Cleanup"] = {
353774,
},
["[DNT] Kill Credit: Place Soul Shard"] = {
353775,
},
["Energizando Efígie"] = {
353784,
353785,
},
["Cancel Carrying Ilskahorn (DNT)"] = {
353790,
},
["Guard Stand 3/Ready 2HL"] = {
353792,
},
["Peças de Centurião"] = {
353794,
},
["Interact (Summon Krrprripripkraak) [DNT]"] = {
353795,
},
["Passeio de Xufa"] = {
353796,
},
["Guard At Attention/Ready 2HL"] = {
353797,
},
["Done: Ping Krrprripripkraak [DNT]"] = {
353798,
},
["Teleport to Crucible of the Damned [DNT]"] = {
353801,
},
["[DNT] Staff Visual"] = {
353805,
1288883,
},
["Summon Choofa [DNT]"] = {
353806,
},
["Summon Awool [DNT]"] = {
353809,
},
["Summon Slanknen [DNT]"] = {
353810,
},
["Summon Rury  [DNT]"] = {
353811,
},
["Sleeping [DNT]"] = {
353814,
},
["Falcodrago Preto"] = {
353815,
},
["Anda Logo!"] = {
353817,
},
["Cancel Disguise Aura"] = {
353818,
},
["Sentença Final"] = {
353822,
353823,
364748,
},
["Carregando Bebida"] = {
353826,
},
["[DNT] Lockout Aura"] = {
353827,
356327,
368816,
369882,
430954,
},
["Mensagem de Helya"] = {
353828,
},
["Deliver Helya's Message Button [DNT]"] = {
353829,
},
["Credit - Helya's Message Delivered [DNT]"] = {
353830,
},
["Cancel Helya Message Button (DNT)"] = {
353831,
},
["Seta de Hiperluz"] = {
353836,
354297,
356303,
357196,
361027,
366182,
366706,
},
["[DNT] Eligible Aura"] = {
353837,
},
["[DNT] Cancel Entered Room"] = {
353839,
},
["Banho de Sal Grosso de Difinim"] = {
353841,
353848,
353849,
353990,
},
["Slanknen: Jump Charge [DNT]"] = {
353842,
},
["Slanknen: Bubble [DNT]"] = {
353844,
},
["Perímetro do Confronto"] = {
353847,
},
["Slanknen: Area Trigger [DNT]"] = {
353851,
},
["Fiapos de Lembrança"] = {
353852,
},
["Reforçado: Reflexivo"] = {
353853,
353861,
353869,
363225,
363709,
},
["Um Cajadinho de Inverno"] = {
353855,
},
["Silvestrito de Ardena"] = {
353856,
},
["Silvestrito de Outono"] = {
353857,
},
["Silvestrito de Inverno"] = {
353858,
},
["Silvestrito de Verão"] = {
353859,
},
["Silvestrito de Primavera"] = {
353860,
},
["Challenge Finished (DNT)"] = {
353862,
},
["Announce Challenger (DNT)"] = {
353864,
},
["Cosmetic Broker Teleport [DNT]"] = {
353865,
},
["Tumulasa Obsidiano"] = {
353866,
},
["Tumulasa de Pecádia"] = {
353872,
},
["Tumulasa Pálido"] = {
353873,
},
["Blocker: No Kill Credit [DNT]"] = {
353874,
},
["Áquilon Elísio"] = {
353875,
},
["Kill Credit: Help Ally [DNT]"] = {
353876,
},
["Áquilon Perjuro"] = {
353877,
},
["Kill Credit: Hinder Enemy [DNT]"] = {
353879,
},
["Áquilon do Ascendente"] = {
353880,
},
["Transferência Descontrolada"] = {
353882,
364755,
},
["Moscadáver Maldraxxi"] = {
353883,
},
["Moscadáver Régio"] = {
353884,
},
["Enxameador do Campo de Batalha"] = {
353885,
},
["Nal'ragas Chase 01"] = {
353888,
353889,
},
["Nal'ragas Chase 02"] = {
353890,
353891,
},
["Nal'ragas Chase 03"] = {
353892,
353895,
},
["Awool: Area Trigger [DNT]"] = {
353894,
},
["Ventos Rejuvenescedores de Awool"] = {
353896,
353900,
353953,
},
["Awool: Fly [DNT]"] = {
353897,
},
["Awool: Jump Charge [DNT]"] = {
353898,
},
["Indumentária: Induto do Espírito Puro"] = {
353899,
},
["Indumentária: Induto do Bosque do Crepúsculo"] = {
353901,
},
["Indumentária: Induto da Promessa da Queda"] = {
353902,
},
["Indumentária: Induto do Crepúsculo Lazúli"] = {
353903,
},
["Troféu do Armagedom"] = {
353904,
},
["Rury: Area Trigger [DNT]"] = {
353905,
},
["Rury: Slash [DNT]"] = {
353906,
},
["Indumentária: Vestimenta do Assistente de Marileth"] = {
353907,
},
["Rury: Jump Charge [DNT]"] = {
353908,
},
["Indumentária: Vestimenta de Necromanto do Iniciado"] = {
353909,
},
["Indumentária: Vestimenta do Necromante da Linha de Frente"] = {
353910,
},
["Descontrole Sonolento de Rury"] = {
353911,
353919,
},
["Indumentária: Vestimenta do Necromante Ladino"] = {
353912,
},
["Indumentária: Vestuário da Corte do Ceifador"] = {
353914,
},
["Indumentária: Vestimenta do Inquisidor da Corte"] = {
353915,
},
["Indumentária: Vestuário do Venthyr Pecaminoso"] = {
353916,
},
["Indumentária: Vestimenta do Inquisidor Pecaminoso"] = {
353917,
},
["Indumentária: Vestuário de Campo de Batalha de Renathal"] = {
353918,
},
["Indumentária: Vestimenta do Inquisidor de Campo de Renathal"] = {
353920,
},
["Indumentária: Vestuário da Corte Radiante"] = {
353921,
},
["Indumentária: Vestimenta do Inquisidor Redimido"] = {
353922,
},
["Indumentária: Paramentos do Aspirante Almejante"] = {
353923,
},
["Indumentária: Paramentos do Aspirante Dedicado"] = {
353924,
},
["Indumentária: Paramentos do Mensageiro de Campo de Batalha"] = {
353925,
},
["Indumentária: Paramentos do Aspirante Perjuro"] = {
353926,
},
["Ruína da Banshee"] = {
353929,
353930,
354374,
357882,
},
["Distorcer Destino"] = {
353931,
354265,
354281,
},
["Play RTC: Defeat of EOTJ (DNT)"] = {
353932,
},
["Listening to Wrap Up (DNT)"] = {
353933,
},
["Good News Wrap Up (DNT)"] = {
353934,
},
["Chá do Foco Trovejante"] = {
353936,
407058,
},
["Criar Coisas Essenciais"] = {
353944,
442459,
},
["Reforçado: Comandando"] = {
353945,
353946,
353947,
353949,
363203,
363205,
},
["Comandado"] = {
353948,
363204,
},
["Grito de Banshee"] = {
353951,
353952,
353955,
353956,
353957,
353958,
357720,
},
["Flag Quests"] = {
353954,
354020,
354155,
354156,
354157,
356441,
358753,
359901,
360421,
360630,
365370,
365377,
365378,
369255,
369256,
369259,
},
["Need Special Buff [DNT]"] = {
353959,
},
["Conceder Renome"] = {
353960,
},
["[DNT] Spawn Portal"] = {
353961,
},
["Conceder Conduítes"] = {
353962,
},
["Entrando"] = {
353963,
354793,
370557,
1276102,
},
["Almas da Gélido Lamento"] = {
353964,
},
["Furacórdio da Banshee"] = {
353965,
353966,
353967,
353968,
353969,
},
["Estocada dos Valorosos"] = {
353971,
},
["Flechas da Ruína"] = {
353972,
354011,
},
["veronica test"] = {
353980,
},
["Mawsworn Hold Crate Visual (DNT)"] = {
353989,
},
["Morte da Abominação Guardiã"] = {
353995,
},
["Atado e Contido"] = {
353997,
},
["Contrato: Avanço da Morte"] = {
353999,
354000,
},
["Troops March (DNT)"] = {
354007,
},
["Espólios de Nathria"] = {
354013,
},
["Ampola Minúscula de Visgo"] = {
354019,
},
["Xufa Tá Doidão!"] = {
354022,
354035,
},
["Choofa: Throw Acorn [DNT]"] = {
354028,
},
["Choofa: Ping Bunny [DNT]"] = {
354029,
},
["[DNT] Ping Harpoon"] = {
354031,
355094,
},
["Ermos Gélidos"] = {
354033,
},
["Pegar Arpão"] = {
354044,
},
["Sigil Collected Credit [DNT]"] = {
354046,
},
["Arpão dos Valorosos"] = {
354047,
354048,
354119,
},
["Ira Libertada"] = {
354049,
354223,
356004,
390781,
390782,
},
["Cântico Revitalizante de Krrprripripkraak"] = {
354056,
354057,
},
["Comida?"] = {
354059,
},
["Ping Critter"] = {
354062,
354063,
354111,
358786,
358787,
},
["50% Intermission Trigger"] = {
354064,
},
["Atraso de Energizando Elo"] = {
354065,
},
["Intermission Trigger"] = {
354066,
},
["Fúria da Banshee"] = {
354068,
357526,
357527,
357692,
},
["Aplicações de Bicho"] = {
354069,
},
["[DNT] Kill Credit: Critter Fed"] = {
354071,
},
["Bloqueio do Protocolo de Expurgação"] = {
354072,
},
["Evocar Catador"] = {
354073,
},
["Iniciar Aplicações de Bicho"] = {
354074,
354075,
354092,
},
["Nevoeiro de guerra"] = {
354076,
},
["[DNT] Cancel Everything"] = {
354078,
354079,
354089,
362007,
368590,
368881,
369102,
375101,
398954,
399792,
406547,
407657,
416099,
417266,
417283,
419424,
419425,
425829,
425980,
426007,
426812,
430301,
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
["[DNT] Jump Charge"] = {
354084,
1249612,
1295192,
1295204,
1295550,
1295551,
},
["Trabalhando com Bicho"] = {
354090,
},
["Kah-Rev Comments (DNT)"] = {
354095,
},
["Oferecer ao Bicho"] = {
354096,
354121,
},
["Pontos de Expressão do Chefe Passados 0 @ Lista de Ameaça"] = {
354100,
},
["Motivado por Comida"] = {
354101,
},
["Assombração Implacável"] = {
354103,
354107,
354151,
354159,
355388,
355389,
355390,
355391,
358929,
358938,
358940,
358941,
},
["Adicionar Aplicações de Bicho"] = {
354104,
354106,
},
["Bicho Muito Feliz"] = {
354105,
},
["Catador Morto"] = {
354108,
},
["Indulgência Pecaminosa"] = {
354109,
364816,
},
["Ilskahorn Visuals (DNT)"] = {
354113,
},
["Afinidade Irmanada"] = {
354115,
355435,
355779,
357564,
364815,
},
["Tristeza Insuportável"] = {
354116,
354117,
354127,
},
["Espíritos Celestiais"] = {
354118,
364819,
},
["Procurando Atenção"] = {
354120,
},
["Essência Sugada"] = {
354122,
},
["Enxame Descontrolado"] = {
354123,
360374,
360376,
360377,
364818,
391951,
},
["[DNT] Generic Ride"] = {
354126,
},
["Surto Pecaminoso"] = {
354131,
364933,
383241,
383242,
},
["Evocar Legião de Pedra"] = {
354132,
},
["Usar Chifre Ilska"] = {
354133,
},
["AI Cast Horn (DNT)"] = {
354134,
},
["Planar Dracônico"] = {
354136,
354144,
},
["Arrasar"] = {
354145,
354146,
354147,
400254,
},
["Imunidade do Arauto"] = {
354148,
},
["Óbito do Arauto"] = {
354149,
},
["Detecção de Aparição Almamorta"] = {
354150,
},
["Maintain: Wasps [DNT]"] = {
354152,
},
["Summon Wasp 1 [DNT]"] = {
354153,
},
["Summon Wasp 2 [DNT]"] = {
354158,
},
["Illusion Effect [DNT]"] = {
354160,
},
["35% Intermission Trigger"] = {
354169,
},
["Ninho de Agulheiro Bravo"] = {
354171,
},
["Agulheiros Bravos"] = {
354174,
},
["Derrota Debilitante"] = {
354176,
},
["Carcaça Necrótica"] = {
354177,
},
["Evocar: Aldermeigh"] = {
354182,
354183,
},
["Destroy Ilksahorn (DNT)"] = {
354184,
},
["Eco Harmônico"] = {
354186,
354189,
364853,
384683,
384685,
},
["Pedrisco de Pecado"] = {
354188,
},
["Ping Aldermeigh"] = {
354193,
},
["Cancelar Evocação: Aldermeigh"] = {
354194,
},
["Um Pequeno Par de Asas"] = {
354214,
},
["Cobertura de Feitiço de Portal"] = {
354220,
},
["[DNT] Kill Credit: Plagued Grain Outer"] = {
354224,
},
["Algemas de Alma"] = {
354231,
358865,
},
["Ritual do Massacre"] = {
354240,
354246,
354247,
354248,
354249,
354251,
354254,
},
["Hino da Dúvida"] = {
354242,
354244,
},
["Seta Abençoada"] = {
354250,
372847,
},
["Sifão de Lealdade"] = {
354256,
354260,
},
["Escudo da Dissidência"] = {
354261,
},
["Corte com Arma de Haste"] = {
354270,
354275,
},
["[DNT] Cancel Counter"] = {
354271,
},
["Evocar: Abala-fé"] = {
354274,
354286,
363210,
363211,
},
["Bênção da Alma Vingativa"] = {
354276,
},
["Medicar"] = {
354278,
},
["Sifonando Ânima"] = {
354279,
},
["Libertar Fantasma"] = {
354282,
354290,
},
["[DNT] Omni Channel Cosmetic"] = {
354287,
},
["Miasma Sinistro"] = {
354288,
354289,
359659,
359660,
},
["Hammering Time (DNT)"] = {
354292,
},
["Gnose da Morte"] = {
354294,
364855,
},
["Power Hologram (DNT)"] = {
354296,
354300,
},
["talk to Cudgelface Credit [DNT]"] = {
354298,
},
["Dominance Keep Credit [DNT]"] = {
354299,
},
["Conjurar Gêmeo"] = {
354303,
354304,
354305,
},
["Dança com o Perigo"] = {
354307,
354323,
},
["[DNT] Spawn"] = {
354308,
421593,
468477,
1217720,
1258289,
1321835,
1321836,
},
["[DNT] Holy Cosmetic"] = {
354309,
},
["[DNT] Ping Summons"] = {
354310,
386948,
386953,
407540,
414734,
},
["Dança das Chamas"] = {
354311,
354312,
354313,
354314,
354315,
354316,
354317,
354318,
},
["Abala-fé"] = {
354325,
363209,
},
["Barge Cosmetic"] = {
354326,
},
["Dominance Keep Credit, Approach 3 RP [DNT]"] = {
354331,
},
["Bênção da Alma Malcomportada"] = {
354332,
},
["Deleite Pecaminoso"] = {
354333,
364854,
},
["Enganchado!"] = {
354334,
},
["Ninhada de Rato-da-gorja"] = {
354336,
354340,
},
["talk to agitated stoneborn first time Credit [DNT]"] = {
354337,
},
["Ping Revendreth guardians [DNT]"] = {
354338,
},
["Bênção da Alma Restauradora"] = {
354342,
},
["Corcel Lúgubre do Sacrário"] = {
354351,
},
["Corcel Lúgubre Vinculado à Alma"] = {
354352,
},
["Corcel Decaído"] = {
354353,
},
["Mão de Nilganihmaht"] = {
354354,
},
["Mão de Salaranga"] = {
354355,
},
["Couraça-de-cristal-de-âmbar"] = {
354356,
},
["Couraça-de-cristal-carmesim"] = {
354357,
},
["Talhasa Agressivo"] = {
354359,
},
["Talhasa Granada"] = {
354360,
},
["Talhasa Luz do Poente"] = {
354361,
},
["Corça de Ardena Errante"] = {
354362,
},
["Augúrio Temível"] = {
354363,
354364,
354365,
354367,
354368,
354369,
354370,
354371,
354372,
357677,
357678,
359326,
},
["Summon Rift (DNT)"] = {
354375,
355219,
},
["Chutes Raivosos"] = {
354376,
354407,
},
["Multiboss Summon (DNT)"] = {
354377,
},
["Detector de Ânima"] = {
354378,
},
["Rift Grow (DNT)"] = {
354379,
354380,
},
["Summon Devourer Boss  (DNT)"] = {
354381,
},
["Evocar Gato Espião"] = {
354382,
},
["Runa Vantus: Sacrário da Dominação"] = {
354383,
354394,
},
["Runa Vantus: O Tarratrom"] = {
354384,
354399,
},
["Runa Vantus: O Olho do Carcereiro"] = {
354385,
354398,
},
["Runa Vantus: As Nove"] = {
354386,
354397,
},
["Runa Vantus: Resquícios de Ner'zhul"] = {
354387,
354396,
},
["Runa Vantus: Rasgalmas Dormazain"] = {
354388,
354395,
},
["Runa Vantus: Artífice da Dor Raznal"] = {
354389,
354404,
},
["Runa Vantus: Guardião dos Primogênitos"] = {
354390,
354403,
},
["Runa Vantus: Escreve-sinas Roh-Kalo"] = {
354391,
354402,
},
["Runa Vantus: Kel'Thuzad"] = {
354392,
354401,
},
["Runa Vantus: Sylvana Correventos"] = {
354393,
354400,
},
["Lembrança Korthiana"] = {
354408,
354449,
},
["Guia de Fiona"] = {
354409,
},
["Asas Efêmeras"] = {
354411,
354413,
},
["Seguidor: Esporo de Marasmius"] = {
354416,
},
["[DNT] Collected"] = {
354419,
},
["Seguidora: Ella"] = {
354421,
},
["Seguidor: ELGU - 007"] = {
354422,
},
["Seguidor: ElGu007"] = {
354424,
},
["Seguidora: Ryuja Murrascal"] = {
354426,
},
["[DNT] Ping Uther"] = {
354427,
354853,
354854,
},
["Armadilhas e Travessuras"] = {
354428,
354491,
},
["Seguidor: Kinessa, o Esponja"] = {
354429,
},
["Seguidor: Firmão"] = {
354430,
},
["Seguidor: Lassik Quebra-espinhas"] = {
354431,
},
["Carregado de Fantom"] = {
354433,
358729,
},
["Senão!"] = {
354434,
354442,
354443,
354445,
354446,
354448,
},
["Filactério Cinzento"] = {
354435,
},
["Points Tracking"] = {
354436,
},
["[DNT] Ghost Spawn"] = {
354438,
},
["[DNT] Kill Credit: Scared Citizen Saved"] = {
354456,
},
["Ajudando Lunamora"] = {
354458,
},
["cancel Assisting Moonberry [DNT]"] = {
354459,
},
["Força dos Górjuros"] = {
354460,
354542,
354565,
},
["Alma Desimpedida"] = {
354461,
354487,
354564,
},
["Caminho dos Corajosos"] = {
354462,
},
["Caminho dos Pestilentos"] = {
354463,
},
["Caminho da Floresta Enevoada"] = {
354464,
},
["Caminho da Alma Pecaminosa"] = {
354465,
},
["Caminho dos Ascendentes"] = {
354466,
},
["Caminho dos Invictos"] = {
354467,
},
["Caminho do Loa Maquinante"] = {
354468,
},
["Caminho do Protetor de Pedra"] = {
354469,
},
["Ofensiva Tóxica"] = {
354473,
364928,
},
["Resgate do Dragão"] = {
354474,
},
["Despawn Summons: Maw Assault [DNT]"] = {
354477,
},
["Tamanho Impressionante"] = {
354478,
354550,
354905,
},
["Portal para o Desconhecido"] = {
354480,
354551,
354906,
354969,
354971,
404014,
404043,
404249,
404251,
},
["Criança Interior"] = {
354481,
354546,
354902,
354909,
354910,
354911,
354912,
354913,
354914,
354915,
354916,
354917,
354919,
354920,
354922,
354924,
354940,
354941,
354942,
354943,
354944,
354945,
354946,
354947,
354948,
354949,
354950,
354951,
354952,
354953,
354954,
354955,
354956,
354957,
354958,
354959,
354960,
354961,
354962,
355522,
404224,
404226,
473138,
1273334,
1273335,
},
["Evento Formal"] = {
354482,
354552,
354903,
355338,
355339,
355520,
355521,
358600,
},
["Assassino Espectral"] = {
354483,
354543,
354566,
355328,
},
["[DND] Gossip Trigger"] = {
354485,
354502,
354504,
},
["Revés Torturante"] = {
354490,
},
["Emergency Hook Display (DNT)"] = {
354499,
},
["Alma Explosiva"] = {
354511,
},
["Negação de Área de Ativar Núcleo de Energia"] = {
354520,
},
["Entrar nas Sombras"] = {
354530,
},
["[DNT] Protection"] = {
354536,
},
["Adepto Corujante"] = {
354541,
357745,
},
["Runa de Dominância"] = {
354544,
365147,
365150,
365151,
},
["Bruma Entorpecente"] = {
354545,
354556,
},
["Força de Dominância"] = {
354553,
},
["Estoque de Ânima"] = {
354558,
354559,
354562,
354908,
354965,
},
["Evocar: Vanguarda"] = {
354560,
354561,
},
["Poção Potente"] = {
354569,
},
["Poções Potentes"] = {
354570,
},
["Saída Precoce"] = {
354578,
354581,
354582,
},
["Memórias de Tempos Brilhantes"] = {
354583,
},
["Cancelar: Evocação de Vanguarda"] = {
354585,
},
["Cerimônia do Ódio"] = {
354586,
354594,
354597,
354615,
354617,
354619,
},
["Receive Relic Fragment (DNT)"] = {
354593,
},
["[DNT] Ride Vehicle Bunny"] = {
354598,
},
["Gosma"] = {
354600,
419957,
420000,
420005,
420006,
420007,
1256181,
1256182,
1256183,
1256184,
1256185,
1260358,
1287569,
1287581,
},
["Prisão d'Alma Largada"] = {
354601,
354651,
354652,
354803,
354813,
354814,
354817,
354818,
354819,
354820,
},
["[DNT] Uther Death Vehicle"] = {
354602,
},
["Consultar os Ossos"] = {
354603,
},
["[DNT] Uther Death"] = {
354605,
354609,
358886,
},
["Cancel Constume Auras"] = {
354612,
},
["Cancelar Caçando com Khaliaq"] = {
354613,
},
["Emboscada do Gosmo"] = {
354614,
},
["[DNT] Ping Arthas"] = {
354630,
357845,
},
["Colisão do Navio Cargueiro"] = {
354633,
},
["[DNT] Fight Arthas Aura"] = {
354641,
},
["Gás de Gorm"] = {
354643,
354646,
},
["Elementos Esilhaçados"] = {
354647,
354648,
},
["Evocação e Colisão do Navio Cargueiro"] = {
354650,
},
["Essência Pestilenta"] = {
354653,
},
["Proteção do Bosque"] = {
354654,
354704,
354789,
},
["Efeitos de Rastro do Barco do Corretor"] = {
354655,
},
["Dissolução de Saída do Barco do Corretor"] = {
354657,
},
["Detonação Empesteada"] = {
354659,
},
["Runecarver - Memory Version Cosmetic (DNT)"] = {
354660,
},
["Miragem Distrativa"] = {
354661,
354665,
354669,
354670,
354673,
354689,
},
["Sentinel Conversation [DNT]"] = {
354662,
},
["Construct Conversation [DNT]"] = {
354664,
},
["Crusher Conversation [DNT]"] = {
354671,
},
["Giant Conversation [DNT]"] = {
354672,
},
["Miragem Distrativa: Teleporte"] = {
354674,
},
["Lúpulo Potencializado"] = {
354675,
354698,
},
["Seta Potencializada"] = {
354677,
354690,
357263,
},
["Estouro Florescente"] = {
354681,
354885,
473919,
1282160,
1282161,
1282162,
1282163,
1282164,
1282165,
1282166,
1282198,
1282199,
},
["Hide Rune (DNT)"] = {
354685,
},
["[DNT] Kill Credit: Meet Adrestes"] = {
354687,
},
["[DNT] Play RTC: TOD - Temple of Devotion"] = {
354688,
},
["Devourer Rift (DNT)"] = {
354691,
},
["Flauta de Osso Pálido"] = {
354692,
354800,
},
["Area Trigger: Draven Flight [DNT]"] = {
354699,
354700,
},
["Toss Relic (DNT)"] = {
354702,
},
["Obediência"] = {
354703,
364927,
},
["Escudo de Essência"] = {
354705,
},
["Coragem Potencializada"] = {
354707,
354722,
},
["Regeneração Potencializada"] = {
354708,
354725,
},
["Fantom Potencializado"] = {
354709,
354727,
},
["Rare Boss Check (DNT)"] = {
354710,
},
["Caminho do Herói"] = {
354714,
354715,
354716,
354717,
354718,
354719,
354720,
354721,
367414,
373196,
373263,
373275,
393246,
393258,
393263,
393268,
393274,
393277,
393280,
393285,
393765,
393767,
410072,
410076,
410079,
410081,
424145,
424154,
424164,
424168,
424189,
424199,
440846,
445429,
445430,
445432,
445433,
445437,
445438,
445446,
445447,
445448,
445449,
467547,
467552,
1216783,
1226483,
1239156,
1254401,
1254553,
1254556,
1254558,
1254560,
1254564,
1254574,
1256166,
1286802,
1286805,
1286808,
1286810,
1286813,
1286829,
1286832,
},
["Niya: Hold Tea + Gorm [DNT]"] = {
354734,
},
["Transformação de Nilganihmaht"] = {
354735,
},
["Em Serviço"] = {
354736,
},
["Cancelar Negação de Área de Ativar Núcleo de Energia"] = {
354737,
},
["Perdido nas Entrelinhas do Espaço"] = {
354739,
354740,
},
["Campo de Radiação"] = {
354741,
},
["Tretínio"] = {
354743,
},
["Toda a Pesquisa"] = {
354744,
},
["Detecção de Fragmento"] = {
354745,
},
["Orbe da Autorrestauração"] = {
354746,
},
["Transformação em Ligeirinho IV"] = {
354758,
},
["Doce de Rocha Porosa"] = {
354759,
354768,
},
["Girar e Atordoar"] = {
354762,
},
["Chá Crepuscular"] = {
354764,
},
["Pão de Farinha de Ossos"] = {
354766,
},
["Comandar Blup"] = {
354773,
},
["Estado de Choque Pequeno"] = {
354775,
},
["Sequência de Tempestade de Portal"] = {
354776,
354786,
354824,
},
["A Fissura"] = {
354778,
354779,
},
["Mascote Blup"] = {
354781,
},
["Entregar Relíquias"] = {
354782,
355904,
357844,
392862,
},
["[DNT] Summon Bloop"] = {
354783,
354785,
},
["[DNT] Test Sound - Cry Emote Sound"] = {
354784,
},
["Caçador de Relíquias das Terras Sombrias"] = {
354790,
},
["Olho de Ânima"] = {
354792,
},
["Pedra de Fenda Consertada"] = {
354795,
},
["Ossos Oraculares Pálidos"] = {
354797,
},
["Jaula da Dominação Trancada"] = {
354804,
},
["Saindo"] = {
354806,
1282067,
},
["Cobertura de Fenda Górjea"] = {
354807,
},
["Luz Prismática"] = {
354808,
},
["Rapidez Potencializada"] = {
354809,
354810,
354811,
},
["Miragem Distrativa: Desaceleração"] = {
354812,
},
["Transformação Antiga"] = {
354816,
},
["Transformação de Lich"] = {
354822,
},
["Semente da Propagação"] = {
354823,
},
["Segurando a Caixa de Muitas Coisas"] = {
354828,
},
["[DNT] Picked Up"] = {
354833,
},
["[DNT] Screen Effect"] = {
354834,
},
["[DNT] Note Break"] = {
354836,
},
["Clareza Retumbante"] = {
354837,
364925,
381622,
},
["Fagulha"] = {
354839,
},
["Véu da Fenda"] = {
354840,
355763,
},
["Retirada da Fenda"] = {
354842,
},
["Brigão Perpétuo"] = {
354843,
354844,
354845,
354847,
},
["Carga de Repulsão 500"] = {
354846,
},
["A Caixa de Muitas Coisas"] = {
354850,
},
["[DNT] Cancel Ride"] = {
354855,
},
["[DNT] Any Identity"] = {
354856,
},
["Feixe Supravigilante"] = {
354858,
},
["[DNT] Kneel and Guard Stand"] = {
354861,
},
["Uma Rachadura na Armadura"] = {
354868,
},
["[DNT] Summon Ooz"] = {
354869,
354871,
},
["Explosão de Viúva"] = {
354873,
354882,
},
["[DNT] Threaten Steward"] = {
354874,
354891,
},
["Estouro Glorioso"] = {
354875,
354881,
},
["Comandar Gozzm"] = {
354876,
},
["Estouro Medular"] = {
354877,
354880,
},
["Consertando Teleportador"] = {
354878,
},
["Mascote Gozzm"] = {
354879,
},
["Fissura do Caos: Sombra"] = {
354883,
},
["Área do Botão Extra de Ação"] = {
354886,
},
["Coleira Anímica"] = {
354888,
355184,
},
["Coroa Sombria"] = {
354892,
},
["Leve Feito Borboleta"] = {
354897,
},
["Machado Flamejante"] = {
354898,
354899,
},
["Esmagamento Divisor"] = {
354904,
},
["Glifo da Desintegração"] = {
354932,
355020,
},
["Estilhaços Frígidos"] = {
354933,
354934,
354935,
},
["Barragem de Cometa"] = {
354936,
354937,
354938,
},
["Explosão da Porta do Correio"] = {
354939,
},
["[DNT] Vignette Elevator Up"] = {
354963,
},
["Afinidade Rúnica"] = {
354964,
357113,
},
["Portal para Algum Lugar"] = {
354972,
354973,
354974,
354975,
354976,
354977,
354978,
354979,
354980,
354981,
354982,
354983,
354984,
354985,
354986,
354987,
354988,
354989,
354990,
354991,
354992,
354993,
354994,
354995,
354996,
354997,
354998,
354999,
355000,
355001,
355002,
355003,
355004,
355005,
355006,
355007,
355008,
355009,
355010,
355011,
355012,
355013,
},
["Destino Partido"] = {
355014,
},
["Stealth and Invisibility Detection with Circle 1.0 [DNT]"] = {
355015,
},
["Stealth and Invisibility Detection with Circle 4.2 [DNT]"] = {
355016,
},
["[DNT] Shuriken Blitz Visuals"] = {
355018,
355019,
},
["[DNT] Aura Stun Upper With FX"] = {
355021,
},
["Rastreador de Missão: Esporo de Marasmius"] = {
355022,
},
["Sacada Genial"] = {
355023,
355044,
377099,
},
["Rastreador de Missão de Ella"] = {
355027,
},
["Quest Tracker ELGU - 007"] = {
355029,
},
["Rastreador de Missão de Kiaranyka"] = {
355030,
},
["Rastreador de Missão de Kinessa, o Esponja"] = {
355032,
},
["Rastreador de Missão de Ryuja Murrascal"] = {
355039,
},
["Rastreador de Missão: Lassik Quebra-espinhas"] = {
355041,
},
["Rastreador de Missão de Firmão"] = {
355043,
},
["Resiliente"] = {
355047,
},
["Quebra-casca"] = {
355048,
},
["Grito de Mrrggllrrgg"] = {
355057,
},
["Supressão Auditiva"] = {
355065,
355068,
},
["Concentração do Guardião"] = {
355071,
},
["Impacto de Dor"] = {
355072,
},
["Agonia Lancinante"] = {
355074,
355077,
356050,
},
["Credits 01"] = {
355076,
},
["Olho Afiado"] = {
355078,
},
["Credits 02"] = {
355079,
},
["Credits 03"] = {
355081,
},
["Cálamo de Talhasa de Qualidade"] = {
355085,
},
["Cálamo Penetrante"] = {
355087,
386066,
},
["Teleport: Mirror to Maw [DNT]"] = {
355089,
},
["Égide das Trevas"] = {
355090,
},
["[DNT] Create Spike Grid"] = {
355097,
},
["Ressonância Divina"] = {
355098,
355455,
356890,
364724,
367662,
384027,
384028,
384029,
384030,
386730,
386731,
386732,
386738,
387893,
387895,
387896,
1266308,
},
["Martelete Devotado ao Dever"] = {
355099,
364719,
367664,
},
["Temporadas de Fartura"] = {
355100,
355949,
364715,
367665,
},
["Espalhar Flores"] = {
355101,
355162,
355164,
355200,
},
["Espalhar Flores Perfumadas"] = {
355102,
355161,
},
["flower dummy spell [DNT]"] = {
355103,
},
["[DNT] Spikes Despawn"] = {
355106,
},
["[DNT] Spike Pattern Start"] = {
355108,
},
["[DNT] Spikes Up Anim"] = {
355109,
},
["[DNT] Spike Up Anim"] = {
355111,
355528,
355529,
355530,
},
["Barra de Energia de Zo'phex"] = {
355115,
},
["Evocar: Kyriano"] = {
355116,
355117,
},
["Salto do Mrrggrrglrrlr"] = {
355118,
355121,
},
["Cancelar Evocação: Kyriano"] = {
355120,
},
["Sentinel Creature Visuals"] = {
355122,
},
["Palitinho de Peixe Revigorante"] = {
355132,
},
["Corrida Atropelante"] = {
355134,
355186,
},
["Força Colidente"] = {
355135,
},
["Pilhador Eficiente"] = {
355141,
355146,
355149,
356366,
356370,
356455,
},
["Perímetro da Área da Luta"] = {
355142,
355143,
355144,
},
["Força, Peixe"] = {
355147,
},
["[DNT] So'leah Power Play"] = {
355156,
358961,
359002,
},
["[DNT] Rededication"] = {
355158,
355160,
},
["Estátua de Pedra Porosa"] = {
355159,
355187,
},
["Cancel Override Aura"] = {
355168,
},
["Desafiante Val'kyr Digna"] = {
355170,
},
["[DNT] REUSE ME [MTMM]"] = {
355171,
},
["Estátua de Pedra Sombreada"] = {
355175,
355189,
},
["Carregando Ferido"] = {
355176,
},
["Toalha de Mão Amortalhada"] = {
355183,
},
["Ninho Caído"] = {
355185,
},
["Teleport: Mirror to Sinfall [DNT]"] = {
355190,
},
["Test Weather"] = {
355196,
},
["Transportar Flores"] = {
355197,
},
["Transportar Óleos de Ritual Feério"] = {
355198,
},
["Transportar Incenso Feério"] = {
355199,
},
["Cancel flower carrying Aura"] = {
355201,
},
["Travessia para a Gorja"] = {
355204,
},
["Colocar Óleo"] = {
355205,
},
["Cancelar Transportar Óleos"] = {
355206,
},
["Parar Combate"] = {
355207,
},
["Feitiço Evocado do Resgate do Dragão"] = {
355208,
},
["Teleport: Gateway to Maw [DNT]"] = {
355209,
},
["Gateway: Maw Visuals [DNT]"] = {
355210,
},
["Teleport: Gateway to Elysian Hold [DNT]"] = {
355211,
},
["Guloseima para Mascotes Esquiva"] = {
355215,
355271,
355354,
},
["Send Event: Fly to Necropolis [DNT]"] = {
355217,
},
["Reforçado: Seguidor de Klontzas"] = {
355220,
355237,
355239,
363216,
363217,
},
["Dreno de Consumição"] = {
355222,
355247,
},
["Summon Maw Boss  (DNT)"] = {
355223,
},
["Subjugar Espírito Inferior"] = {
355224,
},
["Subjugar Essência Inferior"] = {
355226,
},
["Arm Walk Anim Replacement"] = {
355229,
},
["Subjugar Alma Inferior"] = {
355230,
},
["Raiva e Desprezo"] = {
355232,
},
["Baiacu Volátil"] = {
355234,
355420,
},
["Aniquilação Desdenhosa"] = {
355246,
},
["Amigo"] = {
355248,
},
["Ânima Engolida"] = {
355249,
355258,
355259,
356471,
},
["Tormentors EOTJ Trigger"] = {
355253,
},
["[DNT] Portal Teleport Tazavesh"] = {
355260,
357783,
},
["Fritz"] = {
355261,
},
["Conquista Pronta"] = {
355266,
},
["Esmagamento do Pacote"] = {
355267,
355268,
},
["Baú Descoberto"] = {
355279,
355286,
355292,
},
["Conquista Concluída"] = {
355284,
1277752,
},
["[DNT] Portal Network Area Trigger Aura"] = {
355285,
},
["Evocação de Resgate do Dragão"] = {
355287,
},
["Correntes Restritivas"] = {
355296,
},
["Dever Interminável"] = {
355298,
356511,
356526,
356535,
359045,
},
["Estouro Encadeado"] = {
355299,
355300,
355302,
366818,
366821,
},
["Relíquia dos Ermos Gélidos"] = {
355301,
},
["Convocação do Lorde Gélido"] = {
355303,
},
["Felino Espectral"] = {
355304,
356134,
356140,
358247,
358716,
},
["Antecipação Invasiva"] = {
355305,
355984,
355985,
},
["Desatar o Destino"] = {
355309,
357247,
357252,
357581,
357629,
358715,
},
["Cancelar Transportar Incenso"] = {
355310,
},
["REUSE ME - UNUSED SPELL"] = {
355311,
},
["Necromancia Proibida"] = {
355312,
356212,
356213,
1232556,
},
["Glândula Ocular Titânica"] = {
355313,
},
["Égide de Annhylde"] = {
355316,
358712,
359152,
},
["[DND] Exit Vehicle - 01 - Update Zone Auras, Phase Shift, Combat Removal"] = {
355317,
357964,
},
["Uma Voz na Escuridão"] = {
355319,
357184,
357237,
357249,
357491,
357493,
357494,
357569,
357577,
},
["Lógica do Canhão-ampulheta"] = {
355320,
},
["Percepção Atormentada"] = {
355321,
356326,
356334,
},
["Canhões-ampulheta"] = {
355322,
},
["Decantador do Uivo Eterno"] = {
355323,
},
["Fragmento de Cavalete do Atormentador"] = {
355324,
},
["RP Exclusion Aura"] = {
355325,
},
["Cancel RP Exclusion Aura"] = {
355326,
},
["Torno de Alma-ébano"] = {
355327,
357558,
},
["Matriz de Defesa Reativa"] = {
355329,
356813,
356857,
356868,
},
["Stonewright RP Exclusion Aura"] = {
355330,
},
["Amplificador de Fusão Reformado"] = {
355333,
},
["Cancel Stonewright RP Exclusion Aura"] = {
355334,
},
["LJS test"] = {
355337,
},
["[DNT] Make Player a Vehicle"] = {
355340,
},
["[DNT] Visuals"] = {
355342,
},
["[DNT] Instrument Periodic Check Self"] = {
355343,
},
["[DNT] Teleport Home"] = {
355344,
},
["Fenda de Essência"] = {
355349,
355350,
355351,
355353,
355355,
366326,
366328,
366329,
},
["Energia Titânica"] = {
355356,
381820,
381826,
381838,
381865,
385707,
404440,
},
["Ready for Finale [DNT]"] = {
355359,
},
["Retroalimentação Rúnica"] = {
355360,
356796,
},
["Força Sobrecarregante"] = {
355361,
355362,
355364,
},
["[DNT] Combat Phase"] = {
355372,
417425,
424857,
},
["Câmera S.E.L.F.I.E. Recuperada"] = {
355379,
355382,
},
["Vínculo de Essência"] = {
355380,
355381,
},
["[DNT] Tazavesh Portal Gossip Selector: Mailroom"] = {
355385,
},
["Colapso de Essência"] = {
355393,
355394,
355395,
355396,
},
["[DNT] Kalisthene Name Change"] = {
355401,
355402,
},
["[DNT] Teleport to Seat of the Archon"] = {
355403,
},
["[DNT] Kill Credit: Ceremony Attended"] = {
355404,
},
["[DNT] Play RTC: BPA - Bastion Paragon Adrestes"] = {
355405,
},
["Voo Potencializado"] = {
355408,
356167,
430846,
1285035,
1285037,
1285040,
},
["[DNT] Tutorial Message"] = {
355409,
384698,
},
["[DNT] Remove Crowd Meter"] = {
355410,
},
["[DNT] Tazavesh Portal Gossip Selector: Speakeasy"] = {
355411,
},
["[DNT] Tazavesh Portal Gossip Selector: Elevator"] = {
355412,
},
["[DNT] Tazavesh Portal Gossip Selector: Menagerie"] = {
355413,
},
["[DNT] Tazavesh Portal Gossip Selector: So'leah"] = {
355414,
},
["Pelego Afiado"] = {
355415,
355416,
356444,
356445,
},
["Empower Area (9.1 ch6 Ritual) [DNT]"] = {
355421,
},
["Night Warrior Ritual Beams [ DNT]"] = {
355424,
355523,
357482,
357483,
357656,
},
["Rapidez da Alma"] = {
355425,
358686,
358991,
},
["Flash!"] = {
355427,
},
["Grilhões Górjuros"] = {
355428,
355441,
357843,
},
["Pisão Marítimo"] = {
355429,
},
["Centelha de Supressão"] = {
355437,
355438,
355439,
355440,
356479,
},
["Ataque Curativo"] = {
355444,
355445,
},
["Brasas Radiantes"] = {
355447,
364722,
367663,
},
["Play RTC Scene [DNT]"] = {
355448,
},
["Dissolução de Saída da Rainha Invernal"] = {
355452,
389586,
},
["Fantom Revigorante"] = {
355457,
},
["Pular Capítulo 2 do Pacto - Thanator"] = {
355460,
},
["Visão do Relicário"] = {
355462,
359210,
359211,
},
["Zagaia Espectral"] = {
355467,
},
["Maw Rift (DNT)"] = {
355468,
},
["Minas de Choque"] = {
355473,
355474,
355475,
355476,
1244211,
1244212,
},
["Chutão Voador"] = {
355477,
},
["Mensagem Urgente de Ardena"] = {
355481,
355482,
355483,
355484,
355497,
355498,
},
["Almas Duradouras"] = {
355485,
},
["Maestria Potencializada"] = {
355486,
},
["Inventário de Armas"] = {
355493,
},
["Credit - Worthy Val'kyr Chosen [DNT]"] = {
355494,
},
["Cair com Estilo!"] = {
355499,
355503,
},
["Barreira da Luz Desoladora"] = {
355500,
355501,
355502,
},
["Correntes de Aço Umbrático"] = {
355504,
355505,
355506,
355518,
355524,
356847,
357721,
357740,
},
["Battling EOTJ (DNT)"] = {
355510,
},
["Atenuação de Reorientação"] = {
355511,
355572,
355601,
355604,
355607,
355672,
},
["Cancel Everything [DNT]"] = {
355512,
368807,
368808,
419155,
463682,
1217968,
1218484,
1240762,
1245859,
1254255,
1255684,
1256895,
1256922,
1279797,
1282506,
1282774,
},
["Protocolo de Supressão: 6"] = {
355513,
355514,
355515,
355516,
355517,
355679,
},
["Pular Missões de Progressão da História da Thanator"] = {
355519,
},
["Forjar Arma"] = {
355525,
358922,
359081,
359201,
457664,
},
["Espetado"] = {
355526,
356808,
359112,
359114,
},
["Pular para o Chão"] = {
355533,
359091,
359099,
},
["Brasas de Aço Umbrático"] = {
355534,
355535,
357716,
357755,
357936,
359116,
},
["Evocar Horror de Aço Umbrático"] = {
355536,
},
["Batida Carniceira"] = {
355542,
},
["Inventário da Apreensão"] = {
355543,
355557,
355565,
},
["Cripta dos Segredos"] = {
355547,
},
["Imolação Caótica"] = {
355548,
},
["Ping Kyrian"] = {
355549,
},
["Cancelar Cripta dos Segredos"] = {
355552,
},
["Céus obscurecidos"] = {
355560,
},
["Enxame Adormecido"] = {
355562,
355563,
355564,
358802,
},
["Langor Difuso"] = {
355566,
},
["Equinócio"] = {
355567,
},
["Machado Cruciforme"] = {
355568,
355571,
355573,
356459,
359034,
},
["Foco da Precisão"] = {
355569,
},
["Feitiço de Aparecimento do Tenente da Gorja"] = {
355570,
},
["Maw Lieutenant A Interact Condition Aura"] = {
355574,
},
["Pular Capítulo 3 do Pacto - Vislumbre das trevas"] = {
355576,
},
["Totem de Campo de Estática"] = {
355580,
},
["Pena Esquecida"] = {
355582,
},
["[DNT] Duel Sequence"] = {
355593,
},
["Salões Adamantinos"] = {
355600,
},
["Amplificação de Fusão"] = {
355605,
},
["Eliminar Poderes de Ânima"] = {
355606,
},
["Colocando Ovo"] = {
355610,
355612,
},
["Ovo Colocado"] = {
355611,
},
["Acossamento Torturante"] = {
355613,
},
["Carregando Relíquias"] = {
355616,
},
["Estouro de Relíquia"] = {
355617,
355618,
},
["Ataque Lazúli"] = {
355627,
362969,
406529,
430844,
1237211,
},
["Véu dos Ventos"] = {
355630,
355634,
},
["Campo da Falange"] = {
355640,
},
["Salva de Hiperluz"] = {
355642,
355643,
355644,
366938,
},
["Lança Eletrocutora"] = {
355645,
},
["Corrente do Cofre de Zovaal"] = {
355647,
355650,
355651,
355661,
355671,
355685,
355687,
355750,
355751,
356113,
398098,
},
["Feitiço de Aparecimento de Renomeação do Leilão"] = {
355662,
},
["Pisoteadores de Ferro Imovíveis"] = {
355665,
},
["Entrada na Fenda"] = {
355666,
},
["Sandálias Legítimas"] = {
355667,
},
["Evocar Talhasa"] = {
355669,
},
["Florete de Treinamento"] = {
355677,
},
["Grito da Fenda"] = {
355682,
},
["[DND] Exit Vehicle - 02 - Teleport"] = {
355684,
357966,
},
["Exit the Rift [DNT]"] = {
355692,
},
["Ataque Cirúrgico"] = {
355693,
355730,
355744,
},
["Nuvem de Cinzas Dolorosas"] = {
355694,
355770,
356606,
},
["Estocada de Navalha"] = {
355697,
},
["Presença Pavorosa"] = {
355710,
355711,
382036,
473206,
},
["Estilhaço de Bek"] = {
355721,
},
["Estilhaço de Jas"] = {
355731,
},
["Derreter Alma"] = {
355732,
},
["Estilhaço de Rev"] = {
355739,
},
["Estilhaço de Kor"] = {
355741,
},
["Estilhaço de Kyr"] = {
355743,
},
["Estilhaço de Tel"] = {
355748,
},
["Dominação Rúnica"] = {
355752,
},
["Estilhaço de Dyz"] = {
355755,
},
["Estilhaço de Oth"] = {
355757,
},
["Destruir Estátua"] = {
355758,
},
["Coração Congelado"] = {
355759,
},
["Caixa de Correntes Chacoalhantes"] = {
355760,
},
["Estilhaço de Zed"] = {
355766,
},
["[DNT] Teleport to Elysian Hold"] = {
355777,
},
["Foice Duolâmina"] = {
355778,
355787,
355788,
356461,
359036,
},
["Potência Multiplicada"] = {
355783,
},
["[DNT] Send Event <Points> On Enter Combat"] = {
355784,
},
["Armadura Enegrecida"] = {
355786,
358988,
},
["Mirada da Fenda"] = {
355795,
},
["Batida da Fenda"] = {
355799,
},
["Tortura Devastadora"] = {
355805,
},
["[DNT] Counter"] = {
355807,
355818,
458396,
},
["[DNT] Death Gate Visual"] = {
355809,
},
["Estouro Residual"] = {
355810,
},
["Sem Dúvida"] = {
355812,
355813,
355815,
},
["Test Random Conversations (DNT)"] = {
355816,
},
["Estouro Incontido"] = {
355820,
},
["Emboscada do Devorador"] = {
355824,
},
["[DNT] Rapier Override"] = {
355837,
},
["Dead Drop Quest Cleanup"] = {
355852,
},
["Stage 2 Started [DNT]"] = {
355856,
},
["Stage 3 Started [DNT]"] = {
355857,
},
["[DNT] Perfect Repost"] = {
355863,
},
["Determinação de Krelva"] = {
355864,
},
["[DNT] Repost Cover"] = {
355865,
},
["[DNT] Ping: Site Au Event Start"] = {
355871,
},
["Martelete do Guardião"] = {
355872,
},
["[DNT] Perfect Lunge"] = {
355873,
},
["[DNT] Lunge Cover"] = {
355874,
},
["Sacrificar Lacaio"] = {
355876,
},
["Justa do Emissário"] = {
355881,
},
["Salões Adamantinos Abertos"] = {
355884,
},
["Anims: ReadyUnarmed-> FlyReadyUnarmed"] = {
355885,
},
["Mirada da Agonia"] = {
355886,
364827,
},
["Bastão de Luz Sólida"] = {
355888,
355889,
355963,
355964,
},
["Massacre Fulgurante"] = {
355890,
355892,
364825,
},
["[DNT] Teleport Out"] = {
355895,
},
["Melhoria Metalúrgica"] = {
355896,
},
["Sombra Interior"] = {
355898,
},
["Granada de Disrupção"] = {
355899,
355900,
355902,
355903,
355969,
355970,
355971,
355974,
364443,
364444,
364445,
1236971,
1236981,
1240577,
1240579,
1240581,
},
["Fonte do Tormento"] = {
355907,
355908,
355910,
},
["Emboscada Nerubiana"] = {
355912,
355933,
},
["Glifo de Restrição"] = {
355915,
},
["Rodeio"] = {
355917,
355918,
355940,
},
["Édito do Ceifador"] = {
355920,
443549,
451055,
451991,
},
["Tempestade Tormentária"] = {
355928,
355929,
355931,
},
["Queimadura da Centelha"] = {
355930,
},
["Barreira de Luz Sólida"] = {
355934,
},
["Sopro Onírico"] = {
355936,
355941,
363922,
376788,
382614,
400943,
423808,
},
["Salto Treme-terra"] = {
355938,
355981,
},
["Interrogatório Devastador"] = {
355939,
},
["Gorjesfera Explosiva"] = {
355947,
},
["Bola e Corrente Pessoais"] = {
355953,
355954,
355955,
355967,
},
["Maleficência"] = {
355960,
355962,
355968,
},
["Maleficência Persistente"] = {
355965,
},
["Infusão Visamortis"] = {
355975,
358548,
358549,
},
["Orbes Gorjinfusos"] = {
355976,
355977,
355978,
355979,
},
["Escudo de Refração"] = {
355980,
356549,
},
["[DNT] Expelling Force"] = {
355983,
},
["Estouro Luminoso"] = {
355986,
},
["[DNT] Credit: O'ara"] = {
355988,
},
["Coordenação"] = {
355989,
355991,
},
["Ping - Zovaal's Vault"] = {
355990,
},
["Lua de Sangue"] = {
355995,
},
["Juramento Demoníaco"] = {
355996,
364826,
},
["Cortador de Feixes"] = {
355998,
356001,
356003,
356011,
},
["Cutter Beam Creature Visual"] = {
356000,
},
["Intervenção de Renathal"] = {
356002,
},
["Sobrecarga de Artefato"] = {
356006,
356007,
356008,
356012,
356146,
},
["Dardos Tranquilizantes"] = {
356015,
356016,
},
["Fenda do Devorador"] = {
356017,
356018,
356019,
356020,
},
["Orbe do Terror"] = {
356022,
356023,
},
["Impacto Funesto"] = {
356025,
356026,
356027,
356028,
},
["Sofrente"] = {
356032,
356033,
},
["Delay: Cleanup Spawns [DNT]"] = {
356034,
},
["Esmagalma"] = {
356035,
},
["[DND] Make Cat Go"] = {
356036,
356038,
},
["[DND] Make Cat Go 3"] = {
356040,
},
["RP Chat Bubble on Shandris"] = {
356045,
},
["[DNT] Devourer Beam"] = {
356048,
},
["Repairing [DNT]"] = {
356049,
},
["Busca-Espião"] = {
356054,
},
["Shandris/Tyrande RP Heard"] = {
356055,
},
["Cosmetic Shopping!"] = {
356056,
356057,
356058,
356059,
356060,
356061,
},
["[DNT] Ping: Run to Cradle Door"] = {
356069,
},
["Bombardeio Explosivo"] = {
356078,
356080,
356081,
},
["[DNT] Pre-trash highlight"] = {
356079,
},
["[DNT] Start Recipe Convo"] = {
356082,
},
["[DNT] Credit: Information Found"] = {
356083,
},
["Luz e Sombra Interiores"] = {
356085,
},
["Spawn Enemy [DNT]"] = {
356086,
356681,
},
["Summon Enemy [DNT]"] = {
356087,
356682,
},
["Broker Energy Shield Cosmetic"] = {
356089,
},
["Threat Neutralization Stalker Cosmetics"] = {
356091,
},
["Absorção de Energia"] = {
356093,
},
["Munição Corrompida"] = {
356094,
356095,
356096,
356097,
356123,
},
["Pisão Claudicante"] = {
356099,
1285498,
},
["Threat Neutralization Empty Dummy"] = {
356102,
},
["Lacaio Sacrificável"] = {
356104,
},
["Desestabilizar Lacaios"] = {
356107,
},
["Detonar Lacaio"] = {
356108,
},
["Mascote Dragão"] = {
356114,
359744,
359791,
359973,
360324,
360325,
},
["[DNT] Hub RP"] = {
356116,
},
["[DNT] Cancel Hub RP"] = {
356117,
},
["Instrument Being Played [DNT]"] = {
356118,
},
["Play Harp [DNT]"] = {
356119,
},
["Play Drum [DNT]"] = {
356120,
},
["Play Horn [DNT]"] = {
356121,
},
["Tocando Música"] = {
356122,
},
["RTP - Tornar-se Necrolorde"] = {
356124,
},
["RTP - Tornar-se Venthyr"] = {
356126,
},
["RTP - Tornar-se Kyriano"] = {
356127,
},
["RTP - Tornar-se Feério Noturno"] = {
356128,
},
["Sob a Atração"] = {
356129,
},
["Wilderling Chains [DNT]"] = {
356131,
},
["Receita Especial"] = {
356133,
},
["Toque Espectral"] = {
356136,
356143,
356184,
},
["Doma do Silvestrito"] = {
356137,
},
["Potencializar Lança"] = {
356139,
},
["Phase 2 Trigger Hardmode"] = {
356144,
},
["Phase 3 Trigger Hardmode"] = {
356145,
},
["[DND] Clone Player"] = {
356147,
357980,
412432,
469067,
1282515,
},
["Need [DNT]"] = {
356148,
},
["[DND] Clone Player Hit by Spin"] = {
356149,
},
["Pular Progressão da História da Thanator - Voltar"] = {
356150,
},
["Roll For Relic Drop (DNT)"] = {
356152,
359109,
},
["Progress [DNT]"] = {
356153,
416763,
},
["Arremesso de Espada"] = {
356154,
356157,
356162,
356163,
356165,
368661,
},
["RP Chat Bubble on Darion"] = {
356155,
},
["Mograines RP Heard"] = {
356156,
},
["Batida Profanante"] = {
356158,
356159,
356160,
356183,
},
["[DND] Exit Vehicle - 03 - Player Clone Clean Up"] = {
356161,
357984,
},
["Hot Streak [DNT]"] = {
356166,
},
["Remove 1 Stack: Progress (Ping Clones+Summon) [DNT]"] = {
356168,
},
["Game Won: Ping Summons [DNT]"] = {
356170,
},
["Give Need to Self + Emote (JDA)"] = {
356171,
358262,
},
["Need: Ping Summons (Including Clones) [DNT]"] = {
356172,
},
["Speed Boost [DNT]"] = {
356173,
1292076,
},
["Rare 19: Loot [DNT]"] = {
356175,
},
["End Game [DNT]"] = {
356176,
358281,
406140,
},
["Start Escort [DNT]"] = {
356177,
},
["Send Local Event: Spawn Attackers [DNT]"] = {
356180,
},
["Pontada Excruciante"] = {
356181,
},
["Portal da Fenda"] = {
356182,
356196,
356197,
356497,
},
["Find Relic Gorgers (DNT)"] = {
356185,
},
["[DND] Gurgl Becomes Personal Clone"] = {
356187,
},
["Find Relic Holders (DNT)"] = {
356189,
},
["Poções Potentes de Pópis"] = {
356190,
},
["Poção de Pópis"] = {
356192,
356193,
},
["Conversation In Progress [DNT]"] = {
356194,
1277710,
},
["Conversation Ended [DNT]"] = {
356195,
},
["Anel da Duplicidade"] = {
356199,
356202,
357741,
},
["[DND] Stringfellowe Personal Despawn"] = {
356201,
},
["[DND] Stringfellowe Trigger"] = {
356209,
356211,
},
["RP Chat Bubble on Astarii"] = {
356210,
},
["[DNT] Kill Credit: Defended"] = {
356217,
},
["Summon Enemy Check (DNT)"] = {
356219,
},
["[DNT] Emeni Ping"] = {
356220,
},
["Tyrande/Astarii RP Heard"] = {
356222,
},
["[DNT] From Emeni Ping"] = {
356223,
},
["Summon Invading Scavenger"] = {
356224,
},
["Catador de Estígia"] = {
356226,
},
["[DNT] Under the Illusion RTC"] = {
356227,
},
["Evocar Ácaro Invasor"] = {
356228,
},
["Runas Korthianas Antigas"] = {
356229,
},
["Evocar Horror Invasor"] = {
356230,
},
["Evocar Vulto Invasor"] = {
356232,
357885,
},
["[DNT] RTC Complete"] = {
356233,
356893,
376400,
},
["Coração de Vulto"] = {
356235,
},
["Talho de Reerguido"] = {
356236,
},
["Atração Atiçalma"] = {
356237,
356243,
356244,
},
["Cutilada Necrótica"] = {
356238,
},
["Faceta do Engaste Almanato"] = {
356242,
},
["DNT - Shards of Domination - Tuning Buff"] = {
356245,
},
["Inflamar Alma"] = {
356247,
},
["Aprisionamento do Além"] = {
356248,
},
["Célula de Contenção de Hiperluz"] = {
356251,
356560,
357798,
465119,
},
["[DNT] Broker Dungeon - Speakeasy - Enable AMB Sound"] = {
356252,
},
["Besourrendos"] = {
356253,
356440,
356447,
356685,
},
["Câmara de Contenção Hiperespacial"] = {
356256,
},
["Geagélida"] = {
356257,
},
["Gorjafusão"] = {
356261,
},
["Carregando Cadáver"] = {
356266,
356363,
},
["Cosmetic Combat"] = {
356267,
356268,
},
["Find Rifts (DNT)"] = {
356269,
},
["Aura Removed: Cover [DNT]"] = {
356270,
},
["Conduíte Concentrado"] = {
356271,
356275,
356278,
356286,
356293,
356601,
356602,
358314,
358315,
358316,
366176,
366177,
366178,
},
["Corpse Pile Visuals [DNT]"] = {
356272,
},
["Corpse Pile Counter [DNT]"] = {
356273,
},
["Copy Weapons"] = {
356274,
},
["Alma Destroçada"] = {
356276,
356281,
357785,
357788,
},
["Throw Corpse on Heap [DNT]"] = {
356279,
356371,
},
["Vigilância do Companheiro Dragão"] = {
356280,
},
["Throw Corpse on Ground [DNT]"] = {
356283,
},
["Socapa do Metamorfo"] = {
356284,
356322,
},
["Exibir Gorjumelo Saboroso"] = {
356287,
},
["[DNT] Summon Gurney"] = {
356288,
356289,
},
["[DNT] Summon Hipokos"] = {
356290,
356291,
},
["Dispensar Gato"] = {
356294,
},
["Ataque Calculado"] = {
356295,
356600,
366175,
},
["Coração Descongelado"] = {
356296,
},
["Mascote"] = {
356297,
},
["Kill Credit: Rare"] = {
356301,
359320,
365264,
},
["Baluarte de Luz Sólida"] = {
356304,
},
["Erupção de Hiperluz"] = {
356308,
},
["Lancinar"] = {
356310,
356314,
},
["[DND] Speedy IV Transformation - Summon Vehicle"] = {
356311,
},
["[DND] Speedy IV Transformation - Summon Clone"] = {
356312,
},
["[DND] Abandon Quest"] = {
356315,
},
["Passeio Amigável"] = {
356316,
},
["Grilhões Lamentavelmente Insuficientes"] = {
356318,
356323,
},
["Renomear Feitiço de Geração"] = {
356319,
},
["Glifo de Restrição Potencializado"] = {
356324,
356537,
},
["Draka and Thrall RP Heard"] = {
356325,
},
["Taunt Visual"] = {
356328,
},
["Toque Abrasivo"] = {
356329,
},
["[DNT] Ping: Cave Found"] = {
356330,
},
["Alimentar Malhonegro"] = {
356331,
},
["Find Relic Caches (DNT)"] = {
356333,
357883,
},
["Evocar Gurgu"] = {
356338,
},
["Herói de Gurgu"] = {
356339,
},
["Hold Torch (Necro)"] = {
356341,
},
["Estilhaço da Aniquilação"] = {
356342,
356344,
364936,
},
["Carregando o Sr. Bigglesworth."] = {
356347,
},
["Kill Credit: Key [DNT]"] = {
356348,
},
["Sentidos Sincronizados"] = {
356354,
},
["Status de Carregando o Sr. Bigglesworth"] = {
356355,
},
["Espada do Decepamento"] = {
356357,
356360,
},
["Defesa Sanguínea"] = {
356359,
356361,
356365,
},
["Algibeira com Alma Decomposta"] = {
356362,
356369,
364935,
},
["Eco da Morte"] = {
356367,
},
["Fragmentos dos Chifres Anciões"] = {
356375,
},
["[DNT] Start a Performance"] = {
356380,
},
["Ira Coalescida"] = {
356385,
},
["Convocar o Bando"] = {
356386,
356387,
356388,
},
["Garras de Sath'zuul"] = {
356389,
356394,
},
["Comando Pálido"] = {
356390,
356418,
356466,
356467,
358364,
364916,
},
["Palavra Sombria: Manipulação"] = {
356392,
357028,
364914,
},
["Harmonia das Esferas"] = {
356395,
364913,
},
["Fruta Batida"] = {
356397,
356401,
356402,
},
["Jaina and Uther RP Heard"] = {
356398,
},
["RP Chat Bubble on Uther"] = {
356399,
},
["[DNT] Cosmetic Wait"] = {
356400,
},
["On EOTJ Battle Platform (DNT)"] = {
356409,
},
["FX Test Decal"] = {
356410,
},
["Lançamento Inverso e Ataque em Linha de Teste"] = {
356412,
},
["[DNT] Weapon Picker"] = {
356416,
},
["LiquidificaTudo"] = {
356417,
},
["Julgar Alma"] = {
356419,
356420,
356421,
},
["[DNT] Emanating Heat Rez Check"] = {
356423,
},
["Emanação de Calor"] = {
356424,
},
["Ressuscitar Cão-magma"] = {
356425,
},
["RP Chat Bubble on Thrall"] = {
356429,
},
["Seta Profana"] = {
356431,
358543,
358544,
},
["Comboio dos Pactos"] = {
356434,
356435,
},
["Carne Moída"] = {
356436,
356437,
356438,
},
["Jogar Tentáculo"] = {
356439,
},
["Ferrão Peçonhento"] = {
356442,
},
["Tempestade de Bicos"] = {
356448,
356449,
},
["Véspera da Harmonia"] = {
356451,
},
["[DNT] Broker Disc Mount"] = {
356462,
},
["Frio Amargo"] = {
356470,
},
["[DNT] Ping Quest Complete"] = {
356477,
},
["Verdura Podre"] = {
356480,
356481,
},
["Dead: Hide Outline [DNT]"] = {
356483,
391246,
391255,
},
["Brinquedo Triturado"] = {
356484,
356485,
356486,
},
["Conto do Sarge"] = {
356488,
},
["Entregar Gato"] = {
356489,
356491,
},
["Vara Chamejante Macerada"] = {
356493,
356494,
356495,
},
["Jogar Vara Chamejante"] = {
356496,
},
["Yell Passed Points 0"] = {
356498,
},
["Argola"] = {
356500,
356502,
356504,
},
["Espancador Descontrolado"] = {
356501,
},
["Véspera da Fé"] = {
356505,
},
["Boa Noite"] = {
356506,
356507,
356508,
1262372,
},
["Marca Caótica"] = {
356510,
},
["Estouro Ruinoso"] = {
356512,
356518,
},
["Impostor"] = {
356516,
356519,
356524,
},
["Feridas Necróticas"] = {
356520,
},
["9.1  Maw Assault - Bastion - Quest \"Saved By the Bell\" - Visible Interact Sparkles - West  (MDE)"] = {
356529,
},
["Aprisionamento Pavoroso"] = {
356530,
356538,
356540,
356541,
356542,
356640,
},
["9.1  Maw Assault - Bastion - Quest \"Saved By the Bell\" - Visible Interact Sparkles - South (MDE)"] = {
356531,
},
["Comandar Máscara"] = {
356532,
},
["Proteção Pavorosa"] = {
356533,
},
["9.1  Maw Assault - Bastion - Quest \"Saved By the Bell\" - Visible Interact Sparkles - East (MDE)"] = {
356534,
},
["[DNT] Anima Drop Target"] = {
356543,
},
["Feridas Necróticas: Curar"] = {
356544,
},
["Ativar Ânima"] = {
356545,
356546,
},
["Conserto do Teleportador"] = {
356547,
},
["Pulso Radiante"] = {
356548,
},
["Habilidade do Campeão"] = {
356550,
},
["[DNT] Send Event 78761 On Enter Combat"] = {
356551,
},
["[DNT] Drop Quest Complete?"] = {
356554,
},
["[DNT] Temporal Dragon Spawn In VFX"] = {
356556,
356557,
356558,
},
["Inspecionar Ovo"] = {
356561,
},
["Grilhões de Imprecação"] = {
356565,
356566,
356567,
356568,
},
["Torturado"] = {
356569,
358992,
},
["[DNT] Aura Vendor AreaTrigger"] = {
356570,
356574,
356575,
359442,
},
["[DNT] Ping: Place Animate Cores"] = {
356572,
},
["Seguidor: Chachi, le Artiste"] = {
356577,
},
["Seguidora: Madame Iza"] = {
356578,
},
["Seguidora: Lucia"] = {
356579,
},
["Seguidor: Hermestes"] = {
356580,
},
["Seguidor: Cromas, o Místico"] = {
356581,
},
["Seguidora: Guia Espiritual Áurica"] = {
356582,
},
["Seguidor: Sulanoom"] = {
356583,
},
["Seguidora: Elwyn"] = {
356584,
},
["Seguidora: Yanlar"] = {
356585,
},
["Seguidora: Lira Saraivada"] = {
356586,
},
["Seguidor: Enceládus"] = {
356587,
},
["Seguidor: Presa da Morte"] = {
356588,
},
["Exibindo"] = {
356589,
},
["Raiva Impenitente"] = {
356590,
},
["Preparado Abundante"] = {
356592,
364860,
},
["Energia Desatante"] = {
356593,
},
["Korrak's Revenge: On Aura Removed Start Quest"] = {
356595,
},
["Toast"] = {
356596,
356597,
357992,
357993,
357994,
358449,
358450,
},
["[DNT] Credit: Relic Archived"] = {
356603,
},
["Marca do Caos - Sombra"] = {
356604,
},
["Vindicação Indulgente"] = {
356607,
},
["[DNT] Summon Al'firim"] = {
356609,
356610,
},
["[DNT] Ping: Relic Archived"] = {
356611,
},
["Facetadora de Distorção de Ligas"] = {
356613,
},
["Possessão Obsessiva"] = {
356614,
},
["Marca do Caos - Fogo"] = {
356616,
},
["Bolsa de Fragmentos de Navalha"] = {
356618,
356620,
364740,
},
["Marca do Caos - Natureza"] = {
356621,
},
["Conversation: No Quiz [DNT]"] = {
356623,
},
["Marca do Caos - Gelo"] = {
356626,
},
["Betray Ve'nari Immediately [DNT]"] = {
356627,
},
["Conceder Poder: Ataque Calculado"] = {
356628,
},
["Betray Ve'nari Eventually  [DNT]"] = {
356629,
},
["Loyal to Ve'nari [DNT]"] = {
356630,
},
["Evocar Laminaérea"] = {
356631,
},
["Marca do Caos - Arcana"] = {
356632,
},
["Lançar Concocção Viscosa"] = {
356633,
},
["Abertos"] = {
356634,
358867,
},
["Nitro-Relâmpago"] = {
356635,
},
["Destroy Pylon [DNT]"] = {
356636,
},
["500 Estígias"] = {
356637,
},
["Jogar Dose Saudável"] = {
356638,
},
["Pista Minada"] = {
356639,
356644,
356645,
},
["Suturar Feridas"] = {
356642,
357769,
358403,
},
["Evocar Vil'thras"] = {
356643,
},
["[DNT] Gate"] = {
356648,
},
["Moving [DNT]"] = {
356655,
1229289,
1250773,
},
["Marca Caótica - Sombra"] = {
356656,
},
["Marca Caótica - Arcana"] = {
356658,
},
["Marca Caótica - Gelo"] = {
356659,
},
["Marca Caótica - Natureza"] = {
356660,
},
["Marca Caótica - Fogo"] = {
356661,
},
["Escudo Refrativo"] = {
356662,
},
["Estouro Refrativo"] = {
356663,
},
["Refratado"] = {
356669,
},
["Escolta de Suprimentos de Ataque"] = {
356670,
},
["Lamento"] = {
356671,
356673,
356674,
356675,
1252796,
},
["Conceder Poder: Escudo Refrativo"] = {
356672,
},
["Jarro Sombrio de Zovaal"] = {
356676,
356683,
356688,
},
["Dedinho de Ânima"] = {
356677,
},
["[DNT] Trade"] = {
356678,
},
["Mísseis Maléficos"] = {
356679,
},
["Brado Guerreiro Decantado"] = {
356687,
},
["Determinação Incessante"] = {
356689,
},
["[DNT] Eligible To Trade"] = {
356691,
},
["Comerciante Ocupado"] = {
356694,
},
["Complete Steps (DNT)"] = {
356698,
356782,
356861,
356872,
356906,
},
["Harmonia Feelina"] = {
356705,
364861,
},
["Reino Selvagem"] = {
356707,
358250,
},
["Gorjumelos Questionáveis"] = {
356708,
356709,
356715,
356754,
},
["Can I Leave Yet [DNT]"] = {
356710,
356725,
356728,
},
["Murmúrios de Ner'zhul"] = {
356713,
},
["Dano de Míssil Maléfico"] = {
356718,
},
["Ferroada Quimérica"] = {
356719,
},
["Veneno do Escorpídeo"] = {
356723,
},
["Being Ambushed [DNT]"] = {
356724,
356726,
356729,
},
["Veneno da Aranha"] = {
356727,
},
["Veneno da Víbora"] = {
356730,
},
["Fardo de Grito Infernal"] = {
356731,
357045,
},
["Fuzis de Plasma CK"] = {
356735,
},
["Dano de Fuzis de Plasma CK"] = {
356737,
},
["Provação do Néscio"] = {
356740,
356779,
},
["Fedora Reserva do Requebro"] = {
356742,
},
["Chapeuzinho Encantador"] = {
356743,
},
["Mod de Velocidade de Montaria: Velocidade do Companheiro Dragão Grau 1"] = {
356747,
},
["Mod de Velocidade de Montaria: Velocidade do Companheiro Dragão Grau 2"] = {
356748,
},
["Mod de Velocidade de Montaria: Velocidade do Companheiro Dragão Grau 3"] = {
356749,
},
["Ajustar Arma"] = {
356750,
356752,
356753,
},
["Feitiço de Geração do Tormento do Chefe Final"] = {
356755,
},
["[DNT] Carry Stuff"] = {
356756,
367297,
},
["Molhubrifacante BF"] = {
356757,
357457,
},
["[DND] Oil Slicked"] = {
356761,
},
["[DNT] Carry Food Stuffs"] = {
356762,
},
["Escudo Górjuro"] = {
356764,
356928,
},
["[DNT] Serve Food"] = {
356765,
},
["Baluarte Górjuro"] = {
356770,
356804,
356805,
356807,
},
["Consertar Carruagem"] = {
356771,
},
["Argola Aérea"] = {
356772,
356856,
},
["Exposição Feéria"] = {
356773,
356774,
},
["Provação Bem-sucedida"] = {
356778,
},
["[DND] Cosmetic - Spin Out"] = {
356787,
},
["Vórtice de Véspera Atroz"] = {
356789,
364733,
},
["Portal de Tazavesh"] = {
356792,
356793,
},
["Malganis Update Credit [DNT]"] = {
356797,
},
["Falha na Provação"] = {
356799,
},
["Play Scene [DNT]"] = {
356800,
377238,
377398,
377400,
377430,
400708,
401051,
405187,
406111,
406135,
406136,
406137,
412521,
413102,
416080,
421280,
421869,
424453,
425148,
426326,
428069,
433274,
433529,
434123,
435400,
436050,
440712,
449893,
449902,
449903,
449904,
449905,
459822,
460653,
461334,
461458,
462923,
462925,
462927,
462928,
462943,
462944,
463952,
464238,
466558,
468611,
468678,
469170,
470980,
1215041,
1216396,
1217229,
1217687,
1217809,
1217814,
1218361,
1223136,
1224206,
1224986,
1225169,
1225874,
1232563,
1235138,
1239998,
1256095,
1264208,
1266499,
1271917,
1280214,
1281599,
},
["Galgaluz Sagrado"] = {
356802,
},
["Grab Bunny [DNT]"] = {
356806,
},
["Conjurante de Devastação"] = {
356809,
462076,
1256943,
1286123,
},
["Conjurante da Preservação"] = {
356810,
462078,
1256944,
},
["Desconexão Frustrada"] = {
356812,
},
["Conjurante Inicial"] = {
356816,
},
["Batida Górjura"] = {
356817,
356819,
357114,
},
["Ensinamentos Sinistros"] = {
356818,
364859,
},
["Chamas Mortíferas"] = {
356820,
},
["Mina Ursada"] = {
356821,
},
["Dano de Mina Ursada"] = {
356823,
},
["Sapatinhos de Dança"] = {
356827,
357540,
360831,
},
["Presa Pingando"] = {
356828,
356829,
356831,
},
["[DNT] Arm VFX Right"] = {
356830,
},
["[DNT] Arm VFX Left"] = {
356832,
},
["[DNT] Summon Tauralus"] = {
356833,
356834,
},
["[DNT] Cancel Tauralus"] = {
356836,
},
["[DNT] Ping Tauralus"] = {
356837,
},
["Calor da Batalha"] = {
356838,
},
["[DNT] Area Trigger Visual"] = {
356839,
356841,
361642,
400938,
409390,
410347,
410817,
418411,
436813,
437459,
468793,
1239457,
1245548,
1251662,
1265514,
1269262,
1292134,
1293492,
1294196,
1302980,
1308782,
1312074,
},
["Maw Spirit (DNT)"] = {
356840,
},
["[DNT] Blood Stains"] = {
356842,
1232653,
},
["Gorjesferas Explosivas"] = {
356853,
},
["Phylactery Revives Kel'Thuzad Cosmetic"] = {
356859,
356876,
356879,
},
["Músicas Iradas"] = {
356860,
},
["Proteção Rúnica da Dominação"] = {
356863,
356867,
},
["North Side  Rename Spawn Spell"] = {
356864,
},
["Morte Avassaladora"] = {
356865,
356869,
356875,
},
["[DNT] Serve Drink"] = {
356866,
473534,
1226651,
},
["Runa de Dominação"] = {
356871,
},
["Runas de Dominação"] = {
356873,
},
["Play Movie and Despawn Summons"] = {
356874,
},
["Coração dos Feérios"] = {
356877,
356881,
364856,
},
["[DNT] Poorly Forged Security Credentials"] = {
356878,
},
["Voo Tomado"] = {
356883,
},
["[DNT] Ghostly Appearance"] = {
356889,
},
["[DNT] RTC Maldraxxus"] = {
356891,
},
["Criação do Signo dos Venthyr"] = {
356895,
},
["[DNT] Passable Forged Security Credentials"] = {
356899,
},
["initial Khaliiq RP done [DNT]"] = {
356909,
},
["Energização de Batalha"] = {
356910,
},
["Ressonância Metálica"] = {
356911,
},
["Baioneta de Tauralus"] = {
356912,
},
["Gorja do Gigante"] = {
356913,
},
["Decepamento"] = {
356923,
},
["Corrente de Custódia"] = {
356929,
356930,
356932,
357691,
},
["Entregar Relíquia"] = {
356931,
356933,
356934,
356935,
356936,
356937,
356938,
356939,
356940,
1245757,
},
["Ventos da Coroa de Gelo"] = {
356941,
356986,
},
["Emergir das Profundezas"] = {
356944,
356945,
356946,
},
["Maw Lieutenant A Interaction Marker Dummy [DNT]"] = {
356947,
},
["Maw Lieutenant B Interaction Marker Dummy [DNT]"] = {
356948,
},
["Maw Lieutenant C Interaction Marker Dummy [DNT]"] = {
356949,
},
["Maw Lieutenant D Interaction Marker Dummy [DNT]"] = {
356950,
},
["Liberar Tormento"] = {
356951,
},
["Tormento Perpétuo"] = {
356952,
356953,
},
["Ritual Sombragórjeo"] = {
356956,
},
["Pesquisa do Relicário"] = {
356960,
},
["Feras Irmãs"] = {
356962,
},
["Gritos de Terror"] = {
356963,
356966,
356969,
},
["Fúria Górjura"] = {
356965,
},
["Revés de Hiperluz"] = {
356967,
},
["Máscara Assombrosa"] = {
356968,
},
["Fúria de Outro Mundo"] = {
356970,
},
["Golpe Medonho Profanante"] = {
356981,
356982,
357364,
357365,
},
["[DNT] Party Aura"] = {
356983,
},
["Equipamento de Escalada de Rocha"] = {
356998,
},
["Segurando Firme"] = {
357003,
371801,
400210,
406852,
},
["[DNT] Customs Entrance Teleport"] = {
357004,
},
["Consumir Ira"] = {
357011,
357015,
357017,
},
["Apito Superagudo"] = {
357012,
},
["Concussão Consecutiva"] = {
357018,
357021,
357025,
},
["Retirada do Estilhaço de Luz"] = {
357019,
357197,
357200,
357201,
},
["Preparo do Kit de Oferenda"] = {
357020,
},
["[DNT] Aura Update Interact"] = {
357022,
},
["[DNT] Ping The Gang"] = {
357024,
},
["[DNT] Ping: Main Console"] = {
357026,
},
["Exame"] = {
357027,
},
["Bomba de Hiperluz"] = {
357029,
357042,
},
["Estilhaço Ominoso de Bek"] = {
357031,
},
["Estilhaço Ominoso de Jas"] = {
357032,
},
["Estilhaço Ominoso de Rev"] = {
357033,
},
["Estilhaço Ominoso de Kor"] = {
357034,
},
["Estilhaço Ominoso de Kyr"] = {
357035,
},
["Estilhaço Ominoso de Tel"] = {
357036,
},
["Estilhaço Ominoso de Dyz"] = {
357037,
},
["Estilhaço Ominoso de Oth"] = {
357038,
},
["Estilhaço Ominoso de Zed"] = {
357040,
},
["Coração Aquecido"] = {
357044,
},
["Jump to End Point [DNT]"] = {
357048,
},
["Estilhaço Desolado de Bek"] = {
357049,
},
["Estilhaço Desolado de Jas"] = {
357050,
},
["Estilhaço Desolado de Rev"] = {
357051,
},
["Estilhaço Desolado de Kor"] = {
357052,
},
["Estilhaço Desolado de Kyr"] = {
357053,
},
["Estilhaço Desolado de Tel"] = {
357054,
},
["Estilhaço Desolado de Dyz"] = {
357055,
},
["Estilhaço Desolado de Oth"] = {
357056,
},
["Estilhaço Desolado de Zed"] = {
357057,
},
["Estilhaço Agourento de Bek"] = {
357058,
},
["Estilhaço Agourento de Jas"] = {
357060,
},
["Estilhaço Agourento de Rev"] = {
357061,
},
["Estilhaço Agourento de Kor"] = {
357062,
},
["Estilhaço Agourento de Kyr"] = {
357063,
},
["Estilhaço Agourento de Tel"] = {
357064,
},
["Estilhaço Agourento de Dyz"] = {
357065,
},
["Estilhaço Agourento de Oth"] = {
357066,
},
["Estilhaço Agourento de Zed"] = {
357067,
},
["Estilhaço Portentoso de Oth"] = {
357068,
},
["Estilhaço Portentoso de Bek"] = {
357069,
},
["Aderência"] = {
357070,
},
["Estilhaço Portentoso de Jas"] = {
357071,
},
["Estilhaço Portentoso de Rev"] = {
357072,
},
["Estilhaço Portentoso de Kor"] = {
357073,
},
["Estilhaço Portentoso de Kyr"] = {
357074,
},
["Estilhaço Portentoso de Tel"] = {
357075,
},
["Estilhaço Portentoso de Dyz"] = {
357076,
},
["Estilhaço Portentoso de Zed"] = {
357077,
},
["Quentinho no Coração"] = {
357078,
},
["Soltar o Chá"] = {
357079,
},
["Seta Negra"] = {
357083,
},
["Soltar os Urros"] = {
357087,
357090,
},
["[DNT] Kill Credit: Tea"] = {
357088,
},
["Cutilada na Carne"] = {
357091,
357239,
},
["[DNT] Kill Credit: Situation"] = {
357092,
},
["[DNT] Bear Credit"] = {
357093,
},
["[DNT] Moar Bears"] = {
357095,
},
["Cosmetic - Carry Barrel"] = {
357099,
},
["Cosmetic - Carry Box"] = {
357100,
},
["Portal de Raide: Oribos"] = {
357102,
},
["Onda Estásica Arcana"] = {
357109,
},
["Elos Górjeos"] = {
357110,
},
["[DNT] Automa Sound Test - Talk Emote"] = {
357111,
},
["Fervor Górjuro"] = {
357115,
},
["[DNT] Automa Sound Test - Talk Question Emote"] = {
357117,
},
["[DNT] Automa Sound Test - Talk Exclaim Emote"] = {
357118,
},
["Transferir Almas"] = {
357119,
},
["Última Oferenda"] = {
357122,
},
["Uivo Gela-sangue"] = {
357123,
},
["Ceifa da Agonia"] = {
357125,
357126,
357127,
},
["Correntes do Guarda"] = {
357128,
357129,
360158,
},
["Fúria do Senhor da Guerra"] = {
357130,
},
["Bênção da Monstruosidade"] = {
357141,
},
["Espinho Ardente"] = {
357143,
469951,
},
["Detecting (DNT)"] = {
357151,
},
["[DNT] Kill Credit: Tea Shenanigans Done"] = {
357156,
},
["Quebrar Vontade"] = {
357157,
},
["Chazificado"] = {
357158,
},
["Estilhaço do Destino"] = {
357159,
},
["Compreensão dos Estudos"] = {
357163,
357168,
},
["[DNT] You Did It"] = {
357164,
},
["Tomo de Construções Monstruosas"] = {
357169,
},
["Salva Potencializada"] = {
357172,
357173,
357177,
},
["Odyn Wants Everyone Silent (DNT)"] = {
357175,
},
["[DNT] Ping Bear"] = {
357176,
},
["Energize (Fills in 70s) [DNT]"] = {
357178,
},
["Cancel Odyn Wants Everyone Silent (DNT)"] = {
357180,
},
["Força na Servidão"] = {
357185,
},
["Técnica Dupla"] = {
357188,
357189,
1245669,
1245677,
},
["Vulnerabilidade Estelar"] = {
357190,
357700,
},
["Degustador do Theotar"] = {
357191,
},
["Evocar Espoliador"] = {
357193,
},
["Cancel Auras for Quest on Abort  (DNT)"] = {
357195,
},
["Theotar Gossip (JDA)"] = {
357202,
},
["Empowered Flight (Forced)"] = {
357215,
},
["Reconvocação"] = {
357224,
357225,
371806,
371807,
371816,
371817,
371838,
371868,
387642,
403760,
455962,
471078,
},
["Estrela Derivante"] = {
357226,
357228,
},
["Otimizador Cronoluminoso"] = {
357229,
},
["Pulsar Errante"] = {
357238,
357256,
},
["Pulsar Visual"] = {
357241,
},
["Calor Crepitante"] = {
357242,
357257,
357258,
},
["Evocar Litorita"] = {
357244,
},
["Evocar Uther"] = {
357246,
366486,
},
["Evocar Lunamora"] = {
357250,
},
["Reunir Aliados do Pacto"] = {
357251,
372041,
372042,
372043,
},
["Beber Alma"] = {
357259,
357262,
357270,
},
["[PH] Test Vehicle Summon"] = {
357264,
},
["[DND] Summon - Vehicle - A Triangle Car"] = {
357265,
},
["Chute Cauda de Dragão"] = {
357266,
},
["Fogo Infernal de Zovaal"] = {
357267,
357268,
357269,
357272,
357273,
357324,
},
["Mirada das Estrelas"] = {
357276,
},
["Desaparecimento do Pulsar"] = {
357277,
},
["Calafrio da Morte"] = {
357278,
357279,
357282,
357283,
450331,
454371,
454379,
},
["Fonte da Dor"] = {
357280,
},
["Talho de Energia"] = {
357281,
1231315,
1231759,
},
["Revigorar"] = {
357284,
},
["[DNT] Ping Little Bear"] = {
357285,
},
["Garras do Rio"] = {
357286,
357288,
},
["Algibeira da Segurança"] = {
357287,
},
["Espírito de Ka-Sha"] = {
357293,
357318,
357326,
357335,
},
["[DNT] Test Spell"] = {
357296,
400151,
415647,
1294922,
},
["Presa Encurralada"] = {
357300,
357305,
357323,
388113,
},
["Glaive da Noite"] = {
357320,
357322,
357529,
357671,
},
["Saída de Calor"] = {
357321,
},
["Torrente de Fogo d'Alma"] = {
357327,
357328,
357329,
357331,
357333,
},
["Parélios Solares"] = {
357336,
},
["[[DND] Summon Tracking Missile 1"] = {
357338,
},
["[DND] Summon Tracking Missile 2"] = {
357339,
},
["[DND] Summon Tracking Missile 3"] = {
357342,
},
["Chamas do Destino"] = {
357343,
357350,
357351,
357352,
357353,
},
["[DND] Summon Tracking Missile 1a - Area Trigger"] = {
357344,
},
["Parélio Solar"] = {
357346,
},
["Escudo do Destino"] = {
357354,
},
["Ondas de Cinzas"] = {
357356,
357357,
357422,
357423,
},
["Mangual Flamejante"] = {
357359,
357360,
357361,
},
["Phase: Hide Korthia Intro Players [DNT]"] = {
357368,
},
["Afiar Aço"] = {
357369,
},
["[DND] Tracking Missile Damage Dummy Signal"] = {
357372,
},
["Sentença de Banimento"] = {
357374,
357376,
357378,
357380,
357411,
},
["[DND] Target Lock"] = {
357375,
},
["Cela de Luxo do Carcereiro"] = {
357381,
357383,
},
["Revelando Segredos"] = {
357382,
357385,
357386,
},
["Forjestilhas Flamejantes"] = {
357387,
357388,
357389,
357390,
},
["Primeiro Encontro com Tal-Galan"] = {
357393,
},
["Impacto Lancinante"] = {
357394,
357396,
357397,
357398,
392383,
392385,
392386,
392387,
},
["Surpresa de Sir Denathrius!"] = {
357401,
},
["Salva de Setas de Alma"] = {
357402,
},
["Canção Dissonante"] = {
357404,
447521,
465723,
},
["Evocar Demônio Pútrido"] = {
357405,
},
["Evocar Tankudo"] = {
357406,
},
["Evocar Havac"] = {
357407,
},
["Espinhos de Carapaça Marcados pelo Frio"] = {
357409,
},
["Gorjumelos Evoluídos"] = {
357410,
357433,
},
["Stop Scaring [DNT]"] = {
357412,
},
["Start Scaring [DNT]"] = {
357413,
},
["Brasas Forjadas em Chamas"] = {
357414,
357415,
357416,
357417,
357418,
},
["Ping Theotar: Summon [DNT]"] = {
357420,
},
["Ping Theotar: Desummon [DNT]"] = {
357421,
},
["Visão Conjurada"] = {
357424,
},
["Dispensar Visão"] = {
357425,
},
["Solo Inebriante"] = {
357436,
},
["Primeira Pena do Comissário"] = {
357437,
357666,
},
["Raízes Vazias"] = {
357441,
357449,
357455,
},
["Raízes Vorazes"] = {
357442,
357443,
},
["[DNT] Artifact Creation"] = {
357444,
357456,
},
["So'leah Death Effects [DNT]"] = {
357446,
},
["Derrapagem no Óleo"] = {
357458,
},
["Visor do Gorjóculo"] = {
357459,
},
["Reino das Sombras em Miniatura"] = {
357460,
357463,
357470,
357474,
357475,
357476,
357477,
},
["Empanturrado!"] = {
357461,
408747,
408750,
408751,
415032,
},
["Banquete Infindo de Theotar"] = {
357462,
},
["Campo de Desaceleração"] = {
357464,
},
["Passo de Tal-Galan"] = {
357465,
},
["Mina EmpaKOtadora armada"] = {
357466,
},
["Dano de Mina EmpaKOtadora"] = {
357467,
},
["Rango Eterno"] = {
357469,
1250721,
},
["[DND] KO Scatterpack Trigger"] = {
357471,
},
["Relíquia Estelar Decorativa"] = {
357472,
},
["[DNT] Artifact Collection"] = {
357473,
},
["Pó de Vulto"] = {
357478,
},
["Convocação de Eluna"] = {
357479,
},
["[DNT] Sax"] = {
357484,
},
["Fixação Musical"] = {
357485,
357572,
},
["Reforçando o Ataque"] = {
357487,
357488,
357490,
},
["Linimento Cinéreo"] = {
357489,
},
["Covenants Arrive (DNT)"] = {
357492,
},
["Paralisia Perpétua"] = {
357495,
357500,
},
["Espeto Vital"] = {
357497,
},
["REUSE ME - Unused Spell"] = {
357501,
},
["Proteção da Sentinela"] = {
357502,
357504,
388057,
393777,
},
["Ribombo Friosso"] = {
357507,
357510,
},
["Rufem os Tambores"] = {
357513,
357517,
412750,
412755,
},
["Tumba Friosso"] = {
357515,
358256,
358258,
358269,
},
["Atração do Caos"] = {
357518,
357651,
},
["[DNT] Sticks"] = {
357519,
},
["[DNT] Guitar"] = {
357523,
},
["Lenda do Manancial de Ânima"] = {
357528,
358935,
358936,
358937,
358939,
},
["[DNT] Player Pings Emeni"] = {
357530,
},
["Enxame da Ruína"] = {
357535,
357536,
357539,
357561,
},
["[DNT] Disassemble"] = {
357537,
},
["Evocar Abominito"] = {
357538,
},
["Tocar Acorde"] = {
357542,
},
["Condenação Duradoura"] = {
357544,
},
["Relíquia Maldraxxi"] = {
357545,
},
["Personalizador de Racer 19.9.3"] = {
357546,
},
["Relíquia Kyriana"] = {
357548,
},
["Relíquia da Caçada Selvagem"] = {
357552,
},
["Kit de Autoembalsamamento"] = {
357556,
},
["Relíquia dos Ceifadores"] = {
357562,
},
["Próxima Cor"] = {
357563,
},
["Manoplas Flamejantes"] = {
357565,
357566,
},
["[DNT] Owl Visage"] = {
357568,
},
["[DNT] Emeni Clone Ping"] = {
357570,
},
["Fogo Indômito Estígio"] = {
357573,
357576,
357578,
357580,
},
["Marca do Campeão"] = {
357575,
},
["[DNT] Teleport to Font of Fealty"] = {
357579,
},
["Maestria do Campeão"] = {
357582,
},
["Brutalidade do Campeão"] = {
357584,
},
["Tributo da Laceração"] = {
357585,
358607,
358617,
358618,
358620,
358621,
},
["Olhos de Eluna"] = {
357586,
},
["Julgamento de Eluna"] = {
357587,
357597,
},
["Fardo da Divindade"] = {
357589,
357773,
359003,
},
["Armamentos Adormecidos"] = {
357590,
357592,
357593,
357594,
},
["Rasgo Gelado"] = {
357591,
},
["Cor Anterior"] = {
357599,
},
["Selecionar e Evocar"] = {
357600,
},
["Fios do Destino Expostos"] = {
357602,
357611,
357612,
357613,
357614,
357615,
357686,
358546,
},
["Resistência do Quebra-cerco"] = {
357604,
357607,
},
["[DNT] Emeni Done Ping"] = {
357606,
},
["Adaga das Feridas Necróticas"] = {
357609,
},
["Nevoeiro da Gorja"] = {
357622,
},
["Summon Test Bot"] = {
357624,
357625,
},
["Saída Criomortis"] = {
357631,
357638,
},
["Conselho dos Guerreiros da Noite"] = {
357632,
},
["[DNT] Hammering State"] = {
357637,
},
["Esmagamento Colossal"] = {
357639,
1258808,
1258809,
},
["Proteção Alma de Gelo"] = {
357641,
},
["Parâmetros de Iluminação: Salões Adamantinos"] = {
357642,
},
["Clone de Uther Ativo"] = {
357645,
},
["Clone de Uther Desaparecido"] = {
357647,
},
["Clone de Jaina Ativo"] = {
357648,
},
["Clone de Jaina Desaparecido"] = {
357649,
},
["Próximo Modelo"] = {
357654,
},
["Modelo Anterior"] = {
357655,
},
["Cristaloestilhas"] = {
357657,
},
["Atirar Cristaloestilhas"] = {
357658,
357659,
},
["Maintain: Dragon 1 [DNT]"] = {
357660,
},
["Summon: Dragon 1 [DNT]"] = {
357661,
},
["Clone de Bolvar Ativo"] = {
357662,
},
["Clone de Bolvar Desaparecido"] = {
357663,
},
["Carne Cristalina"] = {
357664,
357665,
},
["Canhão de Cristal"] = {
357667,
357668,
357669,
357670,
372260,
390428,
},
["Poder Torturante"] = {
357672,
357673,
},
["Segurando Cogumelo"] = {
357676,
},
["Sword of Severing (Sound Only)"] = {
357680,
},
["Ira do Quebra-vontades"] = {
357682,
357683,
357684,
357685,
},
["Mirada Devastadora"] = {
357687,
},
["[DNT] Ping Lightning"] = {
357690,
},
["So'leah Health Threshold [DNT]"] = {
357693,
},
["Executioner's Idle [DNT]"] = {
357694,
},
["Falling Boulder [DNT]"] = {
357695,
},
["Soulcage [DNT]"] = {
357696,
},
["[DNT] Spike Ball Death"] = {
357698,
359093,
359095,
365538,
},
["Channeling [DNT]"] = {
357699,
},
["[DNT] Spike Ball Precast Swirl"] = {
357702,
},
["Tempestade de Sombras"] = {
357703,
357704,
357705,
},
["Plumagem Vulcânica"] = {
357706,
},
["[DNT] Spike Ball Teleport"] = {
357709,
},
["Horrores em Cascata"] = {
357711,
357712,
357714,
357715,
358861,
},
["[DNT] Devourers Swarm"] = {
357713,
},
["[DNT] Anima Explosion"] = {
357717,
},
["[DNT] Intermission Cleanup"] = {
357718,
1218291,
},
["Blasfêmia"] = {
357728,
357729,
357730,
357731,
361989,
361990,
361991,
361999,
364239,
366933,
367680,
387161,
},
["Estertor da Morte"] = {
357735,
359494,
},
["[DNT] Heat Gain"] = {
357737,
},
["Campo Defensivo"] = {
357738,
},
["Maw Power (Start at 15)  [DNT]"] = {
357744,
},
["[DND] RRR Set My Color"] = {
357746,
},
["Rebenta-trem do Minitrom"] = {
357752,
},
["Signo dos Kyrianos"] = {
357753,
},
["[DNT] Al'dalil Exit with Bow"] = {
357756,
},
["Signo dos Venthyr"] = {
357767,
359818,
},
["Speed Talents Quests Clear"] = {
357770,
},
["Signo dos Necrolordes"] = {
357771,
359838,
},
["Signo dos Feérios Noturnos"] = {
357772,
359828,
361800,
361802,
},
["[DND] Customizer - summon consoles"] = {
357774,
},
["Espelho Quebrado"] = {
357778,
},
["Evocação do Portão da Morte"] = {
357779,
358113,
},
["Evocar Portão da Morte"] = {
357781,
},
["Gromito de Gromito"] = {
357787,
},
["[DNT] Aldalil Arrives"] = {
357789,
},
["Speed Talent 1 Quest Flag"] = {
357790,
},
["Speed Talent 2 Quest Flag"] = {
357791,
},
["Speed Talent 3 Quest Flag"] = {
357792,
},
["Duration Talent Quest 1 Flag"] = {
357793,
},
["Duration Talent Quest 2 Flag"] = {
357794,
},
["Duration Talent Quest 3 Flag"] = {
357795,
},
["Duration Talent Quest Unlimited Flag"] = {
357796,
},
["[DNT] Bounce Check"] = {
357800,
357801,
357802,
357803,
357804,
357805,
357806,
357807,
357808,
357809,
357909,
},
["Fungo Regenerativo"] = {
357814,
359164,
},
["Trompa do Guarda-caça"] = {
357817,
357818,
},
["Pingente do Mártir"] = {
357820,
358855,
},
["Martírio"] = {
357821,
362422,
363893,
},
["Boss Spawn Battleroar - SOUND ONLY [DNT]"] = {
357822,
},
["Martirizado"] = {
357824,
},
["Ampola do Desespero"] = {
357825,
357826,
},
["Martelo do Julgamento"] = {
357829,
357830,
},
["Martelo do Julgamento: Recesso"] = {
357831,
},
["Palavras de Pureza"] = {
357833,
357836,
},
["Guia de Etiqueta Incivil"] = {
357834,
},
["Interrupção Brusca"] = {
357835,
},
["Comedouro Portátil"] = {
357842,
},
["Coleta de Signos"] = {
357846,
},
["Alambique de Diamante Estabilizante"] = {
357847,
},
["Sinete do Fortalecimento"] = {
357848,
},
["Coragem Fortalecedora"] = {
357850,
},
["Adicionar Morto"] = {
357851,
358114,
},
["Alambique de Diamante"] = {
357853,
357855,
},
["[DNT] I'ma Let You Finish But--"] = {
357854,
},
["Ativar Potencialização"] = {
357857,
357861,
357868,
357874,
358804,
},
["Me Saqueia!"] = {
357858,
},
["Molten Inferno!!!!!!!!"] = {
357859,
},
["Farpas do Rei Estígio"] = {
357863,
357865,
},
["Machado de Batalha Enfurecido"] = {
357864,
357866,
357867,
},
["Torrente Alma Podre"] = {
357872,
357880,
},
["Rajada Alma Podre"] = {
357873,
357875,
357877,
357878,
357879,
357881,
},
["Signos Obtidos"] = {
357884,
},
["Esfera de Ânima Condensada"] = {
357888,
357945,
357946,
},
["Pedestal da Prepotência Absoluta"] = {
357889,
357892,
357894,
359119,
},
["Air: Summon Toy [DNT]"] = {
357893,
},
["Diante da Prepotência"] = {
357895,
},
["Baluarte Esfacelado"] = {
357897,
357898,
},
["Pegada do Zéfiro"] = {
357899,
},
["Garrafa de Icor Sanguíneo"] = {
357900,
357901,
},
["Fragmento de Armadura Adaptável"] = {
357902,
357972,
357973,
},
["Hat [dnt]"] = {
357904,
429583,
},
["Play RTC: Maw Escape Helya (DNT)"] = {
357906,
},
["[DNT] Password Remind"] = {
357910,
},
["Earth: Summon Toy [DNT]"] = {
357911,
},
["Corrente Terrana"] = {
357912,
357916,
357924,
},
["[DNT] Test Effect 1"] = {
357913,
357917,
357918,
},
["Massacre Estígio"] = {
357915,
},
["Gromito Bicanca"] = {
357922,
357923,
357939,
357942,
357962,
357968,
357982,
357998,
359009,
359010,
359012,
},
["Violador de Almas"] = {
357925,
357927,
357929,
357931,
358273,
},
["Frenesi Saltitante"] = {
357926,
357933,
},
["Progresso dos Arquivistas"] = {
357930,
},
["Vínculo com a Terra"] = {
357934,
},
["Códice dos Arquivistas"] = {
357935,
},
["Gerar Feitiço"] = {
357937,
},
["Chuva Estígia"] = {
357944,
357950,
357951,
},
["Clone de Thrall Ativo"] = {
357947,
},
["Clone de Thrall Desaparecido"] = {
357948,
},
["Proteção Arruinamago"] = {
357955,
357956,
},
["Arruinamago"] = {
357957,
},
["Water: Summon Toy [DNT]"] = {
357958,
},
["Water: Summon Toy (Summon) [DNT]"] = {
357960,
},
["Fluxo Escorregadio"] = {
357965,
357974,
},
["Correntes Assombrantes"] = {
357967,
357975,
358601,
},
["Brado Assombroso"] = {
357970,
},
["[DND] Test Vehicle - Summon Clone"] = {
357976,
},
["Surfista Escorregadio"] = {
357978,
357989,
357997,
},
["Tormento em Massa"] = {
357979,
357988,
},
["Energia Coalescente"] = {
357981,
},
["Despojar Esperança"] = {
357991,
357995,
358038,
},
["Teleport to Odyn's Hall (DNT)"] = {
357999,
},
["[DNT] Cosmetic Smoke Pillar"] = {
358001,
},
["Servindo"] = {
358002,
1213673,
1213680,
1213683,
1247588,
1291417,
},
["Tempestade de Almas Incontidas"] = {
358004,
358005,
358006,
358007,
},
["Fire: Summon Toy [DNT]"] = {
358010,
},
["Tormento Aprisionante"] = {
358014,
},
["Prisma de Foco"] = {
358016,
358019,
358022,
358036,
358141,
358142,
358143,
358145,
358150,
358151,
358152,
358153,
358156,
358157,
358158,
358159,
358163,
358166,
358172,
358173,
358174,
358175,
358176,
358177,
},
["[DND] Summon - Vehicle - B Muscle Car"] = {
358021,
},
["[DND] Summon - Vehicle - C Bug Car"] = {
358025,
},
["[DND] Summon - Vehicle - D Tank Car"] = {
358027,
},
["[DND] Summon - Vehicle - E Hover Car"] = {
358028,
},
["Essência da Gorja"] = {
358029,
358030,
358031,
358032,
358033,
},
["Destino Impecável"] = {
358035,
358037,
},
["Coagular Gosmídeos"] = {
358039,
358040,
358043,
358044,
358045,
},
["[DNT] Fe'tajid Interact"] = {
358046,
},
["Quebra-relíquia"] = {
358047,
358051,
358054,
},
["Gosma Cáustica"] = {
358048,
358050,
358052,
},
["Ondas de Dor"] = {
358055,
358057,
358061,
},
["Bombardeio Górjuro"] = {
358063,
358065,
358066,
},
["Bombardeio de Névoa Negra"] = {
358064,
358067,
},
["Evocar Signo Noctifeério"] = {
358071,
},
["Nevasca Corpórea"] = {
358072,
},
["Perseguição do Esfolador"] = {
358073,
358074,
358076,
358078,
},
["Evocar Signo dos Necrolordes"] = {
358077,
},
["Evocar Signo Kyriano"] = {
358080,
},
["Apresentação dos Signos"] = {
358081,
},
["Brado da Desolação"] = {
358082,
},
["Evocar Signo Venthyr"] = {
358083,
},
["Player Running Back to Try Again (DNT)"] = {
358087,
},
["Choque Esfolante"] = {
358088,
},
["Tomo dos Pequenos Pecados"] = {
358092,
358309,
360416,
360423,
360431,
360433,
360446,
360556,
360558,
},
["Sinfonia do Sofrimento"] = {
358096,
358097,
},
["Seta de Sofrimento"] = {
358098,
},
["[DNT] Bounty Escapes"] = {
358099,
},
["Signos Adquiridos (Fim da Canalização)"] = {
358100,
},
["Névoa Negra"] = {
358101,
358102,
358103,
358104,
},
["Chá Favorito de Theotar"] = {
358111,
},
["Tiro Vorkai"] = {
358115,
},
["Bênção de Krrprripripkraak"] = {
358119,
358120,
358121,
},
["Forja Progenitora"] = {
358128,
358132,
358133,
359692,
359693,
362388,
362389,
364125,
365287,
},
["[DNT] Cage up"] = {
358129,
},
["Surfing [DNT]"] = {
358137,
},
["Surfing: Tuskarr [DNT]"] = {
358138,
},
["Soltar Prisma de Foco"] = {
358139,
},
["Tal-Galan and Ve'nari RP Heard"] = {
358146,
},
["Surfando"] = {
358147,
358246,
},
["RP Chat Bubble on Tal-Galan"] = {
358148,
},
["Interact (Summon Surfboard) [DNT]"] = {
358149,
},
["Kael'thas and Accuser RP Heard"] = {
358161,
},
["RP Chat Bubble on Kael'thas"] = {
358162,
},
["Teleport to Danica After Fight (DNT)"] = {
358169,
},
["Icenado"] = {
358179,
358180,
},
["Lâminas da Banshee"] = {
358181,
358182,
358183,
},
["Armas da Banshee"] = {
358184,
358185,
},
["[DNT] Missile Visuals to Guardians"] = {
358186,
358187,
},
["Infundido com Ânima"] = {
358188,
},
["Fantom Duradouro"] = {
358193,
358194,
358195,
},
["Foice Ardente"] = {
358196,
},
["Foice Calcinante"] = {
358197,
},
["Calor Negro"] = {
358198,
358199,
},
["[DNT] Vent Precast Visual"] = {
358200,
},
["[DNT] Vents Controller Aura"] = {
358201,
},
["[DNT] Flame Vent Trigger Visuals"] = {
358202,
},
["Mestre do Fole"] = {
358203,
},
["Chamas do Fole"] = {
358204,
},
["Cutilada Incinerante"] = {
358205,
},
["Arma Forjada na Gorja"] = {
358206,
358207,
358217,
358218,
358221,
358222,
},
["Alabarda Forjada na Gorja"] = {
358208,
358209,
358210,
},
["Lâmina Forjada na Gorja"] = {
358211,
358212,
358223,
},
["[DNT] Auto-Attack Replacement"] = {
358213,
},
["Hino do Fim"] = {
358215,
358216,
},
["Potencializar Arma Rúnica"] = {
358225,
},
["[DNT] Blue Smoke"] = {
358233,
426453,
},
["[DNT] Smoke"] = {
358237,
},
["Evocar Estígia Ardente"] = {
358240,
},
["Prancha de Surfe Radical"] = {
358244,
},
["Dreno de Núcleo de Firim"] = {
358248,
358275,
359562,
359681,
359682,
359683,
360523,
360534,
360540,
360559,
360563,
363366,
363375,
363381,
363389,
363391,
363395,
363397,
363401,
365584,
366760,
366764,
},
["Interact (Summon Restless Wave) [DNT]"] = {
358249,
},
["Segueonda Arvillo"] = {
358251,
},
["Adamant Vaults Bonus Toast"] = {
358253,
},
["Bocada do Visgo"] = {
358254,
},
["Usar Ataque com Punho de 1M Secundária"] = {
358257,
},
["Recuperar Equilíbrio"] = {
358263,
},
["Em Fúria"] = {
358265,
},
["Ajustar Equilíbrio"] = {
358266,
},
["Neogrânulo Carregado"] = {
358276,
},
["Sussurros dos Imortais"] = {
358277,
},
["Ondas Indóceis"] = {
358280,
},
["See Reward [DNT]"] = {
358282,
},
["Reward Received [DNT]"] = {
358283,
},
["Acrescentar Afixo de Pedra-chave: Atormentada"] = {
358284,
},
["[DNT] Sound Success"] = {
358287,
358288,
358289,
358290,
358291,
420233,
420391,
},
["[DNT] Sound Fail"] = {
358292,
358293,
358294,
358295,
358296,
},
["Ejeção de Essência"] = {
358297,
358300,
358303,
358310,
},
["Esgotamento de Energia"] = {
358301,
},
["Ping Ve'nari To Move (DNT)"] = {
358304,
},
["Detonação Entrópica"] = {
358307,
},
["Tempo Acelerado!"] = {
358311,
},
["Mortívago Almatorpe"] = {
358319,
},
["Poder \"Emprestado\""] = {
358320,
},
["Correntes Aprisionantes"] = {
358323,
358330,
358331,
358332,
365857,
365897,
},
["Play IGC Scene [DNT]"] = {
358324,
},
["Vórtice do Sofrimento"] = {
358333,
358336,
358337,
},
["Left Arena of Glory (DNT)"] = {
358335,
},
["Cosmetic - ReadySpellDirected Breakable (Water)"] = {
358340,
},
["[DNT] Capture Visual Drab Gromit"] = {
358341,
},
["Espinhos Brutais"] = {
358342,
358352,
358360,
358365,
},
["[DNT] Strength to Weakness Abandon"] = {
358346,
},
["Batida Sobrepujante"] = {
358348,
},
["Efígie do Tormento"] = {
358353,
358357,
358358,
358359,
358361,
},
["Fenda Devoradora de Mundos"] = {
358363,
358374,
358375,
358996,
},
["Orbe Devora-mundo"] = {
358370,
},
["Flagelo Giratório"] = {
358372,
358373,
358615,
358649,
},
["[DNT] Heirmir Teleport"] = {
358377,
},
["Cancel Aura - Movie"] = {
358378,
},
["channel beam visual [dnt]"] = {
358381,
},
["Ability Callout Enter Phase Start 01"] = {
358383,
},
["Summon Death Gate - Sound Only"] = {
358387,
},
["Ability Callout Enter Phase Start 02"] = {
358389,
},
["Ability Callout Enter Phase Start 03"] = {
358391,
},
["Ability Callout Phase End 01"] = {
358392,
},
["Ability Callout Phase End 02"] = {
358393,
},
["Ability Callout Phase End 03"] = {
358394,
},
["Cascos Esmagadores"] = {
358396,
},
["Despawn Swagsnout Gromit (DNT)"] = {
358397,
},
["Estranha Visão"] = {
358399,
},
["Ability Callout Phylactery Destroyed 01"] = {
358400,
},
["[DNT]Imposter Clean Up"] = {
358401,
},
["Fishing (Cosmetic)"] = {
358402,
},
["Provação da Dúvida"] = {
358404,
},
["Ability Callout Phylactery Destroyed 02"] = {
358405,
},
["Ability Callout Dark Evocation 01"] = {
358406,
358513,
},
["Ability Callout Dark Evocation 02"] = {
358407,
358559,
},
["Ability Callout Demolish 01"] = {
358408,
},
["Ability Callout Demolish 02"] = {
358409,
},
["Channel: Lava (CustomSpell03) [DNT]"] = {
358413,
},
["Powerup: Summon Lava Orb [DNT]"] = {
358414,
},
["Powerup: Drop Lava Orb [DNT]"] = {
358415,
},
["Slowing Field"] = {
358416,
},
["Channel: Lava Orb (Can Move) [DNT]"] = {
358417,
378432,
},
["Channel: Lava to Target (Orb) [DNT]"] = {
358418,
},
["Channel: Lava Orb (From Ground) [DNT]"] = {
358419,
},
["Ability Callout Frost Blast 01"] = {
358420,
},
["Ability Callout Frost Blast 02"] = {
358421,
},
["Channel: Sleep Zzz (With Aggro Change) - Head"] = {
358422,
},
["Tormenta do Flamarauto"] = {
358424,
},
["Tormenta de Chamas"] = {
358425,
358426,
358427,
449242,
449249,
449252,
449255,
449263,
449266,
},
["Frescor Revigorante"] = {
358430,
},
["Beber Água Mística"] = {
358432,
},
["Facas da Morte"] = {
358433,
358434,
358463,
358499,
358516,
},
["Escudo da Alma Solidificado"] = {
358436,
},
["Sopro Forjado em Almas"] = {
358444,
},
["Chama Forjada em Almas"] = {
358445,
},
["Cavalgantes Caídos"] = {
358446,
359018,
},
["Tempestade Incandescente Forjada em Almas"] = {
358448,
358451,
358453,
358454,
358455,
},
["Cavalgante Caída"] = {
358456,
358467,
},
["Ability Callout Glacial Wrath 01"] = {
358457,
},
["Ability Callout Glacial Wrath 02"] = {
358458,
},
["Ganância Destrutiva"] = {
358462,
359014,
},
["9.1 - Torghast Raid - Encounter - Tarragrue - SOUND ONLY [DNT]"] = {
358469,
},
["9.1 - Torghast Raid - Encounter - Eye - SOUND ONLY [DNT]"] = {
358470,
},
["9.1 - Torghast Raid - Encounter - The Nine - SOUND ONLY [DNT]"] = {
358471,
},
["9.1 - Torghast Raid - Encounter - Garrosh Dormazain - SOUND ONLY [DNT]"] = {
358472,
},
["9.1 - Torghast Raid - Encounter - Fatescribe - SOUND ONLY [DNT]"] = {
358473,
},
["9.1 - Torghast Raid - Encounter - Ner'zhul - SOUND ONLY [DNT]"] = {
358474,
},
["9.1 - Torghast Raid - Encounter - Painsmith - SOUND ONLY [DNT]"] = {
358476,
},
["9.1 - Torghast Raid - Encounter - Kel'Thuzad - SOUND ONLY [DNT]"] = {
358478,
},
["Lamento Dissonante"] = {
358481,
},
["Surto Horrendo"] = {
358483,
},
["9.1 - Torghast Raid - RP - SOUND ONLY [DNT]"] = {
358487,
},
["9.1 - Torghast Raid - Trash - SOUND ONLY [DNT]"] = {
358489,
},
["9.1 - Torghast Raid - MiniBoss - SOUND ONLY [DNT]"] = {
358490,
},
["9.1 - Torghast Tower - MiniBoss - SOUND ONLY [DNT]"] = {
358491,
},
["9.1 - Torghast Tower - RP - SOUND ONLY [DNT]"] = {
358492,
},
["9.1 - Torghast Tower - Trash - SOUND ONLY [DNT]"] = {
358493,
359213,
},
["Extrair Estilhaço"] = {
358498,
},
["[DNT] The Fatescribe Revealed RTC"] = {
358500,
},
["Ability Callout Howling Blizzard 01"] = {
358502,
},
["Ability Callout Howling Blizzard 02"] = {
358503,
},
["Garras Decadentes"] = {
358506,
},
["Ability Callout Oblivion's Echo 01"] = {
358507,
},
["Ability Callout Oblivion's Echo 02"] = {
358508,
},
["[DNT] Summon Taxi"] = {
358509,
358639,
446629,
},
["Vórtice da Morte"] = {
358510,
},
["[DNT] Create Greater Phial"] = {
358512,
},
["Ability Callout Onslaught of the Damned 01"] = {
358514,
},
["Ability Callout Onslaught of the Damned 02"] = {
358515,
},
["Evocar Yu'lon, a Serpente de Jade"] = {
358521,
},
["Luz Explosiva"] = {
358529,
358531,
358533,
358535,
358536,
358537,
},
["Lanças Valorosas"] = {
358530,
358799,
},
["Disfarce Aceitável"] = {
358541,
358626,
},
["Jaina Conversation Post-RTC"] = {
358542,
},
["Aumento no Aparecimento de Relíquias"] = {
358545,
361848,
361850,
},
["Kill Credit: Compass Examined"] = {
358547,
},
["Elevador"] = {
358551,
},
["[DNT] Summon Pari"] = {
358554,
},
["Mi Obet"] = {
358555,
364807,
364809,
364810,
364813,
364817,
},
["[DNT] Dock Introductions"] = {
358557,
},
["Sopro de Companheiro Dragão"] = {
358561,
},
["Condução Cruel"] = {
358562,
358564,
358565,
358566,
358567,
358568,
358569,
358570,
358571,
358572,
359181,
359182,
359183,
359184,
359185,
},
["Varredura de Segurança"] = {
358563,
358599,
},
["Explosão Ruinosa"] = {
358573,
},
["Duplo Enganador"] = {
358576,
358577,
358578,
358581,
},
["Sofrimento Destroçador"] = {
358579,
},
["Avanço Górjuro"] = {
358580,
358582,
},
["Tempestade do Revelador"] = {
358583,
358584,
358585,
},
["Bomba de Essência"] = {
358587,
1236792,
1236803,
},
["[DNT] Dominated"] = {
358591,
},
["Lâmina Reluzente"] = {
358593,
358594,
358595,
420002,
420003,
420004,
},
["[DNT] Kleia Title Change"] = {
358597,
},
["Nova de Dor"] = {
358598,
},
["Descarga de Ânima"] = {
358603,
358604,
358606,
},
["Reset Ritual on Quest Abandon [DNT]"] = {
358605,
},
["Gritos Ecoantes"] = {
358612,
358614,
},
["Batida Seca"] = {
358628,
},
["Fichas do Almanaque de Masmorras"] = {
358629,
},
["Fardo Erosivo"] = {
358636,
},
["Cerveja Levitante"] = {
358643,
},
["Munição Flamejante"] = {
358645,
},
["Fora de Estoque"] = {
358647,
358650,
},
["[DNT] Nadjia Clone Ping"] = {
358651,
},
["Atormentador Derrotado"] = {
358652,
},
["[TEMP] Flight"] = {
358658,
},
["[DNT] Placeholder"] = {
358659,
358660,
358661,
358662,
},
["Missão do Atormentador Derrotado Concluída"] = {
358664,
},
["[DNT] Update Interactions (Self) (Aura Applied/Removed)"] = {
358675,
},
["[DNT] Generic Spell"] = {
358676,
358677,
358678,
359460,
359461,
359485,
359735,
359736,
367539,
367540,
367541,
367542,
367543,
367544,
367545,
367546,
367547,
367548,
1288183,
1288898,
},
["[DNT] Necklace Swap"] = {
358680,
},
["Jaithys, a Lâmina da Prisão"] = {
358682,
},
["Penitência do Rei Derrotado"] = {
358683,
},
["Chamas da Alma"] = {
358689,
359315,
},
["Escuridão da Alma"] = {
358690,
358692,
},
["Raiva da Alma"] = {
358691,
358693,
},
["Sorvo Sombrio"] = {
358695,
358697,
358698,
359253,
359262,
359264,
359266,
},
["Espreita Furtiva"] = {
358696,
},
["Destino Mortal"] = {
358699,
},
["Inscrição Rúnica"] = {
358700,
358701,
358702,
},
["Autorreplicação"] = {
358714,
},
["Mordida Veloz"] = {
358725,
358730,
},
["[DNT] De-level Keystone"] = {
358754,
360058,
418452,
},
["Channel: Earth Orb (From Ground) [DNT]"] = {
358757,
},
["Destino Estilhaçado"] = {
358758,
388116,
1237188,
},
["Redemoinho Furioso"] = {
358762,
358763,
},
["Voracidade Espumante"] = {
358764,
358765,
},
["Cacetete Atordoante"] = {
358766,
},
["Formar Vulto"] = {
358767,
},
["[DNT] VO Area Trigger"] = {
358768,
},
["Grito Sombrio"] = {
358769,
},
["Amarras do Sofrimento"] = {
358773,
358774,
358775,
358776,
358777,
},
["[DNT] Target Check"] = {
358778,
358779,
358781,
358880,
358881,
451806,
},
["Amarra do Sofrimento"] = {
358780,
358782,
},
["[DNT] Set Keystone Map: The Necrotic Wake"] = {
358790,
},
["Check for Players - 60 Yards"] = {
358792,
},
["Zira, a Dissimulada"] = {
358796,
358797,
358798,
},
["[DNT] Set Keystone Map: Plaguefall"] = {
358808,
},
["[DNT] Set Keystone Map: Mists of Tirna Scithe"] = {
358809,
},
["[DNT] Set Keystone Map: Halls of Atonement"] = {
358810,
},
["[DNT] Set Keystone Map: Spires of Ascension"] = {
358811,
},
["[DNT] Set Keystone Map: Theater of Pain"] = {
358812,
},
["[DNT] Set Keystone Map: De Other Side"] = {
358813,
},
["[DNT] Set Keystone Map: Sanguine Depths"] = {
358814,
},
["[DNT] Create Rack Area Trigger"] = {
358818,
},
["Marcar Missões"] = {
358819,
394351,
412645,
423727,
423729,
427527,
1214772,
1270177,
1301616,
1301623,
1301627,
1309884,
1311819,
},
["Verificar Jogadores - 60 m"] = {
358824,
},
["Cosmetic - Hearts Zzz"] = {
358826,
},
["[DNT] Eye Death"] = {
358838,
},
["[DNT] Ping Heart"] = {
358846,
},
["[DNT] Anvil Visual Stuff"] = {
358849,
359363,
},
["Seguidor: Bento Roriz"] = {
358850,
},
["O Mirante do Olho"] = {
358866,
},
["Picles"] = {
358882,
},
["Osvaldo"] = {
358883,
446465,
1251806,
},
["Sassafrás"] = {
358884,
},
["Goblin"] = {
358885,
},
["Churros"] = {
358887,
},
["Panqueca"] = {
358888,
},
["Panaceia Imperfeita"] = {
358889,
358890,
358891,
},
["Ampola de Sangue de Nurgash"] = {
358901,
},
["[DNT] Generic Door Collision Safety"] = {
358902,
},
["Uma História de Maldraxxus"] = {
358903,
},
["Diário Particular de Denathrius"] = {
358904,
},
["Rolo de Seda"] = {
358905,
},
["Rolo de Teceluz Kyriano"] = {
358906,
},
["Prato de Purianas Maduras"] = {
358907,
},
["Bolo Especial de Kleia"] = {
358908,
},
["Crânio de Demônio"] = {
358909,
},
["Ossos de Mortanis"] = {
358910,
},
["Pedaço de Jade"] = {
358911,
},
["Olho de Valinor"] = {
358912,
},
["Flauta Vulperina"] = {
358913,
},
["Harpa de Marasmius"] = {
358914,
},
["Especiarias Aromáticas"] = {
358915,
},
["Tempero Especial de Myza"] = {
358916,
},
["Espada Equilibrada"] = {
358917,
},
["Réplica Perfeita de Remornia"] = {
358918,
},
["Estabilização do Portão da Morte"] = {
358921,
},
["[DNT] Hammer"] = {
358923,
359060,
359061,
1314195,
},
["[DNT] Encounter Success Sound/Music"] = {
358924,
},
["[DNT] Encounter Fail Sound/Music"] = {
358925,
},
["Vigilância da Guarda dos Filhos da Noite"] = {
358927,
},
["JZB Test - AT - Level 01"] = {
358932,
},
["[DNT] Scene 11 - Conversation"] = {
358942,
},
["Realign Fate"] = {
358944,
},
["JZB Test - AT - Re-direct"] = {
358946,
},
["Retorno ao Pó"] = {
358948,
},
["JZB Test - AT - Level 02"] = {
358949,
},
["JZB Test - AT - Level 03"] = {
358950,
},
["Chaos Bane Visual Low"] = {
358952,
},
["Chaos Bane Visual High"] = {
358953,
},
["Revitalização"] = {
358954,
368910,
397363,
},
["JZB Test - AT - Self Damage"] = {
358955,
},
["JZB Test - AT - Self Damage Trigger"] = {
358956,
},
["Hide [DNT]"] = {
358957,
363702,
395374,
},
["Tendão de Aparição Fátua"] = {
358958,
},
["Penas de Flecha Etéreas"] = {
358959,
},
["Tortura Eterna"] = {
358963,
},
["Onda do Terror"] = {
358971,
358972,
358973,
358994,
358995,
},
["Vento Negro"] = {
358980,
},
["Grito Perverso"] = {
358983,
},
["[DNT] OOC Visual"] = {
358984,
},
["[DPT] Verificação de Sumir"] = {
358987,
},
["JZB Test - AT - Level 04"] = {
359000,
},
["JZB Test - AT - Level 05"] = {
359001,
},
["Dissolução de Forjado a Luz"] = {
359006,
},
["JZB Test - AT - Player Damage"] = {
359008,
},
["Hipogrifo de Val'sharah"] = {
359013,
},
["[DNT] Hexagon Movement 10 - Summon"] = {
359017,
},
["Compasso Aumentado!"] = {
359019,
},
["[DNT] Raid Warning"] = {
359021,
359022,
359023,
359024,
},
["Escudo de Energia Cosmético de Corretor"] = {
359026,
},
["Salto do Companheiro Dragão"] = {
359029,
},
["Motivador de Firim"] = {
359037,
359047,
359055,
359088,
359089,
363057,
363064,
363069,
},
["Estouro Terrestre"] = {
359041,
460449,
1242556,
1242587,
1242588,
},
["JZB Test - Area Trigger Ricochet Object"] = {
359043,
},
["Automa Motivado"] = {
359044,
363085,
},
["Kill Credit - POI (+ Conversation) [DNT]"] = {
359048,
},
["Q01 Conversation"] = {
359049,
375714,
},
["JZB Test - Area Trigger Ricochet - Visual Hit"] = {
359050,
},
["Test Aura - Purple Flame"] = {
359052,
},
["Test Aura - Purple Flame (No Icon)"] = {
359054,
},
["Cheio"] = {
359057,
359071,
359725,
},
["Cancelar Projéteis"] = {
359059,
},
["Legion Timewalking Marker"] = {
359069,
363386,
},
["Surto da Eternidade"] = {
359073,
359077,
359090,
382411,
387839,
431191,
431192,
431238,
431251,
},
["Carapaça Automa Controlada"] = {
359074,
359075,
359737,
359738,
359739,
359740,
},
["Smoke Bomb [DNT]"] = {
359080,
},
["Sinal da Legião"] = {
359082,
},
["[DND] RRR Set My Name - Car A"] = {
359083,
},
["[DND] RRR Set My Name - Car B"] = {
359084,
},
["[DND] RRR Set My Name - Car C"] = {
359085,
},
["[DND] RRR Set My Name - Car D"] = {
359086,
},
["[DND] RRR Set My Name - Car E"] = {
359087,
},
["[PH] Worm Boss Phase"] = {
359094,
},
["Investida Decaída"] = {
359096,
},
["[DNT] Credit: Nu-arak"] = {
359097,
},
["Feitiço de Geração de Cosmético"] = {
359107,
},
["[DNT] Activate GCD"] = {
359115,
391221,
},
["Corretor - Aura de Carregar Caixote"] = {
359120,
},
["[DNT] Kill Credit to Player Only"] = {
359121,
359814,
360359,
440036,
443567,
443797,
443798,
},
["Al'firim"] = {
359125,
},
["Saezurah"] = {
359126,
},
["[DNT] Ping: Automa Console"] = {
359127,
},
["[DNT] Ping: Pari Defended"] = {
359130,
},
["[DNT] Credit: Main Console"] = {
359131,
},
["Kill Credit: Q5 Visit [DNT]"] = {
359133,
},
["Open Window: Black Dragon - Assault Tent [DNT]"] = {
359136,
},
["Contribute: Writ of Construction (1) [DNT]"] = {
359137,
},
["Acariciando"] = {
359138,
375502,
381914,
382575,
383177,
383712,
389154,
438995,
456849,
457673,
457698,
467800,
470334,
473259,
473314,
1213580,
1242794,
1259154,
1260584,
1263138,
1270728,
1276762,
1291365,
1292019,
1313809,
},
["Criptas Cósmicas 1"] = {
359139,
},
["Criptas Cósmicas"] = {
359140,
359141,
359268,
},
["Need: Resource 1 [DNT]"] = {
359142,
},
["Criptas Cósmicas 2"] = {
359143,
},
["Ping Add"] = {
359145,
},
["[DNT] Credit: Pari Defended"] = {
359146,
},
["Fase do Bestiário"] = {
359148,
},
["Sem Autorização"] = {
359149,
},
["[PH] Test: Summon"] = {
359153,
359157,
359161,
359162,
359200,
},
["Vazamento de Alma"] = {
359154,
},
["Choice: Black Dragon - Assault Forge [DNT]"] = {
359155,
},
["Choice: Black Dragon - Assault Barricade [DNT]"] = {
359160,
},
["Etapa do Cenário da Reforçolândia"] = {
359163,
},
["Objective: Ritual [DNT]"] = {
359165,
},
["Escudo do Quebra-cerco"] = {
359166,
},
["Onda Selvagem"] = {
359179,
},
["Summon: Baron Flaka [DNT]"] = {
359186,
},
["Contribute: Tempered Djaradin Steel (5) [DNT]"] = {
359207,
},
["Nuvem de Progenium"] = {
359212,
},
["Ataque à Bastilha de Ruína Dragônica"] = {
359214,
},
["Fileiras do Tormento"] = {
359215,
},
["Lava Circundante"] = {
359216,
359217,
},
["Granadas de Obsidiana"] = {
359218,
},
["Mestre de Cerco Thrasix"] = {
359219,
},
["Explosivo de Obsidiana"] = {
359220,
359221,
},
["Bolstering Visual [DNT]"] = {
359223,
359224,
},
["Open Window: Explorer- Climbing Gear (Dirt) [DNT]"] = {
359225,
},
["Looted Chest [DNT]"] = {
359227,
367344,
},
["Vombate Lumecor"] = {
359229,
},
["Farejador de Cristais Curioso"] = {
359230,
365064,
},
["Vombate Escurecido"] = {
359231,
365065,
},
["Vombate Adornado"] = {
359232,
365068,
},
["Formagma Darjônico"] = {
359234,
},
["Forma de Reivindicação"] = {
359235,
360859,
362610,
368835,
419938,
},
["Forma de Relocação"] = {
359236,
361557,
368950,
},
["Open Window: Blue Dragon - Teleport [DNT]"] = {
359239,
},
["Prisma de Construção"] = {
359240,
},
["Feixe do Receptáculo"] = {
359245,
359254,
},
["Rede de Teleporte de Vigilância"] = {
359246,
},
["Cancelar Revelado"] = {
359255,
359256,
},
["[DNT] Proto Avian Periodic Bird Call - Sound Only"] = {
359259,
},
["Desintegração Concentrada"] = {
359265,
359269,
359270,
1282110,
},
["Criptas Cósmicas 4"] = {
359267,
},
["[DNT] Generic - Wind Channel Omni"] = {
359272,
},
["[DNT] Generic - Wind Missile with Precast"] = {
359273,
},
["[DNT] Generic - Wind Missile with Precast, Drunken"] = {
359274,
},
["Protocervo Ungido"] = {
359276,
},
["Corcel de Zereth Fendido"] = {
359277,
365042,
},
["Corremorte"] = {
359278,
365045,
},
["Grânulo da Gênese"] = {
359281,
},
["[DNT] Kill Credit: Scryer"] = {
359283,
},
["Mochila de Navarro"] = {
359307,
},
["Grade de Protoforma Manifesta"] = {
359314,
},
["Wen Lo, a Margem do Rio"] = {
359317,
},
["Tomo Flutuante"] = {
359318,
},
["Central Circle Area Trigger Test"] = {
359331,
},
["Pillar Hole Area Trigger Test"] = {
359332,
},
["Caçarola de Sopa de Pedra Vazia"] = {
359333,
359340,
364567,
364608,
},
["Seta da Reformação"] = {
359334,
},
["Janela de Construção: Caldeirão de Sopa de Pedra"] = {
359335,
},
["Preparar Caçarola de Sopa de Pedra"] = {
359336,
},
["Estrela de Desconstrução"] = {
359337,
},
["Desconstrução"] = {
359338,
360246,
364971,
365491,
366297,
},
["Contribute Ingredients - Stone Soup (DNT)"] = {
359342,
359924,
359925,
359927,
},
["Sequência de Reconstituição"] = {
359343,
},
["[DND] Dance Crew A - Represent!"] = {
359344,
},
["[DND] Dance Crowd Cheer"] = {
359345,
},
["[DNT] Kodah Conversation"] = {
359351,
},
["[DND] Dance Crew B - Represent!"] = {
359352,
},
["[DND] Dance Crew C - Represent!"] = {
359353,
},
["[DNT] Sound Test - LotP Spell Attachment"] = {
359358,
},
["Impacto do Teto"] = {
359360,
},
["Vespoide Asas-de-bronze"] = {
359364,
365047,
},
["Credit - Animaflow Used  [DNT]"] = {
359365,
},
["Zum"] = {
359366,
365048,
},
["Malvadeza Forjada"] = {
359367,
365049,
},
["[DNT] Send Big Jellyfish Rise Event"] = {
359370,
},
["[DNT] Progenitor Hologram"] = {
359371,
360293,
},
["Rapinante Adaptada à Gorja"] = {
359372,
365051,
},
["Rapinante Ofensiva"] = {
359373,
365052,
},
["Proteção de Negação"] = {
359374,
359375,
359414,
},
["Helicídeo de Bronze"] = {
359376,
365073,
},
["Protótipo de Casulágil Malsucedido"] = {
359377,
365074,
},
["Helicídeo Escarlate"] = {
359378,
365076,
},
["Aurelídeo Cintilante"] = {
359379,
},
["Espreitador das Profundezas"] = {
359380,
},
["Aurelídeo Críptico"] = {
359381,
},
["[DNT] CastReagentSpell"] = {
359382,
},
["Barreira Górjura"] = {
359386,
},
["[DND] Kill Credit: Easy Pass"] = {
359388,
},
["[DND] Kill Credit: Easy Victory"] = {
359389,
},
["[DND] Kill Credit: Medium Pass"] = {
359390,
},
["[DND] Kill Credit: Medium Victory"] = {
359391,
},
["[DND] Kill Credit: Hard Pass"] = {
359392,
},
["[DND] Kill Credit: Hard Victory"] = {
359393,
},
["[DND] Kill Credit: Fail"] = {
359394,
},
["Rastejante da Gênese"] = {
359401,
365055,
},
["Rastejante Taracnídeo"] = {
359402,
365056,
},
["Deslizante Inefável"] = {
359403,
365057,
},
["Mortívago Rebotalho"] = {
359407,
},
["Beijo Divino de Ohn'ahra"] = {
359408,
395644,
},
["Lontruk de Comerciante de Iskaara"] = {
359409,
},
["Área de Negação"] = {
359410,
},
["[DNT] Summon Ambusher"] = {
359411,
396863,
397619,
405873,
1255841,
1256128,
1256220,
1267174,
},
["Bufonídeo Chapeado"] = {
359413,
365058,
},
["Pelagos"] = {
359416,
359417,
365838,
365839,
},
["Aura to check for grouped interact(DNT)"] = {
359418,
},
["[DND] Automa Core"] = {
359419,
},
["Armadilha de Contenção"] = {
359426,
359446,
359447,
359451,
359452,
359717,
360395,
360396,
360615,
365811,
368774,
1218997,
1218998,
1219003,
1219029,
1219031,
},
["Núcleo de Automa"] = {
359427,
359982,
359983,
},
["[DNT] Test Sound Progenitor Bolt"] = {
359428,
},
["[DNT] Ping Clones 2"] = {
359443,
},
["TEST [DNT]"] = {
359444,
},
["credit [DNT]"] = {
359448,
359449,
},
["Vezzeran Teleport [DNT]"] = {
359450,
},
["Dados de Pesquisa Coletados"] = {
359456,
},
["[DNT] Sorceress MC Immunity"] = {
359457,
},
["Alcance Fásico"] = {
359459,
},
["Coletando Dados"] = {
359462,
},
["Máquina de Dança"] = {
359464,
359466,
359468,
359469,
},
["Dispersão Emergente"] = {
359474,
},
["Play IGC: Anduin"] = {
359476,
359477,
367159,
},
["Núcleo da Dominação"] = {
359480,
359481,
359483,
359484,
361110,
},
["[DNT] Generic Primus Image Shader"] = {
359482,
},
["Prototranca Fugueal"] = {
359488,
366046,
366108,
},
["Trituração em Massa de Primeira Flor"] = {
359490,
},
["Prospecção em Massa de Progenium"] = {
359492,
},
["Vínculo Estígio"] = {
359493,
},
["[DNT] Test Sound Progenitor Nova"] = {
359497,
},
["[DNT] Test Sound Progenitor Big Cone"] = {
359498,
},
["[DNT] Test Sound Progenitor Big Bolt"] = {
359499,
},
["[DNT] Wave Event Cover"] = {
359501,
},
["[DNT] Ping Actors"] = {
359504,
359628,
412749,
},
["[DNT] Broker Flare Area Trigger"] = {
359506,
},
["Desmantalizador"] = {
359507,
},
["[DNT] Ping Taelia"] = {
359508,
},
["Anima Cell Spawn Cover [DNT]"] = {
359509,
},
["Elmo da Dominação"] = {
359513,
359591,
359691,
363749,
},
["[DNT] Fight Me"] = {
359516,
},
["[DNT] Ping Darion"] = {
359519,
361406,
361408,
},
["Interferência Estática"] = {
359525,
},
["[DNT] Accept Quest Conversation"] = {
359529,
},
["18º Aniversário do WoW"] = {
359530,
},
["Agravado"] = {
359532,
359533,
},
["Catalisador de Criação"] = {
359534,
368843,
368966,
368967,
368968,
},
["Catalisador de Criação 1"] = {
359535,
},
["Catalisador de Criação 2"] = {
359536,
},
["Batida Impedidora"] = {
359538,
},
["[DNT-TEST] Leg Day"] = {
359540,
},
["[DNT-TEST] Temporary Death Screen Effect"] = {
359541,
},
["[DNT-TEST] Time To Save Friends!"] = {
359542,
},
["Memorizando"] = {
359543,
367488,
},
["Baluarte Imbuído"] = {
359544,
359547,
359567,
},
["Corcel de Zereth Carcinizado"] = {
359545,
},
["Isca de Placodermo Precursor"] = {
359558,
},
["Evocar Arquétipo da Concentração"] = {
359559,
},
["[DNT] First Fragment"] = {
359563,
359564,
359583,
},
["[DNT] Second Fragment"] = {
359568,
359569,
359586,
},
["[DNT] Third Fragment"] = {
359570,
359572,
359588,
},
["Mapa de Patrulha - Opção da Thanator Concluída"] = {
359574,
},
["[DNT] Cancel All Fragments"] = {
359576,
},
["[DNT] Cancel First Fragment"] = {
359577,
},
["[DNT] Cancel Second Fragment"] = {
359578,
},
["[DNT] Cancel Third Fragment"] = {
359579,
},
["Salto da Gorja para a Thanator"] = {
359581,
359582,
},
["JDP - Test - Enchants"] = {
359584,
},
["Inserindo"] = {
359585,
},
["Bicada Sangrenta"] = {
359587,
366075,
},
["[DNT] Ping Librarian"] = {
359589,
359598,
},
["Desresolução"] = {
359590,
359608,
359610,
359686,
359687,
359694,
360375,
364345,
364391,
366365,
368741,
},
["[DNT] Ping Clones in Site Vo"] = {
359594,
},
["[DNT] Add Helm Aura"] = {
359595,
},
["[DNT] Award Kill Credit"] = {
359597,
371645,
405856,
407132,
407140,
407673,
414622,
419847,
421803,
422395,
423524,
465495,
468507,
1213281,
1213775,
1213800,
1225829,
},
["Teleporte para Oribos"] = {
359602,
},
["[DNT] Cancel Helm Override"] = {
359603,
},
["Evocar Eco Ressonante"] = {
359604,
},
["Evocar Núcleo Onipotencial"] = {
359605,
},
["Evocar Geórdio"] = {
359606,
},
["Kill Credit: Destroy Rubble 1 [DNT]"] = {
359611,
},
["Kill Credit: Destroy Rubble 2 [DNT]"] = {
359613,
},
["Ping Worker Automa [DNT]"] = {
359614,
},
["Kill Credit: Destroy Rubble 3 [DNT]"] = {
359615,
},
["[DNT] Progenitor Barrier"] = {
359616,
},
["[DNT] Ping Bolvar"] = {
359619,
359646,
},
["Astutícora Liberta"] = {
359622,
},
["Trombada Definhante"] = {
359629,
361415,
361435,
},
["Console de História"] = {
359636,
},
["[DNT] Summon Bolvar's Memories"] = {
359645,
364702,
364704,
364705,
364706,
364710,
364711,
},
["[DNT] Rana Frightened"] = {
359652,
},
["Barragem de Dispersão"] = {
359653,
359684,
},
["[DNT] Reforge the Helm"] = {
359654,
},
["Égide do Devorador da Tempestade"] = {
359655,
369431,
},
["Ve'nish Flee at Max Level (DNT)"] = {
359656,
},
["Marca do Artesão IV"] = {
359661,
359662,
359663,
359664,
359665,
359666,
},
["[DND] Guardian Pings Automa 01"] = {
359667,
},
["Mordida Enfurecida"] = {
359668,
},
["Marca do Artesão dos Primogênitos"] = {
359669,
359670,
359671,
359672,
359673,
359674,
},
["[DND] Guardian Pings Automa 02"] = {
359675,
373898,
},
["[DNT] Pick Up Package"] = {
359676,
369124,
},
["[DND] Summoner Gossip"] = {
359677,
361494,
363310,
},
["Equipar-se com Feitiço"] = {
359678,
359719,
360131,
},
["Kit de Reforço de Escudos"] = {
359679,
},
["[DND] Awaken Visual"] = {
359680,
},
["Kill Credit: Q5 Door [DNT]"] = {
359695,
},
["Onda de Obliteração"] = {
359698,
359704,
},
["Imbuído em Enigmento"] = {
359699,
},
["Vestígio do Eterno"] = {
359700,
359701,
359702,
359703,
},
["Progenityper"] = {
359705,
},
["{DNT} Cancel Shield Repair Aura"] = {
359707,
},
["[DNT] First Complex"] = {
359709,
},
["Evocar: Gigante Górjuro"] = {
359711,
359712,
},
["Door Shield [DNT]"] = {
359718,
},
["Raio Lumicida"] = {
359720,
360977,
360990,
361298,
361309,
361312,
364231,
364317,
367144,
373760,
},
["[DNT] Cancel Helm of Domination"] = {
359721,
},
["[DNT] Cancel Summoned Giant"] = {
359722,
},
["[DNT] Ping Summoned Giant"] = {
359723,
},
["Ativar Visual de Círculo"] = {
359724,
},
["Montar Kbato"] = {
359726,
359730,
},
["Contrato: Os Iluminados"] = {
359731,
},
["Pisada Enlerdante"] = {
359733,
},
["Impacto de Cratera"] = {
359734,
360010,
},
["Esmagamento Rompedor"] = {
359743,
},
["Vegetação"] = {
359747,
359748,
359945,
},
["Ataque Reverberante"] = {
359749,
359750,
360064,
},
["Energia Divergente"] = {
359752,
359940,
},
["Quest Launch - Ch 6 Breadcrumb Quest Name TBD [DNT] - DEPRECATED"] = {
359753,
},
["Periodic Push - Breadcrumb Name TBD (DNT)"] = {
359754,
},
["[DNT] Damage Reduction"] = {
359757,
359759,
},
["[DNT] Kill Credit to Player"] = {
359758,
466468,
},
["Evocar Arquétipo da Descoberta"] = {
359760,
},
["Posicionando Litonato"] = {
359762,
},
["Kbato Kai"] = {
359763,
},
["Soco de Kbato"] = {
359764,
359765,
},
["Escaravídeo de Pocopoc"] = {
359766,
},
["[DNT] The Prince's Carriage - Clean Up"] = {
359767,
},
["Push Quest 2 [DNT]"] = {
359769,
},
["Escavação Voraz"] = {
359770,
359777,
364893,
366399,
},
["Caçada nas Galerias Ferais"] = {
359772,
},
["[DNT] Ping Wave Controller"] = {
359773,
365507,
},
["[DNT] Ongoing Wave"] = {
359774,
365508,
366169,
407180,
},
["[DNT] Wave 2 Complete"] = {
359775,
365512,
473500,
},
["[DNT] Wave 4 Complete"] = {
359776,
365514,
473516,
},
["Poeira de Efêmera"] = {
359778,
360104,
360106,
},
["[DNT] The Nathrezim - Mal'Ganis Fight Trigger"] = {
359780,
},
["[DNT] Warning Aura B"] = {
359782,
},
["[DNT] Ping Wave Controller- Wave Complete"] = {
359783,
},
["[DNT] Mal'Ganis Defeat - Force Cast"] = {
359784,
},
["Contrato: Corretores Iluminados"] = {
359786,
},
["[DNT] Warning Aura A"] = {
359787,
},
["Hidrólico Médio a Baixo"] = {
359788,
},
["Hidrólico Baixo a Médio"] = {
359789,
},
["Hidrólico Médio a Alto"] = {
359790,
},
["Núcleo Imbuído"] = {
359792,
359800,
359803,
360027,
},
["Sementinos Esvoaçantes"] = {
359793,
361361,
},
["Hidrólico Alto a Médio"] = {
359795,
},
["Hidrólico Baixo a Alto"] = {
359796,
},
["Quest Launch - Ch 7 Breadcrumb Quest  \"Our Only Hope\" (MDE)"] = {
359798,
},
["Periodic Push - Breadcrumb Name \"Our Only Hope\""] = {
359799,
},
["Hidrólico Alto a Baixo"] = {
359802,
},
["Murxstrasza"] = {
359805,
},
["[DNT] Second Complex"] = {
359806,
},
["[DNT] Third Complex"] = {
359807,
},
["[DNT] Dust Aura Trigger"] = {
359808,
},
["Correntes da Opressão"] = {
359809,
359811,
362631,
434691,
434710,
434712,
440310,
},
["[DND] Ride Vehicle"] = {
359810,
363302,
},
["Evocar Vombate Escavador"] = {
359813,
},
["Aura Ameaçadora"] = {
359815,
364874,
},
["Voo Onírico"] = {
359816,
362361,
362362,
363502,
},
["Pendentes"] = {
359817,
359842,
359857,
359872,
},
["Vegetação Progenitora"] = {
359822,
362574,
364363,
},
["Cosmetic - State Dead (Animation Kit)"] = {
359824,
},
["Desvelar-se"] = {
359825,
359827,
359840,
359864,
359865,
359885,
359887,
360401,
360402,
360546,
},
["Controlando o Robô Progenitor"] = {
359826,
},
["Progenitor Bot Area Trigger - Damage"] = {
359830,
},
["Taracnídeo de Pocopoc"] = {
359831,
},
["9.2 Carregar Orbe"] = {
359832,
},
["Sair do Robô Progenitor (Teleporte)"] = {
359833,
},
["Sair do Robô Progenitor (Sem Teleporte)"] = {
359834,
},
["Builder Charge [DNT]"] = {
359835,
},
["Helicídeo de Pocopoc"] = {
359836,
},
["Credit - Fractal Formation A Examined  [DNT]"] = {
359837,
},
["Signo Kyriano"] = {
359839,
},
["9.2 Usar Orbe"] = {
359841,
},
["Tece-sonhos Emaranhado"] = {
359843,
},
["[DND] Summon Guardian"] = {
359848,
},
["Todas as Colunas - Cima"] = {
359849,
},
["Cosmetic - State Dead (Animation Kit) JIRO"] = {
359850,
},
["Arma Improvisada"] = {
359851,
359852,
},
["Todas as Colunas - Meio"] = {
359853,
},
["Todas as Colunas - Baixo"] = {
359854,
},
["Drakks"] = {
359855,
},
["Arremesso de \"Arma\""] = {
359859,
359860,
},
["Evocar Arquétipo do Movimento"] = {
359863,
},
["Vombate de Pocopoc"] = {
359866,
},
["Poção de Cura Cósmica"] = {
359867,
359870,
},
["Floreio Avassalador"] = {
359871,
359873,
364144,
},
["Fingir de Morto Permanente (Sleep Anim Kit + Stun) (No Movement)"] = {
359877,
},
["Geoelemental do Pocopoc"] = {
359878,
},
["Arremessar Robô"] = {
359880,
359886,
},
["9.2 Carregar Robô"] = {
359884,
},
["Runa Vantus: Sepulcro dos Primogênitos"] = {
359889,
359890,
},
["Runa Vantus: Sistema de Defesa do Progenitor"] = {
359892,
359893,
},
["Evocar Arquétipo da Animação"] = {
359898,
},
["Colisão de Coluna"] = {
359899,
359900,
369387,
369388,
},
["Mandíbulas de Buraco de Minhoca"] = {
359908,
359913,
},
["Anima Cell A Summon [DNT]"] = {
359912,
},
["Anima Cell B Summon [DNT]"] = {
359914,
},
["Anima Cell C Summon [DNT]"] = {
359915,
},
["Anima Cell D Summon [DNT]"] = {
359916,
},
["Kill Credit: Q6 Console 1 [DNT]"] = {
359918,
},
["Kill Credit: Q6 Console 2 [DNT]"] = {
359919,
},
["Kill Credit: Q6 Console 3 [DNT]"] = {
359920,
},
["Kill Credit: Q6 Console 4 [DNT]"] = {
359921,
},
["Kill Credit: Q6 Console 5 [DNT]"] = {
359922,
},
["Enviar Ping a Emeni"] = {
359926,
},
["In Area"] = {
359928,
},
["Dispensar Códice de Conhecimento"] = {
359931,
},
["[PH] Color Picker"] = {
359935,
},
["Alma de Galinha"] = {
359938,
359939,
},
["Manto Refrator"] = {
359942,
},
["Revelar a Verdade"] = {
359944,
},
["Incêndio de Feixe Duplo"] = {
359946,
},
["Feixes Duplos"] = {
359947,
361890,
},
["Ira de Automa"] = {
359948,
},
["Evocar: Anelídeo"] = {
359952,
},
["Nham"] = {
359953,
},
["[DNT] Damage Self"] = {
359954,
},
["``[DNT] Damage"] = {
359955,
},
["[DNT] Ping Wave Controller - Quest Accept"] = {
359957,
},
["Garras Sorvedoras"] = {
359960,
359964,
362714,
366549,
366550,
366553,
},
["Veias Abertas"] = {
359963,
366551,
},
["Alma de Lontra"] = {
359968,
},
["Alma de Gato"] = {
359974,
},
["Gorja da Fenda"] = {
359975,
359976,
},
["Amassando Tudo"] = {
359977,
},
["Dismiss Core Bot (DNT)"] = {
359984,
},
["Impacto Efêmero"] = {
359985,
359986,
360023,
360024,
360029,
360094,
360129,
360130,
},
["Cascata de Protoforma"] = {
359987,
363018,
364652,
368853,
},
["Evocar: Chumaço de Poeira"] = {
359993,
359994,
},
["[DND] Ride Customizer Vehicle"] = {
359995,
},
["[DND] Ping Customizer Vehicle for Indirect Ride"] = {
359997,
},
["[PH] Override Spells"] = {
360002,
},
["Rolamento de Contenção"] = {
360005,
360011,
360368,
360383,
360387,
},
["Nuvem de Carniça"] = {
360006,
360008,
360012,
360015,
360017,
360181,
360182,
360189,
360386,
366573,
366574,
366575,
366578,
368033,
368063,
},
["Núcleo de Automa Regulado Magicamente"] = {
360007,
360072,
360073,
360074,
},
["Céus Familiares"] = {
360009,
366646,
},
["Prototrama Cósmica"] = {
360013,
360045,
361020,
361394,
},
["Infusão: Purificação de Cadáver"] = {
360014,
360046,
360065,
360942,
360943,
},
["Pedra Harmonizadora Álica"] = {
360016,
},
["[DND] Leave Vehicle Customizer"] = {
360018,
},
["[DND] Ping Pocopoc to Leave Customizer Vehicle"] = {
360019,
},
["Identidade Escolhida"] = {
360022,
384590,
403617,
1253989,
1253991,
1253992,
},
["Área Efêmera"] = {
360025,
},
["Enviar Ping a Saezurah"] = {
360026,
},
["Em busca do Baú dos Traidores"] = {
360030,
},
["Chumaço de Poeira"] = {
360031,
},
["Cancelar Evocação: Chumaço de Poeira"] = {
360032,
360034,
},
["[DND] Aggressive Coroutines Activated"] = {
360033,
},
["[DNT] Ping Summoned Bunny"] = {
360035,
},
["Enviar Ping a Peligos"] = {
360036,
},
["Fiery Death [DNT]"] = {
360038,
},
["Evocar Protetor"] = {
360039,
360040,
366546,
},
["Evocar Assolador"] = {
360041,
360042,
},
["Evocar Reparador"] = {
360043,
360044,
},
["Corrotinas Agressivas Ativadas"] = {
360048,
},
["Crescimento Explosivo"] = {
360049,
364344,
364347,
440120,
440121,
440122,
},
["Throw Explosive [DEPRECATED]"] = {
360051,
360052,
},
["Seta Agrilhoada"] = {
360059,
365353,
1243573,
},
["[DNT] Ping Kyrian"] = {
360060,
},
["[DNT] Cancel All the Things"] = {
360061,
361281,
},
["[DND] Core as Vehicle Mount - Passenger Visual"] = {
360062,
},
["Rolamento de Pocopoc"] = {
360063,
365521,
},
["Perturbado pela Gorja"] = {
360066,
360294,
361471,
364982,
},
["Biting Cold [DNT]"] = {
360068,
},
["Carnage [DNT]"] = {
360071,
},
["Detonação Magicamente Regulada"] = {
360075,
},
["Impacto Avassalador"] = {
360076,
360161,
360165,
360172,
360206,
360209,
},
["Evocar Pocopoc"] = {
360078,
362639,
},
["[DNT] Tank Combo"] = {
360079,
406221,
},
["[DNT] Dust Bunny Summoned Text"] = {
360085,
},
["Calibragens do Oblívio"] = {
360087,
360091,
360099,
360116,
360309,
360310,
},
["Extensões de Vela Puro-ar"] = {
360088,
360367,
360975,
},
["Enjoo Dimensional"] = {
360098,
},
["Receptáculo"] = {
360100,
411422,
},
["Núcleo Misterioso"] = {
360103,
},
["Dispensa de Núcleo de Automa"] = {
360105,
},
["Fenda Efêmera"] = {
360113,
360114,
361002,
367838,
},
["Máquina de Intervalo do Oblívio A"] = {
360117,
},
["[DNT] Grant Keystone (Timeworn)"] = {
360118,
1255960,
},
["[DND] [Gossip] Catch a Ride"] = {
360119,
},
["Escolher Reparador"] = {
360120,
},
["Escolher Assolador"] = {
360121,
},
["Escolher Protetor"] = {
360122,
},
["Estandarte Atormentado dos Oportunos"] = {
360123,
360124,
},
["Matriz de Gênese Errática"] = {
360126,
360370,
361287,
},
["School Absorb Test"] = {
360128,
},
["[DND] Mountable Automa Core"] = {
360132,
},
["Prototranca Tocatiana"] = {
360133,
},
["Máquina de Intervalo do Oblívio B"] = {
360136,
},
["Máquina de Intervalo do Oblívio C"] = {
360137,
},
["Peso da Criação"] = {
360138,
},
["Máquina de Intervalo do Oblívio D"] = {
360139,
},
["Máquina de Intervalo do Oblívio E"] = {
360140,
},
["Máquina de Intervalo do Oblívio F"] = {
360141,
},
["Sacrifício Forçado"] = {
360143,
360147,
},
["Fardo da Criação"] = {
360144,
},
["Trepidação Temível"] = {
360145,
360146,
366633,
366634,
},
["Medo Explosivo"] = {
360148,
360212,
366474,
366475,
366635,
},
["Sacrifício"] = {
360149,
399299,
},
["Aura de Jaulas Depravadas"] = {
360152,
},
["Chest Unlocked"] = {
360153,
364401,
365290,
370679,
},
["Grânulo Instável"] = {
360159,
362601,
362622,
362623,
362932,
364485,
366027,
366708,
366714,
},
["Inversão de Densidade"] = {
360160,
360169,
360170,
360424,
},
["Resolução Dividida"] = {
360162,
360256,
360257,
},
["Asas Cintilantes"] = {
360184,
},
["Sobrecarga Cósmica"] = {
360185,
1239578,
1239579,
1239582,
},
["Insaciável"] = {
360193,
446788,
446794,
446837,
1252863,
1252865,
},
["Prototranca Glissandiana"] = {
360196,
360197,
365273,
},
["Unlock"] = {
360198,
364397,
364411,
},
["Pico da Criação"] = {
360201,
360202,
360203,
360224,
},
["Desvelar Forma"] = {
360210,
360211,
360217,
360219,
360220,
360221,
360222,
360225,
360226,
360230,
360805,
360938,
360939,
360940,
360941,
360993,
361026,
361518,
362890,
362900,
},
["Moldagem"] = {
360227,
362005,
366628,
},
["Seta Cósmica"] = {
360228,
366387,
366685,
470222,
1281764,
1286241,
},
["Salto da Rainha Invernal"] = {
360231,
},
["Resolução Dividida Concluída"] = {
360236,
},
["Forma Colapsada"] = {
360240,
},
["Sonhos Perturbadores"] = {
360241,
360262,
},
["Salto do Prócer"] = {
360243,
360550,
370047,
},
["Salto da Arconte"] = {
360245,
360544,
370048,
},
["Repulsão de Automa"] = {
360247,
},
["[DND] Stats Increased"] = {
360248,
364142,
},
["[DND] Stats Increased 1"] = {
360251,
},
["[DND] Stats Increased 2"] = {
360252,
},
["[DND] Stats Increased 3"] = {
360253,
},
["Interior Locus Formulation Visual (DNT)"] = {
360254,
},
["Teleport to Platform 0 (DNT)"] = {
360255,
364014,
},
["Seta Melancólica"] = {
360259,
361251,
},
["[DNT] Automa Explosion"] = {
360263,
},
["Pilar de Confluência"] = {
360264,
360266,
360278,
360297,
},
["Maldição Letárgica"] = {
360265,
457149,
},
["[DNT] Defective"] = {
360267,
},
["Sobrecarga de Automa"] = {
360268,
360280,
},
["Obliteração Canalizada"] = {
360270,
360271,
360272,
360273,
},
["Runa de Danação"] = {
360279,
360281,
360282,
360336,
},
["[DNT] AIcast Summon Ambusher"] = {
360285,
},
["Teleport to Vessel Chamber (DNT)"] = {
360290,
},
["Credit - Vessel Obtained [DNT]"] = {
360291,
},
["[DNT] Sequence Started"] = {
360296,
},
["Teleport to Firim's Cave [DNT]"] = {
360298,
},
["[DND] Gossip - Pet to Dismount"] = {
360299,
},
["Enxame de Decomposição"] = {
360300,
360302,
},
["Definir Layout do Andar P1"] = {
360301,
},
["Enxame de Trevas"] = {
360303,
360304,
},
["Redefinir Árvore de Talentos"] = {
360305,
},
["Phase 3 Setup"] = {
360311,
},
["[DNT] Unending Hunger Trigger Check"] = {
360314,
360315,
},
["Pedra de Essência de Devorador"] = {
360317,
360980,
360984,
368212,
},
["Polimento de Armadura Reforçante"] = {
360318,
361118,
},
["Sentinela de Supressão"] = {
360320,
},
["Início da Sequência"] = {
360321,
360330,
360341,
360343,
360344,
360345,
360346,
360347,
},
["Potencialização Cósmica"] = {
360322,
361490,
370772,
},
["[DNT] Visible Invisibility Aura"] = {
360331,
},
["Núcleo Instável"] = {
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
["Erupção Cósmica"] = {
360335,
365882,
},
["Mod de Velocidade de Montaria: Montaria Voadora/Aquática Lendária"] = {
360339,
},
["Muco Grudento"] = {
360340,
362897,
362899,
401205,
},
["Manter Evocação: Nadjia, a Lâmina da Névoa"] = {
360342,
},
["Enxurrada de Reprocessadores"] = {
360349,
360352,
360510,
},
["Visual Effect"] = {
360350,
375645,
},
["Proteção da Concha"] = {
360351,
361447,
},
["Ritual de Osseína"] = {
360354,
},
["Entrada de Portal"] = {
360358,
385074,
},
["Repulsor de Porta"] = {
360363,
},
["Luz de Buraco"] = {
360364,
},
["[DNT] Site Vo Lock Visual"] = {
360369,
},
["Açoite de Dominação"] = {
360372,
},
["Harmonização Profana"] = {
360373,
360379,
364540,
364541,
367290,
367874,
369078,
},
["Toque Dominador"] = {
360382,
360430,
},
["WIDGET WORKSHOP Dummy Aura - (ADC)"] = {
360385,
},
["Mod de Velocidade de Montaria: Montaria Voadora/Aquática Épica"] = {
360388,
},
["Evocar Arquétipo da Serenidade"] = {
360389,
},
["Mod de Velocidade de Montaria: Montaria Voadora/Aquática Padrão"] = {
360390,
},
["[DNT] Summon Al'dalil"] = {
360392,
},
["[DNT] Summon Al'dalil and Rana"] = {
360393,
},
["[DNT] Summon Rana"] = {
360394,
},
["Vazio Desmoronante"] = {
360405,
360411,
366078,
},
["Queda Letal"] = {
360406,
},
["Ejeção do Núcleo"] = {
360410,
360413,
},
["Impacto Pneumático"] = {
360414,
},
["Sem Defesa"] = {
360415,
},
["Infiltração de Pavor"] = {
360417,
360717,
366490,
},
["Estilhaçar Mente"] = {
360420,
362202,
},
["[DNT] Skolex Beauty Stuff"] = {
360422,
},
["Solo Profano"] = {
360425,
374271,
},
["Tour Particular"] = {
360426,
360434,
360435,
},
["Evocar Vombate"] = {
360427,
},
["Kill Credit: Q4 Wave Start [DNT]"] = {
360436,
},
["Q4 Wave Start Backup [DNT]"] = {
360437,
},
["Q4 Wave 1 Conversation [DNT]"] = {
360438,
},
["Q4 Wave 2 Conversation [DNT]"] = {
360439,
},
["Q4 Wave 3 Conversation [DNT]"] = {
360440,
},
["Q4 Wave 4 Conversation [DNT]"] = {
360441,
},
["Kill Credit: Q4 Wave Complete [DNT]"] = {
360442,
},
["10.0 Dragon Companion - Racing Minigame - Race Start Gate"] = {
360443,
},
["Mortismóvel"] = {
360454,
360463,
360477,
360488,
},
["Respeitando Jani"] = {
360455,
},
["Alma de Saurídeo"] = {
360456,
},
["Anim Replacement - Walk ->Walk Backwards - Flip (MDE)"] = {
360460,
},
["CANCEL - Anim Replacement - Walk ->Walk Backwards - Flip (MDE)"] = {
360461,
},
["Soltar Núcleo Instável"] = {
360462,
},
["Sementes Mágicas"] = {
360464,
},
["Arremessar Núcleo Instável"] = {
360465,
360469,
367630,
},
["Rastreador da Vida de Azeroth"] = {
360467,
},
["[DNT] Combo Breaker"] = {
360474,
},
["[DNT] Permanent Feign Death (NO Stun, Untrackable, Immune) - Conditioned Anim Visual"] = {
360487,
},
["Ativar Visibilidade de Azeroth"] = {
360507,
},
["Protomalha Espinhenta"] = {
360508,
},
["Espetos de Protomalha"] = {
360509,
},
["Tendões Acelerantes"] = {
360511,
},
["Exomuco Evoluído"] = {
360514,
},
["Apaziguando"] = {
360517,
439542,
446143,
467140,
1233868,
},
["Mapa de Patrulha: Terras Sombrias"] = {
360518,
},
["[DNT] Abort Conversation"] = {
360519,
360642,
},
["Q4: Kill Credit Backup [DNT]"] = {
360520,
},
["Aura Test (DNT)"] = {
360522,
},
["Q4 Wave End Conversation [DNT]"] = {
360526,
},
["Água Cósmica"] = {
360527,
},
["Mapa de Patrulha das Ilhas Partidas"] = {
360532,
},
["Melee Replacement Aura"] = {
360533,
},
["Porrete do Carcereiro"] = {
360535,
},
["Proteção Estígia"] = {
360536,
},
["Expulsão Ruinosa"] = {
360538,
},
["Marca do Runicervo do Crepúsculo"] = {
360539,
360541,
},
["Marca do Deimorcego Espreitador Noturno"] = {
360542,
360543,
},
["Marca da Mariposa-de-ardena Cintilante"] = {
360545,
360547,
360554,
},
["Marca do Corvo Noturnala"] = {
360548,
},
["Trombeta da Ruína"] = {
360551,
360557,
},
["[DNT] Start Quest 03 Accept Convo"] = {
360552,
},
["Test Spell [DNT]"] = {
360553,
387726,
},
["[DNT] AIcast Start Q03 Accept Convo"] = {
360555,
},
["Trub'ul"] = {
360567,
},
["Garra Definhante"] = {
360568,
360570,
360576,
},
["Forma Desestabilizada"] = {
360573,
},
["Modelar"] = {
360574,
360575,
361587,
},
["Mapa de Patrulha: Draenor"] = {
360578,
},
["Mapa de Patrulha: Pandária"] = {
360579,
},
["Mapa de Patrulha: Cataclismo"] = {
360581,
},
["Mapa de Patrulha: Nortúndria"] = {
360582,
},
["Mapa de Patrulha: Terralém"] = {
360583,
},
["Campo de Dessecação"] = {
360586,
360587,
360588,
360621,
360624,
360626,
},
["Spectral Feline"] = {
360592,
},
["Mapa de Patrulha: Kul Tiraz e Zandalar"] = {
360593,
},
["[DNT] Injured Wombat Conditioned Anim Visual"] = {
360594,
},
["Materium Fragmentado"] = {
360595,
},
["Mapa de Patrulha: Kalimdor"] = {
360598,
},
["Mapa de Patrulha: Reinos do Leste"] = {
360599,
},
["[DNT] Cancel SQ03 Convos"] = {
360605,
},
["Portal Infernal"] = {
360607,
},
["Cosméticos de Invasão da Legião"] = {
360611,
},
["Interação com a Forja de Firim"] = {
360614,
},
["Montar Guarda"] = {
360616,
},
["Estratagema de Localização Remanescente"] = {
360617,
366766,
},
["Entalhar Detalhes"] = {
360619,
},
["Arma do Prócer"] = {
360620,
},
["Periódico do Comandante Imortal"] = {
360622,
},
["Sentinela Pré-fabricada"] = {
360623,
360651,
360658,
360840,
360846,
360848,
360849,
360870,
360871,
},
["[DNT] Pick Up & Carry Orb"] = {
360627,
},
["Toque Mortal do Entalhador de Runas"] = {
360636,
360687,
360688,
360698,
360700,
360877,
366893,
},
["Immortal Commander Summon Demons"] = {
360637,
},
["[DNT-TEST] Happy Balloon Day!"] = {
360639,
},
["[DNT] Summon Mount Set Training"] = {
360641,
},
["Alinhamento"] = {
360645,
372769,
377620,
377636,
1232100,
1232101,
1232102,
1232132,
},
["Reconfigurar"] = {
360649,
360650,
360887,
},
["Mapa de Patrulha: Opção de Campos de Batalha Concluída"] = {
360652,
},
["Cena: Orgulho"] = {
360653,
},
["Drone de Defesa do Ponto"] = {
360654,
360655,
360682,
},
["Materium Volátil"] = {
360656,
360657,
360683,
365315,
368381,
},
["Threads of Fate: Battlegrounds Quest [DNT]"] = {
360660,
},
["Dominação Imprudente"] = {
360661,
360675,
360681,
},
["Kill Credit: Glittering Nest Material"] = {
360663,
},
["Kill Credit: Forgotten Feather"] = {
360664,
},
["Kill Credit: Lost Memento"] = {
360665,
},
["Kill Credit: Dislodged Nest"] = {
360666,
},
["Kill Credit: Anima Laden Egg"] = {
360667,
},
["Kill Credit: Spectral Bound Chest"] = {
360668,
},
["Kill Credit: Displaced Relic"] = {
360669,
},
["Kill Credit: Jeweled Heart of Ezekiel"] = {
360670,
},
["Kill Credit: Infested Vestige"] = {
360671,
},
["Kill Credit: Offering Box"] = {
360672,
},
["Lembretes Calcinantes"] = {
360673,
360679,
},
["Lembrete Calcinante"] = {
360676,
},
["Chamas Fugazes"] = {
360677,
},
["Botas do Aprendiz de Visgomante"] = {
360685,
360686,
},
["Influência da Dominação"] = {
360689,
},
["Evocar Arquétipo da Multiplicidade"] = {
360691,
},
["Coice de Cavalo da Gorja"] = {
360692,
},
["Fortalecer Vontade"] = {
360694,
360696,
},
["Imune a Enfeitiçamento"] = {
360695,
},
["Proteção da Arconte"] = {
360699,
360847,
360853,
360886,
},
["[DNT] Void Zone - Player Control Aura"] = {
360701,
},
["Fendaletal"] = {
360702,
360703,
360704,
360705,
360706,
360742,
},
["Quatro Pilhas de Fendaletal"] = {
360714,
},
["[DNT] Fishing AI Cast"] = {
360718,
},
["Infusão Instável"] = {
360719,
360740,
443273,
443274,
446246,
450362,
450389,
450397,
},
["Consumição Cósmica"] = {
360721,
},
["Gerar Mão"] = {
360729,
360774,
361239,
},
["[DNT] Receive Lure"] = {
360745,
},
["[DNT] Receive Lure no Mats"] = {
360746,
},
["Desmontar de Kbato"] = {
360747,
},
["Isca Aurelídea"] = {
360750,
368790,
369848,
369849,
},
["[DNT] Ping Conversation"] = {
360756,
360757,
},
["Alma Sem Peso"] = {
360758,
},
["Três Pilhas de Fendaletal"] = {
360761,
},
["Duas Pilhas de Fendaletal"] = {
360762,
},
["Uma Pilha de Fendaletal"] = {
360763,
},
["Expelir Essência"] = {
360767,
},
["[DNT] Conversation Delay"] = {
360768,
360769,
366851,
378923,
443806,
},
["Explosão de Deriva Mortal"] = {
360770,
360771,
},
["[DNT] RTC"] = {
360772,
361956,
362439,
399691,
},
["Portal de Firim"] = {
360777,
362325,
362367,
362368,
362369,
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
["Cast Visual"] = {
360779,
},
["Golpe Humilhante"] = {
360780,
},
["Progenitor Power [DNT]"] = {
360781,
},
["Bloodthorn Infection [DNT]"] = {
360782,
360987,
360989,
},
["Progenitor Power Bar Empty [DNT]"] = {
360783,
},
["Cancel Aura Stacks - Progenitor Power (DNT)"] = {
360784,
},
["Cancel Aura Stacks - Progenitor Power - 20 (DNT)"] = {
360785,
},
["Kill Credit: Sigil Stone"] = {
360786,
},
["Add Aura Stacks - Progenitor Power (DNT)"] = {
360787,
},
["Add Aura Stacks - Progenitor Power + 5 (DNT)"] = {
360788,
},
["Instabilidade Cósmica"] = {
360790,
365383,
365989,
},
["Chamado da Ascensão"] = {
360791,
360792,
360793,
360794,
360795,
360796,
360797,
360798,
360838,
361066,
362277,
},
["Evocar Arquétipo da Metamorfose"] = {
360800,
},
["Voo para a Fortaleza da Perdição"] = {
360802,
360807,
},
["Voo para Desmotaeron"] = {
360803,
360809,
},
["Dar Sinal às Forças da Invasão"] = {
360812,
},
["Manifesta Automa de Aquisição"] = {
360813,
360815,
},
["Sintetizar"] = {
360814,
363032,
363033,
363068,
363130,
363305,
363564,
369789,
},
["Manifestar Automa Detalhador"] = {
360816,
360817,
360818,
},
["Evocar Comandante Imortal"] = {
360820,
360821,
},
["Aura de Vínculo A do Sinalizador"] = {
360822,
},
["Naturalizar"] = {
360823,
},
["Summon Koh Shira [DNT]"] = {
360825,
},
["Escamas Virulentas"] = {
360827,
360828,
1245013,
1289618,
},
["Condutor do Raio Tigre Crepitante"] = {
360832,
},
["Cancel Dancing Shoes [DNT]"] = {
360833,
},
["Summon the Koh Jiro [DNT]"] = {
360834,
},
["Muco Duradouro"] = {
360835,
},
["Summon Koh Riva [DNT]"] = {
360836,
},
["Summon Koh Tissa [DNT]"] = {
360837,
},
["Complete: Event (Perk) [DNT]"] = {
360839,
},
["Kill Credit: Perk 19 Toast [DNT]"] = {
360841,
},
["Kill Credit: Perk 17 Toast [DNT]"] = {
360844,
},
["Proteção do Bastião"] = {
360845,
361067,
361299,
},
["Surra Odiosa"] = {
360856,
},
["Frenesi de Batalha"] = {
360857,
},
["Sofrimento Potencializado"] = {
360862,
},
["Amealhar Sofrimento"] = {
360863,
},
["Phase Slide"] = {
360865,
},
["Slide"] = {
360866,
},
["Requisição de Grade de Protoforma"] = {
360867,
},
["Requisitado"] = {
360869,
},
["Varinha Gélida"] = {
360872,
},
["Esmagamento Giratório"] = {
360875,
},
["Destruição Iminente"] = {
360876,
370781,
411055,
459537,
459574,
},
["Redução de Materiais"] = {
360878,
},
["Defesas Ancientes"] = {
360879,
},
["Marca do Deimorcego Régio"] = {
360880,
360881,
},
["Marca do Corvo Quiroscuro"] = {
360882,
360883,
},
["Marca do Runicervo da Meia-noite"] = {
360885,
360895,
},
["Halo da Criação"] = {
360891,
},
["Marca da Mariposa-de-ardena Zibelina"] = {
360899,
360900,
},
["Impacto Refratado"] = {
360906,
366691,
366692,
366693,
},
["Disfarce de Senhor do Medo"] = {
360911,
},
["Crescendal Emprestado"] = {
360916,
365387,
365390,
365397,
365404,
365414,
},
["I Can Drain This Animate [DNT]"] = {
360925,
},
["Pegando Adejante do Vale"] = {
360926,
},
["Usar Rede Feéria"] = {
360936,
},
["Mariposa Chamejante"] = {
360937,
},
["Sobrecarga de Catalisador de Criação"] = {
360945,
367170,
},
["Aura das 7 Runas Douradas"] = {
360946,
},
["Ataque Imprudente"] = {
360947,
360948,
},
["Visão Potencializada"] = {
360949,
},
["Draco do Planalto"] = {
360954,
},
["Pacto Bestial"] = {
360955,
},
["Bombardeio Cambaleante"] = {
360956,
360959,
360960,
360963,
360964,
360981,
360982,
360983,
360985,
361018,
361863,
361881,
361882,
364289,
367882,
},
["Local Reconhecido"] = {
360962,
},
["Ponta de Lança"] = {
360966,
360972,
378957,
389881,
459690,
1221386,
},
["Esquadrinhamento de Relíquia"] = {
360976,
},
["Evocar Arquétipo da Predação"] = {
360986,
},
["Q9 Conversation [DNT]"] = {
360997,
},
["Liberação de Efêmera"] = {
361004,
},
["Removedor de Fruta"] = {
361005,
361006,
361007,
361008,
361009,
361046,
},
["Destruição Forçada"] = {
361011,
361012,
},
["Teleporte de Saguão"] = {
361013,
},
["Cobertura de Frutas"] = {
361014,
377442,
},
["Vínculo da Runa de Danação"] = {
361015,
},
["Sentinela de Agressão"] = {
361016,
},
["Detectar Poder"] = {
361021,
361022,
},
["Emboscada Rutilante"] = {
361023,
},
["Lâmina do Ladrão"] = {
361024,
},
["Assassinato Rutilante"] = {
361042,
363124,
},
["Cosmetic - Progenitor Beam Channel (DNT)"] = {
361050,
},
["Impacto de Energia Progenitora"] = {
361051,
},
["Fim de Jogo!"] = {
361054,
},
["Evocar Elemental de Algas"] = {
361070,
361087,
},
["Cavalgar Nemanuro Acelerado"] = {
361071,
361072,
361173,
361174,
},
["Pulo nas Alturas"] = {
361073,
},
["Evocar Fera-do-rio"] = {
361075,
},
["Evocar Hidra"] = {
361076,
},
["Evocar Lesma"] = {
361077,
361541,
361543,
367438,
412330,
},
["Evocar Tremespinha"] = {
361079,
},
["Pulo Distante"] = {
361080,
},
["Análise da Fenda"] = {
361081,
},
["Tibum"] = {
361082,
},
["Queda de Rã"] = {
361084,
361086,
},
["Estandarte Criptografado dos Oportunos"] = {
361085,
},
["Aceleração da Hiperluz"] = {
361088,
367222,
},
["Lembrança: Livre Arbítrio 01"] = {
361089,
},
["Estandarte Amortalhado dos Oportunos"] = {
361090,
},
["PH - Banner of the Opportune"] = {
361091,
},
["Lembrança: Livre Arbítrio 02"] = {
361092,
},
["Lembrança: Livre Arbítrio 03"] = {
361093,
},
["Redefinir TODO o Histórico de Redenção de Pacto"] = {
361094,
},
["Pilar de Confluência Potencializado"] = {
361097,
361099,
361100,
361101,
361109,
361121,
361122,
},
["Língua Pegajosa"] = {
361124,
361159,
},
["Evocar Tremespinhas"] = {
361125,
},
["Credit - Progenitor Power Bar Filled  [DNT]"] = {
361130,
},
["Lembrança: Vontade Livre"] = {
361133,
361134,
361674,
364767,
365302,
},
["Vórtice de Ar"] = {
361148,
},
["Rolagem Inicial e Final"] = {
361153,
},
["[DNT] KC: Channel Rift"] = {
361154,
},
["Evocar Arquétipo da Sobrevivência"] = {
361157,
},
["[DNT] Accept Quest QID64778"] = {
361161,
},
["Veículo"] = {
361163,
361984,
361985,
363315,
369094,
377171,
383367,
383743,
392590,
401565,
401639,
441276,
462520,
1237910,
},
["Retornar ao Ponto Alto"] = {
361164,
},
["Beholder Commander Periodic"] = {
361166,
},
["Evocar Demônios do Comandante Observador"] = {
361167,
},
["Evocar Lançador Eredar"] = {
361168,
},
["Calamidade Controlada"] = {
361169,
361188,
361201,
},
["Seta de Flamavil"] = {
361170,
},
["Chamar Bufonídeo Saltador"] = {
361171,
},
["Evocar Lutador Eredar"] = {
361172,
},
["Anims: Desvio Aéreo"] = {
361177,
},
["Retorno em Massa"] = {
361178,
461528,
},
["Observar Fraqueza"] = {
361180,
},
["Empunhando"] = {
361181,
},
["Not Enough Energy"] = {
361182,
},
["Mal'Ganis"] = {
361185,
},
["Kin'tessa"] = {
361186,
},
["[DNT] Flying Bot Friend for Jiro"] = {
361194,
},
["Enxurrada de Reprocessadores Potencializada"] = {
361196,
361197,
361198,
},
["Pacificação Cósmica"] = {
361199,
},
["Realinhamento"] = {
361200,
368493,
382129,
},
["[DNT] Hello Darkness"] = {
361202,
361203,
363663,
},
["Pronto para Interagir"] = {
361205,
},
["Domínio Envolvente"] = {
361210,
361214,
361216,
361225,
363399,
},
["Chamado dos Desmembrados"] = {
361218,
},
["Garra Dolorosa"] = {
361221,
},
["Ir até o Crisol"] = {
361222,
},
["Ajuda de Ardena"] = {
361224,
},
["Mãos para Cima"] = {
361228,
361230,
},
["Mina do Castigador"] = {
361231,
361232,
361236,
361257,
367998,
367999,
368001,
368002,
368004,
368005,
},
["Lançar Manopla"] = {
361233,
},
["Automa Core Summoned by Oracle (DNT)"] = {
361240,
},
["Cancelar Salto"] = {
361247,
},
["[DNT] In the Grotto"] = {
361255,
},
["Ajuda de Maldraxxus"] = {
361256,
},
["Ajuda do Bastião"] = {
361258,
},
["Repulsão da Mina do Castigador"] = {
361260,
368013,
},
["Portal de Pesca"] = {
361264,
361265,
361267,
361269,
361328,
361329,
361339,
361344,
361350,
361359,
},
["Montando Serpe de Ânima"] = {
361272,
},
["[DNT] Add All Fragments"] = {
361275,
},
["Salva Imobilizante"] = {
361277,
361278,
362347,
362354,
365894,
},
["[DNT] Kill Credit: Librarian in Place"] = {
361279,
},
["Lutar"] = {
361280,
1228173,
1228195,
1228233,
},
["Salto de Denathrius"] = {
361283,
},
["Encharcamento da Cachoeira"] = {
361285,
},
["Salto da Plataforma de Denathrius"] = {
361290,
370051,
},
["Estouro Final"] = {
361292,
},
["Centelhas de Poder"] = {
361293,
361295,
},
["Salto da Plataforma da Rainha Invernal"] = {
361296,
370050,
},
["Consulted with Firim [DNT]"] = {
361297,
},
["Estouro Selvagem"] = {
361301,
361302,
361303,
361304,
361305,
361604,
362381,
366914,
366915,
367337,
367340,
367341,
367357,
367397,
367398,
367399,
367400,
},
["Teia do Ocultamento"] = {
361306,
361307,
361308,
},
["Mandíbula Ácida"] = {
361310,
361311,
},
["Periódico de Comandante Aranha"] = {
361314,
},
["Evocar Demônios do Comandante Aranha"] = {
361315,
},
["Estouro da Luz"] = {
361316,
361393,
361654,
1230609,
1230612,
1230640,
1237284,
1246549,
1282897,
1284126,
1284176,
},
["Evocar Aranha Ácida"] = {
361317,
},
["Evocar Aranha Sorvedora"] = {
361318,
},
["Evocar Comandante da Legião"] = {
361319,
},
["Evocar Comandante Aranha"] = {
361320,
361321,
},
["Evocar Comandante Observador"] = {
361322,
361323,
},
["Receive Sylvanas (DNT)"] = {
361331,
},
["Área de Destruição"] = {
361334,
361335,
},
["Núcleo Evocado"] = {
361336,
361420,
},
["Núcleo de Destruição"] = {
361338,
361719,
},
["[DND] Create Cypher Anima Cell"] = {
361340,
},
["Núcleos de Destruição"] = {
361341,
},
["[DNT] Axolotl Color Transform"] = {
361345,
},
["[DND] Create Cypher Anima Cell - Aura"] = {
361346,
},
["[DND] Create Cypher Anima Cell Maintain Summon"] = {
361347,
},
["Feitiço do Pilar de Teste do Carcereiro"] = {
361349,
},
["Desaparecimento do Núcleo"] = {
361352,
},
["[DNT] Hulk Damaged"] = {
361354,
361355,
},
["Percepciálico"] = {
361356,
366353,
367172,
367262,
},
["Rigiálico"] = {
361357,
366352,
367171,
367261,
},
["Diligiálico"] = {
361358,
367096,
366355,
367260,
},
["[DNT] Generic - Centaur - Falconeer Aura"] = {
361360,
},
["Arco da Obliteração"] = {
361362,
361363,
361366,
361367,
361403,
361418,
361513,
362861,
},
["[DNT] Buff Console Locked - A"] = {
361369,
},
["Golpe de Coibição"] = {
361387,
},
["Cosmetic - Progenitor Spawn Missile (DNT)"] = {
361388,
},
["Coibição Sombria"] = {
361390,
},
["[DNT] Buff Console Locked - B"] = {
361391,
},
["Imagem Espelhada de Mal'Ganis"] = {
361397,
},
["Evocar Arquétipo da Astúcia"] = {
361400,
},
["Sangramento"] = {
361410,
371794,
374862,
375416,
},
["[DNT] Summon Darion's Memories"] = {
361412,
361414,
364716,
364717,
364718,
364720,
364721,
},
["Feixe de Decomposição"] = {
361417,
},
["[DNT] Fire Infused"] = {
361422,
},
["Criação"] = {
361424,
1304125,
},
["[DNT] Blood Infused"] = {
361432,
},
["Fardo da Vida"] = {
361433,
},
["Credit - Fractal Formation B Examined  [DNT]"] = {
361436,
},
["Credit - Fractal Formation C Examined  [DNT]"] = {
361437,
},
["Mísseis Sangrentos"] = {
361438,
},
["Play RTC: Oracle Vision (DNT)"] = {
361440,
},
["[DNT] Repository Entrance"] = {
361446,
},
["Teleport In Front of Target [DNT]"] = {
361449,
},
["Escarro Endurecido"] = {
361450,
361452,
361453,
},
["Reambiguação em Massa"] = {
361455,
},
["Magic Fractal Channel to Oracle Bunny (DNT)"] = {
361457,
},
["Quasar em Colapso"] = {
361461,
},
["Campo de Quasar em Colapso"] = {
361462,
},
["[DNT] Summon Anduin's Memories"] = {
361464,
361465,
361472,
361496,
364725,
364726,
364728,
364729,
364730,
},
["[DNT] Ping Anduin"] = {
361466,
361467,
361645,
361649,
},
["[DNT] Cancel Anduin's Memories"] = {
361473,
},
["Procurando Jogadores"] = {
361476,
393555,
393558,
},
["Evocar Protetor Automa"] = {
361477,
361478,
361480,
361482,
361483,
361484,
},
["Ajuste"] = {
361481,
},
["[DNT] Enable Toss Shard Extra Button"] = {
361491,
},
["Atirar Estilhaço de Aço-da-gorja"] = {
361493,
365737,
365741,
365753,
365755,
365757,
365782,
365787,
365792,
},
["Murchamento"] = {
361498,
368081,
373753,
375687,
396102,
397192,
413712,
},
["[DND] Take Over Counter"] = {
361499,
},
["Força da Mente"] = {
361502,
},
["Teleporte para Cenário da Deusa-rainha"] = {
361503,
},
["[DNT] Set Keystone Map: Neltharion's Lair"] = {
361521,
},
["[DNT] Set Keystone Map: Court of Stars"] = {
361522,
},
["[DNT] Set Keystone Map: Darkheart Thicket"] = {
361523,
},
["[DNT] Set Keystone Map: Vault of the Wardens"] = {
361524,
},
["[DNT] Set Keystone Map: Black Rook Hold"] = {
361525,
},
["[DNT] Set Keystone Map: Eye of Azshara"] = {
361526,
},
["Impacto Ingêmico"] = {
361531,
},
["Marcador de Automa"] = {
361532,
361561,
},
["Evocar Corvo de Fogo"] = {
361538,
361540,
390337,
},
["Desambiguação em Massa"] = {
361539,
},
["Relíquia de Mira"] = {
361542,
},
["Evocar Magmamute"] = {
361545,
361547,
390330,
},
["Hidrólico Baixo a XAlto"] = {
361546,
},
["Evocar Elemental da Lava"] = {
361549,
361550,
},
["[DND] Pocopoc Sad"] = {
361554,
},
["Hidrólico XAlto a Baixo"] = {
361555,
},
["Ping do Marcador Automa"] = {
361558,
},
["Núcleo Cósmico"] = {
361559,
362770,
366614,
},
["Semente Seca"] = {
361560,
},
["Seta Górjea"] = {
361563,
361564,
366180,
},
["[DNT] Die in Frost"] = {
361565,
},
["Sementes Secas"] = {
361566,
361567,
361568,
},
["Evocar Arquétipo da Malícia"] = {
361572,
},
["Carga Completa"] = {
361573,
},
["Hidrólico Médio a XAlto"] = {
361574,
},
["Nova Definhante"] = {
361579,
361581,
},
["Surto Rodopiante"] = {
361584,
376359,
442180,
447981,
1225962,
1227921,
},
["[DND] Override Spell - Wombat Ability Rank 00"] = {
361585,
},
["Impulso à Esquerda"] = {
361586,
},
["Estouro de Efêmera"] = {
361588,
},
["[DND] Pocopoc is sad"] = {
361590,
},
["Energia de Pocopoc"] = {
361591,
},
["Impulso à Direita"] = {
361592,
},
["Realinhamento de Densidade"] = {
361594,
},
["Erupção Efêmera"] = {
361597,
},
["Matriz de Carregamento"] = {
361599,
},
["Carga Sísmica"] = {
361602,
368669,
368670,
368746,
},
["[DNT] Grid Test"] = {
361603,
369736,
369737,
},
["Hydrolics XHigh to Medium"] = {
361605,
},
["Hidrólico Alto a XAlto"] = {
361606,
},
["Hidrólico XAlto a Alto"] = {
361611,
},
["[DNT] Summon Beetles"] = {
361612,
},
["Cosmético do Lich"] = {
361615,
},
["Punhos da Fúria Terrana"] = {
361622,
362349,
398378,
398379,
398382,
398383,
398389,
398390,
},
["Domínio Inevitável"] = {
361624,
361644,
361653,
361722,
363490,
363827,
},
["Gosma Ambistana"] = {
361627,
},
["Estilhaço de Aço-da-gorja nas Mãos"] = {
361631,
},
["Marca do Banimento"] = {
361632,
361636,
},
["[DNT] Ambystan Goop Impact"] = {
361634,
},
["Phil Test Spell"] = {
361639,
},
["[DNT] Maw Infused"] = {
361640,
},
["Drenagem do Reservatório"] = {
361643,
},
["[DNT] Wave Event Area Visual"] = {
361646,
},
["[DNT] Summon Mawbound Monstrosity"] = {
361648,
},
["Barreira Drenada"] = {
361651,
363779,
},
["[DNT] KCtP: Metal Fragment Thrown"] = {
361655,
},
["[DND] Summoner Gossip - Coreless JIRO"] = {
361656,
},
["[DNT] Blocking Invader"] = {
361659,
},
["[DNT] Progress Event"] = {
361662,
361665,
},
["Defesa de Kodah"] = {
361663,
},
["Pilar em Uso"] = {
361664,
},
["Transporte de Pilar Fora de Combate"] = {
361666,
},
["Clone Target (DNT)"] = {
361668,
},
["[DNT] Axolotl Step Damage Aura"] = {
361670,
},
["Walk (Anim Replacement)"] = {
361671,
},
["Poeira do Mortismóvel"] = {
361673,
},
["Mísseis Rompe-terra"] = {
361675,
361676,
361677,
362009,
362011,
365285,
369648,
369649,
369880,
369881,
},
["[DNT] Carrying Mawmetal Shard A (Flag)"] = {
361679,
},
["[DNT] Carrying Mawmetal Shard B (Flag)"] = {
361680,
},
["Visual do Estado de Calamidade"] = {
361685,
},
["Visual do Lançamento de Calamidade"] = {
361686,
361687,
},
["Passada Poderosa"] = {
361691,
361692,
361694,
},
["[DNT] Creature Color Transform - Kill Credit"] = {
361701,
},
["[DNT] Toad Color Transform"] = {
361706,
},
["Conversão de Automa"] = {
361708,
},
["[DND] Cypher Console Decal - Numeric"] = {
361710,
},
["Sua Fama lhe Precede"] = {
361711,
},
["[DNT] Wombat Color Transform"] = {
361713,
},
["[DNT] Stag Color Transform"] = {
361714,
},
["[DND] Cypher Console Decal - Verbal 1"] = {
361715,
},
["[DND] Cypher Console Decal - Glyphic"] = {
361716,
},
["[DND] Cypher Console Decal - Interface 1"] = {
361717,
},
["Contrails Test"] = {
361720,
},
["Glifo do Cogumelo Selvagem"] = {
361721,
362412,
},
["Estilhaço de Calamidade"] = {
361723,
},
["Kill Credit: E'rnee"] = {
361725,
},
["[DNT] E'rnee Tiny Shrink Aura"] = {
361726,
},
["[DNT] Destination Marker"] = {
361729,
},
["Kill Credit: Toad"] = {
361731,
},
["Kill Credit: Wombat"] = {
361732,
},
["Kill Credit: Stag"] = {
361733,
},
["Infusão de Renome"] = {
361734,
370359,
},
["[DNT] Portal Effect"] = {
361737,
},
["Pôr Estilhaço"] = {
361747,
361812,
361823,
361826,
},
["Halo Desintegrador"] = {
361750,
361751,
361752,
362418,
362805,
363198,
363199,
363200,
363890,
365373,
367236,
367450,
368020,
368223,
368224,
368225,
368229,
368231,
368232,
368233,
368234,
368794,
368943,
369322,
},
["Iniciador de Portal"] = {
361754,
},
["Voduzado"] = {
361755,
},
["Amiga de Um Amigo: Baronesa Vashj"] = {
361758,
},
["Comunhão Harmônica"] = {
361759,
361763,
},
["Raio de Inspiração"] = {
361761,
361964,
},
["Amiga de Um Amigo: Lady Lunamora"] = {
361764,
},
["Amigo de Um Amigo: Mikâniko"] = {
361765,
},
["Amiga de Um Amigo: Condessa"] = {
361766,
},
["Amigo de Um Amigo: Alexandros Mograine"] = {
361767,
},
["Amiga de Um Amigo: Capitã de Caça Korayn"] = {
361768,
},
["Amigo de Um Amigo: Polemarco Adrestes"] = {
361769,
},
["Amigos de Um Amigo: Rasgão e Cara-de-clava"] = {
361770,
},
["Amigo de Um Amigo: Xufa"] = {
361771,
},
["Amigo de Um Amigo: Guardião da Cripta Kassir"] = {
361772,
},
["Amiga de Um Amigo: Droman Aliothe"] = {
361773,
},
["[DNT] Prompt Glyph A"] = {
361774,
},
["Amigo de Um Amigo: Grão-mestre Vole"] = {
361775,
},
["Amigos de Um Amigo: Kleia e Pelagos"] = {
361776,
},
["[DNT] Prompt Glyph B"] = {
361777,
},
["Amigo de Um Amigo: Arquiteto da Peste Marileth"] = {
361778,
},
["Amiga de Um Amigo: Sika"] = {
361779,
},
["Amigo de Um Amigo: Cabeça-de-pedra"] = {
361780,
},
["Pocopoc Controlled (DNT)"] = {
361781,
},
["O Arauto-mor da Festa"] = {
361792,
},
["[DNT] E'rnee Avg Aura"] = {
361793,
},
["[DNT] E'rnee Big Aura"] = {
361794,
},
["Confirmation: Missing Guest RSVPs [DNT]"] = {
361795,
},
["Cover: Queue + Check if Missing Guests [DNT]"] = {
361796,
},
["Vessel Ping Pocopoc (DNT)"] = {
361797,
},
["Start Vision Quest (DNT)"] = {
361798,
},
["Fractal Channel Orb Bunny to Popopoc (DNT)"] = {
361799,
},
["Bênçãos dos Feérios Noturnos"] = {
361801,
},
["Signo do Bastião"] = {
361803,
361805,
},
["Bênção do Bastião"] = {
361804,
},
["Signo de Revendreth"] = {
361806,
361808,
},
["Vivacidade Venthyr"] = {
361807,
},
["Signo de Maldraxxus"] = {
361809,
361811,
},
["Poder do Necrolorde"] = {
361810,
},
["[DND] Coreless Jiro - Flag Tracking Quest"] = {
361824,
},
["Ruína do Exilado"] = {
361829,
},
["Dádiva dos Creatii"] = {
361831,
364879,
},
["Expulsão Cósmica"] = {
361833,
361835,
361838,
368097,
},
["[DNT] Crown of Wills"] = {
361837,
},
["[DNT] Assign Prompts"] = {
361840,
},
["Resistência a Dominação"] = {
361841,
},
["Channel from Pylon Bunny to Pocopoc (DNT)"] = {
361842,
},
["Manter Evocação: Anciã Ara"] = {
361843,
},
["[DNT] Resist Domination Trigger"] = {
361844,
361845,
},
["[DNT] 1st Prompt"] = {
361846,
},
["[DNT] Aura Clean Up"] = {
361847,
},
["[DNT] Play Glyph A"] = {
361849,
},
["Evocar Anciã Ara"] = {
361851,
},
["Tremor Cósmico"] = {
361853,
363994,
363996,
},
["Assombro da Calamidade"] = {
361855,
},
["Forja de Protoforma"] = {
361856,
},
["[DND] Consume Currency"] = {
361857,
},
["[DNT] Shard FX"] = {
361858,
},
["[DNT] Spawn Random Wave"] = {
361859,
},
["[DND] Coreless Jiro - Push Reward"] = {
361860,
},
["[DNT] Inoculated"] = {
361865,
},
["Proteção Aguilhoante"] = {
361868,
361896,
363819,
363821,
},
["Channel Pocopoc to Big Orbs (DNT)"] = {
361878,
},
["Cancelar Poder Necromântico"] = {
361883,
},
["Feixe de Quatro Dedos"] = {
361885,
361893,
361894,
},
["10 Oferendas Agradecidas"] = {
361886,
},
["Q4 Wave 3 Death Conversation [DNT]"] = {
361887,
},
["[DND] Coreless Jiro - Interact Visual"] = {
361888,
},
["[DNT] Waterfall Magic Impact"] = {
361892,
},
["Pega o Fragmento de Pedra-chave."] = {
361899,
},
["Carregar Fragmento de Pedra-chave"] = {
361900,
},
["[DNT] Progenitor Dissolve"] = {
361902,
},
["Sombras Manifestas"] = {
361913,
361915,
},
["FX Test Spell [DNT]"] = {
361914,
406986,
},
["Prisma Estilhaçado"] = {
361916,
368363,
368527,
368908,
},
["Pocopoc Perspicaz"] = {
361917,
361926,
361927,
361928,
361968,
361969,
},
["Carregar Béquer d'Água"] = {
361919,
},
["Contrato"] = {
361920,
},
["Investida Efêmera"] = {
361922,
361939,
362051,
362314,
362315,
},
["ROLAR!"] = {
361936,
361942,
362868,
363786,
363808,
},
["Pilar Dominado"] = {
361944,
361994,
},
["Forma Completa"] = {
361945,
},
["[DNT] Temp Raid Warning"] = {
361946,
},
["Cosmético – Pedra-chave de Mão Secundária"] = {
361947,
},
["Idioma Verbal I"] = {
361948,
361961,
},
["1000 de Ânima"] = {
361952,
},
["[DNT] Scene - Ch7"] = {
361954,
},
["[DNT] Post RTC RP Event"] = {
361955,
},
["[DNT] Tracking Action (from gossip)"] = {
361957,
},
["[DNT] Trigger Water Effects"] = {
361958,
365329,
365434,
},
["[DNT] Cancel Waterfall Aura"] = {
361959,
},
["Área Venenosa"] = {
361960,
361962,
},
["Incredible!"] = {
361963,
},
["Golpes Imbuídos"] = {
361965,
361966,
374788,
406305,
406311,
406313,
406494,
407300,
1252117,
1260214,
},
["Infusão Liberada"] = {
361967,
},
["[DND] Cooldown"] = {
361971,
},
["[DNT] Carrying Mawmetal Shard C (Flag)"] = {
361972,
},
["[DNT] Carrying Mawmetal Shard D (Flag)"] = {
361973,
},
["[DNT] Awakening Participation"] = {
361977,
},
["Despertar Serviçal"] = {
361978,
},
["[DNT] Awakening Ritual Position"] = {
361980,
},
["[DNT] Ritual Effect"] = {
361982,
},
["Combo de Ataque"] = {
361983,
},
["Hino dos Eternos"] = {
361988,
365382,
},
["Dissolução do Pilar"] = {
361995,
},
["Aparecimento do Pilar"] = {
361997,
},
["Picareta de Automa"] = {
361998,
},
["Língua Metrial"] = {
362000,
},
["Trabalho de Construtor"] = {
362001,
362002,
},
["Vulnerabilidade Imbuída"] = {
362008,
},
["Fim da Eternidade"] = {
362012,
363542,
363543,
365725,
},
["Blasphemy Success Visual"] = {
362014,
},
["Cortina Sangrenta"] = {
362016,
362018,
362021,
362115,
},
["[DNT] Ping: Approach comment"] = {
362017,
362026,
362029,
362032,
1225488,
},
["Dádiva dos Genesii"] = {
362022,
},
["Dádiva dos Nascii"] = {
362023,
},
["Dominação Implacável"] = {
362024,
362028,
362030,
362058,
364250,
364288,
364292,
367851,
},
["[DND] Coreless Jiro - Summon Jump Point"] = {
362027,
},
["[DNT] AIcast Conversation"] = {
362033,
},
["Test cone attack :)"] = {
362034,
},
["Sessile Creature - Player Tester"] = {
362035,
362037,
},
["[DND] Power Bar - Mount"] = {
362036,
},
["Rolagem de Pocopoc"] = {
362038,
},
["[DND] Cancel Pet Upgrades"] = {
362041,
},
["[DNT] Progenitor Heal Cosmetic"] = {
362044,
},
["[DNT] Despawn Ritual Clones"] = {
362045,
},
["Mísseis Quebraterra"] = {
362048,
369652,
369653,
369654,
369655,
369656,
369657,
},
["Balanço da Tela"] = {
362049,
},
["Baluarte da Vontade"] = {
362053,
},
["Gelidez Penetrante"] = {
362059,
362060,
388924,
},
["[DNT] Progenitor Visuals"] = {
362061,
},
["Memorização"] = {
362062,
362094,
362097,
362100,
},
["Entender Jiro"] = {
362063,
},
["[DNT] Cancel Memorize"] = {
362065,
},
["Língua - Metrial"] = {
362066,
},
["Idioma Glífico 1"] = {
362067,
},
["Language - Glyphic 1"] = {
362068,
},
["Language - Glyphic 2"] = {
362069,
},
["Language - Interface 1"] = {
362070,
},
["Language - Interface 2"] = {
362071,
},
["Understand Jiro - Text Aura |L291-Title test|l"] = {
362072,
},
["Conceder Fantom"] = {
362073,
},
["Ejeção Cósmica"] = {
362077,
362081,
364992,
364994,
364995,
365343,
365344,
365345,
365346,
365347,
370159,
},
["Memorizar"] = {
362082,
362095,
362098,
362101,
},
["Conhecimento Explosivo"] = {
362084,
},
["Mostrar ao Lançar"] = {
362087,
},
["Irregularidade Cósmica"] = {
362088,
},
["[DNT] Maw Visuals"] = {
362090,
},
["Coalescência Involuntária"] = {
362092,
362280,
},
["[DNT] Progenitor Dissolve Out"] = {
362102,
},
["Pedras-chave Visíveis"] = {
362104,
},
["[DNT] Push RP Event"] = {
362105,
367304,
},
["Atiçador de Portais"] = {
362106,
362107,
},
["Portal Ping (DNT)"] = {
362108,
},
["Rastreador de Portais"] = {
362109,
},
["Cosmic Energy Pool R8 (DNT)"] = {
362110,
},
["Add Aura Stacks - Progenitor Power + 3 (DNT)"] = {
362111,
},
["Add Aura Stacks - Progenitor Power +3 (TAP LIST) [DNT]"] = {
362112,
},
["Efêmera Superaquecida"] = {
362114,
365389,
365994,
},
["Fragmentos Efêmeros"] = {
362116,
362117,
362118,
362119,
365416,
},
["Cadáveres Explosivos"] = {
362120,
362121,
362122,
362123,
362124,
362126,
362127,
362128,
},
["Passos Estremecedores"] = {
362129,
362130,
362131,
369883,
393394,
393395,
393397,
393399,
},
["Abrigo Anímico"] = {
362133,
362134,
362270,
364869,
364870,
364897,
364899,
},
["Golpes Corrompidos"] = {
362136,
362171,
362184,
364190,
},
["Ferida Corrompida"] = {
362137,
362138,
362172,
},
["Lança Dilacerante"] = {
362139,
362150,
362188,
372147,
374711,
},
["Blocker Aura: Ability 1 (Dirt) [DNT]"] = {
362140,
},
["Cravos de Escalada"] = {
362141,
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
["Autoridade Inquestionável"] = {
362147,
362159,
362160,
364024,
364025,
364028,
},
["Falange Ascendida"] = {
362149,
},
["Lembrança Dolorosa"] = {
362151,
},
["[DNT] Corpse Catcher Marker"] = {
362153,
},
["Barragem de Dúvida"] = {
362155,
362156,
362157,
},
["Domínio da Decomposição"] = {
362158,
},
["Sistema de Parceria"] = {
362167,
},
["Batida da Expulsão"] = {
362168,
362175,
},
["Indumentária: Loriga Cristacorvo"] = {
362169,
},
["Initial Monk"] = {
362170,
},
["Monóculo de Dumont"] = {
362176,
},
["Armamentos de Obleron"] = {
362182,
},
["Giz da Aderência Ferrenha"] = {
362185,
},
["[DNT] Ping Orb"] = {
362187,
362199,
},
["Gancho Automático"] = {
362191,
367105,
},
["Sofrimento Implacável"] = {
362192,
},
["Poção de Proteção"] = {
362197,
372010,
},
["Travessia Realizada"] = {
362200,
},
["[DNT] Cancel Orbs"] = {
362203,
},
["Fusão de Poder"] = {
362204,
},
["A Singularidade"] = {
362207,
362213,
363634,
363773,
365667,
},
["Vompulo!"] = {
362209,
362210,
362215,
},
["Começar Missões do Capítulo 4 Estágio 8"] = {
362223,
},
["Evocar Aura de Jaina"] = {
362225,
},
["Evocar Aura de Thrall"] = {
362226,
},
["Evocar Dervixeano"] = {
362229,
362230,
369730,
},
["Dica de Interface"] = {
362231,
362233,
362234,
362235,
440513,
},
["Evocar Tethalash"] = {
362259,
362260,
},
["Evocar Nethalan"] = {
362262,
362263,
},
["Radiação de Quasar"] = {
362271,
362272,
362273,
362274,
},
["Colapso Celestial"] = {
362275,
},
["Transformação da Anfitrião Lascivo"] = {
362286,
},
["Tremor Imbuído"] = {
362287,
362288,
363964,
},
["Cifras da Semana 8"] = {
362290,
},
["Expulsão Geoimbuída"] = {
362291,
362292,
362294,
},
["Cifras da Semana 1"] = {
362295,
},
["Cifras da Semana 2"] = {
362296,
},
["Cifras da Semana 3"] = {
362299,
},
["Cifras da Semana 4"] = {
362300,
},
["Cifras da Semana 5"] = {
362301,
},
["Transformação do Senhor da Noite"] = {
362302,
},
["[DNT] Summon Overgrowth"] = {
362303,
},
["Cifras da Semana 6"] = {
362304,
},
["Cifras da Semana 7"] = {
362305,
},
["Desativar Barreira - Leste"] = {
362306,
},
["[DNT] Interact Console - Effects"] = {
362307,
},
["JDP - Test - ScreenEffect"] = {
362311,
},
["[DNT] Enable Energize Orb Extra Button"] = {
362322,
},
["Transformação do Consorte Ardente"] = {
362324,
},
["Florescência da Devoradora de Pecados"] = {
362328,
362329,
},
["[DNT] KCtP: Orb Energized"] = {
362330,
},
["pscar test trinket"] = {
362332,
},
["Força Geoinfusa"] = {
362333,
},
["Estilhaço da Dúvida"] = {
362334,
362339,
},
["Totem de Geometal"] = {
362338,
},
["Conduíte de Supressão"] = {
362341,
},
["Fardo da Dúvida"] = {
362343,
},
["Modificador de Escala 100%"] = {
362346,
},
["Arma Imobilizante"] = {
362353,
},
["[DNT] Energized Orb A VFX"] = {
362356,
},
["Cosmic Energy Pool R10 (DNT)"] = {
362358,
},
["Cosmic Energy Pool R12 (DNT)"] = {
362359,
},
["[DNT] Energized Orb B VFX"] = {
362360,
},
["[DNT] Energized Orb C VFX"] = {
362364,
},
["[DNT] Energized Orb D VFX"] = {
362365,
},
["Sumir com Objetos de Saque"] = {
362366,
381612,
},
["Radiação Eterna"] = {
362382,
362384,
364701,
},
["Cosmos Manifesto"] = {
362390,
},
["Chuva do Desespero"] = {
362391,
362392,
362393,
362394,
362395,
362396,
},
["Compulsão"] = {
362397,
367198,
368732,
},
["Portal do Corretor de Firim"] = {
362398,
362443,
362446,
},
["Imagem Espelhada de Alma Perdida"] = {
362402,
},
["Energia da Alma"] = {
362404,
},
["Régio Lamento Tem Fome"] = {
362405,
362406,
362407,
},
["Antumbra Erosiva"] = {
362416,
362417,
362429,
},
["Cosmético de Estilhaço de Alma"] = {
362421,
},
["[DNT] Poco Scanning"] = {
362423,
},
["Recuperar Estilhaço de Alma"] = {
362424,
},
["Soul Shard Area Trigger"] = {
362425,
},
["Dissolução de Matéria"] = {
362430,
362440,
364881,
366805,
},
["Talentos"] = {
362431,
},
["Barreira Desmoronada"] = {
362432,
},
["[DNT] Spells Equipped Counter - Offensive"] = {
362442,
},
["Transcrevendo"] = {
362450,
},
["Ping - Eye"] = {
362451,
},
["[DNT] Voice Glyph A"] = {
362452,
},
["Orbs Absorbed (DNT)"] = {
362454,
},
["Bônus (AdE)"] = {
362455,
362571,
362756,
362758,
},
["[DNT] Voice Glyph B"] = {
362457,
},
["[DNT] Voice Glyph C"] = {
362458,
},
["[DNT] Voice Glyph D"] = {
362459,
},
["[DNT] Voice Glyph E"] = {
362460,
},
["[DNT] Voice Glyph F"] = {
362461,
},
["[DNT] Fallen Automa"] = {
362463,
},
["[DNT] Channel Domination"] = {
362464,
362465,
363390,
},
["[DNT] Domination Shaping"] = {
362466,
},
["Mirror Image Spawn (Ignore Phase Shift)"] = {
362473,
},
["Mirror Image (Ignore Phase Shift)"] = {
362474,
},
["Volta para o Receptáculo"] = {
362476,
},
["Detonação Potencializada"] = {
362487,
},
["Mina do Castigador Potencializada"] = {
362488,
362489,
},
["Shade Phase Spawn Visual Cosmetics"] = {
362490,
},
["Evocar Rapace Ligeiro"] = {
362491,
},
["Cosméticos Climáticos do Vulto"] = {
362493,
},
["Cerimônia de Geração de Vulto"] = {
362496,
362497,
362500,
},
["Potência Crítica"] = {
362498,
},
["Teleport (INTERNAL)"] = {
362502,
362519,
362522,
},
["Flight (DNT)"] = {
362503,
362520,
362523,
},
["Jugo da Dominação"] = {
362505,
365216,
365717,
365720,
365721,
369125,
},
["[DNT] Player Left Circle"] = {
362508,
},
["Cancelar Rapace Ligeiro"] = {
362509,
},
["[DNT] Enemy Entered Circle"] = {
362511,
},
["Console de História - Bônus - Visual de Gatilho de Área"] = {
362512,
},
["Aura de Rampa de Destruição"] = {
362513,
},
["Parada Brusca"] = {
362515,
362516,
},
["Kodah sob Controle"] = {
362517,
},
["[DNT] Ping Firim"] = {
362518,
},
["[DNT] Remove Feared"] = {
362526,
},
["[DNT] Exit ZM"] = {
362527,
},
["Desativar Barreira - Oeste"] = {
362528,
},
["Desativar Barreira - Sul"] = {
362529,
},
["[DNT] Death Aura"] = {
362531,
},
["Primus Arrangement Locus Visual (DNT)"] = {
362533,
},
["Primus Arrangement Locus Gained - Player [DNT]"] = {
362536,
},
["Krav'rel to Azure Archives (DNT)"] = {
362544,
},
["Azure Archives to Camp Antonidas  (DNT)"] = {
362553,
},
["Poder Progressivo"] = {
362560,
},
["\"We are Leaving\" Exit Trigger"] = {
362561,
},
["Profusão de Penas"] = {
362562,
362594,
},
["[DNT] Attuning"] = {
362563,
362564,
},
["Cuspe Copioso"] = {
362572,
},
["[DNT] Fallen Mawsworn"] = {
362575,
},
["Bombing Run (DNT)"] = {
362577,
},
["Cosmético - Parado, 0%"] = {
362578,
},
["[DNT] Progenitor Defense Orb"] = {
362580,
},
["[DNT] Progenitor Defense Bolt"] = {
362583,
},
["Escuridão Coalescente"] = {
362585,
},
["[DNT] Opening Portal"] = {
362588,
},
["Kalthraz Fortress to Azure Archives (DNT)"] = {
362589,
},
["Ecos de Stratholme"] = {
362593,
362609,
362764,
362765,
362767,
364034,
364036,
364037,
364072,
},
["Aumento de Velocidade de Poc"] = {
362600,
},
["Usar Catalisador de Criação"] = {
362606,
},
["Interior Locus Formation Gained - Player [DNT]"] = {
362607,
},
["Deslocamento de Lócus"] = {
362608,
362642,
362648,
362676,
362677,
362678,
362679,
362680,
363385,
363474,
363507,
364413,
366839,
367289,
},
["Precedência"] = {
362611,
363693,
368178,
},
["Montante das Visões Desamparadas"] = {
362616,
},
["Mina de Proximidade Efêmera"] = {
362619,
362959,
},
["Chefe Mundial"] = {
362621,
372891,
372892,
372893,
372894,
372895,
372896,
1298539,
1298541,
},
["Grânulo Manifesto"] = {
362624,
},
["Aura Real"] = {
362627,
364872,
364875,
},
["Sobrevoo de Kalecgos"] = {
362630,
},
["[DNT] Nesting Hawks Participation Aura"] = {
362632,
},
["[DNT] KC: Grant Talk Credit Exile"] = {
362635,
},
["[DNT] KC: Periodically Trigger KC"] = {
362636,
},
["Fome Ávida"] = {
362637,
},
["Relíquia Roubada"] = {
362638,
},
["Evocar Arquétipo da Satisfação"] = {
362640,
},
["Teleport to Platform 1 (DNT)"] = {
362641,
},
["Teleport to Platform 2 (DNT)"] = {
362645,
},
["Secundus Arrangement Locus Gained - Player [DNT]"] = {
362646,
},
["Secundus Arrangement Locus Visual (DNT)"] = {
362647,
},
["Vazamento Cósmico"] = {
362650,
},
["Absorvendo Energia Cósmica"] = {
362651,
},
["Intento"] = {
362652,
},
["Lançar Leporídeo"] = {
362655,
},
["[DNT] Grab Bunny"] = {
362656,
},
["[DNT] Exile Name Change"] = {
362658,
},
["Mudança de Alinhamento"] = {
362659,
},
["[DNT] Energizing Aura"] = {
362660,
},
["Teleport to Platform 3 (DNT)"] = {
362662,
},
["Teleport to Platform 4 (DNT)"] = {
362663,
},
["Teleport to Platform 5 (DNT)"] = {
362664,
},
["Teleport to Platform 6 (DNT)"] = {
362665,
},
["Teleport to Starting Chamber (DNT)"] = {
362666,
},
["Tertius Arrangement Locus Gained - Player [DNT]"] = {
362667,
},
["Quartus Arrangement Locus Gained - Player [DNT]"] = {
362668,
},
["Quintus Arrangement Locus Gained - Player [DNT]"] = {
362669,
},
["Ultimus Arrangement Locus Gained - Player [DNT]"] = {
362670,
},
["Tertius Arrangement Locus Visual (DNT)"] = {
362671,
},
["[DNT] Flag Tracking Quest - Exile Name Change"] = {
362672,
},
["Quartus Arrangement Locus Visual (DNT)"] = {
362673,
},
["Quintus Arrangement Locus Visual (DNT)"] = {
362674,
},
["Ultimus Arrangement Locus Visual (DNT)"] = {
362675,
},
["Ride Progenitor Orb One  (DNT)"] = {
362686,
},
["Add Aura Stacks - Progenitor Power + 12 (DNT)"] = {
362687,
},
["Add Aura Stacks - Progenitor Power +8 (TAP LIST) [DNT]"] = {
362688,
},
["Add Aura Stacks - Progenitor Power +5 (TAP LIST) [DNT]"] = {
362689,
},
["Fragmentos de Buraco de Minhoca"] = {
362690,
362691,
362693,
},
["Buraco de Minhoca Interdimensional"] = {
362692,
362733,
362734,
362760,
362762,
363167,
363168,
363169,
363170,
363599,
363601,
363602,
363604,
364307,
364387,
364388,
364389,
364390,
364669,
},
["Efêmera Fúngica"] = {
362694,
},
["Aceleração Efêmera"] = {
362695,
},
["Summon Summon Energy Orb [DNT]"] = {
362696,
},
["Missile: Summon Cosmic Energy Orb [DNT]"] = {
362697,
},
["Determinação do Gladiador"] = {
362699,
366220,
366221,
366236,
},
["Ping Orb [DNT]"] = {
362703,
},
["Add Aura Stacks - Progenitor Power + 1 (AOE) (DNT)"] = {
362704,
},
["[DND] Cancel Pet Upgrades - Mount"] = {
362707,
},
["Corrotinas Agressivas"] = {
362708,
365520,
},
["Assistir"] = {
362709,
},
["Meneio Arqueante"] = {
362710,
},
["[DND] Cancel Pet Upgrades - Aggressive Coroutines"] = {
362713,
},
["Ciclo Rotativo"] = {
362715,
362716,
},
["[DNT] Phase: Exile Not Battling Devourers"] = {
362718,
},
["Cosméticos do Visual Fantasma"] = {
362719,
368977,
369016,
370833,
},
["Assistir Anterior"] = {
362720,
},
["Assistir Próximo"] = {
362722,
},
["Area Trigger: Cosmic Leak [DNT]"] = {
362724,
366265,
},
["Energias Colidentes"] = {
362726,
},
["Perecimento Lamentoso"] = {
362727,
},
["Aura de Queda Segura"] = {
362728,
},
["[PH] Reset Pet Upgrades - Action Set Trigger"] = {
362729,
},
["Desbaratinação"] = {
362732,
},
["Buraco de Minhoca Interdimensional B para A"] = {
362735,
363603,
},
["[DNT] Hungry Hawk Active Aura"] = {
362736,
},
["[DNT] Ping Wasps"] = {
362737,
},
["Pre-Prod Scene (DNT)"] = {
362742,
},
["[DNT] Ping: Pause Position"] = {
362745,
},
["Falha na Canalização"] = {
362747,
},
["Elemental Cósmico"] = {
362748,
},
["Suspensão Regenerativa"] = {
362751,
},
["Ver Lazulathel na Cratera Tormentalho"] = {
362752,
},
["Injured (DNT)"] = {
362755,
},
["Compreensão Acelerada"] = {
362757,
},
["Saber Poderoso"] = {
362759,
369008,
},
["Buraco de Minhoca Interdimensional A para B"] = {
362761,
363600,
},
["Visual de Desaparecimento de Alma"] = {
362766,
},
["Ejeção de Táquions"] = {
362768,
362769,
},
["Determinação Maníaca"] = {
362780,
},
["A Defesa Pocopoc"] = {
362784,
362865,
},
["Língua Verbal 2"] = {
362785,
},
["Idioma Verbal 2"] = {
362786,
},
["Aurelídeo Colossal derrotado"] = {
362787,
362788,
},
["Interact (Summon Pocopoc) [DNT]"] = {
362789,
},
["Língua Glífica 2"] = {
362790,
},
["Interface de Idioma 1"] = {
362791,
},
["Interface de Idioma 2"] = {
362792,
},
["[DNT] Use Lure AI Cast"] = {
362793,
},
["Raio Central"] = {
362794,
},
["[DNT] Sand Disturbance"] = {
362796,
},
["Radiação Cósmica"] = {
362797,
362798,
364977,
1224401,
1228367,
1228368,
1232894,
1232895,
1237775,
1237776,
1239403,
1260766,
1260771,
1260777,
1260779,
1260781,
1260786,
1260814,
},
["Glifo de Relocação"] = {
362801,
362802,
362803,
362833,
362834,
362835,
},
["Impacto Górjico"] = {
362804,
362807,
363486,
363519,
365901,
},
["Maw Blast Periodic (DNT)"] = {
362808,
},
["Pocotiro de Precisão"] = {
362809,
362812,
363384,
363387,
365198,
},
["Chave Oculta"] = {
362810,
362813,
362816,
},
["Pocobum"] = {
362811,
},
["Set Vignette Record Script Data (DNT)"] = {
362814,
},
["Credit - Ingress Phase Placed [DNT]"] = {
362815,
},
["Set Vignette Record (DNT)"] = {
362817,
},
["Poco-bum!"] = {
362818,
363684,
},
["Pocoproteção"] = {
362821,
},
["Channel from Player to Door Bunny (DNT)"] = {
362822,
},
["Desbloqueado 01"] = {
362823,
},
["Desbloqueado 02"] = {
362824,
},
["Desbloqueado 03"] = {
362825,
},
["Aura 01 [DNT]"] = {
362826,
},
["Aura 02 [DNT]"] = {
362827,
},
["Aura 03 [DNT]"] = {
362828,
},
["Teleport to Out of Vessel Chamber (DNT)"] = {
362829,
},
["Channel from Pocopoc to Vessel (DNT)"] = {
362830,
},
["Pocopoc Activates Vessel [DNT]"] = {
362831,
},
["Cancel Aura Stacks - Progenitor Power - 99 (DNT)"] = {
362832,
},
["Estrondo Imenso"] = {
362836,
363527,
363531,
363533,
},
["Impactos de Fissura Rachando"] = {
362838,
362839,
362840,
362842,
362846,
363631,
363691,
365615,
365617,
},
["Visual: Cosmic Leak [DNT]"] = {
362845,
},
["PvP Stats - Spec Stat Template - All Specs (Mage Tower Edition)"] = {
362847,
},
["Pocopoc Preview [DNT]"] = {
362848,
},
["Nova Centelhante de Hiperluz"] = {
362849,
362850,
363718,
363719,
370026,
},
["[DND] Override Spell - Spider Ability Rank 00"] = {
362852,
},
["[DNT] Ping: Comment"] = {
362854,
362856,
},
["Ambience Return (DNT)"] = {
362855,
},
["Ecos de Andorhal"] = {
362863,
362864,
363025,
363026,
},
["[DNT] Progenitor Energy Zap"] = {
362866,
},
["Brilho Místico"] = {
362867,
},
["Exit (Fail) [DNT]"] = {
362869,
},
["[DNT] Ping Birds"] = {
362871,
384728,
432665,
1225002,
1236698,
},
["[DNT] Unstable Progenitor Energy"] = {
362872,
},
["Compressão Temporal"] = {
362874,
362877,
},
["Can Have Elder Ara Guardian Outside Provis Esper [DNT]"] = {
362875,
},
["Ping Elder Ara Guardian [DNT]"] = {
362886,
},
["Oracle Missile (DNT)"] = {
362889,
},
["[DND] Override Spell - snail Ability Rank 00"] = {
362896,
},
["Portal do Prócer"] = {
362901,
},
["Open Catalyst Wards Door [DNT]"] = {
362902,
},
["Viagem para a Arena das Sinas"] = {
362903,
},
["Verificação de 100 de Energia da Curadora"] = {
362906,
},
["Barra de Energia da Curadora"] = {
362907,
},
["Cosmético de Hiperluz da Curadora"] = {
362908,
364027,
},
["Evocar Trôpego"] = {
362917,
},
["Cancelar Mestre da Serpe de Ânima"] = {
362925,
},
["Despawn All Summons [DNT]"] = {
362927,
},
["Start RTC: Boss Arrives [DNT]"] = {
362929,
},
["End RTC: Boss Arrives [DNT]"] = {
362930,
},
["Fuga de Pocopoc"] = {
362933,
362954,
},
["Curadores de Hiperluz"] = {
362937,
362949,
363252,
363576,
363595,
},
["[DND] Override Spell - Beetle Ability Rank 00"] = {
362938,
},
["Aguilhão Espinhoso"] = {
362939,
},
["Is On Peak [DNT]"] = {
362950,
},
["[DND] Override Spell - Elemental Ability Rank 00"] = {
362953,
},
["[DNT] Carry Orb through Barrier"] = {
362958,
},
["Regeneração do Infinito"] = {
362961,
},
["[DNT] Ping local Enemies"] = {
362964,
1232604,
1233421,
},
["Carregando Orbe Cósmico"] = {
362966,
},
["Blocker: Can Get Credit [DNT]"] = {
362967,
},
["Turn-In Orb [DNT]"] = {
362968,
363007,
},
["Lightning Pools Visual"] = {
362971,
},
["Trigger Scene"] = {
362972,
362981,
},
["Rastreamento da Serpe"] = {
362974,
},
["Rastreamento de Pelagos"] = {
362975,
},
["Maestria: Matador de Gigantes"] = {
362980,
},
["Paralisado!"] = {
362983,
},
["Esmagamento do Infinito"] = {
362984,
362985,
362992,
},
["[DND] Supportive Coroutine Engaged"] = {
362987,
},
["Luz Restaurativa"] = {
362990,
362991,
},
["Corrotinas de Suporte Ativadas"] = {
362993,
},
["[DND] Power Bar  - Aura - Supportive Coroutine"] = {
362996,
},
["Summon Orb [DNT]"] = {
362997,
367251,
},
["[DND] Cancel Pet Upgrades - Supportive Coroutine"] = {
362998,
},
["Oracle Missile To Ground (DNT)"] = {
362999,
},
["Ping Corpses [DNT]"] = {
363001,
},
["Oracle Awakens (DNT)"] = {
363002,
},
["Imunidade a Paralisia"] = {
363003,
},
["[DNT] Delay for Immunity"] = {
363004,
},
["Kill Credit: Done!"] = {
363008,
},
["Beber Poção do Progenitor"] = {
363010,
},
["Dropping Stuff [DNT]"] = {
363012,
},
["Excesso Infinito"] = {
363013,
},
["Aproximação da Relíquia"] = {
363014,
},
["Wasps Everywhere [DNT]"] = {
363015,
},
["Ground Opens Up [DNT]"] = {
363016,
},
["Progenitor Drip [DNT]"] = {
363017,
},
["Garras Necróticas"] = {
363019,
363020,
364329,
365437,
365438,
},
["Volte ao Régio Lamento"] = {
363021,
363022,
},
["Cerimônia de Desaparecimento do Vulto"] = {
363023,
},
["Detonação Necrótica"] = {
363024,
},
["Decifrar Relíquia"] = {
363034,
363139,
363258,
363575,
363594,
363961,
365577,
367711,
},
["Tethos Summon [DNT]"] = {
363035,
},
["Zelo Efêmero"] = {
363036,
363037,
363100,
363101,
363111,
},
["Criação de Pedra-chave"] = {
363038,
},
["Trigger Next Phase"] = {
363039,
443486,
},
["Cerveja Decaída"] = {
363041,
},
["Proteção Emaranhada"] = {
363042,
364354,
},
["Aura de Rastreamento do Minijogo do Catalisador de Criação"] = {
363043,
},
["Falha na Criação de Pedra-chave"] = {
363050,
},
["Pressionar Ladrilho A"] = {
363051,
},
["Pressionar Quadrado B"] = {
363052,
},
["Pressionar Quadrado C"] = {
363053,
},
["Pressionar Ladrilho D"] = {
363054,
},
["Pressionar Ladrilho E"] = {
363055,
},
["Pressionar Ladrilho F"] = {
363056,
},
["Trigger Remove Tile A"] = {
363059,
},
["Trigger Remove Tile B"] = {
363060,
},
["Trigger Remove Tile C"] = {
363061,
},
["Trigger Remove Tile D"] = {
363062,
},
["Trigger Remove Tile E"] = {
363063,
},
["Trigger Remove Tile F"] = {
363065,
},
["Remover Aplicação de Aura de Rastreamento do Minijogo do Catalisador de Criação"] = {
363067,
},
["Pressionando"] = {
363070,
367027,
367030,
367031,
367032,
},
["[DNT] AIcast Start Q4 Convo"] = {
363072,
},
["Contragolpe de Mobilidade"] = {
363074,
},
["Contragolpe Defensivo"] = {
363076,
},
["[DNT] Spells Equipped Counter - Utility"] = {
363078,
},
["[DNT] Dragonsmeet to Emerald Gardens"] = {
363083,
},
["Atormentador Sem-Luz"] = {
363086,
},
["Add Aura Stacks - Progenitor Power +1 (TAP LIST) [DNT]"] = {
363087,
},
["Mudança Cósmica"] = {
363088,
363090,
369005,
},
["Montar Scorxia"] = {
363089,
},
["Evocar Scorxia"] = {
363097,
},
["Flashback: Contra-ataque"] = {
363098,
},
["Nascence Attendant Ride (DNT)"] = {
363102,
363103,
},
["Aeronau"] = {
363104,
428758,
431964,
431965,
436030,
436114,
446187,
446546,
449772,
449790,
449791,
450457,
453376,
453847,
453849,
454344,
455589,
460140,
460142,
460221,
460222,
},
["Nascence Attendant Ride Cancel (DNT)"] = {
363105,
},
["Exterminador Celestial"] = {
363108,
363109,
363110,
},
["Supernova de Gênese"] = {
363112,
363114,
},
["Kbato"] = {
363113,
363918,
},
["Campo de Matéria Instável"] = {
363115,
365563,
371168,
},
["Determinação Meticulosa do Gladiador"] = {
363117,
},
["Exaustão Primordial"] = {
363118,
363119,
},
["Determinação Ecoante do Gladiador"] = {
363121,
},
["[DNT] Check for Paralyzed"] = {
363127,
},
["Nuclearizado"] = {
363131,
364945,
},
["Rato-da-gorja Garra de Ébano Colossal"] = {
363136,
},
["Estágio 1 Completo"] = {
363137,
},
["A Trilha da Morte"] = {
363138,
363140,
363180,
363187,
363188,
363189,
363190,
363192,
363193,
363196,
},
["Verificação de 100 de Energia de Xy'mox"] = {
363141,
},
["Aproximação da Relíquia 1"] = {
363142,
},
["Dilatação Leve"] = {
363143,
},
["Dilatação Média"] = {
363144,
},
["Dilatação Pesada"] = {
363145,
},
["Flashback da Cratera Tormentalho"] = {
363146,
},
["Testar Ataque de Mangual"] = {
363147,
},
["Esfera de Contenção"] = {
363148,
363155,
},
["Evocar Orbe Progenitor"] = {
363149,
363150,
},
["Checking Orb [DNT]"] = {
363151,
},
["Checking Orb (Return) [DNT]"] = {
363156,
},
["Cosmic Energy Visual (DNT)"] = {
363157,
},
["Ride Orb Interaction (DNT)"] = {
363160,
},
["Ejected from Progenitor Orb (DNT)"] = {
363161,
},
["Ride Progenitor Orb 2 (DNT)"] = {
363162,
},
["[DNT] Apply Customization"] = {
363163,
},
["Salto de Esfera 1"] = {
363166,
},
["Mestre de Salto de Esfera"] = {
363171,
},
["Mecanismo do Oblívio"] = {
363174,
},
["Chamado do Oblívio"] = {
363175,
},
["Emersão do Vulto da Gorja"] = {
363176,
},
["Rato-da-gorja Courúmbreo Colossal"] = {
363178,
},
["Vingador (Potencializado)"] = {
363181,
},
["Aura de Carniça"] = {
363184,
},
["Claustrofobia (Potencializado)"] = {
363185,
},
["Aura das Sombras"] = {
363191,
363228,
},
["Elevação do Grito dos Condenados"] = {
363197,
},
["Reforçado: Comandando (Potencializado)"] = {
363202,
},
["Reforçado: Conduítes da Ruína (Potencializado)"] = {
363206,
},
["Reserva (Potencializada)"] = {
363208,
},
["Enrijecido (Potencializado)"] = {
363212,
},
["Reforçado: Seguidor de Klontzas (Potencializado)"] = {
363215,
},
["Cerco (Potencializado)"] = {
363218,
},
["Fúria (Potencializada)"] = {
363219,
},
["Enfurecimento"] = {
363220,
363222,
363223,
374082,
381275,
406772,
425704,
433447,
448161,
},
["Definir Layout do Andar Intervalo"] = {
363221,
},
["Reforçado: Reflexivo (Potencializado)"] = {
363224,
},
["Poder Sobrenatural (Potencializado)"] = {
363226,
},
["Tanatofobia (Potencializada)"] = {
363227,
},
["Sombras Aterrorizantes"] = {
363232,
363235,
},
["[DNT] Set Values"] = {
363234,
},
["Armadilhas e Travessuras (Potencializadas)"] = {
363237,
},
["Magia Pervertida (Potencializada)"] = {
363238,
},
["Magia Perversa"] = {
363239,
},
["Força Retorcida (Potencializada)"] = {
363240,
},
["Força Perversa"] = {
363241,
},
["Reforçado: Irrefreável (Potencializado)"] = {
363244,
},
["Implacável (Potencializado)"] = {
363247,
},
["Ruína Volátil (Potencializada)"] = {
363248,
},
["Vombolsa"] = {
363255,
},
["Evocar Saezurah"] = {
363260,
363261,
},
["Evocar Firim"] = {
363262,
363263,
},
["Broken Shore Scene [DNT]"] = {
363268,
},
["Cronoporte para a Costa Partida"] = {
363271,
},
["Cronoporte para o Confluxo Temporal"] = {
363277,
},
["Cronoporte para Azmerloth"] = {
363280,
},
["Corrupção Dissipante"] = {
363283,
363284,
},
["[DNT] Low Progenitor Energy"] = {
363286,
},
["Espectadores"] = {
363287,
},
["Channel Pocopoc to Nascence Attendant Vehicle (DNT)"] = {
363288,
},
["Attendant Vehicle Found - Ping Pocopoc (DNT)"] = {
363289,
},
["No Círculo"] = {
363290,
},
["On 1st Platform (DNT)"] = {
363291,
},
["Cancel On Third Platform (DNT)"] = {
363292,
},
["Esmaga-rocha"] = {
363293,
363294,
},
["Ping Rubble - Locus Shift  (DNT)"] = {
363295,
},
["Cronoporte para a Guerra dos Gnolls"] = {
363296,
},
["Rato-da-gorja Destruidor de Almas Colossal"] = {
363297,
},
["Constelar"] = {
363298,
363629,
363869,
363870,
363871,
365277,
365282,
365286,
365552,
367273,
},
["Motor da Eternidade"] = {
363300,
363340,
363407,
363954,
368046,
368146,
368540,
368542,
368965,
},
["Laçando"] = {
363307,
365846,
},
["[DNT] Remove Aura"] = {
363308,
1222870,
1293796,
},
["[DNT] Cancel Summons and Debuffs"] = {
363309,
},
["Signo Misterioso"] = {
363311,
363345,
363347,
363348,
},
["Roped Bird [DNT]"] = {
363314,
},
["[DNT] Console 1 - Is Deactivated - Set Auto Reopen Console Timer"] = {
363316,
},
["Credit - Ingress Fragment 1 Acquired  [DNT]"] = {
363317,
},
["Credit - Ingress Fragment 2 Acquired  [DNT]"] = {
363318,
},
["Credit - Ingress Fragment 3 Acquired  [DNT]"] = {
363319,
},
["[DNT] Console 1 - Cypher No Longer Detected - Reopen Console"] = {
363320,
},
["Ping Rubble - Transport Symbol  (DNT)"] = {
363321,
},
["Ping Rubble - Ingress Phrase  (DNT)"] = {
363322,
},
["Cifra Ativa"] = {
363326,
},
["Tradutores Dimensionais"] = {
363327,
363328,
},
["Velocidade Bruta"] = {
363329,
},
["Autorrecriação"] = {
363330,
363429,
363430,
364311,
},
["Garras Inescapáveis"] = {
363332,
370718,
},
["Criatura"] = {
363335,
},
["Bênção de Azeroth"] = {
363337,
363338,
363339,
366401,
},
["[DNT] Console 2 - Is Deactivated - Set Auto Reopen Console Timer"] = {
363341,
},
["[DNT] Console 2 - Cypher No Longer Detected - Reopen Console"] = {
363342,
},
["Pocopoc Supimpa"] = {
363346,
366698,
},
["Gatilho da Bênção de Azeroth"] = {
363354,
},
["Desalinhamento de Protoforma"] = {
363356,
},
["Conjurar Diagrama de Protoforma"] = {
363357,
},
["[DNT] Console 1 - Cypher Detected - Inform Master Controller"] = {
363358,
},
["[DNT] Console 2 - Cypher Detected - Inform Master Controller"] = {
363359,
},
["Enviar Ping para Ninho"] = {
363373,
363383,
},
["Aspirando"] = {
363374,
},
["Passageiro do Guardião"] = {
363376,
364273,
},
["[DNT] High Progenitor Energy"] = {
363378,
},
["Aceleração Temporal"] = {
363379,
383418,
396195,
396204,
410327,
410332,
410394,
414496,
414600,
417581,
467768,
1230571,
},
["[DND] Cancel Auras"] = {
363380,
},
["Conjurar Diagrama de Protovida"] = {
363382,
},
["Modo Defensivo"] = {
363392,
},
["Converter Diagrama"] = {
363393,
},
["Crescendo Colisor"] = {
363394,
},
["Batida Dissonante"] = {
363396,
},
["[DNT] Teleporter"] = {
363398,
},
["Forjas Progenitoras"] = {
363404,
},
["Ataque Ártico"] = {
363411,
364383,
364384,
456230,
},
["Anéis do Predecessor"] = {
363412,
364393,
364394,
364395,
364465,
365467,
365593,
365603,
365607,
},
["Anéis da Gênese"] = {
363413,
363418,
363419,
363520,
363662,
364385,
364604,
365468,
365606,
365609,
365610,
365618,
365619,
365711,
366754,
368892,
},
["Carapaça Fractal"] = {
363414,
364229,
368671,
},
["Energia Fractal"] = {
363415,
363416,
},
["[DNT] Death Ping Boss"] = {
363417,
376731,
},
["[DNT] I Know Console 1 is Deactivated"] = {
363421,
},
["[DNT] I Know Wall Is Active"] = {
363422,
},
["[DNT] Energy Wall - Maintain Area Trigger for Active Wall Gossip"] = {
363423,
},
["[DNT] I Know Console 2 is Deactivated"] = {
363424,
},
["Uma Tarefa Simples"] = {
363425,
},
["Vela Apagada"] = {
363427,
},
["Feixe de Efêmera"] = {
363431,
363514,
363515,
363516,
},
["Checking Golden Orb [DNT]"] = {
363432,
},
["Interferência Temporal"] = {
363434,
},
["Evocar Vespoide"] = {
363436,
},
["Checking Golden Orb (Return) [DNT]"] = {
363437,
},
["Chapéu Poc"] = {
363442,
},
["Gatilho Geral 22"] = {
363443,
},
["Ativar Teste de Fase de Reserva"] = {
363444,
},
["Poc Test"] = {
363445,
},
["Cronoporte para a Guerra das Areias Cambiantes"] = {
363446,
},
["Coberto de Vespas"] = {
363450,
363452,
363454,
363459,
363461,
363473,
},
["Forja de Protovida"] = {
363451,
},
["Cronoporte para a Guerra dos Trolls"] = {
363453,
},
["Cronoporte para a Revolução Pandarênica"] = {
363455,
},
["Desativar Salto"] = {
363456,
},
["Teleporte: Chefe da Muralha"] = {
363457,
},
["Cronoporte para o Império Negro"] = {
363458,
413931,
},
["Teleporte: Dausegne"] = {
363460,
},
["[DNT] Progenitor Energy Sensor"] = {
363462,
},
["Teleporte: Concílio da Morte"] = {
363463,
},
["Teleporte: Lihuvim"] = {
363464,
},
["Teleporte: Skolex"] = {
363465,
},
["Núcleo Pequeno"] = {
363467,
363468,
},
["Sombra Viva"] = {
363469,
363574,
363578,
368101,
373381,
373383,
373384,
1221230,
},
["Missile Delayed AoE Test"] = {
363470,
363472,
},
["Núcleo Dominado"] = {
363476,
363551,
363553,
365632,
},
["Teleporte: Artífice Xy'mox"] = {
363477,
},
["Ressonador do Gladiador"] = {
363481,
363489,
363491,
370037,
},
["Pegue as Rédeas"] = {
363482,
363487,
363488,
363511,
366652,
},
["A Elite do Cartel"] = {
363485,
},
["Teleporte: Halondrus"] = {
363493,
},
["Até a Alvorada"] = {
363494,
},
["Encarnação Efêmera"] = {
363495,
},
["Alinhador do Arquiteto"] = {
363496,
363789,
363793,
},
["Infusão Umbrática"] = {
363497,
},
["Foice do Leão"] = {
363498,
363830,
},
["Teleporte: Anduin"] = {
363499,
},
["Ímpeto Flamejante"] = {
363500,
363508,
364476,
365199,
383634,
383637,
424343,
},
["Teleporte: Zovaal"] = {
363501,
},
["Teleporte: Senhores do Medo"] = {
363504,
},
["Teleporte: Rygelon"] = {
363505,
},
["Arranjo do Lócus Interior"] = {
363509,
},
["Maestria: Mãe da Vida"] = {
363510,
},
["Matéria Instável"] = {
363517,
363518,
365278,
366160,
366607,
368492,
},
["Égide Eterna do Gladiador"] = {
363522,
},
["Criação Maldita"] = {
363525,
},
["Batida Odiosa"] = {
363526,
363536,
},
["Definição de Todos os Pilares Dominados"] = {
363528,
},
["[DNT] Spike Ball Area Trigger"] = {
363529,
},
["Achatado"] = {
363530,
441011,
},
["Imprecação Devoradora do Gladiador"] = {
363532,
363581,
367746,
},
["Resplendor da Protoforma"] = {
363537,
363538,
},
["Baluarte Potencializado"] = {
363540,
363541,
411378,
},
["[DND] Upgrades - Talent - Cooldown reduction - Guardian"] = {
363546,
369273,
},
["[DND] Upgrades - Talent - Cooldown reduction - Guardian 2"] = {
363547,
369272,
},
["[DND] Upgrades - Talent - Cooldown reduction - Guardian 3"] = {
363548,
369271,
},
["[DND] Ability 2 Aura"] = {
363549,
},
["Console 01 Ativado"] = {
363550,
},
["Console 02 Ativado"] = {
363552,
},
["Console 03 Ativado"] = {
363554,
},
["Console 04 Ativado"] = {
363555,
},
["Desligar Consoles"] = {
363556,
},
["Rugido do Leão"] = {
363557,
363572,
},
["[DNT] Pretend Dead (Emerge Anim)"] = {
363559,
},
["Trolls"] = {
363568,
},
["[DND] Guardian Driver Enter"] = {
363570,
369491,
},
["[DNT] Blocked Chest Visual"] = {
363571,
367553,
},
["Decifradores Xy"] = {
363573,
363596,
},
["Jailer Moves Out Troops (DNT)"] = {
363577,
},
["[DND] Ability 3 Aura"] = {
363579,
},
["Reação Dissonante"] = {
363580,
},
["Estamos Saindo"] = {
363583,
363585,
},
["Teleportador Progenitor"] = {
363584,
},
["Barreira de Emergência"] = {
363586,
},
["[DNT] Broker X - Maintain Area Trigger for Enter Cave/Area One Liner"] = {
363588,
},
["Valsa Rúnica Infinita"] = {
363590,
364197,
364399,
366008,
},
["Rivalidade"] = {
363591,
364667,
364668,
},
["Gatilho de Tornado"] = {
363592,
364234,
364235,
364238,
364555,
364556,
},
["Antimatéria Instável"] = {
363593,
363597,
363598,
365279,
},
["Console Ativado"] = {
363605,
},
["Open Window: Explorer- Zip Line [DNT]"] = {
363606,
},
["Seta da Dominação"] = {
363607,
},
["Grânulo Cósmico"] = {
363612,
364337,
364338,
364564,
364566,
364586,
364599,
369695,
},
["Evocar Andarilho das Ruínas Forjado a Luz"] = {
363613,
},
["[DNT] Initialize Customization"] = {
363614,
},
["Construction Done [DNT]"] = {
363615,
},
["[DNT] Random Glyph A"] = {
363616,
},
["Gerar Núcleo - Pequeno"] = {
363618,
363623,
365233,
},
["Feixe de Tirolesa"] = {
363619,
},
["[DNT] Ping Vfx Bunny"] = {
363620,
},
["[DNT] Cancel Random Glyph Aura"] = {
363621,
},
["[DNT] Random Glyph B"] = {
363624,
},
["[DNT] Random Glyph C"] = {
363625,
},
["[DNT] Random Glyph D"] = {
363626,
},
["[DNT] Random Glyph E"] = {
363627,
},
["[DNT] Random Glyph F"] = {
363628,
},
["Assumir Forma"] = {
363635,
363636,
363637,
363993,
366936,
},
["Translocador Anciente"] = {
363638,
},
["Impacto de Fissura Rachando"] = {
363639,
363643,
363651,
363692,
363694,
363695,
},
["Núcleo Grande"] = {
363640,
363649,
},
["Aura do Vínculo do Impacto de Fissura"] = {
363641,
},
["Atualizar Configuração"] = {
363642,
},
["Gerar Núcleo - Grande"] = {
363645,
363647,
},
["Jailer's Attack on Zerith Mortis (DNT)"] = {
363654,
},
["Pés de Harmonização de Cifra"] = {
363655,
},
["Mente do Tormento"] = {
363656,
366971,
},
["Gerar Núcleo - Instável"] = {
363657,
363659,
367200,
},
["Teleportando-se"] = {
363660,
363944,
373184,
381356,
387905,
431518,
431519,
431520,
444066,
446917,
446921,
449851,
449852,
449853,
452737,
},
["[DNT] Automa Nudged"] = {
363661,
},
["Farnesim Fatal"] = {
363665,
363760,
364492,
},
["Trapaça Concentrada"] = {
363666,
364491,
},
["Bombardeiro Vil"] = {
363667,
363805,
364490,
},
["Interact (Summon Zip Line Bunny) [DNT]"] = {
363670,
},
["Cura da Alma"] = {
363672,
364470,
366779,
366780,
369064,
},
["O Sol Há de Brilhar Mais Uma Vez"] = {
363674,
364306,
364468,
364851,
},
["Propósito Glorioso"] = {
363675,
364304,
364305,
},
["Energia Desconstrutora"] = {
363676,
363795,
},
["Impacto Desconstrutor"] = {
363681,
},
["Lucidez Arcana"] = {
363682,
363683,
363685,
364539,
},
["Batida de Visgo"] = {
363686,
363764,
413923,
413934,
464285,
464336,
},
["Drop Treasure [DNT]"] = {
363700,
},
["Bufonídeo Paciente"] = {
363701,
365061,
},
["Protótipo de Saltador"] = {
363703,
365062,
},
["Tesouro Solto"] = {
363705,
},
["Bufonídeo Ferrugem"] = {
363706,
365063,
},
["Desenho Atormentado"] = {
363707,
363711,
363712,
363714,
},
["Revigoramento Vil"] = {
363713,
},
["Tempestade Súbita"] = {
363716,
},
["Sobrecarga das Proteções de Catalisador"] = {
363717,
},
["Kill Credit: Turn In Chest"] = {
363721,
},
["Turn-In Treasure Chest [DNT]"] = {
363722,
},
["Tormento em Loop"] = {
363725,
363726,
},
["Conversa Divina"] = {
363727,
},
["Essência Conectada"] = {
363728,
365337,
365339,
},
["Chá do Grande Afloramento"] = {
363733,
},
["Potencial Primordial"] = {
363734,
363911,
368686,
},
["Delimitador Voraz"] = {
363737,
},
["Destruição Enfurecida"] = {
363738,
364554,
},
["Diligência Cósmica"] = {
363739,
363741,
},
["Modify PE Timer [DNT]"] = {
363742,
},
["Tempestinha Conjurado"] = {
363750,
373546,
},
["Modify PE Progress [DNT]"] = {
363751,
},
["Materializando"] = {
363753,
473504,
1272301,
},
["Channel: Lightning Storm [DNT]"] = {
363756,
386112,
419615,
},
["Channel: Water Orb [DNT]"] = {
363761,
},
["[DNT] Teleport Corpses"] = {
363762,
363763,
365863,
},
["Subcorrenteza"] = {
363768,
363769,
363770,
},
["Rajadas Selvagens"] = {
363775,
363778,
},
["[DNT] Ongoing Boss"] = {
363776,
},
["[DNT] Ping Wave Controller Boss"] = {
363777,
},
["Raio Cortante"] = {
363780,
},
["Primalist Amplifier - Storm"] = {
363781,
},
["[DND] Cypher Console Decal - Verbal 2"] = {
363784,
},
["Escravizar a Tempestade"] = {
363785,
},
["Projétil da Tempestade"] = {
363787,
},
["Interação com Pocopoc"] = {
363790,
},
["Area Trigger: Tornado [DNT]"] = {
363791,
},
["Ordem: Destruição"] = {
363797,
},
["[DNT] Elder Ara Missile"] = {
363798,
363807,
},
["Pedra de Regresso Dominada"] = {
363799,
},
["[DNT] Reforging RP"] = {
363801,
},
["Florescer Efêmero"] = {
363813,
},
["Swimming"] = {
363815,
},
["Raiz Intumescida"] = {
363816,
365553,
372552,
},
["Calor Infernal"] = {
363817,
},
["[DNT] Override Trigger"] = {
363820,
},
["Feixe de Raiz Intumescida"] = {
363822,
},
["Abra a Pedra de Pórtico"] = {
363824,
363825,
},
["[DNT] Kill Credit: Open Ancient Waystone"] = {
363826,
},
["[DNT] Ping Rare"] = {
363828,
},
["Alma Sangrando"] = {
363831,
},
["Operário Amadurecido"] = {
363836,
363838,
},
["Desaparecimento de Dragador"] = {
363841,
},
["Carregando Artefato"] = {
363845,
411075,
411077,
},
["Player Tester [DNT]"] = {
363846,
363847,
},
["Despawn Demons [DNT]"] = {
363848,
},
["Demon Tester [DNT]"] = {
363849,
363850,
},
["Invasion!"] = {
363851,
363852,
363853,
363854,
363855,
363856,
},
["Firim Stand [DNT]"] = {
363857,
},
["Visual: Shaper Interacting with Orb [DNT]"] = {
363860,
},
["Nuvem Efêmera"] = {
363861,
},
["Cancel - Carry Orb (DNT)"] = {
363864,
},
["Lócus de Arranjos de Prócer"] = {
363867,
},
["Evacuado"] = {
363868,
},
["Evocar Escavador"] = {
363874,
363875,
},
["Efeito de Script"] = {
363876,
},
["Automa Escavador"] = {
363877,
363878,
},
["Batida Ecoante"] = {
363879,
363884,
363934,
},
["Analise os Ataques"] = {
363888,
},
["Analisado"] = {
363891,
},
["Arquétipo da Descoberta"] = {
363894,
},
["Evocar Bolvar"] = {
363901,
363902,
363903,
363904,
},
["Solo Mix"] = {
363905,
363908,
369691,
392133,
392794,
392795,
392796,
},
["[DND] Cypher Console Decal - Interface 2"] = {
363909,
},
["montar"] = {
363910,
},
["Empilhamento"] = {
363913,
363917,
364553,
366769,
},
["Evocar Táxi de Firim"] = {
363914,
},
["Escamas de Obsidiana"] = {
363916,
},
["[DND] Cypher Console Decal - Glyphic 2"] = {
363921,
},
["Energia Primordial"] = {
363924,
368685,
},
["Caça ao Tesouro"] = {
363925,
},
["[DND] Upgrades - Talent - Cooldown reduction"] = {
363929,
369456,
},
["Detonação Reverberante"] = {
363938,
},
["Eu Passado"] = {
363940,
371803,
371869,
419430,
470785,
471109,
},
["[PH] Pocopoc Zone Ability Skill"] = {
363942,
},
["Crepúsculo Manifesto"] = {
363943,
},
["[DNT] Orb of Transference"] = {
363946,
},
["Técnica Imortal"] = {
363949,
364557,
364676,
},
["Avatar da Destruição"] = {
363950,
387159,
456975,
1245089,
},
["Pacto do Diabrete Malicioso"] = {
363951,
364198,
},
["Crescente Calamitoso"] = {
363953,
364320,
364322,
},
["Salto 2 para Esfera"] = {
363956,
},
["Salto 3 para Esfera"] = {
363957,
},
["Aproxime-se do Mestre de Relíquias"] = {
363958,
},
["Aproxime-se da Relíquia 2"] = {
363959,
},
["Aproxime-se de Relíquia 3"] = {
363960,
},
["Égide Cristalina"] = {
363962,
},
["Proteção Cristalina"] = {
363963,
},
["Terraformação"] = {
363967,
363974,
363980,
364048,
364051,
},
["Abrir Alçapão"] = {
363969,
374055,
374056,
},
["Seta de Terraformação"] = {
363975,
363979,
364050,
},
["Fechar Alçapão"] = {
363978,
},
["Recomposição Dracônica"] = {
363986,
},
["SmokeTest - DO NOT TOUCH - Area Trigger Mastery Aura"] = {
363987,
},
["Cosmic Aura [DNT]"] = {
363988,
},
["Evocar Ebyssian"] = {
363990,
363991,
364223,
364224,
377919,
377943,
},
["Cancelar Stellagosa"] = {
363992,
},
["Alma Abençoada"] = {
363995,
},
["Pulso Terrível"] = {
363999,
364009,
},
["Cancelar Luz de Buraco"] = {
364003,
},
["Olhos em Brasa"] = {
364006,
386486,
1242502,
1266492,
1315375,
},
["Reforços de Hiperluz"] = {
364008,
364016,
364017,
364018,
364019,
364021,
364046,
364047,
364049,
364052,
364976,
369626,
},
["[DND] Upgrades - Talent - Cooldown reduction 2"] = {
364011,
369457,
},
["[DND] Upgrades - Talent - Cooldown reduction 3"] = {
364012,
369458,
},
["Deslocamento de Fundição"] = {
364013,
},
["Channel: Earth Spikes [DNT]"] = {
364022,
375412,
419617,
},
["Channel: Lava Ball [DNT]"] = {
364026,
},
["Alma Ferida"] = {
364029,
365445,
},
["Channel: Fire Pillar [DNT]"] = {
364032,
376295,
},
["Ascensão de Hiperluz"] = {
364039,
364040,
367509,
},
["Aliotha"] = {
364042,
},
["[DNT] Stay Awhile RP"] = {
364053,
381277,
385931,
},
["Resíduo Efêmero"] = {
364059,
},
["[DNT] First Conversation"] = {
364065,
},
["[DNT] Third Conversation"] = {
364066,
},
["[DNT] Second Conversation"] = {
364070,
},
["Degenerar"] = {
364073,
364092,
369668,
},
["Realimentação de Estase"] = {
364074,
374633,
},
["Channel Temporal Orb [DNT]"] = {
364076,
364077,
370362,
},
["Evocar Cinzamalho"] = {
364078,
364079,
},
["[DNT] On Approach Conversation"] = {
364080,
},
["Enviar Ping aos Fordragons"] = {
364083,
},
["Concentrando de Chá de Cardo Potente"] = {
364085,
},
["Despojo Vantajoso"] = {
364086,
364355,
},
["Explosão Cósmica"] = {
364087,
364467,
},
["Espírito da Marca Esquiva"] = {
364088,
},
["Pisada de Draven"] = {
364091,
368211,
},
["Feixe de Degeneração"] = {
364096,
},
["Palmilhas Evasivas"] = {
364097,
},
["Channel: Carry Supplies (Sack01/02 + Crate01/02) [DNT]"] = {
364100,
},
["Channel: Carry Sack (Sack01/02) [DNT]"] = {
364102,
},
["Channel: Carry Crate (Crate01/02) [DNT]"] = {
364103,
364352,
366378,
},
["[DNT] Geyser Trigger"] = {
364104,
},
["Imprimindo"] = {
364109,
364110,
},
["Estilhaçar Esfera"] = {
364111,
364114,
},
["Gatilhos de Impressora"] = {
364112,
364113,
},
["Channel: Water [DNT]"] = {
364115,
},
["Channel: Storm [DNT]"] = {
364116,
},
["Channel: Lava [DNT]"] = {
364117,
},
["Channel: Fire [DNT]"] = {
364118,
1298177,
},
["Channel: Earth [DNT]"] = {
364119,
407938,
},
["Senhores do Pavor"] = {
364120,
364123,
},
["Channel: Earth to Target [DNT]"] = {
364121,
},
["Channel: Fire to Target [DNT]"] = {
364122,
421149,
},
["Channel: Lava to Target [DNT]"] = {
364124,
372714,
376855,
392906,
392967,
436627,
452570,
},
["Channel: Storm to Target [DNT]"] = {
364126,
},
["Channel: Water to Target [DNT]"] = {
364127,
371654,
},
["Channel: Water from Target [DNT]"] = {
364128,
},
["Channel: Storm from Target [DNT]"] = {
364129,
},
["Channel: Lava from Target [DNT]"] = {
364130,
},
["Channel: Fire from Target [DNT]"] = {
364131,
},
["Channel: Earth from Target [DNT]"] = {
364132,
},
["Channel: Eat From Bowl [DNT]"] = {
364135,
},
["[DNT] Geyser Bunny Spawn"] = {
364136,
},
["Cosmetic - Eat/Drink (Trigger Emote) (ANIM KIT)"] = {
364137,
},
["Channel: Eat From Bowl (SitGround) [DNT]"] = {
364139,
},
["Channel: Eat From Bowl (SitChairHigh) [DNT]"] = {
364140,
},
["Encontre o Grânulo da Gênese"] = {
364141,
364143,
},
["Channel: Drink Bottle [DNT]"] = {
364145,
},
["Channel: Drink Bottle (SitGround) [DNT]"] = {
364146,
},
["[DND] Upgrades - Talent - Verbal 2 - Muted Jiro - Rank 2"] = {
364148,
},
["Channel: Drink Bottle (SitChairHigh) [DNT]"] = {
364149,
},
["[DND] Upgrades - Talent - Verbal 2 - Muted Jiro - Rank 3"] = {
364150,
},
["[DND] Upgrades - Talent - Verbal 2 - Muted Jiro - Rank 4"] = {
364151,
},
["Channel: Show-Off (Fire) [DNT]"] = {
364153,
1237854,
},
["Grânulo Catalizador"] = {
364154,
364191,
},
["Urro da Morte"] = {
364157,
},
["[DND] Upgrades - Talent - Glyphic 2 - Cost Decrease - Rank 1"] = {
364158,
},
["[DND] Upgrades - Talent - Verbal 2 - Muted Jiro - Rank 1"] = {
364160,
},
["[DND] Upgrades - Talent - Interface 1 - Increase Energy Cap - Rank 1"] = {
364166,
},
["[DND] Upgrades - Talent - Interface 1 - Increase Energy Cap - Rank 2"] = {
364168,
},
["[DND] Upgrades - Talent - Interface 1 - Increase Energy Cap - Rank 3"] = {
364169,
},
["Grânulo de Gênese Instável"] = {
364170,
},
["Queimadura Ácida Encantada"] = {
364171,
},
["Channel: Show-Off (Lava) [DNT]"] = {
364172,
},
["Evocar Dardejante Ambistano"] = {
364174,
},
["Evocar Escaravídeo Feroz"] = {
364176,
},
["Channel: Show-Off (Earth) [DNT]"] = {
364177,
},
["Evocar Galinídeo Violento"] = {
364178,
},
["Channel: Show-Off (Storm) [DNT]"] = {
364179,
376174,
},
["Evocar Multifrango"] = {
364181,
},
["Evocar Geoelemental Estabilizado"] = {
364182,
},
["Evocar Água-viva Aterradora"] = {
364184,
},
["[DNT] Kill Credit: Orb Picked Up"] = {
364186,
},
["Channel: Show-Off (Water) [DNT]"] = {
364188,
},
["[DNT] Door FX"] = {
364192,
369738,
369742,
369743,
},
["Evocar Protocosquinhas"] = {
364193,
},
["Kozinha"] = {
364195,
375910,
384679,
},
["Channel: Read Scroll [DNT]"] = {
364199,
},
["Channel: Read Scroll (SitGround) [DNT]"] = {
364200,
1277280,
},
["Channel: Read Scroll (SitChairHigh) [DNT]"] = {
364201,
},
["Ping Self and Summons 1 [DNT]"] = {
364202,
},
["Channel: Scroll Ritual (Water) [DNT]"] = {
364203,
},
["Raízes Estrondosas"] = {
364210,
364215,
},
["[DNT] Teleport Inside Storeroom (Quest)"] = {
364211,
},
["Channel: Scroll Ritual (Earth) [DNT]"] = {
364218,
},
["Golpe de Desconstrução"] = {
364219,
},
["Channel: Scroll Ritual (Fire) [DNT]"] = {
364220,
419618,
},
["Channel: Scroll Ritual (Lava) [DNT]"] = {
364221,
},
["Channel: Scroll Ritual (Storm) [DNT]"] = {
364222,
},
["Cancelar Ebyssian"] = {
364225,
},
["Força do Rebanho"] = {
364230,
364232,
364233,
},
["Enviar Ping a Si"] = {
364242,
419373,
},
["Tumba Eterna"] = {
364243,
364244,
364245,
364246,
},
["Zelo das Trevas"] = {
364247,
364248,
},
["Evocar Leporídeo Saltador"] = {
364251,
},
["Evocar Microlicídeo"] = {
364252,
},
["Evocar Arquétipo da Vigilância"] = {
364254,
},
["Evocar Ameaça Viperídea"] = {
364256,
},
["[DNT] Hold Basket"] = {
364258,
370796,
},
["Evocar Arquétipo da Renovação"] = {
364259,
},
["Ao Abandonar Sem Parar"] = {
364264,
377607,
},
["Recomposição Primordial"] = {
364266,
364277,
},
["Decomposição Estelar"] = {
364267,
364381,
364382,
368524,
368525,
},
["Onda Germinante"] = {
364269,
364272,
364280,
364281,
364284,
364285,
},
["[DNT] Teleport Inside Storeroom"] = {
364274,
},
["[DNT] Transference"] = {
364275,
364279,
},
["Tumor Carnívoro"] = {
364276,
},
["[DNT] Teleport Outside Storeroom"] = {
364278,
},
["Desaparecimento de Evocações de Chamado"] = {
364286,
368889,
},
["[DNT] Oracle Dodecahedron VFX"] = {
364287,
},
["Natureza Reforjada"] = {
364290,
364291,
364313,
364314,
364315,
364326,
364327,
},
["[DNT] Teleport Tahli"] = {
364293,
364294,
},
["[DNT] Inside Cradle"] = {
364295,
},
["[DNT] Inside Hallway"] = {
364296,
},
["Barreira Efêmera"] = {
364312,
365036,
366151,
368809,
},
["Essência Avassaladora"] = {
364318,
},
["Fuga Cósmica"] = {
364321,
364323,
},
["Channel: Carry Barrel (Barrel01) [DNT]"] = {
364324,
},
["Remendão Avançado"] = {
364328,
},
["Bênção do Bronze"] = {
364342,
381732,
381741,
381746,
381748,
381749,
381750,
381751,
381752,
381753,
381754,
381756,
381757,
381758,
432652,
432655,
432658,
432674,
442744,
},
["[DNT] Hold Torch"] = {
364346,
},
["Ritual de Ruína"] = {
364349,
364433,
387156,
387157,
},
["Bolha Segura"] = {
364351,
},
["Bênção do Gral"] = {
364353,
},
["Lihuvim"] = {
364357,
367147,
367148,
369554,
370106,
},
["Chamado da Dominação"] = {
364359,
364731,
365592,
},
["[DNT] Devourer Boss Transform"] = {
364360,
},
["Desenho do Arquiteto"] = {
364362,
},
["[DNT] Domination Decay"] = {
364364,
364366,
364367,
},
["Florir da Renovação"] = {
364365,
364686,
},
["Crescimento Brotante"] = {
364368,
},
["[DNT] Stabbed With Maw Weapons"] = {
364369,
},
["Barragem da Belonave"] = {
364373,
},
["Barragem de Hiperluz"] = {
364376,
},
["Glimmercane Outside Untamed Verdure [DNT]"] = {
364377,
},
["Evocar Lumenala"] = {
364378,
},
["Manter Evocação: Lumenala"] = {
364379,
},
["Colapso Gravitacional"] = {
364386,
364419,
364420,
1239089,
1239095,
1239098,
1255453,
},
["Channel: Carry Egg (Random color) [DNT]"] = {
364398,
},
["Channel: Carry Dragon Crystal Focus [DNT]"] = {
364400,
},
["Channel: Carry Egg (Black 01) [DNT]"] = {
364402,
},
["Channel: Carry Egg (Blue 01) [DNT]"] = {
364403,
},
["[DNT] Start Puzzle"] = {
364404,
364410,
364412,
},
["Channel: Carry Egg (Bronze 01) [DNT]"] = {
364405,
},
["Channel: Carry Egg (Green 01) [DNT]"] = {
364406,
},
["Channel: Carry Egg (Red 01) [DNT]"] = {
364407,
},
["Sopro do Cosmos"] = {
364415,
},
["Fonte Grandiosa"] = {
364417,
},
["Punhos do Primordium"] = {
364418,
},
["Impacto Dilacerante"] = {
364421,
},
["Barragem de Luz Sólida"] = {
364422,
},
["Pilar Celestial"] = {
364423,
365478,
},
["Mente Sombria"] = {
364424,
373226,
},
["Marca do Cartel"] = {
364426,
366183,
},
["Conhecimento"] = {
364427,
469926,
1264999,
1265003,
1265614,
1265615,
1265616,
1265617,
1265618,
1265619,
1265620,
1265621,
1265713,
1265714,
1265715,
},
["Do Crepúsculo"] = {
364428,
},
["Clarão de Hiperluz"] = {
364429,
366189,
},
["Ping Self and Summons 2 [DNT]"] = {
364430,
},
["Ping Self and Summons 3 [DNT]"] = {
364431,
},
["Fusão Nuclear de Antimatéria"] = {
364432,
},
["Ping Self and Summons 4 [DNT]"] = {
364434,
},
["Ping Self and Summons 5 [DNT]"] = {
364435,
},
["Arrancado do Portal"] = {
364436,
387485,
},
["Malícia Deliberada"] = {
364437,
387056,
},
["Agitado"] = {
364439,
},
["Definir Layout do Andar P2"] = {
364441,
},
["Ataque de Hiperluz"] = {
364442,
366758,
366759,
},
["Echo"] = {
364446,
},
["Autodesarmamento (2 s)"] = {
364450,
},
["Gnomésia Pinhadeiro"] = {
364451,
},
["Víveres Versáteis de Zovaal"] = {
364474,
364479,
364484,
},
["Teleporte: Terminal Cósmico"] = {
364475,
},
["Ressonância de Pocopoc"] = {
364477,
365159,
},
["Visão Zereth"] = {
364480,
},
["Coro Atormentado"] = {
364482,
364483,
},
["[DNT] Summon Mi"] = {
364486,
},
["Drenar Esperança"] = {
364494,
364495,
364496,
},
["[DNT] Third Quest Started"] = {
364498,
},
["[DNT] Second Quest Started"] = {
364499,
},
["[DNT] Cancel Third Quest Aura"] = {
364500,
},
["[DNT] Cancel Second Quest Aura"] = {
364501,
},
["[DNT] First Quest Started"] = {
364505,
},
["[DNT] Cancel First Quest Aura"] = {
364506,
},
["Janela Aberta: Área de Criação de Vikthrus"] = {
364510,
},
["Sangue Devorador"] = {
364511,
364520,
364522,
364530,
364923,
},
["Aparecimento de Expressão"] = {
364513,
},
["Entrar no Transporte"] = {
364515,
},
["Víveres Versáteis de Zovaal x 2"] = {
364516,
},
["Víveres Versáteis de Zovaal x 3"] = {
364517,
},
["Víveres Versáteis de Zovaal x 4"] = {
364518,
},
["Feixe de Jiro"] = {
364519,
},
["Kill Credit: Find a Schematic"] = {
364521,
},
["Reintegração de Diagrama: Dardejante Ambistano"] = {
364524,
},
["Descriar"] = {
364525,
364582,
364583,
1252047,
1252054,
1252130,
},
["[DNT] Despawn Will Farming"] = {
364526,
},
["Dardejante Ambistano"] = {
364527,
},
["Comer Sopa"] = {
364529,
},
["[DNT] Memory Chamber"] = {
364532,
368991,
},
["[DNT] AICast: Despawn Personal Phase"] = {
364533,
},
["Choice: Set Enchanting State (DNT)"] = {
364534,
},
["[DNT] Submerged"] = {
364536,
368267,
374065,
464951,
1230360,
1251658,
1265926,
},
["[DNT] Broker Vanish"] = {
364537,
},
["Percepção do Atirador de Elite"] = {
364538,
},
["Percepção do Atirador de Elite x 2"] = {
364542,
},
["Percepção do Atirador de Elite x 3"] = {
364543,
},
["Percepção do Atirador de Elite x 4"] = {
364545,
},
["Arquétipo da Metamorfose"] = {
364549,
},
["[DNT] Summon Wind Eagle"] = {
364550,
},
["Arquétipo da Sobrevivência"] = {
364551,
},
["Failed (DNT)"] = {
364552,
},
["[DNT] Cancel Memory Chamber"] = {
364560,
},
["Núcleo Médio"] = {
364561,
364619,
},
["Gerar Núcleo - Médio"] = {
364562,
364565,
365254,
},
["Arquétipo do Movimento"] = {
364568,
},
["Arquétipo da Satisfação"] = {
364570,
},
["Arquétipo da Animação"] = {
364571,
},
["Arquétipo da Concentração"] = {
364572,
},
["Arquétipo da Renovação"] = {
364573,
},
["Vínculo da Armadilha de Estase"] = {
364574,
364575,
},
["Arquétipo da Multiplicidade"] = {
364576,
364677,
},
["Arquétipo da Vigilância"] = {
364578,
},
["Arquétipo da Astúcia"] = {
364580,
},
["Arquétipo da Predação"] = {
364581,
},
["Arquétipo da Serenidade"] = {
364584,
},
["Arquétipo da Malícia"] = {
364585,
},
["Channel: Lava (ChannelCastOmni) [DNT]"] = {
364588,
376861,
},
["Evocar: Conduto da Alma"] = {
364589,
},
["Reverse Cast Ride Seat 1 (SUMMON RIDE ME)"] = {
364590,
},
["[DNT] Set Keystone Map: Tazavesh: Streets"] = {
364594,
},
["[DNT] Set Keystone Map: Tazavesh: Gambit"] = {
364595,
},
["[DNT] Light Infused"] = {
364596,
},
["[DNT] On Accept"] = {
364602,
1270442,
},
["Ataque Unificado"] = {
364603,
},
["[DND] Upgrades - Talent - Interface 1 - Aggressive Coroutines - Rank 1"] = {
364605,
},
["[DND] Upgrades - Talent - Interface 1 - Aggressive Coroutines - Rank 2"] = {
364606,
},
["[DND] Upgrades - Talent - Interface 1 - Aggressive Coroutines - Rank 3"] = {
364607,
},
["[DND] Upgrades - Talent - Interface 1 - Supportive Coroutine - Rank 1"] = {
364609,
},
["[DND] Upgrades - Talent - Interface 1 - Supportive Coroutine - Rank 2"] = {
364610,
},
["[DND] Upgrades - Talent - Interface 1 - Supportive Coroutine - Rank 3"] = {
364611,
},
["Sair de Transporte"] = {
364612,
},
["Eco da Destruição"] = {
364614,
364615,
},
["Ecos da Destruição"] = {
364617,
},
["Ativar Cena"] = {
364618,
364969,
},
["[DND] Upgrades - Talent - Interface 1 - Core as Vehicle Mount - Rank 1"] = {
364620,
},
["[DND] Upgrades - Talent - Interface 1 - Core as Vehicle Mount - Rank 2"] = {
364621,
},
["Consumição Final"] = {
364622,
364627,
},
["Fenda da Matriz"] = {
364623,
},
["Berloque Infundido no Arcano"] = {
364624,
},
["[DND] Upgrades - Talent - Verbal 2 - Stat Increase - Rank 1"] = {
364625,
},
["[DND] Upgrades - Talent - Verbal 2 - Stat Increase - Rank 2"] = {
364626,
},
["Alertar o Rebanho"] = {
364628,
},
["[DND] Upgrades - Talent - Verbal 2 - Stat Increase - Rank 3"] = {
364629,
},
["Infernal Core"] = {
364630,
364638,
},
["[DNT] Primus Cast"] = {
364631,
},
["Cajado Encantado"] = {
364632,
},
["[DND] Upgrades - Talent - Verbal 2 - Take Over Time - Rank 1"] = {
364633,
},
["[DND] Upgrades - Talent - Verbal 2 - Take Over Time - Rank 2"] = {
364634,
},
["Revelar Nodos de Táxi"] = {
364635,
},
["[DND] Upgrades - Talent - Verbal 2 - Take Over Time - Rank 3"] = {
364636,
},
["Unidade"] = {
364642,
364738,
364743,
364758,
364814,
364824,
364852,
364857,
364911,
364922,
364929,
364939,
387431,
},
["[DND] Upgrades - Talent - Verbal 2 - Energy Gain Freq - Rank 1"] = {
364651,
},
["[DND] Upgrades - Talent - Verbal 2 - Energy Gain Freq - Rank 2"] = {
364653,
},
["[DND] Upgrades - Talent - Verbal 2 - Energy Gain Freq  - Rank 3"] = {
364654,
},
["[DNT] Librarian Quest Started"] = {
364655,
},
["[DNT] Completed Librarian Quest"] = {
364656,
},
["Portal do Refúgio"] = {
364657,
},
["Teach Taxi Node - Resonant Peaks (DNT)"] = {
364659,
},
["Ativa o Nodo de Transporte: Berço da Gênese Beta"] = {
364660,
},
["Dervixeano"] = {
364661,
364662,
},
["Infusão Prolongada"] = {
364663,
},
["Escaravídeo Feroz"] = {
364665,
},
["Erupções Subterrâneas"] = {
364666,
364919,
364921,
364932,
365201,
},
["Channel: Lava Pool [DNT]"] = {
364671,
376070,
},
["Orbe de Lava"] = {
364672,
412221,
424895,
424901,
427365,
427366,
427367,
427368,
427369,
427370,
},
["Channel: Earth (CustomSpell03) [DNT]"] = {
364673,
},
["Channel: Earth (ChannelCastOmni) [DNT]"] = {
364674,
},
["Morte Imponente"] = {
364675,
},
["Multifrango"] = {
364679,
},
["Channel: Earth Orb (Can Move) [DNT]"] = {
364680,
},
["Channel: Earth Pool [DNT]"] = {
364682,
},
["Arremessando"] = {
364685,
452524,
452530,
452543,
452563,
456128,
1214702,
1277715,
1291389,
1291602,
},
["Galinídeo Violento"] = {
364687,
},
["Geoelemental Estabilizado"] = {
364688,
},
["Núcleo Onipotencial"] = {
364689,
},
["Eco Ressonante"] = {
364690,
466505,
},
["Protocosquinha"] = {
364691,
},
["Sombras de Início Rápido"] = {
364692,
},
["Orbe da Terra"] = {
364694,
374084,
},
["Água-viva Aterradora"] = {
364695,
},
["Lançar Remédio Fitoterápico"] = {
364696,
},
["Microlicídeo"] = {
364697,
},
["Conchita"] = {
364698,
},
["Ameaça Viperídea"] = {
364699,
},
["Vombate Escavador"] = {
364700,
},
["Leporídeo Saltador"] = {
364703,
},
["[DNT] Holding Orb"] = {
364708,
},
["Reintegração de Diagrama: Escaravídeo Feroz"] = {
364732,
},
["Elementos Estilhaçados"] = {
364736,
},
["Herbalmente Agravado"] = {
364737,
},
["Fragmentos dos Chifres Anciãos"] = {
364742,
},
["Reintegração de Diagrama: Multifrango"] = {
364744,
},
["Reintegração de Diagrama: Galinídeo Violento"] = {
364745,
},
["Reintegração de Diagrama: Geoelemental Estabilizado"] = {
364746,
},
["Reintegração de Diagrama: Núcleo Onipotencial"] = {
364747,
},
["Reintegração de Diagrama: Eco Ressonante"] = {
364749,
},
["Reintegração de Diagrama: Protocosquinha"] = {
364753,
},
["Reintegração de Diagrama: Água-viva Aterradora"] = {
364756,
},
["Reintegração de Diagrama: Leporídeo Saltador"] = {
364757,
},
["Reintegração de Diagrama: Microlicídeo"] = {
364759,
},
["Reintegração de Diagrama: Conchita"] = {
364760,
},
["Lazulathel"] = {
364761,
364762,
},
["Reintegração de Diagrama: Ameaça Viperídea"] = {
364763,
},
["Reintegração de Diagrama: Vombate Escavador"] = {
364764,
},
["Caça ao Lobo"] = {
364769,
364886,
},
["[DNT] Pick Up & Carry Orb In Front"] = {
364771,
},
["Feitiço do Ícone do Treco da Runa 1 de Progenitor (ADC)"] = {
364772,
},
["Feitiço do Ícone de Widget da Runa 4 de Progenitor (ADC)"] = {
364775,
},
["Feitiço do Ícone de Widget da Runa 8 de Progenitor (ADC)"] = {
364776,
},
["Corpse Catcher Resonant Peaks [DNT]"] = {
364783,
},
["Cancel Aura Stacks - Progenitor Power - 30 (DNT)"] = {
364789,
},
["Force Learn Taxi Nodes from Area  [DNT]"] = {
364790,
},
["Treasure 1 Locus Gained - Player [DNT]"] = {
364793,
},
["Treasure 2  Locus Gained - Player [DNT]"] = {
364794,
},
["Treasure 3  Locus Gained - Player [DNT]"] = {
364795,
},
["Treasure 4  Locus Gained - Player [DNT]"] = {
364796,
},
["Treasure 5  Locus Gained - Player [DNT]"] = {
364797,
},
["Progenitor Rune 3 Widget Icon Spell (DNT)"] = {
364798,
},
["Progenitor Rune 2 Widget Icon Spell (DNT)"] = {
364799,
},
["Progenitor Rune 5 Widget Icon Spell (DNT)"] = {
364800,
},
["Progenitor Rune 6 Widget Icon Spell (DNT)"] = {
364801,
},
["Progenitor Rune 7 Widget Icon Spell (DNT)"] = {
364802,
},
["Progenitor Rune 9 Widget Icon Spell (DNT)"] = {
364803,
},
["Progenitor Rune 10 Widget Icon Spell (DNT)"] = {
364804,
},
["Progenitor Rune 11 Widget Icon Spell (DNT)"] = {
364805,
},
["Progenitor Rune 12 Widget Icon Spell (DNT)"] = {
364806,
},
["Efusão Irresistível"] = {
364808,
},
["Barreira de Essência"] = {
364811,
},
["Proteção Cósmica"] = {
364822,
458247,
458262,
},
["Exilado"] = {
364829,
},
["Golpes Degredados"] = {
364830,
},
["Interesse Vivaz"] = {
364831,
368051,
},
["Projeção Pecaminosa"] = {
364839,
364840,
364865,
364866,
364867,
},
["Núcleo Rachado"] = {
364843,
364845,
},
["Acionar"] = {
364846,
368801,
368804,
368887,
369119,
},
["Projeções Pecaminosas"] = {
364850,
},
["Dismiss Real Core Bot (DNT)"] = {
364862,
},
["Revelar Anomalia"] = {
364871,
},
["Ping de Poco Oeste"] = {
364887,
},
["Ataque Ilusório"] = {
364888,
364889,
364890,
364891,
},
["Channel: Lightning to Target PRECAST TEST [DNT]"] = {
364894,
},
["[DND] Cypher Currency - Aura Regen - MAIN"] = {
364896,
},
["[DNT] Skolex Beauty Stuff 2"] = {
364898,
},
["[DND] Cypher Currency - Cancel Aura Stacks"] = {
364901,
},
["Ping de Poco Sudoeste"] = {
364903,
},
["Feixe Pré-lançamento"] = {
364907,
},
["Ping de Poco Sul"] = {
364909,
},
["Poder Umbrático"] = {
364920,
365097,
},
["Asas Levadas pelo Vento"] = {
364941,
365041,
},
["Subir no Jiro Primordial"] = {
364946,
364947,
},
["Ativador de Área da Guarda Fiel"] = {
364956,
},
["[DNT] AIcast Attuning"] = {
364958,
},
["Flashback: Livre Arbítrio 03"] = {
364964,
},
["[DNT] AIcast AiCast Attuning"] = {
364965,
},
["Jiro Resgatado"] = {
364968,
},
["[DNT] Boss Emote - Jiro Will Not Leave"] = {
364973,
},
["Muralha de Tempestade"] = {
364974,
393467,
},
["[DNT] Mine Visuals"] = {
364980,
},
["[DND] Pocopoc Energy"] = {
364981,
},
["Feridas Penetrantes"] = {
364985,
},
["Adiciona Ping de Verificação"] = {
364989,
364990,
},
["Forma de Energia"] = {
364991,
365004,
465379,
471555,
1214803,
1214817,
1214894,
1214895,
1214913,
1215306,
},
["Sombras Manifestantes"] = {
364996,
367881,
},
["Lançar Grânulo"] = {
364997,
364998,
},
["Cristalizado"] = {
364999,
},
["Test <DNT>"] = {
365003,
},
["Atrair Faísca"] = {
365009,
365016,
365192,
},
["Fagulha Cósmica"] = {
365011,
},
["Palavra de Dominação: Escudo"] = {
365013,
},
["Estrela Perversa"] = {
365017,
365021,
365024,
365030,
365112,
365992,
366674,
373057,
373060,
},
["Supernova Efêmera"] = {
365018,
},
["Meleca Paralisante"] = {
365020,
365225,
},
["Exército da Trapaça"] = {
365022,
365025,
365026,
},
["Chef Pocopoc"] = {
365023,
},
["Pelagos de Novo"] = {
365027,
365028,
},
["Ad Astra"] = {
365031,
365032,
367776,
367777,
},
["Florescer Revigorante"] = {
365037,
365038,
365306,
365308,
366846,
},
["Reflexões Sombrias"] = {
365039,
365120,
365121,
365451,
},
["Pisada de Comando"] = {
365044,
365053,
},
["[DNT] Start KalirConvo"] = {
365054,
},
["10.0 The Forbidden Reach - Raszageth the Storm-Eater Trigger 002 (Visual)"] = {
365059,
},
["Tempestade Cegante"] = {
365060,
},
["Conclua Missões do Capítulo 4 Estágio 8"] = {
365066,
},
["Calamidade Varredora"] = {
365067,
365152,
365154,
365156,
},
["[DNT] Taelia Stand"] = {
365069,
},
["Flashback: Livre Arbítrio 02"] = {
365075,
},
["[DNT] Backup Award Kill Credit"] = {
365081,
365111,
},
["Reintegração de Diagrama: Cervídeo Régio Pálido"] = {
365082,
},
["Reintegração de Diagrama: Corcel de Zereth Fendido"] = {
365084,
},
["Reintegração de Diagrama: Corremorte"] = {
365085,
},
["Reintegração de Diagrama: Vespoide Esvoaçante"] = {
365086,
},
["Reintegração de Diagrama: Vespoide Asas-de-bronze"] = {
365087,
},
["Reintegração de Diagrama: Zum"] = {
365088,
},
["Reintegração de Diagrama: Malvadeza Forjada"] = {
365089,
},
["Reintegração de Diagrama: Caçador Asa do Deserto"] = {
365090,
},
["Reintegração de Diagrama: Rapinante Adaptada à Gorja"] = {
365091,
},
["Reintegração de Diagrama: Rapinante Ofensiva"] = {
365092,
},
["Reintegração de Diagrama: Rastejante da Gênese"] = {
365093,
},
["Reintegração de Diagrama: Rastejante Taracnídeo"] = {
365094,
},
["Reintegração de Diagrama: Deslizante Inefável"] = {
365095,
},
["Reintegração de Diagrama: Bufonídeo Chapeado"] = {
365096,
},
["Reintegração de Diagrama: Bufonídeo paciente"] = {
365098,
},
["Reintegração de Diagrama: Protótipo de Saltador"] = {
365099,
},
["Reintegração de Diagrama: Bufonídeo Ferrugem"] = {
365101,
},
["Reintegração de Diagrama: Farejador de Cristais Curioso"] = {
365102,
},
["Reintegração de Diagrama: Vombate Escurecido"] = {
365103,
},
["Reintegração de Diagrama: Vombate Adornado"] = {
365104,
},
["Reintegração de Diagrama: Serenata"] = {
365105,
},
["Reintegração de Diagrama: Helicídeo de Bronze"] = {
365106,
},
["Try To Say Something [DNT]"] = {
365107,
368929,
},
["Reintegração de Diagrama: Protótipo de Casulágil Malsucedido"] = {
365108,
},
["Reintegração de Diagrama: Helicídeo Escarlate"] = {
365109,
},
["Grânulo Efêmero"] = {
365117,
368672,
368673,
368674,
368676,
368814,
368815,
369168,
},
["Ser Efêmero"] = {
365119,
},
["Dazzled Screen Effect (DNT)"] = {
365124,
},
["Dazzled Screen Effect Escalation (DNT)"] = {
365125,
},
["[DNT] Unequip Vambraces"] = {
365130,
},
["[DNT] Equip Long Vambraces"] = {
365131,
470806,
},
["[DNT] Equip Diamond Vambraces"] = {
365132,
},
["[DNT] Unequip Face Decoration"] = {
365133,
},
["[DNT] Equip Face Decoration"] = {
365134,
},
["[DNT] Unequip Core Shield"] = {
365135,
},
["[DNT] Equip Core Shield"] = {
365136,
},
["[DNT] Unequip Core Upgrade"] = {
365137,
},
["[DNT] Equip Core Upgrade"] = {
365138,
},
["Need: Resource 2 [DNT]"] = {
365139,
},
["Need: Resource 3 [DNT]"] = {
365140,
},
["Need: Resource 4 [DNT]"] = {
365141,
},
["Need: Resource 5 [DNT]"] = {
365142,
},
["Need: Resource 6 [DNT]"] = {
365143,
},
["Need: Resource 7 [DNT]"] = {
365145,
},
["Need: Resource 8 [DNT]"] = {
365146,
},
["Vontade Dominadora"] = {
365153,
},
["Check: Construction Done [DNT]"] = {
365160,
},
["Construction Table Aura [DNT]"] = {
365163,
},
["Batida Cósmica"] = {
365168,
365171,
365251,
},
["Barreira Conspurcada"] = {
365173,
365293,
365295,
365633,
},
["Golpes da Proteção"] = {
365175,
365176,
},
["[DNT] E'rnee Transform"] = {
365178,
365179,
},
["Comando de Neltharion"] = {
365186,
365498,
},
["Lâmina do Devorador da Tempestade"] = {
365194,
365413,
375568,
},
["Quest Accept [DNT]"] = {
365195,
367962,
368981,
465760,
1225495,
1298493,
},
["Prisma de Inversão"] = {
365200,
365202,
365266,
},
["Ping Self and Summons 6 [DNT]"] = {
365203,
},
["Ping Self and Summons 7 [DNT]"] = {
365204,
},
["Caminho dos Primórdios"] = {
365205,
},
["Energy 01 Scene (DNT)"] = {
365206,
},
["Energy 02 Scene (DNT)"] = {
365208,
},
["Almirante Pocopoc"] = {
365211,
},
["Cancel Aura by Label - Dazzled (DNT)"] = {
365213,
},
["Cabeçada Debilitante"] = {
365215,
},
["Esperança de Anduin"] = {
365218,
},
["Angústia Compartilhada"] = {
365223,
},
["Quebra-corrente"] = {
365224,
},
["Breaking the Oathmaker Conversation"] = {
365231,
},
["RTC: Livre Arbítrio"] = {
365232,
},
["Ping Self and Summons 8 [DNT]"] = {
365234,
},
["[DND] Upgrades - Talent - Glyphic 2 - Cost Decrease - Rank 2"] = {
365238,
},
["[DNT] Check for Players"] = {
365244,
464192,
1309573,
},
["Enviar Ping para Automa"] = {
365245,
},
["Núcleo"] = {
365247,
},
["[DNT] Backup Kill Credit"] = {
365248,
1291106,
},
["Despertar Cósmico"] = {
365249,
365250,
},
["Visuais de Guarda"] = {
365253,
},
["[DNT] Hold Carpet Roll"] = {
365256,
},
["Formar Automa Sentinela"] = {
365257,
366026,
368868,
},
["Automa Sentinela"] = {
365258,
},
["RTC: Free Will Credit"] = {
365259,
},
["Flor de Esmeralda Aprimorada"] = {
365262,
},
["Esporos Virulentos"] = {
365267,
365340,
365372,
365554,
},
["Golpes Humilhantes"] = {
365269,
365270,
365271,
365272,
366931,
},
["Malícia Desvairada"] = {
365274,
},
["Corpse Catcher Resonant Peaks - Interiors [DNT]"] = {
365275,
},
["Interior do Teleporte"] = {
365276,
},
["Lanceiro"] = {
365281,
},
["Temporizador Remanescente"] = {
365291,
},
["Prisma Esmagador"] = {
365294,
365297,
},
["[DNT] Throw Water"] = {
365296,
},
["Eliminação"] = {
365298,
},
["Protocolo de Eliminação"] = {
365299,
365301,
409942,
410764,
},
["[DNT] Ping Oracle"] = {
365303,
},
["Ferida Fásica"] = {
365309,
367176,
},
["Escalada de Rocha"] = {
365311,
},
["[DNT] Skip to Stormheim"] = {
365312,
},
["Fenda Devoradora Cosmética"] = {
365313,
},
["[DNT] Return to Docks"] = {
365314,
370085,
},
["Pular Intro de Zereth Mortis"] = {
365316,
},
["Rebel Leadership Back flag (Dragonspawn) [DNT]"] = {
365319,
},
["Rebel Leadership Back flag (Drakonid) [DNT]"] = {
365322,
},
["Evocar E'rnee"] = {
365323,
365326,
365357,
365358,
365366,
366069,
},
["Global - Copy Me - Teleport to Transport Safe Loc"] = {
365327,
},
["Carregando Béquer d'Água"] = {
365331,
365432,
},
["[DND] Upgrades - Talent - Glyphic 2 - Duration Increase - Rank 1"] = {
365332,
},
["Subida Correntes da Angústia"] = {
365333,
},
["Predador Cósmico"] = {
365334,
},
["[DND] Upgrades - Talent - Glyphic 2 - Duration Increase - Rank 2"] = {
365335,
},
["IGC: Raszageth the Storm-Eater"] = {
365341,
369205,
},
["Evocar Íncubo"] = {
365349,
},
["Recarga de Pocopoc"] = {
365351,
},
["Pacto do Íncubo"] = {
365355,
},
["Pacto do Súcubo"] = {
365360,
},
["Pula!"] = {
365365,
365367,
365375,
367214,
367215,
455336,
455342,
455343,
},
["Eco Atormentador"] = {
365368,
365371,
431364,
431365,
},
["Ira do Devorador da Tempestade"] = {
365374,
},
["Protocolo de Ajuste de Tamanho"] = {
365376,
},
["[DND] Ping Pocopoc To Ride Customizer"] = {
365379,
},
["Check if 65330 and 65337 completed to auto complete 64889  (DNT)"] = {
365380,
},
["Nuvem Nebular"] = {
365381,
},
["Instabilidade Cambiante"] = {
365384,
},
["Grito de Repugnância"] = {
365385,
},
["Seta do Apocalipse"] = {
365386,
},
["[DNT] E'rnee Scatter"] = {
365388,
365398,
365407,
365408,
365410,
},
["Guardião Ressoante Ativo"] = {
365391,
},
["[DND] Upgrades - Talent - Glyphic 2 - Crystalized Buff - Rank 1"] = {
365392,
},
["[DND] Upgrades - Talent - Glyphic 2 - Cost Decrease - Rank 3"] = {
365393,
},
["[DND] Upgrades - Talent - Glyphic 2 - Duration Increase - Rank 3"] = {
365394,
},
["[DNT] Area Pulse"] = {
365395,
},
["Borrifo Pantanoso"] = {
365399,
},
["[DND] Upgrades - Talent - Glyphic 2 - Keep More Buffs - Rank 1"] = {
365402,
},
["[DND] Upgrades - Talent - Glyphic 2 - Keep More Buffs - Rank 2"] = {
365403,
},
["[DNT] KC: Grant Meet Credit"] = {
365405,
},
["Alvo do Raio"] = {
365417,
},
["Domínio Total"] = {
365418,
365444,
365852,
},
["Encarnação do Tormento"] = {
365419,
},
["Exaustão Efêmera"] = {
365421,
365422,
},
["Tremor Submerso"] = {
365424,
365440,
365442,
365574,
},
["Consumir Vitalidade"] = {
365426,
365439,
365441,
365446,
},
["[DNT] Ping E'rnee"] = {
365427,
},
["Decifradores do Cartel Xy"] = {
365428,
},
["Test Gathered  Item 01"] = {
365430,
},
["Fire Rifle Periodically [DNT]"] = {
365435,
},
["Fingir de Morto Permanente (Desaturado, Efeito da Gorja)"] = {
365443,
},
["Visual do Sucesso Ladrilho de Fogo"] = {
365448,
},
["[DND] Ping Customizer To Make Player Ping Automa"] = {
365449,
},
["[DND] Ping Pocopoc for Direct Ride"] = {
365450,
},
["Efêmera Harmonizada"] = {
365455,
365474,
},
["Pedra Harmonizadora de Efêmera"] = {
365456,
365457,
},
["Onda de Ódio"] = {
365458,
365463,
365739,
365744,
366142,
366143,
366144,
},
["Crédito de Abate: Cheio de Água"] = {
365460,
},
["Geração de Elemental Vingativo da Tempestade"] = {
365461,
},
["[DNT] Channel on Orb"] = {
365462,
},
["Ódio Interior"] = {
365466,
},
["Cifras Semana 9"] = {
365471,
},
["Abraço Umbrático"] = {
365473,
393760,
393763,
},
["Sol Fenecente"] = {
365475,
},
["Lua Fenecente"] = {
365476,
},
["[DNT] Inside Haven"] = {
365479,
},
["Raszageth contra Ebyssian"] = {
365480,
376452,
},
["[DND] Language - Interface 2"] = {
365481,
},
["Ativar Visual do Sucesso do Quadrado"] = {
365482,
365486,
365487,
365488,
365489,
365490,
},
["Labuta"] = {
365483,
},
["Builder Almost Revives [DNT]"] = {
365484,
},
["Jaula de Passageiro"] = {
365485,
},
["NoSight [DNT]"] = {
365492,
365493,
},
["Alerted Automa: Searchlight Visual [DNT]"] = {
365494,
},
["Lembrança: Comando Final de Neltharion"] = {
365496,
},
["Salva de Grávitons"] = {
366217,
366231,
366274,
},
["Memory: Neltharion's Final Command (Abandon)"] = {
365497,
},
["Resiste"] = {
365499,
},
["Provendo Vontade Livre"] = {
365500,
},
["Livre Arbítrio Conquistado"] = {
365501,
},
["Comando Derradeiro"] = {
365502,
},
["Evocar Espreitador de Comando de Neltharion"] = {
365503,
},
["Comando de Neltharion Observado"] = {
365505,
365506,
},
["[DNT] Ongoing Wave Event"] = {
365509,
},
["[DNT] Ping Controller - Wave 1 Complete"] = {
365510,
407166,
},
["[DNT] Wave 1 Complete"] = {
365511,
366167,
473488,
},
["[DNT] Wave 3 Complete"] = {
365513,
366168,
473510,
},
["Kill Credit: Wave End [DNT]"] = {
365515,
},
["[DNT] Ping Controller - Wave 2 Complete"] = {
365516,
407167,
},
["[DNT] Ping Controller - Wave 3 Complete"] = {
365517,
407168,
},
["[DNT] Ping Controller - Wave 4 Complete"] = {
365518,
407169,
},
["Corrotinas de Suporte"] = {
365519,
},
["Osmosiálico"] = {
365522,
366358,
367092,
367259,
},
["Muco Grudento Ressoante"] = {
365523,
},
["Flexiálico"] = {
365524,
366364,
367084,
367258,
},
["Concentrálico"] = {
365527,
366359,
367094,
367257,
},
["Velociálico"] = {
365528,
366361,
367081,
367256,
},
["Summon Ch1 Ending [DNT]"] = {
365529,
},
["Cancel Ch1 Ending [DNT]"] = {
365531,
},
["Obscuriálico"] = {
365539,
366351,
367099,
367255,
},
["Potenciálico"] = {
365540,
366360,
367098,
367254,
},
["Constiálico"] = {
365541,
366363,
367085,
367263,
},
["Curálico"] = {
365542,
366356,
367095,
367266,
},
["Toxiciálico"] = {
365543,
366580,
367086,
367271,
},
["Deflexiálico"] = {
365544,
365968,
367091,
367265,
},
["Absorciálico"] = {
365545,
366362,
367083,
367264,
},
["Reflexiálico"] = {
365546,
366056,
366584,
367089,
367268,
},
["Extratiálico"] = {
365547,
366354,
367097,
367267,
},
["Fortiálico"] = {
365548,
366130,
366583,
367088,
367270,
},
["Robustiálico"] = {
365549,
366137,
366585,
367090,
367272,
},
["Confiálico"] = {
365550,
366357,
367093,
367173,
},
["Eficiálico"] = {
365551,
366582,
367087,
367269,
},
["RTP - configurada para 9.2"] = {
365555,
},
["Puxão de Raiz Concluído"] = {
365556,
},
["Chuva de Mortis"] = {
365557,
365558,
365561,
365562,
365565,
365698,
},
["Comedor de Almas do Gladiador Cósmico"] = {
365559,
},
["Conversa de Agarrar"] = {
365567,
},
["Rajada Forçada"] = {
365568,
365569,
},
["Command - Context Text 1"] = {
365573,
},
["Violar"] = {
365576,
},
["Neltharion's Command - Re-issue"] = {
365578,
365579,
},
["[DND] Pocopoc Customizer - JZB"] = {
365586,
},
["Um Convite Entalhado"] = {
365587,
365588,
},
["Gerar Núcleo - Conquista- Automa Exaurido"] = {
365590,
},
["Desenergizado"] = {
365591,
},
["[DND] Test Customizer - Spawn Visual"] = {
365595,
},
["RTC: Fuga do Recôndito Proibido"] = {
365601,
372132,
},
["Emanação Curálica"] = {
365602,
},
["Ping de Verificação de Adições do Mítico"] = {
365604,
365605,
365611,
365612,
365620,
365621,
},
["Colapso de Relíquia"] = {
365608,
365613,
365622,
365732,
365801,
},
["[DND] Test Customizer - Despawn Fake Bot"] = {
365623,
},
["[DNT] Beam Visual"] = {
365625,
},
["Barreira Cósmica"] = {
365626,
1246917,
1246918,
1246925,
1261287,
1261289,
},
["Zona de Proteção"] = {
365627,
365629,
},
["Depuração de Alma Perdida"] = {
365630,
},
["Guia Turístico!"] = {
365635,
},
["Aquisição de Holograma de Automa"] = {
365642,
},
["Laser de Holograma de Automa"] = {
365643,
369437,
},
["Degeneração de Raide de Holograma de Automa"] = {
365644,
},
["Calcinação Cósmica"] = {
365645,
},
["Materializar Diagrama"] = {
365649,
365665,
365675,
365676,
365678,
365679,
365690,
365691,
365692,
},
["Drenar Ódio"] = {
365651,
365657,
365661,
365666,
},
["ATIVAR"] = {
365653,
365655,
},
["Definir Nível da Pedra-chave: 31"] = {
365654,
},
["Definir Nível da Pedra-chave: 32"] = {
365656,
},
["Definir Nível da Pedra-chave: 33"] = {
365658,
},
["Definir Nível da Pedra-chave: 34"] = {
365659,
},
["Definir Nível da Pedra-chave: 35"] = {
365660,
},
["Acrescentar Afixo de Pedra-chave: Infernal"] = {
365664,
},
["Onda 02 Teleporte 01"] = {
365668,
},
["Onda 02 Teleporte 02"] = {
365669,
},
["Onda 02 Teleporte 03"] = {
365670,
},
["Onda 03 Teleporte 01"] = {
365671,
},
["Onda 03 Teleporte 02"] = {
365672,
},
["Onda 03 Teleporte 03"] = {
365673,
},
["Onda 03 Teleporte 04"] = {
365674,
},
["Ferraria das Ilhas do Dragão"] = {
365677,
365699,
},
["Cosmético do Feitor"] = {
365684,
},
["Batida Profanada"] = {
365685,
365686,
},
["Feitores do Cartel"] = {
365687,
365689,
365694,
365695,
365696,
365697,
},
["Ordens do Supervisor"] = {
365700,
365701,
},
["Luz de Buraco Dominado"] = {
365702,
},
["Atualizar Auras da Zona, Mudança de Fase e Proteção"] = {
365706,
},
["Chamados dos Malditos"] = {
365709,
},
["Planador Explorador"] = {
365710,
},
["Baluarte Reflexivo"] = {
365714,
365715,
365719,
366803,
},
["Corpse Use Test (DNT)"] = {
365716,
365718,
},
["[DND] Anim Kit Test"] = {
365724,
},
["[DNT] Carrying Mawmetal Shard E (Flag)"] = {
365726,
},
["Objeto de Teste de Efeito"] = {
365727,
},
["Glaive de Guerra Derretida Primeva"] = {
365729,
},
["Espadim Derretido Primevo"] = {
365730,
},
["Magilâmina Derretida Primeva"] = {
365731,
},
["Machadão Derretido Primevo"] = {
365734,
},
["Liga Incandescente Primeva"] = {
365735,
},
["Fechar Todos os Alçapões"] = {
365736,
},
["[DNT] Enable Toss Shard B Extra Button"] = {
365738,
},
["[DNT] Enable Toss Shard E Extra Button"] = {
365742,
},
["Cosmético da Armadura Corporal Esquerda"] = {
365746,
},
["Pocopoc Pirata"] = {
365747,
366696,
},
["Veilwalking [DNT]"] = {
365748,
},
["Veil Gateway Open Credit [DNT]"] = {
365749,
},
["Teleport Visual [DNT]"] = {
365750,
},
["Exaustão Ancestral"] = {
365751,
365752,
},
["[DNT] Enable Toss Shard A Extra Button"] = {
365754,
},
["[DNT] Enable Toss Shard C Extra Button"] = {
365756,
},
["[DNT] Enable Toss Shard D Extra Button"] = {
365758,
},
["Pocopoc Aventureira"] = {
365759,
366697,
},
["Start [DNT]"] = {
365760,
407772,
445148,
},
["Artefato Estranho"] = {
365761,
1222222,
},
["[DNT] Shard E Successfully Tossed"] = {
365764,
},
["[DNT] Ping Bunny for Shard E"] = {
365765,
},
["Harmonia Estranha"] = {
365768,
},
["[DNT] Ping Bunny for Shard D"] = {
365769,
},
["[DNT] Shard D Successfully Tossed"] = {
365770,
},
["Evocar Constructos"] = {
365771,
365776,
},
["[DNT] Ping Bunny for Shard B"] = {
365772,
},
["[DNT] Shard B Successfully Tossed"] = {
365773,
},
["[DNT] Ping Bunny for Shard C"] = {
365774,
},
["[DNT] Shard C Successfully Tossed"] = {
365775,
},
["[DNT] Ping Bunny for Shard A"] = {
365777,
},
["[DNT] Shard A Successfully Tossed"] = {
365778,
},
["[DNT] Carrying Mawmetal Shard F (Flag)"] = {
365780,
},
["[DNT] Ping Bunny for Shard F"] = {
365781,
},
["[DNT] Enable Toss Shard F Extra Button"] = {
365783,
},
["[DNT] Shard F Successfully Tossed"] = {
365784,
},
["[DNT] Carrying Mawmetal Shard G (Flag)"] = {
365785,
},
["[DNT] Ping Bunny for Shard G"] = {
365786,
},
["[DNT] Enable Toss Shard G Extra Button"] = {
365788,
},
["[DNT] Shard G Successfully Tossed"] = {
365789,
},
["[DNT] Carrying Mawmetal Shard H (Flag)"] = {
365790,
},
["[DNT] Ping Bunny for Shard H"] = {
365791,
},
["[DNT] Enable Toss Shard H Extra Button"] = {
365793,
},
["[DNT] Shard H Successfully Tossed"] = {
365794,
},
["Jaula de Iluminado"] = {
365804,
365808,
365812,
365836,
365843,
365845,
},
["Quebrafé Potencializado"] = {
365805,
365806,
},
["Summon Attacker (DNT)"] = {
365807,
365856,
365899,
365913,
},
["Disfarce Adorável de Humano"] = {
365809,
},
["Guarda Iluminada"] = {
365814,
365815,
365817,
365818,
},
["Fragmento de Esperança"] = {
365816,
365827,
365828,
365829,
365990,
366480,
},
["Checking Spawns (DNT)"] = {
365819,
365822,
},
["Porrete Cruel"] = {
365825,
},
["Procedimento Destrutivo"] = {
365830,
365831,
},
["[DND] Enhancement: Deflection"] = {
365832,
},
["Dúvida Debilitante"] = {
365833,
},
["Medo do Desconhecido"] = {
365834,
},
["[DNT] Maw Channel Directed"] = {
365837,
},
["Tutorial Concluído"] = {
365842,
366043,
366113,
},
["[DNT] Kill Credit - Screechflight Nest Interact"] = {
365844,
},
["Impacto de Artefato"] = {
365847,
},
["Reivindicação"] = {
365850,
415364,
415388,
430485,
},
["Fabricar Armamentos"] = {
365851,
365855,
365858,
},
["Protocolo de Polinização"] = {
365859,
365860,
},
["Tutorial"] = {
365861,
365862,
365864,
365865,
365867,
365963,
365964,
365965,
365967,
366044,
366045,
366047,
366048,
366049,
366050,
366051,
366052,
366053,
366054,
366109,
366110,
366112,
367693,
367695,
},
["Armamentos Explosivos"] = {
365866,
365919,
},
["Dolphin Swimming [DNT]"] = {
365868,
396299,
},
["Dolphin Jump [DNT]"] = {
365869,
396300,
},
["[DNT] Debug Do Not Trigger P2"] = {
365874,
},
["[DNT] Debug Do Not Trigger P3"] = {
365875,
},
["Pó d'Alma"] = {
365876,
},
["Veil Gateway Open to Mechagon Credit [DNT]"] = {
365878,
},
["Criações Rejeitadas"] = {
365880,
365883,
},
["Domar Primordial: Orixal"] = {
365881,
},
["Ativar Si Mesmo e Evocações 1"] = {
365884,
},
["Genérico - Tremer Câmera Terremoto (Pequeno) - 4 s - Visto Apenas Pelo Lançador"] = {
365885,
},
["Expulsão Fotônica"] = {
365886,
365887,
},
["Expulsão da Gorja"] = {
365888,
365889,
},
["Barreira Fotônica"] = {
365891,
},
["Evocar Combatente Automa"] = {
365892,
},
["Explosão Tenebrosa"] = {
365895,
},
["Dissolução Manifesta"] = {
365898,
},
["Summon the Valkyr (DNT)"] = {
365900,
},
["Discórdia"] = {
365903,
},
["Esperança Partida"] = {
365904,
},
["Formar Armamentos"] = {
365908,
365911,
365916,
},
["Estouro Górjuro"] = {
365918,
},
["Moldar Realidade"] = {
365921,
365924,
365929,
365930,
365957,
},
["[DNT] Flight Orb Visual"] = {
365922,
},
["[DNT] Cancel Carrying Aura"] = {
365927,
365940,
365947,
},
["[DNT] Cancel All Auras"] = {
365931,
365951,
},
["Maestria Aérea"] = {
365933,
},
["Poder Espoliado"] = {
365934,
},
["FX Test Instant"] = {
365936,
},
["Brasas Rubi"] = {
365937,
},
["Domar Primordial: Hadeon, o Quebra-pedra"] = {
365941,
},
["Realidade Colapsante"] = {
365942,
365948,
365949,
365952,
365953,
365954,
},
["Domar Primordial: Garudeon"] = {
365956,
},
["Rope Coil in Hand [DNT]"] = {
365959,
},
["Estouro Efêmero"] = {
365975,
365976,
366639,
367100,
367119,
368675,
},
["Teste do Protótipo"] = {
365977,
},
["Despawn Clone [DNT]"] = {
365979,
367382,
},
["Teleporte de Automa Gigante"] = {
365980,
},
["Teleporte do Terminal Cósmico"] = {
365982,
},
["[DNT] Teleport Trigger"] = {
365983,
},
["All Ch 6 Symbols Found [DNT]"] = {
365988,
},
["aura debug"] = {
366000,
},
["Reoriginar"] = {
366001,
},
["Teleport to Camber Alcove (DNT)"] = {
366002,
},
["Teleport to Repertory Alcove (DNT)"] = {
366003,
},
["Teleport to Rondure Alcove (DNT)"] = {
366004,
},
["Teleport to Dormant Alcove (DNT)"] = {
366005,
},
["Teleport to Fulgor Alcove (DNT)"] = {
366006,
},
["Teleport to Inner Chamber - Treasure Access (DNT)"] = {
366007,
},
["Chuva Efêmera"] = {
366009,
366010,
366011,
366013,
},
["Grânulo do Terminal"] = {
366012,
},
["Gotícula Efêmera"] = {
366015,
},
["Engenho Efêmero"] = {
366016,
366366,
},
["Tirania"] = {
366017,
366018,
366019,
366022,
366030,
366132,
376888,
1224822,
1224825,
},
["Marca da Tirania"] = {
366020,
},
["Barreira Terminal"] = {
366021,
368936,
},
["Criptografado"] = {
366028,
366029,
366032,
366037,
366038,
366039,
366040,
366065,
366124,
366126,
366128,
366576,
},
["Investida Mordaz"] = {
366031,
},
["[DNT] Vo Door Kill Credit"] = {
366033,
},
["Grabbing Jeb [DNT]"] = {
366034,
366036,
},
["Equipamento de Dumont"] = {
366041,
},
["[DNT] Senses Sync Maintain"] = {
366055,
},
["Salvador do Sepulcro"] = {
366057,
366059,
366061,
366071,
366072,
366088,
},
["Resíduo Volátil"] = {
366058,
366070,
366090,
},
["Cifra Vy Criptografada"] = {
366060,
},
["Reconstrução Completa"] = {
366062,
368917,
},
["Cifra Wo Criptografada"] = {
366063,
},
["Cifra Urh Criptografada"] = {
366064,
},
["Ventos Hipersônicos"] = {
366066,
366067,
},
["[DNT] Kill Credit - Bluefeather Hatchling Plucked"] = {
366068,
},
["Pó Obscurante"] = {
366074,
366076,
},
["Rapto Rasante"] = {
366077,
367323,
},
["[DNT] Crowd Scene in Oribos"] = {
366079,
},
["Purify (Channel)"] = {
366080,
},
["RP Cena 010 Conversa"] = {
366083,
},
["Pocopoc Perversa"] = {
366084,
366700,
},
["Disfunção Robustiálica"] = {
366085,
},
["Visão Eterna"] = {
366089,
},
["Manastorm's Ego Credit [DNT]"] = {
366098,
},
["Manastorm's Reaction - Lay it on Thick [DNT]"] = {
366099,
},
["Manastorm's Reaction - Vague [DNT]"] = {
366100,
},
["Manastorm's Reaction - Too Awesome Not to be Me [DNT]"] = {
366101,
},
["Punhos de Pó de Pedra"] = {
366116,
366117,
366118,
366119,
366120,
},
["Matriz Brilhante"] = {
366121,
},
["Decifrado"] = {
366122,
},
["Fragmento de Vy"] = {
366123,
},
["Fragmento de Wo"] = {
366125,
},
["Fragmento de Urh"] = {
366127,
},
["Disfunção Fortiálica"] = {
366129,
},
["Brilho do Crescimento"] = {
366135,
},
["Aparecimento do Devorador"] = {
366138,
},
["Cancel Spells (DNT)"] = {
366140,
},
["Liberar Cifra"] = {
366141,
},
["Prendimento da Nascença"] = {
366149,
},
["[DND] Create Cypher Anima Cell Maintain Summon Crystalized"] = {
366154,
},
["Reversão"] = {
366155,
367364,
1296195,
},
["Pocopoc Pacífica"] = {
366157,
366695,
},
["Portal do Devorador"] = {
366158,
},
["Salvaguardas Gravadas"] = {
366159,
366229,
},
["Emanação Toxiciálica"] = {
366184,
},
["Barreira Rutilante"] = {
366185,
366186,
},
["Talho Irrompente"] = {
366187,
},
["Aceleração Potencializada"] = {
366192,
},
["Golpes Rutilantes"] = {
366193,
366194,
},
["Arauto do Cosmos"] = {
366195,
366311,
},
["Emboscada Taquiônica"] = {
366196,
366197,
366198,
366200,
},
["Saquear Relíquias"] = {
366201,
},
["Bombardeio Cósmico"] = {
366203,
366206,
},
["[DNT] Hand Over Flowers"] = {
366205,
1216091,
},
["Translocator - Spell Visual [DNT]"] = {
366207,
368262,
},
["Alterar Cor"] = {
366212,
376203,
},
["Pisotear Duplicata"] = {
366216,
},
["[DNT] Duplicate Squish"] = {
366218,
},
["[DNT] Crowd Scene in Crucible"] = {
366219,
},
["Evocar Sayaad"] = {
366222,
474381,
},
["[DNT] Visual"] = {
366225,
366226,
369081,
369084,
420029,
420976,
425044,
437364,
442558,
463339,
463706,
463824,
463826,
463827,
463850,
465861,
1214241,
1233679,
1250945,
1269325,
1269333,
1301379,
1307625,
},
["Colisão Voraz"] = {
366227,
366228,
},
["[DNT] Ping Pocopoc"] = {
366230,
},
["Purify (Cast)"] = {
366235,
366386,
},
["[DNT] Kill Credit: Chromatic Rosid"] = {
366237,
},
["Vanished (DNT)"] = {
366238,
},
["Couraria das Ilhas do Dragão"] = {
366239,
366249,
},
["Joalheria das Ilhas do Dragão"] = {
366240,
366250,
},
["Escrivania das Ilhas do Dragão"] = {
366241,
366251,
},
["Herborismo das Ilhas do Dragão"] = {
366242,
},
["Pesca das Ilhas do Dragão"] = {
366243,
366253,
},
["Engenharia das Ilhas do Dragão"] = {
366244,
366254,
},
["Encantamento das Ilhas do Dragão"] = {
366245,
366255,
},
["Culinária das Ilhas do Dragão"] = {
366246,
366256,
},
["Alquimia das Ilhas do Dragão"] = {
366248,
366261,
},
["Alfaiataria das Ilhas do Dragão"] = {
366258,
366262,
},
["Esfolamento das Ilhas do Dragão"] = {
366263,
},
["Mineração das Ilhas do Dragão"] = {
366264,
},
["Channel: Earth from Target (Orb) [DNT]"] = {
366266,
},
["Runa de Compulsão"] = {
366268,
366284,
366285,
},
["Corpo de Bronze e Ouro de Pocopoc"] = {
366270,
},
["Spoken to Visage (DNT)"] = {
366271,
},
["Trabalhe mais Rápido!"] = {
366272,
},
["Channel: Earth to Target (Orb) [DNT]"] = {
366273,
},
["Channel: Lava from Target (Orb) [DNT]"] = {
366276,
},
["Corpo de Berílio e Prata de Pocopoc"] = {
366280,
},
["Corpo de Cobalto e Cobre de Pocopoc"] = {
366281,
},
["Corpo de Rubi e Platina de Pocopoc"] = {
366282,
},
["Componentes de Ouro e Rubi de Pocopoc"] = {
366283,
},
["Câmera do Catalogador"] = {
366290,
372817,
372822,
385025,
385635,
386070,
386504,
400043,
403115,
404936,
406237,
406238,
420670,
420716,
420896,
444009,
448448,
1221728,
1221734,
1248154,
},
["Componentes de Prata e Berílio de Pocopoc"] = {
366291,
},
["Componentes de Cobre e Cobalto de Pocopoc"] = {
366292,
},
["Avambraços de Diamante de Pocopoc"] = {
366293,
},
["Catálogo"] = {
366294,
372815,
406246,
407888,
1221738,
},
["Enfeite de Rosto de Pocopoc"] = {
366298,
},
["Núcleo Protegido de Pocopoc"] = {
366299,
},
["Núcleo Aprimorado de Pocopoc"] = {
366300,
},
["Componentes de Platina e Esmeralda de Pocopoc"] = {
366301,
},
["Bonus Aura (Accepts Override Points)"] = {
366306,
},
["Grilhão de Essência"] = {
366307,
366310,
},
["Blocker Aura [DNT]"] = {
366317,
394127,
396899,
398016,
399951,
407414,
428533,
450684,
450686,
450687,
450688,
450689,
450690,
463955,
1224357,
1224376,
1248111,
1308837,
1311116,
},
["Reconhecimento de Local"] = {
366319,
366320,
366321,
366322,
442307,
442311,
442313,
},
["Fortalecer Pacto - Súcubo"] = {
366323,
},
["Malabarismo com Núcleo"] = {
366324,
},
["Fortalecer Pacto - Íncubo"] = {
366325,
},
["Sayaad Aleatório"] = {
366330,
},
["Evocar Portal de Devorador"] = {
366331,
},
["Visuals (DNT)"] = {
366332,
},
["[DNT] Consume Enhancement"] = {
366333,
},
["Highlight Aura [DNT]"] = {
366340,
398017,
407894,
1279196,
},
["Portal Proximity - Close [DNT]"] = {
366341,
},
["Núcleo Rompido"] = {
366342,
},
["Summon: Raft [DNT]"] = {
366343,
385027,
385643,
386079,
386500,
387195,
387340,
387346,
387354,
404931,
420663,
420893,
432362,
432365,
447166,
448401,
449615,
449616,
465499,
465502,
1249944,
1265429,
1289996,
},
["Portal Proximity - Medium [DNT]"] = {
366344,
},
["Portal Proximity - Far [DNT]"] = {
366345,
},
["Cancel Bonus Aura [DNT]"] = {
366346,
},
["Buff: Pull Lava Orb From Target (+Damage) (10s) [DNT]"] = {
366347,
},
["Portal Located - Cancel Auras [DNT]"] = {
366348,
},
["Spoken to Ve'nari (DNT)"] = {
366350,
},
["Síntese de Protoforma (Montaria)"] = {
366367,
},
["Síntese de Protoforma (Mascote de Batalha)"] = {
366368,
},
["[DNT] Energy Gain"] = {
366370,
387752,
390842,
422982,
440604,
445998,
1217172,
1224576,
1224577,
1225231,
1225235,
1235415,
1235416,
1236167,
1236168,
1243830,
1243831,
1247528,
1247529,
1289859,
1289860,
1289864,
1289869,
1311536,
1315205,
},
["Channel: Carry Barrel [DNT]"] = {
366371,
},
["Esmagador do Mundo"] = {
366372,
366374,
366377,
},
["Mysterious Aura (DNT)"] = {
366373,
},
["Channel: Carry Bone Wrap [DNT]"] = {
366375,
},
["Channel: Carry Bag(01/02) [DNT]"] = {
366376,
},
["Mortalha Estelar"] = {
366379,
},
["Channel: Carry Cooking Pot [DNT]"] = {
366380,
},
["Channel: Carry Incense [DNT]"] = {
366382,
},
["Can Have Glow and Behold Tracker Aura [DNT]"] = {
366383,
},
["Criar Coleira Farpada do Íncubo"] = {
366384,
},
["Channel: Carry Bone Bin [DNT]"] = {
366385,
},
["[DNT] Kill Credit: Sphere"] = {
366388,
},
["Estouro Cósmico"] = {
366389,
},
["Impacto Cósmico"] = {
366390,
1246207,
},
["Impacto Direcionado"] = {
366391,
366392,
},
["Ablação Calcinante"] = {
366393,
366394,
},
["[DNT] Broke Rock 1"] = {
366395,
},
["[DNT] Broke Rock 2"] = {
366396,
},
["Criar Coleira Farpada do Súcubo"] = {
366398,
},
["Memória Fragmentada"] = {
366400,
},
["Sangue de Azeroth"] = {
366404,
},
["Erupção de Azerita"] = {
366405,
366408,
366410,
473196,
473198,
1213138,
1227386,
},
["Feixe de Fusão"] = {
366409,
366415,
},
["Energia Cósmica"] = {
366411,
451704,
},
["Cuspe Paralisante"] = {
366412,
366413,
366425,
},
["Locrian Esper"] = {
366416,
366417,
366426,
366427,
},
["Ferrão Venenoso"] = {
366419,
},
["Evocar: Constructo Runicervo"] = {
366420,
366421,
368484,
368485,
},
["Redistribuir Energia"] = {
366422,
366424,
366431,
366432,
366433,
368854,
368855,
368856,
368857,
},
["Nova de Desintegração"] = {
366423,
},
["[DNT] Jiro Repair Tool"] = {
366429,
},
["Tornilho da Gênese"] = {
366436,
369786,
},
["Envolto em Pavor"] = {
366437,
366521,
},
["Efusão Efêmera"] = {
366438,
366466,
366467,
366469,
366470,
366471,
366472,
},
["[DND] Enhancement: Avoidance"] = {
366440,
},
["Pavor Envolvente"] = {
366441,
366476,
},
["[DND] Enhancement: Robustness"] = {
366442,
},
["[DND] Enhancement: Rigidity"] = {
366443,
},
["[DND] Enhancement: Critical Strike"] = {
366444,
},
["[DND] Enhancement: Toxicity"] = {
366445,
},
["[DND] Enhancement: Fault-Tolerance"] = {
366446,
},
["Threat"] = {
366447,
},
["[DND] Enhancement: Absorption"] = {
366450,
},
["[DND] Enhancement: Efficiency"] = {
366451,
},
["[DND] Enhancement: Extraction"] = {
366452,
},
["[DND] Enhancement: Haste"] = {
366453,
},
["[DND] Enhancement: Leech"] = {
366454,
},
["[DND] Enhancement: Maintainability"] = {
366455,
},
["[DND] Enhancement: Mastery"] = {
366456,
},
["[DND] Enhancement: Power"] = {
366457,
},
["[DND] Enhancement: Reflection"] = {
366458,
},
["[DND] Enhancement: Reliability"] = {
366459,
},
["[DND] Enhancement: Speed"] = {
366461,
},
["[DND] Enhancement: Stamina"] = {
366462,
},
["[DND] Enhancement: Versatility"] = {
366463,
},
["Centauro Makuur"] = {
366465,
},
["Ativar Armagedom de Azeroth"] = {
366468,
},
["Cancelar Evocação: Constructo Runicervo Mágico"] = {
366473,
},
["Sebo nas Canelas!"] = {
366479,
},
["[DNT] Give Repair Tool, Get Hammer"] = {
366488,
},
["[DNT] Cancel Rock Auras"] = {
366494,
},
["Escaravelho Esmagado!"] = {
366495,
366496,
},
["Uther"] = {
366497,
},
["Grande Revelação"] = {
366518,
366565,
},
["[DND] Create Cypher Anima Cell - Crystalized"] = {
366543,
},
["[DNT] Inside Guardian Area"] = {
366544,
},
["Escudos"] = {
366548,
},
["Foco de Luz Celeste"] = {
366552,
},
["Aceleração Inicial"] = {
366557,
},
["Recuo Enxameante"] = {
366559,
367410,
},
["Feixe do Globo d'Água"] = {
366561,
},
["Acrescentar Afixo de Pedra-chave: Amortalhada"] = {
366563,
},
["Nova Ancestral"] = {
366564,
366610,
366655,
366858,
366859,
},
["Nodo Terrestre Aprendido 02"] = {
366577,
},
["Highmountain History credit [DNT]"] = {
366589,
},
["Dormant Chamber Treasure 01 [DNT]"] = {
366592,
},
["Dormant Chamber Treasure 02 [DNT]"] = {
366594,
},
["Dormant Chamber Treasure 03 [DNT]"] = {
366595,
},
["Dormant Chamber Treasure 04 [DNT]"] = {
366596,
},
["Dormant Chamber Treasure 05 [DNT]"] = {
366597,
},
["Dormant Chamber Treasure 06 [DNT]"] = {
366598,
},
["Dormant Chamber Treasure 07 [DNT]"] = {
366599,
},
["Plasma Radiante"] = {
366606,
368075,
},
["Teleporte: Lar Imortal"] = {
366611,
},
["Extrair Efêmera"] = {
366612,
366615,
366616,
366618,
},
["Teleportar Verme 1"] = {
366613,
},
["Teleportar Verme 2"] = {
366622,
},
["[DNT] Reset Fight Heartbeat"] = {
366623,
366624,
},
["Indumentária: Exoplaca do Autômato Vil"] = {
366626,
},
["RTC: Dracthyr Intro - Alliance"] = {
366638,
},
["Sala de Monstros da Minhoca Limpa"] = {
366640,
366641,
},
["[DNT] Set Achievement State"] = {
366642,
},
["[DNT] Cancel Summon Poco"] = {
366644,
},
["Serpente das Nuvens Magenta"] = {
366647,
},
["Balão de Bate-papo de PR de Vereesa"] = {
366648,
381279,
},
["RP de Correventos RP Ouvida"] = {
366650,
},
["Partícula Astral"] = {
366651,
},
["Teleportar Verme Principal"] = {
366654,
},
["Assistente Pré-Fabricado"] = {
366656,
},
["Progenitor Rune 3 Widget Icon Spell - Undiscovered (DNT)"] = {
366658,
},
["Feitiço do Ícone do Treco da Runa 1 de Progenitor - Não descoberto (ADC)"] = {
366659,
},
["Feitiço do Ícone do Treco da Runa 8 de Progenitor - Não descoberto (ADC)"] = {
366660,
},
["Progenitor Rune 10 Widget Icon Spell - Undiscovered (DNT)"] = {
366661,
},
["Feitiço do Ícone do Treco da Runa 4 de Progenitor - Não descoberto (ADC)"] = {
366662,
},
["Progenitor Rune 9 Widget Icon Spell - Undiscovered (DNT)"] = {
366663,
},
["Progenitor Rune 12 Widget Icon Spell - Undiscovered (DNT)"] = {
366664,
},
["Erupção Profana"] = {
366665,
},
["Acessar Reservas Áuricas"] = {
366667,
},
["Recuperar Reservatório de Ânima Portátil"] = {
366668,
},
["Gerar Espécie Codificada"] = {
366669,
},
["Restaurar Potências da Gênese"] = {
366670,
},
["Misturar Componentes Utilitários"] = {
366671,
},
["Implemento de Combate Auxiliar de Síntese"] = {
366672,
},
["Impacto do Orbe Errático"] = {
366673,
},
["Cancelar Anel"] = {
366675,
},
["Impulsão Esquemática"] = {
366676,
},
["Racha-mundo"] = {
366677,
366678,
366776,
},
["Penguin Soul"] = {
366680,
},
["Errático"] = {
366682,
},
["Pó do Verme"] = {
366686,
},
["[DNT] Ping Pocopoc Treasure"] = {
366688,
},
["Play Movie [DNT]"] = {
366690,
},
["Pocopoc Chef"] = {
366694,
},
["Pocopoc Almirante"] = {
366699,
},
["Ruína Gravitacional"] = {
366701,
},
["Aurelídeo de Pocopoc"] = {
366702,
},
["Radiação de Azerita"] = {
366703,
},
["Raiz"] = {
366704,
},
["Cosmético – Estado de Morto – Vis Condicionado"] = {
366705,
},
["Area Searched - Sound Only"] = {
366707,
},
["Pocobold"] = {
366711,
366718,
},
["Indumentária: Vestimenta dos Valarjares Honrados"] = {
366715,
},
["Colapso Espacial"] = {
366716,
},
["[DNT] Search"] = {
366717,
},
["Um Rastro Vil Através do Tempo: Iniciar Missão com Remoção da Aura"] = {
366721,
},
["[DNT] Chest Mount Jelly"] = {
366722,
},
["Chacina Entocante"] = {
366724,
366726,
366727,
366733,
},
["[DNT] Ping Chest"] = {
366728,
},
["Ejeção Arqueante"] = {
366729,
366730,
366731,
},
["[DNT] Architect's Barrier"] = {
366732,
},
["Pepepoc"] = {
366734,
366735,
},
["Voo em Zereth Mortis"] = {
366736,
},
["Libertar Lazulathel"] = {
366737,
},
["[DNT] Dimensional Falls Cave"] = {
366740,
},
["Bem Maior - Horda"] = {
366741,
},
["Bem Maior - Aliança"] = {
366742,
},
["Mecanismo Brilhante"] = {
366743,
},
["Portal para Thanator"] = {
366748,
},
["[DNT] Jiro Channel Visual"] = {
366751,
},
["Armadilha de Estase Continuada"] = {
366752,
},
["Arsenal: Armamentos Ferro Negro"] = {
366756,
},
["Segredos Rasgados"] = {
366757,
366884,
},
["[DNT] Pet Creature"] = {
366762,
},
["Reconstituição de Alma"] = {
366767,
366768,
},
["[DNT]Cancel Pet Creature"] = {
366770,
},
["Deixando Lazulathel"] = {
366771,
},
["Amálgama de Almas"] = {
366773,
},
["Azerita Consumida"] = {
366777,
366778,
369794,
},
["Azerita Maculada"] = {
366781,
366782,
},
["Hidrólico Alto a Médio (Destruição)"] = {
366785,
},
["Arsenal: Lâminas de Eluna"] = {
366786,
},
["Indumentária: Paramentos Perversos do Arcanum"] = {
366787,
},
["Indumentária: Panos da Meia-noite do Vagante"] = {
366788,
},
["Rastejante Cascudo"] = {
366789,
},
["Pacoruco"] = {
366790,
},
["Jigglesworth Sênior"] = {
366791,
},
["Barrilete dos Céus"] = {
366792,
366793,
366794,
},
["[DNT] RP Chat Bubble on Taelia"] = {
366795,
},
["[DNT] Taelia/Bolvar RP Heard"] = {
366796,
},
["Feixe Energizante"] = {
366797,
366798,
366804,
366964,
},
["Cypher Console Interact [DNT]"] = {
366811,
},
["Reforço Avançado"] = {
366820,
},
["Núcleo Radioativo"] = {
366822,
366943,
},
["Padrão de Invocação"] = {
366828,
366829,
366830,
366832,
366922,
},
["Maka'jinho"] = {
366833,
},
["Chave Arcana"] = {
366834,
},
["Trava do Teleportador"] = {
366835,
366836,
366837,
366838,
},
["Pippin"] = {
366841,
},
["Drazka'zet, o Irascível"] = {
366842,
},
["Sobremontaria de Cervídeo"] = {
366843,
366844,
},
["Fonte da Corrupção"] = {
366845,
},
["Palavra de Dominação: Dor"] = {
366849,
},
["Domination Word: Pain Lockout"] = {
366850,
},
["Throw Fruit: Target Selector [DNT]"] = {
366852,
},
["[DNT] Screechflight Totem Channeling"] = {
366854,
367225,
},
["Bee Soul"] = {
366857,
},
["Esfera da Cogitação Iluminada"] = {
366861,
},
["[DNT] Start Wave 1 Ping"] = {
366862,
},
["[DNT] Wave Event Reset Ping"] = {
366863,
},
["Ping Merl"] = {
366864,
},
["[DNT] Start Wave 2 Ping"] = {
366865,
},
["Destruir Automa"] = {
366868,
366968,
},
["[DNT] Start Wave 3 Ping"] = {
366870,
},
["[DNT] Start Wave 4 Ping"] = {
366871,
},
["Fim Doloroso"] = {
366872,
},
["[DNT] Start Wave 5 Ping"] = {
366873,
},
["Reiniciar Fase"] = {
366874,
369827,
},
["[DNT] Orb Charging"] = {
366875,
},
["Pocopoc Régia Adorável"] = {
366877,
366883,
},
["Ativador de Área da Impressora 3D"] = {
366878,
},
["[DNT] Orb Charged Explosion"] = {
366879,
},
["Impressora 3D Corrompida"] = {
366880,
},
["Incenso da Infinitude"] = {
366882,
},
["[DNT] Ping Wave Controller- Wave 1 Complete"] = {
366885,
},
["[DNT] Ping Wave Controller- Wave Complete 2"] = {
366887,
},
["[DNT] Ping Wave Controller- Wave 3 Complete"] = {
366888,
},
["[DNT] Ping Wave Controller- Wave 4 Complete"] = {
366889,
},
["Renomear Íncubo"] = {
366891,
},
["Geração de Bruto"] = {
366892,
},
["Exit [DNT]"] = {
366906,
448424,
},
["Barra de Energia do Protótipo da Absolvição"] = {
366911,
},
["Pick Up Orb [DNT]"] = {
366912,
},
["Desaparecimento do Auxílio"] = {
366913,
},
["Sinergia"] = {
366919,
366920,
366921,
},
["Fingir de Morto Permanente (Dormindo)"] = {
366923,
},
["Holofote Dourado"] = {
366924,
},
["RP de Anduin e Greymane Ouvidos"] = {
366925,
},
["Holofote Etéreo"] = {
366927,
},
["Balão de Bate-papo de RP de Greymane"] = {
366928,
},
["Um Montão de Pontos de Pesca"] = {
366929,
},
["Marco do Abrigo"] = {
366930,
},
["RP de Lor'themar e Greymane Ouvidos"] = {
366932,
},
["Balão de Bate-papo de RP de Lor'themar"] = {
366934,
},
["Esforços de Zereth Mortis"] = {
366935,
},
["Aparato de Xy'rath"] = {
366937,
},
["Teia Utilitária de Xy'rath"] = {
366939,
366942,
366944,
},
["Pedra de Regresso Iluminada"] = {
366945,
},
["Alcançando"] = {
366948,
472213,
},
["RP de Lor'themar e Baine Ouvidos"] = {
366952,
},
["Balão de Bate-papo de RP de Baine"] = {
366954,
},
["Liberar Compreensão do Altoniano"] = {
366957,
},
["Pelagos e Kleia de RP Ouvidos"] = {
366958,
},
["Balão de Bate-papo de RP de Pelagos"] = {
366959,
},
["Test Reveal Taxi Nodes"] = {
366960,
},
["Balão de Bate-papo de RP de Tal-Inara"] = {
366961,
},
["Ash'adar, o Arauto da Aurora"] = {
366962,
},
["Lócus Secundus Revelado"] = {
366963,
},
["Geração de Automa"] = {
366965,
},
["Bomba de Fumaça de Xy'rath"] = {
366972,
},
["Builder Charge 2 [DNT]"] = {
366974,
},
["Gravid Repose Locus Used - Player [DNT]"] = {
366977,
},
["Quasar Instável"] = {
366978,
366980,
366992,
367010,
370815,
},
["Quest UI Helper [DNT]"] = {
366981,
},
["Is Above Ground Level [DNT]"] = {
366982,
},
["[DNT] Wave Event Reset Controller Ping"] = {
366984,
},
["Teleporte para Zereth Mortis"] = {
366985,
366986,
366987,
366988,
366989,
366990,
366991,
},
["Is in Inner Chamber [DNT]"] = {
366993,
},
["[DNT] Pet Safety Trigger"] = {
366998,
367012,
367023,
},
["Crédito - Ejetar"] = {
367005,
},
["Dárion e Bolvar de RP Ouvidos"] = {
367008,
},
["Balão de Bate-papo de RP de Bolvar"] = {
367011,
370859,
},
["Matriz de Deslocamento do Corretor"] = {
367013,
},
["[DNT] Clones Up"] = {
367018,
},
["[DNT] Cancel Clones Up"] = {
367019,
},
["Fase Pessoal de Desaparecimento"] = {
367020,
},
["Baú Minado de Xy'rath"] = {
367021,
},
["[DNT] Pet Exclusion Aura"] = {
367022,
},
["Cosmético da Gorja Disparando em Automa"] = {
367024,
367025,
},
["Baú Aberto de Xy'rath"] = {
367026,
},
["Teleporter Tile Visual [DNT]"] = {
367028,
367033,
367034,
367035,
},
["Coroa de Flores Bonita"] = {
367029,
},
["Traje Sobressalente de Xy'rath"] = {
367036,
453927,
},
["Teleporte de Laser da Gorja"] = {
367038,
367039,
367040,
367044,
367045,
367046,
},
["Teleporte de Laser de Automa"] = {
367041,
367042,
367043,
367047,
367048,
367049,
},
["Mimo de Veludo Vermelho"] = {
367052,
367057,
},
["Enlightened Pondering"] = {
367056,
},
["Passagem da Barreira Arcana"] = {
367072,
},
["[DNT] Around Genesis Fields"] = {
367074,
},
["Enleio Primevo"] = {
367076,
367077,
},
["Barreira Fásica"] = {
367078,
},
["Tremores Sísmicos"] = {
367079,
367080,
367082,
367949,
368744,
368907,
368985,
368987,
369247,
369248,
},
["Change Grip Aura Stacks (Current Target) [DNT]"] = {
367101,
},
["Change Grip Aura Stacks (Self) [DNT]"] = {
367102,
388158,
389428,
},
["[DNT] Senses Sync Area Limit"] = {
367103,
},
["[DNT]  Ping Firim Clone"] = {
367107,
},
["[DNT] Ping Firim RTC Done"] = {
367112,
},
["[DNT] Ping Poco RTC Done"] = {
367113,
},
["[DNT] Destroy All Eggs!"] = {
367116,
},
["[DNT] Carrying Eggs"] = {
367118,
},
["Runa Vantus: Skolex, o Devorante Insaciável"] = {
367120,
367121,
},
["Runa Vantus: Dausegne, o Oráculo Decaído"] = {
367125,
367126,
},
["Runa Vantus: Protótipo de Panteão"] = {
367127,
367128,
},
["Runa Vantus: Lihuvim, o Primeiro-arquiteto"] = {
367129,
367130,
},
["Runa Vantus: Halondrus, o Recuperador"] = {
367131,
367132,
},
["Runa Vantus: Anduin Wrynn"] = {
367133,
367134,
},
["Runa Vantus: Senhores do Pavor"] = {
367135,
367136,
},
["[DNT] Pollinate"] = {
367137,
},
["[DNT] Scale Up"] = {
367138,
},
["Runa Vantus: Rygelon"] = {
367139,
367140,
},
["Hazard Blocker Check [DNT]"] = {
367141,
387557,
388157,
389427,
391540,
397497,
},
["Runa Vantus: O Carcereiro, Zovaal"] = {
367142,
367143,
},
["[DNT] Pollinate Complete!"] = {
367145,
},
["Destroços em Queda Aleatórios"] = {
367146,
},
["[DNT] Summon Treasure"] = {
367149,
367396,
367452,
1284711,
},
["Criar Terra Desperta"] = {
367152,
},
["[DNT] Full Scale"] = {
367153,
},
["Orientação do Vento: Lagarto Trovejante"] = {
367154,
},
["Percepção!"] = {
367155,
},
["Inventividade"] = {
367158,
},
["[DNT] Pollen Visual"] = {
367160,
},
["Criar Fogo Desperto"] = {
367161,
},
["Uso do Dispositivo"] = {
367162,
},
["Criar Ordem Desperta"] = {
367163,
},
["Efeito Cosmético de Teleporte do Translocador Anciente do PNJ"] = {
367164,
},
["Criar Ar Desperto"] = {
367165,
},
["Criar Gelo Desperto"] = {
367166,
},
["Criar Decomposição Desperta"] = {
367167,
},
["RTC: Dragões!"] = {
367168,
375007,
},
["Servidor Nascente Derrotado"] = {
367169,
},
["RP Cena 0025 Convo"] = {
367174,
369309,
369310,
},
["Construction Site Duration [DNT]"] = {
367182,
},
["RP Cena 0031 Convo"] = {
367183,
},
["RP Cena 0032 Convo"] = {
367184,
},
["Reproduzir Cena 031 ou 032"] = {
367185,
},
["[DNT] Passed Through"] = {
367188,
},
["Bô de Oficina Prestativo"] = {
367189,
},
["JZB Test Mount"] = {
367190,
},
["Sabre Singular de Xy'rath"] = {
367191,
},
["Baluarte dos Progenitores"] = {
367193,
367194,
},
["Ira com Ativador de Alçapão"] = {
367195,
},
["Visual: Taunt [DNT]"] = {
367196,
},
["Aura de Alçapão"] = {
367197,
},
["Relíquia dos Progenitores Instável"] = {
367199,
},
["Círculo Musical Jiro"] = {
367202,
367203,
367204,
367205,
367207,
367208,
367209,
367210,
},
["Golpes Corruptores"] = {
367211,
367212,
},
["Ping de Mi"] = {
367213,
367219,
},
["Ping de Fá"] = {
367216,
},
["Ping de Só"] = {
367218,
},
["Efêmera Instável"] = {
367220,
367221,
},
["Portador da Luz"] = {
367223,
},
["Florescer Espiritual"] = {
367226,
367230,
367231,
382731,
409894,
1244312,
},
["Tormento Reverberante"] = {
367227,
367228,
},
["Purificar Resplendor"] = {
367229,
},
["Bônus de Vigia de Ping"] = {
367232,
},
["Add Aura Stacks - Progenitor Power + 90 (DNT)"] = {
367233,
},
["Channel: Look Through Right Eye [DNT]"] = {
367234,
},
["Aura: Dirt Climber's Gear [DNT]"] = {
367235,
371800,
},
["Kit de Poções Portátil"] = {
367237,
},
["Summon [DNT]"] = {
367239,
367525,
401028,
425158,
463221,
1214061,
1234854,
1269359,
1279085,
},
["Definir Layout do Andar P3"] = {
367240,
},
["Primeiro Signo"] = {
367241,
},
["Elegia dos Eternos"] = {
367246,
369438,
369439,
369544,
},
["Proteção Quebrada"] = {
367247,
},
["Ping Creatures [DNT]"] = {
367249,
},
["Holofote Viridiano"] = {
367250,
},
["Provação Diminuta"] = {
367252,
},
["Provação Monumental"] = {
367253,
},
["Relíquia dos Progenitores Massiva"] = {
367274,
},
["Efêmera Debilitante"] = {
367275,
367276,
},
["Relíquia dos Progenitores Maculada"] = {
367277,
},
["Efêmera Enfraquecedora"] = {
367278,
367279,
},
["Gatilho de Pontos de Vida P2"] = {
367280,
367282,
},
["Gatilho de Pontos de Vida P3"] = {
367281,
367287,
},
["Eliminar Todo o Sangue de Azeroth"] = {
367284,
},
["[DNT] Place Eggs Visual"] = {
367291,
},
["Oferenda aos Primogênitos"] = {
367293,
},
["Sheep Soul"] = {
367295,
},
["Bat Soul"] = {
367296,
},
["Implosão Cósmica"] = {
367298,
},
["Contribuir: Caixote de Suprimentos de Caça"] = {
367300,
},
["Suprimentos de Caça da Planície"] = {
367301,
},
["Quest Complete: Climb (Dirt) (JDA)"] = {
367302,
},
["Overload Cache"] = {
367305,
367334,
367335,
},
["Reproduzir Filme: [ARF] Final do Raide de Anduin"] = {
367306,
},
["Engenhosidade do Arquiteto"] = {
367307,
368203,
368937,
368976,
},
["Reproduzir Filme do Encerramento do Raide do Carcereiro"] = {
367308,
},
["Reproduzir RTC/Filme: [JPS] Introdução do Raide do Carcereiro"] = {
367309,
},
["Bombardeio Cintilante"] = {
367310,
367312,
367313,
367314,
},
["[DNT] Abandon - Questgiver Returns"] = {
367311,
},
["Prototipagem de Gastrópodes"] = {
367315,
},
["Passeador Selvagem"] = {
367317,
367338,
},
["Aguilhoador Sobrecarregado"] = {
367318,
},
["Lambido"] = {
367322,
367339,
},
["Cosmético dos Anéis"] = {
367324,
},
["Brilhantismo Prismático"] = {
367325,
},
["Abrir a Pedra de Pórtico"] = {
367326,
},
["Brilhantismo Crítico"] = {
367327,
},
["Pular para a Frente"] = {
367328,
},
["Arremetida de Concha"] = {
367329,
},
["Profusão Efêmera"] = {
367330,
},
["Roda de Cantoria"] = {
367331,
},
["Aprendizagem Positiva"] = {
367332,
367425,
},
["Protoforja de Bolso"] = {
367333,
368710,
368723,
368726,
},
["Ninhada do Festim sem Fim"] = {
367336,
},
["Sub-rotinas Adaptativas"] = {
367342,
367343,
},
["Salto Poderoso"] = {
367346,
418315,
},
["[DND] Upgrades - Talent - Glyphic 2 - Keep More Buffs - Rank 3"] = {
367348,
},
["Indumentária: Ornamentos da Meia-noite do Andarilho"] = {
367350,
},
["Orbe de Conquista"] = {
367359,
},
["Kill Credit: Archives Rescued"] = {
367360,
},
["Climb: Progression Aura [DNT]"] = {
367362,
},
["Reforging"] = {
367365,
367366,
367367,
},
["[DNT] Nest Hit Ground Validate"] = {
367368,
},
["[DNT] Summon Bees"] = {
367373,
},
["Pocopoc"] = {
367376,
},
["Ride Orb (DNT)"] = {
367378,
},
["Passeadores Selvagem"] = {
367385,
},
["Glifo do Lupino Espectral"] = {
367387,
367389,
},
["Lupino Espectral"] = {
367388,
},
["Glifo do Vulpino Espectral"] = {
367391,
367393,
},
["Vulpino Espectral"] = {
367392,
},
["Visual de Conquista da Runa de Danação"] = {
367401,
},
["Is On Summit [DNT]"] = {
367402,
},
["Aprendizagem Negativa"] = {
367403,
367423,
},
["Coleção de Conquistas"] = {
367404,
},
["Aprimoramento Eterno"] = {
367405,
},
["Queimaduras Sódicas"] = {
367406,
},
["Armadura não consertada"] = {
367413,
368171,
368174,
368219,
},
["Caminho do Mercador Velhaco"] = {
367416,
},
["[DNT] Boss Emote - Controller Siphoning Power"] = {
367417,
},
["Channel: Push Water Current [DNT]"] = {
367419,
377530,
},
["Clonar Pings"] = {
367420,
369420,
369425,
369426,
369428,
369429,
},
["Conduítes de Graça"] = {
367421,
},
["Ritual da Dominação"] = {
367432,
367437,
},
["[DNT] Kicked the Hornet's Nest"] = {
367434,
},
["[DNT] Set to Has Kicked Record"] = {
367435,
},
["[DNT] Cancel Kicked the Hornet's Nest"] = {
367436,
},
["Conversation - Íncubo de Suramar"] = {
367439,
},
["[DNT] Complete Tracking Quest"] = {
367441,
376589,
376590,
376591,
376594,
376649,
376651,
376652,
376653,
376654,
384555,
384716,
392156,
392588,
396185,
398639,
398644,
398648,
398662,
398670,
398674,
399758,
400048,
408118,
408135,
408329,
420057,
426353,
443002,
1225776,
},
["[DNT] Summon Nest"] = {
367442,
},
["Conversa - Íncubo de Azsuna"] = {
367443,
},
["Conversa - Íncubo de Alta Montanha"] = {
367444,
},
["Conversa - Íncubo de Trommheim"] = {
367445,
},
["Conversa - Íncubo de Val'sharah"] = {
367448,
},
["Minimizar"] = {
367453,
367497,
},
["Ovo de Vespa"] = {
367454,
},
["Brilhantemente Magistral"] = {
367455,
},
["Pocopoc Minimizada"] = {
367456,
},
["Brilhantemente Versátil"] = {
367457,
},
["Brilhantemente Acelerado"] = {
367458,
},
["Ovo Esmagado"] = {
367459,
},
["Eclosão da Vespa"] = {
367460,
},
["Cancelar Minimizar"] = {
367461,
},
["[DNT] Nest Summon Gone Tracker"] = {
367462,
},
["[DNT] Summon Devourers"] = {
367463,
},
["Cabeças"] = {
367466,
},
["Caudas"] = {
367467,
},
["Ativar Nodo de Transporte de Anduin"] = {
367468,
},
["Implemento de Difusão do Protetor"] = {
367470,
367471,
367472,
},
["Barra de Energia de Pocopoc"] = {
367474,
367475,
},
["Ré"] = {
367477,
},
["[DNT] Do"] = {
367478,
},
["[DNT] Re"] = {
367479,
},
["[DNT] Mi"] = {
367480,
},
["[DNT] Fa"] = {
367482,
},
["[DNT] Sparkle  Rune"] = {
367483,
},
["Mutilagarra Cruel"] = {
367484,
367485,
384150,
},
["Onda de Poeira"] = {
367486,
},
["Lá"] = {
367487,
},
["Mi"] = {
367490,
},
["Ti"] = {
367491,
},
["Dó"] = {
367492,
},
["Fá"] = {
367493,
},
["REUTILIZAR"] = {
367495,
367529,
1285773,
},
["Para-raios Shikaar"] = {
367498,
},
["Revocação Silábica"] = {
367499,
},
["Gargalhada Horrenda"] = {
367500,
400386,
1214680,
},
["[DNT] Locks Visual"] = {
367501,
},
["Explosão Constante"] = {
367502,
367522,
},
["Estouro de Hiperluz"] = {
367508,
},
["Suprimento Limitado"] = {
367513,
},
["Inspecionando Mercadorias"] = {
367514,
},
["Remover Pilha de Poções"] = {
367515,
},
["Ping Creatures 2 [DNT]"] = {
367520,
},
["Virote Ósteo"] = {
367521,
382621,
472072,
},
["Poder Insuportável"] = {
367523,
},
["Geração de Corretor"] = {
367524,
368400,
471194,
},
["Míssil Dizimador"] = {
367527,
},
["Escudo de Vida Redirecionado"] = {
367530,
368383,
368903,
},
["Portal do Devorador Maior"] = {
367531,
},
["Dreno da Fissura Maior"] = {
367532,
},
["Emersão de Skolex"] = {
367533,
},
["Dreno da Fissura"] = {
367534,
},
["Cosmético de Rastejante"] = {
367535,
},
["Ativação do Extrator"] = {
367536,
},
["Destruir Górjuro"] = {
367537,
367538,
367654,
},
["Impacto da Reformação"] = {
367549,
},
["[DNT] Cancel all Rune Auras"] = {
367550,
},
["Reconvocando"] = {
367551,
},
["[DNT] Complete Puzzle Tracking Quest"] = {
367552,
},
["Expurgo Negro"] = {
367554,
367569,
},
["Temperatura Ideal de Núcleo"] = {
367555,
},
["Dragonhawk Soul"] = {
367558,
},
["Elekk Soul"] = {
367559,
},
["Tallstrider Soul"] = {
367560,
},
["Pig Soul"] = {
367562,
},
["[DNT] Screechflight Beam Channeling"] = {
367564,
},
["Criar Ira Desperta"] = {
367567,
},
["Transformação Protopológica"] = {
367568,
},
["Sob Fogo"] = {
367570,
},
["Baluarte da Gênese"] = {
367573,
},
["Indumentária: Sinos do Arlequim de Negraluna"] = {
367579,
},
["Combatente Detecta Jogador"] = {
367580,
367581,
},
["Indumentária: Fios Violeta do Vagabundo"] = {
367582,
},
["Indumentária: Ornamentos Violeta do Andarilho"] = {
367583,
},
["Decomposição Ambiental"] = {
367584,
},
["Espada Longa Derretida Primeva"] = {
367585,
},
["Maça Derretida Primeva"] = {
367586,
},
["Bagateira Calcinada de Obsidiana"] = {
367587,
},
["Alabarda Calcinada de Obsidiana"] = {
367588,
},
["Quebra-fuça Calcinado de Obsidiana"] = {
367589,
},
["Espadão Calcinado de Obsidiana"] = {
367590,
},
["Esmagador Calcinado de Obsidiana"] = {
367591,
},
["Invocadora Calcinada de Obsidiana"] = {
367592,
},
["Fatiador Calcinado de Obsidiana"] = {
367593,
},
["Acha Rúnica Calcinada de Obsidiana"] = {
367594,
},
["Soqueira de Dracônio"] = {
367595,
},
["Punhal de Dracônio"] = {
367596,
},
["Estilete de Dracônio"] = {
367597,
},
["Grande Maça de Dracônio"] = {
367598,
},
["Espada de Dracônio"] = {
367599,
},
["Machado de Dracônio"] = {
367600,
},
["Avambraços Derretidos Primevos"] = {
367601,
},
["Correão Derretido Primevo"] = {
367602,
},
["Brafoneiras Derretidas Primevas"] = {
367603,
},
["Coxotes Derretidos Primevos"] = {
367604,
},
["Elmo Derretido Primevo"] = {
367605,
},
["Manoplas Derretidas Primevas"] = {
367606,
},
["Escarpes Derretidas Primevas"] = {
367607,
},
["Peitoral Derretido Primevo"] = {
367608,
},
["Braçadeiras de Placa do Explorador"] = {
367609,
},
["Botas de Placa do Explorador"] = {
367610,
},
["Fecho Perito do Explorador"] = {
367611,
},
["Munhequeira Aliada do Companheirismo"] = {
367614,
395965,
396174,
},
["Guarda-peito Aliado da Generosidade"] = {
367615,
},
["Coturnos da Impunidade em Fúria"] = {
367616,
371841,
},
["Elmo da Vingança em Fúria"] = {
367617,
},
["Cinto de Fogofrio Instável"] = {
367618,
},
["Guarda-pernas de Fogofrio da Preparação"] = {
367619,
},
["Coral-espreitadora Ondarraia"] = {
367620,
},
["Estrela Perversa Potencializada"] = {
367621,
367631,
367632,
367634,
369353,
},
["Defensor Derretido Primevo"] = {
367622,
},
["Escudo do Lar"] = {
367623,
372031,
372032,
},
["Aura Espelhada"] = {
367626,
},
["Indumentária: Munições do Coureador"] = {
367627,
},
["Indumentária: Correntes dos Valarjares Honrados"] = {
367633,
},
["[DNT] Check for Senses Sync Already Up"] = {
367635,
},
["{DNT} Cancel Senses Sync Aura"] = {
367636,
},
["Indumentária: Ornamentos Lazúli do Errante"] = {
367637,
},
["Indumentária: Panos Lazúli do Vagante"] = {
367638,
},
["Limpar Rapace Ligeiro"] = {
367639,
367640,
},
["Trigger P1 A Broadcast [DNT]"] = {
367641,
},
["Dominar Manifestação"] = {
367642,
},
["Trigger P1 B Broadcast [DNT]"] = {
367644,
},
["Trigger P2 A Broadcast [DNT]"] = {
367645,
},
["Trigger P2 B Broadcast [DNT]"] = {
367646,
},
["Trigger P3 A Broadcast [DNT]"] = {
367647,
},
["Trigger P3 B Broadcast [DNT]"] = {
367648,
},
["Trigger P3 C Broadcast [DNT]"] = {
367649,
},
["Trigger P3 D Broadcast [DNT]"] = {
367650,
},
["Tenacidade do Sobrevivente"] = {
367651,
},
["Dentada Venenosa"] = {
367652,
368155,
},
["[DNT] Pylon Activation Credit"] = {
367653,
},
["Atração da Luz"] = {
367658,
},
["Chanel Moderno"] = {
367666,
},
["Visual: Disappear [DNT]"] = {
367667,
},
["Visual: Time Ending [DNT]"] = {
367668,
},
["Manifestar Padrão"] = {
367669,
},
["Lupino do Elo do Coração"] = {
367673,
367704,
},
["Grande Serpe Empanturrada de Éter"] = {
367676,
},
["Flight Path Backup [DNT]"] = {
367677,
},
["Escalonamento"] = {
367678,
},
["Evocar Blasfêmia"] = {
367679,
387160,
},
["Cabeçada de Vombate"] = {
367682,
367687,
367689,
},
["Monitor de Vida de Azeroth"] = {
367683,
},
["Gatilho de Pontos de Vida de Azeroth"] = {
367685,
},
["[DNT] Afterlife Core Spawn"] = {
367690,
367691,
},
["Ichabod"] = {
367696,
},
["Definir Mapa da Pedra-chave: Tazavesh: Gambito de So'leah"] = {
367697,
},
["Definir Mapa da Pedra-chave: Tazavesh: Ruas das Maravilhas"] = {
367698,
},
["Ursoquinho"] = {
367702,
},
["Reintegração de Diagrama: Lupino do Elo do Coração"] = {
367703,
},
["Crisol"] = {
367706,
},
["Liga de Fogofrio"] = {
367712,
},
["Liga Calcinada de Obsidiana"] = {
367713,
},
["Liga em Fúria"] = {
367714,
},
["Key"] = {
367715,
},
["Talho de Lupino"] = {
367722,
367726,
},
["Aplicar Barda Rocha Negra"] = {
367725,
367727,
},
["Seguidores de Asa da Morte: Forçar Reação"] = {
367730,
},
["[DNT] Teleport Out of Vessel Chamber"] = {
367731,
},
["Sabedoria da Rapinante"] = {
367733,
367734,
},
["Hum A [DNT]"] = {
367736,
},
["Hum B [DNT]"] = {
367737,
},
["Hum C [DNT]"] = {
367738,
},
["Sagui do Olho Aberto"] = {
367743,
},
["Open Window: Explorers - Cataloger's Camp [DNT]"] = {
367744,
},
["Camera: UI Widget + Progression [DNT]"] = {
367745,
448447,
},
["Zumbisson"] = {
367748,
},
["Filme"] = {
367749,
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
["[DNT] Invis"] = {
367757,
},
["[DNT] See Ball"] = {
367758,
},
["Bofetada Cósmica"] = {
367760,
367761,
367762,
},
["[DNT] Create Item"] = {
367766,
418601,
418764,
418765,
418766,
422645,
422650,
422657,
422658,
422660,
422661,
422662,
422664,
451915,
1221554,
1259400,
1284749,
},
["[DNT] Destroy Item"] = {
367767,
397517,
413098,
432328,
433267,
462975,
},
["Garrlok"] = {
367768,
},
["Banir Alma"] = {
367771,
},
["Gerar Imagem Espelhada (Ignorar Mudança de Fase, Efeitos Cosméticos do Fantasma)"] = {
367772,
},
["Raio d'Água 2"] = {
367773,
},
["Cancelar Alma Perdida"] = {
367774,
},
["Alma Exilada"] = {
367775,
},
["Esmagacasco"] = {
367778,
},
["Formações Cósmicas"] = {
367779,
367780,
367781,
},
["Hidden Cooldown for Glimmer of Satisfaction [DNT]"] = {
367782,
},
["Award Glimmer of Satisfaction [DNT]"] = {
367783,
},
["Recarregar Filme"] = {
367786,
},
["Brandir Partisan"] = {
367787,
},
["Shoo Pest [NYI]"] = {
367789,
},
["[DNT] Armored Dog Dissolve In"] = {
367790,
},
["Aprimoramento de Dispositivo Retratrônico"] = {
367791,
},
["Estojo de Filme de Retirada Rápida"] = {
367793,
},
["Pedra da Sorte"] = {
367794,
},
["Guardiã da Caçadora"] = {
367800,
},
["Estilhaço da Fenda Pulsante"] = {
367802,
368747,
368775,
},
["Arca de Tesouros Adquiridos"] = {
367804,
367805,
},
["[DNT] Summon: Aethas"] = {
367806,
367845,
367856,
},
["Impacto do Rompe-terra"] = {
367808,
368634,
369068,
369069,
369070,
},
["[DNT] Ping Summons - SE"] = {
367809,
367810,
367812,
},
["[DNT] Maintain Summons: Aethas - SE"] = {
367811,
},
["Under Construction - Preview Visual (JDA)"] = {
367814,
},
["[DNT] Cancel Summons"] = {
367816,
367849,
367860,
368876,
368882,
407722,
414736,
414737,
414738,
},
["RP Scene 009 Trash Event Started Convo"] = {
367817,
},
["[DNT] Ping Ward - SE"] = {
367818,
},
["Existência Blasfema"] = {
367819,
387162,
},
["Interação com Ouro Genérica do Alfa"] = {
367820,
},
["[DNT] Activating Ward"] = {
367821,
},
["[DNT] Summon: Rommath"] = {
367822,
367846,
367857,
},
["[DNT] Maintain Summons: Rommath - SE"] = {
367823,
},
["RP Scene 009 Trash Event Ended Convo"] = {
367825,
},
["Tartaruga Casco Verde Selvagem"] = {
367826,
},
["Sala de Monstros do Concílio Limpa"] = {
367827,
367828,
},
["Corrupção Deliberada"] = {
367831,
},
["Waterfall Splash [DNT]"] = {
367833,
385692,
385821,
385826,
386155,
391697,
391702,
391703,
391704,
391706,
},
["Elder Ara Leaves ZM [DNT]"] = {
367834,
},
["Núcleo de Intensidade do Recuperador"] = {
367835,
367836,
368894,
368932,
},
["Halondrus"] = {
367837,
},
["Visual: Reading [DNT]"] = {
367839,
407662,
1221514,
1251894,
},
["[DNT] Ping Summons - SW"] = {
367842,
367843,
367844,
},
["[DNT] Maintain Summons: Rommath - SW"] = {
367847,
},
["[DNT] Maintain Summons: Aethas - SW"] = {
367848,
},
["[DNT] Ping Ward - SW"] = {
367850,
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
["[DNT] Ping Summons - N"] = {
367853,
367854,
367855,
},
["[DNT] Maintain Summons: Rommath - N"] = {
367858,
},
["[DNT] Maintain Summons: Aethas - N"] = {
367859,
},
["Elemental Estabilizado"] = {
367861,
},
["[DNT] Ping Ward - N"] = {
367862,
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
373028,
374652,
396912,
1241510,
1241890,
1242099,
1244612,
1279018,
1279059,
1279737,
1281330,
1281380,
1287160,
1287335,
},
["Kodo de Cerco Encouraçado"] = {
367875,
},
["[DNT] TEST LAUNCHER"] = {
367876,
},
["Reagente Opcional de Zereth Mortis"] = {
367878,
},
["Gaiola de Ideias Invasiva"] = {
367885,
368785,
},
["Xyspada para Longe"] = {
367891,
},
["Fonte de Poder Efêmero"] = {
367894,
},
["Recipiente das Possibilidades Profundas"] = {
367898,
},
["[DNT] Side 10 - Pt 1 - Ping Wave Controller"] = {
367899,
},
["Infusão Celestial"] = {
367907,
373840,
373903,
1241059,
},
["Restabilized Area (DNT)"] = {
367908,
},
["Teia Diáfana Ressoante"] = {
367911,
367938,
},
["Carapaça Ressoante"] = {
367912,
367939,
},
["Muco Ressoante"] = {
367913,
367940,
},
["Recrescimento Ressoante"] = {
367914,
367941,
},
["Evocar Decomposição"] = {
367919,
367920,
367923,
},
["Eclipse Sinistro"] = {
367924,
368645,
369287,
369294,
369318,
},
["Cicatrizes da Contenda Fraterna"] = {
367929,
367930,
},
["Esperança do Leão"] = {
367950,
368689,
},
["Desespero do Remanescente"] = {
367951,
368690,
},
["Singularidade Suprema"] = {
367952,
368845,
368863,
368865,
},
["Julgamento Perverso"] = {
367953,
369046,
369067,
369071,
369097,
369163,
369165,
369183,
369238,
},
["[DNT] Frisson Fight"] = {
367956,
},
["Preservação"] = {
367959,
412889,
},
["[DNT] Trigger Berserk"] = {
367964,
},
["Indumentária: Invólucro Bélico dos Valarjares Honrados"] = {
367967,
},
["Untamed Verdure Treasure 01 [DNT]"] = {
367969,
},
["Areias Prodigiosas"] = {
367971,
367972,
367973,
367977,
367978,
},
["Neutralizar Segurança"] = {
367982,
367983,
},
["Neutralização da Segurança"] = {
367984,
},
["[DNT] On Complete Cover"] = {
367997,
368181,
},
["[DNT] Place Unpowered Keystone Sound"] = {
368008,
},
["Missão de Introdução do Carcereiro Concluída"] = {
368009,
},
["Missão de Encerramento do Carcereiro Concluída"] = {
368010,
},
["Missão de Encerramento do Anduin Concluída"] = {
368011,
},
["Poça Podre Inchada"] = {
368014,
368015,
},
["Ping de Mograine"] = {
368016,
},
["Derrubada da Mina do Castigador"] = {
368017,
},
["Summon Vombata"] = {
368018,
368073,
},
["Ressonância Cinética"] = {
368024,
368062,
},
["Ressonância de Cisão"] = {
368025,
368061,
368441,
},
["Pocopoc Ride Vehicle"] = {
368026,
},
["Despawn Summoned Vehicle"] = {
368028,
},
["Bufonídeos Pululantes"] = {
368029,
368030,
},
["Eclodir"] = {
368035,
368037,
368039,
1304026,
},
["Cera de Provis"] = {
368038,
},
["Relíquia Vy"] = {
368040,
},
["[DNT] Ping Console"] = {
368041,
},
["Sacos de Ninhada"] = {
368042,
368043,
368044,
},
["Pústulas Infectadas"] = {
368045,
},
["Teia Cósmica"] = {
368047,
368052,
},
["Relíquia Wo"] = {
368049,
},
["Integração de Automas"] = {
368050,
},
["Relíquia Urh"] = {
368053,
},
["[DNT] Console A"] = {
368055,
},
["[DNT] Console B"] = {
368056,
},
["[DNT] Console C"] = {
368057,
},
["[DNT] Console D"] = {
368058,
},
["[DNT] Console E"] = {
368059,
},
["Construir Automa"] = {
368064,
368160,
},
["Construir Automa Vy"] = {
368065,
},
["Construir Automa Urh"] = {
368066,
},
["Construir Automa Wo"] = {
368067,
},
["Recipiente da Amostra de Firim"] = {
368068,
},
["Decriptografada"] = {
368070,
},
["Preservação ou Devastação"] = {
368072,
},
["Campo de Deslocamento"] = {
368078,
},
["Campo Vivificador"] = {
368079,
},
["Quasar Sombrio"] = {
368080,
368082,
368084,
368393,
368461,
368462,
368467,
368468,
368469,
368470,
368471,
368472,
368473,
368474,
368475,
1279420,
1279436,
1281484,
1282469,
1282470,
1285559,
1285560,
1285561,
},
["Rugido Fatigante"] = {
368085,
},
["Recipiente de Espécime de Firim"] = {
368086,
368088,
368107,
368108,
368109,
368110,
368111,
368112,
368113,
368114,
368116,
368118,
368121,
},
["Play RTC: Traitors! [DNT]"] = {
368102,
},
["Campo de Aceleração"] = {
368103,
368104,
},
["Rato-da-gorja Empestilado Colossal"] = {
368105,
},
["Evocar Relíquia Vy (A)"] = {
368106,
369306,
},
["Evocar Relíquia Wo (B)"] = {
368115,
369307,
},
["Evocar Relíquia Urh (C)"] = {
368117,
369308,
},
["Play RTC: Firing Squad [DNT]"] = {
368119,
},
["Kill Credit / Teleport for Firing Squad [DNT]"] = {
368120,
},
["[DNT] Orb Visual"] = {
368122,
386913,
389589,
1233624,
},
["Quest Complete: Camera (JDA)"] = {
368123,
},
["Pterrordax Dourado Encouraçado"] = {
368126,
},
["Rato-da-gorja Espectrificado Colossal"] = {
368128,
},
["Kill Credit / Teleport for Exploding Through [DNT]"] = {
368131,
},
["[DNT] Ping Wave Controller - W1 Start Ping"] = {
368132,
},
["Play RTC: Exploding Through [DNT]"] = {
368133,
},
["Manter Evocação: Vikings Perdidos: Evocar Vikings"] = {
368135,
},
["[DNT] Ping Wave Controller - Side 10 - Wave Reset Ping"] = {
368137,
},
["[DNT] Side 10 - Pt 2 - Ping Wave Controller"] = {
368138,
},
["Aura do Arco"] = {
368139,
},
["[DNT] Ping Wave Controller - W2 Start Ping"] = {
368140,
},
["[DNT] Beetle Enhancement"] = {
368141,
},
["[DNT] Side 10 - Pt 3 - Ping Wave Controller"] = {
368142,
},
["[DNT] Ping Wave Controller - W3 Start Ping"] = {
368143,
},
["[DNT] Ongoing Wave Aura"] = {
368144,
},
["Play RTC: Schnottz So Fast [DNT]"] = {
368148,
},
["Play RTC: Tailgunner! [DNT]"] = {
368150,
},
["[DNT] Ping Wave Controller - W3 Complete Ping"] = {
368151,
},
["[DNT] Reset Teleport"] = {
368152,
},
["Tailgunner! Plane Section [DNT]"] = {
368154,
},
["Feitor de Zereth"] = {
368158,
},
["Campo de Ocultação Wo"] = {
368162,
368244,
370448,
},
["Veneno Grudento"] = {
368163,
368191,
},
["[DNT] Finish Line"] = {
368164,
},
["[DNT] Summon Chest Cover"] = {
368165,
406424,
},
["Barragem Carregada"] = {
368166,
368167,
368168,
368169,
433861,
},
["Drone de Defesa"] = {
368170,
},
["Poção de Examinar"] = {
368173,
},
["Varredura Defensiva"] = {
368175,
368177,
},
["[DNT] Racing Bell"] = {
368179,
},
["Cancelar Fragmentos"] = {
368180,
},
["Protocolo de Fortificação Vy"] = {
368183,
},
["Padrão de Regeneração Wo"] = {
368184,
},
["[DNT] Conditioned Vis"] = {
368185,
},
["Play RTC: Fall of Neferset City [DNT]"] = {
368189,
},
["Teleport for Fall of Neferset City [DNT]"] = {
368190,
},
["Play RTC: Harrison Jones and the Temple of Uldum [DNT]"] = {
368201,
},
["Teleport for Harrison Jones and the Temple of Uldum [DNT]"] = {
368202,
},
["Armadura Perdida"] = {
368204,
},
["Destino Desatado"] = {
368205,
368206,
},
["Assistente Pré-fabricado"] = {
368207,
368208,
368210,
},
["Esmagar Ovo!"] = {
368214,
},
["[DNT] Goodbye"] = {
368217,
},
["Matar Come-mundos Perversos"] = {
368222,
368227,
},
["Indumentária: Talacascas do Pesadelo do Arquidruida"] = {
368236,
1218925,
},
["Evocar Relíquias"] = {
368237,
368628,
369305,
},
["Cifra Urh Decriptografada"] = {
368239,
},
["Cifra Vy Decriptografada"] = {
368240,
368495,
368496,
368499,
},
["Cifra Wo Decriptografada"] = {
368241,
},
["Locked"] = {
368242,
},
["Sede de Sangue Ressoante"] = {
368245,
},
["Destroços Estilhaçados"] = {
368246,
368247,
369803,
},
["Indumentária: Paramentos da Caldeira Adormecida"] = {
368248,
},
["Indumentária: Ossos do Caçador de Sangue"] = {
368249,
},
["Indumentária: Trapos do Bucaneiro Espadachim"] = {
368250,
},
["[DNT] Ceremony"] = {
368252,
368266,
375610,
},
["Jogar Escavadores Mágicos"] = {
368253,
},
["[DNT] Cancel Ceremony"] = {
368254,
},
["Superaceleração do Núcleo"] = {
368255,
},
["Escavação Mágica"] = {
368256,
382012,
},
["Superaceleração da Eternidade"] = {
368257,
368529,
368530,
369266,
},
["Adicionar Coroa"] = {
368258,
},
["Ping em Criatura"] = {
368260,
},
["Guardião das Relíquias"] = {
368268,
369304,
},
["[DNT] Waiting for Ch 01 RP to end"] = {
368269,
},
["Indumentária: Ornamentos Carmesins do Errante"] = {
368270,
},
["[DNT] Screechflight Egg Omni-Channeling"] = {
368271,
},
["Indumentária: Panos Carmesins do Vagante"] = {
368272,
},
["Evocar e Manter Monarca Gnoll, Desmontado"] = {
368274,
},
["Curas Vinculadas"] = {
368275,
},
["Saca de Frutas Misteriosas"] = {
368278,
368281,
368284,
368290,
368291,
368300,
368302,
},
["Evocar Monarca Gnoll, Desmontado"] = {
368279,
},
["Barreira da Profanação"] = {
368282,
},
["Dispensar Monarca Gnoll"] = {
368285,
},
["Armadilha Tóxica"] = {
368286,
368287,
368296,
368297,
368299,
1286728,
1286731,
},
["Conversa com Comandante-de-escama Viridia"] = {
368293,
},
["Sentinela Carregada"] = {
368295,
},
["Indumentária: Loriga dos Valarjares Honrados"] = {
368301,
},
["Evocar Monarca Gnoll, Montado"] = {
368303,
},
["Evocar e Manter Gnoll Monarca, Montado"] = {
368304,
},
["Indumentária: Ornamentos Nevados do Andarilho"] = {
368305,
},
["Indumentária: Panos Nevados do Vagante"] = {
368306,
},
["Indumentária: Trapos do Bucaneiro Audaz"] = {
368307,
},
["Ativar EXPLOVÃO"] = {
368309,
368311,
368795,
},
["[DNT] Cancel Q5 Convos"] = {
368310,
},
["Arsenal: Armamentos de Fogovil Rubi"] = {
368312,
},
["[DNT] Mark Complete"] = {
368313,
430502,
},
["Ranúnculo"] = {
368314,
},
["Núcleo de Automa Infestado"] = {
368316,
},
["To'no está Perto"] = {
368317,
},
["Evocar To'no"] = {
368318,
},
["Vine-Choked Protector Ping (DNT)"] = {
368319,
},
["Poça Ácida de Luz"] = {
368321,
},
["Notas da Canção"] = {
368323,
},
["Acrescentar Afixo de Pedra-chave: Criptografada"] = {
368328,
},
["Evocar e Manter Visgo de Montaria"] = {
368330,
},
["Evocar Visgo de Montaria"] = {
368331,
},
["Gerar Cosméticos de Conquista de Anduin"] = {
368333,
},
["Lembrança Assombrosa"] = {
368335,
432892,
},
["[DNT] Wombat Enhancement"] = {
368336,
},
["[DNT] Snail Enhancement"] = {
368337,
},
["[DNT] Elemental Enhancement"] = {
368338,
},
["[DNT] Spider Enhancement"] = {
368339,
},
["Emaranhado em Teia Diáfana"] = {
368340,
},
["Envenenado com Teia Diáfana"] = {
368341,
},
["Recrescimento de Geoelemental"] = {
368342,
},
["Estilhaçamento do Recrescimento do Geoelemental"] = {
368343,
},
["Procurando Ameaças"] = {
368344,
368345,
},
["Glifos Ômega"] = {
368346,
},
["Glifo Ômega"] = {
368347,
368348,
368349,
368350,
368351,
368352,
368353,
368354,
368358,
},
["Detonação Ômega"] = {
368355,
368356,
368357,
368359,
368360,
368361,
368362,
},
["Definir Abertura de Layout do Andar"] = {
368367,
},
["[DNT] Inside Decloaker Area"] = {
368369,
},
["[DNT] Grunt Glitch"] = {
368372,
},
["Fome Devoradora"] = {
368373,
368374,
},
["Chão Devorado"] = {
368378,
},
["Imbuição com Elementos"] = {
368380,
398852,
400655,
400656,
},
["[DNT] Ability 00 - Periodic"] = {
368382,
373142,
375432,
375537,
377784,
378045,
378135,
378931,
},
["Cancelar Gatilho de Pontos de Vida P2"] = {
368384,
},
["Cancelar Gatilho de Pontos de Vida P3"] = {
368385,
},
["Ensinamentos dos Anciãos"] = {
368389,
},
["Início do Ritual da Nascente"] = {
368390,
},
["Encerramento do Ritual da Nascente"] = {
368391,
},
["Chilique"] = {
368396,
368416,
368477,
449201,
449202,
},
["Punção"] = {
368401,
1215411,
},
["Golpes Perfuradores"] = {
368402,
},
["[DND] Spawn Visual State 00"] = {
368404,
373134,
374962,
375498,
},
["Últimos Momentos"] = {
368410,
},
["Arremesso de Mel"] = {
368411,
},
["Momento de Necessidade"] = {
368412,
368415,
368435,
},
["Arremesso de Carne"] = {
368414,
384415,
384416,
},
["Arremesso de Tecido"] = {
368417,
},
["[DNT] Proc On Combat"] = {
368419,
373136,
374981,
375534,
377775,
378044,
378133,
378930,
},
["Arremesso de Protocarne"] = {
368421,
},
["Arremesso de Torta"] = {
368422,
},
["Arremesso de Melão"] = {
368425,
},
["[DND] Area Trigger Visual"] = {
368426,
373132,
373890,
},
["[DNT] Turn Valve Sound"] = {
368427,
},
["Luz Emergente"] = {
368428,
},
["Restaurar Recursos"] = {
368436,
368438,
},
["Maré Cósmica"] = {
368440,
368445,
368446,
368447,
368448,
368449,
},
["Infusão Ritual"] = {
368442,
},
["Gêmeo Dimensional"] = {
368450,
},
["Baluarte do Guardião"] = {
368457,
368458,
},
["Ataque do Guardião"] = {
368459,
368460,
},
["Ventos de Força Tempestuosa"] = {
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
["Protocolo de Banimento"] = {
368478,
},
["Q4 Start RP Conversation [DNT]"] = {
368479,
},
["[DNT] Proc On Death"] = {
368480,
373175,
374977,
375524,
377777,
378050,
378138,
378936,
},
["Cosmético - Canalização"] = {
368481,
},
["[DNT] Proc On Death Effect"] = {
368482,
373176,
374983,
375527,
376416,
376423,
376424,
376425,
377792,
378052,
378140,
378942,
},
["Destruição da Vanguarda de Jaina"] = {
368489,
368490,
},
["Decantador do Potencial Inexplorado"] = {
368491,
},
["Restauração Urh"] = {
368494,
},
["Depositando"] = {
368498,
},
["Subir na Árvore"] = {
368500,
368501,
368503,
},
["Chamado da Rapinante"] = {
368502,
368504,
},
["Dispensar Monarca Gnoll Montado"] = {
368505,
},
["Lufada Mortífera"] = {
368506,
},
["[DNT] Spell Ping - Lure Matriarch Conversation Over"] = {
368508,
},
["Ímpeto Aguilhante"] = {
368522,
368523,
},
["Ativar Nodo de Transporte de Anduin para Pular Missão"] = {
368531,
},
["Destruição da Vanguarda de Thrall"] = {
368532,
368533,
},
["Destruição da Vanguarda de Sylvana"] = {
368534,
368535,
},
["Destruição da Vanguarda de Uther"] = {
368536,
368537,
},
["Destruição da Vanguarda de Bolvar"] = {
368538,
368539,
},
["Armadura Divina"] = {
368548,
368549,
368550,
},
["Garras da Banshee"] = {
368551,
368552,
368553,
},
["Dispensar Visgo de Montaria"] = {
368554,
},
["[DNT] Unleashed"] = {
368555,
},
["Generic RP Spell"] = {
368556,
368762,
369082,
369083,
369095,
369096,
369206,
369209,
369211,
369213,
369246,
369249,
369250,
369251,
369311,
369312,
369447,
369450,
369676,
369678,
369692,
},
["Conceder Cifra"] = {
368557,
368558,
},
["Teleporte: Jugo da Dominação"] = {
368563,
},
["Bombardeio Sombrio"] = {
368567,
368568,
368569,
},
["Pôr Jogador e Monarca no Veículo"] = {
368571,
},
["Espiral Devoradora"] = {
368572,
368608,
368617,
},
["[DNT] Complete Teleport"] = {
368574,
},
["Habilidade Genérica de Escória"] = {
368576,
},
["[DNT] Changed Color"] = {
368577,
368578,
368579,
},
["Impacto de Luz Desoladora"] = {
368580,
368582,
368584,
},
["Abandonar Missão do Visgo de Montaria"] = {
368581,
},
["Eflúvio das Almas"] = {
368585,
368725,
},
["[DNT] Kick Ready"] = {
368586,
368594,
},
["Mordida de Devorador Hidrófobo"] = {
368587,
},
["[DNT] Hold Tight Ready"] = {
368595,
},
["[DNT] Command Ready"] = {
368596,
},
["[DNT] Pull the Reins Ready"] = {
368597,
},
["[DNT] Reins Ready"] = {
368598,
},
["Disruptor Górjuro"] = {
368600,
},
["Mordiscante Rastejante"] = {
368602,
},
["[DNT] Side 10 - Matriarch Lure Convo Over"] = {
368603,
},
["Poça Ácida Média"] = {
368604,
},
["Poça Ácida Elevada"] = {
368605,
},
["Passeio Aéreo Guiado!"] = {
368606,
},
["Pilar de Luz Desoladora"] = {
368607,
},
["[DNT] Side 10 - Abandon Event"] = {
368609,
},
["Owen Debug"] = {
368611,
},
["[DND] Ride Vehicle Immunities"] = {
368618,
},
["Peçonha do Come-morte"] = {
368619,
},
["Graça dos Primogênitos"] = {
368622,
},
["[DNT] Kill Credit: Incense Placed"] = {
368625,
},
["Relíquias Contrabandeadas"] = {
368627,
},
["[DNT] Tracking Aura"] = {
368629,
374423,
},
["[DNT] Burning Incense"] = {
368630,
},
["Cosmético Chocante"] = {
368631,
},
["Primeira Runa"] = {
368635,
},
["Segunda Runa"] = {
368636,
},
["Terceira Runa"] = {
368637,
},
["Quarta Runa"] = {
368638,
368639,
},
["Última Runa"] = {
368641,
368642,
},
["Maça Adquirida"] = {
368649,
368652,
368655,
368657,
},
["Machado Adquirido"] = {
368650,
368656,
},
["Varinha Adquirida"] = {
368653,
368654,
},
["Teleporte para Krev'rel"] = {
368658,
},
["Módulo de Ombros do Sepulcro"] = {
368663,
},
["Módulo de Torso do Sepulcro"] = {
368664,
},
["Módulo de Elmo do Sepulcro"] = {
368665,
},
["Módulo de Perna do Sepulcro"] = {
368666,
},
["Módulo de Mão do Sepulcro"] = {
368667,
},
["Mandar Gnoll Monarca para Entrega"] = {
368680,
},
["Efêmera"] = {
368682,
368683,
369502,
},
["Favorecimento Eterno"] = {
368687,
368688,
},
["Bênção do Inverno Iminente"] = {
368693,
368698,
},
["Bênção do Comando Divino"] = {
368694,
368699,
369185,
},
["Bênção da Esperança Colhida"] = {
368695,
368701,
},
["Bênção da Vitória Garantida"] = {
368696,
369186,
369187,
369188,
},
["Bênção do Fim"] = {
368697,
368702,
369196,
},
["Tomar as Rédeas"] = {
368703,
368704,
467722,
467833,
467864,
},
["[DNT] Cover Events"] = {
368719,
1293821,
1298529,
1302349,
1312660,
},
["[DNT] Loot Yugosa's Horn Signet"] = {
368721,
},
["Defesa Protoforjada"] = {
368722,
},
["[DNT] Congress Begun"] = {
368728,
},
["[DNT] Cancel Congress"] = {
368729,
369494,
},
["[DNT] Congress Continued"] = {
368733,
},
["Ira Fervilhante"] = {
368734,
1270547,
},
["Alinhamento Harmônico"] = {
368738,
},
["Alinhamento Melódico"] = {
368740,
},
["Cascata de Ressonância"] = {
368742,
368751,
368754,
368884,
},
["Disfarce de Guinchacéu Bem-penado"] = {
368743,
},
["Estrutura de Contenção"] = {
368749,
368870,
},
["Cascata de Dissonância"] = {
368750,
},
["Cornered Credit"] = {
368761,
},
["[DNT] Quest Started"] = {
368769,
368770,
422462,
},
["[DNT] Cancel All Summons"] = {
368773,
407545,
},
["OMS [DNT]"] = {
368778,
},
["Regresso para Montalvo"] = {
368788,
},
["W.O."] = {
368798,
462609,
1311694,
},
["[DNT] Block Test Phys/Melee"] = {
368799,
},
["Speakeasy Exclusion Aura"] = {
368803,
},
["Cancelar Evocação: Constructo Runicervo Mágico (táxi)"] = {
368805,
},
["Cancel Tourguide [DNT]"] = {
368806,
},
["Barreira Saqueada"] = {
368810,
},
["[DNT] Clear Auras on Transition"] = {
368817,
},
["Grânulo em Colapso"] = {
368818,
368819,
368820,
},
["Eco Lumicida"] = {
368821,
},
["Mailroom / Market RP Visibility Aura [DNT]"] = {
368825,
},
["[DNT] DC Formed"] = {
368829,
369243,
369244,
},
["Iniciar"] = {
368837,
368839,
421539,
423655,
423812,
424511,
425367,
425797,
425877,
426103,
449599,
449600,
449601,
449602,
449603,
449649,
452135,
452140,
452141,
452159,
1215063,
1215064,
1230122,
1246458,
1248314,
1248315,
1248316,
1279986,
1317905,
1327605,
1327635,
1327636,
1327637,
},
["Asas Pesadas"] = {
368838,
},
["Protocolo de Desobstrução"] = {
368846,
},
["Gelo Escorregadio"] = {
368849,
},
["A Primeira Runa"] = {
368850,
},
["Cosmético de Arma"] = {
368851,
},
["Ping Children"] = {
368852,
},
["Dialogue - Decay Warning"] = {
368862,
},
["[DNT] Shield of Faith"] = {
368864,
},
["[DNT] Cancel Choking Gas"] = {
368869,
},
["Coletar Amostra Pura"] = {
368874,
368875,
},
["[DNT] Periodic Drop"] = {
368888,
},
["Impacto de Banimento"] = {
368890,
},
["Relíquia da Gênese"] = {
368891,
368900,
},
["Dracoleante Sinuoso"] = {
368893,
},
["Transformação de Carcaça"] = {
368895,
},
["Protodraco Renovado"] = {
368896,
},
["[DNT] Periodic Shadowbolt"] = {
368898,
},
["Velocidraco Pairavento"] = {
368899,
},
["Dracarisco do Penhasco"] = {
368901,
},
["[DNT] On Final Boss"] = {
368902,
},
["Investida Abalroante"] = {
368906,
},
["Contrabandear Relíquias"] = {
368909,
},
["Estoque de Relíquias"] = {
368911,
},
["[DNT] Tuskarr Wear Glasses"] = {
368916,
},
["Set Floor Layout P2 [DNT]"] = {
368919,
},
["Altered Form [DNT]"] = {
368922,
},
["Opening Trapdoor Warning [DNT]"] = {
368923,
},
["Boss Despawn Aura [DNT]"] = {
368926,
368928,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath"] = {
368927,
},
["Efeito de Emboscada Gnoll"] = {
368935,
},
["Energização de Valsa Rúnica Infinita"] = {
368938,
},
["Romper o Selo"] = {
368944,
368945,
368946,
368947,
368948,
368949,
392420,
},
["[DNT] Pickup Area Trigger"] = {
368953,
},
["Investida Rompe-terra"] = {
368955,
},
["Cargas Voláteis"] = {
368957,
},
["Detonação de Carga"] = {
368958,
370131,
370380,
},
["Exposição da Carga"] = {
368961,
},
["Assento de Aura de Montaria Genérico 1"] = {
368971,
},
["Montar Monarca"] = {
368974,
},
["Evocar Monarca em Visgo de Montaria"] = {
368975,
},
["Cancelar Força de Vontade"] = {
368978,
},
["Forçar Jogador a Abandonar Veículo"] = {
368979,
},
["Seta de Magma"] = {
368984,
424087,
425054,
464363,
464364,
464365,
},
["Chamas purgatórias"] = {
368990,
368996,
369022,
387867,
},
["Aura de Progresso de Anduin"] = {
368992,
},
["Gatilho de Progresso de Anduin"] = {
368993,
},
["Desobstrução"] = {
368994,
},
["Evocar Ayasanth"] = {
369007,
},
["Evocar Alluss"] = {
369009,
369010,
},
["Peixes Coletados"] = {
369014,
},
["Comparecer ao Banquete"] = {
369015,
},
["Alvo da Barreira - Somente Som"] = {
369020,
1286064,
},
["[DNT] Splash"] = {
369021,
369023,
369024,
375860,
392952,
},
["Engenho de Calor"] = {
369026,
369029,
},
["[DNT] Absorb"] = {
369030,
},
["Refeição Morsana"] = {
369032,
},
["Ativar Guardiões"] = {
369033,
369034,
369035,
},
["Chefe Secundário"] = {
369037,
},
["Proteção Titânica"] = {
369038,
},
["[TBD] Shield Removal"] = {
369040,
},
["[DNT] Ping Alluss"] = {
369047,
369126,
},
["Chama Perseguidora"] = {
369048,
369049,
369052,
369053,
},
["Lançar Pedra"] = {
369055,
394948,
450180,
},
["RP Cena 0032 Conversa"] = {
369057,
},
["Estrondo Calcinante"] = {
369061,
369062,
369200,
},
["Dialogue - Decay Okay Now"] = {
369065,
},
["Atropelado"] = {
369074,
374122,
391353,
431283,
1246151,
1249135,
1254942,
},
["[DNT] Despawn Walk of Faith"] = {
369085,
},
["[DNT] Walk of Faith"] = {
369086,
369469,
},
["[DNT] Collect Pure Sample"] = {
369092,
},
["Desenergizar"] = {
369101,
413467,
421009,
1228290,
1310724,
},
["[DNT] Destroy Yugosa's Bloody Journal Page"] = {
369104,
},
["Difusão de Infusão"] = {
369106,
},
["Set Health (Random 40%-60%)"] = {
369109,
},
["Brasas Instáveis"] = {
369110,
369116,
369198,
404007,
404010,
404404,
405748,
408447,
1215371,
},
["Convocar Cavalga-morcegos"] = {
369111,
369112,
},
["[DNT] Called"] = {
369113,
},
["Cosmético - Alvo"] = {
369127,
},
["Ventos do Destino"] = {
369130,
369139,
369155,
},
["Kill Count Advancement [DNT]"] = {
369131,
},
["Aura Test [DNT]"] = {
369136,
},
["Convo Starter [DNT]"] = {
369137,
373622,
},
["Baluarte Terreno"] = {
369151,
369176,
407097,
407098,
},
["Voz Misteriosa"] = {
369152,
369153,
369154,
},
["[DNT] Final"] = {
369172,
},
["[DNT] Teleport Check"] = {
369173,
375100,
417265,
434234,
437209,
457449,
1231794,
1282068,
},
["[DNT] Flight Over"] = {
369174,
375219,
},
["Criar Mapa do Tesouro"] = {
369177,
375917,
375923,
375927,
},
["Transformar Guardião"] = {
369179,
},
["Recriar"] = {
369181,
369182,
369189,
369190,
369191,
},
["Depurar Estandarte"] = {
369192,
},
["Recomposição da Terra"] = {
369193,
1218080,
},
["Dragonflight (Temp)"] = {
369195,
},
["Erupção de Brasas"] = {
369199,
1275845,
1275846,
1275851,
},
["Teleporte para o Futuro Primevista"] = {
369203,
},
["Feixe de Fissura Planetária"] = {
369207,
369208,
369210,
370132,
},
["Azeroth Starter Aura (DNT)"] = {
369231,
},
["Uivo Desmoralizante"] = {
369232,
369750,
},
["Rain - Light"] = {
369237,
},
["Raiva da Morte"] = {
369241,
},
["Broker City Intro RP Conversation [DNT]"] = {
369252,
},
["Arcobalista de Cerco"] = {
369257,
369261,
369265,
369267,
369269,
407585,
412340,
412341,
412342,
412343,
},
["Relíquia Maculada"] = {
369258,
},
["Carregar Munição de Arcobalista"] = {
369262,
409375,
},
["Renown Level Up"] = {
369270,
},
["Forçar Equipar Lança Gnoll"] = {
369274,
},
["[TEST] Summon Test Vehicle Pt. 1"] = {
369275,
},
["[TEST] Summon Test Vehicle Pt. 2"] = {
369276,
},
["Essência do Despertar"] = {
369277,
369302,
},
["Wicked Star"] = {
369280,
},
["[DNT] Bronze Dragon Return Home START Aura"] = {
369281,
},
["Evocar Interface de Feitiço do Dragão Bronze"] = {
369283,
},
["Evocar Dragão Bronze, Reiniciar"] = {
369284,
},
["Bronze Dragon End Aura - Return Home START Aura"] = {
369290,
},
["Chamar Vulto Alado de Obsidiana"] = {
369293,
},
["Emboscada Gnoll Pt 2"] = {
369295,
},
["Vulto Alado de Obsidiana"] = {
369296,
},
["Anduin Progression Aura"] = {
369317,
369885,
},
["Summon Bronze Dragon, Reset Auras"] = {
369319,
},
["Clonar Ovelha"] = {
369320,
382471,
},
["Chama de Obsidiana"] = {
369332,
},
["Perímetro de Ovelha"] = {
369333,
383172,
},
["Anims: MountFlight Anims = Run"] = {
369334,
},
["Batida Fendente"] = {
369335,
388310,
392364,
392365,
1259111,
1259112,
1259115,
},
["Bolha de Segurança Temporal"] = {
369342,
},
["Congelamento Quase Total"] = {
369343,
},
["Ping Sheep for Finish"] = {
369344,
},
["[DNT] Temporal Destabilizing Beam"] = {
369345,
383521,
},
["Despertar Espírito"] = {
369346,
},
["Evocar e Manter Barril"] = {
369355,
},
["Dispensar Barril"] = {
369356,
},
["[DNT] Ghostly Effect"] = {
369357,
},
["Sopro Ventaneiro"] = {
369359,
369506,
},
["Evocar Bom Garoto"] = {
369360,
373763,
},
["Puxão Temporal Concluído"] = {
369361,
373315,
},
["Puxando da Bolha Temporal"] = {
369362,
},
["Raio Primevo"] = {
369364,
369442,
},
["Aprisionamento em Pedra"] = {
369366,
},
["Anduin Kneel Pose [DNT]"] = {
369367,
},
["Bolha da Hora da Saída"] = {
369369,
},
["Olho da Infinidade"] = {
369375,
397565,
411165,
},
["Manto Duradouro do Exilado"] = {
369379,
369380,
},
["JAG Test Spell"] = {
369384,
},
["Channel: Work With Hammer [DNT]"] = {
369391,
376714,
},
["Ventos de Ohn'ahra"] = {
369392,
369393,
381996,
381998,
},
["Tormenta Corporificada"] = {
369394,
},
["Channel: Lava Ball (With Pool) [DNT]"] = {
369395,
},
["Proteção Terrena"] = {
369400,
375270,
375273,
375276,
451274,
},
["Peso da Responsabilidade"] = {
369402,
},
["Mapa do Tesouro: Chapada Ohn'ahrana"] = {
369403,
378946,
379035,
},
["Canalização Glacial"] = {
369405,
},
["[DNT] LOS Plane"] = {
369413,
},
["Alcândora do Caçador"] = {
369414,
},
["Cristais Desacelerantes"] = {
369436,
},
["Preditor Brilhante, Jade"] = {
369451,
},
["Vínculo de Batalha"] = {
369452,
369453,
369454,
},
["Low Health Warning for Living Flame [DNT]"] = {
369460,
369461,
},
["[DNT] Water Spout"] = {
369462,
1213440,
},
["[DNT] Kill Credit - Tart Purchased"] = {
369467,
},
["[DNT] Conversation Start Spell"] = {
369468,
1293594,
1293666,
1293667,
1293668,
1293669,
},
["Forma da Terra"] = {
369470,
369471,
371471,
392685,
},
["[DNT] Display Aura Spell - Wish Luck"] = {
369472,
},
["Disfarce de Cascalho"] = {
369473,
},
["[DNT] Non Display Aura Spell"] = {
369474,
},
["[DNT] Combo Spell - Kill Credit Sootscale + Talk to Nora"] = {
369475,
},
["Amálgama da Raiva"] = {
369476,
},
["Táxi de Andante, reiniciar"] = {
369479,
},
["Pulante do Charco Cerúleo"] = {
369480,
},
["Andante Taxi, Reset - No Teleport"] = {
369482,
},
["[DNT] Left Walk of Faith"] = {
369485,
},
["Desintegração de Nível de Contrarritual"] = {
369486,
},
["Desintegrar Dragão"] = {
369487,
},
["Evocar Táxi de Andante, Pt. 2"] = {
369489,
},
["Evocar Táxi de Andante, Pt. 1"] = {
369490,
},
["Desmontar e Cancelar Todas as Metamorfoses"] = {
369493,
1246763,
1271314,
},
["Infusão de Sopro de Fogo"] = {
369495,
},
["Escamas de Ébano"] = {
369498,
},
["Curando"] = {
369499,
376678,
387639,
},
["Centelha de Criação"] = {
369505,
370382,
370475,
370487,
370581,
371839,
375050,
375051,
},
["Cosmetic - Chef's Hat visual for Tuskarr"] = {
369507,
},
["Paraquedas de Emergência do Escalador"] = {
369509,
},
["Channel: Wind to Target [DNT]"] = {
369510,
374236,
374239,
374307,
385946,
426126,
},
["Vida da Caravana"] = {
369513,
369522,
},
["Evocar Dragão Negro"] = {
369515,
369669,
385107,
},
["Controle Rúnico"] = {
369517,
369518,
},
["Armadura de Lava"] = {
369523,
},
["Climber's Emergency Parachute [DNT]"] = {
369527,
},
["Transferir"] = {
369539,
397846,
1260312,
1260313,
},
["Energy Form"] = {
369540,
},
["[DNT] Totem Visuals"] = {
369542,
},
["Alterar Magia"] = {
369545,
},
["Sparring Aura: Attack1H/CombatAbility1HBig01 [DNT]"] = {
369547,
},
["Adicionar Chapéu de Mestre-cuca"] = {
369551,
},
["Marcador Garranegra"] = {
369552,
369553,
369559,
},
["Sparring Aura: Attack1H [DNT]"] = {
369555,
369588,
1242739,
},
["Cena de Provocação de Kurog Temível Totem"] = {
369556,
},
["Assassino Garranegra"] = {
369557,
},
["Cancel Beckon Trigger Conversation"] = {
369558,
},
["Conversation Aura: Talk/Question/Flex/Salute [DNT]"] = {
369560,
},
["Testemunhar Ritual na Cratera Tormentalho"] = {
369561,
},
["CombatAbility1HBig01>CombatWound [DNT]"] = {
369562,
},
["Inexorável"] = {
369564,
372600,
372717,
372775,
372778,
},
["Talk>Talk [DNT]"] = {
369566,
370694,
392943,
396217,
434092,
449083,
1236769,
},
["Evocar Veículo Voador de Andante, Pt. 2"] = {
369567,
},
["Evocar Veículo Voador de Andante, Pt. 1"] = {
369568,
},
["Veículo Voador de Andante, Reiniciar"] = {
369569,
},
["Andante Flying Vehicle, Reset - No Teleport"] = {
369570,
},
["Flecha Pesada"] = {
369572,
369573,
369582,
455242,
},
["Arremesso Pronto"] = {
369578,
369836,
},
["Summon Temporal Mote Pt 2"] = {
369579,
},
["Summon Temporal Mote Pt 1"] = {
369580,
},
["Question>Yes [DNT]"] = {
369583,
434098,
457707,
},
["Question>No [DNT]"] = {
369584,
434101,
457710,
},
["Flex>Cheer [DNT]"] = {
369585,
},
["Salute>Salute [DNT]"] = {
369586,
},
["Roar>Applaud [DNT]"] = {
369587,
},
["Attack2H>CombatWound"] = {
369589,
},
["Sparring Aura: Attack2H [DNT]"] = {
369590,
},
["Summon Giant Temporal Mote Pt 2"] = {
369591,
},
["Summon Giant Temporal Mote Pt 1"] = {
369592,
},
["[DNT] Tuskarr Kid Fishing"] = {
369593,
},
["Conversation Aura: Talk/Point/Roar/Salute/Cheer [DNT]"] = {
369596,
},
["Baluarte Defensivo"] = {
369597,
369601,
369602,
369603,
},
["Roar>Roar [DNT]"] = {
369598,
449085,
},
["Point>Talk [DNT]"] = {
369599,
434095,
449086,
},
["Cheer>Cheer [DNT]"] = {
369600,
434102,
},
["[DNT] Murloc Time Mote Ping"] = {
369604,
},
["Força nos Números"] = {
369606,
369608,
369609,
424626,
424627,
424628,
},
["Sismo Abalador"] = {
369610,
},
["Estremecedora"] = {
369611,
},
["Conversation Aura: Talk/Point/Question/Showoff(FIRE) [DNT]"] = {
369612,
},
["Showoff(Fire)>Applaud [DNT]"] = {
369613,
1300545,
},
["Temporal Mote Destroy"] = {
369614,
},
["Totem Estremecedor"] = {
369615,
369618,
369700,
382302,
382303,
382306,
},
["BVID"] = {
369616,
},
["Impacto Temporal Poderoso"] = {
369621,
},
["Giant Temporal Mote Loot"] = {
369624,
},
["Talk>Talk (Nearest Friendly Humanoid) [DNT]"] = {
369627,
},
["Guarda Ferido"] = {
369629,
},
["Channel: Show-Off (Air) [DNT]"] = {
369633,
},
["Channel: Show-Off (Ice) [DNT]"] = {
369635,
},
["Showoff(Air)>Applaud [DNT]"] = {
369636,
},
["Conversation Aura: Talk/Point/Question/Showoff(AIR) [DNT]"] = {
369637,
},
["Showoff(Earth)>Applaud [DNT]"] = {
369638,
},
["Conversation Aura: Talk/Point/Question/Showoff(EARTH) [DNT]"] = {
369639,
385957,
},
["Showoff(Ice)>Applaud [DNT]"] = {
369640,
},
["Conversation Aura: Talk/Point/Question/Showoff(ICE) [DNT]"] = {
369641,
},
["Showoff(Lava)>Applaud [DNT]"] = {
369642,
},
["Conversation Aura: Talk/Point/Question/Showoff(LAVA) [DNT]"] = {
369643,
},
["Showoff(Lightning)>Applaud [DNT]"] = {
369644,
},
["Conversation Aura: Talk/Point/Question/Showoff(STORM) [DNT]"] = {
369645,
},
["Showoff(Water)>Applaud [DNT]"] = {
369646,
},
["Conversation Aura: Talk/Point/Question/Showoff(WATER) [DNT]"] = {
369647,
},
["Uivo Atroz"] = {
369666,
},
["Socorrista Mestre"] = {
369672,
},
["Escudo Ricocheteante"] = {
369677,
},
["Trilha Incandescente"] = {
369685,
369688,
369690,
369710,
385261,
400957,
400958,
456626,
458790,
458793,
},
["Channel: Hold Oar [DNT]"] = {
369689,
},
["[DNT] Jormungar carrying Beaver"] = {
369693,
},
["[DNT] Ping Prey"] = {
369698,
},
["[DNT] Ride Jormungar"] = {
369699,
},
["Medo da Ovelha"] = {
369701,
369702,
370096,
},
["Question>Exclamation [DNT]"] = {
369704,
457712,
},
["Talk>Exclamation [DNT]"] = {
369705,
457713,
},
["Conversation Aura: Talk/Question/Exclamation [DNT]"] = {
369706,
457704,
},
["Poção de Experiência"] = {
369707,
},
["Arcane Image: Furbolg [DNT]"] = {
369711,
},
["Create Temporal Mote Pt 2 - Create"] = {
369715,
},
["Create Temporal Mote Pt 1 - AICast"] = {
369716,
},
["[DNT] Jormungar Eating"] = {
369718,
},
["Avanço Rápido"] = {
369720,
375521,
409039,
409040,
409837,
435474,
},
["Chama Viva de Zara"] = {
369721,
},
["Extração de Cronocristal"] = {
369722,
},
["Dragonetinho Ônix Adornado"] = {
369723,
374514,
},
["Read Floating Reliquary Book [DNT]"] = {
369726,
},
["Login de Dracthyr"] = {
369728,
},
["Login Dracthyr: Invisibilidade"] = {
369729,
},
["Manter Dervixeano"] = {
369731,
},
["Generic Ping 01"] = {
369732,
},
["Manter Limpeza Dervixeana"] = {
369734,
},
["Ativar Objeto - Abrir"] = {
369739,
},
["Ativar Objeto - Fechar"] = {
369741,
},
["Despertar, Dracthyr ao Abandonar Missão"] = {
369744,
},
["Proteção dos Olhos"] = {
369745,
370622,
},
["Reimbuição de Estase"] = {
369752,
369800,
},
["Carregando Cristal"] = {
369753,
369769,
369797,
371552,
},
["Colocar Cristal"] = {
369755,
369798,
371553,
},
["Teleport to Docks (2s Delay) [DNT]"] = {
369757,
385033,
385649,
386085,
386503,
387209,
387419,
407765,
420682,
421181,
447159,
449633,
449635,
465550,
465553,
1249977,
1290056,
},
["Fim da Luta"] = {
369768,
},
["The War Creche - Upper Floor"] = {
369772,
},
["Fragmento de Pedra do Juramento"] = {
369773,
},
["Cântico de Guerra"] = {
369776,
369780,
},
["[DNT] Laura Training Timeline"] = {
369778,
},
["Forja de Obsidiana"] = {
369783,
371235,
},
["Pedra do Juramento Obsidiana"] = {
369785,
370043,
378834,
},
["Ping - Boss Victims"] = {
369793,
369795,
},
["Saque de Suprimentos"] = {
369796,
},
["Atrito de Estase"] = {
369801,
},
["Channel: Arcane (MagReadySpellCast) [DNT]"] = {
369812,
},
["Chamas Vingativas"] = {
369813,
369815,
},
["Rede Longa Versátil"] = {
369814,
369816,
},
["Alerta: Planar"] = {
369820,
},
["Evocar Enxame de Estilhões"] = {
369829,
},
["Reward"] = {
369830,
},
["Dragão Negro Carregando"] = {
369832,
369833,
369837,
},
["Channel: Frost [DNT]"] = {
369834,
},
["Devolver Suprimentos"] = {
369838,
},
["Channel: Frost to Target [DNT]"] = {
369839,
},
["Channel: Frost from Target [DNT]"] = {
369840,
},
["Lost Soul Tracker [DNT]"] = {
369843,
},
["Alimento para as Chamas"] = {
369846,
405874,
411288,
411299,
},
["Sopro de Fogo Concluído"] = {
369847,
},
["Channel: Scroll Ritual (Frost) [DNT]"] = {
369850,
},
["Aguardando um Curador"] = {
369851,
},
["Channel: Blizzard [DNT]"] = {
369858,
},
["Confusão Alvoroçada"] = {
369859,
},
["Ofensiva de Galé!"] = {
369861,
375072,
375074,
375075,
375076,
375092,
375208,
375313,
375322,
375887,
375924,
396216,
},
["Angry Outburst - anim kit [DNT]"] = {
369862,
},
["Blast"] = {
369863,
},
["Mod de Velocidade de Montaria: Montaria Terrestre/Aquática Épica"] = {
369869,
},
["Befouled Barrier Success [DNT]"] = {
369871,
},
["Mod de Velocidade de Montaria: Montaria Terrestre/Aquática Padrão"] = {
369872,
},
["Carregando Rompe-ondas com Presa"] = {
369874,
},
["Shiverweb Queen Death [DNT]"] = {
369886,
},
["[DNT] Tusk Outriggers on Ground"] = {
369888,
},
["Início da Corrida"] = {
369893,
370014,
370326,
370329,
370419,
370426,
372239,
373495,
373571,
373578,
373851,
373857,
374088,
374091,
374143,
374144,
374182,
374183,
374244,
374246,
374412,
374414,
374592,
374593,
374825,
375236,
375261,
375262,
375356,
375358,
375477,
375479,
375810,
376062,
376195,
376366,
376805,
376817,
377025,
377026,
377692,
377745,
378415,
378430,
378753,
378775,
379036,
379397,
381978,
382000,
382632,
382652,
382717,
382755,
383473,
383474,
383596,
383597,
386211,
386331,
387548,
387563,
392228,
395088,
396688,
396710,
396712,
396714,
396934,
396943,
396960,
396977,
396984,
396997,
397050,
397129,
397131,
397141,
397143,
397147,
397151,
397155,
397157,
397175,
397179,
397182,
397187,
397189,
398027,
398034,
398049,
398054,
398100,
398107,
398113,
398116,
398120,
398123,
398141,
398213,
398228,
398264,
398309,
398326,
398408,
398428,
403192,
403205,
403502,
403533,
403679,
403729,
403746,
403784,
403795,
403830,
403884,
403898,
403934,
403992,
404002,
404558,
404640,
404644,
406234,
406257,
406294,
406297,
406398,
406400,
406401,
406420,
406421,
406422,
406438,
406439,
406440,
406506,
406507,
406508,
406696,
406697,
406698,
406766,
406767,
406768,
406799,
406800,
406801,
406923,
406924,
406925,
406943,
406944,
406945,
407214,
407215,
407216,
407529,
407530,
407531,
407593,
407594,
407595,
407619,
407620,
407621,
407717,
407718,
407719,
407756,
407757,
407758,
409713,
409738,
409758,
409759,
409760,
409761,
409762,
409763,
409766,
409768,
409774,
409775,
409778,
409780,
409782,
409783,
409786,
409787,
409791,
409792,
409793,
409794,
409796,
409797,
409799,
409800,
409801,
409802,
409803,
409804,
409807,
409808,
409811,
409812,
409814,
409815,
409817,
409818,
409820,
409821,
409855,
409857,
409859,
409860,
409861,
409862,
409863,
409864,
409865,
409866,
409867,
409868,
410748,
410749,
410750,
410751,
410752,
410753,
410754,
410755,
410756,
410757,
410758,
410759,
410853,
410854,
410855,
410856,
410857,
410858,
410859,
410860,
410861,
410862,
410863,
410864,
411311,
411312,
411314,
411315,
411316,
411317,
411318,
411319,
411320,
411322,
411323,
411325,
411326,
411327,
411329,
411330,
411331,
411332,
411333,
411334,
411335,
411336,
411337,
411338,
411339,
411340,
411341,
411342,
411343,
411345,
411346,
411347,
413655,
413690,
413695,
413778,
413779,
413780,
413851,
413852,
413854,
413940,
413941,
413942,
413966,
413967,
413968,
414016,
414017,
414018,
414349,
414350,
414351,
414368,
414372,
414374,
414616,
414617,
414618,
414740,
414741,
414742,
414751,
414755,
414756,
414773,
414774,
414775,
414829,
414830,
414831,
414891,
414892,
414893,
415587,
417042,
417043,
417044,
417226,
417230,
417231,
417604,
417605,
417606,
417758,
417760,
417761,
417869,
417870,
417871,
417948,
417949,
417950,
418026,
418027,
418028,
418142,
418143,
418144,
418287,
418288,
418289,
418461,
418465,
418466,
419432,
419433,
419434,
419679,
419680,
419681,
420157,
420158,
420159,
420742,
420917,
420965,
420975,
420988,
421060,
421437,
421438,
421439,
421451,
421452,
422015,
422017,
422018,
422020,
422021,
422174,
422175,
422176,
422178,
422179,
422400,
422401,
422402,
422403,
422404,
423378,
423380,
423381,
423382,
423383,
423562,
423568,
423577,
423579,
423580,
425090,
425091,
425092,
425333,
425334,
425335,
425449,
425450,
425452,
425597,
425598,
425601,
425740,
425741,
425742,
426038,
426039,
426040,
426109,
426110,
426111,
426347,
426348,
426349,
426583,
426584,
426585,
427231,
427234,
427235,
431833,
431834,
431835,
431898,
431899,
431900,
439233,
439234,
439235,
439236,
439238,
439239,
439241,
439243,
439244,
439245,
439246,
439247,
439248,
439249,
439250,
439251,
439252,
439254,
439257,
439258,
439260,
439261,
439262,
439263,
439265,
439266,
439267,
439268,
439269,
439270,
439271,
439272,
439273,
439274,
439275,
439276,
439277,
439278,
439281,
439282,
439283,
439284,
439286,
439287,
439288,
439289,
439290,
439291,
439292,
439293,
439294,
439295,
439296,
439298,
439300,
439301,
439302,
439303,
439304,
439305,
439307,
439308,
439309,
439310,
439311,
439313,
439316,
439317,
439318,
439319,
439320,
439321,
466395,
466619,
466624,
466626,
466629,
466631,
466632,
466634,
468954,
471625,
471626,
471627,
471628,
471629,
471630,
471631,
471632,
473850,
473851,
473852,
1227229,
1284967,
1284968,
1284969,
1284970,
1284971,
1284972,
1310769,
1310770,
},
["Visibilidade 1"] = {
369895,
},
["Prendendo"] = {
369899,
369915,
1290665,
},
["Armadilha de Lava"] = {
369900,
369946,
},
["Portal: Luaprata"] = {
369902,
438381,
1224058,
1225676,
1248490,
1259194,
1259200,
},
["[DNT] Placed Tusk Outriggers"] = {
369905,
},
["Reforçando"] = {
369906,
1233782,
},
["Nexus de Energia"] = {
369908,
},
["Garras Protraídas"] = {
369909,
},
["Convergência Natural"] = {
369913,
},
["[DNT] Open Dog Cage"] = {
369918,
},
["Lançar Avivamento, Dracthyr"] = {
369919,
},
["Cosmetic - Warm Hands"] = {
369922,
},
["Queimadura de Bico"] = {
369925,
},
["Grungir Escapes [DNT]"] = {
369926,
},
["Pedregulho Colapsante"] = {
369927,
369928,
400303,
400305,
401005,
405414,
1295202,
1295203,
1298313,
1298315,
},
["[DNT] Cypher Guardian Send Event Despawn Wall"] = {
369929,
369934,
},
["[DNT] Cypher Guardian Ensure Cyphers Exist"] = {
369930,
369933,
},
["Exposed Core"] = {
369931,
},
["[DNT] Have Goop"] = {
369937,
369940,
},
["[DNT] Gleamfish Aura"] = {
369944,
},
["Conjurar Guardião"] = {
369948,
},
["Pisada Superdesenvolvida"] = {
369951,
},
["Visual Cleanup"] = {
369952,
419558,
},
["[DNT] Ghostly Awakening"] = {
369955,
},
["Relic Keeper"] = {
369964,
370017,
},
["Recuperando Coleira"] = {
369967,
370760,
},
["Cosmetic - Reciting a Spell - Arcane"] = {
369969,
},
["[DND] No Costume"] = {
369970,
},
["Rune of Compulsion [DNT]"] = {
369975,
369976,
369979,
370535,
},
["Remédio Ornitológico"] = {
369991,
},
["Raiva Enânica"] = {
369993,
369994,
369995,
375069,
381962,
},
["Fim da Corrida"] = {
369996,
370253,
370254,
370255,
370713,
371205,
371590,
},
["Jogar Carvão"] = {
370002,
},
["Mascote Shikaar"] = {
370006,
},
["Reiniciar Corrida"] = {
370007,
471915,
},
["Estrondo de Lava"] = {
370009,
370010,
370011,
370012,
370013,
458669,
},
["Benevolência de Al'dalil"] = {
370015,
370016,
},
["Lapisagos Morto"] = {
370020,
370022,
},
["[DNT] Ancestor RP Kill Credit"] = {
370029,
},
["Toxina de Revoada Guinchante"] = {
370035,
},
["[DNT] Red Mist"] = {
370038,
},
["Carregar Pilha de Livros"] = {
370041,
1271439,
},
["Introdução de Lapisagos"] = {
370046,
370064,
},
["Stun"] = {
370052,
},
["Esguicho de Magma"] = {
370054,
370055,
370056,
412693,
412694,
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
["[DNT] FF3300 Part - Bolts"] = {
370061,
},
["Aura: Carried by Proto-Whelps [DNT]"] = {
370063,
},
["[DNT] Challenge Blacktalon"] = {
370065,
},
["Lost Soul Grace Period Aura [DNT]"] = {
370068,
},
["\"Lapisagoz\" OnAbandon"] = {
370069,
},
["Lapisagoz Dead Phase"] = {
370070,
},
["Caçada ao Tesouro"] = {
370090,
370304,
370306,
},
["Atleta de Bolabol"] = {
370095,
},
["Combinar Peças"] = {
370098,
},
["Ancorar Reposicionamento"] = {
370103,
370107,
},
["Aprimorar Armamentos"] = {
370104,
421355,
},
["Evocar Kodethi"] = {
370111,
},
["Kodethi"] = {
370112,
},
["[DNT] Barrel on Back"] = {
370117,
},
["[DNT] Summon Ice Spiders!"] = {
370119,
},
["[DND] JZB Aura Cancel Test"] = {
370120,
},
["[DNT] Screechflight Harpy Egg Carry (With Hands)"] = {
370123,
},
["Remove Stick"] = {
370125,
},
["Alexstrasza"] = {
370126,
},
["[DNT] Red Fur Backpack"] = {
370127,
},
["Escudo Pálido"] = {
370136,
},
["Chamar Salamandra"] = {
370139,
388975,
},
["Barragem de Vento"] = {
370140,
391299,
391300,
391301,
},
["Arrancar Penas"] = {
370150,
388594,
},
["Pedra Antiga"] = {
370152,
},
["Evocar Vaporolisco"] = {
370155,
},
["[DND] Refresh Max Energy"] = {
370157,
},
["Anduin Cleanup [DNT]"] = {
370158,
},
["Cancel Blasphemy [DNT]"] = {
370161,
},
["[DNT] Spirit of Water"] = {
370163,
},
["[DNT] Wind Spirit Visual"] = {
370164,
},
["Jogar o \"Ovo\""] = {
370167,
},
["[DNT] Screechflight Saucier - Send Event"] = {
370174,
},
["[DNT] Ruriq carrying Blessing"] = {
370177,
},
["[DNT] Toss the Egg - Aura"] = {
370178,
},
["[DNT] Summon Gorloc Historian"] = {
370184,
},
["Column Collision (DNT)"] = {
370186,
},
["Retreat to Mid"] = {
370193,
},
["[DNT] Death Rage"] = {
370194,
},
["[DNT] Collect Screechflight Pendant"] = {
370195,
},
["[DNT] Throw Screechflight Necklace"] = {
370196,
},
["[DNT] Kill Credit - Screechflight Pendant Active"] = {
370197,
},
["Onda de Vento"] = {
370198,
},
["[DNT] Cancel - Screechflight Disguises"] = {
370199,
},
["[DNT] Re-Cast On Player - Screechflight Cursewive Disguise"] = {
370203,
},
["Colocando Ossos"] = {
370206,
370227,
374798,
},
["Vórtice de Magma"] = {
370208,
370212,
377963,
},
["[DNT] Gorloc Historian - Create Items"] = {
370213,
},
["[DNT] Cancel Client Scene"] = {
370215,
377818,
377855,
377976,
},
["Arremesso de Paraquedas"] = {
370219,
374817,
},
["Combat Detector{DNT}"] = {
370220,
370221,
},
["Cosmetic Race Flag Overhead"] = {
370243,
370394,
},
["Falha na Poção"] = {
370245,
370248,
370250,
370365,
370366,
371207,
371216,
371222,
},
["RP Cena 0001 Conversa"] = {
370258,
471741,
471750,
},
["Estalagmite Perfurante"] = {
370259,
},
["Ping - Comment"] = {
370261,
375278,
},
["Preciso de Cura"] = {
370264,
370265,
},
["Sindragosa Appears Cosmetic"] = {
370267,
},
["Sinalizadores"] = {
370271,
},
["Deslocamento do Fogo"] = {
370274,
},
["Usar Telescópio de Sondagem"] = {
370275,
},
["[DND] Zoom 30"] = {
370277,
},
["[DND] Zoom 20"] = {
370278,
},
["[DND] Cancel Zoom"] = {
370280,
},
["[DND] Zoom 10"] = {
370281,
},
["[DNT] Curious Chest Found!"] = {
370282,
},
["DND Aura Test"] = {
370284,
},
["[DNT] Screechflight Harpy Egg Carry (With Feet)"] = {
370285,
},
["Kill Credit + Conversation Test"] = {
370286,
},
["Rede de Revoada Guinchante"] = {
370302,
},
["Exército em Colapso"] = {
370305,
370328,
370416,
370461,
370502,
386247,
386248,
386266,
},
["Exército da Chama"] = {
370307,
},
["[DNT] Death Prevention"] = {
370313,
},
["[RTC] Flashes"] = {
370314,
370315,
370317,
},
["Training Conversation"] = {
370316,
},
["[DNT]Gazebo Junk Spell Visual Effect"] = {
370319,
},
["Melhor Feitiço de Treinamento de Vexagos"] = {
370321,
},
["Fire Breath Training Phase"] = {
370323,
},
["Auxílio de Lorde Basilton"] = {
370324,
},
["Feitiço Supersecreto de Vexagos"] = {
370325,
},
["Dança Murloc"] = {
370327,
},
["Expedição Escama de Dragão"] = {
370340,
},
["Chegada de Brasathal"] = {
370345,
370350,
},
["Comedor de Almas do Gladiador Eterno"] = {
370346,
},
["[DNT] Screechflight Butcher Swing"] = {
370351,
},
["Teleporte para Jardins Esmeraldinos"] = {
370352,
},
["Rede Infusa em Efêmera"] = {
370353,
},
["Tributo ao Iluminado"] = {
370356,
},
["Desencantamento"] = {
370357,
1242447,
1242448,
1242449,
1242540,
1242541,
1254594,
1254598,
1254599,
1258268,
},
["Rune of Compulsion Lockout{DNT}"] = {
370358,
},
["Sonho Esmeralda"] = {
370368,
371268,
371269,
373032,
375232,
},
["[DNT] Cancel Emerald Dream"] = {
370369,
371271,
375601,
},
["Cosmetic - Guard Torch Aura"] = {
370373,
},
["Poção Reconfortante"] = {
370374,
370376,
370405,
371247,
371248,
371249,
371502,
},
["[DNT] Hold Tuskarr Child"] = {
370379,
},
["Most NPCs Dead - Give Kill Credit"] = {
370381,
},
["Ferramentas"] = {
370384,
},
["Line Spacer"] = {
370392,
},
["Reproduzir Vigia Silente"] = {
370393,
},
["Inscrição na Corrida"] = {
370396,
372229,
386210,
386327,
},
["Controlador da Corrida"] = {
370398,
372243,
386207,
386330,
},
["Proteção da Estrela Perversa"] = {
370400,
},
["[DNT] Start"] = {
370402,
374102,
374165,
375025,
375598,
400220,
407338,
413817,
414081,
414083,
414085,
414088,
416803,
416805,
418105,
422828,
424864,
},
["[DNT] Play"] = {
370403,
383478,
456451,
456452,
456580,
456581,
457882,
463599,
1215212,
1215847,
1215931,
1223328,
1225462,
1233278,
1241923,
1241924,
1266736,
1271954,
1271957,
1271962,
},
["Infusão Fatídica: Centelha de Criação"] = {
370404,
},
["Blasphemy Grace Period Aura [DNT]"] = {
370407,
},
["Channel: Hold Camera [DNT]"] = {
370411,
},
["Channel: Hold Camera (Track Target)  [DNT]"] = {
370413,
400339,
412877,
},
["Definir Velocidade"] = {
370414,
},
["[DNT] Kill Credit: Cast a Spell"] = {
370422,
},
["Cão Afagado"] = {
370428,
},
["Balão de Bate-papo de RP de Jaina"] = {
370429,
},
["Contador de Mascotes de Ellam"] = {
370430,
},
["Collapsing Army Trigger"] = {
370432,
397578,
},
["Companhia"] = {
370433,
},
["Frasco do Olho do Furacão"] = {
370438,
371354,
},
["Diga Algo!"] = {
370442,
},
["Aura of Training"] = {
370447,
},
["Aura of Aura Invisibility"] = {
370449,
},
["[DNT] Kill Credit: Cast a Spell and Conversation"] = {
370450,
},
["Frasco de Ar Inerte"] = {
370453,
371204,
},
["Frasco de Preservação Gélida"] = {
370456,
370653,
370661,
370662,
371036,
},
["Frasco Enregelado de Raiva Corruptora"] = {
370457,
374000,
},
["Frasco do Isolamento Carregado"] = {
370460,
371385,
371386,
371387,
384713,
},
["Frasco de Fúria Glacial"] = {
370462,
373257,
374241,
},
["Frasco de Potencialização Estática"] = {
370463,
370652,
},
["Frasco da Versatilidade Tépida"] = {
370465,
371172,
},
["Terra Estremecente"] = {
370467,
},
["Teleport: Tazavesh"] = {
370469,
},
["Pilar"] = {
370470,
371053,
371154,
},
["Escavar Tesouro"] = {
370471,
},
["Frasco de Aptidão Aerado"] = {
370472,
371458,
393700,
393712,
393713,
395803,
},
["Frasco de Finesse Fumegante"] = {
370473,
371457,
393717,
393719,
393721,
395805,
},
["Arrombamento Mágico"] = {
370474,
},
["Frasco Carregado da Diligência"] = {
370476,
371186,
},
["Teleporte de Valdrakken para Ventobravo"] = {
370477,
},
["Poção da Fatalidade Gélida"] = {
370478,
371644,
371646,
371651,
371653,
},
["Frasco da Percepção Cristalino"] = {
370483,
371454,
393714,
393715,
393716,
395804,
},
["[DNT] Bluefeather Egg Vehicle, Reset"] = {
370484,
},
["[DNT] Enormous Bluefeather \"Egg\", Spawn Vehicle"] = {
370485,
},
["[DNT] Enormous Bluefeather \"Egg\", Vehicle UI"] = {
370489,
},
["[DNT]Kill Credit Spell - Lord Basilton - Apply Aura"] = {
370491,
},
["Teleporte de Valdrakken para Orgrimmar"] = {
370493,
},
["Portal para Valdrakken"] = {
370499,
393589,
393590,
429321,
},
["Ellam Ping"] = {
370500,
},
["[DNT] Killed by Frost"] = {
370503,
384070,
},
["Frasco do Caos Elemental"] = {
370504,
371339,
},
["Elmo Bolhoso"] = {
370506,
},
["Sabellian"] = {
370509,
},
["Poção de Cura Revigorante"] = {
370511,
370539,
},
["Quebramundos"] = {
370512,
},
["Podridão Engarrafada"] = {
370521,
371991,
371993,
372046,
},
["Poção de Concentração Congelada"] = {
370524,
371033,
},
["Poção da Clareza Gelada"] = {
370525,
371052,
371149,
371151,
371152,
},
["Poção da Vitalidade Definhante"] = {
370528,
371039,
371850,
},
["Agente de Canalização Neural Residual"] = {
370533,
371622,
371638,
},
["Suspensão de Esporos Delicada"] = {
370536,
371055,
},
["Arrombamento Arcano"] = {
370542,
370680,
370681,
},
["Poção Elemental do Poder Extremo"] = {
370543,
371028,
},
["Poção de Mana Aerada"] = {
370547,
370607,
},
["[DNT]Remove Lord Basilton's Aura"] = {
370549,
},
["Poção Elemental de Poder"] = {
370551,
371024,
},
["Jogo Virado"] = {
370553,
408783,
408784,
408787,
408795,
},
["Poção do Zéfiro Silenciado"] = {
370556,
371125,
371133,
371134,
},
["Poção de Lufadas"] = {
370558,
371164,
371166,
371167,
},
["Poção da Revelação Chocante"] = {
370561,
},
["Entrega de Missão"] = {
370565,
},
["[DNT] Side 10 - Pt 4 - Ping Wave Controller"] = {
370566,
},
["Terra Amplificada"] = {
370567,
},
["Auricular da Concentração Tranquila"] = {
370568,
},
["Guarida de Terra Viva"] = {
370574,
},
["Presença Elemental"] = {
370584,
},
["Favorecimento de Eluna"] = {
370586,
370588,
370602,
},
["Spawn Thorny Trapper"] = {
370587,
},
["Gerar Coureador Espinhoso"] = {
370593,
370782,
371326,
},
["Ataque Assolador"] = {
370594,
371562,
},
["Ordem de Execução"] = {
370597,
},
["[DNT] Guardians On Dummy Aura"] = {
370599,
},
["[DNT] Cancel Aura - Guardians On Dummy Aura"] = {
370600,
},
["Soltar Ovo na Panela"] = {
370601,
},
["Channel: Carry Crate on Shoulder (Explorer 01/02) [DNT]"] = {
370606,
},
["Channel: Carry Barrel (Explorer 01) [DNT]"] = {
370611,
},
["Read Magical Tome(01) [DNT]"] = {
370614,
},
["Cutilada Derretida"] = {
370615,
},
["Jogar Torta"] = {
370616,
370937,
},
["Arcane Image Illusion Effect [DNT]"] = {
370617,
},
["Cancel Remorseless Winter [DNT]"] = {
370619,
},
["Falcostruz Esmeralda Esquivo"] = {
370620,
},
["Coesão Elemental"] = {
370623,
370624,
370625,
370629,
370632,
370643,
},
["Gases Pungentes"] = {
370633,
370636,
},
["Guarida Elemental"] = {
370634,
},
["Marca Fulgurante"] = {
370640,
370642,
370658,
370659,
373053,
422589,
},
["Espelho em Fúria"] = {
370644,
},
["Gases Nóxios"] = {
370645,
410816,
},
["Fluxo de Lava"] = {
370648,
370649,
412046,
412047,
416232,
423406,
423410,
423411,
426992,
426993,
426997,
426998,
},
["[DNT] Test Spell - Positioner Documentation"] = {
370651,
},
["Magical Excavation(01) [DNT]"] = {
370655,
},
["Emersão da Terra"] = {
370664,
377493,
},
["Caldeirão de Poção do Poder"] = {
370668,
371513,
371515,
371518,
371519,
371520,
371521,
},
["10.0 Alchemy Recipe Template (DNT)"] = {
370669,
},
["Aura de Limpeza"] = {
370670,
},
["Caldeirão de Poção do Poder Extremo"] = {
370672,
371588,
371608,
371613,
},
["Caldeirão dos Pookas"] = {
370673,
371711,
371712,
371713,
},
["[DNT] Screechflight Sauciere Disguise"] = {
370674,
},
["Pedra do Alquimista Reforçante"] = {
370676,
372134,
375844,
},
["Pedra do Alquimista Álacre"] = {
370677,
375626,
396047,
},
["Indumentária: Dedicação do Cavaleiro Sangrento"] = {
370686,
},
["Detector de Metal da Expedição"] = {
370687,
},
["Forçar Início"] = {
370688,
},
["Administrador"] = {
370689,
},
["Preparar a Comida da Matriarca"] = {
370691,
},
["Conversation Aura: Talk/Point/Question/Yes/No/Cry/Cheer [DNT]"] = {
370693,
},
["Laçando uma Lontra"] = {
370698,
},
["Question>Cry [DNT]"] = {
370699,
},
["Magical Showoff(01) [DNT]"] = {
370702,
},
["Transmutar: Fogo Desperto"] = {
370707,
},
["Transmutar: Gelo Desperto"] = {
370708,
},
["Transmutar: Terra Desperta"] = {
370710,
},
["Transmutar: Ar Desperto"] = {
370711,
},
["Transmutar: Decomposição dos Elementos"] = {
370714,
},
["Transmutar: Ordem dos Elementos"] = {
370715,
},
["Cosmetic - SpecialUnarmed"] = {
370716,
},
["Convergente Primevo"] = {
370717,
},
["Omnium Draconis"] = {
370722,
},
["Incenso da Sagacidade"] = {
370723,
371233,
371234,
371241,
371250,
371282,
371283,
},
["Incenso Sonífero"] = {
370724,
371239,
371299,
371301,
},
["Incenso Exultante"] = {
370725,
371463,
371467,
371493,
371494,
371497,
371499,
371500,
},
["Incenso Férvido"] = {
370728,
371496,
},
["Dracônio Fluídico Estável"] = {
370729,
},
["Sal da Ninhada"] = {
370730,
},
["Óleo de Chamas Buliçosas"] = {
370731,
},
["Aprimoramento de Poção de Agitação"] = {
370732,
},
["Ornamentação do Frasco Reativo"] = {
370733,
},
["Percepção Ilustre"] = {
370735,
375166,
376699,
376700,
382381,
391202,
391781,
391782,
},
["Otter Ping Self"] = {
370736,
370737,
370769,
},
["Inibidor de Absorção de Poções"] = {
370738,
371700,
},
["Experimento Básico com Poção"] = {
370743,
},
["Experimento Avançado com Poção"] = {
370745,
},
["Experimento Básico com Frasco"] = {
370746,
},
["Experimento Avançado com Frasco"] = {
370747,
},
["Misturas de Recuperação"] = {
370748,
},
["Dissecando..."] = {
370752,
372484,
},
["Whelp Cosmetic"] = {
370756,
},
["Channel: Green [DNT]"] = {
370758,
},
["[DNT] Release the Hounds Kill Credit"] = {
370762,
},
["Ruptura Cristalina"] = {
370766,
},
["Planacosta Morsano"] = {
370770,
},
["Potencialização Móvel"] = {
370773,
},
["Channel: Wind [DNT]"] = {
370774,
},
["Wind Missile to Target [DNT]"] = {
370775,
},
["[DNT] Kill Credit - Side 10 - Spawn Matriarch"] = {
370776,
},
["[DNT] Kill Credit - Side 10 - Sauce Egg"] = {
370777,
},
["Pegando cuidadosamente"] = {
370778,
},
["Channel: Wind Missile to Target [DNT]"] = {
370779,
},
["Tratador da Fênix"] = {
370784,
},
["[DNT] Mirror Image Cast Visual"] = {
370786,
},
["Fogofrio Instável"] = {
370788,
},
["Foco Cintilante"] = {
370792,
},
["[DNT] Apply Override Shimmering Focus"] = {
370793,
},
["Fagulhafria Duradoura"] = {
370794,
},
["[DNT] Toss the Egg - To Player"] = {
370795,
},
["[DNT] Chef Self Knockback"] = {
370797,
},
["Injured Cub - AIcast [DNT]"] = {
370799,
},
["Baú de Saque"] = {
370800,
370804,
370882,
370883,
},
["Fortalecer Agarre"] = {
370801,
},
["[DNT] Hold Logs"] = {
370802,
},
["Tocar Dádiva da Rainha"] = {
370805,
},
["Revelação Chocante"] = {
370816,
370817,
431444,
},
["Indumentária: Vestuário da Patrulheira Sombria"] = {
370822,
},
["Talk>Laugh [DNT]"] = {
370824,
371814,
},
["Laugh>Laugh [DNT]"] = {
370825,
},
["Death Plane Safety Aura (DNT)"] = {
370826,
},
["Roar>Cower [DNT]"] = {
370827,
},
["Conversation Aura: Talk/Laugh/Roar/Cower [DNT]"] = {
370828,
},
["Labareda Devoradora"] = {
370837,
},
["Evocar Lontra"] = {
370838,
},
["Ondulação Poderosa"] = {
370839,
},
["Cosmético - Carregar Caixa"] = {
370841,
},
["Dominância do Tecencantos"] = {
370845,
},
["Dissecting Conversation [DNT]"] = {
370846,
},
["Cosmetic Death Animation (DNT) (OJF)"] = {
370847,
},
["Carregamento da Shari"] = {
370848,
},
["Cosmético - Atordoar (2 s) Sem redemoinho acima da cabeça"] = {
370849,
},
["Column Collision Ejector (DNT)"] = {
370850,
},
["Mats Test Open Object"] = {
370855,
},
["Mats Test Close Object"] = {
370856,
},
["Heartbeat Test For All Enemies Killed"] = {
370857,
},
["Cancelar Evocação de Lontra"] = {
370860,
},
["Saturação Arcana"] = {
370861,
370862,
},
["[DNT] Gorloc Stolen Supplies - 1 box"] = {
370865,
},
["Spawn Chains [DNT]"] = {
370866,
},
["Iridescência"] = {
370867,
},
["Transformar Cena RP 0001"] = {
370875,
},
["Geada Desperta"] = {
370880,
},
["Consumir Chaves"] = {
370884,
},
["Channel: Read Dragon Book (SitGround) [DNT]"] = {
370885,
},
["Florescer Generoso"] = {
370886,
},
["Clarão das Brasas"] = {
370887,
},
["Guardião Gêmeo"] = {
370888,
370889,
},
["Restoration [DNT]"] = {
370890,
370896,
370914,
},
["[DNT] Gorloc Stolen Supplies - 3 Boxes"] = {
370894,
374235,
},
["Pulmões Marcados"] = {
370895,
},
["[DNT] Gorloc Stolen Supplies - Pick One"] = {
370899,
},
["[DNT] Empty Cast"] = {
370900,
},
["Pairar!"] = {
370906,
},
["Cosmetic - Fish"] = {
370907,
370974,
},
["Toxina Tripla"] = {
370908,
370920,
},
["Fuga de Elemental com Contenção Tosca"] = {
370918,
},
["[DNT] Abandon Quest - Destroy Item, Cancel Auras"] = {
370932,
},
["[DNT] Unused Tyrannikus Fight Animation"] = {
370945,
},
["Plant transform [DNT]"] = {
370959,
},
["Comunhão Esmeralda"] = {
370960,
370984,
},
["[PH] Teleport to Seat of the Aspects"] = {
370972,
},
["Portal para Torrão Lazúli"] = {
370975,
},
["Disfarce de Gnoll"] = {
370981,
371170,
371320,
},
["[DNT] Gorloc Shells - On Back"] = {
370983,
},
["Velocidade de Corrida de Dragão"] = {
370985,
370986,
370987,
370988,
370989,
370990,
371188,
371189,
371190,
371191,
371192,
371193,
},
["Dragonspawn Cast While Moving, Bronze [DNT]"] = {
370995,
},
["RONQ - Test - ScreenEffect"] = {
370996,
},
["Hit By Banana [DNT]"] = {
370997,
},
["Rifle de Maddy"] = {
371000,
},
["Catástrofe Recente"] = {
371001,
433066,
},
["Iniciar Pesca"] = {
371004,
},
["Estilhaços Farpados"] = {
371005,
371007,
371021,
},
["Test Nova"] = {
371012,
},
["[DNT] Summon Gnoll Scent Cloud"] = {
371014,
},
["Presença Imponente"] = {
371016,
},
["Tonteado"] = {
371022,
375377,
431942,
1216962,
1306426,
},
["Trono de Obsidiana"] = {
371026,
},
["Infusão de Flor de Esmeralda"] = {
371027,
},
["Kill Credit + Convo Start [DNT]"] = {
371030,
},
["Terror dos Céus"] = {
371032,
372245,
},
["[DNT]Sand Pile Spell Effect"] = {
371035,
},
["Puxar Cipó"] = {
371037,
},
["Agressão Afiada"] = {
371038,
},
["Puxar Cipó Concluído"] = {
371040,
},
["Sound"] = {
371041,
378212,
},
["Antídoto de Toxina"] = {
371045,
375865,
400751,
407187,
},
["Elixir Mágico do Peão com Vertigem de Movimento"] = {
371050,
371051,
},
["Aranha de Gelo"] = {
371066,
},
["[DNT] Harleen Taxi, Reset"] = {
371067,
},
["[DNT] Summon Harleen's Taxi Pt. 1"] = {
371069,
371155,
},
["Podridão de Dentro"] = {
371070,
},
["[DNT] Summon Harleen's Taxi Pt. 2"] = {
371071,
},
["Concluir Missões da Fase 2 de Ferrugipinho"] = {
371073,
},
["Coletar Sinete de Chifre"] = {
371074,
371089,
375867,
375869,
},
["Cave Exit Conversation"] = {
371080,
},
["Planador Automático de Troçapiu"] = {
371083,
},
["Spawn Muck Elemental [DNT]"] = {
371086,
},
["Esporos Restaurativos"] = {
371087,
},
["Create Gnawbone Armaments [DNT]"] = {
371088,
},
["Cidadela de Obsidiana"] = {
371094,
372607,
},
["[DNT] Harleen Taxi, Eject"] = {
371099,
},
["Disfarce de Guinchacéu Bem-penado v2"] = {
371103,
},
["Ovo no Ensopado"] = {
371111,
371284,
371285,
},
["[DNT] Pesca's Protection - Summon"] = {
371117,
},
["[DNT] Forcecast Summon 1"] = {
371118,
},
["Escudo Disponível"] = {
371126,
},
["Ativar Escudo"] = {
371127,
},
["Rastreamento de Bandeira"] = {
371135,
371136,
371137,
371138,
401095,
404835,
404836,
455912,
456273,
456673,
456675,
456676,
457198,
457199,
457200,
457201,
457202,
457203,
457204,
457205,
457206,
457207,
457208,
457209,
457210,
457211,
457212,
457213,
457215,
457216,
457217,
457218,
457219,
457220,
457221,
457222,
457223,
457224,
457225,
457226,
457227,
457228,
457229,
457230,
457231,
457232,
457233,
457234,
457235,
457237,
457238,
457239,
457240,
457241,
457242,
457243,
457244,
457245,
457246,
457247,
457248,
457249,
457250,
457251,
457252,
457253,
457254,
457255,
458218,
458222,
458223,
458224,
458225,
473920,
473930,
473931,
473932,
1216727,
1216728,
1216730,
1216732,
1235183,
1248085,
1270975,
1270979,
1271110,
1271113,
1271115,
1271118,
1271120,
1271122,
1271123,
1271133,
1271140,
1271143,
1271148,
1271157,
1271165,
1271166,
1271167,
1271170,
1271174,
1271175,
1271176,
1271178,
1271179,
1271181,
1271182,
1271183,
1271185,
1271186,
1271187,
1271188,
1297189,
1297212,
1297218,
1297219,
1297221,
1297222,
1298345,
1300059,
1313826,
1313831,
1313868,
1313873,
1313876,
1313878,
1313879,
1313880,
1313881,
1313882,
1313883,
1313884,
1313885,
1313886,
1313887,
1313888,
1313889,
1313890,
1313891,
1313893,
1313894,
1313895,
1313898,
1313899,
1313900,
1313901,
1313902,
1313903,
1313904,
1313905,
1313911,
1313913,
1313914,
1313915,
1313916,
1313917,
1313919,
1313920,
1313921,
1313922,
1313954,
1313955,
1313956,
1320592,
},
["Teleport (Cosmetic)"] = {
371139,
},
["Desaparecimento do Kirin Tor"] = {
371142,
},
["Whirling Updraft [DNT]"] = {
371143,
442491,
},
["Lança Morsana"] = {
371144,
},
["Iniciar Missões do Estágio 2 de Ferrugipinho"] = {
371145,
},
["Vine Aura"] = {
371153,
},
["[DNT] Summon Harleen's Taxi Down Pt. 2 - Summon Taxi"] = {
371156,
},
["Tiquetoquear"] = {
371157,
},
["[DNT] Kill Credit 100yd"] = {
371162,
},
["Training - Kill Credit Spell"] = {
371165,
},
["Channel: Sleep Zzz (With Aggro Change) - Head (Scale 4,  Down 1)"] = {
371171,
},
["[DNT] Tseg's Tenacity - Summon"] = {
371174,
},
["[DNT] Ping Summon Dog"] = {
371175,
},
["Magmamute Subterrâneo"] = {
371176,
},
["[DNT] - Zephyr's Zeal - Summon"] = {
371177,
},
["Zelo do Zéfiro"] = {
371178,
},
["Amizade de Fogl"] = {
371179,
},
["[DNT] Fogl's Friendship - Summon"] = {
371180,
},
["[DNT] Elaichi's Exaltation - Summon"] = {
371181,
},
["Exaltação de Elaichi"] = {
371182,
},
["Chama do Comandante"] = {
371185,
},
["Whirling Updraft Visual [DNT]"] = {
371195,
},
["Test Set - Dracthyr Quest B"] = {
371196,
},
["Desaparecimento do Pilar Telúrico"] = {
371198,
},
["Brisa Irrompente"] = {
371213,
373700,
},
["[DNT] Harpy Chef Hat - Visual"] = {
371217,
},
["Derreter Dracônio"] = {
371224,
},
["Derreter Serevita"] = {
371225,
},
["Emissor de Reconfiguração"] = {
371226,
371254,
371273,
371275,
371697,
371840,
372629,
373233,
},
["[DNT] Transfer"] = {
371227,
371229,
},
["Oito Pernas de Fúria"] = {
371230,
372497,
372501,
},
["Presença do Predador"] = {
371238,
381901,
412583,
},
["Medo Predatório"] = {
371240,
381900,
412582,
},
["Prancheta"] = {
371242,
453737,
467400,
},
["Tyler's Placeholder Aura (DNT)"] = {
371246,
},
["Preservação Gélida"] = {
371251,
},
["[DNT] Harpy - Side 10 - Abandon Spell"] = {
371252,
},
["Preservação Estilhaçada"] = {
371253,
},
["[DNT] Glider Down - Aura"] = {
371256,
},
["Fôlego Renovante"] = {
371257,
381923,
},
["Catalisador de Sonhos"] = {
371258,
},
["Raiva Corruptora"] = {
371259,
374002,
},
["Iced Phial of Corrupting Rage (OLD DNT)"] = {
371260,
},
["Matar Chefe Autômato"] = {
371261,
},
["Start Training Conversation"] = {
371263,
},
["Cancel Aura, self [DNT]"] = {
371265,
},
["Crystal King (DND)"] = {
371266,
372574,
372589,
},
["Cast Training Aura"] = {
371267,
},
["Raide Fatídico"] = {
371278,
377593,
},
["Garrafa de Água Salobra"] = {
371279,
371323,
},
["Mercadorias Trança do Mar"] = {
371281,
},
["Azure Archives Force Reaction (DNT)"] = {
371288,
380484,
},
["Saqueando..."] = {
371292,
},
["Substituir Nome do Constructo Consertado"] = {
371293,
},
["Substituição do Nome do Constructo Pacificado"] = {
371294,
},
["Evocar Tolujin"] = {
371295,
371296,
},
["Tanque de Autoexcretocoleta de Troçapiu"] = {
371300,
},
["Conjunto de Agulhas de Dracônio"] = {
371302,
},
["Linha de Ligação"] = {
371303,
},
["Faca de Esfolamento de Dracônio"] = {
371304,
},
["Training - Conversation Spell"] = {
371307,
},
["[DNT] Scarab Missile"] = {
371308,
},
["Picareta de Dracônio"] = {
371309,
},
["Verificação de Corrida do Criador"] = {
371310,
},
["[DNT] Scarab Missile 3"] = {
371311,
},
["Hook Despawn (DNT)"] = {
371316,
},
["Erupção de Reconfiguração"] = {
371317,
},
["Surging Breeze (Tracking Aura)"] = {
371324,
},
["Aura de Recarga de Fala da Arena do Enigma"] = {
371330,
},
["Faca do Coureiro de Dracônio"] = {
371338,
},
["Training - Aura Spell"] = {
371342,
},
["Foice de Dracônio"] = {
371343,
},
["Martelo de Ferreiro de Dracônio"] = {
371344,
},
["Training - Not Displayed Aura Spell"] = {
371345,
},
["Training - Kill Credit Conversation Spell"] = {
371346,
},
["Caos Elemental: Fogo"] = {
371348,
},
["Espetos de Armadura"] = {
371349,
372528,
378994,
396581,
},
["Caos Elemental: Ar"] = {
371350,
},
["Caos Elemental: Terra"] = {
371351,
},
["Caos Elemental: Gelo"] = {
371353,
},
["Ferramentas de Couraria de Dracônio"] = {
371360,
},
["Ilusão Arcana: Gnoll"] = {
371363,
392964,
},
["Caixa de Ferramentas do Ferreiro de Dracônio"] = {
371364,
},
["Foice de Khaz'gorita"] = {
371365,
},
["Picareta de Khaz'gorita"] = {
371366,
},
["Faca de Esfolamento de Khaz'gorita"] = {
371367,
},
["Conjunto de Agulhas de Khaz'gorita"] = {
371368,
},
["Faca do Coureiro de Khaz'gorita"] = {
371369,
},
["Caixa de Ferramentas do Coureiro de Khaz'gorita"] = {
371371,
},
["Martelo Tocado pelo Dragão Negro"] = {
371372,
},
["Caixa de Ferramentas do Ferreiro de Khaz'gorita"] = {
371374,
},
["Infusão Fatídica: Emissor de Reconfiguração"] = {
371381,
},
["Elementais Aplacados"] = {
371382,
},
["[DNT] Gorloc Shells - Blowing Conch"] = {
371389,
},
["Chave-mestra de Serevita"] = {
371394,
371811,
},
["Martelo de Consertos de Serevita"] = {
371395,
371768,
},
["Can Hook (DNT)"] = {
371397,
},
["[DNT]Lord Basilton Summon"] = {
371400,
},
["Bigorney, a Bigorna"] = {
371402,
},
["Bibi, a Bigorna"] = {
371403,
378738,
},
["[DNT]Lord Basilton Guardian"] = {
371404,
},
["[DNT] Cancel Screechflight Disguise"] = {
371408,
396082,
396083,
},
["[DNT]Remove Basilton Summon Aura"] = {
371409,
},
["[DNT] Taxi Engine Flame VFX"] = {
371411,
},
["Martelo de Ferreiro de Khaz'gorita"] = {
371412,
},
["[DNT] Matriarch Summoned - Aura"] = {
371414,
},
["Ataque de Tosse"] = {
371415,
},
["Evitar Salto"] = {
371418,
},
["Chama do Concedente da Vida"] = {
371426,
371441,
371445,
},
["Chapéu de Abóbora"] = {
371429,
},
["End Climb [DNT]"] = {
371431,
},
["Bênção do Baluarte"] = {
371432,
371437,
},
["Is On Upper Level [DNT]"] = {
371434,
},
["Na Bolha!"] = {
371436,
374347,
},
["Sem Fôlego!"] = {
371440,
371460,
},
["Iguaria Libelular"] = {
371442,
},
["Ping Hornswog"] = {
371443,
},
["Barreira de Protoforma"] = {
371447,
371524,
371597,
371696,
371701,
371796,
371847,
373156,
373206,
},
["COSMETIC - Generic - Golden Torch Fire - (DNT)"] = {
371455,
},
["[DNT] Dismount Aura"] = {
371456,
1300396,
},
["Regeneração Aquosa"] = {
371462,
},
["Tuskarr Whaler (DND)"] = {
371464,
},
["[DNT] Abandon Quest - Side 10 - Destroy Item, Cancel Auras"] = {
371468,
},
["Disfarce de Harpia Bem-penado da Professora Troçapiu"] = {
371470,
},
["[DND] Attempt Survey"] = {
371478,
},
["Evocar Cristal da Água"] = {
371486,
},
["Frio Entorpecente"] = {
371489,
389434,
396088,
397494,
397495,
397496,
436576,
},
["Sorrateiro"] = {
371492,
405756,
1238098,
},
["[DNT] House of Plagues"] = {
371503,
},
["Sobrepujamento!"] = {
371505,
},
["Evocar Vinha de Baú Trancado"] = {
371506,
},
["Tracker"] = {
371508,
373807,
},
["Rastreadora"] = {
371510,
},
["Teste de Revelação de Nodos de Táxi"] = {
371511,
371512,
},
["Remove Vine Aura Stack"] = {
371516,
},
["Atira uma Bola"] = {
371517,
},
["Lâmina Causticada do Defensor"] = {
371522,
371523,
371530,
371531,
371532,
371533,
},
["Deciframento de Cifras Ancestrais"] = {
371525,
371574,
},
["Desgrenhado"] = {
371534,
},
["Preparar Caldeirão de Poção do Poder Extremo"] = {
371535,
371606,
371611,
406963,
406964,
406965,
},
["[DNT] Safety Trigger"] = {
371536,
},
["[DNT] Safety Aura"] = {
371538,
},
["Arremesso de Podridão"] = {
371539,
},
["Bebida Suspeitosamente Nebulosa"] = {
371541,
371546,
371547,
},
["Salto do Peixe"] = {
371542,
371544,
},
["Uma Fofura Só!"] = {
371543,
},
["Carrying Lionfish [DNT]"] = {
371545,
},
["Carregar Bandeja de Bebidas"] = {
371549,
386130,
1269901,
},
["Seta de Poeira"] = {
371551,
},
["Janela de Construção: Caldeirão de Poção do Poder Extremo"] = {
371554,
371607,
371612,
},
["Estrela Pega!"] = {
371557,
372165,
},
["Resgate de Asas de Cura"] = {
371568,
},
["Forças Primevas"] = {
371572,
371573,
371580,
},
["[DNT] Spell"] = {
371575,
411850,
411851,
411852,
411853,
411854,
411855,
411856,
412540,
412566,
412602,
414536,
1301235,
},
["Força Primeva"] = {
371577,
},
["Espetobola"] = {
371586,
},
["Aura de Espetobola"] = {
371589,
},
["Contatar Espírito"] = {
371592,
},
["[DNT] Summon Brena's Totem"] = {
371593,
371990,
},
["Faísca"] = {
371594,
},
["Tempestades no Ambiente"] = {
371596,
},
["Freedom Charge [DNT]"] = {
371598,
},
["Destrancar Baú de Cipó"] = {
371600,
},
["Gatilho de Reação da Arena do Enigma"] = {
371601,
},
["Gatilho de Reação da Arena do Enigma - Vida Baixa"] = {
371602,
},
["Martelo e Prego"] = {
371603,
},
["Despawn Vine Locked Chest Bunny"] = {
371619,
},
["High Society Duck [DNT]"] = {
371620,
},
["Evocar Violência Violeta"] = {
371621,
},
["luke test (DNT)"] = {
371623,
},
["Marca Condutora"] = {
371624,
371631,
371634,
375331,
375332,
376807,
391595,
391600,
391686,
392759,
395281,
395295,
397487,
},
["Channel: Decay to Target [DNT]"] = {
371632,
},
["Evocar Patorrã Misteriosa"] = {
371636,
},
["M.A.S.S.A."] = {
371637,
},
["Forçar Lançamento de Evocação"] = {
371639,
},
["Ferramenta Aprimorada Primeva"] = {
371641,
371680,
371681,
},
["[DNT] Ping Tuskarr"] = {
371642,
383985,
395354,
},
["Duckling Ping [DNT]"] = {
371643,
},
["Arma Afiada de Dracotista"] = {
371647,
371649,
},
["10.0 Azure Span - Ruins of Karnthar - Quest - Dummy Aura (YGR)"] = {
371648,
},
["Pedra de Amolar Primeva"] = {
371650,
},
["Evocar Minimonstro Cristalino"] = {
371655,
},
["[DNT] Dragonwhelp Wear Glasses"] = {
371657,
},
["[DNT] Briefing"] = {
371660,
},
["[DNT] Forcecast Summon 2"] = {
371662,
},
["[DNT] Forcecast Summon 3"] = {
371663,
},
["[DNT] Forcecast Summon 5"] = {
371664,
},
["Sit on Belloc's Head [DNT]"] = {
371665,
},
["Salto Arcano"] = {
371666,
374403,
378025,
383960,
460312,
460314,
460322,
460323,
460325,
460327,
1286675,
},
["[DNT] Forcecast Summon 4"] = {
371667,
},
["Private Conversation [DNT]"] = {
371668,
372330,
398281,
405778,
405780,
406931,
1253619,
1254263,
1256698,
1256917,
},
["[DNT] Summon Tuskarr 1"] = {
371673,
},
["Contrapeso Primevo"] = {
371674,
},
["Evocar Senhor Muskoxeles"] = {
371675,
},
["Arma Balanceada Primeva"] = {
371676,
371677,
371678,
},
["Lamipetra Primeva"] = {
371682,
},
["Wear Belloc's Hat [DNT]"] = {
371683,
},
["Dando Banana"] = {
371685,
371686,
371687,
},
["Cetro do Meridiano"] = {
371689,
371690,
371691,
},
["Procurando na Bolsa"] = {
371692,
371831,
456671,
},
["Bag Throw (DNT)"] = {
371693,
},
["Despawn Walls [DNT]"] = {
371694,
},
["Tail Lockout [DNT]"] = {
371695,
},
["Imbuing (DNT)"] = {
371698,
371699,
},
["Infusão Fatídica: Barreira de Protoforma"] = {
371703,
},
["Infusão Pairante"] = {
371704,
371705,
},
["Cave In Clear [DNT]"] = {
371707,
},
["Consagrado"] = {
371708,
371780,
},
["[DNT] Convo 1"] = {
371719,
},
["Explosão da Barreira de Protoforma"] = {
371720,
},
["Hold Bucket"] = {
371721,
},
["Caixote de Suprimentos"] = {
371722,
},
["Preparar Caldeirão dos Pookas"] = {
371723,
371724,
371725,
},
["AttackUnarmed>CombatWound [DNT]"] = {
371730,
373360,
391584,
},
["Sparring Aura: AttackUnarmed [DNT]"] = {
371732,
371733,
428003,
1262214,
},
["Restoration - celina restores shrine [DNT]"] = {
371738,
},
["[DNT] Cancel Aura - Supply Crate"] = {
371739,
},
["Sem Peso"] = {
371741,
371820,
371821,
383088,
394854,
1223722,
},
["[DNT] Summon Tuskarr 2"] = {
371743,
},
["[DNT] Summon Tuskarr 3"] = {
371744,
},
["[DNT] Summon Tuskarr 4"] = {
371745,
},
["[DNT] Summon Tuskarr 5"] = {
371746,
},
["Pegar Partisan"] = {
371748,
},
["rleask Test Empowered Spell"] = {
371749,
},
["Ping Water Collector"] = {
371750,
},
["[DNT]Watery Essence"] = {
371752,
},
["Restoration - theramus restores shrine [DNT]"] = {
371754,
},
["Veias Vilinfusas"] = {
371755,
},
["Coração Entrópico"] = {
371758,
},
["Restoration - felina restores shrine [DNT]"] = {
371759,
},
["[DNT] Boss Ward Periodic"] = {
371760,
},
["Swapping"] = {
371765,
371809,
},
["Testing..."] = {
371766,
},
["Conversation Start [DNT]"] = {
371769,
},
["Nevasca Primeva"] = {
371774,
371836,
373059,
378751,
391593,
391599,
},
["Kill Credit: Ipko Found [DNT]"] = {
371781,
},
["Aura: Scenario Area [DNT]"] = {
371782,
},
["Send Area Trigger Event [DNT]"] = {
371785,
},
["Devastação Ígnea"] = {
371788,
},
["[DND] Zoom Dummy"] = {
371795,
},
["[DNT] AIcast Dummy Interact"] = {
371810,
},
["[DNT] Ability 01 - Periodic"] = {
371813,
373143,
375434,
375538,
377786,
378046,
378136,
378932,
},
["Conversation Aura: Talk/Question/Flex/Laugh [DNT]"] = {
371815,
},
["Iniciar Missões do Estágio 2 do Cap 2 do Torrão Lazúli"] = {
371822,
},
["[DNT] Ability 02 - Periodic"] = {
371825,
373144,
375437,
375539,
377787,
378048,
378137,
378933,
},
["Ciclo da Vida"] = {
371832,
371871,
371877,
371879,
381745,
388973,
},
["Estilhaço de Entropia"] = {
371833,
},
["Play Ambient Scene: Alexstrasza + Raszageth Fight [DNT]"] = {
371835,
},
["Channel: Decay from Ground [DNT]"] = {
371837,
},
["Lança Arrepiante"] = {
371853,
371855,
371856,
371857,
371862,
376306,
},
["Lanças Arrepiantes"] = {
371860,
371864,
},
["[DNT] Holding Food - Fish Burger"] = {
371861,
},
["Ambitious Underboss Name Override + Banner [DNT]"] = {
371863,
},
["Remover Perda de Controle"] = {
371870,
},
["Substituição do Nome do Espreitador Oportunista"] = {
371873,
},
["Substituição do Nome do Xamã Maquinante"] = {
371874,
},
["Vingança em Fúria"] = {
371876,
371886,
371911,
},
["[DNT] Decay Ancient"] = {
371880,
},
["Despawn summoned units [DNT]"] = {
371882,
387697,
},
["Sondagem"] = {
371888,
},
["Summon Reclaimer"] = {
371895,
},
["Impacto Tomado de Chamas"] = {
371896,
},
["Ecos Arcanos"] = {
371897,
423640,
423642,
423643,
},
["Display [DNT]"] = {
371898,
},
["Elemental das Chamas Aprisionado"] = {
371899,
},
["Conheça seu Inimigo: Protodragões"] = {
371902,
},
["Cancel Know Your Enemy: Proto-Dragons (DND)"] = {
371903,
},
["[DND] Elusive Gnome Found"] = {
371904,
},
["Após o Fogo Indômito"] = {
371905,
371982,
400734,
},
["Channel: MEGA Decay to Target [DNT]"] = {
371906,
},
["[DND] Dragonbane Keep Vista"] = {
371907,
},
["In Scenario Area Trigger [DNT]"] = {
371912,
},
["Evocar Yipper"] = {
371925,
},
["Conspirar"] = {
371926,
371928,
371931,
},
["Astutícora Perdido no Tempo"] = {
371930,
},
["Acionador de Ignimpacto"] = {
371932,
},
["[DND] Air Elemental Channel"] = {
371934,
413388,
},
["Ping Mags"] = {
371935,
371937,
371941,
371943,
372925,
372927,
372947,
372949,
},
["Acionador de Congelamento Profundo"] = {
371938,
},
["Alvi Initial Approach Trigger"] = {
371940,
},
["Display Aura Test"] = {
371945,
},
["Rifle"] = {
371950,
},
["Acionador de Largar o Dedo"] = {
371953,
},
["[DNT] Side - Gorloc Village - Final Quest Effects"] = {
371954,
},
["Projétil de Pedra"] = {
371956,
372802,
373458,
411958,
412285,
416254,
416256,
416257,
416258,
},
["Pavio Vivo"] = {
371961,
403561,
403562,
403564,
407053,
},
["Acúmulo de Peste"] = {
371962,
371963,
371964,
371965,
},
["Corrente Ardente"] = {
371966,
371992,
372824,
374451,
387059,
},
["Ondas Visguentas"] = {
371967,
371970,
371973,
372028,
372039,
},
["Atraso de Alvo de Arremesso"] = {
371969,
},
["Surto Elemental"] = {
371971,
371977,
371981,
397528,
},
["Potencializar Totem"] = {
371980,
371997,
1300085,
1300086,
},
["Estouro Repelente"] = {
371983,
371987,
371988,
372157,
373409,
373410,
},
["[DNT] Living Bomb Failure Warning"] = {
371985,
},
["[DNT] Bomb Exclusion Aura"] = {
371994,
},
["Restriction Aura"] = {
371998,
},
["Ciclo Cruel"] = {
371999,
372015,
372019,
},
["The Waking Shores Aura [DNT]"] = {
372001,
},
["Dragon Isles Aura [DNT]"] = {
372002,
1251205,
},
["Olores Calmantes"] = {
372003,
372025,
},
["Manifesto Onírico"] = {
372006,
427327,
},
["Dissolução de Saída da Natureza"] = {
372007,
},
["[DNT] AIcast Placing"] = {
372017,
},
["Summon Vine Locked Chest Invisible Bunny"] = {
372021,
},
["Artefato da Expedição Escama de Dragão"] = {
372022,
388166,
388170,
},
["Artefatos da Expedição Escama de Dragão"] = {
372023,
},
["Cheiro Bom"] = {
372026,
},
["Labareda Talhante"] = {
372027,
},
["Cosmetic - Love"] = {
372036,
},
["Envolto em Teia"] = {
372044,
374104,
374503,
},
["Barragem de Aço"] = {
372047,
372794,
1309705,
},
["Rugido Opressivo"] = {
372048,
406971,
},
["Cooking sparkle smoke effect between hands [DNT]"] = {
372049,
},
["Arena do Enigma"] = {
372050,
372069,
},
["Bafo de Gelo"] = {
372051,
372228,
372230,
372765,
372830,
},
["Evocar Baú Trancado de Pedra"] = {
372054,
},
["Rock Aura"] = {
372062,
},
["Imagem Persistente A"] = {
372066,
},
["Destranca Baú de Rocha"] = {
372070,
},
["Remove Rock  Aura Stack"] = {
372071,
},
["Despawn Rock Locked Chest Bunny"] = {
372072,
},
["Imagem Persistente B"] = {
372073,
},
["Imagem Persistente C"] = {
372075,
},
["Imagem Persistente D"] = {
372076,
},
["Tarefa da Expedição Aceita"] = {
372078,
372095,
},
["M.A.S.S.A.P.L.U.S."] = {
372084,
},
["Rapidez Fulgurante"] = {
372087,
372088,
372796,
372797,
373114,
384430,
384445,
385393,
1305363,
1310157,
1310160,
},
["Protodraco Renovado: Escamas Vermelhas"] = {
372091,
},
["Atirador de Estrelas"] = {
372092,
},
["Poça de Purificação"] = {
372096,
},
["Criar Item: Tarefa"] = {
372097,
},
["Para Ventobravo"] = {
372098,
},
["Você é uma Estrela!"] = {
372099,
},
["[DNT] Kill Credit - Tracking Quest - Bolor Collar"] = {
372100,
},
["Evocar Entidade Arcana"] = {
372101,
},
["[DNT] Kill Credit - Tracking Quest - Zaya Collar"] = {
372102,
},
["Tarefa abandonada"] = {
372103,
},
["Tutaqan starts conversation [DNT]"] = {
372104,
},
["Erro"] = {
372105,
384454,
384456,
388981,
398070,
399229,
410706,
432915,
432916,
432917,
434310,
442295,
448914,
453005,
458961,
458975,
1291688,
1321882,
1321892,
},
["[DNT] Scenario Border"] = {
372116,
374179,
383775,
388295,
418995,
419875,
420572,
420822,
1227394,
1233928,
1233939,
1234741,
1238842,
1240348,
1285924,
},
["Ativar Alvos de Rocha"] = {
372117,
},
["Desativar Alvos de Rocha"] = {
372118,
},
["Saco de Sabor Alquímico"] = {
372120,
},
["Para Orgrimmar"] = {
372131,
},
["Esmagamento Eruptivo"] = {
372135,
373406,
376186,
383928,
},
["Definhamento Total!"] = {
372141,
378054,
},
["Chieftain RP Convo Start [DNT]"] = {
372145,
},
["Concluir Missões da Fase 2 Cap. 2 do Torrão Lazúli"] = {
372146,
},
["Tutaqan talk about stones [DNT]"] = {
372150,
},
["Convergência Elemental"] = {
372153,
375438,
},
["[DNT] Time Travelling"] = {
372154,
372159,
},
["[DNT] Lightning Rod"] = {
372156,
},
["Iniciar Missões do Estágio 2 do Cap 3 do Torrão Lazúli"] = {
372164,
},
["Suprimentos de Saque"] = {
372166,
},
["[DNT] Interact Supplies - Effects"] = {
372167,
},
["[DND] Scenario Area Trigger - XXX"] = {
372168,
398037,
398038,
398039,
398040,
},
["Eureca!"] = {
372169,
424603,
},
["Start: Boat Boarding RP [DNT]"] = {
372171,
372172,
372175,
383046,
383047,
383048,
},
["Start: Boat Landing  RP [DNT]"] = {
372173,
372174,
372176,
383049,
},
["Stepping Stone"] = {
372177,
},
["Arcane Stepping Stone"] = {
372179,
},
["Arcane Detonation (DNT)"] = {
372181,
},
["Olhos Arcanos"] = {
372192,
},
["Sumiço de Imagem Espelhada"] = {
372193,
},
["Oathstone (DNT)"] = {
372194,
},
["Ping - Sentry"] = {
372196,
},
["Golpe de Tromba"] = {
372197,
},
["1. Shrine Restoration, strong blue green effects and impact [DNT]"] = {
372206,
},
["[DNT] Drakonid Wearing Half-Glasses"] = {
372207,
},
["Lava Djaradin"] = {
372208,
398200,
},
["Derramamento de Lava"] = {
372212,
372213,
394964,
394965,
},
["Estrela Pega 2"] = {
372214,
},
["Placa Incandescente"] = {
372219,
372220,
},
["Placa de Obsidiana"] = {
372221,
},
["Argila Recompositora"] = {
372223,
},
["Machado de Osso de Dragão"] = {
372224,
372225,
},
["[DNT] Ch 4 - End Phase Aura"] = {
372227,
},
["Evocar Brasathal"] = {
372231,
372232,
373473,
373478,
397637,
397659,
398669,
},
["Ciclo Energético"] = {
372233,
372234,
},
["Rochas Inertes"] = {
372236,
},
["Coletar de Peixes"] = {
372237,
},
["Chamar Aranitas"] = {
372238,
372242,
372770,
372975,
372976,
372978,
},
["Pedras Ativas"] = {
372240,
},
["Players Won - Summon Questgiver"] = {
372244,
},
["Recompor Feridas"] = {
372247,
},
["Summon Fishing Net [DNT]"] = {
372249,
},
["Capa e Espada"] = {
372254,
372256,
},
["[DNT] Play Scene"] = {
372258,
372974,
373110,
382008,
398452,
403082,
417211,
417444,
418190,
418841,
419046,
419070,
421502,
426153,
428782,
428804,
428813,
430768,
432559,
432810,
432822,
432824,
432832,
432836,
432863,
432865,
433221,
434209,
436064,
440300,
440481,
440523,
441773,
445183,
446155,
458621,
459233,
459656,
460109,
460241,
460445,
460550,
461442,
462055,
463552,
463624,
463625,
463728,
463752,
464189,
464191,
464194,
464397,
464716,
465549,
465858,
465864,
470346,
474306,
1214651,
1214652,
1223645,
1224062,
1224076,
1225764,
1226296,
1226899,
1226988,
1227098,
1227168,
1227172,
1227579,
1227608,
1227673,
1227790,
1230696,
1230945,
1231226,
1231658,
1231758,
1231986,
1232084,
1232945,
1233646,
1233805,
1239284,
1239290,
1243681,
1243719,
1243734,
1247535,
1257180,
1261505,
1279974,
1283847,
1285757,
1285776,
1295037,
1296321,
},
["Chapéu do Gastrônomo Novato"] = {
372259,
},
["Perfurar Medula"] = {
372262,
372266,
},
["Chapéu Gastrônomo do Naco"] = {
372263,
},
["[DNT/Unused] Barrier Argument"] = {
372264,
},
["Revisar Plano de Batalha"] = {
372265,
372271,
372292,
},
["Permanent Feign Death (Electrocuted)"] = {
372269,
},
["Fim Iminente"] = {
372276,
372349,
444769,
445606,
},
["Dragging Tuskarr (DNT)"] = {
372277,
372278,
},
["Batida Estelar 2"] = {
372282,
},
["Batida Estelar"] = {
372283,
},
["[DNT] Arrived"] = {
372285,
},
["Essência Replicadora"] = {
372286,
372287,
372294,
372321,
372324,
372325,
372327,
372343,
372359,
372421,
372443,
372445,
},
["Bateria Conflagrante"] = {
372293,
372295,
372296,
372297,
372316,
372317,
372391,
372393,
372400,
},
["Observar a Cidadela"] = {
372300,
},
["[DNT]Kill Credit"] = {
372304,
},
["Malícia Cambiante"] = {
372306,
},
["Veemência Ardente"] = {
372307,
400370,
},
["Esmagamento da Geleira"] = {
372310,
},
["Em Cheio!"] = {
372312,
376311,
396323,
},
["[DNT] Flex Anim"] = {
372318,
},
["[DND] Trigger Mini-Boss Spawn 01"] = {
372320,
},
["Spawn Djaradin Troops [DNT]"] = {
372326,
372328,
},
["Ovo Faz Bum"] = {
372333,
},
["Sitiados"] = {
372337,
},
["Pause if Enemies Near [DNT]"] = {
372338,
},
["[DND] Summon Mini-Boss Air 01"] = {
372340,
},
["[DNT] On Death Effect"] = {
372342,
374896,
375095,
375799,
},
["[DNT] Aura Displayed"] = {
372344,
},
["Trapped in Fishing Net [DNT]"] = {
372347,
},
["[DNT] Aura Not Displayed"] = {
372348,
401587,
401590,
401592,
401593,
401618,
401622,
401623,
401624,
},
["Condutor Sagrado"] = {
372350,
},
["[DNT] Barrier Argument + Kill Credit"] = {
372351,
},
["Rifle de Franco-atirador"] = {
372352,
},
["Treino"] = {
372353,
},
["Táxi Dragão para o Cume"] = {
372356,
382961,
},
["Devoção ao Mana"] = {
372358,
372362,
},
["Brasas Crescentes"] = {
372360,
},
["Pedra da Porretada"] = {
372361,
},
["Alvo da Porretada"] = {
372365,
},
["Cosmetic Aura: Periodic Decay Missiles Create Puddles [DNT]"] = {
372367,
372401,
372402,
},
["Lufadas Canoras"] = {
372370,
},
["Quebra-Escudos"] = {
372375,
372377,
},
["[DNT] Enable Basic Ranged Attack"] = {
372379,
},
["[DNT] Enable Signature Attack"] = {
372380,
},
["[DNT] Enable Tank Hit"] = {
372382,
},
["[DNT] Enable Secondary Attack"] = {
372386,
},
["Dragão Táxi para Chão"] = {
372388,
},
["[DNT] Soak Training"] = {
372396,
},
["Estandarte do Torneio"] = {
372403,
401182,
401184,
},
["Retirada Rápida"] = {
372409,
401025,
},
["Desintegração em Massa"] = {
372415,
401642,
401653,
401676,
401680,
401704,
402600,
402606,
403067,
411049,
411348,
411354,
411355,
436335,
436336,
},
["Mais Julgamento"] = {
372417,
},
["Poder Fatídico: Barreira de Protoforma"] = {
372418,
},
["Poder Fatídico: Emissor de Reconfiguração"] = {
372419,
},
["Essência Exaurida"] = {
372422,
372427,
372428,
},
["Infusão Fatídica: Essência Replicadora"] = {
372423,
},
["Poder Fatídico: Essência Replicadora"] = {
372424,
},
["Replicação"] = {
372425,
372426,
372429,
410026,
411659,
},
["Na companhia de Zera"] = {
372444,
372446,
},
["Testing Scene"] = {
372447,
},
["Sincelo Pontiagudo"] = {
372448,
},
["Presa Tortuosa"] = {
372449,
},
["[DNT] Summon Bronze Temple Crystal"] = {
372451,
},
["[DNT] AC Testing - tuning test mctest face"] = {
372453,
},
["[DNT] Dragon Crystal Reverse Missile - East"] = {
372455,
},
["Magma Imbuído"] = {
372461,
372472,
},
["Channel: Play Harp (Nightborne Female) [DNT]"] = {
372465,
},
["Evocar Mags"] = {
372467,
372468,
},
["Adaptação Escarlate"] = {
372469,
372470,
},
["Channel: Look at Map [DNT]"] = {
372471,
},
["[DNT] Time Pull Complete - East"] = {
372475,
},
["Feixe de Desestabilização Temporal"] = {
372477,
372959,
373029,
382253,
383513,
},
["[DNT] Sonava's Conversation Ender"] = {
372479,
},
["[DNT] Kill Credit: Windyfin Corpse"] = {
372480,
},
["Recém-gerado"] = {
372482,
},
["Kill Credit: Dissect Soggymaw [DNT]"] = {
372483,
},
["Chocado"] = {
372488,
1302252,
},
["[DNT] RP Kill Credit"] = {
372493,
456907,
},
["Gelo Imbuído"] = {
372496,
},
["Channel: Look Through Spyglass (Nightborne Male) [DNT]"] = {
372498,
},
["Carregando Cristal Bronze"] = {
372500,
},
["Projétil da Entrega da Cristal do Dragão - Siaszerathel"] = {
372504,
},
["Fúria de Ursoc"] = {
372505,
377210,
},
["[DNT] Ping Beleaguered Explorers"] = {
372506,
},
["Varinha Sombria"] = {
372508,
},
["Hand materials to Kuliqa [DNT]"] = {
372509,
},
["Kuliqa makes weapons [DNT]"] = {
372513,
},
["Tomo Sagrado"] = {
372515,
},
["Chamar Zera"] = {
372518,
},
["Dispensar Zera"] = {
372520,
372521,
},
["Create Decay Puddle [DNT]"] = {
372525,
},
["Senhor do Tempo"] = {
372527,
},
["Risada Horrenda"] = {
372529,
},
["Lança Rubi"] = {
372533,
373203,
},
["Dragonflight Scaling Aura"] = {
372534,
},
["[DNT] Sonava's Conversation Restarter"] = {
372537,
},
["Ápice do Gelo"] = {
372539,
372540,
395372,
},
["Summon Bronze Temple Crystal - Zera"] = {
372541,
},
["Fuzilaria Calcinante"] = {
372542,
372543,
372548,
373084,
373089,
},
["Dragon Crystal Dropoff Missile - Andantenormu"] = {
372547,
},
["Uivo Sanguinário"] = {
372553,
},
["Armadilha Venenosa"] = {
372558,
372560,
372562,
432152,
432153,
448536,
448543,
},
["Lança Aprisionante"] = {
372561,
372583,
372605,
373540,
373541,
383774,
395540,
1278002,
},
["Emboscada Audaz"] = {
372566,
372570,
},
["[DNT] Lathos zapped"] = {
372569,
},
["Capacete-foguete com Imbuição Elemental"] = {
372573,
372576,
382371,
},
["Conhecimento Divinatório"] = {
372578,
},
["Escudo Tonante de Rynea"] = {
372579,
},
["Estudos Antigos"] = {
372580,
373662,
},
["Golpe de Lança Morsano"] = {
372582,
},
["Ritual Esquecido"] = {
372584,
},
["Franjinha Lazúli"] = {
372585,
},
["Equipamento de Sobrevivente do Futuro Primevista"] = {
372586,
},
["Teleport Underwater (DNT)"] = {
372588,
},
["Runa de Recomposição"] = {
372599,
382721,
382728,
},
["Runa de Fogo"] = {
372602,
375419,
},
["Despertar Inoportuno"] = {
372603,
},
["Revoada Dragônica"] = {
372604,
},
["Repouso do Dragão"] = {
372606,
395116,
},
["Avante"] = {
372608,
376743,
386449,
1227914,
},
["Prontidão para Batalha"] = {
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
["Invocar Estase"] = {
372613,
},
["A Hora de Pular é AgoooooOOOOOORaaaaaaAAAAAA!"] = {
372614,
},
["Domínio das Brasas"] = {
372615,
},
["Labareda Empírea"] = {
372616,
372617,
},
["Carne Vulnerável"] = {
372618,
},
["Chocar Dragonete"] = {
372619,
373159,
},
["Perturbação Fácil"] = {
372620,
373808,
},
["Orbe Ressonante"] = {
372623,
372650,
372652,
372684,
382071,
},
["Essência Caótica"] = {
372625,
372626,
372627,
372628,
372630,
372631,
372633,
372634,
372640,
372641,
385020,
},
["Grânulo Caótico"] = {
372635,
372636,
},
["Destruição Caótica"] = {
372638,
},
["Infusão Fatídica: Essência Caótica"] = {
372639,
},
["Poder Fatídico: Essência Caótica"] = {
372642,
},
["[DND] Create Node Proximity Trigger"] = {
372643,
},
["[DND] Player Approaches"] = {
372644,
},
["Conceder +1 de Energia de Pórtico"] = {
372645,
},
["Potencializar Pórtico Ancestral"] = {
372646,
},
["Poder Fatídico: Centelha de Criação"] = {
372647,
},
["[DNT] Client A - Obsidian Citadel"] = {
372649,
372651,
},
["Conversation Aura: Talk [DNT]"] = {
372653,
439280,
1236768,
},
["Possible Future You [DNT]"] = {
372654,
372655,
372658,
},
["[DNT] Beam on Eternus Bubble"] = {
372659,
373163,
376610,
},
["Chamariz Carregado"] = {
372666,
390568,
390571,
390588,
390589,
390596,
390602,
},
["Crystal Shatter [DNS]"] = {
372668,
372669,
372671,
},
["Lança-setas Djaradin"] = {
372670,
},
["Infundir Corrupção"] = {
372674,
372711,
396101,
},
["[DNT] Phase Out"] = {
372675,
397545,
},
["[DNT] Plains Hunting Party"] = {
372679,
},
["Cena de Hadggar"] = {
372681,
},
["Calafrio Primevo"] = {
372682,
373589,
},
["Infusão Primeva"] = {
372693,
},
["Impacto Escavador"] = {
372696,
372710,
1305201,
},
["Terra Acidentada"] = {
372697,
394924,
394925,
394926,
},
["[DNT] Condition check trigger convo delay"] = {
372699,
},
["[DNT] Tyrannikus Fight Animation"] = {
372708,
},
["Start: Boat Landing RP [DNT]"] = {
372712,
383050,
383051,
383052,
},
["Furbolg Smash (DNT)"] = {
372715,
},
["Dínamo Antigo"] = {
372716,
},
["Estilhaços Terrenos"] = {
372718,
415489,
},
["Dragonscale Basecamp Waygate Recharging [DND]"] = {
372721,
},
["Pórtico do Nodo 5 Recarregando"] = {
372722,
},
["Pórtico do Nodo 6 Recarregando"] = {
372723,
},
["Unlearn Reset Cooldown [DND]"] = {
372724,
},
["Channel: Carry Crate (Reliquary 01) [DNT]"] = {
372729,
},
["Toxic Phial Tracking Aura (DNT)"] = {
372734,
},
["Channel: Carry Barrel (Reliquary 01) [DNT]"] = {
372737,
},
["Channel: Carry Jar (Reliquary 02) [DNT]"] = {
372738,
},
["Channel: Carry Bookstack (Reliquary 03) [DNT]"] = {
372740,
},
["Channel: Carry Reliquary Supplies (Crate,Barrel,Jar,Books) [DNT]"] = {
372741,
},
["Escudo de Gelo"] = {
372743,
372749,
384933,
1292220,
},
["Destruir Carne"] = {
372745,
},
["Alvo de Corrida Rápida"] = {
372746,
406109,
},
["[DNT] Decay Ancient Destroying"] = {
372747,
},
["Teleport To Safe Loc [DNT]"] = {
372748,
},
["Evocar Peixe da Sorte de Jean"] = {
372750,
},
["[DNT] Client B - Obsidian Citadel"] = {
372753,
372754,
},
["Post RTC Conversation [DNT]"] = {
372755,
},
["Geoscanner Test [DNS]"] = {
372758,
},
["Palavra Divina"] = {
372760,
},
["Favorecimento Divino: Castigar"] = {
372761,
},
["Usar Cristal Lazúli Exaurido"] = {
372762,
},
["Gnoll Ambush Conversation"] = {
372767,
},
["Energia do Cavalga-dragão"] = {
372771,
372773,
},
["Teleport To Boat Loc [DNT]"] = {
372772,
},
["Training - Spell Visual (YGR)"] = {
372774,
},
["[DNT] Arcane Door"] = {
372776,
},
["Combat Phase Enabler [DNT]"] = {
372779,
},
["Baralho de Negraluna: Ysera"] = {
372780,
372786,
},
["Favorecimento Divino: Santuário"] = {
372783,
},
["Palavra Divina: Santuário"] = {
372784,
372787,
},
["Item Equipado Rastreador de Mascote"] = {
372785,
},
["Disco Ressonante"] = {
372788,
},
["[DNT] Primalist Protection"] = {
372789,
},
["Uktulut Backwater - Force Reaction 1 [DNT]"] = {
372790,
},
["Favorecimento Divino: Serenidade"] = {
372791,
},
["Knockback Big [DNT]"] = {
372792,
},
["Limpeza dos Céus"] = {
372805,
386563,
386566,
386715,
386716,
414451,
414502,
414528,
414852,
414983,
417213,
},
["Carregando Ipko"] = {
372806,
},
["Cancelar Alimentação"] = {
372807,
386567,
386718,
},
["Estilhaço Frígido"] = {
372808,
},
["Drop Ipko [DNT]"] = {
372813,
},
["Ipko Solto"] = {
372816,
},
["Veneno de Cospeçonha"] = {
372823,
},
["Barreira da Lama"] = {
372828,
},
["Mistura Revigorante"] = {
372829,
},
["Ipko Not Returned [DNT]"] = {
372833,
},
["Mistura Energizante"] = {
372834,
},
["Estabilização Arquitetônica"] = {
372841,
},
["Aracnídeo do Sopro Gélido"] = {
372842,
372843,
373336,
},
["Gatilho da Fonte de Luz"] = {
372845,
},
["Item Equipado Rastreador de Totem"] = {
372848,
},
["Arisca"] = {
372849,
},
["Tempestade Gélida"] = {
372851,
372961,
383925,
383984,
384001,
384002,
384097,
385518,
385621,
395186,
397076,
397077,
401848,
1307308,
1311543,
1312761,
},
["Deixar Cena do Acampamento Antônidas"] = {
372852,
},
["Bolha Sufocante"] = {
372862,
454524,
},
["Ritual da Pirovinculação"] = {
372863,
372864,
372865,
1309540,
},
["Carregar Cristal Lazúli"] = {
372866,
},
["Fleeing! [DNT]"] = {
372890,
372942,
},
["Wingrest Embassy Waygate Recharging [DND]"] = {
372903,
},
["Afinidade com Rubi"] = {
372904,
376889,
},
["Emerald Gardens Waygate Recharging [DND]"] = {
372905,
},
["Recarga do Pórtico das Cercanias de Courambaia"] = {
372906,
},
["Torghast Template [DNT]"] = {
372907,
},
["Rochas de Arremesso"] = {
372908,
383057,
},
["Afinidade com Rubi x2"] = {
372909,
},
["Afinidade com Rubi x3"] = {
372910,
},
["Afinidade com Esmeralda"] = {
372911,
},
["Afinidade com Esmeralda x2"] = {
372912,
},
["Afinidade com Esmeralda x3"] = {
372913,
},
["Afinidade Lazúli"] = {
372914,
376890,
},
["Afinidade Lazúli x2"] = {
372915,
},
["Afinidade Lazúli x3"] = {
372916,
},
["Afinidade com Obsidiana"] = {
372917,
},
["Afinidade com Obsidiana x2"] = {
372918,
},
["Afinidade com Obsidiana x3"] = {
372919,
},
["Afinidade Bronze"] = {
372920,
},
["Afinidade Bronze x2"] = {
372921,
},
["Afinidade Bronze x3"] = {
372922,
},
["Alimento Substancioso"] = {
372923,
},
["Legado de Sabedoria"] = {
372929,
404408,
},
["(Cosmetic) Blacksmithing"] = {
372930,
372931,
},
["Legado de Conhecimento"] = {
372932,
},
["Legado de Poder"] = {
372933,
},
["Pórtico do Nodo 7 Recarregando"] = {
372934,
},
["Escama Adamantina Desgastada"] = {
372935,
},
["Fuligem Avivada"] = {
372936,
372937,
},
["Égide com Marcas de Garras"] = {
372938,
},
["Casca de Ovo Pulsante"] = {
372939,
},
["Rugido na Garrafa"] = {
372940,
373020,
},
["Selvageria Indomada"] = {
372943,
},
["Revigoramento"] = {
372945,
1266740,
1266743,
},
["Membrana Energizada"] = {
372946,
},
["Presa Colossal"] = {
372948,
},
["Carvões Calcinantes"] = {
372950,
},
["Feixe da Bolha Temporal"] = {
372952,
},
["Crescimento Implacável"] = {
372953,
},
["Crisol Ígneo"] = {
372954,
372956,
},
["Pedra do Juramento Antiga"] = {
372958,
},
["Channel: Kirin Tor Falling Debris [DNT]"] = {
372962,
},
["Falling Debris Arcane Bubble [DNS]"] = {
372964,
},
["Hidden (DNT)"] = {
372967,
372968,
},
["Raio Sagrado"] = {
372969,
1234583,
1234897,
1235193,
},
["Fire Cannon (DNT)"] = {
372977,
372982,
},
["[DNT] Procession Kill Credit"] = {
372981,
},
["Impulso de Essência"] = {
372983,
409899,
},
["[DNT]Lord Basilton Summon in Hay"] = {
372987,
},
["Baluarte de Gelo"] = {
372988,
},
["Falling Debris Arcane Area [DNS]"] = {
372992,
},
["Draco Espectral Veloz"] = {
372995,
},
["Chieftain Takes Ipko [DNT]"] = {
373000,
},
["Abandon Ipko [DNT]"] = {
373001,
},
["Deleite na Escuridão"] = {
373003,
},
["Broto Espectral"] = {
373005,
373008,
},
["End RTC: Proto-Dragon Arrival [DNT]"] = {
373006,
},
["Start RTC: Proto-Dragon Arrival [DNT]"] = {
373007,
},
["Deixar Cena das Colinas das Grandes Árvores"] = {
373009,
},
["Com Disfarce"] = {
373011,
},
["Elemental Attack [DNT]"] = {
373012,
407716,
},
["[DNT] Release the Hounds Kill Credit Collars"] = {
373013,
},
["Deixar Cena do Posto Avançado de Pesca"] = {
373014,
},
["Salva de Labaredas"] = {
373017,
},
["Evocar Açoitadeiras"] = {
373024,
373936,
383062,
},
["Sonhando"] = {
373030,
421216,
427287,
429721,
1262428,
},
["Defensor Lazúli Potencializador"] = {
373031,
},
["Mancha de Lama"] = {
373034,
},
["Protetor dos Frágeis"] = {
373035,
373036,
},
["Despertar Dragonetes"] = {
373037,
373046,
374016,
374035,
374754,
375490,
384346,
385632,
385641,
396065,
1305839,
},
["Bastião Sagrado"] = {
373038,
},
["Transformação de Alexstrasza"] = {
373039,
373044,
373246,
373247,
373306,
373337,
},
["[DNT] Titan Barrier Visual"] = {
373040,
},
["Glutonaria Profana"] = {
373041,
},
["Cancel Ipko Dropped [DNT]"] = {
373045,
},
["[DNT] Time Beam Ping"] = {
373047,
},
["Solatium"] = {
373050,
},
["Lição de Humildade"] = {
373052,
},
["Devaneio Abissal"] = {
373054,
},
["Perversão"] = {
373058,
374358,
},
["M.A.S.S.A.P.R.E.M.I.U.M."] = {
373061,
},
["[DNT] Timelings Spawn"] = {
373062,
},
["Chutar Corda"] = {
373064,
},
["Arremesso de Corda"] = {
373068,
383055,
},
["Desaparecimento da Corda"] = {
373070,
},
["Açoite de Corda"] = {
373072,
373092,
373112,
},
["Summon Scavengers [DNT]"] = {
373073,
},
["Ataque Pronto"] = {
373076,
374326,
},
["Play RTC: Raszageth Entrance [DNT]"] = {
373078,
},
["Summon Timeless Causality - East"] = {
373081,
},
["Library of Alexstrasza Quest KC [DNT]"] = {
373082,
373992,
373993,
373994,
373995,
373996,
},
["Início de Missão de Uldaman Prólogo de Dragonflight"] = {
373083,
},
["Lealdades Cambiantes"] = {
373086,
},
["Summon Timeless Causality - West"] = {
373090,
},
["Play RTC: Raszageth Retreat [DNT]"] = {
373094,
},
["[DNT] Client C - Obsidian Bulwark"] = {
373095,
373096,
},
["Play RTC: Wrathion Argument [DNT]"] = {
373098,
},
["[DNT] Apply Auras"] = {
373101,
},
["[DNT] Client D - Obsidian Bulwark"] = {
373106,
373107,
},
["Recompensa: Acerto Crítico"] = {
373108,
},
["[DNT]Fire Elemental Steam Effect"] = {
373109,
},
["Garras de Escória"] = {
373111,
},
["Recompensa: Aceleração"] = {
373113,
},
["Recompensa: Maestria"] = {
373116,
},
["Evento SUPER-RADICAL"] = {
373120,
},
["Recompensa: Versatilidade"] = {
373121,
},
["[DNT]Fire Elemental Beam Cosmetic"] = {
373126,
},
["[PH] Primalist Keystone"] = {
373127,
},
["Reprimenda Sombria"] = {
373129,
373130,
400169,
400171,
400187,
1232592,
1232615,
},
["Súplica das Escamas de Ébano"] = {
373135,
373138,
},
["Sopro da Fonte da Vida"] = {
373140,
373141,
},
["Wildlife Name Override [DNT]"] = {
373145,
373146,
373147,
373148,
373149,
373150,
373691,
},
["Raszageth Ambience (DNT)"] = {
373151,
},
["[DNT] Storm POI Visual"] = {
373157,
397393,
},
["[DNT] Wind Lift Visual"] = {
373158,
},
["Absorver Elementos"] = {
373160,
373161,
},
["Absorção Elemental"] = {
373164,
373166,
373167,
373168,
373169,
373170,
1247253,
},
["Cosmetic Transform: Titan Watcher Maiden [DNT]"] = {
373165,
},
["Released (DNT)"] = {
373174,
383680,
},
["Disciplina Rigorosa"] = {
373180,
373183,
},
["Conversa com Sandovren Libertado"] = {
373182,
},
["[DNT] Lathos sacrifice"] = {
373186,
},
["[DNT] Kill Credit - Pulling Door Bubble"] = {
373187,
},
["Caminho do Sir"] = {
373190,
},
["Caminho da Alma Atormentada"] = {
373191,
},
["Caminho dos Primogênitos"] = {
373192,
},
["[DNT] Chromie Change to Dragon Form - Spell Ping"] = {
373193,
},
["[DNT] Cancel Snowstorm"] = {
373199,
},
["Jorro de Vento"] = {
373201,
},
["[DNT] Activate Cage One"] = {
373205,
},
["Regra 1"] = {
373207,
},
["[DNT] Change Gnoll Name"] = {
373209,
},
["Gulodice Mental"] = {
373210,
},
["Kill Credit: Primalist Portal"] = {
373211,
397433,
397434,
397435,
},
["Ira Insidiosa"] = {
373212,
373213,
},
["Regra 2"] = {
373214,
},
["[DNT] Tell Gnoll to go Aggro"] = {
373215,
},
["[DNT] Crystals Empower Player Staff"] = {
373216,
},
["Ensinamentos Sanguíneos"] = {
373218,
},
["[DNT] Activate Cage Two"] = {
373219,
},
["[DNT] Crystals Empower Player Staff - Bunny React"] = {
373220,
},
["Imprecação"] = {
373221,
453087,
},
["Evocar Canaz das Cinzas 1"] = {
373222,
373224,
},
["Evasão de Dízimo"] = {
373223,
},
["[DNT] Gnoll says Probably"] = {
373225,
},
["Loucura Devorante"] = {
373229,
},
["Dispositivo da Sabedoria Armazenada"] = {
373230,
},
["Maestria do Caos"] = {
373232,
373234,
1228203,
},
["Soco do Dragão Sagrado"] = {
373235,
373236,
397647,
397648,
397649,
397650,
397651,
397652,
},
["Alvi Cave Approach Trigger - Nori Poisoned"] = {
373237,
},
["Regra 3"] = {
373238,
},
["Regra 4"] = {
373240,
},
["Regra 5"] = {
373241,
},
["Regra 6"] = {
373242,
},
["Regra 7"] = {
373243,
},
["Resposta a Pergunta"] = {
373244,
},
["Feixe da Bolha de Eternus"] = {
373252,
373254,
},
["[DNT] Kill Credit - Drain Time Crystals"] = {
373260,
},
["Cristal Drenante do Tempo"] = {
373261,
},
["Caminho do Guardião Caído"] = {
373262,
},
["Potencial Fatídico"] = {
373264,
374653,
374654,
},
["Fúria Glacial"] = {
373265,
374087,
},
["Destino Fatídico"] = {
373266,
374656,
374657,
},
["Vínculo Vital"] = {
373267,
373268,
373270,
376252,
},
["Ídolo de Yogg-Saron"] = {
373273,
373276,
},
["Caminho do Príncipe Sucateiro"] = {
373274,
},
["Ídolo de N'Zoth"] = {
373280,
},
["Arcane Barrage (DNT)"] = {
373282,
},
["Kal Fly In (DNT)"] = {
373283,
},
["Kalec Assault (DNT)"] = {
373284,
},
["Dragons Reunited (DNT)"] = {
373285,
},
["Kal and Khadgar Leave (DNT)"] = {
373286,
},
["Black Dragon Touched Hammer Bonus (DNT)"] = {
373288,
},
["Recharge Waygate [DND]"] = {
373292,
},
["Evocar Barreira"] = {
373294,
},
["Group Leaves (DNT)"] = {
373296,
},
["Oathstone Claimed (DNT)"] = {
373297,
},
["Departure Visual [DND]"] = {
373298,
},
["Caddy Leaves (DNT)"] = {
373302,
},
["Cancel 66671 (DNT)"] = {
373303,
},
["Dissipar Crescimento"] = {
373307,
373363,
373398,
374009,
406262,
},
["End Caster's Encounter If No Living Players [DNT]"] = {
373308,
373309,
},
["Ídolo de Y'Shaarj"] = {
373310,
373316,
},
["Whelp Eating [DNT]"] = {
373311,
},
["Channel: Whelp Eating [DNT]"] = {
373312,
},
["Burst! [DNT]"] = {
373313,
384742,
},
["[DNT] Time Bubble Beam"] = {
373314,
395221,
},
["Fixar Vínculo"] = {
373321,
},
["[DNT] Q04 - Abandon Event"] = {
373322,
},
["Ruptura Incandescente"] = {
373328,
373329,
373330,
373331,
373415,
373416,
374156,
376326,
376327,
},
["Spawn Whelp [DNT]"] = {
373333,
},
["Egg Reset [DNT]"] = {
373335,
},
["Conversation Aura: Talk/Roar/Laugh/Threaten [DNT]"] = {
373345,
376376,
},
["[DND] Focus Test"] = {
373346,
373350,
},
["Furtivex 54 Defeituoso"] = {
373351,
},
["Talk>React2 [DNT]"] = {
373352,
},
["Threaten>React1 [DNT]"] = {
373353,
},
["Dissipar Crescimento Ver2"] = {
373354,
},
["Puxando Raiz"] = {
373356,
373365,
373402,
454568,
},
["Gorloc Wind Cast [DNT]"] = {
373357,
},
["DragonSpit>Dodge (Proto-Dragon Fire) [DNT]"] = {
373361,
},
["Sparring Aura: AttackUnarmed/DragonSpit [DNT]"] = {
373362,
},
["Garras Vampíricas"] = {
373364,
},
["Channel: Perch [DNT]"] = {
373366,
},
["Destruir RADDERER"] = {
373367,
},
["[DNT]Air Elemental Spawn on Sand Piles"] = {
373368,
},
["[DNT]Trigger Bloodfeaster Spawn"] = {
373369,
},
["Morte em Queda (Atordoar, Não Rastreável, Imune)"] = {
373374,
},
["Caminho Primevo"] = {
373378,
},
["Mentira dos Aspectos"] = {
373379,
},
["Dádiva dos Encarnados"] = {
373382,
},
["Lanterna de Karkut"] = {
373385,
},
["Poder de Gelogeada"] = {
373389,
},
["Disoriented [Unused/DNT/Not WAI]"] = {
373390,
},
["KCtP: Totem Placed [DNT]"] = {
373393,
},
["Chefe 4 Derrotado"] = {
373396,
},
["Absorção Temporal"] = {
373401,
},
["Estouro de Teia Diáfana"] = {
373403,
373405,
373407,
373408,
374017,
390800,
390802,
},
["Dragonriding: AdvFlyDown (+AdvFlyDownEnd) [DNT]"] = {
373404,
},
["Evocar Corta-rio"] = {
373411,
373412,
374979,
374980,
},
["Whirling Updraft Alternate [DNT]"] = {
373413,
},
["Dragonriding: AdvFlyRight [DNT]"] = {
373414,
373956,
390948,
},
["Evocar Corta-rio, Reiniciar"] = {
373421,
},
["Dragonriding: AdvFlyRoll (+AdvFlyRollEnd) [DNT]"] = {
373422,
},
["Tutaqan confirm ritual start [DNT]"] = {
373423,
},
["Lança de Aterramento"] = {
373424,
373433,
373652,
374476,
374479,
375057,
389160,
389161,
389164,
389166,
396424,
396672,
},
["Tormento Inescapável"] = {
373427,
373441,
373442,
},
["[DNT] Ruriq Ride Boat"] = {
373430,
},
["Can Have Guardian at Fishing Outpost [DNT]"] = {
373431,
},
["Ipko lantern removed [DNT]"] = {
373432,
},
["Manter Evocação: Norukk"] = {
373434,
},
["Evocar Norukk"] = {
373436,
},
["Kirin Tor Mail Boxes Aura Cosmetic (DND)"] = {
373437,
},
["Evocar Ruriq"] = {
373439,
373440,
},
["Hit By Mail [DNT]"] = {
373443,
384039,
},
["Arremessar Correspondência"] = {
373444,
},
["Kill Credit: Ipko ritual [DNT]"] = {
373449,
},
["Bênção da Renovação"] = {
373455,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Splash"] = {
373459,
},
["Evocar Reforços Primevos"] = {
373460,
},
["Gerar Assassina Partida"] = {
373461,
},
["Essência da Água Concentrada"] = {
373463,
},
["Summon Edress"] = {
373472,
},
["Evocar Arquivista Edress"] = {
373476,
},
["(DNT) RIVER RAPIDS RIDE: Override Spells"] = {
373480,
},
["Palavra de Poder: Vida"] = {
373481,
400054,
440678,
},
["Ofensiva Opulenta"] = {
373485,
373486,
},
["Entregando correspondência!"] = {
373488,
},
["Pira ni Mim!"] = {
373489,
},
["[DND] Scenario Area Trigger - Tirisfall"] = {
373491,
},
["[DND] Scenario Area Trigger - Un'Goro"] = {
373492,
},
["Conversation Launcher [DNT]"] = {
373496,
373522,
373525,
376401,
376402,
376403,
376404,
376405,
376406,
},
["Sinalizar para Senescal Selistra"] = {
373501,
373566,
373567,
373568,
373865,
},
["Kill Credit: Corpses Examined [DNT]"] = {
373510,
},
["[DNT] Heart over Head Cast"] = {
373511,
},
["Portal para Gnomecan"] = {
373517,
1269628,
},
["Carrying Bronze Egg [DNT]"] = {
373518,
},
["Carrying Ruby Egg [DNT]"] = {
373519,
},
["Carrying Green Egg [DNT]"] = {
373520,
},
["Semente do Fogo Inextinguível"] = {
373523,
373529,
373538,
373539,
373624,
373625,
373870,
375480,
375481,
387510,
},
["[DNT] Centaur Sign Language"] = {
373524,
374376,
425789,
425791,
425818,
426252,
},
["Protetor da Câmara Animado"] = {
373530,
373533,
373536,
},
["Defensor Animado"] = {
373531,
},
["Spawn Hunting Tracking Area Trigger"] = {
373534,
},
["Peixes Pegos"] = {
373537,
},
["Feixe Bronze no Portal"] = {
373542,
},
["[DNT/UNUSED] Receive Air Key"] = {
373543,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Splash FISH"] = {
373548,
},
["[DNT] Rymek's Disc"] = {
373550,
},
["[DNT] RIVER RAPIDS RIDE: Fish Target Visual"] = {
373551,
},
["Morcego Hipnótico"] = {
373552,
373558,
373560,
},
["Nuvem Glacial"] = {
373556,
373559,
384972,
384976,
},
["Fusão dos Fragmentos de Chamas"] = {
373564,
},
["Drenar Grânulo Temporal"] = {
373569,
},
["Hipnose"] = {
373570,
373618,
},
["Resistência de Sendrax"] = {
373579,
},
["Maintain Summon: Sendrax [DNT]"] = {
373580,
},
["Evocar Imagem Dracônica"] = {
373582,
373658,
384223,
},
["Tutaqan responds to help [DNT]"] = {
373584,
},
["Ventos das Ilhas"] = {
373586,
373596,
378392,
},
["Mail Aura Cancel"] = {
373587,
},
["Obter Sinete da Guarnição"] = {
373588,
},
["[DNT] Temporal Mote - Cosmetic"] = {
373590,
},
["Passo Impetuoso"] = {
373592,
373600,
373604,
},
["[DNT] Temporal Mote Drained"] = {
373594,
},
["Infecção Definhante"] = {
373595,
396303,
396304,
396305,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Splash BIG"] = {
373598,
},
["Evocar Praialisco"] = {
373599,
},
["Trabalho Concluído"] = {
373601,
},
["Formação de Cinderlasca"] = {
373603,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Spray"] = {
373605,
},
["Kill Credit Egg [DNT]"] = {
373609,
},
["Kill Credit Egg 2 [DNT]"] = {
373610,
},
["Kill Credit Egg 3 [DNT]"] = {
373611,
},
["Kill Credit Egg 4 [DNT]"] = {
373612,
},
["Carrying Blue Egg [DNT]"] = {
373613,
},
["Lontruk Territorialista"] = {
373615,
373616,
},
["Arremetida!"] = {
373617,
},
["Cinderlasca Animada"] = {
373619,
},
["[DNT] Ping Dryad"] = {
373620,
},
["Carga Extremamente Frágil"] = {
373623,
},
["[DNT] Destroy Seeds"] = {
373626,
373673,
},
["[DNT] Seed Credit"] = {
373627,
},
["Florescido"] = {
373628,
1266247,
},
["Sopro Emprestado"] = {
373629,
},
["Punhalada"] = {
373632,
373789,
373792,
},
["Misericórdia"] = {
373633,
},
["Lança-magma Djaradin"] = {
373635,
},
["[DNT] Area Damage"] = {
373639,
},
["[DNT] Allied Murloc - Parachute Down"] = {
373640,
},
["Lontruk Pacífico"] = {
373641,
373642,
},
["Conduíte de Lava Primevo"] = {
373643,
376703,
},
["Lontruk Obediente"] = {
373644,
373645,
},
["Summon Tracks Periodic Aura"] = {
373648,
},
["Evocar Pegada"] = {
373649,
},
["Cancel Tracks Periodic Aura"] = {
373650,
},
["Stormsunder Crater Offensive Phase"] = {
373651,
},
["[DND] Storm Marker - Air - Prop Visual"] = {
373655,
},
["Decaying (DNT)"] = {
373656,
373669,
},
["Desaparecimento de Todas as Pegadas"] = {
373657,
},
["Alvo da Caçada da Face"] = {
373663,
},
["[DNT] Ping Titan Watcher Interior"] = {
373666,
397786,
},
["Cancel Ottuk auras [DNT]"] = {
373668,
},
["[DNT] Test - Upside Down Static Creature"] = {
373675,
},
["Teleporte do Acampamento Antônidas"] = {
373676,
},
["Sobrecarga Gélida"] = {
373680,
373686,
373688,
},
["[DNT]Water Elemental Beam Cosmetic"] = {
373682,
412042,
},
["Ping Battlefield Conditions [DNT]"] = {
373683,
373684,
},
["Calling the Hunting Party - Alert [DNT]"] = {
373685,
},
["[DNT] Gelikyr Overlook Water Beam"] = {
373687,
},
["[DNT] Test - Upside Down Basilisk"] = {
373689,
464088,
},
["Voo para Longe!"] = {
373690,
},
["Toque da Decomposição"] = {
373698,
373804,
},
["[DNT]9.2.5 Season 4 - Boss Tracking Aura"] = {
373701,
},
["Murloc You - 2"] = {
373706,
373708,
},
["Você Murloc"] = {
373707,
373709,
},
["Calling the Hunting Party - Quest Launch [DNT]"] = {
373711,
},
["Equipado para a Caçada"] = {
373712,
373987,
},
["Geodo Zunidor"] = {
373713,
373714,
373715,
373716,
373717,
},
["Hunt Target Health Tracker Aura"] = {
373720,
},
["Holding Hunting Horn [DNT]"] = {
373721,
},
["Cancelar Murloc Você Guardião"] = {
373723,
},
["Marca Maldita do Dragão Lich"] = {
373726,
373728,
373730,
},
["[DNT] Sefin - Murloc Cosmetic"] = {
373731,
},
["Golpe do Dragão"] = {
373733,
373735,
384978,
},
["Substituir Companheiro"] = {
373736,
},
["Spear Impact [DND]"] = {
373738,
},
["Channel: Decay Missiles (DNT)"] = {
373741,
373743,
},
["Dragonetinho Cruel"] = {
373748,
373751,
},
["Dragonriding: Anim Replacements [DNT]"] = {
373750,
},
["Phase: Blacktalons Stealthed"] = {
373752,
},
["[DNT] Bronze Dragon Transform"] = {
373754,
},
["Dragonriding: AdvFlyFlapUp (One-Shot) [DNT]"] = {
373757,
},
["DNT] RIVER RAPIDS RIDE VFX: Fish Caught Splash"] = {
373759,
},
["Teste do Caos"] = {
373764,
400885,
},
["Bolha Temporal"] = {
373773,
},
["Deadly Poison"] = {
373774,
},
["Cronoestabilização"] = {
373775,
443010,
443096,
1241269,
},
["Carrying Dolphin [DNT]"] = {
373776,
},
["Prisão de Rocha"] = {
373777,
},
["[DNT] Time Bubble Broken"] = {
373778,
},
["Start Event: Ride to Life Pools [DNT]"] = {
373779,
},
["Weakening Poison"] = {
373784,
},
["Light Handle [DND]"] = {
373787,
},
["Táxi Dragão para Campo de Batalha"] = {
373788,
},
["Punhal Usável!"] = {
373790,
},
["Common Handle [DND]"] = {
373791,
},
["Don't Shoot Me [DNT]"] = {
373794,
},
["Evocar Encontrar Rastros"] = {
373795,
},
["Reproduzir Cena: Reunião da Aliança"] = {
373796,
},
["Reproduzir Cena: Reunião da Horda"] = {
373797,
},
["Rastreador Dois"] = {
373806,
},
["Evocar Isca"] = {
373811,
},
["Lure Summon Area Trigger"] = {
373816,
},
["Trabalho Interrompido"] = {
373819,
385102,
},
["[DNT] Murloc You (H) - Idle Summon"] = {
373821,
},
["Claraboia Celestial"] = {
373822,
373836,
},
["[DNT] Murloc You (H) - Idle Summon - 2"] = {
373825,
},
["[DNT] Murloc You - Idle Summon - 4"] = {
373828,
},
["Conversation on Approach"] = {
373829,
},
["[DNT] Murloc You (A) - Idle Summon - 2"] = {
373830,
},
["[DNT] Murloc You (A) - Idle Summon"] = {
373831,
},
["Signal Flare [DNT]"] = {
373832,
},
["Chamado de Ysera"] = {
373834,
},
["Cena do Experimento de Campo da Costa de Gorlock"] = {
373837,
},
["Create Fire Pylon Area Trigger [DNT]"] = {
373838,
},
["Summon Familiar Point 1"] = {
373839,
},
["Summon Naleidea's Familiar Aura"] = {
373842,
},
["Create Large Scenario Kill Credit Area Trigger"] = {
373843,
},
["Fardo de Tyr"] = {
373846,
},
["[DND] Elementally Imbued Vision"] = {
373850,
377737,
},
["[DNT] Teleport to Gleamlet"] = {
373853,
},
["Lançamento da IA: Cauterizar"] = {
373856,
},
["Magmamute Leal"] = {
373859,
},
["Amella Carrying Red Egg [DNT]"] = {
373860,
},
["[DND] Create Area Trigger - Chilling Winds"] = {
373863,
},
["Kill Credit Egg 5 [DNT]"] = {
373864,
},
["Carregamento Temporal"] = {
373866,
374309,
386355,
},
["[DNT] Boss Health"] = {
373867,
},
["Abandonar Julgamento de Tyr"] = {
373871,
},
["Gosma Jorrante"] = {
373872,
375318,
381770,
390210,
},
["Vigilância de Tyr"] = {
373874,
373900,
374225,
},
["Cosmetic - Chains (Base -> Chest, Thinner, Straight)"] = {
373875,
},
["Julgamento de Tyr"] = {
373876,
373885,
374223,
456115,
456118,
},
["Murloc Joga Coisas"] = {
373877,
373878,
373879,
373880,
373881,
373882,
373883,
373884,
},
["[DNT] Ward"] = {
373888,
},
["[DNT] Ward Periodic"] = {
373889,
},
["[DND] Create Area Trigger - Dustcloud"] = {
373891,
},
["[DNT] Earth Props"] = {
373892,
},
["[PH] Swipe"] = {
373894,
},
["Podridão Definhante"] = {
373896,
},
["Raízes Decompostas"] = {
373897,
373899,
},
["[DNT] Ping Scaleguard"] = {
373901,
},
["Caminho Congelado"] = {
373904,
},
["Calcinação Celestial"] = {
373908,
},
["Energia Celestial"] = {
373910,
},
["[DNT] Finduin's Armor"] = {
373911,
},
["Golpe Deteriorante"] = {
373912,
373915,
373917,
},
["[DNT] Gillvanas Shoots Bow - Missile"] = {
373916,
415632,
},
["Livros em Chamas"] = {
373919,
390521,
},
["Calafrio Proliferante"] = {
373930,
},
["Estrondo Terrano"] = {
373935,
},
["Bênção de Tyr"] = {
373937,
374085,
382573,
382578,
394716,
},
["Crédito de Abate de Emboscada 1"] = {
373938,
},
["Estouro Apodrecido"] = {
373939,
373940,
373941,
454583,
},
["Totem Putrestouro"] = {
373942,
373944,
373950,
},
["Retirada com Salto"] = {
373946,
},
["Sparring Aura: Attack1H - Faster [DNT]"] = {
373948,
1216540,
1245047,
1284957,
},
["[DNT] Missile: Summon Time Motes"] = {
373949,
},
["[DNT] Summon Time Mote"] = {
373952,
},
["[DND] Warded"] = {
373953,
},
["Gerar Salamandra"] = {
373954,
},
["Evocar Salamandras"] = {
373955,
},
["[DNT] Pick Up Time Mote"] = {
373957,
},
["[DNT] Time Mote Power Bar Empty"] = {
373958,
},
["Dragonriding: AdvFlyForwardGlide [DNT]"] = {
373959,
},
["Força Decompositora"] = {
373960,
373961,
374186,
387106,
387210,
396161,
454585,
},
["[DNT] Add Aura Stacks - Time Power (AOE +1)"] = {
373962,
},
["[DNT] Add Aura Stacks - Time Power (1)"] = {
373963,
},
["[DNT] Time Power"] = {
373965,
},
["Harmonização"] = {
373966,
373969,
373970,
374174,
374180,
391298,
428540,
447482,
456491,
465424,
1235782,
},
["Brúfalo Tocado pela Tempestade"] = {
373967,
},
["Fulgor da Glória"] = {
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
},
["Estocada de Misericórdia"] = {
373978,
},
["Patuá da Graça do Ancestral"] = {
373979,
},
["Pagamento da Caçada"] = {
373981,
373982,
373983,
373984,
},
["Punhal de Mão Secundária"] = {
373986,
},
["Transformação do Modelo do Dragão"] = {
373989,
373990,
373991,
374003,
374004,
},
["[DNT] Fire Energy Controller"] = {
373997,
},
["[DNT] Earth Energy Controller"] = {
373998,
},
["[DNT] Frost Energy Controller"] = {
373999,
},
["[DNT] Storm Energy Controller"] = {
374001,
},
["Credit [ DNT]"] = {
374006,
},
["Transformação de Sabellian"] = {
374007,
374008,
374012,
374014,
374832,
398961,
398962,
405253,
},
["[DNT] Summon Spider"] = {
374010,
1285151,
1295184,
},
["Estouro Verdejante"] = {
374019,
391198,
},
["Chacina Calcinante"] = {
374022,
374023,
374024,
374025,
375452,
376972,
376973,
392149,
392150,
392152,
392192,
392871,
},
["Convo"] = {
374026,
396504,
396506,
396507,
396511,
396512,
396513,
396515,
396517,
396518,
396519,
396521,
396522,
396523,
396524,
396525,
396526,
396527,
396565,
396566,
425066,
425068,
425069,
425070,
425071,
425072,
425074,
425075,
425079,
425080,
425081,
425082,
429549,
429550,
429551,
429552,
445683,
445684,
445685,
445686,
445687,
445688,
445689,
445690,
445691,
445725,
445728,
445729,
445730,
445732,
445735,
445737,
445738,
445739,
445747,
445750,
445752,
445753,
445755,
445756,
445758,
445759,
445760,
445761,
445782,
445783,
1241537,
1241538,
1241541,
1241551,
1241554,
1241558,
1241766,
1241782,
1241789,
1241868,
1241870,
1241876,
1241879,
1241881,
1241882,
1241893,
1242529,
1242531,
1242581,
1266995,
1266998,
1268688,
1268689,
1268695,
},
["[DNT] Spawn Proto Whelp"] = {
374027,
},
["KCtP: Items Investigated [DNT]"] = {
374028,
},
["Zigue-zigue Domado"] = {
374032,
},
["Energia Terrana"] = {
374033,
397198,
397199,
},
["Zigue-zigue Lazúli"] = {
374034,
},
["Machados Meteoríticos"] = {
374036,
374038,
},
["Raiva Avassaladora"] = {
374037,
382767,
},
["Machado Meteorítico"] = {
374039,
374041,
374043,
375091,
375214,
375248,
},
["Transformação de Nozdormu"] = {
374040,
374042,
374044,
374046,
},
["[DNT] Scout 1 Kill Credit + Conversation"] = {
374047,
},
["Zigue-zigue Verdejante"] = {
374048,
},
["[DNT] Scout 2 Kill Credit + Conversation"] = {
374051,
},
["Diante do Ponto da Caçada"] = {
374054,
},
["[DNT] Summon Drake"] = {
374060,
439703,
1256012,
},
["Gerar Chefe de Coleta"] = {
374069,
},
["Terrumador Concedido"] = {
374071,
},
["[DNT] Add Aura Stacks - Time Power (10)"] = {
374077,
},
["[DNT] Ice Wyrm Avoidance Vis"] = {
374079,
},
["Ventos de Godol"] = {
374081,
},
["Generic - Quest Credit on Heal Proc 01 - Trigger Spell Aura"] = {
374083,
},
["[DNT] Deploy Instrument"] = {
374086,
},
["[DNT] Summon Instrument 1 - Enchanted Pickaxe"] = {
374089,
},
["Salamantra Ancestral"] = {
374090,
},
["Hanging [DNT]"] = {
374094,
},
["Salamantra Escamacoral"] = {
374097,
},
["Salamantra de Borrascouro"] = {
374098,
},
["Dead Centaur Investigated [DNT]"] = {
374099,
},
["Sendrax Tanks Beam [DNT]"] = {
374101,
},
["Book Toss [DNT]"] = {
374105,
},
["Channel: SitChairMed + Read (Reliquary) [DNT]"] = {
374107,
},
["[DNT] Abandon Quest 66006"] = {
374108,
},
["Poder de Thassarian"] = {
374111,
},
["Transformação de Theramus"] = {
374115,
374116,
374120,
374121,
},
["[DNT] Accept RP"] = {
374119,
374529,
},
["Channel: Inspect Artifact (Dragon Tablet) [DNT]"] = {
374127,
},
["Channel: Hold Compass + TalkQuestion (Reliquary) [DNT]"] = {
374128,
},
["Abandonar Vigilância de Tyr"] = {
374130,
},
["Abandonar Fardo de Tyr"] = {
374131,
},
["Extração da Tempestade"] = {
374132,
},
["Intuito Devastador"] = {
374134,
387464,
388680,
388684,
388685,
388707,
},
["Lesma Fumegante"] = {
374138,
},
["Vigia Vigilante"] = {
374139,
},
["Large Fire Area - Cosmetic"] = {
374141,
},
["Channel: Hold Compass + TalkQuestion (Explorer) [DNT]"] = {
374148,
},
["Channel: Read Floating Book (Reliquary) [DNT]"] = {
374151,
413975,
},
["Channel: Read Floating Book (Dragon) [DNT]"] = {
374153,
},
["Caracolack"] = {
374155,
},
["Elesmental Pegajoso"] = {
374157,
},
["Carregando Ovo Imbuído"] = {
374160,
},
["Broto de Meridiano"] = {
374161,
},
["Lesmamundo Obstinada"] = {
374162,
},
["Channel: Drink Bottle (Reliquary) [DNT]"] = {
374168,
},
["Channel: Hold Lantern (Reliquary) (Undead Female Only) [DNT]"] = {
374171,
},
["Mamute de Arrasto Concedido"] = {
374172,
},
["Chuva de Pedregulhos"] = {
374175,
},
["Drop Infused Egg [DNT]"] = {
374177,
},
["Arcane Crystal Channel [DNT]"] = {
374189,
378878,
},
["Frigideira na Cabeça"] = {
374190,
},
["Fishing (Tuskarr Pole + Highmountain Bobber) [DNT]"] = {
374191,
},
["Estocada de Zagaia"] = {
374193,
},
["Mamute Musgoso"] = {
374194,
},
["Ovo Imbuído Largado"] = {
374195,
},
["Portador da Trilha-prado"] = {
374196,
},
["Dragonriding: CustomSpell01 [DNT]"] = {
374198,
},
["Fly Kite (To Target) [DNT]"] = {
374199,
},
["Fórmula Rejuvenescedora"] = {
374203,
375852,
375881,
},
["Besta de Carga de Couro Pétreo do Explorador"] = {
374204,
},
["Fly Kite (SitGround)(To Target) [DNT]"] = {
374205,
},
["Gorloc Water Cast [DNT]"] = {
374208,
},
["Channel: Hold Jewelry Box(Dragon) + TalkQuestion [DNT]"] = {
374209,
},
["Channel: Hold Duck Plushie + TalkQuestion [DNT] (Large Races not WAI)"] = {
374210,
},
["Channel: Make Explosive Duck [DNT]"] = {
374211,
},
["[DNT] Bronze Cast Omni"] = {
374212,
375514,
441567,
},
["Channel: Hold Duck Plushie (Explosive) + TalkQuestion [DNT]"] = {
374213,
},
["Chama de Murglrn"] = {
374222,
374231,
387762,
387886,
},
["[DNT] Build boat  Kill Credit"] = {
374226,
},
["[DND] Create Area Trigger - Freezing Rain"] = {
374230,
},
["Pedra das Chamas"] = {
374232,
},
["Gelidez das Profundezas"] = {
374233,
374249,
374250,
},
["Dragonriding: AdvFlyDownStart to AdvFlyDown (5s Max) [DNT]"] = {
374234,
},
["Channel: Wind from Target  [DNT]"] = {
374242,
},
["Purificação de Tyr"] = {
374243,
},
["Arroio Apodrecido"] = {
374245,
},
["Lizi, a Andarilha Dorso-do-trovão"] = {
374247,
},
["Cosmetic - Invisibility - Naleidea Clone 1 Ready1H Breakable (Out of Combat)"] = {
374252,
374665,
},
["Cancelar Invisibilidade de Naleidea 1"] = {
374253,
},
["Enviar Evento de Jogo"] = {
374254,
},
["Summon Familiar Point 2"] = {
374256,
374674,
374814,
},
["Summon Familiar Point 3"] = {
374257,
374679,
374820,
},
["DNT] Hazard Tornado Water Splash"] = {
374260,
},
["Vínculo Profano"] = {
374261,
},
["Passochifre Inquieto"] = {
374263,
},
["Embalo Profano"] = {
374265,
},
["Febre do Ouro"] = {
374270,
},
["[DNT] Gelikyr Overlook Arcane Beam"] = {
374274,
},
["Magmamute Furioso"] = {
374275,
},
["DNT] Hazard Tornado Wind Burst"] = {
374276,
},
["Golpe da Morte Aprimorado"] = {
374277,
},
["Magmamute Renovado"] = {
374278,
},
["Cancelar Invisibilidade de Naleidea 2"] = {
374280,
},
["Cancelar Invisibilidade de Naleidea 3"] = {
374281,
},
["[DNT] Ping Ward Bunny"] = {
374282,
},
["Focalização"] = {
374283,
1223327,
1223334,
1223344,
1223647,
1232055,
1232056,
1245499,
},
["[DNT] Create Ward (Quest)"] = {
374285,
},
["Criar: Podridão Purificada"] = {
374287,
},
["Podridão Purificada"] = {
374288,
374291,
374293,
},
["O Chamado"] = {
374289,
392206,
},
["[DNT] Time Restored"] = {
374296,
},
["[DNT] Time Punch"] = {
374297,
},
["Channel: Sleep Zzz (With Aggro Change) - Submerged (Scale 2, Up 2)"] = {
374310,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 2, Up 2)"] = {
374312,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 3, Up 3)"] = {
374313,
},
["Channel: Sleep (With Aggro Change) [DNT]"] = {
374314,
374315,
474367,
1217139,
1217140,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 4, Up 3)"] = {
374316,
},
["Channel: Sleep (With Aggro Change) - WHELP [DNT]"] = {
374317,
},
["Visão do Devoto da Escama"] = {
374318,
},
["Channel: Hold Blacksmith Hammer [DNT]"] = {
374319,
},
["Quebra de Brita"] = {
374321,
},
["[DNT] Baine Blrrgfin Outfit"] = {
374328,
},
["[DNT] Kill Credit: Shikaar Provisions"] = {
374330,
},
["[DNT] Druid Transform Visual"] = {
374333,
},
["Consortium Scene Credit [DNT]"] = {
374336,
},
["Energizar Magmatusco"] = {
374338,
},
["Summon Bubbled Duckling [DNT]"] = {
374340,
374344,
},
["Bomba de Energia"] = {
374341,
374343,
374350,
374352,
454366,
},
["Superarrebatamento"] = {
374346,
},
["Labareda Renovadora"] = {
374348,
374349,
},
["Flaming Missile [DNT]"] = {
374351,
},
["Bank Scene Credit [DNT]"] = {
374353,
},
["Golpes Aquecidos"] = {
374355,
374395,
374397,
374517,
374533,
374534,
374535,
375291,
375306,
377822,
377858,
},
["Ed Test"] = {
374356,
},
["Inn Scene Credit [DNT]"] = {
374357,
},
["Brotos de Meridiano"] = {
374360,
374362,
374364,
},
["Trigger Earth Mound - Boulder"] = {
374369,
},
["Halo Perverso"] = {
374371,
374385,
},
["Hazard Whirling Updraft Visual [DNT]"] = {
374374,
},
["Assimilação"] = {
374383,
374407,
1300618,
1300686,
1300698,
},
["Juízo Final"] = {
374386,
374391,
374400,
375054,
},
["Toxina de Zapo Guloso"] = {
374389,
374405,
},
["Zapinho Tóxico"] = {
374390,
},
["Restauração do Cuidascama"] = {
374392,
},
["Pisada Elemental"] = {
374393,
382792,
},
["Cosmetic - Invisibility - Naleidea Clone 2 Ready1H Breakable (Out of Combat)"] = {
374394,
374675,
},
["Cosmetic - Invisibility - Naleidea Clone 3 Ready1H Breakable (Out of Combat)"] = {
374396,
374681,
},
["Resfriamento"] = {
374399,
394588,
394590,
394596,
398845,
420170,
},
["Do Nada, Ovelha!"] = {
374402,
384017,
384018,
},
["Oito Pernas da Fúria"] = {
374406,
},
["Trigger Earth Mound - Launch Salvo"] = {
374409,
},
["Tentáculo de Magma"] = {
374410,
},
["Exibir Área de Impacto do Pedregulho"] = {
374411,
},
["Aceite da Cripta de Gelo Pétreo"] = {
374413,
390962,
391016,
},
["[DNT] Ping Hourglass"] = {
374416,
},
["Pedregulho!"] = {
374418,
394778,
},
["Launch Boulder (At me!)"] = {
374419,
},
["Summon Boulder Bunny"] = {
374420,
},
["[DNT] Close Rift A"] = {
374422,
},
["Revolta Violenta"] = {
374430,
374431,
374432,
},
["Energizar Convergência"] = {
374433,
381578,
},
["10.0 Jewelcrafting - Recipe Template (DNT)"] = {
374436,
},
["Rubi da Rainha Esmerado"] = {
374437,
},
["Safira Mística Zen"] = {
374438,
},
["Esmeralda Vibrante Energizada"] = {
374439,
},
["Ônix Fendido do Sensei"] = {
374440,
},
["Âmbar da Eternidade Sólido"] = {
374441,
},
["Alexstraszita Esmerada"] = {
374442,
},
["Alexstraszita do Sensei"] = {
374443,
},
["Alexstraszita Radiante"] = {
374444,
},
["Alexstraszita Mortal"] = {
374445,
},
["Malygita Radiante"] = {
374446,
},
["Malygita Energizada"] = {
374447,
},
["Malygita Zen"] = {
374448,
},
["Malygita Tempestuosa"] = {
374449,
},
["Yseralda Esmerada"] = {
374450,
},
["Yseralda Afiada"] = {
374453,
},
["Yseralda Energizada"] = {
374454,
},
["Yseralda Veloz"] = {
374455,
},
["Neltharita do Sensei"] = {
374456,
},
["Neltharita Afiada"] = {
374457,
},
["Neltharita Zen"] = {
374458,
},
["Neltharita Fraturada"] = {
374459,
},
["Nozdorita Serrilhada"] = {
374460,
},
["Nozdorita Vigorosa"] = {
374461,
},
["Nozdorita Pujante"] = {
374462,
},
["Nozdorita Estável"] = {
374463,
},
["Diamante Ilimitado Inscrito"] = {
374465,
},
["Diamante Ilimitado Ferino"] = {
374467,
},
["Diamante Ilimitado Habilidoso"] = {
374468,
},
["Testar Orbe da Pedra Primeva"] = {
374469,
},
["Diamante Ilimitado Resplandecente"] = {
374470,
},
["Chão Eruptivo"] = {
374471,
374854,
},
["Armação de Medalhão em Camadas"] = {
374472,
376381,
},
["Fecho Cintilante"] = {
374475,
},
["Ampola Dracônica"] = {
374477,
},
["Lente sem Armação"] = {
374478,
},
["Pedra Lustrosa"] = {
374480,
},
["Corrente de Aterramento"] = {
374482,
374487,
441399,
},
["Areia Bisotante"] = {
374483,
},
["Boneca de Desenho"] = {
374484,
377557,
377579,
},
["Ídolo da Mãe da Vida"] = {
374486,
376642,
376837,
},
["Ídolo do Tecencantos"] = {
374488,
376640,
376836,
},
["Ídolo do Sonhador"] = {
374490,
376638,
376835,
},
["Ídolo do Guardião da Terra"] = {
374493,
376636,
376666,
},
["Pingente dos Perigos Iminentes"] = {
374494,
},
["Amuleto Adornado do Combatente Carmesim"] = {
374495,
},
["Sinete Adornado do Combatente Carmesim"] = {
374496,
},
["Sinete da Visão Titânica"] = {
374497,
},
["Ampulheta Envolta em Anéis"] = {
374498,
376300,
376308,
},
["Laço Elemental"] = {
374499,
375323,
},
["Gargantilha de Anteparo"] = {
374501,
375218,
375285,
},
["Estátua do Narcisista"] = {
374502,
376585,
},
["Entalhe Vermelho Revitalizante"] = {
374506,
376020,
},
["Estátua do Arauto de Tyr"] = {
374508,
376955,
},
["“Piñata” de Djaradin"] = {
374509,
},
["Dragonetinho Rubi Adornado"] = {
374510,
375711,
},
["Dragonetinho Esmeralda Adornado"] = {
374511,
375712,
},
["Dragonetinho Safira Adornado"] = {
374512,
375709,
},
["Start: Boat Approach RP [DNT]"] = {
374513,
374515,
383044,
383045,
},
["Dragonetinho Âmbar Adornado"] = {
374516,
375710,
},
["Prisma de Projeção"] = {
374518,
374957,
},
["Kill Credit: Shrub Pruned [DNT]"] = {
374520,
},
["Oferenda Adornada"] = {
374522,
},
["Lesão Aguilhoante"] = {
374523,
},
["Testando o Orbe da Pedra Primeva"] = {
374524,
},
["Prisma Convergente"] = {
374525,
376088,
},
["[DNT] Channel the Earth Key Cancel"] = {
374527,
},
["Bifocais para Negrito"] = {
374530,
},
["Lupa do Relicário para Canhoto"] = {
374531,
},
["Lupa de Ônix Fendido"] = {
374532,
},
["Foco Cromático"] = {
374537,
},
["Trifocais para Letras Miúdas"] = {
374538,
},
["Magnificador de Margem Magnífico"] = {
374540,
},
["Lupas de Alexstraszita"] = {
374542,
},
["Estouro de Decomposição"] = {
374544,
},
["Visão da Sonhadora"] = {
374547,
},
["Glória do Guardião"] = {
374548,
},
["Prêmio do Guarda da Terra"] = {
374549,
},
["Paciência do Vigia do Tempo"] = {
374550,
},
["Coração de Dragão Adornado"] = {
374551,
},
["Harmonia Elemental"] = {
374553,
},
["Adicionar Energização do Fogo"] = {
374559,
},
["[DNT] Cancel All Channeled Spells"] = {
374560,
},
["Reignição"] = {
374573,
},
["Maestria das Runas"] = {
374574,
374585,
},
["Raio do Orbe"] = {
374575,
374620,
391265,
391267,
394719,
394723,
394726,
395345,
395376,
},
["Spell Effect - Thunderstorm - Cosmetic"] = {
374576,
},
["Esvoaçar Evasivo"] = {
374578,
},
["Small Fire Area - Cosmetic"] = {
374580,
},
["[DNT] Bound Shader"] = {
374589,
},
["Puxar com Força"] = {
374599,
1263586,
},
["Castanha"] = {
374600,
},
["Bombardeio de Wrathion"] = {
374601,
},
["[DNT]Titan Keeper 2 Stun"] = {
374602,
},
["[DNT]Remove Keeper 2 Aura"] = {
374603,
},
["Difusor de Fumaça"] = {
374604,
},
["Permanent Feign Death (Burning)"] = {
374605,
},
["Acalmado"] = {
374607,
},
["Channel: Fire Pillar (Small) [DNT]"] = {
374611,
421221,
},
["Rajada Crescente"] = {
374616,
374617,
},
["Rompimento Tempestuoso"] = {
374621,
374622,
378859,
378860,
389870,
389873,
},
["[DNT] Channel"] = {
374626,
1317998,
},
["Prospecção: Ilhas do Dragão"] = {
374627,
},
["Bruma Congelada"] = {
374628,
},
["Criar Decalque de Tabuleta"] = {
374629,
},
["[DNT] Cross Over"] = {
374630,
},
["[DNT] Cancel All Convos"] = {
374636,
377968,
386442,
394610,
396426,
444813,
449243,
473049,
1233410,
1234089,
1238139,
1282239,
1282242,
1293566,
},
["Martelo Fulgurante"] = {
374640,
374641,
},
["Transformação do Fogo"] = {
374645,
},
["Transformação do Gelo"] = {
374646,
},
["Transformação da Terra"] = {
374648,
},
["Transformação da Tempestade"] = {
374649,
},
["Salva de Microespinhas"] = {
374650,
},
["Neve Cegante"] = {
374658,
},
["Badulaque da Revoada Dragônica Vermelha"] = {
374660,
},
["Badulaque da Revoada Dragônica Bronze"] = {
374661,
},
["Badulaque da Revoada Dragônica Verde"] = {
374662,
},
["Badulaque da Revoada Dragônica Azul"] = {
374663,
},
["Summon Familiar Point 1 Q4"] = {
374664,
},
["Badulaque da Revoada Dragônica Negra"] = {
374666,
},
["Aniquilação da Força Tempestuosa"] = {
374667,
374796,
381915,
381918,
},
["[DNT] Add to Scenario"] = {
374668,
},
["Liberdade para Zunzunar!"] = {
374670,
374671,
},
["Near the Lake [DNT]"] = {
374672,
},
["Energização do Fogo"] = {
374673,
403670,
406716,
},
["Zorig Vê a Lança"] = {
374676,
},
["Cancel Bee Release Aura [DNT]"] = {
374677,
},
["Batedora"] = {
374678,
},
["Seleção Suprema"] = {
374680,
},
["Kill Credit: Wheel [DNT]"] = {
374682,
},
["Kill Credit: Weeds 01 [DNT]"] = {
374683,
},
["Kill Credit: Banner [DNT]"] = {
374684,
},
["Kill Credit: Fallen Leaves [DNT]"] = {
374685,
},
["Kill Credit: Repair Wagon [DNT]"] = {
374686,
},
["Ruptura Sísmica"] = {
374687,
374689,
374691,
374693,
374694,
374696,
374705,
374707,
375453,
381638,
381639,
},
["Avanço da Cripta de Gelo Pétreo"] = {
374688,
},
["Abandono da Cripta de Gelo Pétreo"] = {
374690,
},
["Táxi do Santuário Sombreado para o Ramo do Anciente"] = {
374692,
},
["Táxi do Ramo do Anciente para o Santuário Sombreado"] = {
374695,
},
["Time Buddies! [DNT]"] = {
374697,
374698,
374700,
374827,
374828,
397067,
397068,
397070,
397072,
400056,
},
["Montar em Aronus"] = {
374701,
},
["Cancelar Montar em Aronus"] = {
374702,
},
["Nope! [DNT]"] = {
374703,
},
["Foco do Fogo"] = {
374704,
375055,
375056,
375558,
384019,
384047,
396332,
396445,
437458,
},
["Estouro Pirético"] = {
374706,
},
["Dragonriding: AdvFlyFlapUp [DNT]"] = {
374708,
},
["Planárvore Perdido no Tempo"] = {
374710,
},
["[DNT] Clear Fiery Focus"] = {
374712,
},
["Golpe no Coração Aprimorado"] = {
374717,
},
["Subducção Incandescente"] = {
374718,
374724,
},
["Pisada Extenuante"] = {
374720,
374727,
374729,
374731,
},
["Fortificação do Sangue"] = {
374721,
},
["On Abandon Cleanup [DNT]"] = {
374725,
},
["Evitar Estouro de Velocidade"] = {
374726,
},
["RTC: Sopro do Chifre de Dragão"] = {
374728,
},
["Bênção do Devorador da Tempestade"] = {
374730,
},
["Teia Aniquilante"] = {
374732,
},
["Pistache"] = {
374734,
},
["Ossos Reforçados"] = {
374737,
},
["Lançar Rede Grande"] = {
374738,
},
["Hunting Party 001 Aura"] = {
374740,
},
["Channel: Wind Orb (From Ground) [DNT]"] = {
374744,
},
["Fertile Soil Ping [DNT]"] = {
374746,
},
["Perseverança da Lâmina de Ébano"] = {
374747,
374748,
},
["[DNT] Net Visual"] = {
374749,
},
["On Fail, Reset Player [DNT]"] = {
374750,
},
["Espírito das Marés"] = {
374751,
},
["[DNT] Fish Caught Aura"] = {
374752,
390889,
},
["Espírito da Poeira"] = {
374755,
},
["Bronze Beam on Soil [DNT]"] = {
374757,
},
["Ice Plow Visual"] = {
374758,
},
["Summon Soil Bunny [DNT]"] = {
374760,
},
["Beaver Setup [DNT]"] = {
374764,
},
["Teleport to Black Wagon Flight [DNT]"] = {
374766,
},
["Watering Soil Bunny [DNT]"] = {
374768,
},
["Channel: Wind Pillar/Tornado [DNT]"] = {
374770,
},
["Soil Bunny Becomes Plant [DNT]"] = {
374771,
420570,
},
["Escamas Brilhantes"] = {
374778,
},
["Barreira Primeva"] = {
374779,
},
["Adicionar Energização da Tempestade"] = {
374780,
},
["Adicionar Energização do Gelo"] = {
374781,
},
["Adicionar Energização da Terra"] = {
374782,
},
["10.0 Jewelcrafting Equipped Gem Tracker (DNT)"] = {
374783,
},
["Soil Bunny Growth [DNT]"] = {
374784,
},
["Soil Bunny Grows [DNT]"] = {
374785,
},
["[DNT] Flying Deathing - Wings"] = {
374786,
},
["Red Dragonflight WQ Complete [DNT]"] = {
374787,
},
["Golpe Imbuído"] = {
374789,
375296,
375363,
},
["[DNT] Ordered Conversation Script"] = {
374791,
1255279,
1287022,
},
["First Anchor Conversation"] = {
374793,
},
["Second Anchor Conversation"] = {
374794,
},
["Third Anchor Conversation"] = {
374795,
},
["Permitir Objetivos Bônus da Caçada"] = {
374800,
},
["Kill Credit - Seeds Planted [DNT]"] = {
374801,
},
["Summon Familiar Point 1 Q5"] = {
374802,
},
["[DNT] Aggro Tarasek"] = {
374804,
},
["[DNT] Start Gleamlet Story"] = {
374807,
},
["[DNT] Start Gleamfisher Story"] = {
374808,
},
["Vórtice do Tempo"] = {
374811,
374822,
374836,
374837,
},
["[DNT] Kill Credit - Locus Found"] = {
374815,
},
["Rescue Marmoset [DNT]"] = {
374818,
},
["Chamado do Zéfiro"] = {
374823,
374852,
374853,
},
["Bombardeio Eólico"] = {
374824,
374829,
374831,
},
["Vaeros Carrying Whelp [DNT]"] = {
374830,
},
["Defeito do Georradar"] = {
374833,
},
["[DNT] Send Conditioned Event"] = {
374834,
392373,
392379,
},
["Evocar Abutre Domado"] = {
374835,
400575,
},
["Espírito Ardente"] = {
374840,
},
["[DNT] RIVER RAPIDS RIDE: Boat Animation"] = {
374848,
},
["[DND] Water Elemental Channel"] = {
374850,
},
["Summon Vulture [DNT]"] = {
374851,
},
["[DNT] Grove Defense Conversation"] = {
374857,
},
["[DNT]Titan Lightball Deactivated Aura"] = {
374858,
},
["Deslocamento Primevo"] = {
374861,
},
["Investida de Força Tempestuosa"] = {
374863,
374890,
},
["Fratura Primeva"] = {
374864,
410018,
},
["Reiniciar Jogador"] = {
374866,
},
["Ride with Gerithus Cover Spell [DNT]"] = {
374867,
385319,
},
["Evocar Veículo de Gerithus"] = {
374869,
385318,
},
["Forçar Lançamento de Controlador de Represa de Castores"] = {
374870,
},
["Skip Race Quest [dnt]"] = {
374871,
374904,
374905,
374910,
},
["[DND] Summon Mini-Boss Water 01"] = {
374877,
},
["[DND] Summon Mini-Boss Earth 01"] = {
374878,
},
["[DND] Summon Mini-Boss Fire 01"] = {
374879,
},
["[DND] Summon Mini-Boss Branching"] = {
374880,
},
["Dominância das Chamas"] = {
374881,
396056,
396062,
396105,
396106,
},
["Projétil do Castor"] = {
374882,
},
["Espírito da Ventania"] = {
374883,
},
["Pimpão"] = {
374887,
},
["Bigodruks"] = {
374889,
},
["Evocar Veículo de Merithra"] = {
374891,
},
["Posses Mais Valiosas"] = {
374893,
},
["Xodó"] = {
374895,
},
["Intervalo 01"] = {
374897,
},
["[DNT] AI Cast"] = {
374899,
403885,
403892,
403901,
403904,
404704,
422991,
450367,
474495,
1235046,
},
["Microexplosão"] = {
374900,
374911,
388782,
},
["[DNT]Reactivate Titan Lightball"] = {
374903,
},
["Dominância Terrana"] = {
374917,
396067,
396068,
396085,
396098,
},
["Dominância da Tempestade"] = {
374918,
396076,
396077,
396111,
396113,
},
["[DNT] Kill Credit: Totem Placed"] = {
374919,
},
["[DNT] Return Artifact"] = {
374920,
},
["Puxar Arpão"] = {
374924,
1263604,
},
["Definir Mapa da Pedra-chave: Docas de Ferro"] = {
374925,
},
["Definir Mapa da Pedra-chave: Central do Carrilcruel"] = {
374926,
},
["Paredão de Chamas"] = {
374927,
},
["Comprimento da Corda de Arpão"] = {
374928,
1263677,
},
["Encarnação Fulgurante"] = {
374929,
374930,
374931,
427948,
427957,
427960,
},
["Exclusão da Encarnação Flamejante"] = {
374932,
},
["Encarnação Congelada"] = {
374933,
374934,
374935,
},
["Exclusão de Encarnação Congelada"] = {
374936,
},
["Encarnação Tectônica"] = {
374937,
374938,
374939,
},
["Exclusão de Encarnação Tectônica"] = {
374940,
},
["Encarnação Trovejante"] = {
374941,
374942,
374943,
},
["Exclusão de Encarnação Trovejante"] = {
374944,
},
["Ganhos Primevos"] = {
374945,
395009,
},
["Adições de Intervalos Eliminadas"] = {
374946,
374947,
},
["Mover para o Centro"] = {
374948,
423676,
1227640,
1227963,
},
["Intervalo 02"] = {
374949,
},
["[DNT] Summon Scaleguard"] = {
374950,
397745,
},
["Revanche dos Peixes"] = {
374952,
1219391,
1219398,
},
["Egg Wagon Encounter 01 Completed [DNT]"] = {
374955,
},
["Egg Wagon Encounter 02 Completed [DNT]"] = {
374956,
},
["Escudo de Sabellian"] = {
374958,
},
["Projeção Prismática"] = {
374959,
},
["Channel: Wind to Target (Orb) [DNT]"] = {
374960,
},
["[DNT] Dummy Dest Select"] = {
374964,
408076,
},
["Channel: Wind Orb Move to Target [DNT]"] = {
374965,
},
["Fuga dos Peixes"] = {
374967,
386349,
},
["Espiral do Tempo"] = {
374968,
375226,
375229,
375230,
375234,
375238,
375240,
375252,
375253,
375254,
375255,
375256,
375257,
375258,
},
["Tempestade Forjada"] = {
374969,
375209,
375211,
375212,
375213,
375241,
375243,
375244,
375957,
375958,
377994,
377995,
381698,
},
["[DNT] Periodic Summon Attackers"] = {
374972,
374973,
374974,
374976,
},
["Hunting Party 001 Phase Aura"] = {
374975,
},
["[DNT]Titan Ward Ball Kill Credit 1"] = {
374978,
},
["[DNT] Ohn'ahra Ritual"] = {
374984,
374987,
374988,
374995,
374996,
},
["Channel: Wind to Target (Chest to Chest) [DNT]"] = {
374985,
},
["Trava Temporal Bronze"] = {
374990,
375012,
},
["[DNT] Q2ABC Accept Conversation"] = {
374992,
429800,
},
["Fúria da Forja"] = {
374993,
376043,
376089,
376090,
376124,
376125,
376157,
},
["Retrocesso de Bronze"] = {
374994,
375585,
},
["Impaled Furbolg Visual (DNT)"] = {
374997,
},
["Senhor Fofucho"] = {
374998,
},
["[DNT] Trigger Seshteng Clone"] = {
374999,
},
["Arcane Tome Trigger"] = {
375000,
},
["Arcane Protector Knockback [DNT]"] = {
375004,
},
["[DNT] Hold Fish Bag"] = {
375006,
},
["[DNT] Energy Controller"] = {
375013,
376225,
387658,
420044,
421449,
436590,
442516,
471505,
474349,
1217202,
1219441,
1225414,
1239034,
1246122,
1257203,
1257511,
1257527,
1290425,
},
["Channel: Earthquake Punch [DNT]"] = {
375014,
},
["Caminho dos Raios"] = {
375016,
375018,
375020,
375022,
379050,
},
["Soco Terremoto"] = {
375017,
},
["Chão Estremecente"] = {
375021,
376267,
376268,
378028,
378037,
},
["Jeweler's Specs T2 Test"] = {
375023,
},
["Permanent Feign Death (Impaled)"] = {
375026,
},
["Summon: Egg Wagon [DNT]"] = {
375028,
},
["Channel: Earthquake Tremors [DNT]"] = {
375029,
},
["[DNT] Absorbing Boon"] = {
375030,
},
["Summon Random Gem (DNT)"] = {
375031,
},
["Ataque de Kurog"] = {
375032,
},
["Escolta de Carroça"] = {
375034,
},
["Chama Espectral"] = {
375035,
},
["Tomo Atormentado"] = {
375036,
},
["[DNT] Imbu Headdress"] = {
375037,
},
["Make Sabellian Guardian Cast Shield [DNT]"] = {
375038,
},
["Dragon Shovel Long [DNT]"] = {
375039,
},
["Make Sabellian Guardian Stop Shield [DNT]"] = {
375040,
},
["Dragonspawn Herbalism Straw Hat [DNT]"] = {
375042,
381260,
},
["Rosana"] = {
375043,
},
["Bumbo"] = {
375045,
},
["Mamurelo"] = {
375047,
},
["Com defeito"] = {
375048,
},
["End Event [DNT]"] = {
375062,
392062,
},
["Óculos Escuros de \"Vidrilho\""] = {
375063,
},
["Arremesso de Magma"] = {
375064,
375067,
375068,
375071,
384250,
384253,
},
["Tuskarr Carry Wood [DNT]"] = {
375070,
},
["[DNT]Water Elemental Beam"] = {
375073,
},
["Progresso Pequeno da Caçada de Centauro"] = {
375077,
},
["Chave da Barreira do Cofre"] = {
375078,
},
["Fúria Rodopiante"] = {
375079,
375080,
},
["[DNT]Water Elemental Area Trigger Visuals"] = {
375081,
},
["Aranita"] = {
375083,
452226,
},
["Asa dos Desejos de Fênix"] = {
375084,
},
["Asagris"] = {
375085,
},
["Federico"] = {
375089,
},
["Iggy"] = {
375090,
408961,
},
["Cosmetic - Love - Mini Heart"] = {
375093,
1304236,
},
["Besta Ornada com Ossos"] = {
375102,
},
["Botas de Couro do Pioneiro"] = {
375103,
},
["Munhequeiras de Couro do Pioneiro"] = {
375104,
},
["Túnica de Couro do Pioneiro"] = {
375105,
},
["Botas de Escama do Abre-trilhas"] = {
375106,
},
["Braçadeiras de Escama do Abre-trilhas"] = {
375107,
},
["Colete de Escama do Abre-trilhas"] = {
375108,
},
["Peito d'Armas da Vida"] = {
375109,
},
["Botas da Vida"] = {
375110,
},
["Luvas da Vida"] = {
375111,
},
["Casquete da Vida"] = {
375112,
},
["Calçotes da Vida"] = {
375113,
},
["Ombreiras da Vida"] = {
375114,
},
["Cinto da Vida"] = {
375115,
},
["Braceletes da Vida"] = {
375116,
},
["Malha de Anéis Flamígera"] = {
375117,
},
["Botinas Flamígeras"] = {
375118,
},
["Protetores de Mão Flamígeros"] = {
375119,
},
["Capacete Flamígero"] = {
375120,
},
["Guarda-pernas Flamígero"] = {
375121,
},
["Espaldares Flamígeros"] = {
375122,
},
["Corrente Flamígera"] = {
375123,
},
["Manilhas Flamígeras"] = {
375124,
},
["Arco dos Caçadores de Dragões"] = {
375125,
},
["Máscara Resiliente do Combatente Carmesim"] = {
375126,
},
["Peito d'Armas Resiliente do Combatente Carmesim"] = {
375127,
},
["Calçotes Resilientes do Combatente Carmesim"] = {
375128,
},
["Ombreiras Resilientes do Combatente Carmesim"] = {
375129,
},
["Luvas Resilientes do Combatente Carmesim"] = {
375130,
},
["Botas Resilientes do Combatente Carmesim"] = {
375131,
},
["Munhecas Resilientes do Combatente Carmesim"] = {
375132,
},
["Cinto Resiliente do Combatente Carmesim"] = {
375133,
},
["Capucho Adamantino do Combatente Carmesim"] = {
375134,
},
["Malha de Anéis Adamantina do Combatente Carmesim"] = {
375135,
},
["Perneiras Adamantinas do Combatente Carmesim"] = {
375136,
},
["Palas Adamantinas do Combatente Carmesim"] = {
375137,
},
["Manoplas Adamantinas do Combatente Carmesim"] = {
375138,
},
["Botinas Adamantinas do Combatente Carmesim"] = {
375139,
},
["Manilhas Adamantinas do Combatente Carmesim"] = {
375140,
},
["Cinturão Adamantino do Combatente Carmesim"] = {
375141,
},
["Botas de Expulsão Viscosa"] = {
375142,
},
["Palmilhas de Espinhos Tóxicos"] = {
375143,
},
["Casaco de Pele do Coração Quentinho Aliado"] = {
375144,
},
["Munhecas do Espírito Antigo"] = {
375145,
},
["Fazedores de Bolas de Neve"] = {
375146,
},
["Cordão de Badulaques Espirituais"] = {
375147,
},
["Capuz do Espírito em Fúria"] = {
375148,
},
["Palmilhas da Reparação em Fúria"] = {
375149,
},
["Pisoteadores Encharcados de Peçonha"] = {
375150,
},
["Botinas de Granizo Ácido"] = {
375151,
},
["Laço do Espírito do Vento"] = {
375152,
},
["Gotejador de Orvalho do Ancestral"] = {
375153,
},
["Guantes com Rédeas Escamadas"] = {
375154,
},
["Botas do Indulto em Fúria"] = {
375155,
},
["Protetor de Elmo Encadeado em Fúria"] = {
375156,
},
["Guarda-pernas de Sansok Khan Aliados"] = {
375157,
},
["Adornos de Presa"] = {
375159,
377708,
},
["Remendo de Armadura Toxificado"] = {
375160,
},
["Kit de Armadura Feroz"] = {
375162,
},
["Kit de Armadura Reforçada"] = {
375164,
},
["Tambores de Couro"] = {
375168,
},
["Tenda de Gnoll"] = {
375171,
},
["Pufe Morsano"] = {
375172,
376751,
},
["Pelego Crostapétrea"] = {
375173,
},
["Pelego Agitalodo"] = {
375174,
},
["Pelego em Fúria"] = {
375176,
},
["Escamas Terrabrilho"] = {
375178,
},
["Escamas Queimafrio"] = {
375179,
},
["Escamas em Fúria"] = {
375180,
},
["Cesto de Flores"] = {
375181,
},
["Mochila Durável"] = {
375182,
},
["Casquete do Esfolador"] = {
375183,
1237569,
},
["Mantel do Joalheiro"] = {
375184,
},
["Luvas Protetoras"] = {
375185,
},
["Guarda-pó Resiliente"] = {
375186,
},
["Avental de Ferreiro"] = {
375187,
},
["Chapéu de Alquimista"] = {
375188,
},
["Bolsa Floral Luxuosa"] = {
375189,
},
["Mochila Reforçada"] = {
375190,
},
["Casquete do Esfolador Perito"] = {
375191,
},
["Murça Resplandecente"] = {
375192,
},
["Luvas à Prova de Choque"] = {
375193,
},
["Guarda-pó Magistral"] = {
375194,
},
["Avental à Prova de Chamas"] = {
375195,
},
["Chapéu do Alquimista Perito"] = {
375196,
},
["Capucho Fulgurante"] = {
375197,
377075,
377079,
381424,
},
["Tomo do Fenecimento por Podridão"] = {
375199,
},
["[DNT] Fish Storytime Choice"] = {
375203,
},
["[DNT]Transform Water Elementals"] = {
375206,
},
["Elemental Stomp - Jump Land"] = {
375207,
382806,
},
["Proteção do Arremesso de Magma"] = {
375210,
},
["Harpia Guinchalada"] = {
375216,
},
["[DNT]Water Walk Draenor Water Elementals"] = {
375217,
},
["Ataque de Nokhid"] = {
375221,
},
["Pétala"] = {
375223,
},
["[DNT]Corrupted Springwater Death"] = {
375224,
},
["Send Event Credit Large"] = {
375225,
},
["[DND] Earth Elemental Channel"] = {
375231,
},
["Elementos Dormentes"] = {
375233,
},
["Salamantra Perdida no Tempo"] = {
375235,
},
["[DNT] Close Rift"] = {
375239,
435396,
},
["Salamantra Rosa"] = {
375242,
},
["Vendomática 6.0"] = {
375246,
},
["Essência da Decomposição"] = {
375259,
},
["Materialização das Chamas"] = {
375265,
},
["Piloto"] = {
375266,
},
["Polimento do Guarda do Santuário Rubi"] = {
375269,
},
["Send Event - Bait"] = {
375271,
},
["Polished! [DNT]"] = {
375277,
425224,
},
["Disparos de Canhão Calcinantes"] = {
375279,
375280,
375281,
375282,
375283,
},
["Matar Cordeiro Perdido"] = {
375284,
},
["Disparo de Canhão Calcinante"] = {
375286,
},
["Fireball (TEST) - ML"] = {
375287,
},
["[DNT]Water Elemental Beam Aura Cancel"] = {
375288,
},
["Gume Entalhado"] = {
375289,
375293,
},
["[DNT] Summon Deep Wyrm"] = {
375294,
},
["Frasco d'Água"] = {
375295,
},
["Conjunto de Asa Garranegra"] = {
375298,
},
["Corrente do Cofre do Guardião da Terra"] = {
375300,
375301,
375304,
375305,
376895,
393152,
},
["Sopro Lufante"] = {
375303,
375307,
375348,
375349,
376580,
377179,
377180,
384997,
},
["[DNT] Ping RP"] = {
375308,
375862,
},
["Adenzinho"] = {
375312,
},
["Fishing (Mechagon Pole + Azsuna Bobber) [DNT]"] = {
375314,
},
["[DNT] On Abandon, Reset"] = {
375315,
375334,
1220792,
},
["Quack-E"] = {
375321,
382332,
},
["[DNT] Burst!"] = {
375325,
},
["Cofre do Guardião da Terra"] = {
375326,
393221,
393252,
},
["Sopro Tectônico"] = {
375327,
375341,
376677,
},
["[DNT] Empty Energy"] = {
375328,
},
["Canalização de Vento"] = {
375329,
},
["Laço Elemental - Chama Potencializada"] = {
375335,
},
["Patinho Perdido"] = {
375336,
},
["[DNT] Ping Rymek"] = {
375340,
},
["Laço Elemental -Ar Potencializado"] = {
375342,
},
["Laço Elemental - Gelo Potencializado"] = {
375343,
},
["Pato Viridente"] = {
375344,
},
["Laço Elemental - Terra Potencializada"] = {
375345,
},
["Sopro Oceânico"] = {
375351,
375353,
376670,
456135,
456136,
},
["[DNT] Kill the Wind"] = {
375354,
},
["Pato Perdido no Tempo"] = {
375355,
},
["Pedra de Regresso do Andarilho do Tempo"] = {
375357,
},
["[DNT] Generic Sound Squisher - Creature Crusher"] = {
375362,
},
["[DNT] Generic Sound Squisher - Waterfall Silencer"] = {
375364,
},
["Regênese"] = {
375365,
383191,
},
["[DNT] Instant Transform"] = {
375367,
},
["Cosmetic - Invisibility - Naleidea Clone 4 Ready1H Breakable (Out of Combat)"] = {
375368,
},
["Anel dos Sentimentos Maravilhoso"] = {
375369,
},
["Move On [DNT]"] = {
375371,
},
["Runa do Trovão"] = {
375373,
},
["Saudade de Casa"] = {
375374,
},
["Ativar Runas"] = {
375375,
},
["Ajudante Cascudinho"] = {
375378,
},
["Fumaça da Carvão"] = {
375380,
},
["Kit Médico"] = {
375381,
},
["Kill credit: Ch 03 - 06 -  Funeral Offering"] = {
375382,
},
["[DNT] Ping Murloc"] = {
375383,
},
["[DNT] Hourglass Beam"] = {
375386,
},
["Lança Xistosa"] = {
375387,
},
["Fluxo Pulsante"] = {
375388,
375389,
},
["Arrancando Plantas"] = {
375390,
375531,
375532,
415165,
452941,
462611,
},
["Que Caia a Neve"] = {
375391,
},
["Pulling Weeds [DNT]"] = {
375392,
415162,
453418,
1270896,
},
["Coração do Fogo Inextinguível"] = {
375393,
},
["Maravilhosamente Inativo"] = {
375394,
},
["Centelha do Fogo Inextinguível"] = {
375395,
375396,
},
["Rearmamento Apressado"] = {
375398,
},
["Destemido:"] = {
375399,
},
["[DNT] - Invisible Suicide - Part 1"] = {
375400,
},
["Aventureiro"] = {
375402,
},
["Alvoroço Furioso"] = {
375403,
},
["Look for Things [DNT]"] = {
375404,
},
["[DNT] - Invisible Suicide - Part 2"] = {
375405,
},
["Baluarte Obsidiano"] = {
375406,
},
["Aprontar Defesa"] = {
375407,
},
["[DNT] Summon Ysera"] = {
375410,
},
["Aninhador Penapreta"] = {
375413,
},
["Redemoinho d'Água"] = {
375414,
},
["10.0 Thaldraszus - Main - Ch05 - Race - Speed bump LARGER - KRB"] = {
375415,
},
["Triturador"] = {
375420,
},
["Runa Gélida"] = {
375421,
},
["Garra Tempestuosa"] = {
375423,
},
["[DNT] Spawn Lasher"] = {
375425,
},
["Sopro da Vida"] = {
375426,
375427,
375523,
375743,
386927,
},
["Despertar as Chamas"] = {
375428,
375429,
376922,
384118,
},
["Evocar Estoca Chiasquema"] = {
375440,
375442,
},
["Golpe Fustigante"] = {
375443,
},
["Martelo Coberto de Magma"] = {
375444,
},
["Plumaluz"] = {
375448,
},
["Evocar Mirábola Giratreco"] = {
375454,
375456,
},
["Descontrole Gélido"] = {
375457,
375458,
},
["Magma Viscoso"] = {
375460,
},
["zOld - [PH] White Woodpecker (REUSE)"] = {
375464,
},
["Oferenda de Sansok"] = {
375466,
},
["Oferenda de Khanam Matra"] = {
375470,
},
["Glóbulo de Magma"] = {
375471,
375483,
375489,
},
["Oferenda de Tigari"] = {
375472,
},
["Dente-de-lenha Nado-costas"] = {
375473,
},
["Flamalesta Cauterizante"] = {
375485,
375487,
},
["Portal de Bronze"] = {
375488,
},
["Somnius"] = {
375496,
414994,
},
["Ventos Encantados"] = {
375497,
},
["Dentola"] = {
375499,
},
["Sentinela das Chamas"] = {
375503,
375575,
375578,
},
["Chamar Tempestinha"] = {
375504,
},
["[DND] Create Area Trigger - Fire in the skies"] = {
375505,
},
["Rugido Eufórico"] = {
375507,
375508,
},
["Jubah"] = {
375511,
},
["Evocar Soneca"] = {
375512,
376779,
},
["Evocar Rabugem Chavenigma"] = {
375513,
376026,
},
["Evocar Maluc Suturagulha"] = {
375515,
375516,
},
["Voo Estendido"] = {
375517,
},
["Kill Credit: Weeds 02 [DNT]"] = {
375518,
},
["Kill Credit: Weeds 03 [DNT]"] = {
375519,
},
["Magia Inata"] = {
375520,
},
["[DNT] Ping Dragons"] = {
375526,
},
["Forja das Montanhas"] = {
375528,
},
["[DNT]Primalist Water Sphere FX"] = {
375530,
},
["Speed 1 [DNT]"] = {
375533,
},
["Patos"] = {
375536,
},
["[DNT] Channel: Water to Target"] = {
375540,
},
["Resistência Inerente"] = {
375544,
387227,
},
["Speed 2 [DNT]"] = {
375545,
},
["Speed 3 [DNT]"] = {
375546,
},
["Speed 4 [DNT]"] = {
375548,
},
["[DNT]Bunny Dummy Cave Aura"] = {
375552,
},
["Juberílio"] = {
375553,
},
["Totem da Tempestade de Vento"] = {
375555,
375559,
375571,
},
["Crescimento Viçoso"] = {
375561,
},
["Impaled by Djaradin Spear [DNT]"] = {
375563,
},
["Blade of the Storm-Eater Visual"] = {
375564,
},
["[DNT]Water Pylon Interact Spell"] = {
375566,
},
["Potro Vorquim Perdido no Tempo"] = {
375567,
},
["Lançar Ancinho"] = {
375570,
},
["Toda lisa!"] = {
375572,
},
["Focos da Vida"] = {
375574,
},
["Vapor Fervente"] = {
375579,
},
["Colisão do Zéfiro"] = {
375580,
376099,
376106,
376107,
376109,
376111,
376114,
389790,
390136,
},
["Portal Infinito"] = {
375584,
375588,
1233091,
1233092,
1256360,
},
["Dragonriding: AdvFlyLeft [DNT]"] = {
375586,
},
["Proteção Vaporosa"] = {
375587,
375594,
},
["[DNT] Rescuing Lukh"] = {
375589,
},
["Chão de Lava"] = {
375590,
375592,
375612,
452475,
452476,
462441,
},
["Estouro de Brotico"] = {
375591,
},
["[DNT]Cancel Carrying Aura"] = {
375595,
},
["Crescimento Errático"] = {
375596,
375602,
375606,
},
["Nevasca Pesada"] = {
375599,
375621,
376671,
},
["Collibrius"] = {
375600,
414979,
},
["Farpa"] = {
375605,
383455,
394000,
408551,
439341,
},
["Magia Azul Fervilhante"] = {
375607,
},
["Evocar Chão de Lava"] = {
375611,
445905,
},
["Foco Congelado"] = {
375617,
},
["Carga Ionizadora"] = {
375620,
375630,
375631,
375634,
375637,
},
["Egg Wagon Dies [DNT]"] = {
375623,
},
["Gain Egg Wagon Death Area Trigger [DNT]"] = {
375624,
},
["Orbes Flamejantes"] = {
375632,
410542,
429875,
},
["[PH] Orb Spell"] = {
375635,
375640,
375641,
375643,
},
["Egg Wagon Death Ping [DNT]"] = {
375639,
},
["Kobaldt"] = {
375642,
},
["[PH] Brown Flowered Porcupine"] = {
375644,
},
["Areias Pairantes"] = {
375646,
},
["Erupção Selvagem"] = {
375647,
375650,
375652,
412413,
412417,
412419,
},
["Areias Potencializadoras"] = {
375648,
375651,
},
["Solo Imbuído"] = {
375649,
},
["Flying Creatures: FlySitGroundDown  [DNT]"] = {
375658,
},
["On Start [DNT]"] = {
375661,
395850,
},
["Egg Wagon Death Insurance Ping [DNT]"] = {
375662,
},
["Dragonriding: Settle (One-Shot) [DNT]"] = {
375663,
},
["[DNT] Ezrigeth Personal Phase"] = {
375665,
},
["Dragonriding : FlyToGroundSettle [DNT]"] = {
375666,
},
["Gnoll 01 Hit [DNT]"] = {
375667,
},
["Gnoll 02 Hit [DNT]"] = {
375668,
},
["[DND] Create Area Trigger - Turret"] = {
375669,
},
["Grilhão de Gelo"] = {
375671,
},
["Gnoll 03 Hit [DNT]"] = {
375673,
},
["Sneaky Phial Duration Enforcer (DNT)"] = {
375674,
},
["[DNT] Cancel Personal Phase"] = {
375675,
},
["Mandar Familiar"] = {
375676,
},
["On Ready[DNT]"] = {
375677,
},
["Remove all Debuffs [DNT]"] = {
375678,
},
["Read Magical Tome(01) (ChannelDirected) [DNT]"] = {
375679,
},
["Aplicar Jarro de Temperos"] = {
375680,
375681,
375723,
},
["Explorers Wagon Loaded with Dragon Crate [DNT]"] = {
375682,
},
["Tempestade Imponente"] = {
375683,
388650,
},
["Magia Calcinante"] = {
375684,
},
["Generic Cast Bronze Magic[DNT]"] = {
375688,
434527,
},
["Event Conversation"] = {
375692,
375693,
375741,
375745,
376916,
376919,
376985,
376986,
},
["Selvageria da Tempestade"] = {
375694,
},
["[DNT] Lukh visibility"] = {
375695,
},
["Player Condition Test Aura [DNT]"] = {
375696,
},
["[DND] Fire Elemental Channel"] = {
375697,
},
["Ventos Calcinantes"] = {
375703,
},
["Kurog Evoca a Tempestade"] = {
375704,
},
["Spyragos"] = {
375707,
},
["Tempestinha Primevo"] = {
375713,
},
["Battlefield - While Running In [DNT]"] = {
375720,
},
["Estouro de Essência Lazúli"] = {
375721,
},
["Ciclone Enraivecido"] = {
375730,
375752,
375770,
376176,
},
["Refinar Pelegos |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
375731,
},
["Ritual de Estase"] = {
375732,
375738,
},
["Lança Abençoada pelo Vento"] = {
375734,
},
["[DNT] Create Healing Trigger"] = {
375735,
},
["[DNT] Create Debuff Trigger"] = {
375737,
},
["(Cosmetic) Blazing Hammer"] = {
375739,
375742,
},
["[DNT] Breath of Life"] = {
375744,
},
["[DNT] Summon Healing Bunny"] = {
375746,
},
["(Cosmetic) Might of the Forge"] = {
375747,
375755,
},
["Vapores do Caldeirão"] = {
375753,
391427,
},
["Armadilha de Mamute"] = {
375754,
375803,
},
["Amplitude da Eternidade"] = {
375757,
},
["[DNT] Summon Debuff Bunny"] = {
375758,
},
["Martelo de Madeira Gnoll"] = {
375759,
},
["[DNT] Breath of Death"] = {
375760,
},
["[DNT] Periodic Breath of Life"] = {
375761,
},
["[DNT] Periodic Breath of Death"] = {
375762,
},
["Refinar Pelegos |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
375763,
},
["Aplicar Cesto de Temperos"] = {
375764,
375765,
375766,
},
["Aplicar Caldeirão de Temperos"] = {
375769,
375771,
375774,
},
["Isca de Cavala de Bojo Escamoso"] = {
375773,
375779,
},
["[DNT] Strafe Test"] = {
375775,
},
["Causalidade"] = {
375777,
},
["Isca de Piranha de Mil-mordidas"] = {
375781,
375782,
},
["Isca de Cabeça de Dragão Temporal"] = {
375784,
375786,
},
["Isca de Peixe-espinho Cerúleo"] = {
375785,
375787,
},
["Conversation: Left A [DNT]"] = {
375788,
},
["Conversation: Left B [DNT]"] = {
375790,
},
["Despawn Summons - quest abandon spell [DNT]"] = {
375791,
},
["Presença Trovejante"] = {
375792,
396232,
396233,
},
["Essência Arenosa"] = {
375793,
},
["Tônico Shikaar"] = {
375794,
},
["Patuá de Pena de Águia"] = {
375795,
},
["Animosidade"] = {
375797,
},
["Conversation: Right [DNT]"] = {
375800,
},
["Channel: Carry Raw Meat [DNT]"] = {
375804,
408191,
},
["Cosmetic Timer Overhead"] = {
375807,
},
["Channel: Carry Cooked Meat [DNT]"] = {
375808,
424013,
},
["Voto da Guarda-prole"] = {
375809,
396175,
396177,
},
["Channel: Carry Dead Drakonid [DNT]"] = {
375811,
},
["[DNT] Summon tuskarr Warrior"] = {
375814,
},
["Ameaça Draconiana"] = {
375815,
},
["[DNT] Summon Tuskarr Warrior"] = {
375816,
},
["Transporte de Ferido"] = {
375817,
},
["[DNT] Channel: Water Orb"] = {
375818,
},
["Conversation: Wrathion Leaves [DNT]"] = {
375822,
},
["Guarda-prole"] = {
375823,
376733,
376995,
381429,
381431,
398953,
398975,
398976,
399976,
399977,
399978,
399989,
399992,
399994,
399995,
399996,
399997,
399998,
399999,
400001,
400002,
400003,
400005,
400041,
400042,
400044,
400045,
400211,
400212,
400213,
400214,
400216,
400545,
},
["Presença Estilhaçante"] = {
375824,
396220,
396222,
},
["Presença Congelante"] = {
375825,
396207,
396212,
},
["Djaradin Execute [DNT]"] = {
375826,
},
["Presença Pustulante"] = {
375828,
396197,
396201,
},
["Raiva da Vigia da Ninhada"] = {
375829,
},
["Emergência Eruptiva"] = {
375830,
375847,
375848,
375850,
375851,
},
["Grande Cajado da Guarda-prole"] = {
375832,
375834,
375842,
375843,
375946,
379416,
380175,
380178,
380488,
381354,
392310,
},
["Carry Black Dragon Eggs [DNT]"] = {
375833,
},
["Execute Flavor Trigger [DNT]"] = {
375836,
},
["Virulência"] = {
375838,
375840,
375841,
1297707,
1299899,
1300089,
1312189,
},
["Lápis Cristalino"] = {
375845,
},
["[DNT]Mara Channel"] = {
375849,
},
["Channel: Carry Dragon Crystal [DNT]"] = {
375853,
},
["[DNT] Throw Chakram"] = {
375854,
},
["Pote de Insetos de Keshki"] = {
375855,
},
["[DNT] Conjure Sun Orb"] = {
375856,
},
["Channel: Throw Dragon Crystal [DNT]"] = {
375857,
},
["Kill Credit: Weapons [DNT]"] = {
375859,
},
["[DNT] Channel: Earth (ChannelCastOmni)"] = {
375861,
},
["Grande Cajado da Concentração"] = {
375863,
381447,
1226487,
},
["Start RP [DNT]"] = {
375866,
399050,
403718,
418768,
422482,
422496,
423893,
},
["Garrapétreas Mortais"] = {
375870,
378783,
378784,
380180,
},
["Fúria da Guarda-prole"] = {
375879,
},
["[DNT] Generic Sound Squisher - Wind Silencer"] = {
375880,
},
["Ira do Grande Cajado"] = {
375882,
375883,
375889,
390710,
398443,
},
["Plantar Estandarte (Lançamento)"] = {
375885,
},
["Intuição Sombria"] = {
375888,
375981,
1287613,
},
["[DNT] Throw Meat"] = {
375895,
375897,
},
["[DNT]Cancel Mara's Beam"] = {
375896,
},
["Jorro de Fogo"] = {
375898,
375899,
375934,
376248,
378130,
378131,
378132,
},
["Salvar GUID do Cenário"] = {
375906,
},
["Trovejamento"] = {
375907,
375908,
375909,
395250,
395253,
},
["Mapa do Tesouro: Costa Desperta"] = {
375918,
},
["Mapa do Tesouro: Thaldraszus"] = {
375920,
387040,
},
["Montaria da Kozinha"] = {
375921,
},
["Removing Egg [DNT]"] = {
375925,
},
["Mapa do Tesouro: Vasta Lazúli"] = {
375926,
},
["Encolhimento Oculto"] = {
375930,
412585,
412586,
},
["Feromônios Engarrafados"] = {
375935,
383128,
},
["[DNT] Channel Water: Pylon"] = {
375940,
},
["Channel: Lava Beam [DNT]"] = {
375941,
},
["Investida com Cabeçada"] = {
375944,
375945,
},
["Surto Glacial"] = {
375951,
375952,
375954,
386559,
386562,
386612,
395426,
454668,
454671,
},
["Torreta de Fogo"] = {
375959,
375975,
375977,
},
["Lava Trail [DNT]"] = {
375960,
},
["Vinheta de Dente-de-sabre"] = {
375966,
},
["Vinheta de Passochifre"] = {
375980,
},
["[DNT]Visual"] = {
375987,
1264324,
},
["Chamar Merithra"] = {
375992,
376006,
376011,
},
["Sementes Encantadas"] = {
375993,
376004,
376005,
376007,
376010,
376012,
},
["Aterrorizar Menor"] = {
375997,
375998,
},
["Frenesi Inferior"] = {
375999,
376000,
},
["[DNT] Kill Credit (Eager)"] = {
376001,
},
["Reanimar Companheiro"] = {
376002,
},
["Totem Binding Eagle [DNT]"] = {
376009,
},
["Incubação Rápida"] = {
376016,
376073,
376074,
376077,
376160,
376198,
376214,
376255,
376256,
376592,
376599,
380181,
},
["[DNT] Boss Ward - Apply Max Stacks"] = {
376017,
},
["Evocar Khanam Matra"] = {
376018,
376019,
376294,
390809,
390811,
},
["End RTC: Ruby Oathstone [DNT]"] = {
376021,
},
["Start RTC: Raszageth Arrival [DNT]"] = {
376022,
},
["Start RTC: Ruby Oathstone [DNT]"] = {
376023,
},
["Revitalização Rubra"] = {
376024,
},
["Evocar Comicho Tremefaísca"] = {
376025,
376028,
},
["Pilotagem Aérea"] = {
376027,
406095,
415581,
445964,
459188,
1227904,
},
["Avatar da Tempestade"] = {
376030,
376033,
437134,
},
["Relatório de Belika"] = {
376040,
},
["\"Motivado\""] = {
376051,
},
["Aura da Tormenta"] = {
376052,
},
["[DNT]Water Elemental Channel"] = {
376057,
},
["Demônio do Vento Conjurado"] = {
376064,
},
["Raven Transform [DNT]"] = {
376065,
},
["Castigo da Tormenta"] = {
376069,
},
["Channel: Red Dragon Magic (ChannelCastOmni) [DNT]"] = {
376071,
},
["[DNT] Kill Credit: Frogs Released"] = {
376072,
},
["Lança do Campeão"] = {
376079,
376080,
376081,
376083,
376084,
1261759,
1271980,
1271981,
1271982,
1298908,
1298909,
1298910,
1298915,
1298917,
},
["Corrente da Lança do Campeão"] = {
376085,
},
["Inclinar Prisma"] = {
376092,
},
["Relatório de Tomul"] = {
376093,
},
["Ruína de Raszageth"] = {
376094,
376095,
},
["Relatório de Seshteng"] = {
376096,
386067,
},
["Convergent Prism - Beam Visual (Red) (DNT)"] = {
376100,
},
["Life Pools Landing Timeline Scene [DNT]"] = {
376108,
},
["Attack2HL>CombatWound/Parry2HL"] = {
376110,
},
["Sparring Aura: Attack2HL (Wound/Parry)[DNT]"] = {
376112,
},
["Sopro Eólico"] = {
376115,
463135,
465539,
1216765,
1217137,
},
["Cosmetic - Storm State and Name Override [DNT]"] = {
376116,
},
["Ignorar Combate até 90% de Vida"] = {
376119,
},
["Reação do Baluarte"] = {
376123,
},
["End RTC: Alexstrasza Wrathion Argument [DNT]"] = {
376130,
},
["Start RTC: Alexstrasza Wrathion Argument [DNT]"] = {
376131,
},
["Regeneração de Passochifre"] = {
376132,
},
["Life Pools Landing Timeline Scene End [DNT]"] = {
376135,
},
["Summon Laser Stalker (DNT)"] = {
376136,
},
["Nuvem Pútrida Sufocante"] = {
376137,
376149,
376170,
454584,
454589,
},
["Ping Eagle [DNT]"] = {
376139,
},
["Evocar Ferramentas Encantadas"] = {
376142,
},
["Talk>Salute [DNT]"] = {
376143,
},
["[DNT] Summon decay ooze"] = {
376145,
},
["Talk>Cheer [DNT]"] = {
376146,
},
["Conversation Aura: Talk/Salute/Cheer/Laugh [DNT]"] = {
376147,
},
["Clareza Espiritual"] = {
376150,
},
["Apito de Mula de Carga"] = {
376152,
},
["Girar Prisma"] = {
376155,
},
["Bocarra Expansiva"] = {
376156,
},
["Channel: Centaur Dig [DNT]"] = {
376161,
},
["Escavação de Canisvil"] = {
376162,
},
["Arcanismo Instintivo"] = {
376164,
},
["Autorrepulsão 20-50"] = {
376165,
384077,
1213574,
},
["Legado Dracônico"] = {
376166,
},
["Lançar Concocção Experimental"] = {
376169,
},
["Maré Refrescante"] = {
376171,
377270,
377272,
448441,
},
["Alternar Prisma"] = {
376172,
},
["Área da Eternidade"] = {
376177,
376271,
376273,
376325,
376350,
},
["Convergent Prism - Beam Visual (Green) (DNT)"] = {
376178,
},
["Restauração de Força Vital"] = {
376179,
},
["Convergent Prism - Beam Visual (Blue) (DNT)"] = {
376180,
},
["Evocar Sopro Eólico"] = {
376181,
},
["Afinidade Primeva"] = {
376187,
376574,
376575,
376577,
376578,
376579,
377329,
},
["Orbe da Eternidade"] = {
376188,
376194,
376292,
376293,
376319,
376321,
},
["Espalhando decomposição"] = {
376190,
},
["Transformação da Decomposição"] = {
376191,
376201,
},
["Retroceder Fluxo Temporal"] = {
376197,
376205,
376208,
376209,
376211,
},
["Detonação Fulgurante"] = {
376200,
},
["Bem a tempo"] = {
376204,
},
["Poder da Água"] = {
376206,
376226,
400438,
},
["Atrasar Males"] = {
376207,
1239574,
},
["Agrilhoar Alma de Draco"] = {
376215,
},
["Relatório de Merithra"] = {
376216,
},
["Estado de Visual Fantasma Sombrio, Azul e Grilhões"] = {
376217,
},
["Salva de Setas Vaporosas"] = {
376218,
376222,
376223,
376230,
},
["Dreadlord Transform Visual"] = {
376219,
},
["Camp Nowhere Quest Aura [DND]"] = {
376220,
},
["Em Decomposição"] = {
376227,
},
["Glaives de Guerra de Azzinoth"] = {
376228,
381618,
},
["Sentir Energia da Alma"] = {
376229,
},
["Borrifo de Decomposição"] = {
376231,
376797,
376811,
},
["Camp Antonidas Quest Aura [DND]"] = {
376232,
},
["Elo do Novo Começo"] = {
376233,
},
["Iskaara Quest Aura [DND]"] = {
376234,
},
["Ronin's Shield Quest Aura [DND]"] = {
376235,
},
["Esfera Ressoante"] = {
376236,
},
["Ensinamentos de Nozdormu"] = {
376237,
},
["Período de Graça"] = {
376239,
},
["Magia Atemporal"] = {
376240,
},
["Lançamento Reverso: Desafiar Garranegra"] = {
376243,
},
["Water Elemental Spell>Dodge [DNT]"] = {
376244,
},
["Sparring Aura: AttackUnarmed/Water Elemental Spell [DNT]"] = {
376245,
},
["Cavalga-vento"] = {
376246,
},
["Comando Rúnico"] = {
376251,
},
["[DNT] Spar"] = {
376253,
376254,
},
["Carne de Caça Crua"] = {
376259,
},
["[DNT/Unused] AI Cast Flowery"] = {
376261,
},
["[DNT] Kill Credit (Froggy)"] = {
376262,
},
["[DNT]Leave Area, play RTC1"] = {
376265,
},
["Timeport to Temporal Conflux from race/Black Empire end [DNT]"] = {
376269,
},
["[DNT] Kill Credit (Caring)"] = {
376270,
},
["Channel: Water from Target, Steam on target [DNT]"] = {
376275,
},
["Batida de Concussão"] = {
376276,
376279,
378833,
381781,
383415,
387394,
390480,
1300660,
},
["Caçador Inigualável"] = {
376281,
376283,
385742,
},
["Prova de Destreza"] = {
376282,
376284,
},
["Trombeta de Desafio"] = {
376286,
},
["Evocar Taivan"] = {
376288,
381939,
381940,
387164,
387825,
387885,
388910,
388934,
389361,
389362,
397181,
397200,
397203,
},
["Summon Storm Elemental [DNT]"] = {
376289,
},
["Medo do Vórtice"] = {
376290,
},
["Vórtice Incontrolável"] = {
376291,
},
["[DNT]Podlings Throwing Things"] = {
376297,
},
["Exclamation>Laugh [DNT]"] = {
376298,
},
["Exclamation>No [DNT]"] = {
376299,
},
["Exclamation>Yes [DNT]"] = {
376301,
383206,
},
["Evocar Lorde Basilton"] = {
376302,
},
["Conversation Aura: Talk/Point/Question/Exclaim [DNT]"] = {
376303,
459737,
},
["Channel: Water, swirl on target  [DNT]"] = {
376305,
},
["[DNT] Summon Eagle"] = {
376314,
},
["Carga Fulminante"] = {
376315,
377467,
377755,
377881,
377885,
377886,
377888,
377889,
377893,
378829,
399346,
},
["Grimório de Transporte"] = {
376316,
376320,
},
["Controlar Grimório"] = {
376318,
},
["Início de Missão do Posto Comercial - Tutorial e Mensal"] = {
376322,
},
["Sulfuras, a Mão de Ragnaros"] = {
376328,
376409,
376414,
376420,
376428,
},
["Área Temporal"] = {
376333,
455344,
},
["Carregado por Dragão Negro"] = {
376334,
376335,
},
["Kill Credit: Fly to Obsidian Bulwark [DNT]"] = {
376338,
},
["Drawing Eagle Magic [DNT]"] = {
376339,
},
["Channel: Frost Breath to Target [DNT]"] = {
376340,
421625,
},
["Despawn Guardians [DNT]"] = {
376341,
397395,
},
["Maintain Scenario (Power Struggle)"] = {
376342,
},
["Aprender Habilidades de Caça Shikaar"] = {
376344,
},
["Feixe do Ar Cosmético"] = {
376348,
},
["RTC: Pedra do Juramento"] = {
376352,
},
["Channel: Chain of Ice, Self [DNT]"] = {
376353,
},
["Raio Elétrico Cosmético"] = {
376358,
},
["Fireflies [DNT]"] = {
376360,
},
["Dragonspawn Red Flower Crown [DNT]"] = {
376364,
},
["Dragonspawn Glasses  [DNT]"] = {
376365,
},
["[DNT] Quest Shader"] = {
376371,
},
["Derivando"] = {
376372,
},
["Summon Brackenhide Romp Questgivers (DNT)"] = {
376373,
376477,
376479,
376480,
},
["Marcador da Morte de Arlin"] = {
376374,
},
["[DNT] Kill Credit + Fade"] = {
376375,
},
["Stand (Var 0 Only, LUltra Low Prio) [DNT]"] = {
376377,
},
["Channel: Arcane Chaos [DNT]"] = {
376378,
},
["Arcane Chaos [DNT]"] = {
376379,
},
["Sede de Guerra"] = {
376380,
},
["Tiered Medallion Setting - Upgrade"] = {
376382,
376383,
376384,
376408,
376410,
376411,
376412,
376413,
},
["Time Punch Cover [DNT]"] = {
376386,
},
["[DNT] Ward Remove Stack"] = {
376387,
},
["[DNT] OOC Heal"] = {
376388,
376390,
376391,
},
["Corredor Veloz"] = {
376393,
},
["[DNT] Ward Remove Proc Aura"] = {
376394,
},
["[DNT] Q2AB Completed Conversation"] = {
376395,
},
["Meta do Vento"] = {
376396,
},
["Trono Obsidiano"] = {
376397,
},
["[DNT] Q2AB Accept Conversation"] = {
376398,
},
["Arcane Blast (DNT)"] = {
376415,
376419,
},
["Hornswog Name Override [DNT]"] = {
376417,
},
["Time Punch [DNT]"] = {
376421,
376427,
376433,
376454,
376455,
376460,
376461,
376464,
376465,
376485,
376486,
377121,
377188,
377193,
377200,
377202,
377207,
377208,
377212,
377213,
377215,
377216,
377224,
377225,
377232,
377235,
377240,
377241,
377248,
377249,
377285,
377286,
377287,
377288,
377289,
377290,
377291,
377292,
377293,
377294,
377296,
377297,
377298,
377299,
377300,
377301,
377302,
377303,
377304,
377306,
377307,
386409,
388052,
388216,
389468,
389469,
389471,
394116,
394122,
394124,
394128,
394672,
394674,
394696,
394697,
394793,
394796,
394908,
394909,
395447,
395728,
395735,
},
["Dardo d'Água"] = {
376426,
1240178,
},
["Terra Envolvente"] = {
376430,
391055,
391056,
},
["Carne Dissolvente"] = {
376431,
},
["Emulsifying Wave"] = {
376432,
},
["Cosmetic - Attack 1H [DNT]"] = {
376436,
},
["Trompa do Caçador Potente"] = {
376438,
},
["Investida do Tomo"] = {
376439,
},
["[DNT] Clans of the Plains - Quest Launch"] = {
376440,
},
["Estoque Dracônico"] = {
376441,
},
["Open Garrision Tree [DNT]"] = {
376443,
376476,
378853,
},
["Tiered Medallion Setting - No More Upgrades"] = {
376447,
},
["Teleport to Conservatory Outpost [DNT]"] = {
376451,
},
["Limpeza de Raszageth contra Ebyssian"] = {
376459,
},
["Windfiend Summoning Trigger Visual"] = {
376462,
},
["[DNT]Podlings Riding Vorquin"] = {
376466,
},
["Caçador Ferido"] = {
376468,
},
["Ritual de Decomposição"] = {
376474,
422538,
423198,
},
["Passeio Selvagem do Senescal"] = {
376478,
},
["[DNT] Kill Credit: Khansguard Akato"] = {
376481,
},
["[DNT] Play RTC: MOK - Meeting of Khans"] = {
376482,
},
["[DNT]Fire Elementals Throwing Things"] = {
376483,
},
["Ritual Maculado"] = {
376488,
},
["Glowy [DNT]"] = {
376489,
377508,
},
["Scare Ducks [DNT]"] = {
376490,
},
["Capuz do Surto Temporal"] = {
376492,
393825,
},
["Sobreveste dos Azuis"] = {
376493,
387143,
387144,
},
["Amarra da Gesticulação em Fúria"] = {
376494,
387134,
},
["Culotes da Possibilidade em Fúria"] = {
376495,
387307,
387318,
387324,
387334,
},
["Solas do Dragão Azul"] = {
376496,
383200,
},
["Munhequeiras Aliadas da Dilação Temporal"] = {
376497,
},
["Veste de Lazulinho"] = {
376500,
},
["Sapatilhas de Lazulinho"] = {
376501,
},
["Dragonas de Lazulinho"] = {
376502,
},
["Luvas de Cronotrama"] = {
376503,
},
["Perneiras de Cronotrama"] = {
376504,
},
["Faixa de Cronotrama"] = {
376505,
},
["Manto Ajustado do Topógrafo"] = {
376506,
},
["Veste de Tecido do Topógrafo"] = {
376507,
},
["Botinas de Tecido do Topógrafo"] = {
376508,
},
["Embraces de Tecido do Topógrafo"] = {
376509,
},
["Xale de Selvatrama Vibrante"] = {
376510,
},
["Vestimenta de Selvatrama Vibrante"] = {
376511,
},
["Sapatilhas de Selvatrama Vibrante"] = {
376512,
},
["Mitenes de Selvatrama Vibrante"] = {
376513,
},
["Barrete de Selvatrama Vibrante"] = {
376514,
},
["Pantalonas de Selvatrama Vibrante"] = {
376515,
},
["Espinhos de Ombro de Selvatrama Vibrante"] = {
376516,
},
["Cinturão de Selvatrama Vibrante"] = {
376517,
},
["Munhecas de Selvatrama Vibrante"] = {
376518,
},
["Manto de Selvatrama do Combatente Carmesim"] = {
376519,
},
["Túnica de Selvatrama do Combatente Carmesim"] = {
376520,
},
["Botinas de Selvatrama do Combatente Carmesim"] = {
376521,
},
["Luvas de Selvatrama do Combatente Carmesim"] = {
376522,
},
["Capuz de Selvatrama do Combatente Carmesim"] = {
376523,
},
["Perneiras de Selvatrama do Combatente Carmesim"] = {
376524,
},
["Ombreiras de Selvatrama do Combatente Carmesim"] = {
376525,
},
["Faixa de Selvatrama do Combatente Carmesim"] = {
376526,
},
["Embraces de Selvatrama do Combatente Carmesim"] = {
376527,
},
["Bolsa de Selvatrama"] = {
376528,
},
["Bolsa da Expedição de Lazulinho"] = {
376529,
},
["Bandagem de Selvatrama"] = {
376530,
},
["Estandarte dos Exploradores de Herbologia"] = {
376531,
387218,
387229,
387249,
387251,
387255,
387257,
},
["Estandarte dos Exploradores de Geologia"] = {
376532,
387909,
387911,
387933,
387934,
387935,
387937,
},
["Flanela de Polimento Abrasiva"] = {
376533,
},
["Flanela de Polimento Vibrante"] = {
376534,
},
["Fio de Bordado Fulgurante"] = {
376535,
},
["Linha de Bordado Cromática"] = {
376536,
},
["Linha de Bordado Cintilante"] = {
376537,
},
["Magilinha Vibrante"] = {
376538,
387284,
387285,
387286,
},
["Magilinha Congelada"] = {
376539,
387291,
387293,
387294,
},
["Magilinha Temporal"] = {
376540,
387295,
387296,
387298,
387302,
387303,
387306,
},
["Revestimento Sedoso Azul"] = {
376541,
387335,
387339,
396377,
},
["Envoltório de Garra Brônzea"] = {
376542,
388069,
388081,
388083,
396442,
},
["Veste do Alquimista de Selvatrama"] = {
376543,
},
["Veste do Alquimista de Selvatrama Magistral"] = {
376544,
},
["Casaca de Alfaiate de Selvatrama"] = {
376545,
},
["Vestimenta de Alfaiataria de Tecidraco"] = {
376546,
},
["Chapéu de Mestre-cuca de Selvatrama"] = {
376547,
},
["Chapéu de Mestre-cuca de Selvatrama Magistral"] = {
376548,
},
["Chapéu de Encantador de Selvatrama"] = {
376549,
},
["Chapéu de Encantador de Selvatrama Magistral"] = {
376550,
},
["Casquete de Pesca de Selvatrama"] = {
376551,
},
["Boné de Pesca de Selvatrama Magistral"] = {
376552,
},
["Chapéu de Jardinagem de Selvatrama"] = {
376553,
},
["Chapéu de Jardinagem de Selvatrama Magistral"] = {
376554,
},
["Rolo de Selvatrama"] = {
376555,
},
["Seta de Lazulinho"] = {
376556,
},
["Rolo de Cronotrama"] = {
376557,
},
["Rolo de Selvatrama Vibrante"] = {
376558,
},
["Rolo de Selvatrama em Fúria"] = {
376559,
},
["Bolsa de Reagentes com Costura Simples"] = {
376560,
},
["Sacola de Reagentes de Cronotrama"] = {
376561,
},
["Desenrolar das Ilhas do Dragão"] = {
376562,
},
["Futricar em Tesoura de Tecido de Dracônio"] = {
376563,
},
["Futricar em Tesoura de Tecido de Khaz'gorita"] = {
376564,
},
["Patinho de Pelúcia Fofuxo"] = {
376565,
},
["Mortalha Funerária Lastimosa"] = {
376566,
383503,
},
["Almofada de Viagem no Tempo"] = {
376567,
387288,
},
["Algifineteira"] = {
376568,
387381,
},
["Tenda do Mercado"] = {
376569,
387382,
},
["Tenda de Expedição da Expedição Escama de Dragão"] = {
376570,
},
["Dragonriding: AdvFlyFlap (One-Shot) [DNT]"] = {
376572,
},
["Dragonriding: AdvFlySlowFall [DNT]"] = {
376573,
},
["Bocanha Ebyssian"] = {
376576,
},
["Carga Ionizante"] = {
376581,
381401,
},
["Diamante Ilimitado Abrangente"] = {
376582,
377219,
377470,
377471,
377472,
},
["Ego Inflante"] = {
376583,
376584,
},
["Retreat to Back"] = {
376586,
},
["Retreat to Escape"] = {
376587,
},
["[DNT] Summon Bronze Temple Crystal - No Timeling"] = {
376588,
},
["Start RTC: Alexstrasza Raszageth Fight [DNT]"] = {
376595,
},
["[DNT] Allow Power Crystal Re-Summon"] = {
376596,
},
["Ativar Objetivos Bônus da Caçada"] = {
376597,
},
["[DNT] Ch 4 - Q03 - Despawn Chunks"] = {
376598,
},
["Bombarcana"] = {
376600,
376607,
},
["Orgulho Estilhaçado"] = {
376601,
},
["Apresentando-se para o Serviço"] = {
376603,
},
["Maintain Amella Outside Wingrest Embassy [DNT]"] = {
376606,
},
["Force Fly Anim Tier In Combat Aura"] = {
376608,
},
["Refinar Couro |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
376611,
},
["Refinar Couro |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
376612,
},
["Refinar Escamas |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
376613,
},
["Refinar Escamas |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
376614,
},
["Terceiro Vigia"] = {
376616,
378431,
},
["Guarda-braços de Dracônio do Combatente Carmesim"] = {
376617,
},
["Peitoral de Dracônio do Combatente Carmesim"] = {
376618,
},
["Manoplas de Dracônio do Combatente Carmesim"] = {
376619,
},
["Grevas de Dracônio do Combatente Carmesim"] = {
376620,
},
["Elmo de Dracônio do Combatente Carmesim"] = {
376621,
},
["Brafoneiras de Dracônio do Combatente Carmesim"] = {
376622,
},
["Escarpes de Dracônio do Combatente Carmesim"] = {
376623,
},
["Cinta de Dracônio do Combatente Carmesim"] = {
376624,
},
["Start Conversation: Talking Heads 1 [DNT]"] = {
376625,
414498,
},
["Start Conversation: Talking Heads 2 [DNT]"] = {
376626,
415378,
},
["Start Conversation: Talking Heads 3 [DNT]"] = {
376627,
415380,
},
["Killed 3 Shamans Convo (DNT)"] = {
376631,
},
["Raio Espiritual Arcano"] = {
376632,
376633,
377568,
388587,
388592,
},
["Lança de Ferro"] = {
376634,
376644,
376660,
376686,
376812,
},
["Imunidade a Tempestade"] = {
376639,
},
["Channel: Carry Rack Spear [DNT]"] = {
376641,
},
["Dádiva dos Aspectos"] = {
376643,
},
["Disfarce Goblínico"] = {
376646,
},
["Summon Lunker (cap)"] = {
376647,
},
["[DNT] Summon Horse"] = {
376650,
},
["Maçã Azeda"] = {
376662,
},
["Poleiro de Ohuna"] = {
376664,
},
["Hall of Aspects Attacker Ping 1"] = {
376667,
},
["Conversation 02 [DNT]"] = {
376672,
},
["Conversation 03 [DNT]"] = {
376673,
},
["Conversation 04 [DNT]"] = {
376674,
},
["Conhecimento do Andarilho do Tempo"] = {
376675,
376682,
383034,
385625,
},
["Tormenta de Raszageth"] = {
376680,
},
["Debandada Férrea"] = {
376683,
376684,
376685,
376687,
376688,
},
["Infusão Primevista"] = {
376690,
},
["Égide do Tempo"] = {
376691,
376693,
},
["Sendrax: Run Away [DNT]"] = {
376692,
},
["Any Book Collected [DNT]"] = {
376694,
},
["Prisão no Tempo"] = {
376696,
},
["Conversation: Lava Pylon Warning [DNT]"] = {
376701,
},
["Sendrax is Tanking [DNT]"] = {
376702,
},
["Dead [DNT]"] = {
376704,
},
["Escudo Crepitante"] = {
376705,
376724,
},
["Cancel Egg Aura + Despawn Egg [DNT]"] = {
376707,
},
["Xius [DNT]"] = {
376709,
},
["Akxall [DNT]"] = {
376710,
},
["Zahkrana [DNT]"] = {
376711,
},
["Mother Elion [DNT]"] = {
376712,
},
["Bring Majordomo in [DNT]"] = {
376713,
},
["Channel: Sharpen Sword [DNT]"] = {
376715,
},
["Trancada"] = {
376718,
376719,
376720,
376721,
},
["Arcane Shield (DNT)"] = {
376740,
377774,
377778,
377799,
},
["[DNT] Card script"] = {
376741,
},
["Cancel: Invis [DNT]"] = {
376745,
400653,
},
["Spawn In Visuals (From Point) [DNT]"] = {
376746,
},
["Periodic Blasts (DNT)"] = {
376748,
},
["Make Invis [DNT]"] = {
376749,
},
["Impacto de Draco"] = {
376750,
376752,
376789,
377319,
377873,
378318,
391423,
391424,
391452,
391454,
},
["Estouro de Ferro"] = {
376761,
},
["Varinha da Negação"] = {
376762,
376773,
379020,
},
["Treinamento de Iniciante"] = {
376764,
},
["Channel: Lavastorm [DNT]"] = {
376765,
},
["Explosão de Energia"] = {
376772,
1232843,
},
["Holding Offering - Right Hand (DNT)"] = {
376775,
},
["Básico de Pilotagem Aérea"] = {
376777,
441143,
},
["Escudo de Magma"] = {
376780,
379420,
},
["Autolevel up to 65 (DNT)"] = {
376782,
},
["[DNT] Sit Ground Channel"] = {
376790,
},
["Pilha de Tesouro"] = {
376791,
},
["Cosmetic - Sleep Zzz Breakable (Djaradin)"] = {
376792,
},
["Jogar Oferenda"] = {
376793,
},
["Gerar Bola"] = {
376794,
376795,
1270603,
},
["Carrying Argali  [DNT]"] = {
376796,
},
["OnLunkerr Handler (Harpooned!)"] = {
376798,
},
["Concentração Telúrica"] = {
376799,
376800,
376803,
},
["Presa Colorida de Ekrazathal"] = {
376801,
},
["Channel: Lava (ChannelCastDirected) [DNT]"] = {
376804,
},
["Trompa da Grande Caçada"] = {
376806,
376810,
},
["Drake Ping (DNT)"] = {
376813,
377872,
378320,
},
["Coragem Líquida"] = {
376814,
},
["Summon Toddy (Aspects)"] = {
376816,
},
["Aplicar Kit de Armadura Gélida"] = {
376819,
376845,
376847,
},
["Ping Toddy Entry (Aspects)"] = {
376820,
},
["Ping Toddy Starts Event"] = {
376821,
},
["Aplicar Kit de Armadura Feroz"] = {
376822,
376844,
376848,
},
["Atingido por Oferenda"] = {
376824,
},
["[DND] Summon Ice Block Test"] = {
376826,
},
["Golpe Condutor"] = {
376827,
},
["[DNT] Stage Two Visuals"] = {
376828,
},
["Imune a Neve Cegante"] = {
376830,
},
["Manifestar Essência"] = {
376833,
},
["Burning [DNT]"] = {
376838,
1236495,
},
["Aplicar Kit de Armadura Reforçada"] = {
376839,
376843,
376849,
},
["Ventania Poderosa"] = {
376850,
},
["Bofetada Aérea"] = {
376851,
391093,
},
["Desintegrando"] = {
376852,
},
["[DNT] Ch 4 - Q01 - Chromie Area Trigger"] = {
376853,
},
["[DNT] Tell Gnoll 2 to go Aggro"] = {
376854,
},
["Nozdormu Chega"] = {
376856,
376979,
},
["Laser de Segurança"] = {
376857,
},
["Evocar Pilhas de Ouro"] = {
376858,
},
["Abandon and Reset Personal Phase [DNT]"] = {
376859,
},
["Salva Instável"] = {
376860,
377003,
},
["Lança Estática"] = {
376864,
376865,
376866,
376871,
403404,
},
["[DNT]Tyrannikus Podlings Attacking"] = {
376867,
},
["Espalhar Terra"] = {
376868,
},
["Foco da Águia"] = {
376870,
},
["Estouro de Essência Rubi"] = {
376872,
},
["Otto"] = {
376873,
},
["Lontruk Batedor Marrom"] = {
376875,
},
["Jaula de Almas Elementais"] = {
376878,
},
["Lontruk de Comerciante de Marfim"] = {
376879,
},
["Batedor Lontruk Amarelo"] = {
376880,
},
["Salva de Aguilhões Sombrios"] = {
376881,
376891,
},
["Removendo Tesouro"] = {
376883,
},
["Ping - Earth Warden's Vault"] = {
376886,
398084,
},
["Revolta Ribombante"] = {
376892,
376894,
376896,
},
["Lontruk de Vanguarda Concedido"] = {
376898,
},
["Nuvem Ribombante"] = {
376899,
},
["Lontruk de Guerra Marrom"] = {
376910,
},
["Porta-aeronaus Lontruk de Lountro Mundo"] = {
376912,
},
["Lontruk de Guerra Amarelo"] = {
376913,
},
["[DND] Fire Beam"] = {
376917,
},
["Bola de Neve Mágica"] = {
376918,
376932,
376944,
393620,
393982,
},
["Tranca Elemental"] = {
376923,
},
["Celeridade do Andarilho do Tempo"] = {
376926,
385482,
},
["Colocando Oferendas"] = {
376927,
},
["[DNT]Periodic Trigger for Basilton"] = {
376928,
},
["[DNT]Send Event for Basilton Squeaking"] = {
376929,
},
["Harmonização com o Sonho"] = {
376930,
},
["Encontrar Item Mágico"] = {
376936,
},
["Vitalidade do Andarilho do Tempo"] = {
376939,
},
["Carregar Tocha"] = {
376940,
408464,
439821,
},
["Gerar Tocha"] = {
376941,
376945,
},
["Ping Toddy - Security System Delay"] = {
376946,
},
["Arremessar Elemental da Água Engarrafado"] = {
376948,
},
["Ativar Mapa: Dossel do Ápice"] = {
376949,
},
["Deliver Report [DNT]"] = {
376950,
},
["Weapon Spawner"] = {
376951,
},
["Ping Toddy Console 5 Complete"] = {
376952,
},
["\"Piñata\" de Djaradin"] = {
376953,
377084,
377085,
},
["Maré Cheia"] = {
376954,
376959,
376991,
376994,
467665,
1312843,
},
["Criar Mapa: Dossel do Ápice"] = {
376957,
},
["Bola de Neve Enganosa"] = {
376958,
377028,
},
["Conversation Aura: Talk/Roar/Cower/Laugh [DNT]"] = {
376960,
},
["Lapisagos's Essence - Cosmetic on Spawn - ML"] = {
376964,
},
["Cosmetic - Spell Hands [DNT]"] = {
376969,
},
["Lapisagos's Essence - Cosmetic on Death - ML"] = {
376970,
},
["[DNT] Root Burst"] = {
376976,
},
["Nozdormu Fala"] = {
376983,
376984,
},
["Validate Legacy Achievement (DND)"] = {
376987,
},
["Poa Stops Listening (DND)"] = {
376988,
},
["Verify Molten Core Story (DND)"] = {
376989,
},
["Infusão Adejante"] = {
376990,
377758,
},
["Environmental Hazard: Lightning Storm [DNT]"] = {
376992,
},
["Caminhada Mágica"] = {
376993,
},
["Cavalo de Guerra Experiente"] = {
376996,
},
["Bicada Selvagem"] = {
376997,
},
["Channel: Bronze Beam to Target [DNT]"] = {
376998,
},
["Test Script Aura (DNT)"] = {
377000,
},
["[DNT] Condition check trigger convo - roots pulled"] = {
377007,
},
["Selo do Templário"] = {
377016,
1263252,
},
["[DNT] Tracking Cleanup"] = {
377019,
392562,
},
["Summon Toddy (Samples)"] = {
377020,
},
["Ping Toddy Entry (Samples)"] = {
377021,
},
["Ouro Endurecido"] = {
377022,
},
["Lightning Strike [DNT]"] = {
377027,
},
["Efeito Secundário de Feitiço"] = {
377031,
},
["10.0 Dungeon - Azure Vault - Boss 2 - Draconic Illusion Rune 02 Visual"] = {
377032,
},
["Empalamento Mortal"] = {
377033,
377040,
},
["Lufada Sobrepujante"] = {
377034,
},
["10.0 Dungeon - Azure Vaults - Boss 2 - Draconic Illusion Rune 03 Visual"] = {
377037,
},
["Lightning Strike P0 [DNT]"] = {
377038,
},
["10.0 Dungeon - Azure Vault - Boss 2 - Draconic Illusion Rune 04 Boss Visual"] = {
377039,
},
["Summon Battleground Buff (DNT)"] = {
377041,
},
["Justiçamento"] = {
377043,
},
["Ver Gnoll Mais"] = {
377044,
377051,
},
["Channel: Storm Directed [DNT]"] = {
377045,
},
["Lançamento de Gema"] = {
377046,
377050,
},
["[DNT]Lasher Emerge and Submerge Cosmetic"] = {
377049,
},
["[DNT]Lasher Submerge/Emerge/Attack/Submerge Cosmetic"] = {
377052,
},
["Selo da Represália"] = {
377053,
1302139,
},
["Aniquilação Ressoante"] = {
377057,
377166,
377645,
377865,
380151,
380152,
380153,
381775,
386277,
388337,
397420,
},
["Lançamento de Grávitons"] = {
377058,
377151,
},
["Primalist Attack (DNT)"] = {
377064,
},
["Intuição Eidólica"] = {
377068,
},
["Desbloquear Dimensionamento de Conteúdo"] = {
377069,
397017,
},
["Ping Toddy Starts Samples Event"] = {
377070,
},
["Draco do Gladiador Carmesim"] = {
377071,
},
["Carrasco Gélido"] = {
377073,
377074,
},
["Raiva do Sangue Gélido"] = {
377083,
},
["Ímpeto de Vitalidade"] = {
377086,
377088,
},
["Holding a Shoe [DNT]"] = {
377089,
},
["Rapidez do Andarilho do Horizonte"] = {
377090,
377143,
393762,
393983,
},
["Túnel de Vento Interno"] = {
377091,
},
["Congelamento Envigorante"] = {
377092,
},
["Ciclone Interno"] = {
377094,
},
["[DNT] Hold Ballista Arrow"] = {
377095,
},
["Ataque Essencial"] = {
377096,
},
["Anti-Summon Yoink [DNT]"] = {
377097,
},
["Impacto Arrebatador"] = {
377100,
377102,
},
["Puxão de Peixe"] = {
377104,
},
["Evocar Ozoria"] = {
377107,
377108,
},
["Ping Osoria"] = {
377109,
},
["Cower From Lightning [DNT]"] = {
377110,
},
["Fire Goal Throw Visuals"] = {
377113,
},
["Submissão Elemental"] = {
377118,
377157,
377158,
377160,
},
["Wind Goal Throw Visuals"] = {
377119,
},
["Peixe Ganha Mana"] = {
377122,
},
["Elevador Dragônico"] = {
377123,
377168,
377178,
421948,
},
["[DND] Cancel Stasis"] = {
377132,
},
["Damage Taken Reduced by 97% [DNT]"] = {
377133,
},
["Hall of Samples Attacker Ping"] = {
377136,
},
["Movimento de Ozoria"] = {
377139,
},
["Borrifo Superaquecido"] = {
377140,
},
["Drenando Cristal Bronze"] = {
377141,
},
["[DNT] Bronze Precast Visual"] = {
377144,
424716,
},
["Avanço do Andarilho do Horizonte"] = {
377145,
377146,
},
["Start Event - Quest 66258 [DNT]"] = {
377147,
},
["Ping Naleidea Entry (Samples)"] = {
377148,
},
["Summon Naleidea (Samples)"] = {
377149,
},
["Realimentação!"] = {
377150,
},
["Deliberação Titânica"] = {
377152,
377726,
},
["Contragarras"] = {
377154,
377230,
},
["Julgamento Titânico"] = {
377155,
},
["[DNT] Toss Book"] = {
377156,
1271053,
1271054,
1271070,
1271071,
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
377342,
377352,
377425,
},
["Blaster Visual (DNT)"] = {
377162,
},
["[DNT/Unused] Ceremony: Name Override (Flowery)"] = {
377181,
},
["Jogar Bola!"] = {
377182,
},
["Arremesso de Ozoria"] = {
377189,
},
["Força Duradoura"] = {
377190,
377192,
377195,
389419,
390120,
390121,
390122,
},
["[DNT] Toss Cupcake"] = {
377191,
},
["Tânia Sabe o que Fazer no Console de Estase Central"] = {
377196,
},
["Ping Toddy Delayed Conversation"] = {
377197,
},
["[DNT] Toss Staff"] = {
377198,
},
["Drakonid Tank Eyepatch [DNT]"] = {
377199,
},
["Forno do Dragão"] = {
377201,
377204,
379004,
},
["[DNT] Thal - Ch 4 - Q04 - OnAccept Event"] = {
377203,
},
["Maldição Assombrosa"] = {
377205,
377209,
},
["Bubble Stasis Failure [DNT]"] = {
377211,
},
["Corrida de Nevinhal"] = {
377217,
377218,
377236,
377246,
},
["[DNT] Summon Book"] = {
377221,
},
["Domínio Congelado"] = {
377226,
377253,
},
["Hornswog Eating Sunglasses [DNT]"] = {
377227,
},
["Alívio Restaurado"] = {
377229,
},
["Hornswog Wearing Sunglasses [DNT]"] = {
377231,
},
["Emoção dos Céus"] = {
377234,
383366,
1227961,
},
["Auxílio do Dragonete Gélido"] = {
377243,
377245,
377250,
},
["[DND] Air Beam"] = {
377247,
},
["Knocked Off Cliff - 1 [DNT]"] = {
377271,
},
["Throw Offering at Ground (DNT)"] = {
377273,
},
["Captain Drine Event [DNT]"] = {
377276,
},
["Protótipo de Estrutura de Barda Régia"] = {
377280,
},
["Protótipo de Estrutura de Barda de Explorador"] = {
377281,
},
["Ohn'ahra Captured Visual Effects [DNT]"] = {
377282,
},
["Runestone Binding Ohn'ahra [DNT]"] = {
377283,
},
["Dispelling Runestone VFX [DNT]"] = {
377284,
},
["Força de Yanikk"] = {
377295,
},
["Destreza de Yanikk"] = {
377305,
},
["Forget Tale of Yanikk (DND)"] = {
377308,
},
["Explosão de Grávitons"] = {
377309,
377310,
},
["Init Yanikk's Stat (DND)"] = {
377311,
},
["Skill Check Stat One (DND)"] = {
377312,
},
["Clear Skill Check Flag (DND)"] = {
377313,
},
["Skill Check Stat Two (DND)"] = {
377314,
},
["Skill Check Stat Three (DND)"] = {
377315,
},
["Weapon Visual"] = {
377318,
383160,
},
["Aprisionamento Pétreo"] = {
377320,
},
["Anotações do Armoreiro Nokhid"] = {
377327,
},
["Knocked Off Cliff - 2 [DNT]"] = {
377330,
},
["Create Chieftain Offering (DNT)"] = {
377332,
},
["Carregar Sassa"] = {
377333,
},
["Tensão da Corda de Arpão"] = {
377334,
1263582,
},
["Knocked Off Cliff - 3 [DNT]"] = {
377336,
},
["[DND] Earth Beam"] = {
377337,
},
["Khadgar Warning (DNT)"] = {
377339,
378071,
},
["Estouro de Rajada"] = {
377340,
377343,
377354,
},
["Divergência da Maré"] = {
377341,
377348,
377370,
},
["Ping Hyena (DNT)"] = {
377345,
},
["Rajada Dracônica"] = {
377346,
},
["Ídolo de C'Thun"] = {
377349,
377355,
377357,
377358,
},
["Carregando Sassa"] = {
377350,
},
["Frio Perfurante"] = {
377351,
377359,
388929,
389058,
389278,
389285,
389286,
},
["Filhote de Garra de Neve"] = {
377361,
},
["Mandar para Casa"] = {
377374,
1237589,
1299512,
},
["Gelidez Duradoura"] = {
377376,
},
["Dragonspawn: Sit Talk>Talk [DNT]"] = {
377377,
},
["Sit Talk>Laugh [DNT]"] = {
377379,
},
["Sit Question>Yes [DNT]"] = {
377382,
},
["Titereiro"] = {
377387,
},
["Oferenda na Boca"] = {
377391,
},
["Jabuti Mordinseto"] = {
377392,
},
["[DNT] Play RTC: Centaur Caravan 1"] = {
377393,
},
["Dreno Temporal"] = {
377395,
377405,
},
["Sit Talk>No [DNT]"] = {
377396,
},
["Conversation Aura: Sitting Talk/Yes/No [DNT]"] = {
377397,
},
["Cinzas Animadas"] = {
377399,
},
["Caranguejo de Diamante"] = {
377401,
},
["Barreira Aquosa"] = {
377402,
},
["Destrancar Trava Temporal Bronze"] = {
377404,
},
["Caranguejo de Safira"] = {
377407,
},
["Cena da Carga Primevista"] = {
377408,
},
["Commune with Ohn'ahra [DNT]"] = {
377412,
404925,
},
["Fumaça Densa"] = {
377413,
},
["[DNT] Play RTC: Centaur Caravan 2"] = {
377416,
},
["Morde-cobra Listrado"] = {
377417,
},
["[DNT]10_Thal_PLACEHOLDER_MainCh4LostInTime_JSS"] = {
377418,
},
["Choque Ribombante"] = {
377419,
395241,
},
["Chama Azul Calcinante"] = {
377420,
},
["Rugido Aterrador"] = {
377421,
},
["Agonia da Dor"] = {
377422,
377427,
},
["Pulante Rosáceo"] = {
377423,
},
["Tutaqan Conditional Transform [DNT]"] = {
377428,
},
["[DNT] Play RTC: Centaur Caravan 3"] = {
377429,
},
["credit [dnt]"] = {
377431,
382645,
382646,
382647,
382649,
386610,
396603,
445894,
445895,
445896,
},
["Qipi Conditional Transform [DNT]"] = {
377433,
},
["Ping Summons  - Romp Done and Parked (DNT)"] = {
377434,
},
["Flecha de Pedra"] = {
377435,
},
["Armamentos do Clérigo"] = {
377436,
},
["Ping Summons  - Everyone in Position (DNT)"] = {
377437,
},
["Palavras de Devoção"] = {
377438,
390933,
},
["Crescente Aéreo"] = {
377441,
377555,
377556,
377558,
377569,
377766,
377767,
},
["Arremessar Fruta-do-dragão"] = {
377443,
},
["Trigger Throw Dragonfruit [DNT]"] = {
377446,
},
["Adorno de Chamas"] = {
377449,
382056,
382058,
394369,
394393,
394405,
394409,
397331,
397335,
397346,
397347,
397348,
397349,
397350,
397351,
397352,
397353,
},
["Globofrio Conjurado"] = {
377450,
377451,
381824,
396391,
},
["Ícone Encarnado Sussurrante"] = {
377452,
},
["Dom da Devoradora de Tempestade"] = {
377453,
382090,
382091,
382092,
},
["Rubi Tonitruante"] = {
377454,
382095,
382096,
382097,
},
["Ardil da Morte de Sanguefrio"] = {
377455,
382131,
},
["Caminho das Correntes Controladas"] = {
377456,
381966,
381967,
397621,
},
["Totem Total do Mestre"] = {
377457,
},
["Postura Elemental: Terra"] = {
377458,
},
["Postura Elemental: Fogo"] = {
377459,
},
["Postura Elemental: Ar"] = {
377461,
},
["Promessa da Guarda-prole"] = {
377462,
382280,
394457,
},
["Tocha Maníaca"] = {
377463,
382135,
382136,
382256,
382257,
394954,
395703,
396434,
},
["Invocação Desesperada"] = {
377464,
377465,
382417,
382418,
395715,
},
["Tempestade Detestável"] = {
377466,
394849,
396679,
},
["Fura-olho"] = {
377478,
},
["Corrupção da Tempestade"] = {
377480,
377487,
377506,
381564,
400367,
400368,
},
["Kodethi/Dervishian Intro Conversation"] = {
377481,
},
["Chicote de Concha"] = {
377484,
},
["Desbloqueio dos Ventos das Ilhas"] = {
377485,
378099,
},
["Lâmina Temporal"] = {
377486,
},
["Braceletes Gélidos"] = {
377488,
},
["[DNT] Decay Ancient Shield"] = {
377491,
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
["Enmrgl"] = {
377502,
},
["Gelo Condensado"] = {
377503,
},
["Devastação Frenética"] = {
377505,
377507,
388409,
},
["Projeção Onírica"] = {
377509,
377543,
377913,
378001,
381414,
},
["Visgo Derretido"] = {
377512,
},
["Reset Hunting Party 001 Tracking Quest"] = {
377517,
},
["Arremesso da Lança Shikaar"] = {
377518,
},
["Perseguição Ardente"] = {
377521,
377522,
1253368,
1253511,
},
["Pelegos Grossos"] = {
377525,
},
["Esfera Estalante"] = {
377532,
377535,
},
["Harpoon Victory Pull Visual"] = {
377533,
1263587,
},
["[DNT] Rallied to Victory"] = {
377534,
},
["Controle de Aura de Mestre"] = {
377536,
},
["Podridão da Morte"] = {
377537,
377540,
},
["Infusão de Magia Vermelha"] = {
377544,
377546,
377551,
377552,
},
["Controle de Fogo"] = {
377545,
},
["Controlador da Tempestade"] = {
377548,
},
["Controlador de Gelo"] = {
377549,
},
["Controlador da Terra"] = {
377550,
},
["Visage Combat Tracker [DNT]"] = {
377553,
},
["Cipó Chicoteante"] = {
377559,
458493,
458497,
},
["Erupção do Tempo"] = {
377561,
377565,
393044,
393045,
394137,
},
["Veículo da Galeria de Tiro"] = {
377564,
},
["Conversation Aura: Talk/Point/Question/Yes/No/Cheer [DNT]"] = {
377567,
},
["Golpe Tsunami"] = {
377570,
},
["[DND] Water Beam"] = {
377575,
},
["Collect Chieftain Offering (DNT)"] = {
377576,
},
["Ecos Podres"] = {
377580,
},
["Coroa da Vitória"] = {
377581,
377797,
401572,
},
["Restauração de Feridas"] = {
377585,
},
["Frenesi Encarniçado"] = {
377587,
377588,
377589,
},
["Morbidez"] = {
377592,
},
["Ancient Hint Convo (DNT)"] = {
377601,
},
["Dilaceração do Dragão"] = {
377609,
},
["Asa do Furacão"] = {
377612,
377615,
377617,
381968,
1239364,
},
["Estilhaço de Terra"] = {
377619,
390982,
397334,
},
["Suprimentos do Consórcio dos Artífices"] = {
377621,
},
["[DNT] Ley Line Kill Credit"] = {
377622,
},
["Berserk: Agressão Incontida"] = {
377623,
},
["Golpe Sorvedouro"] = {
377629,
377633,
},
["Ping Toddy Ch2Q1 Accept"] = {
377630,
},
["[DNT] Decay Infection Kill Credit"] = {
377631,
},
["Ping Toddy Ch2Q1 Staff Received"] = {
377632,
},
["Wind Cast - generic, hands, 1.5 second cast [DNT]"] = {
377635,
},
["Lâmina Insaciável"] = {
377637,
},
["Aro da Sorte Absurdamente Luxuoso"] = {
377638,
377639,
},
["Disintegration Halo TEST"] = {
377643,
},
["Testes"] = {
377644,
388389,
388914,
404579,
427286,
},
["Golada Encorajadora"] = {
377646,
},
["Emanações Extravagantes"] = {
377648,
},
["Energização da Senhora da Guerra Sargha"] = {
377650,
},
["Battle Roar>Dodge [DNT]"] = {
377653,
},
["Sparring Aura: AttackUnarmed/Battle Roar [DNT]"] = {
377654,
},
["[DNT] Guidance Visuals"] = {
377657,
378844,
},
["Mandíbulas Eletrificadas"] = {
377658,
388815,
393898,
395906,
395907,
},
["Golpes Tocados pela Terra"] = {
377661,
377669,
},
["Titan Door Beam 1"] = {
377664,
},
["Percursos Temporais Recursivos"] = {
377665,
},
["Holding Offering - Left Hand (DNT)"] = {
377666,
},
["[DNT] Gnoll Holding Meet/Channeling Emote"] = {
377667,
},
["Vínculo Perpétuo"] = {
377668,
},
["[DNT] Nova Visual"] = {
377672,
439029,
},
["Time Mote Visual [DNT]"] = {
377673,
},
["Colocar Armadilha de Pato"] = {
377679,
},
["Cosmetic - Stuck in a Trap"] = {
377681,
},
["Tabuletas de Leitura"] = {
377687,
},
["Mina Rastejante Reciclada"] = {
377689,
377690,
377701,
},
["Mão no Bucho, Pé na Tábua."] = {
377696,
},
["Abra-te, Sésamo"] = {
377698,
},
["Wind Cast - generic, hands, 8 sec cast [DNT]"] = {
377706,
},
["Desbloqueio de Surto Rodopiante"] = {
377709,
},
["Evocation (Visual Only)"] = {
377714,
},
["Channel: Earth Pool + Throw Orbs - Missile [DNT]"] = {
377716,
},
["Channel: Earth Pool + Throw Orbs [DNT]"] = {
377717,
},
["Constituição Antiga"] = {
377723,
},
["Vulnerabilidade Sistêmica"] = {
377724,
},
["[DNT] Tuskarr Hold Ladle"] = {
377725,
},
["DEPRECATE - Boy Are My Wings Tired [DNT]"] = {
377730,
},
["Linguada"] = {
377731,
},
["Spawn Hidden Creature - Event 001"] = {
377733,
386803,
},
["[DNT] Funeral Boat Base Visual"] = {
377734,
},
["[DNT] Funeral Boat Visuals"] = {
377735,
},
["[DNT] Funeral Boat QUEST Visual"] = {
377736,
},
["Recently Judged (DNT)"] = {
377740,
},
["Julgado Indigno"] = {
377744,
},
["Julgado Digno"] = {
377746,
},
["Ergam-se, Lodosos!"] = {
377747,
378121,
},
["Centaur Hunt Hidden Creature Area Trigger 001"] = {
377748,
},
["Lodentos Lodosos"] = {
377750,
},
["Convergent Prism - Beam Visual (Yellow) (DNT)"] = {
377751,
},
["Construir Armadilha"] = {
377752,
},
["Partida de Comandante-de-escama Sandovren"] = {
377753,
},
["Convergent Prism - Beam Visual (Orange) (DNT)"] = {
377754,
},
["Convergent Prism - Beam Visual (Purple) (DNT)"] = {
377756,
},
["Estouro Tremeluzente"] = {
377759,
},
["Congelamento da Armadilha da Bolha de Estase"] = {
377764,
},
["Partida de Comandante-de-escama Virídia"] = {
377768,
},
["[DEPRECATED] Kill Credit: Key [DNT]"] = {
377773,
},
["Berserk: Persistência"] = {
377779,
},
["Fraturas Descarnadas"] = {
377780,
},
["Compressão do Tempo"] = {
377781,
},
["Visão Desconcertante"] = {
377782,
},
["Dar Baga Selvagem"] = {
377783,
377869,
377899,
},
["Remove Aura [DNT]"] = {
377785,
377788,
},
["Dissipar Bônus de Jogador"] = {
377790,
},
["Bônus de Jogador"] = {
377794,
},
["Ping de Encantamento"] = {
377795,
397271,
},
["Recuperação Natural"] = {
377796,
},
["Congelar Raio"] = {
377798,
},
["Recém-alimentado"] = {
377800,
1282987,
},
["Knockdown + Event (DNT)"] = {
377803,
},
["Estatueta de Kalu'ak"] = {
377804,
377823,
378091,
378092,
},
["[DNT] AI Cast: 10Z1-WQ09"] = {
377815,
},
["Estase de Bolha Retomada"] = {
377817,
},
["Talho Persistente"] = {
377819,
},
["Consumido por Terra"] = {
377820,
377821,
},
["Crack Open Ice Hole [DND]"] = {
377833,
},
["Ping de Interação de Naleideia"] = {
377834,
},
["Bênção do Grande Oceano"] = {
377836,
378997,
},
["Pulso de Atração de Verme"] = {
377841,
},
["Sand Trap Appearance [DNT]"] = {
377843,
},
["Dracthyr Reaction Aura [DNT]"] = {
377845,
},
["Channel: Sleep Zzz Breakable (With Aggro Change"] = {
377846,
},
["Dracthyr Reaction Ping [DNT]"] = {
377848,
},
["Pato Aprisionado"] = {
377851,
},
["Tempo Instável"] = {
377853,
389002,
},
["Corte na Garganta"] = {
377854,
},
["Timeport [DNT]"] = {
377856,
},
["Verme Infeccioso"] = {
377857,
377859,
377864,
},
["Interact (Summon Zip Line Bunny)"] = {
377863,
},
["Defense Lattice Appearance [DNT]"] = {
377866,
},
["Evocar Gulchak"] = {
377870,
377871,
},
["Fatiador Sequencial"] = {
377876,
},
["Cosmetic - Ancient of War plus Whelps [DNT]"] = {
377878,
},
["Can Place Net [DNT]"] = {
377882,
},
["Armando Rede..."] = {
377883,
},
["Net Timer Aura [DNT]"] = {
377884,
387086,
387097,
},
["Junk Lootable [DNT]"] = {
377890,
386903,
387085,
387101,
},
["Net Looted [DNT]"] = {
377891,
386902,
387092,
387102,
},
["Congelar Lava"] = {
377892,
},
["Ice Hole Visual [DND]"] = {
377894,
391274,
},
["Pesca de Gelo"] = {
377895,
},
["Recraft Test"] = {
377898,
},
["[DNT] Fire Wave"] = {
377901,
},
["Summon Tuskarr Ghost Vendor (DNT)"] = {
377902,
},
["Presas Paralisantes"] = {
377908,
378768,
},
["Expelir Intrusos"] = {
377912,
473383,
},
["Spawn Hidden Creature - Event 002"] = {
377914,
386862,
},
["Coração na Garrafa"] = {
377915,
377978,
377981,
377982,
377983,
377984,
377985,
377986,
377987,
377988,
377989,
381803,
381804,
381805,
381806,
381807,
381808,
381809,
381810,
381811,
381812,
381813,
},
["Cone Congelante"] = {
377917,
},
["Centaur Hunt Hidden Creature Area Trigger 002"] = {
377918,
},
["Aprendiz de Dragonaria"] = {
377921,
},
["Além do Infinito"] = {
377922,
},
["Banquisas de Lava"] = {
377923,
},
["Carregar Filhote de Castor"] = {
377935,
},
["Alongamento Dinâmico"] = {
377938,
396756,
},
["Viagens Restaurativas"] = {
377939,
396758,
},
["Anseio do Céu"] = {
377940,
396760,
456123,
},
["Searching Through Bag (DNT)"] = {
377942,
377944,
456665,
456668,
},
["Puzzle Boundaries [DNT]"] = {
377946,
},
["Corredeiras Curativas Maiores"] = {
377947,
377950,
},
["Apontador de Gulchak"] = {
377953,
},
["Play Aggro Audio [DNT]"] = {
377958,
},
["Gulchak Move to Location Ping"] = {
377959,
},
["Óculos de Lente Dividida"] = {
377960,
},
["Frenessangue"] = {
377965,
},
["Em Casa nas Alturas"] = {
377967,
},
["Indo Fundo..."] = {
377971,
},
["Aman'thul Chest Shield [DNT]"] = {
377972,
},
["Soltar Filhote de Castor"] = {
377973,
},
["Anomalous Mote Glow [DNT]"] = {
377974,
},
["Remover Filhote do Castor"] = {
377979,
},
["Fervor do Caça-magos"] = {
377980,
378065,
},
["Talho Tempestuoso"] = {
377991,
392712,
1218087,
},
["Soltar Filhote Ferido"] = {
377992,
},
["Ventos Mortíferos"] = {
378003,
378011,
378103,
},
["Generosidade"] = {
378006,
378008,
378009,
},
["Fogo Primevo"] = {
378012,
397336,
421402,
424162,
},
["Rallied to Victory (DNT)"] = {
378013,
},
["Injeção de Veneno"] = {
378014,
393949,
},
["Atirar Destroços"] = {
378017,
378030,
378043,
},
["Frenesi Cortante"] = {
378020,
378024,
378029,
393981,
454472,
},
["Devorador"] = {
378022,
381934,
},
["Aljava Carregada"] = {
378023,
},
["Alpondra Arcana"] = {
378026,
},
["Azure Archives Flight Button - East (DNT)"] = {
378031,
},
["Oliver on the Shoulder [DNT]"] = {
378042,
},
["Nozdormu Orb Hold [DNT]"] = {
378049,
},
["Newsh Test"] = {
378051,
},
["Wyrm Ping (DNT)"] = {
378059,
},
["Gancho Arcano"] = {
378061,
404204,
},
["Summon Detector (DNT)"] = {
378068,
378069,
},
["Family Reunion (DNT)"] = {
378070,
},
["Khadgar Rescue (DNT)"] = {
378072,
378073,
},
["Tempestade Primeva"] = {
378083,
386914,
417812,
},
["[DNT] Wind Elevator Visual"] = {
378086,
},
["Ventos Ascendentes"] = {
378087,
378088,
389035,
389044,
389045,
389046,
396013,
},
["Chocolate de Bolso"] = {
378093,
},
["Atmosfera Esmagadora"] = {
378095,
378108,
385803,
385864,
386346,
},
["Kill Credit - Passion Q2/3 [DNT]"] = {
378096,
},
["Kill Credit - Passion Q3 [DNT]"] = {
378098,
},
["Newsh Test Two"] = {
378109,
},
["Salto Gélido"] = {
378112,
378113,
},
["Tarasek Carregando Caixas"] = {
378114,
},
["[DNT] Mucklings Arise - 2 - Summon"] = {
378119,
},
["Colisão da Maré"] = {
378128,
378129,
455304,
},
["Reunião para a Vitória"] = {
378134,
378139,
},
["Planeio Falso"] = {
378147,
},
["Check Supplying the Consortium Already Complete [DNT]"] = {
378148,
},
["Casca de Granito"] = {
378149,
},
["Manto Infernal"] = {
378150,
378162,
},
["Salto a Jato Roubado"] = {
378171,
383614,
383653,
383654,
383657,
383658,
},
["Espalhamento de Grãos"] = {
378194,
},
["Making a Gift Bonus Reward Q2 [DNT]"] = {
378195,
},
["Hora Dourada"] = {
378196,
378213,
},
["Marca da Carnificina"] = {
378197,
378208,
378229,
378230,
378235,
},
["Inverno Perpétuo"] = {
378198,
},
["Summon Toddy (Main Entry)"] = {
378200,
},
["Summon Naleidea (Main Entry)"] = {
378201,
},
["Explosão Derretida"] = {
378202,
},
["Ping Toddy Entry (Main)"] = {
378203,
},
["Ping Naleidea Entry (Main)"] = {
378204,
},
["Farpas Afiadas"] = {
378205,
},
["Corrida do Ouro"] = {
378206,
1225876,
},
["Especialista em Treinamento"] = {
378209,
},
["Presa do Caçador"] = {
378210,
378215,
468219,
1220815,
},
["Ouro Deixado"] = {
378214,
378220,
378234,
378982,
},
["Follower Dismiss Ping [DNT]"] = {
378216,
},
["Toxificação"] = {
378218,
378758,
433183,
},
["Vulnerabilidade Derretida"] = {
378221,
},
["Cajado Ch2Q1 Recebido"] = {
378224,
},
["Ajuda do Espírito Ancião"] = {
378225,
378228,
},
["Catering Test (DNT)"] = {
378227,
},
["Kit Visual de Feitiço do Ataque Automático de Dathea"] = {
378231,
},
["Tenacidade de Basran"] = {
378233,
378238,
398064,
},
["Summon Stephanie Turner [DNT]"] = {
378239,
},
["Tuskarr Fishing [DNT]"] = {
378240,
},
["Carry Sack [DNT]"] = {
378242,
399672,
},
["Sentidos da Naja"] = {
378244,
},
["Tentar de Novo"] = {
378247,
378248,
378251,
378395,
378396,
378398,
378452,
381458,
381487,
381488,
},
["Ping Naleidea Entry (Aspects)"] = {
378249,
},
["Summon Naleidea (Aspects)"] = {
378250,
},
["Has Orb [DNT]"] = {
378252,
},
["Atrair Protodragão"] = {
378253,
},
["Atraindo Protodragão"] = {
378254,
378303,
378304,
378305,
},
["Mirada Malévola"] = {
378262,
421965,
421968,
421974,
},
["Fixar Limpeza"] = {
378263,
},
["Making a Gift Bonus Reward Q3 [DNT]"] = {
378264,
},
["Raszageth Dissolve Aura"] = {
378267,
},
["[DNT] Magma Ball Invis Aura"] = {
378276,
},
["[DNT] Fire Wave Visuals"] = {
378284,
},
["Join Demon Creator's Spawn Group [DNT]"] = {
378288,
},
["Hunting Party 002 Aura"] = {
378289,
},
["Hunting Party 003 Aura"] = {
378290,
},
["Hunting Party 004 Aura"] = {
378291,
},
["Hunting Party 005 Aura"] = {
378292,
},
["Hunting Party 006 Aura"] = {
378293,
},
["Hunting Party 007 Aura"] = {
378294,
},
["Hunting Party 008 Aura"] = {
378295,
},
["Hunting Party 009 Aura"] = {
378296,
},
["Hunting Party 010 Aura"] = {
378297,
},
["Hunting Party 011 Aura"] = {
378298,
},
["Hunting Party 012 Aura"] = {
378299,
},
["Kill Credit: Captured ANY Proto-dragon [DNT]"] = {
378300,
},
["Chocolate Gosmento"] = {
378302,
},
["Lambida Grudenta"] = {
378307,
378309,
381908,
},
["Kirin Tor Air Defense (DNT)"] = {
378308,
},
["Fim Ígneo do Rompe-céus"] = {
378310,
},
["[DNT] Summon Magma Rock"] = {
378313,
378389,
},
["Inspiração Selvagem"] = {
378315,
},
["Podridão do Tomo"] = {
378391,
378393,
},
["Proteção Salobra"] = {
378394,
},
["Proteção Elétrica"] = {
378400,
378403,
470976,
},
["Maré Invernal"] = {
378406,
},
["Iniciativa do Dragoneiro"] = {
378409,
388673,
389959,
396957,
},
["Aconselhamento de Uther"] = {
378425,
},
["Visgo Corrosivo"] = {
378426,
},
["Voo Desalijado"] = {
378437,
},
["Raio de Porta Titânica 2"] = {
378439,
},
["Evocar Peixão Enorme"] = {
378440,
388965,
},
["Instintos Selvagens"] = {
378442,
424567,
},
["Determinação Obsidiana"] = {
378444,
},
["Eject (DNT)"] = {
378447,
468719,
},
["Crédito de Instalação Destrancada"] = {
378450,
},
["Terra Dividida"] = {
378454,
455255,
455274,
},
["Inside Thomas's Vista [DNT]"] = {
378455,
},
["Bênção do Quebramundo"] = {
378461,
378462,
},
["Mortalha Nulificadora"] = {
378464,
383610,
383618,
1241352,
},
["[DNT] Eruption - Targetting"] = {
378598,
},
["Tormento Gélido Pesado"] = {
378731,
378746,
378754,
},
["Seta Titânica"] = {
378733,
378735,
},
["Ritual Dracônico"] = {
378734,
},
["Comando Matador"] = {
378740,
},
["Tubarão da Lava"] = {
378741,
391133,
},
["Farpa Purulenta"] = {
382112,
385830,
385838,
},
["Summon Illusion Draconic Ritual [DNT]"] = {
378742,
378763,
},
["Acessando"] = {
378744,
409522,
},
["Bando Atroz"] = {
378745,
378747,
},
["Picada da Naja"] = {
378750,
392296,
},
["Ping Toddy - Hall of Aspects Quest Complete"] = {
378752,
},
["Ira da Devoradora de Tempestade"] = {
378755,
},
["Fervor de Fernando Marco"] = {
378762,
},
["Precisão Fulminante"] = {
378765,
},
["Mira Focalizada"] = {
378767,
391685,
},
["Golpe Mortal Aprimorado"] = {
378769,
385573,
},
["Carregamento Rápido"] = {
378771,
378772,
385646,
},
["Expurgo Maior"] = {
378773,
},
["Inundar"] = {
378776,
378777,
388882,
},
["Laçar Protodraco"] = {
378778,
},
["Talho Febril"] = {
378780,
378781,
},
["Garras de Pedra Esmagadoras"] = {
378787,
},
["Ataque Tempestuoso"] = {
378792,
378793,
396844,
396846,
},
["Catch - Wait"] = {
378802,
},
["Catch - Hold"] = {
378806,
},
["Sombrágil"] = {
378807,
},
["Investida Incandescente"] = {
378811,
426578,
},
["Disfarce Elemental"] = {
378814,
378887,
},
["Catch - Search"] = {
378817,
},
["Conflagração de Magma"] = {
378818,
},
["Catch - Throwing"] = {
378822,
},
["Catch - Impact"] = {
378823,
},
["Preparado Explosivo"] = {
378824,
378827,
378831,
},
["Olho Elemental"] = {
378830,
},
["Mutilação Mágica"] = {
378832,
},
["Seta Supurante"] = {
378835,
392738,
392744,
},
["Escombros Fraturados"] = {
378836,
378858,
378861,
378984,
387941,
387945,
387956,
387962,
388027,
388028,
388036,
388041,
388043,
392856,
392858,
392859,
392860,
392863,
392864,
392866,
392869,
392876,
397620,
397701,
},
["Presença Esmeralda"] = {
378837,
},
["Bênção do Inferno"] = {
378841,
410261,
410263,
410265,
},
["[DNT] Interact Corpse - Effects"] = {
378842,
},
["Inimizade Concentrada"] = {
378845,
},
["Sede Gélida"] = {
378848,
378849,
},
["Saraivada Arcana"] = {
378850,
378851,
384452,
1216250,
1216253,
1242974,
1244985,
1258452,
1258453,
1272965,
1293512,
1293513,
},
["Sair do Abrigo da Guerra"] = {
378852,
},
["Golpe Gelante"] = {
378873,
},
["Munição Pesada"] = {
378910,
426891,
},
["Munição Leve"] = {
378913,
},
["Perfuração Ártica"] = {
378922,
},
["Evocar Guardião Zéfiro"] = {
378926,
},
["Sonho Lúcido"] = {
378935,
378959,
},
["Especialista em Explosivos"] = {
378937,
},
["Arremesso Veloz"] = {
378940,
},
["Pontas Aguçadas"] = {
378948,
},
["Foco da Lança"] = {
378953,
},
["Errou!"] = {
378954,
391407,
423951,
1226243,
1263851,
},
["Ajudante Matador"] = {
378955,
},
["Generic - Quest Credit on Heal Proc 03 - Remove Aura"] = {
378960,
},
["Aliado Energético"] = {
378961,
},
["Dupla Mortífera"] = {
378962,
397568,
},
["Anomalia"] = {
378966,
1263441,
},
["Lufadas de Ohn'ahra"] = {
378967,
388367,
},
["NPC Self Cast Channel:Setting the Defence Quest [DNS]"] = {
378969,
},
["Tombamento Aéreo"] = {
378970,
},
["Generic - Quest Credit on Heal Proc 00 - Aura Applicator"] = {
378972,
},
["Bastião da Luz"] = {
378974,
},
["Dracthyr Starting Experience - Stormwind Gate Scene [DNT]"] = {
378975,
},
["Barreira do Console Principal"] = {
378976,
},
["Ventos de Furacão"] = {
378977,
378978,
},
["Splash [DNT]"] = {
378980,
418089,
},
["Final Conversation Credit"] = {
378981,
},
["Final Conversation Credit Delay"] = {
378985,
},
["Ensinamentos de Lycara"] = {
378988,
378989,
378990,
378991,
378992,
},
["Fúria da Matriarca"] = {
378993,
},
["Impulso Mortal"] = {
378995,
},
["Recuperador"] = {
378996,
},
["Cassetete"] = {
379005,
394119,
},
["Força da Convicção"] = {
379008,
},
["Bolha Arcana do Console"] = {
379016,
},
["Create Spicy Centaur Recipe (DNT)"] = {
379030,
},
["Lançamento de Dragomorfo no Console"] = {
379031,
},
["Uivo Cruel"] = {
379033,
404898,
},
["Visage Form Override Aura [DNT]"] = {
379037,
},
["Canalização de Manipulador Arcano para Console"] = {
379038,
},
["Fé na Luz"] = {
379041,
379043,
},
["Talho Sorvedor"] = {
379044,
},
["Frio Estilhaçante"] = {
379049,
},
["Barreira Congelante"] = {
379052,
379080,
381590,
381591,
},
["Cerveja Fina Dracônica Envelhecida"] = {
379076,
},
["Proteção Restaurativa"] = {
379134,
381246,
391915,
391916,
},
["Potencialização do Selo"] = {
379256,
},
["[DNT] Create Tuesday Item - Tea Leaves"] = {
379377,
},
["Invocação Vivificada"] = {
379391,
},
["[DNT] Create Thursday Item"] = {
379392,
},
["[DNT] Create Sunday Item + Summon"] = {
379393,
},
["Espinhos Lançados"] = {
379395,
379403,
379405,
379407,
},
["Espinhos Vicejantes"] = {
379396,
379422,
},
["Anomalia Excêntrica das Ruínas de Karnthar"] = {
379398,
},
["Crédito de Interação com Registro de Vigia"] = {
379400,
},
["Arremessar Lava"] = {
379404,
379406,
379408,
379410,
381329,
394969,
394970,
394971,
394972,
394973,
},
["Nevoeiro da Decomposição"] = {
379409,
379425,
},
["Evocar Infusor Volátil"] = {
379412,
396000,
},
["Ira do Grande Cajado Potencializado"] = {
379413,
379419,
380483,
390711,
},
["Dragonriding: AdvFlyDown (+AdvFlyDownEnd) + Speed Aura [DNT]"] = {
379415,
},
["Potencializar Grande Cajado"] = {
379417,
392194,
},
["Summon Toddy"] = {
379421,
},
["Presença Desperta"] = {
379423,
},
["Anomalia das Ruínas de Karnthar"] = {
379424,
},
["Pulverização"] = {
379492,
},
["Borrasca Tempestuosa"] = {
379493,
380161,
380163,
},
["Corrente Protetiva"] = {
379494,
381675,
385538,
},
["Lança de Osso Uktulut"] = {
379720,
},
["Summon Illusion Ritual [DNT]"] = {
379757,
},
["Cancel Tuskarr Spear Aura [DNT]"] = {
379787,
},
["Gnoll Daggers in Tuskarr Visual (DNT)"] = {
379890,
},
["[DNT] Fish Interact - Ping 1"] = {
379984,
},
["Veneno Potente"] = {
379985,
380148,
395630,
},
["[DNT] Channel Floating Scroll"] = {
379988,
},
["Hall of Aspects Attacker Ping 2"] = {
379989,
},
["Hall of Aspects Attacker Ping 3"] = {
379990,
},
["Hall of Aspects Attacker Ping 4"] = {
379991,
},
["Hall of Aspects Attacker Ping 5"] = {
379992,
},
["Hall of Aspects Ping Construct"] = {
379997,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Dead)"] = {
379998,
},
["Ímpeto de Aceleração"] = {
379999,
},
["Ímpeto de Acerto Crítico"] = {
380014,
},
["Ímpeto de Maestria"] = {
380015,
},
["Rajadas Residuais"] = {
380016,
385346,
},
["Ímpeto de Versatilidade"] = {
380017,
},
["Aceleração Drenada"] = {
380038,
},
["Acerto Crítico Drenado"] = {
380061,
},
["Maestria Drenada"] = {
380083,
},
["Versatilidade Drenada"] = {
380115,
},
["Tânia do Salão dos Aspectos"] = {
380149,
},
["Blue Dragon Battle (DNT)"] = {
380150,
},
["Kill Credit: Dummy Destroyed [DNT]"] = {
380155,
},
["Cancelar Putrefação do Raide"] = {
380156,
},
["Training Dummy Aura A [DNT]"] = {
380157,
},
["Training Dummy Aura B [DNT]"] = {
380158,
},
["Area Trigger: Staff [DNT]"] = {
380159,
},
["Training Dummy Aura D [DNT]"] = {
380160,
},
["Summon Massive Lunker (cap)"] = {
380168,
},
["Summon Lunker (Lava)"] = {
380169,
},
["Grande Cajado da Guarda-prole Potencializado"] = {
380174,
380176,
380682,
381349,
},
["Pedra da Forja de Ombro do Cofre"] = {
380183,
},
["Pedra da Forja do Baú da Câmara"] = {
380184,
},
["Pedra da Forja da Luva da Câmara"] = {
380185,
},
["Pedra da Forja da Perneira da Câmara"] = {
380186,
},
["Pedra da Forja do Elmo da Câmara"] = {
380187,
},
["Determinação do Cruzado"] = {
380188,
383843,
},
["Serpe Devoradora"] = {
380482,
},
["Calafrio Profundo"] = {
380717,
381006,
381064,
391634,
},
["Channel: Cook Gorloc Eggs (Goblin Male) [DNT]"] = {
380751,
},
["FX Test Breath Channel [DNT]"] = {
380774,
},
["[DNT] Ping Baby"] = {
381236,
},
["Fajuto"] = {
381237,
},
["MAD WITH TREASURE!!!"] = {
381239,
},
["Cosmetic - Lunar Aura"] = {
381242,
},
["Granizo"] = {
381244,
386118,
386120,
386131,
386134,
1247742,
},
["[DNT] MAD WITH TREASURE!!! - Periodic"] = {
381245,
},
["[DNT] Necromancer Cosmetic Aura"] = {
381247,
},
["Escamas Elétricas"] = {
381249,
381250,
389202,
470712,
470715,
1251538,
1251541,
},
["Açoite Elétrico"] = {
381251,
391585,
},
["[DND] Call for Boss"] = {
381252,
},
["Terra Desperta"] = {
381253,
381315,
381486,
382537,
382595,
382776,
382812,
382823,
387347,
392436,
395686,
395960,
397764,
397779,
403209,
},
["Aura de Vínculo do Açoite Elétrico"] = {
381254,
},
["Pergaminho das Vendas"] = {
381258,
384486,
384487,
385197,
},
["I'm a Template Character"] = {
381259,
},
["Local da Investida 001"] = {
381261,
},
["Placa de Artífice"] = {
381262,
381547,
},
["Local da Investida 000"] = {
381263,
},
["Frasco Aerado de Mãos Rápidas"] = {
381264,
381270,
393665,
393689,
393692,
395802,
},
["Local da Investida 002"] = {
381265,
},
["Local da Investida 003"] = {
381267,
},
["Local da Investida 004"] = {
381268,
},
["Local da Investida 005"] = {
381269,
},
["Cancel Charge Auras"] = {
381271,
},
["Garra Curva de Rasgoletal"] = {
381274,
},
["Kid Alert (DNT)"] = {
381283,
},
["Catalogação"] = {
381284,
},
["Summon Kid"] = {
381287,
},
["Pillar of Light"] = {
381291,
},
["Crab Shackle Chain Beam [DNT]"] = {
381295,
},
["Channel: Hold Lantern (Explorers, Uldaman) (Kul Tiran Female Only) [DNT]"] = {
381296,
},
["Oshigol Slap Aura"] = {
381297,
},
["[DNT] Carrying"] = {
381299,
},
["Tambores de Pelego Feral"] = {
381301,
},
["Energia Crescente"] = {
381302,
381306,
384406,
397367,
},
["Repulsão de Soco Gigante"] = {
381303,
},
["Águas do Salto"] = {
381304,
381312,
},
["[DND] JZB Test Spell Channel"] = {
381309,
},
["[DNT] Channel: Read Floating Book (Dragon)"] = {
381314,
},
["[DND] JZB Test Spell Application Tracker"] = {
381316,
},
["Armar Tenda de Gnoll"] = {
381318,
398159,
398162,
398308,
},
["Capturar Energia"] = {
381319,
},
["Canal Operacional do Feixe de Varredura"] = {
381324,
},
["Weapons in Mammoth Visual (DNT)"] = {
381325,
},
["[DNT] Teleport to Seat of the Aspects"] = {
381326,
},
["Forçar Lançamento de Soco"] = {
381327,
},
["[DND] Locked Out"] = {
381330,
},
["Imbuindo Núcleo"] = {
381331,
381333,
381334,
381335,
},
["Remove lantern aura [DNT]"] = {
381336,
},
["[DNT] Channel Arcane"] = {
381337,
},
["Channel: A.F Kay Eat Cupcake [DNT]"] = {
381338,
},
["Pegar Tremulasas Regozijantes"] = {
381339,
},
["Rede de Tremulasa"] = {
381340,
},
["O lançador está canalizando para o console."] = {
381341,
},
["Raio Fulminante de Lathos"] = {
381342,
},
["A Máscara Removida"] = {
381343,
},
["Summon Ice Fishing Pool [DND]"] = {
381348,
},
["[DNT] Pushing Wind - Audio RTPC Aura"] = {
381350,
},
["[DNT] Pushing Wind - Cancel Audio Aura"] = {
381351,
},
["Dracthyr Starting Experience - Orgrimmar Gate Scene [DNT]"] = {
381355,
},
["Pedra de Sais de Rocha"] = {
381363,
},
["Temperos Exóticos Variados"] = {
381364,
},
["Batata Duplamente Assada"] = {
381365,
},
["Quacz com Queijo"] = {
381367,
},
["Cavala Assada"] = {
381368,
},
["Possível Proteína"] = {
381369,
},
["Ensopado de Marisco Azedinho Doce"] = {
381370,
},
["Café da Manhã dos Campeões Dracônicos"] = {
381371,
},
["Salada Extra"] = {
381373,
},
["Cancel Aura (DNT)"] = {
381374,
456482,
456672,
456888,
456949,
463809,
1239737,
},
["Faca de Corte Impossivelmente Afiada"] = {
381375,
},
["Neve em Cone"] = {
381376,
},
["Bolinho de Banha"] = {
381377,
382761,
},
["Bolo Comemorativo"] = {
381378,
382880,
},
["Sentidos Decompostos"] = {
381379,
381387,
381694,
454471,
},
["Guloseima do Filhote Saborosa"] = {
381380,
382909,
},
["Água Condimentada"] = {
381381,
},
["Cuspe de Dragão Delicioso"] = {
381382,
},
["Chá Virabucho"] = {
381383,
},
["Bife de Zapo-de-chifre Calcinado"] = {
381385,
},
["Ovos de Basilisco Mexidos"] = {
381386,
},
["Kebab de Mamute Triplamente Temperado"] = {
381388,
},
["Supostamente Saudável"] = {
381389,
},
["Gossip conversation [DNT]"] = {
381390,
},
["Morte Oportuna"] = {
381391,
},
["Filé de Dentuço"] = {
381392,
},
["Surpresa da Mariposa do Mar"] = {
381393,
},
["Bolo de Peixe Assado no Sal"] = {
381395,
},
["Palitinhos de Peixe Apetitosos"] = {
381396,
},
["Travessa de Frutos do Mar Aromáticos"] = {
381397,
},
["Mix de Frutos do Mar Crepitante"] = {
381398,
},
["Vingança em Prato Frio"] = {
381399,
},
["Corta-língua Milossos"] = {
381400,
},
["Grande Mar Cerúleo"] = {
381402,
},
["Peito de Brúfalo no Bafo"] = {
381403,
},
["Piquenique da Ribeira"] = {
381404,
},
["Deleite de Pato Assado"] = {
381407,
},
["Farpas Gélidas"] = {
381408,
},
["Training Dummy Aura C [DNT]"] = {
381409,
},
["Carne Moída Salgada"] = {
381411,
},
["Biscoito da Sorte Fatídico"] = {
381412,
},
["Ensopado Nutritivo de Yusa"] = {
381413,
382423,
},
["Reverência de Gral"] = {
381415,
},
["Veneração de Gral"] = {
381417,
},
["Devoção de Gral"] = {
381418,
},
["Reserva de Iguarias Dracônicas"] = {
381420,
},
["Scanner Beam SPELL TRIGGER"] = {
381421,
},
["Generic Target Visual [DNT]"] = {
381422,
444832,
458405,
1262684,
},
["Breath Fire [DNT]"] = {
381425,
},
["Ipko Target Visual [DNT]"] = {
381426,
},
["Pillar of Flame Effect [DNT]"] = {
381428,
},
["Start Quest (DNT)"] = {
381433,
381443,
},
["Debug - Print Caster and Target [DND]"] = {
381434,
},
["Chieftain holding Ipko [DNT]"] = {
381435,
},
["Ataque Escaldante"] = {
381438,
},
["[DNT] Teleport to Tyrhold"] = {
381445,
},
["Fishing (Chen Stormstout Pole + Ducky Bobber) [DNT]"] = {
381448,
},
["Aura: Zen Flight [DNT]"] = {
381449,
381456,
},
["Dragonspawn Cast While Moving, Blue [DNT]"] = {
381450,
},
["Princípios do Voo"] = {
381451,
},
["[DNT] Monday Item - Send Event"] = {
381452,
},
["[DNT]Whelpling Despawn"] = {
381453,
},
["10.0 Explorers - Ch1Q3 - No Quest to Give - Ping Naleidea to Leave"] = {
381457,
},
["Create Yusa's Hearty Stew Recipe (DNT)"] = {
381459,
},
["Truque de Bagata"] = {
381463,
381466,
},
["Dragonspawn Pink Sunlasses  [DNT]"] = {
381465,
},
["Personal Spotlight [DNT]"] = {
381467,
},
["Agarrar Potro"] = {
381468,
},
["[DNT] Create Monday Item"] = {
381469,
},
["Totem de Truque de Bagata"] = {
381470,
},
["Fragmento da Lança em Erupção"] = {
381471,
381475,
381484,
381586,
},
["[DNT] Ultimate Cover"] = {
381477,
},
["Dracthyr Reaction to Flight Ping [DNT]"] = {
381478,
},
["Dracthyr Reaction to Fire Breathing Ping [DNT]"] = {
381479,
},
["[DNT] Create Thursday Item - Summon Fish - 2"] = {
381480,
},
["[DNT] Create Thursday Item w/ Summon Spell"] = {
381481,
},
["Forjaflama"] = {
381482,
428605,
},
["Rebaixando"] = {
381490,
381491,
381492,
381493,
388387,
443223,
443224,
443225,
443226,
445892,
},
["Rugido do Despertar"] = {
381497,
381507,
381511,
},
["[DNT] Get Scale"] = {
381498,
},
["Playtest Teleport to Waking Shores"] = {
381499,
381510,
383007,
},
["Desaprender Toda Dragonaria"] = {
381500,
},
["Playtest Teleport to Ohn'ahran Plains"] = {
381505,
},
["Aprender Dragonaria"] = {
381506,
381569,
381571,
},
["Playtest Teleport to Azure Span"] = {
381508,
},
["Playtest Teleport to Thaldraszus"] = {
381509,
},
["Interrupção Nublosa"] = {
381516,
},
["Sopro de Fogo Crepitante"] = {
381525,
381526,
381969,
1312684,
},
["[DNT] Summon Spellwrought Snowman"] = {
381527,
381544,
},
["Telix dos Chifres Tormentosos"] = {
381529,
},
["Kill Credit - Thomas Softheart [DNT]"] = {
381532,
},
["Impactos Pesados"] = {
381535,
381548,
},
["Muco Gelado"] = {
381537,
381538,
},
["[DNT] Passive Arcane Pedestal Visual"] = {
381541,
},
["[DNT] Create Sunday Item - Summon Toad"] = {
381546,
},
["[DNT] Create Sunday Item"] = {
381551,
},
["Stick in Mouth (DNT)"] = {
381554,
},
["Receptáculo Elemental Temporário"] = {
381555,
381581,
381715,
381767,
},
["Ventos Concentrados"] = {
381556,
},
["Evocar Águia do Vento Corrompida"] = {
381557,
},
["Crédito de Missão de Receptáculo Elemental Temporário"] = {
381561,
},
["Coletando Trufa"] = {
381563,
},
["[DNT] Enable Marked for Butchery"] = {
381565,
},
["[DNT] Enable Gash Frenzy"] = {
381566,
},
["[DNT] Enable Bladestorm"] = {
381567,
},
["[DNT] Enable Greater Healing Rapids"] = {
381568,
},
["Erodir"] = {
381570,
},
["[DNT] 10FX Fire Beam -> STATE_OMNI"] = {
381572,
},
["[DNT] Passive Arcane Energy Visual"] = {
381573,
},
["Ataque Sísmico"] = {
381576,
381595,
388883,
},
["Rasgar Magia"] = {
381582,
},
["Sopro Elétrico Voador"] = {
381583,
},
["Kyrakka"] = {
381589,
382478,
382479,
382480,
382520,
382521,
382677,
398294,
398295,
398299,
},
["Trovoada Ribombante"] = {
381593,
},
["[DNT] Enable Ult"] = {
381594,
},
["Cuspe Infernal"] = {
381602,
381605,
381606,
381607,
381862,
381864,
382299,
384494,
1309548,
},
["Aceleração do Relógio de Bolso"] = {
381609,
},
["[DND] Summon Quaking Spike"] = {
381611,
},
["Glaive de Guerra Illidari"] = {
381616,
},
["Versatilidade Ladina"] = {
381619,
},
["Emboscada Aprimorada"] = {
381620,
},
["Corte de Gastos"] = {
381621,
},
["Arremesso Preciso"] = {
381629,
},
["Garrote Aprimorado"] = {
381632,
392401,
392403,
},
["[DNT] In Training Area"] = {
381633,
},
["Venenos Cruéis"] = {
381634,
},
["Ritual Terrano"] = {
381635,
386923,
},
["[DNT] Backup Renewed Proto-Drake"] = {
381636,
},
["Dose Letal"] = {
381640,
},
["Mage Portal"] = {
381642,
},
["Dragon Orb Tracker (DNT)"] = {
381643,
},
["Resplendor Interior"] = {
381644,
386405,
},
["Estado Caótico"] = {
381645,
},
["[DND] Elemental Artifact"] = {
381646,
381762,
},
["Viajante dos Planos"] = {
381647,
},
["[DND] Elemental Artifact Turn In"] = {
381648,
381717,
},
["Observatório do Cimo Celeste"] = {
381651,
},
["Falha Sistêmica"] = {
381652,
},
["Runa Elemental"] = {
381656,
},
["Desaceleração Temporal"] = {
381660,
382801,
383726,
396211,
1230569,
},
["Cosmetic - Holding a Log"] = {
381661,
},
["Tormenta Candente"] = {
381662,
381663,
381670,
},
["Veneno Amplificador"] = {
381664,
383414,
394328,
},
["Cosmetic - Holding a Large Stick"] = {
381665,
},
["Percepção Concentrada"] = {
381666,
381668,
},
["[DND] Elemental Artifact Interact"] = {
381671,
381763,
396926,
396931,
},
["Siga o Fluxo"] = {
381678,
},
["Carregando Energia Instável"] = {
381680,
},
["Finalizar Presa"] = {
381681,
},
["Virada"] = {
381682,
},
["Punhalada Veloz"] = {
381683,
381692,
},
["Transbordamento de Vida"] = {
381684,
381689,
},
["Torvelinho Vivo"] = {
381685,
381701,
384327,
384331,
396075,
},
["Rajadas Instáveis"] = {
381688,
381980,
388557,
388562,
398331,
398335,
},
["Defesa da Tormenta"] = {
381690,
},
["Poder Esmagador!"] = {
381691,
},
["Energia Arcana Estabilizada"] = {
381695,
383491,
},
["Event Timer [DNT]"] = {
381696,
},
["10.0 Explorers - Ch1Q4 - Ping Naleidea to Leave"] = {
381697,
},
["Tempestade Forjada Ignífera"] = {
381699,
381700,
},
["Raio da Plataforma de Salto da Terra para o Fogo"] = {
381702,
},
["10.0 Explorers - Ch1Q5 - Ping Naleidea to Leave"] = {
381703,
},
["Escama de Magmamute Mutante"] = {
381705,
381727,
},
["Cosmetic - Sleep Zzz - Very Small Zs"] = {
381710,
},
["Assustar Zapinhos"] = {
381711,
},
["Dragon Orb Tracker 2H (DNT)"] = {
381712,
},
["Ejetar Zapinhos"] = {
381713,
},
["Nuvem de Chuva Triste"] = {
381714,
},
["Chapéu Bacana"] = {
381716,
381719,
},
["Temporary Elemental Vessel Quest Credit"] = {
381718,
},
["[DNT] Vision of the Past"] = {
381722,
389172,
403792,
403960,
408613,
},
["Loot Supplies - No Spawn (DNT)"] = {
381723,
},
["[DNT] Summon Rift - 1a - Timelings"] = {
381728,
},
["[DNT] Summon Rift - 1b - Timeling + Quillboar"] = {
381730,
},
["[DNT] Summon Rift - 3a - Corgi"] = {
381733,
},
["Pedra do Protetor Ancestral"] = {
381734,
},
["[DNT] Summon Rift - Exit"] = {
381735,
},
["Dragonetes no Barbante"] = {
381736,
},
["[DNT] Summon Rift - 2a - Raptor"] = {
381739,
},
["[DNT] Summon Rift - 4a - Murloc"] = {
381744,
},
["Vínculo Primordial"] = {
381755,
1279819,
},
["Batida de Tentáculo Mutante"] = {
381760,
},
["Maldição do Permafrio"] = {
381765,
},
["Espólios de Neltharus"] = {
381766,
381768,
381954,
381955,
381956,
381957,
},
["Fortitude dos Kalu'ak"] = {
381769,
},
["[DND] Summon Eruption"] = {
381771,
},
["Fluxo Fundente"] = {
381776,
381777,
},
["Chamas do Senhor do Fogo"] = {
381784,
},
["Mais Além"] = {
381787,
},
["Míssil da Terra"] = {
381791,
},
["Investida com Salto do Fogo para a Terra"] = {
381792,
},
["Imunidades da Plataforma de Salto Titânica"] = {
381793,
},
["Eliminar Imunidades da Plataforma de Salto Titânica"] = {
381794,
},
["Visual da Plataforma de Salto Titânica"] = {
381795,
},
["Investida com Salto da Terra para o Fogo"] = {
381796,
},
["Receita de Zoldyck"] = {
381798,
},
["Lâminas Dracotemperadas"] = {
381801,
},
["Chacina Indiscriminada"] = {
381802,
385747,
385754,
},
["[DNT] Dragon Glyph"] = {
381814,
},
["Totem de Decomposição"] = {
381821,
382066,
},
["Raszageth Debug - Kill Elementals"] = {
381829,
},
["[DNT] Summon Rift - 2b - Raptor + Timeling"] = {
381831,
},
["[DNT] Summon Rift - 3b - Timelings + Corgi"] = {
381832,
},
["[DNT] Summon Rift - 4b - Timelings + Murloc"] = {
381833,
},
["Força Súbita"] = {
381836,
},
["Detonação da Terra"] = {
381837,
394730,
394731,
},
["[DND] Quest Tracking Data Storage"] = {
381841,
},
["Ice Burrow [DNT]"] = {
381842,
},
["Enviar Ping para Fuga de Naleideia"] = {
381844,
},
["Audácia"] = {
381845,
386270,
},
["Mãos Velozes"] = {
381846,
},
["Protótipo de Estrutura de Barda Finalizado"] = {
381848,
},
["Protótipo de Barda de Explorador Finalizado"] = {
381849,
},
["[DNT] Wiggly Plant Pully Thing Pull Complete"] = {
381851,
},
["Atravessando..."] = {
381853,
381854,
381855,
385795,
385796,
385797,
385798,
385799,
385800,
},
["Muróculos"] = {
381856,
},
["Coletar de Energia"] = {
381858,
},
["Dríade Honorária"] = {
381859,
},
["[DNT]Summon Whelpling"] = {
381861,
381904,
381905,
381906,
381907,
},
["Tempestade de Vento Voraz"] = {
381863,
},
["Brasas Flamejantes"] = {
381866,
381868,
384773,
1312669,
},
["[DNT] Pulling Wiggly Plant Pully Thing - Beam"] = {
381869,
},
["Cultivo do Piloto Aéreo"] = {
381870,
},
["Caçada do Piloto Aéreo"] = {
381871,
},
["Segundo Assento"] = {
381873,
},
["[DND] Stolen Supplies Target"] = {
381875,
},
["[DNT] Talk to Thomas - Wonders of the World"] = {
381876,
},
["Vigor de Combate"] = {
381877,
},
["Manobras Astutas"] = {
381878,
},
["Perda da Inibição"] = {
381879,
},
["[DND] Reclaimed Supplies"] = {
381880,
},
["[DNT] NPC Beam - 2 - UI Override Button"] = {
381886,
},
["[DNT] NPC Beam - 1 - Area Trigger"] = {
381889,
},
["[DNT] Photography Mode - Anim 1"] = {
381890,
},
["[DNT] Photography Mode"] = {
381891,
},
["Algibeira Podre"] = {
381893,
},
["Ruined Wagon [DNT]"] = {
381896,
},
["Blaster Ping (DNT)"] = {
381897,
},
["Feliz!"] = {
381899,
},
["Fornecedor de Biscoitos"] = {
381902,
},
["Capturado pelo Vento Voraz"] = {
381909,
},
["[DNT] Rira Energy Controller"] = {
381910,
},
["TDY Test Spell (DNT)"] = {
381912,
},
["Prevent Kick (DNT)"] = {
381917,
},
["Holding Umbrella [DNT]"] = {
381919,
},
["Mote Disappears [DNT]"] = {
381920,
381963,
},
["Ouroboros"] = {
381921,
387350,
},
["Artífice Temporal"] = {
381922,
},
["Inalador de Almas Zapeacelera"] = {
381924,
387246,
403879,
},
["Create Air Soul (DNT)"] = {
381925,
},
["Create Earth Soul (DNT)"] = {
381926,
},
["Create Fire Soul (DNT)"] = {
381927,
},
["Create Frost Soul (DNT)"] = {
381928,
},
["Câmara Magmática"] = {
381932,
381933,
},
["Clarão do Raio"] = {
381936,
},
["[DNT] Ping Celormu 1"] = {
381942,
},
["[DNT] Ping Celormu 2"] = {
381943,
},
["[DNT] Ping Celormu 3"] = {
381944,
},
["Meridienjoo"] = {
381947,
},
["[DNT] NPC Beam - 3 - Cancel Auras"] = {
381948,
},
["[DNT] TEST Pose Anim Kits"] = {
381961,
},
["[DNT] Teleport to Titan Door"] = {
381970,
},
["Defeated [DNT]"] = {
381972,
},
["Channel: Sandstorm [DNT]"] = {
381975,
},
["Perched Sideways on Tree (DNT)"] = {
381976,
},
["Manifest Evil Presence"] = {
381977,
},
["[DNT] Dragonspawn Casting - Crate Hold"] = {
381979,
384599,
},
["[DNT] Path Marker"] = {
381981,
383148,
388096,
398923,
},
["In Range of Dragonspawn Yelling [DNT]"] = {
381983,
},
["10.0 Explorers - Ch1 - Naleidea Offers Next Steps and then Leaves"] = {
381984,
},
["Cortes Precisos"] = {
381985,
},
["Alchemical Breakthrough Bonus Potions (DNT)"] = {
381986,
},
["Alchemical Breakthrough Bonus Phials (DNT)"] = {
381987,
},
["Sorte Grande"] = {
381989,
1214937,
},
["Execução Sumária"] = {
381990,
},
["10.0 Explorers - Ch1Q3 - Naleidea Offers Next Steps and then Leaves"] = {
381992,
},
["10.0 Explorers - Ch1Q4 - Naleidea Offers Next Steps and then Leaves"] = {
381994,
},
["10.0 Explorers - Ch1Q5 - Naleidea Offers Next Steps and then Leaves"] = {
381995,
},
["Reunion Scene (DNT)"] = {
381997,
},
["Otter Water Jump (DNT)"] = {
381999,
},
["Bocarra Escaldante"] = {
382002,
382005,
},
["Quaking Cavern [DNT]"] = {
382004,
},
["Cave In [DNT]"] = {
382006,
},
["Picareta de Arremesso de Hefesta"] = {
382013,
},
["Abandon Q66729 (DNT)"] = {
382014,
},
["Acariciando..."] = {
382016,
},
["Toque Velado"] = {
382017,
},
["Transbordamento da Maré"] = {
382018,
},
["Arma Terraviva"] = {
382021,
382022,
382023,
382024,
},
["Arma de Labaredas Aprimorada"] = {
382027,
382028,
},
["Maestria Totêmica da Água"] = {
382030,
},
["Rannan aprimora o M.A.S.S.A."] = {
382031,
},
["Câmara do Eco"] = {
382032,
},
["Escudos Irrompentes"] = {
382033,
},
["J.A.M."] = {
382034,
},
["Summon Tinnak [DND]"] = {
382037,
},
["Elementos Pulsantes"] = {
382042,
382043,
},
["Ondas Contínuas"] = {
382046,
},
["[DNT] Spectral Camera"] = {
382047,
},
["Coração Rachado de Umbracrânio"] = {
382052,
},
["Arcano Instável"] = {
382055,
},
["Quest Controls [DNT]"] = {
382057,
},
["Distúrbio de Uldaman"] = {
382059,
},
["Defesa Aérea"] = {
382060,
},
["Comando: Buscar"] = {
382061,
382070,
382077,
382121,
384982,
},
["Summon: Survey Disc [DNT]"] = {
382063,
},
["Croaker Name Override [DNT]"] = {
382064,
},
["Ejetar Barril de Zapo"] = {
382065,
},
["Zapinho Puxador"] = {
382068,
},
["Energias Carrilhantes"] = {
382074,
},
["Energias Sibilantes"] = {
382075,
},
["Energias Canoras"] = {
382076,
},
["Marca da Terra do Encarnado"] = {
382078,
},
["Marca de Gelo do Encarnado"] = {
382079,
},
["Marca do Fogo do Encarnado"] = {
382080,
},
["Inspiração da Terra"] = {
382081,
},
["Inspiração do Gelo"] = {
382082,
},
["Inspiração das Chamas"] = {
382083,
},
["Vaporizador de Pragas"] = {
382084,
383079,
392624,
392625,
},
["Devoto Primevista"] = {
382085,
},
["Choques Elétricos"] = {
382086,
382089,
},
["Improve Harpoon Rope [DND]"] = {
382088,
},
["Inspiração Alquímica"] = {
382093,
},
["Força Concussiva"] = {
382094,
},
["Weeding [DNT, UNUSED]"] = {
382099,
},
["Raio de Conduíte"] = {
382100,
},
["Tomo Negro Antigo"] = {
382104,
384144,
385183,
385207,
},
["Vagem Repleta de Vida"] = {
382108,
384646,
385999,
},
["Seta de Sentinela"] = {
382111,
},
["Arremesso do Gêiser"] = {
382115,
},
["Ídolo da Decomposição Pura"] = {
382116,
388603,
388606,
388608,
388611,
},
["[DNT] The Duck's Hat"] = {
382117,
},
["Archote de Signoll Frenético"] = {
382119,
395874,
395875,
},
["Fulminação Primeva"] = {
382120,
},
["Roubo de Poder"] = {
382126,
},
["Teia Cristalina"] = {
382130,
394618,
},
["Ardil da Morte de Diamante"] = {
382132,
397405,
397407,
397510,
397511,
397746,
},
["Postura Elemental: Gelo"] = {
382133,
},
["Isca de Criatura Esquiva"] = {
382134,
383132,
442652,
442680,
},
["Cancelar Repulsão"] = {
382138,
},
["Chifre de Raide da Terra Natal"] = {
382139,
387777,
},
["Matriz Ressonante"] = {
382141,
383888,
384037,
384792,
},
["Baralho Infernal"] = {
382147,
},
["Egg Sparkles [DNT]"] = {
382158,
},
["Chamar Bicho Agradecido"] = {
382159,
},
["Relógio do Hospedeiro"] = {
382161,
},
["Evocar Grupo de Caça"] = {
382163,
382164,
},
["[DNT] Pose"] = {
382165,
},
["[DND] Reclaimed Supplies Credit"] = {
382166,
},
["Zapo Festeiro"] = {
382170,
},
["Ovelha do Rebanho"] = {
382176,
},
["Esmagamento Arcano"] = {
382179,
388332,
423688,
1230093,
},
["Gerar Banquete de Bichos"] = {
382180,
},
["Teleport to Embassy [DNT]"] = {
382181,
},
["Melancolia Iminente"] = {
382182,
},
["Cuidados Oferecidos"] = {
382183,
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
["Procurar Poder"] = {
382188,
},
["Evocar Vento Voraz"] = {
382189,
},
["Procurar Aliados"] = {
382190,
},
["Onda Primordial Aprimorada"] = {
382191,
},
["Procurar Perigo"] = {
382192,
},
["Disco de Sondagem"] = {
382193,
},
["Afinidade do Lobo Ancestral"] = {
382197,
},
["Jump: Dragonriders (JDA)"] = {
382199,
},
["Start RTC: Dragonriders [DNT]"] = {
382200,
},
["Concentração Totêmica"] = {
382201,
1249675,
},
["Jump Down (JDA)"] = {
382203,
},
["Jump: Djaradin (JDA)"] = {
382204,
},
["Jump: Primalists (JDA)"] = {
382205,
},
["Start RTC: Djaradin [DNT]"] = {
382206,
},
["Start RTC: Primalists [DNT]"] = {
382207,
},
["Clear CDs [DNT]"] = {
382210,
382211,
},
["Ventos de Al'Akir"] = {
382215,
382216,
},
["Pisada Ampla"] = {
382233,
},
["Letalidade"] = {
382238,
1259922,
},
["Assassino a Sangue-frio"] = {
382245,
},
["Livro em Chamas"] = {
382248,
},
["[DNT] Crystal Beam - East - 2 - UI Override Button"] = {
382254,
},
["[DND] Winter Veil Tree Area Trigger"] = {
382255,
},
["Poeira Arcana"] = {
382259,
},
["Orbe da Devastação"] = {
382261,
382262,
418112,
},
["Dummy aura - argali clone applies aura that is despawn timer, 10 sec [DNT]"] = {
382263,
},
["Roubo Temporal"] = {
382264,
382279,
},
["Investida Veemente"] = {
382265,
382267,
382274,
382276,
382277,
382278,
},
["Regeneração de Laçar Protodraco"] = {
382271,
},
["[DNT] Console Activate"] = {
382273,
},
["Lâmina Consagrada"] = {
382275,
382522,
404834,
407475,
462970,
},
["[DNT] Spark Waiting"] = {
382283,
},
["[DNT] Flag Achievement Tracking Quest"] = {
382284,
},
["[DNT] Summon Trilvarus"] = {
382285,
},
["Pôr Bandeira"] = {
382287,
388269,
1275626,
},
["Bandeira do Cartógrafo"] = {
382288,
},
["Raciocínio Rápido"] = {
382297,
},
["[DNT] Ritual Olias Rivershaw"] = {
382304,
},
["Arcanocristalização"] = {
382307,
382963,
},
["Pisada Potencializada"] = {
382308,
},
["Fisher Photo Eligibility [DNT]"] = {
382313,
382314,
},
["Arma Terraviva Aprimorada"] = {
382315,
},
["Extensores de Manga Superdesenvolvidos"] = {
382317,
},
["Munhequeiras Desnecessariamente Complexas"] = {
382318,
},
["Manilhas Complicadas"] = {
382319,
},
["Protetores de Pulso Difíceis"] = {
382320,
},
["Carga de Desconstrução Primeva"] = {
382322,
384382,
384434,
386507,
},
["Granada de Graxa"] = {
382323,
384141,
392612,
392613,
},
["Gambiarra: Sopro de Neltharion"] = {
382324,
},
["Pinhão de Propulsão de Projétil"] = {
382325,
385775,
385939,
385942,
386127,
386136,
},
["Mira de Ataque Térmica Avançada"] = {
382326,
386152,
386153,
386154,
386156,
386157,
386158,
386159,
},
["Pacote de Fogos de Artifício"] = {
382327,
},
["S.A.L.V.A.D.O.R."] = {
382328,
385817,
385819,
385820,
394109,
394114,
},
["Amiga do Pescador de Khaz'gorita"] = {
382329,
},
["Lata de Combustão de Criaturas"] = {
382330,
386690,
386691,
386768,
386771,
386776,
386790,
386792,
386835,
386836,
386837,
386838,
},
["I.S.C.A.P.A.T.O."] = {
382331,
386273,
386279,
386313,
386315,
},
["Granada de Distorção Grudenta"] = {
382333,
384534,
384535,
384536,
384537,
384607,
384608,
386551,
},
["Gambiarra: Torretalarme"] = {
382334,
},
["Revoada Fulgurante Verde"] = {
382335,
383731,
},
["A.J.U.D.A."] = {
382336,
},
["Bancada de Trabalho do Faz-tudo Portátil"] = {
382337,
384908,
},
["Bancada de Laboratório de Alquimista Portátil"] = {
382338,
384907,
},
["Algibeira de Minério Agitalodo Sem Fundo"] = {
382339,
},
["Tesoura de Tecido de Khaz'gorita Elastomérica"] = {
382340,
},
["Capacete do Explorador de Khaz'gorita"] = {
382341,
},
["Grampos de Khaz'gorita do Lapidário"] = {
382342,
},
["Deslocador Gravitacional"] = {
382343,
384495,
384496,
384501,
384515,
384516,
384518,
384519,
},
["Gambiarra: Circuito Aterrado"] = {
382344,
},
["Fusíveis de Segurança Variados"] = {
382345,
},
["Fios Amarrados Aleatórios"] = {
382346,
},
["Seta Maléfica"] = {
382347,
382410,
382412,
},
["Turbinador Sobrecarregado"] = {
382348,
},
["Unidade de Prevenção de Falha Crítica"] = {
382349,
384341,
},
["Chave de Segurança Calibrada"] = {
382350,
},
["Magazine de Dardos Curativos"] = {
382351,
385347,
415446,
},
["Botão J.A.G.A.N.H.E.I. Tipo 10"] = {
382353,
384068,
384071,
},
["Caixote com Tique-taque Suspeito"] = {
382354,
},
["Lata de Combustão de Criaturas Taca-fácil"] = {
382355,
386839,
386840,
386841,
386842,
386843,
386844,
},
["Deslocador Gravitacional Taca-fácil"] = {
382356,
386582,
386584,
386585,
386587,
386588,
386589,
},
["Carga de Desconstrução Primeva Taca-fácil"] = {
382357,
386521,
386523,
},
["Caixote com Silêncio Suspeito"] = {
382358,
},
["Gambiarra: Supercolidotron"] = {
382359,
},
["Equipamento Muito Afiado"] = {
382361,
},
["Equipamento de Tique Rápido"] = {
382362,
},
["Equipamento Meticulosamente Ajustado"] = {
382363,
},
["Roda Dentada Para Todos os Tamanhos"] = {
382364,
},
["Foguetes Completamente Seguros"] = {
382365,
386243,
386245,
386246,
},
["Pilha de Agulhas Infinita"] = {
382366,
386252,
386254,
386255,
386322,
386324,
386364,
386365,
386366,
386367,
},
["Gerador de Buraco de Serpe: Ilhas do Dragão"] = {
382367,
},
["Emissor Precipitador Centralizado"] = {
382368,
},
["Emulador Ambiental"] = {
382369,
},
["Óculos Risonhos"] = {
382370,
384585,
},
["Revirar a Sucata"] = {
382374,
},
["Punhado de Rolos de Serevita"] = {
382375,
},
["Bobina de Mola de Choque"] = {
382376,
},
["Pó Explosivo da Queima Perene"] = {
382377,
},
["Engrenagem Lubrificada"] = {
382378,
},
["Capacitor de Arco Voltaico"] = {
382379,
},
["Chassi de Máquina Reforçado"] = {
382380,
},
["Óptica de Qualidade Garantida"] = {
382383,
},
["Amplificadores de Marco"] = {
382384,
},
["Mira Certeira Letal"] = {
382385,
},
["Supralupas Estabilizadas da Sentinela"] = {
382386,
},
["P.E.W. x2"] = {
382387,
},
["Lentes Oculares Leves"] = {
382388,
},
["Projetores de Visão Periférica"] = {
382389,
},
["Visores da Selva Oscilante"] = {
382390,
},
["Binóculos Prontos para o Combate"] = {
382391,
},
["Capacete do Explorador de Dracônio"] = {
382392,
},
["Algibeira de Minério Crostapétrea Sem Fundo"] = {
382393,
},
["Amigo do Pescador de Dracônio"] = {
382394,
},
["Ferrolhos de Dracônio do Lapidário"] = {
382395,
},
["Tesoura de Tecido de Dracônio Elastomérica"] = {
382396,
},
["Rebimboca Encapsulada de Dracônio"] = {
382397,
},
["Amplificador de Ondas Cerebrais de Dracônio"] = {
382398,
},
["Rebimboca Encapsulada de Khaz'gorita"] = {
382399,
},
["Amplificador de Ondas Cerebrais de Khaz'gorita"] = {
382400,
},
["Gambiarra: Deslocador de Avião"] = {
382401,
},
["Caleidoscópio Giroscópico"] = {
382402,
385765,
385860,
385885,
385886,
385891,
385892,
},
["Revoada Fulgurante Azul"] = {
382403,
383728,
},
["Revoada Fulgurante Vermelha"] = {
382404,
383730,
},
["Arma de Pé Dracônica"] = {
382405,
},
["Silenciador Neural V3"] = {
382407,
384129,
},
["Recalibrador Atômico"] = {
382408,
384911,
},
["Conversation Aura: Talk/Point/Roarr [DNT]"] = {
382409,
},
["Calafrio Desperto"] = {
382414,
384694,
385811,
},
["Dança Revigorante"] = {
382415,
384613,
384615,
384624,
384682,
384684,
},
["Vigia"] = {
382416,
},
["Black Dragon Ghost Cosmetic [DNT]"] = {
382420,
},
["Seta Tempestuosa Rancorosa"] = {
382426,
},
["Grande Banquete dos Kalu'ak"] = {
382427,
},
["Rixa"] = {
382428,
388550,
},
["Arpão de Rubi"] = {
382429,
},
["Santificação"] = {
382430,
382492,
424616,
424622,
432977,
433671,
},
["[DND] Tool Visual"] = {
382432,
},
["Cantipútrido"] = {
382435,
382444,
382448,
},
["Porcupine Hide Emote [DNT]"] = {
382438,
},
["[DNT] Fire Prof Gear Conversation"] = {
382439,
},
["[DNT] Launch Boulder"] = {
382451,
},
["Pote de Visgo Excedente"] = {
382452,
383129,
},
["[DNT] Warn Flyer"] = {
382453,
},
["Golpe Disruptor"] = {
382454,
1320361,
},
["Inferno Fumegante"] = {
382455,
},
["[DNT] Tuskarr Kite Master"] = {
382456,
},
["[DNT] Olias Finish Ritual"] = {
382457,
},
["Consequência Ressoante"] = {
382458,
},
["[DNT] Hit by Rock"] = {
382464,
},
["Ferramenta de Energização"] = {
382465,
},
["União com as Ilhas"] = {
382466,
},
["[DNT] Summon Spark"] = {
382467,
},
["[DNT] Spark Maintain"] = {
382468,
},
["[DNT] Investigate Spark"] = {
382469,
},
["Fuga das Ovelhas"] = {
382470,
383566,
},
["Axebeak Holding Fruit [DNT]"] = {
382472,
},
["[DNT] Luna Periodic Test"] = {
382473,
},
["Surto de Decomposição"] = {
382474,
},
["10.0 Quest - Plains - Toy - Rock of Appreciation - Summon - Feast of Appreciation - Feast"] = {
382475,
},
["Gelo Rígido"] = {
382481,
},
["[DNT] Cancel Follow"] = {
382485,
382491,
},
["[DNT] Pandaren Kite Master"] = {
382486,
},
["Cosmetic: Wind Vortex [DNT]"] = {
382487,
385937,
},
["Tomo de Antônidas"] = {
382490,
},
["Tomo de Rhonin"] = {
382493,
},
["Channel: Earth to Multiple Targets [DNT]"] = {
382494,
},
["Cosmetic: Earth State [DNT]"] = {
382495,
},
["Marca de Detecção de Anomalia I"] = {
382498,
382499,
},
["Target Objects [DNT]"] = {
382500,
},
["Burlar Mecanismo"] = {
382501,
382502,
},
["Preparado Sombrio"] = {
382504,
},
["Toddy's Torch [DNT]"] = {
382510,
},
["Finalizações Sombrias"] = {
382511,
},
["Achar Ponto Fraco Aprimorado"] = {
382512,
},
["Sem rastros"] = {
382513,
},
["Finalidade"] = {
382525,
395717,
395718,
395721,
395722,
},
["Golpes Furiosos"] = {
382529,
390354,
},
["[DNT] Scaps Pot Stuck on Head"] = {
382531,
},
["Vehicle Defense (DNT)"] = {
382534,
382535,
382635,
382637,
},
["[DNT] Ooze Explosion"] = {
382540,
},
["Yes to Picking Up Kit [DNT]"] = {
382543,
},
["Primalist Death [DNT]"] = {
382544,
421410,
},
["Canalização de Tharohn para o Console"] = {
382546,
},
["Ferramenta Energizada"] = {
382547,
},
["[DNT] Charged Focus"] = {
382548,
},
["Ganhos Dolorosos"] = {
382549,
382551,
},
["Passagem das Estações"] = {
382550,
},
["Cascaferro Aprimorada"] = {
382552,
},
["Tempestade de Raiva"] = {
382555,
382556,
},
["Pacificação Temporária"] = {
382557,
},
["Egg Wagon Post Summon Ping [DNT]"] = {
382560,
},
["Barreira de Gelo Maciça"] = {
382561,
},
["Sad Kits [DNT]"] = {
382562,
},
["[DNT] Thomas New Bottle Cleanup"] = {
382568,
},
["Reduplicação"] = {
382569,
},
["Tempestade de Insetos"] = {
382570,
382572,
},
["Desprezo de Tyr"] = {
382576,
},
["Photo Spot Visual 1 [DNT]"] = {
382594,
},
["Disparo Lampejante"] = {
382598,
382617,
384287,
},
["Photo Spot Visual 2 [DNT]"] = {
382599,
},
["Photo Spot Visual 3 [DNT]"] = {
382600,
},
["Summons Wind Eagles (DNT)"] = {
382603,
},
["Tocado pelo Espírito"] = {
382605,
},
["Arcane Explosion - Rannan"] = {
382606,
},
["Camera Use Silence [DNT]"] = {
382608,
},
["[DNT] Conversation Ping"] = {
382610,
393409,
422472,
427571,
448289,
465441,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 2, Up 1)"] = {
382619,
},
["[DNT] Ping Boat 1"] = {
382626,
},
["[DNT] Dropping Bronze Crystal"] = {
382629,
},
["Start Flowers Conversation [DNT]"] = {
382631,
},
["Start Seeds Conversation [DNT]"] = {
382633,
},
["Start Fruit Conversation [DNT]"] = {
382636,
},
["[DNT] Chance to Start Conversation"] = {
382641,
},
["Kill Credit: Deaddrop Dropped [DNT]"] = {
382643,
},
["Summon Spheres (DNT)"] = {
382651,
},
["Tormenta Espiralante"] = {
382656,
382658,
},
["Cosmetic - Bear Swipe (DNT)"] = {
382659,
},
["Channel: Hold Dragon Tablet (+Broom) [DNT]"] = {
382660,
},
["Channel: Control Magical Tools (Arcane) [DNT]"] = {
382661,
},
["[DNT] Spark Transition"] = {
382664,
},
["Lightning Beam (DNT)"] = {
382665,
},
["Arcane Beam (DNT)"] = {
382666,
},
["Projétil de Raszageth"] = {
382668,
},
["Raszageth Ping (DNT)"] = {
382669,
},
["Flecha da Ventania"] = {
382670,
386016,
386017,
386020,
386023,
386035,
386037,
392151,
},
["Storm Sphere (DNT)"] = {
382672,
382675,
},
["Explosão da Tempestade"] = {
382673,
},
["Storm Target Ping (DNT)"] = {
382674,
},
["Evocar Dragonete Rubi"] = {
382680,
382681,
},
["[DNT] Tuskarr kid wearing gnoll backpack"] = {
382689,
},
["[DNT] Trainee Spawn RP"] = {
382690,
},
["Set Health 33%, Stop Regen - Self [DNT]"] = {
382691,
1224455,
},
["[DNT] Gnoll Kid Wear Glasses"] = {
382693,
},
["Chat Bubble"] = {
382694,
382695,
},
["Batida do Baluarte"] = {
382696,
},
["World RP Complete"] = {
382697,
382698,
},
["End of RTC: Raszageth [DNT]"] = {
382699,
},
["World RP Restriction Aura"] = {
382703,
},
["Recompor Escamas"] = {
382704,
},
["World RP Cancel Aura"] = {
382706,
},
["Guarda Vulcânica"] = {
382708,
397010,
425030,
430029,
430031,
},
["Baralho: Em Recarga"] = {
382716,
},
["10.0 Summon Invisible Waypoint on Self"] = {
382718,
},
["Dano Fumegante"] = {
382719,
},
["[DNT] Call for help"] = {
382722,
},
["[DNT] Kill Credit Artisan's Flyer 1"] = {
382724,
},
["[DNT] Kill Credit Artisan's Flyer 2"] = {
382725,
},
["[DNT] Kill Credit Artisan's Flyer 3"] = {
382726,
},
["Neve no Cone"] = {
382729,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
