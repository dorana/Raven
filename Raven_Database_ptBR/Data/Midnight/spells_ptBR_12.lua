local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "ptBR" then return end

local spells = {
["Borrasca Torrencial"] = {
271409,
271410,
271412,
271416,
},
["PvP Supply Drop Open - Horde Wins (Drustvar)"] = {
271427,
},
["Açoite de Energia"] = {
271428,
},
["Spawn Neutral Crate On Ground"] = {
271429,
},
["Míssil de Teste"] = {
271430,
271432,
},
["Regresso Recarregado"] = {
271431,
271433,
},
["Tique, Tique, Tique"] = {
271435,
289033,
392434,
},
["Spawn Air Drop (Crate with Parachute)"] = {
271436,
},
["Pancada de Pá"] = {
271442,
273604,
},
["Laser de Mineração"] = {
271445,
},
["Selecionar"] = {
271450,
},
["Credit - All Offerings"] = {
271461,
},
["Boneca Vodu Apodrecida"] = {
271462,
271465,
271468,
},
["Marcador de Colocar Oferenda"] = {
271463,
},
["Barreira Luminosa"] = {
271466,
},
["Disparar Canhão Portátil"] = {
271480,
271766,
},
["Tocha do Feitor"] = {
271488,
},
["Olhar Desconfortável"] = {
271489,
},
["Criar Bomba-robô Pressurizada"] = {
271490,
},
["Criar Item: Pingente"] = {
271499,
274735,
},
["Usar"] = {
271500,
332130,
366784,
},
["Talho da Colheita"] = {
271508,
},
["Cancelar Maldição da Morte"] = {
271509,
278243,
},
["Autoajuste por Contagem de Jogador"] = {
271511,
271533,
271620,
},
["Cosmetic - Carry Sail Canvas"] = {
271518,
},
["Shul-Nagruth Tentacle Visuals"] = {
271520,
},
["Voar para Vale Trovamare"] = {
271530,
},
["Maestria: Graça"] = {
271534,
},
["Quebrando Correntes da Mina Marítima"] = {
271535,
},
["Carapaça Cristalina"] = {
271536,
271537,
271538,
271539,
},
["Proteção Ablativa"] = {
271540,
271542,
271543,
271544,
},
["Máscara de Gás Resistente a Praga"] = {
271541,
},
["Kill Credit: Blockade Cleared"] = {
271549,
},
["Paraíso Cintilante"] = {
271557,
271559,
},
["Afloramento"] = {
271558,
271560,
274963,
274964,
},
["Lamento de Luto"] = {
271561,
271562,
},
["Fluido Embalsamador"] = {
271563,
1306083,
},
["Fluido Persistente"] = {
271564,
},
["Borrifar Fluido"] = {
271565,
271566,
},
["Bomba de Petroleiro"] = {
271567,
},
["Transform: Invisible Stalker"] = {
271570,
},
["Atualizar Interações - Alvo Atual"] = {
271573,
},
["Casco Selvagem"] = {
271574,
271575,
},
["Cosmetic - Pest Remover Fireball Always misses"] = {
271576,
},
["Especial de Pólvora Negra"] = {
271583,
},
["Vai logo, Loh!"] = {
271587,
273013,
273014,
273015,
273016,
273017,
},
["Evocar Loh"] = {
271589,
},
["Queue for Islands (Heroic Difficulty)"] = {
271591,
271592,
},
["Queue for Islands (Mythic Difficulty)"] = {
271593,
271594,
},
["Send Event - Quests Accepted - Shealds"] = {
271597,
},
["Golden Serpent Emerge State"] = {
271598,
},
["Dispensar Loh"] = {
271599,
279626,
},
["Mover-se para frente"] = {
271600,
272080,
},
["Virar à Direita 30"] = {
271603,
},
["Virar à Esquerda 30"] = {
271604,
},
["Virar à Direita 45"] = {
271606,
},
["Virar à Esquerda 45"] = {
271607,
},
["Pergaminho de Impacto"] = {
271608,
271781,
271938,
292149,
},
["Erupção de Tentáculos"] = {
271609,
},
["Evocar Combatente Kultireno"] = {
271610,
},
["Vai, Loh!"] = {
271611,
271760,
},
["Credit - Northern Effigy"] = {
271619,
},
["Espalhar Fogo Pequeno"] = {
271621,
},
["Espalhar Fogo Vertical"] = {
271622,
},
["Espalhar Fogo Médio"] = {
271623,
},
["Caixa de Música de Lady Capelo"] = {
271631,
271683,
},
["Dummy Aura: Tar Puddle"] = {
271635,
},
["Evocar Elementais do Gelo"] = {
271637,
271638,
271641,
271643,
271644,
},
["Shul-Nagruth Eye Tentacle Visuals"] = {
271639,
},
["Revelação das Trevas"] = {
271640,
271684,
271967,
271968,
273365,
273435,
273437,
273438,
1298304,
1298317,
},
["Dummy Aura: Medium Fire Low Slow"] = {
271642,
},
["Cão-magma Ferro Negro"] = {
271646,
},
["World - Meteor Unsoaked Visual (Self, Until Cancelled)"] = {
271647,
},
["Início"] = {
271648,
271941,
272068,
292066,
370441,
410534,
423733,
424179,
431564,
432906,
432960,
},
["Dummy Aura: Fire Low Area"] = {
271650,
},
["World - Meteor Soaked Visual (Self, Until Cancelled)"] = {
271651,
},
["Não Mire em Mim"] = {
271653,
},
["Morte da Gorja de Shul-Nagruth"] = {
271654,
},
["Pesca de Terralém"] = {
271656,
271657,
},
["Pesca de Nortúndria"] = {
271658,
271659,
},
["Pesca de Cataclysm"] = {
271660,
271661,
},
["Pesca de Pandária"] = {
271662,
271663,
},
["Pesca de Draenor"] = {
271664,
271665,
},
["Caranguejo"] = {
271666,
},
["Cardume"] = {
271667,
},
["Acorde Cacofônico"] = {
271671,
},
["Meta"] = {
271674,
276663,
276664,
372267,
},
["Pesca de Kul Tiraz"] = {
271675,
271719,
},
["Pônei Inflável"] = {
271676,
},
["Pesca dos Zandalari"] = {
271677,
271720,
},
["Dummy Aura: Smoldering Fire"] = {
271680,
},
["Acorde Harmônico"] = {
271682,
},
["Dummy Aura: Tall Vertical Fire"] = {
271687,
},
["Dobrão do Marinheiro"] = {
271688,
},
["Dummy Aura: Smoke Plume 2x"] = {
271690,
},
["Tubarão"] = {
271697,
},
["Fracasso - Redefinir Posição"] = {
271699,
},
["Fogo de Piche"] = {
271703,
},
["Montar Cavalo de Madeira"] = {
271704,
},
["Tieing a Prisoner Cosmetic"] = {
271706,
},
["Vodu Negro"] = {
271712,
},
["Batida Elemental"] = {
271713,
},
["Expulsão Volátil"] = {
271715,
271716,
},
["Jaina Talking Head"] = {
271717,
271718,
},
["Dissolve In"] = {
271721,
},
["Melhorar a Montaria de Frustrus"] = {
271722,
},
["Ataque de Justa"] = {
271723,
},
["Arrancando Broto"] = {
271725,
},
["Arrancar Broto Completo"] = {
271727,
},
["Recuperar Clava"] = {
271728,
271729,
271864,
271885,
},
["Parada Ensurdecedora"] = {
271730,
},
["Empurrar Item"] = {
271733,
},
["Conversation: Nisha Arrives"] = {
271736,
},
["Máquina de Guerra do Comando"] = {
271738,
},
["Dizer à Zallestrasza que se transforme"] = {
271739,
},
["Ping Dragon for Ride"] = {
271742,
},
["Brennadam Square Tank Phasing"] = {
271745,
},
["Explosão de Azerita"] = {
271748,
271751,
271753,
283718,
},
["Return Home END Aura"] = {
271750,
},
["Golpe em Elevação"] = {
271754,
},
["Essência do Mestre de Voo"] = {
271756,
},
["Sopro de Azerita"] = {
271757,
},
["Recarregar Laser"] = {
271758,
},
["Estoque de Foguetes"] = {
271761,
},
["Cuspe de Bolo Alimentar"] = {
271762,
275611,
},
["Presas Gélidas"] = {
271765,
},
["Caixote"] = {
271767,
271773,
},
["Barra de Energia Descontrolada"] = {
271771,
271775,
},
["Esmagamento de Azerita"] = {
271779,
275456,
},
["Jogar Moedas"] = {
271784,
271785,
271796,
1217286,
},
["Proteção de Sentinela"] = {
271789,
},
["Evocar Espírito de Zalazane"] = {
271791,
271792,
},
["Granada de Concussão"] = {
271793,
271794,
},
["Glaive de Vol'jin"] = {
271795,
275713,
},
["Reparos no Campo de Batalha"] = {
271797,
271800,
},
["Clique"] = {
271798,
311324,
},
["Claque"] = {
271799,
},
["Fundir Prata Procelosa"] = {
271802,
},
["Rasgo de Rez'okun"] = {
271804,
271805,
},
["Facas Dardejantes"] = {
271806,
},
["Arrumar Tabuleiro de Jogo"] = {
271807,
},
["Lamento Crescente"] = {
271808,
},
["Processando"] = {
271809,
},
["Hino Esperançoso"] = {
271810,
},
["Impacto da Sereia"] = {
271812,
},
["Reabastecer Combustível"] = {
271819,
},
["Espada Grande"] = {
271821,
},
["Ação 4"] = {
271825,
},
["Ação 5"] = {
271826,
},
["Embainhar"] = {
271827,
},
["Escolha: Zuldazar"] = {
271828,
},
["Escolha: Vol'dun"] = {
271829,
},
["Escolha: Nazmir"] = {
271830,
},
["Fenecido"] = {
271835,
},
["Saltar do Barco"] = {
271838,
273578,
273581,
},
["Concocção Tóxica"] = {
271845,
271846,
271849,
},
["Suco de Vinhespinho"] = {
271847,
},
["Return Home Remove END Aura"] = {
271848,
},
["Credit - Ferry Taken"] = {
271850,
},
["Summon Ai'twen, Exit End"] = {
271853,
},
["Pagar para Vencer"] = {
271859,
271867,
},
["Maldição da Domina"] = {
271870,
},
["Abençoar Lingotes de Prata Procelosa"] = {
271871,
274894,
},
["Aura do Espírito Ósseo"] = {
271872,
},
["Ímã de Moeda"] = {
271874,
271898,
271903,
271904,
271905,
474665,
1217533,
1217551,
},
["Soltar a Fera"] = {
271883,
},
["Patada Lateral"] = {
271886,
},
["Barragem Abissal"] = {
271887,
271888,
271891,
},
["Estática Sanguínea"] = {
271890,
271894,
271895,
272582,
},
["Terminar Escolta"] = {
271892,
},
["Cosmetic - SitGround + UseStanding (Sethrak Crystal) Breakable"] = {
271897,
},
["Send Event - Quests Accepted - Maokka"] = {
271900,
},
["Cosmetic - SitGround and Eat Breakable (Sethrak Kebab)"] = {
271901,
},
["Emboscada"] = {
271906,
271923,
271963,
304979,
304980,
307465,
321062,
321069,
324043,
325194,
325196,
325238,
328742,
328770,
329161,
329163,
346747,
369696,
369697,
385794,
385897,
391695,
398882,
430023,
430979,
431010,
432978,
432980,
434083,
434593,
434595,
445077,
445184,
},
["Provocar Alvo de Talanji"] = {
271908,
},
["Provocar Alvo de Thalyssra"] = {
271909,
},
["Provocar Alvo de Rokhan"] = {
271910,
},
["Provocar Alvo de Sansa"] = {
271911,
},
["Provocar Alvo de Nathanos"] = {
271912,
},
["Provocar Alvo de Maurílio"] = {
271913,
},
["Nova do Trovão"] = {
271914,
},
["Teleporte: Thros"] = {
271921,
1285987,
},
["Canhão de Azerita"] = {
271925,
273378,
277750,
277751,
277752,
282689,
284398,
284576,
284577,
286915,
286916,
286917,
304188,
304191,
304200,
},
["Disparar"] = {
271926,
},
["Destino Congelado"] = {
271927,
},
["Witch Power FX"] = {
271928,
},
["Dummy Frost Aura"] = {
271929,
},
["Autodestruição Armada"] = {
271932,
},
["War Machine Cleanup"] = {
271935,
},
["Empurrar Placa de Identificação"] = {
271937,
},
["Cabeça de Ponte"] = {
271940,
292060,
},
["Fim"] = {
271942,
292829,
293630,
417182,
},
["Surging Darkness VO"] = {
271943,
},
["Leave Combat VO"] = {
271945,
},
["Evocar Saco de Tesouro"] = {
271947,
},
["Kill Player VO"] = {
271949,
271950,
},
["Emboscada - Rexxar"] = {
271951,
},
["Defeated VO"] = {
271957,
},
["Marcar Alvo do Canhão"] = {
271958,
},
["Aggro VO"] = {
271959,
271961,
},
["Monte de Terra"] = {
271969,
},
["Dreadbite Cover Spell"] = {
271970,
},
["Gerar Tartarugas"] = {
271972,
292075,
},
["Vontade de Rezan"] = {
271975,
271976,
},
["Gerar Pássaros"] = {
271980,
},
["Vontade da Rainha Banshee"] = {
271981,
271982,
},
["Tempo Invertido"] = {
271984,
369719,
},
["Diário de Pesca"] = {
271990,
},
["Evocar Criança Vulpera (Rosa)"] = {
271995,
},
["Evocar Criança Vulpera (Vermelha)"] = {
271996,
},
["Evocar Criança Vulpera (Laranja)"] = {
271997,
},
["Evocar Criança Vulpera (Branca)"] = {
271998,
},
["Devorar Tartaruga"] = {
272003,
272050,
292201,
292277,
292850,
},
["Fúria dos Vulperas"] = {
272007,
},
["Spawn Crabs"] = {
272010,
},
["Presas Demoníacas"] = {
272013,
},
["Fonte das Trevas"] = {
272014,
272015,
272024,
273360,
273361,
1309385,
},
["Absorvido pela Escuridão"] = {
272018,
274387,
},
["Ativar Evocar Saco de Tesouro"] = {
272020,
},
["Corruptor's Pact Previs and Whisper"] = {
272023,
},
["Send Event - Vorrik Runs to Rakjan Peak"] = {
272029,
},
["Paraquedas de Segurança"] = {
272031,
},
["8.0 Town Crier - Just Scroll"] = {
272039,
},
["Post Boss 3 Cinematic"] = {
272049,
},
["Check if quests have all been accepted"] = {
272051,
},
["Ankunda's Bite Charging 1"] = {
272052,
},
["Ankunda's Bite Charging 2"] = {
272053,
},
["Cobra"] = {
272054,
272070,
272085,
272086,
},
["Supralupas Sintéticas AZ3-R1-T4"] = {
272056,
272057,
272058,
},
["Tecnóculos Telescópicos AZ3-R1-T4"] = {
272059,
272060,
272061,
},
["Bifocais Biônicos AZ3-R1-T4"] = {
272062,
272063,
272064,
},
["Optovisores Ortogonais AZ3-R1-T4"] = {
272065,
272066,
272067,
},
["Rugido de Rezan"] = {
272071,
},
["Luz Duradoura"] = {
272072,
272073,
412265,
},
["Pré-visualização do Lamento Caótico"] = {
272074,
},
["Moving"] = {
272075,
},
["Coin Missile 1"] = {
272078,
},
["Drunk Cosmetic"] = {
272079,
},
["Mover-se para a Esquerda"] = {
272081,
},
["Mover-se para a Direita"] = {
272082,
},
["Estandarte Abençoado"] = {
272084,
272099,
},
["Synergistic Growth"] = {
272087,
},
["Pancada Pulverizadora"] = {
272098,
},
["Carrying Lumber"] = {
272105,
},
["Evocar Remendeiro"] = {
272108,
272194,
},
["Send Event - Quests Completed - Moxie"] = {
272112,
},
["Preparação do Canhão"] = {
272113,
},
["Libertando a Alma Perdida"] = {
272116,
},
["Dom de Gonk"] = {
272118,
277236,
},
["Dom de Pa'kul"] = {
272119,
277124,
285976,
},
["Bênção do Estandarte"] = {
272120,
},
["Dom de Akunda"] = {
272121,
277146,
},
["Dom de Kimbul"] = {
272123,
277163,
285978,
},
["Fruto do Dragão"] = {
272124,
},
["Atenuador Intrusivo Mágico"] = {
272126,
280732,
280733,
280734,
},
["Dom de Krag'wa"] = {
272128,
277119,
278297,
285979,
},
["Sair para Lordaeron"] = {
272129,
272130,
},
["Espaço"] = {
272134,
},
["Game Object Position Finder"] = {
272135,
},
["Saraivada de Ferro"] = {
272136,
272140,
272168,
272231,
272232,
272236,
272252,
277429,
277432,
277434,
277435,
277436,
277437,
},
["Reverse Ride Cannon SPECIAL"] = {
272138,
},
["Ativar Ovos Míticos"] = {
272139,
},
["NA CARA NÃO"] = {
272143,
},
["Visão Obnubilada"] = {
272145,
},
["Despawn Brother Alen"] = {
272152,
},
["AI Cast - Drain Power"] = {
272153,
},
["Send Event: Start Boss Fight"] = {
272154,
272155,
},
["Estouro de Canhão"] = {
272166,
272171,
},
["Credit Dummy"] = {
272169,
},
["Multitalho"] = {
272172,
},
["Salto com Deslizada"] = {
272173,
},
["Esfera do Oblívio"] = {
272177,
272394,
272404,
272407,
272409,
284944,
435313,
435314,
435854,
435874,
436724,
},
["Cuspe Caótico"] = {
272180,
1270314,
},
["Caminho Livre"] = {
272185,
},
["Estouro de Azerita"] = {
272190,
272191,
274310,
277317,
277345,
285237,
},
["Mordida Gulosa"] = {
272192,
},
["Shrink and regrow (2.5 sec)"] = {
272195,
},
["Evocar Espírito Vingativo"] = {
272201,
},
["Investigation Target Visual"] = {
272204,
272217,
272218,
},
["Investigation Target Mirror Image"] = {
272206,
272208,
272210,
272219,
272220,
272221,
272222,
},
["Puxando o Tubérculo"] = {
272207,
},
["Arrancamento do Tubérculo Concluído"] = {
272209,
},
["Tubérculo Questionável"] = {
272211,
},
["Farmhand Ping"] = {
272223,
},
["AI Cast - Unlocking Cage"] = {
272224,
},
["Desbloquear"] = {
272225,
339475,
363810,
395826,
403008,
1251085,
1251086,
1251087,
1251088,
},
["Bagateado"] = {
272229,
},
["Defesa do Ninho"] = {
272235,
},
["Cusparada Tóxica"] = {
272242,
},
["Gorja das Profundezas"] = {
272243,
},
["Naufrágio"] = {
272245,
},
["Evocar Alma Instável"] = {
272247,
},
["Presas Coleantes"] = {
272249,
},
["Terra Chacoalhada"] = {
272250,
272255,
},
["Teleporte: Atal'Dazar"] = {
272256,
},
["Querela Enânica"] = {
272259,
},
["Teleporte: Repouso do Rei"] = {
272261,
1289778,
},
["Teleporte: Angra do Facão"] = {
272262,
},
["Teleporte: Santuário da Tempestade"] = {
272263,
},
["Teleporte: Cerco de Boralus"] = {
272264,
272265,
},
["Fúria da Mãe-da-guerra"] = {
272266,
},
["Teleporte: Templo de Sethraliss"] = {
272267,
1289782,
},
["Teleporte: O Filão"] = {
272268,
},
["Teleporte: Terra Podre"] = {
272269,
},
["Teleporte: Mansão Capelo"] = {
272271,
},
["Escama da Tempestade Endurecida"] = {
272278,
},
["Teleporte: Uldir"] = {
272280,
},
["Sair do Canhão"] = {
272286,
},
["Lembrança Indesejada"] = {
272287,
272371,
},
["Teleporte: M.A.D.R.E."] = {
272288,
},
["Teleporte: Elemental do Sangue"] = {
272289,
},
["Teleporte: Zek'voz"] = {
272290,
},
["Teleporte: Devoradora Fétida"] = {
272291,
},
["Teleporte: Zul"] = {
272292,
},
["Teleporte: Mythrax"] = {
272293,
},
["Teleporte: G'huun"] = {
272294,
},
["Cosmetic - Guard Stance while Walking"] = {
272298,
273268,
275258,
},
["Rak'jan, o Indomado"] = {
272299,
273979,
},
["Retornar ao Pico de Rak'jan"] = {
272300,
273983,
280980,
},
["Lightning Bomb - NOT USED"] = {
272302,
},
["Carga de Vorrik"] = {
272305,
},
["Kill Credit: Burn Stockpiles"] = {
272306,
},
["Sethrak Missiles (Spiral Vortex)"] = {
272307,
},
["Sethrak Explosion (Final Barrier Death)"] = {
272308,
},
["Criar Itens"] = {
272309,
},
["Cabeça de Tongo"] = {
272310,
},
["Selo do Destino Implacável"] = {
272311,
272314,
363804,
},
["Ira de Zul"] = {
272313,
363806,
},
["Teleporte para o Domínio do Leviatã"] = {
272316,
},
["Dragon RP Flight Exclusion Aura"] = {
272317,
},
["Dragon RP Flight Exclusion Aura Cancel"] = {
272318,
},
["Send Event - Vorrik Gets Charged Up"] = {
272319,
},
["Kill Credit: Meijani Protected"] = {
272321,
},
["Conversation: Akunda's Blessing"] = {
272330,
},
["Cancelar Transporte"] = {
272334,
},
["Memória Fraturada"] = {
272339,
},
["Post Boss 3 Convo"] = {
272340,
},
["Expulsão de Azerita"] = {
272342,
},
["Estouro Distorcido"] = {
272344,
329379,
},
["Mordida Soturna"] = {
272345,
1222242,
1222341,
1227768,
},
["Tormento Interior"] = {
272346,
},
["Lufar Azerita"] = {
272349,
272350,
},
["Punhos do Quebra-cerco"] = {
272353,
},
["Emissão Nóxia"] = {
272355,
},
["Estouro de Come-lama"] = {
272357,
},
["Mod Scale -23%"] = {
272359,
},
["Poder Transbordante"] = {
272360,
405069,
405189,
405191,
1223650,
1223651,
1223663,
1225204,
1232112,
1232473,
1251892,
1252936,
},
["Poeira de Come-lama"] = {
272362,
},
["Impacto de Vorrik Potencializado"] = {
272363,
},
["Arremesso de Piche"] = {
272364,
},
["Reivindicação da Alma"] = {
272365,
},
["Dizer à Zallestrasza que Pare a Canalização"] = {
272372,
},
["Ankunda's Bite Charging 0"] = {
272381,
},
["Na fila"] = {
272386,
},
["Segurar Canhão"] = {
272389,
},
["Evocar Crorgs de Guerra"] = {
272390,
272391,
},
["Convocar Crorgs de Guerra"] = {
272392,
},
["Clareira Esquecida"] = {
272395,
},
["Kill Credit: Jamil"] = {
272400,
},
["Kill Credit: Jol"] = {
272401,
},
["Arremesso Ricocheteante"] = {
272402,
},
["Sombra do Bwonsamdi"] = {
272403,
},
["Restaurar Estado"] = {
272406,
272408,
},
["Arrasto de Arpão"] = {
272412,
272413,
272416,
},
["Akunda's Bite Spawn Dummy Visual"] = {
272414,
},
["Despawn Bwonsamdi and Torga Summons"] = {
272417,
272833,
},
["Teleporte para o Topo do Elevador"] = {
272419,
281598,
284953,
},
["Espetada"] = {
272420,
295766,
},
["Artilharia Avistada"] = {
272421,
272422,
272425,
272426,
304913,
471578,
471579,
471580,
},
["Evocar a Liga de Arathor"] = {
272423,
272424,
},
["Kill Credit Bot Buster Bomb"] = {
272429,
},
["Effigy Credit"] = {
272430,
},
["Abate do Orbe"] = {
272431,
},
["Ataque Meneante"] = {
272432,
403573,
403612,
403734,
403787,
},
["Mordida Vil"] = {
272435,
},
["Lâmina Retalhadora"] = {
272437,
272444,
},
["Mordida de Muitas Faces"] = {
272439,
},
["Seda do Mar Profundo Bordada"] = {
272440,
},
["Atirar Cebola"] = {
272442,
},
["Evocar Recrutadores"] = {
272448,
},
["Lâminas Condutoras"] = {
272452,
272453,
272454,
272455,
},
["Ribombo dos Céus"] = {
272458,
},
["Goal (Kelp)"] = {
272459,
},
["Gancho Ósseo"] = {
272461,
},
["Areias Ofuscantes"] = {
272462,
272464,
},
["Evocar Crolusco de Montaria"] = {
272465,
},
["Lâmina do Coração das Trevas"] = {
272466,
},
["Fragmento da Existência"] = {
272467,
272480,
272487,
},
["Batida Abissal"] = {
272469,
},
["Quiróprago da Cidade Baixa"] = {
272472,
},
["Chamado da Presa"] = {
272473,
272474,
},
["Pergaminho da Purificação"] = {
272476,
},
["AE Credit"] = {
272479,
},
["Fera-do-rio de Guerra Cruel"] = {
272481,
},
["Massacre Radical"] = {
272486,
272489,
272490,
272493,
},
["Convocar o Espectro da Bruxa"] = {
272494,
272500,
},
["Remover Barricada"] = {
272499,
272509,
272514,
},
["Return Home START Aura"] = {
272501,
},
["Return Home Remove START Aura"] = {
272503,
},
["Armadilha de Herborismo - Destroços do Navio"] = {
272510,
},
["Prisioneiro"] = {
272512,
325639,
325699,
325704,
},
["Corrupção Virulenta"] = {
272513,
273486,
273540,
277081,
},
["Kill Credit: Pull Lever"] = {
272515,
},
["Saraivada de Folhas de Lâmina"] = {
272516,
275774,
278045,
339921,
},
["Kill Credit: Get Dressed"] = {
272517,
},
["Mordida Rubra"] = {
272518,
},
["Credit Conversation"] = {
272519,
},
["Fail Conversation"] = {
272521,
},
["Desmontar Elevador"] = {
272524,
},
["Entalhável"] = {
272529,
323964,
},
["Entalhado"] = {
272530,
},
["Cancelar Marcas Más"] = {
272532,
},
["Escuridão Sobrenatural"] = {
272537,
},
["Escudo de Rakera"] = {
272545,
},
["Macaco Louco"] = {
272546,
272547,
274936,
274941,
274942,
275132,
},
["Aura: Can Click Pot"] = {
272549,
},
["Aura: Can Click Small Bowls"] = {
272550,
},
["Aura: Can Click Powder"] = {
272551,
},
["Aura: Can Click Sea Urchin Brine"] = {
272552,
},
["Aura: Can Click Scroll"] = {
272553,
},
["Kill Credit: Big Jar"] = {
272555,
},
["Cena do Porto da Ponte"] = {
272556,
},
["Kill Credit: Scroll"] = {
272557,
},
["Kill Credit: Spices"] = {
272558,
},
["Kill Credit: Urchin Brine"] = {
272559,
},
["Kill Credit: Pot"] = {
272560,
},
["Evocar Jol"] = {
272561,
},
["Cosmetic - WAHang01 Breakable - With Shackles"] = {
272562,
},
["Evocar Jamil"] = {
272563,
},
["Toki Talk Leave End"] = {
272565,
},
["Pétala Cortante"] = {
272566,
278044,
339922,
},
["Combustível Volátil"] = {
272568,
273199,
444355,
},
["Comer Isca"] = {
272569,
},
["Águas Sufocantes"] = {
272571,
},
["Trigger Lilian"] = {
272573,
},
["Mordida de Crorg"] = {
272576,
},
["Sinalizando"] = {
272578,
272580,
},
["Mordida de Aço"] = {
272585,
},
["Feridas Putrefatas"] = {
272588,
},
["Sea Mine Toss Activate"] = {
272589,
},
["Constrição Abissal"] = {
272592,
},
["A Ping"] = {
272595,
},
["B Ping"] = {
272596,
},
["Abandonar Q:51696"] = {
272597,
},
["Sea Mine Activate Remove Aura"] = {
272598,
},
["Criteria 1 Complete"] = {
272599,
},
["Criteria 2 Complete"] = {
272600,
},
["Criteria 3 Complete"] = {
272601,
},
["Criteria 4 Complete"] = {
272602,
},
["Criteria 5 Complete"] = {
272603,
},
["Reverse Cast Ride Vehicle, Seat 2 (Do Not Face)"] = {
272606,
},
["Mirada Enlouquecedora"] = {
272609,
272635,
272653,
293957,
314205,
},
["Toki Talk Leave Early"] = {
272624,
},
["Evocar Criança Tortollana"] = {
272629,
272630,
},
["Pancadaria Avassaladora"] = {
272631,
},
["Teleporte para Tiragarde"] = {
272636,
274191,
},
["Evocar Kiro"] = {
272637,
317991,
},
["Cosmetic - Alpha State 20%"] = {
272638,
},
["Cosmetic - Alpha State 30%"] = {
272639,
},
["Cosmetic - Alpha State 35%"] = {
272640,
},
["Cosmetic - Alpha State 15%"] = {
272641,
275236,
},
["Chute de Galinha"] = {
272645,
},
["Virar a Batalha"] = {
272649,
272650,
},
["Comandar Ajudante"] = {
272651,
},
["Administrar Poção"] = {
272656,
},
["Bilge Rat Party Intro Conversation"] = {
272660,
281340,
},
["Avisar Jogadores da Colheita de Almas"] = {
272661,
},
["Gancho de Ferro"] = {
272662,
454546,
},
["Blood Clone Cosmetic"] = {
272663,
340292,
},
["Burning Soul Cosmetic Visual"] = {
272666,
},
["Blood Clone Cosmetic Death"] = {
272667,
},
["Rosarães Guima"] = {
272671,
},
["Simulacro de Sangue"] = {
272672,
272674,
},
["Ping Questgiver"] = {
272675,
},
["Substituir Comandar Ajudante"] = {
272676,
},
["Fortitude do Urso"] = {
272679,
388035,
392956,
},
["Vapor Sanguíneo"] = {
272680,
},
["Cortes Profundos"] = {
272684,
272685,
1267216,
},
["Evocar Espírito de Rastakhan"] = {
272687,
},
["Restaurar Espírito"] = {
272688,
272694,
},
["Sair do Demolidor Rubro"] = {
272691,
272692,
},
["[DNT] Flight to Leave Boost Scenario"] = {
272701,
},
["Cancel Aura: Rastakhan's Spirit"] = {
272702,
},
["Evocar Vingança Vodu"] = {
272706,
},
["Subir no Crolusco"] = {
272715,
},
["Mandíbulas Serrilhadas"] = {
272717,
272726,
},
["Cidadela de Gelo"] = {
272718,
272719,
272721,
272723,
},
["Start Conversation - Kiro Mount"] = {
272720,
},
["Prato de Isca de Tubarão Pego"] = {
272722,
},
["Comida de Isca de Tubarão Pega"] = {
272725,
},
["Chegada ao Sacrário de Vorrik"] = {
272727,
},
["Interact (Summon Battle Krolusk WAT)"] = {
272729,
},
["Ride WAT Battle Krolusk - Player (Reverse Cast)"] = {
272730,
},
["Ruína Supurante"] = {
272738,
272739,
272741,
},
["Kill Credit: Kiro In Camp"] = {
272740,
},
["Dispersão de Fogo Indômito"] = {
272742,
272743,
272744,
272745,
272760,
336895,
336896,
336899,
336900,
},
["Fúria Primordial"] = {
272748,
272749,
272753,
378193,
388845,
},
["Evocar Espinhos"] = {
272752,
},
["Boss Emote + Screen Shake"] = {
272754,
},
["Cordissangue"] = {
272762,
272763,
272764,
},
["Evocar Caixão"] = {
272765,
278170,
278171,
},
["Consumer Servant Ping"] = {
272768,
},
["Trigger Attack Me"] = {
272769,
272849,
},
["O Trilhamedo"] = {
272770,
},
["Evocar Destruidorzinho"] = {
272771,
},
["Evocar Capitão Bolacha"] = {
272772,
},
["8.0 Underrot Dungeon - Sporecaller Zancha -  Achievement Add Visual"] = {
272773,
},
["Chamado de Convocação"] = {
272774,
272972,
272973,
272974,
273004,
},
["Momento de Repouso"] = {
272775,
272776,
},
["Totem do Sol"] = {
272779,
272784,
},
["Brilho Permeante"] = {
272780,
272782,
272783,
},
["Teleportar para Trás de Você"] = {
272786,
},
["Diálogo Calcinante"] = {
272788,
288371,
},
["Loot Bag"] = {
272789,
},
["Cerveja Fervente"] = {
272792,
272797,
},
["Evocar Corruptores"] = {
272800,
272803,
},
["Essência Fúngica"] = {
272802,
272805,
272807,
},
["Punhos de Ferro"] = {
272804,
272806,
},
["Evocar Defensor de Arathor"] = {
272808,
},
["Evocar Arcobalista de Arathor"] = {
272809,
},
["Evocar Fiel de Arathor"] = {
272810,
},
["AI Cast - Repairing"] = {
272812,
272814,
320085,
338877,
338888,
338890,
338891,
338892,
338893,
338894,
338895,
338896,
338897,
338898,
},
["Sopa de Pedra de Amolar"] = {
272816,
},
["Ribombo Ensurdecedor"] = {
272824,
272825,
279006,
339415,
383613,
},
["Ataque dos Loas"] = {
272826,
},
["Gosma Viscosa"] = {
272827,
272828,
272834,
300859,
427458,
},
["Send Event - Rhan'ka Runs Into Dead Man's Pass"] = {
272832,
},
["Evocar Beijocas"] = {
273215,
},
["Send Event - Rhan'ka Runs into Dead Man's Pass"] = {
272835,
},
["Massacrar os Fracos"] = {
272836,
272837,
272838,
},
["Soul Count - First Check"] = {
272839,
},
["Evocar Arcobalista Corruptor"] = {
272841,
},
["Evocar Soldado Raso Corruptor"] = {
272842,
},
["Evocar Sacerdote de Sombra Corruptor"] = {
272843,
},
["Send Event - Rhan'ka Runs out of Dead Man's Pass"] = {
272845,
},
["Aceitação da Máter das Mentiras"] = {
272846,
},
["Trigger Prototype Shredder"] = {
272850,
},
["Convocar Feitor"] = {
272852,
272854,
},
["Bomba de Bagata"] = {
272853,
272856,
1317482,
},
["Libertar Minerador"] = {
272855,
},
["Cosmetic Thin Man Begging"] = {
272860,
},
["Convocar Chapas"] = {
272861,
},
["Lâmina de Mil Dobras"] = {
272864,
272865,
},
["Estrelas Sequentes"] = {
272871,
272872,
},
["Estrela Sequente"] = {
272873,
},
["Exibição de Instrução - Esquerda"] = {
272876,
},
["Exibição de Instrução - Frente"] = {
272878,
},
["Exibição de Instrução - Direita"] = {
272879,
},
["Exibição de Instrução - Atirar"] = {
272882,
},
["Barril Liberado"] = {
272884,
272900,
},
["Exibição de Instrução - Limpar"] = {
272886,
},
["Anders Test Spell 2"] = {
272887,
},
["Aproximação de Gonk"] = {
272889,
},
["Lucidez Lancinante"] = {
272891,
272892,
272893,
},
["Poder do Vingador"] = {
272898,
272903,
272904,
},
["Disparo Boleante"] = {
272902,
272905,
},
["Saquear Rifle"] = {
272907,
},
["Força Compartilhada"] = {
272908,
},
["Freios"] = {
272910,
372217,
},
["Set Post-Fight Phase"] = {
272912,
},
["Jungleweb Victim Freed (Reverse Cast)"] = {
272914,
},
["Credit - Alliance  Stuff  Destroyed"] = {
272918,
},
["Blob Deployer (DNT)"] = {
272920,
},
["Slow Fall + Safe Fall"] = {
272921,
310963,
323459,
},
["Arroto Sangrento"] = {
272924,
273038,
273666,
273668,
273678,
273776,
430549,
},
["Ping Slain Hunter"] = {
272926,
},
["Chamas da Diligência"] = {
272932,
272933,
272934,
},
["Mordida da Sombra"] = {
272944,
272945,
387322,
387327,
},
["Fila para as Ilhas (JxJ)"] = {
272946,
272947,
},
["Casa Guarnecida"] = {
272948,
272949,
},
["JxJ"] = {
272950,
},
["Effect"] = {
272951,
},
["Periódico"] = {
272952,
328005,
328759,
331360,
336104,
1236817,
},
["Zulsan's Skull (On Scorpid)"] = {
272953,
},
["Ativar Quebra-cabeça do Tesouro"] = {
272954,
},
["Catalisador"] = {
272955,
272956,
272957,
448928,
1240814,
1266521,
1295818,
},
["Poça Virulenta"] = {
272958,
336057,
336134,
345630,
},
["Ruptura Virulenta"] = {
272959,
},
["Gelo Compactado"] = {
272968,
272969,
272970,
},
["Baluarte da Luz"] = {
272976,
272977,
272979,
},
["Raio Vulcânico"] = {
272978,
272980,
272981,
},
["Bolha Aprisionadora"] = {
272982,
354625,
},
["Deleite com a Dor"] = {
272983,
272985,
272986,
272987,
343011,
343013,
343014,
1265857,
},
["Mandar as Irmãs Embora"] = {
272984,
},
["Totem Maior da Serpente"] = {
272988,
285172,
},
["8.0 Carry Cannon Ball"] = {
272990,
},
["Criação de Portal"] = {
272991,
},
["Detonador Primevo"] = {
272992,
273005,
273006,
},
["Muralha Rúnica Mogu"] = {
273020,
},
["Doug Test - Akunda"] = {
273021,
},
["Azerita"] = {
273023,
273459,
273460,
275760,
275762,
295051,
296707,
302867,
},
["Sopro do Mártir"] = {
273027,
273032,
273034,
273035,
},
["Runa Mogu Roxa"] = {
273041,
},
["Excluir Último Comando"] = {
273042,
},
["Pegar Combustível"] = {
273043,
273044,
},
["Transfusão de Sangue Negro"] = {
273046,
},
["Manter Evocar Retalhador"] = {
273049,
},
["Teleporte de Ajuda de Berserker"] = {
273051,
},
["Headhunter Assist Visual"] = {
273052,
273053,
},
["Dissolver Chefe Derrotado"] = {
273054,
},
["Bufê de Café da Manhã"] = {
273057,
},
["Convidado da Presa de Ouro"] = {
273058,
},
["Feitiço Ritual"] = {
273060,
},
["Evocar Zolani"] = {
273064,
},
["Evocar Rezan"] = {
273065,
},
["Cobertura: Evocar Todos"] = {
273066,
},
["Rude Ping to Zallestrasza"] = {
273067,
},
["Zallestrasza Stuns Rude DK"] = {
273068,
},
["Ping Units 01"] = {
273069,
},
["Ping Units 02"] = {
273070,
},
["Evocar Caçador de Tesouro"] = {
273071,
273072,
273079,
273080,
273091,
273092,
},
["Cuidado com o Rabo"] = {
273073,
},
["Ritual Effects"] = {
273087,
},
["Frio Latente"] = {
273093,
},
["Non DK Finale Ping to Zallestrasza"] = {
273094,
},
["Experimento Hórrido"] = {
273095,
273096,
},
["8.0 Carry Large Chest"] = {
273097,
},
["8.0 Carry Two Chest Stack"] = {
273098,
},
["Comentário de Edgar Desdentado"] = {
273099,
},
["Comentário de Dário Trinchão"] = {
273100,
},
["Comentário de Balor Achatudo"] = {
273101,
},
["Comentário do Tesouro Maré-férrea de Moxi"] = {
273102,
},
["Despertar de Ferro"] = {
273103,
},
["Hidden Tracking Explosive Aura"] = {
273106,
},
["RowStand- Right  (DNT)"] = {
273107,
},
["RowStand- Left  (DNT)"] = {
273108,
},
["Cosmético da Barra de Energia"] = {
273111,
},
["Simulacro de Sangue Potencializado"] = {
273114,
273115,
273116,
274411,
},
["Distance Test"] = {
273117,
},
["Totem da Fossa"] = {
273118,
},
["Buraco de Escoamento"] = {
273125,
1229329,
1229330,
},
["Paz e amor"] = {
273126,
},
["Abandon Q:51696"] = {
273127,
273128,
},
["Foco Inspirador"] = {
273130,
},
["Graça Rejuvenescedora"] = {
273131,
},
["UINUSED"] = {
273132,
},
["Choque de Enguia"] = {
273133,
},
["Auras Fortificantes"] = {
273134,
},
["Bomba na Casa"] = {
273135,
273155,
},
["Escudo do Rei"] = {
273139,
},
["Martelo Curativo"] = {
273142,
},
["Teleporte: Ilha Inexplorada"] = {
273144,
273688,
},
["Lâminas Calcinantes"] = {
273145,
},
["Fúria Iracunda"] = {
273148,
},
["Possessão Sanguínea"] = {
273151,
},
["Fúria de Rezan"] = {
273153,
273790,
273792,
273794,
281834,
429228,
429229,
429233,
},
["Comando de Rezan"] = {
273154,
},
["Desafio de Jani Malsucedido"] = {
273156,
},
["Evocar Cria de Merektha"] = {
273159,
},
["Grátis"] = {
273161,
},
["Archaeology Test FX"] = {
273162,
},
["Salto Abençoado"] = {
273164,
273170,
273173,
273174,
},
["Teleporte: Mesa da Fila da Horda no Front de Guerra"] = {
273166,
},
["Rescue NOT USED"] = {
273168,
},
["Autocompletar"] = {
273169,
283830,
293929,
293995,
293997,
360711,
360712,
360715,
360722,
360724,
360744,
360748,
},
["Sangue Furioso"] = {
273172,
},
["Cosmetic - SitGround (With Shackles) Breakable"] = {
273175,
},
["Consagração Sagrada"] = {
273178,
},
["Desatolamento"] = {
273179,
273197,
275686,
278882,
},
["Cutilada Abençoada"] = {
273181,
273182,
},
["Evocar Visgo Imundo"] = {
273184,
},
["Garona Sheathe"] = {
273190,
273201,
},
["Chacoalhando"] = {
273193,
307743,
428780,
428783,
428784,
},
["Hanging Cosmetic"] = {
273194,
},
["Evocar Doca"] = {
273195,
},
["Evocar Águia"] = {
273196,
},
["Sangue Coalescido"] = {
273198,
},
["Sound Spell Template"] = {
273200,
},
["Wave Wall Creation"] = {
273202,
},
["Matriz Instável"] = {
273203,
},
["Céu Aberto"] = {
273216,
},
["Vigor Solidário"] = {
273217,
},
["Liberação de Bolha"] = {
273219,
},
["Sangue Selvagem"] = {
273220,
},
["Aura de Conquista"] = {
273224,
},
["Escolha de Área da Base de Kul Tiraz"] = {
273227,
},
["Opção: Estreito Tiragarde"] = {
273228,
},
["Opção: Drustvar"] = {
273229,
},
["Opção: Vale Trovamare"] = {
273230,
},
["Olhar Furioso"] = {
273231,
273232,
343311,
343312,
},
["Armadura Infernal"] = {
273236,
273237,
273238,
273239,
320331,
320334,
},
["Muralha de Fagulhas"] = {
273241,
273242,
273252,
},
["Claim Embassy - Cancel Scene"] = {
273246,
},
["Paredes Faiscantes"] = {
273249,
},
["Gorja Faminta"] = {
273254,
273255,
},
["Totem Borbulhante"] = {
273256,
273358,
},
["Analisando"] = {
273257,
1288474,
},
["Chifre de Val'kyr"] = {
273258,
},
["Teleporte Duelista"] = {
273260,
273269,
274374,
277819,
277820,
277821,
},
["Olhar de Galinha Morta"] = {
273261,
},
["Vagens Voláteis"] = {
273271,
273285,
273300,
287928,
},
["Campo Polarizado"] = {
273272,
273274,
1311792,
},
["Evocar Companheiro Animal"] = {
273277,
},
["Nazmir Melee Add Energy Controller"] = {
273281,
},
["Amputação de Essência"] = {
273282,
274693,
},
["Veneno Latente"] = {
273283,
273284,
273286,
273289,
378015,
378016,
},
["Aproximação"] = {
273287,
311756,
355114,
1262747,
1294585,
1294587,
1294588,
},
["Pulso Latejante"] = {
273288,
},
["Técnica do Sol Nascente"] = {
273291,
273292,
273298,
273299,
275673,
},
["Óleo de Peixe Aromático"] = {
273293,
},
["Abandono de No Caminho do Loa"] = {
273303,
},
["Seat 1 Bunny Bubble"] = {
273304,
},
["Ride Bubble Bunny"] = {
273305,
},
["Bubble Bunny"] = {
273306,
},
["Por Bem ou Por Mal"] = {
273307,
273308,
390786,
390787,
},
["Por Bem"] = {
273310,
},
["Por Mal"] = {
273312,
},
["Santuário Abençoado"] = {
273313,
},
["Activate Object - Custom0"] = {
273317,
},
["Activate Object - Custom1"] = {
273318,
},
["Ceifador de Pensamentos"] = {
273319,
273320,
288340,
288342,
288343,
288365,
406788,
},
["Pensamentos Ceifados"] = {
273321,
},
["Sobrecarga do Escudo de Raios"] = {
273323,
},
["Tempestade Cerebral"] = {
273326,
273327,
273329,
273330,
288460,
288466,
461261,
461531,
473304,
473307,
473309,
1214748,
1215423,
1215424,
1217227,
},
["Bruma Transbordante"] = {
273328,
273334,
273348,
273354,
388511,
388512,
388513,
388514,
},
["Preaquecimento"] = {
273331,
273332,
273333,
},
["No Siege Tower Target"] = {
273336,
},
["Ferocidade Indomada"] = {
273338,
273339,
},
["Ferocidade Estraçalhante"] = {
273340,
},
["Remove ImmunePC"] = {
273342,
},
["Instintos Primorosos"] = {
273344,
273349,
},
["Rapidez do Sábio das Marés"] = {
273345,
},
["Alcance Invernal"] = {
273346,
273347,
},
["Fragmento de Sangue"] = {
273350,
},
["Ativar Olho Esquerdo"] = {
273351,
},
["Ativar Olho Direito"] = {
273352,
},
["Restauração Coordenada"] = {
273353,
273355,
},
["Interceptação Arcana"] = {
273356,
},
["Poder da Lua"] = {
273367,
273389,
273390,
288216,
},
["Totem Eruptivo"] = {
273373,
273377,
},
["Jaina and Zul RTC"] = {
273374,
273375,
},
["Consertar Coração de Azeroth"] = {
273376,
},
["Claim Embassy - Thalyssra"] = {
273380,
},
["Trigger Goblins"] = {
273383,
},
["Prévia de Zandalar"] = {
273387,
273603,
},
["Vínculos Asa de Draco"] = {
273392,
},
["Essência Consumida"] = {
273397,
},
["Praga Medonha"] = {
273402,
273403,
273404,
},
["Teleporte para Trovamare, Castelo Marvigia"] = {
273408,
279495,
279579,
},
["Vingança Soturna"] = {
273418,
273419,
273424,
},
["Coletando Barris de Petróleo"] = {
273427,
},
["Rachadura no Chão"] = {
273439,
1235784,
1261412,
1261413,
1261416,
},
["Azerite Residue Credit"] = {
273441,
},
["Remover Chapéu de Mercador Troll"] = {
273447,
},
["Golpe Triturador"] = {
273450,
},
["Sugar Icor"] = {
273456,
273493,
},
["Choque Defeituoso"] = {
273457,
273462,
},
["Evocar Canoa"] = {
273458,
},
["Ataques Atordoantes"] = {
273464,
273468,
273469,
387624,
387625,
389975,
},
["Chave de Boca"] = {
273471,
413733,
1216845,
},
["Expurgo"] = {
273473,
273476,
273481,
339371,
344067,
383344,
383346,
1236150,
},
["Encolhimento Aleatório"] = {
273474,
},
["Evocar Sapos"] = {
273478,
},
["Poder do Vento"] = {
273484,
273535,
},
["Power of Wind (DNT)"] = {
273487,
},
["Torcer a Faca"] = {
273488,
285436,
},
["Evocar Bruxa Dançarina"] = {
273491,
},
["Ativar Essência do Caos"] = {
273494,
},
["Impacto de Obliteração"] = {
273496,
273538,
273552,
273554,
273675,
},
["Cosmetic Candle Rune"] = {
273497,
},
["Esporos Refrescantes"] = {
273498,
273500,
},
["Raging Tornado (DNT)"] = {
273503,
},
["Momento de Compaixão"] = {
273513,
387786,
},
["Montar Elemental"] = {
273518,
273519,
},
["Óbito Inevitável"] = {
273521,
273522,
273525,
334319,
334320,
334463,
363466,
364452,
364453,
},
["Flama Umbrática"] = {
273523,
273524,
273526,
405798,
405802,
},
["Golpe Escavador"] = {
273527,
273534,
273566,
376266,
376272,
376274,
457455,
457458,
457461,
1233144,
1233159,
1233184,
},
["Peão Orc: Esgueirar"] = {
273528,
},
["Golpe Escavador Submergir"] = {
273531,
},
["Proteção Ardente"] = {
273533,
},
["Liberação Sombria"] = {
273537,
273539,
281007,
281008,
},
["Crorg da Terra Podre"] = {
273541,
},
["Entregar Círculo"] = {
273542,
},
["Portal Abissal"] = {
273544,
273587,
277607,
277608,
314032,
314033,
},
["Divindade Inabalável"] = {
273553,
273555,
},
["Transfusão de Icor"] = {
273556,
},
["Coleção Oleosa"] = {
273562,
},
["Saco de Azerita Grande"] = {
273564,
},
["Matando"] = {
273567,
},
["Movido a Sangue"] = {
273568,
},
["Patadas Frenéticas"] = {
273570,
273577,
},
["Standard Shot - Loaded"] = {
273571,
},
["Cluster Shot - Loaded"] = {
273573,
},
["Carregar Azerita"] = {
273583,
},
["Fluxo e Refluxo"] = {
273597,
},
["Evocar Filhote de Naja Guardião"] = {
273600,
273839,
},
["Dano de Lança-chamas"] = {
273602,
274591,
},
["Cava Ossos"] = {
273605,
},
["Nevoeiro Mental"] = {
273612,
},
["Islands Scene - Horde Start"] = {
273613,
},
["Golpe Forjador"] = {
273614,
},
["Salva de Fogo Sagrado"] = {
273616,
},
["Teleporte: Zuldazar"] = {
273617,
274051,
278127,
281344,
281350,
281352,
},
["Islands Scene - Horde End"] = {
273618,
},
["Rotmaw Cosmetic Spawn in Burrow"] = {
273620,
},
["Rotmaw Cosmetic Spawn in Burrow Cancel"] = {
273621,
},
["O Rezan é o Poder!"] = {
273625,
273690,
273691,
},
["Consumir Energia"] = {
273628,
},
["Horde Intro Conversation"] = {
273629,
},
["Horde Outro Conversation"] = {
273631,
},
["Marreta de Madeira"] = {
273634,
},
["Guardian Self Ping"] = {
273635,
},
["Alliance Outro Conversation"] = {
273636,
},
["Alliance Intro Conversation"] = {
273637,
},
["Foguete para Tumbapétrea"] = {
273645,
},
["Borrifo de Espinhos"] = {
273650,
301940,
},
["Salto Sísmico"] = {
273654,
273656,
320789,
1215242,
},
["Cadáver"] = {
273655,
273659,
388370,
},
["Distúrbio Sísmico"] = {
273665,
},
["Fixação Parasitária"] = {
273667,
276784,
},
["Crédito de Abate: Cuidar de plantas"] = {
273669,
},
["Evocar Crorg"] = {
273670,
273687,
274790,
274791,
},
["Lançamento de IA - Regando"] = {
273679,
},
["Maquinações Meticulosas"] = {
273682,
273684,
273685,
273702,
273703,
273705,
273709,
},
["Aranhas Ardentes"] = {
273689,
273693,
273698,
},
["Crorg Sedento de Sangue Visual de Geração"] = {
273692,
},
["Teleporte: Boralus"] = {
273695,
274093,
275056,
281354,
281355,
281356,
281403,
287200,
289284,
292017,
307320,
},
["Cena da Ilha — Começo da Aliança"] = {
273696,
},
["Cena da Ilha — Fim da Aliança"] = {
273697,
},
["Lorde Capelo Boneco de Absorção"] = {
273699,
},
["Regando"] = {
273700,
274500,
428316,
1242776,
1253015,
},
["Contravento"] = {
273706,
},
["Evoca Inimigo Adicional Corpo a corpo"] = {
273707,
273708,
},
["Visual de Cria Esmagadora de Nazmani"] = {
273711,
},
["Aproveite o Momento!"] = {
273714,
},
["Explosão de Cisterna"] = {
273725,
273726,
273729,
273730,
273737,
273738,
},
["Expedições Insulares"] = {
273741,
},
["Verificação de Autodestruição"] = {
273744,
},
["Turbilhão Oleoso"] = {
273747,
},
["Crédito"] = {
273749,
1214066,
},
["Atualizar Auras/Fases do Jogador Após 3 s"] = {
273752,
},
["Crédito de Drustvar"] = {
273758,
},
["Crédito de Tiragarde"] = {
273759,
},
["Crédito de Trovamare"] = {
273760,
},
["Crédito de Zuldazar"] = {
273761,
},
["Crédito de Nazmir"] = {
273762,
},
["Crédito de Vol'dun"] = {
273763,
},
["Punção Sombria"] = {
273775,
},
["Pontinhas de Rabo de Saurolisco"] = {
273779,
},
["Lágrimas do Bwonsamdi"] = {
273781,
},
["Absorção do Caos"] = {
273783,
273784,
273785,
273786,
273787,
273788,
448580,
464188,
},
["Ping de Nathanos"] = {
273795,
273796,
},
["Raiz Nodosa"] = {
273797,
},
["Entalhe de Maokka"] = {
273798,
273799,
},
["Teleportar para fora da estrutura"] = {
273804,
273805,
273806,
273807,
273808,
276698,
},
["Despertar de Xalzaix"] = {
273810,
273811,
273831,
},
["Zarabatana dos Sethra"] = {
273812,
},
["Seguidor: Falstad Martelo Feroz"] = {
273814,
},
["Conteúdo Coachante"] = {
273815,
},
["Seguidora: Arcanista Valtrois"] = {
273816,
},
["Filhote de Escornante Intacto"] = {
273817,
},
["Filho de Rezan"] = {
273818,
273821,
273828,
},
["Totem Sanguinante"] = {
273819,
},
["Cancelar Aura: Manter Fazendeiro Perdido (CAM)"] = {
273820,
},
["Evocar Nathanos"] = {
273822,
277445,
289953,
},
["Infusão Filha da Praga"] = {
273823,
},
["Nathanos está Perto"] = {
273824,
},
["Segredos das Profundezas"] = {
273829,
273830,
273832,
273833,
273840,
273841,
273842,
273843,
273856,
273857,
},
["Transfusão Imunda"] = {
273834,
273835,
273836,
},
["Destruir Carga"] = {
273837,
},
["Feitiço de cobertura"] = {
273838,
},
["Cofre de Almas"] = {
273851,
},
["Dança dos Mortos"] = {
273852,
},
["Assombração Restaurada"] = {
273854,
},
["Fetiche da Mente Atormentada"] = {
273855,
},
["Nazmani Bloodhexer Spawn Vis"] = {
273861,
},
["Evocar o Lacaio Lançador"] = {
273862,
273863,
},
["Pináculo Carregado"] = {
273864,
},
["Evocar Galinha Vingativa"] = {
273869,
},
["Garras Retalhadoras"] = {
273871,
273892,
1238247,
1241217,
1257364,
1260191,
1264341,
1290568,
1294338,
},
["Evocar Pedra"] = {
273876,
},
["Chamado de Sangue"] = {
273889,
273893,
274098,
274099,
274119,
274122,
},
["Summon Nathanos and Trigger"] = {
273895,
},
["Patada Espinhenta"] = {
273900,
},
["Criar Frasco de Bebida Abandonada"] = {
273903,
},
["Armadilhas de Garra de Aço"] = {
273904,
},
["Armadilha de Garra de Aço"] = {
273905,
273908,
273909,
},
["Lightning Visual 1"] = {
273906,
},
["Water Visual 1"] = {
273912,
},
["Conflagração Sombria"] = {
273914,
368930,
368931,
},
["O Outro Lado"] = {
273917,
334211,
334218,
334220,
334222,
334224,
334227,
},
["Bomba Escornante"] = {
273920,
273921,
273927,
277084,
277085,
277087,
277108,
},
["Sair do Barco de Jamboya Antes"] = {
273923,
277514,
},
["Cosmetic - Perched Pterrordax"] = {
273924,
},
["Corte Impediente"] = {
273930,
},
["Seguidor: Caçador Sombrio Ty'jin"] = {
273931,
},
["Passo de Receita"] = {
273932,
},
["Cobertura de Creme"] = {
273934,
},
["Norte Verdadeiro"] = {
273935,
},
["Espíritos Fortalecidos"] = {
273942,
},
["Disarm Cosmetic"] = {
273943,
},
["Salva do Caos"] = {
273944,
273945,
276894,
283903,
432959,
1230903,
1236425,
1236426,
1240401,
1242171,
1242173,
1242189,
1269563,
},
["Garra dos Mortos"] = {
273952,
273977,
273980,
273984,
},
["Voracidade"] = {
273953,
274009,
345595,
1301385,
1301386,
1301387,
1301388,
1330111,
},
["Visão de Luneta"] = {
273955,
},
["Tolerância Alquímica"] = {
273956,
},
["Construir Estrutura"] = {
273957,
273964,
274325,
274328,
274331,
274333,
274334,
274378,
274381,
274535,
274537,
},
["Respingo Escornante"] = {
273958,
273959,
273961,
277089,
277090,
277091,
},
["Bater Ovos"] = {
273960,
273962,
},
["Spray de Baunilha"] = {
273963,
},
["Nuvem de Farinha"] = {
273967,
273968,
},
["Leite Rodopiante"] = {
273969,
},
["Bolo Final"] = {
273970,
},
["Seguidor: Roberto Agarramalho"] = {
273971,
},
["Seguidor: Magíster Umbric"] = {
273972,
},
["Seguidor: John J. Keeshan"] = {
273973,
},
["Vontade do Loa"] = {
273974,
273975,
},
["Raio Assador"] = {
273982,
},
["Rompimento de Cristal"] = {
273986,
315146,
352836,
},
["_JKL - Stamp Test"] = {
273989,
},
["Velocidade dos Espíritos"] = {
273991,
273992,
},
["Eu Vou Pescar"] = {
273993,
},
["Explosão Pírrica"] = {
273995,
},
["Aura de Cristal"] = {
273998,
315145,
},
["Firestick Cosmetic"] = {
273999,
},
["Labareda do Incendiário"] = {
274000,
274001,
},
["Chamado aos Maré-férrea"] = {
274002,
},
["Magnitude Derretida"] = {
274003,
},
["Curse of Jani Clean-up"] = {
274010,
274011,
},
["Seguidora: Kelsey Fagulhaço"] = {
274013,
},
["Seguidora: Lilian Voss"] = {
274015,
},
["Ping Summons: End Rakjan WQ"] = {
274026,
},
["Raio Encolhedor Tirocerto"] = {
274031,
},
["Trigger Blood Wave"] = {
274033,
274039,
},
["Cosmetic - Tidesage Book"] = {
274046,
},
["Tutano"] = {
274057,
},
["Reinício do Destino da Dama ao Abandonar"] = {
274058,
},
["Pluft Plaft Zum"] = {
274059,
},
["O Gambito do Rei"] = {
274060,
},
["Profundezas Emergentes"] = {
274063,
274064,
274080,
277601,
277602,
277603,
288697,
288698,
288699,
304848,
},
["Rugido Monstruoso"] = {
274065,
303192,
399024,
1262497,
},
["The King's Gambit - Abandon"] = {
274066,
},
["Taloc Barrier Visual"] = {
274067,
},
["Contágio Glacial"] = {
274070,
274071,
274074,
},
["Espinho de Cacto"] = {
274077,
},
["Salto de Alvo em Alvo"] = {
274078,
},
["Poder Purulento"] = {
274081,
274373,
},
["Remover Carrapato Sangrento"] = {
274082,
},
["Anel do Devorão"] = {
274086,
},
["Redemoinho Laminado"] = {
274090,
},
["Mushroom Visual Aura"] = {
274091,
294496,
347529,
},
["Cosmetic Self - Roll -> Run"] = {
274096,
},
["Energia do Loa"] = {
274097,
},
["Maldição dos Exaltados"] = {
274100,
},
["Preparação de Máquina de Cerco"] = {
274101,
},
["Escolha da Horda"] = {
274107,
},
["Consertar Máquina de Cerco"] = {
274109,
279276,
279277,
},
["Orbes Condutivos"] = {
274110,
274111,
274112,
},
["Siege Trigger"] = {
274114,
279613,
},
["Largar Planador"] = {
274116,
274139,
274189,
},
["Bombardeio de Canhão de Cerco"] = {
274117,
279478,
},
["Minerando"] = {
274126,
274127,
274128,
274129,
291257,
300943,
346758,
1239872,
1239893,
1239934,
1240160,
1240205,
1242418,
1254015,
1258339,
1281748,
1281794,
1281795,
},
["Morte do Sacerdote do Mar"] = {
274130,
},
["Oferecer Asassangue dos Dentenegro"] = {
274131,
},
["Oferecer Cerveja Clara de Bosquebranco"] = {
274132,
},
["Oferecer Hidromel de Mildião"] = {
274133,
},
["Oferecer Gim da Ponta do Gancho"] = {
274134,
},
["Oferecer Conhaque de Maçã de Brennadam"] = {
274135,
},
["Oferecer Vodca da Raiz Sombria Amarga"] = {
274136,
},
["Oferecer \"Aurora Borealis\""] = {
274137,
},
["Oferecer Café Espumante do Major"] = {
274138,
},
["Evocar Pintoso"] = {
274145,
274146,
},
["Pintoso"] = {
274150,
},
["Água Lamacenta"] = {
274152,
},
["Fragmento de Energia"] = {
274153,
278894,
1246612,
1246754,
},
["Passo d'Água"] = {
274154,
274157,
274159,
276907,
276908,
},
["Cinto Cravejado do Escornante"] = {
274155,
274162,
},
["Seat 1 Boat (Horde)"] = {
274160,
},
["Ride Boat (Horde)"] = {
274161,
},
["Controlando Águas"] = {
274163,
274164,
},
["Apontar"] = {
274165,
1273128,
1273129,
1273132,
},
["Desativar Conduíte"] = {
274166,
},
["Lócus da Corrupção"] = {
274168,
},
["Earth Visual 1"] = {
274171,
},
["Earth Visual 2"] = {
274173,
},
["Evocar Pena da Tempestade"] = {
274176,
274178,
},
["Nature Visual 1"] = {
274177,
},
["Permanent Feign Death (Blood Pool)"] = {
274182,
},
["Evocar Artilheira Bosanya"] = {
274185,
},
["Voltar ao Início"] = {
274187,
},
["Nature Visual 2"] = {
274188,
},
["World Quest Boat (Horde)"] = {
274193,
},
["Boat Ride (Exit)"] = {
274194,
274497,
},
["Soltar Cargas de Profundidade"] = {
274197,
},
["Zul P1 Energy Controller"] = {
274198,
},
["Zul Override Display Power"] = {
274199,
},
["Evocar Penas da Tempestade Feitiço de Interface"] = {
274200,
1250311,
1290940,
},
["Evocar Tikinha"] = {
274202,
},
["Evocar Pena da Tempestade, Redefinir"] = {
274204,
1250312,
1290942,
},
["Energia Esgotada"] = {
274205,
1283554,
},
["Ossos Reanimados"] = {
274210,
},
["Depth Charges (On Boat)"] = {
274211,
},
["Iluminar Escuridão"] = {
274212,
},
["Depth Charges (On Land)"] = {
274214,
},
["Paramentos do Vento Favorável"] = {
274216,
},
["Astúcia das Irmãs do Mar"] = {
274218,
},
["Induto da Mordida Peçonhenta"] = {
274219,
},
["Peçonha do Predador"] = {
274220,
},
["Loa Separado"] = {
274221,
},
["Validação Concluída"] = {
274222,
274223,
},
["Saída de Ranishu"] = {
274224,
},
["Armadura da Colisão Trovejante"] = {
274225,
},
["Raio Estático"] = {
274226,
289236,
289238,
289239,
1227639,
1227641,
1227642,
1227778,
1227793,
1234699,
1242310,
},
["Rastakhan Escort Control"] = {
274227,
},
["Véu do Oblívio"] = {
274230,
274761,
},
["Seta Abissal"] = {
274231,
},
["Placa de Tempestade de Areia"] = {
274233,
},
["Areias Cambiantes"] = {
274234,
277440,
375655,
375657,
375664,
413984,
},
["Hálito Rançoso"] = {
274237,
},
["Montar em Ranishu"] = {
274238,
},
["Loriga Frenética"] = {
274239,
},
["Frenesi Selvagem"] = {
274240,
451276,
},
["The King's Gambit - Clean up"] = {
274241,
},
["Kill Credit: Vision of Sailor's Memory"] = {
274244,
},
["Caos Corrompido"] = {
274247,
274248,
},
["Storm Feather Return Home Aura"] = {
274250,
},
["Storm Feather Return Home Remove Aura"] = {
274251,
},
["Explosão Condutora"] = {
274257,
},
["Expulsão Estática"] = {
274258,
274259,
},
["Thorns Visual 1"] = {
274263,
},
["Essência de Rakera"] = {
274266,
},
["Essência de Jaka"] = {
274267,
},
["Thorns Visual 1 Target"] = {
274268,
},
["Essência de Vorrik"] = {
274269,
},
["Ondas de Sangue"] = {
274270,
},
["Desejo de Morte"] = {
274271,
274272,
274274,
274315,
275433,
275991,
},
["Presa de Lilian"] = {
274273,
},
["Montado em Javali"] = {
274275,
},
["Aggro Ping"] = {
274286,
373732,
373749,
373755,
373758,
},
["Proteção Sanguínea"] = {
274288,
274301,
},
["Moldar Azerita"] = {
274300,
274319,
},
["Raio de Plasma"] = {
274302,
},
["Fire Visual Pygmy 1"] = {
274303,
},
["Fire Visual Pygmy 2"] = {
274304,
},
["Pulante"] = {
274306,
},
["8.0 Nazmir - Uldir Raid Exterior - Fog Creature - Cosmetic"] = {
274307,
},
["Evocar Soldados Rasos"] = {
274308,
},
["Assolador Sangrento"] = {
274309,
274312,
274313,
274314,
},
["Evocar Carabineiros"] = {
274316,
},
["Evocar Sacerdote"] = {
274317,
},
["Aprimorar Estrutura"] = {
274329,
274330,
274525,
274526,
274547,
274550,
},
["Pilotando Foguete"] = {
274332,
274510,
},
["Combate de Loa"] = {
274335,
},
["Ping Nest"] = {
274340,
},
["Colecionador de Almas"] = {
274344,
274345,
274346,
389711,
391234,
},
["Impacto Caótico de Sábio das Marés"] = {
274347,
},
["Evocar Filhote de Escornante"] = {
274348,
},
["Você é o Próximo!"] = {
274350,
390925,
},
["Raiva de Rezan"] = {
274351,
274352,
},
["Evocar Odrogtap"] = {
274353,
274427,
},
["Alvo do Canhão"] = {
274354,
},
["Rompendo Sangue"] = {
274358,
},
["Réquiem do Abismo"] = {
274359,
274364,
274365,
274367,
},
["Escudo Salmourado"] = {
274360,
},
["Fear Trigger"] = {
274361,
},
["Sangue Rompido"] = {
274363,
},
["Sacrário"] = {
274366,
274368,
274369,
},
["Tiro de Bala de Canhão"] = {
274372,
},
["Biscoitos Fresquinhos da Maria"] = {
274375,
274376,
276214,
},
["Lutando Sujo"] = {
274377,
314599,
},
["Proteção Lúgubre"] = {
274379,
391571,
},
["Evocar Assombração Restaurada"] = {
274380,
},
["Armadilhas para Ratos"] = {
274383,
274384,
274386,
274389,
295945,
},
["Protetor Impávido"] = {
274388,
274391,
274395,
},
["Pingando Sangue"] = {
274396,
},
["Ardessol"] = {
274397,
274398,
274399,
},
["Arremetida de Duelista"] = {
274400,
281074,
1214778,
1214779,
1214784,
},
["Zul Phase Transition DJ Entry"] = {
274401,
},
["Evocar Haraldo"] = {
274402,
},
["Water Visual 2"] = {
274403,
},
["Water Visual 2 Target"] = {
274404,
},
["Water Visual 3"] = {
274405,
},
["Flame Cosmetic"] = {
274407,
},
["Areia Ascendente"] = {
274410,
},
["Espírito Sereno"] = {
274412,
274416,
274823,
},
["Cast Spell - Return to Shore"] = {
274415,
274504,
},
["Fúria da Selva"] = {
274424,
274425,
274426,
},
["Morte de Idej"] = {
274428,
},
["Relógio de Tique-taque Incessante"] = {
274429,
},
["Tac"] = {
274431,
},
["Folhas do Outono"] = {
274432,
274436,
287247,
},
["Talho da Borrasca"] = {
274434,
},
["Rachaduras Caóticas no Chão"] = {
274439,
},
["Visão Infalível"] = {
274444,
274445,
274446,
274447,
386876,
386877,
386878,
474738,
},
["Get Threat List and Gain Power"] = {
274449,
},
["Beber Bastante"] = {
274451,
274469,
},
["Segurar Tesoura"] = {
274457,
},
["Câmara do Coração"] = {
274461,
296042,
301770,
304236,
},
["Zul Test Aura"] = {
274468,
},
["Trash Chute Visual State"] = {
274470,
},
["Frenesi do Berserker"] = {
274472,
},
["Pestes"] = {
274473,
},
["Morcego de Montaria"] = {
274474,
288709,
},
["Evocar Raptor Esquelético"] = {
274477,
274478,
},
["Servants of the Darkness: Huln Highmountain Transform while in Vehicle for Voice"] = {
274479,
},
["Raptor Esquelético"] = {
274480,
},
["Minions of the Darkness: Oenia Skyhorn Transform while in Vehicle for Voice"] = {
274481,
},
["Roll Dash UNUSED"] = {
274482,
},
["Banana Jakificada"] = {
274484,
274573,
274575,
},
["Water Visual 4"] = {
274489,
},
["Seat 1 Boat (Alliance)"] = {
274491,
},
["Ride Boat (Alliance)"] = {
274492,
},
["World Quest Boat (Alliance)"] = {
274495,
},
["Blood Channeling"] = {
274496,
},
["Lanche de Açoitadeira"] = {
274498,
},
["Entra na minha barriga!"] = {
274499,
},
["Evocar Sargento Tareia"] = {
274506,
},
["Evocar Recruta James"] = {
274508,
},
["Quest Launch"] = {
274509,
275199,
275431,
275648,
275697,
276227,
276927,
279445,
279446,
279497,
285877,
285965,
410292,
},
["Incomodar"] = {
274514,
274515,
},
["Mutated Mass Cast Slow"] = {
274517,
},
["Warchief's Command: Thousand Needles!: Horde - Unlearned Taxi Orgrimmar --> Mudsprocket"] = {
274518,
},
["Corruption Pod Death Visual"] = {
274519,
},
["Cosmetic, Mining State"] = {
274524,
},
["Dynamite - Override Aura"] = {
274528,
},
["Flamethrower - Override Aura"] = {
274529,
},
["Dynamite - Cancel Override Aura"] = {
274531,
},
["Flamethrower - Cancel Override Aura"] = {
274532,
},
["Que Gosto Horrível!"] = {
274533,
},
["Surto Matricial"] = {
274534,
274536,
},
["Warchief's Command: Tanaris!: Horde - Unlearned Taxi Orgrimmar --> Gadgetzan"] = {
274538,
},
["Língua Antiga"] = {
274540,
274542,
274543,
274544,
274545,
274546,
274549,
274551,
274552,
274553,
274676,
287588,
287591,
287592,
1213826,
1267080,
1267081,
},
["Explosão Vegetal!"] = {
274541,
},
["Sucumbir ao Caos"] = {
274554,
},
["Mordida Escabrosa"] = {
274555,
},
["INTERNAL BOT - 30 Sec Drain"] = {
274557,
},
["Bruma Revitalizante"] = {
274569,
},
["Lançamento de Raio"] = {
274579,
},
["Dotted Circle Cosmetic"] = {
274580,
},
["Warchief's Command: Un'Goro Crater!: Horde - Unlearned Taxi Orgrimmar --> Marshal's Stand"] = {
274581,
},
["Golpe da Tormenta"] = {
274583,
274585,
276899,
276902,
458075,
458076,
471200,
},
["Arremetida com Rolamento"] = {
274584,
},
["Brumas Revigorantes"] = {
274586,
425804,
},
["Sobrescrever Colisão"] = {
274587,
274588,
288949,
288950,
},
["Warchief's Command: Silithus!: Horde - Unlearned Taxi Orgrimmar --> Cenarion Hold"] = {
274589,
},
["Destruição de Açoitadeira"] = {
274592,
},
["Pressão Arcana"] = {
274594,
},
["Honrando"] = {
274595,
381256,
},
["Mestre dos Impactos"] = {
274596,
274597,
274598,
},
["Canoa Trólica"] = {
274600,
274602,
279476,
290634,
290635,
290876,
292912,
},
["Evocar Valkyr"] = {
274601,
},
["Vengeance for Vol'jin - Wrap Up 01"] = {
274604,
},
["Repulsão do Escudo de Sangue de Taloc"] = {
274607,
283842,
},
["Hipogrifo de Teldrassil"] = {
274610,
},
["Vínculo da Morte"] = {
274611,
},
["Vengeance for Vol'jin - Wrap Up 02a: Summon Talanji"] = {
274613,
},
["Vengeance for Vol'jin - Wrap Up 02b: Summon Rokhan"] = {
274614,
},
["Bênção de Oficial Sábio das Marés"] = {
274615,
274618,
},
["Desativação Remota de Protocolo"] = {
274616,
},
["Transformação em Renegado"] = {
274626,
},
["Carregar Caixote de Azerita"] = {
274627,
},
["Bênção Menor de Ladoférreo"] = {
274631,
},
["Pesquisa em Ferraria"] = {
274637,
},
["Engenheureca"] = {
274644,
},
["Impacto Enfurecido"] = {
274645,
274648,
},
["Cosmetic Wind State"] = {
274649,
},
["Feixe de Cabo Preto"] = {
274671,
},
["Wall of Iron - Abandon"] = {
274684,
},
["Símbolo do Medo"] = {
274685,
},
["Poção de Azerita"] = {
274688,
},
["Cosmetic Swiftness Ward"] = {
274689,
},
["Cosmetic Reinforcing Ward"] = {
274690,
},
["Coletar Prata Procelosa não Santificada"] = {
274691,
},
["Larápio"] = {
274692,
274694,
274695,
274696,
},
["Local Divinatório"] = {
274699,
},
["Trilha de Pó"] = {
274702,
},
["Carregamento Elétrico"] = {
274704,
},
["Cosmetic - SitGround and Eat Breakable (Sethrak Kebab, Left Hand)"] = {
274705,
},
["Vorrik's Staff (Right Hand)"] = {
274706,
},
["Ping Summons: End Ranishu Control"] = {
274707,
},
["Cajado de Clamacéus Roubado"] = {
274708,
},
["Ataque do Clamacéus"] = {
274709,
},
["Liberar Caos"] = {
274710,
274711,
},
["Caos Rodopiante"] = {
274712,
274714,
},
["Chamado da Rainha"] = {
274715,
},
["Cosmetic - Water Channel (Stormsage)"] = {
274717,
281119,
},
["Breaking Chains (VISUAL)"] = {
274718,
},
["Véu dos Segredos"] = {
274719,
},
["Esporos Putrefatos"] = {
274721,
},
["Passe de Balsa"] = {
274724,
},
["Evocar Artur Alísio"] = {
274728,
},
["Blood Corruption Cosmetic"] = {
274732,
},
["Chegada Sombria"] = {
274733,
},
["Moxi Grogtok death comment"] = {
274736,
},
["Sorriso dos Gargaveira"] = {
274739,
},
["Zelo da Lâmina Ardente"] = {
274740,
},
["Ferocidade dos Lobo do Gelo"] = {
274741,
},
["Poder da Rocha Negra"] = {
274742,
},
["Send Earl-E Home"] = {
274745,
},
["Bomba Rebenta-barril"] = {
274754,
278654,
},
["Cancelar Visão da Mente"] = {
274759,
},
["Evocar Máscara Tiki Encantada"] = {
274760,
},
["Concluir Missão"] = {
274764,
274765,
274766,
274767,
274768,
290060,
290061,
290062,
290063,
295644,
302885,
323455,
323456,
323457,
453167,
1248080,
1301639,
1301640,
},
["Explosão Rebenta-rum"] = {
274770,
},
["Evocar Múmia"] = {
274776,
},
["Cutucar com Vara"] = {
274779,
},
["8.0 Nazmir - Zone Finale - Blood Clone Threat"] = {
274781,
},
["Evocar Shandris"] = {
274783,
274931,
276790,
286084,
286085,
302530,
302531,
},
["Explosivos de Nisha"] = {
274788,
},
["Dispensar Trocavento"] = {
274789,
},
["Usar Fogo"] = {
274793,
},
["Atenção"] = {
274800,
353845,
356786,
403883,
},
["Warchief's Command: Dustwallow Marsh!: Horde - Unlearned Taxi Orgrimmar --> Brackenwall Village"] = {
274808,
},
["Agarre Calmante"] = {
274819,
},
["Carregando as Cinzas de Vol'jin."] = {
274821,
},
["Espírito da Liberdade"] = {
274826,
},
["Chamado dos Reis"] = {
274831,
},
["Fúria de Lazureto"] = {
274839,
274840,
274841,
},
["Visão: A Barganha"] = {
274843,
},
["Visão: A Horda"] = {
274844,
},
["Visão: A Chefe Guerreira"] = {
274845,
},
["Ancorado - Teleporte de Retorno"] = {
274846,
},
["Rapidez do Agrupamento"] = {
274847,
},
["Warchief's Command: Southern Barrens!: Horde - Unlearned Taxi Orgrimmar --> Malaka'jin"] = {
274848,
},
["Procissão de Vol'jin"] = {
274850,
283061,
283062,
},
["Mestre Gadrin"] = {
274851,
},
["Princesa Talanji"] = {
274852,
},
["Petrify Bomb Bunny Visual"] = {
274853,
},
["Vision: The Bargain - Clean Up"] = {
274855,
},
["Vision: The Horde - Clean Up"] = {
274856,
},
["Vision: The Warchief - Clean Up"] = {
274857,
},
["Punhos Enregelados"] = {
274888,
274889,
},
["Sopro Glacial"] = {
274891,
274892,
393417,
393443,
393451,
458168,
},
["Tempestade Álgida"] = {
274895,
374624,
374625,
1297365,
},
["Espeto de Permafrio"] = {
274896,
274900,
},
["Teleporte: Abismo"] = {
274897,
},
["Evocar Krag'wa"] = {
274898,
274899,
},
["Despawn Permafrost Spikes"] = {
274903,
},
["Bruma Crescente"] = {
274909,
274912,
},
["Toothless Eddard comment nedly"] = {
274915,
},
["Suporte da Aliança"] = {
274919,
},
["Segurar uma Maçã"] = {
274923,
},
["Despawn Sheep"] = {
274927,
},
["Abismo Interminável"] = {
274928,
274929,
274932,
},
["Bomba - Polimorfia"] = {
274930,
},
["Kill Shredder Aura"] = {
274934,
274962,
281066,
},
["Evocar Aleatorizador"] = {
274935,
},
["Gerador de Ameaça"] = {
274938,
},
["Portal do Posto Avançado"] = {
274940,
},
["Cosmetic - Boat Target"] = {
274943,
},
["Auxílio de Krag'wa"] = {
274944,
},
["Chef's Hat - TEST"] = {
274945,
},
["Montar em Krag'wa"] = {
274946,
},
["Iniciar Operação Realeza"] = {
274947,
},
["Emerge Visual"] = {
274948,
},
["Ping Night Elf Refugee RP"] = {
274959,
},
["Em Breve!"] = {
274960,
},
["Permafrost Spike Visual"] = {
274961,
},
["Pisada Enraivecedora"] = {
274965,
368376,
368377,
368379,
},
["Armadura Espiritual"] = {
274969,
},
["Sopro da Escuridão"] = {
274972,
},
["Magilinha Resiliente"] = {
274973,
279182,
},
["Transferência Conflagrante"] = {
274975,
},
["Globo de Vida"] = {
274978,
274980,
274982,
1240636,
1240640,
},
["Parasita Inchado"] = {
274983,
275053,
},
["Interrupção de Combate"] = {
274985,
274987,
274988,
},
["Erupção Terminal"] = {
274989,
},
["Lesões Eruptivas"] = {
274990,
274999,
},
["Potencializar Sangue"] = {
274994,
},
["Evocar Katherine"] = {
274995,
274996,
277984,
277985,
},
["Armor Visual - Shaman - Rank 1"] = {
274997,
},
["Armor Visual - Shaman - Rank 2"] = {
275001,
},
["Kul Tiras Arena VO Cooldown Aura"] = {
275002,
},
["Vômito de Rum"] = {
275003,
},
["Armor Visual - Shaman - Rank 3"] = {
275005,
},
["Ecos Barulhentos"] = {
275008,
},
["Ping Gilnean Refugee RP"] = {
275016,
},
["Poça Sangrenta"] = {
275017,
},
["Segurar Pistola"] = {
275018,
},
["Montar em Grifo"] = {
275021,
298495,
298497,
326307,
373563,
421770,
},
["Investida Descontrolada"] = {
275022,
275023,
324908,
324910,
324911,
324912,
324913,
331909,
332798,
386656,
386657,
386658,
400428,
419409,
419410,
419411,
419412,
420935,
420938,
420946,
420947,
420948,
420951,
420956,
420958,
420967,
420979,
422052,
422055,
423420,
448942,
448944,
448946,
448949,
1321951,
1321956,
1321962,
},
["Mastigação Monstruosa"] = {
275026,
},
["Corrupção Coagulada"] = {
275027,
275057,
275061,
},
["Void Portal (Caster Summon)"] = {
275028,
},
["Activate Summon Swarm"] = {
275030,
},
["Deactivate Summon Swarm"] = {
275031,
},
["Safira Amaraina"] = {
275032,
},
["8.0 Carry Barrel - Hozen"] = {
275033,
},
["Uivo Bestial"] = {
275034,
333929,
1223079,
},
["Área de Perigo"] = {
275039,
},
["Lança da Maré Zeth'jir"] = {
275041,
275042,
},
["Ira de Bwonsamdi"] = {
275046,
284663,
284666,
284673,
284687,
286672,
},
["Palavra de Bwonsamdi"] = {
275047,
301757,
},
["Seguidor do Abismo"] = {
275050,
275116,
},
["Rédeas Elétricas"] = {
275052,
},
["Ira de Krag'wa"] = {
275054,
282633,
282635,
282636,
282683,
284709,
},
["Gerar Parasita"] = {
275055,
},
["Teleporte: Porto do Saque"] = {
275058,
},
["Flor-pétrea"] = {
275059,
},
["Dilatação Sanguínea"] = {
275064,
275065,
},
["Laço de Alpaca Eletrificado Ultrasseguro"] = {
275066,
275071,
275073,
},
["Carapaça Endurecida"] = {
275082,
275186,
296650,
296861,
297240,
297299,
300672,
445528,
448050,
450447,
},
["Essência Curativa"] = {
275083,
},
["Gema da Aquiescência"] = {
275089,
},
["Suporte de Sentinela"] = {
275093,
},
["Encarar Destruição"] = {
275101,
},
["Generate Event"] = {
275104,
275106,
287332,
},
["Vugthuth Cosmetic Skirt"] = {
275108,
},
["Garra Podre"] = {
275110,
},
["Surra Infecciosa"] = {
275112,
},
["General Trigger 66"] = {
275117,
},
["General Trigger 88"] = {
275119,
},
["Combinar Fragmentos Abissais"] = {
275121,
},
["Frasco de Invisibilidade"] = {
275122,
276676,
276702,
280850,
280863,
280864,
280871,
},
["Pousar de Vampiro"] = {
275124,
275126,
},
["Really Go Fishin' Credit"] = {
275125,
},
["Invisibilidade Vampírica"] = {
275127,
280355,
},
["Urso com Peixe"] = {
275128,
},
["Massa Corpulenta"] = {
275129,
},
["Decolagem de Vampiro"] = {
275130,
},
["Harli, a Veloz"] = {
275131,
},
["General Trigger 89"] = {
275134,
},
["General Trigger 90"] = {
275136,
},
["P3 Transition Visual"] = {
275138,
275151,
275152,
275153,
},
["Evocar Flicka"] = {
275139,
275202,
280616,
},
["Pelego Rúnico"] = {
275140,
},
["Armor Visual - Footman - Rank 1"] = {
275141,
},
["Armor Visual - Footman - Rank 2"] = {
275142,
},
["Armor Visual - Footman - Rank 3"] = {
275143,
},
["Cena de Jaina"] = {
275145,
275146,
281359,
281361,
},
["Escolha da Aliança"] = {
275150,
285975,
},
["Calmaria Silenciosa"] = {
275154,
301952,
},
["Borrifo Fraturador"] = {
275155,
275157,
},
["Chamado de Zujothgul"] = {
275158,
275161,
275163,
275218,
275348,
275349,
},
["Artérias Endurecidas"] = {
275165,
275182,
275189,
275191,
275193,
},
["Ping Jaina"] = {
275167,
},
["Vai, Fura Gostoso (Cima)"] = {
275169,
},
["Corrupção Implacável"] = {
275173,
275204,
},
["Urro Sônico"] = {
275175,
275177,
},
["Vai, Fura Gostoso (Baixo)"] = {
275176,
},
["Cuspe Rochoso"] = {
275178,
361052,
1240561,
},
["Cuspe Cravejado"] = {
275179,
275181,
},
["Cuspe Arenoso"] = {
275183,
411158,
},
["O Retorno de Malfurion"] = {
275185,
},
["Ping Night Elf Refugee RP (Bank)"] = {
275187,
},
["Personal Phase"] = {
275195,
275198,
283674,
283694,
284681,
290300,
331052,
},
["Fúria Primata"] = {
275200,
},
["Coração Aumentado"] = {
275203,
275205,
275209,
},
["Armor Visual - Knight - Rank 1"] = {
275206,
},
["Armor Visual - Knight - Rank 2"] = {
275207,
},
["Armor Visual - Knight - Rank 3"] = {
275208,
},
["Carry Crate"] = {
275211,
284903,
},
["Ataque Bissetor"] = {
275212,
},
["Oferenda do Caos"] = {
275213,
},
["Barreira Vampírica"] = {
275214,
},
["Impacto Vampírico"] = {
275221,
275674,
280340,
},
["Sopro Feérico"] = {
275222,
280620,
280621,
280622,
},
["Cosmetic - SitHigh and Drink Breakable (Tankard)"] = {
275224,
},
["Armor Visual - Rifleman - Rank 1"] = {
275225,
},
["Armor Visual - Rifleman - Rank 2"] = {
275226,
},
["Armor Visual - Rifleman - Rank 3"] = {
275227,
},
["Cosmetic - Eel Submerged"] = {
275229,
},
["Libertar Aldeão"] = {
275237,
},
["Desemaranhando"] = {
275240,
463125,
1266024,
1290001,
1290003,
1292315,
1306133,
1307890,
},
["Jaula de Espinheira"] = {
275241,
},
["Countdown to Despawn"] = {
275247,
},
["Fire Visual Yaungol 1"] = {
275249,
},
["Summon Void Elf - Rogue"] = {
275250,
},
["Summon Void Elf - Hunter"] = {
275251,
},
["Summon Void Elf - Priest"] = {
275252,
},
["Death Visual"] = {
275253,
275380,
},
["Largar Azerita"] = {
275257,
},
["Armor Visual - Priest - Rank 1"] = {
275259,
},
["Armor Visual - Priest - Rank 2"] = {
275260,
},
["Armor Visual - Priest - Rank 3"] = {
275261,
},
["Baú Mortífero: Remover Molinete"] = {
275262,
},
["Lançado ao Caos"] = {
275265,
},
["Pesca Aérea"] = {
275266,
},
["Fire Visual Yaungol 2"] = {
275267,
},
["Shadow Visual Mogu 1"] = {
275268,
},
["Dissolvendo"] = {
275271,
},
["Spore Credit"] = {
275272,
},
["Bunny - Void"] = {
275273,
},
["Ride Void Portal  Bunny"] = {
275274,
},
["Seat 1 Void Bunny"] = {
275275,
},
["Coletando Azerita"] = {
275278,
},
["Portal do Caos Aberto"] = {
275282,
},
["Cosmetic - Void Hands + UseStanding"] = {
275283,
},
["Chegada a Atal'Dazar"] = {
275288,
},
["Carry Treasure Chest (Zandalari, Gold) - Goblin"] = {
275293,
},
["Evocar Delaryn"] = {
275294,
},
["Teleporte para o Palacete"] = {
275299,
},
["Encontrou Gallywix"] = {
275303,
},
["Summon Gallywix's Hobgoblin (Wild)"] = {
275304,
},
["Summon Gallywix (Wild)"] = {
275305,
},
["Desamarrando..."] = {
275306,
281256,
281257,
},
["Tentar Abrir Baú de Arlão"] = {
275309,
},
["Evocar Magíster Umbric"] = {
275312,
},
["Ventos da Natureza"] = {
275322,
275323,
},
["Removendo Concha"] = {
275331,
},
["Empurrar Conchas Marinhas"] = {
275332,
},
["Dummy Interact"] = {
275333,
},
["Borrifo Claro"] = {
275342,
},
["Borrifo Escuro"] = {
275343,
},
["Impacto Enegrecido"] = {
275345,
},
["Carapaça Rígida"] = {
275350,
275351,
275352,
275354,
366202,
389258,
389271,
423323,
},
["Pilar Ressonante"] = {
275360,
275362,
},
["Descontrole Trovejante"] = {
275363,
275365,
},
["Mascarazinha de Vodu"] = {
275369,
},
["Calamidade Cascateante"] = {
275372,
275376,
275378,
1261124,
1261125,
},
["Eco dos Elementais"] = {
275381,
462864,
},
["Elemental da Brasa"] = {
275385,
},
["Elemental da Fagulha"] = {
275386,
},
["Ping Night Elf Refugee RP (Tavern)"] = {
275392,
},
["Potencial Explosivo"] = {
275395,
275398,
388827,
1246030,
1246032,
},
["8.0 Raid World Boss Bonus Roll"] = {
275396,
275399,
275400,
275401,
275402,
275403,
275404,
275405,
},
["Abyss Aura"] = {
275397,
},
["8.0 Raid World Boss - Bonus Roll Prompt"] = {
275407,
275408,
275409,
275411,
275413,
275414,
275415,
275416,
},
["Ponto de Fulgor"] = {
275425,
275429,
387259,
387263,
428019,
431708,
},
["Carniçal Menor"] = {
275430,
1242998,
1254252,
1255830,
1277098,
1282535,
1294026,
1294029,
1294180,
},
["Chance de Bloqueio Aumentada"] = {
275434,
},
["Lança de Azerita"] = {
275435,
275447,
},
["Carry Drink Tray"] = {
275437,
275444,
278078,
281012,
},
["Mandíbulas Derretidas"] = {
275442,
419374,
},
["Capacetinho de Mergulho"] = {
275446,
},
["Uivo Vulcânico"] = {
275453,
275455,
275457,
},
["Evocar Elemental de Azerita"] = {
275454,
},
["Mortos Vorazes"] = {
275460,
275461,
},
["Bomba Profana"] = {
275462,
},
["Revelações Divinas"] = {
275463,
275466,
275468,
275469,
387808,
387810,
387812,
},
["Armadilha de Carnífera"] = {
275464,
275465,
},
["Evocar Carnífera"] = {
275467,
308209,
327207,
},
["Luz Interior"] = {
275477,
275481,
275483,
342809,
342813,
344009,
355897,
386553,
386556,
386568,
405757,
451894,
1261111,
1261113,
1261159,
1261160,
},
["Despencando"] = {
275479,
},
["Lanchonete da Floresta dos Trolls: Olhos de Máscara Zandalari"] = {
275482,
},
["Surpresa!"] = {
275486,
318791,
318859,
318873,
320566,
},
["Podridão de G'huun"] = {
275487,
},
["Fluxo Dilatante"] = {
275488,
275495,
275499,
275502,
},
["Revolta Azerítica"] = {
275491,
275493,
275494,
},
["Restabelecer Matriz de Energia"] = {
275492,
},
["Justiça Indomável"] = {
275496,
},
["Cosmetic - Water Splash on Landing Interrupt (Small)"] = {
275508,
},
["Precisão Orbital"] = {
275509,
275514,
275517,
},
["World PvP - New Bounty Horde Sound Only"] = {
275512,
},
["World PvP - New Bounty Alliance Sound Only"] = {
275513,
},
["Elemental do Pós-sangue"] = {
275515,
275516,
},
["Spawn Bwonsamdi"] = {
275522,
},
["Duto de Azerita"] = {
275523,
},
["Defeito no Armário"] = {
275524,
275565,
},
["Prova do Poder"] = {
275529,
275531,
275532,
275540,
385008,
385009,
385012,
385013,
},
["Restos de Fantasia"] = {
275530,
},
["Ping Night Elf Refugee RP (Auction House)"] = {
275535,
},
["Summon Gyrocopter Vehicle"] = {
275538,
},
["Profundezas das Sombras"] = {
275541,
275542,
275544,
},
["Calibrar Canal de Comunicação"] = {
275547,
},
["Confirmar Orientação do Instrumento"] = {
275548,
},
["Nadar com Vontade"] = {
275550,
},
["General Trigger 3 to Vehicle"] = {
275551,
},
["Chamado do Espírito"] = {
275555,
},
["Sussurros de G'huun"] = {
275556,
},
["Cena da Explosão de Vol'dun"] = {
275559,
},
["Adrenalina Fulgurante"] = {
275560,
},
["Pelagem Ígnea"] = {
275561,
275562,
},
["Mãos Dormentes"] = {
275566,
},
["Choque do Cristal Vinculador"] = {
275567,
},
["Cascudo"] = {
275573,
},
["Keeshan - Hold  Rifle"] = {
275575,
},
["Armado até os dentes"] = {
275576,
},
["Earth Visual 3"] = {
275578,
},
["Fire Visual Ogre 1"] = {
275579,
},
["Void FX"] = {
275580,
275586,
},
["Ping Umbric - Ready To Leave"] = {
275582,
},
["Projétil de Sapo"] = {
275585,
},
["Entrar no Caos"] = {
275587,
280944,
},
["Teleporte para Redenção do Vento"] = {
275590,
},
["Cosmetic - Ready Rifle Upper (Breakable)"] = {
275595,
},
["\"Ascendido\""] = {
275598,
},
["Evocar Gébis Torcepino"] = {
275599,
},
["Trigger Whale Shark Attack"] = {
275600,
},
["Kill Credit: Kua'fon"] = {
275601,
},
["Litania Piedosa"] = {
275602,
391209,
},
["Deadliest Cache: Desummon Sinker"] = {
275603,
},
["Terror Pleno"] = {
275607,
390919,
},
["Pastar"] = {
275610,
},
["Fumaça de Azerita"] = {
275613,
275614,
275616,
},
["Jogar Bolha"] = {
275615,
},
["Troll Forest Cafe: Lightning & Thunder"] = {
275618,
},
["Deadliest Cache: Summon Finale"] = {
275622,
},
["Serpente Sanguínea de Nazjatar"] = {
275623,
},
["Cena do Retorno de Gusberto"] = {
275625,
},
["Fôlego do Santuário"] = {
275630,
275633,
275640,
275646,
275660,
275661,
275662,
275666,
},
["Golpes Pulverizadores"] = {
275632,
275670,
275672,
275689,
387951,
387952,
387953,
387954,
387996,
},
["_JKL - Scaling Test"] = {
275635,
},
["Calcinante de Pés"] = {
275636,
275638,
275639,
275644,
275650,
275653,
},
["Arremessar Folhas"] = {
275641,
},
["Jogar Bola de Fogo"] = {
275649,
},
["Cosmetic - Stand and Drink Breakable (Tankard)"] = {
275652,
},
["Arremesso Gélido"] = {
275659,
},
["Arremesso Rochoso"] = {
275665,
432121,
432122,
},
["Rugido Tremendo"] = {
275671,
},
["Expulsão Gélida"] = {
275675,
304213,
371979,
},
["Lever Test"] = {
275676,
},
["Inferno de Azerita"] = {
275678,
},
["Baú Roubado"] = {
275679,
},
["Fúria Descontrolada"] = {
275681,
},
["Ping Night Elf Refugee RP (Landscaper Ed)"] = {
275683,
},
["Coice do Bode"] = {
275688,
},
["Sonhos Enlouquecedores"] = {
275690,
275717,
275718,
},
["Evocar Táxi de Ventocárdio"] = {
275691,
278168,
},
["Evocar Filinto Belvento"] = {
275695,
283812,
283813,
430243,
430244,
},
["Pensamentos Subversivos"] = {
275700,
},
["Cultivar Abóbora"] = {
275711,
275714,
275715,
},
["Arco de Fogo"] = {
275719,
},
["Ativar Teleportador"] = {
275721,
},
["Sussurros dos Malditos"] = {
275722,
275725,
275726,
},
["Play Scene: Arrival at Daelin's Gate"] = {
275723,
275728,
},
["Deadliest Cache: Desummon Finale"] = {
275730,
},
["Propulsores Fogueteiros NX-01"] = {
275731,
},
["Segurar Abóbora"] = {
275732,
},
["Cosmetic - House Smoke"] = {
275734,
},
["Facing Channel"] = {
275736,
},
["Evocar Ventocárdio"] = {
275741,
},
["Borrifo Venenoso"] = {
275743,
276219,
434133,
434135,
434137,
461630,
1288228,
1288231,
1288236,
},
["Sibila"] = {
275745,
},
["Alfanje"] = {
275746,
},
["Presa Paralisante"] = {
275748,
},
["Conferir se Missão de Ingrid foi Cumprida"] = {
275751,
},
["Test Dummy Aura - BJI"] = {
275754,
},
["Óculo de Revelação Portátil"] = {
275755,
},
["Rocket Boots: Smoke & Ground Effect"] = {
275763,
},
["Enxame Espocante"] = {
275772,
},
["Espinheiras Comichosas"] = {
275776,
},
["Sethrak Missiles (Spiral Vortex - FINAL EXPLOSION)"] = {
275780,
},
["Bombas Grandes"] = {
275786,
275799,
275800,
275803,
},
["Ping Night Elf Refugee RP (Farmer Wollerton)"] = {
275787,
},
["Boon of Gonk: Hearbeat Ping"] = {
275788,
},
["Mojo de Krag'wa"] = {
275790,
},
["Cancel Krag'wa Mojo"] = {
275791,
},
["Golpe Imolador"] = {
275793,
},
["Aura Derretida"] = {
275797,
275798,
345521,
345522,
},
["Teleporte: Fortaleza Proudmore"] = {
275801,
},
["Bomba Grande"] = {
275805,
},
["Grito Encorajador"] = {
275826,
},
["Propulsores Fogueteiros NX-02"] = {
275827,
},
["Cosmetic - Smoking Feet"] = {
275830,
},
["Mortar Protection Aura"] = {
275831,
275856,
},
["Ping Questgivers"] = {
275833,
},
["Camada de Veneno Lancinante"] = {
275835,
},
["Pterrordax Cobaltino"] = {
275837,
},
["Espreitador do Pântano Capturado"] = {
275838,
},
["Medidor de Corrupção"] = {
275839,
},
["Raspadunas Voldunai"] = {
275840,
},
["Enxameador Sanguíneo da Expedição"] = {
275841,
},
["Cosmetic - SitHigh and Cheer/Applaud/Shout Breakable"] = {
275842,
},
["Choque da Fúria das Marés"] = {
275843,
},
["Cosmetic - SitHigh and Cheer/Applaud/Shout Effect"] = {
275845,
},
["Summon Spirit Vehicle"] = {
275851,
},
["Morteiro de Ar'gorok"] = {
275852,
275870,
},
["Ventos de Pa'kul"] = {
275857,
286408,
},
["Grifo Capelo Crepuscular"] = {
275859,
},
["Revestimento Reforçado"] = {
275860,
275864,
275867,
1220894,
},
["Vigia Litorâneo de Trovamare"] = {
275866,
},
["Batedor Marítimo de Proudmore"] = {
275868,
},
["Energy Bar Cosmetics"] = {
275872,
},
["Pele de Raio"] = {
275874,
},
["Botas-foguete: Foguetes de Cido"] = {
275875,
},
["Dispositivo Desconhecido"] = {
275876,
},
["Zandalari Mask 01"] = {
275878,
},
["Sit + Hold Sign"] = {
275879,
},
["Vento Cortante"] = {
275880,
321344,
328540,
},
["Limpa-ruas Gigantesco"] = {
275884,
275885,
},
["Ping Flynn, Reached Chest"] = {
275890,
},
["Rendição de Duelo"] = {
275891,
},
["Pronto para Estourar"] = {
275892,
275893,
275894,
},
["Dilaceração de Kimbul"] = {
275895,
},
["Lâmina nas Sombras"] = {
275896,
279752,
279754,
},
["Pele de Centelhas"] = {
275900,
},
["Vigor dos Enormes"] = {
275901,
},
["Simão Confrontado"] = {
275902,
},
["Focinho de Porco"] = {
275903,
},
["Cadáver Encontrado"] = {
275904,
},
["Garras Pervertidas"] = {
275906,
275908,
275909,
},
["Ping Flynn, Take Chest"] = {
275910,
},
["Trufa Turbinada"] = {
275911,
},
["Ping Undead Refugee RP"] = {
275912,
},
["Salvaguardas de Reinicialização"] = {
275913,
},
["Restaurar Módulo de Recriação"] = {
275914,
},
["Esquema com Bwonsamdi"] = {
275915,
275916,
},
["Uivo Ecoante"] = {
275917,
275918,
403319,
410247,
},
["Door Click Prevention"] = {
275920,
},
["Água Sufocante"] = {
275922,
},
["Borrifo Gélido"] = {
275923,
},
["Abraço dos Decaídos"] = {
275924,
275926,
},
["Redemoinho Serrilhado"] = {
275927,
275993,
},
["Decomposição Lancinante"] = {
275929,
275930,
275931,
},
["Poder Fervente"] = {
275934,
275935,
275936,
},
["Bile Derretida"] = {
275940,
},
["Do Porto do Saque à Nau Capitânia"] = {
275954,
},
["Do Porto do Saque ao Navio"] = {
275955,
},
["Da Nau Capitânia ao Porto do Saque"] = {
275956,
},
["Do Navio ao Porto do Saque"] = {
275957,
},
["Do Navio à Nau Capitânia"] = {
275958,
},
["Da Nau Capitânia ao Navio"] = {
275959,
},
["Cuspe Ósseo"] = {
275960,
},
["Spawn Scaling"] = {
275961,
},
["Cuspe Terrano"] = {
275962,
},
["Armor Visual - Raider - Rank 1"] = {
275963,
},
["Armor Visual - Raider - Rank 2"] = {
275964,
},
["Armor Visual - Raider - Rank 3"] = {
275965,
},
["Arroto Defumado"] = {
275967,
},
["Rastro de Vapor"] = {
275971,
},
["Picos Brumosos"] = {
275975,
276025,
280386,
388682,
},
["Evocar Murloc Morto"] = {
275977,
},
["Fumaça Nóxia"] = {
275982,
275985,
},
["Auto-Complete"] = {
275988,
278037,
},
["Exaustão Conflagrante"] = {
275990,
},
["Catalisador Torrencial"] = {
275992,
275994,
275999,
},
["Nova Crepuscular"] = {
275997,
},
["Nature Visual 3 - Grow Flowers Nearby"] = {
276001,
},
["Nature Visual 3 - Target"] = {
276002,
},
["Raio Abissal"] = {
276003,
},
["Nature Visual 4 - Flower Footsteps"] = {
276004,
},
["Nature Visual 5 - Petals"] = {
276005,
},
["Escoriar"] = {
276007,
276027,
330399,
453580,
},
["Gêiser Vaporífero"] = {
276008,
276011,
276015,
276019,
},
["Salva Devastadora"] = {
276010,
276016,
276017,
276035,
},
["Minion of Zul Autoattack Override"] = {
276013,
276032,
},
["Projétil de Lula"] = {
276018,
},
["Mandíbulas de Ferro"] = {
276021,
276026,
410973,
410978,
410980,
410981,
},
["Emissário da Destruição"] = {
276023,
},
["Trufa Violeta"] = {
276024,
},
["Templar's Verdict - DO NOT USE"] = {
276033,
},
["Golpes Violentos"] = {
276036,
283900,
283901,
395841,
395842,
1315567,
1315568,
},
["Estrondo Esquelético"] = {
276037,
276038,
},
["Trufa Deliciosa"] = {
276041,
},
["Evocar Rasga-mares"] = {
276045,
},
["Debater-se"] = {
276046,
276053,
276055,
289539,
},
["Tempestade Sagrada"] = {
276050,
276060,
1316505,
1316506,
1316507,
1316510,
1316512,
1316816,
},
["Marca do Golfinho"] = {
276058,
},
["Glifo do Golfinho"] = {
276059,
},
["Criar Crânio"] = {
276065,
334787,
},
["Crânio de Troll"] = {
276066,
276089,
},
["Nature Visual 6 - Nature Missiles"] = {
276069,
},
["Nature Visual 6 - Target"] = {
276070,
},
["Crânio na Boca"] = {
276071,
334812,
344717,
},
["Fio Envenenado"] = {
276072,
276076,
276083,
},
["Evocar Crânio de Troll"] = {
276074,
},
["Evocar Pterrordax Juvenil"] = {
276078,
},
["Alcance da Morte"] = {
276079,
},
["Perfuração"] = {
276081,
276082,
1213270,
},
["Arcane Visual - Moonkin"] = {
276085,
276086,
276101,
},
["Marca do Planáguas"] = {
276087,
},
["Glifo do Planáguas"] = {
276088,
},
["Pedra Hidroscópica"] = {
276090,
276168,
276169,
276170,
281396,
281398,
},
["Armadilha Entrópica"] = {
276095,
276097,
},
["Adagas Talhantes"] = {
276099,
},
["Will of the Corruptor Cosmetic"] = {
276115,
},
["Convocar Tempestade"] = {
276118,
277630,
},
["O Verdadeiro Líder de Zandalar"] = {
276119,
},
["Marca do Voador Humilde"] = {
276120,
},
["Glifo do Voador Humilde"] = {
276121,
281323,
},
["Ás de Rajadas"] = {
276124,
},
["Dois de Rajadas"] = {
276125,
},
["Três de Rajadas"] = {
276126,
},
["Quatro de Rajadas"] = {
276127,
},
["Cinco de Rajadas"] = {
276128,
},
["Seis de Rajadas"] = {
276129,
},
["Sete de Rajadas"] = {
276130,
},
["Oito de Rajadas"] = {
276131,
},
["Rajada Sufocante"] = {
276132,
},
["Ping Taelia for Ride"] = {
276133,
},
["Area Trigger Suppression"] = {
276134,
},
["Ás de Marés"] = {
276136,
},
["Dois de Marés"] = {
276137,
},
["Três de Marés"] = {
276138,
},
["Quatro de Marés"] = {
276139,
},
["Cinco de Marés"] = {
276140,
},
["Seis de Marés"] = {
276141,
},
["Sete de Marés"] = {
276142,
},
["Oito de Marés"] = {
276143,
},
["Rejuvenating Tides (KILL THIS DNT)"] = {
276145,
},
["Marés Rejuvenescedoras"] = {
276146,
},
["Armado e Pronto"] = {
276149,
},
["Sol da Aurora"] = {
276152,
276153,
276154,
},
["Casca Escarpada"] = {
276155,
276156,
276157,
},
["Goggle Cosmetic"] = {
276158,
},
["Distance Triggers"] = {
276171,
},
["Carrying Rug"] = {
276172,
},
["Fique Longe"] = {
276173,
276174,
296988,
296992,
334819,
334820,
},
["Pegar Crânio"] = {
276175,
334821,
},
["Aplicar Equipamento"] = {
276177,
276178,
276179,
276180,
276181,
276182,
276183,
276184,
276185,
276186,
276228,
276230,
285840,
},
["Ás de Profundezas"] = {
276187,
},
["Dois de Profundezas"] = {
276188,
},
["Três de Profundezas"] = {
276189,
},
["Quatro de Profundezas"] = {
276190,
},
["Cinco de Profundezas"] = {
276191,
},
["Seis de Profundezas"] = {
276192,
},
["Sete de Profundezas"] = {
276193,
},
["Oito de Profundezas"] = {
276194,
},
["Vai Logo, Loh!"] = {
276195,
},
["Queda das Profundezas"] = {
276196,
276199,
},
["Oferecer Sorvete"] = {
276201,
},
["Jogar Repolho"] = {
276203,
277335,
331465,
331472,
429919,
},
["Ás de Bloqueios"] = {
276204,
},
["Dois de Bloqueios"] = {
276205,
},
["Três de Bloqueios"] = {
276206,
},
["Quatro de Bloqueios"] = {
276207,
},
["Cinco de Bloqueios"] = {
276208,
},
["Seis de Bloqueios"] = {
276209,
},
["Sete de Bloqueios"] = {
276210,
},
["Oito de Bloqueios"] = {
276211,
},
["Evocar B.O.O.M.B.A."] = {
276212,
},
["Montar em Celerasa"] = {
276220,
276221,
276700,
276761,
276906,
276909,
},
["Ride Swiftwing (DNT)"] = {
276222,
281079,
},
["Micromísseis"] = {
276229,
276231,
276234,
1214800,
},
["Barco da Horda"] = {
276232,
},
["Não Consegue Ver Kelsey"] = {
276235,
},
["Não Consegue Ver Keeshan"] = {
276236,
},
["Carne de Marisco do Rio"] = {
276237,
},
["Cancel Can't See Kelsey"] = {
276238,
},
["Cancel Can't See Keeshan"] = {
276239,
},
["Rowing (Right, Undead Male)"] = {
276241,
},
["Rowing (Left, Undead Male)"] = {
276242,
},
["Env"] = {
276245,
},
["Event"] = {
276251,
298250,
},
["TESTING"] = {
276253,
},
["Cannon Shot - Aura"] = {
276254,
},
["Bolsa de Pelego da Tempestade"] = {
276256,
},
["Zoando"] = {
276257,
},
["Feixe de Tentáculo de Lula"] = {
276261,
},
["Poção da Restauração"] = {
276263,
},
["Espirro de Lula"] = {
276264,
},
["Squid Pull Complete"] = {
276267,
},
["Golpe Ondeante"] = {
276268,
312884,
},
["Death Cosmetic"] = {
276274,
},
["Search offices credit"] = {
276275,
},
["Descarga Parasítica"] = {
276276,
},
["Ping Flynn, Show Contract"] = {
276279,
276295,
276296,
},
["Crescimento de Parasita"] = {
276281,
},
["Furacão Cortante"] = {
276282,
276286,
},
["Batida Giratória"] = {
276292,
},
["Ler Contrato"] = {
276293,
276298,
},
["Estouro Inchado"] = {
276299,
},
["Resgate de Lula"] = {
276300,
},
["Está Pensando em Quê?"] = {
276303,
276304,
},
["Lendo Detalhes do Contrato"] = {
276305,
},
["Folheando Contrato"] = {
276306,
},
["Lendo os Destaques"] = {
276307,
},
["Ping Flynn, 03 Accepted"] = {
276310,
},
["Teleport to Jaina (Self)"] = {
276311,
294917,
},
["Carry Treasure Chest (TreasureChest01HD)"] = {
276320,
},
["Botas de Salto de Kelsey"] = {
276421,
},
["Colocar Documentos Falsos"] = {
276423,
},
["Sede Devoradora"] = {
276424,
401443,
},
["Ping Nightborne"] = {
276430,
},
["Carne em Decomposição"] = {
276432,
276434,
319831,
319998,
1261396,
},
["Despawn Loh"] = {
276437,
},
["Resíduo Abissal"] = {
276440,
},
["Botas de Caminhada sobre Água de Kelsey"] = {
276442,
},
["Ilhas do 8.0 - Recrutador - Reimão - Panaceia Volátil"] = {
276443,
},
["8.0 Islands - Questgiver - Royston - Key"] = {
276444,
},
["8.0 Islands - Questgiver - Royston - Pickaxe"] = {
276445,
},
["Ilhas do 8.0 - Recrutador - Reimão - Faca"] = {
276446,
},
["8.0 Islands - Questgiver - Royston - Runestone"] = {
276447,
},
["8.0 Islands - Questgiver - Royston - Shovel"] = {
276448,
},
["8.0 Islands - Questgiver - Royston - Torch"] = {
276449,
},
["Ilhas do 8.0 - Recrutador - Aerin - Panaceia Volátil"] = {
276450,
},
["8.0 Islands - Questgiver - Aerin - Generic Aid"] = {
276451,
},
["8.0 Islands - Questgiver - Aerin - Key"] = {
276452,
},
["8.0 Islands - Questgiver - Aerin - Pickaxe"] = {
276453,
},
["Ilhas do 8.0 - Recrutador - Aerin - Faca"] = {
276454,
},
["8.0 Islands - Questgiver - Aerin - Runestone"] = {
276455,
},
["8.0 Islands - Questgiver - Aerin - Shovel"] = {
276456,
},
["8.0 Islands - Questgiver - Aerin - Torch"] = {
276457,
},
["Ilhas do 8.0 - Recrutador - Arwan - Panaceia Volátil"] = {
276458,
},
["8.0 Islands - Questgiver - Arwan - Generic Aid"] = {
276459,
},
["8.0 Islands - Questgiver - Arwan - Key"] = {
276460,
},
["8.0 Islands - Questgiver - Arwan - Pickaxe"] = {
276461,
},
["Ilhas do 8.0 - Recrutador - Arwan - Faca"] = {
276462,
},
["8.0 Islands - Questgiver - Arwan - Runestone"] = {
276463,
},
["8.0 Islands - Questgiver - Arwan - Shovel"] = {
276464,
},
["8.0 Islands - Questgiver - Arwan - Torch"] = {
276465,
},
["Ilhas do 8.0 - Recrutador - Brunoldo - Panaceia Volátil"] = {
276466,
},
["8.0 Islands - Questgiver - Brunold - Generic Aid"] = {
276467,
},
["8.0 Islands - Questgiver - Brunold - Key"] = {
276468,
},
["8.0 Islands - Questgiver - Brunold - Pickaxe"] = {
276469,
},
["Ilhas do 8.0 - Recrutador - Brunoldo - Faca"] = {
276470,
},
["8.0 Islands - Questgiver - Brunold - Runestone"] = {
276471,
},
["8.0 Islands - Questgiver - Brunold - Shovel"] = {
276472,
},
["8.0 Islands - Questgiver - Brunold - Torch"] = {
276473,
},
["Ilhas do 8.0 - Recrutador - Gluglo - Panaceia Volátil"] = {
276474,
},
["8.0 Islands - Questgiver - Burgle - Generic Aid"] = {
276475,
},
["8.0 Islands - Questgiver - Burgle - Key"] = {
276476,
},
["8.0 Islands - Questgiver - Burgle - Pickaxe"] = {
276477,
},
["Ilhas do 8.0 - Recrutador - Gluglo - Faca"] = {
276478,
},
["8.0 Islands - Questgiver - Burgle - Runestone"] = {
276479,
},
["8.0 Islands - Questgiver - Burgle - Shovel"] = {
276480,
},
["8.0 Islands - Questgiver - Burgle - Torch"] = {
276481,
},
["Ilhas do 8.0 - Recrutador - Deshi - Panaceia Volátil"] = {
276482,
},
["8.0 Islands - Questgiver - Deshi - Generic Aid"] = {
276483,
},
["8.0 Islands - Questgiver - Deshi - Key"] = {
276484,
},
["8.0 Islands - Questgiver - Deshi - Pickaxe"] = {
276485,
},
["Ilhas do 8.0 - Recrutador - Deshi - Faca"] = {
276486,
},
["8.0 Islands - Questgiver - Deshi - Runestone"] = {
276487,
},
["8.0 Islands - Questgiver - Deshi - Shovel"] = {
276488,
},
["8.0 Islands - Questgiver - Deshi - Torch"] = {
276489,
},
["Ilhas do 8.0 - Recrutador - Pisca-pisca - Panaceia Volátil"] = {
276490,
},
["8.0 Islands - Questgiver - Flickerwick - Generic Aid"] = {
276491,
},
["8.0 Islands - Questgiver - Flickerwick - Key"] = {
276492,
},
["8.0 Islands - Questgiver - Flickerwick - Pickaxe"] = {
276493,
},
["Ilhas do 8.0 - Recrutador - Pisca-pisca - Faca"] = {
276494,
},
["8.0 Islands - Questgiver - Flickerwick - Runestone"] = {
276495,
},
["8.0 Islands - Questgiver - Flickerwick - Shovel"] = {
276496,
},
["8.0 Islands - Questgiver - Flickerwick - Torch"] = {
276497,
},
["Ilhas do 8.0 - Recrutador - Franquinho - Panaceia Volátil"] = {
276498,
},
["8.0 Islands - Questgiver - Frankie - Generic Aid"] = {
276499,
},
["8.0 Islands - Questgiver - Frankie - Key"] = {
276500,
},
["8.0 Islands - Questgiver - Frankie - Pickaxe"] = {
276501,
},
["Ilhas do 8.0 - Recrutador - Franquinho - Faca"] = {
276502,
},
["8.0 Islands - Questgiver - Frankie - Runestone"] = {
276503,
},
["8.0 Islands - Questgiver - Frankie - Shovel"] = {
276504,
},
["8.0 Islands - Questgiver - Frankie - Torch"] = {
276505,
},
["Ilhas do 8.0 - Recrutador - Gimzi - Panaceia Volátil"] = {
276506,
},
["8.0 Islands - Questgiver - Gimzy - Generic Aid"] = {
276507,
},
["8.0 Islands - Questgiver - Gimzy - Key"] = {
276508,
},
["8.0 Islands - Questgiver - Gimzy - Pickaxe"] = {
276509,
},
["Ilhas do 8.0 - Recrutador - Gimzi - Faca"] = {
276510,
},
["8.0 Islands - Questgiver - Gimzy - Runestone"] = {
276511,
},
["8.0 Islands - Questgiver - Gimzy - Shovel"] = {
276512,
},
["8.0 Islands - Questgiver - Gimzy - Torch"] = {
276513,
},
["Ilhas do 8.0 - Recrutador - Gregg - Panaceia Volátil"] = {
276514,
},
["8.0 Islands - Questgiver - Gregg - Generic Aid"] = {
276515,
},
["8.0 Islands - Questgiver - Gregg - Key"] = {
276516,
},
["8.0 Islands - Questgiver - Gregg - Pickaxe"] = {
276517,
},
["Ilhas do 8.0 - Recrutador - Gregg - Faca"] = {
276518,
},
["8.0 Islands - Questgiver - Gregg - Runestone"] = {
276519,
},
["8.0 Islands - Questgiver - Gregg - Shovel"] = {
276520,
},
["8.0 Islands - Questgiver - Gregg - Torch"] = {
276521,
},
["Pre-Bridge Visual"] = {
276522,
},
["Ilhas do 8.0 - Recrutador - Grudinho - Panaceia Volátil"] = {
276523,
},
["8.0 Islands - Questgiver - Grubby - Generic Aid"] = {
276524,
},
["8.0 Islands - Questgiver - Grubby - Key"] = {
276525,
},
["8.0 Islands - Questgiver - Grubby - Pickaxe"] = {
276526,
},
["Ilhas do 8.0 - Recrutador - Grudinho - Faca"] = {
276527,
},
["8.0 Islands - Questgiver - Grubby - Runestone"] = {
276528,
},
["8.0 Islands - Questgiver - Grubby - Shovel"] = {
276529,
},
["8.0 Islands - Questgiver - Grubby - Torch"] = {
276530,
},
["Ilhas do 8.0 - Recrutador - Karyna - Panaceia Volátil"] = {
276531,
},
["8.0 Islands - Questgiver - Karyn - Generic Aid"] = {
276532,
},
["8.0 Islands - Questgiver - Karyn - Key"] = {
276533,
},
["8.0 Islands - Questgiver - Karyn - Pickaxe"] = {
276534,
},
["Ilhas do 8.0 - Recrutador - Karyna - Faca"] = {
276535,
},
["8.0 Islands - Questgiver - Karyn - Runestone"] = {
276536,
},
["8.0 Islands - Questgiver - Karyn - Shovel"] = {
276537,
},
["8.0 Islands - Questgiver - Karyn - Torch"] = {
276538,
},
["Ilhas do 8.0 - Recrutador - Pata Longa - Panaceia Volátil"] = {
276541,
},
["8.0 Islands - Questgiver - Longpaws - Generic Aid"] = {
276542,
},
["8.0 Islands - Questgiver - Longpaws - Key"] = {
276543,
},
["8.0 Islands - Questgiver - Longpaws - Pickaxe"] = {
276544,
},
["Ilhas do 8.0 - Recrutador - Pata Longa - Faca"] = {
276545,
},
["8.0 Islands - Questgiver - Longpaws - Runestone"] = {
276546,
},
["8.0 Islands - Questgiver - Longpaws - Shovel"] = {
276547,
},
["8.0 Islands - Questgiver - Longpaws - Torch"] = {
276548,
},
["Ilhas do 8.0 - Recrutador - Manape - Panaceia Volátil"] = {
276549,
},
["8.0 Islands - Questgiver - Manape - Generic Aid"] = {
276550,
},
["8.0 Islands - Questgiver - Manape - Key"] = {
276551,
},
["8.0 Islands - Questgiver - Manape - Pickaxe"] = {
276552,
},
["Ilhas do 8.0 - Recrutador - Manape - Faca"] = {
276553,
},
["8.0 Islands - Questgiver - Manape - Runestone"] = {
276554,
},
["8.0 Islands - Questgiver - Manape - Shovel"] = {
276555,
},
["8.0 Islands - Questgiver - Manape - Torch"] = {
276556,
},
["Ilhas do 8.0 - Recrutador - Nizhoni - Panaceia Volátil"] = {
276557,
},
["8.0 Islands - Questgiver - Nizhoni - Generic Aid"] = {
276558,
},
["8.0 Islands - Questgiver - Nizhoni - Key"] = {
276559,
},
["8.0 Islands - Questgiver - Nizhoni - Pickaxe"] = {
276560,
},
["Ilhas do 8.0 - Recrutador - Nizhoni - Faca"] = {
276561,
},
["8.0 Islands - Questgiver - Nizhoni - Runestone"] = {
276562,
},
["8.0 Islands - Questgiver - Nizhoni - Shovel"] = {
276563,
},
["8.0 Islands - Questgiver - Nizhoni - Torch"] = {
276564,
},
["Ilhas do 8.0 - Recrutador - Velho Li - Panaceia Volátil"] = {
276565,
},
["8.0 Islands - Questgiver - Old Li - Generic Aid"] = {
276566,
},
["8.0 Islands - Questgiver - Old Li - Key"] = {
276567,
},
["8.0 Islands - Questgiver - Old Li - Pickaxe"] = {
276570,
},
["Ilhas do 8.0 - Recrutador - Velho Li - Faca"] = {
276571,
},
["8.0 Islands - Questgiver - Old Li - Runestone"] = {
276572,
},
["8.0 Islands - Questgiver - Old Li - Shovel"] = {
276573,
},
["8.0 Islands - Questgiver - Old Li - Torch"] = {
276574,
},
["Ilhas do 8.0 - Recrutador - Conchinha - Panaceia Volátil"] = {
276575,
},
["8.0 Islands - Questgiver - Spooner - Generic Aid"] = {
276576,
},
["8.0 Islands - Questgiver - Spooner - Key"] = {
276577,
},
["8.0 Islands - Questgiver - Spooner - Pickaxe"] = {
276578,
},
["Ilhas do 8.0 - Recrutador - Conchinha - Faca"] = {
276579,
},
["8.0 Islands - Questgiver - Spooner - Runestone"] = {
276580,
},
["8.0 Islands - Questgiver - Spooner - Shovel"] = {
276581,
},
["8.0 Islands - Questgiver - Spooner - Torch"] = {
276582,
},
["Ilhas do 8.0 - Recrutador - Silvestre - Panaceia Volátil"] = {
276583,
},
["Demolir Barreira"] = {
276769,
},
["8.0 Islands - Questgiver - Sylvester - Generic Aid"] = {
276584,
},
["8.0 Islands - Questgiver - Sylvester - Key"] = {
276585,
},
["8.0 Islands - Questgiver - Sylvester - Pickaxe"] = {
276586,
},
["Ilhas do 8.0 - Recrutador - Silvestre - Faca"] = {
276587,
},
["8.0 Islands - Questgiver - Sylvester - Runestone"] = {
276588,
},
["8.0 Islands - Questgiver - Sylvester - Shovel"] = {
276589,
},
["8.0 Islands - Questgiver - Sylvester - Torch"] = {
276590,
},
["Ilhas do 8.0 - Recrutador - Taz'anga - Panaceia Volátil"] = {
276591,
},
["8.0 Islands - Questgiver - Taz'anga - Generic Aid"] = {
276592,
},
["8.0 Islands - Questgiver - Taz'anga - Key"] = {
276593,
},
["8.0 Islands - Questgiver - Taz'anga - Pickaxe"] = {
276594,
},
["Ilhas do 8.0 - Recrutador - Taz'anga - Faca"] = {
276595,
},
["8.0 Islands - Questgiver - Taz'anga - Runestone"] = {
276596,
},
["8.0 Islands - Questgiver - Taz'anga - Shovel"] = {
276597,
},
["8.0 Islands - Questgiver - Taz'anga - Torch"] = {
276598,
},
["Ilhas do 8.0 - Recrutador - Latinha - Panaceia Volátil"] = {
276599,
},
["8.0 Islands - Questgiver - Tinny - Generic Aid"] = {
276600,
},
["8.0 Islands - Questgiver - Tinny - Key"] = {
276601,
},
["8.0 Islands - Questgiver - Tinny - Pickaxe"] = {
276602,
},
["Ilhas do 8.0 - Recrutador - Latinha - Faca"] = {
276603,
},
["8.0 Islands - Questgiver - Tinny - Runestone"] = {
276604,
},
["8.0 Islands - Questgiver - Tinny - Shovel"] = {
276605,
},
["8.0 Islands - Questgiver - Tinny - Torch"] = {
276606,
},
["Ilhas do 8.0 - Recrutador - Apupo - Panaceia Volátil"] = {
276607,
},
["8.0 Islands - Questgiver - Tweets - Generic Aid"] = {
276608,
},
["8.0 Islands - Questgiver - Tweets - Key"] = {
276609,
},
["8.0 Islands - Questgiver - Tweets - Pickaxe"] = {
276610,
},
["Ilhas do 8.0 - Recrutador - Apupo - Faca"] = {
276611,
},
["8.0 Islands - Questgiver - Tweets - Runestone"] = {
276612,
},
["8.0 Islands - Questgiver - Tweets - Shovel"] = {
276613,
},
["8.0 Islands - Questgiver - Tweets - Torch"] = {
276614,
},
["Ilhas do 8.0 - Recrutador - Duas-meias - Panaceia Volátil"] = {
276615,
},
["8.0 Islands - Questgiver - Two-Socks - Generic Aid"] = {
276616,
},
["8.0 Islands - Questgiver - Two-Socks - Key"] = {
276617,
},
["8.0 Islands - Questgiver - Two-Socks - Pickaxe"] = {
276618,
},
["Ilhas do 8.0 - Recrutador - Duas-meias - Faca"] = {
276619,
},
["8.0 Islands - Questgiver - Two-Socks - Runestone"] = {
276620,
},
["Ilhas do 8.0 - Recrutador - Valero - Panaceia Volátil"] = {
276623,
},
["8.0 Islands - Questgiver - Valero - Generic Aid"] = {
276624,
},
["8.0 Islands - Questgiver - Valero - Key"] = {
276625,
},
["8.0 Islands - Questgiver - Valero - Pickaxe"] = {
276626,
},
["Ilhas do 8.0 - Recrutador - Valero - Faca"] = {
276627,
},
["8.0 Islands - Questgiver - Valero - Runestone"] = {
276628,
},
["8.0 Islands - Questgiver - Valero - Shovel"] = {
276629,
},
["8.0 Islands - Questgiver - Valero - Torch"] = {
276630,
},
["Ilhas do 8.0 - Recrutador - Vizio - Panaceia Volátil"] = {
276631,
},
["8.0 Islands - Questgiver - Vizio - Generic Aid"] = {
276632,
},
["8.0 Islands - Questgiver - Vizio - Key"] = {
276633,
},
["8.0 Islands - Questgiver - Vizio - Pickaxe"] = {
276634,
},
["Ilhas do 8.0 - Recrutador - Vizio - Faca"] = {
276635,
},
["8.0 Islands - Questgiver - Vizio - Runestone"] = {
276636,
},
["8.0 Islands - Questgiver - Vizio - Shovel"] = {
276637,
},
["8.0 Islands - Questgiver - Vizio - Torch"] = {
276638,
},
["Alliance Intro Convo"] = {
276639,
},
["Ilhas do 8.0 - Recrutador - Yuke - Panaceia Volátil"] = {
276640,
},
["8.0 Islands - Questgiver - Yuke - Generic Aid"] = {
276641,
},
["8.0 Islands - Questgiver - Yuke - Key"] = {
276642,
},
["8.0 Islands - Questgiver - Yuke - Pickaxe"] = {
276643,
},
["Ilhas do 8.0 - Recrutador - Yuke - Faca"] = {
276644,
},
["8.0 Islands - Questgiver - Yuke - Runestone"] = {
276645,
},
["8.0 Islands - Questgiver - Yuke - Shovel"] = {
276646,
},
["8.0 Islands - Questgiver - Yuke - Torch"] = {
276647,
},
["Test Override"] = {
276649,
},
["Alliance Boss 01 Defeated Convo"] = {
276650,
},
["Alliance Boss 02 Approach Convo"] = {
276651,
},
["Alliance Boss 02 Defeated Convo"] = {
276652,
},
["Remover Resíduo Abissal"] = {
276654,
},
["Vínculos de Sangue"] = {
276655,
276667,
277162,
},
["Alliance Boss 03 Approach Convo"] = {
276656,
},
["Bombardeio de Stromgarde"] = {
276658,
276715,
276718,
},
["Recomposição Sanguínea"] = {
276659,
},
["Alliance Boss 03 Defeated Convo"] = {
276660,
281342,
281353,
},
["Alliance Boss 04 Approach Convo"] = {
276665,
},
["Alliance Boss 04 Defeated Convo 01"] = {
276666,
},
["Sombra Desenfreada"] = {
276672,
332668,
332936,
341590,
},
["Tem Torrente de Tempestade"] = {
276673,
281450,
281454,
},
["Provocar Tempestade"] = {
276674,
},
["Lula em Mim Explode"] = {
276678,
},
["Dissipar Furtividade"] = {
276679,
},
["8.0 Missions - Troop Unlock - Destroy item Creator - Alliance"] = {
276681,
},
["8.0 Missions - Troop Unlock - Destroy item Creator - Horde"] = {
276682,
},
["A Glaive Ensanguentada de Vol'jin"] = {
276686,
},
["Purificar Cidadãos do Refúgio Outonal"] = {
276687,
},
["Criando Fissura do Caos"] = {
276689,
},
["Cura de Ajoelhar e Regar"] = {
276690,
},
["Rugido de Gelar a Espinha"] = {
276691,
},
["Clareando as ideias"] = {
276693,
},
["Limites"] = {
276697,
},
["Risadas de Pa'kul"] = {
276703,
},
["Pontos de Controle"] = {
276705,
},
["Ping Dark Iron"] = {
276708,
},
["Checkpoint"] = {
276709,
328615,
377625,
377626,
},
["Celebrar"] = {
276711,
423788,
423790,
},
["Cosmetic - Alpha State 15% With Stealth"] = {
276713,
279802,
1282379,
},
["Swiftwing - Exit Vehicle"] = {
276714,
},
["No Phase"] = {
276723,
},
["Inerte"] = {
276725,
314838,
319522,
398267,
401329,
404657,
},
["Horde Intro Convo"] = {
276730,
},
["Horde Boss 01 Approach Convo"] = {
276731,
},
["Horde Boss 01 Defeated Convo"] = {
276732,
},
["Horde Boss 02 Approach Convo"] = {
276733,
},
["Horde Boss 02 Defeated Convo"] = {
276734,
},
["Horde Boss 03 Approach Convo"] = {
276736,
},
["Horde Boss 03 Defeated Convo"] = {
276737,
},
["Horde Boss 04 Approach Convo"] = {
276738,
},
["Horde Boss 04 Defeated Convo"] = {
276739,
},
["Teleporte para o Grande Oceano"] = {
276740,
},
["Raiva Titânica"] = {
276749,
394329,
},
["Evocar Celerasa"] = {
276752,
},
["Ping Self - 1. Intro"] = {
276753,
},
["Bater no Macaco"] = {
276757,
},
["Bater nos Macacos"] = {
276758,
},
["Tempestade de Lava"] = {
276762,
276763,
276765,
376768,
376774,
408492,
408493,
408494,
408495,
408562,
408581,
408583,
408585,
},
["Caos Consumido"] = {
276768,
472765,
1228003,
1236610,
1322634,
1322635,
},
["Vamos Conversar"] = {
276770,
},
["Merciless Launch to Player"] = {
276778,
},
["Evocar Falstad"] = {
276782,
},
["Evocar Combatente Pirata"] = {
276786,
},
["Descarga Voltaica"] = {
276791,
276794,
276795,
276825,
276829,
276833,
276834,
276836,
},
["Summon Gryphon Rider 1"] = {
276792,
},
["Summon Gryphon Rider 2"] = {
276798,
},
["Summon Gryphon Rider 3"] = {
276800,
},
["Summon Gryphon Rider 4"] = {
276802,
},
["Bumerangue Rústico"] = {
276804,
276810,
},
["Cogumelo da Esporancolia"] = {
276805,
276814,
},
["Cardorrijo"] = {
276806,
276813,
},
["Rede Rústica"] = {
276807,
276811,
},
["Pedregulho Pesado"] = {
276808,
276812,
},
["Lança Rústica"] = {
276809,
276815,
},
["Generic Ping to Self"] = {
276818,
336798,
342313,
372251,
372252,
372253,
372255,
1244495,
},
["Lanterna de Cabeça Desligada"] = {
276819,
287239,
},
["Swiftwing Abilities - Empty"] = {
276820,
},
["Lanterna de Cabeça"] = {
276821,
287238,
},
["Seguir para o Objetivo"] = {
276822,
},
["Kill Credit: Tap List"] = {
276823,
},
["POW-R Amp Platform Visual Passive"] = {
276828,
},
["Retornar a Boralus"] = {
276830,
},
["Montado em Águia"] = {
276831,
276910,
},
["Ping Lordaeron Scenario RP (Child)"] = {
276832,
},
["Paraquedas Furtivo Gnômico"] = {
276835,
},
["Exército dos Malditos"] = {
276837,
317776,
392159,
392161,
1242294,
},
["Armas Prateadas"] = {
276840,
276846,
276852,
},
["Habilidades de Asinha - Ir para Borrasca Escarlate"] = {
276841,
},
["Swiftwing Abilities - Return + Drops"] = {
276842,
},
["Swiftwing Abilities - Bombing Run"] = {
276844,
},
["Alliance World Quest #2 Intro Convo"] = {
276845,
},
["Horde World Quest #2 Intro Convo"] = {
276847,
},
["Alliance World Quest #2 Outro Convo"] = {
276848,
},
["Horde World Quest #2 Outro Convo"] = {
276849,
},
["Defesa de Robô Goblínico"] = {
276851,
},
["Ping Genn and Katherine, Suggest Flynn"] = {
276856,
},
["Mangual da Colheita"] = {
276858,
281384,
},
["Tomo de Prata e Cinzas"] = {
276859,
276891,
},
["Megabomba"] = {
276860,
},
["Oblívio Estrondoso"] = {
276863,
},
["Alliance World Quest #1 Intro Convo"] = {
276864,
},
["Alliance World Quest #1 Outro Convo"] = {
276865,
},
["Horde World Quest #1 Intro Convo"] = {
276866,
},
["Horde World Quest #1 Outro Convo"] = {
276867,
},
["Alliance World Quest #3 Intro Convo"] = {
276869,
},
["Alliance World Quest #3 Outro Convo"] = {
276870,
},
["Horde World Quest #3 Intro Convo"] = {
276872,
},
["Horde World Quest #3 Outro Convo"] = {
276874,
},
["Vigor do Inquisidor"] = {
276880,
277080,
},
["Add 2000 Rep"] = {
276881,
},
["Add 1000 Rep"] = {
276883,
},
["Add 100 Rep"] = {
276885,
},
["Add 200 Rep"] = {
276886,
},
["Seta de Âmbar"] = {
276892,
304376,
313630,
313680,
},
["Evocar Zelão"] = {
276895,
284460,
},
["Zelão está Perto"] = {
276897,
},
["Arma Viva"] = {
276905,
276912,
276922,
},
["Está Debaixo D'água"] = {
276916,
},
["Está em um Barco"] = {
276918,
},
["Tensionado"] = {
276919,
},
["Evocar Celerasa - Botão Extra de Ação"] = {
276920,
},
["Barreira Velada"] = {
276924,
},
["Bombas de Insetos Grandes"] = {
276928,
},
["Chamar Falstad"] = {
276935,
},
["Estouro Sanguíneo"] = {
276936,
276938,
276958,
},
["Ride Swiftwing - Player (Reverse Cast)"] = {
276942,
},
["Causa Perdida"] = {
276943,
},
["Devorar Existência"] = {
276944,
},
["Criar Cantil"] = {
276947,
},
["Não Consegue Ver Haraldo"] = {
276949,
},
["Cancel Can't See Halford"] = {
276951,
},
["Criar Cantil Vazio"] = {
276952,
},
["Paralisado de Medo"] = {
276953,
},
["Excluir Cantil"] = {
276956,
},
["Cannon Barrage w/ Shot FX"] = {
276960,
},
["Desvanecer em Sangue"] = {
276962,
},
["Planador de Emergência"] = {
276964,
276967,
},
["Confiança Súbita"] = {
276969,
},
["Frasco Místico"] = {
276970,
},
["Caldeirão Místico"] = {
276971,
276972,
276975,
276976,
276977,
},
["Ping Self - 2. Before Shandris Leaves"] = {
276978,
},
["Ritual do Desbloqueio"] = {
276980,
},
["Chest Exclusion Aura"] = {
276981,
},
["Swiftwing Abilities - Empty (Cancel)"] = {
276982,
},
["Chest Exclusion Aura Cancel"] = {
276987,
},
["Clareza"] = {
276989,
349029,
1216178,
},
["Chest Exclusion Aura Cancel and Update"] = {
276990,
},
["Fervura Irruptiva"] = {
276994,
277005,
277007,
277092,
277094,
},
["Indicator Aura"] = {
277002,
},
["Está Tudo Pronto"] = {
277013,
},
["Habilidades de Asinha - Ir para Lamento da Banshee"] = {
277019,
},
["Swiftwing Abilities - Escort (Cancel)"] = {
277021,
},
["Boost 2.0 [Priest|Discipline] - On Atonement Heal"] = {
277024,
},
["Rastro de Água (Cosmético)"] = {
277028,
},
["Boost 2.0 [All] - Pause Health Regen"] = {
277029,
},
["Cancel Chair Aura"] = {
277033,
},
["Tensão"] = {
277034,
},
["Salva Salobre"] = {
277042,
},
["Olhar Corruptor"] = {
277047,
454006,
},
["See Dark Iron Dwarves Running In"] = {
277051,
},
["Ping Self - 3. Need Banshee's Wail"] = {
277052,
},
["Evocar Haraldo Serpecida"] = {
277053,
277054,
},
["Evocar Fervura Irruptiva"] = {
277057,
277071,
},
["Cancel Ping Halford Aura"] = {
277067,
},
["Não Consegue Ver Haraldo no Convés Inferior"] = {
277068,
},
["Rastro de Velocidade (Cosmético)"] = {
277078,
},
["Ceifa"] = {
277079,
334828,
334855,
334857,
377514,
1235261,
},
["Ping Katherine, RP"] = {
277095,
},
["Cosmetic - Reciting a Spell"] = {
277096,
433541,
},
["Pisada Grudenta"] = {
277109,
387481,
},
["Validação de Água de Carpa"] = {
277110,
},
["Golpe Espinhal"] = {
277114,
},
["Cosmético de Visgo Podre"] = {
277117,
},
["Infecção Viva"] = {
277120,
277121,
277128,
277130,
277131,
277132,
277133,
277140,
},
["Ofertar Essência Abominável"] = {
277122,
},
["Portal: Selva do Espinhaço"] = {
277125,
},
["Portal: Fiorde Uivante"] = {
277126,
},
["Mergulho no Mar Profundo"] = {
277129,
279891,
},
["Substituição da Animação de Declínio"] = {
277136,
},
["Podridão Infiltrante"] = {
277147,
277148,
},
["Relatório de Patrulha"] = {
277149,
277151,
277152,
277153,
277154,
277157,
277158,
278587,
278589,
278591,
278607,
278610,
278612,
},
["Escuridão Sussurrante"] = {
277150,
277165,
436257,
436985,
441345,
443971,
464995,
},
["Cosmético - Corrompendo as Águas"] = {
277156,
},
["Cancelar Evocação de Haraldo"] = {
277159,
},
["Enviar Ping a Legalista de Zul"] = {
277160,
284337,
},
["Bruma Fétida"] = {
277167,
},
["Desmontar e Teleportar"] = {
277168,
277172,
277174,
277184,
},
["Corruptivo"] = {
277169,
277170,
294262,
294263,
294273,
299674,
},
["Montar em Asinha"] = {
277173,
277175,
278321,
280789,
280790,
280791,
280792,
},
["Montar no Velho K'zlotech (Forçar Lançamento 05)"] = {
277178,
},
["Enviar Ping a Filinto e Taelia, RP"] = {
277180,
},
["Insígnia do Gladiador"] = {
277181,
277182,
345229,
345230,
},
["Distintivo do Gladiador"] = {
277185,
345228,
},
["Emblema do Gladiador"] = {
277187,
345231,
357596,
},
["Martelo Selvagem"] = {
277188,
},
["Embarcar"] = {
277194,
278047,
283196,
286328,
287703,
287749,
287750,
289785,
},
["Nova Radiante"] = {
277195,
430218,
430224,
430226,
},
["Enviar Ping a Órfão"] = {
277200,
},
["Cancelar Frasco de Invisibilidade"] = {
277205,
},
["PNJ de Front de Guerra"] = {
277207,
277209,
277210,
277211,
277214,
},
["Rio Crenado"] = {
277212,
},
["Abandonar Seu Maneiro"] = {
277213,
},
["Definir Ícone de Vinheta"] = {
277217,
277222,
},
["Seta de Gelo Mágico"] = {
277218,
},
["Cosmético de Morte da Infecção Viva"] = {
277219,
},
["Dano a Si da Infecção Viva"] = {
277220,
},
["Golpe Mágico"] = {
277221,
},
["Boneco de Si"] = {
277226,
},
["Bioaborrecência"] = {
277227,
},
["ID de String de Ping"] = {
277229,
277230,
277231,
},
["Tomado pela Corrupção"] = {
277232,
},
["Investida com Salto do Orbe de Sangue"] = {
277240,
},
["Capacete de Mergulho Resistente"] = {
277241,
279190,
},
["Simbionte de G'huun"] = {
277242,
277261,
277264,
277566,
},
["Evocar Perseguição 2"] = {
277243,
},
["Forçar Jogador a Evocar Perseguição"] = {
277244,
},
["Borrifo Corruptivo"] = {
277245,
},
["Nazmir Raid Blood Orb Cosmetic Visual"] = {
277246,
},
["Seta Corruptiva"] = {
277250,
364649,
404904,
404905,
},
["Balas de Azerita"] = {
277251,
277252,
280610,
280611,
288142,
288143,
},
["Evocar Pique e Taelia"] = {
277256,
277257,
277263,
},
["Explosão 1"] = {
277258,
},
["Explosão 2"] = {
277262,
},
["Explosão 3"] = {
277265,
},
["Explosão 4"] = {
277267,
},
["Remover Tensão"] = {
277268,
},
["Capítulo 2"] = {
277270,
},
["Destruição Natural"] = {
277276,
277277,
},
["Destruição Solar"] = {
277278,
277279,
},
["Destruição Arcanética"] = {
277280,
277281,
},
["Confiar na Foice de Jardinagem"] = {
277283,
},
["Explosivo Improvisado"] = {
277289,
},
["Lanceta Enferrujada"] = {
277301,
},
["Martelo Propulsivo"] = {
277305,
},
["Seta de Sangue Mágico"] = {
277308,
},
["Racha-chão"] = {
277310,
277311,
289585,
289586,
},
["Enviar Ping a RP de Refugiado Morto-vivo (Banco)"] = {
277313,
},
["Bloqueador: Não Gerar Mais Marujos Para Mim Por Enquanto"] = {
277314,
},
["Gerar Marujo para Mim"] = {
277316,
},
["Missão de Rastreamento"] = {
277319,
277320,
277321,
277322,
277323,
277324,
277325,
277326,
277327,
277328,
277329,
277393,
277830,
277831,
277832,
277833,
277834,
277835,
277836,
277837,
277838,
277839,
277840,
277841,
277842,
277843,
277844,
277845,
277846,
277847,
277848,
277849,
277850,
277851,
277852,
277853,
277854,
277855,
277856,
277857,
277858,
277859,
277860,
277861,
278279,
278280,
278281,
281261,
281267,
281268,
281269,
281270,
281271,
281272,
281273,
281274,
281275,
281276,
281277,
281278,
281279,
281280,
281281,
281282,
281283,
281284,
281511,
281512,
281513,
303424,
309049,
309050,
312116,
317233,
345776,
345777,
345778,
345779,
366093,
366094,
366095,
366096,
366806,
366807,
366808,
366809,
377997,
399940,
400630,
400632,
435105,
473042,
1221476,
1281070,
},
["Give Blocker Aura to Tap List"] = {
277330,
277928,
},
["Brilho Amarelo"] = {
277331,
},
["Enviar Ping a RP de Refugiado Morto-vivo (Casa de Leilões)"] = {
277333,
},
["Cosmética de Morto"] = {
277337,
},
["Caçado pela Tripulação"] = {
277341,
},
["Estouro de Azerita Inferior"] = {
277344,
},
["Enviar Ping a RP de Refugiado Morto-vivo (Antro das Sombras)"] = {
277346,
},
["Peçonha Rodopiante"] = {
277347,
},
["Examinar os Livros"] = {
277348,
},
["Enviar Ping a RP de Refugiado Morto-vivo (Vale dos Espíritos)"] = {
277349,
},
["Evocar Treco"] = {
277360,
},
["Sopro da Tempestade Mágica"] = {
277361,
},
["Âncora Pessoal"] = {
277362,
277406,
277425,
},
["Subjugar Potencializado"] = {
277365,
},
["Poeira de Arrastamento"] = {
277372,
},
["Armadilha de Montar - Criador de Demônio (Lançamento Inverso)"] = {
277374,
},
["Armadilha - Montar"] = {
277377,
},
["Missão Concluída"] = {
277378,
277379,
277381,
277382,
471360,
},
["Bomba de Azerita"] = {
277387,
277390,
277686,
277946,
281161,
},
["Evocar Geya'rah"] = {
277388,
277389,
},
["Colisão Mágica"] = {
277391,
},
["Flechas do Vínculo Sombrio"] = {
277392,
},
["Investida Perseguidora"] = {
277397,
277403,
277404,
277405,
},
["Evocar Perseguição 1"] = {
277398,
},
["Absorção de Projétil de Azerita"] = {
277401,
277408,
277410,
277411,
278690,
278701,
278740,
278741,
278745,
278749,
278750,
278762,
278763,
280430,
280451,
287807,
},
["Espinhos de Azerita Empaladores"] = {
277414,
277417,
},
["Anotação de Zenbaro"] = {
277416,
},
["Ping Wartime Cities RP (Father/Son)"] = {
277420,
},
["Preso! (Cancelar)"] = {
277421,
},
["Salva de Rum Volátil"] = {
277422,
277423,
277426,
},
["Toxina de Caçador"] = {
277424,
277431,
},
["Protocolo de Segurança"] = {
277439,
366277,
366278,
},
["Disparo de Azerita"] = {
277441,
299723,
},
["Vulto de Gorak Tul"] = {
277443,
},
["Evocar Armadilha de Coelhinho"] = {
277444,
},
["Rebelião"] = {
277447,
},
["Artilharia de Azerita"] = {
277450,
277465,
},
["Esforço!"] = {
277451,
1213139,
1213656,
},
["Evocar Asinha"] = {
277452,
278338,
279726,
},
["Evocar Objeto de Tesouro"] = {
277453,
277456,
},
["Baphofinho"] = {
277461,
278060,
278061,
},
["Ruína do Herói"] = {
277463,
},
["Produzir Ar"] = {
277467,
},
["Microgerenciamento"] = {
277472,
},
["Pancada de Carne"] = {
277475,
277477,
},
["Salto Espancador"] = {
277478,
277487,
1239651,
1239652,
},
["Runa da Aceleração"] = {
277484,
277485,
},
["Crescimento Instável"] = {
277488,
277492,
277493,
277494,
277503,
277555,
},
["Credit - Speak to Ulfar"] = {
277489,
},
["Credit - Ulfar Defended"] = {
277490,
},
["Golpe Incapacitante"] = {
277491,
},
["Espancando"] = {
277501,
277507,
1239653,
1239659,
},
["Ping Self - 4. Rescue Trapped Player"] = {
277502,
},
["Evocar Falstad (Resgate)"] = {
277504,
},
["Teleportar para Grande Oceano"] = {
277510,
},
["Esmagamento-surpresa"] = {
277515,
},
["Legado dos Capelo"] = {
277522,
},
["Tocando nas asas"] = {
277531,
},
["Ira de Vig'Goth"] = {
277537,
},
["8.0 Raid - Uldir - Push Loot - Boss 02"] = {
277539,
},
["Conversation - Hammer Throw"] = {
277543,
},
["Acender o Pavio!"] = {
277544,
277549,
277550,
277552,
289587,
289588,
289591,
289592,
},
["Administrar Medicamento"] = {
277546,
},
["Indumentária: Vestimenta dos Sábios das Marés"] = {
277554,
311272,
},
["Large Add Warp In Cosmetic"] = {
277557,
},
["Exaustão Alquímica"] = {
277558,
},
["Boss Warp In Cosmetic"] = {
277559,
},
["Ping Brother Pike to move"] = {
277561,
},
["Barco de Atracamento"] = {
277563,
},
["Cosmetic - Stun Permanent (Freeze Anim - other, Do Not Face)"] = {
277565,
},
["Dilaceração Sanguinária"] = {
277569,
},
["Escudo Masculino Vraikal"] = {
277570,
449827,
},
["Chili de Haw'li"] = {
277572,
},
["Salva Assassina"] = {
277577,
277579,
},
["Queimação de Chili"] = {
277583,
},
["Expulsão Sanguínea"] = {
277589,
277590,
},
["Desenterrando"] = {
277606,
294479,
},
["Empurrar Pedra Rúnica"] = {
277609,
},
["Barragem de Serpente"] = {
277611,
},
["Muralha d'Água (Só Lançador)"] = {
277612,
},
["Bater"] = {
277615,
1254510,
},
["Impacto de Agarramalho"] = {
277617,
},
["Kill Credit: Defend Spies"] = {
277619,
277620,
},
["Machado é a Resposta"] = {
277622,
277627,
277629,
277707,
277709,
},
["Ping Brother Pike 09/10 Quest Accept RP"] = {
277624,
},
["Queimar Madeira"] = {
277628,
},
["Nova de Sangue Mágico"] = {
277633,
},
["Mordida da Naja"] = {
277634,
277635,
277916,
},
["Preparar para o Impacto"] = {
277636,
278122,
278124,
386029,
386030,
},
["Fúria Infinita"] = {
277638,
278130,
278134,
413622,
413623,
},
["Onda Sísmica"] = {
277639,
278495,
278497,
278506,
358970,
425027,
},
["Temporário Poderoso"] = {
277641,
},
["Caos Estrondoso"] = {
277644,
277705,
277706,
387355,
387356,
},
["Mira Estável"] = {
277651,
277957,
277959,
},
["Borrão de Garras"] = {
277653,
277966,
277969,
},
["Rastro de Brasas"] = {
277656,
277700,
277703,
},
["Costas Transbordantes"] = {
277658,
278077,
278095,
383222,
383223,
},
["Cancel Conversations"] = {
277662,
},
["Túnel de Gelo"] = {
277663,
277902,
277904,
},
["Bênção de Niuzao"] = {
277665,
278535,
},
["Ressonância Ancestral"] = {
277666,
277926,
277942,
277943,
},
["Cancel Conversation"] = {
277668,
278199,
278203,
278393,
279590,
280369,
280370,
280371,
280452,
280942,
299913,
320642,
337177,
345174,
353941,
},
["Chute Giratório Veloz"] = {
277669,
278707,
278710,
},
["Afogar o Passado"] = {
277670,
277924,
281255,
},
["Choque Sináptico"] = {
277671,
277958,
277960,
313182,
313184,
319309,
},
["Summoned NPC for Ritual"] = {
277672,
},
["Incandescência Radiante"] = {
277674,
278138,
278142,
278145,
278147,
},
["Defesa Criteriosa"] = {
277675,
278573,
278574,
278642,
},
["Ataque Relâmpago do Salteador"] = {
277676,
277723,
277724,
277725,
},
["Void Tentacle Cosmetic Base"] = {
277677,
},
["Direito Divino"] = {
277678,
278519,
278523,
},
["Dádiva do Perdão"] = {
277680,
},
["Luz Infinita"] = {
277681,
1249233,
},
["Aparições Detestáveis"] = {
277682,
},
["Speed Trail (Cosmetic)"] = {
277687,
},
["MOTHER Trash Start"] = {
277688,
},
["Badalada do Sino"] = {
277689,
281716,
},
["MOTHER Trash End"] = {
277690,
},
["Pré-devorador Sem-rosto"] = {
277691,
277693,
},
["Pré-Zul"] = {
277692,
277694,
},
["Intro - Pré-Chefe Disc"] = {
277696,
},
["Intro de Gatos - Pré-Chefe Disc"] = {
277697,
},
["Selfies - Pré-Chefe Disc"] = {
277698,
},
["Pré-elemental do Sangue"] = {
277699,
},
["Miraluz de Ferro"] = {
277704,
},
["Habilidades de Asinha - Iniciar Passagem de Bombardeio"] = {
277710,
},
["Fase"] = {
277711,
279699,
279700,
280644,
327483,
330724,
331910,
1230315,
1230941,
1231865,
1285715,
1290577,
1292887,
1293658,
},
["Induto Ritualístico"] = {
277712,
},
["Odre"] = {
277713,
},
["Habilidades de Asinha - Passagem de Bombardeio (Cancelar Ambos)"] = {
277716,
},
["Ping Self - 5. Need Bombing Run"] = {
277718,
},
["Ping Self - 6. Do Default Path"] = {
277722,
},
["Lost Sailor Visual"] = {
277736,
},
["Cosmetic - Hold Tray"] = {
277738,
},
["Pedra de Regresso de Ventobravo"] = {
277745,
},
["Sobrescrever Exibição de Poder de M.A.D.R.E."] = {
277746,
306226,
},
["Mortalha do Arcanista"] = {
277748,
},
["Luz nas Águas"] = {
277749,
278064,
},
["Talvez Não Seja de Todo Mal no Fim das Contas"] = {
277753,
},
["Vontade do Aniquilador de Dragões"] = {
277755,
277756,
},
["Kill Credit: Crimson Gale Fire"] = {
277761,
},
["Large Fire (Cosmetic)"] = {
277763,
},
["Small Fire (Cosmetic)"] = {
277766,
},
["Vontade de G'huun"] = {
277768,
277770,
},
["Smoldering Fire (Cosmetic)"] = {
277771,
},
["Aspecto Leonino"] = {
277773,
},
["Gosma Primordial"] = {
277775,
},
["Aspecto Acipitrídeo"] = {
277776,
},
["Aspecto Terópode"] = {
277777,
},
["End Bombing Run - Go to Crimson Gale"] = {
277798,
},
["Rugido do Orgulho"] = {
277799,
},
["Peste Coagulada"] = {
277808,
277809,
277810,
},
["Send Event - Shandris Runs Into Cabin"] = {
277815,
},
["Receptáculo de G'huun"] = {
277816,
},
["Lâminas Brutais"] = {
277817,
277818,
},
["Orbe Ártico"] = {
277824,
277825,
},
["Adagas Enregeladas"] = {
277829,
277862,
},
["Antídoto"] = {
277863,
},
["Faca"] = {
277866,
279413,
282785,
},
["Valero"] = {
277873,
},
["Brunoldo"] = {
277874,
},
["Aerin"] = {
277875,
},
["Conchinha"] = {
277876,
},
["Reimão"] = {
277877,
},
["Latinha"] = {
277878,
},
["Apupo"] = {
277879,
},
["Gimzi"] = {
277880,
},
["Franquinho"] = {
277881,
},
["Meinhas"] = {
277882,
},
["Karyna"] = {
277883,
},
["Grudinho"] = {
277885,
334145,
},
["Silvestre"] = {
277886,
},
["Deshi"] = {
277887,
},
["Gluglo"] = {
277889,
},
["Vizio"] = {
277890,
},
["Gregg"] = {
277891,
},
["Velho Li"] = {
277892,
},
["Yuke"] = {
277893,
},
["Pata Longa"] = {
277894,
},
["Nizhoni"] = {
277895,
},
["Taz'anga"] = {
277896,
},
["Manape"] = {
277897,
},
["Arwan"] = {
277898,
},
["Chance Maior de Crítico em Ataques Corpo a Corpo"] = {
277903,
},
["Recompensa da Brandura"] = {
277906,
},
["Área Delimitada"] = {
277908,
277919,
},
["Evocar Máquina de Cerco"] = {
277910,
279618,
303496,
},
["Cutilada Encharcante"] = {
277917,
},
["Carry Azerite Chuck"] = {
277918,
},
["War Supply Chest Looted Credit"] = {
277923,
},
["Tornado de Shurikens"] = {
277925,
1264764,
},
["Blocker: Do Not Spawn Additional Vampires For Me Yet"] = {
277927,
},
["8.0 Stormsong - Aura [DNT] - 00 - (MDE)"] = {
277929,
},
["Fettered Sea Jelly"] = {
277930,
},
["Panela de Sopa de Tartaruga"] = {
277931,
},
["8.0 Stormsong - Aura [DNT] - 03 - (MDE)"] = {
277932,
},
["8.0 Carry Two Rag Dolls"] = {
277933,
},
["Sabertron Activate"] = {
277934,
},
["8.0 Stormsong - AOE Effect [DNT] - 01- (MDE)"] = {
277935,
},
["Soap Bubbles"] = {
277936,
},
["8.0 Stormsong - AOE Effect [DNT] - 03- (MDE)"] = {
277937,
},
["Bonecas de Pano"] = {
277940,
},
["8.0 Carry Crab Trap"] = {
277941,
},
["Ventocárdio"] = {
277945,
},
["14º Aniversário do WoW"] = {
277952,
},
["Conjunto de Armadura de Brinquedo"] = {
277955,
277956,
},
["Arpão na Mão"] = {
277962,
},
["Fardo Insuportável"] = {
277971,
},
["Seta Lodosa"] = {
277974,
},
["Salva de Setas Lodosas"] = {
277975,
},
["Emissão Virótica"] = {
277977,
},
["Disc Boss Achievement Tester"] = {
277978,
277979,
277988,
},
["Maldição Venenosa"] = {
277981,
},
["Cosmetic - Blood Channel (Breakable)"] = {
277983,
},
["Acesso de Fúria"] = {
277986,
363408,
},
["Evocar a Conquista da Caixa-enigma de Yogg-Saron"] = {
277987,
},
["Leque Venenoso"] = {
277991,
},
["Evocar San'layn"] = {
277993,
},
["Cutilada Nóxia"] = {
277996,
289650,
323623,
343353,
},
["Ativar Caixa-enigma de Yogg-Saron"] = {
278000,
278001,
},
["Conceder Conquista da Devoradora Fétida"] = {
278002,
},
["Fetid Devourer Achievement Checker"] = {
278003,
},
["Caça dos San'layn"] = {
278004,
},
["Send Event: Galeheart Arrives"] = {
278005,
},
["Light on the Waters, ping RP"] = {
278011,
},
["Cosmetic - Combat Dummy Pirate Hat"] = {
278013,
},
["Cancel Aura: Hide Player Scene"] = {
278015,
},
["Cancelamento das Vestes Rituais"] = {
278016,
},
["Braço Servomecânico Operacional"] = {
278017,
278018,
},
["Substituição de Poder de Exibição"] = {
278021,
279748,
279749,
310957,
310958,
317552,
324062,
324185,
327013,
391554,
394104,
407698,
},
["Remover Capacete"] = {
278025,
},
["Rune 01 Activated"] = {
278030,
},
["Rune 02 Activated"] = {
278031,
},
["Cosmetic - Raider Dummy Pirate Hat"] = {
278032,
},
["Rune 03 Activated"] = {
278033,
},
["Rune 04 Activated"] = {
278034,
},
["8.0 Carry Cannonball New Anim"] = {
278036,
},
["Barco para o Fim do Destino"] = {
278041,
},
["Rechace de Magni"] = {
278042,
435178,
},
["Credit - Effigy Placed"] = {
278043,
},
["Chegada do Luminífero"] = {
278046,
},
["Death Catch-All"] = {
278050,
278051,
},
["Moldagem do Sangue"] = {
278053,
},
["Conjunto de Ações"] = {
278054,
},
["Orbe do Moldassangue Carregado"] = {
278055,
},
["Explosão de Sangue Volátil"] = {
278057,
},
["Botas-foguete"] = {
278058,
278069,
291588,
292586,
456028,
457424,
},
["Impulso Titânico"] = {
278067,
},
["Sobrecarga Titânica"] = {
278070,
382822,
},
["Dreven Personal Phase"] = {
278071,
},
["Mordida Elétrica"] = {
278072,
1290797,
1308838,
},
["Rune 01 State Toggle"] = {
278073,
},
["Partilha do Fardo"] = {
278075,
},
["Inoculação de Anticorpos Mutantes"] = {
278081,
},
["Rune 02 State Toggle"] = {
278083,
},
["Rune 03 State Toggle"] = {
278084,
},
["Rune 04 State Toggle"] = {
278085,
},
["Anticorpos Mutantes"] = {
278086,
278102,
},
["Anticorpo Mutante"] = {
278088,
},
["TEST - Always Clear Sky - Debug Mode"] = {
278091,
},
["Reação Rúnica"] = {
278094,
402884,
},
["Credit - Activated First Rune"] = {
278097,
},
["Credit - Puzzle Failed Lots"] = {
278098,
},
["TEST - Always Storm Sky - Debug Mode"] = {
278099,
},
["Val'kyr"] = {
278107,
},
["Destreza Crítica"] = {
278108,
278109,
},
["Infecção Devastadora"] = {
278110,
},
["Seringa da Enfermidade Sanguínea"] = {
278112,
},
["Remover Val'kyr"] = {
278114,
},
["Aprender Val'kyr"] = {
278116,
},
["Câmara do Coração Escurecida"] = {
278129,
283760,
},
["Sabre de Tempestaço"] = {
278131,
278132,
278133,
},
["Golpe do Martelo da Tempestade"] = {
278137,
278189,
278191,
},
["Corpúsculo Frenético"] = {
278140,
},
["Poeira de Arrastar da Âncora Pessoal"] = {
278141,
},
["Frenesi Frenético"] = {
278144,
1243807,
1243995,
1243996,
1244004,
1244023,
1244079,
1278969,
},
["Golpe Frenético"] = {
278148,
},
["Casco Pesado"] = {
278149,
},
["Regressão Sistemática"] = {
278152,
},
["Áreas Caóticas"] = {
278153,
},
["Poder Duradouro"] = {
278154,
345905,
},
["Poder Duradouro de Xalzaix"] = {
278155,
},
["Poder Incontido"] = {
278156,
},
["Mirada de Xalzaix"] = {
278158,
279924,
293822,
},
["Véu de Xalzaix"] = {
278159,
},
["Tentáculo de G'huun Derrotado"] = {
278161,
278163,
279667,
},
["Search Area Credit"] = {
278162,
},
["Barco de Fim do Destino"] = {
278165,
},
["Pelo Espinhoso"] = {
278173,
278174,
},
["Garra Espinhenta"] = {
278175,
},
["Cipó Envolvente"] = {
278180,
278181,
358170,
358171,
},
["Chamando... Zeb'ahari"] = {
278187,
},
["Chamando... Volta para Atal'Gral"] = {
278197,
},
["Sopro Terrano"] = {
278198,
285200,
285231,
},
["Bola de Espinhos"] = {
278200,
278202,
},
["Olhar da Obliteração"] = {
278201,
278764,
},
["Proteção dos San'layn"] = {
278208,
},
["Voo dos San'layn"] = {
278211,
},
["Ataque Pesado"] = {
278213,
},
["Rédeas"] = {
278216,
285621,
286334,
},
["Guia"] = {
278217,
373425,
373815,
},
["Transe do Caos"] = {
278220,
},
["Check Bobber"] = {
278221,
},
["Cascacúleos"] = {
278227,
},
["Fúria do Senhor da Floresta"] = {
278231,
},
["Maçã Mordida"] = {
278234,
},
["Bênção do Mar"] = {
278235,
},
["Ping Self - 7. Need Crimson Gale"] = {
278240,
},
["Bode Morto"] = {
278241,
},
["Pedra de Regresso do Papai Inverno"] = {
278244,
},
["Borrasca Escarlate"] = {
278245,
},
["Alliance Boss 04 Defeated Convo 02"] = {
278247,
},
["Tempestade de Folhâminas"] = {
278248,
278249,
},
["Event - Taelia Arrives"] = {
278250,
},
["Tempestade Aviária"] = {
278251,
},
["Bênção da Luz Eterna"] = {
278254,
},
["Ping Self - 8. Boss Is Dead"] = {
278256,
},
["Aprimorado por Vibratório"] = {
278260,
},
["Dummy Will of the Corruptor Expires"] = {
278262,
},
["Despawn Clones"] = {
278263,
283981,
342037,
},
["Dead Pig to Villager - Cosmetic Explosion"] = {
278266,
},
["Sabedoria do Senhor da Floresta"] = {
278267,
},
["Fire Dissolve In"] = {
278268,
},
["Avião da Apupo"] = {
278269,
},
["Civilian Jump into Water"] = {
278270,
},
["Retorno a Boralus"] = {
278273,
},
["Civilian Gets Eaten by Shark"] = {
278274,
},
["Teleport to the Wind's Redemption (Fly In)"] = {
278277,
},
["Escolher Bwonsamdi"] = {
278278,
},
["Escolher Krag'wa"] = {
278282,
},
["Teleportar Jogadores para Fora da Masmorra"] = {
278283,
470968,
470969,
1217414,
1258907,
},
["Bênção da Eternidade"] = {
278285,
},
["Terror das Profundezas"] = {
278286,
313231,
313241,
313242,
313244,
},
["Força de Kraulok"] = {
278287,
278288,
},
["Evocações Abissais"] = {
278289,
278294,
},
["Substituição de Caminhada"] = {
278291,
},
["Milho Podre"] = {
278292,
},
["Evocar Mensageiro Terrano"] = {
278293,
278315,
},
["Teleport Horde Players Out of Dungeon"] = {
278298,
},
["Batata Podre"] = {
278299,
},
["Maçã Podre"] = {
278300,
312264,
312310,
313135,
317252,
},
["Abóbora Podre"] = {
278301,
},
["Laranja Podre"] = {
278302,
},
["Melão Podre"] = {
278304,
},
["Alho Podre"] = {
278305,
},
["Nabo Podre"] = {
278306,
},
["Abobrinha Podre"] = {
278307,
},
["Banana Podre"] = {
278308,
},
["Mordida da Tumba"] = {
278316,
},
["Rastro da Ruína"] = {
278317,
},
["Berro do Capitão Goblin"] = {
278319,
},
["Coberto de Macacos"] = {
278320,
},
["Talho Potente"] = {
278322,
400439,
},
["Lança de Caça"] = {
278323,
},
["Empurrão do Caos"] = {
278332,
312712,
},
["Hino Estressante"] = {
278343,
},
["[DNT] Jen's Flavor Spell"] = {
278344,
278345,
278346,
278347,
278349,
278351,
278353,
278354,
278355,
278357,
278686,
278687,
278688,
278689,
278691,
278692,
278693,
278694,
278695,
278696,
},
["Mácula Torpe"] = {
278350,
386931,
},
["Ódio Sanguíneo"] = {
278356,
278359,
},
["Fúria Eriçada"] = {
278364,
},
["Tocha Encharcada de Piche"] = {
278367,
},
["Luz Reduzida"] = {
278369,
401503,
},
["Escuro feito Piche"] = {
278373,
},
["Reafiado"] = {
278376,
},
["Malevolência Aumentada"] = {
278377,
278831,
},
["Intensidade Sombria"] = {
278378,
278379,
},
["Tormenta Marítima"] = {
278381,
278382,
},
["Tempestade Irascível"] = {
278383,
356987,
356988,
},
["Chamado da Ventania"] = {
278385,
},
["Instintos do Coração Gélido"] = {
278388,
278389,
},
["Chamando... Xibala"] = {
278391,
},
["Chamando... Porto de Zuldazar"] = {
278395,
},
["Cortar Artéria"] = {
278396,
},
["Warlock - Demonology - Shadow Dissolve In FX"] = {
278398,
},
["Teleportar Retalhador para Iniciar"] = {
278399,
},
["Teleport to the Great Sea (Backup)"] = {
278404,
},
["Ping Luci to Move"] = {
278405,
},
["Irrupção Vingativa"] = {
278406,
},
["Weather - Heavy Rain (Unique)"] = {
278408,
},
["Golpe Evasivo"] = {
278409,
},
["Cantiga Dissonante"] = {
278410,
278412,
},
["Detector de Azerita Improvisado"] = {
278411,
},
["Localizador de Peixes de Monelita"] = {
278413,
},
["Linho Borrifado pela Maré de Trama Rústica"] = {
278414,
},
["Esporas de Prata Procelosa"] = {
278415,
},
["Picareta de Mineração Magnética"] = {
278416,
},
["Amolador de Platina"] = {
278417,
},
["Bastão de Desencantamento"] = {
278418,
},
["Lente Caleidoscópica"] = {
278419,
},
["Poção de Rastreamento de Plantas"] = {
278420,
},
["Oferenda Fúnebre Descabida"] = {
278421,
},
["Tinteiro de Tinta Carmesim"] = {
278422,
},
["Trompa de Convocação de Âmbar"] = {
278423,
},
["Ping Luci and Cleardawn"] = {
278424,
},
["Coletar Mata-insetos"] = {
278425,
},
["Ping Luci for Cleanup"] = {
278426,
},
["Anotações do Químico"] = {
278428,
},
["Escolher Kimbul"] = {
278446,
278797,
},
["Escolher Akunda"] = {
278447,
278471,
},
["Lightning FX"] = {
278455,
},
["Canalização de Proteção"] = {
278457,
},
["Shooting Gallery Client Scene"] = {
278470,
},
["Cancelar Jogo"] = {
278472,
},
["Reconstrução da Efígie"] = {
278474,
278476,
278602,
},
["Quebrado"] = {
278478,
},
["Arma Rúnica Eterna"] = {
278479,
278534,
278543,
},
["Gelo Matador"] = {
278480,
278603,
},
["Feridas Gangrenantes"] = {
278482,
},
["Preço"] = {
278483,
},
["Ossos dos Malditos"] = {
278484,
279502,
279503,
},
["Última Surpresa"] = {
278489,
279606,
},
["Portal Effect: Stormwind"] = {
278492,
},
["Espadas Sedentas"] = {
278493,
278729,
278736,
},
["Portal Effect: Orgrimmar"] = {
278496,
},
["Cosmetic - Sit (WASit01) - Kmart"] = {
278498,
},
["Planador de Tormenta"] = {
278499,
},
["Olhos da Fúria"] = {
278500,
279442,
},
["Círculo da Vinculação"] = {
278502,
278766,
278769,
389718,
},
["Ritual de Ascensão"] = {
278503,
278504,
},
["Zênite"] = {
278505,
279070,
1249625,
},
["Estilhaços Lunares"] = {
278507,
279641,
415169,
},
["Mãos de Cirurgião"] = {
278508,
},
["Lacerações Jorrantes"] = {
278509,
279468,
279471,
},
["Regeneração Sanguinolenta"] = {
278510,
279536,
279537,
},
["Ira do Guardião"] = {
278511,
279540,
279541,
},
["Salmão da Meia-noite"] = {
278512,
278517,
},
["Gangrena"] = {
278514,
},
["Malária"] = {
278516,
},
["Pegar Jaka'Cola"] = {
278518,
},
["Deadliest Cache: Summon Hook"] = {
278520,
},
["Deadliest Cache: Summon Line"] = {
278521,
},
["Deadliest Cache: Summon Sinker"] = {
278522,
},
["Jaka'Cola Extraforte"] = {
278524,
},
["Jogar Jaka'Cola Extraforte"] = {
278525,
278526,
},
["Alfa da Matilha"] = {
278528,
},
["Recarregamento Rápido"] = {
278530,
431156,
},
["Sobrevivência na Selva"] = {
278532,
279589,
},
["Bem Pertinho"] = {
278533,
279591,
279593,
},
["Centelha Galvanizadora"] = {
278536,
279080,
279081,
},
["Eco Explosivo"] = {
278537,
},
["Incineração Duplicativa"] = {
278538,
279084,
},
["Mente Ígnea"] = {
278539,
279715,
383499,
383501,
},
["Bar da Areia"] = {
278545,
},
["Carrying War Trike Battery"] = {
278547,
},
["Apresentar Paramentos"] = {
278549,
},
["Fetiche das Almas"] = {
278551,
278556,
278561,
278563,
278567,
},
["Pedra de Regresso do Cavaleiro Sem Cabeça"] = {
278559,
},
["Treinamento de Niuzao"] = {
278569,
278767,
383714,
383733,
},
["Furúnculos e Feridas"] = {
278570,
},
["Movimentação Evasiva"] = {
278571,
279605,
387046,
387047,
},
["Braços Fracos"] = {
278572,
},
["Botas com Bico de Aço"] = {
278575,
},
["Espíritos Elevados"] = {
278576,
279603,
388551,
388555,
},
["Suborno com Doce"] = {
278578,
},
["Carrinho"] = {
278579,
278621,
278644,
},
["Ataques Meridianos"] = {
278580,
391330,
},
["Infusão da Tempestade"] = {
278583,
395029,
1258889,
},
["Tooltip Test"] = {
278588,
},
["Prisão Marítima"] = {
278592,
278601,
278604,
},
["Graça do Justicar"] = {
278593,
278784,
278785,
},
["Aurora Despontante"] = {
278594,
279406,
387879,
1253363,
1253364,
1253370,
},
["Escudo Pairante"] = {
278605,
278951,
278954,
378457,
},
["Ping Treasure Chest"] = {
278606,
},
["Transformar - Forma de Urso do Druida - Elfo Noturno"] = {
278608,
},
["Vanguarda Inspiradora"] = {
278609,
279387,
279397,
393019,
393020,
393022,
},
["Cosmetic - Stand and Drink Breakable (Meat)"] = {
278613,
},
["Dispensa do Clone Pessoal"] = {
278616,
},
["Inquisidor Incansável"] = {
278617,
279201,
279204,
337297,
337315,
383388,
383389,
},
["Cosmetic - Eat Loop, Breakable"] = {
278620,
},
["[DNT] AOE Force Cast"] = {
278623,
278624,
278625,
278626,
278627,
278630,
278631,
278632,
278633,
278634,
278635,
278636,
278638,
278639,
321167,
},
["Homilia Jactanciosa"] = {
278629,
278904,
313267,
},
["Luminescência Persistente"] = {
278643,
279245,
390685,
},
["Substituição de Poder de Exibição de Taloc"] = {
278647,
},
["Dom de Jani"] = {
278650,
},
["Chama Sagrada"] = {
278655,
279434,
444548,
451604,
451605,
451606,
},
["Fênix Espectral"] = {
278656,
},
["Cartão Vermelho"] = {
278660,
278669,
278673,
},
["Coro da Insanidade"] = {
278661,
279572,
},
["Sufocação Oculta"] = {
278666,
279703,
385478,
394664,
},
["Massacre Penoso"] = {
278672,
278679,
331047,
331048,
},
["Socar Carentan"] = {
278674,
},
["Paraíso Perdido"] = {
278675,
278962,
},
["Ás na Manga"] = {
278676,
279712,
279714,
381828,
394120,
1257886,
},
["Grogue Aguado"] = {
278678,
},
["Primeira Dança"] = {
278681,
278981,
382505,
470677,
470678,
},
["Pressão do Mar Profundo"] = {
278682,
},
["Harmonia Natural"] = {
278697,
279027,
281823,
443442,
},
["Arremesso de Grogue"] = {
278699,
278702,
278706,
},
["Zandalar Arena VO Cooldown Aura"] = {
278700,
},
["Surto Abissal"] = {
278704,
440615,
440617,
455978,
456052,
470587,
1227704,
1227710,
1227713,
},
["Chamado de Wa'mundi"] = {
278712,
},
["Constituição Aberrante"] = {
278714,
},
["Espíritos Esguichantes"] = {
278715,
279504,
279505,
288384,
462383,
462384,
},
["Energização Rápida"] = {
278716,
},
["Agarro Sangrento"] = {
278717,
278724,
278742,
278746,
},
["Ponto de Pressão (Passivo)"] = {
278718,
},
["Início Súbito"] = {
278721,
1260209,
},
["Chamado Pavoroso"] = {
278727,
279650,
},
["Substituição de Mata-insetos"] = {
278728,
},
["Fazer uma Oferenda"] = {
278730,
},
["Eco Sônico"] = {
278731,
},
["Meteoro Demoníaco"] = {
278737,
387396,
},
["Conhecimento Proibido"] = {
278738,
279665,
279666,
300053,
300055,
324113,
324114,
355811,
356029,
359015,
371352,
371356,
371357,
371358,
389840,
389842,
394766,
1242158,
1242223,
1244516,
1256565,
1256566,
},
["Substituição de Bomba de Farinha"] = {
278739,
},
["Coro da Sirena"] = {
278743,
278744,
},
["Devastação Contínua"] = {
278747,
278931,
387569,
387570,
},
["Inferno Caótico"] = {
278748,
279672,
279673,
1244788,
1244860,
},
["Desespero Lancinante"] = {
278755,
},
["Coração de Azeroth Fortalecido"] = {
278756,
},
["Raiva Fervente"] = {
278757,
278840,
278841,
},
["Saraivada Audaciosa"] = {
278758,
279632,
283810,
293104,
293105,
1279954,
1279955,
},
["Substituição de Feromônios de Abelha"] = {
278759,
},
["Represália Impiedosa"] = {
278760,
278991,
278999,
},
["Fortaleza de Ferro"] = {
278765,
279141,
279142,
},
["Ping Nigel to Appear"] = {
278768,
},
["Zandalar Arena Reaction Trigger - Low Health"] = {
278770,
},
["Zandalar Arena Reaction Trigger"] = {
278771,
},
["Plasma Assolado"] = {
278772,
278773,
},
["Gatilho de Reação de Arena - Vida Baixa"] = {
278775,
},
["Gatilho de Reação de Arena"] = {
278776,
},
["Presença Horrenda"] = {
278777,
},
["Examinar o Coral"] = {
278778,
},
["Beber com Vontade"] = {
278779,
},
["Dispositivo Remodelador Gnômico"] = {
278780,
279275,
},
["Sangue Gorgolejante"] = {
278781,
278783,
278787,
},
["Coletar Feromônios de Abelha"] = {
278782,
},
["Coletar Dinamite"] = {
278791,
},
["Matar Espinho Anímico"] = {
278792,
},
["Cancelar Todos os Feitiços de Cena de Azeroth"] = {
278793,
},
["Looted Treasure"] = {
278794,
},
["Ping Amaki Trolls"] = {
278798,
},
["Comando do Líquen Rei"] = {
278799,
278802,
278805,
},
["Ativar Projetor"] = {
278800,
278801,
403791,
403815,
403819,
403821,
403823,
403824,
},
["Raia do Grande Oceano"] = {
278803,
},
["Perspicácia do Leão"] = {
278806,
},
["Água Envenenada"] = {
278811,
},
["Graça do Leão"] = {
278812,
278815,
},
["Poça Paralisante"] = {
278816,
},
["Aprisionamento em Âmbar"] = {
278818,
279558,
},
["Rede Pesada"] = {
278822,
},
["Espiral Morélica"] = {
278825,
},
["Mil Gorjas"] = {
278827,
278830,
278834,
},
["Desbravador de Battle for Azeroth"] = {
278833,
281576,
},
["Fúngico Lamento Tem Fome"] = {
278837,
278847,
},
["Erupção Sanguínea"] = {
278848,
278850,
278853,
278857,
278861,
},
["Portal: Ventobravo, Docas"] = {
278851,
},
["Autografar Livro"] = {
278858,
},
["Calafrio das Runas"] = {
278859,
278862,
},
["Reação de Sangue-do-mar"] = {
278863,
},
["Turbocarregado"] = {
278864,
278865,
1220413,
1220871,
},
["Trinchar e Espetar"] = {
278866,
},
["Pilar Utilitário de Corda"] = {
278869,
},
["On the Eve - Kill Credit"] = {
278870,
281118,
},
["Jogar Tiki-bobo"] = {
278872,
278879,
},
["Véu Espectral"] = {
278873,
},
["Antena Condutora"] = {
278874,
278875,
},
["Tentáculo Peçonhento"] = {
278876,
278877,
},
["Orvalho Murmurante"] = {
278878,
},
["Lamipétala"] = {
278880,
278883,
},
["Hemorragia Violenta"] = {
278881,
278884,
278886,
278890,
278893,
},
["Substituição de Balde de Leite"] = {
278892,
},
["Evocar Abelhas"] = {
278895,
},
["Armadilha de Herborismo - Agulha-de-sereia - Aliança"] = {
278896,
},
["Borrasca Engarrafada"] = {
278897,
278898,
},
["Evocar Insetos-de-sangue"] = {
278899,
},
["Armadilha de Herborismo - Agulha-de-sereia - Horda"] = {
278900,
},
["Abdome de Moscaluz"] = {
278903,
},
["Bioluminescente"] = {
278905,
291111,
291113,
291115,
291118,
291120,
441340,
},
["Escama Quebrapedra"] = {
278907,
},
["Rêmige Voo-certo"] = {
278908,
278930,
},
["Dente Serrilhado Afiado"] = {
278909,
278911,
},
["Arqueologia de Battle for Azeroth"] = {
278912,
},
["Atirar Baiacu Brilhante"] = {
278913,
},
["Prisão Rúnica Fantasmagórica"] = {
278914,
},
["Fetiche de Caveira Sinistro"] = {
278915,
},
["Pedra de Regresso de Heyman"] = {
278916,
278949,
},
["Ova Gelatinosa"] = {
278918,
},
["Send Pike Event"] = {
278921,
},
["Oferecer Chicotroll"] = {
278922,
},
["Oferecer Pancada da Gruta"] = {
278923,
},
["Oferecer Bwonzumbi"] = {
278924,
},
["Oferecer Gim de Zul"] = {
278925,
},
["Vaias da Multidão da Arena de Kul Tiraz (Somente Som)"] = {
278926,
},
["Oferecer Mojo'ito"] = {
278928,
},
["Oferecer Suco de Jani"] = {
278929,
},
["Oferecer Mula Amani"] = {
278932,
},
["Surto Irruptivo"] = {
278933,
278934,
},
["Torcida da Multidão da Arena de Kul Tiraz (Somente Som)"] = {
278937,
305253,
},
["Ilusão Detestável"] = {
278938,
278995,
},
["Cogumelo Estático"] = {
278939,
},
["Bote de Garras"] = {
278948,
278950,
},
["Erradicado"] = {
278959,
},
["Decomposição Mental"] = {
278961,
313362,
313364,
313391,
313610,
313611,
375994,
},
["Dissolução do Raio"] = {
278965,
283844,
},
["Corcel de Regresso Ígneo"] = {
278966,
},
["Desaparecimento de Jaina"] = {
278970,
278983,
278984,
},
["Presença Intimidante"] = {
278972,
278974,
},
["Relâmpago da Tempestade"] = {
278977,
278978,
},
["Água-viva da Rebentação"] = {
278979,
},
["Soprar o Berrante"] = {
278987,
280120,
},
["Raiva Sangrenta"] = {
278990,
},
["Seguidora: Shandris Plumaluna"] = {
278996,
},
["Ataque Cardíaco"] = {
279007,
341966,
382803,
},
["Aniquilação da Essência"] = {
279013,
},
["Choque Cardíaco"] = {
279014,
279015,
279016,
},
["Mancha em Chamas"] = {
279017,
},
["Teleport + Abandon"] = {
279018,
},
["Primeiro Fragmento Encontrado"] = {
279021,
},
["Segundo Fragmento Encontrado"] = {
279022,
},
["Terceiro Fragmento Encontrado"] = {
279023,
},
["Quarto Fragmento Encontrado"] = {
279024,
},
["Evocar Feiticeira"] = {
279025,
280244,
280273,
280275,
},
["Harmonia Natural: Fogo"] = {
279028,
},
["Harmonia Natural: Gelo"] = {
279029,
},
["Torrente de Combustível"] = {
279031,
279032,
292902,
},
["Harmonia Natural: Natureza"] = {
279033,
},
["Bandeira da Canoa de Zem'lan"] = {
279038,
},
["Foguetes G6!"] = {
279040,
279041,
},
["Voo Noturno"] = {
279042,
},
["Drones Reparadores de Elite L3"] = {
279044,
},
["Barco de Missão Mundial (Vazio)"] = {
279046,
},
["Gatilho de Morrendo - Vida Baixa na Arena"] = {
279047,
},
["Abraçado pelas Trevas"] = {
279048,
},
["Evocar Arara de Montaria"] = {
279049,
300175,
},
["Navio Entra na Masmorra 2"] = {
279050,
},
["Remover Frasco de Invisibilidade"] = {
279053,
},
["Jorro de Óleo"] = {
279055,
279064,
279068,
299650,
},
["Armamento Místico Animado"] = {
279057,
279059,
},
["Batida de Caneco"] = {
279060,
303467,
305027,
},
["Barril com Boneco de Gnoll"] = {
279063,
},
["Biscoito para Mascote Fantasmagórico"] = {
279065,
},
["Retorno Vinculatório do Espírito Fatigado"] = {
279066,
},
["Acelerar o Tempo"] = {
279067,
376908,
},
["Ouvindo o Ritmo da Música"] = {
279069,
279074,
279075,
281789,
291109,
291116,
},
["Listening to Music CHECK"] = {
279071,
},
["Evocar Totem de Festa"] = {
279072,
},
["Água-viva de Discoteca"] = {
279073,
},
["Fogueira de Akunda"] = {
279076,
},
["Fogueira Acesa de Akunda"] = {
279077,
},
["Balanço Purificante"] = {
279078,
},
["Caveira do Viajante"] = {
279083,
281781,
281782,
281783,
281784,
281785,
281787,
281788,
},
["No Zocalo"] = {
279085,
},
["Loa Aprisionado"] = {
279086,
334810,
},
["Terraço dos Artífices"] = {
279088,
},
["Início do Fim"] = {
279089,
},
["Mergulho Profundo"] = {
279090,
},
["Âncora Baixada"] = {
279091,
},
["Combustão de Bichos"] = {
279092,
},
["Atirar Artefato Explosivo"] = {
279100,
},
["Mostrar Vorrik na Caverna"] = {
279102,
},
["Resgatar Pterrordax"] = {
279103,
},
["Quebrar Furtividade"] = {
279104,
},
["Cancel/Start Conversation"] = {
279108,
},
["Despawn (with Delay)"] = {
279109,
},
["Evocar Marujo"] = {
279111,
287763,
},
["Montar no Elekk"] = {
279119,
},
["Evocar Artefato Explosivo"] = {
279120,
},
["Artefato Explosivo"] = {
279121,
424444,
433283,
433681,
435478,
},
["Aura da Caixa-de-céu"] = {
279122,
},
["Phasing"] = {
279123,
279124,
279125,
279126,
279127,
279128,
},
["Radizoide"] = {
279129,
},
["Andar no Submarino"] = {
279130,
279131,
},
["Borrifo do Graxa"] = {
279137,
402237,
},
["Chamado Trompeteante"] = {
279139,
279144,
},
["Evocar Elekk de Guerra"] = {
279148,
},
["Deadliest Cache: Desummon Vehicle"] = {
279149,
},
["Poção de Batalha do Intelecto"] = {
279151,
279162,
279163,
279164,
},
["Poção de Batalha da Agilidade"] = {
279152,
279159,
279160,
279161,
},
["Poção de Batalha da Força"] = {
279153,
279168,
279169,
279170,
},
["Poção de Batalha do Vigor"] = {
279154,
279165,
279166,
279167,
},
["Crorg Comendo"] = {
279156,
},
["Esconderijo de Heyman"] = {
279158,
},
["Brutus"] = {
279171,
},
["Esporte Sangrento"] = {
279172,
279193,
279194,
},
["Borrifo de Loção"] = {
279173,
},
["Cerco de Boralus"] = {
279174,
},
["Evocar Caixote de Ferro"] = {
279175,
279176,
},
["Bola!"] = {
279177,
308919,
},
["Repouso do Rei"] = {
279178,
},
["Que o Passado Morra"] = {
279198,
},
["Batida com Chave"] = {
279199,
},
["Abelha Brisamar"] = {
279206,
},
["Falcão de Corlain"] = {
279207,
},
["Porquinho de Drustvar"] = {
279208,
},
["Tapiti Frenético"] = {
279209,
},
["Espocador Presabílica"] = {
279210,
},
["Arara Bitelasa"] = {
279211,
},
["Cão-da-pradaria Mecânico"] = {
279212,
},
["Filhotinho de Vime"] = {
279213,
},
["Escornante Minúsculo"] = {
279214,
},
["Canelinha Zandalari"] = {
279215,
},
["Larva de Sangrinante"] = {
279216,
},
["Tragg, o Curioso"] = {
279217,
},
["Ben'fonzinha"] = {
279218,
},
["Ranishu Raquítico"] = {
279219,
},
["Filho de Jani"] = {
279220,
},
["Sapo do Pântano"] = {
279221,
},
["Bagateiro Amaldiçoado"] = {
279224,
372390,
},
["Filhote de Saurolisco"] = {
279225,
},
["Esvoaceira Azul"] = {
279226,
},
["Pinceiro de Água Doce"] = {
279227,
},
["Sapo Carmesim"] = {
279228,
},
["Taberna de Torga"] = {
279229,
},
["Caranguejo Ermitão Craquento"] = {
279230,
},
["Vespa Ferrareia"] = {
279231,
},
["Cou'pa"] = {
279232,
},
["Açoitadeira Carnívora"] = {
279233,
},
["Azeriti"] = {
279234,
},
["Mais Explosão"] = {
279235,
},
["Destroços da Explosão"] = {
279236,
},
["Flagelo de Zem'lan"] = {
279237,
279324,
},
["Campeão dos Vulperas"] = {
279238,
279327,
},
["Esquiduna"] = {
279239,
279240,
279241,
279242,
279328,
},
["Catarro Nojento"] = {
279244,
},
["Atordoamento da Mente"] = {
279246,
},
["Pelo poder dos Loas!"] = {
279251,
280779,
},
["Calor Irradiante"] = {
279252,
},
["Carapaça Calcificada"] = {
279254,
},
["The Coup, Replay"] = {
279255,
},
["Zandalar Forever - Closing Scene, Replay"] = {
279256,
},
["Loa de uma História"] = {
279257,
},
["De Bar em Bar"] = {
279258,
},
["Xisto Cintilante"] = {
279259,
},
["Blood Gate Cinematic, Replay"] = {
279261,
},
["Replay Blood Troll Threat"] = {
279263,
},
["Marcar História da Rosaline"] = {
279265,
},
["Nadadeiras Prateadas"] = {
279266,
},
["Tuba"] = {
279268,
},
["Encantadora"] = {
279270,
},
["Abrir Porta de Teia"] = {
279271,
},
["Dedo Perfurante"] = {
279272,
},
["Como Ptreinar seu Pterrordax"] = {
279273,
},
["Pakul'ai"] = {
279274,
},
["Conhecer a Mortalidade"] = {
279278,
296146,
},
["[DNT] Boralus Conversation"] = {
279281,
},
["[DNT]  Pride of Azshara Aura"] = {
279282,
284179,
},
["[DNT] Cosmetic - Falconer Aura"] = {
279283,
281023,
},
["[DNT] Cosmetic - Chimney Sweep"] = {
279284,
281055,
281056,
},
["[DNT] Kill Credit"] = {
279285,
289440,
294736,
294737,
294738,
294911,
294925,
295270,
300386,
307546,
308760,
312447,
315139,
315379,
315791,
316955,
317311,
320152,
320384,
321298,
321418,
321439,
321730,
321733,
324477,
324478,
324481,
325714,
328646,
328648,
328653,
328962,
329708,
332740,
335800,
335874,
347103,
347104,
347105,
347115,
347116,
347117,
347118,
347119,
347120,
347121,
347122,
347123,
347124,
347125,
348712,
349237,
349241,
349362,
349431,
349434,
349435,
349436,
349443,
349662,
351620,
355649,
355652,
359478,
359505,
359596,
359609,
359644,
360353,
361411,
361497,
362438,
363304,
365713,
365926,
365943,
365944,
366562,
369348,
369349,
369350,
369941,
370492,
372257,
372999,
373800,
373823,
373824,
374103,
374167,
374331,
374363,
374370,
374452,
374536,
374595,
375024,
375267,
375597,
375627,
376977,
377228,
377812,
381704,
383511,
383528,
383694,
385080,
385626,
385629,
386347,
390101,
390479,
390794,
395119,
395909,
400219,
402961,
405238,
405240,
405241,
405242,
405244,
405245,
405246,
405247,
405248,
405249,
405250,
405251,
405252,
405470,
405888,
406782,
407337,
407549,
407643,
407644,
407705,
408050,
408758,
409977,
413797,
413816,
414004,
414080,
414082,
414084,
414087,
414494,
414592,
415626,
417017,
417294,
417390,
418191,
419069,
419350,
419357,
419360,
419362,
419363,
419834,
420167,
421357,
422279,
422285,
422287,
422289,
422290,
422644,
423516,
423836,
424863,
425326,
425750,
427584,
430275,
430303,
430767,
431289,
431290,
432324,
432325,
432461,
433814,
433942,
433943,
434293,
434295,
434381,
434383,
434384,
434385,
434749,
434846,
435439,
436033,
436706,
437662,
439041,
439809,
441789,
443276,
443573,
444513,
444520,
444846,
446013,
446511,
447011,
449565,
450709,
451264,
455389,
455969,
456449,
459810,
459811,
459821,
459926,
459959,
460081,
460383,
460413,
462294,
462367,
462405,
462412,
463014,
463191,
463230,
463245,
463261,
463304,
463310,
463311,
463315,
464466,
464474,
464625,
464651,
464689,
464958,
465088,
465090,
465092,
465132,
465135,
465141,
465146,
465563,
465889,
465901,
467100,
468683,
468684,
468685,
468686,
468697,
468705,
468740,
468914,
468930,
469127,
469187,
469195,
469248,
470817,
470912,
470936,
471609,
471762,
472500,
473216,
473358,
474280,
1213844,
1215762,
1216144,
1217264,
1219175,
1219237,
1219719,
1220470,
1220697,
1220704,
1221760,
1221817,
1225566,
1229473,
1230617,
1231427,
1231429,
1235670,
1239449,
1241849,
1243841,
1246101,
1246148,
1247299,
1249486,
1249567,
1249635,
1249930,
1249952,
1250069,
1250277,
1250295,
1250296,
1250297,
1250298,
1250299,
1251588,
1251800,
1251864,
1252902,
1253967,
1254087,
1258079,
1258897,
1260758,
1260922,
1262412,
1262679,
1263934,
1264308,
1264323,
1266163,
1267099,
1267103,
1267106,
1270969,
1270970,
1271093,
1271095,
1271096,
1271097,
1272347,
1273041,
1276272,
1277690,
1278273,
1278792,
1279382,
1279383,
1279384,
1279410,
1279739,
1281710,
1282132,
1286023,
1286451,
1286647,
1287469,
1288589,
1289673,
1290460,
1291033,
1291093,
1291096,
1293296,
1293363,
1293368,
1294771,
1294773,
1295347,
1298509,
1299081,
1299082,
1299856,
1301515,
1301566,
1301925,
1301996,
1305785,
1305797,
1305817,
1305818,
1305820,
1310064,
1310071,
1311702,
1314386,
},
["[DNT] Cancel Aura"] = {
279286,
289656,
305424,
306240,
306446,
308093,
313760,
317597,
325581,
331534,
333661,
337608,
338028,
339488,
340367,
340370,
340795,
342775,
347714,
351873,
356478,
369000,
369001,
369002,
369003,
369004,
398537,
399990,
424525,
426549,
452275,
453891,
453907,
455513,
458883,
465472,
467483,
467982,
471614,
472048,
1216917,
1226695,
1226938,
1235598,
1239365,
1268740,
1270374,
1270388,
1270389,
1270390,
1272291,
1284812,
1288755,
1290663,
1290693,
1291711,
1291829,
1291864,
1293595,
1294047,
1295194,
1296171,
1300592,
1302387,
1315463,
1318911,
1325498,
1325752,
},
["[DNT] Large Boat Jump"] = {
279287,
281560,
},
["[DNT] Cancel Thresher Aura"] = {
279288,
},
["[DNT] Set Proudmoore Admiralty to Friendly"] = {
279289,
},
["[DNT] Area Trigger 3"] = {
279290,
},
["[DNT] Flavor Spell"] = {
279291,
279292,
279295,
279296,
279297,
279298,
345037,
},
["[DNT] Cosmetic - Paintbrush in Mouth"] = {
279293,
},
["[DNT] Aura Test"] = {
279300,
},
["Revelar Desesperança"] = {
279301,
},
["Fúria da Serpe Gélida"] = {
279302,
279303,
279306,
279307,
371747,
410790,
1229418,
1229441,
1256635,
1256655,
1265384,
},
["Preparação da Torcanata"] = {
279304,
},
["Ranishu com Fome, Muita Fome"] = {
279305,
279310,
},
["Cachaça Voz-dos-espinhos"] = {
279308,
},
["A Vida Encontra um Meio... de Morrer!"] = {
279309,
},
["Contraespião da 7ª Legião"] = {
279311,
},
["Dar Bolo de Fruta ao Brutossauro"] = {
279312,
},
["Colheita de Cogumelo"] = {
279314,
},
["Contraespião Zandalari"] = {
279315,
279377,
279378,
279380,
},
["Gravado em Pedra, Escrito em Sangue"] = {
279316,
},
["Saindo do Controle Mesmo"] = {
279317,
279376,
},
["Vingança É um Prato que se Serve Rápido"] = {
279318,
279375,
},
["Um Apocalipse Eficiente"] = {
279319,
279374,
},
["Momento de Alívio"] = {
279320,
},
["Curve-se Perante seus Mestres"] = {
279321,
},
["Comer as Verduras"] = {
279322,
},
["Pescareia Habilidoso"] = {
279323,
},
["Campeão de Vorrik"] = {
279325,
},
["Marca Conversa com Anderson"] = {
279326,
},
["Catador das Areias"] = {
279329,
},
["Uso Inteligente de Explosivos Mecânicos"] = {
279330,
},
["These Hills Sing"] = {
279333,
},
["Cogumelos Todo Dia, o Dia Todo"] = {
279335,
},
["Enxame de Moscas"] = {
279336,
},
["A Essência Sombria da Conquista"] = {
279337,
},
["Teleporte para Stromgarde"] = {
279340,
279518,
279519,
285403,
285404,
},
["Primeiro Respondente"] = {
279341,
},
["À Beira da Ruptura"] = {
279342,
296921,
},
["+20 de Engenharia de Kul Tiraz"] = {
279347,
},
["+20 de Engenharia de Zandalar"] = {
279349,
},
["Negócios Escusos"] = {
279353,
},
["Bênção das Chuvas sobre a Angra do Facão"] = {
279358,
},
["Assistente Digitado"] = {
279359,
},
["Lendas dos Sábios das Marés"] = {
279360,
},
["Manopla Melindrosa"] = {
279361,
},
["Bomba de Esporonita"] = {
279363,
279367,
},
["Dispensa Honrosa"] = {
279364,
},
["Estilha de Azerita"] = {
279365,
},
["Fascinante"] = {
279366,
281875,
},
["Engolidor Mecanizado"] = {
279368,
},
["Baú Mortífero"] = {
279369,
},
["Tarântula Gigante"] = {
279371,
},
["Rainha Naja"] = {
279372,
},
["Montar Sabrezord"] = {
279373,
},
["Brilhante!"] = {
279379,
},
["Sensação Sinistra"] = {
279381,
},
["Teleporte para Ar'gorok"] = {
279382,
279499,
279500,
285379,
285380,
},
["NPC Ping"] = {
279383,
279384,
279385,
279386,
279571,
279599,
280759,
280760,
280761,
280762,
280763,
280764,
280765,
280766,
280767,
280768,
},
["Gorak Tul Exit [DNT]"] = {
279388,
},
["Feitiço de Reserva"] = {
279389,
279390,
279391,
279392,
279393,
279394,
279395,
},
["Backup Spell [DNT]"] = {
279396,
289658,
289659,
289660,
289661,
289875,
290835,
290864,
290871,
343462,
343463,
343464,
343465,
343466,
343467,
344621,
358665,
358666,
358667,
358668,
358669,
358670,
358671,
358672,
358673,
358674,
359066,
359067,
359068,
396940,
396941,
396942,
397028,
397029,
400068,
426816,
426861,
},
["Marcar Desbloqueio de Ícone"] = {
279398,
},
["Couro Ancestral"] = {
279399,
279400,
},
["Lançar Granada!"] = {
279404,
279409,
},
["Armadura do Beligerante Vulpera"] = {
279407,
},
["Estandarte de Batalha Voldunai"] = {
279408,
},
["Melodia Apaziguadora"] = {
279412,
},
["Front de Guerra: A Batalha por Stromgarde"] = {
279414,
279443,
},
["Frenesi da Peste"] = {
279415,
},
["Corte do Açougueiro"] = {
279416,
279426,
},
["Platissauro Perdido"] = {
279433,
},
["Crorg Bebê"] = {
279435,
},
["Ataque Inclemente"] = {
279447,
},
["Flash da Câmera"] = {
279451,
},
["Tiro Estrangulador"] = {
279452,
279453,
},
["Bocalfanje do Conquistador"] = {
279454,
},
["Mustangue das Terras Altas"] = {
279456,
},
["Mustangue das Terras Altas Domado"] = {
279457,
},
["Flauta Perdida"] = {
279458,
},
["Beleza Desconcertante"] = {
279462,
279463,
},
["Jateamento de Areia"] = {
279464,
279465,
},
["Vingador do Crepúsculo"] = {
279466,
},
["Salta-abismo Petrocórneo"] = {
279467,
},
["Canaz Eterno de Qinsho"] = {
279469,
},
["Ataques Salobros"] = {
279470,
279472,
},
["Escornante Alvapele"] = {
279474,
},
["Machado com Runas Sombrias"] = {
279479,
},
["Distúrbio Temporal"] = {
279482,
},
["Regresso"] = {
279486,
360819,
365972,
369285,
369483,
},
["Redomático 5000"] = {
279490,
},
["Dissolução"] = {
279492,
312518,
312520,
335910,
368161,
373572,
373574,
373575,
373576,
373577,
373621,
471246,
1251980,
1266147,
},
["Reproduzir Ameaça do Troll Sangrento"] = {
279493,
},
["Launch Unlock Scenario"] = {
279496,
},
["Cutucada"] = {
279508,
292181,
292191,
292192,
294932,
326640,
326643,
326664,
},
["Uma Bruxa!"] = {
279509,
279545,
},
["Tripa"] = {
279511,
279512,
1251228,
},
["Teleporte para Boralus"] = {
279520,
},
["Névoa de Sangue"] = {
279524,
279525,
1263729,
1263743,
1263752,
1263774,
},
["Rasgação Selvagem"] = {
279527,
},
["Genn"] = {
279530,
},
["Passeio Subaquático"] = {
279535,
381321,
},
["Onda de Água Salgada"] = {
279539,
279542,
279543,
},
["Golpe Ancorante"] = {
279544,
},
["Barragem Arcana"] = {
279546,
},
["Estado Visual de Sombra"] = {
279551,
},
["Juba Espessa"] = {
279552,
279555,
340605,
384721,
},
["Lâmina do Rei"] = {
279554,
},
["Escolher Pa'kul"] = {
279560,
},
["Escolher Gonk"] = {
279561,
},
["Fogo Próximo"] = {
279562,
},
["Raptor Albino Veloz"] = {
279569,
},
["Miasma Sufocante"] = {
279575,
},
["Carrapatroz Sugador"] = {
279576,
},
["Lâminas Revolventes"] = {
279581,
279582,
279584,
},
["Blooming Star Moss Visual (DNT)"] = {
279583,
280159,
},
["Blooming Star Moss Credit (DNT)"] = {
279587,
},
["Burrinho"] = {
279608,
},
["Estripacrânio"] = {
279611,
},
["Bombardear Ar'gorok"] = {
279612,
},
["Luas Gêmeas"] = {
279620,
281847,
},
["Efeito de Portal: Astranaar"] = {
279623,
},
["Portal: Astranaar"] = {
279624,
},
["Bizarrinho Felpudo"] = {
279631,
},
["Broto Aldrusiano"] = {
279638,
},
["Carrinho de Bar"] = {
279639,
281819,
},
["Espírito Vivaz"] = {
279642,
279646,
279647,
279648,
289335,
},
["Agitacaos"] = {
279643,
},
["Nazmir Raid - Disc Boss - Temp Teleport"] = {
279644,
},
["Orbe Titânico Pequenino"] = {
279657,
},
["Pow"] = {
279658,
},
["Vírus Endêmico"] = {
279660,
279661,
279662,
},
["Epidemia Contagiosa"] = {
279663,
},
["Bile Sangrenta"] = {
279664,
},
["Carregar Pedaço de Azerita"] = {
279668,
279682,
},
["Contágio Bacteriano"] = {
279669,
},
["Retalhando"] = {
279670,
420504,
},
["Blooming Siren's Sting Credit (DNT)"] = {
279676,
},
["Blooming Siren's Sting Visual (DNT)"] = {
279677,
280160,
},
["Winter's Kiss Cluster Credit (DNT)"] = {
279679,
},
["Winter's Kiss Cluster Visual (DNT)"] = {
279681,
},
["Crostento"] = {
279686,
},
["Jogar Bola"] = {
279690,
279691,
279693,
},
["Ping de PNJ"] = {
279698,
279710,
},
["Apontador Laser"] = {
279704,
279711,
279713,
312050,
340811,
},
["Raivosinho"] = {
279723,
},
["Penassuja"] = {
279724,
},
["Soar"] = {
279725,
345528,
},
["Teleporte para o Redenção do Vento (Voo Alternativo)"] = {
279727,
},
["Teleporte para o Grande Oceano (Alternativo)"] = {
279728,
},
["Evocar Guardião Elemental"] = {
279730,
279755,
279756,
279757,
},
["Preparação para a Batalha!"] = {
279737,
290165,
},
["Essência da Evocação"] = {
279740,
279758,
279764,
279792,
},
["Pergaminho das Lembranças Luxuosas"] = {
279741,
},
["Verdade Interior"] = {
279742,
},
["Energy Gain [DNT]"] = {
279747,
},
["Sair da Máquina Toupeira"] = {
279753,
288162,
},
["Camundongo Mecânico"] = {
279765,
},
["Dádiva de Ulfar"] = {
279766,
},
["Pele de Vime"] = {
279767,
},
["Tesouro do Gladiador Medonho"] = {
279772,
},
["Tesouro do Duelista Medonho"] = {
279773,
281083,
281087,
281091,
281804,
},
["Tesouro do Rival Medonho"] = {
279774,
281085,
281089,
281093,
281802,
},
["Recompensa do Desafiante Medonho"] = {
279775,
281084,
281088,
281092,
281803,
},
["Cuidar do Bosque"] = {
279778,
279779,
279793,
383193,
},
["Blocker [DNT]"] = {
279781,
279785,
397871,
397875,
399743,
411421,
419396,
},
["Arremesso de Osso"] = {
279786,
279791,
},
["Sina Rápida"] = {
279787,
279794,
279801,
279805,
},
["Meneio de Glaive"] = {
279788,
},
["Abandonar Missão: Ladrão de Cordame"] = {
279789,
},
["Tesouro do Combatente Medonho"] = {
279790,
281086,
281090,
281094,
281801,
},
["Flag Rosaline Story"] = {
279798,
279799,
},
["Vai Com Tudo"] = {
279803,
},
["Saqueador Martelo Feroz"] = {
279817,
},
["Crescimento Nutritivo"] = {
279818,
},
["Dentro do Batata"] = {
279819,
},
["Evocar Batata"] = {
279820,
},
["Raízes de Cascaferro"] = {
279821,
},
["Cavalga-grifo"] = {
279823,
},
["Armadura de Eluna"] = {
279828,
},
["Potencial Ígneo"] = {
279829,
279830,
},
["Na Mão de Donk"] = {
279832,
},
["Evocar Donk"] = {
279834,
},
["War Campaign Auto-Launch"] = {
279835,
279836,
279837,
279838,
279839,
279840,
279841,
279842,
279844,
},
["Evocar Árvore da Vida"] = {
279849,
281466,
281467,
281518,
281519,
},
["Ataque Glacial"] = {
279854,
279855,
279856,
378947,
379024,
379029,
},
["Impacto Anômalo"] = {
279867,
353398,
},
["Asacruel Cascasseca"] = {
279868,
},
["Raio Prometeus"] = {
279870,
279871,
279932,
},
["Comandante Supremo"] = {
279878,
279879,
279884,
279885,
305599,
},
["Rapidez de Torga"] = {
279882,
},
["Cerveja Glubanivela"] = {
279888,
},
["Retornar para a Muralha do Mar"] = {
279892,
},
["Launch Underwater Quests"] = {
279894,
},
["Chaves de Contenção"] = {
279898,
},
["Forma de Vime"] = {
279903,
},
["Conceder Frasco de Invisibilidade"] = {
279905,
},
["8.0 Carry Small Turtle"] = {
279906,
},
["Clarão Irruptivo"] = {
279909,
279911,
279913,
},
["Aterrissagem Forçada"] = {
279912,
},
["Golpe de Palma Aberta"] = {
279918,
279921,
279922,
392970,
392972,
392973,
},
["Desativar Cenário"] = {
279919,
279920,
},
["Vínculo Terreno"] = {
279926,
279927,
279928,
},
["Fozinho"] = {
279929,
},
["Zih'co"] = {
279930,
},
["Sporonite Bomb Achievement Credit"] = {
279931,
},
["Discordant Cadenza Trigger Aura"] = {
279933,
},
["Casquete de Braseiro"] = {
279934,
},
["Certinho"] = {
279935,
},
["Altura de Elevador"] = {
279936,
},
["Evocar Thane de Bigorna"] = {
279938,
279939,
},
["Criar Fórmula"] = {
279944,
},
["Amiguinho"] = {
279945,
},
["Oferta Irrecusável"] = {
279946,
},
["Bucho Horrendo"] = {
279963,
},
["Teleporte para a Base do Elevador"] = {
279964,
},
["Podridão Nóxia"] = {
279965,
279994,
},
["Potencializar o Coração"] = {
279969,
279970,
279971,
295708,
},
["Forma Espectral"] = {
279977,
1227721,
1229378,
},
["Máscara da Camarilha"] = {
279983,
},
["Esvaziar Saco de Alimentos"] = {
279984,
},
["Jogar Pedra Mágica e Divertida"] = {
279989,
279995,
},
["Fortalecendo o coração"] = {
279990,
280025,
280083,
280100,
280150,
280153,
280156,
280424,
},
["Potencializando o Coração de Azeroth"] = {
279991,
280026,
280029,
},
["Maldição de Sangra-coração"] = {
279997,
},
["Kul Tiras: Skip Intro"] = {
279998,
},
["Conduzindo Ritual"] = {
280004,
280067,
280068,
},
["Conduzindo Ritual: Estágio 1"] = {
280005,
},
["Conduzindo Ritual: Estágio 2"] = {
280006,
},
["Apanhador de Almas Drusto"] = {
280007,
},
["Usar Apanhador de Almas"] = {
280008,
},
["Blindagem Temperada em Chamas"] = {
280009,
},
["Agachar e Proteger-se"] = {
280014,
280169,
280170,
},
["Rasteira Ligeira"] = {
280016,
280182,
280184,
280187,
},
["Corcel Nobre"] = {
280017,
280189,
280191,
280192,
},
["Distorcer Magia"] = {
280018,
280198,
},
["Cancel Shredder Summon"] = {
280019,
},
["Dragonas Nebulosas"] = {
280020,
280199,
280200,
280201,
},
["Espírito da Matilha"] = {
280021,
280203,
280205,
},
["Poder Desesperado"] = {
280022,
280207,
280208,
},
["Momento de Glória"] = {
280023,
280209,
280210,
311203,
311206,
311207,
311209,
311302,
311303,
327193,
393899,
},
["Potencializar Coração"] = {
280028,
280102,
280442,
280584,
304787,
},
["Aura Amaciante"] = {
280030,
},
["Remove Brutosaur Food and Grant Kill Credit"] = {
280038,
280054,
280055,
},
["Corda de Rapel - Cima"] = {
280042,
},
["Rappelling Rope Beam"] = {
280043,
},
["Snake Statue [DNT]"] = {
280045,
},
["Destranca Baú"] = {
280046,
},
["Dar Melancia Primitiva ao Brutossauro"] = {
280050,
},
["Dar Espetinho de Cobra ao Brutossauro"] = {
280051,
},
["Arrefecedor do Furiafria"] = {
280053,
},
["Eco do Tempo"] = {
280057,
281224,
281225,
281629,
},
["Blindagem de Baixaforja"] = {
280058,
},
["Blindagem Rocha Negra"] = {
280059,
},
["Membro Fétido"] = {
280061,
297575,
297580,
},
["Confusão em Massa"] = {
280062,
297421,
},
["Sorte-sim de Bigode de Rato"] = {
280064,
},
["Patuá de Coelho"] = {
280065,
},
["Blocker Aura"] = {
280066,
314028,
314986,
330360,
345050,
352921,
354327,
356509,
374966,
383482,
},
["Refrigerante Primaveril"] = {
280070,
},
["Barra de Cereais Colisão"] = {
280071,
},
["Goma de Mentataque"] = {
280073,
},
["Batatinhas \"Saudáveis\""] = {
280074,
},
["Estrela de Ferro Kor'kron"] = {
280075,
280076,
},
["Desativar Badalada"] = {
280077,
},
["Desativar Lanterna"] = {
280078,
},
["Desativar Sangue"] = {
280079,
},
["Armadura de Metal Bruto"] = {
280080,
},
["Sinete Abandonado"] = {
280081,
},
["Forma de Val'kyr"] = {
280082,
},
["Gongo Cascasseca"] = {
280084,
280086,
},
["Potencialização do Coração"] = {
280087,
296483,
296764,
302907,
},
["Firelands Lava Visual DNT"] = {
280090,
},
["Luneta Engenhosa"] = {
280091,
},
["Aumento de Nível de Item do Coração de Azeroth"] = {
280094,
295717,
295720,
},
["Teleportar para Repreensão da Talanji"] = {
280096,
},
["Ping Vulpera Boss Fight Allies - Start Fight"] = {
280099,
},
["Kelsey Chega"] = {
280103,
},
["Feitiço de Rastreamento"] = {
280105,
},
["Bruma da Vinculação Anímica"] = {
280106,
281123,
297160,
},
["Missão"] = {
280108,
292255,
292256,
292257,
292258,
292259,
292699,
292710,
292858,
292859,
292866,
292867,
295597,
295632,
295633,
295635,
295636,
295924,
295925,
295926,
296487,
296488,
296489,
296490,
296491,
296606,
296607,
296608,
296609,
296610,
296699,
296703,
296710,
296711,
296906,
296907,
296908,
304858,
304874,
304892,
304958,
304960,
304961,
304962,
304963,
304964,
304965,
304990,
305077,
305078,
305079,
305080,
305081,
305589,
305910,
306647,
306649,
306650,
306651,
306658,
306669,
307246,
307247,
307248,
307249,
307841,
308399,
309565,
309663,
309735,
309788,
310027,
310384,
310460,
387574,
398564,
398565,
398567,
398568,
398569,
398570,
405128,
405129,
405130,
405132,
405133,
405135,
456530,
},
["Bandeira de Rastreamento"] = {
280114,
1260255,
},
["Chave de Cela Descartada"] = {
280118,
280124,
},
["Fantasia de Kovork"] = {
280121,
},
["Máquinas de guerra"] = {
280125,
},
["Chega Disso"] = {
280128,
280211,
280212,
},
["8.0 Fishmonger - Fish and Scroll"] = {
280129,
},
["Falcão Adestrado"] = {
280130,
},
["Evocar Kelsey"] = {
280131,
311852,
},
["Morrião de Molok"] = {
280133,
},
["Cerveja Clarão de Fogo"] = {
280134,
},
["Asas de Ferro"] = {
280135,
280136,
},
["Evocar Canhão Sethrak"] = {
280145,
},
["Dunetídeo"] = {
280151,
},
["Pergaminho Sangra-coração"] = {
280152,
280158,
},
["Abelhão"] = {
280157,
},
["Council of Captains Intro Conversation"] = {
280162,
},
["Barragem de Muitas Bombas"] = {
280163,
280662,
280663,
280984,
282825,
},
["Amuleto de Vime"] = {
280164,
280171,
289319,
289320,
289327,
},
["Rotosserra Inflável Pirotequicante"] = {
280168,
},
["Cauterizador Automático"] = {
280172,
},
["Capacitador de Centelhas Sinápticas"] = {
280174,
},
["Dispositivo de Normalização Relacional"] = {
280178,
},
["Gerar Destroços"] = {
280179,
280180,
469300,
469323,
},
["Unidade Absorvotrônica"] = {
280181,
280660,
280661,
},
["Torrezinha de Cerco"] = {
280185,
},
["Maquininha de Guerra"] = {
280188,
},
["Torre de Cerco de Brinquedo"] = {
280190,
},
["Cosmetic - SitGround and Drink Breakable (Vulpera Gourd)"] = {
280194,
},
["Máquina de Guerra de Brinquedo"] = {
280196,
},
["Teleporte para Chamado de Gral"] = {
280215,
},
["Saquear Azerita"] = {
280216,
},
["Trocar Especialização de Item Potencializado com Azerita"] = {
280220,
},
["Teleporte para Porto de Boralus"] = {
280222,
},
["Remover Evocação de Ave"] = {
280225,
},
["Teleporte para Porto de Zandalar"] = {
280228,
289902,
293685,
},
["Remover Ave"] = {
280239,
},
["Apocalipse Eficiente"] = {
280267,
280268,
280269,
},
["Golpe Furioso Aprimorado"] = {
280270,
383854,
},
["Bruxalsicha"] = {
280271,
280276,
},
["Disparar Fogos de Artifício"] = {
280277,
280278,
},
["Aura Revitalizante"] = {
280279,
},
["Bruxalsicha Sangra-coração"] = {
280282,
},
["Adaga nas Costas"] = {
280284,
280285,
280286,
},
["Revanche Imediata"] = {
280288,
280289,
280290,
280291,
},
["Sailor Interact"] = {
280300,
},
["Send Event - Meerah + Kiro Leave Vorrik's Sanctum"] = {
280305,
},
["Tambor Ritual de Umtripa"] = {
280308,
},
["Obliterar Fogo-fátuo"] = {
280309,
},
["Criar Filhotinho de Vime"] = {
280310,
},
["Mordida Escurecida"] = {
280311,
},
["Council of Captains Outro Conversation"] = {
280314,
280341,
280342,
},
["Don't Stalk Me"] = {
280315,
280318,
280319,
280339,
280343,
280344,
},
["Nathaniel Test FullScreen FX"] = {
280316,
},
["Garrote - Silence"] = {
280322,
},
["Explodanador 5000"] = {
280327,
280328,
280329,
},
["Filhote de Helióscamo"] = {
280331,
},
["Escavador Pedra-sangrenta"] = {
280332,
},
["Bezerrinho Almiscarisco"] = {
280334,
},
["Salconcha Jovem"] = {
280335,
},
["Filhote de Kunchong"] = {
280336,
},
["Correondas de Luz Fria"] = {
280337,
},
["Sugador Voru'kar"] = {
280338,
},
["Vulpera Kid - Helmet"] = {
280349,
},
["Destruição Espiritual"] = {
280358,
},
["Possessão Fantasmagórica"] = {
280360,
},
["Remover Possessão Fantasmagórica"] = {
280364,
},
["Camarada de Armas"] = {
280366,
280376,
417887,
},
["Kill Credit: Event Complete"] = {
280374,
},
["Akunda's Bite Cluster Credit (DNT)"] = {
280377,
},
["Akunda's Bite Cluster Visual (DNT)"] = {
280379,
},
["Impacto Trovejante"] = {
280380,
280383,
280384,
297455,
297457,
297466,
386410,
389313,
390745,
392576,
420966,
435222,
435607,
435615,
436793,
},
["Feixe da Possessão Fantasmagórica"] = {
280388,
},
["Cosmetic - Void Tendrils"] = {
280390,
},
["Cutelo de Carne"] = {
280392,
},
["Jaka está Perto"] = {
280395,
},
["Kultirando Onda na Pista de Dança"] = {
280401,
280535,
280537,
280538,
},
["Possuindo"] = {
280406,
},
["Rito de Sangue"] = {
280407,
280408,
280409,
},
["Incitar a Matilha"] = {
280410,
280411,
280412,
280413,
},
["Tradição dos Mag'har"] = {
280416,
},
["Tradição dos Ferro Negro"] = {
280417,
},
["Saraivada de Azerita"] = {
280418,
280437,
280612,
280613,
288144,
288145,
},
["Consertar Bigorna Negra"] = {
280420,
},
["Pavor Esmagador"] = {
280422,
281439,
351117,
351118,
357886,
},
["Monstruosidade Macabra"] = {
280428,
},
["Turbilhão de Areia"] = {
280429,
280432,
280433,
366091,
366092,
366097,
},
["Liberar Coração de Azeroth"] = {
280431,
},
["Ruína do Rei Drusto"] = {
280434,
280435,
280445,
280446,
},
["Ping Cogbutton"] = {
280438,
},
["Navio no Horizonte"] = {
280448,
280449,
},
["Deslizando com estilo"] = {
280456,
},
["Estilo Congelado"] = {
280457,
},
["Sapatos escorregadios"] = {
280458,
},
["Teleport to the Wind's Redemption (Deck)"] = {
280459,
},
["Orbe da Harmonia"] = {
280461,
280490,
},
["Onda Sagrada"] = {
280462,
393811,
456100,
456940,
},
["Carregando Glaive"] = {
280464,
},
["Definir Energia"] = {
280465,
},
["Corrida de Treino"] = {
280466,
},
["Last Stand: Krennan Aranas Guardian Aura - Bug fix WOW8-28953"] = {
280468,
},
["Requer Lamento da Banshee"] = {
280477,
},
["Definir Energia como 0"] = {
280479,
},
["Missão RP"] = {
280480,
},
["Cortar o Baralho"] = {
280487,
},
["Glaive Perfurante"] = {
280488,
},
["Contador da Competição Dragonesa"] = {
280498,
},
["Drag Race Credit"] = {
280499,
},
["Aparência de Umbric"] = {
280511,
},
["Movimento de Cabeça"] = {
280515,
},
["Reaprender Técnicas de Herborismo"] = {
280517,
},
["Reaprender Técnicas de Mineração"] = {
280519,
},
["Reaprender Técnicas de Esfolamento"] = {
280520,
},
["Espeto do Infortúnio"] = {
280521,
},
["Selo Sinistro"] = {
280523,
},
["Terror Iminente"] = {
280525,
280526,
},
["World - Generic (Cut to Black - 5 seconds)"] = {
280527,
},
["Segurar Xícara Kultirena"] = {
280529,
},
["Teleporte de Umbric"] = {
280536,
},
["Pelego Reforçado"] = {
280541,
},
["Palmilha Passo-leve"] = {
280542,
},
["Blindagem de Aço Forjado"] = {
280543,
},
["Espinhos com Molas"] = {
280544,
280545,
},
["Runas Enfeitiçadas"] = {
280546,
},
["Pingente de Concha Arco-íris"] = {
280547,
},
["Atacar Inimigo Próximo"] = {
280548,
},
["Fórmula da Capacidade"] = {
280549,
},
["Definir Vida (Aleatória de 30% a 55%)"] = {
280552,
},
["Blindagem Resistente"] = {
280553,
},
["Arquivo dos Titãs"] = {
280555,
280708,
280709,
},
["Matriz de Laser"] = {
280559,
280702,
280703,
280705,
280706,
280707,
},
["Abyssal Scepter Preview"] = {
280562,
},
["Sobreposição de Cor de Energia"] = {
280563,
},
["Ordem de Bicada"] = {
280564,
},
["Um Butim Bunitinho"] = {
280566,
281850,
281852,
281986,
},
["Sequência de Recriação"] = {
280573,
281237,
},
["Morte de Queimacéu"] = {
280575,
280576,
280589,
},
["Glória em Combate"] = {
280577,
280778,
280780,
},
["Credit - Bloodfly"] = {
280578,
},
["Fúria Retaliatória"] = {
280579,
280785,
280787,
280788,
},
["Força Combinada"] = {
280580,
280848,
},
["Vontade Coletiva"] = {
280581,
280830,
280837,
},
["Concentração no Campo de Batalha"] = {
280582,
280816,
280817,
282724,
},
["Arremessar Garrafas"] = {
280585,
280586,
},
["Todas as Tochas Acesas"] = {
280592,
281061,
},
["Ajuste da Tocha"] = {
280593,
280594,
280595,
281039,
},
["Determinação de Sylvana"] = {
280598,
280806,
280809,
280810,
},
["Evocar Sábio das Marés"] = {
280599,
280600,
},
["Verificar Singularidade"] = {
280608,
352230,
},
["Cabeça d'Água"] = {
280614,
280615,
390290,
},
["Saltador Molagrenagem"] = {
280617,
},
["Sangrinante Inchado"] = {
280618,
},
["Poder do Libertador"] = {
280623,
280851,
280852,
},
["Última Dádiva"] = {
280624,
280860,
280861,
280862,
},
["Juntos Somos Mais Fortes"] = {
280625,
280865,
},
["Todos Juntos"] = {
280626,
280856,
280858,
},
["Precisão no Campo de Batalha"] = {
280627,
280854,
280855,
282720,
},
["Dedicação de Anduin"] = {
280628,
280872,
280874,
280876,
},
["Vela de Ceracerda"] = {
280632,
},
["Chocalhídea"] = {
280635,
},
["Especial de Sucatópolis"] = {
280639,
},
["Goblinídeos Paradores de Coração"] = {
280640,
},
["Visão do Tempo"] = {
280641,
},
["Acréscimo de Normalização"] = {
280653,
},
["Decréscimo de Normalização"] = {
280654,
},
["Bobina de Centelhas"] = {
280655,
280846,
280847,
},
["R.I.P."] = {
280656,
},
["9.0 Blacksmithing - Crafted Reagent 08"] = {
280657,
},
["C.U.R.A."] = {
280658,
},
["9.0 Blacksmithing - Crafted Reagent 07"] = {
280659,
},
["Canalização Lunar"] = {
280664,
286743,
},
["Harbor Cannon Fire Cosmetic"] = {
280665,
280666,
280995,
},
["Harbor Azerite Cannon Fire Cosmetic"] = {
280667,
280668,
281013,
},
["Azerite Kill Credit"] = {
280669,
},
["Conhecimento do Almanaque das Abelhas de Outrora"] = {
280670,
},
["Cota de Ferro Barbaresca"] = {
280671,
},
["Olho Crítico de Landoi"] = {
280672,
},
["Guarda Cuidadosa"] = {
280675,
},
["Dungeon Intro"] = {
280680,
280685,
},
["Boss 3 Defeated"] = {
280681,
280686,
},
["Boss 4 Intro"] = {
280682,
280687,
},
["Boss 3 Intro"] = {
280683,
280688,
},
["Boss 4 Defeated"] = {
280684,
280689,
},
["INTERNAL BOT - 2 Minute Drain"] = {
280701,
},
["Shurikens Ocultos"] = {
280717,
},
["Técnica Secreta"] = {
280719,
280720,
281786,
282438,
282439,
282440,
282448,
282449,
282480,
1269560,
1269663,
1305994,
},
["Saída de Regresso"] = {
280726,
},
["Cascobaldo"] = {
280727,
},
["Senhor Picada"] = {
280728,
},
["Gadanhovil Frenético"] = {
280729,
},
["Ginete Brioso"] = {
280730,
},
["Legion Legendary - Increase Damage Done"] = {
280737,
},
["Legion Legendary - Reduces Damage Taken"] = {
280738,
},
["Legion Legendary - Increase Healing Done"] = {
280739,
},
["Legion Legendary - Increase Healing Done and Damage Done"] = {
280740,
},
["Legion Legendary - Reduce Damage Taken and Increase Damage Done"] = {
280741,
},
["Backup Spell"] = {
280758,
},
["Riding Transport"] = {
280781,
},
["Invasion"] = {
280793,
280801,
280802,
280807,
280823,
280826,
280831,
280832,
280838,
280839,
},
["Ascensão Sombria"] = {
280800,
313264,
314312,
391109,
},
["Prendendo..."] = {
280825,
},
["Estandarte de Guerra do Herói de Orgrimmar"] = {
280827,
},
["Estandarte de Guerra do Campeão de Ventobravo"] = {
280828,
},
["Recuperando..."] = {
280834,
375339,
415332,
415333,
415334,
},
["Sabotando..."] = {
280835,
},
["Ping Summons - Abandon Bombing Run"] = {
280836,
},
["Poder dos Orcs"] = {
280841,
},
["Poder dos Trolls"] = {
280842,
},
["Poder dos Taurens"] = {
280843,
},
["Poder dos Sin'dorei"] = {
280845,
},
["Personal Clone Desummon"] = {
280853,
},
["Spinning Dazar'alor Disk Scene"] = {
280857,
},
["Força dos Humanos"] = {
280866,
},
["Força dos Elfos Noturnos"] = {
280867,
},
["Força dos Anões"] = {
280868,
},
["Força dos Draeneis"] = {
280869,
},
["Força dos Gnomos"] = {
280870,
},
["Contos dos Loas"] = {
280875,
280878,
280881,
280882,
280883,
280884,
280885,
280886,
280894,
280895,
280896,
280897,
280898,
280899,
280900,
},
["Inv"] = {
280903,
},
["Enter Mole Machine"] = {
280928,
},
["Reverse Cast Ride Seat 1"] = {
280937,
280938,
280963,
280964,
280965,
280966,
280967,
280968,
280969,
280970,
280971,
280972,
280973,
280974,
280975,
280976,
280977,
280978,
280979,
281699,
},
["Barrage Of Many Bombs - Random (DNT)"] = {
280983,
},
["Foi Mal Aí"] = {
280985,
281414,
},
["[DNT] Gryphon Ride"] = {
280989,
},
["Taloc Effects [DNT]"] = {
281003,
},
["Last Chance at Humanity: Despawn Personal Summons - Extended fix for WOW8-28953 [DNT]"] = {
281009,
},
["[DNT] Azerite Powder Keg"] = {
281011,
},
["[DNT] Keg Drop"] = {
281021,
281022,
},
["Raiva Diminui"] = {
281038,
},
["Ginete Forjado em Sangue Prestigioso"] = {
281044,
},
["Launch Quest (DNT)"] = {
281050,
1242034,
},
["[DNT] Fallhaven Scene"] = {
281051,
281070,
281071,
},
["Pular"] = {
281052,
281550,
281553,
430573,
431862,
433234,
441302,
443079,
449881,
457187,
1238166,
1238859,
1241151,
1243092,
1282099,
1290318,
1290320,
1310154,
1311657,
},
["[DNT] Raptari Rider"] = {
281054,
281060,
},
["Despawn Personal Phase: Out Like Flynn"] = {
281062,
},
["[DNT] Brannon is Near"] = {
281072,
},
["Sinalizador do Marinheiro"] = {
281073,
},
["Usar o Patuá de Controle Maior"] = {
281095,
},
["Engenhoca Instável"] = {
281104,
},
["Love Heart - Generic"] = {
281108,
},
["[DNT] Return to Play Area"] = {
281111,
281112,
341769,
341772,
342199,
342200,
},
["[DNT] Reset Ping"] = {
281113,
281212,
328163,
387567,
},
["Controle da Aliança"] = {
281114,
281115,
},
["Controle da Horda"] = {
281116,
281117,
},
["Mole Machine DNT"] = {
281124,
},
["Espírito dos Kaldorei"] = {
281126,
},
["[DNT] Revenant Inactive"] = {
281127,
},
["Moeda de Oito"] = {
281128,
290479,
},
["Hezrel Message to Talanji (DNT)"] = {
281132,
},
["Azerite Wound (DNT)"] = {
281136,
},
["Foolish Endeavors: Quest Abandon [DNT]"] = {
281137,
},
["[DNT]Cancel Cannon Aura"] = {
281138,
},
["[DNT] Move Quest Abandoned"] = {
281142,
},
["[DNT] Shell Game Match Sound"] = {
281147,
},
["Ettin - Client Scene - DNT"] = {
281148,
},
["Fogo Grande (Cosmético)"] = {
281157,
},
["Remessa de Suprimentos JxJ Aberta - Vitória da Horda"] = {
281158,
397378,
440547,
},
["Remessa de Suprimentos JxJ Aberta - Vitória da Aliança"] = {
281159,
397377,
440545,
},
["[DNT] Event - Winston Fly In - TSH"] = {
281162,
},
["Explosões de Navio"] = {
281163,
},
["8.0 PVP - End of Rated Match - Bonus Roll Prompt - Dread Gladiator's Gear"] = {
281164,
285666,
285668,
},
["8.0 PVP - End of Rated Match - Bonus Roll - Dread Gladiator's Gear"] = {
281166,
285665,
285667,
},
["Throw Paper Zeppelin"] = {
281169,
},
["Mission Improbable: Krokk Guardian Aura"] = {
281172,
},
["Evocar Voz-dos-espinhos"] = {
281173,
},
["[DNT] Norwington Aura"] = {
281175,
},
["Evocar Protetor Altamontês"] = {
281176,
},
["Tormento de G'huun"] = {
281181,
},
["Quest Complete: Loaded For Bear"] = {
281183,
},
["Azerite Wound Force Cast (DNT)"] = {
281185,
},
["Treinamento de Escornante - Evocar Veículo"] = {
281189,
},
["Galhardete Glorioso"] = {
281194,
281215,
281216,
412524,
},
["[DNT] Ping Witches"] = {
281198,
},
["Force Low LOD (Do Not Translate, No Display)"] = {
281206,
},
["Lil' Siege Tower Attack (DNT)"] = {
281220,
},
["Lil' Siege Tower Focus (DNT)"] = {
281221,
},
["Lil' Siege Tower (DNT)"] = {
281222,
},
["Cosmetic - On Fire (DNT)"] = {
281226,
},
["Tesouro Banana"] = {
281227,
},
["Vagonete de Alfanjes"] = {
281228,
},
["Cerveja Dentenegro"] = {
281229,
},
["Banquete de Arlão"] = {
281230,
},
["Maestria da Bruma"] = {
281231,
},
["Lil' War Machine Attack (DNT)"] = {
281232,
},
["Lil' War Machine Focus (DNT)"] = {
281233,
},
["Lil' War Machine (DNT)"] = {
281234,
},
["[DNT] Transition"] = {
281235,
432571,
444002,
},
["Lil' Siege Tower Pet Death (DNT)"] = {
281236,
},
["Pouso Veloz"] = {
281240,
281413,
},
["Gosto Exótico"] = {
281241,
},
["Suicide (DNT)"] = {
281243,
},
["[DNT] Use Abilities Check"] = {
281244,
},
["[DNT] Use Abilities Allowed"] = {
281245,
},
["Despawn Spirits"] = {
281246,
},
["[DNT] Cancel Abilities Allowed Aura"] = {
281250,
},
["Can't See Falstad (DNT)"] = {
281251,
281252,
},
["Test Spell Token - Enchantment (DNT)"] = {
281260,
},
["Embaixador Ogro"] = {
281266,
},
["Fogão a Óleo Yaungol"] = {
281286,
},
["Globo de Luz Jinyu"] = {
281288,
},
["Reproduzir Cena: Piratas Recuam"] = {
281292,
},
["[DNT] The Secret Weapon"] = {
281294,
},
["Disfarce de Trogg"] = {
281298,
},
["Crédito de Fetiche Pequeno"] = {
281299,
},
["Hozen Por Perto"] = {
281302,
},
["Máscara de Macaco Esquelético"] = {
281303,
},
["Criar Banana Perfeitamente Madura"] = {
281306,
},
["Pré-carregar Fase Pessoal"] = {
281307,
473639,
},
["Remover Fase Pessoal"] = {
281308,
284079,
313650,
353002,
364970,
365083,
},
["Teste Doug - Alvoroço"] = {
281316,
},
["[DNT] Blood Gate Cinematic"] = {
281321,
},
["Cancel Client Scene (DNT)"] = {
281322,
},
["Vigor dos Ventos Mercantes"] = {
281329,
},
["Cena: Fuga de Barco Estilo Filinto"] = {
281331,
},
["Baú Mortífero: Ocultar Chumbada"] = {
281333,
},
["Conversation: Post Movie (Tides of War)"] = {
281343,
},
["Trash Event Outro Conversation"] = {
281345,
281346,
},
["Achievement Complete [DNT]"] = {
281363,
315703,
315704,
315705,
315706,
315707,
315708,
316199,
316201,
316202,
316203,
316204,
316205,
316206,
316207,
316208,
316209,
316332,
316333,
317515,
317516,
317517,
317518,
317519,
1228445,
1228447,
1228452,
1228459,
1228466,
1229079,
1229080,
1229161,
1229163,
1229164,
1229398,
1229399,
1229400,
1229401,
1229404,
1229410,
1229411,
1229413,
1229415,
1229417,
1229419,
1229420,
1229428,
1229429,
1229431,
1229434,
1229435,
1229436,
1229438,
1229439,
1229440,
1229471,
1229701,
1229710,
1229712,
1230561,
1230562,
},
["Player Catcher: Teleport to Stormwind Keep"] = {
281364,
},
["Admirador"] = {
281372,
},
["On Jaina's Ship"] = {
281378,
},
["Cleanup: Loaded For Bear"] = {
281379,
},
["Farmhand Cleanup"] = {
281380,
},
["[DNT] Alpha State 0%"] = {
281387,
},
["Tempos e Medidas"] = {
281390,
},
["Eco Drusto"] = {
281392,
},
["Evento"] = {
281395,
308214,
442739,
1230108,
},
["Portal: Dazar'alor"] = {
281402,
},
["Teleporte: Dazar'alor"] = {
281404,
289283,
},
["Efeito de Portal: Boralus"] = {
281405,
},
["Efeito do Portal: Dazar'alor"] = {
281406,
},
["Battleboar Cleanup"] = {
281408,
},
["Cancelar Conversa"] = {
281418,
316827,
318202,
335397,
339271,
339496,
348222,
349051,
349205,
367242,
411291,
411295,
414472,
419702,
428462,
428463,
428602,
464608,
466104,
1241469,
1246842,
1265379,
},
["Vinculação"] = {
281423,
285939,
285954,
335729,
335731,
335795,
335796,
335844,
335847,
335981,
336858,
337304,
337305,
348587,
348588,
348595,
348596,
},
["Veículo - Mudar para Assento 1"] = {
281427,
},
["Destino da Investida com Salto"] = {
281430,
281431,
285890,
351891,
355946,
355952,
1245709,
},
["[DNT] Phase"] = {
281435,
410914,
410915,
411025,
411028,
411032,
411034,
411043,
411044,
411148,
411151,
465784,
1224557,
1245120,
1245138,
1253532,
1265126,
1265349,
1283800,
},
["[DNT] Area Trigger 2"] = {
281436,
},
["[DNT] Area Trigger 1"] = {
281437,
},
["[DNT] Cancel Aura - Phase"] = {
281443,
},
["Nothing"] = {
281447,
},
["Espíritos Benevolentes"] = {
281470,
},
["[DNT] Validated Quest Accept"] = {
281471,
},
["[DNT] Send Event Summon Boat"] = {
281477,
},
["[DNT] Malfurion Arrival"] = {
281478,
},
["[DNT] Boat to Fate's End Exclusion Aura"] = {
281480,
},
["[DNT] Boat to Fate's End Exclusion Aura Cancel and Update"] = {
281481,
},
["Reverberar"] = {
281482,
},
["Client Scene - DNT"] = {
281485,
281486,
281505,
},
["[DNT] Escape Fate's End"] = {
281487,
},
["[DNT] Clear Quest"] = {
281489,
1247659,
1251769,
1252221,
},
["Detonação!"] = {
281510,
},
["Catalisador Instável"] = {
281514,
281515,
281516,
281517,
},
["Uldir Control Node - 01"] = {
281523,
},
["Uldir Control Node - 02"] = {
281524,
},
["Uldir Control Node - 03"] = {
281525,
},
["Launch Quest Aura"] = {
281530,
281531,
349791,
},
["[DNT] Viq'Goth Attack Scene"] = {
281533,
},
["Cabeça Falante"] = {
281535,
281536,
1232168,
1232306,
1232307,
1232308,
},
["[DNT] Trogg Attack Scene"] = {
281537,
},
["[DNT] Trogg Defeat Scene"] = {
281538,
},
["[DNT] Play RTC: SLC"] = {
281540,
281612,
},
["Aprimoramento de Processo"] = {
281543,
281797,
},
["Escrutínio de Landoi"] = {
281544,
281545,
},
["Epifania de Landoi"] = {
281546,
},
["Grande Compilação do Choque Meridiânico"] = {
281547,
},
["Carroça Carniceira"] = {
281554,
},
["Não Contestada"] = {
281561,
},
["Zul Spawn"] = {
281562,
},
["[DNT] The Start of Something Good"] = {
281569,
},
["Elric Whalgrene Spawn (DNT)"] = {
281571,
},
["[DNT] Carrying Azerite"] = {
281572,
},
["[DNT] Interact"] = {
281575,
283855,
283856,
283857,
283858,
283859,
285447,
285449,
285450,
285456,
285458,
286153,
432693,
432862,
434322,
434325,
434327,
434330,
434627,
434628,
434630,
454561,
454562,
454563,
454565,
454566,
455218,
455355,
455358,
455365,
461454,
462497,
1307011,
1307260,
},
["Aprender Desbravador de Battle for Azeroth"] = {
281577,
284751,
},
["Blood Screen Effect"] = {
281578,
},
["Clear the Deck"] = {
281579,
},
["Start Shell Game [DNT]"] = {
281580,
},
["Adicionando"] = {
281581,
417162,
417164,
417165,
417169,
456535,
456550,
456551,
456552,
456553,
456554,
456555,
456556,
456557,
456558,
456559,
456560,
456561,
456957,
456958,
456959,
456960,
456962,
456963,
456965,
456966,
456967,
456969,
456970,
456971,
456972,
456979,
456980,
456981,
456982,
456983,
456984,
456987,
456988,
456989,
456990,
456991,
456993,
456994,
456995,
456996,
456997,
456998,
456999,
457001,
457002,
457003,
457004,
457005,
457006,
457007,
457008,
464725,
464726,
464727,
474559,
474561,
474562,
474563,
474572,
474573,
474574,
474576,
474577,
474578,
474579,
474580,
474581,
474582,
474583,
474584,
474585,
474586,
474587,
474588,
474589,
474590,
474591,
474592,
474593,
474594,
474595,
474596,
474599,
474600,
474601,
474605,
474606,
474607,
474608,
474609,
474610,
474611,
474612,
474613,
474614,
474615,
474616,
474617,
474618,
474619,
474620,
474621,
474622,
474623,
474624,
474625,
474626,
474627,
474628,
474629,
1224959,
1224961,
1224962,
1224963,
1224964,
1224965,
1224967,
1224968,
1224970,
1224972,
1224973,
1224974,
1224978,
1224979,
1224981,
1224982,
1224983,
1224985,
1224988,
1224989,
1224990,
1224991,
1224993,
1224994,
1224995,
1224996,
1224998,
1225000,
1225001,
1225061,
1225062,
1225063,
1225064,
1225065,
1225066,
1225067,
1225068,
1225069,
1225070,
1225072,
1225073,
1225076,
1225077,
1225079,
1225080,
1225081,
1225082,
1225083,
1225084,
1225085,
1225087,
1225088,
1225089,
1225090,
1225091,
1225092,
1225093,
1248523,
1248525,
1248526,
1248527,
1248529,
1248531,
1248532,
1248551,
1248552,
1248553,
1248554,
1248555,
1248556,
1248557,
1248558,
1248559,
1248560,
1248561,
1248562,
1248564,
1248565,
1248566,
1248577,
1248578,
1248579,
1248580,
1248581,
1248582,
1248583,
1248584,
1248585,
1248586,
1248587,
1248588,
1248589,
1248590,
1248591,
1248592,
1248593,
1248594,
1256170,
1261812,
1261816,
1261817,
1261818,
1262069,
1262070,
1262071,
1262072,
1262113,
1262186,
1262188,
1262189,
1262268,
1262270,
1262271,
1262272,
1283695,
1288603,
1288604,
1288605,
1288606,
1288609,
1288610,
1288611,
1288612,
1288613,
1288614,
1288615,
1288616,
1288617,
1288618,
1288619,
1288620,
1314571,
1314982,
1315161,
1315163,
1315173,
1315184,
1315186,
1315188,
},
["Recrutar Brutos"] = {
281582,
},
["Nazmir Stairs Scene"] = {
281583,
},
["BFA Launch Patch Magni Quest Launch"] = {
281585,
},
["Lança-machado da Horda"] = {
281594,
281596,
},
["Acabou o Show!"] = {
281601,
281602,
281603,
},
["Torre Primacial"] = {
281613,
},
["Ping Priscilla Outro"] = {
281622,
},
["Carry Goat (DNT)"] = {
281628,
},
["Drop Goat (DNT)"] = {
281630,
281631,
},
["Garçom"] = {
281632,
},
["Anduin Throne Sit"] = {
281643,
},
["Essência Belinata"] = {
281648,
281727,
281728,
281729,
281730,
281737,
281740,
281741,
281742,
281743,
281750,
281751,
281752,
281753,
281754,
281765,
281766,
281767,
281768,
281769,
281770,
281771,
281772,
281773,
281774,
283435,
283436,
283437,
283438,
283439,
283446,
283447,
283448,
283449,
283450,
283479,
283480,
283481,
283482,
283483,
283484,
283485,
283486,
283487,
283488,
285997,
286066,
286067,
286068,
286069,
296822,
306009,
306014,
306016,
306017,
306018,
306029,
306030,
306031,
306032,
306033,
306039,
306040,
306041,
306042,
306043,
306049,
306050,
306051,
306052,
306053,
306059,
306060,
306061,
306062,
306063,
308248,
308269,
309909,
309910,
309911,
309912,
309913,
309919,
309920,
309921,
309922,
309923,
309940,
309941,
309942,
309943,
309944,
},
["[DNT] Send Event"] = {
281650,
287587,
289504,
299684,
299691,
305376,
311606,
315059,
318302,
318304,
320710,
320722,
320744,
321151,
321798,
330501,
330535,
332288,
333034,
333195,
333308,
333664,
333849,
334024,
335201,
335781,
340789,
343865,
343879,
343920,
344377,
346473,
359151,
373855,
385681,
404469,
405635,
405636,
417025,
418109,
419461,
420037,
424307,
424309,
430530,
430630,
430955,
431216,
432360,
432456,
432553,
434393,
434498,
434881,
434915,
435013,
436042,
436046,
443646,
443941,
446754,
448240,
455383,
461485,
461491,
464982,
466046,
468118,
469245,
470234,
472001,
472606,
472607,
472673,
472877,
473830,
473907,
474660,
474673,
1224550,
1225417,
1226812,
1227915,
1227933,
1228160,
1231369,
1231457,
1231461,
1231464,
1234327,
1234349,
1236930,
1237311,
1241824,
1242506,
1242667,
1242888,
1251333,
1252426,
1259080,
1259081,
1261269,
1261270,
1261271,
1261272,
1261273,
1261274,
1264119,
1264759,
1265124,
1265757,
1266769,
1270269,
1277660,
1277678,
1277746,
1277834,
1278234,
1281424,
1281425,
1281427,
1281428,
1281429,
1282222,
1282573,
1285920,
1289668,
1293761,
1293999,
1296488,
1296524,
1297410,
1318288,
1323977,
},
["Soldado Raso da Aliança"] = {
281653,
281656,
},
["Carabineiro da Aliança"] = {
281658,
281660,
},
["Sacerdote da Aliança"] = {
281662,
281664,
},
["Cavaleiro da Aliança"] = {
281666,
281668,
},
["Recrutar Tropas"] = {
281669,
},
["[DNT] Finale Summons"] = {
281673,
281674,
281675,
281676,
281677,
281678,
281679,
281680,
281682,
281683,
281684,
281685,
281686,
281687,
281688,
281805,
},
["Cosmetic Scene - Ships Attacking Daelin's Gate"] = {
281681,
},
["Boneco Punho de Prata"] = {
281695,
},
["Fail Quest \"Cities in Dust\" [DNT]"] = {
281701,
},
["Escudo das Tempestades Rodopiantes"] = {
281702,
},
["Zul Jump Pad Visual [DNT]"] = {
281703,
},
["Essência Belicosa"] = {
281708,
281731,
281732,
281733,
281734,
281745,
281746,
281747,
281748,
281749,
281755,
281756,
281757,
281758,
281759,
281760,
281761,
281762,
281763,
281764,
281775,
281776,
281777,
281778,
281779,
283452,
283453,
283454,
283456,
283457,
283463,
283464,
283465,
283466,
283467,
283468,
283469,
283470,
283471,
283472,
283473,
283474,
283475,
283477,
283478,
286022,
286024,
286070,
286071,
286072,
286073,
286074,
288770,
288771,
306013,
306019,
306021,
306022,
306023,
306034,
306035,
306036,
306037,
306038,
306044,
306045,
306046,
306047,
306048,
306054,
306055,
306056,
306057,
306058,
306064,
306065,
306066,
306067,
306068,
306104,
306105,
309914,
309915,
309916,
309917,
309918,
309924,
309925,
309926,
309927,
309928,
309945,
309946,
309947,
309948,
309949,
311093,
311094,
},
["Rastreador de Morte de Geodo de Trílio"] = {
281709,
},
["Force Cast Fail State Spells [DNT]"] = {
281710,
},
["Corte da Morte"] = {
281711,
281712,
},
["Recompensa da Morte"] = {
281713,
},
["Bile Torpe"] = {
281720,
281721,
},
["Brisa do Mar"] = {
281723,
281724,
},
["Espanares do Capitão"] = {
281725,
},
["Cinturão Encadeado de Âncora"] = {
281726,
},
["Inquietude"] = {
281735,
281736,
281738,
281739,
281744,
},
["Flask of Invisibility (DNT)"] = {
281790,
},
["Módulo de Precisão"] = {
281791,
},
["Capacitor de Iteração"] = {
281792,
},
["Play Music (DNT)"] = {
281793,
290710,
290713,
290715,
290716,
291105,
294681,
318226,
318229,
318230,
318231,
318232,
359038,
369013,
373278,
388457,
407783,
413384,
413389,
413390,
425238,
464260,
},
["Treco da Eficiência"] = {
281794,
},
["Circuito Adaptativo"] = {
281795,
},
["\"Cities in Dust\" Quest Accept [DNT]"] = {
281811,
},
["Under Cover of Darkness/The Imposter: Mod Stealth Level [DNT]"] = {
281836,
},
["Teleport out of building"] = {
281840,
},
["Vento Mercante"] = {
281841,
281842,
281843,
281844,
},
["Grande Dia de Bwonsamdi"] = {
281848,
},
["Root & Ignore Gravity [DNT]"] = {
281855,
},
["Bounds"] = {
281859,
},
["Boulder"] = {
281860,
281861,
281862,
281863,
},
["[DNT] Death Trigger"] = {
281867,
281869,
},
["7.0 Artifacts - Warlock Order Formation - Start Scenario - Backup Area Trigger Teleport [DNT]"] = {
281868,
},
["Aprimoramento de Apito do Mestre de Voo: Fronts de Guerra"] = {
281872,
},
["Eu Sou um Falso Mestre de Voo"] = {
281877,
291836,
},
["Test Pet"] = {
281878,
},
["Blood Troll Cannibalize (DNT)"] = {
281885,
},
["Sabre-de-guerra Preto Cruel"] = {
281887,
},
["Sabre-de-guerra Branco Cruel"] = {
281888,
},
["Corcel Ósseo Branco Cruel"] = {
281889,
},
["Corcel Ósseo Preto Cruel"] = {
281890,
},
["_JKL - Mod Stat Test [DNL]"] = {
281896,
},
["Salto a Jato do Grizzek"] = {
281901,
281902,
281917,
281920,
281921,
281922,
},
["Carga de Azerita"] = {
281906,
283371,
454437,
454438,
454439,
},
["Taunt Proc Aura"] = {
281908,
},
["Peixe Secreto"] = {
281910,
345099,
},
["Patada Mortíferas"] = {
281913,
281914,
},
["Fila para a Costa Negra"] = {
281915,
},
["Sombras da Caçada"] = {
281919,
},
["Pouso Super-heroico"] = {
281923,
},
["Zepelim em Chamas"] = {
281924,
},
["Tempo Bom"] = {
281929,
},
["Emboscada Fatal"] = {
281932,
},
["Macaco Raivoso"] = {
281938,
},
["Carregar Chibo"] = {
281941,
281945,
},
["Temeridade Apropriada"] = {
281942,
},
["Inativador Robótico"] = {
281944,
281947,
286455,
290091,
},
["Soltar Chibo"] = {
281946,
},
["Minnow Vac - Spawn Fish"] = {
281948,
},
["Bala Flamejante"] = {
281949,
},
["Tapa Polido"] = {
281950,
},
["Isca de Águas Profundas"] = {
281953,
},
["Rasante do Pterrordax"] = {
281954,
289674,
},
["FX - Test - Mind Blast + Stun"] = {
281957,
},
["FX - Test - Mind Blast + Stun (5 sec)"] = {
281958,
},
["Poder Combinado"] = {
281959,
},
["Baiacu Venenoso"] = {
281964,
281976,
281977,
281988,
},
["Desativar Mina Terrestre"] = {
281966,
},
["Chamas Mesmerizantes"] = {
281980,
281981,
281982,
281989,
281992,
281995,
},
["Piranhudo"] = {
281983,
281984,
281985,
281990,
281996,
},
["Veneno de Baiacu"] = {
281993,
},
["Chibo Ferido"] = {
281994,
},
["Cura Imediata"] = {
281998,
284505,
},
["Marés Recompositoras"] = {
281999,
1238147,
},
["Erics Test"] = {
282000,
},
["[DNT] Despawn and Slow Fall"] = {
282006,
282008,
},
["Estilhaçado"] = {
282010,
339480,
344874,
},
["Reentrar na Luta"] = {
282015,
},
["Flecha de Amor não Dói"] = {
282024,
282027,
},
["Ataque de Mão Secundária"] = {
282028,
},
["Casco de Ferro de Niuzao"] = {
282029,
},
["Ataque Multilateral"] = {
282030,
284028,
284064,
284065,
284066,
284067,
284068,
284069,
284074,
285672,
285818,
286995,
287308,
287310,
287312,
287314,
287943,
290069,
290070,
},
["Fogo na Névoa"] = {
282031,
288639,
},
["Anel da Hostilidade"] = {
282032,
284146,
284656,
284668,
290308,
},
["Serpente de Jade"] = {
282033,
284155,
284157,
284159,
290721,
},
["Lança-labaredas"] = {
282034,
},
["Fênix Fulgurante"] = {
282040,
},
["Reflexões Espirituais"] = {
282048,
284173,
284174,
284425,
284426,
284427,
284428,
},
["Não Exposto"] = {
282070,
},
["Golfada"] = {
282071,
282104,
306803,
306805,
336230,
336240,
336244,
459015,
459016,
},
["Martelo Íntegro"] = {
282073,
},
["Marreta Divina"] = {
282074,
282077,
287439,
},
["Philip Carter Tracey - Send Event"] = {
282075,
},
["Avatar da Luz"] = {
282078,
282091,
},
["Pacto dos Loas"] = {
282079,
282080,
},
["Golpe Despidor"] = {
282081,
},
["Combo Bestial"] = {
282082,
289556,
},
["Esmagamento Bestial"] = {
282083,
283078,
},
["Visgo Pútrido"] = {
282084,
306806,
306807,
326176,
},
["EXPLODOMÁTICO 9000"] = {
282086,
282123,
282125,
286694,
377676,
377680,
383995,
383996,
},
["Glup"] = {
282087,
290290,
},
["Pedaço de Pano"] = {
282088,
},
["Martelo da Vingança"] = {
282092,
282096,
282097,
282108,
282127,
282132,
},
["Dádiva do Vento"] = {
282098,
288304,
288305,
290570,
},
["Tempestrip"] = {
282099,
282100,
282101,
282102,
282103,
},
["Dano de Fogo periódico"] = {
282106,
},
["Ira de Pa'kul"] = {
282107,
282109,
282118,
282827,
283690,
},
["Incorporar Herói: Cavaleiro da Peste"] = {
282111,
},
["Vingança Longeva"] = {
282112,
},
["Infiltração"] = {
282119,
303381,
303398,
327354,
360337,
360496,
360498,
360516,
360601,
360602,
360678,
360680,
360759,
361528,
363172,
365157,
365158,
},
["Restaurar Poder Alternativo"] = {
282120,
},
["Enfurecimento Abominável"] = {
282122,
},
["Carry Sack (Peasant)"] = {
282130,
},
["Olhos Afiados"] = {
282133,
303372,
323554,
362738,
},
["Bagata Alastrante"] = {
282135,
282136,
283193,
290572,
290573,
290610,
},
["Aroma Mesmerizante"] = {
282137,
},
["Oferta Tentadora"] = {
282138,
},
["Velozes e Gasosos"] = {
282141,
},
["Proposta Apimentada"] = {
282145,
},
["Praga da Podridão"] = {
282146,
322490,
322491,
322492,
329112,
329116,
341565,
},
["Evacuação de Emergência"] = {
282150,
},
["Quebra-cercos Divino"] = {
282154,
},
["Ira de Gonk"] = {
282155,
282830,
290700,
},
["Pedra do Caos"] = {
282158,
284684,
284716,
285885,
286764,
286765,
286766,
287240,
},
["Evocadora da Tempestade"] = {
282162,
284569,
284597,
285884,
286748,
286749,
286750,
287233,
291370,
291376,
291441,
291453,
},
["Braçadeiras de Cetim do Combatente Sinistro"] = {
282164,
282165,
282166,
},
["Cinto de Cetim do Combatente Sinistro"] = {
282168,
282169,
282170,
},
["Tridente do Mar Profundo"] = {
282171,
283088,
284768,
284769,
285883,
286688,
286689,
286690,
287237,
},
["WA Carry Log Stack (Upper Body Anim Kit)"] = {
282172,
},
["Sentinela Kaldorei"] = {
282173,
282274,
},
["Calças de Cetim do Combatente Sinistro"] = {
282175,
282176,
282177,
},
["Batida Reverberante"] = {
282179,
282180,
289055,
311116,
372971,
372973,
},
["Eco Reverberante"] = {
282181,
},
["Sabotar Bombas Pestilentas"] = {
282189,
},
["Míssil Perseguidor Megatômico"] = {
282190,
282212,
282213,
282215,
},
["Meias-luvas de Cetim do Combatente Sinistro"] = {
282191,
282192,
282193,
},
["Botas de Cetim do Combatente Sinistro"] = {
282194,
282195,
282196,
},
["Carregar Bomba Pestilenta"] = {
282197,
282232,
313308,
},
["Poção das Marés"] = {
282198,
},
["Evocar Espetim"] = {
282200,
},
["Abomination In Combat Spells"] = {
282201,
},
["Manto de Cetim do Combatente Sinistro"] = {
282204,
282275,
282276,
},
["Poção da Tormenta"] = {
282219,
},
["Mordaça"] = {
282220,
},
["Pandaria Human Peasant Box Carry"] = {
282221,
},
["Poção das Tempestades"] = {
282224,
},
["Grant Abomination In Combat Spells"] = {
282226,
},
["Abomination Out of Combat Spells"] = {
282231,
},
["Arpão Ondanegra"] = {
282234,
282239,
282240,
},
["Macacopositor 3000"] = {
282236,
282247,
},
["WA Carry Bomb Thunder Hold New Peasant"] = {
282237,
},
["Lançamento de Bomba Pestilenta"] = {
282238,
},
["Macacoposição"] = {
282243,
},
["Empurrar Vagonete da Mina"] = {
282244,
},
["Feitiço de Teste do Drew"] = {
282246,
},
["Arqueiro Kaldorei"] = {
282251,
282267,
},
["Caçador Kaldorei"] = {
282253,
282273,
},
["Druida do Galho"] = {
282256,
282272,
},
["Alquimista Renegado"] = {
282258,
282279,
},
["Lanceiro Renegado"] = {
282260,
282280,
},
["Necroguarda Renegado"] = {
282262,
282282,
},
["Disparo Letal Renegado"] = {
282265,
282283,
},
["Keeper of the Grove Out of Combat Spells"] = {
282266,
},
["Keeper of the Grove In Combat Spells"] = {
282268,
},
["Arco do Combatente Sinistro"] = {
282277,
282278,
282281,
},
["Incorporar Herói: Guardião do Bosque"] = {
282284,
},
["Guarda-braços de Malha do Combatente Sinistro"] = {
282287,
282288,
282289,
},
["Cinta de Malha do Combatente Sinistro"] = {
282290,
282291,
282292,
},
["Orbe Ondanegra"] = {
282294,
282295,
},
["Abominable Enrage Ready"] = {
282297,
},
["Evocar Quimera Kaldorei"] = {
282300,
},
["Quimera Kaldorei"] = {
282301,
282304,
},
["Perneiras de Malha do Combatente Sinistro"] = {
282302,
282303,
282305,
},
["Manoplas de Malha do Combatente Sinistro"] = {
282306,
282307,
282308,
},
["Botinas de Malha do Combatente Sinistro"] = {
282309,
282310,
282311,
},
["Guarda-braços de Couro do Combatente Sinistro"] = {
282312,
282313,
282314,
},
["Cinta de Couro do Combatente Sinistro"] = {
282318,
282319,
282320,
},
["Perneiras de Couro do Combatente Sinistro"] = {
282321,
282322,
282323,
},
["Manoplas de Couro do Combatente Sinistro"] = {
282324,
282325,
282326,
},
["Botinas de Couro do Combatente Sinistro"] = {
282327,
282328,
282329,
},
["Raízes Agarrantes"] = {
282332,
354587,
354588,
},
["Bolsa de Bombas de Fumaça"] = {
282333,
282350,
},
["Limpeza das Bombas de Fumaça"] = {
282335,
},
["Forma de Gigante do Mar"] = {
282336,
287619,
},
["Cajado Intuitivo do Combatente Sinistro"] = {
282343,
282344,
282345,
},
["Guardião Bruto"] = {
282348,
},
["Abomination: Summon Vehicle"] = {
282355,
},
["Usar Armas da Aeronau"] = {
282357,
},
["Liberação de Pressão"] = {
282362,
473245,
},
["Evocar Grifo Proudmore"] = {
282366,
282369,
},
["Proudmore Gryphon - Exit at Ship"] = {
282367,
},
["Tônico Maravilhoso de Mirjam"] = {
282368,
},
["Incorporar Herói: Abominação"] = {
282374,
},
["Proudmore Gryphon - Exit at Target"] = {
282375,
},
["Cosmetic - Ice Bridge"] = {
282376,
},
["Macaco Enfurecido"] = {
282379,
},
["Macaco Furioso"] = {
282380,
},
["Glaive da Sentinela"] = {
282381,
284213,
290163,
290164,
290174,
},
["Forma de Bruxa Naga"] = {
282383,
},
["Cortar a Mente"] = {
282384,
},
["Forma de Makrura"] = {
282385,
287686,
},
["Impacto Afótico"] = {
282386,
283524,
},
["Forma de Pirata Caranguejo"] = {
282387,
},
["Caçadora"] = {
282388,
},
["Servogarras"] = {
282393,
282394,
},
["Colisão Caótica"] = {
282395,
282398,
282403,
282405,
282407,
282409,
282413,
282416,
282417,
282418,
282419,
1263297,
1263304,
},
["Contribuir com Ferro"] = {
282396,
282455,
282457,
282461,
282492,
282501,
282529,
282971,
},
["Contribuir com Madeira"] = {
282397,
282456,
282458,
282462,
282496,
282503,
282531,
282972,
},
["Dobrar da Morte"] = {
282399,
282412,
},
["Escudo de Força Gnômico"] = {
282401,
},
["Pulso Centelhante"] = {
282406,
282408,
284283,
289226,
289228,
289232,
289233,
},
["Combat Phase Aura"] = {
282421,
353039,
},
["Escamas Tempestuosas"] = {
282422,
282436,
283678,
283687,
},
["Repolho Verde Maduro"] = {
282426,
},
["Verduras Deliciosas"] = {
282429,
},
["Treinar Tropas"] = {
282445,
284910,
},
["Ira de Kimbul"] = {
282446,
282447,
282597,
282834,
283500,
283508,
283691,
290617,
},
["Evocar Bombômatos de Pavio Curto"] = {
282460,
282554,
282555,
282556,
},
["Shadowy Ghost Visual State, Purple"] = {
282464,
299145,
},
["Synchronous Thread - Aura"] = {
282465,
},
["Impacto Vodu"] = {
282467,
282468,
282469,
282471,
},
["Evocar Grifo Capelo"] = {
282470,
282600,
},
["Wavecrest Gryphon - Exit at Target"] = {
282472,
282601,
290064,
},
["Cerzindo o Tempo"] = {
282473,
},
["Altar dos Anciões"] = {
282478,
282849,
},
["Lanças"] = {
282481,
1288800,
1293620,
},
["Cronoaceleração"] = {
282482,
},
["Esporos do Bosque"] = {
282483,
},
["Evocar Boneco-alvo Ub3r-aprimorado"] = {
282485,
},
["Evocar Lançador de Glaives"] = {
282490,
},
["Solicitar Tropas"] = {
282494,
},
["Aspiração Profunda"] = {
282499,
},
["Ping Assassin"] = {
282504,
},
["Regressão Temporal"] = {
282505,
282506,
},
["Agarrão de Vinha"] = {
282507,
},
["CK Test Heartbeat Buff"] = {
282510,
},
["Miranda's Test Aura"] = {
282512,
},
["Portal do Tempo"] = {
282513,
411957,
1220764,
},
["Face do Além"] = {
282515,
287817,
},
["Ub3r-sopro"] = {
282516,
},
["Eco Aterrorizante"] = {
282517,
},
["Evocar Ub3r-sentin3l4 MK X8.0"] = {
282519,
},
["Espectro da Morte"] = {
282523,
282526,
},
["Inventar!"] = {
282525,
282539,
282591,
298196,
298221,
},
["Potencialização da Morte"] = {
282533,
344625,
344626,
344629,
},
["Synchronous Thread - Mend Rift - Effect"] = {
282534,
294228,
},
["Agente da Ruína"] = {
282540,
},
["Eco Mortal"] = {
282545,
},
["Iron Stores - Can Collect"] = {
282550,
},
["Tremor Caótico"] = {
282552,
},
["Armaria"] = {
282557,
285157,
},
["Arauto das Trevas"] = {
282561,
},
["Promessas de Poder"] = {
282562,
282566,
287770,
},
["Desaprender Bandagens de Primeiros Socorros - Não Sabe Alfaiataria"] = {
282563,
},
["Desaprender Antipeçonhas de Primeiros Socorros - Não Sabe Alquimia"] = {
282564,
},
["Evocar Canhão de Cerco"] = {
282575,
318237,
},
["Wood Stores - Can Collect"] = {
282576,
},
["Reservas de Recursos"] = {
282577,
},
["Error - Too Much Wood"] = {
282579,
},
["Summon Siege Cannon - Aura"] = {
282580,
},
["Error - No Wood to Collect"] = {
282581,
},
["Cosmetic - Electric Explosion"] = {
282582,
},
["Brilho da Fogueira"] = {
282583,
},
["Brilho de Delormi"] = {
282587,
},
["Ataque Cerebral"] = {
282589,
285154,
},
["Feridas Sangrentas"] = {
282592,
},
["Summon Siege Cannon - Aura - Cancel"] = {
282593,
},
["Cosmetic - ChannelCastDirected Breakable (With Arcane)"] = {
282595,
},
["Altar"] = {
282598,
285156,
},
["Barragem de Bombas Pestilentas"] = {
282602,
282612,
},
["Portal: Estrada do Mercador Antiga"] = {
282603,
},
["Sinalizador de Azerita Instável"] = {
282604,
},
["Desaprender Buchas Emplumadas - Não Sabe Alfaiataria"] = {
282606,
},
["Árvore das Eras"] = {
282607,
},
["Árvore da Eternidade"] = {
282608,
},
["Revelação Sobrenatural"] = {
282617,
282619,
282623,
},
["Testemunho do Fim"] = {
282621,
283540,
291580,
291582,
},
["Explosão de Azerita Instável"] = {
282624,
},
["Evocar Labareda"] = {
282626,
},
["Forma Incompleta"] = {
282630,
362020,
361934,
},
["Glow Owl"] = {
282662,
},
["Coruja Brilhante"] = {
282663,
},
["Gear Pile Effect"] = {
282665,
},
["Pacto dos Irrequietos"] = {
282675,
},
["Pisão Potente"] = {
282676,
},
["Unlearn Inscription Recipes - Draenor Inscription Not Learned (DNT)"] = {
282677,
},
["Corcel Kultireno"] = {
282682,
},
["Explosão de Paviocurto"] = {
282684,
},
["Galope do Bosque"] = {
282687,
},
["Restaurar o Tridente"] = {
282688,
},
["Queimadura de Azerita"] = {
282691,
},
["Synchronous Thread - Mend Rift - Visual"] = {
282697,
},
["Encontrar a Relíquia do Oceano"] = {
282698,
282712,
282714,
},
["Atirar Raio"] = {
282700,
282706,
},
["Alistar Soldado"] = {
282701,
282704,
},
["Void Stone Combat Area"] = {
282705,
},
["Breathe Deep Marker Buff"] = {
282707,
},
["Evocar Balão de Cracabum"] = {
282708,
},
["Covil Pirata"] = {
282711,
},
["Gás Polinizador"] = {
282713,
},
["Na Ponta da Adaga"] = {
282717,
},
["Usar o Portal"] = {
282722,
282987,
},
["Taxi Path Test"] = {
282725,
},
["Segurando o Estandarte de Guerra da Horda"] = {
282732,
299384,
},
["Breathe Deep Marker Periodic"] = {
282733,
},
["Breathe Deep Marker Search"] = {
282734,
},
["Coberto de Praga"] = {
282735,
},
["Ira dos Loas"] = {
282736,
},
["Energy Tracker"] = {
282737,
282745,
282747,
282749,
282752,
},
["Zanchul Seance Phase"] = {
282739,
},
["Local Transportation - Boralus [DNT]"] = {
282740,
},
["Carapaça Umbrática"] = {
282741,
284722,
286771,
295179,
295271,
1251586,
1258176,
1260199,
1291714,
},
["Tempestade da Aniquilação"] = {
282742,
282743,
284583,
284601,
286754,
286755,
},
["Local Transportation - Zuldazar [DNT]"] = {
282744,
},
["O Tecido do Tempo"] = {
282746,
},
["Bastão de Encantamento de Iwen"] = {
282748,
287494,
},
["Custódia das Profundezas"] = {
282750,
283066,
283070,
283075,
283092,
284772,
284801,
284803,
284804,
284806,
286696,
286698,
286701,
286704,
292650,
292653,
292675,
},
["Feitiços de Dragoleta Fora de Combate"] = {
282754,
},
["Incorporar Herói: Dragoleta"] = {
282756,
},
["Feitiços de Dragoleta em Combate"] = {
282757,
},
["Altar Combat Area"] = {
282758,
},
["Estandarte de Guerra da Horda (Pequeno)"] = {
282759,
},
["Bombas Prontas"] = {
282760,
},
["Bombas Lançadas"] = {
282761,
282762,
},
["Jorro Lunar"] = {
282763,
},
["Atordoamento do Golem Inerte"] = {
282764,
},
["Reencantar Vigia das Marés"] = {
282765,
},
["Disparo Estelar"] = {
282766,
},
["Animar Destroços"] = {
282767,
},
["Luar Tranquilo"] = {
282768,
},
["Encantar Vigia das Marés"] = {
282769,
},
["Couro de Naga"] = {
282771,
298441,
298442,
298461,
298466,
300789,
300797,
300800,
301076,
},
["Tiro de Tanque"] = {
282776,
},
["Destruir Suprimentos"] = {
282782,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Special Visual)"] = {
282787,
},
["Ativar Ira de Pa'kul"] = {
282789,
},
["Remover Estandarte"] = {
282790,
},
["Loa Wrath Controller"] = {
282792,
},
["Trigger Akunda's Wrath"] = {
282793,
},
["Aplicar Panaceia"] = {
282794,
},
["Panaceia Volátil"] = {
282796,
287420,
},
["Defender - Has Discovered Attacker's Portal Camp"] = {
282797,
},
["Luz da Fada"] = {
282798,
},
["Voo das Fadas"] = {
282799,
},
["Blindagem de Platina"] = {
282801,
299869,
},
["Receptáculo Cinzelado do Combatente Sinistro"] = {
282803,
282804,
282805,
},
["Abotocador do Combatente Sinistro"] = {
282806,
282807,
282808,
},
["Destruidor de Tempestaço do Combatente Sinistro"] = {
282809,
282810,
282811,
},
["Angústia Cindida"] = {
282812,
282813,
282814,
282817,
},
["Devorar Pensamentos"] = {
282818,
282819,
318771,
},
["Fogo - Grande Visual"] = {
282821,
},
["Evocar Pa'kul"] = {
282822,
},
["Plangência dos Caídos"] = {
282823,
286060,
286077,
286164,
286168,
286209,
286211,
286212,
286213,
},
["Furtivex 55 Roubado"] = {
282824,
},
["Protechoque Goblínico"] = {
282826,
},
["Evocar Mina Rastejante"] = {
282829,
285728,
287343,
287349,
287350,
287373,
287374,
287375,
287376,
287433,
287434,
287435,
287436,
470541,
470547,
470558,
470559,
},
["Movimentação Amplificada"] = {
282832,
},
["[REUSE ME] MTMM"] = {
282836,
},
["Crawler Mine - Abandon Vehicle"] = {
282837,
285734,
},
["Construir Lançador de Glaives"] = {
282838,
},
["Apito de Órfão Kultireno"] = {
282840,
},
["Armadura Ártica"] = {
282841,
287282,
287284,
287418,
},
["Evocar Lançador de Akunda"] = {
282846,
},
["Harpoon Launcher - Naga Visual"] = {
282848,
},
["Attacker - Has Gone Through Portal"] = {
282850,
},
["Cetro Mágico do Combatente Sinistro"] = {
282851,
282855,
282857,
},
["Darktide Cannon Death"] = {
282852,
},
["Summon Crawler Mine - Aura"] = {
282856,
},
["Arma de Haste do Combatente Sinistro"] = {
282859,
282860,
282861,
},
["Estoque do Combatente Sinistro"] = {
282862,
282863,
282864,
},
["Magilâmina do Combatente Sinistro"] = {
282865,
282866,
282867,
},
["Quebra-deque do Combatente Sinistro"] = {
282868,
282869,
282870,
},
["Alfanje do Combatente Sinistro"] = {
282871,
282872,
282873,
},
["Bombardeio de Glaive"] = {
282875,
282877,
282880,
282881,
282882,
282883,
282884,
282885,
282890,
282891,
282892,
283312,
284334,
288042,
288043,
288044,
},
["Escudo do Combatente Sinistro"] = {
282876,
282878,
282879,
},
["Colapso Abissal"] = {
282886,
284809,
},
["Parador da Mina"] = {
282888,
},
["Guarda-braços de Placa do Combatente Sinistro"] = {
282889,
283237,
283238,
},
["Summon Crawler Mine - Aura - Bridge Approach"] = {
282897,
},
["Serratudo"] = {
282898,
282945,
291263,
},
["Portal Disponível"] = {
282899,
},
["Esmaga-pistões"] = {
282900,
282942,
282943,
},
["Carry Stone"] = {
282906,
},
["Capture Point Credit"] = {
282911,
334875,
},
["Relíquia da Antiguidade"] = {
282912,
283157,
},
["Harmonização do Caos"] = {
282913,
},
["Harmonização da Tempestade"] = {
282915,
393359,
},
["Harmonização Oceânica"] = {
282916,
},
["Enche ela aí!"] = {
282917,
},
["Evocar Dori'thur"] = {
282919,
282920,
},
["Trigger Gonk's  Wrath"] = {
282922,
},
["Não me Toques"] = {
282924,
},
["Cancelar Dori'thur"] = {
282925,
},
["Flavor Spell"] = {
282928,
},
["Estilhaçar Azerita"] = {
282929,
282933,
282956,
282958,
282959,
282960,
282961,
},
["Exemplo"] = {
282930,
363587,
},
["Evocar Tecelã do Tempo Delormi"] = {
282931,
},
["Tecelã do Tempo Delormi por Perto"] = {
282932,
},
["Trigger Kimbul's  Wrath"] = {
282937,
283523,
},
["Evocar Baú de Azerita"] = {
282941,
},
["Our War Continues Kill Credit"] = {
282948,
},
["Dar Carta"] = {
282950,
},
["Sabotador nas Redondezas"] = {
282951,
},
["Canto"] = {
282952,
},
["Inspecionando..."] = {
282953,
282954,
282955,
},
["Revela-tudo 2000"] = {
282957,
},
["Revelação de Espião Ativada"] = {
282967,
},
["Liberação do Oceano"] = {
282968,
},
["Carregar Caixotes"] = {
282973,
454194,
470659,
470660,
},
["A Ub3r-chave"] = {
282975,
},
["Cronoaura"] = {
282977,
},
["Always Fail Aura"] = {
282984,
},
["Evocar Desordeiro Goblin"] = {
282988,
},
["Goblin Hellion - Exit at Target"] = {
282989,
},
["Evocar Morcego de Montaria"] = {
282990,
},
["Evocar Ruivo Tentilhão"] = {
282991,
282992,
},
["Evocar Tom, o Bardo"] = {
282993,
282994,
},
["Barragem Melódica"] = {
282995,
282996,
},
["Evocar Erma Frontazenha"] = {
282997,
282998,
},
["Coleira de Ravassauro"] = {
283000,
},
["Portal Effect: Suramar Jeweled Estate"] = {
283001,
},
["On Deck Cosmetic"] = {
283003,
},
["Evocar Sentinela de Perímetro Reconfigurada"] = {
283007,
},
["Ataque Chocante"] = {
283013,
309757,
},
["Pisada na Poça"] = {
283017,
283018,
},
["A morte vem de cima"] = {
283019,
},
["Jorro Salobro"] = {
283024,
283064,
},
["Trigger On Deck Cosmetic"] = {
283028,
283029,
283030,
283031,
284600,
284603,
},
["Store Combat Area"] = {
283034,
},
["Ativar Saída do Vulto Infinito de Delormi"] = {
283047,
},
["Evocar Hades Petrusca"] = {
283057,
283058,
},
["Unholy Aura"] = {
283060,
},
["Phasing Aura"] = {
283068,
},
["Fogo Megatômico"] = {
283069,
},
["Evocar Fenda Temporal"] = {
283074,
},
["Feixe Abotocador"] = {
283076,
},
["Escudo de Sal Marinho"] = {
283080,
},
["Portal Effect: Northrend Bronze Dragonshrine"] = {
283081,
},
["Dar Ordem a Canhoneiros"] = {
283082,
283083,
},
["Canhão da Horda Aguardando"] = {
283084,
},
["Ataque Monstruoso"] = {
283091,
},
["Ub3r-módulo: Boneco de Treinamento"] = {
283094,
},
["Increase Size - Cosmetic"] = {
283095,
426033,
449967,
},
["Ub3r-módulo: Bombômatos de Pavio Curto"] = {
283098,
283399,
},
["Canalizar Tecelã do Tempo Delormi"] = {
283099,
},
["Ub3r-módulo: Sentin3l4 MK X8.0"] = {
283100,
},
["Cabeça de Tridente"] = {
283101,
284416,
},
["Cabo de Tridente"] = {
283102,
284417,
},
["Segurando Saco de Tesouro + Bandeira Pirata (Vulpera Macho)"] = {
283103,
},
["Explosão do Mecanoide"] = {
283113,
},
["Tostrabuco da Empreendimentos S.A."] = {
283117,
283118,
},
["Incorporar Herói: Banshee"] = {
283121,
},
["Banshee Out of Combat Spells"] = {
283122,
},
["Banshee In Combat Spells"] = {
283123,
},
["Ribombo da Tempestade"] = {
283124,
},
["Jogar Grogue"] = {
283125,
283138,
},
["Lamento Mortal"] = {
283127,
283129,
286919,
286920,
286947,
287101,
287102,
},
["Plantando Bomba de Azerita"] = {
283128,
},
["Erupção da Sepultura"] = {
283130,
},
["Aumento do Portal do Tempo"] = {
283131,
},
["Redução do Portal do Tempo"] = {
283132,
},
["Pulso do Imorredouro"] = {
283136,
},
["Energizar Relíquia"] = {
283139,
283141,
},
["Força da Cria do Sepulcro"] = {
283140,
},
["Braço Magnético"] = {
283143,
283146,
283534,
283551,
295699,
305278,
305281,
},
["No Convés"] = {
283144,
},
["Portal Effect: Boralus"] = {
283145,
},
["Embalo Angustiado"] = {
283147,
},
["Evocar Girocóptero da Aliança"] = {
283148,
283162,
},
["Montar Quimera"] = {
283150,
},
["Marca da Cria da Sepultura"] = {
283151,
283152,
},
["Alliance Gyro Copter - Exit at Target"] = {
283158,
},
["Montar no Filhote de Grifo"] = {
283160,
},
["Caranguejo Gigante"] = {
283161,
283164,
},
["Metralhadora da Barcaça"] = {
283165,
283166,
},
["Canalizar Pré-portal da Tecelã do Tempo Delormi: Cavernas do Tempo"] = {
283168,
},
["Ping da Tecelã do Tempo Delormi - Ativar Canalização"] = {
283169,
},
["Ping da Tecelã do Tempo Delormi - Desativar Canalização"] = {
283170,
},
["Montar Misha"] = {
283171,
283172,
},
["Summon Rexxar  (DNT)"] = {
283175,
},
["Summon Zelling   (DNT)"] = {
283176,
},
["Canalização de 3 s da Tecelã do Tempo Delormi"] = {
283177,
},
["Ride Misha  (DNT)"] = {
283178,
},
["Salto Elétrico"] = {
283182,
283183,
283184,
},
["Punhado de Machados"] = {
283186,
283203,
283205,
},
["Cuba na Cabeça"] = {
283188,
},
["Lendo Pergaminho"] = {
283191,
430024,
},
["Grãos Usados"] = {
283192,
286161,
},
["Kill Credit: Declaration Witnessed"] = {
283194,
},
["Conversa: Declaração"] = {
283195,
},
["Cancelar Conversa: Declaração"] = {
283198,
},
["Frio de Trincar"] = {
283199,
286117,
286167,
},
["Corda de Carga"] = {
283200,
283201,
283204,
},
["Azerite Missile Blast (DNT)"] = {
283210,
},
["Impacto de Azerita Direcionado"] = {
283213,
283214,
283220,
283221,
283224,
},
["Postura Protetiva"] = {
283216,
},
["Controlar Chama Roxa"] = {
283217,
284718,
},
["Brado de Convocação!"] = {
283222,
283223,
305509,
305510,
},
["Incorporar Herói: Dríade"] = {
283225,
},
["Feitiços de Dríade Fora de Combate"] = {
283226,
},
["Feitiços de Dríade em Combate"] = {
283227,
},
["Conversa: Instruções"] = {
283228,
},
["Infusão de Bwonsamdi"] = {
283232,
},
["Veneno da Mata"] = {
283233,
},
["Lança Verdejante"] = {
283234,
},
["Mão do Mar"] = {
283235,
284525,
},
["Cinta de Placa do Combatente Sinistro"] = {
283239,
283240,
283241,
},
["Grevas de Placa do Combatente Sinistro"] = {
283242,
283243,
283244,
},
["Manoplas de Placa do Combatente Sinistro"] = {
283245,
283247,
283248,
},
["Anims: Stand/Run/Fly/Swim/Walk/Sprint -> Hover"] = {
283246,
},
["Botas de Placa do Combatente Sinistro"] = {
283249,
283250,
283251,
},
["Conversa: De Greve"] = {
283253,
},
["Barco para o Cais do Caniço"] = {
283254,
283607,
},
["Azerita - Saque Pobre"] = {
283255,
},
["Canalização de Mandingueiro"] = {
283256,
},
["Canalização de Andarilho Espiritual"] = {
283257,
},
["Cipós Rangentes"] = {
283258,
},
["Caranguejo Medonho"] = {
283261,
},
["Rp Credit"] = {
283263,
289993,
290041,
290098,
290202,
290252,
290306,
290309,
291568,
291955,
294591,
},
["Rp Event Trigger"] = {
283265,
287646,
},
["Exit Iron Star (Teleport)"] = {
283267,
},
["Feitiços da Estrela de Ferro"] = {
283268,
},
["Seance - Zanchul"] = {
283269,
283270,
},
["Andar na Estrela de Ferro"] = {
283274,
},
["Potencialização da Natureza"] = {
283277,
},
["Chamado da Natureza"] = {
283278,
283279,
286445,
},
["Cosmetic - Sethrak Wear Radar Dish Helm"] = {
283281,
},
["Canalização de Sacerdotisa Bagateira"] = {
283283,
},
["Evocar Conselheiro Belgrum"] = {
283284,
},
["Taxi Nodes"] = {
283288,
},
["Manter Evocação do Conselheiro Belgrum"] = {
283289,
},
["Throw Fight Credit"] = {
283292,
},
["Enable Aura (DNT)"] = {
283295,
283296,
283297,
283387,
283389,
287789,
},
["Evocar Pterrordax Adestrado"] = {
283313,
283317,
},
["Bem Equipado"] = {
283315,
},
["Caranguejo Coroado"] = {
283316,
},
["Boatride Credit"] = {
283319,
},
["Andar no G.M.O.D"] = {
283322,
283325,
283334,
283335,
283340,
283360,
283361,
283881,
283882,
283886,
284694,
284695,
284755,
},
["Tempestade Quântica"] = {
283323,
283344,
},
["Pra cima!"] = {
283327,
},
["Voo da Água"] = {
283328,
283346,
283357,
},
["Empurrar Flecha"] = {
283329,
},
["Bolsa do Agitador"] = {
283330,
},
["Voando para Drustvar"] = {
283331,
292469,
},
["Iron Star Area Trigger - Damage"] = {
283332,
},
["Graça do Lorde-almirante"] = {
283339,
},
["Player Credit Aura"] = {
283343,
316670,
},
["Montar Falcodrago"] = {
283348,
285614,
},
["Folha Veloz"] = {
283349,
},
["Salto Jubiloso"] = {
283353,
},
["Bolsa do Brigão - GG Engenharia"] = {
283354,
},
["Bolsa do Brigão - Lorde Sinistrel"] = {
283364,
},
["Bolsa do Brigão - Xan-Sallish"] = {
283365,
},
["Inquisidor Novaes"] = {
283366,
},
["Coração de Espinhos"] = {
283368,
283370,
284554,
},
["Void Monster Visual"] = {
283369,
},
["Misha, Avance!"] = {
283373,
283641,
},
["Pisão de Azerita"] = {
283374,
283382,
283385,
},
["Evocar Augusto Gavião"] = {
283378,
283379,
},
["Massacre de Azerita"] = {
283395,
283396,
},
["Ub3r-módulo: Ub3r-Sentin3l4 MK X8.0"] = {
283401,
},
["Ub3r-módulo: Boneco-alvo Ub3r-aprimorado"] = {
283403,
},
["Impacto de Gigavolt"] = {
283411,
288806,
288810,
},
["Aviash - Exit at Target"] = {
283415,
290088,
},
["Teleporte para o Gabinete de Madoran"] = {
283416,
},
["Raio Espiritual"] = {
283417,
1304586,
},
["Teleporte de Antiga Altaforja"] = {
283418,
},
["Propulsão Máxima"] = {
283421,
283422,
283565,
283593,
},
["Send Trigger 42"] = {
283428,
},
["Aptidão em Engenharia"] = {
283430,
},
["Atirar Camiseta"] = {
283434,
283451,
285329,
},
["Evocar Placa"] = {
283455,
291486,
354894,
},
["Vulnerabilidade à Peste"] = {
283495,
},
["Chave de Boca Goblínica Confiscada"] = {
283502,
},
["Espíritos Sofrentes"] = {
283504,
},
["Consertar Veículo de Cerco"] = {
283506,
},
["Carga Volátil"] = {
283507,
283557,
283570,
283574,
287640,
287642,
287645,
287648,
291184,
291185,
368959,
368960,
368969,
},
["Jogar Pãozinho de Semente Âmbar"] = {
283511,
},
["Energizar Xal'atath"] = {
283517,
},
["Fim do Efeito de Delormi Infinita"] = {
283519,
},
["Transição da Revoada Dragônica Infinita"] = {
283531,
},
["Forma de Alce"] = {
283536,
425281,
1303884,
},
["Forma de Pássaro"] = {
283537,
},
["Forma de Foca"] = {
283539,
},
["Canalização de Delormi Infinita"] = {
283545,
},
["Portal Effect: Dazar'alor"] = {
283546,
},
["Frontal Area Trigger"] = {
283549,
290295,
},
["Canalização de Delormi Infinita (3 s)"] = {
283550,
},
["Ejeção"] = {
283553,
283592,
283601,
283624,
284704,
284706,
284708,
284710,
284711,
285037,
449413,
},
["Frost Nova Credit"] = {
283575,
},
["Time Portal Despawn"] = {
283577,
},
["Clone Jaina Passenger"] = {
283581,
},
["frost nova cosmetic"] = {
283589,
283591,
},
["Andar no Girocóptero"] = {
283594,
283599,
386968,
},
["Evocar Jaina para Andar no Barco"] = {
283603,
},
["Remover evocações mantidas"] = {
283605,
},
["Pipa de Dragão Planadora"] = {
283613,
},
["Check if part 4 quests have all been accepted"] = {
283615,
},
["Apito de Órfão Zandalari"] = {
283620,
},
["Sparring Ping"] = {
283622,
283632,
},
["Estouro Divino"] = {
283626,
},
["Aturdido"] = {
283640,
284149,
376238,
392127,
},
["Fé Cegante"] = {
283650,
283651,
},
["Lançador Impulsionado por Mola"] = {
283653,
},
["Batida Impulsionada"] = {
283654,
283657,
291327,
},
["_JKL - SQL Helper 2"] = {
283656,
},
["Evocar Cruzado da Forja Sombria"] = {
283663,
},
["Evocar Discípulo Ungido"] = {
283664,
},
["Todas as unidades atacam"] = {
283666,
},
["Tempestade Carmesim"] = {
283668,
1247227,
},
["Pedra do Caos encontrada"] = {
283669,
},
["Chamado da Quimera"] = {
283683,
283684,
},
["Ira de Akunda"] = {
283685,
283692,
286811,
286821,
},
["Selo da Pureza"] = {
283686,
},
["Bater Asas mais Rápido"] = {
283688,
289072,
},
["Teleport Ulduar"] = {
283696,
},
["Correnteza Makariana"] = {
283701,
},
["Summon Targets"] = {
283704,
283707,
283725,
283758,
},
["Peão Grau 2"] = {
283705,
},
["Peão Sênior"] = {
283710,
},
["Guiar Peão"] = {
283711,
},
["Morte Ardente (Repulsão)"] = {
283722,
360037,
},
["Balão de Cavalo"] = {
283740,
},
["Balão de Murloc"] = {
283741,
},
["Balão de Lobo"] = {
283744,
},
["Cosmetic - MountFlightIdle"] = {
283756,
},
["Esconderijo dos Peões"] = {
283761,
},
["Ocupando um Canhão"] = {
283765,
},
["Acorrentado por Arthas"] = {
283767,
},
["Jorro da Tempestade"] = {
283769,
283793,
283794,
},
["Evocação da Banshee"] = {
283782,
},
["Kill Credit: Spirit of Vol'jin"] = {
283785,
},
["Black-out"] = {
283786,
284602,
},
["Espírito de Vol'jin"] = {
283791,
283797,
283902,
284773,
284774,
285366,
285368,
287950,
},
["Luz do Campeão"] = {
283795,
},
["Evocar Régua"] = {
283796,
},
["Baine Casco Sangrento"] = {
283798,
},
["Consumir o Caos"] = {
283799,
284890,
},
["Ping Self - Explode"] = {
283800,
},
["Cosmetic Time Bubble"] = {
283801,
},
["Ping Time Bubble - Deactivate"] = {
283802,
},
["Decrowned"] = {
283806,
},
["Radiação do Corpo Negro"] = {
283809,
},
["Evocar Leeroy Jenkins"] = {
283814,
283815,
},
["[DNT] Catch-All Completion"] = {
283816,
},
["Aura Visual"] = {
283819,
283835,
},
["AzerMEK Prototype Out of Combat Spells"] = {
283823,
},
["Incorporar Herói: Protótipo AzerMEKA"] = {
283824,
},
["AzerMEK Prototype In Combat Spells"] = {
283825,
},
["Locomoção Experimental"] = {
283826,
},
["Anciente Desperto"] = {
283827,
},
["Destruidor de MECAs"] = {
283829,
},
["NanoMECAs"] = {
283831,
},
["Terra Calcinada"] = {
283833,
283834,
283836,
294563,
294709,
294904,
295664,
296375,
370468,
372820,
372825,
373139,
373152,
402401,
402431,
402437,
402444,
405887,
},
["Nanocombustão"] = {
283837,
283838,
284762,
},
["Ativar Propulsores"] = {
283840,
},
["Evocar Prisioneiro da Aliança"] = {
283847,
283848,
},
["Lithia Mech [DNT]"] = {
283849,
283850,
},
["General Trigger 1 to Dori'thur"] = {
283860,
},
["Cancel Maintain Summons"] = {
283861,
290071,
},
["Aniquilação Arbórea"] = {
283877,
288660,
},
["Feitiço de Cobertura"] = {
283879,
296098,
296427,
307173,
314705,
},
["BROCA ASSASSINA"] = {
283880,
},
["Evocar Mekkatorque"] = {
283885,
311853,
},
["Force Player Into Seat 3 (DNT)"] = {
283887,
283888,
},
["Vaporizar Canhão"] = {
283893,
},
["Desencantamento Interrompido"] = {
283896,
},
["Espírito de Vol'jin - Limpeza"] = {
283898,
},
["Fala de Xal 01"] = {
283906,
},
["Chamar Xal"] = {
283908,
},
["Plano de Fuga de Rhan'ka"] = {
283910,
},
["Canção Terrível de Skamanegra"] = {
283911,
},
["Aprimoramento de Apito do Mestre de Voo: Front da Costa Negra"] = {
283919,
285261,
},
["Carregar Tigela"] = {
283920,
},
["Investida do Lanceiro"] = {
283921,
},
["Fala de Xal 02"] = {
283922,
},
["Fala de Xal 03"] = {
283923,
},
["Fala de Xal 04"] = {
283924,
},
["Fala de Xal 05"] = {
283925,
},
["Fala de Xal 06"] = {
283926,
},
["Summon Sef Iwen Escort (DNT)"] = {
283927,
},
["Defender Jaina Proudmore"] = {
283931,
283932,
},
["Julgamento: Retidão"] = {
283933,
},
["Bênção dos Castos"] = {
283934,
283936,
},
["Bênção da Guarda"] = {
283940,
},
["Fala de Xal 07"] = {
283943,
},
["Fala de Xal 08"] = {
283944,
},
["Fala de Xal 09"] = {
283945,
},
["Fala de Xal 10"] = {
283946,
},
["Evocar Feitiço de Teste da Magmita Explosiva"] = {
283954,
},
["Liberar Selo"] = {
283955,
},
["Evocar Magmita Explosiva"] = {
283956,
},
["Poça de Magma"] = {
283957,
403103,
403105,
409878,
411701,
411707,
462984,
462985,
},
["Evocar Prisioneiro da Horda"] = {
283963,
283964,
},
["Hold Disenchantable Item (DNT)"] = {
283967,
283968,
},
["Teleporte: Duo da Horda"] = {
283971,
},
["Teleporte: Duo da Aliança"] = {
283972,
},
["Teleporte: Chefe Macaco"] = {
283973,
283974,
},
["Teleporte do Cenário"] = {
283975,
294631,
},
["Aposta"] = {
283982,
},
["Suprimentos Roubados"] = {
283983,
438517,
},
["Cartola Ensanguentada"] = {
283984,
},
["Triângulo Amoroso"] = {
283987,
291791,
},
["Acobertamento"] = {
283988,
291792,
},
["Atolado em Dívidas"] = {
283989,
291793,
},
["Lorde Sinistrel"] = {
283990,
},
["Thrall"] = {
283991,
},
["Saco de Almas Enorme"] = {
283993,
},
["Pergaminho Sombrio"] = {
283994,
},
["Confissão Assinada"] = {
283995,
},
["Dissipação de Talanji"] = {
283998,
},
["Coração"] = {
284000,
291795,
},
["Chapéu"] = {
284001,
291796,
421635,
},
["Maior Lance"] = {
284002,
},
["Lich Rei"] = {
284003,
},
["Monstro Invisível das Sombras"] = {
284004,
},
["Espada Cravejada"] = {
284005,
},
["Pãozinho de Semente Âmbar Mordido"] = {
284006,
},
["Fiapos de Vestido Vermelho"] = {
284007,
},
["Espiã da Aliança"] = {
284010,
},
["Entediada"] = {
284012,
},
["Forma de Brutossauro"] = {
284013,
},
["Falsificação"] = {
284014,
291801,
},
["Forma de Platissauro"] = {
284015,
},
["Esmaecimento e Teleporte"] = {
284016,
284019,
284222,
284450,
290451,
291608,
291660,
299934,
299938,
299941,
410216,
410409,
410422,
410425,
410428,
410431,
410434,
410437,
410441,
410443,
410446,
410449,
410452,
410455,
410458,
410461,
410464,
410467,
410470,
410473,
410476,
410479,
410482,
410485,
410488,
410491,
410494,
410524,
410975,
},
["Roubo"] = {
284017,
291802,
1217117,
},
["Cuspe do Zepelim"] = {
284020,
},
["Chefe dos Boxes Buxdógola"] = {
284022,
},
["Mestre Sombrio Skrizzik"] = {
284023,
},
["Libbiara Empesteadora"] = {
284024,
},
["Depoimento"] = {
284025,
284029,
284030,
284031,
284032,
284033,
284034,
284035,
284036,
284037,
284038,
284039,
284040,
284041,
284047,
284048,
291812,
291813,
291814,
291815,
291816,
291817,
291818,
291819,
291820,
291821,
291822,
291823,
291824,
291825,
291826,
291827,
},
["Eu Não Sei"] = {
284026,
291807,
},
["Acionar Centelhômato"] = {
284042,
284049,
287691,
288410,
},
["Aura de Arremesso de Fogo"] = {
284054,
},
["Arremesso de Fogo"] = {
284055,
284335,
},
["Play RTC: [TSW] Tyrande's Denial Credit"] = {
284056,
},
["Play RTC: [TSW] Tyrande's Denial"] = {
284057,
},
["Prova de Fogo"] = {
284058,
},
["Ancient Drust Relic Visual (DNT)"] = {
284060,
},
["Caminhada nas Sombras"] = {
284063,
},
["Raízes da Natureza"] = {
284071,
284109,
284110,
284122,
284123,
},
["Escondendo-se no Barril"] = {
284080,
},
["Feixe de Rubi"] = {
284081,
284105,
284422,
},
["Raio do AzerMEKA"] = {
284082,
284127,
284128,
284133,
},
["Fora do Esconderijo"] = {
284085,
},
["Base Aquática"] = {
284086,
},
["Defesa Bem-sucedida"] = {
284089,
},
["Corrupção da Nascente do Sol"] = {
284090,
},
["Tradição dos Zandalari"] = {
284091,
294134,
},
["Enviar Evento - Recrutar Ignis"] = {
284092,
},
["Tradição de Kul Tiraz"] = {
284093,
294135,
},
["Mergulho para a Segurança"] = {
284095,
286123,
},
["Olhar dos Loas"] = {
284098,
},
["Área do Laser do AzerMEKA"] = {
284100,
284102,
},
["Evocar Talanji"] = {
284104,
285363,
},
["Evocar Raízes"] = {
284111,
},
["Lithia Respawn Event [DNT]"] = {
284114,
},
["Conversa: Comandante Mokor"] = {
284115,
},
["Conversa: Guarda-lâmina Sonji"] = {
284119,
},
["Ribombo Troante"] = {
284120,
284121,
},
["Ping Spell"] = {
284124,
},
["Lithia Clear Mechs [DNT]"] = {
284125,
},
["Canalização do Raio do AzerMEKA"] = {
284129,
},
["Crédito de Missão: Pedreira Pedramarga Capturada"] = {
284130,
},
["Carro"] = {
284132,
},
["Recompensa do Desafiante Sinistro"] = {
284134,
284136,
284137,
284138,
284139,
},
["Alvo do Raio do AzerMEKA"] = {
284140,
},
["Kali - Feitiço de Teste da Área Cônica"] = {
284142,
},
["Abrir Tesouro"] = {
284143,
},
["Propulsores Pesados"] = {
284145,
},
["Brilhinhos!"] = {
284147,
284148,
},
["Evocar Memória Fraturada"] = {
284150,
},
["Crédito de Missão: Faixa do Martriste Capturada"] = {
284156,
},
["Sumir + Aparecer (Até o Cancelamento)"] = {
284160,
409090,
461977,
},
["Voltaic Flash Visual"] = {
284161,
},
["Fulgor Voltaico"] = {
284165,
284262,
284285,
287183,
287184,
288938,
288941,
288943,
288968,
},
["Genn Sai da Sala de Guerra"] = {
284170,
},
["Eliminar Ponto Final do Raio do AzerMEKA"] = {
284172,
},
["Descarga Hiperacelerada"] = {
284177,
},
["Explosão de Zepelins"] = {
284178,
},
["Ping Kimbul"] = {
284181,
},
["Zap!"] = {
284182,
295303,
366684,
391261,
456414,
1216805,
1294992,
1294995,
},
["Potencialização do Coração de Azeroth"] = {
284183,
},
["Golpe Desencorajador"] = {
284185,
},
["Kill Credit: Roles Collect"] = {
284186,
},
["Limpar Missões"] = {
284187,
311763,
323458,
},
["Rato de Porão por Um Dia"] = {
284195,
},
["Bandeira dos Ratos de Porão"] = {
284199,
284343,
459996,
},
["Deslocamento Temporal Instável"] = {
284206,
},
["Recompensa do Combatente Sinistro"] = {
284207,
284208,
284209,
284210,
284211,
},
["Aura Guardiã de Azala"] = {
284229,
},
["Aura Guardiã de Liam"] = {
284230,
},
["Gonk Event 01"] = {
284231,
},
["Gonk Event 02"] = {
284233,
},
["Gonk Event 03"] = {
284234,
},
["Escalando"] = {
284235,
388277,
417664,
417670,
440041,
1293627,
1293642,
1293645,
1293648,
},
["Kill Credit: Wine Delivered"] = {
284237,
},
["Vinho de Nomi"] = {
284238,
},
["Lançamento de Cadáver"] = {
284241,
284242,
284246,
284247,
321331,
321863,
324443,
},
["Taça de Vinho"] = {
284243,
345895,
1264653,
},
["Opening Statements Conversation"] = {
284244,
291828,
},
["Barganha de Bwonsamdi"] = {
284245,
288186,
289422,
289424,
289918,
},
["Paint Sprayers - Green"] = {
284248,
},
["[DNT] Capper RTC"] = {
284250,
284252,
289960,
289961,
292606,
292607,
293785,
293798,
294484,
},
["Evocar Brynja"] = {
284261,
284413,
286656,
},
["Lâmina Salteante"] = {
284263,
285028,
285047,
285050,
285055,
285056,
285058,
285134,
},
["Carregando Bebê Torga"] = {
284265,
},
["Cancelar Evocação de Brynja"] = {
284272,
},
["Evocar Vorrik"] = {
284274,
},
["Contrato da 7ª Legião"] = {
284275,
284292,
284293,
284294,
},
["Vincular Almas"] = {
284276,
284280,
297020,
297021,
},
["Contrato da Brigada da Honra"] = {
284277,
284295,
284296,
284297,
},
["Embody Hero Dummy Aura"] = {
284278,
},
["Conversa: Boas-vindas"] = {
284281,
},
["Vertex Color Yellow"] = {
284282,
},
["Evocar Segundo Ajudante"] = {
284284,
287972,
292140,
292142,
414256,
419167,
451888,
},
["No Navio A"] = {
284286,
},
["No Navio B"] = {
284287,
},
["Xal'atath, a Lâmina do Império Negro"] = {
284289,
},
["Aplicar Fase"] = {
284299,
284461,
336454,
342365,
},
["Evocar Sethraliss"] = {
284300,
},
["Açoite Tempestuoso"] = {
284302,
284305,
},
["Investida Inspiradora"] = {
284308,
286193,
287870,
460033,
},
["Frenesi dos Ratos de Porão"] = {
284309,
},
["Etérea"] = {
284311,
},
["Kill Credit - Body Exhumed (DNT)"] = {
284314,
},
["Culinária: Impossível Ativador de Soltar Bandeira Atordoado"] = {
284315,
},
["Salva das Marés"] = {
284316,
},
["Eliminar Tempestade"] = {
284317,
},
["Tesouro do Rival Sinistro"] = {
284318,
284319,
284320,
284321,
284322,
},
["Tesouro do Duelista Sinistro"] = {
284323,
284324,
284325,
284326,
284327,
},
["Tesouro do Elite Sinistro"] = {
284328,
},
["Evento de Abate"] = {
284329,
},
["Cinzas + Brasas Pesadas"] = {
284331,
},
["Investida Inspiradora - Fim"] = {
284336,
286203,
},
["Evocar Jani"] = {
284339,
},
["Purificação dos Restos"] = {
284340,
},
["Olhos Vermelhos Brilhantes"] = {
284344,
},
["Sem Puxão"] = {
284348,
},
["Evocar Cooper"] = {
284350,
},
["Ordens de Brynja"] = {
284351,
286658,
286667,
},
["Erguer Patrulheira Sombria"] = {
284353,
284386,
},
["Mineração de Murloc"] = {
284355,
284356,
},
["Palavras de Akunda"] = {
284357,
284358,
289052,
289054,
289104,
289106,
289107,
289108,
289109,
289110,
289111,
289112,
289113,
289114,
289115,
289116,
289117,
289118,
289119,
289120,
289121,
289122,
289123,
289124,
289126,
299653,
},
["Procela"] = {
284360,
284361,
284362,
284365,
284367,
284369,
284370,
},
["Erguer Patrulheiro Sombrio"] = {
284364,
284387,
291133,
291135,
},
["Invisible Man Transform Cancel"] = {
284368,
},
["Dust Puff (DNT)"] = {
284372,
},
["Vivo-morto"] = {
284377,
},
["Energização de Bwonsamdi"] = {
284380,
},
["Night Warrior Skybox"] = {
284382,
290853,
},
["Tentação do Mar"] = {
284383,
289160,
289178,
},
["Crescent Moon Skybox"] = {
284385,
291501,
},
["Canção Mesmerizante"] = {
284404,
284405,
284406,
284410,
284616,
286495,
286496,
},
["Ruína do Mar"] = {
284407,
304108,
304725,
},
["Encantar Núcleo de Poder Rúnico"] = {
284415,
},
["Solo Abrasador"] = {
284424,
424499,
425438,
425451,
},
["Choque de Chi"] = {
284434,
},
["Evocar Orbe Gélido"] = {
284435,
},
["Geração de Aplicação de Selo da Desforra"] = {
284437,
},
["Barrilete Flamejante"] = {
284442,
284759,
},
["Cena da Morte de Vol'jin"] = {
284444,
},
["Coletar Almas"] = {
284447,
},
["Teleporte de Loch Modan"] = {
284452,
},
["Reino da Morte"] = {
284455,
},
["Companhia dos Três"] = {
284456,
},
["Elementos Libertos"] = {
284463,
},
["Terra Incontida"] = {
284465,
398883,
398941,
},
["Fogo Incontido"] = {
284467,
},
["Aura da Retaliação"] = {
284468,
},
["Selo da Retaliação"] = {
284469,
},
["Bagata Mortal"] = {
284472,
},
["Julgamento: Ajuste de Contas"] = {
284474,
},
["Vórtice de Espírito"] = {
284475,
284478,
284479,
},
["Fim da Área de Combate da Pedra do Caos"] = {
284477,
},
["Libertar Ceifador"] = {
284482,
},
["Palpos"] = {
284483,
},
["Controlador da Ira dos Loas (Mítico)"] = {
284484,
},
["Teleporte para o Reino da Morte"] = {
284486,
},
["Escudo Verde"] = {
284487,
},
["Onda da Retaliação"] = {
284488,
},
["Ativador da Ira de Krag'wa"] = {
284490,
},
["Desativar Escudo Verde"] = {
284491,
},
["Ativador da Ira de Bwonsamdi"] = {
284492,
},
["Toxina do Pulso Rápido"] = {
284493,
},
["Cancelar Fase de Morte"] = {
284494,
},
["Spawn Nugg/Jussho"] = {
284497,
},
["Efeito de Teleporte em Massa"] = {
284498,
},
["Cosmético - Base do Caos"] = {
284499,
},
["Cospe-setas"] = {
284501,
284502,
284503,
292691,
292692,
297952,
},
["Finalização de Xal"] = {
284504,
},
["Protocolo de Conserto"] = {
284507,
286309,
300171,
},
["Desativar Escudo Vermelho"] = {
284509,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 2 - Ping"] = {
284510,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 1 - Ping"] = {
284515,
},
["Pulso Acelerado"] = {
284519,
318220,
318227,
318266,
318492,
318496,
1266845,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 3 - Ping"] = {
284520,
},
["Expulsão do Espírito"] = {
284521,
},
["Woodland Poison Notify Caster"] = {
284523,
},
["End Multi-Sided Strike"] = {
284526,
},
["Diamante do Protetor Inabalável"] = {
284527,
},
["Chamado da Fé Cegante"] = {
284528,
},
["Escudo Roxo"] = {
284532,
},
["Desativar Escudo Roxo"] = {
284534,
},
["Evocar Fantasma da Retaliação"] = {
284540,
},
["Evocar Fantasma da Raiva"] = {
284542,
},
["Evocar Fantasma do Massacre"] = {
284543,
},
["Evocar Fantasma da Ruína"] = {
284544,
284545,
},
["Diamante Exaurido"] = {
284546,
},
["Baluarte Solar"] = {
284547,
284548,
284552,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 1 - Ping for Last Question"] = {
284550,
},
["Escudo Amarelo"] = {
284551,
},
["Desativar Escudo Amarelo"] = {
284553,
},
["Escudo Azul"] = {
284555,
},
["Ametista do Rei das Sombras"] = {
284558,
},
["Desativar Escudo Azul"] = {
284560,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 2 - Ping for Last Question"] = {
284564,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 3 - Ping for Last Question"] = {
284566,
},
["Safira do Vento Favorável"] = {
284567,
},
["Escudo Laranja"] = {
284570,
},
["Play Scene, Lightforged Support (DNT)"] = {
284571,
},
["Desativar Escudo Laranja"] = {
284572,
},
["Por Anasterian!"] = {
284579,
},
["Ativar Aura"] = {
284580,
284581,
296335,
296352,
},
["Rainha Vermelha - Quarto Dois"] = {
284587,
},
["Disparo de Azerita Selvagem"] = {
284589,
289994,
},
["Bombardeio de Azerita"] = {
284590,
},
["Abdicar do Poder"] = {
284598,
},
["Desencantando Relíquia"] = {
284604,
},
["Black-out Conversation"] = {
284605,
},
["Ping Quest Complete (DNT)"] = {
284606,
},
["Reviver Espírito"] = {
284608,
1294556,
1294558,
1294559,
1294560,
},
["Rubi do Animus Concentrado"] = {
284611,
},
["Arcane Teleport Beacon"] = {
284612,
284617,
284619,
},
["Nativo do Reino da Morte"] = {
284613,
},
["Animus Concentrado"] = {
284614,
284624,
},
["Voo da Varanda"] = {
284615,
290410,
},
["Sujeira Estremecente"] = {
284623,
},
["Sem as Mãos"] = {
284626,
},
["Desencantar Relíquia Drusta"] = {
284627,
285279,
285506,
},
["Xal Deixa a Adaga"] = {
284629,
},
["Desenhar"] = {
284630,
},
["Uldir Defensive Beam"] = {
284631,
284632,
284633,
},
["Colocando Tridente"] = {
284634,
},
["Colocando Coroa"] = {
284635,
},
["Colocando Pedra"] = {
284636,
},
["Tomar Controle do Lança-arpão"] = {
284637,
},
["Chamas de A'lar"] = {
284638,
284639,
284640,
},
["Return with Bombs Credit"] = {
284641,
},
["Oceano Vazio"] = {
284642,
},
["Topázio do Sol Resplandecente"] = {
284645,
},
["Adaga Vazia"] = {
284646,
},
["Aura of Krag'wa"] = {
284647,
284650,
284655,
},
["Evocar A'lar"] = {
284648,
},
["Evocar Ash'alah"] = {
284649,
285209,
},
["Test Team Up 1"] = {
284651,
},
["Combate de Aeronaus"] = {
284652,
288147,
289607,
289889,
},
["Test Team Up 2"] = {
284653,
284654,
},
["Stand Aside Trigger"] = {
284659,
},
["COSMETIC - Bonfire W/ Smoke  (2.0, Low Performance) (DNT)"] = {
284660,
},
["Selo da Purificação"] = {
284662,
284676,
286537,
290448,
290450,
},
["Incandescência"] = {
284664,
375554,
385464,
385752,
385816,
456992,
},
["Evocar Pterrordax Montável do Navio A"] = {
284665,
},
["Criar Stout Enânica"] = {
284667,
},
["Clarão das Fênix"] = {
284669,
},
["Cancelar Evocação do Fogo-fátuo"] = {
284670,
},
["Ping Sira"] = {
284677,
285188,
286729,
},
["Salto Meteórico"] = {
284686,
284688,
284691,
284715,
293439,
296039,
296047,
296049,
296051,
298307,
},
["Evocar Pterrordax Montável do Navio B"] = {
284689,
},
["Trigger Bwonsamdi's Wrath"] = {
284690,
},
["Random Explosions (DNT)"] = {
284692,
284693,
},
["Endless Tincture of Fractional Power (DNT)"] = {
284696,
},
["Surging Alchemist Stone (DNT)"] = {
284697,
},
["Estandarte Naga"] = {
284698,
},
["Forma de Pedra Potencializada"] = {
284699,
284913,
285650,
},
["Controlador do Bombardeio"] = {
284714,
284717,
},
["Bundle of Hard Wood Trap (DNT)"] = {
284729,
},
["Crystal Aura"] = {
284731,
},
["Summon Lumberjack (DNT)"] = {
284732,
},
["Machado Atroz"] = {
284740,
284781,
290955,
},
["Cria do Vulto"] = {
284743,
284745,
},
["Transbordamento Necrótico"] = {
284748,
284749,
284750,
285252,
},
["Ultra Magnetizado"] = {
284753,
},
["Shade Small Spawn"] = {
284754,
},
["Cancel Personal Phase (DNT)"] = {
284757,
324428,
},
["Notificação do Lançador de Nanocombustão"] = {
284758,
},
["Maré Catastrófica"] = {
284760,
288696,
},
["Potencialização das Marés"] = {
284765,
286563,
288114,
},
["Conversa de Agro"] = {
284771,
284777,
},
["Espera da Conversa"] = {
284775,
},
["Aggro Convo"] = {
284778,
284779,
},
["Crackling Power Cosmetic Beam"] = {
284782,
},
["Espíritos Lúgubres"] = {
284786,
},
["Altar das Tempestades"] = {
284792,
},
["Trovão Férvido"] = {
284793,
},
["Fulgor da Sepultura"] = {
284796,
},
["Cadência dos Desossados"] = {
284797,
},
["Severamente Incandescente!"] = {
284798,
},
["Derek Proudmoore Revived (DNT)"] = {
284800,
},
["Aura Brilhante"] = {
284802,
},
["Armadura Titânica Otimizada em Protocamadas"] = {
284811,
},
["Sair do G.M.O.D"] = {
284813,
},
["Esmeralda das Raízes Terranas"] = {
284814,
},
["Raízes Terranas"] = {
284817,
},
["Construir Lança-praga Renegado"] = {
284819,
},
["Death Convo"] = {
284821,
284822,
284823,
284824,
},
["Kills Player Convo 01"] = {
284825,
284827,
284832,
284834,
},
["Kills Player Convo 02"] = {
284826,
284828,
284833,
284835,
},
["Escolta de Sef Iwen"] = {
284829,
},
["Detonação Calcinante"] = {
284831,
284846,
289915,
289916,
401525,
401628,
},
["Leaves Combat Convo"] = {
284836,
284838,
284839,
284841,
284845,
},
["Activation Area Aura"] = {
284842,
},
["Ability Callout Gift of Wind Convo 01"] = {
284847,
},
["Ability Callout Gift of Wind Convo 02"] = {
284848,
},
["Bombardeio Pestilento"] = {
284849,
284852,
284853,
284855,
284859,
284861,
284865,
284866,
285048,
285049,
288926,
},
["Ability Callout Gift of Wind Convo 03"] = {
284850,
},
["Toque do Fim"] = {
284851,
295479,
},
["Ability Callout Lacerating Claws Convo 01"] = {
284854,
},
["Ability Callout Lacerating Claws Convo 02"] = {
284856,
},
["Ability Callout Lacerating Claws Convo 03"] = {
284857,
},
["Ability Callout Mark of Prey Convo 01"] = {
284862,
},
["Ability Callout Mark of Prey Convo 02"] = {
284863,
},
["Potencialização Maior das Marés"] = {
284864,
},
["Tidepriest Soul Visual"] = {
284867,
289247,
},
["Muralha de Névoa"] = {
284868,
1229233,
},
["Ability Callout Mark of Prey Convo 03"] = {
284869,
},
["Ability Callout Thundering Storm Convo 01"] = {
284870,
},
["Ability Callout Thundering Storm Convo 02"] = {
284872,
},
["Teleport To Jaina Fight"] = {
284876,
},
["Ability Callout Thundering Storm Convo 03"] = {
284878,
},
["Controlador do Navio"] = {
284880,
},
["Opala da Raiva Incontida"] = {
284881,
},
["Sábio Fantasmagórico"] = {
284884,
},
["Sebe Autopodadeira"] = {
284885,
292332,
292333,
292985,
294954,
},
["Anel do Caos"] = {
284892,
306617,
306618,
306646,
},
["Sira Threat 1"] = {
284893,
},
["Sira Threat 2"] = {
284894,
},
["Sira Threat 3"] = {
284895,
},
["Larry Rep 1"] = {
284896,
},
["Sira's Glaive Swipe Visual"] = {
284899,
},
["Deep Horde - Rep Dude Reputation 1"] = {
284900,
},
["Avatar do Sofrimento"] = {
284901,
284902,
284909,
},
["Pegar Metal Antigo"] = {
284908,
},
["Passo Meteórico"] = {
284914,
284960,
},
["Nazjatar Rep Dude 1 - XP Bar"] = {
284916,
},
["Praga de Sapos"] = {
284917,
284918,
284933,
285041,
291126,
291127,
291128,
291129,
291130,
},
["Tomar Posto Avançado"] = {
284919,
284920,
284921,
284922,
284923,
284924,
284925,
284926,
284927,
284928,
284929,
284930,
284932,
},
["Translocation Pedestal Visual (Brackish Orb)"] = {
284931,
},
["Sofrimento em Massa"] = {
284935,
284936,
284939,
},
["Lamúria da Ganância"] = {
284941,
284942,
},
["Prisão da Guardiã"] = {
284946,
284947,
284948,
284949,
315383,
},
["Glaive de Maiev"] = {
284951,
284952,
},
["Papagaio Morto"] = {
284954,
},
["Carregar Metal Derretido"] = {
284955,
},
["Guia de Maiev"] = {
284956,
},
["Fim do Sofrimento"] = {
284957,
},
["Sair das Sombras"] = {
284962,
284963,
},
["Vol'jin Escoltado"] = {
284964,
},
["Teleporte para Elevador"] = {
284967,
},
["Kill Credit: Delaryn's Body Found"] = {
284969,
},
["Lantern Aura"] = {
284970,
284980,
},
["Purified Shard of the Scale - Equip Effect - New Version 8.1"] = {
284971,
},
["Kill Credit: Level Up Training"] = {
284972,
285068,
},
["Ganho de Nível: Treinamento Completo"] = {
284974,
285067,
},
["Kill Credit: Training Skill - Normal Wildlife"] = {
284981,
},
["Blight Trigger"] = {
284985,
},
["Mover Laminária para a Posição"] = {
284993,
},
["Poeira de Zumbi"] = {
284994,
284995,
292269,
},
["Larry Rep 1 Próximo"] = {
284996,
},
["Punhos Cobertos de Algas"] = {
284997,
285378,
},
["Forjar!"] = {
284999,
285001,
},
["Coberto de Algas"] = {
285000,
285002,
},
["Totem de Poeira de Zumbi"] = {
285003,
},
["Caminhada pelas Memórias"] = {
285004,
},
["Larry Rep Dude 1 - Interact Credit"] = {
285008,
},
["Visgo do Sapo Venenoso"] = {
285010,
},
["Ativador da Praga"] = {
285011,
},
["Sinalizar para Nathanos"] = {
285012,
285013,
},
["Chuva de Moedas"] = {
285014,
285027,
285046,
405493,
405616,
405617,
},
["Cancelar Sinal para Nathanos"] = {
285016,
},
["Ira das Profundezas"] = {
285017,
285040,
285064,
285070,
285071,
285072,
288061,
288109,
288113,
288115,
},
["Gume Rodopiante"] = {
285020,
},
["Estilhaço Reluzente da Escama - Efeito ao Equip - Nova Versão 8.1"] = {
285023,
},
["Larry Rep Dude 2 - Interact Credit"] = {
285033,
},
["Larry Rep 2"] = {
285035,
},
["Larry Rep 2 Próximo"] = {
285036,
},
["Cancel Auras (DNT)"] = {
285043,
353496,
354014,
354301,
363285,
},
["Toxina de Sapo"] = {
285044,
},
["Criar Minério de Prata Procelosa não Santificado"] = {
285051,
},
["Silêncio, Mortal!"] = {
285057,
},
["Paralisado pelo Assombro"] = {
285059,
},
["Dádiva de N'Zoth"] = {
285061,
295689,
313334,
313609,
},
["Dádiva Concedida"] = {
285062,
},
["Nazjatar Rep Dude 2 - XP Bar"] = {
285065,
},
["Poça Congelante"] = {
285075,
},
["Manter Evocação de Brann"] = {
285076,
},
["Calções do Mar Profundo Aprimorados"] = {
285077,
},
["Luvas do Mar Profundo Aprimoradas"] = {
285078,
},
["Botas de Brumescama Aprimoradas"] = {
285079,
},
["Grevas de Brumescama Aprimoradas"] = {
285080,
},
["Cinturão de Tempestaço Aprimorado"] = {
285081,
},
["Guarda-pernas de Tempestaço Aprimorados"] = {
285082,
},
["Botas da Tempestade Aprimoradas"] = {
285083,
},
["Perneiras da Tempestade Aprimoradas"] = {
285084,
},
["Calções do Mar Profundo Fortificados"] = {
285085,
},
["Luvas do Mar Profundo Fortificadas"] = {
285086,
},
["Botas de Brumescama Fortificadas"] = {
285087,
},
["Grevas de Brumescama Fortificadas"] = {
285088,
},
["Cinturão de Tempestaço Fortificado"] = {
285089,
},
["Guarda-pernas de Tempestaço Fortificados"] = {
285090,
},
["Botas da Tempestade Fortificadas"] = {
285091,
},
["Perneiras da Tempestade Fortificadas"] = {
285092,
},
["Calções do Mar Profundo Temperados"] = {
285093,
},
["Luvas do Mar Profundo Temperadas"] = {
285094,
},
["Botas de Brumescama Temperadas"] = {
285095,
},
["Grevas de Brumescama Temperadas"] = {
285096,
},
["Cinturão de Tempestaço Temperado"] = {
285097,
},
["Guarda-pernas de Tempestaço Temperados"] = {
285098,
},
["Botas da Tempestade Temperadas"] = {
285099,
},
["Perneiras da Tempestade Temperadas"] = {
285100,
},
["Ondulação Marítima"] = {
285118,
285125,
287900,
288258,
290692,
290693,
290694,
},
["Agoniado"] = {
285135,
},
["Breu Absoluto - Restaurar"] = {
285137,
},
["Restaurar Verde"] = {
285138,
},
["Lançador de Inimigos"] = {
285150,
285152,
285153,
},
["Grande Salão"] = {
285159,
},
["Fortaleza"] = {
285161,
316605,
},
["Tidal Empowerment Dummy"] = {
285164,
285174,
},
["Objective Complete - Incursions"] = {
285170,
},
["Talho do Oblívio"] = {
285180,
285185,
285210,
285214,
285225,
285226,
},
["Andar no G.M.O.D."] = {
285182,
285183,
},
["Ping Nathanos"] = {
285189,
285245,
289249,
},
["Lâminas Serrilhadas Removíveis"] = {
285191,
},
["AI Grant Healthstone Charges"] = {
285192,
},
["Murchidão da Morte"] = {
285195,
289926,
},
["Atirar Espinheiro Agarrante"] = {
285198,
285218,
285219,
285220,
285870,
286148,
286149,
286172,
286571,
289329,
},
["Assenta-minas"] = {
285199,
},
["Poder de um Chefe"] = {
285208,
285216,
},
["Evocar Lyana"] = {
285211,
285238,
285262,
285337,
285338,
285935,
285936,
},
["Salvar Ash'alah"] = {
285217,
},
["Alma Coletada"] = {
285222,
346507,
},
["Kill Credit: Training Skill - Large Wildlife"] = {
285235,
},
["Cleansing"] = {
285240,
},
["Batida da Cisão"] = {
285250,
407125,
},
["Evocar Elemental da Maré"] = {
285257,
},
["Xal'atath Consumes"] = {
285258,
},
["Segurando Cabeça de Orc"] = {
285260,
},
["Kill Credit: Training Skill - Normal Naga"] = {
285263,
},
["Kill Credit: Training Skill - Large  Naga"] = {
285264,
},
["Kill Credit: Training Skill - Normal Ghost"] = {
285265,
},
["Clean me!"] = {
285273,
},
["Dádiva Removida"] = {
285278,
297664,
},
["Ondas Calcinantes"] = {
285280,
285281,
},
["Throw Orc Head"] = {
285282,
},
["Aparato de Cair Fora do Gallywix"] = {
285283,
285284,
285286,
285287,
285288,
285289,
},
["Spawn Orc Head"] = {
285291,
},
["Marés Gélidas"] = {
285292,
285302,
285305,
},
["Ativar G.P.G."] = {
285293,
285294,
285312,
285313,
285314,
286180,
286181,
286182,
286183,
286184,
286185,
},
["Iluminar o Caminho"] = {
285295,
285486,
285937,
351491,
352981,
452895,
452903,
452905,
460269,
},
["Ready to Use the Lantern"] = {
285296,
},
["Onde Ele Tombou"] = {
285298,
},
["Confronto com Bwonsamdi"] = {
285300,
},
["Embassy Credit"] = {
285303,
285317,
},
["Order Army (DNT)"] = {
285304,
288863,
289217,
},
["Order Fleet (DNT)"] = {
285306,
},
["Launch Next Quest"] = {
285308,
},
["Exército de Rakera"] = {
285309,
},
["Mortalha dos Sussurros"] = {
285310,
292590,
292594,
},
["Cancel G.P.G. Aura"] = {
285315,
285316,
},
["Tempestade Eletrificada"] = {
285319,
285321,
285322,
394768,
394769,
394773,
},
["Order Flyers (DNT)"] = {
285320,
},
["Exumando Restos"] = {
285327,
},
["Kali - Test Channel"] = {
285328,
},
["Regeneração Sobrenatural"] = {
285333,
},
["Voadores Zandalari"] = {
285336,
},
["Névoa Misteriosa"] = {
285341,
},
["Rastro Energizante"] = {
285342,
285348,
},
["Poção Humanizadora"] = {
285343,
285429,
287431,
290426,
290429,
290685,
},
["Armar Mina"] = {
285344,
285351,
},
["Olhos Enlouquecedores de N'Zoth"] = {
285345,
285932,
285951,
286110,
295737,
},
["Peste do Fogo"] = {
285346,
285347,
285349,
285355,
},
["Uivo da Tempestade"] = {
285350,
285426,
287144,
311148,
311149,
311155,
},
["Play RTC: [TNW] Tyrande's Darkening Event"] = {
285352,
},
["Play RTC: [TNW] Tyrande's Darkening"] = {
285354,
291099,
},
["Lançar Mina"] = {
285356,
},
["Fã de Camisetas"] = {
285357,
},
["Ajuda de Talanji"] = {
285358,
},
["Olhar Perfurante de N'Zoth"] = {
285359,
285367,
},
["Zênite da Dama Branca"] = {
285360,
},
["Pedra de Regresso do Ancião Lunar"] = {
285362,
},
["Talanji e Baine"] = {
285364,
287935,
},
["Summon Talanji Ride (DNT)"] = {
285365,
288348,
288354,
288668,
},
["Branquidão"] = {
285369,
},
["Electric Wake Freezing Tidepool Absorb Visual"] = {
285371,
},
["Olhos de N'Zoth"] = {
285376,
},
["Mina de G.U.3.R.R.4."] = {
285377,
1215039,
1215072,
1216431,
1216432,
1216433,
},
["Ira Primeva"] = {
285381,
468881,
},
["Cobertura de Algas"] = {
285382,
},
["Dispensar Baine e Talanji"] = {
285387,
},
["Jatos Canalizados"] = {
285388,
285468,
1216282,
1216286,
1216397,
1216402,
},
["Cancelar Baine e Talanji"] = {
285389,
},
["Campo Eletromagnético"] = {
285391,
285888,
291142,
291143,
291144,
291145,
},
["Confrontar a Val'kyr"] = {
285392,
285395,
},
["Cancelar Vol'jin"] = {
285396,
},
["Vínculo Vodu"] = {
285397,
285401,
},
["Interrupção da Exploração da Esfera do Oblívio"] = {
285398,
285399,
},
["[DNT] GY's test spell"] = {
285400,
},
["Energized Remnant Visual"] = {
285419,
},
["Portão da Morte do Bwonsamdi"] = {
285421,
285422,
285439,
285480,
},
["Pedra de Regresso Adorável de Ligeirinho Coração"] = {
285424,
},
["Evocar Resto Energizado"] = {
285425,
},
["Chamas da Bruma"] = {
285428,
},
["Monge Somente modo Heroico"] = {
285430,
},
["Canhão de Chamas \"Oculto\""] = {
285437,
285440,
285443,
294977,
},
["Luz Petrificante"] = {
285441,
285442,
},
["Dádiva de N'Zoth: Obscuridade"] = {
285446,
285453,
285457,
285461,
285462,
285465,
285467,
},
["BOMBA-ratinar"] = {
285454,
285460,
},
["Anel de Gelo"] = {
285459,
287198,
287199,
288213,
290036,
305501,
},
["The Dead of Night Wrap Up"] = {
285463,
},
["Dead of Night Wrap Up"] = {
285464,
},
["Fluxo Congelado"] = {
285471,
285472,
},
["Lança-camisetas"] = {
285473,
285474,
},
["Surto de Jakamita"] = {
285475,
285476,
},
["Obscuridade"] = {
285477,
},
["Choque Debilitante"] = {
285478,
},
["Ferocidade do Skrog"] = {
285482,
285483,
},
["Pronto para Usar a Lanterna"] = {
285487,
285938,
},
["Raízes Engolidoras"] = {
285488,
285613,
286416,
286499,
286776,
},
["Poder dos Bocanera"] = {
285489,
285490,
},
["Confrontando o Lich Rei"] = {
285491,
285492,
287930,
},
["Iniciar Próxima Missão"] = {
285493,
286592,
287178,
},
["Tocado pela Lua"] = {
285495,
285496,
},
["Pôr no Chão"] = {
285498,
285683,
285711,
356358,
426814,
},
["Orgulho de Gurubashi"] = {
285499,
285500,
},
["Focusing Ruby Visual"] = {
285502,
},
["Arcane Amethyst Visual"] = {
285505,
},
["Barril de Munição"] = {
285507,
285508,
285566,
292899,
292900,
},
["Amarra da Abominação"] = {
285510,
},
["Manejo da Balista"] = {
285511,
1234739,
1237386,
1238884,
1238885,
},
["\"Dead of Night\" Begin"] = {
285517,
},
["\"The Dead of Night\" Text Cooldown"] = {
285518,
},
["Fantasia de Cabeça de Dragão Azul"] = {
285519,
},
["Fantasia de Cabeça de Dragão Verde"] = {
285520,
},
["Fantasia de Corpo de Dragão Azul"] = {
285521,
},
["Fantasia de Corpo de Dragão Verde"] = {
285522,
},
["Fantasia de Cauda de Dragão Azul"] = {
285523,
},
["Fantasia de Cauda de Dragão Verde"] = {
285524,
},
["Runa Vantus: Campeã da Luz"] = {
285535,
285553,
},
["Runa Vantus: Grong"] = {
285536,
285554,
},
["Runa Vantus: Mestres Flamejade"] = {
285537,
285555,
289195,
289196,
},
["Runa Vantus: Opulência"] = {
285538,
285556,
},
["Runa Vantus: Conclave dos Escolhidos"] = {
285539,
285557,
},
["Runa Vantus: Rei Rastakhan"] = {
285540,
285558,
},
["Runa Vantus: Grão-faz-tudo Mekkatorque"] = {
285541,
285559,
},
["Runa Vantus: Bloqueio da Muralha de Tempestade"] = {
285542,
285560,
},
["Runa Vantus: Grã-senhora Jaina Proudmore"] = {
285543,
285561,
},
["Terror Incognoscível"] = {
285562,
285713,
},
["Initial talk at Rastakhan's body (DNT)"] = {
285563,
291575,
},
["Bile Corrosiva"] = {
285565,
388349,
460976,
470612,
1292185,
},
["Vermingue"] = {
285568,
286187,
},
["Pós-combustores"] = {
285569,
},
["Disparo Murchante"] = {
285570,
285866,
},
["\"The Dead of Night\" Start"] = {
285571,
},
["Projétil da Tumba"] = {
285572,
288693,
},
["Destacar Inimigos"] = {
285573,
285574,
},
["Chute Abalroante Ascendente"] = {
285579,
},
["Teleportar para Tesouro Zandalari"] = {
285580,
},
["Pulo Heroico"] = {
285581,
},
["_JKL - Test Confirmation Prompt"] = {
285583,
},
["Escudo Masculino Vargul"] = {
285589,
},
["Selo de Bwonsamdi"] = {
285590,
285592,
286664,
286669,
286671,
286695,
291156,
},
["Runa Vantus: Batalha de Dazar'alor"] = {
285591,
285639,
285640,
285641,
},
["Ghost Trap Stealth (DNT)"] = {
285593,
},
["Despertar Sombrio"] = {
285599,
285807,
286784,
453271,
},
["Invis Self"] = {
285601,
},
["Aprisionamento Umbrático"] = {
285603,
285604,
285605,
285618,
285635,
285636,
286493,
286494,
286517,
},
["Grandificado"] = {
285622,
285841,
285999,
286179,
286230,
287425,
287430,
},
["Ritual Val'kyr"] = {
285625,
},
["Defendendo Ritual Val'kyr"] = {
285626,
285627,
},
["_JKL - Item Targeting Test"] = {
285631,
},
["Cancelar todo o Ritual Val'kyr"] = {
285633,
},
["Pata de Tigre"] = {
285634,
},
["Dádiva de N'Zoth: Histeria"] = {
285638,
285642,
},
["Guinchado de Batalha"] = {
285643,
},
["Máscara Tiki Encantada"] = {
285644,
},
["Espíritos de Xuen"] = {
285645,
285647,
286497,
287015,
287016,
},
["Cancel Auras Clean Up"] = {
285648,
291585,
},
["Tormento Insaciável"] = {
285652,
295609,
},
["Devorar os Indignos"] = {
285653,
285676,
},
["Detonação de Raio"] = {
285654,
},
["Elimina ameaça do outro barco"] = {
285656,
},
["Núcleo de Macacopositor"] = {
285658,
285659,
285661,
},
["Descarregar Núcleo de Macacopositor"] = {
285660,
},
["Kill Credit: Val'kyr Ritual Defended"] = {
285664,
},
["Lâmina Desbastante"] = {
285673,
},
["Quizla Sitting On Post (Goblin Female)"] = {
285675,
},
["Trevas Purgantes"] = {
285677,
},
["Tubarão-adaga Jovem"] = {
285678,
},
["Esquentando!"] = {
285682,
},
["Chutar Tubarão"] = {
285684,
},
["Dádiva de N'Zoth: Loucura"] = {
285685,
},
["Ácido Explosivo"] = {
285691,
},
["Periodic Energy Check"] = {
285692,
},
["Matriz de Invisibilidade Estática"] = {
285693,
285731,
},
["Feitiços de Bombardeiro Ácido"] = {
285695,
},
["Ancient Drust Ash Visual (DNT)"] = {
285698,
},
["[DNT] Cosmetic Bruto Passengers"] = {
285705,
},
["Isca de Arenque Escarlate"] = {
285706,
285895,
},
["AI Buff Watcher"] = {
285707,
},
["Frozen Solid Summon"] = {
285709,
},
["[DNT] Crowd Scene"] = {
285710,
},
["Translocation Pedestal Visual (Arcane Orb)"] = {
285714,
},
["Cancel Acid Bomber Spells"] = {
285715,
},
["Grain Sack Visual"] = {
285723,
},
["Estilhaço de Vesara"] = {
285724,
285729,
285730,
287498,
},
["Cosmetic - Lava Geyser"] = {
285733,
},
["Cosmetic - Lava Bubble"] = {
285735,
},
["Eclipse Calcinante"] = {
285738,
285812,
404513,
404515,
404516,
404517,
},
["Exit Iron Star (No Teleport)"] = {
285740,
},
["Ativar Pedestal"] = {
285744,
},
["\"Dark Ranger Round-up\" Text Cooldown"] = {
285746,
},
["Shift Phase"] = {
285747,
287056,
292143,
309818,
350756,
417553,
},
["Talanji Desmontar"] = {
285749,
},
["Fire Ship to Ship Cannons Checker"] = {
285751,
285754,
},
["Play IGC: [TOD] Terror of Darkshore"] = {
285752,
286006,
},
["Cosmetic - Boss Submerged"] = {
285753,
},
["Fuga de Tol Dagor"] = {
285755,
},
["Impasse"] = {
285758,
},
["Glaive da Guardiã"] = {
285765,
285766,
285791,
285794,
287048,
},
["8.0 Raid - Uldir - Reorigination Array - Boss Killed Credit"] = {
285767,
},
["Alerta os Jogadores da Liberação do Selo (Retaliação) - Frida"] = {
285768,
},
["Alerta os Jogadores da Liberação do Selo (Ajuste de Contas) - Frida"] = {
285769,
},
["Warn Players of Blinding Faith"] = {
285771,
},
["Evocar Usha Ranca-olho"] = {
285772,
285778,
},
["Ping Actors"] = {
285774,
292202,
},
["Hide Player Scene"] = {
285779,
},
["Conversation: Megs and Morton's Plan"] = {
285781,
},
["Tornando-se Proudmore"] = {
285783,
285796,
286083,
},
["Rastreador de Goblin"] = {
285784,
},
["Temp Kill Credit"] = {
285785,
},
["Detecção do G.O.P.E."] = {
285786,
285787,
285788,
285789,
},
["Ordens de Ataque"] = {
285790,
},
["Controle de Velocidade da Água"] = {
285797,
},
["Matador do Avatar"] = {
285798,
},
["Marker Flag Ping"] = {
285802,
},
["Extrator de Azerita"] = {
285806,
285848,
},
["Atiçador Goblínico"] = {
285809,
285824,
},
["Revelando"] = {
285810,
331998,
331999,
1220772,
},
["Implantar Extrator"] = {
285811,
285850,
},
["Evocar Guardião Imorredouro"] = {
285820,
286165,
},
["Real Big Power: Cosmetic Phase"] = {
285830,
},
["Extrair Azerita"] = {
285836,
285837,
285856,
},
["Moral do Líder"] = {
285838,
},
["Jump Starting"] = {
285839,
},
["Apply Equipment"] = {
285842,
},
["Tarântula de Cristarrubra"] = {
285843,
},
["Salto Inicial"] = {
285845,
},
["Guardas Próximos"] = {
285847,
285849,
285851,
285852,
285872,
},
["Extraindo Azerita"] = {
285854,
},
["Chute Debilitante"] = {
285855,
286486,
},
["Chute Alto"] = {
285857,
},
["Posicionar Xal'atath"] = {
285862,
},
["Grotão do Grong"] = {
285863,
},
["Andar no A.M.M.O.D."] = {
285864,
285865,
285914,
288468,
288471,
288476,
288583,
288584,
288585,
288586,
288591,
},
["Maiev's Melee Range"] = {
285869,
},
["Grong está Próximo"] = {
285876,
},
["Apagão Mental"] = {
285878,
285879,
},
["Aprimoramento de Posto Avançado"] = {
285881,
285962,
286355,
286412,
286668,
286756,
},
["Credit - Soul Absorbed"] = {
285886,
},
["Soul Energy Big Fill"] = {
285887,
},
["Malho Selvagem"] = {
285893,
285894,
289489,
},
["Xal'atath Alimentada"] = {
285896,
},
["Runa Vantus: O Conluio Incansável"] = {
285897,
285900,
},
["Runa Vantus: Uu'nat, Emissário do Caos"] = {
285898,
285901,
},
["Hide Boat Ride NPCs"] = {
285899,
},
["Runa Vantus: Caldeirão das Tempestades"] = {
285902,
285925,
285926,
285927,
},
["Trigger Conversation"] = {
285903,
307424,
307425,
307962,
307967,
307969,
316658,
316660,
326681,
326691,
383957,
441654,
450810,
450812,
463695,
},
["Teleport Pad"] = {
285905,
},
["[DNT] Ping"] = {
285906,
285908,
299183,
305775,
368423,
368561,
368562,
368873,
369027,
369315,
369430,
369464,
396946,
396947,
396949,
396950,
396951,
396952,
396953,
396955,
396956,
412039,
418511,
419080,
420352,
421477,
423553,
424971,
428989,
434746,
435212,
435463,
435542,
441719,
441787,
442203,
443647,
445953,
445954,
445956,
456615,
456917,
457350,
457647,
457649,
459661,
459862,
463757,
467845,
467846,
467847,
468505,
468533,
469581,
1214365,
1214366,
1214942,
1221924,
1222885,
1225659,
1227021,
1227067,
1237914,
1238927,
1250911,
1254045,
1254068,
1254069,
1254091,
1256538,
1256539,
1256797,
1258859,
1260238,
1266334,
1266672,
1279702,
1300522,
1300700,
1300726,
1302389,
1306078,
},
["Bênção da Guerreira da Noite"] = {
285907,
290834,
},
["Blight Visual"] = {
285909,
},
["Kill Credit + Teleport"] = {
285912,
},
["Telaamon Duel"] = {
285913,
},
["Postura de Cansaço"] = {
285920,
285922,
},
["Bola Curva Alta"] = {
285921,
},
["Teleport: Dwarf Paladin"] = {
285930,
},
["Teleport: Zandalari Paladin"] = {
285931,
},
["Water Channel Omni"] = {
285934,
},
["Plantando Explosivos"] = {
285943,
},
["Ventos Acelerantes"] = {
285945,
},
["Air Channel Omni"] = {
285946,
},
["Soul Missile (DNT)"] = {
285947,
},
["Escultural"] = {
285948,
},
["Fire Channel Omni"] = {
285952,
288781,
},
["Bandeira Sinalizadora"] = {
285955,
},
["Provocação da Bandeira"] = {
285956,
},
["Horde Crate Visual"] = {
285957,
},
["De Peito Aberto"] = {
285958,
285959,
290186,
},
["Evocar Grong"] = {
285960,
287170,
},
["Exit (DNT)"] = {
285961,
285992,
290204,
290205,
290206,
},
["Vitalidade Restauradora"] = {
285966,
},
["Dust Cloud Impact (Massive)"] = {
285967,
},
["WIP Trap Announce"] = {
285969,
},
["Exército Zandalari"] = {
285970,
},
["Casca Estilhaçada"] = {
285971,
},
["Saraivada de Canhão Devastador"] = {
285972,
},
["Bênção dos Loas"] = {
285974,
},
["Earth Channel Omni"] = {
285977,
},
["Kill Credit: Hopper Phase Survived"] = {
285983,
},
["Shared - Arena - On Match End - Both Teams"] = {
285984,
},
["Shared - Arena - On Match End - Winning Team"] = {
285985,
},
["Shared - Arena - On Match End - Losing Team"] = {
285986,
},
["Worship Cosmetic"] = {
285987,
285988,
},
["Grong"] = {
285990,
286216,
286365,
},
["Finish Ride (DNT)"] = {
285991,
},
["Rugido Feroz"] = {
285994,
285996,
285998,
290574,
290575,
456146,
},
["Espíritos do Ouro"] = {
285995,
},
["Outpost Upgrade: Zul'jan Ruins"] = {
286005,
},
["Canalizar Ouro"] = {
286026,
},
["Stun Bot Self Destruct Timer"] = {
286030,
286034,
},
["Pedra de Regresso do Jardineiro Nobre"] = {
286031,
},
["Irrupção de Ouro"] = {
286033,
286035,
286038,
286039,
},
["WIP Dire Bat Escape Emote"] = {
286036,
},
["Estouro de Ouro"] = {
286040,
},
["Stun Bot High Energy Warning Visual"] = {
286041,
},
["Teleport: Treasure Guardian"] = {
286043,
},
["Teleport: Loa Council"] = {
286044,
},
["Teleport: King Rastakhan"] = {
286045,
},
["Teleport: Mekkatorque"] = {
286048,
},
["Sanguinated Feast Bunny Cosmetic"] = {
286049,
},
["Banquete Sanguinolento"] = {
286050,
287108,
287110,
287112,
},
["Hiperaceleração"] = {
286051,
},
["Teleport: Sea Priest Harbor"] = {
286052,
},
["Teleport: Jaina"] = {
286053,
},
["Dano Até Mandar Parar"] = {
286059,
},
["Falar"] = {
286065,
286140,
286247,
286249,
286250,
300085,
308215,
419587,
},
["Heroes Active Aura"] = {
286076,
},
["Basta de Proudmore"] = {
286078,
286151,
},
["Vínculo de Manapuff: Gnomeregan"] = {
286079,
},
["Adentrar Tol Dagor"] = {
286080,
},
["WIP Stand and Defend Emote"] = {
286088,
},
["Evocar Umbric"] = {
286093,
},
["Summon Kelsey in Tank"] = {
286095,
286097,
},
["Summon Umbric"] = {
286096,
},
["Talk to Warden"] = {
286100,
},
["Marker Reached"] = {
286101,
},
["Waiting"] = {
286102,
},
["Interferência!"] = {
286105,
},
["Summons Dismount (DNT)"] = {
286112,
},
["Quest Credit: Lornesta Mine Captured"] = {
286113,
288234,
},
["Conversation: Reach the Marker"] = {
286115,
},
["Orange Visual"] = {
286116,
},
["Conversation: Test Intelligence"] = {
286118,
},
["Expurgar Sombra"] = {
286119,
},
["Kill Credit: Marker Reached"] = {
286120,
},
["Sombras Replicantes"] = {
286121,
286130,
286131,
286175,
382506,
},
["Conversation: Test Strength"] = {
286128,
},
["Fim da Barreira"] = {
286132,
},
["Barrier Spawn Spell"] = {
286133,
286137,
287759,
},
["Rolagem de Bônus do Campo de Batalha"] = {
286134,
},
["Transformação da Lata"] = {
286136,
290258,
},
["Atualizar Habilidades"] = {
286141,
},
["Toque do N'Zoth"] = {
286146,
},
["Pode Ver o Marcador"] = {
286150,
},
["Chave Laranja"] = {
286152,
},
["Conversation: Testing Complete"] = {
286155,
},
["Ir para Casa"] = {
286158,
307532,
309539,
329953,
330315,
355875,
},
["Plataforma de Teleporte"] = {
286160,
286162,
286200,
397264,
1213592,
1213609,
},
["Segurando Saco de Tesouro + Bandeira Pirata (Kultireno Magriço)"] = {
286173,
},
["Estandarte de Flibusteiros Neblineiros"] = {
286177,
},
["Calibragem"] = {
286178,
440722,
440726,
440727,
458102,
1232058,
1232059,
1232060,
},
["Crédito de Abate: Núcleo Calibrado"] = {
286188,
},
["Galinha Roxa"] = {
286192,
},
["Mega-atordoamento"] = {
286194,
},
["Visual Roxo"] = {
286195,
},
["Frenesi Neblineiro"] = {
286196,
},
["Aura do Estandarte"] = {
286197,
},
["Usar Imagem Espelhada de Alvo de GPG"] = {
286198,
286205,
286238,
286240,
},
["Usar Imagem Espelhada de Alvo de GPG 1"] = {
286199,
286239,
286243,
},
["Usar Visual de Alvo de GPG"] = {
286201,
286237,
286241,
},
["Espírito Flutuante"] = {
286202,
1243104,
},
["Visual Verde"] = {
286214,
},
["Mola Verde"] = {
286215,
},
["Visual Amarelo"] = {
286217,
},
["Parafuso Amarelo"] = {
286219,
},
["Grandificar"] = {
286220,
286228,
286248,
},
["Visual Azul"] = {
286223,
},
["Andando na Caravana"] = {
286224,
},
["Engrenagem Azul"] = {
286226,
},
["Decreto da Luz"] = {
286229,
286231,
286232,
395605,
},
["Bandeira de JxJ - Cosmética da Aliança"] = {
286233,
},
["Bandeira de JxJ - Cosmética da Horda"] = {
286234,
},
["Ghost Trap Activated (DNT)"] = {
286236,
},
["Conversa: Marcador Alcançado"] = {
286246,
},
["Waiting: Not Recommended"] = {
286251,
},
["Conversa: Não Recomendado"] = {
286252,
},
["Conversa: Recomendado"] = {
286253,
},
["Waiting: Noted"] = {
286254,
},
["Teleporte: Sacrário de Sef Iwen"] = {
286255,
},
["Flibusteiro Neblineiro por Um Dia"] = {
286257,
},
["Evocar Flibusteiro Neblineiro"] = {
286258,
},
["Visual de Aparecimento do Gerador de Escudo"] = {
286259,
},
["Imagem Espelhada de Visual de Alvo da Lanterna"] = {
286261,
286264,
286286,
},
["Visual de Alvo da Lanterna"] = {
286265,
286266,
286287,
286288,
},
["Capitão Bolacha"] = {
286268,
},
["Conversa: Que Tamanhão!"] = {
286273,
},
["Manto Desgastado"] = {
286277,
},
["Barragem Neblineira"] = {
286280,
},
["Penalidade do Gerador de Escudo Morto"] = {
286282,
},
["Teste de Penalidade do Gerador de Escudo Morto"] = {
286283,
},
["Matar Gerador de Escudo"] = {
286285,
},
["Severamente Danificado"] = {
286289,
},
["Rastreador da Vida do Guardião"] = {
286291,
},
["Lançamento da IA - Barragem de Canhão"] = {
286293,
},
["Golpe Convincente"] = {
286305,
},
["Sylvana se Vai"] = {
286308,
},
["Evocar Máquina Toupeira 01"] = {
286311,
},
["Evocar Máquina Toupeira 02"] = {
286312,
},
["Montando um Protótipo de Bombardeiro"] = {
286323,
},
["Evocar Guarda de Fogo"] = {
286325,
286359,
},
["Pedra de Regresso do Engolidor de Fogo"] = {
286331,
},
["Sinalizando Canhoneiros"] = {
286332,
},
["Salvaguarda do Gladiador"] = {
286341,
286342,
288756,
293809,
},
["Imprecação do Gladiador"] = {
286348,
286349,
294127,
302144,
305105,
305106,
305108,
305109,
305249,
305251,
305252,
358259,
360090,
363715,
},
["Waiting: Enough for Now"] = {
286352,
},
["Pedra de Regresso do Folião da CervaFest"] = {
286353,
},
["Amedrontado!"] = {
286363,
1233788,
},
["Canhão do Demolidor"] = {
286364,
},
["Gelidez da Morte"] = {
286373,
},
["Scroll Visual"] = {
286376,
},
["Mergulho com Lança"] = {
286377,
286386,
286389,
286391,
},
["Empadão de Mel"] = {
286381,
},
["Poder Empíreo"] = {
286390,
286392,
286393,
326732,
326733,
},
["Evocar Ceifador"] = {
286398,
},
["Espinheiro Agarrante"] = {
286404,
},
["Segurado pelo Ceifador"] = {
286406,
},
["Jaina com 70% da Vida"] = {
286411,
287968,
},
["Ping Mortar"] = {
286413,
},
["Kill Shield Generator Instakill and Visual"] = {
286417,
},
["Cancel Personal Phase"] = {
286419,
286456,
},
["Grupo de Abordagem de Estibordo"] = {
286421,
},
["Driver Visual"] = {
286422,
},
["Dispersão do Espírito"] = {
286430,
},
["Núcleo Necrótico"] = {
286431,
286433,
286434,
},
["Descarregar Núcleo Necrótico"] = {
286435,
},
["Tempestade de Jade Rodopiante"] = {
286436,
286439,
},
["Portal de Mascotes Interdimensional"] = {
286438,
},
["Oceano"] = {
286442,
286444,
},
["Combo Necrótico"] = {
286450,
289568,
},
["Realimentação: Oceano"] = {
286457,
},
["Realimentação: Tempestade"] = {
286458,
},
["Realimentação: Caos"] = {
286459,
},
["Conversa: Abortar!"] = {
286460,
},
["Energizar Robô"] = {
286462,
286463,
286720,
286722,
},
["Ativar Geradores de Escudo"] = {
286465,
},
["Starboard Boarding Party Spawn"] = {
286470,
},
["Mecântula"] = {
286472,
286478,
286514,
},
["Ataque Energizado"] = {
286473,
},
["Peninha"] = {
286474,
302954,
},
["Stun Bot Death Visual"] = {
286479,
},
["Choque Anti-interferência"] = {
286480,
286516,
},
["Lagarto Trovejante Pigmeu"] = {
286482,
},
["Filho de Pa'kul"] = {
286483,
},
["Cria de Krag'wa"] = {
286484,
},
["Conversa: Basta por Ora"] = {
286485,
},
["Espíritos Harmoniosos"] = {
286487,
286488,
},
["Chamas Alastrantes"] = {
286501,
},
["Evocar Tiro de Canhão"] = {
286506,
},
["Rajada de Machados Atroz"] = {
286509,
},
["Missão Aceita"] = {
286515,
},
["Teleporte: Mekkatorque"] = {
286519,
},
["Fort Daelin Assassination Phasing"] = {
286522,
},
["Manifestação"] = {
286529,
288688,
323871,
355701,
355845,
355906,
429043,
450875,
},
["Check if quests accepted (DNT)"] = {
286530,
286933,
305995,
306109,
325586,
},
["Conversa: Minha Escolha"] = {
286535,
},
["Evocar Alma do Sacerdote da Maré"] = {
286544,
},
["Evocar Alma da Sacerdotisa da Maré"] = {
286545,
},
["Navalhada"] = {
286546,
},
["Transmutar: Ervas em Âncoras"] = {
286547,
},
["Light's Judgment (DNT)"] = {
286557,
},
["Mortalha Marítima"] = {
286558,
},
["Grandificamento"] = {
286559,
},
["Zéfiro de Talanji"] = {
286564,
286566,
},
["Vultos da Disrupção"] = {
286567,
},
["Banimento de Talanji"] = {
286568,
},
["Música da Ravina Brado Guerreiro da Horda"] = {
286572,
},
["Nada Pessoal"] = {
286573,
286579,
286581,
289467,
},
["Barata Mecânica"] = {
286574,
},
["Música da Ravina Brado Guerreiro da Aliança"] = {
286575,
},
["Rato Leproso"] = {
286576,
},
["Crédito do Cetro Trocado"] = {
286578,
},
["Alarmacão"] = {
286582,
},
["Correndo para salvar a vida!"] = {
286583,
},
["Música da Preparação"] = {
286584,
},
["Dança de Chi-Ji"] = {
286585,
286586,
286587,
325201,
325202,
438439,
438443,
},
["Segurar Lança"] = {
286590,
},
["Cancel Fog (DNT)"] = {
286591,
},
["Zuldazar Attack (DNT)"] = {
286594,
},
["Descarga de Gigavolt"] = {
286597,
286646,
287757,
},
["Lançamento da IA - Bomba do Girocóptero"] = {
286598,
},
["Sinalização para Pilotos do Girocóptero"] = {
286599,
},
["Hide Rakera (DNT)"] = {
286600,
288673,
},
["Hide Talanji (DNT)"] = {
286601,
},
["Hide Rokhan (DNT)"] = {
286602,
288670,
},
["Vagalhão Torrencial"] = {
286606,
286618,
286619,
286626,
286627,
286629,
286633,
287571,
},
["Cancel Hide Rakera (DNT)"] = {
286607,
},
["Cancel Hide Talanji (DNT)"] = {
286608,
},
["Cancel Hide Rokhan (DNT)"] = {
286609,
},
["Cancel Raptor Summon (DNT)"] = {
286610,
},
["Ativar Raal"] = {
286611,
},
["Efeitos da Máquina Toupeira"] = {
286614,
},
["Ride Raal's Pterrordax (DNT)"] = {
286628,
286632,
},
["Diluição Sanguinolenta"] = {
286630,
},
["Reconstrução Sanguinolenta"] = {
286631,
},
["Cancel Pterrordax Summon (DNT)"] = {
286634,
},
["Teleporte: Raide de Zuldazar"] = {
286635,
},
["Canalização do Portal da Exodar"] = {
286636,
},
["Teleporte: Caldeirão das Tempestades"] = {
286637,
},
["Relíquias do Poder"] = {
286638,
286639,
286642,
286643,
},
["Enviar Evento: Chegada da Máquina Voadora"] = {
286640,
},
["Reproduzir Cinemática da Lua Sangrenta"] = {
286641,
},
["Invocação Sanguinolenta"] = {
286644,
},
["Termodegradação Sanguinolenta"] = {
286647,
},
["Empurrar para a Frente"] = {
286648,
},
["Cromatografia Sanguinolenta"] = {
286649,
},
["Recalibração Sanguinolenta"] = {
286651,
},
["Remodelação Sanguinolenta"] = {
286652,
},
["Alteração Sanguinolenta"] = {
286654,
},
["Pterrordax Treinado - Sair no Alvo"] = {
286655,
},
["Embarcar no Veículo"] = {
286659,
},
["Atirar Abóbora"] = {
286661,
286681,
},
["Expulsão Sanguinolenta"] = {
286665,
},
["Ping Summons"] = {
286676,
311221,
312444,
314499,
},
["Marés Turbulentas"] = {
286680,
},
["Atirar Nabo"] = {
286682,
},
["Atirar Abobrinha"] = {
286683,
},
["Atirar Cenoura"] = {
286684,
},
["Invocação de Eluna"] = {
286687,
286691,
},
["Olhar de Bwonsamdi"] = {
286699,
},
["Gerar Núcleo de Energia"] = {
286702,
286712,
},
["Onicanalização Natural"] = {
286705,
},
["Varrição Mental"] = {
286706,
286708,
287931,
},
["Canalização do Portal de Pandária"] = {
286709,
},
["Deslevitador X-52"] = {
286710,
286711,
286713,
},
["Ruby Visual"] = {
286715,
},
["Opal Visual"] = {
286716,
},
["Cosmetic - Gnome w/ Gun"] = {
286717,
},
["Brewmaiden Despawn Control Aura"] = {
286718,
},
["Emerald Visual"] = {
286721,
},
["Topaz Visual"] = {
286723,
},
["Espírito Erguido"] = {
286724,
},
["Canalização Sombria V2"] = {
286727,
},
["Mekkatorque Phase Token Dummy"] = {
286728,
},
["Cosmetic - Black Smoke + Fire"] = {
286730,
},
["Ataque Falso"] = {
286734,
},
["Protocolo Anti-interferência"] = {
286735,
},
["Fúria Abrasadora"] = {
286737,
},
["Ir até a Praia"] = {
286738,
},
["Bênção da Ordem das Brasas"] = {
286739,
},
["Esmagamento Necrótico"] = {
286742,
},
["Always Hit Effect Flag Test"] = {
286745,
},
["Always Hit Effect Flag Test (Heartbeat Resist)"] = {
286746,
},
["Ping Dissenter: Reason"] = {
286759,
},
["Ping Dissenter: Threaten"] = {
286760,
},
["Ping Dissenter: Attack"] = {
286761,
},
["Kill Credit: Zocalo Dissenter"] = {
286762,
},
["Ira da Guerreira da Noite"] = {
286777,
289156,
289157,
289159,
},
["Ruína Concentrada"] = {
286779,
},
["Latido Aterrorizante"] = {
286780,
},
["Arremesso Periódico de Caixa"] = {
286781,
},
["Comandar Bwefya"] = {
286782,
},
["Munição de Azerita"] = {
286783,
286800,
286801,
286890,
286918,
},
["Cancel Conversation (DNT)"] = {
286787,
287458,
287479,
},
["Minitanque Aranha"] = {
286790,
},
["Gume Pestilento"] = {
286802,
286803,
286805,
},
["Cura de Pata Castanha"] = {
286804,
},
["Diamond Visual"] = {
286806,
},
["Fila para Ramonegro"] = {
286808,
},
["Sapphire Visual"] = {
286812,
},
["Fila para Guardiões Atormentados"] = {
286813,
},
["Fila para Fissura de Aln"] = {
286814,
},
["Fila para Aquedutos de Arco"] = {
286815,
},
["Fila para Ateneu Real"] = {
286816,
},
["Fila para Torre da Noite"] = {
286817,
},
["Fila para Ascenso do Traidor"] = {
286818,
},
["Fila para Provação da Bravura"] = {
286819,
},
["Fila para Portões do Inferno"] = {
286820,
},
["Fila para Salões Ululantes"] = {
286822,
},
["Fila para Câmara do Avatar"] = {
286823,
},
["Fila para Queda do Enganador"] = {
286824,
},
["Cosmetic - Blue Smoke"] = {
286825,
},
["Fila para Campo da Luz"] = {
286826,
},
["Fila para Descenso Proibido"] = {
286827,
},
["Fila para Fim da Esperança"] = {
286828,
},
["Fila para Sede do Panteão"] = {
286829,
},
["Amethyst Visual"] = {
286831,
},
["Correntes Infernais"] = {
286832,
286834,
286835,
286836,
286954,
286978,
286979,
287142,
290813,
290814,
},
["Aparição de Vime"] = {
286837,
},
["Conversa: Reclamação"] = {
286839,
},
["Estouro Ressonante"] = {
286842,
286843,
1237117,
1237125,
},
["Concentração Ressonante"] = {
286844,
286848,
374543,
1237122,
1237123,
},
["Cetro Potencializador"] = {
286849,
},
["Fila para Batalha pela Costa Negra"] = {
286850,
},
["Ir para a Costa Negra"] = {
286852,
},
["Interagir (Evocar Bon Voyage 6000)"] = {
286853,
286891,
},
["Portal: Porto de Zandalar"] = {
286854,
},
["Foguete Goblínico - Jogador (Lançamento Reverso)"] = {
286858,
},
["Cancelar Conversa: Reclamação"] = {
286859,
},
["Voltinha de Foguete"] = {
286860,
},
["Cascata Ressoante"] = {
286861,
286862,
286888,
},
["Lançamento do Bombardeiro"] = {
286863,
},
["Bifocais Biônicos Sobretensos"] = {
286864,
},
["Bifocais Biônicos SA-G4Z-3S"] = {
286865,
},
["Bifocais Biônicos SA-G4Z-3S Carregados"] = {
286866,
},
["Tecnóculos Telescópicos Sobretensos"] = {
286867,
},
["Tecnóculos Telescópicos SA-G4Z-3S"] = {
286868,
},
["Tecnóculos Telescópicos SA-G4Z-3S Carregados"] = {
286869,
},
["Optovisores Ortogonais Sobretensos"] = {
286870,
},
["Optovisores Ortogonais SA-G4Z-3S"] = {
286871,
},
["Optovisores Ortogonais SA-G4Z-3S Carregados"] = {
286872,
},
["Supralupas Sintéticas Sobretensas"] = {
286873,
},
["Supralupas Sintéticas SA-G4Z-3S"] = {
286874,
},
["Supralupas Sintéticas SA-G4Z-3S Carregadas"] = {
286875,
},
["Canhoneio"] = {
286876,
286885,
286892,
},
["Forçar Reação: Terraço dos Escolhidos"] = {
286879,
},
["Kill Credit: Prelate Kaj'ra"] = {
286893,
},
["Kill Credit: Terrace Priest"] = {
286895,
},
["Kill Credit: Terrace Dissenter"] = {
286896,
},
["Frasco Flamejante"] = {
286898,
},
["Concentração Elemental"] = {
286899,
395694,
},
["Escudo Ressoante"] = {
286900,
},
["Reação Ressonante"] = {
286901,
},
["Gêiser Volátil"] = {
286902,
286903,
},
["Ativar Arma"] = {
286908,
},
["Onicanalização do Caos"] = {
286909,
286910,
},
["Lerdeza Volátil"] = {
286911,
},
["Interagir (Evocar Bombardeiro Experimental do Relé)"] = {
286912,
},
["Drew Test"] = {
286914,
358608,
},
["Pedra Marítima do Alquimista"] = {
286921,
},
["Pedra Sagaz do Alquimista"] = {
286922,
},
["Pedra Eternal do Alquimista"] = {
286923,
},
["Capitão Hartford"] = {
286924,
},
["Bombardeiro do Relé - Jogador (Lançamento Reverso)"] = {
286925,
},
["Andar no Bombardeiro do Relé"] = {
286926,
},
["Dominar Elemental"] = {
286927,
290658,
},
["Raro"] = {
286928,
396396,
},
["Voo de Pterrordax para o Ponto do ID da String"] = {
286929,
},
["Memória Perdida"] = {
286930,
286937,
286939,
286941,
287003,
},
["Elite Raro"] = {
286931,
},
["Alerta os Jogadores da Liberação do Selo (Retaliação) - Ra'wani"] = {
286934,
},
["Alerta os Jogadores da Liberação do Selo (Ajuste de Contas) - Ra'wani"] = {
286935,
},
["Paladin Dummy Retribution Warning"] = {
286936,
},
["Paladin Dummy Reckoning Warning"] = {
286938,
},
["Warmachine Cosmetics"] = {
286940,
},
["Explosão Média"] = {
286942,
},
["Letargia Entrópica"] = {
286944,
},
["Tradição dos Barbabronze"] = {
286946,
290845,
},
["Tradição dos Sin'dorei"] = {
286948,
290839,
},
["Trovão Tectônico"] = {
286949,
286967,
286976,
},
["Crédito de Início do Rp"] = {
286950,
},
["Crédito de Conclusão do Rp"] = {
286951,
},
["Teleporte para o Porta-aeronaus"] = {
286952,
},
["Cerdas Espinhosas"] = {
286953,
290480,
},
["Murloc Titânico"] = {
286955,
},
["Regeneração Elemental"] = {
286956,
},
["Teleport to Darkshore"] = {
286957,
286958,
286959,
286960,
286961,
286962,
},
["Piloto Automático"] = {
286964,
313079,
},
["Fora dos Limites! (Teleporte)"] = {
286966,
},
["Fora dos Limites (Alerta)"] = {
286968,
344601,
344652,
428935,
449230,
},
["Fora dos Limites! (Periódico - Alerta)"] = {
286969,
},
["Comandar Elemental da Água"] = {
286970,
},
["Cancelar: Piloto Automático"] = {
286972,
},
["Impacto da Borrasca"] = {
286973,
306289,
307041,
307047,
310205,
323777,
},
["Memória Perdida 1"] = {
286977,
},
["Omnibot Aura"] = {
286982,
},
["Water Gun Aura"] = {
286983,
},
["Memória Perdida 2"] = {
286984,
},
["Memória Perdida 3"] = {
286985,
},
["Memória Perdida 4"] = {
286986,
},
["Brasas Calcinantes"] = {
286987,
286988,
370819,
},
["Brasas Desatadas"] = {
286989,
},
["Army Leaves (DNT)"] = {
286990,
},
["Punho da Maré"] = {
286997,
296546,
296566,
},
["Cargo Bot Aura"] = {
287001,
},
["Efeitos do Bombardeiro do Relé"] = {
287002,
},
["Êxito!"] = {
287004,
},
["Finish Water Fight (DNT)"] = {
287006,
},
["Cancel Water Elemental Summon (DNT)"] = {
287007,
287219,
288903,
288912,
289946,
289947,
},
["Cancelar: Pronto para Lutar"] = {
287011,
},
["Gerar Visual do Escudo"] = {
287025,
},
["Contrabandista"] = {
287028,
287113,
},
["Piloto de Girocóptero - Masc 01"] = {
287035,
305608,
},
["Choque de Moedas"] = {
287037,
405491,
},
["Condução do Caos"] = {
287050,
},
["Tempo de Tempestion"] = {
287051,
},
["Reabotocador"] = {
287052,
},
["Fúria de Xuen"] = {
287055,
287062,
287063,
396166,
396167,
396168,
440833,
440837,
},
["Invocação Perversa"] = {
287059,
287060,
},
["Montar em Grong"] = {
287061,
287393,
287394,
287395,
287396,
287397,
},
["Flechas Negras"] = {
287064,
287066,
287067,
287068,
287069,
287075,
289968,
290023,
},
["Partida de Tol Dagor"] = {
287065,
1216229,
1217895,
},
["Concentrar Poder"] = {
287070,
},
["Ouro Líquido"] = {
287072,
287073,
1218152,
1218155,
1218156,
1303396,
1303397,
1303399,
},
["Comando de Xal'atath"] = {
287076,
},
["Membro da Brigada do Cidadão"] = {
287079,
},
["Apito da Brigada dos Cidadãos"] = {
287080,
},
["Fissura Congelada"] = {
287082,
287083,
287084,
},
["Colocar Madeira"] = {
287085,
},
["Ghost Trap Periodic Search (DNT)"] = {
287086,
},
["Colocar Seda"] = {
287088,
},
["Colocar Núcleo de Poder Rúnico"] = {
287089,
},
["Controlar Fera de Batalha"] = {
287090,
287091,
305069,
},
["Inspirar Fogo-fátuo"] = {
287092,
},
["Repercussões Atrozes"] = {
287093,
287097,
},
["Domar Urso"] = {
287095,
},
["Gerador de Buraco de Minhoca"] = {
287098,
287226,
287952,
288232,
},
["Cordas que Tocam o Coração"] = {
287104,
287105,
287106,
},
["Warn Players of Ire of the Deep - Laminaria"] = {
287107,
},
["Ceifa Medonha"] = {
287109,
287116,
287147,
},
["Teleporte Mal Calculado"] = {
287114,
},
["Consertos de Emergência"] = {
287118,
291077,
305129,
362308,
432837,
1218295,
},
["[DNT] Visibility Aura - Talanji"] = {
287121,
},
["Golem Assembly FX (DNT)"] = {
287123,
},
["Trocar de Assento"] = {
287125,
322449,
348030,
},
["Convicção Íntegra"] = {
287126,
},
["[DNT] Cancel Vis + Send eVent"] = {
287128,
},
["[DNT] Kill Credit, Despawn Clones, Cancel Conversation"] = {
287131,
},
["Vehicle Riding Aura"] = {
287132,
},
["Convocação de Reforços"] = {
287133,
332076,
},
["Capacete de Mergulho Emprestado"] = {
287137,
356076,
},
["Cannon Aura"] = {
287138,
},
["Autorrepulsão"] = {
287141,
348481,
},
["Kombate Mortal"] = {
287143,
},
["Direito de Passagem Segura"] = {
287146,
},
["[DNT] Pa'ku Priest Blessing"] = {
287149,
},
["Protótipo de Metralhadora de Bombardeio"] = {
287150,
287152,
287157,
287164,
287204,
287207,
288830,
438302,
438441,
},
["Pilotar Submarino"] = {
287151,
},
["[DNT] Akunda Priest Blessing"] = {
287153,
},
["[DNT] Bwonsamdi Priest Blessing"] = {
287154,
},
["[DNT] Krag'wa Priest Blessing"] = {
287155,
},
["[DNT] Kimbul Priest Blessing"] = {
287156,
},
["[DNT] Gonk Priest Blessing"] = {
287158,
},
["King Rastakhan P1 -> P2 Conversation"] = {
287165,
},
["Proudmore Gryphon - Exit at End"] = {
287166,
},
["Abotocamento"] = {
287167,
},
["Explosão do Cavalete de Munição"] = {
287168,
},
["Salva Elétrica"] = {
287169,
},
["Infundida de Vodu"] = {
287173,
287182,
},
["Finish Blood Gate Fight (DNT)"] = {
287176,
},
["Comunicando-se com o Vento"] = {
287177,
},
["Cancel Battlebeast (DNT)"] = {
287180,
},
["Interact (Summon Pozzik's Experimental Bomber)"] = {
287186,
},
["Canalização do Portal de Shattrath"] = {
287187,
288540,
},
["Grupo de Abordagem de Bombordo"] = {
287188,
},
["Port Boarding Party Spawn"] = {
287189,
},
["Canalização do Portal de Azsuna"] = {
287193,
288451,
},
["Área de Combate da Absolvição"] = {
287195,
},
["Generic Pointer Arrow"] = {
287196,
},
["Guardião Soldado Raso"] = {
287197,
},
["Disparar Torpedo"] = {
287201,
},
["Credit - Highborne Relic Destroyed"] = {
287206,
},
["Golem Assembled Event (DNT)"] = {
287211,
},
["Pollen-Coated Swarm Cosmetic"] = {
287212,
},
["The Hunt for Sylvanas: Tobias Mistmantle Guardian Aura"] = {
287217,
},
["Evil Twin Force Cast"] = {
287222,
},
["Fogo da Artilharia do A.M.O.D."] = {
287227,
287228,
},
["Feixe do Ritual (Azul/Preto)"] = {
287230,
},
["Capacete da Dominação"] = {
287231,
},
["Diluição Aquosa"] = {
287234,
},
["Reconstrução Aquosa"] = {
287235,
},
["Explosão de Gás Empesteado"] = {
287236,
},
["Ritual Beam (Yellow/Black)"] = {
287241,
},
["Ritual Beam (Red/Black)"] = {
287242,
},
["Armamento do Protótipo"] = {
287246,
},
["Wavecrest Gryphon - Exit at End"] = {
287249,
},
["Colheita Temporã"] = {
287251,
287253,
287255,
},
["Yeti Amarrado"] = {
287252,
},
["Cabunzaço"] = {
287256,
},
["Fulgor de Luz"] = {
287268,
287269,
287280,
287285,
287286,
325966,
325983,
325984,
418339,
},
["Invocação Aquosa"] = {
287270,
},
["Cromatografia Aquosa"] = {
287271,
},
["Recalibração Aquosa"] = {
287272,
},
["Remodelação Aquosa"] = {
287273,
},
["Alteração Aquosa"] = {
287274,
},
["Cosmetic - Gnomish Mind Control Cap"] = {
287278,
},
["Termodegradação Aquosa"] = {
287279,
},
["Indignação do Dragonete Gélido"] = {
287283,
287303,
287320,
287321,
287331,
287334,
287338,
377251,
},
["Cristal de Mana Coletado"] = {
287287,
},
["Ampola de Ofuscação"] = {
287288,
},
["Clonar Ping de Clones Próximos - Cancelar Feixes do Ritual"] = {
287290,
},
["Fome pelo Fim"] = {
287291,
287292,
},
["Dar Corda"] = {
287293,
290338,
465120,
465127,
465128,
466715,
469675,
469917,
1300670,
},
["Corda Dada"] = {
287297,
289186,
},
["Reino de N'Zoth"] = {
287298,
},
["Viragem da Maré"] = {
287300,
287302,
},
["Reproduzir Lua Sangrenta"] = {
287304,
},
["Clonar Ping de Clones Próximos - Bunny de Desaparecimento"] = {
287306,
},
["Iluminado"] = {
287307,
1273512,
},
["Visual de Reagente do Crepúsculo"] = {
287311,
},
["Monitor de Jogador do Cerco"] = {
287315,
},
["Cancel Horde cannoneers (DNT)"] = {
287317,
},
["Evocar: Exército Tiki (Bunny)"] = {
287318,
},
["Ouvir a Luxúria do Sangue"] = {
287323,
287324,
},
["Exército Tiki - Aura de Montaria (Ritual)"] = {
287326,
},
["Exército Tiki - Lançamento Reverso de Aura de Montaria (Ritual)"] = {
287327,
},
["Foguete de Defesa"] = {
287329,
287335,
287341,
},
["Fim Inevitável"] = {
287333,
288576,
454434,
1261409,
},
["Promessa de Libertação"] = {
287336,
287337,
287340,
},
["Lua Sangrenta"] = {
287339,
360258,
},
["Teleporte para Evocador"] = {
287344,
},
["Mina Rastejante - Abandonar Veículo"] = {
287345,
},
["Exército Tiki"] = {
287346,
},
["Cancelar Auras de Veículo + Teleporte"] = {
287351,
},
["Evocar: Exército Tiki (Máscara dos Espíritos)"] = {
287352,
},
["Examinar"] = {
287354,
301174,
301187,
316350,
318049,
323998,
327321,
347872,
350708,
350710,
350711,
355104,
355105,
386618,
386644,
1214928,
1214936,
1233653,
1233864,
1260750,
},
["Revelação Súbita"] = {
287355,
287356,
287360,
360513,
},
["Bruto Infestado"] = {
287358,
},
["Evocar: Exército Tiki (Máscara das Sombras)"] = {
287359,
},
["Evocar: Exército Tiki (Máscara do Poder)"] = {
287361,
},
["Piche Calcinante"] = {
287363,
287365,
287896,
287921,
290889,
},
["Examinador"] = {
287364,
287366,
287367,
287495,
288317,
288323,
},
["Fatia Sombria"] = {
287369,
296447,
361057,
362653,
362654,
},
["Poder Opressor"] = {
287370,
287478,
},
["Espíritos da Loucura"] = {
287371,
287453,
},
["Bastião da Força"] = {
287377,
287378,
287379,
},
["Evocar Recursos"] = {
287382,
287532,
287533,
287534,
},
["Evocar Ferro"] = {
287387,
287388,
287389,
287390,
},
["Runa Torpe"] = {
287391,
},
["Placeholder RTC Announce"] = {
287399,
287407,
287416,
352290,
352291,
355478,
},
["AI - High Value Target"] = {
287400,
},
["Comandar Peão"] = {
287401,
287403,
},
["Foguete Fura-armadura"] = {
287404,
},
["Lança-foguetes Fura-armadura"] = {
287408,
},
["Máscara das Sombras"] = {
287409,
},
["Canalização do Portal de Boralus"] = {
287413,
},
["Runa Purificante"] = {
287414,
},
["Visual do Soldado Caído"] = {
287415,
},
["Renovação Angelical"] = {
287419,
},
["Túnel Caótico"] = {
287423,
},
["Ruína do Ladrão"] = {
287424,
},
["Máscara dos Espíritos"] = {
287429,
},
["Canalização do Portal de Luaprata"] = {
287432,
},
["Feixe Congelado"] = {
287437,
375401,
375573,
391825,
},
["Poção do Olho Desvelador"] = {
287443,
287447,
287448,
287449,
},
["Change Seats (DNT)"] = {
287451,
},
["Máscara do Poder"] = {
287462,
},
["Maintain Phase"] = {
287463,
},
["Controlar Minas"] = {
287464,
},
["Sombra de Eluna"] = {
287467,
287468,
287471,
},
["Prece para os Caídos"] = {
287469,
},
["Canalização do Portal de Zandalar"] = {
287470,
},
["Suprimentos Entregues"] = {
287474,
287572,
},
["Suprimentos Deixados"] = {
287475,
287477,
287483,
},
["Horde Cannoneers Firing (DNT)"] = {
287488,
},
["Suprimentos 1"] = {
287491,
},
["Suprimentos 2"] = {
287492,
},
["Receita: Bastão de Encantamento de Iwen"] = {
287499,
},
["Suprimentos 3"] = {
287500,
},
["Suprimentos 4"] = {
287501,
},
["Suprimentos 5"] = {
287502,
},
["Tigre Alfa"] = {
287503,
287504,
},
["Avivar do Vento"] = {
287506,
290500,
290501,
357633,
},
["Rugido Atroante"] = {
287507,
},
["Chilling Touch Exclusion Aura"] = {
287508,
},
["Surto Anormal"] = {
287511,
},
["Casca Causticada"] = {
287520,
},
["Ca-bum!"] = {
287525,
287526,
},
["Caça-tempestades"] = {
287527,
287528,
},
["Pacote de Explosivos"] = {
287530,
290190,
},
["Evocar Fúria da Maré"] = {
287536,
},
["Brejo Pestilento"] = {
287538,
287539,
288483,
},
["Lançar Praga"] = {
287540,
287541,
287542,
},
["Evocar Pestinídeo"] = {
287551,
287552,
287553,
341790,
},
["Proteção Envolvente"] = {
287566,
287568,
287603,
},
["Water FX"] = {
287567,
},
["[DNT] Despawn Personal Phase"] = {
287569,
321872,
350823,
362570,
397728,
},
["Test Reputation"] = {
287570,
},
["Pouso do Goblin"] = {
287574,
},
["Dispensar Peão"] = {
287578,
289253,
289275,
},
["Mover Páginas"] = {
287579,
},
["[DNT] Preload Personal Phase"] = {
287583,
},
["Orbe de Sangue"] = {
287593,
},
["Evocar Sentinela V-1337"] = {
287595,
},
["Comandar Marujo"] = {
287596,
287597,
},
["Correntes do Girocóptero"] = {
287598,
},
["Pontos de Pressão"] = {
287599,
450432,
457389,
},
["Guiando um Tanque Aranha"] = {
287600,
},
["Autodestruição do Lança-foguetes"] = {
287601,
},
["Baluarte dos Ancientes"] = {
287604,
287605,
},
["Punhos da Fúria Insana"] = {
287606,
},
["Seleção de Alvo da Autodestruição do Lança-foguetes"] = {
287607,
},
["Desenraizado"] = {
287608,
},
["Forma de Caranguejo Pirata"] = {
287613,
},
["Engenharia Gnômica Superior"] = {
287614,
},
["Caminho de Niuzao"] = {
287615,
287616,
287623,
},
["Esperando Niuzao"] = {
287617,
},
["Comentário de Xal'atath"] = {
287620,
},
["Evocar Ravassauro Domado"] = {
287621,
},
["Animar"] = {
287624,
287629,
307951,
307970,
307972,
309410,
317355,
318069,
327108,
328112,
328174,
347749,
},
["Fase Um do Recrescimento da Árvore"] = {
287627,
},
["Aspiradeiro de Azerita"] = {
287630,
287634,
287635,
287636,
287682,
287690,
},
["Misturas do Boticário"] = {
287631,
287633,
},
["Disparo em Linha"] = {
287632,
287666,
},
["Praga do Boticário"] = {
287638,
},
["Unguento do Boticário"] = {
287639,
},
["Ping Jaina to Start RP Leaving Docks"] = {
287641,
},
["Rp Depart Event Trigger for Okri and Taelia"] = {
287647,
},
["Lâminas Ecoantes"] = {
287649,
287650,
287653,
},
["Entrar na Visão de N'Zoth"] = {
287655,
287991,
294620,
294651,
302608,
305200,
},
["Fome Sem Fim"] = {
287662,
287664,
287665,
287668,
287669,
287674,
1303124,
},
["Punhos Turbo"] = {
287681,
},
["Forma de Naga"] = {
287684,
},
["Pelo Deus do Sangue!"] = {
287688,
},
["Vínculo Cego"] = {
287692,
287693,
},
["Evocar Zekhan"] = {
287694,
287698,
},
["Crédito - Combustível Cheio"] = {
287695,
},
["Reparos Rápidos"] = {
287697,
},
["Estratagema Superior"] = {
287699,
287700,
287701,
},
["Chuva Forte"] = {
287702,
},
["Entrar no Barco de Contrabandista"] = {
287704,
},
["Tiros Irrompentes"] = {
287707,
287711,
287715,
},
["Transporte"] = {
287709,
388628,
392568,
},
["[DNT] Clear All"] = {
287716,
287726,
287728,
287738,
287753,
292340,
294506,
295562,
310671,
421184,
422663,
429470,
435279,
},
["Morte Negada"] = {
287717,
287719,
287722,
287723,
352950,
352951,
352952,
354527,
},
["[DNT] Summon Prey of Krag'wa"] = {
287725,
},
["[DNT] Summon Talanji"] = {
287727,
},
["Proteção Empírea"] = {
287729,
287730,
287731,
387791,
387792,
},
["[DNT] Summon Spawn 01"] = {
287734,
},
["[DNT] Summon Spawn 02"] = {
287735,
},
["[DNT] Summon Spawn 03"] = {
287736,
},
["[DNT] Summon Spawn 04"] = {
287737,
},
["Cosmetic - Lamp Post Aura"] = {
287741,
287743,
287746,
},
["Sanidade - Barra de Poder"] = {
287742,
319942,
321135,
321140,
321398,
},
["[DNT] Frog Tracker"] = {
287744,
},
["Orbe de Força"] = {
287747,
},
["[DNT] Completion Ping"] = {
287748,
287936,
294399,
339764,
1284362,
},
["Manobras Evasivas!"] = {
287751,
},
["[DNT] Summon Controller"] = {
287752,
1318237,
1318242,
1318252,
1318253,
1318254,
1318273,
1318274,
1318275,
},
["[DNT] Summon Start"] = {
287754,
},
["Visual do Transporte"] = {
287755,
},
["Transformação de Trogg"] = {
287756,
287758,
290530,
},
["Gatilho Geral 01"] = {
287761,
},
["Fúria de Trovejardus"] = {
287768,
287801,
287802,
},
["Atenção de N'Zoth"] = {
287769,
301125,
},
["Reverter Ameaça"] = {
287771,
290461,
342928,
372163,
372204,
372215,
},
["Cai fora!"] = {
287772,
},
["Pulsar Arcânico"] = {
287773,
287784,
287790,
305179,
},
["Talismã Ankh Ancestral"] = {
287774,
287775,
287777,
287778,
287786,
},
["Cosmetic Sparks"] = {
287776,
288139,
288154,
292560,
339898,
},
["Ritual dos Relâmpagos"] = {
287779,
287783,
},
["Cruzamento da Ponte de Gelo"] = {
287782,
},
["Objetivo Concluído - Incursões (Atualizar Auras/Fase)"] = {
287785,
},
["Bomba de Combustível Goblínica"] = {
287787,
},
["Arma Goblínica"] = {
287791,
},
["Trocar Alvo"] = {
287803,
287805,
287808,
287809,
287810,
287811,
},
["Infestar Máquina Toupeira"] = {
287812,
},
["Casco Quebrado"] = {
287814,
288268,
},
["Borrifo de Praga"] = {
287815,
},
["Usar Canhão Portátil Improvisado"] = {
287816,
},
["Luta ou Fuga"] = {
287818,
287821,
287827,
},
["Vontade de Krag'wa"] = {
287819,
},
["[DNT] Periodic Decrease Scale"] = {
287820,
},
["Terror da Mente"] = {
287822,
287828,
},
["[DNT] Transition Visual"] = {
287823,
287892,
287893,
287894,
312423,
},
["[DNT] Fade From Black"] = {
287824,
300473,
},
["[DNT] Mod Scale -10% Stacking"] = {
287826,
},
["Infusão Secreta"] = {
287829,
287830,
287831,
287835,
287836,
287837,
388491,
388496,
388497,
388498,
388499,
388500,
},
["Canhão Portátil Improvisado"] = {
287838,
287868,
},
["Visual de Bandeira de Marcação"] = {
287839,
288474,
},
["Pacto de Bwonsamdi"] = {
287840,
287841,
287849,
288375,
288383,
288385,
288389,
288684,
288685,
288686,
288692,
289876,
289877,
289878,
289879,
289880,
289881,
289882,
289883,
289884,
289913,
289914,
289917,
290024,
356391,
356959,
364915,
},
["Canalizar"] = {
287846,
290825,
324469,
325631,
326013,
326080,
326639,
327172,
327173,
327524,
328526,
328702,
328717,
331173,
331182,
331235,
},
["Foguetes Goblínicos"] = {
287847,
289280,
},
["Carga Sobrecarregada"] = {
287850,
},
["Megacanhão"] = {
287854,
287855,
287881,
},
["Gestos de Valtrois"] = {
287865,
287866,
},
["Santuário das Sombras"] = {
287869,
},
["Estandarte Voldunai"] = {
287871,
},
["Fenda da Morte"] = {
287872,
288048,
289893,
318999,
319091,
319126,
},
["Frenesi Voldunai"] = {
287873,
},
["Inspiring Charge - End"] = {
287875,
},
["Explosão de Bicho"] = {
287877,
287885,
},
["Cerco!"] = {
287878,
},
["[DNT] Combat Ping"] = {
287879,
305676,
},
["[DNT] Dummy Ping Periodic"] = {
287880,
},
["Julgamento dos Loas"] = {
287882,
},
["Storm's Empowerment Dummy"] = {
287883,
287884,
},
["GMOD Damaged - (STM)"] = {
287886,
287888,
},
["Potencialização da Tempestade"] = {
287887,
363783,
},
["Potencialização Maior da Tempestade"] = {
287889,
},
["Estilhaços Ovinos"] = {
287891,
},
["Queiminação!"] = {
287895,
287922,
},
["Apertando botão"] = {
287897,
287899,
287918,
287919,
},
["V.I.G.O.R. Ativado"] = {
287915,
287916,
290042,
290051,
290052,
},
["Sobrecarga Oscilante"] = {
287917,
},
["Varrida de Lâmina"] = {
287926,
},
["Aprisionamento Aquático"] = {
287927,
},
["Sinalização da Ovelha Explosiva"] = {
287929,
},
["Um Dia de Vulpera"] = {
287932,
},
["Evocar Vulpera"] = {
287933,
},
["Bálsamo da Natureza"] = {
287938,
287940,
},
["Ventos Potentes"] = {
287939,
},
["Ventos do Poder"] = {
287941,
287946,
},
["[DNT] Talanji Force Cast"] = {
287944,
},
["Brilhante"] = {
287945,
},
["Retribuição Suprema"] = {
287947,
290786,
355614,
355718,
355772,
},
["[DNT] Credit Delay"] = {
287949,
},
["[DNT] Kill Credit + Ping Talanji"] = {
287951,
},
["Gatilho de Área"] = {
287953,
287954,
287955,
287956,
287957,
287958,
287959,
287960,
287961,
287962,
287963,
287964,
287965,
287966,
306441,
306442,
306937,
306938,
312089,
344233,
366492,
},
["Recarga do V.I.G.O.R."] = {
287967,
},
["[DNT] Windwrap State"] = {
287969,
},
["Evocar Redemoinho de Poeira"] = {
287971,
},
["Cancelar Veículo"] = {
287975,
},
["Lançamento da IA - Extinguindo Totem"] = {
287977,
},
["Extinguindo Totem"] = {
287979,
},
["Ping Rosaline to Start RP Leaving landing"] = {
287980,
},
["Rp Depart Event Trigger for NPCs by Rosaline"] = {
287981,
},
["Raízes de Onu"] = {
287983,
},
["Jatos Extintores"] = {
287984,
},
["Crescimento Tranquilo"] = {
287986,
},
["Warn Players of Catastrophic Tides- Laminaria"] = {
287987,
},
["Ataque de Mascote"] = {
287988,
},
["Evocar Mangracão"] = {
287990,
},
["Tamborejar"] = {
287992,
1301398,
1301402,
},
["Bruma Terrível"] = {
287994,
},
["Mortalha Elétrica"] = {
287995,
},
["Raptorzinho Zandalari"] = {
287996,
},
["Ascendido"] = {
287998,
296484,
},
["Espelho do Destino Entrelaçado"] = {
287999,
291170,
},
["Ping de Pluméria Libertada"] = {
288001,
},
["Sussurro de N'Zoth"] = {
288002,
288005,
300022,
300023,
315395,
315396,
315520,
315521,
315645,
315647,
316737,
317375,
317377,
317380,
},
["Sendeiro"] = {
288006,
},
["Aviah - Exit at End"] = {
288007,
},
["Tanzil"] = {
288009,
},
["Seletor de Corsário"] = {
288013,
},
["Mortal"] = {
288017,
},
["Mágico"] = {
288018,
},
["Ululante"] = {
288019,
},
["Caótico"] = {
288020,
},
["Amaldiçoa"] = {
288023,
},
["Barreira de Diamante"] = {
288024,
288034,
295643,
},
["Jogador Entra na Masmorra"] = {
288025,
},
["Pão de Baga Selvagem"] = {
288027,
288028,
288029,
},
["Carne com Batata e Especiarias"] = {
288030,
288032,
288033,
},
["A Frozen Path Through Time: On Aura Removed Start Quest"] = {
288031,
},
["Lançamento de Devorar Magia da Mascote"] = {
288035,
},
["Cosmético - Chapéu de Mestre-cuca para Carniçal"] = {
288036,
},
["Alvo Marcado"] = {
288037,
288038,
},
["Projétil Marítimo"] = {
288040,
},
["Elemental Jorrante"] = {
288045,
288046,
288083,
},
["Lançamento de Bloquear Feitiço da Mascote"] = {
288047,
},
["Gota de Água Ascendente"] = {
288052,
},
["Estouro Definhante"] = {
288053,
367503,
367504,
367705,
},
["Papagaio Decente"] = {
288054,
},
["Ferocidade Descontrolada"] = {
288056,
288060,
389603,
},
["Pilotar"] = {
288065,
385340,
1226798,
1228045,
1228098,
1228111,
1234720,
},
["Aura de Seleção de Alvo de Ira das Profundezas (Sem Jogadores)"] = {
288069,
},
["De Tocaia"] = {
288079,
288146,
288158,
288202,
302331,
},
["Aço Frio, Sangue Quente"] = {
288080,
288084,
288085,
288087,
383959,
383978,
},
["Meteoro do Caos"] = {
288081,
288082,
1220469,
1220484,
},
["Estouro Irrompente"] = {
288086,
},
["Luz da Sala de Rastakhan"] = {
288088,
},
["Me Esconder"] = {
288089,
},
["Escuridão da Sala de Rastakhan"] = {
288092,
},
["Evocar Elemental de Tempestade de Areia"] = {
288093,
},
["Ruptura da Praga"] = {
288094,
289163,
},
["Lampejo para o Ponto de Intermissão"] = {
288096,
289886,
},
["Runogravura"] = {
288097,
},
["Teleporte: Gnomeregan"] = {
288098,
},
["Brasas Fumegantes"] = {
288101,
288102,
},
["Maldição da Debilidade"] = {
288105,
294526,
},
["Teleporte: Salões Rochosos"] = {
288106,
},
["COSMETIC - Bonfire W/ Smoke  (1.0, Low Performance) (DNT)"] = {
288107,
},
["Raízes Aprisionantes"] = {
288108,
},
["Orbe Visual da Ira das Profundezas"] = {
288110,
},
["Aura de Chegada à Coroa de Gelo"] = {
288112,
},
["Bicada Calcinante"] = {
288116,
1307095,
},
["Bico Calcinante"] = {
288120,
426951,
429580,
429599,
466064,
466091,
1283541,
1283544,
},
["Pensamento Veloz"] = {
288121,
288125,
288126,
},
["Cosmetic - ChannelCastOmni Breakable (Mage - Fire)"] = {
288130,
},
["Desativar Atordômato"] = {
288132,
},
["Cosmetic - ChannelCastOmni Breakable (Warlock - Fire)"] = {
288134,
},
["Jailor of the Damned - Abandon"] = {
288135,
},
["Cosmetic - ChannelCastOmni Breakable (Shaman - Lightning)"] = {
288136,
},
["On the Strider (DNT)"] = {
288137,
},
["A Burning Path Through Time: On Aura Removed Start Quest"] = {
288138,
},
["Pterrordax - Saída no Fim"] = {
288140,
},
["Garras do Dragão"] = {
288149,
},
["Testado"] = {
288151,
342264,
},
["Convocar Dragonete"] = {
288153,
},
["Colocar Lanterna"] = {
288155,
288157,
288512,
},
["G.A.N.A."] = {
288156,
288173,
288286,
288295,
290048,
290722,
290723,
},
["Fraqueza da Azerita"] = {
288159,
},
["Remove All Visuals"] = {
288160,
},
["Passiva"] = {
288161,
288177,
288178,
288179,
288180,
288181,
},
["Abandon Quest (DNT)"] = {
288163,
339501,
343773,
344209,
},
["Canhões Equipados"] = {
288168,
},
["Rastro Gélido"] = {
288170,
},
["Poção de Estados Cambiantes"] = {
288176,
},
["Poção de Durabilidade"] = {
288182,
},
["Substitui Desarmado por Ofensiva do Monge"] = {
288185,
},
["Salva de Centelhas"] = {
288188,
383917,
383935,
384351,
},
["Marca da Tempestade"] = {
288190,
288192,
377771,
},
["Marca dos Mares"] = {
288191,
288195,
},
["Parte do Bwonsamdi"] = {
288193,
},
["Barganha de Bwonsamdi Cumprida"] = {
288194,
},
["Kill Credit Exit Not via Quest Transport"] = {
288200,
},
["Parar Manobrar Canhão"] = {
288208,
},
["Banda de Artilharia"] = {
288209,
},
["Ritualística dos Ritos da Morte"] = {
288217,
288290,
},
["Gelo Refrativo"] = {
288219,
},
["A Shattered Path Through Time: On Aura Removed Start Quest"] = {
288222,
},
["Talk to Jaina Credit"] = {
288224,
},
["A Shrouded Path Through Time: On Aura Removed Start Quest"] = {
288225,
},
["Definir Nível da Pedra-chave: 14"] = {
288227,
},
["Definir Nível da Pedra-chave: 13"] = {
288228,
},
["Definir Nível da Pedra-chave: 12"] = {
288229,
},
["Definir Nível da Pedra-chave: 11"] = {
288230,
},
["Definir Nível da Pedra-chave: 10"] = {
288231,
},
["Definir Mapa da Pedra-chave: Atal'Dazar"] = {
288235,
},
["Suprir Explosivos"] = {
288236,
},
["Definir Mapa da Pedra-chave: Angra do Facão"] = {
288237,
},
["Definir Mapa da Pedra-chave: Repouso do Rei"] = {
288239,
},
["Definir Mapa da Pedra-chave: Santuário da Tempestade"] = {
288241,
},
["Definir Mapa da Pedra-chave: Cerco de Boralus"] = {
288242,
},
["Definir Mapa da Pedra-chave: Templo de Sethraliss"] = {
288243,
},
["Definir Mapa da Pedra-chave: MEGAMINA!!!"] = {
288244,
},
["Controlador da Cria de Laminária"] = {
288245,
},
["Definir Mapa da Pedra-chave: Terra Podre"] = {
288246,
},
["Definir Mapa da Pedra-chave: Tol Dagor"] = {
288247,
},
["Definir Mapa da Pedra-chave: Mansão Capelo"] = {
288248,
},
["Acrescentar Afixo de Pedra-chave: Infestada"] = {
288250,
},
["Ruptura Ígnea"] = {
288256,
},
["Surpresa do Latafuso"] = {
288270,
288272,
},
["Vazamento de Vapor"] = {
288271,
288334,
},
["Arquimago do Gelo"] = {
288274,
},
["Espólios de Guerra"] = {
288275,
},
["Velocidade Máxima à Frente"] = {
288279,
},
["Fúria de Yu'lon"] = {
288282,
},
["Invocação de Yu'lon"] = {
288283,
289521,
},
["Chão Ártico"] = {
288297,
288408,
288409,
288510,
},
["Painel Solto"] = {
288299,
},
["Escuridão da Lua"] = {
288301,
288302,
288303,
1249382,
1316435,
1316437,
1316438,
1329044,
1329112,
1329114,
1329115,
1329136,
1329140,
1329162,
},
["Ossos Explosivos"] = {
288306,
288316,
288318,
288359,
},
["Ceifa d'Alma"] = {
288311,
303909,
},
["Vetor da Peste"] = {
288314,
325527,
325548,
1313767,
},
["Testar Estilhaços Glaciais"] = {
288322,
},
["Estilhaços Glaciais"] = {
288324,
288325,
303779,
303781,
303782,
},
["Conserto do Teleporte"] = {
288326,
},
["Garra Pontiaguda de Kimbul"] = {
288328,
288330,
288332,
288333,
},
["Atrator de Gorens Enferrujado de Kaz"] = {
288335,
},
["Evocar Goren"] = {
288336,
},
["Calor do Duto"] = {
288337,
288338,
288366,
},
["Raio Glacial"] = {
288345,
288347,
288363,
288400,
298269,
300083,
303575,
303576,
303577,
340769,
340770,
1280958,
},
["Pilha de Gorens!"] = {
288346,
},
["Summon Rokhan  Ride (DNT)"] = {
288349,
},
["Cancel Hide Talanji  (DNT)"] = {
288350,
},
["Cancel Hide Rokhan  (DNT)"] = {
288351,
},
["Play Scene - Shen-zin Su"] = {
288353,
},
["Circuitos Energizados"] = {
288356,
},
["Evocar Mascote Mina Rastejante"] = {
288357,
},
["Pulso Energizado"] = {
288360,
1215017,
},
["WQ05 Aura: Is In Quest Area"] = {
288361,
},
["Surpresa do Latafuso Pronta"] = {
288362,
},
["Water Check"] = {
288369,
288370,
},
["Devastação Umbrática"] = {
288381,
288382,
1238909,
},
["Mares Vingativos"] = {
288392,
289905,
},
["Wipe Teleport"] = {
288396,
288397,
},
["Magia Arcana"] = {
288398,
288399,
},
["Corsário com Chamada de Habilidade a Bombordo"] = {
288401,
},
["Citizen Brigade - Orc Mask"] = {
288402,
},
["Bomba de Combustível Gnômica"] = {
288404,
},
["Ability Callout Corsair on the Port Side"] = {
288405,
},
["Ability Callout Corsair on the Starboard Side"] = {
288406,
288407,
},
["Jump Starting (DNT)"] = {
288413,
},
["Magus dos Mortos"] = {
288417,
288544,
290187,
390196,
},
["Ice Wall Sound Bunny [DNT]"] = {
288418,
291183,
},
["Cosmetic - ChannelCastOmni Breakable (Shaman - Shadow Spirits)"] = {
288427,
},
["Evocar Alma Ruinosa"] = {
288435,
},
["Play Zandalari Transport IGC"] = {
288436,
},
["Rakera's Army (DNT)"] = {
288437,
},
["Patanegra"] = {
288438,
},
["Definir Sanidade"] = {
288439,
},
["Precipitação de Gelo"] = {
288441,
288475,
288479,
288484,
288507,
303569,
303571,
},
["Doomsoul - Reverse Cast Ride Aura"] = {
288442,
},
["Doomsoul - Ride Aura"] = {
288446,
},
["Jaina RP Intro"] = {
288447,
},
["Evocar Kelsey no Tanque"] = {
288448,
},
["Exit Doomsoul (Teleport)"] = {
288450,
},
["Batida na Bigorna"] = {
288452,
288455,
},
["Doomsoul Spells (Launch)"] = {
288453,
},
["Doomsoul Spells (In Air)"] = {
288454,
},
["Loucura: Aterrorizado"] = {
288457,
},
["Player Proxy"] = {
288458,
288461,
288465,
},
["Canalização do Portal de Ashran"] = {
288462,
},
["Evocar Espírito Altaneiro"] = {
288463,
288464,
},
["Proxy de Jogador"] = {
288467,
},
["Ping Teammate"] = {
288469,
},
["Controle Remoto"] = {
288472,
414394,
459652,
},
["Aura de Resistência à Sombra"] = {
288477,
288509,
295668,
295669,
},
["Alma Ruinosa à Solta!"] = {
288478,
},
["Efeitos da Alma Ruinosa"] = {
288480,
},
["Sopro da Peste"] = {
288482,
315077,
315081,
},
["Sentinela da Costa Negra"] = {
288486,
},
["Efeitos da Alma Ruinosa (Ritual)"] = {
288489,
},
["Dar Madeira"] = {
288490,
},
["Expulsão das Chamas"] = {
288491,
},
["Cadáver Chamuscado"] = {
288492,
},
["Quimera do Vale Gris"] = {
288495,
},
["Quintin Cosmetic Cast"] = {
288498,
},
["Kodo Assustado"] = {
288499,
},
["Sabre-da-noite Umbero"] = {
288503,
},
["Sabre-da-noite Kaldorei"] = {
288505,
},
["Sabre-da-noite Arenoso"] = {
288506,
},
["Gatilho de Área da Alma Ruinosa"] = {
288508,
},
["Forçar Saque"] = {
288513,
291208,
297222,
297226,
297263,
319986,
319988,
319989,
327197,
348047,
357674,
357675,
357681,
368570,
368575,
368589,
374076,
377468,
377515,
377571,
377721,
377757,
377905,
456076,
1232106,
},
["Cancel: Doomsoul Spells (Launch)"] = {
288514,
},
["Comida de Ravassauro"] = {
288515,
288528,
288680,
},
["Explosão da Alma Ruinosa"] = {
288519,
288547,
},
["Núcleo Goblínico Derretido"] = {
288520,
},
["Tornado Furioso"] = {
288526,
},
["Tornado Pustulento"] = {
288534,
},
["Efeito da Morte"] = {
288542,
288556,
},
["Caos Dominado"] = {
288550,
},
["Vida Mágica"] = {
288555,
},
["Loucura: Confuso"] = {
288559,
},
["Afligido por Loucura"] = {
288566,
},
["Finalizar Ritual"] = {
288567,
323946,
323947,
324050,
},
["Cancel: Doomsoul Spells (In Air)"] = {
288568,
},
["Intuição Primeva"] = {
288570,
288571,
288573,
},
["Ping dos Atores de \"Onde morre a esperança\""] = {
288574,
},
["Talanji Talks (DNT)"] = {
288577,
},
["Evocar Grifo Pena da Tempestade - Sair"] = {
288578,
},
["Graça de Jani"] = {
288579,
288614,
},
["Encontrar Tributo"] = {
288580,
288593,
},
["Rajada de Cyclarus"] = {
288582,
},
["Pulante do Charco Azul"] = {
288587,
},
["Pulante do Charco Amarelo"] = {
288589,
},
["Detetive Rai"] = {
288592,
},
["Corações"] = {
288594,
288607,
},
["Gotícula de Água de Hydrath"] = {
288595,
},
["Arcane Harpoon Visual Effect [DNT]"] = {
288596,
},
["Arvoroso Sempre-ardente"] = {
288597,
},
["Água-viva do Caos"] = {
288598,
},
["Desaceleração Maior"] = {
288599,
},
["Zur'aj, o Esgotado"] = {
288600,
},
["Mapa de Patrulha da 7ª Legião"] = {
288601,
288605,
},
["Mapa de Patrulha da Brigada da Honra"] = {
288602,
288608,
},
["Exumar Magia"] = {
288606,
},
["Aspecto de Jani"] = {
288610,
288632,
},
["Jani Laugh"] = {
288611,
},
["Jani accept tribute"] = {
288612,
},
["Carrying Munitions  Ready to Toss"] = {
288615,
},
["Tribute Received Tracker"] = {
288620,
},
["Carrying Munitions Status"] = {
288622,
},
["Arremessar Tributo"] = {
288625,
},
["Carregando Tributo"] = {
288626,
},
["Teleporte para Jaina"] = {
288627,
},
["Roubar Brilhante"] = {
288630,
1259737,
},
["Glória da Alvorada"] = {
288634,
288636,
392958,
392959,
},
["Parte Dois"] = {
288643,
},
["Efeito de Controlador Ausente do Atordômato"] = {
288646,
},
["Doomsoul Restart (Teleport)"] = {
288648,
},
["Constructo do Caos"] = {
288649,
},
["Expurgo do Loa"] = {
288650,
},
["Parar Tripulação de Lança-arpão"] = {
288655,
},
["Jaina Skybox"] = {
288662,
},
["Lança Estilhaçante"] = {
288665,
288666,
288671,
288799,
298270,
323056,
337120,
337124,
337126,
339724,
},
["Borrifo Enevoante"] = {
288669,
},
["Mekkatorque Death Effects"] = {
288672,
},
["[DNT] Carry Barrel"] = {
288674,
344821,
},
["Bolhas da Fricção"] = {
288677,
},
["Explosão do Arruinalma"] = {
288678,
},
["Descascar Batata"] = {
288679,
},
["Grifo para Vento Mercante"] = {
288683,
},
["Create Conversation: Ask about Shipwright"] = {
288687,
},
["Companhia do Caos"] = {
288689,
},
["Evocar Ravassauro Forjado no Caos"] = {
288690,
},
["\"Spell Components\" Complete"] = {
288691,
},
["Goblin Hellion - Exit during Flight"] = {
288695,
},
["Fingir de Morto do Mekkatorque"] = {
288708,
},
["Cavalo Marinho de Água Salgada"] = {
288711,
},
["Chifrancião Couro Pétreo"] = {
288712,
},
["Blink to Intermission Spot Center"] = {
288713,
},
["Terrorasa Sedento de Sangue"] = {
288714,
},
["Imagem Prismática"] = {
288715,
288734,
288747,
289589,
},
["Queda Ígnea"] = {
288716,
288717,
288718,
384033,
384035,
384038,
406689,
},
["Caçador Empanturrado de Sangue"] = {
288720,
},
["Escama Trovejante Insular"] = {
288721,
},
["Égua Reanimada"] = {
288722,
},
["Army Moving (DNT)"] = {
288730,
},
["Dissolve On Death"] = {
288732,
},
["Intangibilidade"] = {
288733,
},
["Crolusco Casco-rubi"] = {
288735,
},
["Crolusco Casco-lazúli"] = {
288736,
},
["Evocar Fogo-fátuo Furioso"] = {
288737,
288738,
},
["Pedregulho Confinador"] = {
288739,
288741,
},
["Sabre-da-lua da Sacerdotisa"] = {
288740,
},
["Cancel All Scenes (DNT)"] = {
288743,
288866,
288879,
289218,
},
["Zandalari Army in Nazmir (DNT)"] = {
288746,
},
["Poder Sedutor"] = {
288749,
288757,
288777,
288784,
289190,
290519,
290522,
290523,
},
["Alliance Fleet in Nazmir (DNT)"] = {
288751,
},
["Transformação Caótica"] = {
288754,
388112,
},
["Prancha de Nodoso"] = {
288758,
288818,
},
["Kill Credit: Fog Ward"] = {
288759,
292015,
},
["[DNT] Cosmetic - Fog Stalker Aura"] = {
288760,
288763,
288764,
},
["Escudo Ocultador"] = {
288761,
},
["Tecnologia Ocultadora Gnômica"] = {
288767,
288768,
},
["Anim Replacement - Mount Ride - Ready Joust"] = {
288772,
},
["Anim Replacement"] = {
288773,
441716,
},
["Ride Stun Bot Final Stage"] = {
288775,
},
["Summon Dark Iron Support (DNT)"] = {
288776,
288785,
},
["Glaive Kaldorei"] = {
288778,
288779,
288782,
},
["Alma Resoluta"] = {
288783,
350137,
},
["Segurar Bolsa"] = {
288787,
1247153,
},
["Zona de Radiação de Gigavolt"] = {
288792,
},
["Dark Ranger Ready"] = {
288794,
},
["Libertar Grimpagris"] = {
288797,
},
["Cancel Conversation: Approach Mask"] = {
288817,
},
["Rastakhan Teleport Cheat"] = {
288820,
},
["Feitiços da Quimera"] = {
288821,
},
["Cancelar Feitiços da Quimera"] = {
288823,
},
["Metralhadora de Bombardeio Padrão"] = {
288824,
288825,
292542,
},
["Estouro da Manada Aprimorado"] = {
288826,
},
["Fleuma Eletrificada"] = {
288827,
288877,
},
["Convocar Raptor"] = {
288828,
},
["Suporte Vital"] = {
288831,
},
["Canhão Devastador Mk. II"] = {
288832,
},
["Prelate Teleport Cheat"] = {
288833,
},
["Headhunter Teleport Cheat"] = {
288834,
},
["Manezão do Mordidão"] = {
288835,
},
["Siegebreaker Teleport Cheat"] = {
288837,
},
["Bwonsamdi Teleport Cheat"] = {
288838,
},
["Atirar Mercadorias"] = {
288840,
288842,
290355,
356706,
},
["Abraço Demoníaco"] = {
288843,
},
["Alma Reanimada"] = {
288844,
},
["Lâmina Rúnica Sangrenta"] = {
288845,
288846,
288847,
289339,
289347,
289348,
289349,
},
["Astúcia do Necromante"] = {
288848,
1278154,
},
["Mestre-das-suturas"] = {
288849,
1281529,
},
["Jukebox de Meerah"] = {
288851,
288865,
},
["Erguer Abominação"] = {
288853,
1237676,
1242608,
},
["Alliance in Zalamar (DNT)"] = {
288861,
290082,
},
["Caixa de Música de Meerah"] = {
288862,
290701,
},
["Bebê Couro Pétreo"] = {
288867,
},
["Guinchador Courasa"] = {
288868,
},
["On Death Aura"] = {
288869,
},
["Carniçal Apodrecido"] = {
288870,
},
["Madeira Serrada de Lenhanegra Coletada"] = {
288871,
288881,
},
["Dom da Val'kyr"] = {
288872,
},
["Alliance Outside Zul'jan (DNT)"] = {
288873,
},
["Costagulhinha"] = {
288875,
},
["Alliance Army Charges (DNT)"] = {
288876,
},
["Hora da Colheita"] = {
288878,
288880,
288882,
363560,
363885,
363887,
364173,
364392,
367954,
},
["Filhote Pena Sombria"] = {
288889,
},
["Vigilante Crepuscular Albino"] = {
288890,
},
["Golpe do Eclipse"] = {
288891,
},
["Zumbidor Ferrão-de-Fogo"] = {
288895,
},
["Macaco Morto-vivo"] = {
288900,
},
["Lorde Latington"] = {
288901,
},
["Macaco Necrótico"] = {
288902,
},
["Macaco Mortal"] = {
288905,
},
["Linguaçoite"] = {
288910,
},
["Buguinho"] = {
288914,
},
["Horripilante"] = {
288915,
},
["Dragonetinho Escama Trovejante"] = {
288916,
},
["Polvo Carmesim"] = {
288919,
},
["Bate na Madeira"] = {
288923,
},
["Impacto Necrótico"] = {
288927,
305073,
334805,
334806,
345132,
345133,
345135,
345136,
345137,
470602,
},
["[DNT] Carry Toolbox"] = {
288929,
},
["Decaimento Fervilhante"] = {
288930,
},
["Toc, Toc... Toc"] = {
288931,
},
["Sanidade - Reduzir Sanidade em Área Negativa"] = {
288932,
},
["Safety Aura (DNT)"] = {
288934,
288935,
288936,
},
["8.1 Incursions - Drustvar - Holy Beam Channel 1 - Cosmetic (JRC)"] = {
288937,
},
["Radiação de Gigavolt"] = {
288939,
288940,
288982,
},
["Acender Fogueira de Acampamento"] = {
288945,
},
["Restaurar Sanidade"] = {
288946,
316459,
1226774,
},
["Conventículo Traiçoeiro"] = {
288953,
288964,
288981,
288989,
289007,
289014,
},
["Tomo dos Sussurros Sombrios Empapado de Sangue"] = {
288956,
},
["Drenagem Arcana"] = {
288957,
1246233,
1295980,
},
["Resiliência Mental"] = {
288961,
},
["Emergir dos Mortos-vivos"] = {
288965,
},
["Desenredando Raízes"] = {
288967,
288972,
},
["[DNT] Lumber Interact"] = {
288971,
289053,
},
["Prosperidade no Caos"] = {
288973,
288997,
288999,
},
["[DNT] Create Conversation: To Drop-Off Point"] = {
288974,
},
["De Olhos Abertos"] = {
288979,
288985,
288988,
},
["[DNT] Maintain Summons"] = {
288984,
321720,
325732,
368516,
368771,
368779,
368781,
368783,
368787,
368871,
369170,
375096,
375478,
399782,
399980,
417263,
419514,
434230,
435651,
435718,
436014,
436026,
437180,
437212,
437214,
437218,
441727,
444448,
456795,
1231783,
1258740,
1279054,
1279387,
1279392,
1279417,
},
["Gigavolt Charge Dummy"] = {
288986,
},
["[DNT] Summon Units"] = {
288987,
288990,
288991,
288992,
288993,
292171,
},
["Evocar Guinchador Torpe"] = {
288994,
},
["[DNT] Area Trigger"] = {
288995,
342660,
343763,
419199,
434482,
434484,
434678,
440079,
448418,
1214495,
1215145,
1223855,
1237656,
1250412,
1250912,
1250958,
1255740,
},
["Tora Pesada"] = {
289000,
},
["Mais Toras Pesadas"] = {
289001,
},
["Mais Toras Pesadas Ainda"] = {
289003,
},
["Esmagamento Pedregoso"] = {
289004,
},
["Exit Doomsoul (End - No Teleport)"] = {
289005,
},
["Scream Sound FX"] = {
289006,
},
["Maldição da Ganância"] = {
289009,
289011,
289016,
},
["For the Queen"] = {
289013,
},
["Not My Table"] = {
289015,
},
["Guinchador Torpe"] = {
289017,
289018,
},
["Esgotado"] = {
289019,
324378,
324448,
325953,
353259,
366855,
366856,
1288858,
},
["Enorme"] = {
289023,
},
["Forma de Projétil"] = {
289031,
},
["Award Conquest 500"] = {
289035,
},
["Primeira Oferenda de Jani"] = {
289039,
},
["Toras Pesadas Até Mandar Parar"] = {
289040,
},
["Retribuição da Ganância"] = {
289041,
289042,
},
["A Call to Battle: On Aura Removed Start Quest"] = {
289044,
},
["Macaquear"] = {
289050,
},
["[DNT] Log Carry"] = {
289057,
289903,
296055,
296056,
},
["Escolher Jani"] = {
289059,
},
["Evocar Macaco"] = {
289060,
},
["Sopro de Akunda"] = {
289064,
289860,
},
["Medo do Macaco"] = {
289065,
},
["Safe Path [DNT]"] = {
289066,
},
["Chamado do Cavalga-morcegos"] = {
289074,
289075,
},
["Evocar Balista"] = {
289076,
},
["Jaina Transition to Iceberg"] = {
289077,
290346,
},
["The Arena Calls: On Aura Removed Start Quest"] = {
289081,
},
["G.M.O.D."] = {
289083,
},
["Jaina RP Alliance Embellish Intro"] = {
289089,
},
["Kill All Tidepriests"] = {
289091,
},
["Despawn Ballista"] = {
289096,
},
["Jaina RP Alliance Embellish Phase Change"] = {
289100,
},
["Aniquilador dos Ventos de Dazar'alor"] = {
289101,
},
["Sair da Fera de Batalha"] = {
289102,
},
["Aro de Olho-de-kraken"] = {
289105,
},
["Trompa de Guerra do Brado Guerreiro"] = {
289133,
},
["Trompa de Guerra Renegada"] = {
289134,
},
["Exit Doomsoul (Abandon - No Teleport)"] = {
289135,
},
["Canalização do Portal de Dalaran"] = {
289141,
},
["Loa Wrath Controller (Heroic)"] = {
289152,
},
["Erupção de Ouro"] = {
289155,
},
["Xal'atath Desperto"] = {
289161,
},
["Implacabilidade Imorredoura"] = {
289162,
},
["Dom da Guerreira da Noite"] = {
289164,
},
["Summon Free Cheat Glaive Thrower"] = {
289166,
},
["Subjugar Fogo-fátuo"] = {
289167,
},
["Summon Free Cheat Catapult"] = {
289171,
},
["[DNT] Ping Dorian"] = {
289172,
289189,
296073,
},
["Aro de Olho-de-kraken Imbuído"] = {
289174,
},
["Aro de Olho-de-kraken Brasonado"] = {
289175,
},
["Aro de Olho-de-kraken Marítimo"] = {
289179,
},
["Aro de Olho-de-kraken Vivaz"] = {
289180,
},
["Aro de Olho-de-kraken Eterno"] = {
289181,
},
["Jaina RP Phase Change 01"] = {
289183,
},
["Capucho Sobressalente de Patrulheira Sombria"] = {
289184,
291147,
291148,
},
["Mythic Soul Controller"] = {
289187,
},
["[DNT] Stage 2"] = {
289191,
289192,
},
["Runa Vantus: Grong, a Aparição"] = {
289193,
289194,
},
["Cerveja Desconcertadora"] = {
289197,
},
["Retorno a Bashal'Aran"] = {
289198,
289201,
},
["Ferocidade Viva-morta"] = {
289200,
289213,
},
["Glaive Sombria"] = {
289202,
289204,
289205,
289206,
289207,
289295,
304404,
304460,
},
["Libertar Abominação"] = {
289203,
},
["Gás de Kelp'thar"] = {
289209,
},
["Alliance in Fallen Outpost (DNT)"] = {
289216,
},
["All Weekly Bonus Quests: Controller Aura"] = {
289234,
},
["Jaina Iceberg Transition"] = {
289244,
},
["Nau de Bombardeio Voadora"] = {
289246,
},
["Armadura T.Á.T.I.C.A."] = {
289248,
},
["Clear up Dissonance"] = {
289250,
},
["Update Phases - To Kill a Warden"] = {
289251,
},
["Imagens Prismáticas"] = {
289254,
},
["Battling Sira Moonwarden"] = {
289268,
},
["\"Where Hope Dies\" - Sira Fight Begun"] = {
289270,
},
["\"Where Hope Dies\" - Sira Fight Done"] = {
289272,
},
["Evocar Anciente"] = {
289273,
},
["Remove Fighting Aura - To Kill a Warden"] = {
289274,
},
["Despawn Ancient"] = {
289276,
},
["Anjo da Cura: Brynja"] = {
289277,
},
["Gol'Bolar Mine Aura"] = {
289278,
},
["RPPM Debug 1"] = {
289281,
289282,
},
["RPPM Debug 2"] = {
289285,
289286,
},
["RPPM Debug 3"] = {
289287,
289288,
},
["RPPM Debug 4"] = {
289289,
289290,
},
["Arremesso Bestial"] = {
289292,
289294,
289305,
289317,
289401,
289403,
289406,
},
["Jaina RP Phase Change 02"] = {
289293,
},
["Generic Quest Invisibility - No Standing - RMV"] = {
289296,
},
["Concentração do Centelhômato"] = {
289297,
},
["Restaurando Sanidade"] = {
289298,
294167,
},
["Avatar da Vingança Abrasante"] = {
289299,
},
["Vingança Abrasante"] = {
289304,
289306,
311979,
},
["Bestial Throw Target"] = {
289307,
},
["Glifo das Marés"] = {
289311,
289312,
289313,
},
["Estouro de Selvageria"] = {
289314,
289315,
},
["Estratégia de Saída"] = {
289322,
289323,
289324,
},
["Transformação de Elemental da Maré"] = {
289326,
},
["Unbound Water Elemental Transform"] = {
289328,
},
["Caranguejo Rabugento"] = {
289330,
},
["Voo do Biela"] = {
289333,
289460,
},
["Resíduo de Mana"] = {
289336,
289338,
},
["Lançar Âncora"] = {
289337,
},
["Death of Rastakhan"] = {
289344,
},
["Chamado de Akunda"] = {
289350,
},
["Glifo de Rastro da Tempestade"] = {
289351,
289356,
},
["Transformação do Elemental da Água Trovamare"] = {
289358,
},
["Vigia Guirlanda-da-noite"] = {
289359,
},
["Chamado de Kimbul"] = {
289360,
},
["Despawn Shredder"] = {
289361,
},
["Invocação Pandêmica"] = {
289364,
289367,
289368,
386759,
386760,
386762,
},
["Raid Buff and Debuff applications [DNT]"] = {
289369,
},
["Vingança de Teldrassil"] = {
289371,
289374,
289375,
},
["Salto Lacerante"] = {
289372,
289373,
},
["Mekkatorque Achievement Tester"] = {
289376,
289377,
289378,
},
["Nevasca Iminente"] = {
289379,
289425,
},
["[DNT] Cosmetic Wicker Channel"] = {
289380,
},
["Mythic Dungeons: On Aura Removed Start Quest"] = {
289381,
},
["Mano de Neve Gelito"] = {
289382,
289413,
},
["Estraçalhar Alma"] = {
289385,
},
["Congelamento Sanguíneo"] = {
289387,
440470,
441298,
441433,
},
["Muralha de Sofrimento"] = {
289389,
289390,
289397,
289399,
289407,
289414,
},
["Aceitar Missão Validado"] = {
289392,
298984,
325309,
329079,
330507,
352591,
},
["Morte de Rastakhan"] = {
289394,
314558,
},
["Baú do Tesouro Escondido"] = {
289395,
289396,
289398,
289402,
},
["Conclusão de Missão Validada"] = {
289404,
},
["Neve Aglomerada"] = {
289405,
289408,
289411,
},
["Impacto Bestial"] = {
289412,
},
["Instinto de Matilha"] = {
289415,
289416,
},
["Chamado de Gonk"] = {
289417,
},
["Bagata em Massa"] = {
289419,
},
["Chamado de Pa'kul"] = {
289420,
},
["Fúria de Pa'kul"] = {
289421,
},
["Fardo da Morte"] = {
289423,
},
["Imunidade a Atropelo"] = {
289426,
},
["Projétil da Morte"] = {
289429,
324589,
330926,
340678,
340773,
340783,
344938,
361215,
387613,
430168,
440195,
453179,
1278893,
1278894,
},
["Cutilada Infecciosa"] = {
289430,
},
["Montaria com Estilo"] = {
289433,
1213951,
},
["Ride Unamed Wat - Generic"] = {
289434,
384151,
},
["Receptáculo Drusto"] = {
289435,
},
["Interagir (Evocar Crolusco Roubado WAT)"] = {
289436,
},
["Encher Receptáculo"] = {
289438,
289450,
289451,
289452,
289453,
},
["Receptáculo Drusto 1"] = {
289441,
},
["Receptáculo Drusto 2"] = {
289442,
},
["Receptáculo Drusto 3"] = {
289443,
},
["Chegar com Tudo"] = {
289444,
290394,
},
["Receptáculo Drusto Cheio"] = {
289446,
},
["Fumegando"] = {
289449,
},
["Interagir (Evocar Aríete Blindado WAT)"] = {
289454,
},
["Pai do Monte de Neve"] = {
289456,
},
["Interagir (Evocar Cavalo de Guerra Robusto WAT)"] = {
289457,
},
["Visão Bicromática"] = {
289458,
},
["Leque de Glaives"] = {
289459,
},
["Testar Lançamento"] = {
289462,
},
["Pyramid Screen Effect"] = {
289463,
},
["Filho do Monte de Neve"] = {
289464,
},
["Intro Horn and Rumble - Sound"] = {
289466,
},
["Aparência do Tocaieiro Lai'Mbaxu"] = {
289468,
},
["[DNT] Summon Arthur"] = {
289470,
},
["[DNT] Cosmetic Transform"] = {
289473,
312464,
},
["Eco de Eluna"] = {
289474,
},
["Interagir (Evocar Lobo Guerreiro da Brigada da Honra WAT)"] = {
289477,
},
["Sopro Engolfante"] = {
289480,
},
["Verificação de Mascote"] = {
289481,
},
["Vingança em Massa"] = {
289483,
289485,
289486,
289492,
314745,
},
["Cerco Congelado"] = {
289488,
289853,
289855,
},
["Estouro Calcinante"] = {
289493,
},
["Cosmetic - ShaReadyCast Breakable (Shaman - Wind)"] = {
289499,
},
["Totem Gritareia"] = {
289503,
289505,
},
["Totem Gritareia (Gerar)"] = {
289506,
},
["Ping to Waves At Dock"] = {
289508,
},
["Salto Pulverizador"] = {
289509,
289510,
},
["Bomba de Magma"] = {
289516,
289517,
289518,
358482,
358484,
358486,
358488,
369538,
370780,
370803,
370806,
370807,
372926,
373438,
388601,
389104,
},
["Esplendor Incandescente"] = {
289522,
289523,
289590,
},
["Inteligência Incandescente"] = {
289524,
},
["Calafrio Perene"] = {
289525,
289526,
410879,
},
["8.1 Warfront - World Boss - Bonus Roll"] = {
289527,
289529,
},
["8.1 Warfront - World Boss - Bonus Roll Prompt"] = {
289528,
289530,
},
["Caixa de Música Proudmore"] = {
289531,
289532,
},
["Bufê de Café da Manhã da Presa de Ouro"] = {
289533,
289534,
290762,
},
["Tigela de Baiacu Chamejante"] = {
289536,
291106,
291121,
291122,
},
["Chuá"] = {
289540,
289541,
289543,
289544,
289545,
289546,
},
["Dragão oculto"] = {
289542,
},
["Borrasca Glacial"] = {
289555,
},
["Interact  (Summon Rocket Ride WAT)"] = {
289557,
},
["Introdução da Vinheta"] = {
289558,
289559,
289561,
289562,
289564,
289565,
289566,
289608,
289609,
289610,
289611,
289612,
289613,
289614,
289615,
},
["Encerramento da Vinheta"] = {
289563,
},
["Interact  (Summon Forsaken War Charger WAT)"] = {
289569,
},
["Desencolhificação"] = {
289571,
},
["Transferir Essência"] = {
289573,
},
["Goblin Ping (DNT)"] = {
289579,
289582,
289583,
289584,
},
["Ajustar Escala para Escala do Mestre"] = {
289580,
},
["Pelo Rei!"] = {
289596,
290352,
418180,
418184,
},
["Profundezas Revolventes"] = {
289600,
289617,
289618,
289619,
289621,
},
["Robô Gorila Reconstruído"] = {
289604,
},
["Aranha Mecânica Reconstruída"] = {
289605,
},
["Filhote de Albatroz"] = {
289606,
},
["Saída de Emergência"] = {
289616,
1221540,
1222883,
1222887,
1271709,
1279785,
},
["Morceguinho Carmesim"] = {
289622,
},
["Puxando o Grandão"] = {
289624,
},
["Finish Airship Showdown (DNT)"] = {
289628,
},
["Corvo de Cobalto"] = {
289629,
},
["Imunidade de Vitória do Atordômato"] = {
289630,
},
["[DNT] Drust Vessel FX"] = {
289631,
},
["Abandon Vehicle (DNT)"] = {
289632,
289634,
},
["Enguia Abissal Violeta"] = {
289633,
},
["Espadada"] = {
289636,
},
["Bruce"] = {
289639,
},
["[DNT] Bar Fill Aura"] = {
289643,
},
["Escudo Centelhante"] = {
289644,
289648,
},
["Lurker Attack Controller"] = {
289646,
},
["Esmagamento Coaxante"] = {
289649,
289672,
},
["[DNT] Tree Grow 01"] = {
289651,
},
["[DNT] Deplete Energy Slow"] = {
289652,
},
["Boss Emerge Cutscene [DNT]"] = {
289653,
},
["8.1 Alliance Finale Cutscene [DNT]"] = {
289654,
},
["[DNT] Tree Die"] = {
289664,
},
["[DNT] Fill Energy Slow"] = {
289665,
},
["Power"] = {
289667,
289668,
289669,
289676,
289677,
289678,
289679,
289680,
289681,
289682,
289683,
289684,
289685,
289686,
289687,
344871,
344902,
345279,
345280,
346061,
346514,
347675,
347725,
347979,
},
["[DNT] Deplete Energy Fast"] = {
289688,
},
["[DNT] Tree Grow 02"] = {
289689,
},
["[DNT] Deplete Energy Wonky"] = {
289691,
},
["[DNT] Deplete Energy Wonky Cover"] = {
289692,
},
["[DNT] Fill Energy Wonky"] = {
289693,
},
["[DNT] - Flavor Spell 1"] = {
289694,
},
["[DNT] - Flavor Spell 2"] = {
289695,
},
["Ataques com Eletrochoque"] = {
289696,
},
["[DNT] - Flavor Spell 3"] = {
289697,
},
["[DNT] - Flavor Spell 4"] = {
289698,
},
["Amplificação de Eletrochoque"] = {
289699,
},
["[DNT] - Flavor Spell 6"] = {
289701,
305197,
305198,
},
["[DNT] - Flavor Spell 7"] = {
289702,
},
["[DNT] - Flavor Spell 8"] = {
289703,
},
["[DNT] - Flavor Spell 9"] = {
289704,
303146,
303147,
303148,
303149,
303150,
},
["Golpe com Eletrochoque"] = {
289705,
},
["Interact  (Summon Sky Screamer WAT)"] = {
289706,
},
["[DNT] - Flavor Spell 11"] = {
289708,
},
["[DNT] - Flavor Spell 12"] = {
289709,
},
["[DNT] - Flavor Spell 13"] = {
289710,
},
["[DNT] - Flavor Spell 14"] = {
289711,
},
["[DNT] - Flavor Spell 15"] = {
289712,
},
["[DNT] - Flavor Spell 16"] = {
289713,
},
["[DNT] - Flavor Spell 17"] = {
289714,
},
["[DNT] - Flavor Spell 18"] = {
289715,
},
["[DNT] - Flavor Spell 19"] = {
289716,
},
["[DNT] - Flavor Spell 20"] = {
289717,
289904,
},
["[DNT] Tree Grow/Die"] = {
289719,
},
["[DNT] Deplete All Energy"] = {
289723,
},
["Paraquedas Goblínico"] = {
289724,
},
["Ponto de Investida com Salto 1"] = {
289726,
289729,
},
["Chamado de Krag'wa"] = {
289730,
289733,
},
["Cosmetic Effects - Clever Kumali"] = {
289731,
289734,
},
["Ponto de Investida com Salto 3"] = {
289732,
},
["Clever Kumali Spawn (DNT)"] = {
289735,
},
["Inspiração de Artilho"] = {
289736,
289770,
289775,
},
["Gerador de Campo de Defesa"] = {
289737,
},
["Mina Rastejante: Alerta de Saída da Área"] = {
289740,
289769,
289787,
},
["Campo de Defesa"] = {
289742,
},
["[DNT] Ulfar 01"] = {
289746,
},
["Prisão de Luz"] = {
289747,
},
["[DNT] Ulfar 02"] = {
289765,
},
["[DNT] Ulfar 03"] = {
289766,
},
["[DNT] Ulfar 04"] = {
289767,
},
["Garra Carregada"] = {
289768,
289771,
466296,
466298,
},
["Peão Vivo"] = {
289773,
},
["Luar Calcinante"] = {
289774,
},
["Resplendor Dourado"] = {
289776,
},
["Propulsores Nitrosos"] = {
289777,
},
["Campo de Força Defensivo"] = {
289778,
},
["Fase Dois do Recrescimento da Árvore"] = {
289781,
},
["Fase Três do Recrescimento da Árvore"] = {
289782,
},
["Fase Um do Empesteamento da Floresta"] = {
289786,
},
["Fase Dois do Empesteamento da Floresta"] = {
289788,
},
["Zuldazar Reuse Spell 01"] = {
289789,
},
["Fase Três do Empesteamento da Floresta"] = {
289790,
},
["Zuldazar Reuse Spell 02"] = {
289791,
},
["Zuldazar Reuse Spell 03"] = {
289792,
},
["Zuldazar Reuse Spell 04"] = {
289793,
},
["Zuldazar Reuse Spell 05"] = {
289794,
},
["Zuldazar Reuse Spell 06"] = {
289795,
},
["Zuldazar Reuse Spell 07"] = {
289796,
},
["Zuldazar Reuse Spell 08"] = {
289798,
},
["Zuldazar Reuse Spell 09"] = {
289799,
},
["Zuldazar Reuse Spell 10"] = {
289800,
},
["Zuldazar Reuse Spell 11"] = {
289801,
},
["Zuldazar Reuse Spell 12"] = {
289802,
},
["Zuldazar Reuse Spell 13"] = {
289803,
},
["Zuldazar Reuse Spell 14"] = {
289804,
},
["Zuldazar Reuse Spell 15"] = {
289805,
},
["Zuldazar Reuse Spell 16"] = {
289806,
},
["Zuldazar Reuse Spell 17"] = {
289807,
},
["Zuldazar Reuse Spell 18"] = {
289808,
},
["Zuldazar Reuse Spell 19"] = {
289810,
},
["Construir Aranha Mecânica"] = {
289815,
},
["Construir Gorila Mecânico"] = {
289816,
},
["Protocolo do Escudo"] = {
289817,
},
["Corrida de Grong"] = {
289819,
},
["Golpe Minguante"] = {
289822,
},
["Ira da Noite"] = {
289823,
},
["Morte da Barreira"] = {
289834,
},
["Tirar Lança"] = {
289836,
},
["Malace Sombra"] = {
289842,
},
["Tiro Rápido!"] = {
289845,
},
["Caminhada Espiritual"] = {
289849,
},
["Área da Missão da Minas Rastejante"] = {
289851,
},
["Labareda da Armadilha de Fogo"] = {
289854,
289856,
289857,
},
["Carregado e Engatilhado"] = {
289859,
461805,
},
["Conquista: Tiro e queda"] = {
289863,
289873,
},
["Tempestade Ostentatória"] = {
289864,
289867,
},
["Mestre Lanceiro"] = {
289869,
},
["Cadeia de Raios Brilhantes"] = {
289870,
},
["Técnica Refinada"] = {
289872,
},
["Bombardeiro Empesteado"] = {
289887,
},
["Arremessador de Glaives"] = {
289888,
},
["Morte que Tudo Toca"] = {
289890,
289892,
},
["Abertura"] = {
289894,
303579,
363159,
376808,
412574,
412740,
461486,
461749,
466220,
1313734,
},
["[DNT] Thornspeaker Channel"] = {
289899,
},
["Wind Up Periodic (Do Not Translate)"] = {
289900,
},
["[DNT] Credit - Buzzbox Destroyed"] = {
289901,
},
["Chegada do Portal"] = {
289907,
},
["8.2 Nazjatar - PVP"] = {
289908,
},
["Partida do Portal"] = {
289909,
},
["[DNT] Death Countdown"] = {
289919,
},
["Leave Warfront [DNT]"] = {
289921,
},
["Enter Tol Dagor"] = {
289923,
},
["Gigavolt Charge Tank Cover (DNT)"] = {
289930,
},
["Gigavolt Charge Tank Secondary Cover (DNT)"] = {
289934,
},
["Gigavolt Charge Raid Cover (DNT)"] = {
289935,
},
["Cancel Battling Sira Moonwarden [DNT]"] = {
289939,
},
["Poeira Cristalina"] = {
289940,
472146,
1292553,
1298109,
},
["Player Test"] = {
289942,
},
["Ballista Barrel Safety Check"] = {
289949,
289950,
},
["[DNT] Kill Credit: Anduin's Wrath"] = {
289955,
},
["[DNT] Kill Credit: Dawnsailor"] = {
289956,
},
["[DNT] Kill Credit: Tiffin's Melody"] = {
289957,
},
["[DNT] Kill Credit: The Lionheart"] = {
289958,
},
["[DNT] Abandon"] = {
289962,
397481,
416282,
417206,
420651,
435444,
473058,
1265095,
},
["Feixe do Elemental da Maré"] = {
289966,
},
["Teleporte para o Terraço"] = {
289977,
},
["[DNT] Teleport to Stormwind Harbor"] = {
289979,
289990,
},
["Rodopio Carregado"] = {
289980,
289981,
289983,
289988,
289989,
},
["Grogue das Dez Terras"] = {
289982,
},
["Desencantando"] = {
289991,
291239,
1258267,
},
["Teleporte: Reino Espiritual"] = {
289992,
},
["Sanidade - Perde a Cada Segundo"] = {
289995,
},
["Bulbo Volátil"] = {
289997,
289999,
290004,
290012,
290013,
},
["Combustão do Bulbo Volátil"] = {
290016,
290017,
},
["Solucionado"] = {
290020,
},
["Decreto da Rainha: Explosão Reversa"] = {
290026,
290027,
},
["Encantamento Primevo"] = {
290028,
},
["Pó Crepuscular"] = {
290031,
},
["Hino do Zelo"] = {
290032,
},
["Cancelamento do Voo do Biela"] = {
290034,
},
["Ás de Gnomeregan"] = {
290039,
},
["Omniarcano"] = {
290040,
},
["Meneio de Lança"] = {
290045,
393426,
},
["Zandalar para Sempre!"] = {
290047,
},
["Evocar Imagem Prismática"] = {
290050,
},
["[DNT] Summon Glaive Thrower"] = {
290054,
},
["[DNT] Despawn Glaive Thrower"] = {
290055,
},
["[DNT] Ballista Bolt"] = {
290059,
},
["End All Scenes"] = {
290065,
},
["Transformação do Medo"] = {
290072,
290074,
},
["Cosmetic Spell [Do Not Translate]"] = {
290073,
290191,
290562,
290563,
290653,
290844,
290849,
290850,
290851,
290856,
},
["Colisão do Iceberg"] = {
290075,
},
["Close Door"] = {
290076,
},
["Trainned Pterrordax - Exit at Target"] = {
290081,
},
["Move to Zul'jan (DNT)"] = {
290086,
},
["Divisão Gélida"] = {
290087,
290166,
},
["Confinamento da Luz"] = {
290093,
290096,
290100,
290101,
290102,
290103,
290107,
},
["Recitar Feitiço"] = {
290094,
},
["Livros Voadores"] = {
290095,
1259827,
1259833,
1303812,
},
["Laser de Defesa"] = {
290104,
},
["Núcleo Purificado"] = {
290113,
361489,
},
["Eject Passenger 3"] = {
290115,
},
["Eject Passenger 4"] = {
290116,
},
["Eject Passenger 5"] = {
290117,
},
["Dreno de Tinta"] = {
290118,
},
["Extrair Joia"] = {
290119,
},
["Ub3r-construção"] = {
290121,
},
["Summon Mount (DNT)"] = {
290122,
},
["O Som do Tambor"] = {
290123,
},
["Receita: Martelo de Ferreiro Khaz'goriano"] = {
290124,
},
["Cancel Explosives Pack"] = {
290127,
},
["Sonhador Silveriano"] = {
290132,
},
["Familiar Vulpino"] = {
290133,
},
["Javalus, Suíno da Boa Sorte"] = {
290134,
},
["Rp Start Credit"] = {
290135,
},
["Boss Emote Passed Points 0 @ Zone [DNT]"] = {
290137,
},
["Cancel Vehicle Auras + Teleport"] = {
290147,
},
["Rojão do Poder da Horda"] = {
290151,
},
["Rojão do Orgulho do Leão"] = {
290152,
300368,
307956,
},
["Abandon Quest (No Teleport)"] = {
290153,
},
["Transmorfador Etéreo"] = {
290154,
290215,
},
["Cancel Vehicle Auras + No Teleport"] = {
290155,
},
["Área do Tiro"] = {
290162,
},
["Boat Kill Credit"] = {
290168,
290171,
},
["[DNT] Summon Hippogryph"] = {
290170,
},
["Mindwarper Control Visual"] = {
290184,
},
["Passo do Almôndega"] = {
290185,
},
["Cosmetic - UseStanding Breakable"] = {
290188,
},
["Play RTC: [TDF] Tyrande's Ascension Credit"] = {
290194,
},
["Play RTC: [TDF] Tyrande's Ascension"] = {
290195,
},
["[DNT] Ready Rifle"] = {
290196,
},
["[DNT] Work w/ Wrench"] = {
290197,
},
["Aclamação Periódica"] = {
290198,
290199,
},
["Cancelar Raízes Engolidoras"] = {
290200,
},
["Alma Capturante"] = {
290207,
290208,
290214,
290219,
},
["Praga do Fogo"] = {
290212,
},
["Floração Integral"] = {
290213,
421419,
426775,
426855,
429673,
},
["Bênção dos Pináculos"] = {
290216,
},
["Bênção Maior dos Pináculos"] = {
290217,
},
["Transmorfado"] = {
290218,
290883,
290884,
290886,
290906,
290907,
290908,
290909,
290910,
290911,
290916,
290917,
290918,
290919,
290920,
290921,
290922,
290923,
290924,
290925,
290926,
290927,
290928,
290929,
290930,
290931,
290932,
290933,
290934,
290935,
290936,
290937,
290938,
290939,
290940,
290941,
290942,
290943,
290944,
290945,
290946,
290947,
290948,
290949,
290950,
290951,
290952,
290953,
290954,
290956,
290957,
290958,
290959,
290960,
290961,
290962,
290963,
290964,
290965,
290966,
290967,
290968,
290969,
290970,
290974,
290975,
290976,
290977,
290978,
290979,
290980,
290981,
290982,
290983,
290984,
290985,
290986,
290987,
290988,
290989,
290990,
290991,
290992,
290993,
290994,
290995,
290996,
290997,
290998,
290999,
291000,
291001,
291002,
291003,
291004,
291005,
291006,
291007,
291008,
291009,
291010,
291011,
291012,
291013,
291014,
291015,
291016,
291017,
291018,
291019,
291020,
291021,
291022,
291023,
291024,
291025,
291026,
291027,
291028,
291029,
291030,
291031,
291032,
291033,
291034,
291035,
291036,
291037,
291038,
291039,
291040,
291041,
291042,
291043,
291044,
291045,
291046,
291047,
291048,
291049,
291050,
291051,
291052,
291053,
291054,
291055,
291056,
291057,
291631,
291632,
291633,
291634,
291635,
291636,
291637,
291638,
291639,
291640,
291642,
291643,
291644,
291645,
291646,
291647,
291648,
291649,
291650,
291651,
291652,
291653,
291654,
291655,
291656,
291657,
291658,
291659,
291661,
291662,
291663,
291664,
291665,
291666,
291667,
291668,
291669,
291670,
291671,
291672,
291673,
291674,
291675,
291676,
291677,
291678,
291679,
1237987,
1237988,
},
["Bênção Incomensurável dos Pináculos"] = {
290220,
},
["Escape from Tol Dagor"] = {
290221,
},
["Azerite Flare Quest Complete"] = {
290222,
},
["Empesteado"] = {
290224,
323292,
330092,
1242597,
1271199,
},
["Granada de Praga Desintoxicada"] = {
290225,
},
["Gira, gira!"] = {
290226,
290251,
290262,
290265,
},
["Front de Guerra: A Batalha pela Costa Negra"] = {
290228,
290253,
},
["Estampa de Moeda"] = {
290234,
290235,
},
["Aptidão do Grão-faz-tudo"] = {
290240,
},
["Caminho Dourado"] = {
290243,
290244,
339114,
339119,
377128,
377129,
},
["Luz do Mar"] = {
290249,
},
["Jóquei de Mecanoide"] = {
290255,
290256,
},
["Aparato de Cair Fora Danificado"] = {
290259,
},
["Munição Não Explodida"] = {
290260,
},
["Segurar Elmo"] = {
290261,
359486,
},
["Dádiva dos Loas"] = {
290263,
290264,
},
["Caixa-de-céu de Jaina"] = {
290269,
},
["Demon Blades and other AI Passives"] = {
290271,
},
["Energia Máxima"] = {
290275,
1249332,
1249339,
1249340,
1249341,
1249342,
1249343,
1249344,
1249345,
1249347,
1249348,
},
["Lembrança dos Altaneiros"] = {
290279,
290280,
290283,
},
["Fúria da Guerreira da Noite"] = {
290285,
319712,
338295,
},
["Cheering Orcs Retreat (DNT)"] = {
290298,
},
["Horde Cheerers (DNT)"] = {
290299,
},
["[DNT] Vignette Area Triggers"] = {
290301,
290302,
290303,
290304,
290305,
290307,
290310,
290311,
290312,
290313,
290314,
290315,
290316,
290317,
290318,
290319,
290320,
290321,
290860,
290861,
},
["Dispersion Cosmetic"] = {
290325,
},
["Maravilhasa 2.0"] = {
290328,
},
["Arrancar Gema"] = {
290333,
},
["Coroa da Opulência"] = {
290334,
},
["Sabor da Vitória"] = {
290337,
290340,
292137,
},
["Wear Winter Veil Hat, Red, Citizens Brigade [DNT]"] = {
290344,
},
["Cena da Câmera do Julgamento"] = {
290348,
294056,
},
["Mekkatorque Army (DNT)"] = {
290350,
},
["Estilhaçamento Umbrático"] = {
290360,
},
["Estilhaçamento Velado"] = {
290361,
},
["Lembranças da Comandante Resoluta"] = {
290362,
},
["Spark Bot Ride Blocker"] = {
290363,
},
["Âmbar do Entardecer"] = {
290364,
290397,
},
["Safira do Brilhantismo"] = {
290365,
},
["Ventos Frígidos da Comandante"] = {
290366,
},
["Esmeralda do Vigor"] = {
290367,
},
["Love Heart [DNT]"] = {
290368,
},
["Diamante do Sustento"] = {
290370,
},
["Topázio Estrela"] = {
290371,
},
["Turmalina Crepitante"] = {
290372,
},
["Espiral Antimagia"] = {
290374,
},
["[DNT]  Test Aura"] = {
290375,
},
["Bênção Florescente"] = {
290376,
},
["Raiva Imprudente"] = {
290377,
365187,
369806,
369807,
370094,
},
["Rocha da Vida"] = {
290378,
},
["Concluir"] = {
290379,
290382,
290384,
290386,
290388,
290390,
1266472,
1285472,
},
["Teleporte para Espreitador da Aliança"] = {
290398,
},
["Teleporte de Nadador"] = {
290399,
290401,
},
["Efeito de Desaceleração"] = {
290409,
},
["Reflexo do Jogador"] = {
290414,
290420,
291596,
291597,
307275,
312085,
312086,
},
["Teleporte para Transporte"] = {
290419,
},
["On Accept Conversation"] = {
290837,
},
["AzerMEK Prototype Powerful Spell Ready to Use [DNT]"] = {
290436,
},
["Aura Guardiã de Zekhan"] = {
290440,
},
["Remove Powerful Spell Ready to Use [DNT]"] = {
290442,
},
["Dryad Powerful Spell Ready to Use [DNT]"] = {
290444,
},
["Teleporte: Chapada Vista-longa"] = {
290452,
},
["Praise the Sunflower Tracker"] = {
290453,
},
["Keeper of the Grove Powerful Spell Ready to Use [DNT]"] = {
290454,
},
["Slurp Marker Buff [DNT]"] = {
290456,
290457,
290458,
},
["Abomination Powerful Spell Ready to Use [DNT]"] = {
290459,
},
["Campeão Batalhômato"] = {
290460,
},
["Giro Energizado"] = {
290463,
401477,
},
["Inativador do Batalhômato"] = {
290465,
},
["Tradição dos Shu'halo"] = {
290470,
291621,
},
["Chouriço de Boralus"] = {
290471,
290472,
290473,
},
["Modificação de Bloqueio"] = {
290475,
},
["Azerite Flare Quest Abandon"] = {
290481,
},
["Azerite Flare Quest Inactive"] = {
290482,
},
["Jogo de Chá Enfeitiçante"] = {
290483,
290790,
291140,
291141,
},
["Mão do Protetor"] = {
290492,
315924,
},
["Ancient Shrine Summon Trigger"] = {
290499,
},
["Evocações do Santuário Antigo"] = {
290503,
},
["Espectral"] = {
290506,
344739,
346603,
},
["Teleporte do Voo do Bombardeiro"] = {
290509,
},
["Destruição da Barreira"] = {
290510,
},
["Targeting Aura"] = {
290511,
},
["Desafiado Recentemente"] = {
290512,
},
["Grânulo de Poder Ancestral"] = {
290513,
290516,
290517,
290518,
},
["Flag Quest - Battletorn Blue"] = {
290520,
},
["Eletrozapeador 5000"] = {
290524,
290525,
290529,
290560,
290592,
290628,
296296,
},
["Transform"] = {
290526,
347329,
},
["Reduzido"] = {
290556,
351605,
},
["[DNT] Summoning"] = {
290559,
},
["Death Knight AI Passives"] = {
290561,
},
["[DNT] Soggoth Aggro Whisper"] = {
290569,
},
["Peças Perdidas"] = {
290576,
},
["Faca de Bwonsamdi"] = {
290578,
},
["Concentrar no Mais Próximo"] = {
290585,
290589,
1217657,
},
["Disparador Volátil"] = {
290587,
290642,
290643,
290651,
293083,
300892,
},
["Arma 4"] = {
290588,
290611,
290612,
290638,
},
["Kneel + Use"] = {
290590,
},
["Reenergiza-robô"] = {
290594,
290600,
291809,
298667,
},
["Transmorphed"] = {
290597,
290598,
291680,
291681,
291682,
291683,
291684,
291685,
291686,
291687,
291688,
291689,
291690,
291691,
291692,
291693,
291694,
291695,
291696,
291697,
291698,
291699,
291700,
291701,
291702,
291703,
291704,
291705,
291706,
291707,
291708,
291709,
291710,
291711,
291712,
291713,
291714,
291715,
291716,
291717,
291718,
291719,
291720,
291721,
291722,
291723,
291724,
291725,
291726,
291727,
291728,
291729,
291730,
291731,
291732,
291733,
291734,
291735,
291736,
291737,
291738,
291739,
291740,
291741,
291742,
291743,
291744,
291745,
291746,
291747,
291748,
291749,
291750,
291751,
291752,
291753,
291754,
291755,
291756,
291757,
291758,
291759,
291760,
291762,
291763,
291764,
291765,
291766,
291767,
291772,
291773,
291774,
291775,
291776,
291777,
291778,
},
["Leitura"] = {
290602,
290603,
303993,
356716,
},
["[DNT] Quest Highlight"] = {
290607,
292026,
},
["Escornante do Cruzado"] = {
290608,
},
["Teleport [DNT]"] = {
290613,
290614,
290615,
290616,
304999,
325122,
332558,
332600,
332601,
333648,
336970,
337935,
342355,
343568,
343571,
372850,
372854,
389613,
397458,
397556,
397557,
397558,
397562,
397563,
397564,
400994,
400996,
401459,
404371,
407303,
414939,
423055,
428072,
428074,
435586,
439845,
440318,
440321,
447211,
448076,
451540,
456609,
461614,
472702,
474304,
1217890,
1217892,
1217893,
1217894,
1217898,
1217899,
1217900,
1217901,
1226778,
1230322,
1231183,
1231185,
1231186,
1243859,
1256910,
1257854,
1269488,
1280218,
},
["Jogo dos Cascos Mestre"] = {
290618,
},
["[DNT] Highlight Me"] = {
290619,
292025,
453948,
},
["Corações Flutuantes"] = {
290620,
333622,
382291,
},
["Clean Up"] = {
290622,
290708,
344667,
},
["Paralisia Necrótica"] = {
290624,
308511,
},
["Decaimento Alastrante"] = {
290625,
332125,
},
["Uivo Debilitante"] = {
290626,
},
["Lançador de Fogos de Artifício de Azerita"] = {
290627,
291134,
},
["Terra"] = {
290630,
396246,
396247,
396248,
405656,
405657,
427817,
448534,
448541,
449261,
449270,
449272,
449291,
449882,
449883,
449884,
450023,
450031,
450034,
450040,
458275,
1217856,
1217859,
1217862,
1217863,
1217864,
1250169,
1250182,
},
["Choose Weapon (DNT)"] = {
290632,
},
["Receber Espada"] = {
290633,
292237,
},
["Estandarte de Guerra de Reagrupamento"] = {
290636,
291080,
291082,
291083,
291087,
291098,
291101,
291138,
291139,
},
["Shadow FX"] = {
290639,
},
["Efeito da Chuva Curativa"] = {
290646,
},
["Trigger Player Mirroring"] = {
290647,
},
["Conhecimento Sombrio"] = {
290648,
},
["Spawn Jaina Iceberg Client Trigger"] = {
290649,
},
["Mirror Player Appearance"] = {
290652,
},
["Validated Completion Conversation"] = {
290659,
},
["Peças Soltas"] = {
290661,
},
["Portal para Zuldazar"] = {
290662,
290669,
429298,
464560,
1230162,
1230163,
},
["Impacto da Centelha"] = {
290668,
},
["Orgrimmar: Portal da Horda para Zuldazar"] = {
290670,
},
["Suicide, No Blood, No Logging"] = {
290671,
},
["Transition Visual 1"] = {
290681,
},
["Soçobrar Navio"] = {
290682,
},
["Ativando Mecanismo de Perigo"] = {
290683,
},
["Vitória no Culinária: Impossível"] = {
290687,
},
["Brilho Dourado"] = {
290688,
455486,
},
["Sheep Mod Scale (DNT)"] = {
290689,
},
["Control Stalker Trigger"] = {
290690,
290691,
},
["Channel Gold Visual"] = {
290696,
},
["Moscão do Mar Dourado"] = {
290697,
290703,
290707,
},
["Teleporte para Uldir"] = {
290698,
290842,
},
["Aceitar Chefe falsa desmascarada"] = {
290702,
},
["Despawn Mechs"] = {
290706,
},
["Evocar Meca"] = {
290709,
},
["\"Amplificador Mental\" Goblínico"] = {
290711,
},
["Maintain Mech Aura 2"] = {
290712,
},
["Maintain Mech Aura 3"] = {
290714,
},
["Ghost Visual Spawn Spell"] = {
290717,
355045,
1257709,
1257772,
1262575,
},
["Unidade Aérea R-21/X"] = {
290718,
},
["Anel de Noivado de Azerita"] = {
290719,
},
["Uivo Trovejante"] = {
290720,
},
["Moscão do Mar Germinante"] = {
290727,
290748,
290750,
},
["Moscão do Mar Radiante"] = {
290728,
290746,
290751,
},
["Receber Cajado"] = {
290729,
292698,
},
["No Abilities (DNT)"] = {
290734,
},
["[DNT] Summon Baine"] = {
290735,
291507,
327521,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Special Visual, no movement)"] = {
290736,
},
["Mentepresa"] = {
290743,
298069,
298267,
300054,
},
["Brilho da Azerita"] = {
290745,
},
["Brilho da Planta"] = {
290747,
},
["Moscão do Mar Inchado"] = {
290752,
290753,
294199,
294200,
},
["Set Up Fight (DNT)"] = {
290756,
},
["Ataque de Orc"] = {
290757,
},
["Summon Orc (DNT)"] = {
290758,
290759,
},
["Cosmetic - Player Wear Radar Dish Helm"] = {
290760,
},
["Kill Credit - Goblin Mind Enhancer"] = {
290761,
},
["Evocar Meca 2"] = {
290765,
},
["Evocar Meca 3"] = {
290766,
},
["Despawn Mechs 2"] = {
290767,
},
["[DNT] Vignette Intro"] = {
290769,
},
["Modo de Combate"] = {
290772,
},
["Modo de Viagem"] = {
290775,
},
["Sword Abilities (DNT)"] = {
290780,
},
["Cosmetic - Holo Image"] = {
290781,
},
["Reiniciar Luta de Orc"] = {
290782,
},
["Quest Credit: Meet Magni in Nazmir"] = {
290795,
},
["AI Cast Quest Credit: Meet Magni in Nazmir"] = {
290796,
},
["Tutorial - Camera (DNT)"] = {
290798,
290800,
},
["Tutorial - Player Controls (DNT)"] = {
290799,
},
["King Rastakhan P2 -> P3 Conversation [DO NOT TRANSLATE]"] = {
290801,
},
["Tutorial - Objects  (DNT)"] = {
290803,
},
["Tutorial - Turn In Quest  (DNT)"] = {
290804,
},
["Tutorial - Minimap (DNT)"] = {
290805,
},
["Tutorial - Select an Enemy (DNT)"] = {
290806,
},
["Tutorial - Attack an Enemy (DNT)"] = {
290807,
},
["Harbor Ship"] = {
290810,
},
["Hidden Timer Cast [DO NOT TRANSLATE]"] = {
290811,
},
["Harbor Ship Arrive"] = {
290812,
},
["Delírio Cacofônico"] = {
290815,
},
["Trigger Event"] = {
290816,
468875,
},
["Entrar no Cofre"] = {
290821,
},
["Construction - Gears Visual - Drill Rig"] = {
290823,
},
["Janela de Construção: Torreta Lança-chamas 1"] = {
290824,
},
["Teleport to Anglepoint Finale Loc"] = {
290826,
},
["Cosmetic - Explosion"] = {
290828,
290829,
294893,
},
["Estado do Mundo"] = {
290830,
300757,
300935,
},
["Near Boat"] = {
290836,
},
["AI Cast: Teleport to Uldir"] = {
290840,
},
["Contribuir com Moeda (100) - Torreta Lança-chamas 1"] = {
290846,
},
["King Rastakhan P3 -> P4 Conversation [DO NOT TRANSLATE]"] = {
290852,
},
["Criar Minério Aquecido"] = {
290855,
},
["Update Phases / Zone Auras - Demon Creator - Long Range"] = {
290859,
398698,
},
["Diagrama: A Ub3r-chave"] = {
290863,
},
["Dust Puff Aura (DNT)"] = {
290868,
},
["Criando Bigorna"] = {
290870,
},
["Moldagem do Metal"] = {
290874,
291238,
291248,
291251,
},
["Aplicar 1 Peça < 10"] = {
290877,
},
["Fuga Gélida"] = {
290878,
},
["Spark Bot Complete (DNT)"] = {
290882,
},
["Poder Limitado"] = {
290888,
},
["Assento no Julgamento"] = {
290891,
},
["Aplicar 10 Peças (Gerar)"] = {
290893,
},
["Aplicar 10 Peças (Repor)"] = {
290894,
},
["Entalhe"] = {
290896,
296625,
296646,
296647,
296663,
},
["Amarrar Dino"] = {
290897,
},
["Poder Oceânico"] = {
290898,
291107,
291108,
297063,
297064,
297065,
297066,
},
["Glow OLD DELETE"] = {
290899,
},
["Sentido!"] = {
290901,
290904,
},
["DEPURAÇÃO - Olhar para Direita"] = {
290903,
},
["Summon Jenkins (DNT)"] = {
290912,
290913,
},
["Reiniciar Luta de Jenkins"] = {
290914,
},
["Mudança de Fase de RP de Jaina 01"] = {
290915,
},
["Seleção de Espírito"] = {
290973,
},
["Colisão de Evocar Muralha"] = {
291059,
},
["Corrosão da Morte"] = {
291060,
291061,
},
["Summon Microbot OLD DELETE"] = {
291063,
},
["Imposição Mecânica"] = {
291065,
291180,
},
["Spirit Event Sender Aura"] = {
291069,
},
["Spirit Event - Kodo"] = {
291070,
},
["Spirit Event - Swoop"] = {
291071,
},
["Spirit Event - Plainstrider"] = {
291072,
},
["Spirit Event - Gazelle"] = {
291073,
},
["[DNT] Dial Visual"] = {
291079,
},
["[DNT] Button Visual"] = {
291081,
},
["Pedra do Alquimista Sanguinolenta"] = {
291084,
},
["Pedra do Alquimista Imbuída"] = {
291085,
},
["Pedra do Alquimista Brasonada"] = {
291086,
},
["[DNT] Solving"] = {
291088,
},
["Supralupas Sintéticas Imbuídas"] = {
291089,
},
["Supralupas Sintéticas Brasonadas"] = {
291090,
},
["Tecnóculos Telescópicos Imbuídos"] = {
291091,
},
["Tecnóculos Telescópicos Brasonados"] = {
291092,
},
["Bifocais Biônicos Imbuídos"] = {
291093,
},
["Bifocais Biônicos Brasonados"] = {
291094,
},
["Optovisores Ortogonais Imbuídos"] = {
291095,
},
["Optovisores Ortogonais Brasonados"] = {
291096,
},
["[DNT] Cancel Vehicle"] = {
291097,
422607,
1225020,
},
["Atirar Baiacu de Brilho"] = {
291110,
291112,
291114,
291117,
291119,
},
["Conter Demossauro"] = {
291124,
},
["Reproduzir Vídeo"] = {
291125,
464991,
},
["\"Necessity is the MOTHER\" On Abandon"] = {
291131,
},
["_JKL - Pogo test - 1. Cover"] = {
291136,
},
["_JKL - Pogo test - 2. Launch"] = {
291137,
},
["Summon Pestbot OLD DELETE"] = {
291149,
},
["Atualizador de Atributo v2"] = {
291155,
},
["Close"] = {
291164,
},
["Open"] = {
291165,
},
["_JKL - Pogo test - 3. Counter"] = {
291171,
},
["Spawn Loot Rush Pile"] = {
291172,
291173,
291174,
291467,
291471,
},
["Robochave Repetidor Energizado"] = {
291178,
},
["Chave de Boca Equipada"] = {
291179,
303142,
473144,
},
["Pronto para Furar"] = {
291181,
},
["Summon Ambidextrous Drillbot OLD DELETE"] = {
291182,
},
["Turn In Circle - UNUSED"] = {
291186,
},
["Scrapper Zap Visual"] = {
291187,
},
["Raio do Sucateiro"] = {
291188,
291190,
292481,
},
["Evocar Parafusador Enferrujado"] = {
291189,
},
["Spare Parts (Visual)"] = {
291191,
},
["Examinar Robô"] = {
291192,
},
["Ação de Giro"] = {
291194,
},
["Criar 3 Peças Sobressalentes"] = {
291195,
},
["Carregado com Eletricidade"] = {
291196,
},
["Janela de Construção: Estação de Recarga 1"] = {
291197,
},
["8.1.5 Magni - Open Sesame"] = {
291199,
},
["Cosmético - Corvo com Pergaminho"] = {
291201,
},
["Caranguejito"] = {
291203,
},
["Mecanolobo Abatido"] = {
291204,
291205,
},
["8.1.5 Magni - Activate Consoles"] = {
291206,
},
["Ativações do Console do Pórtico"] = {
291209,
},
["Zapeador do Café"] = {
291210,
},
["\"One-Way Ticket to the Heart\" On Abandon"] = {
291211,
},
["Contribuir com Peças Sobressalentes (250) - Estação de Recarga 1"] = {
291213,
},
["Bicôncio"] = {
291214,
},
["Rãzinha"] = {
291215,
},
["Contribuir com Bateria (1) - Estação de Recarga 1"] = {
291216,
},
["Atualizar Fases"] = {
291217,
301081,
305888,
305889,
306183,
308363,
314835,
314836,
320693,
339484,
},
["Kill Credit: Power/West Console Activated"] = {
291218,
},
["Evocar Colisão de Muralha"] = {
291219,
},
["Kill Credit: Targeting/East Console Activated"] = {
291220,
},
["Chá com Azerita Infundida"] = {
291221,
},
["Escaminha"] = {
291223,
},
["Arco-íris"] = {
291224,
1280007,
1280077,
1280149,
},
["temp"] = {
291225,
},
["Abrigo"] = {
291226,
},
["Bombardeio Arcano Selvagem"] = {
291228,
291229,
},
["Cancelar Reino Espiritual"] = {
291232,
},
["Carregando Bateria"] = {
291234,
294527,
473592,
1294429,
},
["\"One-Way Ticket to the Heart\" Wrap Up"] = {
291235,
292384,
292386,
},
["Fechamento de \"Uma passagem só de ida para o coração\" - Câmara Antiga"] = {
291236,
},
["Titanic Forging - Channel Cosmetic"] = {
291240,
},
["Titanic Forging - Bunny Channeler - Periodic Missile Trigger"] = {
291241,
291243,
},
["Trigger Event: Quest \"Tooling Around Vol'dun\""] = {
291242,
},
["Disfarce de Grizzek"] = {
291244,
},
["Evocar Trogg"] = {
291245,
291473,
},
["Force Cast: Self and Summons 1"] = {
291246,
},
["Interrupção"] = {
291253,
305219,
305220,
305221,
305222,
344424,
374424,
421241,
},
["Sucateado"] = {
291254,
},
["Evocar Chefe Trogg"] = {
291255,
},
["Eletrificação"] = {
291258,
},
["Trogg Caster Passive Visual"] = {
291264,
},
["Metal Aquecido - Dissolução"] = {
291265,
},
["Spawn Heated Metal"] = {
291266,
},
["Seguindo o Líder"] = {
291269,
},
["Bigorna Khaz'goriana - Dissolução de Entrada"] = {
291270,
},
["Efeitos Viscosos de Esqueleto"] = {
291271,
},
["Ativar Console"] = {
291272,
1231394,
},
["Evocar Girocóptero da Expedição"] = {
291274,
},
["Verduras Infestadas"] = {
291275,
},
["Abóbora Mogu Infestada"] = {
291277,
},
["Caçador Akana"] = {
291281,
294052,
},
["Bigorna Criada"] = {
291282,
},
["Test Summon Tank"] = {
291283,
},
["Test Summon DPS"] = {
291284,
291285,
291287,
},
["Test Summon Healer"] = {
291286,
},
["Oily Visual"] = {
291290,
429330,
},
["Evocar Metal Quente"] = {
291292,
},
["Fortalecida"] = {
291293,
},
["Code Breaker"] = {
291294,
},
["Mente Protegida"] = {
291295,
},
["Clone Ormhun and Anvil - Therazane's Choice"] = {
291297,
},
["_JKL - Periodic Test - 1"] = {
291298,
},
["_JKL - Periodic Test - 2A"] = {
291299,
},
["_JKL - Periodic Test - 2B"] = {
291300,
},
["Salmorita Flamejante"] = {
291301,
},
["Therazane Capture Cosmetic"] = {
291302,
},
["Anvil and Ormhun Captured - Quest Complete"] = {
291303,
},
["Salmorita Âmbar"] = {
291304,
},
["Salmorita Jade"] = {
291305,
},
["Salmorita Lazúli"] = {
291309,
},
["Salmorita Violeta"] = {
291310,
},
["Conceder Bigorna"] = {
291312,
},
["Libertar Ormhun"] = {
291313,
},
["Free Ormhun - Give Anvil"] = {
291314,
},
["Peças de Robô"] = {
291315,
291333,
291379,
291393,
291997,
},
["Loucura: Resmungar Descontroladamente"] = {
291317,
},
["Sair da Visão"] = {
291330,
291611,
295020,
295021,
295250,
299193,
470890,
1235231,
1277447,
},
["Apaziguar"] = {
291331,
369724,
401104,
410979,
},
["Loucura: Desconfiado"] = {
291337,
},
["Cosmético - Aura de Falcoeiro"] = {
291340,
},
["Loucura: Sorvessangue"] = {
291341,
},
["Cosmético - Aura de Altar"] = {
291346,
},
["Staff Abilities (DNT)"] = {
291347,
},
["Cristal Colocado"] = {
291350,
},
["Healer Abilities (DNT)"] = {
291352,
},
["Rogue Abilities (DNT)"] = {
291357,
},
["Stealth Rogue Abilities (DNT)"] = {
291358,
},
["Remover Furtividade"] = {
291359,
},
["Mineração de Salmorita"] = {
291360,
},
["Politransmogrificado"] = {
291362,
},
["Receptáculo Consagrado do Andarilho Espiritual"] = {
291371,
},
["Luz Esclarecedora"] = {
291374,
},
["Janela de Construção: Perfuratriz 1"] = {
291375,
},
["Contribuir com Peças Sobressalentes (25) - Perfuratriz 1"] = {
291377,
},
["Warlords Timewalking Marker"] = {
291378,
},
["Golfada Sombria"] = {
291382,
},
["[DNT] Boss Emote"] = {
291383,
},
["Contribuir com Bateria (1) - Perfuratriz 1"] = {
291385,
},
["Hunter Abilities (DNT)"] = {
291388,
},
["Evocar Darius"] = {
291389,
291390,
292331,
},
["Puxando Cabo Alfa"] = {
291395,
294916,
},
["Feixe de Cabo Energizado"] = {
291397,
291404,
291456,
291459,
292921,
292922,
294960,
294962,
304484,
304486,
304490,
304491,
311328,
},
["Conclusão de Retirar Cabo Energizado"] = {
291398,
},
["Impacto Ancestral"] = {
291406,
},
["[DNT] Cosmetic - Falconer Take Off"] = {
291407,
},
["Aura do Impacto Ancestral"] = {
291408,
},
["Selecionador de Sombrio/Ancestral"] = {
291409,
},
["Mecagaivota Graúda"] = {
291410,
},
["Mecagaivota Abelhuda"] = {
291414,
},
["Meca-atrativos Falsos"] = {
291415,
291418,
},
["Exaustão Sombria"] = {
291416,
},
["Arrimo do Velho Marinheiro"] = {
291417,
},
["Ao pé da letra - Abandonar Feitiço"] = {
291419,
},
["Torrente Umbrática"] = {
291420,
291422,
291423,
291428,
291438,
409612,
409613,
409614,
409615,
409616,
1294023,
},
["Evocar Corgi"] = {
291424,
},
["Evocar Banquete"] = {
291425,
},
["Evocar Galinha"] = {
291426,
},
["Evocar Marimbondo"] = {
291427,
},
["Evocar Tartaruga"] = {
291429,
},
["Evocar Água-viva"] = {
291431,
},
["Evocar Sapo"] = {
291432,
},
["Conectar Cabo Alfa"] = {
291433,
},
["Resquícios Umbráticos"] = {
291434,
},
["Poço de Sanidade"] = {
291435,
293072,
},
["Selecionar Pista"] = {
291439,
},
["O Faz-tudo"] = {
291442,
},
["Raça Aliada: Troll Zandalari"] = {
291443,
},
["Segurança"] = {
291444,
291445,
},
["Cancelar Cabo Energizado"] = {
291446,
},
["Centelhas do Cabo Energizado"] = {
291448,
},
["Escavação Exploratória"] = {
291454,
297332,
300938,
},
["Projéteis de Cabo Energizado"] = {
291455,
291457,
292923,
294982,
304485,
304487,
304492,
304493,
311329,
},
["Puxando Cabo Beta"] = {
291458,
},
["Conectar Cabo Beta"] = {
291461,
},
["Criar Sela Cruel"] = {
291466,
},
["Potion of Concealment (DNT)"] = {
291472,
},
["Queimadura Arcana"] = {
291474,
291475,
291476,
291477,
291479,
291480,
1222202,
},
["Gas Trap"] = {
291482,
},
["Extraindo..."] = {
291485,
},
["[DNT] Summon Zelling's Boat"] = {
291487,
},
["[DNT] Cancel Exclusion Aura"] = {
291488,
},
["[DNT] Exclusion Aura"] = {
291489,
432096,
},
["Mecarrastejante Enferrujado"] = {
291492,
},
["Ping - Kill Constructed Object (With Visuals)"] = {
291494,
},
["_JKL - Rez Trigger Test"] = {
291495,
},
["Start RTC - Gnome Vault"] = {
291496,
296696,
},
["Death Event Manager"] = {
291497,
},
["Resurrect Sanity Energize"] = {
291498,
291499,
},
["[DNT] Ping Baine"] = {
291503,
291840,
291850,
291862,
291889,
292119,
},
["Ação Extra: Descarga"] = {
291505,
},
["Cosmético - Aura de Fogueira"] = {
291509,
},
["Pérola de Sangue"] = {
291510,
},
["Kill Credit - RTC Finished"] = {
291511,
},
["Garrapétrea"] = {
291513,
},
["Espírito Desobediente"] = {
291515,
},
["Vespa-cometa"] = {
291517,
},
["Defesa da M.A.D.R.E."] = {
291518,
},
["Cancelar Defesa da M.A.D.R.E."] = {
291519,
},
["Red"] = {
291520,
},
["Blue"] = {
291522,
},
["[DNT] Phase Prereq"] = {
291523,
},
["Armadilha de Sucata"] = {
291524,
291552,
291554,
378041,
396650,
},
["Purple"] = {
291525,
},
["Green"] = {
291526,
},
["Yellow"] = {
291527,
},
["Orange"] = {
291528,
},
["Cosmético - Gerar Onda"] = {
291529,
291539,
291612,
},
["Exit"] = {
291531,
},
["Baoh-Xi"] = {
291533,
},
["Remove Aura-Learn Special Recipes - The Beat Goes On (DNT)"] = {
291536,
},
["Caça-ventos Lazúli"] = {
291537,
},
["Ondarraia Liberta"] = {
291538,
},
["Cena do Cliente - Intro - Entrada/Saída"] = {
291541,
},
["Spirit Sky Visual"] = {
291542,
},
["Deixar o Livro"] = {
291543,
},
["Zone Aura - Leave the Book"] = {
291546,
},
["Espírito da Primavera"] = {
291547,
},
["Enxameante Kor'thik"] = {
291548,
},
["Aguilhante Brilhâmbar"] = {
291549,
},
["Add Key (DNT)"] = {
291550,
},
["Cria de Garalon"] = {
291553,
},
["Ruptura da Tempestade"] = {
291558,
},
["Explosão da Armadilha de Sucata"] = {
291559,
396658,
},
["Orgulhíneo Voraz"] = {
291560,
},
["Cosmético - Jogar Flores"] = {
291562,
},
["Evocar Terra Escravizada"] = {
291563,
},
["Traje de Roadtrogg"] = {
291564,
},
["Saltar no Sucateiro"] = {
291569,
},
["Cofre Trancado"] = {
291572,
},
["Estilhaçamento da Tempestade"] = {
291576,
},
["Explosão de Ouro"] = {
291578,
},
["Correntes Makrura"] = {
291581,
},
["Confronting Bwonsamdi"] = {
291583,
},
["Desacorrentado!"] = {
291584,
},
["Pilha de Ouro"] = {
291586,
434613,
434732,
434771,
434772,
434857,
434871,
437365,
437366,
447105,
451886,
452963,
452965,
452966,
452967,
452968,
452969,
452970,
452971,
457256,
457258,
457259,
1216297,
1227528,
1247249,
1282108,
},
["Inert Voodoo Mask Aura"] = {
291587,
},
["Servomecanismos de Hologramificação"] = {
291589,
},
["Hati Renascido"] = {
291590,
292689,
},
["Robô Sucateado"] = {
291591,
},
["Encantar Máscara de Vodu"] = {
291593,
},
["Ping Spirit"] = {
291594,
},
["Excluir Lembrança"] = {
291595,
},
["Núcleo de Força 500S-Cibergênico"] = {
291598,
},
["Client Scene - Dissolve Spell"] = {
291599,
},
["Bateria Externa de Emergência"] = {
291600,
},
["Cosmetic Look Spell"] = {
291605,
},
["Deixar o Reino Espiritual"] = {
291607,
},
["Purificar Lembranças"] = {
291610,
471034,
},
["Client Scene - Blood Bolt 01"] = {
291614,
},
["[DNT] Credit - Report to Nathanos"] = {
291616,
},
["Salão das Tretas do Bizmo"] = {
291617,
},
["[DNT] Credit - Don't Report to Nathanos"] = {
291618,
},
["Reencantamento"] = {
291620,
},
["Filhos do Mar"] = {
291622,
},
["Turba de Enguias"] = {
291623,
291811,
291830,
291831,
},
["Modificado para Velocidade"] = {
291625,
},
["Feixe Ceifador"] = {
291626,
291914,
295904,
295912,
295914,
296331,
1226680,
},
["Prototype Dummy Spell"] = {
291627,
},
["Nem Doeu"] = {
291628,
291843,
},
["Kill Credit to Player Only"] = {
291630,
298975,
326565,
328769,
335529,
335983,
337373,
340504,
342715,
342723,
343077,
344992,
345047,
345220,
345526,
346810,
346814,
346915,
346916,
346919,
346920,
346921,
346922,
346923,
346924,
346925,
346926,
346927,
346928,
346929,
346930,
346931,
348955,
394358,
},
["Cena do Cliente - Intro - Teleportar Jogador para Masmorra do Livro"] = {
291641,
},
["Contribuir com Moeda (100) - Dispositivo de Reivindicação"] = {
291761,
},
["Defesa da Torre"] = {
291768,
},
["Janela de Construção: Dispositivo de Reivindicação Inativo"] = {
291769,
},
["[DNT] Credit - Clue Found"] = {
291779,
},
["Reencantamento de Máscara de Vodu"] = {
291781,
},
["Controlado pela Visão"] = {
291782,
300686,
300689,
},
["Shift Phase Remove"] = {
291787,
292144,
},
["Chave do Cofremático"] = {
291788,
},
["Gramofone de Ferrúgia"] = {
291789,
},
["Fibras de Paletó Preto"] = {
291797,
},
["Espião da Horda"] = {
291798,
},
["Entediado"] = {
291800,
417892,
},
["Cuspe da Área VIP"] = {
291803,
},
["Lorde Winifred Browne"] = {
291804,
},
["Mestre Sombrio Flanegil"] = {
291805,
},
["Garbo Lazarbil"] = {
291806,
},
["Submit"] = {
291808,
},
["Temporizador do Evento"] = {
291810,
304938,
},
["Mecânico (Pode Ser Consertado)"] = {
291834,
},
["Orbe de Plasma"] = {
291835,
291915,
},
["Evocar Orbe de Plasma"] = {
291837,
},
["Escudo Fornecido Orgânico de Nulificação Nanoarcana"] = {
291838,
},
["Recalibrar"] = {
291839,
291845,
291856,
291865,
296243,
302377,
302378,
303521,
363152,
},
["[DNT] Horn"] = {
291841,
},
["[DNT] Event - Spawn Zelling"] = {
291842,
},
["Remover Aprisionamento Mental"] = {
291844,
},
["[DNT] Event - Set Sail"] = {
291846,
},
["Sha Battle Pet AoE Dummy"] = {
291847,
},
["[DNT] Set Sail"] = {
291848,
291849,
},
["Destrancar Grilhões"] = {
291851,
},
["Derrubar a Porta"] = {
291852,
},
["Precisa de Energia"] = {
291853,
},
["Substituição da Bateria"] = {
291854,
},
["Aceitar Resolvendo o mistério"] = {
291857,
},
["[DNT] Create Letter"] = {
291858,
},
["Traçar"] = {
291859,
291929,
291971,
291978,
328706,
},
["[DNT] Holding Letter"] = {
291860,
1285063,
},
["Jogar Mecapetisco"] = {
291863,
},
["Mineração Makrura"] = {
291866,
},
["Mecapetisco"] = {
291869,
},
["Evocar Mestre-faz-tudo Superchispa"] = {
291870,
291871,
298181,
},
["Aglomerado Cúbico"] = {
291872,
},
["Calibrar Propulsor de Voo"] = {
291873,
},
["Evocar Gila Cruzalinha"] = {
291876,
291877,
},
["Rajada Pulsante"] = {
291878,
377353,
},
["Evocar Arqueo-faz-tudólogo"] = {
291882,
291883,
291884,
291885,
291911,
291912,
291932,
291933,
291934,
292630,
},
["Entrar no Cofre Pt3"] = {
291886,
},
["Atirar para a Esquerda"] = {
291887,
},
["[DNT] Create Key"] = {
291888,
},
["[DNT] Carry Derek"] = {
291890,
},
["Destroying"] = {
291891,
},
["Cosmetic: Point Mount Special"] = {
291892,
},
["By the Book - Story Event - Intro Scene Finale 01"] = {
291894,
},
["By the Book - Story Event - Intro Scene Finale 02"] = {
291895,
},
["By the Book - Story Event - Intro Scene Finale 03"] = {
291896,
},
["Drenar Sanidade"] = {
291897,
291898,
295957,
306358,
},
["Kill Credit: Find Dorian's Location"] = {
291899,
},
["[DNT] Kill Credit Delay"] = {
291900,
291901,
},
["[DNT] Rumor Conversation"] = {
291902,
},
["[DNT] Hold Crate"] = {
291903,
322437,
365260,
1216276,
1231826,
1254814,
},
["8.2 Junkyard Dungeon - Lieutenant Bot Comsetics"] = {
291904,
},
["Atirar para a Frente"] = {
291905,
},
["Atirar para a Direita"] = {
291906,
},
["By the Book - Story Event - Locked Door Tried"] = {
291913,
},
["Evocar Bunny Sentinela"] = {
291921,
},
["By the Book - Story Event - Big Room Entered"] = {
291923,
},
["Minério de Azerita"] = {
291924,
},
["Lenha"] = {
291925,
},
["Bênção de Goldrinn"] = {
291927,
},
["Megafulminação"] = {
291928,
291939,
292064,
292264,
292267,
},
["Escondendo-se Atrás da Sucata"] = {
291931,
291937,
291940,
},
["Base da Nuvem de Poeira Telúrica de Ouroboros"] = {
291935,
},
["Base da Nuvem de Poeira Arcana de Ouroboros"] = {
291936,
},
["Reverse General Trigger 9"] = {
291941,
},
["Traceje Aqui"] = {
291942,
},
["Aquela Regenerada"] = {
291944,
1255966,
},
["Abrir o Primeiro Portal"] = {
291945,
},
["Batata Assada"] = {
291947,
},
["Essência do Desespero"] = {
291948,
},
["Descontrole Crescente"] = {
291950,
},
["Dano aos Cubos"] = {
291951,
295497,
296095,
},
["Destruir Cubos"] = {
291952,
296096,
},
["Bomba de Sucata"] = {
291953,
302183,
302195,
302199,
419926,
419929,
419930,
419931,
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
1286942,
},
["Traje de Troapedras"] = {
291956,
},
["Teleporte para Gnomecan (Seguro)"] = {
291957,
},
["Rumblerocks Spinner Outfit"] = {
291958,
},
["Set Sail Credit"] = {
291960,
},
["Impacto de PEM"] = {
291961,
},
["RP Credit"] = {
291962,
291963,
},
["Tecnologia de Furtividade"] = {
291964,
},
["By the Book - Story Event - Viscous Sludges Slain"] = {
291965,
},
["Salto Explosivo"] = {
291967,
291972,
291973,
292020,
292022,
292031,
292035,
306001,
306004,
306010,
},
["Monólogo Irritante"] = {
291974,
},
["Membrana Rica em Oxigênio"] = {
291977,
},
["Selar"] = {
291979,
291980,
291984,
291990,
},
["Transportador Ultrasseguro: Gnomecan"] = {
291981,
291987,
},
["Teleporte para Gnomecan (Planador)"] = {
291983,
},
["Planador de Emergência Ultrasseguro"] = {
291985,
},
["Teleporte para Gnomecan (Topo da Montanha)"] = {
291986,
},
["[DNT] Rope Lead"] = {
291988,
},
["Carregando Caixa de Ferramentas"] = {
291989,
},
["[DNT] Neigh, You Shall Not Touch"] = {
291991,
},
["The Prison of Ink - Dungeon Controller"] = {
291992,
},
["The Prison of Ink - Dungeon Controller - Rune 01 Activated"] = {
291993,
},
["The Prison of Ink - Dungeon Controller - Rune 02 Activated"] = {
291994,
},
["The Prison of Ink - Dungeon Controller - Rune 03 Activated"] = {
291995,
},
["The Prison of Ink - Dungeon Controller - Rune 04 Activated"] = {
291996,
},
["Iniciar Marcador"] = {
291998,
},
["The Prison of Ink - Dungeon Controller - Spawn Red Slimes"] = {
292000,
},
["Traçado Real"] = {
292002,
},
["Fonte d'Água"] = {
292003,
},
["Kill Credit - Wrench Bot"] = {
292004,
292007,
},
["By the Book - Story Event - Skeleton Observed"] = {
292005,
},
["Client Scene - Outro - Setup"] = {
292317,
},
["By the Book - Story Event - Ink Collected Progression"] = {
292006,
},
["By the Book - Story Event - Ink Collected"] = {
292008,
},
["By the Book - Story Event - Final Room Entered"] = {
292009,
},
["Contrato de Sangue: Derramamento de Sangue"] = {
292012,
292013,
},
["Kill Credit: Fog Ward 02"] = {
292014,
},
["Cena do Cliente - Intro - Ocultar Jogador"] = {
292016,
},
["Dissolução de Saída do Fantasma"] = {
292019,
},
["Loucura: Pés de Chumbo"] = {
292021,
306579,
},
["[DNT] Ping Spectator"] = {
292023,
292024,
292036,
292037,
},
["By the Book - Story Event - Food Eaten"] = {
292028,
},
["Elogiar"] = {
292044,
337842,
},
["AOE Kill Credit: Flame Turrets"] = {
292045,
},
["Contribuiu com Torretas Lança-chamas"] = {
292046,
},
["Tradição de Guilnéas"] = {
292047,
313601,
},
["Play 8.1.5 IGC"] = {
292048,
},
["Contribuiu com as Estações de Recarga"] = {
292049,
},
["Contribuiu com as Perfuratrizes"] = {
292050,
},
["AOE Kill Credit: Charging Stations"] = {
292051,
},
["AOE Kill Credit: Drill Rigs"] = {
292052,
},
["Evocar Mascote Técnico Sucateiro"] = {
292053,
},
["Mover para Esquerda"] = {
292057,
346940,
},
["Mover para Direita"] = {
292058,
346938,
},
["Equipamentos de Guerreiro"] = {
292059,
},
["Armadilha Engraxada"] = {
292061,
},
["Phase: Robot Pests"] = {
292062,
},
["Posto Avançado"] = {
292067,
},
["Moinho"] = {
292068,
},
["Fundidor"] = {
292069,
},
["Iniciar Policial Bonzinho"] = {
292071,
},
["Injured Operative Credit"] = {
292073,
},
["Cosmético – Carregar Corpo"] = {
292076,
},
["Grease Trap Ping"] = {
292077,
},
["Controlador do Sucatômato"] = {
292078,
},
["Esquadrinhar"] = {
292080,
292081,
},
["Glóbulo de Graxa"] = {
292085,
},
["Summon Creature 01 (DNT)"] = {
292086,
},
["Center Rune Bunny - Cosmetic 01"] = {
292087,
},
["Summon Creature 02 (DNT)"] = {
292088,
},
["Summon Creature 03 (DNT)"] = {
292089,
},
["Summon Creature 04 (DNT)"] = {
292090,
},
["Center Rune Bunny - Cosmetic 02"] = {
292092,
},
["Center Rune Bunny - Cosmetic 03"] = {
292093,
},
["Center Rune Bunny - Cosmetic 04"] = {
292094,
},
["Choose Your Class (DNT)"] = {
292097,
},
["Cosmético - Canalização Sagrada"] = {
292098,
},
["Unable to Choose (DNT)"] = {
292099,
},
["[DNT] Credit - Device Destroyed"] = {
292101,
},
["Pedra de Regresso do Posto Avançado"] = {
292103,
},
["Canhão do Matador Caçador"] = {
292104,
310444,
},
["Artur Alísio"] = {
292105,
},
["[DNT] See Meeting"] = {
292107,
296247,
},
["Collect Buff"] = {
292108,
},
["[DNT] Ping Spies"] = {
292110,
},
["Teleporte: Thanator"] = {
292112,
},
["Chegando"] = {
292113,
292580,
},
["Baú Brilhante"] = {
292114,
300337,
300344,
300345,
306850,
306851,
306852,
306853,
306854,
},
["Despawn Animkit"] = {
292118,
},
["Sem Esquerda"] = {
292122,
},
["Sem Direita"] = {
292123,
},
["Azerita Detectada"] = {
292124,
},
["Cosmético - Chamas Sagradas"] = {
292129,
},
["Biomassa Radiante"] = {
292138,
295412,
},
["Follow Shaw"] = {
292145,
},
["Clonar Nola"] = {
292147,
},
["Play Scene ZDB"] = {
292153,
},
["Class Bombastic Move (DNT)"] = {
292157,
292160,
292161,
292163,
292165,
292168,
},
["Espinho Tóxico"] = {
292159,
292162,
292167,
298052,
},
["[DNT] Log Stalker Aura"] = {
292170,
292175,
292185,
},
["Turn In Circle Visual"] = {
292177,
354034,
355781,
378100,
408515,
431853,
473554,
1219337,
1257776,
1257779,
},
["Naga Ping"] = {
292184,
},
["Loucura: Mente Avoada"] = {
292186,
},
["Alga Tigrina"] = {
292187,
},
["Ping Tempestion"] = {
292188,
},
["Disfarce de Junkbrat"] = {
292189,
},
["Sludge Boss Cosmetic"] = {
292195,
},
["Class Appearance (DNT)"] = {
292196,
},
["Prende no Lugar"] = {
292198,
},
["Evocar Esquilo Curioso"] = {
292204,
},
["Nuvem Bioluminescente"] = {
292205,
302135,
},
["Laser de Azerita"] = {
292206,
},
["Laser de Azerita: Grau 4"] = {
292207,
},
["Conduta Inadequada"] = {
292208,
292209,
292210,
292211,
},
["[DNT] Carrying Lumber"] = {
292212,
},
["Escort Trigger"] = {
292213,
},
["Não Acorde o Naralex"] = {
292214,
},
["Recrutar Seguidor"] = {
292215,
299495,
300117,
},
["Definir Vida (Aleatória 15%-25%)"] = {
292219,
},
["Pedir Cura"] = {
292220,
},
["[DNT] Dorian Randomizer"] = {
292221,
},
["Fúria da Tormenta"] = {
292225,
388424,
388425,
},
["Hora do Taco"] = {
292228,
},
["[DNT] Complete"] = {
292231,
292233,
292456,
297460,
297461,
418275,
420656,
467524,
1258849,
},
["Antenas Bioelétricas"] = {
292232,
292247,
297932,
305330,
305405,
305406,
},
["Explosão Litorânea"] = {
292234,
},
["Cena do Cliente - Final - Gerar Avatar"] = {
292236,
},
["Pedra do Chefe 1"] = {
292239,
},
["Entomofobia"] = {
292240,
},
["Gerar Cosmético de Avatar"] = {
292241,
},
["Loucura: Truque Óptico"] = {
292244,
},
["Pulso Bioelétrico"] = {
292245,
292246,
},
["Play RTC: Magni Meets MOTHER"] = {
292249,
292250,
292262,
295216,
295217,
},
["Cancelar Inconsciente"] = {
292251,
},
["Power Drain [DNT]"] = {
292252,
296385,
},
["Pronto para Consumo"] = {
292253,
},
["Geração de Sanguinídeo"] = {
292254,
},
["Excedente Sombrio"] = {
292260,
292261,
},
["Atirar Casco de Tartaruga"] = {
292263,
292287,
},
["Reação do Console de Ativação"] = {
292265,
},
["Estágio 0 - Selecionar Água"] = {
292271,
305285,
},
["Estágio 0 - Selecionar Fogo"] = {
292272,
},
["Estágio 0 - Selecionar Terra"] = {
292273,
},
["Frost Bolt - Sound Test - (TEMP)"] = {
292275,
},
["Brush With Death - Trial Canceled"] = {
292276,
},
["Ride Vehicle Hardcoded"] = {
292280,
471444,
},
["Rescue Ping"] = {
292281,
292289,
},
["Estágio 1 - Selecionar Água"] = {
292283,
},
["Estágio 1 - Selecionar Fogo"] = {
292284,
},
["Estágio 1 - Selecionar Terra"] = {
292285,
},
["Estágio 1 - Nenhuma Seleção"] = {
292286,
},
["[DNT] Chatty Arthur 01"] = {
292288,
},
["Protocolo: Noventa e Nove"] = {
292290,
},
["No Melee"] = {
292291,
},
["1% de Dano a Si"] = {
292292,
},
["Enviar Ping a Mylune"] = {
292296,
},
["Estágio 2 - Reiniciar Seleções"] = {
292298,
},
["[DNT] Chatty Arthur Force Cast 01"] = {
292299,
},
["[DNT] Chatty Arthur 02"] = {
292302,
},
["[DNT] Chatty Arthur Force Cast 02"] = {
292303,
},
["[DNT] Chatty Arthur 03"] = {
292304,
},
["[DNT] Chatty Arthur Force Cast 03"] = {
292305,
},
["Olhos das Profundezas"] = {
292307,
305403,
},
["A Test of Quills - Rune 01 Active Cosmetic (DNT)"] = {
292308,
},
["Morte das Profundezas"] = {
292310,
293001,
},
["Tutorial (DNT)"] = {
292311,
292312,
292313,
292383,
292482,
292556,
292562,
296195,
299142,
300260,
303214,
303236,
303237,
303238,
316377,
316454,
316505,
316809,
},
["Evocar Chefe"] = {
292314,
},
["Chefe está Perto"] = {
292315,
},
["Dissolução de Entrada de Sangue"] = {
292316,
324504,
},
["By the Book - Outro - Trigger Roar"] = {
292318,
},
["By the Book - Outro - Avatar Formed"] = {
292319,
},
["Contrato de Sangue: Guarda de Sangue"] = {
292320,
292321,
},
["Contrato de Sangue: Oblívio"] = {
292322,
292323,
},
["Zapeador do Sucateiro Pequeno"] = {
292325,
},
["Scrapper Zap Small Visual"] = {
292326,
},
["A Test of Quills - Miju Trial Cosmetic"] = {
292328,
},
["A Test of Quills - Blood Cosmetic"] = {
292329,
},
["Colocando Receptáculo Drusto"] = {
292338,
},
["Chamar Stanley"] = {
292339,
},
["Nenhum Plano Ainda"] = {
292341,
},
["[DNT] Summon Ulfar"] = {
292346,
},
["[DNT] Maintain Summon"] = {
292347,
292411,
292434,
294871,
324142,
463040,
1300724,
1300725,
},
["Amalgamar"] = {
292351,
305291,
308407,
},
["Supercolisor"] = {
292352,
292353,
292366,
292367,
297944,
},
["[DNT] Completion Visuals"] = {
292354,
292379,
},
["Ativação do Pórtico"] = {
292355,
302470,
},
["[DNT] Credit - Mission Started"] = {
292356,
},
["[DNT] Deplete Energy One-Shot"] = {
292357,
},
["[DNT] Positive Area Trigger"] = {
292358,
},
["Abraço de Akunda"] = {
292359,
292474,
},
["Abraço de Bwonsamdi"] = {
292360,
292380,
},
["Abraço de Pa'kul"] = {
292361,
292463,
},
["Abraço de Gonk"] = {
292362,
},
["Abraço de Kimbul"] = {
292363,
292473,
},
["Abraço de Krag'wa"] = {
292364,
292486,
},
["Trancar Pesadelo"] = {
292365,
},
["Battle Ring Gang Defeated Credit"] = {
292369,
},
["Forçar Lançamento de Repulsão do Derrotado"] = {
292370,
292498,
292505,
},
["Engenhocomática Patenteada do Pascal-R31"] = {
292372,
},
["[DNT] Grant Energy, Summon Critter"] = {
292376,
},
["[DNT] Negative Area Trigger"] = {
292377,
},
["[DNT] Pretty Plant"] = {
292381,
},
["Remover do Cenário"] = {
292382,
306688,
315326,
346586,
},
["[DNT] Credit - Mission Completed"] = {
292390,
},
["[DNT] Upside-Down Web"] = {
292397,
},
["[DNT] Upside-Down Bang"] = {
292398,
},
["[DNT] Upside-Down Turn In"] = {
292399,
},
["[DNT] Upside-Down Incomplete"] = {
292400,
},
["No Cenário"] = {
292401,
401255,
},
["[DNT] Bang Keys"] = {
292403,
},
["Kill Credit: Waygate Activated"] = {
292405,
},
["Ondarraia Ankoana"] = {
292407,
},
["Flor da Rocha"] = {
292408,
},
["Beijo da Serpente"] = {
292409,
},
["Flor do Rei"] = {
292410,
},
["[DNT] Summon Wicker Beast"] = {
292412,
292435,
},
["8.1.5 Brawler's Guild - Boss - Spymaster - Clue Spawn 1. Cast"] = {
292413,
},
["[DNT] Ping Doggo"] = {
292416,
292452,
292453,
292454,
292455,
},
["Aerorraia Azshari"] = {
292419,
},
["[DNT] Area Trigger Aura"] = {
292420,
292430,
312900,
411778,
414049,
416558,
416813,
},
["[DNT] Enter Ping"] = {
292421,
},
["[DNT] Leave Ping"] = {
292422,
},
["Raiz Enlameada"] = {
292423,
},
["Folha do Mar"] = {
292424,
},
["Flor-da-maré"] = {
292425,
},
["[DNT] Start Ping"] = {
292428,
},
["Adicionar ao Cenário"] = {
292429,
1286248,
},
["Anims: Run/Fly/Swim/Walk/Sprint -> Stand"] = {
292432,
},
["Falha no Cenário"] = {
292436,
},
["Encerrar Cenário"] = {
292438,
},
["Kill Credit: Find a Recipe"] = {
292440,
},
["Cheirassangue"] = {
292441,
292442,
},
["Graxa Coberta"] = {
292443,
},
["Jogando Ampola"] = {
292446,
},
["Blue - Base"] = {
292447,
},
["Increment Jaina Flying Ship Stalkers [DNT]"] = {
292448,
},
["Inspiração Íntegra"] = {
292460,
},
["Janela de Construção: Missão da Perfuratriz"] = {
292464,
},
["Chapéu de Feiticeiro"] = {
292466,
},
["[DNT] Boat Stops"] = {
292471,
},
["Janela de Construção: Pista de Corrida"] = {
292476,
},
["Contribuiu com a Pista de Corrida"] = {
292477,
},
["Contribuir com Peças Sobressalentes (25) - Pista de Corrida"] = {
292478,
},
["Contribuir com Bateria (1) - Pista de Corrida"] = {
292479,
},
["Evocar Cão-sucata Energizado"] = {
292480,
294016,
},
["Construction - Gears Visual - Charging Station"] = {
292484,
},
["Kill Credit and Clone Events"] = {
292487,
293975,
},
["AOE Kill Credit: Racetrack Generator"] = {
292488,
},
["Abraço do Loa"] = {
292492,
292751,
292752,
},
["Leap to Target - UNUIUSED"] = {
292500,
},
["Anel de Defesa do Caixote"] = {
292502,
},
["Crate Defense Attacker Ping"] = {
292503,
},
["Santuário do Anel de Defesa do Caixote"] = {
292504,
},
["Fluido de Limpeza"] = {
292507,
},
["Quest Ping [DNT]"] = {
292508,
},
["8.0 Carry Goblin Battery"] = {
292509,
},
["Evocar Fogueteiro-chefe"] = {
292511,
292512,
},
["Mechagon - Weaponbuilder Minigame Tracking Aura"] = {
292513,
},
["Trigger Remove Batteries"] = {
292514,
},
["Trigger Remove Explosives"] = {
292515,
},
["Trigger Remove Cogs and Springs"] = {
292516,
},
["Trigger Remove Volatile Liquid"] = {
292517,
},
["Remove a Stack of Mechagon- Weaponbuilder Minigame Tracking Aura"] = {
292518,
},
["Trigger Cogs and Springs Visual"] = {
292519,
},
["Lançar Molas e Parafusos"] = {
292520,
},
["Trigger Explosives Visual"] = {
292521,
},
["Trigger Batteries Visual"] = {
292522,
},
["Trigger Volatile Liquid Visual"] = {
292523,
},
["Atirar Baterias"] = {
292524,
},
["Lançar Líquido Volátil"] = {
292525,
},
["Weapon Table Visual 1"] = {
292527,
},
["Weapon Table Visual 2"] = {
292528,
},
["Weapon Table Visual 3"] = {
292529,
},
["Mechagon - Weaponbuilder Minigame Skaggit - Comment Aura"] = {
292530,
},
["Need Ingredient C"] = {
292531,
},
["Need Ingredient B"] = {
292532,
},
["Need Ingredient A"] = {
292533,
},
["Need Ingredient D"] = {
292534,
},
["Start Conversation: Zandalari Start Accept"] = {
292535,
},
["Tradição de Gnomeregan"] = {
292536,
296926,
},
["Correspondence Collected Credit"] = {
292537,
292564,
},
["Mount Construction Tracking Quest 1"] = {
292538,
300599,
},
["Alliance Intro (DNT)"] = {
292539,
292798,
292831,
},
["[DNT] Elemental Channel Wind"] = {
292540,
},
["[DNT] Elemental Channel Log Carry"] = {
292541,
},
["Lanterna do Festival do Andarilho"] = {
292544,
},
["[DNT] Carry Metal Bars"] = {
292545,
},
["[DNT] Throw Barrel"] = {
292547,
300991,
},
["[DNT] Picked Anduin's Wrath"] = {
292550,
},
["[DNT] Picked Dawnsailor"] = {
292551,
},
["[DNT] Picked Tiffin's Melody"] = {
292552,
},
["[DNT] Picked The Lionheart"] = {
292553,
},
["Artur Assume Controle"] = {
292559,
292561,
292583,
},
["Aperto Esmagador"] = {
292563,
292565,
292566,
292570,
292571,
292572,
301141,
},
["Um Lamento Trágico"] = {
292574,
},
["Um Outro Ponto de Vista"] = {
292577,
},
["Fogueira Próxima"] = {
292579,
},
["Partículas Energizadas"] = {
292585,
},
["Cosmetic Energized"] = {
292588,
},
["Cosmetic Hologram Energized"] = {
292591,
},
["Energia Roubada"] = {
292597,
292605,
},
["[DNT] Name Ship Convo"] = {
292602,
},
["Ping Tess"] = {
292603,
296498,
296500,
296501,
296505,
},
["Loucura: Afogamento"] = {
292612,
},
["Contribuir com Moeda (20) - Tutorial da Perfuratriz"] = {
292614,
},
["[DNT] Placeholder RTC"] = {
292615,
292616,
298475,
321981,
372733,
},
["On Second Quest Backup"] = {
292617,
},
["Contribuir com Moeda (1) - Tutorial da Perfuratriz"] = {
292618,
},
["Reform FX"] = {
292619,
},
["Perfuratriz Completada"] = {
292620,
},
["Raça Aliada: Kultireno"] = {
292621,
},
["Play RTC: [HIR] Hati's Rebirth Credit"] = {
292622,
},
["Play RTC: [HIR] Hati's Rebirth"] = {
292623,
},
["Evocar Alarian"] = {
292631,
292632,
},
["Enviar Ping a Alarian"] = {
292634,
},
["Projéteis de Raios"] = {
292637,
292638,
},
["Recompor Hati"] = {
292639,
292660,
},
["Transformação do Espírito de Hati"] = {
292642,
},
["Seta Nímbus"] = {
292643,
},
["Forçar Especialização"] = {
292644,
},
["BM Spec Confirmation Dialogue"] = {
292645,
},
["Tempestade Nímbus"] = {
292648,
295157,
295812,
},
["Extração"] = {
292649,
385032,
400315,
400841,
407051,
407054,
412603,
412604,
435110,
1219044,
1219046,
1286789,
},
["Backup de Domar Hati"] = {
292651,
},
["Chuva Nímbus"] = {
292652,
},
["Destroy Items (DNT)"] = {
292656,
},
["Formação"] = {
292661,
359199,
412321,
436997,
},
["Leaky Gunpowder Barrel (DNT)"] = {
292662,
292674,
},
["Formado"] = {
292665,
},
["Loucura: Exposto"] = {
292667,
},
["Entrega Especial da Ricket"] = {
292671,
292672,
293066,
293069,
466453,
467787,
467788,
471522,
471530,
},
["Contribuir com Moeda (75) - Tutorial da Perfuratriz"] = {
292676,
},
["Baqueta das Peles Trovejantes"] = {
292677,
292686,
293076,
},
["Cancel Leaky Gunpowder Barrel (DNT)"] = {
292678,
},
["Cosmético de Teleporte de Delormi 01"] = {
292679,
},
["Cosmético de Teleporte de Delormi - Ponto de Aparecimento"] = {
292680,
},
["Sanidade Perdida"] = {
292681,
420067,
},
["Cosmético de Teleporte de Delormi 02"] = {
292682,
},
["Delormi - Shadowy Ghost Visual 01 (DNT)"] = {
292683,
},
["Delormi - Shadowy Ghost Visual 02 (DNT)"] = {
292684,
},
["Delormi - Shadowy Ghost Visual 03 (DNT)"] = {
292685,
},
["Delormi - Shadowy Ghost Visual 04 (DNT)"] = {
292687,
},
["Missão de Avanço"] = {
292688,
},
["Campo de Nulificação"] = {
292693,
292695,
292719,
303141,
303848,
303850,
304374,
1256010,
1269640,
},
["Evocar Microrrobô Escudeiro"] = {
292694,
292697,
},
["Summon Microbot Shielder - Aura - Cancel"] = {
292696,
},
["Lâmina da Fúria"] = {
292705,
},
["Blue - V1"] = {
292706,
},
["Blue - V2"] = {
292707,
},
["Blue - V3"] = {
292708,
},
["Two Handed Mace Abilities (DNT)"] = {
292709,
},
["Barragem de Energia"] = {
292713,
368076,
368077,
368243,
},
["Investigação Druídica"] = {
292715,
292940,
},
["Amarelo - Básico"] = {
292723,
},
["Amarelo - V1"] = {
292724,
},
["Amarelo - V2"] = {
292725,
},
["Amarelo - V3"] = {
292726,
},
["Vermelho - Básico"] = {
292727,
},
["Vermelho - V1"] = {
292728,
},
["Vermelho - V2"] = {
292729,
},
["Vermelho - V3"] = {
292730,
},
["Essência do Trovão Titânico"] = {
292731,
},
["Evocar Essência de Hati"] = {
292732,
292762,
292787,
292789,
292791,
292793,
},
["Delormi Right Herself (DNT)"] = {
292735,
},
["[DNT] Brewing Storm"] = {
292737,
292738,
292739,
},
["M.O.D.O.D.I.F.Í.C.I.L."] = {
292741,
292744,
292745,
292746,
292747,
292750,
292781,
292782,
292783,
292784,
292805,
292806,
296468,
296469,
297139,
297140,
},
["Maintained Summon Guardian - Delormi (DNT)"] = {
292743,
},
["Summon Guardian - Delormi (DNT)"] = {
292749,
},
["Receber Maça de Duas Mãos"] = {
292753,
},
["Dispensar Hati"] = {
292754,
},
["Receber Rifle de Caça"] = {
292755,
},
["Masmorra de Batalha de Mascotes: Stratholme"] = {
292759,
302082,
},
["Essência da Vigília Aquilina"] = {
292761,
},
["Retornando"] = {
292764,
},
["Delormi Close Portal (DNT)"] = {
292765,
},
["A Stitch in Time - Delormi Mend Rift (DNT)"] = {
292766,
},
["A trama do tempo - Linha Sincrônica de Delormi"] = {
292767,
},
["Create Delormi's Thread - (DNT)"] = {
292768,
},
["A Stitch in Time - Delormi's Synchronous Thread - Effect (DNT)"] = {
292770,
},
["Essência do Trovão do Elekk"] = {
292786,
},
["Essência do Canhão Tuscotiro"] = {
292788,
},
["Essência da Mordida da Serpente"] = {
292790,
},
["Essência do Sacrifício de Hati"] = {
292792,
},
["Espremer"] = {
292794,
},
["Despertar os Caranguejos"] = {
292795,
},
["Delormi Cast Teleport Spell (DNT)"] = {
292796,
},
["Teleporte para as Cavernas do Tempo - Cosmético"] = {
292797,
},
["Tutorial de Movimento - Atraso"] = {
292799,
},
["TUTORIAL (DNT)"] = {
292802,
292803,
299429,
},
["Ocultar Outros Jogadores"] = {
292804,
},
["Cancel Skull Aura"] = {
292807,
},
["O Mecagerador"] = {
292808,
},
["Reiniciar o Temporizador"] = {
292809,
},
["Migração dos Caranguejos"] = {
292811,
},
["Limpar Migração"] = {
292812,
},
["Sarah's Test 9.0 Missile"] = {
292813,
},
["Delormi - Cosmetic Aura (DNT)"] = {
292814,
},
["Voo com Peninha"] = {
292819,
292827,
},
["Time Rift Cast - Beam"] = {
292820,
},
["Embaralhar Mente"] = {
292826,
1216901,
},
["Infusão de Sombras"] = {
292828,
},
["[DNT] Failsafe Rowboat"] = {
292830,
},
["[DNT] Rowboat Failsafe"] = {
292832,
292833,
},
["Efeito do Portal: Fim do Destino"] = {
292834,
},
["Teleporte: Andar A"] = {
292835,
298271,
},
["Teleporte: Andar B"] = {
292836,
},
["Teleporte: Andar C"] = {
292837,
},
["Teleporte: Andar D"] = {
292838,
},
["Teleporte: Andar E"] = {
292839,
},
["Teleporte: Andar F"] = {
292840,
},
["Teleporte: Chefe do Andar A"] = {
292842,
},
["Teleporte: Chefe do Andar B"] = {
292843,
},
["[DNT] Ship Blessing"] = {
292845,
},
["Seam Stress - Delormi Freed (DNT)"] = {
292851,
},
["Socorro!"] = {
292853,
292854,
434379,
434386,
},
["Reprogramming Complete Credit"] = {
292855,
},
["Reprogramming Step Credit"] = {
292856,
},
["Estresse no tecido - Ativar fenda do portal"] = {
292861,
},
["Estresse no tecido - Abandonar Feitiço"] = {
292862,
},
["[DNT] Phasing Dummy Aura"] = {
292864,
},
["Evocar Neri"] = {
292865,
301804,
301805,
},
["Cronoproteção"] = {
292868,
409676,
409678,
},
["Home Sweet Home Ping"] = {
292869,
},
["Transformação Infinita"] = {
292871,
},
["Neri Ping"] = {
292872,
},
["Ataque Viscoso"] = {
292873,
},
["Localizar Alvo do Visco"] = {
292874,
},
["Visco Passivo"] = {
292876,
},
["Evocar Lesma Azul"] = {
292877,
},
["Return to Main"] = {
292879,
},
["Debugging Complete"] = {
292881,
},
["Depuração do Peninha"] = {
292882,
},
["Mordida do Tubarão Baleia"] = {
292883,
},
["Equipar"] = {
292885,
},
["Aguardando Entrada"] = {
292886,
},
["Evocar Visco Faminto"] = {
292887,
},
["Puxando Cabo Delta"] = {
292905,
},
["N-RG1A-100"] = {
292906,
},
["Estilhaço de Gelo Corrompido"] = {
292907,
},
["Toque Gélido do Caos"] = {
292908,
},
["Sistema Sobrecarregado!"] = {
292915,
474437,
},
["Erro 37"] = {
292916,
},
["Aperte Qualquer Tecla"] = {
292917,
294076,
},
["Conectar Cabo Delta"] = {
292918,
},
["Limpar Cache"] = {
292919,
},
["Reiniciar Sistema"] = {
292920,
},
["Tormento Eterno"] = {
292926,
295777,
318449,
318450,
318451,
318464,
350075,
355790,
358962,
},
["Cosmetic Spirit Hold"] = {
292928,
},
["[DNT] Teleport: Stranglethorn Vale"] = {
292929,
},
["[DNT] Teleport: Un'goro"] = {
292933,
},
["[DNT] Kill Credit: Follow the Spirit"] = {
292934,
},
["Delormi - Teleport Player Home (DNT)"] = {
292936,
},
["Solo de Sombra Gélida"] = {
292939,
},
["Cosmetic Spirit Hold - Giant"] = {
292941,
},
["Linha Sincrônica"] = {
292946,
},
["Receita: Linha Sincrônica"] = {
292948,
},
["Cosmetic - Channel Arcane"] = {
292949,
397427,
},
["Chris Test Repair"] = {
292951,
},
["[DNT] Teleport: Val'sharah"] = {
292953,
},
["Ilusão de Coelho"] = {
292954,
},
["[DNT] Teleport: Zuldazar"] = {
292955,
},
["Ilusão de Fogos de Artifício"] = {
292956,
},
["Kill Credit - Drum of the Maelstrom"] = {
292959,
},
["Água Eletrificada"] = {
292964,
303471,
362970,
398760,
1215071,
1215089,
1215124,
1215137,
},
["[DNT] Flag Tracking Quest"] = {
292967,
302859,
302863,
308236,
327078,
327079,
344139,
344141,
348442,
362556,
367037,
386172,
387546,
387958,
390535,
390536,
390538,
390539,
390544,
390545,
390547,
390549,
390551,
390553,
390595,
390598,
390600,
390601,
390603,
390604,
390605,
390606,
390607,
390608,
399693,
406027,
412509,
418513,
427188,
427305,
427317,
427463,
427466,
427482,
427483,
427650,
431630,
432323,
432825,
432827,
434965,
434966,
434967,
434968,
442539,
442800,
442906,
442910,
443731,
443748,
443749,
443751,
443752,
443753,
443754,
448395,
448396,
448397,
474659,
474662,
1218009,
1221192,
1240887,
1276764,
1278247,
1278248,
1282580,
1285939,
1285940,
1285941,
1285942,
1289835,
1289836,
1289837,
1289838,
1289839,
1289840,
1289841,
1289842,
1289843,
1289844,
1289845,
1289846,
1291675,
1302382,
1302383,
1306397,
1306398,
1306399,
1306400,
1306401,
1306402,
1306403,
1306404,
1306405,
1306406,
1306407,
1306408,
},
["Re-Energized OLD DELETE"] = {
292969,
},
["Água Fervente"] = {
292970,
},
["Manifestação Atroz - Emergir"] = {
292973,
},
["Hysteria Exclusion Aura"] = {
292976,
},
["Fluxo da Sala"] = {
292978,
},
["Discípulo de N'Zoth"] = {
292981,
292982,
307234,
307235,
},
["[DNT] Feed Direhorn"] = {
292983,
292988,
295503,
295598,
},
["Táxi do Peninha"] = {
292984,
},
["[DNT] Add 250 Rep"] = {
292986,
},
["[DNT] Add 500 Rep"] = {
292987,
},
["Criar Raças Primordiais"] = {
292989,
},
["[DNT] Intro Complete"] = {
292992,
},
["Criar Códice de Dungard"] = {
292995,
},
["Erupção Enlouquecedora"] = {
292996,
294957,
294963,
295076,
295079,
295414,
295416,
302145,
316307,
316308,
},
["Chamar Neri"] = {
292997,
292998,
292999,
295268,
295269,
305307,
306847,
},
["Level 1 Aura"] = {
293002,
293533,
},
["Level 2 Aura"] = {
293003,
293538,
},
["Level 3 Aura"] = {
293004,
293539,
},
["Level 4 Aura"] = {
293005,
293540,
},
["Level 5 Aura"] = {
293006,
293541,
},
["Nariz no Chão"] = {
293009,
},
["Tap List: Force Cast Aura"] = {
293010,
351514,
352905,
},
["I Can Drain This Scraphound [DNT]"] = {
293011,
},
["Portal: Embaixada de Ventobravo"] = {
293013,
1242136,
},
["Baú da Armaria"] = {
293018,
},
["Presente Imorredouro de Azeroth"] = {
293019,
294650,
294653,
294655,
294951,
295872,
298080,
298081,
298278,
298279,
298280,
},
["Essência do Coração Flamejante"] = {
293020,
},
["Chamar Vim"] = {
293021,
293213,
293243,
},
["Chamar Xablau"] = {
293022,
293212,
293234,
},
["Escolher um Amigo"] = {
293023,
},
["Resistência de Obleron"] = {
293025,
298370,
298383,
303846,
308205,
347943,
352100,
},
["Resistência de Obleron x2"] = {
293026,
},
["Resistência de Obleron x3"] = {
293027,
},
["Proteção Irredutível"] = {
293030,
296003,
296004,
296031,
296032,
299538,
299539,
299540,
299541,
299544,
310422,
310426,
},
["Pulso Supressor"] = {
293031,
296203,
300009,
300010,
},
["Invocação da Mãe da Vida"] = {
293032,
296213,
296214,
296220,
296221,
299510,
299511,
299512,
299513,
299520,
299521,
299943,
299944,
},
["Julgamento de Gnomecan"] = {
293033,
301013,
301014,
301017,
301018,
301019,
301057,
301074,
},
["Puxão do Visco"] = {
293034,
293497,
},
["Comer Alvo"] = {
293035,
},
["Sifão de Essência"] = {
293037,
},
["N-RG1A-100 - Bobina de Tesla"] = {
293038,
},
["Lesma Consumida"] = {
293040,
},
["Dragon Flying (DNT)"] = {
293043,
},
["Vara Quebrada"] = {
293045,
},
["Shrines - Fixed Cosmetic Transition"] = {
293046,
},
["[DNT] Hatchling Growth Bar"] = {
293047,
},
["Dar os Pelegos ao Jogador"] = {
293049,
},
["Esquilo Aterrorizado"] = {
293051,
},
["Esporão Afiado"] = {
293053,
374619,
},
["Algoritmo de Detecção"] = {
293056,
294313,
},
["[DNT] Kill Credit: Play"] = {
293059,
},
["Swap Auras on Corpse"] = {
293060,
352912,
},
["Impacto de Energia"] = {
293062,
360644,
385959,
448219,
1224809,
1242273,
},
["Muros Desmoronantes"] = {
293063,
293064,
293065,
},
["Receita: Baqueta das Peles Trovejantes"] = {
293067,
},
["Bateria Carregada"] = {
293070,
},
["Marca de Pata Suspeita"] = {
293071,
368125,
},
["PNJs Úteis"] = {
293077,
},
["SCRI!"] = {
293078,
},
["[DNT] Create Fruit"] = {
293079,
},
["[DNT] Kill Credit: Treat"] = {
293080,
},
["[DNT] AICast Pet"] = {
293082,
},
["Montar Grifo"] = {
293087,
293092,
},
["Montar Aviash"] = {
293096,
},
["Entrando na Corrida"] = {
293103,
293324,
293374,
293375,
293376,
293377,
293378,
293379,
},
["End"] = {
293109,
},
["Mais Veículos"] = {
293114,
293182,
293183,
293185,
},
["Build-a-pet - Summon unit 1"] = {
293120,
},
["Racetrack: Console 1 - Ride Aura"] = {
293122,
},
["Racetrack: Console 1 - Reverse Cast Ride Aura"] = {
293124,
},
["Tambor do Poder Primevo"] = {
293135,
},
["Sub-rotina: Overclock"] = {
293136,
},
["Overclock"] = {
293142,
},
["Tonque, o Terrível"] = {
293150,
},
["Remove Aura-Learn Special Recipes - Make Some Noise (DNT)"] = {
293161,
},
["Racetrack: Summoned Vehicle - Reverse Cast Ride Aura"] = {
293162,
},
["Racetrack: Vehicle - Ride Aura"] = {
293163,
},
["Aspirador de Manjubinha"] = {
293171,
293172,
293178,
293303,
293547,
293556,
293773,
},
["Remove os Aprimoramentos da Armaria"] = {
293188,
},
["Start Tracing"] = {
293224,
},
["Raio Ocular 2.0"] = {
293227,
293230,
293335,
293371,
},
["Exit Vehicle (Ping Summons)"] = {
293228,
},
["Sair do Veículo (Console 1 - Teleporte)"] = {
293235,
},
["Sair do Veículo (Console 1 - Limpar Estado do Mundo)"] = {
293236,
},
["Evocar Tanque de Manjubinhas"] = {
293249,
},
["Uma Tartaruga Chegou à Água"] = {
293252,
},
["Duto de Separação de Manjubinhas"] = {
293260,
},
["Reflexo do Jogador (Console 1)"] = {
293265,
343957,
},
["Seleção de Veículo em Andamento"] = {
293318,
},
["Reflexo do Jogador (Console 2)"] = {
293327,
},
["Reflexo do Jogador (Console 3)"] = {
293328,
},
["Reflexo do Jogador (Console 4)"] = {
293329,
},
["Reflexo do Jogador (Console 5)"] = {
293330,
},
["Reflexo do Jogador (Console 6)"] = {
293333,
},
["Reflexo do Jogador (Console 7)"] = {
293334,
},
["Reflexo do Jogador (Console 8)"] = {
293336,
},
["Racetrack: Console 2 - Ride Aura"] = {
293337,
},
["Racetrack: Console 3 - Ride Aura"] = {
293338,
},
["Racetrack: Console 4 - Ride Aura"] = {
293340,
},
["Racetrack: Console 5 - Ride Aura"] = {
293341,
},
["Racetrack: Console 6 - Ride Aura"] = {
293342,
},
["Racetrack: Console 7 - Ride Aura"] = {
293343,
},
["Racetrack: Console 8 - Ride Aura"] = {
293344,
},
["Racetrack: Console 2 - Reverse Cast Ride Aura"] = {
293345,
},
["Racetrack: Console 3 - Reverse Cast Ride Aura"] = {
293346,
},
["Racetrack: Console 4 - Reverse Cast Ride Aura"] = {
293347,
},
["Racetrack: Console 5 - Reverse Cast Ride Aura"] = {
293348,
},
["Racetrack: Console 6 - Reverse Cast Ride Aura"] = {
293349,
},
["Racetrack: Console 7 - Reverse Cast Ride Aura"] = {
293350,
},
["Racetrack: Console 8 - Reverse Cast Ride Aura"] = {
293351,
},
["Sair do Veículo (Console 2 - Teleporte)"] = {
293353,
},
["Sair do Veículo (Console 3 - Teleporte)"] = {
293355,
},
["Sair do Veículo (Console 4 - Teleporte)"] = {
293356,
},
["Sair do Veículo (Console 5 - Teleporte)"] = {
293357,
},
["Sair do Veículo (Console 6 - Teleporte)"] = {
293358,
},
["Sair do Veículo (Console 7 - Teleporte)"] = {
293359,
},
["Sair do Veículo (Console 8 - Teleporte)"] = {
293360,
},
["Sair do Veículo (Console 2 - Limpar Estado do Mundo)"] = {
293363,
},
["Sair do Veículo (Console 3 - Limpar Estado do Mundo)"] = {
293364,
},
["Sair do Veículo (Console 4 - Limpar Estado do Mundo)"] = {
293365,
},
["Sair do Veículo (Console 5 - Limpar Estado do Mundo)"] = {
293367,
},
["Sair do Veículo (Console 6 - Limpar Estado do Mundo)"] = {
293368,
},
["Sair do Veículo (Console 7 - Limpar Estado do Mundo)"] = {
293369,
},
["Sair do Veículo (Console 8 - Limpar Estado do Mundo)"] = {
293370,
},
["Encerrar Corrida (Estado do Mundo)"] = {
293388,
},
["Isca da Profundidade Copiosa"] = {
293394,
},
["Hipnose Prismática"] = {
293404,
},
["Nível 1"] = {
293406,
},
["Nível 2"] = {
293407,
},
["Nível 3"] = {
293408,
},
["Nível 4"] = {
293409,
},
["Nível 5"] = {
293410,
},
["Cancel Level Selection Auras"] = {
293411,
},
["Bobina de Tesla 1 Azul - Área"] = {
293415,
},
["Carga 1"] = {
293417,
},
["Uma Trilha Selvagem Através do Tempo: Iniciar Missão com Remoção da Aura"] = {
293440,
},
["Essência Oceânica"] = {
293455,
293459,
293464,
293465,
293468,
293475,
293478,
293488,
293489,
},
["Bobina de Tesla 2 - Área"] = {
293457,
},
["Carga 2"] = {
293460,
},
["Bobina de Tesla 3 - Área"] = {
293466,
},
["Carga 3"] = {
293471,
},
["Bobina de Tesla 4 - Área"] = {
293476,
},
["Racetrack: Finish (Area Trigger)"] = {
293481,
},
["Impulso Vil com Propulsão por Foguete"] = {
293482,
293595,
},
["Pista de Corrida: Concluir (Verificar Resultados)"] = {
293484,
},
["Atordoado!"] = {
293485,
316298,
316326,
},
["Pista de Corrida: Chegada (Posição 1)"] = {
293486,
},
["Impacto Ciclotrônico"] = {
293491,
},
["Fanatismo Neonato"] = {
293503,
},
["Nível 6"] = {
293508,
},
["Fedor de Peixe"] = {
293511,
},
["Desmaterializador Harmônico"] = {
293512,
306393,
312058,
},
["Pista de Corrida: Chegada (Posição 2)"] = {
293515,
},
["Pista de Corrida: Chegada (Posição 3)"] = {
293518,
},
["Pista de Corrida: Chegada (Posição 4)"] = {
293520,
},
["Pista de Corrida: Chegada (Posição 5)"] = {
293521,
},
["Pista de Corrida: Chegada (Posição 6)"] = {
293522,
},
["Pista de Corrida: Chegada (Posição 7)"] = {
293523,
},
["Pista de Corrida: Chegada (Posição 8)"] = {
293524,
},
["Rubi Estilhaçado"] = {
293527,
},
["Velocidade do Gato"] = {
293529,
},
["Desaparecer Todos os Veículos da Pista de Corrida"] = {
293530,
},
["Friend Aura"] = {
293532,
},
["Tubo de Sucção Capturável"] = {
293537,
},
["Recarga da Rota do Racha"] = {
293548,
},
["Jovem Tortollano - Olá"] = {
293552,
},
["Ofensiva de Tonque"] = {
293574,
},
["Rastro de Fogo"] = {
293594,
393537,
393539,
393546,
393548,
393567,
393577,
393578,
393581,
},
["Comunhão com Eluna"] = {
293603,
},
["Fagulha do Titã"] = {
293613,
},
["Essência da Raiva"] = {
293614,
293615,
},
["Oxigenação Automática"] = {
293620,
},
["Colocando Isca"] = {
293637,
1221334,
1228291,
},
["Pedra de Transporte de Silas"] = {
293642,
},
["Ressonância Instável"] = {
293653,
293665,
},
["Agitando a Água"] = {
293656,
},
["Ressonância Instável: Tempestade"] = {
293661,
},
["Ressonância Instável: Oceano"] = {
293662,
},
["Ressonância Instável: Caos"] = {
293663,
},
["Autonomia Neural"] = {
293664,
},
["Centelha Cerceante"] = {
293666,
293830,
293835,
293839,
293841,
},
["Desaparecimento do Óculus"] = {
293668,
},
["Explosão da Base Destruidora"] = {
293669,
},
["Lâmina Encadeada"] = {
293670,
},
["Óculos de Peixes Secretos"] = {
293671,
293698,
293713,
293715,
293719,
293740,
293768,
293769,
293770,
293772,
303719,
303728,
},
["Teleporte para Atal'Gral"] = {
293674,
},
["Teleporte para Assentamento dos Náufragos"] = {
293675,
},
["Teleporte para Xibala - Aliança"] = {
293676,
},
["Teleporte para Posto Mercado do Peso"] = {
293679,
},
["Glaives Motossérricas"] = {
293680,
},
["Teleporte para Trilha de Rosarães"] = {
293681,
},
["Teleporte para Jardim dos Loas"] = {
293682,
},
["Teleporte para Ilha dos Caninos"] = {
293684,
},
["Teleporte para Templo do Profeta"] = {
293686,
},
["Teleporte para Grande Selo"] = {
293687,
},
["Teleporte para Mugambala"] = {
293688,
},
["Teleporte para Kraal de Feras de Guerra"] = {
293689,
},
["Teleporte para Xibala - Horda"] = {
293690,
},
["Teleporte para Zeb'ahari"] = {
293693,
},
["Play Movie"] = {
293695,
342162,
382634,
382711,
382714,
382715,
},
["Embainhar Glaives Motossérricas"] = {
293706,
},
["Remove Gem Test"] = {
293707,
},
["Enxeridos Irremediáveis"] = {
293711,
},
["Grande Passada"] = {
293712,
},
["Agarrar Peixe"] = {
293714,
293771,
300924,
},
["Gerador Interno"] = {
293717,
293718,
},
["Atrapalhado"] = {
293721,
},
["Tunar"] = {
293728,
293729,
301714,
},
["Rastreador de Alimentação do Gelecófago"] = {
293775,
},
["Anodized Coilbearer Visual"] = {
293782,
304275,
},
["Ping for Collection"] = {
293783,
},
["[DNT] Turn Statue"] = {
293786,
},
["Modificador de Escala -15%"] = {
293787,
},
["Som da Montanha-russa - Lento"] = {
293788,
},
["Som da Montanha-russa - Médio [NÃO CANCELA]"] = {
293789,
},
["Som da Montanha-russa - Rápido"] = {
293790,
},
["Som da Montanha-russa - Muito Rápido"] = {
293791,
},
["Som da Montanha-russa - Subindo"] = {
293792,
},
["Som da Montanha-russa - Freio Único"] = {
293793,
},
["Som da Montanha-russa - Início Único"] = {
293794,
},
["Ampola da Cura Contínua de Silas"] = {
293795,
},
["Som da Montanha-russa - Limpar Tudo"] = {
293797,
},
["Teleporte para Forte da Vitória"] = {
293799,
},
["Teleporte para Guarda de Camporrubro"] = {
293800,
},
["Glifo da Inteligência de Dalaran"] = {
293801,
},
["Teleporte para Ruínas de Zul'jan"] = {
293802,
},
["Teleporte para Ruínas de Zo'bal"] = {
293803,
},
["Teleporte para Bosque da Solidão"] = {
293804,
},
["Cancel Theramore Time Travelling [DNT]"] = {
293806,
},
["Assistir à Destruição de Theramore"] = {
293807,
398925,
},
["Estouro de Essência"] = {
293808,
293923,
359565,
359618,
361519,
369297,
369299,
392268,
396187,
417402,
430835,
},
["Teleporte para Gruta Lenha Morta"] = {
293811,
},
["Teleporte para Santuário dos Devotos"] = {
293812,
},
["Teleporte para Posto Avançado da Areia Calcinada"] = {
293813,
},
["Teleporte para Porto Rachapedra"] = {
293815,
},
["Teleporte para Sacrário de Vorrik"] = {
293816,
},
["Teleporte para Refúgio Tortaka"] = {
293817,
},
["Teleporte para Esconderijo Vulpera"] = {
293818,
},
["Relocado"] = {
293819,
304387,
},
["Teleporte para Templo de Akunda"] = {
293820,
},
["Teleportar para Porto Qualquer"] = {
293821,
},
["Som da Montanha-russa - Descida Íngreme Único"] = {
293823,
},
["Gnomebot Coil Visual"] = {
293824,
},
["Overengineered Coilbot Visual"] = {
293825,
},
["Cancel Viewing Destruction [DNT]"] = {
293826,
398926,
},
["Gigapancada"] = {
293827,
},
["Gelecófago 1 Alimentado"] = {
293828,
},
["Toa Spell Ping"] = {
293829,
},
["Double Vision Aura"] = {
293831,
294990,
294991,
},
["Lightning Orb Visual"] = {
293832,
},
["Arco de Proteção"] = {
293833,
},
["Lócus da Tempestade"] = {
293834,
293855,
},
["Lócus do Oceano"] = {
293836,
293857,
},
["Lócus do Caos"] = {
293837,
293860,
},
["Teleporte para Posto Torquetrena"] = {
293842,
},
["Teleporte para Angra do Pesca-muçum"] = {
293843,
},
["Teleporte para Posto de Velozvento"] = {
293844,
},
["Teleporte para Praia da Lenha"] = {
293845,
},
["Teleporte para Cadafalso"] = {
293846,
},
["Teleporte para Acampamento do Mercador"] = {
293847,
},
["Teleporte para Refúgio Outonal"] = {
293848,
},
["Teleporte para Brado de Arom"] = {
293849,
},
["Teleporte para Mata do Falcão"] = {
293850,
},
["Roller Coaster Sound - Dummy"] = {
293851,
},
["Ativar Esquilo Antipessoal"] = {
293854,
},
["Teleporte para Alto do Vigia"] = {
293856,
},
["Esquilo Antipessoal"] = {
293861,
},
["Escalonar!"] = {
293862,
},
["Leaving Spell Ping"] = {
293863,
},
["Comunhão com a Mãe Terra"] = {
293864,
},
["Base Destruidora"] = {
293867,
},
["Evocar Aprimorador de Microrrobô"] = {
293868,
293869,
},
["Teleporte para Porto da Ponte"] = {
293870,
},
["Summon Microbot Enhancer - Aura - Cancel"] = {
293871,
},
["Teleporte para Pontal do Náufrago"] = {
293872,
},
["Teleporte para Tenervau"] = {
293873,
},
["Campo Aprimorador"] = {
293874,
293886,
},
["Teleporte para Rancho Kennings"] = {
293875,
},
["Teleporte para Herdade dos Lancastre"] = {
293876,
},
["Teleporte para Posto do Rompe-onda"] = {
293877,
},
["Teleporte para Porto do Saque"] = {
293878,
},
["Teleporte para Vigília Punhopétreo"] = {
293879,
},
["Teleporte para Posto Avançado Madeira Serrada"] = {
293880,
},
["Teleporte para Entreposto do Vento Mercante"] = {
293881,
},
["Teleporte para Colina da Vigília"] = {
293882,
},
["Teleporte para Geleira Minguante"] = {
293883,
},
["Teleporte para Covil do Lobo"] = {
293885,
},
["Pronto para Correr"] = {
293893,
},
["Arremesso de Escudo"] = {
293894,
},
["Som da Montanha-russa - Descida"] = {
293897,
},
["Slime Cosmetic"] = {
293898,
},
["Limpar Brilho do Contorno"] = {
293901,
},
["Herdar Espada e Escudo"] = {
293902,
},
["Sword and Shield Abilities (DNT)"] = {
293903,
},
["Teleporte para Posto Pedratusco"] = {
293904,
},
["Teleporte para Pasto Crista da Colina"] = {
293905,
},
["Teleporte para Mirante Malhoférreo"] = {
293906,
},
["Teleporte para Caverna da Bonança"] = {
293907,
},
["Teleporte para Guarnição Presa de Guerra"] = {
293908,
},
["Teleporte para Clareira Tuscorrível"] = {
293909,
},
["Teleporte para Vista dos Peregrinos"] = {
293910,
},
["Teleporte para Forte Daelin"] = {
293912,
},
["Teleporte para Vila Pedra do Moinho"] = {
293913,
293918,
},
["Teleporte para Água Morta"] = {
293914,
},
["Teleporte para Brennadam"] = {
293915,
},
["Teleporte para Hidromelaria Mildião"] = {
293916,
},
["Teleporte para Cruzamaré"] = {
293917,
},
["Vazamento de Energia"] = {
293921,
1219227,
1228079,
},
["O Rei da Sucata"] = {
293922,
},
["[DNT] Auto-Complete"] = {
293927,
},
["Inanis Spell Ping"] = {
293942,
},
["Kul Tiraz: Pular Introdução"] = {
293943,
},
["Poção de Prosperidade de Silas"] = {
293945,
293946,
},
["Na Armaria"] = {
293950,
},
["Açoite Caótico"] = {
293954,
350159,
451435,
},
["Enraizamento Sombrio"] = {
293955,
},
["Pedra da Gorja"] = {
293956,
294113,
294114,
},
["Vitalidade Aumentada"] = {
293958,
},
["Drenar Vitalidade"] = {
293960,
293961,
293962,
293963,
293964,
293966,
294008,
294010,
1256883,
1256887,
},
["Evocar Sucatinho Energizado"] = {
293972,
},
["Garrosh: Evocar Veículo"] = {
293973,
},
["Base Choice (DNT)"] = {
293974,
},
["Evento de Espírito - Gazela"] = {
293976,
},
["Evento de Espírito - Pinote"] = {
293977,
},
["Evento de Espírito - Rapineiro"] = {
293983,
},
["Evento de Espírito - Kodo"] = {
293984,
},
["Herdar Magia Arcana"] = {
293987,
},
["Arcane Abilities (DNT)"] = {
293989,
},
["Rifle Abilities (DNT)"] = {
293993,
},
["Foguete Altamente Explosivo"] = {
293996,
303157,
},
["Caixa de Música do Perscrutador"] = {
294001,
},
["Criação de Tambores"] = {
294002,
},
["Canção do Perscrutador"] = {
294003,
296057,
},
["Partida Tranquila"] = {
294004,
},
["Máscara de Gás de Trogg"] = {
294006,
},
["Lançar Foguetes Altamente Explosivos"] = {
294015,
},
["Vitalidade Desestabilizada"] = {
294017,
},
["Capacete de Trogg 1"] = {
294019,
300624,
},
["Evocar Pestômato Energizado (Menos)"] = {
294021,
},
["Evocar Sucatinho Energizado (Menos)"] = {
294023,
},
["Evocar Microrrobô Energizado (Menos)"] = {
294024,
},
["Bafo de Óleo"] = {
294026,
},
["Definir Pontos de Vida (Aleatório entre 75% e 100%)"] = {
294030,
},
["Cabeça de Centelhas"] = {
294033,
},
["Nervoso!"] = {
294036,
472335,
},
["Dracolisco Real"] = {
294038,
},
["Santola Costestala"] = {
294039,
},
["Teleporte para Covil de Neltharion (Cenário CdA)"] = {
294040,
295056,
295069,
},
["Remover Espada e Escudo"] = {
294045,
},
["Reset Player (DNT)"] = {
294046,
},
["Evocar Guardião: Chifre de Ébano"] = {
294048,
},
["Cosmetic - Stunned Breakable"] = {
294049,
},
["Cosmetic - Stunned Breakable (Lower Visual)"] = {
294050,
},
["Tonquexplosão"] = {
294051,
},
["Robô Morto"] = {
294054,
},
["Teleportar Para Fora da Estrada Onírica Esmeralda"] = {
294057,
},
["Foguetes Altamente Explosivos"] = {
294058,
294098,
304319,
396183,
466314,
473436,
473438,
473440,
},
["Evocar Cão-sucata Energizado (Menos)"] = {
294059,
},
["Sussurros de N'Zoth"] = {
294060,
300734,
300736,
321426,
},
["Bicada Voadora"] = {
294061,
294064,
294073,
},
["Evocar Sucatinho Energizado (Elite - Cabeça de Centelhas)"] = {
294062,
},
["Enchants - Weapon - Bow - LIA"] = {
294066,
},
["Carrot Daggers Visual Aura"] = {
294067,
},
["Bafo de Cenoura Nóxia"] = {
294070,
},
["Herdar Corpo a Corpo Mágico"] = {
294074,
},
["Magical Melee Abilities (DNT)"] = {
294075,
},
["Second Choice (DNT)"] = {
294077,
},
["Limpar Cache!"] = {
294078,
},
["PvP Supply Drop Open - Horde Wins (Nazmir)"] = {
294079,
},
["Reiniciar Sistema!"] = {
294080,
},
["PvP Supply Drop Open - Horde Wins (Stormsong)"] = {
294081,
},
["PvP Supply Drop Open - Horde Wins (Tiragarde)"] = {
294082,
},
["PvP Supply Drop Open - Horde Wins (Vol'dun)"] = {
294083,
},
["PvP Supply Drop Open - Horde Wins (Zuldazar)"] = {
294084,
},
["PvP Supply Drop Open - Alliance Wins (Nazmir)"] = {
294085,
},
["PvP Supply Drop Open - Alliance Wins (Stormsong)"] = {
294086,
},
["PvP Supply Drop Open - Alliance Wins (Tiragarde)"] = {
294087,
},
["PvP Supply Drop Open - Alliance Wins (Vol'dun)"] = {
294088,
},
["PvP Supply Drop Open - Alliance Wins (Zuldazar)"] = {
294089,
},
["Remover Corpo a Corpo Mágico"] = {
294090,
},
["Uma Ideia Primolhosa"] = {
294092,
},
["Paladin Abilities (DNT)"] = {
294093,
294149,
},
["Projéteis de Cenoura"] = {
294094,
294095,
294099,
294102,
},
["N-RG1A-100 - Dano Periódico"] = {
294097,
},
["Sangue drenado"] = {
294100,
328897,
356372,
},
["[DNT] Communing with Jani Clean-up"] = {
294106,
},
["Mandíbulas Metálicas"] = {
294107,
298894,
331548,
},
["Glaivezuca"] = {
294108,
},
["Salto Eletrocutor"] = {
294110,
294115,
},
["Tapar Fenda"] = {
294116,
294118,
294125,
294132,
294595,
},
["Pedra dos Elementos"] = {
294117,
},
["Visor da Primogênita"] = {
294130,
},
["Equipe Vermelha"] = {
294136,
295934,
295935,
},
["Obleron Armaments"] = {
294138,
},
["Tambores Criados"] = {
294139,
294344,
},
["Abraço da Loucura"] = {
294140,
294141,
295026,
},
["Poder Primevo: Rapidez do Felino"] = {
294142,
},
["Mecafelino X-995"] = {
294143,
},
["Herdar Habilidades de Paladino"] = {
294144,
},
["Third Choice (DNT)"] = {
294145,
},
["Remover Habilidades de Paladino"] = {
294146,
},
["Comentário de Robochave"] = {
294147,
},
["Final Reset Player (DNT)"] = {
294150,
},
["Atrasar Evocações e a Si 1"] = {
294153,
},
["Poder Primevo: Fúria da Fera"] = {
294155,
},
["Vazio Sobrepujante"] = {
294157,
294158,
},
["Poder Primevo: Resistência da Tartaruga"] = {
294161,
},
["Enchant Test Aura"] = {
294163,
},
["Anims: Run/Fly/Swim -> Walk"] = {
294164,
},
["Força Amaldiçoada"] = {
294165,
355062,
358260,
},
["Portal para a Realidade"] = {
294166,
},
["Poder Primevo"] = {
294168,
389987,
},
["Disparo Crítico"] = {
294171,
336048,
355069,
},
["Meatball - Howl"] = {
294172,
},
["Carga Grandiosa"] = {
294173,
295932,
295933,
468884,
468904,
468912,
468926,
468929,
},
["Rejeição Flamejante"] = {
294180,
294227,
},
["Spark - Visual Only"] = {
294181,
382460,
403653,
},
["Verificação de Visgo Faminto"] = {
294182,
},
["Espaço 01 da Barra de Atalhos"] = {
294184,
},
["Jury - Swear In"] = {
294186,
294487,
},
["Teleporte do Crepúsculo"] = {
294188,
},
["Espaço 02 da Barra de Atalhos"] = {
294189,
},
["Espaço 03 da Barra de Atalhos"] = {
294190,
},
["Aprender Feitiço - Espaço 02"] = {
294192,
295573,
},
["Apontador Laser de Mecafelino"] = {
294193,
},
["Habilidades com Cajado"] = {
294194,
295658,
},
["Choque Voltaico"] = {
294195,
1229510,
},
["Quebramundo Obsidiana"] = {
294197,
},
["Saída de Vapor Ocultante"] = {
294198,
294201,
294212,
294215,
294267,
294270,
294272,
},
["Ampola Desintoxicante"] = {
294202,
},
["Hidratação"] = {
294203,
365873,
},
["Derrame de Tinta"] = {
294205,
295370,
},
["Nefarianinho"] = {
294206,
},
["Sininho"] = {
294211,
},
["Dummy Aura Spell"] = {
294217,
},
["Sonho do Caos"] = {
294218,
},
["Energy Cell Drained [NOT USED]"] = {
294223,
},
["Batida do Crisol"] = {
294226,
294232,
294657,
},
["Portal Cosmetic"] = {
294229,
},
["Pintinha"] = {
294231,
},
["Verificar Drenagem de Bateria"] = {
294233,
},
["Ativar Torre de Segurança"] = {
294235,
},
["Entrançamento Sombrio"] = {
294236,
},
["Pintado de Laranja"] = {
294248,
},
["Pintado de Azul"] = {
294249,
406953,
},
["Pintado de Verde"] = {
294250,
318198,
406954,
1213794,
1214330,
},
["Peças Roubadas Saqueadas"] = {
294251,
},
["Crescimento de Árvore"] = {
294252,
},
["Carne-seca por Choque"] = {
294253,
},
["Pedra de Centelha Carregada"] = {
294254,
},
["Protocolo da Espinha de Ferro"] = {
294255,
294936,
294939,
294940,
294941,
294942,
294943,
294944,
295522,
},
["Bola de Borracha"] = {
294256,
294710,
294712,
295535,
295538,
},
["Fez de Voltrama"] = {
294257,
},
["Successful Remove Aura Visual [DNT]"] = {
294258,
294259,
294260,
294261,
296620,
},
["Velocidade Enlevada"] = {
294264,
338395,
},
["Exposição Frígida"] = {
294265,
296570,
300549,
},
["[DNT] Working"] = {
294268,
294269,
294528,
},
["Lesma do Mar Viscosa"] = {
294274,
},
["Lontra Viscosa"] = {
294275,
},
["Octópode Viscoso"] = {
294276,
},
["Presadente Viscoso"] = {
294277,
},
["Enguia Viscosa"] = {
294278,
},
["Caçassombra Viscoso"] = {
294279,
},
["Caranguejo-ermitão Viscoso"] = {
294280,
},
["Carregar Caixote (Gnomo)"] = {
294281,
},
["Salto com Garras"] = {
294283,
294284,
294286,
},
["Júri - Reação"] = {
294285,
},
["[DNT] Suntouched"] = {
294287,
},
["Restos Processuais"] = {
294290,
294291,
1213148,
1213149,
},
["Ganhar Vitalidade"] = {
294295,
},
["Especiarias Secretas"] = {
294296,
295694,
298397,
313174,
},
["Remoldando"] = {
294297,
},
["VFX Test"] = {
294299,
1244408,
1246507,
},
["Roubar Calças"] = {
294300,
},
["Passo Penumbral"] = {
294302,
294303,
294304,
294353,
294541,
294993,
295002,
297100,
363976,
},
["Roubar Luvas"] = {
294306,
},
["Roubar Sapatos"] = {
294307,
},
["Armadura Roubada"] = {
294308,
},
["Generic Pet Trigger - 120s"] = {
294309,
},
["Battle Pet - Generic - Jump Charge"] = {
294310,
},
["Garoupa Luminescente"] = {
294314,
},
["Enguia Luminescente"] = {
294318,
},
["Água-viva Luminescente"] = {
294319,
},
["Teleportar para Repouso do Ancião"] = {
294321,
},
["Enchants - Weapon - Gun - LIA"] = {
294322,
},
["Encontrar Tessália"] = {
294323,
},
["Megaperfuração"] = {
294324,
1215409,
1215410,
},
["Empurrão Petulante"] = {
294325,
},
["Limpar Alvo da IA"] = {
294330,
},
["Essência de Vim"] = {
294331,
},
["Bote"] = {
294334,
301711,
301712,
307452,
308937,
309762,
309763,
318990,
323744,
327711,
330619,
330621,
339959,
347841,
347842,
350019,
350020,
355834,
368644,
368646,
369422,
369423,
369424,
373636,
374029,
378934,
423468,
423470,
444668,
445841,
445850,
446776,
467595,
472695,
1270407,
1314121,
1314122,
1314126,
1314128,
1327662,
},
["Ombrada"] = {
294337,
294339,
391136,
391143,
436652,
},
["Arpão Serrilhado"] = {
294338,
295188,
295189,
295241,
295295,
295405,
},
["Essência do Vigor"] = {
294340,
},
["Submergir Fragmentos"] = {
294348,
},
["Refugo Volátil"] = {
294349,
},
["Submergir Estilhaços"] = {
294350,
},
["Evocar Chefe Ancestral"] = {
294352,
294357,
294358,
294359,
},
["Jury - Reaction - Interruption"] = {
294355,
},
["Manjubinhas Enlatadas"] = {
294360,
},
["Onda de Sofrimento"] = {
294362,
336262,
},
["Seguindo o Rastro"] = {
294364,
294382,
294452,
294457,
},
["Klaxon Barulhento"] = {
294367,
294374,
},
["Melão"] = {
294368,
294370,
294379,
294419,
},
["Enchants - Weapon - Knife - Swords - LIA"] = {
294372,
},
["Chama Espiritual"] = {
294375,
},
["Toxina da Viúva"] = {
294376,
},
["Talismã Tauren Ancestral"] = {
294378,
},
["Levar para Casa"] = {
294381,
295555,
},
["Planador da Aliança"] = {
294383,
},
["Planador da Horda"] = {
294384,
},
["Tessália Assume Controle"] = {
294385,
294386,
294390,
},
["Anotações de Pesquisa Luminescentes"] = {
294387,
},
["[DNT] Ping Direhorn - Place Bribe"] = {
294388,
},
["Bomba de Teias"] = {
294391,
294398,
294403,
},
["Grix Cosmetic Roar"] = {
294392,
},
["Zak'aal Cosmetic Roar"] = {
294394,
},
["[DNT] Dummy Periodic Self Ping - Check for Grass"] = {
294395,
},
["Hidrófilo"] = {
294396,
},
["[DNT] Dummy Periodic"] = {
294397,
},
["Enchants - Weapon - Fist - LIA"] = {
294400,
},
["Barragem Dissonante"] = {
294401,
294402,
294405,
},
["Orbe do Términus"] = {
294410,
},
["Tubarão Terrestre G99.99"] = {
294420,
302861,
},
["Enchants - Weapon - Axe - LIA"] = {
294421,
},
["Ração Estufante"] = {
294422,
298372,
},
["Estouro de Ração Estufante"] = {
294423,
},
["Arrastando Olhos Sangrentos"] = {
294425,
294474,
},
["Evocar Worgen"] = {
294426,
301798,
},
["Kill Credit: Ma'haat Arm Open"] = {
294427,
},
["Enchants - Weapon - Mace - LIA"] = {
294428,
},
["Regrowing - Visual"] = {
294429,
},
["NPC Interact Aura"] = {
294433,
425841,
},
["Jury - Mumble Loop - Aura - Sound Only"] = {
294435,
},
["Burning Cosmetic"] = {
294436,
},
["Arroto Flamejante"] = {
294438,
},
["O Assassino Perverso"] = {
294440,
},
["Gelecófago 2 Alimentado"] = {
294442,
},
["Gelecófago 3 Alimentado"] = {
294443,
},
["Gelecófago 4 Alimentado"] = {
294445,
},
["Judge - Gavel"] = {
294446,
},
["Aproximação de Lobo"] = {
294450,
},
["Chamar Aranhas"] = {
294454,
294460,
},
["Ameaça Detectada"] = {
294455,
294739,
294740,
401078,
},
["Dessincronizar"] = {
294458,
294478,
362313,
},
["Embelezar"] = {
294459,
294467,
},
["Sendo Arrastado"] = {
294461,
317436,
},
["Deterioração no Mergulho"] = {
294462,
},
["Saque 1"] = {
294463,
},
["Saque 2"] = {
294464,
},
["Saque 3"] = {
294465,
},
["Saque 4"] = {
294466,
},
["Ruperto Saindo"] = {
294476,
},
["Pensamento Solto"] = {
294477,
294483,
},
["Equipado com Laminosserra"] = {
294486,
294703,
},
["Alvo Disponível"] = {
294489,
294490,
344516,
},
["Areia Relocada"] = {
294493,
},
["Fight Start - Sound Only"] = {
294494,
},
["Espetos"] = {
294495,
325228,
325243,
325246,
325259,
326516,
326520,
326705,
326710,
327915,
327918,
333040,
333047,
333051,
333054,
333066,
333158,
333160,
333565,
338324,
},
["Tumulto"] = {
294497,
294498,
391572,
},
["Roubo de Tempo"] = {
294499,
294500,
294502,
},
["Evocar Saltídeos"] = {
294501,
},
["Corrupção Aglomerada"] = {
294503,
294504,
},
["Forma Dragônica"] = {
294505,
294875,
},
["Bomba Temporal"] = {
294508,
},
["Chamas da Natureza"] = {
294509,
294581,
294583,
294866,
},
["Lançar Melões"] = {
294511,
},
["Evocar Comerciante"] = {
294512,
},
["Cancel NRG-100 Auras"] = {
294513,
},
["Pesadelo Irrompente"] = {
294516,
},
["Rugido Fásico"] = {
294517,
},
["[DNT] Chained"] = {
294520,
294521,
326527,
326529,
342630,
},
["Indumentária: Induto do Brigão"] = {
294522,
294523,
},
["[DNT] Ball Visual"] = {
294524,
},
["Reforço de Obsidiana"] = {
294525,
},
["Cavalo da Aliança"] = {
294529,
296275,
},
["Bagata Crescente"] = {
294530,
},
["Impacto Anímico"] = {
294533,
},
["PvP Rune Rejuv Visual"] = {
294534,
},
["Essência Reforjada"] = {
294536,
},
["Aura de Movimento - Cancelada Quando Jogador se Move"] = {
294538,
},
["Aura de Movimento - Cancelada Quando Jogador PARA de se Mover"] = {
294539,
},
["Óleo \"Atóxico\""] = {
294540,
},
["Resistente!"] = {
294544,
},
["Frenético!"] = {
294546,
375359,
},
["Iniciar Lembretes de Movimento"] = {
294547,
},
["Chamas da Fornalha"] = {
294549,
294557,
297854,
301299,
301876,
},
["Tempestade de Chaves"] = {
294554,
294556,
294558,
294559,
},
["Manter: Chifre de Ébano"] = {
294555,
},
["[DNT] Hatchling Daily Tracking Quest"] = {
294560,
},
["Bastão Rabdomântico"] = {
294562,
344590,
348708,
},
["Aperfeiçoamento da Mente"] = {
294565,
},
["PvP Rune Cooldown Reset Visual"] = {
294566,
},
["Presença Rejuvenescedora de Mylune"] = {
294567,
},
["Presaferro do Senhor das Feras"] = {
294568,
},
["Lobo de Guerra do Senhor das Feras"] = {
294569,
},
["Primeiro Dia"] = {
294570,
},
["Borrifo Devastador"] = {
294573,
},
["Controlador da Sala do Portal"] = {
294574,
},
["Travessia da Fenda"] = {
294575,
294596,
294612,
294614,
344157,
347617,
347618,
347619,
347620,
350397,
354870,
360808,
360810,
1256011,
1269641,
},
["Espetos de Obleron"] = {
294578,
298363,
298379,
303842,
347944,
352102,
},
["Salto de Hati"] = {
294580,
},
["Lambida Carregada"] = {
294582,
},
["Deu errado!"] = {
294585,
},
["\"The Stuff Dreams Are Made Of\" Clean Up"] = {
294586,
},
["Espetos de Obleron x2"] = {
294587,
},
["Espetos de Obleron x3"] = {
294588,
},
["Boiling Cauldron Cosmetic - Zandalar"] = {
294589,
},
["Ventos de Obleron"] = {
294592,
298368,
298381,
303844,
347945,
358020,
},
["Ventos de Obleron x2"] = {
294593,
},
["Ventos de Obleron x3"] = {
294594,
},
["Talismã de Obleron"] = {
294597,
298369,
298382,
303845,
347946,
},
["Fingir de Morto Permanente (SEM Atordoamento, Não Rastreável, Imune)"] = {
294598,
311106,
321120,
407682,
413028,
1272763,
},
["Fio Elétrico"] = {
294599,
294613,
},
["Talismã de Obleron x2"] = {
294600,
},
["Talismã de Obleron x3"] = {
294601,
},
["Efemeridade de Obleron"] = {
294602,
298371,
298384,
303847,
347947,
},
["Efemeridade de Obleron x2"] = {
294603,
},
["Efemeridade de Obleron x3"] = {
294604,
},
["[DNT] Hold Spear"] = {
294605,
},
["Alteração"] = {
294606,
316668,
316729,
},
["Poça Mortal"] = {
294607,
294608,
294618,
294647,
295007,
298681,
308159,
},
["Peçonha de Obleron"] = {
294609,
298365,
298380,
303843,
347948,
358015,
},
["Peçonha de Obleron x2"] = {
294610,
},
["Peçonha de Obleron x3"] = {
294611,
},
["Blood Cosmetic"] = {
294615,
327480,
},
["Altering - TEST SPELL"] = {
294616,
},
["Teleporte de Covil de Neltharion (Cenário CdA)"] = {
294621,
295059,
},
["Poção de Cura Costeira dos Brigões"] = {
294622,
},
["Criar Consumível"] = {
294624,
},
["Poção de Batalha da Agilidade dos Brigões"] = {
294625,
},
["Poção de Batalha da Força dos Brigões"] = {
294626,
},
["Poção de Batalha do Intelecto dos Brigões"] = {
294627,
},
["Evocar Guardião - Avatar do Derramamento de Sangue"] = {
294628,
},
["Evocar Guardião - Avatar do Guarda-sangue"] = {
294629,
},
["Evocar Guardião - Avatar do Oblívio"] = {
294630,
},
["Avatar do Derramamento de Sangue"] = {
294632,
},
["Avatar do Oblívio"] = {
294633,
},
["Avatar do Guarda-sangue"] = {
294634,
},
["Phase: Guards Pre-Rescue"] = {
294635,
},
["Phase: Guards Post-Rescue"] = {
294636,
},
["Esmagamento Carmesim"] = {
294637,
},
["Cosmetic - Custom Spell 01 Loop Aura"] = {
294641,
},
["Seta Sanguínea"] = {
294643,
},
["Evocar Catador de Dragatralha"] = {
294644,
},
["Brutamontes Preparado"] = {
294646,
},
["Garras Trêmulas"] = {
294652,
},
["Ceifador Aracnídeo - Provocar"] = {
294654,
},
["[DNT] Completion Conversation"] = {
294656,
},
["Aranha Eletrocutada"] = {
294661,
},
["Choque de Aranha"] = {
294664,
294679,
},
["Comenda dos Arakkoas Proscritos"] = {
294666,
},
["Azerita Endurecida"] = {
294668,
294685,
294687,
294688,
294689,
295883,
298082,
298083,
},
["Comenda da Ordem dos Despertos"] = {
294671,
},
["Domar Hati"] = {
294672,
},
["Comenda da Sociedade de Preservação de Bondebico"] = {
294675,
},
["Comenda dos Espreitapresa"] = {
294678,
},
["Comenda dos Orcs Lobo do Gelo"] = {
294680,
},
["Boiling Cauldron Cosmetic - Kul Tiras"] = {
294682,
},
["Crescimento Radiante"] = {
294683,
},
["Cosmetic - Cauldron Fixed - Kul Tiras"] = {
294684,
},
["Game Object Force Cast"] = {
294690,
},
["Evocando Goldrinn"] = {
294691,
},
["Limpar Meia de Murloc"] = {
294692,
},
["Santuário de Gonk"] = {
294694,
},
["Bênção da Andarilha"] = {
294695,
},
["Santuário de Akunda"] = {
294696,
},
["Santuário de Bwonsamdi"] = {
294697,
},
["Santuário de Kimbul"] = {
294698,
},
["Santuário de Krag'wa"] = {
294699,
},
["Santuário de Pa'kul"] = {
294700,
},
["Comenda do Conselho dos Exarcas"] = {
294702,
},
["Comenda dos Orcs Gargaveira"] = {
294704,
},
["Comenda da Defesa Sha'tari"] = {
294705,
},
["Égide Vital"] = {
294706,
},
["Pegando Concha"] = {
294708,
},
["8.2 Junkyard Dungeon - Damaged Bot Comsetics"] = {
294713,
},
["Peixe Flatulento"] = {
294714,
295297,
},
["Marca Tóxica"] = {
294715,
295285,
302589,
},
["Peido"] = {
294717,
},
["Imbuir Coração de Azeroth"] = {
294718,
300948,
},
["Enigma Engarrafado"] = {
294719,
294720,
356916,
356917,
},
["Pode Usar Casco de Tartaruga"] = {
294721,
},
["Arma Secundária Brilhante"] = {
294722,
},
["Moeda Falsa"] = {
294723,
},
["[DNT] Empowering"] = {
294725,
315648,
315658,
315732,
},
["Marcas Quiméricas"] = {
294726,
294733,
294734,
294735,
},
["Interagir (Evocar Veículo da Mão de Navarrogg)"] = {
294727,
},
["Converter os Dignos"] = {
294728,
},
["Mão de Navarrogg"] = {
294729,
},
["Ride Vehicle - Hand of Navarrogg"] = {
294730,
},
["Fila para a Batalha de Stromgarde (Heroico)"] = {
294731,
300241,
},
["Pedra Particularmente Densa"] = {
294732,
},
["Energia da Bateria"] = {
294744,
},
["Maw - Override Spell Power by AP"] = {
294747,
297099,
},
["Botas de Placa do Combatente Notório"] = {
294748,
294749,
294750,
},
["Manoplas de Placa do Combatente Notório"] = {
294751,
294752,
294753,
},
["Grevas de Placa do Combatente Notório"] = {
294754,
294755,
294756,
},
["Escudo do Combatente Notório"] = {
294757,
294758,
294759,
},
["Cinta de Placa do Combatente Notório"] = {
294760,
294761,
294762,
},
["Guarda-braços de Placa do Combatente Notório"] = {
294763,
294764,
294765,
},
["Alfanje do Combatente Notório"] = {
294766,
294767,
294768,
},
["Quebra-deque do Combatente Notório"] = {
294769,
294770,
294771,
},
["Magilâmina do Combatente Notório"] = {
294772,
294773,
294774,
},
["Estoque do Combatente Notório"] = {
294775,
294776,
294777,
},
["Arma de Haste do Combatente Notório"] = {
294778,
294779,
294780,
},
["Cetro Mágico do Combatente Notório"] = {
294781,
294782,
294783,
},
["Abotocador do Combatente Notório"] = {
294784,
294785,
294786,
},
["Destruidor de Tempestaço do Combatente Notório"] = {
294787,
294788,
294789,
},
["Receptáculo Cinzelado do Combatente Notório"] = {
294790,
294791,
294792,
},
["Cajado Intuitivo do Combatente Notório"] = {
294793,
294794,
294795,
},
["Botinas de Couro do Combatente Notório"] = {
294796,
294797,
294798,
},
["Manoplas de Couro do Combatente Notório"] = {
294799,
294800,
294801,
},
["Perneiras de Couro do Combatente Notório"] = {
294802,
294803,
294804,
},
["Cinta de Couro do Combatente Notório"] = {
294805,
294806,
294807,
},
["Guarda-braços de Couro do Combatente Notório"] = {
294808,
294809,
294810,
},
["Botinas de Malha do Combatente Notório"] = {
294811,
294812,
294813,
},
["Manoplas de Malha do Combatente Notório"] = {
294814,
294815,
294816,
},
["Perneiras de Malha do Combatente Notório"] = {
294817,
294818,
294819,
},
["Cinta de Malha do Combatente Notório"] = {
294820,
294821,
294822,
},
["Guarda-braços de Malha do Combatente Notório"] = {
294823,
294824,
294825,
},
["Arco do Combatente Notório"] = {
294826,
294827,
294828,
},
["Manto de Cetim do Combatente Notório"] = {
294829,
294830,
294831,
},
["Botas de Cetim do Combatente Notório"] = {
294832,
294833,
294834,
},
["Meias-luvas de Cetim do Combatente Notório"] = {
294835,
294836,
294837,
},
["Calças de Cetim do Combatente Notório"] = {
294838,
294839,
294840,
},
["Cinto de Cetim do Combatente Notório"] = {
294841,
294842,
294843,
},
["Braçadeiras de Cetim do Combatente Notório"] = {
294844,
294845,
294846,
},
["Cápsula Telúrica"] = {
294849,
403681,
},
["Planta Imperceptível"] = {
294850,
},
["Aliados Chamados"] = {
294851,
},
["Silenciador"] = {
294852,
},
["Ativar Planta"] = {
294853,
},
["Impacto Florescente"] = {
294855,
294860,
},
["Mestre da Caligrafia - Círculo"] = {
294857,
},
["Mestre da Caligrafia - Quadrado"] = {
294858,
},
["Mestre da Caligrafia - Triângulo"] = {
294859,
},
["Kill Credit: Keep feeding!"] = {
294861,
},
["Fonte de Óleo"] = {
294863,
340274,
340275,
340277,
340278,
396451,
},
["[DNT] Summon Hatchling"] = {
294873,
317621,
},
["Lumber Mill Area Aura"] = {
294874,
},
["Tussel Tonks Arena Intro Conversation"] = {
294877,
301347,
306587,
},
["[DNT] Ping Direhorn: North"] = {
294878,
},
["Reset Last Aura Variable"] = {
294879,
},
["[DNT] Ping Direhorn: Central"] = {
294880,
},
["[DNT] Ping Direhorn: South"] = {
294881,
},
["[DNT] Digging"] = {
294883,
294885,
374521,
398733,
441900,
1304194,
},
["Sucatoscópio"] = {
294884,
294890,
300159,
300160,
},
["Berrante de Murloc Desnecessariamente Estrondoso"] = {
294886,
},
["Lenço do Glutão"] = {
294887,
294888,
294889,
294891,
},
["Faíscas de Defeito"] = {
294892,
294894,
294896,
300156,
},
["Impacto Energético"] = {
294897,
},
["Contribuir com Peças Sobressalentes (25) - Perfuratriz 2"] = {
294898,
},
["Contribuir com Bateria (1) - Perfuratriz 2"] = {
294899,
},
["Janela de Construção: Perfuratriz 2"] = {
294900,
},
["Ativar Sebe"] = {
294905,
},
["Esfera da Supressão"] = {
294906,
294907,
294908,
294909,
294910,
294912,
294919,
294920,
294922,
298292,
298418,
298419,
298420,
300012,
300013,
},
["[DNT] Interact Aura"] = {
294921,
},
["Hati"] = {
294923,
},
["Enchants - Weapon - Glaive - LIA"] = {
294924,
},
["Anima da Morte"] = {
294926,
294945,
294946,
295306,
295307,
300002,
300003,
},
["Chumbo Pesado"] = {
294927,
},
["Abocanhada Fulgurante"] = {
294929,
294961,
},
["Pérola de Mana Instável"] = {
294930,
294935,
294965,
294979,
295003,
295004,
},
["Kvaldir"] = {
294937,
294973,
},
["[DNT] Ping Direhorn: Flower Nearby"] = {
294938,
},
["TEST - Altering (DNT)"] = {
294948,
},
["Largar Bateria"] = {
294950,
294952,
},
["Aggro Radius Aura"] = {
294953,
},
["Sem Visão"] = {
294955,
},
["Conectar Cabo Gama"] = {
294958,
},
["Puxando Cabo Gama"] = {
294959,
},
["Anima da Vida"] = {
294964,
294966,
294969,
294970,
294972,
300004,
300005,
302847,
},
["Monte de Gosma Fedorenta"] = {
294967,
},
["Enchants - Weapon - Polearm - LIA"] = {
294968,
},
["[DNT] Validated Event Send"] = {
294971,
295096,
302818,
321027,
321030,
},
["Fugindo"] = {
294974,
388103,
465224,
},
["Bloqueador Fugitivo"] = {
294975,
},
["Visgo Próximo"] = {
294976,
},
["Pegue meus Pertences"] = {
294978,
},
["Largar Bateria Descarregada"] = {
294981,
294983,
},
["Dispositivo de Propulsão Submersível"] = {
294985,
},
["Geleia de Água-viva"] = {
294986,
294994,
},
["Largar Peças Sobressalentes"] = {
294987,
294988,
},
["Sucatex"] = {
294989,
},
["Enchants - Weapon - Staff  - LIA"] = {
294992,
},
["O Crisol"] = {
294996,
},
["O Fim do Crisol"] = {
294997,
},
["Comer Carne"] = {
294998,
},
["Cutelo Sangrento"] = {
295008,
295009,
},
["Anims: Fly -> Swim"] = {
295010,
},
["Moer Carne"] = {
295013,
},
["Disfarce de Cabeça de Metal"] = {
295014,
},
["Estilhaço de Foco Apexis"] = {
295017,
},
["Sais Aromáticos"] = {
295018,
},
["Sobrecarga de Azerita"] = {
295019,
299990,
},
["Perscrutação"] = {
295022,
},
["Escudo de Dano"] = {
295027,
},
["Queimato 9000"] = {
295028,
295030,
},
["Naga"] = {
295031,
},
["Spray de Diesel"] = {
295032,
295034,
295035,
},
["Acovardamento do Ferreiro"] = {
295033,
},
["[DNT] Pilot Boat"] = {
295036,
},
["Estandarte da Lâmina Ardente"] = {
295037,
},
["Evocar Papa-jardas Energizado"] = {
295039,
},
["Próximo Andar"] = {
295040,
305481,
305494,
305626,
321251,
321274,
321673,
321678,
323473,
326313,
326322,
326360,
326362,
326367,
326368,
326369,
326370,
326371,
326372,
326373,
326374,
326412,
326413,
326420,
326421,
326422,
326423,
326424,
326425,
326427,
326428,
326650,
326651,
327128,
327129,
327632,
327633,
327634,
327635,
327636,
327637,
327638,
327639,
327640,
327641,
327642,
327643,
327644,
327645,
327665,
327666,
327667,
327668,
327669,
327670,
327671,
327672,
327678,
327679,
327681,
327682,
327684,
327685,
327686,
327687,
327688,
327689,
327690,
327691,
329186,
329188,
329190,
329191,
329194,
329195,
329196,
329198,
329199,
331222,
333006,
333007,
333008,
341213,
341231,
341234,
341703,
341704,
341705,
341706,
341707,
341708,
342673,
344019,
344020,
344237,
344238,
344250,
344251,
344252,
344253,
344254,
344255,
344258,
344259,
344260,
344261,
344262,
344263,
344264,
344265,
344268,
344269,
344270,
344271,
344272,
344273,
344274,
344275,
344276,
344277,
344278,
344279,
344280,
344281,
344282,
344283,
344284,
344285,
344286,
344287,
344288,
344289,
344290,
344291,
344293,
344294,
344295,
344296,
344297,
344298,
344299,
344300,
344367,
344368,
344369,
344370,
344371,
344372,
344373,
344374,
344605,
344728,
344842,
348341,
348342,
348343,
348344,
348345,
348346,
348347,
348348,
348690,
348951,
348952,
350338,
350660,
352019,
352021,
352022,
352023,
352025,
352026,
352028,
352029,
352030,
352031,
352032,
352034,
352035,
352036,
352038,
352039,
352040,
352041,
352042,
352043,
352044,
352045,
352046,
352048,
357742,
359580,
359630,
359631,
359632,
359633,
359634,
359635,
361867,
361870,
361871,
361872,
361874,
361875,
361876,
361877,
362232,
362236,
362237,
362238,
362239,
362240,
362241,
362242,
362243,
362244,
362245,
362246,
362247,
362248,
362249,
362250,
362251,
362252,
362253,
362254,
362255,
362256,
362257,
362258,
363788,
367372,
},
["Consertar Sinalizador de Transporte"] = {
295041,
},
["Recipiente Maculado pela Vileza"] = {
295042,
},
["Arma 2"] = {
295043,
},
["Evocar Oceano Hipercomprimido"] = {
295044,
296238,
424067,
424071,
},
["Oceano Hipercomprimido"] = {
295045,
},
["Toque do Sempiterno"] = {
295046,
295047,
295048,
295098,
295119,
295129,
295308,
298412,
298414,
298415,
298416,
299984,
299988,
},
["Curar Ferida"] = {
295052,
296708,
302868,
391310,
},
["Nas profundezas do núcleo - Crédito de chegada ao Geodomo"] = {
295060,
295061,
},
["Dados Enfeitiçados"] = {
295062,
},
["Cérebro Galáctico"] = {
295064,
},
["Ganho Periódico de Energia"] = {
295065,
299956,
306936,
319661,
322803,
},
["Fartura de Fantom"] = {
295067,
},
["Abundância de Fantom"] = {
295068,
},
["Fantom Aumentado"] = {
295070,
},
["Fantom Substancial"] = {
295071,
},
["Bolsa de Fantom"] = {
295072,
},
["Algibeira de Fantom"] = {
295073,
},
["Smash Pillar (DNT)"] = {
295074,
},
["Tesla Coil Visuals"] = {
295075,
},
["Nuvem de Fantom"] = {
295080,
295081,
295083,
295085,
295095,
},
["Poção de Visão nas Sombras"] = {
295084,
},
["Aprisionamento Supremo"] = {
295086,
295089,
295100,
},
["[DNT] Ping Direhorn"] = {
295088,
295617,
},
["Dilacerar Espinha"] = {
295090,
},
["[DNT] Ping Direhorn: Thrash Spine"] = {
295091,
},
["Pensamentos Anuviados"] = {
295092,
},
["Investida de Escornante"] = {
295093,
295094,
},
["Xablau"] = {
295097,
295549,
},
["Trevas Perfuradas"] = {
295099,
},
["Comenda dos Caçadores de Cabeças de Vol'jin"] = {
295101,
},
["Comenda da Mão do Profeta"] = {
295102,
},
["Rolagem na Malandragem"] = {
295109,
295150,
},
["Esquivador Ardiloso"] = {
295110,
},
["[DNT] Flower"] = {
295111,
},
["Prêmios Brilhantes"] = {
295112,
},
["Lâmina Brilhante"] = {
295113,
},
["Estilhaço de Sangue Vital"] = {
295114,
309562,
},
["Trombada Bruta - Grande Acréscimo"] = {
295115,
},
["Evocar Verme Grande"] = {
295116,
},
["Teleporte para Forte Subterrâneo de Orgrimmar"] = {
295121,
295122,
295300,
},
["Mrrl está Perto"] = {
295124,
},
["Evocar Mrrl"] = {
295125,
},
["Encolher e recrescer (5 s)"] = {
295126,
},
["Nervos de Aço"] = {
295127,
},
["Neutralizar Ameaça"] = {
295128,
295130,
},
["Vitalidade Drenada"] = {
295131,
295134,
},
["Rastro Lanhante"] = {
295133,
295141,
},
["[DNT] Fire Bow at Target"] = {
295135,
},
["Barragem Sobrepujante"] = {
295138,
295144,
295159,
296551,
298122,
298484,
},
["Efígie de Obsidiana"] = {
295139,
},
["Estado de Corrupção"] = {
295140,
},
["Escudo da Pulseira"] = {
295145,
},
["Enchant Golem Ritual Buff (DNT)"] = {
295146,
},
["Armadura Refletiva"] = {
295147,
},
["Consertar Relé de Transporte"] = {
295148,
},
["Acima da Morte"] = {
295149,
},
["Comerciante Ajudado"] = {
295152,
},
["Vomitóleo"] = {
295153,
295172,
},
["Passofundo"] = {
295154,
295167,
295221,
},
["Ressonância da Veia do Mundo"] = {
295160,
295186,
295206,
295208,
295209,
295210,
298606,
298607,
298609,
298611,
298628,
299334,
313310,
},
["Choque Pungente"] = {
295161,
},
["Reino do Medo"] = {
295173,
},
["Vínculo Rancoroso"] = {
295175,
295178,
},
["Reação do Caos"] = {
295176,
432805,
},
["Removendo Arpão"] = {
295180,
},
["Incendiar Óleo"] = {
295181,
},
["Hackeando Relé do Nulificador"] = {
295184,
},
["Arreios do Rato-da-gorja"] = {
295185,
295187,
295190,
342780,
},
["Janela de Construção: Torreta Lança-chamas 2"] = {
295191,
},
["Janela de Construção: Torreta Lança-chamas 3"] = {
295192,
},
["Pacto Imortal"] = {
295193,
295198,
295199,
295245,
295608,
295638,
},
["Janela de Construção: Torreta Lança-chamas 4"] = {
295194,
},
["Janela de Construção: Torreta Lança-chamas 5"] = {
295195,
},
["Janela de Construção: Torreta Lança-chamas 6"] = {
295196,
},
["Janela de Construção: Torreta Lança-chamas 7"] = {
295197,
},
["Contribute Currency (100) - Flame Turret 2"] = {
295200,
},
["Contribute Currency (100) - Flame Turret 3"] = {
295201,
},
["Contribute Currency (100) - Flame Turret 4"] = {
295202,
},
["Contribute Currency (100) - Flame Turret 5"] = {
295203,
},
["Contribute Currency (100) - Flame Turret 6 [DNT]"] = {
295204,
},
["Contribute Currency (100) - Flame Turret 7 [DNT]"] = {
295205,
},
["Relé de Transporte do Nulificador"] = {
295207,
},
["Murloc Aterrorizando"] = {
295218,
},
["Investir Contra Barreira"] = {
295224,
295237,
},
["_JKL - Aura Stacking Test"] = {
295227,
},
["Spider Tank Tesla Coil Visuals"] = {
295230,
},
["_JKL - Aura Stacking Test - Summon"] = {
295232,
},
["_JKL - Aura Stacking Test - Button"] = {
295233,
},
["Ferida Mutilante"] = {
295242,
},
["Estou Numa Concha"] = {
295247,
},
["Reino do Delírio"] = {
295249,
},
["Essência da Íris Focalizadora"] = {
295253,
298618,
298620,
298621,
298623,
},
["Maré Arrebatadora"] = {
295254,
295257,
295279,
295280,
},
["[DNT] Training"] = {
295255,
295256,
342539,
342542,
382105,
382107,
},
["Feixe Concentrado de Azerita"] = {
295258,
295261,
295262,
295263,
295264,
295272,
295273,
299336,
299338,
299564,
},
["Desativar Bichômato"] = {
295259,
},
["Ativar Bichômato"] = {
295265,
295266,
298600,
},
["Bônus"] = {
295267,
338379,
},
["Líquido Amniótico"] = {
295274,
},
["[DNT] Ping Direhorn: Accept"] = {
295275,
},
["Erupção Amniótica"] = {
295276,
298459,
},
["Dom de Torcali"] = {
295286,
},
["Manifestação Atroz"] = {
295287,
},
["Gela-barril de Ferrúgia"] = {
295288,
},
["Granada de Sucata"] = {
295290,
295294,
295302,
298094,
298095,
299109,
299525,
299534,
},
["Largar Concha"] = {
295292,
},
["Cancelar Filme"] = {
295314,
449532,
453781,
1214020,
1217776,
1310045,
},
["Tesla Coil Beam Cosmetic (C to A)"] = {
295316,
295326,
},
["Chama do Caos"] = {
295318,
},
["Ascendendo"] = {
295319,
},
["Tesla Coil Beam Cosmetic (A to B)"] = {
295321,
},
["Kill Credit: Brinestone Shards collected"] = {
295322,
},
["Psiquê Estilhaçada"] = {
295327,
308340,
344662,
344663,
344664,
391090,
391092,
},
["[DNT] Ascension"] = {
295329,
},
["Teleporte para os Salões Escarlates"] = {
295330,
449426,
},
["Book and Pen Visual"] = {
295331,
},
["Reverberação Esmagadora"] = {
295332,
300817,
304829,
},
["Treva Infinita"] = {
295335,
298192,
},
["Small Tesla Coil Cosmetic Zap"] = {
295340,
},
["Evocar Guardião - Gravador de Derramamento de Sangue"] = {
295344,
},
["Evocar Guardião Mantido - Gravador de Derramamento de Sangue"] = {
295345,
},
["Calafrio Transbordante"] = {
295348,
295415,
},
["Arremessar Lixo"] = {
295359,
},
["Cancel All Phases (Encounter Reset)"] = {
295361,
},
["Recipiente de Energia de Bichômato"] = {
295362,
},
["Chamas Concentradas"] = {
295368,
295373,
295374,
295375,
295376,
295377,
295378,
295379,
295380,
295384,
299349,
299353,
302564,
},
["Garra de Gelo Couraçado"] = {
295386,
},
["Corcel Flanco Sangrento"] = {
295387,
},
["[DNT] Ritual Participation"] = {
295388,
295406,
296717,
},
["[DNT] Credit - Ritual of Ascension"] = {
295389,
},
["Lança do Oblívio"] = {
295391,
295392,
295393,
295394,
295395,
},
["Brush With Death - Scene Complete/Canceled (DNT)"] = {
295400,
},
["Espetinho de Unagi"] = {
295402,
303788,
},
["Impacto do Escudo da Terra"] = {
295407,
},
["Presente Insidioso"] = {
295408,
295501,
295504,
295505,
295508,
295513,
297572,
},
["Proteção do Marinheiro"] = {
295411,
295423,
296456,
},
["Peçonha Transbordante"] = {
295417,
295421,
},
["Teleporte: Gol Koval"] = {
295424,
},
["Emergência de Tinta"] = {
295426,
295448,
295581,
295591,
296249,
296298,
296318,
296319,
296332,
296333,
296343,
296345,
296346,
296347,
296349,
296358,
296359,
296361,
296362,
296363,
296364,
296366,
296367,
296368,
296369,
296373,
296860,
},
["Angústia Desmedida"] = {
295427,
295428,
295866,
},
["Vigor Efêmero"] = {
295430,
295431,
},
["Detector de Robochave"] = {
295434,
},
["Recuperando Arpão"] = {
295435,
},
["Consumição Indiscriminada"] = {
295440,
295962,
297668,
},
["Amarra Mental"] = {
295444,
295480,
295495,
295498,
295537,
295539,
295550,
295642,
},
["Dor Fantasma"] = {
295446,
295450,
295527,
296154,
467941,
468019,
},
["Indumentária: Armadura da Trilha Amarantina"] = {
295447,
},
["Forma de Matilha"] = {
295449,
},
["Miju - Blood Bolt Cosmetic - Rune 01 (DNT)"] = {
295451,
},
["Miju - Blood Bolt Cosmetic - Rune 02 (DNT)"] = {
295452,
},
["Miju - Blood Bolt Cosmetic - Rune 03 (DNT)"] = {
295453,
},
["Miju - Blood Bolt Cosmetic - Rune 04 (DNT)"] = {
295454,
},
["PNJs Úteis Pt2"] = {
295455,
},
["Contribuir com Bateria (1) - Dispositivo de Reivindicação"] = {
295456,
},
["Dano a você mesmo 25%"] = {
295457,
},
["A Test of Quills - Rune 02 Active Cosmetic (DNT)"] = {
295460,
},
["A Test of Quills - Rune 03 Active Cosmetic (DNT)"] = {
295461,
},
["A Test of Quills - Rune 04 Active Cosmetic (DNT)"] = {
295462,
},
["[DNT] Ping Direhorn: Milestone Complete"] = {
295463,
},
["Indumentária: Malha de Anéis da Caçada Atemporal"] = {
295464,
},
["[DNT] Grant Rep + Flag Tracking Quest"] = {
295466,
},
["Tarragrue Cosmetic"] = {
295467,
},
["Cancel Golem Ritual Aura (DNT)"] = {
295468,
},
["Rei da Montanha"] = {
295470,
},
["Indumentária: Traje de Batalha Onírico Perseverante"] = {
295471,
},
["Modificador de Escala: 40%"] = {
295472,
},
["Modificador de Escala: -30%"] = {
295473,
295565,
},
["A Test of Quills - Kill Credit Aura - Rune Cosmetics (DNT)"] = {
295474,
295476,
},
["Modificador de Escala: 35%"] = {
295475,
295564,
},
["[DNT] Juvenile Growth Bar"] = {
295477,
},
["Zerar Recarga da Pedra de Regresso"] = {
295478,
},
["A Test of Quills - Boss Kill Credit"] = {
295481,
},
["Golem Destroyed (DNT)"] = {
295483,
},
["A Test of Quills - Spawn Avatar of the Bloodguard (DNT)"] = {
295485,
},
["A Test of Quills - Spawn Avatar of Oblivion (DNT)"] = {
295489,
},
["A Test of Quills - Spawn Avatar of Bloodshed (DNT)"] = {
295490,
},
["A Test of Quills - Spawn Avatar of Sacrifice (DNT)"] = {
295491,
},
["Summon Avatar - Bloodguard (DNT)"] = {
295494,
},
["Golem Turns Evil (DNT)"] = {
295502,
},
["Curar Mak"] = {
295514,
},
["Relearn Engineering Quests - Tool of the Trade (DNT)"] = {
295515,
},
["Relearn Inscription Quests - Tool of the Trade (DNT)"] = {
295516,
},
["Torre Acima"] = {
295518,
305167,
320688,
320967,
},
["Lambada de Hati"] = {
295523,
},
["Escavando o passado - Livro Colocado por Zoé Parafusoca"] = {
295551,
},
["Garanhão Espiritual"] = {
295556,
},
["Modificador de Escala: 10%"] = {
295563,
},
["Modificador de Escala: - 20%"] = {
295566,
},
["Modificador de Escala: -10%"] = {
295567,
},
["Habilidades com Espada + Escudo"] = {
295572,
},
["Ovos Eletrificados"] = {
295578,
295585,
},
["Stage 2 Area Trigger End [DNT]"] = {
295588,
},
["Indumentária: Paramentos do Vínculo Espiritual Sereno"] = {
295589,
},
["Stage 2 Area Trigger End Cancel [DNT]"] = {
295590,
},
["[DNT] Facing Straight"] = {
295592,
},
["[DNT] Facing Right"] = {
295593,
},
["[DNT] Facing Rear"] = {
295594,
},
["[DNT] Facing Left"] = {
295595,
},
["Mototender Egg Zap"] = {
295596,
},
["[DNT] Solar Beam at Beacon"] = {
295599,
},
["Begin Tutorial (DNT)"] = {
295600,
},
["Setas de Choque Gélido"] = {
295601,
},
["[DNT] Ping Statues"] = {
295603,
},
["Obliterate"] = {
295604,
},
["Scene Witnessed"] = {
295605,
295911,
296286,
},
["Vagem de Coral-profundo"] = {
295610,
},
["Gás de Coral-profundo"] = {
295612,
},
["Botão de Coral-profundo"] = {
295614,
},
["Seta de Choque Gélido"] = {
295616,
295619,
295731,
},
["Ira dos Pinassangre"] = {
295625,
296415,
},
["Baú da Gorja"] = {
295627,
295628,
295629,
295630,
},
["Depurar Baús"] = {
295631,
},
["Pilhar"] = {
295637,
362928,
434747,
},
["Equipar-se com Escudo"] = {
295646,
390587,
426047,
},
["Periódico - Atualizar Aura da Zona ao Mudar de Fase"] = {
295648,
},
["Equipar-se com Cinto"] = {
295649,
},
["Cancelar Aplicações de Ira"] = {
295650,
295651,
},
["Aumentar"] = {
295652,
301629,
},
["Choose Sword or Staff (DNT)"] = {
295653,
},
["Aura da Misericórdia"] = {
295654,
295655,
},
["Receber Maça"] = {
295656,
},
["Receber Cajado Mágico"] = {
295657,
295659,
},
["Voltar à Área"] = {
295660,
},
["Vestir Tabardo"] = {
295661,
},
["Equipar-se com Luvas"] = {
295662,
},
["Criar Ativação em Área do Bônus da Runa de Aceleração"] = {
295663,
},
["Escolher 3 Armas"] = {
295665,
},
["Visão Ardente de N'Zoth"] = {
295666,
300261,
305075,
},
["Drenando Alma"] = {
295672,
300312,
307589,
},
["Receber Cajado Arcano Atrasado"] = {
295673,
},
["Receber Cajado Arcano"] = {
295674,
},
["Criar Tesouro"] = {
295683,
},
["Receber Rifle Atrasado"] = {
295684,
},
["Receber Rifle"] = {
295685,
},
["Receber Varinha Atrasado"] = {
295686,
},
["Receber Varinha"] = {
295687,
},
["Habilidades de Suporte"] = {
295688,
},
["Receber Machado Atrasado"] = {
295691,
},
["Receber Machado"] = {
295692,
},
["Shadowy Ghost Visual (Red)"] = {
295713,
},
["Aço Rebitado"] = {
295716,
},
["Viagem de Portal Restrita"] = {
295721,
},
["Forja Desbloqueada"] = {
295726,
297321,
},
["Pesca no Oceano Comprimido"] = {
295727,
},
["Forja do Coração"] = {
295728,
305161,
305229,
305230,
305231,
305232,
305233,
316858,
},
["Carregando Baú"] = {
295730,
296158,
310856,
326780,
326784,
},
["Ídolo Dourado"] = {
295732,
},
["Removendo Lança"] = {
295734,
295735,
404144,
},
["Mudar Estilo de Luta"] = {
295739,
},
["Mudar Função"] = {
295740,
},
["Barreira de Anulação Potencializada"] = {
295746,
300015,
300016,
},
["Dínamo da Anulação"] = {
295747,
295748,
295844,
295845,
295846,
296000,
297384,
298281,
298282,
298284,
},
["Barreira de Anulação"] = {
295749,
295750,
295842,
296061,
300018,
300020,
},
["Hidrofobia do Recife"] = {
295752,
},
["Missão de Rastreamento do Fechamento Diário"] = {
295753,
},
["Chama do Purificador"] = {
295754,
295755,
300707,
316599,
},
["Motor de Progresso Incessante"] = {
295756,
295783,
295785,
295787,
295788,
295828,
295898,
295899,
295900,
295901,
295927,
299359,
299360,
299361,
299364,
},
["Flag Quest Complete: Jewel of the Tides (H) (55578) (DNT)"] = {
295757,
},
["Flag Quest Complete: Cracking the Surface (H) (55579) (DNT)"] = {
295758,
},
["Flag Quest Complete: High Prospect (H) (55580) (DNT)"] = {
295759,
},
["Flag Quest Complete: Sun-Speckled Dunes (A) (55581) (DNT)"] = {
295760,
},
["Flag Quest Complete: Not All That Glitters (A) (55582) (DNT)"] = {
295761,
},
["Motor de Aceleração"] = {
295762,
},
["Flag Quest Complete: Out With the Old (A) (55583) (DNT)"] = {
295763,
},
["Motor de Acerto Crítico"] = {
295764,
},
["Flag Quest Block: Shrine of Storms Block (A) (DNT)"] = {
295765,
},
["Motor de Maestria"] = {
295767,
},
["Flag Quest Block: Shrine of the Eventide Block (A) (DNT)"] = {
295768,
},
["Flag Quest Block: Shrine of the Sea Block (A) (DNT)"] = {
295770,
},
["Flag Quest Block: Shrine of the Dawning Block (H) (DNT)"] = {
295771,
},
["Flag Quest Block: Shrine of the Sands Block (H) (DNT)"] = {
295772,
},
["Flag Quest Block: Shrine of Nature Block (H) (DNT)"] = {
295774,
},
["Lança d'Água"] = {
295779,
295799,
295808,
},
["Iniciar Evento de Duelo"] = {
295780,
},
["Kyrian Prisoner - Visibility and Conversation"] = {
295782,
305478,
},
["Post TRC Conversation"] = {
295784,
},
["[DNT] Beam Tracker"] = {
295789,
},
["[DNT] Beam Tracker Cancel"] = {
295790,
},
["Inversão"] = {
295791,
304872,
394584,
396011,
},
["Alliance Introduction (DNT)"] = {
295792,
},
["Jogar Isca"] = {
295793,
},
["Isquinha"] = {
295794,
296017,
300479,
377850,
},
["[DNT] Beacon Participation"] = {
295797,
295798,
},
["Frozen Blood Energize"] = {
295800,
},
["Pré-ocultamento de Interface"] = {
295801,
},
["[DNT] Credit - Beacon 01"] = {
295802,
},
["Frozen Blood Power Burn"] = {
295803,
},
["Energizar Sangue Venenoso"] = {
295804,
},
["Queimar Poder do Sangue Venenoso"] = {
295805,
},
["Cena Cancelada, Ativar Tudo"] = {
295806,
},
["Acúmulo Nímbico"] = {
295809,
},
["Corroded Coilbearer Visual"] = {
295813,
},
["Cisão Psicótica"] = {
295814,
295815,
295817,
295819,
295821,
295829,
295831,
295908,
295909,
301068,
301106,
301112,
301113,
},
["Raio Eletrocutor"] = {
295818,
396313,
},
["Corroded Coilbot Visual"] = {
295820,
},
["Pulso Condutor"] = {
295822,
},
["Post Intro Conversation"] = {
295824,
315773,
318334,
318432,
},
["Corrente Arquejante"] = {
295825,
298413,
298421,
303440,
303441,
305048,
305857,
307167,
307224,
448249,
456027,
},
["Mudança de Fase do Controle da Aliança"] = {
295830,
},
["Mudança de Fase do Controle da Horda"] = {
295832,
},
["Braseiro da Luz"] = {
295833,
},
["Força Vital Condensada"] = {
295834,
295836,
295837,
295838,
295839,
295892,
299312,
299313,
299314,
299315,
299354,
299357,
302352,
},
["Espeto de Azerita"] = {
295835,
295856,
302555,
},
["Guardião de Azeroth"] = {
295840,
295841,
295843,
295855,
299355,
299358,
300091,
300566,
302335,
302337,
303347,
303349,
},
["Post Grizzek Conversation"] = {
295847,
},
["[DNT] Credit - Beacon 02"] = {
295848,
},
["[DNT] Credit - Beacon"] = {
295849,
},
["Post Iggy Conversation"] = {
295853,
},
["Concha de Muda"] = {
295858,
},
["Velocidade do Demolidor"] = {
295859,
296979,
},
["Ghost Chains (DNT)"] = {
295864,
},
["Armas do Demolidor"] = {
295865,
304865,
},
["Explosivo de Azerita"] = {
295867,
295869,
295870,
},
["Uma provação de dar pena - Atualizar Interações"] = {
295868,
},
["Guarda de Escolta"] = {
295876,
},
["Coleta"] = {
295877,
314724,
320827,
320847,
320848,
321890,
324033,
328639,
333938,
333989,
335400,
410726,
410809,
411996,
421886,
433042,
},
["Summon Bag of Cloth (DNT)"] = {
295880,
},
["Autopassiva de Simulação do Carniçal Revivido"] = {
295881,
},
["Totem do Ocultamento"] = {
295885,
},
["Kyrian Escort - Visibility and Conversation"] = {
295886,
},
["Intro - Neri Go Home"] = {
295890,
},
["Fim de Neri"] = {
295891,
},
["[DNT] Push Scarab Loot"] = {
295905,
},
["Tormenta Antiga"] = {
295907,
295916,
295920,
295921,
296341,
296342,
300307,
},
["Play Scene Meet Other Faction (Horde)"] = {
295910,
},
["Ping Chromie"] = {
295913,
},
["[DNT] Emerge"] = {
295917,
296603,
315358,
317432,
410131,
455650,
1213245,
1314959,
1314992,
},
["Laughing Skull Mask Visual"] = {
295918,
},
["Ratos!"] = {
295929,
295930,
},
["Cancel Conversationl [DNT]"] = {
295936,
295937,
296494,
296496,
298342,
298464,
303676,
},
["Raio de Aniquilação"] = {
295939,
296043,
303246,
},
["Ratoeiras"] = {
295942,
295943,
295944,
},
["Lição do Clarividente"] = {
295948,
},
["Fluido Coruscasca"] = {
295949,
},
["Marcador de Caminhada Temporal de Warlords"] = {
295950,
1214658,
},
["[DNT] Wave Event Participation"] = {
295955,
295956,
},
["[DNT] Credit - Seal the Tomb"] = {
295958,
},
["Purificar Área"] = {
295960,
386635,
412601,
},
["Twilight Credit"] = {
295961,
296242,
},
["Égide Esfacelante"] = {
295963,
298391,
308204,
},
["Miasma Peculiar"] = {
295965,
295967,
298393,
308201,
},
["Killing Time - Begin Boss Fight (DNT)"] = {
295968,
},
["Fantom Protetor"] = {
295969,
295971,
},
["Destruir Tomo"] = {
295970,
},
["Expedition Gyrocopter - Exit at Start"] = {
295972,
},
["Piercing Gaze of N'Zoth [DNT]"] = {
295975,
},
["Brush With Death - Scene Begin Setup (DNT)"] = {
295977,
},
["Eco de Azeroth"] = {
295978,
295980,
},
["Brush With Death - Client Scene Cover Spell (DNT)"] = {
295979,
},
["Remove Summon Aura [DNT]"] = {
295981,
},
["Soldando"] = {
295982,
295984,
},
["Remove Taxi Aura [DNT]"] = {
295986,
},
["Parafusos de Tonque"] = {
295989,
295990,
},
["Poder Claudicante"] = {
295991,
355802,
},
["Starting [DNT]"] = {
295993,
},
["Kill Credit: Chum collected"] = {
295996,
},
["Coroa da Obstinação"] = {
295997,
308203,
},
["Obstinação"] = {
295998,
385427,
},
["Delírio Cáustico"] = {
295999,
296014,
296015,
},
["Expedition Gyro Copter - Exit at End"] = {
296002,
},
["Bênção da Revoada Dragônica Vermelha"] = {
296008,
297204,
},
["Pegar Táxi"] = {
296009,
},
["[DNT] Fire Effect"] = {
296010,
313235,
},
["Pavor Maníaco"] = {
296012,
296018,
296021,
296022,
302504,
},
["[DNT] Fire Tracker"] = {
296013,
},
["[DNT] Ship Burned"] = {
296016,
296058,
},
["Seam Stress - Delormi Freed Phase Aura (DNT)"] = {
296020,
},
["Pulso de Aniquilação"] = {
296025,
},
["Clima Chuvoso"] = {
296026,
},
["Recarregar Cristal"] = {
296027,
},
["Blitz do Conquistador"] = {
296033,
296438,
},
["Arconte da Justiça"] = {
296034,
296441,
},
["Invocar Armamentos"] = {
296035,
296440,
},
["Carapaça Guardiã"] = {
296036,
296038,
296104,
299542,
310425,
310442,
310443,
312130,
313001,
},
["Golpe Arrebatador"] = {
296040,
296437,
},
["Step 1 Move 1 (grudging)"] = {
296041,
},
["Step 1 Move 1 (Diplomatic) [DNT]"] = {
296044,
},
["Step 1 Move 1 (Prideful) [DNT]"] = {
296045,
},
["Step 1 Move 1 (Warning) [DNT]"] = {
296046,
},
["A Maré Ascendente"] = {
296050,
296059,
296062,
296065,
296067,
299514,
299515,
299516,
299517,
299523,
299878,
299879,
},
["Fundação da Justiça"] = {
296053,
},
["Pulso das Trevas"] = {
296078,
296085,
303971,
303972,
303978,
328137,
437025,
437476,
437489,
437533,
441395,
441885,
},
["Asas da Justiça"] = {
296079,
},
["Artífice do Tempo"] = {
296081,
296089,
296091,
296102,
296103,
299506,
299507,
299508,
299509,
299518,
299519,
299885,
299887,
},
["Golpe Revigorante"] = {
296082,
},
["[DNT] Speed Up"] = {
296083,
},
["Fratura Mental"] = {
296084,
},
["Aprender a Empunhar Duas Armas"] = {
296088,
},
["[DNT] Summon Adds 01"] = {
296090,
},
["Ressonância: Perseverança do Judicante"] = {
296092,
},
["Cosmético - Aura de Pesadelo"] = {
296093,
},
["Paralisação"] = {
296094,
299882,
299883,
},
["Redimir Espírito"] = {
296097,
},
["Evocar Espírito Torturado"] = {
296099,
},
["Vestuário da Elise Mirestela"] = {
296100,
},
["Receber Escudo Torreão Atrasado"] = {
296107,
},
["Receber Escudo Torreão"] = {
296108,
},
["Teleporte para Gnomecan (Baía do Prospecto)"] = {
296111,
},
["Bota Velha Pesada"] = {
296112,
296113,
},
["Pancada de Bota"] = {
296114,
},
["Sanidade em Risco"] = {
296115,
},
["Vestuário do Reno Jackson"] = {
296116,
},
["Inimigo Poderoso - Visibilidade e Conversa"] = {
296117,
},
["Shade Boss 01 - Visibility and Conversation"] = {
296118,
},
["Teleporte para Porto de Zandalar (Sub de Gnomecan)"] = {
296119,
},
["Lançamento Natural (Omni)"] = {
296121,
420836,
},
["Rede de Pesca Emaranhada"] = {
296122,
296123,
},
["Potencialização Esmeralda"] = {
296126,
298161,
},
["Ressonância: Envolvimento do Judicante"] = {
296127,
},
["Golpe Duradouro"] = {
296129,
},
["Ressonância: Maestria do Judicante"] = {
296132,
},
["Asas Esmagadoras"] = {
296133,
},
["Boss Spawn - Sound Only"] = {
296134,
319958,
319959,
319960,
344970,
},
["Poço da Existência"] = {
296136,
296138,
296184,
296192,
296193,
298305,
298346,
298348,
298349,
299524,
299526,
299527,
299528,
299530,
299935,
299936,
},
["Coletor de Metal Raro"] = {
296137,
},
["Feixe de Defesa"] = {
296139,
},
["Coração de Terremoth"] = {
296140,
347975,
},
["Conhecimento sobre Mortalidade"] = {
296141,
},
["Jazida de Osmenita"] = {
296143,
296144,
296145,
},
["Depósito de Osmenita"] = {
296147,
296148,
296149,
},
["Impacto de Ventilação"] = {
296150,
299957,
299960,
299961,
299962,
299994,
301079,
301083,
301084,
301087,
301094,
301096,
301098,
301099,
301104,
301107,
301110,
301115,
301116,
301118,
301120,
},
["Lança Vingativa"] = {
296151,
},
["Ressonância: Vontade do Imperador"] = {
296152,
},
["Circle Test"] = {
296153,
},
["Lança Veloz"] = {
296156,
},
["Lança Investidora"] = {
296157,
},
["Ressonância: Malevolência do Imperador"] = {
296160,
},
["Lança Curadora"] = {
296161,
},
["Puxando Alga Marinha"] = {
296164,
},
["Míssil de Metal Raro 3"] = {
296165,
},
["Recarga de Tutorial de Hearthstone"] = {
296166,
},
["Feixe de Algas Marinhas"] = {
296167,
},
["kramer test spell2 - crit buff"] = {
296168,
},
["Lança Anímica"] = {
296170,
},
["Míssil de Metal Raro (Peças Sobressalentes) 1"] = {
296171,
},
["General Trigger 17 to Dogs [DNT]"] = {
296173,
},
["Arremessar Fruto"] = {
296174,
1249627,
},
["Carregar Barril (Azerita) Ajoelhado"] = {
296175,
},
["Investida do Fogo"] = {
296177,
},
["Investida Evasiva"] = {
296179,
},
["Carregar Azerita Ajoelhado"] = {
296180,
},
["Investida Cintilante"] = {
296181,
},
["Ressonância: Caminho do Conquistador"] = {
296183,
},
["Investida Esquadrinhante"] = {
296185,
},
["Ferocidade do Executor"] = {
296186,
},
["Míssil de Metal Raro 1"] = {
296187,
296311,
},
["Carregar Pilha de Bombas Ajoelhado"] = {
296188,
},
["Bissecção de Vitalidade"] = {
296190,
},
["Carregar Jaka'Colas Ajoelhado"] = {
296191,
},
["Carregar Motor (Horda de Ferro) Ajoelhado"] = {
296194,
},
["Mochila Voadora (Sem Chamas)"] = {
296196,
},
["Tonificação"] = {
296197,
296200,
296201,
299529,
299932,
299933,
302119,
},
["Mochila Voadora (Só Chamas)"] = {
296198,
},
["Cancel All Carry Auras"] = {
296205,
},
["Cintilação de Escama Angelical"] = {
296206,
},
["Semente de Eonar"] = {
296207,
296211,
296212,
299939,
299940,
305500,
},
["Essência do Coração"] = {
296208,
298554,
},
["Robô Sentinela"] = {
296215,
296218,
296219,
296227,
296443,
296445,
296446,
},
["Acionar Robô Sentinela"] = {
296216,
296444,
},
["Explosão Laranja"] = {
296222,
},
["Condutor de Vitalidade"] = {
296223,
296225,
296228,
296229,
296230,
296232,
296233,
299550,
299551,
299552,
299554,
299559,
299560,
299951,
299954,
299955,
299958,
299959,
303460,
303463,
303472,
304722,
314008,
314018,
314022,
},
["Explosão Verde"] = {
296224,
},
["Suco"] = {
296226,
},
["Condutor de Vitalidade (não utilizado)"] = {
296231,
},
["Color Hater Attacker Ping"] = {
296236,
},
["Odiador de Cores Ataca Jogador"] = {
296237,
},
["Descompactado"] = {
296239,
},
["Colisão do Caçador-assassino"] = {
296244,
},
["Runatormenta"] = {
296245,
},
["Coletar Peçonha"] = {
296246,
},
["Tambor (Zandalari)"] = {
296248,
},
["Teleporte para Floresta do Crepúsculo"] = {
296251,
},
["Tocha Rutilume"] = {
296252,
},
["Severed Thread - Conversation 01 (DNT)"] = {
296253,
},
["Toxina de Dracolisco"] = {
296254,
296897,
},
["Empurrão de Dá uma ajudinha, irmão?"] = {
296256,
},
["Abertura do Reino do Medo"] = {
296257,
},
["Large Tesla Coils Area Trigger and Periodic"] = {
296258,
},
["Hackear"] = {
296260,
},
["Totem de Purificação"] = {
296265,
},
["Severed Thread - Conversation 02 (DNT)"] = {
296268,
},
["Severed Thread - Conversation 03 (DNT)"] = {
296269,
},
["Encanto do Espelho"] = {
296271,
296273,
},
["Choque de Chefe"] = {
296272,
},
["Evocar Pronk"] = {
296274,
},
["Ressonância: Versatilidade da Arconte"] = {
296277,
},
["Teleporte Anti-invasores"] = {
296279,
},
["Arconte Infinito"] = {
296280,
},
["Arconte Fulgurante"] = {
296282,
},
["Evocar Elementais Corrompidos"] = {
296283,
296293,
296312,
},
["Arconte Durável"] = {
296284,
},
["Botão de Evocar"] = {
296285,
},
["Play Scene To Announce Boss Fight Start"] = {
296287,
},
["Arconte Furioso"] = {
296288,
},
["Acúmulo de Raiva"] = {
296289,
},
["Ressonância: Voo da Arconte"] = {
296290,
},
["Abraço da Justiça"] = {
296291,
},
["Bordoada"] = {
296297,
},
["Chapéu Maravilhoso do Murloko"] = {
296301,
296435,
},
["Aprender Varinhas"] = {
296302,
},
["Hunter-Killer Arena Visual"] = {
296304,
},
["Lasca Prismática"] = {
296307,
},
["Ejetar!!"] = {
296308,
},
["Alma Prismática"] = {
296309,
},
["Célula de Ânima Saqueada"] = {
296316,
},
["Em Busca da Perfeição"] = {
296320,
296321,
296322,
296324,
296330,
299367,
299369,
309447,
},
["Ativar Detonador Ômega"] = {
296323,
},
["Visão da Perfeição"] = {
296325,
296326,
296327,
296328,
297736,
297737,
297738,
297739,
297745,
297866,
297868,
297869,
298084,
298130,
299296,
299297,
299298,
299299,
299368,
299370,
302585,
302656,
302657,
303342,
303344,
303345,
304185,
},
["Cancelar Ira"] = {
296329,
},
["Claridade Lunar"] = {
296334,
296475,
},
["Alerta e Desconfiado"] = {
296336,
},
["Large Tesla Coil - Nearby Player Visual"] = {
296339,
},
["Subjugar Espírito"] = {
296355,
},
["Uivo de Fúria"] = {
296356,
},
["Maintain Summon Guardian - Avatar of Sacrifice (DNT)"] = {
296357,
},
["Patrulhando o Palácio"] = {
296360,
},
["Subjugar Essência"] = {
296365,
},
["Totem of Concealment Trigger [DNT]"] = {
296370,
},
["Subjugar Alma"] = {
296372,
296374,
},
["Maintain Summon Guardian - Avatar of Oblivion (DNT)"] = {
296376,
},
["Maintain Summon Guardian - Avatar of Bloodshed (DNT)"] = {
296377,
},
["Post Duel Conversation [DNT]"] = {
296378,
296689,
},
["Maintain Summon Guardian - Avatar of Bloodguard (DNT)"] = {
296379,
},
["Award PvP Participation Currency 500"] = {
296381,
},
["Barra de Energia da Bobina de Tesla Grande"] = {
296382,
},
["Carga da Barra de Energia da Bobina de Tesla Grande"] = {
296384,
},
["Receptor de Rádio Criptografado"] = {
296386,
},
["Rádio Descartável"] = {
296387,
},
["Aprimoramento Eletroatordoante"] = {
296390,
},
["Play Exit RTC (horde) [DNT]"] = {
296394,
},
["Sifão de Portal"] = {
296395,
296402,
296406,
},
["[DNT] Ship Burned Tracker"] = {
296397,
},
["[DNT] Check Ships"] = {
296403,
},
["[DNT] Raider Ships Participation"] = {
296404,
296405,
},
["[DNT] Credit - Raider Ships Burned"] = {
296407,
},
["Aparição da Tempestade"] = {
296408,
},
["Kill Credit - Visitor 3 - Clue"] = {
296409,
296519,
296520,
296521,
},
["Evocar Dom Finlei Mrrggltone"] = {
296410,
296411,
},
["Aura da Visão Dupla"] = {
296412,
},
["Evocar Sentinela Pinassangre"] = {
296416,
},
["Arcanado"] = {
296419,
296421,
304068,
304070,
},
["Evocar Hidromante Pinassangre"] = {
296425,
},
["Estouro Arcanado"] = {
296428,
296430,
296449,
},
["Está Ficando Bonito"] = {
296429,
},
["Evocar Caranguejo"] = {
296431,
361043,
373504,
},
["Alfanjes"] = {
296436,
},
["Banho do Caos"] = {
296439,
},
["Abraço dos Loas"] = {
296451,
},
["Perseguição Voraz"] = {
296452,
402914,
403039,
426662,
426663,
},
["Sumir de Vez"] = {
296454,
341907,
341918,
},
["Armadilha de Rajada"] = {
296459,
296460,
296462,
296506,
296508,
296509,
300098,
},
["Greasemonkey Skysneaker - Player (Reverse Cast)"] = {
296461,
},
["Cavalgar Espiacéu Taca-graxa"] = {
296463,
},
["Relé de Reforço"] = {
296464,
299937,
301351,
302165,
302166,
302169,
302272,
303552,
303553,
303554,
},
["Teleporte para Porto de Zuldazar (Com Veículo)"] = {
296466,
},
["Interagir (Evocar Espiacéu Taca-graxa)"] = {
296467,
},
["Estilhaçar Coral"] = {
296470,
296471,
},
["[DNT] Growth Stages"] = {
296472,
},
["Legado do Sumo Sacerdote"] = {
296485,
313892,
},
["Alteração Binária do Clima"] = {
296486,
296574,
},
["Selecionador Definitivo"] = {
296493,
},
["Legado da Umbralâmina"] = {
296499,
313836,
},
["Legado do Grão-lorde"] = {
296502,
313843,
},
["Legado do Senhor da Batalha"] = {
296503,
313857,
},
["Legado do Matador"] = {
296504,
313821,
},
["Legado do Senhor da Morte"] = {
296507,
313850,
},
["Rastejante Sinistro"] = {
296510,
},
["Bobina de Tesla"] = {
296511,
305038,
305040,
305041,
454912,
},
["Superbomba 9000"] = {
296513,
},
["[DNT] Reality Boss FX"] = {
296516,
},
["Vida da Bateria do Robô Controlador de Área"] = {
296517,
},
["Ataque de Harpia"] = {
296526,
},
["[DNT] Credit - Sun Prophet Epaphos"] = {
296527,
},
["Teleporte de Ataque de Harpia"] = {
296528,
},
["[DNT] Credit - Menepthah the Warbringer"] = {
296529,
},
["[DNT] Credit - Kames, Blade of the Dawn"] = {
296530,
},
["Redução de Vida"] = {
296531,
},
["Detonação de N.U.C.L.E.A.R. V.2"] = {
296533,
296541,
304719,
},
["Crescimento de Coral"] = {
296534,
296554,
296555,
296556,
296569,
299584,
299689,
302858,
440424,
},
["[DNT] Credit - Minor Interact"] = {
296535,
316413,
},
["[DNT] Credit - Major Interact"] = {
296536,
316434,
},
["Standard Ghost Visual + FX"] = {
296538,
},
["Veneno Filotáctico"] = {
296539,
},
["Consumir Mente"] = {
296540,
},
["[DNT] Credit - Small Treasure"] = {
296542,
319591,
},
["[DNT] Credit - Large Treasure"] = {
296543,
},
["Armadura de Casco Cônica"] = {
296547,
},
["Imp Despawn"] = {
296557,
},
["Geração de Diabrete"] = {
296558,
},
["Estática Aderente"] = {
296560,
},
["Macular Solo"] = {
296561,
},
["Escudo do Poder"] = {
296571,
},
["Destroying Tumor Credit"] = {
296572,
},
["PvP Rune Rejuv Visual (New)"] = {
296579,
},
["Summon Rejuv Power Up"] = {
296580,
},
["PvP Rune Berserking Visual (New)"] = {
296582,
},
["PvP Rune Speed Visual (New)"] = {
296583,
},
["Summon Berserking Power Up"] = {
296584,
},
["Summon Speed Power Up"] = {
296585,
},
["PvP Rune Haste Visual (New)"] = {
296588,
},
["PvP Rune Defense Visual (New)"] = {
296589,
},
["Pronto para Partir"] = {
296590,
},
["Summon Haste Power Up"] = {
296591,
},
["Summon Defense Power Up"] = {
296592,
},
["Expresso do Tubarão Baleia"] = {
296594,
305379,
},
["CAREK-371"] = {
296595,
296597,
},
["[DNT] Rumbling Earth"] = {
296604,
296619,
},
["Tambor (Hobgoblin)"] = {
296605,
},
["Update Phases - The Stuff Dreams Are Made Of"] = {
296612,
297205,
303386,
313503,
},
["Purificando Estilhaços"] = {
296615,
},
["[DNT] Check Scorplings"] = {
296616,
},
["Cosmetic - Stand and Drink Breakable (Zandalari Bottle)"] = {
296617,
},
["Cancel Cleansing Shards Aura"] = {
296618,
},
["Gral Entra"] = {
296621,
},
["Gancho das Profundezas"] = {
296623,
},
["Peneira"] = {
296624,
},
["[DNT] Ping Device"] = {
296628,
},
["Teleporte para Gnomecan (Submarino da Horda)"] = {
296630,
},
["Enforcer Aura"] = {
296634,
},
["Montagem"] = {
296635,
298060,
299619,
307281,
360521,
366956,
370297,
370298,
370299,
401085,
405896,
1214328,
1214329,
},
["Destroying Statue Credit"] = {
296638,
},
["Puxando Vinha"] = {
296639,
381850,
412032,
1288383,
},
["Projétil de Pedra Rúnica"] = {
296640,
},
["Feixe de Cipó de Açoitadeira"] = {
296642,
413987,
429600,
441534,
},
["Manchas de Açoitadeira"] = {
296643,
414141,
430012,
1270904,
1271190,
},
["Acionar Robô Controlador de Área"] = {
296645,
302167,
304805,
304859,
304861,
},
["Flutuabilidade"] = {
296648,
},
["Controlando Vigia"] = {
296649,
296652,
},
["Sumindo"] = {
296651,
},
["Aprimorar (Rápido)"] = {
296655,
},
["Aprimorar (Lento)"] = {
296656,
},
["Interagir (Ir de Mochila Voadora à Praia)"] = {
296657,
297451,
},
["Mochila Voadora (Com Chamas)"] = {
296658,
},
["Cancelar: Mochila Voadora (Com Chamas)"] = {
296659,
},
["Onda Sinuosa"] = {
296662,
296671,
296688,
296913,
404819,
404821,
404829,
404830,
},
["Mover Barra"] = {
296666,
},
["Lei Vanguardista"] = {
296667,
},
["Membro Espreitador"] = {
296669,
296670,
296674,
},
["Loyalist Post Duel Conversation [DNT]"] = {
296672,
},
["Stage 5 Area Trigger [DNT]"] = {
296675,
},
["Stage 5 Area Trigger Cancel [DNT]"] = {
296676,
},
["Teleporte para Voragem"] = {
296681,
},
["Teleportar para Fora da Voragem"] = {
296682,
},
["Ressonância: Passo Estilhaçante"] = {
296683,
},
["Julgamento Ígneo"] = {
296684,
},
["Mochila Voadora (Com Chamas - Lançar do Veículo)"] = {
296685,
},
["Cancel: Jetpack (With Flames - Cast From Vehicle)"] = {
296686,
},
["Interagir (Ir de Mochila Voadora ao Submarino)"] = {
296690,
},
["Jailer Boss 02 - Visibility and Conversation"] = {
296694,
},
["Shade Boss 02 - Visibility and Conversation"] = {
296695,
},
["Tremor Reverberante"] = {
296698,
},
["Rajada de Borrasca"] = {
296701,
304098,
},
["Conflagração Sagrada"] = {
296702,
},
["Separação de Poder"] = {
296704,
296716,
},
["8.2 Junkyard Dungeon - Teleport Effect"] = {
296719,
},
["Interagir (Evocar Disco do Guardião)"] = {
296720,
},
["Disco do Guardião"] = {
296721,
},
["Guiar Veículo - Disco do Guardião"] = {
296722,
},
["[DNT] Solar Channel Omni"] = {
296723,
},
["Telonis' Prized Leather - Aggressive Faction (DNT)"] = {
296724,
},
["Trombada de Craca"] = {
296725,
},
["Coral Cortante"] = {
296726,
296752,
302534,
},
["[DNT] Solar Channel Directed"] = {
296727,
},
["Sheza's Prized Leather - Aggressive Faction (DNT)"] = {
296728,
},
["Erupção Venenosa"] = {
296729,
296732,
391539,
391611,
391617,
},
["Teleporte: Pico do Pináculo"] = {
296730,
297103,
},
["Sistema de Defesa da Bobina de Tesla"] = {
296731,
},
["Curar Geomante"] = {
296749,
},
["Desmontar Peixe"] = {
296750,
},
["Ultrapassar os Limites"] = {
296755,
},
["Destruidor de Sanidade"] = {
296756,
},
["Aprimorar Item"] = {
296758,
297032,
301701,
301772,
306008,
306011,
306012,
},
["Falcão Tocado pelo Sol"] = {
296759,
},
["Canalizar Coração"] = {
296760,
296761,
296763,
296765,
296766,
296776,
298076,
},
["Balance of Power"] = {
296767,
296768,
},
["Tentáculos Sopesados"] = {
296769,
296854,
296857,
296873,
},
["Lançamento de Arpão"] = {
296770,
},
["Play RTC: MOTHER, Magni and the Dragons"] = {
296771,
296772,
},
["Reproduzir RTC: Comemoração de Magni"] = {
296773,
296775,
305263,
305264,
},
["Conduíte Arcano"] = {
296774,
297938,
301647,
301648,
},
["Ira do Rei Sol"] = {
296778,
321866,
},
["Escolhido do Rei Sol"] = {
296779,
},
["Evocar Yu'lon"] = {
296783,
},
["Summon Mechaspider - Test Drive"] = {
296787,
},
["Mecaciclo Modelo W"] = {
296788,
304162,
},
["Cancel Mechaspider - Test Drive"] = {
296789,
},
["Sapatos de Montaria Infláveis"] = {
296790,
296863,
299971,
301413,
},
["Favor de Chi-Ji"] = {
296793,
299726,
},
["Chamas da Esperança"] = {
296794,
426958,
429604,
429633,
436975,
},
["Fila"] = {
296796,
306470,
306471,
306473,
1305941,
1305942,
},
["Loucura: Medo do Escuro"] = {
296798,
},
["Olhar do Zeloso"] = {
296799,
},
["Módulo de Aprisionamento N.U.C.L.E.A.R."] = {
296801,
296803,
},
["Evocar Chi-Ji"] = {
296802,
},
["Estandarte de Batalha dos Ramkahen"] = {
296804,
296806,
296808,
},
["Toxinas Territoriais"] = {
296807,
296812,
296836,
296853,
},
["Loucura: Medo de Morrer"] = {
296809,
},
["Titanic Forging - Check Demon Creator Range (DNT)"] = {
296811,
},
["Titanic Forging - Periodic Demon Creator Range Check (DNT)"] = {
296813,
},
["Bênção da Garça"] = {
296814,
},
["Titanic Forging - Ping Despawn (DNT)"] = {
296816,
},
["Evocar Niuzao"] = {
296818,
296819,
296820,
},
["Freio de Emergência"] = {
296825,
296826,
},
["[DNT] Sealing Tomb"] = {
296828,
},
["Reclamation Device Threat Aura"] = {
296830,
},
["Morte Instantânea de Si Mesmo"] = {
296832,
326096,
455323,
1253906,
1255709,
},
["Dogma Maníaco"] = {
296833,
296834,
},
["Almamorta"] = {
296835,
},
["Barda Confortável do Cavalgante"] = {
296837,
299293,
300027,
301411,
324735,
},
["Pompa"] = {
296840,
},
["Check Repair Cost (DNT)"] = {
296843,
},
["Engrenagem Consertada"] = {
296845,
},
["Aura Opressora"] = {
296846,
296847,
},
["Veredito Fanático"] = {
296850,
296851,
296852,
},
["Mechagon - Mechaspider Tracking Aura"] = {
296858,
},
["Remove a Stack of Mechagon- Mechaspider Tracking Aura"] = {
296859,
},
["Leitura de Texto"] = {
296862,
},
["Esconderijo do Gasganete"] = {
296867,
},
["Acelerar Crescimento"] = {
296868,
},
["Kill Credit - Brake"] = {
296869,
},
["Erupção de Crescimento"] = {
296870,
},
["Estase Crepuscular"] = {
296871,
300648,
},
["Start Move Event [DNT]"] = {
296872,
},
["Evocar Skaggit"] = {
296878,
296917,
299857,
},
["Evocar Zé Marreta"] = {
296879,
297554,
299859,
},
["Evocar Engenheira Taca-graxa 1"] = {
296880,
},
["Evocar Engenheira Taca-graxa 2"] = {
296881,
},
["Evocar Engenheiro Taca-graxa 3"] = {
296882,
},
["Entrou no Cofre"] = {
296883,
},
["Cosmetic - Attack1H (Target Parry)"] = {
296885,
1213247,
1253041,
},
["Personal Clone Desummon (DNT)"] = {
296889,
},
["Generic Ping Current Target (Same Creator)"] = {
296891,
},
["Generic Ping Current Target (Same Creator) - Throw Dynamite"] = {
296893,
},
["Poder Liberto"] = {
296894,
302465,
349918,
},
["Shell Game Chest Aura"] = {
296899,
},
["Place Wood Cover (DNT)"] = {
296919,
},
["Cosmetic - Reading Blueprint Breakable"] = {
296922,
},
["Abrir Câmaras do Crescimento"] = {
296923,
},
["Cosmetic - Using Microscope Breakable (Goblin Female)"] = {
296924,
},
["Ebulição Eufórica N.U.C.L.E.A.R."] = {
296925,
296927,
296928,
},
["Azerita Arqueante"] = {
296930,
296938,
296939,
296940,
296941,
296942,
296943,
296944,
297229,
},
["[DNT] Test Set - Alliance Banner"] = {
296932,
},
["[DNT] Dragon Flight"] = {
296934,
},
["[DNT] Test Set - Alliance Accessory Right"] = {
296936,
},
["[DNT] Test Set - Alliance Accessory Left"] = {
296937,
},
["Generic Ping AOE 100 (Same Creator)"] = {
296945,
},
["Holograma Materializado"] = {
296946,
},
["[DNT] Test Set - Alliance Accessory Back"] = {
296948,
},
["[DNT] Test Set - Horde  Banner"] = {
296949,
},
["[DNT] Test Set - Horde Accessory Right"] = {
296950,
},
["[DNT] Test Set - Horde Accessory Left"] = {
296951,
},
["[DNT] Test Set - Horde Accessory Back"] = {
296953,
},
["[DNT] Test Set - Rogue Accessory Right"] = {
296960,
},
["Arcanismo Latente"] = {
296962,
296971,
305190,
},
["Tinta Condutora"] = {
296963,
296964,
302491,
302565,
302597,
},
["Clear Shell Aura"] = {
296965,
},
["Potencializar Forja"] = {
296966,
296968,
296998,
296999,
297009,
300966,
301199,
301200,
304967,
304968,
422939,
},
["Warning"] = {
296969,
},
["Evocar Escornante"] = {
296977,
300562,
},
["Ferir Alma"] = {
296978,
},
["[DNT] Test Set - Rogue Accessory Back"] = {
296980,
},
["Brinquedo"] = {
296982,
296989,
},
["Criar Brinquedo"] = {
296984,
},
["Brinquedo na Boca"] = {
296985,
300563,
},
["Evocar Brinquedo"] = {
296986,
},
["Sumir com Tudo"] = {
296987,
445908,
},
["Pegar Brinquedo"] = {
296991,
},
["[DNT] Ping Kirin Tor 1"] = {
296993,
},
["[DNT] Ping Kirin Tor 2"] = {
296994,
},
["[DNT] Ping Kirin Tor 3"] = {
296995,
},
["[DNT] Ping Kirin Tor BOSS"] = {
296996,
},
["[DNT] Test Set - Rogue  Banner"] = {
296997,
},
["[DNT] Test Set - Fishing Banner"] = {
297004,
},
["[DNT] Ping Sparring Targets"] = {
297005,
},
["Procurando Civis"] = {
297006,
},
["[DNT] Ping Kalec 1"] = {
297008,
},
["Teleporte para Silithus"] = {
297010,
301590,
301591,
316727,
321713,
321714,
460271,
},
["Ir Para Outro Lugar"] = {
297011,
},
["Devastado"] = {
297012,
313985,
1304948,
},
["Prender à Realidade"] = {
297013,
},
["Grito do Escamaligna"] = {
297016,
},
["Corrente de Sofrimento Partida"] = {
297022,
},
["Corrente de Sofrimento"] = {
297023,
297036,
297038,
297104,
305188,
},
["Eco da Alma"] = {
297024,
297025,
297026,
297028,
297031,
},
["Olho Perfurante"] = {
297027,
},
["Battle Ring Robot Defeated Credit"] = {
297029,
297030,
},
["Orbe da Morte"] = {
297041,
297046,
297047,
297111,
},
["Refeição Alimentadora Nutritiva de Geração Otimizada"] = {
297048,
297105,
297106,
297107,
},
["Evocar Tempestinhas"] = {
297049,
297062,
},
["Evocar Tempestinha"] = {
297052,
304193,
389877,
},
["Start RP Event [DNT]"] = {
297055,
298338,
298344,
},
["Rp Done Credit"] = {
297056,
298340,
},
["Estátua de Marfim"] = {
297060,
},
["Olho de Theras"] = {
297061,
},
["Elixires de Slen"] = {
297067,
},
["Criar Diagrama de Núcleo de Força"] = {
297068,
},
["[DNT] Test Set - Fishing Accessory Back"] = {
297069,
},
["[DNT] Test Set - Fishing Accessory Right"] = {
297071,
},
["Suprimir os Fracos"] = {
297072,
297073,
297076,
},
["Caldeirada Aromática"] = {
297074,
297075,
297077,
},
["Big Meca do Meca Donaldo"] = {
297078,
297079,
297080,
},
["Batata Canoa Assada"] = {
297081,
297082,
297083,
},
["Risole Frito no Abi'sal"] = {
297084,
297085,
297086,
},
["Carnisseca"] = {
297087,
297088,
297089,
},
["Sela-quedas"] = {
297090,
300031,
301409,
},
["[DNT] Test Set - Fishing Accessory Left"] = {
297094,
},
["[DNT] Test Set - Rogue Accessory Left"] = {
297101,
},
["[DNT] Blue Dragon"] = {
297102,
},
["Sangue do Inimigo"] = {
297108,
297120,
297122,
297969,
297970,
297971,
298182,
298183,
298273,
298277,
299039,
},
["[DNT] Phase Shift"] = {
297109,
297112,
1239683,
1297368,
},
["Balanço de Tela em Si"] = {
297110,
368230,
1275674,
1304446,
},
["Proteção de Poder"] = {
297113,
297306,
299178,
300551,
300828,
300829,
},
["[DNT] Green Dragon"] = {
297123,
},
["[DNT] Purple Dragon"] = {
297124,
},
["[DNT] Red Dragon"] = {
297125,
},
["[DNT] Ping Kalec 2"] = {
297129,
},
["Frenesi Vingativo"] = {
297131,
297138,
},
["Contramedida Defensiva"] = {
297133,
299428,
300996,
303941,
},
["[DNT] Ping Kalec 3"] = {
297136,
},
["[DNT] Test Set - No Banner"] = {
297141,
},
["[DNT] Test Set - No Accessory Back"] = {
297142,
},
["[DNT] Test Set - No Accessory Right"] = {
297143,
},
["[DNT] Test Set - No Accessory Left"] = {
297144,
},
["Espectador"] = {
297145,
299996,
299998,
299999,
300000,
},
["Chamado da Mãe do Bando"] = {
297149,
297151,
},
["Potencialização de Luzes"] = {
297150,
},
["Golpe do Oblívio"] = {
297153,
},
["Amuleto Abandonado"] = {
297154,
},
["Varinha do Caos"] = {
297155,
},
["Errante da Pilha de Sucata"] = {
297157,
},
["Feras das Profundezas"] = {
297158,
},
["Janela de Construção: Perfuratriz 3"] = {
297167,
},
["Efeito de Transição de Andar"] = {
297170,
},
["Atirar Amostra"] = {
297171,
},
["Mente Quase Perdida"] = {
297173,
},
["Orbe de Inversão"] = {
297175,
297180,
297182,
297183,
297186,
297188,
297189,
297191,
},
["Mente Perdida"] = {
297176,
302896,
316864,
316865,
319927,
322092,
337068,
474309,
},
["Contribuir com Peças Sobressalentes (25) - Perfuratriz 3"] = {
297179,
},
["Selando"] = {
297193,
443898,
443899,
1247800,
},
["Tapa Molhado"] = {
297194,
430149,
},
["Chama Esmeralda"] = {
297195,
},
["Cortejo Real"] = {
297196,
},
["Atendente de Bar"] = {
297197,
},
["Azerita Exposta"] = {
297201,
297203,
297206,
},
["Incineração Volátil"] = {
297202,
297213,
297245,
313271,
},
["Vincular os Ímpios"] = {
297207,
297211,
297214,
297221,
297223,
297232,
297233,
},
["Coletar Mente"] = {
297209,
},
["Evocar Elemental do Caos Inferior"] = {
297215,
},
["Contribuir com Bateria (1) - Perfuratriz 3"] = {
297216,
},
["Apoiar Poder"] = {
297217,
},
["Apoiar Magia"] = {
297218,
},
["Mente Coletada"] = {
297219,
},
["Raio Corrompido"] = {
297220,
},
["Surto da Maré"] = {
297228,
297231,
297234,
297594,
},
["Descarga Gasosa"] = {
297230,
},
["[DNT] Charge Barrier"] = {
297235,
},
["Beijo Sombrio"] = {
297236,
297268,
297271,
},
["Totem da Fome sem Fim"] = {
297237,
},
["Coral Regenerativo"] = {
297238,
302836,
302844,
302851,
302855,
},
["[DNT] Ping Barricade"] = {
297239,
},
["Mente Restaurada"] = {
297241,
305074,
313478,
},
["Estocada de Chifre"] = {
297242,
297418,
},
["Gás Residual"] = {
297244,
297252,
},
["Mente Perdida foi Coletada"] = {
297247,
},
["[DNT] AI Cast Ping"] = {
297253,
},
["Fome sem Fim"] = {
297255,
297294,
297302,
362576,
362581,
362582,
},
["Semblante da Mente Perdida"] = {
297258,
297260,
},
["Abjuração Aquática"] = {
297267,
},
["Teleporta para Silithus"] = {
297269,
297270,
},
["Fluido Luminescente"] = {
297273,
},
["Evocar Fluido Luminescente"] = {
297274,
},
["Ritual de Alexstrasza"] = {
297275,
},
["Ritual de Merithra"] = {
297276,
},
["Ritual de Kalecgos"] = {
297277,
},
["Ritual de Chifre de Ébano"] = {
297278,
},
["Cancelar Aura de Ritual"] = {
297279,
},
["Xablau Libertado"] = {
297280,
},
["Ritual de Crona"] = {
297281,
},
["Alga Marinha Grudenta"] = {
297282,
},
["Chamado do Draco Preto"] = {
297285,
},
["Protocolo de Evacuação"] = {
297286,
302460,
302493,
304218,
306465,
306466,
306552,
306553,
311020,
311036,
311042,
311043,
312522,
314000,
314916,
314917,
319828,
320174,
470828,
470830,
},
["Harmonização com Forja"] = {
297289,
},
["Vista da Mente Perdida"] = {
297291,
},
["Summon Admiral Garrick Guardian (DNT)"] = {
297295,
305596,
305660,
305661,
305749,
344382,
344383,
},
["Evocar Guardião Ruperto"] = {
297296,
298935,
},
["Evocar Guardião Brok"] = {
297297,
297298,
},
["Seta Refrescante"] = {
297303,
},
["Corrupção das Marés"] = {
297307,
},
["Roubar Vitalidade"] = {
297310,
1301641,
1301644,
},
["Bofetada do Caos"] = {
297315,
},
["Push Conversation"] = {
297317,
},
["Estouro Zeloso"] = {
297319,
297320,
297323,
},
["Estouro Violento"] = {
297325,
386477,
386478,
},
["[DNT] Flying Barriers"] = {
297328,
297329,
},
["Evocar Sentinelas"] = {
297331,
},
["Inferno Oleoso"] = {
297339,
},
["Arremessar Pedra Gigantesca"] = {
297340,
297341,
},
["[DNT] Summoned Vehicle"] = {
297342,
},
["Aura Nível 6"] = {
297343,
297474,
297507,
297604,
297634,
297675,
},
["Aura Nível 7"] = {
297344,
297475,
297508,
297605,
297635,
297676,
},
["Aura Nível 8"] = {
297345,
297476,
297509,
297606,
297636,
297677,
},
["Aura Nível 9"] = {
297346,
297478,
297510,
297607,
297637,
297678,
},
["Aura Nível 10"] = {
297347,
297479,
297511,
297608,
297638,
297679,
},
["Aura Nível 11"] = {
297348,
297480,
297513,
297609,
297639,
297680,
},
["Aura Nível 12"] = {
297349,
297481,
297514,
297610,
297640,
297681,
},
["Aura Nível 13"] = {
297350,
297482,
297515,
297611,
297641,
297682,
},
["Aura Nível 14"] = {
297351,
297483,
297520,
297612,
297642,
297683,
},
["Aura Nível 15"] = {
297352,
297484,
297521,
297613,
297643,
297684,
},
["Aura Nível 16"] = {
297353,
297485,
297522,
297614,
297644,
297685,
},
["[DNT] N'Zoth Effect"] = {
297354,
},
["Aura Nível 17"] = {
297355,
297486,
297523,
297615,
297645,
297686,
},
["Aura Nível 18"] = {
297356,
297487,
297524,
297616,
297646,
297687,
},
["Aura Nível 19"] = {
297357,
297488,
297525,
297617,
297647,
297688,
},
["Aura Nível 20"] = {
297359,
297489,
297526,
297618,
297649,
297690,
},
["Aura Nível 21"] = {
297360,
297490,
297527,
297619,
297650,
297691,
},
["Aura Nível 22"] = {
297361,
297491,
297528,
297620,
297651,
297692,
},
["Aura Nível 23"] = {
297362,
297492,
297529,
297621,
297652,
297693,
},
["Aura Nível 24"] = {
297363,
297493,
297530,
297622,
297653,
297694,
},
["Aura Nível 25"] = {
297364,
297494,
297531,
297623,
297654,
297695,
},
[" Ânima da Vida e Morte"] = {
297365,
298286,
298287,
298288,
},
["Aura Nível 26"] = {
297366,
297495,
297532,
297624,
297655,
297696,
},
["Aura Nível 27"] = {
297367,
297496,
297533,
297625,
297657,
297697,
},
["Aura Nível 28"] = {
297368,
297497,
297534,
297626,
297658,
297698,
},
["Aura Nível 29"] = {
297369,
297498,
297535,
297627,
297659,
297699,
},
["Aura Nível 30"] = {
297370,
297499,
297536,
297628,
297660,
297700,
},
["Reversão da Fortuna"] = {
297371,
339495,
339498,
},
["Reversão Maior da Fortuna"] = {
297372,
},
["Entrem em Formação"] = {
297373,
297377,
298022,
298050,
303123,
303179,
303180,
303182,
303199,
303203,
303227,
303245,
303247,
408811,
408813,
408838,
},
["Imbuir Forja do Coração"] = {
297374,
},
["Espírito da Preservação"] = {
297375,
297546,
297547,
297935,
297961,
297964,
297965,
298184,
298309,
298312,
299149,
},
["Determinação da Fortuna"] = {
297376,
},
["Cerveja Refrescante"] = {
297379,
298012,
303241,
},
["Evocar Prole"] = {
297381,
297400,
420028,
1307133,
1307135,
},
["Quebrar Fileiras"] = {
297385,
298070,
471645,
471648,
471650,
1216488,
1216489,
1216490,
},
["Preparação da Proteção Inicial"] = {
297386,
},
["Mente Largada"] = {
297387,
},
["Poça de Graxa"] = {
297389,
},
["Visão Invadida"] = {
297394,
297408,
307783,
},
["Morte e Repulsão de Trogg"] = {
297395,
},
["Lançar Granadas Loucamente"] = {
297399,
297401,
298874,
298875,
},
["Queimatador 5000"] = {
297405,
},
["Espírito Devoto"] = {
297411,
297412,
297542,
297544,
298185,
298302,
298304,
310530,
316007,
319919,
},
["Chaves dos Grilhões"] = {
297413,
},
["Não Está em Formação"] = {
297419,
},
["Fúria de Torcali"] = {
297420,
297422,
},
["Investida com Salto de Trogg"] = {
297424,
},
["Visão de Ventobravo"] = {
297427,
},
["Nadar"] = {
297428,
},
["Zagaia de Suramar"] = {
297432,
297434,
301995,
303748,
},
["Spell Visual [DNT]"] = {
297433,
},
["[DNT] Barrier Trigger"] = {
297435,
297436,
},
["Seletor de Feitiço da Lady Grimpagris"] = {
297437,
},
["Visual de Concha"] = {
297438,
},
["Concha Sem Visual"] = {
297439,
304380,
},
["Cosmético - Aura de Cerca"] = {
297441,
},
["Isca-na-vara"] = {
297445,
},
["Essência de Sopro do Dragão"] = {
297446,
},
["Dente Sugador"] = {
297447,
},
["[DNT] Phase Aura"] = {
297448,
428304,
429756,
429761,
429852,
1230336,
1230357,
1237216,
1243329,
1243330,
1248081,
1281703,
1281704,
},
["[DNT] Voluntary Dismount"] = {
297449,
297450,
297452,
297453,
},
["Espinhento"] = {
297454,
},
["[DNT] Despawn All"] = {
297462,
},
["Soldador de Contato"] = {
297463,
297467,
},
["Mochila Voadora (Com Chamas + Animações - Hobgoblin)"] = {
297464,
},
["Peguem Eles!"] = {
297465,
},
["[DNT] Abandon Ping"] = {
297468,
},
["Aura Nível 1"] = {
297469,
297501,
297599,
297629,
297661,
},
["Aura Nível 2"] = {
297470,
297503,
297600,
297630,
297669,
},
["Aura Nível 3"] = {
297471,
297504,
297601,
297631,
297670,
},
["Aura Nível 4"] = {
297472,
297505,
297602,
297632,
297671,
},
["Aura Nível 5"] = {
297473,
297506,
297603,
297633,
297674,
},
["Nelu Encontrada"] = {
297502,
},
["Linguiça Deliciosa"] = {
297517,
},
["Príncipe Erazmin Encontrado"] = {
297518,
298190,
},
["Chamas Intensas"] = {
297537,
297539,
390530,
458775,
458778,
},
["Bastão do Rei Trovão"] = {
297545,
},
["Arauto Morto"] = {
297549,
},
["Xablau Encontrado"] = {
297550,
},
["Sandel Encontrado"] = {
297552,
},
["Coleta de Peçonha"] = {
297559,
408046,
408066,
},
["Filha de Torcali"] = {
297560,
},
["Concha Externa Oculta"] = {
297561,
},
["Comer Salsicha"] = {
297563,
297963,
303240,
},
["Sentença Deferida"] = {
297564,
297566,
297578,
302645,
302651,
302674,
303117,
304128,
},
["Ring of Hostility"] = {
297568,
},
["Ethereal Transmorpher"] = {
297571,
},
["Trabalho de Murloc"] = {
297573,
},
["Presa do Terremoth"] = {
297576,
297577,
297579,
300318,
},
["Estado de Gnomecânico"] = {
297581,
},
["Cast Ice [DNT]"] = {
297583,
},
["Obedeçam ou Sofram"] = {
297585,
303124,
},
["Armamento de azerita"] = {
297587,
},
["Quadro de Unidade de Escolta"] = {
297589,
},
["Totem de Âmbar"] = {
297590,
},
["Ping Stolen Tech"] = {
297596,
297597,
},
["Resistam Sós"] = {
297648,
297656,
297672,
297673,
303121,
312811,
312824,
312826,
},
["Beliscãozinho"] = {
297662,
},
["Pinça Esmagadora"] = {
297665,
1214246,
},
["\"Smelly's Luckydo\" Phase"] = {
297667,
},
["Barra de Energia do Golpe Carregado"] = {
297689,
297701,
},
["Contribuiu com a Plataforma de Lançamento"] = {
297702,
},
["AOE Kill Credit: Launch Pads"] = {
297703,
},
["Contribuir com Peças Sobressalentes (20) - Plataforma de Lançamento 1"] = {
297704,
},
["Janela de Construção: Plataforma de Lançamento 1"] = {
297705,
},
["Contribuir com Peças Sobressalentes (20) - Plataforma de Lançamento 2"] = {
297707,
},
["Contribuir com Peças Sobressalentes (20) - Plataforma de Lançamento 3"] = {
297708,
},
["Contribuir com Peças Sobressalentes (20) - Plataforma de Lançamento 4"] = {
297709,
},
["Contribuir com Peças Sobressalentes (20) - Plataforma de Lançamento 5"] = {
297710,
},
["Contribuir com Peças Sobressalentes (20) - Plataforma de Lançamento 6"] = {
297711,
},
["Contribuir com Peças Sobressalentes (20) - Plataforma de Lançamento 7"] = {
297712,
},
["Janela de Construção: Plataforma de Lançamento 2"] = {
297714,
},
["Janela de Construção: Plataforma de Lançamento 3"] = {
297715,
},
["Janela de Construção: Plataforma de Lançamento 4"] = {
297716,
},
["Janela de Construção: Plataforma de Lançamento 5"] = {
297717,
},
["Janela de Construção: Plataforma de Lançamento 6"] = {
297718,
},
["Janela de Construção: Plataforma de Lançamento 7"] = {
297719,
},
["Algemas do Subjugante"] = {
297721,
297722,
},
["Placas de Casco do Passo Leve"] = {
297729,
299712,
301412,
},
["Mochila-foguete de Ferrúgia"] = {
297735,
1299345,
},
["Caminhante das Águas dos Pescadores"] = {
297744,
297871,
299583,
},
["Chamado de Kritch"] = {
297802,
},
["Aumentar Escore"] = {
297815,
},
["Gêiser do Caos"] = {
297819,
},
["Visgo Tóxico"] = {
297821,
297913,
298223,
},
["Void Crash [DNT]"] = {
297824,
297827,
297828,
297830,
},
["Esmagamento Bobinado"] = {
297825,
297826,
},
["Centelha Potente"] = {
297831,
297832,
297836,
297851,
301947,
301949,
304047,
},
["Ferramentas Encantadas de Ladrões"] = {
297833,
},
["Onda Tóxica"] = {
297834,
},
["Limpar a Carne"] = {
297837,
297839,
388952,
388953,
},
["Confrontando a Loucura"] = {
297838,
},
["Harmonizado com o Caos"] = {
297840,
},
["Adjuração"] = {
297842,
297848,
303166,
},
["Confrontar a Loucura"] = {
297845,
},
["Evocar P.U.L.A.²"] = {
297847,
},
["Orbis Cristallum"] = {
297849,
},
["Disparo de Sucata Incandescente"] = {
297853,
297855,
},
["Evocar Canhão de Sucata"] = {
297856,
},
["Projétil de Sucata"] = {
297858,
},
["Pipocador da Xique-xique"] = {
297860,
297974,
},
["Onda de Adrenalina"] = {
297863,
},
["Círculo Pontilhado"] = {
297864,
297865,
},
["Pensa Rápido!"] = {
297867,
297881,
},
["Evocar Ub3r-bobina"] = {
297870,
},
["Pronto para Pegar"] = {
297874,
},
["Enxerto de Mobius"] = {
297876,
297877,
297878,
298838,
},
["Evocar Carníferas"] = {
297879,
},
["Energia Efervescente"] = {
297882,
297883,
297899,
},
["Aura de Fase da estrada"] = {
297888,
},
["Treinamento do Filhote"] = {
297889,
},
["Arremesso de Esponja"] = {
297894,
},
["Coração Amaldiçoado"] = {
297898,
297900,
297907,
342239,
342252,
343416,
343421,
},
["Spray Desinfetante"] = {
297901,
297904,
298133,
},
["Final Decree Visual"] = {
297905,
},
["Naga Escondida"] = {
297906,
},
["Testemunhar Ataque"] = {
297908,
},
["Stand Alone Decree Visual"] = {
297915,
},
["Obey or Suffer Decree Visual"] = {
297916,
},
["Deferred Sentence Decree Visual"] = {
297917,
},
["Form Ranks Decree Visual"] = {
297918,
},
["Repeat Performance Decree Visual"] = {
297919,
},
["Lembrança da Val'kyr"] = {
297921,
},
["Barreira de Cracas"] = {
297923,
},
["Saudades"] = {
297934,
304260,
},
["Lembranças Dolorosas"] = {
297937,
304267,
324831,
326824,
326833,
327432,
},
["Saturação Caótica"] = {
297939,
},
["Arpão Pronto"] = {
297940,
},
["Desviador de Circuito Remoto"] = {
297941,
},
["[DNT] Ping Bee"] = {
297943,
298015,
},
["Jogador Sai da Masmorra"] = {
297946,
},
["[DNT] Send Event: Fly In"] = {
297948,
297949,
},
["Aliado Carregado"] = {
297950,
},
["Arremesso Punitivo"] = {
297953,
297955,
297956,
297957,
297958,
306071,
},
["Cancelar Visgo Tóxico"] = {
297954,
},
["Projeção Caótica"] = {
297959,
},
["Evocar Decretos"] = {
297960,
},
["Infestação de Loucura"] = {
297962,
},
["Devorar Armamentos de Obleron"] = {
297966,
},
["Evocar Escolta Kyriana"] = {
297967,
297968,
},
["Eye of Fire Scene (DNT)"] = {
297973,
},
["Varinha do Dilúvio"] = {
297977,
},
["[DNT] Seat Preparation"] = {
297978,
},
["8.2 - Mission - Darkmoon Faire - Contest - Cooldown"] = {
297979,
},
["Medidor de Fôlego"] = {
297980,
},
["Vomitar"] = {
297982,
360092,
360093,
360448,
360449,
360450,
360451,
1219404,
},
["Decreto: Palavra Final"] = {
297984,
},
["Devorador de Obleron"] = {
297988,
},
["Pacto da Aceleração"] = {
297989,
297994,
298016,
},
["Pacto da Versatilidade"] = {
297991,
297993,
297999,
},
["Pacto da Maestria"] = {
297995,
298001,
298002,
},
["Posição do Jogador"] = {
297996,
297997,
},
["Enviar Ping a Ruperto e Brok"] = {
297998,
},
["Kill Credit - Brok"] = {
298004,
},
["Refinaria de Óleo Municipal de Gnomecan"] = {
298007,
},
["Pacto do Acerto Crítico"] = {
298009,
298010,
298011,
},
["Ping Passenger 1"] = {
298019,
322439,
},
["Lançamento Reverso de Montaria Assento 3"] = {
298023,
},
["Ping Passenger 3"] = {
298024,
},
["Fustigar a Presa"] = {
298026,
},
["Pinçada com Tenazes"] = {
298029,
},
["Véu da Rainha"] = {
298030,
},
["Tracking Quest Complete - Weapon - Special Delivery"] = {
298032,
},
["Toque do Abismo"] = {
298033,
299243,
},
["Trigger Tracking Quest"] = {
298035,
},
["Tracking Quest Complete - Weapon - Double Barrel"] = {
298036,
},
["Tracking Quest Complete - Weapon - Lightning Zap"] = {
298038,
},
["Tracking Quest Complete - Weapon - Super Collider"] = {
298039,
},
["Tracking Quest Complete - Weapon - Bolt Thrower"] = {
298040,
},
["8.2 Missions - Horde - Troops Unlocked"] = {
298041,
},
["8.2 Missions - Alliance - Troops Unlocked"] = {
298042,
},
["Quebra-cabeça Arcano"] = {
298047,
298565,
298654,
298657,
298659,
},
["Combina-runas Arcano"] = {
298048,
298598,
298661,
298663,
298665,
300496,
300857,
300927,
302286,
304095,
},
["Surto Ascendente"] = {
298054,
298055,
298056,
298057,
404933,
},
["Portal para Andar Mais Alto"] = {
298058,
},
["Disenchanting (DNT)"] = {
298065,
},
["Jeff Test"] = {
298066,
},
["Projeção Holográfica"] = {
298067,
339778,
438103,
1226711,
1237355,
},
["Pedra de Regresso de Digitalização Holográfica"] = {
298068,
299411,
},
["Poder Resplandecente"] = {
298072,
},
["Linfa Gotejante"] = {
298077,
298087,
298100,
298102,
298103,
299095,
305225,
305227,
},
["Feixe Caótico"] = {
298079,
},
["Evocar Shaw"] = {
298089,
},
["Aura Segura Oculta de Entrem em Formação"] = {
298090,
},
["Cancelar Manter Evocações"] = {
298091,
298406,
298498,
305506,
305921,
318912,
347828,
347832,
347834,
347835,
},
["Outra Porção"] = {
298096,
298129,
303242,
},
["Impacto do Sucatinho"] = {
298098,
},
["Small Fire (Cosmetic) (Smaller)"] = {
298099,
},
["Combate ao Fogo"] = {
298101,
298118,
},
["Gêiser Instável"] = {
298106,
},
["Bunny Kill"] = {
298108,
},
["Selador Bêntico"] = {
298109,
},
["Zagaia"] = {
298110,
298113,
298114,
},
["Orbe Marítimo"] = {
298111,
298115,
298116,
},
["Orbes de Raios"] = {
298119,
298120,
298121,
298132,
},
["Cobertura de Visgo"] = {
298124,
298125,
298259,
303530,
1304935,
},
["Autoteleporte do Visgo"] = {
298126,
},
["Cobertura do Robô Visguento"] = {
298127,
},
["Aura das Setas de Choque Gélido"] = {
298128,
},
["Dispositivo de Transferência Protocolar"] = {
298134,
},
["Galinha-foguete de Emergência"] = {
298136,
299099,
374206,
374207,
},
["Caixa de Batalha"] = {
298137,
},
["Insígnia da Resistência Ferrúgia"] = {
298138,
298151,
420222,
},
["Requisições de Ferrúgia"] = {
298140,
},
["Sub-rotina: Otimização"] = {
298141,
299464,
306242,
},
["Zin'antida"] = {
298142,
298143,
298144,
},
["Ping Squirt Bot"] = {
298145,
298216,
},
["Poção de Batalha Superior da Agilidade"] = {
298146,
298729,
298730,
298731,
},
["Poção de Batalha Superior do Intelecto"] = {
298152,
298741,
298742,
298743,
},
["Poção de Batalha Superior do Vigor"] = {
298153,
298747,
298748,
298749,
},
["Poção de Batalha Superior da Força"] = {
298154,
298750,
298751,
298752,
},
["Poção Superior de Pele de Aço"] = {
298155,
298734,
298735,
298736,
},
["Picada Adormecente"] = {
298156,
},
["Poção de Reconstituição"] = {
298157,
298737,
298738,
298740,
},
["Energias Emanadas"] = {
298159,
298171,
298214,
298236,
298322,
298323,
},
["[DNT] Sausage Tracking"] = {
298162,
303207,
},
["Paralisia Cardíaca"] = {
298164,
},
["Cancelar Potencialização Esmeralda Parcial"] = {
298165,
},
["Cancelar Potencialização Esmeralda Completa"] = {
298166,
},
["Égide das Profundezas"] = {
298168,
298169,
298174,
298186,
298353,
298503,
299237,
299238,
299239,
299240,
299273,
299275,
304693,
},
["Artefato Explosivo Ecoante"] = {
298175,
},
["On Abandon, Clean up RP"] = {
298176,
},
["Conversa: Forças Nagas"] = {
298177,
},
["Dados Explosivos Ecoantes"] = {
298179,
298203,
},
["Ub3r-módulo: P.U.L.A.²"] = {
298188,
298255,
},
["Ub3r-módulo: Ub3r-bobina"] = {
298189,
298257,
},
["Ub3r-módulo: Canhão de Sucata"] = {
298191,
298256,
},
["Área da Luta"] = {
298194,
298195,
354030,
},
["Inverter Mente"] = {
298201,
},
["Corrida dos Murlocs!"] = {
298206,
},
["Protocolo de Transferência"] = {
298208,
},
["Atirar Veneno"] = {
298209,
},
["Condensar Veneno"] = {
298210,
},
["Coberto de Cartas"] = {
298211,
},
["Projétil de Lodo"] = {
298212,
338011,
339925,
},
["Um Amigo Gigante"] = {
298217,
298361,
},
["Controlador do Decreto"] = {
298218,
},
["8.2 Professions - REUSE ME"] = {
298224,
},
["Poção de Proximidade Potencializada"] = {
298225,
298726,
298727,
298728,
},
["Efeito de Congelamento de Visão"] = {
298226,
},
["Vision Arc Area Trigger"] = {
298227,
},
["Eye Stalker Cosmetic"] = {
298230,
},
["Summon Prisoners (DNT)"] = {
298232,
326231,
},
["Evocar Almirante Garrick"] = {
298233,
},
["Evocar Guardião Rolho"] = {
298234,
},
["Summon Henry Garrick (DNT)"] = {
298235,
},
["Partida do Gigante"] = {
298237,
303827,
},
["Interagir (Evocar Simetria)"] = {
298239,
},
["Disfarce de Ogro"] = {
298241,
386032,
},
["Fluido de Incubação"] = {
298242,
298306,
298314,
},
["Cancelar Talentos do Raide"] = {
298243,
},
["Montaria da Simetria"] = {
298248,
},
["Symmetry - Player (Reverse Cast)"] = {
298249,
},
["Aprimorar!"] = {
298253,
},
["Apaziguar a Terra"] = {
298254,
},
["Carregar um Cubo de Lixo"] = {
298258,
310961,
},
["Decreto: Sentença Deferida"] = {
298260,
},
["Decreto: Entrem em Formação"] = {
298261,
},
["Decreto: Resistam Sós"] = {
298262,
},
["Decreto: Obedeçam ou Sofram"] = {
298263,
},
["Imunidade a Visgo Tóxico"] = {
298264,
},
["Sonhos Lúcidos"] = {
298268,
298318,
298321,
298324,
298325,
298327,
298328,
298329,
298330,
298331,
298332,
298333,
298334,
298337,
298339,
298343,
298373,
298404,
298405,
299058,
299371,
299373,
304501,
304632,
304633,
},
["Pedra Imensa"] = {
298272,
},
["Aprontar Tridente"] = {
298276,
},
["Desqualificado"] = {
298293,
326160,
328807,
392728,
},
["Vínculo com a Pedramar"] = {
298294,
},
["Small Fire (Cosmetic) (Smaller) (Duration Short)"] = {
298299,
},
["Armamento de Azerita"] = {
298310,
299734,
299738,
299739,
299740,
299741,
303450,
},
["Correntes Velozes"] = {
298311,
298341,
304910,
},
["Cancel Auras"] = {
298313,
298315,
330759,
},
["Poção de Determinação Focada"] = {
298317,
298744,
298745,
298746,
},
["Lança Carregada"] = {
298320,
298422,
298425,
300605,
301078,
321009,
321034,
321088,
322137,
324663,
328462,
328463,
328466,
333887,
334207,
342652,
},
["KRISPYR"] = {
298326,
},
["[DNT] Chowdown Vision"] = {
298335,
},
["Gosma Bioluminescente"] = {
298336,
},
["Esmagar Robô"] = {
298345,
},
["Fogo Elétrico"] = {
298355,
},
["Impacto Marítimo"] = {
298356,
},
["Memória de Sonhos Lúcidos"] = {
298357,
298376,
298377,
299300,
299302,
299304,
299305,
299372,
299374,
300120,
303399,
303412,
},
["Luz Bioluminescente"] = {
298358,
298494,
299332,
},
["Ping Followers to Finish"] = {
298359,
},
["Montar no Gigante"] = {
298362,
},
["Jogar Concha"] = {
298364,
},
["Mollie"] = {
298367,
},
["Send Event - Group Splits Up"] = {
298374,
},
["Acrescentar afixo de Pedra-chave: Ceifadora"] = {
298378,
},
["[DNT] Reset Chowdown"] = {
298392,
},
["Indulgência Sombria"] = {
298394,
372972,
},
["Evocar Príncipe Erazmin"] = {
298395,
},
["Alertar Jogadores da Efetivação de Decretos"] = {
298401,
},
["Alertar Jogadores da Irrupção Fanática"] = {
298402,
},
["Chegada do Suporte"] = {
298403,
},
["Choose to be Disloyal [DNT]"] = {
298408,
},
["Speak with Thrall Kill Credit [DNT]"] = {
298410,
},
["Poder da Essência"] = {
298423,
},
["Esmagar Ovo"] = {
298426,
},
["Seiva Viva"] = {
298429,
302659,
},
["Salpico Amniótico"] = {
298430,
298435,
298443,
298458,
298465,
302049,
305246,
305248,
307253,
},
["Inteligência do Maquinista"] = {
298431,
298433,
300693,
300718,
300761,
300762,
300769,
300770,
},
["Barra de Energia da Onda Tóxica"] = {
298432,
298434,
},
["Restauração Oceânica"] = {
298437,
298438,
298512,
298515,
300786,
},
["Multiplicador de Força"] = {
298439,
298440,
},
["Sob proteção de Gasganete"] = {
298451,
},
["Sob proteção do Mestre-faz-tudo Superchispa"] = {
298454,
},
["Ataque Aéreo do Gasganete"] = {
298460,
},
["Spray de Tinta - Laranja"] = {
298469,
},
["[DNT] Arcane State"] = {
298470,
},
["Spray de Tinta - Azul"] = {
298471,
},
["Crias de Filhote de Espiralfunda"] = {
298472,
},
["Queda da Cachoeira"] = {
298474,
},
["Remove Gossip from Self [DNT]"] = {
298476,
},
["Capacete de Trogg 2"] = {
298478,
300625,
},
["Arma de Sucata de Trogg 1"] = {
298479,
},
["Arma de Sucata de Trogg 2"] = {
298480,
},
["Arma de Sucata de Trogg 3"] = {
298481,
},
["Capacete de Trogg 3"] = {
298482,
},
["Impacto do Lixo Atirado (MDE)"] = {
298483,
},
["Atirar Lixo"] = {
298485,
298491,
300525,
300547,
300560,
303221,
316690,
324127,
324129,
324147,
324150,
472555,
472576,
472578,
},
["Ataque Aéreo do Superchispa"] = {
298487,
},
["Evocar Genn"] = {
298489,
302562,
302563,
},
["Manter Evocação: Ataque da Pedramar"] = {
298492,
},
["Avanço da Proteção Ancestral"] = {
298496,
},
["Pedramar Protegida"] = {
298500,
303750,
},
["Destruição da Catapulta"] = {
298501,
},
["[DNT] Ping Kalec 4"] = {
298507,
},
["Exaustão Externa"] = {
298508,
298509,
},
["Toxina Mental dos Aqir"] = {
298510,
298514,
315973,
},
["Stage 2 Area Trigger Loc 1 [DNT]"] = {
298517,
},
["Stage 2 Area Trigger Loc 1 Cancel [DNT]"] = {
298518,
},
["Dom da Revoada Lazúli"] = {
298519,
},
["Stage 2 Area Trigger Loc 2 [DNT]"] = {
298520,
},
["Stage 2 Area Trigger Loc 2 Cancel [DNT]"] = {
298521,
},
["Muda da Incubadora"] = {
298522,
298525,
298526,
},
["Stage 2 Area Trigger Loc 3 [DNT]"] = {
298523,
},
["Stage 2 Area Trigger Loc 3 Cancel [DNT]"] = {
298524,
},
["Boiling Cauldron Phase Aura (DNT)"] = {
298530,
},
["Líder do Enxame"] = {
298532,
},
["Pelo Enxame!"] = {
298533,
},
["Transformar: Kalecgos"] = {
298537,
},
["Drenar Proteção Ancestral"] = {
298539,
300205,
300334,
300365,
300491,
302031,
302032,
302497,
303456,
303692,
},
["Inimigos Derrotados"] = {
298540,
},
["[DNT] Ping Ebonhorn"] = {
298546,
},
["Incubador Colossal"] = {
298548,
304347,
305347,
},
["Prison Cell Visuals"] = {
298549,
},
["Abraço do Dragão"] = {
298556,
},
["Reverberações Persistentes"] = {
298561,
},
["Fissura Estalante"] = {
298562,
},
["Tremores Violentos"] = {
298563,
},
["Poder do Racha-mundos"] = {
298564,
298568,
},
["Energizar Proteção Ancestral"] = {
298567,
},
["Alma Drenada"] = {
298569,
335550,
339251,
},
["Arma de Sucata de Trogg 4"] = {
298570,
},
["Tempestade Tectônica"] = {
298572,
},
["Larry Test Polymorph Centaur"] = {
298575,
},
["Ressonância Terrana"] = {
298576,
298578,
},
["Drenar Proteção"] = {
298577,
},
["Finalizar Escavação"] = {
298579,
},
["Abalar as Estruturas"] = {
298581,
298582,
338252,
338266,
385513,
385514,
},
["Rechace"] = {
298584,
298585,
384904,
386547,
435265,
435286,
435291,
435292,
435294,
435296,
435297,
435298,
},
["Burnout Visuals"] = {
298586,
},
["Mount Construction Tracking Quest 1 (no Phase Shift)"] = {
298589,
},
["Batida Totêmica"] = {
298590,
},
["Aguilhão Brilhante"] = {
298594,
298595,
305337,
305404,
},
["Olhar de Zharessa"] = {
298599,
299413,
},
["Caldeira das Chamas"] = {
298601,
298603,
298604,
298605,
},
["Arcane Ritual (DNT)"] = {
298608,
},
["Aura Elétrica"] = {
298612,
},
["Determinação Focada"] = {
298614,
},
["Runa Vantus: Comandante Abissal Sivara"] = {
298622,
298629,
},
["Runa Vantus: Palácio Eterno"] = {
298625,
298639,
298647,
298648,
},
["Runa Vantus: Luz de Azshara"] = {
298631,
298640,
},
["Runa Vantus: Beemote de Aguanegra"] = {
298632,
298642,
},
["Runa Vantus: Lady Grimpagris"] = {
298633,
298643,
},
["Runa Vantus: Orgozoa"] = {
298635,
298644,
},
["Runa Vantus: A Corte da Rainha"] = {
298636,
298645,
},
["Runa Vantus: Za'qul, o Arauto de Ny'alotha"] = {
298637,
298646,
},
["Save Baine Credit [DNT]"] = {
298638,
},
["Maré Revigorante"] = {
298641,
305451,
},
["Poça Corrompida"] = {
298649,
},
["Terreno Instável"] = {
298650,
},
["Kill Credit: Attrition"] = {
298652,
298653,
298673,
},
["Redirecionando Energia"] = {
298655,
1261944,
1277898,
},
["Postura Defensiva"] = {
298670,
328970,
},
["Adjurar"] = {
298672,
299213,
299918,
299919,
300466,
301755,
301756,
302034,
302283,
302297,
},
["Recuperação"] = {
298674,
338026,
423164,
1236722,
1238220,
1238222,
1238223,
1238224,
1238225,
1238226,
1282865,
},
["Peças Sobressalentes Grátis"] = {
298678,
},
["[DNT] Channel Necro Directed"] = {
298679,
},
["Criar Caranguejo"] = {
298684,
},
["Harmonia Térmica"] = {
298685,
},
["Absorver Fluidos"] = {
298689,
},
["Bênção de Ahune"] = {
298692,
},
["Hackeando"] = {
298693,
304630,
},
["Raio do Porta-bobina"] = {
298695,
},
["Coilbearer Zap Visual"] = {
298696,
},
["Elemental Corrompido"] = {
298697,
299447,
},
["Vision of Perfection - DPS/Tank Test"] = {
298698,
},
["Vision of Perfection - healer Test"] = {
298699,
},
["Detector de Metais"] = {
298700,
},
["Gerador de Corrente"] = {
298703,
},
["Alimentação"] = {
298707,
322350,
416237,
},
["Credit Counter"] = {
298708,
},
["Matador Caçador derrotado"] = {
298709,
},
["Dispositivo de Oxigenação Suplementar"] = {
298710,
},
["Pronto com o Balde"] = {
298711,
},
["[DNT] Unearthing"] = {
298714,
},
["Kill Credit - Ritual Complete"] = {
298715,
},
["Megaeletrocussão"] = {
298718,
302681,
302682,
302687,
304452,
304465,
},
["Urro Revigorante"] = {
298719,
},
["[DNT] Skeleton Break"] = {
298720,
},
["Pó do Crepúsculo"] = {
298721,
342886,
},
["Encantamento da Maré"] = {
298722,
},
["Atualiza as Interações do Jogador Após 1 s"] = {
298724,
},
["Evocar Theronar"] = {
298733,
},
["Dragão Atacou"] = {
298753,
},
["Ataque dragônico"] = {
298755,
},
["Sobrecarga de Terremoto"] = {
298765,
},
["Evocar Inimigo"] = {
298766,
301790,
},
["Montanhas Sucumbirão"] = {
298767,
381726,
},
["Pisada Dominante"] = {
298774,
},
["General Trigger 50 to Theronar"] = {
298779,
},
["Target Dummy"] = {
298784,
},
["Proteção de Azerita"] = {
298785,
298802,
298805,
299681,
299682,
299683,
300065,
300066,
300067,
302929,
302930,
302931,
},
["Orbes Arcanos"] = {
298787,
385971,
385974,
386544,
387691,
396817,
},
["Fantom Astral"] = {
298789,
},
["Opala Negra Versátil"] = {
298794,
},
["[DNT] Drowned Spirit"] = {
298795,
},
["Espinélio de Areia Movediça"] = {
298796,
},
["Groselita Marítima Primorosa"] = {
298797,
},
["Lazulita Magmática Mortal"] = {
298798,
},
["Olho-de-leviatã da Força"] = {
298799,
},
["Olho-de-leviatã da Agilidade"] = {
298800,
},
["Olho-de-leviatã do Intelecto"] = {
298801,
},
["Segredo da Chama Viva"] = {
298803,
},
["Evocar Pilhas de Carne"] = {
298804,
298809,
298817,
},
["Consumido pela Chama"] = {
298806,
298810,
298811,
298813,
422641,
},
["Fingir de Morto com Anims Especiais"] = {
298807,
328382,
},
["Teleporte de Ataque de Dragão"] = {
298808,
},
["[DNT] Objective 01 Participation"] = {
298812,
298814,
},
["[DNT] Ping Spirits"] = {
298815,
},
["[DNT] Credit - Objective 01"] = {
298818,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
