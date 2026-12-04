local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "ptBR" then return end

local spells = {
["Periodic Taunt Targetting"] = {
139245,
},
["See Guards Upstairs"] = {
139246,
},
["Pegue-me"] = {
139247,
},
["Agouro"] = {
139250,
},
["Clear Quest (Operation Shieldwall I)"] = {
139253,
},
["Salto do Ovo"] = {
139254,
},
["Salto do Ovo B"] = {
139255,
},
["Clear Quest (Golden Lotus I)"] = {
139256,
},
["Clear Quest (Shado-Pan I)"] = {
139257,
},
["Clear Quest (August Celestials I)"] = {
139258,
},
["Clear Quest (The Klaxxi I)"] = {
139259,
},
["Quebrar Coluna"] = {
139260,
},
["VO da morte do Ritualista"] = {
139263,
},
["Prevenir Dano de Queda"] = {
139265,
355024,
},
["Forja"] = {
139266,
370508,
},
["Coletor de Relicário"] = {
139267,
},
["Gatilho de Área para Prevenir Dano de Queda"] = {
139268,
},
["Martelos da Forja Celeste"] = {
139269,
139270,
},
["Orbe do Guarda-pórtico"] = {
139274,
140690,
},
["Cosmético de Ajoelhação"] = {
139276,
},
["Campo de Força"] = {
139277,
360403,
360404,
367354,
367356,
389180,
389181,
},
["Entrar no Grupo do Jogador"] = {
139282,
144416,
413568,
430678,
},
["Trigger Sunreaver Captive"] = {
139287,
},
["Aprisionamento Kirin Tor"] = {
139288,
},
["Aprisionamento Fendessol"] = {
139289,
},
["Trigger Kirin Tor Captive"] = {
139290,
},
["Summon Fishing Target Bunny"] = {
139291,
},
["Poeira Lunar"] = {
139292,
429538,
},
["Colisão de Evocar Muralha de Gelo"] = {
139293,
},
["Energizar Arrebentar e Agarrar"] = {
139294,
},
["Piu"] = {
139296,
139298,
140129,
140227,
140570,
},
["Comendo Porcaria"] = {
139297,
},
["Set Horde/Alliance Flag"] = {
139299,
},
["Evocar Dragonete de Wrathion"] = {
139300,
},
["Mirar Meteoro"] = {
139301,
},
["Mirar Relâmpago"] = {
139302,
},
["Tenwu Exit Triggered Credit"] = {
139303,
},
["Evocar Hipogrifo do Pacto de Prata"] = {
139308,
},
["Cuspe Imundo"] = {
139309,
},
["Veneno Imundo"] = {
139310,
1262707,
},
["Consumição Frenética"] = {
139311,
139313,
},
["Putrefação"] = {
139315,
159228,
163240,
163241,
},
["Sensibilidade a Anima"] = {
139318,
},
["Energia Tempestuosa"] = {
139321,
139322,
139559,
395549,
395550,
},
["Comprimir"] = {
139327,
},
["Vaso Zandalari Inestimável"] = {
139329,
},
["Marcador Taoshi"] = {
139338,
},
["Training Dummy Cosmetic Mask"] = {
139339,
},
["Explosão de Vaso Caindo"] = {
139346,
},
["Raio Exterminador"] = {
139355,
139356,
},
["Thunder Smash Dummy"] = {
139357,
},
["Mira de Colisão de Sombras"] = {
139360,
312685,
},
["Pequena Carpa Vermelha"] = {
139361,
},
["Pequena Carpa Azul"] = {
139362,
},
["Pequena Carpa Verde"] = {
139363,
},
["Lanterna Espiritual"] = {
139364,
},
["Pequena Carpa Branca"] = {
139365,
},
["Expurgar Xerrath"] = {
139366,
},
["Essência Sugada de Yu'lon"] = {
139369,
},
["Essência Sugada de Xuen"] = {
139372,
},
["Essência Sugada de Niuzao"] = {
139373,
},
["Essência Sugada de Chi-Ji"] = {
139374,
},
["Summon Wrathion Intro"] = {
139384,
},
["Rugido Bestial"] = {
139385,
225393,
225395,
396991,
},
["Event Cleanup"] = {
139386,
140001,
140098,
140132,
140266,
142542,
146711,
},
["Cria de Piramboia de Jade Brilhante"] = {
139387,
},
["Player Kill Handler"] = {
139389,
},
["Player Kill Credit"] = {
139390,
283324,
283326,
316669,
},
["Canoa de Pesca"] = {
139391,
},
["Peixe-dinamite"] = {
139392,
},
["Bônus de Forja do Trovão"] = {
139401,
139431,
},
["Ondas de Fúria"] = {
139402,
139404,
139424,
139425,
139427,
139456,
},
["Serpente das Nuvens do Gladiador Malevolente"] = {
139407,
},
["Thunder Forge Buff Periodic"] = {
139422,
},
["Canal Onidirecional de Fogo Selvagem"] = {
139426,
},
["Portal Effect: Violet Rise"] = {
139428,
},
["Portal: Pico Violeta"] = {
139429,
},
["Teleporte: Arena de Brig'ga Fea"] = {
139432,
},
["Bolas de Fogo Selvagens"] = {
139433,
},
["Portal: Promontório Buscalva"] = {
139434,
},
["Impacto das Bolas de Fogo Selvagens"] = {
139435,
},
["Portal Effect: Dawnseeker Promontory"] = {
139436,
},
["Teleporte: Bar Brigalhada do Bizmo"] = {
139437,
},
["Represália Negra"] = {
139438,
},
["Canal Onidirecional de Gelo Selvagem"] = {
139439,
},
["Bolas de Gelo Selvagens"] = {
139440,
},
["Impacto das Bolas de Gelo Selvagens"] = {
139441,
},
["Serpente das Nuvens Trovejante Cobalto"] = {
139442,
},
["Tempestade de Meteoros"] = {
139443,
139445,
139447,
139602,
139658,
179215,
179217,
215534,
215555,
238537,
238538,
248333,
248334,
248335,
248336,
255965,
255969,
255973,
284912,
432402,
432424,
432425,
432426,
433358,
447491,
1240262,
},
["Sha Boss Cosmetic Spawn"] = {
139444,
},
["Evocar Emboscador Wu Kao"] = {
139446,
},
["Garra de Ji-Kun"] = {
139448,
},
["GT to Taran Zhu"] = {
139449,
},
["GT to Taoshi"] = {
139450,
},
["GT to Lor'themar"] = {
139451,
},
["Canal Onidirecional de Veneno Selvagem"] = {
139452,
},
["Canal Onidirecional Arcano Selvagem"] = {
139453,
},
["Canal Direcionado de Fogo Selvagem"] = {
139454,
},
["Canal Direcionado Pronto de Fogo Selvagem"] = {
139455,
},
["Horde Shipyard Scenario Breadcrumb"] = {
139457,
},
["Propulsor Arcano"] = {
139459,
},
["Cavalgar Dinossauro"] = {
139460,
},
["Luz Espiritual"] = {
139461,
140444,
},
["Centelha de Alma"] = {
139462,
},
["Gás Sufocante"] = {
139469,
139470,
139477,
},
["Launch Alliance Panda Riding Quest"] = {
139471,
},
["Launch Blood Elf Riding Quest"] = {
139472,
},
["Launch Draenei Riding Quest"] = {
139473,
139486,
},
["Launch Dwarf Riding Quest"] = {
139474,
},
["Launch Gnome Riding Quest"] = {
139475,
},
["Launch Goblin Riding Quest"] = {
139476,
},
["Launch Horde Pandaren Riding Quest"] = {
139478,
},
["Launch Human Riding Quest"] = {
139479,
},
["Launch Night Elf Riding Quest"] = {
139480,
},
["Launch Orc Riding Quest"] = {
139481,
},
["Launch Tauren Riding Quest"] = {
139482,
},
["Launch Troll Riding Quest"] = {
139483,
},
["Launch Undead Riding Quest"] = {
139484,
},
["Ventos Negros"] = {
139485,
139499,
139535,
140781,
167884,
167885,
176238,
176250,
177131,
177494,
239417,
239418,
241988,
242002,
242008,
242017,
254249,
254251,
254252,
254253,
},
["Arma Abençoada pelo Trovão"] = {
139487,
},
["Pó do Sono"] = {
139488,
165488,
173590,
173591,
275296,
275301,
312637,
},
["Destrancando Portão Antigo"] = {
139489,
},
["Armadilha Rúnica de Gelo"] = {
139490,
},
["Poção de Passos Leves"] = {
139492,
},
["Uma Pedra Comum"] = {
139495,
},
["Enredada"] = {
139496,
191989,
200738,
},
["Canal Direcionado de Gelo Selvagem"] = {
139500,
},
["Canal Direcionado Pronto de Gelo Selvagem"] = {
139501,
},
["Escudo contra Interrupção"] = {
139503,
140021,
},
["Bolas de Veneno Selvagem"] = {
139504,
},
["Pesca com Lança Gumeskuma"] = {
139505,
},
["Encasulado"] = {
139506,
260791,
287444,
287446,
287455,
287457,
452075,
453474,
453475,
455508,
455509,
455518,
455519,
1304384,
},
["Impacto das Bolas de Veneno Selvagens"] = {
139507,
},
["Canal Direcionado de Veneno Selvagem"] = {
139509,
},
["Canal Direcionado Pronto de Veneno Selvagem"] = {
139510,
},
["Tempestade de Sangue"] = {
139512,
139514,
270288,
270290,
274802,
274804,
304584,
1330867,
1331075,
},
["Bolas Arcanas Selvagens"] = {
139513,
},
["Impacto das Bolas Arcanas Selvagens"] = {
139515,
},
["Canal Direcionado Arcano Selvagem"] = {
139517,
},
["Canal Direcionado Pronto Arcano Selvagem"] = {
139518,
},
["Lançar Dados"] = {
139519,
1216191,
1216196,
1216197,
1216198,
1216199,
1216200,
},
["Canoa Roubada"] = {
139520,
},
["Flavor Event Tracking Aura"] = {
139521,
},
["Play Event if Eligible"] = {
139523,
},
["Play Event after turning in Reputation Quest"] = {
139524,
},
["Gurrggggle"] = {
139525,
139526,
},
["Swishhhh"] = {
139527,
139528,
},
["Shpshhh"] = {
139529,
},
["Marca dos Wu Kao"] = {
139533,
},
["Spellblade Area Trigger"] = {
139534,
},
["Sequência de Ativação"] = {
139537,
},
["Hu'seng, o Guarda-pórtico Dormindo"] = {
139538,
},
["Launch Horde Flying Quest"] = {
139539,
410195,
},
["Launch Alliance Flying Quest"] = {
139540,
410196,
},
["Launch Flying Quest"] = {
139541,
410194,
},
["Ninja Rope Channel"] = {
139542,
},
["Descida de Wu Kao"] = {
139543,
},
["Teleporte para Za'Tual"] = {
139553,
139984,
},
["Teleporte para o Raio do Mar"] = {
139554,
},
["Marca de Hekima"] = {
139555,
},
["Teleporte para o Paço dos Ossos"] = {
139556,
139987,
},
["Teleporte para a Trilha Carmesim"] = {
139557,
},
["Esfera de Raios de Al'Chukla"] = {
139562,
},
["Face Vehicle"] = {
139563,
},
["Fail Trigger Aura"] = {
139564,
},
["Alliance Shipyard Scenario Breadcrumb"] = {
139566,
},
["GT to Jaina"] = {
139567,
},
["Ponto de Combo Atrasado"] = {
139569,
},
["Shipyard Scenario Credit"] = {
139572,
},
["To the Skies Credit"] = {
139573,
},
["Warlord Teng Credit"] = {
139575,
},
["Electromancer Ju'le Credit"] = {
139576,
},
["Incomplete Drakkari Colossus Credit"] = {
139577,
},
["Missão do Cenário: Ataque a Shaol'mara"] = {
139581,
},
["Sangue Elemental de Megaira"] = {
139586,
139587,
139588,
139589,
},
["Ping Al'Chukla"] = {
139591,
},
["Fúria da Investida Fendessol"] = {
139592,
},
["Ira da Ofensiva do Kirin Tor"] = {
139593,
},
["Asarrubra Encouraçado"] = {
139595,
},
["Destruir Coletor de Mana Fendessol"] = {
139603,
},
["Meteor Storm Player Targeting"] = {
139606,
},
["Set Health to Demon Creator Health"] = {
139615,
},
["Varredura de Corrente"] = {
139629,
139630,
139632,
139634,
},
["Encantamento de Tirania Gloriosa - Arma"] = {
139631,
},
["Puxar Corrente"] = {
139635,
139636,
139637,
154186,
158414,
163007,
167241,
167283,
174034,
175022,
177379,
178081,
182119,
182122,
190344,
252070,
},
["5.2 Intro Quest - Horde"] = {
139638,
},
["5.2 Intro Quest - Alliance"] = {
139640,
},
["Constrição"] = {
139642,
139643,
139886,
1292452,
},
["Mão de Raios de Al'Chukla"] = {
139644,
},
["Colapso Térmico"] = {
139645,
139911,
139970,
},
["Encantamento de Vu"] = {
139657,
},
["Saque de Horridon"] = {
139659,
},
["Saque do Conselho Troll Zandalari"] = {
139661,
},
["Saque de Tórtus"] = {
139662,
},
["Saque de Megaira"] = {
139663,
},
["Saque de Ji-Kun, a Mãe Antiga"] = {
139664,
},
["Saque de Durumu, o Esquecido"] = {
139665,
},
["Saque de Primordius"] = {
139666,
},
["Saque do Animus Sombrio"] = {
139667,
},
["Saque de Ra-den"] = {
139668,
},
["Saque do Qon de Ferro"] = {
139669,
},
["Saque das Rainhas Empíreas"] = {
139670,
},
["Saque de Lei Shen, o Rei Trovão"] = {
139671,
},
["Saque de Jin'rokh, o Rebentador"] = {
139673,
},
["Bônus de Jin'rokh, o Rebentador"] = {
139674,
},
["Bônus Horridon"] = {
139677,
},
["Bônus do Conselho Troll Zandalari"] = {
139679,
},
["Bônus de Tórtus"] = {
139680,
},
["Bônus de Megaira"] = {
139682,
},
["Atração de Tempestade"] = {
139683,
139923,
139925,
},
["Bônus de Ji-Kun, a Mãe Antiga"] = {
139684,
},
["Chegada do Ancião"] = {
139685,
},
["Bônus de Durumu, o Esquecido"] = {
139686,
},
["Bônus de Primordius"] = {
139687,
},
["Bônus do Animus Sombrio"] = {
139688,
},
["Bônus de Qon de Ferro"] = {
139689,
},
["Bônus das Rainhas Empíreas"] = {
139690,
},
["Bônus de Lei Shen, o Rei Trovão"] = {
139691,
},
["Bônus de Ra-den"] = {
139692,
},
["Saque de Nalak"] = {
139693,
},
["Saque de Oondasta"] = {
139694,
140807,
},
["Teste de Míssil Arcano"] = {
139695,
},
["Jin'rokh, o Rebentador - LFR Rep Gain"] = {
139699,
},
["Horridon - LFR Rep Gain"] = {
139700,
},
["Conselho Troll Zandalari - LFR Rep Gain"] = {
139701,
},
["Tórtus - LFR Rep Gain"] = {
139702,
},
["Megaira - LFR Rep Gain"] = {
139703,
},
["Ji-Kun, a Mãe Antiga - LFR Rep Gain"] = {
139704,
},
["Durumu, o Esquecido - LFR Rep Gain"] = {
139705,
},
["Primordius - LFR Rep Gain"] = {
139706,
},
["Animus Sombrio - LFR Rep Gain"] = {
139708,
},
["Qon de Ferro - LFR Rep Gain"] = {
139709,
},
["As Rainhas Empíreas - LFR Rep Gain"] = {
139710,
},
["Lei Shen, o Rei Trovão - LFR Rep Gain"] = {
139711,
},
["Variante Parada"] = {
139716,
139717,
139719,
},
["Escudo de Mísseis"] = {
139718,
},
["Evocar Vereesa"] = {
139722,
139725,
},
["Batida Arcana"] = {
139724,
139862,
139863,
139864,
139887,
139898,
167279,
},
["Evocar Elsia"] = {
139726,
139727,
},
["Evocar Bruto Orc"] = {
139728,
},
["Evocar Camponês Humano"] = {
139729,
},
["Evocar Discípulo de Chi-Ji"] = {
139731,
},
["Luta relaxada"] = {
139732,
},
["Evocar Shado-pan"] = {
139733,
},
["Evocar Klaxxi"] = {
139734,
},
["Evocar Caixote Cheio"] = {
139735,
},
["Destruir Foco de Mana do Kirin Tor"] = {
139736,
},
["Carregando uma Caixa"] = {
139737,
139738,
139739,
139740,
139741,
144392,
144394,
153899,
168204,
227358,
290580,
427283,
},
["Missão do Cenário: Para os Céus!"] = {
139742,
139743,
},
["Treinamento de Projeto: Pinos de Ferro Fantasma"] = {
139745,
},
["Treinamento de Projeto: Talheres Simples"] = {
139746,
},
["Treinamento de Projeto: Wok de Ferro Fantasma"] = {
139747,
},
["Treinamento de Projeto: Concha de Ferro Fantasma"] = {
139748,
},
["Treinamento de Projeto: Atiçador de Ferro Fantasma"] = {
139749,
},
["Treinamento de Projeto: Gancho de Ferro Fantasma"] = {
139750,
},
["Treinamento de Projeto: Espátulas de Ferro Fantasma"] = {
139751,
},
["Treinamento de Projeto: Colheres Decorativas"] = {
139753,
},
["Treinamento de Projeto: Espátula de Ferro Fantasma"] = {
139754,
},
["Treinamento de Projeto: Agulhas de Ferro Fantasma"] = {
139755,
},
["Treinamento de Projeto: Barril de Ferro Fantasma"] = {
139756,
},
["Treinamento de Projeto: Serra de Ferro Fantasma"] = {
139757,
},
["Raiva de Megaira"] = {
139758,
139765,
139816,
139817,
139818,
139819,
139820,
139821,
},
["Treinamento de Projeto: Fio de Ferro Fantasma"] = {
139759,
},
["Treinamento de Projeto: Panela de Ferro Fantasma"] = {
139760,
},
["Treinamento de Projeto: Taças de Ferro Fantasma"] = {
139761,
},
["Treinamento de Projeto: Tigelas de Ferro Fantasma"] = {
139762,
},
["Treinamento de Projeto: Sinos de Ferro Fantasma"] = {
139763,
},
["Treinamento de Projeto: Caixote de Ferro Fantasma"] = {
139764,
},
["Energia Latente"] = {
139766,
182008,
188908,
1239675,
},
["Jogar Poção Peixim"] = {
139768,
},
["Abrindo Baú Tempestuoso"] = {
139770,
},
["Golpe Cósmico"] = {
139772,
139774,
139788,
139789,
139790,
139791,
364902,
1239773,
},
["Estandarte do Império Mantídeo"] = {
139773,
139775,
139776,
},
["Arrebentar Pedra"] = {
139777,
213577,
213578,
216124,
216189,
},
["Alimentador de Seiva Antigo"] = {
139779,
},
["O Mantídeo Louvador"] = {
139780,
},
["Sinalizador Sonoro Inerte"] = {
139781,
},
["Restos Mortais de um Paragão"] = {
139782,
},
["Lâmpada Mantídea"] = {
139783,
},
["Coletor de Pólen"] = {
139784,
},
["Recipiente de Seiva Kypari"] = {
139785,
},
["Aniquiladora Celeste Mantídea"] = {
139786,
},
["Gerador de Pulso Sônico"] = {
139787,
},
["Saque!"] = {
139792,
303778,
1216498,
1219264,
},
["Statue Chest Summon"] = {
139793,
},
["Esmagamento Selvagem"] = {
139795,
139796,
139797,
},
["Ladrilho de Chama"] = {
139799,
250450,
250452,
298301,
},
["Ladrilho de Fumaça"] = {
139800,
},
["Ladrilho de Raio"] = {
139801,
250456,
250457,
298303,
},
["Ladrilho de Flecha"] = {
139802,
298296,
},
["Saurok Treasure Summon"] = {
139813,
},
["Rugido Triunfante"] = {
139815,
140920,
140921,
203712,
354405,
},
["Borralho"] = {
139822,
139834,
139835,
139836,
169012,
222572,
},
["Algum futum"] = {
139825,
},
["Agonia e Anima"] = {
139826,
},
["Zao'cho o Malévolo"] = {
139827,
},
["Pedras caem, pessoas morrem"] = {
139828,
},
["Olhos do Rei Trovão"] = {
139829,
},
["Domando a tempestade"] = {
139830,
},
["Réquiem para uma rainha"] = {
139831,
},
["Gosmento"] = {
139833,
141036,
323542,
323543,
},
["Punho Congelado"] = {
139837,
},
["Congelamento Ártico"] = {
139841,
139842,
139843,
139844,
},
["Jogar Dinheiro"] = {
139849,
},
["Teleporte Todos para Profundezas"] = {
139852,
},
["Torrente de Gelo"] = {
139857,
139866,
139870,
139889,
139890,
140213,
304507,
304508,
304509,
304512,
304514,
},
["Trazendo Tormenta"] = {
139871,
139874,
},
["Player Farm - Summon Squatting Virmen (Stunned)"] = {
139879,
},
["Mod Scale -10% [DNT]"] = {
139880,
},
["Ai!"] = {
139882,
423654,
1215576,
},
["Reduz o dano do Acerto Crítico"] = {
139883,
},
["Veneno Ancestral"] = {
139888,
140441,
},
["Increased PVP Power (2H PVP Weapon Budget) Tyrannical Elite"] = {
139891,
},
["Master Plow Effect - Occupied Soil"] = {
139892,
},
["Player Farm - Criteria Debug - 00 All Occupied Soil"] = {
139893,
},
["Ataque Térmico"] = {
139894,
},
["Player Farm - Reverse Cast Summon Squatting Virmen (Stunned)"] = {
139896,
},
["Rajada de Poeira do Vermingue"] = {
139897,
},
["Player Farm - Summoned Demon Aura Removed"] = {
139905,
},
["Player Farm - Occupied Soil Ping (Stunned)"] = {
139906,
},
["Sha Boss Cosmetic Missile"] = {
139907,
},
["Sha Boss Stalker Cosmetic"] = {
139908,
},
["Weekly 5-Man Boss Tracking Quest"] = {
139912,
},
["Termodinâmica"] = {
139913,
},
["[DND] Pierre"] = {
139915,
},
["Evocar Fazendeiro Yoon"] = {
139916,
},
["Expansão Térmica"] = {
139917,
139921,
139971,
},
["[DND] Pierre 1"] = {
139918,
},
["Alvo: Troca de Matéria"] = {
139919,
},
["[DND] Pierre 2"] = {
139920,
},
["[DND] Summon Basic Campfire - Pierre"] = {
139929,
},
["[DND] Despawn Basic Campfire - Pierre"] = {
139930,
},
["Corta-tornozelo Zandalari"] = {
139932,
},
["Talha-pés Zandalari"] = {
139933,
},
["Morde-dedo Zandalari"] = {
139934,
},
["Intro Scene Prevention Aura"] = {
139935,
},
["Frenesi da Hidra"] = {
139942,
},
["Summon Stern Eye Wrapper [DNT]"] = {
139946,
},
["Anim Replacement: Swim/Fly -> Walk"] = {
139950,
},
["Repulsão Esquerda"] = {
139953,
},
["Repulsão Direita"] = {
139954,
},
["Feitiço de Corrida Cronometrada Iniciada"] = {
139955,
},
["Thunder Forged Spear Cosmetic Sparkles"] = {
139956,
},
["Potencializar Lança de Raio"] = {
139959,
},
["Hozen Faction Set, Hated"] = {
139962,
},
["Trevas Opressivas"] = {
139964,
181614,
181615,
181616,
252909,
353040,
353491,
359932,
1286258,
1286263,
1286264,
},
["Lançar Sementes de Campainha"] = {
139975,
},
["Lançar Sementes de Raiz-de-cobra"] = {
139977,
},
["Lançar Sementes Enigma"] = {
139978,
},
["Lançar Sementes de Bulbo do Mago"] = {
139981,
},
["Lançar Sementes de Cactus Cortavento"] = {
139983,
},
["Dest Facing Targeting Primer"] = {
139985,
},
["Lançar Sementes de Rapteira"] = {
139986,
},
["See Anduin's Cane in Mason's Folly"] = {
139988,
},
["See Anduin at Mason's Folly"] = {
139989,
},
["Evocar Sha Vampírico"] = {
139990,
},
["Difusão"] = {
139991,
139992,
139993,
139994,
209725,
209831,
209832,
209838,
209841,
},
["Mason's Folly Finale Event"] = {
139999,
},
["Tempo Limitado"] = {
140000,
},
["Segurar a Lança de Raio"] = {
140004,
},
["Scenario Completion Blackout Aura"] = {
140005,
},
["Evocar Saurok do Tesouro"] = {
140008,
},
["De repente, um Saurok do Tesouro!"] = {
140009,
},
["Sono Eterno"] = {
140011,
339372,
},
["Golpe da Lança de Raio"] = {
140012,
},
["Al'chukla Credit"] = {
140015,
},
["Lança de Raio Embainhada"] = {
140017,
},
["Feixe Carregado"] = {
140018,
},
["Feixe Carregado (Mão Direita)"] = {
140020,
},
["Ativar Todas as Bigorna"] = {
140027,
},
["Arcane Amplifier Visual"] = {
140028,
},
["Escama de Hidra"] = {
140029,
},
["Correntes Pesadas"] = {
140030,
140032,
299059,
340100,
},
["Pet Saver Aura"] = {
140033,
145318,
},
["Ji-Kun Pet Saver Area Triggers [DNT]"] = {
140035,
140037,
},
["Clear Phase"] = {
140038,
},
["Malfunctioning Arcane Amplifier Visual"] = {
140039,
},
["Magnificência do Couro"] = {
140040,
},
["Magnificência de Escamas"] = {
140041,
},
["Amplificador Arcano Defeituoso"] = {
140042,
140045,
},
["Raio na Árvore"] = {
140043,
},
["Coração da Serpente"] = {
140050,
},
["Reserva de Brasas"] = {
140053,
},
["Evocar Montaria do Jogador"] = {
140056,
140093,
140119,
140126,
},
["Teleporte para a Ilha do Trovão"] = {
140059,
140125,
},
["Diamante Primevo"] = {
140060,
},
["Electric Discharge Visual"] = {
140061,
},
["Restauração Celestial"] = {
140065,
},
["Mão Ígnea"] = {
140066,
},
["Teleportar para o cemitério"] = {
140072,
},
["Criação da Coroa do Paraíso"] = {
140073,
},
["Saindo dos Limites da Missão"] = {
140078,
},
["Impulso Berserker"] = {
140079,
158986,
159001,
159002,
159004,
159028,
159029,
159055,
160460,
163180,
163823,
170208,
170211,
},
["Mísseis Ígneos"] = {
140083,
},
["Repulsão Esquerda Longe"] = {
140085,
},
["Repulsão Direita Longe"] = {
140086,
},
["Proteção dos Limites da Missão"] = {
140089,
140792,
},
["Summon Boardgame Event Bunny"] = {
140091,
},
["Garras Infectadas"] = {
140092,
140094,
150372,
150373,
158498,
167571,
207272,
247361,
247362,
432550,
432551,
1241786,
1241792,
},
["Stairway Action Trigger Delay"] = {
140096,
},
["Summon Intro Scene"] = {
140097,
140130,
142541,
146710,
},
["Teleporte para "] = {
140099,
140756,
},
["Thunder Forged Spear Cosmetic (Lightning Strikes)"] = {
140100,
},
["Relâmpago (Cosmético)"] = {
140101,
140507,
140527,
140540,
140678,
140681,
140857,
},
["See Anduin Upstairs"] = {
140104,
},
["Raiva dos Zandalari"] = {
140108,
},
["Ativar Bigorna Aleatória"] = {
140111,
},
["Energia Vil"] = {
140116,
140135,
140136,
140137,
140141,
140159,
140160,
140161,
140163,
140164,
215378,
224219,
233111,
239496,
240121,
},
["Postura de Barreira"] = {
140117,
},
["Defender Self Stun DND"] = {
140120,
},
["Expor-se"] = {
140131,
140133,
282050,
282085,
},
["Anvil Active Cosmetic DND"] = {
140134,
},
["Find Anvil Stalker Dest Dummy"] = {
140140,
},
["Centelha de Vida de Zanza"] = {
140142,
},
["Insígnia da Ofensiva Fendessol"] = {
140143,
},
["Insígnia Maior da Ofensiva Fendessol"] = {
140144,
},
["Insígnia da Ofensiva do Kirin Tor"] = {
140145,
},
["Insígnia Maior da Ofensiva do Kirin Tor"] = {
140147,
},
["Criação de Serpe Etérea"] = {
140151,
},
["Insígnia do Ataque Shado-Pan"] = {
140152,
},
["Evocar Cavalgante Zandalari"] = {
140153,
},
["Veneno de Tristeflor"] = {
140154,
},
["Force Cast - Summon Zandalari Rider"] = {
140155,
},
["Destrancando a Câmara Subterrânea de Lei Shen"] = {
140156,
},
["Disparar - Montaria Zandalari"] = {
140157,
},
["Disparar - Troll Zandalari"] = {
140158,
},
["Treinamento de Projeto: Picaretas de Ferro Fantasma"] = {
140165,
},
["Treinamento de Projeto: Moldura de Ferro Fantasma"] = {
140166,
},
["Treinamento de Projeto: Panelas de Ferro Fantasma"] = {
140167,
},
["Treinamento de Projeto: Estátua de Ferro Fantasma"] = {
140168,
},
["Create Tile Trap Area Trigger"] = {
140170,
140786,
298298,
},
["Loot Room Completion Area"] = {
140172,
},
["Bônus de Chave de Câmara Subterrânea"] = {
140174,
},
["Criar Pedras Rituais Shan'ze"] = {
140175,
},
["Temporizador de Criar Pedras Rituais Shan'ze"] = {
140176,
},
["Espeto Etéreo"] = {
140178,
203593,
211476,
211478,
246090,
246091,
246092,
},
["Pegada da Tempestade"] = {
140180,
},
["Mochila de Pelego Magnífico"] = {
140185,
},
["Evento de Ponte"] = {
140186,
},
["Evocar Imagem de Wrathion"] = {
140195,
141591,
141593,
141595,
141596,
141603,
141605,
141670,
},
["Asas de Wrathion"] = {
140197,
140520,
},
["Maldição da Pedra"] = {
140207,
182131,
224563,
259817,
369365,
},
["Comentário de Wrathion"] = {
140214,
},
["Pancada Reverberante"] = {
140220,
140221,
140224,
140225,
},
["Grande Comenda da Ofensiva do Kirin Tor"] = {
140226,
},
["Grande Comenda da Investida Fendessol"] = {
140228,
},
["Grande Comenda do Ataque Shado-Pan"] = {
140235,
},
["Ribombo do Trovão"] = {
140236,
140239,
140240,
140241,
140244,
140261,
263365,
358637,
358638,
},
["Zul'chaka Cosmetic"] = {
140237,
},
["Ra-den - LFR Rep Gain"] = {
140242,
},
["Espírito Eterno"] = {
140247,
},
["Escornante Primevo Dourado"] = {
140249,
},
["Escornante Primevo Carmesim"] = {
140250,
},
["Comungar com Espíritos"] = {
140251,
},
["Onda de Poder"] = {
140254,
140256,
140257,
140259,
},
["Purple Fire Cosmetic"] = {
140255,
},
["Roubando Pedidos da Oficina"] = {
140260,
},
["AICast Stealing Workshop Orders"] = {
140262,
},
["Force Cast - Summon Elemental"] = {
140264,
},
["Evocar Final do Rei Trovão"] = {
140265,
},
["Disparo Direto"] = {
140267,
},
["Pré-lançamento de Disparo Direto"] = {
140273,
},
["Extrair Sangue"] = {
140278,
},
["Difusão de Sangue"] = {
140279,
},
["Bolas de Fogo Miradas no Jogador"] = {
140280,
},
["Fonte de Crânios"] = {
140281,
140282,
140283,
140284,
},
["Bolas de Gelo Miradas no Jogador"] = {
140285,
},
["Bolas de Veneno Miradas no Jogador"] = {
140286,
},
["Bolas Arcanas Miradas no Jogador"] = {
140287,
},
["Recompor Ossos"] = {
140290,
},
["Fortalecer Ossos"] = {
140291,
},
["Sinalizador do Kirin Tor"] = {
140292,
140294,
140295,
},
["Osso duro de roer"] = {
140293,
},
["Escudo Condutivo"] = {
140296,
},
["Sinalizador Fendessol"] = {
140297,
140298,
140300,
},
["Fulminado"] = {
140301,
372980,
442324,
444247,
1231544,
1238947,
},
["Adiciona ao Percentual Participante"] = {
140302,
140303,
},
["Quest Turn-In Check"] = {
140304,
140305,
},
["Talho de Sol"] = {
140311,
},
["Retirada Estratégica"] = {
140312,
156220,
156883,
323757,
323758,
339651,
339654,
366866,
366869,
389688,
389890,
},
["Giro Poderoso"] = {
140313,
140314,
349104,
349635,
392273,
392278,
},
["Hino de Silêncio"] = {
140315,
},
["Pancada Elétrica"] = {
140316,
},
["Olhar Espiritual"] = {
140322,
140669,
140675,
},
["Fagulha Arcanital"] = {
140324,
},
["Erupção Gasosa"] = {
140325,
140326,
140336,
},
["Ondas de Luz"] = {
140327,
140330,
179112,
179113,
283587,
283590,
283598,
283617,
283619,
284530,
},
["Asas da Vingança"] = {
140331,
},
["Water Splash (Self) - Aura"] = {
140332,
},
["Investindo contra a Forja do Trovão"] = {
140334,
140487,
},
["Barril de Cerveja"] = {
140335,
422465,
},
["Defender High HP Cosmetic (DND)"] = {
140337,
},
["Segurando o Coração"] = {
140338,
},
["Ativar Bigorna Mais Próxima"] = {
140343,
},
["Evocar Bomba de Taoshi"] = {
140345,
},
["Golpe da Lua"] = {
140346,
241097,
241104,
241105,
241155,
273901,
},
["Projeção de Força"] = {
140347,
},
["Giro Valoroso"] = {
140349,
},
["Desativar Todas as Bigorna"] = {
140350,
140545,
},
["Acalmar"] = {
140352,
},
["Jorros de Fogo"] = {
140354,
140357,
140358,
140373,
},
["Sopracasco"] = {
140356,
140372,
},
["Dead Leviathan Cosmetic"] = {
140359,
},
["Puxão Arcano"] = {
140360,
385351,
385353,
},
["Saltar Para o Alvo"] = {
140361,
},
["Estandarte da Ofensiva do Kirin Tor"] = {
140365,
},
["Estandarte da Investida Fendessol"] = {
140370,
},
["Punhal Glacial"] = {
140377,
199509,
199786,
214325,
228600,
284840,
284844,
338488,
338493,
338560,
338561,
338622,
346529,
346531,
346534,
346544,
346578,
388033,
1236209,
1236211,
1262860,
1262862,
1292270,
1294151,
1294152,
1294155,
1294156,
},
["Estocada Fulgurante"] = {
140378,
},
["Quest Bang for PvE vs. PvP Choice"] = {
140379,
},
["Escudo de Escarro da Hidra"] = {
140380,
},
["Investida da Forja do Trovão"] = {
140382,
140489,
},
["Destruir Cajado de Antônidas"] = {
140386,
},
["Trigger Iris Cinematic"] = {
140388,
},
["Chamar Pterrorasa"] = {
140389,
},
["Golpe Lateral Poderoso"] = {
140390,
},
["Arremesso de Barril"] = {
140391,
140392,
146213,
146214,
146217,
},
["Teleporte para a Vala de Criação Saurok"] = {
140395,
},
["Tremor Fétido"] = {
140397,
140405,
140406,
140407,
},
["Bofetada"] = {
140398,
161397,
162306,
163375,
174087,
174464,
257817,
257818,
260214,
363388,
432068,
456246,
458228,
458685,
459799,
1216186,
1252738,
1252741,
},
["Míssil de Disparo Direto"] = {
140399,
},
["Marca do Profeta"] = {
140400,
},
["Grito Agudo"] = {
140408,
144039,
241293,
241790,
},
["Pisada do Demossauro"] = {
140409,
},
["Urro do Demossauro"] = {
140411,
},
["Pancada Gravitacional"] = {
140412,
140413,
140420,
},
["Força dos Loa"] = {
140415,
140422,
},
["Loa do Ravassauro"] = {
140417,
},
["Regurgitação Acídica"] = {
140424,
140427,
},
["Acordar Bêbado"] = {
140426,
},
["Ressaca"] = {
140432,
220404,
},
["Dor de Cabeça Insuportável"] = {
140434,
},
["Recobrar"] = {
140435,
177928,
314597,
1231411,
1231418,
1248165,
},
["Ataque das Sombras"] = {
140437,
140438,
196958,
222775,
248139,
},
["Wipe Threat on Non Tanks"] = {
140440,
},
["Emboscado"] = {
140447,
},
["Cuspe Nojento"] = {
140454,
140456,
140460,
140476,
178495,
178496,
242669,
242674,
250947,
260143,
319898,
328534,
328537,
423471,
1302936,
},
["Bombas de Fumaça"] = {
140467,
140625,
},
["Evocar Alvo de Canalização"] = {
140473,
},
["Target Channel Target"] = {
140477,
},
["Puxa Alvos Próximos"] = {
140479,
},
["Cosmetic - Submerge Emerge"] = {
140483,
179813,
281455,
390806,
},
["Create Frozen Rune Trap Area Trigger"] = {
140484,
},
["Armadilha de Runa Congelada"] = {
140485,
},
["Perdição da Pedra"] = {
140486,
},
["Evocar Portal para a Ilha do Trovão"] = {
140491,
140492,
},
["Maldição das Línguas Soltas"] = {
140496,
},
["Legado de Sangue"] = {
140497,
140498,
},
["Desativar Campo de Força"] = {
140500,
},
["Mal-estar"] = {
140501,
140503,
},
["Poça Volátil"] = {
140506,
},
["Mutação Volátil"] = {
140508,
141094,
374365,
374372,
376199,
376212,
376278,
},
["Transmutar Primordius Volátil"] = {
140509,
},
["Cessar"] = {
140511,
140513,
140514,
140515,
140517,
140519,
},
["Cessar Teleporte"] = {
140512,
},
["Morte da Máscara Espiritual"] = {
140518,
},
["Rios de Sangue"] = {
140526,
140550,
140556,
},
["Renúncia"] = {
140531,
},
["Resistente"] = {
140532,
253785,
},
["Veneno Encantado"] = {
140541,
223101,
},
["Potencializar Machado"] = {
140543,
},
["Abominação Mutante"] = {
140544,
},
["Totalmente Transmutado"] = {
140546,
140706,
},
["Salvar/Dispensar Ajudante"] = {
140557,
290841,
},
["Restaurar Mascote"] = {
140558,
161132,
},
["Quebrar Mira de Jogador"] = {
140562,
},
["Toque de Ksu'la"] = {
140568,
},
["Lição de Ícaro"] = {
140571,
},
["Gerar Guardião Eterno"] = {
140577,
},
["Canalizar Sino"] = {
140579,
},
["Aura de Efeitos Sonoros 1"] = {
140585,
},
["Aura de Efeitos Sonoros 2"] = {
140587,
},
["Aura de Efeitos Sonoros 3"] = {
140588,
},
["Aura de Efeitos Sonoros 4"] = {
140589,
},
["Aura de Efeitos Sonoros 5"] = {
140590,
},
["Aura de Efeitos Sonoros 6"] = {
140591,
},
["Dropped [DNT]"] = {
140593,
},
["Explosão Fúngica"] = {
140596,
140598,
415345,
415356,
},
["Chamado Sônico"] = {
140600,
},
["Majestade de Moira"] = {
140602,
435177,
},
["Internal Maze Test CCW [DNT]"] = {
140603,
},
["Internal Maze Test CW [DNT]"] = {
140604,
},
["Reliquary Pick (Creature Visual)"] = {
140607,
},
["Generic Area Trigger (On Interact)"] = {
140610,
},
["Reliquary Pick (Create Area Trigger)"] = {
140611,
},
["Recomposição de Moira"] = {
140614,
448092,
448093,
448531,
},
["Fragmentos de Xisto"] = {
140616,
},
["Desaparecer"] = {
140617,
141024,
149501,
149502,
209026,
},
["Farpas de Cristal"] = {
140619,
},
["Esporos Fungais"] = {
140620,
140621,
},
["Ativar Sino"] = {
140627,
},
["Prisão Eterna"] = {
140629,
},
["Asas de Mantídeo Marrons"] = {
140633,
},
["Conjurar Elementais"] = {
140634,
140635,
140636,
},
["Barreira de Arcanital"] = {
140661,
140662,
},
["Chance de Acerto Crítico Nula"] = {
140664,
},
["Cancelar Aura da Cena"] = {
140670,
},
["Rugido Horripilante"] = {
140673,
232331,
425035,
},
["Pisada de Trepidação"] = {
140676,
},
["Lançar Estalactite"] = {
140677,
},
["Sopro Corrosivo"] = {
140684,
140685,
140686,
162236,
162238,
174453,
283578,
283621,
283623,
385172,
413483,
1296957,
1301491,
1301493,
1303103,
},
["Flagquest The Mission"] = {
140698,
},
["Casca de Cristal: Capacidade máxima!"] = {
140701,
},
["Defending the Rift Kill Credit - backup"] = {
140705,
},
["Canalizando Tempestades"] = {
140708,
},
["Recruta do G.O.P.E."] = {
140713,
140714,
142021,
142022,
142783,
142784,
},
["See Chat Bubble on Toya"] = {
140723,
},
["[DNT] Tell Feather to Loop Hold"] = {
140732,
},
["Bebida Correta"] = {
140738,
},
["Bebida Incorreta"] = {
140739,
},
["Ator Mingus Morto"] = {
140745,
},
["Fogo do Titã"] = {
140746,
140747,
},
["Mirada do Titã"] = {
140748,
140750,
},
["Ira do Titã"] = {
140751,
140752,
223132,
223911,
390524,
},
["Olhar do Titã"] = {
140754,
140755,
252514,
252515,
},
["Alvo de Bola"] = {
140770,
140771,
465285,
},
["Ping Quilen Statue Mount Bunny"] = {
140773,
},
["Elmo do Comando de Proteção"] = {
140782,
},
["Destruir Cetro"] = {
140783,
},
["Cancelar Aura de Taoshi no Criador de Demônios"] = {
140785,
},
["Feed Appearance Spell (Alternate Color) [DNT]"] = {
140788,
},
["Cancelar Avivamento Trovejante nos Jogadores"] = {
140791,
},
["Começar Procurar Sinal"] = {
140793,
},
["Dippy/Doopy Actor Slain"] = {
140796,
},
["Luz de Transformação Abençoada"] = {
140799,
},
["Iniciar Infiltração do Templo"] = {
140802,
},
["Área Hexagonal 01"] = {
140822,
},
["Área Hexagonal 02"] = {
140823,
},
["Área Hexagonal 03"] = {
140824,
},
["Área Hexagonal 04"] = {
140825,
},
["Área Hexagonal 05"] = {
140826,
},
["Área Hexagonal 06"] = {
140827,
},
["Hexágono Mestre"] = {
140828,
},
["Auto Veneno"] = {
140829,
},
["Evocar Veneno"] = {
140830,
},
["Explosão Venenosa Terrível"] = {
140832,
},
["Internal Brawl Test"] = {
140840,
},
["Peito d'Armas em Escamas Artesanal do Gladiador Terrível"] = {
140841,
},
["Omoplatas de Medoplaca Artesanais do Gladiador Terrível"] = {
140842,
},
["Guarda-pernas de Medoplaca Artesanais do Gladiador Terrível"] = {
140843,
},
["Elmo de Medoplaca Artesanal do Gladiador Terrível"] = {
140844,
},
["Manoplas de Medoplaca Artesanais do Gladiador Terrível"] = {
140845,
},
["Peito d'Armas de Medoplaca Artesanal do Gladiador Terrível"] = {
140846,
},
["Estase Ocular"] = {
140849,
143006,
},
["Hexos Ride"] = {
140850,
},
["[DNT] Durumu Entrance Stalker"] = {
140853,
},
["Teleport to Durumu [DNT]"] = {
140854,
},
["Troca de Socos"] = {
140858,
},
["Esquivar-se para a Esquerda"] = {
140859,
},
["Esquivar-se para a Direita"] = {
140860,
},
["Esquivar-se para Trás"] = {
140861,
},
["Gancho de Direita"] = {
140862,
141100,
330264,
},
["Eu sou Mordisco"] = {
140864,
},
["Bônus de Mordisco"] = {
140865,
},
["Life Drain Warning[DNT]"] = {
140866,
},
["Gancho de Esquerda"] = {
140868,
141041,
330269,
},
["Efeito de Hozen-Fu Extremo"] = {
140872,
},
["Retorno da Esquiva"] = {
140873,
},
["Evocar Veículo de Ty'thar"] = {
140875,
},
["Vagonete da Aliança"] = {
140876,
},
["Efeito de Script da Almirante Rogers"] = {
140885,
},
["Aura de Prevenção da Morte de Ty'thar"] = {
140887,
},
["Capou!"] = {
140889,
},
["MAZE STARTS HERE  - 1 [DNT]"] = {
140898,
},
["MAZE STARTS HERE  - 2 [DNT]"] = {
140899,
},
["MAZE STARTS HERE  - 3 [DNT]"] = {
140900,
},
["MAZE STARTS HERE  - 4 [DNT]"] = {
140901,
},
["MAZE STARTS HERE  - 5 [DNT]"] = {
140902,
},
["MAZE STARTS HERE  - 6 [DNT]"] = {
140903,
},
["MAZE STARTS HERE  - 7 [DNT]"] = {
140904,
},
["MAZE STARTS HERE  - 8 [DNT]"] = {
140905,
},
["MAZE STARTS HERE  - 9 [DNT]"] = {
140906,
},
["MAZE STARTS HERE  - 10 [DNT]"] = {
140907,
},
["MAZE STARTS HERE  - 11 [DNT]"] = {
140908,
},
["MAZE STARTS HERE  - 12 [DNT]"] = {
140909,
},
["MAZE STARTS HERE  - 13 [DNT]"] = {
140910,
},
["MAZE STARTS HERE  - Collected [DNT]"] = {
140911,
},
["Instalar Caixabum"] = {
140912,
},
["Derrubar!"] = {
140913,
},
["Levante-se"] = {
140915,
},
["Acender Pavios"] = {
140918,
},
["Portão Lacrado"] = {
140923,
},
["Cabum Encaixotado Melhorado"] = {
140924,
},
["Aparador de Reconexão"] = {
140925,
},
["Test Cone Spell"] = {
140927,
},
["Canal de Porta Lacrada"] = {
140929,
},
["Caixabum"] = {
140930,
},
["Evocar Espírito de Escornante"] = {
140945,
140947,
},
["Fixação Atroz"] = {
140946,
},
["Elo Fraco"] = {
140948,
140949,
},
["Explosão de Bagagem de Grômulo"] = {
140950,
298063,
},
["Explode-sim"] = {
140954,
},
["Bom Sorte-sim"] = {
140955,
},
["Levantar Luvas"] = {
140957,
},
["Lançar Sorte-sim"] = {
140962,
},
["Evocar Sorte-sim"] = {
140964,
},
["Lançar Sorte-não"] = {
140967,
},
["Evocar Sorte-não"] = {
140968,
},
["Lançar Sorte-sim(não)"] = {
140969,
},
["Sorte-não"] = {
140975,
},
["Goblin Corrupto"] = {
140980,
143386,
},
["Canção de Flauta"] = {
140982,
},
["Cantata de Flooting"] = {
140983,
},
["Ária do Sorte-sim Ruim"] = {
140986,
},
["Lançar Flauta da Sorte"] = {
140988,
},
["Npc Join Player Party Test Spell (Internal Only)"] = {
140989,
},
["Menor Bomba Morta"] = {
140992,
},
["Durumu Eye Trail - Orange [DNT]"] = {
141006,
},
["Durumu Eye Trail - Red [DNT]"] = {
141008,
},
["Durumu Eye Trail - Blue [DNT]"] = {
141009,
},
["Durumu Eye Trail - Yellow [DNT]"] = {
141010,
},
["Exit Chamber [DNT]"] = {
141014,
},
["Cosmetic - Parachute (Chest)"] = {
141016,
},
["Cantar"] = {
141017,
141018,
358428,
358429,
1246327,
},
["Evocar Sorte-sim Ruim"] = {
141019,
},
["Chamar Sorte-sim Ruim"] = {
141020,
},
["Sorte-sim Ruim"] = {
141027,
},
["Peguei minha Bagagem de Grômulo"] = {
141029,
},
["Detonação Penosa"] = {
141038,
141039,
},
["Salta Próximo ao Surgir"] = {
141040,
},
["Punhos Velozes"] = {
141046,
},
["Bobina de Tesla Gnômica Visual"] = {
141047,
},
["Stealth and Invisibility Detection [DNT]"] = {
141048,
141753,
141956,
413451,
},
["Teste dos Efeitos"] = {
141049,
},
["Effects Test - Clean-Up"] = {
141050,
},
["Pulo Sinistro"] = {
141053,
},
["Sair do Grupo do Jogador"] = {
141057,
144417,
221181,
},
["Sobrecarregado!"] = {
141059,
201434,
201436,
210538,
213896,
215428,
293935,
387977,
},
["Pedra, Papel e Tesoura!"] = {
141060,
141206,
},
["Cast Filter[DNT]"] = {
141062,
289554,
},
["Chapéu Feminino"] = {
141063,
},
["Bobina de Tesla Sobrecarregando"] = {
141065,
},
["Esvoaçar"] = {
141066,
423064,
1259692,
},
["Fundir Visual"] = {
141068,
141075,
},
["Papel"] = {
141071,
141072,
},
["Tesoura"] = {
141073,
141074,
},
["Sopro Frio"] = {
141076,
141078,
348271,
},
["Activate After Fight Feathers[DNT]"] = {
141079,
},
["Experimental: Glowing Wolf Eyes"] = {
141080,
},
["Blindado"] = {
141084,
},
["Ativar Barril Aleatório"] = {
141099,
141847,
},
["Evocar Pavio"] = {
141101,
},
["Soco da Linha de Cintura"] = {
141102,
},
["Jeremy's Time Spell"] = {
141118,
},
["E.C.A. Elétrica"] = {
141129,
},
["Totem da Visão Distante"] = {
141130,
155101,
},
["Quicar"] = {
141140,
141141,
230672,
255463,
271614,
271629,
275458,
308118,
1257924,
1258409,
1297849,
1299854,
1299855,
},
["Quicada Crítica!"] = {
141142,
},
["Aparo com Florete"] = {
141152,
},
["Experimento Fracassado"] = {
141155,
},
["Artefato do Vaso (Visual de Criatura)"] = {
141160,
},
["Vase Artifact (Create Area Trigger)"] = {
141161,
},
["Artefato Vaso"] = {
141163,
},
["Book Artifact (Creature Visual)"] = {
141164,
},
["Book Artifact (Create Area Trigger)"] = {
141165,
},
["Artefato Livro"] = {
141166,
},
["Artefato Pergaminho"] = {
141169,
},
["Scroll Artifact (Create Area Trigger)"] = {
141171,
},
["Scroll Artifact (Creature Visual)"] = {
141172,
},
["Canal de Experimento"] = {
141185,
},
["Brasafunda"] = {
141186,
},
["Talho Vertical"] = {
141187,
142894,
},
["Golpe às Cegas"] = {
141189,
141290,
246120,
246377,
442913,
},
["Vaguear"] = {
141191,
141292,
199451,
246122,
412464,
433030,
442915,
1315471,
},
["Cutilada às Cegas"] = {
141192,
442919,
},
["Caixote de Artefatos"] = {
141194,
},
["Crate of Artifacts (Create Area Trigger)"] = {
141195,
},
["Crate of Artifacts (Creature Visual)"] = {
141196,
},
["Ativar Cutilada"] = {
141197,
},
["Escudo de Urtharges"] = {
141203,
141387,
},
["Reação do Porta-bandeira da Horda"] = {
141204,
},
["Reação do Porta-bandeira da Aliança"] = {
141205,
},
["Atirar! Lançamento Invertido"] = {
141207,
},
["RPS Winner Check"] = {
141209,
},
["Vagonete da Horda"] = {
141210,
},
["Ordenar Tiro"] = {
141222,
141223,
},
["Escolher Pedra"] = {
141224,
141226,
1266205,
},
["Ventos Altos"] = {
141225,
},
["Artifact Pickup - Normal (Visual Only)"] = {
141227,
},
["Evocar Brilhozinho"] = {
141228,
},
["Preparando-se para Descarregar..."] = {
141230,
},
["Impulso Ascendente"] = {
141235,
315597,
370388,
383869,
383870,
383897,
383898,
393580,
416828,
},
["Evocar Ventos Altos"] = {
141236,
},
["Lançar Papel"] = {
141237,
321095,
},
["Tapa Coolup"] = {
141238,
},
["Evocar Pedras Fracas"] = {
141239,
141240,
},
["Coleção de Artefatos"] = {
141241,
},
["Pedras Fracas"] = {
141242,
141247,
},
["Congelamento Global de Lançamento de Feitiço"] = {
141245,
},
["Evocar Pedras"] = {
141246,
141248,
},
["Coberto de Papel"] = {
141249,
},
["Jogo Empatado (Pedra)"] = {
141250,
},
["Treinamento de Resistência"] = {
141252,
264662,
382940,
},
["Base da Vênus Papa-moscas"] = {
141253,
},
["Goren Visual"] = {
141254,
154451,
},
["Evocar Lacaio de Areia"] = {
141257,
},
["Teleporte de Thatt"] = {
141260,
},
["Evocar Vênus Papa-moscas"] = {
141261,
},
["Alvo de Lançar Bombas"] = {
141263,
141443,
142859,
},
["Vênus Papa-moscas"] = {
141265,
},
["Escolher Papel"] = {
141267,
141338,
},
["Lançar Tesoura"] = {
141268,
},
["Evocar Tesoura Quebrada"] = {
141269,
141270,
},
["Reverse Cast Give Credit 1"] = {
141272,
},
["Chapéu de Princesa"] = {
141273,
},
["Reverse Cast Give Credit 2"] = {
141275,
},
["Evocar Ga'nar"] = {
141279,
143664,
143891,
149075,
149567,
149760,
149774,
150151,
151700,
},
["Explosives Stash Cosmetic"] = {
141280,
143418,
},
["Run To Cache Dummy"] = {
141281,
},
["Dropping Gunpowder Cosmetic"] = {
141282,
},
["Face de Espada"] = {
141283,
},
["Gunpowder Drop Channel Cosmetic"] = {
141284,
},
["Gunpowder Trail Channel Cosmetic"] = {
141285,
},
["Summon Vehicle to Ride to Exiles"] = {
141287,
},
["Artifact Pickup - Combo Bonus (Visual Only)"] = {
141289,
},
["Summon Vehicle to Ride to Canyon"] = {
141291,
},
["KneelLoop Anim Kit Flavor"] = {
141296,
},
["Reverse Cast Give Credit 3"] = {
141297,
},
["Give Wolf Credit 3 + Apply Aura"] = {
141298,
},
["Summon Barricade Missile Bunny 2"] = {
141300,
},
["Trigger Barricade Missile Bunnies 1-2"] = {
141301,
},
["Casca"] = {
141303,
},
["Summon Barricade Missile Bunny 3"] = {
141304,
},
["Summon Barricade Missile Bunny 4"] = {
141305,
},
["Trigger Barricade Missile Bunnies 3-4"] = {
141306,
},
["Summon Barricade Explode Bunny 2"] = {
141307,
},
["Kill Credit: Frostwolf Exile"] = {
141312,
},
["Reproduzir Cena"] = {
141313,
1308558,
151119,
154933,
155901,
156867,
157598,
157747,
158199,
158286,
158380,
158597,
158614,
159081,
159323,
159341,
159342,
159343,
159352,
159376,
161174,
161175,
161758,
161759,
161760,
162060,
163413,
165258,
166523,
166524,
167257,
169788,
170312,
172784,
176779,
178459,
226372,
239285,
241681,
279645,
291067,
291237,
308543,
311007,
316684,
318810,
325363,
326252,
328645,
330502,
333035,
333196,
333309,
334087,
334571,
343493,
347672,
353709,
358532,
362977,
366397,
366414,
421099,
421138,
422707,
422708,
422709,
422710,
422711,
422715,
422718,
422719,
428527,
428528,
441666,
447386,
450046,
454467,
455916,
455918,
455920,
455921,
455922,
464916,
467652,
467654,
467659,
467661,
467702,
467703,
467706,
467711,
467712,
467713,
469988,
473018,
1242762,
1250547,
1282849,
1282851,
1287311,
1287338,
},
["Canhão de Laser"] = {
141314,
},
["Raiva Zandalari"] = {
141315,
},
["Batedor Barbarrocha Libertado"] = {
141316,
},
["Seguindo uma Trilha de Sangue"] = {
141320,
141322,
143307,
},
["Tracking a Blood Trail - Clean Up"] = {
141321,
},
["Vampírico"] = {
141324,
142151,
},
["Explosão Volátil"] = {
141326,
195712,
234707,
300095,
333225,
333253,
333255,
424913,
1290650,
},
["Preparado Volátil"] = {
141327,
183005,
184836,
184837,
208007,
350901,
441362,
441368,
441375,
441379,
443003,
},
["Elemental Death (General Trigger 1 on Boss)"] = {
141328,
},
["Estandarte da Raiva Zandalari"] = {
141329,
},
["Cadeia de Raios Visual"] = {
141335,
},
["Hose Cosmetic Spell"] = {
141336,
},
["O Rei e o Conselho"] = {
141337,
},
["O Chefe Guerreiro e a Escuridão"] = {
141339,
},
["Evocar Livros Rasgados"] = {
141343,
141344,
},
["The Warchief and the Darkness - Complete"] = {
141347,
},
["Escolher Tesoura"] = {
141348,
141349,
},
["Empate (Papel)"] = {
141350,
},
["Empate (Tesoura)"] = {
141351,
},
["Evocar Tesoura"] = {
141352,
141353,
},
["Tesoura Visual"] = {
141358,
},
["Foguete Praticamente Certeiro"] = {
141359,
141361,
},
["Criar Minério de Ferro Fantasma"] = {
141363,
},
["Cenário: Adaga no Escuro"] = {
141364,
},
["Cenário: Um pouco de paciência"] = {
141366,
},
["Cenário: Batalha em alto mar"] = {
141367,
},
["Cenário: Sangue na neve"] = {
141368,
},
["Cenário: Os Segredos das Cavernas Ígneas"] = {
141372,
},
["Cenário: Coração Sombrio de Pandária"] = {
141375,
},
["Entregar Suprimentos"] = {
141378,
217330,
218166,
384297,
384328,
384402,
387875,
},
["Escopeta"] = {
141381,
149308,
149309,
149317,
370291,
370292,
},
["Caminho do último imperador: Evocar o Vidente Hao Pham Roo"] = {
141384,
},
["Munição de Escopeta"] = {
141389,
149310,
},
["Sem munição"] = {
141390,
149311,
158340,
},
["Atirar em Legalista"] = {
141392,
},
["Modo de Ataque"] = {
141395,
264232,
},
["Intensificando Ataque"] = {
141396,
},
["Modo Artilharia"] = {
141400,
246301,
},
["Precisão de Artilharia"] = {
141401,
},
["Evocar H2-0"] = {
141402,
},
["Criar Kyparita"] = {
141406,
},
["Evocar Trecho de Fogo"] = {
141408,
},
["Evocar Totalmente Congelado"] = {
141409,
314873,
},
["Ataque de Artilharia"] = {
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
159135,
160298,
160299,
162075,
162077,
164399,
168338,
178665,
178666,
180080,
180082,
185649,
185658,
188736,
188886,
188896,
188898,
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
},
["Livros Rasgados"] = {
141412,
},
["Acompanhando"] = {
141414,
},
["Estilhaçar Feitiço"] = {
141421,
},
["Sabedoria de Hekima"] = {
141423,
},
["Esguicho de Veneno"] = {
141427,
},
["Nevasca Gela Ossos"] = {
141428,
},
["Pequenos Cortes de Papel"] = {
141429,
},
["Bola de Papel"] = {
141431,
},
["Fim da Cena"] = {
141432,
},
["Lobinho Mau"] = {
141433,
},
["Zelador do Viveiro"] = {
141434,
},
["Eterespaço Abissal"] = {
141435,
},
["Planáguas"] = {
141436,
},
["Ondino Maculado"] = {
141437,
},
["Bagata Todo Mundo"] = {
141444,
},
["Espreitador Presacurva"] = {
141446,
},
["Aniquilador de Bolso"] = {
141447,
},
["Arauto do Caos Inferior"] = {
141448,
},
["Filhote de Águia Fênix"] = {
141449,
},
["Tito"] = {
141450,
},
["Diabrete Bestial"] = {
141451,
},
["50% de Redução de Ameaça"] = {
141453,
},
["Path of the Last Emperor: Summon Climbing Rope Bunny"] = {
141460,
},
["Rochas em Queda"] = {
141461,
141463,
163897,
163900,
199458,
199460,
295465,
295469,
295534,
302971,
1279809,
},
["Sabedoria do Imperador"] = {
141464,
},
["Sangue do Mortraz"] = {
141466,
141469,
141500,
},
["Corte de Papel"] = {
141467,
262875,
312816,
},
["Explosão de Sabotagem"] = {
141468,
},
["Tesoura Cortante"] = {
141470,
141471,
},
["Lágrimas de Neltharion"] = {
141483,
141505,
143303,
143304,
143305,
143306,
},
["Projétil de Morteiro"] = {
141486,
141487,
},
["Evocar Ira Flamejante"] = {
141488,
},
["Pó Cegante para Assassinos"] = {
141495,
141498,
141515,
},
["Água no Tanque"] = {
141496,
},
["Test Event Trigger"] = {
141497,
},
["Derramar Água"] = {
141499,
},
["Desafio de Yu'lon"] = {
141501,
141518,
141519,
141520,
141521,
141522,
141523,
141524,
141525,
141526,
141527,
},
["Levando Ouro"] = {
141503,
},
["Phase Placement Script YU'LON"] = {
141506,
},
["Evaporar"] = {
141507,
437450,
450853,
461542,
464311,
464315,
464320,
1266473,
},
["Pó de Clarão para Assassinos"] = {
141508,
141509,
141516,
},
["Reinado do Fogo"] = {
141510,
141511,
141512,
141513,
142017,
142348,
143603,
143604,
},
["Barril Laranja"] = {
141514,
},
["Phase Prevention Aura - Jade Temple"] = {
141529,
},
["Path of the Last Emperor: Rope Anchor Visual"] = {
141530,
},
["Phase 01 Detector"] = {
141535,
141676,
141761,
141822,
},
["Caminho do último imperador"] = {
141543,
},
["Phase 02 Detector"] = {
141549,
141678,
141765,
141824,
},
["Aliança Visual"] = {
141551,
162651,
178737,
178738,
},
["Horda Visual"] = {
141555,
162660,
178736,
178739,
},
["Armadura de Mecha Alfa"] = {
141558,
},
["Razorbite Facing"] = {
141560,
},
["Force Player to Summon H2-0"] = {
141568,
},
["Phase 03 Detector"] = {
141569,
141684,
141768,
141826,
},
["Evocar Andarilho do Sol Dezco"] = {
141570,
},
["Phase 04 Detector"] = {
141572,
141687,
141773,
141828,
},
["Phase 05 Detector"] = {
141573,
141692,
141779,
141830,
},
["Phase 06 Detector"] = {
141574,
141697,
141781,
141833,
},
["Phase 07 Detector"] = {
141575,
141699,
141783,
141835,
},
["Phase 08 Detector"] = {
141576,
141701,
141786,
141837,
},
["Phase 09 Detector"] = {
141592,
141704,
141788,
141839,
},
["Phase 10 Detector"] = {
141594,
141707,
141792,
141841,
},
["Vitória de Lei Shi"] = {
141597,
},
["Camuflado"] = {
141606,
141610,
},
["Desvanecimento de Alpha"] = {
141608,
168015,
},
["Ódio Derretido"] = {
141612,
141614,
143400,
},
["Água Ionizada"] = {
141613,
},
["Arma"] = {
141617,
141638,
165943,
165946,
419889,
419890,
419891,
419892,
420072,
420073,
420074,
420075,
423956,
423957,
423958,
423959,
423960,
},
["Impacto de Seta de Gelo"] = {
141621,
},
["Réplica Ígnea"] = {
141624,
},
["Queimadura de Tocha"] = {
141627,
},
["Recarga"] = {
141639,
141649,
246735,
298624,
334485,
337718,
337916,
353098,
374398,
436186,
436193,
436194,
},
["Coletar Explosivos"] = {
141640,
179701,
},
["Reconhecendo a Barreira Dranosh'ar"] = {
141642,
},
["Evocar Barril Explosivo"] = {
141644,
159741,
159742,
159743,
159744,
159746,
},
["Essa foi por pouco!"] = {
141647,
},
["Sendo rastreado"] = {
141648,
},
["\"A Little Field Work\" - Completion Credit"] = {
141652,
},
["Arco Instável"] = {
141653,
},
["Remove Scouting Dranosh'ar and Clean-Up"] = {
141654,
},
["Salto de Wrathion"] = {
141655,
},
["Criar Folha de Chá Verde"] = {
141656,
},
["Criar Papoula-da-chuva"] = {
141657,
},
["Criar Flor-de-seda"] = {
141658,
},
["Criar Lírio-das-neves"] = {
141659,
},
["Criar Chapéu dos Tolos"] = {
141660,
},
["Criar Planta Profanada"] = {
141661,
},
["Raiva Primeva"] = {
141663,
204276,
243818,
244812,
264667,
272678,
288267,
288269,
289520,
357650,
1242159,
},
["Desafio de Xuen"] = {
141666,
141671,
141677,
141680,
141685,
141690,
141695,
141698,
141700,
141703,
141706,
},
["Cosmetic - Kneel+Work Breakable"] = {
141667,
},
["Cosmetic - Kneel + Skinning Breakable"] = {
141668,
},
["Phase Placement Script XUEN"] = {
141669,
},
["Imagem"] = {
141672,
231619,
},
["Imagem Vendada"] = {
141673,
},
["Phase Prevention Aura - Tiger Temple"] = {
141675,
},
["Orb of Power (Create Area Trigger)"] = {
141682,
},
["Orb of Power (Creature Visual)"] = {
141683,
},
["Orb of Healing (Creature Visual)"] = {
141689,
},
["Orb of Healing (Create Area Trigger)"] = {
141691,
},
["Presença do Draconato"] = {
141696,
141705,
142487,
},
["Summon Healing Orb A (DNT)"] = {
141702,
},
["Cola Grudenta à Beça"] = {
141708,
},
["Enxofre Derretido"] = {
141709,
141710,
141716,
141717,
184404,
},
["Evocar Saqueador de Caravana"] = {
141714,
},
["Summon Healing Orb B (DNT)"] = {
141718,
},
["Summon Healing Orb C (DNT)"] = {
141719,
},
["Summon Healing Orb D (DNT)"] = {
141720,
},
["Summon Destruction Orb A (DNT)"] = {
141721,
},
["Summon Destruction Orb B (DNT)"] = {
141723,
},
["Summon Destruction Orb C (DNT)"] = {
141724,
},
["Summon Destruction Orb D (DNT)"] = {
141725,
},
["Pedra Zulu"] = {
141728,
141734,
},
["Launch Task: Scorpar Husks"] = {
141729,
},
["Launch Task: Wooly Clefthoof Pelts"] = {
141730,
},
["Launch Task: Thunderlord Insignias"] = {
141731,
},
["Launch Task: Warm Frostpear Bulbs"] = {
141732,
},
["Launch Task: Kill Gron"] = {
141733,
},
["Add Summon Visual"] = {
141735,
},
["Desafio aceito"] = {
141743,
143003,
},
["Bálsamo Linguavil"] = {
141746,
},
["Add Summon Visual Wrapper"] = {
141747,
},
["Zulu"] = {
141752,
},
["Evocar Vol'jin"] = {
141755,
284180,
284480,
285299,
},
["Desafio de Niuzao"] = {
141756,
141758,
141764,
141766,
141772,
141777,
141780,
141782,
141784,
141787,
141791,
},
["Phase Placement Script NIUZAO"] = {
141757,
},
["Phase Prevention Aura - Ox Temple"] = {
141759,
},
["Amarrar Corda de Escalada"] = {
141760,
141790,
141814,
141907,
141908,
},
["Path of the Last Emperor: Cancel Lead Climber"] = {
141762,
},
["Mochila"] = {
141763,
472705,
},
["Tocha Linguavil"] = {
141767,
141769,
},
["Cena: Prelúdio da batalha do Monte Navalha"] = {
141774,
},
["Scene: Battle of Razor Hill Prelude - Clean Up"] = {
141776,
},
["Gahz'rooki"] = {
141789,
},
["Golpe Linguavil"] = {
141794,
},
["Evocar Paragão: Skeer"] = {
141795,
},
["Evocar Paragão: Hisek"] = {
141796,
},
["Evocar Paragão: Ka'roz"] = {
141797,
},
["Evocar Paragão: Korven"] = {
141798,
},
["Evocar Paragão: Kaz'tik"] = {
141799,
},
["Evocar Paragão: Xaril"] = {
141800,
},
["Evocar Paragão: Rik'kal"] = {
141801,
},
["Evocar Paragão: Iyyokuk"] = {
141802,
},
["Evocar Paragão: Kil'ruk"] = {
141803,
},
["Evocar Paragões"] = {
141804,
},
["Usar Venda"] = {
141805,
},
["Segurando Bomba"] = {
141806,
466496,
},
["Phase Prevention Aura - Crane Temple"] = {
141808,
},
["Desafio de Chi-Ji"] = {
141813,
141821,
141823,
141825,
141827,
141829,
141831,
141834,
141836,
141838,
141840,
},
["Phase Placement Script CHI-JI"] = {
141815,
},
["Caravan Credit Cover"] = {
141816,
},
["Lança Arremessada"] = {
141818,
261710,
},
["Arremesso Lançanegra"] = {
141819,
},
["Carregando Algo"] = {
141842,
},
["Infundir Armadura - Cinto"] = {
141843,
},
["Fique onde está, Caravana!"] = {
141848,
},
["Evocar Florete"] = {
141849,
},
["Olho Composto"] = {
141852,
148651,
},
["Pernas Fortes"] = {
141853,
143963,
143964,
148608,
148650,
},
["Mestre do Âmbar"] = {
141854,
142616,
148649,
},
["Mente Dominante"] = {
141855,
148648,
205367,
},
["Vasto Conhecimento de Boticário"] = {
141856,
148656,
},
["Cientista Louco"] = {
141857,
143277,
144829,
148654,
433079,
},
["Engenhoso"] = {
141858,
148653,
},
["Infundir Armadura - Peitoral"] = {
141861,
},
["Infundir Armadura - Botas"] = {
141863,
},
["Infundir Armadura - Luvas"] = {
141864,
},
["Infundir Armadura - Elmo"] = {
141865,
},
["Infundir Armadura - Perneiras"] = {
141866,
},
["Infundir Armadura - Ombros"] = {
141867,
},
["Clean Up Phase"] = {
141869,
142020,
},
["Test OG Visual Effect"] = {
141871,
},
["Chamar Elemental"] = {
141872,
},
["Target in Combat (DNT)"] = {
141875,
},
["Prender Bala de Canhão 1"] = {
141879,
},
["Prender Bala de Canhão 2"] = {
141880,
},
["Prender Bala de Canhão 3"] = {
141881,
},
["Impulso Linguavil"] = {
141882,
141883,
141884,
},
["Prender Pilha 1"] = {
141887,
},
["Prender Pilha 2"] = {
141888,
},
["Prender Pônei Inflável"] = {
141889,
},
["Chutar Mestre Para Fora"] = {
141890,
},
["Prender Gema de Ovo"] = {
141891,
},
["Pônei inflável"] = {
141898,
},
["Pilha"] = {
141904,
153016,
153026,
208248,
},
["Derramando Gema"] = {
141912,
},
["Gema de Ovo"] = {
141914,
},
["Path of the Last Emperor: Climbing Rope"] = {
141915,
},
["Encolhe-corpo Integral"] = {
141917,
},
["Cosmetic - Beam (Purple)"] = {
141922,
},
["Trigger to Nazgrim"] = {
141924,
},
["Trigger to Riko"] = {
141925,
},
["Trigger to Dark Shaman"] = {
141926,
},
["Dano Básico: Bronze"] = {
141927,
},
["Dor de Crescimento"] = {
141928,
},
["Palavra de Poder: Arrrr"] = {
141929,
141959,
},
["Vendo Cores"] = {
141930,
142458,
142459,
142460,
142461,
142462,
142463,
},
["Criar Wrathion Real"] = {
141935,
},
["Summon Transition Drill"] = {
141936,
},
["Lançar Bala de Canhão"] = {
141937,
},
["Adiciona: Skeer"] = {
141938,
},
["Adiciona: Hisek"] = {
141939,
},
["Adiciona: Ka'roz"] = {
141940,
},
["Adiciona: Korven"] = {
141941,
},
["Adiciona: Kaz'tik"] = {
141942,
},
["Adiciona: Xaril"] = {
141943,
},
["Adiciona: Rik'kal"] = {
141944,
},
["Adiciona: Iyyokuk"] = {
141945,
},
["Adiciona: Kil'ruk"] = {
141946,
},
["Equipamento de Espionagem: Passo Furtivo"] = {
141948,
141953,
},
["Lançar Pilha"] = {
141949,
},
["Lançar Pônei Inflável"] = {
141951,
385282,
465173,
},
["EXPLOSÃO ENORME"] = {
141954,
},
["Salvar/Dispensar Ajudante Alvo"] = {
141955,
},
["Path of the Last Emperor: Cancel Helping Seer Hao"] = {
141957,
},
["Trigger Player Defeat"] = {
141958,
143035,
},
["Dados Piratas Amaldiçoados"] = {
141961,
142060,
},
["Limpar Adds"] = {
141963,
},
["Pôr Fogo Em Si Mesmo"] = {
141964,
},
["Dádiva do Pirata"] = {
141968,
},
["Tambores Espirituais de Sen'jin"] = {
141970,
},
["Inconsciente"] = {
141985,
197827,
217749,
217750,
218231,
218298,
234263,
244177,
244180,
244195,
259263,
261652,
268615,
281146,
292268,
322694,
385634,
393433,
395118,
413959,
1269489,
1270354,
},
["Caravan Credit 01"] = {
142001,
},
["Escoltar Caravana"] = {
142003,
},
["Caravan Credit 02"] = {
142006,
},
["Caravan Credit 03"] = {
142007,
},
["Caravan Credit 04"] = {
142008,
},
["Caravan Credit 05"] = {
142009,
},
["Caravan Credit 06"] = {
142010,
},
["Caravan Credit 07"] = {
142011,
},
["Caravan Credit 08"] = {
142012,
},
["Caravan Credit 09"] = {
142013,
},
["Caravan Credit 10"] = {
142014,
},
["Trigger Player Victory"] = {
142019,
},
["Apagar Incêndio"] = {
142023,
},
["Fluido Vivo"] = {
142028,
},
["Horror Viscoso"] = {
142029,
},
["Imundito"] = {
142030,
},
["Barragem de Molotov"] = {
142041,
142042,
142044,
},
["Evocar Vol'jin e Baine"] = {
142045,
142051,
},
["Chamando Esquadrão de Sapadores"] = {
142056,
142076,
},
["Maldição do Alto-mar"] = {
142059,
},
["Rolar Dados Amaldiçoados"] = {
142061,
},
["Mod Scale -10%"] = {
142062,
},
["Dano Básico: Prata"] = {
142063,
},
["Dano Básico: Ouro"] = {
142064,
},
["Dano Básico: Infinito"] = {
142065,
},
["Trigger Advice 01"] = {
142066,
},
["Trigger Advice 02"] = {
142067,
},
["Trigger Advice 03"] = {
142068,
},
["Trigger Advice 04"] = {
142069,
},
["Trigger Advice 05"] = {
142070,
},
["Trigger Advice 06"] = {
142071,
},
["Acender Pavio"] = {
142072,
280513,
288201,
},
["Corcel de Regresso"] = {
142073,
},
["Trigger Start VO"] = {
142075,
},
["Trigger Wrathion Speech"] = {
142079,
142080,
142082,
142334,
143496,
143520,
143521,
143522,
},
["Brasas Esmagadoras"] = {
142091,
142092,
142093,
142094,
},
["Deus Antigo/ Energizado pelo Sha"] = {
142098,
},
["Chamar Mugg"] = {
142099,
},
["Salto Bocafiada"] = {
142100,
},
["Destaque da Cerveja dos Sonhos"] = {
142101,
},
["Trovoada Titânica"] = {
142108,
},
["Guardião Amaldiçoado"] = {
142109,
},
["Grito Interruptor"] = {
142111,
268240,
},
["Reprovado"] = {
142112,
147497,
149660,
},
["Cursed Pirate Visuals"] = {
142114,
},
["Autobônus"] = {
142115,
142408,
142409,
143679,
143680,
},
["Saque do Cenário Heroico 5.3"] = {
142116,
},
["Machado Rodopiante"] = {
142123,
142125,
142127,
162155,
162156,
162157,
180882,
180883,
219166,
219193,
266191,
266192,
1251801,
1251805,
},
["Prêmio - Postos de Comando Kor'kron"] = {
142126,
},
["Path of the Last Emperor: Create Seer Hao Checkpoint"] = {
142128,
},
["Prêmio - Operação: Destruição dos Lançanegra"] = {
142131,
},
["Prêmio - Linhas de Suprimentos Kor'kron"] = {
142133,
},
["Embaixador da Aliança"] = {
142134,
},
["Chuva de Pedra"] = {
142139,
},
["Vida de Pirata"] = {
142140,
142143,
},
["Elaglo Chega"] = {
142141,
},
["Enxame de Foguetes"] = {
142142,
142144,
142146,
142147,
},
["Path of the Last Emperor: GT 2 to Rope Bunny"] = {
142145,
},
["Uivo de Horror"] = {
142152,
},
["Coração de Y'Shaarj"] = {
142154,
},
["Heart Corruption Visual"] = {
142155,
},
["Gerador de Teleportador"] = {
142156,
},
["Egresso"] = {
142162,
142164,
},
["Kill Credit - Anchor A"] = {
142165,
},
["Kill Credit - Anchor B"] = {
142166,
},
["Kill Credit - Anchor C"] = {
142167,
},
["Kill Credit - Anchor D"] = {
142168,
},
["Kill Credit - Anchor E"] = {
142169,
},
["Passo Furtivo Hemorrágico"] = {
142171,
},
["Mirando com Escopeta"] = {
142176,
},
["Feixe de Corda de Jet ski de Tartaruga"] = {
142179,
142183,
},
["Battle of Sen'jin - Prep"] = {
142182,
},
["Spawn Orbs (Force Cast)"] = {
142184,
},
["Turtle Jetski Water Jet Visual"] = {
142185,
},
["Manter Wrathion"] = {
142186,
142188,
142277,
142289,
},
["Montando Tartarugas Marinhas"] = {
142187,
},
["Detonação de Glóbulo de Âmbar"] = {
142191,
},
["Corrente do Guardião"] = {
142192,
142883,
154263,
154639,
154683,
154831,
349910,
349920,
},
["Teleportar para fora"] = {
142193,
198022,
},
["Path of the Last Emperor: Phase Aura"] = {
142197,
},
["Guiar Alpinista"] = {
142198,
},
["Bombas de Veneno"] = {
142199,
142200,
142209,
},
["Força Maléfica"] = {
142202,
142203,
142840,
},
["Guloseima para Ajudantes Inferior"] = {
142204,
},
["Summon Uncle Bob Intro Controller"] = {
142206,
},
["Desaparecer Wrathion"] = {
142207,
},
["Toxina Voadora"] = {
142208,
},
["Challenge Kill Credit"] = {
142213,
},
["Wrathion se Torna Recrutador"] = {
142215,
},
["\"Gathering Intelligence\" - Riko Tracking Flagged"] = {
142223,
},
["\"Gathering Intelligence\" - Zaela Tracking Flagged"] = {
142224,
},
["Caça ao Tubarão"] = {
142225,
},
["\"Gathering Intelligence\" - Nazgrim Tracking Flagged"] = {
142226,
},
["Path of the Last Emperor: Maintain Summon and Vehicle Aura"] = {
142231,
},
["Galinha Camuflada"] = {
142233,
},
["Campeão de Briga"] = {
142234,
142239,
142240,
142241,
142242,
142243,
142244,
142245,
142246,
142247,
142248,
142249,
143625,
},
["Disable Spec Swap"] = {
142236,
},
["Evocar Tubarão Baleia"] = {
142237,
},
["Curar Ilusão"] = {
142238,
142336,
},
["Test Reputation Set"] = {
142250,
},
["Ressurreição da Não Nascida"] = {
142255,
},
["Val'kyr Não Nascida"] = {
142256,
1294046,
},
["Concentração da Val'kyr Não Nascida"] = {
142258,
},
["Evocar Mestre Gadrin"] = {
142259,
},
["Falcodrago Vermelho Encouraçado"] = {
142266,
},
["Resistência dos Sertões"] = {
142271,
},
["Arroto Granabrau"] = {
142274,
142275,
},
["Inchaço Granabrau"] = {
142278,
},
["Granabrau"] = {
142279,
},
["Rapidez dos Sertões"] = {
142280,
},
["Letalidade do Escorpião"] = {
142286,
},
["Autopenalidade"] = {
142291,
},
["Derrotado"] = {
142292,
179844,
217410,
397752,
397754,
403669,
407893,
414651,
1268879,
1268880,
1289817,
},
["Shuriken Envenenado"] = {
142295,
},
["Mugga Tu"] = {
142297,
},
["Fechar Portas"] = {
142300,
},
["Sangue Febril"] = {
142302,
},
["Talho Doentio"] = {
142303,
},
["Cancelar Sangue Febril"] = {
142304,
},
["Player Summon Wrathion (Xuen Completion)"] = {
142305,
},
["Terra Arruinada"] = {
142306,
142307,
142308,
142309,
142310,
142311,
142316,
},
["Summon Wrathion (Xuen Completion)"] = {
142312,
},
["Camuflando Galinha Camuflada"] = {
142313,
},
["Sangue Cáustico"] = {
142315,
235679,
235681,
374327,
1283687,
1283690,
},
["Demônios do Passado"] = {
142319,
142390,
},
["Ricochetear Machado"] = {
142324,
},
["Arma Gêiser Shado-Pan"] = {
142325,
},
["Encharcar"] = {
142326,
},
["Fúria Crepitante"] = {
142327,
1269215,
},
["Chão Eletrizado"] = {
142329,
145547,
1213153,
1213154,
},
["Evocar Imagem de Asa da Morte"] = {
142330,
142332,
142441,
142443,
},
["Manter Imagem de Asa da Morte"] = {
142331,
142442,
},
["Trigger Deathwing Speech"] = {
142333,
},
["Ping Wrathion"] = {
142335,
376354,
},
["Abrir Portas"] = {
142337,
300793,
},
["Totem de Seta Venenosa"] = {
142339,
142341,
145549,
},
["Totem de Magma Instável"] = {
142340,
142342,
142344,
142346,
},
["Barreira Caótica"] = {
142343,
},
["Subir na Gangorra"] = {
142347,
},
["Olhos do Destruidor"] = {
142349,
},
["Feitiço de Vitória do Gêiser de Tórtus"] = {
142350,
},
["Evocar Elemental Derretido"] = {
142352,
142353,
142354,
142355,
142495,
142496,
142497,
142498,
},
["Ilusão Goblínica"] = {
142364,
},
["Teleporte para Vila Catraca"] = {
142365,
},
["Integrante do Grupo de Wrathion"] = {
142369,
},
["Controlar Gerônimo"] = {
142372,
},
["Um"] = {
142373,
},
["Dois"] = {
142374,
},
["Três"] = {
142375,
},
["Quatro"] = {
142376,
},
["Cinco"] = {
142377,
},
["Seis"] = {
142378,
},
["Sete"] = {
142379,
},
["Oito"] = {
142380,
},
["Seta Agourenta"] = {
142382,
},
["Ciclone Negro"] = {
142383,
142384,
142385,
220246,
220247,
220256,
220259,
220263,
220268,
},
["Cálculo"] = {
142386,
142517,
},
["Arco Derretido"] = {
142387,
},
["Tiny Hitbox"] = {
142394,
},
["5.3 Scenario - Heroic - Push Loot"] = {
142397,
},
["Tornado Stalker Area Trigger"] = {
142399,
},
["Calor Fumegante"] = {
142400,
375317,
},
["Player Summon Wrathion (Yu'lon Completion)"] = {
142402,
},
["Summon Wrathion (Yu'lon Completion)"] = {
142404,
},
["Golpes Incandescentes"] = {
142406,
142407,
},
["Rede Lançanegra"] = {
142410,
},
["Forragem de Kor'kron de Thrall"] = {
142411,
},
["Cálculo Insano: Gume Ardente"] = {
142416,
},
["Cálculo Insano:"] = {
142417,
},
["Custom - Cosmetic Net Self"] = {
142418,
},
["Defesa de Zen'tabra"] = {
142419,
},
["Comentário de Zen'tabra"] = {
142420,
},
["Chute Ascendente"] = {
142422,
},
["Trigger Wrathion's Attack"] = {
142425,
},
["Zen'tabra Intro Aura"] = {
142428,
},
["New Test Spell"] = {
142454,
},
["Fire Channelling w/ Portal"] = {
142455,
},
["Transform - Druid Cat Form - Troll"] = {
142456,
},
["Remover Reconhecendo Dranosh'ar - final"] = {
142457,
},
["Pegajosa"] = {
142465,
},
["Clear Dice Debuff"] = {
142467,
},
["Encantamento de Aço Inquieto Sangrento – Arma"] = {
142468,
},
["Encantamento de Espírito de Conquista - Arma"] = {
142469,
},
["Totem da Correnteza"] = {
142472,
142473,
},
["Door Explosion (Sound Only)"] = {
142474,
},
["Fixate Beam Cosmetic"] = {
142477,
180876,
180877,
180878,
},
["Falcodrago Azul Encouraçado"] = {
142478,
},
["Investida Sangrenta"] = {
142484,
162594,
452828,
452830,
454726,
},
["Player Summon Wrathion (Niuzao Completion)"] = {
142485,
},
["Summon Wrathion (Niuzao Completion)"] = {
142486,
},
["Exposto!"] = {
142489,
271250,
271316,
},
["Feromônios Encapsulados"] = {
142492,
142524,
142559,
145285,
145747,
145748,
},
["Arrastar com Corrente"] = {
142499,
142505,
142506,
164579,
},
["Teleporte Corpo a Corpo"] = {
142502,
142503,
},
["Cálculo Insano: Calamidade Cacofônica"] = {
142504,
},
["Ritualista das Sombras Mogu"] = {
142508,
142510,
144893,
145245,
149285,
149290,
149303,
},
["Calculadora"] = {
142513,
},
["Calcular"] = {
142514,
},
["Caravana Itinerante do Guardião da Lareira"] = {
142515,
},
["Contabilidade"] = {
142518,
146515,
148807,
},
["Cartão de Desafio do Vô Pé-de-pano"] = {
142519,
142520,
234134,
},
["Aperfeiçoamento Primo"] = {
142523,
},
["Estátua de Pedra"] = {
142526,
250488,
250489,
250494,
},
["Injeção Tóxica"] = {
142528,
},
["Sequência de Diagnóstico"] = {
142529,
},
["Aço Inquieto Sangrento"] = {
142530,
},
["Bloody Dancing Steel (DND)"] = {
142531,
},
["Toxina: Azul"] = {
142532,
},
["Toxina: Vermelha"] = {
142533,
},
["Toxina: Amarela"] = {
142534,
},
["Espírito da Conquista"] = {
142535,
},
["Espírito da Conquista (Passivo)"] = {
142536,
},
["Fumaça Sinalizadora"] = {
142537,
},
["Whelp Spawn"] = {
142538,
},
["Enxame Mantídeo"] = {
142539,
145806,
},
["Force Cast - Scouting Dranosh'ar"] = {
142543,
},
["Tornado de Thrall"] = {
142545,
},
["Boticário: Conhecimento"] = {
142546,
},
["Toxina: Laranja"] = {
142547,
},
["Toxina: Roxo"] = {
142548,
},
["Toxina: Verde"] = {
142549,
},
["Purificação do Boticário: Azul"] = {
142553,
},
["Purificação do Boticário: Vermelho"] = {
142554,
},
["Purificação do Boticário: Amarelo"] = {
142555,
},
["Veneno: Azul"] = {
142556,
},
["Veneno: Vermelho"] = {
142557,
},
["Veneno: Amarelo"] = {
142558,
},
["Envolver em Âmbar"] = {
142564,
142566,
142618,
142619,
},
["Coice"] = {
142567,
142631,
158024,
162668,
162673,
164315,
164396,
164449,
165548,
291982,
304503,
310330,
374137,
},
["Regeneração Âmbar"] = {
142576,
144119,
297558,
297569,
307338,
307339,
},
["Círculo Divino"] = {
142581,
142583,
142585,
142586,
142593,
142602,
142603,
142605,
142606,
142607,
142609,
142610,
142611,
142612,
142614,
},
["Transform Visual"] = {
142592,
177819,
282352,
298529,
},
["Forgemaster Spawn Cosmetic"] = {
142594,
},
["Boticário: Cataplasma Volátil"] = {
142598,
},
["Despawn Clone"] = {
142601,
245827,
279915,
},
["Cria de Aranha"] = {
142604,
},
["Player Summon Wrathion (Chi-ji Completion)"] = {
142615,
},
["Summon Wrathion (Chi-ji Completion)"] = {
142620,
},
["Cura Completa"] = {
142621,
184914,
},
["Pancada do Cruzado"] = {
142624,
},
["Cerveja Borbulhante Amaldiçoada"] = {
142626,
},
["Tempestade de Banana"] = {
142627,
142628,
142629,
142639,
},
["Cutelada do Açougueiro"] = {
142634,
},
["Energizado por Y'Shaarj"] = {
142635,
},
["Fera Mushan Vultosa do Brigão"] = {
142641,
},
["Filhote de Águia Fênix Passivo"] = {
142642,
},
["Sopro da Águia Fênix"] = {
142643,
},
["Incendiar Sangue"] = {
142646,
},
["Terra Revoluta"] = {
142647,
142648,
},
["Exúvia"] = {
142651,
146889,
268301,
1307117,
},
["Teleport Target to Self"] = {
142653,
},
["Ondino Maculado Passivo"] = {
142656,
},
["Eterespaço Abissal Passivo"] = {
142658,
},
["Imundície Passiva"] = {
142660,
},
["Estandarte de Zandalar"] = {
142669,
},
["Evocar Flor Belicosa"] = {
142670,
},
["Evocar Espírito Desobediente"] = {
142674,
},
["Arauto do Caos Inferior Passivo"] = {
142675,
},
["Gear Icon (Player Name)"] = {
142677,
},
["Passiva do Espreitador Presacurva"] = {
142680,
},
["Player Summon Tiger"] = {
142682,
},
["Evocar Tigre"] = {
142683,
},
["Player Summon Jade Serpent"] = {
142684,
},
["Lançar missão: A guerra se aproxima"] = {
142688,
},
["Tampar Barril"] = {
142690,
},
["Transform to Kil'rek"] = {
142697,
},
["Pulo"] = {
142700,
197111,
251240,
251242,
251243,
251244,
296887,
296888,
297198,
297199,
297200,
297210,
348277,
348517,
348530,
},
["Controlar Kunchong"] = {
142702,
144305,
},
["Zelador do Viveiro Passivo"] = {
142703,
142704,
},
["Camuflagem Verde"] = {
142709,
},
["Tito Cosmetic Aura"] = {
142710,
},
["Player Summon Black Ox"] = {
142711,
},
["Evocar Boi Negro"] = {
142712,
},
["Player Summon Red Crane"] = {
142713,
},
["Tremulerva"] = {
142714,
},
["Shimmerweed (Create Area Trigger)"] = {
142715,
},
["Evocar Tornado"] = {
142717,
364497,
},
["Shimmerweed (Creature Visual)"] = {
142718,
},
["Levantar Gancho"] = {
142721,
146489,
146491,
146500,
},
["Sistemas de Defesa Instáveis"] = {
142722,
144256,
144273,
144281,
144921,
145685,
145687,
145688,
145838,
146529,
147672,
147673,
148505,
149117,
},
["Camuflagem Azul"] = {
142724,
},
["Catalisador: Azul"] = {
142725,
},
["Catalisador: Vermelho"] = {
142726,
},
["Catalisador: Amarelo"] = {
142727,
},
["Catalisador: Laranja"] = {
142728,
},
["Catalisador: Roxo"] = {
142729,
},
["Catalisador: Verde"] = {
142730,
},
["Catalisador: Branco"] = {
142731,
},
["Camuflagem Amarela"] = {
142732,
},
["Camuflagem Vermelha"] = {
142733,
},
["Reação: Azul"] = {
142735,
},
["Reação: Vermelho"] = {
142736,
},
["Reação: Amarelo"] = {
142737,
},
["Reação: Laranja"] = {
142738,
},
["Reação: Roxo"] = {
142739,
},
["Reação: Verde"] = {
142740,
},
["Reação: Branco"] = {
142741,
},
["Tornado Visual"] = {
142742,
},
["Wrathion Cloak Creation State"] = {
142743,
},
["Lançar Tito"] = {
142744,
},
["Ping Xuen"] = {
142746,
},
["Ping Yu'lon"] = {
142747,
},
["Ping Niuzao"] = {
142748,
},
["Martelo de Bigorna Pandarênico"] = {
142749,
},
["Ping Chi-ji"] = {
142750,
},
["Test Spell - For Russell"] = {
142751,
},
["Impacto Celestial"] = {
142755,
224632,
224638,
},
["Armadura de Mecha: Beta"] = {
142756,
},
["Encolhimento Periódico"] = {
142758,
},
["Pulso"] = {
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
["Raiva Atroz"] = {
142760,
},
["Ganido Irritante de Tito Passivo"] = {
142762,
},
["Esferas Celestiais de Wrathion"] = {
142763,
},
["Demolir Armadura"] = {
142764,
},
["Terra Despedaçada"] = {
142766,
142768,
204666,
218407,
218409,
218410,
218412,
390990,
390997,
},
["Camuflagem Completa"] = {
142767,
},
["Raio de Estase"] = {
142769,
142776,
356031,
},
["Investida Estilhaçante"] = {
142773,
142774,
159518,
159519,
159520,
159551,
285277,
285301,
},
["Novane"] = {
142775,
149277,
},
["Armadura de Mecha: Gama"] = {
142777,
},
["Armadura de Mecha: Delta"] = {
142778,
},
["Armadura de Mecha: Epsilon"] = {
142779,
},
["Armadura de Mecha: Ômega"] = {
142780,
},
["Nhoc Nhoc Nhoc Nhoc Nhoc Nhoc Nhoc"] = {
142788,
},
["Melhor, Mais Forte, Mais Rápido"] = {
142795,
},
["Path of the Last Emperor: Ask Seer Hao for Rope"] = {
142796,
},
["Anel Explosivo"] = {
142798,
142799,
142800,
142801,
142802,
142803,
144191,
144192,
144193,
144194,
144195,
},
["Bicadona"] = {
142804,
},
["Path of the Last Emperor: Rope Anchor Boss Emote"] = {
142805,
},
["Aura de Caravana"] = {
142806,
},
["Proteção do Titã"] = {
142807,
},
["Gume Ardente"] = {
142808,
142809,
142811,
},
["Nevoeiro Sinistro"] = {
142812,
142813,
142945,
148095,
148110,
272539,
277105,
},
["Sopro de Y'Shaarj"] = {
142816,
142842,
},
["kramer state kit beam test"] = {
142817,
},
["Rajada Frígida"] = {
142819,
450134,
450135,
450136,
},
["Fragmentos Gélidos"] = {
142825,
159032,
178520,
},
["Estado da Vaca Fantasma"] = {
142827,
},
["Assassino Ilusório"] = {
142828,
},
["Místico Ilusório"] = {
142833,
},
["Praga Ilusória"] = {
142834,
},
["Tece-âmbar Ilusório"] = {
142835,
},
["Guardião Ilusório"] = {
142836,
},
["Sha Ilusório"] = {
142837,
},
["Banshee Ilusória"] = {
142838,
},
["Atirador de Bananas Ilusório"] = {
142839,
},
["Objective Fail Dummy"] = {
142841,
},
["Scenario: Dark Heart of Pandaria (Heroic)"] = {
142843,
},
["Corrupção de Y'Shaarj"] = {
142848,
},
["Path of the Last Emperor: Zephyr Boss Emote"] = {
142860,
},
["Miasma Ancestral"] = {
142861,
142906,
143018,
143042,
143047,
143983,
149440,
149443,
},
["Barreira Ancestral"] = {
142862,
142864,
},
["Barreira Ancestral Fraca"] = {
142863,
},
["Barreira Ancestral Forte"] = {
142865,
},
["Cosmetic - EmoteWork"] = {
142868,
},
["Território em Disputa"] = {
142869,
},
["Dar energia a Malkorok"] = {
142871,
},
["Ghost Pirate Cosmetic"] = {
142873,
},
["Brawler's Guild Unit Frame"] = {
142875,
},
["Cosmetic - Flies (All Over the Place)"] = {
142876,
},
["Cataplasma Volátil"] = {
142877,
142897,
},
["Dragão Feérico Encantado"] = {
142878,
},
["Anciente Em Flor"] = {
142880,
},
["Fire Trap (Create Area Trigger)"] = {
142881,
},
["Destruir Armadura"] = {
142882,
},
["Blossoming Ancient Visual Chooser"] = {
142899,
},
["5.3 Scenario - Heroic - Push Loot (Guaranteed Loot)"] = {
142901,
},
["Blossoming Ancient Passive"] = {
142903,
},
["Blossoming Ancient Passive Effect"] = {
142904,
},
["Poste de Amarrar de Ferro"] = {
142905,
},
["Usar Poste de Amarrar de Ferro"] = {
142908,
},
["Evocar Cavalo de Guerra de Ferro"] = {
142909,
},
["Corcel Espectral Férreo"] = {
142910,
},
["Throw Gold (Visual)"] = {
142911,
},
["Energia Deslocada"] = {
142913,
142928,
},
["Cosmetic - Sleep Zzz Breakable 3x"] = {
142914,
},
["Estandarte de Batalha Lançanegra"] = {
142915,
142916,
},
["Flauta de Xan'tish"] = {
142917,
},
["Lâminas Afiadas como Navalha"] = {
142918,
142922,
142930,
},
["Pau de Chuva"] = {
142920,
},
["Fixar Ty'thar"] = {
142921,
},
["Kil'ruk, o Aniquilador dos Ventos"] = {
142926,
},
["Golpes Amaciantes"] = {
142927,
142929,
},
["Veias Expostas"] = {
142931,
},
["Xaril, a Mente Envenenada"] = {
142932,
},
["Colocar Caixote de Suprimentos"] = {
142933,
},
["Catalisador Tardio: Azul"] = {
142935,
},
["Catalisador Tardio: Vermelho"] = {
142936,
},
["Catalisador Tardio: Amarelo"] = {
142937,
},
["Catalisador Tardio: Laranja"] = {
142938,
},
["Catalisador Tardio: Roxo"] = {
142939,
},
["Catalisador Tardio: Verde"] = {
142940,
},
["Retornar à Pedra"] = {
142944,
144872,
144873,
145483,
145489,
145499,
145514,
145537,
148508,
148509,
148511,
333145,
},
["Reconstituição Rubra"] = {
142947,
145270,
145271,
},
["Perneiras da Nuvem Branca"] = {
142951,
},
["Perneiras do Poejo"] = {
142952,
},
["Calcilhas do Espreitador Krasari"] = {
142953,
},
["Grevas de Trílio Abençoado"] = {
142954,
},
["Perneiras do Céu Noturno"] = {
142955,
},
["Calcilhas do Lírio-das-neves"] = {
142956,
},
["Coxotes do Espreitador da Garganta"] = {
142957,
},
["Guarda-pernas de Trílio do Protetor"] = {
142958,
},
["Coxotes de Trílio do Vingador"] = {
142959,
},
["Cinto da Nuvem Branca"] = {
142960,
},
["Cinto do Poejo"] = {
142961,
},
["Cinto do Espreitador Krasari"] = {
142962,
},
["Cinto de Trílio Abençoado"] = {
142963,
},
["Cinto do Céu Noturno"] = {
142964,
},
["Cinto do Lírio-das-neves"] = {
142965,
},
["Cinto do Espreitador da Garganta"] = {
142966,
},
["Cinta de Trílio do Protetor"] = {
142967,
},
["Guarda-peito de Trílio do Vingador"] = {
142968,
},
["Pelego Magnífico Endurecido"] = {
142976,
},
["Energia Implosiva"] = {
142980,
142986,
142987,
142988,
144069,
},
["Erro Personalizado"] = {
142981,
},
["Wolf Pack Guardian Clean-Up"] = {
142982,
},
["Configurado para Explodir"] = {
142997,
145996,
148054,
148055,
148056,
},
["Salto de Criação da Mina Rastejante Sobrecarregada"] = {
143001,
},
["Chute da Corrupção"] = {
143007,
143009,
143010,
},
["Trigger Wrathion Speech Skip"] = {
143008,
143012,
},
["Tecido Celestial"] = {
143011,
},
["Cerveja Corrompida"] = {
143019,
143021,
143023,
145605,
145608,
145609,
145610,
145611,
145612,
145615,
145617,
},
["Deslumbramento Infantil"] = {
143034,
144355,
},
["Desafio em andamento (Xuen)"] = {
143036,
},
["Desafio em andamento (Yu'lon)"] = {
143037,
},
["Desafio em andamento (Chi-Ji)"] = {
143038,
},
["Desafio em andamento (Niuzao)"] = {
143039,
},
["Can Skip (Xuen)"] = {
143043,
},
["Can Skip (Yu'lon)"] = {
143044,
},
["Can Skip (Chi-Ji)"] = {
143045,
},
["Can Skip (Niuzao)"] = {
143046,
},
["Visual de Teste de Jeremy"] = {
143052,
},
["Capa da Crueldade Artesanal do Gladiador Malévolo"] = {
143053,
},
["Capa da Perícia Artesanal do Gladiador Malévolo"] = {
143054,
},
["Cordão da Crueldade Artesanal do Gladiador Malévolo"] = {
143055,
},
["Cordão da Precisão Artesanal do Gladiador Malévolo"] = {
143056,
},
["Cordão da Meditação Artesanal do Gladiador Malévolo"] = {
143057,
},
["Botinas da Crueldade Artesanais do Gladiador Malévolo"] = {
143058,
},
["Botinas da Vivacidade Artesanais do Gladiador Malévolo"] = {
143059,
},
["Botinas da Meditação Artesanais do Gladiador Malévolo"] = {
143060,
},
["Manilhas da Precisão Artesanais do Gladiador Malévolo"] = {
143061,
},
["Manilhas da Perícia Artesanais do Gladiador Malévolo"] = {
143062,
},
["Manilhas da Meditação Artesanais do Gladiador Malévolo"] = {
143063,
},
["Clâmide da Crueldade Artesanal do Gladiador Malévolo"] = {
143064,
},
["Clâmide da Perícia Artesanal do Gladiador Malévolo"] = {
143065,
},
["Clâmide da Meditação Artesanal do Gladiador Malévolo"] = {
143066,
},
["Protetores de Mão de Seda do Gladiador Adornados"] = {
143067,
},
["Capucho de Seda Artesanal do Gladiador Malévolo"] = {
143068,
},
["Calçotes de Seda Artesanais do Gladiador Malévolo"] = {
143069,
},
["Veste de Seda Artesanal do Gladiador Malévolo"] = {
143070,
},
["Sobreveste de Seda Artesanal do Gladiador Malévolo"] = {
143071,
},
["Luvas de Lunatrama Artesanais do Gladiador Malévolo"] = {
143072,
},
["Elmo de Lunatrama do Gladiador Adornado"] = {
143073,
},
["Perneiras de Lunatrama Artesanais do Gladiador Malévolo"] = {
143074,
},
["Veste de Lunatrama Artesanal do Gladiador Malévolo"] = {
143075,
},
["Dragonas de Lunatrama Artesanais do Gladiador Malévolo"] = {
143076,
},
["Luvas de Cetim Artesanais do Gladiador Malévolo"] = {
143077,
},
["Capuz de Cetim Artesanal do Gladiador Malévolo"] = {
143078,
},
["Perneiras de Cetim Artesanais do Gladiador Malévolo"] = {
143079,
},
["Veste de Cetim Artesanal do Gladiador Malévolo"] = {
143080,
},
["Dragonas de Cetim Artesanais do Gladiador Malévolo"] = {
143081,
},
["Manto da Vivacidade Artesanal do Gladiador Malévolo"] = {
143082,
},
["Manto da Perícia Artesanal do Gladiador Malévolo"] = {
143083,
},
["Protetores de Mão de Tramavil Artesanais do Gladiador Malévolo"] = {
143084,
},
["Capucho de Tramavil Artesanal do Gladiador Malévolo"] = {
143085,
},
["Calçotes de Tramavil Artesanais do Gladiador Malévolo"] = {
143086,
},
["Traje de Tramavil Artesanal do Gladiador Malévolo"] = {
143087,
},
["Sobreveste de Tramavil Artesanal do Gladiador Malévolo"] = {
143088,
},
["Luvas de Couro de Dragão Artesanais do Gladiador Malévolo"] = {
143089,
},
["Elmo de Couro de Dragão Artesanal do Gladiador Malévolo"] = {
143090,
},
["Guarda-pernas de Couro de Dragão Artesanais do Gladiador Malévolo"] = {
143091,
},
["Vestes de Couro de Dragão Artesanais do Gladiador Malévolo"] = {
143092,
},
["Espaldares de Couro de Dragão Artesanais do Gladiador Malévolo"] = {
143093,
},
["Cinto da Meditação Artesanal do Gladiador Malévolo"] = {
143094,
143174,
},
["Guarda-pés da Meditação Artesanais do Gladiador Malévolo"] = {
143095,
143144,
},
["Braceletes da Meditação Artesanais do Gladiador Malévolo"] = {
143096,
},
["Luvas de Couro de Kodo Artesanais do Gladiador Malévolo"] = {
143097,
},
["Elmo de Couro de Kodo Artesanal do Gladiador Malévolo"] = {
143098,
},
["Guarda-pernas de Couro de Kodo Artesanais do Gladiador Malévolo"] = {
143099,
},
["Vestes de Couro de Kodo Artesanais do Gladiador Malévolo"] = {
143100,
},
["Espaldares de Couro de Kodo Artesanais do Gladiador Malévolo"] = {
143101,
},
["Cinto da Crueldade Artesanal do Gladiador Malévolo"] = {
143102,
143173,
},
["Guarda-pés da Vivacidade Artesanais do Gladiador Malévolo"] = {
143103,
143143,
},
["Braceletes da Perícia Artesanais do Gladiador Malévolo"] = {
143104,
},
["Luvas de Couro de Serpe Artesanais do Gladiador Malévolo"] = {
143105,
},
["Elmo de Couro de Serpe Artesanal do Gladiador Malévolo"] = {
143106,
},
["Guarda-pernas de Couro de Serpe Artesanais do Gladiador Malévolo"] = {
143107,
},
["Vestes de Couro de Serpe Artesanais do Gladiador Malévolo"] = {
143108,
},
["Espaldares de Couro de Serpe Artesanais do Gladiador Malévolo"] = {
143109,
},
["Cintel da Crueldade Artesanal do Gladiador Malévolo"] = {
143110,
},
["Botas da Vivacidade Artesanais do Gladiador Malévolo"] = {
143111,
},
["Braceleiras da Precisão Artesanais do Gladiador Malévolo"] = {
143112,
},
["Luvas de Pele de Ferro Artesanais do Gladiador Malévolo"] = {
143113,
},
["Elmo de Pele de Ferro Artesanal do Gladiador Malévolo"] = {
143114,
},
["Guarda-pernas de Pele de Ferro Artesanais do Gladiador Malévolo"] = {
143115,
},
["Espaldares de Pele de Ferro Artesanais do Gladiador Malévolo"] = {
143116,
},
["Túnica de Pele de Ferro Artesanal do Gladiador Malévolo"] = {
143117,
},
["Luvas de Pele de Cobre Artesanais do Gladiador Malévolo"] = {
143118,
},
["Elmo de Pele de Cobre Artesanal do Gladiador Malévolo"] = {
143119,
},
["Guarda-pernas de Pele de Cobre Artesanais do Gladiador Malévolo"] = {
143120,
},
["Espaldares de Pele de Cobre Artesanais do Gladiador Malévolo"] = {
143121,
},
["Túnica de Pele de Cobre do Gladiador Malevolente Adornada"] = {
143122,
},
["Cintel da Precisão Artesanal do Gladiador Malévolo"] = {
143123,
},
["Botas da Crueldade Artesanais do Gladiador Malévolo"] = {
143124,
},
["Braceleiras da Vivacidade Artesanais do Gladiador Malévolo"] = {
143125,
},
["Túnica de Couro Artesanal do Gladiador Malévolo"] = {
143126,
},
["Luvas de Couro Artesanais do Gladiador Malévolo"] = {
143127,
},
["Elmo de Couro Artesanal do Gladiador Malévolo"] = {
143128,
},
["Guarda-pernas de Couro Artesanais do Gladiador Malévolo"] = {
143129,
},
["Espaldares de Couro Artesanais do Gladiador Malévolo"] = {
143130,
},
["Elos da Crueldade Artesanais do Gladiador Malévolo"] = {
143131,
},
["Elos da Precisão Artesanais do Gladiador Malévolo"] = {
143132,
},
["Escarpes da Crueldade Artesanais do Gladiador Malévolo"] = {
143133,
},
["Escarpes da Vivacidade Artesanais do Gladiador Malévolo"] = {
143134,
},
["Munhequeiras da Vivacidade Artesanais do Gladiador Malévolo"] = {
143135,
},
["Munhequeiras da Precisão Artesanais do Gladiador Malévolo"] = {
143136,
},
["Armadura Encadeada Artesanal do Gladiador Malévolo"] = {
143137,
},
["Manoplas Encadeadas Artesanais do Gladiador Malévolo"] = {
143138,
},
["Elmo Encadeado Artesanal do Gladiador Malévolo"] = {
143139,
},
["Perneiras Encadeadas Artesanais do Gladiador Malévolo"] = {
143140,
},
["Espaldares Encadeados Artesanais do Gladiador Malévolo"] = {
143141,
},
["Cinta da Meditação Artesanal do Gladiador Malévolo"] = {
143142,
},
["Embraces da Perícia Artesanais do Gladiador Malévolo"] = {
143145,
},
["Embraces da Meditação Artesanais do Gladiador Malévolo"] = {
143146,
},
["Armadura de Cota Anilhada Artesanal do Gladiador Malévolo"] = {
143147,
},
["Manoplas de Cota Anilhada Artesanais do Gladiador Malévolo"] = {
143148,
},
["Elmo de Cota Anilhada Artesanal do Gladiador Malévolo"] = {
143149,
},
["Perneiras de Cota Anilhada Artesanais do Gladiador Malévolo"] = {
143150,
},
["Espaldares de Cota Anilhada Artesanais do Gladiador Malévolo"] = {
143151,
},
["Armadura Articulada Artesanal do Gladiador Malévolo"] = {
143152,
},
["Manoplas Articuladas Artesanais do Gladiador Malévolo"] = {
143153,
},
["Elmo Articulado Artesanal do Gladiador Malévolo"] = {
143154,
},
["Perneiras Articuladas Artesanais do Gladiador Malévolo"] = {
143155,
},
["Espaldares Articulados Artesanais do Gladiador Malévolo"] = {
143156,
},
["Cinta da Crueldade Artesanal do Gladiador Malévolo"] = {
143157,
},
["Armadura de Malha Artesanal do Gladiador Malévolo"] = {
143158,
},
["Manoplas de Malha Artesanais do Gladiador Malévolo"] = {
143159,
},
["Elmo de Malha Artesanal do Gladiador Malévolo"] = {
143160,
},
["Perneiras de Malha Artesanais do Gladiador Malévolo"] = {
143161,
},
["Espaldares de Malha Artesanais do Gladiador Malévolo"] = {
143162,
},
["Peito d'Armas de Medoplaca Artesanal do Gladiador Malévolo"] = {
143163,
},
["Manoplas de Medoplaca Artesanais do Gladiador Malévolo"] = {
143164,
},
["Elmo de Medoplaca Artesanal do Gladiador Malévolo"] = {
143165,
},
["Guarda-pernas de Medoplaca Artesanais do Gladiador Malévolo"] = {
143166,
},
["Omoplatas de Medoplaca Artesanais do Gladiador Malévolo"] = {
143167,
},
["Peito d'Armas em Escamas Artesanal do Gladiador Malévolo"] = {
143168,
},
["Manoplas em Escamas Artesanais do Gladiador Malévolo"] = {
143169,
},
["Elmo em Escamas Artesanal do Gladiador Malévolo"] = {
143170,
},
["Guarda-pernas em Escamas Artesanais do Gladiador Malévolo"] = {
143171,
},
["Omoplatas em Escamas Artesanais do Gladiador Malévolo"] = {
143172,
},
["Grevas da Vivacidade Artesanais do Gladiador Malévolo"] = {
143175,
},
["Grevas da Meditação Artesanais do Gladiador Malévolo"] = {
143176,
},
["Braçadeiras da Perícia Artesanais do Gladiador Malévolo"] = {
143177,
},
["Braçadeiras da Meditação Artesanais do Gladiador Malévolo"] = {
143178,
},
["Couraça Ornamentada Artesanal do Gladiador Malévolo"] = {
143179,
},
["Luvas Ornamentadas Artesanais do Gladiador Malévolo"] = {
143180,
},
["Barrete Ornamentado Artesanal do Gladiador Malévolo"] = {
143181,
},
["Coxotes Ornamentados Artesanais do Gladiador Malévolo"] = {
143182,
},
["Espaldares Ornamentados Artesanais do Gladiador Malévolo"] = {
143183,
},
["Cinturão da Precisão Artesanal do Gladiador Malévolo"] = {
143184,
},
["Cinturão da Perícia Artesanal do Gladiador Malévolo"] = {
143185,
},
["Coturnos da Crueldade Artesanais do Gladiador Malévolo"] = {
143186,
},
["Coturnos da Vivacidade Artesanais do Gladiador Malévolo"] = {
143187,
},
["Cutilada Venenosa"] = {
143598,
},
["Braçais da Proficiência Artesanais do Gladiador Malévolo"] = {
143188,
},
["Braçais da Vivacidade Artesanais do Gladiador Malévolo"] = {
143189,
},
["Peito d'Armas de Placa Artesanal do Gladiador Malévolo"] = {
143190,
},
["Manoplas de Placa Artesanais do Gladiador Malévolo"] = {
143191,
},
["Elmo de Placa Artesanal do Gladiador Malévolo"] = {
143192,
},
["Guarda-pernas de Placa Artesanais do Gladiador Malévolo"] = {
143193,
},
["Omoplatas de Placa Artesanais do Gladiador Malévolo"] = {
143194,
},
["Barreira Artesanal do Gladiador Malévolo"] = {
143195,
},
["Reduto Artesanal do Gladiador Malévolo"] = {
143196,
},
["Muralha de Escudos Artesanal do Gladiador Malévolo"] = {
143197,
},
["Expelir Miasma"] = {
143199,
},
["Evocar Ressurreição"] = {
143211,
143212,
},
["Narceja"] = {
143216,
143217,
},
["Espírito Elevado"] = {
143221,
},
["Evocar Melodia"] = {
143223,
},
["Terrie's Awesome 8 Yard Debug Spell"] = {
143244,
},
["Asas de Mantídeo Roxas"] = {
143246,
},
["Asas de Mantídeo Amarelos"] = {
143247,
},
["Evocar Guardião do Lobo Alfa"] = {
143248,
143249,
143250,
},
["Lingote de Trílio Equilibrado"] = {
143255,
},
["Rédeas de Ferro"] = {
143256,
},
["Transformação da Montaria em Cavalo de Guerra de Ferro"] = {
143257,
},
["Battle Ring Trainee Defeated Credit"] = {
143259,
},
["Mina Florescer Perene"] = {
143260,
},
["Ataque Incansável"] = {
143261,
195336,
195338,
},
["Evocar Torreta Laser Desativada"] = {
143263,
},
["Carregar Laminosserra"] = {
143264,
171968,
},
["Atirar Laminosserra"] = {
143265,
143266,
143291,
143329,
144028,
171970,
},
["Visual da Terra Rachada"] = {
143271,
},
["Boss Visual - Size"] = {
143272,
},
["Talhador de Inimigos"] = {
143273,
},
["Desbastar"] = {
143274,
194488,
319957,
334002,
},
["Cortes"] = {
143275,
},
["Alteração Genética"] = {
143278,
143279,
320248,
},
["Sha Escoante"] = {
143281,
143286,
},
["Infusão Sanguinária"] = {
143294,
151116,
151118,
164669,
164670,
164671,
164672,
164673,
164674,
169500,
202017,
202018,
202020,
252215,
1293969,
1298484,
},
["Borrifo do Sha"] = {
143297,
143298,
},
["Ping Wrathion CLOAK ACCEPT"] = {
143299,
},
["Ping Wrathions SCRIPT EFFECT"] = {
143302,
},
["Transformação do Espreitador Invisível"] = {
143315,
},
["Conquista - Combater ira com ira"] = {
143316,
},
["Comunicando-se com os Espíritos"] = {
143324,
},
["Sobreposição de Cor do Fogo do Inferno Abissal"] = {
143325,
},
["Andar sobre a Água do Caminhante das Águas"] = {
143333,
213710,
},
["Escornante Passivo"] = {
143334,
},
["Efeito Passivo do Escornante"] = {
143335,
},
["Injeção"] = {
143339,
143340,
143383,
},
["Regeneração de Poder"] = {
143345,
143409,
},
["Modificações Genéticas"] = {
143355,
},
["Pulso Magnético"] = {
143357,
143359,
143360,
143945,
143947,
147379,
147380,
147458,
147459,
285871,
285873,
285882,
},
["Ping Kadrak"] = {
143361,
},
["Evocação de Mantícora do Jogador"] = {
143363,
},
["Lótus Dourado"] = {
143366,
143705,
},
["Ligação do Gene"] = {
143372,
143373,
},
["Garra Sufocante"] = {
143375,
206970,
374776,
},
["Golpe Amplo"] = {
143378,
144275,
169371,
313332,
316227,
316234,
317617,
317943,
345232,
352674,
},
["Escudo de Vidro"] = {
143380,
},
["Brilho Agourento"] = {
143382,
},
["Armadura Reativa"] = {
143387,
},
["Gatilho de Área para Dano de Coração de Y'shaarj"] = {
143388,
},
["Defensive Matrix (Cosmetic Visual)"] = {
143389,
},
["Event Cleanup on Quest Abandon"] = {
143393,
},
["Item - Warlock PvP Set 4P Bonus"] = {
143395,
},
["Wrathion Ping for Ra-Den"] = {
143397,
},
["Abandon Plunder Quest"] = {
143398,
},
["Plunder Quest Tracker"] = {
143399,
},
["Choque Mortal"] = {
143401,
},
["Accelerated Archaeology Credit"] = {
143408,
},
["Fincar Estandarte dos Lobo do Gelo"] = {
143414,
151088,
152318,
},
["Dummy Spacer Aura - 0.5 Second, Always Allow"] = {
143416,
},
["Estandarte dos Lobo do Gelo Fantasma"] = {
143419,
},
["Tempestade de Ferro"] = {
143420,
143421,
145565,
145566,
182712,
182722,
},
["Calcinação do Sha"] = {
143423,
143424,
},
["Cuspe Ardente"] = {
143429,
220728,
220736,
237055,
237056,
252526,
252528,
252531,
252533,
252637,
},
["Lampejo Instável"] = {
143433,
143471,
243245,
385081,
385082,
395730,
},
["Palavra Sombria: Ruína"] = {
143434,
143438,
143443,
143446,
143879,
},
["Estouro Corrosivo"] = {
143436,
143437,
143447,
180926,
420791,
420795,
420796,
421014,
},
["Laser"] = {
143444,
},
["Preparando-se para Montar"] = {
143449,
},
["Feridas Ensanguentadas"] = {
143451,
},
["Ensanguentado"] = {
143452,
148354,
150103,
297147,
297162,
297168,
297177,
297178,
298274,
298275,
320167,
335740,
1284613,
},
["Blind Strike Precast"] = {
143455,
},
["Energizar (-1)"] = {
143457,
},
["Visgo de Sha"] = {
143458,
},
["Poço do Sha"] = {
143460,
143461,
143462,
},
["Cura Encadeada Energizada"] = {
143473,
145555,
},
["Propósito do Paragão"] = {
143482,
143483,
},
["Esfriando"] = {
143484,
387379,
},
["Tratador de Abrir Cano"] = {
143485,
},
["Gerar Tratador Desativado"] = {
143486,
},
["Esmagamento Magnético"] = {
143487,
144466,
147369,
147370,
},
["Gerar Tratador Ativado"] = {
143488,
},
["Despedir Tratador Ativado"] = {
143489,
},
["Abandonar Tratador Ativado"] = {
143490,
},
["Espírito Pandarênico"] = {
143495,
145574,
146041,
146045,
146052,
146056,
146076,
146077,
146089,
146094,
146095,
146096,
146097,
146100,
146138,
146139,
146140,
146143,
146144,
146145,
146146,
146147,
146148,
},
["Laço do Lótus Dourado"] = {
143497,
},
["Onda de Choque Heroica"] = {
143500,
143713,
143715,
143716,
},
["Estandarte Kor'kron"] = {
143501,
143535,
143536,
143591,
},
["Canção de Guerra"] = {
143503,
166932,
},
["Disparo à Queima-roupa"] = {
143505,
270197,
289575,
298017,
},
["Ga'nar Intro"] = {
143518,
},
["Ga'nar Intro - Teleport"] = {
143519,
},
["Resíduo Purificado"] = {
143524,
},
["Evocar Torreta de Foguetes Desativada"] = {
143526,
},
["Evocar Veículo com Torreta Desativado"] = {
143528,
},
["Definir Vida (10%)"] = {
143530,
},
["Controlador Periódico de Engenheiro de Cerco"] = {
143531,
},
["Martelo da Ira Ígnea"] = {
143534,
},
["Congelando"] = {
143538,
143540,
1294342,
},
["Ancient Clefthoof Bones - Inspect"] = {
143541,
},
["Pronto para Lutar"] = {
143542,
287000,
},
["Pular no Centro"] = {
143545,
},
["Meditação Sombria"] = {
143546,
143559,
143649,
143728,
143730,
143745,
143843,
174951,
},
["Cosmético para Iniciador de Luta"] = {
143548,
},
["Cyclone Stalker Area Trigger"] = {
143549,
151166,
},
["Evocar Iniciador de Luta"] = {
143552,
},
["Desaparecer com Passageiros"] = {
143553,
},
["Relatório de Morte de Torreta Desativado"] = {
143558,
},
["Evocar Veículo com Torreta Ativado"] = {
143560,
},
["Evocar Torreta de Foguetes Ativada"] = {
143561,
146380,
},
["Areias Dessecantes"] = {
143562,
143567,
143736,
},
["Campo Meditativo"] = {
143564,
},
["Evocar Torreta Ativada Temporária"] = {
143565,
},
["Dessecação"] = {
143566,
267626,
},
["Feixe de Areia"] = {
143569,
},
["Calor Contido"] = {
143570,
143572,
143575,
143576,
},
["Corrupção Inflada"] = {
143574,
143578,
143581,
},
["Launch Vignette: Scorpar Ritual"] = {
143577,
},
["Pegar Estandarte dos Lobo do Gelo"] = {
143584,
},
["Estandarte de Teste"] = {
143585,
},
["Reverter Morte"] = {
143588,
157099,
236532,
},
["Energizar Nazgrim"] = {
143590,
143876,
143877,
},
["Gerar Raiva"] = {
143597,
144278,
},
["Espinho de Meditação"] = {
143599,
143600,
143602,
},
["Espada Vermelha"] = {
143605,
},
["Espada Roxa"] = {
143606,
},
["Espada Azul"] = {
143607,
},
["Espada Verde"] = {
143608,
},
["Espada Amarela"] = {
143609,
},
["Tambor Vermelho"] = {
143610,
},
["Tambor Roxo"] = {
143611,
},
["Tambor Azul"] = {
143612,
},
["Tambor Verde"] = {
143613,
},
["Tambor Amarelo"] = {
143614,
},
["Bomba Vermelha"] = {
143615,
},
["Bomba Roxa"] = {
143616,
},
["Bomba Azul"] = {
143617,
},
["Bomba Verde"] = {
143618,
},
["Bomba Amarela"] = {
143619,
},
["Mantídeo Vermelho"] = {
143620,
},
["Mantídeo Roxo"] = {
143621,
},
["Mantídeo Azul"] = {
143622,
},
["Mantídeo Verde"] = {
143623,
},
["Mantídeo Amarelo"] = {
143624,
},
["Tecido Celestial e seus Usos"] = {
143626,
},
["Cajado Vermelho"] = {
143627,
},
["Cajado Roxo"] = {
143628,
},
["Cajado Azul"] = {
143629,
},
["Cajado Verde"] = {
143630,
},
["Cajado Amarelo"] = {
143631,
},
["Summon Zeradar"] = {
143637,
},
["Racha-osso"] = {
143638,
145568,
},
["Míssil de Onda de Choque"] = {
143639,
143640,
143641,
143642,
144658,
144660,
144661,
144662,
144663,
144664,
146149,
146152,
146153,
146154,
},
["Feed Frostwolf Mount Visual"] = {
143643,
},
["Pelego Magnífico Endurecido e seus Usos"] = {
143644,
},
["Lingote de Trílio Equilibrado e seus Usos"] = {
143646,
},
["Kill Credit: Vragor"] = {
143648,
},
["Emperrado!"] = {
143650,
},
["Notificação de Fogo em Veículo de Torreta Ativada"] = {
143651,
},
["Atirando a Tocha da Chama Selvagem"] = {
143654,
},
["Deathtoll Quest Credit"] = {
143656,
},
["Evocar Durotan"] = {
143663,
149297,
149298,
149320,
149764,
149773,
150150,
151687,
154239,
154240,
154346,
154347,
154500,
154502,
154518,
172923,
},
["Summon Event Bunny"] = {
143665,
155957,
},
["Diminuir"] = {
143666,
215891,
233830,
233831,
233832,
239928,
264899,
402972,
1270852,
},
["Exposição Vragor"] = {
143669,
},
["Skel'tik the Baleful Quest Credit"] = {
143670,
},
["Kul Bloodseeker Quest Credit"] = {
143676,
},
["Pegar Lança de Ga'nar"] = {
143677,
},
["Sangue do Verme"] = {
143678,
},
["Boticário: Purificar"] = {
143686,
},
["Terrie's Awesome 5 Yard Debug Spell"] = {
143690,
},
["Terrie's Awesome 40 Yard/60 Degree Cone Debug Spell"] = {
143692,
},
["Criar Bomba de Âmbar"] = {
143696,
144245,
},
["Evocar Alvo de Arremetida"] = {
143697,
},
["Arremetendo"] = {
143698,
143699,
},
["Malandrobô"] = {
143703,
143714,
},
["Armazenar Energia Cinética"] = {
143709,
154546,
154550,
},
["Escolher Alvo de Investida"] = {
143710,
},
["Evocar Torreta Laser Ativada"] = {
143711,
},
["Mirando"] = {
143717,
143720,
149469,
149470,
159016,
295281,
464460,
464469,
465567,
1216299,
1250044,
},
["Confirmação do Construtor"] = {
143718,
},
["Evocar Carabineiro"] = {
143721,
},
["Abílio"] = {
143732,
},
["Atirar Âmbar"] = {
143733,
143759,
143761,
143966,
},
["Âmbar Cáustico"] = {
143735,
143740,
312211,
312213,
312222,
},
["Transferência de Cano"] = {
143738,
143758,
143797,
143798,
143799,
144476,
145223,
145224,
145237,
145238,
148926,
},
["Desespero Manifesto"] = {
143746,
144504,
},
["Malkorok causa 1 de dano"] = {
143747,
},
["Evocar Kor'scrage"] = {
143748,
},
["Agressão"] = {
143754,
143771,
197954,
361017,
},
["Summon Kor'scrage Stalker"] = {
143756,
},
["Golpes Agressivos"] = {
143762,
},
["Projeção Sônica"] = {
143765,
143768,
143778,
},
["Ritual do Ciclone"] = {
143769,
},
["Evocar Pedregulhos"] = {
143772,
},
["Ajuste de Agressão"] = {
143774,
},
["Eliminar Sólido Congelado"] = {
143779,
},
["Varredura de Amigos"] = {
143787,
},
["Canhão Uivante"] = {
143790,
},
["Sangue Corrosivo"] = {
143791,
143795,
144072,
145855,
454813,
454816,
464446,
},
["Sangue Gélido"] = {
143800,
143801,
},
["Marca da Angústia"] = {
143808,
143812,
143822,
143840,
143842,
144365,
},
["Conquista de Fortificação"] = {
143809,
},
["Visual de gerar Cho'gall"] = {
143810,
},
["Darkness Cosmetic"] = {
143811,
},
["Pira Funeral"] = {
143818,
447565,
447566,
447567,
447571,
},
["Corrupção Abjeta"] = {
143826,
},
["Efeito de Chão Laser Periódico"] = {
143829,
145734,
145741,
},
["Efeito de Chão Laser"] = {
143830,
145736,
145742,
},
["Evocar Batedor Lobo do Gelo"] = {
143832,
},
["Mira da Torreta Laser"] = {
143833,
143838,
145639,
145906,
},
["Fofoca do Carabineiro"] = {
143839,
},
["Fixar Scriptcast do Bunny da Torreta Laser"] = {
143844,
},
["Colheita de Almas"] = {
143845,
153977,
180353,
181880,
184088,
196098,
213724,
217167,
217227,
217230,
217237,
217240,
217254,
217283,
223079,
227169,
229905,
229906,
234225,
243883,
260512,
261580,
327056,
344870,
344876,
344878,
1307189,
1307190,
1307193,
1307195,
},
["Essência de Y'Shaarj"] = {
143846,
143848,
143850,
143857,
143902,
143908,
143913,
},
["Tamanho da Torre"] = {
143849,
},
["Evocar Vragor"] = {
143859,
143890,
},
["Launch Task: Kill Thunderlords"] = {
143861,
},
["Launch Task: Stomp Scorpions"] = {
143862,
},
["Launch Task: Warm Frostpear Bulbs (Delay Cover)"] = {
143863,
},
["Lançamento Forçado de Visual do Laser"] = {
143866,
},
["Laser de Desintegração"] = {
143867,
146680,
},
["Bônus da Onda"] = {
143868,
},
["Assolador"] = {
143872,
143873,
143874,
153709,
156287,
177466,
227876,
228920,
334769,
334934,
},
["Gatilho de Pergunta de Ativação"] = {
143878,
},
["Evocar Vistaboa"] = {
143883,
},
["Evocar Gatilho da Unidade"] = {
143885,
},
["Launch Task: Two Task Test"] = {
143886,
},
["Seiva de Gelopera"] = {
143889,
},
["New Experimental Stats Driver"] = {
143893,
},
["Fofoca Mágica"] = {
143894,
},
["Fofoca Espalhada"] = {
143895,
},
["Fofoca Cativante"] = {
143896,
},
["Evocar Catapulta"] = {
143897,
284783,
},
["Evocar Magia"] = {
143898,
},
["Evocar Armadilha"] = {
143899,
154097,
411731,
1227028,
},
["Romper"] = {
143901,
203952,
203954,
358431,
404705,
404711,
},
["Largar Pacote"] = {
143903,
},
["Bile de Verme"] = {
143905,
143907,
143918,
143920,
143921,
197168,
216082,
221368,
221372,
221376,
221378,
449765,
449767,
449769,
449770,
},
["Golpes Múltiplos"] = {
143911,
143912,
146059,
146176,
146177,
146178,
},
["Prontidão"] = {
143914,
145955,
146019,
146025,
389865,
},
["Scorpar Young Aura"] = {
143915,
},
["Erradicar"] = {
143916,
184590,
184592,
246593,
356302,
411755,
1225826,
1225827,
1226033,
1239524,
1245707,
1245711,
1245722,
1245723,
1245724,
1245726,
1245743,
1279200,
},
["Sorver"] = {
143924,
198207,
202230,
202231,
},
["Force Cast - Toss Torch"] = {
143925,
},
["Thunderlord Cache Quest Credit"] = {
143926,
},
["Solidez"] = {
143928,
},
["Tracking a Blood Trail - Error Test"] = {
143932,
},
["Across the Dunes: Intro - Summon Vragor"] = {
143933,
},
["Across the Dunes: Intro - Summon Ga'nar"] = {
143934,
},
["General Trigger 1 (Target Self and Summons)"] = {
143935,
177405,
},
["Evocar Torreta Magnética Desativada"] = {
143936,
},
["Evocar Torreta Magnética Ativada"] = {
143938,
},
["Ambush Tracking"] = {
143943,
},
["Sofrimento, Tristeza e Melancolia"] = {
143946,
143948,
143949,
143955,
},
["Teste do Planador"] = {
143951,
160277,
},
["Choque da Corrupção"] = {
143958,
144018,
144020,
},
["Pústulas de Gelo"] = {
143968,
},
["Pular para o Centro"] = {
143969,
203437,
252559,
264710,
},
["Pústulas de Fogo"] = {
143970,
},
["Pústulas Ácidas"] = {
143971,
},
["Cinzas Caindo"] = {
143973,
143987,
163292,
163293,
163295,
},
["Kill Credit: Funeral Pyre"] = {
143976,
},
["Ataque Cruel"] = {
143977,
143979,
143980,
143981,
143982,
143984,
143985,
200348,
},
["Saurok Feral"] = {
143978,
},
["Falling Ash Cosmetic"] = {
143986,
},
["Perder Item"] = {
143988,
143989,
},
["Gêiser Imundo"] = {
143990,
143992,
143993,
},
["Flamethrower TEST"] = {
143994,
144021,
144023,
144025,
},
["Controlador Periódico da Mina Rastejante"] = {
143995,
},
["Suicidar-se"] = {
143996,
143997,
143998,
250867,
255206,
270207,
301114,
430208,
444707,
},
["Desafio de Mascote de Batalha"] = {
143999,
},
["Across the Dunes: Summon Exile Outrider A"] = {
144000,
},
["Across the Dunes: Summon Exile Outrider B"] = {
144001,
},
["Across the Dunes: Summon Exile Outrider C"] = {
144002,
},
["Across the Dunes: Summon Exile Outrider D"] = {
144003,
},
["Across the Dunes: Summon Exile Outrider E"] = {
144004,
},
["Tempestade Tóxica"] = {
144005,
144006,
144017,
144019,
},
["Queima Residual"] = {
144007,
},
["Salto da Mina Rastejante"] = {
144008,
149161,
149837,
},
["Mira de Fixar da Mina Rastejante"] = {
144009,
149148,
},
["Fixar da Mina Rastejante"] = {
144010,
149147,
},
["Evocar Controlador de Mina Rastejante Ativada"] = {
144011,
},
["Evocar Veículo de Mina Rastejante Desmontada"] = {
144012,
},
["Água da Pureza"] = {
144013,
},
["Fogo dos Espíritos"] = {
144014,
},
["Cenário: _Abílio"] = {
144015,
},
["Encantamento de Akolik"] = {
144016,
},
["Across the Dunes: Taxi - Begin Ride"] = {
144022,
},
["Detonar!"] = {
144026,
},
["Tornado Tóxico"] = {
144029,
144030,
},
["Across the Dunes: Taxi - Summon Ga'nar"] = {
144034,
},
["Across the Dunes: Taxi - Summon Vragor"] = {
144035,
},
["Ping no Chefe"] = {
144037,
149874,
156500,
168873,
231732,
},
["Rachador de Cristal"] = {
144052,
},
["Gerar Tartalisca-dragão Chefe"] = {
144055,
},
["Estrangulamento Espiritual"] = {
144057,
144059,
},
["Muralha Cinzenta"] = {
144070,
144071,
},
["Trovão Jade Ressoante"] = {
144076,
144077,
},
["Lines in the Sand: Ga'nar's Wolf Anim Kit"] = {
144083,
},
["Estripador Ilusório"] = {
144084,
145408,
},
["Forrageador Ilusório"] = {
144085,
},
["Emboscador Ilusório"] = {
144086,
},
["Guarda-vento Ilusório"] = {
144087,
},
["Conquistador Ilusório"] = {
144088,
145409,
},
["Corrente Fétida"] = {
144090,
},
["Arauto das Chamas Ilusório"] = {
144091,
145401,
},
["Estandarte do Senhor do Trovão"] = {
144092,
},
["Ressonância Sônica"] = {
144094,
159114,
},
["Calculado"] = {
144095,
},
["Pancada de Carne de Gronn"] = {
144099,
},
["Caldeirão de Fogo"] = {
144100,
},
["Usar Caldeirão"] = {
144101,
},
["Lá vou eu!"] = {
144102,
153920,
},
["Estouro de Chi Concentrado"] = {
144103,
199284,
},
["Caldeirão de Gelo"] = {
144104,
},
["Caldeirão de Veneno"] = {
144105,
},
["Impacto de Asa"] = {
144106,
275987,
335853,
396350,
399047,
},
["Intoxicação"] = {
144107,
169219,
},
["Salto do Senhor do Trovão"] = {
144109,
153921,
},
["Cura Calculada"] = {
144111,
149553,
},
["Diminuir o Rebanho"] = {
144114,
},
["Cobertura de Chamas"] = {
144115,
144116,
},
["Águas Restaurativas"] = {
144117,
144118,
150020,
150022,
405101,
},
["Barreira de Âmbar"] = {
144120,
},
["Eliminar Golpes Amaciantes"] = {
144122,
},
["Eliminar Alteração Genética"] = {
144123,
},
["Eliminar Cortes"] = {
144124,
},
["Verificação do Caldeirão de Gelo"] = {
144125,
},
["Evocar Chefe do Gelo"] = {
144128,
237281,
},
["Verificação do Fogo do Caldeirão"] = {
144135,
},
["Evocar Chefe do Fogo"] = {
144136,
237277,
},
["Evocar Chefe do Veneno"] = {
144137,
},
["Verificação do Caldeirão de Veneno"] = {
144139,
},
["Cor do Vértice Verde Limão"] = {
144140,
},
["Erupção de Xisto"] = {
144146,
144147,
144148,
395188,
395195,
395202,
},
["Fade To Black"] = {
144149,
},
["Canhão Demolidor"] = {
144153,
144198,
144199,
146843,
146854,
146857,
271244,
271245,
271246,
277632,
},
["Canhões Demolidores"] = {
144154,
148839,
148840,
148841,
148858,
148860,
148861,
},
["Postura de Pouso"] = {
144157,
},
["Feed Wolves Aura"] = {
144169,
},
["Feed Wolves - Clean Up"] = {
144170,
},
["Espírito Potencializado"] = {
144172,
144175,
288117,
},
["Fingir de Morto de Grotan"] = {
144173,
},
["Angústia Focada"] = {
144174,
1293233,
1293235,
1293236,
},
["Dust Puff When Moving"] = {
144177,
},
["Dust Puff While Moving Effect"] = {
144179,
},
["Cauda de Fogo"] = {
144181,
144182,
},
["Permanent Feign Death (No Anim, Stun, Untrackable)"] = {
144184,
374552,
},
["Leite da Mãe Gélida"] = {
144185,
},
["Oasis Waterking Quest Credit"] = {
144186,
},
["Kurak'akan está Morto"] = {
144189,
},
["Summon Vragor (Companion Aura)"] = {
144196,
},
["Bolha para Cima"] = {
144197,
},
["Desaparecer com Ativadores de Área"] = {
144200,
170844,
171034,
},
["Broca de Perfuração"] = {
144209,
144218,
144220,
144221,
144296,
148823,
},
["Insetos de Gorgrond"] = {
144211,
},
["Feixe de Reparo Automático"] = {
144212,
144213,
145701,
},
["Seta da Tempestade Gélida"] = {
144214,
},
["Golpe da Tempestade Gélida"] = {
144215,
},
["Aura de Limpeza do Espreitador"] = {
144217,
},
["Efeito de Limpeza do Espreitador"] = {
144219,
},
["Cria de Elemental das Cinzas"] = {
144222,
},
["Bolha para Baixo"] = {
144223,
},
["Laser Sobrecarregado"] = {
144228,
},
["Evocar Cervejante"] = {
144235,
},
["Reconhecimento de Padrões"] = {
144236,
},
["Tratador de Fechar Cano"] = {
144242,
148779,
},
["Progresso no Cenário"] = {
144253,
},
["Raio da Morte Transportador"] = {
144282,
144284,
149016,
},
["Predar"] = {
144286,
},
["Na Transportadora"] = {
144287,
},
["Totem Névoa Peçonhenta"] = {
144288,
},
["Totem Corrente Fétida"] = {
144289,
},
["Totem Cinzas Fulgurantes"] = {
144290,
},
["Totem Ferro Enferrujado"] = {
144291,
},
["Ping da Morte da Torreta"] = {
144292,
},
["Firefly Light Test"] = {
144295,
},
["Evocar Urtok"] = {
144298,
},
["Capacete de Mergulho Danificado"] = {
144299,
144301,
216417,
245498,
293934,
293936,
293937,
},
["Generic Dummy Aura 3"] = {
144313,
},
["Voo do Senhor das Águas"] = {
144314,
},
["Longo Alcance"] = {
144325,
144326,
144332,
},
["Ricochete"] = {
144327,
144356,
144375,
258906,
272542,
391649,
},
["Tumba de Ferro"] = {
144328,
144329,
144334,
},
["Prisão de Ferro"] = {
144330,
144331,
},
["Raio de Purificação de Matéria"] = {
144335,
},
["Alcateia"] = {
144343,
},
["Evocar Rep da Investida Fendessol"] = {
144345,
},
["Limpar Missão (Investida Fendessol I)"] = {
144346,
},
["Evocar Rep do Kirin Tor"] = {
144347,
},
["Limpar Missão (Ofensiva Kirin Tor I)"] = {
144348,
},
["Evocar Capacete de Mergulho"] = {
144349,
147196,
},
["Across the Dunes: Summon Intro"] = {
144350,
},
["Marca da Arrogância"] = {
144351,
429241,
429252,
436461,
1234382,
1234383,
1234384,
1234385,
1234386,
},
["Dádiva dos Titãs"] = {
144359,
144363,
146594,
146595,
254239,
307528,
313698,
472270,
},
["Cerveja da Morte do Cervejante"] = {
144361,
144368,
147371,
},
["Poder dos Titãs"] = {
144364,
406120,
},
["Última Palavra"] = {
144370,
199683,
199816,
215776,
263716,
},
["Quest - Default Interact Objective Placement Visual State"] = {
144373,
404406,
},
["Evocar Lava"] = {
144374,
144377,
145402,
145404,
145405,
352018,
},
["Invocar Lava"] = {
144376,
},
["Estouro Zombeteiro"] = {
144379,
},
["Queimaduras de Lava"] = {
144383,
145403,
},
["Asas de Garça"] = {
144385,
},
["Asas de Garça Começando a Repelir"] = {
144387,
},
["Quebrar Rochas"] = {
144388,
304935,
},
["A Multidão Escolheu Você!!!"] = {
144389,
},
["Martelo Quebra-pedra"] = {
144393,
177407,
304934,
},
["Criar Ativador de Área de Pena de Garça"] = {
144395,
},
["Golpes Vingativos"] = {
144396,
144397,
144437,
145584,
},
["Leque de Bananas"] = {
144398,
},
["Orgulho Inflado"] = {
144400,
},
["Batida Poderosa"] = {
144401,
360070,
366288,
366289,
466835,
466836,
466837,
472215,
},
["Dano Teste"] = {
144402,
},
["Tanque Básico: Prata"] = {
144412,
},
["Tanque Básico: Ouro"] = {
144413,
},
["Tanque Básico: Infinito"] = {
144414,
},
["Tanque Básico: Bronze"] = {
144415,
},
["Seiva Grudenta"] = {
144424,
211496,
},
["Legado de Terokk"] = {
144425,
},
["Cenário: Torneio Celestial"] = {
144432,
},
["Fissura de Deslocamento"] = {
144434,
144469,
144589,
144594,
144666,
144667,
},
["Item - Guerreiro T16 DPS 2P Bônus"] = {
144436,
},
["Raiva Colossal"] = {
144438,
},
["Item - Warrior T16 DPS 4P Bonus"] = {
144441,
},
["Sentença de Morte"] = {
144442,
198500,
360150,
360151,
360174,
360175,
360380,
361019,
363746,
363748,
363772,
363774,
368439,
368591,
368592,
368593,
368612,
368707,
},
["Garrada Ampla"] = {
144445,
166774,
176256,
177130,
},
["Combo Strike Override 1"] = {
144446,
},
["Combo Strike Override 2"] = {
144447,
},
["Tempestade de Garras"] = {
144453,
144454,
294288,
294289,
},
["Ventos Espirituais"] = {
144455,
190842,
190843,
190845,
190850,
191822,
191844,
210880,
251070,
251071,
251113,
251114,
255533,
279705,
279706,
},
["Voo de Arak"] = {
144457,
},
["Laser de Dispersão"] = {
144458,
144460,
},
["Queimadura de Laser"] = {
144459,
291365,
},
["Ventilar Chamas"] = {
144464,
148828,
148875,
173612,
173615,
179898,
191288,
},
["[DND] Shadowy Ghost Visual"] = {
144465,
180343,
203036,
},
["Incendiar Armadura"] = {
144467,
},
["Canção Inspiradora"] = {
144468,
426651,
},
["Canção Fulgurante"] = {
144471,
144472,
426653,
},
["Raio de Esperança"] = {
144473,
144474,
144475,
362702,
365823,
365872,
1271402,
},
["Gerar Orbe da Vitória"] = {
144478,
144490,
144491,
145241,
145242,
145243,
146716,
},
["Rasgar Realidade"] = {
144482,
207042,
207114,
207116,
207129,
207133,
207134,
207135,
472704,
472854,
472860,
472864,
},
["Atividade Sísmica"] = {
144483,
144484,
144557,
},
["Pulso de Choque"] = {
144485,
149296,
292270,
292279,
453848,
453852,
},
["Revelar Família"] = {
144486,
},
["Piche Explosivo"] = {
144492,
144496,
144497,
144498,
144525,
146191,
},
["Nova Fulgurante"] = {
144493,
144494,
192003,
436897,
436899,
436964,
},
["Defesa Destemida"] = {
144499,
144500,
335582,
},
["[DND] Wolf Boss Visual"] = {
144501,
},
["Item - Warrior T16 Protection 4P Bonus"] = {
144502,
},
["Item - Warrior T16 Protection 2P Bonus"] = {
144503,
},
["Uivo Horrendo"] = {
144506,
181466,
215693,
221117,
221120,
329430,
329862,
455012,
467639,
},
["Estouro de Corrupção"] = {
144507,
144654,
203646,
394803,
},
["Veículo de Morte Instantânea"] = {
144508,
1223004,
},
["Explosão da Torreta"] = {
144510,
1223179,
},
["Guru Macaco - Fantasia"] = {
144511,
},
["Atacar por Trás"] = {
144512,
},
["Corrupção Remanescente"] = {
144514,
311261,
},
["Teleport To East  Door"] = {
144518,
},
["Mordida Debilitante"] = {
144519,
257478,
259880,
384575,
384577,
384579,
},
["Causador de Dano"] = {
144521,
},
["Sopro de Flamejade"] = {
144530,
218035,
296782,
},
["Salto da Morte"] = {
144531,
144535,
144546,
150612,
150613,
150614,
},
["Raio de Flamejade"] = {
144532,
144541,
144545,
147454,
},
["Parede de Flamejade"] = {
144533,
144539,
},
["Chama de Flamejade"] = {
144537,
144538,
},
["Enseada Sombria"] = {
144549,
},
["Prisão Corrompida"] = {
144550,
144552,
144559,
144574,
144615,
144636,
144683,
144684,
},
["Guarda com Escudo"] = {
144551,
},
["Barragem de Morteiro"] = {
144553,
144554,
144555,
},
["Aparência - Tanque da Horda"] = {
144560,
},
["Aparência - Corpo a Corpo da Horda"] = {
144561,
},
["Aparência - Lançador da Horda"] = {
144562,
},
["Aprisionar"] = {
144563,
202614,
202619,
217832,
221527,
255945,
255951,
255955,
255957,
255958,
332544,
361879,
386745,
386754,
386761,
386787,
405218,
408944,
1217930,
1233620,
1233622,
1233633,
1234091,
1234119,
1234319,
1234547,
},
["Uivo Medonho"] = {
144564,
},
["Magus do Fogo Indômito"] = {
144565,
},
["Item - Paladin T16 Protection 4P Bonus"] = {
144566,
},
["Rajada de Chamas"] = {
144571,
144572,
},
["Laser Cortador"] = {
144573,
144575,
144576,
144918,
145190,
148824,
148825,
},
["Teleport To North Door"] = {
144577,
},
["Teleport To West Door"] = {
144578,
},
["Lágrimas de Presa Lunar"] = {
144579,
144702,
},
["Item - Paladin T16 Protection 2P Bonus"] = {
144580,
},
["Bênção dos Guardiões"] = {
144581,
},
["Cura Encadeada Ancestral"] = {
144583,
},
["Fúria Ancestral"] = {
144585,
269976,
},
["Item - Paladin T16 Retribution 2P Bonus"] = {
144586,
},
["Guerreiro da Luz"] = {
144587,
210341,
1273089,
},
["Maldição de Presa Lunar"] = {
144590,
},
["Cavalgando o Vento"] = {
144591,
},
["Superman Wisp State"] = {
144592,
},
["Item - Paladin T16 Retribution 4P Bonus"] = {
144593,
},
["Pé do Gigante"] = {
144597,
},
["Jaula Obsidiana"] = {
144598,
144603,
144620,
144621,
},
["Corrida de Derrapagem"] = {
144599,
},
["test spell"] = {
144600,
},
["test spell 2"] = {
144601,
},
["Convocar a Matilha"] = {
144602,
144604,
154975,
155668,
162942,
198615,
256488,
272189,
395265,
395288,
},
["Drift Aura"] = {
144605,
},
["Fortitude dos Bois"] = {
144606,
144607,
1242197,
},
["Tremor Massivo"] = {
144611,
144612,
168940,
195801,
195827,
195828,
195832,
279736,
},
["Item - Paladin T16 Holy 4P Bonus"] = {
144613,
},
["Potencializar Estrela de Ferro"] = {
144616,
},
["HMC Dummy Effect Periodic Aura B"] = {
144617,
},
["HMC Dummy Effect Periodic Aura C"] = {
144618,
},
["Favorecimento dos Reis"] = {
144622,
},
["Tesouro Hozen Afundado"] = {
144623,
},
["Fé Inabalável"] = {
144624,
},
["Item - Paladin T16 Holy 2P Bonus"] = {
144625,
},
["Esmagamento Titânico"] = {
144628,
223130,
394876,
400461,
},
["Investida de Chamajade"] = {
144630,
},
["Raio Estalante"] = {
144633,
144634,
144635,
191213,
284106,
284112,
284117,
288205,
},
["Item - Hunter T16 2P Bonus"] = {
144637,
},
["Patada Espectral"] = {
144638,
144652,
189150,
444333,
},
["Item - Caçador T16 4P Bônus"] = {
144641,
},
["Barragem de Chi"] = {
144642,
144643,
144644,
},
["Impacto da Estrela de Ferro"] = {
144645,
144650,
144653,
148299,
149468,
},
["Visual do Míssil de Onda de Choque"] = {
144647,
146155,
},
["Perito em Explosivos"] = {
144648,
},
["Lançar Corrupção"] = {
144649,
},
["Onda Infinita"] = {
144651,
144763,
145086,
},
["Empalar da Estrela de Ferro"] = {
144655,
},
["Corrupção Perfurante"] = {
144657,
},
["Mascote de Batalha - Caos"] = {
144665,
144902,
},
["Afinidade Brutal"] = {
144670,
145737,
},
["Item - Caçador T16 Mestre das Feras 4P Jogador condutor"] = {
144671,
},
["Mina Rastejante"] = {
144673,
144705,
470542,
470543,
},
["Parede de Obsidiana"] = {
144675,
},
["Fogo Aberto"] = {
144677,
144678,
144679,
144680,
144681,
},
["Estado Cosmético de Ordos"] = {
144682,
},
["Chama Antiga"] = {
144691,
144695,
144699,
295365,
295367,
295369,
295372,
295381,
299348,
299350,
303380,
369990,
375583,
},
["Lago de Fogo"] = {
144692,
144693,
144694,
254802,
1244877,
1244885,
1244890,
1244918,
},
["Agonia Eterna"] = {
144696,
144697,
208598,
390268,
},
["Presas da Lua"] = {
144700,
},
["Olhe Dentro"] = {
144717,
144724,
144725,
144726,
144727,
146826,
146827,
146828,
146829,
146830,
146831,
146832,
146833,
146834,
146835,
146836,
146837,
},
["Sequência de Detonação"] = {
144718,
144732,
144753,
144754,
144755,
157867,
157884,
},
["Essência da Corrupção"] = {
144733,
148452,
205294,
205297,
205298,
},
["Centelha Temporal"] = {
144734,
144779,
144840,
},
["Pontuação Infinita"] = {
144735,
},
["Manifestação da Corrupção"] = {
144739,
},
["Fissura Corrompida"] = {
144741,
144742,
144982,
144984,
147186,
147199,
147205,
147210,
147211,
287417,
},
["Profanar Energizado"] = {
144749,
144816,
145829,
},
["Item - Druid T16 Balance 4P Bonus"] = {
144756,
},
["Todas as Resistências Aumentadas 05"] = {
144757,
},
["Arma Profanada"] = {
144760,
145880,
},
["Luluno"] = {
144761,
},
["Profanado"] = {
144762,
144817,
157448,
},
["[DND] Moon Moon Dance"] = {
144764,
},
["Impacto da Mina Rastejante"] = {
144766,
},
["Item - Druida T16 Equilíbrio 2P Bônus"] = {
144767,
},
["[DND] Moon Moon Jump"] = {
144769,
144830,
},
["Boneco para Fin Pata Longa"] = {
144775,
},
["Cria da Manifestação"] = {
144778,
},
["Displasia Temporal"] = {
144780,
},
["Runa Fantasmagórica"] = {
144783,
144806,
},
["Reflexão Própria"] = {
144784,
144788,
144800,
243159,
},
["Manto de Presa Lunar"] = {
144787,
},
["Explosão Engolfada"] = {
144791,
},
["Estrela de Ferro Explodindo"] = {
144798,
177438,
280095,
},
["Lança do Trovão"] = {
144805,
144807,
144811,
144812,
144987,
144988,
169232,
},
["Evocar Pétala Vil"] = {
144810,
},
["Arma Profanada Potencializada"] = {
144818,
},
["Poder do Deus Antigo"] = {
144819,
144820,
},
["Libertado"] = {
144832,
144836,
146173,
146174,
265373,
272117,
289188,
302489,
},
["Foi clicado"] = {
144834,
},
["Item - Druid T16 Feral 4P Bonus"] = {
144841,
},
["Transformação da Fase Dois"] = {
144842,
},
["Corrupção Titânica"] = {
144848,
},
["Teste de Serenidade"] = {
144849,
},
["Teste de Confiança"] = {
144850,
146712,
},
["Teste de Convicção"] = {
144851,
},
["Transição Visual"] = {
144852,
145222,
146756,
146845,
},
["Presente Final"] = {
144854,
},
["Item - Druid T16 Feral 2P Bonus"] = {
144864,
},
["Entre no Reino de Y'Shaarj"] = {
144866,
144867,
144868,
144870,
144878,
147266,
},
["Item - Druid T16 Restoration 2P Bonus"] = {
144869,
},
["Sábia Reparação"] = {
144871,
},
["Item - Druid T16 Restoration 4P Bonus"] = {
144875,
},
["Item - Druid T16 Guardian 2P Bonus"] = {
144879,
},
["Impacto da Cerveja Gambá"] = {
144882,
146590,
},
["Item - Druid T16 Guardian 4P Bonus"] = {
144887,
},
["Vigor de Ursoc"] = {
144888,
},
["Guardião Quílen"] = {
144889,
},
["Bug 365757 Fired!"] = {
144890,
},
["Bug 365757 Jump"] = {
144891,
},
["Teleport To South Door"] = {
144895,
},
["Item - Cavaleiro da Morte T16 DPS 2P Bônus"] = {
144899,
},
["Prisão da Fúria"] = {
144900,
145376,
161613,
161624,
161627,
161647,
},
["Item - Death Knight T16 DPS 4P Bonus"] = {
144907,
},
["Item - Death Knight T16 DPS 4P Bonus (Hidden)"] = {
144909,
},
["Explosão de Orgulho"] = {
144910,
144911,
329652,
329655,
329662,
},
["Explosão de Piche"] = {
144919,
271624,
},
["Proteção de Y'Shaarj"] = {
144920,
144945,
},
["Estilhaço Terreno"] = {
144923,
},
["Boleadeira"] = {
144932,
144935,
158722,
167097,
167098,
215286,
215287,
253493,
253494,
},
["Item - Death Knight T16 Blood 2P Bonus"] = {
144934,
},
["Absorver Energia"] = {
144946,
},
["Poder Crescente"] = {
144947,
146999,
},
["Muralha de Ossos"] = {
144948,
145719,
},
["Item - Death Knight T16 Blood 4P Bonus"] = {
144950,
},
["Mortífero"] = {
144953,
},
["Reino de Y'Shaarj"] = {
144954,
144958,
145647,
},
["Efeitos de Ambiente"] = {
144955,
},
["Sopa de Macarrão"] = {
144957,
146440,
149020,
149026,
},
["Sopa de Macarrão Luxo"] = {
144959,
},
["Sopa de Macarrão Tesouro Pandarênico"] = {
144960,
146442,
},
["Item - Shaman T16 Enhancement 2P Bonus"] = {
144962,
},
["Sopro de Calor Ardente"] = {
144963,
},
["Fluxo dos Elementos"] = {
144964,
},
["Efeito de Sopro de Calor Ardente"] = {
144965,
},
["Item - Xamã T16 Aperfeiçoamento 4P Bônus"] = {
144966,
},
["Lava Lash Highlight (DND)"] = {
144967,
},
["Efeito do Sopro Gélido Intenso"] = {
144968,
},
["Combatente Corpo a Corpo"] = {
144975,
},
["Lançador"] = {
144977,
},
["Corrupção Elevada"] = {
144979,
},
["Corrupção Maior"] = {
144980,
},
["Corrupção Rodopiante"] = {
144985,
144989,
145036,
},
["Crédito de Glifo do Chefe"] = {
144990,
144991,
144992,
},
["Míssil Adicional de Corrupção Rodopiante"] = {
144994,
},
["Sopro Gélido Intenso"] = {
144995,
},
["Item - Shaman T16 Elemental 2P Bonus"] = {
144998,
},
["Descarga Elemental"] = {
144999,
},
["Item - Shaman T16 Elemental 4P Bonus"] = {
145003,
},
["Item - Monk T16 Windwalker 2P Bonus"] = {
145004,
},
["Corrupção Libertada"] = {
145005,
145006,
145007,
145768,
145769,
306656,
306661,
306678,
306679,
429487,
429521,
},
["Energização Quebra-combo"] = {
145008,
},
["Retroceder Destino"] = {
145009,
145010,
145014,
145015,
},
["Troféu de Ogro"] = {
145011,
145013,
},
["Inspiração de Ogro"] = {
145012,
145018,
145021,
},
["Item - Monk T16 Windwalker 4P Bonus"] = {
145022,
},
["Corrupção Rodopiante Energizada"] = {
145023,
145033,
145037,
145833,
},
["Foco de Xuen"] = {
145024,
252768,
},
["Francoatirador Ajoelhado"] = {
145028,
},
["Rewind Fate Visual"] = {
145031,
},
["Fingir de Morto, Vítima do Sha, Não Rastreável"] = {
145034,
146331,
146348,
},
["Kit Carrinho de Macarrão"] = {
145038,
149108,
},
["Montaria com Corrente"] = {
145040,
151038,
},
["Cavalgando Quimera"] = {
145041,
145042,
},
["Corrupção Energizante"] = {
145043,
147564,
149536,
},
["Item - Monk T16 Brewmaster 2P Bonus"] = {
145049,
},
["Proteção de Niuzao"] = {
145051,
442747,
442749,
},
["Orgulho Consumidor"] = {
145053,
},
["Item - Monk T16 Brewmaster 4P Bonus"] = {
145055,
},
["Purified Healing"] = {
145056,
},
["Kit Carrinho de Macarrão Luxo"] = {
145061,
149110,
},
["Kit Carrinho de Macarrão Tesouro Pandarênico"] = {
145062,
149113,
},
["Carrinho de Macarrão"] = {
145063,
145166,
146931,
146933,
146936,
},
["Toque de Y'Shaarj"] = {
145065,
145071,
145096,
145163,
145599,
149524,
},
["Guarda-portal Hasabel"] = {
145069,
},
["Item - Warlock T16 2P Bonus"] = {
145072,
},
["Corrupção Residual"] = {
145073,
145074,
},
["Garra Potencializada"] = {
145082,
},
["Carrinho de Macarrão Luxo"] = {
145083,
145169,
146934,
146937,
},
["Carrinho de Macarrão Tesouro Pandarênico"] = {
145084,
145196,
146935,
146938,
},
["Ira Ígnea"] = {
145085,
146043,
183854,
},
["Curador Básico: Prata"] = {
145087,
},
["Curador Básico: Ouro"] = {
145088,
},
["Curador Básico: Infinito"] = {
145089,
},
["Curador Básico: Bronze"] = {
145090,
},
["Item - Warlock T16 4P Bonus"] = {
145091,
},
["Veneno Reativo"] = {
145092,
145093,
145094,
145095,
},
["Dança do Relâmpago"] = {
145101,
145102,
145104,
145105,
1286434,
},
["Dádiva de Ysera"] = {
145108,
145109,
145110,
452978,
},
["Amálgama"] = {
145118,
331767,
331863,
},
["Chamar Reforços!"] = {
145119,
},
["Corrupção Incontida"] = {
145126,
145128,
145194,
145679,
},
["Kill Credit: Goren Wave"] = {
145130,
},
["Cronometeoro"] = {
145131,
},
["Presa Lunar"] = {
145133,
213630,
213645,
},
["Folha de Lâmina"] = {
145137,
275782,
1304559,
1304560,
1304561,
1304840,
1323029,
1323030,
1323031,
1323032,
},
["Extrair Corrupção"] = {
145139,
145140,
145143,
145144,
145145,
145149,
155226,
},
["Exposição de Draka 1"] = {
145150,
},
["Garrasangre"] = {
145152,
},
["Sonho de Cenarius"] = {
145153,
145162,
158497,
158501,
158504,
372119,
372152,
372523,
},
["Barreira Eletromagnética"] = {
145154,
146663,
},
["Revocação Sombria"] = {
145159,
},
["Hunter's Mark Chest Test"] = {
145160,
},
["Mestre da Brasa"] = {
145164,
},
["Recarga de Mestre da Brasa Oculto"] = {
145165,
},
["Kit Grande Carrinho de Macarrão"] = {
145167,
},
["Estado do Lavalisco"] = {
145168,
},
["Kit Grande Carrinho de Macarrão Luxo"] = {
145170,
},
["Toque Energizado de Y'Shaarj"] = {
145171,
145175,
145710,
145832,
},
["Golpe de Ogro"] = {
145173,
145181,
},
["Item - Priest T16 Shadow 2P Bonus"] = {
145174,
},
["Item - Sacerdote T16 Sombra 4P Bônus"] = {
145179,
},
["Lança Mata-gigante"] = {
145182,
145184,
145186,
145187,
145189,
},
["Desespero Tenaz"] = {
145183,
145207,
},
["Item - Ladino T16 2P Bônus"] = {
145185,
},
["Lâminas Silenciosas"] = {
145193,
},
["Desespero Tenaz Energizado"] = {
145195,
145831,
149252,
},
["Kit Grande Carrinho de Macarrão Tesouro Pandarênico"] = {
145197,
},
["Cantor de Colmeia Ilusório"] = {
145198,
},
["Desespero Explosivo"] = {
145199,
145213,
},
["Aquólito Ilusório"] = {
145204,
},
["Item - Rogue T16 4P Bonus"] = {
145210,
},
["Forger Aura"] = {
145220,
},
["Mágica Proibida"] = {
145230,
145240,
},
["Porta-estandarte Presa do Dragão"] = {
145232,
},
["Arremessar Machado no Coração"] = {
145235,
},
["Porta-estandarte Kor'kron"] = {
145239,
},
["Transformação da Fase Três"] = {
145246,
145598,
},
["Toxicologista"] = {
145249,
},
["Item - Mage T16 2P Bonus"] = {
145251,
},
["Magia Profunda"] = {
145252,
},
["Chamas Potentes"] = {
145254,
},
["Aspecto de Presa Lunar"] = {
145255,
},
["Item - Mage T16 4P Bonus"] = {
145257,
},
["Escavador Ilusório"] = {
145258,
},
["Adepto Chamejante"] = {
145261,
},
["Impacto Frígido"] = {
145264,
297208,
329158,
},
["Ceature XForm"] = {
145265,
},
["Scene - Giantland Corpses"] = {
145268,
},
["Período de Invasão"] = {
145269,
},
["Criar Acionador de Esteira"] = {
145272,
},
["Dúvida Encarnada"] = {
145275,
149347,
},
["Desespero Encarnado"] = {
145276,
},
["Martelo Derretido"] = {
145277,
145287,
},
["Tempestade de Vento"] = {
145286,
145817,
165820,
167561,
252934,
285151,
304361,
304363,
304365,
304367,
304368,
381911,
433252,
433253,
433256,
433263,
433264,
433265,
435257,
435258,
435259,
435260,
435261,
435262,
},
["Mistura de Matéria"] = {
145288,
145369,
145393,
},
["Campo Temporal: Aceleração"] = {
145293,
},
["Orbe de Luz"] = {
145299,
145345,
145705,
149008,
},
["Fatias de Romã Temperada"] = {
145305,
},
["Item - Priest T16 Healer 2P Bonus"] = {
145306,
},
["Sopa de Brotos Apimentada"] = {
145307,
},
["Manga Gelada"] = {
145308,
},
["Delícia da Fazenda"] = {
145309,
},
["Luxomelos Recheados"] = {
145310,
},
["Omelete Fofo de Penasseda"] = {
145311,
},
["Estilhaçar Prisão Fogofrio"] = {
145313,
},
["Evocar Chronalis"] = {
145316,
},
["Dragonete Bronze"] = {
145319,
},
["Monte Navalha - 5.4 - Ativador de Cura de Xamã"] = {
145321,
145326,
},
["Totem de Draka"] = {
145322,
},
["Fé Devotada"] = {
145327,
},
["Curador Piedoso"] = {
145330,
},
["Mente Fraca"] = {
145331,
148440,
},
["Coletar Cerveja"] = {
145333,
},
["Item - Priest T16 Healer 4P Bonus"] = {
145334,
},
["Absolvição"] = {
145336,
170866,
210569,
212056,
235437,
235440,
235443,
235449,
310623,
312036,
313783,
321719,
325040,
325560,
329336,
345103,
345202,
346080,
},
["Disparar Cajado Ritual Mágico"] = {
145338,
145339,
},
["Bênção de Exurotus"] = {
145342,
146091,
},
["Fale com Rota Courocerto"] = {
145343,
},
["Headcount: Summon Frostwolf Grunt Conversation Bunny"] = {
145348,
},
["Laço Magnético"] = {
145351,
145358,
},
["Carregando Bola de Neve"] = {
145359,
},
["Permanent Feign Death (Stun, Untrackable, Uninteractible, Immune)"] = {
145362,
},
["Permanent Feign Death (Stun, Untrackable, Immune)"] = {
145363,
165097,
},
["Monte Navalha - 5.4 - Boneco de Treinamento de Ataque"] = {
145364,
},
["Exposição de Draka 2"] = {
145368,
},
["Monte Navalha - 5.4 - Boneco de Ataque de Arqueria"] = {
145372,
},
["Espírito Resoluto"] = {
145374,
392911,
},
["Água Irrompente"] = {
145377,
},
["Item - Shaman T16 Restoration 2P Bonus"] = {
145378,
},
["Barreira da Natureza"] = {
145379,
},
["Item - Shaman T16 Restoration 4P Bonus"] = {
145380,
},
["Item - Shaman T16 Restoration 4P Cosmetic"] = {
145384,
},
["Campeão Andarilho Espiritual"] = {
145385,
},
["Pale Capture Quest Credit"] = {
145387,
},
["Anomalia Temporal"] = {
145389,
150690,
150691,
161039,
161044,
161053,
161056,
198156,
210805,
373861,
373862,
377826,
383243,
395552,
395555,
407552,
407569,
407570,
407572,
407602,
407617,
410608,
},
["Item - Shaman T16 Restoration 4P Summon Dummy Cast"] = {
145390,
},
["Item - Xamã T16 Restauração 4P Gatilho de cura"] = {
145394,
},
["Iron March Light Visual"] = {
145395,
},
["Item - Shaman T16 Restoration 4P Heal Target Dummy"] = {
145399,
},
["Chamar Ligeirinho"] = {
145412,
},
["Canalização Cosmética"] = {
145431,
145479,
147392,
147449,
164714,
1267034,
},
["Item - Monk T16 Mistweaver 2P Bonus"] = {
145439,
},
["Yu'lon's Barrier"] = {
145441,
},
["Armadura de Mago"] = {
145442,
183079,
},
["Item - Monk T16 Mistweaver 4P Bonus"] = {
145449,
},
["Onda de Bruma"] = {
145450,
149112,
},
["Notificação de Morte do Retalhador Automático"] = {
145453,
},
["Evocar Ahura"] = {
145454,
145463,
145473,
},
["Evocar Maluuf"] = {
145455,
145464,
},
["Evocar Hogo"] = {
145456,
145465,
145474,
145476,
145478,
},
["Evocar Akama"] = {
145466,
145475,
145477,
148873,
164798,
165089,
222822,
},
["Na plataforma"] = {
145480,
},
["Prisão Elemental"] = {
145482,
},
["Draka e Drek'Thar estão por perto"] = {
145491,
},
["The Ascent - Clean up"] = {
145492,
},
["Kill Credit: Draka"] = {
145498,
},
["Into the Boneslag: Summon Lokra"] = {
145501,
},
["Kill Credit: Exurotus"] = {
145502,
},
["Rumo à Escória de Ossos: Evocar Asha"] = {
145503,
},
["Ritual de Drek'Thar"] = {
145504,
},
["Fury of Frostfire - Clean up"] = {
145505,
172696,
},
["Carregando o Totem de Drek'Thar"] = {
145506,
},
["Fury of Frostfire - Anvillix Clean-Up"] = {
145507,
},
["Estrangulamento Kor'kron"] = {
145509,
145510,
145511,
},
["Corrupção Esmaecida"] = {
145516,
145517,
},
["Pedregulho Ancião"] = {
145521,
},
["Golpe Animado"] = {
145523,
250490,
1238293,
},
["Portal Menor"] = {
145524,
145531,
149564,
},
["Suborno"] = {
145553,
294389,
294393,
},
["Cosmetic - Burning Hanging Warlock"] = {
145567,
},
["Cindermaw Quest Credit"] = {
145577,
},
["Pronta para partir!"] = {
145580,
},
["Infusão da Partícula de Fogo"] = {
145582,
},
["Morte de Goren Flamejante"] = {
145586,
145587,
},
["Nuvem do Sha"] = {
145590,
145591,
227623,
},
["Flaming Goren Death - Kill Credit"] = {
145596,
},
["Goblin Cosmético"] = {
145597,
},
["Goblin Cosmético (Morto)"] = {
145600,
},
["5.4 - Cosmetic - Healing Tide Totem Aura"] = {
145601,
},
["Profecia de Terralém"] = {
145607,
},
["Borrifo de Lava"] = {
145618,
152809,
163111,
163112,
375247,
375251,
375397,
388296,
392217,
392225,
458636,
458638,
},
["Libertar Goblin"] = {
145623,
},
["Cadeia de Corrupção"] = {
145631,
145653,
},
["Entrar em Quarentena"] = {
145633,
},
["Lava Ardente"] = {
145636,
145673,
353247,
384449,
},
["Varredura de Magma"] = {
145642,
155961,
464379,
470165,
},
["Controlar Demônio Poderoso"] = {
145646,
},
["Disparo da Naja"] = {
145654,
193455,
213829,
262838,
284223,
291363,
300646,
300647,
425649,
427406,
},
["Tormento Compartilhado"] = {
145655,
},
["Estado Cosmético de Gamon"] = {
145662,
},
["Corrente de Gamon 1"] = {
145669,
},
["Corrente de Gamon 2"] = {
145670,
},
["Destrancar Correntes"] = {
145671,
},
["Totem de Elemental da Terra de Draka"] = {
145678,
},
["10% dos pontos de vida"] = {
145683,
285069,
386604,
},
["Nova Profética"] = {
145686,
},
["Vômito de Magma"] = {
145693,
145695,
},
["Xu-Fu, Filhote de Xuen"] = {
145696,
},
["Chi-Chi, Filhote de Chi-Ji"] = {
145697,
},
["Yu'la, Filhote de Yu'lon"] = {
145698,
},
["Zao, Cria de Niuzao"] = {
145699,
},
["Exposição de Draka 3"] = {
145703,
},
["Bomba Ventania"] = {
145712,
145714,
145715,
145716,
145717,
145718,
},
["Disparo de Laser Sobrecarregado"] = {
145721,
},
["Glifo de Anjos"] = {
145722,
145724,
148275,
},
["Meet Us at Starfall Outpost: Quest Accept Client-Side Scene"] = {
145723,
},
["Pergaminho da Ressurreição"] = {
145728,
442201,
},
["Totem de Resistência"] = {
145729,
145730,
145732,
},
["Medo Gélido"] = {
145733,
145735,
},
["Item - Caçador T16 Mestre das Feras 4P Mascote condutora"] = {
145738,
},
["Mina de Espinhos"] = {
145740,
146682,
154267,
},
["Correntes de Escravo"] = {
145744,
148616,
},
["Launch Task: Thunderlord Armbands"] = {
145745,
},
["Into the Boneslag: Summon Gana"] = {
145749,
},
["Into the Boneslag: Summon Makar"] = {
145750,
},
["Fingir de Morto Permanente (Sem Anim)"] = {
145751,
},
["Detonação de Mina com Espinhos"] = {
145752,
145770,
145772,
148506,
148664,
154269,
},
["Evocar Limpa-osso Treinado"] = {
145753,
},
["Parasitas das chamas"] = {
145755,
},
["Land of Giants - Clean up"] = {
145756,
},
["Canalização do Boneco"] = {
145757,
},
["Corrente de Vanguarda"] = {
145761,
146306,
},
["Golpe de Vanguarda"] = {
145764,
},
["Tempestade de Vanguarda"] = {
145767,
145771,
},
["Medidas de Segurança de Quarentena"] = {
145773,
145776,
145779,
},
["Barreira Terrana"] = {
145778,
158708,
171647,
365214,
},
["Viagem de Corrente"] = {
145788,
145837,
},
["Draka está por perto"] = {
145792,
325522,
326106,
},
["Soul Shards of Summoning: Event to Cordana Aura Spacer"] = {
145795,
},
["Companion Clean Up"] = {
145797,
},
["Evocar Orgrock"] = {
145798,
},
["Energia de Garrosh"] = {
145801,
},
["Iron March Client Scene"] = {
145811,
},
["Raiva da Imperatriz"] = {
145812,
145813,
},
["Orgulho Crescente"] = {
145818,
323548,
323549,
324659,
333423,
},
["Cancel Client Scene"] = {
145819,
204665,
},
["Casca de Âmbar"] = {
145828,
},
["Derrubada do Forjador"] = {
145854,
149873,
},
["Estado da Fissura do Caos"] = {
145856,
},
["Cordana Vilcanto"] = {
145859,
},
["Autocentrado"] = {
145861,
},
["Sistema de Defesa Classe GB-11010 \"Armagedom\""] = {
145864,
},
["Stake Visual"] = {
145878,
},
["Cerveja Coletada"] = {
145881,
},
["Macarrão"] = {
145883,
},
["Macarrão Instantâneo"] = {
145884,
147143,
147144,
},
["Tigela"] = {
145885,
1218540,
},
["Tigelas"] = {
145886,
},
["Sopa Fervente"] = {
145887,
145888,
},
["Superconfiança"] = {
145891,
145893,
145894,
145895,
145897,
361992,
},
["Evocar Criatura do Caos"] = {
145901,
},
["Desordem Serrilhada"] = {
145907,
145908,
},
["Bônus de Immerseus"] = {
145909,
},
["Bônus dos Protetores Caídos"] = {
145910,
},
["Bônus dos Norushen"] = {
145911,
},
["Bônus do Sha do Orgulho"] = {
145912,
},
["Bônus de Galakras"] = {
145913,
},
["Bônus do Jaganata de Ferro"] = {
145914,
},
["Bônus do Xamã Sombrio"] = {
145915,
},
["Bônus do General Nazgrim"] = {
145916,
},
["Bônus de Malkorok"] = {
145917,
},
["Bônus do Cerqueiro Pavio Preto"] = {
145918,
},
["Bônus dos Espólios de Pandária"] = {
145919,
},
["Bônus de Thok, o Sedento de Sangue"] = {
145920,
},
["Bônus dos Paragões Klaxxi"] = {
145921,
},
["Garrosh Hellscream Bonus"] = {
145922,
},
["Saque de Bônus de Immerseus"] = {
145923,
163435,
},
["Saque de Bônus dos Protetores Caídos"] = {
145924,
163533,
},
["Saque de Bônus dos Norushen"] = {
145925,
165021,
},
["Saque de Bônus do Sha do Orgulho"] = {
145926,
165037,
},
["Saque de Bônus de Galakras"] = {
145927,
165038,
},
["Saque de Bônus do Jaganata de Ferro"] = {
145928,
165041,
},
["Saque de Bônus do Xamã Sombrio"] = {
145929,
165043,
},
["Saque de Bônus do General Nazgrim"] = {
145930,
165044,
},
["Saque de Bônus de Malkorok"] = {
145931,
165045,
},
["Saque de Bônus do Cerqueiro Pavio Preto"] = {
145932,
165048,
},
["Saque de Bônus dos Espólios de Pandária"] = {
145933,
165046,
},
["Saque de Bônus de Thok, o Sedento de Sangue"] = {
145934,
165047,
},
["Saque de Bônus dos Paragões Klaxxi"] = {
145935,
165049,
},
["Garrosh Hellscream Bonus Loot"] = {
145936,
165050,
},
["Fúria de Rachacrânio"] = {
145937,
},
["Golpe de Machado Primitivo"] = {
145938,
},
["Superconfiança Crescente"] = {
145940,
},
["Arrogância"] = {
145941,
234113,
234115,
234317,
1219684,
1219685,
1219690,
},
["Vaidade"] = {
145942,
},
["Feito Para a Batalha"] = {
145943,
},
["Esmagamento do Sha"] = {
145944,
},
["Feitiço de Evocação Cosmético de Fantasma Sombrio"] = {
145945,
176005,
176006,
},
["Giantstalker - Clean up"] = {
145947,
},
["Queimar Cadáveres dos Lobo do Gelo"] = {
145949,
146516,
},
["Garrosh Hellscream Push Loot 2"] = {
145952,
},
["Garrosh Hellscream Push Loot 2.1"] = {
145954,
},
["Garrosh Hellscream Push Loot 2.2"] = {
145956,
},
["Jump Charge 5 Yards in Front of Target"] = {
145970,
},
["Jump Charge 5 Yards in Front of/Away from Target"] = {
145972,
},
["Perícias Profissionais 5.4 - Culinária - Carrinho de Macarrão - Tipo 1 - Aparição 10p"] = {
145973,
},
["Canal de Porta"] = {
145979,
},
["Jump Charge 5 Yards Away from Target"] = {
145980,
},
["Configurado para explodir"] = {
145987,
145993,
146365,
147404,
},
["Força de Pedra"] = {
145998,
},
["Deteriorar"] = {
145999,
241549,
243387,
1226272,
},
["Uivo Sinistro"] = {
146002,
},
["QUEIME"] = {
146006,
},
["Aparecimento Morto"] = {
146007,
},
["Superconfiança Iminente"] = {
146009,
},
["Cosmetic - Chains (Above Base -> Left Hand, Thinner, Straight)"] = {
146013,
},
["Cosmetic - Chains (Above Base -> Right Hand, Thinner, Straight)"] = {
146014,
},
["Bola de Fogo da Perdição"] = {
146018,
},
["Arrebentar Correntes"] = {
146026,
149340,
192495,
201375,
222017,
360047,
363186,
},
["Cápsula Derretida"] = {
146028,
147073,
147160,
257641,
284184,
463811,
},
["Forjador Criando"] = {
146030,
},
["A Bomba"] = {
146033,
},
["Mente Expandida"] = {
146046,
1243557,
},
["Item - Attacks Proc Intellect"] = {
146047,
148898,
148907,
},
["Catching His Eye: Summon Cordana Felsong at Starfall Outpost"] = {
146048,
},
["Uivo Sangrento"] = {
146058,
},
["Evocar Híbris Amalgamada"] = {
146062,
146084,
146086,
146087,
146088,
},
["Lâmina dos Cem Passos"] = {
146068,
146081,
},
["Venha cá!"] = {
146078,
},
["Perícias Profissionais 5.4 - Culinária - Carrinho de Macarrão - Tipo 2 - Aparição 10p"] = {
146079,
},
["Perícias Profissionais 5.4 - Culinária - Carrinho de Macarrão - Tipo 3 - Aparição 10p"] = {
146080,
},
["Campinho de Caça do Rosarães: Kit de animação básico da cadeira do Rosarães"] = {
146082,
},
["Kill Credit - Shadowmoon Valley - Kill Wolfkill - JP3"] = {
146085,
},
["Launch Quest Prune the Podlings"] = {
146090,
},
["Visual Sobrecarregado"] = {
146092,
},
["Fragment - Cosmetic Toss Spell"] = {
146093,
},
["Cajado da Água Ressoante"] = {
146098,
146099,
146582,
146679,
},
["Pisada Magnética"] = {
146107,
},
["O Primeiro Machado"] = {
146108,
},
["Catching His Eye: Cordana Felsong at Crossroads Area Trigger Client-Side Scene"] = {
146109,
},
["Evocar Essência de Exurotus"] = {
146112,
},
["After Them!: Summon Lokra"] = {
146114,
},
["Evocar Essência de Exurotus - Míssil"] = {
146115,
},
["Ataque de Míssil"] = {
146119,
},
["Visual de Esmagamento Magnético"] = {
146123,
},
["Insegurança"] = {
146124,
1268749,
},
["Catching His Eye: Cordana Felsong at Cave Entrance Area Trigger Client-Side Scene"] = {
146129,
},
["Cosmetic - Fel Fire Channeling Omni"] = {
146130,
},
["Garra de Fúria Ardente"] = {
146141,
146142,
},
["Campinho de Caça do Rosarães: Rosarães dispara um lançador de granadas"] = {
146151,
},
["Cristal Folhídeo"] = {
146156,
146212,
},
["Terrivelmente Amaldiçoado"] = {
146161,
146164,
147629,
},
["Tormenta Umbral"] = {
146163,
146167,
146170,
},
["Catching His Eye: Event to Khadgar Aura Spacer"] = {
146165,
},
["Liberando a Fúria"] = {
146168,
},
["Rasgado"] = {
146179,
},
["Chute Tempestuoso da Garça"] = {
146180,
146182,
146185,
},
["Launch Task: Lighting the Way"] = {
146181,
},
["Ira dos Lançanegra"] = {
146184,
},
["Orgulho Bestial"] = {
146187,
},
["Eminência"] = {
146189,
146190,
216255,
228729,
353584,
},
["Ominous Portents: Vial of Moonwater Blocking Aura"] = {
146192,
},
["Resistência de Niuzao"] = {
146193,
148010,
148958,
},
["Ímpeto de Xuen"] = {
146194,
146195,
147891,
148957,
149276,
452117,
452130,
452137,
},
["Pedras Ocultantes: Coice de Pedra Ocultante ao Abrir"] = {
146196,
},
["Essência de Yu'lon"] = {
146197,
146198,
148008,
148954,
440835,
440836,
},
["Espírito de Chi-Ji"] = {
146199,
146200,
148009,
148956,
},
["Coelho Venenoso"] = {
146201,
},
["Fera de Guerra Morta"] = {
146203,
},
["Mordida de Yulon"] = {
146218,
},
["Item - Feitiços Efeito Secundário Acerto Crítico"] = {
146219,
},
["Launch Quest Collect Karabor Axes"] = {
146224,
},
["Launch Quest Collect Karabor Weapons - JP3"] = {
146229,
},
["Launch Quest Deadly Bunnies"] = {
146231,
},
["Catching His Eye: Captured All-Seeing Eye's Chains"] = {
146234,
},
["Criar Cinto"] = {
146236,
146259,
146268,
146276,
168682,
168705,
168718,
168731,
168744,
168757,
181719,
185216,
187906,
187918,
187926,
187934,
240417,
242854,
252887,
254631,
254632,
254633,
254778,
294412,
400676,
421766,
1270702,
},
["Criar Botas"] = {
146237,
146260,
146269,
146277,
252884,
254624,
254625,
254626,
254780,
294416,
400678,
421756,
454310,
469460,
1270713,
},
["Criar Peito d'Armas"] = {
146238,
146261,
146270,
289093,
289094,
289095,
289145,
289146,
289147,
400668,
421761,
424326,
1270715,
},
["Criar Luvas"] = {
146239,
146263,
146271,
146279,
294406,
400682,
421758,
1270712,
},
["Criar Elmo"] = {
146240,
146264,
146272,
146280,
168685,
168708,
168721,
168734,
168747,
168760,
181725,
185213,
187903,
187915,
187923,
187931,
240414,
242859,
252895,
254646,
254648,
254649,
254783,
289097,
289098,
289099,
289148,
289150,
289151,
400665,
421763,
1270711,
},
["Criar Perneiras"] = {
146241,
146265,
146273,
146281,
400671,
421764,
1270708,
},
["Criar Omoplatas"] = {
146242,
146266,
146274,
146282,
168683,
168706,
168719,
168732,
168745,
168758,
181731,
185215,
187905,
187917,
187925,
187933,
189834,
240416,
242863,
252893,
254637,
254638,
254639,
254773,
289027,
289090,
289092,
289142,
289143,
289144,
},
["Criar Braçadeiras"] = {
146243,
146267,
146275,
146283,
168084,
168712,
168725,
168738,
168751,
168764,
181721,
185205,
187899,
187911,
187919,
187927,
240411,
240433,
242842,
252890,
254617,
254622,
254623,
254776,
294418,
400674,
421760,
1270716,
},
["Criar Anel"] = {
146244,
168103,
168681,
168704,
168717,
168730,
168743,
168756,
181730,
185217,
187907,
240418,
242862,
243301,
252883,
254781,
400686,
421773,
1270706,
},
["Indignação"] = {
146245,
253385,
261777,
326005,
332724,
332734,
332746,
332749,
},
["Criar Manto"] = {
146246,
168679,
168702,
168715,
168728,
168741,
168754,
181723,
185219,
187909,
240420,
242857,
252892,
254774,
294408,
400684,
421753,
1270714,
},
["Morte de Míssil Sobrecarregado"] = {
146248,
},
["Caminho das Flores"] = {
146253,
146255,
146256,
146257,
},
["Golpes Fatais"] = {
146254,
},
["Alvo em Movimento: Evocar Lokra"] = {
146258,
},
["Criar Vestes"] = {
146278,
230490,
},
["Pólen Venenoso"] = {
146284,
170901,
},
["Crueldade"] = {
146285,
335070,
392931,
},
["Item - Efeito Secundário Acerto Crítico"] = {
146286,
177071,
},
["Alvo em Movimento: Evocar Makar"] = {
146287,
},
["Alvo em Movimento: Evocar Asha"] = {
146288,
},
["Paralisia em Massa"] = {
146289,
},
["Pólen Cáustico"] = {
146290,
146291,
},
["Send General Trigger 1"] = {
146292,
149695,
149922,
150120,
150169,
150172,
150178,
150180,
150374,
151722,
155697,
157593,
159041,
},
["Cruel"] = {
146293,
},
["Item - Acertos Efeito Secundário Aceleração"] = {
146295,
},
["Celeridade Celestial"] = {
146296,
},
["Shrouding Stones: Shrouding Stone Destroyed - Northern"] = {
146297,
},
["Shrouding Stones: Shrouding Stone Destroyed - Central"] = {
146301,
},
["Cosmetic - Moonbeam Blue State"] = {
146302,
},
["Fel Captive: Cancel Evl'ii Maintain Summon Aura"] = {
146303,
},
["Ominous Portents: Summon Vehicle"] = {
146304,
},
["Cosmetic - Moonbeam Blue State (scale x0.5)"] = {
146305,
},
["Hábil"] = {
146308,
},
["Agilidade Incansável"] = {
146310,
},
["Mestre Celestial"] = {
146312,
},
["Item - Ataques Proc Maestria"] = {
146313,
},
["Restauração Titânica"] = {
146314,
},
["Item - Cura Efeito Secundário Intelecto"] = {
146315,
146321,
148912,
},
["Guerra Justa"] = {
146319,
},
["Contemplação Interior"] = {
146323,
},
["Mira Laser Cortadora"] = {
146325,
},
["Pólen Soporífico"] = {
146328,
},
["Void Creature Summon Periodic Visual Effect"] = {
146334,
146336,
146337,
},
["Pólen Paralisante"] = {
146335,
},
["Pólen Inebriante"] = {
146340,
},
["Mina Rastejante Superaquecida"] = {
146342,
},
["Manobras Defensivas"] = {
146344,
},
["Apanhar Grãos"] = {
146349,
},
["Pólen Alucinógeno"] = {
146350,
146353,
},
["Arma do Caos"] = {
146351,
},
["Carregando Grãos"] = {
146357,
147336,
147337,
147338,
147339,
},
["Shadowmoon Valley - Karabor Temple - Orc Looter - JP3"] = {
146363,
},
["Deathdealer Turret Visual"] = {
146371,
},
["Mirando Laser"] = {
146372,
},
["Causamortis"] = {
146373,
146374,
146375,
146376,
146377,
200846,
},
["Deathdealer Turret Control Periodic"] = {
146378,
},
["Summon Deactivated Deathdealer Turret"] = {
146381,
},
["Interrogatório do Demônio"] = {
146382,
188048,
189730,
},
["5.4 - Cooking - Noodle Cart - Lin Chao-Wei - Spawn Spell"] = {
146383,
},
["Nutrimento Perene"] = {
146385,
146426,
146492,
146493,
},
["Emote State - Bow"] = {
146388,
},
["Estrategista"] = {
146395,
184783,
199854,
384041,
},
["Atenda o Freguês"] = {
146396,
147457,
},
["Final Lendário"] = {
146397,
146816,
},
["Escolher Lugar"] = {
146398,
},
["Lugar Disponível"] = {
146399,
},
["Arrumar Jogo"] = {
146403,
},
["Spawn Seat"] = {
146405,
},
["Desintegração"] = {
146406,
166002,
285060,
352833,
1251649,
},
["Evocar Goretusco"] = {
146407,
},
["Esmagamento de Elekk"] = {
146410,
151110,
},
["Thunderfall: Summon Lokra Guardian"] = {
146412,
},
["Thunderfall: Lokra Guardian"] = {
146413,
},
["Golpe Kata"] = {
146415,
146416,
},
["Summon Activated Deathdealer Turret"] = {
146418,
},
["Frasco de Água da Lua"] = {
146419,
},
["Escritura de Eluna"] = {
146420,
},
["Fazer Sopa de Macarrão"] = {
146421,
442972,
442973,
},
["Fazer Sopa de Macarrão Ninho de Dragão"] = {
146422,
442974,
442975,
},
["Fazer Sopa de Macarrão Tesouro Pandarênico"] = {
146423,
442976,
442977,
},
["Barraquinha de Macarrão"] = {
146424,
},
["Começar a Trabalhar"] = {
146425,
147574,
},
["Essência de Wrathion"] = {
146428,
},
["Mascote de Batalha - Espectral"] = {
146429,
},
["Fique na Fila"] = {
146434,
},
["Ominous Portents: Moon Water Stacks"] = {
146435,
},
["Ominous Portents: Scripture Activator"] = {
146439,
},
["Sopa de Macarrão Ninho de Dragão"] = {
146441,
},
["Drill-hand Visual"] = {
146447,
173111,
},
["Esperando a Refeição"] = {
146448,
147408,
},
["Entregar Sopa"] = {
146449,
},
["Âmbar Ressoante"] = {
146452,
146454,
146455,
146499,
146502,
},
["Investida de Broca"] = {
146456,
146459,
146460,
146461,
},
["Esvaziar Fila"] = {
146467,
},
["Ominous Portents: Master Aura"] = {
146468,
},
["Tempestade de Brocas"] = {
146469,
146470,
146476,
146479,
},
["Comendo Sopa de Macarrão"] = {
146472,
},
["Comendo Sopa de Macarrão Ninho de Dragão"] = {
146473,
},
["Comendo Sopa de Macarrão Tesouro Pandarênico"] = {
146474,
},
["Ascendência Sombria"] = {
146480,
146543,
},
["Choque da Fissura"] = {
146481,
},
["Ominous Portents: Scripture 1"] = {
146482,
},
["Ominous Portents: Scripture 2"] = {
146483,
},
["Ominous Portents: Scripture 3-4"] = {
146484,
},
["Ominous Portents: Summon the All-Seeing Eye"] = {
146485,
},
["Launch Quest Kill the Icewind Ogres (JP3)"] = {
146486,
},
["Portão de Cerco"] = {
146487,
},
["Canhão Antiaéreo"] = {
146488,
147514,
148524,
276150,
276151,
276248,
451006,
451781,
},
["Esporos Fumegantes"] = {
146494,
},
["Proteção de Duende"] = {
146495,
146496,
},
["Excrescência de Âmbar"] = {
146501,
},
["Aniquilação"] = {
146503,
146504,
201427,
201428,
207620,
207625,
207630,
207631,
209140,
214672,
227518,
235597,
241763,
243035,
244294,
244758,
244761,
244762,
244790,
244795,
244799,
245807,
245808,
245809,
245810,
245811,
245812,
245813,
246657,
246659,
246661,
246664,
246667,
246670,
246968,
246969,
246971,
247413,
247572,
247599,
248925,
248926,
248930,
248931,
250394,
252740,
252741,
252742,
252743,
252744,
252745,
252746,
254012,
272146,
272324,
272325,
272326,
272336,
272338,
272368,
272491,
278150,
278151,
304348,
306982,
307403,
307421,
309774,
310224,
365743,
432807,
432812,
432814,
432818,
432828,
1232651,
1299509,
},
["Esperando na fila"] = {
146506,
147401,
},
["Retornar das Trevas"] = {
146510,
244676,
},
["Impacto Âmbar"] = {
146511,
312095,
312257,
},
["Marque-me"] = {
146514,
},
["Cancelar Seleção de Clientes"] = {
146519,
},
["Limpar Comida"] = {
146521,
},
["Vômito Vil"] = {
146523,
198446,
198499,
198502,
},
["Karabor Preparation Client Scene"] = {
146524,
},
["Ominous Portents: Scripture 5"] = {
146525,
},
["Indigestão"] = {
146526,
200913,
200914,
200958,
260793,
315215,
},
["Hora do Macarrão"] = {
146528,
},
["Vivissecção"] = {
146534,
},
["Golpe Obliterador"] = {
146537,
},
["Corrente de Thrall 01"] = {
146544,
},
["Corrente de Thrall 02"] = {
146545,
},
["Fase da Lua: Negra"] = {
146546,
},
["Fase da Lua: Iluminada"] = {
146547,
},
["Fase da Lua"] = {
146548,
146549,
},
["Corrente de Thrall 03"] = {
146551,
},
["Corrente de Thrall 04"] = {
146552,
},
["Corrente de Thrall 05"] = {
146553,
},
["Corrente de Thrall 06"] = {
146554,
},
["Tambores da Raiva"] = {
146555,
146613,
},
["Pensamentos Congelados"] = {
146557,
},
["Feitiço de Transformação do Manto 01"] = {
146560,
},
["Rocket Pack Visual"] = {
146561,
},
["Feitiço de Transformação do Manto 02"] = {
146562,
},
["Feitiço de Transformação do Manto 03"] = {
146563,
},
["Feitiço de Transformação do Manto 04"] = {
146564,
},
["Feitiço de Transformação do Manto 05"] = {
146565,
},
["Feitiço de Transformação do Manto 06"] = {
146566,
},
["Lâmina Folhídea"] = {
146567,
},
["Reverse Cast 1 Damage"] = {
146568,
146569,
158906,
},
["Acenar"] = {
146570,
146575,
146664,
148944,
241841,
454364,
454368,
454369,
1228429,
},
["Cozinheiro"] = {
146571,
146576,
},
["Launch Quest - Frostfire Ridge - Kill Guttra Wolfchew (JP3)"] = {
146579,
},
["Kor'kron Cosmetic (Dead)"] = {
146587,
},
["Chave-mestra"] = {
146589,
148153,
296601,
1223075,
1237238,
},
["Esfera de Caos"] = {
146591,
154081,
},
["Glaive do Caos"] = {
146593,
},
["Sombras Arrasadoras"] = {
146598,
403528,
403781,
403833,
403846,
407699,
},
["Lâmina do Caos"] = {
146601,
184236,
455195,
},
["Corte Caótico"] = {
146602,
146603,
165674,
165677,
458090,
1229037,
},
["Vazando Cerveja de Trigo"] = {
146604,
},
["Impacto Propagante"] = {
146607,
146609,
146612,
146637,
389082,
389097,
390597,
},
["Catching His Eye: Quest Abandon"] = {
146608,
},
["Adagas do Caos"] = {
146610,
},
["Shadowmoonwell: Quest Completion"] = {
146611,
},
["Sabre-de-guerra Cruel Kaldorei"] = {
146615,
},
["Cavalo de Guerra Descarnado Cruel"] = {
146622,
},
["Essência de Wrathion (Aura)"] = {
146624,
},
["Espeto do Caos"] = {
146626,
146627,
147113,
373279,
383896,
396895,
420495,
1246215,
},
["Evocar Aparição do Caos"] = {
146630,
309544,
},
["Energizar Aparição do Caos"] = {
146632,
},
["Dança das Sombras"] = {
146636,
169629,
169630,
185313,
185422,
338865,
338871,
394029,
394929,
},
["Medalhão da Tenacidade Artesanal do Gladiador Malévolo"] = {
146638,
},
["Shadowmoonwell: Moonwell State Visual"] = {
146647,
},
["Glifo de Esqueleto"] = {
146652,
148266,
},
["Cosmetic - Chains to Draenor Wolf (Above Base -> Below Chest Blood Front)"] = {
146658,
},
["Glifo de Evaporação"] = {
146662,
148271,
},
["Totem do Caos"] = {
146667,
146668,
146669,
146670,
147000,
170651,
170653,
170654,
170655,
170656,
170659,
176274,
},
["Totem do Caos Passivo"] = {
146671,
},
["Açoite do Caos"] = {
146676,
147110,
165685,
201680,
265231,
265264,
265268,
267963,
309698,
309702,
309713,
312690,
317290,
317291,
319241,
1252436,
1252437,
1252438,
1282665,
1287943,
1287944,
1287945,
1287946,
},
["Kron'mar: Karg Torturer Dies"] = {
146678,
},
["Lançar Mina de Espinhos"] = {
146681,
},
["Mirando Arma Laser"] = {
146683,
146684,
},
["Reiniciar Cenário"] = {
146685,
},
["Ataque Rasante"] = {
146689,
},
["Centelha Instável"] = {
146696,
146803,
146820,
146824,
},
["Poço Sem Fundo"] = {
146701,
146703,
146705,
146793,
},
["Risada Desalentadora"] = {
146707,
},
["Pancada Caótica"] = {
146713,
146714,
153296,
153297,
285408,
285409,
285410,
285411,
285412,
285413,
285414,
285415,
285416,
285417,
285418,
292962,
292965,
293967,
293968,
293969,
302593,
303963,
304635,
313897,
316088,
316383,
418318,
418350,
1234020,
1251754,
1258838,
1260207,
},
["Arremesso do Machado de Lokra"] = {
146723,
154411,
},
["Cosmetic - Arcane Force Shield (Yellow 5x)"] = {
146724,
},
["Kron'mar: Force-Cast Karg Torturer Dies"] = {
146730,
},
["Monumento Visual"] = {
146731,
},
["Estandarte de Guerra"] = {
146735,
146736,
147176,
147328,
159964,
236320,
236321,
236435,
236437,
236438,
236439,
270477,
},
["Void Wolf Aura"] = {
146737,
},
["Na mira!"] = {
146743,
},
["Atire em Mim!"] = {
146745,
376167,
},
["Limpar Monumento"] = {
146746,
},
["Thunderfall: Summon Karg Rescued Actor"] = {
146749,
},
["Thunderfall: Summon Karg Guardian"] = {
146766,
},
["Chamado do Esmagador"] = {
146769,
146775,
146778,
146780,
},
["Thunderfall: Karg Guardian"] = {
146777,
},
["Evocar Terror Sombrio"] = {
146796,
155850,
},
["Rachar Crânio"] = {
146797,
146848,
398749,
462686,
},
["Thunderfall: Torash Objective Complete"] = {
146800,
},
["Permanent Feign Death -Wolf Carry- JP3"] = {
146811,
},
["A Curse Upon the Woods: Cosmetic Tentacles for Cursed Wolf"] = {
146813,
},
["Aura de Orgulho"] = {
146817,
146818,
},
["Centelha de Raio"] = {
146821,
470092,
},
["Lobo Maldito: Ao Morrer ou Regresso no Combate"] = {
146838,
},
["Ogre holding Wolf ( JP3)"] = {
146841,
},
["Cutilada Estraçalhadora"] = {
146849,
},
["Kron'mar: Dead w/ Throwing Axe"] = {
146851,
},
["Kron'mar: See Karg Torturer Dead"] = {
146858,
},
["Talho Sangrento"] = {
146863,
147262,
147263,
147264,
147265,
184382,
465213,
},
["Espreitador Sombrio"] = {
146864,
150470,
171126,
232060,
259632,
},
["Ataque Sombrio"] = {
146868,
146872,
150848,
191948,
191949,
252773,
252774,
},
["Cosmetic - Shrink 99% - Until Cancelled - Always Allow - DND"] = {
146870,
},
["Thunderfall: Summon Nerok Guardian"] = {
146871,
},
["Thunderfall: Nerok Guardian"] = {
146873,
},
["Raiva Feral"] = {
146874,
273623,
286357,
286358,
1249661,
},
["Chutar Farinha"] = {
146886,
},
["Imaturo"] = {
146887,
},
["Evocar Kunchong Imaturo"] = {
146890,
},
["Evocar Kunchong Faminto"] = {
146891,
},
["Estilhaço de Alma da Evocação: Raio de Luz"] = {
146894,
},
["Explosão de Farinha"] = {
146895,
},
["Adam's Ribbon Bug"] = {
146900,
},
["Lâminas com Ponta Envenenada"] = {
146902,
},
["Telescópio"] = {
146903,
146909,
146910,
146911,
146912,
146913,
147230,
147381,
262636,
},
["Void Wolf Death Aura"] = {
146907,
},
["Devagar e Sempre"] = {
146908,
470941,
1223294,
},
["Cosmetic - Chains v2 (Base --> Special 1)"] = {
146914,
},
["Armadilha de Almas de Gul'dan"] = {
146915,
},
["See Celestials at Tree"] = {
146917,
},
["Pitada de Tempero"] = {
146918,
146919,
147146,
147152,
},
["Gerar"] = {
146920,
157767,
158131,
158342,
167191,
167195,
181018,
181045,
181046,
181048,
182569,
189057,
193737,
207969,
208247,
209366,
209377,
209396,
210755,
210756,
211008,
213457,
216178,
216686,
216713,
227298,
236170,
236172,
236193,
236215,
237834,
240045,
245325,
247934,
250086,
259018,
259468,
259469,
259470,
259472,
261373,
261374,
263911,
264597,
265272,
265296,
265338,
265769,
266020,
266315,
266971,
267047,
267584,
267790,
268641,
268737,
271772,
271966,
278885,
279780,
279784,
284396,
288500,
289567,
291603,
292146,
303204,
319793,
319801,
320055,
320107,
320296,
320303,
320470,
320479,
320760,
320765,
320795,
323991,
324753,
324847,
325000,
325048,
325306,
325307,
326924,
326950,
326961,
327019,
327042,
327799,
327837,
327838,
327840,
327843,
327846,
327853,
327854,
327855,
327858,
327869,
327874,
327906,
327916,
328066,
328083,
328088,
328102,
328113,
328114,
328116,
328138,
328144,
328147,
328151,
328153,
328156,
328159,
328240,
328244,
328245,
328252,
328340,
328794,
329024,
329039,
329833,
329847,
330126,
330281,
330283,
330291,
330293,
330306,
330321,
330322,
330328,
330441,
330442,
330533,
330534,
330536,
330539,
330876,
331111,
331281,
331298,
331308,
331556,
331560,
331564,
331602,
331996,
332297,
332465,
333039,
333048,
333052,
333055,
333566,
333569,
333572,
333591,
333594,
333596,
334105,
334841,
336032,
336072,
336173,
336174,
336175,
337226,
338326,
339337,
339611,
340614,
342642,
344586,
349790,
350519,
350807,
351191,
351592,
352375,
352395,
352931,
355280,
355289,
355791,
357325,
358279,
358745,
358746,
359118,
359147,
362478,
362485,
363792,
367390,
376648,
376717,
388571,
406252,
406253,
406269,
420196,
430140,
432105,
432484,
434614,
434731,
434858,
434867,
435002,
447109,
450171,
458024,
471283,
473382,
1219465,
1225048,
1225049,
1225052,
1225053,
1231121,
1234346,
1237370,
1237821,
1237982,
1238820,
1238823,
1253944,
1257108,
1282597,
1282926,
1283765,
1283768,
1292394,
1294259,
1302034,
1302070,
1302806,
1302866,
1303329,
1303508,
1303510,
1303514,
1303515,
1303516,
1303517,
1303518,
1303522,
1303525,
1304622,
1304686,
1304692,
1304730,
1304732,
1306003,
1307027,
1308124,
1308382,
1308612,
1310144,
1311166,
1311567,
1311652,
1311708,
1311784,
1311960,
1312231,
1312246,
1312352,
1312473,
1312480,
1312739,
1312744,
1312751,
1312847,
1315086,
1315735,
1316325,
1317672,
1317691,
1317698,
1317700,
1317706,
1317710,
1318223,
1318224,
1318828,
1318925,
1319338,
1319471,
1319494,
1319495,
1319496,
1319574,
1319599,
1319696,
1319698,
1319699,
1319795,
1319798,
1319799,
1319800,
1319801,
1319802,
1319808,
1320893,
1320985,
1320986,
1320987,
1321109,
1321110,
1321111,
1321533,
1321534,
1321536,
1321537,
1321538,
1321539,
1331350,
1331352,
},
["Lingote de Trílio Equilibrado Acelerado"] = {
146921,
},
["Pelego Magnífico Endurecido Acelerado"] = {
146923,
},
["Tecido Celestial Acelerado"] = {
146925,
},
["Eco de Y'shaarj"] = {
146926,
},
["Pilha de Livros"] = {
146928,
},
["Elixir de Sabedoria Duradouro"] = {
146929,
146939,
},
["Espuma Fedida"] = {
146940,
148584,
148585,
148586,
},
["Frostfire Ridge - Grimfrost Garrison - Wounded Ogre - JP3"] = {
146942,
},
["Prole de Gosma"] = {
146944,
146949,
147141,
147166,
302536,
},
["Revocação da Luz"] = {
146956,
},
["Glifo de Pilar de Luz"] = {
146959,
148064,
148274,
},
["Destransformação da Fase Três"] = {
146966,
146967,
147608,
147893,
148806,
},
["Phase 3 De-Transform Missile"] = {
146972,
},
["Glifo do Mestre das Armas"] = {
146974,
148292,
},
["Glifo de Elemental Liberto"] = {
146976,
148270,
},
["Eco de Y'Shaarj: Limpar"] = {
146980,
},
["Os Paragões Klaxxi"] = {
146983,
},
["Entre no Reino de Garrosh"] = {
146984,
146985,
},
["Phase Four Transform"] = {
146987,
},
["Morte Instantânea de Gosma"] = {
146990,
},
["Chamas de Galakrond"] = {
146991,
146992,
147029,
147068,
148778,
},
["Cutilada Serrilhada"] = {
146995,
236975,
445492,
},
["Frostfire Ridge - Grimfrost Garrison- JP3 Summon Dead Orc - JP3"] = {
146997,
},
["Cosmetic - Chains v2 (Base --> Breath)"] = {
146998,
},
["Vítima da Corrente de Gul'var: Corrente Vil no Pé Direito."] = {
147001,
},
["Forjar a Armadilha de Almas de Gul'dan"] = {
147002,
},
["Desmoronamento: Evocar Tesouro"] = {
147005,
},
["Forjar a Armadilha de Almas: Forjar a Armadilha de Almas de Gul'dan 02"] = {
147006,
},
["Desmoronamento: Evocar Spelurk"] = {
147008,
},
["Manifestar Raiva"] = {
147011,
},
["Manifestação da Raiva"] = {
147013,
147035,
},
["Desmoronamento: Evocar Canh Céu Vazio"] = {
147016,
},
["Tesouro de Cahn"] = {
147020,
},
["Tromba-d'água"] = {
147023,
147185,
147213,
149164,
197228,
219914,
219915,
415158,
431623,
},
["Alvoroço de Foguetes"] = {
147026,
147027,
147030,
147031,
},
["Explosão Folhosa"] = {
147037,
},
["Labareda do Berzerker"] = {
147038,
},
["Chamas Pulsantes"] = {
147042,
147043,
370410,
437965,
},
["Tomb Summon"] = {
147044,
},
["Comunhão Sombria"] = {
147045,
153153,
153164,
200805,
200809,
211722,
211723,
213971,
326794,
326802,
326806,
326822,
326832,
356021,
1263416,
},
["Disparar Estrela de Ferro Instável"] = {
147047,
},
["Cratera da Estrela de Ferro"] = {
147048,
},
["Disparar Estrela de Ferro"] = {
147053,
},
["Cristal Cantante"] = {
147055,
},
["Explosão Tormentosa"] = {
147056,
319930,
390287,
470466,
},
["Glifo de Hinos Inspirados"] = {
147065,
147072,
148278,
},
["Fluxo Contínuo"] = {
147074,
},
["Ooze Killing Trigger"] = {
147077,
},
["General Trigger 2"] = {
147081,
258228,
259315,
262846,
275070,
298283,
316926,
},
["Estouro de Raiva"] = {
147082,
},
["Resíduo do Sha Inferior"] = {
147083,
},
["Arma Enorme"] = {
147085,
147086,
},
["Choque do Caos"] = {
147089,
165702,
1246862,
},
["Raio de Argila Viva"] = {
147092,
149170,
},
["Start Siege Engineer Wing Intro"] = {
147094,
148571,
},
["Pancada de Magma"] = {
147097,
147101,
151386,
151387,
},
["Centrifugar NYI"] = {
147098,
147099,
},
["Talho na Terra"] = {
147103,
174769,
184027,
},
["Raio de Pedra"] = {
147104,
149368,
149369,
151018,
151019,
219091,
300439,
},
["Ordem Imperial"] = {
147106,
},
["Escudo de Pedra"] = {
147107,
175163,
175164,
220631,
424893,
},
["A Escuridão se Ergue"] = {
147108,
},
["Complete Quest - Frostfire Ridge - Kill [Named Leader] (JP3)"] = {
147109,
},
["Quebrar Garrafa"] = {
147111,
},
["Estilhaçar Escudo de Pedra"] = {
147112,
},
["Garrafa Quebrada"] = {
147114,
246021,
279087,
},
["Pilar de Lava"] = {
147115,
147116,
},
["Brigando"] = {
147117,
401573,
},
["Sede de Sangue Primeva"] = {
147118,
173526,
174561,
},
["Rosto"] = {
147119,
},
["Convocar Bombardeio"] = {
147120,
322798,
},
["Ping Bottle"] = {
147121,
},
["Blingzinho"] = {
147124,
},
["Evocar Sylene"] = {
147128,
},
["Dread Ship Cosmetic"] = {
147137,
},
["Launch Quest Free the Frostwolves (JP3)"] = {
147142,
},
["Arrebentando Corrente"] = {
147145,
},
["Estrela de Ferro Instável"] = {
147148,
147173,
147177,
147179,
},
["Grito de Wrathion"] = {
147149,
},
["Shadowmoon Glider Blaster Test"] = {
147150,
147151,
},
["Resíduo Purificado Inferior"] = {
147155,
},
["Fome de Lobo"] = {
147159,
},
["Vigia de Vida"] = {
147163,
},
["Por que motivo lutamos?"] = {
147165,
},
["See Wrathion Tantrum"] = {
147168,
},
["Ondas Fortes"] = {
147169,
186540,
186543,
228853,
228869,
302622,
302623,
417365,
1253090,
},
["Canção Perfurante"] = {
147170,
},
["Jorro de Água Divertido"] = {
147171,
},
["A Árvore das Novas Estações"] = {
147172,
},
["Lobo Maculado em Gul'var: Correntes"] = {
147174,
},
["Teleport Player to Tree"] = {
147175,
},
["Zona de Redemoinho N"] = {
147178,
},
["5.4 Cooking - Noodle Cart - Noodle Time - Stand Spawn"] = {
147180,
},
["Zona de Redemoinho NE"] = {
147181,
},
["Zona de Redemoinho NO"] = {
147182,
},
["Zona de Redemoinho"] = {
147184,
},
["Chamar Belonave"] = {
147187,
},
["Zona de Redemoinho SE"] = {
147189,
},
["Zona de Redemoinho SO"] = {
147191,
},
["Introdução da Hora do Macarrão"] = {
147197,
},
["Cosmetic - Shadow Fissure (3x)"] = {
147212,
},
["Safe Passage: Summon Archmage Khadgar Outside Throm'var"] = {
147219,
},
["What Must Be Done: Play Burial Scene"] = {
147222,
},
["Livro das Eras"] = {
147226,
},
["Sabedoria das eras"] = {
147227,
147228,
243877,
},
["Ativar Quadro Unidade"] = {
147233,
177629,
177630,
177631,
178310,
178311,
},
["Rajada Maliciosa"] = {
147235,
},
["Energia Maliciosa"] = {
147236,
},
["Golpe da Nuvem"] = {
147277,
},
["Elmo da Família Golpe da Nuvem"] = {
147278,
},
["Proteção Espiritual"] = {
147279,
1248702,
1294330,
1306737,
},
["Sabedoria Perdida no Tempo"] = {
147280,
},
["Fortitude de Niuzao"] = {
147281,
264022,
264023,
440832,
440838,
},
["Sabedoria de Yu'lon"] = {
147282,
},
["Esperança de Chi-Ji"] = {
147283,
},
["Força de Xuen"] = {
147284,
195267,
},
["Sacrifício Ardente de Ordos"] = {
147285,
},
["Fazendo um Desafio"] = {
147286,
},
["Glóbulo de Âmbar Volátil"] = {
147287,
147292,
},
["Presas Enormes"] = {
147288,
147291,
},
["Presa Enorme"] = {
147289,
147290,
167429,
},
["Evocar Bafo Esmaecido"] = {
147295,
147296,
},
["Wastes Rockworm: Submerge Aura"] = {
147298,
},
["Comsetic - Attack Unarmed w/Breath Blood Impact"] = {
147299,
},
["Final de Garrosh - Horda"] = {
147301,
147314,
147329,
149978,
},
["Final de Garrosh - Aliança"] = {
147302,
147331,
147332,
149979,
},
["test - hw"] = {
147303,
},
["Pena ao Vento"] = {
147306,
148521,
},
["Canção Curativa"] = {
147309,
},
["Disparo de Lava"] = {
147311,
},
["Strip See Invis - TONG"] = {
147315,
},
["Explosão de Queima Gloriosa"] = {
147316,
149332,
},
["In a Tower"] = {
147317,
},
["Ping Tong"] = {
147318,
},
["Medo Esmagador"] = {
147319,
147320,
147324,
147325,
147326,
147327,
257930,
},
["Caixa de Seleção"] = {
147330,
},
["Cosmetic - Green Cat Mark State"] = {
147334,
},
["Borrifo Furioso"] = {
147335,
},
["Desespero Crítico"] = {
147341,
147342,
},
["Fardo da Eternidade"] = {
147343,
},
["Chuva de Cerveja Choca"] = {
147346,
147347,
147348,
},
["Agilidade Perene"] = {
147355,
},
["Ping Tong 02"] = {
147356,
},
["Intelecto Perene"] = {
147357,
},
["Transformação do Glifo do Elemental da Água"] = {
147358,
},
["Força Perene"] = {
147359,
},
["Virar Bandeja"] = {
147360,
},
["Vigor Perene"] = {
147361,
},
["Reverse Mirror Image Aura"] = {
147366,
},
["Mestre de Armas"] = {
147367,
148114,
193536,
193537,
},
["Pelego de Ferro"] = {
147368,
175097,
},
["Cosmetic - Tiger Cloak"] = {
147375,
},
["Cosmetic - Crane Cloak"] = {
147376,
},
["Cosmetic - Dragon Cloak"] = {
147377,
},
["Cosmetic - Ox Cloak"] = {
147378,
},
["Debilitação"] = {
147383,
172140,
},
["Fissura Desmoronante"] = {
147388,
210688,
210750,
306987,
},
["The Sleeper Has Awakened: Ground Rumble Controller"] = {
147397,
},
["The Sleeper Has Awakened: Ground Rumble Effect"] = {
147399,
},
["Morder Isca"] = {
147400,
},
["Elixir dos Espíritos Errantes"] = {
147402,
147403,
147405,
147406,
147407,
147409,
147410,
147411,
147412,
},
["Glória dos Naarus"] = {
147414,
147428,
147432,
147443,
147491,
147504,
149805,
},
["Comunhão com a Natureza"] = {
147420,
1238648,
},
["Criar Elmo de Classe"] = {
147433,
147434,
147435,
},
["Eye Need That: Ogzor's Soul Ribbons"] = {
147436,
},
["Sangue de Y'Shaarj"] = {
147437,
147554,
},
["Estoura-bolha"] = {
147445,
},
["Seta Cospe-fogo"] = {
147446,
},
["Golpe da Desgraça"] = {
147447,
261823,
},
["Chama Cospe-fogo"] = {
147448,
},
["Estrondos em série"] = {
147453,
},
["The Crumble Bundle - Clean-Up"] = {
147455,
},
["Chama Flamejade"] = {
147456,
},
["Stop the Flow: Summoning Circle Explosion"] = {
147460,
},
["Desecration of the Dead: Summon Fel Wolf Visual"] = {
147461,
},
["Stop the Flow: Summoning Circle Soul Ribbons Effect"] = {
147462,
},
["Aggro Radius Marker"] = {
147466,
},
["Shrouding Stones: Shrouding Stone Destroyed - Southern"] = {
147474,
},
["Orvalho da Manhã Eterna"] = {
147476,
147482,
},
["Cutilada Mata-gigante"] = {
147477,
},
["Destruindo"] = {
147478,
167955,
167956,
176407,
180381,
180382,
181151,
189251,
190350,
192511,
194107,
194308,
195216,
195481,
198739,
198740,
198741,
209778,
209779,
217794,
217795,
219041,
219058,
219970,
220087,
221586,
228208,
229717,
229864,
229880,
230493,
231204,
231458,
232668,
232677,
232678,
232680,
232682,
232683,
233643,
233644,
233965,
234038,
234076,
234077,
234078,
234528,
235714,
235817,
236562,
236719,
237142,
237548,
239431,
240091,
240774,
246188,
246276,
247868,
247869,
247873,
248308,
248311,
248314,
248478,
248483,
250484,
250491,
251290,
252470,
252662,
253071,
253090,
253514,
253515,
254279,
254380,
258780,
259064,
259486,
260602,
263347,
264369,
266506,
268505,
272460,
272632,
272633,
274044,
274326,
274349,
275044,
277912,
278167,
278226,
282184,
282365,
282565,
282719,
284905,
287689,
294724,
295296,
297265,
298865,
298867,
300057,
301671,
306394,
307631,
308099,
308651,
309013,
311262,
312039,
312040,
312044,
313200,
313201,
313203,
314067,
315618,
319397,
320647,
321523,
325833,
326556,
326930,
326938,
328201,
336155,
344159,
346374,
347129,
353974,
354733,
360200,
360216,
364084,
364189,
366204,
375268,
375297,
375302,
375337,
376008,
398740,
398742,
400139,
410868,
414650,
417539,
417611,
418298,
419544,
426472,
428452,
433835,
434520,
443795,
444481,
444482,
452511,
453284,
458912,
461229,
463207,
1219026,
1221139,
1223358,
1223360,
1226057,
1233177,
1233920,
1236850,
1237359,
1242167,
1242170,
1244179,
1246720,
1247988,
1250939,
1252430,
1253092,
1254741,
1258815,
1261372,
1262699,
1265897,
1271947,
1272315,
1279786,
1285962,
1286543,
1286601,
1286618,
1289573,
1291665,
1292548,
1294650,
1294873,
1295766,
1295791,
1296740,
1297019,
1302053,
},
["Vítima de Corrente do Gul'var: Corrente Vil na Mão Esquerda"] = {
147480,
},
["Chuva Curativa Visual"] = {
147490,
},
["Caos Fantasmagórico"] = {
147495,
},
["Aprovado"] = {
147499,
},
["Cosmetic - Burrow Earth Brown Missile V2 State"] = {
147505,
},
["Estandarte de Batalha do Lobo do Gelo"] = {
147507,
148884,
},
["The Sleeper Has Awakened: Cho'gall Area Trigger 2 Dummy to Cho'gall"] = {
147508,
},
["Acrobacia"] = {
147518,
363966,
364069,
},
["Torrente de Magma"] = {
147524,
147755,
147774,
},
["Carga de Profundidade"] = {
147529,
182706,
182707,
182708,
182709,
207002,
207003,
207040,
289036,
309021,
},
["Presa de Goren"] = {
147530,
},
["Golpe de Presa"] = {
147533,
1301405,
},
["Teleportar Cadáver"] = {
147534,
147536,
340847,
345378,
},
["Evocar Vindicante Erryl"] = {
147548,
},
["Vinculando a Terra"] = {
147549,
},
["Testar Canhão Antiaéreo"] = {
147550,
},
["Y'Shaarj Tocado"] = {
147553,
},
["Grande Ira"] = {
147562,
},
["Adoração ao Sol"] = {
147565,
},
["Evocar o Sangue de Y'Shaarj"] = {
147566,
147567,
},
["Labareda do Berserker"] = {
147588,
},
["Ping Self 02"] = {
147593,
},
["Corvo da Tormenta"] = {
147595,
},
["Shadowmoon Intro: Rope Visual"] = {
147596,
},
["Destrancar Baú de Armadura"] = {
147597,
148099,
148103,
148104,
},
["Pequena Bolsa de Moedas Perenes"] = {
147598,
},
["Leão de Chácara"] = {
147602,
243596,
244202,
446434,
1218468,
1219499,
1254486,
},
["Destrancando Tesouro Afundado"] = {
147604,
},
["Bola de Demolição"] = {
147606,
147607,
147609,
147662,
147906,
147952,
148143,
148144,
148145,
180867,
215569,
215570,
432457,
1213845,
1213848,
},
["Explosão da Labareda do Berzerker"] = {
147611,
},
["Lança-arpão Improvisado"] = {
147612,
},
["Correr é chato"] = {
147614,
147615,
},
["Mod Speed -80%"] = {
147616,
},
["Mod Damage Done 100%"] = {
147617,
},
["Poder Congelado"] = {
147620,
192055,
287459,
321992,
},
["Temporizador Visual - 30"] = {
147621,
},
["Temporizador Visual - 25"] = {
147622,
},
["Temporizador Visual - 20"] = {
147623,
},
["Temporizador Visual - 16"] = {
147624,
},
["Placa de Pressão"] = {
147626,
147639,
193274,
197157,
},
["Gwarrr!"] = {
147628,
},
["Troféu do Matador de Gigantes"] = {
147630,
147750,
147751,
147753,
},
["Capacete de Mergulho Amaldiçoado"] = {
147636,
},
["Poção Iracunda Ôgrica"] = {
147637,
147663,
},
["Redemoinho Ceifador"] = {
147642,
},
["Elmo Amaldiçoado do Esfregador"] = {
147643,
},
["Retalhador"] = {
147644,
267562,
351976,
391260,
436749,
436757,
436759,
436762,
1245040,
1245041,
1245042,
1245043,
1250845,
1250846,
1250847,
1250848,
1295754,
},
["Golpe Rasgante"] = {
147646,
158453,
244835,
251794,
268007,
303501,
330457,
340619,
373947,
375937,
442442,
},
["Aperto de Y'shaarj"] = {
147647,
147648,
},
["Engalfinhar"] = {
147649,
147651,
149859,
187077,
187080,
190244,
203895,
206259,
206260,
213149,
275009,
275010,
286086,
286087,
},
["Salto Defensivo"] = {
147650,
188097,
188098,
218953,
},
["Golpe Maior"] = {
147652,
147653,
174776,
},
["Pele Tóxica"] = {
147654,
},
["Toxina de Rã Gulosa"] = {
147655,
147656,
},
["Cristal de Arkonita Ativado"] = {
147660,
},
["Vítima de Corrente do Gul'var: Corrente Vil no Pé Esquerdo"] = {
147664,
},
["Cosmetic - Chains (Base to Right Foot)"] = {
147667,
},
["Vignette - Ancient Ancestor Master"] = {
147668,
},
["Vignette - Ancient Ancestor - Send Event"] = {
147670,
},
["Cosmetic - Chains (Base to Wrist)"] = {
147671,
},
["Vítima de Corrente do Gul'var: Corrente Vil na Mão Direita"] = {
147675,
},
["Abraço da Eternidade"] = {
147676,
147677,
147678,
147686,
147687,
},
["All is Revealed: Play Scene"] = {
147679,
},
["Alavanca de Liberação Bloqueada"] = {
147680,
},
["Juramento de Vigilância"] = {
147682,
},
["Escudo Defensivo"] = {
147689,
201319,
},
["Alavanca de Liberação Desbloqueada"] = {
147692,
},
["Cosmetic - Chains v2 Heavy Snow (Base --> Left Hand)"] = {
147693,
},
["Cosmetic - Chains v2 Heavy Snow (Base --> Right Hand)"] = {
147695,
},
["Area Trigger Teleport"] = {
147700,
248409,
248410,
254052,
},
["Cutilada Fulgurante"] = {
147702,
},
["Investida de Fogo"] = {
147704,
157347,
157402,
175377,
},
["Chuva de Sapos"] = {
147709,
147745,
269688,
269689,
1257155,
1257156,
1257158,
1257160,
},
["Cloak Reveal - Xuen"] = {
147710,
},
["Maldição do Veneno"] = {
147711,
},
["Fúria Chama Negra"] = {
147717,
},
["Legendary Music 1"] = {
147718,
},
["Legendary Music 2"] = {
147719,
},
["Legendary Music 3"] = {
147721,
},
["Chamas Cadentes"] = {
147723,
147724,
147725,
147726,
},
["Esmigalha"] = {
147727,
},
["Cabeça de Escama-escarlate Arrancada"] = {
147728,
},
["Test Beam 2"] = {
147729,
},
["Ball"] = {
147730,
},
["Marca Gélida"] = {
147732,
295576,
295577,
},
["Explosão de Energia Maliciosa"] = {
147733,
},
["All is Revealed: Client-Side Scene Complete 01"] = {
147734,
},
["Pedra da Memória"] = {
147737,
147738,
147742,
147743,
166944,
166950,
166958,
166960,
},
["Poder de Y'Shaarj Vinculado"] = {
147754,
},
["Cosmetic - Legendary Cloak Effect"] = {
147761,
},
["Cloak Reveal - Nuizhao"] = {
147764,
},
["Cloak Reveal - Chiji"] = {
147766,
},
["Cloak Reveal - Yulon"] = {
147768,
},
["Cloak Reveal"] = {
147771,
},
["Break the Circle: Task Launcher"] = {
147773,
},
["Glifo do Sha"] = {
147776,
148276,
},
["Corredeiras Perenes"] = {
147782,
147802,
147806,
147809,
147920,
147936,
147937,
147938,
147939,
147940,
147941,
147942,
147944,
147945,
},
["Glifo de Raptores Espirituais"] = {
147783,
148281,
},
["Glifo de Ancestrais Persistentes"] = {
147784,
},
["See Wrathion's Flunkies in Tavern"] = {
147793,
},
["See Wrathion's Looted Hoard in Tavern"] = {
147795,
},
["Dummy Trap Spell"] = {
147796,
},
["Nuvem Turva"] = {
147805,
147807,
},
["Fenda Temporal"] = {
147812,
147840,
194670,
194672,
409045,
},
["Trava Temporal"] = {
147813,
147841,
203957,
232636,
375500,
375604,
375616,
417866,
419163,
424609,
},
["Ativando"] = {
147814,
158367,
163966,
170517,
170734,
179491,
179537,
192644,
203356,
207281,
207791,
207792,
220037,
229027,
229032,
229813,
234165,
234869,
235221,
236325,
240423,
243531,
243533,
243534,
245358,
245757,
246792,
246843,
250718,
251359,
253052,
256667,
260036,
263971,
266245,
266252,
266253,
266256,
266257,
271301,
276857,
277995,
291222,
291368,
292385,
292581,
292633,
292636,
296627,
296687,
301073,
302513,
302624,
308315,
308707,
308964,
309460,
312743,
313352,
313387,
313389,
315131,
315622,
315633,
324649,
325341,
327895,
327912,
334267,
335664,
337259,
337529,
339419,
343768,
344627,
344632,
346385,
346386,
346395,
349172,
349180,
349190,
349332,
351391,
351760,
353449,
355419,
355676,
359228,
359244,
359930,
360910,
361753,
362219,
362525,
368777,
374417,
374591,
411397,
429955,
446145,
461425,
464046,
466709,
466718,
466726,
470918,
472247,
1219620,
1221144,
1223730,
1224803,
1224806,
1224807,
1227524,
1230146,
1230147,
1230150,
1230154,
1233198,
1239563,
1239586,
1239588,
1239591,
1239592,
1239625,
1239626,
1239627,
1239628,
1239633,
1240767,
1240768,
1247655,
1250409,
1250416,
1253199,
1281880,
1281881,
1281882,
1288951,
1289427,
1297586,
1310572,
},
["Borrifo do Focinho"] = {
147823,
147824,
147825,
147830,
},
["Flor da Tempestade"] = {
147827,
147828,
147829,
},
["Atacar Thrall"] = {
147831,
},
["Asfixia por Água"] = {
147834,
},
["Queimar Cadáveres dos Lobo do Gelo (próprio)"] = {
147835,
},
["Boca Vomitante"] = {
147843,
147844,
},
["The Master of Disguise: Hat 1"] = {
147860,
},
["Karabor Scene - Draenei Attack Tank 01"] = {
147862,
},
["Bomba de Adrenalina"] = {
147868,
147871,
147876,
147877,
},
["The Master of Disguise: Hat 2"] = {
147869,
},
["The Master of Disguise: Hat 3"] = {
147870,
149364,
},
["The Master of Disguise: Hat 4"] = {
147872,
},
["The Master of Disguise: Hat 5"] = {
147873,
},
["Em Brasa"] = {
147885,
253018,
},
["Concluir Aura de Área"] = {
147890,
},
["Atacar Garrosh"] = {
147892,
},
["Seta Rubi"] = {
147896,
},
["A Bomba Mais Complicada do Mundo"] = {
147897,
147916,
},
["Glifo de Aparências Trocadas"] = {
147898,
},
["Defender de Thrall"] = {
147899,
},
["Transformação do Raptor"] = {
147908,
224845,
},
["Visual do Ancestral"] = {
147943,
},
["Wrecking Ball Visual"] = {
147946,
},
["Esqueleto"] = {
147963,
306811,
306813,
},
["Pegou a Bomba"] = {
147966,
},
["Elemental Liberto"] = {
147970,
},
["Evaporação"] = {
147971,
},
["Pilar de Luz"] = {
147974,
219538,
1258597,
1273074,
},
["Frenesi Vampírico"] = {
147977,
147978,
147980,
147981,
},
["Despawn Spirit Cat"] = {
147982,
},
["Runa de Ascendência"] = {
147983,
},
["Medidor de Tempo de Bronze Curioso"] = {
147985,
147988,
},
["Puxar Alavanca"] = {
147986,
195273,
353090,
},
["Revolta"] = {
147989,
205186,
205197,
257608,
257612,
257615,
257617,
259717,
259718,
259720,
268070,
270438,
272511,
272756,
273615,
274213,
280568,
319273,
350650,
351773,
358053,
375943,
376343,
376484,
376487,
396286,
396288,
408092,
410295,
410296,
410297,
410298,
431620,
1219253,
1219254,
1219255,
1219257,
1306008,
1306011,
1306015,
1306052,
1306329,
},
["Tiro de Rifle"] = {
147990,
148309,
153974,
159085,
170121,
174412,
},
["Tiro Cabum"] = {
147991,
279507,
280473,
280476,
},
["O Quarto Está Bagunçado"] = {
147992,
},
["O Quarto Está Pouco Bagunçado"] = {
147993,
},
["Matar Carcereiros"] = {
147994,
},
["Interromper Canalização"] = {
147995,
},
["Conjurar Golem Flamífero"] = {
148001,
},
["Ignimpacto Maior"] = {
148002,
203286,
255998,
295231,
450421,
},
["Golpe Fulgurante"] = {
148003,
166902,
166926,
166927,
403443,
403450,
435148,
435165,
456275,
},
["Conjurar Forno Eterno"] = {
148004,
},
["Fogo do Forno"] = {
148005,
},
["Evoca o Navio Fantasma Vazúvio"] = {
148026,
},
["Investida do Albatroz"] = {
148027,
},
["Albatross Ride Trigger"] = {
148028,
},
["Barreira de Fé"] = {
148039,
388536,
395180,
},
["Ignorar Escudo Sacro (Sagrado)"] = {
148040,
},
["Provocação"] = {
148041,
148042,
188368,
},
["Duendezinho Folhacinza"] = {
148046,
},
["Filhote de Garça de Lazúli"] = {
148047,
},
["Bombinha Pavio Preto"] = {
148049,
},
["Gotícula de Rubi"] = {
148050,
},
["Dente-de-leão Bagunceiro"] = {
148051,
},
["Pequena Áspide da Morte"] = {
148052,
},
["Segurando um Rato"] = {
148057,
},
["Gotícula de Y'Shaarj"] = {
148058,
},
["Shazinho Pegajoso"] = {
148059,
},
["Dançarino Névoa de Jade"] = {
148060,
},
["Kovok"] = {
148061,
},
["Chama Sinistra"] = {
148062,
148551,
},
["Cervejante Forte"] = {
148063,
},
["Mariposa Lumecéu"] = {
148065,
},
["Caranguejo Garrespinha"] = {
148066,
},
["Rãzinha Gulosa"] = {
148067,
},
["Mariposa Asacinza"] = {
148068,
},
["Mariposa Flamejante"] = {
148069,
},
["Malnutrido"] = {
148072,
},
["Hinos Inspirados"] = {
148074,
},
["Tumba Amaldiçoada"] = {
148078,
},
["Raptores Espirituais"] = {
148079,
},
["Ancestrais Persistentes"] = {
148080,
},
["Borrifo de Cura"] = {
148085,
},
["Esqueleto Pirata Fantasma"] = {
148086,
},
["Coleira de Filhote de Lobo"] = {
148089,
},
["Summon Genest Visual"] = {
148093,
},
["Cosmetic - Flies (Base, Forward/Up 0.5 yds)"] = {
148094,
},
["Familiar Elemental"] = {
148098,
148101,
},
["Ogro Carregando Toras"] = {
148102,
},
["Evocar Familiar Elemental"] = {
148118,
},
["Força da Torre"] = {
148119,
148120,
148207,
},
["Cosmetic - Chains (Base to Right Hand)"] = {
148123,
},
["Cosmetic - Chains (Base to Left Hand)"] = {
148124,
},
["Finding Your Center: Quest Abandon"] = {
148125,
},
["The Golden Dream: Summon Outro Bunny"] = {
148126,
},
["Machadado"] = {
148127,
148436,
149676,
149677,
},
["A Timeless Question Kill Credit"] = {
148129,
},
["Caixa-de-céu"] = {
148137,
199644,
239453,
239944,
243347,
244538,
297309,
337389,
},
["Passo Furtivo Envenenado"] = {
148141,
},
["Ashwing Moth Visual (DNT)"] = {
148142,
},
["Player Farm - Reverse Cast Summon Squatting Virmen"] = {
148151,
},
["Extrusão de Lava"] = {
148160,
148161,
207296,
207298,
},
["Essência Duradoura da Garça"] = {
148162,
},
["Marcio's Test Live Update [DNL]"] = {
148163,
},
["Olhos de Caveira"] = {
148167,
},
["Raio de Escória"] = {
148169,
207315,
},
["Pirata Fantasma"] = {
148170,
},
["Cosmetic - HoldRifle and Shoot"] = {
148179,
},
["Trial End Kill Credit"] = {
148180,
},
["Destransformação da Fase Três 4"] = {
148185,
},
["Ancoradouro do Mar Revolto - Convocador de Mascote"] = {
148189,
},
["Cancel Taxi"] = {
148194,
},
["Karabor Scene - Elekk Stampede 01"] = {
148195,
},
["Explosão de Lava"] = {
148205,
152832,
406161,
407636,
408855,
},
["Cavalheiro nos Trinques"] = {
148206,
},
["Ordon Cosmetic Aura"] = {
148209,
},
["Orc Carregando um Caixote"] = {
148210,
},
["Karabor Scene - Draenei Attack Tank 02"] = {
148216,
},
["Karabor Scene - Draenei Attack Tank 03"] = {
148217,
},
["Karabor Scene - Elekk Stampede 02"] = {
148218,
},
["Karabor Scene - Elekk Stampede 03"] = {
148219,
},
["Karabor Scene - Simple Plume Explosion 01"] = {
148220,
},
["Karabor Scene - Simple Plume Explosion 02"] = {
148221,
},
["Karabor Scene - Simple Plume Explosion 03"] = {
148222,
},
["Karabor Scene - Simple Plume Explosion 04"] = {
148223,
},
["Karabor Scene - Simple Plume Explosion 05"] = {
148224,
},
["Karabor Scene - Simple Plume Explosion 06"] = {
148226,
},
["Karabor Scene - Simple Plume Explosion 07"] = {
148227,
},
["Karabor Scene - Simple Plume Explosion 08"] = {
148228,
},
["Karabor Scene - Simple Plume Explosion 09"] = {
148229,
},
["Karabor Scene - Simple Plume Explosion 10"] = {
148230,
},
["Flechas Profanadas"] = {
148231,
148239,
},
["Arremessar Caixote"] = {
148236,
148237,
148358,
152169,
163691,
163697,
165915,
171193,
171569,
171570,
175435,
183459,
183460,
183464,
261779,
280146,
280213,
296745,
324786,
430535,
430537,
430542,
430543,
},
["Consumir Gororoba Ôgrica"] = {
148238,
},
["Princesinha"] = {
148244,
},
["Pirata Medonho"] = {
148245,
},
["Laçarote Rosa"] = {
148246,
},
["Desarranjado"] = {
148247,
},
["Equipe Eficiente"] = {
148248,
148249,
},
["Chora! Chora! Chora!"] = {
148251,
},
["Glifo de Ancestrais Remanescentes"] = {
148282,
},
["Frostfire Ridge - Grimfrost Hill - Ogre Wolf Spawn (JP3)"] = {
148297,
},
["Event - AO - Big Jump Aura"] = {
148306,
},
["Ordos Bonus Loot"] = {
148314,
151559,
},
["Ordos Bonus"] = {
148316,
},
["Celestials Bonus"] = {
148317,
},
["Celestials Push Loot"] = {
148318,
},
["Base das Correntes de Lokra"] = {
148319,
},
["Celestials Bonus Loot"] = {
148320,
},
["Big Jump UNUSED"] = {
148335,
},
["Mega Lesma contra Dinossauro Gigante"] = {
148348,
148353,
148355,
},
["Punir Escravo"] = {
148349,
},
["Chama Dracônica"] = {
148351,
148352,
148560,
},
["Mancha de Sangue"] = {
148356,
257975,
257983,
257984,
257985,
257986,
317935,
},
["Orc Carregando Pedra"] = {
148357,
},
["Cosmetic - Druid Morph w/ Cast"] = {
148360,
},
["Máscara da Raiva"] = {
148361,
},
["Cosmetic Missile"] = {
148364,
160886,
},
["Máscara do Medo"] = {
148366,
270455,
270456,
},
["Máscara do Ódio"] = {
148367,
},
["Máscara da Violência"] = {
148368,
},
["Defensor Celestial"] = {
148369,
149228,
149229,
},
["Técnica Molda-ventos"] = {
148370,
148371,
},
["Pauladas"] = {
148373,
},
["Mascote de Batalha - Pauladas"] = {
148374,
},
["Hemorragia Brutal"] = {
148375,
},
["Incensário da Agonia Eterna"] = {
148385,
},
["Cinzas Pretas"] = {
148386,
},
["Juramento do Guardião do Fogo"] = {
148387,
},
["Cinzas Brancas"] = {
148388,
},
["Throw Wolf Dummy Spell (Jp3)"] = {
148389,
},
["Massacre Premeditado"] = {
148391,
148397,
148423,
148426,
},
["Prole de Galakras"] = {
148392,
},
["Lobo de Guerra Kor'kron"] = {
148396,
},
["Censura da Agonia Eterna"] = {
148398,
},
["The Master of Disguise: Chest 1"] = {
148401,
},
["The Master of Disguise: Chest 2"] = {
148402,
},
["The Master of Disguise: Chest 3"] = {
148403,
},
["Mochila de Acampamento"] = {
148404,
},
["The Master of Disguise: Chest 4"] = {
148405,
},
["The Master of Disguise: Chest 5"] = {
148406,
},
["The Master of Disguise: Legs 1"] = {
148407,
},
["The Master of Disguise: Legs 2"] = {
148408,
},
["The Master of Disguise: Legs 3"] = {
148409,
},
["The Master of Disguise: Legs 4"] = {
148410,
},
["The Master of Disguise: Legs 5"] = {
148411,
},
["Summon Master of Disguise Vehicle: Head"] = {
148412,
},
["Frostfire Ridge - Grimfrost - Summon wolf"] = {
148413,
},
["Sair do grupo"] = {
148416,
},
["Jaganata Kor'kron"] = {
148417,
},
["Próximo Chapéu"] = {
148419,
},
["Cosmetic - Chain Breaking"] = {
148420,
152335,
},
["Próximo Peitoral"] = {
148421,
},
["Próximas Calças"] = {
148422,
},
["Lançar Defesa de Karabor"] = {
148425,
},
["Porquinho-espinho Vingativo"] = {
148427,
},
["Fera Mushan Courogris"] = {
148428,
},
["Juramento do Vigilante do Fogo"] = {
148429,
},
["Portal Effect: Garrosh Raid Exit"] = {
148431,
},
["Start Siege Engineer Wing Intro Teleport"] = {
148432,
},
["Cosmetic - Seamus Goldenkicks Portal Cast"] = {
148433,
},
["The Master of Disguise: Exit Vehicle"] = {
148434,
},
["Fim de Jogo"] = {
148441,
177634,
217493,
217972,
272069,
},
["Evocar Uivadores do Caos"] = {
148442,
154001,
},
["Arma de Argila Viva"] = {
148443,
148444,
},
["Carregar Pedra"] = {
148445,
149867,
263184,
263203,
298319,
344657,
409788,
},
["Ventos do Tempo"] = {
148446,
148447,
},
["Maestria Alquímica"] = {
148448,
148451,
148456,
},
["The Master of Disguise: Credit"] = {
148454,
},
["Morte da Jaganata de Ferro"] = {
148459,
},
["Abraço de Obsídia"] = {
148461,
},
["Alma Enraivecida"] = {
148463,
},
["Evocar Elemental de Escória"] = {
148464,
},
["Cria de Elemental de Escória"] = {
148465,
},
["Serpente das Nuvens Ônix Trovejante"] = {
148476,
},
["Generic - Scale NPC by 133%"] = {
148486,
},
["Eventos RP Saurfang"] = {
148492,
},
["Machado RP Saurfang"] = {
148498,
},
["Armadura Estilhaçada"] = {
148510,
},
["Punho Derretido"] = {
148517,
148518,
},
["Bruma Jade"] = {
148523,
240761,
},
["Erva Bruxuleante"] = {
148525,
},
["Seda Grudenta"] = {
148526,
1226913,
1226915,
1227035,
1227036,
1231692,
},
["Enxameante Gu'chi"] = {
148527,
},
["Casco de Santola"] = {
148528,
},
["Balada do Marinheiro Perdido no Tempo"] = {
148529,
},
["Porquinho-espinho Harmonioso"] = {
148530,
},
["Gatilho de Terra"] = {
148531,
148532,
},
["Palavra Derretida de Ordos"] = {
148533,
},
["Campainha da Morte de Ordon"] = {
148534,
148535,
148536,
},
["Chama Morredoura"] = {
148537,
},
["Adagas Negroflama"] = {
148538,
},
["Tempestade de Neve"] = {
148540,
148544,
173120,
385914,
},
["Entardecer"] = {
148541,
148546,
232549,
},
["Tempestade de Cinzas"] = {
148542,
148545,
198928,
198929,
318418,
318420,
318605,
422142,
1254024,
1254054,
1254865,
},
["Pedra de Chuva"] = {
148547,
},
["Pedra de Nevasca"] = {
148548,
},
["Pedra de Cinzas"] = {
148549,
},
["Pedra do Entardecer"] = {
148550,
},
["Espírito Flamejade"] = {
148552,
},
["Forno Eterno"] = {
148553,
},
["Esporos Estranhos"] = {
148554,
},
["Golden Moss Effect 3"] = {
148555,
},
["Golden Moss Effect 2"] = {
148556,
},
["Golden Moss Effect"] = {
148557,
},
["Musgo Dourado"] = {
148558,
},
["Golden Moss Effect 4"] = {
148559,
},
["Grogue Espectral"] = {
148563,
148564,
148565,
},
["Remover Machado RP Saurfang"] = {
148566,
},
["Ajudante Pútrido do Inverno"] = {
148567,
},
["Impacto Retalhador"] = {
148572,
148575,
148576,
},
["Som de Pulsação"] = {
148574,
148591,
},
["Usando Controlador de Voador"] = {
148577,
},
["Queimadores"] = {
148579,
},
["_JKL Blink Trail Missile Test"] = {
148580,
},
["Ataque com Foguete"] = {
148581,
283905,
298427,
298754,
298763,
302234,
302235,
456725,
},
["Tempestade de Jade"] = {
148582,
148583,
},
["Mutação Falha"] = {
148587,
148589,
},
["Dispensar o Ajudante Pútrido do Inverno"] = {
148588,
},
["Enxame de Kovok [REPLACE]"] = {
148592,
},
["Going Undercover: Force Reaction"] = {
148593,
150454,
},
["Abrindo Caixote do Retalhador"] = {
148595,
},
["Aura de Dispensa da Tripulação da Craca"] = {
148596,
},
["Convocar Tripulação da Craca"] = {
148597,
},
["Enxame de Kovok"] = {
148598,
},
["Dispensar Tripulação da Craca"] = {
148599,
},
["Disfarce de Orc da Lua Negra"] = {
148600,
148601,
150455,
150456,
},
["Evocar Lobo do Caos"] = {
148602,
159125,
159138,
178707,
},
["Aura de Martelo"] = {
148603,
},
["Cavalgamos por vingança"] = {
148604,
},
["Esse Martelo"] = {
148606,
148802,
},
["Montar Retalhador"] = {
148607,
149284,
},
["Aquele Martelo"] = {
148609,
148800,
},
["O Martelo"] = {
148613,
148757,
148758,
148759,
290485,
290486,
290488,
290489,
},
["Entregar Relatório de Thurg"] = {
148614,
},
["Iniciar Introdução do Vale Corrompido"] = {
148615,
},
["Controlador Corpo a corpo"] = {
148617,
},
["Serpente das Nuvens do Gladiador Tirano"] = {
148618,
},
["Serpente das Nuvens do Gladiador Atroz"] = {
148619,
},
["Serpente das Nuvens do Gladiador Orgulhoso"] = {
148620,
},
["Fase da Animação do Vale Corrompido"] = {
148621,
},
["Retorno do Vale Corrompido à Fase Normal"] = {
148622,
},
["Núcleo Cauterizante"] = {
148623,
},
["Usar Núcleo"] = {
148624,
},
["Mushan Courogris Furioso"] = {
148626,
},
["Placa de Aviso"] = {
148627,
148628,
148629,
148630,
148631,
148632,
148633,
148634,
148635,
148636,
148637,
148638,
148639,
148640,
148641,
148642,
148643,
148644,
148645,
148646,
148647,
176430,
176431,
176432,
176433,
176434,
176435,
176436,
176437,
},
["Karabor Scene - Karabor Prep"] = {
148657,
},
["\"Que comece a caçada\" - Fala figurante anterior à missão"] = {
148658,
},
["Mensageiro da Lua Negra"] = {
148659,
},
["Pegar Martelos"] = {
148661,
},
["Aura de Segurar Martelo"] = {
148662,
148666,
148667,
148668,
148669,
148670,
148671,
148672,
148673,
},
["Summon Leifling Guardian (Jp3)"] = {
148665,
},
["Segurar Martelo Direita"] = {
148674,
148675,
},
["Jogar Martelos Fora"] = {
148679,
148680,
148682,
148689,
148690,
148691,
148711,
148712,
148713,
},
["Lanterna do Céu"] = {
148684,
},
["We Ride For Vengeance: Begin Intro - Timer"] = {
148686,
},
["We Ride For Vengeance: Begin Intro - Event"] = {
148687,
},
["Evocar Kuruna"] = {
148692,
148716,
},
["Flamering Moth Visual (DNT)"] = {
148693,
},
["Skywisp Moth Visual (DNT)"] = {
148694,
},
["Iron Horde Event: Summon Vorka"] = {
148695,
},
["Iron Horde Event: Summon Iron Horde 1"] = {
148696,
},
["Iron Horde Event: Summon Iron Horde 2"] = {
148697,
},
["Iron Horde Event: Summon Iron Horde 3"] = {
148698,
},
["Iron Horde Event: Summon Iron Horde 4"] = {
148699,
},
["Iron Horde Event: Forcecast Summon Vorka"] = {
148706,
},
["Kill Blackrock Iron Horde Forces: Task Launcher"] = {
148709,
},
["Destroy Iron Horde Banners: Task Launcher"] = {
148710,
},
["Fosso de Chamas"] = {
148718,
},
["Chamando atenção: Corrente da Guardiã de Cordana Vilcanto"] = {
148719,
},
["Evocar Mestre Cervejeiro Espectral"] = {
148732,
},
["Evocar Andarilho do Vento Espectral"] = {
148733,
},
["Evocar Tecelão da Névoa Espectral"] = {
148734,
},
["All is Revealed: Client-Side Scene Complete 02"] = {
148735,
},
["Have a Heart: Chain to Fernus - Left Hand"] = {
148737,
},
["Have a Heart: Chain to Fernus - Right Hand"] = {
148738,
},
["Criar Lavalliere"] = {
148740,
},
["A União Faz a Força"] = {
148741,
148750,
148795,
271546,
271547,
271548,
271550,
324872,
},
["Criar Raridade"] = {
148746,
},
["Ominous Portents: Play Scene"] = {
148754,
},
["Nuvem de Feromônios"] = {
148760,
148762,
},
["Complete \"Taking Back What's Ours\" Clean Up"] = {
148766,
},
["Abandon  \"Taking Back What's Ours\" Clean Up"] = {
148769,
},
["Ajudando Kuruna"] = {
148771,
},
["Planador Dourado"] = {
148773,
},
["Ping Kuruna - Journal 1"] = {
148782,
},
["Ping Kuruna - Journal 2"] = {
148783,
},
["Ping Kuruna - Journal 3"] = {
148784,
},
["Base da Torreta Mangual"] = {
148788,
},
["RAF da Área"] = {
148790,
},
["Culinária Encadeada"] = {
148791,
},
["Kill Credit: Enter Foreling Forest Kill Credit"] = {
148792,
},
["Serviço Encadeado"] = {
148793,
},
["Entrega Encadeada"] = {
148794,
},
["Dummy to Foreman/Kill Credit for \"A Light In the Dark\""] = {
148796,
},
["Trompa de Guerra"] = {
148797,
157965,
170909,
178385,
},
["Lava Explosiva"] = {
148798,
151579,
305143,
},
["Grilhões Profanos"] = {
148799,
326618,
},
["Orc Aggro Trigger"] = {
148801,
},
["Golpe Descontrolado"] = {
148805,
1251830,
1251893,
1251950,
},
["33% dos Pontos de Vida"] = {
148808,
},
["Contabilidade (Bônus da Cadeia)"] = {
148809,
},
["Temporizador Visual - 40"] = {
148811,
},
["Temporizador Visual - 12"] = {
148812,
},
["Temporizador Visual - 37,5"] = {
148813,
},
["Temporizador Visual - 50"] = {
148814,
},
["Vinculação Sombria"] = {
148816,
172181,
1246300,
},
["Correntes de Sombra"] = {
148820,
148821,
},
["Erro de Exibição do Item"] = {
148822,
},
["Penalidade (A comida estragou)"] = {
148830,
},
["Big Leap (Front)"] = {
148832,
},
["Shadowmoon Valley - Foreling Forest - Evil Phlox Switch dummy - Jp3"] = {
148833,
},
["Summon Evil  Leifling Guardian (Jp3)"] = {
148834,
},
["Penalidade"] = {
148835,
},
["Novas Lanças"] = {
148836,
},
["Pedra-da-lua"] = {
148843,
},
["Bebida do Festival de Chen"] = {
148846,
},
["Shadowmoon - Foreling Forest - Summon Captured Critter (Jp3)"] = {
148850,
},
["The Fel Crystals: Magical Barrier Visual"] = {
148851,
},
["Ner'zhul Event 1"] = {
148853,
},
["Estandarte da Caveira TEST"] = {
148854,
},
["Totem de Açoite Trovejante TEST"] = {
148856,
},
["Aparição Sombria"] = {
148859,
341263,
405746,
413231,
},
["Force Cast - Journal 1 Response"] = {
148863,
},
["Force Cast - Journal 2 Response"] = {
148864,
},
["Cosmetic - Chains (Base to Spell Right Hand)"] = {
148865,
},
["Force Cast - Journal 3 Response"] = {
148866,
},
["Cosmetic - Chains (Base to Spell Left Hand)"] = {
148867,
},
["Torreta Mangual Destruída"] = {
148881,
},
["Balde de Maçãs"] = {
148885,
148886,
302192,
},
["Tempestade Ácida"] = {
148888,
148889,
148890,
148891,
},
["Usando"] = {
148892,
407754,
457472,
},
["Fagulhas"] = {
148893,
219574,
284432,
322812,
1237894,
},
["Telescope Scene"] = {
148894,
},
["Visões Extravagantes"] = {
148897,
},
["Tenaz"] = {
148899,
474456,
},
["Tacapenedo"] = {
148900,
148902,
148929,
149061,
},
["Tresvario"] = {
148903,
},
["Boulderbolt Ride"] = {
148905,
},
["Poder Tóxico"] = {
148906,
1292200,
1298955,
},
["Marca da Salvação"] = {
148908,
},
["Item - Heals Proc Intellect"] = {
148909,
},
["Poder Acalentador"] = {
148911,
},
["The Fel Crystals: Southern Fel Crystal"] = {
148913,
},
["Salto Atrasado da Rejeição do Cano"] = {
148920,
},
["Controle de Mangual"] = {
148921,
},
["Launch Task: Free Karabor Citizens"] = {
148924,
},
["The Fel Crystals: Central Fel Crystal"] = {
148925,
},
["3 Cargas"] = {
148927,
},
["Boulderbolt Visual"] = {
148928,
},
["Shanna Death Visual"] = {
148930,
},
["Flag Finale Tracking Quest"] = {
148931,
},
["Sangue Potencializador"] = {
148938,
148940,
},
["Estilhaço de Mangual"] = {
148941,
},
["Shadowmoon Valley - Foreling Forest - Use Standing JP3"] = {
148946,
},
["5.4 Tradeskills - Cooking - Noodle Cart - Vendor Chef Apparel"] = {
148947,
},
["Clone Me! - No Weapons"] = {
148948,
149716,
},
["Proteção Vil"] = {
148951,
208775,
210762,
229336,
},
["Remove Leifling Guardian (Jp3)"] = {
148953,
},
["Beber Cerveja Pandarênica"] = {
148961,
305428,
},
["Porta Explode"] = {
148964,
},
["Tractor to Dest"] = {
148973,
},
["Elo Pútrido"] = {
148974,
149189,
},
["Imunidade ao Perigo"] = {
148975,
},
["Coragem"] = {
148980,
148982,
148983,
345743,
},
["Matriz Defensiva Carregada"] = {
148990,
},
["Fé"] = {
148991,
148992,
148994,
},
["Evocar Boneco de Distração Nordeste"] = {
148993,
},
["Beber Cerveja Amarga"] = {
148995,
},
["Beber Cerveja Malte do Trovão"] = {
148996,
},
["Beber Cerveja Ungá"] = {
148997,
},
["Goró do Macaco Louco"] = {
148999,
},
["Beber Goró do Macaco Louco"] = {
149000,
305441,
},
["Armadilha de Raízes Enredantes"] = {
149001,
},
["Esperança"] = {
149002,
149003,
149004,
183604,
183608,
1259994,
},
["Safe Passage: Summon Cordana Felsong in the Frostwind Dunes"] = {
149005,
},
["Beber Cerveja Explosiva"] = {
149006,
},
["Libertando Bicho"] = {
149007,
},
["Beber Cerveja Rocha Verde"] = {
149009,
},
["Launch Quest Captured Critters (JP3)"] = {
149010,
},
["Coragem Consumida"] = {
149011,
},
["Beber Cerveja Âmbar"] = {
149012,
},
["Salto do Detector de Perigo"] = {
149013,
},
["Medium Leap (Front)"] = {
149015,
},
["Fugindo do Perigo"] = {
149018,
149496,
},
["Evocar Companheiro Bicho"] = {
149019,
},
["X.A.P.A. de Dragão"] = {
149023,
},
["Beber Cerveja Fulgurante"] = {
149024,
},
["Corrupção Etérea"] = {
149027,
149031,
190049,
190341,
1289867,
},
["The Fel Crystals: Northern Fel Crystal"] = {
149029,
},
["Danger Detector Jump (in water)"] = {
149030,
},
["Esperança Consumida"] = {
149032,
},
["Fé Consumida"] = {
149033,
},
["Evocando o Coração de Fernus"] = {
149036,
149073,
},
["Chá de Pobá"] = {
149037,
},
["The Fel Crystals: Magical Barrier Explodes"] = {
149046,
},
["Launch Quest Collect Moonstones (JP3)"] = {
149048,
},
["General - Sacudir Câmera: Explosão Grande - Visto Apenas Pelo Lançador"] = {
149052,
},
["Marcador 1"] = {
149057,
},
["Falha no Tacapenedo"] = {
149058,
},
["Quest Launch: Kill Orcs"] = {
149063,
},
["Corrida Cancelada"] = {
149066,
},
["Shockwave Destruction Visual"] = {
149069,
},
["Ofensiva Shado-pan"] = {
149070,
},
["Marcador 2"] = {
149072,
},
["Decoração Festiva do Cerqueiro Pavio Preto"] = {
149077,
},
["Launch Quest: To The Last"] = {
149078,
},
["Transformação Demoníaca"] = {
149080,
149144,
156325,
156335,
156341,
176136,
199469,
215351,
215747,
216458,
216508,
216815,
216880,
216945,
216947,
217034,
217068,
217081,
},
["To Catch a Shadow: Gul'dan's Repulsor Field"] = {
149085,
},
["Visual Festivo da Laminosserra"] = {
149086,
},
["Criar Cristal de Sha"] = {
149087,
},
["Pisada de Ogro"] = {
149090,
149095,
},
["Visual Festivo da Mina Rastejante"] = {
149091,
},
["Investigando"] = {
149096,
164132,
167424,
167430,
167446,
167455,
167456,
167457,
181532,
183626,
243657,
244078,
253366,
256564,
283285,
286512,
293042,
293057,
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
352672,
356277,
370560,
372291,
372319,
383989,
384743,
384798,
403462,
403469,
406433,
410344,
411050,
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
1303236,
},
["Fale com Ligra"] = {
149103,
},
["Flag Tom Bone Apart Tracking"] = {
149109,
},
["Shadowmoon Valley - Foreling Forest - Friend talks about Squirrel- (JP3)"] = {
149111,
},
["Evocar Dragão Catapaulta"] = {
149115,
149129,
149247,
149248,
149259,
149260,
149263,
149264,
149269,
149270,
},
["Visão Profética"] = {
149119,
160941,
},
["To Catch a Shadow: Gul'dan's Repulsor Foot Drag"] = {
149120,
},
["Flag Intro Tracking - Tom Bone Apart"] = {
149122,
},
["To Catch a Shadow: Quest Complete - Play Scene"] = {
149124,
},
["To Catch a Shadow: Razuun Growth Effect"] = {
149126,
},
["Stopping Kil'jaeden: Bone Missile"] = {
149128,
},
["Cosmetic - Demonic Circle"] = {
149133,
},
["Guardião Yrel"] = {
149134,
163757,
177725,
},
["To Catch a Shadow: Razuun Growth Controller"] = {
149135,
},
["Shadow Rise Chain Victim: Fel Chain to Neck"] = {
149136,
},
["Remove Kuruna Area Aura"] = {
149137,
},
["Force Cast - Remove Kuruna Area Aura"] = {
149138,
},
["Hit Marker ( In Multiplayer, Charge it)"] = {
149139,
},
["Concluir Desafio"] = {
149141,
},
["Cosmetic - Demonic Circle (scale x2)"] = {
149145,
},
["Feixe Celestial"] = {
149149,
},
["Powerup Bunny onSpawn - Dash"] = {
149151,
},
["Não deixem nada para trás!"] = {
149152,
},
["Remove Powerup Bunny"] = {
149153,
},
["Criar Mina Rastejante"] = {
149154,
},
["Shadowmoon Join the Iron Horde: Play Scene"] = {
149155,
},
["Marcador 3"] = {
149158,
},
["Marcador 4"] = {
149159,
},
["Na Arena Celestial"] = {
149162,
},
["Evil  Leifling Guardian Adds (Jp3)"] = {
149165,
},
["Auto Launch - \"A Little Action On the Side\""] = {
149166,
},
["Ping Kuruna - \"A Little Action On the Side\" - Quest Accept"] = {
149167,
},
["Ping Kuruna - \"A Little Action On the Side\" - Objective 1"] = {
149168,
},
["Ping Kuruna - \"A Little Action On the Side\" - Objective 2"] = {
149169,
},
["Explosões e Incêndio"] = {
149171,
},
["Pegando Caveira"] = {
149173,
},
["Trombada Desconcertante"] = {
149174,
},
["Evocar Feitiço"] = {
149177,
},
["Concussão"] = {
149179,
1214893,
1310321,
},
["Grande Bota de Metal"] = {
149181,
},
["Ignorado por Curas Inteligentes"] = {
149182,
},
["Esmagador de Cabeça"] = {
149183,
},
["Chacoalhar Caveira"] = {
149184,
},
["Contusão"] = {
149185,
},
["Pancada Esmagadora de Ossos"] = {
149186,
},
["Powerup Bunny onSpawn - Jump"] = {
149193,
},
["Empate"] = {
149194,
271626,
271630,
},
["Escudo Impávido"] = {
149197,
149198,
149201,
149225,
},
["Catapaulta Fingir de Morto"] = {
149200,
},
["Trigger to Explosion Bunnies"] = {
149205,
},
["Iniciar Missão Multijogador"] = {
149208,
},
["[UNUSED]Talk with Cordana"] = {
149211,
},
["Trombada com Escudo Atroz"] = {
149212,
171539,
},
["Kill Credit - Destroy Cannon"] = {
149214,
},
["Garrosh Raid - Paragons - Amber Bomb - Spawn"] = {
149215,
},
["Force Cast - Trigger to Explosion Bunnies"] = {
149216,
},
["Explosão - Canhão"] = {
149217,
},
["Pede Ajuda"] = {
149218,
},
["Bolsa da Sabedoria Duradoura"] = {
149222,
},
["Bolsa Grande da Sabedoria Duradoura"] = {
149223,
},
["Cosmetic - Wearable Warsong Banner"] = {
149226,
},
["Cosmetic - Wearable Blackrock Banner"] = {
149227,
},
["Fora da fila"] = {
149234,
},
["Investida Sombria"] = {
149236,
149237,
149238,
149239,
149240,
160476,
160481,
160498,
},
["Evocar Lobo de Ga'nar"] = {
149244,
},
["Polimorfia: Esquilo"] = {
149246,
},
["GJC Dummy Effect 1"] = {
149251,
},
["Gavinhas de Plantíneo"] = {
149253,
},
["Destruidor de Bunker"] = {
149268,
},
["Sacrificado para Ordos"] = {
149274,
149275,
149624,
},
["Ácido Carmesim"] = {
149280,
},
["Rugido de Mascote (Zao)"] = {
149281,
149282,
},
["Evocar Korga"] = {
149286,
150153,
151716,
155269,
},
["Agente Flamejante"] = {
149287,
},
["Agarrar Machado"] = {
149288,
},
["Evocar Tenente Lobo do Gelo"] = {
149289,
150587,
},
["Impacto Rápido"] = {
149292,
},
["Powerup - Area Trigger - Generic - OnSpawn"] = {
149293,
},
["Powerup - Generic Effect"] = {
149294,
},
["Esmagador de Tanque"] = {
149295,
},
["Montar Retalhador Sequestrado"] = {
149299,
},
["Destruir Tanque Aranha"] = {
149300,
},
["Celestials Push Loot Nth time"] = {
149304,
},
["Cria Celestial"] = {
149307,
},
["Chute Congelante"] = {
149318,
},
["Ventos Celestiais"] = {
149322,
},
["Kairoz Quest Complete Spell"] = {
149323,
},
["Dummy Aggro"] = {
149329,
161026,
},
["Trigger Nearby Barrels"] = {
149331,
},
["Xale Coração Flamejante"] = {
149333,
},
["Coração Flamejante"] = {
149335,
149339,
},
["Espancamento"] = {
149341,
149834,
149835,
177102,
252635,
361932,
},
["Launch Task: Test Blackrock Creatures"] = {
149342,
},
["Kill Credit: Ogre King"] = {
149343,
},
["Launch Task: Under the Shadowmoon"] = {
149344,
},
["Tridente do Parlacórrego"] = {
149345,
},
["Chamado do Rio"] = {
149346,
},
["Garra de Neve"] = {
149349,
},
["Garras do Tigre Monte de Neve"] = {
149350,
},
["Corpo a Corpo"] = {
149356,
185657,
189012,
248229,
248230,
260421,
262046,
281388,
281389,
296348,
296477,
301622,
312600,
313008,
313009,
313011,
319903,
320580,
320591,
350163,
356309,
358214,
361294,
363720,
364678,
369543,
418991,
418992,
418993,
427989,
471485,
1226507,
1226508,
1226509,
1253873,
1253875,
1253877,
1258511,
1258512,
1259109,
1260755,
1261315,
1265509,
1278944,
1278950,
1282477,
1282478,
1282663,
1282664,
1311556,
1311572,
1317558,
},
["Camuflagem dos Senhor do Trovão"] = {
149358,
},
["Ping Ginni: Correct"] = {
149359,
},
["Grito de Vingança"] = {
149360,
149362,
},
["Visão dos Naarus"] = {
149361,
},
["Visão do Tempo Cena 1"] = {
149370,
},
["Visão do Tempo Cena 2"] = {
149371,
},
["Visão do Tempo Cena 3"] = {
149372,
},
["Visão do Tempo Cena 4"] = {
149373,
},
["Visão do Tempo Cena 5"] = {
149374,
},
["Visão do Tempo Cena 6"] = {
149375,
},
["Shadowmoon Valley - Foreling Forest - Chief Attack (Jp3)"] = {
149376,
},
["Kron'mar: Despawn Karg Rescued Actor"] = {
149377,
},
["Queima!!"] = {
149378,
},
["Siege Engineer Cosmetic Death Explosion [DO NOT TRANSLATE]"] = {
149388,
},
["Visual da Etapa do Desafio (Azul)"] = {
149390,
},
["Siege Engineer On Fire [DO NOT TRANSLATE]"] = {
149391,
},
["Ajuda"] = {
149392,
337326,
350208,
},
["Siege Engineer Burnt [DO NOT TRANSLATE]"] = {
149393,
},
["Flor de Frentídeo"] = {
149399,
149400,
149405,
151035,
},
["Pólen de Plantíneo"] = {
149404,
},
["Maldição do Mar"] = {
149406,
149408,
149409,
},
["Teleporte para o Salão de Y'Shaarj"] = {
149407,
},
["Powerup Visual - Dash"] = {
149414,
},
["Powerup Visual - Jump"] = {
149415,
},
["Visual da Etapa do Desafio (Vermelho)"] = {
149423,
},
["Gronn Preso"] = {
149424,
149497,
},
["Visual da Etapa do Desafio (Verde)"] = {
149429,
},
["Visual da Etapa do Desafio (Roxo)"] = {
149430,
},
["Trial Step Visual (Blue) - Summon Bunny"] = {
149433,
},
["Trial Step Visual (Green) - Summon Bunny"] = {
149437,
},
["Queimar Propaganda"] = {
149439,
},
["Soltar Gronn"] = {
149446,
},
["Trial Step Visual (Red) - Summon Bunny"] = {
149447,
},
["Trial Step Visual (Purple) - Summon Bunny"] = {
149448,
},
["Visual da Etapa do Desafio (Acampamento)"] = {
149450,
},
["Trial Step Visual (Camp) - Summon Bunny"] = {
149452,
},
["Nuvem Gélida"] = {
149453,
149454,
},
["Evocar Brazen"] = {
149461,
},
["Launch Task: Propaganda Tactics"] = {
149462,
},
["Devorando Criatura"] = {
149471,
},
["Arqueiro"] = {
149474,
149572,
272677,
},
["Purge of Grommar Scene - Orc Cluster Explosions"] = {
149478,
},
["Machado Redemoinho"] = {
149479,
},
["Evocar Boneco de Distração Noroeste"] = {
149480,
},
["Launch Speak to Thrall"] = {
149484,
},
["Kill Credit: Speak to Thrall"] = {
149486,
},
["Jump Forward (Flying)"] = {
149487,
},
["Apply Chat Bubble"] = {
149488,
},
["Provocar Criatura Próxima"] = {
149493,
},
["Pilotar Veículo"] = {
149494,
},
["Pancadão"] = {
149499,
149500,
173918,
223317,
1213641,
},
["Send Event: Boss Battle Intro"] = {
149504,
},
["Marcação"] = {
149505,
149506,
149507,
149508,
149509,
},
["Send Event: Thrall Speak"] = {
149510,
},
["Pó Explosivo Rocha Negra"] = {
149511,
},
["Marcado"] = {
149512,
156225,
189502,
197996,
227490,
227491,
227498,
227499,
227500,
229579,
229580,
229581,
229582,
229583,
245410,
251136,
252602,
276244,
299813,
400275,
1252138,
1252793,
},
["Out of Sight: Summon Vehicle"] = {
149514,
},
["Cancelar Telescópio"] = {
149515,
},
["Sabotar Canhão"] = {
149517,
263783,
},
["Evocar Boneco de Distração Norte"] = {
149522,
},
["AE - General Trigger 101"] = {
149527,
},
["Launch Purge of Grommar (3 Player)"] = {
149529,
},
["Kill Credit:Thunderlord Supplies"] = {
149530,
},
["Faction Override -> Foreling"] = {
149534,
},
["Mão Amiga"] = {
149539,
362148,
413237,
},
["Gruta dos Gronns"] = {
149540,
},
["Launch General Problems Quests"] = {
149542,
},
["Powerup Visual - Heal"] = {
149549,
},
["Launch Task: Kill Ogres"] = {
149550,
},
["Powerup Visual - Bubble"] = {
149551,
},
["Powerup Visual - Shield"] = {
149554,
},
["Big Leap (Front, Large)"] = {
149559,
},
["Investida com Lâmina"] = {
149561,
},
["Iniciar Desafio"] = {
149562,
},
["Teleporte para Docas"] = {
149563,
},
["Cancel Powerup Visual"] = {
149566,
},
["Hall of the Hunter - Initialize Aura"] = {
149568,
},
["Para a guarnição"] = {
149573,
150624,
},
["Dummy - Ping Ga'nar"] = {
149574,
},
["Temporizador Azul"] = {
149576,
},
["Start Trial, Marker 1 (blue)"] = {
149578,
},
["Temporizador Vermelho"] = {
149579,
},
["Temporizador Verde"] = {
149580,
},
["Temporizador Roxo"] = {
149581,
},
["Temporizador Final"] = {
149585,
},
["Tempo Total"] = {
149587,
},
["Encontrar Tiques Totais"] = {
149588,
},
["Start Trial, Marker 3 (red)"] = {
149589,
},
["Kill Credit: Enter Foreling Cave Kill Credit"] = {
149598,
},
["Pancada Esmagadora."] = {
149599,
372730,
382592,
382593,
},
["Shadowmoon Valley - Foreling Forest - Free Drainei event - (Jp3)"] = {
149604,
},
["Trigger Toss Frostwolf"] = {
149607,
149608,
},
["Agarrar Lobo do Gelo"] = {
149609,
149613,
},
["Lançar Lobo do Gelo"] = {
149610,
},
["Force Cast Jump Charge"] = {
149611,
149612,
},
["Shadowmoon Stalker - Defensive Leap"] = {
149614,
},
["Event - ao - Nagle area draw test - cube"] = {
149619,
},
["Event - ao - Nagle area draw test - sphere - CRASH"] = {
149622,
},
["Evocar Ligra"] = {
149623,
150152,
},
["Iron March Bombing Run Scene"] = {
149625,
},
["Mod Threat 40"] = {
149626,
150237,
},
["Mod Threat 60"] = {
149627,
},
["A fúria da matilha"] = {
149628,
},
["Start Trial, Marker 1 (blue), Long"] = {
149630,
},
["Rosnado Aterrorizante"] = {
149631,
},
["Kill Credit: Korga"] = {
149632,
},
["Reprovação ou Sucesso na Verificação do Desafio"] = {
149635,
},
["Limite de Tempo: 15"] = {
149637,
},
["Desafio Concluído"] = {
149638,
363360,
363361,
363362,
363363,
363364,
363365,
363367,
363368,
363369,
363370,
363371,
363372,
},
["Perder em Todos os Desafios"] = {
149639,
},
["Limite de Tempo: 12"] = {
149641,
},
["Pulso Firme"] = {
149643,
149651,
},
["Libertando Aklana"] = {
149644,
},
["Esmagamento com Pedregulho Rolante"] = {
149645,
149649,
150876,
},
["Dodg'em Area Trigger"] = {
149646,
},
["Evocar Pulso Firme"] = {
149647,
149652,
},
["Sino"] = {
149648,
},
["Limite de Tempo: 9"] = {
149650,
},
["Jump Forward - Land"] = {
149653,
},
["Investida de Elekk"] = {
149656,
149657,
151108,
151109,
152365,
152366,
1249130,
},
["Reprovado na Verificação do Desafio"] = {
149658,
},
["Cadáveres de Gorens"] = {
149659,
},
["Powerup - Area Trigger - Start Arch"] = {
149665,
},
["Marker - Start Race"] = {
149666,
},
["2 Cargas"] = {
149667,
},
["1 Carga"] = {
149675,
},
["Premência dos Naarus"] = {
149678,
},
["Premência dos Naarus UNUSED"] = {
149679,
},
["Poder dos Naarus"] = {
149680,
149681,
149683,
149686,
149687,
149688,
149689,
149691,
149692,
149693,
149694,
153591,
},
["Ver Seta do Arco de Início"] = {
149685,
},
["Arremetida de Elekk"] = {
149690,
},
["Libertar Orc Cativo"] = {
149697,
},
["Cosmetic - Chains (Breath to Chest)"] = {
149698,
},
["Benevolência de K'ara"] = {
149699,
},
["Benevolência dos Naarus"] = {
149703,
149705,
149707,
149736,
},
["Jump Forward - Pre-Land"] = {
149704,
},
["Big Leap (Front, Large) test"] = {
149710,
},
["Big Leap (Front) test"] = {
149711,
},
["Frostwolf Movement Ping"] = {
149712,
149715,
},
["Send General Trigger 2"] = {
149714,
149961,
150171,
150183,
},
["Kill Credit: Goren Wave 2"] = {
149718,
},
["Esmagamento Rocha Negra"] = {
149719,
149721,
},
["Powerup - Area Trigger - Marker"] = {
149720,
},
["Hit Marker Area Effect"] = {
149724,
},
["Onda de Choque Rocha Negra"] = {
149726,
149728,
149730,
149731,
},
["Comunicando-se com os Espíritos - Completado"] = {
149733,
},
["Sentar e Comer"] = {
149734,
},
["Kill Credit: Meet at Stairs"] = {
149735,
},
["Summon Phlox 001"] = {
149737,
},
["Charges Remaining: Abandon Quest"] = {
149739,
},
["Evocar Peloso "] = {
149740,
150162,
151535,
},
["Cavalgar Peloso "] = {
149741,
150176,
},
["Charges Remaining: Client-Side Fire Controller at Train A"] = {
149742,
},
["Coloca uma Bolsa Explosiva"] = {
149743,
151591,
},
["Trombada Rocha Negra"] = {
149744,
149745,
149749,
149752,
},
["Powerup - Area Trigger - Camp"] = {
149746,
},
["Summon Phlox 002"] = {
149747,
},
["Charges Remaining: Summon Scene - Train A Fires"] = {
149748,
},
["Summon Phlox 003"] = {
149751,
},
["Aura Very Tall - Yellow - State"] = {
149754,
151532,
245672,
},
["Evocar Conchita Pakita 001"] = {
149756,
},
["Brilho Gélido"] = {
149757,
},
["Charges Remaining: Summon Satchel Charge B"] = {
149758,
},
["Charges Remaining: Client Scene Train B"] = {
149759,
},
["Charges Remaining: Summon Scene - Train B Fires"] = {
149761,
},
["Force Cast General Trigger 1"] = {
149765,
},
["General Trigger 2 (Target Self and Summons)"] = {
149771,
},
["Force Cast Demon Creator General Trigger 2"] = {
149772,
},
["Barra de Caos"] = {
149780,
},
["Preencher o Caos"] = {
149782,
149808,
},
["Limite de Tempo: 8"] = {
149783,
},
["Limite de Tempo: 7"] = {
149784,
},
["Filling the Void: Kill Credit"] = {
149785,
},
["Avatar do Fogo"] = {
149786,
},
["Cãonhaquinho de Alterac"] = {
149787,
},
["Charges Remaining: Client-Side Fire Controller at Train B"] = {
149788,
},
["Charges Remaining: Summon Scene - Train C Fires"] = {
149789,
},
["Charges Remaining: Client Scene Train C"] = {
149790,
},
["Sinalizador de D'kaan"] = {
149791,
},
["Murquixote"] = {
149792,
},
["Cogumelo Estranho"] = {
149793,
150094,
150119,
150654,
150656,
150657,
233565,
459684,
},
["Nossa arma é maior: Torre Norte queimada"] = {
149794,
},
["Nossa arma é maior: Torre Sul queimada"] = {
149795,
},
["Metalworker's Strike: Quest Accept Spacer to Maraad 01"] = {
149796,
},
["Machado de Garloc"] = {
149797,
},
["Evocar Kara"] = {
149798,
},
["Teleporte para Karabor"] = {
149800,
165484,
},
["Hipogrifo Esmeralda"] = {
149801,
},
["Blackfathom Deeps - Entrance - Wounded (Cosmetic)"] = {
149802,
},
["Estrondo Rocha Negra"] = {
149803,
150075,
150079,
150080,
},
["Evocar Draka"] = {
149804,
149822,
154657,
154658,
172925,
325519,
326105,
350608,
357248,
},
["Gianstalker - Done"] = {
149806,
},
["Cancelar Barra de Caos"] = {
149807,
},
["Goblin do Tesouro"] = {
149810,
},
["Morte do Lavalisco"] = {
149815,
149816,
},
["Charges Remaining: Client Scene Train A"] = {
149817,
},
["Revivendo"] = {
149819,
203168,
229086,
250084,
280574,
302508,
307183,
307214,
310682,
376369,
376869,
386076,
386258,
386269,
386317,
1250009,
1250193,
},
["Terra Canalizando"] = {
149820,
},
["Corrida"] = {
149821,
369968,
377560,
381455,
381533,
381539,
381540,
401166,
406264,
406490,
407007,
407012,
407016,
409880,
413676,
414424,
414534,
414881,
414882,
415042,
415043,
415232,
417342,
417349,
418283,
420350,
420353,
426043,
426044,
432366,
},
["Evocar Drek'Thar"] = {
149823,
165179,
172904,
},
["Send General Trigger 10"] = {
149824,
152878,
},
["Trilo-planador"] = {
149825,
},
["Longe de Invulnerável: Machado de Garloc 02"] = {
149826,
},
["Limite de Tempo: 10"] = {
149829,
},
["Cura de Makar"] = {
149833,
},
["Imunidade a Mina Rastejante"] = {
149836,
},
["Ocultamento"] = {
149838,
},
["Gatilho de Emboscar"] = {
149840,
},
["Dor de Estômago"] = {
149851,
151547,
},
["Event - AO - Northshire Sprint Official"] = {
149853,
},
["Sem Fôlego"] = {
149854,
166227,
239775,
374425,
431958,
},
["Asas de Água"] = {
149855,
},
["Mordida Raivosa"] = {
149856,
},
["Asas de Água (Debaixo d'Água)"] = {
149857,
},
["Explosivos da Rocha Negra"] = {
149858,
},
["Trauma de Guerra"] = {
149861,
149865,
149866,
149868,
149869,
149875,
151718,
},
["Big Leap (Front, Large) Water Wings"] = {
149863,
},
["Draka and Drek'Thar are near - Clean Up"] = {
149872,
},
["Water Wings Jump Buildup UNUSED"] = {
149876,
},
["Aquecido"] = {
149880,
357823,
},
["Lâmina de Kroga"] = {
149882,
},
["Tempestade Imunda"] = {
149886,
149887,
149888,
152799,
231749,
231750,
231752,
231753,
},
["Event - AO - Elwynn Official"] = {
149889,
},
["Grilhão Derretido"] = {
149891,
151566,
},
["Bocarra da Morte"] = {
149893,
149894,
151182,
152456,
},
["Barreira de Proteção"] = {
149895,
152973,
152975,
309054,
309300,
},
["Mancha de Sangue sem Ossos"] = {
149899,
},
["Portal Temporal Atravessado"] = {
149901,
},
["Jump Forward - Land - Stun"] = {
149902,
},
["Launch Quest Clip King Pinguicula"] = {
149904,
},
["Start Trial, Marker 1 (red), Long"] = {
149905,
},
["Charges Remaining: PC Satchel Charge Controller"] = {
149906,
},
["Longe de Invulnerável: Lâmina de Kroga 02"] = {
149907,
150066,
},
["Peixe do Dia"] = {
149908,
149909,
149910,
149911,
232227,
302951,
302955,
302956,
},
["Send Event Spooky path sit down (Jp3)"] = {
149912,
},
["Fatia de Carne"] = {
149913,
},
["Abraçamento de Sombras"] = {
149914,
},
["Canção Arrasadora"] = {
149916,
194534,
263785,
},
["Limite de Tempo: 20"] = {
149917,
},
["Limite de Tempo: 25"] = {
149918,
},
["Limite de Tempo: 30"] = {
149919,
},
["Martelo de Rakish"] = {
149926,
},
["Yrel Has A Plan: Quest Accept Spacer to Maraad 01"] = {
149928,
},
["Evocar Ogros"] = {
149929,
149931,
149932,
149953,
149954,
149958,
149986,
149987,
150009,
150462,
},
["Vingança de Goc: Ver Aura das Dádivas de Goc"] = {
149930,
},
["Peste Devastadora"] = {
149933,
149934,
151923,
},
["Damage Absorber - Gives Speed Boost"] = {
149935,
},
["Dano Absorvido - Bônus de Aceleração"] = {
149940,
},
["Esmagamento Grosso"] = {
149941,
},
["Golpe do Carrasco"] = {
149943,
152550,
152592,
},
["Sopro de Loucura"] = {
149944,
},
["Racha-terra"] = {
149945,
149956,
149963,
150292,
150294,
150295,
150296,
150322,
150323,
150324,
150325,
150344,
162271,
162304,
162467,
162472,
162972,
163933,
170573,
382868,
382870,
384960,
385193,
385339,
388095,
392115,
395904,
1217562,
1217563,
1217584,
1217603,
1299145,
},
["Evocação Ritual"] = {
149946,
},
["Arma Venenosa"] = {
149947,
},
["Veneno Cavernoso"] = {
149949,
},
["Breu Devorador"] = {
149955,
},
["Racha-terra NE"] = {
149959,
},
["Martelo do Árbitro"] = {
149962,
154218,
157796,
157797,
},
["Evocar Draenei Sobrevivente"] = {
149966,
},
["Racha-terra NO"] = {
149968,
},
["Racha-terra SE"] = {
149969,
},
["Racha-terra SO"] = {
149970,
},
["Dummy 5.0 Talent B"] = {
149971,
},
["Dummy 5.0 Talent C"] = {
149972,
},
["Powerup - Area Trigger - Start Arch - DMF Multiplayer"] = {
149973,
},
["Marker - Start Race - DMF Multiplayer"] = {
149974,
},
["Provocar Esqueletos"] = {
149981,
1297413,
},
["Longe de Invulnerável: Martelo de Rakish 02"] = {
149985,
},
["Renovando Vida"] = {
149988,
},
["Contador de Escravos"] = {
149991,
},
["Start Trial, Marker 1 (blue), Multiplayer"] = {
149993,
},
["Kill Credit: Speak to Durotan"] = {
149995,
},
["Save Wolf Home: Draenor Chimaera Chains Left Hand to Left Head"] = {
149999,
},
["Vingança de Goc: Acordo de Groc"] = {
150000,
},
["Salva de Magma"] = {
150004,
150006,
150007,
150011,
150306,
167465,
409095,
},
["Cancel Timer Ticks"] = {
150008,
},
["Visão de Thrall"] = {
150012,
150109,
},
["Morte do Goblin do Tesouro"] = {
150013,
153317,
},
["Evocar Serviçal Fulgurante"] = {
150015,
150016,
150067,
},
["Pet Drain Targeting Dummy"] = {
150018,
},
["Powerup Visual - Super Jump"] = {
150021,
},
["Pancada de Escória"] = {
150023,
},
["Evocar Águas Restaurativas"] = {
150024,
},
["Estouro de Água"] = {
150025,
150027,
156663,
156674,
156680,
156682,
158068,
158072,
158073,
158074,
421383,
},
["Toga Ladra"] = {
150026,
},
["Transportado no Tempo"] = {
150028,
},
["Libertar Lobo Aprisionado"] = {
150029,
},
["Revirando Bolsos"] = {
150031,
150731,
},
["Chamas Fenecentes"] = {
150032,
150524,
160374,
358243,
471927,
471930,
472006,
472009,
472197,
473278,
1233381,
},
["Balançando a Cueca"] = {
150033,
},
["Cinzas Asfixiantes"] = {
150034,
428946,
},
["Absorção de Cura"] = {
150035,
412998,
},
["Impacto Térmico"] = {
150038,
150045,
152170,
},
["Ataque Corpo a Corpo"] = {
150039,
150042,
},
["Ataque do Lançador"] = {
150040,
150041,
},
["Free Our Brothers and Sisters: Cosmetic Chain to Wolf"] = {
150043,
},
["Evocar Ilusão"] = {
150046,
150057,
150058,
411499,
},
["Descontrole Vulcânico"] = {
150048,
150049,
150055,
},
["Descontrole Vulcânico NE"] = {
150050,
},
["Descontrole Vulcânico NO"] = {
150051,
},
["Descontrole Vulcânico SE"] = {
150052,
},
["Descontrole Vulcânico SO"] = {
150053,
},
["Evocar Guardião da Terra"] = {
150061,
},
["Evocar Guarda das Chamas"] = {
150062,
},
["Estado de Boleadeira"] = {
150064,
},
["Longe de Invulnerável: Machado de Garloc Pego"] = {
150065,
},
["Pego Trapaceando"] = {
150068,
},
["Deu Certo"] = {
150069,
},
["Filamento de Teia"] = {
150070,
150072,
150074,
214451,
1225339,
},
["Goc's Revenge: Summon Yrel at Quest Accept"] = {
150073,
},
["Arremessar Terra"] = {
150076,
},
["Arremessar Chama"] = {
150078,
},
["Fazer Poder Perto dos Veios Minerais"] = {
150081,
},
["Mordida Empesteada"] = {
150082,
},
["Dádiva do Veterano"] = {
150083,
},
["Controlando a Fúria"] = {
150086,
},
["Beam Bunny, Mineral Node"] = {
150087,
},
["Make Powerup Near Mineral Nodes, High Jump"] = {
150088,
},
["Permanent Feign Death (Drowned Anim Kit + Stun) (No Movement)"] = {
150090,
},
["Permanent Feign Death (Sleep Anim Kit + Stun) (No Movement)"] = {
150092,
257852,
},
["Longe de Invulnerável: Martelo de Rakish Pego"] = {
150093,
},
["Flag Tracking Quest - Barrier Destroyed"] = {
150095,
},
["Cosmetic - Stun (Permanent)  No swirl above head"] = {
150099,
},
["Powerup Visual - Rocket"] = {
150104,
},
["Launch Task: Kill Goren"] = {
150107,
},
["Vingança de Goc: Abandono de Missão"] = {
150112,
},
["Goc's Revenge: Maintain Summon Yrel at Quest Accept"] = {
150113,
},
["Cosmetic Pustule Scale"] = {
150115,
},
["Cosmetic Pustule"] = {
150116,
},
["Pústula Estourada"] = {
150118,
152229,
},
["Javali de Batalha"] = {
150130,
},
["Summon Phlox 002A"] = {
150131,
},
["Emote Work Axe"] = {
150135,
},
["Teia da Cuspidora"] = {
150138,
150139,
},
["Evocação de Arkeddon"] = {
150149,
150190,
},
["Cosmetic Web Creator"] = {
150154,
},
["Vingança de Goc: Goc Montado"] = {
150155,
},
["Generic - Dummy to Self and Summons"] = {
150156,
},
["Forjar Grilhão"] = {
150157,
},
["Evocar Gor'thogg"] = {
150158,
},
["Trombada com Escudo Corpo a corpo"] = {
150159,
},
["Evocar Cavaleiro Lobo do Gelo"] = {
150163,
150164,
150165,
},
["Goren Emerge"] = {
150166,
175911,
175912,
},
["Ping Morkra 01"] = {
150167,
},
["Charges Remaining: Client-Side Fire Controller at Train C"] = {
150168,
},
["Evocar Fúria Branca"] = {
150170,
153577,
},
["Cavalgar Fúria Branca"] = {
150173,
},
["Cavalgar Lobos"] = {
150175,
},
["Cavalgar Presagelo"] = {
150177,
},
["Drek'Thar, Cura-me!"] = {
150179,
},
["Fúria de Draka"] = {
150182,
339014,
339017,
339022,
},
["Beam to Target, green lightning"] = {
150186,
},
["Demente"] = {
150187,
160522,
},
["Smokebelcher Depot: Area Trigger Flavor - D'kaan to Maraad Spacer"] = {
150188,
},
["Send General Trigger 3"] = {
150191,
},
["Totem de Cristalfogo"] = {
150194,
150214,
150221,
153525,
153526,
},
["Golpe Erupção"] = {
150200,
275174,
},
["Shadowmoon Valley 6.0 - Gloomshade Grove - Summon phlox 001 aura (JP3)"] = {
150201,
},
["Purificação Maldição"] = {
150203,
},
["Reset Storming the Citadel"] = {
150206,
},
["Uivo Alfa"] = {
150207,
},
["Martelo"] = {
150208,
175798,
259728,
281796,
363352,
375560,
375562,
},
["Camera Shake - Huge"] = {
150209,
166769,
},
["Poder Interminável"] = {
150210,
151255,
},
["Random Threat"] = {
150211,
150212,
},
["Karabor Scene - Chronalis Crash"] = {
150213,
},
["Fragmentos Aquecidos"] = {
150215,
150217,
},
["Força Anormal"] = {
150220,
},
["Summon Borisari 001"] = {
150224,
},
["Esconder Arma"] = {
150225,
},
["Filho da Fúria"] = {
150226,
150305,
},
["Peste Bubônica"] = {
150229,
150230,
},
["Descarga de Cristalfogo"] = {
150231,
150235,
150246,
150263,
153553,
153554,
153555,
153556,
},
["Cosmetic Shadowform"] = {
150248,
},
["Desaparecimento de Vômito"] = {
150249,
},
["Launch Quest Gloomshade Game Hunter"] = {
150251,
},
["Shadowcaster Cosmetics"] = {
150252,
},
["Visão da Catapulta"] = {
150253,
150254,
150255,
},
["Air Defense Crystal Scene"] = {
150257,
},
["Gancho do Senhor do Trovão"] = {
150258,
},
["Save Wolf Home: Thunderlord Banner - Male Orc"] = {
150260,
},
["Smokebelcher Depot: Area Trigger Flavor - Maraad to Hansel Spacer"] = {
150266,
},
["Submergido em Gelo"] = {
150268,
},
["Posicionando Cristal Ressonante"] = {
150269,
},
["Air Defense Crystal Scene (Broken)"] = {
150270,
},
["Kill Credit: Speak to Ga'nar"] = {
150271,
},
["Ping Morkra 02"] = {
150272,
},
["Fogo de Cobertura: Céu Negro"] = {
150273,
160743,
160929,
},
["Turbina de Vento"] = {
150275,
},
["Save Wolf Home: Thunderlord Banner - Female Orc"] = {
150282,
},
["Atração do Raio Trator"] = {
150285,
},
["Salva Natural"] = {
150286,
},
["Raiz do Raio Trator"] = {
150287,
},
["Cordão de Cipó"] = {
150301,
150304,
150510,
150646,
150650,
150651,
167234,
},
["Atraso na Atração do Raio Trator"] = {
150303,
},
["Gronn Theft Autocannon: Summon Draka on Goc"] = {
150308,
},
["Goc's Revenge: Summon Yrel on Goc"] = {
150310,
},
["Goc's Revenge: Maintain Yrel Summons on Goc"] = {
150311,
},
["Goc's Revenge: Player Seat Spell"] = {
150312,
},
["Signo de Karabor"] = {
150317,
},
["Criar Signo de Karabor"] = {
150318,
},
["Cosmetic - Anthricyst-Style Fire (with Sound)"] = {
150321,
},
["Totem Solastilha"] = {
150326,
150329,
153528,
153530,
},
["Arremetida Disruptiva"] = {
150330,
150331,
150332,
},
["Encontrar Velocidade Máxima"] = {
150336,
},
["Total Speed, Land Internal"] = {
150337,
},
["Back To Bladespire Fortress: Unlearned Taxi from Wor'gol"] = {
150340,
},
["Follow The Tracks: Ogre Corpses Investigated"] = {
150342,
},
["Evocar Flaminídeo"] = {
150346,
},
["Velocidade Máxima em Terra"] = {
150347,
153705,
},
["Gerar Senhor da Guerra"] = {
150348,
},
["Erryl Run Back A"] = {
150349,
},
["Erryl Run Back B"] = {
150350,
},
["Feixe Solastilha"] = {
150351,
150352,
150353,
150354,
150356,
150357,
153547,
153548,
153549,
153550,
153551,
},
["OnDamage Proc Detector"] = {
150355,
},
["Yoraal Run Back A"] = {
150358,
},
["Yoraal Run Back B"] = {
150360,
},
["Taalo Run Back"] = {
150363,
},
["Giral Run Back"] = {
150364,
},
["Tão Rápido!"] = {
150369,
152297,
},
["Disparo Poderoso"] = {
150378,
150379,
150381,
150384,
264574,
273907,
},
["Sombra Coalescente"] = {
150383,
150385,
150386,
150388,
},
["Mácula Repulsiva"] = {
150387,
},
["Impacto de Pedra"] = {
150389,
150390,
},
["Golpe de Bile"] = {
150394,
215810,
},
["Ogre Barricade Death Event: Dust Explosion Effect"] = {
150395,
},
["Ogre Barricade Death Event: Dust Explosion Trigger"] = {
150396,
},
["Conspurcado"] = {
150397,
179711,
189030,
189031,
189032,
},
["Cosmetic Summon Splinterbone Skeleton"] = {
150398,
150412,
150413,
150802,
150803,
150804,
150805,
156375,
},
["Poça Derretida"] = {
150399,
150400,
150401,
306824,
403383,
403384,
427898,
427900,
449536,
1214039,
1214075,
},
["Blackrock Flamethrower Periodic"] = {
150402,
},
["Mira de Lança-chamas"] = {
150403,
},
["Determinação Louca"] = {
150404,
},
["Convocação da Liberdade"] = {
150406,
},
["Shadowmoon Valley 6.0 - Iron Horde - Taxi - (JP3)"] = {
150409,
},
["Choque Fogofrio"] = {
150410,
},
["Cosmetic - Combat Attack Unarmed (ignore target requirements, impact)"] = {
150411,
},
["Save Wolf Home: Throw Torch"] = {
150416,
},
["Blackrock Flamethrower Visual"] = {
150417,
},
["Limite de Tempo: 11"] = {
150420,
},
["Raio Ilusório"] = {
150421,
160375,
},
["Spineling Knockback 15 (Self)"] = {
150422,
},
["Limite de tempo: 99"] = {
150423,
},
["Suprimentos em Chamas"] = {
150426,
},
["Cosmetic - Combat Attack Slam (ignore target requirements, impact)"] = {
150427,
},
["Powerup Visual - Blink"] = {
150430,
},
["Propulsor"] = {
150432,
249716,
249725,
275264,
},
["Cosmetic - Combat Attack Slam (ignore target requirements, blood spurt impact)"] = {
150434,
},
["Cosmetic - Large Fire"] = {
150437,
},
["Lâmina Giratória"] = {
150438,
150442,
153114,
153123,
153125,
153130,
153131,
153132,
153535,
153536,
153537,
153538,
153544,
153582,
153583,
153584,
153585,
153586,
153587,
153588,
153589,
158190,
175627,
175629,
175638,
175643,
175644,
319689,
324041,
324049,
},
["Salva de Caos"] = {
150439,
150440,
150441,
150443,
170636,
170637,
170639,
183596,
183597,
183599,
183602,
183609,
185808,
185809,
185810,
},
["Fixar Lança-chamas"] = {
150444,
},
["[DND] Shadowy Ghost Visual (Light)"] = {
150445,
},
["Autodano 100%"] = {
150446,
},
["Investida Ilusória"] = {
150448,
150457,
150458,
},
["Evocar Lokra"] = {
150449,
150450,
},
["Cuspir Cadáver"] = {
150451,
150453,
},
["Plantar Explosivo"] = {
150459,
},
["Frenzied Strikes Cooldown Trigger"] = {
150460,
150461,
},
["Libertando Copter"] = {
150467,
},
["Flutuação do Poder"] = {
150468,
},
["Inundação de Lava"] = {
150476,
150478,
395200,
395214,
395216,
395274,
},
["Scouting Clues: Area Trigger Dummy to D'kaan"] = {
150477,
},
["Dente e Garra"] = {
150479,
},
["Salto Rastejante"] = {
150480,
150482,
150484,
},
["Carregamento do Marcador"] = {
150481,
},
["Marker Charge Up, Dash Internal"] = {
150491,
},
["Marker Charge Up, Dash"] = {
150492,
},
["Fade To Black (2 sec, Client Side)"] = {
150497,
153398,
154130,
},
["Em um Desafio, Multijogador"] = {
150501,
},
["Evocar Bomba de Thaelin 001"] = {
150503,
},
["Transição"] = {
150505,
153399,
252569,
1312091,
},
["Arrebentação"] = {
150507,
150509,
152500,
257882,
257883,
257884,
302157,
395167,
395168,
395169,
},
["[DND] Maxima Jets"] = {
150512,
},
["Queda de Foguete Vil"] = {
150515,
150523,
},
["Decolagem de Foguete Vil"] = {
150516,
},
["Evocar Cóptero Explosivo"] = {
150518,
},
["Beam to Target, green lightning, 2 seconds High impact"] = {
150519,
},
["Summon Green Lightning Bunny"] = {
150520,
},
["Laçar"] = {
150525,
150530,
},
["Evocar Bomba de Thaelin 002"] = {
150526,
},
["Summon Exploding Copter 002"] = {
150527,
},
["Energizar Aracnídeo"] = {
150528,
},
["Tailthrasher Basin: Maintain Summon Rangari D'kaan"] = {
150532,
},
["[DND] Maxima Armor"] = {
150535,
},
["Tailthrasher Basin: Summoned Rangari D'kaan's Guardian Aura"] = {
150538,
},
["Investigando Cadáveres de Ogros"] = {
150539,
},
["Remoldar"] = {
150540,
},
["Evocar Montaria Favorita Aleatória"] = {
150544,
},
["Poder Aleatório"] = {
150545,
},
["Pedra do Poder"] = {
150546,
},
["Powerup Visual - Random"] = {
150547,
},
["Singularidade Esmagadora"] = {
150548,
150549,
},
["Summon Powerup -  Dash"] = {
150552,
},
["Summon Voidwalker Stalker"] = {
150553,
},
["Pulso Restaurador"] = {
150554,
152745,
365616,
},
["Power Lobber Missile - Dash"] = {
150555,
},
["Taylor Text Trigger"] = {
150557,
},
["Estouro de Máxima"] = {
150558,
},
["Corda Lobo do Gelo"] = {
150560,
},
["Frostwolf Rope Aura"] = {
150561,
},
["Armadilha - Salto para Trás"] = {
150563,
},
["Powerup - Area Trigger - Generic TRAP"] = {
150564,
},
["Trap - Wander Cloud"] = {
150566,
},
["Investida em Linha Reta"] = {
150567,
},
["Powerup Visual - Wander Cloud"] = {
150571,
},
["Impulso de Salto"] = {
150574,
153625,
190741,
190743,
202928,
213059,
},
["Summon Powerup -  Wander Cloud - West"] = {
150576,
},
["Create Power Lobber: Wander Cloud"] = {
150577,
},
["Powerup Visual - Loot"] = {
150578,
},
["Saque Aleatório"] = {
150579,
},
["Create Power Lobber: Jump Back"] = {
150580,
},
["Pool of Visions: Play Scene"] = {
150581,
},
["Enraizar Poder"] = {
150583,
},
["Akama Run To Staging Area"] = {
150586,
},
["Guerreiro Javatusco"] = {
150591,
150592,
150593,
},
["Crushing Singularity Cosmetic Beam"] = {
150602,
},
["Trem"] = {
150605,
155926,
156632,
156635,
156650,
156651,
162455,
163868,
163870,
164263,
164265,
164266,
164319,
164320,
164342,
164343,
164550,
164551,
164553,
164620,
164689,
164690,
165231,
165232,
165233,
165234,
167632,
167633,
167634,
174643,
174806,
174807,
174809,
174810,
174812,
176080,
176081,
176082,
176083,
176865,
177416,
177417,
177420,
177421,
177424,
178189,
178215,
178231,
178232,
178255,
178260,
178261,
178264,
178265,
},
["Disparo de Arqueiros"] = {
150607,
150609,
},
["Cast Spell After Delay: Trap"] = {
150617,
},
["Vislumbre do Caos"] = {
150619,
},
["Forma Dracônica"] = {
150621,
150622,
152718,
},
["Powerup Visual - Back Jump"] = {
150623,
},
["Bênção dos Reis Poderosos"] = {
150629,
},
["Summon Burning Bunny Cannon"] = {
150632,
},
["Evocar Cavalgante"] = {
150633,
},
["Abraço do Leviatã"] = {
150634,
150638,
},
["Cosmetic Souls"] = {
150635,
150636,
},
["Evocar Amnennar"] = {
150637,
150882,
},
["Flora Anexada"] = {
150640,
},
["Teia de Cipó"] = {
150641,
150711,
150712,
},
["Rep da Aliança de Teron'gor"] = {
150647,
},
["Rasgo Femural"] = {
150648,
},
["Rep da Horda de Teron'gor"] = {
150649,
},
["Criar Câmera S.E.L.F.I.E. Mk I"] = {
150653,
},
["Estouro de Cipó"] = {
150655,
150658,
151849,
},
["Convocando o Deus Sombrio"] = {
150662,
},
["Solo Redimido"] = {
150663,
150664,
150665,
150666,
150853,
150865,
},
["Gargantuan Flora Test"] = {
150667,
},
["Pick Gargantuan Seat"] = {
150668,
},
["Get Gargantuan Flora Buff"] = {
150669,
},
["Siege Break Scene"] = {
150671,
},
["Olhando entre os Dedos"] = {
150675,
},
["Núcleo Derretido"] = {
150678,
159609,
205007,
378172,
378281,
378282,
378301,
378311,
},
["Caminhada Temporal"] = {
150683,
1244087,
},
["Evocar Diabretes Vis"] = {
150684,
150686,
150687,
230888,
230889,
230890,
232260,
},
["Sorte"] = {
150689,
1233389,
1233573,
1296680,
},
["Evocar Alucinação"] = {
150692,
},
["Lava Dilatada pelo Tempo"] = {
150698,
150699,
},
["Rolar Pedregulho"] = {
150701,
150758,
150760,
},
["Cometa Gelado"] = {
150703,
150704,
},
["Arco de Sombra"] = {
150706,
},
["Suprimentos"] = {
150708,
287421,
},
["Force Conclusion Scene"] = {
150713,
},
["Evocar Gnomo em Cóptero com Garra"] = {
150718,
},
["Asas do Tempo"] = {
150720,
},
["Velen Text Trigger"] = {
150721,
},
["Evocar Draenei em Cóptero"] = {
150723,
},
["Evocar Cóptero Bombardeiro Gnômico"] = {
150724,
},
["Evocar Canhão da Horda de Ferro Gnômico"] = {
150726,
},
["Evocar Bomba de Thaelin 003"] = {
150727,
},
["Summon Gnome Bomb Copter 001"] = {
150728,
},
["Evocar Cóptero de Thaelin 001"] = {
150729,
},
["Summon Gnome Bomb Copter 003"] = {
150730,
},
["Sifonar Chamas"] = {
150732,
},
["Chamas Liberadas"] = {
150734,
151575,
},
["Cristal de Descarga de Veneno"] = {
150735,
},
["Ping - Player is <= 10% Health"] = {
150742,
},
["Cristal da Tormenta das Marés"] = {
150744,
},
["Vinhas do Urzal"] = {
150748,
151510,
151783,
154047,
},
["Fragmento do Caos"] = {
150749,
150750,
151059,
151075,
151077,
151136,
151140,
151141,
151142,
151143,
151352,
174014,
174015,
250187,
250188,
250639,
250641,
251117,
251118,
254748,
254750,
299327,
299394,
299395,
299401,
1248973,
},
["Batida Selvagem"] = {
150753,
},
["Flung Powerup - Find Multiplayer Target"] = {
150754,
},
["Evocar Escória Instável"] = {
150755,
},
["Escravizar Escória"] = {
150756,
},
["Grito Feroz"] = {
150759,
204990,
223503,
},
["Magma Liberado"] = {
150761,
150766,
150767,
150824,
150825,
150827,
150828,
151194,
151195,
},
["Drenagem Ritual"] = {
150765,
154183,
},
["Tapa no Chão"] = {
150770,
150790,
150793,
150794,
361211,
},
["Flung Powerup Periodic"] = {
150772,
},
["Flung Powerup, Ping"] = {
150773,
},
["Elementos Entretecidos"] = {
150774,
},
["Reviver os Mineradores"] = {
150775,
150779,
150780,
150801,
},
["Portal do Caos 2"] = {
150782,
},
["Adam's - Test Channel"] = {
150788,
},
["Espírito Furiachama"] = {
150789,
150806,
},
["Armadilha de Corda"] = {
150792,
150809,
151818,
254942,
254949,
254950,
254951,
254954,
254955,
},
["Fogo Etéreo"] = {
150798,
},
["Mestre de Espadas Rocha Negra"] = {
150800,
},
["QA Test Spell -  [DNT]"] = {
150808,
},
["Efeito de Encolhimento"] = {
150810,
},
["Shrink - Counter"] = {
150812,
},
["Lançar Encolhimento"] = {
150814,
},
["Powerup Visual - Shrink"] = {
150815,
},
["Revolta dos Mineradores"] = {
150816,
},
["Evocar Cão de Guerra"] = {
150817,
},
["Dodg'em Boulder Vehicle Base"] = {
150819,
150821,
},
["Prisão do Caos"] = {
150820,
150829,
150888,
161835,
162093,
181098,
312110,
417212,
1232632,
1232633,
1247564,
},
["Summon Draenei on Copter 02"] = {
150831,
},
["Evocar Thaelin em Cóptero com Garra 02"] = {
150832,
},
["Shadowmoon Valley 6.0 - Iron Horde - Trigger Summon Scouts finale in the Iron Horde area (JP3)"] = {
150835,
},
["Dodg'em Boulder 01"] = {
150836,
},
["Summon Powerup -  Wander Cloud - East"] = {
150837,
},
["Summon Powerup -  Wander Cloud"] = {
150838,
},
["Dodg'em Boulder 02"] = {
150840,
},
["Dodg'em Boulder 03"] = {
150841,
},
["Dodg'em Boulder 04"] = {
150842,
},
["Summon Zipfizzle Taxi Home (Jp3)"] = {
150844,
},
["Meia Regeneração de Poder"] = {
150845,
},
["Fixar Arma Rúnica"] = {
150846,
},
["Salva de Flechas Envenenadas"] = {
150849,
},
["Subir Escada de Corda"] = {
150851,
234602,
},
["Summon Powerup - Jump Back"] = {
150856,
},
["Summon Powerup - Jump Back - East"] = {
150857,
},
["Summon Powerup - Jump Back - West"] = {
150858,
},
["Remove Powerup Visual"] = {
150860,
},
["Cavar"] = {
150861,
215331,
274327,
274523,
370349,
370383,
370385,
370386,
370387,
374632,
400143,
415469,
441635,
465469,
471001,
},
["Dodg'em Boulder Player Trigger"] = {
150862,
},
["Trap - Wander Cloud - Dest Area"] = {
150863,
},
["Corda Enrolada Usável"] = {
150866,
},
["Comer Cogumelo"] = {
150867,
174396,
},
["Evocar Cena"] = {
150870,
160226,
187468,
},
["Espaço Aéreo"] = {
150871,
150872,
},
["Segurar"] = {
150877,
},
["Amnennar Phylactery Cosmetics"] = {
150878,
},
["Fuzilaria"] = {
150881,
150884,
173273,
173300,
185281,
185282,
185284,
186274,
244625,
244626,
244627,
257257,
264953,
264984,
},
["Lançar Pedregulhos"] = {
150885,
336945,
336946,
336947,
456778,
},
["Trigger Devour Ogre"] = {
150890,
},
["Devorar Ogro"] = {
150891,
},
["Efeito Devorado"] = {
150892,
151330,
},
["Pegar Trabalhador Calafrio"] = {
150895,
},
["Mesa com Mapa da Aliança"] = {
150900,
},
["Fila para as Ilhas (Modo Normal)"] = {
150901,
268366,
},
["Matar Sectários"] = {
150902,
231822,
},
["Garrosh"] = {
150903,
},
["Feixe do Caos"] = {
150905,
153259,
156920,
169905,
245175,
250591,
287229,
302633,
304214,
304215,
304216,
311338,
311363,
311366,
312597,
413431,
431633,
443925,
1220961,
1220970,
1220984,
1224352,
1233108,
1233156,
1233157,
1233158,
1233173,
1233174,
1233204,
1233207,
1237252,
1242831,
1242832,
1266026,
1277826,
1284672,
1299686,
1300138,
1300156,
},
["Marcador Após o Contador"] = {
150906,
},
["Sacrifício Sombrio"] = {
150913,
195069,
},
["Spray de Ódio no Javali"] = {
150916,
150953,
},
["Sacrifício Sombrio Pairar"] = {
150919,
150922,
},
["Despedaçado"] = {
150924,
165180,
},
["Powerup - Area Trigger - Generic TRAP - Tripwire"] = {
150925,
},
["Espinhos de Cristal"] = {
150927,
150963,
},
["Power Lobber Missile - Tripwire"] = {
150929,
},
["Raio de Cristal de Mellosita"] = {
150960,
150976,
150977,
150978,
150979,
151050,
151053,
151054,
151536,
151537,
151724,
151725,
},
["Ataque do Javali"] = {
150967,
150968,
},
["Cancel Carrying Aura"] = {
150980,
},
["Devour Player"] = {
150984,
},
["10º Aniversário do WoW"] = {
150986,
},
["Random Loot - Wheel of Fortune USE WHEN THERE'S MORE LOOT"] = {
150987,
},
["Random Powerup - Picked up Visual - Dash"] = {
150988,
},
["Digerindo"] = {
150989,
312814,
},
["Grito de Batalha Javatusco"] = {
150990,
},
["Random Powerup - Picked up Visual - Blink"] = {
150991,
},
["Random Powerup - Picked up Visual - Jump"] = {
150992,
},
["Random Powerup - Picked up Visual - Heal"] = {
150993,
},
["Random Powerup - Picked up Visual - Shield"] = {
150994,
},
["Random Powerup - Picked up Visual - Shrink"] = {
150995,
},
["Salto Potente"] = {
150996,
151002,
151067,
167069,
167070,
},
["Rasgo do Caos"] = {
151004,
151005,
151013,
244621,
244667,
245086,
245592,
251478,
254620,
293931,
305142,
310832,
317588,
430696,
430828,
447187,
447202,
447205,
450594,
451407,
472696,
472726,
472759,
472852,
472856,
472859,
472861,
472863,
472866,
1244621,
1245638,
1245646,
1248133,
1248171,
1248424,
1248430,
1265823,
1270906,
1281549,
1281550,
1281551,
},
["Área de Alimentação"] = {
151007,
151190,
},
["Giro Retalhador"] = {
151008,
},
["Random Powerup - Picked up Visual - Wander Cloud"] = {
151009,
},
["Random Powerup - Picked up Visual - Back Jump"] = {
151011,
},
["Batida Potente"] = {
151012,
151014,
151015,
168083,
183791,
195172,
253523,
257336,
277648,
296748,
360244,
365870,
365907,
391491,
404472,
407011,
407733,
412117,
434252,
1214754,
1331716,
},
["Powerup Rotating Effect - DashJumpShield"] = {
151017,
},
["Slain Hero Cosmetic (Dead)"] = {
151020,
},
["Powerup - Area Trigger - Generic - Load Data"] = {
151025,
},
["Powerup Rotating Effect - BlinkRocketJump"] = {
151031,
},
["Gronn de Ferro"] = {
151032,
154136,
},
["Powerup - Area Trigger - Generic TRAP - Tripwire Zap Visual"] = {
151034,
},
["Adam's - Test Chain Cast"] = {
151036,
},
["Bolsa de Saque"] = {
151037,
307073,
},
["Summon Powerup - Tripwire Stake - E"] = {
151042,
},
["Summon Powerup - Tripwire Stake - W"] = {
151043,
},
["Adam's - Test Chain Cast - Dummy Spell"] = {
151046,
},
["Mod Scale 70-130%"] = {
151051,
},
["Random Loot - Base Visual"] = {
151055,
},
["Força Ritual"] = {
151056,
},
["Kill Credit: Portal Destroyed"] = {
151057,
151544,
151727,
},
["Orbe Flamejante"] = {
151058,
194461,
226754,
226755,
232632,
232635,
232770,
232771,
232772,
239253,
239254,
239256,
244856,
250723,
250746,
250754,
250760,
429936,
},
["Estouro de Lava (Mão Esquerda)"] = {
151060,
},
["Carcaça Fresca"] = {
151064,
151121,
},
["Borrifo de Fogo"] = {
151066,
},
["Chegada de Rakosh"] = {
151069,
},
["Troféu de Ossos"] = {
151073,
151078,
},
["Salve Auchenai: Feitiço de Interação"] = {
151074,
},
["Inverter Gravidade"] = {
151076,
},
["Fusão do Caos"] = {
151081,
},
["Colar do Amor Proibido"] = {
151084,
},
["Talismãs Vinculadores"] = {
151085,
},
["Pulso do Caos"] = {
151086,
151254,
152964,
242980,
244418,
244419,
244420,
257972,
257973,
257974,
257976,
257977,
450960,
1238879,
1238881,
1281373,
1281374,
},
["Evocar Poça Vil"] = {
151089,
151095,
151096,
151177,
151178,
151179,
},
["Evocar Aberração Cristalina"] = {
151090,
},
["Evocar Estilhaço Cristalino"] = {
151091,
},
["Estilhaço Cristalino"] = {
151093,
220445,
220523,
391302,
},
["Abraço Constritor"] = {
151094,
151097,
151133,
151146,
152226,
152227,
152243,
},
["Fearguard Aura"] = {
151099,
},
["Escalar a Corrente"] = {
151102,
},
["Assustado"] = {
151104,
169790,
221147,
},
["Aberração Cristalina"] = {
151105,
},
["Acariciar Passando Confiança"] = {
151106,
},
["Cavalgar Elekk"] = {
151111,
},
["Feixe Vil"] = {
151113,
157019,
180122,
182375,
182413,
182415,
182679,
187554,
189952,
194781,
194783,
194810,
194811,
197848,
198303,
198305,
198306,
198307,
198806,
205368,
205370,
205383,
205391,
213901,
219084,
221090,
221105,
221106,
229243,
229244,
229248,
244472,
249995,
418476,
418477,
418480,
1215871,
1215872,
1215961,
1215985,
1218187,
1218195,
1218996,
},
["Evocar Elekk"] = {
151115,
},
["Criar"] = {
151120,
273381,
273382,
395769,
445276,
462835,
464961,
464963,
1250967,
1251644,
1323439,
},
["Cancel Timers - turn in lasso"] = {
151123,
},
["Fragmentos de Terra"] = {
151124,
},
["Fragmento de Terra"] = {
151125,
151135,
151139,
412373,
412377,
412379,
},
["Quebrar Barricada"] = {
151126,
151147,
151148,
},
["Atualizar Gatilhos de Área de Poder Próximos"] = {
151129,
},
["Esmagamento de Elevador"] = {
151130,
},
["Conjuração de Chamas"] = {
151131,
1293448,
1296446,
},
["Pronto para o Combate"] = {
151132,
210418,
272184,
},
["Counter Aura Removed - ping powerup"] = {
151138,
},
["Cancel Flames"] = {
151145,
},
["Direcionar Poder"] = {
151150,
},
["Disparo Quebra-parede"] = {
151155,
151244,
151256,
152014,
164206,
},
["Chamado da Escuridão"] = {
151157,
151159,
151161,
151172,
253917,
253921,
1282005,
1282009,
1282010,
},
["Drive Powerup - Dismount"] = {
151158,
},
["Forragem de Ciclone"] = {
151162,
},
["Cyclone Stalker Area Trigger 2"] = {
151167,
},
["Evocar Imagem do Grão-mestre Vorpil"] = {
151168,
151296,
},
["Cyclone Stalker Area Trigger 1"] = {
151169,
},
["Saqueando"] = {
151171,
171161,
175673,
179185,
181399,
203719,
427300,
1282123,
},
["Chamas Aterrorizantes"] = {
151173,
151578,
},
["Cuspir Pedra de Moela"] = {
151180,
},
["Evocar Sangrevil Instável"] = {
151183,
151184,
151185,
},
["Feitiço Ardiloso"] = {
151186,
},
["Resina Demoníaca"] = {
151188,
},
["Parede de Luzes"] = {
151189,
},
["Colocar Totem Ciclone"] = {
151192,
},
["Estouro de Ogro"] = {
151201,
},
["Cosmetic - Green Cat Mark State (5.00)"] = {
151205,
},
["Refluxo de Magma"] = {
151207,
151208,
151209,
},
["Shadowmoon Scene - Orc Cluster Explosions"] = {
151212,
},
["Sucos Gástricos"] = {
151215,
},
["Elo Partido"] = {
151218,
},
["Perfurar Alma"] = {
151220,
},
["Espírito do Javatusco"] = {
151223,
151225,
151233,
},
["Crystal Assignments Scene"] = {
151234,
},
["Summon Exploding Copter 003"] = {
151235,
},
["Roltal - Evocar visual"] = {
151236,
164535,
},
["Evocar Rommul"] = {
151237,
},
["Evocar Xistochispa"] = {
151238,
},
["Morte de Gorr'thogh"] = {
151243,
},
["Gotas do Caos"] = {
151248,
151249,
151250,
151251,
151252,
151280,
151281,
151282,
179194,
},
["Carregando Trabalhador Calafrio"] = {
151262,
},
["Bile Tóxica"] = {
151267,
151268,
151269,
272167,
466808,
},
["Coletar Máscara"] = {
151271,
152249,
},
["Repulsão da Roda da Dor"] = {
151272,
},
["Peçonha"] = {
151275,
231509,
255023,
391428,
},
["See Dead Laughing Skull Sparkles"] = {
151276,
},
["Satchel Charges: Summon Thaelin Darkanvil"] = {
151277,
},
["Trigger Spells"] = {
151279,
},
["Explodir Suprimentos"] = {
151287,
},
["Amputação"] = {
151290,
153386,
},
["Evocar Lorgosh (Atual Durotan)"] = {
151291,
151292,
},
["Coletar Bolsa Explosiva"] = {
151295,
},
["Satchel Charges: Throw Satchel to Thaelin"] = {
151297,
},
["Soltar Anzol"] = {
151298,
},
["Chain Vehicle Exit Teleport"] = {
151299,
},
["Cuspe Derretido"] = {
151300,
151301,
402989,
402992,
402994,
404721,
407023,
411119,
411417,
411692,
411693,
411695,
411697,
},
["Satchel Charges: Thaelin Satchel Controller"] = {
151302,
},
["Rasgando o Caos"] = {
151303,
151304,
151305,
151306,
},
["Mensagem Repulsiva"] = {
151308,
},
["Bravura dos Lobo do Gelo"] = {
151310,
},
["Machado Espiritual"] = {
151312,
151323,
},
["Bocarra do Terror"] = {
151314,
151315,
},
["Satchel Charges: 1 Satchel"] = {
151316,
},
["Satchel Charges: 2 Satchels"] = {
151317,
},
["Satchel Charges: 3 Satchels"] = {
151318,
},
["Satchel Charges: 4 Satchels"] = {
151319,
},
["Satchel Charges: 5 Satchels"] = {
151320,
},
["Satchel Charges: 6 Satchels"] = {
151321,
},
["Limbflayer Credit"] = {
151324,
151909,
},
["Mente Negra"] = {
151326,
},
["Cancel Dark Mind"] = {
151328,
},
["Sugar Magia"] = {
151329,
},
["Gorgrond - Rock Forest - Spineling - Area Trigger Knockback (JP3)"] = {
151331,
},
["O Esfolador de Membros ficou ainda mais louco"] = {
151333,
},
["Nuke Laughing Skull Scene"] = {
151338,
},
["Gatilho da Área de Teste da Bomba de Fumaça"] = {
151339,
},
["Teste da Bomba de Fumaça"] = {
151340,
},
["Estouro da Forja"] = {
151342,
151344,
151373,
151395,
151492,
151495,
151497,
151498,
},
["Medir o Pulso"] = {
151343,
196421,
244630,
287942,
},
["Kill Credit: Laughing Skull Survivors"] = {
151345,
},
["Powerup Visual - Fork"] = {
151348,
},
["Powerup Visual - Fork - Beams"] = {
151351,
},
["Evocar Lorgosh"] = {
151354,
151714,
},
["Evocar Gol'kosh"] = {
151355,
151356,
151374,
151556,
151557,
151715,
},
["Vortex: Lord Magmathar On Death"] = {
151360,
},
["Powerup Visual - Fork - Beams Periodic Launch"] = {
151365,
},
["Jump to Powerup (Get Target) - Fork, Long"] = {
151366,
},
["Camuflagem de Totem"] = {
151379,
},
["Conversation Trigger to Liadrin"] = {
151382,
151383,
},
["Furia Sangrenta"] = {
151388,
},
["Jump to Powerup (Get Target) - Fork, Long, Widest"] = {
151394,
},
["The Big Cannon: Big Cannon Button Pushed 02"] = {
151402,
},
["Salto de Cara"] = {
151417,
151418,
151458,
151474,
151476,
},
["Evocar Fumaça Primeva"] = {
151420,
},
["Evocar Oleomental Primevo"] = {
151422,
},
["Evocar Rocha Negra Primevo"] = {
151423,
},
["Cancel Vehicle"] = {
151426,
},
["Jump Forward (Flying) - Powerup"] = {
151428,
},
["Thaelin Forjanegra"] = {
151430,
},
["Kill Credit - Camp 001"] = {
151433,
},
["Chamas Atiçadas"] = {
151451,
151452,
151455,
151457,
},
["The Big Cannon: Cosmetic Cannon Fire"] = {
151453,
},
["Powerup Rotating Effect -JumpForkWander"] = {
151460,
},
["Teia Abrasadora"] = {
151461,
},
["Teia Sorrateira"] = {
151471,
},
["Tanks: Cosmetic Cannon Fire"] = {
151477,
},
["Kill Credit - Gorgrond - Spineling Spires - Burning Effect House 002 (JP3)"] = {
151479,
},
["Rompendo"] = {
151482,
179882,
187068,
189435,
},
["Morcego Parado"] = {
151485,
151500,
},
["Conclusion Scene"] = {
151486,
},
["Evocar Saltadora Teia Mortal Corrompida"] = {
151488,
},
["Reação de Velen"] = {
151494,
151496,
},
["Cortina de fogo"] = {
151501,
152208,
},
["Summon Jagahari (Jp3)"] = {
151504,
},
["Scouting Clues: Quest Accept Dummy to D'kaan"] = {
151508,
},
["Evocar Discípulo do Trovão Furioso"] = {
151515,
},
["Ovo Vazio"] = {
151516,
456505,
},
["Evocar Saltadora Teia Mortal"] = {
151518,
},
["Área de Fogo Indômito"] = {
151523,
152185,
152187,
152349,
},
["Parede Sônica"] = {
151525,
},
["Queima Controlada"] = {
151530,
205033,
280450,
421971,
421972,
421973,
422091,
424719,
},
["The Big Cannon: Big Cannon Button Pushed 01"] = {
151533,
},
["Comando Cristalino"] = {
151534,
152035,
152090,
},
["Altar of Blood (Cosmetic)"] = {
151538,
},
["Cristal do Inferno Derretido"] = {
151539,
},
["Cosmetic Scale"] = {
151540,
},
["Repulsão da Barreira"] = {
151546,
},
["Totem Cristalino"] = {
151549,
151554,
151555,
},
["Evocar Rokk"] = {
151550,
},
["Dominar Escravo"] = {
151553,
},
["Tormenta das Marés"] = {
151560,
151562,
151564,
},
["Descarga de Veneno"] = {
151565,
151569,
151570,
151571,
151573,
151574,
151576,
1241301,
1241302,
},
["Cast Spell After Delay: Fork"] = {
151567,
},
["Before We Can Leave: War Machine Fire 01"] = {
151568,
},
["Destruir Barreira"] = {
151572,
},
["Vínculo Elemental"] = {
151580,
151583,
151604,
151605,
151606,
286963,
374379,
374380,
399242,
406159,
411172,
411494,
},
["Campo de Supressão"] = {
151581,
151582,
151638,
161306,
161328,
161330,
161331,
161345,
161358,
162588,
162595,
246677,
246685,
246688,
248529,
249081,
347359,
353448,
363740,
1232539,
1257747,
1269283,
1269286,
1282950,
1298991,
},
["Evocar Refugiado de Telmor"] = {
151585,
},
["Conversation Trigger to Maladaar"] = {
151586,
151587,
},
["What the Draenei Found: Effects"] = {
151589,
},
["Turn Creature into Monster/Hostile"] = {
151590,
},
["Before We Can Leave: Explosive Timer"] = {
151592,
},
["Fraco"] = {
151593,
160149,
},
["Conversation Trigger to Stormreaver Captive"] = {
151594,
151631,
151633,
151662,
},
["Conversation Trigger to Player"] = {
151595,
151596,
151632,
151634,
151635,
151663,
151664,
},
["No NPC Damage Below 45-90%"] = {
151597,
},
["Before We Can Leave: Satchel Charge Explosion"] = {
151599,
},
["Before We Can Leave: Iron War Machine Explosion"] = {
151600,
},
["Criador de Ping"] = {
151603,
},
["Cosmetic Death"] = {
151607,
351625,
355194,
356795,
},
["Quer Guiar"] = {
151612,
},
["Impacto de Ferro"] = {
151621,
151628,
151692,
},
["Pilar de Chamas"] = {
151623,
151626,
164546,
},
["Miúdos Carnudos"] = {
151629,
151689,
151690,
},
["Miúdos Carnosos"] = {
151636,
},
["Remove Quest Invis 11"] = {
151642,
},
["Frostfire Ridge Intro Graveyard Aura"] = {
151645,
},
["Evocar Saqueador do Trovão Furioso"] = {
151653,
},
["Frostfire Intro - Client-Side Flavor"] = {
151654,
},
["Kill Credit - Gorgrond - Spineling Spires - Burning Effect House 003 (JP3)"] = {
151655,
},
["Fogo de Cobertura: Céu Ainda Mais Negro"] = {
151659,
},
["Céu Ainda Mais Negro"] = {
151661,
151694,
},
["Mãos na Cintura"] = {
151665,
},
["Kill Credit - Gorgrond - Spineling Spires - Jagahari the Protector Quest - Kill Credit (JP3)"] = {
151671,
},
["3 Explosivos"] = {
151674,
},
["2 Explosivos"] = {
151677,
},
["1 Explosivo"] = {
151678,
},
["Amassar Armadura"] = {
151685,
227985,
},
["Carneiro"] = {
151686,
183922,
212981,
256228,
275568,
279800,
},
["Evocar Lobos do Gelo"] = {
151688,
},
["Scouting Clues: Quest Accept"] = {
151695,
},
["Follow The Tracks: Quest Accept"] = {
151696,
},
["Evocar Igrimar"] = {
151713,
},
["Kill Credit - Gorgrond - Spineling Spires - Muddy Waters Quest - Kill Credit (JP3)"] = {
151717,
},
["Arco de Lava"] = {
151720,
},
["Fogo na Máquina de Guerra"] = {
151721,
},
["Conversation Area Trigger"] = {
151723,
},
["Evocar Evocar Tenentes Lobo do Gelo"] = {
151728,
},
["Fogo Aniquilador"] = {
151730,
},
["Com cascos de batalha!"] = {
151733,
},
["Explosão de Gás"] = {
151735,
},
["Jagahari entrou para o grupo"] = {
151736,
},
["Gás Acumulado"] = {
151738,
},
["Evocar Concentração de Feitiço"] = {
151739,
},
["Alcance da Corrente"] = {
151740,
},
["Summon Frost Wolf Taxi"] = {
151741,
151743,
154276,
154277,
162072,
},
["Correntes Agarrantes"] = {
151749,
},
["Engrenagens"] = {
151753,
155375,
},
["Telmor: Summon Nitrin Guardian"] = {
151754,
},
["Telmor: Maintain Summon - Nitrin Guardian"] = {
151759,
},
["Abrasamento Rocha Negra"] = {
151760,
151762,
151773,
},
["Arremesso de Rocha Ôgrico"] = {
151768,
151770,
},
["Rocha Negra Carregada"] = {
151769,
},
["Evocar Rocha Negra Carregada"] = {
151771,
},
["Mortar Rocket TEST"] = {
151772,
},
["Send General Trigger 30"] = {
151776,
},
["Force Cast Threat List"] = {
151777,
151779,
151781,
},
["Send General Trigger 31"] = {
151778,
151780,
},
["Proteção Purificadora"] = {
151782,
151784,
151785,
},
["Tempestade de Corrente"] = {
151786,
151799,
},
["Send General Trigger 99"] = {
151787,
152398,
155117,
},
["Bênção de Aku'mai"] = {
151792,
},
["Jagahari Responds: Quest accepted Bully Beatdown (JP3)"] = {
151793,
},
["Jagahari Responds: Objective Completed- Spikey Shield (JP3)"] = {
151798,
},
["Monstruosidade"] = {
151801,
152273,
},
["Telmor: Summon Blood Golem Guardian"] = {
151802,
},
["Telmor: Maintain Summon - Blood Golem Guardian"] = {
151803,
},
["Launch Task: Kill Stormreavers"] = {
151805,
},
["Puxada de Corrente"] = {
151806,
316057,
316059,
325882,
},
["Incinerando Cadáver"] = {
151807,
},
["Bomba Congelada"] = {
151810,
152190,
152267,
},
["Medium Leap (Front, Short)"] = {
151812,
},
["Chuva Perfurante"] = {
151813,
151814,
151815,
152884,
424969,
424972,
425001,
},
["Salto com Puxada"] = {
151817,
},
["Queda Lenta Pós-salto"] = {
151819,
},
["Remove Aura"] = {
151821,
},
["Evocar Espíritos Draeneicos"] = {
151823,
151825,
},
["Martelo de Chamas"] = {
151827,
151830,
151846,
151873,
151882,
},
["Almas Vinculadas"] = {
151831,
284291,
288802,
288804,
288839,
288841,
1295909,
1295910,
1295911,
},
["Martelo de Chama"] = {
151832,
151833,
151834,
151850,
},
["Estouro do Urzal"] = {
151838,
},
["Boss Emote: Total Time"] = {
151841,
},
["Adam's Hunter's Mark Aura"] = {
151845,
},
["Jagahari Responds: Objective Completed- Spikey Club (JP3)"] = {
151851,
},
["Jagahari Responds: Objective Completed- Jagahari's Charm (JP3)"] = {
151853,
},
["Buzina Detectora de Perigo"] = {
151855,
},
["Golpe com Puxada"] = {
151856,
},
["Catapultas e Fenoceronte"] = {
151857,
},
["Vínculo Ardente"] = {
151859,
151867,
154961,
162308,
214873,
},
["Linha de Pescar"] = {
151865,
166855,
175303,
247830,
437883,
},
["Fire Line - I'm New"] = {
151866,
},
["Geomancer Visual"] = {
151868,
},
["Espreitador"] = {
151869,
200258,
},
["Vai, vai, vai"] = {
151874,
213818,
},
["Estender Gatilho"] = {
151876,
},
["Resposta à Morte da Grande Planta"] = {
151877,
},
["Nuke Laughing Skull Credit"] = {
151883,
},
["Metamorfosear Poder: Genérico"] = {
151885,
},
["Teleporte: Minas de Escória do Malho Sangrento"] = {
151895,
169762,
},
["Demonstração de Domínio"] = {
151896,
220580,
},
["Dispensar Lacaios"] = {
151901,
},
["Ver Bolhas de Conversa do Exilado"] = {
151902,
},
["Poço de Brasas Incandescentes"] = {
151907,
},
["Rolamento Flamejante"] = {
151911,
151922,
151981,
151982,
151983,
},
["Drive Powerup - Autotarget"] = {
151912,
},
["Visual de Detonar"] = {
151919,
},
["Cavalgar Lobo do Gelo"] = {
151920,
},
["Durotan Cosmetic Prevention Aura"] = {
151921,
},
["Consequências de Detonar"] = {
151926,
},
["Escória Flamejante"] = {
151927,
151946,
151956,
152913,
152918,
152938,
152939,
153227,
163726,
163744,
},
["Limo Asqueroso"] = {
151928,
151929,
},
["Search for Kaz Clean-Up"] = {
151930,
},
["Refeição Preparada"] = {
151931,
},
["Focus on Player"] = {
151932,
151938,
},
["Controle de Escolta do Esfolador de Membros"] = {
151933,
151939,
},
["Carregando Carne"] = {
151936,
1253620,
},
["Go go go Charged Visual 2"] = {
151940,
},
["Go go go Charged Visual"] = {
151941,
},
["Shadowmoon Gronn Warning Sound"] = {
151948,
},
["Shadowmoon Gronn Warning Aura"] = {
151950,
},
["Shadowmoon Gronn Threat"] = {
151951,
},
["Shadowmoon Gronn Threat Aura"] = {
151952,
},
["Cristalomancia"] = {
151955,
151958,
},
["Arrasto de Ogro"] = {
151959,
},
["Raiva do Feitor"] = {
151965,
},
["What the Draenei Found: Summon Outro"] = {
151967,
},
["Chegar ao Acampamento dos Exilados"] = {
151969,
},
["Olho de Mordresh"] = {
151970,
},
["Shadowmoon Scene - Looming Army"] = {
151972,
},
["Chegando a Onze"] = {
151973,
151974,
151975,
151976,
},
["Gancho da Corrente"] = {
151990,
151991,
152000,
152024,
156173,
156174,
156175,
},
["Espinhos de Escória"] = {
151992,
},
["Veneno Supurante"] = {
151998,
151999,
},
["Charges Remaining: Summon Satchel Charge C"] = {
152002,
},
["Espinhos de Obsidiana"] = {
152015,
152037,
152065,
152066,
},
["Efeito da Lama"] = {
152017,
},
["Suprimentos do Malho Sangrento"] = {
152022,
152034,
152036,
},
["Conhaque de Alterac Quente"] = {
152028,
},
["Forbidden Knowledge: Complete"] = {
152053,
},
["Kura's Vengeance: Complete"] = {
152054,
},
["O expurgo do Véu Shadar: Completo"] = {
152055,
},
["Carregar Orcs"] = {
152056,
159541,
},
["Powerup Visual - Loot - Wander Cloud"] = {
152059,
},
["Orbes Sombrios (Spawn Spell)"] = {
152064,
170643,
},
["What the Draenei Found: Complete"] = {
152068,
},
["Ping Iskar 1"] = {
152070,
},
["Boleadeira Elétrica"] = {
152073,
152089,
},
["Ping Iskar 0"] = {
152074,
},
["Powerup Visual - Loot - Jump Back"] = {
152075,
},
["Barum and Melani Escape: Summon Barum"] = {
152076,
},
["Chamas Potencializadas"] = {
152091,
152092,
},
["Armadilha de Enraizamento Atirada"] = {
152093,
},
["Olhar Congelante"] = {
152094,
152095,
152096,
},
["Evocar Filhote da Prole Gélida"] = {
152097,
152098,
152099,
152102,
},
["Acabei de atirar Nuvens Vagantes."] = {
152100,
},
["Cuspe Acidífero"] = {
152101,
152133,
347273,
},
["Evocar Veneno de Aku'mai"] = {
152103,
152104,
152105,
152106,
},
["Grimório de Supremacia"] = {
152107,
},
["Bombardeio Incendiário"] = {
152113,
472839,
472844,
472845,
472846,
472847,
},
["Clareza de Vontade"] = {
152118,
},
["Marcador da Centelha"] = {
152125,
},
["Guincho"] = {
152132,
230379,
251719,
256526,
270722,
370225,
397216,
397726,
},
["Throne Room Secondary Condition Aura"] = {
152134,
},
["Throne Room Backup Ogre Aura"] = {
152135,
},
["Optional Boss Killed Cosmetic"] = {
152137,
},
["Play Cyclone Scene"] = {
152138,
},
["Fire of Aku'mai Visual"] = {
152140,
},
["Fire of Aku'mai Smoke Visual"] = {
152141,
},
["Vision of Aku'mai Cosmetic"] = {
152142,
},
["Lava Caster Visual"] = {
152148,
},
["What the Draenei Found: Summon Darktalon A"] = {
152149,
},
["Descarga Venenosa"] = {
152152,
256522,
298543,
298544,
298545,
314329,
340279,
340280,
340281,
340283,
340285,
340286,
},
["Adaga Flutuante"] = {
152153,
},
["Powerup Visual - Drive"] = {
152155,
},
["Summon and Drive Powerup -  Jump Back"] = {
152156,
},
["Quer Guiar - Autossobrecarga"] = {
152157,
},
["Ritual das Sombras"] = {
152158,
160603,
425172,
435471,
1238244,
},
["What the Draenei Found: Summon Darktalon B"] = {
152159,
},
["Nuvem de Bile"] = {
152160,
152161,
152163,
},
["Drive Powerup, me, auto-charge"] = {
152162,
},
["Cosmetic - Orc Male Carrying Iron Horde Crate 01"] = {
152167,
180808,
180809,
},
["Morto Flutuante"] = {
152171,
160467,
178094,
},
["Cristais Defensores"] = {
152172,
153162,
},
["Soco Giratório do Dragão"] = {
152175,
158221,
196742,
451767,
},
["Chute Kiln"] = {
152177,
},
["Fogo Kiln"] = {
152178,
},
["Gorgrond Clefthoof: Chain to Left Tusk"] = {
152181,
},
["Gorgrond Clefthoof: Chain to Right Tusk"] = {
152182,
},
["Spawn Dead and On Fire"] = {
152186,
167968,
},
["Wrought Iron Havoc: Black Powder Keg - Explosion"] = {
152197,
},
["Gazebosplosion Aura"] = {
152199,
160468,
},
["Karabor Aftermath Aura"] = {
152205,
},
["Raigoso entrou para o grupo"] = {
152206,
},
["Kill Credit - Gorgrond - Stray Animal -  Rooter the Ravenous Quest - Kill Credit (JP3)"] = {
152207,
},
["Trepadeira Constritiva"] = {
152210,
152218,
152224,
152231,
152232,
152233,
152287,
},
["Guarda-costas"] = {
152212,
152213,
188738,
211945,
212145,
213871,
216090,
217849,
218154,
218603,
219995,
220125,
220212,
220814,
221496,
221625,
221713,
222070,
222080,
222365,
222820,
222827,
222842,
222964,
229258,
231701,
},
["Meleca de Murloc"] = {
152214,
152215,
152303,
},
["Floreio de Fogo"] = {
152216,
417772,
426524,
427506,
427507,
},
["Summon Rooter (Jp3)"] = {
152219,
},
["Euforia"] = {
152222,
331937,
338838,
},
["Wrought Iron Havoc: Iron Horde Crate - Open"] = {
152228,
},
["Colheita de Cristal"] = {
152230,
152345,
152346,
},
["Hidratação Curativa"] = {
152241,
152242,
},
["Adaptação"] = {
152244,
195756,
195845,
195885,
195895,
214027,
234756,
235757,
264702,
273890,
273933,
274072,
274073,
274075,
274076,
274079,
336135,
336136,
336145,
336146,
},
["Rajada de Metralha"] = {
152247,
152248,
158695,
158696,
},
["Disparo de Espinho"] = {
152251,
},
["Clean Up Throne Room Auras"] = {
152260,
},
["Selos Potencializados"] = {
152263,
172319,
},
["Cancelar Escalar a Corrente"] = {
152264,
},
["Soco Agulha"] = {
152265,
},
["Murro Perfurante"] = {
152266,
},
["Configuração"] = {
152271,
361996,
},
["Placa da Etapa do Desafio (Verde)"] = {
152272,
},
["Estado da Placa da Etapa do Desafio"] = {
152274,
},
["Cancel Secondary Phase Aura"] = {
152275,
},
["Controle de Raiva"] = {
152278,
},
["Sopro de Sindragosa"] = {
152279,
155166,
155168,
174552,
175546,
175796,
303753,
1226969,
1231316,
1234304,
1249658,
},
["Golpe com Cipó"] = {
152282,
},
["Evocar Garranegra A"] = {
152285,
},
["Evocar Garranegra B"] = {
152286,
},
["Esfacelar"] = {
152289,
152322,
152323,
},
["Estouro de Cinzas"] = {
152298,
152299,
377415,
},
["Murloc Esmagado"] = {
152300,
},
["Ritual de Sacrifício"] = {
152308,
156708,
162584,
265387,
279966,
279968,
279972,
279974,
1259785,
1259786,
1259789,
1259794,
1265767,
1270245,
1306962,
1306965,
},
["Sombra Púrpura"] = {
152311,
},
["Area Trigger - Baby Centipede"] = {
152321,
},
["Sabotar Máquina de Guerra"] = {
152324,
155930,
},
["Get the Ogre: Summon Cosmetic Slavemaster Ok'mok"] = {
152326,
},
["Investida Esfacelante"] = {
152329,
152334,
},
["Get the Ogre: Chain to Demon Master"] = {
152330,
},
["Get the Ogre: Captured"] = {
152332,
},
["Get the Ogre: Vehicle Chain Bunny Force Cast"] = {
152337,
},
["Gorgrond - Giant Cauldron - Pick Up Centipede (JP3)"] = {
152340,
},
["Get the Ogre: Wrist Manacles"] = {
152342,
},
["Out of Bounds (6.0 BlizzCon Horde Leash)"] = {
152344,
},
["Voo da Fênix"] = {
152348,
342474,
},
["Fogo Médio"] = {
152352,
159946,
},
["Machadada Cortante"] = {
152354,
},
["Granada de Fragmentação"] = {
152358,
152359,
},
["Rajada de Lanças"] = {
152362,
152363,
331718,
331721,
393432,
463193,
},
["Summon Y'kish (Jp3)"] = {
152367,
},
["Barragem do Obliterador"] = {
152368,
152371,
152372,
152409,
},
["Investida do Obliterador"] = {
152373,
},
["Kill Credit - Gorgrond - Giant Cauldronl -  Live Centipede Quest - Kill Credit (JP3)"] = {
152377,
},
["Out of Bounds (6.0 BlizzCon Alliance Leash)"] = {
152381,
},
["Armadura do Obliterador"] = {
152387,
},
["Shadowy Ghost Visual (Purple)"] = {
152388,
250609,
278810,
284675,
295711,
},
["Raiva Incontrolável"] = {
152393,
152400,
152413,
152415,
152416,
443598,
},
["Sharptusk Lake: Maintain Summon - Illona Guardian"] = {
152399,
},
["Talador Farm: Summon Illona Guardian"] = {
152401,
},
["Summon Swiftshadow Attack (Jp3)"] = {
152403,
},
["Send General Trigger 40"] = {
152408,
},
["Aura, Large Blue"] = {
152410,
},
["Aura, Large Green"] = {
152411,
},
["Aura, Large Red"] = {
152412,
},
["Beemote"] = {
152419,
152420,
},
["Iceberg Saculejante de Bipsi"] = {
152421,
},
["Rafting Visual (Ice)"] = {
152422,
},
["Send General Trigger 41"] = {
152424,
},
["Preencher Barra de Progresso"] = {
152435,
152465,
},
["Evocar Horda de Ferro"] = {
152436,
152450,
152454,
152459,
154642,
156695,
164467,
164472,
},
["Forcecast Summon Iron Horde Wave 1"] = {
152437,
},
["Cancel Progress Bar"] = {
152438,
},
["Bastion Rise: Nuke Client-Side Scene"] = {
152444,
},
["Bastion Rise: Client-Side Fire Scene Controller"] = {
152445,
},
["Cratera de Martelo"] = {
152446,
152449,
152458,
152472,
},
["Visão Obscurecida"] = {
152447,
152448,
152452,
173640,
268283,
},
["Forcecast Summon Iron Horde Wave 2"] = {
152451,
},
["Luz Curativa"] = {
152453,
196809,
196817,
198930,
198931,
276724,
430981,
1224761,
},
["Forcecast Summon Iron Horde Wave 3"] = {
152455,
},
["Forcecast Summon Iron Horde Boss Wave"] = {
152460,
},
["Smagg Morre por Último"] = {
152463,
},
["Send General Trigger 42"] = {
152464,
},
["Tuning Machine"] = {
152466,
},
["Bastion Rise: Fires Scene"] = {
152467,
},
["Summon Visual Bunny"] = {
152473,
},
["Forcecast Summon Visual Bunny"] = {
152474,
},
["Provação Furiachama"] = {
152475,
152604,
152664,
178626,
178627,
},
["Visual Bunny"] = {
152477,
152482,
},
["Eliminar Bloqueios Próximos"] = {
152479,
},
["Big Lightning Visual"] = {
152483,
},
["Final do Relâmpago"] = {
152485,
},
["Clear Elekk Lake Visual Bunny"] = {
152487,
},
["Forcecast Clear Elekk Lake Visual Bunny"] = {
152488,
},
["Derramar Óleo"] = {
152490,
459666,
459669,
459671,
459674,
459678,
468545,
},
["Cosmetic - Smoke Transform"] = {
152491,
},
["Bolsa de Explosivos"] = {
152496,
152497,
152507,
},
["Resposta ao Ataque de Pássaro ao Líder do Bando"] = {
152501,
},
["Cannot Move Aura"] = {
152503,
},
["Powerup - Area Trigger - Checkpoint - OnSpawn"] = {
152504,
},
["Cannot Mine Aura"] = {
152505,
},
["Powerup Visual - Checkpoint"] = {
152506,
},
["Powerup - Generic Effect - no zap"] = {
152509,
},
["Troféu do Caçador de Gronn"] = {
152510,
152512,
152513,
152514,
},
["Retirada"] = {
152511,
193761,
202535,
268752,
312622,
394034,
423199,
},
["Pólvora Negra"] = {
152520,
216230,
319175,
319178,
319190,
1269565,
1269634,
},
["Cosmetic - Autoattack Override - 1H Melee Attack"] = {
152522,
},
["Cosmetic - 1H Melee Attack Mainhand"] = {
152523,
},
["Cosmetic - 1H Melee Attack Offhand"] = {
152524,
},
["Suprimentos Queimados"] = {
152525,
},
["Acampamento Incendiado"] = {
152527,
},
["Retirada Possível Ping"] = {
152529,
},
["Bater Cabeça"] = {
152530,
},
["Riscar Fósforo"] = {
152536,
152537,
152596,
},
["Panela de Óleo"] = {
152541,
152546,
},
["Update Player Phase/Auras"] = {
152542,
221842,
387852,
1228505,
},
["Check Point Invis, Blue"] = {
152543,
},
["Check Point Invis, Green"] = {
152544,
},
["Check Point Invis, Red"] = {
152545,
},
["Check Point Invis, Purple"] = {
152547,
},
["Check Point Invis, End"] = {
152549,
},
["Summon Skreek on Red (Y'kish Owl)"] = {
152551,
},
["Pés Cobertos de Óleo"] = {
152553,
},
["Y'kish Responds: Greatscar Intro- (JP3)"] = {
152554,
},
["Ritual das Sombras 2"] = {
152557,
},
["Energia do Buraco Negro"] = {
152558,
152588,
},
["Fogo de Barricada"] = {
152559,
},
["Tracking Quest Complete - Greatscar Intro"] = {
152565,
},
["Preocupações de Refugiado"] = {
152567,
152595,
},
["Marcio's Test Aura [DNL]"] = {
152570,
},
["Procurar Defensor de Karabor"] = {
152572,
},
["Comando para Matar: Escornar"] = {
152575,
},
["Atualização de Movimentação"] = {
152576,
},
["Magmolatus Morre por Último"] = {
152582,
},
["Escorregar e Cair"] = {
152583,
},
["Tempo"] = {
152585,
},
["Esmagar Cinzelinha"] = {
152586,
},
["Pisar Fundo"] = {
152597,
152720,
296817,
298626,
298651,
299057,
299060,
299164,
299261,
},
["Comando para Matar: Atropelo"] = {
152602,
},
["Sopro Derretido"] = {
152613,
152614,
152615,
},
["Exibir Histórico da Corrida"] = {
152616,
},
["Get the Ogre: Chain to Rangari D'kaan"] = {
152638,
},
["Comando para Matar: Rasante"] = {
152640,
},
["Alerta do Lavrador"] = {
152641,
},
["Plantar Atacantes"] = {
152646,
},
["Cosmetic - Kick"] = {
152648,
},
["Bicho Enjaulado"] = {
152651,
152653,
},
["Self Destruction: Play Scene"] = {
152652,
},
["Self Destruction: Thaelin's Cower - QZ-S 1 Aura Vision Rq'd"] = {
152655,
},
["Escudo de Arma de Fogo"] = {
152656,
},
["Dorogg Encounter Secondary Condition Aura"] = {
152659,
},
["Impacto de Escudo"] = {
152660,
152716,
312872,
},
["Armas da Horda de Ferro"] = {
152666,
152675,
},
["Evocar Fenoceronte"] = {
152667,
},
["Golpe Amplo com Presas"] = {
152668,
152669,
152670,
},
["Cancel Dorogg Encounter Secondary Condition Aura"] = {
152671,
},
["Self Destruction: Client-Side Fire Scene Controller"] = {
152673,
},
["Iniciar Volta"] = {
152676,
},
["Chute Destruidor de Escudo"] = {
152677,
},
["Arrebentar Poste de Cerca"] = {
152678,
},
["Tapa na Cara"] = {
152679,
},
["Acorrentar Gronn"] = {
152680,
},
["X Tracker"] = {
152681,
},
["Y Tracker"] = {
152682,
},
["Runa das Sombras 1"] = {
152684,
170037,
},
["Runa das Sombras 2"] = {
152691,
170036,
},
["Saltar para Segurança"] = {
152692,
},
["Runa das Sombras 3"] = {
152695,
170038,
},
["Self Destruction: Prototype Fires Scene"] = {
152699,
},
["Estado de Banimento Negro Roxo"] = {
152704,
},
["Wooden Explosion (Smaller)"] = {
152705,
161458,
},
["Libertar o Gronn"] = {
152706,
},
["Sob ataque"] = {
152714,
},
["Sabotar Equipamento de Gronn"] = {
152715,
},
["Summon Red Saberon Servent Snip Scene (Jp3)"] = {
152719,
},
["Summon Saberon Holding Red 000 (Jp3)"] = {
152721,
},
["Summon Saberon Holding Red 001 (Jp3)"] = {
152722,
},
["Summon Saberon Holding Red 002 (Jp3)"] = {
152723,
},
["Golpe Lacerante"] = {
152724,
1288485,
1288486,
},
["Saltar para Poder"] = {
152725,
},
["Evocar Oleador de Ferro"] = {
152729,
},
["Forcecast Summon Iron Oiler"] = {
152730,
},
["Ride Vehicle (Pacify)"] = {
152731,
},
["Caos Magnético"] = {
152732,
152736,
152737,
152743,
152752,
},
["Kill Cultists Transform"] = {
152733,
152738,
},
["Dummy Spell - Y'kish responds to Greatscar Final Fight"] = {
152734,
},
["Sacrifice: Completion Spell"] = {
152739,
},
["Free Yrel: Unarmored 01"] = {
152740,
},
["Pulso Gélido"] = {
152746,
153173,
194909,
195750,
},
["Investida de Ferro"] = {
152747,
152754,
152766,
152798,
152912,
153011,
254162,
254163,
254164,
},
["Montaria Vinculada"] = {
152751,
152936,
152957,
},
["Powerup Visual - Pitstop - Powermonger Basic"] = {
152756,
},
["Peão Armadurado"] = {
152758,
},
["Espasmos de Morte"] = {
152759,
180224,
180225,
180820,
182381,
182382,
207655,
207656,
229026,
229028,
229029,
229030,
229031,
249148,
249149,
272796,
278659,
278941,
1232221,
},
["Powerup - Area Trigger - Pitstop - OnSpawn"] = {
152760,
},
["[UNUSED]Fog of War Machines: Quest Complete/Abandon"] = {
152761,
},
["DESATIVADO"] = {
152762,
177394,
},
["Powerup Visual - Pitstop - Rocketeer Basic"] = {
152763,
},
["Powerup Visual - Pitstop - Wanderluster Standard"] = {
152764,
},
["Mod Scale 135-150%"] = {
152765,
},
["Forma Fantasmal de Foi'maul"] = {
152767,
},
["Hora de Matar a Fome"] = {
152774,
179382,
181936,
181938,
181939,
181940,
181941,
181942,
185199,
185200,
212364,
212373,
212375,
213143,
214275,
214305,
214311,
327027,
327039,
327085,
327086,
327089,
360903,
360904,
360905,
360908,
372803,
1228451,
1228468,
1228470,
1228471,
},
["Brilha Brilha Ogrinho"] = {
152775,
},
["Gronnada"] = {
152777,
152778,
},
["Saudação"] = {
152779,
152780,
152892,
307890,
377006,
454618,
454620,
454649,
466501,
},
["Aspecto do Guardião"] = {
152782,
},
["Evocar Talbuque"] = {
152783,
},
["Escalar Gronn"] = {
152784,
},
["Evocar Cavalgante Gronn"] = {
152788,
},
["Mod Scale 65-80%"] = {
152790,
},
["Sobrepujado"] = {
152791,
314630,
429099,
445836,
451896,
1227181,
1240101,
1266468,
},
["Roubar Gronn"] = {
152793,
},
["Send Event"] = {
152795,
152802,
152810,
152924,
152926,
152928,
154141,
154156,
154364,
154366,
154388,
154404,
154704,
154707,
154710,
154770,
156794,
156808,
156809,
156812,
156813,
156873,
156929,
157046,
157499,
157500,
157565,
160023,
160831,
161046,
161047,
161051,
161054,
161055,
161058,
161490,
161491,
161492,
180497,
181030,
181109,
181110,
181111,
181898,
182386,
182394,
182396,
182397,
182402,
182403,
182553,
182555,
183177,
183178,
183184,
183186,
183380,
183382,
183387,
183388,
183714,
183716,
184208,
186395,
187046,
189678,
191345,
191356,
196066,
196399,
196825,
196826,
196886,
196887,
197120,
197337,
197338,
197339,
197340,
197519,
199316,
199326,
199605,
199632,
199757,
200096,
201320,
202280,
202492,
202962,
204124,
204129,
204130,
204131,
204191,
204193,
204194,
204200,
204202,
204203,
204322,
204323,
204325,
204326,
204815,
205130,
207467,
207568,
207570,
207950,
208312,
208315,
208316,
208317,
208324,
208491,
208496,
208982,
209101,
209815,
209975,
210200,
210527,
210530,
212651,
228349,
228544,
228580,
243678,
244082,
244083,
244119,
244563,
246788,
247265,
247295,
247297,
247299,
247903,
247907,
247979,
248109,
248388,
248391,
248393,
248613,
248708,
248710,
248717,
250371,
250860,
251001,
251168,
251169,
251991,
251996,
251997,
252657,
254004,
254096,
254371,
254938,
255347,
255348,
255353,
255355,
255356,
255357,
255358,
255359,
256412,
256426,
256431,
256448,
257009,
257796,
258129,
258392,
259924,
260236,
260238,
260239,
260298,
260299,
260346,
260424,
260499,
260500,
260501,
260502,
260743,
260744,
260745,
260746,
260747,
260748,
262352,
262353,
262354,
262355,
262356,
263354,
263726,
264852,
264853,
264854,
264856,
264978,
264979,
264980,
264981,
272141,
272328,
274620,
274652,
274653,
274654,
274655,
274656,
274657,
274658,
274659,
274660,
274661,
274662,
274663,
276670,
280804,
281552,
281618,
281619,
281623,
281624,
281717,
282693,
282696,
283639,
283788,
283841,
284746,
284982,
286677,
287529,
297926,
298560,
301732,
301733,
302541,
305568,
306450,
314781,
317028,
317036,
319270,
319561,
320292,
326117,
326119,
326687,
326688,
328598,
331739,
332286,
333592,
333665,
340610,
341376,
381345,
398596,
},
["Gatilho"] = {
152796,
152803,
152811,
152925,
152927,
152929,
154138,
154602,
154603,
154604,
187509,
198981,
210696,
263870,
281335,
312650,
364257,
},
["Forcecast"] = {
152797,
152804,
152826,
153406,
155805,
156811,
156815,
156874,
},
["Vórtice do Caos"] = {
152800,
152801,
316754,
316755,
},
["Free Yrel: Unarmed"] = {
152805,
},
["Magma Instável"] = {
152806,
},
["Senhor dos Escravos Ok'mok"] = {
152807,
153168,
155875,
},
["Ossos Chacoalhantes"] = {
152816,
192557,
274036,
},
["Palavra Sombria: Fragilidade"] = {
152819,
},
["Rescue Talbuk: Interaction Spell"] = {
152820,
},
["Roubar Gronn de Ferro"] = {
152823,
},
["Arrebanhar"] = {
152825,
207413,
210112,
245298,
245305,
247989,
},
["Mod Scale 20-30%"] = {
152827,
},
["Esquecido"] = {
152828,
391567,
},
["Evocação do Totem de Cura Corrompido"] = {
152830,
},
["Corrupted Healing Totem Aura"] = {
152833,
},
["Cura do Totem de Cura Corrompido"] = {
152834,
},
["CC Check"] = {
152844,
},
["Free Yrel: Setting It Up - Summon Cosmetic Slavemaster Ok'mok"] = {
152846,
155874,
},
["Quebrar CC"] = {
152851,
},
["Spineling Crevice: Chain to Rangari D'kaan"] = {
152857,
},
["Talador Scene - Beach Explosions"] = {
152861,
},
["Sombra do Corvo"] = {
152862,
},
["Explosão Suprema de Magma"] = {
152864,
178676,
},
["Detector de Perigo"] = {
152874,
},
["Zona de Perigo"] = {
152875,
},
["Jump Forward to Humanoid2 (Get Target)"] = {
152877,
},
["Reunião de Talbuques"] = {
152879,
},
["Auto-Detecting Parachute (Grounded)"] = {
152882,
},
["Auto-Detecting Parachute (Check)"] = {
152886,
},
["Planador Autoempacotável"] = {
152887,
},
["Auto-Detecting Parachute (Parent)"] = {
152889,
},
["Furtividade de Saberon"] = {
152891,
},
["Cura Solar"] = {
152893,
},
["Throw Y'kish Potion (JP3)"] = {
152895,
},
["Free Yrel: Force Reaction Controller"] = {
152898,
},
["Disfarce de Escravo"] = {
152899,
},
["Send Sah'rhee Spawn Event"] = {
152900,
},
["Planador Autoempacotável Inicial"] = {
152901,
},
["Evocar Retalhador de Ferro Desativado"] = {
152903,
152904,
161488,
161489,
},
["Criar Berloque Aéreo"] = {
152906,
},
["Atualização Pós-turno"] = {
152907,
},
["Auto-Detecting Parachute - Can Use"] = {
152909,
},
["Dissipar Tudo em Massa"] = {
152910,
},
["Auto-Detecting Parachute - Can Use Cooldown"] = {
152915,
},
["Evocar Beldos"] = {
152920,
153403,
153404,
153446,
},
["Free Yrel: Unarmored 02"] = {
152922,
},
["Free Yrel: Unarmored 03"] = {
152923,
},
["Summon Greatscar Opening Snip Scene"] = {
152931,
},
["Alcance Derretido"] = {
152941,
},
["Reinvocar Poder"] = {
152942,
},
["Laçar Poder"] = {
152943,
315643,
316043,
},
["Golpe Santo"] = {
152954,
163559,
163583,
165064,
165065,
169705,
},
["Ataque do Corvo de Cicatriz"] = {
152956,
},
["Solução do Gasganete"] = {
152958,
},
["Você Pode Evocar a Solução de Gasganete"] = {
152959,
177843,
},
["Distorção Anímica"] = {
152960,
},
["Destroços em Queda"] = {
152963,
152965,
152966,
152967,
162579,
162580,
162583,
162585,
162590,
193267,
193270,
193271,
193273,
198717,
198719,
202059,
202063,
202066,
202092,
202093,
202094,
251059,
259763,
259765,
259766,
304203,
306526,
306529,
349997,
350008,
365802,
365810,
369212,
415506,
415537,
436848,
436849,
452018,
452019,
1286885,
1297940,
1297942,
1297943,
},
["Nova Gasosa Explosiva"] = {
152968,
},
["Impacto do Vento da Explosão"] = {
152969,
},
["Trapeira"] = {
152970,
},
["Fúria Mordedora"] = {
152971,
152972,
},
["Existência Inortodoxa"] = {
152976,
},
["Jailor Quest: Accept"] = {
152977,
},
["Você Não Pode Evocar a Solução de Gasganete"] = {
152980,
152981,
},
["Sabotador"] = {
152983,
},
["Canhão Automático Preparado"] = {
152984,
},
["Sobrescrever"] = {
152985,
},
["Impacto do Vento da Explosão + Pluma Vertical"] = {
152986,
154943,
},
["Tempestade do Destruidor"] = {
152987,
161121,
167819,
167935,
177380,
},
["Últimos ritos"] = {
152992,
174559,
175550,
},
["Holy Fill Precast"] = {
152993,
},
["Summon Defender (Male)"] = {
152994,
152996,
},
["Summon Defender (Female)"] = {
152995,
152997,
},
["Arremessar Clava"] = {
153003,
243124,
243153,
},
["Visual de Lançamento"] = {
153004,
},
["Luz Consagrada"] = {
153006,
153024,
156746,
271678,
271679,
},
["Recuperar Sua Alma"] = {
153007,
},
["Kill Credit - Gorgrond - Gaint Cauldron -  Quest: Free Bird - Kill Credit (JP3)"] = {
153017,
},
["Poeira Caindo"] = {
153019,
288603,
},
["Espírito Draeneico"] = {
153020,
153021,
},
["Kill Credit - Gorgrond - Gaint Cauldron -  Quest: Free Bird - Kill Credit 02 (JP3)"] = {
153022,
},
["Kill Credit - Gorgrond - Gaint Cauldron -  Quest: Free Bird - Kill Credit 03 (JP3)"] = {
153023,
},
["Poder Guardado"] = {
153025,
},
["Constructo Defensivo de Auchindoun"] = {
153030,
156885,
156887,
156890,
156893,
},
["Thurible State"] = {
153031,
},
["Alma Devolvida"] = {
153033,
},
["Poeira Caindo c/ Pedras"] = {
153036,
},
["Target: Maximum Firepower"] = {
153050,
153078,
153081,
153083,
},
["UNUSED RJH"] = {
153054,
153056,
},
["Queimar e Pilhar"] = {
153055,
},
["Quebrar Parede"] = {
153059,
},
["Você Não é Digno"] = {
153060,
},
["RRP Test Spell"] = {
153061,
193616,
},
["Quebrar Rocha"] = {
153062,
},
["Você é Digno"] = {
153063,
},
["Powerup Visual - Jump, Grabbed"] = {
153065,
},
["Energia a Vapor"] = {
153066,
},
["Devastação do Caos"] = {
153067,
153068,
153070,
153072,
313787,
},
["Powerup Visual - Dash, Grabbed"] = {
153069,
},
["Powerup Visual - Heal, Grabbed"] = {
153071,
},
["Evocar Retalhador de Ferro Ativado"] = {
153073,
153074,
},
["Powerup Visual - Shield, Grabbed"] = {
153075,
},
["Introduzir Thurible"] = {
153076,
},
["Arbustos Farfalhantes"] = {
153077,
153102,
153103,
},
["Espinho da Morte"] = {
153079,
153089,
162696,
354731,
364926,
},
["Powerup Visual - Fork, Grabbed"] = {
153080,
},
["Powerup Visual - Super Jump, Grabbed"] = {
153082,
},
["Powerup Visual - Rocket, Grabbed"] = {
153085,
},
["Powerup Visual - Blink, Grabbed"] = {
153086,
},
["Powerup Visual - Random, Grabbed"] = {
153087,
},
["Através do Espelho"] = {
153088,
327712,
338738,
},
["Powerup Visual - Drive, Grabbed"] = {
153090,
},
["Trigger Elekk Attacks"] = {
153091,
},
["Sussurros da Estrela Negra"] = {
153093,
153094,
},
["Fog of War Machines: Summon Smoke"] = {
153095,
},
["Powerup Visual - Back Jump, Grabbed"] = {
153096,
},
["Powerup Visual - Shrink, Grabbed"] = {
153097,
},
["Powerup Visual - Wander Cloud, Grabbed"] = {
153098,
},
["Powerup Visual - Loot, Grabbed"] = {
153099,
},
["Powerup Visual - Loot - Wander Cloud, Grabbed"] = {
153100,
},
["Powerup Visual - Loot - Jump Back, Grabbed"] = {
153101,
},
["Aparição do Chakram"] = {
153105,
},
["Metamorfosear no Último"] = {
153122,
},
["Gronn Theft Autocannon - Clean-uP"] = {
153126,
},
["Quest Start - Potion Preparation - Y'kish talks (Jp3)"] = {
153129,
},
["Quest Complete - Potion Preparation - Y'kish talks (Jp3)"] = {
153134,
},
["Objective Complete - Punishing the Pride - Find Skreek Dead - Y'kish talks (Jp3)"] = {
153135,
},
["Sufocar na Sombra Púrpura"] = {
153136,
},
["Quatro Ventos"] = {
153139,
156634,
156636,
156793,
166623,
166664,
1252843,
1281396,
1281411,
1281786,
1281809,
1281839,
1281845,
},
["Barum and Melani Escape: Begin"] = {
153140,
},
["Objective Complete - Punishing the Pride - Swiftshadow Escapes - Y'kish talks (Jp3)"] = {
153143,
},
["Cosmetic - Orc Male Carrying Frostwind Rock A01"] = {
153144,
},
["Barum and Melani Escape: Summon Melani"] = {
153145,
},
["Oleoso"] = {
153146,
},
["Quest Complete - Punishing the Pride -  Y'kish Paths to Final postion (Jp3)"] = {
153148,
},
["Summon Clickable Quest Box"] = {
153149,
153150,
153151,
248548,
248549,
},
["Estação de Trem/Escolher Encanamento"] = {
153152,
153156,
},
["Tracking Quest Complete - Saberon Servent Snip Scene."] = {
153155,
},
["Recuar!"] = {
153157,
191436,
191437,
191439,
},
["Free Yrel: Proving Your Worth - Quest Accept"] = {
153158,
},
["What the Draenei Found: Accept"] = {
153159,
},
["Garras Estripadoras"] = {
153161,
153163,
},
["Cosmetic - Chains (Base -> Left Hand) - Breaks On Combat"] = {
153166,
},
["Cosmetic - Chains (Base -> Right Hand) - Breaks On Combat"] = {
153167,
},
["Free Yrel: Tracking Her Down - Summon Cosmetic Slavemaster Ok'mok"] = {
153169,
},
["Y'kish entrou para o grupo"] = {
153171,
},
["Kill Credit - Gorgrond - Giant Cauldron - Y'kish the Wingless Quest - Kill Credit (JP3)"] = {
153172,
},
["Summon Swiftshadow Taxi (Jp3)"] = {
153174,
},
["Estilhaço em Chamas"] = {
153175,
153176,
153180,
153181,
153208,
153211,
153249,
170804,
188893,
460391,
460407,
460415,
460416,
460624,
460625,
},
["Penas Rasgadas"] = {
153177,
153178,
171432,
},
["Launch Wander Cloud Variable Dest"] = {
153179,
},
["Cosmetic - Dwarf Male Carrying Frostwind Rock A01"] = {
153182,
},
["Evocar Ancestrais"] = {
153183,
153184,
1264356,
},
["Cosmetic - Dwarf Female Carrying Frostwind Rock A01"] = {
153185,
},
["Cosmetic - Worgen Male Carrying Frostwind Rock A01"] = {
153186,
},
["Cosmetic - Worgen Female Carrying Frostwind Rock A01"] = {
153187,
},
["Cosmetic - Orc Female Carrying Frostwind Rock A01"] = {
153188,
},
["Evocar Arakkoa de Casta Inferior"] = {
153190,
170798,
},
["Aura"] = {
153192,
158030,
164341,
164488,
172749,
425472,
1231439,
},
["Unshackled: Slave Carrying Rock Master"] = {
153193,
},
["Unshackled: Cancel Slave Carrying Rock"] = {
153194,
},
["Feitor"] = {
153195,
154368,
},
["Nodo de Mina"] = {
153196,
153198,
155079,
},
["Supervisionar"] = {
153197,
171420,
},
["Zona Arcana"] = {
153199,
157852,
},
["Chuva de Adagas"] = {
153200,
153216,
153225,
153232,
153236,
153240,
153335,
153369,
153370,
153373,
},
["Linha Vertical"] = {
153205,
},
["Linha Horizontal"] = {
153206,
},
["Linha Ativada"] = {
153207,
},
["Míssil Demolidor"] = {
153215,
153229,
153230,
153242,
153246,
153767,
153768,
},
["Abandon Your Vehicle"] = {
153217,
},
["Evocar Pó de Furtividade"] = {
153218,
},
["Cosmetic - Mini Dark Portal Shader"] = {
153219,
},
["Evocar Orc"] = {
153220,
153221,
153222,
},
["Dark Portal Toy Summon Logic"] = {
153223,
},
["Queimadura de Sombra"] = {
153224,
153233,
186889,
},
["Mordida Profunda"] = {
153226,
336803,
355214,
},
["Açoitador Vil"] = {
153234,
174872,
177120,
177121,
188011,
188125,
188505,
188512,
213447,
230403,
240914,
254271,
},
["Cemitério Profanado"] = {
153238,
},
["Free Yrel: Tracking Her Down - PC Area Trigger"] = {
153241,
},
["Centipede Invisible Transfrom (JP3)"] = {
153250,
},
["Search and Rescue: Interaction Spell"] = {
153252,
},
["Free Yrel: Tracking Her Down - Quest Accept 01"] = {
153254,
},
["Free Yrel: Tracking Her Down - Quest Accept 02"] = {
153255,
},
["Bravura de Beldos"] = {
153258,
},
["Cristal Sintonizado"] = {
153260,
},
["Bênção de Muura"] = {
153261,
},
["Cristal Polido"] = {
153262,
},
["Send General Trigger"] = {
153263,
153264,
153287,
153288,
154983,
157295,
},
["Cristal Harmônico"] = {
153265,
},
["Ponto de Impacto"] = {
153267,
153273,
},
["Exumar as Criptas"] = {
153268,
153275,
153276,
},
["Esmigalhar"] = {
153269,
208116,
208118,
208119,
208123,
258890,
258891,
258892,
258893,
259242,
259243,
289132,
295063,
},
["Esmigalhável"] = {
153270,
1251020,
},
["Destruir Objeto"] = {
153274,
},
["Slain Boss Cosmetic (Dead)"] = {
153277,
},
["Caminho da luz"] = {
153278,
},
["Minerando Rocha Ferronegro"] = {
153279,
},
["Free Yrel: Tracking Her Down - Crate Delivered to Killstripe Completed 01"] = {
153283,
},
["Astúcia de Illona"] = {
153284,
},
["Conceder Energia a Vapor"] = {
153290,
},
["Evocar Imagem Agourenta"] = {
153291,
153321,
},
["Reabastecimento de Caos"] = {
153295,
},
["Free Yrel: Tracking Her Down - Speak with Hagrin Completed 01"] = {
153298,
},
["Free Yrel: Tracking Her Down - Speak with Hagrin Completed 02"] = {
153299,
},
["Free Yrel: Tracking Her Down - Crate Delivered to Killstripe Completed 02"] = {
153300,
},
["Free Yrel: Tracking Her Down - Imperion ogre slain Completed 01"] = {
153301,
},
["Free Yrel: Tracking Her Down - Imperion ogre slain Completed 02"] = {
153302,
},
["Corrente do Poste"] = {
153303,
},
["Evocar Minha Corrente"] = {
153304,
},
["Free Yrel: Tracking Her Down - Speak with Shard Completed 01"] = {
153305,
},
["Free Yrel: Tracking Her Down - Speak with Shard Completed 02"] = {
153306,
},
["Free Yrel: Tracking Her Down - Blackiron Rock mined Completed 01"] = {
153307,
},
["Free Yrel: Tracking Her Down - Blackiron Rock mined Completed 02"] = {
153308,
},
["Tiro Tonteador"] = {
153310,
},
["Barreira de Vento"] = {
153311,
153314,
153315,
153593,
153594,
153759,
191032,
261468,
261470,
261471,
261472,
261473,
261474,
261934,
261936,
288700,
288701,
288702,
288703,
288704,
288705,
445031,
457387,
457390,
},
["Poste de Corrente"] = {
153313,
},
["Fosso do Sacrifício"] = {
153316,
153318,
153333,
153334,
153353,
153382,
153384,
},
["Largar Moeda"] = {
153319,
178986,
231012,
274572,
},
["Largar Moedas"] = {
153322,
},
["Gatilho de Agro"] = {
153325,
},
["Barreira de Cristal"] = {
153326,
},
["Arremessar Tocha Altamente Explosiva"] = {
153327,
},
["Golpe de Clava"] = {
153331,
},
["Protegido pelo Caos"] = {
153332,
},
["Vendemorte"] = {
153336,
153340,
},
["Estado Fluido da Gosma Roxa"] = {
153338,
},
["Martelo de Ferro"] = {
153341,
},
["Mosquete de Ferro"] = {
153342,
},
["Free Yrel: PC Chain to Ok'mok"] = {
153345,
},
["Cancelar Paraquedas"] = {
153347,
339157,
},
["Energia Harmônica"] = {
153348,
153349,
},
["Free Yrel: Tracking Her Down - Quest Abandon"] = {
153350,
},
["Evocar Vassoura"] = {
153355,
233158,
236458,
342988,
1261661,
},
["Ping Broom"] = {
153359,
},
["Free Yrel: Tracking Her Down - Mining Blackiron Rock - Cover"] = {
153361,
},
["Launch Wander Cloud - Find Target"] = {
153367,
},
["Launch Wander Cloud Fixed Dest"] = {
153374,
},
["Tailthrasher Basin: Summon Cosmetic Rangari D'kaan"] = {
153375,
},
["Gongo do Ringue"] = {
153376,
},
["Yrel"] = {
153377,
154197,
},
["Evocar Centopeias de Ataque"] = {
153378,
},
["Evocar Yrel"] = {
153381,
154196,
155895,
155956,
158594,
158617,
158761,
160216,
161108,
162562,
168823,
169241,
169477,
172897,
},
["Energia Carmesim Estranha"] = {
153383,
153388,
},
["Reagentes de Corrida"] = {
153385,
153387,
},
["Summon Ostrich Attack (Jp3)"] = {
153390,
},
["Cortina de Chamas"] = {
153392,
153396,
153400,
213448,
213449,
213450,
},
["Saltar Para o Perigo"] = {
153397,
},
["Debug - Garrison - Create Townie, Female"] = {
153402,
},
["Free Yrel: Tracking Her Down - Cancel PC Chain to Ok'mok"] = {
153408,
},
["Temporizador da Bomba"] = {
153409,
1299973,
},
["Test Shadow Bolt Volley"] = {
153410,
},
["Proteção contra Sombra"] = {
153415,
177763,
301676,
},
["Eliminar Energia a Vapor"] = {
153417,
},
["Free Yrel: Escape! - Summon Cosmetic Yrel"] = {
153424,
},
["Live Centipede Item Push"] = {
153427,
},
["Pode Ver Faíscas"] = {
153428,
},
["Ovos de Guardião Cintilando"] = {
153429,
},
["Solo Santificado"] = {
153430,
161457,
289655,
289657,
357481,
387479,
387480,
387486,
387795,
425556,
},
["Free Yrel: Escape! - Quest Accept 01"] = {
153435,
},
["Free Yrel: Escape! - Quest Accept 02"] = {
153436,
},
["Free Yrel: Escape! - Yrel's Armor"] = {
153438,
},
["Greatscar Sleep Visual"] = {
153447,
},
["Cosmetic Channel 01"] = {
153448,
},
["Free Yrel: Escape! - Yrel Returned - Event to Maraad 01"] = {
153449,
},
["Free Yrel: Escape! - Yrel Returned - Event to Maraad 02"] = {
153450,
},
["Cosmetic Channel 02"] = {
153451,
},
["Summon Swiftshadow Attack Bird(Jp3)"] = {
153455,
},
["Free Yrel: Escape! - Quest Abandon"] = {
153462,
},
["Launch Gorgrond Finale Scenario (H)"] = {
153468,
},
["Debug - Garrison - Remove Townie"] = {
153469,
},
["Rachacrânios"] = {
153470,
160690,
211810,
300296,
369790,
369791,
369792,
1280158,
},
["Debug - Garrison - Remove Townie, 5"] = {
153471,
},
["Debug - Garrison - Spellbar - NPCs"] = {
153472,
},
["Debug - Garrison - Create Townie, Spread, Female"] = {
153473,
},
["Debug - Garrison - Create Townie, Multi"] = {
153474,
},
["Cosmetic Shadow Channel (Left Hand)"] = {
153476,
},
["Receptáculo de Alma"] = {
153477,
153888,
154187,
155327,
177549,
177550,
},
["Cosmetic Shadow Channel (Right Hand)"] = {
153479,
},
["Cosmetic Soul Missiles 01"] = {
153482,
},
["Masmorra completada"] = {
153483,
},
["Cosmetic Soul Missiles 02"] = {
153484,
},
["Cuspe Fétido"] = {
153485,
153496,
153680,
153681,
473776,
473782,
473784,
473786,
1306381,
1308862,
},
["Reclamando a Alma"] = {
153486,
},
["Reclamar Alma"] = {
153487,
362091,
},
["Devastacéu de Ferro"] = {
153489,
},
["Mochila Taca-lava"] = {
153490,
},
["Chave-mestra do Escravizador"] = {
153491,
},
["A Vingança É Minha"] = {
153492,
},
["Impacto Malevolente"] = {
153499,
},
["Poça Vil"] = {
153500,
153616,
180863,
183141,
183142,
184067,
184235,
184242,
184246,
184626,
184991,
185011,
186290,
189106,
230348,
233294,
233596,
233597,
234330,
236969,
236971,
244415,
252170,
},
["Remover Reagentes"] = {
153502,
},
["Evocar Agrobots"] = {
153503,
153801,
},
["Summon Distraction Dummy, powermonger,  N"] = {
153504,
},
["Summon Distraction Dummy, powermonger, NE"] = {
153505,
},
["Summon Distraction Dummy, powermonger, NW"] = {
153506,
},
["Dummy Spell - Swiftshadow Lands"] = {
153507,
},
["Quest Complete - Punishing the Pride -  Y'kish Ending Text (Jp3)"] = {
153519,
},
["Powerup Visual - Blank"] = {
153520,
},
["Criar Berloque Solar"] = {
153521,
},
["Criar Berloque de Ciclone"] = {
153522,
},
["Cuspe Pestilento"] = {
153524,
197785,
201835,
270549,
},
["Free Yrel: Escape! - Maraad's Ready State - QZ-S 1 Aura Vision Rq'd"] = {
153532,
},
["Free Yrel: Escape! - Cancel See Maraad's Ready State"] = {
153533,
},
["Free Yrel - Slaves in Line Chains"] = {
153534,
},
["Pedra Tribal"] = {
153539,
153540,
153541,
153542,
153543,
},
["Powerup Visual - Pitstop - Tallstrider Basic"] = {
153552,
},
["Tallstrider, Basic Aura"] = {
153566,
},
["Free Yrel: Escape! - D'kaan Summon Controller"] = {
153567,
},
["Free Yrel: Escape! - Summon Cosmetic D'kaan"] = {
153569,
},
["Spellbar - Wanderluster, Tallstrider"] = {
153570,
},
["Free Yrel: Escape! - D'kaan's Kill Shot 01"] = {
153571,
},
["Free Yrel: Escape! - D'kaan's Kill Shot 02"] = {
153572,
},
["Powerup Visual - Pitstop - Wanderluster, Tallstrider Basic"] = {
153573,
},
["Powerup Visual - Pitstop - Rocketeer, Mount Basic"] = {
153575,
},
["Powerup Visual - Pitstop - Powermonger, Tallstrider Basic"] = {
153576,
},
["Flechas"] = {
153579,
153580,
286081,
286082,
286089,
},
["Passo Brilhante"] = {
153592,
},
["Chuva de Cometas"] = {
153595,
153596,
167352,
167361,
216316,
216330,
216332,
216337,
223330,
223331,
228601,
242208,
242210,
242216,
285120,
285126,
285127,
287309,
287313,
287325,
287330,
287405,
320772,
320774,
320775,
320784,
321949,
321951,
321953,
321956,
322478,
326670,
326674,
326675,
329877,
329879,
438609,
1247777,
},
["Esmagamento Trovejante"] = {
153599,
269816,
},
["Alvo de D'kaan"] = {
153601,
},
["Evocar Cavalgante de Ferro"] = {
153603,
},
["Purge of Grommar: Black Powder Keg - Explosion - Scalable 6.0"] = {
153615,
},
["Evento de Envio"] = {
153619,
155537,
155541,
155547,
155804,
155887,
156024,
186664,
186707,
188834,
197770,
205193,
205194,
205195,
},
["Rampa de Vento A"] = {
153622,
},
["Correntes do Caos"] = {
153624,
153980,
},
["Enviar Evento"] = {
153633,
153682,
153729,
156616,
158129,
158551,
158552,
158561,
158572,
158582,
158583,
158650,
158651,
158793,
158865,
158868,
159476,
159498,
159764,
159767,
159976,
162556,
162564,
162635,
162790,
163380,
163548,
163549,
164382,
164386,
164475,
164633,
164658,
164661,
164679,
164680,
164970,
164992,
165157,
165172,
165270,
165852,
165856,
165992,
166410,
166411,
166412,
166776,
166777,
167658,
167662,
167743,
168053,
168055,
168152,
168220,
168221,
168268,
168497,
168818,
168917,
169296,
169314,
169323,
169347,
169618,
169619,
169915,
169947,
170948,
173198,
173970,
174012,
175081,
179305,
214745,
214943,
215091,
215574,
215577,
215579,
221386,
222304,
222429,
222435,
223328,
223452,
224020,
224021,
224058,
224160,
224262,
224361,
225475,
225483,
225490,
229505,
229715,
229719,
232764,
232824,
232914,
233148,
233425,
234407,
234590,
234593,
234595,
234832,
261650,
262452,
262453,
263968,
264414,
269196,
269385,
270300,
270301,
272335,
277727,
281671,
286307,
291780,
292497,
307045,
307522,
307921,
315816,
335405,
344062,
349639,
},
["Seta de Aço"] = {
153642,
166996,
169414,
},
["Curar Veneno de Vespa do Frio"] = {
153669,
154882,
154884,
154887,
},
["Tempestade de Pedra"] = {
153670,
153671,
153672,
153708,
153720,
1261266,
1261267,
1261268,
1261303,
},
["Abalar a Terra"] = {
153673,
265709,
},
["Fogueteiro"] = {
153675,
179252,
},
["Spellbar - Powermonger, Tallstrider"] = {
153676,
},
["Suicídio Silencioso (Arcano)"] = {
153678,
},
["Esmagamento sísmico"] = {
153679,
153732,
153735,
167514,
},
["Enviar Gatilho"] = {
153683,
234064,
},
["Soul Missile Visual"] = {
153684,
},
["Piche Necrótico"] = {
153689,
153690,
153691,
153692,
},
["Thunderfall Gronn Chains (Left Hand)"] = {
153695,
},
["Thunderfall Gronn Chains (Right Hand)"] = {
153696,
},
["Impulso Aquático"] = {
153699,
},
["Thunderfall Gronn Struggle"] = {
153700,
},
["Criar Minério de Ferro Draenoriano"] = {
153702,
},
["Evocar Lobo do Gelo"] = {
153703,
153830,
},
["Boulder Cosmetic"] = {
153704,
},
["Shadowmoon - MRN Test"] = {
153711,
},
["Queda do Trovão Gronn se Liberta"] = {
153712,
},
["Volátil"] = {
153714,
180456,
180603,
181362,
203027,
217705,
220156,
229971,
237720,
246892,
378125,
388631,
1273104,
1273124,
1273302,
1273303,
1296702,
1303019,
1303027,
1303031,
},
["A Luz do Amor Deles"] = {
153715,
},
["Sereno"] = {
153716,
},
["Andarilho de Corrida"] = {
153722,
179283,
179750,
},
["Centelha Vil"] = {
153725,
195745,
},
["Fel Spark"] = {
153726,
},
["Criação Periódica de Centelha Vil"] = {
153727,
},
["Gronn Theft Autocannon: Maintain Draka Summons"] = {
153728,
},
["Torturador Tirano"] = {
153730,
},
["Cosmetic Throw"] = {
153734,
},
["Impacto da Lança"] = {
153737,
},
["Lavrador Chorando"] = {
153738,
154520,
},
["Refugiado Escapando"] = {
153740,
153744,
154525,
},
["Bateria Pulsante"] = {
153741,
},
["Create Area Trigger"] = {
153745,
180949,
180951,
244385,
266929,
292439,
302808,
446897,
},
["Açoite Lancinante"] = {
153748,
153750,
},
["Pulsing Battery"] = {
153751,
},
["Racer, Basic"] = {
153756,
},
["Alerta de Ataque"] = {
153758,
},
["Estaleiro"] = {
153760,
},
["Garras de Argus"] = {
153762,
153764,
153772,
},
["Evocar Karmaan"] = {
153763,
},
["Mordida Forte"] = {
153769,
153770,
167945,
},
["Crisol da Rocha Negra"] = {
153771,
154111,
},
["Investida Alada"] = {
153774,
278967,
},
["Intrusão Demoníaca"] = {
153775,
153777,
164127,
164128,
},
["Bombas de Mokrik"] = {
153776,
},
["Estandarte de Reagrupamento"] = {
153792,
153799,
153803,
174419,
174420,
174421,
303502,
303503,
303506,
},
["Armadura Perfurada"] = {
153795,
167615,
},
["Event Controller Stack Wave 0"] = {
153796,
165332,
},
["Lançar Bombas!"] = {
153805,
155917,
1262561,
},
["Evocar Clarão Solar"] = {
153810,
153827,
160964,
},
["Criar Minério de Prata"] = {
153811,
},
["Criar Minério de Estanho"] = {
153812,
},
["Criar Minério de Ouro"] = {
153813,
},
["Criar Minério de Ferro"] = {
153814,
},
["Criar Minério de Tório"] = {
153815,
},
["Criar Minério de Veraprata"] = {
153816,
},
["Criar Minério de Mithril"] = {
153817,
},
["Criar Minério de Ferrovil"] = {
153818,
},
["Criar Minério de Adamantita"] = {
153819,
},
["Criar Minério de Etérnio"] = {
153820,
},
["Criar Minério de Kório"] = {
153821,
},
["Criar Minério de Cobalto"] = {
153822,
},
["Criar Minério de Saronita"] = {
153823,
},
["Criar Minério de Obsídio"] = {
153824,
},
["Criar Minério de Elemêntio"] = {
153825,
},
["Criar Minério de Pirita"] = {
153826,
},
["Granada Grudenta"] = {
153833,
153886,
153889,
153891,
168655,
168659,
168804,
},
["Event Controller Spawn Wave 1"] = {
153835,
165335,
},
["Event Controller Stack Wave 1"] = {
153836,
},
["Event Controller Spawn Wave 2"] = {
153837,
},
["Criar Língua-de-áspide"] = {
153838,
},
["Criar Líquen-antigo"] = {
153839,
},
["Criar Lágrimas-de-arthas"] = {
153840,
},
["Criar Véu-de-azshara"] = {
153841,
},
["Criar Ervacega"] = {
153842,
},
["Criar Cravespinho"] = {
153843,
},
["Criar Ervamossa"] = {
153844,
},
["Criar Cinzanilha"] = {
153845,
},
["Criar Urtiga-morta"] = {
153846,
},
["Criar Dentes-de-dragão"] = {
153847,
},
["Criar Folha-de-sonho"] = {
153848,
},
["Criar Glória Sonhadora"] = {
153849,
},
["Criar Raiz-telúrica"] = {
153850,
},
["Criar Some-folha"] = {
153851,
},
["Criar Vilerva"] = {
153852,
},
["Criar Folha-de-fogo"] = {
153853,
},
["Criar Ignídea"] = {
153854,
},
["Criar Cogumelo-fantasma"] = {
153855,
},
["Criar Trevo Dourado"] = {
153856,
},
["Criar Sonsona-dourada"] = {
153857,
},
["Criar Espinheira-dourada"] = {
153858,
},
["Criar Musgo-de-tumba"] = {
153859,
},
["Criar Sangue-de-Grom"] = {
153860,
},
["Criar Coronália"] = {
153861,
},
["Criar Chapéu-de-gelo"] = {
153862,
},
["Criar Gelocardo"] = {
153863,
},
["Criar Bigode-de-Hadggar"] = {
153864,
},
["Criar Sangue-real"] = {
153865,
},
["Criar Flor-de-lich"] = {
153866,
},
["Criar Raiz-da-vida"] = {
153867,
},
["Criar Magi-real"] = {
153868,
},
["Criar Manacardo"] = {
153869,
},
["Criar Sálvia-prata-da-montanha"] = {
153870,
},
["Criar Floretérea"] = {
153871,
},
["Criar Vinha-do-pesadelo"] = {
153872,
},
["Criar Lótus Roxo"] = {
153873,
},
["Criar Trapovéu"] = {
153874,
},
["Criar Limágoa"] = {
153875,
},
["Criar Tempesvina"] = {
153876,
},
["Criar Estrangulalga"] = {
153877,
},
["Criar Ervassol"] = {
153878,
},
["Criar Cardo-veloz"] = {
153879,
},
["Criar Rosa-de-talandra"] = {
153880,
},
["Criar Teropinha"] = {
153881,
},
["Criar Lírio-tigre"] = {
153882,
},
["Criar Jasmim-do-crepúsculo"] = {
153883,
},
["Criar Azorrague."] = {
153884,
},
["Criar Ácera-agreste"] = {
153885,
},
["Criar Minério de Titânio"] = {
153890,
},
["Debug - Garrison - Create Townie, Male"] = {
153893,
},
["Debug - Garrison - Create Townie, Spread, Male"] = {
153894,
},
["Cutilada Dilacerante"] = {
153897,
167815,
272273,
341827,
341833,
412505,
},
["Evocar Susanna"] = {
153900,
153951,
},
["Orquídeas Brotavida do Moinho"] = {
153901,
},
["Orquídea Brotavida"] = {
153902,
},
["Dervixe"] = {
153905,
153907,
261476,
261477,
261478,
261480,
},
["Debug - Garrison - Spellbar - Objects - Loiter"] = {
153910,
},
["Ping Frostwolves"] = {
153911,
153912,
153919,
},
["Debug - Garrison - Spellbar- Parent"] = {
153915,
},
["Debug - Garrison - Create Object, Seat"] = {
153916,
},
["Debug - Garrison - Create Object, Campfire"] = {
153917,
},
["Teleporte para o 7"] = {
153922,
},
["Alvoroçar"] = {
153923,
},
["Explosão Abrasada"] = {
153924,
},
["Entregando Arma Draeneica"] = {
153925,
},
["Debug - Garrison - Create Object, Signpost"] = {
153927,
},
["Adicionar Coração de Fera-do-rio"] = {
153928,
},
["Coração Adicionado"] = {
153930,
},
["Adicionar Veneno de Quirósporo"] = {
153932,
},
["Veneno Adicionado"] = {
153933,
},
["Adicionar Folha de Açoitadeira Venenosa"] = {
153934,
},
["Fronde Adicionada"] = {
153935,
},
["Chuva de Estilhaços"] = {
153936,
153941,
153942,
166999,
167000,
167001,
169415,
169416,
169417,
455984,
455985,
455986,
456091,
},
["Marca do Caçador Invisível de Adam"] = {
153938,
},
["Aura Crescente"] = {
153939,
153940,
},
["Cosmetic - Blue Fog"] = {
153943,
},
["Alma Agrilhoada"] = {
153945,
153993,
154002,
154025,
191896,
194119,
312394,
314681,
322675,
341361,
341453,
},
["Play Rulkan Event"] = {
153947,
},
["Shadow Skeleton Aura"] = {
153948,
182400,
},
["Shadow Skeleton Death Aura"] = {
153949,
},
["Liberdade para Nossos Irmãos e Irmãs: Tapa Cosmético"] = {
153952,
},
["Evocar Plantíneo"] = {
153953,
153975,
},
["Largar do Alto"] = {
153954,
153955,
156789,
165845,
1253998,
},
["Dar Item de Arma"] = {
153956,
},
["Fronde Escolhida"] = {
153957,
},
["Polinizando"] = {
153958,
153965,
153968,
327334,
367181,
},
["Veneno Escolhido"] = {
153959,
},
["Erva Escolhida"] = {
153960,
},
["Mokrik Explode"] = {
153963,
154091,
},
["Salve o Lar do Lobo: Batida Cosmética"] = {
153966,
},
["Coração Escolhido"] = {
153969,
},
["Adicionar Erva-da-lua"] = {
153970,
},
["Teleporte para o 5"] = {
153972,
},
["Erva Adicionada"] = {
153973,
},
["Debug - Garrison - Create Townie, Blacksmith"] = {
153976,
},
["Cajado das Almas"] = {
153978,
154038,
155848,
},
["Debug - Garrison - Create Object, Blacksmith, Anvil"] = {
153979,
},
["Cartuchos Incendiários"] = {
153981,
},
["Moa Mecânica"] = {
153982,
},
["Espíritos Dilacerados"] = {
153991,
153992,
153994,
154000,
174328,
},
["Debug - Garrison - Create Object, Outhouse"] = {
153995,
},
["Gatilho Geral"] = {
153997,
154004,
154005,
154006,
154360,
154601,
154618,
161701,
161708,
161745,
161812,
161853,
161858,
161913,
161949,
162063,
162107,
162464,
162468,
162469,
162492,
162511,
162655,
162721,
162722,
162723,
162724,
162773,
163013,
163014,
163015,
163459,
163461,
164701,
165252,
232588,
324873,
},
["Esmagador de Ossos"] = {
153998,
155513,
167107,
259532,
394869,
394886,
},
["Debug - Garrison - Activate Object - Custom 1"] = {
154003,
},
["Dar item - Armas da Horda de Ferro"] = {
154007,
},
["Afogado"] = {
154010,
262262,
},
["Hidrofobia da Rocha Negra"] = {
154017,
},
["Sem Saída"] = {
154021,
154022,
154024,
223664,
311326,
311327,
315930,
315931,
316437,
318458,
435215,
451204,
451210,
470337,
1244037,
1293941,
1330559,
},
["Corte Sangrento"] = {
154023,
},
["Defensor"] = {
154027,
154051,
402500,
402678,
},
["Árbitro"] = {
154028,
154050,
},
["Clarão da Lente"] = {
154029,
154031,
154032,
154034,
154044,
156091,
156097,
156099,
165782,
1253531,
1253840,
},
["Kill Credit - Shadowmoon Valley 6.0 - Iron Horde -  Quest: Enslaved Draenei - Kill Credit (JP3)"] = {
154030,
},
["Espírito Rebelde"] = {
154033,
},
["Explosão do Rasante Bombástico"] = {
154035,
},
["Mudança da Cura Inteligente"] = {
154036,
},
["Teleporte para o 12"] = {
154037,
},
["Espancamento Descontrolado"] = {
154039,
154041,
},
["Evocar Thaelin Forjanegra"] = {
154040,
154042,
},
["Chão de Brasas"] = {
154043,
236842,
},
["Canalizar Sombras"] = {
154045,
155680,
161748,
163286,
234289,
1308656,
},
["Teleporte para o 3"] = {
154046,
},
["Teleporte para o 9"] = {
154048,
},
["Evocar Ads"] = {
154049,
156791,
},
["Shadow Skeleton Giant Aura"] = {
154054,
},
["Anteparo"] = {
154055,
158641,
168264,
169075,
365639,
369019,
434394,
},
["Lógica do Teleporte"] = {
154057,
},
["Debug - Garrison - Create Object, Blacksmith, Forge"] = {
154061,
},
["Debug - Garrison - Create Object, Blacksmith, Trough"] = {
154062,
},
["Anacoreta"] = {
154065,
154082,
},
["Ride Black Iron Cannon Base"] = {
154071,
},
["Feixe"] = {
154072,
154074,
173303,
173304,
182908,
183062,
193372,
193373,
194180,
194261,
194262,
194272,
194463,
194468,
194523,
194953,
196366,
200077,
200081,
201042,
201043,
202046,
218431,
218433,
221153,
266972,
266973,
266992,
266993,
266994,
267807,
286503,
286504,
306314,
306904,
306905,
306907,
306908,
306909,
306912,
306913,
306914,
308089,
328370,
328412,
328720,
331216,
331503,
336218,
336482,
336547,
336554,
376763,
401173,
406466,
462399,
1252127,
1283607,
1302848,
1302868,
1304835,
1309286,
},
["Shadow Skeleton Giant Death Aura"] = {
154076,
},
["Dummy Spell - Thaelin Responds (Quest Start)"] = {
154077,
},
["Hologramificar"] = {
154084,
154806,
155059,
167131,
179375,
201239,
207408,
449225,
},
["Cosmetic - Heavy Snow Chains v2 (Left Hand --> Special 1)"] = {
154085,
},
["Cosmetic - Heavy Snow Chains v2 (Left Hand --> Special 2)"] = {
154086,
},
["Save Wolf Home: Draenor Chimaera Chains Left Hand to Right Head"] = {
154087,
},
["Vorkatex"] = {
154088,
},
["O Mais Velho - Reiniciar"] = {
154089,
},
["Tiro de Escopeta"] = {
154090,
285204,
290083,
},
["Salve o Lar do Lobo: Vá para Wor'gol Passo 01 Concluído"] = {
154092,
},
["Salve o Lar do Lobo: Vá para Wor'gol Passo 02 Concluído"] = {
154093,
},
["Armadilha Pálida"] = {
154094,
},
["Salve o Lar do Lobo: Zhakta Morto Passo 01 Concluído"] = {
154095,
},
["Salve o Lar do Lobo: Zhakta Morto Passo 02 Concluído"] = {
154096,
},
["Salve o Lar do Lobo: Trokar Morto Passo 01 Concluído"] = {
154098,
},
["Salve o Lar do Lobo: Trokar Morto Passo 02 Concluído"] = {
154099,
},
["Crisóis da Rocha Negra e Seus Usos"] = {
154100,
},
["Salve o Lar do Lobo: Korhol Morto Passo 01 Concluído"] = {
154101,
},
["Salve o Lar do Lobo: Korhol Morto Passo 02 Concluído"] = {
154102,
},
["Salve o Lar do Lobo: Saqueador do Senhor do Trovão Morto Passo 01 Concluído"] = {
154103,
},
["Salve o Lar do Lobo: Saqueador do Senhor do Trovão Morto Passo 02 Concluído"] = {
154104,
},
["Forcecast Summon Blackrock Elemental"] = {
154105,
},
["Evocar Elemental Rocha Negra"] = {
154106,
},
["O Clarividente: Líder Guerreiro Gargrak Morto Passo 01 Concluído"] = {
154107,
},
["O Clarividente: Líder Guerreiro Gargrak Morto Passo 02 Concluído"] = {
154108,
},
["Pancada Flamejante"] = {
154110,
154113,
154115,
154132,
},
["Evocar Pálido"] = {
154112,
154116,
154117,
154146,
},
["Corpo a corpo"] = {
154121,
171438,
},
["Cena do Expurgo de Grommar- Garrosh e Ner'zhul"] = {
154122,
},
["Debug - Garrison - Create Townie, Infirmary"] = {
154123,
},
["Test - Safe Fall"] = {
154124,
},
["Debug - Garrison - Create Object, Infirmary, Cot"] = {
154126,
},
["Debug - Garrison - Spellbar - Objects - Blacksmith"] = {
154127,
},
["Debug - Garrison - Spellbar - Objects - Infirmary"] = {
154128,
},
["Debug - Garrison - Create Object, Infirmary, Operating Table"] = {
154133,
},
["Corpses - Daggermaw Ravine"] = {
154143,
},
["Corpses - Gronn Grotto"] = {
154144,
},
["Salva Férrea"] = {
154145,
154153,
154154,
154155,
167856,
167857,
169311,
169312,
},
["Botão de Fuga"] = {
154148,
},
["Evocar Rok'nar"] = {
154151,
155104,
},
["Gatilho Periódico"] = {
154157,
154365,
154367,
154405,
154600,
154625,
154682,
154703,
154705,
154706,
154708,
154709,
154711,
154712,
154771,
155538,
155542,
155548,
155888,
156122,
164387,
164388,
164487,
164659,
164662,
164681,
164971,
164993,
165173,
166804,
169324,
324719,
},
["Debug - Garrison - Job - Infirmary - Operating Table, Heal"] = {
154158,
},
["Aço Fundido"] = {
154160,
385273,
385281,
385292,
398086,
398096,
},
["Criar Lingote de Aço Draenoriano"] = {
154161,
},
["Play Karabor Shield Event"] = {
154166,
},
["Evocar Concentração de Feitiço do Crisol"] = {
154167,
},
["Blacksmithing Daily Cooldown Targetting"] = {
154168,
},
["Arqueologia 6.0 - Sítio arqueológico descoberto"] = {
154169,
},
["Disposição"] = {
154172,
157953,
},
["Kaliri Adulto"] = {
154180,
},
["Ave de Guerra Potencializada"] = {
154181,
154182,
156042,
156043,
156045,
167849,
167850,
167851,
167852,
167853,
},
["TEST"] = {
154184,
328566,
329994,
1271428,
},
["Jump Charge"] = {
154188,
},
["Debug - Garrison - Job - Infirmary - cot, Heal"] = {
154189,
},
["Sentinela de Alerta de Chamado às Armas"] = {
154190,
},
["Impacto de Escuridão"] = {
154191,
154192,
},
["Visual do Holofote"] = {
154198,
},
["Remove Banner Summons"] = {
154199,
},
["Colisão Marítima"] = {
154202,
154206,
154207,
154208,
154210,
154212,
259370,
259373,
259376,
427694,
},
["Evocar Casco do Trovão"] = {
154204,
},
["Evocar Roka"] = {
154205,
},
["Morte de Sentinela"] = {
154209,
},
["Pale Cave: Maintain Summon - Roka Guardian"] = {
154211,
},
["Sentinela Inativa"] = {
154213,
},
["Alerta de Chamado às Armas"] = {
154215,
},
["Nova de Cura Solar"] = {
154216,
},
["Devolver Roka"] = {
154220,
},
["Impacto de Chicote"] = {
154224,
167439,
188281,
},
["Chega de supervisão"] = {
154225,
},
["Brilho de Runa"] = {
154226,
},
["Debug - Garrison - Create Townie, Infirm Follower"] = {
154229,
},
["Debug - Garrison - Hover"] = {
154230,
},
["Esporos Grudentos"] = {
154231,
154233,
154234,
154249,
154250,
154251,
154252,
154254,
},
["Debug - Garrison - Create Object, Blacksmith, Worktable"] = {
154236,
},
["Visguento"] = {
154241,
},
["Cosmetic - Drink On Ground State"] = {
154242,
},
["Gatilho de Área de Durotan"] = {
154245,
},
["Debug - Garrison - Create Object, Blacksmith, Ingot"] = {
154246,
},
["Pedra Xamânica: Bênção do Lobo"] = {
154253,
154274,
},
["Bênção do Lobo"] = {
154255,
154256,
},
["Debug - Garrison - Dowse At Trough"] = {
154258,
},
["Pedra Xamânica: Espírito Lobo"] = {
154259,
154275,
155347,
},
["Fúria Radiante"] = {
154261,
154262,
154264,
154301,
155525,
157786,
157787,
157788,
157789,
299093,
},
["Poder Latente"] = {
154265,
196461,
196541,
196573,
197284,
197285,
197286,
197287,
197288,
197289,
197290,
197291,
197292,
197293,
197294,
197295,
197296,
197297,
197298,
197299,
197300,
197301,
197302,
197303,
197304,
197305,
197306,
197307,
197308,
197309,
197310,
197311,
197312,
197313,
197314,
197315,
197316,
197317,
197318,
197319,
},
["Montar Raízes"] = {
154278,
},
["Ritual de Ner'zhul"] = {
154281,
154966,
154979,
154985,
154995,
155023,
163882,
},
["Debug - Garrison - Create Townie, Infirm Follower, Operation table"] = {
154282,
},
["Cosmetic - Chains (Hand Right to Breath)"] = {
154283,
},
["Cosmetic - Chains (Hand Left to Breath)"] = {
154284,
},
["Forçar o Demônio Criador a Gerar Evento de Vibração no Círculo de Orcs"] = {
154285,
154286,
},
["Mordresh Leash Aura"] = {
154287,
},
["Debug - Garrison - Create Object, Infirmary, Crate"] = {
154289,
},
["Condutor Rompedor"] = {
154296,
},
["Ner'zhul Finale Skybox"] = {
154297,
},
["Correntes Totalmente Genéricas"] = {
154298,
},
["Suicídio, Sempre"] = {
154299,
},
["Debug - Garrison - Create Object, Infirmary, Cloth Bolt"] = {
154300,
},
["Selar Conduto"] = {
154302,
154900,
154901,
},
["Assombração Vinculada"] = {
154303,
154310,
154355,
154369,
},
["Play 'The Beginning of the End' Event"] = {
154304,
154308,
},
["Debug - Garrison - Create Townie, Spread, Infirmary"] = {
154305,
},
["Debug - Garrison - Create Townie, Spread, Blacksmith"] = {
154306,
},
["Debug - Garrison - Create Object, Infirmary, Books"] = {
154307,
},
["Debug - Garrison - Infirmary - IV Visual"] = {
154309,
},
["Baforada Estagnante"] = {
154311,
154377,
154379,
},
["Boca Ofegante"] = {
154312,
},
["Caveira Esmagadora"] = {
154313,
},
["Estômago Vomitante"] = {
154314,
},
["Debug - Garrison - Create Object, Infirmary, IV"] = {
154316,
},
["Regenerando"] = {
154317,
154398,
},
["Kill Credit: 'The Beginning of the End'"] = {
154318,
},
["Chest Bump NPC"] = {
154319,
},
["Debug - Garrison - Infirmary - IV tube"] = {
154320,
},
["Play Ner'zhul Ritual On State"] = {
154321,
},
["Evocar Drek'thar"] = {
154322,
154323,
154562,
154563,
154651,
154652,
},
["Alma Incontida"] = {
154329,
1305631,
},
["Evocar Tess Greymane"] = {
154330,
154344,
},
["Monturo Podre"] = {
154333,
154334,
154336,
154383,
154384,
154431,
},
["Evocar Kadus"] = {
154337,
154406,
},
["Últimos passos: Cancelar Cena"] = {
154339,
},
["Debug - Garrison - Create Object, Infirmary, IV with Docking Station"] = {
154340,
},
["General Trigger 20 (Target Self and Summons)"] = {
154341,
199421,
},
["Debug - Garrison - Push Advert - Dehydrate (NOT WORKING. NEEDS UNIQUE SCRIPT)"] = {
154348,
},
["Venomshade Copy Damage Aura"] = {
154349,
},
["Agouro de Morte"] = {
154350,
154351,
154352,
154353,
175988,
177691,
},
["Terrores Psíquicos"] = {
154354,
154356,
154359,
154362,
154382,
},
["Curar Passageiros em 100%"] = {
154358,
},
["Administrando Poção"] = {
154361,
},
["Alvo em Movimento: Evocar Lobo de Ferro"] = {
154378,
},
["Evocar Hemma"] = {
154380,
},
["Montar Cascopedra"] = {
154385,
154389,
},
["Inspecionando"] = {
154390,
220521,
243391,
254961,
254964,
254965,
254969,
261760,
272150,
305145,
324122,
324123,
324515,
324604,
324762,
330057,
330059,
330774,
331913,
360275,
364503,
364546,
407514,
410145,
434291,
443244,
465561,
471327,
472790,
1213851,
1226498,
1229291,
1229748,
1235090,
1235093,
1235095,
1240410,
1245439,
1246358,
1264570,
1264617,
1280536,
1286960,
1293906,
},
["Saraivada de Caos"] = {
154392,
154399,
154400,
166238,
200693,
200694,
200695,
200697,
278065,
278066,
278068,
278101,
304790,
304791,
439754,
443636,
443637,
443638,
443639,
451255,
451257,
457484,
457495,
1214742,
1214743,
1214744,
1214745,
1216699,
1216702,
1216705,
1216706,
1228133,
1228597,
1228864,
1238047,
1238050,
1242836,
1242837,
1242838,
1247080,
1260000,
},
["Impacto Solar"] = {
154396,
165473,
275344,
312987,
312988,
312990,
419675,
1256730,
},
["Evocar Hemma e Kadus"] = {
154401,
154402,
},
["Dar Item - Restos do Ritual"] = {
154407,
},
["Calor Úmido"] = {
154409,
},
["Arremesso da Lança do Lobo de Ferro"] = {
154412,
},
["Na Ponta da Lança"] = {
154413,
353868,
404847,
},
["Lâminas de Aço"] = {
154417,
},
["Feixes de Luz"] = {
154420,
158556,
158557,
198737,
},
["Debug - Garrison - Advert - Converse with passerby"] = {
154422,
},
["Poder dos Ancestrais"] = {
154423,
154424,
154425,
154426,
155055,
199747,
},
["Debug - Garrison - Advert - Converse with passerby (target self)"] = {
154427,
},
["Espeto de Magnetita"] = {
154428,
154435,
},
["PvP Test Buff 6.0"] = {
154429,
},
["Retaliação dos Naarus"] = {
154430,
},
["Debug - Garrison - Create Object, Bench"] = {
154432,
},
["Intreraction Spell - Greblin Sparkshift"] = {
154434,
},
["Evocar Cicatrix"] = {
154437,
},
["Shadowy Ghost Cosmetic Spawn Spell Purple"] = {
154441,
},
["Thunderfall: Torash and Karg 01"] = {
154443,
},
["Play Ga'nar Scene"] = {
154446,
},
["Nova de Estilhaços"] = {
154448,
},
["Atalmas"] = {
154452,
},
["Child of Fury - Credit"] = {
154456,
},
["Sobrecarga de Glândula"] = {
154460,
154473,
},
["Onda Curativa Ancestral"] = {
154461,
},
["Ritual dos Ossos"] = {
154462,
154468,
154469,
154559,
154671,
156312,
160445,
160537,
168639,
},
["Debug - Garrison - Create Townie, cat"] = {
154463,
},
["Debug - Garrison - Spellbar - NPCs 2"] = {
154464,
},
["Montar a Mãe Javali"] = {
154465,
},
["Ejetar da Mãe Javali"] = {
154466,
},
["Fingir de Morto Permanente (Moscas)"] = {
154470,
321196,
365932,
},
["Aprender Especialização de Guarnição: Portal de Chamada"] = {
154471,
},
["Luz do Cristal"] = {
154472,
154492,
},
["Entregando Arma"] = {
154475,
154485,
},
["Evocar Zanky Punhopodre"] = {
154476,
},
["Gerar Cria"] = {
154479,
},
["Summon Cocoon Spiderling Attack"] = {
154484,
},
["Summon Cocoon Dead Skeleton"] = {
154486,
},
["Launch Frostfire Finale Scenario"] = {
154487,
},
["Chifres Perfurantes"] = {
154489,
},
["Spawn Ghosts Visual"] = {
154494,
},
["Lavagem Tóxica"] = {
154508,
},
["Evocar Poço das Almas"] = {
154512,
},
["Cogumelo"] = {
154515,
154517,
154595,
179123,
179125,
388690,
1327493,
1327496,
1327497,
},
["Cogumelos Sugadores"] = {
154519,
},
["Estertor de Morte"] = {
154522,
154523,
154533,
},
["Dobrar Força de Vontade"] = {
154527,
},
["Esporos Sugadores"] = {
154536,
154541,
},
["Debug - Garrison - Create Townie, Guard"] = {
154539,
},
["Trabalho, Trabalho"] = {
154542,
},
["Horror Guinchante"] = {
154543,
},
["Debug - Garrison - Create Object, Guardpost - Brazier"] = {
154544,
},
["Debug - Garrison - Spellbar - Objects - Guards"] = {
154545,
},
["Debug - Garrison - Face Your Direction, unit Target"] = {
154551,
},
["Debug - Garrison - Face Your Direction, object Target"] = {
154553,
},
["Tiro do Lança-bombas"] = {
154556,
154557,
155263,
155264,
162710,
162711,
},
["Summon Client-Side Scene: Orc Boat to Wor'gol"] = {
154558,
},
["Temporizador de Habilidades de Roinc"] = {
154564,
},
["Quebra-guarda"] = {
154568,
154585,
154589,
154596,
154597,
154598,
},
["Cogumelo Explosivo"] = {
154571,
163777,
163796,
163813,
163815,
},
["Soul Reaper Visual"] = {
154572,
},
["Evocar Thrall, Drek'Thar e Orelha Sábia"] = {
154573,
},
["Debug - Garrison - Create Townie, Vendor"] = {
154574,
},
["Debug - Garrison - Create Bunny, Vendor"] = {
154578,
},
["Debug - Garrison - Remove Bunny"] = {
154579,
},
["Debug - Garrison - Remove Bunny, 5"] = {
154580,
},
["Launch Quest The Spider's Venom"] = {
154581,
},
["Debug - Garrison - Create Bunny, Gather Cats"] = {
154582,
},
["Debug - Garrison - Spellbar - Bunnies"] = {
154583,
},
["Debug - Garrison - Push Advert - Catnip"] = {
154586,
},
["Cancelar Evocação de Thrall, Drek'Thar, Orelha Sábia"] = {
154587,
},
["Debug - Garrison - Spellbar - Adverts"] = {
154590,
},
["Portal Kilrogg"] = {
154591,
},
["Piece of Cake Abandon Aura"] = {
154593,
},
["Do Trono aos Trapos"] = {
154599,
},
["Energizar Periódico"] = {
154607,
},
["Andar no Veículo"] = {
154608,
},
["Evocar Veículo de Illona"] = {
154610,
},
["Esporos Biológicos"] = {
154611,
},
["Segredos do Cogumelo"] = {
154614,
},
["Velocidade Dobrada"] = {
154616,
},
["Estilhaçando"] = {
154617,
1268822,
},
["Drek'Thar Summon Stopper Aura"] = {
154619,
},
["General Trigger 21 (Target Self and Summons)"] = {
154620,
},
["Cheio de Esporos"] = {
154621,
252113,
},
["Pingo Lendofolha"] = {
154622,
},
["Recomposição do Caos"] = {
154623,
165031,
},
["Lançar Peças de Máquina"] = {
154624,
},
["Debug - Garrison - Align Facing with Closest Garrison Bunny"] = {
154627,
},
["Comer Esporo"] = {
154629,
},
["Esporoso"] = {
154630,
},
["Reproduzir Cena: Ga'nar chega à praia"] = {
154634,
},
["Evocar Orelha Sábia"] = {
154637,
154638,
156207,
},
["Cena de A Arte da Fundição"] = {
154640,
},
["Evocar Reforços de Ferro"] = {
154643,
154644,
154645,
},
["Salva de Lanças"] = {
154648,
},
["Debug - Garrison - Populate, Increase"] = {
154649,
},
["Evocar Cristal"] = {
154650,
158933,
165618,
},
["Debug - Garrison - Population, Remove People"] = {
154653,
},
["SmeltCraft - Ping"] = {
154654,
},
["Ativar Torreta"] = {
154659,
},
["Profecia Sombria"] = {
154660,
154687,
154689,
154690,
154691,
154692,
154716,
347106,
461126,
461128,
},
["Assado"] = {
154661,
375932,
375933,
},
["Plantar Mina Terrestre"] = {
154664,
160068,
},
["Atualizar Auras/Fases do Jogador Após 0,5 s"] = {
154665,
},
["Seguidora: Ferreira Na'shra"] = {
154672,
},
["Evocar Durotan e Thrall"] = {
154673,
},
["Evocar Depósito de Ferro Fantasma"] = {
154675,
},
["Evocar Depósito de Trílio"] = {
154676,
},
["Evocar Depósito de Aço Vivo"] = {
154677,
},
["Dust Cosmetic"] = {
154678,
},
["Chuvinisto"] = {
154685,
},
["Cenário Pico da Rocha Negra"] = {
154686,
},
["Debug - Garrison - Noodle Cart"] = {
154688,
},
["Debug - Garrison - Create Bunny, Noodle Cart"] = {
154693,
},
["Rolezeiro Bate–bate"] = {
154694,
},
["Atropelador de Bate-bate"] = {
154696,
},
["Canhão de Bate-bate"] = {
154697,
},
["Morteiro de Bate-bate"] = {
154698,
},
["Incendiário de Bate-bate "] = {
154699,
},
["Criar Tonque Inferno"] = {
154701,
},
["Debug - Garrison - Create Bunny, Noodle Cart Vendor Station"] = {
154714,
},
["Debug - Garrison - Noodle Cart, Loiter Bunny"] = {
154717,
},
["Armar Refugiados de Tuurem: Feitiço de Interação"] = {
154721,
},
["Armada"] = {
154722,
291154,
291557,
441767,
1294731,
1294843,
},
["Gêiser Anímico"] = {
154724,
154727,
154737,
154739,
},
["Debug - Garrison - Push Advert to Self - Vendor"] = {
154726,
},
["Martelo do Guardião"] = {
154729,
154730,
154738,
154740,
154741,
154773,
154775,
154852,
},
["Debug - Garrison - Cooking Noodle Cart - Tier 3 - 10p Spawn"] = {
154732,
},
["Ritual de Destruição"] = {
154733,
154734,
154735,
154805,
154822,
154823,
154974,
171717,
},
["Acuidade Arcana"] = {
154742,
},
["Rijeza"] = {
154743,
},
["Espanca-terra"] = {
154749,
154757,
154764,
},
["Debug - Garrison - Visual - Eating Noodles"] = {
154750,
},
["Soul Geyser Visual"] = {
154751,
154752,
154753,
},
["Kill Credit - Gorgrond - Forgotten Caves - Invite Helga - Kill Credit (JP3)"] = {
154754,
},
["Debug - Garrison - Cloud of Indigestion"] = {
154759,
},
["Espírito dos Lobo do Gelo"] = {
154760,
},
["Sistema Imune Deficiente"] = {
154761,
},
["Evocar Alma Ancestral"] = {
154763,
},
["Evocar Esporos"] = {
154765,
},
["Detonando o Desfiladeiro"] = {
154776,
154777,
154778,
154783,
},
["Debug - Garrison - Suppress Advert - Converse"] = {
154779,
},
["Debug - Garrison - Suppress Advert on Self - Converse"] = {
154780,
},
["Sofrimento antigo"] = {
154781,
},
["Escudo de Jagahari"] = {
154782,
},
["Evocar Vinculador de Espírito"] = {
154784,
},
["Debug - Garrison - Smelting"] = {
154786,
},
["Mergulhe"] = {
154787,
},
["Fail Safe Immunity"] = {
154788,
},
["Vinculador de Espírito"] = {
154789,
},
["Onda Anímica"] = {
154790,
154794,
},
["Amuleto de Jagahari"] = {
154791,
154792,
},
["Animação de Furtividade"] = {
154795,
},
["Toque de Eluna - Dia"] = {
154796,
},
["Toque de Eluna - Noite"] = {
154797,
},
["Kill Credit - Gorgrond - Forgotten Caves - Invite Greblin - Kill Credit (JP3)"] = {
154804,
},
["Sal Rochafunda"] = {
154807,
},
["Montar a Vinha"] = {
154812,
},
["Evocar Lótus Gélido"] = {
154816,
},
["Aplicador de Estado"] = {
154818,
},
["Test Interact Spell"] = {
154819,
},
["Bomba de Esporos"] = {
154824,
154825,
154826,
231456,
231463,
231465,
231466,
231468,
},
["Vinha Curativa"] = {
154829,
154830,
},
["Gol'kosh Cosmetic Sustain Aura"] = {
154832,
},
["Atirar Amuleto"] = {
154833,
},
["Dividir Alma"] = {
154834,
224364,
224373,
},
["Divisão Espiritual"] = {
154835,
322557,
340707,
1306147,
},
["Onda Espiritual"] = {
154836,
1305638,
},
["Bonde do Rato"] = {
154838,
230240,
270208,
},
["Estase do Caos"] = {
154840,
160633,
174223,
251353,
251354,
1288128,
1291511,
},
["Ponto de Captura - Defendendo"] = {
154847,
},
["Debug - Garrison - Visual - Fishing"] = {
154848,
},
["Debug - Garrison - Create Object, Fishing Bucket"] = {
154861,
},
["Evocar Cadáveres"] = {
154862,
155461,
},
["Debug - Garrison - Target Says - Guard 01b"] = {
154869,
},
["Recompensa - Volen Assustado"] = {
154871,
},
["Enviar Evento Alegria Durotan"] = {
154872,
},
["Adivinhação"] = {
154873,
1227628,
},
["Checar o Baú"] = {
154874,
154877,
154878,
154879,
},
["Reproduzir o Evento 'Atribuição dos Cristais'"] = {
154875,
},
["Reproduzir Cena do Lado do Cliente: Orcs Wor'gol para Giralança"] = {
154881,
},
["Administrando Antídoto"] = {
154883,
154888,
1256543,
1256557,
},
["Recalibrando Mecanismo de Mira"] = {
154886,
},
["Debug - Garrison - Create Object, Tombstone"] = {
154893,
},
["Protocolos de Segurança"] = {
154894,
},
["Evocar Velen"] = {
154895,
155892,
155906,
155915,
155955,
158760,
241568,
244641,
245499,
},
["Mãe Javali Kuu'rat"] = {
154897,
},
["Cacofonia Trovejante"] = {
154899,
332354,
},
["Debug - Garrison - Create Object, Look at Me Object"] = {
154902,
},
["Holograma de Argus"] = {
154903,
},
["Fúria de Fogofrio: Evocar Espreitador de Conversa"] = {
154905,
},
["Evocar Especialista de Kil'jaeden"] = {
154908,
},
["Evocar Especialista Velen"] = {
154909,
},
["Evocar Especialista Naaru"] = {
154910,
},
["Evocar Especialista em Queda"] = {
154911,
},
["Evocar Especialista Argus"] = {
154912,
},
["Fúria de Ga'nar"] = {
154913,
},
["Talho de Lava"] = {
154914,
154915,
155297,
155314,
155318,
155357,
247084,
},
["Criar Prisma de Defesa"] = {
154917,
154918,
},
["Evocar Mini Portal Negro"] = {
154919,
},
["Aura Anímica"] = {
154920,
},
["Reclaiming Soul"] = {
154921,
154925,
},
["Pacto de Vida"] = {
154923,
154924,
159308,
159309,
159317,
159320,
159353,
},
["Evocar Familiar do Pacto de Vida"] = {
154926,
},
["Pacto de Vida: Sacrificar"] = {
154927,
159310,
},
["Tormenta Negra"] = {
154928,
154929,
154930,
154931,
},
["Torrente Derretida"] = {
154932,
154938,
155402,
155847,
155849,
155852,
155890,
},
["Tracking Quest Complete - Aklana Rescue"] = {
154937,
},
["Debug - Garrison - Populate, Plateau - Infirmary"] = {
154939,
},
["Debug - Garrison - Populate, Plateau - Blacksmith"] = {
154940,
},
["Play 'Moonbeam' Event"] = {
154941,
},
["Correr para Dentro"] = {
154944,
},
["Apply Area Trigger"] = {
154945,
208879,
},
["Desalmado"] = {
154947,
319539,
},
["Prender"] = {
154951,
154956,
155365,
155376,
210394,
210395,
210396,
210400,
210416,
210426,
210444,
210700,
210704,
1213508,
1215345,
1215599,
},
["Debug - Garrison - Create Object, Event - Danger - Hide"] = {
154957,
},
["Evocar Cristal de Alma"] = {
154958,
},
["Furacão das Almas"] = {
154967,
154971,
154973,
154976,
},
["Recuperação da Alma"] = {
154972,
},
["Debug - Garrison - Event - Danger - Headless Horseman"] = {
154977,
},
["Debug - Garrison - Event - Danger - Destroy Hiding Spots"] = {
154978,
},
["Sopro Infernal"] = {
154988,
154989,
154991,
154997,
154998,
155026,
392284,
},
["Ceifar"] = {
154992,
155734,
184476,
184478,
184479,
184558,
184632,
184635,
184652,
247492,
259848,
337392,
337576,
342559,
345447,
345448,
403730,
434412,
1220859,
1223815,
1223830,
1223832,
1223838,
1223839,
1223840,
1223870,
1225823,
1226019,
1226731,
1228053,
1228055,
1228056,
1261679,
1295749,
1301136,
1301137,
1301138,
1301139,
1301140,
1311839,
1311840,
1311841,
},
["Fogo Devorador"] = {
154996,
155025,
155029,
155031,
155056,
},
["Evocar Ormus"] = {
155001,
},
["Evocar Redenção"] = {
155002,
250859,
},
["Skull Eater Cosmetic"] = {
155021,
},
["Corrente Escravizadora"] = {
155024,
},
["Presas Calcinantes"] = {
155028,
411730,
},
["Carne Queimada"] = {
155030,
318565,
},
["Garras Monstruosas"] = {
155032,
},
["Patada Monstruosa"] = {
155033,
},
["Frostfire Finale Scenario - Attack Boss"] = {
155034,
},
["Evocar Orac"] = {
155035,
},
["Bomba de Alma"] = {
155036,
346592,
346593,
346594,
346596,
346597,
346598,
346622,
346623,
},
["Destrancando Baú"] = {
155038,
356265,
411436,
},
["Poder da Fortificação"] = {
155040,
},
["Trompa de Guerra do Mestre da Arena"] = {
155042,
155043,
},
["Debug - Garrison - Push Advert to Self - Infirmary Cot"] = {
155044,
},
["Evocar Filhote Lobo do Gelo"] = {
155045,
},
["Interact Spell"] = {
155046,
155071,
},
["Cosmetic - Arakkoa Scout Carrying Frostwind Rock A01"] = {
155048,
},
["Investida do Gladiador"] = {
155054,
417940,
417941,
},
["Poço de Magma"] = {
155057,
164173,
164177,
164189,
215679,
374545,
374554,
391476,
},
["Rasgar e Despedaçar"] = {
155060,
155061,
155066,
155385,
155515,
155567,
162279,
162283,
162284,
162285,
190177,
204053,
265151,
270979,
1290981,
1290982,
},
["Explosão Sangrenta Frontal"] = {
155063,
},
["Reacender"] = {
155064,
185828,
225814,
253193,
},
["Garra Estripadora"] = {
155065,
},
["Proprietário de Guarnição"] = {
155075,
},
["Rachadura do Chão Vil"] = {
155076,
228656,
228657,
},
["Pancadas Destruidoras"] = {
155077,
155078,
},
["Fatia do Inferno"] = {
155080,
158953,
},
["Evocar Aranha de Gelo"] = {
155082,
},
["Removendo Garrote de Escravo"] = {
155083,
},
["Cosmetic - Sit (Anim Kit)"] = {
155085,
},
["Draenei Camp Explosion (Flag Quest)"] = {
155086,
},
["Play Client-Side Scene: Draenei Camp Explosion (Beach)"] = {
155087,
},
["Marisco Gigante de Draenor"] = {
155089,
},
["Evocar Mãe de Caudafria"] = {
155090,
},
["Summon Found Pup 001"] = {
155091,
},
["Lâmina do Iniciado"] = {
155092,
},
["Summon Found Pup 002"] = {
155093,
},
["Summon Found Pup 000"] = {
155094,
},
["Exclamação Amarela"] = {
155096,
155098,
196230,
196231,
},
["Raiva de Gronn"] = {
155097,
155099,
},
["Libertando"] = {
155103,
159378,
170436,
178389,
188455,
188462,
189457,
194321,
207930,
222387,
222693,
253096,
254830,
254869,
254991,
257256,
257991,
258632,
260624,
276750,
276760,
294518,
296317,
297416,
300656,
302472,
312914,
317764,
319761,
327913,
330821,
332317,
338710,
342127,
345965,
348919,
354178,
360445,
369194,
369389,
369390,
369440,
370089,
371064,
374888,
374951,
375292,
376242,
385177,
386807,
430638,
430809,
433001,
433596,
445796,
449497,
457538,
468614,
473832,
474643,
474646,
1222952,
1234215,
1235167,
1254397,
1259357,
1272843,
1280243,
1288072,
1313207,
},
["Tempestade de Alma"] = {
155105,
155106,
155109,
1288806,
1288872,
1288880,
1288896,
1288897,
1288907,
1288939,
1288948,
},
["Holograma Pessoal"] = {
155111,
162214,
},
["Segada"] = {
155112,
155115,
},
["Debug - Garrison - Fullfill  Need Value: Converse"] = {
155116,
},
["Debug - Garrison - Face Me if Not Sitting"] = {
155120,
},
["Debug - Garrison - Get Sit State"] = {
155121,
},
["Salvando um Volen"] = {
155122,
},
["Volen Assustado Resgatado ou Morto"] = {
155124,
},
["Aura da Corda de Escalada"] = {
155125,
},
["Corda de Escalada"] = {
155126,
},
["Correntes do Cativeiro"] = {
155136,
},
["Play Client-Side Scene: Telescope Orgrim"] = {
155137,
155477,
156010,
156142,
},
["Aranhas"] = {
155139,
},
["<Cavalinho de Piscina>"] = {
155142,
},
["Debug - Garrison - Target Stays in Place, 5 seconds"] = {
155143,
},
["Rafting Visual (Cavalinho de Piscina)"] = {
155144,
},
["Subjugados"] = {
155147,
},
["Caos Térmico"] = {
155149,
1247729,
1247730,
},
["Debug - Garrison - Face You if Not Sitting"] = {
155151,
},
["Marca do Catador de Flores"] = {
155154,
},
["Destrancar Jaula de Filhote"] = {
155155,
},
["Summon Named Frostwolf 001"] = {
155156,
},
["Update Phases/Remove Spirit World Debuff"] = {
155162,
},
["Escudo da Terra Reativo"] = {
155171,
155173,
156966,
},
["Cosmetic (Dead)"] = {
155184,
},
["Contenção"] = {
155185,
155265,
155266,
155267,
224182,
263894,
272896,
272897,
304179,
370656,
1231675,
1259245,
},
["Cauterizar Feridas"] = {
155186,
},
["Uivo Bravio"] = {
155198,
155208,
},
["Dispositivo de Supressão"] = {
155203,
},
["Desacorrentar Protodraco"] = {
155205,
},
["Batida Estremecedora"] = {
155206,
279438,
279439,
393406,
393419,
393420,
393436,
393437,
393472,
456942,
},
["Remover Invisibilidade"] = {
155210,
},
["Evocar Amálgama das Trevas"] = {
155212,
155227,
},
["Suicide (No Log, Wood Burst)"] = {
155214,
},
["Destruindo Suprimentos de Mineração"] = {
155218,
},
["Sementes de Dissonância"] = {
155219,
155220,
},
["Fundido"] = {
155223,
155224,
155225,
},
["Lobo Solitário"] = {
155228,
164273,
295390,
},
["Palma de Avalanche"] = {
155230,
},
["Corrupção Removida"] = {
155231,
155232,
},
["Adormecido"] = {
155233,
160641,
180159,
305362,
327456,
335864,
336357,
373634,
387456,
390297,
392094,
392199,
392201,
392202,
392204,
426987,
426988,
1235986,
1246379,
1246822,
},
["Tormenta Anímica"] = {
155234,
155258,
155261,
155293,
155303,
155350,
},
["Play Client-Side Scene: Flowerpicker Homage"] = {
155237,
},
["Temperado"] = {
155240,
},
["Pistão Esquerdo"] = {
155243,
},
["Flowerpicker Homage - Talador"] = {
155244,
},
["Flowerpicker Homage - Frostfire Ridge"] = {
155249,
},
["Flowerpicker Homage - Gorgrond"] = {
155250,
},
["Flowerpicker Homage - Nagrand"] = {
155251,
},
["Flowerpicker Homage - Shadowmoon Valley"] = {
155252,
},
["Flowerpicker Homage - Spires of Arak"] = {
155253,
},
["Flowerpicker Homage - Tanaan Jungle"] = {
155254,
},
["Pistão Direito"] = {
155255,
},
["Evocar Rakla"] = {
155257,
},
["Atacando Invisível"] = {
155262,
},
["Espíritos Auspiciosos"] = {
155271,
},
["Machado Vingativo"] = {
155279,
155292,
},
["Coração da Fornalha"] = {
155288,
},
["Soco no Chão"] = {
155294,
},
["Queimando Cadáver"] = {
155298,
},
["Kaz Visuals"] = {
155302,
},
["Cadáver Queimado"] = {
155304,
194072,
251596,
},
["Award Loot - PvP - Battleground - Winner - Gold"] = {
155306,
},
["Award Loot - PvP - Battleground - Loser - Bronze"] = {
155307,
},
["Colocar Carga Explosiva"] = {
155308,
},
["Evocar Kaz"] = {
155309,
},
["Pedra do Xamã: Tocado pelo Fogo"] = {
155313,
155315,
},
["NLC Aura Test"] = {
155316,
},
["Tocado pelo Fogo"] = {
155317,
},
["Arroto Ígneo"] = {
155319,
155322,
},
["Implacável"] = {
155320,
155321,
155823,
173538,
200853,
200875,
201009,
221419,
280731,
370086,
383290,
383292,
386332,
393967,
393968,
1248169,
1249646,
},
["Batida Petrificante"] = {
155323,
155326,
155798,
},
["Rubble Open Visual"] = {
155324,
},
["Poça de Fogo"] = {
155325,
},
["Arroto de Fogo"] = {
155328,
161914,
161915,
162088,
163421,
163423,
170460,
170463,
},
["Pedra do Xamã: Tocado pelo Gelo"] = {
155333,
155334,
},
["Tocado pelo Gelo"] = {
155335,
397441,
},
["Fortitude Ôgrica"] = {
155337,
},
["Explosão da Carga Explosiva"] = {
155338,
},
["Fúria dos Ventos Cortantes"] = {
155339,
},
["Pedra do Xamã: Fúria dos Ventos Cortantes"] = {
155343,
155344,
},
["Pedra do Xamã: Fortitude Ôgrica"] = {
155345,
155346,
},
["Bênção do Lobo Descoberta"] = {
155348,
},
["Tochas"] = {
155349,
},
["Espírito do Lobo Descoberto"] = {
155351,
},
["Fúria dos Ventos Cortantes Descoberta"] = {
155352,
},
["Fortitude Ôgrica Descoberta"] = {
155353,
},
["Tocado pelo Fogo Descoberto"] = {
155354,
},
["Tocado pelo Gelo Descoberto"] = {
155355,
},
["Corrente de Chamas"] = {
155356,
},
["Desmoronamento das Minas Draeneicas Queda da Poeira"] = {
155359,
},
["Lançar Fertilizante"] = {
155372,
},
["Fole"] = {
155373,
},
["Talador 6.x: JLR - Side Quest - Jorune Mine - Intro Sequence Flag Quest"] = {
155374,
},
["Marca do Caçador de D'kaan"] = {
155386,
},
["Frasco de Agilidade de Draenor"] = {
155396,
},
["Cauterização"] = {
155419,
389487,
},
["Follow The Tracks: Area Trigger Dummy to D'kaan"] = {
155420,
},
["Face Random Non-Tank"] = {
155423,
155603,
},
["General Trigger 77"] = {
155425,
155431,
155434,
275118,
},
["Survey The Battlefield: Play Scene"] = {
155428,
},
["Correntes Incineradoras"] = {
155429,
},
["Correntes Incineradoras - Puxar"] = {
155430,
},
["Lançar Barril"] = {
155437,
156282,
334334,
},
["Barco de Ferro"] = {
155439,
},
["Cápsula se aproximando"] = {
155440,
160773,
165666,
179581,
},
["Refinar Meteorito"] = {
155445,
},
["Sombrafolha"] = {
155446,
164676,
},
["Presa de Elekk Blindado"] = {
155447,
},
["Cogumelo do Destino"] = {
155449,
},
["Evocar Fogos"] = {
155453,
},
["Fúria da Montanha"] = {
155454,
155456,
155457,
155656,
},
["Incineration Chains - Explosion"] = {
155455,
},
["Astúcia do Lobo"] = {
155458,
155565,
},
["Espírito do Rylak"] = {
155459,
},
["Fúria do Elekk"] = {
155460,
163247,
},
["Coração de Fenoceronte"] = {
155462,
},
["Profanador"] = {
155463,
237683,
},
["Into the Boneslag: Abandon"] = {
155464,
},
["After Them!: Abandon"] = {
155465,
},
["Ignição da Alma"] = {
155469,
155470,
155472,
345211,
345214,
345251,
369197,
369215,
423611,
},
["Generic - Summons Transfer Threat to Demon Creator"] = {
155473,
},
["Sawpeggio OLD"] = {
155478,
155479,
155483,
},
["Ride Dethroller - Teleport"] = {
155481,
},
["Cavalgar Vendemorte"] = {
155482,
},
["Esquilo Fervido no Caos"] = {
155485,
},
["Laminosserra ao Céu"] = {
155490,
155491,
},
["Exposição de Orgrim"] = {
155495,
},
["Concede 99 de Mana"] = {
155496,
},
["Estilhaço Superaquecido"] = {
155497,
155499,
155500,
155501,
155502,
155503,
156823,
},
["Soro Rejuvenescedor"] = {
155498,
161203,
188938,
326376,
326377,
},
["Quebrador de Costelas"] = {
155510,
},
["Generic - 2H Melee Instakill"] = {
155516,
},
["Quebrador de Espinha"] = {
155518,
155519,
156113,
156130,
156144,
156163,
},
["Lutar Contra Orgrim"] = {
155533,
},
["Regeneração de Raiva"] = {
155534,
173204,
},
["The Iron Front: Flavor Area Trigger Summon Iron Front Survivor"] = {
155535,
},
["Generic - Timer Aura - 2 Seconds"] = {
155536,
},
["Ímpeto Destruidor"] = {
155539,
240928,
240948,
240951,
},
["Sacudir o Mundo"] = {
155540,
},
["Vindicator Maraad: Dummy Attack w/Knockback"] = {
155544,
},
["Emanações Sombrias"] = {
155545,
},
["Iron Horde Raider: Maraad's Attackers Attack"] = {
155546,
},
["Armadura Aprimorada de Ketya"] = {
155551,
},
["Prevenção de Spam"] = {
155552,
},
["Desativar Retalhador de Ferro"] = {
155553,
},
["Caixa Clicável"] = {
155554,
212286,
279597,
},
["Orgrim Muda de Fase"] = {
155559,
},
["Correntes de Orgrim"] = {
155560,
},
["Aura de Fracasso"] = {
155562,
167451,
217247,
},
["Bastion Rise: Client-Side Incoming Event to Maraad"] = {
155566,
},
["Evocar Lobo Brasa"] = {
155570,
},
["Saltar pra Fora da Lava"] = {
155571,
},
["Ataque de Yrel"] = {
155573,
},
["Aura de Yrel"] = {
155574,
},
["Guardião de Eluna"] = {
155578,
213680,
},
["Inspiração Lunar"] = {
155580,
155627,
},
["Escravo do Caos"] = {
155591,
},
["The Ascent - Clean up (self)"] = {
155602,
},
["Infusão de Chamas"] = {
155604,
155650,
155653,
155657,
341399,
341401,
391018,
391247,
1293971,
1298489,
},
["Flame Vault - Effects"] = {
155608,
},
["Cosmetic Lava"] = {
155609,
},
["Brasas Perseguidoras"] = {
155610,
155611,
},
["Fire Trap - Effect"] = {
155626,
},
["Cosmetic - Camouflage State"] = {
155632,
},
["Espírito da Raiva"] = {
155636,
},
["Esmagar Barreira"] = {
155637,
},
["Cosmetic Explosion"] = {
155638,
},
["Abandonar missão"] = {
155639,
155642,
155660,
156518,
161170,
163161,
163396,
163406,
163449,
165527,
165528,
165539,
165541,
168936,
169602,
172137,
176618,
176621,
176733,
176737,
178400,
210454,
210455,
211274,
211275,
211598,
211599,
214310,
214365,
214367,
216321,
217388,
218024,
219651,
220474,
221624,
221848,
221849,
221897,
222013,
222055,
222096,
222161,
222184,
222246,
222301,
222315,
223167,
223323,
223489,
225180,
},
["Durotan Adentra Pedramalho"] = {
155640,
},
["Moscas de Elekk"] = {
155645,
},
["Reação de PNJ"] = {
155647,
},
["Batida de Peito"] = {
155649,
155695,
155842,
155844,
155845,
},
["Construtor de Raiva"] = {
155654,
},
["Red CTF Flag Visual"] = {
155655,
},
["Vestindo a Máscara"] = {
155658,
155678,
},
["Libertar Escravo"] = {
155666,
},
["Debug - Garrison - Create Object, Wanted Poster"] = {
155667,
},
["Punição Destrutiva"] = {
155673,
169158,
280155,
},
["Germinação"] = {
155675,
},
["Generic Mount-Pet Love Trigger"] = {
155676,
230419,
230420,
230421,
230422,
241120,
241135,
241137,
241138,
241143,
},
["Substituir Morte por Afogamento"] = {
155677,
},
["Rugido Devastador"] = {
155681,
155691,
155703,
155727,
155730,
155735,
155742,
157960,
157967,
157968,
157969,
157970,
158855,
158856,
158857,
158860,
158862,
158864,
158923,
158924,
170170,
170173,
},
["enchant gloves - test"] = {
155692,
},
["Gatilho de Área da Estrela de Ferro"] = {
155693,
},
["Launch Talador Iron Horde Finale Scenario"] = {
155696,
},
["Acorrentar Orgrim"] = {
155698,
},
["Semeando a Terra"] = {
155699,
},
["Target Vehicle"] = {
155702,
},
["Lâmina Repicadora"] = {
155705,
155711,
},
["We Need Three Things: Black Powder Trail - Scene Aura"] = {
155717,
},
["Desembarcar do Trem"] = {
155719,
156164,
163827,
},
["Ciclone Ferronero"] = {
155720,
155721,
155728,
166149,
},
["Núcleo de Magma"] = {
155723,
},
["Capturar Orgrim"] = {
155724,
},
["Tuurem Explosion (Flag Quest)"] = {
155725,
},
["Play Client-Side Scene: Tuurem Explosion"] = {
155726,
},
["Salto do Núcleo de Lava"] = {
155732,
},
["Poça de Escória"] = {
155738,
155743,
163532,
},
["Corvo Medonho"] = {
155741,
},
["Cristal Apexis Carregado"] = {
155744,
},
["Filhote Medonho"] = {
155748,
},
["General Trigger 45 (Target Self and Summons)"] = {
155749,
},
["Cancelar Evocar Retalhador de Ferro Ativado"] = {
155750,
166076,
},
["Magma Primevo"] = {
155754,
},
["Carga Apexis"] = {
155755,
},
["Conversa de Hadggar e Durotan"] = {
155761,
},
["Estouro de Lava Ancestral"] = {
155763,
},
["Evocar Alma"] = {
155768,
306214,
306236,
306243,
310409,
310410,
318327,
},
["Concede 49 de Mana"] = {
155770,
},
["Criar Dispositivo de Supressão"] = {
155771,
},
["Debug - Garrison - NPC Takes Break - Current Target"] = {
155775,
},
["Evocar Lobos Brasa"] = {
155776,
},
["Rejuvenescer (Germinação)"] = {
155777,
419205,
},
["Automedo da Vida Selvagem"] = {
155778,
},
["Bocarra Sombria"] = {
155779,
155781,
197383,
1227814,
},
["Debug - Garrison - NPC Takes Break - Self Target"] = {
155780,
},
["Maestria: Guardião da Natureza"] = {
155783,
159195,
},
["Self Destruction: Trigger Scene Advance"] = {
155787,
},
["Gêiser de Lava"] = {
155789,
155792,
216373,
216385,
216407,
402985,
403365,
403367,
},
["Arremetida Retalhadora"] = {
155794,
155830,
155840,
155841,
155843,
160796,
173878,
173879,
},
["Evocar Estilhaços de Escória"] = {
155799,
155800,
},
["Debug - Garrison - Push Need - 1-Shot, Despawn"] = {
155801,
},
["Debug - Garrison - Push Need - 1-Shot, Comfort"] = {
155806,
},
["Evocar Kaduz"] = {
155808,
},
["Iniciar Análise dos Dados"] = {
155811,
},
["Transition: Kaz leaving Stonemaul"] = {
155812,
},
["Ver Tortura"] = {
155813,
},
["Recrutamento de Ferro"] = {
155817,
},
["Queimaduras Abrasadoras"] = {
155818,
159182,
161813,
161823,
456782,
},
["Ímpeto da Fome"] = {
155819,
165127,
},
["Estilhaços de Escória"] = {
155821,
},
["Dummy Consume Blackrock Spell"] = {
155822,
},
["Visões do Caos"] = {
155825,
155828,
155829,
155831,
240103,
240104,
},
["Evocar Romuul"] = {
155833,
},
["Pelo Eriçado"] = {
155835,
204031,
362723,
362725,
},
["Estrelita de Ferro"] = {
155838,
},
["Vítimas do Fogo"] = {
155839,
},
["Banir Samaara"] = {
155846,
},
["Evocar Kyresh"] = {
155851,
},
["Capacete de Mergulho de Pele de Sapo"] = {
155853,
},
["Aumentos no Nível de Calor"] = {
155855,
},
["Criar Minério da Rocha Negra"] = {
155856,
155857,
155859,
},
["Consumir Minério da Rocha Negra"] = {
155862,
},
["Borisari Quest Accept"] = {
155863,
},
["Protótipo de Granada Pulsante"] = {
155864,
165190,
165191,
165194,
165195,
165206,
},
["Giro Devastador"] = {
155865,
206851,
219114,
},
["Velen's Staff - PH MODEL"] = {
155867,
},
["Evocar Cajado de Velen"] = {
155871,
155896,
155904,
155914,
},
["Brilho do Saque"] = {
155876,
265052,
265054,
},
["Lírio da Sombra"] = {
155877,
},
["Evocar Imagem de Velen"] = {
155880,
},
["RKS Dummy Effect Periodic Aura A"] = {
155882,
},
["RKS Dummy Effect Periodic Aura B"] = {
155883,
},
["RKS Dummy Effect Periodic Aura C"] = {
155884,
},
["Sabotage War Machine 02 - Dummy"] = {
155886,
},
["Velen Carregando"] = {
155891,
},
["No NPC Damage Below Override Points%"] = {
155893,
352930,
},
["Evocar Maraad"] = {
155894,
155941,
161665,
164797,
165800,
172898,
178326,
},
["Colisão Sísmica"] = {
155897,
},
["Fúria Rolante"] = {
155898,
155900,
174183,
},
["Expele Escória Instável"] = {
155907,
155908,
155916,
},
["Ataque de Lava"] = {
155909,
155963,
},
["Explosão de Escória Instável"] = {
155910,
155923,
},
["Arcano Potencializado"] = {
155911,
177603,
241460,
241462,
1286727,
},
["Permitir Lançamento de Torrente Derretida"] = {
155912,
},
["Mina de Linha da Horda de Ferro"] = {
155918,
155919,
},
["Incandescer"] = {
155921,
168615,
168616,
168617,
168648,
175903,
175904,
185835,
221397,
221399,
225815,
252585,
432440,
432442,
432450,
433362,
444016,
444017,
445740,
},
["Correntes Cortantes"] = {
155928,
},
["Rampa de Vento B"] = {
155929,
},
["Launch Quest - The Iron March"] = {
155931,
},
["The Prototype: Summon Hansel Actor"] = {
155933,
},
["Vídeo Final"] = {
155940,
176892,
177097,
177100,
177106,
177107,
},
["Limbflayer Stabbing Scenes"] = {
155944,
},
["Darkness Falls Completion"] = {
155953,
},
["Darkness Falls Completion Event"] = {
155954,
},
["Estado Sagrado de Velen"] = {
155958,
},
["Rampa de Vento C"] = {
155964,
},
["Rampa de Vento D"] = {
155965,
},
["Rampa de Vento E"] = {
155966,
},
["Rampa de Vento L"] = {
155968,
},
["Rampa de Vento M"] = {
155969,
},
["Rampa de Vento R"] = {
155970,
},
["Rampa de Vento T"] = {
155971,
},
["O Front de Ferro: Explosão de Barril de Pólvora"] = {
155973,
},
["Debug - Garrison - Population, Remove People and Props"] = {
155975,
},
["Summon Thaelin Suit Transition"] = {
155979,
},
["To the Garrison - Clean Up"] = {
155980,
},
["Summon Suit Transition"] = {
155981,
},
["Summon Suit Guardian"] = {
155982,
},
["Spear Arm Visual"] = {
155983,
},
["Caixote Aberto"] = {
155986,
},
["Maintain Summon: The Suit Guardian"] = {
155988,
},
["Esmagamento Estilhaçador"] = {
155992,
158053,
159142,
165944,
168766,
301135,
301145,
301146,
301148,
301150,
301156,
302964,
343911,
408969,
408972,
408973,
1218457,
},
["Proteção da Estrela Negra"] = {
155993,
},
["Placas Ardentes"] = {
155994,
161570,
162538,
162545,
},
["Prensas de Estampagem"] = {
155995,
160143,
160346,
160578,
160718,
174826,
178334,
},
["Create Dust Sample"] = {
155999,
},
["Corrente do Braço da Lança"] = {
156005,
},
["Give Boss Kill Credit"] = {
156014,
},
["Olhar Rompedor"] = {
156015,
156017,
},
["Ruptering Gaze Cosmetic"] = {
156019,
158242,
},
["Create Garrison: Shadowmoon Valley Alliance"] = {
156020,
},
["Luz de Ata'luur"] = {
156021,
},
["Revés Triplo"] = {
156022,
156023,
156027,
},
["Lançar Bombas de Escória"] = {
156030,
156031,
156033,
156034,
156991,
156996,
156997,
156998,
156999,
159179,
},
["Bomba de Escória"] = {
156032,
156035,
156036,
156037,
156044,
156053,
156057,
157015,
176133,
},
["Larga o Martelo"] = {
156038,
156039,
156040,
},
["Chamado das Sombras"] = {
156041,
156048,
331993,
},
["Escoriado"] = {
156047,
156420,
156548,
157018,
157322,
},
["Dar item - Lança Farpada do Senhor do Trovão"] = {
156049,
},
["Racha-Míssil de Olhatorto"] = {
156050,
156055,
},
["Cosmetic - Dark Portal"] = {
156051,
},
["Oglethorpe's Missile Splitter (DND)"] = {
156052,
},
["Cosmetic - Shadow Beam - Duskfall Island"] = {
156054,
},
["Buraco para Escória"] = {
156056,
156065,
157021,
},
["Chute Brutal"] = {
156058,
174758,
176194,
176688,
198549,
319167,
},
["Megawatt Filament (DND)"] = {
156059,
},
["Filamento de Megawatt"] = {
156060,
156061,
162203,
},
["Frasco de Agilidade Draenoriano Maior"] = {
156064,
156569,
},
["Frasco Draenoriano de Versatilidade"] = {
156067,
},
["Canal Arcano"] = {
156068,
174998,
189573,
190953,
194229,
220439,
224431,
224434,
224861,
229527,
237383,
261633,
305886,
468595,
},
["Frasco de Aceleração de Draenor"] = {
156069,
},
["Frasco de Intelecto Draenoriano"] = {
156070,
156563,
},
["Frasco de Força Draenoriano"] = {
156071,
156564,
},
["Frasco de Versatilidade Draenoriano"] = {
156072,
},
["Frasco de Agilidade Draenoriano"] = {
156073,
156561,
},
["Frasco de Armadura de Draenor"] = {
156074,
156567,
162289,
},
["Gambiarra do Thaelin"] = {
156075,
},
["Você pode evocar a Gambiarra do Thaelin"] = {
156076,
177844,
},
["Frasco de Vigor Draenoriano"] = {
156077,
156568,
},
["Frasco de Aceleração de Draenor Maior"] = {
156078,
},
["Frasco de Intelecto Draenoriano Maior"] = {
156079,
156571,
},
["Frasco de Força Draenoriano Maior"] = {
156080,
156572,
},
["Frasco Draenoriano de Versatilidade Maior"] = {
156081,
},
["Frasco de Espírito de Draenor Maior"] = {
156082,
},
["UNUSED"] = {
156083,
156481,
156562,
156565,
156566,
156570,
156573,
156574,
156575,
255613,
281918,
296929,
311807,
316282,
316284,
316289,
316290,
316293,
316294,
316430,
316431,
322558,
336831,
1239280,
1239686,
},
["Frasco de Vigor Draenoriano Maior"] = {
156084,
156576,
},
["Ritual de Ango'rosh"] = {
156087,
},
["Evocar Grimório da Vinculação"] = {
156092,
},
["Explosão de Bomba de Piche"] = {
156101,
157004,
},
["Evocar Grimório de Ango'rosh"] = {
156102,
},
["Arremesso Empalador"] = {
156107,
156110,
156111,
156141,
168269,
168273,
168274,
175013,
},
["Vagem de Esporo Gasoso"] = {
156108,
},
["Sombras Convulsas"] = {
156109,
156112,
156214,
176874,
216106,
216107,
},
["Cosmetic - Red Beam"] = {
156117,
},
["Leash Aura"] = {
156118,
},
["Esporos Gasosos"] = {
156119,
156133,
156159,
},
["Evocar Espírito Ôgrico"] = {
156121,
},
["Cosmetic - Blue Beam"] = {
156124,
},
["Gancho de Carne"] = {
156125,
156127,
212470,
212528,
212540,
221226,
221231,
221232,
221239,
221462,
221463,
248148,
248151,
257340,
257342,
257348,
257354,
257367,
257394,
257405,
257431,
257434,
275107,
279370,
282065,
301820,
320208,
320314,
320317,
321102,
322548,
322560,
322681,
327028,
327041,
327088,
327461,
327463,
327952,
334606,
454544,
},
["Encolhedor de Mundo"] = {
156132,
162206,
},
["O Cutelo"] = {
156143,
156147,
},
["Submerso + Crescer 30%"] = {
156145,
},
["Trepadeira Selvagem"] = {
156148,
156149,
},
["Pensamentos Fluentes"] = {
156150,
},
["O Amaciador"] = {
156151,
},
["Feridas Torrentes"] = {
156152,
156153,
158341,
},
["Poder de Ango'rosh"] = {
156154,
},
["[DND] Shadowy Ghost Visual - Custom Talador"] = {
156155,
},
["Cutilada Saltadora"] = {
156160,
156171,
156197,
156257,
},
["Forçar Reação"] = {
156161,
177138,
268484,
273393,
398826,
},
["Conversa entre Hadggar e Maraad"] = {
156166,
},
["Queimar Cadáveres"] = {
156167,
156168,
160852,
},
["Scenario Queue/Kill Credit: Speak to Khadgar"] = {
156169,
},
["Rocha Negra Vomitada"] = {
156177,
156179,
156186,
156203,
},
["Debug - Garrison - Create Object, Lumberjack, wood"] = {
156183,
},
["Summon Remnants Controller"] = {
156188,
},
["Encontrar Fera"] = {
156190,
},
["Cosmetic - Large Fire 6FX"] = {
156191,
},
["Investir na Fera"] = {
156192,
},
["Evocar Restos"] = {
156193,
},
["Cosmetic - Large Fire 6FX 2.00"] = {
156196,
},
["Debug - Garrison - Port to Target"] = {
156200,
},
["Shadowy Ghost Cosmetic Spawn Spell Blue"] = {
156204,
},
["Evocar Presalva"] = {
156205,
},
["Evocar Espreitanoite"] = {
156206,
},
["Sombra Duradoura"] = {
156210,
156218,
382524,
385960,
386081,
453984,
},
["Runa Ativa"] = {
156219,
426323,
426330,
},
["Debug - Garrison - Create Townie, Lumberjack"] = {
156221,
},
["Damaged Tanked Cosmetic"] = {
156224,
},
["Tanque Danificado"] = {
156226,
156227,
156229,
156230,
156231,
156232,
158002,
},
["Ira Arcana"] = {
156234,
156238,
156239,
160369,
160370,
163968,
178419,
302270,
},
["Prefight Cosmetic Boss Aura"] = {
156237,
},
["Torrente Ácida"] = {
156240,
156243,
156297,
156300,
156309,
156324,
160465,
},
["Prefight Cosmetics - Stalker Periodic Aura - MRN"] = {
156255,
},
["Tank Boom"] = {
156260,
},
["Screen Effect"] = {
156262,
210528,
213294,
},
["Atualizar Auras de Fase e Zona"] = {
156263,
},
["Barril Explosivo Cabum"] = {
156265,
},
["Olha o Barril!"] = {
156267,
156271,
156272,
156273,
156275,
156276,
},
["Ore Visual"] = {
156268,
347296,
347297,
347583,
347586,
347587,
347590,
347592,
},
["Colisão de Minério"] = {
156269,
347298,
347352,
347582,
347585,
347588,
347589,
347591,
},
["Disparar Rifle"] = {
156270,
360804,
365425,
416162,
1228037,
1233855,
},
["Repreendendo"] = {
156274,
164684,
},
["Repreendido"] = {
156281,
166385,
},
["Lançar Campeão"] = {
156284,
},
["Faxina"] = {
156286,
},
["Chest-Bump NPC"] = {
156298,
156299,
},
["Morteiro Rocha Negra"] = {
156301,
160963,
166084,
},
["Impacto de Estilhaço"] = {
156303,
160943,
166675,
166676,
167516,
168910,
170750,
176283,
177001,
221357,
221358,
221432,
221433,
221438,
247923,
247927,
247929,
247932,
247939,
247944,
247949,
251223,
251224,
255641,
268222,
268223,
268224,
273778,
283868,
283869,
465089,
},
["Batidão"] = {
156305,
424086,
1307116,
},
["Desordem de Ferro"] = {
156307,
156308,
},
["Choque de Lava"] = {
156310,
273448,
273449,
273453,
},
["Chest-Bump VFX Stalker"] = {
156313,
156315,
156316,
},
["Force Player to Cast Rope"] = {
156317,
},
["Spear Throw - Rope"] = {
156318,
},
["Seta Cauterizante"] = {
156323,
160140,
160177,
},
["Asas Demoníacas"] = {
156326,
},
["Mod Scale 10-30%"] = {
156328,
},
["Armar Explosivo"] = {
156329,
156360,
156361,
156362,
156364,
},
["Skall Trigger"] = {
156331,
},
["Guiando Veículo"] = {
156336,
},
["Mamãe?"] = {
156339,
156342,
},
["Dummy to Confused Peachick"] = {
156343,
},
["Capacete de Mergulho de Grommar"] = {
156344,
},
["Escafandro de Grommar"] = {
156347,
156353,
},
["Bomba Vulcânica"] = {
156348,
156349,
156413,
458651,
458657,
458659,
},
["Estilhaço da Rocha Negra"] = {
156357,
160996,
},
["Central do Carrilcruel"] = {
156363,
161181,
161287,
164736,
164739,
166293,
166324,
166328,
166329,
166583,
167027,
167030,
167042,
167044,
167045,
167046,
167591,
171568,
171756,
171774,
171941,
174940,
174941,
178417,
178494,
178745,
178746,
178747,
178799,
178800,
179033,
387282,
387287,
387366,
},
["Cosmetic"] = {
156365,
159522,
179296,
179300,
191722,
276983,
279498,
279592,
279594,
279601,
279602,
280326,
280597,
280925,
280998,
281040,
281348,
281401,
281421,
281434,
313317,
313328,
396723,
397075,
397492,
398071,
398072,
398073,
429361,
472404,
472405,
472411,
472412,
472413,
472414,
472415,
472418,
472419,
472420,
1215152,
1215638,
1215788,
1215851,
1216115,
1216128,
1216888,
1216889,
1223181,
1223185,
1249175,
},
["Redemoinho de Sangue"] = {
156366,
},
["Vórtice de Sangue"] = {
156367,
164881,
164883,
165151,
},
["Thunderlord Outer Barrier Credit"] = {
156372,
},
["Estilhaço Explosivo"] = {
156374,
156388,
156390,
160453,
},
["Cosmetic - Chains (Base -> Breath) - Breaks On Combat"] = {
156376,
},
["Exercise: Force Cast"] = {
156378,
},
["Explosão de Mina de Proximidade"] = {
156380,
},
["Transferência de Essência"] = {
156381,
244494,
252776,
252777,
366744,
366749,
},
["Choca-nervos"] = {
156385,
156387,
156389,
},
["Play Yuuri Scene"] = {
156394,
},
["Test Cup Visual"] = {
156397,
},
["Revés de Ferro"] = {
156398,
},
["Explosão da Sala de Suprimentos"] = {
156399,
},
["Escória Derretida"] = {
156400,
156401,
156825,
177377,
229394,
229395,
403040,
403043,
427729,
},
["OBLITERAÇÃO"] = {
156406,
156439,
175139,
},
["Lançador de Campo Minado"] = {
156407,
},
["Bomba Potente"] = {
156408,
156409,
},
["Mina de Proximidade Armada"] = {
156416,
},
["Poção de Agilidade Draenoriana"] = {
156423,
156577,
},
["Demolição"] = {
156425,
156448,
156451,
156452,
156454,
156455,
156458,
156496,
156497,
295987,
307737,
307923,
329033,
},
["Poção de Intelecto Draenoriana"] = {
156426,
156578,
},
["Impulso Robótico"] = {
156427,
},
["Poção de Força Draenoriana"] = {
156428,
156579,
},
["Poção de Versatilidade Draenoriana"] = {
156430,
156580,
},
["Debug - Garrison - Create Townie, Alchemist"] = {
156431,
},
["Poção de Mana Canalizado Draenoriana"] = {
156432,
156581,
},
["Debug - Garrison - Create Object, Alchemist - Chair"] = {
156433,
},
["Debug - Garrison - Create Object, Alchemist - Use Standing"] = {
156434,
},
["Evocar Espreitadora Peçonhenta Negragulha"] = {
156435,
156911,
},
["Poção de Mana Draenoriana"] = {
156436,
156582,
},
["Impulso Estonteante"] = {
156437,
},
["Tônico Curativo"] = {
156438,
172540,
},
["Demolition Random"] = {
156440,
},
["Demolition Player"] = {
156441,
},
["Demolition Falloff"] = {
156442,
},
["Evocar Peçonhenta de Negragulha"] = {
156443,
},
["Impacto de Microondas"] = {
156444,
},
["Poção de Rejuvenescimento Draenoriana"] = {
156445,
156584,
},
["Teia de Peçonha de Negragulha"] = {
156447,
},
["Hipermíssil Perfurante"] = {
156450,
},
["Cordas do Mascaosso"] = {
156456,
156459,
156462,
156463,
},
["Demolição em Massa"] = {
156460,
156479,
156503,
},
["Ilusões Intoxicantes"] = {
156461,
},
["Ressonância Destrutiva"] = {
156467,
156469,
156639,
156673,
156734,
156799,
156800,
156923,
156941,
159200,
160342,
164074,
174106,
174116,
178410,
178413,
},
["Prisão de Sanguinávido"] = {
156468,
},
["Energia Infernal"] = {
156470,
},
["Evocar Aberração Arcana"] = {
156471,
164318,
},
["Chacina"] = {
156472,
156619,
175315,
175321,
202922,
244106,
244122,
329875,
329906,
356924,
356925,
458752,
459269,
459283,
},
["Ignição Elétrica"] = {
156473,
156474,
},
["Pilha de Destroços"] = {
156480,
296110,
429490,
429494,
429495,
},
["Personalidade Magnética"] = {
156482,
156483,
156484,
},
["Erupção Magnética"] = {
156485,
},
["Bomba de Cerco Atrasada"] = {
156489,
158084,
159480,
159481,
159482,
160050,
162286,
174816,
},
["Evocar Lança de Mascaosso"] = {
156490,
},
["Create Reset Area Triggers"] = {
156492,
},
["Lança de Mascaosso"] = {
156495,
},
["Caos da Gravidade"] = {
156499,
156502,
156516,
},
["Cosmetic Spear"] = {
156504,
},
["Visões Aterrorizantes"] = {
156512,
},
["Desparecimento das Ilusões"] = {
156514,
456130,
456131,
456132,
},
["Essência Demoníaca"] = {
156519,
159803,
221431,
221434,
221436,
221437,
229293,
},
["Animar Obliterador"] = {
156525,
},
["Send General Trigger 7"] = {
156526,
},
["Animar Obliterador 2"] = {
156528,
},
["Controle de Labareda"] = {
156532,
},
["Crescimento de Labareda"] = {
156533,
},
["Evocação de Labareda"] = {
156535,
},
["Boss Emote To Player"] = {
156536,
156557,
156558,
},
["Estrela Negra"] = {
156539,
156545,
156551,
178607,
178609,
184540,
369774,
397631,
397632,
397633,
397634,
397635,
397636,
1225405,
1225452,
1225453,
1225473,
1226659,
1226660,
1248134,
1248137,
},
["Cavalgar Gargântua Pálido"] = {
156540,
},
["Ejetar de Gargântua Pálido"] = {
156541,
},
["Suplex Incapacitante"] = {
156542,
156543,
156546,
156547,
156609,
156611,
156612,
156613,
156938,
156971,
},
["Trem em Movimento"] = {
156553,
156554,
165197,
176312,
176822,
176823,
},
["Pedra Filosofal Draenoriana"] = {
156560,
157136,
},
["NÃO USADO"] = {
156583,
160961,
160967,
160976,
160980,
160985,
160988,
163345,
163521,
},
["Óleo de Crescente"] = {
156585,
},
["Caldeirão do Alquimista"] = {
156586,
160434,
161535,
167622,
},
["Catalisador Alquímico"] = {
156587,
168042,
},
["Catalisador Alquímico - Ervígnea"] = {
156588,
},
["Catalisador Alquímico - Papa-mosca"] = {
156589,
},
["Catalisador Alquímico - Florestrela"] = {
156590,
},
["Alquimia Primeva"] = {
156591,
},
["Catalisador Alquímico - Orquídea"] = {
156592,
},
["Catalisador Alquímico - Lótus"] = {
156593,
},
["Livro Queimado"] = {
156594,
},
["Queimar Livro"] = {
156595,
160016,
},
["Debug - Garrison - Create Townie, Laborer"] = {
156597,
},
["Golpes Sanguinários"] = {
156601,
156610,
160222,
},
["Verificar Localização Válida para Labareda"] = {
156602,
156625,
156627,
},
["Dummy Aura"] = {
156603,
156897,
157433,
181028,
181041,
206717,
254798,
271315,
284239,
284240,
310971,
392404,
414940,
},
["Alquimista de Draenor"] = {
156608,
},
["Um Tratado sobre Alquimia de Draenor"] = {
156614,
},
["Evocar Hostil"] = {
156615,
},
["Esmagar Aranita"] = {
156622,
209828,
},
["Aura de Teia Mortal de Aranita"] = {
156623,
},
["Soro de Mutação"] = {
156624,
},
["Bola e Corrente"] = {
156638,
167049,
254966,
327863,
331014,
331165,
331170,
},
["Artefato Ígneo"] = {
156642,
156765,
229352,
229354,
},
["Horrorizado"] = {
156645,
209349,
265350,
343024,
346308,
},
["Rapid Fire Target Visual"] = {
156649,
},
["Lembrança do Lobo do Gelo Veterano"] = {
156654,
},
["Mordida Peçonhenta de Negragulha"] = {
156658,
},
["Aranha Antitoxina"] = {
156664,
},
["Disparo de Ferro"] = {
156666,
156669,
167239,
167365,
168994,
172327,
174177,
174209,
176285,
},
["Blindagem Ferronegro"] = {
156667,
},
["Evocar Helga"] = {
156668,
},
["Evocar Grulk"] = {
156670,
156697,
156700,
156703,
156865,
},
["6675"] = {
156675,
},
["Flecha Elemental"] = {
156677,
},
["Explosão Sangrenta do Tiro na Cabeça"] = {
156679,
},
["Dispositivo Incendiário"] = {
156681,
156683,
156685,
156688,
},
["Interceptação Ígnea"] = {
156686,
},
["Detonação Incendiária"] = {
156687,
},
["Helga Cosmetic"] = {
156690,
},
["Helga Leaves Cosmetic"] = {
156691,
},
["Força o Jogador a Evocar Helga"] = {
156693,
},
["Cancelar Aura"] = {
156696,
156872,
156898,
157407,
157434,
157531,
161264,
161286,
166004,
228755,
228757,
229006,
229444,
229730,
265627,
277759,
305013,
311923,
316589,
317287,
322361,
322524,
325150,
325659,
350727,
360348,
367900,
382213,
391253,
396438,
1231769,
1259611,
},
["Munição Explosiva"] = {
156698,
156728,
156730,
156731,
348497,
},
["Bombardment Tracking Quest Complete"] = {
156699,
},
["Alex Force Skybox Debug"] = {
156707,
},
["Thunderlord Middle Barrier Credit"] = {
156711,
},
["Thunderlord Inner Barrier Credit"] = {
156712,
},
["Dar item - Rylakinho"] = {
156714,
},
["Rylakinho"] = {
156715,
},
["Orb Fixate"] = {
156716,
156721,
},
["Estouro Necrótico"] = {
156718,
313261,
323038,
343165,
343169,
343171,
349861,
416267,
417404,
},
["Evocar Armamentos Encantados"] = {
156724,
156725,
161409,
163644,
},
["Ping Spear Stalker"] = {
156732,
},
["Corrente - Rylakinho"] = {
156735,
158145,
},
["\"Máquina Toupeira, Vá pra Casa!\""] = {
156736,
},
["Out of Bounds -> Frostfire Ridge (Horde)"] = {
156737,
},
["Out of Bounds -> Shadowmoon Valley (Alliance)"] = {
156740,
},
["Lufada Suja"] = {
156741,
246262,
},
["Penas Calcinantes"] = {
156742,
159381,
159382,
1253362,
1253527,
1253528,
},
["Character Upgrade Spell Tier"] = {
156747,
},
["Debug - Garrison - Push Need - 1-Shot, LumberJack - Store Log"] = {
156748,
},
["Debug - Garrison - Push Need - 1-Shot, LumberJack - Store Log - Self"] = {
156749,
},
["GUMM-E"] = {
156756,
},
["Explosão do Laboratório"] = {
156760,
},
["Evocar Novato da Horda de Ferro"] = {
156761,
},
["Laser Defensivo"] = {
156771,
156786,
176565,
},
["Teleporte para Serra Fogofrio"] = {
156773,
},
["Teleporte para Portal Negro, Barreira do Inferno"] = {
156774,
347354,
},
["Dilaceração Etérea"] = {
156776,
},
["Pisantes Flamejantes"] = {
156777,
156778,
173421,
},
["Silenciador Neural"] = {
156779,
},
["Recuperar Fragmento das Almas"] = {
156781,
},
["Debug - Garrison - Remove Need, LumberJack - Store Log - Self"] = {
156782,
},
["Podling Vignette Boss"] = {
156783,
},
["Guarnição - Humano - Carregando Madeira Serrada"] = {
156784,
},
["Obscurecido"] = {
156785,
160131,
267050,
353846,
382799,
412223,
1254758,
1254824,
},
["High Soulpriest Durem Visual"] = {
156787,
},
["Drain Soul Cosmetic"] = {
156792,
156862,
175502,
},
["Evocar Tanque da Horda de Ferro"] = {
156795,
},
["Uncorrupted Spirit Visual"] = {
156797,
156798,
},
["Transbordo"] = {
156802,
156804,
159172,
159173,
159183,
213180,
221772,
224320,
224321,
224323,
224354,
224356,
295346,
},
["Ao Alcance"] = {
156805,
197985,
205698,
235174,
243750,
},
["Periodic Trigger"] = {
156810,
156814,
158447,
182736,
209259,
209271,
215877,
216536,
217479,
217510,
217675,
217872,
223407,
223455,
224455,
225255,
228441,
228499,
228530,
228574,
232765,
251300,
262011,
262079,
},
["Cancel Summon Thrall, Drek'thar, Durotan"] = {
156820,
},
["Pira Infernal"] = {
156824,
},
["Cratera de Escória"] = {
156826,
156827,
},
["Debug - Garrison - Create Townie, Jewelcrafter"] = {
156828,
},
["Na Água"] = {
156830,
281334,
},
["Draenor Scaling Aura"] = {
156832,
},
["Espinhos da Rocha Negra"] = {
156834,
},
["Feixe de Corrupção"] = {
156835,
159437,
229665,
362506,
362507,
},
["Disenchant Visual - Indefinite"] = {
156837,
},
["Debug - Garrison - Push Need - 1-Shot, Laborer - Store Stone - Self"] = {
156847,
},
["Debug - Garrison - Remove Need, Laborer - Store Stone - Self"] = {
156848,
},
["Canal Sônico"] = {
156849,
},
["Guarnição - Humano - Carregando Pedras"] = {
156850,
},
["Demonic Circle Visual"] = {
156860,
},
["Transformação do Suplício"] = {
156863,
},
["Muro de Pedra"] = {
156864,
156931,
156939,
156940,
156946,
156969,
156970,
157008,
157010,
157011,
157012,
161146,
},
["Transformação da Destruição"] = {
156866,
},
["Evocar Habitante de Telmor Desesperado"] = {
156869,
},
["Aplicar Aura"] = {
156870,
156871,
156976,
},
["Evocar Restalaan e Guardas"] = {
156875,
},
["Script Effect"] = {
156876,
},
["Fuzilaria da Rocha Negra"] = {
156877,
156878,
156879,
159289,
173459,
173461,
},
["Evocar Corki"] = {
156884,
},
["Chapinhar Tanque"] = {
156889,
},
["Conjuração de Aura"] = {
156894,
},
["Santa Granada de Mão da Resistência Renovada"] = {
156899,
},
["Evocar Restalaan"] = {
156900,
},
["Sobrecarga de Pressão"] = {
156902,
},
["Fagulhas do Murmúrio"] = {
156904,
},
["Ride Out: Summon Suit Actor Outro"] = {
156905,
},
["Criar Mascote Murmúrio"] = {
156906,
},
["Evocar Guarda 1"] = {
156907,
165615,
},
["Evocar Guarda 2"] = {
156908,
165616,
},
["Foco de Fé"] = {
156910,
295722,
},
["Ride Out: Summon Thaelin Actor Outro"] = {
156912,
},
["Guarnição - Humano - Carregando Lingotes"] = {
156915,
},
["Debug - Garrison - Push Need - 1-Shot, Mining - Store ingots - Self"] = {
156916,
},
["Regulador de Pressão"] = {
156918,
},
["Transformação da Demonologia"] = {
156919,
},
["Semente da Malevolência"] = {
156921,
156924,
166451,
},
["Égide da Alma"] = {
156922,
},
["Erupção de Escória"] = {
156928,
156930,
157029,
389059,
395656,
},
["Helga Entrance Tmer"] = {
156942,
},
["Create Shipment Test"] = {
156944,
},
["Erupção Intensa de Escória"] = {
156948,
157032,
},
["Helga Monta no Gargântua"] = {
156949,
156950,
},
["Guarnição - Lenhador - Largar Madeira Serrada"] = {
156951,
},
["Helga Instant Kill Gargantuan"] = {
156952,
},
["Guarnição - Criar PilhaDeLenha"] = {
156953,
},
["Mina de Replicação"] = {
156957,
},
["Mina de Fortificação"] = {
156958,
},
["Mina de Deslocamento"] = {
156959,
},
["Mina da Base"] = {
156961,
},
["Toque do Caos"] = {
156967,
156968,
169028,
174754,
252475,
286296,
310956,
310959,
310967,
1266856,
},
["Visual de replicação"] = {
156977,
},
["Send General Trigger 333"] = {
156978,
156979,
},
["Runa de Terra Esmagadora"] = {
156980,
156981,
157042,
161807,
161839,
161841,
161923,
162392,
},
["Visual de fortificação"] = {
156982,
},
["Visual de deslocamento"] = {
156983,
},
["Explosão do Ultrabliterador"] = {
156985,
},
["Justiça de Turalyon"] = {
156987,
},
["Percepção de Uther"] = {
156988,
},
["Retidão de Liadrin"] = {
156989,
},
["Verdade de Maraad"] = {
156990,
},
["Romper Selo"] = {
156992,
356221,
},
["Evocar Rasgatripas"] = {
156993,
},
["Restaurar Grelha"] = {
156995,
},
["Arremessar Bombas de Escória"] = {
157000,
},
["Caverna Vil"] = {
157003,
},
["Thunderlord Barricade Destroyed - Inner"] = {
157009,
},
["Disparo Perfurante Escondido"] = {
157013,
},
["template"] = {
157016,
},
["Ira Solar"] = {
157020,
158429,
177452,
204842,
264125,
283386,
292668,
292669,
312964,
326690,
387091,
1236972,
},
["Caule de Erválgida Quebrado"] = {
157022,
},
["Caule de Ervígnea Quebrado"] = {
157023,
},
["Néctar de Papa-mosca de Gorgrond"] = {
157024,
},
["Pétala de Florestrela"] = {
157025,
},
["Pétala de Ponta-de-seta de Nagrand"] = {
157027,
},
["Pétala de Orquídea de Talador"] = {
157028,
},
["Feixe Sagrado"] = {
157030,
158565,
313569,
},
["Ride Out: The Suit's Rockets"] = {
157033,
},
["Resiliência dos Naaru"] = {
157035,
},
["Rapidez dos Naaru"] = {
157038,
},
["Salto Demoníaco"] = {
157039,
157040,
157041,
169157,
169183,
173207,
173697,
176020,
176022,
176340,
179936,
183391,
183408,
185512,
185515,
190011,
190012,
190042,
},
["Salvo pela Luz"] = {
157047,
157128,
461578,
},
["Veredicto Final"] = {
157048,
},
["Golpes Atroantes"] = {
157054,
157055,
162355,
},
["Runa da Garra da Terra"] = {
157056,
157059,
157060,
157061,
157212,
},
["Garra da Terra"] = {
157062,
157063,
157064,
157065,
160957,
161163,
},
["Cequatrum Rocha Negra"] = {
157067,
},
["Buraco de Minhoca 01"] = {
157074,
},
["Rampa de Vento F"] = {
157075,
},
["Buraco de Minhoca 02"] = {
157079,
},
["Buraco de Minhoca 03"] = {
157080,
},
["Golpes Caóticos"] = {
157081,
157094,
157588,
157589,
166749,
},
["Rampa de Vento G"] = {
157082,
},
["Rampa de Vento H"] = {
157083,
},
["Rampa de Vento I"] = {
157084,
},
["Rampa de Vento J"] = {
157085,
},
["Rampa de Vento K"] = {
157086,
},
["Rampa de Vento N"] = {
157087,
},
["Rampa de Vento O"] = {
157088,
},
["Rampa de Vento P"] = {
157089,
},
["Rampa de Vento Q"] = {
157090,
},
["Rampa de Vento S"] = {
157091,
},
["Rampa de Vento U"] = {
157092,
},
["Rampa de Vento V"] = {
157093,
},
["Buraco de Minhoca 04"] = {
157104,
},
["Buraco de Minhoca 05"] = {
157105,
},
["Buraco de Minhoca 06"] = {
157106,
},
["Buraco de Minhoca 07"] = {
157107,
},
["Buraco de Minhoca 08"] = {
157108,
},
["Buraco de Minhoca 09"] = {
157109,
},
["Buraco de Minhoca 10"] = {
157110,
},
["Buraco de Minhoca 11"] = {
157111,
},
["Buraco de Minhoca 12"] = {
157112,
},
["Buraco de Minhoca 13"] = {
157113,
},
["Buraco de Minhoca 14"] = {
157115,
},
["Buraco de Minhoca 15"] = {
157116,
},
["Buraco de Minhoca 16"] = {
157117,
},
["Phase Transition Teleporte"] = {
157119,
157123,
},
["Vingança Selvagem Aceita"] = {
157130,
},
["Salvo pela Luz Recentemente"] = {
157131,
},
["Saltar para o convés"] = {
157137,
157198,
},
["Vértebras Partidas"] = {
157139,
},
["Launch Fall of Shan Bu Finale Scenario"] = {
157140,
},
["Debug - Garrison - Create Townie, dog"] = {
157155,
},
["Teleporte do Buraco de Minhoca"] = {
157157,
157186,
157187,
157189,
157190,
157192,
163833,
163834,
163835,
163836,
163837,
163838,
163839,
163840,
163841,
163842,
207123,
207130,
207131,
207132,
207136,
250796,
299083,
299084,
324031,
},
["Drill Engine A Death"] = {
157162,
},
["Drill Engine B Death"] = {
157164,
},
["Class Specific Res"] = {
157175,
},
["Garra do Caos"] = {
157176,
157204,
253793,
253797,
418262,
1234560,
1242623,
1250054,
1250055,
},
["Estase de Sombra"] = {
157177,
157179,
157188,
157196,
},
["Guarnição - Fazenda - Pragas do Medo"] = {
157185,
},
["Burn Them Down Accepted"] = {
157195,
},
["Prantear uma Lenda Caída"] = {
157201,
},
["Debug - Garrison - Suppress Advert - Dogs Chase Me"] = {
157205,
},
["Evocar Limpa-osso"] = {
157213,
},
["Natureza Competitiva"] = {
157224,
157658,
},
["Frenesi Corujante"] = {
157228,
231042,
},
["Concha do Caos"] = {
157234,
160312,
165880,
430748,
430754,
430758,
445262,
1231932,
1237689,
1257181,
1264148,
1271770,
},
["Evocar Patrulheiro Arefeon"] = {
157236,
},
["Barricada do Senhor do Trovão Destruída - Meio"] = {
157237,
},
["Barricada dos Senhor do Trovão Destruída - Exterior"] = {
157238,
},
["Descarga Caótica"] = {
157240,
243477,
407395,
407396,
407398,
407399,
},
["Lamento dos Inquietos"] = {
157241,
},
["Reverberações"] = {
157246,
157247,
157248,
157250,
157257,
157410,
157567,
165554,
170372,
431615,
},
["Replicador"] = {
157249,
},
["Fúria dos Esquecidos"] = {
157251,
},
["Canção da Bigorna"] = {
157253,
173709,
176458,
},
["Carga Deslocadora"] = {
157254,
},
["Rastreado"] = {
157256,
},
["Alvoroçado"] = {
157259,
},
["Aura Roxa Curta"] = {
157262,
},
["Controlador de Fase"] = {
157263,
1299471,
},
["Anomalias Voláteis"] = {
157265,
158503,
158512,
159158,
159159,
161376,
161377,
161378,
161380,
161381,
161382,
},
["Vigilant Submerge State"] = {
157266,
},
["Pedra Rúnica Desperta"] = {
157278,
158025,
},
["Comer Presa"] = {
157285,
},
["Elemental da Tempestade"] = {
157299,
192249,
},
["Cosmetic - Evil Teleport Visual Only (Spawn)"] = {
157315,
},
["Nova de Força"] = {
157316,
157320,
157325,
157327,
157349,
157353,
164227,
203090,
203139,
},
["Elemental da Tempestade Primevo"] = {
157319,
},
["Bênção de Raleen"] = {
157321,
},
["Nova de Força: Fortificada"] = {
157323,
},
["Evocar Raleen"] = {
157324,
157456,
},
["Ritual da Corrupção"] = {
157326,
157419,
159439,
},
["Romper os Selos — Abandono"] = {
157329,
},
["Alma Profanada"] = {
157330,
},
["Lufada de Vento"] = {
157331,
226180,
263806,
},
["Golpe Vital"] = {
157344,
194588,
},
["Estado do Caos"] = {
157350,
157510,
160041,
250611,
255954,
256112,
256482,
},
["Aguilhão Paralisante"] = {
157356,
295158,
362976,
},
["Nova de Força: Replicação"] = {
157357,
164240,
164254,
178416,
},
["Explosão Aterrorizante"] = {
157360,
},
["Controles de Velocidade de Rolamento"] = {
157361,
},
["Ira do Caos"] = {
157368,
317019,
1226976,
1226990,
1227018,
1227730,
1227783,
1231581,
1232154,
1232435,
1232436,
1232450,
1232519,
1232838,
1232885,
1237127,
1237129,
1237255,
1244976,
1244979,
1266991,
1266992,
1283772,
},
["Kuu'rat"] = {
157385,
},
["Sinal do Batedor"] = {
157386,
158374,
},
["Sinal do Caçador"] = {
157387,
158375,
},
["Sinal do Matador"] = {
157388,
158377,
},
["Sinal do Líder Guerreiro"] = {
157390,
158378,
},
["Rastejante da Sombra"] = {
157405,
},
["Caos Estralejante"] = {
157406,
161632,
},
["Andar sobre o Vento"] = {
157411,
364944,
365080,
377860,
460478,
},
["Atordoar (Permanente)"] = {
157416,
},
["Launch NPC Pet Battle"] = {
157417,
},
["Cabeça de Sombra Venéfica"] = {
157418,
},
["Ping Back"] = {
157423,
219103,
},
["Jorro do Rastejante do Magma"] = {
157429,
},
["Pisão do Rastejante do Magma"] = {
157430,
},
["Acertos críticos"] = {
157442,
157443,
157444,
157445,
157447,
221351,
},
["Cosmetic Phase 3132"] = {
157463,
},
["Sina"] = {
157465,
},
["Setas Arcanas"] = {
157505,
157506,
157507,
157508,
169614,
169615,
271694,
},
["Terras Sombrias de Malho Sangrento"] = {
157509,
157511,
},
["Fragmento de Rocha Negra"] = {
157516,
},
["Pepita de Ferro Verdadeiro"] = {
157517,
},
["Lançamento Sagrado"] = {
157518,
},
["Garrison Test Creature Spell 2"] = {
157519,
},
["Garrison Test Creature Spell 3"] = {
157520,
},
["Garrison Test Creature Spell 4"] = {
157521,
},
["Garrison Test Creature Spell 5"] = {
157522,
},
["Garrison Test Creature Spell 6"] = {
157523,
},
["Kill Credit / Aura"] = {
157524,
164814,
},
["Totem de Escudo Caótico"] = {
157526,
},
["Batida Pantanosa"] = {
157528,
},
["Listagem de Missão: Blook"] = {
157539,
},
["Cancel Aura - Demon Creator"] = {
157540,
},
["Cosmetic Phase - Blook"] = {
157541,
},
["Sinal do Vaticinador"] = {
157543,
},
["Debug - Garrison - Push Advert - Conga"] = {
157544,
},
["Feixe de Varredura"] = {
157545,
232159,
286700,
310985,
311299,
},
["Summon Sentry Bunny"] = {
157546,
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
286697,
286707,
310983,
311297,
},
["Dominar Terra"] = {
157548,
157551,
},
["Summon Gazlowe Actor"] = {
157550,
},
["Calor da Terra"] = {
157552,
},
["Evocar Cóptero de Tique"] = {
157566,
},
["Test multistrike Buff"] = {
157574,
},
["Test crit Buff"] = {
157575,
},
["Test haste Buff"] = {
157577,
},
["Test mastery Buff"] = {
157579,
},
["Test Versatility Buff"] = {
157580,
},
["Test armor Buff"] = {
157587,
},
["NLC Script Test"] = {
157591,
},
["Esmagamento em Onda"] = {
157592,
157659,
161049,
161437,
173812,
173813,
173825,
},
["Bug 383622 - No Apply Aura Root"] = {
157596,
},
["Erro 383622 - Erro? Que erro?"] = {
157597,
},
["Alavanca A da Perfuratriz Ativada"] = {
157600,
},
["Alavanca B da Perfuratriz Desativada"] = {
157602,
},
["Detectado!"] = {
157623,
232158,
245310,
310992,
311300,
321738,
401087,
1243857,
1277033,
},
["Evocar Tuulani e Mehlar"] = {
157626,
},
["Raios do Caos"] = {
157628,
157638,
157639,
157647,
166232,
},
["Ping Void Claw"] = {
157635,
},
["Pirotecnia"] = {
157642,
157644,
228086,
228161,
420863,
1214688,
1215776,
},
["Realidade Dilacerada"] = {
157649,
157650,
157655,
},
["À procura de... escravos: boatos"] = {
157690,
},
["Informações sobre Escravo"] = {
157691,
157692,
157693,
157694,
157706,
},
["General Trigger 99"] = {
157710,
219474,
234662,
255576,
275120,
},
["Debug - Garrison - Impose Need, Conga"] = {
157720,
},
["Chapéu de Frutas Fascinante"] = {
157737,
},
["Às Armas"] = {
157739,
173331,
},
["Evocar Tuulani e Namuun"] = {
157746,
},
["Debug - Garrison - Restore Needs"] = {
157806,
},
["Ativar Runa de Deslocamento"] = {
157819,
},
["Replication Power Up Visual"] = {
157820,
},
["Evocar Estalo"] = {
157827,
},
["Tigratarugaleta"] = {
157829,
},
["Procura-se: Carcatripa, o Destruidor"] = {
157833,
157835,
},
["Procura-se: recompensa por Grondo"] = {
157834,
157836,
},
["Shoulder Charge Visual"] = {
157844,
157845,
},
["Chamar Batedor Caçador de Gronns"] = {
157847,
},
["Chamar Batedor Desbravador"] = {
157848,
},
["Estado do Caos (50% Alfa)"] = {
157849,
},
["Debug - Garrison - Report ClockHour worldstate test"] = {
157850,
},
["Estratégia de Bombardeio: Alfa"] = {
157854,
157856,
},
["Libertar o Caos"] = {
157855,
171901,
221156,
221158,
428532,
428538,
},
["Recomposição de Ango'rosh"] = {
157864,
157865,
},
["Evocar Fragmento do Caos"] = {
157866,
157868,
172151,
},
["Postura de Owynn"] = {
157869,
},
["Cancelar Queimado"] = {
157871,
},
["Debug - Garrison - Create Object, Seat - Inn"] = {
157873,
},
["Sob o Véu"] = {
157874,
159396,
178509,
},
["Fly - !INTERNAL!"] = {
157875,
},
["Renomear Demonarca"] = {
157877,
},
["Visão de Aura Modificada - Missão Específica para a Zona 1"] = {
157881,
163469,
},
["Adam Test Missile"] = {
157883,
},
["Beber em Jarra da Horda de Ferro"] = {
157885,
},
["Estratégia de Bombardeio: Ômega"] = {
157886,
},
["Corrente Vil no Pescoço"] = {
157887,
},
["Evocar Ataque de Rato"] = {
157888,
},
["Modo de Submersão na Neve"] = {
157889,
},
["Corrente Vil na Mão Direita"] = {
157890,
},
["Corrente Vil na Mão Esquerda"] = {
157891,
},
["Corrente Vil no Pé Direito"] = {
157892,
},
["Corrente Vil no Pé Esquerdo"] = {
157893,
},
["Renomear Deimoguarda"] = {
157894,
},
["Renomear Infernal"] = {
157895,
},
["Renomear Abissal"] = {
157896,
},
["Pássaro de Rexxar"] = {
157911,
},
["Seguidor: Caçador Sombrio Rala"] = {
157914,
},
["Exorcizando"] = {
157915,
1288189,
},
["Batida Voadora"] = {
157922,
157923,
157925,
157926,
161906,
},
["Evocar Owynn Graddock (Em busca da verdade)"] = {
157930,
},
["Cortador Corrompido"] = {
157932,
185977,
228068,
231304,
232162,
},
["Owynn"] = {
157935,
},
["Cosmetic - Smoke / Spark"] = {
157937,
},
["Machado-bumerangue"] = {
157949,
},
["Furacórdio Banhado em Sangue"] = {
157950,
158008,
158009,
158010,
},
["Disposição Agressiva"] = {
157951,
},
["Remove Ogron"] = {
157954,
},
["Evocar Tessália"] = {
157955,
170311,
238701,
239120,
239203,
},
["Evocar Aren"] = {
157956,
171509,
},
["Maker's Mark: Credit Check"] = {
157958,
},
["Kill Credit 001"] = {
157963,
},
["Poder da Replicação"] = {
157964,
},
["Cosmetic - Druid Morph Impact"] = {
157966,
},
["Calor Escaldante"] = {
157973,
308094,
326332,
451898,
},
["Levanta e Come Osso"] = {
157989,
157990,
},
["Goren Cava"] = {
157991,
},
["Goren Come Pedra"] = {
157992,
},
["Earthquake Impact With Sound (Players Only)"] = {
157994,
},
["Debug - Garrison - Push Advert - NPC Banter (Self)"] = {
157996,
},
["Trituralma"] = {
157999,
163157,
176585,
176601,
176602,
},
["Raio da Morte do Trituralma"] = {
158000,
},
["Evocar Rylakinho"] = {
158003,
},
["Toca de Centopeia na Neve"] = {
158004,
159282,
},
["Plantar Mina de Ferro Negro"] = {
158005,
},
["Mina de Ferro Negro"] = {
158007,
},
["Poder de Fortificação"] = {
158012,
},
["Poder de Deslocamento"] = {
158013,
},
["Investida Empinada"] = {
158014,
158020,
302972,
314852,
330394,
},
["Disposição Feroz"] = {
158016,
},
["Disposição Selvagem"] = {
158017,
},
["Limpar Marcado para morrer "] = {
158021,
},
["Rugido Debilitante"] = {
158026,
158057,
357233,
},
["Isca de Sorrateiro Sem-queixo"] = {
158031,
},
["Verificar Temperatura"] = {
158033,
},
["Isca de Pestana Gordo"] = {
158034,
},
["Isca de Esturjão Cego do Lago"] = {
158035,
},
["Isca de Amonita de Fogo"] = {
158036,
},
["Isca de Escorpião do Mar"] = {
158037,
},
["Isca de Enguia Abissal"] = {
158038,
},
["Isca de Azorrague Aguanegra"] = {
158039,
},
["Stone Cosmetic"] = {
158041,
},
["Coletar Coração Colossal"] = {
158042,
},
["Orcs derrubados no chão"] = {
158043,
},
["Levantar Poeira"] = {
158045,
158046,
181353,
308966,
330405,
391627,
},
["Dissipar Tudo"] = {
158047,
160208,
},
["Garrison - Banter with Target"] = {
158048,
},
["Dádiva dos Talbuques"] = {
158050,
158056,
158058,
158059,
},
["O Portal de Sombras"] = {
158051,
},
["Esmagamento Estilhaçador Maciço"] = {
158054,
176447,
},
["Teleportador de Auchindoun"] = {
158055,
164001,
172653,
172654,
172706,
},
["Sacrifício Voluntário"] = {
158060,
260626,
1250957,
},
["Águas da Pureza Abençoadas"] = {
158061,
},
["Summon Rylak Taxi/Scene"] = {
158062,
},
["Evocar Guardião Gasganete"] = {
158064,
},
["Manter Evocação: Guardião Gasganete"] = {
158065,
},
["Carregando um Ovo"] = {
158066,
},
["Summon Rylak Taxi"] = {
158077,
},
["Sangue Cristalizado"] = {
158080,
},
["_JKL GlobalScriptFunctionsTest"] = {
158081,
},
["Guerreiro Experiente"] = {
158082,
},
["Ímpeto Perfurante"] = {
158085,
165328,
165731,
165732,
165733,
166982,
323752,
336029,
387965,
421400,
},
["Chakram Giratório"] = {
158086,
158088,
},
["Corpse Phase"] = {
158092,
},
["Brado Suspensivo"] = {
158093,
158102,
162232,
162256,
162259,
183455,
302398,
304646,
321240,
458397,
1315273,
},
["Evocar Owynn Graddock (O Portal de Sombras)"] = {
158096,
},
["Chakram Eletrizado"] = {
158099,
158105,
158107,
},
["Chakram Eletrizada"] = {
158100,
},
["Cutilada Giratória"] = {
158101,
},
["Nuvem Eletrizada"] = {
158103,
158115,
158116,
},
["Corrente do Quebrantador Vil"] = {
158109,
158121,
158122,
158123,
159000,
},
["Ejeção do Foguete"] = {
158113,
283038,
1217190,
},
["Chakram com Corrente"] = {
158114,
158117,
158118,
},
["Giro Cortante"] = {
158128,
},
["Runa do Gêiser de Pedra"] = {
158130,
158132,
158135,
158137,
158138,
158169,
158170,
158173,
161886,
161892,
161909,
162382,
170469,
},
["Prensa de Estampagem"] = {
158139,
},
["Pulverizado"] = {
158140,
174452,
174825,
1257094,
},
["Chakram"] = {
158142,
158143,
166998,
375891,
375892,
375893,
375894,
},
["Iron Horde Engine Control Spanner"] = {
158147,
},
["Leque de Chakram"] = {
158149,
},
["Batida Sangrenta"] = {
158150,
329563,
},
["Kill Credit - Shadowmoon Valley 6.0 - Darktide Roost - Free Rylak (JP3)"] = {
158152,
},
["Intimidar"] = {
158158,
158189,
161595,
198557,
},
["Caleidoscópio"] = {
158160,
158161,
158163,
158167,
158178,
158179,
158180,
158181,
158182,
160038,
},
["Gasganete arremessa o combustível para Thaelin"] = {
158164,
},
["Tímpanos Estourados"] = {
158166,
},
["Debug - Garrison - Suppress Advert - Banter (self)"] = {
158174,
},
["Montar o Quebra-fera"] = {
158184,
},
["Largar Suprimentos"] = {
158191,
387873,
},
["Brilho"] = {
158192,
209826,
244539,
244540,
268398,
283307,
320177,
320184,
1266503,
},
["Batida Brutal"] = {
158193,
174478,
200424,
200425,
251246,
369811,
},
["Posicionando Totem"] = {
158194,
254328,
410781,
},
["Carregar Caixote de Suprimentos"] = {
158196,
},
["Chamar Mamãe"] = {
158197,
184038,
194861,
255209,
257554,
},
["Ritual Completo"] = {
158202,
173002,
213417,
235035,
298723,
332827,
},
["Disposição Vingativa"] = {
158203,
},
["Suprimentos dos Lobo do Gelo"] = {
158211,
},
["Flamestre Polimorfo"] = {
158214,
},
["Chamado da Montanha"] = {
158215,
158217,
},
["Enviar Evento para Drek'Thar"] = {
158222,
},
["Lobos e guerreiros"] = {
158228,
},
["Of Wolves and Warriors - Clean Up"] = {
158229,
},
["Bombas de Fragmentação"] = {
158240,
158243,
158266,
213974,
},
["Arremessar Bomba de Fragmentação"] = {
158244,
158265,
166077,
166078,
172572,
},
["Sangue Quente"] = {
158246,
158247,
213049,
227683,
227684,
227685,
227686,
227687,
239304,
239305,
299992,
},
["Garrison - Guard - Hold Ready Pose"] = {
158248,
},
["Scene: Rocket Chicken Carries Cog"] = {
158249,
},
["Debug - Garrison - Face Your Opposite Direction, object Target"] = {
158250,
},
["Verificar Equipamento"] = {
158251,
},
["Cosmetic - Scary Ghost Form Aura"] = {
158254,
},
["Sobrecarregar Cristal"] = {
158255,
158262,
220006,
},
["Play Scene: End"] = {
158257,
},
["Equipar Armadura"] = {
158258,
},
["Abominaçãozinha"] = {
158261,
},
["Covarde"] = {
158263,
},
["Equipado"] = {
158264,
},
["Sopro de Raioluna"] = {
158267,
158268,
},
["Ride Spell"] = {
158269,
},
["Camera Shake 1"] = {
158270,
},
["Camera Shake 2"] = {
158274,
},
["Camera Shake 3"] = {
158275,
},
["Consumir Elemental"] = {
158276,
158288,
},
["Purificar a Alma"] = {
158278,
},
["Ambient Camera Shakes"] = {
158279,
},
["RP Theater - Prop - House"] = {
158281,
},
["Alma Purificada"] = {
158282,
158520,
258121,
},
["Scene: Rocket Chicken Carries Carbonfrost Flamecore"] = {
158283,
},
["RP Theater - Prop - Tree"] = {
158284,
},
["Scene: Rocket Chicken Carries Condensed Geyser Gas"] = {
158289,
},
["test area trigger"] = {
158294,
},
["test area trigger effect"] = {
158295,
},
["test area trigger2"] = {
158296,
},
["Impacto Intimidante"] = {
158302,
},
["Lançamento Reverso de Montaria Amansador de Feras"] = {
158303,
},
["Raiva Protetora"] = {
158304,
214464,
},
["RP Theater - Chimney Smoke"] = {
158306,
},
["Ping Nearby Elekk"] = {
158308,
},
["RP Theater - Prop - Bush"] = {
158310,
},
["Fixação Suicida"] = {
158311,
158422,
158427,
158451,
},
["RP Theater - Prop - Balcony"] = {
158312,
},
["rp theater - Make Prop Driver Emote - Talk"] = {
158313,
},
["rp theater - Make Prop Driver Emote - Exclaim"] = {
158314,
},
["Caçada Sombria"] = {
158315,
201517,
201564,
201595,
244749,
246658,
},
["Item - Dummy - 6.0 Ilvl Example Aura"] = {
158316,
},
["Scene: Mole Machine Ride"] = {
158317,
},
["test area trigger3"] = {
158318,
},
["Caçada Sombria: Execução"] = {
158321,
},
["Justiça Gélida"] = {
158324,
},
["Evocar Owynn Graddock"] = {
158325,
158925,
},
["Gerar Atacantes"] = {
158326,
158327,
158672,
158673,
},
["Evocar Orlana Carrancassa"] = {
158328,
158926,
},
["Madeira coletada"] = {
158329,
},
["Granada Desorientadora"] = {
158330,
158470,
158471,
},
["Impacto Explosivo"] = {
158335,
159293,
159295,
173228,
175635,
219463,
219852,
220013,
249447,
396078,
464382,
464918,
1215025,
1215026,
1215042,
},
["Balas Explosivas"] = {
158339,
},
["Alma Enlouquecida"] = {
158344,
},
["Escudo ao chão"] = {
158345,
},
["Summon Wave Event 001"] = {
158346,
},
["Lumberjack Test Phase Terrain Aura"] = {
158347,
},
["Wave Event Interaction Aura"] = {
158348,
},
["Chifres Espinhentos"] = {
158349,
},
["Musgo Rastejante 2"] = {
158351,
},
["Item - Dummy - 6.0 Ilvl Example Aura [Wordy]"] = {
158352,
},
["Explosivo de Ferro"] = {
158353,
163496,
163497,
170514,
},
["Summon Wave Event - Rylak Rider Boss"] = {
158354,
},
["Allow Interact with Great Rylak"] = {
158359,
},
["Largar Trompa"] = {
158361,
},
["Equipar Taca-lava"] = {
158363,
},
["Evocar Aparição"] = {
158368,
451314,
451700,
451860,
451861,
451862,
451864,
451865,
},
["Nuvem de Gás"] = {
158369,
238443,
238445,
241804,
},
["Trompa de Caça do Senhor do Trovão"] = {
158370,
},
["Dissipação Temporal"] = {
158379,
},
["Desconvocação da Bateria Pulsante"] = {
158383,
158384,
},
["Elo de Aço"] = {
158388,
158393,
},
["Evocar Elo de Aço"] = {
158389,
158391,
},
["Iron Binding Instakill"] = {
158390,
},
["Iron Binding Visual"] = {
158394,
158399,
158400,
},
["Portal de Sombras Teleporte"] = {
158396,
},
["Garrison - Guard - Hold Ready Pose - Bow"] = {
158401,
},
["Portal de Sombras Fechado"] = {
158403,
},
["Client Scene Teleport"] = {
158406,
178093,
},
["Summon Rylak Wave 001"] = {
158426,
},
["Desaparecer com Nuvem de Gás"] = {
158428,
},
["Risen Spirit Despawn"] = {
158430,
},
["Clarão Cegante"] = {
158431,
167954,
324205,
364905,
},
["Distorção Temporal 2"] = {
158432,
},
["Resplendor Solar"] = {
158433,
222399,
222402,
222405,
},
["Área Solar"] = {
158438,
158439,
158440,
158441,
160281,
160935,
163330,
},
["Impacto Cristalino"] = {
158443,
158444,
243689,
243690,
396861,
432364,
},
["Atacar Unidade"] = {
158446,
},
["Último do Rebanho"] = {
158456,
},
["Desespero Devastador"] = {
158458,
158460,
343916,
},
["Void Horror Cosmetic"] = {
158462,
},
["Evocar Rylak do Senhor do Trovão"] = {
158463,
},
["Summon Rylak Wave 002"] = {
158466,
},
["Summon Rylak Wave 003"] = {
158469,
},
["Cegueira Temporária"] = {
158472,
420615,
},
["Actor Dialogue"] = {
158473,
162803,
169873,
},
["Chapéu de Safári Selvagem"] = {
158474,
},
["Tracking Aura"] = {
158475,
159130,
161421,
213409,
331513,
353283,
},
["Tracking Aura Remove"] = {
158479,
161424,
},
["Tempestade de Vento Localizada"] = {
158480,
158481,
158492,
174770,
},
["Orlana Event Complete"] = {
158482,
181993,
},
["Reforço Festivo"] = {
158483,
},
["Batata Quente Goblínica"] = {
158484,
158494,
},
["Vórtice Giratório"] = {
158485,
158488,
160435,
160436,
164880,
},
["Chapéu de Safári"] = {
158486,
},
["Festejando!"] = {
158487,
},
["Batata Quente pela Culatra"] = {
158489,
158510,
},
["Competição de Fisiculturismo Goblínico"] = {
158490,
},
["Fisiculturista Goblínico"] = {
158491,
},
["Pulo Esmagador"] = {
158493,
158499,
158813,
},
["Impacto da Escuridão"] = {
158505,
158585,
158588,
158593,
},
["Libélula Emboscadora"] = {
158511,
},
["Play Client-Side Scene: Flight to Wor'gol"] = {
158513,
},
["Desvanecimento Espiritual"] = {
158514,
1284151,
},
["Bola de Praia de Couro"] = {
158515,
},
["Ritual da Sombra"] = {
158516,
158517,
158518,
158522,
158524,
164683,
269067,
269076,
269078,
269079,
269081,
},
["Talho Duplo"] = {
158521,
164218,
167198,
299742,
},
["Cortar Árvore Verticalmente"] = {
158523,
},
["Urso Polar Surpresa"] = {
158525,
158526,
158527,
158529,
158604,
},
["Surra Tóxica"] = {
158528,
158531,
158532,
},
["Emboscar Libélula"] = {
158533,
158545,
},
["Fissão Fétida"] = {
158534,
},
["The Totems that Bind - Gossip"] = {
158536,
},
["The Totems that Bind - Accept"] = {
158538,
},
["Mind Controller (Visual)"] = {
158539,
},
["Lanche Polar"] = {
158541,
},
["Garrison - Attack - Leadership (Reinforcements) Bar - Horde"] = {
158543,
},
["Ping Dranei"] = {
158544,
},
["Onda de Choque Devastador"] = {
158547,
},
["Pé Quente"] = {
158548,
256705,
1263476,
1263491,
},
["Scene: Rocket Chicken Ride Out"] = {
158554,
},
["Bola de Praia de Couro ver. 2"] = {
158555,
},
["Alto"] = {
158559,
1300575,
1303890,
},
["Bola de Praia de Couro ver.3"] = {
158562,
},
["Chute na Cara"] = {
158563,
306399,
433539,
1270770,
},
["Guarnição Teste Lenhador - Carregando Lenha"] = {
158568,
},
["Cosmetic: Arcane Siphon"] = {
158569,
},
["Guarnição - Ataque - Inimigos mortos - Remover Barra de Poder"] = {
158577,
},
["Controlador Mental"] = {
158581,
},
["Prender Elemental de Magma"] = {
158586,
},
["Luz Resplandecente"] = {
158589,
158611,
158612,
167167,
168967,
168968,
185003,
185013,
278365,
339712,
339744,
390765,
392902,
392903,
},
["Impacto da Dominadora Aura de Tempo"] = {
158598,
},
["Preparar Torreta"] = {
158599,
159585,
},
["Impacto da Dominadora"] = {
158601,
158602,
},
["Test - Larry's Prod"] = {
158613,
},
["Grilhão"] = {
158619,
},
["Terminar Intervalo"] = {
158622,
},
["Void Horror Cosmetic Summon"] = {
158627,
},
["Test Garrison - Strike (Pierce Anim)"] = {
158629,
},
["Madeira! [DNT]"] = {
158630,
},
["All is Revealed: Replay Scene"] = {
158633,
},
["Orbes do Caos"] = {
158639,
160447,
178415,
1216964,
1263940,
1263943,
1263950,
1263953,
1263958,
1264232,
},
["Dominator Turret Death Visual"] = {
158640,
},
["Sol Amarelo"] = {
158642,
},
["Scene: Mole Machine Ride Out"] = {
158645,
},
["Operar Grua"] = {
158646,
},
["Dissipação Arcana"] = {
158647,
1236627,
},
["Orbe do Caos"] = {
158648,
170657,
170660,
184972,
184974,
185001,
185024,
185028,
195050,
195052,
216455,
216479,
250955,
264902,
264904,
264908,
273467,
273502,
275685,
305524,
314202,
314296,
434950,
448138,
1220602,
1236783,
1236786,
1236787,
1252428,
},
["Lançar as Chamas"] = {
158653,
},
["Escravizar Elemental"] = {
158654,
},
["Inchaço Ácido"] = {
158655,
},
["Despreparado"] = {
158656,
},
["Arma Jogada"] = {
158661,
},
["Debug - Garrison - Test Push Advert"] = {
158663,
},
["Lança do Líder Guerreiro"] = {
158667,
},
["Void Slave Cosmetic"] = {
158668,
},
["Evocar Rato Guardião"] = {
158670,
},
["Estrela-do-mar Parasítica"] = {
158671,
},
["Evocar Rato Guardião 02"] = {
158674,
},
["Feitiços Múltiplos - Ratos Guardiões"] = {
158675,
},
["Prelúdio"] = {
158676,
},
["Guarnição - Atacar - Fase 2 - Inimigos mortos (enviar evento)"] = {
158677,
},
["Acrescentar Inimigo Abatido"] = {
158678,
},
["Reiniciar"] = {
158679,
235742,
236132,
236134,
237747,
241020,
261064,
265137,
265180,
265184,
417578,
423795,
1225565,
1234437,
1246634,
},
["Debug - Garrison - Attack Event - Spellbar"] = {
158680,
},
["Ondas de Chamas"] = {
158685,
158697,
158700,
159104,
159460,
421954,
421961,
421969,
424918,
},
["Evocar Lobo Guardião"] = {
158687,
},
["Multiple Spells - Lobos Guardiões"] = {
158688,
},
["Feromônios de Peixe"] = {
158693,
},
["Entidade Colapsante"] = {
158703,
158705,
},
["Zona Sombria"] = {
158704,
158711,
158848,
158852,
183161,
183162,
183762,
190818,
},
["Terra Protetora"] = {
158706,
158707,
},
["Corrente Sombria"] = {
158714,
158721,
175292,
},
["Summon Spirit 001"] = {
158715,
},
["Encantador Draenoriano"] = {
158717,
},
["Evocar Estatuetas Sombrias"] = {
158719,
158854,
},
["Arremessar Tocha (granada)"] = {
158720,
},
["End Ship Phase"] = {
158724,
},
["Em um Barco"] = {
158726,
246946,
246948,
247247,
},
["Evocar Estatueta Sombria"] = {
158728,
158853,
},
["Destruição do Couraçado"] = {
158730,
178845,
178853,
},
["Aura de Corrupção Sanguínea"] = {
158731,
},
["Há um Distúrbio Temporal se aproximando"] = {
158736,
},
["Ferreiro Draenoriano"] = {
158738,
},
["Engenheiro Draenoriano"] = {
158740,
},
["Primeiros Socorros Draenorianos"] = {
158742,
},
["Pesca Draenoriana"] = {
158744,
},
["Herborista Draenoriano"] = {
158746,
},
["Escriba Draenoriano"] = {
158749,
},
["Joalheiro Draenoriano"] = {
158751,
},
["Coureiro Draenoriano"] = {
158753,
},
["Mineiro Draenoriano"] = {
158755,
},
["Esfolador Draenoriano"] = {
158757,
},
["Alfaiate Draenoriano"] = {
158759,
},
["Arqueologia Draenoriana"] = {
158763,
},
["Cozinheiro Draenoriano"] = {
158766,
},
["Iniciar Tesouro Congelado"] = {
158767,
},
["Velen Cancels Grip of Death"] = {
158787,
},
["Seguidor: Imagem do Arquimago Vargoth"] = {
158791,
},
["Dádiva de Gul'dan"] = {
158799,
},
["Pele Venenosa"] = {
158806,
158808,
1295095,
1295096,
},
["Seta Fantasmagórica"] = {
158809,
177287,
},
["Wolf Shled: Rope to Left Side"] = {
158814,
},
["Wolf Shled: Rope to Right Side"] = {
158815,
},
["Summon Spirit 000"] = {
158817,
},
["Evocar Qiana"] = {
158818,
},
["Ice Fury Death Visual"] = {
158820,
},
["Ice Block Shatters Visual"] = {
158822,
},
["Pedra de Regresso Chamejante"] = {
158825,
171258,
171259,
171324,
171325,
171326,
},
["Ice Block Start Visual"] = {
158826,
},
["Ping Ner'zhul"] = {
158829,
},
["Trevas Interiores"] = {
158830,
158844,
158845,
158846,
},
["Wizard Ping Velen"] = {
158832,
},
["Wizard Ping Ner'zhul"] = {
158833,
},
["Summon Wizards Duel Target"] = {
158835,
},
["Warm Up Frostfire Finale Scenario"] = {
158837,
},
["Grilhões Sagrados"] = {
158838,
422244,
1233178,
1233269,
},
["Raio de Ner'zhul"] = {
158840,
},
["Raio de Velen"] = {
158841,
},
["Shamanstone Visual Effect"] = {
158842,
},
["Garrison Event"] = {
158843,
},
["Mod Aura Vision - Quest Zone-Specific 2"] = {
158847,
159198,
211295,
364316,
},
["Owynn Visual/Pause Aura"] = {
158858,
},
["Direcionando para a Frente"] = {
158869,
158870,
},
["Veneno Entorpecente."] = {
158873,
158876,
},
["Utility Belt Visual Male"] = {
158875,
},
["Sopro de Acerto Crítico"] = {
158877,
158880,
158892,
158907,
},
["Sopro de Aceleração"] = {
158878,
158893,
158895,
158908,
},
["Sopro de Maestria"] = {
158879,
158894,
158909,
158910,
},
["Sopro de Versatilidade"] = {
158881,
158896,
158911,
},
["Dádiva de Acerto Crítico"] = {
158884,
158887,
158899,
158914,
},
["Dádiva de Aceleração"] = {
158885,
158900,
158902,
158915,
},
["Dádiva de Maestria"] = {
158886,
158901,
158916,
158917,
},
["Destruir Grelha"] = {
158888,
},
["Dádiva de Versatilidade"] = {
158889,
158903,
158918,
},
["Evocar Nisha"] = {
158921,
309503,
},
["Forçar o Demônio Criador a Montar Haratha"] = {
158922,
},
["Evocar Manduil"] = {
158930,
},
["Evocar Elandra"] = {
158932,
},
["Justaposição Temporal"] = {
158935,
176849,
},
["Summon Kaelynara"] = {
158937,
},
["Peçonha Letal"] = {
158939,
158940,
176072,
243120,
243121,
},
["Orlana Casting Visual"] = {
158941,
},
["Borgal's Totem Active Visual"] = {
158944,
},
["Recompensar Conquista"] = {
158945,
},
["Sem bônus para você!"] = {
158946,
},
["Entropia"] = {
158947,
165103,
165116,
296895,
296898,
296902,
296903,
296904,
296905,
312934,
314345,
314349,
423393,
457456,
457465,
1261684,
},
["Desafio do Goró do Canabrava"] = {
158948,
},
["Garrison - Event - Attack - Torch - Building Burning"] = {
158949,
},
["Rachadura Abissal"] = {
158952,
158978,
},
["Arquejo dos Ancientes"] = {
158956,
159053,
},
["Queue for Greenstone Village"] = {
158957,
},
["Queue for Unga Ingoo"] = {
158958,
},
["Queue for Crypt of Forgotten Kings"] = {
158959,
},
["Queue for Arena of Annihilation"] = {
158960,
},
["Queue for Brewing Storm"] = {
158961,
},
["Queue for Assault on Zan'vess"] = {
158962,
},
["Queue for Brewmoon Festival"] = {
158963,
},
["Queue for Theramore's Fall"] = {
158964,
},
["Queue for Dagger in the Dark"] = {
158965,
},
["Queue for Battle on the High Seas"] = {
158966,
},
["Queue for Lion's Landing"] = {
158967,
},
["Queue for Domination Point"] = {
158968,
},
["Queue for A Little Patience"] = {
158969,
},
["Queue for Blood in the Snow"] = {
158970,
},
["Queue for Dark Heart of Pandaria"] = {
158971,
},
["Queue for Secrets of Ragefire"] = {
158972,
},
["Summon Unmanned Iron Shredder 001"] = {
158975,
},
["Hover Ogre Mage w. Staff"] = {
158976,
},
["Estouro de Sombra Vil"] = {
158977,
183598,
183634,
183795,
183817,
189430,
219143,
219145,
229060,
},
["Pose da Arte da Caixa"] = {
158979,
},
["Evocar Borgal Mortepunho"] = {
158980,
},
["To Capture Gul'dan: Portal to Throm'var"] = {
158981,
},
["Mordida Corrosiva"] = {
158982,
205113,
205114,
432549,
},
["Portal Negro: Correr para Dentro"] = {
158983,
},
["Portal Negro: Atravessar correndo"] = {
158984,
},
["Portal Negro: Fugir"] = {
158985,
},
["[DND] Warlord Zaela Dread Eye Visual"] = {
158990,
},
["To Capture Gul'dan: Quest Complete - Play Scene"] = {
158991,
},
["Repulsão do Pilar de Fogo"] = {
158994,
},
["Gul'dan's Dome Visual"] = {
158995,
164512,
},
["Summon Unmanned Iron Shredder 002"] = {
158996,
},
["Investida Rolando"] = {
158997,
158998,
167508,
167510,
328859,
328860,
},
["Kill Credit 002"] = {
159003,
},
["Ímpeto do Berserker"] = {
159009,
},
["Caleidoscópio B"] = {
159010,
159011,
159012,
159013,
159014,
},
["Cauterizar o Mestre"] = {
159017,
},
["Debug - Garrison - Push Need - 1-Shot, Gather Water"] = {
159020,
},
["Grimório da Servidão"] = {
159021,
},
["Escudo da Negação"] = {
159026,
},
["Cutilada Iracunda"] = {
159035,
},
["Lançar múltiplos feitiços"] = {
159038,
159039,
},
["Teleport Visual"] = {
159040,
},
["Postura de Bwu'ja"] = {
159042,
},
["Queue for Heroic Battle on the High Seas"] = {
159047,
},
["Queue for Heroic Dark Heart of Pandaria"] = {
159048,
},
["Queue for Heroic Secrets of Ragefire"] = {
159049,
},
["Queue for Heroic Blood in the Snow"] = {
159050,
},
["Queue for Heroic Brewing Storm"] = {
159051,
},
["Queue for Heroic Crypt of Forgotten Kings"] = {
159052,
},
["Cinto de Utilidades"] = {
159057,
},
["Utility Belt Visual Female"] = {
159058,
},
["Garrison - Event - Roll Random Event, Stage 2"] = {
159059,
},
["Bwu'ja"] = {
159060,
},
["Vinha Enredante"] = {
159061,
159064,
169610,
169611,
169617,
},
["Fragmentos Ígneos"] = {
159062,
159065,
},
["Summon Shadow Hunter Bwu'ja (Seeking The Truth)"] = {
159067,
},
["Retalhos de Pelego de Fera Cru"] = {
159069,
},
["Kargath Trigger"] = {
159070,
159073,
},
["Garrison - Event - Clear Random Event Worldstates"] = {
159071,
},
["Cosmetic Corrutped Growth"] = {
159072,
},
["Campo das Aranhas"] = {
159076,
159181,
},
["Garrison - Event - Attack - Place Bomb"] = {
159077,
},
["Caos Tocado"] = {
159078,
166166,
},
["Seletor de Tiro"] = {
159084,
},
["Loading Chain Visual"] = {
159086,
},
["Casca de Ferro"] = {
159089,
195041,
},
["Munição Incendiária"] = {
159090,
162536,
162541,
173832,
256201,
264762,
265092,
265097,
265098,
265099,
},
["Munição de Morteiro"] = {
159092,
},
["Munição de Napalm"] = {
159093,
},
["Cosmetic Aura"] = {
159095,
257568,
303973,
425743,
427101,
468738,
},
["Escudo Terreno"] = {
159096,
294282,
},
["Disparo de Napalm"] = {
159097,
159316,
},
["Oglom, o Forte: Fumaça da Forja"] = {
159099,
},
["Alucinando"] = {
159102,
159109,
163592,
164694,
182791,
},
["Fragmentos Ressonantes"] = {
159106,
159108,
},
["Abandonar Missão"] = {
159117,
159154,
159370,
162396,
164291,
164293,
164486,
166525,
171175,
172669,
183836,
188430,
188826,
224352,
229723,
230405,
230896,
231560,
232042,
233122,
233231,
240129,
261584,
261585,
263166,
270990,
272387,
273171,
274630,
275694,
290324,
290326,
290327,
290329,
290330,
290331,
300148,
301724,
313456,
316619,
316683,
319969,
321682,
324924,
344683,
344684,
345038,
346563,
346567,
346765,
356887,
398160,
398163,
398164,
398165,
398166,
456343,
1293188,
1293284,
},
["Costácida"] = {
159118,
},
["Poça de Costácida"] = {
159119,
159121,
159686,
},
["Projected  Texture Test Bug - EP"] = {
159120,
},
["Evocar Bwu'ja (O Portal de Sombras)"] = {
159122,
},
["Choro"] = {
159124,
248944,
410374,
463987,
463989,
463991,
},
["Cena da Jaula Leste"] = {
159126,
},
["Cena da Jaula Sul"] = {
159127,
},
["Evocar Bwu'ja"] = {
159132,
159143,
243356,
243615,
251185,
},
["Impacto de Machado"] = {
159137,
},
["Deformação Sombria"] = {
159145,
},
["Void Idle Cosmetic 01"] = {
159146,
},
["Garrison - Event - Roll Random Event, Stage 1"] = {
159149,
},
["Garrison - Event - Roll Random Event, Stage 3"] = {
159150,
},
["Impacto de Machado de Rexxar"] = {
159152,
},
["Caçada"] = {
159153,
202576,
202579,
202656,
338069,
346174,
346230,
346853,
353711,
470468,
1241102,
1241120,
1241123,
1241124,
1241147,
1241154,
1241311,
1241319,
1245050,
1245054,
1247734,
1252457,
1253219,
1256780,
1262568,
1271711,
1292592,
1292597,
1292609,
},
["Explosão Sangrenta (No Vertex Color)"] = {
159155,
},
["Ciclone Arcano"] = {
159157,
159162,
159163,
161335,
162343,
167003,
167004,
167005,
},
["Queda Segura na Transição de Fase"] = {
159160,
161359,
},
["Rylak Ensanguentado"] = {
159161,
},
["Maestria: Tenacidade Primeva"] = {
159164,
},
["Largar"] = {
159165,
159166,
168001,
168107,
198413,
198420,
267343,
290293,
330923,
330924,
346202,
377135,
426657,
},
["Desarmar Explosivos"] = {
159168,
159174,
},
["Musgo Rastejante"] = {
159169,
163590,
164125,
164637,
165494,
165495,
173229,
173272,
173274,
},
["Janta!"] = {
159170,
},
["Blood Bowl Scene"] = {
159176,
},
["Rooftop Hatchet Scene"] = {
159177,
},
["Feridas Abertas"] = {
159178,
174125,
188400,
210666,
210670,
},
["Evocar Rylak Ferido"] = {
159185,
},
["Alimentar Filhotes"] = {
159186,
},
["Cosmetic - Quench Blade"] = {
159187,
},
["Garrison - Event - Attack - Under Attack Icon"] = {
159189,
},
["Retalhoso"] = {
159190,
},
["Summon Rexxar Summon 001"] = {
159191,
},
["Transformação de Hadggar"] = {
159196,
370401,
},
["Mod Aura Vision - Quest Zone-Specific 02"] = {
159197,
160008,
},
["Agarrão Anímico"] = {
159201,
258113,
258119,
319298,
1290604,
1290609,
1290610,
},
["Ghost Image Cosmetic"] = {
159209,
170301,
216360,
},
["Garrison - Event - Attack - Bomb Exploded"] = {
159210,
},
["Briga de Monstro"] = {
159213,
160135,
174838,
177815,
},
["Tempestade Solar"] = {
159215,
159216,
159218,
159221,
159226,
},
["Sopro Necrótico"] = {
159219,
159220,
288376,
324787,
324788,
324816,
329332,
329333,
333488,
333489,
333493,
334674,
337047,
337073,
337074,
337108,
342137,
342149,
342152,
342154,
342163,
382712,
382720,
382805,
383107,
},
["Throw Slag Bombs Emote"] = {
159223,
},
["Remove o Escudo da Negação"] = {
159229,
},
["Ursa Maior"] = {
159233,
},
["Marca do Senhor do Trovão"] = {
159234,
159235,
159243,
},
["Marca da Mão Despedaçada"] = {
159236,
159239,
},
["Portal Distorcido das Sombras"] = {
159237,
},
["Sangramento Difuso"] = {
159238,
},
["Postura do Defensor"] = {
159241,
271884,
},
["Test: Upgrade Player Garrison"] = {
159244,
},
["Gerar Imagem Espelhada"] = {
159246,
159247,
160386,
260826,
307170,
},
["Cogumelo Rejuvenescedor"] = {
159253,
177820,
},
["Farpa de Ganahma"] = {
159254,
166322,
},
["Runa dos Quebrantadores Vis"] = {
159255,
159279,
},
["Trompa de Kairozdormu"] = {
159256,
159281,
},
["Portal Negro: Liberdade de Gul'dan"] = {
159260,
},
["Ping em Kargath"] = {
159261,
170228,
},
["Redemoinho Lâmina Gélida"] = {
159262,
},
["Divine Star area trigger test"] = {
159263,
},
["Cosmetic Water Toss"] = {
159264,
159267,
},
["Esmagamento Ártico"] = {
159266,
},
["Evocar Familiar"] = {
159268,
159269,
159270,
159271,
159272,
159273,
159274,
159275,
263773,
},
["Corrupção de Geada Profunda"] = {
159276,
},
["Summon Rexxar Summon 002"] = {
159277,
},
["Fale com Ariok Crédito"] = {
159278,
},
["Cogumelo Vivo"] = {
159280,
160022,
},
["Degelando"] = {
159284,
159346,
159349,
},
["Degelado"] = {
159285,
159347,
159348,
275810,
},
["Garra Terrana"] = {
159287,
160398,
160402,
236023,
268967,
268970,
268974,
354900,
354901,
354907,
409724,
410836,
},
["Esporos Vivos"] = {
159291,
159463,
324824,
},
["Esporos Rejuvenescedores"] = {
159292,
159426,
},
["Sobrinhas"] = {
159296,
},
["Medidor de Cogumelo"] = {
159299,
},
["Encher Medidor de Cogumelo"] = {
159300,
},
["Esmagando"] = {
159303,
159305,
159306,
159614,
161549,
161550,
161551,
161554,
161557,
162225,
162226,
162235,
162237,
162240,
271831,
296458,
297272,
465374,
1231671,
},
["Summon Great Rylak Finale"] = {
159312,
},
["Desvencilhar Colhedor"] = {
159321,
},
["Crédito de Qiana/Olin"] = {
159324,
},
["Murchando"] = {
159327,
160399,
163113,
163122,
163124,
340363,
374961,
},
["Cancelamento Incendiário"] = {
159331,
},
["Determinação Férrea"] = {
159336,
159337,
175429,
214105,
315933,
},
["Rexxar Atira Goblin"] = {
159351,
},
["Machado Queima-Neve Congélido"] = {
159354,
},
["Unstable Ammunition Callout"] = {
159355,
},
["Saraivada"] = {
159356,
358895,
358896,
384547,
384548,
384550,
384791,
386757,
388909,
400456,
436565,
436566,
436567,
436568,
436571,
440862,
},
["Forjar Chamas"] = {
159364,
159368,
},
["Dialog Trigger"] = {
159369,
},
["Morte de Urukag"] = {
159371,
},
["Combate Prolongado"] = {
159380,
},
["Rexxar Finale - Stop Rexxar Summon Aura"] = {
159383,
},
["Mecânica de Combate Avançada"] = {
159388,
},
["Mecânica de Controle"] = {
159389,
166313,
},
["Recargas"] = {
159390,
166314,
},
["Desvelar"] = {
159397,
159398,
159399,
159400,
171165,
296823,
421368,
428623,
428625,
428631,
429655,
456571,
1264378,
1264379,
},
["Investida de Suplex Incapacitante"] = {
159402,
159406,
},
["Evocar Ariok"] = {
159403,
161618,
},
["Aura de evocação de Ariok"] = {
159404,
},
["Quebra-combo: Explosão de Chi"] = {
159407,
},
["Cerva Bordoada"] = {
159410,
159412,
159413,
159414,
},
["Cesto de Frutas"] = {
159411,
},
["Cesta Draeneica"] = {
159420,
},
["Mortalha de Gul'dan"] = {
159435,
164322,
},
["Evocar Xamã Ensanguentado"] = {
159440,
},
["Altar Agressivo"] = {
159446,
},
["Verificação Sangrenta Ritualística"] = {
159447,
},
["Arrastar Cadáver"] = {
159451,
},
["Sacola de Ervas de Draenor (TEMP)"] = {
159466,
},
["Cosmetic - 6.0 Invasion Ghost Form Aura"] = {
159471,
},
["Tempo das Habilidades"] = {
159472,
159512,
159516,
159524,
159529,
159554,
159576,
159590,
159595,
159601,
159694,
159711,
159716,
159719,
159725,
159726,
159779,
159798,
159801,
159917,
159940,
159945,
159950,
159971,
159977,
159983,
159999,
},
["Permanent Feign Death (NO Stun, Untrackable, Immune)"] = {
159474,
188885,
193048,
193842,
196391,
208348,
245302,
246970,
248748,
},
["Pedaço de Coração Corrompido"] = {
159477,
159478,
},
["Talho Impiedoso"] = {
159483,
163750,
163751,
163752,
166377,
166378,
166379,
166380,
184822,
239855,
},
["Xamanismo"] = {
159488,
193876,
},
["Fungo Mental"] = {
159489,
159499,
159500,
159501,
159570,
160136,
160179,
163138,
163140,
171862,
},
["Crédito da ponte"] = {
159491,
},
["Shattered Hand: Run to Cave"] = {
159506,
},
["Shadowmoon: Run to Quarry"] = {
159507,
},
["Rocha Negra: Correr para Tanque"] = {
159508,
},
["Grommash: Run to Boat"] = {
159509,
},
["Movimento de Rolamento"] = {
159511,
},
["Raio do Caos"] = {
159514,
159695,
159696,
159698,
160082,
160717,
170898,
170900,
170902,
170904,
170910,
468720,
473728,
1213649,
1214595,
1242157,
1249001,
1249003,
1250600,
},
["Ataque Acelerado"] = {
159515,
},
["Ignimpacto!"] = {
159517,
},
["Corrente - Rylak Sedado"] = {
159530,
},
["Horror Sobrenatural"] = {
159532,
},
["Evocar Lobo Fantasma"] = {
159533,
310855,
310868,
},
["Dádiva de Yu'lon"] = {
159534,
232879,
},
["Viagem nos Ventos"] = {
159535,
201372,
201376,
201381,
201394,
201435,
201447,
390586,
390783,
},
["Cosmetic - SitGround and Eat Meat Breakable"] = {
159549,
},
["Dispensar Espírito"] = {
159553,
},
["Nuvem da Morte de Cerus"] = {
159555,
},
["Sopro na Trombeta de Rexxar"] = {
159559,
},
["Cosmetic - Sit and Eat Meat Breakable Effect"] = {
159560,
},
["Evocar Mercador Goblin"] = {
159563,
159564,
159565,
159566,
},
["Chamado de Rexxar"] = {
159574,
},
["Evocar Haratha"] = {
159577,
},
["Dispensar Haratha"] = {
159578,
},
["Cenoura Louca"] = {
159581,
},
["Custo do Recurso"] = {
159591,
},
["Summon Hungry Wolf 001"] = {
159600,
},
["Curral de Nagrand"] = {
159604,
},
["Nagrand Corral - Remove"] = {
159605,
},
["Fluido de Sapo"] = {
159619,
161544,
},
["Seguidor: Mulverick"] = {
159622,
},
["Fome Insaciável"] = {
159631,
159632,
159700,
258876,
299489,
299490,
299492,
299494,
327823,
353699,
353720,
353729,
361741,
364752,
372441,
412695,
412697,
412699,
412762,
1238799,
1238801,
1265629,
1269561,
1269568,
1269593,
1269625,
},
["Summon Rexxar Final Snip Scene"] = {
159633,
},
["Caçador da Matilha"] = {
159639,
159641,
286001,
286007,
},
["Criatura Invisível"] = {
159645,
},
["Voltar à Paz"] = {
159654,
159737,
},
["Caixote de Comida de Brotóculo"] = {
159664,
},
["Arm Prisoner Scene"] = {
159668,
161978,
},
["Marca do Brado Guerreiro"] = {
159671,
159675,
159682,
},
["Marca do Lobo do Gelo"] = {
159672,
159676,
159683,
},
["Marca da Lua Negra"] = {
159673,
159678,
159684,
},
["Marca da Rocha Negra"] = {
159674,
159679,
159685,
},
["Cosmetic - Sleep Zzz Breakable"] = {
159689,
185095,
261948,
265075,
371465,
381960,
382051,
432356,
1253974,
1301067,
1304131,
},
["Simulação"] = {
159690,
159727,
159729,
159730,
159731,
159955,
161418,
},
["Arm Prisoner Credit"] = {
159699,
},
["Seletor de Alvo do Pilar de Fogo"] = {
159705,
159712,
},
["Pilar de Fogo Ativado"] = {
159706,
},
["Pilar de Fogo Morto"] = {
159717,
},
["Os filhotes estão livres!"] = {
159718,
161651,
},
["Escamas de Pedra"] = {
159733,
},
["Dispensar Lobo Fantasma"] = {
159745,
},
["Ondas de Impacto"] = {
159749,
159750,
159751,
159752,
159755,
159757,
159760,
221235,
221236,
221240,
221241,
221242,
249403,
249404,
249406,
249407,
249408,
1266048,
1266065,
1266067,
},
["Salva de Estilhaços"] = {
159769,
159775,
159921,
},
["Batida do Escaramuçador"] = {
159770,
},
["Bazwix Aura Fásica"] = {
159771,
},
["Aura de Torrente do Caos"] = {
159774,
},
["Velocidade do Escaramuçador"] = {
159780,
},
["Fúria Férrea"] = {
159782,
},
["Escudo do Leão"] = {
159783,
},
["Coração do Leão"] = {
159784,
364416,
},
["Summon Anima Rexxars Mount 001"] = {
159785,
},
["Couro Abrasante"] = {
159786,
},
["Couro Magmático"] = {
159788,
160124,
},
["Ratos Imundos Aceitos"] = {
159789,
},
["Machado Tempestuoso"] = {
159790,
434603,
434609,
434610,
},
["Espírito de Asha"] = {
159800,
},
["Evocar - Espírito de Asha"] = {
159806,
},
["Marcha de Ferro"] = {
159847,
159857,
},
["Assistência Lobo do Gelo"] = {
159890,
159891,
159994,
},
["Caminho do Malho Sangrento"] = {
159895,
},
["Caminho da Proa de Ferro"] = {
159896,
},
["Caminho do Vigilante"] = {
159897,
},
["Caminho dos Céus"] = {
159898,
},
["Caminho da Lua Crescente"] = {
159899,
},
["Caminho do Trilho Negro"] = {
159900,
},
["Caminho da Exuberância"] = {
159901,
},
["Caminho da Montanha Ardente"] = {
159902,
},
["Rajada de Gelo"] = {
159904,
},
["Campanha do Senhor da Guerra"] = {
159907,
159908,
159909,
159910,
159911,
159912,
159913,
159914,
},
["Golpe da Horda de Ferro"] = {
159922,
},
["Tempo das Habilidades Alvejadas"] = {
159933,
},
["Mordida Mortal"] = {
159936,
362413,
},
["Muriácida"] = {
159939,
},
["Aceitar missão \"Cortando a Ondanegra\""] = {
159941,
},
["Ring of Fire Scene"] = {
159942,
},
["Orientação de Asha"] = {
159943,
},
["Defesa da Marcha de Ferro"] = {
159944,
},
["Arremessar Corrente"] = {
159947,
159948,
159995,
160061,
160062,
},
["Disparo da Horda de Ferro"] = {
159949,
168699,
},
["Pó da Vida"] = {
159956,
},
["Pisada Treme-terra"] = {
159958,
198073,
209895,
216430,
},
["Mapa do Tesouro: Serra Fogofrio"] = {
159960,
},
["Estandarte de Guerra da Marcha de Ferro"] = {
159962,
},
["Destino da Marcha de Ferro"] = {
159963,
},
["Fogo com Fumaça"] = {
159965,
460537,
},
["Bomba da Marcha de Ferro"] = {
159967,
},
["Bomba de Fogo Vil"] = {
159968,
159969,
159980,
168191,
168192,
168198,
168199,
170091,
170092,
170095,
170834,
170835,
170836,
170837,
173210,
173211,
173212,
174878,
174879,
174880,
180869,
180870,
180871,
190643,
190644,
190650,
190654,
190656,
190658,
190659,
190661,
190662,
190663,
190665,
190666,
190667,
},
["Comedor de Carne"] = {
159972,
159973,
173245,
},
["Arma Trinca-pedra"] = {
159974,
},
["Escolha de Armaria/Torre dos Magos"] = {
159975,
160028,
176503,
176587,
},
["Abóbora Premiada"] = {
159978,
},
["Abóbora Tocada pelo Caos"] = {
159979,
},
["Entreposto de Armaria"] = {
159984,
159985,
160026,
160027,
176505,
176506,
176589,
176590,
180992,
180995,
},
["Posto da Torre dos Magos"] = {
159986,
159987,
176591,
176592,
},
["Projeção Magnarônica"] = {
159989,
},
["Raio Elétrico - O Grande Rylak"] = {
159991,
},
["Ring of Fire Credit"] = {
159993,
},
["Esporos Infectantes"] = {
159996,
163242,
},
["Cura básica de Raide de Ed Piper"] = {
159998,
},
["Tocha da Marcha de Ferro"] = {
160000,
160001,
},
["Summon Anima Final Taxi"] = {
160005,
},
["Arma Marcada a Fogo"] = {
160009,
160010,
},
["Quest Bang for Talador Outpost Choice"] = {
160015,
},
["Mordida Pavorosa"] = {
160018,
205196,
234669,
242114,
271971,
1213251,
1213884,
},
["Evocar Cogumelo Rejuvenescedor"] = {
160021,
},
["Entreposto da Torre dos Magos"] = {
160024,
160025,
176508,
176509,
180993,
180994,
},
["Ressuscitando"] = {
160029,
161642,
180463,
180709,
180713,
210602,
420661,
420678,
424968,
426874,
},
["Ressurreição em curso"] = {
160030,
160031,
160032,
160033,
391110,
},
["Cosmetic - Tend to Pumpkin"] = {
160037,
},
["Agilidade Primeva"] = {
160044,
},
["Armadura Pétrea"] = {
160048,
160049,
},
["Chamado às armas"] = {
160051,
},
["Debug - Garrison - Push Need - Attack, Sneaky"] = {
160053,
},
["Debug - Garrison - Push Need - Attack, Approach Building"] = {
160054,
},
["Lobo Guerreiro da Marcha de Ferro"] = {
160055,
},
["Farejar o inimigo"] = {
160056,
},
["Mordida de Lobo"] = {
160059,
},
["Picada Mortal"] = {
160060,
},
["Casco Grosso"] = {
160063,
},
["Disparo de Esporos"] = {
160064,
160180,
160254,
173241,
173244,
178696,
178697,
178698,
},
["Mina Terrestre da Marcha de Ferro"] = {
160071,
},
["Lança Destroçadora"] = {
160079,
},
["Detectar Vida"] = {
160081,
},
["Ruína de Gelo"] = {
160085,
160089,
160090,
},
["Seguidor: Caçador de Gronns Rokash"] = {
160086,
},
["Saraivada de Estilhaços"] = {
160087,
160088,
160228,
},
["Flores Colhidas"] = {
160091,
},
["Talho Dilacerante"] = {
160092,
166185,
272106,
369408,
388377,
389505,
390194,
396641,
418624,
1233587,
1290138,
},
["Flores Misteriosas"] = {
160093,
},
["Rastreador Furtivex"] = {
160094,
},
["Disparar Bala de Canhão"] = {
160095,
261821,
451775,
},
["Seguidor: Lokra"] = {
160096,
},
["Golpe Pavoroso"] = {
160102,
173253,
258155,
1261758,
},
["Estátua Ôgrica"] = {
160105,
},
["Elekk de Combate"] = {
160106,
},
["Test - Debug Desaturation Bug - (LWB)"] = {
160108,
},
["Carapaça da Prolemadre"] = {
160110,
},
["Toque Fulgurante"] = {
160111,
160112,
160354,
330397,
},
["Rolamento Voraz"] = {
160113,
160114,
160116,
160125,
160126,
},
["Take the Hill Credit"] = {
160115,
},
["Kargath Fight Scene"] = {
160117,
},
["Arquibancada da Arena"] = {
160118,
},
["Sopro Cortante"] = {
160119,
},
["Forjar Sinalizador"] = {
160120,
},
["Teleporte 001 da Guarnição de Lua Negra"] = {
160121,
},
["Tripabucho Quer Carne: Jogar ossos na Panela de Cozinha"] = {
160122,
},
["Testar Crescer"] = {
160123,
},
["Stamping Presses Animation Trigger"] = {
160127,
},
["Madeira! (JP3)"] = {
160130,
},
["Evocar Lenhador da Aliança"] = {
160134,
167902,
167969,
168201,
170207,
170500,
},
["Cosmetic - Cower - Recast when out of Combat - MRN"] = {
160139,
},
["Galhardete da Marcha de Ferro"] = {
160145,
},
["Shredder Visual"] = {
160146,
},
["Evocar Retalhador"] = {
160148,
165933,
165945,
178184,
265179,
265293,
287898,
470825,
},
["Distorção Eletrostática"] = {
160151,
160152,
173000,
173015,
},
["Mísseis Loucos"] = {
160153,
160154,
},
["Task ID: 70987 Test Cast"] = {
160155,
},
["Cosmetic - Ball & Chain (Right Foot)"] = {
160158,
},
["Guiar Veículo - Alcance Infinito"] = {
160159,
},
["Maraad Cosmetic Weapon"] = {
160160,
},
["Totem do Terremoto"] = {
160161,
188523,
204036,
220178,
223964,
},
["Bile de Cristal"] = {
160163,
},
["Sopro Cristalino"] = {
160164,
215450,
309420,
},
["Atrair Gosma"] = {
160171,
160175,
160176,
},
["Convocar Enxame"] = {
160172,
160173,
316021,
316022,
316023,
316024,
1296473,
},
["Porta Explosiva"] = {
160174,
},
["Evocar Equipe de Morteiro Enânica"] = {
160178,
},
["Projétil"] = {
160183,
166803,
167244,
287852,
328004,
328758,
331359,
336101,
427840,
1218076,
1218077,
1245360,
1325530,
1325541,
},
["Explosão Secundária"] = {
160185,
},
["Evocar Morteiro Enânico"] = {
160186,
},
["Armadura de Energia"] = {
160188,
},
["Controle Manual"] = {
160189,
},
["Tanque Telaari"] = {
160192,
},
["Portal Meridional"] = {
160196,
171600,
171602,
181914,
181915,
181917,
181918,
185334,
185335,
198818,
199798,
223820,
223821,
},
["Minas Posteriores"] = {
160202,
160270,
},
["Colocar-se em todas as fases"] = {
160207,
1234135,
},
["Vórtice Meridional"] = {
160212,
},
["Keg Pack Cosmetic"] = {
160213,
},
["<DEPRECATED> Raining Blood Trigger"] = {
160215,
},
["Evocar Atalaia Rangari"] = {
160217,
160220,
},
["Talho Venenoso"] = {
160219,
},
["Force Cast - Garrison Trees Summon Loggers - Clearing 001"] = {
160221,
},
["Bloody Strikes Trigger"] = {
160223,
},
["Arremetida Meridional"] = {
160230,
160234,
},
["Recarga de Demolidor Wor'var"] = {
160232,
},
["Recarga de Tanque Telaari"] = {
160238,
},
["Máquina de Cerco Telaari"] = {
160240,
},
["Demolir Wor'var"] = {
160241,
},
["Chuva de Morte"] = {
160242,
160283,
177293,
280116,
280117,
},
["Bomb Pack Cosmetic"] = {
160249,
272895,
},
["Deslocamento Ocular"] = {
160252,
160258,
},
["Cajado Ígneo da Rocha Negra"] = {
160253,
168913,
},
["Carga de Sangue"] = {
160257,
256144,
292344,
},
["Poder Meridional"] = {
160267,
},
["Carga Ácida"] = {
160271,
160272,
160273,
160280,
},
["Chuva Solar"] = {
160274,
160275,
313136,
313137,
313139,
},
["Ner'zhul Event 2"] = {
160276,
},
["Detonação Solar"] = {
160282,
160288,
160303,
314721,
314722,
},
["Revestimento de Mercúrio"] = {
160286,
},
["Telaari Tank: Rain of Death - Extra Cosmetic Missiles"] = {
160289,
},
["Onda de Choque Congelada"] = {
160290,
},
["Camada de Ferro Gélido"] = {
160291,
},
["Bônus de Crítico"] = {
160292,
},
["Trilha Ácida"] = {
160293,
160294,
160295,
},
["Convoca um Ataque de Artilharia"] = {
160297,
160300,
162333,
163637,
},
["Cosmetic Shaz'gul Void Portal"] = {
160301,
160302,
},
["Shaz'gul Void Portal Summon - Reaver"] = {
160304,
},
["Shaz'gul Void Portal Summon - Voidaxe"] = {
160307,
},
["Shaz'gul Void Portal Summon - Ritualist"] = {
160308,
},
["Tratado sobre Mineração em Draenor"] = {
160315,
},
["Compêndio das Plantas de Draenor"] = {
160319,
},
["Guia de Esfolamento em Draenor"] = {
160321,
},
["Auchindoun Teleporter Visual"] = {
160322,
},
["Garras Venenosas"] = {
160323,
160325,
169657,
172734,
177141,
260018,
465882,
},
["Replicar"] = {
160324,
160341,
178406,
178407,
},
["Guia para Pescar em Draenor"] = {
160326,
},
["Guia para Pescar em Draenor - teste"] = {
160327,
},
["Primeiros Socorros em Draenor"] = {
160329,
},
["Prisioneiro Surrado"] = {
160330,
},
["Vórtice Arcano"] = {
160338,
163321,
172638,
172639,
221284,
400576,
400577,
1254342,
},
["Salto do Zéfiro"] = {
160344,
},
["Impulso Tóxico"] = {
160345,
252284,
},
["Desviou-se de um trem em movimento"] = {
160350,
},
["Evocar Runa - Visual"] = {
160351,
},
["Amanita Ardente"] = {
160355,
},
["Prisioneiro de Tanaan: Corrente para o Lado Esquerdo"] = {
160356,
},
["Prisioneiro de Tanaan: Corrente para o Lado Direito"] = {
160357,
},
["Introdução à Culinária de Draenor"] = {
160360,
},
["Lactárius Planador"] = {
160361,
160362,
},
["Morder a Cara"] = {
160364,
},
["Petrificado Desmoronando"] = {
160365,
},
["Evocar Mago-de-guerra"] = {
160366,
},
["Pulso Impactante"] = {
160367,
178418,
},
["Soul Absorption Cosmetic Effect"] = {
160368,
},
["Sugar Vitalidade"] = {
160372,
},
["Sussurros Enlouquecedores"] = {
160378,
222046,
222050,
222052,
304774,
305408,
305409,
},
["Bomba Nuclear Invisível"] = {
160380,
165472,
272522,
330936,
},
["Geada das Cinzas"] = {
160383,
},
["Vento Podre"] = {
160384,
},
["Nuda Ligeira"] = {
160385,
},
["Escudo de Vingança"] = {
160387,
184662,
184689,
1261562,
},
["Prisioneiro de Tanaan: Corrente para o Lado Direito, Morto"] = {
160391,
},
["Movimento Ilusório"] = {
160392,
},
["Forçar Lançamento Evocar Gosma Metamórfica"] = {
160393,
},
["Evocar Gosma Metamórfica"] = {
160394,
},
["Force Cast - Khadgar Opens the Portal"] = {
160395,
},
["Larry Test Polymorph Ancient"] = {
160396,
},
["Cosmetic - Ancient On Fire"] = {
160397,
},
["Cosmetic - Ancient Defeated"] = {
160401,
},
["Bicortante Mecânico"] = {
160403,
162209,
},
["Summon - Alliance Garrison Guard"] = {
160404,
},
["Desencadear Feitiços Múltiplos - Introdução da Guarnição"] = {
160405,
},
["Retorno Elemental"] = {
160408,
160409,
160410,
},
["Onda de Choque Sísmico"] = {
160412,
160414,
},
["Chamado da Maré"] = {
160413,
160425,
163755,
163798,
263181,
274713,
297322,
},
["Tuulani Unlock Visual"] = {
160415,
},
["Summon - Alliance Garrison Guard 002"] = {
160416,
},
["Evocar - Xistochispa (Evocar portal)"] = {
160417,
},
["Evocar - Mula de carga (Evocar portal)"] = {
160418,
},
["Summon - Baros Alexston"] = {
160419,
},
["Martelo de Luz"] = {
160420,
160426,
427441,
427453,
429826,
1217116,
1235934,
1246643,
},
["Esmagar Mente"] = {
160423,
236340,
241566,
},
["Mente Lúcida"] = {
160424,
160678,
},
["Estouro Desvanecente"] = {
160428,
336257,
},
["Summon - Portal Effects Bunny"] = {
160429,
},
["Reflexos Calcinantes"] = {
160433,
},
["Batida Gelocinza"] = {
160438,
},
["Batida Instável"] = {
160439,
160443,
160458,
160463,
171890,
177949,
260000,
},
["Arma Invisível"] = {
160440,
},
["Test - Give Sword"] = {
160441,
},
["Batida Pútrida"] = {
160442,
320018,
},
["Disparador de Esporos"] = {
160446,
163594,
324825,
},
["Carne Saborosa"] = {
160448,
160449,
160450,
160459,
160461,
},
["Play Client Scene: Cordana Gul'dan Accept"] = {
160451,
},
["Ventos Etéreos"] = {
160452,
277055,
381585,
},
["Batida Corrosiva"] = {
160457,
},
["Batida Debilitante"] = {
160462,
},
["Satisfeito e Sonolento"] = {
160464,
},
["Client Scene - Cluster Explosions"] = {
160466,
},
["Assustado e Sem Sentidos"] = {
160469,
},
["Seguidor 001"] = {
160471,
},
["Nagrand Vehicle: Loot Corpses"] = {
160482,
},
["Nagrand Vehicle: Open Objects"] = {
160483,
},
["Seiva Calcinante"] = {
160484,
160485,
160487,
},
["Missile Swarm Test"] = {
160486,
},
["Morte de Denterrível"] = {
160499,
160504,
},
["Artefato Ashran"] = {
160500,
},
["TEST - Kill Credit Highmaul Ogres"] = {
160501,
},
["TEST - Force Kill Credit Highmaul Ogres"] = {
160502,
},
["Sobrescrever Facção"] = {
160505,
211021,
223228,
337140,
387019,
},
["TEST - Lava Blast"] = {
160507,
},
["Alma Atormentada"] = {
160508,
166452,
188948,
199425,
277225,
347017,
347148,
386251,
386309,
1291793,
1291794,
1291795,
1306916,
},
["Feitiço"] = {
160511,
209580,
311916,
},
["TEST - Lava Bomb"] = {
160512,
},
["Guloseimas Gravitacionais Gloriosas da Glória"] = {
160514,
},
["Salto Sombrio"] = {
160516,
160517,
245875,
245880,
245886,
273657,
273658,
324842,
324849,
1215313,
},
["Kargath Trigger Cosmetic Aura"] = {
160519,
},
["Play Client Scene: Dagg Freed"] = {
160520,
160588,
},
["Hálito Torpe"] = {
160521,
163973,
163974,
164753,
164754,
172588,
172704,
172732,
220490,
},
["Void Wolf Aura - Vertex Color & Alpha"] = {
160524,
},
["Void Wolf Aura - Eyes and Void Form"] = {
160525,
},
["Void Skeleton Aura"] = {
160530,
160531,
165419,
},
["Executar Defesa de Karabor"] = {
160532,
},
["Geada Instável"] = {
160534,
},
["TEST - Lava Grenade Impact"] = {
160536,
},
["Fúria Inabalável"] = {
160538,
160954,
176786,
},
["Aura de Salto"] = {
160556,
160666,
},
["TEST -  Lava Grenade"] = {
160577,
},
["Forçar Lançamento Evocar Tubarão Selvagem"] = {
160579,
},
["Abraço da Esperança"] = {
160580,
160583,
},
["Esquiva do Estampador"] = {
160582,
},
["Julgamento da Esperança"] = {
160584,
},
["TEST - Fire Vortex"] = {
160585,
},
["TEST - Fire Vortex Impact"] = {
160586,
},
["Fenda Sombria"] = {
160589,
294515,
299615,
353293,
353294,
353821,
441806,
441808,
455671,
473023,
473629,
473631,
473845,
473864,
473867,
473868,
473899,
473902,
473915,
473916,
1253800,
1291185,
1291186,
1291211,
},
["Vento Instável"] = {
160591,
},
["Criar Herança"] = {
160597,
},
["Mão Despedaçada: Corra para a colina"] = {
160601,
},
["Garrison - Event - Attack - Destroyed Icon"] = {
160602,
},
["Liberar Aprisionados"] = {
160604,
160607,
160608,
160609,
160610,
160612,
160613,
160614,
160615,
160616,
160617,
160618,
160619,
160620,
160621,
160622,
160623,
160624,
160625,
160626,
160627,
160628,
160629,
160630,
160631,
160632,
},
["Canalização do Sacerdote da Garra"] = {
160605,
},
["Liberar"] = {
160606,
180442,
180444,
234025,
236723,
},
["Dummy Spell - Accept Plant the Flag"] = {
160611,
},
["Garrison - Attack - Enemy - Has Torches (grenades)"] = {
160634,
},
["Forma de Sombra do Sacerdote da Garra"] = {
160636,
},
["Chamas Instáveis"] = {
160639,
279899,
279900,
279902,
394299,
394300,
394301,
394302,
401394,
},
["Esse Cara é uma Jaula"] = {
160640,
174083,
},
["Peçonha Instável"] = {
160642,
423522,
1301476,
1301478,
1301481,
1301484,
},
["TEST - Fire Jet Pop"] = {
160643,
},
["Esse Cara é uma Árvore"] = {
160645,
},
["TEST - Fire Jet Pop Impact"] = {
160647,
},
["Projétil Abissal"] = {
160649,
},
["TEST - Comet Attack MAIN"] = {
160651,
},
["Portão do Caos Fechado"] = {
160652,
},
["Esse Cara é um Duas-cabeças"] = {
160653,
},
["Arma de Cerco Auchenai"] = {
160655,
},
["Evocar Lenhado da Horda"] = {
160657,
},
["Hypnocroak Cosmetics"] = {
160658,
},
["Chamas de Zandros"] = {
160659,
160696,
160697,
160700,
160706,
160709,
},
["Larry Test Polymorph Portal"] = {
160660,
},
["TEST - Summon Trap - JMC"] = {
160661,
},
["Rugido Sísmico"] = {
160662,
164108,
164109,
164111,
164112,
164113,
164114,
164115,
199385,
199389,
218587,
},
["Crédito de Luta Iniciada"] = {
160663,
},
["Caixa Rolando"] = {
160665,
},
["TEST - Aura of Stealth - JMC"] = {
160667,
},
["Queimadura Ácida"] = {
160668,
402770,
402771,
1264441,
1264442,
1292535,
},
["TEST - Movement Aura Cast - JMC"] = {
160669,
},
["TEST - Aura of Ghost - JMC"] = {
160670,
},
["Onda Profanadora do Caos"] = {
160673,
},
["Profanação do Caos"] = {
160675,
309777,
},
["Canalização do Caos"] = {
160677,
167217,
241896,
},
["Botas Fumegantes"] = {
160688,
},
["Brilho do Caixote"] = {
160691,
},
["Toque de Gelo"] = {
160693,
},
["Devorar Elementos"] = {
160694,
177951,
259999,
},
["Acoite do Caos"] = {
160698,
},
["Laser Aeluun"] = {
160699,
},
["Garrison - Event - Clear Random Events, Stage 2"] = {
160701,
},
["Balas de Morteiro da Rocha Negra"] = {
160702,
160965,
},
["Granadas da Rocha Negra"] = {
160703,
160997,
},
["Morteiro de Precisão"] = {
160705,
160776,
167688,
},
["Garrison - Event - Clear Random Events, Stage 1"] = {
160707,
},
["Garrison - Event - Clear Random Events, Stage 3"] = {
160710,
},
["Garrison - Event - Roll Random Event, Stage 1 (Force Alternate Stage 1 Attack)"] = {
160713,
},
["Portals Scene"] = {
160714,
},
["Draenei Shackle Visual"] = {
160716,
},
["Energia Cáustica"] = {
160720,
161242,
},
["Carregando Runa"] = {
160721,
174415,
},
["Vulnerabilidade"] = {
160734,
170967,
183239,
383891,
389976,
1257011,
},
["Banquete Sangrento"] = {
160740,
173978,
208230,
216421,
216423,
264747,
264753,
264757,
},
["Álcool Excepcional"] = {
160748,
},
["The Might of the Warsong: Client-Side Knockdown"] = {
160751,
},
["Garrison - Event - Roll Random Event, Reset Event Table"] = {
160754,
},
["Modificador de Escala 140%"] = {
160758,
},
["Criar Guarnição: Serra Fogofrio da Horda"] = {
160767,
},
["The Might of the Warsong: Quest Accept - Play Scene"] = {
160770,
},
["Ankova Credit"] = {
160774,
},
["Gazlowe Kill Credit"] = {
160775,
},
["Black Skies Targeted"] = {
160785,
},
["Log"] = {
160787,
},
["Ashran Currency Handler"] = {
160798,
},
["Evocar - Conchita Pakita (Portal)"] = {
160800,
},
["Evocar - Jarrod Hamby (Portal)"] = {
160801,
},
["Garrison - Attack - Enemy - Has Bombs"] = {
160803,
},
["Garrison - Event - Toggle Stage 2"] = {
160804,
},
["Iniciar Luta de Gladiadores"] = {
160805,
160806,
160807,
160808,
160809,
},
["Pugilato"] = {
160810,
195425,
232045,
232245,
1214210,
1224699,
1224707,
},
["Abertura de Lua Negra"] = {
160811,
},
["Arremessar Tocha (artilharia)"] = {
160812,
},
["Summon Velen 001 (Walk to Garrison)"] = {
160815,
},
["Corrosão Rápida"] = {
160818,
},
["Item - Attacks Proc Critical Strike"] = {
160819,
165838,
},
["Olin Combat Anim"] = {
160820,
},
["Garrison - Event - Roll Random Event, Stage 2 (Force Artillery)"] = {
160821,
},
["Chamar Goretusco"] = {
160822,
},
["Estouro Solto"] = {
160823,
160827,
160833,
},
["Chamar "] = {
160824,
},
["Curar Jogador"] = {
160825,
},
["Summon Karabor Elekk (Walk to Garrison)"] = {
160834,
},
["Forçar o Demônio Criador a Cavalgar Elekk"] = {
160837,
},
["Summon Currency Area Trigger"] = {
160842,
},
["Rune Closed Credit"] = {
160849,
},
["Reproduzir cena do lado do cliente: icônicos sobem até o topo da colina [Cancelar]"] = {
160851,
},
["Summon Maraad 001 (Walk to Garrison)"] = {
160855,
},
["Desencadear feitiço múltiplo - Introdução da Guarnição (Andar até a Guarnição)"] = {
160856,
},
["Summon Yrel 001 (Walk to Garrison)"] = {
160857,
},
["Glândula Ácida"] = {
160858,
},
["Summon Khadgar 001 (Walk to Garrison)"] = {
160859,
},
["[Deprecated] Summon Khadgar 001 (Walk to Garrison) [Deprecated]"] = {
160861,
},
["Summon Cordana Felsong 001 (Walk to Garrison)"] = {
160862,
},
["Ashran Lane Aura"] = {
160866,
},
["Set Health (Uses Override Points) - Emote State: Dead"] = {
160868,
},
["Garrison Attack - Debug Event - Begin"] = {
160870,
},
["Garrison Attack - Debug Event - Start Stage 1"] = {
160871,
},
["Garrison Attack - Debug Event - Progress - Stage 1"] = {
160873,
},
["Garrison Attack - Debug Event - Progress - Stage 2"] = {
160874,
},
["Guarnição - Atacar - Limpeza do ataque"] = {
160875,
},
["Garrison Attack - Debug Event - Progress - Stage 1 and 2"] = {
160876,
},
["Debug - Garrison - Spellbar - Attack Debug Event"] = {
160878,
},
["Scene: Intro Laser"] = {
160882,
},
["Summon Quartermaster Targetting"] = {
160891,
},
["Evocar Nazgrel"] = {
160892,
},
["Chain Hurl NPC Knockdown"] = {
160904,
},
["Energia de K'ara"] = {
160909,
},
["Depositar Lenho"] = {
160910,
160926,
},
["Palavra Divina: Barreira"] = {
160912,
160993,
},
["Cóptero de Thaelin"] = {
160913,
160975,
},
["Banquete das Águas"] = {
160914,
173979,
},
["Uma escolha a fazer: Rastreador de evento de missão dos Estábulos completo - Aliança 01"] = {
160919,
},
["Uma escolha a fazer: Rastreador de evento de missão da Oficina completo - Aliança 01"] = {
160920,
},
["A Choice to Make: Choice - Stables/Workshop - Alliance"] = {
160921,
},
["Moeda de Devolução de Ashran da Alliance"] = {
160922,
},
["Operation: Surprise Party: Copter Mini-Explosion"] = {
160923,
},
["Reproduzir Cena: Fim da Câmera"] = {
160931,
},
["Cancelar Clima (Tempestade, Nevasca)"] = {
160934,
},
["Energia de K'aara "] = {
160936,
},
["Despawn All Summons (Garrison Intro Only)"] = {
160938,
},
["Morte do Jogador Dramática"] = {
160939,
},
["Operation: Surprise Party: Thaelin's Copter Crash"] = {
160940,
},
["Seguidor: Dagg"] = {
160946,
},
["Seguidora: Qiana Umbraluna"] = {
160947,
},
["A Fornalha Explosiva"] = {
160950,
},
["Seguidor: Olin Courumbra"] = {
160951,
},
["Escudo de Yrel"] = {
160955,
},
["Aura Brilhante de Yrel"] = {
160956,
},
["Bife Nutritivo de Elekk"] = {
160958,
},
["Presunto da Rocha Negra"] = {
160962,
},
["Talbuque Tostado"] = {
160966,
},
["Fera-do-rio na Brasa"] = {
160968,
},
["Crepe de Rylak"] = {
160969,
},
["Player Health Tracker - MRN"] = {
160970,
167855,
},
["Salsichas de Fenoceronte"] = {
160971,
},
["Essência de K'ara"] = {
160972,
160974,
},
["Escorpião no Vapor"] = {
160973,
},
["Ladrão de Ovos"] = {
160977,
161770,
},
["Enguia Grelhada"] = {
160978,
},
["Ensopado de Esturjão"] = {
160979,
},
["Bolos para Pestana Gordo"] = {
160981,
},
["Lula-fogueira"] = {
160982,
},
["Ensopado de Sorrateiro"] = {
160983,
},
["Filé com Peixe de Talador"] = {
160984,
},
["Churrasco da Rocha Negra"] = {
160986,
},
["Ensopado de Gelito"] = {
160987,
},
["Surpresa de Pestana"] = {
160989,
},
["Sentinelas Arcanas"] = {
160990,
193936,
},
["Desafio!"] = {
160991,
192120,
192121,
},
["Lutador da Arena"] = {
160992,
},
["Sentinela Arcana"] = {
160995,
161025,
161057,
161063,
161064,
193931,
193932,
193933,
193934,
193935,
382102,
401088,
},
["Crepes de Lula"] = {
160999,
},
["Ensopado de Gorgrond"] = {
161000,
},
["Pirão de Peixe-sabre"] = {
161001,
},
["Peixe-sabre Grelhado"] = {
161002,
},
["Jogar Ovo No Chão"] = {
161005,
},
["Ilusão da Aliança"] = {
161008,
},
["Montar Torreta"] = {
161012,
165324,
},
["Ilusão da Horda"] = {
161013,
},
["Talvez Mo'mor saiba: Corda de Rapel - Descer"] = {
161016,
},
["Talvez Mo'mor saiba: Feixe de Corda de Rapel"] = {
161018,
},
["Garrison - Event - Danger - Gather at Garrison Owner"] = {
161019,
},
["Cosmetic - Slap"] = {
161022,
},
["Hora de brincar!"] = {
161023,
},
["Play Scene: Ga'nar Arrives at Beach [Flag Quest]"] = {
161024,
},
["Pergaminhos de Percy"] = {
161028,
},
["Elo de Sangue"] = {
161029,
161030,
},
["Trigger Multispells (Establish Garrison)"] = {
161031,
},
["Presença de K'ara"] = {
161032,
},
["Kill Credit - Shadowmoon Valley 6.0 - Garrison Intro - Establish you Garrison"] = {
161033,
},
["Escama"] = {
161037,
210874,
263817,
263823,
328712,
342190,
431605,
473480,
473481,
},
["Defesa de K'ara"] = {
161045,
161048,
161154,
},
["Trigger Multi Spells - Qiana Moonshadow accepts (Follower 001 Mission)"] = {
161050,
},
["Granada da Rocha Negra"] = {
161060,
161062,
161073,
161150,
161153,
163539,
163742,
},
["Pergaminhos de Reshad"] = {
161061,
},
["Evocar Cordana"] = {
161065,
163448,
},
["Crédito de Maladaar/Liadrin"] = {
161066,
},
["The Others: Summon Caregiver Felaani"] = {
161067,
},
["The Others: Summon Isel"] = {
161068,
},
["Espreitador da Porta Explosiva"] = {
161070,
},
["Reproduzir Cena: Fim dos Orcs"] = {
161071,
},
["Animus Frenético"] = {
161072,
193804,
},
["Aura de Evocação da Aliança"] = {
161074,
},
["Aura de Evocação de Maladaar"] = {
161075,
},
["[INTERNAL] - Destroy Supply Crate"] = {
161076,
},
["Cave Escort Credit"] = {
161078,
},
["Vórtice Giratório Aura de Restrição"] = {
161079,
},
["Operação: Recém flechado - Controle de Evocação da Flecha Rangari"] = {
161081,
},
["Operação: Recém flechado - Bunny de Evocação da Flecha Rangari"] = {
161082,
},
["Operação: Recém flechado - Disparo letal de flecha Rangari 01"] = {
161083,
},
["Operação: Recém flechado - Disparo letal de flecha Rangari 02"] = {
161084,
},
["Cena: Ovo Confortável Agradecimento"] = {
161086,
},
["Novo Plano!"] = {
161091,
163927,
163929,
163930,
},
["Agressão Descontrolada"] = {
161092,
},
["Segurar Balde"] = {
161095,
},
["Fenda Arcana"] = {
161096,
388537,
388545,
388546,
388547,
388651,
388653,
454314,
},
["Chamado ao Além"] = {
161097,
161098,
389478,
},
["Manifestação Instável"] = {
161099,
},
["Sifão Arcano"] = {
161101,
224934,
225300,
225304,
227073,
227074,
227075,
227590,
1228100,
1228103,
1231540,
1231543,
1269151,
1269162,
},
["Crédito de Escoltar Yrel"] = {
161107,
},
["Aura de Evocação de Yrel"] = {
161109,
},
["Triunfo de K'ara"] = {
161114,
},
["Visual do Triunfo de K'ara"] = {
161115,
161116,
161130,
161138,
161151,
},
["Presa Perfurante"] = {
161117,
398501,
449941,
},
["Limpar Arquibancada da Arena"] = {
161118,
},
["Keli'dan FX Cena"] = {
161119,
},
["Medo dos Aracnídeos Vis"] = {
161122,
161124,
161134,
161137,
161139,
161416,
161429,
},
["Missão - Enseada Punho de Ferro - Peão carregando Caixote de Suprimentos"] = {
161125,
},
["Missão - Enseada Punho de Ferro - Peão larga Caixote de Suprimentos"] = {
161126,
},
["Os Outros: Evocar Hansel Mão-pesada"] = {
161127,
},
["Peixe-sabre Crescente Pequeno"] = {
161131,
},
["Elixir da Clareza"] = {
161135,
},
["Destruir Elixir da Divindade"] = {
161136,
},
["Maladaar e Yrel saem"] = {
161140,
},
["Reproduzir Cena: Epílogo"] = {
161144,
},
["Parado prioridade 1 (Prioridade média - kit de animação)"] = {
161149,
},
["Hanz e Franz Portas Sempre Abertas"] = {
161155,
},
["Lombo do Porquim"] = {
161158,
},
["Munições da Rocha Negra"] = {
161159,
167709,
167716,
167721,
462036,
},
["Charge Finder"] = {
161160,
},
["Evocar Olin"] = {
161166,
},
["Evocar Liadrin"] = {
161167,
},
["Evocação da Horda Aura"] = {
161168,
},
["Aura de Evocação de Liadrin"] = {
161169,
},
["Escudo ao Chão!: Escudo de Arkonita - Reproduzir Cena"] = {
161171,
},
["Liadrin e Yrel saem"] = {
161183,
},
["Escudo ao Chão!: Aceitar Missão 01"] = {
161185,
},
["Escudo ao Chão!: Aceitar Missão 02"] = {
161186,
},
["Escudo ao Chão!: Aceitar Missão 03"] = {
161190,
},
["Impulso do Zéfiro"] = {
161191,
161193,
161357,
161428,
161439,
},
["Evocar Timóteo Lins (Completar Perigo na Mina)"] = {
161194,
},
["Teste de Projétil"] = {
161195,
},
["Hora de Alimentar"] = {
161196,
161530,
161531,
161534,
161539,
161540,
161553,
162415,
163166,
163189,
164014,
},
["Impacto da Torreta"] = {
161198,
161500,
277621,
},
["Debilitando Fixação"] = {
161199,
},
["Fixação Debilitante"] = {
161200,
177660,
},
["Prisioneiros Saberon - Feitiço de Interação"] = {
161201,
},
["Rajada Estraçalhadora"] = {
161206,
},
["Soro de Sangue Vil"] = {
161207,
161209,
161210,
161233,
161235,
161288,
},
["Feixe de Correntes"] = {
161208,
161271,
164630,
164631,
165259,
165272,
165680,
165681,
165682,
165683,
166827,
166830,
166971,
167113,
167400,
167484,
167485,
167486,
167487,
167501,
167502,
167504,
167505,
167595,
167598,
167599,
167600,
167602,
167603,
167604,
167607,
167609,
167725,
167726,
184284,
184286,
184287,
184288,
189860,
218596,
219071,
226422,
271989,
306749,
312374,
312424,
321769,
321771,
329912,
329914,
329915,
334531,
340119,
346558,
1256390,
},
["Encantamento da Guarnição"] = {
161211,
},
["Evocar Minerador 001"] = {
161213,
},
["Evocar Minerador 002"] = {
161214,
},
["Evocar Minerador 003"] = {
161215,
},
["Ativar Feitiço Múltiplo - Minderadores entram na caverna"] = {
161216,
},
["Palavra Divina: Efeito de Barreira"] = {
161217,
},
["Malho Explosão Suculenta 01"] = {
161219,
},
["Malho Explosão Suculenta 02"] = {
161221,
},
["Peixe-sabre Crescente"] = {
161225,
},
["Peixe-sabre Crescente Enorme"] = {
161226,
},
["Malho Explosão Suculenta 03"] = {
161227,
},
["Evocar Hedontron"] = {
161228,
161285,
},
["Sorrateiro Sem-queixo Pequeno"] = {
161230,
},
["Esturjão Cego do Lago Pequeno"] = {
161231,
},
["Pestana Gordo Pequeno"] = {
161232,
},
["Amonita de Fogo Pequena"] = {
161234,
},
["Talhos Dilacerantes"] = {
161236,
161239,
161243,
161298,
161309,
162910,
168184,
},
["Escorpião do Mar Pequeno"] = {
161237,
},
["Depurar - Guarnição - Criar Cidadão, Macho, Orc"] = {
161240,
},
["Enguia Abissal Pequena"] = {
161241,
},
["Área 1"] = {
161244,
},
["Área 2"] = {
161245,
},
["Área 3"] = {
161246,
},
["Área 4"] = {
161247,
},
["Área 5"] = {
161248,
},
["Área 6"] = {
161249,
},
["Marca da Nulificação"] = {
161252,
172886,
},
["Assalto Primevo"] = {
161256,
171422,
},
["Morteiro da Rocha Negra"] = {
161258,
163541,
163544,
163550,
163741,
176116,
},
["Azorrague Aguanegra Pequeno"] = {
161261,
},
["Espreitador do Sopro Flamejante"] = {
161262,
},
["[PH] Test"] = {
161265,
},
["Azorrague Aguanegra"] = {
161266,
},
["Enguia Abissal"] = {
161267,
279205,
},
["Escorpião do Mar"] = {
161269,
},
["Amonita de Fogo"] = {
161270,
},
["Esturjão Cego do Lago"] = {
161272,
},
["Pestana Gordo"] = {
161273,
},
["Sorrateiro Sem-queixo"] = {
161274,
},
["Azorrague Aguanegra Enorme"] = {
161275,
},
["Enguia Abissal Enorme"] = {
161276,
},
["Escorpião do Mar Enorme"] = {
161277,
},
["Amonita de Fogo Enorme"] = {
161279,
},
["Evocar Bazwix"] = {
161280,
161432,
},
["Esturjão Cego do Lago Enorme"] = {
161281,
},
["Pestana Gordo Enorme"] = {
161283,
},
["Sorrateiro Sem-queixo Enorme"] = {
161284,
},
["Caindo do Carrilcruel"] = {
161289,
178486,
},
["Chamas do Terrorasa"] = {
161291,
},
["Determinação da Fissura"] = {
161292,
},
["Raiva do Esmagaferro"] = {
161293,
},
["Rapidez do Presamá"] = {
161294,
},
["Cosméticos Brilhasa"] = {
161296,
},
["Cuspe Impactante"] = {
161299,
161304,
161305,
},
["Instalando Cadeia de Postes"] = {
161300,
},
["Cuspe Grudento"] = {
161308,
161310,
161311,
161314,
316361,
396819,
},
["Cuspe Gosmento"] = {
161315,
161316,
161317,
161319,
161321,
161322,
1291993,
1291999,
1292005,
},
["Cosmetic Flamethrower"] = {
161320,
},
["Cuspe Explosivo"] = {
161323,
161324,
161325,
161327,
},
["Guarnição - Orc - Carregando Madeira Serrada"] = {
161329,
},
["Cuspe Fértil"] = {
161336,
161342,
161344,
},
["Pular para o Segundo Andar"] = {
161347,
},
["Pular para o Terceiro Andar"] = {
161348,
},
["Saraivada da Natureza"] = {
161349,
161350,
},
["Jaula de Morketh Aberta"] = {
161352,
},
["Seguidor: Lantresor da Lâmina"] = {
161361,
},
["Exterminar"] = {
161362,
196142,
203649,
403535,
403810,
441378,
441416,
441424,
441426,
447954,
1284932,
1284934,
1286276,
},
["Garrison - Attack -  Leadership (Reinforcements) Bar - Alliance"] = {
161374,
},
["Guarnição - Atacar - Barra de Reforços - Ramo"] = {
161375,
},
["Mordido"] = {
161379,
},
["Bônus de Armadura"] = {
161393,
},
["Bônus de Armadura %"] = {
161394,
},
["Genérico - Gerar alfa (50%)"] = {
161396,
},
["Arma S.N.U.R.F."] = {
161398,
},
["Trocar"] = {
161399,
403867,
1255971,
1264545,
1266608,
1288210,
1300040,
},
["Criar Diagrama da Guarnição - Alquimia, Nível 1"] = {
161400,
164105,
},
["Criar Diagrama da Guarnição - Ferraria, Nível 1"] = {
161401,
},
["Criar Diagrama da Guarnição - Joalheria, Nível 1"] = {
161402,
},
["Criar Diagrama da Guarnição - Escrivania, Nível 1"] = {
161403,
},
["Criar Diagrama da Guarnição - Alfaiataria, Nível 1"] = {
161404,
},
["Criar Diagrama da Guarnição - Encantamento, Nível 1"] = {
161405,
},
["Criar Diagrama da Guarnição - Couraria, Nível 1"] = {
161407,
},
["Criar Diagrama da Guarnição - Engenharia, Nível 1"] = {
161408,
},
["Área da Descoberta de Arnokk"] = {
161410,
},
["Expelir Magia: Gelo"] = {
161411,
172747,
172813,
177709,
},
["Guarnição - Barraca de Pesca - Criar carregamento de peixe"] = {
161412,
},
["Blingtron 5000"] = {
161414,
162218,
},
["Começar luta"] = {
161415,
161426,
317319,
},
["Imunidade Ôgrica"] = {
161417,
},
["Ensinar Nodo de Transporte: Wor'gol"] = {
161419,
},
["Evocar Morketh"] = {
161420,
162188,
162189,
162192,
162331,
},
["No Fundo do Fosso"] = {
161423,
178129,
320153,
1308041,
},
["Tubérculo de Raiz-estrela"] = {
161427,
161495,
},
["Morte Crédito"] = {
161430,
},
["Crédito de abate"] = {
161431,
},
["Teste sem imagem espelhada"] = {
161434,
},
["Criar lírio estrela prístino"] = {
161435,
},
["Bônus periódico de Cuspe Venenoso"] = {
161436,
},
["Missão: Patrulha Fogofrio"] = {
161438,
},
["Ilusão da Lua Negra"] = {
161440,
},
["Efeito secundário de feitiço do lacaio"] = {
161441,
163410,
},
["Cancelar efeito secundário de feitiço do lacaio"] = {
161442,
163411,
},
["Cuspe Quicante"] = {
161443,
161444,
161451,
161453,
161462,
},
["Cuspe Debilitante"] = {
161445,
306946,
306952,
306953,
307350,
307351,
307358,
307408,
},
["Teste para Jon"] = {
161454,
},
["<Modelo da Receita>"] = {
161455,
},
["Lacaio I.A. - Limpar alvo"] = {
161456,
},
["Enviar evento"] = {
161463,
161743,
161754,
},
["Gatilho periódico"] = {
161464,
161702,
161709,
161744,
161746,
161755,
161756,
},
["Visgo Quicante"] = {
161465,
161466,
161467,
161468,
161470,
},
["Gosma Quicante"] = {
161471,
161472,
161473,
161475,
161476,
161478,
},
["Recompensa Cega"] = {
161474,
161479,
161502,
176773,
176776,
249681,
249682,
249684,
249852,
},
["Instabilidade Saltante"] = {
161480,
161481,
161482,
161483,
161485,
},
["Defensor Fervoroso"] = {
161493,
},
["Pular tempo de construção de estrutura da Guarnição - Terreno grande 1"] = {
161494,
},
["Semente Quicante"] = {
161503,
161504,
161505,
161507,
},
["Bafo Vil"] = {
161509,
},
["Perdigoto"] = {
161510,
161511,
161512,
},
["Luz da Verdade"] = {
161513,
161515,
209196,
335059,
},
["Suspensão Vertical"] = {
161514,
161516,
},
["Sopro Cindidor"] = {
161517,
161519,
161520,
},
["Sopro Viajante"] = {
161521,
161524,
161525,
161526,
161528,
171233,
},
["Boneco de Treinamento Mecânico"] = {
161522,
},
["Galeria de Tiro - Cena do cliente"] = {
161523,
},
["Deixar torreta"] = {
161529,
},
["Esporo Volátil"] = {
161532,
},
["Cancelar teleporte para Cova dos Tigres"] = {
161536,
161537,
178130,
178131,
},
["Lacaio de K'ara Visual"] = {
161538,
},
["Doença da Sombra"] = {
161542,
170694,
170695,
},
["Evocar Nadur"] = {
161546,
},
["Elixir de Boca-de-leão"] = {
161548,
},
["Guarnição - Orc - Carregando Pedra"] = {
161555,
},
["Depenar"] = {
161556,
},
["Energia Difusa"] = {
161558,
161588,
161589,
},
["Abandonar veículo"] = {
161563,
165117,
},
["Ping sobre si"] = {
161564,
161565,
},
["Ping Peão"] = {
161566,
251480,
267591,
267650,
267674,
},
["Conduzir veículo"] = {
161567,
161571,
},
["Sopro Carregado"] = {
161569,
161572,
162239,
162254,
},
["Ping Camponês"] = {
161573,
},
["Energia Transbordante"] = {
161574,
161576,
161612,
161700,
163471,
163473,
173029,
263972,
390218,
394195,
},
["Impacto Carregado"] = {
161575,
161579,
161580,
212031,
342204,
370454,
370455,
},
["Aniquilação do Caos"] = {
161590,
},
["Gerador de Esporo"] = {
161593,
424005,
424008,
},
["Pisada de Ferro"] = {
161602,
161603,
161604,
161615,
161616,
161617,
},
["Bacia de Sangue"] = {
161606,
},
["Fenda: Centelhas"] = {
161607,
},
["Feitiço de Flor"] = {
161609,
165960,
165966,
165973,
165976,
},
["Efeito de feitiço do pilar"] = {
161614,
161638,
},
["Altercação do Altar: Aura de Evocação"] = {
161625,
},
["Seguidor Saberon - Feitiço de Interação"] = {
161628,
},
["Pilar ping - inserir cristal [INTERNO]"] = {
161636,
},
["Sobre o Altar"] = {
161637,
},
["Gerar Fragmento"] = {
161639,
},
["Escamas Eletrificadas"] = {
161640,
214480,
214481,
256111,
256113,
272658,
272659,
},
["Bico-de-grão Régio"] = {
161643,
},
["Carregando um cristal"] = {
161644,
},
["Camaleão"] = {
161645,
163702,
163703,
163704,
165400,
165453,
165454,
165457,
},
["Evocar Fragmento de Geodo"] = {
161649,
},
["Evocar efeito de raiz bunny"] = {
161657,
},
["Gatilho Feitiços múltiplos - Clipe Rei Florescer da Morte completo"] = {
161658,
},
["Trovão Retumbante"] = {
161659,
161660,
161662,
161663,
},
["A Caçada Continua: Evocar Aura (H)"] = {
161666,
},
["A Caçada Continua: Evocar Aura (A)"] = {
161667,
},
["Escudo ao chão!: Explosão do Cristal de Arkonita"] = {
161669,
},
["Evocar Hataaru"] = {
161671,
165611,
},
["Talvez Mo'mor saiba: Corda de Rapel - Subir"] = {
161672,
},
["Lança Explosiva"] = {
161675,
163445,
189460,
189463,
229052,
229053,
229055,
},
["Uma escolha a fazer: Rastreador de evento de missão dos Estábulos completo - Horda 01"] = {
161681,
},
["Uma escolha a fazer: Rastreador de evento de missão da Oficina completo - Horda 01"] = {
161682,
},
["Uma escolha a fazer: Escolha - Estábulos/Oficina - Horda"] = {
161683,
},
["Desaparecer Hataaru"] = {
161685,
},
["Evocar Arquimago Hadggar"] = {
161686,
161737,
161749,
161752,
161753,
},
["Ping Tigre"] = {
161687,
161688,
},
["Lamento Desesperado"] = {
161689,
},
["Habilidade da Guarnição"] = {
161691,
},
["Substituir habilidade da Guarnição"] = {
161693,
161694,
162130,
162131,
166498,
166499,
166500,
166502,
168474,
168478,
170098,
170109,
171333,
171334,
},
["Olhos Sangrentos: Hadggar sai"] = {
161695,
},
["Moltenrock Cosmetic Statue"] = {
161696,
161698,
},
["Irmãos de Pedra"] = {
161697,
},
["Evocar Guardião do Kirin Tor"] = {
161704,
161751,
},
["Forçar lançamento"] = {
161705,
161742,
161750,
161779,
162064,
165175,
165307,
165315,
165321,
165323,
165326,
165327,
},
["Efeitos de energização do pilar primário"] = {
161706,
},
["Ajudante de Desencantar (NÃO MOSTRAR)"] = {
161710,
},
["Lanche"] = {
161711,
},
["Olho do Tigre"] = {
161716,
196607,
196608,
282716,
284678,
},
["Cancelar aura"] = {
161717,
161747,
161757,
166252,
166390,
},
["Efeitos de energização do pilar secundário"] = {
161720,
},
["Efeitos de energização do pilar terciário"] = {
161721,
},
["Portal"] = {
161722,
161727,
162394,
162395,
162659,
162792,
162793,
162797,
163554,
163560,
163562,
163563,
163564,
163565,
163624,
163625,
163639,
163640,
172474,
172477,
172479,
172482,
172485,
172486,
177791,
177792,
177793,
177795,
177796,
183009,
183010,
185996,
190592,
190593,
190594,
190846,
190847,
190848,
190849,
191220,
191221,
191223,
191224,
195835,
200886,
213358,
216299,
220365,
227391,
229063,
229136,
232642,
232909,
233343,
233475,
245804,
250590,
253771,
253772,
253773,
253774,
254464,
255746,
257872,
303468,
303469,
306515,
312176,
312178,
323343,
326775,
326776,
326777,
326778,
329244,
329246,
329248,
333060,
334109,
334270,
334415,
334427,
335564,
341125,
342643,
343140,
362779,
369903,
389545,
416102,
416761,
448197,
448199,
448210,
460053,
460382,
462501,
471271,
1224043,
1227635,
1229522,
1230344,
1230597,
1230598,
1231036,
1233921,
1233934,
1233971,
1233975,
1235241,
1235242,
1237150,
1239596,
1241418,
1245598,
1247033,
1259858,
1259884,
1266015,
1266194,
1266198,
1266202,
1268894,
1268909,
1268911,
1268927,
1270119,
1270127,
1270128,
1275544,
1283520,
1283521,
1284540,
1284545,
1290753,
1311052,
1311728,
1311749,
1311753,
1311770,
1311779,
1311789,
1319653,
1320019,
1320547,
1320621,
1321347,
1324000,
1324047,
1324129,
1324275,
},
["Harmonização de Essência"] = {
161724,
375722,
},
["Evocar pilar primário"] = {
161725,
},
["Evocar pilar secundário"] = {
161726,
},
["Evocar pilar terciário"] = {
161728,
},
["Saqueável"] = {
161733,
},
["Javali de Carga"] = {
161734,
},
["Summon Ironbarb Skyreaver Vehicle"] = {
161738,
},
["Conceder Missão de Alquimia"] = {
161739,
},
["Cosmetic - SitChairLow and Eat Meat Breakable"] = {
161740,
},
["Evocar Luminrath"] = {
161741,
162384,
},
["Reproduzir cena"] = {
161762,
239255,
},
["Segurar Plaqueta"] = {
161764,
},
["Machado de Ferro"] = {
161765,
},
["Fogueira 6FX"] = {
161766,
},
["Orbe Guardião"] = {
161767,
161768,
215900,
215901,
},
["Olhos Sangrentos: Revelar Kilrogg"] = {
161771,
},
["Sopro Incinerante"] = {
161772,
161882,
161883,
161884,
},
["Gás Pútrido"] = {
161774,
240870,
240871,
},
["Extrator de Gás Goren"] = {
161775,
},
["Evocar Conjurador Luminrath"] = {
161776,
161777,
161897,
162326,
162327,
162328,
},
["Olhar do Príncipe Negro"] = {
161780,
},
["Cosméticos de gerar Troncovil"] = {
161782,
},
["Caos pré-lança Oni"] = {
161783,
},
["Banhado em Chamas"] = {
161784,
209250,
},
["Ponto de Amarra da Mão"] = {
161785,
},
["Debug - Garrison - Impose Need, Enemy Objective (Run) Self"] = {
161786,
},
["Um Tratado sobre Escrivania Draenoriana"] = {
161789,
},
["Garrison - Attack - Lightning Strike - Cosmetic"] = {
161790,
283299,
},
["Evocar Servo Astral"] = {
161793,
},
["Coração dos Bravos"] = {
161795,
},
["Sopro Trovejante"] = {
161796,
161801,
165817,
171900,
171902,
171914,
371276,
},
["Evocar Miráster da Lua Pálida"] = {
161799,
},
["Veneno Gélido"] = {
161809,
277870,
388304,
},
["Cuspe Nóxio"] = {
161811,
161824,
161827,
161833,
176035,
176037,
204970,
204973,
204974,
204976,
},
["Trovão Crepitante"] = {
161814,
161815,
161817,
161819,
197324,
197326,
203201,
409834,
},
["Completar missão"] = {
161822,
161870,
162463,
},
["Evocar Escavador Goblínico"] = {
161829,
161830,
161831,
161832,
},
["Suprimentos de Engenharia"] = {
161836,
},
["Teia Congélida"] = {
161844,
161852,
},
["Eco Ribombante"] = {
161845,
161848,
161849,
161871,
273076,
273077,
280400,
392640,
392641,
392642,
454026,
},
["Relatório de Inventário de Estraçalhador"] = {
161864,
},
["Relatório de Inventário de Skaggit"] = {
161866,
},
["Evocar Diabrete Quizilento"] = {
161872,
},
["Trovão em Cascata"] = {
161873,
161874,
161875,
161876,
},
["Estouro de Trovão"] = {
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
},
["Guarnição - Cosmético - Orc - Acessório"] = {
161885,
},
["Validar"] = {
161888,
161941,
162187,
162193,
162194,
162329,
162782,
162933,
162934,
162936,
},
["Campo de Ruptura"] = {
161889,
161934,
162325,
162779,
254771,
},
["Terra Rachada"] = {
161893,
164934,
164936,
164937,
164938,
188912,
},
["Chão Congelado"] = {
161894,
178583,
},
["Arroto de Gelo"] = {
161895,
161896,
},
["Evocar Hadggar"] = {
161898,
161916,
191739,
230064,
},
["Tomar a Colina: Evocar aura"] = {
161899,
},
["Runa do Quebrantador Vil"] = {
161901,
},
["Guarnição - Forçar Provocação"] = {
161908,
},
["Genérico - Face StringID aleatório (100 m)"] = {
161917,
},
["Chão Incendiado"] = {
161918,
},
["Fúria do Vindicante"] = {
161919,
165903,
326470,
},
["Genérico - Estandarte às costas do Espadachim Lâmina Ardente (Orc)"] = {
161926,
},
["Genérico - Estandarte às costas do Espadachim Lâmina Ardente (Orquisa)"] = {
161927,
},
["Não sem a minha honra: Horda - Crédito de abate - Abrir baú falso"] = {
161928,
},
["Bocada Perfurante"] = {
161932,
161933,
170487,
170489,
171231,
},
["Evocar Abjurante Belmara"] = {
161935,
161936,
161942,
162780,
162781,
162786,
},
["Bocada Dilacerante"] = {
161937,
161939,
},
["Olho Malévolo"] = {
161940,
1264005,
1276730,
},
["Disciplina sob Fogo"] = {
161945,
},
["Bruxa Má: Evocar Agente Reshad Outro"] = {
161951,
},
["Chegada do Horror das Sombras"] = {
161954,
},
["Bocada Devoradora"] = {
161955,
161967,
},
["Evocar Manifestante Goblínico"] = {
161958,
161959,
161960,
161961,
161962,
161964,
},
["Evocar Aparição Sombria"] = {
161963,
},
["Evocar Encarregado Thazwix"] = {
161965,
},
["Bruxa Má: Evocar Agente Percy Outro"] = {
161966,
},
["Cancela todas as Metamorfoses, Transformações e Imagens Espelhadas"] = {
161969,
},
["Mordida Perfurante"] = {
161970,
161971,
1216985,
1271749,
1290565,
},
["Mordida Dilacerante"] = {
161973,
161975,
173378,
263900,
265536,
270424,
270425,
270427,
285874,
285875,
365336,
366275,
375475,
},
["Sergeant Create Area Trigger"] = {
161976,
},
["Golpear Cena Quebrada"] = {
161977,
},
["Visual da arma"] = {
161983,
161991,
161992,
161994,
161998,
161999,
174112,
174113,
174114,
175311,
175312,
175316,
177850,
},
["Ira de Ferro"] = {
161985,
},
["Aniquilador de Ferro"] = {
161987,
161989,
162000,
162458,
162459,
169087,
186246,
},
["Cosmético Fogo Verde - MRN"] = {
161988,
179802,
},
["Aura de rastreamento de Hataaru"] = {
161993,
},
["Cosmético Bola de Fogo Vil"] = {
161995,
},
["Correias"] = {
162011,
},
["Inspiração Heroica"] = {
162026,
184264,
234042,
299825,
},
["Captain Create Area Trigger"] = {
162027,
},
["Infundido em Alma"] = {
162028,
},
["Visual de Flor Lunar"] = {
162029,
},
["Desaparecer todos os pilares"] = {
162053,
},
["Evocar - Zukaza"] = {
162054,
},
["Lança Giratória"] = {
162055,
162057,
162058,
},
["Julgamento do Carcereiro"] = {
162056,
},
["Rabada"] = {
162073,
255372,
255373,
},
["Espiral Fulgurante"] = {
162078,
175371,
},
["Presas Frias"] = {
162079,
162081,
},
["Impacto Profundo"] = {
162082,
162101,
162102,
162104,
1254857,
},
["Fingir de Morto Permanente (Queimado)"] = {
162084,
166794,
301208,
301421,
301422,
302713,
},
["Machado de Ferro Imbuído"] = {
162085,
162090,
162091,
162092,
162097,
},
["Garrison - Attack - Assign Invasion Kill Credit"] = {
162094,
},
["Cena: Girocóptero carrega caixa"] = {
162103,
},
["Tocha Flamejante"] = {
162110,
},
["Golpe Rasgaterra"] = {
162111,
},
["Me encontre na caverna: Evocar Lantresor da Lâmina"] = {
162115,
},
["Guia: Desvencilhar"] = {
162116,
},
["Chegou a Gormalho"] = {
162117,
},
["Cosmético - Fogo FX - Abrasando"] = {
162121,
180075,
},
["Estampa Inteligente"] = {
162123,
},
["Estampadores Inteligentes"] = {
162124,
162223,
162690,
162730,
},
["Chão Desmoronado"] = {
162125,
},
["Cena: Coletóptero carrega caixa"] = {
162126,
},
["Aquecer cenário Destino de Karabor"] = {
162129,
},
["Mestre das Escolhas"] = {
162134,
171738,
183257,
},
["Javali de Gelo Mecânico Realista"] = {
162135,
162210,
},
["Fazer desaparecer a si e às evocações"] = {
162159,
},
["Fase 2 - Salto"] = {
162161,
},
["Piso Superior"] = {
162162,
},
["Gatilho Para Investida do Borka"] = {
162164,
},
["Foguete-flor"] = {
162167,
162385,
162386,
},
["Aura de Gancho de Escalada e corda"] = {
162168,
},
["Gancho de Escalada e corda"] = {
162169,
162173,
162330,
},
["Posição Privilegiada"] = {
162171,
162571,
},
["Enraizar entre as mudanças de posição"] = {
162172,
},
["Rastreando recuperação de suprimentos"] = {
162176,
162177,
162931,
162932,
},
["Rastreando recuperação de prêmios"] = {
162178,
162179,
162928,
162929,
},
["Clicando no rastreamento"] = {
162180,
162181,
162926,
162927,
},
["Expelir Magia: Sombra"] = {
162184,
163580,
},
["Expelir Magia: Fogo"] = {
162185,
163582,
172685,
},
["Expelir Magia: Arcana"] = {
162186,
},
["Mecanóculos Cibergenéticos"] = {
162195,
},
["Mecanóculos de Visão Noturna"] = {
162196,
},
["Mecanóculos de Plasma"] = {
162197,
},
["Mecanóculos Guardafiada"] = {
162198,
},
["Retalhador da Retalha-ferro"] = {
162199,
},
["Parte-mísseis de Olhatorto"] = {
162202,
},
["Kit de Planador Goblínico"] = {
162204,
},
["Saque-o-rangue de Findle"] = {
162205,
},
["Furtivex 54"] = {
162207,
},
["Ultra Canivete \"Só-isso?\" Gnômico"] = {
162208,
169140,
},
["Centrífuga Buraco de Minhoca"] = {
162216,
},
["Trocatiro"] = {
162217,
},
["Veredito Final"] = {
162221,
198038,
282124,
336872,
337228,
337247,
383327,
383328,
383329,
414949,
1251812,
},
["Revés Vinculador"] = {
162227,
},
["Armadura Calcinante"] = {
162231,
177704,
177705,
306015,
334456,
},
["Evocar Sapo Guardião"] = {
162241,
},
["Mordida do Demônio"] = {
162243,
190226,
344859,
472554,
},
["Armadura Calcinada"] = {
162249,
},
["Pergaminho"] = {
162250,
174779,
275480,
275628,
},
["Artefato do Malho Imponente"] = {
162253,
162255,
162266,
},
["Cena: Morketh foge"] = {
162260,
},
["Dispensar Rãs Enlameadas"] = {
162262,
},
["Missão: Explosão do Portal do Mago parte 1"] = {
162267,
},
["A Destruição do Portal"] = {
162268,
164131,
},
["Cena: Morketh escala o muro"] = {
162269,
},
["Desafio dos Mestres: Lâmina desembainhada Horda crédito de abate"] = {
162272,
},
["Demonstração de \"Misericórdia\""] = {
162273,
170792,
},
["A Montanha Viva"] = {
162287,
},
["Acrescência"] = {
162288,
162893,
356305,
364569,
407876,
411932,
},
["Armamento Potencializado"] = {
162293,
162336,
162337,
},
["Pedra Viva"] = {
162302,
162303,
162305,
162307,
},
["Transmutado"] = {
162313,
},
["Passagem segura"] = {
162315,
},
["Destrua o Cristal Astral"] = {
162316,
},
["Missão cumprida - Listagem de Missão - O Rangari Esquivo"] = {
162317,
},
["Rugido Encorajador"] = {
162321,
290033,
312428,
},
["Fingir de Morto Permanente (Não Rastreável, não interativo e Imune)"] = {
162323,
},
["Bomba de Jovita"] = {
162332,
177455,
},
["Granada de Fumaça"] = {
162334,
},
["Congelar Pulmão"] = {
162339,
},
["Salva Cristalina"] = {
162346,
162347,
162370,
162371,
452205,
452210,
452934,
454011,
},
["Marcar Catapultas"] = {
162352,
162354,
162376,
162430,
162515,
162550,
},
["Transformar em Recurso da Guarnição"] = {
162367,
170888,
175836,
176549,
},
["Garrison - Cosmetic - Added Currency"] = {
162368,
},
["Lança-mísseis"] = {
162372,
},
["Voltar ao Chão"] = {
162373,
162374,
203379,
},
["Flagquest"] = {
162389,
},
["Expelir Magia: Arcano"] = {
162397,
162398,
},
["Consumir Salva Astrapi"] = {
162401,
},
["Pérola Brilhante"] = {
162402,
},
["Tintura Transmutada"] = {
162403,
},
["Fenda"] = {
162404,
162406,
192522,
193238,
193355,
274570,
274571,
310649,
390362,
},
["Salva de Mísseis X21-01A"] = {
162407,
162422,
162423,
},
["Jorro Calcinante"] = {
162421,
},
["TESTAR FEITIÇO"] = {
162425,
392261,
},
["Bônus de Miçanga Brilhosa TESTE"] = {
162426,
},
["Na Espiral Etérea"] = {
162427,
170305,
172082,
172330,
230298,
},
["Mod Scale -50%"] = {
162428,
},
["Evocar Gosma de Lava"] = {
162429,
162453,
162454,
162456,
170117,
},
["Ga'nar Shovel Visual"] = {
162431,
},
["Cosmetic - Shadowy Windwalk State"] = {
162436,
163728,
},
["Vou te ajudar a matar eles: Kajassa evoca controlador"] = {
162441,
},
["Cosmetic - Sit and Drink Breakable Effect"] = {
162442,
265885,
280986,
1249255,
},
["Cosmetic - SitGround and Drink Breakable"] = {
162443,
},
["Vou te ajudar a matar eles: evocar Caçadora Sombria Kajassa"] = {
162444,
},
["Generic - 1H Melee Instakill"] = {
162445,
},
["Caçadora Sombria Kajassa: Morte Instantânea por Bagata"] = {
162446,
},
["Caçadora Sombria Kajassa: Morte Instantânea por Raio"] = {
162447,
},
["Evocar Salva Astrapi"] = {
162449,
},
["Modificador de Escala -70%"] = {
162457,
},
["Lançar (Ambiente da Guarnição)"] = {
162461,
},
["Cosmetic - Spirit Rises from the Corpse (Not on player)"] = {
162462,
},
["Flutuação Instável"] = {
162465,
162466,
},
["Evocar Vulaa"] = {
162470,
},
["Engatilhas feitiços múltiplos - Amor de Lula Completo"] = {
162471,
},
["Guarnição - Carga Explosiva Goblínica"] = {
162473,
},
["Guarnição - Carga Explosiva Goblínica - Detonar"] = {
162474,
},
["Tremor Tectônico"] = {
162475,
162510,
178568,
},
["Armadilha de Aço"] = {
162480,
162487,
162488,
162496,
287194,
287209,
287218,
432625,
432627,
432783,
432784,
432786,
432787,
432790,
432791,
},
["Guarnição - Carga Explosiva Goblínica, Si"] = {
162481,
},
["Vincular Diagramas do Assolador de Cidades"] = {
162483,
162484,
162485,
162486,
},
["Identificando Alvos"] = {
162489,
162491,
162507,
},
["Eliminador de Alvos VX18-B"] = {
162494,
162500,
162509,
162513,
},
["Fetiche Samedi"] = {
162495,
},
["À caçada"] = {
162497,
},
["A bênção dos samedi: Caçador Sombrio J'wan - Reproduzir cena"] = {
162503,
},
["A bênção dos samedi: Caçador Sombrio Maloa - Reproduzir cena"] = {
162504,
},
["A bênção dos samedi: Caçador Sombrio Spar'kuhl - Reproduzir cena"] = {
162505,
},
["Recolher Verminoso"] = {
162517,
},
["Pilar Telúrico"] = {
162518,
162519,
162520,
162522,
166024,
171045,
370991,
371187,
372322,
372323,
373055,
396343,
397130,
397134,
},
["Chocar Ovo de Ikky"] = {
162521,
},
["Baluarte de Ferro"] = {
162523,
162547,
},
["Guarnição: Barraca de Pesca"] = {
162524,
},
["Aprender Especialização da Guarnição: Carregamento de Peixe"] = {
162527,
},
["Vento Refrescante de Jade"] = {
162530,
196725,
457397,
},
["Munição Exótica"] = {
162534,
},
["Warm Up Battle for Shattrath Scenario"] = {
162535,
},
["Munição Envenenada"] = {
162537,
162543,
170661,
173831,
},
["Munição Glacial"] = {
162539,
162546,
},
["Rocha Negra: Revelar Mão Negra"] = {
162540,
},
["Impacto da Provocação Periódica (Cabeça - Laranja - Sem Som)"] = {
162542,
162544,
},
["TEMPLATE - Gender Specific Transform"] = {
162549,
},
["Transformar Troll"] = {
162551,
},
["Noite Infinda"] = {
162552,
},
["Transformar Agrea"] = {
162553,
},
["Geodo de Poder"] = {
162560,
169281,
172062,
},
["Atrás do Véu"] = {
162563,
},
["Elixir das Sombras Elevado"] = {
162565,
},
["Rastreador de Morte de Geodo Trílio"] = {
162566,
},
["Evocar Magos do Kirin Tor"] = {
162567,
162643,
162646,
},
["Pergaminho de Teleporte em Massa"] = {
162568,
164202,
164203,
},
["Força do Rachador"] = {
162569,
},
["Míssil de Fumaça"] = {
162572,
},
["Entregar Diagrama"] = {
162573,
},
["Ajudar Anões"] = {
162575,
},
["Teste de Ativar Construção da Guarnição"] = {
162582,
},
["Aniquilação Astral"] = {
162586,
162597,
162599,
},
["AICast Targetting Template"] = {
162587,
170119,
},
["Salva de Emanações Tóxicas"] = {
162589,
162600,
162644,
},
["Consumir Esporo"] = {
162592,
},
["Cosmetic - Archimonde Fire (Sha)"] = {
162598,
},
["Visual do Prêmio"] = {
162601,
},
["Ashran Horde QA Test Area Trigger"] = {
162603,
},
["Ashran Alliance QA Test Area Trigger"] = {
162607,
},
["Temp Fúria da Terra Gerar Parede"] = {
162613,
},
["Amputando"] = {
162618,
},
["Pureza Lunar"] = {
162620,
162652,
282773,
282774,
282786,
},
["Apertar Detonador"] = {
162626,
},
["Vértice Sombra Preta (Permitir enquanto morto)"] = {
162629,
},
["Consumir Presa"] = {
162636,
},
["Evocar Gar'rok"] = {
162645,
},
["Levantar Barreiras!: Brilho do Cristal Telaari"] = {
162648,
},
["Evocar Agrea"] = {
162650,
},
["Evocar Aura de Agrea"] = {
162654,
},
["Zerar Dinheiro de Ashran"] = {
162656,
},
["Astilha da Montanha"] = {
162658,
},
["Liquefação"] = {
162661,
164459,
},
["Debug - Garrison - Push Need - Skaggit Becomes a Townie"] = {
162669,
},
["Revés Sangrento"] = {
162672,
254268,
292179,
},
["Partícula da Montanha"] = {
162674,
},
["Barril de Pólvora Vazador"] = {
162676,
},
["No'losh Spawn Cosmetics"] = {
162677,
},
["Arcanismo Selvagem"] = {
162679,
162686,
162687,
162688,
},
["Visão"] = {
162680,
187396,
229485,
229594,
229609,
297933,
},
["Cancelar Visão"] = {
162681,
162755,
162756,
},
["Rocha Negra: Cena da Equipe da Represa"] = {
162685,
},
["Colisão do Estampador"] = {
162691,
162731,
},
["Fissura"] = {
162694,
374335,
374790,
374792,
},
["Corda Sangarra"] = {
162695,
162718,
},
["Aura de Negação de Atributo - DPS Agilidade"] = {
162697,
},
["Aura de Negação de Atributo - DPS Força"] = {
162698,
},
["Aura de Negação de Atributo - DPS Intelecto"] = {
162699,
},
["Aura de Negação de Atributo - Tanque Agilidade"] = {
162700,
},
["Aura de Negação de Atributo - Curador Intelecto"] = {
162701,
},
["Aura de Negação de Atributo - Tanque Força"] = {
162702,
},
["Carregando caixote"] = {
162706,
172990,
},
["Debug - Garrison - Push Need - Put Peon to Work"] = {
162707,
},
["Guarnição - Fazenda - Assustar Peões"] = {
162708,
},
["Shields Up!: Telaari Crystal Glow Flavor"] = {
162709,
},
["Debug - Garrison - Push Need - Put Peon to Work, Self"] = {
162712,
},
["Canal de Corda (alvo atual)"] = {
162713,
},
["Debug - Garrison - Impose Need, Put Peon to Work (Skaggit)"] = {
162714,
},
["Sleet Cosmetic"] = {
162715,
},
["Evocar Chispa-chuva"] = {
162716,
},
["Corvo Medonho Arpoado"] = {
162717,
},
["Cosmetic Cave Fog"] = {
162719,
},
["Soltando Olin"] = {
162720,
},
["Desafio dos Mestre: Crédito de Abate da Lâmina Arrancada da Aliança"] = {
162725,
},
["Cosmético da Morte do Espreitador No'losh"] = {
162727,
},
["Cosmético - Orc Carregando Sacolas de Couro"] = {
162728,
},
["Saberon Mata o Corvo Medonho"] = {
162732,
},
["Batalha de Aquecimento para o Cenário de Shattrath"] = {
162733,
},
["Testar Feitiço"] = {
162734,
164003,
},
["Chamado do Senhor dos Bruxos"] = {
162735,
162737,
},
["Chamado do Lorde Bruxo"] = {
162736,
},
["Finalizando"] = {
162743,
163215,
164610,
166877,
172040,
172043,
172056,
172083,
172104,
172105,
172414,
},
["Canhões de Chamas"] = {
162745,
162774,
},
["Não sem a minha honra: Aliança - Crédito de abate - Abrir baú falso"] = {
162766,
},
["Salto Mortal Cortante"] = {
162769,
},
["Arakkoa segurando pergaminho"] = {
162770,
},
["Play Client-Side Scene: Head Toward Shattrath"] = {
162771,
},
["Rugido Colossal"] = {
162772,
164582,
332682,
332687,
332692,
332695,
332696,
332698,
346663,
},
["Pedra de Batalha de Treino de Teste"] = {
162784,
},
["Evocar Belmara"] = {
162791,
},
["test!!!"] = {
162795,
281461,
},
["Caldeirão do Alquimista Teste"] = {
162796,
},
["Summon Dialog Bunny"] = {
162799,
169872,
178332,
},
["Criatura do Pesadelo"] = {
162801,
},
["Nightmare Aggro Visual"] = {
162804,
},
["Deque de Ferro"] = {
162887,
},
["Nightmare Orb Spawn Flavor"] = {
162888,
},
["Deque da Lua"] = {
162889,
},
["Deque da Guerra"] = {
162890,
},
["Deque das Visões"] = {
162891,
},
["Paraquedas de Emergência"] = {
162898,
276838,
339156,
},
["Scene: The Only Way to Travel"] = {
162900,
163628,
},
["Moral de Batalha"] = {
162902,
},
["Pó Mágico"] = {
162906,
162948,
203988,
},
["Cosmetic - Sleep Zzz Breakable, Low"] = {
162907,
},
["Sangue Torpe"] = {
162908,
167129,
202314,
202315,
},
["Visões do Futuro"] = {
162913,
},
["Ampulheta Alada"] = {
162914,
},
["Espírito dos Senhores da Guerra"] = {
162915,
},
["Crânio da Guerra"] = {
162916,
},
["Força de Aço"] = {
162917,
},
["Distintivo do Cavaleiro"] = {
162918,
},
["Fogo do Pesadelo"] = {
162919,
193395,
193400,
221067,
},
["Bolsa de Morfeu"] = {
162920,
},
["Ka-caw"] = {
162922,
162924,
162970,
},
["Confusão do Pesadelo"] = {
162923,
},
["Mesa de Apoio"] = {
162935,
},
["Scene: Miall Runs Off"] = {
162937,
},
["NLC Encounter Grid Test"] = {
162938,
},
["teste"] = {
162941,
163001,
},
["Evocar Soldado da Aliança"] = {
162943,
},
["Evocar Miall"] = {
162944,
162945,
163646,
163655,
},
["Tufão de Plumas"] = {
162946,
162947,
331063,
331064,
},
["Espinhos Lacerantes"] = {
162949,
162951,
165115,
169585,
},
["Fila para os Guardiões de Mogu'shan"] = {
162952,
},
["Fila para a Galeria dos Mistérios"] = {
162953,
},
["Fila para a Chegada do Pavor"] = {
162954,
},
["Fila para o Pesadelo de Shek'zeer"] = {
162955,
},
["Fila para o Terraço da Primavera Eterna"] = {
162956,
},
["Fila para a Resistência Final da Lança Partida"] = {
162957,
},
["Fila para as Profundezas Abandonadas"] = {
162958,
},
["Fila para os Salões da Carne Moldada"] = {
162959,
},
["Fila para o Pináculo das Tempestades"] = {
162960,
},
["Fila para o Vale das Mágoas Eternas"] = {
162961,
},
["Fila para os Portões da Retaliação"] = {
162962,
},
["Fila para o Forte Subterrâneo"] = {
162963,
},
["Fila para a Queda"] = {
162964,
},
["Cancel Scene Test"] = {
162965,
},
["Guarnição - Explosivos Goblínicos - Nuvem de Poeria"] = {
162966,
},
["Guarnição - Carga Explosiva Goblínica - Detonar - Dano"] = {
162967,
},
["Dardo Telúrico"] = {
162968,
},
["Esporo do Sono"] = {
162969,
},
["Quebra-cerco Ígneo"] = {
162971,
},
["Ígneo"] = {
162973,
},
["Golpe Giratório"] = {
162974,
},
["Poste de Amarrar do Pesadelo"] = {
162979,
163022,
},
["Sibilar"] = {
162981,
},
["Area Trigger - Botani Bloom"] = {
162983,
},
["Pedra de Treinamento Feral"] = {
162984,
370240,
},
["Dummy- Bloom Trap"] = {
162987,
},
["Rocha Negra: Explosão da construção reforço"] = {
162988,
},
["Quebra-cerco Reforçado"] = {
162989,
},
["Borrifo do Sono"] = {
162991,
},
["Evocar Iktis"] = {
162993,
},
["Rédeas do Pesadelo"] = {
162997,
},
["Quebra-cerco Supercarregado"] = {
163002,
},
["Quebra-cerco Explosivo"] = {
163003,
163004,
},
["Cosmetic - SitChairHigh and Eat Meat Breakable"] = {
163005,
},
["Cosmetic - SitChairMed and Eat Meat Breakable"] = {
163006,
1225595,
},
["Cosmetic - Combat Attack Offhand (Thrust) (No Target)"] = {
163012,
},
["Pesadelo Forjado para a Guerra"] = {
163016,
163024,
},
["Harmonização Telúrica"] = {
163018,
},
["Harmonia Eólica"] = {
163019,
},
["Harmonia Ígnea"] = {
163020,
411650,
},
["Harmonia Aquática"] = {
163021,
},
["Mão Despedaçada: Explosão da Ponte"] = {
163023,
},
["Aniquilador Sorridente"] = {
163025,
},
["Essência da Vida em Fuga"] = {
163026,
163027,
},
["Quebrantador Vil Canalizando"] = {
163028,
},
["Escaping Life Essence Area Trigger"] = {
163029,
},
["Fila para o Cerco ao Repouso das Serpes"] = {
163031,
},
["Fila para a Queda do Asa da Morte"] = {
163032,
},
["Evocar Fúria Branca (Gerado)"] = {
163033,
},
["Mão Despedaçada: Quebrantador Vil FX"] = {
163034,
},
["Ataque Apressado"] = {
163035,
},
["Efeito de Bolha (até ser cancelado)"] = {
163038,
},
["Flame Vent Cosmetics"] = {
163039,
163045,
},
["Vitríolo Pálido"] = {
163042,
163046,
},
["Seguidor: Magíster Krelas"] = {
163043,
},
["Seguidor: Magíster Serena"] = {
163044,
},
["Paleobomba"] = {
163047,
163051,
},
["Flagelar"] = {
163048,
},
["Evocar Filho de Sethe"] = {
163049,
},
["Armamento Encantado Gerar"] = {
163050,
},
["Garrison - Attack - Complete Kill Credit"] = {
163052,
},
["Rugido Adrenalizado"] = {
163054,
169775,
},
["Fogueira Roxa"] = {
163055,
163056,
},
["Detonando o Desfiladeiro (Fogo)"] = {
163066,
},
["Guarnição - Carga Explosiva Goblínica - Detonar alerta pré-lançamento"] = {
163067,
},
["Sectário Petrificado"] = {
163068,
163072,
170444,
},
["Detonando o Desfiladeiro (Ar)"] = {
163069,
},
["Estátua Sofisticadíssima de Detalhes"] = {
163070,
},
["Detonando o Desfiladeiro (Terra)"] = {
163071,
},
["Infecção Debilitante"] = {
163074,
278190,
},
["Veteranice"] = {
163076,
},
["Imbuir Arma"] = {
163089,
163093,
327332,
327403,
327404,
327655,
327660,
327662,
},
["Fingir de Morto Permanente (Não Rastreável) (Não Atordoa)"] = {
163090,
167084,
},
["Atordoamento Permanente (Sem Visual)"] = {
163091,
},
["Cosmético - Estado de Gás Âmbar"] = {
163094,
},
["Imbuído"] = {
163095,
214336,
323463,
332535,
373805,
376128,
384264,
},
["Armamento Encantado - Periódico"] = {
163096,
},
["Evocar Armamento"] = {
163097,
174215,
},
["Pegar armas"] = {
163104,
163117,
163118,
},
["Ping Trash Shaman"] = {
163105,
},
["Não imbuir em aura"] = {
163106,
},
["Cura de Fiona"] = {
163107,
},
["Sulfúreo"] = {
163108,
},
["Forçar lançamento - Acordar o Gnomo"] = {
163114,
},
["Trigger Multi Spells - Paralyzed Herbalist"] = {
163115,
},
["Nova do Fragmento de Terra"] = {
163116,
},
["Dar Bronca"] = {
163121,
163125,
},
["Violão de Ossos"] = {
163123,
},
["Tiger Trigger"] = {
163128,
163129,
},
["Inflamado"] = {
163130,
},
["Pegar arma"] = {
163131,
},
["Evocar - Herborista Paralisado"] = {
163132,
},
["Evocar Veículo de Fera de Batalha da Horda de Ferro"] = {
163139,
163158,
},
["Evocar Fungo Mental"] = {
163141,
},
["Evocar Carniceiro Fúngico"] = {
163142,
},
["Runa das Trevas"] = {
163145,
},
["Névoa de Esporos"] = {
163147,
},
["Alto Parlacorvo"] = {
163148,
},
["Obter uma Pata"] = {
163150,
},
["Encantar Armamento"] = {
163152,
163153,
178168,
},
["Seletor de Alvo do Tigre"] = {
163154,
163156,
},
["Fazer desaparecer armas ativas"] = {
163159,
},
["Rodopio"] = {
163160,
184388,
184389,
384499,
384507,
},
["Escama de Dragão Enegrecida"] = {
163164,
163216,
},
["Triturar Almas"] = {
163165,
163235,
163238,
163239,
163363,
163364,
},
["Encantar Arma"] = {
163167,
},
["Escama Abissal"] = {
163168,
163218,
},
["Escala Prismática"] = {
163171,
163220,
},
["Ominous Portents: Generic Quest Zone-Specific 23 Invisibility"] = {
163172,
},
["Estátua do Boi Negro"] = {
163177,
},
["Escama de Dragão Gelada"] = {
163179,
163222,
},
["Detecção de Morte"] = {
163184,
},
["Definir Saque"] = {
163185,
},
["Quitina Nerubiana"] = {
163186,
163223,
214492,
214493,
214494,
},
["Pausa (1 segundo)"] = {
163187,
},
["Escama de Yormungar"] = {
163188,
163224,
},
["Couro Grosso de Fenoceronte"] = {
163190,
163225,
},
["Couro Imbuído em Cristal"] = {
163191,
},
["Escamas Vis"] = {
163193,
163228,
},
["Chama Final"] = {
163194,
1258738,
1258739,
1260083,
1260092,
1260520,
1264704,
1264705,
},
["Pelego Vil"] = {
163195,
163229,
},
["Marretão de Bult"] = {
163197,
},
["Escamas de Dragão Etéreo"] = {
163202,
163230,
},
["Escamas de Naja"] = {
163203,
163231,
},
["Escamas de Vento"] = {
163204,
163232,
},
["Tomando Notas"] = {
163207,
164999,
256935,
298877,
314224,
315292,
343476,
473322,
473325,
474260,
474672,
},
["Fraturar"] = {
163208,
163209,
163214,
170892,
170893,
170894,
191435,
225919,
225921,
227202,
},
["Lançar (Ambiente da Guarnição), Cabos de Machado"] = {
163213,
},
["Garrison Ambient, Axe Sticks, bullseye"] = {
163217,
},
["Prisma Refletor"] = {
163219,
163260,
170731,
},
["Garrison Ambient, Axe Sticks, Choose loc"] = {
163221,
},
["Couro Infuso com Cristal"] = {
163226,
},
["+100 Pontos de Bravura"] = {
163227,
},
["Pisão do Colosso"] = {
163233,
342898,
},
["Evocar Trituralma"] = {
163234,
},
["Fazer desaparecer ao chegar"] = {
163237,
},
["Okk Esmaga"] = {
163243,
163244,
},
["Rocha Negra: Armando os prisioneiros (H)"] = {
163246,
},
["Tomada de Crânios"] = {
163251,
},
["Fora da Caverna"] = {
163255,
},
["Aura de Repulsão do Presafria"] = {
163258,
},
["Guarnição, praticar machado para jogadores"] = {
163259,
},
["Garrison Ambient, Axe Sticks, Choose loc, For Players"] = {
163261,
},
["Garrison Ambient, Axe Sticks, Near Bull, 10 oclock"] = {
163262,
},
["Rocha Negra: Hadggar na represa"] = {
163263,
},
["Garrison Ambient, Axe Sticks, Near Bull, 2 oclock"] = {
163265,
},
["Aura de Aparição do Caos"] = {
163266,
},
["Reflexo Prismático"] = {
163267,
},
["Acampamento do Parlacorvo"] = {
163268,
},
["Esfera de Chi"] = {
163271,
163272,
179124,
179126,
327561,
},
["Chamafúria"] = {
163273,
},
["Armadilhas de Ogro"] = {
163275,
163278,
163279,
163303,
163304,
163305,
163306,
163307,
163390,
163642,
166568,
177395,
},
["Tendões Despedaçados"] = {
163276,
163498,
},
["Armadilha de Ogro"] = {
163277,
177391,
177392,
177396,
},
["Garrison Ambient, Axe Sticks, Near Bull, 7 oclock"] = {
163280,
},
["Garrison Ambient, Axe Sticks, Near Bull, 6 oclock"] = {
163281,
},
["Garrison Ambient, Axe Sticks, Near Bull, 5 oclock"] = {
163282,
},
["Guarnição - Machado do alvo - Saqueável"] = {
163285,
},
["Deformação Arcana"] = {
163289,
163297,
},
["Carta de Negraluna de Draenor"] = {
163294,
},
["Attach Spell Template"] = {
163298,
},
["Carregar Armas"] = {
163300,
216352,
259749,
1258238,
},
["Alarido da Multidão"] = {
163302,
213697,
213698,
214996,
214998,
336651,
341956,
},
["Ataque Devastador"] = {
163312,
163318,
163323,
},
["Rocha Negra: Explosão da represa"] = {
163319,
},
["Cinzas"] = {
163324,
186985,
187113,
187115,
356198,
393785,
405654,
405655,
},
["Trabalhar na Bigorna"] = {
163328,
},
["Fogofrio - Guarnição - Horda - Vincular"] = {
163331,
},
["Sopro Ígneo"] = {
163332,
163333,
170457,
170458,
},
["Disparo de Vísceras"] = {
163334,
167115,
},
["Guarnição - Evocar Relâmpago"] = {
163335,
},
["Portal Negro: Trem das almas"] = {
163341,
},
["Desagro > 100 m"] = {
163343,
163344,
},
["Musgo Rastejante 1"] = {
163347,
},
["Gerar Vorka"] = {
163348,
},
["Pira"] = {
163349,
357211,
357212,
373467,
373471,
373630,
393568,
431148,
431151,
431152,
1236970,
},
["Introdução da Estação Rangari"] = {
163350,
163351,
163354,
163355,
},
["Visão de Desconstrução"] = {
163352,
163353,
165526,
165537,
176619,
176620,
176731,
176736,
},
["Fragmento Arcano"] = {
163359,
163360,
163365,
163382,
163915,
166192,
166193,
166194,
166195,
166196,
},
["Esquadrão Bombardeiro"] = {
163362,
},
["Popular"] = {
163366,
163368,
163369,
163370,
},
["Ga'nar Full Shovel Visual"] = {
163367,
},
["Colher Esporos"] = {
163371,
},
["Volatilidade Arcana"] = {
163372,
163374,
163378,
166199,
166200,
166201,
166202,
},
["Cabo de Chupeta Defeituoso 9000-XL"] = {
163376,
},
["Explosão Fulgurante"] = {
163379,
1262513,
1262515,
},
["Abrindo a porta dos fundos"] = {
163381,
},
["Iktis transição para fora do eixo"] = {
163383,
},
["Salto de Emboscada"] = {
163384,
171917,
},
["Guarnição - Teste nagle - Criar unidade"] = {
163385,
},
["Evocar Thaelin"] = {
163387,
163436,
172899,
279688,
279689,
},
["O gosto do ferro: aura de evocação"] = {
163388,
},
["Sujeito da Multidão Morto"] = {
163392,
},
["Corredor Resiliente"] = {
163393,
},
["Evocar - Tropa Paralisada 001"] = {
163394,
},
["Mochila do Trabalhador da Terra"] = {
163398,
},
["Evocar - Tropa Paralisada 002"] = {
163401,
},
["Evocar - Tropa Paralisada 003"] = {
163403,
},
["Arroto Gélido"] = {
163404,
163407,
},
["Varrendo"] = {
163405,
259906,
259907,
267220,
273630,
315468,
447506,
455216,
455371,
1219118,
1248750,
1261981,
},
["Atrapalhar"] = {
163408,
471274,
471276,
1245372,
},
["Solo Congelado"] = {
163409,
215182,
215323,
246264,
261172,
261174,
300715,
300961,
303473,
303518,
303567,
353143,
353144,
387149,
387150,
1306353,
},
["Túnel de Vinhas Gorgrond"] = {
163412,
},
["Carnificina"] = {
163414,
163581,
164588,
164593,
164595,
212436,
262308,
263313,
337214,
383873,
383877,
1252539,
},
["CK Test Transform"] = {
163418,
},
["Encontre-nos no Posto Avançado Chuva Estelar: Abandonar missão"] = {
163419,
},
["Solo Ígneo"] = {
163422,
},
["Evento Lítico"] = {
163425,
173420,
},
["Cravejado de Flechas"] = {
163426,
},
["Garrison Ambient, Axe Sticks, For Players, Check Target"] = {
163427,
},
["Evocar Grulkor"] = {
163428,
163873,
171565,
173158,
},
["Operação de Mineração Draenaica"] = {
163429,
},
["Garrison Ambient, Axe Sticks, dmg, For Players"] = {
163430,
},
["Vento Ancestral"] = {
163437,
},
["Aura de Vento Ancestral"] = {
163438,
},
["Lentes Focalizadoras Prismáticas"] = {
163441,
170732,
},
["Evocar Rangari D'kaan"] = {
163442,
},
["Evocar Rangari Kaalya"] = {
163443,
},
["Gerar Krikka"] = {
163444,
},
["Ga'nar Escapes Scene"] = {
163452,
},
["Coletar Rocha Negra Volátil"] = {
163453,
},
["Carregando Rocha Negra Volátil"] = {
163454,
},
["Jogar Minério Volátil"] = {
163455,
},
["Periodically Check Demon Creator for Stealth"] = {
163460,
},
["Dar Vento Ancestral"] = {
163462,
},
["Trigger Miall"] = {
163467,
},
["Tenda da Miall"] = {
163470,
},
["Poder Dominador"] = {
163472,
173151,
},
["Teleporte de Cho'gall"] = {
163474,
},
["Gerar Miall"] = {
163475,
},
["Kill Credit: Miall"] = {
163476,
},
["Exibir Pontos de Geração de Pálidos"] = {
163478,
163479,
166122,
},
["Depot Leash Aura"] = {
163480,
1216829,
},
["Credit - Dead Fungal Heart"] = {
163481,
},
["Standing Anim"] = {
163482,
},
["Impacto da Operação de Mineração Draeneica"] = {
163484,
},
["Caldeirão do Alquimista - Orquídea"] = {
163486,
167619,
},
["Caldeirão do Alquimista - Lótus"] = {
163487,
167618,
},
["Caldeirão do Alquimista - Erválgida"] = {
163488,
},
["Caldeirão do Alquimista - Ervígnea"] = {
163489,
167623,
},
["Caldeirão do Alquimista - Papa-mosca"] = {
163490,
167617,
},
["Caldeirão do Alquimista - Florestrela"] = {
163491,
167621,
},
["Caldeirão do Alquimista - Ponta-de-seta"] = {
163493,
167620,
},
["Explosivos de Ferro"] = {
163494,
},
["Bomba Explosiva"] = {
163500,
189277,
},
["Lançar Bomba Explosiva"] = {
163501,
189278,
},
["Runa da Angústia"] = {
163502,
163503,
},
["Firestorm - v2 Aura"] = {
163504,
},
["Abrir: Angústia"] = {
163513,
},
["Abrir: Sombras"] = {
163514,
},
["Abrir: Trevas"] = {
163515,
},
["Confiscar Poder"] = {
163517,
},
["Scene: Miall Scale Wall"] = {
163519,
},
["Cancelar"] = {
163520,
202695,
215606,
232606,
345030,
357598,
369041,
369042,
388506,
397202,
406811,
416135,
427372,
439750,
441911,
464987,
464988,
473419,
1215862,
1221471,
1232735,
1232932,
1234298,
1244992,
1290468,
1299623,
},
["Bomba de Inhaca Tenebrosa"] = {
163522,
163523,
},
["Progresso do Bastião de Ferro A"] = {
163524,
},
["Progresso do Bastião de Ferro B"] = {
163525,
},
["Progresso do Bastião de Ferro C"] = {
163526,
},
["Progresso do Bastião de Ferro D"] = {
163527,
},
["Progresso do Bastião de Ferro E"] = {
163528,
},
["Progresso do Bastião de Ferro F"] = {
163529,
},
["Progresso do Bastião de Ferro G"] = {
163530,
},
["Feitiço de Interação (Cura)"] = {
163531,
},
["Manoplas de Placa da Rocha Negra"] = {
163536,
163537,
},
["Evocar - Ragari"] = {
163542,
},
["Conquista do Minério Completa"] = {
163543,
163556,
},
["Aura Arcana"] = {
163546,
298615,
1250712,
1264016,
},
["Ritual Circle Credit A"] = {
163551,
},
["Evocar Grulkor para Final"] = {
163552,
},
["Draenei carregando uma tábua"] = {
163553,
},
["Set Player To Check for Combat"] = {
163555,
},
["Executar com Mão Secundária"] = {
163558,
},
["Evocar - Ragari 002"] = {
163561,
},
["Evocar - Ragari 004"] = {
163566,
},
["Evocar - Ragari 003"] = {
163567,
},
["Completar a conquista"] = {
163569,
},
["Imunidade Astral"] = {
163572,
},
["Seguidor: Morketh Uivagume"] = {
163574,
},
["Matador do Escravagista"] = {
163577,
},
["Evocar Monstros"] = {
163578,
163595,
163596,
1301360,
1301363,
1301364,
1301365,
1322493,
},
["Iniciar Luta de Genessauros"] = {
163579,
},
["Alternar Barra de Poder"] = {
163584,
163585,
403875,
},
["Forçar jogador a evocar monstros"] = {
163588,
},
["Golpe Selvagem"] = {
163589,
166783,
256607,
276707,
277593,
289384,
344980,
375929,
1237889,
},
["Scene: Sethekk Ritual Circle A"] = {
163591,
},
["O Orgulho de Lok-rath: Evocar Uruk Talhador"] = {
163593,
},
["Arremessar Machadinha"] = {
163597,
163598,
173112,
173113,
193265,
212357,
},
["Check Out of Combat"] = {
163600,
},
["Combat Ping Aura"] = {
163601,
},
["Evocar Criança 1"] = {
163602,
},
["Evocar Criança 2"] = {
163603,
},
["Evocar Criança 3"] = {
163604,
},
["Ancião Descansando"] = {
163605,
},
["Pisotear Círculo Ritual"] = {
163609,
},
["Esfolado"] = {
163614,
253046,
},
["Círculo Sangrento"] = {
163616,
},
["Iron Bastion Scene"] = {
163618,
},
["Evocar Magos"] = {
163619,
163620,
163621,
163622,
163650,
163651,
163653,
163654,
},
["Teleporte da Aliança"] = {
163627,
226284,
},
["Seguidora: Miall"] = {
163629,
},
["Ping Firestorm Stalker"] = {
163631,
},
["Firestorm V2 - Targeting"] = {
163632,
},
["Monções do Magma"] = {
163633,
},
["Firestorm V2 - Pick Stalker to Fire"] = {
163634,
},
["Firestorm V2 - Missile"] = {
163636,
},
["Trigger Artillery Strike"] = {
163638,
},
["Cristaleria Draeneica"] = {
163643,
},
["Sentar e Trabalhar"] = {
163645,
},
["Evocar Cromem"] = {
163647,
163652,
},
["Ritual Circle Credit B"] = {
163648,
},
["Ritual Circle Credit C"] = {
163649,
},
["Scene: Sethekk Ritual Circle B"] = {
163656,
},
["Scene: Sethekk Ritual Circle C"] = {
163658,
},
["Atualizar Interações (Área 150 m)"] = {
163659,
166555,
},
["Cancel Combat Check Aura"] = {
163660,
},
["Noite de Cho'gall"] = {
163661,
},
["Talho Flamejante"] = {
163662,
163664,
163665,
163668,
163669,
163670,
403203,
407544,
407547,
},
["Calor Pulsante"] = {
163666,
429740,
429742,
},
["\"Regeneração\" do Lança-chamas"] = {
163667,
261728,
},
["Cancelar carregamento de minério"] = {
163673,
},
["Cosmetic Grow"] = {
163679,
},
["Cosmetic - Orange Acid Spew"] = {
163680,
},
["Serrando Madeira"] = {
163681,
283079,
},
["Passo Ligeiro"] = {
163683,
209679,
209681,
},
["Venha comigo se quiser viver"] = {
163684,
},
["Prisma"] = {
163686,
235460,
235461,
235462,
235473,
235474,
235475,
},
["Chama Enfeitiçada"] = {
163687,
163692,
163694,
},
["Silencie as Máquinas de Guerra: Fogo na Máquina de Guerra"] = {
163688,
},
["Esfera Sanguínea"] = {
163689,
166591,
},
["Vinheta Recompensa de EXP"] = {
163693,
},
["Debug - Garrison - Push Need - Ground Target"] = {
163695,
},
["Estilhaços Ressonantes"] = {
163696,
163699,
},
["Prisioneiro de Tanaan: Corrente no Pescoço"] = {
163701,
},
["Restauração Abrupta"] = {
163705,
},
["Pó Brilhante"] = {
163706,
163707,
278917,
},
["Fogueira Enfeitiçada"] = {
163708,
},
["Carregar Feno"] = {
163709,
218099,
},
["Tiro Brilhante"] = {
163710,
},
["Garra Estraçalhante"] = {
163716,
203800,
},
["Garrison - Attack - Goren Eating Building, Target Impact"] = {
163717,
},
["Evocar - Ragari (Explorando a Flor)"] = {
163718,
},
["Tocar Harpa"] = {
163720,
311139,
346012,
371097,
386734,
},
["Item - Dano instantâneo de efeito secundário de arma de duas mãos"] = {
163721,
},
["Item - Dano AdE instantâneo de efeito secundário de arma de duas mãos"] = {
163722,
},
["Item - Efeito Secundário do Berloque - Evocar Guardião"] = {
163727,
},
["Evocar Emboscador Goren"] = {
163729,
163730,
164893,
},
["Serraria/ Escolha da Arena de Pugilato"] = {
163731,
},
["Ping Crystal - Deactivate [INTERNAL ONLY]"] = {
163732,
},
["Entreposto da Arena de Pugilato"] = {
163734,
163735,
164027,
164029,
171462,
171463,
171865,
171866,
180988,
180990,
},
["Entreposto da Serraria"] = {
163736,
163737,
164026,
164028,
171440,
171460,
171868,
171869,
180989,
180991,
},
["Aprender Especialização da Guarnição: Pescando Iscas"] = {
163738,
},
["Aprender Especialização da Guarnição: Cavernícola"] = {
163739,
},
["Sangue Maculado"] = {
163740,
184357,
255558,
255559,
255592,
260670,
1214373,
1241785,
1310013,
1310099,
1310102,
1310104,
},
["Vórtice Telúrico"] = {
163743,
},
["Impacto de Cinzas"] = {
163745,
344433,
424420,
},
["Estado de Proscrito Disparar Míssil"] = {
163746,
},
["Malfunctioning Crystal Aura [INTERNAL ONLY]"] = {
163748,
},
["Destroy That Dummy"] = {
163749,
},
["Rugido de Ferro"] = {
163753,
163754,
},
["Mãe Viúva"] = {
163758,
},
["Mordida Fria"] = {
163759,
163760,
},
["Evocar Batedor Valdez"] = {
163761,
},
["Guardião da Geada"] = {
163764,
163766,
},
["Colar de Dente Ôgrico"] = {
163767,
},
["Jogar Peixe"] = {
163769,
260533,
373945,
399941,
399943,
430332,
},
["Rocha Negra: Da Caverna à Serra"] = {
163770,
},
["Lua Negra: Revelação de Ner'zhul"] = {
163772,
},
["Malho Sangrento"] = {
163773,
277014,
},
["Cosmetic - Attack Unarmed w/Large Metal Sound (seen only by caster)"] = {
163774,
},
["Cosmetic - Arakkoa Outcast Read Scroll"] = {
163775,
},
["Reverse Cast Launch NPC Pet Battle"] = {
163778,
},
["Goren emerge da parede vertical"] = {
163779,
},
["Represa da Rocha Negra: Forçar fase"] = {
163783,
},
["Cogumelos Explosivos"] = {
163784,
},
["Injured Crewman Healing Tracker Dummy"] = {
163787,
},
["Injured Crewman Healing Tracker"] = {
163788,
},
["Goren escala a parede"] = {
163789,
},
["Enfaixando"] = {
163792,
192960,
249236,
255316,
258650,
258651,
267467,
269034,
274450,
280642,
297415,
303713,
305584,
308000,
312580,
318032,
343928,
344309,
354656,
385014,
387050,
387632,
389988,
390292,
390798,
401534,
411120,
429896,
429975,
472753,
1220960,
1224464,
1225978,
1228234,
1233967,
1237363,
1241221,
1265337,
1277859,
1288446,
},
["Fungo Explosivo"] = {
163793,
163794,
332946,
},
["Silencie as Máquinas de guerra: Evocar Máquina de Guerra da Horda de Ferro - Aliança"] = {
163795,
},
["Evasiva Especial"] = {
163797,
},
["Portal Negro: Exército Massivo"] = {
163799,
},
["Dispersão Anímica"] = {
163800,
163801,
169694,
188495,
188500,
},
["A Estrela Negra Virá"] = {
163805,
},
["Portal Negro: Hadggar desativa bombas"] = {
163806,
},
["Portal Negro: Revelar de Gul'dan"] = {
163807,
},
["Desviar Poder"] = {
163812,
163814,
},
["Destruindo Totem"] = {
163819,
192481,
192952,
200413,
262225,
},
["Eu sou um Carrinho de Mão draeneico"] = {
163821,
},
["Evocar armamento encantado"] = {
163822,
174217,
},
["Toca de Centopeia na Rocha"] = {
163824,
},
["Presença Santa"] = {
163825,
163826,
},
["Saltar para Ponto de Salto"] = {
163828,
},
["Teleporte para Ponto de Salto"] = {
163829,
},
["Evocar Introdução Corvo Medonho"] = {
163831,
},
["Honra do Campeão"] = {
163869,
164012,
164107,
164123,
164139,
164151,
164213,
164221,
164407,
164415,
164420,
},
["Sulcado"] = {
163871,
},
["Pack Talbuk Aura [INTERNAL ONLY]"] = {
163872,
165141,
},
["Ultrarregeneração de Mana"] = {
163874,
},
["Talbuk Bridle [INTERNAL ONLY]"] = {
163875,
},
["Morte do Tentáculo"] = {
163877,
},
["C5"] = {
163879,
},
["Sede de Sangue do Carantonha"] = {
163880,
163883,
164015,
164017,
164018,
164019,
},
["Evocar Gladiador"] = {
163881,
163899,
},
["Cosmetic - Mushroom Infection"] = {
163889,
163892,
163894,
},
["Lança Acordo com a escuridão"] = {
163890,
},
["Teto Desabando"] = {
163891,
},
["Feixe da Labuta"] = {
163893,
},
["Interstício do Tanque"] = {
163895,
},
["Feixe da Labuta (Madeira)"] = {
163896,
},
["Precisamos de um entreposto - Abandonar"] = {
163901,
163904,
163905,
},
["Rochas Esmagadoras"] = {
163902,
163903,
},
["Cosmetic - Orange Gas State (12.00)"] = {
163907,
},
["Holding Spear [INTERNAL ONLY]"] = {
163908,
},
["Feixe Brilhante"] = {
163909,
163910,
163911,
168484,
168486,
},
["Ardil"] = {
163912,
},
["Visual de Raio Brilhante"] = {
163914,
},
["Capturar Filhote de Goren"] = {
163917,
},
["AE Ping"] = {
163919,
},
["Narrador da Introdução"] = {
163922,
},
["Plantar Bomba de Mana"] = {
163928,
245010,
},
["Não mire em mim!"] = {
163932,
},
["Aura de inclusão de repulsão"] = {
163934,
},
["Me deseje sorte"] = {
163935,
},
["Alvejando repulsão"] = {
163937,
},
["Repulsão de Rocha Esmagadora"] = {
163938,
},
["Solo Ardente"] = {
163940,
213278,
228910,
228988,
267874,
377542,
401167,
401168,
401170,
401237,
401244,
401249,
403808,
406988,
406989,
413326,
417610,
417631,
417632,
421788,
426629,
426630,
429265,
430532,
},
["O cargueiro chegou: Evocar Thaelin Forjanegra"] = {
163942,
},
["Desfungação: Queimando fungos"] = {
163944,
},
["Carrier Has Arrived: NPCs Laughing - QZ-S 1 Aura Vision Rq'd"] = {
163945,
},
["Cosmetic - Orange Gas State - Base (8.00)"] = {
163946,
},
["Lança-chamas QR58"] = {
163949,
},
["Carregando cesta do proscrito"] = {
163951,
},
["Chamas Cauterizadoras"] = {
163955,
163959,
163960,
},
["Teleporte das Rochas Esmagadoras"] = {
163956,
},
["Seta de Esporos"] = {
163957,
440181,
1258893,
},
["Pode usar Batida"] = {
163961,
},
["Cancelar 163961 no Brutamontes"] = {
163962,
},
["Carrier Has Arrived: Mod Aura Vision - Quest-Specific 1"] = {
163963,
},
["Temporizador de Vapor do Pilar de Fogo"] = {
163967,
},
["Estrela de Ferro do Tipo III"] = {
163969,
163971,
163972,
163979,
},
["Fire Pillar Steam Cosmetic"] = {
163970,
},
["Impacto Torpe"] = {
163975,
163977,
163978,
224515,
},
["Bola Torpe"] = {
163981,
163982,
163983,
163985,
163986,
},
["Ira Arcana: Deslocamento"] = {
163988,
},
["Ira Arcana: Fortificação"] = {
163989,
},
["Ira Arcana: Replicação"] = {
163990,
},
["Bile Concentrada"] = {
163991,
163993,
163994,
163995,
1303484,
},
["Bile Explosiva"] = {
163996,
163998,
163999,
164000,
},
["Marcado: Deslocamento"] = {
164004,
},
["Marcado: Fortificação"] = {
164005,
},
["Marcado: Replicação"] = {
164006,
},
["Ao Alcance: Deslocamento"] = {
164007,
},
["Ao Alcance: Replicação"] = {
164008,
},
["Transcender"] = {
164009,
},
["Prevenção contra Evocação de Emboscador Goren"] = {
164011,
},
["Evocar Gronn/Rexxar"] = {
164016,
164056,
164085,
},
["Estandarte do Brado Guerreiro"] = {
164024,
},
["Escolha entre Serraria / Arena de Pugilato "] = {
164025,
},
["Rocha Negra: Portal da Água de Hadggar"] = {
164031,
},
["Sua Base, Suas Regras - Abandonar"] = {
164032,
164033,
164034,
},
["Teleporte para Galeria de Tiro"] = {
164041,
},
["O gosto do ferro - Aura do jogo"] = {
164042,
},
["Cancelar aura do jogo"] = {
164043,
},
["Encontro com as Mantícoras de Batalha de Nagrand: Nuvem de Poeira, rastro pequeno"] = {
164045,
},
["Sombras de Skettis: Completo"] = {
164046,
},
["Pesadelo de Onirodinia"] = {
164048,
},
["Evocar Meca-retalhador 5000"] = {
164050,
},
["Kill Credit - Kickboxer Vaandaam"] = {
164055,
},
["Névoa de Esporos Vermelhos"] = {
164057,
},
["Estrondo 2"] = {
164060,
},
["Ativar Estrela de Ferro"] = {
164062,
168500,
},
["Ao Alcance: Fortificação"] = {
164069,
},
["Kill Credit - Y'kish"] = {
164070,
},
["Lançar Laminosserra"] = {
164071,
164583,
},
["Batida Elétrica"] = {
164072,
164073,
},
["Ressonância Destrutiva: Deslocamento"] = {
164075,
164086,
},
["Ressonância Destrutiva: Fortificação"] = {
164076,
164088,
},
["Ressonância Destrutiva: Replicação"] = {
164077,
164096,
},
["Chute Hidráulico"] = {
164078,
},
["Kill Credit - Bruto"] = {
164079,
},
["Garrison - Attack - Goren Spawn in"] = {
164082,
},
["Carregando Caldeirão"] = {
164083,
},
["Encher Medidor de Óleo"] = {
164089,
},
["Test - Get Adverts"] = {
164097,
},
["Cancelar Evocações"] = {
164098,
352272,
363900,
365363,
365364,
365589,
387696,
1215860,
1225124,
1226346,
1269362,
},
["Defending the Mine [INTERNAL ONLY]"] = {
164099,
},
["Guiar veículo retalhador"] = {
164101,
},
["Ceifador"] = {
164102,
170099,
259899,
},
["Empunhando Lança"] = {
164104,
164121,
},
["Conduta de Boca de Guerra"] = {
164110,
164116,
164117,
164118,
164119,
164120,
},
["Fumaça da Arma"] = {
164122,
},
["Anims: Hover -> Stand"] = {
164126,
},
["Goren Come Cristal"] = {
164129,
},
["Evocar - Espírito de Auchindoun"] = {
164130,
164146,
164147,
164148,
164149,
164150,
164152,
164153,
},
["Vingança de Maguula"] = {
164133,
164134,
164135,
164136,
},
["Carregando Armas"] = {
164137,
441008,
},
["Kill Credit Anima"] = {
164138,
},
["Interagir com objeto de missão"] = {
164141,
},
["Destroço de Retalhador"] = {
164142,
},
["Rapidez de Sasha"] = {
164143,
164144,
164145,
},
["Tiro Mortal de Kash'drakor"] = {
164154,
164156,
164158,
164159,
},
["Kill Credit Weaponizer Brak"] = {
164155,
},
["Gerar Destroço de Retalhador"] = {
164157,
},
["Guarnição - Atacar - Fase 2 - Crédito de abate designar invasão"] = {
164160,
},
["Kill Credit - Heart of Zangar"] = {
164162,
},
["Escravidão"] = {
164166,
},
["Garrison - Attack - Assign Invasion Kill Credit, Generic Attack Stage"] = {
164169,
},
["Destroço de Projétil do Retalhador"] = {
164172,
164184,
164185,
},
["Mestre dos Escravos Broon Materializando"] = {
164174,
},
["CPP9000"] = {
164175,
},
["Marca do Caos: Deslocamento"] = {
164176,
},
["Marca do Caos: Fortificação"] = {
164178,
},
["Bomba da Rocha Negra"] = {
164183,
164187,
164188,
164236,
164237,
164238,
168102,
168112,
168118,
168370,
168373,
168386,
169013,
169014,
169015,
169016,
},
["Elemental Escravizado"] = {
164190,
},
["Marca do Caos: Replicação"] = {
164191,
},
["50.000 Volts"] = {
164192,
164224,
},
["Garrison - Attack - Assign Invasion Kill Credit, Stage 2"] = {
164195,
},
["Etiqueta de Foguete Destruidor G-14"] = {
164196,
},
["Foguete destruidor G-14"] = {
164197,
},
["Play Client-Side Scene: Weaponizer Brak Leaves"] = {
164199,
},
["Kill Credit Mangled Gronn"] = {
164200,
},
["Voo da Guarnição para Talador"] = {
164201,
164244,
},
["And Justice for Thrall: Play Cinematic in Scenario w/Teleport"] = {
164204,
177101,
},
["And Justice for Thrall: Play Cinematic on Gorehowl w/o Teleport"] = {
164205,
177082,
},
["Justiça para Thrall: Fim do vídeo 02 - Teleporte para as Pedras da Profecia"] = {
164208,
},
["Proteja-se"] = {
164209,
164210,
164211,
},
["Terogarrinha"] = {
164212,
},
["Anulamento de Akaani"] = {
164214,
164215,
164216,
164217,
},
["Garrison - Attack - Assign Invasion Kill Credit, Generic Attack Stage, Sub-boss"] = {
164219,
},
["Lobo Guerreiro do Lobo do Gelo"] = {
164222,
},
["Y'lusão de Y'kish"] = {
164223,
164229,
164230,
},
["Mortalha Ilusória"] = {
164226,
},
["Nova de Força: Deslocamento"] = {
164232,
164252,
},
["Flechas Ardentes"] = {
164234,
164628,
164632,
164635,
166805,
172810,
},
["Nova de Força: Fortificação"] = {
164235,
164253,
},
["Achivement Credit"] = {
164239,
187045,
207766,
215376,
233346,
253603,
316724,
335976,
335978,
336172,
358178,
391315,
391363,
415430,
418804,
455604,
1216776,
1271933,
},
["Feridas Hemorrágicas"] = {
164241,
},
["Living Mushroom L1 VISUAL"] = {
164245,
},
["Cogumelo Rejuvenescedor N1 VISUAL"] = {
164246,
},
["Dar item - Relatório de Conchita"] = {
164249,
},
["Evocar Veículo Subterrâneo Goren"] = {
164250,
164333,
164359,
164360,
164361,
170549,
},
["Chute do Pezão"] = {
164251,
276992,
453906,
},
["Demônio Decaído"] = {
164256,
164267,
},
["Missão Completa"] = {
164260,
},
["Tiro Penetrante"] = {
164264,
164271,
164279,
289850,
},
["Contratar Ka'la dos Lobos de Gelo"] = {
164268,
},
["Batalha em Nagrand: Voo da Guarnição da Aliança para Nagrand"] = {
164269,
},
["Pisada em Túnel"] = {
164270,
},
["General Trigger"] = {
164272,
180738,
180948,
190891,
195316,
197904,
199289,
200206,
201232,
204950,
206527,
208624,
208872,
208948,
208949,
208950,
216522,
224248,
224334,
224345,
224351,
226545,
262221,
263335,
345012,
345016,
345017,
345018,
345101,
415411,
},
["Vilipendiado"] = {
164274,
},
["Casca Quebradiça"] = {
164275,
177091,
},
["Evocar Cristal Defeituoso"] = {
164277,
},
["Saraivada de Flechas Serrilhadas"] = {
164278,
164370,
164371,
164373,
164374,
164648,
166896,
166914,
166923,
},
["Explosão de Calor"] = {
164280,
395541,
395542,
395543,
395544,
},
["Missão: Matar os Corrompidos"] = {
164281,
},
["Gul'dan's Prison: Summon Aura A"] = {
164282,
},
["Gul'dan's Prison: Summon Aura B"] = {
164283,
},
["Gul'dan's Prison: Summon Aura C"] = {
164284,
},
["Transição de Pinno"] = {
164285,
},
["Evocar Quebrantador Vil A"] = {
164286,
},
["Evocar Quebrantador Vil B"] = {
164287,
},
["Evocar Quebrantador Vil C"] = {
164288,
},
["Evocar Aberração Arcana Deslocadora"] = {
164299,
},
["Evocar Aberração Arcana Fortificada"] = {
164301,
},
["Evoca uma Aberração Arcana Replicadora"] = {
164303,
},
["Alma de Quebrantador Vil FX"] = {
164308,
},
["Armaduras de Mago"] = {
164309,
},
["Ashran Lane Mob Scaling Aura"] = {
164310,
178838,
},
["Mirando Coice"] = {
164312,
},
["Contratar Daleera Presa Lunar"] = {
164316,
},
["Batalha em Nagrand: Voo da Guarnição da Horda para Nagrand"] = {
164317,
},
["Criar Disfarce Sargerei"] = {
164321,
},
["Golpe Exato"] = {
164323,
},
["Comungar com Drek'Thar"] = {
164326,
},
["Maldição de Sethe"] = {
164329,
},
["Disfarce Goren"] = {
164332,
},
["Impacto da Maldição de Sethe"] = {
164335,
},
["Teleporte para Deslocamento"] = {
164336,
},
["Ira de Teron'gor"] = {
164338,
},
["Túnel Subterrâneo"] = {
164339,
},
["Imunidade do Quebrantador Vil"] = {
164344,
},
["Dar Item - Pelagens Perfeitas"] = {
164345,
},
["Ódio Imorredouro: Feitiço Conclusivo"] = {
164346,
},
["Evocar Escavão Carvoparte"] = {
164347,
166725,
},
["Disfarce Sargerei"] = {
164352,
164353,
164354,
176567,
176568,
176569,
},
["Sopro Ressequido"] = {
164357,
},
["Ordens Imperiais"] = {
164358,
},
["Recolhendo Pelagem de Lobo"] = {
164365,
},
["Chamado do Caos Completo"] = {
164372,
},
["Feixe do Quebrantador Vil"] = {
164376,
164510,
164511,
},
["Estrondo 1"] = {
164377,
},
["Carregar Cristal"] = {
164379,
179875,
202594,
250309,
408554,
408568,
},
["Canalizar Cristal"] = {
164381,
},
["_JKL Performance Test"] = {
164383,
},
["Armando Bomba de Fogo"] = {
164385,
},
["Globule Cosmetics"] = {
164391,
209927,
},
["Cancelar Canalização"] = {
164393,
},
["Bagagem de Carroça da Guarnição"] = {
164395,
},
["Corda Esquerda da Carroça da Guarnição"] = {
164400,
},
["Evocar - Espírito Defensor"] = {
164401,
164402,
164404,
164405,
},
["Saraivada de Flechas de Guerruivo"] = {
164403,
},
["Ignição de Guerruivo"] = {
164406,
},
[" Esfolador Ensandecido"] = {
164409,
164412,
164413,
164414,
},
["Justiça de Jonaa"] = {
164416,
164417,
164418,
164419,
},
["Corda Direita da Carroça da Guarnição"] = {
164422,
},
["Pera Voadora"] = {
164423,
},
["Fogueira do Esfolador"] = {
164424,
164425,
164430,
164431,
164432,
},
["Provocação Imprudente"] = {
164426,
},
["Evocar Vexin"] = {
164433,
},
["Cosmetic Jump Charge From Water"] = {
164434,
},
["Explosão da Pera"] = {
164435,
},
["Evocar Glóbulo Aquoso"] = {
164437,
},
["Chutando"] = {
164440,
170014,
170015,
170029,
170030,
170059,
170062,
184447,
189468,
190709,
193853,
209989,
268812,
1242533,
},
["Canalizar Escudo"] = {
164442,
},
["Explosão de Lodo"] = {
164447,
},
["Guarnição - Atualizar Gerações Condicionais"] = {
164451,
},
["Palavra Sombria: Loucura"] = {
164452,
335467,
471800,
},
["Remover Disfarce Goren"] = {
164453,
165121,
},
["Wor'gol Area Credit"] = {
164454,
},
["Empunhar Espada"] = {
164455,
214969,
},
["Veneno Torpe"] = {
164462,
173965,
173968,
},
["Evocar - Qiana Umbraluna - Luta de Pálidos"] = {
164473,
},
["Afiar Garras"] = {
164474,
},
["Forma de Felino Feroz"] = {
164476,
},
["Evocar Voo de Anima para o Entreposto"] = {
164477,
166580,
},
["Bocarra Pustulenta"] = {
164478,
171526,
},
["Evocar Bruxo"] = {
164483,
},
["Pisada do Malhorrendo"] = {
164489,
},
["Evocar Glóbulos"] = {
164490,
},
["Instantly Despawn Personal Phase"] = {
164496,
165853,
165854,
165910,
172128,
173046,
177800,
262676,
270989,
272384,
274629,
275693,
280048,
280138,
284761,
290777,
},
["Flecha Fulgurante"] = {
164499,
},
["Guarnição: Mina"] = {
164500,
},
["Guarnição - Atacar - Palco 3 - Sair - Limpar unidades"] = {
164503,
},
["Ajoelhou tem que curar"] = {
164505,
174609,
},
["Evocar Visgo de Piche"] = {
164509,
164528,
164529,
164534,
},
["Evocar PNJ - Tenente A"] = {
164514,
164516,
},
["Evocar PNJ - Tenente B"] = {
164515,
164517,
179716,
},
["Evocar PNJ - Durotan"] = {
164518,
164519,
},
["Evocar PNJ - Orgrim"] = {
164520,
164521,
},
["Evocar NPCs - Todos + Crédito"] = {
164522,
},
["Evocar PNJ - Barco"] = {
164523,
164524,
},
["Test Shot"] = {
164525,
},
["Garrison - Goren scoot back"] = {
164526,
},
["Portal Negro: Torreões do Poder N"] = {
164530,
},
["Lâmina Cantante"] = {
164532,
164533,
},
["Iniciar Diálogo"] = {
164536,
164537,
170763,
170787,
171090,
171122,
175319,
175320,
175322,
175323,
175324,
175325,
175326,
175327,
175775,
175776,
177682,
177683,
177685,
177700,
195073,
195085,
201962,
201964,
201966,
201968,
201969,
201970,
201974,
201975,
201978,
201985,
243571,
253292,
253293,
258729,
258769,
277127,
344256,
386447,
386455,
386456,
386457,
386459,
386461,
386463,
386464,
386465,
386466,
386467,
386468,
386469,
386470,
386471,
400876,
401035,
413603,
413604,
413673,
413674,
415931,
415937,
415959,
416027,
418302,
418304,
418307,
418310,
428686,
429511,
429795,
429813,
448901,
448902,
448905,
448907,
448908,
448911,
448913,
448916,
448982,
448985,
448989,
449780,
449781,
449782,
449783,
449784,
449785,
452907,
452937,
452939,
452998,
453025,
453832,
453833,
453834,
453835,
458261,
1219014,
1244028,
},
["Estouro Aquoso"] = {
164538,
164990,
177713,
181357,
231729,
231754,
240725,
},
["Toque Vil"] = {
164540,
181321,
},
["Desmoronar Portal"] = {
164541,
},
["Evocar Protótipo de Retalhador de Ferro"] = {
164544,
},
["Crédito de abate - Encarregado Xistochispa"] = {
164548,
},
["Mais peões preguiçosos: Evocar Peão Motivado"] = {
164552,
},
["Colapsar Portal Forçar Lançamento"] = {
164555,
},
["Aura Montada"] = {
164557,
},
["Aura Desmontada"] = {
164558,
},
["[DNT] Cosmetic - Heart & Shy State"] = {
164559,
},
["Crédito de abate - Baros corre para o Quartel"] = {
164560,
},
["Forçar Lançamento - Crédito de abate - Baros corre para o Quartel"] = {
164562,
},
["Desintegração Eletromagnética"] = {
164563,
164594,
164596,
},
["Legion POI Currency Gain Spell"] = {
164565,
},
["Reforço de Hattock Crédito de abate"] = {
164566,
},
["_JKL Trocar Local de Teste"] = {
164580,
},
["Enviar fase pessoal iniciar evento periódico"] = {
164584,
},
["Evocar Esmagador Ango'rosh"] = {
164591,
},
["Seta Pétrea"] = {
164592,
166585,
169730,
186269,
209910,
213516,
308875,
316836,
360569,
369399,
429422,
},
["Evocar Hansel Mão-pesada"] = {
164599,
164654,
},
["Garras Afiadas"] = {
164600,
202110,
204056,
204061,
204155,
210637,
234761,
268517,
268525,
279943,
303080,
394465,
472524,
},
["Pônei Perplexo"] = {
164601,
},
["Dar Item"] = {
164602,
262339,
264008,
304676,
304714,
346365,
},
["Mestre Alquimista de Draenor"] = {
164606,
},
["Canhão de Pôneis"] = {
164607,
},
["Seguidor: Deliciotron 8000"] = {
164608,
},
["Olhos Sangrentos: Resistente"] = {
164609,
},
["Olhos Sangrentos: Caminho das Chamas"] = {
164611,
},
["Seguidora: Vivianne"] = {
164614,
},
["Chamas Explosivas"] = {
164617,
164618,
167701,
180777,
},
["Cipós Espinhosos"] = {
164621,
},
["Adam - Teste Feitiço Explosão"] = {
164622,
},
["Gul'dan"] = {
164623,
206500,
207728,
208903,
210277,
210969,
211101,
211162,
212029,
227260,
227290,
227398,
227399,
227400,
227401,
227639,
227682,
231228,
232852,
},
["Patadas Furiosas"] = {
164624,
164627,
164629,
197047,
203197,
203199,
225593,
225682,
225810,
329121,
329136,
},
["Bônus de Alcance"] = {
164626,
},
["Evocar Qiana Umbraluna 001 (Missão de Seguidor)"] = {
164640,
},
["Águas Infestadas"] = {
164642,
164644,
291545,
295852,
296028,
296029,
296030,
297174,
305401,
},
["Desencadear Kimzi"] = {
164647,
},
["Evocar Luuka (Missão de Seguidor)"] = {
164649,
},
["Evocar Demônio"] = {
164650,
180284,
202949,
214259,
214267,
224482,
242645,
242646,
243354,
243412,
243413,
243414,
243415,
243417,
243418,
243420,
243421,
243422,
243423,
243424,
406758,
406760,
463942,
465780,
465781,
},
["Presença de Iyu"] = {
164651,
},
["Canalizar Munição de Cerco"] = {
164652,
},
["Iyu - Abandonar"] = {
164653,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
