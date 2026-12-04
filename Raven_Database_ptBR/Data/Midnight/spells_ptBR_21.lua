local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "ptBR" then return end

local spells = {
["Códice Corrosivo"] = {
1301269,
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
["Garras Ensanguentadas"] = {
1301286,
},
["Destilado de Jan'alai"] = {
1301289,
1301300,
1301324,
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
["Cobras"] = {
1301312,
1301368,
1301369,
1301370,
1301372,
1304263,
1304265,
1304266,
},
["Abraço do Rei"] = {
1301314,
1301356,
1301357,
1301358,
1301359,
},
["Príncipe Malévolo"] = {
1301316,
1301352,
1313396,
},
["Devorador de Luz"] = {
1301317,
1301333,
1301334,
1301336,
},
["Espreitadores da Noite"] = {
1301318,
},
["Espreitador da Noite"] = {
1301319,
1301381,
},
["Jaula de Fogo"] = {
1301332,
1301349,
1301371,
},
["Chamar Arvorana"] = {
1301337,
1301338,
1301339,
},
["Rachar em Dois"] = {
1301350,
1301353,
},
["Égide Amani"] = {
1301376,
1301380,
1301394,
},
["[DNT] Free Miniboss"] = {
1301377,
},
["[DNT] Cheat Death"] = {
1301382,
},
["Talhasa Aqir"] = {
1301393,
},
["[DNT] Bumper Blocker"] = {
1301399,
},
["Extirpar Maldição"] = {
1301408,
1301412,
},
["Parte-ossos"] = {
1301413,
1301416,
1301507,
1301508,
1301509,
},
["Ardendo em Chamas"] = {
1301417,
},
["Ravenous Doomscale Cosmetic Spawn"] = {
1301472,
},
["[DNT] Large Rock Interact [3]"] = {
1301473,
},
["Batata Quente"] = {
1301477,
},
["Depósitos Amaldiçoados"] = {
1301480,
},
["Espíritos Turbilhantes"] = {
1301485,
1301487,
},
["Prata Brilhante Amaldiçoada"] = {
1301486,
},
["Ídolo de Ula'tek"] = {
1301489,
},
["Cobre Refulgente Amaldiçoado"] = {
1301492,
},
["Estanho Umbrático Amaldiçoado"] = {
1301494,
},
["Sobrecarga de Depósitos Amaldiçoados"] = {
1301495,
},
["Toxigênese"] = {
1301497,
1301498,
1301499,
},
["[DNT] Spawn Ignedus"] = {
1301502,
},
["Metamorfose Sombria"] = {
1301520,
1301521,
1301522,
1301523,
1301568,
1301570,
1301589,
1301602,
1301605,
1301608,
1329562,
1329570,
},
["12.1 Delves - Ethereals02 - V04 - Waygate: Spawn [FX]"] = {
1301543,
},
["[DNT] Corruption Aura"] = {
1301553,
},
["Seta de Veneno Empoçante"] = {
1301564,
1301595,
1302140,
},
["Dentes Soltos"] = {
1301586,
},
["Iniciar Ritual Horripilante"] = {
1301596,
1301597,
},
["12.1 Curse Surge - Ritual Pole 3 Active - 2. Aura"] = {
1301610,
},
["Coletar Ninho de Ave Aconchegante"] = {
1301617,
},
["Estilhaços Ígneos"] = {
1301619,
},
["Plantas Amaldiçoadas"] = {
1301643,
},
["Folhargêntea Amaldiçoada"] = {
1301647,
},
["Raizeroth Amaldiçoada"] = {
1301649,
},
["Lírio de Mana Amaldiçoado"] = {
1301651,
},
["Sanguispinho Amaldiçoado"] = {
1301654,
},
["Floração da Tranquilidade Amaldiçoada"] = {
1301655,
},
["Sobrecarga de Planta Amaldiçoada"] = {
1301657,
},
["[DNT] Pathway Rock Bumper FX"] = {
1301660,
},
["Goleiro"] = {
1301666,
1301671,
1301687,
},
["Colher Sangue"] = {
1301686,
1301689,
},
["Coletar Incubadora de Falcodragos de Luaprata"] = {
1301691,
},
["Coletar Jaula de Mascote de Cerro Oeste"] = {
1301698,
},
["Coletar Jaula de Mascote da Encruzilhada"] = {
1301700,
},
["Coletar Jaula de Mascote Rudimentar"] = {
1301704,
},
["Coletar Aquário de Breanni"] = {
1301723,
},
["Coletar Vitória-régia Floraluz Aconchegante"] = {
1301725,
},
["Coletar Pedestal de Companheiro Leal"] = {
1301730,
},
["Palavra Bendita"] = {
1301732,
1301739,
},
["Olhos Aéreos"] = {
1301740,
},
["Evitar Atordoamento por Ataque Automático"] = {
1301772,
},
["Cinzas Umbráticas"] = {
1301775,
},
["Plataforma C Destruída"] = {
1301795,
1311126,
},
["Plataforma B Destruída"] = {
1301796,
1311124,
},
["Plataforma D Destruída"] = {
1301797,
1311127,
},
["Plataforma E Destruída"] = {
1301798,
1311129,
},
["Estouro Acidífero"] = {
1301800,
},
["[DNT] Spawn Health Pickup - 3"] = {
1301801,
},
["Defesa do Coração"] = {
1301816,
1301820,
1317688,
},
["Corujulfo Asa de Sarça"] = {
1301817,
},
["12.1 Curse Surge - Ritual Pole 3 Active - 1. Area Trigger Create"] = {
1301819,
},
["12.1 Curse Surge - Ritual Pole 2 Active - 1. Area Trigger Create"] = {
1301822,
},
["12.1 Curse Surge - Ritual Pole 2 Active - 2. Aura"] = {
1301825,
},
["12.1 Curse Surge - Ritual Pole 1 Active - 1. Area Trigger Create"] = {
1301826,
},
["12.1 Curse Surge - Ritual Pole 1 Active - 2. Aura"] = {
1301827,
},
["Cauda Líquida"] = {
1301829,
},
["Salva de Virotes de Luz"] = {
1301834,
},
["Finalização Ofídica"] = {
1301835,
},
["Rugido do Campeão"] = {
1301848,
},
["Aprender Livro"] = {
1301850,
},
["Machado Sedento de Sangue"] = {
1301851,
1301964,
},
["Laceração Espiritual"] = {
1301863,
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
["Resgate de Ajudante"] = {
1301889,
1323513,
},
["[DNT] Recently Dreadmarched Aura"] = {
1301895,
},
["Recuperar Corrupção"] = {
1301908,
},
["[DNT] Spawn Uncontained Corruption"] = {
1301924,
},
["Familiar Enfeitiçado"] = {
1301935,
},
["[DNT] Grant Corruption Reward - Hack"] = {
1301936,
},
["Coletar Urna Escamoderme Embrulhada"] = {
1301939,
},
["Coletar Urna Cicatroz Rachada"] = {
1301942,
},
["Coletar Urna Presapus Encantada"] = {
1301944,
},
["Exit Object - Return to Ghost Vehicle [DNT]"] = {
1301960,
},
["Peçonha Presaveloz"] = {
1301971,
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
["Peçonha Presarrábica"] = {
1301984,
},
["[DND] Pet Mount"] = {
1301992,
1302002,
},
["Peçonha Avassaladora"] = {
1301995,
},
["Coletar Cavalete de Armas Cicatroz"] = {
1302004,
},
["Familiar do Arquimago"] = {
1302008,
},
["[DNT] Mephitic Cloud"] = {
1302016,
},
["Abstinência de Peçonha"] = {
1302018,
1302078,
},
["Esmagamento de Alma"] = {
1302028,
},
["Venham, Amani!"] = {
1302036,
},
["Gerar Nodos"] = {
1302041,
},
["Test Thisalee And Zen'Tabra Scene (DNT)"] = {
1302044,
},
["Regurgitação Sangrenta"] = {
1302047,
},
["Agarrão Espiritual"] = {
1302052,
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
["Chutando..."] = {
1302080,
},
["Espírito Errante"] = {
1302081,
},
["Gatorramas"] = {
1302084,
},
["Gat'Thuzad"] = {
1302088,
},
["Vehicle Casts: Wandering Spirit [DNT]"] = {
1302090,
1311125,
1311133,
},
["Miaukahen"] = {
1302094,
},
["Amiaubisath"] = {
1302095,
},
["[DNT] Phase Shift - Val - Ch3 Q03"] = {
1302097,
},
["Croc!"] = {
1302099,
},
["Coletar Relicário Serpentino Selado"] = {
1302103,
},
["|cnIQ4:Núcleo Caótico Nebuloso|h|R"] = {
1302116,
},
["Reação Visceral"] = {
1302117,
},
["[DNT] Check Totals"] = {
1302125,
},
["[DNT] Cleanse Corruption"] = {
1302126,
},
["Arisco!"] = {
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
["Lanches!"] = {
1302149,
1302150,
1302159,
1302163,
},
["Bagata Latente"] = {
1302152,
1302153,
1311964,
1311979,
1311980,
1311981,
1311982,
},
["Hash'ey, Vazei"] = {
1302155,
1302156,
1305610,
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
["12.1 Delves - Ethereals02 - V04 - Ula'tek Poison Pool, Summoned, Electrified: Spawn [FX]"] = {
1302188,
},
["Vela de Bagata"] = {
1302216,
},
["Bálsamo de Moscas"] = {
1302221,
},
["Colocar Isca de Hidra"] = {
1302234,
},
["Key to the Arcantina - KM Test [DNT]"] = {
1302235,
},
["Rezando"] = {
1302243,
},
["Fólio do Omnium"] = {
1302265,
},
["Arauto Mortal"] = {
1302277,
},
["Pico do Tormento"] = {
1302287,
1302289,
},
["Drenar os Fracos"] = {
1302291,
1302292,
1302296,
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
["Tececaos"] = {
1302333,
1302334,
1302335,
1302336,
},
["Atenção, atenção!"] = {
1302370,
},
["[DNT] Club Promoted"] = {
1302373,
},
["[DNT] Remove Auras from Vehicle"] = {
1302377,
},
["Visite a Taberna Debaixo d'Água!"] = {
1302395,
1302396,
},
["Generic - Kneel (Dismount, breaks on movement/combat/damage, Channeled) [DNT]"] = {
1302483,
},
["Tudo Flutua"] = {
1302494,
},
["Mistura Espumante"] = {
1302499,
},
["Vínculo de Ula'tek"] = {
1302504,
1302505,
1302516,
1303189,
1303347,
1303440,
},
["Relato de Valira"] = {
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
["Escuridão Etérea"] = {
1302519,
},
["Proteção de Onda de Espuma Pestilenta"] = {
1302520,
},
["[DNT] Corruption Stacks Hack Aura"] = {
1302523,
},
["12.1 Delves - HexTrolls01 - V04 - Rune, Intro: Interact [no cast]"] = {
1302531,
},
["Ganhar Corrupção"] = {
1302546,
},
["<DNT> 100"] = {
1302575,
},
["Muco Virulento"] = {
1302577,
1302686,
1303473,
},
["<DNT> 200"] = {
1302579,
},
["Veneno Amaldiçoado"] = {
1302580,
1302758,
1302763,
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
["Gêiser de Miasma"] = {
1302600,
1302831,
1302840,
1302844,
1302845,
1303476,
},
["Peste da Corrosão"] = {
1302602,
1302776,
1303475,
},
["Investida Torpe"] = {
1302616,
1302618,
1302619,
},
["Bênção de Ula'tek"] = {
1302646,
},
["Sair da História"] = {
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
["Infusão Peçonhenta"] = {
1302689,
1302693,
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
["Fogo de Raiva"] = {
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
["Armadilhas Pútridas"] = {
1302794,
1302795,
1302796,
1302802,
},
["Corrente Fulgurante"] = {
1302804,
1302805,
},
["Patada Peçonhenta"] = {
1302813,
},
["Isca para Cabeça-de-cobra-de-Ula'tek"] = {
1302819,
1302820,
},
["12.1 Delves - HexTrolls01 - V04 - Spellstorm Rift: FX"] = {
1302821,
},
["Bloqueio de Loa"] = {
1302823,
},
["Estouro Corruptivo"] = {
1302826,
1314158,
},
["[DNT] Visible"] = {
1302830,
},
["[DNT]Fire Venom Orbs"] = {
1302839,
},
["Queimadura Tóxica"] = {
1302842,
1312262,
},
["[DNT] Apply Small Magnet"] = {
1302851,
},
["Chaga Purulenta"] = {
1302856,
1302865,
1302867,
},
["Bloqueio de Loa: Halazzi"] = {
1302860,
},
["Bloqueio de Loa: Akil'zon"] = {
1302861,
},
["Bloqueio de Loa: Jan'alai"] = {
1302862,
},
["Bloqueio de Loa: Nalorakk"] = {
1302863,
},
["Ruptura Transfixante"] = {
1302872,
},
["Anda, Mula!"] = {
1302879,
},
["Rugido Peçonhento"] = {
1302884,
1302914,
1302917,
},
["Acendendo Braseiro"] = {
1302887,
},
["[DNT] Impotus Cage Despawn"] = {
1302889,
},
["Coletar Tenda Tortollana Tradicional"] = {
1302899,
},
["Coletar Estojo de Pergaminho Tortollano Envelhecido"] = {
1302901,
},
["Coletar Placa Tortollana Azul"] = {
1302903,
},
["Coletar Pilha de Algas Amareladas"] = {
1302905,
},
["Coletar Cavalete de Peixe Rústico"] = {
1302907,
},
["Coletar Alga Amarelada Pendurada"] = {
1302909,
},
["[DNT] Swap Brazier Model to On"] = {
1302912,
},
["Acendendo o Braseiro de Jan'alai"] = {
1302928,
1308381,
},
["Baluarte Refulgente"] = {
1302952,
},
["Contar Ovos Grandes Destruídos"] = {
1302954,
},
["Enrolho"] = {
1302965,
},
["<DNT> - In warning trigger"] = {
1302967,
},
["Ordenhar Peçonha"] = {
1302969,
1302981,
1302984,
},
["Cusparada Virulenta"] = {
1302971,
1302972,
1302979,
1302982,
1307408,
1307409,
1307410,
1311997,
1311998,
1311999,
1315298,
},
["josh test"] = {
1302975,
},
["[DNT] Curse of the Isle - Cancel"] = {
1302977,
},
["Presa: Maldição da Ilha"] = {
1302988,
},
["[DNT] Cosmetic - Eat Meat"] = {
1303025,
},
["Partilhar"] = {
1303032,
},
["Push Loot - Treasure Picker [DNT]"] = {
1303035,
},
["[DNT] Dead Civilians"] = {
1303038,
},
["Salto de Caça"] = {
1303039,
1303155,
1310473,
1314883,
1314884,
1314885,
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
["Peçonheira"] = {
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
["Lâmina Amaldiçoada de Jaktu"] = {
1303056,
},
["Maldição de Jaktu"] = {
1303058,
},
["[DNT]Emerge"] = {
1303064,
},
["[DNT]Writhe Ready"] = {
1303068,
},
["[DNT] Generic - Cosmic - Void Cosmic Shield"] = {
1303073,
1303074,
},
["The Imposter: Skip Stealth Gauntlet 02 [DNT]"] = {
1303076,
},
["Vínculo Agitado"] = {
1303955,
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
["Evocar Ula'tek Lateral"] = {
1303096,
1303099,
1303100,
},
["Esmagamento Aéreo"] = {
1303101,
1303105,
1303108,
1303111,
1303115,
1303120,
},
["Bênção da Ilha"] = {
1303107,
},
["Desaparecimento de Flancos de Ula'tek"] = {
1303112,
1303123,
},
["[DNT]Pedestal Stalker Highlight Left"] = {
1303127,
},
["Ativando Classe"] = {
1303137,
},
["[DNT]Pedestal Stalker Highlight Right"] = {
1303139,
},
["Stage 02 Ula'tek Rises"] = {
1303143,
},
["Contrato: Forças de Zul'jarra"] = {
1303144,
1303146,
1303151,
},
["[DNT]Sarcophagus Checker"] = {
1303147,
},
["Sumir!"] = {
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
["Resplendor Divino"] = {
1303168,
1303169,
1303188,
1313963,
1314098,
1314099,
},
["Runa Vantus: Nek'zali, a Enrosca-almas"] = {
1303172,
1303180,
},
["Runa Vantus: Sentinelas Sepultadas"] = {
1303173,
1303181,
},
["Runa Vantus: Exploradores Tortollanos"] = {
1303174,
1303182,
},
["Runa Vantus: Vashnik"] = {
1303175,
1303183,
},
["Runa Vantus: Sszorak"] = {
1303176,
1303184,
},
["Runa Vantus: Vexhul e Ithraz"] = {
1303177,
1303185,
},
["Runa Vantus: Zul'jan"] = {
1303178,
1303186,
},
["Runa Vantus: Ula'tek"] = {
1303179,
1303187,
},
["Procure o Peregrino na Praia!"] = {
1303203,
1303206,
},
["Oferenda Ardente"] = {
1303221,
1303225,
},
["Lucas Test Gateway"] = {
1303231,
},
["Sufocação"] = {
1303257,
},
["Oferenda Misteriosa"] = {
1303259,
},
["Destruição Dourada"] = {
1303267,
1303268,
1303283,
1303288,
},
["[DNT] Time Remaining"] = {
1303277,
},
["O Caminho da Serpente"] = {
1303279,
},
["[DNT] Timer Removal"] = {
1303281,
},
["Fluxo Célere"] = {
1303284,
},
["Névoas Obscurantes"] = {
1303285,
},
["KC: Espólios"] = {
1303287,
},
["Máscara Amani Antiga"] = {
1303320,
},
["Ofidiogênese"] = {
1303330,
1311499,
1311500,
},
["Rachacaveira"] = {
1303337,
1303342,
},
["Venomborne Boss Despawn [DNT]"] = {
1303341,
},
["[DNT] Cosmetic - Fishing"] = {
1303343,
},
["Cosmético de Prisão de Alma"] = {
1303349,
},
["[DNT] Clear Buffs"] = {
1303352,
},
["Coletar Espada de Brinquedo de Arathor"] = {
1303363,
},
["Coletar Velas Pendentes de Kobold"] = {
1303370,
},
["Ouro Calcinante"] = {
1303372,
1303374,
},
["Cuspir Peçonha"] = {
1303375,
1303376,
},
["Baluarte Espinhado"] = {
1303378,
1307346,
1307363,
1307538,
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
["Recorde Pessoal"] = {
1303395,
},
["Egg Destroyed Cosmetic"] = {
1303398,
},
["Janela de Construção: Banquetes"] = {
1303404,
},
["Cornucópia Amani Substancial"] = {
1303407,
},
["Coleta dos Loas Substancial"] = {
1303408,
},
["Banquete de Conhecimento Substancial"] = {
1303409,
},
["Defeito: Enfraquecida"] = {
1303410,
},
["Cabeça Líquida"] = {
1303413,
1311817,
},
["Aguilhão Petrificante"] = {
1303414,
1303415,
1303416,
1305162,
1305163,
},
["De Volta ao Começo"] = {
1303438,
},
["Fogo de Acampamento Aconchegante"] = {
1303439,
},
["Talho de Peçonha"] = {
1303443,
1308546,
},
["Poça de Peçonha"] = {
1303448,
1303450,
1316768,
},
["Estilhaços de Peçonha"] = {
1303452,
1303453,
1303454,
},
["[DNT] Invisible Corruption Source - Spawn"] = {
1303462,
},
["[DNT] Test Transfer 01"] = {
1303463,
},
["[DNT] Test Transfer 02"] = {
1303464,
},
["[DNT] Test Transfer 03"] = {
1303465,
},
["[DNT] Invisible Corruption Source - Spread"] = {
1303466,
},
["Rancor Sanguíneo"] = {
1303479,
},
["Bile Carmesim"] = {
1303483,
},
["Pisada Cáustica"] = {
1303486,
},
["Atuação Vergonhosa"] = {
1303494,
},
["Punhalada Brutal"] = {
1303496,
},
["Gerar Painéis"] = {
1303524,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower to Stake, Double Beam"] = {
1303527,
},
["Perturbação de Essência"] = {
1303535,
},
["Imune a Repulsão"] = {
1303536,
},
["Cogumelos Elásticos"] = {
1303546,
},
["Portal de Veneno"] = {
1303547,
},
["Lâminas Cambiantes"] = {
1303548,
},
["Aerosporos"] = {
1303550,
},
["Revestimento de Ula'tek"] = {
1303581,
1303582,
},
["Pele Descartada"] = {
1303586,
1303601,
1303611,
1306480,
},
["Tiro de Arpão da Forja da Luz"] = {
1303597,
},
["Rede de Translocadores da Manaforja"] = {
1303600,
},
["Pontes do Portal"] = {
1303602,
},
["Salta-fissuras"] = {
1303604,
},
["Artigos de Tecnomante"] = {
1303605,
},
["Indumentária: Armadura Polida do Rapinador"] = {
1303606,
},
["Indumentária: Armadura Rústica do Rapinador"] = {
1303607,
},
["Indumentária: Armadura Elegante do Rapinador"] = {
1303608,
},
["Indumentária: Armadura Refinada do Rapinador"] = {
1303609,
},
["Útero Tóxico"] = {
1303620,
1310718,
1310719,
1310736,
1310737,
1310738,
1311881,
},
["[DNT] Maintain Summon: Pamphlet Vehicle"] = {
1303628,
1303629,
},
["Os Melhores dos Salobros"] = {
1303630,
},
["Coletar Tampo de Caixote de Luaprata Resistente"] = {
1303636,
},
["Coletar Candelabro Sin'dorei Misterioso"] = {
1303639,
},
["Coletar Bússola de Luaprata Dourada"] = {
1303642,
},
["Coletar Caixote de Luaprata Resistente"] = {
1303645,
},
["Coletar Jarro Sin'dorei Talhado em Pedra"] = {
1303654,
},
["Coletar Algibeira Sin'dorei Adornada"] = {
1303657,
},
["Coletar Escudo Decorativo do Cavaleiro Sangrento"] = {
1303660,
},
["Coletar Armadilha de Rede com Ganchos"] = {
1303663,
},
["Ovo Crescendo e Brilhando"] = {
1303668,
},
["Venomous Birthling Cosmetic"] = {
1303675,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Stake to Boss, Double Beam"] = {
1303718,
},
["Peixe de Três Olhos"] = {
1303722,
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
["Carregar Lanças"] = {
1303818,
},
["[DNT] Fire Beam Channel"] = {
1303825,
},
["Segurar Faca de Entalhar"] = {
1303828,
},
["Jogar Terra para o Alto"] = {
1303831,
},
["[DNT] Blood Elf Painting"] = {
1303844,
},
["Esfregando Chão (c/ Escova e Bolhas) (Elfo)"] = {
1303850,
},
["[DNT] Frozen Anim Book Read, top only"] = {
1303855,
},
["[DNT] Void Cosmic Shield"] = {
1303888,
},
["[DNT] Lamenting Spirit Phasing"] = {
1303919,
},
["Esfera de Sombra"] = {
1303935,
},
["Sombreador Azul"] = {
1303937,
},
["[DNT] Ghostly Shader"] = {
1303949,
},
["Urro Animalesco"] = {
1303951,
},
["Sombreador Arcano"] = {
1303969,
},
["[DNT] Green Shader"] = {
1303970,
},
["Flag Fishing Daily Blocker [DNT"] = {
1303993,
},
["Tornado de Peçonha"] = {
1303995,
},
["Flag Fishing Daily Blocker + Clear All Quests [DNT]"] = {
1304011,
},
["Necroguarda"] = {
1304028,
1304030,
},
["Regeneração Espectral"] = {
1304033,
1304498,
1311082,
1315264,
},
["Aguilhoar Mente"] = {
1304035,
1304040,
},
["Horrores Inomináveis"] = {
1304044,
1304045,
},
["Medo Avassalador"] = {
1304046,
1304047,
1308669,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Stake: Energized FX"] = {
1304074,
},
["Grasnador Movido a Corda Clássico"] = {
1304105,
},
["Grasnador Movido a Corda Aquático"] = {
1304106,
},
["Pool Visual Aura"] = {
1304115,
},
["[DNT] Sit + Eat Fish"] = {
1304128,
},
["Refletir Escudo"] = {
1304135,
},
["Canal de Luz"] = {
1304211,
},
["[DNT] Keep Players In Combat"] = {
1304214,
},
["[dnt] gardener loop - spade dig"] = {
1304218,
},
["Arsenal: Armamentos Perdidos do Rapinante"] = {
1304280,
},
["[DNT] Grid Test Spell"] = {
1304283,
},
["Coletar Caixão do Atendente Real"] = {
1304312,
},
["Aura Visual do Tumor Maligno"] = {
1304329,
},
["Guincho Nocivo"] = {
1304373,
1304374,
},
["Repúdio Exangue"] = {
1304378,
},
["Teste de Transição de Fase Intervalo 01 -> Estágio 02"] = {
1304385,
},
["Arsenal: Armamentos Perdidos do Rapinador"] = {
1304394,
},
["Malignidade"] = {
1304459,
1311537,
1311539,
1311540,
1312662,
},
["Presa Pestífera Atrativa"] = {
1304469,
},
["[DNT] Reset Totem Interacts Worldstate"] = {
1304476,
},
["Tortollan Eating Fish [DNT]"] = {
1304482,
},
["[DNT]Serpent Ward Aura"] = {
1304486,
},
["[DNT]Blood Beam"] = {
1304501,
},
["Voltar-se para Jogador Aleatório"] = {
1304503,
},
["Floração Iminente"] = {
1304543,
1304544,
1304545,
},
["Folhas de Lâmina"] = {
1304556,
1304557,
1323027,
},
["Remanente de Enrosca-almas"] = {
1304581,
},
["Gerar Blocos"] = {
1304621,
1306001,
1307026,
},
["12.1 Delves - Ethereals02 - V04 - Boss: Step Begin"] = {
1304631,
},
["Coagulando"] = {
1304656,
},
["Pérola Cerúlea"] = {
1304657,
},
["Pérola Pecaminosa"] = {
1304663,
},
["Pérola Âmbar"] = {
1304665,
},
["Pérola Pragatada"] = {
1304667,
},
["Pérola Empesteada"] = {
1304670,
},
["Retículo Corrosivo"] = {
1304693,
},
["Coletar Efígie com Escamas do Rapinador"] = {
1304700,
},
["Coletar Efígie com Presas do Rapinador"] = {
1304706,
},
["Coletar Busto com Presas do Rapinador"] = {
1304708,
},
["Coletar Efígie do Terror do Rapinador"] = {
1304711,
},
["Coletar Busto com Escamas do Rapinador"] = {
1304713,
},
["Coletar Busto do Terror do Rapinador"] = {
1304715,
},
["Leave Vehicle - Teleport - Cancel Aura [DNT]"] = {
1304728,
1318543,
},
["[DNT] Ancient Foe Slain"] = {
1304739,
},
["Urn Vehicle Visuals [DNT"] = {
1304742,
},
["Bibelô Sinistro"] = {
1304752,
},
["Chamar Peixe de Três Olhos"] = {
1304786,
},
["Side 01"] = {
1304825,
1317236,
},
["Side 02"] = {
1304827,
},
["Pisada Infiltrante"] = {
1304836,
1304838,
1304839,
},
["Arena Espectral"] = {
1304852,
1306600,
},
["AI Brains - Attack 1H Breakable (DNT)"] = {
1304855,
},
["Gladiadores espectrais"] = {
1304856,
},
["Submergir Hash'ey"] = {
1304891,
},
["Bruma Totêmica"] = {
1304894,
},
["Emergir Hash'ey"] = {
1304896,
},
["Invisibilidade Hash'ey"] = {
1304904,
},
["Possuir Urna"] = {
1304919,
},
["Follow Leaf Trail (DNT)"] = {
1304958,
},
["Espírito Corroído"] = {
1305004,
1310494,
},
["Canalizando Corrosão"] = {
1305026,
},
["[DNT] Miniboss Door Locked FX"] = {
1305060,
},
["[DNT] Miniboss Door Unlocked FX"] = {
1305062,
},
["Veneno Arremessado"] = {
1305066,
1305067,
1305068,
1307347,
1307364,
1307365,
},
["Convocar a Corte das Fadas"] = {
1305069,
1305073,
1307605,
1307606,
1307607,
1307608,
1307609,
1307610,
},
["Salvaguarda Espiritual"] = {
1305071,
},
["Cardo"] = {
1305074,
1308709,
1308710,
1308712,
},
["Ventos Espectrais"] = {
1305075,
},
["Fogo Feério"] = {
1305076,
1305078,
1305079,
1329030,
},
["Despertar da Rainha"] = {
1305082,
},
["Prolemestre"] = {
1305084,
},
["Irmã da Vinha"] = {
1305088,
1305089,
1307627,
1307628,
1307629,
},
["Percurso das Câmaras"] = {
1305107,
},
["Chamado do Visgo"] = {
1305120,
1305121,
1305124,
},
["Estrela Dourada Fixável"] = {
1305146,
},
["Radiante de Orgulho"] = {
1305147,
},
["R0CKY pra Viagem"] = {
1305148,
},
["Salobro"] = {
1305160,
},
["Bênção Enrolada"] = {
1305165,
1305166,
},
["Prof Gear Venom Bonus (DNT)"] = {
1305168,
},
["Escamátema Pálida"] = {
1305199,
},
["Camufolha Abrasado com Crista"] = {
1305204,
},
["Camufolha Azul-turquesa com Crista"] = {
1305206,
},
["Camufolha Verdejante com Crista"] = {
1305207,
},
["Camufolha Violeta com Crista"] = {
1305209,
},
["Golpes Forjados em Terra"] = {
1305215,
1305217,
},
["Inspiração Amani"] = {
1305218,
},
["Indumentária: Vestuário do Assassino Corvoforte"] = {
1305221,
},
["Golpes Tectônicos"] = {
1305223,
},
["Embrulhador de Estômago"] = {
1305224,
1305354,
1305378,
1305380,
},
["Golpe Tectônico"] = {
1305225,
},
["Indumentária: Vestuário do Assassino Sombrespinho"] = {
1305229,
},
["Poder Divino"] = {
1305230,
},
["Indumentária: Vestuário do Assassino Dentessangue"] = {
1305231,
},
["Indumentária: Vestuário do Assassino do Brilho Lunar"] = {
1305232,
},
["Indumentária: Armadura de Cavaleiro da Morte do Gladiador Peçonhento de Elite"] = {
1305235,
},
["Indumentária: Armadura de Caçador de Demônios do Gladiador Peçonhento de Elite"] = {
1305236,
},
["Indumentária: Armadura de Druida do Gladiador Peçonhento de Elite"] = {
1305237,
},
["Indumentária: Armadura de Conjurante do Gladiador Peçonhento de Elite"] = {
1305238,
},
["Indumentária: Armadura de Caçador do Gladiador Peçonhento de Elite"] = {
1305239,
},
["Indumentária: Armadura de Mago do Gladiador Peçonhento de Elite"] = {
1305240,
},
["Indumentária: Armadura de Monge do Gladiador Peçonhento de Elite"] = {
1305241,
},
["Indumentária: Armadura de Paladino do Gladiador Peçonhento de Elite"] = {
1305242,
},
["Indumentária: Armadura de Sacerdote do Gladiador Peçonhento de Elite"] = {
1305243,
},
["Indumentária: Armadura de Ladino do Gladiador Peçonhento de Elite"] = {
1305244,
},
["Indumentária: Armadura de Xamã do Gladiador Peçonhento de Elite"] = {
1305245,
},
["Indumentária: Armadura de Bruxo do Gladiador Peçonhento de Elite"] = {
1305246,
},
["Indumentária: Armadura de Guerreiro do Gladiador Peçonhento de Elite"] = {
1305247,
},
["Arsenal: Armas do Gladiador Peçonhento de Elite"] = {
1305248,
},
["Indumentária: Armadura de Tecido do Escaramuçador Peçonhento"] = {
1305249,
},
["Indumentária: Armadura de Couro do Escaramuçador Peçonhento"] = {
1305250,
},
["Indumentária: Armadura de Malha do Escaramuçador Peçonhento"] = {
1305251,
},
["Indumentária: Armadura de Placa do Escaramuçador Peçonhento"] = {
1305252,
},
["Arsenal: Armas do Aspirante Peçonhento"] = {
1305253,
},
["Indumentária: Armadura de Cavaleiro da Morte do Gladiador Peçonhento"] = {
1305254,
},
["Indumentária: Armadura de Caçador de Demônios do Gladiador Peçonhento"] = {
1305255,
},
["Indumentária: Armadura de Druida do Gladiador Peçonhento"] = {
1305256,
},
["Indumentária: Armadura de Conjurante do Gladiador Peçonhento"] = {
1305257,
},
["Indumentária: Armadura de Caçador do Gladiador Peçonhento"] = {
1305258,
},
["Indumentária: Armadura de Mago do Gladiador Peçonhento"] = {
1305259,
},
["Indumentária: Armadura de Monge do Gladiador Peçonhento"] = {
1305260,
},
["Indumentária: Armadura de Paladino do Gladiador Peçonhento"] = {
1305261,
},
["Indumentária: Armadura de Sacerdote do Gladiador Peçonhento"] = {
1305262,
},
["Indumentária: Armadura de Ladino do Gladiador Peçonhento"] = {
1305263,
},
["Indumentária: Armadura de Xamã do Gladiador Peçonhento"] = {
1305264,
},
["Indumentária: Armadura de Bruxo do Gladiador Peçonhento"] = {
1305265,
},
["Indumentária: Armadura de Guerreiro do Gladiador Peçonhento"] = {
1305266,
},
["Arsenal: Armas do Gladiador Peçonhento"] = {
1305267,
},
["Indumentária: Armadura de Tecido do Fomentador da Guerra Peçonhento"] = {
1305268,
},
["Indumentária: Armadura de Couro do Fomentador da Guerra Peçonhento"] = {
1305269,
},
["Indumentária: Armadura de Malha do Fomentador da Guerra Peçonhento"] = {
1305270,
},
["Indumentária: Armadura de Placa do Fomentador da Guerra Peçonhento"] = {
1305271,
},
["Arsenal: Armas do Fomentador da Guerra Peçonhento"] = {
1305272,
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
["Dádiva da Peçonha"] = {
1305348,
},
["12.1 Delves - TwilightsBlade02 - V02 - Crypt Door: Spawn [FX]"] = {
1305349,
},
["Diligência da Presa Anímica"] = {
1305360,
},
["Peçonha da Presa Anímica"] = {
1305361,
},
["Peçonha Detestável"] = {
1305367,
1305368,
},
["Alvo 02 de Crianças Arathi"] = {
1305370,
},
["[DNT]Pedestal Stalker Highlight Intro"] = {
1305373,
},
["Devorar Pedaço"] = {
1305374,
},
["Força Devorada"] = {
1305376,
},
["Tempestade Corrosiva"] = {
1305382,
1305383,
1305384,
1305385,
1305386,
1305387,
1305404,
1305407,
},
["Solapando"] = {
1305390,
1305393,
1313472,
},
["Rasgo Necrótico"] = {
1305391,
},
["Coletar Braseiro do Crepúsculo"] = {
1305401,
},
["[DNT]Poison Tornado"] = {
1305406,
},
["Coletar Lanterna Pendente do Malte do Trovão"] = {
1305414,
},
["[DNT] Create Grant Vine Grip Trigger"] = {
1305423,
},
["Graça Luminosa"] = {
1305428,
},
["Banir a Escuridão"] = {
1305429,
1305430,
},
["Coletar Caneco Dracthyr Purificado"] = {
1305431,
},
["Coletar Taça Goblínica Purificada"] = {
1305436,
},
["Ritmo Envenenado"] = {
1305440,
},
["Transporte Aéreo Espiritasa"] = {
1305613,
},
["Ativação de Morte Oculta"] = {
1305626,
},
["[DNT] Horizontal Jump Charge Vis"] = {
1305632,
},
["[DNT] Vertical Jump Charge Vis"] = {
1305636,
1305676,
},
["Grito Angustiado"] = {
1305650,
},
["[DNT]Defeated Marker"] = {
1305652,
},
["Chamar Assistentes"] = {
1305655,
1305716,
},
["Vesículas de Peçonha Instável"] = {
1305678,
1305710,
1305714,
1305717,
1305720,
},
["Destruição Cosmética"] = {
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
["Teleporte de Ajuda de Berserker V2"] = {
1305707,
},
["Coleção: Máscara Mogu"] = {
1305708,
},
["Contorção Desesperada"] = {
1305709,
},
["Marca do Titã Sombrio"] = {
1305711,
},
["Coleção: Máscara de Bruxa"] = {
1305719,
},
["Angústia Errática"] = {
1305727,
},
["Coleção: Máscara Tol'vírica"] = {
1305740,
},
["Plaquetas Venenosas"] = {
1305741,
1305744,
},
["Coleção: Máscara de Abominação"] = {
1305743,
},
["Coleção: Máscara de Sha"] = {
1305746,
},
["Coleção: Máscara de Arvoroso"] = {
1305747,
},
["[DNT] Squirrel Charge"] = {
1305750,
1305751,
1305760,
},
["Indumentária: Panóplia do Pisa-piras"] = {
1305755,
},
["Indumentária: Arnês do Espreitador das Brumas"] = {
1305756,
},
["Indumentária: Equipamento de Batalha do Cavaleiro da Tempestade"] = {
1305757,
},
["Indumentária: Plastrão do Portador do Juramento"] = {
1305758,
},
["Arsenal: Armamento Amani"] = {
1305759,
},
["Proteção dos Desenrolados"] = {
1305773,
1305830,
1305837,
1305838,
},
["[DNT] Carry Squirrel Aura"] = {
1305780,
1305807,
},
["Restituir Estilhaço de Alma"] = {
1305798,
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
["Descenso Sangrento"] = {
1305821,
1305822,
1305825,
},
["Doomscale Spawned Fail Stage 02"] = {
1305823,
},
["Seta Coagulante"] = {
1305826,
1305832,
1305833,
1307614,
},
["Pisada de Cobra"] = {
1305851,
1305852,
},
["Malignidade Umbrática"] = {
1305853,
},
["Malignidade Explosiva"] = {
1305854,
},
["Expurgo Volátil"] = {
1305877,
1305878,
1306086,
1308464,
1312967,
1316355,
1316356,
1316357,
},
["Coletar Incubadora de Ovos Sibilantes"] = {
1305879,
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
["Sussurros do Outro Lado"] = {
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
["Cria Sedenta por Sangue"] = {
1305933,
},
["[DNT] Large Rock Interact [2]"] = {
1305935,
},
["Turbilhão Sombrio"] = {
1305945,
},
["Lembrancinha Esquecida"] = {
1305951,
},
["Indumentária: Indumentária da Bruxavil Invernal"] = {
1305953,
},
["Estandarte da Prole de Ula'tek"] = {
1305961,
},
["[DNT] Out of Combat AreaTrigger Aura"] = {
1305970,
},
["[DNT] Out of Combat Boulder Toss Periodic Aura"] = {
1305971,
},
["Goby Gosmento"] = {
1305972,
1305984,
},
["Caveira Risonha"] = {
1305973,
1305985,
},
["Esturjão Grotesco"] = {
1305975,
1305986,
},
["Linguado de Muitos Olhos"] = {
1305976,
1305987,
},
["Núcleos Caóticos Nebulosos"] = {
1305977,
},
["Peixe-aguço de Duas Cabeças"] = {
1305978,
1305988,
},
["Peixe-pescador Repugnante"] = {
1305979,
1305989,
},
["Signo das Revoadas Dragônicas"] = {
1305981,
},
["Indumentária: Indumentária da Bruxavil Musgosa"] = {
1306002,
},
["Coletar Símbolo de Halazzi, Loa da Caçada"] = {
1306005,
},
["Indumentária: Indumentária da Bruxavil do Brilho Lunar"] = {
1306009,
},
["[DNT] Uncoiling"] = {
1306010,
},
["[DNT] Soul Transfer"] = {
1306012,
},
["Indumentária: Indumentária da Bruxavil Escarlate"] = {
1306013,
},
["teste de efeito secundário de feitiço"] = {
1306018,
},
["Indumentária: Indumentária da Bruxavil Outonal"] = {
1306025,
},
["Coletar Aglomerado de Estrelas-do-mar Estranhas"] = {
1306027,
},
["Coletar Vela Ritual Enrosca-almas"] = {
1306029,
},
["Coletar Caixa de Correio dos Exploradores Perdidos"] = {
1306032,
},
["Coletar Fonte das Presas Peçonhentas"] = {
1306036,
},
["Coletar Troféu Reluzente do Abismo Peçonhento"] = {
1306039,
},
["Coletar Troféu Argênteo do Abismo Peçonhento"] = {
1306041,
},
["Coletar Troféu Rebrilhante do Abismo Peçonhento"] = {
1306043,
},
["Coletar Pilar da Ilha Enrolada"] = {
1306045,
},
["Indumentária: Indumentária da Bruxavil Corada"] = {
1306050,
},
["[DNT] Pathway Visual"] = {
1306066,
},
["Asatroada Selvagem"] = {
1306074,
},
["Implosão Isolada"] = {
1306077,
1309532,
1309535,
},
["[DNT] Fairy Controller"] = {
1306091,
},
["Vigor Renovado"] = {
1306118,
},
["Cadáver Calcificado"] = {
1306119,
1318329,
},
["Título: Fiel da Luz"] = {
1306123,
1307647,
},
["Ping de Remoção de Revolta"] = {
1306130,
},
["Constringido"] = {
1306132,
},
["Constringida"] = {
1306134,
},
["Solo Necrótico"] = {
1306135,
},
["[DNT] Orweyna Grant EAB"] = {
1306146,
1306148,
1306149,
},
["Poder Divino: Tempestade"] = {
1306159,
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
["Presacoleante"] = {
1306197,
},
["[DNT] Trigger Orweyna VO Player Killed"] = {
1306198,
},
["[DNT] Sounding"] = {
1306215,
1306238,
},
["Brado dos Ancestrais"] = {
1306220,
},
["Comilança Bagunçada"] = {
1306226,
1306227,
1306307,
1306330,
1306345,
},
["Decomposição Ejetante"] = {
1306231,
1306233,
1306244,
1306254,
1306261,
},
["Not USED"] = {
1306236,
},
["[DNT] Find Walkable Pup - Perm"] = {
1306255,
},
["Evocar Eco de Azta'rec"] = {
1306256,
},
["Graça de Kulzi"] = {
1306259,
1306260,
},
["Alcance do Modificador de Escala"] = {
1306263,
},
["Coletar Pilar do Altar das Presas"] = {
1306276,
},
["Passos Pesados"] = {
1306278,
1306279,
},
["Novos Venenos"] = {
1306290,
},
["Peçonha Revolvente"] = {
1306293,
1306295,
1306298,
1306306,
1306310,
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
["Indumentária: Fatiota do Falcodrago Amaldiçoado por Peçonha"] = {
1306321,
},
["Destruir Ovos da Plataforma Central"] = {
1306334,
},
["[DNT] Talking - Stage 02"] = {
1306343,
},
["Explosão Podre"] = {
1306347,
},
["Nostand"] = {
1306348,
},
["Indumentária: Induto do Lince Amaldiçoado por Peçonha"] = {
1306354,
},
["Indumentária: Escamas da Águia Amaldiçoada por Peçonha"] = {
1306355,
},
["Indumentária: Proteção do Urso Amaldiçoado por Peçonha"] = {
1306358,
},
["Ponderando"] = {
1306360,
},
["Possuir Tigela"] = {
1306365,
},
["Bowl Vehicle Visuals [DNT"] = {
1306367,
},
["Derramar"] = {
1306372,
},
["Spill [UNUSED]"] = {
1306377,
},
["Fome Nascente"] = {
1306382,
1306383,
},
["Evoluir"] = {
1306385,
1306386,
1311508,
},
["Filhote Seboso"] = {
1306387,
1306388,
},
["Ovo Seboso"] = {
1306389,
1316950,
},
["Mãos Escorregadias"] = {
1306393,
},
["Conquista Iniciada"] = {
1306395,
},
["Fogo Dissonante"] = {
1306413,
1306414,
1306415,
},
["Missão \"Potencial prismático\" Concluída"] = {
1306427,
},
["[DNT] Ghostly Visage"] = {
1306435,
},
["Possuir Tocha"] = {
1306436,
},
["Torch Vehicle Visuals [DNT"] = {
1306439,
},
["Coletar Pergaminho Tortollano Perdido"] = {
1306457,
},
["[DNT] Talking - Stage 03"] = {
1306479,
},
["[DNT] Talking - Stage 04"] = {
1306481,
},
["Bagata: Falcodrago"] = {
1306489,
1306491,
1307029,
},
["Coletar Pinheiro de Zul'Aman"] = {
1306493,
},
["Coletar Glaive do Mestre Forjador Amani"] = {
1306496,
},
["Coletar Cavalete do Mestre Forjador Amani"] = {
1306497,
1306559,
},
["Coletar Truta de Canto Eterno Encantada"] = {
1306500,
},
["Coletar Arpão Amani Enrolado"] = {
1306501,
1306566,
},
["Coletar Garrafa Fina do Capitão"] = {
1306502,
},
["Coletar Lâmpada de Campo de Aeterlúmen"] = {
1306503,
1306570,
},
["Coletar Lápis Amani Perfurante"] = {
1306504,
1306574,
},
["Coletar Mural Amani Inscrito"] = {
1306505,
},
["Coletar Tabuleta Amani Cinzelada"] = {
1306506,
1309662,
},
["Coletar Granada Amani Urrante"] = {
1306507,
1309668,
},
["Coletar Cavalete de Couro de Cobra Esticado"] = {
1306509,
1306587,
},
["Coletar Moby Empalhado"] = {
1306510,
1306589,
},
["Coletar Roupa de Cama Enrolada"] = {
1306511,
},
["Coletar Saco de Tiracolo Tortollano"] = {
1306512,
1306595,
},
["[DNT] Increase Drumming"] = {
1306548,
1306593,
},
["[DNT] Er'inye Quest Complete"] = {
1306552,
1306577,
},
["Coletar Lança Decorativa do Mestre Forjador Amani"] = {
1306554,
},
["Coletar Arremedo de Salpico de Peçonha"] = {
1306557,
},
["Coletar Máscara de Bagata Aguçada"] = {
1306561,
},
["Coletar Peixe da Nascente do Caos Encantado"] = {
1306564,
},
["Coletar Navio numa Garrafa de Proudmore"] = {
1306568,
},
["Coletar Saco de Dormir da Lâmina Crepuscular"] = {
1306591,
},
["Coletar Peridoto Amani Opalescente"] = {
1306598,
},
["Arsenal: Armas Amaldiçoadas por Peçonha"] = {
1306601,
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
["Guilhotina Aperfeiçoada"] = {
1306624,
},
["Pigmento de Moradia Roxo"] = {
1306629,
},
["Fragmento Amaldiçoado por Peçonha"] = {
1306630,
},
["12.1 Ulatek - L01 - Ground Pearl - Aura"] = {
1306633,
},
["Estouro Viperiveno"] = {
1306639,
},
["Pigmento de Moradia Preto"] = {
1306642,
},
["Serpente Derrotada"] = {
1306643,
},
["[DNT]Zul'jan Transform"] = {
1306649,
},
["[DNT]Zul'jan Transform Amani Nuke"] = {
1306652,
},
["Amuleto de Naj'kula"] = {
1306654,
1306655,
1306656,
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
["Chamado das Ondas"] = {
1306673,
1306674,
1309613,
},
["Detector de Pisão"] = {
1306688,
1310034,
1311983,
},
["Ula'took"] = {
1306694,
},
["Tintura do Viajante Tortollano"] = {
1306702,
},
["Baú do Viajante Tortollano"] = {
1306703,
},
["Fogueira Compacta"] = {
1306704,
},
["Guisado Meia-concha"] = {
1306705,
},
["Memórias Antigas do Mar"] = {
1306706,
},
["Bibelô de Vidro do Mar"] = {
1306707,
},
["Poste de Luz de Vidro do Mar"] = {
1306708,
},
["Expositor Tortollano Vazio"] = {
1306709,
},
["Expositor Tortollano do Boticário"] = {
1306710,
},
["Expositor Tortollano do Pedreiro"] = {
1306711,
},
["Expositor Tortollano do Coletor"] = {
1306712,
},
["Saco de Couro Marinho"] = {
1306713,
},
["Algibeira de Couro Marinho"] = {
1306714,
},
["Tenda de Lona Tortollana"] = {
1306715,
},
["Livro-caixa Tortollano"] = {
1306716,
},
["Combinar Fragmentos da Máscara de Troll Bagateiro"] = {
1306733,
},
["Coletar Mural \"Evocação de Ula'tek\""] = {
1306738,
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
["Coletar Xícara de Chá K'areshi"] = {
1306767,
},
["Coletar Cálice de Rocha Draeneico"] = {
1306771,
},
["Portal da Ninhada"] = {
1306774,
},
["Investida com Salto para Ponto"] = {
1306782,
},
["[DNT]Beams To Coffins"] = {
1306791,
},
["Pigmento de Moradia Azul"] = {
1306796,
},
["Pigmento de Moradia Marrom"] = {
1306797,
},
["Pigmento de Moradia Verde"] = {
1306799,
},
["Pigmento de Moradia Laranja"] = {
1306801,
},
["Pigmento de Moradia Vermelho"] = {
1306802,
},
["Pigmento de Moradia Branco"] = {
1306803,
},
["Pigmento de Moradia Amarelo"] = {
1306804,
},
["Selo de Halazzi"] = {
1306805,
1313741,
},
["Selo de Nalorakk"] = {
1306806,
1313739,
},
["[DNT] Punch Tree"] = {
1306807,
},
["Selo de Jan'alai"] = {
1306808,
1313724,
},
["[DNT]Mummy Spawning"] = {
1306809,
},
["Ventania Iminente"] = {
1306822,
},
["Ventos da Recuperação"] = {
1306823,
},
["Estouro de Emersão"] = {
1306830,
1306831,
},
["Coletar Mural \"Fúria dos Agrilhoados\""] = {
1306832,
},
["Energia do Caos Instável"] = {
1306834,
1306842,
1306843,
1306867,
},
["Coletar Mural \"A Fome Desperta\""] = {
1306839,
},
["Ritual Totêmico"] = {
1306844,
},
["Erupção de Conchas"] = {
1306848,
1306849,
1306850,
1306851,
},
["Surto Tóxico"] = {
1306852,
1306853,
},
["Feixe Tóxico"] = {
1306854,
1306855,
1306856,
},
["Proteção de Guardião"] = {
1306857,
1306858,
1306859,
1307405,
1307406,
1309824,
1311818,
1313155,
1313965,
1314285,
1314286,
1314287,
1314288,
1314289,
1314290,
},
["Queda Explosiva"] = {
1306861,
},
["Poção do Retorno Peçonhento"] = {
1306865,
1307435,
},
["Infestação dos Caos"] = {
1306869,
1307016,
},
["Pergaminho Tortollano Esfarrapado"] = {
1306870,
},
["Tempestade Sanguínea"] = {
1306872,
1306876,
1313532,
1313533,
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
["Vila d'Ouro"] = {
1306886,
},
["[DNT]Zul'jan Sacrifice Nova"] = {
1306887,
},
["Totem Instável"] = {
1306890,
1306893,
},
["Fim do Estágio 2"] = {
1306904,
},
["Cidade Baixa"] = {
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
["Estabelecer Acampamento de Luaprata"] = {
1306929,
},
["Relembrar o Passado de Luaprata"] = {
1306938,
},
["Estandarte Ilustre do Campeão Peçonhento"] = {
1306978,
},
["[DNT] Earth Empower Beam to Shaman"] = {
1306986,
},
["Evocação Obscura"] = {
1306990,
},
["[DNT] Summon Secret Souvenir 26"] = {
1306995,
},
["Peixe Pequeno"] = {
1306999,
1307046,
},
["ENXAMES!"] = {
1307010,
},
["[DNT] Masked"] = {
1307012,
},
["Elites Aqir"] = {
1307015,
},
["Fia-teias"] = {
1307017,
},
["[DNT]Orweyna Transform"] = {
1307034,
},
["Efeitos de Nascimento de Espírito"] = {
1307041,
},
["Onda Grande"] = {
1307045,
1307047,
1307048,
1307049,
1307062,
},
["[DNT] Melee Damage Down"] = {
1307064,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp, Right: Periodic"] = {
1307069,
},
["Tempero Apimentado"] = {
1307078,
},
["Pilhar Armas"] = {
1307085,
},
["Ficar Grande"] = {
1307087,
1307092,
},
["Pancada da Proteção da Morte"] = {
1307088,
},
["Peso da Ganância"] = {
1307091,
},
["[DNT] Stir Pot"] = {
1307094,
},
["Céus Esmagadores"] = {
1307102,
1307108,
1307113,
1307142,
1307150,
},
["Infusão Peçonhenta Maior"] = {
1307114,
1307115,
},
["Garra Putrefata"] = {
1307119,
1307120,
},
["Arremesso de Granada"] = {
1307121,
1307126,
1307128,
1307137,
1309741,
},
["Evocar Najas"] = {
1307122,
1307147,
},
["Dissolver Carne"] = {
1307131,
},
["Explosão Viscosa"] = {
1307134,
1307138,
1307146,
},
["Ecos Espectrais"] = {
1307139,
1307143,
},
["Diligência do Predador"] = {
1307141,
},
["Imperturbável"] = {
1307145,
},
["Jeytha Dummy 02 (DNT)"] = {
1307149,
},
["Labyrinth Seamless Transfer Screen Effect (DNT)"] = {
1307158,
},
["Caminhada no Caos"] = {
1307163,
1307217,
},
["Textos Túrgidos"] = {
1307164,
1307180,
},
["Leque de Presas"] = {
1307169,
1307280,
},
["Torrente de Peçonha"] = {
1307170,
},
["Repouso Grandiloquente"] = {
1307194,
1307196,
},
["Gravura Terrena"] = {
1307202,
1307205,
},
["[DNT] Candle"] = {
1307219,
1307651,
},
["Salpico de Peçonha"] = {
1307222,
},
["Cosmetic Holy Healing Touch Effect (Self)"] = {
1307249,
},
["Golpe da Retribuição"] = {
1307281,
},
["Aniquilação de Velecaos"] = {
1307283,
1307323,
},
["Raio Meridilaser"] = {
1307304,
1307422,
1307434,
},
["Coletar Caveira de Enrosca-almas"] = {
1307311,
},
["Coletar Mandíbula de Enrosca-almas"] = {
1307313,
},
["Coletar Altar da Corrosão"] = {
1307326,
},
["Ki'clak"] = {
1307328,
},
["Rosto Coberto de Teias"] = {
1307353,
},
["Trigger Jeytha 02"] = {
1307355,
},
["TIRA ISSO DE MIM!"] = {
1307357,
},
["Só Gritar"] = {
1307360,
},
["Instintos Assassinos"] = {
1307361,
},
["Tecer Teia"] = {
1307368,
},
["[DNT] Ignited"] = {
1307377,
},
["Acendendo Tocha"] = {
1307379,
},
["Fila para o Coração de Ula'tek"] = {
1307382,
},
["[DNT] Taplist Participant Ping"] = {
1307413,
},
["[DNT] Nearby Players are Active"] = {
1307414,
1307415,
},
["Já Está Pago"] = {
1307424,
},
["Meridiano"] = {
1307428,
},
["[DNT] Fare Paid - Hub"] = {
1307429,
},
["Ofensiva Fervorosa"] = {
1307438,
1307539,
1307540,
1307542,
1307550,
1312370,
1312371,
1312372,
1312373,
1312374,
},
["Falange Militante"] = {
1307440,
1308807,
1320422,
1320468,
1320886,
},
["Hino dos Imortais"] = {
1307441,
1307522,
1307523,
1307524,
1307525,
1307528,
},
["Pedra de Peçonha Insidiosa"] = {
1307442,
},
["Nascimento Peçonhento"] = {
1307444,
1311917,
},
["[DNT] Fare Paid - East"] = {
1307456,
},
["Ativar Conquista"] = {
1307458,
},
["[DNT] Fare Paid - Center"] = {
1307459,
},
["Refinar Vidro Cristalino |A:Professions-ChatIcon-Quality-12-Tier2:20:20|a"] = {
1307462,
},
["Refinar Pedra Crepusculada |A:Professions-ChatIcon-Quality-12-Tier2:20:20|a"] = {
1307466,
},
["[DNT] Amani Windcaller Crouching"] = {
1307472,
},
["Pisoteador Trovejante"] = {
1307476,
},
["[DNT] Spiritwalk Cosmetic Ping"] = {
1307477,
},
["12.1.5 Labyrinth - Breakable - Ice Wall - ZGS"] = {
1307495,
},
["Quebrar Muralha de Gelo"] = {
1307533,
},
["12.1 Delves - TwilightsBlade01 - V04 - Boss: Spawn [FX]"] = {
1307534,
},
["[DNT] Puck Root"] = {
1307541,
},
["Máscara em Chamas"] = {
1307545,
1307548,
},
["Golpes Espirituais"] = {
1307557,
1307563,
1307588,
1307595,
1307596,
},
["[DNT] Convert Water to Corruption"] = {
1307559,
},
["Envenenar em Massa"] = {
1307567,
},
["Barreira de Enrosca-almas"] = {
1307578,
1307650,
},
["Sino Emplumado"] = {
1307581,
1307582,
},
["Cuspe Calcinante"] = {
1307600,
1307603,
},
["Evoluído"] = {
1307602,
},
["Casca Nóxia"] = {
1307612,
1307613,
1307617,
},
["Coletar Troféu de Caçador de Aqir"] = {
1307620,
},
["Ovos Tremelicantes"] = {
1307633,
},
["[DNT]Kings' Rest Teleport To Entrance"] = {
1307634,
},
["Borrifada Nóxia"] = {
1307635,
},
["Inofensivo"] = {
1307636,
},
["Influência da Nêmesis"] = {
1307638,
},
["Purificador Latente"] = {
1307640,
1307641,
1307767,
},
["[DNT] Energy Generation"] = {
1307642,
1307708,
},
["Influência Perturbadora"] = {
1307643,
1309811,
},
["(DNT) Vaults of Atal'Utek"] = {
1307645,
},
["Lâmina da Matriarca dos Cavaleiros Sangrentos"] = {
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
["[DNT] Energy Nil"] = {
1307709,
},
["[DNT] Play Music"] = {
1307744,
1308015,
1308016,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Missile, Poison"] = {
1307756,
},
["Campo de Treinamento da Arena"] = {
1307766,
},
["Push Actionset - Send Event [DNT"] = {
1307769,
},
["Coldre de Machado Afiado"] = {
1307775,
1307776,
1307781,
},
["[DNT] Invisible Relocate"] = {
1307777,
1307783,
},
["Transferência Sombria"] = {
1307795,
},
["Cobertura Peçonhenta"] = {
1307808,
1307809,
1307811,
},
["Jeytha Dummy 03 (DNT)"] = {
1307821,
},
["Caçada Peçonhenta"] = {
1307823,
},
["Volatilidade Transbordante"] = {
1307833,
},
["Limoninha"] = {
1307843,
},
["Jeytha Dummy 04 (DNT)"] = {
1307844,
},
["Coletar Ladrilho de Chão de Madeira Pequeno"] = {
1307851,
},
["Coletar Ladrilho de Chão de Madeira Grande"] = {
1307853,
},
["Coletar Ladrilho Triangular Pequeno de Madeira"] = {
1307855,
},
["Coletar Ladrilho Triangular Grande de Madeira"] = {
1307857,
},
["Coletar Coluna Alta e Redonda de Madeira"] = {
1307859,
},
["Coletar Coluna Baixa e Redonda de Madeira"] = {
1307861,
},
["Coletar Coluna Baixa e Quadrada de Madeira"] = {
1307863,
},
["Coletar Coluna Alta e Quadrada de Madeira"] = {
1307865,
},
["Coletar Ladrilho de Parede de Madeira Pequeno"] = {
1307867,
},
["Coletar Ladrilho de Parede de Madeira Grande"] = {
1307869,
},
["Coletar Escadaria de Madeira Larga"] = {
1307871,
},
["Coletar Escadaria em Espiral de Madeira"] = {
1307873,
},
["Rã-ponta-de-flecha"] = {
1307875,
},
["Missões Mundiais da Ilha Enrolada"] = {
1307877,
},
["Percalço no Ritual"] = {
1307878,
},
["Tortollan Endeavor [DNT]"] = {
1307884,
},
["Kobold Endeavor [DNT]"] = {
1307886,
},
["Pisada Voraz"] = {
1307894,
1307899,
1307915,
1310413,
},
["[DNT] Uncoiling Energy - Rite Controller"] = {
1307898,
},
["Cozinheiro de Cera das Tocas"] = {
1307900,
},
["Troço de Cavar Kobold"] = {
1307901,
},
["Concocção de Caldeirão"] = {
1307902,
},
["Troço de Sentar Kobold"] = {
1307903,
},
["Luz que Ilumina"] = {
1307904,
},
["Vela das Tocas Pequena"] = {
1307905,
},
["Acerto Crítico Amaldiçoado com Peçonha"] = {
1307906,
1307910,
},
["Vela das Tocas Média"] = {
1307907,
},
["Vela das Tocas Grande"] = {
1307908,
},
["Vela das Tocas Trídia Grande"] = {
1307909,
},
["Gaiola de Vela"] = {
1307911,
},
["Tesouro Kobold Quente"] = {
1307912,
},
["Kabana do Kobold Korajoso"] = {
1307913,
},
["Caixote Kobold Macio"] = {
1307914,
},
["Corda de Mechalonga"] = {
1307917,
},
["Corda de Mechalonga Caída"] = {
1307918,
},
["Corda de Mechalonga Pendente"] = {
1307920,
},
["Maestria Amaldiçoada por Peçonha"] = {
1307922,
1307923,
},
["Livro de Hora da História"] = {
1307925,
},
["Aceleração Amaldiçoada por Peçonha"] = {
1307927,
1307928,
},
["Murloc de Pelúcia"] = {
1307929,
},
["Passar a Pelúcia"] = {
1307930,
1307932,
},
["Alegria"] = {
1307933,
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
["Coletar Tenda de Lona Tortollana"] = {
1307947,
},
["Coletar Algibeira do Erudito Tortollano"] = {
1307950,
},
["Coletar Saco de Couro Marinho"] = {
1307953,
},
["Coletar Expositor Tortollano do Coletor"] = {
1307955,
},
["Coletar Expositor Tortollano do Pedreiro"] = {
1307957,
},
["Coletar Expositor Tortollano do Boticário"] = {
1307960,
},
["Coletar Expositor Tortollano Vazio"] = {
1307963,
},
["Coletar Poste de Luz de Vidro do Mar"] = {
1307965,
},
["Coletar Bibelô de Vidro do Mar"] = {
1307968,
},
["Coletar Memórias Antigas do Mar"] = {
1307970,
},
["Coletar Guisado Meia-concha"] = {
1307972,
},
["Coletar Fogueira Compacta"] = {
1307974,
},
["Coletar Baú do Viajante Tortollano"] = {
1307976,
},
["Coletar Tintura do Viajante Tortollano"] = {
1307978,
},
["Coletar Cozinheiro de Cera das Tocas"] = {
1307980,
},
["Coletar Troço de Cavar Kobold"] = {
1307982,
},
["Coletar Troço de Sentar Kobold"] = {
1307984,
},
["Coletar Luz que Ilumina"] = {
1307986,
},
["Coletar Vela das Tocas Pequena"] = {
1307988,
},
["Coletar Vela das Tocas Média"] = {
1307990,
},
["Coletar Vela das Tocas Grande"] = {
1307992,
},
["Coletar Vela das Tocas Trídia Grande"] = {
1307994,
},
["Coletar Gaiola de Vela"] = {
1307996,
},
["Coletar Tesouro Kobold Quente"] = {
1307998,
},
["Coletar Kabana do Kobold Korajoso"] = {
1308000,
},
["Coletar Caixote Kobold Macio"] = {
1308002,
},
["Coletar Corda de Mechalonga"] = {
1308004,
},
["Coletar Corda de Mechalonga Caída"] = {
1308006,
},
["Coletar Corda de Mechalonga Pendente"] = {
1308008,
},
["Comenda de Abdumati"] = {
1308010,
},
["Gralita Lisa e Viscosa"] = {
1308012,
},
["Salmão da Meia-noite de 20 kg"] = {
1308013,
},
["Barbatana-do-caos Pútrida"] = {
1308014,
},
["Gestação em Massa"] = {
1308036,
1308037,
1308038,
},
["Ninhada Rastejante"] = {
1308039,
1308040,
1308391,
},
["[DNT] Cursed Curios - Scenario Entry - Scourge"] = {
1308062,
},
["Empurrão em Massa"] = {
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
["Entocadores Aqir"] = {
1308083,
},
["Summon Affixes (DNT)"] = {
1308086,
},
["Golpe Baixo Envenenado"] = {
1308100,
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
["Seletor de Afixo"] = {
1308126,
},
["Test Fire Dest Cone"] = {
1308134,
},
["Test Fire Target Cone"] = {
1308135,
},
["Demônios Cobertos de Teias"] = {
1308139,
},
["Citotoxina"] = {
1308148,
},
["Jeytha Dummy 07 (DNT)"] = {
1308150,
},
["Conduíte Onírico"] = {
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
["Coletar Caixote da CervaFest"] = {
1308292,
},
["Coletar Estandarte da CervaFest Tradicional"] = {
1308294,
},
["Coletar Cerca da CervaFest"] = {
1308296,
},
["Coletar Poste de Cerca da CervaFest"] = {
1308298,
},
["Coletar Guirlanda Dependurada da CervaFest"] = {
1308300,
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
["Malícia Retaliatória"] = {
1308311,
1308321,
1308323,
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
["Incitar a Ninhada"] = {
1308355,
1308356,
1308481,
1308482,
},
["Bispo Sangrento"] = {
1308368,
1322480,
1329151,
},
["Estouro Visceral"] = {
1308385,
1308386,
1308389,
},
["Mochila-foguete de Ferrúgia em Perda Fásica"] = {
1308395,
},
["Chamado Atendido"] = {
1308399,
1308647,
},
["Jetpack (With Flames - Cast From Vehicle)"] = {
1308407,
},
["Cancelar: Mochila Voadora"] = {
1308408,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 01 Complete"] = {
1308417,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 02 Complete"] = {
1308421,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 03 Complete"] = {
1308422,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 04 Complete"] = {
1308423,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 05 Complete"] = {
1308424,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 06 Complete"] = {
1308425,
},
["[DNT]Zul'jan Jump Charge"] = {
1308428,
1308431,
1308436,
},
["Missão do Campo de Treinamento"] = {
1308434,
1308654,
},
["[DNT]Malacrass Intro"] = {
1308443,
},
["[DNT]Malacrass Transform"] = {
1308444,
},
["Ouvinte"] = {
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
["Amaldiçoado!"] = {
1308503,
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
["Gume Impregnado"] = {
1308512,
1308518,
},
["Espírito Guardião Selvagem"] = {
1308522,
},
["[DNT] Ral'kala Treasure Table Push"] = {
1308525,
},
["Maldição Expelida"] = {
1308538,
1308549,
1308566,
},
["[DNT] Push Action Set Check"] = {
1308541,
1308545,
},
["O Fosso da Chacina"] = {
1308544,
},
["Absorver Maldição"] = {
1308552,
},
["[DNT] Normal + Hard Unlock"] = {
1308554,
},
["Lasca de Estilhaço das Sombras"] = {
1308559,
1308745,
},
["Anim Replace - State_Ready1H"] = {
1308575,
},
["[DNT] Boss 2 Trash Creatures Stop Fighting WS"] = {
1308579,
},
["Ira Desenrolada"] = {
1308583,
1308711,
},
["Poção de Morte-viva Líquida"] = {
1308590,
1308593,
1308594,
},
["Redução de Dano de Chefe Mundial"] = {
1308596,
1308726,
},
["Um Frio Ancestral"] = {
1308598,
},
["[DNT] Eat Heart"] = {
1308606,
},
["Gerar Joias"] = {
1308613,
},
["Frio Revigorante"] = {
1308624,
},
["Crescimento Gigantesco - 300%"] = {
1308642,
},
["Enraizamento Escava-sangue"] = {
1308655,
},
["Sangue dos Antigos"] = {
1308670,
1316679,
},
["Fragmento de Eclipse"] = {
1308671,
1308672,
1308673,
1308674,
1314849,
},
["Refulgência Perdida"] = {
1308675,
},
["Distintivo Amaldiçoado dos Enrosca-almas"] = {
1308693,
},
["Frio Enervante"] = {
1308699,
},
["Brotos Espirituais"] = {
1308717,
},
["Bem Descansado"] = {
1308719,
},
["Ofensiva Furirraiz"] = {
1308722,
1308737,
1308747,
},
["Imunidade de Chefe de Raide - Imunidades Purgam Efeito"] = {
1308723,
},
["Ameaçado"] = {
1308724,
},
["Cerveja do Pós-vida"] = {
1308734,
},
["Expelir Maldição"] = {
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
["Chuva Cáustica"] = {
1308801,
1308835,
1308839,
1308841,
},
["Familiar da Máscara de Bagata Ígnea"] = {
1308804,
},
["Evocar Familiar da Máscara de Bagata Ígnea"] = {
1308805,
},
["Raizescudo"] = {
1308826,
},
["Estafado"] = {
1308827,
},
["Isca Inquietante"] = {
1308829,
},
["[DNT]Tortollans Spawn Checker"] = {
1308840,
},
["Exit Ghost Vehicle - Aura Check Cover Spell [DNT]"] = {
1308848,
},
["Chuva de Sangue Cessa"] = {
1308871,
},
["Portão Nulo"] = {
1308872,
1308873,
1308874,
1308878,
1308879,
1310702,
},
["Estilhaços Nulos"] = {
1308880,
1308881,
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
["Remoção de Exaustão"] = {
1308938,
},
["[DNT] Decor Proxy"] = {
1308941,
},
["[DNT] Heart Beam"] = {
1308948,
1308950,
1308954,
},
["Algibeira Corroída de Fundobrões do Imersor"] = {
1308957,
},
["Familiar da Máscara de Bagata Gélida"] = {
1308967,
1309122,
},
["Familiar da Máscara de Bagata Trovejante"] = {
1308968,
},
["Evocar Familiar da Máscara de Bagata Trovejante"] = {
1308972,
},
["Evocar Familiar da Máscara de Bagata Gélida"] = {
1308981,
1309121,
},
["Ventos Frígidos de Atal'Utek"] = {
1308984,
},
["Generic Spell"] = {
1308998,
1313420,
1313667,
1314381,
1314387,
1314394,
1314397,
1314434,
1314435,
1314451,
1314534,
1314535,
1314536,
1314537,
1314538,
1314539,
1314844,
1314909,
1315222,
1315223,
1315224,
1315225,
1315525,
1315786,
1315787,
1316706,
1316707,
1316739,
1316793,
1316795,
1316796,
1316798,
1317008,
1317009,
1317010,
1317287,
1317289,
1317568,
1318271,
1318272,
1318313,
1318382,
1319361,
1320151,
1320152,
1320167,
1320168,
},
["Agarrão Inescapável"] = {
1309006,
1309008,
},
["Visgo Atrativo"] = {
1309022,
},
["Garra Salpicante"] = {
1309040,
1309055,
1309056,
},
["Reconvocação de Peçonha"] = {
1309057,
},
["Interrupção de Expurgo"] = {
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
["Coletar Vela de Cor Curiosa"] = {
1309097,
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
["Engaste do Joalheiro Peçonhento"] = {
1309139,
1309156,
1309157,
1309160,
},
["[DNT] God Ray"] = {
1309155,
},
["Dica"] = {
1309167,
},
["[DNT] Cursed Energy Deposited"] = {
1309173,
},
["Secreção Cáustica"] = {
1309174,
1309211,
1309218,
1309235,
},
["Carinha Pequeno"] = {
1309175,
},
["Risada de Caveira"] = {
1309188,
},
["Cisto Virulento"] = {
1309255,
},
["Batida Abaladora"] = {
1309260,
1309264,
},
["Pedra de Peçonha Ascendente"] = {
1309282,
},
["Guarda do Comandante"] = {
1309284,
1309285,
1318214,
1318215,
1318218,
},
["Ascendente Forjado com Peçonha"] = {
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
["[DNT] [AUTOGEN] Collect 12PH_Leg_Book_Troll_03.M2"] = {
1309301,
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
["Amuleto de Reversão"] = {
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
["Cavalgante da Bruxavil Invernal"] = {
1309340,
},
["Enxame Torrencial"] = {
1309352,
1309361,
1309367,
1309383,
},
["[DNT]B'faloh Comforted"] = {
1309362,
},
["[DNT] Portal Part 1"] = {
1309363,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Character - Final Boss Kill"] = {
1309365,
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
["Estrangular Cobra"] = {
1309387,
},
["Reversão de Ritual"] = {
1309390,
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
["EXP Jornada do Labirinto"] = {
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
["Fragmento do Escudo do Portaluz"] = {
1309434,
1309441,
1309526,
1309682,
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
["Coletar Colcha de Arroio da Lua Emoldurada"] = {
1309460,
},
["Coletar Cesta Floral da Fazenda dos Jansen"] = {
1309464,
},
["Coletar Cadeira de Balanço do Morro da Sentinela"] = {
1309466,
},
["Coletar Espremedor de Frutas do Pomar de Demont"] = {
1309469,
},
["Lodo Nocivo"] = {
1309471,
},
["Coletar Lampião de Colheita de Cerro Oeste"] = {
1309473,
},
["Coletar Sela do Estábulo de Maximiliano"] = {
1309475,
},
["Coletar Trator dos Chave-de-torque"] = {
1309477,
},
["Coletar Tapete Tecido Outonal dos Saldanha"] = {
1309479,
},
["Coletar Trio de Abóboras da Plantação do Taturana"] = {
1309481,
},
["Coletar Fileira de Milho da Fazenda dos Peçanha"] = {
1309484,
},
["Coletar Hera Sinistra de Arroio da Lua Antiga"] = {
1309486,
},
["Coletar Choupana do Fazendeiro de Cerro Oeste"] = {
1309489,
},
["Coletar Mesa de Piquenique do Morro da Sentinela"] = {
1309492,
},
["Coletar Janela de Dia de Arroio da Lua Antiga"] = {
1309494,
},
["Imagens Refrativas"] = {
1309497,
},
["Pedras de Peçonha Ascendentes"] = {
1309508,
},
["[DNT] Naga Boss - Entrance Spell 01 - Landing"] = {
1309510,
},
["[DNT] Naga Boss - Entrance Spell 02"] = {
1309516,
},
["Peculiar"] = {
1309519,
},
["[DNT] Inverted Infusion Totem"] = {
1309528,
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
["Pacote Vinculado ao Bando de Brasões Brumosos do Herói"] = {
1309600,
},
["Pacote Vinculado ao Bando de Brasões Brumosos do Veterano"] = {
1309609,
},
["[DNT] Necro Beam Sky Pillar"] = {
1309626,
},
["Fúria dos Hash'ey"] = {
1309632,
},
["Limpeza de Peixes"] = {
1309656,
},
["Coletar Mural \"Olhar Amaldiçoado de Ula'tek\""] = {
1309657,
},
["Coletar Barricada do Defensor Peçonhento"] = {
1309683,
},
["Evocar Mutagenitor à Espreita - Somente Som"] = {
1309707,
},
["[DNT] Binding Snare"] = {
1309716,
},
["Marca de Halazzi"] = {
1309717,
},
["Mutação Virulenta"] = {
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
["Ajoelhar e Segurar Tocha"] = {
1309750,
},
["Peçonha Mutagênica"] = {
1309758,
1309759,
1309953,
1309956,
1309959,
1310498,
1310691,
},
["Justiça da Luz"] = {
1309762,
1309766,
1309782,
},
["Refração"] = {
1309786,
1309787,
},
["Refração Amplificada"] = {
1309793,
},
["Tame Beast - DEBUG"] = {
1309800,
},
["Restos Perturbadores"] = {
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
["Vitória Abençoada"] = {
1309826,
1309827,
},
["Rastro de Halazzi"] = {
1309828,
},
["Patuá da Força de Nalorakk"] = {
1309830,
},
["Plumas de Akil'zon"] = {
1309831,
},
["Ajuda com Souvenires"] = {
1309839,
},
["Rito da Chama de Jan'alai"] = {
1309844,
},
["Seta Mortal"] = {
1309845,
1315058,
},
["Ping Er'inye [DNT]"] = {
1309859,
},
["Signo do Eclipse Iminente"] = {
1309868,
},
["Dançar enquanto todos assistem"] = {
1309902,
1309904,
},
["Postergar o Fim"] = {
1309909,
1309963,
},
["Reagente do Ritual"] = {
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
["Rugido Frígido"] = {
1309919,
},
["[DNT] [NYI] Consecutive Bounce Count"] = {
1309920,
},
["[DNT] Fungal Missile"] = {
1309921,
1309922,
},
["Aplicando Reagente"] = {
1309923,
},
["Coletar Memórias Fascinantes do Mar"] = {
1309929,
},
["Guilhotinado"] = {
1309940,
1309944,
},
["Coletar Estojo de Pergaminho Tortollano Protegido"] = {
1309942,
},
["Inverno Rigoroso"] = {
1309947,
1309951,
1309964,
},
["Coletar Primeiro Rascunho do Perscrutador"] = {
1309948,
},
["[DNT] MawPowerTest"] = {
1309954,
},
["Limpando Derramamentos de Cera"] = {
1309960,
},
["Cera Removida"] = {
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
["Perturbar Ossos"] = {
1309983,
},
["[DNT] Summon Cursed Spirit"] = {
1309984,
},
["[DNT] Summon Uncursed Spirit"] = {
1309985,
},
["Elixir Mutante"] = {
1310012,
1310271,
},
["[DNT]Sarcophagus Room Door Open"] = {
1310016,
},
["Maldição Distorcida"] = {
1310017,
},
["Auxílio do Guardião Ancestral"] = {
1310018,
},
["Perseguição Enlouquecida"] = {
1310019,
},
["[DNT]Assign Left Doors With Entry String ID"] = {
1310024,
},
["Ruptura da Relíquia"] = {
1310027,
1310028,
1310031,
1311587,
},
["Máscara Assustadora"] = {
1310032,
},
["Teleporte (Ao Sair de Combate)"] = {
1310035,
1310036,
1310037,
1310634,
},
["Teleporte (Ao Vencer o Confronto)"] = {
1310038,
1310039,
1310040,
},
["Isca Medonha"] = {
1310061,
},
["[DNT] Necro Fade"] = {
1310065,
},
["Chamar o Enxame"] = {
1310082,
1310083,
},
["Flagelo da Ninhada Ácida"] = {
1310088,
},
["Estouro Maculado"] = {
1310105,
},
["Daakajin Health Trigger"] = {
1310108,
},
["Baluarte Amani Setentrional"] = {
1310125,
},
["Sinalizador de Rastreamento"] = {
1310127,
1310130,
},
["[DNT] Book Channel"] = {
1310135,
},
["Posto Avançado Amani Oriental"] = {
1310136,
},
["Gryphon/Wyvern Pet - Mounting Check Aura"] = {
1310138,
1310261,
1310294,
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
["Indumentária: Vestuário Sombrio do Caçador de Bruxas"] = {
1310182,
},
["Indumentária: Vestuário Florestal do Caçador de Bruxas"] = {
1310187,
},
["Indumentária: Vestuário Ensanguentado do Caçador de Bruxas"] = {
1310188,
},
["Indumentária: Vestuário Marfim do Caçador de Bruxas"] = {
1310192,
},
["Coletar Capacho da BlizzCon"] = {
1310204,
},
["[DNT] Spirit Walk Cover"] = {
1310217,
},
["Altar da Corrosão"] = {
1310218,
},
["[DNT] Check Cursed Status"] = {
1310220,
},
["Desafio da Natureza"] = {
1310224,
},
["[DNT] Warm Hands"] = {
1310231,
},
["Pedra de Regresso Colmeinata"] = {
1310234,
},
["[DNT] Zul'jan Mod Scale"] = {
1310235,
},
["[DNT] Zul'jan Remove Mod Scale"] = {
1310237,
},
["Transformação da Pedra de Regresso Colmeinata"] = {
1310241,
},
["[DNT] Read Book, Standing"] = {
1310246,
},
["Recongelamento Rápido"] = {
1310248,
},
["Lâmina-fênix Luminescente"] = {
1310252,
1310255,
1310258,
},
["Mistura Inacabada"] = {
1310259,
},
["[DNT] Herald Boss - Player Effects"] = {
1310273,
},
["[DNT] Herald Boss - Entrance Spell 01 - Boss Cast"] = {
1310279,
},
["Chamas de Ula'tek"] = {
1310287,
},
["[DNT] Herald Boss - Entrance Spell 02 - Boss Void Visual"] = {
1310298,
},
["Gerar Saque"] = {
1310312,
},
["Caos de Recomposição"] = {
1310324,
},
["Cancelar Cenas"] = {
1310351,
},
["Atrofia Tóxica"] = {
1310358,
1310547,
1310666,
1310974,
},
["As Câmaras de Atal'Utek"] = {
1310359,
},
["Empeçonhado"] = {
1310360,
},
["Missões Repetíveis"] = {
1310375,
},
["[DNT] 12.1 - Housing - Endeavor - The Ringing Deeps - Teleport (REM)"] = {
1310379,
1313457,
1313458,
1313464,
1313465,
},
["Indumentária: Uniforme do Chef Executivo"] = {
1310399,
},
["Coletar Selo de Kith'ix"] = {
1310400,
},
["Tentáculo do Terror Pervertido"] = {
1310404,
1310446,
1310830,
},
["Indumentária: Uniforme do Sous Chef"] = {
1310405,
},
["Indumentária: Uniforme do Chef Grelhador"] = {
1310406,
},
["Indumentária: Uniforme do Confeiteiro"] = {
1310409,
},
["Indumentária: Uniforme do Chef Molheiro"] = {
1310410,
},
["Indumentária: Uniforme do Chef de Cozinha"] = {
1310411,
},
["Poder Devastador"] = {
1310414,
},
["[DNT] Cleaning Supplies Acquired"] = {
1310419,
},
["Definir Como Respeitado"] = {
1310432,
},
["Runa Vantus: Nymrissa Clamaondas"] = {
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
["Luz Inferior de Jan'alai"] = {
1310471,
},
["[DNT] Enervating Chill Blocker"] = {
1310472,
},
["[DNT] Fear the Light"] = {
1310475,
},
["Pedaços da Explosão"] = {
1310487,
1310488,
1310489,
},
["Cascata Tóxica"] = {
1310511,
},
["[DNT] Cancel Jeytha Aura"] = {
1310537,
1310538,
1310539,
1310540,
1310541,
1310542,
},
["Reiniciar Luta contra Mannoroth"] = {
1310545,
},
["Chamado dos Skardyn"] = {
1310549,
},
["Verniz Peçonhento do Conquistador"] = {
1310575,
},
["Esmalte Peçonhento do Conquistador"] = {
1310578,
},
["[DNT] Cancel Eligible for Storytime"] = {
1310618,
},
["Arsenal: Armas da Equipe de Batedores Sete"] = {
1310620,
},
["Send Event - Boon Missile"] = {
1310626,
},
["[DNT] Icy Ghost Aura"] = {
1310635,
},
["Campo de Treinamento"] = {
1310637,
},
["[DNT] Spawn In Ice Block"] = {
1310664,
},
["Preparar Sangue"] = {
1310665,
},
["Preparar Fogo"] = {
1310670,
},
["Preparar Sombra"] = {
1310672,
},
["Convocação Gélida"] = {
1310674,
1310682,
1310688,
},
["[DNT] Herald Boss - Entrance Spell 03 - Boss Essence Visual"] = {
1310685,
},
["Aljava da Equipe de Batedores Sete"] = {
1310689,
},
["Choques Estáticos"] = {
1310692,
1310693,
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
["Batidas Pesadas"] = {
1310754,
1310755,
},
["Energia Necrótica"] = {
1310756,
1310757,
1310758,
},
["Estouro Purulento"] = {
1310763,
},
["Pegar Lágrima de Jan'alai"] = {
1310768,
},
["Carregando uma Lágrima de Jan'alai"] = {
1310771,
1327707,
},
["Raiva Procelosa"] = {
1310784,
},
["Aperitivo Crocante"] = {
1310824,
1310825,
},
["Pedra de Regresso Amaldiçoada pela Madeira"] = {
1310840,
},
["[DNT] Corrosive UI Test"] = {
1310896,
},
["Sopa Suntuosa"] = {
1310952,
1310955,
},
["Bolha Saborosa"] = {
1310956,
1310957,
},
["Coletar Tapete de Pele de Zevra"] = {
1310965,
},
["Missão \"Desbloqueio de Pedra de Peçonha\" Concluída"] = {
1310970,
},
["[DNT] AI - Advert - Aura - Start Chase"] = {
1310972,
},
["Sobremesa Sacolejante"] = {
1310977,
1310978,
},
["Círculo da Morte"] = {
1310985,
1310986,
1310987,
1310988,
},
["Máscara do Loa do Urso"] = {
1311005,
},
["Máscara do Loa do Lince"] = {
1311006,
},
["Máscara do Loa Falcodrago"] = {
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
["Pesca Amaldiçoada"] = {
1311030,
},
["[DNT] Malacrass Mask"] = {
1311036,
},
["Possuir Hoji"] = {
1311066,
1311078,
},
["Coletar Tomo de Uldaman Ancestral"] = {
1311069,
},
["Coleta Estátua de Uldaman Quebrada"] = {
1311071,
},
["[DNT] I dropped you"] = {
1311076,
},
["Prego Afiado"] = {
1311136,
},
["[DNT] I dropped you 2.0"] = {
1311188,
},
["Peçonha Potente"] = {
1311516,
1311521,
1311524,
},
["[DNT] Energy To Zero"] = {
1311538,
},
["Indumentária: Almofre Preto do Contador de Histórias"] = {
1311548,
},
["Indumentária: Almofre Escuro do Contador de Histórias"] = {
1311549,
},
["Indumentária: Almofre Verde do Contador de Histórias"] = {
1311550,
},
["Indumentária: Almofre Carmesim do Contador de Histórias"] = {
1311552,
},
["Indumentária: Almofre Azul do Contador de Histórias"] = {
1311553,
},
["Indumentária: Almofre Marrom do Contador de Histórias"] = {
1311554,
},
["Indumentária: Almofre Branco do Contador de Histórias"] = {
1311555,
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
["Veia da Praga"] = {
1311600,
1311602,
1311609,
1317955,
},
["[DNT] AI Controller"] = {
1311636,
},
["Surto Torrencial"] = {
1311644,
1311679,
},
["Collect a Bunch of Rooms"] = {
1311707,
},
["Evocar Altar de Imersão"] = {
1311713,
},
["Orbe Disruptivo"] = {
1311726,
},
["Impacto Disruptivo"] = {
1311730,
},
["Orbe da Disrupção"] = {
1311747,
1311750,
1311752,
},
["Tirando a Poeira das Mãos"] = {
1311761,
},
["Evocar Arqueiro Esquelético"] = {
1311773,
},
["Erupção Óssea"] = {
1311774,
1311775,
},
["Maldição da Cooperação"] = {
1311795,
1311798,
1311800,
},
["Controlador do Vínculo da Máscara"] = {
1311796,
},
["Gerenciador de Batalha"] = {
1311811,
1311813,
1311816,
},
["Coletar Fio Peçonhento"] = {
1311824,
},
["Coletar Glóbulo Peçonhento"] = {
1311828,
},
["Coletar Cogumelo de Atal'Utek Pungente"] = {
1311831,
},
["Coletar Hera de Atal'Utek"] = {
1311833,
},
["Ringue de Sangue"] = {
1311843,
1311861,
1311867,
1330825,
1330826,
1330827,
},
["Carniceiro Anímato"] = {
1311846,
1311847,
},
["Anímato"] = {
1311855,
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
["Coletar Pergaminho de Parede Ritualístico Agourento"] = {
1311878,
},
["[DNT] THIS IS A TEST"] = {
1311905,
},
["Ondas Escuras"] = {
1311923,
1311933,
},
["Pedra de Regresso do Criassombras"] = {
1311934,
},
["Entrar no Modo História do Raide Abismo Peçonhento"] = {
1311939,
},
["Coletar Baú Corrosivo"] = {
1311944,
},
["[DNT]Targeting CD"] = {
1311959,
},
["Comilança Hedônica"] = {
1311969,
},
["Coletar Lenda do Primeiro Chefe Guerreiro"] = {
1311970,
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
["Estágio 2 Completo"] = {
1312000,
},
["Expressão de Enterrada de Ovo de Tenebrescama Aleatória"] = {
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
["Luz de Jan'alai"] = {
1312018,
},
["[DNT] Shielded by Darkness"] = {
1312023,
},
["Rugido da Alma"] = {
1312028,
},
["[DNT] Look At"] = {
1312029,
},
["Choque de Fogo"] = {
1312030,
},
["[DNT] Look At - AIAdvert - Social - Conversation Advertise"] = {
1312058,
},
["Cascata de Fogo"] = {
1312068,
1312072,
1312073,
1312075,
1312076,
1312077,
},
["Primeira Transição"] = {
1312088,
1312094,
},
["[DNT] Wave Event bypass"] = {
1312100,
},
["Véu Espiritual"] = {
1312131,
},
["Substituir Cor da Barra de Mana - Sagrado"] = {
1312135,
},
["[DNT] No More Spells"] = {
1312136,
},
["Ácidos Explosivos"] = {
1312138,
1312139,
1312140,
1312141,
1312142,
1312143,
},
["Batida Despertante"] = {
1312146,
1312148,
},
["[DNT]Summon Half-Finished Mummy"] = {
1312147,
},
["Gema Rançosa"] = {
1312150,
},
["Coletar Apanhador de Sonhos Imbuído em Ânima"] = {
1312186,
},
["[DNT] Shovel"] = {
1312239,
},
["[DNT] Lantern"] = {
1312247,
},
["Coletar Pilar Forjado a Luz Protegido"] = {
1312254,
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
["Cobertura Miasmática"] = {
1312366,
},
["Lâminas Divinas"] = {
1312377,
1312379,
1312382,
1312383,
},
["Postura de Ataque"] = {
1312389,
},
["Purificando as câmaras"] = {
1312393,
},
["Escudo Defeituoso"] = {
1312409,
1317213,
1317215,
1317216,
},
["[DNT] Proximity Bubble"] = {
1312415,
},
["Sobrecarregar Motor"] = {
1312418,
},
["Seguidor da Máscara"] = {
1312419,
1312422,
},
["[DNT] Shadow Tumor Lockout"] = {
1312421,
},
["Detonação Sísmica"] = {
1312423,
1312481,
1313027,
1313484,
},
["Infusão Suprema [PH]"] = {
1312426,
},
["Preparando Teleporte"] = {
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
["Embalsamar"] = {
1312569,
},
["[DNT] Targeted"] = {
1312601,
},
["Ula'tek Death Cosmetic"] = {
1312638,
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
["Coletar Holotela Forjada a Luz Decorativa"] = {
1312748,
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
["Comandar Constructos"] = {
1312848,
1312911,
},
["Ritual Embalsamador"] = {
1312850,
},
["Coletar Vela de Noturnália Simples"] = {
1312906,
},
["Portal da Alma"] = {
1312937,
},
["Coletar Vela de Noturnália Encantada"] = {
1312941,
},
["Coletar Vela dos Sangra-coração"] = {
1312944,
},
["Coletar Espantalho Assustador"] = {
1312952,
},
["Coletar Lanterna de Abóbora Sorridente com Luz de Vela"] = {
1312960,
},
["Coletar Lanterna de Abóbora Sorridente Apagada"] = {
1312978,
},
["Olhando para Você"] = {
1312989,
},
["Coletar Chapéu de Bruxa com Fivela"] = {
1312990,
},
["Ira Impetuosa"] = {
1312998,
},
["Coletar Caveira Fulgurante de Luz Eterna"] = {
1313001,
},
["Coletar Marcações Rituais dos Sangra-coração"] = {
1313004,
},
["Coletar Estandarte dos Sangra-coração Agourento"] = {
1313006,
},
["Coletar Apanhador de Ruínas dos Sangra-coração Elaborado"] = {
1313008,
},
["Coletar Apanhador de Ruínas dos Sangra-coração"] = {
1313011,
},
["Visual de Rocha"] = {
1313032,
1313485,
},
["Coletar Estandarte Forjado a Luz Pendente"] = {
1313036,
},
["Coletar Holotorre Forjada a Luz"] = {
1313038,
},
["Coletar Holobarricada Forjada a Luz"] = {
1313040,
},
["Coletar Holoparapeito Forjado a Luz"] = {
1313042,
},
["Coletar Holoescudo Forjado a Luz"] = {
1313045,
},
["Coletar Altar Trabalhado em Pedra Dourado"] = {
1313048,
},
["Coletar Forja da Luz Rebrilhante"] = {
1313050,
},
["Coletar Luminária de Argunita Pendente"] = {
1313052,
},
["Coletar Arandela de Argunita"] = {
1313054,
},
["Coletar Luminária de Argunita de Chão"] = {
1313056,
},
["Coletar Bancada de Trabalho do Artífice de Eredath"] = {
1313058,
},
["Coletar Armazenamento de Cristal de Argunita"] = {
1313060,
},
["Coletar Suprimento de Argunita Bruta"] = {
1313062,
},
["Coletar Suprimento de Argunita Entalhada"] = {
1313064,
},
["Coletar Lata Forjada a Luz Cintilante"] = {
1313066,
},
["Coletar Mó Forjada a Luz Rebrilhante"] = {
1313068,
},
["Coletar Sinalizador de Recuo Forjado a Luz"] = {
1313070,
},
["Coletar Painel de Controle Forjado a Luz"] = {
1313073,
},
["Coletar Réplica da Coroa do Triunvirato"] = {
1313075,
},
["Coletar Cristal de Argunita Dourado"] = {
1313077,
},
["Coletar Cristal de Argunita Celadão"] = {
1313079,
},
["Coletar Cristal de Argunita Ametista"] = {
1313081,
},
["Coletar Ladrilho de Empirita Reforçado"] = {
1313083,
},
["Coletar Rolo de Teceluma Decorativo"] = {
1313085,
},
["Coletar Anel-mana Solar"] = {
1313087,
},
["Coletar Estandarte Forjado a Luz Cerimonial"] = {
1313089,
},
["Coletar Mesa de Trabalho de Eredath"] = {
1313091,
},
["[DNT] No Spells After Fight"] = {
1313122,
},
["União das Trevas"] = {
1313123,
1313125,
1313126,
},
["Reconvocação Vindicaar"] = {
1313124,
},
["[DNT] Venom Channel"] = {
1313132,
1313133,
1313134,
},
["Selado por Peçonha"] = {
1313135,
},
["Coletar Chapéu de Bruxa Araneiforme"] = {
1313159,
},
["Coletar Balde de Pegar Maçãs"] = {
1313172,
},
["Coletar Lanterna de Abóbora Estridente com Luz de Vela"] = {
1313175,
},
["Coletar Lanterna de Abóbora Ôgrica com Luz de Vela"] = {
1313177,
},
["Coletar Balde de Doces Cheio"] = {
1313179,
},
["Coletar Lanterna de Abóbora Estridente Apagada"] = {
1313181,
},
["Coletar Lanterna de Abóbora Ôgrica Apagada"] = {
1313184,
},
["Coletar Marcações Rituais dos Sangra-coração Elaboradas"] = {
1313186,
},
["Coletar Altar dos Sangra-coração Agourento"] = {
1313188,
},
["Coletar Círculo de Pedra dos Sangra-coração"] = {
1313190,
},
["Coletar Estandarte dos Sangra-coração"] = {
1313192,
},
["Marca de Ula'tek"] = {
1313213,
},
["[DNT] Vignette - Anise Bromel"] = {
1313214,
},
["[DNT] Vignette - Katarina Ovinya"] = {
1313215,
},
["Coletar Efígie dos Sangra-coração Iminente"] = {
1313216,
},
["[DNT] Cycle Scenario Propping"] = {
1313251,
},
["Esmagador Entalhado em Pedra"] = {
1313280,
},
["Saltador do Sonho Outonal"] = {
1313284,
},
["[DNT] Teach Flightpaths"] = {
1313285,
},
["Kill Credit: Ula'tek Defeated"] = {
1313308,
},
["Mata de Espinho-verde"] = {
1313323,
},
["Bosque da Corte Noturna"] = {
1313325,
},
["Retiro Sombrio"] = {
1313326,
1318344,
1318345,
},
["Expedição da Vigília Cinzenta"] = {
1313327,
},
["Caldeirão Tenebrescama"] = {
1313355,
},
["Vigilante de Madeira Pata Sombria"] = {
1313363,
},
["Graça Sagrada"] = {
1313377,
1313427,
1313430,
},
["Coletar Pepe Espantalho"] = {
1313383,
},
["Coletar Cabeça do Cavaleiro Horrenda"] = {
1313385,
},
["Sangue Ralo"] = {
1313422,
1314178,
1314273,
},
["Indumentária: Vestuário do Contrabandista Drustvar"] = {
1313434,
},
["Indumentária: Vestuário do Contrabandista Marítimo"] = {
1313435,
},
["Indumentária: Vestuário do Contrabandista das Docas"] = {
1313436,
},
["Indumentária: Paramentos de Patrulheiro da Aldeia"] = {
1313437,
},
["[DNT] Fresh Meat Blood Decal"] = {
1313441,
},
["Punhado de Balas"] = {
1313454,
},
["[DNT] Soloability Active"] = {
1313466,
},
["[DNT] VFX Ghost Gas Red"] = {
1313468,
},
["Escamapodre Guinchante"] = {
1313473,
},
["Investida Perfurante"] = {
1313492,
1313498,
1313501,
1313581,
1313631,
1313634,
1313637,
1320759,
},
["Holojunção Draeneica"] = {
1313520,
},
["Forja da Luz Rebrilhante"] = {
1313521,
},
["Bancada de Trabalho do Artífice de Eredath"] = {
1313522,
},
["Rolo de Teceluma Decorativo"] = {
1313524,
},
["Lata Forjada a Luz Cintilante"] = {
1313525,
},
["Luminária de Argunita Pendente"] = {
1313526,
},
["Sinalizador de Recuo Forjado a Luz"] = {
1313527,
},
["Peçonha Ingerida"] = {
1313529,
},
["Expulsão Acidífera"] = {
1313531,
},
["Pesadelos Errantes"] = {
1313564,
1313565,
1313567,
},
["Demolição de Rocha"] = {
1313573,
},
["[DNT] Chop Wood"] = {
1313590,
},
["Coletar Animumelo Feério"] = {
1313595,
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
["Indumentária: Colete Outono do Provedor"] = {
1313607,
},
["Indumentária: Traje Formal do Provedor"] = {
1313608,
},
["Indumentária: Colete Marinho do Provedor"] = {
1313609,
},
["Indumentária: Colete Carvalho do Provedor"] = {
1313610,
},
["Indumentária: Colete Acinzentado do Provedor"] = {
1313611,
},
["Indumentária: Colete Vinho do Provedor"] = {
1313612,
},
["[DNT] Bar Sweep"] = {
1313635,
},
["Coletar Fachada de Celeiro de Cerro Oeste Outonal"] = {
1313651,
},
["Coletar Fachada de Celeiro de Cerro Oeste Primaveril"] = {
1313655,
},
["Coletar Janela de Noite de Arroio da Lua Antiga"] = {
1313663,
},
["Gestação Rastejante"] = {
1313754,
},
["Feitiço Genérico"] = {
1313755,
1313966,
},
["Peçonha Fervilhante"] = {
1313757,
1313758,
1315342,
1315343,
},
["Garras de Akil'zon"] = {
1313759,
1313761,
1319080,
1319081,
},
["Peste Atroz"] = {
1313769,
1316099,
},
["[DNT] Intro Sequence"] = {
1313780,
1313781,
1313782,
},
["Caminhante Fúngico Guarda-esporo"] = {
1313788,
},
["Lixo Mágico"] = {
1313800,
},
["Integridade da Barreira"] = {
1313802,
},
["Drenar Barreira"] = {
1313803,
1313804,
},
["J'imothy"] = {
1313813,
},
["Gerar Bolsa do Guardachaves Ancestral"] = {
1313829,
1313830,
},
["Tranca e Chave"] = {
1313845,
},
["Rapidez de Akil'zon"] = {
1313862,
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
["Ferocidade de Nalorakk"] = {
1313875,
1313938,
},
["[DNT] Barrel Hold"] = {
1313877,
},
["[DNT] Seta Medonha"] = {
1313909,
},
["[DNT] set seat 1 - 01 AH"] = {
1313930,
},
["Alívio da Fadiga"] = {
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
["Rastreador Fiel do Assassino"] = {
1314164,
},
["Padocamóvel de Motocross Fervente 4000"] = {
1314165,
},
["Padocamóvel de Motocross Fervente 4200"] = {
1314166,
},
["Padocamóvel de Motocross Fervente 4400"] = {
1314168,
},
["Padocamóvel de Motocross Fervente 4600"] = {
1314169,
},
["Mensageiro do Inquisidor"] = {
1314175,
},
["Planapavor Cinzento"] = {
1314189,
},
["Coletar Urzal Expansivo Nathriano"] = {
1314217,
},
["Coletar Urzal Bifurcado Nathriano"] = {
1314219,
},
["Coletar Raiz de Urzal Nathriano Grande"] = {
1314221,
},
["Coletar Raiz de Urzal Nathriano Pequena"] = {
1314223,
},
["Coletar Urzal Folhoso Nathriano"] = {
1314225,
},
["Coletar Sebe de Mata Nathriana"] = {
1314227,
},
["Coletar Pinheiro da Mata da Perdição Solitário"] = {
1314229,
},
["Coletar Topiaria Nathriana Esférica"] = {
1314231,
},
["Coletar Carvalho Pecamancha Nathriano"] = {
1314233,
},
["Coletar Arbusto Pecamancha Nathriano"] = {
1314235,
},
["Coletar Arbusto-garra Nathriano Luzqueimado"] = {
1314237,
},
["Coletar Raiz Nathriana Luzqueimada"] = {
1314239,
},
["Coletar Aglomerado de Heras Pecamancha Nathriano"] = {
1314241,
},
["Coletar Arbusto Pecaspeto do Charco Derradeiro"] = {
1314243,
},
["Coletar Flor de Ânima do Charco Derradeiro"] = {
1314245,
},
["Coletar Chapéu-podre Fúngico Nathriano"] = {
1314247,
},
["Coletar Rosa Nathriana Alva"] = {
1314249,
},
["Coletar Laminarbusto Nathriano Grande"] = {
1314251,
},
["Coletar Brotada de Rubirraiz Nathriana"] = {
1314253,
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
["Reduzido a Cinzas"] = {
1314283,
},
["[DNT] Dissolving"] = {
1314284,
},
["Conduíte de Vento Espiritual"] = {
1314332,
},
["Corda Velha"] = {
1314334,
1314360,
},
["Potencialização Maligna"] = {
1314345,
},
["Conduíte de Terra Espiritual"] = {
1314346,
},
["Conduíte de Fogo Espiritual"] = {
1314350,
1314351,
1327390,
1327392,
1327393,
1327394,
},
["Conduíte de Bruma Espiritual"] = {
1314353,
1314355,
},
["Coletar Lanterna de Parede Anímica Feéria"] = {
1314361,
},
["Mortalha de Halazzi"] = {
1314367,
1314389,
1314390,
},
["[DNT] Bar Tend"] = {
1314385,
},
["Golpes de Falco"] = {
1314402,
1315100,
},
["Coletar Sombrearbusto da Lua Negra Pequeno"] = {
1314477,
},
["Coletar Arbusto de Valuum Superdesenvolvido"] = {
1314479,
},
["Coletar Escama-folha do Charco Verdejante"] = {
1314481,
},
["Coletar Nenúfar Estelar Adulto"] = {
1314483,
},
["Coletar Faia Embaari"] = {
1314485,
},
["Coletar Salgueiro da Lua Negra Alvo"] = {
1314487,
},
["Coletar Floração do Pântano da Noite Agrupada"] = {
1314490,
},
["Coletar Sebe de Karabor Curvada"] = {
1314492,
},
["Coletar Sebe de Karabor Elaborada"] = {
1314494,
},
["Coletar Sebe de Karabor"] = {
1314496,
},
["Coletar Floração de Lírio da Sombra"] = {
1314498,
},
["Coletar Reluvagem do Bosque da Penumbra"] = {
1314500,
},
["Coletar Faia de Karabor"] = {
1314502,
},
["Coletar Salgueiro da Lua Negra Verdejante"] = {
1314504,
},
["Coletar Faia de Quedaluna"] = {
1314506,
},
["[DNT] Fountain Channeling"] = {
1314518,
1314521,
},
["Barreira da Tempestade"] = {
1314519,
},
["[DNT] Mod Max Health 99%"] = {
1314595,
},
["Coleta Bigorna Movida a Ânima"] = {
1314605,
},
["Coleta Signo Noctifeério Restaurado"] = {
1314607,
},
["Coletar Flor-lanterna Feéria"] = {
1314610,
},
["Coletar Arbusto-do-bosque Celestial"] = {
1314612,
},
["Coletar Estandarte de Guerra Vulperino"] = {
1314614,
},
["Coletar Folha-de-sonho Celestial Florescente"] = {
1314616,
},
["Coletar Mesa de Lunagalho Feéria"] = {
1314618,
},
["Coletar Lunavinha Cintilante Pequena"] = {
1314620,
},
["Coletar Caravana Vulperina de Madeira"] = {
1314622,
},
["Coletar Barricada Improvisada do Nômade Danificada"] = {
1314624,
},
["Coletar Pilha de Folhas do Bosque Selvagem"] = {
1314626,
},
["Coletar Casulo Lunagalho Feério"] = {
1314628,
},
["Coletar Samambaia do Bosque Selvagem Exuberante"] = {
1314630,
},
["Coletar Cabaça de Água Retorcida do Nômade"] = {
1314632,
},
["Coletar Lanterna de Aço do Nômade"] = {
1314634,
},
["Coletar Grelha de Fogueira de Acampamento do Nômade"] = {
1314636,
},
["Coletar Utensílios de Servir do Nômade"] = {
1314638,
},
["Coletar Almofada Vulperina Vermelha Longa"] = {
1314640,
},
["Coletar Caixa Postal Vulperina"] = {
1314642,
},
["Coletar Almofada Circular do Nômade"] = {
1314644,
},
["Coletar Pergaminho Lunagalho Feério"] = {
1314646,
},
["Coletar Forja de Aço do Nômade"] = {
1314648,
},
["Coletar Barricada Improvisada do Nômade Fortificada"] = {
1314650,
},
["Coletar Almofariz e Pilão do Nômade"] = {
1314652,
},
["Coletar Tigela de Servir com Tampa do Nômade"] = {
1314654,
},
["Coletar Tigela de Servir do Nômade"] = {
1314656,
},
["Coletar Jarro de Pedra do Nômade"] = {
1314658,
},
["Coletar Conjunto de Tigelas do Nômade"] = {
1314660,
},
["Coletar Barricada Improvisada do Nômade Reforçada"] = {
1314662,
},
["Coletar Poleiro do Urubu Vazio"] = {
1314664,
},
["Coletar Pergaminho Vulperino Fechado"] = {
1314666,
},
["Coletar Poste de Luz de Madeira do Nômade"] = {
1314668,
},
["Coletar Cabaça de Água Desgastada do Nômade"] = {
1314670,
},
["Coletar Cabaça de Água do Nômade"] = {
1314672,
},
["Coletar Mesa de Madeira do Nômade"] = {
1314674,
},
["Coletar Urna de Pedra do Nômade"] = {
1314676,
},
["Coletar Conjunto de Refeição do Nômade"] = {
1314678,
},
["Coletar Almofada Vulperina Azul"] = {
1314680,
},
["Coletar Almofada Vulperina Preta"] = {
1314682,
},
["Coletar Broto de Semente-estrela"] = {
1314684,
},
["Coletar Semente Selvagem Dormente"] = {
1314686,
},
["Coletar Caravana Vulperina Ornada"] = {
1314688,
},
["Coletar Semente Selvagem Pendente"] = {
1314690,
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
["Indumentária: Vestuário Lendário de Rexxar"] = {
1314712,
},
["[DNT] Ritual Summon"] = {
1314714,
1314746,
},
["Viajor Abençoado pelos Loas"] = {
1314715,
},
["Coletar Bigorna do Ferreiro da Caravana"] = {
1314719,
},
["Coletar Portão Lunagalho Feério"] = {
1314725,
},
["Coletar Árvore do Bosque Selvagem Inclinada"] = {
1314730,
},
["Coletar Hera do Bosque Selvagem Pendente"] = {
1314732,
},
["Coletar Lunagalho Celestial Exuberante"] = {
1314734,
},
["Coletar Orquídea Celestial Inclinada"] = {
1314736,
},
["Coletar Círculo Animumelo Feério"] = {
1314738,
},
["[DNT] Big Shield"] = {
1314740,
},
["Agressão Desatracada"] = {
1314745,
1314751,
},
["Armamentos dos Loas"] = {
1314756,
},
["[DNT] Den'Zara Death"] = {
1314757,
},
["Armamento Loa Abençoado"] = {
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
["Perplexo"] = {
1314781,
},
["Coletar Tomo do Mar"] = {
1314786,
},
["Coletar Origem do Punho de Prata"] = {
1314796,
},
["Coletar Uma Breve História dos Titãs"] = {
1314801,
},
["Indumentária: Socapa de Entidade do Assombra-bosque"] = {
1314836,
},
["Peçonha Endurecida"] = {
1314837,
},
["Indumentária: Socapa de Entidade do Trilha-gelo"] = {
1314839,
},
["Indumentária: Socapa de Entidade Abrasada"] = {
1314840,
},
["Indumentária: Socapa de Entidade da Aparição de Gelo"] = {
1314841,
},
["[DNT] Teach Taxi Node"] = {
1314843,
},
["Conduítes Espirituais dos Loas"] = {
1314910,
},
["Câmaras do Labirinto"] = {
1314915,
},
["Kindo'jan"] = {
1314916,
1318593,
},
["Enfurecimento Ensanguentado"] = {
1314932,
},
["Graça dos Loas"] = {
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
["Manifestação Amaldiçoada por Bagata"] = {
1315041,
},
["Erupção de Praga"] = {
1315048,
1315049,
1315050,
},
["[DNT] Zzyg'ee"] = {
1315081,
},
["Couro de Ferro Ursino"] = {
1315082,
1315094,
1315096,
},
["Olho do Lince"] = {
1315084,
1315099,
1315121,
},
["Golpe de Falco"] = {
1315111,
1315115,
},
["Coletar Aglomerado de Trevos de Nagrand"] = {
1315126,
},
["Coletar Trigo Selvagem de Nagrand"] = {
1315128,
},
["Coletar Árvore Sentinela Jovem"] = {
1315131,
},
["Coletar Árvore Sentinela do Malho Imponente"] = {
1315133,
},
["Coletar Árvore Sentinela Errante"] = {
1315135,
},
["Coletar Carvalho da Floresta dos Espíritos Maduro"] = {
1315137,
},
["Coletar Toco de Carvalho da Floresta dos Espíritos"] = {
1315139,
},
["Coletar Raiz de Árvore Sentinela"] = {
1315141,
},
["Coletar Árvore Sentinela do Despenhadeiro Pétreo"] = {
1315143,
},
["Coletar Lírio de Kalandrios"] = {
1315145,
},
["Coletar Planta de Vagem de Aborius"] = {
1315147,
},
["Coletar Rocha Musgosa de Gordawg"] = {
1315149,
},
["Coletar Hera-coração de Nagrand"] = {
1315151,
},
["Coletar Árvore Sentinela do Celicanto"] = {
1315153,
},
["Coletar Gramado de Incineratus"] = {
1315155,
},
["[DNT] Gloombomb"] = {
1315157,
},
["Consumido por ressentimento"] = {
1315202,
},
["Incunábulo da Matriarca"] = {
1315208,
},
["Asas da Matriarca"] = {
1315209,
},
["Glifo de Asas da Matriarca"] = {
1315210,
},
["Salto Duplo!"] = {
1315219,
},
["Ataques Inimigos Interrompidos"] = {
1315220,
},
["Lançamentos com Apertar e Segurar"] = {
1315221,
},
["[DNT] Mansion Road - Shrine Storm"] = {
1315262,
},
["Ocultos na névoa"] = {
1315266,
},
["[DNT] Shared Entrance Tooltip - Normal"] = {
1315274,
},
["Frenesi Caótico"] = {
1315278,
1315279,
1315293,
},
["Bigorna Movida a Ânima"] = {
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
["Pergaminho Lunagalho Feério"] = {
1315335,
},
["Coletar Solo da Floresta de Floretérnia"] = {
1315337,
},
["Fantasma Claudicante"] = {
1315370,
1315371,
1315374,
},
["Zyg'ee"] = {
1315373,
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
["[DNT] Kindo Fanfare"] = {
1315424,
},
["Grelha de Fogueira de Acampamento do Nômade"] = {
1315426,
},
["[DNT] FlySleep"] = {
1315429,
},
["Sobrepujar!"] = {
1315430,
1315431,
1315432,
},
["Balde de Pegar Maçãs"] = {
1315433,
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
["Chapéu de Bruxa Araneiforme"] = {
1315440,
},
["[DNT] Clone Summoner, Ghostly"] = {
1315442,
},
["Almofada do Nômade Circular"] = {
1315445,
},
["Pergaminho Vulperino Fechado"] = {
1315465,
},
["Forja de Aço do Nômade"] = {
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
["Estourado!"] = {
1315489,
},
["Coletar Piranha Importada Misteriosa"] = {
1315492,
},
["[DNT] Bomb Crate Lit"] = {
1315499,
},
["Mãos dos Perdidos"] = {
1315509,
},
["[DNT] Clear Cosmetic Auras"] = {
1315522,
},
["Coletar Estátua \"Orgulho de Ventobravo\""] = {
1315529,
},
["Spectral Coils"] = {
1315542,
1315543,
1315544,
1315545,
1315546,
1315547,
1315548,
1315549,
1315702,
1315705,
1315706,
},
["Passo Sangrento"] = {
1315558,
1315559,
1315560,
},
["[DNT] Crucible - Void Shrine Death"] = {
1315658,
},
["Coletar Murloc de Pelúcia Estimado"] = {
1315668,
},
["Coletar Lontruk de Pelúcia Estimado"] = {
1315670,
},
["Coletar Lontruuuuuuk de Pelúcia Estimado"] = {
1315672,
},
["Coletar Pato da Sorte de Pelúcia de Lillistrasza"] = {
1315674,
},
["Coletar Boneca de Pelúcia Estimada"] = {
1315676,
},
["Pato da Sorte de Pelúcia de Lillistrasza"] = {
1315691,
},
["Evocar Zah'ran"] = {
1315704,
},
["Lontruk de Pelúcia Estimado"] = {
1315719,
},
["Provação da Alma"] = {
1315721,
},
["Lontruuuuuuk de Pelúcia Estimado"] = {
1315728,
},
["Recarga de Troca do Assento à Direita"] = {
1315743,
},
["Recarga de Troca do Assento à Esquerda"] = {
1315745,
},
["Boneca de Pelúcia Estimada"] = {
1315757,
},
["[DNT] Periodic Eye Spawn"] = {
1315762,
},
["Murloc de Pelúcia Estimado"] = {
1315766,
},
["Coletar Pintura \"Gnoma Lisa\""] = {
1315776,
},
["Nova de Aranhas"] = {
1315833,
},
["Introdução de Salto de Aranha"] = {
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
["Decreto de Shadra"] = {
1315949,
1316401,
1316411,
1316419,
},
["Coletar Grelha de Fogo Aberto Amani"] = {
1315975,
},
["Coletar Vela de Bagata Amani"] = {
1315977,
},
["Coletar Mural Amani Ancestral"] = {
1315979,
},
["Tocando tambor"] = {
1315981,
},
["Coletar Arandela Amani Corroída"] = {
1315982,
},
["Coletar Canoa Amani Com Presas"] = {
1315984,
},
["Coletar Garrafa de Grogue de Boralus"] = {
1316040,
},
["[DNT] Spawn Visuals - Murloc"] = {
1316060,
},
["Transformação da Mascote de Rexxar"] = {
1316093,
},
["Moeda de Reabastecimento de Valdrakken"] = {
1316100,
},
["Disfarce de Misha"] = {
1316155,
},
["Disfarce de Bufo"] = {
1316156,
},
["Coletar Placa Sinalizadora Kyriana"] = {
1316161,
1316245,
},
["Coletar Hera Carmesim Arqueada"] = {
1316163,
},
["Coletar Raiz Carmesim Pervertida"] = {
1316165,
},
["Coletar Aglomerado de Chapéu-opalino de Drustvar"] = {
1316167,
},
["Coletar Toco de Carvalho Carmesim Curto"] = {
1316169,
},
["Coletar Erva-de-túmulo Murcha"] = {
1316171,
},
["Coletar Chapéu-de-prateleira de Drustvar"] = {
1316173,
},
["Coletar Pinheiro da Estrada Alta Atálgido"] = {
1316175,
},
["Coletar Samambruxa de Drustvar Exuberante"] = {
1316177,
},
["Coletar Carvalho Carmesim Dessecado"] = {
1316179,
},
["Coletar Carvalho Carmesim Grande"] = {
1316181,
},
["Coletar Carvalho de Drustvar Escarlate"] = {
1316183,
},
["Coletar Troncoespinho de Drustvar Escarlate"] = {
1316185,
},
["Coletar Toco de Carvalho de Drustvar Curto"] = {
1316187,
},
["Coletar Tapete de Folhas de Drustvar"] = {
1316189,
},
["Coletar Aglomerado de Folhas de Drustvar"] = {
1316191,
},
["Coletar Barril de Madeira-osso Aberto"] = {
1316193,
},
["Coletar Espeto Maldraxxi Ossificado"] = {
1316195,
},
["Coletar Cadeira de Encosto Alto de Madeira-osso"] = {
1316197,
},
["Coletar Cristal de Ânima Maldraxxi"] = {
1316199,
},
["Coletar Treliça de Proteção Maldraxxi"] = {
1316201,
},
["Coletar Crânio de Fera Cornífera Maldraxxi"] = {
1316203,
},
["Coletar Biblioteca do Lich Levitante"] = {
1316205,
},
["Coletar Pergaminho do Lich Suspenso"] = {
1316207,
},
["Coletar Lótus Elísio Exuberante"] = {
1316209,
},
["Coletar Cardiolótus Elísio"] = {
1316211,
},
["Coletar Coroa-régia Elísia Verdejante"] = {
1316213,
},
["Coletar Erva-de-lago Elísia Esparsa"] = {
1316215,
},
["Coletar Pluma-celeste Elísia Levada pelo Vento"] = {
1316217,
},
["Coletar Arbusto Elísio Levado pelo Vento"] = {
1316219,
},
["Coletar Celestera Elísia Pendente"] = {
1316221,
},
["Coletar Arbusto de Sinoflora Elísio Exuberante"] = {
1316223,
},
["Coletar Bulboflora Elísia"] = {
1316225,
},
["Coletar Lírio Elísio Exuberante"] = {
1316227,
},
["Coletar Salgueiro Elísio Levado pelo Vento"] = {
1316229,
},
["Coletar Espiralflora Elísia Alada"] = {
1316231,
},
["Coletar Lírio d'Água Elísio Radiante"] = {
1316233,
},
["Coletar Grama Elísia Levada pelo Vento"] = {
1316235,
},
["Coletar Fronde-celeste Elísia"] = {
1316237,
},
["Coletar Forno Kyriano Movido a Ânima"] = {
1316239,
},
["Coletar Clâmides Kyrianas Estreitas"] = {
1316241,
},
["Coletar Efígie de Mordomo Kyriano"] = {
1316243,
},
["Coletar Relicário Kyriano Rúnico"] = {
1316247,
},
["Coletar Estandarte Kyriano Cerimonial"] = {
1316249,
},
["Coletar Plataforma de Vidro Kyriana Ornada"] = {
1316251,
},
["Coletar Cavalete Alquímico dos Venthyr"] = {
1316253,
},
["Coletar Jarro de Ânima do Confessor"] = {
1316255,
},
["Coletar Estante de Livros Arqueada Pecádia"] = {
1316257,
},
["Coletar Forca do Pecador"] = {
1316259,
},
["Coletar Prisão do Pecador de Revendreth"] = {
1316261,
},
["Coletar Janela Nathriana"] = {
1316263,
},
["Coletar Cerca de Venthyr"] = {
1316265,
},
["Coletar Poste de Cerca de Venthyr"] = {
1316267,
},
["Coletar Mesa de Jantar Pecádia"] = {
1316269,
},
["Coletar Janela do Retiro Sombrio Pequena"] = {
1316271,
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
["Coletar Poça de Lava Obsidiana"] = {
1316298,
},
["[DNT] Abandon Vehicle and Teleport (AOC)"] = {
1316300,
1316301,
},
["[DNT] Hidden Void Shrine"] = {
1316304,
},
["Biblioteca do Lich Levitante"] = {
1316306,
},
["[DNT] Void Corpse"] = {
1316312,
},
["[DNT] Clear Interact Blocker"] = {
1316320,
},
["[DNT] Teleport to Lor'themar"] = {
1316321,
},
["Cavalete Alquímico dos Venthyr"] = {
1316323,
},
["[DNT] Play Drum"] = {
1316326,
},
["[DNT] Gnoll - Work"] = {
1316340,
},
["Redemoinho Tóxico"] = {
1316351,
1316352,
1316353,
1316354,
1316811,
1318637,
},
["Aura de Autoridade"] = {
1316390,
1316391,
},
["Gelo Paralisante"] = {
1316448,
1328989,
1332196,
},
["Deliberação de Shadra"] = {
1316461,
},
["Interaction Test"] = {
1316468,
},
["Julgamento de Shadra"] = {
1316499,
},
["[DNT] Decomposer Flier Channel"] = {
1316502,
},
["[DNT] Push Candy"] = {
1316525,
},
["Coletar Totem Gritante dos Barbatufão"] = {
1316532,
},
["[DNT] NAGA SHRINE - ACTIVATED"] = {
1316538,
1316691,
},
["[DNT] OLD GOD SHRINE - ACTIVATED"] = {
1316539,
1325215,
},
["Peçonha Encantada"] = {
1316541,
},
["[DNT] Decomposer Flier Self Channel"] = {
1316546,
},
["Coletar Iluvelas de Ayada"] = {
1316562,
},
["Coletar Águas do Julgamento das Guardiãs"] = {
1316572,
},
["[DNT] Dream Visuals"] = {
1316593,
},
["Gerar em"] = {
1316603,
1316605,
1316607,
1316608,
},
["[DNT] Summon Mushroom Pad"] = {
1316627,
1316628,
1316630,
1316684,
},
["[DNT] Storm Channel"] = {
1316629,
1325203,
},
["Coletar Almofariz e Pilão do Experimentador Ônix"] = {
1316633,
},
["Coletar Caixotes de Suprimentos da Liga dos Exploradores"] = {
1316635,
},
["Coletar Globo da Liga dos Exploradores"] = {
1316637,
},
["Coletar Lente de Inspeção da Liga dos Exploradores"] = {
1316639,
},
["Coletar Corda Enrolada da Liga dos Exploradores"] = {
1316641,
},
["Coletar Cantil da Liga dos Exploradores"] = {
1316643,
},
["Coletar Cartas de Conclave Goblínico Espalhadas"] = {
1316645,
},
["Coletar Baralho de Conclave Goblínico"] = {
1316648,
},
["Coletar Conjunto de Dados de Goblins & Grômulos"] = {
1316650,
},
["Coletar Dado de Quatro Faces de Goblins & Grômulos"] = {
1316652,
},
["Coletar Caixa de Suprimentos do Cartel Vazia"] = {
1316654,
},
["Coletar Placa em Forma de Escudo de Inframina Iluminada"] = {
1316656,
},
["Coletar Lanterna à Luz de Velas de Suramar Levitante"] = {
1316658,
},
["Coletar Cachepot de Arco Voltaico de Suramar"] = {
1316660,
},
["Coletar Travessa de Banquete de Suramar"] = {
1316662,
},
["Coletar Quadro de Pesquisa da Arcanista"] = {
1316664,
},
["Coletar Estátua da Tenacidade do Bosque Onírico"] = {
1316666,
},
["Coletar Estátua da Ferocidade do Bosque Onírico"] = {
1316668,
},
["Coletar Estátua do Equilíbrio do Bosque Onírico"] = {
1316670,
},
["Coletar Estátua do Recrescimento do Bosque Onírico"] = {
1316672,
},
["Coletar Arandela de Kraken de Trovamare"] = {
1316674,
},
["Trovão Troante"] = {
1316716,
},
["[DNT] Knock Up"] = {
1316738,
},
["Filamentos de Óbito"] = {
1316742,
1316747,
1316750,
1316784,
},
["Maldição de Desespero"] = {
1316782,
},
["[DNT] Seasworn Ritual"] = {
1316789,
},
["Barragem de Peçonha"] = {
1316807,
1316808,
},
["[DNT] 12.1.5 Labyrinth - Door - Final Boss Room - Area Trigger - Error"] = {
1316817,
},
["[DNT] 12.1.5 Labyrinth - Door - Final Boss Room - Area Trigger - Party Memebr - Error"] = {
1316819,
1320830,
},
["Pisada Divina"] = {
1316820,
1316821,
},
["Onda da Convicção"] = {
1316822,
1316823,
1316824,
1316854,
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
["[DNT] 12.1.5 Labyrinth - (1) Door - Final Boss Room - Chamber Counter - Visual - 1)"] = {
1316867,
},
["[DNT] Area Trigger Visual Tester"] = {
1316874,
},
["[DNT] 12.1.5 Labyrinth - (2) Door - Final Boss Room - Chamber Counter - Visual - 2)"] = {
1316882,
},
["[DNT] 12.1.5 Labyrinth - (3) Door - Final Boss Room - Chamber Counter - Visual - 3)"] = {
1316883,
},
["[DNT] 12.1.5 Labyrinth - (4) Door - Final Boss Room - Chamber Counter - Visual - 4)"] = {
1316884,
},
["[DNT] 12.1.5 Labyrinth - (5) Door - Final Boss Room - Chamber Counter - Visual - 5)"] = {
1316885,
},
["[DNT] 12.1.5 Labyrinth - (6) Door - Final Boss Room - Chamber Counter - Visual - 6)"] = {
1316886,
},
["[DNT] 12.1.5 Labyrinth - (7) Door - Final Boss Room - Chamber Counter - Visual - 7)"] = {
1316887,
},
["[DNT] 12.1.5 Labyrinth - (8) Door - Final Boss Room - Chamber Counter - Visual - 8)"] = {
1316888,
},
["[DNT] 12.1.5 Labyrinth - (9) Door - Final Boss Room - Chamber Counter - Visual - 9)"] = {
1316889,
},
["[DNT] Blood Rain"] = {
1316944,
},
["[DNT] AreaTrigger Spell"] = {
1316948,
},
["[DNT] Hidden - Void Shrine - Complete (Void Missiles)"] = {
1316983,
},
["[DNT] Hidden - Void Shrine - Complete"] = {
1316987,
},
["Marcar como Mau"] = {
1316988,
},
["Drust - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1317014,
},
["Acerto Crítico Amaldiçoado por Peçonha"] = {
1317036,
},
["Coletar Grande Lustre de Dalaran"] = {
1317203,
},
["Coletar Pacote Premium, Postagem Paga"] = {
1317210,
},
["Mass Gestation"] = {
1317237,
},
["[DNT] Hidden - Void Shrine - Complete (Ringing Bell)"] = {
1317267,
1317277,
1318157,
1324910,
},
["Garra de Peçonha"] = {
1317308,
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
["Armamento do Loa Venerado"] = {
1317337,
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
["Quadro de Pesquisa do Arcanista"] = {
1317428,
},
["Fragmento de Alma Mítico"] = {
1317439,
},
["Lança do Espreitador"] = {
1317449,
},
["Coletar Runa de Fogovil do Clã da Lua Negra"] = {
1317453,
},
["Coletar Runa de Estrela Negra do Clã da Lua Negra"] = {
1317455,
},
["Coletar Poste de Luz da Cidadela do Crepúsculo"] = {
1317495,
},
["Coletar Círculo de Runas do Caça-magos Lazúli"] = {
1317510,
},
["Ascendência Amaldiçoada por Peçonha"] = {
1317581,
1317582,
},
["[DNT] Death Checker"] = {
1317585,
},
["Coletar Baú do Tesouro Clássico"] = {
1317682,
},
["Coletar Fonte Zen de Pandária"] = {
1317689,
},
["Coletar Mesa de Trabalho Encantada de Ayada"] = {
1317701,
},
["Coletar Arco Embaari Ritualístico"] = {
1317707,
},
["Toxic Incubation"] = {
1317723,
},
["Cardioferroada"] = {
1317753,
1317754,
},
["Justicar Déspota"] = {
1317764,
1328137,
},
["[DNT] Shoot Villager"] = {
1317872,
},
["[DNT] Cower"] = {
1317878,
},
["Prece Colérica"] = {
1317884,
},
["[DNT] Die"] = {
1317886,
},
["[DNT] Guard - Kul Tiran - Male"] = {
1317891,
},
["As Minas São Todas Minhas"] = {
1317917,
1317928,
1317935,
1317937,
1317939,
},
["A Mina Faz Bum"] = {
1317950,
},
["[DNT] Crier with Scroll"] = {
1317953,
},
["Proteção de Sombra"] = {
1317994,
1317997,
},
["Caminho Íntegro"] = {
1318019,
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
["Bum do Balacobaco"] = {
1318122,
1318138,
},
["[DNT] Void Shrine - On Enter"] = {
1318141,
1318170,
},
["[DNT] Beg - Looping"] = {
1318142,
},
["Instrumento Estrondoso"] = {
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
["Amarra Tóxica"] = {
1318180,
1318181,
},
["Rastejo Sombrio"] = {
1318195,
1318197,
1318198,
},
["Manifestação de Vime"] = {
1318235,
1318239,
1318283,
1321033,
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
["Bênção de Proteção de Liadrin"] = {
1318298,
},
["[DNT] Gargoyle Loop"] = {
1318354,
},
["[DNT] Ash Vampire Wall Cling"] = {
1318358,
},
["Página Marcada"] = {
1318377,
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
["Obtendo Equipamento Fantasma"] = {
1318403,
},
["[DNT] Vampire Hover"] = {
1318405,
},
["Professions Sparks - Zone Aura: Data Cleanup [DNT]"] = {
1318413,
},
["Fragmento de Alma Heroico"] = {
1318437,
},
["Me deixa solar lendário: Kindo'jan"] = {
1318449,
},
["[DNT] Invis Transform + Stun"] = {
1318451,
},
["[DNT] Jump Charge - Forward - Rat Explosion"] = {
1318452,
},
["A Arcanista"] = {
1318454,
1331604,
},
["O Provedor"] = {
1318455,
1331586,
},
["Negação"] = {
1318467,
1318468,
1320010,
},
["Reestabilização Explosiva"] = {
1318472,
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
["A Antiquária"] = {
1318564,
1331608,
},
["O Escriba"] = {
1318577,
1331606,
},
["Coletar Casa Pastoral Maré Sinistra Assombrada"] = {
1318594,
},
["Égide dos Cavaleiros Sangrentos"] = {
1318606,
1318612,
},
["Jogador Morreu"] = {
1318717,
},
["[DNT] Start Storyteller Conversation"] = {
1318736,
1318739,
},
["Instâncias de Gerar"] = {
1318749,
1318750,
1318751,
1318752,
},
["Ataque Avassalador"] = {
1318796,
},
["[DNT] Wave Event - Ping Spawned Creature"] = {
1318809,
},
["Romper a Terra"] = {
1318810,
1318817,
1318829,
1318831,
1318833,
1318834,
1318858,
},
["Aparecimento Personalizado - Rã"] = {
1318812,
1318845,
},
["Sala do Tesouro do Labirinto"] = {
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
["Aparecimento Personalizado - Aranha"] = {
1318853,
1318854,
},
["[DNT] Conversation: Undead Defeated"] = {
1318862,
},
["Nevoeiro Medonho"] = {
1318872,
1318873,
1318874,
1318876,
},
["Conventículo"] = {
1318891,
1318962,
1318963,
1318964,
1318965,
1318967,
1318969,
1318972,
1318978,
1318979,
1318984,
1318989,
1318990,
1318992,
1318993,
1318996,
1318998,
1319007,
1319052,
1319055,
1319166,
1319167,
1320119,
},
["[DNT] Cleanse Beam"] = {
1318898,
},
["[DNT] Cosmetic Phase Workers"] = {
1318968,
},
["[DNT] Cosmetic Phase Boss"] = {
1318974,
},
["[DNT] Mask Cleansed"] = {
1318980,
},
["[DNT] Cancel Cosmetic Worker Aura"] = {
1318988,
},
["Coven's Spider"] = {
1318991,
},
["[DNT] Ping: Run to Door"] = {
1318997,
},
["Coven's Frogs"] = {
1318999,
},
["Coven's Storm"] = {
1319008,
},
["Flecha Sangrenta"] = {
1319011,
1319015,
1319016,
},
["Hide sword [DNT]"] = {
1319018,
},
["Pepe Espantalho"] = {
1319019,
},
["Coven's Raven"] = {
1319043,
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
["Vórtice Zumbidor"] = {
1319192,
},
["[DNT] OJF - Override Geoset Visibility Test"] = {
1319194,
},
["Grude Tóxico"] = {
1319270,
},
["Runa Vantus: Kith'ix"] = {
1319284,
1319286,
},
["Garras do Império"] = {
1319285,
1319287,
},
["[DNT] Ghost Tank Interact"] = {
1319301,
},
["12.1.0 Acquisition Event - Winds of Mysterious Fortune - Daily Login"] = {
1319312,
},
["Indumentária: Traje Comum de Veludo do Viajante"] = {
1319346,
},
["Indumentária: Traje Comum Carvão do Viajante"] = {
1319347,
},
["Indumentária: Traje Comum de Linho do Viajante"] = {
1319349,
},
["Indumentária: Traje Comum de Lã do Viajante"] = {
1319350,
},
["[DNT] Toad Sleep"] = {
1319372,
},
["Definir Local Seguro"] = {
1319417,
},
["Indumentária: Coleção de Mantos Coloridos do Viajante"] = {
1319448,
},
["Indumentária: Galeria de Máscaras da Bruxa do Bosque Amaldiçoada"] = {
1319449,
},
["Indumentária: Casquetes Literários do Nobre"] = {
1319450,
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
["Boneco da Chave de Cofre Restaurada"] = {
1319581,
},
["[DNT] 12.1.5 Labyrinth - Door - Final Boss Room - Kindo'jan Unlock"] = {
1319738,
},
["Fragmentos de Alma do Labirinto"] = {
1319741,
},
["[DNT] Mass Death Touch"] = {
1319752,
},
["[DNT] Tortollan Souvenirs Cleanup"] = {
1319865,
},
["Chave Amani Arcaica"] = {
1319902,
1319919,
},
["[DNT] Wave Event - Cam Shake"] = {
1319950,
},
["Voltar para Penúria"] = {
1319976,
1327201,
},
["<REUSE>"] = {
1319978,
},
["Coletar Planta-jarro de Zuldazar"] = {
1320032,
},
["Coletar Planta Armadilheira de Zuldazar"] = {
1320034,
},
["Coletar Palmeira-leque Abençoada pelos Loas"] = {
1320036,
},
["Coletar Flor Exuberante de Zuldazar"] = {
1320038,
},
["Coletar Vinha de Emboscada de Zuldazar"] = {
1320040,
},
["Coletar Hera de Estandarte de Zuldazar"] = {
1320042,
},
["Coletar Vinha-raiz de Zuldazar em Espiral"] = {
1320044,
},
["Coletar Vinha-raiz de Zuldazar Agarradora"] = {
1320046,
},
["Coletar Musgo de Parede Zanchuli"] = {
1320048,
},
["Coletar Palmeira de Zuldazar em Floração"] = {
1320053,
},
["Coletar Palmeira de Pa'kul"] = {
1320055,
},
["Coletar Flor-de-crista de Zuldazar"] = {
1320057,
},
["[DNT] NPC Spotlight"] = {
1323981,
},
["Coletar Árvore Coroa-de-espinhos de Zuldazar"] = {
1320059,
},
["Coletar Sortimento de Flor-de-chão de Zuldazar"] = {
1320061,
},
["[DNT] Reverse Blood Beam"] = {
1320118,
},
["[DNT] Channel Storm"] = {
1320165,
},
["Vil"] = {
1320231,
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
["O Comerciante"] = {
1320449,
1331605,
},
["Artífices de Penúria"] = {
1320450,
},
["[DNT] Seasworn Lantern"] = {
1320456,
},
["Alvos Inimigos"] = {
1320481,
},
["Morte e Ressurreição"] = {
1320500,
},
["Experiência e Aumento de Nível"] = {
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
["[DNT] Shared Entrance Tooltip - Veteran"] = {
1320663,
1320664,
1320665,
},
["Habilidade Suprema"] = {
1320712,
},
["Comenda da Singularidade"] = {
1320729,
},
["Drilling Charge [DNT]"] = {
1320740,
},
["Comenda da Tribo Amani"] = {
1320744,
},
["Comenda dos Hara'ti"] = {
1320745,
},
["Comenda da Corte de Luaprata"] = {
1320747,
},
["Comenda das Forças de Zul'jarra"] = {
1320749,
},
["[DNT] Prelit Visual"] = {
1320767,
},
["Estegodonte Ancestral Harmonizado"] = {
1320798,
},
["Estegodonte Ancestral Crepitante"] = {
1320801,
},
["Estegodonte da Selva Troante"] = {
1320802,
},
["Estegodonte Primevo Trovejante"] = {
1320803,
},
["[DNT] Murloc Channel"] = {
1320838,
},
["Ghostly Spawn In [DNT]"] = {
1320841,
},
["Pena de Arrebatamento de Kinduru"] = {
1320854,
},
["(DNT) Unseelie Prince Controller"] = {
1320920,
},
["Bumpe"] = {
1320926,
},
["Lumpe"] = {
1320950,
},
["Grumpe"] = {
1320954,
},
["Frumpe"] = {
1320959,
},
["Cancel Convo and Exit Scenario [DNT]"] = {
1320964,
},
["Arremessar Laço"] = {
1320966,
},
["Amiguinho de Neve Miudinho"] = {
1320982,
},
["Chega de Laços"] = {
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
["Monstro do Reino Drusto"] = {
1321035,
},
["Cápsula de Sementes"] = {
1321047,
1321048,
1321049,
1321050,
1321055,
1321061,
1322984,
},
["[DNT] Area Clear"] = {
1321129,
},
["Gerador"] = {
1321729,
1321793,
1321799,
},
["[DNT] Remove Soulcatcher"] = {
1321736,
},
["[DNT] Funny Death Touch"] = {
1321753,
},
["[DNT] Shoot"] = {
1321837,
1321839,
1321840,
},
["Pântomo Esmaga!"] = {
1321842,
1321872,
},
["Pinheiro Escarpado"] = {
1321852,
1321853,
1321856,
},
["Arrancar Árvore"] = {
1321858,
1321859,
1321925,
},
["[DNT] Thrall Personal Phase"] = {
1321939,
},
["Engenhoca de Bengalinha Doce Movida a Pinho de Inverrrglno"] = {
1321944,
},
["[DNT] Wicker Man Channel"] = {
1321970,
},
["[DNT] Cancel Aura - Agitated Crystal"] = {
1321975,
},
["Coletar O Ornamento da Meia-noite"] = {
1322033,
},
["Coletar Cama da Cabana Aconchegante"] = {
1322035,
},
["Bruma de Sangue"] = {
1322042,
},
["[DNT] Bramble Cooldown"] = {
1322048,
},
["[DNT] Swipe Cooldown"] = {
1322098,
},
["Coletar Caneca da Cabana Aconchegante"] = {
1322105,
},
["[DNT] Exit Labyrinth"] = {
1322117,
},
["Coletar Lareira da Cabana Aconchegante"] = {
1322118,
},
["Coletar Cama de Mascote da Cabana Aconchegante"] = {
1322121,
},
["Coletar Sofá da Cabana Aconchegante"] = {
1322123,
},
["Coletar Meia da Cabana Aconchegante"] = {
1322125,
},
["Coletar Cordão de Luzes Amarelas da Cabana Aconchegante"] = {
1322127,
},
["Coletar Cortina da Cabana Aconchegante"] = {
1322129,
},
["Banhado em Trevas"] = {
1322131,
},
["Coletar Banheira de Hidromassagem da Geada Invernal"] = {
1322132,
},
["Coletar Trono da Geada Invernal"] = {
1322134,
},
["Coletar Sincelo Pequeno da Geada Invernal"] = {
1322136,
},
["Coletar Sincelo Grande da Geada Invernal"] = {
1322138,
},
["Coletar Pedaço de Sincelo da Geada Invernal"] = {
1322141,
},
["Coletar Boneco de Neve da Geada Invernal"] = {
1322144,
},
["Coletar Árvore Nevada da Geada Invernal"] = {
1322146,
},
["Coletar Janela Diurna da Cabana Aconchegante"] = {
1322148,
},
["Coletar Janela Noturna da Cabana Aconchegante"] = {
1322150,
},
["[DNT] 12.1.5 Labyrinth - Door - Area Trigger - Dummy - ZGS"] = {
1322161,
},
["[DNT] Void Rings - 1. Aura Area Trigger"] = {
1322189,
},
["Evocar Bradamortes"] = {
1322193,
},
["[DNT] Head Mason's Tablet"] = {
1322323,
},
["[DNT] Void Rings - 3. Cancel"] = {
1322391,
},
["Torrente Odiosa"] = {
1322494,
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
["Coletar Cordão de Luzes Brancas da Cabana Aconchegante"] = {
1322726,
},
["Coletar Cordão de Luzes Azuis da Cabana Aconchegante"] = {
1322728,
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
["Erupção Maligna"] = {
1322896,
1322906,
1322907,
1322910,
},
["[DNT] Nightmare King Shade"] = {
1322920,
},
["Talho de Cerco"] = {
1322976,
},
["[DNT] Kneeling Corpse"] = {
1323040,
},
["Markeet do Infinito"] = {
1323203,
},
["[DNT] Sound - Test - RTPC - Alternate Power Bar"] = {
1323215,
},
["Coletar Escadas de Madeira em Espiral Invertida"] = {
1323264,
},
["Coletar Cortina Elegante Presa à Esquerda"] = {
1323279,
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
["Tumores Malignos"] = {
1323436,
},
["[DNT] Suppress Speed Limit"] = {
1323443,
},
["Eco Natéolo"] = {
1323444,
1324713,
},
["Vínculo Natéolo"] = {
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
["Aparição"] = {
1323712,
1323713,
1323714,
1323715,
1323716,
1323717,
1323718,
1323719,
1323720,
1323721,
1323722,
1323723,
1323724,
1323725,
1323905,
1323906,
},
["[DNT] Antiquarian Spotlight"] = {
1323896,
},
["Coletar Canhão da Cruzada Escarlate"] = {
1324010,
},
["Coletar Escudo do Cruzado Escarlate"] = {
1324012,
},
["Coletar Tenda de Comando da Cruzada Argêntea"] = {
1324018,
},
["Coletar Estandarte da Cruzada Escarlate"] = {
1324023,
},
["Coletar Altar da Catedral Escarlate"] = {
1324025,
},
["Coletar Bigorna Entalhada Morsana"] = {
1324027,
},
["Coletar Tenda de Campo da Cruzada Argêntea"] = {
1324029,
},
["Coletar Estantes da Biblioteca de Karazhan"] = {
1324032,
},
["Coletar Cenário de Romão e Julianne"] = {
1324037,
},
["Coletar Cenário da Chapeuzinho Vermelho"] = {
1324039,
},
["Coletar Cenário da Jornada de Doroteia"] = {
1324044,
},
["[DNT] Boneguard Idle"] = {
1324052,
},
["Coletar Réplica do Ancião de Pedra"] = {
1324053,
},
["[DNT] Reveal Boneguard"] = {
1324057,
1324076,
},
["Coletar Estátua de Carneiro Ammun'ari"] = {
1324065,
},
["Coletar Estátua de Falcão Rajh'ari"] = {
1324067,
},
["[DNT] Swamp Beast Dissolve Out"] = {
1324086,
1324089,
},
["[DNT] Reverse Drust Missile"] = {
1324091,
},
["Coletar Estátua de Chacal Anub'ari"] = {
1324095,
},
["Coletar Fonte da Pirâmide de Ramkahen"] = {
1324104,
},
["Coletar Fonte do Pescador de Barbatana de Pérola"] = {
1324111,
},
["Coletar Fonte de Lótus Jinyu"] = {
1324113,
},
["Coletar Caixa de Correio Jinyu"] = {
1324115,
},
["Coletar Lampavinha de Barbatana de Pérola"] = {
1324119,
},
["[DNT] Reverse Drust Missiles"] = {
1324132,
},
["Coletar Baú do Tesouro Azsh'ari"] = {
1324133,
},
["Coletar Berço de Ovo de Dragão Valdrakken"] = {
1324141,
},
["Coletar Ovo de Dragão Bronze Decorativo"] = {
1324146,
},
["Ovo de Dragão Negro Decorativo"] = {
1324151,
},
["Coletar Ovo de Dragão Verde Decorativo"] = {
1324153,
},
["Coletar Ovo de Dragão Vermelho Decorativo"] = {
1324155,
},
["Coletar Ovo de Dragão Azul Decorativo"] = {
1324157,
},
["Coletar Travessa do Palácio Eterno"] = {
1324159,
},
["Coletar Pilar da Biblioteca do Palácio Eterno"] = {
1324161,
},
["Coletar Poste de Luz Nazjatari de Vinha-de-coral"] = {
1324163,
},
["Coletar Boneco de Treinamento do Aspirante Kyriano"] = {
1324167,
},
["Coletar Arco do Necrolorde Maldraxxi"] = {
1324170,
},
["Coletar Fonte Noctifeéria Rúnica"] = {
1324172,
},
["Coletar Poste de Luz Venthyr Imbuído em Ânima"] = {
1324174,
},
["Coletar Arco da Passarela de Valdrakken"] = {
1324178,
},
["Coletar Arco de Vidro dos Jardins da Unidade"] = {
1324182,
},
["Coletar Arandela Nautiluz"] = {
1324377,
},
["Coletar Cicatriz de Bagata das Sangra-coração"] = {
1324519,
},
["Coletar Marcador Rúnico com Entalhe Drusto"] = {
1324521,
},
["Coletar Pilar Rúnico com Entalhe Drusto"] = {
1324523,
},
["Coletar Efígie de Vime das Sangra-coração"] = {
1324525,
},
["Coletar Mascarão de Cobre Esquerdo do Sábio das Marés"] = {
1324527,
},
["Coletar Mascarão de Cobre Direito do Sábio das Marés"] = {
1324529,
},
["Coletar Marcações de Bagata das Sangra-coração"] = {
1324532,
},
["Coletar Entalhes de Bagata das Sangra-coração"] = {
1324534,
},
["Coletar Anel de Pedra Rúnica das Sangra-coração"] = {
1324536,
},
["[DNT] Boneguard Summons"] = {
1324589,
1324590,
1329122,
},
["12.1.5 Labyrinth - Chamber 2a - Scenario B - Drop Soul Jars - TSH"] = {
1324613,
},
["Coletar Vela das Sangra-coração"] = {
1324706,
},
["Coletar Apanhador de Bagata das Sangra-coração"] = {
1324709,
},
["Retorno Natéolo"] = {
1324715,
},
["Exclusion {DNT}"] = {
1324800,
},
["Collect Gift Bow"] = {
1324804,
},
["Coletar Pisca-pisca de Véu de Inverno"] = {
1324808,
},
["Coletar Pisca-pisca Longo de Véu de Inverno"] = {
1324813,
},
["Coletar Presente de Véu de Inverno Branco e Grande"] = {
1324817,
},
["Coletar Meia de Véu de Inverno Costurada"] = {
1324823,
},
["Coletar Bengalinha Doce Pequena"] = {
1324828,
},
["Coletar Presente de Véu de Inverno Verde e Pequeno"] = {
1324831,
},
["Coletar Presente de Véu de Inverno Vermelho e Grande"] = {
1324833,
},
["Coletar Presente Embrulhado Vermelho e Dourado"] = {
1324835,
},
["Coletar Presente de Véu de Inverno Vermelho e Pequeno"] = {
1324839,
},
["Coletar Presente Embrulhado Verde e Pequeno"] = {
1324843,
},
["Coletar Cortinas de Teatro Almirantadas"] = {
1324845,
},
["Coletar Cortinas de Teatro Gloriosas"] = {
1324847,
},
["Coletar Cortinas de Teatro Chiques"] = {
1324849,
},
["Coletar Cortinas de Teatro Improvisadas"] = {
1324851,
},
["Coletar Cortinas de Teatro Leves"] = {
1324853,
},
["Coletar Cortinas de Teatro Estudantis"] = {
1324855,
},
["Coletar Cortinas de Teatro Tradicionais"] = {
1324857,
},
["Coletar Cortinas de Teatro Listradas"] = {
1324859,
},
["Coletar Cortinas de Teatro Arruinadas"] = {
1324861,
},
["Coletar Cortinas de Teatro Esfarrapadas"] = {
1324863,
},
["Coletar Poste de Bengalinha Doce com Corda"] = {
1324866,
},
["Coletar Corda de Bengalinha Doce"] = {
1324872,
},
["Coletar Meia de Véu de Inverno Listrada"] = {
1324874,
},
["Coletar Trenó de Inverno Ornado"] = {
1324880,
},
["Coletar Guirlanda de Véu de Inverno"] = {
1324882,
},
["Coletar Presente Embrulhado Preto e Dourado"] = {
1324885,
},
["Runa da Potencialização"] = {
1324888,
},
["Coletar Caixa de Presentes Preta e Dourada"] = {
1324893,
},
["Coletar Laço de Presente Roxo"] = {
1324901,
},
["Runa da Massa Crítica"] = {
1324904,
1325089,
1325140,
1325335,
1325357,
1325402,
1325427,
1325431,
1325432,
1325478,
1325540,
1325553,
1325566,
},
["Coletar Visco de Véu de Inverno"] = {
1324907,
},
["[DNT] Nightmare King Idle"] = {
1325098,
},
["Capítulo de Retiro Sombrio"] = {
1325157,
},
["[DNT] Cancel Tracker"] = {
1325175,
},
["Indumentária: Kit do Caçador Errante"] = {
1325206,
},
["Lendas do Contador de Histórias"] = {
1325221,
1325222,
1325223,
1325224,
},
["Raptor Esquelético Reanimado"] = {
1325226,
},
["Capítulo de Espinho-verde"] = {
1325242,
},
["Capítulo de Vigília Cinzenta"] = {
1325247,
},
["[DNT] Sound Cast - Sad"] = {
1325303,
},
["Direções"] = {
1325378,
1325584,
},
["[DNT] Ambiance"] = {
1325437,
1325684,
1325702,
1326200,
1326219,
},
["Recompensa Cheia de Música"] = {
1325472,
},
["[DNT] Wilds Witch Cosmetic - Crossroads Event - State"] = {
1325581,
},
["[DNT] Wilds Witch Cosmetic - Crossroads Event"] = {
1325591,
},
["Capítulo da Corte da Noite"] = {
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
["Queda de Neve"] = {
1325695,
},
["[DND] Parachute Delay"] = {
1325698,
},
["[DNT] Unnerving Fixation"] = {
1325706,
},
["Presenteado pela Brigada"] = {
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
["Poção de Barreira"] = {
1326211,
1326214,
1331901,
},
["[DNT] Woods Witch - Arena FX"] = {
1326246,
1326254,
},
["[DNT] Woods Witch - Spotlight - Disable Aura"] = {
1326255,
},
["Coletar Vela Vermelha Festiva"] = {
1326321,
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
["Indumentária: Conjunto de Moletom do Greench Vermelho e Verde"] = {
1326630,
},
["[DNT] Wilds Witch - Spawn"] = {
1326631,
1326913,
1326920,
},
["[DNT] Recovered Stolen Present - Canceled"] = {
1326759,
},
["Coletar Espelheira Amaldiçoada do Contador de Histórias"] = {
1326829,
},
["Coletar Espelheira do Contador de Histórias"] = {
1326834,
},
["Coletar Espelheira Sobrenatural"] = {
1326838,
},
["Coletar Espelheira Sanguínea"] = {
1326842,
},
["Coletar Espelheira Bagateada"] = {
1326844,
},
["Coletar Espelheira Feéria"] = {
1326846,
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
["Coletar Pepe Pena Grande"] = {
1326956,
},
["Encantamento de Matagreste"] = {
1327117,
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
["Tomo Minúsculo Bagateado"] = {
1327156,
},
["Surto de Sabedoria Narrada"] = {
1327239,
},
["[DNT] Hide Object"] = {
1327293,
},
["O Destino de Penúria"] = {
1327486,
},
["[DNT] Teleport Finish"] = {
1327643,
},
["[DNT] Ignored By Targeting"] = {
1328378,
},
["Coletar Toca da Cabana Gélida"] = {
1328437,
},
["Coletar Toca da Cabana Aconchegante"] = {
1328439,
},
["[DNT] Crusader Boss Entrance FX"] = {
1328690,
},
["[DNT] Vampire Missile"] = {
1328743,
1330561,
},
["Cerveja Turbulenta"] = {
1328985,
1332154,
1332166,
1332167,
},
["[DNT] Boneguard Spotlight"] = {
1329138,
},
["Coletar Covil Almavil"] = {
1329320,
},
["Coletar Posto Avançado de Ventobravo Forjado a Luz"] = {
1329323,
},
["Indumentária: Armadura de Prata Brutal"] = {
1329374,
},
["Indumentária: Armadura de Ouro Brutal"] = {
1329391,
},
["Indumentária: Armadura de Ferro Brutal"] = {
1329413,
},
["Indumentária: Armadura de Aço Brutal"] = {
1329423,
},
["[DNT] Level Up - Player Choice - Spell Visual"] = {
1329428,
},
["Medo de Aranha"] = {
1329771,
},
["Medo de Ficar Banguela"] = {
1329773,
},
["(PH) Template Maw Power"] = {
1330014,
},
["Tisanas Carregadas"] = {
1330028,
},
["Misturas Fortificantes"] = {
1330031,
},
["[DNT] Start Combat Music"] = {
1330088,
},
["[DNT] End Combat Music"] = {
1330089,
},
["Rastreador de Contagem de Poções"] = {
1330107,
},
["Defesa Motivadora"] = {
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
["Concentração Vampírica"] = {
1331078,
},
["Retribuição Vampírica"] = {
1331080,
},
["Sangue Torrencial"] = {
1331263,
1331266,
1331274,
},
["[DNT] Delayed Aura Cancel"] = {
1331281,
},
["Nevoeiro Feério"] = {
1331313,
1331342,
1331371,
1331372,
},
["Libações Feérias"] = {
1331344,
},
["Portal para Z5"] = {
1331355,
},
["Proteção Feéria"] = {
1331361,
},
["Nevoeiro Revitalizante"] = {
1331367,
1331368,
},
["Nevoeiro Difuso"] = {
1331432,
},
["Nevoeiro Corrosivo"] = {
1331461,
1331462,
},
["Perdido no Nevoeiro"] = {
1331468,
1331470,
},
["Batida Sobrenatural"] = {
1331562,
1331571,
1331579,
},
["Vitalidade Sobrenatural"] = {
1331589,
},
["Orbe de Concentração"] = {
1331600,
1331603,
},
["[DNT] Heart Beat Controller Aura"] = {
1331614,
},
["[DNT] Portal Controller - Selected Portals - Save as Points"] = {
1331626,
},
["Concentração Sobrenatural"] = {
1331714,
},
["Batida Frenética"] = {
1331731,
1331732,
},
["Potencial Desbloqueado"] = {
1331772,
1333366,
},
["[DNT] Event Tutorial Black Out"] = {
1331784,
},
["Tremores do Pavor"] = {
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
["[DNT] Restore"] = {
1332251,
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
["Coletar Estatueta de Renegado de Papelão"] = {
1309251,
},
["Coletar Estatueta de Humano de Papelão"] = {
1309253,
},
["12.1.5 Kithix - Campaign - Epilogue - Lor'themar Zul'jarra Convo (AS)"] = {
1301309,
},
["Comunhão com a Alma do Mundo"] = {
1302254,
},
["Clarão da Alma do Mundo"] = {
1302263,
},
["12.1.5 Kithix - Campaign - Epilogue - What the World Sees - Turn In (AS)"] = {
1302513,
},
["Coletar Cômodo Full_Layout_HalloweenManor_Prefab_L01"] = {
1316945,
},
["Coletar Grande Mesa da Maré Sinistra"] = {
1317615,
},
["Coletar Mesa Lateral da Maré Sinistra"] = {
1317618,
},
["Coletar Cadeira de Jantar da Maré Sinistra"] = {
1317620,
},
["Coletar Sofá da Maré Sinistra"] = {
1317626,
},
["Coletar Tapete de Maré Sinistra Pequeno"] = {
1317628,
},
["Coletar Tapete da Maré Sinistra"] = {
1317630,
},
["Coletar Mesa de Centro da Maré Sinistra"] = {
1317632,
},
["Coletar Piano de Cauda da Maré Sinistra"] = {
1317634,
},
["Coletar Tentáculo da Maré Sinistra"] = {
1317640,
},
["Coletar Âncora Decorativa da Maré Sinistra"] = {
1317642,
},
["Coletar Velas Encantadas da Maré Sinistra"] = {
1317644,
},
["Coletar Lustre da Maré Sinistra"] = {
1317646,
},
["Coletar Arandela da Maré Sinistra"] = {
1317650,
},
["Coletar Candelabro da Maré Sinistra"] = {
1317653,
},
["Coletar Estante de Livros da Maré Sinistra"] = {
1317655,
},
["Coletar Alçapão da Maré Sinistra"] = {
1317657,
},
["Coletar Vela Encantada Alta da Maré Sinistra"] = {
1317660,
},
["Coletar Vela Encantada da Maré Sinistra"] = {
1317665,
},
["Coletar Vela Encantada Pequena da Maré Sinistra"] = {
1317668,
},
["Coletar Janela Maré Sinistra Noturna"] = {
1318784,
},
["Coletar Janela Maré Sinistra Diurna"] = {
1318786,
},
["Collect Full_Layout_Rugged_Prn room"] = {
1294676,
},
["Collect Full_Layout_Prefab_S room"] = {
1294710,
},
["Coletar Nascente Eólica"] = {
1282233,
},
["Coletar Sininhos do Moldavento"] = {
1282234,
},
["Coletar Estandarte dos Shen'dorei"] = {
1282235,
},
["Coletar Drapeado de Zefras"] = {
1282236,
},
["Coletar Travesseiro Shen'dorei Feito à Mão"] = {
1283496,
},
["Caranguejo-ermitão Morsano"] = {
1293028,
},
["Runa de Aprimoramento Juramarés"] = {
1295329,
},
["Conjurar Runa de Aprimoramento Juramarés"] = {
1295330,
},
["[DND] Conjure Tidesworn Augment Rune"] = {
1295341,
},
["Palanquim do Sir"] = {
1266982,
},
["Indumentária: Vestes de Campo do Aventureiro Veterano"] = {
1306128,
},
["Buraco no Gelo"] = {
1294420,
1294446,
},
["Pesca no Buraco no Gelo"] = {
1294463,
},
["[DNT] Ice Fishing Ride Vehicle"] = {
1294465,
},
["Tenda de Pesca no Gelo Morsana"] = {
1295126,
},
["Mindinho"] = {
1297823,
},
["Lady Escarlate"] = {
1267077,
},
["Espreitador do Olho"] = {
1315275,
},
["Delta"] = {
1295658,
},
["Falcão-agulha Sombrio"] = {
1299156,
},
["Indumentária: Induto do Magíster Shen'dorei"] = {
1289402,
},
["Indumentária: Induto do Pacificador Shen'dorei"] = {
1289407,
},
["Indumentária: Induto do Vidente do Céu Shen'dorei"] = {
1289417,
},
["Indumentária: Induto do Zelote Al'Aketh"] = {
1289419,
},
["Companheiro Leal do Aventureiro Veterano"] = {
1309376,
},
["Malícia Negra"] = {
1311627,
},
["Nascente Eólica Shen'dorei"] = {
1309196,
},
["[DNT] Shen'dorei Windwell"] = {
1313400,
},
["Coletar Fosso de Chamas Morsano"] = {
1309118,
},
["Coletar Grelha Pendente Morsana"] = {
1309123,
},
["Coletar Cavalete de Equipamento de Pesca Morsano"] = {
1309127,
},
["Garraltiva Cerúleo"] = {
1309109,
},
["[PH] Purple Cat Mount"] = {
1309110,
},
["[PH] Brown Cat Mount"] = {
1309112,
},
["[PH] White Blue Cat Mount"] = {
1309114,
},
["[DNT] Golly Chest Ride Vehicle"] = {
1315365,
},
["Coberto de Sangue"] = {
1315935,
},
["Collect Coffer Chomper [DEPRECATED]"] = {
1315800,
},
["Coletar Baú Suspeito"] = {
1317813,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
database:RegisterSpellData(database.spellDataParts)
database.spellDataParts = nil
