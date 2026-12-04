local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Mãos Extras"] = {
352760,
352761,
1255591,
},
["Brasa Explosiva"] = {
1242010,
},
["Vingador"] = {
352771,
352783,
363183,
},
["[DNT] Summon Wild Hunt Guardian"] = {
352775,
352777,
352784,
352785,
},
["[DNT] Base Titanic Gaze Vis"] = {
352776,
},
["Pedra de Fenda Desequilibrada"] = {
352788,
353628,
354799,
},
["Mangual de Brasas"] = {
352793,
},
["Confortado"] = {
352794,
361217,
456858,
},
["Maw Blast (DNT)"] = {
352797,
352801,
},
["Sair da Fenda"] = {
352798,
355691,
},
["Coletado"] = {
352799,
},
["Quest Launch - Focusing the Eye [DNT]"] = {
352804,
},
["Foco de Ânima"] = {
352807,
},
["Acabou o Tempo"] = {
352808,
},
["Vínculos da Irmandade"] = {
352810,
},
["Spectral Attendant [DNT]"] = {
352815,
},
["[DNT] Grant Keystone"] = {
352816,
},
["Truque da Lunamora: Encolher"] = {
352817,
},
["Truque da Lunamora: Crescer"] = {
352818,
},
["Scholar Illusion [DNT]"] = {
352821,
353061,
},
["Scholar Casting FX [DNT]"] = {
352825,
352851,
},
["Orbe do Escrutínio"] = {
352827,
},
["[DNT] Guard Stand"] = {
352828,
},
["Carregando Botão"] = {
352832,
},
["Bolvar Discussion (DNT)"] = {
352835,
},
["Pegando Gentilmente"] = {
352839,
},
["Aprisionar Almas"] = {
352847,
352850,
},
["Impacto Afogador"] = {
352849,
},
["Moriaz, a Vermelha"] = {
352853,
},
["Cosmetic - Helya Casting"] = {
352855,
},
["Cosmetic - Primus Casting"] = {
352856,
},
["Juntos Novamente"] = {
352859,
},
["Botão"] = {
352860,
},
["Recompensa do Rival Desacorrentado"] = {
352862,
355026,
355033,
355036,
355040,
},
["Recompensa do Combatente Desacorrentado"] = {
352863,
355028,
355034,
355037,
355042,
},
["Recompensa do Desafiante Desacorrentado"] = {
352866,
355025,
355031,
355035,
355038,
},
["Tesouro do Gladiador Desacorrentado"] = {
352867,
},
["Recompensa do Duelista Desacorrentado"] = {
352869,
},
["[DNT] Summon Uther"] = {
352873,
},
["Runecarver Returns (DNT)"] = {
352877,
},
["Dócil"] = {
352880,
},
["Teach Taxi Node (DNT)"] = {
352889,
},
["Keeper's Respite Meeting (DNT)"] = {
352890,
},
["1º Andar"] = {
352894,
},
["2º Andar"] = {
352895,
},
["3º Andar"] = {
352896,
},
["4º Andar"] = {
352897,
},
["5º Andar"] = {
352898,
},
["Canhão de Impacto"] = {
352906,
363483,
},
["I Can Drain This Devourer [DNT]"] = {
352904,
},
["9.1 Soul River - FX - Chicken - Terragrue - Aura - EZ"] = {
352913,
},
["[DNT] Maw Blast Instakill"] = {
352920,
},
["Coletar Magma"] = {
352934,
352935,
352945,
},
["Impávido"] = {
352937,
352941,
352942,
352943,
352944,
355332,
431870,
},
["Autorreposição"] = {
352948,
},
["Reflexos Bons"] = {
352949,
354590,
},
["Armadilha de Arame Farpado"] = {
352953,
},
["Harmonizado com Ânima"] = {
352959,
352960,
},
["Matador de Elite"] = {
352961,
352963,
352964,
},
["Mexer com o Destino"] = {
352966,
352967,
352968,
356164,
},
["Saqueador de Ânima"] = {
352972,
355374,
355375,
355626,
},
["Herói dos Pontos"] = {
352973,
},
["Nova Potencializada"] = {
352975,
},
["Chapter 3 Notes (DNT)"] = {
352983,
},
["Potencializado pelos Elementos"] = {
352985,
},
["Eye of the Jailer Personal Phase (DNT)"] = {
352992,
},
["Sombra de Lunamora"] = {
352995,
353055,
353056,
},
["Maw Wall [DNT]"] = {
352996,
},
["Play RTC: TEMP Helya Conversation (DNT)"] = {
353008,
},
["Play RTC: TEMP Helya Message (DNT)"] = {
353009,
},
["Play RTC: TEMP Helya (DNT)"] = {
353010,
},
["Credit - Ilskahorn Used  [DNT]"] = {
353011,
},
["Blow Ilskahorn [DNT]"] = {
353013,
},
["Periodic Push - Overhearing Here (DNT)"] = {
353018,
},
["Periodic Push - Birds of a Feather (DNT)"] = {
353019,
},
["Ping Maldraxxi Troop 1 (DNT)"] = {
353020,
},
["Ping Maldraxxi Troop 2 (DNT)"] = {
353021,
},
["Maldraxxi Troop Chatter [DNT]"] = {
353022,
},
["Wrath of Odyn Creation (DNT)"] = {
353024,
},
["Wrath of Odyn Creation Visuals (DNT)"] = {
353025,
},
["[DNT] Revendreth Anima"] = {
353026,
353027,
},
["Courier from Oribos to Skyhold (DNT)"] = {
353028,
},
["Periodic Push - Focusing the Eye (DNT)"] = {
353029,
},
["Evocar Erudito Roh-Suir"] = {
353034,
},
["Chuva Estelar Cósmica"] = {
353038,
360896,
},
["Torment Missile Garrosh"] = {
353046,
},
["Torment Missile B"] = {
353047,
},
["Torment Missile C"] = {
353048,
},
["Torment Missile D"] = {
353049,
},
["Start RTC: Allies Captured [DNT]"] = {
353050,
},
["End RTC: Allies Captured [DNT]"] = {
353051,
},
["Memorial Interact"] = {
353052,
},
["Memorial Interact 2"] = {
353053,
},
["Maintain Summon: Scholar Roh-Suir"] = {
353057,
},
["Claustrofóbico"] = {
353059,
353060,
363708,
},
["Claustrofobia"] = {
353066,
1301310,
1301565,
1301929,
1301931,
1301932,
1301933,
},
["Armadilha Farpada"] = {
353067,
353068,
},
["Oprimir os Apavorados"] = {
353070,
},
["Quest Tracker Ve'lor"] = {
353078,
},
["Apertar Botão"] = {
353088,
},
["Armado - Ganho de Poder"] = {
353089,
},
["Botão Pronto"] = {
353095,
353558,
},
["Alavanca Pronta"] = {
353096,
353559,
},
["Paulada Pronta"] = {
353097,
353560,
},
["Golpe Entorpecente"] = {
353100,
},
["Maletada"] = {
353104,
},
["Olhar Vigilante"] = {
353108,
353270,
353441,
1254622,
},
["Credit - Eye of the Jailer Defeated  [DNT]"] = {
353112,
},
["Preservar a Natureza"] = {
353114,
},
["Maré Viva"] = {
353115,
},
["Congelada"] = {
353116,
},
["Fórmula Fortalecedora"] = {
353118,
},
["Tanatofobia"] = {
353119,
353121,
355712,
},
["Execution Order"] = {
353125,
},
["[DNT] Debug all Spikes up"] = {
353126,
355112,
},
["[DNT] Debug all Spikes down"] = {
353127,
},
["Resgatar Prisioneiro"] = {
353135,
},
["Restraining Blast"] = {
353136,
},
["Summon Defiance Acolyte"] = {
353137,
},
["Ataque Desesperado"] = {
353139,
},
["[DNT] Final Battle"] = {
353140,
},
["Summon: Bonesmith Heirmir [DNT]"] = {
353142,
},
["Ladrão"] = {
353145,
353146,
353164,
353165,
353168,
353169,
353170,
355430,
355431,
},
["Maintain: Bonesmith Heirmir [DNT]"] = {
353148,
},
["Realinhamento: Horário"] = {
353149,
358123,
},
["Realinhamento: Anti-horário"] = {
353150,
},
["[DNT] Vehicle Record"] = {
353152,
},
["Summon: Lord Herne [DNT]"] = {
353153,
},
["Maintain: Lord Herne [DNT]"] = {
353154,
},
["Summon: Margrave Sin'dane [DNT]"] = {
353156,
},
["Maintain: Margrave Sin'dane [DNT]"] = {
353157,
},
["Summon: Thiernax [DNT]"] = {
353158,
},
["Maintain: Thiernax [DNT]"] = {
353159,
},
["[DNT] Summon Rune - Orange"] = {
353161,
},
["[DNT] Summon Plaguey"] = {
353163,
353166,
},
["Conjurante"] = {
353167,
462075,
},
["Caçando com Huln"] = {
353171,
353172,
},
["Reached Boss Area [DNT]"] = {
353173,
359129,
},
["Nevoeiro Estígio"] = {
353174,
353175,
355595,
356653,
},
["Boss Killed [DNT]"] = {
353177,
},
["Remove All Guardians [DNT]"] = {
353180,
},
["Tecelão da Paz"] = {
353181,
353331,
},
["Archivist Ritual Position [DNT]"] = {
353185,
},
["Comandar Pestento"] = {
353186,
},
["Mascote Pestento"] = {
353187,
},
["Sintonizar Cajado Excelso"] = {
353188,
},
["Ritual Participation [DNT]"] = {
353190,
374745,
391223,
},
["Destino Extemporâneo"] = {
353194,
},
["Grilhão do Fomentador da Guerra Superior Direito"] = {
353199,
},
["Cosmetic Chain Trigger"] = {
353200,
353437,
353438,
353439,
},
["Ilusão Distrativa"] = {
353201,
},
["Empowering the Lodestaff, NPC [DNT]"] = {
353205,
},
["Empowering the Lodestaff, NPC - Large [DNT]"] = {
353207,
},
["Empowering the Lodestaff Cancel"] = {
353212,
},
["Broker Carry Box Aura"] = {
353213,
},
["O Verdadeiro Caminhante da Gorja"] = {
353214,
},
["[DNT] Summon Rune - Yellow"] = {
353216,
},
["[DNT] Summon Rune - Blue"] = {
353217,
},
["[DNT] Summon Rune - Purple"] = {
353218,
},
["Relocate"] = {
353219,
},
["Batida da Batera"] = {
353221,
},
["Bombardeio de Fada"] = {
353228,
},
["Cosmetic - Sit (WASit02) - RZN"] = {
353235,
},
["Read Book Credit [DNT]"] = {
353239,
353240,
353241,
353246,
},
["[DNT] Korthia - Sound Squisher"] = {
353249,
},
["[DNT] Weakened"] = {
353250,
},
["[DNT] Already Infected"] = {
353251,
},
["Bigorna Potente de Dália"] = {
353253,
355854,
},
["Controlando Áquilon"] = {
353257,
},
["Rally the Troops (DNT)"] = {
353258,
},
["[DNT] Teleport: Broker Camp"] = {
353261,
},
["Armadilha de Livro!"] = {
353267,
353268,
353320,
353471,
},
["Blocker Aura: No Watchers [DNT]"] = {
353271,
},
["Provação de Tal-Galan"] = {
353274,
353282,
},
["Purging Protocol Pulse Visual"] = {
353276,
},
["[DNT] RTC Bastion"] = {
353277,
},
["Terminal de Teleportes"] = {
353278,
},
["Bênção dos Necrolordes"] = {
353287,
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
},
["Kill Credit: Treasure"] = {
353380,
360789,
365820,
},
["Remover Manopla"] = {
353387,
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
["Fardo do Destino"] = {
353516,
353927,
353928,
},
["Frenesi da Abominação"] = {
353546,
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
["[DNT] Uther Corrupted"] = {
353459,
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
["Elo do Teleportador de Fluxo Anímico"] = {
353465,
},
["Júbilo Sádico"] = {
353466,
357588,
358095,
},
["Armadilha de Ácido"] = {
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
["Cancelar Caçando com Huln"] = {
353500,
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
["Surging Orb 2"] = {
353623,
},
["Surging Orb 3"] = {
353624,
},
["Ping Druid Spirits (Kill Credit) [DNT]"] = {
353625,
},
["Portal Test (DNT)"] = {
353637,
},
["Mawsworn Missile (DNT)"] = {
353641,
},
["Restaurando"] = {
360473,
401350,
401354,
409326,
409331,
409346,
409348,
},
["Torre"] = {
1213783,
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
["Mudança de Clima do Corretor Potencializado"] = {
353689,
356452,
},
["Estudo"] = {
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
["Caçado pela Droman Aliothe"] = {
353717,
},
["Extração Sanguínea"] = {
353727,
353734,
353735,
353738,
353739,
353742,
},
["Blocker Aura: No Droman Aura [DNT]"] = {
353722,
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
["Gritos de Angústia"] = {
353741,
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
["Guard At Attention/Ready 2HL"] = {
353797,
},
["Done: Ping Krrprripripkraak [DNT]"] = {
353798,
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
353823,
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
["Reforçado: Reflexivo"] = {
353853,
353861,
353869,
363225,
363709,
},
["Challenge Finished (DNT)"] = {
353862,
},
["Announce Challenger (DNT)"] = {
353864,
},
["Blocker: No Kill Credit [DNT]"] = {
353874,
},
["Kill Credit: Help Ally [DNT]"] = {
353876,
},
["Kill Credit: Hinder Enemy [DNT]"] = {
353879,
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
["Rury: Area Trigger [DNT]"] = {
353905,
},
["Rury: Slash [DNT]"] = {
353906,
},
["Rury: Jump Charge [DNT]"] = {
353908,
},
["Descontrole Sonolento de Rury"] = {
353911,
353919,
},
["Distorcer Destino"] = {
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
},
["Reforçado: Comandando"] = {
353945,
353946,
353947,
363203,
363205,
},
["Comandado"] = {
353948,
363204,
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
["[DNT] Spawn Portal"] = {
353961,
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
353968,
},
["Estocada dos Valorosos"] = {
353971,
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
["Troops March (DNT)"] = {
354007,
},
["Espólios de Nathria"] = {
354013,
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
362007,
368590,
368881,
369102,
398954,
399792,
406547,
407657,
416099,
425829,
425980,
426007,
426812,
430301,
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
["Procurando Atenção"] = {
354120,
},
["Essência Sugada"] = {
354122,
},
["[DNT] Generic Ride"] = {
354126,
},
["Surto Pecaminoso"] = {
383241,
383242,
},
["Evocar Legião de Pedra"] = {
354132,
},
["Planar Dracônico"] = {
354136,
354144,
},
["Arrasar"] = {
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
["Agulheiros Bravos"] = {
354174,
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
384683,
},
["Ping Aldermeigh"] = {
354193,
},
["Cancelar Evocação: Aldermeigh"] = {
354194,
},
["[DNT] Kill Credit: Plagued Grain Outer"] = {
354224,
},
["Ritual do Massacre"] = {
354240,
},
["Hino da Dúvida"] = {
354242,
354244,
},
["Sifão de Lealdade"] = {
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
["Sifonando Ânima"] = {
354279,
},
["Libertar Fantasma"] = {
354290,
},
["[DNT] Omni Channel Cosmetic"] = {
354287,
},
["Hammering Time (DNT)"] = {
354292,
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
},
["Dança com o Perigo"] = {
354307,
354323,
},
["[DNT] Spawn"] = {
354308,
421593,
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
["Enganchado!"] = {
354334,
},
["Ninhada de Rato-da-gorja"] = {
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
354565,
},
["Alma Desimpedida"] = {
354487,
354564,
},
["Resgate do Dragão"] = {
354474,
},
["Despawn Summons: Maw Assault [DNT]"] = {
354477,
},
["Tamanho Impressionante"] = {
354905,
},
["Portal para o Desconhecido"] = {
354906,
354969,
354971,
404014,
404043,
404249,
404251,
},
["Criança Interior"] = {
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
354903,
355521,
},
["Assassino Espectral"] = {
354566,
355328,
},
["[DND] Gossip Trigger"] = {
354485,
354502,
354504,
},
["Emergency Hook Display (DNT)"] = {
354499,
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
365147,
365150,
},
["Bruma Entorpecente"] = {
354545,
},
["Estoque de Ânima"] = {
354558,
354559,
354562,
354908,
},
["Evocar: Vanguarda"] = {
354560,
354561,
},
["Poção Potente"] = {
354569,
},
["Saída Precoce"] = {
354578,
354581,
354582,
},
["Cancelar: Evocação de Vanguarda"] = {
354585,
},
["Cerimônia do Ódio"] = {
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
420006,
1260358,
1287569,
1287581,
},
["Prisão d'Alma Largada"] = {
354803,
354813,
354818,
354820,
},
["[DNT] Uther Death Vehicle"] = {
354602,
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
354648,
},
["Evocação e Colisão do Navio Cargueiro"] = {
354650,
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
354690,
357263,
},
["Estouro Florescente"] = {
1282160,
1282161,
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
["Area Trigger: Draven Flight [DNT]"] = {
354699,
354700,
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
["Niya: Hold Tea + Gorm [DNT]"] = {
354734,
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
["Toda a Pesquisa"] = {
354744,
},
["Detecção de Fragmento"] = {
354745,
},
["Transformação em Ligeirinho IV"] = {
354758,
},
["Girar e Atordoar"] = {
354762,
},
["Comandar Blup"] = {
354773,
},
["Sequência de Tempestade de Portal"] = {
354776,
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
381622,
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
["[DNT] Kneel and Guard Stand"] = {
354861,
},
["[DNT] Summon Ooz"] = {
354869,
354871,
},
["[DNT] Threaten Steward"] = {
354874,
354891,
},
["Comandar Gozzm"] = {
354876,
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
["[DNT] Vignette Elevator Up"] = {
354963,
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
355068,
},
["Concentração do Guardião"] = {
355071,
},
["Agonia Lancinante"] = {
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
["Cálamo Penetrante"] = {
355087,
386066,
},
["Teleport: Mirror to Maw [DNT]"] = {
355089,
},
["[DNT] Create Spike Grid"] = {
355097,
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
["Palitinho de Peixe Revigorante"] = {
355132,
},
["Corrida Atropelante"] = {
355134,
},
["Força Colidente"] = {
355135,
},
["Pilhador Eficiente"] = {
355141,
356366,
356370,
356455,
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
["Cancel Override Aura"] = {
355168,
},
["Desafiante Val'kyr Digna"] = {
355170,
},
["[DNT] REUSE ME [MTMM]"] = {
355171,
},
["Carregando Ferido"] = {
355176,
},
["Ninho Caído"] = {
355185,
},
["Teleport: Mirror to Sinfall [DNT]"] = {
355190,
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
355271,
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
["Arm Walk Anim Replacement"] = {
355229,
},
["Raiva e Desprezo"] = {
355232,
},
["Baiacu Volátil"] = {
355234,
355420,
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
["Estouro Encadeado"] = {
355300,
355302,
},
["Antecipação Invasiva"] = {
355984,
},
["Cancelar Transportar Incenso"] = {
355310,
},
["[DND] Exit Vehicle - 01 - Update Zone Auras, Phase Shift, Combat Removal"] = {
355317,
357964,
},
["Uma Voz na Escuridão"] = {
357491,
357493,
357494,
357569,
357577,
},
["Lógica do Canhão-ampulheta"] = {
355320,
},
["RP Exclusion Aura"] = {
355325,
},
["Cancel RP Exclusion Aura"] = {
355326,
},
["Matriz de Defesa Reativa"] = {
356868,
},
["Stonewright RP Exclusion Aura"] = {
355330,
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
355350,
366328,
},
["Energia Titânica"] = {
355356,
385707,
404440,
},
["Ready for Finale [DNT]"] = {
355359,
},
["Força Sobrecarregante"] = {
355361,
355362,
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
},
["Centelha de Supressão"] = {
355437,
355438,
355439,
356479,
},
["Ataque Curativo"] = {
355444,
355445,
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
},
["Correntes de Aço Umbrático"] = {
355504,
355505,
355518,
355524,
356847,
},
["Battling EOTJ (DNT)"] = {
355510,
},
["Atenuação de Reorientação"] = {
355511,
355572,
355601,
355604,
355672,
},
["Cancel Everything [DNT]"] = {
355512,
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
},
["Pular Missões de Progressão da História da Thanator"] = {
355519,
},
["Forjar Arma"] = {
355525,
358922,
359081,
359201,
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
357755,
359116,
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
355564,
},
["Machado Cruciforme"] = {
355568,
356459,
359034,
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
["[DNT] Duel Sequence"] = {
355593,
},
["Salões Adamantinos"] = {
355600,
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
["Carregando Relíquias"] = {
355616,
},
["Ataque Lazúli"] = {
406529,
},
["Véu dos Ventos"] = {
355630,
},
["Campo da Falange"] = {
355640,
},
["Salva de Hiperluz"] = {
355643,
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
["Exit the Rift [DNT]"] = {
355692,
},
["Ataque Cirúrgico"] = {
355693,
355730,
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
382036,
473206,
},
["Destruir Estátua"] = {
355758,
},
["[DNT] Teleport to Elysian Hold"] = {
355777,
},
["Foice Duolâmina"] = {
355778,
355787,
356461,
359036,
},
["Potência Multiplicada"] = {
355783,
},
["[DNT] Send Event <Points> On Enter Combat"] = {
355784,
},
["Mirada da Fenda"] = {
355795,
},
["Batida da Fenda"] = {
355799,
},
["[DNT] Counter"] = {
355807,
355818,
458396,
},
["[DNT] Death Gate Visual"] = {
355809,
},
["Sem Dúvida"] = {
355812,
355813,
355815,
},
["Test Random Conversations (DNT)"] = {
355816,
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
["Massacre Fulgurante"] = {
355892,
},
["[DNT] Teleport Out"] = {
355895,
},
["Melhoria Metalúrgica"] = {
355896,
},
["Granada de Disrupção"] = {
355899,
355902,
355969,
355971,
364444,
1240579,
},
["Emboscada Nerubiana"] = {
355912,
355933,
},
["Rodeio"] = {
355917,
355918,
355940,
},
["Édito do Ceifador"] = {
355920,
443549,
451991,
},
["Tempestade Tormentária"] = {
355928,
},
["Sopro Onírico"] = {
363922,
},
["Salto Treme-terra"] = {
355938,
},
["Gorjesfera Explosiva"] = {
355947,
},
["Bola e Corrente Pessoais"] = {
355954,
355955,
355967,
},
["Infusão Visamortis"] = {
355975,
358548,
},
["Orbes Gorjinfusos"] = {
355979,
},
["[DNT] Expelling Force"] = {
355983,
},
["[DNT] Credit: O'ara"] = {
355988,
},
["Coordenação"] = {
355989,
},
["Ping - Zovaal's Vault"] = {
355990,
},
["Lua de Sangue"] = {
355995,
},
["Cortador de Feixes"] = {
355998,
356003,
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
},
["Fenda do Devorador"] = {
356019,
},
["Sofrente"] = {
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
["Portal da Fenda"] = {
356182,
356196,
356197,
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
["[DNT] Under the Illusion RTC"] = {
356227,
},
["Evocar Ácaro Invasor"] = {
356228,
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
["Atração Atiçalma"] = {
356237,
356244,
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
356447,
356685,
},
["Câmara de Contenção Hiperespacial"] = {
356256,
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
356275,
356278,
356286,
356293,
356601,
358314,
358315,
366176,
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
356322,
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
356537,
},
["Draka and Thrall RP Heard"] = {
356325,
},
["Taunt Visual"] = {
356328,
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
},
["Carregando o Sr. Bigglesworth."] = {
356347,
},
["Status de Carregando o Sr. Bigglesworth"] = {
356355,
},
["Espada do Decepamento"] = {
356357,
},
["Defesa Sanguínea"] = {
356359,
356361,
356365,
},
["Algibeira com Alma Decomposta"] = {
356369,
},
["Eco da Morte"] = {
356367,
},
["[DNT] Start a Performance"] = {
356380,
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
["Fruta Batida"] = {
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
["Comboio dos Pactos"] = {
356434,
356435,
},
["Carne Moída"] = {
356437,
356438,
},
["Tempestade de Bicos"] = {
356448,
356449,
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
356485,
356486,
},
["Entregar Gato"] = {
356489,
356491,
},
["Vara Chamejante Macerada"] = {
356494,
356495,
},
["Yell Passed Points 0"] = {
356498,
},
["Argola"] = {
356500,
356502,
356504,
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
},
["Impostor"] = {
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
["Proteção Pavorosa"] = {
356533,
},
["9.1  Maw Assault - Bastion - Quest \"Saved By the Bell\" - Visible Interact Sparkles - East (MDE)"] = {
356534,
},
["[DNT] Anima Drop Target"] = {
356543,
},
["Ativar Ânima"] = {
356545,
356546,
},
["Conserto do Teleportador"] = {
356547,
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
["Possessão Obsessiva"] = {
356614,
},
["Bolsa de Fragmentos de Navalha"] = {
356620,
},
["Conversation: No Quiz [DNT]"] = {
356623,
},
["Betray Ve'nari Immediately [DNT]"] = {
356627,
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
["Pista Minada"] = {
356639,
356644,
356645,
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
["Escudo Refrativo"] = {
356662,
},
["Refratado"] = {
356669,
},
["Lamento"] = {
356671,
356674,
356675,
1252796,
},
["Jarro Sombrio de Zovaal"] = {
356676,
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
["Reino Selvagem"] = {
356707,
358250,
},
["Gorjumelos Questionáveis"] = {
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
["Being Ambushed [DNT]"] = {
356724,
356726,
356729,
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
["[DNT] Serve Food"] = {
356765,
},
["Baluarte Górjuro"] = {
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
["Mina Ursada"] = {
356821,
},
["Dano de Mina Ursada"] = {
356823,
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
["North Side  Rename Spawn Spell"] = {
356864,
},
["Morte Avassaladora"] = {
356869,
},
["[DNT] Serve Drink"] = {
356866,
473534,
1226651,
},
["Runas de Dominação"] = {
356873,
},
["Play Movie and Despawn Summons"] = {
356874,
},
["Coração dos Feérios"] = {
356881,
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
["Decepamento"] = {
356923,
},
["Corrente de Custódia"] = {
356932,
357691,
},
["Entregar Relíquia"] = {
356931,
356935,
356937,
},
["Emergir das Profundezas"] = {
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
["Fúria Górjura"] = {
356965,
},
["Fúria de Outro Mundo"] = {
356970,
},
["[DNT] Party Aura"] = {
356983,
},
["Equipamento de Escalada de Rocha"] = {
356998,
},
["[DNT] Customs Entrance Teleport"] = {
357004,
},
["Consumir Ira"] = {
357011,
357017,
},
["Concussão Consecutiva"] = {
357018,
357021,
357025,
},
["Retirada do Estilhaço de Luz"] = {
357200,
357201,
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
},
["Jump to End Point [DNT]"] = {
357048,
},
["Aderência"] = {
357070,
},
["Quentinho no Coração"] = {
357078,
},
["Soltar os Urros"] = {
357090,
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
["Cosmetic - Carry Barrel"] = {
357099,
},
["Cosmetic - Carry Box"] = {
357100,
},
["Transferir Almas"] = {
357119,
},
["Ceifa da Agonia"] = {
357125,
357127,
},
["Correntes do Guarda"] = {
357128,
},
["Fúria do Senhor da Guerra"] = {
357130,
},
["Bênção da Monstruosidade"] = {
357141,
},
["Detecting (DNT)"] = {
357151,
},
["[DNT] Kill Credit: Tea Shenanigans Done"] = {
357156,
},
["Chazificado"] = {
357158,
},
["[DNT] You Did It"] = {
357164,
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
["Técnica Dupla"] = {
357189,
1245677,
},
["Vulnerabilidade Estelar"] = {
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
371816,
371817,
371868,
},
["Otimizador Cronoluminoso"] = {
357229,
},
["Pulsar Visual"] = {
357241,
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
357269,
357273,
},
["Desaparecimento do Pulsar"] = {
357277,
},
["Calafrio da Morte"] = {
357282,
357283,
450331,
},
["Talho de Energia"] = {
357281,
1231759,
},
["[DNT] Ping Little Bear"] = {
357285,
},
["Espírito de Ka-Sha"] = {
357318,
357326,
357335,
},
["[DNT] Test Spell"] = {
357296,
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
["Torrente de Fogo d'Alma"] = {
357327,
357328,
357329,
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
357350,
357351,
357352,
},
["[DND] Summon Tracking Missile 1a - Area Trigger"] = {
357344,
},
["Parélio Solar"] = {
357346,
},
["Mangual Flamejante"] = {
357359,
357360,
357361,
},
["Phase: Hide Korthia Intro Players [DNT]"] = {
357368,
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
357383,
},
["Revelando Segredos"] = {
357382,
},
["Forjestilhas Flamejantes"] = {
357389,
357390,
},
["Primeiro Encontro com Tal-Galan"] = {
357393,
},
["Impacto Lancinante"] = {
357394,
357397,
392383,
392385,
392386,
392387,
},
["Surpresa de Sir Denathrius!"] = {
357401,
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
["Gorjumelos Evoluídos"] = {
357410,
},
["Stop Scaring [DNT]"] = {
357412,
},
["Start Scaring [DNT]"] = {
357413,
},
["Brasas Forjadas em Chamas"] = {
357417,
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
357666,
},
["Raízes Vazias"] = {
357441,
357449,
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
["[DNT] Sax"] = {
357484,
},
["Fixação Musical"] = {
357485,
357572,
},
["Covenants Arrive (DNT)"] = {
357492,
},
["Paralisia Perpétua"] = {
357495,
},
["Proteção da Sentinela"] = {
357502,
357504,
388057,
393777,
},
["Ribombo Friosso"] = {
357507,
},
["Rufem os Tambores"] = {
357513,
357517,
412750,
},
["Tumba Friosso"] = {
357515,
358256,
358258,
358269,
},
["Atração do Caos"] = {
357518,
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
["Relíquia Maldraxxi"] = {
357545,
},
["Relíquia Kyriana"] = {
357548,
},
["Relíquia da Caçada Selvagem"] = {
357552,
},
["Relíquia dos Ceifadores"] = {
357562,
},
["Próxima Cor"] = {
357563,
},
["Manoplas Flamejantes"] = {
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
["Olhos de Eluna"] = {
357586,
},
["Julgamento de Eluna"] = {
357587,
},
["Armamentos Adormecidos"] = {
357592,
357593,
357594,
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
},
["Resistência do Quebra-cerco"] = {
357607,
},
["[DNT] Emeni Done Ping"] = {
357606,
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
},
["[DNT] Hammering State"] = {
357637,
},
["Esmagamento Colossal"] = {
357639,
1258808,
1258809,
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
357668,
372260,
390428,
},
["Segurando Cogumelo"] = {
357676,
},
["[DNT] Ping Lightning"] = {
357690,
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
357704,
357705,
},
["[DNT] Spike Ball Teleport"] = {
357709,
},
["Horrores em Cascata"] = {
357711,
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
364239,
},
["Estertor da Morte"] = {
359494,
},
["[DNT] Heat Gain"] = {
357737,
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
},
["Signos Obtidos"] = {
357884,
},
["Esfera de Ânima Condensada"] = {
357888,
},
["Pedestal da Prepotência Absoluta"] = {
357894,
},
["Air: Summon Toy [DNT]"] = {
357893,
},
["Baluarte Esfacelado"] = {
357897,
357898,
},
["Pegada do Zéfiro"] = {
357899,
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
},
["[DNT] Test Effect 1"] = {
357913,
357917,
},
["Massacre Estígio"] = {
357915,
},
["Gromito Bicanca"] = {
357922,
357923,
357942,
357962,
357968,
357982,
359009,
359010,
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
["Códice dos Arquivistas"] = {
357935,
},
["Gerar Feitiço"] = {
357937,
},
["Chuva Estígia"] = {
357950,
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
357975,
358601,
},
["[DND] Test Vehicle - Summon Clone"] = {
357976,
},
["Surfista Escorregadio"] = {
357978,
357989,
357997,
},
["Energia Coalescente"] = {
357981,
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
358005,
358006,
},
["Fire: Summon Toy [DNT]"] = {
358010,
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
358031,
358032,
},
["Destino Impecável"] = {
358035,
358037,
},
["Coagular Gosmídeos"] = {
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
358054,
},
["Gosma Cáustica"] = {
358048,
358050,
},
["Bombardeio Górjuro"] = {
358066,
},
["Evocar Signo Noctifeério"] = {
358071,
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
["Evocar Signo Venthyr"] = {
358083,
},
["Player Running Back to Try Again (DNT)"] = {
358087,
},
["Tomo dos Pequenos Pecados"] = {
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
["[DNT] Bounty Escapes"] = {
358099,
},
["Signos Adquiridos (Fim da Canalização)"] = {
358100,
},
["Névoa Negra"] = {
358104,
},
["Tiro Vorkai"] = {
358115,
},
["Forja Progenitora"] = {
358128,
358132,
358133,
359692,
359693,
362389,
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
["Lâminas da Banshee"] = {
358182,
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
},
["[DNT] Vent Precast Visual"] = {
358200,
},
["[DNT] Vents Controller Aura"] = {
358201,
},
["Mestre do Fole"] = {
358203,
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
},
["[DNT] Auto-Attack Replacement"] = {
358213,
},
["[DNT] Blue Smoke"] = {
358233,
426453,
},
["[DNT] Smoke"] = {
358237,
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
["Adamant Vaults Bonus Toast"] = {
358253,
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
["Esgotamento de Energia"] = {
358301,
},
["Ping Ve'nari To Move (DNT)"] = {
358304,
},
["Tempo Acelerado!"] = {
358311,
},
["Poder \"Emprestado\""] = {
358320,
},
["Correntes Aprisionantes"] = {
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
358360,
},
["[DNT] Strength to Weakness Abandon"] = {
358346,
},
["Batida Sobrepujante"] = {
358348,
},
["Efígie do Tormento"] = {
358358,
358359,
358361,
},
["Flagelo Giratório"] = {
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
["Tormenta de Chamas"] = {
358425,
358427,
449249,
449252,
449255,
449263,
},
["Frescor Revigorante"] = {
358430,
},
["Beber Água Mística"] = {
358432,
},
["Cavalgantes Caídos"] = {
358446,
},
["Tempestade Incandescente Forjada em Almas"] = {
358454,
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
["[DNT] The Fatescribe Revealed RTC"] = {
358500,
},
["Ability Callout Howling Blizzard 01"] = {
358502,
},
["Ability Callout Howling Blizzard 02"] = {
358503,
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
["[DNT] Create Greater Phial"] = {
358512,
},
["Ability Callout Onslaught of the Damned 01"] = {
358514,
},
["Ability Callout Onslaught of the Damned 02"] = {
358515,
},
["Luz Explosiva"] = {
358529,
358531,
358533,
358536,
358537,
},
["Lanças Valorosas"] = {
358530,
358799,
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
364817,
},
["[DNT] Dock Introductions"] = {
358557,
},
["Condução Cruel"] = {
358564,
358566,
358568,
358570,
358572,
},
["Varredura de Segurança"] = {
358563,
358599,
},
["Duplo Enganador"] = {
358576,
},
["Tempestade do Revelador"] = {
358584,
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
["Descarga de Ânima"] = {
358603,
358606,
},
["Reset Ritual on Quest Abandon [DNT]"] = {
358605,
},
["Gritos Ecoantes"] = {
358614,
},
["Fardo Erosivo"] = {
358636,
},
["Cerveja Levitante"] = {
358643,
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
},
["Missão do Atormentador Derrotado Concluída"] = {
358664,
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
358698,
359262,
359264,
359266,
},
["Espreita Furtiva"] = {
358696,
},
["Mordida Veloz"] = {
358725,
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
388116,
},
["Redemoinho Furioso"] = {
358762,
358763,
},
["Voracidade Espumante"] = {
358764,
358765,
},
["Formar Vulto"] = {
358767,
},
["[DNT] VO Area Trigger"] = {
358768,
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
["JZB Test - AT - Level 01"] = {
358932,
},
["[DNT] Scene 11 - Conversation"] = {
358942,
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
["Tortura Eterna"] = {
358963,
},
["Onda do Terror"] = {
358972,
358994,
358995,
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
359047,
359055,
359088,
363057,
363064,
363069,
},
["Estouro Terrestre"] = {
359041,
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
["Surto da Eternidade"] = {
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
["Farejador de Cristais Curioso"] = {
365064,
},
["Vombate Escurecido"] = {
365065,
},
["Vombate Adornado"] = {
365068,
},
["Formagma Darjônico"] = {
359234,
},
["Forma de Reivindicação"] = {
359235,
360859,
362610,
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
["Corcel de Zereth Fendido"] = {
365042,
},
["Corremorte"] = {
365045,
},
["Grânulo da Gênese"] = {
359281,
},
["[DNT] Kill Credit: Scryer"] = {
359283,
},
["Grade de Protoforma Manifesta"] = {
359314,
},
["Central Circle Area Trigger Test"] = {
359331,
},
["Pillar Hole Area Trigger Test"] = {
359332,
},
["Caçarola de Sopa de Pedra Vazia"] = {
359340,
364567,
364608,
},
["Janela de Construção: Caldeirão de Sopa de Pedra"] = {
359335,
},
["Desconstrução"] = {
360246,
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
365047,
},
["Credit - Animaflow Used  [DNT]"] = {
359365,
},
["Zum"] = {
365048,
},
["Malvadeza Forjada"] = {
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
365051,
},
["Rapinante Ofensiva"] = {
365052,
},
["Helicídeo de Bronze"] = {
365073,
},
["Protótipo de Casulágil Malsucedido"] = {
365074,
},
["Helicídeo Escarlate"] = {
365076,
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
365055,
},
["Rastejante Taracnídeo"] = {
365056,
},
["Deslizante Inefável"] = {
365057,
},
["Beijo Divino de Ohn'ahra"] = {
395644,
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
359446,
359447,
359451,
359452,
360395,
360396,
360615,
365811,
368774,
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
["Coletando Dados"] = {
359462,
},
["Máquina de Dança"] = {
359466,
359468,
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
["[DNT] Test Sound Progenitor Nova"] = {
359497,
},
["[DNT] Test Sound Progenitor Big Cone"] = {
359498,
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
["[DNT] Accept Quest Conversation"] = {
359529,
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
359610,
359687,
359694,
360375,
364345,
364391,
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
["[DNT] Pick Up Package"] = {
359676,
369124,
},
["Equipar-se com Feitiço"] = {
359678,
359719,
360131,
},
["Kit de Reforço de Escudos"] = {
359679,
},
["Kill Credit: Q5 Door [DNT]"] = {
359695,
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
360977,
360990,
361298,
364317,
367144,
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
359730,
},
["Pisada Enlerdante"] = {
359733,
},
["Impacto de Cratera"] = {
360010,
},
["Esmagamento Rompedor"] = {
359743,
},
["Vegetação"] = {
359747,
},
["Ataque Reverberante"] = {
359749,
359750,
360064,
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
},
["Posicionando Litonato"] = {
359762,
},
["Kbato Kai"] = {
359763,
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
360104,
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
434712,
},
["Aura Ameaçadora"] = {
359815,
364874,
},
["Voo Onírico"] = {
362362,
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
["Arremesso de \"Arma\""] = {
359859,
359860,
},
["Vombate de Pocopoc"] = {
359866,
},
["Poção de Cura Cósmica"] = {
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
["Runa Vantus: Sistema de Defesa do Progenitor"] = {
359892,
359893,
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
["Feixes Duplos"] = {
359947,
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
364652,
368853,
},
["Evocar: Chumaço de Poeira"] = {
359993,
359994,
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
360017,
360181,
360189,
360386,
368033,
368063,
},
["Núcleo de Automa Regulado Magicamente"] = {
360073,
360074,
},
["Céus Familiares"] = {
360009,
366646,
},
["Prototrama Cósmica"] = {
360045,
},
["Infusão: Purificação de Cadáver"] = {
360065,
360942,
360943,
},
["Identidade Escolhida"] = {
360022,
384590,
403617,
1253989,
1253991,
1253992,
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
["[DNT] Ping Summoned Bunny"] = {
360035,
},
["Enviar Ping a Peligos"] = {
360036,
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
["Crescimento Explosivo"] = {
360049,
364344,
364347,
440120,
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
361471,
364982,
},
["Biting Cold [DNT]"] = {
360068,
},
["Carnage [DNT]"] = {
360071,
},
["Impacto Avassalador"] = {
360076,
360161,
360165,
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
360116,
360309,
360310,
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
360124,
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
360147,
},
["Fardo da Criação"] = {
360144,
},
["Medo Explosivo"] = {
360212,
366474,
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
362601,
362622,
362623,
362932,
366027,
366708,
366714,
},
["Inversão de Densidade"] = {
360424,
},
["Resolução Dividida"] = {
360256,
},
["Sobrecarga Cósmica"] = {
1239578,
1239579,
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
361518,
},
["Moldagem"] = {
360227,
362005,
366628,
},
["Seta Cósmica"] = {
470222,
},
["Salto da Rainha Invernal"] = {
360231,
},
["Resolução Dividida Concluída"] = {
360236,
},
["Sonhos Perturbadores"] = {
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
["Pilar de Confluência"] = {
360266,
360278,
360297,
},
["[DNT] Defective"] = {
360267,
},
["Sobrecarga de Automa"] = {
360268,
},
["Obliteração Canalizada"] = {
360270,
360271,
360272,
},
["Runa de Danação"] = {
360279,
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
["Definir Layout do Andar P1"] = {
360301,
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
360984,
},
["Início da Sequência"] = {
360321,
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
360452,
360453,
362214,
362216,
1230601,
1231244,
},
["Mod de Velocidade de Montaria: Montaria Voadora/Aquática Lendária"] = {
360339,
},
["Muco Grudento"] = {
362897,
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
["Harmonização Profana"] = {
360373,
360379,
364540,
364541,
367290,
367874,
369078,
},
["WIDGET WORKSHOP Dummy Aura - (ADC)"] = {
360385,
},
["Mod de Velocidade de Montaria: Montaria Voadora/Aquática Épica"] = {
360388,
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
},
["Queda Letal"] = {
360406,
},
["Ejeção do Núcleo"] = {
360410,
360413,
},
["Sem Defesa"] = {
360415,
},
["Infiltração de Pavor"] = {
360417,
366490,
},
["[DNT] Skolex Beauty Stuff"] = {
360422,
},
["Solo Profano"] = {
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
["Espetos de Protomalha"] = {
360509,
},
["Apaziguando"] = {
360517,
439542,
446143,
467140,
1233868,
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
["Melee Replacement Aura"] = {
360533,
},
["Porrete do Carcereiro"] = {
360535,
},
["Proteção Estígia"] = {
360536,
},
["Marca da Mariposa-de-ardena Cintilante"] = {
360545,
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
},
["Campo de Dessecação"] = {
360586,
360588,
360621,
360624,
360626,
},
["Spectral Feline"] = {
360592,
},
["[DNT] Injured Wombat Conditioned Anim Visual"] = {
360594,
},
["Materium Fragmentado"] = {
360595,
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
360687,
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
["Botas do Aprendiz de Visgomante"] = {
360685,
},
["Influência da Dominação"] = {
360689,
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
},
["[DNT] Void Zone - Player Control Aura"] = {
360701,
},
["Fendaletal"] = {
360704,
},
["Quatro Pilhas de Fendaletal"] = {
360714,
},
["Infusão Instável"] = {
360719,
360740,
},
["Gerar Mão"] = {
360729,
360774,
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
["[DNT] Conversation Delay"] = {
360768,
360769,
366851,
378923,
443806,
},
["Explosão de Deriva Mortal"] = {
360770,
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
362369,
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
362277,
},
["Voo para a Fortaleza da Perdição"] = {
360802,
360807,
},
["Voo para Desmotaeron"] = {
360803,
360809,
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
},
["Aura de Vínculo A do Sinalizador"] = {
360822,
},
["Summon Koh Shira [DNT]"] = {
360825,
},
["Cancel Dancing Shoes [DNT]"] = {
360833,
},
["Summon the Koh Jiro [DNT]"] = {
360834,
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
361067,
361299,
},
["Frenesi de Batalha"] = {
360857,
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
["Esmagamento Giratório"] = {
360875,
},
["Destruição Iminente"] = {
370781,
459537,
},
["Redução de Materiais"] = {
360878,
},
["Defesas Ancientes"] = {
360879,
},
["Halo da Criação"] = {
360891,
},
["Impacto Refratado"] = {
360906,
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
["Mariposa Chamejante"] = {
360937,
},
["Aura das 7 Runas Douradas"] = {
360946,
},
["Ataque Imprudente"] = {
360947,
360948,
},
["Pacto Bestial"] = {
360955,
},
["Bombardeio Cambaleante"] = {
360956,
360959,
360960,
361018,
364289,
367882,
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
["Q9 Conversation [DNT]"] = {
360997,
},
["Removedor de Fruta"] = {
361005,
361006,
361007,
361008,
361009,
361046,
},
["Teleporte de Saguão"] = {
361013,
},
["Cobertura de Frutas"] = {
361014,
377442,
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
["Cavalgar Nemanuro Acelerado"] = {
361072,
361173,
},
["Pulo nas Alturas"] = {
361073,
},
["Evocar Lesma"] = {
367438,
412330,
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
["Lembrança: Livre Arbítrio 01"] = {
361089,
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
361122,
},
["Língua Pegajosa"] = {
361159,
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
["Rolagem Inicial e Final"] = {
361153,
},
["[DNT] KC: Channel Rift"] = {
361154,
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
["Beholder Commander Periodic"] = {
361166,
},
["Evocar Demônios do Comandante Observador"] = {
361167,
},
["Anims: Desvio Aéreo"] = {
361177,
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
361230,
},
["Mina do Castigador"] = {
361231,
361232,
361236,
361257,
367998,
368001,
368002,
368004,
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
361265,
361267,
361269,
361328,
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
["Salto da Plataforma da Rainha Invernal"] = {
361296,
370050,
},
["Consulted with Firim [DNT]"] = {
361297,
},
["Estouro Selvagem"] = {
361302,
361303,
361304,
361305,
366914,
366915,
367337,
367340,
367397,
367399,
},
["Teia do Ocultamento"] = {
361306,
361307,
361308,
},
["Periódico de Comandante Aranha"] = {
361314,
},
["Evocar Demônios do Comandante Aranha"] = {
361315,
},
["Estouro da Luz"] = {
361393,
361654,
1230609,
1230612,
1230640,
1237284,
1282897,
1284126,
1284176,
},
["Evocar Comandante da Legião"] = {
361319,
},
["Evocar Comandante Aranha"] = {
361321,
},
["Evocar Comandante Observador"] = {
361323,
},
["Receive Sylvanas (DNT)"] = {
361331,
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
366353,
367172,
367262,
},
["Rigiálico"] = {
366352,
367171,
367261,
},
["Diligiálico"] = {
367096,
366355,
367260,
},
["[DNT] Generic - Centaur - Falconeer Aura"] = {
361360,
},
["Arco da Obliteração"] = {
361363,
361366,
361403,
361513,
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
["[DNT] Buff Console Locked - B"] = {
361391,
},
["Imagem Espelhada de Mal'Ganis"] = {
361397,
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
["Reambiguação em Massa"] = {
361455,
},
["Magic Fractal Channel to Oracle Bunny (DNT)"] = {
361457,
},
["Quasar em Colapso"] = {
361461,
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
397192,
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
["Desambiguação em Massa"] = {
361539,
},
["Relíquia de Mira"] = {
361542,
},
["Hidrólico Baixo a XAlto"] = {
361546,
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
},
["Seta Górjea"] = {
361563,
361564,
366180,
},
["[DNT] Die in Frost"] = {
361565,
},
["Carga Completa"] = {
361573,
},
["Hidrólico Médio a XAlto"] = {
361574,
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
["Matriz de Carregamento"] = {
361599,
},
["Carga Sísmica"] = {
361602,
368669,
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
["Cosmético do Lich"] = {
361615,
},
["Domínio Inevitável"] = {
361624,
361644,
361653,
},
["Gosma Ambistana"] = {
361627,
},
["Estilhaço de Aço-da-gorja nas Mãos"] = {
361631,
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
},
["[DNT] KCtP: Metal Fragment Thrown"] = {
361655,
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
362009,
362011,
365285,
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
["Sua Fama lhe Precede"] = {
361711,
},
["[DNT] Wombat Color Transform"] = {
361713,
},
["[DNT] Stag Color Transform"] = {
361714,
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
361752,
362418,
362805,
363198,
363199,
363200,
363890,
367450,
},
["Amiga de Um Amigo: Baronesa Vashj"] = {
361758,
},
["Comunhão Harmônica"] = {
361759,
361763,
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
["Bênção do Bastião"] = {
361804,
},
["Vivacidade Venthyr"] = {
361807,
},
["Poder do Necrolorde"] = {
361810,
},
["Dádiva dos Creatii"] = {
364879,
},
["Expulsão Cósmica"] = {
361838,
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
["Forja de Protoforma"] = {
361856,
},
["[DNT] Shard FX"] = {
361858,
},
["[DNT] Spawn Random Wave"] = {
361859,
},
["[DNT] Inoculated"] = {
361865,
},
["Proteção Aguilhoante"] = {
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
361893,
},
["Q4 Wave 3 Death Conversation [DNT]"] = {
361887,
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
361915,
},
["Prisma Estilhaçado"] = {
368363,
368527,
368908,
},
["Pocopoc Perspicaz"] = {
361926,
361927,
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
["[DNT] Scene - Ch7"] = {
361954,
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
406305,
406311,
406494,
407300,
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
362021,
},
["[DNT] Ping: Approach comment"] = {
362017,
362026,
362029,
362032,
1225488,
},
["Dominação Implacável"] = {
362024,
362028,
362030,
364250,
364288,
364292,
367851,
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
["Balanço da Tela"] = {
362049,
},
["Baluarte da Vontade"] = {
362053,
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
["Memorizar"] = {
362082,
362095,
362098,
362101,
},
["Mostrar ao Lançar"] = {
362087,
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
["Add Aura Stacks - Progenitor Power + 3 (DNT)"] = {
362111,
},
["Fragmentos Efêmeros"] = {
362118,
},
["Cadáveres Explosivos"] = {
362123,
362127,
362128,
},
["Passos Estremecedores"] = {
362129,
362130,
362131,
369883,
393397,
},
["Abrigo Anímico"] = {
364869,
364897,
},
["Golpes Corrompidos"] = {
362136,
362184,
364190,
},
["Ferida Corrompida"] = {
362137,
362138,
},
["Lança Dilacerante"] = {
362139,
362150,
362188,
372147,
374711,
},
["Cravos de Escalada"] = {
362141,
},
["Autoridade Inquestionável"] = {
362159,
364024,
364025,
364028,
},
["Falange Ascendida"] = {
362149,
},
["[DNT] Corpse Catcher Marker"] = {
362153,
},
["Barragem de Dúvida"] = {
362156,
},
["Sistema de Parceria"] = {
362167,
},
["Batida da Expulsão"] = {
362168,
362175,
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
},
["Sofrimento Implacável"] = {
362192,
},
["Travessia Realizada"] = {
362200,
},
["[DNT] Cancel Orbs"] = {
362203,
},
["A Singularidade"] = {
363634,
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
["Evocar Tethalash"] = {
362259,
362260,
},
["Evocar Nethalan"] = {
362262,
362263,
},
["Cifras da Semana 8"] = {
362290,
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
["JDP - Test - ScreenEffect"] = {
362311,
},
["[DNT] Enable Energize Orb Extra Button"] = {
362322,
},
["[DNT] KCtP: Orb Energized"] = {
362330,
},
["Força Geoinfusa"] = {
362333,
},
["Estilhaço da Dúvida"] = {
362339,
},
["Totem de Geometal"] = {
362338,
},
["Conduíte de Supressão"] = {
362341,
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
["Chuva do Desespero"] = {
362391,
362392,
362393,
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
362406,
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
["Flight (DNT)"] = {
362503,
362520,
362523,
},
["Jugo da Dominação"] = {
362505,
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
["[DNT] Attuning"] = {
362563,
362564,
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
["Add Aura Stacks - Progenitor Power + 12 (DNT)"] = {
362687,
},
["Fragmentos de Buraco de Minhoca"] = {
362693,
},
["Buraco de Minhoca Interdimensional"] = {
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
["Buraco de Minhoca Interdimensional A para B"] = {
362761,
363600,
},
["Visual de Desaparecimento de Alma"] = {
362766,
},
["Determinação Maníaca"] = {
362780,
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
["Raio Central"] = {
362794,
},
["[DNT] Sand Disturbance"] = {
362796,
},
["Radiação Cósmica"] = {
1228367,
1232894,
1237776,
1260766,
1260777,
1260779,
1260781,
1260786,
1260814,
},
["Impacto Górjico"] = {
362804,
362807,
363486,
363519,
},
["Maw Blast Periodic (DNT)"] = {
362808,
},
["Pocotiro de Precisão"] = {
362809,
363384,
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
["Impactos de Fissura Rachando"] = {
362846,
363631,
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
["Esmagamento do Infinito"] = {
362984,
},
["Luz Restaurativa"] = {
362990,
362991,
},
["[DND] Power Bar  - Aura - Supportive Coroutine"] = {
362996,
},
["Summon Orb [DNT]"] = {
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
363022,
},
["Cerimônia de Desaparecimento do Vulto"] = {
363023,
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
363101,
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
["Mudança Cósmica"] = {
363090,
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
431964,
431965,
436030,
436114,
446187,
449772,
449790,
449791,
450457,
453376,
453849,
454344,
455589,
},
["Nascence Attendant Ride Cancel (DNT)"] = {
363105,
},
["Supernova de Gênese"] = {
363112,
},
["Kbato"] = {
363113,
363918,
},
["Exaustão Primordial"] = {
363119,
},
["Nuclearizado"] = {
363131,
364945,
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
["Mecanismo do Oblívio"] = {
363174,
},
["Chamado do Oblívio"] = {
363175,
},
["Emersão do Vulto da Gorja"] = {
363176,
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
["Constelar"] = {
363298,
363629,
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
368540,
368542,
368965,
},
["Laçando"] = {
363307,
},
["[DNT] Remove Aura"] = {
363308,
1222870,
1293796,
},
["[DNT] Cancel Summons and Debuffs"] = {
363309,
},
["Roped Bird [DNT]"] = {
363314,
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
["Autorrecriação"] = {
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
363338,
366401,
},
["[DNT] Console 2 - Cypher No Longer Detected - Reopen Console"] = {
363342,
},
["Pocopoc Supimpa"] = {
363346,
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
["Enviar Ping para Ninho"] = {
363373,
363383,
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
414600,
417581,
1230571,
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
363418,
363419,
363520,
363662,
364385,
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
364229,
368671,
},
["Energia Fractal"] = {
363415,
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
["Cronoporte para o Império Negro"] = {
363458,
413931,
},
["[DNT] Progenitor Energy Sensor"] = {
363462,
},
["Núcleo Pequeno"] = {
363467,
363468,
},
["Sombra Viva"] = {
1221230,
},
["Núcleo Dominado"] = {
363476,
363551,
363553,
},
["Ressonador do Gladiador"] = {
363489,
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
["Foice do Leão"] = {
363830,
},
["Ímpeto Flamejante"] = {
383634,
},
["Arranjo do Lócus Interior"] = {
363509,
},
["Matéria Instável"] = {
363517,
365278,
366160,
368492,
},
["Criação Maldita"] = {
363525,
},
["Batida Odiosa"] = {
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
["Resplendor da Protoforma"] = {
363537,
},
["Baluarte Potencializado"] = {
363540,
363541,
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
["Valsa Rúnica Infinita"] = {
364197,
366008,
},
["Rivalidade"] = {
364668,
},
["Gatilho de Tornado"] = {
364234,
364235,
364238,
364556,
},
["Antimatéria Instável"] = {
363593,
365279,
},
["Console Ativado"] = {
363605,
},
["Open Window: Explorer- Zip Line [DNT]"] = {
363606,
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
["Interact (Summon Zip Line Bunny) [DNT]"] = {
363670,
},
["Lucidez Arcana"] = {
363683,
363685,
},
["Batida de Visgo"] = {
363686,
363764,
464285,
464336,
},
["Drop Treasure [DNT]"] = {
363700,
},
["Bufonídeo Paciente"] = {
365061,
},
["Protótipo de Saltador"] = {
365062,
},
["Tesouro Solto"] = {
363705,
},
["Bufonídeo Ferrugem"] = {
365063,
},
["Desenho Atormentado"] = {
363707,
363711,
363714,
},
["Tempestade Súbita"] = {
363716,
},
["Kill Credit: Turn In Chest"] = {
363721,
},
["Turn-In Treasure Chest [DNT]"] = {
363722,
},
["Tormento em Loop"] = {
363726,
},
["Essência Conectada"] = {
363728,
365337,
365339,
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
["Primalist Amplifier - Storm"] = {
363781,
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
["[DNT] Reforging RP"] = {
363801,
},
["Swimming"] = {
363815,
},
["Raiz Intumescida"] = {
363816,
365553,
372552,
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
["montar"] = {
363910,
},
["Empilhamento"] = {
363917,
366769,
},
["Evocar Táxi de Firim"] = {
363914,
},
["[DND] Upgrades - Talent - Cooldown reduction"] = {
363929,
369456,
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
["[DNT] Orb of Transference"] = {
363946,
},
["Técnica Imortal"] = {
364676,
},
["Avatar da Destruição"] = {
456975,
1245089,
},
["Salto 2 para Esfera"] = {
363956,
},
["Salto 3 para Esfera"] = {
363957,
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
364048,
},
["Abrir Alçapão"] = {
363969,
374055,
374056,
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
["Cancelar Luz de Buraco"] = {
364003,
},
["Olhos em Brasa"] = {
364006,
386486,
},
["Reforços de Hiperluz"] = {
364008,
364016,
364046,
364976,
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
},
["Channel: Fire Pillar [DNT]"] = {
364032,
376295,
},
["Ascensão de Hiperluz"] = {
364039,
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
369668,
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
["Espírito da Marca Esquiva"] = {
364088,
},
["Pisada de Draven"] = {
364091,
368211,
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
["Imprimindo"] = {
364109,
364110,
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
["Channel: Show-Off (Lava) [DNT]"] = {
364172,
},
["Channel: Show-Off (Earth) [DNT]"] = {
364177,
},
["Channel: Show-Off (Storm) [DNT]"] = {
364179,
376174,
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
364246,
},
["[DNT] Hold Basket"] = {
364258,
370796,
},
["Ao Abandonar Sem Parar"] = {
364264,
377607,
},
["Onda Germinante"] = {
364269,
364272,
364280,
364281,
364284,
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
364323,
},
["Channel: Carry Barrel (Barrel01) [DNT]"] = {
364324,
},
["Remendão Avançado"] = {
364328,
},
["[DNT] Hold Torch"] = {
364346,
},
["Ritual de Ruína"] = {
364349,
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
["[DNT] Domination Decay"] = {
364364,
364366,
364367,
},
["Crescimento Brotante"] = {
364368,
},
["[DNT] Stabbed With Maw Weapons"] = {
364369,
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
["Marca do Cartel"] = {
364426,
366183,
},
["Conhecimento"] = {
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
["Clarão de Hiperluz"] = {
364429,
},
["Ping Self and Summons 2 [DNT]"] = {
364430,
},
["Ping Self and Summons 3 [DNT]"] = {
364431,
},
["Ping Self and Summons 4 [DNT]"] = {
364434,
},
["Ping Self and Summons 5 [DNT]"] = {
364435,
},
["Agitado"] = {
364439,
},
["Definir Layout do Andar P2"] = {
364441,
},
["Autodesarmamento (2 s)"] = {
364450,
},
["Víveres Versáteis de Zovaal"] = {
364474,
364479,
364484,
},
["[DNT] Summon Mi"] = {
364486,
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
364520,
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
["Reintegração de Diagrama: Dardejante Ambistano"] = {
364524,
},
["Descriar"] = {
364525,
364582,
364583,
1252047,
1252054,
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
364615,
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
["[DND] Upgrades - Talent - Verbal 2 - Take Over Time - Rank 3"] = {
364636,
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
["Channel: Lava Pool [DNT]"] = {
364671,
376070,
},
["Orbe de Lava"] = {
427365,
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
374084,
},
["Água-viva Aterradora"] = {
364695,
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
["Herbalmente Agravado"] = {
364737,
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
["Barreira de Essência"] = {
364811,
},
["Proteção Cósmica"] = {
364822,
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
364866,
},
["Núcleo Rachado"] = {
364843,
},
["Acionar"] = {
364846,
368801,
368804,
368887,
369119,
},
["Dismiss Real Core Bot (DNT)"] = {
364862,
},
["Ping de Poco Oeste"] = {
364887,
},
["Ataque Ilusório"] = {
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
["Subir no Jiro Primordial"] = {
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
["[DNT] Mine Visuals"] = {
364980,
},
["[DND] Pocopoc Energy"] = {
364981,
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
},
["Test <DNT>"] = {
365003,
},
["Estrela Perversa"] = {
365017,
365992,
366674,
},
["Supernova Efêmera"] = {
365018,
},
["Meleca Paralisante"] = {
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
["Reflexões Sombrias"] = {
365121,
365451,
},
["Pisada de Comando"] = {
365053,
},
["[DNT] Start KalirConvo"] = {
365054,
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
368672,
368673,
368674,
368676,
368814,
368815,
369168,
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
["Check: Construction Done [DNT]"] = {
365160,
},
["Construction Table Aura [DNT]"] = {
365163,
},
["Batida Cósmica"] = {
365171,
},
["Barreira Conspurcada"] = {
365633,
},
["Golpes da Proteção"] = {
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
365413,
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
["RTC: Free Will Credit"] = {
365259,
},
["Flor de Esmeralda Aprimorada"] = {
365262,
},
["Esporos Virulentos"] = {
365267,
},
["Golpes Humilhantes"] = {
365269,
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
["Prisma Esmagador"] = {
365294,
},
["[DNT] Throw Water"] = {
365296,
},
["Protocolo de Eliminação"] = {
365299,
365301,
410764,
},
["[DNT] Ping Oracle"] = {
365303,
},
["Ferida Fásica"] = {
365309,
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
["[DND] Upgrades - Talent - Glyphic 2 - Duration Increase - Rank 2"] = {
365335,
},
["IGC: Raszageth the Storm-Eater"] = {
365341,
369205,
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
},
["Ira do Devorador da Tempestade"] = {
365374,
},
["Protocolo de Ajuste de Tamanho"] = {
365376,
},
["Check if 65330 and 65337 completed to auto complete 64889  (DNT)"] = {
365380,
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
["[DND] Upgrades - Talent - Glyphic 2 - Keep More Buffs - Rank 1"] = {
365402,
},
["[DND] Upgrades - Talent - Glyphic 2 - Keep More Buffs - Rank 2"] = {
365403,
},
["[DNT] KC: Grant Meet Credit"] = {
365405,
},
["Domínio Total"] = {
365418,
365444,
},
["Encarnação do Tormento"] = {
365419,
},
["Exaustão Efêmera"] = {
365422,
},
["Tremor Submerso"] = {
365424,
365440,
365442,
365574,
},
["Consumir Vitalidade"] = {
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
["Fingir de Morto Permanente (Desaturado, Efeito da Gorja)"] = {
365443,
},
["Visual do Sucesso Ladrilho de Fogo"] = {
365448,
},
["Efêmera Harmonizada"] = {
365455,
},
["Pedra Harmonizadora de Efêmera"] = {
365456,
},
["Onda de Ódio"] = {
365458,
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
393760,
393763,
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
366358,
367092,
367259,
},
["Muco Grudento Ressoante"] = {
365523,
},
["Flexiálico"] = {
366364,
367084,
367258,
},
["Concentrálico"] = {
366359,
367094,
367257,
},
["Velociálico"] = {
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
366351,
367099,
367255,
},
["Potenciálico"] = {
366360,
367098,
367254,
},
["Constiálico"] = {
366363,
367085,
367263,
},
["Curálico"] = {
366356,
367095,
367266,
},
["Toxiciálico"] = {
366580,
367086,
367271,
},
["Deflexiálico"] = {
365968,
367091,
},
["Absorciálico"] = {
366362,
367083,
},
["Reflexiálico"] = {
366584,
367089,
},
["Extratiálico"] = {
366354,
367097,
367267,
},
["Fortiálico"] = {
366583,
367088,
367270,
},
["Robustiálico"] = {
366137,
366585,
367090,
367272,
},
["Confiálico"] = {
366357,
367093,
367173,
},
["Eficiálico"] = {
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
365558,
365561,
365562,
365565,
365698,
},
["Conversa de Agarrar"] = {
365567,
},
["Rajada Forçada"] = {
365569,
},
["Command - Context Text 1"] = {
365573,
},
["Neltharion's Command - Re-issue"] = {
365578,
365579,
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
365732,
},
["[DNT] Beam Visual"] = {
365625,
},
["Barreira Cósmica"] = {
365626,
1246917,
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
365657,
365666,
},
["ATIVAR"] = {
365653,
365655,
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
},
["Feitores do Cartel"] = {
365687,
365689,
365694,
365695,
365696,
365697,
},
["Luz de Buraco Dominado"] = {
365702,
},
["Atualizar Auras da Zona, Mudança de Fase e Proteção"] = {
365706,
},
["Planador Explorador"] = {
365710,
},
["Baluarte Reflexivo"] = {
365714,
365715,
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
},
["Start [DNT]"] = {
365760,
407772,
445148,
},
["Artefato Estranho"] = {
365761,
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
365831,
},
["[DND] Enhancement: Deflection"] = {
365832,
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
["Reivindicação"] = {
415364,
},
["Fabricar Armamentos"] = {
365855,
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
["Veil Gateway Open to Mechagon Credit [DNT]"] = {
365878,
},
["Criações Rejeitadas"] = {
365883,
},
["Ativar Si Mesmo e Evocações 1"] = {
365884,
},
["Genérico - Tremer Câmera Terremoto (Pequeno) - 4 s - Visto Apenas Pelo Lançador"] = {
365885,
},
["Expulsão da Gorja"] = {
365888,
},
["Evocar Combatente Automa"] = {
365892,
},
["Summon the Valkyr (DNT)"] = {
365900,
},
["Formar Armamentos"] = {
365911,
},
["Estouro Górjuro"] = {
365918,
},
["Moldar Realidade"] = {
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
["Rope Coil in Hand [DNT]"] = {
365959,
},
["Estouro Efêmero"] = {
368675,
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
},
["Grânulo do Terminal"] = {
366012,
},
["Gotícula Efêmera"] = {
366015,
},
["Engenho Efêmero"] = {
366016,
},
["Tirania"] = {
366017,
366018,
366019,
366022,
376888,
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
366059,
},
["Resíduo Volátil"] = {
366058,
366090,
},
["Reconstrução Completa"] = {
366062,
368917,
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
366118,
366119,
366120,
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
1296195,
},
["Pocopoc Pacífica"] = {
366157,
},
["Salvaguardas Gravadas"] = {
366159,
366229,
},
["Barreira Rutilante"] = {
366186,
},
["Talho Irrompente"] = {
366187,
},
["Aceleração Potencializada"] = {
366192,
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
463339,
463706,
465861,
1214241,
1233679,
1250945,
1269325,
1269333,
1301379,
1307625,
},
["[DNT] Ping Pocopoc"] = {
366230,
},
["Purify (Cast)"] = {
366235,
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
["Câmera do Catalogador"] = {
366290,
372817,
385025,
385635,
386070,
386504,
400043,
403115,
404936,
406238,
420670,
420716,
420896,
444009,
448448,
1221734,
1248154,
},
["Catálogo"] = {
366294,
372815,
406246,
407888,
1221738,
},
["Bonus Aura (Accepts Override Points)"] = {
366306,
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
["Evocar Portal de Devorador"] = {
366331,
},
["Visuals (DNT)"] = {
366332,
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
},
["Ablação Calcinante"] = {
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
["Sangue de Azeroth"] = {
366404,
},
["Erupção de Azerita"] = {
366410,
473196,
1213138,
1227386,
},
["Feixe de Fusão"] = {
366415,
},
["Energia Cósmica"] = {
366411,
451704,
},
["Cuspe Paralisante"] = {
366412,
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
["[DNT] Jiro Repair Tool"] = {
366429,
},
["Tornilho da Gênese"] = {
369786,
},
["Envolto em Pavor"] = {
366437,
366521,
},
["[DND] Enhancement: Avoidance"] = {
366440,
},
["Pavor Envolvente"] = {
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
["Nova Ancestral"] = {
366564,
366610,
366655,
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
["RTC: Dracthyr Intro - Alliance"] = {
366638,
},
["[DNT] Cancel Summon Poco"] = {
366644,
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
},
["Penguin Soul"] = {
366680,
},
["[DNT] Ping Pocopoc Treasure"] = {
366688,
},
["Play Movie [DNT]"] = {
366690,
},
["Aurelídeo de Pocopoc"] = {
366702,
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
},
["[DNT] Architect's Barrier"] = {
366732,
},
["Pepepoc"] = {
366734,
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
["[DNT] Jiro Channel Visual"] = {
366751,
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
366778,
369794,
},
["Azerita Maculada"] = {
366781,
},
["Hidrólico Alto a Médio (Destruição)"] = {
366785,
},
["[DNT] RP Chat Bubble on Taelia"] = {
366795,
},
["[DNT] Taelia/Bolvar RP Heard"] = {
366796,
},
["Feixe Energizante"] = {
366797,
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
},
["Padrão de Invocação"] = {
366828,
366829,
366830,
366832,
366922,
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
["Sobremontaria de Cervídeo"] = {
366843,
366844,
},
["Fonte da Corrupção"] = {
366845,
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
["Balão de Bate-papo de RP de Tal-Inara"] = {
366961,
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
["[DNT] Clones Up"] = {
367018,
},
["[DNT] Cancel Clones Up"] = {
367019,
},
["Fase Pessoal de Desaparecimento"] = {
367020,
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
},
["Barreira Fásica"] = {
367078,
},
["Tremores Sísmicos"] = {
367079,
367082,
367949,
368744,
368907,
368985,
368987,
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
["Destroços em Queda Aleatórios"] = {
367146,
},
["[DNT] Summon Treasure"] = {
367149,
367396,
367452,
1284711,
},
["[DNT] Full Scale"] = {
367153,
},
["Orientação do Vento: Lagarto Trovejante"] = {
367154,
},
["[DNT] Pollen Visual"] = {
367160,
},
["Efeito Cosmético de Teleporte do Translocador Anciente do PNJ"] = {
367164,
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
["JZB Test Mount"] = {
367190,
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
367203,
367204,
367205,
367207,
367208,
367209,
367210,
},
["Golpes Corruptores"] = {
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
367221,
},
["Portador da Luz"] = {
367223,
},
["Tormento Reverberante"] = {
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
["Elegia dos Eternos"] = {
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
367276,
},
["Relíquia dos Progenitores Maculada"] = {
367277,
},
["Efêmera Enfraquecedora"] = {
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
["Sheep Soul"] = {
367295,
},
["Bat Soul"] = {
367296,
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
368937,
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
["Abrir a Pedra de Pórtico"] = {
367326,
},
["Brilhantismo Crítico"] = {
367327,
},
["Arremetida de Concha"] = {
367329,
},
["Roda de Cantoria"] = {
367331,
},
["Aprendizagem Positiva"] = {
367332,
367425,
},
["Protoforja de Bolso"] = {
368723,
368726,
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
["Ride Orb (DNT)"] = {
367378,
},
["Passeadores Selvagem"] = {
367385,
},
["Glifo do Lupino Espectral"] = {
367387,
},
["Glifo do Vulpino Espectral"] = {
367391,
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
["Queimaduras Sódicas"] = {
367406,
},
["Armadura não consertada"] = {
367413,
368171,
368174,
368219,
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
["Implemento de Difusão do Protetor"] = {
367471,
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
["[DNT] Cancel all Rune Auras"] = {
367550,
},
["Reconvocando"] = {
367551,
},
["[DNT] Complete Puzzle Tracking Quest"] = {
367552,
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
["Sob Fogo"] = {
367570,
},
["Baluarte da Gênese"] = {
367573,
},
["Combatente Detecta Jogador"] = {
367580,
367581,
},
["Decomposição Ambiental"] = {
367584,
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
395965,
396174,
},
["Coturnos da Impunidade em Fúria"] = {
371841,
},
["Escudo do Lar"] = {
372032,
},
["Aura Espelhada"] = {
367626,
},
["[DNT] Check for Senses Sync Already Up"] = {
367635,
},
["{DNT} Cancel Senses Sync Aura"] = {
367636,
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
367704,
},
["Flight Path Backup [DNT]"] = {
367677,
},
["Escalonamento"] = {
367678,
},
["Cabeçada de Vombate"] = {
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
["Reintegração de Diagrama: Lupino do Elo do Coração"] = {
367703,
},
["Crisol"] = {
367706,
},
["Liga de Fogofrio"] = {
367712,
},
["Key"] = {
367715,
},
["Talho de Lupino"] = {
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
["Filme"] = {
367749,
},
["[DNT] Invis"] = {
367757,
},
["[DNT] See Ball"] = {
367758,
},
["Bofetada Cósmica"] = {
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
["Gerar Imagem Espelhada (Ignorar Mudança de Fase, Efeitos Cosméticos do Fantasma)"] = {
367772,
},
["Cancelar Alma Perdida"] = {
367774,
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
["[DNT] Summon: Aethas"] = {
367806,
367845,
367856,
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
["Sala de Monstros do Concílio Limpa"] = {
367827,
367828,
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
["[DNT] On Abandon"] = {
373028,
374652,
396912,
1241510,
1241890,
1242099,
1244612,
1281380,
},
["Reagente Opcional de Zereth Mortis"] = {
367878,
},
["[DNT] Side 10 - Pt 1 - Ping Wave Controller"] = {
367899,
},
["Infusão Celestial"] = {
373840,
373903,
1241059,
},
["Restabilized Area (DNT)"] = {
367908,
},
["Teia Diáfana Ressoante"] = {
367911,
},
["Carapaça Ressoante"] = {
367912,
},
["Muco Ressoante"] = {
367913,
},
["Recrescimento Ressoante"] = {
367914,
},
["Evocar Decomposição"] = {
367919,
367920,
},
["Eclipse Sinistro"] = {
368645,
369294,
},
["Desespero do Remanescente"] = {
368690,
},
["Julgamento Perverso"] = {
369046,
369067,
369071,
369097,
369163,
369165,
369183,
},
["[DNT] Frisson Fight"] = {
367956,
},
["Preservação"] = {
367959,
},
["[DNT] Trigger Berserk"] = {
367964,
},
["Untamed Verdure Treasure 01 [DNT]"] = {
367969,
},
["Areias Prodigiosas"] = {
367972,
},
["Neutralizar Segurança"] = {
367982,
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
368030,
},
["Eclodir"] = {
368035,
368037,
368039,
1304026,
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
},
["Relíquia Wo"] = {
368049,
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
},
["Play RTC: Traitors! [DNT]"] = {
368102,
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
["Veneno Grudento"] = {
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
},
["Drone de Defesa"] = {
368170,
},
["Poção de Examinar"] = {
368173,
},
["Varredura Defensiva"] = {
368177,
},
["[DNT] Racing Bell"] = {
368179,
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
1218925,
},
["Evocar Relíquias"] = {
368237,
368628,
369305,
},
["Locked"] = {
368242,
},
["Destroços Estilhaçados"] = {
368246,
368247,
369803,
},
["[DNT] Ceremony"] = {
368252,
368266,
375610,
},
["[DNT] Cancel Ceremony"] = {
368254,
},
["Superaceleração do Núcleo"] = {
368255,
},
["Superaceleração da Eternidade"] = {
368257,
368529,
369266,
},
["Adicionar Coroa"] = {
368258,
},
["Ping em Criatura"] = {
368260,
},
["[DNT] Waiting for Ch 01 RP to end"] = {
368269,
},
["[DNT] Screechflight Egg Omni-Channeling"] = {
368271,
},
["Evocar e Manter Monarca Gnoll, Desmontado"] = {
368274,
},
["Curas Vinculadas"] = {
368275,
},
["Saca de Frutas Misteriosas"] = {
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
["Armadilha Tóxica"] = {
368286,
368287,
368296,
1286728,
1286731,
},
["Conversa com Comandante-de-escama Viridia"] = {
368293,
},
["Sentinela Carregada"] = {
368295,
},
["Evocar Monarca Gnoll, Montado"] = {
368303,
},
["Evocar e Manter Gnoll Monarca, Montado"] = {
368304,
},
["Ativar EXPLOVÃO"] = {
368309,
368311,
368795,
},
["[DNT] Cancel Q5 Convos"] = {
368310,
},
["[DNT] Mark Complete"] = {
368313,
430502,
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
["Recrescimento de Geoelemental"] = {
368342,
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
368352,
368353,
368354,
368358,
},
["Detonação Ômega"] = {
368355,
368357,
368359,
368360,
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
["Restaurar Recursos"] = {
368436,
368438,
},
["Maré Cósmica"] = {
368440,
368446,
368447,
368448,
368449,
},
["Infusão Ritual"] = {
368442,
},
["Baluarte do Guardião"] = {
368457,
368458,
},
["Ataque do Guardião"] = {
368459,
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
368490,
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
["[DNT] Spell Ping - Lure Matriarch Conversation Over"] = {
368508,
},
["Ímpeto Aguilhante"] = {
368522,
},
["Destruição da Vanguarda de Thrall"] = {
368533,
},
["Destruição da Vanguarda de Sylvana"] = {
368534,
},
["Destruição da Vanguarda de Uther"] = {
368536,
},
["Destruição da Vanguarda de Bolvar"] = {
368538,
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
["Bombardeio Sombrio"] = {
368568,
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
["[DNT] Side 10 - Abandon Event"] = {
368609,
},
["Owen Debug"] = {
368611,
},
["[DND] Ride Vehicle Immunities"] = {
368618,
},
["Graça dos Primogênitos"] = {
368622,
},
["[DNT] Kill Credit: Incense Placed"] = {
368625,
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
["Mandar Gnoll Monarca para Entrega"] = {
368680,
},
["Efêmera"] = {
368682,
368683,
369502,
},
["Bênção do Comando Divino"] = {
369185,
},
["Bênção da Esperança Colhida"] = {
368695,
368701,
},
["Bênção da Vitória Garantida"] = {
369186,
369187,
369188,
},
["Bênção do Fim"] = {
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
1270547,
},
["Alinhamento Harmônico"] = {
368738,
},
["Alinhamento Melódico"] = {
368740,
},
["Cascata de Ressonância"] = {
368754,
368884,
},
["Estrutura de Contenção"] = {
368749,
368870,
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
["[DNT] Clear Auras on Transition"] = {
368817,
},
["Grânulo em Colapso"] = {
368818,
368819,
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
["Transformação de Carcaça"] = {
368895,
},
["[DNT] Periodic Shadowbolt"] = {
368898,
},
["[DNT] On Final Boss"] = {
368902,
},
["Investida Abalroante"] = {
368906,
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
370131,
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
["Chamas purgatórias"] = {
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
},
["[DNT] Absorb"] = {
369030,
},
["Refeição Morsana"] = {
369032,
},
["Chefe Secundário"] = {
369037,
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
369053,
},
["Lançar Pedra"] = {
369055,
394948,
},
["RP Cena 0032 Conversa"] = {
369057,
},
["Estrondo Calcinante"] = {
369061,
369062,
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
421009,
1228290,
},
["Set Health (Random 40%-60%)"] = {
369109,
},
["Brasas Instáveis"] = {
369198,
408447,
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
["Aura Test [DNT]"] = {
369136,
},
["Convo Starter [DNT]"] = {
373622,
},
["Baluarte Terreno"] = {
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
["Dragonflight (Temp)"] = {
369195,
},
["Teleporte para o Futuro Primevista"] = {
369203,
},
["Feixe de Fissura Planetária"] = {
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
["Aprisionamento em Pedra"] = {
369366,
},
["Anduin Kneel Pose [DNT]"] = {
369367,
},
["Bolha da Hora da Saída"] = {
369369,
},
["Manto Duradouro do Exilado"] = {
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
},
["Tormenta Corporificada"] = {
369394,
},
["Channel: Lava Ball (With Pool) [DNT]"] = {
369395,
},
["Proteção Terrena"] = {
375273,
375276,
},
["Peso da Responsabilidade"] = {
369402,
},
["Mapa do Tesouro: Chapada Ohn'ahrana"] = {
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
["Táxi de Andante, reiniciar"] = {
369479,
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
["Totem Estremecedor"] = {
369615,
369618,
369700,
382302,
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
["Socorrista Mestre"] = {
369672,
},
["Escudo Ricocheteante"] = {
369677,
},
["Trilha Incandescente"] = {
369685,
369688,
369710,
385261,
400957,
400958,
456626,
458790,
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
457712,
},
["Talk>Exclamation [DNT]"] = {
457713,
},
["Conversation Aura: Talk/Question/Exclamation [DNT]"] = {
369706,
457704,
},
["Arcane Image: Furbolg [DNT]"] = {
369711,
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
["Cântico de Guerra"] = {
369780,
},
["[DNT] Laura Training Timeline"] = {
369778,
},
["Forja de Obsidiana"] = {
371235,
},
["Pedra do Juramento Obsidiana"] = {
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
["Rede Longa Versátil"] = {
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
369946,
},
["Portal: Luaprata"] = {
438381,
1224058,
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
["Grungir Escapes [DNT]"] = {
369926,
},
["Pedregulho Colapsante"] = {
369927,
400303,
401005,
1295202,
1298313,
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
["Mascote Shikaar"] = {
370006,
},
["Reiniciar Corrida"] = {
471915,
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
370306,
},
["Atleta de Bolabol"] = {
370095,
},
["Ancorar Reposicionamento"] = {
370103,
370107,
},
["Evocar Kodethi"] = {
370111,
},
["Kodethi"] = {
370112,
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
["Barragem de Vento"] = {
370140,
391299,
391300,
391301,
},
["Arrancar Penas"] = {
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
["[DNT] Throw Screechflight Necklace"] = {
370196,
},
["[DNT] Kill Credit - Screechflight Pendant Active"] = {
370197,
},
["Onda de Vento"] = {
370198,
},
["[DNT] Re-Cast On Player - Screechflight Cursewive Disguise"] = {
370203,
},
["Colocando Ossos"] = {
370206,
370227,
374798,
},
["[DNT] Cancel Client Scene"] = {
370215,
377818,
377855,
377976,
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
370365,
371207,
371216,
371222,
},
["RP Cena 0001 Conversa"] = {
370258,
471741,
471750,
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
["[DND] Cancel Zoom"] = {
370280,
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
["[DNT] Screechflight Butcher Swing"] = {
370351,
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
370405,
371247,
371248,
371249,
},
["[DNT] Hold Tuskarr Child"] = {
370379,
},
["Most NPCs Dead - Give Kill Credit"] = {
370381,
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
["Frasco do Isolamento Carregado"] = {
371385,
},
["Terra Estremecente"] = {
370467,
},
["Pilar"] = {
370470,
371053,
371154,
},
["Escavar Tesouro"] = {
370471,
},
["Arrombamento Mágico"] = {
370474,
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
["Elmo Bolhoso"] = {
370506,
},
["Sabellian"] = {
370509,
},
["Quebramundos"] = {
370512,
},
["Arrombamento Arcano"] = {
370542,
370680,
370681,
},
["[DNT]Remove Lord Basilton's Aura"] = {
370549,
},
["Jogo Virado"] = {
408783,
408784,
408787,
408795,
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
["Guarida de Terra Viva"] = {
370574,
},
["Presença Elemental"] = {
370584,
},
["Favorecimento de Eluna"] = {
370586,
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
["Arcane Image Illusion Effect [DNT]"] = {
370617,
},
["Cancel Remorseless Winter [DNT]"] = {
370619,
},
["Coesão Elemental"] = {
370623,
370624,
370625,
370629,
370632,
370643,
},
["Guarida Elemental"] = {
370634,
},
["Marca Fulgurante"] = {
370658,
370659,
373053,
422589,
},
["Espelho em Fúria"] = {
370644,
},
["Fluxo de Lava"] = {
412047,
416232,
423406,
426997,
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
371513,
371518,
371520,
},
["10.0 Alchemy Recipe Template (DNT)"] = {
370669,
},
["Aura de Limpeza"] = {
370670,
},
["Caldeirão de Poção do Poder Extremo"] = {
371588,
371608,
371613,
},
["Caldeirão dos Pookas"] = {
371711,
371712,
371713,
},
["[DNT] Screechflight Sauciere Disguise"] = {
370674,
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
["Cosmetic - SpecialUnarmed"] = {
370716,
},
["Incenso da Sagacidade"] = {
371241,
},
["Incenso Exultante"] = {
371463,
371499,
},
["Incenso Férvido"] = {
371496,
},
["Percepção Ilustre"] = {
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
["Foco Cintilante"] = {
370792,
},
["[DNT] Apply Override Shimmering Focus"] = {
370793,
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
["Consumir Chaves"] = {
370884,
},
["Channel: Read Dragon Book (SitGround) [DNT]"] = {
370885,
},
["Clarão das Brasas"] = {
370887,
},
["Guardião Gêmeo"] = {
370888,
370889,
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
["Cosmetic - Fish"] = {
370907,
370974,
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
433066,
},
["Iniciar Pesca"] = {
371004,
},
["Estilhaços Farpados"] = {
371005,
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
375865,
400751,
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
["Cidadela de Obsidiana"] = {
371094,
372607,
},
["[DNT] Harleen Taxi, Eject"] = {
371099,
},
["Ovo no Ensopado"] = {
371111,
371284,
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
["Desaparecimento do Pilar Telúrico"] = {
371198,
},
["[DNT] Harpy Chef Hat - Visual"] = {
371217,
},
["Emissor de Reconfiguração"] = {
372629,
},
["[DNT] Transfer"] = {
371227,
371229,
},
["Oito Pernas de Fúria"] = {
371230,
372497,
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
["[DNT] Harpy - Side 10 - Abandon Spell"] = {
371252,
},
["[DNT] Glider Down - Aura"] = {
371256,
},
["Fôlego Renovante"] = {
371257,
},
["Raiva Corruptora"] = {
371259,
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
["Conjunto de Agulhas de Dracônio"] = {
371302,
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
["Espetos de Armadura"] = {
378994,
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
["Elementais Aplacados"] = {
371382,
},
["[DNT] Gorloc Shells - Blowing Conch"] = {
371389,
},
["Martelo de Consertos de Serevita"] = {
371395,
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
["[DNT]Lord Basilton Guardian"] = {
371404,
},
["[DNT] Cancel Screechflight Disguise"] = {
371408,
396083,
},
["[DNT]Remove Basilton Summon Aura"] = {
371409,
},
["[DNT] Taxi Engine Flame VFX"] = {
371411,
},
["[DNT] Matriarch Summoned - Aura"] = {
371414,
},
["Evitar Salto"] = {
371418,
},
["Chama do Concedente da Vida"] = {
371426,
371445,
},
["Chapéu de Abóbora"] = {
371429,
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
["[DND] Attempt Survey"] = {
371478,
},
["Evocar Cristal da Água"] = {
371486,
},
["Frio Entorpecente"] = {
389434,
396088,
397494,
397495,
397496,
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
["Preparar Caldeirão de Poção do Poder Extremo"] = {
371535,
371606,
371611,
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
371990,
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
["Despawn Vine Locked Chest Bunny"] = {
371619,
},
["High Society Duck [DNT]"] = {
371620,
},
["luke test (DNT)"] = {
371623,
},
["Marca Condutora"] = {
371634,
375331,
376807,
391600,
392759,
395281,
395295,
397487,
},
["Channel: Decay to Target [DNT]"] = {
371632,
},
["Forçar Lançamento de Evocação"] = {
371639,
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
374403,
378025,
460312,
460322,
460323,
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
["Wear Belloc's Hat [DNT]"] = {
371683,
},
["Dando Banana"] = {
371685,
371686,
371687,
},
["Cetro do Meridiano"] = {
371690,
371691,
},
["Procurando na Bolsa"] = {
371692,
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
["Infusão Pairante"] = {
371704,
371705,
},
["Consagrado"] = {
371780,
},
["[DNT] Convo 1"] = {
371719,
},
["Hold Bucket"] = {
371721,
},
["Caixote de Suprimentos"] = {
371722,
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
["Ping Water Collector"] = {
371750,
},
["[DNT]Watery Essence"] = {
371752,
},
["Veias Vilinfusas"] = {
371755,
},
["Coração Entrópico"] = {
371758,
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
373059,
378751,
391593,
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
371911,
},
["Despawn summoned units [DNT]"] = {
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
["Channel: MEGA Decay to Target [DNT]"] = {
371906,
},
["[DND] Dragonbane Keep Vista"] = {
371907,
},
["In Scenario Area Trigger [DNT]"] = {
371912,
},
["Conspirar"] = {
371931,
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
372802,
412285,
416258,
},
["Pavio Vivo"] = {
403561,
403562,
},
["Corrente Ardente"] = {
371966,
374451,
},
["Ondas Visguentas"] = {
371967,
371973,
372028,
372039,
},
["Atraso de Alvo de Arremesso"] = {
371969,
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
["Rapidez Fulgurante"] = {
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
["Para Orgrimmar"] = {
372131,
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
["Estrela Pega 2"] = {
372214,
},
["Placa de Obsidiana"] = {
372221,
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
444769,
445606,
},
["Dragging Tuskarr (DNT)"] = {
372277,
372278,
},
["Batida Estelar"] = {
372283,
},
["[DNT] Arrived"] = {
372285,
},
["Essência Replicadora"] = {
372294,
372321,
372324,
372325,
372327,
372421,
},
["Bateria Conflagrante"] = {
372296,
},
["Observar a Cidadela"] = {
372300,
},
["[DNT]Kill Credit"] = {
372304,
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
401182,
401184,
},
["Retirada Rápida"] = {
401025,
},
["Desintegração em Massa"] = {
372415,
401653,
401676,
402606,
411049,
411348,
411355,
},
["Essência Exaurida"] = {
372422,
},
["Na companhia de Zera"] = {
372444,
372446,
},
["Testing Scene"] = {
372447,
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
["Hand materials to Kuliqa [DNT]"] = {
372509,
},
["Kuliqa makes weapons [DNT]"] = {
372513,
},
["Chamar Zera"] = {
372518,
},
["Dispensar Zera"] = {
372520,
372521,
},
["Senhor do Tempo"] = {
372527,
},
["Risada Horrenda"] = {
372529,
},
["Lança Rubi"] = {
373203,
},
["Dragonflight Scaling Aura"] = {
372534,
},
["[DNT] Sonava's Conversation Restarter"] = {
372537,
},
["Ápice do Gelo"] = {
395372,
},
["Summon Bronze Temple Crystal - Zera"] = {
372541,
},
["Fuzilaria Calcinante"] = {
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
372562,
432152,
432153,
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
372576,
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
["Equipamento de Sobrevivente do Futuro Primevista"] = {
372586,
},
["Teleport Underwater (DNT)"] = {
372588,
},
["Runa de Fogo"] = {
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
382071,
},
["Essência Caótica"] = {
372625,
372626,
372627,
372628,
372640,
385020,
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
["Infusão Primeva"] = {
372693,
},
["Impacto Escavador"] = {
372710,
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
1292220,
},
["Destruir Carne"] = {
372745,
},
["Alvo de Corrida Rápida"] = {
372746,
406109,
},
["Teleport To Safe Loc [DNT]"] = {
372748,
},
["[DNT] Client B - Obsidian Citadel"] = {
372753,
372754,
},
["Post RTC Conversation [DNT]"] = {
372755,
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
["Item Equipado Rastreador de Mascote"] = {
372785,
},
["Disco Ressonante"] = {
372788,
},
["Uktulut Backwater - Force Reaction 1 [DNT]"] = {
372790,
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
["Estabilização Arquitetônica"] = {
372841,
},
["Aracnídeo do Sopro Gélido"] = {
372842,
372843,
373336,
},
["Arisca"] = {
372849,
},
["Tempestade Gélida"] = {
1311543,
1312761,
},
["Deixar Cena do Acampamento Antônidas"] = {
372852,
},
["Ritual da Pirovinculação"] = {
372864,
372865,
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
["Fire Cannon (DNT)"] = {
372977,
372982,
},
["[DNT] Procession Kill Credit"] = {
372981,
},
["Impulso de Essência"] = {
409899,
},
["[DNT]Lord Basilton Summon in Hay"] = {
372987,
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
["Mancha de Lama"] = {
373034,
},
["Despertar Dragonetes"] = {
374754,
375490,
385632,
1305839,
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
["Cancel Ipko Dropped [DNT]"] = {
373045,
},
["[DNT] Time Beam Ping"] = {
373047,
},
["[DNT] Timelings Spawn"] = {
373062,
},
["Chutar Corda"] = {
373064,
},
["Desaparecimento da Corda"] = {
373070,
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
["Súplica das Escamas de Ébano"] = {
373135,
373138,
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
373183,
},
["Conversa com Sandovren Libertado"] = {
373182,
},
["[DNT] Lathos sacrifice"] = {
373186,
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
["Kill Credit: Primalist Portal"] = {
373211,
397433,
397434,
397435,
},
["Ira Insidiosa"] = {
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
453087,
},
["Evocar Canaz das Cinzas 1"] = {
373222,
373224,
},
["[DNT] Gnoll says Probably"] = {
373225,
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
["Cristal Drenante do Tempo"] = {
373261,
},
["Potencial Fatídico"] = {
374653,
374654,
},
["Destino Fatídico"] = {
374656,
374657,
},
["Vínculo Vital"] = {
376252,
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
373415,
373416,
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
["Summon Edress"] = {
373472,
},
["Evocar Arquivista Edress"] = {
373476,
},
["(DNT) RIVER RAPIDS RIDE: Override Spells"] = {
373480,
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
373538,
373539,
373624,
373625,
373870,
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
["Nuvem Glacial"] = {
384972,
384976,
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
},
["Tutaqan responds to help [DNT]"] = {
373584,
},
["Ventos das Ilhas"] = {
373586,
373596,
378392,
},
["Obter Sinete da Guarnição"] = {
373588,
},
["[DNT] Temporal Mote - Cosmetic"] = {
373590,
},
["[DNT] Temporal Mote Drained"] = {
373594,
},
["Infecção Definhante"] = {
373595,
396303,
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
1266247,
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
["[DNT] Test - Upside Down Basilisk"] = {
373689,
464088,
},
["Voo para Longe!"] = {
373690,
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
},
["Dragonriding: Anim Replacements [DNT]"] = {
373750,
},
["Phase: Blacktalons Stealthed"] = {
373752,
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
["[DND] Create Area Trigger - Dustcloud"] = {
373891,
},
["[DNT] Earth Props"] = {
373892,
},
["[PH] Swipe"] = {
373894,
},
["Raízes Decompostas"] = {
373897,
},
["[DNT] Ping Scaleguard"] = {
373901,
},
["Caminho Congelado"] = {
373904,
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
374085,
382573,
382578,
},
["Crédito de Abate de Emboscada 1"] = {
373938,
},
["Estouro Apodrecido"] = {
373940,
},
["Totem Putrestouro"] = {
373942,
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
387106,
396161,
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
373969,
373970,
374174,
374180,
391298,
456491,
465424,
1235782,
},
["Brúfalo Tocado pela Tempestade"] = {
373967,
},
["Fulgor da Glória"] = {
385528,
459453,
459469,
459472,
459475,
459586,
466040,
466042,
467230,
474193,
1219245,
1248723,
},
["Estocada de Misericórdia"] = {
373978,
},
["Patuá da Graça do Ancestral"] = {
373979,
},
["Pagamento da Caçada"] = {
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
391198,
},
["Chacina Calcinante"] = {
374024,
376972,
376973,
392149,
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
["Energia Terrana"] = {
374033,
397198,
397199,
},
["Machados Meteoríticos"] = {
374036,
374038,
},
["Raiva Avassaladora"] = {
382767,
},
["Machado Meteorítico"] = {
374039,
374041,
375214,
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
["[DNT] Add Aura Stacks - Time Power (10)"] = {
374077,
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
["Hanging [DNT]"] = {
374094,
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
["Intuito Devastador"] = {
374134,
387464,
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
["Carregando Ovo Imbuído"] = {
374160,
},
["Broto de Meridiano"] = {
374161,
},
["Channel: Drink Bottle (Reliquary) [DNT]"] = {
374168,
},
["Channel: Hold Lantern (Reliquary) (Undead Female Only) [DNT]"] = {
374171,
},
["Chuva de Pedregulhos"] = {
374175,
},
["Drop Infused Egg [DNT]"] = {
374177,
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
["Ovo Imbuído Largado"] = {
374195,
},
["Dragonriding: CustomSpell01 [DNT]"] = {
374198,
},
["Fly Kite (To Target) [DNT]"] = {
374199,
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
["Dragonriding: AdvFlyDownStart to AdvFlyDown (5s Max) [DNT]"] = {
374234,
},
["Channel: Wind from Target  [DNT]"] = {
374242,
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
["Embalo Profano"] = {
374265,
},
["Febre do Ouro"] = {
374270,
},
["DNT] Hazard Tornado Wind Burst"] = {
374276,
},
["Golpe da Morte Aprimorado"] = {
374277,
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
["Superarrebatamento"] = {
374346,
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
["Hazard Whirling Updraft Visual [DNT]"] = {
374374,
},
["Assimilação"] = {
374383,
1300618,
1300686,
1300698,
},
["Juízo Final"] = {
375054,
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
394588,
394590,
394596,
},
["Do Nada, Ovelha!"] = {
374402,
384017,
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
["10.0 Jewelcrafting - Recipe Template (DNT)"] = {
374436,
},
["Chão Eruptivo"] = {
374471,
},
["Corrente de Aterramento"] = {
374482,
374487,
441399,
},
["Boneca de Desenho"] = {
377557,
377579,
},
["Ídolo da Mãe da Vida"] = {
376837,
},
["Ídolo do Tecencantos"] = {
376836,
},
["Ídolo do Sonhador"] = {
376835,
},
["Ídolo do Guardião da Terra"] = {
376666,
},
["Ampulheta Envolta em Anéis"] = {
376308,
},
["Start: Boat Approach RP [DNT]"] = {
374513,
374515,
383044,
383045,
},
["Kill Credit: Shrub Pruned [DNT]"] = {
374520,
},
["Testando o Orbe da Pedra Primeva"] = {
374524,
},
["[DNT] Channel the Earth Key Cancel"] = {
374527,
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
["Spell Effect - Thunderstorm - Cosmetic"] = {
374576,
},
["Esvoaçar Evasivo"] = {
374578,
},
["Small Fire Area - Cosmetic"] = {
374580,
},
["Puxar com Força"] = {
374599,
1263586,
},
["[DNT]Titan Keeper 2 Stun"] = {
374602,
},
["[DNT]Remove Keeper 2 Aura"] = {
374603,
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
["Rompimento Tempestuoso"] = {
374621,
374622,
},
["[DNT] Channel"] = {
374626,
1317998,
},
["Prospecção: Ilhas do Dragão"] = {
374627,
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
374693,
374694,
374696,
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
},
["Dragonriding: AdvFlyFlapUp [DNT]"] = {
374708,
},
["[DNT] Clear Fiery Focus"] = {
374712,
},
["Golpe no Coração Aprimorado"] = {
374717,
},
["Pisada Extenuante"] = {
374720,
374727,
374729,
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
["On Fail, Reset Player [DNT]"] = {
374750,
},
["[DNT] Fish Caught Aura"] = {
374752,
390889,
},
["Bronze Beam on Soil [DNT]"] = {
374757,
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
["[DNT] RIVER RAPIDS RIDE: Boat Animation"] = {
374848,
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
["Fratura Primeva"] = {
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
["Projétil do Castor"] = {
374882,
},
["Evocar Veículo de Merithra"] = {
374891,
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
["[DNT]Reactivate Titan Lightball"] = {
374903,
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
["Comprimento da Corda de Arpão"] = {
374928,
1263677,
},
["Encarnação Fulgurante"] = {
374929,
374930,
374931,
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
["Tempestade Forjada"] = {
374969,
375209,
375211,
375212,
375213,
375243,
375244,
375957,
375958,
377994,
377995,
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
375012,
},
["[DNT] Q2ABC Accept Conversation"] = {
374992,
429800,
},
["Fúria da Forja"] = {
376089,
376090,
376157,
},
["Impaled Furbolg Visual (DNT)"] = {
374997,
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
379050,
},
["Soco Terremoto"] = {
375017,
},
["Chão Estremecente"] = {
375021,
376267,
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
["Com defeito"] = {
375048,
},
["End Event [DNT]"] = {
375062,
392062,
},
["Arremesso de Magma"] = {
375064,
375068,
384250,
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
["Iggy"] = {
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
["Adornos de Presa"] = {
375159,
},
["Remendo de Armadura Toxificado"] = {
375160,
},
["Kit de Armadura Reforçada"] = {
375164,
},
["Tambores de Couro"] = {
375168,
},
["Pelego Crostapétrea"] = {
375173,
},
["Pelego Agitalodo"] = {
375174,
},
["Escamas Terrabrilho"] = {
375178,
},
["Escamas Queimafrio"] = {
375179,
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
["Capucho Fulgurante"] = {
375197,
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
["Send Event Credit Large"] = {
375225,
},
["[DNT] Close Rift"] = {
375239,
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
["[DNT]Water Elemental Beam Aura Cancel"] = {
375288,
},
["[DNT] Summon Deep Wyrm"] = {
375294,
},
["Corrente do Cofre do Guardião da Terra"] = {
375300,
375301,
375304,
375305,
376895,
393152,
},
["[DNT] Ping RP"] = {
375308,
375862,
},
["Fishing (Mechagon Pole + Azsuna Bobber) [DNT]"] = {
375314,
},
["[DNT] On Abandon, Reset"] = {
375315,
375334,
1220792,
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
376677,
},
["[DNT] Empty Energy"] = {
375328,
},
["Canalização de Vento"] = {
375329,
},
["Patinho Perdido"] = {
375336,
},
["[DNT] Ping Rymek"] = {
375340,
},
["[DNT] Kill the Wind"] = {
375354,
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
["Fumaça da Carvão"] = {
375380,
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
["[DNT] Spawn Lasher"] = {
375425,
},
["Sopro da Vida"] = {
375427,
375523,
375743,
386927,
},
["Despertar as Chamas"] = {
375428,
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
["Evocar Mirábola Giratreco"] = {
375454,
375456,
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
["Oferenda de Tigari"] = {
375472,
},
["Somnius"] = {
375496,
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
["Impaled by Djaradin Spear [DNT]"] = {
375563,
},
["Toda lisa!"] = {
375572,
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
["Crescimento Errático"] = {
375606,
},
["Nevasca Pesada"] = {
375599,
375621,
376671,
},
["Collibrius"] = {
375600,
},
["Farpa"] = {
375605,
383455,
394000,
408551,
},
["Foco Congelado"] = {
375617,
},
["Egg Wagon Dies [DNT]"] = {
375623,
},
["Gain Egg Wagon Death Area Trigger [DNT]"] = {
375624,
},
["Orbes Flamejantes"] = {
410542,
429875,
},
["[PH] Orb Spell"] = {
375635,
375640,
375641,
},
["Egg Wagon Death Ping [DNT]"] = {
375639,
},
["[PH] Brown Flowered Porcupine"] = {
375644,
},
["Areias Pairantes"] = {
375646,
},
["Erupção Selvagem"] = {
375647,
375652,
},
["Areias Potencializadoras"] = {
375648,
375651,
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
["[DNT] Lukh visibility"] = {
375695,
},
["Player Condition Test Aura [DNT]"] = {
375696,
},
["Kurog Evoca a Tempestade"] = {
375704,
},
["Battlefield - While Running In [DNT]"] = {
375720,
},
["Estouro de Essência Lazúli"] = {
375721,
},
["Ciclone Enraivecido"] = {
375730,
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
},
["[DNT] Strafe Test"] = {
375775,
},
["Isca de Piranha de Mil-mordidas"] = {
375782,
},
["Isca de Cabeça de Dragão Temporal"] = {
375786,
},
["Isca de Peixe-espinho Cerúleo"] = {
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
["Essência Arenosa"] = {
375793,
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
["Djaradin Execute [DNT]"] = {
375826,
},
["Emergência Eruptiva"] = {
375830,
375847,
375848,
375850,
375851,
},
["Grande Cajado da Guarda-prole"] = {
380178,
380488,
},
["Carry Black Dragon Eggs [DNT]"] = {
375833,
},
["Execute Flavor Trigger [DNT]"] = {
375836,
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
380180,
},
["[DNT] Generic Sound Squisher - Wind Silencer"] = {
375880,
},
["Plantar Estandarte (Lançamento)"] = {
375885,
},
["[DNT] Throw Meat"] = {
375895,
375897,
},
["[DNT]Cancel Mara's Beam"] = {
375896,
},
["Salvar GUID do Cenário"] = {
375906,
},
["Mapa do Tesouro: Thaldraszus"] = {
387040,
},
["Montaria da Kozinha"] = {
375921,
},
["Removing Egg [DNT]"] = {
375925,
},
["Encolhimento Oculto"] = {
375930,
412585,
412586,
},
["Feromônios Engarrafados"] = {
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
395426,
454668,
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
["Incubação Rápida"] = {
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
["[DNT]Water Elemental Channel"] = {
376057,
},
["Demônio do Vento Conjurado"] = {
376064,
},
["Raven Transform [DNT]"] = {
376065,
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
["Alternar Prisma"] = {
376172,
},
["Área da Eternidade"] = {
376177,
376271,
376273,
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
377329,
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
376211,
},
["Bem a tempo"] = {
376204,
},
["Poder da Água"] = {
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
},
["Camp Antonidas Quest Aura [DND]"] = {
376232,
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
381781,
383415,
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
377893,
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
["Carregado por Dragão Negro"] = {
376334,
376335,
},
["Kill Credit: Fly to Obsidian Bulwark [DNT]"] = {
376338,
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
["Terra Envolvente"] = {
376430,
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
376476,
},
["Tiered Medallion Setting - No More Upgrades"] = {
376447,
},
["Limpeza de Raszageth contra Ebyssian"] = {
376459,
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
393825,
},
["Amarra da Gesticulação em Fúria"] = {
387134,
},
["Culotes da Possibilidade em Fúria"] = {
387334,
},
["Veste de Lazulinho"] = {
376500,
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
["Bolsa de Selvatrama"] = {
376528,
},
["Bandagem de Selvatrama"] = {
376530,
},
["Flanela de Polimento Abrasiva"] = {
376533,
},
["Fio de Bordado Fulgurante"] = {
376535,
},
["Magilinha Vibrante"] = {
376538,
},
["Magilinha Temporal"] = {
387302,
387303,
387306,
},
["Revestimento Sedoso Azul"] = {
387339,
396377,
},
["Envoltório de Garra Brônzea"] = {
388069,
},
["Veste do Alquimista de Selvatrama"] = {
376543,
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
["Chapéu de Encantador de Selvatrama"] = {
376549,
},
["Casquete de Pesca de Selvatrama"] = {
376551,
},
["Chapéu de Jardinagem de Selvatrama"] = {
376553,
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
["Bolsa de Reagentes com Costura Simples"] = {
376560,
},
["Desenrolar das Ilhas do Dragão"] = {
376562,
},
["Tenda do Mercado"] = {
376569,
387382,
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
["Diamante Ilimitado Abrangente"] = {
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
376789,
377319,
377873,
378318,
391423,
391452,
},
["Estouro de Ferro"] = {
376761,
},
["Varinha da Negação"] = {
376762,
},
["Treinamento de Iniciante"] = {
376764,
},
["Channel: Lavastorm [DNT]"] = {
376765,
},
["Explosão de Energia"] = {
376772,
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
["Summon Toddy (Aspects)"] = {
376816,
},
["Ping Toddy Entry (Aspects)"] = {
376820,
},
["Ping Toddy Starts Event"] = {
376821,
},
["Atingido por Oferenda"] = {
376824,
},
["[DND] Summon Ice Block Test"] = {
376826,
},
["[DNT] Stage Two Visuals"] = {
376828,
},
["Burning [DNT]"] = {
376838,
1236495,
},
["Bofetada Aérea"] = {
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
["Evocar Pilhas de Ouro"] = {
376858,
},
["Abandon and Reset Personal Phase [DNT]"] = {
376859,
},
["Salva Instável"] = {
377003,
},
["Lança Estática"] = {
376864,
376865,
403404,
},
["[DNT]Tyrannikus Podlings Attacking"] = {
376867,
},
["Foco da Águia"] = {
376870,
},
["Estouro de Essência Rubi"] = {
376872,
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
},
["[DND] Fire Beam"] = {
376917,
},
["Tranca Elemental"] = {
376923,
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
["Encontrar Item Mágico"] = {
376936,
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
["Deliver Report [DNT]"] = {
376950,
},
["Weapon Spawner"] = {
376951,
},
["Ping Toddy Console 5 Complete"] = {
376952,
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
["10.0 Dungeon - Azure Vault - Boss 2 - Draconic Illusion Rune 02 Visual"] = {
377032,
},
["Empalamento Mortal"] = {
377033,
377040,
},
["10.0 Dungeon - Azure Vaults - Boss 2 - Draconic Illusion Rune 03 Visual"] = {
377037,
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
["[DNT]Lasher Submerge/Emerge/Attack/Submerge Cosmetic"] = {
377052,
},
["Selo da Represália"] = {
377053,
1302139,
},
["Aniquilação Ressoante"] = {
380151,
380152,
380153,
},
["Lançamento de Grávitons"] = {
377058,
},
["Primalist Attack (DNT)"] = {
377064,
},
["Desbloquear Dimensionamento de Conteúdo"] = {
377069,
397017,
},
["Ping Toddy Starts Samples Event"] = {
377070,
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
},
["Holding a Shoe [DNT]"] = {
377089,
},
["Rapidez do Andarilho do Horizonte"] = {
377090,
377143,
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
377168,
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
["[DNT] Toss Book"] = {
377156,
1271053,
1271054,
1271070,
1271071,
},
["Khadgar Air Defense (DNT)"] = {
377342,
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
390120,
390121,
390122,
},
["[DNT] Toss Cupcake"] = {
377191,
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
379004,
},
["[DNT] Thal - Ch 4 - Q04 - OnAccept Event"] = {
377203,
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
},
["Hornswog Eating Sunglasses [DNT]"] = {
377227,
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
["Ohn'ahra Captured Visual Effects [DNT]"] = {
377282,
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
383160,
},
["Aprisionamento Pétreo"] = {
377320,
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
},
["Carregando Sassa"] = {
377350,
},
["Frio Perfurante"] = {
377351,
377359,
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
["Oferenda na Boca"] = {
377391,
},
["[DNT] Play RTC: Centaur Caravan 1"] = {
377393,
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
["Destrancar Trava Temporal Bronze"] = {
377404,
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
["[DNT]10_Thal_PLACEHOLDER_MainCh4LostInTime_JSS"] = {
377418,
},
["Rugido Aterrador"] = {
377421,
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
["Ping Summons  - Everyone in Position (DNT)"] = {
377437,
},
["Crescente Aéreo"] = {
377441,
377555,
377556,
377558,
377569,
377767,
},
["Arremessar Fruta-do-dragão"] = {
377443,
},
["Trigger Throw Dragonfruit [DNT]"] = {
377446,
},
["Adorno de Chamas"] = {
397331,
397335,
397347,
397348,
397349,
397350,
397351,
397352,
397353,
},
["Dom da Devoradora de Tempestade"] = {
382091,
},
["Rubi Tonitruante"] = {
382095,
382096,
},
["Postura Elemental: Terra"] = {
377458,
},
["Tocha Maníaca"] = {
382256,
382257,
396434,
},
["Invocação Desesperada"] = {
382417,
395715,
},
["Tempestade Detestável"] = {
396679,
},
["Fura-olho"] = {
377478,
},
["Corrupção da Tempestade"] = {
377480,
377487,
400367,
400368,
},
["Kodethi/Dervishian Intro Conversation"] = {
377481,
},
["Desbloqueio dos Ventos das Ilhas"] = {
377485,
378099,
},
["Lâmina Temporal"] = {
377486,
},
["Enmrgl"] = {
377502,
},
["Projeção Onírica"] = {
377543,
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
1253511,
},
["Pelegos Grossos"] = {
377525,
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
458497,
},
["Erupção do Tempo"] = {
377565,
},
["Veículo da Galeria de Tiro"] = {
377564,
},
["Conversation Aura: Talk/Point/Question/Yes/No/Cheer [DNT]"] = {
377567,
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
["[DNT] Ley Line Kill Credit"] = {
377622,
},
["Berserk: Agressão Incontida"] = {
377623,
},
["Golpe Sorvedouro"] = {
377629,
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
393898,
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
["Cosmetic - Stuck in a Trap"] = {
377681,
},
["Tabuletas de Leitura"] = {
377687,
},
["Mina Rastejante Reciclada"] = {
377689,
377701,
},
["Mão no Bucho, Pé na Tábua."] = {
377696,
},
["Wind Cast - generic, hands, 8 sec cast [DNT]"] = {
377706,
},
["Desbloqueio de Surto Rodopiante"] = {
377709,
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
["Visão Desconcertante"] = {
377782,
},
["Dar Baga Selvagem"] = {
377783,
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
},
["Knockdown + Event (DNT)"] = {
377803,
},
["[DNT] AI Cast: 10Z1-WQ09"] = {
377815,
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
},
["Expelir Intrusos"] = {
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
["Play Aggro Audio [DNT]"] = {
377958,
},
["Gulchak Move to Location Ping"] = {
377959,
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
["Soltar Filhote Ferido"] = {
377992,
},
["Ventos Mortíferos"] = {
378003,
378103,
},
["Generosidade"] = {
378006,
378008,
378009,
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
["Atmosfera Esmagadora"] = {
378095,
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
},
["Tarasek Carregando Caixas"] = {
378114,
},
["[DNT] Mucklings Arise - 2 - Summon"] = {
378119,
},
["Reunião para a Vitória"] = {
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
["Salto a Jato Roubado"] = {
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
},
["Cajado Ch2Q1 Recebido"] = {
378224,
},
["Ajuda do Espírito Ancião"] = {
378228,
},
["Catering Test (DNT)"] = {
378227,
},
["Kit Visual de Feitiço do Ataque Automático de Dathea"] = {
378231,
},
["Tenacidade de Basran"] = {
378238,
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
["Atraindo Protodragão"] = {
378254,
378303,
378304,
378305,
},
["Mirada Malévola"] = {
378262,
421974,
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
["Lambida Grudenta"] = {
378307,
378309,
381908,
},
["Fim Ígneo do Rompe-céus"] = {
378310,
},
["[DNT] Summon Magma Rock"] = {
378313,
378389,
},
["Iniciativa do Dragoneiro"] = {
378409,
388673,
389959,
396957,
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
},
["Inside Thomas's Vista [DNT]"] = {
378455,
},
["Mortalha Nulificadora"] = {
383610,
383618,
},
["[DNT] Eruption - Targetting"] = {
378598,
},
["Tormento Gélido Pesado"] = {
378746,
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
["Inundar"] = {
378776,
378777,
},
["Talho Febril"] = {
378780,
378781,
},
["Ataque Tempestuoso"] = {
378792,
396844,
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
["Catch - Throwing"] = {
378822,
},
["Catch - Impact"] = {
378823,
},
["Preparado Explosivo"] = {
378824,
378827,
},
["Olho Elemental"] = {
378830,
},
["Mutilação Mágica"] = {
378832,
},
["Presença Esmeralda"] = {
378837,
},
["Bênção do Inferno"] = {
378841,
},
["Inimizade Concentrada"] = {
378845,
},
["Sede Gélida"] = {
378848,
},
["Saraivada Arcana"] = {
1272965,
},
["Sair do Abrigo da Guerra"] = {
378852,
},
["Munição Pesada"] = {
378910,
426891,
},
["Munição Leve"] = {
378913,
},
["Evocar Guardião Zéfiro"] = {
378926,
},
["Sonho Lúcido"] = {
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
["Dracthyr Starting Experience - Stormwind Gate Scene [DNT]"] = {
378975,
},
["Barreira do Console Principal"] = {
378976,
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
["Barreira Congelante"] = {
379052,
381591,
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
["Anomalia Excêntrica das Ruínas de Karnthar"] = {
379398,
},
["Crédito de Interação com Registro de Vigia"] = {
379400,
},
["Arremessar Lava"] = {
379406,
379408,
381329,
394970,
394971,
394972,
},
["Nevoeiro da Decomposição"] = {
379409,
},
["Evocar Infusor Volátil"] = {
379412,
396000,
},
["Dragonriding: AdvFlyDown (+AdvFlyDownEnd) + Speed Aura [DNT]"] = {
379415,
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
["Rajadas Residuais"] = {
380016,
385346,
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
["Summon Lunker (Lava)"] = {
380169,
},
["Determinação do Cruzado"] = {
380188,
},
["Serpe Devoradora"] = {
380482,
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
["[DNT] MAD WITH TREASURE!!! - Periodic"] = {
381245,
},
["[DNT] Necromancer Cosmetic Aura"] = {
381247,
},
["Escamas Elétricas"] = {
389202,
1251538,
},
["[DND] Call for Boss"] = {
381252,
},
["Terra Desperta"] = {
395960,
397779,
403209,
},
["I'm a Template Character"] = {
381259,
},
["Local da Investida 001"] = {
381261,
},
["Local da Investida 000"] = {
381263,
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
["Energia Crescente"] = {
381302,
384406,
397367,
},
["Repulsão de Soco Gigante"] = {
381303,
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
398162,
398308,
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
["Cancel Aura (DNT)"] = {
381374,
456482,
456672,
456888,
456949,
463809,
1239737,
},
["Gossip conversation [DNT]"] = {
381390,
},
["Training Dummy Aura C [DNT]"] = {
381409,
},
["Scanner Beam SPELL TRIGGER"] = {
381421,
},
["Generic Target Visual [DNT]"] = {
444832,
458405,
1262684,
},
["Breath Fire [DNT]"] = {
381425,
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
["10.0 Explorers - Ch1Q3 - No Quest to Give - Ping Naleidea to Leave"] = {
381457,
},
["Create Yusa's Hearty Stew Recipe (DNT)"] = {
381459,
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
383007,
},
["Desaprender Toda Dragonaria"] = {
381500,
},
["Aprender Dragonaria"] = {
381506,
381569,
381571,
},
["[DNT] Summon Spellwrought Snowman"] = {
381527,
381544,
},
["Kill Credit - Thomas Softheart [DNT]"] = {
381532,
},
["Impactos Pesados"] = {
381535,
381548,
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
["Rasgar Magia"] = {
381582,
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
["[DNT] Enable Ult"] = {
381594,
},
["Cuspe Infernal"] = {
1309548,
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
381663,
},
["Veneno Amplificador"] = {
381664,
},
["Cosmetic - Holding a Large Stick"] = {
381665,
},
["Percepção Concentrada"] = {
381666,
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
381701,
384331,
396075,
},
["Rajadas Instáveis"] = {
381688,
381980,
388557,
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
["Raio da Plataforma de Salto da Terra para o Fogo"] = {
381702,
},
["10.0 Explorers - Ch1Q5 - Ping Naleidea to Leave"] = {
381703,
},
["Cosmetic - Sleep Zzz - Very Small Zs"] = {
381710,
},
["Assustar Zapinhos"] = {
381711,
},
["Ejetar Zapinhos"] = {
381713,
},
["Nuvem de Chuva Triste"] = {
381714,
},
["Chapéu Bacana"] = {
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
["[DNT] Summon Rift - 2a - Raptor"] = {
381739,
},
["[DNT] Summon Rift - 4a - Murloc"] = {
381744,
},
["Vínculo Primordial"] = {
1279819,
},
["Espólios de Neltharus"] = {
381954,
381955,
381956,
381957,
},
["Fortitude dos Kalu'ak"] = {
381769,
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
["Ruined Wagon [DNT]"] = {
381896,
},
["Blaster Ping (DNT)"] = {
381897,
},
["Feliz!"] = {
381899,
},
["[DNT] Rira Energy Controller"] = {
381910,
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
},
["Quaking Cavern [DNT]"] = {
382004,
},
["Cave In [DNT]"] = {
382006,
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
["Arremesso do Gêiser"] = {
382115,
},
["Ídolo da Decomposição Pura"] = {
388606,
},
["[DNT] The Duck's Hat"] = {
382117,
},
["Archote de Signoll Frenético"] = {
395874,
395875,
},
["Isca de Criatura Esquiva"] = {
383132,
442652,
},
["Cancelar Repulsão"] = {
382138,
},
["Egg Sparkles [DNT]"] = {
382158,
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
1230093,
},
["Gerar Banquete de Bichos"] = {
382180,
},
["Melancolia Iminente"] = {
382182,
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
["Dummy aura - argali clone applies aura that is despawn timer, 10 sec [DNT]"] = {
382263,
},
["Roubo Temporal"] = {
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
382963,
},
["Fisher Photo Eligibility [DNT]"] = {
382313,
382314,
},
["Arma Terraviva Aprimorada"] = {
382315,
},
["Carga de Desconstrução Primeva"] = {
386507,
},
["Pinhão de Propulsão de Projétil"] = {
385939,
385942,
386127,
386136,
},
["Mira de Ataque Térmica Avançada"] = {
386156,
386157,
386158,
386159,
},
["S.A.L.V.A.D.O.R."] = {
385817,
385819,
385820,
394109,
394114,
},
["Lata de Combustão de Criaturas"] = {
386768,
386771,
386776,
386790,
386792,
},
["I.S.C.A.P.A.T.O."] = {
386273,
386313,
},
["Granada de Distorção Grudenta"] = {
384535,
384536,
384537,
386551,
},
["Deslocador Gravitacional"] = {
384496,
384501,
384516,
384519,
},
["Fusíveis de Segurança Variados"] = {
382345,
},
["Magazine de Dardos Curativos"] = {
385347,
},
["Deslocador Gravitacional Taca-fácil"] = {
386584,
386587,
386589,
},
["Pilha de Agulhas Infinita"] = {
386324,
386365,
386367,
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
["Caleidoscópio Giroscópico"] = {
385765,
385860,
385885,
385886,
385891,
385892,
},
["Conversation Aura: Talk/Point/Roarr [DNT]"] = {
382409,
},
["Black Dragon Ghost Cosmetic [DNT]"] = {
382420,
},
["Rixa"] = {
382428,
388550,
},
["Arpão de Rubi"] = {
382429,
},
["Santificação"] = {
432977,
433671,
},
["[DND] Tool Visual"] = {
382432,
},
["Cantipútrido"] = {
382435,
382444,
},
["Porcupine Hide Emote [DNT]"] = {
382438,
},
["[DNT] Launch Boulder"] = {
382451,
},
["[DNT] Warn Flyer"] = {
382453,
},
["[DNT] Tuskarr Kite Master"] = {
382456,
},
["[DNT] Olias Finish Ritual"] = {
382457,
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
["10.0 Quest - Plains - Toy - Rock of Appreciation - Summon - Feast of Appreciation - Feast"] = {
382475,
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
},
["Golpes Furiosos"] = {
382529,
390354,
},
["[DNT] Scaps Pot Stuck on Head"] = {
382531,
},
["Vehicle Defense (DNT)"] = {
382535,
},
["[DNT] Ooze Explosion"] = {
382540,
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
["Sad Kits [DNT]"] = {
382562,
},
["Tempestade de Insetos"] = {
382570,
382572,
},
["Disparo Lampejante"] = {
382598,
384287,
},
["Summons Wind Eagles (DNT)"] = {
382603,
},
["Tocado pelo Espírito"] = {
382605,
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
386023,
386035,
392151,
},
["Storm Sphere (DNT)"] = {
382672,
382675,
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
["World RP Cancel Aura"] = {
382706,
},
["Baralho: Em Recarga"] = {
382716,
},
["10.0 Summon Invisible Waypoint on Self"] = {
382718,
},
["[DNT] Call for help"] = {
382722,
},
["Congelamento Cerebral!"] = {
382730,
},
["Energia do Fruto do Dragão"] = {
382733,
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
},
["Proteção Cumulativa"] = {
382800,
},
["Signal Flare (Red Dragon) [DNT]"] = {
382804,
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
382887,
},
["Deleite!"] = {
382885,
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
["Defense Cleanup (DNT)"] = {
382914,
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
["Kill Credit: Infirmary Firmed [DNT]"] = {
383006,
},
["Órbita Elemental"] = {
383010,
},
["Núcleo da Criação"] = {
383012,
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
["Warning: Sendrax Despawned [DNT]"] = {
383028,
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
["Janela de Construção: Farnel de Iguarias Dracônicas Crescente"] = {
383064,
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
["[DND] Summon Area Trigger Bunny 01"] = {
383080,
},
["Treinamento Bárbaro"] = {
383082,
},
["Quebrar Prisão"] = {
383083,
},
["[DND] Quest Complete"] = {
383085,
},
["Isca de Mariposa do Mar Aileron"] = {
383090,
},
["[DND] Summon Mover"] = {
383091,
},
["Guarida Arcana"] = {
383092,
},
["Isca de Pexilha Dourada"] = {
383094,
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
["Farnel de Iguarias Dracônicas Completo"] = {
383146,
},
["Infusão da Decomposição"] = {
383147,
383156,
383161,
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
383218,
387598,
},
["[DND] Area Trigger Triggered Spell"] = {
383167,
},
["Amplificação Lazúli"] = {
383168,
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
421597,
421606,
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
["Dragoneiro Temerário"] = {
383326,
},
["Em Transporte"] = {
383330,
},
["Graça Interior"] = {
383334,
383335,
},
["Bravura Vitoriosa"] = {
383338,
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
["Costa Avivada"] = {
383382,
},
["Surto Putrescente"] = {
383385,
383390,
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
421982,
},
["[DNT] Centaur Hyped"] = {
383402,
},
["Celebration [DNT]"] = {
383411,
469971,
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
},
["Conexão com Colecionador de Cristais"] = {
383431,
},
["Chamas Selantes"] = {
383432,
383433,
383435,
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
["Grilhões Estáticos"] = {
383477,
},
["Trufa Selvagem"] = {
383480,
383487,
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
383500,
383505,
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
["[DNT] Time Pull Complete - West"] = {
383514,
},
["[DNT] Crystal Beam - West - 2 - UI Override Button"] = {
383518,
},
["Runa Gorjeante"] = {
385581,
385582,
385583,
396142,
396143,
396144,
},
["Antler Strike Tree (DNT)"] = {
383537,
},
["Báculo do Explorador Ruído"] = {
386570,
},
["Dracthyr Wings Close R ONLY [DNT]"] = {
383553,
},
["Dracthyr Wings Close L ONLY [DNT]"] = {
383559,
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
["Contrato: Consórcio do Artífice"] = {
454928,
454929,
454930,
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
["Cadáveres Ardentes"] = {
383716,
},
["[DNT] Kill Credit - Night Elf Healed"] = {
383723,
},
["Contenda"] = {
383725,
383867,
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
384544,
385178,
},
["Evocar Mensageiro do Consórcio do Artífice"] = {
383747,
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
["Imunidade Mordaz"] = {
383762,
},
["Stay a While - Player (Reverse Cast) [DNT]"] = {
383763,
},
["Bear Eat Corpse - Blood Spatter (DNT)"] = {
383769,
},
["S.E.L.F.I.E."] = {
383771,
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
["[DNT] Focusing"] = {
383784,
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
["Barreira da Prisão de Labaredas"] = {
1308636,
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
["Recarga de Taivan"] = {
383847,
},
["Enfurecer Frenético"] = {
383848,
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
},
["Vida Inicial"] = {
383861,
},
["Evocar Gotícula"] = {
383864,
},
["Julgamento Irrestrito"] = {
383876,
403064,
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
["Táxi de Vigília de Merithra para o Santuário Sombreado Indisponível"] = {
383930,
},
["Forja do Guardião da Terra"] = {
383932,
},
["Santuário Sombreado para Vigília de Merithra Disponível"] = {
383937,
},
["Tocha Curativa"] = {
383939,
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
386708,
386709,
386711,
386712,
386713,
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
},
["[DNT] Conversation: Brawl"] = {
383964,
},
["Queima Lenta"] = {
383967,
},
["Pancada com o Casco"] = {
383976,
},
["Temporalidade Arcana"] = {
383980,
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
["Summon Peppers [DNT]"] = {
384008,
},
["Pimentas Zandali Cruas"] = {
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
["Channel: Tinker Titan Orb [DNT]"] = {
384023,
},
["Jorro d'Água de Penagreste"] = {
384025,
},
["Projétil de Peixe"] = {
384034,
1266678,
},
["Forçar Lançamento de Projétil de Peixe"] = {
384040,
},
["Supercolidotron"] = {
384061,
384735,
385021,
},
["Fragmentação de Núcleo"] = {
384054,
384096,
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
384119,
384122,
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
["Impacto de Precisão"] = {
467492,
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
["[DNT] Detect Scorchling"] = {
384127,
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
["Mentoria Shikaar: Acerto Crítico"] = {
384159,
},
["Determinação do Algoz"] = {
384162,
384173,
406937,
406940,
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
["[DNT] Channel Staff"] = {
384190,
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
["[DNT] Dead - Resurrect Aura"] = {
384283,
434445,
},
["[DNT] Arcane Stack Aura"] = {
384288,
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
["Abate Instantâneo do Peixe Fora d'Água"] = {
384330,
},
["No NPC Damage Below Override Points% - Test (ERR)"] = {
384335,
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
["De Pé + Pescando"] = {
384458,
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
384560,
},
["Alimentar Kilpi"] = {
384538,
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
384598,
384605,
},
["Bomba Antimagia"] = {
384595,
384596,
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
["Estátua Dragônica Ornada"] = {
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
384647,
},
["Acariciando o Dragonetinho"] = {
384627,
},
["Comando do Alfa"] = {
384629,
},
["Área de Alta Velocidade dos Cascos Atropeladores"] = {
384639,
},
["Bruma da Decomposição"] = {
384659,
},
["Força Debilitante"] = {
384660,
384677,
},
["Escama Perpétua de Granyth"] = {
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
384697,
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
["Evocar Invoca-trovão"] = {
384757,
},
["[DNT] Mirror Image"] = {
384762,
427424,
1217313,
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
["Selo da Caridade"] = {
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
["Peixada!"] = {
384853,
384854,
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
["Totem de Torrente de Tempestade"] = {
384881,
384888,
386427,
},
["Raio de Torrente de Tempestade"] = {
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
["Disparo a Galope"] = {
384896,
384898,
384900,
},
["Selo da Misericórdia"] = {
384897,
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
395247,
395249,
},
["[DNT] Attach Rope to Hornswog"] = {
384959,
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
["Sopa Boa"] = {
384998,
},
["Teste de Determinação"] = {
385002,
},
["Infusão com Terra"] = {
385004,
},
["Near Garden Water [DNT]"] = {
385018,
},
["Velocidade Mecânica"] = {
385030,
},
["Potencialização Lazúli"] = {
385035,
},
["Aura Barrier (DNT)"] = {
385040,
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
["Investida com Salto do Gelo para a Terra"] = {
385066,
},
["Investida com Salto da Terra para o Gelo"] = {
385067,
},
["Cuidando do Dragonetinho"] = {
385070,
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
},
["Máquina de Chute"] = {
385105,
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
["Arcane Air Area Trigger (DNT)"] = {
385132,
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
},
["Manter Céus em Chamas"] = {
385152,
},
["Manter Espiral Etérea"] = {
385162,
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
["Segurando Conjunto de Chá"] = {
385184,
1232522,
},
["Sopro Pútrido"] = {
385186,
388060,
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
["[DNT] Trigger Lava Beam"] = {
385224,
385287,
385288,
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
["[DNT] Lava Beam Counter"] = {
385268,
385278,
385279,
},
["Atordoamento do Crescente Aéreo"] = {
385269,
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
["Montar Tenda de Expedição da Expedição Escama de Dragão"] = {
385333,
},
["Stealth Trigger (DNT)"] = {
385334,
},
["Furtividade Arcana"] = {
385335,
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
},
["Ping do Titã do Cristal"] = {
385357,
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
393441,
393448,
403586,
460162,
1244365,
1251164,
},
["Salto temporal"] = {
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
["Evocar Guardakhan 1"] = {
385400,
},
["Aspiração da Divindade"] = {
385416,
},
["[DNT] Alter Time Poof Visual"] = {
385418,
},
["Orbe de Defesa do Constructo"] = {
385419,
},
["Frenesi Avassalador"] = {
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
["[DNT] Timeline: Balakar Mystic"] = {
385502,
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
["Fishing (Nat Pagle Pole + Murloc  Bobber) [DNT]"] = {
385529,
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
471565,
},
["Orbe Antigo"] = {
385781,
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
["Aprendiz Profissional"] = {
385614,
},
["20% dos Pontos de Vida"] = {
385617,
419973,
},
["Evocar Primevistas"] = {
385618,
385630,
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
["[DNT/Unused] Present Watering Can"] = {
385705,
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
["Abate Coordenado"] = {
385739,
389879,
},
["[DNT] Flight Over - Murloc Hopper"] = {
385741,
},
["Vermelho de Fome"] = {
385743,
1253981,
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
["Scalecracker Bonus Objective [DNT]"] = {
385791,
},
["Channel: FlySitGround [DNT]"] = {
385801,
},
["Arco de Caça"] = {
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
},
["Frenesi Atroz"] = {
385810,
},
["Doença e Sofrimento"] = {
385815,
},
["Explosão de Decomposição"] = {
423687,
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
["Weekly Blocker Aura [DNT]"] = {
385880,
},
["Na Moita"] = {
385882,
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
["Enjoo do Cristal"] = {
433768,
433786,
},
["[DNT] Ready2HL Arms only"] = {
385904,
},
["Seiva da Árvore"] = {
385908,
385932,
},
["Manter Tempestade de Chuva"] = {
385910,
},
["Manter Tempestade de Neve"] = {
385915,
},
["Pisada Tectônica"] = {
397219,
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
["Projectile Propulsion Pinion Windup (DNT)"] = {
385943,
},
["Spawn Chest Missile [DNT]"] = {
385944,
},
["Martelo de Pimenta"] = {
385945,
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
385980,
385986,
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
["Dispersão Violenta"] = {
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
["[DNT] Summon Bronze Crystal Chunks - 4b"] = {
386055,
},
["S.A.V.I.O.R. Sass (DNT)"] = {
386062,
},
["[DNT] Maruuk Frightful Roar AI Aura"] = {
386064,
},
["Ping de Evocações para Desaparecer"] = {
386069,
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
386103,
},
["Tomo Perdido de Tyr"] = {
386104,
},
["Mod Scale +25% [DNT]"] = {
386109,
},
["Pacto Vil"] = {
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
["Receptáculo Aberto"] = {
386193,
},
["Tiro Rápido do Rosarães"] = {
386197,
},
["Vileza e Aço"] = {
386200,
},
["Eagle Free of Primalist [DNT]"] = {
386205,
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
["It's Just A Coin, What Could it Cost? - Quest Launch [DNT]"] = {
386241,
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
["Combustão d'Alma"] = {
386265,
},
["Aparas de Peixe Salgado"] = {
386278,
},
["Ira Titânica"] = {
386272,
397870,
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
["[DNT] Releasing"] = {
386290,
},
["Bênção de Merithra"] = {
386304,
386326,
1256577,
1256579,
1256682,
1256689,
},
["Barreira Explosiva"] = {
386312,
},
["Curiosidade Felina"] = {
386318,
395172,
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
["Legado Ônix"] = {
386348,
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
386420,
},
["Algas Variadas"] = {
386421,
},
["Naco de Banha"] = {
386422,
},
["Chá Famoso de Napa"] = {
386423,
},
["Leite de Orca Pelando"] = {
386424,
},
["Anchooovas"] = {
386425,
},
["Osso de Leviatã Minúsculo"] = {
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
["Banquete da Comunidade"] = {
386441,
},
["Avanço Magmático"] = {
386443,
},
["Ballista Bolt VFX [DNT]"] = {
386450,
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
["Grande Kinook"] = {
386505,
},
["Destroy Wagon [DNT]"] = {
386512,
},
["Arcana Crítica"] = {
386513,
},
["Consumição Arcana"] = {
386515,
},
["[DNT] Interrupt Immunity"] = {
386517,
},
["[DNT] Ch 4 - Combat Phase Aura Negate"] = {
386519,
},
["[DNT] EAB Add"] = {
386524,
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
["[DNT] Frost Shield"] = {
386550,
},
["[DNT] Summon Teera Vehicle"] = {
386552,
},
["Aura de Rocha"] = {
386554,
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
["[DNT] Reaching Enflightenment"] = {
386576,
392965,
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
386605,
},
["Pacto Desesperado"] = {
386619,
},
["Pena de Cinza"] = {
386622,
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
["Cadáver Purificado"] = {
386639,
},
["Turning the Wheel - Quest Launch [DNT]"] = {
386641,
},
["Fate's Finale - Quest Launch [DNT]"] = {
386642,
},
["Banimento Maior"] = {
386651,
},
["Acordo Sombrio"] = {
386659,
},
["Fissura Irrompente"] = {
439021,
},
["Pegar Aura de Veículo"] = {
386663,
},
["Linfa dos Demônios"] = {
386664,
},
["[DNT]Centaur Spirits Fight Area Visual"] = {
386668,
},
["Surto Atmosférico"] = {
386669,
386673,
386706,
},
["Manter Polaridade"] = {
386674,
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
["Convocação Primeva"] = {
396480,
396491,
396498,
396505,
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
["Wounded Centaur [DNT]"] = {
386736,
},
["Hiperimpacto"] = {
386737,
},
["Aura da Lontrinha"] = {
386740,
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
1313391,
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
["Channel: Carry Explorers League Supplies (Crate,Barrel,Jug,Scrolls) [DNT]"] = {
386797,
},
["50% dos pontos de vida"] = {
386804,
},
["Aceleração Nitrosa Turbinada"] = {
386806,
},
["Queda Livre"] = {
386819,
424277,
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
386892,
},
["Mangangá Dorsálgido"] = {
386893,
},
["Grungo"] = {
386894,
},
["Peixe-clava"] = {
386895,
},
["Blênio Lakkamuk"] = {
386896,
},
["Desbloquear Rede Extra"] = {
386897,
},
["Net 04 Timer Aura [DNT]"] = {
386904,
},
["Sim, Chef!"] = {
386907,
386908,
},
["Chutar Pedra"] = {
386909,
},
["Totens de Torrente de Tempestade"] = {
386915,
},
["Raio Furioso"] = {
386918,
386919,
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
["Cosmetic - Holding a Tiny Stick"] = {
386987,
},
["Pressão de Vapor!"] = {
386989,
387451,
},
["Pressão da Água!"] = {
386990,
387507,
},
["Cancel Aura - upon quest abandon [DNT]"] = {
386996,
},
["Pacto da Mãe dos Diabretes"] = {
387541,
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
["Fúria dos Nokhid"] = {
387039,
389947,
},
["Tremeluzir Fervente"] = {
387044,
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
["Saco de Ventos Furiosos"] = {
387094,
387117,
},
["Liderança Encorajadora"] = {
387069,
},
["Liderança Rígida"] = {
387074,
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
430038,
437717,
437719,
437743,
455094,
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
["Feixe Pesado em Movimento"] = {
387137,
},
["Cancelar Destroços Pesados Moventes"] = {
387138,
},
["Feixe em Movimento"] = {
387139,
},
["Aço liberado"] = {
387142,
},
["Sobrecarga Totêmica"] = {
387145,
387147,
},
["Reduzir a Cinzas"] = {
387153,
446663,
},
["Fogo Demoníaco Ardente"] = {
387166,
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
["[DNT] Bone Piles Visual"] = {
387190,
},
["Entalhe do Vento"] = {
387193,
387194,
},
["Ira do Algoz"] = {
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
468661,
},
["Andar com o Boi"] = {
387219,
},
["Aceleração Bronze"] = {
387222,
},
["Fortitude Primeva"] = {
387225,
},
["Fluidez do Movimento"] = {
387230,
},
["Seta Onírica"] = {
419520,
419521,
425290,
425291,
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
["Saída Graciosa"] = {
387254,
387256,
},
["Quebrando o Gelo..."] = {
387258,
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
["Jogar Núcleo Elemental"] = {
387309,
},
["Estado de Foco"] = {
387336,
},
["Golpe Esbordoante"] = {
387341,
387344,
},
["Espeto Tectônico"] = {
387343,
},
["Turn-In Ping Summons [DNT]"] = {
387358,
},
["Carne para a Sopa"] = {
387361,
387367,
387370,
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
395057,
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
["Água Cadente"] = {
387442,
},
["[DNT] Ping Soldiers to Final Locations"] = {
387443,
},
["[DND] Balloon Control"] = {
387444,
},
["[DNT]Falling Water - Targeting"] = {
387446,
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
["Dentões Afiados"] = {
387473,
},
["Teleport to Safe Loc (DNT)"] = {
387489,
387499,
387505,
},
["Armamentos Antoranos"] = {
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
["[DNT]Summon Meat"] = {
387536,
416188,
420228,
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
388619,
},
["Esfrega"] = {
387562,
},
["Entalhador Qalashi"] = {
387572,
},
["Usar Girocóptero Goblínico"] = {
387575,
387577,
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
387612,
474085,
474152,
1216242,
},
["Bênção dos Pactos"] = {
387617,
},
["Inspirar Assombro"] = {
387631,
},
["Veredito Selado"] = {
387640,
387643,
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
["[DNT] Tuskarr Rescue Event - 004"] = {
387663,
},
["Fingir de Morto Permanente (Poça de Sangue Negro Grande, sem anim)"] = {
387665,
},
["Kitten Time Bubble [DNT]"] = {
387666,
},
["[DNT] Cancel Caravan 1"] = {
387676,
393080,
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
["[DNT] Blubberwall's Fury"] = {
387687,
},
["[DNT] Blubberwall's Charge"] = {
387688,
},
["Anotações do Estudo da Carga de Desconstrução Primeva Taca-fácil"] = {
387689,
},
["Anotações do Estudo do Deslocador Gravitacional Taca-fácil"] = {
387692,
},
["Raio Eletromagnético 2000"] = {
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
387714,
387858,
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
["Ping Duckling Summons Universal (This One Works) [DNT]"] = {
387733,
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
["Manipulação Temporal"] = {
387807,
},
["Timing Aura [DNT]"] = {
387816,
387817,
387818,
387819,
387820,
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
1234556,
1234561,
1235770,
1235771,
1236163,
1236164,
1255662,
1255663,
1258021,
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
1270331,
1270340,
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
394709,
},
["Golpes Massacrantes"] = {
388004,
393931,
},
["Cancelar Montaria Taivan"] = {
388021,
},
["Ensinamentos Ancestrais"] = {
388023,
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
["Percepção da Sentinela"] = {
388056,
393774,
},
["Vestimenta de Lazulinho"] = {
388061,
388064,
},
["Corre, Patofogo, Corre!"] = {
388062,
},
["Runa da Câmara"] = {
388063,
388065,
},
["[DNT] Hold Cauldron"] = {
388066,
},
["[DNT] Hold Meat"] = {
388071,
388073,
},
["Ring Out Bubble"] = {
388078,
388087,
388120,
},
["Jump to Platform [DNT]"] = {
388082,
},
["[DNT] Centaur Spirits RP Visual"] = {
388093,
},
["Cosmetic - Stun (no Head Swirl)"] = {
388097,
},
["Vento Destrutivo"] = {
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
["[DNT] Kid Eat SOUP"] = {
388190,
},
["Pisão Flamejade"] = {
1268808,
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
401524,
},
["Levando Machados"] = {
388217,
},
["Coalescência Calmante"] = {
388218,
388219,
},
["Aura de Rastreamento de Besouro"] = {
388221,
},
["Summon Emberthal [DNT]"] = {
388226,
388227,
403554,
407450,
},
["Energizar Vexamus"] = {
388230,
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
["Loucura do Pescador"] = {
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
["Mensagem Selada Magicamente"] = {
388270,
},
["Baluarte de Nefarian"] = {
388271,
},
["Pacotes de Batedor da Expedição Perdidos"] = {
388272,
},
["Extração: Fogo Desperto"] = {
388274,
},
["Expedições de Catalogação"] = {
388276,
},
["Explorador Intrépido"] = {
388278,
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
["Relíquias Titânicas"] = {
388303,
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
["Ajuda de Kalecgos"] = {
388320,
394760,
396403,
},
["Pináculos Fraturados"] = {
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
388394,
388554,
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
388453,
398696,
},
["Tocha Lança-chamas"] = {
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
["Proliferação Recompositora"] = {
388508,
},
["Chá de Fartura"] = {
388517,
},
["Chá da Serenidade"] = {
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
["Libertar-se (teia)"] = {
388574,
},
["Mísseis de Carne"] = {
388575,
388584,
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
["Recomposição Pacífica"] = {
388593,
},
["Amarra Gélida"] = {
388595,
388757,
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
["MINI Projection Activates (Cosmetic)"] = {
388612,
},
["Ping dos Inimigos"] = {
388613,
388614,
},
["Unujaak water bubble [DNT]"] = {
388617,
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
388646,
388647,
388692,
389582,
},
["Saco de Tesouros do Zapo Regurgitado"] = {
388639,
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
396965,
396968,
},
["Hidden Key [DNT]"] = {
388693,
388995,
388999,
},
["Estouro de Murlocs"] = {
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
["[DNT] Escape Rope"] = {
388756,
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
["Radiante"] = {
388805,
},
["Muralha Tempestuosa"] = {
388807,
388808,
},
["Graça da Garça"] = {
388811,
},
["Fortificação Rápida"] = {
388813,
},
["Cerveja Casco de Ferro"] = {
388814,
},
["Compactação Arcana"] = {
388819,
},
["Vácuo de Poder"] = {
388821,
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
["Talho Decepante"] = {
388911,
388912,
},
["Push Potion [DNT]"] = {
388915,
},
["Mortalha Congelada"] = {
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
1217872,
1217884,
1217998,
},
["Totens Roubados"] = {
388926,
},
["Salto Negativo"] = {
388928,
388936,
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
["Push Vessel [DNT]"] = {
388950,
},
["Bônus de Suprimentos I"] = {
388955,
},
["Linha de missão: Linha de Missão de Valdrakken 1"] = {
388956,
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
389015,
},
["Alia Scene (DNT)"] = {
388993,
389004,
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
["Contos do Campeão das Ilha do Dragão"] = {
389024,
},
["Dual Weapon Visual Kolgar [DNT]"] = {
389025,
},
["Tóxico"] = {
425526,
},
["Evocar Pedaços de Geodo"] = {
389042,
389043,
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
389087,
389091,
389115,
},
["Gravação de Holograma de Fogo"] = {
389073,
},
["Zumbificado"] = {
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
},
["Gravação de Holograma de Gelo"] = {
389089,
},
["Odor Insuportável"] = {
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
["Kite Fall [DNT]"] = {
389100,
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
["[DNT] End Story Ping - Scary"] = {
389137,
},
["Prisão Primevista"] = {
389142,
389156,
},
["Fishing Net In Bounds [DNT]"] = {
389141,
},
["[DNT]Accelerated Aging"] = {
389147,
389299,
389309,
},
["Butterfly Visual [DNT]"] = {
389155,
},
["Tempestade Glacial"] = {
389158,
389159,
},
["Visão Atemporal"] = {
389165,
389169,
},
["Crab Visual [DNT]"] = {
389167,
},
["Refeição Nutritiva de Almísken"] = {
389174,
},
["Eca"] = {
389177,
},
["Chamas Erráticas"] = {
389182,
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
["Dardos Reluzentes"] = {
389245,
},
["Arcane Mana [DNT]"] = {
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
["Horror Maculado pelo Caos"] = {
389310,
},
["Explosão Nula"] = {
1247419,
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
["RP Cena Conversa Derrota Lamilazúli"] = {
389365,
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
["Evasão Graciosa"] = {
389624,
389625,
389626,
},
["Sorver Regenerativo"] = {
389984,
389995,
389998,
},
["Velocidade Estanciada"] = {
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
390112,
390113,
390114,
},
["Reserva do Intelecto"] = {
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
["Criar Centelha de Engenhosidade"] = {
389432,
},
["Ice Visual [DNT]"] = {
389436,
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
},
["Dilúvio Congelado"] = {
389477,
},
["Brisa do Corredor das Planícies"] = {
390098,
390099,
390100,
},
["Certeza do Cavalgante"] = {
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
["RP Cena Teleporte de Telash Derrotada"] = {
389491,
},
["Ventania Frontal"] = {
389495,
},
["Centelha dos Primevos"] = {
390529,
390579,
},
["Disjunção Mental"] = {
389499,
},
["Broche de Lealdade da Revoada Dragônica Vermelha"] = {
389501,
},
["Mascote Bakar"] = {
396532,
396648,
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
["Broche de Lealdade da Revoada Dragônica Negra"] = {
389516,
},
["Salto Pesado"] = {
389517,
389524,
389529,
},
["Broche de Lealdade da Revoada Dragônica Azul"] = {
389521,
},
["Esmurramento Pedregoso"] = {
389526,
},
["Escamas Duradouras"] = {
389527,
389535,
396590,
},
["Estouro de Escamas"] = {
389533,
434069,
},
["Broche de Lealdade da Revoada Dragônica Verde"] = {
389536,
},
["Édito Ardente"] = {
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
390170,
390172,
390183,
390190,
396784,
},
["Édito Sapiente"] = {
390215,
390216,
390217,
390219,
396791,
},
["Édito Gélido"] = {
390242,
390243,
390244,
390246,
396816,
},
["Édito Bafejante"] = {
390247,
390248,
390249,
390251,
396818,
},
["Devoção Ardente"] = {
390340,
390341,
390342,
396822,
},
["Devoção Terrana"] = {
390345,
390346,
390347,
390348,
396824,
},
["Devoção Sapiente"] = {
390222,
390224,
390227,
390229,
396811,
},
["Devoção Gélida"] = {
390351,
390352,
390353,
396826,
},
["RTC: PAA (DNT)"] = {
389554,
},
["Devoção Bafejante"] = {
390357,
390358,
390359,
390360,
396848,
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
394747,
},
["Retorno Rápido"] = {
389577,
390239,
1271484,
},
["Punhos Ressoantes"] = {
389578,
},
["Salve a Todos"] = {
389579,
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
["A Ajuda Vem de Cima"] = {
389610,
},
["Amiguinhos"] = {
389611,
},
["Caixa-de-céu Principal"] = {
389622,
},
["Mentoria Shikaar"] = {
389628,
},
["Relaxadas"] = {
389629,
400592,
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
["Sem Amigos"] = {
389672,
},
["Garras Inexoráveis"] = {
389679,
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
["Reflexo"] = {
1270829,
},
["Correntes da Ira"] = {
389715,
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
["Kill Credit: Watcher Log Create Item Only"] = {
389738,
},
["[DNT] Flag Quest"] = {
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
["Portal para o Chefe da Câmara Lazúli 02"] = {
389770,
},
["Cosmetic Aura: Lasso [DNT]"] = {
389771,
1270783,
},
["[DNT] Dissolve"] = {
419119,
1314282,
},
["Portal para o Chefe da Câmara Lazúli 03"] = {
389773,
},
["Cosmetic Aura: Rake [DNT]"] = {
389776,
},
["Tubarão Escaldado"] = {
389780,
},
["Adorno Ilusório: Fogo"] = {
389782,
393457,
},
["[DNT] Flying Aura"] = {
389784,
},
["Portal de Atalho"] = {
389786,
},
["Evento Privado"] = {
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
390831,
},
["Cosmetic Aura: Jar [DNT]"] = {
389802,
},
["Instintos Predatórios"] = {
389808,
},
["Ejeção Piroclástica"] = {
389814,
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
1232413,
1232414,
1232415,
1232590,
1232596,
1232598,
1232645,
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
389981,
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
["[DNT] Create Thursday Item - Summon Fish - 1"] = {
389994,
},
["Fúria Temerária"] = {
389997,
},
["Motocicleta"] = {
390000,
},
["Tormento do Berserker"] = {
390123,
},
["Cetro do Espetáculo: Fogo"] = {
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
},
["Batida Vulcânica"] = {
390151,
},
["Impacto de Convergência"] = {
390153,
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
["Evocações Arcanas"] = {
390233,
},
["Cetro do Espetáculo: Gelo"] = {
390273,
391197,
},
["Vísceras Rompidas"] = {
390236,
},
["Plantar Cogumelo"] = {
390237,
},
["Inactive Vault Rune [DNT]"] = {
390238,
},
["Treinamento de Águia"] = {
390250,
},
["[DNT] Zorig goes home"] = {
390254,
},
["Trigger Explosives (DNT)"] = {
390257,
392616,
},
["Comandante dos Mortos"] = {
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
},
["Voar Alto Aprimorado"] = {
390280,
390356,
},
["Descansando com sua Águia"] = {
390281,
},
["Bubbled Duckling Weekly Blocker [DNT]"] = {
390284,
},
["Emersão da Água"] = {
390293,
441746,
},
["In Fishing Hole: Grimtusk [DNT]"] = {
390304,
},
["Schedule Mail [DNT]"] = {
390307,
},
["Gêiseres Frígidos"] = {
390323,
},
["Diálogo Introdutório do Pássaro"] = {
390325,
},
["Detonador do Manitiro"] = {
390349,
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
["Dizimação com Granizo"] = {
390422,
390424,
390425,
390432,
390433,
394466,
394468,
394469,
394471,
394472,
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
390517,
},
["Garras Glaciais"] = {
390470,
396708,
},
["Marca do Ártico"] = {
390472,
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
["[DNT] Entrance RP Convo"] = {
390510,
},
["Terra Revolta"] = {
390511,
390514,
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
391737,
},
["Pet Saver Area Trigger"] = {
390562,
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
["Chamado à Ação"] = {
390623,
},
["Doma de Lontruk"] = {
390631,
},
["Purificar Aprimorado"] = {
390632,
},
["Concede + 1 Moeda: Renome 8"] = {
390634,
},
["Chuva de Destruição"] = {
1297093,
1297102,
1297104,
1297105,
1297107,
},
["Brasathal do Arquivo Lazúli e Telash Conhece Sindragosa"] = {
390637,
},
["Facção Lazúli"] = {
390640,
},
["Punho do Monolito"] = {
390644,
396317,
},
["Concede + 1 Moeda: Renome 10"] = {
390645,
},
["Remove Pepper Override Spell [DNT]"] = {
390648,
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
["Caçada Tectônica"] = {
390680,
390681,
390801,
394430,
394431,
394434,
},
["Aprendiz Brilhante"] = {
390684,
},
["Punição Dolorosa"] = {
390686,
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
["Equilíbrio do Crepúsculo"] = {
390705,
390706,
390707,
},
["Fissura Ígnea"] = {
390715,
394832,
},
["Rede Extra - Fontes Dragônicas Rugientes"] = {
390723,
},
["Overload - Frigid (DNT)"] = {
390751,
390754,
390768,
390769,
},
["Esmagamento do Mamute"] = {
390766,
},
["Recuperação Abençoada"] = {
390767,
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
["Evocar Peixão - Urso de Gelo Primevo"] = {
390789,
},
["10.0 Unique - Azure Span - Tuskarr - Triggered - Elite - Ice Bear (PN)"] = {
390793,
},
["Cancel Aura - Blue Dragonflight over Archives Trigger Aura [DNT]"] = {
390795,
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
390841,
390843,
},
["Bastão Rúnico de Khaz'gorita"] = {
390825,
},
["Dilaceração Primeva"] = {
390834,
391734,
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
["Dance! [DNT]"] = {
390870,
390871,
390901,
},
["Garras Apodrecidas"] = {
390940,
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
},
["[DNT] Throw Net - Override Button"] = {
390882,
},
["Varreforja"] = {
390892,
},
["Bolhas de Sabão"] = {
390894,
},
["Sementes Detonantes"] = {
390912,
390915,
},
["Salva Atroz"] = {
390922,
390924,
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
391740,
},
["[DNT] Spell Active Aura - Eclipse Lake WQ 02"] = {
390935,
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
["Cataclismo Elétrico"] = {
390943,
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
["Dragonriding: Reset [DNT]"] = {
390950,
},
["Dispersão de Magma"] = {
390952,
390953,
390969,
},
["[DNT] Cancel Spells - Eclipse Lake WQ 02"] = {
390966,
},
["Frenesi Famélico"] = {
390968,
},
["Break Chains (DNT)"] = {
390973,
},
["Invocação Primeva"] = {
390986,
},
["Reticle [DNT]"] = {
390976,
},
["[DNT] Cancel Net - Eclipse Lake WQ 02"] = {
390985,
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
391020,
},
["Arcana Meio Estabilizada"] = {
391025,
},
["Orbe de Arcana"] = {
391024,
},
["Garras Primevas"] = {
391037,
393617,
},
["Atmosfera Convergente"] = {
391040,
},
["Channel: Earth Orb [DNT]"] = {
391041,
},
["Sangramento Aterrador"] = {
391045,
},
["Pistola"] = {
391046,
391819,
},
["Peixepalooza dos Morsanos Felizes"] = {
391052,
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
1288624,
},
["Cancel Axe [DNT]"] = {
391108,
},
["Duroz Axe Stalker Appearance 2 [DNT]"] = {
391111,
},
["Proteção dos Dragões Caídos"] = {
391117,
},
["[DNT] Snowball Size"] = {
391119,
},
["Sombras Perfurantes"] = {
1316791,
1316802,
1316803,
1316804,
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
391155,
395437,
},
["[DNT] Free Guard - Ping"] = {
391153,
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
395439,
},
["Bisquius Visual [DNT]"] = {
391170,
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
467066,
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
},
["Reflexos Afiados"] = {
391271,
1271964,
},
["Tempestade Gelada"] = {
391272,
391376,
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
["Espíritos Atormentados"] = {
391284,
},
["Perigo Deslizante"] = {
391287,
},
["Dor da Morte"] = {
391288,
},
["Oferenda de Merithra"] = {
391289,
},
["Dragonete Chamuscado"] = {
391292,
391533,
411734,
},
["Catarse"] = {
391297,
391314,
},
["Estilhaço Elemental"] = {
391304,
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
["Renovar Potencializado"] = {
391339,
},
["Convocar Dragonete Obsidiano"] = {
391340,
},
["Rajada Poderosa"] = {
391341,
},
["[DNT] Snowball Periodic Scale"] = {
391344,
},
["O Pedregulho"] = {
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
},
["Açoite Mental: Insanidade"] = {
391401,
},
["Kolgar Conditional Transform [DNT]"] = {
391405,
},
["Hochenblume"] = {
391406,
},
["Harmonia da Flamejade"] = {
391412,
},
["Gnoll Back Banner x3 [DNT]"] = {
391413,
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
391744,
461784,
},
["Hochenblume Levado pelo Vento"] = {
391431,
},
["Quebra-pedra"] = {
391441,
414552,
},
["Wrath of the Sea[DNT]"] = {
391573,
},
["Papoula Borbulhante"] = {
391444,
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
["Obsidian Inhale Trigger"] = {
391489,
},
["Hochenblume Decomposto"] = {
391492,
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
391548,
421440,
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
["Chá de Folha-prata com Limão"] = {
411178,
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
["Fantasia de Centauro de Baixo Orçamento"] = {
391608,
},
["Salada dos Sonhos Druídica"] = {
412533,
},
["Transports - Crew Runs On (DNT)"] = {
391623,
391691,
},
["KC: Campfire [DNT]"] = {
391630,
},
["Leite de Cabra de Venrik"] = {
412535,
},
["[DNT] Dust Kick-up Passenger"] = {
391636,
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
["Frostbite's KC: Campfire Catch Up Aura [DNT]"] = {
391644,
},
["Pimentas Recheadas com Queijo Roquefort"] = {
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
},
["Rápido no Gatilho"] = {
391651,
},
["Pórtico Antigo: Santuário Sombreado"] = {
391652,
},
["Bolo de Romã Picante"] = {
412537,
},
["Channel: Red Magic - Moving [DNT]"] = {
391654,
},
["Coleta de Tintura Dracônica"] = {
391658,
},
["Channel: Carry Bookstack [DNT]"] = {
391661,
391663,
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
["Channel: Read Dragon Book (SitChair) [DNT]"] = {
391680,
},
["Poder Obsidiano"] = {
391681,
},
["Eating Fish [DNT]"] = {
391687,
},
["Remover 1 Energia de Pórtico"] = {
391692,
},
["Bandeja de Queijos Finos Taladorianos"] = {
412534,
},
["Expelir Influxo"] = {
391694,
391699,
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
["Carapaça de Magma"] = {
391765,
},
["Erupção do Dragão"] = {
391769,
391770,
391771,
391772,
392540,
},
["Que beleza, o que vai ter hoje na mesa?"] = {
391775,
},
["Armário dos Mantos Infinitos"] = {
391777,
392003,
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
["Dragonwhelp Wear Hat: Witch [DNT]"] = {
391797,
},
["Cetro do Espetáculo: Ar"] = {
391806,
393353,
},
["Cetro do Espetáculo: Terra"] = {
391807,
393369,
},
["Cetro do Espetáculo: Ordem"] = {
391808,
393373,
},
["Adorno Ilusório: Gelo"] = {
393410,
},
["Adorno Ilusório: Ar"] = {
393415,
},
["Adorno Ilusório: Terra"] = {
393422,
},
["Adorno Ilusório: Ordem"] = {
393440,
},
["Xing-Ho, Sopro de Yu'lon"] = {
391843,
},
["Jing-Kang, Bondade de Chi-Ji"] = {
391857,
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
["Estalag-força"] = {
391899,
391905,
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
["Fist Weapon Visual - Drakonid Breaker [DNT]"] = {
391901,
},
["[DNT] Shrink"] = {
391904,
},
["Investida Gargalhante"] = {
391913,
391919,
},
["Emboscada Elemental"] = {
391914,
},
["Escudo de Fada Magicamente Mágico"] = {
391952,
},
["Velocidade de Fada Magicamente Mágica"] = {
391954,
},
["Jogar Armadilha de Água"] = {
391963,
392247,
},
["Hold Stone Figure [DNT]"] = {
391966,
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
394582,
},
["Boleadeiras Enredantes"] = {
391999,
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
["Investida de Grufo"] = {
392009,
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
},
["Clima Ígneo"] = {
392018,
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
392045,
},
["Clima Tempestuoso"] = {
392050,
},
["[Debug de Raszageth] Desenergiza Prisões Titânicas em 10%"] = {
392047,
},
["Clima Terreno"] = {
392056,
},
["Batalha do Dragão"] = {
392057,
},
["Wind - centaur flavor [DNT]"] = {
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
392100,
},
["Série de Missões: Escalada"] = {
392092,
},
["Série de Missões: Catalogação"] = {
392095,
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
392113,
},
["Wearing Hot Springs Lei [DNT]"] = {
392109,
},
["[DNT] Summon Snowman Base"] = {
392114,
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
412531,
},
["Abraço do Sonho"] = {
392124,
392146,
},
["Livro de Teleporte"] = {
392130,
392139,
},
["Wearing a Mud mask [DNT]"] = {
392134,
},
["[DNT] Achievement Credit - Air"] = {
392140,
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
1295344,
},
["Aventureiro Patinho"] = {
392158,
392246,
},
["Pedra do Poder Lazúli"] = {
392164,
392165,
},
["Rosa do Vale"] = {
392170,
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
["Talismã de Sargha"] = {
392200,
392209,
},
["Varredura do Vento"] = {
392207,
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
["Pisão Primevo"] = {
392222,
},
["[DNT] Fishing Rod Kill Credit"] = {
392231,
},
["[DNT] Carry Sack"] = {
392234,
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
},
["Caught in Water Trap [DNT]"] = {
392259,
392266,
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
["Tessitura"] = {
392282,
392291,
},
["Peixão Encontrado"] = {
392286,
},
["Relva Profusa"] = {
392301,
},
["Solo Luxuriante"] = {
392315,
},
["Water Trap Visual [DNT]"] = {
392316,
},
["Nado no Rio"] = {
392321,
392596,
},
["Atração Cataclísmica"] = {
392324,
},
["Verdejar"] = {
392325,
},
["Escornar com Chifre"] = {
392330,
392332,
},
["Water Beam [DNT]"] = {
392333,
},
["Revés Potente"] = {
392338,
392341,
},
["Soco Cataclísmico"] = {
392340,
392376,
},
["Limpando"] = {
392342,
1248676,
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
},
["[DNT] Have Book"] = {
392348,
},
["Dracthyr Wearing Sunglasses [DNT]"] = {
392350,
},
["[DNT] Paige Test appearance"] = {
392353,
},
["Kill Credit: Dragonriding [DNT]"] = {
392354,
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
["[DNT] Dracthyr Initial Login (Template Only)"] = {
392377,
},
["Mistura Mortal"] = {
392384,
},
["Bocarra de Fogo"] = {
392394,
1217817,
1217819,
},
["Mandíbula Trovejante"] = {
392395,
},
["Coleta de Tecidos das Ilhas do Dragão"] = {
392396,
},
["Cápsula de Mana Selada pelo Vento"] = {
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
["Ajuda a Haab"] = {
392422,
392429,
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
["Setting Bait Catch-Up [DNT]"] = {
392477,
392478,
392479,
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
["[DNT] Achievement Credit - Nesingwary 001"] = {
392501,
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
["Decharge Essence [DNT]"] = {
392523,
},
["Investida com Salto do Zapinho"] = {
392525,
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
410643,
1306111,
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
["Especialização de Couraria Aprendida"] = {
392654,
},
["Especialização de Mineração Aprendida"] = {
392655,
},
["Troféu de Máscara do Djaradin"] = {
392661,
},
["Chamas Purgatórias"] = {
392670,
392673,
455334,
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
["Vórtice de Gelo"] = {
392682,
},
["Kite Rope [DNT]"] = {
392683,
},
["[DNT]Breath of Life AI Aura"] = {
392689,
},
["Cracktooth's Trophies [DNT]"] = {
392691,
},
["Unique Creature Ping - 1 (DNT)"] = {
392694,
},
["Jaula de Almas Vazia"] = {
392697,
},
["[DNT] Frost Tomb Warning Aura"] = {
392705,
392723,
},
["Unique Creature Ping - 2 (DNT)"] = {
392706,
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
392755,
},
["Sopro da Tormenta"] = {
1293154,
1293155,
1293167,
},
["Salto do Carneiro"] = {
392762,
392764,
392765,
392766,
},
["Aguardando a Escama de Dragão Indócil"] = {
392770,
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
["[DNT] Create Timed Item"] = {
392814,
},
["[DNT] Destroy Timed Item"] = {
392815,
},
["Unique Creature - Aura (DNT)"] = {
392818,
},
["Puxar Arpão, Lava"] = {
392822,
},
["Release Fish [DNT]"] = {
392823,
},
["Gangue do Supercascokhan"] = {
392827,
},
["Interact  (Summon Trained Magamammoth )"] = {
392830,
392831,
392834,
},
["Banho de Lama"] = {
392833,
392836,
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
["[DNT] Block Test Phsyical/Magic - No Defense"] = {
392849,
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
["Bar Gossip Suppression [DNT]"] = {
392887,
},
["Channel: Blue Beam to Target [DNT]"] = {
392890,
},
["[DNT] Kul Tiras Tankard Cosmetic"] = {
392895,
},
["Fortalecer Montanha"] = {
392896,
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
414411,
},
["Conversation Aura: Talk Only - upper body [DNT]"] = {
392942,
396209,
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
["[DNT] Timed Aura - Check"] = {
392976,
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
["Impor as Mãos Aprimorado"] = {
393027,
},
["Arremessos Furiosos"] = {
393029,
},
["Escudo Sagrado Aprimorado"] = {
393030,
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
393204,
},
["Erupção de Lama"] = {
393143,
393149,
393207,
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
["Begin Misty Vale Stage 7AB Quests"] = {
393216,
},
["Hellish Bleat [DNT]"] = {
393219,
},
["Depositar Ovo"] = {
393220,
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
["Aprendiz Iskaarano"] = {
393254,
393255,
},
["Orientar Aprendiz"] = {
393261,
},
["Happy Hornswog [DNT]"] = {
393269,
},
["[DNT] Eclipse Lake - WQ 01 - Ping - 3"] = {
393272,
},
["[DNT] Worldstate Event periodic"] = {
393275,
},
["[DNT] Instruct Apprentice - Override Button"] = {
393281,
},
["[DNT] Eclipse Lake - WQ 01 - Accept"] = {
393284,
},
["[DNT] Eclipse Lake - WQ 01 - Abandon/Complete"] = {
393286,
},
["Sabedoria de Khadin"] = {
393294,
},
["Dominador Enregelado"] = {
393295,
},
["Castigo Flamejante"] = {
393312,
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
["Despawn Missiles (DNT)"] = {
393329,
},
["Tempestade Concentrada"] = {
393532,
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
["Sopro Rasgaterra"] = {
393367,
},
["Protocolo de Desestabilização"] = {
393368,
},
["Orientação de Cenarius"] = {
393371,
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
["Ímpeto do Vento"] = {
393412,
},
["Dança do Vento"] = {
393413,
414132,
432180,
432181,
},
["Grande Machado de Dracônio"] = {
393416,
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
["On Defiant Dragonscale [DNT]"] = {
393479,
},
["Zona de Abate"] = {
393480,
459919,
1232952,
},
["Armadilha Revertida"] = {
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
393526,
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
},
["Armadilha de Podridão"] = {
393527,
393545,
},
["Channel: Carry Bookstack Upper [DNT]"] = {
393530,
},
["Atmosfera Congelante"] = {
393531,
},
["[DNT] Scalewatch Caverns - WQ 01 - Kill Credit"] = {
393534,
},
["Arremesso de Lava"] = {
393538,
393540,
393542,
393543,
393554,
410641,
},
["10.0 Sound"] = {
393541,
},
["Revés de Ventania"] = {
393547,
},
["Sopro Elétrico Encadeado"] = {
393556,
393564,
},
["Incendiador Cinderlasca"] = {
393573,
393576,
},
["Martelo do Mestre"] = {
393853,
396958,
},
["Golpe com Chifre"] = {
393584,
},
["Desaparecer Itens de Comerciante"] = {
393591,
},
["Expulsar Energia"] = {
393599,
},
["Evocar Núcleo de Energia Fragmentado"] = {
393600,
},
["Lança da Montanha"] = {
393615,
393616,
393619,
},
["Trituração"] = {
393609,
460977,
471185,
1295398,
},
["[DNT] Scalewatch Caverns - WQ 01 - Take Key"] = {
393625,
},
["Cavaleiro da Morte, Profano, Conjunto de Classe, 4 pç"] = {
394896,
},
["Ruptura Montanhosa"] = {
393667,
393669,
393671,
393676,
393680,
393694,
},
["Fragmento Estilhaçado"] = {
1236704,
1236713,
},
["Guerreiro, Armas, Conjunto, 4 pç"] = {
393706,
},
["Fura-coração"] = {
393718,
},
["Rasante na Ventania"] = {
393772,
393773,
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
["Florescimento Lânguido"] = {
393744,
393750,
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
["Event if Expansion Live [DNT]"] = {
393770,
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
393842,
},
["Estraçalhasa Qalashi"] = {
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
393893,
393896,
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
},
["Plataforma de Salto Titânica - Fogo para a Terra"] = {
393883,
},
["Zeldis Flung [DNT]"] = {
393885,
},
["Desespero Flamante"] = {
393886,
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
["Portal para o Chefe da Câmara Lazúli 01"] = {
393902,
},
["[DNT] All Whelpling Conditional Name Override"] = {
393904,
},
["Fragmentação Titânica"] = {
393909,
393911,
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
["Comendo Banana"] = {
393938,
},
["Tece-estrelas"] = {
393940,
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
["Sem Areia"] = {
393978,
},
["[DNT]Stealth"] = {
393986,
393990,
393996,
394105,
},
["[DNT] Hold Bomb"] = {
393992,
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
["Habitante do Sonho"] = {
394065,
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
["[DNT] Flappucino Aura"] = {
394091,
},
["Aguardando o Velho Belfyr"] = {
394092,
},
["Poeira ao Vento"] = {
394093,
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
["[DNT] Gelikyr Kids Flavor Convos"] = {
394169,
},
["Vulnerabilidades de Ataque"] = {
394173,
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
["Lançamento de Sementino Propagador"] = {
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
394268,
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
["Posto Golem"] = {
394274,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 02"] = {
394279,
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
["Espeto d'Água"] = {
394288,
},
["Marcado para Mgrlrggrrer"] = {
394291,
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
["Estratagema Secreto"] = {
394320,
},
["Estratagema Maligno"] = {
394321,
},
["Brilho Tênue"] = {
394335,
},
["Espeto Salgado"] = {
394336,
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
["[DNT] Hold Watering Can"] = {
394396,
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
["Olha a Água!"] = {
394424,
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
["Barreira de Guarda-prole"] = {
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
["Life Pools Landing Timeline Scene Cancel [DNT]"] = {
394481,
},
["Review Box Used [DNT]"] = {
394484,
},
["Rajada Retumbante"] = {
454948,
},
["Não É o Barco que Você Está Procurando"] = {
394490,
394491,
},
["Pisada Eruptiva"] = {
394508,
1221383,
},
["Revolta Vulcânica"] = {
394496,
394499,
394502,
394503,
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
},
["[DNT] Sit + Eat Cooked Meat"] = {
394586,
394587,
},
["Barragem Berserk"] = {
394604,
394606,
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
["Estripamento Impiedoso"] = {
394647,
},
["Jorro Pútrido"] = {
394654,
},
["Acumulação Sísmica"] = {
394651,
},
["Doença das Vísceras Gordurosas"] = {
394658,
},
["Force: Return to Deck [DNT]"] = {
394661,
394739,
},
["Expelir Visgo"] = {
394663,
394690,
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
["Voragem dos Elementos"] = {
394677,
},
["[DNT] Inside The Tower"] = {
394678,
},
["Voragem do Caos"] = {
394679,
},
["Storm Announcement [DNT]"] = {
394695,
},
["Aliado da Luz"] = {
394714,
394715,
},
["Luz Defletora"] = {
394727,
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
["Raszageth Convo (DNT)"] = {
394740,
},
["Showdown (DNT)"] = {
394741,
},
["Messy Eating [DNT]"] = {
394744,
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
["Ritmo do Cervejeiro"] = {
394797,
},
["Rugido Aquecido"] = {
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
["Terra Instável"] = {
394847,
426920,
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
["Tempestade Instável"] = {
394866,
396821,
},
["Rasante Bronze"] = {
394861,
},
["Estabilizar Gelo"] = {
394870,
394874,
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
410351,
410353,
},
["Carga Implacável"] = {
394895,
394900,
},
["Batida Ardente"] = {
415408,
},
["Old Gods! [DNT]"] = {
394913,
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
["Luz da Criação"] = {
395998,
},
["Nêmesis dos Céus"] = {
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
["Evocar Tempestade"] = {
394936,
394937,
},
["Eye of the Storm VFX"] = {
394939,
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
["Estalactites Atordoantes"] = {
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
395080,
395082,
395084,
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
["De Guarda"] = {
395111,
},
["Mandíbula de Lava"] = {
395112,
},
["Can Have Fallingwater Blessing Outside Misty Vale [DNT]"] = {
395120,
},
["Impacto Vaporoso"] = {
395122,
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
["Poder de Ébano"] = {
411349,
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
395165,
},
["Cancel Pulling Weeds [DNT]"] = {
395170,
},
["Wearing Several Hot Springs Lei [DNT]"] = {
395171,
},
["Tenazes Ardentes"] = {
395173,
},
["Display Campaign (DNT)"] = {
395176,
},
["Renome da Expedição Escama de Dragão"] = {
395181,
},
["Desenvoltura Arrojada"] = {
395183,
396749,
},
["Estouro Tempestuoso"] = {
395203,
395204,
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
395226,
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
1288300,
},
["[DNT] Colossal Causality - Death Cosmetic"] = {
395232,
},
["[DNT] Bloodelf hurt"] = {
395233,
1257109,
},
["Seta Verdejante"] = {
395244,
},
["Check Threat List for Wranglers [DNT]"] = {
395251,
},
["Potencialização do Ar"] = {
395264,
},
["Minério Iridescente"] = {
395269,
},
["Intensidade da Tempestade"] = {
395272,
395341,
},
["Onirídea"] = {
395275,
},
["[DNT] Player Storm Buff"] = {
395280,
},
["Pelego Curioso"] = {
395282,
},
["Efeito de Portal: Valdrakken"] = {
395287,
},
["Explorers Wagon Light Load [DNT]"] = {
395294,
},
["Batida Titânica"] = {
395301,
},
["Catástrofe Lazúli"] = {
395302,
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
["[DNT] RP Bed Jump"] = {
395320,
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
395361,
},
["Ser Fragmentado"] = {
395351,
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
["Boss Emote to Wranglers [DNT]"] = {
395371,
},
["Proteção de Filinto"] = {
395373,
},
["Estouro Primevo"] = {
395378,
397086,
},
["Ruína Rodopiante"] = {
395385,
395386,
395387,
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
["[DNT] Cancel Trouble with Taivan Auras"] = {
395430,
},
["Botas de Peixe-arma"] = {
395436,
},
["Explosão das Botas de Peixe-arma"] = {
395438,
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
},
["Selagem"] = {
395479,
395484,
395494,
395500,
},
["Ventos Implacáveis"] = {
395491,
},
["Processador"] = {
395499,
},
["[DNT] Back to the Seat of the Aspects"] = {
395502,
},
["Projétil Temporal"] = {
395506,
},
["Devoradora de Tempestade"] = {
395887,
395889,
},
["Inferno Vivo"] = {
395553,
},
["[DNT] Cosmetic Spawn State"] = {
395566,
},
["[DNT] Generic - 10s Fear"] = {
395582,
},
["Renome dos Morsanos de Iskaara"] = {
395584,
},
["[DNT]Hunting Party - Zone 1 - Aura - Timer"] = {
395596,
},
["[DNT] Rocdrop Ping"] = {
395604,
},
["Guinchado de Pinocurto"] = {
395606,
},
["Tranca de Gelo"] = {
395608,
},
["Proteção das Chamas"] = {
395610,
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
395643,
395645,
},
["Soltar Bola"] = {
395657,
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
395684,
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
["Ganho de Prêmio - Brinquedo 01"] = {
395726,
},
["Teleporte: Vale Alterac"] = {
395727,
},
["Anim Replacement Set"] = {
395732,
},
["Explorer Cat Hat [DNT]"] = {
395738,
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
398099,
},
["Larapiado!"] = {
395794,
395858,
},
["Gelador"] = {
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
["Raiva Imortal"] = {
395819,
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
["[DNT] Hornswog Chorus Event Timer - Sound Only"] = {
395891,
},
["Leito Rochoso Irrompente"] = {
395896,
398067,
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
["Ar Desperto"] = {
395932,
},
["Auto-Grant Talent [DNT]"] = {
395933,
395945,
},
["Evocar Totem Necrótico"] = {
395934,
},
["Destroçada Deslizante"] = {
395942,
},
["Estouro Purulante"] = {
395947,
},
["[DNT] Tuskarr Kid Wear Sunglasses"] = {
395958,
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
["Supervisionado Corretamente"] = {
395985,
},
["James's Area Trigger Test"] = {
395986,
},
["Armamentos de Calor Pustuloso"] = {
395989,
},
["[DNT] Restricted Player Targeting"] = {
395995,
},
["Bicada Feroz"] = {
396007,
456147,
},
["Lágrimas da Dor"] = {
396009,
},
["Ataque de Raiva"] = {
396018,
},
["Espetos Derretidos"] = {
396022,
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
["Fissura Ígnea Maior"] = {
396094,
396099,
},
["Defesas Adamantinas"] = {
396041,
1227345,
1240833,
},
["Feito Irmãos de Ninhada"] = {
396043,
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
["[DNT] Abandon Quest - Cancel Conversation"] = {
396080,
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
["Update Phase Shift and Zone Auras (Demon Creator)"] = {
396110,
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
["[DNT] Cancel RTC Sound Squisher Aura"] = {
396122,
},
["Rações de Autoaquecimento"] = {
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
},
["Inspiração Artística"] = {
396140,
},
["Completando Obra-prima"] = {
396141,
},
["Sentimento de Superioridade"] = {
396154,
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
["Pólen Imbuído"] = {
396171,
},
["Enganar para ganhar"] = {
396210,
},
["Osso Saturado"] = {
396173,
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
["Pilha de Ouro Interessante"] = {
396213,
396214,
396215,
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
["Slip Away Land (DNT)"] = {
396237,
},
["Estandarte dos Exploradores"] = {
408319,
409870,
},
["Sofrimento Mortal"] = {
396266,
},
["Pancada Pétrea Letal"] = {
396267,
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
396374,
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
1216547,
1216548,
1216549,
1216550,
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
["Talho Cegante"] = {
396360,
},
["Bomba de Semente"] = {
396362,
},
["Kalecgos's Aid (DNT)"] = {
396368,
},
["Destruição Glacial"] = {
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
},
["Rustling Bush (DNT)"] = {
396397,
396433,
396636,
396655,
},
["Nevasca Frígida"] = {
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
["Dolphins [DNT]"] = {
396413,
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
["Selecionando Bebida"] = {
396482,
},
["DNT - Valdrakken Accord - Rank 06 Unlock Quest"] = {
396490,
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
["Ipko Ghost Transform [DNT]"] = {
396547,
},
["[DNT] Send Event: Play ARTC"] = {
396554,
},
["Estandarte de Guerra da Ira"] = {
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
["Sonho com Wistera"] = {
396593,
},
["Frio Adormecente"] = {
396595,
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
["Talentos de Guarnição de Desbloqueio de Conta"] = {
396612,
},
["Mordida Estilhaçante"] = {
396613,
},
["Fissura da Tempestade"] = {
396801,
},
["[DNT] Apply Override Bag of Helpful Goods"] = {
396626,
},
["Procurar Bolsa de Itens Úteis"] = {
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
["DNT - Valdrakken Accord - Rank 21 Unlock Quest"] = {
396663,
},
["DNT - Valdrakken Accord - Rank 23 Unlock Quest"] = {
396664,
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
["Voo Ambíguo"] = {
396690,
},
["DNT - Valdrakken Accord - Rank 27 Unlock Quest"] = {
396692,
},
["Fire Infusion [DNT]"] = {
396694,
},
["Golpes Racha-terra"] = {
396695,
396696,
396697,
},
["DNT - Valdrakken Accord - Rank 28 Unlock Quest"] = {
396701,
},
["DNT - Valdrakken Accord - Rank 29 Unlock Quest"] = {
396702,
},
["Oferecer Barril"] = {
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
["Limpar Rastreamento"] = {
396773,
397589,
397591,
397614,
},
["Brutalidade Terrana"] = {
396775,
},
["Kit de Remoção de Gambiarra"] = {
396777,
},
["Esfregão Vertical Quebrável (Repete-se)"] = {
396778,
},
["[DNT] Human Taking Notes"] = {
396785,
},
["Geada Lufante"] = {
396788,
396789,
396792,
396794,
},
["Holofote Arcano"] = {
396799,
},
["[DNT] Chasing the Wind Convo Started"] = {
396800,
},
["Rugido Fura-tímpano"] = {
396805,
1271755,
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
["Ofensiva Congelada"] = {
396814,
1227501,
1227503,
1227518,
},
["Muco Congelante"] = {
396823,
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
["Rasgo da Essência"] = {
396854,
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
["10.0.5 - Stormwind/Orgrimmar - A/H - Trading Post - Monthly - JZB [DND]"] = {
396864,
},
["Chá de Florervilha Cerúlea"] = {
396867,
},
["Clessington Raven Hill Force Reaction (DNT)"] = {
396875,
},
["[DNT]Water Bubble Reduction"] = {
396880,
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
["As graças de Odyn"] = {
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
396974,
},
["[DNT] In Bounds Heartbeat"] = {
396970,
396973,
},
["Refeição Compartilhada"] = {
396972,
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
["[DNT] Disable InGameNav Test"] = {
397015,
},
["White Out [DNT]"] = {
397016,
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
},
["DNT - Iskaara Tuskarr - Rank 26 Unlock Quest"] = {
397034,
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
["Gravipedração"] = {
397128,
},
["[DNT] Boulder Roll"] = {
397136,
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
["[DNT] Boulder Vehicle Aura Area Trigger (OJF)"] = {
397159,
},
["[DNT] Boulder Explosion Aura Area Trigger"] = {
397160,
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
["Flag Weekly Tracking Quest [DNT]"] = {
397184,
},
["Water 2.0 Test 000"] = {
397196,
},
["[DNT] Static Discharge"] = {
397197,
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
["O Mergulho do Andarilho"] = {
397388,
},
["[DNT] Penalty Countdown"] = {
397389,
},
["Spawn FX [DNT]"] = {
397408,
},
["Dead FX [DNT]"] = {
397409,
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
},
["[DNT] Eagle Healing Spell"] = {
397460,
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
["(DNT) - Generic - Water Walk - No Visual"] = {
397459,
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
398838,
398854,
},
["[DNT]Summon Servant"] = {
397724,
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
["Embarque"] = {
397762,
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
["Gêiser Corrompido"] = {
397791,
397792,
397800,
},
["[DNT] Tainted Waters"] = {
397794,
},
["Cancel [DNT]"] = {
397805,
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
["[DNT] Aerial Buffet"] = {
397854,
},
["[DNT] Zephyr Slam"] = {
397868,
},
["Event Start Conversation [DNT]"] = {
397873,
},
["Cascata Glacial"] = {
397893,
398216,
},
["[DNT] Storm Boss Cosmetic Channel - Pet - Earth"] = {
397879,
},
["Dilúvio Assomante"] = {
397880,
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
["Portal Reactivated convo blocker [DNT]"] = {
397915,
},
["Boss convo blocker [DNT]"] = {
397920,
},
["Tecnoleitores"] = {
414539,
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
["[DNT] Frostwolf Fight Engaged"] = {
398059,
},
["Aperfeiçoamento da Tempestade e das Chamas"] = {
398065,
},
["Aperfeiçoamento da Terra e do Gelo"] = {
398076,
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
["Trading Post Customer 4 [DNT]"] = {
398127,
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
["Grito de Angústia"] = {
398152,
398153,
},
["Forma de Pelurso Couro da Neve"] = {
398155,
398157,
398158,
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
398319,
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
["Bênção dos Couro da Neve"] = {
398293,
410507,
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
["Armar Tenda do Mercado"] = {
398327,
398328,
},
["[DNT] To Tomb of Tyr"] = {
398330,
},
["Armar Tenda da Expedição Escama de Dragão"] = {
398332,
398333,
},
["[DNT] Clessington Kill Credit"] = {
398340,
},
["Subornado!"] = {
398343,
},
["Focusing Aura [DNT]"] = {
398348,
},
["Mordida Petrificante"] = {
398373,
},
["Gigaimpacto"] = {
471619,
1218433,
},
["[DNT] Drakefire Control"] = {
398381,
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
["Ride Wind of the Isles Kill Credit Giver [DNT]"] = {
398402,
},
["Lançar Poção"] = {
398419,
},
["[DNT]Shatter Soul"] = {
398433,
398442,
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
["Departing (DNT)"] = {
398472,
},
["Carregar Lanterna"] = {
398476,
408660,
},
["Conditional Emote - Ready [DNT]"] = {
398481,
1216615,
},
["Presença Sobrepujante"] = {
398486,
398511,
398518,
},
["Agulha de Rocha"] = {
398497,
456851,
1246773,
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
411395,
},
["Aura de Esmagamento"] = {
398548,
},
["[DNT] Ping Birds G02"] = {
398549,
400547,
},
["Sent Event [DNT]"] = {
398663,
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
["Lançar Dispositivo de Destruição"] = {
398577,
},
["[DNT] Convo Increment"] = {
398574,
},
["Trigger Ambush (DNT)"] = {
398580,
},
["Portal para Floresta do Canto Cristalino"] = {
398588,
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
["Escória de Chama Sombria"] = {
398611,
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
398619,
398621,
398622,
399716,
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
1217929,
},
["[DnT] destroy amulet"] = {
398638,
},
["[DNT] Spawn Onyxia Visual"] = {
398641,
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
["[DNT] Ball Lightning"] = {
398701,
},
["[DNT] Encounter - Despawn unit if the summoner leaves combat (alive)"] = {
398702,
},
["Armas Sedentes de Batalha"] = {
398704,
},
["Arma Faminta de Batalha"] = {
398705,
},
["Dispositivo Árquico"] = {
398774,
},
["Balista Ancestral"] = {
398717,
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
["onInteract Toy 01 T2"] = {
398761,
},
["onInteract Toy 01 T3"] = {
398762,
},
["onInteract Toy 02 T1"] = {
398764,
},
["onInteract Toy 02 T2"] = {
398765,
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
["[DNT] Beast Tracks Kill Credit"] = {
398853,
},
["[DNT] Send Event <Points> On Removed"] = {
398855,
},
["Axe Acquired [DNT]"] = {
398859,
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
["[DNT] Summon Zalethgos"] = {
398867,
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
["Barrier (DNT)"] = {
398982,
},
["Initiate Spec Traits On Spec Swap [DNT]"] = {
398986,
},
["[DNT] Summon Posidriss"] = {
398992,
},
["[DNT] Summon Belastrasza"] = {
398994,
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
["Remover Aura - Aprender Receitas Especiais - Tradição da Culinária Órquica"] = {
399043,
},
["Brinquedo do Ajudante - Bola de Buscar - Tem Peixe de Borracha"] = {
399048,
},
["Brinquedo do Ajudante - Bola de Buscar - Gatilho de Mudar Ação"] = {
399049,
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
["[DNT] Catch Fish"] = {
399227,
},
["[DNT] Cosmetic Elemental Binding Water Chain Restraint - Rebel Dragonkin"] = {
399231,
},
["Place Toy 03 T2"] = {
399233,
},
["Place Toy 03 T3"] = {
399234,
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
["Scent Trail 1 area trigger"] = {
399297,
},
["[DNT] Conversation - Saurfang Message - Durak"] = {
399298,
},
["Sinal do Reparador"] = {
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
["Costelinhas de Fenoceronte no Bafo"] = {
399657,
},
["Destruindo Vínculos"] = {
399658,
},
["Consume Pollen [DNT]"] = {
399659,
},
["Bife de Talbuque Grelhado"] = {
399661,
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
["Magma Engarrafado"] = {
399687,
399688,
},
["Rastro de Visgo"] = {
399694,
},
["Lançar Comida de Peixe"] = {
399700,
},
["Tornar-se Olie"] = {
399696,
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
["Voragem Arcana"] = {
399719,
},
["Vínculo Elemental Fracassado"] = {
399720,
},
["[DNT] Summon Healing Wing"] = {
399727,
399728,
},
["Tradição do Leão"] = {
399752,
},
["Tradição de Draenor"] = {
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
["Esconderijo"] = {
399745,
453373,
461865,
466199,
},
["(DNT) Rolie Molie Olie: Override Spells"] = {
399747,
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
},
["Captured Event [DNT]"] = {
399952,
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
["Véu do Orgulho"] = {
400053,
},
["Rapidez Cósmica"] = {
400059,
},
["Coletando Cálamo"] = {
400061,
},
["Channel: Arcane to Target AoE [DNT]"] = {
400064,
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
400129,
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
400336,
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
},
["Bolsa de Temperos Faiscante"] = {
400319,
},
["Pedra Estremecedora Amplificada"] = {
400323,
},
["Caranguejo Coaxante Esquivo"] = {
400325,
},
["Marcador de Página de Cristal Brilhante"] = {
400327,
},
["Couro Imaculado Reforçado"] = {
400328,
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
},
["Chamar Canaz Fumegante"] = {
400356,
432691,
},
["Tridente Cerimonial Antigo"] = {
400357,
},
["Batida Óssea"] = {
400358,
400362,
400371,
},
["Rádio Gnômico"] = {
400359,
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
["Pipa Morqut Tradicional"] = {
400391,
},
["Baluarte de Voraxiano"] = {
400396,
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
400411,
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
["Relocação Posicional"] = {
400424,
408285,
},
["Raio do Inferno"] = {
400430,
400431,
402547,
},
["Corrida Dragoneira"] = {
400433,
},
["Wild Scavenging Aura [DNT]"] = {
400437,
},
["Incandescência Flamejante"] = {
400441,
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
},
["Evocar Durak"] = {
400469,
400470,
},
["[DNT] Out of Bounds"] = {
400471,
1279405,
1282447,
1286574,
},
["Recarregamento Tático"] = {
400472,
473522,
1301406,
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
462950,
462971,
},
["Fincar Estandartes"] = {
400489,
400491,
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
470581,
},
["[DNT] Ping Birds G03"] = {
400532,
400548,
},
["Síntese Selvagem"] = {
400533,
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
["Batedores"] = {
400562,
},
["Eon Dummy [DNT]"] = {
400564,
},
["Enraizar a Si - com atraso"] = {
400566,
410982,
},
["Event Trigger [DNT]"] = {
400570,
},
["Incense Burner Interacted [DNT]"] = {
400581,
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
["Golpe Divisório"] = {
426890,
},
["Pedra do Juramento Drenante"] = {
410245,
},
["[DNT] Get Ingredients"] = {
400648,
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
["Dragonaria"] = {
400666,
},
["Criar Espaldares"] = {
1270705,
},
["[DNT] Tied"] = {
400677,
},
["Chuva da Devastação"] = {
400685,
},
["Criar Colar"] = {
1270707,
},
["[DNT]Missing Incense Ghost Aura"] = {
400694,
},
["Baiacu Temperado"] = {
400695,
400701,
},
["Queima Sombria"] = {
400697,
400753,
407867,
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
["[DNT] Mark of Wind"] = {
400706,
},
["[DNT] Mark of Lightning"] = {
400707,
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
["[DNT] Begin Blubberwall's Charge!"] = {
400749,
400754,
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
["Bolhas Flutuantes"] = {
400898,
},
["Bolha Duradoura"] = {
400900,
447024,
},
["Fique um Pouco Mais"] = {
400903,
404338,
436178,
449068,
},
["[DNT] Whelp Race Clean Up"] = {
400904,
},
["Vou Pegar Você!"] = {
400911,
400914,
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
["Gancho Empalador"] = {
406558,
},
["[DNT] Titan Radiation"] = {
400967,
},
["Attack [DNT]"] = {
400973,
400983,
406769,
409172,
409189,
},
["Energia Sifonada"] = {
400985,
},
["Placas de Aço Infernal"] = {
411919,
411922,
},
["Evocar Projeção Elemental"] = {
400987,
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
["Recuperação Miraculosa"] = {
401043,
440674,
459151,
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
["Dissolvedor de Pedra"] = {
401094,
401196,
},
["Vórtice de Chama Sombria"] = {
401096,
},
["Sussurros Sinistros"] = {
402765,
403588,
410827,
},
["Sobrecarga de Tempestade"] = {
1249380,
},
["Impulso da Fênix"] = {
401108,
407681,
},
["[DNT] Kat Test Spell"] = {
401111,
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
},
["Feras Corrompidas"] = {
401125,
},
["Traição Selvagem"] = {
401126,
},
["Grito Desesperado"] = {
401127,
},
["Pegada Selvagem"] = {
401128,
},
["Totem de Elemental da Sombra"] = {
401129,
},
["Espírito, Água e Decomposição"] = {
401132,
404788,
404808,
404814,
409121,
},
["Transformação Selvagem"] = {
405171,
},
["Sopro Selvagem"] = {
404430,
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
402314,
426908,
},
["Resplendor Derretido"] = {
409898,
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
},
["[DNT] Whelp Daycare - Whelp Racing - Launch Boost - Black"] = {
401195,
},
["Distribuidor de Bombas de Fogo de Dragão"] = {
401201,
401208,
},
["Casco Farpado"] = {
401209,
},
["Despawn Summoned Vehicle and Cancel Auras [DNT]"] = {
401210,
},
["Reflexão de Cristal"] = {
401212,
},
["Vazio Entre as Estrelas"] = {
410667,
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
["Ira de Fyrakk"] = {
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
["Gosma Dourada"] = {
401240,
},
["Não tenho certeza"] = {
401247,
},
["Conversation: Ch05 Q02 Start [DNT]"] = {
401252,
},
["Estandarte Trovejante dos Aspectos"] = {
401262,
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
["Desmonte"] = {
401278,
413418,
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
["Quebra-combo!"] = {
401307,
},
["Contrarrestauração"] = {
401310,
401311,
},
["Chacina de Aço Infernal"] = {
401328,
401331,
401335,
},
["Sequestrar Balista"] = {
401320,
},
["Cosmético - Jorro do Peixe na Água"] = {
401323,
},
["Chocar Viborazinhas"] = {
401341,
},
["Mandíbulas Incinerantes"] = {
401348,
401522,
404846,
},
["Ballista Destroy Self [DNT]"] = {
401351,
},
["Resgate das Épocas"] = {
411821,
},
["Mochila Dragônica Experimental"] = {
401367,
},
["Juntar-se à Equipe da Escama de Dragão"] = {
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
["Portal KC Ping [DNT]"] = {
401415,
},
["Air [DNT]"] = {
401416,
401430,
401435,
401438,
},
["Pisão Arenoso"] = {
401421,
},
["Ocultar Jogador"] = {
401426,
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
["Terra Pervertida"] = {
401456,
401796,
402902,
407731,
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
401469,
},
["Ampola de Chamas"] = {
401471,
},
["Pontos de Vida do Pilar - Maior"] = {
401478,
},
["Fire Fighting Cancel [DNT]"] = {
401479,
},
["Rede Pega-caracol"] = {
401486,
},
["Isolamento"] = {
401493,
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
401527,
401531,
401598,
401603,
402165,
402171,
},
["Fissuras de Chama Sombria"] = {
408743,
409223,
},
["Orbe Cromático Cintilante"] = {
405620,
},
["Kill Credit: Primalist Portal [DNT]"] = {
401514,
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
401564,
407854,
408778,
},
["Enterrado na Neve"] = {
401540,
},
["[DNT] Abandon Quest - Let the Healing Begin"] = {
401542,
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
402618,
417544,
},
["Adejo Ascendente"] = {
401671,
},
["Braseiro da Loucura"] = {
401692,
},
["Tunô Barril"] = {
401677,
},
["Glifo da Glaive Escolhida"] = {
401756,
},
["Glifo do Armamento Elevado"] = {
401773,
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
401854,
406729,
},
["Surto Lampejante"] = {
401811,
401822,
},
["Escudo Vulcânico"] = {
401858,
401867,
402066,
},
["Rocha Estilhaçada"] = {
401873,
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
402117,
402127,
403288,
411369,
},
["Peçonhenta"] = {
1282281,
1282283,
1282287,
},
["Experimento Oleoso"] = {
402153,
},
["Torrente Obsidiana"] = {
402170,
402225,
},
["Raio de Angústia"] = {
402187,
402191,
402219,
402253,
402260,
402299,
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
},
["Visgo Irrompente"] = {
402209,
402212,
},
["Ressonância Obsidiana"] = {
402221,
},
["Urna do Conhecimento"] = {
402240,
402244,
},
["Cicatriz Derretida"] = {
402421,
407517,
},
["Fragmento de Aço Infernal"] = {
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
["Ampola de Essência de Esporos"] = {
402636,
},
["Golpes Incinerantes"] = {
402748,
},
["Retaliação Brutal"] = {
402766,
402767,
},
["Pancadas Frenéticas"] = {
402775,
402776,
},
["[DND] Increment Quests Completed Tracker"] = {
402788,
},
["Espeto Estilhaçante"] = {
402800,
402805,
402807,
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
["Perturbação Tórrida"] = {
402910,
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
["[DNT] 10.1 UG - Ch01 - D1 - Spot 1 (JSS)"] = {
402923,
},
["[DNT] 10.1 UG - Ch01 - D1 - Spot 2 (JSS)"] = {
402924,
},
["[DNT] 10.1 UG - Ch01 - D1 - Spot 3 (JSS)"] = {
402925,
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
["Pedra Pastel Obscura"] = {
402955,
405257,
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
403007,
},
["Campeão Abençoado"] = {
403010,
},
["Foco de Cristal"] = {
406518,
},
["Pesquisa Esquecida"] = {
403013,
403014,
403015,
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
409453,
},
["Package Dropped - Kill Credit"] = {
403065,
},
["Forma de Dragão de Ebyssian"] = {
403068,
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
["[DND] Summon Vehicle"] = {
403114,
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
["Evocar Argali Ancião Esquivo"] = {
403125,
},
["(DNT) Teleport to Dragon Nests"] = {
403129,
412077,
},
["[DND] Notify Player of Envoy Cooldown"] = {
403130,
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
["Transform - Invisible [DNT] TO DEPRECATE"] = {
403204,
},
["Lava Invasora"] = {
403206,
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
["Aplicando Antídoto"] = {
403254,
},
["Cristal Plano"] = {
403260,
403261,
403262,
403263,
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
["Recuperar Brasão da Chama Sombria do Aspecto"] = {
403318,
},
["Fumaça Caótica"] = {
403321,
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
["Chamado ao Sofrimento"] = {
403386,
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
["Pirate Time [DNT]"] = {
403438,
},
["[DNT]Elimination Protocol"] = {
403440,
},
["[DNT] Ping Snail"] = {
403444,
},
["[DNT] Quest Push - D1"] = {
403447,
},
["Visgo Experimental"] = {
403449,
},
["Fofoca"] = {
403451,
},
["Erupção Catastrófica"] = {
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
409403,
},
["[DNT] Snail Up"] = {
403461,
},
["[DNT] Ping Emberthal 1"] = {
403463,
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
403508,
411298,
},
["Olfato Mestre de Pelomel"] = {
403482,
403485,
},
["Formação Astral"] = {
403484,
403490,
403493,
403496,
403510,
403527,
403623,
406974,
},
["Aura: Use Grinding Wheel [DNT]"] = {
403494,
},
["Ascensão Cósmica"] = {
403505,
403766,
403769,
403800,
403807,
403822,
},
["Fervor do Zelote"] = {
403509,
403512,
},
["Eternidade Expurgante"] = {
403513,
403618,
403626,
404205,
405591,
406538,
},
["Invisibilidade da Tirolesa"] = {
403514,
},
["Abraço da Inexistência"] = {
403525,
403526,
},
["Batida Calcinante"] = {
406162,
406164,
406186,
406273,
408684,
408691,
411377,
},
["Siphon [DNT]"] = {
403544,
406458,
},
["Fúria do Dragão, o Descanso de Tarecgosa"] = {
403552,
},
["Repouso Lazúli"] = {
403553,
},
["Iniciar Ritual"] = {
405072,
405146,
405198,
405199,
406429,
408144,
408157,
408379,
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
["Muralhas de Fogo do Inferno"] = {
403571,
403574,
},
["[DNT] Return to Aberrus"] = {
403582,
},
["Spawn Tracking Test - Despawn Summons (ICR)"] = {
403590,
},
["Evocar Azshara de Corda"] = {
403615,
},
["Janela de Construção: Caldeirão de Frascos Dracônico"] = {
403616,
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
403710,
403722,
405422,
405425,
405482,
405483,
405485,
405486,
405497,
},
["A Rainha Escarlate"] = {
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
},
["Força de Wrathion"] = {
403735,
403736,
403738,
},
["Rugido Incendiante"] = {
404975,
409853,
409854,
},
["[DNT] 10.1 UG - Ch01 - C1 - C - Grand Earth Portal Destroyed"] = {
403742,
},
["KCtP: Brave 1 Saved [DNT]"] = {
403744,
},
["Meteoro Flamejante"] = {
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
["O Atemporal"] = {
403773,
},
["Emanações Ácidas"] = {
403776,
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
403964,
407936,
},
["(DNT) Play RTC"] = {
403909,
442339,
},
["[DNT] Enchanting Boss Spawn Spell"] = {
403911,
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
["Concentração Profunda"] = {
403949,
},
["[DNT] Leatherworking Boss Spawn Spell"] = {
403953,
},
["Martelo e Bigorna"] = {
403955,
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
403985,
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
["[DNT] Summon Scared Whelp"] = {
404009,
},
["(DNT) Start Conversation (Ignax)"] = {
404011,
1223257,
},
["Check Artifacts [DNT]"] = {
404013,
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
404068,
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
["Tanque Rompido"] = {
404075,
404082,
},
["[DNT] Blacksmithing Boss Spawn Spell"] = {
404077,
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
404113,
},
["Gurjão de Peixão"] = {
404114,
},
["Óleo de Fígado de Skrog"] = {
404115,
},
["Pó de Peixe \"Multiuso\" de Norukk"] = {
404116,
},
["Pasta de Cavala Fermentada"] = {
404117,
},
["Tinta de Lula das Profundezas"] = {
404118,
},
["Carne-seca de Caranguejo da Ilha"] = {
404119,
},
["Olho de Robalo"] = {
404120,
},
["Brúfalo aos Sete Temperos"] = {
404121,
},
["Argali Chama de Dragão"] = {
404122,
},
["Costela de Mamute Triplamente Torrada"] = {
404123,
},
["Pato \"Vulcão\""] = {
404124,
},
["Frutaverde"] = {
404125,
},
["Fruto do Dragão Fresco"] = {
404126,
},
["Baga Suculenta"] = {
404127,
},
["Lanceoada Calafrio Seca"] = {
404128,
},
["Batata Ohn'ahrana Deliciosa"] = {
404129,
},
["Massa Folhada"] = {
404130,
},
["Cacau em Pó Thaldrasziano Amargo"] = {
404131,
},
["Mistura de Quatro-queijos"] = {
404132,
},
["Rações: Escondidinho de Escorpídeo"] = {
404133,
},
["Rações: Ensopado de Marisco Inframina"] = {
404134,
},
["Rações: Ensopado de Cerro Oeste"] = {
404135,
},
["Rações: Chili Bafo de Dragão"] = {
404136,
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
["Desafio ao Destino"] = {
404195,
404197,
404240,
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
["[DNT] D2 - Neltharian Relic 03 Conversation"] = {
404212,
},
["Fratura do Caos"] = {
404246,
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
404294,
404305,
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
},
["[DNT] Cooking Boss Spawn Spell"] = {
404309,
},
["Remoção da Carne"] = {
404314,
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
404405,
404417,
},
["(DNT) Cancel Aura - B-b-bombs! In My Backpack?!"] = {
404386,
},
["Costumer"] = {
404387,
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
404474,
},
["Shrink into Vial [DNT]"] = {
404457,
404484,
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
404649,
},
["Estilo de Voo: Estável"] = {
404468,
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
404689,
},
["Vislumbre da Anulação"] = {
404691,
},
["Removendo Imagem"] = {
404510,
411047,
},
["Ira do Grão-lorde"] = {
404512,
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
["[DNT] Carry basket"] = {
404531,
},
["[DNT] Tyr Silver Hand"] = {
404532,
},
["Armadilha Eruptiva"] = {
404537,
404765,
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
408385,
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
["Create Jerky [DNT]"] = {
404580,
},
["Contraexplosão"] = {
404585,
},
["[DNT] Snowball Animation Controller Aura"] = {
404590,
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
["Spawn Guard [DNT]"] = {
404623,
},
["Ciclone Fatiante"] = {
404626,
404630,
},
["Elemental do Vento"] = {
404628,
},
["Energização de Chama Sombria"] = {
404632,
406719,
},
["[DNT] Wrathion Jump"] = {
404635,
},
["Sifonar Poder Elemental"] = {
404642,
},
["Soco de Máquina"] = {
404648,
404659,
404665,
404678,
},
["Todo o Leme a Bombordo"] = {
404654,
404675,
},
["[DNT] Cancel Pull Aura"] = {
404656,
},
["[DNT] Sabellian Jump"] = {
404668,
},
["Bomba de Fumaça de Effervesta"] = {
404671,
},
["Pegar Andorinha"] = {
404674,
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
["[DNT] Kid hold sled"] = {
404693,
},
["(DNT) Start Conversation (To Dragon Nests)"] = {
404701,
},
["[DNT] Void Cosmetics"] = {
404714,
},
["Ebyssian Cleanup - Wrathion [DNT]"] = {
404716,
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
["Corrente Súbita"] = {
404737,
405215,
406025,
407255,
407256,
},
["Esmagamento do Cataclismo"] = {
404740,
},
["AI!"] = {
404742,
},
["Instrumento Retaliatório"] = {
404752,
},
["Shimmermaw Trigger [DNT]"] = {
404761,
},
["Destroy [DNT]"] = {
404763,
413132,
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
["Esmagar Terra"] = {
404780,
404938,
},
["Aproximação de Fyrakk"] = {
404790,
},
["[DNT] Cancel Release Snakes Button Aura"] = {
404791,
},
["[DNT] Invis Tyr"] = {
404810,
},
["Cantiga do Terror"] = {
404815,
},
["[DNT]Grant Effervesta Found Kill Credit"] = {
404816,
},
["Fluxo da Água"] = {
404915,
},
["[DNT]Trigger Queen to Walk"] = {
404823,
},
["[DNT] Root Self Cancel (Sabellian)"] = {
404832,
},
["Gather Evidence [DNT]"] = {
404842,
},
["Resistência ao Vento"] = {
404853,
},
["Dano Aumenta Aura da Velocidade"] = {
404856,
},
["Conservação de Esporos"] = {
405727,
405728,
405729,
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
["[DNT] Paint Pool"] = {
404918,
},
["Saraivada de Gêiseres"] = {
404919,
404924,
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
["[DNT] Root Self Cancel (Wrathion)"] = {
404956,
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
["[DNT] Pull Kite Beam"] = {
405017,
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
407452,
408559,
412045,
413550,
1232578,
1292506,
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
["Area Trigger: Player Placement [DNT]"] = {
405071,
},
["Entrelace de Chama Sombria"] = {
405764,
405765,
405766,
},
["Chapéu Podre"] = {
405081,
},
["Raiva Fumegante"] = {
406144,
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
["Bagata Crustácea"] = {
406675,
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
["[DNT] Summon Chilled Squirrel"] = {
405145,
},
["Test Spell 1 [DNT]"] = {
405162,
415420,
1223653,
1231365,
},
["Fixação Fatal"] = {
405166,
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
405204,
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
["Corta, Corta!"] = {
405288,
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
["Rugido Estremecedor"] = {
405332,
405336,
405349,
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
["Infusão Esmeralda"] = {
405352,
},
["Drop Shield [DNT]"] = {
405354,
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
405421,
},
["Chapter Skip Prompt (DNT)"] = {
405429,
405585,
},
["Conflagração Soturna"] = {
407293,
},
["Destruição Tática"] = {
405438,
406202,
406205,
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
405446,
},
["Infusão Prismática"] = {
405451,
},
["Infusão Primordial"] = {
405453,
},
["Infusão Pétrea"] = {
405455,
},
["Armadilhas de Fogo de Dragão"] = {
405459,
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
405600,
410019,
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
["Escolhendo Rosinha"] = {
405506,
},
["Escolhendo Visgos"] = {
405523,
},
["Escolhendo Gregg"] = {
405529,
},
["Monk Windwalker 10.1 Class Set 4pc"] = {
405544,
},
["Guerreiro (Armas) 10.1, Conjunto de Classe, 4 pç"] = {
410191,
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
405676,
405678,
405679,
405689,
405690,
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
["Loop de Feedback"] = {
405633,
1270061,
1270062,
1270064,
},
["Adorno Ilusório: Esporos"] = {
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
["Oferecer Joias Hakkari Roxas"] = {
405738,
},
["Oferecer Joias Hakkari Laranja"] = {
405739,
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
["Carrying Body [DNT]"] = {
405782,
},
["Jogar Fora!"] = {
405784,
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
["Green Dragonflight Cover [DNT]"] = {
405796,
},
["Summon Boarders [DNT]"] = {
405797,
},
["Chest Cover [DNT]"] = {
405800,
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
["[DNT] Whelp Daycare - Whelp Racing - Red - Launch (OJF)"] = {
405848,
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
405891,
405912,
406130,
411125,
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
["Sombras em Colapso"] = {
405939,
},
["Mergulho Fervente"] = {
405961,
406059,
},
["Talho Temporal"] = {
405944,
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
["Agrul Move-se para Ping de Localização"] = {
406103,
},
["Cavar Aqui!"] = {
406104,
},
["Drogbar Prestativo"] = {
406105,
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
["Saque Roubado!"] = {
406142,
473536,
},
["Inspecionando Saque"] = {
406143,
473535,
},
["Rajada de Lava Sombria"] = {
406332,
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
},
["Vórtice de Lava"] = {
406160,
},
["Câmera de Catalogação da Escama de Dragão"] = {
406174,
406175,
406176,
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
["[DNT] Talking Head Conversation Step 20"] = {
406211,
},
["Explosão Curativa"] = {
406217,
},
["Scene Over [DNT]"] = {
406223,
406239,
406245,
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
["S1 - Battle RP Starts, Boss Conversation"] = {
406249,
},
["Evidence Marker [DNT]"] = {
406256,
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
418095,
418113,
418114,
433832,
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
["[DNT] DEBUG - Break Chain"] = {
406353,
},
["Totem Missiles [DNT]"] = {
406355,
406379,
},
["[DNT] DEBUG - Ignara Flight Paths"] = {
406371,
},
["Maestria: Andarilho do Tempo"] = {
406380,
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
["Grânulos do Oblívio"] = {
406416,
},
["Remove Fruit Aura [DNT]"] = {
406417,
},
["[DNT] Balloon Ride End"] = {
406437,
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
},
["Remove Feast Aura [DNT]"] = {
406456,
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
["Timeline Scene [DNT]"] = {
406563,
419135,
},
["Dragon Breath [DNT]"] = {
406574,
406575,
},
["Miasma Ardente"] = {
406587,
},
["Chamar Ignara (Norte)"] = {
406590,
},
["Chamar Ignara"] = {
406591,
},
["Fusão Ruinosa"] = {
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
["[DNT] Have Disguise"] = {
406638,
},
["Poço de Sofrimento"] = {
406640,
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
["10.1 - Professions - Blacksmithing - Legendary - Unlearn Crafter Legendary Recipe"] = {
406684,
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
["Evocar Aventureiro"] = {
406733,
},
["Espaço Afora"] = {
406734,
407521,
411215,
1234552,
1234553,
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
["[DNT] Despawn Djaradin Elder World Bosses"] = {
406751,
},
["Bola de Magma"] = {
406757,
408517,
412161,
},
["[DNT] Arcane Barrier"] = {
406763,
408695,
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
["Enviar Ping a Passageiro 4"] = {
406867,
},
["Resposta emergencial"] = {
406869,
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
["Quitina Regenerativa"] = {
406907,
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
413642,
414383,
415787,
415804,
415806,
415808,
417407,
417470,
417471,
417483,
417502,
417865,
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
["10.1 - Professions - Jewelcrafting - Legendary - Unlearn Crafter Legendary Recipe"] = {
406996,
},
["Evocar Orbe de Defesa Automatizada"] = {
407004,
},
["Bomba de Polaridade Taca-fácil"] = {
407006,
},
["Ventania Cruel"] = {
407009,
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
407219,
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
407041,
},
["Tiro Fedorento"] = {
407045,
},
["Evocar Bolsa Malcheirosa"] = {
407052,
},
["Despawn All Clones, Cancel Aura, Cancel Conversation [DNT]"] = {
407059,
},
["Chamas Reverentes"] = {
407060,
407061,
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
407515,
},
["Início da Emboscada 001"] = {
407091,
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
["Armadura da Forja Dracônica"] = {
407127,
},
["Drop Sword [DNT]"] = {
407128,
},
["Drop Helmet [DNT]"] = {
407133,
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
410984,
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
["Kill Credit: Wave Start [DNT]"] = {
407188,
},
["Memórias Antigas de Joalheria"] = {
407194,
},
["Memórias Antigas de Engenharia"] = {
407195,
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
["Ira dos Anciãos"] = {
407245,
407258,
},
["Redemoinho de Bananas"] = {
407250,
1240350,
},
["Kill Credit: Wave Complete [DNT]"] = {
407252,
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
["Leave Vehicle Ping Summons [DNT]"] = {
407301,
},
["Cosmetic - Void Elemental Spawn [DNT]"] = {
407305,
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
["[DNT] Slow 60%"] = {
407403,
},
["[DNT] 3 Current Bounces"] = {
407427,
},
["[DNT] 4 Current Bounces"] = {
407439,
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
["Titan Vault Personal Phase 2"] = {
407473,
},
["Despawn Personal Phase 2"] = {
407474,
},
["Golpe Templário"] = {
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
},
["Lava Espumante"] = {
407606,
407607,
407622,
407629,
411825,
},
["Transferência Maligna"] = {
413454,
413468,
415108,
415121,
415139,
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
428473,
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
407842,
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
411843,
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
["Planejamento do Futuro"] = {
407866,
420358,
},
["Anacronismo"] = {
407869,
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
407887,
},
["Rochas Drogbares"] = {
407896,
},
["[DNT]Effie Clues Kill Credit"] = {
407898,
},
["Pedras Drogbares"] = {
407904,
407907,
},
["[DEP]"] = {
407905,
},
["Entrega!"] = {
407908,
407910,
},
["[DNT]Cancel Aurantia Guardian"] = {
407909,
},
["Poder dos Drogbares"] = {
407913,
407914,
},
["Caos dos Kobolds"] = {
407916,
},
["Destruição de Ébano"] = {
408270,
408420,
},
["Whelpling Shadowflame Crest Fragment Acquisition Kill Credit [DNT]"] = {
407922,
},
["[DNT] Kiln Tempering"] = {
407928,
},
["Annuna"] = {
414181,
},
["(DNT) Kill Credit - Dragon Nests Cage Opened"] = {
407941,
},
["Foguetes de Chama Sombria"] = {
408011,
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
["Terra Fendida"] = {
407979,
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
},
["Burning Eyes [DNT]"] = {
408012,
},
["Burning Breath [DNT]"] = {
408016,
},
["[DNT]Final Aurantia Move Spell"] = {
408033,
},
["[DNT] Talking Head Conversation Step 2b"] = {
408037,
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
458742,
1320809,
},
["[DNT] Complete Treasure Mouse 2"] = {
408065,
},
["[DNT] Complete Treasure Mouse 3"] = {
408068,
},
["[DNT] Complete Treasure Mouse 4"] = {
408069,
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
["Burner Interact Blocked [DNT]"] = {
408082,
},
["Pegar Chave do Baú"] = {
408086,
},
["Palavras Debilitantes"] = {
408087,
},
["Doença Debilitante"] = {
408089,
},
["Enxame Debilitante"] = {
408090,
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
["Aura de Rolamento"] = {
408101,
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
["Véu Rompido"] = {
410822,
},
["[DNT]Aura for POI Blob Condition A Bitter Pill to Swallow"] = {
408137,
},
["[DNT]Cancel Dead Swallow Aura"] = {
408138,
},
["Mostrar Ganhos"] = {
408143,
},
["[DNT] Crystal Visual"] = {
408145,
466156,
},
["[DNT] Revert Tutorial status"] = {
408148,
},
["Cena da Conversa de RP da Entrada de Aberrus 11"] = {
408152,
},
["Cena da Conversa de RP da Entrada de Aberrus 13"] = {
408154,
},
["07b - final credit"] = {
408155,
408156,
},
["Cena da Conversa de RP da Entrada de Aberrus 14"] = {
408162,
},
["Cena da Conversa de RP da Entrada de Aberrus 15"] = {
408164,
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
["Remover DpTs"] = {
408217,
416134,
416136,
416675,
416706,
},
["[DNT] Test Sound Infinite Dragon Channel Beam"] = {
408235,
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
["Demônios Dominantes"] = {
408256,
},
["Salvera"] = {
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
["Destruição de Essência"] = {
408268,
},
["[DNT] Blue Crystal Visual"] = {
408274,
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
["[DNT] Water Bubble Channel Omni"] = {
408287,
},
["Fecho de Cinto Sombrio"] = {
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
["Estrela Colidente"] = {
468978,
},
["Burning Ice Water Visual"] = {
408315,
},
["Bandagem de Combate Imbuída em Esporos"] = {
408316,
},
["Manto de Esporos Ondulante"] = {
410233,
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
["Broquel de Impacto Sombrio"] = {
410227,
},
["Recuo da Hora de Ninar"] = {
408327,
},
["Ping Passenger 2 [DNT]"] = {
408331,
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
408372,
408373,
},
["Ira da Serpe Gélida"] = {
408368,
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
["Predador Revelado"] = {
408468,
411344,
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
413395,
},
["Pontos de Desafio"] = {
408590,
},
["Step 4 Combat Critical  (DNT)"] = {
408594,
},
["Time of Day (DNT)"] = {
408597,
},
["10.1 Underground - Campaign - Ch 6 - Wrathion Seated COSMETIC (SMART)"] = {
408606,
},
["Globo Telúmino"] = {
408984,
},
["Estilhaço de Cristal Volátil"] = {
409002,
409003,
},
["[DNT] Spawn Booterang"] = {
408610,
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
},
["Cálamo de Cristalospinha Fraturado"] = {
408903,
},
["Ventos da Vida"] = {
408626,
},
["Water Nova [DNT]"] = {
408628,
},
["[DNT] Whelp Dash"] = {
408629,
408759,
},
["Patuá de Magma da Forja Dracônica"] = {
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
["Brasas Carbonizantes"] = {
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
["Guarda de Ferro"] = {
408676,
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
["[DNT] Test Sound Shadowflame Channel Beam"] = {
408726,
},
["[DNT] Test Sound Shadowlava Channel Beam"] = {
408727,
},
["[DNT] Test Sound Shadowlava Channel Omni"] = {
408729,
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
["Armada Carmesim"] = {
408760,
},
["Exaustão Rubi"] = {
408761,
},
["Totem Vulcânico"] = {
1228141,
1228162,
1230340,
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
["Aflição"] = {
409406,
410498,
},
["[DNT] Channel to Totem"] = {
408812,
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
["Isca de Serpente de Magma Anciã"] = {
408912,
},
["[DNT] Spore Loc Found"] = {
408914,
},
["Tocar Tambores de Pelego Feral"] = {
408918,
},
["[DNT] Power Stack Test + Credit Tracker"] = {
408922,
},
["[DNT] Reverse Cast Ride Seat 1 - Wrathion"] = {
408925,
},
["[DNT] Random Event Cooldown"] = {
408935,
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
["Q09 - Market Event"] = {
408974,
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
["Q09 - Boxers - Fight Offer Ping"] = {
409008,
},
["[DNT] Holding Shovel"] = {
409015,
},
["Escavado pelo Terremoto"] = {
409019,
},
["Rambling with Rupert - WQ [DNT]"] = {
409020,
409021,
},
["Emergência Farim"] = {
409029,
},
["Farim Submergindo"] = {
409031,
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
},
["Massa Condensada"] = {
1285807,
},
["Threat Ping [DNT]"] = {
409043,
1283315,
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
["Poção da Cura"] = {
409065,
},
["[DNT] Invisibility Channel"] = {
409072,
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
["[DNT] Summon Muster"] = {
409122,
},
["[DNT] Cast Summon Muster"] = {
409124,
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
},
["[DNT] Cancel Stun"] = {
409141,
},
["Play RTC: 10.1 - Campaign - C2 - RTC A (YGR) [DNT] - PH"] = {
409146,
},
["Play RTC: 10.1 - Campaign - C2 - RTC B (YGR) [DNT] - PH"] = {
409148,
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
451409,
451411,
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
["Entregar Memórias Antigas"] = {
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
409296,
},
["Personal Detection Area Trigger [DNT]"] = {
409262,
},
["Obter Esfera"] = {
409264,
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
["Recarregar Ânimo"] = {
409295,
409302,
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
["Q09 - Start Drogboxer Sparring"] = {
409310,
},
["Start Excavation Ping (DNT)"] = {
409312,
435221,
435226,
},
["[DNT] Channel to Major Find"] = {
409314,
},
["Stop Excavation Ping (DNT)"] = {
409316,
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
["Águas do Esto"] = {
462424,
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
409415,
},
["Sombra e Chama"] = {
409385,
1221695,
1221698,
1222390,
},
["Puxando Ferro"] = {
409389,
431718,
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
409600,
410762,
},
["Chamado da Voz"] = {
409442,
},
["Voz da Estrela Silenciosa"] = {
409443,
411780,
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
["DNT - Loamm Niffen - Rank 19 Unlock Quest"] = {
409466,
},
["Elmos de Draco"] = {
409471,
},
["Alma Aflita"] = {
409489,
},
["Fúria de Fyrakk"] = {
409486,
409498,
410090,
410091,
410092,
},
["Palavra Inspirada"] = {
409479,
},
["Fios Envenenados"] = {
409587,
},
["Convo [DNT]"] = {
447147,
447163,
},
["Cosmetic - Sleep Zzz - Very Small Zs - Snail"] = {
409491,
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
["Compensação da Expedição"] = {
409646,
},
["Preparando..."] = {
409650,
438979,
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
},
["Encantar Fogo"] = {
409683,
},
["Congelamento Sombrio"] = {
409685,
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
["Ataque Estilhaçante"] = {
409757,
},
["Andando no Cóptero Teleguiado"] = {
409764,
409770,
},
["Enfermidade"] = {
458036,
},
["[DNT] Agrul Dig"] = {
409767,
},
["[DNT] Wearing Glasses"] = {
409771,
},
["Resguardo Glacial"] = {
409772,
},
["[DNT] Throw Seeds"] = {
409773,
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
472333,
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
["Energia da Chama Sombria"] = {
410073,
},
["Vitalidade de Presalma"] = {
410082,
},
["Dissonância do Vácuo"] = {
410088,
},
["Drog Bar"] = {
410128,
},
["Tom"] = {
410130,
},
["Ensopado Quente de Fiário"] = {
410135,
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
411205,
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
["Barreira Radiante"] = {
410249,
},
["Destino Periculoso"] = {
410253,
},
["Lorde Supremo"] = {
410260,
1281364,
1281365,
},
["Acepipe Agonizante"] = {
468484,
},
["[DNT] Spellvis for Spectral State"] = {
410268,
},
["Caos Aglutinante"] = {
410270,
1257597,
1257599,
1257602,
1257604,
},
["Evocar Ajudante Drogbar"] = {
410273,
410274,
410282,
410283,
},
["Caroço Carnoso"] = {
410279,
410286,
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
["Tempo Distendido"] = {
413924,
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
["Scale Block Self Ping [DNT]"] = {
410419,
},
["Remove 1 Stack: Progress + Reaction (Ping Clones+Summon) [DNT]"] = {
410420,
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
["In Personal Phase (Waiting for Clean Up) [DNT]"] = {
410512,
},
["[DNT] Time Traps Stalker - Manage Despawn Aura"] = {
410514,
},
["Varinha de Fogo"] = {
410519,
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
},
["Prolongamento da Vida"] = {
410687,
},
["Conduíte Estilhaçado"] = {
410889,
},
["Antecipação Ardente"] = {
410692,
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
["Powered [DNT]"] = {
410778,
410779,
},
["[DNT] Wagon Area Trigger"] = {
410780,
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
411152,
},
["Marcador de Alvo de Murloc"] = {
410795,
},
["Fedor Caótico"] = {
410800,
411062,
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
1216458,
},
["Guardian Protection [DNT]"] = {
410851,
},
["Movimento do Ovo"] = {
410852,
},
["Cosmetic - Sleep Zzz - Canceled Upon Combat [DNT]"] = {
410874,
420385,
},
["Golpe de Deslocamento"] = {
410875,
},
["Ebyssian Transform: Dragon -> Visage - NO ROAR VERSION [DNT]"] = {
410877,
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
417403,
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
},
["Eca, Que Inhaca"] = {
410930,
410932,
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
413964,
413965,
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
410968,
413294,
},
["[DNT] Dirt Mound"] = {
410954,
},
["Newsy Balloon [DNT]"] = {
410956,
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
["Guarda da Nuvem"] = {
411000,
},
["Deslocamento no Tempo"] = {
416205,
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
1259912,
1264103,
},
["Verificar Solução"] = {
411031,
},
["Verificar GUIDS"] = {
411035,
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
1235099,
1240478,
1243001,
},
["Teleporte: Azelamento"] = {
411080,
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
["Bomba Olorosa"] = {
411112,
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
["Evocar Bolsa de Lembrancinhas"] = {
411142,
},
["Erupção Dourada"] = {
411161,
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
["Cancel Viz Aura [DNT]"] = {
411197,
411207,
411209,
},
["Fazendo Carinho em Raidon"] = {
411198,
},
["Chamas de Ignara"] = {
411230,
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
["Morcego Estridente e Zangado"] = {
411304,
},
["Expelimento Lítico"] = {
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
["Alimentar Magmorax"] = {
411368,
},
["Evocar Dupla de Espíritos Djaradins - A"] = {
411373,
},
["Imagem de Neltharion"] = {
411388,
411389,
},
["Alga Enredante"] = {
411394,
},
["Cristal Vil Potencializado"] = {
411398,
411456,
},
["Pancada Espectral"] = {
411404,
},
["Barragem Borbulhante"] = {
411596,
411597,
411604,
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
["Ofensivas de Fyrakk: Pré-carregamento de Fumaça"] = {
411463,
},
["Enjoo Lesmento"] = {
411466,
},
["[DNT] Peeved Reboot Heal"] = {
411468,
},
["Cancelar Varredura de Alvo"] = {
411475,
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
["Expedição Bem-Sucedida"] = {
411552,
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
["Escaneando"] = {
411566,
},
["Arremesso de Cristal Vil"] = {
411570,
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
["Visuais de Kagni"] = {
411599,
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
["Enviar Ping a Evocações"] = {
411636,
},
["Orbe Gélido"] = {
411645,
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
["Conversa > Conversa - Sentada (Chão)"] = {
411654,
},
["Aura de Conversa: Conversa Sentada - Farim"] = {
411655,
},
["Argumentos de Peso"] = {
411658,
411667,
},
["Baa'lial"] = {
411660,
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
["Combinar Fragmentos"] = {
411838,
},
["Visão Real"] = {
411745,
421141,
},
["Specimen Vial Stalker RP Transform [DNT]"] = {
411746,
},
["Estilhaços de Elemêntio"] = {
411748,
411749,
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
["Visual: Leitura de Wrathion"] = {
411766,
},
["Tomo de Wrathion - Dá ao Jogador"] = {
411771,
},
["Deixar Lavabol"] = {
411776,
},
["Q02 - Remover Clone"] = {
411779,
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
["Anel da Ostentação Flamejante"] = {
411826,
},
["[DNT] Pylon Knockback"] = {
411796,
},
["Pelomel Joga Isca"] = {
411797,
},
["Partícula de Nasz'uro"] = {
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
411839,
},
["[DNT] Swimming in Lava"] = {
411857,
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
["Recipiente de Sombras"] = {
411902,
411903,
},
["Recipiente de Chamas"] = {
411906,
411909,
},
["Grand Vizier Ertan VFX"] = {
411915,
},
["Emissão de Fogo Mórbido"] = {
411918,
},
["Aço Infernal Despedaçado"] = {
411921,
},
["Boca de Broca"] = {
411923,
411924,
},
["Elevação Cósmica"] = {
411927,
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
},
["[DNT]Shadowflame Aura Visual"] = {
411962,
},
["[DNT]Stun Self 5s"] = {
411967,
},
["Escamas Coletadas"] = {
411984,
},
["[DNT] Field Despair Bot Knockback"] = {
411986,
},
["Cosmetic Visual [DNT]"] = {
421433,
},
["Corpo a Corpo Cronorreforçado"] = {
412011,
412017,
},
["[DNT] Mass Disintegration"] = {
412014,
412069,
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
412065,
},
["[DNT]Deactivate Dragonfire Traps Aura"] = {
412070,
},
["Contaminação"] = {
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
["Esfera de Purificação"] = {
412089,
},
["Pisotear Criatura"] = {
412094,
},
["[DNT] Player Cast Robot Magnet Aura - Enter"] = {
412102,
},
["Pesquisa Sísmica"] = {
412105,
412119,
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
464749,
1240080,
1259073,
1260502,
1302132,
},
["Orbe da Contemplação"] = {
418418,
418435,
},
["Defensiva"] = {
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
412186,
412187,
412213,
},
["Gigaexplosão Eletrobombada"] = {
412200,
},
["Tempestade de Areia Envolvente"] = {
412212,
412215,
412238,
412242,
412244,
412708,
412709,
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
["Cura de Vigia Ferido"] = {
412229,
},
["Corrida do Caixote"] = {
412241,
},
["Deslocamento Arcano"] = {
412252,
412275,
412276,
},
["[DNT] No Laughing Matter Guardian - Thomas"] = {
412266,
412267,
},
["Tempestade Chamanegra"] = {
412288,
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
["Cálamos Chamanegra"] = {
412313,
412332,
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
["Acender Item Pessoal (5 Cargas)"] = {
412347,
},
["Teia Diáfana Temporal Potencializada"] = {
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
412361,
},
["Luz de Ático"] = {
412363,
426361,
},
["Terra Rompedora"] = {
412366,
412372,
412394,
420476,
420477,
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
["[DNT] Molten Vortex"] = {
412407,
},
["Hora da Pancada"] = {
412408,
},
["Alquimia Gastronômica"] = {
412414,
},
["Rádula Cristalina"] = {
412420,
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
["Chapéu de Criomante"] = {
412484,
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
412628,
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
431260,
431261,
431262,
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
["Mostre Sua Força"] = {
412716,
},
["[DND] Quest Credit Check"] = {
412717,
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
["Decomposição Anacrônica"] = {
412768,
},
["[DNT] Cancel Bear Cub Aura"] = {
412771,
},
["Domínio Corrompido"] = {
412772,
412794,
},
["Solo de Tambor"] = {
412775,
412778,
412781,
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
["[DNT]Unstable Embers"] = {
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
1239887,
},
["Analisando Cálice"] = {
412910,
},
["Light Charging Missile (Visual) Pt1.  (MDE)"] = {
412911,
},
["[DNT] Q01 - Relic Visual"] = {
412913,
},
["[DNT] Evil Chromie - Track Player Clones Spawned"] = {
412915,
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
["Amuleto de Manequim"] = {
413036,
413038,
},
["Combinar Chamas"] = {
413037,
413040,
},
["[DNT] Ghoul Random Leap"] = {
413035,
},
["[DNT] Ghoul Leap"] = {
413039,
},
["[DNT] Ghoul Kill and Eat"] = {
413042,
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
413112,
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
413130,
413137,
413138,
},
["Rugido Virulento"] = {
467176,
},
["Meneio da Lava Sombria"] = {
413135,
},
["Fragmento de Escudo de Ciclone"] = {
413157,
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
},
["[DNT] Summon Aggro Helper"] = {
413173,
472749,
1213722,
},
["Salva Temporal"] = {
413177,
413193,
413195,
413196,
413202,
413220,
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
["[DNT]Neldris Vat Break Periodic"] = {
413206,
},
["Evocar: Aranita Cega pelas Sombras"] = {
413207,
413216,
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
["Tempestade Cadente"] = {
413262,
},
["Nova Cadente"] = {
413263,
},
["Eletricidade"] = {
413270,
413327,
},
["Golpe Voltaico"] = {
413281,
413282,
413283,
413284,
413288,
413300,
},
["Pedras do Flagelo"] = {
413285,
},
["Rajada Descendente"] = {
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
["[DNT] Stun Aura"] = {
413333,
},
["Chama Ata-feridas"] = {
413334,
},
["Meteoro de Chama Sombria"] = {
413340,
413341,
413345,
413346,
},
["[DNT] Land In Rift"] = {
413344,
},
["Ping de Cura"] = {
413347,
},
["Ejeção de Lava"] = {
413351,
413360,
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
["Glifo do Shath'Yar"] = {
413413,
},
["[DNT] Conversation: Q02 Pre-Quest"] = {
413414,
},
["Potencializar Ordem"] = {
413424,
},
["Hino Ondulante"] = {
413426,
},
["Argola Infinita"] = {
413436,
},
["Iniciar 3ª Especialização do Conjurante"] = {
413441,
413484,
},
["Expulsão Sonolenta"] = {
426851,
},
["Proteção Vital"] = {
413443,
423459,
425794,
428983,
428984,
},
["Detecção de Presa do Dragão"] = {
413452,
},
["Intervalo do Gume da Tempestade"] = {
413455,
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
420898,
420915,
420920,
423360,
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
413572,
422076,
422143,
422147,
422167,
423854,
},
["[DNT] Hot Potato Vehicle Aura"] = {
413526,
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
413767,
413768,
413776,
},
["Matriz Verdejante"] = {
418423,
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
["[DNT] Disarm"] = {
413609,
420662,
420675,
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
452924,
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
414838,
},
["[DNT] Hadwin Reacts to  Rotpaw Death"] = {
413713,
},
["[DNT] Update Phase Shift"] = {
413714,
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
["(DNT) Channel: Void Ray"] = {
413826,
},
["Coletar Grãos"] = {
413828,
},
["Colisão Coleante"] = {
417532,
},
["Viajando"] = {
413832,
418261,
418264,
424382,
},
["Conversão de Chamas"] = {
417840,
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
413947,
1300710,
1300711,
1300712,
1300713,
1307316,
1307317,
1307318,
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
["Colheitabô Animado"] = {
413907,
},
["Cabeçada Valente"] = {
413909,
},
["Diabrete da Festa"] = {
413912,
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
["Killed Fel Illidan [DNT]"] = {
413921,
414246,
},
["Party Hat[DNT]"] = {
413926,
},
["[DND] On Quest Complete"] = {
413929,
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
["Monte Fúngico"] = {
414101,
},
["Massa Fúngica"] = {
414102,
},
["[DNT] Dowsing - Concord Observatory"] = {
414104,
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
["Luz Transbordante"] = {
414127,
461244,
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
414176,
},
["Obliteração Cataclísmica"] = {
414285,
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
["[DNT] Destroy Creature"] = {
414215,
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
["Assadeira de Inseto"] = {
414317,
},
["Ídolo na Cabeça"] = {
414320,
},
["Direção do Ídolo"] = {
414322,
},
["[DNT] Create Quest Item"] = {
414325,
},
["Salto de Remy"] = {
414335,
414344,
},
["Lâminas Ensopadas"] = {
414336,
414339,
},
["Ídolo de Ohn'ahra"] = {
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
414371,
},
["[DNT] Despawn Family Clones"] = {
414373,
414471,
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
["[DNT] Spellvis for Pitted Blade"] = {
414429,
},
["Retidão Rutilante"] = {
414443,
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
["Presença Inquietante"] = {
414505,
},
["[DNT] Kill Shade on Removal"] = {
414518,
},
["Marca de Fyr'alath"] = {
417457,
422805,
},
["Barragem Quebra-pedra"] = {
414604,
414605,
414656,
416717,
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
["Evocações Ardentes"] = {
414558,
414561,
},
["Adamanthia - Consequência"] = {
414563,
416033,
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
["Trilha de Flores"] = {
414584,
414587,
414588,
424618,
},
["Magmabola"] = {
414586,
},
["Glimmer of Light"] = {
414593,
},
["Riverbed - Clear All + Despawn [DNT]"] = {
414594,
},
["Chamas Avariantes de Asas"] = {
414603,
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
414659,
},
["Pancada Peixosa"] = {
414665,
},
["Suprimentos Encontrados"] = {
414667,
414682,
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
["Tormento Perfurante"] = {
414834,
},
["[DNT] Research Familiar - Transfer Info"] = {
414788,
414790,
},
["Escorianamite Derretida"] = {
414793,
414794,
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
414857,
414858,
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
["Torch Aura (beam)"] = {
414868,
},
["Açoitadeira Oculta"] = {
414871,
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
416679,
},
["Golpes Bélicos"] = {
414951,
},
["Killed Mite Event [DNT]"] = {
414941,
},
["Adorno Ilusório: Sonhos"] = {
414947,
},
["[PH] Torch Area Trigger (locked object)"] = {
414948,
},
["Torch Aura (beam) Locked Object"] = {
414954,
},
["[DNT] Niffen Wagon - Full, Meat"] = {
414956,
},
["[DNT] Hologram Aura"] = {
414958,
1225831,
1259857,
},
["[DNT] Travard Returns"] = {
414960,
},
["[DNT] Summon Hologram"] = {
414961,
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
["Ondulação Deslocada no Tempo"] = {
414970,
},
["[DNT] Test Glide Events Relative to Max Velocity Mod"] = {
414971,
},
["Raízes Escorchantes"] = {
417660,
417662,
417663,
418654,
422614,
},
["Invisondulação Deslocada no Tempo"] = {
414978,
},
["Killed Titan Boss [DNT]"] = {
414984,
},
["Orbe Ensopante"] = {
414998,
414999,
415000,
415017,
415145,
417269,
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
["Morte Encarnada"] = {
415245,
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
["Acorde!"] = {
415174,
415177,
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
},
["Evocar Onda"] = {
415191,
},
["Lunexausto"] = {
415192,
},
["Killed Scourge Boss [DNT]"] = {
415194,
},
["Eye of Kilrogg Aura Cance - Selfl [DNT]"] = {
415198,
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
420890,
423094,
423357,
425746,
425772,
425773,
425778,
425781,
427136,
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
418135,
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
415410,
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
415313,
415316,
415318,
415330,
416342,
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
["Sonhos Exauridos"] = {
415349,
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
["Temporal Fúngico"] = {
415404,
415406,
425293,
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
["Canalização Arcana com Portal"] = {
415440,
},
["[DNT] Kill Credit: Bear Cleansed"] = {
415443,
},
["[DNT] Escort: Talked with Maiev"] = {
415447,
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
["Destruir Bomba"] = {
415500,
415501,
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
["[DNT] Tree Defender Aura"] = {
415514,
415542,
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
},
["Escudo da Luz Impenetrável"] = {
415721,
415722,
},
["[DNT] Listener"] = {
415772,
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
["Maldição das Brasas"] = {
415858,
415861,
415862,
415923,
415925,
415941,
415944,
415955,
415956,
415958,
415960,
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
["[DNT] Kill Credit: Fel Portal Closed"] = {
416018,
},
["Sinal para Lysandre"] = {
416036,
},
["Devoção Onírica"] = {
416120,
416122,
416123,
416127,
},
["Poço Putrefato"] = {
416067,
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
},
["(DNT) Channel: Amber"] = {
416109,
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
["Colheitadeira – Falar"] = {
416140,
},
["Exposição à Peste"] = {
416142,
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
416694,
},
["[DNT] Bloody Time Rift Aura"] = {
416222,
},
["Remédio Enânico"] = {
419775,
421373,
449197,
458119,
460909,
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
["[DNT] Book Storm"] = {
416353,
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
["[DNT]Cancel Green Whelp Intro Conversation"] = {
416365,
},
["[DNT] Book Storm Area Trigger FX"] = {
416367,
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
["[DNT] Test Required Mount Capability Flags"] = {
416707,
},
["[DNT] Ping: Start Ceremony"] = {
416711,
},
["[DNT] Play Scene: Facial Marking Runes"] = {
416712,
},
["Chama Intensificante"] = {
416714,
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
["Arremesso Enredador"] = {
416750,
},
["[DNT] Test Sound Titan Channel Omni"] = {
416756,
442996,
},
["[DNT] Ice Block Aura"] = {
416762,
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
["Assento do Ídolo - Obter Alvos"] = {
416866,
},
["Inspiração da Forja da Luz"] = {
416872,
416873,
},
["[PH] Interact with Idol Objective"] = {
416878,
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
["[DNT] Sentinel React"] = {
417047,
},
["Petrescama Profética"] = {
417139,
},
["Mostre-me Sua Força"] = {
417080,
},
["Continência!"] = {
417120,
},
["Ampulheta Infusa"] = {
417140,
},
["Quero Ver Você Rir!"] = {
417127,
},
["Vestimenta Lunamarca"] = {
417130,
},
["Fúria de Fyr'alath"] = {
417132,
420564,
},
["Pegar Ampulheta"] = {
417133,
},
["Add Ingredient D"] = {
417143,
},
["Secagem a Sopro"] = {
417150,
417151,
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
},
["Assistir ao Desenrolar dos Eventos"] = {
417235,
},
["Peixe de Guel'dan"] = {
417237,
417241,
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
["[DNT] Carrying Marithos"] = {
417328,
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
["[DNT] Cancel Scene"] = {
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
417446,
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
417452,
417458,
},
["Laceração Onírica"] = {
419161,
420644,
},
["Wrathion Invites to Valdrakken [DNT]"] = {
417459,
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
["Potencialização Frígida"] = {
417487,
417488,
},
["Explosão Entorpecente"] = {
417490,
},
["Criopatia"] = {
417491,
},
["Ruptura Ultragélida"] = {
417493,
},
["[DNT]Searing Slam Lockout Aura"] = {
417494,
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
},
["Semente do Sonho Gigante"] = {
417508,
417526,
417550,
417867,
},
["Skardyn"] = {
417509,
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
["10.1.5 Secrets - Day 1 - Tutorial - Create Mystery Box"] = {
417584,
},
["Deslizar, Borrifar e Talhar"] = {
417586,
},
["Véu Deslocado no Tempo"] = {
417593,
419566,
},
["Gancho Draconídeo"] = {
417594,
417597,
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
["Crescimento Envolvente"] = {
417622,
},
["Envoltório de Sombras"] = {
417623,
417651,
1308499,
},
["Baú"] = {
433669,
1281682,
},
["Caçando a Aliança"] = {
417635,
},
["Caçando a Horda"] = {
417636,
},
["Semente do Sonho Pequena"] = {
417642,
417643,
417644,
417886,
},
["Semente do Sonho Roliça"] = {
417645,
417646,
417647,
417885,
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
},
["Menu Epic A"] = {
417672,
},
["Blingrandecedor"] = {
417675,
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
["Você Não Está Reparado"] = {
417701,
417721,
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
["Aba Coberta"] = {
417739,
},
["Contribuir com Orvalho Esmeralda"] = {
417746,
422824,
},
["Vento Varredor"] = {
417748,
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
["Pingar Terra - Menor"] = {
417787,
},
["Pingar Terra - Maior"] = {
417788,
},
["Agonia Ceifadora"] = {
417791,
},
["Menos de 20% dos pontos de vida"] = {
417801,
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
["Vegetação Espontânea"] = {
417873,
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
417932,
417933,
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
["Infuso com Lava"] = {
417958,
},
["Parar com o Calor"] = {
417980,
417981,
422656,
422659,
},
["Minor Find - Only Extra Action Area Triggers [DNT]"] = {
417986,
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
["Aquisições Avaliativas"] = {
418013,
},
["Fazendo uma Devolução"] = {
418014,
},
["Corrupção da Crematória"] = {
418024,
},
["Filhote de Silvorno"] = {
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
418939,
},
["Espio"] = {
418931,
},
["Desgritos"] = {
418950,
},
["Robobate 9000"] = {
418905,
},
["Menu Rare A"] = {
418042,
},
["Menu Common A"] = {
418043,
},
["Dragonete de Guerra Obsidiano"] = {
418902,
},
["PELA HORDA!"] = {
418046,
},
["N'Rubi"] = {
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
},
["Menu Common C"] = {
418072,
},
["Espelho dos Amanhãs Fraturados"] = {
418773,
418774,
418775,
418776,
},
["Placeholder: Damage Debuff [DNT]"] = {
418077,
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
418148,
},
["Contribuição"] = {
418104,
418175,
418214,
418215,
418300,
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
["Tempestade de Laminosserras"] = {
418159,
418160,
418162,
418171,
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
["[DNT] Kill Credit: Apply Heat"] = {
418196,
},
["[DNT] Kill Credit: Stop Heat"] = {
418197,
},
["Minor Find Tutorial Excavating Only Area Trigger [DNT]"] = {
418198,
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
["Florada"] = {
418227,
423710,
423714,
426692,
429860,
},
["Proteção do Homem de Vime"] = {
418228,
418230,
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
["We're Walking! [DNT]"] = {
418260,
418349,
},
["Esperando Frondepinho"] = {
418270,
},
["Espeto Ceifador"] = {
419769,
419809,
419811,
419812,
},
["Superflorada"] = {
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
},
["Estilhaçar Trava Temporal"] = {
418276,
},
["Kill Credit: Time Lock DNT"] = {
418279,
},
["[DNT] Create Skip"] = {
418281,
},
["[DNT] Campaign Skip Check"] = {
418282,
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
418416,
},
["Manter a Pressão"] = {
418359,
418361,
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
418994,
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
["Tutorial - Major Find JUST Excavation Area Trigger [DNT]"] = {
418429,
},
["Cleanup E"] = {
418432,
432374,
},
["Tempestavil Potencializada"] = {
418453,
418455,
1279575,
},
["Nutrir Sonho"] = {
418478,
418482,
},
["Soltar Pedaço"] = {
418479,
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
418522,
},
["Salto do Caos"] = {
418526,
418528,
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
418532,
429346,
430482,
},
["Casca Explosiva"] = {
418534,
418535,
418536,
418537,
431579,
},
["Teleporte para a Vindicaar"] = {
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
["Quarta Parte"] = {
418580,
418581,
},
["Cutilada Arenosa"] = {
418588,
},
["Assign Kill Credit to Player and Group - Points 0 [DNT]"] = {
418596,
},
["Visgo do Tempo"] = {
418602,
418603,
},
["Fogos-fátuos Prestativos"] = {
427364,
},
["Illusory Scroll of Youth - gossip adds to player bag [DNT]"] = {
418606,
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
["Cancelar Lançamento"] = {
418643,
},
["Enjoo da Fenda"] = {
418644,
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
["Soulstone CD Clear [DNT]"] = {
418678,
},
["[DNT] Departed Camp Credit"] = {
418679,
},
["Além do Limite"] = {
430839,
430861,
430932,
431133,
431134,
431138,
431139,
431144,
},
["Ajudantes do Surto Onírico"] = {
418694,
418699,
},
["Andar em R'owch"] = {
418715,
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
419114,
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
["Menu Rare I"] = {
418839,
},
["Caçadores da Matilha do Surto Onírico"] = {
418842,
},
["Grant Pedgi's Sunglasses [DNT]"] = {
418845,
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
["Bolsa de Utensílios de Tecido do Fomentador da Guerra"] = {
418868,
},
["Bolsa de Equipamentos de Tecido do Fomentador da Guerra"] = {
418869,
},
["Bolsa de Armadura de Tecido do Fomentador da Guerra"] = {
418870,
},
["Menu Epic I"] = {
418873,
},
["Tabardo do Flagelo Vitorioso"] = {
418875,
},
["Báculo Tocado pela Peste"] = {
418889,
},
["Mecalâmina Movida a Ordem"] = {
418901,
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
["Bolsa de Utensílios de Couro do Chauvinista"] = {
418919,
},
["Bolsa de Equipamentos de Couro do Chauvinista"] = {
418920,
},
["Bolsa de Armadura de Couro do Chauvinista"] = {
418921,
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
["Seu Olhar Concentrado"] = {
418932,
},
["Bastão de Inferna"] = {
418933,
},
["Invernáculo"] = {
418940,
},
["Ferramenta de Aposentar Defeitos"] = {
418952,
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
["Maldição dos Homens de Vime"] = {
418990,
},
["[DNT] Q03 - Dummy Aura"] = {
418998,
},
["Escudo de Areia"] = {
418999,
},
["Fel Magic [DNT]"] = {
419049,
},
["Veneno Fundido"] = {
419054,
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
["Play Scene TBB [DNT]"] = {
419120,
},
["Queda da Chama"] = {
440473,
},
["Portador da Chama"] = {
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
["Area Trigger Circle Visual [DNT]"] = {
419152,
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
["[DNT] Teleport: To Moonwell"] = {
419159,
},
["Criar Centelha dos Sonhos"] = {
429179,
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
["Sword Visual [DNT]"] = {
419250,
},
["Holding Tongs [DNT]"] = {
419251,
},
["Bolha de Bravura"] = {
419253,
419948,
419951,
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
419262,
},
["Rewinding Time [DNT]"] = {
419269,
},
["[DNT] Screen Effect: Blackout"] = {
419270,
},
["Time Charge [DNT]"] = {
419276,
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
["[DNT] Marking: Timeline Warning"] = {
419310,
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
["Baluarte da Desordem"] = {
419337,
419338,
},
["Pronta"] = {
419346,
419347,
419348,
419349,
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
["Estilhaçamento Infernal"] = {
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
["Plant Seeds - Firehawk Intercept [DNT]"] = {
419426,
},
["Retaliação Flamejante"] = {
419429,
420337,
420420,
},
["[DNT]Lethka Leaves"] = {
419431,
},
["Fonte de Magma"] = {
419436,
},
["[DNT]Buri Flies Away to RTC"] = {
419438,
},
["Move Crystal [DNT]"] = {
419443,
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
419465,
419468,
419469,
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
["Retaliação Demoníaca"] = {
419473,
},
["Ping Fyrakk [DNT]"] = {
419474,
},
["Dragon Breath at Gardener [DNT]"] = {
419484,
},
["Baluarte da Natureza"] = {
420953,
},
["[DNT] Play Scene 02"] = {
419495,
},
["[DNT] Play Scene 03"] = {
419497,
},
["Ping Gardener - Firehawk Version [DNT]"] = {
419501,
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
},
["Emaranhado Purificador"] = {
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
["[DNT]Trash the Camp Kill Credit Spell Game Object"] = {
419545,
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
},
["[DNT] Research Familiar - Missile Test"] = {
419585,
},
["Conversation Trigger"] = {
419593,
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
["[DNT]Friendly Check for Betrayal"] = {
419619,
},
["[DNT] Show Energy UI"] = {
419628,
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
419668,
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
["Sair do Cenário do Baluarte da Noite"] = {
419725,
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
["Amuleto San'layn"] = {
419738,
},
["Banana Mítica"] = {
419741,
419831,
},
["Nuvem Vaporosa"] = {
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
419788,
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
["[DNT]Big Banana Missile Target Stalker"] = {
419808,
},
["Indumentária: Paramentos do Acólito Infinito"] = {
421485,
421486,
421487,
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
419845,
},
["Projéteis Bronze"] = {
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
419862,
419864,
},
["Consertar Pá"] = {
419869,
},
["Arremetida Relâmpago"] = {
419870,
461590,
},
["Extinguindo Chamas"] = {
419872,
420360,
},
["Pá Plantada"] = {
419874,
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
["A Tempestade"] = {
419923,
419924,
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
["Organização dos Livros"] = {
419958,
419961,
419963,
419968,
},
["Frozen [DNT]"] = {
419965,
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
420023,
420024,
420025,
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
1257207,
1257212,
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
["Checkpoint 1 Aura [DNT]"] = {
420076,
},
["Medalha de Dominação"] = {
420078,
432160,
455075,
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
["Encontro com o Eu Perdido no Tempo"] = {
420098,
},
["Sonho Semiformado"] = {
420105,
},
["Atirar Roupas!"] = {
420116,
420172,
420173,
},
["Disseminação de Conhecimento"] = {
420118,
420325,
420327,
},
["Regosmificação"] = {
420175,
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
["Regando Planta"] = {
420134,
420153,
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
["Onda Irrompente"] = {
420163,
420270,
},
["Throw Rock [DNT]"] = {
420168,
},
["Invenção Instável"] = {
420185,
420186,
},
["Parasitoide"] = {
420188,
420190,
},
["Hostil"] = {
420193,
},
["[DNT] Hallowed Darkness Cosmetic"] = {
420194,
},
["[DNT] Despawn"] = {
420199,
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
["Evocar Contagem Regressiva"] = {
420204,
},
["Em Colapso"] = {
420207,
465547,
},
["[DNT] Hallow - Phase Check - Foci One"] = {
420214,
},
["[DNT] Secret Complete"] = {
470796,
471715,
},
["Flama Solar"] = {
420238,
428673,
},
["Fragmentos da Estrela"] = {
424945,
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
420316,
422807,
424714,
426125,
426866,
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
420294,
},
["Lufadas Talhantes"] = {
420292,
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
["Espalhando Fertilizante"] = {
420324,
420328,
},
["Pingo de Brasas"] = {
420326,
420331,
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
["[DNT] Summon Daughter"] = {
420364,
420523,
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
["[DNT] Spreading Knowledge - Cancel"] = {
420396,
420400,
},
["[ETE]"] = {
420402,
},
["Colisão de Escauda"] = {
420410,
420411,
420412,
420421,
420424,
420425,
421356,
421359,
421684,
},
["Max A Fx Test Raging Inferno Halp"] = {
420416,
},
["Quebrespinheira"] = {
420441,
426403,
},
["Rajada Glacial"] = {
420442,
},
["[DNT] 10.2.0 Mount Unlock - Stage 1 -> Stage 2 Tracking Quest Timer (SMART)"] = {
420447,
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
["10.2.0 Mount Unlock - Dewy Sapling Cosmetic - Stage 3+"] = {
420491,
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
459938,
},
["Vida Verde"] = {
420511,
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
["[DNT] Maintain Summon Daughter"] = {
420522,
423542,
},
["Chicote de Estimação"] = {
420530,
421285,
450443,
},
["Atacando Rugirraiz"] = {
420534,
},
["Perseguição Calcinante"] = {
420544,
420545,
420546,
420548,
420549,
424353,
},
["Inflorescência"] = {
422615,
422819,
428112,
429087,
429127,
429150,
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
["Cultivar Aniquilação"] = {
420580,
421013,
421090,
422366,
422370,
426623,
426652,
427005,
},
["[DNT] 10.2.0 Mount Unlock - Druidic Totem - Create Area Trigger"] = {
420582,
},
["Alvo do Totem Druídico"] = {
420587,
},
["Projétil da Drenagem de Totem Druídico"] = {
420591,
424761,
},
["[DNT] Druid Totem Energy Release 1. Periodic Trigger"] = {
420614,
},
["Bálsamo de Purificação"] = {
421380,
434854,
434855,
452552,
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
["Poção de Ladino"] = {
420653,
},
["[DNT]  Prologue Skip Prompt"] = {
420654,
},
["Trigger Treasure check"] = {
420658,
},
["Mofos Inquietantes"] = {
420677,
426011,
},
["Florescer Nóxio"] = {
422130,
426402,
},
["Contínuo"] = {
420672,
420846,
420849,
421473,
422413,
425337,
428465,
428786,
428929,
428936,
},
["Ventos de Tornado"] = {
420680,
},
["Entromorfo"] = {
420698,
},
["10.2.0 Mount Unlock - Dewy Sapling Cosmetic - Stage 2"] = {
420699,
},
["Sair de Imersões"] = {
420703,
420706,
},
["[DNT] Conversation: Cancel All"] = {
420705,
},
["[DNT] 10.2.0 Mount Unlock - Stage 2 -> Stage 3 Tracking Quest Timer (SMART)"] = {
420707,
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
},
["Pira Inextinguível"] = {
420734,
},
["[DNT] Teleport Near Suzannah"] = {
420735,
420736,
},
["Investida Instável"] = {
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
["Menu Common L"] = {
420763,
},
["Menu Epic L"] = {
420764,
},
["Menu Rare L"] = {
420765,
},
["Entrada de Imersões"] = {
420779,
},
["Chegada em Imersões"] = {
420780,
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
447485,
447545,
456836,
},
["Chamar Coruja do Sono"] = {
420851,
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
422597,
},
["[DNT] Hold Your Horses"] = {
420916,
},
["Explosão Pulverizante"] = {
420925,
422752,
},
["[DNT] Prevent Soulstone Interaction"] = {
420927,
420928,
},
["Inundação das Terras do Fogo"] = {
420930,
420933,
420934,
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
421189,
421190,
},
["[DNT] Cancel Summon Daughter"] = {
420943,
423541,
},
["Crescimento Súbito"] = {
420977,
423858,
424481,
424598,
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
["Ataque de Mal Humor"] = {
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
["Balde Cheio"] = {
421033,
},
["Canalizar Feixe da Natureza"] = {
421035,
},
["[DNT] Fill the Bucket - Aura"] = {
421036,
},
["Carvão Farpado"] = {
421045,
421350,
426287,
},
["[DNT] Summon Podling"] = {
421056,
},
["BCT Fire [DNT]"] = {
421066,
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
["[DNT] Picked"] = {
421083,
421086,
421087,
},
["Evocar Disco Titânico"] = {
421101,
},
["[DNT] Kill Credit: Depart for HQ"] = {
421102,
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
["Figurine Color (DNT)"] = {
421128,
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
["Colocar Pacote de Suprimentos"] = {
421234,
},
["Corredor do Percurso"] = {
421235,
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
["[DND] Head 15"] = {
421246,
},
["Depósito de Dracônio Vivo"] = {
421247,
},
["[DND] Back 01"] = {
421253,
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
422648,
},
["[DND] Eye 12"] = {
421275,
},
["Parar de Procurar o Solo Ardente"] = {
421278,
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
["Cortina de Fogo Fumegante"] = {
421318,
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
},
["Lado Direito"] = {
421331,
},
["Despertar Armamentos"] = {
421340,
421341,
},
["Marca da Danação"] = {
421343,
421429,
422048,
427969,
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
461281,
464802,
},
["Trinta Metros de Corda"] = {
421378,
423419,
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
426739,
426743,
426746,
426777,
426781,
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
["Coagulação de Sonhos"] = {
421562,
},
["Portal Primevista"] = {
421571,
},
["[DNT] Finale: Ceremony Witnessed"] = {
421576,
},
["On Proc - Trigger Emote by SD0"] = {
421595,
},
["Ampola de Água do Poço Lunar"] = {
421601,
422283,
422299,
422315,
},
["Participação no Calor da Batalha"] = {
421604,
},
["Vitória no Calor da Batalha"] = {
421605,
},
["Expulsão Vulcânica"] = {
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
["Saraivada de Acende-pavio"] = {
421631,
422759,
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
["Cera Amaldiçoada"] = {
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
["Tributo do Enviado"] = {
421658,
421660,
},
["Not in Use [DNT]"] = {
421663,
},
["Chama de Vela Atrativa"] = {
421664,
421842,
421844,
422162,
422163,
423039,
},
["Detonador de Rocha"] = {
421665,
422245,
422246,
},
["Chapéu de Arqueólogo"] = {
421670,
421673,
},
["Fúria da Serpente"] = {
421672,
1285834,
1297367,
1301161,
1305620,
1305621,
1305624,
1305680,
},
["Vértebras Ardentes"] = {
421675,
},
["Pôr Disco"] = {
421677,
},
["Moldagem do Surto Onírico"] = {
421679,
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
["[DNT]AdvFlyFlapForward"] = {
421700,
},
["Ira da Serpente"] = {
421703,
},
["Conselho Esmeralda"] = {
421713,
421748,
},
["Amirdrassil Queima"] = {
421741,
429872,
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
["Cuspe Cintilante"] = {
421777,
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
["Arbustos"] = {
421837,
421877,
},
["Flor Irrompente"] = {
421838,
},
["Agonia Desenraizada"] = {
421840,
425083,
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
["Nascentes Borbulhantes"] = {
421888,
421893,
421897,
},
["Hand Fel [DNT]"] = {
421890,
},
["Pestilência Flamejante"] = {
421898,
421956,
421962,
425366,
425506,
427163,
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
423080,
429113,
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
424053,
424138,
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
},
["Florada Maculada"] = {
421981,
},
["[DNT] Olivia Test Scenario Aura"] = {
421988,
},
["Dádiva da Vingança Ursina"] = {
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
["Espíritos dos Kaldorei"] = {
422024,
422029,
422032,
428366,
431392,
431394,
431886,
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
422466,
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
["Fardo do Tecelão"] = {
422066,
},
["Transformação de Yvelyn"] = {
422068,
422069,
},
["[DNT] Aura: Block Interaction"] = {
422073,
},
["[DNT] Aura: Cancel Block Interaction"] = {
422082,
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
423864,
424477,
424936,
424940,
},
["Crisol da Serpente"] = {
422104,
424102,
},
["Summon Nightmare [DNT]"] = {
422107,
},
["A Hora do Pesadelo"] = {
422108,
422109,
},
["[DNT] Missile: Portal Ping"] = {
422113,
},
["Surto da Chama"] = {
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
["Recrutar Um Elemental"] = {
422145,
422236,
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
422431,
422434,
},
["[ph] Activate Lashers"] = {
422165,
425061,
},
["[DND] Player was killed proc"] = {
422166,
},
["Semente da Vida"] = {
426389,
426394,
426399,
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
["[DNT] Boss Emote - Rain Bubble"] = {
422196,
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
422320,
422322,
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
["DNT TRAINING Apply Invisible Aura"] = {
422300,
},
["Espírito do Sonho Irado"] = {
422301,
},
["Segurando Raiz Laranja"] = {
422304,
},
["Veicublob - Forçar Montaria"] = {
422307,
},
["[DNT] Phase: In Combat Area"] = {
422313,
},
["Cogumelo Fulgurante"] = {
424576,
424577,
},
["Orientação de Erden"] = {
423317,
},
["Orientação de Lydiara"] = {
424303,
},
["Orientação de Shalasar"] = {
424317,
},
["Limpar Auras de Artífices Mestres"] = {
422329,
},
["Punho de Lumesporos de Erden"] = {
422330,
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
},
["Scorched [DNT]"] = {
422363,
422364,
},
["Limpar-se com o Bico"] = {
422372,
423225,
},
["Dragoleta"] = {
422374,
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
},
["Segurando Melão Rubescama"] = {
422424,
422439,
},
["[DNT]Make Elementals Aggro"] = {
422436,
},
["[DNT] Channel: Read Floating Book, Subtle (Dracthyr)"] = {
422438,
},
["Raízes do Anciente Atormentado"] = {
425515,
425551,
425643,
425644,
425645,
},
["Dummy Aura - rare elite greedy gessie is active [DNT]"] = {
422442,
},
["Massacre Botânico"] = {
422443,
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
425646,
427651,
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
["Núcleo Pulsante"] = {
422517,
},
["Tempestade de Fogo Maior"] = {
422518,
422520,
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
["Sky Change [DNT]"] = {
422555,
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
["Semente da Formação"] = {
422582,
426699,
427653,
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
["Tempestade Incandescente"] = {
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
["[DNT] Abandon: Interrupt Conversation"] = {
422646,
},
["Mais Calor"] = {
422653,
422654,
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
["Bruma Sonífera"] = {
422687,
423773,
423775,
},
["[DNT] Prevention Aura"] = {
422688,
},
["Gêiseres de Lava"] = {
422742,
},
["Transferir Orbe do Poder"] = {
422695,
},
["[DNT] Beam: Nethus -> Sentinel"] = {
422697,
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
["Ataque Combinado"] = {
422735,
422745,
422782,
422801,
422804,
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
["Rugido do Apocalipse"] = {
422837,
},
["Aprender Receita Lendária - Couraria"] = {
422838,
},
["Barrier - Channel: Fire to Target [DNT]"] = {
422841,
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
["Death Knight Frost 10.2 Class Set 4pc"] = {
424350,
},
["Hunter Marksmanship 10.2 Class Set 2pc"] = {
422876,
},
["Hunter Marksmanship 10.2 Class Set 4pc"] = {
422877,
},
["Bosques Flamejantes"] = {
422929,
423824,
424090,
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
["Colega de Estudo"] = {
422975,
},
["[DNT] Smolderon Power Bar Color"] = {
422977,
},
["Transbordamento Arcano"] = {
1231408,
1253597,
},
["Processo de confirmação"] = {
422985,
422987,
},
["Orbe de Rathmus"] = {
422986,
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
446645,
},
["Superflorada Bem-sucedida"] = {
423020,
},
["Cinzas da Brasalma"] = {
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
423072,
446587,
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
["Cristal Cintilante"] = {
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
423627,
423745,
429106,
443812,
},
["Explosão de Fogo Indômito"] = {
423102,
423104,
423125,
},
["Golpe Desenfreado"] = {
423108,
423110,
},
["Bocarra do Cataclismo"] = {
423117,
423118,
424156,
424159,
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
423270,
},
["Labareda Fervilhante"] = {
423267,
423268,
423269,
423286,
},
["Torch Aura (coming out of combat)"] = {
423271,
},
["10.1.5 Secrets - Influencer - Fireworks Bunny"] = {
423273,
},
["10.1.5 Secrets - Influencer - Fireworks Bunny Area"] = {
423297,
},
["Espírito do Urso Guardião"] = {
423306,
423315,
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
["Cristal de Dispersão"] = {
423385,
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
["[DNT] Inflorescence (Melee Denial)"] = {
423405,
},
["Maré da Labareda"] = {
423407,
423476,
423897,
423898,
423899,
423900,
},
["Envolver"] = {
423412,
},
["Redemoinho Ardente"] = {
423417,
423423,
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
448392,
448554,
457013,
457110,
},
["Sono Reconfortante"] = {
423469,
},
["Transformação Ardente"] = {
429335,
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
["Anúncio do Historiador Honorário"] = {
423513,
},
["[DNT] Iskaara Tuskar Spirit - Chef Aura"] = {
423515,
},
["Erguendo Grande Garrastrito"] = {
423518,
},
["[DNT] Award Kill Credit Periodic"] = {
423526,
},
["Potencialização Elemental!"] = {
423533,
},
["[DNT] Spawn Sentinel Ghost"] = {
423535,
},
["Colisão Instável"] = {
429907,
443838,
},
["DNT Blob Vehicle - Riding"] = {
423540,
},
["Rajada Extravagante"] = {
423548,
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
},
["[DNT] 10.2.5 AA - Traitor's Rest - Cancel RUNE Analysis"] = {
423563,
},
["Blocker Trigger"] = {
423567,
},
["Frenesi Demoníaco"] = {
423576,
},
["Deixar Rastro"] = {
423578,
423581,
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
472467,
472470,
},
["Pepe Festivo"] = {
423638,
423641,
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
},
["Mistura Superior"] = {
423701,
},
["Soco Rochoso"] = {
423718,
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
["[DNT] Nightmare"] = {
423823,
},
["[DNT] Nymue RP Approach"] = {
423855,
},
["Substituir Tecla na Arremetida com Salto"] = {
423859,
},
["Maestria dos Percursos Temporais"] = {
423861,
471544,
1229050,
1258528,
1269518,
},
["Set Health 80%, No Regen - Self [DNT]"] = {
423866,
},
["Cleanup After Cutscene TTT [DNT]"] = {
423872,
},
["Marca de Q'onzu"] = {
423895,
},
["Rodopio Infeccioso"] = {
423879,
},
["Overload Test Deposit"] = {
423882,
},
["Você está ficando com sono..."] = {
423887,
423889,
431391,
},
["[DNT] Gotcha!"] = {
423892,
423922,
},
["Luz Fraca"] = {
423901,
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
},
["Presa do Noctigarra Enfurecido"] = {
423923,
},
["Both _QID76389/76398 Complete [DNT]"] = {
423928,
},
["_QID76398 Complete Spell [DNT]"] = {
423929,
},
["Poço de cera"] = {
423934,
},
["10.2.0 [VCO] Frozen Area Decal - IGC"] = {
423938,
},
["Cola do Tecelão"] = {
423940,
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
424931,
424946,
424947,
},
["Grilhão de Sombra Apertado"] = {
423973,
423974,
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
428480,
},
["[DNT] Infectious Whirl, Other"] = {
423996,
},
["Esporogênese"] = {
424002,
},
["Channel: Herbalism Loop Cosmetic [DNT]"] = {
424014,
},
["Perto de uma Arena de Corrida"] = {
424018,
},
["Estandarte Comemorativo Gélido"] = {
424023,
},
["Punho de Lumesporos Simbióticos"] = {
425065,
427446,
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
["Mortalha da Coruja do Sono"] = {
424408,
},
["Vantagem Desvantajosa (CeD)"] = {
424066,
},
["Tutorial do Menu"] = {
424068,
424098,
424099,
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
["Location Marker Visibility Aura [DNT]"] = {
424109,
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
["WoW Remix: Mists of Pandaria"] = {
424143,
},
["Pronunciamentos de Fyrakk"] = {
424150,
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
["Andar no Vagonete Terrano"] = {
424166,
424383,
},
["NOODLING NOT FINAL - Summon Artifact Bunny 1 [DNT]"] = {
424171,
},
["NOODLING NOT FINAL - Maintain Artifact Bunny 1 [DNT]"] = {
424172,
},
["Colisão Ancestral"] = {
424176,
},
["Restraining Ancient - Right Hand [DNT]"] = {
424188,
1286051,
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
["Bênção de L'ghorek"] = {
424215,
424216,
},
["Raiva Comburente"] = {
424218,
424222,
},
["Explosão Cauterizada"] = {
424255,
},
["Indumentária: Fardos Temporais (B)"] = {
424247,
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
469604,
},
["Urdidura do Destino"] = {
424325,
443374,
1219422,
},
["Throw Wax [DNT]"] = {
424330,
},
["Artilharia Arcana"] = {
424624,
},
["Vagonete Enferrujado da Mina"] = {
424333,
424335,
},
["Bateria Arcana"] = {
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
424384,
},
["Ordem Desvinculada"] = {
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
["Zapocórnio"] = {
424465,
426751,
426752,
426753,
},
["Emboscada do Admirador"] = {
424478,
},
["[DNT] Q03 Disconnect Protection - Horseman Returns"] = {
424473,
},
["<DNT> Power Essence"] = {
424488,
424831,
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
["Sifão de Chamas"] = {
424510,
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
["Remessa de Plantas Incomuns"] = {
424538,
},
["[DNT] Disconnect Test - Clones"] = {
424543,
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
["Crescimento Ígneo"] = {
426207,
},
["[DNT] Toy Racing Cleanup"] = {
424583,
},
["[DNT] Root 2 Seconds"] = {
424593,
},
["[DNT] Wall"] = {
424604,
},
["Taivan"] = {
457317,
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
["Marca de D'ore"] = {
424717,
},
["Cria de Skarden"] = {
424723,
424725,
424758,
424866,
448154,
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
["Ameixa-de-espinho"] = {
424792,
},
["Feixe Refrator"] = {
424795,
452738,
464888,
},
["Corça Chamuscada"] = {
424796,
},
["Inchaço Instável"] = {
424801,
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
["Pena Fulgurante"] = {
424826,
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
424917,
},
["Majestade Colossal"] = {
424852,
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
["[DNT]Summon Light Zombie Ping"] = {
425019,
},
["Folha-de-sonho Restaurada"] = {
425024,
},
["Em Busca de Aliados"] = {
425036,
},
["Impacto Urdido"] = {
425038,
426147,
426154,
},
["faerie knock up [DNT]"] = {
425041,
},
["Trégua de Velen"] = {
425046,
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
["Reciclado Recentemente"] = {
425128,
},
["Imagem do Intruso"] = {
425129,
},
["Cosmetic - Q'onzu Disappear [DNT]"] = {
425130,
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
["Fungibomba"] = {
425318,
},
["Exaurir Vela"] = {
425324,
425328,
428230,
443870,
},
["Chama de Fyr'alath"] = {
428961,
430442,
431300,
431301,
},
["Raízes de Amirdrassil"] = {
425346,
432427,
432428,
},
["Time dos Sonhos"] = {
425360,
425361,
425362,
425389,
},
["Geração de Arvoroso"] = {
425369,
},
["[DNT] Sleepy Sheep Kill Credit"] = {
425371,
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
["[DNT] Give players stuff for Seed Planting"] = {
425383,
},
["Sopro Extintor"] = {
425459,
},
["Espinhos Oníricos"] = {
425402,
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
["[DNT] Abominable Crush Target Visual"] = {
425439,
},
["Espinhos Fulgurantes"] = {
426203,
426206,
},
["Em Necessidade"] = {
425471,
},
["Brasas Negras"] = {
425484,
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
},
["Forma de Pato"] = {
425493,
},
["Encurralamento Agressivo"] = {
425495,
425496,
},
["[DNT] Rambleshire Training Aura 2"] = {
425505,
},
["Idle Ping [DNT]"] = {
425511,
},
["[DNT] Spawn a Smelly"] = {
425523,
},
["Tempestade de Fogo Rodopiante"] = {
425527,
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
["Maintain Aura: Melsysra [DNT]"] = {
425542,
},
["[DNT] Recently Smelled"] = {
425543,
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
["Bomba Flamejante"] = {
425592,
},
["Presença Protetora"] = {
425707,
425849,
425850,
425851,
},
["[DNT] Summon Ice Patch"] = {
425583,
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
["[DNT] Their Moss Our Gain Kill Credit"] = {
425640,
},
["[DNT] Get Bombs"] = {
425642,
},
["Pluma Caída"] = {
425655,
427652,
429592,
},
["PvP Rune Stealth Visual (New)"] = {
425661,
},
["PvP Rune Cooldown Visual (New)"] = {
425662,
},
["Totem Pronto!"] = {
425665,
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
["[DNT] Look Normal"] = {
425696,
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
["Rastreador"] = {
425702,
},
["Furor Crescente"] = {
425709,
},
["Spawn Crystals [DNT]"] = {
425731,
},
["Cansaço Extremo"] = {
425739,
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
["Sabedoria da Experiência"] = {
425770,
},
["[DNT] Caerheart 02 Phasing"] = {
425784,
},
["[DNT] Caerheart 02 Phasing Undo"] = {
425785,
},
["Sombreador de Memória"] = {
425788,
},
["Evocar Courespeto Florescente Esquivo"] = {
425792,
},
["Evocar Clardião Verdejante Esquivo"] = {
425799,
},
["Inferno Engolfante"] = {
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
["Summon Dark Entity [DNT]"] = {
425814,
},
["Seiva Flamejante"] = {
425819,
425820,
},
["A Escuridão se Aproxima"] = {
425825,
},
["Golpes em Fúria"] = {
425830,
},
["Base Transmurcada"] = {
425837,
},
["Essência Incandescente"] = {
430170,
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
["Wave Phase [DNT]"] = {
425852,
},
["Spawn Wave 1 [DNT]"] = {
425855,
},
["Flag Account Tracking Quest"] = {
425878,
},
["Inferno Perseguidor"] = {
425880,
425884,
425885,
426010,
426067,
426074,
426144,
426146,
428892,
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
["Livro do Aprimoramento"] = {
425968,
},
["[DNT] I'm on a Bird"] = {
425976,
429421,
},
["[DNT] Ping Bird"] = {
425979,
},
["Sonolência do Botão-da-paz"] = {
426001,
},
["Cleansed Dream Spirit"] = {
426009,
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
["Sir Waxbeard/Mole Copy Damage Aura [DNT]"] = {
426073,
},
["Aiding the Accord - Superbloom - Quest Complete [DNT]"] = {
426077,
},
["Aiding the Accord - Emerald Bounty - Quest Complete [DNT]"] = {
426078,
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
426253,
},
["[DNT] Sleepy Sheep Charged"] = {
426118,
},
["[DNT] Weapon Visual Cosmetic Aura"] = {
426124,
},
["Druid of the Flame - Flamethrower"] = {
426134,
},
["[DNT] Rambleshire Basilisk Sleep"] = {
426138,
},
["[DNT] Periodic Attack Aura Cone"] = {
426142,
},
["[DNT] Face Dest Top Down"] = {
426151,
},
["[DNT ]Play Conversation"] = {
426177,
},
["Furtando Penas Cautelosamente"] = {
426183,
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
426256,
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
440625,
},
["Devaneio Ígneo de Larodar"] = {
426262,
},
["Barreira de Espinheiro"] = {
426382,
},
["Depenada Recententemente"] = {
426272,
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
["Finalização Lesiva"] = {
426284,
},
["Fogo na Vegetação"] = {
426285,
426286,
426305,
},
["Flaming Tether [DNT]"] = {
426296,
},
["Strong-arm [DNT]"] = {
426299,
426300,
426635,
},
["Quintessência do Sonhar"] = {
426312,
},
["Espinheiras Restaurativas"] = {
426321,
},
["Espinheiras Revigorantes"] = {
426322,
},
["Party Visible [DNT]"] = {
426333,
},
["Apagar!"] = {
426337,
426342,
},
["[DNT] Gossip Ping"] = {
426340,
},
["Fantasia Vilanesca de Tindral"] = {
426341,
},
["Explosão Contida"] = {
426344,
},
["Mau Agouro"] = {
1217882,
1217902,
},
["Tocha da Caverna de Ático"] = {
426360,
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
426374,
},
["Meias Festivas"] = {
426379,
},
["[DNT] Toxic Visual"] = {
426383,
},
["Raízes Protetoras"] = {
426385,
},
["Arbusto Espinhoso Calcinante"] = {
427160,
},
["Sonho Adormecido"] = {
426388,
426603,
},
["Sonho Florescente"] = {
426411,
426412,
},
["Torchsnarl Target [DNT]"] = {
426395,
426396,
},
["Metamorfose Ígnea"] = {
426398,
},
["Explosão de Espinhos"] = {
426405,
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
["Asas Ardentes"] = {
426432,
426480,
426481,
},
["Vínculo Verdejante"] = {
426468,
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
["[DNT] Conversation Trigger"] = {
428396,
428640,
},
["Q'onzu Cave Name Override [DNT]"] = {
426471,
},
["[DNT] Tracking Quest: Draenei Heritage"] = {
426497,
},
["Raízes Nodosas"] = {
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
["[DNT] Show Gossip Ping"] = {
426542,
},
["Teleport to Q'onzu [DNT]"] = {
426546,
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
["Encontrar Vínculo"] = {
426573,
},
["Segredo Atordoante"] = {
426588,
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
426621,
426622,
},
["Agradecimento da Muda"] = {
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
["[DNT] Summon Norana Morninglight"] = {
426671,
},
["Mandíbula Elétrica"] = {
426673,
426675,
},
["Cortiça de Amirdrassil"] = {
426680,
},
["Kobold Lt Ping [DNT]"] = {
426682,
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
["Destruição Crescente"] = {
426725,
},
["Naz'jar Spiritmender Cosmetics"] = {
426728,
},
["Emblema do Guardião do Sonho"] = {
427623,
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
["Impacto da Anulação"] = {
426796,
426797,
426835,
1254900,
1254927,
1266971,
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
["PH.Melee spell"] = {
426818,
},
["Ídolo de Serpente Enroscada"] = {
427056,
},
["Foice de Pouso Santo"] = {
426838,
426839,
429417,
429419,
432470,
},
["Fusão Gélida"] = {
426846,
},
["Câmara de Ar"] = {
426853,
460685,
462053,
1246744,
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
["[DNT] Gift Delivery"] = {
426881,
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
["[DNT] Despawn Puppy"] = {
427039,
},
["Totem do Vento de Ruska"] = {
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
427071,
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
["Remessa de Diamantes"] = {
427111,
},
["Orange Bandana [DNT]"] = {
427115,
},
["[DNT] Nymue Energy Controller"] = {
427122,
},
["Xena, o Peixe-de-bigode Fantástico"] = {
427126,
},
["Conexão"] = {
427132,
427133,
430366,
1237007,
},
["Harmonização do Pescador"] = {
427145,
},
["[DNT] Sitting and Fishing"] = {
427146,
},
["A Escuridão"] = {
427155,
427156,
473435,
},
["Metamorfose: Dente-de-sabre"] = {
427159,
},
["Ligação da Essência"] = {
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
["Imbuir Mojo na Rush'kah"] = {
427181,
},
["Thunder Clap Visual Mod"] = {
427183,
},
["Erupção Coleante"] = {
427201,
429184,
},
["[DNT] Charging Up That Hill Ending"] = {
427198,
},
["Ventos Vigorosos"] = {
427202,
},
["Definir Energia como 50%"] = {
427210,
},
["Neutralizar Misturas"] = {
427214,
},
["Grilhões do Sonho"] = {
427215,
},
["Totem da Terra de Ruska"] = {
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
1264111,
1264124,
1264169,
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
["Chama Gêmea"] = {
427271,
427276,
1265979,
},
["[DNT] Durzan Guardian"] = {
427281,
},
["[DNT] Durzan Guardian Aura"] = {
427291,
},
["[DNT] Spellvis for Garden Shears"] = {
427295,
},
["Surto de Chamas"] = {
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
427325,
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
},
["Ignorar"] = {
427355,
436736,
465239,
},
["Posando para Foto"] = {
427375,
},
["[DNT] Spellvis for Drakonid Brush 01"] = {
427380,
},
["Cogumelo Bitelo"] = {
427381,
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
},
["[DNT] Dump Gifts"] = {
427418,
},
["À Caça de Comida"] = {
427428,
427454,
427457,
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
["Spawn Spell - Repeatable - Artifact Bunny 2[DNT]"] = {
427485,
},
["[DNT] Fury"] = {
427492,
},
["[DNT] Making Flower Crown"] = {
427493,
},
["Spawn Spell - Repeatable -  Monster Bunny 1 [DNT]"] = {
427503,
},
["Carga Nóxia"] = {
427510,
427511,
428477,
428478,
},
["Descarga Nóxia"] = {
428459,
444919,
},
["[DNT] Conversation Debug"] = {
427520,
},
["Amor Próprio"] = {
427521,
},
["Acepipe"] = {
427522,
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
["Sombra dos Loas"] = {
427548,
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
427591,
},
["Erupção de Escombros"] = {
427588,
427593,
427594,
427595,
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
427613,
428523,
428541,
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
["[DNT] Durzan Stun Aura"] = {
427673,
},
["[DNT] Relaxation Zone"] = {
427675,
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
["Superbloom: Flag Fruit Quests [DNT]"] = {
427685,
},
["[DNT] Generate Steamy Romance Novel"] = {
427689,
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
["Start Convo [DNT]"] = {
427730,
428560,
428701,
436862,
436917,
436920,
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
427761,
427763,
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
["[DNT] Heart Visuals"] = {
427778,
428645,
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
427841,
427864,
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
["[DNT] Reveal Clues"] = {
427847,
},
["[DNT] Technoscrying - WQ"] = {
427850,
},
["Crystal Visible [DNT]"] = {
427855,
},
["Caos Descontrolado"] = {
427865,
},
["Caos Exposto"] = {
427872,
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
427920,
427921,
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
["Reveal Felspreaders [DNT]"] = {
427965,
},
["Investigação com Garrafuso"] = {
427966,
427967,
430204,
430205,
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
["Chamar Romuul"] = {
428007,
428008,
431236,
},
["Disparo de Luz"] = {
452206,
},
["Marcha dos Zapos"] = {
428015,
428016,
},
["Sai do Salão do Despertar"] = {
428017,
},
["Please Clap [DNT]"] = {
428040,
},
["Generator Teleports [DNT]"] = {
428044,
},
["Zapo no papo"] = {
428049,
},
["Urro Subjugante"] = {
428066,
},
["Mortecicleta do Fogo do Caos"] = {
1231057,
},
["Aparecer/Sumir"] = {
428070,
},
["Golpes da Tormenta"] = {
428071,
},
["[DNT] Dream Ephemera Reset"] = {
428073,
},
["Fusão Glacial"] = {
428083,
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
["Canhão de Lava"] = {
449167,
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
["[DNT] Spellvis for Dragon Sign Placard 01"] = {
428129,
},
["[DNT] Prototype - Attack 03"] = {
428136,
},
["Compressão Espacial"] = {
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
428197,
428198,
428199,
},
["[DNT] Summon Spiders"] = {
428185,
},
["Estouro de Aranhas"] = {
428186,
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
["[DNT] Summon Daughter Validate"] = {
428220,
},
["Santuário da Vela"] = {
428225,
},
["Cicatrizes do Sofrimento"] = {
428232,
},
["Exaustores"] = {
428239,
429467,
445541,
471583,
},
["Pelego de Demônio"] = {
428241,
432671,
},
["[DNT] Summon Scalding Mornbrew Keg"] = {
428244,
},
["[DNT] Hide Me"] = {
428249,
},
["[DNT] Slippery Missiles"] = {
428253,
428254,
430357,
},
["Arsenal: Martelo Cravado do Quebra-draco"] = {
428259,
},
["Macetrilhos Desonestos"] = {
428268,
429138,
442334,
},
["Remodelar"] = {
428269,
},
["Ressonância Urdida"] = {
428273,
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
["Accompanied by Vyranoth [dnt]"] = {
428288,
428290,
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
["[DNT] Spellvis for Djaradin - Brittle Leather 01"] = {
428303,
},
["[DNT] Spellvis for Djaradin - Dessicated Scroll 01"] = {
428307,
},
["[DNT] Spellvis for Djaradin - Necklace 01"] = {
428310,
},
["[DNT] Spellvis for Djaradin - Amulet 01"] = {
428312,
},
["Accompanied by Vyranoth Cancel  [dnt]"] = {
428314,
},
["[DNT] Spellvis for Djaradin - Trinket 01"] = {
428317,
},
["[DNT] Leper Gnomes Scenario Marker"] = {
428320,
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
["[DNT] Scene: Play Placeholder"] = {
428340,
465231,
473863,
1213938,
1216165,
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
428375,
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
428406,
428407,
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
["[DNT] Get Plagued"] = {
428449,
},
["Cancel All Candles [DNT]"] = {
428467,
430876,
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
},
["[DNT] Rose Buff"] = {
428494,
},
["[DNT] Teleport to Scenario"] = {
428496,
433190,
465496,
},
["Crescente Fulgurante"] = {
428519,
428520,
},
["Ingredient A Visual"] = {
428509,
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
},
["Almas Fendidas"] = {
428517,
},
["Segredos do Conventículo"] = {
428518,
},
["Shadow Aura (DNT)"] = {
428529,
},
["Cleanup After Cutscene TPT [DNT]"] = {
428534,
},
["Verificador de Combate"] = {
428539,
437423,
1249144,
},
["[DNT] Mythic Add Energy Controller"] = {
428543,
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
["Sparring Aura: Attack2H [DNT] - interruptable"] = {
428592,
},
["Attack2H>CombatWound - interruptable"] = {
428593,
},
["Dilúvio de Escória"] = {
428594,
428617,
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
["11.0 Dungeon - Kobold - Track Indicator - JZM"] = {
428678,
},
["Event if Gilneas Reclaim Q3a/b Both Accepted [DNT]"] = {
428684,
},
["Bolha de Ar"] = {
430239,
465541,
1306514,
1306516,
},
["A Máquina Chama"] = {
428704,
},
["[DNT]Create Mini-Boss Location"] = {
428705,
1226845,
1226846,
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
1270287,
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
428766,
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
["Suprimentos de Arqueologia"] = {
428790,
},
["Cancel Carrying Supplies [DNT]"] = {
428798,
},
["[DNT]Forge Cosmetic Missile"] = {
428800,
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
["Generic Hint"] = {
428821,
},
["Erupção Verdejante"] = {
428822,
428823,
428825,
},
["Dancing Dreamtalon Kits Summon 1 N[DNT]"] = {
428824,
},
["[DNT]Make the Kits Dance"] = {
428833,
},
["[DNT] Licking Salt"] = {
428835,
},
["[DNT] Superbloom Dome Area Trigger Visual"] = {
428862,
},
["Dancing Dreamtalon Kits Summon 1 N BUNNY"] = {
428867,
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
["Cosmetic - Holy Precast and Holy Flash Cast [DNT]"] = {
428945,
},
["Corda de Segurança com Defeito"] = {
428947,
},
["Florescer Vibrante"] = {
428948,
428949,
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
},
["Manopla Sombria"] = {
428965,
428966,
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
["Presença da Mudança"] = {
429015,
},
["Dispersão da Vela"] = {
429019,
},
["[DNT] Summon Mount Set [Dragonriding]"] = {
429022,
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
["[DNT] Void Zone - Creature Control - Spawn Spell"] = {
429111,
},
["Encerrar Cenário de Zona Mestre"] = {
429112,
},
["Vitalidade Infernal"] = {
429115,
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
},
["Salva de Fogo"] = {
1287790,
1287791,
},
["Velino Sapiente Concentrado"] = {
429239,
},
["Glifo do Camaleão Lunar"] = {
429140,
},
["[DNT] Update Phases on Aura Removed"] = {
429148,
},
["Set ImmuneNPC OFF"] = {
429161,
},
["Genuflexão"] = {
429175,
},
["Evocar Mascate Língua de Serpe"] = {
429181,
},
["[DNT] Blazing Soul"] = {
429185,
},
["[DNT] Normal Loot"] = {
429186,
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
["[DNT] Sound Smoketest Beam"] = {
429220,
},
["Escudo do Mestre-faz-tudo"] = {
429231,
429232,
},
["Ordem Irrestrita (Outra, Si)"] = {
429235,
},
["Gênese Primeva"] = {
429246,
},
["Found Special Rock [DNT]"] = {
429253,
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
429268,
429594,
429595,
},
["[DNT] Portal Active"] = {
429269,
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
["Roska Delivery Conversation [DNT]"] = {
429299,
},
["Portal para Drustvar"] = {
429302,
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
["Inspiração do Bosque"] = {
429402,
},
["[DNT] Defias Bandanas++"] = {
429403,
},
["Bumeracha"] = {
429411,
429413,
},
["Encantamentos Poderosos"] = {
429420,
},
["Percepção do Lobo Solitário"] = {
429424,
},
["Totem de Estouro de Terra"] = {
429427,
},
["Estouro de Terra"] = {
1263871,
},
["Not Used"] = {
455992,
},
["Infusão de Flores"] = {
429433,
429438,
429474,
},
["A busca por conhecimento!"] = {
429461,
},
["[DNT] Defias Bandanas Quest Activate"] = {
429463,
},
["[DNT] Any Quest Completed"] = {
429466,
},
["Punhalada do Pesadelo"] = {
429476,
},
["Gancho de Abóbora"] = {
429481,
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
["Chamado Lunar"] = {
1253852,
},
["Korgran walks back home"] = {
429527,
},
["[DNT] Gold Dust++"] = {
429534,
},
["[DNT] Love Letters++"] = {
429535,
},
["Engrenagem da Censura"] = {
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
},
["Totem de Bagata"] = {
429622,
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
["[DNT]Award Currency 500 Beetle"] = {
429665,
},
["[DNT] Loom Node"] = {
429669,
},
["Chama de Vela"] = {
429670,
429675,
429706,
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
1264581,
1271976,
1272295,
},
["[DNT] Void Zone Creature Init"] = {
429738,
},
["Remy"] = {
429739,
451914,
},
["Cristal Carregado"] = {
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
["Salva de Terra"] = {
429776,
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
["Blizzcon 2023 Footage Phase (DTM)"] = {
430143,
},
["[DNT]Lost Whelp 1 RP Line Aura"] = {
430144,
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
["[DNT] Phase Start Teleport"] = {
430187,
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
["Bubbles (DNT)"] = {
430235,
},
["[DNT] Create Box"] = {
430237,
},
["Purificação Zelosa"] = {
430249,
430270,
430545,
},
["Comandar o Caos"] = {
432914,
},
["Healed a Soldier [DNT]"] = {
430258,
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
431253,
},
["[DNT] ARTC - KAD"] = {
430505,
1248119,
},
["Mostrar a Luz"] = {
430509,
},
["Ragged Retch [DNT]"] = {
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
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
