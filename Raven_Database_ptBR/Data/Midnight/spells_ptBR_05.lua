local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "ptBR" then return end

local spells = {
["Silverpine Finale Master Summon Script"] = {
85872,
85955,
},
["Fluxo de Gratidão"] = {
85873,
},
["Console Reluzente com Fumaça"] = {
85875,
},
["Evocar Serpecida"] = {
85879,
},
["Silverpine Finale Master Summon Script (Bad Guys)"] = {
85880,
},
["AICast Bad Guy Summon"] = {
85881,
},
["Visão de Aura Modificada de Barril de Pólvora"] = {
85884,
},
["Evocar Sentinela 01"] = {
85885,
},
["Retalhador Adaga Mortal - Visual de Lançador de Míssil"] = {
85886,
},
["Summon Watcher Mount Bunny 01"] = {
85887,
},
["Visual de Sinalizador Argênteo"] = {
85888,
},
["Sinalizador Argênteo"] = {
85889,
},
["Sentinela Enviar Ping Montaria 01"] = {
85890,
},
["Raio da Câmera para Estátua 01"] = {
85893,
},
["Evocar Sentinela 02"] = {
85895,
},
["Summon Watcher Mount Bunny 02"] = {
85896,
},
["Evocar Perito em Resgate"] = {
85897,
},
["Evocar um Escaramuçador de Beiralta"] = {
85899,
},
["A caminho da Cidadela: Evocar Comandante do Esquadrão AVIN"] = {
85902,
},
["A caminho da Cidadela: Evocar Agente AVIN"] = {
85903,
},
["Enviar Ping Atores Finais 01"] = {
85905,
},
["Evocar Sentinela 03"] = {
85907,
},
["Summon Watcher Mount Bunny 03"] = {
85908,
},
["Consertos"] = {
85910,
},
["Imagem Espelhada Invertida"] = {
85913,
86271,
86783,
87669,
90745,
93995,
97281,
287844,
310783,
},
["Evocar um Retalhador Adaga Mortal"] = {
85914,
},
["Barragem de Foguetes Adaga Mortal"] = {
85915,
},
["A caminho da Cidadela: Evocar Comandante do Esquadrão Kor'kron"] = {
85916,
},
["A caminho da Cidadela: Evocar Assassino Kor'kron"] = {
85917,
},
["Defendendo um Retalhador"] = {
85921,
},
["Pre-Tipping Aura"] = {
85923,
},
["Silverpine Finale Master Summon Script (Godfrey+)"] = {
85924,
},
["Evocar Asbhury"] = {
85927,
},
["AICast Godfrey+ Summon"] = {
85928,
},
["Transformar Criador"] = {
85929,
},
["Evocar Rochas em Queda 00"] = {
85930,
},
["Sylvanas Trigger 01"] = {
85931,
},
["Evocar Rochas Invertida"] = {
85932,
},
["Script de Evocar Rochas"] = {
85933,
},
["Escudo das Val'kyren"] = {
85934,
},
["Evocar Rochas em Queda 01"] = {
85935,
},
["Evocar Rochas em Queda 02"] = {
85936,
},
["Summon Dust Bunny 03"] = {
85937,
},
["Summon Dust Bunny 04"] = {
85938,
},
["Summon Dust Bunny 05"] = {
85939,
},
["Summon Dust Bunny 06"] = {
85940,
},
["Summon Dust Bunny 07"] = {
85941,
},
["Summon Dust Bunny 08"] = {
85942,
},
["Summon Dust Bunny 09"] = {
85943,
},
["Ver Invis 10"] = {
85945,
152674,
},
["Creator Lança Ver Invis"] = {
85947,
},
["Ataque Supurante"] = {
85948,
295871,
295893,
1240994,
},
["Ejetar Câmera"] = {
85949,
},
["Clonar Ping"] = {
85951,
86841,
87399,
87686,
97653,
},
["Poeira e ruínas"] = {
85952,
},
["AICast Arthura & Co. Summon"] = {
85956,
},
["Cancelar Dália"] = {
85957,
},
["Cancelar Artura"] = {
85958,
},
["Cancelar Ágata"] = {
85959,
},
["Cancelar Cromush"] = {
85960,
},
["BFF Finale Zone Aura"] = {
85961,
},
["Evocar Assoladores do Ar 01"] = {
85969,
},
["Evocar Assoladores do Ar 02"] = {
85970,
},
["Evocar Assoladores do Ar 03"] = {
85971,
},
["Evocar Infantaria de Ramkahen 0"] = {
85972,
},
["Evocar Elemental de Tempestade de Areia 01"] = {
85973,
},
["Evocar Elemental de Tempestade de Areia 02"] = {
85974,
},
["Mestre de Batalha da Expansão Calcinada"] = {
85975,
},
["Forcecast Scorched Expanse Battle Master"] = {
85976,
},
["Summon Scorched Expanse Camera"] = {
85977,
},
["Invisibilidade de Câmera 19"] = {
85978,
},
["A caminho da Cidadela: Evocar Cho'gall - Aliança"] = {
85998,
},
["Absorção Fétida"] = {
86002,
},
["Sem Reação"] = {
86003,
86022,
},
["Tinta Negropardo"] = {
86004,
},
["Tinta do Inferno"] = {
86005,
},
["Ilustre Grão-mestre Escriba"] = {
86009,
},
["Meteorito do Crepúsculo"] = {
86013,
86014,
88518,
},
["A caminho da Cidadela: Revés de Cho'gall"] = {
86032,
},
["A Mão de Gul'dan"] = {
86040,
270215,
},
["Liberar Terra"] = {
86042,
99708,
},
["Baralho Vulcânico"] = {
86043,
},
["Respiração Profunda"] = {
86059,
125030,
353759,
357210,
362010,
362019,
367980,
386509,
405814,
406098,
406227,
406229,
406233,
406247,
408570,
408576,
409026,
409675,
413074,
433874,
449647,
459478,
459479,
1236943,
1247728,
},
["Cancelar Ver Invis 11"] = {
86060,
},
["A caminho da Cidadela: Evocar Cho'gall - Horda"] = {
86062,
},
["Sombras Errantes"] = {
86064,
86065,
},
["Mochila Lança-chamas"] = {
86066,
158495,
},
["Estágio de Descontaminação 1"] = {
86075,
},
["Açoite Voraz"] = {
86076,
},
["Técnico Genérico da Companhia Bravo"] = {
86078,
},
["Talho Terrestre"] = {
86079,
},
["Estouro Limpo do Canhão Limpo"] = {
86080,
},
["Periódico da Nova Elétrica"] = {
86083,
},
["Estágio de Descontaminação 2"] = {
86084,
},
["Estágio de Descontaminação 3"] = {
86086,
},
["Tiro de Alta Potência"] = {
86090,
},
["Etermancia"] = {
86091,
},
["Especialização em Armadura de Couro"] = {
86092,
86093,
86096,
86097,
86104,
120224,
120225,
120227,
178976,
226359,
1277734,
},
["Estágio de Descontaminação 2 (alternativo)"] = {
86098,
},
["Especialização em Armadura de Malha"] = {
86099,
86100,
86108,
86538,
366524,
},
["Especialização em Armadura de Placas"] = {
86101,
86102,
86103,
86110,
86113,
86535,
86536,
86537,
86539,
},
["Descontaminação"] = {
86106,
},
["Área de Gelo"] = {
86107,
86111,
86122,
252265,
252266,
282410,
282414,
341919,
341920,
341922,
341923,
1259488,
1297648,
},
["Evocar Papagaio dos Mares do Sul"] = {
86109,
86114,
86196,
86197,
86198,
},
["FdA Aplaina-colinas"] = {
86112,
},
["Evocar Engenheiro dos Mares do Sul"] = {
86115,
86225,
},
["Evocar Granadeiro dos Mares do Sul"] = {
86116,
86117,
86186,
86187,
86188,
},
["Evocar Incendiário dos Mares do Sul"] = {
86118,
86119,
86120,
86178,
86179,
},
["Abrir"] = {
86131,
86306,
151824,
232354,
232397,
235647,
238601,
256838,
257387,
289932,
291198,
312418,
317780,
324813,
345352,
351857,
352932,
355776,
356030,
358165,
361839,
361864,
366103,
367217,
368867,
383606,
404574,
421833,
421860,
421862,
449502,
462130,
1216653,
1219095,
1219488,
1231763,
},
["Fechar"] = {
86135,
86312,
257388,
289933,
324814,
352977,
},
["Animus Pestilento"] = {
86137,
},
["Efeito de Transformação de Combate de Greymane"] = {
86141,
},
["Girar"] = {
86142,
213331,
},
["Ventania Cortante"] = {
86182,
167781,
239432,
268403,
268419,
},
["Tornados"] = {
86189,
},
["Evocar Tornados"] = {
86192,
},
["Encontro quente: Iniciado Almada Canaliza Mordamagma"] = {
86201,
},
["Brisa Calmante"] = {
86204,
86205,
86206,
86207,
86208,
95217,
95218,
184907,
185098,
290654,
374426,
},
["Zona Crepuscular"] = {
86210,
86214,
93553,
},
["Baralho de Furacões"] = {
86217,
},
["Extinção do Crepúsculo"] = {
86226,
86227,
87945,
},
["Baralho de Terremotos"] = {
86229,
},
["Baralho de Maremotos"] = {
86241,
},
["Checagem Direita, Mestre"] = {
86252,
},
["Checagem Esquerda, Mestre"] = {
86253,
},
["Verificação de Velocidade, Mestre"] = {
86254,
},
["Aviso de Pancada na Esquerda"] = {
86255,
},
["Aviso de Pancada na Direita"] = {
86256,
},
["Aviso de Velocidade"] = {
86257,
},
["Orbes das Estrelas"] = {
86263,
},
["Ativar Sinalizador de Teleporte"] = {
86264,
},
["Tiro Maximus"] = {
86265,
87021,
},
["Escudo de Ciclone"] = {
86267,
86292,
414573,
},
["Raio da Câmera para o Clone"] = {
86269,
},
["Aplicar Aura Simulada"] = {
86272,
},
["Teleportar para a Superfície"] = {
86278,
},
["A fé move o Montanha: Kit de Anim do Pulo do Britacrânios"] = {
86283,
},
["Gume da Tempestade"] = {
86284,
86295,
86299,
86309,
86310,
86311,
86329,
413156,
},
["Canalização da Câmera de Liam"] = {
86285,
},
["Quebrar Caixote"] = {
86286,
},
["Portal do Crepúsculo Desmoronando"] = {
86291,
86296,
},
["[DND] Vehicle Force Passenger 1 Send Event Points"] = {
86294,
},
["Renovar Aura de Zona de Gnomeregan"] = {
86297,
},
["Forçar Lançamento Renovar Aura de Zona de Gnomeregan"] = {
86298,
},
["Forged Documents Trigger Spell"] = {
86300,
},
["Crepúsculo Instável"] = {
86301,
86302,
86305,
103766,
},
["Ganhar Força"] = {
86307,
245754,
},
["Sobrecarga nos portais: Xplosão de Raios"] = {
86313,
},
["Sobrecarga nos portais: Xplosão de Poeira"] = {
86322,
},
["Sobrecarga nos portais: Xplosão Gélida"] = {
86323,
},
["Gatilho de Clicar para Montar"] = {
86324,
},
["Crédito pela Morte Covil do Contrabandista"] = {
86325,
},
["Aura de Qualificação Dê-me abrigo!"] = {
86326,
},
["Sinalizar para Adarrah"] = {
86327,
},
["Bicar Baiacu"] = {
86328,
},
["Liberdade é elemental: Inferno Escravizado Na Morte"] = {
86333,
},
["Invocação do Inferno"] = {
86334,
},
["Liberdade é elemental: Tempesto Escravizado Na Morte"] = {
86335,
},
["Bênção do Tempesto"] = {
86336,
},
["Liberdade é elemental: Jato d'Água Escravizado Na Morte"] = {
86337,
},
["Favorecimento do Jato d'Água"] = {
86338,
},
["Evocar Tempesto"] = {
86340,
398707,
398710,
398711,
398712,
413150,
413151,
413152,
413153,
413154,
413155,
},
["Jogo do Carcereiro: Evocar Peão"] = {
86342,
},
["Jogo do Carcereiro: Evocar Controlador"] = {
86343,
},
["Console Reluzente com Menos Fumaça"] = {
86348,
},
["Instruções de Montaria de Cavalo-marinho"] = {
86358,
},
["Estandarte da Presa do Dragão"] = {
86366,
86409,
},
["Jogo do Carcereiro: Efeito de Teleporte"] = {
86368,
},
["Adorno de Conchas"] = {
86370,
},
["Enviar Ping com Sucesso para Erunak"] = {
86372,
},
["Verificador de Ult"] = {
86373,
},
["Redemoinho Varredor"] = {
86374,
},
["Inscrição de Celeraço"] = {
86375,
},
["Estandarte do Martelo Feroz"] = {
86376,
86393,
},
["Destruição Ofuscante"] = {
86379,
86380,
86386,
86406,
86408,
93063,
},
["Visual de Espreitador da Destruição Ofuscante"] = {
86383,
},
["Dou-lhe um, dou-lhe dois, dou-lhe três: Transformação Worgen de Alys Finnsson"] = {
86384,
},
["Evocação de Destruição Ofuscante"] = {
86385,
},
["Presença de Hakkar"] = {
86387,
86390,
},
["Adaga de Bloqueio"] = {
86392,
},
["Jogo do Carcereiro: Desaparecimento de Todas as Evocações"] = {
86394,
},
["EVOCAR VEÍCULO DE DRAGOMORFO (RENOMEAR)"] = {
86399,
},
["Gota Gosmenta de Gnomo Leproso"] = {
86400,
},
["Inscrição de Juba de Leão"] = {
86401,
},
["Inscrição do Príncipe da Terra"] = {
86402,
},
["Inscrição de Fogovil"] = {
86403,
},
["Prisão Irisada"] = {
86407,
},
["Explosão de Bolhas"] = {
86411,
86412,
86413,
},
["Zumbi Gnomo Leproso Anim"] = {
86414,
},
["Bônus de Proteção Crepuscular"] = {
86415,
},
["Desconstruindo"] = {
86416,
},
["Crédito pela Missão da Emboscada de Cayden"] = {
86417,
},
["Evocar Núcleo de Fusão"] = {
86418,
},
["Núcleo de Fusão"] = {
86419,
86427,
},
["Aura do Núcleo de Fusão"] = {
86420,
},
["Atropelo do Núcleo de Fusão"] = {
86422,
},
["Enviar Ping Raio de Mordisco para Isca"] = {
86423,
},
["Explosão do Bode"] = {
86425,
},
["Jogo da Sentinela: Evocar Peão Inicial"] = {
86429,
},
["Jogo da Sentinela: Evocar Peão Completo"] = {
86430,
},
["Jogo da Sentinela: Evocar Peão 01"] = {
86431,
},
["Jogo da Sentinela: Raio"] = {
86432,
},
["Tremida do Mordisco"] = {
86433,
},
["Jogo da Sentinela: Raio de Validação"] = {
86435,
},
["Teleporte Grude"] = {
86436,
},
["Observar Mordisco 02"] = {
86437,
},
["Explosão Sangrenta GRANDE"] = {
86438,
105920,
},
["Tempestade Eólica"] = {
86453,
86454,
86455,
136577,
403706,
},
["Velocidade de Montaria Mod: Montaria Terrestre Padrão"] = {
86457,
307623,
},
["Velocidade de Montaria Mod: Montaria Terrestre Épica"] = {
86458,
307622,
},
["Velocidade de Montaria Mod: Montaria Voadora Padrão"] = {
86459,
307621,
},
["Velocidade de Montaria Mod: Montaria Voadora Épica"] = {
86460,
307620,
},
["Velocidade de Montaria Mod: Montaria Voadora Lendária"] = {
86461,
307619,
},
["Aura de lançamento do Tubarãozinho difícil"] = {
86462,
},
["Lançar Tubarãozinho difícil"] = {
86463,
},
["O Machado de Elemêntio"] = {
86466,
},
["Arco-íris Único"] = {
86483,
},
["[DND] Gossip NPC Master Appearance"] = {
86484,
442190,
},
["Golpe de Misericórdia: Gatilho - Bola de Fogo de Lirastrasza"] = {
86485,
},
["Golpe de Misericórdia: Efeito - Bola de Fogo de Lirastrasza"] = {
86486,
},
["Chamas Fabulosas"] = {
86495,
86497,
86503,
86505,
86506,
},
["Velocidade de Montaria Mod: Velocidade de Caminhada de Montaria Terrestre"] = {
86496,
86518,
},
["Água da Vida"] = {
86499,
308296,
308303,
},
["Mordisco II Temporizador"] = {
86509,
},
["Velocidade de Montaria Mod: Montaria Aquática Épica"] = {
86510,
},
["Enviar Ping Raio de Mordisco II para Isca"] = {
86511,
},
["Ping Self"] = {
86515,
95842,
147307,
155739,
190267,
190910,
210243,
261944,
265932,
307906,
311099,
376877,
},
["Mordisco Atordoa Jogador"] = {
86517,
},
["Raio Invisível - Acompanhar Alvo de Canalização"] = {
86520,
},
["Montar Mordisco II"] = {
86521,
},
["Sentença de Morte do Mordisco"] = {
86523,
},
["Enviar Ping de Saque de Caracol-peneira"] = {
86527,
},
["Balão de Ar Cheio"] = {
86533,
},
["Golpe de Misericórdia: Efeito de Pilhagem + Atordoar"] = {
86540,
},
["Summon Harpoon Chain Bunny"] = {
86542,
},
["Ramkahen Prisoner Credit"] = {
86544,
},
["Jogo da Sentinela: Evocar Peão 02"] = {
86546,
},
["Jogo da Sentinela: Evocar Peão 03"] = {
86547,
},
["Jogo da Sentinela: Evocar Peão 04"] = {
86548,
},
["Jogo da Sentinela: Evocar Peão 05"] = {
86549,
},
["Jogo da Sentinela: Evocar Peão 06"] = {
86550,
},
["Jogo da Sentinela: Evocar Peão 07"] = {
86551,
},
["Jogo da Sentinela: Evocar Peão 08"] = {
86552,
},
["Jogo da Sentinela: Evocar Peão 09"] = {
86553,
},
["Jogo da Sentinela: Desaparecimento de Todas as Evocações"] = {
86555,
},
["Evocar Bunny de Proteção de Nar'shola"] = {
86556,
},
["ODAMV 1: Evocar Thedurin"] = {
86557,
},
["Explosão Sangrenta (ENORME – Roxo)"] = {
86558,
},
["Mate-me!"] = {
86559,
},
["Detectar Exclamação!"] = {
86560,
89811,
},
["Punho do Theldurin"] = {
86561,
},
["ODAMV 1: Repulsão Elemental"] = {
86563,
},
["ODAMV 1: Destruir Pedaço de Rocha"] = {
86564,
},
["Teleporte para a Clareira da Lua"] = {
86565,
86587,
224881,
},
["Elemental da Terra Modificado"] = {
86566,
},
["Cancelar Visão Espiritual"] = {
86567,
},
["Aura do Plano de Fundo"] = {
86568,
86576,
},
["Dentinhos!"] = {
86569,
86593,
},
["Rajada de Xistos"] = {
86570,
86571,
},
["Ofuscamento Vermelho"] = {
86572,
},
["Livrar-se dos Crocodilos"] = {
86573,
},
["Pisada de Cogumelo"] = {
86574,
},
["Golpe do Limo"] = {
86575,
},
["Aura de Montaria"] = {
86577,
430214,
},
["Cesto de Crocodilos"] = {
86578,
},
["Canoa de Madeira"] = {
86579,
},
["Armadura Fásica"] = {
86583,
},
["Matar Grifo Capturado"] = {
86586,
},
["Ping Caimas"] = {
86588,
},
["Forcecast Ping Caimas"] = {
86590,
},
["Ativar Ovo Caimas"] = {
86594,
},
["Caimas Periódico"] = {
86595,
},
["Cancelar Prisão de Fase"] = {
86596,
},
["Ver Emboscada de MacHurley"] = {
86597,
},
["Crédito pela Morte de Reserva"] = {
86598,
},
["Enviar Ping Bino"] = {
86599,
},
["Anão Carregando um Barril"] = {
86600,
},
["Queimar corpo de Presa do Dragão"] = {
86601,
},
["Corte Cruel"] = {
86604,
87337,
213620,
1223111,
},
["Ímpeto Tonitruante"] = {
86606,
},
["Magia Engolfante"] = {
86607,
86622,
86631,
},
["Carta da Sorte Misteriosa"] = {
86609,
},
["Chute Cristalino"] = {
86610,
},
["ODAMV 1: Efeito de Caixa-de-céu"] = {
86612,
},
["Carta de Negraluna da Destruição"] = {
86615,
},
["Livro de Sangue"] = {
86616,
},
["Chuva de Esmeralda"] = {
86617,
86639,
86651,
},
["Chamado Enlouquecedor"] = {
86620,
1223112,
},
["ODAMV 1: Transformar Theldurin"] = {
86621,
},
["Um rolé com Almada: Aparecimento do Vagonete da Mina"] = {
86625,
},
["ODAMV 1: Evocar Asa da Morte"] = {
86628,
},
["Direcionando SDT"] = {
86632,
},
["Livro de Fogo-fátuo Impresso do Lorde Rottington"] = {
86640,
},
["Guia das Incursões"] = {
86641,
},
["Mascote Divina"] = {
86642,
},
["Tomo de Batalha"] = {
86643,
},
["Origami de Visgo"] = {
86644,
89211,
},
["Origami de Rocha"] = {
86645,
89201,
},
["Origami de Besouro"] = {
86646,
89187,
89188,
},
["Chave para os Planos"] = {
86648,
},
["Cajado Rúnico"] = {
86649,
},
["Cajado do Espinho de Rosa"] = {
86652,
},
["Cajado de Prata Incrustada"] = {
86653,
},
["Documentos forjados"] = {
86654,
},
["Guardião Antigo"] = {
86657,
97978,
97980,
},
["Evocação de SDT"] = {
86658,
},
["Guardião dos Reis Antigos"] = {
86659,
174535,
175548,
212641,
337851,
393108,
},
["Halthar Manda Embora a Montaria"] = {
86671,
},
["ODAMV 3: Evocar Porco de Martek"] = {
86675,
},
["Luz dos Reis Antigos"] = {
86678,
},
["ODAMV 3: Transformar Porco de Martek"] = {
86680,
},
["ODAMV 2: Evocar Asa da Morte"] = {
86681,
},
["Veículo – Mudar para Assento 5"] = {
86683,
},
["Summon Baron's Cannon Bunny (South)"] = {
86685,
},
["O Canhão do Barão – Paraquedas Periódico (Sul para Baba)"] = {
86686,
},
["O Canhão do Barão - Forçar Lançamento Aura de Queda (Sul para Baba)"] = {
86687,
},
["Cruzado Antigo"] = {
86701,
86703,
},
["Fúria Antiga"] = {
86704,
405316,
406172,
},
["Varredura Poderosa"] = {
86709,
},
["Golpe Crepuscular"] = {
86713,
203112,
},
["ODAMV 2: Canalizar para Asa da Morte"] = {
86714,
},
["Supremacia da Tempestade"] = {
86715,
86930,
87328,
87518,
87521,
87553,
413191,
},
["Ruína do Draco"] = {
86717,
},
["ODAMV 2: Clima"] = {
86723,
},
["Terra Levantada"] = {
86725,
},
["Agressão Selvagem"] = {
86726,
86727,
},
["Dilaceração Anímica"] = {
86728,
190753,
},
["Um rolé com Almada: Evocar Iniciado Almada QG"] = {
86730,
},
["Cosmético – Corda Fina (Base -> Mão Esquerda)"] = {
86731,
},
["Cosmético – Corda Fina (Base -> Mão Direita)"] = {
86732,
},
["Rajada Esfoladora"] = {
86733,
86734,
},
["Iniciado Almada"] = {
86735,
},
["Contusão Profunda"] = {
86738,
},
["Um rolé com Almada: Revocar Iniciado Almada QG"] = {
86739,
},
["Golpe Sujo"] = {
86740,
},
["Um rolé com Almada: Som do Vagonete da Mina 02"] = {
86742,
},
["Corrente com Gancho"] = {
86744,
158615,
158616,
158618,
302173,
343369,
346608,
},
["Iniciar Evento Poço dos Crocodilos"] = {
86746,
},
["Tahet Freed Credit"] = {
86747,
},
["Inicializar Intro de Uldum"] = {
86748,
},
["Detectar: Invis de Missão Zona 5"] = {
86749,
},
["Prep de Jogador"] = {
86750,
},
["Evocar Caravana"] = {
86752,
87170,
93641,
118780,
154666,
286221,
},
["Evocar Mula de Carga"] = {
86754,
},
["Evocar Camelo do Bino"] = {
86755,
},
["Evocar Camelo de Samir"] = {
86756,
},
["Evocar Camelo de Mack"] = {
86757,
},
["Evocar Camelo de Adarrah"] = {
86758,
},
["Inspecionar Transeunte"] = {
86762,
87143,
},
["Evocar Guarda de Ventobravo"] = {
86764,
},
["Absorção de Mercúrio"] = {
86766,
},
["Ler a Proclamação do Rei"] = {
86767,
},
["Documentos, por favor Inquérito de Conclusão"] = {
86775,
87190,
},
["Cervestouro de Fogo"] = {
86776,
},
["Criar Bilhete Suspeito"] = {
86779,
},
["Mercúrio Infiltrante"] = {
86785,
},
["Corrupção de Mercúrio"] = {
86790,
},
["Cosmético – Base de Estado de Raio da Natureza"] = {
86794,
},
["Mísseis Cristalinos"] = {
86798,
86799,
},
["Energia Selvagem"] = {
86800,
136738,
232017,
232020,
232021,
232023,
389007,
1225834,
},
["Energia Selvagem Passivo"] = {
86801,
},
["Atração Magnética"] = {
86804,
292166,
},
["Campo de Repulsão"] = {
86806,
166892,
},
["Guiar Reboque da Horda"] = {
86807,
},
["Derramamento Fervente"] = {
86808,
},
["Acendendo"] = {
86809,
123729,
255010,
255053,
256870,
284805,
284808,
284810,
376963,
1269492,
1287865,
1303345,
},
["Chuva de Mercúrio"] = {
86810,
86811,
},
["Transformar Jogador"] = {
86813,
87734,
1292909,
},
["Enviar Ping para Câmera 00"] = {
86815,
},
["Ruína do Gigante"] = {
86816,
},
["Proteção contra Feitiços"] = {
86817,
390667,
},
["Arremetida Insana"] = {
86820,
161088,
161089,
161090,
161102,
162160,
169225,
175726,
},
["Conversar (Com impacto do UsarReputação)"] = {
86823,
},
["[DND] Cloned Cultist - 01 - Summon"] = {
86828,
},
["Sóbrio"] = {
86829,
},
["Ruína Imineeeeeente!"] = {
86830,
86838,
86851,
},
["[DND] Cloned Cultist - 02 - Visual Appearance"] = {
86831,
},
["Prender Sectário"] = {
86839,
87355,
},
["Cova Experimental"] = {
86842,
},
["Enviar Ping para todos Atores 00"] = {
86843,
},
["Erupção Sombria"] = {
86845,
86846,
86849,
170181,
244006,
248642,
296751,
296753,
296754,
304316,
304321,
317782,
317783,
361553,
373513,
413012,
413059,
456712,
456713,
456715,
457446,
457448,
1226917,
1226918,
1226919,
1244599,
1244600,
1315574,
1315575,
1315576,
},
["Inscrição do Quartzo Inquebrantável"] = {
86847,
},
["Mestre Enviar Ping para todos Atores"] = {
86848,
},
["Nuvem Verde Cosmética"] = {
86853,
},
["Inscrição Maior do Quartzo Inquebrantável"] = {
86854,
},
["Coletando"] = {
86855,
143394,
149927,
162411,
170102,
170122,
170161,
173973,
173984,
173987,
173991,
174001,
180123,
188791,
188951,
197697,
200098,
214697,
214766,
215338,
218934,
220364,
221238,
221250,
228929,
233060,
233885,
238572,
238573,
238575,
243707,
243708,
243709,
243710,
250662,
252532,
252557,
252665,
254800,
256161,
256492,
258249,
258250,
258252,
258288,
258290,
260488,
262151,
262752,
263030,
263032,
265253,
267985,
268054,
269490,
269638,
270057,
272498,
272616,
279588,
279674,
279680,
280378,
280859,
282183,
282616,
284400,
290581,
291920,
292180,
301108,
301161,
301658,
310335,
311162,
311583,
311674,
312942,
315433,
315455,
315457,
315458,
335479,
335502,
335530,
335784,
335798,
335837,
336188,
336199,
336203,
336271,
336272,
336273,
339961,
339965,
340591,
340822,
342275,
342293,
346449,
353079,
355140,
355152,
355178,
355182,
355193,
355213,
355227,
355242,
355443,
361757,
362113,
362297,
365763,
366819,
368483,
368486,
368487,
371684,
374373,
374608,
375310,
375858,
387540,
394442,
396468,
399015,
400125,
406306,
407417,
407741,
408064,
409086,
411785,
422475,
424381,
428336,
431489,
433978,
434065,
434534,
434643,
434644,
441033,
448404,
449771,
451190,
452228,
452312,
452315,
452698,
453234,
453260,
454453,
456758,
456927,
457319,
458911,
458983,
458989,
459247,
461493,
462691,
464304,
464709,
465893,
468174,
469037,
470131,
471432,
471433,
471438,
474250,
474270,
474508,
474518,
474558,
1213605,
1213606,
1213999,
1216847,
1216849,
1216850,
1217112,
1217781,
1219563,
1221103,
1223540,
1226259,
1228148,
1231449,
1231508,
1233199,
1239073,
1242423,
1243468,
1245140,
1246454,
1246632,
1246641,
1246661,
1246710,
1246719,
1246789,
1250180,
1251312,
1256061,
1258229,
1258359,
1258366,
1259445,
1260304,
1261420,
1265473,
1265477,
1265506,
1265508,
1270167,
1270168,
1275597,
1275599,
1275624,
1275627,
1275661,
1276333,
1277248,
1277858,
1279395,
1282377,
1283568,
1283683,
1283698,
1286607,
1286668,
1286671,
1287700,
1289501,
1290282,
1294043,
1294625,
1296412,
1299132,
1299250,
1299548,
1300039,
1303020,
1306080,
1306085,
1306088,
1306089,
1306374,
1306701,
1307416,
1307770,
1308133,
1310407,
1310788,
1310823,
1311631,
1312747,
1313453,
1314198,
1315312,
1315317,
1315318,
1315319,
1317829,
1318729,
},
["Caneca de Peltre"] = {
86857,
},
["Urna Funerária de Cerâmica"] = {
86864,
},
["Faca de Caça Gasta"] = {
86865,
},
["Dados de Osso"] = {
86866,
},
["Tormento da Terra Partida"] = {
86867,
},
["Evocar Bico"] = {
86868,
},
["Aura Guardiã do Bico"] = {
86869,
},
["Controle do Portal de Fogo"] = {
86873,
},
["Hork"] = {
86878,
},
["Inscrever Desenho de Joalheria"] = {
86887,
},
["Inscrever Molde de Couraria"] = {
86889,
},
["Inscrever Desenho de Encantamento"] = {
86891,
},
["[DND] Arrested Cultist Credit"] = {
86897,
},
["Inscrição da Magnetita Carregada"] = {
86898,
},
["Inscrição Maior da Magnetita Carregada"] = {
86899,
},
["Inscrição da Pedra Serrilhada"] = {
86900,
},
["Inscrição Maior da Pedra Serrilhada"] = {
86901,
},
["Inscrição do Cristal Estilhaçado"] = {
86906,
86909,
},
["Inscrição Maior do Cristal Estilhaçado"] = {
86907,
},
["[DND] Arrest Cultist Credit Aura"] = {
86910,
},
["Campo de Aterramento Instável"] = {
86911,
},
["Tirar o Kit de Animação"] = {
86915,
92569,
},
["Raio Rúnico de Tempestade A"] = {
86921,
},
["Raio Rúnico de Tempestade B"] = {
86923,
},
["[DND] Arrested Cultist Delivery Credit"] = {
86924,
},
["Raio Rúnico de Tempestade C"] = {
86925,
},
["Gatilho de SDT"] = {
86926,
},
["Arcano da Harmonia Telúrica"] = {
86931,
},
["Arcano de Hyjal"] = {
86932,
},
["Arcano do Planalto"] = {
86933,
},
["Arcano de Ramkahen"] = {
86934,
},
["Preso"] = {
86938,
87177,
99365,
136857,
210399,
360444,
429498,
453319,
453320,
453321,
453355,
469263,
1213337,
1215597,
1216466,
1226278,
1226840,
1239006,
1248669,
1251028,
},
["Ler Diário"] = {
86939,
},
["Posicionar Vela do Sectário"] = {
86940,
},
["Summon Beam Target Bunny"] = {
86942,
105109,
105270,
105668,
},
["Enviar Ping Câmera 01"] = {
86943,
},
["Enviar Ping para Alvo do Raio"] = {
86944,
},
["Arruinando as runas: Runa do Fogo do Crepúsculo"] = {
86945,
},
["Arruinando as runas: Runa do Ar do Crepúsculo"] = {
86946,
},
["Enviar Ping a Sectário Detido"] = {
86950,
},
["Crédito do Sectário Detido"] = {
86951,
},
["Enviar Ping para todos Atores 01"] = {
86953,
},
["Feitiço de Ejeção"] = {
86954,
},
["Arruinando as runas: Runa da Água do Crepúsculo"] = {
86955,
},
["Arruinando as runas: Runa da Terra do Crepúsculo"] = {
86957,
},
["Mestre Evocar Alvo do Raio 02"] = {
86960,
},
["Aprendendo por Exemplos"] = {
86963,
},
["Summon Beam Target Bunny 02"] = {
86964,
},
["Mudar para Assento 3"] = {
86967,
},
["Forçar Lançamento – Mudar para Assento 3"] = {
86968,
},
["Enviar Ping Câmera 02"] = {
86970,
97927,
},
["Pré Forçar Lançamento – Mudar para Assento 3"] = {
86971,
},
["Perito em Terreno"] = {
86972,
},
["Área de voo permitido"] = {
86973,
},
["Fogo e Água"] = {
86976,
},
["Rompedor"] = {
86977,
},
["Invisible Beam TEST"] = {
86979,
},
["Ímpeto Mortal"] = {
86980,
},
["Raio Rúnico de Tempestade AA"] = {
86981,
},
["Aptidão Mecânica"] = {
86982,
},
["28 Capítulos Depois"] = {
86983,
},
["Forma de Pedra Tol'vírica"] = {
86985,
},
["Ritual dos Portais"] = {
86986,
87149,
},
["Enviar Ping para Donnelly"] = {
86987,
},
["Vivendo para Sempre"] = {
86988,
},
["Teleportar Lady Humps"] = {
86990,
},
["A Grande Caçada"] = {
86992,
127136,
204308,
},
["Teleportar Camelo de Adarrah"] = {
86993,
},
["Cosmético – Lâmpada Goblínica"] = {
86994,
},
["Teleportar Mula"] = {
86995,
},
["Jogador Envia Ping para Donnelly"] = {
86996,
},
["Teleportar Caravana"] = {
86997,
},
["Jogador Envia Ping para Donnelly, Mestre"] = {
86998,
},
["Teleportar Camelo de Mack"] = {
86999,
},
["Teleportar Camelo de Samir"] = {
87001,
},
["Teleportar Camelo do Bino"] = {
87002,
},
["Anão Empurrando Um Carrinho de Mão [Parece ruim - não use]"] = {
87005,
},
["Evocar Mestre Skarf"] = {
87010,
},
["Aura de Temporizador do Bico"] = {
87011,
},
["Evocar Skarf"] = {
87012,
},
["Encolhimento Epicus"] = {
87016,
},
["Evocar Projetor Holográfico"] = {
87017,
87018,
87019,
87020,
},
["Cauterizado"] = {
87024,
280583,
},
["Torreta do Blam"] = {
87027,
},
["Problemas de Trogg: Evocar Rufião (Aleatório)"] = {
87029,
},
["Problemas de Trogg: Evocar Capanga (Aleatório)"] = {
87031,
},
["Hacking the Gibson Visual"] = {
87032,
},
["Hacking the Gibson Animkit"] = {
87033,
},
["Estouro de Poder"] = {
87034,
353245,
353252,
353256,
353291,
},
["Mestre Evocar Pigmeus"] = {
87035,
},
["Evocar Pigmeu 00"] = {
87036,
},
["Evocar Pigmeu 01"] = {
87037,
},
["Evocar Pigmeu 02"] = {
87039,
},
["Evocar Pigmeu 03"] = {
87040,
},
["Evocar Pigmeu 04"] = {
87041,
},
["Evocar Pigmeu 05"] = {
87042,
},
["Hacking the Gibson FX 01"] = {
87043,
},
["Evocar Hiena 00"] = {
87044,
},
["Evocar Hiena 01"] = {
87045,
},
["Evocar Hiena 02"] = {
87046,
},
["Evocar Hiena 03"] = {
87047,
},
["Hacking the Gibson FX 02"] = {
87048,
},
["Evocar Hiena 04"] = {
87049,
},
["Evocar Hiena 05"] = {
87050,
},
["Evocar Hiena 06"] = {
87051,
},
["Hacking the Gibson FX 03"] = {
87052,
},
["Tempestade de Gelo"] = {
87053,
87055,
87103,
87406,
87408,
87469,
87470,
87472,
88239,
91020,
159475,
190201,
190203,
190204,
1243575,
1243596,
1294028,
},
["Interromper Ritual: Distrito dos Anões"] = {
87054,
},
["Interromper Ritual: Praça da Catedral"] = {
87056,
},
["Interromper Ritual: O Parque"] = {
87058,
},
["Cosmético – Dádiva do Espírito da Água"] = {
87062,
},
["Visual de Água Periódico"] = {
87063,
},
["Contraexplosão do Portal"] = {
87064,
},
["Cancel Hacking the Gibson Visual"] = {
87072,
},
["Problemas de Trogg: CM1"] = {
87073,
},
["Problemas de Trogg: CM2"] = {
87074,
},
["Problemas de Trogg: CM3"] = {
87075,
},
["Problemas de Trogg: CM4"] = {
87076,
},
["Evocar Pigmeu 06"] = {
87078,
},
["Evocar Pigmeu 07"] = {
87079,
},
["Evocar Filhote de Aranha"] = {
87082,
239946,
},
["Evocar Filhotes de Aranha"] = {
87084,
155215,
227307,
257498,
},
["Triciclo Goblínico"] = {
87090,
},
["Turbo-triciclo Goblínico"] = {
87091,
},
["Velocidade de Fusão"] = {
87094,
},
["Enredado"] = {
87097,
127763,
134111,
136878,
204195,
262122,
278820,
294329,
296135,
297857,
303603,
319262,
328314,
397022,
433809,
434003,
435420,
438349,
445742,
445744,
445765,
445766,
1252477,
},
["Poder de Lordaeron"] = {
87104,
},
["Cavaleiros da Maré do Pântano - Matar Ogro Instantâneamente"] = {
87105,
},
["Ogro do Pedregal - Matar Cavaleiro Intantâneamente"] = {
87106,
},
["À sombra do destino"] = {
87107,
88267,
88629,
89147,
89315,
89321,
90060,
90092,
91102,
93481,
93488,
93949,
94044,
94053,
94198,
94642,
97526,
},
["Teleportar Câmera 01"] = {
87108,
94096,
94279,
},
["Mestre Evocar Cena"] = {
87109,
},
["Summon Beam Target Bunny 03"] = {
87110,
},
["Enviar Ping Câmera 03"] = {
87111,
},
["Teleportar Clone"] = {
87112,
91569,
97652,
},
["Ritual de Evocação - Evocar Portal"] = {
87116,
},
["Evocar Príncipe Nadun"] = {
87119,
89077,
},
["Evocar Pigmeu Final 00"] = {
87120,
},
["Evocar Pigmeu Final 01"] = {
87121,
},
["Efeito do Projetor Holográfico - Eredar"] = {
87122,
},
["Evocar Protetor de Neferset 00"] = {
87123,
},
["Evocar Protetor de Neferset 01"] = {
87124,
},
["Efeito do Projetor Holográfico - Moa"] = {
87125,
},
["Efeito do Projetor Holográfico - Tubarão"] = {
87126,
},
["Evocar Samir FINAL"] = {
87128,
},
["Evocar Adarrah FINAL"] = {
87129,
},
["Evocar Mack FINAL"] = {
87130,
},
["Evocar Bino FINAL"] = {
87131,
},
["Enviar Ping para Todos Atores 02"] = {
87132,
},
["Mestre Enviar Ping para Todos Atores 02"] = {
87133,
},
["Protetores Ancestrais: Aura de Congelamento do Guardião"] = {
87134,
},
["Ler a Proclamação do Chefe Guerreiro"] = {
87140,
},
["Interromper Ritual: O Bazar"] = {
87144,
},
["Interromper Ritual: Vale da Honra"] = {
87145,
},
["Interromper Ritual: Portão Oeste"] = {
87146,
},
["Protetores ancestrais: Despertar"] = {
87147,
},
["Evocar Bruto de Orgrimmar"] = {
87148,
},
["Evocar Tanzar FINAL"] = {
87150,
},
["Evocar Harkor FINAL"] = {
87157,
},
["Enviar Ping para Todos Atores 03"] = {
87165,
},
["Caravana Pronta"] = {
87167,
},
["Prisão de Nyxondra"] = {
87169,
},
["O Longo Braço da Lei"] = {
87172,
87173,
205279,
205280,
},
["Ativar Evento da Caravana"] = {
87181,
},
["Evocar Bandido"] = {
87183,
},
["Aura Bandido Evocar Jogador"] = {
87184,
},
["Fale novamente com Blam: Evocar Cadáver de Dragonete + Aura"] = {
87186,
},
["Fale novamente com Blam: Evocar Ovo Selvagem"] = {
87196,
},
["Fale novamente com Blam: Evocar Ovo de Nyxondra"] = {
87197,
},
["Fale novamente com Blam: Visual de Olho"] = {
87199,
},
["Fale novamente com Blam: Evocar Olho"] = {
87203,
},
["Pecado e Punição"] = {
87204,
131556,
292485,
},
["Fale novamente com Blam: Visual de Corrupção"] = {
87206,
},
["Fale novamente com Blam: Evocar Corrupção 1"] = {
87207,
},
["Fale novamente com Blam: Evocar Corrupção 2"] = {
87208,
},
["Fale novamente com Blam: Evocar Corrupção 3"] = {
87209,
},
["Eu sou um Carrinho de Mão"] = {
87211,
},
["Inclinar para Esquerda!"] = {
87217,
},
["Fale novamente com Blam: Evocar Ovo Viável"] = {
87218,
},
["Inclinar para Direita!"] = {
87219,
},
["Poder Crepuscular"] = {
87220,
},
["Determinação Ígnea"] = {
87221,
425653,
},
["Atirar Lâmina de Bruxiceiro"] = {
87222,
},
["Evoca Loboides"] = {
87223,
87224,
},
["Evocar Caveira da Perdição"] = {
87225,
},
["Feitor Idra'kess: Abcesso de Nespirah"] = {
87227,
},
["Barreira de Fogo"] = {
87229,
87231,
95791,
},
["Embate de Raios"] = {
87234,
},
["Generic Quest Invisibility 18"] = {
87237,
},
["Poder Zero"] = {
87239,
123476,
},
["Repulsão Arcana"] = {
87249,
90709,
385958,
392075,
1214081,
1223859,
1227631,
1242071,
1242088,
1249133,
1283395,
},
["Apagar Chamas"] = {
87250,
87269,
130795,
130796,
131202,
135567,
161761,
258814,
272332,
278366,
313232,
313464,
417330,
},
["Água da Vida: Corrente de Almas"] = {
87254,
},
["Água da Vida: Efeito de Saque + Estado Fantasma"] = {
87256,
},
["Cancelar Evento"] = {
87258,
},
["Fingir de Morto Permanente (Kit de Anim de Afogado)"] = {
87259,
153706,
167503,
256136,
},
["Bandido de Agro"] = {
87260,
87261,
},
["Os Vikings Perdidos: Evocar Eric"] = {
87262,
},
["Os Vikings Perdidos: Evocar Baelog"] = {
87263,
},
["Os Vikings Perdidos: Evocar Olaf"] = {
87264,
},
["Vikings Perdidos: Aura Guardiã – Aliança"] = {
87265,
},
["O Martelo do Crepúsculo: Estado Visual do Martelo + Invis"] = {
87266,
},
["Tem Balde d'Água"] = {
87268,
87270,
},
["Checagem de Balde d'água do Jogador"] = {
87271,
},
["Dar Balde d'água para Jogador"] = {
87272,
},
["Brado Potente do Olaf"] = {
87274,
87283,
},
["Muralha de Escudos do Olaf"] = {
87275,
87282,
},
["Tiro de Valhalla do Baelog"] = {
87276,
87281,
},
["Grito de Guerra do Baelog"] = {
87277,
87280,
87285,
},
["Investida do Eric"] = {
87278,
},
["Poção de Bolso do Eric"] = {
87279,
87284,
},
["Pedregal Ataca – Caixa-de-céu"] = {
87292,
},
["Marcado para Remoção"] = {
87293,
87296,
},
["Respirando com Dificuldade"] = {
87294,
87295,
},
["Reproduzir som: Loop de Rock"] = {
87297,
},
["Chifre de Ramkahen"] = {
87298,
},
["Somente Montarias aquáticas/Aquáticas de Superfície podem Submergir"] = {
87300,
},
["Harrison Lança Som Local do Pé"] = {
87301,
},
["Som do Local do Pé do Harrison"] = {
87302,
},
["Harrison Lança Som Local da Perna"] = {
87303,
},
["Som do Local da Perna do Harrison"] = {
87304,
},
["Harrison Lança Som Local da Mão"] = {
87306,
},
["Som do Local da Mão do Harrison"] = {
87307,
},
["Harrison Lança Som Local do Ombro"] = {
87308,
},
["Som do Local do Braço do Harrison"] = {
87311,
},
["Som do Local do Ombro do Harrison"] = {
87312,
},
["Som do Local da Cabeça do Harrison"] = {
87313,
},
["Harrison Lança Som Local da Cabeça"] = {
87314,
},
["[PH] Enchanted Lantern Passive"] = {
87315,
},
["Periódico do Projetor Holográfico - Tubarão"] = {
87316,
},
["Periódico do Projetor Holográfico - Eredar"] = {
87317,
},
["Periódico do Projetor Holográfico - Moa"] = {
87318,
},
["Som de Rocha Caindo"] = {
87319,
},
["Temporizador de Rocha Caindo"] = {
87320,
},
["Véu de Areia Cintilante"] = {
87322,
},
["Concentração Pírica"] = {
87323,
},
["Som da Corda do Harrison"] = {
87331,
},
["Forçar Jogador a Montar em Goldrinn"] = {
87332,
},
["Harrison Lança Som Local da Perna SAÍDA"] = {
87333,
},
["Som da Saída do Local da Perna do Harrison"] = {
87334,
},
["Som do Balanço Longo do Harrison"] = {
87340,
},
["Dardo de Zarabatana"] = {
87341,
189453,
193258,
243575,
248988,
270302,
270510,
272693,
272704,
277409,
1253745,
1262025,
1262367,
},
["Harrison Lança Som Local da Perna SAÍDA 02"] = {
87343,
},
["Asinha da Morte"] = {
87344,
},
["Som de CORDA do Local da Perna do Harrison"] = {
87345,
},
["Som do Impacto da Estátua 02"] = {
87348,
},
["Som do Impacto da Estátua 03"] = {
87349,
},
["Som do Impacto da Estátua 04"] = {
87350,
},
["[DND] Cloned Cultist - 02 - Summon"] = {
87353,
},
["Forma Etérea"] = {
87354,
208258,
236067,
296497,
},
["Britacrânios, o Montanha: Evocar Britacrânios, o Montanha"] = {
87357,
},
["Britacrânios, o Montanha: Evocar Cho'gall"] = {
87358,
},
["Golpe do Espreitador de Tumbas"] = {
87360,
},
["Britacrânios, o Montanha: Lança Imagem Espelhada"] = {
87361,
},
["Britacrânios, o Montanha: Evocar Imagem Espelhada"] = {
87362,
},
["Britacrânios, o Montanha: Evocar Veículo de Câmera"] = {
87363,
},
["Desarmar Bombômato"] = {
87365,
},
["Misturador de Controles de Meca"] = {
87368,
},
["Começando Expressão"] = {
87371,
},
["Expressão de Vitória"] = {
87372,
},
["Invisibilidade de Missão 25"] = {
87375,
90510,
},
["Eu sou uma Jaula do Crepúsculo"] = {
87380,
},
["Maldição das Tumbas"] = {
87382,
},
["Capacete Viking"] = {
87391,
},
["Olhar de Safira"] = {
87396,
},
["Poder da Estrela"] = {
87397,
202942,
},
["Mestre Lança Ver Invis"] = {
87400,
},
["Detecção de Invisibilidade de Missão 25"] = {
87401,
89323,
90511,
93947,
94259,
},
["Ímpeto do Aventureiro"] = {
87402,
},
["Estrela em Colapso"] = {
87405,
136800,
227161,
227236,
306989,
307772,
307795,
311957,
311960,
311985,
312733,
350799,
353632,
353635,
1221150,
1221162,
1221167,
1221171,
1223174,
1223183,
1223186,
1223194,
1224785,
1226096,
1226098,
1227308,
1227349,
1227352,
1227429,
1227431,
1227432,
1227434,
1227460,
1227476,
1227702,
1233093,
1233098,
1233103,
1233104,
1233165,
1233175,
1244886,
1271343,
1319061,
1319066,
},
["Sifonar Estrelas"] = {
87409,
},
["Evocar Worgen Vândalo 01"] = {
87411,
},
["Evocar Worgen Vândalo 02"] = {
87412,
},
["Evocar Worgen Vândalo 03"] = {
87413,
},
["Evocar Worgen Vândalo 04"] = {
87414,
},
["Evocar Worgen Vândalo 05"] = {
87415,
},
["Evocar Worgen Vândalo 06"] = {
87416,
},
["Detecção de Invisibilidade de Missão 24"] = {
87418,
},
["Explosão de Chamas Sombrias"] = {
87420,
169020,
184724,
184725,
407290,
},
["Arremeter e Matar"] = {
87421,
},
["Aura Simulada de Câmera"] = {
87422,
},
["Câmera para o Raio Grande"] = {
87423,
},
["RG: Evocar Rhea"] = {
87433,
},
["RG: Evocar Imagem Espelhada do Jogador"] = {
87434,
},
["RG: Evocar Câmera"] = {
87435,
},
["RG: Mestre Força Fase/Invis"] = {
87436,
},
["RG: Cancelar Fase e Teleportar"] = {
87437,
},
["RG: Aura de Imagem Espelhada"] = {
87439,
},
["RG: Efeito de Script Jogador Lança Imagem Espelhada"] = {
87440,
},
["RG: Evocar Asa da Morte"] = {
87442,
},
["Madeira Serrada"] = {
87443,
},
["RG: Canalizar para Asa da Morte"] = {
87444,
},
["RG: Gatilho para Asa da Morte"] = {
87445,
},
["RG: Canalizar para Imagem Espelhada do Jogador"] = {
87446,
},
["Britacrânios, o Montanha: Revés do Britacrânios"] = {
87448,
},
["RG: Nota de Evocação"] = {
87456,
},
["RG: Parar Ovo"] = {
87457,
},
["Asa da Morte VoarSentarPousar"] = {
87458,
},
["RG: Evocar Ovo"] = {
87460,
},
["Cosmético – Estado de Expressão: Cair"] = {
87462,
},
["Cosmético – Variação de Posição 2"] = {
87463,
},
["PODÊ SAGRADOOOOOO"] = {
87464,
},
["Cidadão de Ventobravo: Atualizar Interações"] = {
87473,
},
["Campo de Aterramento"] = {
87474,
87514,
87725,
87726,
411914,
},
["Enviar Ping para Grifo Libertado"] = {
87475,
},
["Cidadão de Orgrimmar: Atualizar Interações"] = {
87476,
},
["Boca Ensanguentada"] = {
87478,
},
["Periodic Player Search Trigger"] = {
87482,
},
["Periodic Player Search Effect"] = {
87483,
},
["Periodic Player Search Event"] = {
87484,
},
["Evocar Goldrinn para Ysera"] = {
87486,
},
["Estado do Portal Exodar"] = {
87488,
},
["Crédito do Grifo dos Mullan"] = {
87513,
},
["Evocar Tortolla para Ysera"] = {
87516,
},
["Visual de Raios do Campo de Aterramento"] = {
87517,
},
["Laço da Princesa"] = {
87519,
},
["Evocar Aviana para Ysera"] = {
87522,
},
["Extrema Unção"] = {
87524,
},
["Ascensão à Luz"] = {
87525,
},
["Lembra-te da Luz - Mestre Gatilho de Evocação"] = {
87530,
},
["Remember the Light - Summon Anchorite Avuun"] = {
87534,
},
["Remember the Light - Summon Prophet Velen"] = {
87536,
},
["Remember the Light - Summon Magtoor"] = {
87538,
},
["Substituição da Animação do Harrison"] = {
87541,
},
["Expressão do Chefe Salva Sombria"] = {
87542,
},
["Um Calafrio Corre Por Sua Espinha"] = {
87569,
294293,
},
["Gatilho Periódico de Ordens da Sombra"] = {
87576,
},
["Gatilho Periódico da Ordens da Chama"] = {
87581,
},
["Criar Dispositivo de Ativação Titânico"] = {
87585,
},
["Ex-FEK: Evocar Amakkar"] = {
87589,
},
["Ex-FEK: Evocar Gargal"] = {
87590,
},
["Ex-FEK: Evocar Jurrix"] = {
87591,
},
["Ex-FEK: Ativar Aura"] = {
87592,
},
["Impacto Abrasador de Jurrix"] = {
87593,
87612,
},
["Distorção Temporal de Jurrix"] = {
87596,
87598,
87611,
},
["Lançamento Reverso Caminhada Sombria"] = {
87600,
},
["Evocar Bunny de Caminhada Sombria"] = {
87605,
},
["Brado Potente do Gargal"] = {
87606,
87614,
},
["Muralha de Escudos do Gargal"] = {
87607,
87613,
},
["Golpe no Rim de Amakkar"] = {
87608,
},
["Poção de Bolso de Amakkar"] = {
87609,
87610,
},
["Bola de Fogo do Guardião Titânico"] = {
87620,
},
["Linha de Rajada"] = {
87621,
87652,
87855,
87856,
87860,
88779,
88781,
91104,
91110,
91115,
91129,
95757,
},
["Ativar Guardião"] = {
87623,
},
["Sombras Sufocantes"] = {
87624,
87629,
186350,
190482,
190736,
221208,
221217,
249465,
249466,
249467,
274245,
340571,
414144,
420472,
422806,
422811,
424728,
425581,
431293,
431294,
1246589,
1246735,
},
["Busca Sombras Sufocantes Periódica"] = {
87625,
},
["[DNT] Cancel"] = {
87626,
367625,
368565,
372676,
375202,
398955,
399791,
406226,
406248,
407340,
416274,
416724,
417267,
417305,
417389,
417719,
417850,
419515,
419525,
421498,
421582,
421871,
422231,
423091,
423112,
423492,
429367,
429369,
430449,
434238,
434239,
434392,
434882,
434959,
434988,
435545,
437220,
444464,
445472,
455965,
455999,
456009,
456014,
456015,
456016,
456019,
456484,
456921,
463336,
1231193,
1231269,
1231791,
1239462,
1239465,
1239796,
1239921,
1240087,
1241607,
1241891,
1246646,
1266226,
1276886,
1279776,
1281346,
1282102,
1286030,
1286031,
1286032,
},
["Biscoito da Sorte"] = {
87628,
88019,
},
["Estado de Sede de Sangue"] = {
87631,
},
["Impacto de Concussão"] = {
87632,
87638,
212127,
273388,
336875,
367975,
400296,
1296247,
1297860,
1299947,
},
["Periódico de Procura do Impacto de Concussão"] = {
87633,
},
["Remember the Light - Reapply Quest Invis"] = {
87639,
},
["Banquete de Dragão Grelhado"] = {
87643,
87763,
88011,
},
["Banquete de Frutos do Mar Magnífico"] = {
87644,
87806,
88036,
},
["Isca de Penas"] = {
87646,
88017,
},
["Café Expresso Fogo Estelar"] = {
87648,
88045,
},
["Satisfeito"] = {
87649,
1276012,
},
["Ex-KEF: Guardian Aura - Horde"] = {
87651,
},
["Carapaça Crepscular"] = {
87654,
},
["Infusão Crepuscular"] = {
87655,
95564,
},
["Ruína Decrépita"] = {
87656,
},
["Afluxo Ardente de Adrenalina"] = {
87657,
},
["Queda Quase Fatal"] = {
87658,
},
["Olhar Fulgurante"] = {
87659,
87660,
87661,
87662,
87663,
87665,
89001,
89002,
89013,
89208,
194312,
209254,
209255,
209263,
209268,
209278,
209282,
1308818,
},
["Inicializar Artilheiro de Cauda"] = {
87664,
},
["Notificar Espreitador de Presença"] = {
87674,
},
["Evocar Soldado do Mar Parrudo"] = {
87675,
},
["Ataque Amplo"] = {
87680,
88102,
88105,
324758,
325163,
},
["Evocar Soldado Inconsciente"] = {
87681,
},
["Evocar Bombardeiro"] = {
87682,
185760,
186131,
186139,
311398,
319344,
},
["Vingança do Dragão"] = {
87683,
},
["Britacrânios, o Montanha: Nuvem de Tempestade de Raios"] = {
87685,
},
["Lançamento de Raio Invisível Genérico Reverso"] = {
87687,
},
["Mudar Jogador de Fase"] = {
87688,
88111,
130750,
},
["Harrison Envia Ping para Avião"] = {
87695,
},
["Clonar Ping do Avião"] = {
87696,
},
["Lançamento Reverso de Montaria S2 (Alvo Atual)"] = {
87700,
},
["Capacete para Bicicleta"] = {
87703,
},
["Explosão de Brigão"] = {
87705,
},
["Peças do Brigão 00"] = {
87706,
},
["Peças do Brigão 01"] = {
87708,
},
["Peças do Brigão 02"] = {
87711,
},
["Teleporte para Itharius"] = {
87712,
},
["[DND] Summon Mossflayer Abducter"] = {
87714,
87715,
95995,
},
["Totem da Tempestade"] = {
87720,
114569,
114675,
127010,
210651,
210652,
262396,
262397,
304673,
382765,
},
["Raio A"] = {
87721,
},
["Raio B"] = {
87722,
},
["Raio C"] = {
87723,
},
["Raios Prismáticos"] = {
87724,
},
["Evocar Oficial"] = {
87730,
},
["Evocar Tropas Marítimas"] = {
87731,
},
["Torrente de Cura"] = {
87735,
145386,
},
["ODAMV 2: Evocar Lucien"] = {
87737,
},
["Evocar Soldado 01"] = {
87738,
},
["Helgrum - Master Summon Trigger"] = {
87739,
},
["ODAMV 2: Transformação de Lucien 1"] = {
87741,
},
["Encolher Mundo"] = {
87743,
},
["Evocar Soldado 02"] = {
87744,
},
["Andar (Substituição da Animação)"] = {
87745,
},
["Cai de cabeça: Canal de Câmera"] = {
87746,
},
["Lançar Meteoro"] = {
87747,
},
["ODAMV 2: Transformação de Lucien 2"] = {
87748,
},
["Cai de cabeça: Evocar Intendente Régis"] = {
87752,
},
["Erupção Fulgurante"] = {
87753,
87754,
87755,
89547,
244912,
375059,
375061,
},
["Descoberta do Trono das Marés"] = {
87758,
},
["Cai de cabeça: Evocar Guarda do Abismo Sombrio"] = {
87760,
},
["Visual da Nuvem"] = {
87769,
},
["Estouro Eólico"] = {
87770,
88858,
89638,
157352,
171189,
189766,
269914,
270155,
275877,
370138,
371812,
384761,
385170,
387021,
392424,
427045,
1243102,
1296700,
},
["Golpe Certo"] = {
87771,
103693,
375988,
},
["Diamant Ping 006"] = {
87773,
},
["Diamant Ping 006, Mestre"] = {
87774,
},
["Diamant Ping 007"] = {
87775,
},
["Diamant Ping 007, Mestre"] = {
87776,
},
["Vasculhar Nuvem"] = {
87777,
},
["Velocidade Desesperada"] = {
87780,
},
["Evocar Torreta"] = {
87781,
351290,
},
["Ride Vehicle Seat 3 - JSB"] = {
87782,
},
["ODAMV 2: Andar no Veículo - Assento 8"] = {
87783,
},
["Ver Invis de Missão 1 - Veículo"] = {
87785,
},
["ODAMV 2: Sussurro de Chefe de Lucien 08"] = {
87786,
},
["Cai de cabeça: Evocar Taley"] = {
87787,
},
["ODAMV 2: Efeito de Clima Ensolarado"] = {
87788,
},
["Cai de cabeça: Evocar Estalajadeiro Nerius"] = {
87789,
},
["ODAMV 2: Evocar o Sol"] = {
87790,
},
["Cai de cabeça: Evocar Bruto das Cavernas"] = {
87792,
},
["Cancelar Transformar"] = {
87797,
},
["Lançamento Reverso de Subir na Torreta de Cauda"] = {
87798,
},
["ODAMV 2: Sussurro de Chefe de Lucien 09"] = {
87799,
},
["ODAMV 2: Sussurro de Chefe de Lucien 10"] = {
87800,
},
["ODAMV 2: Evocar Asa da Morte Covarde"] = {
87802,
},
["Aura de Ovo de Aranha"] = {
87803,
},
["ODAMV 2: Visual de Elmo"] = {
87808,
},
["ODAMV 2: Sussurro de Chefe de Lucien 11"] = {
87809,
},
["ODAMV 2: Sussurro de Chefe de Lucien 12"] = {
87810,
},
["ODAMV 2: Ejetar Passageiro 8"] = {
87811,
},
["ODAMV 2: Forçar Evocar Asa da Morte Covarde"] = {
87814,
},
["Libertando Wil'hai: Tentáculo Horrendo - Efeito Básico"] = {
87815,
},
["Lente do Sol - Efeito Completo"] = {
87817,
},
["ODAMV 2: Efeito de Queda do Asa da Morte"] = {
87818,
},
["Feitiço de Conclusão da Ignição"] = {
87819,
},
["Script de Ver Invis 10"] = {
87821,
},
["ODAMV 3: Evocar Elfa Noturna Atraente"] = {
87823,
},
["ODAMV 3: Evocar Humana Atraente"] = {
87824,
},
["ODAMV 3: Evocar Orquisa Atraente"] = {
87825,
},
["ODAMV 3: Evocar Elfa Sangrenta Atraente"] = {
87826,
},
["ODAMV 3: Andar no Veículo - Assento 5 (ES)"] = {
87830,
},
["Cave In"] = {
87831,
},
["Velocidade de Invisibilidade"] = {
87833,
},
["Correndo Livre"] = {
87840,
94098,
223350,
262421,
},
["ODAMV 3: Andar no Veículo - Assento 5 (EN)"] = {
87847,
},
["ODAMV 3: Andar no Veículo - Assento 5 (Humana)"] = {
87848,
},
["ODAMV 3: Andar no Veículo - Assento 5 (Orquisa)"] = {
87849,
},
["TDDC 3: Voar"] = {
87853,
},
["ODAMV 3: Evocar Thedurin"] = {
87857,
},
["ODAMV 3: Evocar Lucien"] = {
87858,
},
["Punhos de Fogo"] = {
87859,
87874,
87896,
87897,
},
["Punhos de Gelo"] = {
87861,
87899,
87900,
87901,
},
["Visual do Estado de Morte"] = {
87862,
},
["Coma o Ovo"] = {
87863,
},
["Ver Invis de Missão 21"] = {
87868,
89950,
90742,
99355,
},
["Ver Invis de Missão 22"] = {
87869,
89951,
94525,
97995,
},
["Tormenta"] = {
87870,
114994,
119875,
123633,
124069,
171471,
171475,
171476,
179417,
179514,
188369,
192234,
199920,
199948,
200198,
200908,
210770,
210774,
210822,
210838,
266015,
268187,
268188,
272331,
274435,
274437,
274438,
386024,
386025,
418784,
422997,
422998,
422999,
423001,
452201,
454009,
454015,
466921,
466931,
466940,
466947,
466950,
1223147,
1291181,
1292812,
1292813,
1292814,
},
["Invisibilidade de Missão Genérica 21"] = {
87871,
},
["Invisibilidade de Missão Genérica 22"] = {
87872,
},
["Ventania Violenta"] = {
87875,
87880,
136867,
136869,
136876,
136877,
136879,
136889,
},
["ODAMV 3: Martek Sussurro do Chefe 04a"] = {
87876,
},
["ODAMV 3: Martek Sussurro do Chefe 04b"] = {
87877,
},
["ODAMV 3: Martek Sussurro do Chefe 04c"] = {
87878,
},
["ODAMV 3: Martek Sussurro do Chefe 04d"] = {
87879,
},
["ODAMV 3: Martek Sussurro do Chefe 05"] = {
87881,
},
["ODAMV 3: Martek Sussurro do Chefe 06"] = {
87882,
},
["ODAMV 3: Martek Sussurro do Chefe 07"] = {
87883,
},
["ODAMV 3: Martek Sussurro do Chefe 08"] = {
87885,
},
["ODAMV 3: Martek Sussurro do Chefe 09a"] = {
87886,
},
["ODAMV 3: Martek Sussurro do Chefe 09b"] = {
87888,
},
["ODAMV 3: Martek Sussurro do Chefe 09c"] = {
87889,
},
["ODAMV 3: Martek Sussurro do Chefe 09d"] = {
87890,
},
["ODAMV 3: Martek Sussurro do Chefe 10"] = {
87892,
},
["ODAMV 3: Martek Sussurro do Chefe 11"] = {
87893,
},
["ODAMV 3: Martek Sussurro do Chefe 12"] = {
87894,
},
["ODAMV 3: Martek Sussurro do Chefe 13"] = {
87895,
},
["Cólera Vulcânica"] = {
87903,
87910,
},
["Realimentação"] = {
87904,
108934,
196035,
198412,
360466,
},
["Tempestinha"] = {
87905,
87906,
87907,
87908,
87913,
87914,
87919,
88272,
},
["ODAMV 3: Martek Sussurro do Chefe Vazio"] = {
87911,
},
["ODAMV 3: Socar Asa da Morte"] = {
87912,
},
["Churrascão Goblin"] = {
87915,
87916,
},
["Petrificar Pele"] = {
87917,
},
["Tremores"] = {
87920,
87931,
87932,
125176,
265349,
315761,
376257,
376258,
376260,
390554,
},
["Crédito pela Morte do Embaixador"] = {
87924,
},
["Nova de Ar"] = {
87933,
},
["Crédito pela Morte do Cavalheiro"] = {
87936,
},
["Crédito pela Morte do Artista"] = {
87938,
},
["Crédito pela Morte do Estrela"] = {
87939,
},
["Cancelar Aura Guardiã do Roda-vento"] = {
87940,
},
["Roda-vento do Lorvarius, Evocado Vermelho"] = {
87941,
},
["Informar Controlador de Pulo"] = {
87942,
},
["Teleporte: Templo Completado"] = {
87943,
},
["Temporizador de Fase Final do Templo"] = {
87944,
},
["Show de Luzes"] = {
87949,
},
["Um rolé com Almada: Visual do Vagonete da Mina"] = {
87955,
},
["Viagem de Foguete para os Ermos"] = {
87956,
142902,
},
["Criar Raposa do Deserto"] = {
87960,
},
["Criar Cobertura Raposa do Deserto"] = {
87961,
},
["Ver Fagulhas de Raposa do Deserto"] = {
87962,
},
["Criar Raposa"] = {
87963,
},
["Interação da Raposa do Deserto"] = {
87964,
},
["Alimentando a Ninhada"] = {
87966,
},
["Raio de Ativação"] = {
87968,
},
["Liberar Raio"] = {
87970,
87979,
87980,
},
["Interação da Moda utilitária"] = {
87974,
},
["Criar Cobertura Uniforme"] = {
87975,
},
["Ovo de Rastejante"] = {
87978,
434558,
},
["Ver Centelhas do Soldado"] = {
87981,
},
["Suco de Rastejante"] = {
87982,
},
["Transformação do Soldado Morto 01"] = {
87983,
},
["Transformação do Soldado Morto 02"] = {
87984,
},
["Barragem de fogo antiaéreo"] = {
87985,
},
["Transformação do Soldado Morto 03"] = {
87986,
},
["Transformação do Soldado Morto 04"] = {
87987,
},
["Estado do Caixote"] = {
87992,
},
["Atirar o CLAP"] = {
87996,
},
["Peixe-pedra Cozido"] = {
88003,
},
["Fígado-quente de Basilisco"] = {
88004,
},
["Crocolisco com Molho de Cerveja"] = {
88005,
},
["Escondidinho Esturricado"] = {
88006,
},
["Fogo Arcano"] = {
88007,
},
["Tônico de Natação de Romprata"] = {
88008,
88026,
88416,
},
["Truta da Montanha Grelhada"] = {
88012,
},
["Biscoito de Chocolate"] = {
88013,
},
["Gratinado de Crocolisco"] = {
88014,
},
["Cervaforte Malzibirra"] = {
88015,
},
["Delícia de Rabo de Sabichão"] = {
88016,
},
["Fritada de Peixe"] = {
88018,
},
["Dragão Grelhado"] = {
88020,
},
["Sopa Nutritiva de Frutos do Mar"] = {
88021,
},
["Espíritos das Terras Altas"] = {
88022,
},
["Mortalha Dourada"] = {
88023,
},
["Filé de Lavascama"] = {
88024,
},
["Canja de Lavascama"] = {
88025,
},
["Escudo de Tempestade"] = {
88027,
93059,
93060,
136748,
166335,
166336,
372491,
372494,
411742,
411743,
411744,
438597,
438598,
1280292,
1280293,
},
["Tocaieiro Mal Passado"] = {
88028,
},
["Assado de Tocaieiro"] = {
88030,
},
["Muçum com Molho de Cogumelos"] = {
88031,
},
["Lebiste em Conserva"] = {
88033,
},
["Sushi de Barriga-preta"] = {
88034,
},
["Olho Salgado"] = {
88035,
},
["Caranguejo Temperado"] = {
88037,
},
["Romprata Ice Roubada"] = {
88038,
},
["Cabeça Cortada de Sabichão"] = {
88039,
},
["Resíduo de Ametista"] = {
88041,
88049,
},
["Enguia no Espetinho"] = {
88042,
},
["Chá Gelado da Ilha Sul"] = {
88044,
},
["Filé de Tartaruga Macio"] = {
88046,
},
["Bobó de Cristalva"] = {
88047,
},
["Detonação Estática"] = {
88048,
},
["Absorção Estática"] = {
88050,
},
["Ping de Ataque-me"] = {
88051,
},
["Aura de Ataque-me"] = {
88052,
116459,
},
["Ilustre Grão-mestre Cozinheiro"] = {
88054,
},
["Vento Crescente"] = {
88057,
88058,
195263,
},
["Homotauro"] = {
88059,
88062,
88069,
88070,
},
["Golpe Eólico"] = {
88060,
88061,
},
["Energizar Elemental"] = {
88065,
372665,
408678,
409188,
425867,
},
["Criar Uniforme"] = {
88068,
},
["Raio Ígneo Arcano"] = {
88072,
},
["Ventos Cortantes"] = {
88081,
328541,
373526,
376802,
384095,
384099,
385484,
385644,
386872,
389266,
389874,
391113,
391114,
391116,
391731,
391741,
397037,
433082,
433084,
433088,
433089,
433102,
433104,
433105,
433184,
433185,
433186,
435232,
435233,
435234,
435235,
435237,
435241,
435243,
435244,
435245,
435246,
435247,
435248,
435249,
435250,
435251,
435252,
435253,
435254,
1217407,
1217408,
1217409,
1217410,
1217411,
1217412,
1217413,
1248946,
},
["Evocar Grifo Possuído dos Mullan"] = {
88083,
},
["Raio de Gelo Arcano"] = {
88093,
},
["Carregando Filhote de Presamatos"] = {
88095,
},
["Aura de Erre-me"] = {
88103,
},
["Ping de Erre-me"] = {
88104,
},
["Raio do Crepúsculo"] = {
88106,
88209,
88255,
98138,
105249,
105263,
107965,
110286,
434145,
},
["Inicializar Gluglu"] = {
88107,
},
["Evocar Schnottz 00"] = {
88108,
},
["Evocar Ve'vah"] = {
88109,
},
["Aura de Combate do Ataque do Barbarruiva"] = {
88110,
},
["Ver Invis Q1"] = {
88112,
},
["Criador Evoca Gluglu"] = {
88116,
},
["Evocar Gluglu"] = {
88117,
235324,
},
["Atirar o CLAP no Gluglu"] = {
88118,
},
["Enviar Ping para Gluglu"] = {
88119,
},
["Enviar Ping para Schnottz"] = {
88121,
},
["Forgotten Hill – Force Cast"] = {
88122,
},
["Expressão do Chefe na Carga Estática"] = {
88125,
},
["Ping de Limpeza"] = {
88128,
96450,
96451,
},
["Lâminas Rodopiantes"] = {
88133,
88136,
90396,
90397,
90960,
90962,
209378,
273910,
273911,
273916,
273922,
313160,
313631,
327270,
327296,
327336,
343692,
343698,
417430,
417511,
417512,
417513,
417514,
417516,
417517,
417540,
},
["Teleporte para Cutscene"] = {
88139,
91616,
},
["Alvo da Flor"] = {
88140,
},
["Limpeza"] = {
88143,
168871,
172096,
172136,
179540,
179544,
179702,
179788,
179973,
180099,
188754,
215238,
262271,
269743,
298819,
299311,
299462,
303509,
333830,
343513,
345354,
347752,
355046,
363177,
372531,
404056,
406949,
406951,
412220,
419747,
420363,
430976,
445071,
446761,
459442,
467219,
},
["Essência do Crepúsculo"] = {
88146,
89284,
89288,
},
["Evocações da Colina Esquecida"] = {
88149,
},
["Picada de Aranha"] = {
88151,
97370,
154447,
452229,
},
["Evocar Lanque"] = {
88152,
88166,
88212,
88291,
88292,
88450,
96601,
},
["Envenenar Barriga"] = {
88154,
},
["Checagem de Objetivo do Ataque do Barbarruiva"] = {
88156,
},
["Ping de Elegibilidade do Chefe Para o Ataque do Barbarruiva"] = {
88158,
},
["Visual da Flor de Fogo"] = {
88164,
},
["Visual de Florescer Gélido"] = {
88165,
},
["Garganta Abrasadora Aura Guardiã"] = {
88167,
},
["Generic Camera Channeling Beam"] = {
88168,
},
["Florescer Gélido"] = {
88169,
88177,
},
["Explosão Nebulosa"] = {
88170,
100714,
100751,
100756,
100758,
100759,
138856,
385558,
},
["Passar por Cima de Facção -> Horda"] = {
88172,
},
["Passar por Cima de Facção -> Aliança"] = {
88174,
},
["Asfixiar"] = {
88175,
93422,
93423,
93424,
108194,
221562,
285266,
457934,
457937,
457959,
457975,
},
["Golpe de Estase"] = {
88178,
},
["Teleporte de Cutscene"] = {
88179,
89484,
},
["Grifo de Pedra"] = {
88180,
},
["Torque de Prata para Pescoço"] = {
88181,
},
["Veneno Letárgico"] = {
88182,
88184,
273124,
440162,
},
["Forma de Vapor"] = {
88186,
},
["Fluxo Estático"] = {
88189,
88207,
88211,
},
["Detonação de Fluxo Estático"] = {
88190,
88208,
},
["Golpes Brutais"] = {
88192,
276710,
302209,
302211,
453788,
453790,
453792,
},
["Capturado"] = {
88200,
133130,
133142,
133151,
181701,
204171,
225373,
239823,
251722,
253564,
269824,
271918,
272894,
273341,
283602,
299731,
300960,
305926,
307822,
316734,
340104,
356130,
387561,
398902,
405602,
445773,
473831,
1260230,
1260243,
},
["Fonte Curativa"] = {
88201,
411910,
411911,
},
["Punhos de Infuso Arcano"] = {
88204,
},
["Disfarce de Planta"] = {
88205,
88715,
88728,
},
["Periódico de Disfarce de Planta"] = {
88206,
},
["Uniforme"] = {
88210,
},
["Lançamento Reverso do Fluxo Estático"] = {
88216,
},
["Crepúsculo Flamejante"] = {
88218,
88219,
},
["Evocar a Imagem do Arquiduque Calcinder"] = {
88220,
},
["Visual do Fogo do Calcinder"] = {
88221,
},
["Expressão do Chefe no Fluxo Estático"] = {
88222,
},
["Passeio louco de vagonete: Visual do Vagonete da Mina"] = {
88223,
},
["Faça alguma coisa útil - Uniforme 01"] = {
88225,
},
["Chamas Carmesim"] = {
88226,
88231,
88232,
88233,
},
["Script de Uniforme Reformado de Soldado"] = {
88236,
},
["Carregando o Olho do Crepúsculo"] = {
88237,
},
["Enviar Ping para o Preguiçoso"] = {
88240,
},
["Chamar os Ventos"] = {
88244,
88276,
88772,
},
["Ping de Pouso do Chefe"] = {
88245,
},
["Ping do Cavalgador de Pouso do Chefe"] = {
88246,
},
["Chegada do Ventorror"] = {
88247,
},
["Ventorror"] = {
88248,
},
["Forçar Lançamento de Enviar Ping para Preguiçoso"] = {
88249,
},
["Bomba no Peito"] = {
88250,
88352,
},
["Olhares de Cho'gall"] = {
88252,
},
["Roubar Mel"] = {
88254,
},
["Destreza do Dragão Noturno"] = {
88257,
},
["Evocar Grifo Possuído do Barbarruiva"] = {
88258,
},
["Criar Tripetricina do Crepúsculo"] = {
88259,
},
["Boneca Vodu Zandalari"] = {
88262,
},
["Evocar Bomba"] = {
88265,
302488,
},
["Sistema de Mira de Arremessar Bomba"] = {
88268,
},
["Aura de Missão do Balde d'Água"] = {
88269,
},
["Guiar Oaf"] = {
88277,
},
["Forçar Jogador a Guiar Oaf"] = {
88278,
},
["A Favor do Vento de Altairus"] = {
88282,
},
["Cosmetic - Chains (Base -> Right Hand, Thinner)"] = {
88283,
},
["Cosmetic - Chains (Base -> Left Hand, Thinner)"] = {
88284,
},
["Contra o Vento de Altairus"] = {
88286,
413319,
},
["Oaf Grab Targetting"] = {
88289,
},
["Chuva Ácida"] = {
88290,
88301,
91216,
134378,
139845,
139847,
139848,
139850,
378443,
378463,
378597,
438586,
439673,
441184,
441195,
441200,
441202,
474168,
474175,
474180,
474184,
474187,
474188,
},
["Cancelar Aura de Missão do Balde d'Água"] = {
88293,
},
["Gauntlent Started Event 01"] = {
88294,
},
["Destruir Rosas de Meara"] = {
88297,
},
["Destruir Boneca da Aprika"] = {
88298,
},
["Destruir Martelo de Parlan"] = {
88299,
},
["Parvo Esmaga"] = {
88300,
},
["Gauntlent Started Event 02"] = {
88302,
},
["Evocar Guia de Bruxo"] = {
88303,
},
["Baú da Guilda"] = {
88304,
88306,
},
["Anõezinhos mal-humorados: Sufocando"] = {
88305,
},
["Ventos de Distorção"] = {
88314,
128462,
132668,
414574,
},
["Visual Amarelo de Armar"] = {
88315,
},
["Visual Laranja de Armar"] = {
88316,
},
["Visual Vermelho de Armar"] = {
88317,
},
["Espelhar Nível de Item"] = {
88318,
},
["Estado Acionado de Bomba Grudenta"] = {
88319,
},
["Saque Noturno"] = {
88320,
117990,
},
["De Volta ao Jogo"] = {
88323,
},
["Evocar Guia de Guerreiro"] = {
88326,
},
["Evocar Guia de Ladino"] = {
88328,
},
["Gatilho Periódico de Bomba Grudenta"] = {
88329,
},
["Saco de Diabrete Encantado"] = {
88330,
88354,
},
["Draco de Pedra Vulcânico"] = {
88331,
},
["Tornar Ogros Gar'gol Respeitados"] = {
88334,
},
["Draco do Vento Leste"] = {
88335,
},
["Portal Effect: Tol Barad - Fail - Too Low Level"] = {
88336,
},
["Helix Guia"] = {
88337,
},
["Efeito de Portal: Tol Barad"] = {
88339,
88341,
},
["Evocar Guia de Mago"] = {
88340,
},
["Teleporte: Tol Barad"] = {
88342,
88344,
89597,
89598,
218595,
},
["Saque"] = {
88343,
118045,
118047,
118049,
151222,
173847,
178479,
190347,
205910,
213302,
255610,
256162,
256164,
316606,
316611,
321199,
344794,
345071,
361520,
361527,
362269,
362657,
363134,
363158,
363759,
366755,
366775,
372454,
390903,
390905,
390906,
390991,
391985,
393390,
408738,
410251,
425085,
443866,
459628,
465774,
467471,
467472,
467473,
467474,
467475,
467476,
467477,
467478,
467479,
1218106,
},
["Portal: Tol Barad"] = {
88345,
88346,
121860,
121861,
333312,
},
["Evocar Guia de Sacerdote"] = {
88347,
},
["Desligado"] = {
88348,
91732,
},
["Ride Face Targetting"] = {
88349,
},
["Helix Ride Face Timer Aura"] = {
88351,
},
["Forçar Lançamento Ejetar Passageiro 1"] = {
88353,
},
["Mestre Enviar Ping Ve'vah 01"] = {
88355,
},
["Evocar Guarda-costas"] = {
88356,
},
["Enviar Ping Ve'vah"] = {
88358,
},
["Carregando Lenha"] = {
88361,
167542,
186005,
1232536,
},
["Mestre Enviar Ping Ve'vah 02"] = {
88364,
},
["Enviar Ping Ve'vah 02"] = {
88365,
},
["Barreira Vil"] = {
88366,
157297,
181966,
184053,
185249,
202955,
202971,
234222,
235424,
235639,
416251,
1250238,
1250240,
},
["Repulsão Demoníaca"] = {
88367,
},
["Checagem de Aura de Duelo"] = {
88368,
},
["Segurar Arma de Arremesso"] = {
88373,
236750,
},
["Atacar Usando Arma de Arremesso"] = {
88374,
448514,
},
["Analisador de Letalidade"] = {
88375,
},
["Teleportar para Mestre"] = {
88378,
},
["Procurando Cobertura!"] = {
88379,
},
["Bolota de Fumaça"] = {
88385,
},
["Batida do Coração do Mestre do Esquadrão G.O.P.E."] = {
88401,
},
["Evocação do Mestre do G.O.P.E."] = {
88409,
},
["Ver Garona na Ravina de Sangue"] = {
88413,
},
["Ver Olho na Ravina de Sangue"] = {
88414,
},
["Ver Olho na Fenda Negra"] = {
88415,
105867,
105968,
},
["Criar Tônico de Natação de Romprata"] = {
88417,
},
["Encher Frasco da Fornalha"] = {
88418,
},
["Golpe com Tronco"] = {
88421,
220955,
},
["Cura da Natureza"] = {
88423,
173406,
311698,
426186,
461703,
},
["Abelhas! ABELHAS!"] = {
88425,
},
["Borrifar Abelhas"] = {
88426,
},
["Evocar Fluido de Nespirah"] = {
88429,
},
["Resposta de Imunidade"] = {
88431,
},
["Coletor de Sucata Magnetizado"] = {
88434,
},
["Deslocado"] = {
88438,
170295,
170298,
},
["Evocar Tremechão Atado"] = {
88439,
},
["Retalhos"] = {
88440,
88441,
88442,
240064,
},
["Evocar Retalho Mestre"] = {
88443,
},
["Renascimento Demoníaco"] = {
88448,
88461,
},
["Atraindo"] = {
88449,
123799,
355131,
355181,
389153,
394239,
1234073,
},
["Dança Infecciosa do Lanque"] = {
88451,
88586,
},
["Canhão Criogênico de Pico-léguas"] = {
88452,
},
["Congelando os canos: Mochila do Canhão Criogênico de Pico-léguas"] = {
88454,
},
["Marcador de Localização (Verde)"] = {
88455,
95474,
},
["Evocar Caldeirão da Guilda - Horda"] = {
88456,
},
["Evocar Dançarina 1"] = {
88457,
},
["Marcador de Localização (Amarelo)"] = {
88458,
},
["Evocar Dançarina 2"] = {
88459,
},
["Evocar Dançarina 3"] = {
88460,
},
["Evocar Draco Preto Capturado Como Isca"] = {
88463,
},
["Correia de Fase"] = {
88465,
},
["Explosão de Diabrete"] = {
88468,
},
["Evocar Diabrete Assíncrono"] = {
88471,
},
["Recrutador de Missões"] = {
88476,
},
["Cancelar Recrutador"] = {
88477,
88574,
},
["Todos estão loucos... e mortos... por sorvete!: Enganchar Empregado Morto"] = {
88478,
},
["Todos estão loucos... e mortos... por sorvete!: Gancho"] = {
88479,
},
["Carro-foguete desce pelo buraco: Capacete de Mergulho do Barcódromo - Secundário sob a Água"] = {
88480,
},
["Carruagem do Martelo do Crepúsculo, 4 Rodas Coberta"] = {
88483,
},
["Carruagem do Martelo do Crepúsculo, 4 Rodas"] = {
88485,
},
["Carruagem do Martelo do Crepúsculo, 2 Rodas"] = {
88486,
},
["Evocar Traidor de Ramkahen 01"] = {
88487,
},
["Evocar Traidor de Ramkahen 02"] = {
88488,
},
["Evocar Alto Profeta"] = {
88489,
},
["Golpe do Ceifador"] = {
88490,
91723,
},
["Ping de Ataque do Desertor Presa do Dragão"] = {
88494,
},
["Colher"] = {
88495,
88497,
88501,
275196,
275197,
278063,
328994,
332866,
364319,
426537,
474631,
},
["Evocar Máquina Voadora da Irmandade"] = {
88498,
},
["Ping de Piedade do Desertor Presa do Dragão"] = {
88499,
},
["Holding Lance Test Aura"] = {
88500,
},
["Evocar Defensor do Caldeirão"] = {
88502,
},
["Repulsão (hw)"] = {
88504,
},
["Intro Cidade Perdida"] = {
88505,
},
["Evocar Arma de Presa do Dragão"] = {
88506,
},
["Pronto para Colheita"] = {
88508,
},
["Arco-íris Horripilante"] = {
88509,
89620,
},
["Summon Lost City Intro Betrayal Camera"] = {
88510,
},
["Forcecast Uldum Intro Betrayal Master"] = {
88513,
},
["Efeito de Batendo em Você Proc"] = {
88519,
},
["Gatilho de Batendo em Você Proc"] = {
88520,
},
["Colheita Descontrolada"] = {
88521,
},
["Restrições de Segurança: Off-line"] = {
88522,
},
["Evocar Traidor de Ramkahen 03"] = {
88523,
},
["Chama Líquida"] = {
88524,
},
["Forcecast Summon Lost City Intro Betrayal Camera"] = {
88525,
},
["Libertar Manticorinha"] = {
88527,
},
["Efeito de Tela do Sermão do Crepúsculo"] = {
88528,
},
["Liberte as manticorinhas: Evoca uma Manticorinha de Alcândora"] = {
88532,
},
["Salto de Yetimus"] = {
88533,
},
["Arrebentação Yetimus"] = {
88535,
},
["Mãos Pesadas"] = {
88537,
352766,
},
["Evocar Corcel Descarnado"] = {
88542,
},
["Cavalgar Corcel Descarnado"] = {
88543,
},
["De onde ele veio: Efeito de Banimento"] = {
88545,
},
["Tripetricina Consagrada"] = {
88547,
},
["Corda do Dominador"] = {
88548,
},
["De onde ele veio: Evocar Efeito de Banimento"] = {
88549,
},
["Aura Cosmética do Bombardeio do Dragão Vermelho"] = {
88550,
},
["Generic Camera Channel - LAB"] = {
88552,
107340,
107341,
},
["Destrancando Baús da Caravana do Crepúsculo"] = {
88553,
},
["Liberte os filhotes de mantícora: Efeito de Saque"] = {
88554,
},
["Todos estão loucos... e mortos... por sorvete!: Efeito de Saque"] = {
88556,
},
["Evocar Abbes Thado"] = {
88559,
88564,
},
["Evocar Orkus"] = {
88560,
88575,
89983,
90000,
90132,
90205,
358793,
358795,
},
["Cidade Perdida - Canal de Transformação"] = {
88561,
},
["Evocar Jãozinho Manda-Muito"] = {
88562,
},
["Evocar Alta-executora Darthalia"] = {
88563,
},
["Betrayal Dummy"] = {
88565,
},
["Liberte os filhotes de mantícora: Visual de Capacete de Mergulho de Mantícora"] = {
88567,
},
["Gatilho para Abbes Thado"] = {
88571,
},
["Evocar Joãozinho"] = {
88576,
89296,
},
["Gatilho para Orkus"] = {
88577,
},
["Gatilho para Joãozinho"] = {
88581,
},
["Mestre Crepuscular dos Ares: Evocar Lamicárdio 1b"] = {
88591,
},
["Mestre Crepuscular dos Ares: Evocar Lamicárdio 2b"] = {
88592,
},
["Mestre Crepuscular dos Ares: Kit de Animação Acovardar"] = {
88598,
},
["Mestre Crepuscular dos Ares: Evocar Mantícora de Korpuskein"] = {
88601,
},
["Mestre Crepuscular dos Ares: Pairar Korpuskein"] = {
88602,
},
["Eu sou um Ovo das Terras do Fogo"] = {
88604,
},
["Chute Repulsivo"] = {
88605,
},
["Montando em um Guardião"] = {
88606,
},
["Arroto"] = {
88607,
88609,
95001,
95002,
110296,
272239,
1266509,
},
["Morte Flutuante"] = {
88613,
},
["Explosão da Peste"] = {
88614,
287732,
},
["Vehicle Camera Channel - Camera 3"] = {
88621,
},
["Vehicle Camera Channel - Camera 4"] = {
88623,
},
["Mestre Crepuscular dos Ares: Evocar Mantícora de Artilheiro Aéreo"] = {
88624,
},
["Palavra Sagrada: Castigar"] = {
88625,
200196,
200200,
290110,
},
["Baron's Cannon - Safe Fall"] = {
88632,
},
["Summon Baron's Cannon Bunny (Ship to Shore)"] = {
88633,
},
["Estátua"] = {
88636,
88637,
88638,
88639,
88640,
88641,
88642,
88643,
88644,
200924,
210319,
211130,
309993,
310594,
},
["Operação: mexer o caldeirão: Sussurro do Plano do Chefe"] = {
88645,
},
["Queimar Feno"] = {
88646,
},
["Remember the Light - Drop Player from Invis"] = {
88647,
},
["Sentar no Trono"] = {
88648,
},
["Explosão do Grande Portão"] = {
88649,
},
["Míssil Teleguiado Antiaéreo"] = {
88650,
},
["Botão/Crédito de Invis do Portão Presa do Dragão"] = {
88652,
},
["SCRIPT Evocar Torreta"] = {
88659,
88892,
},
["Prece de Zamael"] = {
88663,
},
["Dancinha Bocó do Ruumbo"] = {
88665,
},
["Raio de Dragão de Narkrall"] = {
88681,
},
["Retorno da Fase"] = {
88692,
},
["Glorious Harvest Dummy"] = {
88694,
},
["Criar Ovo de Rastejante"] = {
88695,
},
["Talho de Taecondrius"] = {
88697,
},
["Impacto da Metralhadora"] = {
88698,
93479,
},
["Beber Garrafa Vermelha"] = {
88699,
},
["Beber Garrafa Azul"] = {
88700,
},
["Ver Narkrall na Ravina de Sangue"] = {
88701,
},
["Ver Zaela na Ravina de Sangue"] = {
88702,
},
["Mestre Evoca Aviões de Combate 00"] = {
88705,
},
["Evoca Avião de Combate de Schnottz 00"] = {
88706,
},
["Evocar Francoatirador de Beiralta"] = {
88707,
},
["Evocar Demolidor de Beiralta"] = {
88708,
},
["Evocar Tenente de Beiralta"] = {
88709,
},
["Evocar Socorrista de Beiralta"] = {
88710,
},
["Evocar Fuzileiro de Beiralta"] = {
88711,
},
["Evocar Mestre do Esquadrão da Aliança"] = {
88712,
},
["harmonização com a Violeta Chorosa"] = {
88713,
},
["Efeito Extra de Transformação de Herborismo"] = {
88717,
},
["Draco de Pedra Fosforescente"] = {
88718,
},
["Estado do Visgo"] = {
88729,
},
["Trocar Ação de Gravação de Atualização"] = {
88730,
},
["Liberte-os!: Evocar Carcereiro do Crepúsculo"] = {
88738,
},
["Draco do Vento Oeste"] = {
88741,
},
["Draco do Vento Norte"] = {
88742,
},
["Draco do Vento Sul"] = {
88744,
},
["Draco de Pedra Vítreo"] = {
88746,
},
["Cogumelo Selvagem"] = {
88747,
88751,
324846,
361724,
392996,
},
["Camelo Marrom de Montaria"] = {
88748,
},
["Camelo Castanho de Montaria"] = {
88749,
},
["Camelo Cinza de Montaria"] = {
88750,
},
["Nevoeiro"] = {
88755,
88768,
88783,
165644,
179354,
180699,
261776,
284088,
316246,
336237,
1230358,
},
["Cosmetic - Twilight Fire Channel"] = {
88757,
},
["Ver Torth Atacar Ravina de Sangue"] = {
88758,
},
["Cancelar Aura de Montaria Medonha"] = {
88759,
},
["Eu Disparo Teia"] = {
88760,
},
["Sopro Flamejante de Torth"] = {
88761,
},
["Rastejante Faminta da Mina"] = {
88762,
},
["Desaparecimento de Todas Evocações"] = {
88763,
88794,
89294,
89982,
90127,
90131,
90414,
91606,
362926,
},
["Espécime Coletado"] = {
88769,
},
["Winna Slime Room State"] = {
88770,
},
["Imolação do Crepúsculo"] = {
88771,
95390,
},
["Gota Gosmenta de Winna"] = {
88774,
},
["Teleporte para Pináculo do Vórtice"] = {
88775,
88776,
},
["Tenente: Rifle Pronto"] = {
88777,
},
["Tenente: Rifle Não Pronto"] = {
88778,
},
["Corrente Demoníaca"] = {
88780,
182690,
182765,
201237,
201242,
201266,
226150,
226174,
226183,
226198,
226200,
},
["Tratamento Rápido"] = {
88788,
88789,
},
["Acorrentar"] = {
88791,
88795,
265458,
285764,
},
["Humano Capturado de Eira dos Montes"] = {
88793,
88799,
88800,
88801,
88802,
88803,
88804,
88805,
88807,
},
["Disfarce do Baluarte"] = {
88796,
},
["Ver Zaela em Gwela"] = {
88798,
},
["Atrás de você!: Disfarce do Baluarte 02"] = {
88806,
},
["Crédito pela Conclusão de Grim Batol"] = {
88808,
},
["Gatilho Aura de Temporizador Falsa da Área CSA"] = {
88811,
},
["Assassinato"] = {
88812,
201345,
223582,
226392,
426895,
436867,
436870,
436923,
436934,
436963,
436971,
440650,
},
["Prayer of the Moon Goddess"] = {
88813,
},
["Solo Consagrado"] = {
88814,
152951,
154171,
154526,
155646,
171496,
174184,
174212,
178266,
196429,
204054,
216861,
216868,
236198,
268918,
268923,
343095,
343096,
343097,
400643,
402254,
403724,
414554,
414555,
419277,
419280,
419281,
436980,
},
["Engatilhar Ação"] = {
88815,
88816,
},
["Barra de Som"] = {
88824,
89683,
},
["Aumento na Barra de Som"] = {
88827,
},
["Evocar Veículo de Gritacéu Rubro"] = {
88829,
},
["Aura de Voo do Gritacéu Rubro"] = {
88830,
},
["Evocar Vapor"] = {
88831,
},
["Cancelar Aura de Voo do Gritacéu Rubro"] = {
88832,
},
["Summon Vapor Targeting"] = {
88833,
},
["Redução na Barra de Som"] = {
88834,
},
["Todos os Chefes do Vento Mortos"] = {
88835,
},
["Mirar na Jugular"] = {
88836,
104750,
212670,
},
["A Bruxa Anciã: Invisibilidade e Kit de Anim"] = {
88837,
},
["Seleção de Alvo do Mirar na Jugular"] = {
88838,
104751,
},
["Golpe Cauterizante"] = {
88844,
},
["Carga da Tempestade"] = {
88845,
},
["See Quest Invis 10"] = {
88847,
102399,
106471,
108844,
114735,
124237,
129212,
131436,
149130,
},
["Inicializar Blitzkrieg"] = {
88851,
},
["Falha de Sistemas"] = {
88853,
},
["Barulho Molhado de Raio"] = {
88856,
},
["A Bruxa Anciã: Controlador Desativado"] = {
88857,
},
["Tenaz Perfurante"] = {
88859,
336315,
},
["Redirecionar Energia"] = {
88861,
},
["Chamado da Víbora"] = {
88862,
88864,
},
["Tempestade Implacável"] = {
88866,
89104,
201643,
201652,
201672,
201848,
201852,
201865,
398526,
398527,
398528,
398530,
398531,
398532,
398533,
398534,
398535,
398536,
398592,
398594,
398595,
398806,
398807,
398810,
398811,
398812,
398813,
398814,
399953,
},
["Ilustre Grão-mestre Pescador"] = {
88869,
},
["Evocar Tanque de Cerco"] = {
88870,
},
["Evocar Torreta do Tanque de Cerco"] = {
88871,
},
["Discussão Familiar"] = {
88872,
},
["Chapéu do Biscoito"] = {
88873,
},
["Evocar Motorista de Tanque de Cerco"] = {
88874,
},
["Canalizar Tempestade Implacável"] = {
88875,
},
["O Definhar do Crepúsculo: Invisibilidade, Ver Invisibilidade & Nuvem Tempestuosa"] = {
88877,
},
["Chamar Escorpião"] = {
88879,
},
["A Bruxa Anciã: Cadeia - Esquerda"] = {
88880,
},
["A Bruxa Anciã: Cadeia - Direita"] = {
88881,
},
["Peçonha Drenante"] = {
88882,
},
["Pacto das Trevas"] = {
88883,
88884,
89560,
89561,
91804,
},
["Lançamento Reverso de Montaria Assento 1 (CRIADOR DE DEMÔNIOS)"] = {
88885,
335273,
335879,
396761,
416113,
},
["Enviar Gatilho Geral para Marcador"] = {
88889,
},
["Bandagem Densa de Seribrasa"] = {
88893,
},
["Crédito de Iguarias Costeiras"] = {
88894,
},
["Libertos: Fúria Presa ao Raio Ígneo"] = {
88895,
},
["Devorar Murloc"] = {
88898,
},
["Checar Distância de Tempestade"] = {
88899,
88903,
},
["Lançamento Reverso de Montaria Assento 1 (MESTRE)"] = {
88905,
},
["Cosmetic - Stand Variation 0"] = {
88906,
},
["Fetiche de Hir'eek"] = {
88907,
},
["Talismã de Pata de Lagarto"] = {
88908,
},
["Apito de Madeira"] = {
88909,
},
["Fivela de Cinto com Timbre de Sidermar"] = {
88910,
},
["Disfarce Barato do Crepúsculo"] = {
88911,
},
["Portal para o Pontal do Coração Selvagem"] = {
88912,
},
["Evocar Portal para o Pontal do Coração Selvagem"] = {
88913,
},
["Ganchos Caça-serpes"] = {
88914,
},
["Passagem para Crédito pela Morte"] = {
88918,
},
["Cosmético - Círculo de Gelo"] = {
88919,
},
["Cosmético - Fogo do Círculo de Gelo"] = {
88920,
},
["Cosmetic - Frosty Circle Nature"] = {
88921,
},
["Cosmetic - Frosty Circle Sand"] = {
88922,
},
["Cosmetic - Twilight's Hammer Portal (Vertical)"] = {
88923,
},
["Cosmetic - Twilight's Hammer Portal (Horizontal)"] = {
88924,
},
["Libertos: Raio do Ar de Vórtice"] = {
88925,
},
["Nulificador Elemental"] = {
88928,
},
["Trilobita Negro"] = {
88929,
},
["Bela Samambaia Preservada"] = {
88930,
},
["Crude Twilight Disguise 2"] = {
88931,
},
["Corrente de Montaria"] = {
88947,
},
["Visual do Talho Meteórico"] = {
88949,
},
["Efeito Visual do Talho Meteórico"] = {
88950,
},
["A Pedra da Ruína: Aumentar Animus"] = {
88953,
},
["Trevas Debilitantes"] = {
88954,
109196,
109198,
308061,
364448,
364449,
1280076,
},
["Ver Invis de Missão 10 (Gnomer)"] = {
88957,
},
["Ver Invis de Missão 11 (Gnomer)"] = {
88958,
},
["Obelisco de Neferset"] = {
88960,
88966,
},
["Illidan - Transformar"] = {
88967,
},
["Tempestade de Fogo Vil"] = {
88972,
88973,
88977,
88987,
88996,
103888,
103889,
103894,
103895,
103896,
150643,
150644,
150645,
176573,
176574,
186752,
186754,
186755,
186757,
188210,
188211,
197817,
197818,
208731,
208732,
208998,
208999,
209008,
209179,
224548,
224726,
224821,
414628,
414629,
},
["A Pedra da Ruína: Visual da Pedra da Ruína"] = {
88978,
},
["Carregando a Aura da Luz das Almas"] = {
88980,
},
["Reino Espiritual"] = {
88981,
188023,
235621,
239003,
1266238,
},
["Feitiço de Alvo da Luz das Almas"] = {
88982,
},
["Luz Purificadora"] = {
88983,
103565,
103578,
183962,
},
["Evocar Buuna"] = {
88984,
},
["Evocar Guia do Galpão de Carregamento"] = {
88988,
},
["Set Quest Invis 11"] = {
88989,
},
["Fênix Negra"] = {
88990,
},
["Cosmetic - Blacksmith Smoke (World - scale x0.10)"] = {
88997,
},
["Nível de Item: 359"] = {
88998,
},
["Marca do Faraó"] = {
89005,
},
["Evocar Dragonete Obsidiano"] = {
89006,
},
["Chama da Mãe"] = {
89008,
},
["Pyxis dos Altaneiros"] = {
89009,
},
["Pente de Marfim Engastado"] = {
89012,
},
["Camisola de Seda Indiscreta"] = {
89014,
},
["Evocar Soldado Ramkahen"] = {
89016,
89017,
},
["Evocar Rei Phaoris"] = {
89018,
},
["Limpar Alvo IA"] = {
89020,
161356,
},
["Mod Velocidade 5%"] = {
89025,
},
["Mod Velocidade 8%"] = {
89026,
},
["Mod Velocidade 10%"] = {
89027,
},
["Mod Velocidade 13%"] = {
89028,
},
["Mod Velocidade 15%"] = {
89029,
},
["Mod Velocidade 18%"] = {
89030,
},
["Mod Velocidade 20%"] = {
89031,
},
["Prole de Dragonete Obsidiano"] = {
89033,
},
["Espelhar Nível de Item AE"] = {
89034,
},
["Tol Barad - Teleporte Presídio da Grande Ilha"] = {
89035,
},
["Forcecast Despawn Same Creator"] = {
89036,
},
["Tol Barad - Teleporte Bloco D"] = {
89037,
},
["Tol Barad - Teleporte Profundezas Amaldiçoadas"] = {
89038,
},
["Feniquinha Negra"] = {
89039,
},
["Lágrima de Alexstrasza"] = {
89040,
},
["Flor em Crescimento, Avermelhada 1"] = {
89041,
},
["Flor em Crescimento, Avermelhada 2"] = {
89042,
},
["Flor em Crescimento, Verde 1"] = {
89043,
},
["Flor em Crescimento, Verde 2"] = {
89044,
},
["Flor em Crescimento, Roxa 1"] = {
89045,
},
["Flor em Crescimento, Roxa 2"] = {
89046,
},
["Escala de Flor"] = {
89047,
},
["Bênção da Natureza Ardente"] = {
89049,
89050,
},
["Evocar Caldeirão da Guilda - Aliança"] = {
89051,
},
["Lanterna de Tol Barad"] = {
89054,
},
["Summon Lost City Intro MANTAUR Camera"] = {
89074,
},
["Evocar Homotauro 01"] = {
89075,
},
["Evocar Homotauro 02"] = {
89076,
},
["Poção de Cura de Baradin"] = {
89078,
},
["Forcecast Uldum Intro MANTAUR Master"] = {
89080,
},
["Lost City Intro MANTAUR Master"] = {
89081,
},
["MANTAUR Custom Ride"] = {
89082,
},
["Poção de Mana de Baradin"] = {
89083,
},
["Vulcão"] = {
89088,
99207,
99571,
176144,
192520,
192622,
248598,
248601,
251935,
252140,
265580,
277003,
277004,
},
["Pá"] = {
89089,
244389,
266066,
277868,
316688,
316712,
},
["Destruição Vulcânica"] = {
89091,
},
["À sombra do destino - LAB"] = {
89092,
89120,
89404,
91966,
},
["Desaparecer o Mesmo Criador com Desvanecer para o Preto"] = {
89093,
89414,
},
["Evocar Mantaur Camera Target 01"] = {
89094,
},
["Faça a coisa certa"] = {
89095,
89197,
},
["Substituição da Animação do Sementino"] = {
89098,
},
["Saída de Veículo Queda Segura"] = {
89099,
122154,
132011,
},
["Inicializar Evento Assassinato"] = {
89100,
},
["Evocar Adarrah - Evento Homotauro"] = {
89101,
},
["Evoca Fumaça de Homotauro"] = {
89106,
},
["Summon Explosion Bunny 01"] = {
89108,
94156,
},
["Summon Explosion Bunny 02"] = {
89109,
94172,
},
["Summon Explosion Bunny 03"] = {
89110,
94173,
},
["Summon Explosion Bunny 04"] = {
89111,
94175,
},
["Guarda da Tempestade Implacável"] = {
89112,
},
["Summon Explosion Bunny 05"] = {
89113,
94176,
},
["Summon Explosion Bunny 06"] = {
89114,
94177,
},
["Explosão de Assassinato"] = {
89115,
},
["Teleporte para Ramkahen"] = {
89116,
},
["Forcecast Fade to Black Passenger 1"] = {
89117,
89405,
},
["Trapaça de Nível de Item"] = {
89118,
},
["Crédito pela Morte e Repulsão de Assassinato"] = {
89119,
},
["Ligado"] = {
89121,
89198,
},
["Micro Mecafrango: Crescer"] = {
89125,
},
["De Volta à Base"] = {
89128,
288238,
},
["Profissional em Arqueologia"] = {
89129,
},
["Volte para a Base"] = {
89134,
},
["Lightning Beam Bunny: Lightning Beam"] = {
89138,
},
["Lightning Impact Bunny: Lightning Impact"] = {
89139,
},
["Renascimento Demoníaco: Recarga"] = {
89140,
},
["O Jogador Ejeta-se"] = {
89141,
},
["Cabeça Cabum"] = {
89142,
},
["Generic Camera Channel"] = {
89143,
},
["Evocar Câmera dos Campos Lodosos"] = {
89144,
},
["7º Compartimento do Banco da Guilda"] = {
89145,
},
["8º Compartimento do Banco da Guilda"] = {
89146,
},
["Teleporte para o Laboratório dos Campos de Lodo"] = {
89148,
},
["Câmera do Campo de Lodo"] = {
89149,
},
["Venda de Vicíssitus"] = {
89151,
89152,
},
["Ninguém sai vivo Credit"] = {
89154,
},
["Égide de Energia"] = {
89159,
},
["Nomarch Conversation Credit"] = {
89162,
},
["Sun Priest Conversation Credit"] = {
89163,
},
["O Buraco do Escravo: Evocar Uniforme de Futebomba"] = {
89164,
},
["Asaq Conversation Credit"] = {
89165,
},
["Evocar Gritacéu Rubro 1"] = {
89166,
},
["Evocar Gritacéu Rubro 2"] = {
89167,
},
["Evocar Gritacéu Rubro 3"] = {
89168,
},
["Evocar Gritacéu Rubro 4"] = {
89169,
},
["Evocar Gritacéu Rubro 5"] = {
89170,
},
["Evocar Gritacéu Rubro 6"] = {
89171,
},
["Evocar Gritacéu Rubro 7"] = {
89172,
},
["Evocar Gritacéu Rubro 8"] = {
89173,
},
["Uniforme de Futebomba"] = {
89174,
},
["Evocar Mestre de Voo Vermelho"] = {
89175,
},
["Cosmetic - Channel Cast Omni (Anim Kit)"] = {
89176,
122011,
},
["Inicializar Foi porr isso que não me pegou!"] = {
89177,
},
["Evocar Comandante Schnottz"] = {
89178,
},
["Atualizar Auras da Zona CRIADOR DE DEMÔNIOS"] = {
89180,
},
["Terremoto Poderoso"] = {
89181,
},
["Onda Gigante"] = {
89182,
},
["Roubando"] = {
89185,
262501,
262504,
347785,
347787,
},
["Schnottz Fumacento"] = {
89186,
},
["Comer Rosto"] = {
89189,
89190,
89271,
89272,
},
["Evocar Cavalo-marinho de Nespirah"] = {
89192,
},
["Estado da Voz de Nespirah"] = {
89194,
},
["Evocar Cavalo-marinho Domado"] = {
89195,
91114,
91172,
91200,
},
["Kit de Animação Morto"] = {
89196,
},
["Explosão Suja"] = {
89199,
276683,
436179,
},
["Escuridão de Iso'rath"] = {
89203,
},
["Caindo em Iso'rath"] = {
89204,
},
["Fase do Pesadelo de Iso'rath"] = {
89206,
},
["Temporizador de Fase do Pesadelo de Iso'rath"] = {
89207,
},
["Em Gosma"] = {
89209,
},
["Convocar Ventos"] = {
89210,
},
["Fase Desperta de Iso'rath"] = {
89213,
},
["Pedras rúnicas da vinculação: Transformação de Elemental Forçado 2"] = {
89214,
},
["Evocar Escritor"] = {
89218,
},
["Evocar Artista"] = {
89219,
},
["Evocar Socialite"] = {
89220,
},
["Evocar Homem de Negócios"] = {
89221,
},
["Evocar Cavalheiro"] = {
89222,
},
["Evocar Aspirante a Estrela"] = {
89223,
},
["Puf de Polimorfia"] = {
89224,
},
["Inicializar A grande fuga"] = {
89225,
},
["Expurgo Corporal"] = {
89226,
},
["Nada mais elevado: Kit de Anim de Hallazeal"] = {
89227,
},
["Sangue de Iso'rath"] = {
89228,
},
["Evocar Destruidor Flamífero"] = {
89242,
89245,
},
["Documentos Forjados"] = {
89244,
},
["Aura do Nevoeiro do Rosnarrasga"] = {
89247,
},
["Ácido de Iso'rath"] = {
89248,
},
["Caldeirão do Biscoito"] = {
89250,
},
["Visual de Aparecimento do Caldeirão do Biscoito"] = {
89251,
},
["Fogo do Caldeirão"] = {
89252,
89262,
},
["Disfarce de Orc Rocha Negra"] = {
89253,
89254,
},
["Disfarce de Ogro Pirobucho"] = {
89255,
89256,
},
["Disfarce de Mercenário Goblin"] = {
89257,
89258,
},
["Disfarce de Troll Fumocardo"] = {
89259,
89260,
},
["Disfarce de Rocha Negra"] = {
89261,
},
["Lançar Comida"] = {
89263,
89264,
89266,
89269,
89736,
89737,
89738,
89739,
90555,
90556,
90557,
90559,
90560,
90566,
90567,
90568,
90569,
90570,
90571,
90572,
90573,
90574,
90575,
90576,
90577,
90578,
90579,
90580,
90587,
90588,
90589,
90590,
90591,
90592,
90593,
90594,
90595,
90596,
90597,
90598,
90599,
90600,
90601,
90602,
90603,
90604,
90605,
90606,
90680,
90682,
90683,
90684,
121725,
121726,
121727,
121728,
121729,
263595,
330968,
348575,
386061,
420253,
420274,
},
["Mira de Lançar Comida - Milho"] = {
89268,
},
["Visão de Aura Modificada - Missão Específica para a Zona 01"] = {
89270,
91982,
91983,
94011,
157882,
163468,
172457,
290971,
},
["Estado do Visgo de Winna"] = {
89273,
},
["Recrutar Trabalhador"] = {
89278,
},
["Espreitar Presa"] = {
89281,
},
["Visgo de Vômito"] = {
89282,
},
["Evocar Evocar Expurgado"] = {
89287,
},
["Evocar Controlador de Campo Lodoso"] = {
89292,
},
["Difusão de Lindolfo/Joãozinho"] = {
89293,
},
["Evocar Lindolfo"] = {
89295,
},
["Mostrar Identificação"] = {
89297,
},
["Sal-het"] = {
89298,
},
["Cuspe do Crepúsculo"] = {
89299,
},
["Hiena Enviar Ping para Sal-het"] = {
89300,
},
["Crédito pela Morte de Hiena"] = {
89301,
},
["Invisibilidade de Missão Genérica 27"] = {
89302,
},
["Invisibilidade de Missão Genérica 28"] = {
89303,
},
["Invisibilidade de Missão Genérica 29"] = {
89304,
},
["Detecção de Invisibilidade de Missão 27"] = {
89305,
100616,
},
["Detecção de Invisibilidade de Missão 28"] = {
89306,
100615,
},
["Detecção de Invisibilidade de Missão 29"] = {
89307,
89981,
},
["Ver Auras Invis"] = {
89308,
},
["Cancelar Ver Invis 27"] = {
89309,
},
["Cancelar Ver Invis 28"] = {
89310,
},
["Cancelar Ver Invis 29"] = {
89311,
},
["Aura Periódica de Sal-het"] = {
89312,
},
["Cortar Ver Auras de Invis"] = {
89313,
},
["Orbe das Estrelas"] = {
89314,
},
["Câmera para o Raio Raio"] = {
89316,
},
["Uldum - Sifonar Estrelas"] = {
89317,
},
["Aprisionado!"] = {
89318,
404192,
},
["Invisibilidade de Missão 22"] = {
89319,
},
["Detecção de Invisibilidade de Missão 22 TEMP"] = {
89320,
},
["Evocar Carcereiro de Neferset"] = {
89325,
},
["Fuga de Adarrah"] = {
89326,
},
["Evocar Adarrah - Fuga"] = {
89327,
},
["Mestre da Jaula da Fuga de Adarrah"] = {
89328,
},
["Uldum Ativar Jaula de Adarrah"] = {
89329,
},
["Uldum - Forçar Lançamento - Ativar Jaula de Adarrah"] = {
89330,
},
["Agarre de Vinhas"] = {
89332,
89333,
89334,
1221105,
1221154,
1221156,
1287797,
1287798,
1300328,
1306206,
1306214,
1311007,
1311017,
1311031,
1311035,
1311075,
1311080,
},
["Felwood 4.x - RVM Test Camera"] = {
89336,
},
["Tyrande Evento de Câmera"] = {
89337,
},
["Evocar Protetor Germinante"] = {
89338,
},
["Quem é esse?"] = {
89339,
},
["Raio Repelente de Demônios"] = {
89348,
},
["Bem Amolado"] = {
89352,
},
["Pronto para o combate"] = {
89353,
},
["Amplificador Arcano"] = {
89354,
140024,
140034,
140036,
140055,
140057,
140058,
},
["Perfeitamente Ajustado"] = {
89355,
},
["Evocar Broto Protetor"] = {
89356,
},
["Evocar Protetor Florescente"] = {
89357,
89780,
},
["Cortar Ver Harrison"] = {
89359,
},
["Treinamento"] = {
89361,
136941,
140667,
140700,
140702,
258859,
389581,
},
["Aura Guardiã da Floresta Ferrárbol"] = {
89362,
},
["Somente Montarias aquáticas/Aquáticas de Superfície/Terrestres"] = {
89363,
},
["Joãozinho e Floquinho"] = {
89364,
89365,
},
["Pergaminho do Intelecto IX"] = {
89368,
},
["Pergaminho de Força IX"] = {
89369,
},
["Pergaminho de Agilidade IX"] = {
89370,
},
["Pergaminho de Versatilidade IX"] = {
89371,
},
["Pergaminho do Vigor IX"] = {
89372,
},
["Pergaminho de Proteção IX"] = {
89373,
},
["Restaurar Velino"] = {
89375,
},
["Summon Adarrah CAGE - Breakout"] = {
89382,
},
["Gatilho de Golem Cinzelado"] = {
89383,
},
["Summon Wasp Glob Bunny"] = {
89387,
},
["Soltar Fogo-fátuo"] = {
89399,
280297,
},
["Introdução da Cidade Perdida Traição"] = {
89400,
},
["Encher Ampola"] = {
89402,
385010,
401102,
401110,
401242,
401243,
401313,
401314,
401440,
401441,
427351,
427628,
427630,
427631,
427632,
427633,
},
["Despejar Água do Poço Lunar"] = {
89406,
},
["Teleporte para o Planalto do Crepúsculo"] = {
89412,
294068,
300131,
302182,
},
["Criar Peças de Aniquilador de Guerra AB"] = {
89413,
},
["Criar Peças de Aniquilador de Guerra AC"] = {
89416,
},
["Criar Peças de Aniquilador de Guerra AD"] = {
89417,
},
["Criar Peças de Aniquilador de Guerra BC"] = {
89418,
},
["Sair da Torreta de Cauda"] = {
89419,
},
["Send General Trigger 5 => Lydon"] = {
89422,
89423,
},
["Desmascarado"] = {
89425,
},
["Send General Trigger 1 => Lydon/Johnny"] = {
89426,
89427,
},
["Relentless Storm Initial Vehicle Visual"] = {
89428,
},
["Marreta!"] = {
89431,
89442,
89445,
},
["Repulsão de Pigmeu"] = {
89432,
89433,
89434,
},
["Aviso aos viajantes: Visual de Alvo"] = {
89436,
},
["Quem quer Kor'kron?: Visual de Alvo"] = {
89437,
},
["Aura de Prevenção de Morte de Iso'rath"] = {
89444,
},
["Farpa Afiada de Escorpídeo"] = {
89447,
},
["ESMAGA!"] = {
89450,
},
["Aura de Morte Fingida de Iso'rath"] = {
89458,
},
["Evocar Aranhas de Bota - 50% de Acerto"] = {
89465,
},
["Evocar Aranhas de Bota"] = {
89466,
},
["Aura de Morte Fingida de Iso'rath 2"] = {
89470,
},
["Teleporte para Pesadelo de Voragem"] = {
89471,
},
["Gaivota da Vila Montanha da Ferrugem"] = {
89472,
90268,
90270,
},
["Ping Pós Morte do Thrall"] = {
89473,
},
["Cosmético - Congelar em 0.0 de Levantar do Kit de Anim"] = {
89476,
},
["Trompa do Chamado"] = {
89477,
},
["Estandarte de Batalha da Guilda"] = {
89479,
89481,
90216,
90626,
90628,
90631,
90632,
90633,
90708,
},
["Evoca Estandarte de Batalha da Guilda"] = {
89482,
},
["Ver Olho em Trondamar"] = {
89486,
},
["Aura de Morte Fingida de Iso'rath 3"] = {
89487,
},
["Golpeterra Devastador"] = {
89497,
},
["Superaquecido"] = {
89502,
100445,
100593,
100594,
101304,
101377,
143856,
144040,
145347,
154950,
156103,
156106,
156859,
156888,
163776,
410683,
421455,
421515,
425372,
425382,
429280,
430677,
1219411,
1219412,
},
["Golpeágua Devastador"] = {
89507,
},
["Transformação de Xaravan"] = {
89515,
},
["Investida de Sal-het"] = {
89516,
},
["Devorado pelas Chamas"] = {
89519,
},
["Mini Carango Tunado Goblínico"] = {
89520,
},
["Andar no Veículo Inicial da Tempestade Implacável"] = {
89527,
89661,
90654,
90655,
90656,
90657,
},
["Relentless Storm Initial Vehicle Ride Trigger"] = {
89528,
},
["Ciclone Marinho"] = {
89529,
89530,
},
["Evocar Leões do Sal-het"] = {
89532,
},
["Summon Salhet Lion Camera"] = {
89533,
},
["Mestre do Leão do Sal-het"] = {
89534,
},
["Forçar Lançamento Mestre do Leão do Sal-het"] = {
89535,
},
["Evocar Sabor de Bahrum"] = {
89537,
},
["Ella Enviar Ping 000, Mestre"] = {
89540,
},
["Ella Enviar Ping 000"] = {
89541,
},
["Barreira Derretida"] = {
89542,
372074,
382791,
382795,
383660,
397383,
409242,
409243,
},
["Terra fértil"] = {
89545,
},
["Bebida de Cipó"] = {
89546,
},
["Maldição do Lança-runa"] = {
89551,
},
["Sementino se transforma em Broto"] = {
89552,
},
["Cutilada Rúnica"] = {
89554,
},
["Atira-lança Cai-cai-dragão"] = {
89557,
},
["Evoca um Broto Protetor"] = {
89558,
},
["Borduna da Disciplina de Rocha Negra"] = {
89562,
},
["Nuvens Relampejantes"] = {
89564,
89565,
89567,
89569,
89575,
89577,
89583,
89584,
89587,
89588,
89592,
89628,
89639,
95783,
},
["Rasgar Rosto em Salto"] = {
89566,
},
["Disciplinado"] = {
89568,
},
["Tiro Carregado"] = {
89571,
89574,
262522,
262593,
269099,
269100,
269429,
289820,
289843,
289844,
302040,
},
["Passeio Personalizado de Câmera de Batalha"] = {
89573,
},
["Evocar Hienas Esquerda"] = {
89578,
},
["Forçar Lançamento de Evocar Hienas Esquerda"] = {
89579,
},
["Estouro de Fogo"] = {
89580,
133059,
137703,
164783,
164785,
164786,
164787,
176760,
281925,
298902,
298903,
299281,
338439,
368983,
377365,
377366,
377934,
422960,
424615,
428521,
1268661,
1295681,
},
["Evocar Controlador do Leão de Sal-het"] = {
89585,
},
["Banho de lua"] = {
89590,
},
["Efeito de Desmascarar"] = {
89594,
},
["Bandagem de Tol Barad"] = {
89595,
},
["Desmascarar"] = {
89596,
},
["Rugido Tenaz"] = {
89599,
89600,
},
["Criar Tendas"] = {
89602,
},
["Crédito do Pesadelo de Voragem"] = {
89606,
},
["Evocar Thrall"] = {
89607,
99891,
134061,
149464,
154565,
154566,
154646,
154647,
154655,
154656,
154667,
154668,
154674,
161664,
168774,
338587,
338588,
350610,
356862,
},
["Catador Rosnassangue CREDIT"] = {
89608,
},
["Forçar Lançamento de Crédito de Catador Rosnassangue"] = {
89609,
},
["Evocar Aggra"] = {
89610,
99887,
},
["Evocar Muln"] = {
89611,
},
["Evocar Nobambo"] = {
89612,
172647,
},
["Evocar Asa da Morte"] = {
89613,
97724,
},
["Evocar Mestre do Pesadelo de Voragem"] = {
89614,
},
["Desaparecimento do Pesadelo de Voragem"] = {
89615,
},
["Evocar Hienas Direita"] = {
89616,
},
["Chocalho de Ossos: Aura Visual de Chocalho de Ossos"] = {
89617,
},
["Forcecast Summon Hyenas Right"] = {
89618,
},
["Evocar Arco-íris"] = {
89622,
132610,
132615,
258635,
},
["Evocar Hienas Restantes - SINGULAR"] = {
89623,
},
["Forçar Lançamento Evocar Hienas Restantes - SINGULAR"] = {
89624,
},
["Evocar Hienas Direita - SINGULAR"] = {
89625,
},
["Forçar Lançamento Evocar Hienas Direita - SINGULAR"] = {
89626,
},
["Clamor da Água"] = {
89629,
},
["Paizão"] = {
89637,
95707,
},
["Aura Periódica de Chama"] = {
89643,
},
["Bombardeio de Chamas"] = {
89645,
},
["Teleportar Muln"] = {
89647,
},
["Teleportar Aggra"] = {
89649,
},
["Teleportar Nobambo"] = {
89650,
},
["Teleportar Asa da Morte"] = {
89651,
97726,
},
["Motivação de Ogro"] = {
89652,
},
["Aura de Prevenção da Morte de Voragem"] = {
89655,
},
["Aura de Morte Fingida de Voragem"] = {
89656,
},
["Aura de Morte Fingida de Voragem 2"] = {
89657,
},
["Aura de Morte Fingida de Voragem 3"] = {
89658,
},
["Teleporte do Despertar de Iso'rath"] = {
89659,
},
["Ping Pós Morte de Yevaa"] = {
89660,
},
["Explosão de Velas"] = {
89663,
},
["Portal Vil"] = {
89664,
200599,
},
["Forcecast Summon Salhet Lion Camera"] = {
89665,
},
["Tatuzinho"] = {
89670,
96452,
96453,
},
["Aura Guardiã das Estepes Ardentes (A)"] = {
89672,
},
["Detecção de Invisibilidade de Missão Genérica 1 para Criador Demônio"] = {
89673,
},
["Evocar Guardião Pessoal (Keeshan 01)"] = {
89674,
},
["Evocar Sangue de Iso'rath"] = {
89675,
89676,
89677,
89678,
},
["Aura de Evocar Sangue de Iso'rath 1"] = {
89679,
},
["Aura de Evocar Sangue de Iso'rath 2"] = {
89680,
},
["Aura de Evocar Sangue de Iso'rath 3"] = {
89681,
},
["Aura de Evocar Sangue de Iso'rath 4"] = {
89682,
},
["Temporizador de Aura de Evocar Sangue de Iso'rath 2"] = {
89686,
},
["Temporizador de Aura de Evocar Sangue de Iso'rath 3"] = {
89687,
},
["Temporizador de Aura de Evocar Sangue de Iso'rath 4"] = {
89688,
},
["Kit do Mercenário de Elite de Uldum"] = {
89695,
},
["Fecho de Manto Estilizado com Chifres"] = {
89696,
},
["Túnel de Vento"] = {
89698,
169129,
169132,
173915,
267878,
267885,
267945,
275919,
281715,
286394,
322908,
344801,
373023,
373074,
373124,
373173,
},
["Áspide de Jade com Olhos de Rubi"] = {
89701,
},
["Zona Antimagia (Cosmético, Verde, Gigante)"] = {
89703,
},
["Acender Vela"] = {
89706,
311899,
363426,
424724,
424755,
424756,
424767,
424770,
424775,
424777,
424779,
424781,
424783,
1266697,
1280853,
1281709,
},
["Emboscada Worgen"] = {
89707,
89708,
201478,
201479,
201480,
201481,
201482,
201483,
201484,
},
["Aura de Erro de Salhet"] = {
89709,
},
["Brinco de Ouro Emplumado"] = {
89711,
},
["Estraçalhar em Salto"] = {
89712,
},
["É A ÚNICA SAÍDA"] = {
89713,
},
["Pulso de Mangueira"] = {
89715,
},
["Mangueira de Incêndio"] = {
89716,
135553,
},
["Cálice Ornamentado de Magmacarpo"] = {
89717,
},
["Perito em Arqueologia"] = {
89723,
},
["Artífice em Arquelogia"] = {
89724,
},
["Mestre Arqueólogo"] = {
89725,
},
["Grão-mestre Arqueólogo"] = {
89726,
},
["Ilustre Grão-mestre Arqueólogo"] = {
89727,
},
["Aura Deliciosa"] = {
89730,
},
["Nauseado"] = {
89732,
},
["Aura Apodrecida"] = {
89734,
89735,
},
["Throw Food Targeting - Rotten Corn"] = {
89740,
},
["Feitiçaria"] = {
89744,
255661,
269615,
},
["Misticismo"] = {
89745,
},
["Tempestavil"] = {
89751,
89753,
183701,
183703,
183704,
183879,
184006,
184279,
184280,
200949,
211917,
211919,
211921,
211933,
242873,
385111,
1262250,
1262252,
1264106,
1264110,
},
["Coletar Espécime"] = {
89752,
},
["Crédito da Boca de Iso'rath"] = {
89754,
},
["Teleporte para as Ruínas de Constellas"] = {
89755,
},
["Esgotada"] = {
89756,
233626,
408324,
},
["Forçar Lançamento Aura de Queda de Iso'rath"] = {
89761,
},
["Summon Battle Camera Melee Move Bunny"] = {
89763,
},
["Veículo do Jogador"] = {
89770,
},
["Worgserra"] = {
89776,
},
["Queimar Livro do Crepúsculo"] = {
89777,
},
["Evocar Fogo Pequeno"] = {
89779,
},
["Liberar Fogos-fátuos"] = {
89782,
},
["Ira do Visgo"] = {
89783,
89784,
89785,
},
["Vitória em Tol Barad"] = {
89789,
89791,
94665,
94763,
99337,
99338,
},
["Sou um Balão de Óleo"] = {
89790,
},
["Derrota em Tol Barad"] = {
89793,
},
["Torre Defendida em Tol Barad"] = {
89794,
},
["Torre Danificada em Tol Barad"] = {
89795,
},
["Torre Destruída em Tol Barad"] = {
89796,
},
["Prêmio do Aventureiro Mestre"] = {
89798,
},
["Summon Battle Camera Ranged Move Bunny"] = {
89799,
},
["Ping Pronto para Missão de Thrall"] = {
89800,
},
["Aura Pronta para Missão de Thrall"] = {
89801,
},
["Summon Battle Camera Ranged Target Bunny"] = {
89802,
},
["Flechas Flamejantes"] = {
89803,
92715,
92721,
146763,
146764,
146765,
147438,
147552,
173148,
173149,
173150,
},
["Estilhaço de Meteoro"] = {
89804,
245729,
265353,
},
["Flechas Explosivas"] = {
89805,
89816,
},
["Enviar Ping para Arqueiros de Ramkahen - Disparar"] = {
89806,
},
["Sou uma Fonte de Óleo!"] = {
89807,
},
["Chamusco Mágico"] = {
89808,
119905,
132411,
137178,
212620,
212623,
},
["Supersinalizador"] = {
89809,
},
["Cancelar Aura Pronta para Missão de Thrall"] = {
89810,
},
["Espreita Extrema"] = {
89812,
},
["Efeito da Garra da Morte de Romo"] = {
89819,
},
["Investida em Salto da Garra da Morte de Romo"] = {
89820,
},
["Bastão de Helcolar"] = {
89821,
},
["Agarrar Balão de Óleo"] = {
89822,
},
["Evocar Saída de Grifo da Harmonia Telúrica"] = {
89823,
},
["Ira de Helcolar"] = {
89824,
},
["Criar Lata de Óleo de Ferrárbol"] = {
89825,
},
["Explosão Vaporizadora de Romo"] = {
89826,
},
["Forçar Lançamento da Saída de Iso'rath"] = {
89827,
},
["Lubrificar Retalhador"] = {
89828,
},
["Lubrificado."] = {
89829,
},
["Tapa no Trabalhador em Pânico"] = {
89830,
},
["Gêiser de Chamas"] = {
89833,
177320,
},
["Cosmético – Área em Chamas 1.0 (EnquantoMorto)"] = {
89834,
},
["Menção Honrosa dos Protetores de Baradin"] = {
89835,
},
["Menção Honrosa do Punho de Grito Infernal"] = {
89836,
},
["Ganho de Poder"] = {
89841,
89898,
297121,
298031,
305475,
309606,
310179,
319016,
319311,
353701,
386219,
},
["Bandeja de Bebidas"] = {
89842,
90909,
278657,
279180,
},
["Teleportar para o Centro (Norte)"] = {
89843,
},
["Teleportar para o Centro (Oeste)"] = {
89844,
},
["Evocar Guardião Pessoal (Keeshan 02)"] = {
89868,
},
["Evocar Guardião Pessoal (Keeshan 03)"] = {
89869,
},
["Evocar Guardião Pessoal (Troteman)"] = {
89871,
},
["Ídolo Estranho dos Fumocardo"] = {
89890,
},
["Bijuteria de Cinabre"] = {
89891,
},
["Moeda de Eldre'Thalas"] = {
89893,
},
["Glaive Estilhaçada"] = {
89894,
},
["Concha Retorcida de Amonita"] = {
89895,
},
["Anel do Dragão Verde"] = {
89896,
},
["Ganho de Poder Periódico"] = {
89897,
},
["Julgamentos do Justo"] = {
89899,
},
["Grolvitar se esconde"] = {
89903,
},
["Golpe da Víbora"] = {
89904,
},
["Julgamentos do Bravo"] = {
89906,
198798,
},
["Estado de Portão Elemental"] = {
89907,
},
["Coquetel Goblínico"] = {
89908,
},
["Item - Bônus 2P de Curador Sacerdote T11"] = {
89910,
},
["Item - Bônus 4P de Curador Sacerdote T11"] = {
89911,
},
["Fluxo de Chacra"] = {
89912,
},
["Indulgência do Penitente"] = {
89913,
},
["Hálito de Cenarius"] = {
89914,
},
["Item - Sacerdote T11 Sombras 2P Bônus"] = {
89915,
},
["ANRM: Evocar Xi'lun"] = {
89916,
},
["Estado de Zona Natural"] = {
89917,
98676,
},
["Baque"] = {
89918,
},
["ANRM: Evocar Niralak"] = {
89919,
},
["ANRM: Evocar Thorg'izog"] = {
89921,
},
["Item - Sacerdote T11 Sombras 4P Bônus"] = {
89922,
},
["Item - Caçador T11 2P Bônus"] = {
89923,
},
["Munch"] = {
89924,
142445,
142446,
372502,
392007,
},
["Item - Bônus 4P de Caçador T11"] = {
89925,
},
["Pedrisco Rolante"] = {
89929,
},
["Procelino Giratório"] = {
89930,
},
["Ondino Rodopiante"] = {
89931,
},
["Linha de Ruptura"] = {
89932,
89933,
89936,
90078,
96619,
96620,
96621,
141418,
141419,
141420,
},
["Item – Bônus 2P de Bruxo T11"] = {
89934,
},
["Item – Bônus 4P de Bruxo T11"] = {
89935,
},
["Proteção do Quebramundo"] = {
89942,
90055,
101309,
},
["Evocar Colin ao Cume"] = {
89943,
},
["ANRM: Evocar Câmera/Fase"] = {
89947,
},
["Ver Invis de Missão 23"] = {
89952,
92835,
95525,
},
["Invisibilidade de Missão Genérica 23"] = {
89954,
},
["Gatilho de Feitiço Açoitadeira do Bosque Murmuréolo"] = {
89960,
},
["Forçar Atualização de Auras"] = {
89963,
},
["Limpar Glifo"] = {
89964,
90647,
111621,
},
["Duas tendas Cumprida"] = {
89965,
},
["Niralak Fumacento"] = {
89966,
},
["Braços nas Costas"] = {
89967,
},
["Câmera de Orkus"] = {
89970,
},
["Evocar Câmera de Orkus"] = {
89971,
},
["Evocar Sullah"] = {
89973,
},
["Evocar Ruinaflama"] = {
89975,
},
["Forçar Lançamento de Evocar Ruinaflama"] = {
89976,
},
["ANRM: Evocar Hellmondath"] = {
89977,
},
["CONCEDER CRÉDITO DE ACOMPANHAMENTO DE MISSÃO"] = {
89979,
},
["Ver Duas tendas"] = {
89980,
},
["Evocar Vanndar"] = {
89984,
90001,
90210,
},
["Evocar Kasha"] = {
89985,
90002,
90123,
90278,
},
["Evocar Balinda"] = {
89986,
90003,
90211,
},
["Cancelar Vídeo"] = {
89987,
90061,
90128,
90711,
91383,
91607,
91657,
},
["Liberar Essência"] = {
90028,
},
["Ogro - Cosmético de Estômago Dolorido"] = {
90043,
},
["Indomável"] = {
90044,
90045,
108007,
108008,
109785,
109786,
126533,
202095,
238989,
316643,
431863,
},
["Vórtice de Tempestade"] = {
90046,
371423,
371459,
},
["Força Renegada"] = {
90047,
91009,
},
["Barragem de Torpedos"] = {
90048,
90084,
},
["Queda do Dragão"] = {
90049,
},
["Gatilho de Disparar Torpedo"] = {
90050,
},
["Thunderclap"] = {
90051,
},
["Cone of Cold"] = {
90052,
255360,
},
["Arcane Explosion"] = {
90053,
},
["Demoralizing Shout"] = {
90054,
},
["Isto é Costa Sul!"] = {
90057,
},
["O Vazio"] = {
90065,
1235722,
1235746,
1235747,
},
["Invisibilidade de Missão 29"] = {
90066,
},
["ANRM: Evocar Dragão Protegido com Obsidiana"] = {
90069,
},
["Mover Escuridão de Ocupantes da Aliança"] = {
90070,
},
["Voo do Dragão Protegido com Obsidiana"] = {
90071,
},
["Ataque de Caverna de Ozumat"] = {
90072,
},
["Chamado da Revoada Vermelha"] = {
90079,
},
["Exclamação Vermelha"] = {
90080,
},
["AnRM: Teleportar Jogador"] = {
90081,
},
["Evocar Harrison Jones"] = {
90082,
94201,
},
["Mochila Tol'vírica"] = {
90085,
},
["Evocar Motor da Alma"] = {
90086,
},
["Motor da Alma"] = {
90087,
90168,
},
["Mover Escuridão de Ocupantes da Horda"] = {
90088,
},
["Verificação de Conclusão de Produtividade Reduzida"] = {
90089,
},
["Verificação de Cumprimento de Peças faltantes"] = {
90090,
},
["Evento de Cumprimento do Capítulo 1"] = {
90091,
},
["Banana das Ideias"] = {
90094,
},
["Seleção de Alvo do Machado na Cabeça"] = {
90097,
},
["Machado na Cabeça"] = {
90098,
},
["Vigiar"] = {
90099,
322716,
},
["Seleção de Alvo do Vigiar"] = {
90100,
},
["Scorch Mark Animkit"] = {
90101,
},
["Squirrel Scrubber Vehicle Aura"] = {
90102,
},
["Esquilo é esfregado"] = {
90103,
},
["Esfregador de Esquilos Forçar Lançamento para Esquilo"] = {
90104,
},
["Aura de Veículo de Esfregador de Esquilos (Sem Evocação)"] = {
90105,
},
["Absorver Essência"] = {
90107,
1240637,
1241238,
1262529,
1262530,
},
["Explosão (Fogo) (3.00)"] = {
90109,
},
["Summon Battle Camera Light Bunny"] = {
90110,
},
["Temporizador de Alerta"] = {
90111,
},
["Capturar Fogo-fátuo"] = {
90112,
90114,
90156,
240125,
},
["Detectar: Zona de Invis de Missão 4"] = {
90115,
91070,
92291,
},
["Detectar: Zona de Invis de Missão 5"] = {
90116,
92293,
},
["Aplicar Zona de Invis de Missão 4"] = {
90117,
90829,
92290,
},
["Efeito de Resplendor do Sol"] = {
90118,
},
["Aplicar Zona de Invis de Missão 5"] = {
90119,
92292,
},
["Carona para Purgação"] = {
90122,
},
["Táxi: Bosque Murmuréolo para Clareira Ferrárbol"] = {
90126,
},
["Broadcast de Orkus"] = {
90129,
},
["Chuvisco Foge"] = {
90133,
},
["Detecção de Furtividade de Myzerian"] = {
90136,
},
["Capa dos Criadores"] = {
90139,
},
["Ameaça Periódica"] = {
90141,
296831,
},
["Evento de Conclusão do Capítulo 2"] = {
90142,
},
["Summon Nahom Battle Controller"] = {
90143,
},
["Forcecast Summon Neferset Infantry 1"] = {
90144,
},
["Lançar Rocha"] = {
90146,
127457,
143853,
409706,
409846,
},
["Evocação de Vicíssitus"] = {
90147,
},
["Forçar Lançamento de Evocar Infantaria de Neferset 2"] = {
90149,
},
["Forçar Lançamento de Evocar Infantaria de Neferset 3"] = {
90150,
},
["Forçar Lançamento do Delegado Clanque"] = {
90152,
},
["Forçar Lançamento de Evocar Colosso 1"] = {
90153,
},
["Forçar Lançamento de Evocar Colosso 2"] = {
90154,
},
["Táxi: Bosque Murmuréolo para Clareira da Galhaça"] = {
90155,
},
["Item - Bônus 2P de Restauração de Druida T11"] = {
90157,
},
["Item - Bônus 4P Druida Restauração T11"] = {
90158,
},
["Florir"] = {
90159,
176160,
236129,
236133,
290209,
290210,
290211,
413544,
413545,
413547,
413617,
},
["Item - Bônus 2P de Equilíbrio de Druida T11"] = {
90160,
},
["Generic Quest Invisibility Detection 4"] = {
90161,
},
["Item - Bônus 2P Feral de Druida T11"] = {
90162,
},
["Item - Bônus 4P de Equilíbrio de Druida T11"] = {
90163,
165433,
},
["Item - Bônus 4P Feral de Druida T11"] = {
90165,
},
["Força da Pantera"] = {
90166,
},
["Espancamento Triturador"] = {
90207,
90208,
},
["Evocar Atores de Purgação"] = {
90213,
},
["Temp Spell 29 - ELM"] = {
90246,
},
["Temp Spell 30 - ELM"] = {
90247,
},
["Hotfix Prep"] = {
90248,
},
["Enviar Gatilho Geral 1"] = {
90252,
90253,
},
["Enviar Gatilho Geral 2"] = {
90254,
155561,
285968,
},
["Evocar Montanhista"] = {
90258,
},
["Detectar Invisibilidade 20"] = {
90260,
},
["Fase do Resgate do Tripasseca"] = {
90261,
},
["Estado de Fogo - Baú"] = {
90263,
},
["Sem Luvas/Braçadeiras/Tabardo/Camisa"] = {
90264,
},
["Mestre de Montaria"] = {
90265,
90266,
},
["Licença de Mestre de Voo"] = {
90267,
},
["Brevê de Mestre de Voo"] = {
90269,
},
["Enviar Gatilho Genérico 3"] = {
90276,
90277,
},
["Bênção de Fogo"] = {
90279,
90280,
},
["Invis de Missão, Voo"] = {
90281,
},
["Enviar Evento 27246"] = {
90283,
},
["Cancelar Invisibilidade de Missão 9"] = {
90284,
},
["Forçar Lançamento de Bênção de Fogo"] = {
90285,
},
["Evocar Veículo de Draco de Pedra"] = {
90287,
},
["Evocar Piromandíbula do Crepúsculo Ancião"] = {
90288,
},
["Item - Bônus Mago T11 2P"] = {
90290,
},
["Item - Bônus Mago T11 4P"] = {
90291,
},
["Libertar Flamiguarda"] = {
90292,
},
["Item - Guerreiro T11 DPS 2P Bônus"] = {
90293,
},
["Item - Guerreiro T11 DPS 4P Bônus"] = {
90295,
},
["Item – Guerreiro T11 Proteção 2P Bônus"] = {
90296,
},
["Item – Guerreiro T11 Proteção 4P Bônus"] = {
90297,
},
["Item - Paladino T11 Retribuição 2P Bônus"] = {
90298,
},
["Item - Paladino T11 Retribuição 4P Bônus"] = {
90299,
},
["Item - Paladino T11 Proteção 2P Bônus"] = {
90301,
},
["Item - Paladino T11 Proteção 4P Bônus"] = {
90306,
},
["Item - Bônus 2P Paladino T11"] = {
90310,
},
["Item - Bônus 4P Paladino T11"] = {
90313,
},
["Faça você mesmo: Marca do Gato - Zé"] = {
90316,
},
["Faça você mesmo: Marca do Gato - Bruno"] = {
90317,
},
["Faça você mesmo: Marca do Gato - Pryscilaine"] = {
90318,
},
["Evocar Piromandíbula do Crepúsculo Ancião, Mestre"] = {
90324,
},
["Aura de Forçar Fase"] = {
90330,
},
["Aura de Qualificação de Fase"] = {
90331,
},
["Destruir Arma"] = {
90332,
},
["Falha Magmática"] = {
90333,
90334,
90335,
},
["Grinch Sled"] = {
90336,
},
["Endurecer Carapaça"] = {
90339,
326830,
438706,
1214238,
},
["Descanse em paz - Evento de Conclusão"] = {
90340,
},
["Ver Invis de Missão 5"] = {
90342,
90528,
90747,
91952,
92358,
92550,
94445,
97745,
98540,
106196,
332512,
},
["Excluir Planos"] = {
90343,
},
["Cristal Lunar"] = {
90344,
},
["Compartilhar Vida"] = {
90345,
90346,
94676,
101502,
101503,
103057,
103058,
104821,
109547,
109548,
193241,
193242,
216895,
216896,
216897,
216898,
244098,
244103,
244711,
257743,
},
["Brincar"] = {
90347,
},
["Critério Concluído"] = {
90349,
},
["Evocar - Prisioneiro de Farson"] = {
90350,
92141,
},
["Alaúde nas Costas"] = {
90353,
90699,
90716,
131771,
275785,
},
["Evocar - Cavalo do Farson"] = {
90354,
92206,
},
["Forçar Lançamento - Cavalo do Farson"] = {
90356,
92227,
},
["Aura de Fase do Guardião"] = {
90357,
},
["Ping - Prisioneiro de Farson"] = {
90358,
},
["Fingir de Morto Permanente (Especial de Orkus)"] = {
90359,
},
["Estado de Natação"] = {
90360,
},
["Apply Quest Invis Zone 20"] = {
90362,
},
["Remover Disfarce de Rocha Negra"] = {
90365,
},
["A rispidez necessária: Invisibilidade de Bucaneiro de Borraquilha Aparecido"] = {
90366,
},
["Evocar Dragonetinho Vermelho Libertado"] = {
90368,
},
["Evocar Dragonetinho Verde Libertado"] = {
90369,
},
["Evocar Dragonetinho Azul Libertado"] = {
90370,
},
["Evocar Dragonetinho Bronze Libertado"] = {
90371,
},
["Rio de Lava"] = {
90373,
},
["Evocar Carne Marinada em Sidra"] = {
90374,
},
["Evocar Orbe Límpido de Vidro"] = {
90375,
},
["Evocar Sacola de Lumenoide Adormecido"] = {
90376,
},
["Poeira Caindo A"] = {
90377,
},
["Rocha Caindo"] = {
90378,
415963,
416023,
416060,
416174,
},
["Missão Cumprida 28400"] = {
90379,
},
["Poeira Caindo B"] = {
90380,
},
["Estouro Limpador"] = {
90381,
},
["Inicializar É melhor não errarmos"] = {
90383,
},
["Área Colérica"] = {
90385,
90932,
},
["Enviar Ping para Harrison"] = {
90386,
},
["Abandonar É melhor não errarmos"] = {
90388,
},
["Canalização de Sangue"] = {
90389,
180561,
243129,
255549,
256524,
259353,
309029,
309058,
430554,
},
["Coração Lunar"] = {
90393,
},
["Expansão do Mar"] = {
90398,
101687,
},
["Mestre Evocar Tho'kesh"] = {
90400,
},
["Evocar Tho'kesh"] = {
90402,
},
["Desativar"] = {
90405,
116095,
116706,
171796,
203543,
244026,
244027,
244028,
291076,
292785,
311672,
330428,
330429,
330433,
332145,
334072,
343731,
345358,
345360,
345362,
432242,
447203,
1277830,
1286388,
1291481,
},
["Ativar Poças"] = {
90409,
},
["Espada Chanfrada de Tunadil, o Redentor"] = {
90410,
},
["Aldrava Trabalhada no Luxo"] = {
90411,
},
["Salto de Bota Decorado com Volutas"] = {
90412,
},
["Urinol Dourado"] = {
90413,
},
["Elmo Alado de Marretalho"] = {
90415,
},
["Envenenar Suprimentos de Grãos"] = {
90417,
},
["Caixa-de-céu Vulcânica"] = {
90418,
},
["Escudo Petrificado de Ferrastro"] = {
90419,
},
["Sementeira em Formato de Crânio"] = {
90420,
},
["Bracelete de Jade e Moedas"] = {
90421,
},
["Cutilada Colossal"] = {
90422,
},
["Estatueta de Gahz'rilla"] = {
90423,
},
["Invisibilidade de Transição de Falagrum"] = {
90424,
},
["Carregado por Cromush"] = {
90427,
},
["Cetro de Atal'ai"] = {
90429,
},
["Inseto no Âmbar"] = {
90433,
},
["Golpe Lunar"] = {
90434,
90435,
90437,
90439,
237632,
282486,
282487,
282488,
282489,
282491,
292673,
292700,
},
["Mestre Ver Harrison"] = {
90438,
},
["Invisibilidade de Missão Genérica 17"] = {
90442,
},
["Aceitar Missão"] = {
90450,
164164,
164165,
164289,
164292,
177308,
178185,
185746,
186701,
232915,
232921,
232923,
232924,
232925,
232932,
232933,
232934,
232935,
232936,
232937,
232938,
232939,
232940,
232941,
232942,
232943,
232944,
232945,
232946,
232947,
232948,
232949,
232950,
232952,
232954,
232955,
232956,
232957,
232959,
232960,
232961,
232962,
232963,
232964,
232965,
232966,
233057,
262337,
387535,
},
["Ânfora Kaldorei"] = {
90451,
},
["Mandíbula de Tubarão Primitivo"] = {
90452,
},
["Grampo de Cabelo de Prata e Malaquita"] = {
90453,
},
["Item - Bônus 2P Sangue de Cavaleiro da Morte T11"] = {
90454,
},
["Item - Bônus 4P Sangue de Cavaleiro da Morte T11"] = {
90456,
},
["Item - Bônus DPS 2P de Cavaleiro da Morte T11"] = {
90457,
},
["Caixinha de Música Delicada"] = {
90458,
},
["Item - Bônus DPS 4P de Cavaleiro da Morte T11"] = {
90459,
},
["Item - Bônus 2P de Ladino T11"] = {
90460,
},
["Espelho da Alma dos Altaneiros"] = {
90464,
},
["Plano Mortal"] = {
90472,
122364,
140833,
140834,
140835,
140836,
140837,
140838,
157359,
330498,
415821,
},
["Item - Bônus 4P de Ladino T11"] = {
90473,
},
["Evocar Guardião Pessoal (Ariok 01)"] = {
90481,
},
["Evocar Guardião Pessoal (Ariok 02)"] = {
90482,
},
["Evocar Guardião Pessoal (Ariok 03)"] = {
90483,
},
["Evocar Guardião Pessoal (Eitrigg)"] = {
90485,
},
["Maquinário dos Criadores - Evento de Conclusão"] = {
90492,
},
["Conjunto de Estátuas de Druida e Sacerdote"] = {
90493,
},
["Item - Xamã T11 Restauração 2P Bônus"] = {
90494,
},
["Maré Súbita"] = {
90498,
278713,
279181,
279187,
},
["Item - Xamã T11 Restauração 4P Bônus"] = {
90499,
},
["Item - Xamã T11 Aperfeiçoamento 2P Bônus"] = {
90501,
},
["Item - Xamã T11 Aperfeiçoamento 4P Bônus (Ataque da Tempestade)"] = {
90502,
},
["Item - Xamã T11 Elemental 2P Bônus"] = {
90503,
},
["Escudo Denteado de Horuz Clamorte"] = {
90504,
},
["Item - Xamã T11 Elemental 4P Bônus"] = {
90505,
},
["Cajado Calcinado do Sacerdote das Trevas Anund"] = {
90506,
},
["Devorador da Morte"] = {
90507,
},
["Aura Guardiã das Estepes Ardentes (H)"] = {
90508,
},
["Cetro de Charlga Talhaflanco"] = {
90509,
},
["Corrente Mitrílica de Forjaversa"] = {
90518,
},
["Cajado de Crânio de Umbraforja"] = {
90519,
},
["Gnomo de Corda"] = {
90521,
90523,
},
["Carapaça d'Água"] = {
90522,
103686,
103688,
103744,
124428,
124653,
},
["Capenguarda"] = {
90546,
},
["Cálice dos Reis da Montanha"] = {
90553,
},
["Dente com Obturação de Ouro"] = {
90558,
},
["Mira de Lançar Comida - Melão"] = {
90561,
},
["Mira de Lançar Comida - Bife"] = {
90562,
},
["Mira de Lançar Comida - Carne Misteriosa"] = {
90563,
},
["Mira de Lançar Comida - Pão"] = {
90564,
},
["Mira de Lançar Comida - Pãozinho"] = {
90565,
},
["Faca Sacrifical Drakkari"] = {
90581,
},
["Mira de Lançar Comida - Melão Podre"] = {
90582,
},
["Mira de Lançar Comida - Bife Podre"] = {
90583,
},
["Mira de Lançar Comida - MM Podre"] = {
90584,
},
["Mira de Lançar Comida - Pão Podre"] = {
90585,
},
["Mira de Lançar Comida - Pãozinho Podre"] = {
90586,
},
["Zin'rokh, a Destruidora de Mundos"] = {
90608,
},
["Cordão de Pequenas Pérolas Rosadas"] = {
90609,
},
["Baú de Minúsculos Animais de Vidro"] = {
90610,
},
["Ampola de Cristal Rachada"] = {
90611,
},
["Cetro do Xavius"] = {
90612,
},
["Sininhos de Vento Kaldorei"] = {
90614,
91749,
},
["Chute a gol: Terremoto de Personagem"] = {
90615,
},
["Vestido da Rainha Azshara"] = {
90616,
},
["Braço Emplumado de Raptor"] = {
90617,
},
["Peixe Primitivo Horrendo"] = {
90618,
},
["Estado do Litoverme Enorme"] = {
90620,
},
["Rei Dourado"] = {
90621,
},
["Minúsculo Escorpião de Bronze"] = {
90622,
},
["Rocha Caindo, Anim 0"] = {
90624,
},
["Aparecimento/Morte do Litoverme Enorme"] = {
90627,
},
["Transformação do Litoverme Enorme"] = {
90629,
},
["Chute a gol: Invis de Cidadãos em Pânico"] = {
90636,
},
["Raposinha"] = {
90637,
93698,
93699,
},
["Interação da Drusa de Rubi"] = {
90644,
},
["Evocar Lumenoide Caído"] = {
90645,
},
["Crédito pela Morte FDA"] = {
90646,
},
["Evocar Bunny de Câmera do Redemoinho"] = {
90648,
},
["Temporizador de Câmera do Redemoinho"] = {
90649,
},
["Generic Loot FX - Quest Zone-Specific 1 Vision Required"] = {
90650,
},
["Repulsão Perto Demais"] = {
90658,
},
["Golpe Pesado"] = {
90662,
285255,
328003,
},
["Efeito de Repulsão Perto Demais"] = {
90663,
},
["Jorro d'Água do Vórtice"] = {
90670,
},
["Criar Mosca-lume"] = {
90672,
},
["Escudo Aquático"] = {
90677,
},
["Bênção de Crepax"] = {
90679,
90685,
},
["Mira de Lançar Comida - Murloc"] = {
90681,
},
["Explocervo"] = {
90686,
},
["Estandarte de Batalha dos Protetores de Baradin"] = {
90687,
90718,
},
["Estandarte de Batalha do Punho de Grito Infernal"] = {
90688,
90725,
},
["Cura da Janete"] = {
90694,
},
["Renovação da Janete"] = {
90696,
},
["Lançar Esfera Arcana"] = {
90701,
},
["Punição da Janete"] = {
90702,
},
["Evocar Câmera da Serraria Tarren"] = {
90713,
},
["Câmera da Serraria Tarren"] = {
90714,
},
["Malho do Guarda Pétreo Mur'og"] = {
90720,
},
["Toco de Vela Cinza"] = {
90728,
},
["Faca de Carne Enferrujada"] = {
90730,
},
["Cetro de Nekros Esmaga-crânios"] = {
90732,
},
["Escuridão do Vórtice"] = {
90733,
},
["Estatueta de Lobo Feroz"] = {
90734,
},
["Campo de Restauração"] = {
90736,
},
["Teleporte do Vórtice"] = {
90740,
},
["Trecho de Fogo"] = {
90743,
90751,
90752,
100702,
100703,
100704,
101225,
141373,
141393,
301911,
396870,
396911,
415134,
422266,
422305,
422310,
1297649,
},
["Cancelar Jorro d'Água do Vórtice"] = {
90748,
},
["Área de Lava"] = {
90754,
447917,
},
["Purificar Corrupção"] = {
90757,
267768,
1295157,
},
["Lâminas Ardentes"] = {
90759,
185839,
185840,
185841,
201077,
224603,
240280,
241970,
241972,
406163,
452408,
453177,
1245654,
},
["Andar na Artilharia Confiscada"] = {
90763,
},
["Chamas Abrasadoras"] = {
90764,
151795,
155401,
233162,
244973,
244975,
326466,
326468,
417953,
421641,
441290,
469952,
1290870,
1295928,
1310667,
},
["Suco Gástrico"] = {
90765,
321208,
322156,
1302319,
},
["Estado de Animação Pairando"] = {
90766,
},
["Corrosão Digestiva"] = {
90782,
},
["Saída do Vórtice"] = {
90784,
},
["Voo de Ajudante"] = {
90786,
},
["Transformar: Fogo-fátuo"] = {
90793,
},
["Assento 04"] = {
90796,
90797,
91662,
91663,
},
["Altaneiro Liberto"] = {
90798,
},
["Lançamento Reverso de Montaria ARTILHARIA ESPECIAL"] = {
90799,
},
["Evocar Veículo de Artilharia"] = {
90800,
},
["Efeito de Tela de Digestão 1"] = {
90803,
},
["Efeito de Tela de Digestão 2"] = {
90804,
},
["Efeito de Tela de Digestão 3"] = {
90805,
},
["Evocar Guardião Pessoal (Hargoth)"] = {
90813,
},
["O novo você: Marca do Gato - Mileum Denteprata"] = {
90814,
},
["Aura do Esquadrão de Isorath"] = {
90815,
},
["O novo você: Marca do Gato - Rercovitch"] = {
90816,
},
["Harmonia Telúrica Difusão de Time"] = {
90817,
},
["O novo você: Marca do Gato - Lulu Neta"] = {
90818,
},
["Evocar Guardião Pessoal (Jalara)"] = {
90820,
},
["Evocar Guardião Pessoal (Duarn)"] = {
90822,
},
["Evocar Guardião Pessoal (Mylra)"] = {
90823,
},
["Chicote Demoníaco"] = {
90831,
},
["Azulejo de Cerâmica Esmaltada"] = {
90832,
},
["Caneca de Caveira"] = {
90833,
},
["Seteiro da Mente"] = {
90842,
},
["Capuz Cerimonial do Primeiro Xamã"] = {
90843,
172459,
},
["Prismático"] = {
90847,
243775,
252905,
},
["Item - Efeito Secundário Poder Mágico"] = {
90848,
90897,
90990,
90993,
91048,
},
["Tornozeleira com Guizos Dourados"] = {
90853,
},
["Visionário"] = {
90854,
},
["Item - Acumulando Poder Mágico"] = {
90855,
},
["Harpa Entalhada de Madeira Exótica"] = {
90860,
},
["Estranho Peso de Papel de Prata"] = {
90861,
},
["Cetro dos Nathrezim"] = {
90864,
},
["Chamado da Banshee"] = {
90871,
90976,
},
["Carregado por Banshee"] = {
90873,
},
["Carregada por Banshee"] = {
90874,
},
["Efeito de Evocar Rede com Ganchos"] = {
90882,
},
["Evocar Gatilho de Rede com Ganchos"] = {
90883,
},
["Hora da Bruxaria"] = {
90885,
90887,
},
["Item - Efeito Secundário de Taxa de Aceleração"] = {
90886,
91142,
91822,
92044,
92125,
92343,
92350,
95763,
},
["Ampulheta da Bruxaria"] = {
90888,
},
["Fúria dos Terranos"] = {
90889,
},
["Item - Efeito Secundário Taxa de Acerto Crítico"] = {
90892,
92054,
92127,
92353,
144202,
},
["Beijo da Morte"] = {
90895,
151384,
241798,
336133,
345267,
1303585,
},
["Tentáculos das Trevas"] = {
90896,
90898,
90899,
},
["Olhar da Banshee"] = {
90903,
},
["Fumegante"] = {
90911,
96372,
343642,
343646,
406124,
},
["Crédito de Missão: Hargoth"] = {
90922,
},
["Crédito de Missão: Jalara"] = {
90926,
},
["Subjugador de Mundos"] = {
90927,
},
["Crédito de Missão: Duarn"] = {
90934,
},
["Invisibilidade de Missão 17"] = {
90940,
},
["Crédito de Missão: Mylra"] = {
90942,
},
["Item - Efeito Secundário Poder Mágico Cumulativo"] = {
90943,
92326,
},
["Capacete(s) de Mergulho do Ogro-mago"] = {
90948,
},
["Ventos Mortos"] = {
90953,
90985,
90986,
},
["Bainha de Espada Barroca"] = {
90968,
},
["Cancelar Detecção de Invisibilidade"] = {
90969,
},
["Absorver Espírito"] = {
90971,
},
["Belo Candelabro de Cristal"] = {
90974,
},
["Retrato Imponente"] = {
90975,
},
["Evocar Médium"] = {
90977,
},
["Chegada dos Naarus"] = {
90983,
91752,
},
["A Última Relíquia de Argus"] = {
90984,
},
["Aguilhão Cromado para Elekk"] = {
90987,
},
["Chave Intrincada de Baú de Tesouro"] = {
90988,
},
["Hino de Poder"] = {
90989,
90992,
},
["Sofrimento Crescente"] = {
90996,
91002,
91003,
},
["Machado Estendido de Niffelvar"] = {
90997,
},
["Canção da Tristeza"] = {
90998,
},
["Magia Horrenda"] = {
91007,
92318,
},
["Scramasax"] = {
91008,
},
["Item - Efeito Secundário Poder Mágico em Dn"] = {
91011,
92319,
},
["Lasca de Pederneira"] = {
91012,
},
["Travatempo"] = {
91013,
},
["Alfinete de Manto de Dentes Duplos"] = {
91014,
},
["Poder da Alma"] = {
91019,
195147,
1315556,
},
["Achar Ponto Fraco"] = {
91021,
91023,
107988,
109742,
109744,
165515,
316219,
316220,
1264521,
},
["Aura de Verificação de Combate"] = {
91022,
},
["Revelação"] = {
91024,
92320,
},
["Item - Efeito Secundário Maestria"] = {
91025,
92322,
},
["Revelação do Coração"] = {
91027,
92325,
},
["Item - Efeito Secundário Acumulando Poder Mágico"] = {
91031,
},
["Julgamento do Coração"] = {
91041,
92328,
},
["Magia de Batalha"] = {
91047,
},
["Designar Alvo"] = {
91055,
166573,
166947,
},
["Evocar Filhote do Crepúsculo"] = {
91058,
},
["Explosão Sangrenta - Mãos"] = {
91061,
},
["Garras Talhadoras"] = {
91064,
454922,
},
["Evocar Mau'ari"] = {
91073,
},
["Fogo-fátuo Vingativo"] = {
91075,
91076,
},
["Salto Desvairado"] = {
91077,
200618,
263142,
263143,
357828,
},
["Ácido Gástrico"] = {
91078,
174898,
213242,
1262616,
1262645,
1262649,
1262653,
1262655,
},
["Item - Efeito Secundário Wandering DoT"] = {
91080,
},
["Frenesi Juju"] = {
91082,
},
["Colar de Espinhos"] = {
91084,
},
["Posicionar Ogiva Nuclear de Bolso Goblínica"] = {
91085,
},
["Esqueleto de Protodraco"] = {
91089,
},
["Atualiza Mudança de Fase (Alvo Atual)"] = {
91098,
},
["Bile Pútrida"] = {
91099,
167533,
167534,
167535,
265537,
265538,
265540,
265542,
},
["Ácido Gástrico Borbulhante"] = {
91100,
},
["Jato de Lança-chamas"] = {
91101,
},
["Estouro Digestivo"] = {
91105,
91109,
},
["Impacto de Artilharia"] = {
91108,
},
["Cosmético - Xplosão"] = {
91117,
148006,
},
["Cosmético - Imolação (Corpo Inteiro) 20 s"] = {
91119,
},
["Estrondo Tectônico"] = {
91121,
212989,
},
["Desativar Montarias Voadoras"] = {
91124,
},
["CM De Infantaria Falso"] = {
91126,
},
["Evocar Cérebro do Deus Antigo"] = {
91131,
},
["Impressão de Tentáculo de Kraken"] = {
91132,
},
["Relógio de Sol Araneiforme"] = {
91133,
},
["Leviatã"] = {
91135,
179830,
},
["Sabedoria do Leviatã"] = {
91136,
429221,
},
["Item - Proc Versatility On Crit"] = {
91137,
},
["Lágrimas Purificadoras"] = {
91138,
91139,
91140,
},
["Hino"] = {
91141,
},
["Hino Fluente"] = {
91143,
},
["Canção da Chuva"] = {
91144,
},
["Suicídio de Infantaria"] = {
91146,
},
["Bênção de Isiset"] = {
91147,
91149,
},
["Item - Proc Versatility"] = {
91148,
91150,
91186,
92333,
146316,
},
["Ativar Montarias Voadoras com Restrições"] = {
91151,
},
["Alma Expansiva"] = {
91155,
},
["Autoatordoamento para Sempre - Expressão de Acovardar"] = {
91166,
},
["Cetro de Nezar'Azret"] = {
91170,
},
["Teleporte para a Caverna dos Yetis"] = {
91178,
},
["Labareda dos Céus"] = {
91179,
91180,
91181,
91185,
91189,
91195,
91196,
95248,
95249,
},
["Emboscada Yeti"] = {
91183,
},
["Alma Aterrada"] = {
91184,
92332,
},
["Anel de Rubi Infestado"] = {
91188,
},
["Derrubada do Yeti"] = {
91190,
},
["Caixa de Coração Repulsiva"] = {
91191,
},
["Padrão de Luz"] = {
91192,
},
["Item - Efeito Secundário Intelecto"] = {
91193,
146183,
},
["Cosmético - Anims Furtivos"] = {
91194,
},
["Cornija com Seis Garras"] = {
91197,
},
["Sabedoria do Veterano"] = {
91198,
},
["Caverna de Yeti - Aura de Temporizador de Teleporte"] = {
91204,
},
["Jarro de Sangue de Yormungar"] = {
91209,
},
["Flâmula Garatujada do Vizir"] = {
91211,
},
["Bênção do Deus Antigo"] = {
91214,
},
["Caixa-enigma de Yogg-Saron"] = {
91215,
},
["Cris Prateada de Krol"] = {
91219,
},
["Malho de Guerra de Rutílio"] = {
91221,
},
["Balançado"] = {
91222,
128055,
},
["Manoplas com Pontas de Furiadastra"] = {
91223,
},
["Palavra da Imperatriz Zoé"] = {
91224,
},
["Cetro de Barbabronze"] = {
91225,
},
["A Filha do Estalajadeiro"] = {
91226,
94719,
94727,
255210,
},
["Cajado do Thane-feiticeiro Thaurissan"] = {
91227,
},
["Efeito Colateral Sórdido"] = {
91233,
},
["Só no sapatinho: Raio para a Mão Esquerda"] = {
91234,
},
["Só no sapatinho: Raio para Respiração"] = {
91235,
},
["Só no sapatinho: Raio para Torso"] = {
91236,
},
["Só no sapatinho: Raio para Base"] = {
91237,
},
["Invérnia - Inativo Habilitar Montarias Voadoras"] = {
91262,
},
["Detonar Armadilhas"] = {
91263,
},
["Evocar Grifo da Harmonia Telúrica"] = {
91271,
},
["Transição Restrita Habilitar Montarias Voadoras"] = {
91276,
},
["Alma Ardente"] = {
91277,
144689,
144690,
204754,
216040,
216041,
274289,
280012,
352325,
352572,
},
["Chili Pirobucho"] = {
91278,
91279,
},
["Escoltando um Mensageiro Martelo Feroz"] = {
91281,
91282,
},
["Wintergrasp - Active Enable Flying Mounts"] = {
91285,
},
["Distintivo de Bravura de Ramkahen"] = {
91290,
},
["Casca de Ovo"] = {
91296,
91308,
},
["Evocar Dragonetes"] = {
91297,
93679,
296120,
},
["Cosmético – Sentar (Cintura para Baixo/Cima – Prioridade Alta/Baixa) (Kit de Anim)"] = {
91298,
},
["Evocar Flor de Fogo"] = {
91301,
},
["Evocar Florescer Gélido"] = {
91302,
},
["Conversão"] = {
91303,
119975,
119980,
294956,
295029,
},
["Ovo Místico"] = {
91305,
91306,
91310,
91311,
},
["Sombras Caçoantes"] = {
91307,
},
["Sensação Estranha"] = {
91315,
193841,
},
["Adoração"] = {
91317,
251603,
307003,
337359,
},
["Entrando no campo de batalha"] = {
91318,
},
["Olho Interior"] = {
91320,
92329,
},
["Item - Proc Stacking Versatility"] = {
91321,
92330,
},
["Ponto Cego"] = {
91322,
92331,
111240,
121153,
141556,
141623,
328085,
},
["Toque das Sombras"] = {
91324,
169476,
170216,
177950,
190050,
259998,
279253,
323727,
},
["Vórtice de Sombras"] = {
91325,
119927,
119928,
150146,
218419,
218426,
},
["Devoção Distorcida"] = {
91331,
},
["Evocar Drek'Thar/tripulação"] = {
91332,
91360,
},
["Levantamento de Peso"] = {
91336,
410257,
},
["Aperfeiçoamento Dietético"] = {
91338,
},
["Item - Efeito Secundário Acumulando Força"] = {
91339,
91811,
},
["Bênção do Caçador de Maré"] = {
91340,
},
["Pequena Aranha Xistosa"] = {
91343,
},
["Lute!"] = {
91344,
},
["Favorito"] = {
91345,
},
["Polarização"] = {
91351,
91352,
},
["Item - Efeito Secundário Aceleração Quando Crítico"] = {
91353,
92056,
},
["Câmera da Ajuda do Lobo do Gelo"] = {
91354,
},
["Fatalidade"] = {
91355,
383703,
},
["Evocar Câmera da Ajuda do Lobo do Gelo"] = {
91356,
},
["Cancel Cinematic"] = {
91358,
94625,
94681,
},
["Ver Decorações em Kirthaven"] = {
91359,
},
["Item - Efeito Secundário Força"] = {
91361,
91814,
91817,
92346,
146247,
146251,
},
["Parar"] = {
91362,
248417,
248457,
322712,
404746,
459315,
1233982,
},
["Encorajar"] = {
91363,
91364,
91365,
1289853,
},
["Item - Efeito Secundário Força Ao Crít"] = {
91366,
91369,
},
["Evocar Phaoris"] = {
91367,
91630,
},
["Olho da Perdição"] = {
91368,
91370,
},
["Evocar Nadun"] = {
91372,
},
["Roda"] = {
91373,
},
["Destreza em Combate"] = {
91374,
91376,
},
["Summon Post-Orsis Event Camera"] = {
91377,
},
["Cosmético - Estado de Liberar Gelo de Xamã"] = {
91378,
},
["Mestre Pós-Osiris"] = {
91379,
},
["Forçar Lançamento de Mestre Pós-Osiris"] = {
91380,
},
["Gatilho Geral em Si Mesmo"] = {
91382,
},
["Anel 1"] = {
91384,
},
["Anel 2"] = {
91385,
},
["Anel 3"] = {
91386,
},
["Reiniciar Lista do Ringue"] = {
91389,
},
["Cosmetic - Custom 01 State (Self)"] = {
91390,
},
["Controlador de Evocar Lilith"] = {
91391,
},
["Evocar Lilith"] = {
91393,
},
["Transformar Investigador da AVIN"] = {
91395,
91396,
},
["Água!"] = {
91399,
442366,
},
["Oferecer Água"] = {
91400,
},
["Manto"] = {
91410,
165848,
165849,
246748,
246753,
},
["Decapitação"] = {
91414,
},
["Enviar Ping para Veículo"] = {
91417,
},
["Conclusão"] = {
91422,
310234,
},
["Aura de Temporizador de Teleporte"] = {
91424,
},
["Fumaça de Fogo Rápida"] = {
91462,
110942,
},
["Cosmético - Imolação (Corpo Inteiro) Até ser cancelado"] = {
91512,
},
["Teleportar Harrison"] = {
91534,
91570,
},
["Inicializar Fogo do céu"] = {
91549,
},
["Chaves do Carango"] = {
91551,
},
["Enviar Ping para Câmera"] = {
91552,
93998,
94058,
94140,
97267,
97654,
97730,
},
["Nuvem Fétida"] = {
91554,
},
["Evocar Alvo do Raio"] = {
91558,
97416,
97780,
98568,
},
["Jogador Evoca Alvo do Raio"] = {
91560,
},
["Projétil Retalhador"] = {
91571,
130162,
130629,
133704,
282537,
282538,
1253131,
1253132,
},
["Expressão de Bomba de Hélice de Baú"] = {
91572,
},
["Projétil Destruidor"] = {
91574,
},
["Evocar Darnell"] = {
91576,
91938,
92229,
},
["Saquear Ping de Pólvora de Canhão"] = {
91586,
},
["Forçar Pólvora de Canhão"] = {
91587,
},
["Evocar A Onda de Sangue (PNJ)"] = {
91588,
},
["Gatilho Geral (Ignorar Pontos) (AE)"] = {
91589,
},
["Gatilho Geral (Ignorar Pontos)"] = {
91590,
132677,
},
["Evocar Velhos Hábitos"] = {
91591,
},
["Forçar Lançamento de Evocar A Onda de Sangue"] = {
91592,
},
["Aura de Fase de Casamento"] = {
91594,
},
["Reabastecer"] = {
91595,
},
["Mudar Passageiro 1 para Assento (Ignorar Pontos)"] = {
91596,
},
["Término"] = {
91597,
},
["Teleportar Jogador - Final"] = {
91598,
},
["Falhar Missão"] = {
91599,
},
["Profanador de Neferset"] = {
91600,
},
["Evocar Puf de Penedo Instantâneo"] = {
91601,
},
["Crédito pela Morte - Raça 1"] = {
91602,
},
["Cobaia Nove: Capacete do Gizmo"] = {
91603,
},
["Mapa do Caminho"] = {
91605,
},
["Evocar Apocalipse Lançatroz"] = {
91608,
},
["Câmera do Apocalipse Lançatroz"] = {
91609,
},
["Serpentes de Zakahn"] = {
91614,
},
["Fera Alterada"] = {
91615,
},
["Guerra Termonuclear Global"] = {
91617,
},
["Salva Arcana (Impacto)"] = {
91618,
1265053,
},
["Os Raios e Trovões"] = {
91619,
},
["Forçar Lançamento Falhar Missão"] = {
91621,
},
["Aprimorar Magia"] = {
91624,
},
["Desvanecer Sombrio - DGK"] = {
91627,
101901,
},
["Evocar High Council Event Camera"] = {
91628,
},
["O crepúsculo dos Lançatroz"] = {
91632,
91648,
},
["Surto da Terra"] = {
91633,
409456,
409584,
410712,
410715,
410719,
414452,
455590,
457566,
},
["Evocar Sumo Sacerdote"] = {
91634,
},
["Evocar Alto-comandante"] = {
91635,
},
["Evocar Magruder"] = {
91636,
},
["Evocar Pixin"] = {
91637,
},
["Evocar Bomba Nuclear de Bolso Goblínica"] = {
91638,
91640,
91641,
91642,
},
["Evocar Vizir"] = {
91643,
},
["Mestre do Alto Conselho"] = {
91645,
},
["Plantar Girassol"] = {
91646,
},
["Sobrecarga de Totem"] = {
91647,
},
["Plantar Cúspide"] = {
91649,
257184,
},
["Soldado Provinciano Aterrorizado"] = {
91650,
92999,
},
["Barra de Progresso"] = {
91651,
92259,
92321,
92597,
92598,
152433,
180725,
185663,
188629,
},
["Forçar Lançamento do Mestre do Alto Conselho"] = {
91653,
},
["Evocar Bunny de Pouso do Retalha-céu"] = {
91654,
},
["Forçar Lançamento À sombra do destino Alvo Atual"] = {
91656,
},
["Montar Bunny de Pouso do Retalha-céu"] = {
91666,
},
["Demonstração de Lilith"] = {
91667,
},
["Força Instável"] = {
91668,
},
["Ejetar Pouso de Retalha-céu, Passageiro 1"] = {
91669,
},
["Aura de Ejeção do Retalha-céu, Passageiro 1"] = {
91670,
},
["Demonstração de Lilith (Golpe Final)"] = {
91671,
},
["Visual do Impacto de Pouso"] = {
91672,
},
["Cuspe Pulsante"] = {
91677,
},
["Teleporte da Preparação de Canhão do Flintlocke"] = {
91679,
},
["Criar Cortador de Grama"] = {
91680,
},
["Atordoamento da Preparação de Canhão do Flintlocke"] = {
91681,
},
["Gatilho do Canhão do Flintlocke"] = {
91682,
},
["Criar Veículo do Botânico"] = {
91683,
},
["Capturado de Cabeça para Baixo"] = {
91684,
},
["Efeito de Voo do Canhão do Flintlocke"] = {
91685,
},
["Ganhar Poder Solar"] = {
91687,
94068,
},
["Criar Poder Solar"] = {
91688,
},
["Invisibilidade Pessoal - Caverna de Yeti"] = {
91691,
},
["Camuflagem do Escudo de Baú"] = {
91694,
},
["Ovo de Presente"] = {
91696,
},
["Guiar Goblin Congelado"] = {
91698,
},
["Plantar Rochídea"] = {
91704,
},
["Esfera Solar"] = {
91707,
310849,
},
["Evocar Enviado"] = {
91708,
},
["Forçar Lançamento Evocar Enviado"] = {
91709,
},
["Plantar Gavinha Estrangulante"] = {
91710,
},
["Gatilho do Canhão do Flintlocke 2"] = {
91725,
},
["Investida Ceifadora"] = {
91726,
},
["Golpe Pressurizado"] = {
91727,
},
["Forçar Lançamento da Preparação de Canhão"] = {
91729,
},
["Liga de Obsidiana"] = {
91731,
},
["Em Chamas!"] = {
91737,
124521,
171065,
405677,
405720,
1295869,
1323054,
},
["Suicídio Explosivo"] = {
91738,
234741,
243257,
258148,
1217195,
},
["Criar Zumbi"] = {
91739,
},
["Criar Espreitador de Objetivo"] = {
91740,
},
["Fonte do Conhecimento"] = {
91743,
},
["Sombra da Alma"] = {
91744,
},
["Conclusão do Evento Baú da Promessa"] = {
91746,
91882,
},
["Trapaça de Poder Solar"] = {
91750,
},
["Visão do Primeiro Xamã"] = {
91751,
},
["Última Relíquia"] = {
91753,
},
["Recebe a Bênção do Deus Antigo."] = {
91754,
},
["Sussurro"] = {
91756,
170992,
170993,
180980,
180981,
216716,
216717,
},
["A Boneca Favorita de Tyrande"] = {
91757,
},
["Camuflagem de Sinal de Fumaça"] = {
91758,
105945,
},
["Explosão do Retalha-céu"] = {
91759,
},
["Resistir à Transformação"] = {
91760,
},
["Ossos de Transformação"] = {
91761,
},
["Gargantilha dos Cem Magos"] = {
91762,
},
["Aceitar Feitiços"] = {
91763,
313494,
},
["Ver Invis 11"] = {
91764,
},
["Ver Invis 12"] = {
91765,
},
["Estojo Prateado de Pergaminhos"] = {
91766,
},
["Ver Invis 13"] = {
91767,
},
["Crescente da Umbra"] = {
91769,
},
["Sinal de Fumaça 01"] = {
91770,
},
["Forma de Fogo-fátuo"] = {
91771,
144297,
241849,
241980,
242111,
242112,
267275,
267448,
},
["Amuleto do Fogo-fátuo"] = {
91773,
},
["Crédito pela Morte 01 Sinal de Fumaça"] = {
91774,
},
["Castelo de Areia"] = {
91775,
},
["Aura do Guardião de Tirisfal"] = {
91777,
},
["Garras Rasgantes"] = {
91778,
116974,
309760,
1278150,
},
["Estátua de Gato com Olhos de Esmeralda"] = {
91779,
},
["Colar de Escaravelho de Esteatito"] = {
91780,
},
["Sinal de Fumaça 02"] = {
91781,
},
["Minúsculo Mosaico de Oásis"] = {
91782,
},
["Sinal de Fumaça 03"] = {
91783,
},
["Crédito pela Morte 02 Sinal de Fumaça"] = {
91784,
},
["Punho Gravado de Cimitarra"] = {
91785,
},
["Estrangular Alvo"] = {
91786,
},
["Colocar Explosivos do Flintlocke"] = {
91787,
},
["Vaso Canópico"] = {
91790,
},
["Esboço de um Palácio no Deserto"] = {
91792,
},
["Cachimbo de Franclorn Forjífice"] = {
91793,
},
["Crédito pela Morte 03 Sinal de Fumaça"] = {
91794,
},
["Explosão Cosmética do Retalha-céu"] = {
91795,
},
["Golpe Monstruoso"] = {
91797,
},
["Ímpeto Titubeante"] = {
91802,
91807,
264951,
264952,
264956,
319266,
},
["Abandonar Feitiço"] = {
91808,
254127,
279105,
},
["Assassino"] = {
91810,
315237,
},
["Impetuoso"] = {
91813,
100803,
},
["Escudo Derretido"] = {
91815,
91819,
1217811,
1217813,
},
["Coração Potente"] = {
91816,
92345,
},
["Conclusão do Evento Três se pelo ar"] = {
91818,
},
["Corrida Contra a Morte"] = {
91821,
92342,
},
["Teleporte Sombrio"] = {
91823,
91854,
},
["Crédito da Defesa de Nahom"] = {
91824,
},
["Forçar Lançamento de Crédito de Defesa de Nahom"] = {
91825,
},
["Verificação de Conclusão"] = {
91826,
104507,
},
["Retalho de Kilram"] = {
91827,
},
["Emoção da Vitória"] = {
91828,
296757,
1240173,
},
["Fúria Bruta"] = {
91832,
},
["Item - Efeito Secundário Ativador de Acúmulo (5)"] = {
91833,
},
["Criar Carniçal"] = {
91834,
},
["Fúria Forjada"] = {
91836,
384662,
384663,
},
["Baluarte Pútrido"] = {
91837,
},
["Evocar Escória Derretida"] = {
91839,
91841,
91842,
91843,
1217804,
1217805,
1217806,
},
["Genésio entra em modo berserk!"] = {
91844,
},
["As economias de uma vida: Missão Cumprida"] = {
91847,
},
["Transformação Sem Rosto"] = {
91848,
},
["Pegada da Morte"] = {
91849,
155100,
158732,
},
["Criar Gelo de Geleira"] = {
91850,
},
["Segurando um Buquê"] = {
91852,
},
["Usando uma Guirlanda"] = {
91855,
},
["Foice do Rompimento"] = {
91856,
},
["Gerador de Energia Sobrecarregado"] = {
91857,
91858,
},
["Evocar Delegado Trilharrubra"] = {
91873,
},
["Aura de Fase da Luta do Casamento"] = {
91875,
},
["Evocar Valfrido Moray"] = {
91876,
},
["Evocar Capitão-patrulheiro"] = {
91877,
},
["Evocar Patrulheiros"] = {
91878,
},
["Explosão Arcana Reversa"] = {
91879,
},
["Arrasando no Alaúde"] = {
91920,
},
["Ameaça de Emboscada de Neferset"] = {
91934,
},
["Cabisbaixo"] = {
91935,
},
["Lança-chamas do Frak"] = {
91940,
91943,
},
["Jato de Lança-chamas 2.0"] = {
91941,
},
["Selecionar Cadáver Escarlate"] = {
91942,
},
["Fumaça Lenta do Fogo, Grande"] = {
91946,
},
["Aura de Fase de Celebração de Casamento"] = {
91949,
},
["Crédito pela Morte e Atualização de Fase"] = {
91955,
},
["Evocar Câmera da Queda de Neferset"] = {
91956,
},
["Enviar Ping para Sinal de Fumaça"] = {
91957,
},
["Sinal de Fumaça 01 - Alvo Atual"] = {
91958,
},
["Apagão de Zepelim dos Krazzodutos"] = {
91959,
},
["Sinal de Fumaça 02 - Alvo Atual"] = {
91960,
},
["Evocar Imortal em Queda"] = {
91961,
},
["Teleportar para o Zepelim de Ataque dos Krazzodutos"] = {
91962,
},
["Sinal de Fumaça 03 - Alvo Atual"] = {
91963,
},
["Forçar Lançamento de Evocar Imortal em Queda"] = {
91964,
},
["Ping Fall of Neferset City Camera"] = {
91967,
},
["Forçar Lançamento de Enviar Ping para Câmera da Queda da Cidade dos Neferset"] = {
91968,
},
["Que a Morte Nos Separe"] = {
91969,
},
["Evocar Legionário de Ramkahen"] = {
91972,
},
["Forçar Lançamento de Evocar Legionários de Ramkahen"] = {
91973,
},
["Evocar Alto-comandante Kamsés"] = {
91974,
},
["Forçar Lançamento de Evocar Kamses"] = {
91975,
},
["Plantar Explosivos do Tique"] = {
91976,
},
["Acidente Matrimonial"] = {
91977,
},
["Nervosismo Matrimonial"] = {
91979,
},
["Explosão do Tique"] = {
91980,
},
["Remover Invis de Bomba do Tique"] = {
91981,
},
["Teleportar para Beiralta"] = {
91984,
},
["Criar Alvo de Cúspide"] = {
91988,
},
["Instinto Juju"] = {
91991,
},
["Recomposição Juju"] = {
91992,
},
["Escudo do Evocador"] = {
92001,
},
["Cabeça-de-vento"] = {
92002,
},
["Vapor Volteante"] = {
92007,
},
["Vapor Condensado"] = {
92008,
},
["Vapor Congelante"] = {
92011,
},
["Condensação"] = {
92013,
92017,
92021,
171060,
1300642,
},
["Condensar"] = {
92014,
92016,
92018,
92020,
92029,
92031,
},
["Remover Aura de Condensar"] = {
92015,
92019,
92030,
},
["Sombra Envolvente"] = {
92023,
},
["Pó de Sumiço"] = {
92026,
},
["Cancelar Aura de Armadilha"] = {
92028,
},
["Morte Instantânea do Outro"] = {
92032,
126810,
147153,
223636,
1287274,
},
["Generic Quest Invisibility 7 (Vehicle)"] = {
92034,
},
["Animus do Vapor"] = {
92038,
},
["Fixar AoAcertar Passivo"] = {
92039,
92040,
92041,
},
["Poder de Concentração"] = {
92045,
},
["Detecção de Invisibilidade de Missão 11"] = {
92046,
105098,
105674,
},
["Condutor Sombrio"] = {
92051,
92053,
190394,
190395,
190396,
190397,
},
["Arauto da Ruína"] = {
92052,
92087,
144201,
265162,
},
["Equipamento Detectado!"] = {
92055,
},
["Evocar Câmera de Evento de Cenarius"] = {
92064,
},
["Chave Final"] = {
92069,
92091,
92093,
},
["Item - Efeito Secundário Agilidade"] = {
92070,
146309,
146311,
148895,
148904,
150233,
},
["Ligeiro"] = {
92071,
1256859,
1269651,
},
["Núcleo Gravitacional"] = {
92075,
92076,
},
["Conclusão do Evento Esquadrão de fuzilamento"] = {
92082,
},
["Gás Pestilento"] = {
92084,
262252,
279769,
279776,
},
["Graça"] = {
92085,
92089,
92090,
},
["Item - Efeito Secundário Acumulando Agilidade"] = {
92086,
92105,
},
["Graça do Arauto"] = {
92088,
},
["Foci da Mãe da Vida - Desligado"] = {
92092,
},
["Olho da Vingança"] = {
92094,
92096,
},
["Item - Efeito Secundário Agilidade Quando Crítico"] = {
92095,
92097,
},
["Velocidade do Pensamento"] = {
92098,
92099,
},
["Mistura Nociva"] = {
92100,
},
["Rio de Morte"] = {
92104,
},
["Chacina Descuidada"] = {
92108,
},
["Foci da Mãe da Vida - Vermelho"] = {
92109,
},
["Condutor de Nefarius Conectado"] = {
92110,
},
["Elixir do Pesadelo"] = {
92113,
},
["Item - Proc Increased Attack Power"] = {
92114,
},
["Foci da Mãe da Vida - Crepúsculo"] = {
92115,
},
["Ignição"] = {
92118,
92119,
92121,
92128,
92129,
92131,
92134,
99919,
165979,
246261,
254480,
254482,
256927,
256931,
256932,
256963,
256970,
256973,
256976,
256978,
257013,
257076,
428598,
428600,
428601,
1254336,
1254338,
1254756,
1270918,
},
["Aura de Apagão da Vanessa"] = {
92120,
},
["Enigma"] = {
92123,
219247,
219335,
1224854,
},
["Trama Nefasta"] = {
92124,
},
["Pervertido"] = {
92126,
92351,
300310,
},
["Evocar Ysera"] = {
92130,
99881,
189243,
189792,
189795,
189994,
},
["Preparação do Círculo da Vida"] = {
92132,
},
["Evocar Jarod"] = {
92133,
184520,
187210,
},
["Evocar Presença de Cenarius"] = {
92136,
},
["Evocar Goldrinn"] = {
92138,
},
["Cajado de Ammunae"] = {
92139,
},
["Evocar Aviana"] = {
92140,
},
["Evocar Dragões do Crepúsculo"] = {
92142,
},
["Construção de qualidade: Vazamento de Óleo"] = {
92143,
},
["Talho Abrasador"] = {
92144,
183268,
1249338,
},
["Pingente da Tempestade de Escaravelhos"] = {
92145,
},
["Tempestade de Escaravelhos"] = {
92146,
94037,
94038,
},
["Transformar Alexstrasza Humanoide"] = {
92147,
},
["Cetro de Azj'Aqir"] = {
92148,
},
["Anim da Máquina Toupeira"] = {
92149,
},
["Mestre de Evento de Cenarius"] = {
92151,
},
["Forçar Lançamento Evento Mestre"] = {
92152,
},
["Tanque de Batalha Qiraji Ultramarinho"] = {
92155,
},
["Cancelar Fase - Específico a Zona 02"] = {
92156,
},
["Plantar Bombóbora"] = {
92157,
},
["Restaurar Todo o Mana"] = {
92158,
},
["Explosão de Bombóbora"] = {
92159,
},
["Guiar Máquina Toupeira do Lépido"] = {
92160,
92161,
92247,
},
["Mentalmente Preparado"] = {
92162,
},
["Cimitarra do Siroco"] = {
92163,
},
["Item - Efeito Secundário Taxa de Maestria"] = {
92164,
95878,
144204,
},
["Salvar PV Atuais"] = {
92167,
},
["Anel do Imperador Menino"] = {
92168,
},
["Chamas do Pesadelo"] = {
92169,
92171,
},
["Estabelecer PV Salvos"] = {
92170,
},
["Grande Fortitude"] = {
92172,
},
["Adaptação Carcinizada"] = {
92174,
92175,
},
["Transformar Calen Humanoide"] = {
92178,
},
["Blindagem de Chumbo"] = {
92179,
92184,
92185,
},
["Item - Efeito Secundário Armadura"] = {
92180,
},
["Apply Quest Invis Zone 25"] = {
92181,
},
["Detectar: Zona de Invis de Missão 25"] = {
92183,
},
["Fortitude Impressionante"] = {
92186,
92187,
1256126,
},
["Mestre de Espadas"] = {
92199,
92200,
133969,
202628,
202631,
202633,
},
["Forçar Viagem para Rocha Negra"] = {
92204,
},
["Duelista"] = {
92205,
92207,
92208,
141153,
141751,
},
["Item - Efeito Secundário Esquiva"] = {
92209,
},
["Mira de Sincelo"] = {
92210,
},
["Memória da Invencibilidade"] = {
92213,
92357,
},
["Imagem de Imortalidade"] = {
92222,
},
["Criar Aberração"] = {
92228,
},
["Cosmético - Flecha Amarela (Mod Aura Visão 1)"] = {
92230,
},
["Corcel Espectral"] = {
92231,
},
["Deslocamento Tectônico"] = {
92233,
},
["Item - Efeito Secundário Esquiva Abaixo de 35%"] = {
92234,
},
["Virada do Verme"] = {
92235,
92355,
},
["Item - Efeito Secundário Maestria Abaixo de 35%"] = {
92236,
92356,
},
["Aura de Evocar Tarindrella"] = {
92237,
},
["Evocar Tarindrella"] = {
92238,
99021,
},
["Aura Guardiã de Tarindrella"] = {
92239,
},
["Fita Arrasadora"] = {
92245,
},
["Chamado da Vida"] = {
92249,
383133,
383135,
},
["Cristal de Tempestade"] = {
92251,
92265,
92300,
92301,
92305,
92306,
197798,
},
["Força 90"] = {
92252,
},
["Força 70"] = {
92253,
},
["Resiliência Aumentada 400"] = {
92254,
},
["Intelecto 90"] = {
92255,
92260,
},
["Intelecto 70"] = {
92256,
92261,
},
["Agilidade 90"] = {
92257,
},
["Agilidade 70"] = {
92258,
},
["Capacete de Mergulho Multitarefa do Lépido"] = {
92263,
},
["Item - Coletando Mana"] = {
92272,
},
["Kill Credit"] = {
92273,
92274,
92312,
92327,
92344,
92611,
93062,
94671,
102384,
102469,
102725,
102732,
102772,
102786,
102932,
103449,
103746,
103810,
104326,
104902,
104983,
105189,
105675,
106032,
106033,
106482,
106703,
118567,
125462,
142678,
151734,
151840,
151843,
153416,
153983,
153984,
153988,
153989,
154332,
154371,
155384,
155820,
156146,
156223,
156285,
156517,
156534,
156544,
156630,
156672,
156684,
156701,
156702,
156762,
156836,
156851,
156903,
157468,
157469,
157470,
157471,
157934,
158610,
160075,
162885,
162886,
162990,
169852,
170979,
176096,
177209,
177210,
177274,
177717,
177718,
181016,
181256,
181385,
183970,
185154,
185427,
185711,
186485,
188445,
188662,
188731,
189528,
189529,
189530,
191680,
197329,
197423,
198244,
198514,
198548,
199643,
199679,
202320,
202322,
202412,
202525,
202529,
202684,
203758,
204252,
204327,
205512,
206723,
207800,
207893,
209825,
209918,
210017,
210019,
210020,
210520,
211567,
211635,
212771,
213381,
216244,
216406,
216535,
220483,
224658,
227454,
227853,
227855,
228175,
228357,
228873,
228885,
228897,
229085,
229113,
229484,
229551,
229648,
229825,
229972,
229973,
230365,
230380,
230675,
230863,
230864,
230865,
230972,
231247,
231373,
231800,
231906,
232615,
232779,
232888,
233082,
233083,
233084,
233085,
233086,
233088,
233121,
233123,
233156,
233330,
233456,
233483,
234088,
234198,
234215,
234218,
234306,
234520,
234614,
239394,
239488,
240221,
240233,
240240,
240601,
241218,
241230,
242120,
242158,
242986,
243063,
243334,
243344,
243370,
243371,
243381,
243636,
243684,
244023,
244077,
244175,
244178,
244179,
244308,
244391,
244500,
244516,
244999,
245007,
245431,
245720,
245823,
245838,
245945,
245989,
245999,
246000,
246113,
246221,
247001,
247276,
247516,
248137,
248153,
248159,
248620,
248629,
248644,
248954,
249809,
249914,
249975,
250748,
250749,
250750,
250835,
250836,
251072,
251138,
251157,
251158,
251198,
251277,
251299,
251442,
251443,
252371,
252579,
252593,
252931,
252933,
253043,
253075,
253195,
253311,
253641,
253758,
253848,
253957,
254005,
254006,
254007,
254102,
254546,
254547,
254548,
254549,
254550,
254836,
254983,
256110,
256114,
256115,
256117,
256118,
256147,
256307,
256559,
256603,
258664,
258667,
258809,
261205,
261822,
261979,
262597,
262680,
262871,
262881,
263145,
265185,
265186,
265715,
265959,
266028,
266076,
267079,
267370,
267371,
267372,
267839,
268676,
268677,
268678,
268679,
268680,
268681,
268682,
268683,
268684,
268890,
268891,
268892,
269122,
269647,
269952,
271252,
272132,
272170,
272628,
273314,
273572,
274617,
275608,
277380,
278651,
278790,
278835,
278836,
279299,
280088,
280089,
280533,
280534,
280777,
280794,
280808,
280960,
281134,
281341,
281873,
282666,
282780,
282923,
283515,
283913,
283948,
283950,
283951,
283969,
284153,
284154,
284191,
284220,
285741,
285770,
285844,
288352,
288358,
288811,
289476,
290189,
290684,
290773,
290831,
290847,
291319,
291493,
291567,
292584,
292816,
293971,
294041,
296371,
296622,
296664,
297246,
298059,
298706,
298994,
299930,
299931,
300622,
301194,
301195,
301936,
302446,
303869,
303889,
304684,
304864,
305686,
305744,
305855,
305856,
306298,
306400,
306935,
307203,
309037,
309557,
309782,
310114,
311039,
311970,
311973,
312015,
314808,
315046,
315211,
315853,
315854,
315868,
315903,
315969,
316015,
316017,
316699,
316962,
316963,
316965,
316966,
316967,
317148,
317193,
317194,
317584,
317585,
317586,
317682,
317835,
317836,
317942,
317981,
319099,
319185,
320023,
320157,
322060,
323046,
325459,
325634,
325636,
326277,
326279,
326280,
326560,
326582,
326665,
326666,
326742,
326743,
327151,
327695,
327841,
329735,
330088,
330090,
330091,
330851,
331593,
331595,
331596,
331597,
331797,
331853,
331854,
331855,
331856,
333017,
335490,
335678,
336520,
336596,
336597,
338445,
339823,
340009,
340065,
340066,
342089,
342090,
342091,
342092,
342095,
342096,
342097,
342098,
342115,
342164,
342295,
343767,
343930,
343951,
344891,
345205,
345206,
345216,
345584,
345585,
345586,
345588,
345590,
345591,
345592,
345593,
345677,
345679,
345712,
345728,
345738,
345761,
345868,
345878,
345879,
345880,
345881,
345882,
345884,
345900,
345973,
346124,
346362,
346372,
346373,
347365,
347558,
347567,
347568,
347570,
347571,
347584,
347627,
348067,
350545,
351984,
352189,
352738,
353542,
354415,
355177,
355188,
355803,
355808,
355817,
357679,
358737,
359440,
360564,
360773,
360974,
361507,
361534,
361537,
361578,
361617,
361619,
363005,
364457,
364597,
364598,
364600,
364601,
365906,
365917,
369381,
369383,
369825,
369867,
370334,
370809,
372346,
372507,
372673,
372678,
372709,
372732,
372744,
372804,
373653,
373654,
376307,
376309,
377134,
377769,
377975,
384166,
387271,
387345,
387351,
387353,
392816,
395611,
396618,
396725,
397369,
397533,
398262,
398920,
398921,
404143,
405456,
407093,
414290,
414294,
420802,
421525,
426338,
428380,
431604,
433217,
438574,
438575,
447067,
447081,
447110,
456372,
456373,
456374,
456375,
456376,
456377,
456378,
456380,
456381,
456383,
456384,
456385,
456386,
456387,
456388,
1214460,
1214462,
1214925,
1219013,
1219360,
1224907,
1225345,
1225767,
1227170,
1227609,
1228054,
1232985,
1233378,
1237706,
1240873,
1240880,
1241265,
1245684,
1245686,
1245703,
1249396,
1249485,
1249617,
1250310,
1259238,
1260043,
1267119,
1270270,
1280063,
1280922,
1285209,
1285212,
1287692,
1293378,
1295153,
},
["Cúspide em Destaque"] = {
92276,
},
["Golpes do Seril"] = {
92280,
},
["Evocar Espreitador da Estátua"] = {
92281,
},
["Explosão de Missão"] = {
92282,
96766,
134265,
},
["Marcar Rastreador de Missão de Habilidade de Classe de Elfo Noturno"] = {
92298,
},
["Parede de Fogo do Asa da Morte"] = {
92304,
},
["Provocação Grupal"] = {
92308,
356469,
},
["Asa da Morte Aparece"] = {
92313,
},
["Adoração Vinculada"] = {
92314,
},
["Pônei Inflável de Emergência"] = {
92317,
92335,
465122,
465123,
},
["Aura Jogador Evoca Camelo"] = {
92323,
},
["Evocar Camelo"] = {
92324,
},
["Evocar Soldado Morto"] = {
92336,
},
["Evocar Bruto Morto"] = {
92337,
},
["Evocar o Capitão"] = {
92338,
},
["Pegar Sementes de Estranguladoras"] = {
92339,
},
["Criar Gavinha Estrangulante Aleatória"] = {
92340,
},
["Evocar Cenarius"] = {
92347,
},
["Terreno Nefasto"] = {
92349,
},
["Forçar Lançamento de Evocar Cenarius"] = {
92352,
},
["Forçar Lançamento de Evocar Ciclone"] = {
92354,
},
["Transformar Carne"] = {
92365,
226562,
},
["Protegendo Alexstrasza"] = {
92367,
},
["Evocar Brann"] = {
92368,
268376,
268377,
285073,
},
["Aceitar O cerne da questão"] = {
92369,
},
["Orc Carregando um Caixote da Horda"] = {
92372,
},
["Raio da Vida"] = {
92374,
},
["Efeito de Ciclone"] = {
92377,
},
["Guiar Veículo de Magma"] = {
92378,
92379,
},
["+5k Protetores de Baradin"] = {
92385,
},
["-5k Protetores de Baradin"] = {
92386,
},
["Curando Ivveron"] = {
92388,
},
["Escudeiro de Guilda"] = {
92395,
92396,
},
["Arauto da Guilda"] = {
92397,
92398,
},
["Explosão de Vida"] = {
92402,
277667,
278564,
286276,
287472,
394139,
394144,
399226,
399230,
},
["Cosmético – Faíscas do Saque (3.00)"] = {
92406,
},
["Teleporte da Natureza de Tarindrella"] = {
92420,
},
["Magma Derretido"] = {
92424,
92425,
},
["Pegar Sementes de Tigela"] = {
92434,
},
["Cria um Saco de Tigela aleatório"] = {
92435,
},
["Armadilha de Magma Lançar para o Local"] = {
92438,
},
["Plantar Tigela"] = {
92440,
},
["Raios de Tigela"] = {
92441,
},
["Entrada de Cenarius Simulada"] = {
92444,
},
["Forçar Lançamento de Lançar Armadilha de Magma"] = {
92489,
},
["Gatilho de Pulso Sonar"] = {
92519,
},
["Transformação de Ysera"] = {
92540,
374106,
374110,
374113,
374114,
},
["Bomba Sonar"] = {
92553,
92557,
},
["Pesadelo Lento"] = {
92559,
},
["Aura de Pesadelo"] = {
92563,
92565,
92566,
92567,
92568,
},
["Envenenado"] = {
92564,
157564,
167407,
195479,
200752,
215302,
244526,
246086,
252936,
254137,
255317,
264783,
336564,
403252,
408072,
410714,
429926,
433700,
439903,
440299,
440327,
440330,
446849,
446852,
455209,
465605,
1218002,
1243452,
1266711,
},
["Cancelar Visão de Aura de Mod de Iverron"] = {
92570,
},
["Aura de Temporizador de Gatilho Falso de Área CSA"] = {
92571,
100340,
151266,
},
["Evocar Mordida da Natureza"] = {
92573,
},
["Estado de Canhão de Fogo Morto"] = {
92574,
},
["Missão - Quebrar Sincelo"] = {
92577,
},
["Portal para Andorhal"] = {
92580,
92581,
},
["Evocar Tortolla"] = {
92582,
},
["Cancelar a Aura de Pesadelo"] = {
92583,
},
["Cancelar a Aura de Pesadelo (Falagrum)"] = {
92584,
},
["Cancelar a Aura de Pesadelo (Helix)"] = {
92585,
},
["Cancelar a Aura de Pesadelo (Mecânico)"] = {
92586,
},
["Cancelar a Aura de Pesadelo (Rosnarrasga)"] = {
92587,
},
["Evocar Portal para Andorhal"] = {
92590,
92591,
},
["Foçar Lançamento Evocar Tortolla"] = {
92592,
},
["Borrifo Gigante"] = {
92593,
},
["Recomeçar"] = {
92595,
243865,
},
["Mana Recapturado"] = {
92596,
},
["Sonar de Agro"] = {
92599,
},
["Fim do Pesadelo"] = {
92603,
},
["Criar Abominação"] = {
92606,
},
["Destruir Escudo"] = {
92607,
138903,
},
["Sufocando"] = {
92608,
135442,
154026,
297806,
298037,
370021,
370610,
400226,
1294487,
1302703,
1307465,
},
["Cancelar Elixir de Pesadelo"] = {
92609,
},
["Caldeirão da Batalha"] = {
92612,
92635,
92643,
92645,
92649,
},
["Evocar Impositor"] = {
92616,
},
["Evocar Teurgo de Sangue"] = {
92617,
},
["Evocar Guarda Sombrio"] = {
92618,
},
["Talho Pelas Costas"] = {
92619,
159796,
206867,
},
["Mirando Talho Pelas Costas"] = {
92620,
},
["Seta de Fogo do Crepúsculo"] = {
92621,
},
["Lâminas Mortais"] = {
92622,
},
["As economias de uma vida: Morteiro Última Chance de Embarcar no Iate - Cobertura"] = {
92629,
},
["Morteiro Última Chance de Embarcar no Iate"] = {
92633,
},
["Grande Caldeirão da Batalha"] = {
92652,
92654,
92688,
92712,
},
["Aura Jogador Evocar Girocóptero"] = {
92675,
93052,
},
["Irritante"] = {
92677,
},
["Frasco de Batalha"] = {
92679,
},
["Explorador"] = {
92682,
},
["Perturbado!"] = {
92685,
},
["Crédito de Passeio Completo"] = {
92686,
},
["Explosão de Fúria"] = {
92700,
},
["Tudo e mais um pouco: Jogar Martelo da Tempestade"] = {
92705,
},
["Evocar Portal do Diabrete"] = {
92707,
},
["Evocar Míssil do Diabrete"] = {
92708,
92709,
},
["Visual de Mina Celeste"] = {
92710,
},
["Corrida de Dispersão"] = {
92711,
},
["Imbuído em Sombras"] = {
92716,
92749,
},
["Tentáculo Um"] = {
92718,
},
["Tentáculo Dois"] = {
92719,
},
["Gosmavil"] = {
92720,
92724,
92732,
92737,
92741,
},
["Negócio de Fogo"] = {
92733,
92742,
92743,
92744,
92745,
},
["Coisas Explosivas"] = {
92734,
},
["Motivação Ogra"] = {
92747,
},
["Trevas Engolfantes"] = {
92754,
92787,
},
["Criar Carcereiro Calmágua"] = {
92767,
},
["Plantar Bomba da Ricket"] = {
92786,
},
["Explosão da Formação de Cristal"] = {
92789,
},
["Evocar Cristal de Alabastro"] = {
92791,
},
["Neblina Sombria"] = {
92792,
102054,
126433,
126443,
},
["Canhão de Krazz"] = {
92793,
},
["Trocar Almas"] = {
92795,
312084,
312087,
312088,
347655,
386951,
399680,
},
["Proficiência em Prospecção"] = {
92806,
92807,
92808,
92809,
92810,
92811,
92812,
},
["Aura de Choque"] = {
92813,
},
["Seta de Choque"] = {
92814,
},
["Criar Bateria"] = {
92816,
},
["Evocar Cristal de Celestita"] = {
92817,
},
["Evocar Cristal de Ametista"] = {
92818,
},
["Evocar Cristal de Granada"] = {
92819,
},
["Som de Tique de Bomba"] = {
92825,
},
["Beber Garrafa Negra"] = {
92828,
},
["Arremessar Garrafa Negra"] = {
92831,
92837,
},
["Invis de Missão 23"] = {
92836,
},
["Tudo e mais um pouco: PNJ Atira Coisas - Caixa de Comida"] = {
92845,
},
["Tudo e mais um pouco: PNJ Atira Coisas - Célula de Combustível"] = {
92846,
},
["Tudo e mais um pouco: PNJ Atira Coisas - Lata de Jaka'Cola"] = {
92847,
},
["Tudo e mais um pouco: PNJ Atira Coisas - Pônei Aquático"] = {
92848,
},
["Tudo e mais um pouco: PNJ Atira Coisas - Pneu"] = {
92849,
},
["Fatiador do Crepúsculo"] = {
92851,
92852,
},
["Espionagem"] = {
92857,
1262722,
},
["Posicionar Obelisco"] = {
92862,
93023,
93024,
93030,
},
["Obelisco"] = {
92871,
1252098,
1252633,
},
["Maré de Romance"] = {
92895,
},
["Crazy Goggles"] = {
92906,
},
["Enviar Ping para Brann"] = {
92911,
},
["Bênção da Mãe da Vida"] = {
92916,
254042,
254097,
},
["Visgo Imbuído"] = {
92917,
},
["Golpe Finalizador"] = {
92918,
409931,
},
["Evocar Vandragão Rubro"] = {
92932,
105829,
},
["Talho Cruel"] = {
92933,
152043,
169783,
306694,
306695,
306697,
326835,
1232216,
},
["Soco Violento"] = {
92935,
},
["Crédito pela Escolta do Cascalho"] = {
92936,
},
["Calosidade"] = {
92937,
},
["Estocada de Rapieira"] = {
92945,
},
["Agente Mutagênico"] = {
92964,
93049,
176469,
176504,
178095,
178109,
},
["Enviar Ping para Brann 02"] = {
92992,
},
["Gatilho de Pontos de Vida"] = {
93006,
},
["Fissura do Crepúsculo"] = {
93010,
93017,
1251033,
1251034,
1251082,
1253649,
1253652,
1253726,
1254427,
1254428,
1272387,
1272395,
1272406,
1272413,
1272421,
1272424,
},
["Impacto de Fissura"] = {
93019,
329256,
329458,
329459,
335013,
355306,
355307,
355308,
362841,
},
["Estado do Impacto de Raio"] = {
93021,
},
["Posicionar Obeliscos"] = {
93025,
},
["Conclusão do Evento Salões Primordiais"] = {
93026,
},
["Teleportar Jogadores"] = {
93027,
239316,
239317,
248859,
248860,
306216,
306219,
320320,
320321,
},
["Evocar Sentinela do Crepúsculo"] = {
93029,
93034,
93035,
},
["Seta Fendente do Crepúsculo"] = {
93044,
},
["Miasma do Desespero"] = {
93045,
},
["Hálito da Peste"] = {
93050,
287537,
},
["Realidade Cambiante"] = {
93055,
},
["Teleporte de Vídeo"] = {
93065,
},
["Transformar em Câmera Invisível"] = {
93066,
},
["Boneco Traga Nossos Garotos De Volta"] = {
93072,
},
["Água de Eluna"] = {
93073,
},
["Poder dos Terranos"] = {
93074,
},
["Sussurro dos Djinns"] = {
93075,
},
["Segredos Tol'víricos"] = {
93076,
},
["Mapa dos Arquitetos"] = {
93077,
},
["Vingança dos Martelo Feroz"] = {
93078,
},
["Plano de Contingência dos Ferro Negro"] = {
93080,
},
["Lançar Aura de Missão"] = {
93081,
93216,
97328,
111623,
285139,
398575,
},
["Tacada Nerfante"] = {
93082,
},
["Chapéu de Pirata do Burgy Cordisnero"] = {
93083,
},
["Túnel para a Cidade de Umbraforja"] = {
93084,
93087,
},
["Túnel para o Domicílio"] = {
93085,
93088,
},
["Túnel para a Entrada"] = {
93086,
93089,
},
["Amarrado a uma Cadeira"] = {
93090,
},
["Chapéu Charmoso do Burgy Cordisnero"] = {
93095,
},
["Vida Renovada"] = {
93097,
345497,
},
["Ganhar Fertilizante"] = {
93100,
},
["Fertilizer"] = {
93101,
},
["Criar Fertilizante"] = {
93102,
},
["Vigor Juju"] = {
93150,
},
["Fúria Juju"] = {
93157,
},
["Congelamento de Juju"] = {
93164,
},
["Documentos do Crepúsculo"] = {
93167,
},
["Ventos Definhantes"] = {
93168,
},
["Cosmético – Atordoamento Permanente (Congelar Anim - outro)"] = {
93199,
110550,
},
["Abraço da Luz"] = {
93215,
95216,
239646,
247237,
253111,
253216,
412791,
452693,
1304508,
1304524,
1304525,
1304526,
1304529,
},
["Combater Moinhos"] = {
93224,
93225,
},
["Último Suspiro"] = {
93229,
129975,
180712,
183991,
183993,
270723,
277944,
322967,
322968,
356241,
1266500,
},
["Cabeça de Balde"] = {
93230,
},
["Impacto de Chute"] = {
93235,
},
["Animação de Dormus Segurando o Camelo"] = {
93237,
},
["Entranhas Vazando"] = {
93244,
},
["Chifre do Traidor"] = {
93248,
},
["Soco do Camelo"] = {
93249,
93252,
},
["Criar Obelisco"] = {
93253,
},
["Conclusão do Evento - Aliança"] = {
93268,
},
["Raiva de Domus"] = {
93269,
},
["Hunter Pet Exotic Marker (DND)"] = {
93273,
},
["Evocar Taylor"] = {
93274,
125942,
130522,
150556,
},
["Enviar Ping Corvo Guilneano"] = {
93275,
},
["Casco de Fogo"] = {
93276,
},
["Ventania Dilacerante"] = {
93277,
},
["Evocar Nazgrim"] = {
93300,
102498,
102948,
102954,
105974,
106181,
106192,
106409,
119719,
125717,
130962,
131468,
131592,
221766,
444252,
454392,
},
["Conclusão do Evento - Horda"] = {
93302,
},
["Vaporizar"] = {
93306,
171078,
},
["Invis de Missão do Fargo Flintlocke A"] = {
93307,
},
["Invis de Missão do Fargo Flintlocke B"] = {
93308,
},
["Flintlocke no Porto A (Prelúdio)"] = {
93309,
},
["Flintlocke no Porto B (Hidroplano)"] = {
93310,
},
["Kit de Animação - Orc Ferido"] = {
93314,
},
["Evocar Gatilho de Tentáculo Com Pontas"] = {
93315,
},
["Evocar Tentáculo Com Pontas"] = {
93316,
93317,
},
["Evocar Hidroplano do Flintlocke"] = {
93320,
},
["Evocar Táxi de Saída do Girocóptero"] = {
93323,
},
["Cosmetic - Stand Variation 1"] = {
93324,
},
["Draco de Arenito"] = {
93326,
},
["Sepultar"] = {
93327,
218142,
267702,
267707,
271555,
271556,
271569,
},
["Frasco das Areias"] = {
93328,
},
["Rugido de Urso"] = {
93330,
},
["Giro Gélido"] = {
93331,
93340,
},
["Eclipse"] = {
93333,
289862,
289865,
289868,
289871,
434645,
442395,
442495,
463606,
463607,
464258,
1237690,
1237691,
1239669,
1244606,
1244607,
1244861,
1245079,
1251008,
1251013,
1251015,
},
["Mortalha Gélida"] = {
93335,
388716,
388717,
388858,
},
["Proteção em Combustão"] = {
93336,
},
["Campeão de Ramkahen"] = {
93337,
},
["Andar do Valentão"] = {
93338,
},
["Campeão da Harmonia Telúrica"] = {
93339,
},
["Campeão dos Guardiões de Hyjal"] = {
93341,
},
["Aura de Gatilho de Zuni Nível 1"] = {
93342,
},
["Queimadores Customizados"] = {
93346,
},
["Campeão de Therazane"] = {
93347,
},
["Represália Flamejante"] = {
93352,
},
["Efeito de Tesserato Aberto"] = {
93361,
},
["Campeão do Clã Martelo Feroz"] = {
93368,
},
["Arco Tesserato"] = {
93369,
105018,
105074,
},
["Desvanecer Sombrio"] = {
93371,
97710,
98819,
98894,
99989,
100025,
100039,
100046,
100047,
100139,
102687,
102846,
102852,
104363,
104948,
104982,
105129,
105278,
111015,
114426,
125471,
130411,
154008,
165407,
171505,
177484,
200621,
260099,
267543,
267544,
268065,
283894,
283895,
287160,
287221,
287934,
288141,
296001,
310198,
313007,
347845,
382682,
382683,
392153,
396550,
407836,
418973,
460120,
1227390,
1239421,
1241663,
1242630,
1256099,
1285146,
},
["Aura de Tempo do Apagão"] = {
93374,
},
["Controlar Demônio"] = {
93375,
93376,
},
["Ruptura do Crepúsculo"] = {
93377,
93378,
93379,
},
["Tocado pelo Frio"] = {
93381,
},
["Teleporte para o Novo Planalto do Crepúsculo Começar"] = {
93390,
},
["Fechar Tesserato"] = {
93392,
},
["Crashed Seaplane FX"] = {
93393,
},
["Efeito de Tesserato Fechado"] = {
93394,
},
["[DND] Love Heart - Generic"] = {
93397,
389296,
},
["Teleportar para Longe"] = {
93416,
1222981,
1222983,
},
["Paradigma da Virtude"] = {
93417,
93418,
},
["Atualizar Auras da Zona"] = {
93425,
305124,
306576,
344330,
407339,
},
["Arco Umbranse"] = {
93427,
},
["Estado Umbranse"] = {
93429,
},
["Eclipse Visual (Solar)"] = {
93430,
},
["Eclipse Visual (Lunar)"] = {
93431,
},
["Ataque Subterrâneo"] = {
93433,
95711,
95714,
361873,
},
["Meias de Bebê Enânico"] = {
93440,
},
["Colar com Pingente de Eluna"] = {
93441,
},
["Estilhaço de Madeira Petrificada"] = {
93442,
},
["Onicóforo Estranho"] = {
93443,
},
["Talher Sanguescalpo Fino"] = {
93444,
},
["Voltar para Haleh"] = {
93445,
},
["Reviver Morto-vivo"] = {
93446,
1311857,
1311860,
1314348,
1314357,
},
["Evocar Morto Reerguido"] = {
93447,
},
["Recebeu Instrução para Clicar com o Botão Direito"] = {
93450,
},
["Visual Livro Mão Secundária"] = {
93451,
},
["Mais preparativos: Criar Carcaça"] = {
93455,
},
["Transformação do Morto Reerguido"] = {
93460,
},
["XTzinho do Landro"] = {
93461,
93624,
},
["Cosmético - Disparar Arco"] = {
93465,
166682,
},
["Suspensão da Execução"] = {
93468,
93706,
96988,
97145,
254222,
},
["Cosmético - Disparar"] = {
93474,
},
["Canhão Antiguarnição"] = {
93478,
},
["Engolir"] = {
93489,
115054,
115056,
126924,
126925,
134554,
134555,
314488,
1262579,
1262581,
1262594,
1262595,
1262637,
},
["Algas"] = {
93490,
93491,
},
["Rastro"] = {
93494,
93495,
291938,
301152,
1325430,
1325551,
1325605,
},
["Cosmético - Arremesso de Machado"] = {
93496,
},
["Chuva de Bolhas"] = {
93497,
93498,
},
["Flamalgoz"] = {
93499,
93539,
},
["Fuga Marítima"] = {
93502,
93504,
},
["Barril de Eoin"] = {
93503,
},
["Conjurar Mistura de Gelo"] = {
93505,
},
["Barragem de Pistola"] = {
93520,
93557,
93558,
93564,
93566,
96343,
96344,
96345,
219848,
219849,
219990,
},
["Câmera de Canhão"] = {
93522,
},
["Evocar Grifo Possuído dos Moore"] = {
93523,
},
["Esmagador Carmesim"] = {
93524,
},
["Arremessar Cristal"] = {
93525,
93526,
179913,
193128,
219162,
335398,
408541,
408542,
408550,
},
["Tremor Carmesim"] = {
93528,
93529,
},
["Carga de Rubi"] = {
93531,
},
["Cortador de Xisto"] = {
93540,
},
["Escudo de Xisto"] = {
93541,
},
["Ruptura de Gelo"] = {
93548,
93549,
93552,
},
["Fúria da Revoada do Crepúsculo"] = {
93554,
},
["Forçar Lançamento de Câmera de Canhão"] = {
93555,
},
["Manto de Pedra"] = {
93561,
94965,
},
["Conjurar Toxina Misteriosa"] = {
93562,
93563,
93695,
},
["Explosão do Mecanismo"] = {
93569,
},
["Coagulante Tóxico"] = {
93572,
93599,
93617,
},
["Catalisador Tóxico"] = {
93573,
93594,
93607,
93689,
},
["Fúria das Areias"] = {
93574,
93575,
93576,
94941,
94946,
},
["Summon Frost Instruction Bunny"] = {
93577,
},
["Areias do Tempo"] = {
93578,
93579,
105215,
177570,
225124,
225720,
229333,
229457,
246822,
246874,
373770,
373771,
373921,
374224,
374228,
374334,
374844,
374845,
374847,
395153,
413525,
413566,
414914,
414915,
1247642,
1247667,
1247668,
1247699,
1254697,
},
["Salvem as Tartarugas: Kit de Anim de Tartaruga"] = {
93588,
},
["Salvem as Tartarugas: Evocar Tartaruga Capturada"] = {
93591,
},
["Dillogedom"] = {
93592,
93595,
93596,
},
["Soltar Tartaruga"] = {
93593,
},
["Visual de Pistolas Passivo"] = {
93597,
},
["Investida Com Pontas"] = {
93598,
},
["Enrolar-se"] = {
93600,
},
["Summon Fire Instruction Bunny"] = {
93601,
},
["Summon Shadow Instruction Bunny"] = {
93602,
},
["Summon Arcane Instruction Bunny"] = {
93603,
},
["Chutar Tartaruga"] = {
93604,
},
["Onda de Choque Massiva"] = {
93610,
93760,
148810,
148815,
314191,
314193,
340134,
},
["Olhar Mesmerizante"] = {
93620,
94662,
94663,
94664,
94682,
96137,
},
["Draco Mosqueado"] = {
93623,
},
["Balas Amaldiçoadas"] = {
93629,
},
["Fogueira Sinistra"] = {
93636,
},
["Aniquilador Kor'kron"] = {
93644,
},
["Siga com a Caravana da Sullah"] = {
93649,
},
["Marcha Nupcial"] = {
93653,
93715,
},
["Recompor Carne Podre"] = {
93654,
},
["Totalmente Coagulado!"] = {
93660,
},
["Evento Duas tendas Cumprido"] = {
93684,
},
["Golpe Maléfico"] = {
93685,
},
["Escudo do Pérfido"] = {
93693,
93722,
196186,
196187,
},
["Invisibilidade de Missão Genérica 29 (Veículo)"] = {
93696,
},
["Conjurar Mistura Venenosa"] = {
93697,
},
["Evocar Carniçais Sedentos de Sangue"] = {
93707,
93709,
93714,
93727,
},
["Projétil Retalhador, PNJ"] = {
93724,
},
["Projétil Destruidor, PNJ"] = {
93725,
},
["Teleporte para a Barreira do Inferno"] = {
93726,
93733,
},
["Pisada de Terremoto"] = {
93738,
},
["Sr. Fofinho"] = {
93739,
93748,
},
["Carne-seca"] = {
93741,
},
["Pergaminho Rúnico do Poder"] = {
93743,
},
["Salto do Sr. Fofinho"] = {
93746,
},
["Glória de Lanque"] = {
93749,
},
["Estado da Ovelha Explosiva"] = {
93751,
},
["Esmagamento com Pedregulho"] = {
93752,
93754,
96834,
107596,
107597,
107629,
148780,
149411,
149420,
176228,
275680,
357697,
},
["Jaula de Pigmeus de Sullah"] = {
93753,
},
["Garracéu"] = {
93756,
},
["Forma de Arcanjo Negro"] = {
93757,
93766,
},
["Arnês de Camelo"] = {
93759,
},
["Punho de Cho'gall"] = {
93764,
},
["Isca de Hiena"] = {
93770,
},
["Equalizar Ponto de Vista"] = {
93773,
},
["Invocação de Gelo"] = {
93780,
93781,
93782,
},
["Conjurar Caneco Imbuído"] = {
93785,
},
["Invocação do Ar"] = {
93786,
93787,
93788,
},
["Invocação da Terra"] = {
93789,
93790,
93792,
},
["Almofada"] = {
93791,
},
["Caneco Imbuído"] = {
93793,
},
["Mulso Abençoado"] = {
93794,
},
["Campeão de Ventobravo"] = {
93795,
},
["Invocação da Sombra"] = {
93796,
93797,
93798,
},
["Tocar Tambores Presa do Dragão"] = {
93800,
},
["Soprar Berrante Martelo Feroz"] = {
93801,
},
["Rasante Desmontante"] = {
93802,
},
["Enviar Ping de Dragões de Pedra me Desmontaram"] = {
93803,
},
["Aura de Enviar Ping de Dragões de Pedra me Desmontaram"] = {
93804,
},
["Campeão de Altaforja"] = {
93805,
},
["Campeão de Darnassus"] = {
93806,
},
["Pular para Dracos!"] = {
93807,
93808,
},
["Gerador de Arco-íris"] = {
93809,
95224,
203534,
219585,
1280276,
},
["Calamidade"] = {
93810,
93812,
124845,
143491,
143493,
143544,
241611,
356624,
356649,
361682,
361683,
361684,
361688,
361693,
361852,
361854,
365070,
365071,
372290,
372299,
412822,
412823,
412824,
412825,
412826,
412827,
1242495,
},
["Campeão da Exodar"] = {
93811,
},
["Mosca-lume Pequeno"] = {
93813,
},
["Bolhas"] = {
93815,
168922,
411145,
411168,
411169,
421484,
437600,
452485,
463209,
463233,
},
["Campeão de Guilnéas"] = {
93816,
},
["Lambreta, a lesma"] = {
93817,
},
["Lagartizo"] = {
93818,
},
["Campeão de Gnomeregan"] = {
93821,
},
["Girassol Cantante"] = {
93823,
},
["Campeão de Orgrimmar"] = {
93825,
},
["Campeão Lançanegra"] = {
93827,
},
["Campeão de Luaprata"] = {
93828,
},
["Campeão Borraquilha"] = {
93830,
},
["Bênção de Cho'gall"] = {
93835,
94491,
},
["Lanterna Encantada"] = {
93836,
93841,
},
["Lâmpada Mágica"] = {
93837,
93843,
},
["Geodo de Elemêntio"] = {
93838,
},
["Esmagar Cogumelos"] = {
93839,
},
["Pisar Cogumelos"] = {
93840,
},
["Rir dos Cogumelos"] = {
93842,
},
["Potencialização Profana"] = {
93844,
},
["Provocar os Cogumelos"] = {
93845,
},
["Chorar para os Cogumelos"] = {
93846,
},
["Fugir dos Cogumelos"] = {
93847,
},
["Atacar Cogumelos"] = {
93848,
},
["Pular nos Cogumelos"] = {
93849,
},
["Explodir Cogumelos"] = {
93850,
},
["Amassar Cogumelos"] = {
93851,
},
["Palavra da Vergonha"] = {
93852,
},
["Cosmético - Aura de Fantasma Multicolorida"] = {
93853,
},
["Evocar Espírito Worgen"] = {
93857,
1217421,
},
["Evoca o espírito de Odo, o Vigia Cego"] = {
93858,
93859,
93860,
93864,
},
["Atualizar Auras da Zona e Mudança de Fase"] = {
93862,
105318,
105815,
108387,
120004,
129394,
225956,
},
["DGK String Placeholder"] = {
93865,
93866,
93867,
93868,
93869,
93870,
93871,
93872,
93873,
93874,
93875,
93876,
93877,
93878,
93879,
93880,
93881,
93882,
93883,
93884,
93885,
93886,
93887,
93888,
93889,
93890,
93891,
93892,
93893,
93894,
},
["Evoca o espírito de Nandos, o Mestre de Lobos"] = {
93895,
93896,
93897,
93899,
},
["Dummy Self"] = {
93898,
93901,
93902,
93903,
93904,
93905,
93906,
93907,
93908,
93909,
93910,
93911,
93912,
93913,
93915,
93916,
93917,
93918,
93919,
163887,
182735,
187439,
187686,
294870,
},
["AODR: Teleporte para Monte Candente"] = {
93900,
},
["Ímpeto Espectral"] = {
93914,
195986,
195996,
197852,
197853,
},
["Evoca o espírito de Garraguda, o Açougueiro"] = {
93921,
93922,
93923,
93924,
},
["Evocar Espírito de Rethilgore"] = {
93925,
93926,
93927,
93929,
1217422,
1217425,
1217440,
1217443,
},
["Devastação Espectral"] = {
93928,
93930,
},
["Tragada de Guerra"] = {
93935,
},
["Aura de Conclusão da Ignição"] = {
93939,
},
["Teleporta o jogador para o Harrison"] = {
93943,
},
["Lançamento Reverso de Montaria S2 (CRIADOR DE DEMÔNIOS)"] = {
93945,
101335,
},
["Estado de Cálamo"] = {
93946,
},
["Sombras Cegantes"] = {
93952,
},
["Véu Amaldiçoado"] = {
93956,
},
["Enraizar a Si Mesmo"] = {
93960,
106649,
106741,
106822,
110521,
112080,
149633,
194215,
265650,
281509,
314828,
337501,
342974,
355868,
364535,
383027,
414666,
433955,
447431,
468674,
1222990,
1291369,
},
["Rosnado de Zumbi"] = {
93961,
},
["Rosnado de Carniçal"] = {
93962,
},
["Rosnado de Abominação"] = {
93963,
},
["Rosnado do Chefe"] = {
93965,
},
["Super Rosnado de Zumbi"] = {
93966,
},
["Luz do Sol"] = {
93968,
202918,
},
["Lawnmower Startup Sound (DND)"] = {
93969,
},
["Sunflower (DND)"] = {
93971,
},
["Singing Sunflower (DND)"] = {
93972,
},
["Evocar Schnottz"] = {
93979,
94395,
},
["Evocar Emissário Ameaçador 00"] = {
93980,
},
["Evocar Emissário Ameaçador 01"] = {
93981,
94333,
},
["Inicializar Esquadrão de fuzilamento"] = {
93984,
},
["Esmagar Crânio"] = {
93985,
106839,
129111,
142657,
221514,
259478,
292596,
292598,
292599,
314330,
},
["Atualizar Fase CRIADOR DE DEMÔNIOS"] = {
93997,
},
["Enviar Ping para todos Atores"] = {
93999,
97412,
},
["Fumaça de Dragão"] = {
94004,
},
["Aura de Transformação de Dragão"] = {
94008,
94094,
},
["Descansar"] = {
94019,
103959,
126364,
129985,
368841,
427525,
427560,
430202,
},
["Raio-corda do Harrison 01"] = {
94020,
},
["Raio-corda do Harrison 02"] = {
94021,
},
["Evocar Veículo de Balanço do Harrison"] = {
94023,
},
["Lançamento Reverso de Montaria Assento 1 (ALVO ATUAL)"] = {
94024,
212965,
325860,
},
["Highlight (DND)"] = {
94025,
},
["Estado da Colmeia de Abelhas"] = {
94029,
},
["Rocknut Highlight (DND)"] = {
94030,
},
["Evocar Veículo de Repulsão de Schnottz"] = {
94031,
},
["Sunflower Highlight (DND)"] = {
94032,
},
["Quest Kill Credit (DND)"] = {
94033,
94035,
94036,
94040,
125192,
125253,
127427,
127428,
127429,
127430,
127431,
127432,
127453,
127472,
140169,
176806,
176814,
176815,
176816,
176817,
176818,
176819,
176820,
},
["Jogar Arma do Schnottz"] = {
94039,
},
["Vestimentas da Lady Lala"] = {
94048,
},
["Inicializar Alerta de Segurança"] = {
94054,
},
["Evocar Cena do Jogador"] = {
94057,
94135,
94196,
94240,
94280,
94543,
94595,
},
["Summon Camera Target Bunny"] = {
94059,
94143,
94192,
},
["Evocar Feitor"] = {
94060,
},
["Visão de Aura Modificada, Missão Específica para a Zona 02"] = {
94062,
},
["Aura de Fase de Alerta de Segurança"] = {
94063,
},
["Abelhas!"] = {
94064,
189909,
426710,
428753,
441135,
441137,
441185,
442054,
1255243,
},
["Lançamento Reverso de Montaria S4 (CRIADOR DE DEMÔNIOS)"] = {
94065,
98816,
},
["Mortezinho"] = {
94070,
},
["Evocar Elite 01"] = {
94071,
},
["Evocar Cena do Jogador 02"] = {
94072,
},
["Enviar Ping para Myzerian"] = {
94076,
},
["Evocar Myzerian"] = {
94080,
94153,
},
["Crédito pela Conquista de Fica frio"] = {
94119,
},
["Táxi Bicoafiado - Jintha'Alor para Acampamento"] = {
94120,
},
["Batendo em Você (15 segundos)"] = {
94131,
94132,
},
["Inicializar Explosão do Obelisco"] = {
94133,
},
["Shoot [TXT - Do not localize]"] = {
94142,
},
["Falha na Conquista"] = {
94148,
132688,
278726,
1306394,
},
["Summon Twilight Fiend Summon"] = {
94149,
},
["Summon Twilight Fiend Periodic Trigger"] = {
94150,
},
["Tremer Câmera - Criador de Demônios"] = {
94157,
},
["Campeão do Clã Presa do Dragão"] = {
94158,
},
["Frasco de Água Corrente"] = {
94160,
94162,
105693,
},
["Cancelar Mensageiro do Juízo Final"] = {
94161,
},
["Criar Fogo Elemental para a Alma"] = {
94163,
},
["Criar O Que o Fim..."] = {
94164,
},
["Criar Como Encontrar Segurança e Consolo..."] = {
94166,
},
["Forçar Lançamento de Criar Fogo Elemental para a Alma"] = {
94167,
},
["Forçar Lançamento Criar O Que o Fim..."] = {
94168,
},
["Forçar Lançamento Criar Como Encontrar Segurança e Consolo..."] = {
94169,
},
["Agarrar Neptulon"] = {
94170,
94171,
},
["Explosão (Fogo) (Enorme)"] = {
94174,
},
["Summon Explosion Bunny 07"] = {
94178,
},
["Summon Explosion Bunny 08"] = {
94179,
},
["Summon Explosion Bunny 09"] = {
94180,
},
["Summon Explosion Bunny 10"] = {
94181,
},
["Summon Explosion Bunny 11"] = {
94182,
},
["Detecção de Invisibilidade de Missão 23 ESPECIAL"] = {
94184,
},
["Cancelar Ver Invis 23"] = {
94185,
},
["Teleportar a Arthas"] = {
94187,
},
["Inicializar Um Schnottz ou outro"] = {
94188,
},
["Apagão de Chão dos Krazzodutos"] = {
94191,
},
["Summon Zeppelin Camera Bunny"] = {
94193,
},
["Evocar Zepelim de Represália"] = {
94194,
},
["Temporizador de Aura de Zepelim de Represália"] = {
94195,
},
["Aura Visual de Zepelim"] = {
94197,
},
["Evocar Espírito Lupino"] = {
94199,
},
["Evocar Cena do Jogador 01"] = {
94202,
},
["Determinação Aquilina"] = {
94203,
},
["Lunge Animation [INTERNAL ONLY]"] = {
94204,
},
["Attack Animation [INTERNAL ONLY][Loud]"] = {
94205,
},
["Céu crepuscular: Som de Partida do Motor"] = {
94206,
},
["Estado de Expressão - Queda"] = {
94208,
},
["Céu crepuscular: Loop de Som do Motor"] = {
94209,
},
["Céu crepuscular: Loop de Som do Motor - Zep 2"] = {
94212,
},
["Céu crepuscular: Loop de Som do Motor - Zep 3"] = {
94213,
},
["Grow"] = {
94214,
120782,
},
["Cancel Wedding Auras"] = {
94216,
},
["Céu crepuscular: Loop de Som do Esquadrão Principal"] = {
94217,
},
["Mochila Lança-chamas do Phábio"] = {
94218,
},
["Céu crepuscular: Som do Esquadrão Principal Afastando-se"] = {
94219,
},
["Céu crepuscular: Loop de Som do Esquadrão Esquerdo"] = {
94220,
},
["Céu crepuscular: Loop de Som do Esquadrão Direito"] = {
94221,
},
["Invisibilidade de Missão Genérica 26"] = {
94222,
},
["Invisibilidade de Missão Genérica 25"] = {
94223,
},
["Invisibilidade de Missão Genérica 24"] = {
94224,
},
["Céu crepuscular: Loop de Som Ambiente do Zep"] = {
94225,
},
["Ver Invis de Missão 26"] = {
94226,
},
["Ver Invis de Missão 27"] = {
94227,
123317,
},
["Ver Invis de Missão 28"] = {
94228,
},
["Ver Calen no Círculo da Vida [USO INTERNO]"] = {
94231,
},
["Summon Calen [INTERNAL ONLY]"] = {
94232,
94327,
95196,
},
["Evocar Grifo do Barbarruiva Possuído, Saída do Chefe"] = {
94234,
},
["Forçar Lançamento de Saída de Servias Ventorror"] = {
94235,
},
["Sentinel's Game: Bunny Beam"] = {
94236,
},
["Inicializar Vou fazer isso na mão"] = {
94237,
},
["Expressão do Chefe do Martelo da Tempestade Carregado"] = {
94241,
},
["Alvo de Evocar Câmera"] = {
94242,
101900,
108992,
109917,
},
["Evocar Câmera do Evento Funeral [INTERNO]"] = {
94244,
},
["Gilneas Funeral Custom Ride [INTERNAL]"] = {
94245,
},
["Summon Genn [INTERNAL]"] = {
94246,
},
["Forcecast Summon Genn [INTERNAL]"] = {
94247,
},
["Ver Invis 25"] = {
94248,
97039,
97041,
109242,
109249,
},
["Gilneas Funeral Camera Channel - LAB [INTERNAL]"] = {
94251,
},
["Summon Crowley [INTERNAL]"] = {
94252,
},
["Forcecast Summon Crowley [INTERNAL]"] = {
94253,
},
["Summon Lorna [INTERNAL]"] = {
94254,
},
["Forcecast Summon Lorna [INTERNAL]"] = {
94255,
},
["Summon Clone [INTERNAL]"] = {
94256,
},
["Forcecast Summon Clone [INTERNAL]"] = {
94257,
},
["Pequena Ameaça em Direção à Emboscadores"] = {
94258,
},
["Funeral Exit Spell [INTERNAL]"] = {
94260,
},
["Evocar Resplendor do Sol [INTERNO]"] = {
94261,
},
["Evocar Luta Vídeo [USO INTERNO]"] = {
94263,
},
["Estado do Altar das Sombras"] = {
94265,
},
["Aura de Guardião Pinavil"] = {
94266,
},
["Templo de Uldum Inicializar"] = {
94267,
},
["Céu crepuscular: Som de Partida do Motor Fora de Controle"] = {
94268,
},
["Estado do Altar do Ar"] = {
94269,
},
["Estado do Altar das Chamas"] = {
94271,
},
["Estado do Altar do Gelo"] = {
94272,
},
["Céu crepuscular: Som de Explosão"] = {
94274,
},
["Estado do Altar da Terra"] = {
94275,
},
["Céu crepuscular: Loop de Som do Motor Fora de Controle"] = {
94277,
},
["Céu crepuscular: Loop de Som do Klaxon"] = {
94278,
},
["Teleportar Câmera 02"] = {
94287,
},
["Protetor dos Inocentes"] = {
94289,
},
["Céu crepuscular: Som de Ataque de Dragão"] = {
94290,
},
["Teleportar Ator"] = {
94291,
},
["Céu crepuscular: Som do Agro do Asa da Morte"] = {
94292,
},
["Forma Alterada"] = {
94293,
97709,
},
["Summon Camera Target Bunny [INTERNAL ONLY]"] = {
94295,
},
["Porto Gélido"] = {
94296,
},
["Porto Aéreo"] = {
94298,
},
["Porto de Fogo"] = {
94299,
},
["Porto de Terra"] = {
94300,
},
["Teleport to Cutscene [INTERNAL ONLY]"] = {
94301,
},
["Ver o Baú e Schnottz"] = {
94304,
},
["Absorb Essence <DND>"] = {
94306,
},
["Céu crepuscular: Som de Dragão Atacando Zepelim"] = {
94308,
94309,
},
["Visual de Orbe Dourado"] = {
94316,
},
["Create Slitherblade Charm"] = {
94325,
},
["Create Slitherblade Trident"] = {
94326,
},
["Brilho do Baú, Grande"] = {
94329,
},
["Brilho do Baú"] = {
94330,
},
["Evocar Balão de Schnottz"] = {
94332,
},
["Evocar Emissário Ameaçador 02"] = {
94334,
},
["Deathwing Aflame [INTERNAL ONLY]"] = {
94341,
},
["Summon Alexstrasza [INTERNAL ONLY]"] = {
94344,
95195,
},
["Forçar Lançamento Mudança de Fase 2: Intro Caverna, Próprio"] = {
94346,
},
["Cancelar Visão Espiritual, Próprio"] = {
94347,
},
["Mirror Image Aura [INTERNAL ONLY]"] = {
94348,
},
["Evocar Cópia de Draco [USO INTERNO]"] = {
94350,
},
["Evocar Dublê de Jogador [USO INTERNO]"] = {
94351,
},
["Summon Brann Bunny"] = {
94352,
},
["Guiar Veículo - Missão Barco de Bonfilho"] = {
94354,
},
["Faíscas de Criatura (maiores)"] = {
94357,
},
["Crédito pela Morte do Trogg"] = {
94359,
},
["Crédito Pela Morte do Lacaio do Crepúsculo"] = {
94360,
},
["Forçar Lançamento do Crédito pela Morte do Trogg"] = {
94361,
},
["Voice Bubble Evocar Alexstrasza [USO INTERNO]"] = {
94362,
},
["Summon Cofffer Bunny"] = {
94363,
},
["Forçar Lançamento do Crédito Pela Morte do Lacaio do Crepúsculo"] = {
94364,
},
["<INTERNAL>Unlimited Potential: Cage"] = {
94365,
},
["<INTERNAL>Unlimited Potential: Boss Whisper to Tap List"] = {
94367,
},
["Estado de Banimento de Amarelo Largo"] = {
94368,
},
["Raio do Baú da Promessa"] = {
94392,
},
["Fade to Black - DGK [INTERNAL ONLY]"] = {
94394,
},
["<INTERNAL>Put it On: Reverse Cast Ride"] = {
94397,
},
["Criador Evoca Schnottz"] = {
94398,
},
["Evocar Draenei"] = {
94400,
},
["<INTERNAL>Skullcrusher the Mountain: Reverse Cast Ride"] = {
94422,
},
["Banir Estado Pequeno Amarelo"] = {
94424,
94602,
},
["<INTERNAL>Skullcrusher the Mountain: Fade to Black"] = {
94425,
},
["Baú Raio Morte"] = {
94426,
},
["Agrilhoar Camelo"] = {
94428,
},
["Wild Camel Master Script"] = {
94429,
},
["Despawn All Summons"] = {
94430,
110766,
129857,
},
["Captured Wild Camel"] = {
94431,
94432,
},
["Transformar Schnottz em Esqueleto"] = {
94433,
},
["Transformar Brann"] = {
94434,
},
["Camelo Selvagem Capturado"] = {
94435,
94436,
94437,
94438,
},
["Atualiza Mudança de Fase (Alvo Atual) e Aura de Zona (Criador de Demônios)"] = {
94440,
},
["Aura Ligada ao Discurso do Crepúsculo [INTERNO]"] = {
94441,
},
["Portal da Belonave"] = {
94442,
},
["Chegada dos Naarus - Evocar naaru"] = {
94443,
},
["Chegada dos Naarus - Evocar visual"] = {
94444,
},
["Evocar o Senhor da Guerra Krogg"] = {
94446,
},
["Impacto Colossal Asa da Morte [USO INTERNO]"] = {
94448,
},
["Criar Tabuletas da Terra"] = {
94449,
},
["Forçar Lançamento Criar Tabuletas da Terra"] = {
94450,
},
["Cria Tabuletas de Fogo"] = {
94451,
},
["Forçar Lançamento Criar Tabuletas de Fogo"] = {
94452,
},
["Evocar Mathias Shaw"] = {
94461,
},
["Campeão da Cidade Baixa"] = {
94462,
},
["Campeão do Penhasco do Trovão"] = {
94463,
},
["Forçar Lançamento Inspecionar Transeunte"] = {
94464,
},
["Brew Barrel Aura Canceller"] = {
94465,
},
["Atordoado de Joelhos (Quebra-crânios)"] = {
94469,
},
["Substituir a Veste do Recruta"] = {
94470,
},
["Life Blast [INTERNAL ONLY]"] = {
94471,
},
["Tentáculo Morto"] = {
94479,
},
["See Alexstrasza at Grim Batol [INTERNAL ONLY]"] = {
94480,
},
["Ulthok VO"] = {
94481,
94483,
94484,
},
["I am a Worgen Minecart [INTERNAL ONLY]"] = {
94489,
},
["Guiar Veículo: Tentáculo de Iso'rath"] = {
94496,
},
["Destruir Veste do Recruta"] = {
94497,
},
["Forçar Lançamento de Agarrar Tentáculo de Iso'rath"] = {
94498,
},
["Tentáculo de Iso'rath Caminho de Saída"] = {
94499,
},
["Forçar Lançamento de Tentáculo de Iso'rath Saída"] = {
94500,
},
["Evocar Berrante Martelo Feroz"] = {
94502,
},
["Visual de Ativação do Baú"] = {
94503,
},
["Play Gilneas Finale C [INTERNAL]"] = {
94504,
},
["Play Gilneas Finale D [INTERNAL]"] = {
94505,
},
["Play Gilneas Finale E [INTERNAL]"] = {
94506,
},
["Ride Vehicle"] = {
94507,
94586,
102717,
103030,
108699,
121302,
127740,
256857,
256881,
256929,
257799,
257816,
260342,
268221,
273368,
275201,
275701,
276783,
276788,
276789,
276796,
276799,
276801,
278246,
278445,
278448,
278449,
278450,
278452,
279845,
279846,
280415,
280472,
280929,
280930,
282828,
283406,
283807,
283851,
283852,
283853,
283854,
284609,
285832,
289030,
289080,
289085,
289086,
289087,
289331,
289332,
290169,
307344,
368031,
},
["Play Hyjal Intro Flight A [INTERNAL]"] = {
94508,
},
["Play Hyjal Intro Flight B [INTERNAL]"] = {
94509,
},
["Play Hyjal Intro Flight C [INTERNAL]"] = {
94510,
},
["Play Hyjal Intro Flight D [INTERNAL]"] = {
94511,
},
["Transformação de Robô de Combustível Verde"] = {
94513,
},
["Forçar Lançamento Aura de Queda de Iso'rath, Mestre"] = {
94515,
},
["Limpar Poça Tóxica (2)"] = {
94516,
},
["Fumaça - Corpo do Dragão"] = {
94523,
},
["Efeitos de Chão do Estômago do Tentáculo"] = {
94524,
},
["Desaparecimento de Topógrafa Goblin"] = {
94526,
},
["Beber Poção de Mana"] = {
94527,
},
["Cancelar Detecção: Zona de Invis de Missão 1"] = {
94529,
},
["Cancelar Detecção: Zona de Invis de Missão 2"] = {
94530,
},
["Cancelar Detecção: Zona de Invis de Missão 3"] = {
94531,
},
["Cancelar Detecção: Zona de Invis de Missão 4"] = {
94532,
},
["Saída Voluntária"] = {
94533,
94545,
97405,
97661,
97928,
98154,
102783,
},
["Update Phase Shift (Self) and Zone Aura (Demon Creator)"] = {
94535,
},
["Evocar Retalhador de Jock"] = {
94538,
},
["Summon Flare Bunny 01"] = {
94539,
},
["Summon Flare Bunny 02"] = {
94540,
},
["Summon Flare Bunny 03"] = {
94541,
},
["Inicializar Três se pelo ar"] = {
94542,
},
["Sinal de Fumaça do Jock"] = {
94544,
},
["Aura de Abandonar Missão"] = {
94547,
},
["Tiro Falho com Plasma!"] = {
94549,
},
["Mira da Luz Sagrada"] = {
94556,
},
["CLIQUE EM MIM"] = {
94557,
94558,
95514,
95527,
98702,
110468,
110469,
127931,
144833,
147479,
147481,
147483,
},
["Condensador Eletrostático"] = {
94559,
95703,
},
["Evocar Tambor Presa do Dragão"] = {
94560,
},
["Mira de Cura"] = {
94561,
},
["Aura Simulada"] = {
94562,
229674,
231051,
},
["Teleport to Uldum [INTERNAl]"] = {
94564,
},
["Teleport to Hyjal [INTERNAl]"] = {
94565,
},
["Generic Quest Invisibility Detection 5"] = {
94566,
},
["Generic Quest Invisibility Detection 6"] = {
94567,
},
["Generic Quest Invisibility Detection 7"] = {
94568,
},
["Generic Quest Invisibility Detection 8"] = {
94569,
},
["Generic Quest Invisibility Detection 9"] = {
94570,
},
["Iniciar Arca da Promessa"] = {
94571,
},
["Evocar Emissor de Laser ESQUERDO"] = {
94578,
},
["Evocar Emissor de Laser DIREITO"] = {
94579,
},
["Evocar Mira Laser"] = {
94581,
},
["[NP] Rocha"] = {
94590,
},
["[DND] Scissors"] = {
94591,
},
["[DND] Paper"] = {
94592,
},
["[NP] Vitória"] = {
94593,
},
["[NP] Avaliar"] = {
94594,
},
["[DND] Search"] = {
94596,
94597,
},
["[DND] Busy"] = {
94598,
},
["Estabelecer Rastreamento de Missão"] = {
94599,
},
["Raio do Titã para Baú"] = {
94600,
},
["Estado de Impacto Sagrado"] = {
94603,
},
["Aura de Abandonar Missão - O Baú da Promessa"] = {
94605,
},
["Morte? 2"] = {
94606,
},
["[DND] Paired Up"] = {
94608,
},
["PrepararDesarmado"] = {
94610,
258753,
331507,
331508,
1224866,
1231907,
},
["Evocar Draco de Pedra Jovem"] = {
94614,
},
["[DND] Evaluate"] = {
94615,
},
["Become Tapped by Target (1 dmg effect)"] = {
94619,
},
["Aeonaxx - Push Loot To Passenger"] = {
94621,
},
["Cancelar Visão de Aura Modificada de Morcego"] = {
94624,
},
["Repulsão de Demolidor do Pilar"] = {
94627,
},
["Incêndio Pré-início Periódico"] = {
94630,
},
["Quest Aggro Check - Forcecast [Internal]"] = {
94646,
},
["Quest Aggro Check [Internal]"] = {
94649,
},
["Evocação de Dragonete de Aeonaxx"] = {
94652,
},
["Animação de Queda de Aeonaxx"] = {
94653,
},
["Evocar Fogo"] = {
94655,
154731,
451245,
},
["Ataque do Asa da Morte Iminente"] = {
94656,
},
["Brilho Vermelho Silencioso"] = {
94657,
},
["Aura de Redução de Dano de Dragonete Aeonaxx"] = {
94658,
},
["Visual de Curto-circuito"] = {
94659,
},
["Voluntary Exit"] = {
94668,
},
["Timer Aura"] = {
94669,
94688,
114187,
},
["Teleport Player"] = {
94670,
},
["Despawn Expedition Event [INTERNAL]"] = {
94684,
},
["Conclusão de Camelos de reboque"] = {
94685,
},
["Águas da Vidência"] = {
94687,
},
["Dança da Espada"] = {
94690,
},
["Evocar Dançarinos da Espada"] = {
94691,
},
["ATAQUE-ME"] = {
94712,
94725,
},
["Maelstrom Movie"] = {
94713,
},
["Activate Movie Object"] = {
94714,
},
["Through the Dream Abandoned (INTERNAL)"] = {
94715,
},
["Rasgatripa de Elemêntio"] = {
94718,
},
["Cinematic Timer"] = {
94720,
},
["À sombra do destino Voragem"] = {
94721,
},
["Return Teleport Aura"] = {
94722,
},
["Teleportar Ventobravo"] = {
94723,
},
["Teleportar Orgrimmar"] = {
94724,
},
["Esmaga-mentes de Elemêntio Forjado"] = {
94732,
},
["Ozumat Special"] = {
94733,
},
["Abandon Script"] = {
94734,
95706,
},
["Desaparecimento das Mascotes"] = {
94735,
95704,
},
["Player Summon Sub - ALLIANCE"] = {
94736,
},
["Player Summon Sub - HORDE"] = {
94737,
},
["Explosão Ígnea (NP)"] = {
94738,
},
["Explosão Gélida (NP)"] = {
94739,
},
["Hydro Lance Cosmetic (DND)"] = {
94740,
},
["Evocar Espreitador Dentessangue [INTERNO]"] = {
94741,
},
["Forcecast Summon Bloodfang Stalker [INTERNAL]"] = {
94742,
},
["Sonho de Destruição"] = {
94743,
},
["Cura-espírito"] = {
94744,
317796,
327571,
346172,
},
["Necrosseda"] = {
94745,
},
["Power Torrent (DND)"] = {
94746,
},
["Hurricane (DND)"] = {
94747,
},
["Éter Eletrizado"] = {
94748,
},
["Submarine Sonar Sound"] = {
94758,
95526,
},
["See Fanny in Thundermar [INTERNAL ONLY]"] = {
94765,
},
["Ver Fanny em Kirthaven"] = {
94767,
},
["Efeito de Feitiço de Estatueta de Camelo"] = {
94793,
},
["Vazamento de Combustível de Foguete"] = {
94794,
},
["Transformar: Monte de Pó de Camelo"] = {
94799,
},
["Suicídio Empoeirado"] = {
94824,
114827,
},
["Tragada do Senhor do Fogo"] = {
94825,
94826,
},
["Forcecast Update Zone Auras (Passenger 1) [INTERNAL]"] = {
94828,
},
["Missile Impact"] = {
94829,
},
["Missile Impact 01"] = {
94830,
94887,
},
["Prarie Dog Soldier"] = {
94831,
},
["Rabbit Soldier"] = {
94833,
},
["Escape from the Lost City Exit Spell [INTERNAL]"] = {
94834,
347686,
},
["Mouse Soldier"] = {
94839,
},
["Wild Missile 01"] = {
94873,
},
["Speak to Fallen Spirit [INTERNAL]"] = {
94878,
94879,
},
["Missile Impact 02"] = {
94888,
},
["Wild Missile 02"] = {
94889,
},
["Missile Impact 03"] = {
94894,
},
["Wild Missile 03"] = {
94895,
},
["Missile Impact 04"] = {
94912,
},
["Wild Missile 04"] = {
94913,
},
["Missile Impact 05"] = {
94914,
},
["Wild Missile 05"] = {
94915,
},
["Missile Impact 06"] = {
94926,
},
["Wild Missile 06"] = {
94927,
},
["Exit Cutscene Early [Ally][Internal Only]"] = {
94940,
},
["Exit Cutscene Early [Horde][Internal Only]"] = {
94942,
},
["Despawn Spawn of Smolderos [INTERNAL]"] = {
94947,
},
["Escape from Cutscene [INTERNAL ONLY]"] = {
94952,
95484,
},
["[DND] Salto Heroico Cosmético (Dest)"] = {
94954,
},
["In Chains"] = {
94956,
},
["Teleporte (NP)"] = {
94962,
},
["Teleporte para Guarnição Baradin"] = {
94963,
},
["Alerta de Encerramento da Guarnição Baradin"] = {
94964,
},
["Forçar Lançamento Ver Aura Dormus"] = {
94966,
},
["Engenharia Descoberta (DND)"] = {
94979,
},
["Dwarf Carrying Sack of Herbs [INTERNAL ONLY]"] = {
94980,
},
["Azshara Event Credit [INTERNAL]"] = {
94981,
},
["Canalização de Raios com Impacto"] = {
94982,
},
["[DND] Vashj'ir Ghost"] = {
94993,
},
["See Tortolla's Camp [INTERNAL ONLY]"] = {
94997,
},
["Mira de Agarrar"] = {
94999,
},
["Limpar Alvos IA"] = {
95000,
100246,
136517,
},
["Herbouflage (DND)"] = {
95003,
95004,
},
["Morbidus Kill Credit [DND]"] = {
95006,
},
["Cosmético – Estado Alpha 50% (NP)"] = {
95008,
},
["Soul Mirror (DND)"] = {
95010,
95011,
},
["Fumaça Lenta do Fogo, ENORME"] = {
95034,
},
["Disfarce de Ovo"] = {
95035,
},
["Evocar Conservador da Colme'Ashi"] = {
95036,
},
["Gatilho de Evocação Genérico de Romo (Raio 0050)"] = {
95037,
},
["Visão Além do Alcance"] = {
95061,
110896,
110897,
201626,
238468,
311928,
319629,
},
["Teleporte (DND)"] = {
95063,
95064,
95065,
95115,
95116,
147465,
147467,
147468,
147469,
147470,
147471,
147472,
147473,
147475,
},
["[DND] Dismounting Shot"] = {
95163,
},
["Dragon to Humanoid Transform [INTERNAL ONLY]"] = {
95164,
},
["Aura de Desmontar Alvo"] = {
95167,
},
["Cancelar Consumição Extenuante"] = {
95170,
},
["Alexstreasza to Humanoid Transform Step 1 [INTERNAL ONLY]"] = {
95171,
},
["Alexstreasza to Humanoid Transform Step 2 [INTERNAL ONLY]"] = {
95174,
},
["Nahom Battle Camera Death Tracker [INTERNAL]"] = {
95182,
},
["Filho de Rhea"] = {
95185,
},
["Ride Hot Air Balloon"] = {
95187,
},
["Summon Player Stunt Double [INTERNAL ONLY]"] = {
95198,
},
["Teleporte Desligado do Trono dos Quatro Ventos"] = {
95200,
},
["Disabled Bastion of Twilight Teleport"] = {
95201,
},
["Disabled Blackwing Descent Teleport"] = {
95202,
},
["Irradiado (PNJ)"] = {
95205,
},
["Encolhedor do Tacachave"] = {
95227,
},
["Ovo Quebra"] = {
95228,
},
["Nahom Battlecamera Quest Failed [INTERNAL]"] = {
95231,
},
["Teleport Ozumat"] = {
95234,
},
["Cancel Nahom Death Tracker [INTERNAL]"] = {
95236,
95749,
},
["[DND] Instance Check"] = {
95237,
},
["Lançamento Reverso de Montaria S5 (CRIADOR DE DEMÔNIOS)"] = {
95238,
},
["Lançamento Reverso de Montaria S6 (CRIADOR DE DEMÔNIOS)"] = {
95239,
},
["Guiar Veículo - Assento 6"] = {
95240,
},
["Calen to Humanoid Transform Step 1 [INTERNAL ONLY]"] = {
95241,
},
["Calen to Humanoid Transform Step 2 [INTERNAL ONLY]"] = {
95242,
},
["Visual de Submersão de Neptulon"] = {
95250,
},
["Feitiço de Crédito de Pista de Colme'Ashi"] = {
95266,
},
["Forçar Salto da Plataforma de Cascalho"] = {
95267,
95268,
},
["Forçar Forçar Salto da Plataforma de Cascalho"] = {
95269,
},
["[DND] Verificação de Instância M"] = {
95270,
},
["Summon Deathwing [INTERNAL ONLY]"] = {
95273,
},
["Hack de Ajudante 1"] = {
95278,
},
["Efeitos de Explosão de Asa da Morte [USO INTERNO]"] = {
95279,
},
["Aura de Explosão de Asa da Morte [USO INTERNO]"] = {
95281,
},
["Deathwing Transform to Dragon [INTERNAL ONLY]"] = {
95282,
},
["Deathwing Fire Effects [INTERNAL ONLY]"] = {
95292,
},
["Teleportador Base Visual"] = {
95293,
95299,
},
["Caixa-de-céu do Forte Cenariano <PH>"] = {
95294,
},
["Teleportador Ativo Visual"] = {
95296,
95298,
},
["See Deathwing's Fires [INTERNAL ONLY]"] = {
95297,
},
["Teleportar para Grande Salão"] = {
95300,
},
["Chains of Woe"] = {
95302,
95311,
95313,
95314,
95315,
},
["Teleportar para Capela"] = {
95303,
},
["Teleportar para Muralha"] = {
95304,
},
["Teleportar para Laboratório"] = {
95305,
},
["Ping Self [INTERNAL ONLY]"] = {
95306,
},
["Rename Voidwalker"] = {
95307,
},
["Rename Imp"] = {
95308,
},
["Rename Succubus"] = {
95309,
},
["Rename Felhunter"] = {
95310,
},
["Rename Felguard"] = {
95312,
},
["Quake"] = {
95317,
95318,
},
["Burrow Visual"] = {
95319,
202496,
},
["Ground Rupture"] = {
95321,
},
["Cooldown: Creature Special 1 (5s)"] = {
95323,
143813,
290733,
},
["The Skullcracker"] = {
95324,
95326,
},
["Cabeça Explode"] = {
95328,
98233,
98235,
},
["Camada Espessa de Ferrugem"] = {
95330,
},
["Elementium Bulwark"] = {
95331,
},
["Elementium Spike Shield"] = {
95333,
95334,
95336,
},
["Ground Slam"] = {
95338,
},
["Paralyze"] = {
95341,
95343,
95344,
},
["Rupture"] = {
95346,
95348,
},
["Shatter"] = {
95347,
},
["Forçar Lançamento de Investida do Crepúsculo"] = {
95357,
},
["Therazane Base"] = {
95366,
},
["Forte Cenariano - Apagão"] = {
95378,
},
["Mira da Investida do Crepúsculo"] = {
95385,
},
["Evocar Baú"] = {
95386,
101095,
106999,
178237,
178238,
178239,
},
["Summon Quicksilver Submersion Camera [INTERNAL]"] = {
95391,
},
["Visual de Emergir de Neptulon"] = {
95392,
},
["Purgação Arcana"] = {
95393,
},
["Purgação Arcana - Pulso de Ameaça"] = {
95394,
105169,
},
["Lançamento Reverso de Montaria S7 (CRIADOR DE DEMÔNIOS)"] = {
95395,
},
["Guiar Veículo - Assento 7"] = {
95396,
},
["Summon Millhouse [INTERNAL]"] = {
95397,
},
["Forcecast Summon Millhouse [INTERNAL]"] = {
95398,
},
["Summon Azil [INTERNAL]"] = {
95403,
},
["Forcecast Summon Azil [INTERNAL]"] = {
95404,
},
["Forcecast Summon Quicksilver Submersion Camera [INTERNAL]"] = {
95405,
},
["Morte do Canhão do Rosnarrasga"] = {
95408,
},
["Lava Bomb"] = {
95422,
},
["Conflagration"] = {
95427,
95460,
},
["Shadow Bolt"] = {
95440,
},
["Squeeze"] = {
95463,
},
["Deathwing Fireburst Effects [INTERNAL ONLY]"] = {
95470,
},
["Potente de Agilidade"] = {
95471,
},
["Avalanche (DND)"] = {
95472,
},
["See Deathwing's Fires 2 [INTERNAL ONLY]"] = {
95473,
},
["Música do Artilheiro de Cauda 01"] = {
95475,
},
["Música do Artilheiro de Cauda 02"] = {
95476,
},
["Missão Invis 5"] = {
95478,
332513,
},
["[DND] Hold Guild Pennant, Alliance"] = {
95479,
295077,
},
["[DND] Hold Guild Pennant, Horde"] = {
95480,
},
["Estômago do Devorador"] = {
95879,
},
["Humanoid to Dragon Transform [INTERNAL ONLY]"] = {
95481,
},
["Teleport from Cutscene [INTERNAL ONLY]"] = {
95482,
},
["See Lirastrasza at Circle of Life [INTERNAL ONLY]"] = {
95483,
},
["Enviar Ping Periscópio"] = {
95485,
},
["Periscópio"] = {
95486,
},
["Summon Periscope Bunny"] = {
95487,
},
["Inicializar Periscópio"] = {
95488,
},
["Teleportar (Submarino da Horda) - Criador de Demônios"] = {
95490,
},
["Gatilho de Descarga Elétrica"] = {
95499,
},
["Aura de Vapor"] = {
95503,
},
["+3 Mineração"] = {
95521,
},
["Disparo de Arma"] = {
95522,
188164,
},
["Reco-reco: exibir filme goblínico"] = {
95523,
},
["Aura de Conquista de Saltar"] = {
95529,
},
["Conquista de Salto Aplicar Aura"] = {
95531,
},
["Transformar: Marca de Calcinar"] = {
95533,
},
["Verificação de Conquista - Fungalofobia"] = {
95540,
},
["Limpar Verificação de Conquista - Fungalofobia"] = {
95541,
},
["Vingança de VanCleef"] = {
95542,
},
["Aura de Conquista de Rosnarrasga"] = {
95647,
},
["Remover Aura de Conquista de Rosnarrasga"] = {
95648,
},
["Aura de Conquista do Biscoito"] = {
95650,
},
["Remover Aura de Conquista do Biscoito"] = {
95651,
},
["Heartsong (DND)"] = {
95653,
},
["Feitiço de Conquista de Vanessa"] = {
95654,
},
["Impacto do Míssil"] = {
95658,
},
["Coluna de Luz"] = {
95660,
},
["Beber Todas as Garrafas"] = {
95662,
},
["Modificador de Velocidade de Montaria: Montaria Aquática Avançada"] = {
95664,
},
["Limpar Detecção de Invis"] = {
95670,
},
["A Marca Negra"] = {
95671,
},
["A Grande Onda"] = {
95672,
},
["Bênção de Aguanegra"] = {
95675,
},
["Ver Invis"] = {
95676,
},
["Limite de Fim de Medo Aumentado"] = {
95677,
},
["Vincular a Acidente da Diligência [INTERNO]"] = {
95679,
},
["Flame Breath [INTERNAL ONLY]"] = {
95681,
},
["Animação de Ataque DW [USO INTERNO][Com som]"] = {
95691,
},
["Flame Breath DW [INTERNAL ONLY]"] = {
95692,
},
["Lunge Animation DW [INTERNAL ONLY]"] = {
95693,
},
["Wound Animation DW [INTERNAL ONLY][Loud]"] = {
95694,
},
["Wound Animation [INTERNAL ONLY][Loud]"] = {
95695,
},
["Play Movie [INTERNAL]"] = {
95696,
},
["Poço Gravitacional Gnômico"] = {
95705,
},
["Inicilizar Baú da Promessa - da fofoca"] = {
95708,
},
["Mending (DND)"] = {
95709,
},
["Mira de Raios X"] = {
95712,
},
["Gnomish X-Ray (DND)"] = {
95713,
},
["Visual do Portal do Crepúsculo"] = {
95716,
},
["Summon Baited Black Drake Vehicle [INTERNAL ONLY]"] = {
95722,
},
["Emergency Fire Ward [INTERNAL ONLY]"] = {
95730,
},
["Reiniciar Combate"] = {
95732,
},
["Tornado de Aço Secundário"] = {
95738,
225307,
},
["Morte Instantânea Valiona"] = {
95741,
},
["Morte Instantânea Theralion"] = {
95742,
},
["Limpar Crédito pela Conquista"] = {
95745,
98840,
},
["Energia do Eclipse"] = {
95746,
},
["Player Summon Camera"] = {
95747,
},
["Battlecamera Threat [INTERNAL]"] = {
95748,
},
["Ressurreição com Pedra da Alma"] = {
95750,
152364,
},
["Despawn All Summons LAB [INTERNAL]"] = {
95752,
105886,
120115,
},
["Forcecast Despawn All Summons LAB [INTERNAL]"] = {
95753,
},
["Topázio Incandescente Obstinado"] = {
95754,
},
["Topázio Incandescente Luzidio"] = {
95755,
},
["Topázio Incandescente Resplandecente"] = {
95756,
},
["Learn Enable Worgen Altered Form [INTERNAl]"] = {
95758,
},
["Learn Darkflight [INTERNAL]"] = {
95759,
},
["Podium Invisibility [INTERNAL]"] = {
95761,
},
["Agonia e Tormento"] = {
95762,
},
["Teleporta para a Sala do Mastro"] = {
95770,
},
["Teleporte para a Fundição"] = {
95771,
},
["Teleportar para Navio"] = {
95772,
234580,
251381,
},
["Aura da Armação da Artilharia"] = {
95785,
},
["Lunisquito"] = {
95786,
95909,
243333,
243348,
244869,
247428,
247429,
},
["Ragnarinho"] = {
95787,
},
["Twilight Xplosion (DND)"] = {
95789,
},
["Twilight Xplosion Birth (DND)"] = {
95790,
},
["Absorver Essência <NP>"] = {
95792,
},
["Learning (DND)"] = {
95794,
},
["Blitzkrieg Initialize PREVENT SPELL 01"] = {
95795,
},
["Filhote de Coruscante Senta [DND]"] = {
95800,
},
["Moonkin Hatchling Dance [DND]"] = {
95801,
},
["[DND] LR"] = {
95802,
},
["[DND] LR 1"] = {
95803,
},
["[DND] LR 2"] = {
95804,
},
["[DND] Summon Basic Campfire"] = {
95811,
},
["Moonkin Hatchling Passive [DND]"] = {
95812,
},
["[DND] Despawn Basic Campfire"] = {
95813,
},
["Moonkin Hatchling Flower [DND]"] = {
95815,
},
["Verificador de Distância de Ventos, Reiniciar Verificação"] = {
95816,
},
["Respirador de Nazgrim"] = {
95819,
},
["Guiar Veículo Vashj'ir Horda"] = {
95820,
},
["Cho'gall Corrompido"] = {
95821,
},
["Flames (NP)"] = {
95823,
},
["Lava Visual (DND)"] = {
95824,
},
["Lançamento Reverso de Montaria Assento 1 (CRIADOR DE DEMÔNIOS) - COM RESPIRAÇÃO AQUÁTICA"] = {
95829,
},
["Guiar Veículo com Respiração Aquática"] = {
95830,
},
["Cancel Water Breathing"] = {
95831,
},
["Aura de Respiração Aquática do Veículo Vashj'ir"] = {
95833,
},
["Worgen Enabler Cheat [INTERNAl]"] = {
95834,
},
["Cancelar Respiração Aquática"] = {
95835,
},
["Evocar Golpe Duplo [USO INTERNO]"] = {
95837,
},
["Forçar Jogador a Lançamento Duplo [USO INTERNO]"] = {
95838,
},
["Detecção de Invisibilidade de Missão de Guilnéas - 10 min - 10 [INTERNAL]"] = {
95840,
},
["Smoke From Fire Slow (.3) [INTERNAL ONLY]"] = {
95843,
105104,
},
["Aura do Temporizador do Jorro d'Água"] = {
95844,
},
["Dark Scout Tracker [INTERNAL]"] = {
95845,
},
["Script de Entrar em Fase de Voo"] = {
95848,
},
["Aura da Fase - Cortassal e Tumba de Honra"] = {
95849,
},
["Aura de Fase - Espiral Imortal"] = {
95850,
},
["Killing Spree (DND)"] = {
95851,
101879,
101880,
101881,
101882,
110661,
110662,
140188,
140190,
140191,
140192,
},
["Limpador de Doce"] = {
95853,
},
["Chamar Chamas"] = {
95855,
},
["Teleport Player HORDE"] = {
95857,
},
["Atualizar Auras"] = {
95863,
140428,
},
["Abrindo Baú da Horda Afundado"] = {
95864,
},
["Pairar Sucatáver"] = {
95868,
},
["Raio em Garrafa"] = {
95870,
261636,
261642,
261644,
272696,
272697,
272698,
277659,
277660,
277661,
},
["Ímã de Meteoro"] = {
95871,
},
["Chamas Imortais"] = {
95872,
},
["Item - Efeito Secundário Taxa de Acerto Crítico - hw"] = {
95873,
},
["Palavras Calcinantes"] = {
95874,
223956,
235007,
235008,
},
["Desfibrilado"] = {
95875,
},
["Canção de La-la"] = {
95877,
},
["Relógio do Emissário"] = {
95880,
},
["Dádiva de Omarion"] = {
95881,
},
["Mandíbula de Sublorde"] = {
95882,
},
["Checagem de Queda da Cidade dos Neferset"] = {
95908,
},
["Cosmético  - Som do Anel Gélido"] = {
95910,
},
["O Maior Ovo de Todos os Tempos: Som do Mecafrango Parado"] = {
95913,
},
["O Maior Ovo de Todos os Tempos: Som do Ovo Parado"] = {
95914,
},
["Enviar Ping para Brann 03"] = {
95915,
},
["IA Lançar Evocar Lanque"] = {
95916,
},
["Feitiço de Teste HMC - Canalização de Mago Poderosa"] = {
95918,
},
["Cancel See Invis"] = {
95919,
},
["Criar Signo Escamazul"] = {
95921,
},
["Summon Test Pet"] = {
95925,
},
["Crédito de Mandando bala (Conquista)"] = {
95929,
},
["Reiniciar Mandando bala (Conquista)"] = {
95930,
},
["Blackout Instant"] = {
95941,
},
["Fade to Black"] = {
95942,
},
["Ataque com Garra"] = {
95948,
124839,
},
["Filhote de Sabre-do-inverno 1.25"] = {
95951,
},
["Filhote de Sabre-do-inverno 1.50"] = {
95952,
},
["Filhote de Sabre-do-inverno 1.75"] = {
95953,
},
["Pegar Filhote de Sabre-do-inverno"] = {
95954,
95955,
97178,
105245,
105246,
},
["Remover Aura de Negociador (Auto)"] = {
95956,
},
["Visual de Segurar Tocha"] = {
95957,
},
["Visual de Forçar Lançamento de Arremessar Tocha"] = {
95960,
},
["Agente Extintor"] = {
95964,
96022,
},
["Cancelar Aura de Voo com Paraquedas"] = {
95965,
},
["Enraivecido Recentemente"] = {
95966,
},
["Alimentar Filhote de Sabre-do-inverno"] = {
95968,
95994,
},
["Evocar Tigrinho de Hibérnia"] = {
95971,
},
["Aliviado"] = {
95987,
162410,
},
["Reverência pela Chama"] = {
95988,
},
["[DND] Forçar Lançamento - Reverência pela Chama"] = {
95989,
},
["Feitiço de Transformação em Worgen do Homem de Palha de Ventobravo"] = {
95999,
},
["Transformação em Worgen Guilneano – Masculino"] = {
96001,
},
["Transformação em Worgen Guilneano – Feminino"] = {
96002,
},
["Preparar para Lançamento"] = {
96003,
},
["Teleporte para Cidade Baixa"] = {
96005,
100027,
},
["Teleporte para Ventobravo"] = {
96006,
100028,
133568,
135384,
192757,
208514,
298252,
},
["Transformação em Worgen Genn Greymane"] = {
96008,
},
["Periódico de Aura de Filhote de Sabre-do-inverno"] = {
96009,
},
["[DND] Evento da Noturnália"] = {
96010,
},
["Aura de Filhote de Sabre-do-inverno"] = {
96011,
},
["Crédito de Escavação a Dominar"] = {
96012,
},
["Limpeza de Escavador"] = {
96013,
},
["Desaparecer Escavador"] = {
96015,
},
["Voltar para Casa"] = {
96017,
100030,
234229,
271747,
272495,
272496,
274249,
321572,
325738,
332639,
365638,
369282,
383151,
1225211,
1227883,
1227964,
},
["Aplicar Aura de Escavação em Filhote"] = {
96018,
},
["Cancelar Aura de Escavação em Filhote"] = {
96019,
},
["Evocar Noturnália"] = {
96020,
100042,
},
["Visual de Impacto de Bola de Neve (Grande)"] = {
96023,
},
["Bônus de Forçar Lançamento de Brasas da Horda"] = {
96025,
},
["Consulta de Missões de Coelho"] = {
96031,
},
["Lavando"] = {
96040,
305476,
1247051,
1284084,
},
["Atingido por Bomba Fedida"] = {
96041,
},
["+12 Pesca"] = {
96043,
},
["Renascimento nas Chamas"] = {
96047,
101363,
101378,
},
["Montar Brinquedo de Sabre-do-inverno"] = {
96048,
},
["Arremessar Brinquedo de Sabre-do-inverno"] = {
96059,
},
["Brinquedo de Sabre-do-inverno – Sinalizar para Filhote"] = {
96060,
},
["Desmontar Puf de Táxi (Cosmético)"] = {
96086,
},
["Alimentado"] = {
96087,
123803,
382496,
1310096,
},
["Ignimpacto Deimogorja"] = {
96088,
},
["Incinerar Homem de Palha"] = {
96090,
},
["Decreto da Dama Sombria"] = {
96092,
96165,
},
["Estado de Brinquedo de Sabre-do-inverno"] = {
96093,
},
["Procurar Crianças – Bote-as para correr"] = {
96094,
},
["Procurar Crianças"] = {
96095,
},
["Carregando Brinquedo de Sabre-do-inverno"] = {
96096,
},
["Sifonar Óleo"] = {
96106,
96107,
},
["Verificação de Aparecimento de Filhote de Sabre-do-inverno."] = {
96108,
},
["Contador Diário de Filhote de Sabre-do-inverno"] = {
96110,
},
["Crédito de Lançamento Forçado de Eliminar Auras e Crescimento"] = {
96111,
},
["Launch [INTERNAL]"] = {
96114,
},
["Gárgala"] = {
96116,
},
["[DND] Crédito de Lançar Bomba Fedida"] = {
96117,
},
["Coletar Cocos"] = {
96120,
},
["Teleportar para Fungimante"] = {
96121,
},
["Aggra Ping [INTERNAL]"] = {
96122,
},
["Forcecast Aggra Ping [INTERNAL]"] = {
96123,
},
["Acionar Dispositivo Salva-vidas"] = {
96125,
96132,
},
["Samuelson Abatido"] = {
96126,
},
["Focinhudo Escaldante"] = {
96133,
},
["Wrynn e Tônico"] = {
96145,
},
["Batida Engarrafada do Garrosh"] = {
96146,
},
["Garçom Disfarçado"] = {
96147,
},
["Aumento de Alcance das Raízes"] = {
96148,
},
["Guardião do Repouso das Serpes: Sopro Flamejante de Morte Instantânea"] = {
96150,
},
["Informação do Espião do Crepúsculo"] = {
96151,
},
["Acusar Convidado"] = {
96153,
},
["Furioso Atordoar"] = {
96154,
},
["Salvador do Ajudante"] = {
96159,
},
["Determinação de Greymane"] = {
96161,
96168,
},
["Forçar lançamento do Decreto da Dama Sombria 80-85"] = {
96164,
},
["Forçar lançamento do Decreto da Dama Sombria 1-79"] = {
96166,
},
["Crédito pela Morte de Aeosera"] = {
96167,
},
["Forçar Lançamento da Determinação de Greymane 1-79"] = {
96169,
},
["Forçar Lançamento da Determinação de Greymane 80-85"] = {
96170,
},
["Casca de Ovo Corrompido"] = {
96173,
},
["Gatilho Aprisionado [INTERNO]"] = {
96180,
},
["Base de Círculo de Fadas"] = {
96181,
},
["Dádiva do Coração"] = {
96184,
},
["Lançar [INTERNO]"] = {
96185,
},
["Sinos de Vento do Círculo de Fadas"] = {
96186,
},
["Canção do Dragão das Fadas"] = {
96187,
101485,
},
["Crédito pela Morte de Fungimante"] = {
96188,
},
["Rajada de Trenó"] = {
96194,
},
["Impacto de Trenó"] = {
96195,
},
["Teia de Vento Morto"] = {
96198,
96199,
},
["Sussurrar para o meu Controlador"] = {
96200,
},
["Entrei de gaiato no navio: Crédito (Trapaceando)"] = {
96202,
},
["Autógrafo do Garrosh"] = {
96205,
},
["Estado de Expressão - MontariaReclinada"] = {
96214,
},
["Alma de Diamante"] = {
96219,
},
["Evocar Tacafogo Lumenoide"] = {
96221,
},
["Trilha de Tacafogo"] = {
96222,
},
["Marcador de Velocidade de Corrida"] = {
96223,
},
["Efeito de Trilha de Tacafogo"] = {
96224,
},
["Forçar Reação Gelkis (EM SI)"] = {
96225,
},
["Esmeralda Onírica Vívida"] = {
96226,
},
["Começar Missão: Boas notícias... Más notícias"] = {
96232,
},
["Besouro de Estimação"] = {
96233,
},
["Cachorro de Estimação"] = {
96234,
},
["Raposa de Estimação"] = {
96235,
},
["Macaco de Estimação"] = {
96236,
},
["Aranha Xistosa de Estimação"] = {
96237,
},
["Limpeza de Lança Justa"] = {
96238,
},
["Crédito pela Morte 2 de Sub-caverna"] = {
96240,
},
["Forçar Lançamento de Mover Ocupantes da Horda para a Terra 2"] = {
96241,
},
["Arcano do Intelecto Feroz"] = {
96245,
},
["Arcano da Agilidade Feroz"] = {
96246,
},
["Arcano da Força Feroz"] = {
96247,
},
["Desaparecimento do Totem do Crepúsculo"] = {
96248,
},
["Inscrição Maior de Intelecto Feroz"] = {
96249,
},
["Inscrição Maior de Força Feroz"] = {
96250,
},
["Inscrição Maior de Agilidade Feroz"] = {
96251,
},
["Pedra Volátil do Alquimista"] = {
96252,
},
["Pedra de Azougue do Alquimista"] = {
96253,
},
["Pedra Vibrante do Alquimista"] = {
96254,
},
["Diamante Umbraspírito Ágil"] = {
96255,
},
["Diamante Umbraspírito Reverberante"] = {
96256,
},
["Diamante Umbraspírito Abrasador"] = {
96257,
},
["Evocar Nova Cadente"] = {
96260,
},
["Investida Enraizante"] = {
96273,
},
["Tremor de Câmera de Terremoto – Apenas Visto pelo Lançador"] = {
96274,
96275,
},
["Tempo Esgotado – Efeito de Corda"] = {
96276,
},
["Tempo Esgotado – Fugir"] = {
96277,
},
["Vagem de Sementino"] = {
96278,
},
["Estado de Bomba Cosmética de Vanessa"] = {
96280,
},
["Explosão de Pó"] = {
96283,
},
["+1 Pesca"] = {
96285,
},
["Linha de Pesca Reforçada"] = {
96286,
},
["Regeneração de Mana Zero"] = {
96301,
},
["Ver Centelhas do Zumbidor"] = {
96302,
},
["Filho de Tortolla"] = {
96303,
97984,
},
["Medalhão Assombrado de Kalytha"] = {
96312,
},
["Aplicar Invis de Missão Zona 10"] = {
96314,
},
["Evocar Barco Balde Sortudo"] = {
96315,
},
["Elixir de Ressurreição de Zanzil"] = {
96316,
96317,
96319,
96470,
},
["Crédito de Missão do Balde Sortudo"] = {
96318,
},
["Tol Barad – Escolta do Forte Farson – Conceder Crédito Horda2"] = {
96322,
},
["Tol Barad – Escolta do Forte Farson – Conceder Crédito Aliança2"] = {
96323,
},
["Fórmula da Queimadura de Gelo"] = {
96325,
96331,
96449,
96844,
},
["Gatilho do Balde Sortudo 01"] = {
96327,
},
["Tormento Tóxico"] = {
96328,
},
["Doença da Poção"] = {
96329,
},
["Pedra de Regresso do Herói"] = {
96333,
},
["Pedra de Regresso do Veterano"] = {
96334,
},
["Gás de Cemitério de Zanzil"] = {
96335,
96338,
96339,
},
["Imitação de Arma Nuclear"] = {
96336,
198728,
203000,
205189,
209840,
241704,
242018,
},
["Dardo Vodu"] = {
96346,
},
["Tônico Terrível"] = {
96348,
},
["Evocar Facilitador de Aceiro"] = {
96352,
},
["Aura do Portal de Hyjal"] = {
96353,
},
["Rédeas à Prova de Fogo"] = {
96354,
},
["[DND] Crédito de Missão - Homem de Palha"] = {
96355,
},
["Jogos de Guerra"] = {
96357,
},
["Criar Ovo de Hakkar"] = {
96358,
},
["Criar Pergaminho de Hakkar"] = {
96359,
},
["Evocar Veículo do Aceiro"] = {
96360,
},
["Caixote de Arqueologia"] = {
96362,
},
["Florescência de Chama"] = {
96375,
96376,
167351,
167353,
},
["Efeito de Portal: Gnomeregan"] = {
96380,
},
["Item - Caçador T11 4P Bônus"] = {
96411,
},
["Lágrimas de Sangue"] = {
96422,
96435,
96438,
96439,
96440,
},
["Açoite da Angústia"] = {
96423,
},
["Crédito pela Morte do Cérebro de Iso'rath"] = {
96428,
},
["Matança (DND)"] = {
96430,
109833,
143342,
148590,
},
["Barreira de Fogo (DND)"] = {
96431,
},
["Dente Quebrado"] = {
96432,
},
["Salto Térmico"] = {
96441,
96443,
98132,
98506,
98574,
98832,
101848,
101852,
},
["Sono Sombrio"] = {
96446,
},
["Tônico Tóxico"] = {
96454,
},
["Caldeirão Tóxico"] = {
96456,
},
["Onda de Agonia"] = {
96457,
96459,
96460,
96461,
96465,
96532,
96542,
98269,
98270,
346829,
346831,
},
["Bolsão Térmico"] = {
96463,
},
["Sussurros de Hethiss"] = {
96466,
96469,
},
["Evocar Fera Lodosa"] = {
96474,
},
["Vínculo Tóxico"] = {
96475,
96476,
96477,
96478,
1279357,
1279991,
1286190,
1309344,
},
["Trilhas Enlameadas Identificadas"] = {
96479,
},
["Aura do Sangrelorde"] = {
96480,
},
["Drenar Caldeirão Vermelho"] = {
96486,
},
["Drenar Caldeirão Verde"] = {
96487,
},
["Drenar Caldeirão Azul"] = {
96488,
},
["Explosão Tóxica"] = {
96489,
126330,
},
["Raptor Razzashi Armadurado"] = {
96491,
},
["Visual de Portal de Fogo"] = {
96495,
},
["Presença de Malorne"] = {
96498,
101376,
},
["Pantera Zulian Veloz"] = {
96499,
},
["Falcodrago Amani"] = {
96503,
},
["Salvem as Tartarugas: Filho de Tortolla ao Interagir"] = {
96504,
},
["Pilotar Motoca de Aluguel"] = {
96505,
},
["Alerta Pré-efeito de Ventos"] = {
96508,
},
["Sopro de Hethiss"] = {
96509,
96744,
96752,
96753,
},
["Sacola de Suprimentos"] = {
96510,
447392,
},
["Bênção do Deus-cobra"] = {
96512,
97019,
},
["Sementinha do Mal"] = {
96514,
},
["Poça de Lágrimas Acres"] = {
96515,
96520,
96521,
96754,
96755,
96756,
},
["Teleporte de Macambúzio"] = {
96522,
},
["Forçar lançamento da Flor Furiosa de Hyjal"] = {
96523,
},
["Visual da Flor Furiosa de Hyjal"] = {
96524,
},
["Efeito da Flor Furiosa de Hyjal"] = {
96525,
},
["Evocar Bala de Prata X-831"] = {
96526,
104960,
104966,
104969,
104970,
105042,
},
["Cosmético - Visual de Raízes Enredantes (Grande, Instantâneo)"] = {
96527,
},
["Santuário de Bethekk"] = {
96528,
},
["Estado de Visual de Bolsão Térmico"] = {
96529,
},
["Despertar Primevo"] = {
96530,
96892,
1250701,
},
["Fúria dos Anciãos"] = {
96531,
96896,
},
["Olhos de Cobra"] = {
96533,
141967,
275846,
275858,
275863,
},
["Totem de Veneno"] = {
96534,
},
["4.1 - Fase de Evento ZG"] = {
96535,
98688,
},
["Disparo Esquerdo do Totem de Veneno"] = {
96536,
96936,
},
["Disparo Direito do Totem de Veneno"] = {
96537,
96937,
},
["Efeito de Busca de Repulsão de Jato do Encanamento"] = {
96538,
96539,
},
["Montar em Kodo de Caravana (Parte 03)"] = {
96541,
},
["Aura de Esquadrão do Mirante de Sethria"] = {
96543,
},
["Evocar Protetor Hyjal (Tanque)"] = {
96544,
},
["Evocar Protetor Hyjal (Corpo a corpo)"] = {
96545,
},
["Evocar Protetor Hyjal (Longo alcance)"] = {
96546,
},
["Evocar Protetor Hyjal (Curador)"] = {
96547,
},
["Chamar um Kodo de Carga 3"] = {
96548,
},
["Palavra de Hethiss"] = {
96560,
},
["Evocar Kodo Parte 3"] = {
96566,
},
["Panterinha"] = {
96571,
},
["Veneno da Cobra"] = {
96572,
},
["Ajudante Senta ou Dorme"] = {
96573,
},
["Ajudante Sonolento (Sem Zs)"] = {
96577,
429519,
},
["Evocar Mestre de Frota Chifre do Mar"] = {
96584,
},
["Evocar Maximiliano de Vila Norte"] = {
96585,
},
["Evocar Linken"] = {
96586,
},
["Evocar Tony Duas-presas"] = {
96587,
},
["Evocar Sumo Senhor da Guerra Cromush"] = {
96588,
},
["Evocar Necroguarda Darnell"] = {
96589,
},
["4.1 - Fase de Evento ZG - Bwemba"] = {
96591,
},
["Arrebentar por Vingança"] = {
96593,
},
["Evocar Zen'Kiki"] = {
96595,
},
["Evocar Confessora"] = {
96596,
},
["Evocar Norsala"] = {
96597,
},
["Evocar Mrgl-Mrgl"] = {
96598,
},
["Evocar Mog'dorg"] = {
96599,
},
["Evocar Nat Pagle"] = {
96600,
},
["Remover Esquiva/Aparo"] = {
96602,
},
["Evocar Vanira"] = {
96603,
},
["Evocar Tarenar"] = {
96604,
},
["Evocar o Saltador"] = {
96606,
},
["Evocar Thedurin"] = {
96607,
},
["Evocar Almada"] = {
96608,
},
["Evocar Gurgthock"] = {
96610,
},
["Evocar Jãozinho Manda-muito"] = {
96611,
},
["Evocar Kika"] = {
96612,
},
["Em Auxílio a Bwemba"] = {
96613,
},
["Crédito de Tour do Cerro Oeste"] = {
96615,
},
["[ph] Bwemba Limpa Veneno de Serpente"] = {
96616,
99138,
},
["TransformarBase de Remoção"] = {
96617,
},
["Evocar Choluna"] = {
96622,
157942,
170413,
},
["Evocar Rosarães"] = {
96623,
},
["Evocar Tauriel"] = {
96624,
},
["Evocar Vargoth"] = {
96625,
},
["Evocar Lan'dalock"] = {
96626,
},
["Evocar Crona"] = {
96627,
},
["Evocar Calder"] = {
96628,
},
["Evocar Hobart"] = {
96629,
},
["[ph] Bwemba Limpa Veneno de Serpente 2"] = {
96630,
},
["Míssil Cosmético Ult de Venoxis"] = {
96634,
},
["Sangue Letal"] = {
96637,
96638,
96842,
97099,
97110,
},
["Procurar"] = {
96643,
166330,
},
["Abstinência de Veneno"] = {
96653,
},
["Emboscada da Lâmina Ardente"] = {
96655,
96656,
96692,
},
["Pesadelos em Vigília"] = {
96658,
},
["Lançamento Forçado de Evocar Lâmina Ardente"] = {
96659,
},
["Rede da Lâmina Ardente"] = {
96661,
},
["Evocar e Montar Redemoinho"] = {
96663,
},
["Roubar Carroça de Caravana Mor'shan"] = {
96664,
},
["Vórtice de Areia com Anim de Redemoinho"] = {
96665,
},
["Sequestrar Balgor Vergasta"] = {
96677,
96701,
},
["Efusão Venenosa"] = {
96678,
96680,
96681,
96685,
136644,
},
["Mundo Espiritual"] = {
96689,
98861,
144145,
155161,
},
["4.1 - Evento ZG - FL/Bam - Evocar Venoxis"] = {
96695,
},
["Ímpeto do Raio"] = {
96697,
418592,
447982,
},
["Efeito de Entrada Evocada"] = {
96705,
},
["Ataque de Visgo!"] = {
96706,
},
["Visual de Raio do Ar para o Solo"] = {
96708,
96709,
},
["Escudo Refletor 2"] = {
96715,
104730,
245170,
},
["Evocar Ohgan"] = {
96717,
},
["Detecção de Invisibilidade de Missão Genérica 10"] = {
96718,
},
["Desfazer Rede da Lâmina Ardente"] = {
96719,
},
["Estado de Ataque de Visgo"] = {
96720,
},
["Ordens de Ohgan"] = {
96721,
96722,
},
["Reanimar Ohgan"] = {
96724,
},
["Terminar Ataque de Visgo"] = {
96726,
},
["Visual do Coração de Ohgan"] = {
96727,
},
["Fogo Indômito"] = {
96728,
96731,
116793,
151506,
171026,
171027,
171031,
240431,
253562,
260564,
260566,
260569,
260570,
270835,
271227,
273294,
288755,
288795,
288800,
288803,
375871,
375872,
375873,
375874,
375875,
377896,
380182,
381352,
383489,
383490,
383492,
383493,
389605,
389692,
398872,
412875,
412876,
412879,
414678,
414679,
414686,
414693,
414695,
420422,
421883,
422376,
426836,
429940,
430958,
432443,
432444,
432445,
432495,
433356,
1254828,
},
["Fingir de Morto Permanente (Atordoar)"] = {
96733,
108806,
135781,
},
["Impede que os Guardiões Ataquem"] = {
96734,
},
["Detecção de Invisibilidade de Missão Genérica 11"] = {
96737,
},
["Batida Devastadora"] = {
96739,
96740,
96742,
96743,
96760,
96761,
97385,
156018,
156046,
156088,
156089,
224664,
279848,
},
["4.1 - Evento ZG - Rosarães - Evocar Veículo de Gato Grande"] = {
96747,
},
["Montar em Kodo de Caravana (Parte 04)"] = {
96748,
},
["Evocar Kodo Parte 4"] = {
96749,
},
["Chamar um Kodo de Carga 4"] = {
96750,
},
["4.1 – Fase de Evento ZG - Caçador de Gatos"] = {
96751,
},
["Máscara da Sacerdotisa do Veneno"] = {
96759,
},
["Sinalizar para Guarda de Honra"] = {
96763,
},
["Colocar Flores"] = {
96765,
},
["Visual de Fogo de Fornalha"] = {
96769,
97407,
97408,
99667,
99669,
},
["Sinalizar para Conselheiro Belgrum"] = {
96770,
},
["4.1 - Evento ZG - Rosarães - Repulsão de Gato Grande"] = {
96773,
},
["4.1 - Evento ZG - Rosarães - Raiz de Gato Grande"] = {
96775,
},
["Dessangramento"] = {
96776,
96777,
96778,
119561,
124341,
138693,
143280,
143282,
143283,
143284,
143287,
143288,
143289,
143318,
143319,
143320,
143321,
163586,
165699,
255299,
274977,
292348,
323020,
323043,
341440,
344941,
344944,
372474,
383154,
1301217,
1301224,
1301230,
1301231,
1301232,
1301662,
1301663,
1307526,
1307529,
1307530,
1307531,
1307532,
},
["Sinalizar para Malfurion Tempesfúria"] = {
96787,
},
["Crédito de Entrega de Mor'shan"] = {
96788,
},
["Suplicar por Bênção"] = {
96790,
97559,
126297,
},
["Arremessar Veneno"] = {
96797,
107113,
196039,
423819,
423826,
},
["Visual do Lorde das Carrancas"] = {
96798,
96851,
96853,
97147,
97148,
97236,
97237,
},
["Runa de Fogo de Tauriel"] = {
96801,
96808,
},
["Bênção de Bethekk"] = {
96802,
},
["Mistura Borbulhante"] = {
96804,
294872,
},
["Sinalizar para Malfurion Tempesfúria 2"] = {
96805,
},
["Malfurion Te Dá Asas!"] = {
96807,
},
["Tocha das Carrancas"] = {
96810,
96822,
},
["Visual de Tocha das Carrancas"] = {
96811,
96994,
97377,
},
["Runa Gélida de Tauriel"] = {
96813,
96814,
},
["Runa das Sombras de Tauriel"] = {
96815,
96816,
},
["Lichzinho do Landro"] = {
96817,
},
["Filhote de Sabre-da-noite"] = {
96819,
},
["Cancelar Vingança do Espírito"] = {
96821,
},
["Detecção de Invisibilidade de Missão Genérica 12"] = {
96823,
},
["Fogo de Fornalha"] = {
96824,
97375,
100613,
100614,
283529,
},
["Crescimento Misterioso"] = {
96825,
1296484,
},
["Pedregulhos Rolando"] = {
96826,
96833,
},
["Evocar Pedregulhos Rolando à Esquerda"] = {
96827,
},
["Evocar Pedregulhos Rolando ao Centro"] = {
96828,
},
["Evocar Pedregulhos Rolando à Direita"] = {
96829,
},
["[DND] Crédito de Missão"] = {
96830,
96944,
97371,
97507,
97508,
97738,
97813,
120324,
120875,
},
["Visual de Pedregulhos Rolando"] = {
96831,
},
["Detecção de Invisibilidade de Missão Genérica 13"] = {
96832,
},
["Pedregulho Explosivo"] = {
96836,
},
["Efeito de Busca de Pedregulhos Rolando"] = {
96839,
},
["Trilha do Foguete"] = {
96840,
255019,
},
["Passageiro de Veículo 1 Boneco"] = {
96841,
},
["[DND] Feitiço de Interação"] = {
96843,
96921,
},
["Detecção de Invisibilidade de Missão Genérica 15"] = {
96845,
98392,
},
["Estado de Boneco Azul"] = {
96847,
},
["Conteúdo do Carrinho de Brinquedo"] = {
96850,
},
["4.1 - Evento ZG - Rosarães - Evocar Veículo de Gato Grande - Forçar"] = {
96852,
},
["Queimadura das Carrancas"] = {
96859,
96861,
},
["[DND] Lançar Missão"] = {
96862,
},
["Evocar Pipa de Dragão"] = {
96863,
96866,
},
["Kit com 2 Pipas de Dragão"] = {
96864,
97584,
},
["Raio Celestial do Caldeirão Azul"] = {
96867,
},
["Raio Celestial do Caldeirão Verde"] = {
96868,
},
["Raio Celestial do Caldeirão Vermelho"] = {
96869,
},
["Cordão de pipa (ACW)"] = {
96870,
},
["Fogo Focalizado"] = {
96872,
96873,
96882,
96883,
96884,
96886,
97212,
97213,
187110,
187112,
195638,
277469,
277470,
278531,
279636,
279637,
},
["Escudo Refletor 3"] = {
96877,
},
["Remover Ver Invis de Missão 10"] = {
96878,
149131,
},
["Peso de uma Pena"] = {
96879,
96881,
97117,
},
["Reserva Equilibrada"] = {
96880,
},
["Olhos de Carranca"] = {
96885,
},
["Capacitor de Relâmpagos de Pulso Variável"] = {
96887,
97119,
},
["Curar Esquadrão"] = {
96888,
96893,
96898,
96899,
96900,
96901,
96902,
96903,
96904,
96905,
},
["Delícia de Peixe"] = {
96894,
96895,
},
["Delícia de Carne"] = {
96897,
},
["4.1 - Evento ZG - Rosarães - Evocar Monturo de Terra"] = {
96906,
},
["Vitória"] = {
96908,
97121,
106564,
109234,
109382,
144477,
148512,
170975,
178821,
216434,
246910,
247202,
298477,
298566,
298596,
298597,
298656,
298658,
298660,
298662,
298664,
298666,
300497,
300861,
300928,
302285,
304097,
311273,
333428,
333429,
333430,
333433,
404560,
419571,
419582,
419589,
420417,
420431,
420443,
420470,
420471,
420473,
422702,
422703,
422704,
423796,
429790,
429792,
429793,
429794,
429804,
429805,
429806,
429807,
429808,
429809,
429845,
429846,
429847,
429980,
430413,
430414,
431672,
431711,
1221275,
1238518,
1245928,
1266474,
1266475,
1283254,
},
["Triste Lamento"] = {
96909,
},
["Fome Incontrolável"] = {
96910,
97126,
},
["Venena"] = {
96912,
},
["Sombras Abrasadoras"] = {
96913,
150615,
150616,
},
["Fogo de Zanzil"] = {
96914,
96916,
},
["4.1 – Evento ZG – Rosarães – Criar Botas do Martelo Cruel"] = {
96915,
},
["Casca de Tuga"] = {
96919,
},
["Olhos de Occu'thar"] = {
96920,
},
["Fúria do Nêmesis"] = {
96922,
},
["Poder Titânico"] = {
96923,
202612,
211740,
214938,
},
["Aparato de Khaz'goroth"] = {
96924,
},
["Evocar Voador Lâmina Ardente"] = {
96925,
},
["4.1 - Evento ZG - Rosarães - Evocar Kilnara (Fofoca)"] = {
96926,
},
["Bênção do Formador"] = {
96927,
96928,
96929,
},
["Olho de Occu'thar"] = {
96931,
96932,
97004,
97005,
},
["4.1 - Evento ZG - Rosarães - Evocar Kilnara"] = {
96933,
},
["Bênção de Khaz'goroth"] = {
96934,
97127,
},
["Olhar de Occu'thar"] = {
96942,
96946,
97028,
97029,
},
["Tear do Destino"] = {
96945,
96947,
97129,
97130,
},
["Abrir Fissura"] = {
96959,
96964,
96970,
96971,
97320,
235446,
235447,
235456,
235457,
235525,
237563,
239130,
239214,
240020,
240906,
243982,
333020,
336868,
337001,
337008,
337010,
337012,
352472,
352493,
367528,
416882,
},
["Galhada de Malorne"] = {
96960,
},
["Barragem Espiral"] = {
96961,
},
["Foco Necromântico"] = {
96963,
97132,
},
["O Poder de Malorne: Evocar Cervo"] = {
96965,
},
["Labareda da Vida"] = {
96966,
97136,
},
["Olho do Poder Fulgurante"] = {
96967,
97137,
},
["Destruição de Occu'thar"] = {
96968,
},
["O Poder de Malorne: Visual Leve de Cervo"] = {
96969,
},
["Animkit de Chão Quebrado"] = {
96974,
},
["Reestabilizador Matricial"] = {
96976,
97138,
},
["Matriz Reestabilizada"] = {
96977,
96978,
96979,
97139,
97140,
97141,
116591,
},
["Instrumento da Aceleração"] = {
96981,
97143,
},
["Trilhas Enlameadas Cintilam"] = {
96982,
},
["4.1 - Evento ZG - RC/GG - Evocar Sangrelorde Mandokir"] = {
96983,
98003,
98477,
98478,
},
["Mesmerizado"] = {
96985,
},
["Estado de Cortina de Gelo"] = {
96986,
},
["Explosão de Fera Lodosa"] = {
96989,
},
["O Poder de Malorne: Raio do Cajado do Guardião"] = {
96990,
},
["O Poder de Malorne: Lançar Cajado do Guardião"] = {
96991,
},
["Suspensão Retirada"] = {
96993,
},
["Visual do Olho de Occu'thar"] = {
96995,
},
["Defensor do Acampamento dos Rebeldes"] = {
96998,
96999,
97011,
97828,
97904,
97917,
98023,
98466,
},
["Chama da Ioga"] = {
97000,
97001,
},
["Sinal de Anacronos"] = {
97006,
},
["Marca do Senhor do Fogo"] = {
97007,
97146,
450325,
},
["Quintessência Abrasadora"] = {
97008,
97176,
},
["Antiga Semente Petrificada"] = {
97009,
97177,
},
["Essência da Chama Eterna"] = {
97010,
97179,
},
["Cajado do Guardião"] = {
97012,
},
["Suicídio Sombrio"] = {
97013,
243260,
346847,
},
["Pesca de Gub"] = {
97014,
},
["Cosmético - Corda (Base -> Mão Direita)"] = {
97015,
},
["Voduzão do Mal"] = {
97016,
133892,
133896,
133898,
255775,
258233,
},
["Comer Cone de Frio"] = {
97020,
97602,
},
["Hospedeiro Válido"] = {
97021,
101039,
101040,
101041,
101042,
101043,
101044,
101045,
101046,
101047,
101513,
},
["Correntes de Hakkar"] = {
97022,
97091,
},
["Máscara de Elfa Sangrenta"] = {
97026,
},
["Máscara de Elfo Sangrento"] = {
97030,
},
["Visual de Abrir Fissura"] = {
97031,
},
["Visual de Explosão Arcana"] = {
97032,
},
["Máscara de Draenaia"] = {
97033,
},
["Máscara de Draenei"] = {
97034,
},
["Máscara de Anã"] = {
97035,
},
["Efeito Visual Periódico de Abrir Fissura"] = {
97036,
},
["Artefato Amaldiçoado"] = {
97040,
97060,
},
["Máscara de Anão"] = {
97054,
},
["Máscara de Gnomida"] = {
97055,
},
["Máscara de Gnomo"] = {
97056,
},
["Máscara de Goblina"] = {
97057,
},
["Máscara de Goblin"] = {
97058,
},
["Máscara de Humana"] = {
97059,
},
["Máscara de Humano"] = {
97061,
},
["Máscara de Elfa Noturna"] = {
97062,
},
["Máscara de Elfo Noturno"] = {
97063,
},
["Temperamento"] = {
97064,
98958,
},
["Estilhaçar Artefato"] = {
97065,
},
["Infiltrando Veneno"] = {
97079,
99130,
},
["Portal Amaldiçoado"] = {
97081,
},
["Inicializar Visão de Anacronos"] = {
97090,
},
["Máscara de Carranca Assustadora"] = {
97095,
100315,
},
["Máscara de Orquisa"] = {
97096,
},
["Máscara de Orc"] = {
97097,
228687,
292543,
},
["Disparo Central do Totem de Veneno"] = {
97098,
},
["Rubi Dirige Veículo"] = {
97101,
},
["Gostosura de Rubi"] = {
97102,
},
["Máscara de Taurena"] = {
97107,
},
["Máscara de Tauren"] = {
97108,
},
["Máscara de Trolesa"] = {
97109,
},
["Máscara de Troll"] = {
97111,
},
["Máscara de Morta-viva"] = {
97112,
},
["Máscara de Morto-vivo"] = {
97113,
},
["Máscara de Worgenin"] = {
97115,
470377,
},
["Máscara de Worgen"] = {
97116,
},
["Saco de Ovos"] = {
97118,
98924,
99264,
},
["Portal dos Atacantes de Fogo"] = {
97124,
},
["Pena Ígnea"] = {
97128,
98734,
98761,
},
["Máscara de Abóbora Medonha"] = {
97133,
},
["Chapéu de Bruxa Medonho"] = {
97134,
},
["Aura de Fantasia de Criança"] = {
97135,
},
["Máscara de Abóbora Assustadora"] = {
97144,
},
["Máscara de Murloc Fêmea"] = {
97150,
},
["Convocar Espírito"] = {
97152,
},
["Crédito de Missão de Limpar Bomba Fedida"] = {
97157,
},
["Máscara de Murloc Macho"] = {
97159,
},
["Máscara de Naga Fêmea"] = {
97162,
},
["Máscara de Naga Macho"] = {
97163,
},
["Máscara de Ogra"] = {
97165,
},
["Máscara de Ogro"] = {
97166,
},
["Máscara de Vraikal Fêmea"] = {
97167,
},
["Aparecimento de Elemental Vingativo de Fogo"] = {
97168,
},
["Máscara de Vraikal Macho"] = {
97169,
},
["Zona Morta"] = {
97170,
97171,
97600,
101360,
135147,
137226,
137227,
137228,
137229,
137230,
137231,
137232,
159952,
},
["Sombras de Hakkar"] = {
97172,
97173,
},
["Barril de Pólvora TESTE"] = {
97175,
},
["Gás Verde"] = {
97180,
},
["Filamento de Teia de Aranha"] = {
97182,
97196,
98148,
98149,
98153,
98623,
100535,
},
["Conclusão de Desejos de um filhote"] = {
97188,
},
["hotfixmejjs5"] = {
97200,
},
["Giro de Teia Abrasadora"] = {
97202,
99822,
208498,
212057,
},
["Bala Prateada X-831 Foguete Repetir Som"] = {
97203,
},
["Explosão de Impacto"] = {
97206,
},
["Animação de Pairar"] = {
97207,
},
["Hakkar se liberta"] = {
97209,
},
["Crédito pela Morte de Penumbra"] = {
97214,
},
["Fluxo de Magma"] = {
97225,
97230,
97234,
374485,
374492,
374500,
374505,
392438,
394337,
394338,
394339,
394343,
394349,
394359,
409270,
409271,
409273,
409275,
},
["Pilotar Foguetovia"] = {
97227,
},
["Chamar a Revoada"] = {
97240,
100841,
100846,
100847,
100848,
135585,
135587,
135588,
135589,
135590,
135591,
},
["Pena da Rainha-pássaro"] = {
97241,
97324,
100893,
},
["Chamar a Revoada: Evocar Falcão Asáurea"] = {
97242,
},
["Pisada Derretida"] = {
97243,
337556,
338367,
},
["Chamar a Revoada: Voe"] = {
97249,
},
["Escudo da Alma"] = {
97250,
157017,
231388,
232761,
352994,
},
["Evocar Anacronos"] = {
97251,
},
["Evocar Vigia do Tempo"] = {
97257,
},
["Evocar Bunny de Câmera"] = {
97261,
},
["Transformação de Recursos Passiva de Nova Classe"] = {
97263,
},
["Centrado"] = {
97265,
},
["[DND] Zumbi Vodu - 00"] = {
97266,
98042,
},
["[DND] Zumbi Vodu - 01"] = {
97268,
},
["Chamar a Revoada: Evocar Pássaro Canouro Alpino"] = {
97269,
},
["Chamar a Revoada: Evocar Coruja da Floresta"] = {
97270,
},
["[DND] Zumbi Vodu Sobrevivente - 01"] = {
97273,
98044,
},
["[DND] Zumbi Vodu Sobrevivente - 02"] = {
97274,
},
["Chamar a Revoada: Girar"] = {
97280,
},
["Pisada de Concussão"] = {
97282,
102306,
223206,
},
["Visual de Vulto"] = {
97285,
},
["Presença de Outro Mundo"] = {
97291,
},
["Aura de Inicialização de Temporizador"] = {
97292,
},
["[ph] Crédito de Bwemba Limpa Veneno de Serpente"] = {
97295,
},
["[DND] Zumbi Vodu - XX"] = {
97296,
},
["Evocar Espírito Pervertido"] = {
97297,
97302,
136481,
},
["Cuspe de Lava"] = {
97306,
100516,
119433,
119434,
142650,
152183,
152184,
229398,
280439,
392471,
},
["Expressão do Chefe Anacronos 01"] = {
97310,
},
["Expressão do Chefe Anacronos 02"] = {
97311,
},
["Expressão do Chefe Anacronos 03"] = {
97312,
},
["Transformação de Estoura-lava"] = {
97313,
97562,
},
["Expressão do Chefe Anacronos 04"] = {
97314,
},
["Evocar Sequestrador Amani"] = {
97316,
},
["Arrancado"] = {
97318,
177132,
},
["Drenar Essência Espiritual"] = {
97321,
},
["[DND] Anel"] = {
97322,
98383,
98600,
98602,
98609,
98611,
98617,
98621,
98622,
98625,
98627,
98998,
99072,
99111,
99113,
99394,
99406,
99585,
99630,
99636,
99637,
99651,
99797,
},
["Efeito do Olho do Inferno"] = {
97325,
},
["Escudo Flamejante Instável"] = {
97329,
97333,
},
["Visual de Escudo Flamejante Instável"] = {
97331,
},
["Máscara de Sacerdote Menor"] = {
97332,
},
["Neutralizador de Caldeirão"] = {
97337,
},
["Campeão da Guilda"] = {
97340,
97341,
},
["HMC - Test Spell"] = {
97343,
},
["Ventos Intensos"] = {
97344,
},
["Arvorosos em Chamas"] = {
97345,
},
["Ventos Debilitantes"] = {
97346,
},
["Órfão Orc no Controle"] = {
97353,
},
["Hipogrifo Protetor das Chamas"] = {
97359,
},
["4.1 - Evento ZG - FL/Bam - Evocar Venoxis - Forçar Lançamento"] = {
97365,
},
["Evocar Ventos Debilitantes"] = {
97366,
},
["4.1 - Evento ZG - FL/Bam - Evocar Venoxis - Gatilho de Fofoca"] = {
97367,
},
["Ataque de Aranhas"] = {
97369,
},
["Foguetovia Crédito de Missão"] = {
97376,
},
["Sinal para Lady Sylvana"] = {
97381,
},
["Sinal para Lady Sylvana 2"] = {
97382,
},
["Sinal para Embaixador Dolore'sol"] = {
97384,
},
["Esmagar Ervas"] = {
97386,
97603,
},
["Cavalo Amarrado"] = {
97390,
},
["Poste de Amarração do Grupo de Guerra"] = {
97394,
},
["Usar Poste de Amarração"] = {
97401,
},
["Amarrando Cavalo a Poste"] = {
97402,
},
["Aura de Temporizador"] = {
97406,
97662,
98158,
98285,
170322,
},
["Sinal para Lady Sylvana 3"] = {
97413,
},
["Enviar Ping para todos Atores II"] = {
97414,
},
["Jogador Evoca Vigia do Tempo"] = {
97415,
},
["Barreira Quebradiça"] = {
97417,
},
["Montar em Kobold Ganancioso"] = {
97418,
},
["Expressão do Chefe Anacronos 05"] = {
97419,
},
["Expressão do Chefe Anacronos 06"] = {
97420,
},
["Remover Aura de Escalar Árvore (Árvore)"] = {
97422,
},
["Evocar Kobold Ganancioso"] = {
97423,
},
["Pairo de Kilnara"] = {
97428,
97459,
},
["Pule!"] = {
97442,
97456,
137263,
1236831,
1238951,
1239382,
},
["Jogador Evoca Azeroth"] = {
97458,
},
["Remover Ver Invis de Missão 11"] = {
97467,
},
["Tem Invis de Missão 11"] = {
97468,
},
["Aceitar Matar Felino? Missão"] = {
97473,
},
["[DND] Missão Cumprida"] = {
97478,
97856,
},
["Falcão de Fogo Puro-sangue"] = {
97493,
},
["Falcão de Fogovil"] = {
97501,
},
["Fluxo Revigorante"] = {
97502,
97505,
},
["Casulo de Teia de Cinzas"] = {
97503,
97535,
97539,
},
["Atraso de Ejeção Super Curto"] = {
97504,
},
["[DND] 4.1 - Evento ZG - Voo"] = {
97506,
98026,
},
["Seta Venenosa Fervente"] = {
97515,
},
["Bênção de Aessina"] = {
97517,
210633,
},
["Evocar Druida de Hyjal Capturado"] = {
97518,
97986,
},
["Feitiço de Conquista de Halazzi"] = {
97519,
},
["Tem Invis de Missão 12"] = {
97522,
},
["Remover Ver Invis de Missão 12"] = {
97525,
},
["4.1 – Evento ZG – Angra do Butim – Aura de Ghaliri"] = {
97528,
},
["4.1 – Evento ZG – Angra do Butim – Pulso da Aura de Ghaliri"] = {
97529,
},
["4.1 – Evento ZG – Angra do Butim – Resultado da Aura de Ghaliri"] = {
97530,
},
["Habilidades de Nalorakk"] = {
97531,
},
["Dano do Casulo de Teia de Cinzas"] = {
97532,
},
["Expressão do Chefe Anacronos 07"] = {
97533,
},
["Enviar Ping a Azeroth"] = {
97534,
},
["Banho de Lava"] = {
97536,
97544,
97545,
97549,
97551,
97552,
280441,
280443,
280444,
393332,
393333,
395408,
},
["Temporizador de Evocar Parasita de Laca, NO"] = {
97540,
},
["Temporizador de Evocar Parasita de Laca, N"] = {
97541,
},
["Bunny de Evocar Azeroth"] = {
97542,
},
["Temporizador de Evocar Parasita de Laca, NE"] = {
97543,
},
["Azeroth Queimando"] = {
97546,
},
["Evocar Azeroth Queimando"] = {
97548,
},
["Conversar/Dizer"] = {
97553,
},
["Usar Ouro de Tolo"] = {
97554,
},
["Ouro de Tolo"] = {
97555,
473841,
473857,
473883,
473885,
},
["Falcão de Fogo Corrompido"] = {
97560,
},
["Evocar Guardiã da Sombra"] = {
97561,
100541,
100542,
100543,
100544,
},
["Expressão do Chefe Anacronos 08"] = {
97563,
},
["Armadilha de Corrente do Guardião"] = {
97564,
},
["Armadilha de Corrente"] = {
97565,
},
["Expressão do Chefe Anacronos 09"] = {
97566,
},
["Expressão do Chefe Anacronos 10"] = {
97567,
},
["Expressão do Chefe Anacronos 11"] = {
97568,
},
["Expressão do Chefe Anacronos 12"] = {
97569,
},
["Expressão do Chefe Anacronos 13"] = {
97570,
},
["Chama de Vela Kobold"] = {
97571,
276422,
},
["Base do Estoura-lava"] = {
97572,
},
["Expressão do Chefe Específica de Classe"] = {
97573,
},
["360 Habilidades Defensivas"] = {
97574,
},
["Jogador Evoca Clone Grande"] = {
97575,
},
["Evocar Clone Grande"] = {
97576,
},
["Manejar Estado"] = {
97577,
},
["Imagem Espelhada Invertida II"] = {
97578,
},
["Enviar Ping para Alvo da Câmera"] = {
97580,
},
["Raptor Selvagem"] = {
97581,
},
["4.1 - Evento ZG - Tecnologia da Companhia Bravo"] = {
97582,
},
["Difusão de Bwemba"] = {
97585,
},
["Correntes do Guardião"] = {
97586,
97607,
97991,
97994,
97996,
},
["Segurando o Cajado de Nozdormu"] = {
97589,
},
["Expressão do Chefe Anacronos 14"] = {
97594,
},
["Expressão do Chefe Anacronos 15"] = {
97595,
},
["Enviar Ping para Câmera II"] = {
97596,
},
["Espírito Guerreiro de Shandaral"] = {
97597,
},
["Halo"] = {
97598,
120517,
120644,
120692,
120696,
157762,
157795,
161172,
390964,
390971,
449840,
453094,
},
["Alfa em Si"] = {
97606,
},
["[DND] 4.1 - Evento ZG - FL/Bam - Anão Doente"] = {
97608,
},
["Sinal para Desaparecimento de Órfão"] = {
97611,
98288,
98291,
},
["Crédito de Pipa"] = {
97612,
97613,
},
["Crédito de Sorvete"] = {
97614,
97615,
},
["Evocar Pyrachnis"] = {
97617,
},
["Pyrachnis: Remover Veneno"] = {
97623,
},
["Inicializar Cena Tarecgosa"] = {
97624,
},
["[DND] 4.1 - Evento ZG - Aura Fantasma de Bwemba"] = {
97625,
},
["[DND] 4.1 - Evento ZG - Aura de Olhos Brilhantes de Felino Grande"] = {
97626,
},
["Vermes Sangrentos"] = {
97627,
97628,
97630,
},
["[DND] 4.1 - Evento ZG - Verificação de Evocação de Caçador de Felinos"] = {
97632,
},
["Evocar Tarecgosa"] = {
97633,
98201,
99808,
99871,
100013,
},
["Tigrinho de Hibérnia"] = {
97638,
},
["Guiar Veículo - Assento 2"] = {
97641,
},
["Ventos Varredores"] = {
97647,
97648,
97824,
97826,
172343,
309418,
},
["Expressão do Chefe Tarecgosa 00"] = {
97655,
},
["Guiar Veículo - Assento 3"] = {
97656,
133312,
},
["Expressão do Chefe Tarecgosa 01"] = {
97657,
},
["Expressão do Chefe Tarecgosa 02"] = {
97658,
},
["Expressão do Chefe Tarecgosa 03"] = {
97659,
},
["Sinal para Desaparecimento de Órfão (H)"] = {
97660,
},
["Crédito Pela Morte"] = {
97663,
97929,
97938,
98157,
98436,
98548,
98824,
99065,
},
["Queimado"] = {
97664,
156404,
},
["Enviar Ping para Todos os Atores"] = {
97666,
97931,
98155,
},
["Aura de Conclusão"] = {
97669,
},
["Pomada Encantada"] = {
97670,
},
["Aura de Temporizador de Conclusão"] = {
97677,
},
["Forma de Felino de Chamas"] = {
97678,
},
["Forma de Escorpião de Chamas"] = {
97679,
},
["Forçar Lançamento de Evocar Órfão (A)"] = {
97680,
},
["Forçar Lançamento de Evocar Órfão (H)"] = {
97683,
},
["Força da Chama"] = {
97684,
315480,
315481,
315537,
},
["Evocar Lince Amani"] = {
97686,
},
["Mirando Congelamento Instantâneo"] = {
97693,
},
["Aura de Enviar Ping Periódico"] = {
97695,
},
["Conquista por Não Sair do Ringue"] = {
97696,
97697,
},
["Fumaça de Vulcão"] = {
97699,
},
["Raiva de Ragnaros"] = {
97701,
97903,
101107,
101108,
101109,
101110,
},
["4.1 - Evento ZG - Bwemba Diz [DND]"] = {
97705,
},
["Cosmético - Balançar (Alto/Montaria Alta/Sentar Cadeira Baixa)"] = {
97706,
},
["Inicializar Cena OdE"] = {
97707,
},
["Olho Atemporal"] = {
97708,
},
["AURA de Script de Evocação de Cena"] = {
97711,
},
["4.1 - Evento ZG - EDL/HH - Evocar Zanzil"] = {
97712,
},
["Temporizador de Teleporte"] = {
97713,
132032,
132034,
190186,
},
["Efeito de Tela de Flashback"] = {
97715,
},
["Evocar Arygos"] = {
97722,
98636,
},
["Teleportar Arygos"] = {
97727,
},
["[DND] Zumbi Vodu - 01a"] = {
97728,
98050,
},
["[DND] Zumbi Vodu - 02a"] = {
97731,
},
["Runa de Proteção Contra as Chamas"] = {
97732,
97750,
97751,
97761,
97762,
97763,
97764,
97765,
97766,
97767,
97768,
97769,
97770,
97771,
97772,
100336,
100337,
},
["Evocar Flamifúrio Livre"] = {
97733,
},
["Evocar Aura de Flamifúrio Livre"] = {
97734,
},
["Imo Instável"] = {
97735,
},
["Corda de Ohgan'aka (ME)"] = {
97736,
},
["Corda de Ohgan'aka (MD)"] = {
97737,
},
["4.1 - Evento ZG - EDL/HH - Evocar Zanzil - Forçar Lançamento"] = {
97739,
},
["Orientação Espiritual"] = {
97749,
1250818,
1293772,
1293784,
},
["Potencialização Solar"] = {
97752,
211089,
292663,
},
["Interagir com Runa 1"] = {
97753,
},
["Interagir com Runa 2"] = {
97754,
},
["Interagir com Runa 3"] = {
97755,
},
["Interagir com Runa 4"] = {
97756,
},
["Interagir com Runa 5"] = {
97757,
},
["Interagir com Runa 6"] = {
97758,
},
["Crédito de Runas de Proteção Contra as Chamas Extintas"] = {
97773,
},
["Borrifo Derretido"] = {
97774,
97775,
},
["Raptinho Batecauda"] = {
97779,
},
["Raptinho Batecauda: Visual de Osso na Boca"] = {
97801,
},
["Raptinho Batecauda: Atirar Osso"] = {
97803,
},
["Enviar Ping para Atores"] = {
97804,
},
["Raptinho Batecauda Passivo"] = {
97809,
},
["Explosão do Imo Solar"] = {
97820,
},
["Tocado pelo Caos"] = {
97821,
150930,
177303,
200921,
203500,
277754,
281184,
294623,
299171,
300743,
303898,
313198,
313228,
426298,
1226720,
1264167,
1264426,
1312027,
},
["Onda 1 Aggro Efeito Secundário"] = {
97848,
},
["Onda 2 Aggro Efeito Secundário"] = {
97849,
},
["Onda 3 Aggro Efeito Secundário"] = {
97850,
},
["Onda 4 Aggro Proc"] = {
97851,
},
["4.1 - Evento ZG - Angra do Butim - Alerta Missão Angra do Butim Cumprida [DND]"] = {
97859,
},
["4.1 – Evento ZG – Cancelar Aura de Bwemba [DND]"] = {
97864,
},
["Canalizando Suplicante (Anim de Canalização)"] = {
97865,
},
["[DND] Mestre do Ringue"] = {
97866,
},
["Crédito do Defensor Ferido Curado"] = {
97867,
},
["Rastreador de Efeito Secundário de Curar Defensor Ferido"] = {
97868,
113376,
},
["Rastreador de Mentira de Cura do Defensor Ferido"] = {
97869,
113377,
},
["Expressão do Chefe Arygos 01"] = {
97878,
98657,
},
["Enviar Ping para Asa da Morte 01"] = {
97879,
},
["Expressão do Chefe Asa da Morte 01"] = {
97880,
},
["Expressão do Chefe Asa da Morte 02"] = {
97881,
},
["Expressão do Chefe Arygos 02"] = {
97883,
98660,
},
["Garras de Fogo"] = {
97884,
99002,
},
["Escudo Central de Proteção Contra as Chamas"] = {
97885,
},
["Protegendo Galho Velho"] = {
97890,
},
["Aura de Conquista de Melissa (Adarrah)"] = {
97905,
},
["Aura de Conquista de Mawago (Mannuth)"] = {
97906,
},
["Aura de Conquista de Tyllan (Brennan)"] = {
97907,
},
["Aura de Conquista de Micah (Christian)"] = {
97908,
},
["Aura de Conquista de Arinoth (Enânico)"] = {
97909,
},
["Aura de Conquista de Kaldrick (Deez)"] = {
97910,
},
["Aura de Conquista de Lenzo (Fudgerick)"] = {
97911,
},
["Aura de Conquista de Melcanto (Galathryn)"] = {
97912,
},
["Aura de Conquista de Aroldo (Gunter)"] = {
97913,
},
["Aura de Conquista de Relissa (Hollee)"] = {
97914,
},
["Aura de Conquista de Eulinda (Kyren)"] = {
97915,
},
["Aura de Conquista de Rosa (Mitzi)"] = {
97916,
},
["4.1 - Fase de Evento ZG - Remover"] = {
97918,
},
["Fogo de Fornalha A"] = {
97921,
},
["Enviar Ping para Asa da Morte 02"] = {
97923,
},
["Expressão do Chefe Asa da Morte 03"] = {
97924,
},
["Expressão do Chefe Asa da Morte 04"] = {
97925,
},
["Expressão do Chefe Asa da Morte 05"] = {
97926,
},
["Evocar Destruição Flamífera"] = {
97935,
},
["[DND] Raiz de Bwemba"] = {
97936,
},
["Transformação de Asa da Morte"] = {
97939,
401539,
},
["Transformação de Arygos"] = {
97940,
},
["Fogo da Torre"] = {
97943,
97944,
},
["4.1 - Evento ZG - Bwemba Diz - Localização [DND]"] = {
97946,
},
["4.1 - Evento ZG - Bwemba Diz - Localização (Bunny)[DND]"] = {
97947,
},
["Devolver Bandeira"] = {
97952,
},
["Rede Emaranhadora"] = {
97955,
97959,
97961,
1292811,
1292817,
1293369,
1293454,
1293458,
},
["Um ritual de chamas: Barra de Poder (Jogador)"] = {
97956,
},
["Aura Mágica Cosmética"] = {
97960,
},
["Pulso da Fonte Termal"] = {
97963,
97966,
97968,
98579,
98586,
98835,
101851,
},
["Fonte Termal"] = {
97964,
97965,
97967,
98501,
98502,
98575,
98578,
98585,
98833,
98834,
101849,
101850,
462679,
},
["Glória dos Zandalari"] = {
97969,
97970,
97971,
97972,
},
["Santificar"] = {
97973,
97974,
192158,
192163,
192206,
192307,
215457,
382536,
382538,
},
["O santuário não pode sucumbir: Evocar Malorne"] = {
97976,
},
["Bênção de Zandalar"] = {
97977,
},
["Ativar Quadro Unidade de Ataque à Torre"] = {
97982,
105745,
},
["Blindagem Tectônica"] = {
97987,
},
["Suicídio (Sem Registro, Muito Sangrento, Sem Estado Vermelho)"] = {
97997,
},
["Periódico Explosão Sangrenta Automedo Suicídio"] = {
97998,
},
["Cintilar da Teia Perversa"] = {
97999,
},
["Chamado Ancestral"] = {
98000,
274738,
302904,
303075,
},
["Jorro de Chamas"] = {
98002,
98030,
98031,
98035,
100378,
114684,
114685,
114686,
120320,
120321,
120322,
120353,
127468,
162574,
162576,
162577,
162578,
176758,
216374,
216375,
216376,
330753,
},
["Defensor de Grom'gol"] = {
98004,
98005,
98009,
98011,
98012,
98013,
98022,
98470,
},
["Signo da Chama"] = {
98006,
204513,
204596,
204598,
208710,
228973,
320794,
389787,
389810,
425672,
430644,
430645,
430646,
430647,
430648,
},
["Totem do Vínculo do Espírito"] = {
98007,
98008,
151175,
151203,
151211,
304273,
304278,
304281,
325174,
},
["Nascimento Vulcânico"] = {
98010,
99570,
},
["Signo do Gelo"] = {
98015,
},
["Vínculo do Espírito"] = {
98017,
98020,
98021,
110548,
136763,
136765,
144226,
144227,
150771,
151191,
151231,
151293,
151294,
204314,
242479,
398337,
},
["Signo da Morte"] = {
98018,
},
["Estilhaçar Signo"] = {
98024,
98028,
98037,
98039,
},
["Ver Kalecgos"] = {
98029,
},
["Beber Magma"] = {
98034,
},
["Chuva de Chamas"] = {
98036,
99818,
100154,
149386,
149387,
149389,
149396,
153617,
248358,
},
["Crédito de Ataque à Espiral Solitária"] = {
98041,
},
["Chama da Vida"] = {
98045,
},
["Druida de Fogo: Evocar Hamuul"] = {
98046,
},
["Druida de Fogo: Evocar Leyara"] = {
98047,
},
["Evocar Câmera de Ataque à Espiral Solitária"] = {
98048,
},
["Druida de Fogo: Queimar"] = {
98049,
},
["Clima - Nevasca"] = {
98051,
98062,
},
["Temporizador de Fase do Ataque à Espiral Solitária"] = {
98052,
},
["Teleporte: Espiral Solitária, Após o Ataque"] = {
98053,
},
["Injeção de Fogo"] = {
98054,
98059,
},
["Inicializar Extração de Emergência"] = {
98061,
},
["Raízes Fumegantes"] = {
98064,
98078,
100146,
100555,
100556,
100559,
100643,
100658,
},
["Enviar Ping 01"] = {
98074,
},
["Pernas"] = {
98079,
},
["Druida de Fogo: Evocar Protetor de Hyjal"] = {
98082,
},
["Estouro da Runa de Proteção Contra as Chamas"] = {
98085,
},
["Expressão do Chefe Kalecgos 01"] = {
98086,
98689,
},
["Portal Temp para Hyjal"] = {
98092,
},
["Jogador Evoca Cena"] = {
98097,
},
["Destruição Vegetal"] = {
98103,
},
["Evocar Portal 00 (PRINCIPAL)"] = {
98105,
},
["Sopro de Lylagar"] = {
98106,
98107,
98110,
98111,
},
["Evocar Portal 01"] = {
98113,
},
["Evocar Semente"] = {
98114,
},
["Evocar Portal 02"] = {
98116,
},
["Evocar Portal 03"] = {
98117,
},
["Evocar Portal 04"] = {
98118,
},
["Evocar Portal 05"] = {
98119,
},
["Transformação do Draconoide do Crepúsculo"] = {
98120,
},
["Summon Wyrmkin Bunny (MAIN)"] = {
98121,
},
["Visual de Explosão Arcana (Grande)"] = {
98122,
},
["Summon Wyrmkin Bunny 01"] = {
98127,
},
["Summon Wyrmkin Bunny 02"] = {
98128,
},
["Summon Wyrmkin Bunny 03"] = {
98129,
},
["Summon Wyrmkin Bunny 04"] = {
98130,
},
["Summon Wyrmkin Bunny 05"] = {
98131,
},
["Transformação do Tecencantos do Crepúsculo"] = {
98134,
},
["Evocar Fragmento de Rhyolith"] = {
98135,
98136,
},
["Ruptura da Zagaia"] = {
98137,
98139,
99077,
99078,
99101,
99198,
},
["Expressão do Chefe Kalecgos 02"] = {
98140,
98690,
},
["Canalizar Suplicante"] = {
98141,
},
["Evocar Açoitadeira de Fogo"] = {
98144,
98212,
98220,
98298,
},
["[DND] 4.1 - Evento ZG - Aura de Flutuação de Bwemba"] = {
98145,
},
["Evocar Elementais da Rocha"] = {
98146,
},
["Evocar Fogo-fátuo"] = {
98151,
153013,
153029,
278179,
282627,
282628,
282631,
284643,
284658,
},
["Gatilho de Script de Extração de Emergência"] = {
98152,
105062,
124897,
},
["Armadilha de Magma"] = {
98159,
98164,
98170,
98171,
98172,
98179,
282038,
284373,
284374,
},
["Aura Pulso de Fogo-fátuo para Portal"] = {
98161,
},
["Portal para Resposta dos Fogos-fátuos"] = {
98162,
},
["Efeito de Pré-raio do Draconoide"] = {
98163,
},
["Raio do Crepúsculo - Frente Esquerda"] = {
98165,
},
["Raio do Crepúsculo - Frente Direita"] = {
98166,
},
["Raio do Crepúsculo - Trás"] = {
98167,
},
["Impacto do Raio de Kalecgos"] = {
98173,
},
["Visual de Salva Arcana"] = {
98174,
},
["Erupção da Armadilha de Magma"] = {
98175,
},
["Criar Cobertura de Rato"] = {
98177,
},
["Criar Rato"] = {
98178,
},
["Arremessar Rato"] = {
98181,
128806,
148092,
411630,
411814,
},
["Evocar Estoura-lava"] = {
98182,
},
["Evocar Fogorete"] = {
98183,
},
["Evocar Aura de Fogorete"] = {
98184,
},
["Onda de Chama"] = {
98185,
98205,
98206,
98210,
100992,
},
["Crédito de Portal Fechado"] = {
98186,
160712,
},
["Pequena Ameaça Contra Fogo-fátuo de Hyjal"] = {
98187,
},
["Flor de Estoura-lava"] = {
98189,
},
["Pólen de Magmólia"] = {
98191,
},
["Aura do Fogo-fátuo Guardião do Portão"] = {
98193,
},
["Aura de Lançamento da Bomba do Crepúsculo"] = {
98194,
},
["Expressão do Chefe Crepúsculo 01"] = {
98195,
},
["Orbe Explosivo Arcano"] = {
98196,
98199,
},
["Expressão do Chefe Kalecgos Luta"] = {
98197,
},
["Expressão do Chefe Crepúsculo 03"] = {
98198,
},
["Teleportar Tarecgosa"] = {
98200,
},
["Lançamento Inverso do Raio de Invis"] = {
98202,
98828,
},
["Transformação de Tarecgosa"] = {
98203,
98610,
},
["Urso de Batalha Amani"] = {
98204,
},
["Tem Rato"] = {
98208,
},
["Summon Bomb Bunny"] = {
98209,
},
["Sifão Roxo"] = {
98213,
},
["Raio Roxo Periódico"] = {
98215,
},
["Rato Aterrissa"] = {
98216,
},
["Evocar Vinha Sufocadora"] = {
98217,
},
["Summon Bomb LIGHTNING Bunny"] = {
98225,
},
["Barra de Equilíbrio"] = {
98226,
},
["Jogar Arma Secundária de Lado"] = {
98227,
},
["Visual do Pulso da Bomba"] = {
98230,
},
["Pulso da Bomba"] = {
98231,
},
["Provocar Atacante Mais Próximo"] = {
98234,
},
["Isca de Rato"] = {
98238,
157933,
},
["Frenesi de Sangue"] = {
98239,
143440,
143442,
144067,
147300,
149336,
156093,
156094,
156100,
160227,
198388,
203961,
203962,
214789,
216282,
221796,
250556,
250557,
250558,
250559,
253194,
254901,
265069,
269093,
277592,
278901,
317672,
444055,
453919,
467769,
1248073,
1248074,
1255765,
1256272,
1260192,
1260193,
1264342,
1264343,
1270875,
1295071,
1331311,
1331312,
},
["Explosão de Sombra"] = {
98240,
118756,
156280,
184234,
204961,
208257,
273086,
442465,
},
["Derrubar Rato"] = {
98241,
},
["Mascar Rato"] = {
98242,
},
["Pegada Fumacenta: Guiar Veículo"] = {
98243,
},
["Pegada Esfumaçada"] = {
98244,
},
["Concentração Lendária"] = {
98245,
},
["Pegada Fumacenta"] = {
98246,
},
["Submergir Esfumaçado"] = {
98248,
},
["Base de Vulcão"] = {
98250,
},
["Guiar Veículo (Ignorar Imunidades)"] = {
98251,
},
["Concentração Épica"] = {
98252,
},
["Concentração Rara"] = {
98253,
},
["Concentração Incomum"] = {
98254,
},
["Expressão do Chefe Kalecgos 03"] = {
98257,
98692,
},
["O Remédio Amargo"] = {
98261,
},
["Tubo de Lava"] = {
98265,
},
["Evocar Leito de Morte de Tarecgosa"] = {
98267,
},
["Fome Ardente"] = {
98268,
98283,
98284,
99200,
196432,
364454,
},
["Imolação de Tarecgosa"] = {
98271,
98425,
},
["Ataque de Tarecgosa"] = {
98273,
},
["Forçar Forma Alterada de Worgen"] = {
98274,
},
["Pulso da Explosão de Bomba"] = {
98278,
},
["Poder Amani"] = {
98279,
98308,
},
["Dilaceração Pequena"] = {
98282,
},
["Pequena Arremetida"] = {
98292,
},
["Evocar Verme de Magma Subterrâneo"] = {
98294,
},
["Borbulhando"] = {
98296,
261553,
300407,
420507,
},
["Evocar Avrilla"] = {
98299,
},
["Aura de Saída Voluntária"] = {
98301,
100227,
108017,
108072,
110359,
110997,
111052,
113739,
},
["Camouflage Impact"] = {
98306,
98312,
},
["Linha de Fogo"] = {
98315,
98316,
125391,
125392,
125399,
125404,
125405,
133606,
133607,
133609,
185886,
185897,
288288,
288291,
},
["Cabeça Explode: Carne Ensanguentada"] = {
98328,
},
["Semente Derretida"] = {
98333,
98495,
98497,
98498,
98520,
100141,
},
["Tem Invis de Missão 13"] = {
98345,
},
["Remover Ver Invis de Missão 13"] = {
98349,
},
["Ver Centelhas do Filhote"] = {
98350,
},
["Evocar Ponto de Amarra 1"] = {
98351,
},
["Remover Ver Invis de Missão 14"] = {
98353,
},
["[DND] Tem as Botas do Martelo Cruel"] = {
98356,
},
["Pulsar Invis de Missão 15"] = {
98362,
},
["Tem Invis de Missão 15"] = {
98363,
},
["Remover Ver Invis de Missão 15"] = {
98364,
},
["Evocar Ponto de Amarra 2"] = {
98368,
},
["Barragem Selvagem"] = {
98369,
98370,
98371,
100995,
100996,
},
["Summon Revived Tree"] = {
98372,
},
["Summon Bunny Force Cast"] = {
98373,
},
["Forma de Escorpião"] = {
98379,
},
["Sorvete do Órfão"] = {
98381,
},
["Embrulhado!"] = {
98384,
},
["Controlador de Forma"] = {
98386,
},
["No \"Um!\" Aura de Fase"] = {
98389,
},
["Checar Moita"] = {
98399,
143430,
147126,
147130,
},
["Evocar Chamuscão"] = {
98401,
455476,
},
["Crescimento da Semente"] = {
98403,
},
["Sorvete Elemental 1"] = {
98404,
},
["Cabeça Decepada de Pinazul"] = {
98414,
},
["The Furnace: Summon Rappelling Bunny"] = {
98428,
},
["A Fornalha: Visual de Corda"] = {
98429,
},
["A Fornalha: Forçar Visual de Corda"] = {
98430,
},
["A Fornalha: Cancelar Visual de Corda"] = {
98431,
},
["No \"Um!\" Inicializar"] = {
98432,
},
["Detecção de Invisibilidade de Missão Genérica 16"] = {
98433,
},
["Essência de Dragão"] = {
98437,
},
["Essência de Tarecgosa"] = {
98439,
100169,
},
["[DND] Gerar Ameaça"] = {
98442,
},
["Chifre de Bebida Vraikal"] = {
98444,
98569,
},
["Aprisionado em Âmbar"] = {
98445,
},
["Tambores da Guerra Assombrados"] = {
98447,
98556,
},
["Sementes Calcinantes"] = {
98450,
98620,
},
["Orbes em Chamas"] = {
98451,
98565,
},
["Fogo Vulcânico"] = {
98462,
98463,
},
["Ácido Queimador"] = {
98471,
99647,
99934,
99974,
165669,
260021,
},
["Velocidade Flamejante"] = {
98473,
99414,
},
["Foice de Chamas"] = {
98474,
},
["Chamas Saltantes"] = {
98476,
98535,
101165,
101222,
369939,
370901,
370917,
389213,
394917,
403834,
403853,
404308,
404363,
404367,
404368,
404383,
},
["Encoleirado"] = {
98479,
103169,
111353,
111354,
261806,
},
["Evocar Veículo de Efeito"] = {
98480,
},
["Escudo: Arcano Azul"] = {
98481,
},
["Banimento Inicial"] = {
98482,
},
["Aura de Qualificação"] = {
98486,
},
["Script de intro de Tarecgosa Ativado"] = {
98487,
},
["Vulcão Aquecido"] = {
98493,
},
["Explosão Meteórica"] = {
98508,
98529,
98817,
},
["Termômetro de Dholo"] = {
98511,
},
["Termômetro: Crédito Noroeste"] = {
98514,
},
["Termômetro: Crédito Nordeste"] = {
98515,
},
["Termômetro: Crédito Central"] = {
98516,
},
["Inferno Derretido"] = {
98518,
134664,
147878,
147879,
147880,
147881,
151675,
151680,
151701,
151742,
151744,
151774,
263440,
270021,
346506,
},
["Visual de Capturar Bandeira de Ponto - Sob controle da Aliança"] = {
98519,
},
["Termômetro: Aura de Gatilho da Poça Noroeste"] = {
98521,
},
["Termômetro: Aura de Gatilho da Poça Nordeste"] = {
98522,
},
["Termômetro: Aura de Gatilho da Poça Central"] = {
98523,
},
["Rocha Desmoronando"] = {
98524,
127256,
},
["Alerta de Meteoro"] = {
98525,
},
["Visual de Capturar Bandeira de Ponto - Sob controle da Horda"] = {
98527,
},
["Casco de Tartaruga Extinta"] = {
98533,
},
["Incêndio Meteórico"] = {
98534,
99071,
99073,
99133,
99146,
99566,
155158,
175396,
175811,
175814,
420219,
420220,
},
["Visual de Capturar Bandeira de Ponto - Aliança Contestada"] = {
98543,
},
["Trocar Detecção de Invis"] = {
98544,
},
["Visual de Capturar Bandeira de Ponto - Horda Contestada"] = {
98545,
},
["Detecção de Invisibilidade de Missão Genérica 17"] = {
98546,
},
["Usar Tambores da Guerra Assombrados"] = {
98547,
},
["Evocar Centelha de Rhyolith"] = {
98552,
98553,
},
["Visual de Capturar Bandeira de Ponto - Neutro"] = {
98554,
},
["Visual de Capturar Bandeira de Ponto - Estado Neutro"] = {
98555,
},
["Evocar Fragmento de Armadura"] = {
98557,
98558,
},
["Âmbar Antigo"] = {
98560,
},
["Inicializar Alinhamento"] = {
98563,
},
["Detecção de Invisibilidade de Missão Genérica 18"] = {
98564,
},
["Pterrorzinho"] = {
98571,
98576,
98577,
98582,
262819,
},
["Orbe em Chamas"] = {
98583,
98584,
},
["Estatueta Vodu"] = {
98587,
98588,
},
["Evocar Anren"] = {
98590,
},
["Morte de Elemental ao Contrário"] = {
98591,
},
["Coletar Essência da Asa Etérea"] = {
98592,
},
["Raiva Infernal"] = {
98596,
409973,
409975,
409980,
1231256,
},
["Alinhamento do Efeito de Caixa-de-céu"] = {
98599,
},
["Lançamento de Kalecgos"] = {
98603,
},
["Prep de Transformação de Clone"] = {
98604,
},
["Protegendo Thisalee"] = {
98613,
},
["Protegendo Dholo e Anren"] = {
98614,
},
["Marcar Local"] = {
98616,
},
["Lançar Teia"] = {
98618,
},
["Mata-passarinho"] = {
98628,
},
["Explosão da Pena"] = {
98629,
},
["Impacto do Mata-passarinho"] = {
98633,
},
["Evocar Disco de Tarecgosa"] = {
98634,
},
["Cancelar Carregar Ovo de Falcão de Fogo"] = {
98637,
},
["Ovo de Falcão de Fogo"] = {
98638,
},
["Ember Pool"] = {
98639,
},
["Crescer Periódico"] = {
98640,
},
["O santuário não pode sucumbir: Evocar Controlador"] = {
98644,
},
["O santuário não pode sucumbir: Evocar Rhyolith"] = {
98645,
},
["Enviar Ping para Criador de Demônios"] = {
98647,
},
["Enviar Ping Periódico"] = {
98648,
},
["Helen's Test Spell 2"] = {
98656,
},
["Poça de Brasas"] = {
98658,
98659,
98714,
142413,
},
["Expressão do Chefe Arygos 03"] = {
98661,
},
["Curativo no Druida"] = {
98662,
},
["Expressão do Chefe Arygos 04"] = {
98663,
},
["Expressão do Chefe Arygos 05"] = {
98664,
},
["Expressão do Chefe Arygos 06"] = {
98665,
},
["Crédito de Druida do Gadanho Ferido"] = {
98666,
},
["Expressão do Chefe Arygos 07"] = {
98667,
},
["Expressão do Chefe Arygos 08"] = {
98668,
},
["Expressão do Chefe Arygos 09"] = {
98669,
},
["Expressão do Chefe Arygos 10"] = {
98670,
},
["Expressão do Chefe Arygos 11"] = {
98671,
},
["Expressão do Chefe Arygos 12"] = {
98672,
},
["Cascos de Malorne"] = {
98673,
98674,
},
["O santuário não pode sucumbir: Evocar Câmera"] = {
98677,
},
["Ovo de Falcão de Fogo Recolhido"] = {
98680,
},
["Caixa Gorjeante"] = {
98681,
},
["Evocar Veículo de Resgate do Corvo da Tempestade"] = {
98693,
},
["Expressão do Chefe Kalecgos 04"] = {
98694,
},
["Expressão do Chefe Kalecgos 05"] = {
98695,
},
["Expressão do Chefe Kalecgos 06"] = {
98696,
},
["Expressão do Chefe Kalecgos 07"] = {
98697,
},
["Expressão do Chefe Kalecgos 08"] = {
98698,
},
["Forçar Lançamento de Evocação do Resgate do Corvo da Tempestade"] = {
98699,
},
["Reverse Cast Generic Invisible Beam (DEMON CREATOR)"] = {
98700,
},
["Martelada de Sulfuras"] = {
98703,
98706,
98708,
98710,
98713,
414864,
452156,
458248,
458249,
458743,
},
["Alvo do Raio da Câmera"] = {
98704,
},
["Interromper (PBTable)"] = {
98715,
},
["Cavalo-marinho Dominado"] = {
98718,
},
["Jogador Evoca Raios Lunares"] = {
98720,
},
["Evocar Raio Lunar Pequeno 01"] = {
98721,
},
["Visual de Raio Lunar (Pequeno)"] = {
98722,
},
["Animação VoaNadaAnda"] = {
98723,
},
["Evocar Raio Lunar Pequeno 02"] = {
98724,
},
["Forçar Filhote de Falcão de Fogo"] = {
98725,
},
["Enviar Ping de Saquear Filhote de Falcão de Fogo"] = {
98726,
},
["Guardião Alado"] = {
98727,
},
["Evocar Raio Lunar Pequeno 03"] = {
98729,
},
["Evocar Raio Lunar Pequeno 04"] = {
98730,
},
["Evocar Raio Lunar Pequeno 05"] = {
98731,
},
["Evocar Raio Lunar Pequeno 06"] = {
98732,
},
["Evocar Raio Lunar Pequeno 07"] = {
98735,
},
["Guardiãozinho Alado"] = {
98736,
},
["Evocar Local de Subida"] = {
98738,
},
["Evocar Raio Lunar Pequeno 08"] = {
98739,
},
["Medalhão A: Evocar Valstann"] = {
98741,
},
["Medalhão A: Evocar Rajaxx"] = {
98742,
},
["Ver Invis de Missão 29"] = {
98743,
100554,
105001,
119404,
},
["Medalhão B: Evocar Leyara"] = {
98744,
},
["Medalhão B: Evocar Fandral"] = {
98745,
},
["Medalhão B: Evocar Istaria"] = {
98746,
},
["Medalhão C: Evocar Leyara"] = {
98747,
},
["Medalhão C: Evocar Fandral"] = {
98748,
},
["Lançamento Reverso de Montaria (Primeiro Disponível)"] = {
98749,
},
["Evocar Raio Lunar Grande 02"] = {
98751,
},
["Medalhão A: Evocar Controlador"] = {
98752,
},
["Evocar Raio Lunar Grande 03"] = {
98755,
},
["Aura de Voo do Falcão de Fogo Treinado"] = {
98756,
101889,
},
["Evocar Falcão de Fogo Treinado"] = {
98757,
105002,
},
["Evocar Raio Lunar Grande 04"] = {
98758,
},
["Medalhão B: Evocar Controlador"] = {
98759,
},
["Medalhão C: Evocar Controlador"] = {
98760,
},
["Visual de Raio Lunar (Grande)"] = {
98763,
},
["Evocar Raio Lunar Grande 05"] = {
98772,
},
["Evocar Raio Lunar Grande 06"] = {
98773,
},
["Evocar Raio Lunar Grande 07"] = {
98774,
},
["Malhado até a Morte"] = {
98775,
},
["Evocar Raio Lunar Grande 08"] = {
98776,
},
["Evocar Raio Lunar Grande 09"] = {
98777,
},
["Evocar Raio Lunar Grande 10"] = {
98778,
},
["Evocar Raio Lunar Grande 11"] = {
98779,
},
["Evocar Raio Lunar Grande 12"] = {
98780,
},
["Evocar Raio Lunar Grande 13"] = {
98781,
},
["Cancelar Ovo de Falcão de Fogo Recolhido"] = {
98782,
},
["Evocar Raio Lunar Grande 14"] = {
98783,
},
["Evocar Raio Lunar Grande 15"] = {
98784,
},
["Evocar Raio Lunar Grande 16"] = {
98785,
},
["Evocar Raio Lunar Grande 17"] = {
98786,
},
["Evocar Raio Lunar Grande 18"] = {
98787,
},
["Evocar Raio Lunar Grande 19"] = {
98788,
},
["Evocar Raio Lunar Grande 20"] = {
98789,
},
["Evocar Raio Lunar Grande 21"] = {
98790,
},
["Evocar Raio Lunar Grande 22"] = {
98791,
},
["Evocar Raio Lunar Grande 23"] = {
98792,
},
["Pequena Ameaça Contra Arauto do Vento"] = {
98793,
},
["Evocar Assassino Ardilante"] = {
98794,
},
["Evocar Assassino Ardilante AICast"] = {
98795,
},
["Evocar Assassino Ardilante AICast Periódico"] = {
98796,
},
["Evocar Raio Lunar Grande 24"] = {
98797,
},
["Evocar Raio Lunar Pequeno 09"] = {
98798,
},
["Evocar Raio Lunar Pequeno 10"] = {
98799,
},
["Evocar Raio Lunar Pequeno 11"] = {
98800,
},
["Evocar Raio Lunar Pequeno 12"] = {
98801,
},
["Evocar Raio Lunar Pequeno 13"] = {
98802,
},
["Evocar Raio Lunar Pequeno 14"] = {
98803,
},
["Evocar Raio Lunar Pequeno 15"] = {
98804,
},
["Evocar Raio Lunar Pequeno 16"] = {
98805,
},
["Evocar Raio Lunar Pequeno 17"] = {
98806,
},
["Evocar Raio Lunar Pequeno 18"] = {
98807,
},
["Evocar Raio Lunar Pequeno 19"] = {
98808,
},
["Evocar Raio Lunar Pequeno 20"] = {
98809,
},
["Evocar Raio Lunar Pequeno 21"] = {
98810,
},
["Evocar Raio Lunar Pequeno 22"] = {
98811,
},
["Evocar Raio Lunar Pequeno 23"] = {
98812,
},
["Evocar Raio Lunar Pequeno 24"] = {
98813,
},
["Aspecto de Kalecgos"] = {
98814,
},
["Expressão do Chefe Arygos 13"] = {
98815,
},
["Pontaria de Atirador Perito"] = {
98818,
},
["Conclusão do Alinhamento"] = {
98820,
},
["Medalhão C: Transformação de Fandral"] = {
98821,
},
["Arco Letal"] = {
98822,
},
["Atualização de Fase da Fornalha"] = {
98825,
},
["Crédito de Ataque à Fornalha"] = {
98826,
},
["Forma de Corvo de Fogo"] = {
98827,
},
["Forma de Druida da Chama"] = {
98829,
},
["Cancelar Caixa-de-céu"] = {
98830,
},
["Aura de Fase Pós-alinhamento"] = {
98831,
},
["Aura Excluída de Disciplinas"] = {
98836,
},
["Queimadura nos Pés"] = {
98837,
},
["Vincular Elemental do Fogo"] = {
98838,
98999,
99044,
269918,
},
["[DND] Amedrontado"] = {
98841,
},
["Imune CC+Atordoar+Mover"] = {
98844,
},
["Soldado Pairar"] = {
98845,
},
["Atirar Teia"] = {
98847,
448362,
},
["Flutuador de Vidro para Pesca"] = {
98849,
},
["Evocar Ponto de Descida"] = {
98850,
99095,
99437,
},
["Doppelgänger"] = {
98852,
98854,
98865,
98866,
},
["Odiar Lista de Ameaça do Mestre"] = {
98855,
},
["Rastejante"] = {
98858,
},
["Visual da Base"] = {
98860,
106814,
},
["Defensor do Acampamento dos Rebeldes - Falhou"] = {
98862,
},
["Incêndio"] = {
98868,
98879,
98884,
98885,
},
["Chão Calcinado"] = {
98870,
98871,
131096,
212899,
371504,
371514,
},
["Evocar Tecelã"] = {
98872,
},
["Onda de Lava"] = {
98873,
98928,
229313,
229327,
229328,
229396,
375492,
375501,
375535,
402822,
403543,
403556,
407961,
410821,
},
["Onda de Lava (N)"] = {
98874,
},
["Onda de Lava (L)"] = {
98875,
},
["Onda de Lava (O)"] = {
98876,
},
["Evocar Tenente"] = {
98878,
},
["Crédito de Esteio, Ver Invis e Mudança de Fase"] = {
98890,
},
["Bastão Magnético"] = {
98891,
},
["Marcador de Boneco de Treinamento"] = {
98892,
},
["Evocar Aranita"] = {
98893,
98895,
99281,
217622,
221381,
260892,
260893,
266141,
},
["Meteor Rain"] = {
98897,
},
["HMC Dummy Effect Self 2"] = {
98901,
},
["HMC Dummy Effect Self 3"] = {
98902,
},
["HMC Dummy Effect Self 4"] = {
98904,
},
["HMC Dummy Effect Self 5"] = {
98905,
},
["Fumaça de Fah Jarakk"] = {
98910,
},
["Filha da Chama"] = {
98912,
},
["HMC Dummy Effect Current Target 2"] = {
98915,
},
["HMC Dummy Effect Current Target 3"] = {
98916,
},
["HMC Dummy Effect Periodic Aura"] = {
98917,
133347,
133365,
133366,
},
["Carga Magnética"] = {
98919,
399709,
399710,
399711,
399712,
399713,
},
["Detecção de Invisibilidade de Missão Genérica 19"] = {
98920,
},
["Anel do Castigador"] = {
98921,
},
["Marcar Árvore Druida, Estágio 2 Rastreamento de Missão"] = {
98922,
100553,
},
["Pegar Valstann"] = {
98923,
},
["Trocar Mãos"] = {
98925,
},
["Matar Valstann"] = {
98926,
},
["Invis"] = {
98929,
137106,
137189,
152540,
186932,
248603,
328120,
1236599,
},
["Brasa Sinalizadora"] = {
98934,
99859,
},
["Evocar Malfurion Tempesfúria"] = {
98935,
},
["HMC Dummy Effect Passenger 1"] = {
98936,
},
["HMC Dummy Effect Passenger 2"] = {
98937,
},
["HMC Dummy Effect Vehicle Hierarchy 1"] = {
98938,
},
["Disco de Evocação de Hallegosa"] = {
98939,
99094,
},
["Evocar General Taldris Lunapoente"] = {
98941,
},
["Cosmético – Impacto de Polimorfia (somente visual - muito grande)"] = {
98942,
},
["Evocar Disco do Dragão"] = {
98943,
99098,
},
["Jogador Lança Evocar Disco"] = {
98944,
99096,
},
["HMC Dummy Effect Vehicle Hierarchy 2"] = {
98945,
},
["Aura de Evocar Disco"] = {
98946,
},
["Irrupção de Espetos Obsidianos"] = {
98947,
98974,
98984,
98986,
},
["Transformação de Hallegosa"] = {
98948,
},
["Golpe de Cisão"] = {
98951,
98952,
98953,
99012,
},
["Sifão Azul"] = {
98954,
},
["Egg Satchel"] = {
98955,
},
["Item - Bônus 2P Cavaleiro da Morte Sangue T12"] = {
98956,
},
["Item - Bônus 4P Cavaleiro da Morte Sangue T12"] = {
98966,
},
["Item - Death Knight T12 DPS 2P Bonus"] = {
98970,
},
["Runa Fumegante"] = {
98971,
99055,
},
["Devastação Obsidiana"] = {
98973,
98979,
},
["Plataforma"] = {
98975,
230376,
232537,
},
["Caixa-de-céu do Infortúnio de Leyara"] = {
98978,
},
["Pré-visual de Invis"] = {
98983,
100153,
},
["Raio de Potencialização do Cajado"] = {
98985,
},
["Evocar Monstruosidade Obsidiana"] = {
98987,
},
["Forçar Lançamento de Evocação da Monstruosidade Obsidiana"] = {
98988,
},
["Mudança de Fase: Esteio Completado"] = {
98990,
},
["Temporizador de Fase de Conclusão do Esteio"] = {
98991,
},
["Mudança de Fase: Esteio Completado + Extra"] = {
98992,
},
["Item - Bônus 4P Cavaleiro da Morte DPS T12"] = {
98996,
},
["Cancelar Filamento de Teia de Aranha"] = {
98997,
},
["Tormento Flamejante"] = {
99000,
100165,
100166,
136071,
136072,
136073,
136074,
326792,
326796,
},
["Item - Bônus 2P Druida Feral T12"] = {
99001,
},
["Raio de Incorporação de Tarecgosa 00"] = {
99003,
},
["Asas"] = {
99004,
99005,
292875,
315502,
320816,
320818,
362973,
},
["Raio de Incorporação de Tarecgosa 01"] = {
99006,
},
["Fogo do Coração"] = {
99007,
408399,
408400,
408461,
},
["Raio de Incorporação de Tarecgosa 02"] = {
99008,
},
["Item - Bônus 4P Druida Feral T12"] = {
99009,
},
["Raio de Incorporação de Tarecgosa 03"] = {
99010,
},
["Cortina de Fumaça"] = {
99011,
311743,
312715,
411614,
411623,
430709,
441640,
445872,
},
["Item - Bônus 2P Druida Restauração T12"] = {
99013,
},
["Invocar Filhos"] = {
99014,
99050,
99051,
99054,
99056,
},
["Item - Bônus 4P Druida Restauração T12"] = {
99015,
},
["Remover Fase de Conclusão de Esteio do Criador de Demônio"] = {
99016,
},
["Vincular Feitiço Espreitador Elemental do Fogo 1"] = {
99018,
},
["Item - Bônus 2P Druida Equilíbrio T12"] = {
99019,
},
["Evocar Gwen"] = {
99022,
},
["Evocar Broll"] = {
99023,
},
["Evocar Thassarian"] = {
99024,
192281,
192283,
222219,
},
["Pulso de Tarecgosa"] = {
99025,
},
["Evocar Keeshan"] = {
99027,
274917,
},
["Evocar Girarroda"] = {
99028,
},
["Evocar Fargo"] = {
99030,
},
["Começar Conclusão do Evento de Esteio"] = {
99031,
},
["Evocar Moraes"] = {
99032,
},
["Aura de Pulso de Tarecgosa 00"] = {
99033,
},
["Aura de Pulso de Tarecgosa 01"] = {
99034,
},
["Arvoroso em Chamas"] = {
99035,
},
["Pulso de Tarecgosa 01"] = {
99036,
},
["Brilho do Bastão Magnético"] = {
99037,
},
["Animar Magma"] = {
99045,
100406,
100407,
100588,
269917,
},
["Vincular Feitiço Espreitador Elemental do Fogo 2"] = {
99046,
},
["Vincular Feitiço Espreitador Elemental do Fogo 3"] = {
99047,
},
["Devastação Fumegante"] = {
99048,
99052,
},
["Item - Bônus 4P Druida Equilíbrio T12"] = {
99049,
},
["Item - Bônus 2P Caçador T12"] = {
99057,
},
["Item - Bônus 4P Caçador T12"] = {
99059,
},
["Item - Bônus 2P Mago T12"] = {
99061,
},
["Item - Bônus 4P Mago T12"] = {
99064,
},
["Aura Guardiã de Malfurion"] = {
99066,
},
["Item - Bônus 2P Paladino Sagrado T12"] = {
99067,
},
["Aura da Runa"] = {
99068,
},
["Chamas do Paraíso"] = {
99069,
},
["Item - Bônus 4P Paladino Sagrado T12"] = {
99070,
},
["Item - Bônus 2P Paladino Proteção T12"] = {
99074,
},
["Chamas Íntegras"] = {
99075,
258917,
273140,
},
["Queimadura Meteórica"] = {
99076,
99083,
449561,
449566,
},
["Égide Flamejante"] = {
99090,
},
["Item - Bônus 4P Paladino Proteção T12"] = {
99091,
},
["Chamas do Fiel"] = {
99092,
},
["Item - Bônus 2P Paladino Retribuição T12"] = {
99093,
},
["Desarmar Golpe de Cisão"] = {
99102,
},
["Evocar Balão Verde"] = {
99104,
},
["Dummy Nuke"] = {
99105,
251336,
},
["Zagaia Cosmética"] = {
99106,
},
["Canção Negra"] = {
99107,
},
["Canção Gelante"] = {
99108,
},
["Canção Pacífica"] = {
99109,
},
["Balão Verde do Órfão"] = {
99110,
},
["Item - Bônus 4P Paladino Retribuição T12"] = {
99116,
},
["Balão Verde Sinal para Órfão"] = {
99120,
},
["[DND] 4.1 - Evento ZG - Caçador de Felinos - Abandonar Missão"] = {
99121,
},
["Bombardeio Fumegante"] = {
99122,
99124,
99141,
},
["Emboscada Flamejante"] = {
99127,
},
["Fogo Divino"] = {
99131,
99132,
},
["Item - Bônus 2P Sacerdote Curador T12"] = {
99134,
},
["Item - Bônus 4P Sacerdote Curador T12"] = {
99135,
},
["Chama Cauterizante"] = {
99136,
99152,
99153,
102129,
166727,
374251,
405068,
405098,
414575,
414576,
414577,
},
["Strafe Bunny"] = {
99140,
},
["Crepúsculo Giratório"] = {
99142,
99483,
99502,
},
["Barbante de Balão"] = {
99143,
},
["Item - Priest T12 Shadow 2P Bonus"] = {
99154,
},
["Item - Bônus 4P Sacerdote Sombras T12"] = {
99157,
},
["Chamas Negras"] = {
99158,
356844,
},
["Evocar Balão Amarelo"] = {
99159,
},
["Balão Amarelo do Órfão"] = {
99160,
},
["Balão Amarelo Sinal para Órfão"] = {
99161,
},
["Evocar Balão da Horda"] = {
99162,
},
["Balão da Horda do Órfão"] = {
99163,
},
["Balão da Horda Sinal para Órfão"] = {
99164,
},
["Evocar Balão da Aliança"] = {
99165,
},
["Balão da Aliança do Órfão"] = {
99166,
},
["Balão da Aliança Sinal para Órfão"] = {
99167,
},
["Ferimentos de Queimadura"] = {
99173,
182115,
182180,
314802,
423376,
},
["Item - Bônus 2P T12 Ladino"] = {
99174,
},
["Item - Bônus 4P T12 Ladino"] = {
99175,
},
["Ventos da Convalescença"] = {
99176,
99177,
99178,
99179,
101854,
},
["Evocar Recuperação dos Ventos"] = {
99183,
99184,
},
["Burnt Tree Visual"] = {
99185,
},
["Futuro em Chamas"] = {
99186,
},
["Devastação das Chamas"] = {
99187,
},
["Mestre das Chamas"] = {
99188,
384174,
1217750,
},
["Corrente de fogo"] = {
99189,
},
["Item - Bônus 2P T12 Restauração Xamã"] = {
99190,
},
["Item - Bônus 4P T12 Restauração Xamã"] = {
99195,
},
["Presença de Tarecgosa"] = {
99197,
},
["Ritual da Chama"] = {
99199,
99208,
208873,
427974,
427984,
443727,
443734,
443775,
443824,
443825,
443901,
},
["Evocar Facilitador"] = {
99201,
},
["Domando as Chamas"] = {
99202,
},
["100% de Redução de Ameaça"] = {
99203,
282723,
},
["Item - Bônus 2P T12 Elemental Xamã"] = {
99204,
},
["Item - Bônus 4P T12 Elemental Xamã"] = {
99206,
},
["Item - Bônus 2P T12 Aperfeiçoamento Xamã"] = {
99209,
},
["Fogo da Tempestade"] = {
99212,
},
["Item - Bônus 4P T12 Aperfeiçoamento Xamã"] = {
99213,
},
["Meteoro Derretido"] = {
99215,
99274,
99553,
99554,
100055,
100059,
102109,
102110,
105020,
105021,
105022,
105338,
108832,
110278,
261587,
},
["Visual Próximo de Chamas Devoradoras"] = {
99216,
},
["Visual Médio de Chamas Devoradoras"] = {
99217,
},
["Visual Longe de Chamas Devoradoras"] = {
99218,
},
["Item – Bônus 2P T12 Bruxo"] = {
99220,
},
["Diabrete de Fogo"] = {
99221,
},
["Controlador de Evocar Árvore Queimada"] = {
99227,
},
["Item – Bônus 4P T12 Bruxo"] = {
99229,
},
["Item - Bônus 2P T12 DPS Guerreiro"] = {
99234,
},
["Ataque Flamejante"] = {
99237,
},
["Item - Bônus 4P T12 DPS Guerreira"] = {
99238,
},
["Item – Bônus 2P T12 Proteção Guerreiro"] = {
99239,
},
["Item – Bônus 4P T12 Proteção Guerreiro"] = {
99242,
},
["Druida das Chamas"] = {
99244,
99245,
},
["Druida da Chama"] = {
99246,
427655,
},
["Roubando Crédito"] = {
99249,
},
["Queima Gloriosa"] = {
99252,
146038,
146039,
153926,
167629,
167630,
1327684,
1327689,
1327693,
1327702,
1327742,
1327748,
1327749,
},
["Atormentado"] = {
99257,
99489,
130131,
212178,
246115,
312502,
339901,
350123,
350649,
353429,
356598,
},
["Fragmentos do Tormento"] = {
99259,
99260,
},
["Onda de Tormento"] = {
99261,
1271743,
},
["Centelha Vital"] = {
99262,
394552,
443176,
443177,
},
["Chama Vital"] = {
99263,
1262659,
1263408,
},
["Pedregulho Derretido"] = {
99265,
99275,
99602,
99603,
175566,
175567,
252731,
252733,
252734,
315978,
315983,
315984,
315985,
332879,
372107,
372108,
372110,
372810,
372811,
372819,
372832,
384472,
384829,
401748,
401753,
401766,
402380,
402429,
402432,
402433,
402434,
402435,
402436,
402438,
402439,
402440,
402441,
402442,
402445,
402446,
402447,
402448,
402449,
1306272,
},
["Rachadura do Meteoro"] = {
99266,
},
["Meteoro Vivo"] = {
99267,
99268,
99269,
99279,
99317,
100277,
100278,
100911,
},
["Veneno Volátil"] = {
99276,
99278,
99280,
412333,
},
["Mísseis arcanos"] = {
99282,
99283,
139672,
},
["Desaparecer Tubarão"] = {
99285,
},
["Oferecer Bolos de Arroz Abençoados"] = {
99290,
},
["Iraflama"] = {
99292,
388107,
390192,
390197,
428361,
428362,
428363,
428364,
},
["Mísseis Adicionais do Impacto de Meteoro"] = {
99293,
},
["Alimentar Bicho-da-seda"] = {
99294,
},
["Vínculo Arcano"] = {
99295,
},
["Aliança Sub Porta Teleporte"] = {
99299,
},
["Horda Sub Porta Teleporte"] = {
99300,
},
["Transformar Meteoro Vivo"] = {
99301,
},
["Estilhaçar Porta"] = {
99302,
},
["Oferecer Costelas"] = {
99307,
},
["Cozinhar Costelas"] = {
99309,
},
["Socar Arroz"] = {
99314,
},
["Isca de Verme Carniceiro"] = {
99315,
},
["FDA Enviar Ping"] = {
99320,
99344,
},
["Aura de Ar de Thrall"] = {
99324,
101161,
},
["Lodo a rodo: Criar Mantel de Fungo Viscoso"] = {
99325,
},
["Cargas das Chamas Cauterizantes"] = {
99326,
},
["Verme de Fogo Cosmético"] = {
99327,
},
["Lodo a rodo: Criar Fungo Viscoso"] = {
99328,
},
["Chuva de Veneno"] = {
99333,
},
["Filetar Bagre Gigante"] = {
99334,
},
["Pegar Bebê Polvo"] = {
99339,
99340,
},
["Cancelar Elekk do Kessel"] = {
99341,
},
["Lâminas de Balroc"] = {
99342,
},
["Prisão Elemental (Uldum): Evocar Controlador"] = {
99345,
},
["Lâmina Inferno"] = {
99350,
},
["Golpe Inferno"] = {
99351,
143962,
162322,
174509,
174510,
174511,
269072,
},
["Lâmina da Dizimação"] = {
99352,
},
["Golpe Dizimador"] = {
99353,
309858,
},
["Tudo a lesma lerda: Criar mantel de Lesma"] = {
99356,
},
["Tudo a lesma lerda: Criar Lesma"] = {
99357,
},
["Prisão Elemental (Uldum): Barra de Poder"] = {
99358,
},
["Prisão Elemental (Uldum): Script de Gatilho de Evento/Caixa-de-céu"] = {
99360,
},
["Fome"] = {
99361,
129812,
134667,
142630,
143358,
144747,
146498,
152647,
180864,
191727,
213320,
280037,
280754,
280824,
302302,
327092,
438490,
439069,
439070,
439333,
},
["Descontrole"] = {
99362,
103953,
103955,
155221,
155222,
155520,
162275,
185733,
185734,
195388,
195392,
195394,
241590,
241591,
241592,
248330,
260333,
260334,
281936,
281940,
287510,
328910,
328929,
331927,
331933,
335282,
355432,
463331,
1214254,
1225227,
1259020,
1276165,
},
["Evocar Local de Subida 2"] = {
99366,
},
["Feitiço de Gatilho do Verme de Lava"] = {
99367,
},
["Alma Incendiária"] = {
99369,
},
["Prisão Elemental (Uldum): Evocar Vórtex Elemental"] = {
99377,
},
["Giro Lento"] = {
99380,
},
["Gatilho Geral 1 na Plataforma"] = {
99382,
},
["Visual de Ciclone Duplo"] = {
99385,
},
["Remover Isca de Verme Carniceiro"] = {
99387,
},
["Selecionar Marcação"] = {
99388,
100358,
},
["Vínculo"] = {
99389,
99390,
100359,
100360,
211982,
211983,
288790,
312168,
318408,
318410,
321040,
321413,
326568,
328903,
440761,
},
["Essência da Azul"] = {
99391,
214653,
},
["Restauração Crepuscular"] = {
99392,
329414,
339545,
339546,
339547,
1266580,
},
["Explosão Queimante"] = {
99400,
},
["Erupção de Gelo"] = {
99407,
99408,
179156,
270023,
377608,
},
["Sugar Veneno"] = {
99411,
},
["Prisão Elemental (Uldum): Evocar Thrall"] = {
99415,
},
["Defensor de Grom'gol - Falhou"] = {
99420,
},
["Pegar Lagostim"] = {
99424,
},
["Aura de Montaria de Lagostim"] = {
99425,
},
["Nuvem Incendiária"] = {
99426,
99427,
},
["Mostrar Jovem Ferroqueixo"] = {
99429,
},
["Alimente o Sapujo"] = {
99431,
},
["Essência do Verde"] = {
99433,
},
["Estado do Chapéu do Pescador"] = {
99434,
},
["Isca de Grimnur"] = {
99435,
},
["Cancelar Isca de Grimnur"] = {
99436,
},
["Filetar Bagre-cego"] = {
99438,
},
["Protetores de Mão de Elemêntio Eterno"] = {
99440,
},
["Manoplas da Chama Sagrada"] = {
99441,
},
["Luvas de Fogo de Dragão"] = {
99443,
},
["Luvas das Chamas Impiedosas"] = {
99445,
},
["Garras do Mal"] = {
99446,
},
["Luvas da Lua Divinas"] = {
99447,
},
["Guantes da Realidade Alterada"] = {
99448,
},
["Meias-luvas Infernais de Dom Tayo"] = {
99449,
},
["Cancelar Pegar Lagostim"] = {
99451,
99466,
},
["Coturnos dos Senhores Poderosos"] = {
99452,
},
["Botas Espelhadas"] = {
99453,
},
["Botas de Elemêntio Forjadas em Brasa"] = {
99454,
},
["Escarpes de Escama Terrana"] = {
99455,
},
["Palmilhas do Fogo Extinto"] = {
99456,
},
["Botinas do Ofício"] = {
99457,
},
["Ladrinas Etéreas"] = {
99458,
},
["Botas do Sonho Eterno"] = {
99459,
},
["Botas da Chama Negra"] = {
99460,
},
["Poder Flamejante"] = {
99461,
99462,
100532,
100636,
},
["Borrifo Fervente"] = {
99463,
},
["Muda"] = {
99464,
99465,
99504,
100836,
100839,
},
["[DND] Aventureiro Envenenado Cintila"] = {
99467,
},
["Mod Visão de Aura – Missão Específica à Zona 1"] = {
99468,
},
["Remover Mod Visão de Aura – Missão Específica à Zona 1"] = {
99470,
},
["Pescaria: Criar Mantel de Lagostim do Lago da Ferradura"] = {
99471,
},
["Pescaria: Criar Lagostim do Lago da Ferradura"] = {
99473,
},
["Criar Iscomática Gnômica"] = {
99474,
},
["4.1 – Evento ZG – Abandonar Missão 01 [DND]"] = {
99475,
},
["O Beijo da Viúva"] = {
99476,
99506,
},
["Oferecer Rações"] = {
99479,
},
["Dormir (Prioridade Ultra-alta)"] = {
99480,
},
["Portal de Retorno"] = {
99481,
99482,
},
["Looping Stand Anim Kit, Variant 3"] = {
99484,
102428,
},
["Looping Stand Anim Kit, Variant 4"] = {
99485,
102427,
},
["Pegar Galinha"] = {
99486,
99487,
},
["Mudança de Fase do Nexus"] = {
99488,
},
["Entrega de Cerveja"] = {
99491,
},
["Cancelar Entrega de Cerveja"] = {
99492,
},
["Cancelar Entrega de Cerveja (marcado)"] = {
99493,
},
["Raio de Sombra"] = {
99494,
173202,
173203,
173205,
173314,
186781,
246540,
320014,
331765,
},
["Cintilar"] = {
99495,
274744,
296259,
320185,
320188,
320234,
355641,
1231309,
},
["Evocar Espreitador do Raio"] = {
99499,
99501,
220654,
},
["Abrir Pinha de Mulgore"] = {
99500,
},
["Levantar a Lava"] = {
99503,
},
["Pluma Derretida Cosmética"] = {
99507,
},
["Arremessar Sapo"] = {
99508,
332533,
332537,
346389,
},
["Simular Presença da Aliança"] = {
99511,
},
["Assar Pão Condimentado de Mulgore"] = {
99512,
},
["[DND] Arremessar Sapo - Crédito"] = {
99513,
},
["Moer Milho"] = {
99514,
},
["Contagem Regressiva"] = {
99515,
99516,
99517,
99518,
99519,
133933,
322436,
338309,
342689,
342891,
363644,
382003,
394884,
417579,
439894,
},
["Escolher Batatas Perfeitas"] = {
99520,
},
["Selecionar Temperos Saborosos"] = {
99521,
},
["Encontrar Peixe Fresco"] = {
99522,
},
["Encontrar Ave Fresca"] = {
99523,
},
["[DND] Dar Rã"] = {
99524,
},
["[DND] Dar Kit de Disfarce"] = {
99525,
},
["Evocar Poder Flamejante"] = {
99528,
},
["Evocar Nuvem Incendiária"] = {
99529,
},
["Manto de Pelego Cruel"] = {
99535,
},
["Manto de Pele Cruel"] = {
99536,
},
["Capa de Seribrasa Cruel"] = {
99537,
},
["Evocar Jato de Lava"] = {
99538,
},
["Anel de Safira Cruel"] = {
99539,
},
["Elo de Âmbar Raro Cruel"] = {
99540,
},
["Sinete de Rubi Cruel"] = {
99541,
},
["Colar de Safira Cruel"] = {
99542,
},
["Pingente de Âmbar Raro Cruel"] = {
99543,
},
["Gargantilha de Rubi Cruel"] = {
99544,
},
["Transformação do Novato do Gadanho Flamejante"] = {
99550,
100350,
},
["Jato de Lava"] = {
99552,
},
["Evocar Jatos de Lava"] = {
99555,
},
["Portal dos Druidas"] = {
99556,
99664,
},
["Teleporte para as Terras do Fogo"] = {
99557,
100056,
100508,
},
["Impacto Meteórico"] = {
99558,
},
["Prisão do Crepúsculo"] = {
99561,
},
["Portal de Fogo Cosmético"] = {
99564,
},
["Aura de Prevenção do Poder Flamejante"] = {
99565,
},
["Erupção Derretida"] = {
99572,
99573,
99580,
99581,
99582,
148139,
148147,
200481,
200509,
200591,
207292,
207294,
270365,
274005,
274012,
306788,
306789,
306794,
306820,
306898,
306899,
306900,
307205,
346209,
346210,
346212,
359051,
374366,
374367,
375547,
375557,
378141,
378828,
403101,
403110,
403112,
406593,
406594,
428971,
428988,
428991,
432277,
},
["Efeito de Criação de Orbe Atemporal"] = {
99577,
},
["Hipogrifinho Cenariano"] = {
99578,
},
["Seta Derretida"] = {
99579,
},
["Permissão"] = {
99594,
306614,
306671,
306674,
},
["Kit de Substituição de Animação de Alysrazor"] = {
99595,
},
["Atração Ardente"] = {
99598,
99599,
99614,
},
["Evocar Elementais do Fogo"] = {
99600,
99601,
225168,
225170,
225176,
225177,
},
["Repetição de Corrida de Alysrazor"] = {
99604,
},
["Salva Derretida"] = {
99611,
},
["Fiery Web Spin"] = {
99615,
99616,
99617,
},
["Reflexão da Lua"] = {
99619,
},
["Penugem da Fênix"] = {
99620,
99738,
},
["Lançador de Esquilos do Flintlocke"] = {
99621,
99623,
100587,
},
["Flintlocke's Woodchucker (DND)"] = {
99622,
},
["Mira de Esquilo"] = {
99624,
},
["Raio de Orbe Atemporal"] = {
99627,
101026,
},
["Aura de Água de Thrall"] = {
99628,
},
["Salto Temerário"] = {
99629,
99633,
99646,
107526,
130188,
130189,
469646,
469773,
472052,
472053,
472054,
472081,
1253270,
1283244,
1283247,
1296448,
},
["Efeito de Impacto de Orbe Atemporal"] = {
99632,
},
["Visual de Nova Sagrada (Base)"] = {
99634,
},
["Prisão Elemental (Vashj'ir): Evocar Controlador"] = {
99635,
},
["Prisão Elemental (Vashj'ir): Barra de Poder"] = {
99642,
105113,
105274,
},
["Detecção de Invisibilidade do Olho Atemporal 15"] = {
99645,
},
["Cancelar Ver Invis"] = {
99648,
103052,
},
["Chamas Reativas"] = {
99649,
99650,
},
["Fura-miolo"] = {
99652,
},
["Lâmina Enfeitiçada de Elemêntio Magistral"] = {
99653,
},
["Martelo de Elemêntio Forjado a Luz"] = {
99654,
},
["Escalpelador com Gume de Elemêntio"] = {
99655,
},
["Defensora de Feitiços de Pírio"] = {
99656,
},
["Guardião Inquebrantável"] = {
99657,
},
["Lâmina Mortal de Elemêntio Magistral"] = {
99658,
},
["Cadeira de Cogumelo"] = {
99659,
},
["Ceifador do Caçador de Bruxas"] = {
99660,
},
["Prisão Elemental (Vashj'ir): Evocar Thrall (Evento A)"] = {
99661,
},
["Teleporte para o Recrescimento das Terras do Fogo"] = {
99662,
},
["Ursinho de Hyjal"] = {
99663,
101673,
},
["Prisão Elemental (Vashj'ir): Evocar Varian (Evento A)"] = {
99665,
},
["Prisão Elemental (Vashj'ir): Sobrescrever Animação de Natação Genérica"] = {
99666,
},
["Açoitadeira Carmesim"] = {
99668,
},
["Teleporte de Tarecgosa"] = {
99670,
},
["Apagão da Saída do Falcão de Fogo"] = {
99672,
},
["Teleporte de Retorno para a Fornalha"] = {
99673,
},
["Retorno à Fornalha"] = {
99674,
},
["Prisão Elemental (Vashj'ir): Evocar Thrall (Evento B)"] = {
99675,
},
["Prisão Elemental (Vashj'ir): Evocar Aggra (Evento B)"] = {
99676,
},
["Prisão Elemental (Vashj'ir): Evocar Criança Orc Macho (Evento C)"] = {
99677,
},
["Prisão Elemental (Vashj'ir): Evocar Criança Orc Fêmea (Evento C)"] = {
99678,
},
["Prisão Elemental (Vashj'ir): Evocar Thrall (Evento C)"] = {
99679,
},
["Prisão Elemental (Vashj'ir): Evocar Aggra (Evento C)"] = {
99680,
},
["Martelo da Perdição"] = {
99681,
470132,
1229317,
},
["Prisão Elemental (Vashj'ir): Evocar Martelo da Perdição (Evento A)"] = {
99682,
},
["Prisão Elemental (Vashj'ir): Canal de Câmera"] = {
99683,
},
["Marés Turbulentos"] = {
99688,
},
["Resgatar Aggra"] = {
99689,
},
["Hora do Jantar"] = {
99693,
99694,
335105,
347399,
},
["Fale com Kurdran em Kirthaven [Interno Apenas]"] = {
99696,
},
["Prisão Elemental (Vashj'ir): Evocar Aggra (Evento D)"] = {
99697,
},
["Prisão Elemental (Vashj'ir) - Estado Onírico"] = {
99698,
},
["Prisão Elemental (Vashj'ir): Evocar Thrall (Evento D)"] = {
99701,
},
["Prisão Elemental (Vashj'ir): Evocar Hidrius (Evento D)"] = {
99703,
},
["Ajoelhem-se Perante as Chamas!"] = {
99705,
},
["Magia Solta"] = {
99709,
99941,
},
["Portal para Gelarra"] = {
99710,
},
["Séssil"] = {
99716,
237939,
},
["Evocar Filhote Voraz"] = {
99723,
100363,
},
["Saltar para"] = {
99724,
99726,
},
["Sementes de Fogo"] = {
99727,
99728,
99729,
357429,
357430,
357435,
},
["Chamado de Mylune"] = {
99732,
100155,
},
["Cosmética Prolemadre Flamejante"] = {
99734,
},
["Canal de Objeto das Terras do Fogo"] = {
99750,
},
["Rituais de Chamas"] = {
99751,
99759,
316087,
316090,
316092,
},
["Chamas do Falcão de Fogo"] = {
99752,
99762,
99802,
99804,
},
["Bofetada Flamejante"] = {
99756,
99757,
},
["Homenzinho de Palha"] = {
99767,
},
["Expressão do Chefe Tarecgosa 04"] = {
99774,
},
["Vórtice de Fogo"] = {
99793,
99794,
},
["Chama de Fandral"] = {
99795,
99796,
},
["Trocar Câmera"] = {
99799,
},
["Troféu do Jogador Inicializar"] = {
99805,
99869,
},
["Enviar Ping para Tarecgosa"] = {
99806,
99874,
},
["Feitichama"] = {
99807,
99809,
134234,
134235,
},
["Tenazes de Fogo"] = {
99811,
99812,
100768,
100769,
},
["Destruir Clones"] = {
99815,
99873,
},
["Tornado de Fogo"] = {
99816,
99817,
},
["Refluxo Mágico"] = {
99819,
},
["Chamado de Mylune - Evocar Criatura"] = {
99820,
},
["Quente! Quente! Quente!"] = {
99821,
409873,
458644,
},
["Tracking"] = {
99826,
},
["Arrancar Membro"] = {
99832,
},
["Armadilha da Prisão de Cristal"] = {
99836,
},
["Efeito da Armadilha da Prisão de Cristal"] = {
99837,
},
["Lançar Armadilha Imolante"] = {
99839,
},
["Ruptura de Magma"] = {
99840,
99841,
99842,
100003,
},
["Garra de Fogo"] = {
99843,
99844,
},
["Fixate"] = {
99849,
},
["Cosmético - Correntes (Feravil)"] = {
99858,
},
["Das Profundezas Obscuras"] = {
99866,
},
["Anel de Fogo da Lava"] = {
99870,
},
["Filamento de Teia de Cinzas"] = {
99879,
},
["Evocar Alexstrasza"] = {
99880,
399759,
},
["Evocar Nozdormu"] = {
99883,
},
["Chama Distante"] = {
99899,
},
["Evocar Lançamento Completo e Mudança de Fase"] = {
99900,
108994,
109918,
},
["Poder Zero + Regen Zero"] = {
99905,
118357,
},
["Tira Isso de Mim!"] = {
99906,
99909,
},
["Beijo Carmesim"] = {
99910,
99911,
},
["Casca Inquebrantável"] = {
99913,
},
["Lançar Tora"] = {
99915,
193346,
203689,
400788,
400796,
},
["Incendiar Elemental"] = {
99916,
},
["Chama Furiosa"] = {
99917,
99918,
169741,
169742,
442186,
},
["Energia de Alysrazor Completa"] = {
99920,
},
["Incendiado"] = {
99922,
242745,
244473,
248815,
1214181,
1264205,
},
["Transformação de Afiagarra do Gadanho Flamejante"] = {
99923,
},
["Remover Transformação do Gadanho Flamejante"] = {
99924,
},
["Força Total"] = {
99925,
207972,
207973,
207974,
207975,
207976,
207977,
245759,
268415,
268417,
473214,
},
["Pegando Maçãs"] = {
99926,
},
["[DND] Dousing Agent - Quest Credit"] = {
99930,
},
["Cancelar Aura de Asas de Chamas"] = {
99932,
},
["Cancelar Múltipla Aura de Pluma Derretida"] = {
99933,
},
["Ferida Grotesca"] = {
99936,
99937,
280569,
},
["Impacto de Tora"] = {
99938,
193347,
203688,
},
["Sobrequeima"] = {
99939,
99940,
99942,
},
["Quebrar Chão"] = {
99944,
},
["Portal de Sombras"] = {
99946,
99953,
},
["Evocar Portal de Sombras"] = {
99949,
99950,
},
["Cancelar Penalidade do Portal de Sombras"] = {
99954,
},
["Prisão Elemental (Geodomo): Evocar Controlador"] = {
99955,
},
["Prisão Elemental (Geodomo): Barra de Poder"] = {
99961,
},
["Chocar Ovo de Teia de Cinzas"] = {
99967,
},
["Fantasia de Aboborito"] = {
99976,
},
["Tatu-bomba"] = {
99982,
131650,
},
["Prisão Elemental (Geodomo): Evocar Thrall (Evento D)"] = {
99983,
},
["Tenazes Mornos"] = {
99984,
99987,
},
["Trampolim"] = {
99985,
},
["Alvo da Lança"] = {
99988,
},
["Estouro Volátil"] = {
99990,
287564,
290043,
334161,
341198,
345680,
1215156,
1215193,
1232606,
1232607,
1232611,
1232623,
1232634,
1240199,
1243151,
1243351,
1263816,
},
["Injeção Convulsiva"] = {
99991,
},
["Teia de Cinzas"] = {
99992,
99994,
100017,
},
["Prevenção de Teia de Cinzas"] = {
99995,
},
["Aura Fumegante"] = {
99997,
464532,
},
["Fogo no Chão"] = {
99998,
100040,
},
["Prisão Elemental (Geodomo): Explosão do Thrall"] = {
100004,
},
["Visual da Lança"] = {
100005,
},
["Prisão Elemental (Geodomo): Explosão do Thrall 2"] = {
100006,
},
["Evocar Aranitas Teia de Cinzas"] = {
100009,
},
["Adotar Um Filhote"] = {
100018,
},
["Adotar 10 Filhotes"] = {
100019,
},
["Mordida Insolente"] = {
100020,
},
["Aura de Berserk de Alysrazor"] = {
100021,
},
["Aura de Berserk de Alysrazor 2"] = {
100022,
},
["Cancelar Marcação"] = {
100023,
100362,
},
["Pegar Lança"] = {
100026,
116350,
116353,
320146,
1291452,
},
["Lâmina de Alysra"] = {
100029,
100038,
},
["Test Spell"] = {
100037,
182100,
198406,
199342,
263441,
291861,
292994,
317743,
342465,
1219080,
},
["[DND] Hallow's End Event"] = {
100043,
},
["Detecção de Invisibilidade de Missão Genérica 22"] = {
100044,
},
["Expressão do Chefe Tarecgosa Morte"] = {
100045,
},
["Seda de Teia Abrasadora"] = {
100048,
},
["Evocar Tatu-bomba"] = {
100053,
100054,
},
["Porta de Teia"] = {
100062,
},
["Devoção Enlouquecida"] = {
100064,
},
["Hyjal Bear Cub Bounce Effect"] = {
100067,
},
["Salva Incandescente"] = {
100069,
100070,
100071,
100072,
100073,
100074,
100075,
121181,
121182,
138651,
150474,
150475,
150682,
166817,
166818,
166820,
166821,
167053,
457503,
457525,
457526,
457562,
},
["Pancada na Esquerda"] = {
100076,
100090,
},
["Pancada na Direita"] = {
100078,
100091,
},
["Paulada na Cabeça"] = {
100080,
100089,
353092,
},
["Cócegas"] = {
100082,
100092,
},
["Empurrar para Direita"] = {
100084,
299113,
},
["Empurrar para Esquerda"] = {
100085,
299103,
},
["Empurrar para Frente"] = {
100086,
281171,
299114,
},
["Empurrar para Trás"] = {
100087,
},
["Generic Dummy Cast"] = {
100088,
},
["Piromania!"] = {
100093,
},
["Impacto de Chamas"] = {
100094,
101223,
},
["Barragem Firoclástica"] = {
100095,
},
["Evocar Filhote Fumegante"] = {
100096,
},
["Chamado da Sujeira do Ovo Derretido"] = {
100097,
100098,
},
["Xplosão Cosmética do Ovo de Alysrazor"] = {
100099,
},
["Bola de Fogo Magnética da Ricket"] = {
100100,
},
["Atormentado pela Chama"] = {
100102,
100247,
},
["Corte Furioso"] = {
100130,
187342,
202539,
221170,
231824,
},
["Tormenta de Fogo"] = {
100136,
100797,
100799,
100802,
},
["Agro ao Criador de Demônios"] = {
100142,
135995,
},
["Chama Intensa"] = {
100144,
100150,
},
["Chamado de Mylune - Evocar Borboletas"] = {
100148,
},
["Chamado de Mylune - Evocar Coelhinhos"] = {
100149,
},
["Chamado de Mylune - Evocar Cervo"] = {
100151,
},
["Bênção da Petramáter"] = {
100152,
},
["Poder Derretido"] = {
100157,
100158,
},
["Sussurro de Tarecgosa 00"] = {
100159,
},
["Desconfiado"] = {
100167,
172662,
172705,
193448,
354061,
},
["Prisão Elemental (Geodomo): Evocar Controlador de Therazane"] = {
100168,
},
["Mundo em Chamas"] = {
100171,
203280,
422061,
422172,
422185,
422187,
422188,
422189,
422190,
422192,
422193,
422232,
422234,
422242,
422243,
422495,
457441,
457586,
464411,
464412,
464413,
464414,
467394,
},
["Ardilanta"] = {
100191,
},
["Forma de Tauren"] = {
100200,
},
["Evocar Inferno Rastejante"] = {
100220,
},
["Inferno Rastejante"] = {
100221,
100222,
100223,
100237,
},
["Aura Mestre do Inferno Rastejante"] = {
100224,
},
["Caminho da Terra"] = {
100225,
},
["Prisão Elemental (Geodomo): Evocar Veículo de Caminho da Terra"] = {
100226,
},
["Salto do Druida das Chamas"] = {
100228,
},
["Portal Lendário Cosmético"] = {
100233,
},
["Salto do Druida das Chamas Transformação Felina"] = {
100234,
},
["Salto do Druida das Chamas Cancelar Transformação Felina"] = {
100235,
},
["Cancelar Forma"] = {
100236,
},
["Vulnerabilidade à Armadilha de Magma"] = {
100238,
},
["Animação Padrão Sem Variação - baixa prioridade"] = {
100241,
},
["Teleportar Jogador para NEXUS LENDÁRIO"] = {
100244,
},
["Galho de Nordrassil Chefe Cosmético"] = {
100255,
},
["Torrente de Fogo"] = {
100262,
100264,
100267,
1265992,
},
["Girar Casca"] = {
100263,
100273,
126820,
126821,
139178,
139182,
147427,
147429,
147570,
147571,
147590,
147591,
202291,
202292,
250212,
250213,
394701,
394707,
424744,
424746,
427189,
427190,
454375,
454377,
1291759,
1291777,
1291916,
1291917,
1291918,
1291919,
1296061,
1296062,
1296070,
},
["Derreter"] = {
100265,
372538,
402759,
466695,
466703,
466710,
1235402,
1269376,
},
["Legendary Dummy Cast"] = {
100266,
},
["Teleporte para a Brecha Abissal"] = {
100268,
},
["Dummy"] = {
100269,
120098,
130525,
157369,
157370,
157371,
157372,
157373,
157394,
157395,
157396,
157397,
157547,
157568,
157571,
157573,
157993,
157995,
157998,
162390,
162433,
166409,
167139,
167150,
168219,
169874,
181002,
181003,
181014,
181039,
182857,
186069,
187685,
187691,
188075,
188469,
189151,
189171,
191697,
192169,
193467,
195657,
228628,
244411,
244452,
244459,
244492,
244537,
247984,
251508,
252002,
257958,
258795,
259304,
279331,
279334,
279338,
279339,
279343,
279344,
279345,
279346,
279348,
279350,
279351,
279352,
279354,
279355,
279356,
279357,
279417,
279418,
279419,
279420,
279421,
279422,
279424,
279425,
279428,
279429,
279431,
279432,
285509,
288264,
289824,
289825,
289826,
289827,
289828,
289829,
289830,
289831,
289832,
289833,
289835,
289837,
289838,
289839,
289840,
289841,
290192,
290193,
290854,
296338,
296677,
310776,
320000,
370118,
370609,
391633,
427218,
464773,
1219326,
},
["Defensor Abençoado de Nordrassil"] = {
100274,
100275,
100276,
100298,
100325,
},
["Aura de Animado"] = {
100309,
},
["Transformar (Malfurion)"] = {
100310,
},
["Transformar (Hamuul)"] = {
100311,
},
["Submergir Pernas"] = {
100312,
},
["Prisão Elemental (Vashj'ir): Evocar Hidrius (Abertura)"] = {
100313,
},
["Prisão Elemental (Vashj'ir): Evocar Hidrius Controlador"] = {
100314,
},
["Chapéu Mágico de Mago"] = {
100320,
},
["Chapéu Chique"] = {
100321,
},
["Animado"] = {
100322,
124338,
155665,
176234,
205650,
208870,
1224312,
},
["Fixação Derretida"] = {
100324,
},
["Galho de Nordrassil Vitória Cosmética"] = {
100326,
},
["Criar Lançador Lendário Fase 1"] = {
100327,
},
["Familiar Felino"] = {
100330,
},
["Mãos Brilhantes"] = {
100331,
145496,
335359,
},
["Corcel de Guerra Cruel"] = {
100332,
},
["Lobo de Guerra Cruel"] = {
100333,
},
["Crédito de Área dos Abismos Ígneos"] = {
100334,
},
["Interagir com Runa 7"] = {
100338,
},
["Interagir com Runa 8"] = {
100339,
},
["Ativar Aparição"] = {
100341,
},
["Atrair o Senhor do Fogo"] = {
100342,
100344,
100345,
},
["Canção Festiva"] = {
100343,
100348,
},
["Curar Pernas"] = {
100346,
},
["Cancelar Defensor Abençoado de Nordrassil"] = {
100347,
},
["Suprimir Regeneração Imediata"] = {
100364,
},
["Comida Generosa"] = {
100365,
100374,
100376,
100379,
},
["Prisão Elemental (Geodomo): Explosão de Pedra do Thrall A"] = {
100366,
},
["Bebida Generosa"] = {
100367,
},
["Prisão Elemental (Geodomo): Explosão de Pedra do Thrall B"] = {
100369,
},
["Prisão Elemental (Geodomo): Explosão de Pedra do Thrall C"] = {
100370,
},
["Prisão Elemental (Geodomo): Explosão de Pedra do Thrall D"] = {
100371,
},
["Vincular Giro de Elemental do Fogo"] = {
100380,
},
["Evocar Poço Lunar"] = {
100393,
100612,
100622,
100623,
100638,
},
["[DND] Summon Gift"] = {
100396,
},
["[DND] Burning"] = {
100397,
100398,
432508,
434060,
},
["Coloca Jogadores na Lista de Ameaças"] = {
100400,
100401,
140744,
},
["Bênção do Poço Lunar"] = {
100403,
},
["[DND] Fireball"] = {
100404,
100405,
},
["Estabilizado"] = {
100410,
},
["Prisão Elemental (Terras do Fogo): Raio Aéreo"] = {
100417,
},
["Prisão Elemental (Terras do Fogo): Raio d'Água"] = {
100419,
},
["Prisão Elemental (Terras do Fogo): Raio Telúrico"] = {
100421,
},
["Prisão Elemental (Terras do Fogo): Raio Ígneo 4"] = {
100422,
},
["Motivação Flamejante"] = {
100423,
},
["Prisão Elemental (Terras do Fogo): Raio Ígneo 3"] = {
100428,
},
["Prisão Elemental (Terras do Fogo): Raio Ígneo 2"] = {
100429,
},
["Prisão Elemental (Terras do Fogo): Raio Ígneo 1"] = {
100430,
},
["Cutilada Flamejante"] = {
100431,
160473,
},
["Prisão Elemental (Terras do Fogo): Evocar Controlador"] = {
100432,
},
["Prisão Elemental (Terras do Fogo): Barra de Poder"] = {
100439,
},
["Aura do Defensor Ferido Curado"] = {
100444,
},
["Prisão Elemental (Terras do Fogo): Flecha do Totem do Ar"] = {
100448,
},
["Sulfuras"] = {
100455,
100456,
},
["Ação Disciplinar"] = {
100457,
1256562,
1256631,
},
["Agro ao Mais Próximo"] = {
100462,
},
["Foco de Fogaça Descarregado"] = {
100463,
},
["Foco de Riólito Descarregado"] = {
100464,
},
["Foco Quitinoso Descarregado"] = {
100465,
},
["Foco de Pedra Incandescente Descarregado"] = {
100466,
},
["Prisão Elemental (Terras do Fogo): Flecha do Totem da Água"] = {
100469,
},
["Prisão Elemental (Terras do Fogo): Flecha do Totem da Terra"] = {
100470,
},
["Prisão Elemental (Terras do Fogo): Flecha do Totem do Fogo"] = {
100471,
},
["Gatilho de Campo Gélido"] = {
100472,
},
["Colocar Foco de Riólito Descarregado"] = {
100475,
},
["Evocar Campo Gélido"] = {
100476,
},
["Transformar: Foco de Riólito Carregado"] = {
100477,
},
["Campo Gélido"] = {
100478,
100479,
100503,
100567,
409850,
413440,
440747,
440759,
455090,
},
["Aura de Fogo de Thrall"] = {
100480,
},
["Foco de Riólito Carregado"] = {
100481,
},
["Prisão Elemental (Terras do Fogo): Evocar Thrall (Ar)"] = {
100482,
},
["Prisão Elemental (Terras do Fogo): Evocar Thrall (Água)"] = {
100485,
},
["Prisão Elemental (Terras do Fogo): Evocar Thrall (Terra)"] = {
100486,
},
["Prisão Elemental (Terras do Fogo): Evocar Thrall (Fogo)"] = {
100487,
},
["Colocar Foco de Pedra Incandescente Descarregado"] = {
100488,
},
["Colocar Foco Quitinoso Descarregado"] = {
100489,
},
["Semente de Malfurion"] = {
100490,
},
["Colocar Foco de Fogaça Descarregado"] = {
100491,
},
["Prisão Elemental (Terras do Fogo): Evocar Thrall (Carne)"] = {
100492,
},
["Esplendor da Natureza"] = {
100494,
320668,
392288,
},
["Sinalizador de Magma"] = {
100495,
},
["Transformar: Foco de Pedra Incandescente Carregado"] = {
100496,
},
["Transformar: Foco de Fogaça Carregado"] = {
100497,
},
["Transformar: Foco Quitinoso Carregado"] = {
100498,
},
["Foco de Pedra Incandescente Carregado"] = {
100499,
},
["Foco de Fogaça Carregado"] = {
100500,
},
["Foco Quitinoso Carregado"] = {
100501,
},
["Evocar Aranha Sinistra"] = {
100504,
100624,
100760,
100788,
},
["Dádiva de Malfurion"] = {
100507,
},
["Teleporte para Uldum"] = {
100509,
},
["Evocar Semente da Árvore Sentinela"] = {
100510,
},
["Invisibilidade da Aranha 1"] = {
100512,
},
["Piroclasma"] = {
100515,
156937,
256109,
257234,
269650,
269651,
1231014,
},
["Criar Fragmento de Pedra Incandescente"] = {
100518,
},
["Criar Fragmento de Fogaça"] = {
100519,
},
["Criar Fragmento Quitinoso"] = {
100520,
},
["Teleporte para Hyjal"] = {
100523,
243908,
},
["Golpes Calcinantes"] = {
100525,
232114,
335487,
372858,
372859,
},
["Ferida Pustulenta"] = {
100526,
},
["Abrir Portal de Fogo"] = {
100528,
101067,
101068,
101069,
},
["Crédito de Receptando Mercadorias"] = {
100529,
},
["Evocar Druida do Gadanho"] = {
100530,
},
["Evocar Senhor Celeste Omnuron"] = {
100533,
},
["Evocar Tessália Corvina"] = {
100534,
158095,
158098,
158218,
},
["Prisão Elemental (Uldum): Evocar Vórtex Elemental de Aggra"] = {
100539,
},
["Evocar Saynna Tempestapasso"] = {
100540,
},
["Evocar Guardiões"] = {
100545,
214687,
},
["Forçar Lançamento de Evocação dos Guardiões"] = {
100547,
},
["Sacrifício para a Chama"] = {
100557,
100558,
},
["Prisão Elemental (Terras do Fogo): Evocar Aggra"] = {
100560,
},
["Remover Raízes Fumegantes"] = {
100561,
},
["Efeito de Morte de PNJ Cosmético"] = {
100564,
},
["Transformação de Fandral"] = {
100565,
},
["Superheated"] = {
100566,
},
["Vassoura de Familiar Felino"] = {
100568,
368797,
},
["Sopro de Cerveja Biliosa"] = {
100569,
193581,
},
["Alysrazor Inicia Feitiço"] = {
100570,
},
["Evocar Galho Velho"] = {
100571,
},
["Evocar Anciente Protetor de Hyjal"] = {
100572,
100573,
100574,
},
["Apagão da Câmera da Espiral Solitária"] = {
100575,
},
["Tarecgosinha"] = {
100576,
},
["Crédito de Compre Por Aí"] = {
100578,
},
["Terremoto Cosmético"] = {
100582,
},
["Algibeira do Escriba Real"] = {
100583,
},
["Prisão Elemental (Terras do Fogo): Explosão Ígnea de Thrall"] = {
100584,
},
["Bolsa de Gemas de Seda Luxuosa"] = {
100585,
},
["Bolsa de Mineração Triplamente Reforçada"] = {
100586,
},
["Prisão Elemental (Terras do Fogo): Aura do Fogo-fátuo de Fogo de Thrall"] = {
100589,
},
["Prisão Elemental (Terras do Fogo): Aura do Fogo-fátuo de Ar de Thrall"] = {
100590,
},
["Prisão Elemental (Terras do Fogo): Aura do Fogo-fátuo de Água de Thrall"] = {
100591,
},
["Prisão Elemental (Terras do Fogo): Aura do Fogo-fátuo de Terra de Thrall"] = {
100592,
},
["Beber Poção de Proteção"] = {
100597,
},
["Estado Aleijado"] = {
100600,
},
["Evocar Ricket"] = {
100601,
297553,
},
["Evocar Foguete da Ricket"] = {
100602,
},
["Plantando a Semente da Sentinela"] = {
100603,
},
["Potencializar Sulfuras"] = {
100604,
100605,
},
["Míssil Visual de Potencializar Sulfuras"] = {
100606,
},
["Foguete da Ricket"] = {
100607,
},
["Fogo de Fornalha B"] = {
100608,
},
["Fogo de Fornalha C"] = {
100610,
},
["Invisibilidade da Aranha 2"] = {
100617,
},
["Ver Invisibilidade de Aranha 1"] = {
100618,
},
["Ver Invisibilidade de Aranha 2"] = {
100619,
},
["Evocar Criança do Balão"] = {
100625,
100670,
},
["Sulfuras Potencializado"] = {
100628,
},
["Evocar Tenaron Fortagarras"] = {
100629,
},
["Chamas de Sulfuras"] = {
100630,
},
["Estado da Trilha da Aranha"] = {
100632,
},
["Evocar Poços Lunares"] = {
100637,
100639,
},
["Chamas Esmagadoras"] = {
100641,
100659,
},
["Evocar Raízes Enlaçantes"] = {
100644,
},
["Raízes Enrolantes"] = {
100645,
},
["Raízes Enlaçantes"] = {
100646,
100647,
100653,
},
["Linha de Lava"] = {
100650,
},
["Frenesi Predatório"] = {
100655,
100656,
117891,
117892,
140608,
151934,
151935,
162418,
162424,
166627,
196501,
196524,
220733,
220735,
238140,
240836,
242705,
243454,
243455,
253295,
253804,
253857,
254003,
254016,
254148,
255585,
255593,
255605,
260087,
278529,
279607,
297896,
297897,
298424,
298428,
305915,
384724,
384725,
384764,
388473,
388474,
388954,
455281,
458920,
467137,
1307765,
1307768,
},
["Estouro da Semente"] = {
100660,
1263876,
},
["Mudança de Fase: Confronto com Leyara Concluído"] = {
100661,
},
["Conclusão do Confronto de Leyara Ver Invis 28"] = {
100662,
},
["Chamar Lança"] = {
100663,
},
["Chamado da revoada: Visual do Chamado"] = {
100665,
},
["Evocar Caos Libertado"] = {
100668,
100789,
101379,
},
["Explosão do Caos"] = {
100669,
100790,
101380,
174811,
268686,
276301,
312617,
411352,
442605,
443143,
457031,
1236697,
1236869,
1239776,
1245588,
1245935,
1247164,
1252375,
1258979,
1261223,
1280886,
1281340,
1306968,
},
["Ritual de Anselmo"] = {
100671,
},
["Chama do Medo"] = {
100673,
100675,
100679,
100691,
100692,
100876,
100941,
},
["Caixa Assombrada Virando"] = {
100674,
},
["Ver QZS 8"] = {
100676,
},
["Forma de Gárgula"] = {
100677,
},
["Caixote Sinistro"] = {
100684,
},
["Chamado dos Altaneiros"] = {
100686,
100862,
100867,
102581,
},
["Esburacadora de Alto Impacto"] = {
100687,
},
["Forma de Dragonetinho"] = {
100694,
244979,
},
["Aura de Controle de Chama do Medo"] = {
100695,
100696,
100823,
100905,
100906,
100965,
100966,
},
["Injeção Parasítica"] = {
100700,
166891,
},
["Evocar Filhotes Teia de Cinzas"] = {
100701,
},
["Prisão Elemental (Uldum): Explosão de Raios de Thrall"] = {
100705,
},
["Crédito por Pegar Arma"] = {
100706,
},
["Main Hand Weapon Equipped Credit"] = {
100707,
},
["See Quest Invis 1"] = {
100709,
102868,
102869,
104018,
104334,
105525,
107496,
109268,
113193,
},
["See Quest Invis 2"] = {
100710,
102870,
104028,
104564,
106394,
106858,
107497,
108822,
108931,
113392,
127447,
196902,
},
["See Quest Invis 3"] = {
100711,
102871,
104565,
105095,
106622,
107833,
108823,
113700,
127450,
173258,
},
["Fumaça Cosmética do Falcão de Fogo"] = {
100712,
109414,
},
["Dilúvio"] = {
100713,
100757,
126371,
136881,
137087,
137088,
200075,
200076,
378411,
378413,
456262,
},
["Conduíte de Magma"] = {
100728,
100732,
},
["Lançamento de Feitiço Defensivo"] = {
100742,
},
["Aura de Indomabilidade"] = {
100743,
100779,
},
["[DND] Summon Target"] = {
100747,
},
["Launch Starting Quest"] = {
100750,
},
["[DND] Despawn Target"] = {
100762,
},
["Flecha Empesteada"] = {
100763,
101401,
101547,
101549,
101552,
101567,
101581,
103171,
1239356,
1239384,
1239385,
1239422,
1239424,
1264364,
},
["Comenda Oficial de Guilnéas"] = {
100764,
},
["Comenda Oficial de Borraquilha"] = {
100765,
},
["Cancelar Aura de Dilúvio"] = {
100771,
},
["Colecionador de Troféus"] = {
100775,
},
["Troféu Urso-cinzento"] = {
100776,
},
["Gêiser de Magma"] = {
100777,
100820,
100858,
100861,
},
["Soltem os Cães!"] = {
100778,
319003,
319007,
},
["Palma do Tigre"] = {
100780,
110650,
120911,
130782,
165132,
203859,
209178,
212151,
242685,
282249,
283768,
331433,
346602,
458588,
1251114,
},
["Prisão Elemental (Terras do Fogo): Visão Arrancar Aggra"] = {
100783,
},
["Chute Blecaute"] = {
100784,
109080,
118166,
119071,
127733,
128631,
129112,
129113,
130783,
164394,
165146,
178338,
205523,
212143,
228649,
242688,
261916,
282263,
283770,
317496,
322517,
326474,
458589,
},
["Aura do Sussurro do Mestre"] = {
100785,
},
["Aura de Temporizador de Sussurro"] = {
100786,
},
["Ritual de Edgar"] = {
100792,
},
["Prisão Elemental (Votos): Evocar Controlador"] = {
100807,
},
["Ventos Purificantes"] = {
100816,
100818,
100819,
},
["Golpe Impetuoso"] = {
100821,
},
["Os Votos"] = {
100825,
},
["Resistir"] = {
100843,
1310550,
},
["Estoico"] = {
100844,
},
["Golpe Oportuno"] = {
100849,
},
["Forçar o Jogador a Lançar Imagem Espelhada"] = {
100857,
},
["Evocar Dublê"] = {
100859,
},
["Prisão Elemental (Terras do Fogo): Evocar Efeito de Totem"] = {
100860,
},
["Rugido de Kalecgos"] = {
100863,
},
["Golpe Vinculador"] = {
100864,
},
["Golpe Cosmético"] = {
100870,
100871,
},
["Aura do Sussurro do Mestre II"] = {
100873,
},
["Aura de Temporizador de Sussurro II"] = {
100874,
},
["Aura de Conclusão do Alinhamento"] = {
100886,
},
["Evocar Carniçal N"] = {
100894,
},
["Redução de Dano do Meteoro Vivo"] = {
100904,
},
["Ativou o Meteoro Vivo"] = {
100910,
},
["Evocar Carniçal NE"] = {
100917,
},
["Evocar Carniçal NO"] = {
100918,
},
["Evocar Carniçal L"] = {
100919,
},
["Evocar Carniçal O"] = {
100920,
},
["Evocar Carniçal S"] = {
100921,
},
["Raio de Sanath"] = {
100922,
},
["Evocar Carniçal SE"] = {
100923,
},
["Evocar Carniçal SO"] = {
100924,
},
["Fúria Liberada"] = {
100931,
190642,
},
["Conquista de Urso de Montaria de Zul'Aman 4.x"] = {
100938,
},
["Evocar Malfurion (Forma de Corvo)"] = {
100939,
},
["Ataque do Caixote Sinistro"] = {
100945,
},
["Caixote Sinistro Encontra Alvo"] = {
100946,
},
["Caixote Sinistro Passivo"] = {
100947,
},
["Caixote Sinistro Agarra"] = {
100948,
},
["Pegar Caixote"] = {
100949,
100950,
},
["8º Aniversário do WoW"] = {
100951,
},
["Aura de Transformação de Malfurion"] = {
100953,
},
["Transformação Cosmética de Malfurion"] = {
100954,
},
["Escudo de Raios Aprimorado"] = {
100956,
},
["Pegar Caixote (Sinalizar para Alvo)"] = {
100958,
},
["Pônei de Barrica"] = {
100959,
100960,
},
["[DND] Landing Result! - Kill Credit"] = {
100962,
},
["Mastigação da Criatura"] = {
100963,
},
["Semente"] = {
100964,
388485,
},
["Tiqueteco"] = {
100970,
},
["Quebra-nozes"] = {
100972,
},
["Aura do Quebra-nozes"] = {
100973,
},
["Chama Liberta"] = {
100974,
101312,
101313,
101314,
101324,
134611,
134621,
134628,
137991,
139111,
139112,
139138,
139140,
190785,
190786,
254329,
},
["Ondas do Anseio"] = {
100980,
},
["Evocar Fonte"] = {
100988,
},
["Angústia"] = {
100993,
116293,
170176,
202443,
202446,
239741,
239745,
239750,
305792,
305794,
306455,
309991,
317331,
326891,
356382,
356383,
356651,
356652,
357230,
357231,
1265650,
},
["Cancelar Barragem Selvagem"] = {
101003,
},
["[DND] Target Indicator - Quick Shot"] = {
101010,
},
["Meteoro Cosmético"] = {
101011,
},
["Bônus de Disparo Veloz!"] = {
101012,
},
["Fumaça Ondulante"] = {
101013,
116362,
},
["Transformação Abrasadora"] = {
101014,
101064,
101065,
},
["Evocar Vórtice"] = {
101020,
},
["Começo do Esmagamento do Meteoro"] = {
101028,
},
["Abertura do Portal Lendário"] = {
101029,
},
["Visual Derretido"] = {
101032,
},
["Acionar Cena de Vídeo da Ponte"] = {
101034,
},
["Acionar Visual da Ponte 1"] = {
101035,
},
["Acionar Visual da Ponte 2"] = {
101036,
},
["Impacto de Raio Boreano"] = {
101037,
},
["Fusão do Orbe com Cajado"] = {
101053,
},
["Interagir"] = {
101054,
210295,
217187,
223975,
233554,
243909,
265713,
266291,
268294,
268714,
268728,
270234,
271444,
274094,
274158,
274486,
274512,
275855,
282066,
282076,
282185,
282402,
283114,
287191,
287484,
293048,
295016,
299901,
304602,
304855,
309682,
310211,
318063,
320306,
320472,
324738,
325308,
328047,
329861,
334096,
337586,
340534,
340560,
343797,
346995,
347634,
349843,
363428,
363433,
363435,
363438,
363439,
369455,
382790,
385007,
403481,
415507,
427128,
472730,
1237846,
1283769,
1286786,
1291362,
1299976,
1302807,
1303512,
1304695,
1306065,
1307221,
1308638,
1308727,
1309172,
1310149,
},
["Ver Cajado"] = {
101055,
},
["Ira de Tarecgosa"] = {
101056,
101085,
},
["Invisibilidade de Missão Genérica 27 (Veículo)"] = {
101058,
},
["Sentado Lendo"] = {
101059,
},
["Lançar Cajado"] = {
101060,
101061,
},
["Flamefury"] = {
101070,
},
["Chamas Meteóricas"] = {
101071,
101072,
},
["Evocar Estranho Misterioso"] = {
101074,
},
["Chamas de Alerta"] = {
101078,
},
["Evocar Todos os Malvados"] = {
101079,
},
["Começo do Esmagamento do Meteoro - Lacaio"] = {
101080,
},
["Evocar Leyara"] = {
101081,
},
["Começo do Esmagamento do Meteoro - Leyara"] = {
101084,
101481,
},
["Força o Jogador a Evocar Todos os Malvados"] = {
101086,
},
["Sombras Imobilizadoras"] = {
101087,
101116,
},
["Encharcado de Lava"] = {
101088,
},
["Estado de Expressão - Dançar"] = {
101090,
1224581,
1224641,
1224662,
1224668,
1224670,
1224671,
1224881,
1224915,
1231908,
1233023,
},
["Teleporte das Terras do Fogo Desligado"] = {
101094,
},
["Aura Lendária de Tarecgosa"] = {
101105,
},
["Determinação Implacável"] = {
101111,
},
["Aura Rastejacinza"] = {
101112,
},
["Nervoso"] = {
101114,
241708,
},
["Arroto de Grislíngua"] = {
101117,
},
["Ragnaros CM"] = {
101118,
},
["Clarão da Dúvida"] = {
101119,
},
["Arroto de Espirramagma"] = {
101121,
},
["Druida de Fogo: Abandonar"] = {
101122,
},
["Coração de Ragnaros"] = {
101125,
101126,
101127,
101252,
101253,
101254,
},
["[PH]"] = {
101131,
1252873,
1252878,
1252881,
1253094,
1257684,
1257943,
1282629,
},
["Desarmar Jogador"] = {
101132,
},
["Prisão Elemental (Intro): Evocar Thrall (Ar)"] = {
101141,
},
["Prisão Elemental (Intro): Evocar Thrall (Água)"] = {
101145,
},
["Prisão Elemental (Intro): Evocar Thrall (Terra)"] = {
101147,
},
["Prisão Elemental (Intro): Evocar Thrall (Fogo)"] = {
101148,
},
["Aura do Sussurro do Mestre FINAL"] = {
101151,
},
["Sementes da Dúvida"] = {
101152,
},
["Druida das Chamas Teleporta para Longe"] = {
101153,
},
["Aura de Temporizador de Sussurro FINAL"] = {
101154,
},
["Veil of Splashing Waters"] = {
101156,
},
["Cosmético – Estado Fechado"] = {
101160,
},
["Arma Rúnica Flamejante"] = {
101162,
},
["Gatilho Geral 221 para Si"] = {
101163,
},
["Aggra Canalizando"] = {
101180,
101652,
101654,
101656,
},
["Medalhão de Leyara"] = {
101184,
101185,
101186,
},
["Aura de Istaria"] = {
101187,
},
["Força o Jogador a Dar Deixa para a Fala de Aggra"] = {
101190,
},
["Evocar Furiário"] = {
101194,
},
["Raiva Flamejante"] = {
101195,
297126,
307128,
320702,
320703,
408835,
},
["Ver Thrall - Pontapé Inicial da Prisão Elemental"] = {
101196,
},
["Ver Aggra - Pontapé Inicial da Prisão Elemental"] = {
101197,
},
["Fixar Criador de Demônios"] = {
101199,
130357,
391004,
444706,
},
["Reiniciar Portal"] = {
101211,
},
["Atordoar + Ódio"] = {
101224,
},
["Golpe de Deth"] = {
101226,
},
["Metal de Deth"] = {
101227,
101261,
},
["Força o Jogador a Largar a Fase"] = {
101232,
108995,
},
["Vontade Derretida"] = {
101255,
},
["Força o Jogador a Iniciar Cena"] = {
101256,
108996,
},
["Minguar"] = {
101259,
},
["Para a Plataforma!"] = {
101260,
103582,
},
["Boas-vindas à Feira!"] = {
101263,
},
["O santuário não pode sucumbir: Falhar Missão"] = {
101264,
},
["Draco do Crepúsculo do Gladiador Cruel"] = {
101282,
},
["O santuário não pode sucumbir: Raio de Malorne"] = {
101284,
},
["[DND] Root for Toy"] = {
101297,
},
["[DND] Darkmoon Dismount Check Aura"] = {
101300,
},
["[DND] Darkmoon Dismount"] = {
101301,
101308,
102169,
102170,
},
["Magmatoxina"] = {
101302,
},
["Ver Alysra - Antes de Ela Ser Morta"] = {
101311,
},
["Empunhar Duas Armas (Ativo)"] = {
101315,
},
["Investida Propulsiva"] = {
101319,
},
["Seta de Fogo Viva"] = {
101325,
},
["Crescimento Caótico"] = {
101328,
101329,
170871,
170998,
170999,
171000,
171002,
171005,
171006,
296914,
304280,
},
["Nuvem Sulfúrica"] = {
101331,
101575,
},
["Lançamento Reverso de Montaria S3 (CRIADOR DE DEMÔNIOS)"] = {
101334,
},
["Lâminas Gélidas"] = {
101337,
101338,
101339,
160296,
218931,
},
["Sufocando a Presa"] = {
101340,
},
["Salvador do Ajudante de Vingança Espiritual"] = {
101349,
},
["Resfriando"] = {
101357,
101512,
219090,
1285583,
},
["Marcar Missão"] = {
101358,
175287,
175293,
175296,
175299,
175306,
175313,
175344,
175346,
175350,
250307,
251520,
431124,
431126,
431127,
431130,
1248019,
},
["Battle Pet Control Frames"] = {
101373,
},
["Estrangulado"] = {
101385,
},
["Investida Piroclástica"] = {
101395,
},
["Fumaça Reabastecedora"] = {
101399,
},
["Sinal para Desfazer Balão"] = {
101402,
},
["Frenesi Queimante"] = {
101405,
422779,
},
["Vingança de Saurfang"] = {
101406,
101407,
},
["Barra de Pluma Derretida"] = {
101410,
},
["Tiro Profano"] = {
101411,
},
["Teias Abrasadoras"] = {
101413,
},
["[dnd] Toss Stink Bomb"] = {
101418,
},
["Detectar Invis de Missão 4"] = {
101419,
},
["Tahet Aprisionado"] = {
101422,
},
["Kaliri Brilhante"] = {
101424,
},
["[DND] Voodoo Zombie - XX - Death Proc"] = {
101428,
101429,
},
["Largar Alvo"] = {
101438,
427732,
},
["Começo do Esmagamento do Meteoro - Druida da Chama"] = {
101480,
},
["Chamas da Ascendência"] = {
101482,
},
["Estado de Fogo"] = {
101486,
},
["Mestre das Teias"] = {
101489,
},
["Battle Pet Unlock Engine"] = {
101490,
},
["Presença Tóxica"] = {
101491,
},
["Evocar Águas Derramadas"] = {
101492,
},
["Baiacu Roxo"] = {
101493,
},
["Evocar Alysrazor"] = {
101494,
},
["Visual de Evocar Águas Derramadas"] = {
101495,
},
["Aura de Deth'sespero"] = {
101497,
},
["Estrela-do-mar de Arremesso"] = {
101498,
},
["Cosmetic - Splashing Waters"] = {
101499,
},
["Criar Estrela-do-mar de Arremesso"] = {
101500,
},
["[DND] Apple Bob - Create Apples"] = {
101507,
},
["O Códice de Xerrath"] = {
101508,
},
["Golpes Carregados"] = {
101515,
},
["Bola de Fogo Magnética"] = {
101518,
},
["Fechando o Portal"] = {
101526,
374408,
419128,
},
["Escudo de Fogo-fátuo"] = {
101529,
},
["Desativar Busca de Espreitador"] = {
101540,
},
["Garrachama de Alysrazor"] = {
101542,
},
["Chute Voador da Serpente"] = {
101545,
115057,
118590,
119500,
120816,
123586,
127806,
127807,
131980,
131985,
206799,
229522,
344487,
373231,
397156,
397163,
397678,
397679,
397680,
397681,
397682,
397683,
397684,
397685,
397686,
},
["Chute Giratório da Garça"] = {
101546,
107270,
114687,
116433,
117401,
117402,
118592,
118593,
119018,
119019,
125799,
125800,
127729,
127730,
128632,
129002,
129003,
129697,
130150,
130151,
130767,
130768,
131122,
131168,
131616,
131617,
138710,
138711,
148730,
148731,
162758,
162759,
178342,
207552,
207554,
211382,
212141,
212142,
241546,
282316,
282331,
283772,
283777,
291249,
291532,
322700,
322729,
330901,
330903,
343730,
458578,
458579,
1250997,
1250999,
},
["Socorro Negro"] = {
101568,
178819,
222863,
},
["Repulsão com Queda"] = {
101569,
106061,
},
["Começo do Esmagamento do Meteoro - Profeta da Chama"] = {
101570,
},
["Bounce"] = {
101571,
},
["Andareia Veloz"] = {
101573,
},
["Curtindo uma Gelada"] = {
101582,
392894,
},
["Profeta da Chama Transformar 01"] = {
101583,
},
["Transformação de Balroc"] = {
101584,
},
["Trampolim MII"] = {
101586,
},
["Archote"] = {
101587,
155148,
1254194,
},
["Flamífero"] = {
101588,
101616,
101628,
101927,
101944,
},
["Afogueada"] = {
101589,
203282,
},
["Retroceder Tempo"] = {
101590,
101591,
213220,
244632,
404070,
415562,
},
["Instantâneo Temporal"] = {
101592,
101593,
},
["Totem de Baine"] = {
101594,
},
["Armadura de Perna de Couro Dracônico"] = {
101598,
101599,
},
["Lançar Totem"] = {
101601,
101602,
101603,
101613,
101614,
101615,
107837,
160853,
},
["Pancada!"] = {
101604,
102022,
473149,
473209,
1258149,
},
["Profeta da Chama Transformar 02"] = {
101605,
105417,
},
["Murkablo"] = {
101606,
},
["Invis de Magorja"] = {
101608,
},
["Pancada-no-Gnoll!"] = {
101612,
110230,
},
["Aura de Missão Lendária"] = {
101617,
},
["Prêmio de Reputação: Morte do Chefe"] = {
101620,
},
["Visuais de Baine"] = {
101624,
},
["Cutelo de Metal"] = {
101630,
},
["Garra Espiritual"] = {
101631,
136675,
},
["Luz da Lua Severa"] = {
101632,
},
["Explodir Pequeno"] = {
101640,
},
["Forma de Tarecgosa"] = {
101641,
407555,
},
["Transcendência"] = {
101643,
108868,
282016,
282017,
282018,
282023,
282042,
282044,
287563,
292475,
434763,
434767,
434782,
},
["Atualizar Vínculos Pós-sacrifícios"] = {
101644,
},
["Explodir Grande"] = {
101655,
},
["Esfera de Cofre Arcano"] = {
101667,
},
["Chamando a Caravana"] = {
101668,
132286,
},
["Preocupação"] = {
101678,
},
["Pancada Errada"] = {
101679,
},
["Golpe Incerto"] = {
101680,
122009,
},
["Lançando Dúvida"] = {
101682,
},
["Imaginações do Anseio"] = {
101686,
},
["Lançar Rocha Imensa"] = {
101688,
},
["Arremessar Rocha Enorme"] = {
101689,
},
["Perdendo a Paciência"] = {
101691,
},
["Nevoeiro do Tempo"] = {
101694,
},
["Arremesso de argolas"] = {
101695,
101696,
101697,
101698,
101699,
101700,
101734,
101736,
101737,
101738,
101807,
102058,
102431,
109765,
},
["Macaco de Negraluna"] = {
101733,
},
["Cordierita do Geodomo Rígida"] = {
101735,
},
["Cordierita do Geodomo Tempestuosa"] = {
101740,
},
["Cordierita do Geodomo Rutilante"] = {
101741,
},
["Cordierita do Geodomo Sólida"] = {
101742,
},
["Peridoto Élfico Fumê"] = {
101743,
},
["Peridoto Élfico Perfurante"] = {
101744,
},
["Peridoto Élfico Relampejante"] = {
101745,
},
["Peridoto Élfico do Sensei"] = {
101746,
},
["Peridoto Élfico Infuso"] = {
101747,
},
["Peridoto Élfico Zen"] = {
101748,
},
["Peridoto Élfico Balanceado"] = {
101749,
},
["Peridoto Élfico Vívido"] = {
101750,
},
["Peridoto Élfico Turvo"] = {
101751,
},
["Peridoto Élfico Radiante"] = {
101752,
},
["Peridoto Élfico Estilhaçado"] = {
101753,
},
["Peridoto Élfico Energizado"] = {
101754,
},
["Peridoto Élfico Serrilhado"] = {
101755,
},
["Desenho: Peridoto Élfico Régio"] = {
101756,
},
["Peridoto Élfico Vigoroso"] = {
101757,
},
["Peridoto Élfico Ligeiro"] = {
101758,
},
["Peridoto Élfico Pujante"] = {
101759,
},
["Peridoto Élfico Estável"] = {
101760,
},
["Coral-lava Mortal"] = {
101761,
},
["Coral-lava Esmerado"] = {
101762,
},
["Coral-lava Potente"] = {
101763,
},
["Coral-lava Inscrito"] = {
101764,
},
["Coral-lava Polido"] = {
101765,
},
["Coral-lava Resoluto"] = {
101766,
},
["Coral-lava Impávido"] = {
101767,
},
["Coral-lava do Campeão"] = {
101768,
},
["Coral-lava Hábil"] = {
101769,
},
["Coral-lava Maléfico"] = {
101770,
},
["Coral-lava Temerário"] = {
101771,
},
["Coral-lava Tenaz"] = {
101772,
},
["Coral-lava Proficiente"] = {
101773,
},
["Coral-lava Afiado"] = {
101774,
},
["Coral-lava Ardiloso"] = {
101775,
},
["Coral-lava de Qualidade"] = {
101776,
},
["Coral-lava Habilidoso"] = {
101777,
},
["Coral-lava Luzidio"] = {
101778,
},
["Coral-lava Tênue"] = {
101779,
},
["Coral-lava Obstinado"] = {
101780,
},
["Coral-lava Esplêndido"] = {
101781,
},
["Coral-lava Resplandecente"] = {
101782,
},
["Espinélio Sombrio Irisado"] = {
101783,
},
["Espinélio Sombrio Preciso"] = {
101784,
},
["Espinélio Sombrio Velado"] = {
101785,
},
["Espinélio Sombrio Retaliador"] = {
101786,
},
["Espinélio Sombrio Cinzelado"] = {
101787,
},
["Espinélio Sombrio Misterioso"] = {
101788,
},
["Espinélio Sombrio Purificado"] = {
101789,
},
["Espinélio Sombrio Cambiante"] = {
101790,
},
["Espinélio Sombrio do Guardião"] = {
101791,
},
["Espinélio Sombrio Eterno"] = {
101792,
},
["Espinélio Sombrio do Defensor"] = {
101793,
},
["Espinélio Sombrio Soberano"] = {
101794,
},
["Granada Régia Delicada"] = {
101795,
},
["Granada Régia Exata"] = {
101796,
},
["Granada Régia Brilhante"] = {
101797,
},
["Granada Régia Dardejante"] = {
101798,
},
["Granada Régia Vistosa"] = {
101799,
},
["Luminita Lisa"] = {
101800,
},
["Luminita Sutil"] = {
101801,
},
["Luminita Veloz"] = {
101802,
},
["Luminita Fraturada"] = {
101803,
},
["Luminita Mística"] = {
101804,
},
["Tomo da Descoberta"] = {
101805,
},
["Batida Terrestre Cosmética"] = {
101806,
},
["Fofoca de Arremesso de Argolas"] = {
101808,
},
["Gastar Ficha"] = {
101814,
},
["LAVA!"] = {
101818,
},
["Draco do Crepúsculo do Gladiador Inclemente"] = {
101821,
},
["Penalidade Todas as Resistências"] = {
101822,
},
["Pancada! Raiz"] = {
101829,
},
["Feitiço de Fase de Aspecto"] = {
101830,
},
["Pegar Rã Gorda"] = {
101832,
101833,
},
["Machado Derretido"] = {
101834,
101836,
},
["[DND] Whack-a-Gnoll Kill Credit"] = {
101835,
},
["Sopro Dragônico"] = {
101837,
190752,
191773,
},
["Consertar Tonque Danificado"] = {
101838,
},
["Nas Sombras"] = {
101841,
330495,
},
["Brilho Lunar"] = {
101842,
101946,
},
["Criar Ferradura"] = {
101845,
},
["Colocar Ferradura na Bebê"] = {
101847,
},
["Matar Portal"] = {
101856,
},
["Efeito de Matar Portal"] = {
101857,
},
["Tirar Ferraduras Velhas da Bebê"] = {
101858,
},
["Encolher Coração"] = {
101860,
101873,
426643,
},
["Moer Plantas Exóticas"] = {
101863,
},
["Inscrever Previsão do Malaby"] = {
101868,
},
["Confeccionar Prêmio de Negraluna"] = {
101874,
},
["Canção Final de Leyara"] = {
101875,
101876,
},
["Atirar Erro"] = {
101877,
},
["Curar Trabalhador Ferido"] = {
101883,
},
["Música de Visão de Anacronos"] = {
101884,
},
["Esmagamento Abominável"] = {
101885,
101886,
},
["Música Intro Tarecgosa"] = {
101887,
},
["Chute no Rosto"] = {
101888,
158665,
199645,
},
["Canção de Passagem de Bombardeio de Falcão de Fogo"] = {
101890,
},
["Lamento dos Mortos"] = {
101891,
192651,
200663,
201686,
224171,
},
["Música de Cena OdE"] = {
101892,
},
["Limpar Aura Medonha"] = {
101895,
},
["Canção de Ataque à Base"] = {
101896,
},
["Canção de Assalto da Base"] = {
101897,
},
["Colisão de Neve"] = {
101907,
219493,
219497,
219520,
387683,
},
["Explosão de Geist"] = {
101908,
},
["Evocar Boneco de Neve Estranho"] = {
101909,
},
["Lançar Boneco de Neve Estranho"] = {
101910,
},
["Evocar Árvore de Véu de Inverno"] = {
101911,
},
["Mira para Lançar Árvore de Véu de Inverno"] = {
101912,
},
["Visual de Espreitador de Olhos Chamejantes"] = {
101913,
},
["Música de Extração de Emergência"] = {
101914,
},
["Mira para Lançar Boneco de Neve Estranho"] = {
101915,
},
["Música de Alinhamento 01"] = {
101917,
},
["Arremesso de Geist"] = {
101919,
},
["Calças do Reparador do Mundo"] = {
101920,
},
["Culotes da Magmoto"] = {
101921,
},
["Braça-sonhos da Luz"] = {
101922,
},
["Braçadeiras do Poder Insubjugável"] = {
101923,
},
["Coxotes de Pírio do Mal Purificado"] = {
101924,
},
["Coxotes do Destruidor Implacável"] = {
101925,
},
["Alicerces da Coragem"] = {
101928,
},
["Braçadeiras do Redentor de Almas"] = {
101929,
},
["Aura 02 Música"] = {
101930,
},
["Braçadeiras da Força Destrutiva"] = {
101931,
},
["Braceletes da Guarda Titânica"] = {
101932,
},
["Perneiras do Campeão da Natureza"] = {
101933,
},
["Perneiras de Mortescama"] = {
101934,
},
["Perneiras Laminumbra"] = {
101935,
},
["Perneiras da Terra Fendida"] = {
101936,
},
["Braçadeiras da Serenidade Fluida"] = {
101937,
},
["Lançar Árvore de Véu de Inverno"] = {
101938,
},
["Munhequeiras de Mortescama Trovejantes"] = {
101939,
},
["Munhequeiras Laminumbra"] = {
101940,
},
["Braçadeiras do Caçador-assassino"] = {
101941,
},
["Gatilho de Lançar Boneco de Neve Estranho"] = {
101942,
},
["Gatilho de Lançar Árvore de Véu de Inverno"] = {
101945,
},
["Música de Alinhamento 03"] = {
101947,
},
["Música Lendária 01"] = {
101949,
},
["Raio Canalizador Câmera Genérica - Mesmo Evocador"] = {
101975,
},
["Chama Instável"] = {
101980,
},
["Bomba de Distorção"] = {
101983,
101984,
102516,
102652,
},
["Balão da Aliança"] = {
101986,
},
["Fazer Lunamora Espumante"] = {
101988,
},
["Balão da Horda"] = {
101989,
260462,
},
["Criar Rifle Fofoca"] = {
101990,
101991,
},
["Hastear Estandarte de Negraluna"] = {
101992,
},
["Confeccionar Estandarte de Negraluna"] = {
101993,
},
["Pancada! Aura de Evocação"] = {
101994,
},
["Pancada! Evocar Suporte de Gnoll"] = {
101995,
},
["Aura de Gnoll Pode Acertar"] = {
101996,
},
["Evocar Estandarte de Negraluna"] = {
102006,
},
["Seleção de Alvo 1 Salva Incandescente"] = {
102023,
},
["Seleção de Alvo 2 Salva Incandescente"] = {
102024,
},
["Pancada! Evocação"] = {
102036,
102043,
102044,
},
["Calcinado"] = {
102045,
102056,
102057,
134647,
218669,
227177,
269943,
318090,
402052,
402053,
417518,
467454,
1262026,
1262045,
1291384,
1301410,
},
["Rãs Empanadas"] = {
102050,
},
["Dummy 5.0 Talent"] = {
102052,
},
["Cozinhar Rã Crocante"] = {
102053,
},
["Míssil de Aparecimento de Serviçal Congelado"] = {
102059,
},
["Cuspe Podre"] = {
102063,
},
["Detonador de Batida Terrestre"] = {
102117,
},
["Cancelar Asas Mágicas"] = {
102120,
},
["Tiro de Canhão"] = {
102121,
102227,
102228,
111522,
111569,
113719,
130265,
130583,
146390,
149445,
149467,
164207,
171950,
171952,
173481,
173574,
173575,
175107,
175108,
175110,
175111,
177310,
177311,
230252,
249596,
255435,
255437,
255438,
255488,
260168,
260695,
261591,
261592,
262365,
262366,
263193,
263197,
263198,
263207,
263216,
265561,
265562,
267181,
267789,
268388,
268971,
271743,
271744,
271746,
272036,
276255,
277239,
279717,
279718,
280382,
280387,
282364,
283215,
283218,
283219,
283272,
283276,
283280,
285207,
285915,
285916,
285917,
285918,
285919,
286508,
286518,
286521,
286531,
294984,
295162,
295536,
295542,
295552,
295639,
295640,
299946,
299947,
300075,
302035,
302098,
302100,
314660,
314708,
403005,
430636,
430967,
435423,
435442,
435449,
435451,
457570,
458846,
471926,
472239,
472244,
1292607,
1292608,
1292618,
1292626,
1292628,
1298923,
},
["Tumba Congelada"] = {
102122,
103248,
103251,
103252,
241276,
},
["Romper Chão"] = {
102124,
102127,
},
["Teleporte para o Santuário Dragônico Azul"] = {
102126,
},
["Ruptura no Chão"] = {
102128,
102130,
1270862,
1306124,
1306125,
},
["Lava em Erupção"] = {
102131,
394607,
394614,
394616,
394623,
468574,
468615,
},
["Quebrar Armadura"] = {
102132,
},
["Whack-a-Gnoll - Gnoll Spawn"] = {
102136,
},
["Whack-a-Gnoll - Player - action bar removed"] = {
102137,
},
["Lunalança"] = {
102149,
102150,
102151,
102152,
},
["Calcinar Carne"] = {
102158,
126298,
126301,
},
["Fundir Ferro Fantasma"] = {
102165,
},
["Fundir Trílio"] = {
102167,
},
["Mestre Minerador Zen"] = {
102168,
},
["Tonque!"] = {
102178,
},
["Chuva de Corações"] = {
102179,
},
["Olhos da Deusa"] = {
102181,
102248,
102605,
102606,
102608,
},
["Olhar Perfurante de Eluna"] = {
102182,
102183,
},
["Aura de Aparecimento de Serviçal Congelado"] = {
102185,
},
["Evocar Serviçal Congelado"] = {
102187,
},
["Fofoca de Marreta"] = {
102188,
102189,
},
["Evocar Tonque de Negraluna"] = {
102190,
},
["Fofoca para Controlador de Tonque"] = {
102191,
102192,
},
["Seta Lunar"] = {
102193,
171336,
1261700,
1263137,
},
["Phase Shift: Training Master Completion"] = {
102195,
},
["Pedregulho Gelado"] = {
102198,
102199,
102480,
105432,
105433,
107848,
391203,
},
["Círculo Arcano"] = {
102206,
},
["Evocar Ar Vivo"] = {
102207,
106299,
},
["Perfume Sufocante"] = {
102208,
102233,
},
["Evocar Sangue"] = {
102213,
102214,
102215,
102217,
},
["Mestre Esfolador Zen"] = {
102220,
},
["Criar \"Gema\" Brilhante"] = {
102221,
},
["Procurando"] = {
102222,
102223,
102225,
134656,
179341,
179343,
179787,
208755,
208765,
210986,
215011,
259487,
263249,
265602,
265608,
265609,
265611,
265612,
285910,
289700,
301946,
309513,
312265,
324243,
326881,
327700,
343348,
349924,
381410,
383419,
398208,
398884,
398914,
398922,
399036,
399037,
399039,
400111,
400112,
400113,
400200,
400201,
400203,
400207,
400208,
400209,
438513,
1242632,
1243306,
1268691,
},
["Atordoamento de Morte"] = {
102229,
},
["Agro"] = {
102230,
141183,
240786,
310471,
333432,
},
["Agro Periódico"] = {
102231,
},
["Agro Thrall"] = {
102232,
102235,
},
["Repulsão de Al'Akir Fixada"] = {
102234,
},
["Provoque-me"] = {
102236,
114915,
},
["Espinhos Perfurantes"] = {
102238,
102239,
199151,
415063,
},
["Canção de Ninar Cativante"] = {
102240,
102245,
102247,
},
["Lágrimas de Eluna"] = {
102241,
102242,
102243,
102244,
102249,
},
["Visual de Crescimento"] = {
102253,
102255,
},
["Golpe Cintilante"] = {
102257,
248494,
441359,
},
["Resplendor de Eluna"] = {
102258,
102259,
},
["Lâmina da Rainha"] = {
102260,
248496,
},
["CPR: Power Bar"] = {
102261,
},
["Compactar"] = {
102268,
},
["[DND] Player exits Tonk"] = {
102270,
},
["Tentáculo Visual"] = {
102279,
},
["Fera Deslocadora"] = {
102280,
137452,
},
["Reflexo Encantado"] = {
102284,
102288,
102291,
102293,
102294,
},
["Bruma Negra"] = {
102286,
102287,
362399,
362400,
},
["HMC Dummy Effect Vehicle 1"] = {
102290,
},
["Dança"] = {
102295,
147696,
243089,
},
["Gatilho de Arremesso de Tentáculo"] = {
102296,
},
["Feitiço Direcionamento de Boneco"] = {
102298,
},
["Desativar Aura de Aparecimento de Serviçal Congelado"] = {
102300,
},
["Script Tentáculo"] = {
102302,
},
["CPR: Choking Trigger"] = {
102303,
},
["CPR: Choking Effect"] = {
102304,
},
["Cruzeta da Marionete"] = {
102310,
},
["Fio da Marionete"] = {
102312,
102315,
102318,
102319,
102333,
102345,
},
["Ar"] = {
102313,
102314,
},
["Capeta Gregário"] = {
102317,
},
["Guiar Veículo da Harmonia Telúrica"] = {
102322,
},
["Guiar Veículo de Thrall"] = {
102323,
},
["Compress: Player Cast"] = {
102324,
},
["Electric Shock: Player Cast"] = {
102330,
},
["Air: Player Cast"] = {
102331,
},
["Serviçal da Rainha"] = {
102334,
207357,
207654,
223039,
},
["Saída da Harmonia Telúrica"] = {
102336,
},
["Marcado!"] = {
102341,
264919,
267359,
275295,
303404,
360365,
385190,
1263120,
1287727,
},
["Cascaferro"] = {
102342,
292592,
},
["Moa Veloz da Floresta"] = {
102346,
},
["Primavestruz Ligeiro"] = {
102349,
},
["Moamor Veloz"] = {
102350,
},
["Proteção Cenariana"] = {
102351,
102352,
},
["Escaravelho da Areia"] = {
102353,
},
["Embaraço em Massa"] = {
102359,
424495,
424496,
424497,
424498,
427566,
428695,
429683,
429685,
429686,
},
["Gatilho de Aparecimento de Tentáculo"] = {
102360,
},
["Disfarce de Ogro-mago Vermelho"] = {
102362,
},
["Criar Rã Crocante"] = {
102363,
},
["Bênção da Revoada Bronze"] = {
102364,
247100,
412830,
},
["Sarcófago Espúrio"] = {
102365,
},
["Couro Brumaculado"] = {
102366,
124627,
},
["Detectar Invis de Missão 9"] = {
102367,
},
["Detectar Invis de Missão 10"] = {
102368,
},
["Detectar Invis de Missão 11"] = {
102369,
},
["Invis de Missão 9"] = {
102370,
},
["Invis de Missão 10"] = {
102371,
102389,
},
["Incêndio no Pomar"] = {
102372,
},
["Cuspir Sidra"] = {
102375,
},
["Impacto Temporal"] = {
102381,
149123,
149206,
149224,
149257,
149258,
149261,
149265,
149266,
149267,
149271,
149272,
149273,
149380,
149381,
149382,
149431,
149432,
149923,
149924,
149936,
150463,
177092,
257645,
385476,
393031,
395023,
418202,
436345,
436696,
},
["Bacia de Frutas"] = {
102386,
102426,
134299,
},
["Abandonar Missão de Negraluna"] = {
102391,
},
["Abandonar Missão de Mulgore"] = {
102392,
},
["See Quest Invis 5"] = {
102393,
102873,
104083,
104567,
108914,
109303,
110477,
114897,
127435,
},
["See Quest Invis 6"] = {
102395,
102874,
104134,
105005,
114455,
127436,
132667,
},
["See Quest Invis 7"] = {
102396,
102875,
105307,
105396,
118028,
127437,
},
["See Quest Invis 8"] = {
102397,
105308,
108701,
108834,
114441,
},
["See Quest Invis 9"] = {
102398,
108842,
108879,
114608,
131437,
},
["See Quest Invis 11"] = {
102400,
106472,
109100,
117501,
124261,
127678,
129211,
131438,
151381,
},
["Carregar Barril (TEMP)"] = {
102402,
},
["Force Reaction Sparring Trainees"] = {
102403,
},
["Colocar Barril"] = {
102404,
256212,
},
["Frasco de Perfume"] = {
102408,
},
["Luz Negra da Lua"] = {
102414,
474658,
},
["Tigela de Ouro"] = {
102415,
},
["Ler Pergaminho da Chama Solar"] = {
102419,
},
["Ler Pergaminho da Brisa Outonal"] = {
102423,
},
["Ler Pergaminho da Chuva Primaveril"] = {
102424,
},
["Ler Pergaminho da Névoa Prateada"] = {
102425,
},
["Force Reaction Jaomin Po"] = {
102429,
},
["Desativar Efeito de Aparecimento de Serviçal Congelado"] = {
102443,
},
["Summon Master Li Fei"] = {
102445,
},
["Forcecast Summon Master Li Fei"] = {
102446,
},
["Cave of Scrolls Credit"] = {
102447,
},
["Salvar Agricultor da Sopro de Néctar"] = {
102451,
},
["Martelo da Desforra"] = {
102453,
102454,
204939,
204940,
},
["Situação do Portal: Ativo"] = {
102456,
},
["Situação do Portal: Desligando"] = {
102457,
},
["Summon Hozu Chief"] = {
102459,
},
["Summon Hozu Chief Assistant 1"] = {
102461,
},
["Summon Hozu Chief Assistant 2"] = {
102462,
},
["Lâminas de Gelo"] = {
102467,
102468,
102476,
178420,
178421,
178423,
178424,
},
["Launch Quest"] = {
102470,
124050,
176352,
227326,
254294,
279850,
279851,
285147,
285251,
285782,
},
["Fire Cave Fire Visual"] = {
102471,
},
["Orientação Lunar"] = {
102472,
},
["Inicializar A Arte da Guerra"] = {
102477,
},
["Arremesso de Gelo"] = {
102478,
219803,
},
["Sobrevivente da Horta Guardião"] = {
102481,
},
["Summon Hozu Chief: Controller"] = {
102487,
},
["Camelo Branco de Montaria"] = {
102488,
},
["Rastreador de Conquista de Tyrande"] = {
102491,
},
["Sobrevivente da Horta Entregar"] = {
102492,
},
["Voluntary Exit Aura"] = {
102495,
102817,
104547,
},
["Evocar Smagali"] = {
102496,
},
["Evocar Garrosh"] = {
102497,
120753,
135783,
135857,
173940,
306773,
},
["Boss Emote - Spenny 01"] = {
102500,
},
["Boss Emote - Spenny 02"] = {
102501,
},
["Boss Emote - Spenny 03"] = {
102503,
},
["Boss Emote - Garrosh 01"] = {
102504,
},
["Boss Emote - Garrosh 02"] = {
102506,
},
["Bênção da Chama Vermelha"] = {
102508,
},
["Bênção da Chama Azul"] = {
102509,
},
["Bênção da Chama Roxa"] = {
102510,
},
["Criar Tabardo da Conquista"] = {
102512,
102513,
},
["Hipogrifo Corrompido"] = {
102514,
},
["Fire Crash Phase Shift"] = {
102515,
},
["See Quest Invis 12"] = {
102521,
106473,
124262,
127679,
},
["Evoca Mishka"] = {
102523,
107575,
113091,
119566,
119568,
125949,
},
["Boss Emote - Garrosh 03"] = {
102528,
},
["Boss Emote - Nazgrim 01"] = {
102529,
},
["Reverse Cast Invis Beam"] = {
102532,
102816,
102841,
104558,
105273,
105286,
108021,
108073,
110342,
110991,
111037,
},
["Supressão da Ampulheta"] = {
102534,
},
["HMC Dummy Effect Vehicle 2"] = {
102536,
},
["CPR: Kill Credit"] = {
102537,
},
["Falha na Conquista de Tyrande"] = {
102539,
},
["Demônio: Inimigo Avistado"] = {
102540,
},
["Rastrear Auras de Ajuda Principais"] = {
102541,
},
["Feitiço de Conquista de Tyrande"] = {
102542,
},
["Encarnação: Avatar de Ashamane"] = {
102543,
252071,
},
["CPR Target: Choking Aura"] = {
102549,
},
["Enraizar Thrall"] = {
102550,
},
["Pegar Laranja"] = {
102553,
121905,
},
["Segurando Laranja"] = {
102554,
102555,
},
["Boss Emote - Nazgrim 02"] = {
102556,
},
["Summon Ban Attacker"] = {
102557,
},
["Encarnação: Guardião de Ursoc"] = {
102558,
394786,
},
["Encarnação: Escolhido de Eluna"] = {
102560,
184747,
390414,
394013,
},
["Pegada Demoníaca"] = {
102561,
105720,
139142,
181760,
183872,
},
["Teleporte para a Entrada"] = {
102564,
213344,
225796,
232294,
232295,
246190,
412024,
},
["Nazgrim Grant Vision 01"] = {
102566,
},
["Soco de Uma Polegada"] = {
102568,
113833,
},
["Sopro Infinito"] = {
102569,
216134,
216137,
347149,
350134,
351081,
354548,
412835,
414280,
},
["Boss Emote - Nazgrim 03"] = {
102570,
},
["Pontos de Vida do Mestre dos Clones"] = {
102571,
},
["Nazgrim Shake Camera"] = {
102575,
},
["Nazgrim Remove See Invis 10"] = {
102577,
},
["Teleporte para o Santuário Dragônico Rubi"] = {
102579,
247886,
},
["Correntes Gélidas"] = {
102582,
392695,
},
["Fiery Explosion Periodic Aura"] = {
102584,
},
["Ban Taunts A Mogu"] = {
102587,
},
["Mão Gélida"] = {
102593,
220817,
288412,
288414,
288416,
288419,
288434,
288569,
288676,
1262769,
1262935,
1262981,
1263249,
1263263,
},
["Quest Invisibility Detection 5"] = {
102594,
},
["Quest Invisibility Detection 10"] = {
102595,
},
["Quest Invisibility Detection 15 - CUSTOM"] = {
102596,
},
["Boss Emote - Nazgrim 04"] = {
102597,
},
["Nazgrim Grant Vision 02"] = {
102611,
},
["Quest Invisibility Detection 6"] = {
102612,
},
["Quest Invisibility Detection 11"] = {
102613,
},
["Quest Invisibility Detection 12"] = {
102614,
},
["Quest Invisibility Detection 13"] = {
102615,
},
["Quest Invisibility Detection 16"] = {
102616,
},
["Scroll of the Summer Flame Text"] = {
102617,
},
["Scroll of the Autumn Breeze Text"] = {
102618,
},
["Scroll of the Spring Shower Text"] = {
102619,
},
["Scroll of the Silver Mist Text"] = {
102620,
},
["Timer Aura - LOSE See 11"] = {
102621,
},
["Quest Invisibility Detection 17"] = {
102622,
},
["Timer Aura - LOSE See 12"] = {
102623,
},
["Timer Aura - LOSE See 13"] = {
102624,
},
["Quest Invisibility Detection 18"] = {
102625,
},
["Nazgrim Shake Camera SELF"] = {
102628,
},
["Muro Sagrado"] = {
102629,
},
["Bênção de Huo"] = {
102630,
},
["Evocar Navio Morto-vivo 01"] = {
102631,
},
["Summon Spirit of Fire"] = {
102632,
108984,
128700,
},
["Evocar Navio Morto-vivo 02"] = {
102633,
},
["Boss Emote - Garrosh 04"] = {
102635,
},
["Boss Emote - Garrosh 05"] = {
102638,
},
["Visão de Aura Mod, Feriado 1"] = {
102645,
},
["Perfeição: Barra de Feitiço"] = {
102646,
},
["Perfection: Kill Credit"] = {
102650,
},
["Remove Quest Invisibility Detection"] = {
102651,
},
["Boss Emote - Nazgrim 05"] = {
102654,
},
["Boss Emote - Nazgrim 06"] = {
102655,
},
["Evocar Armadrilho"] = {
102656,
},
["Flecha do Tempo"] = {
102658,
102659,
},
["Rosário da Luz"] = {
102660,
102661,
110008,
203691,
},
["Dádiva Repulsiva"] = {
102662,
102663,
109908,
},
["Broche de Varo'then"] = {
102664,
102665,
},
["Véu de Mentiras"] = {
102666,
102667,
},
["Areias da Ampulheta"] = {
102668,
386475,
},
["Parar Treinamento"] = {
102669,
},
["Boss Emote - Fizztrap 01"] = {
102679,
},
["Boss Emote - Fizztrap 02"] = {
102680,
},
["RP 1"] = {
102681,
191255,
},
["Boss Emote - Fizztrap 03"] = {
102682,
},
["Boss Emote - Fizztrap 04"] = {
102683,
},
["RP 2"] = {
102684,
},
["RP 3"] = {
102685,
},
["Player Summon Zeppelin Scene"] = {
102686,
},
["Guardiões do Bosque"] = {
102693,
1226140,
},
["Bandagem de Lã do Vento"] = {
102697,
},
["Bandagem Grossa de Lã do Vento"] = {
102698,
102699,
},
["Fiery Explosion Periodic Aura 02"] = {
102700,
},
["Boss Emote - Fizztrap 05"] = {
102704,
},
["Boss Emote - Fizztrap 06"] = {
102705,
},
["Boss Emote - Fizztrap 07"] = {
102707,
},
["Nazgrim Grant Vision 03"] = {
102709,
},
["Tumba Congelada Removida"] = {
102722,
},
["Preso!"] = {
102723,
121970,
276755,
356336,
356340,
378456,
389570,
431950,
441928,
1246301,
1246783,
1246979,
1248772,
1253155,
1288065,
},
["Desprender"] = {
102724,
},
["Marca do Silêncio"] = {
102726,
},
["Evocar Navio Veículo"] = {
102727,
},
["Balance Pole Visual"] = {
102728,
},
["Player Summon Attack Planes"] = {
102729,
},
["Evocar Aviões de Ataque"] = {
102730,
},
["Remove Quest Invisibility Detection 20"] = {
102731,
},
["Evocar Aviões de Ataque 02"] = {
102733,
},
["Player Summon Attack Planes 02"] = {
102734,
},
["Zepelins com Ping de Navio"] = {
102735,
},
["Fiery Explosion Periodic Aura 03"] = {
102736,
},
["Maldição da Carpa"] = {
102737,
},
["Desaparecer com Zepelins"] = {
102739,
},
["Força da Coragem"] = {
102740,
102775,
},
["Evasiva da Cobra"] = {
102741,
102778,
},
["Maestria da Vivacidade"] = {
102742,
102776,
},
["Agilidade do Tigre"] = {
102743,
102747,
},
["Aceleração do Mangusto"] = {
102744,
102745,
102777,
},
["Espírito da Sabedoria"] = {
102746,
102780,
},
["Intelecto do Sábio"] = {
102748,
102779,
},
["Boss Emote - Garrosh 06"] = {
102753,
},
["Rescue Metzen Credit"] = {
102760,
},
["Boss Emote - Garrosh 07"] = {
102763,
},
["Boss Emote - Fizztrap 08"] = {
102764,
},
["Provocado"] = {
102768,
282477,
},
["Boss Emote - Nazgrim 07"] = {
102769,
},
["Boss Emote - Garrosh 08"] = {
102770,
},
["Boss Emote - Garrosh 09"] = {
102771,
},
["Na Mosca! – Teste de Veículo"] = {
102774,
},
["Recuperar Gostosuras Roubadas"] = {
102781,
},
["Ping em Todos os Atores"] = {
102785,
},
["Na Mosca! – Estado Visual"] = {
102789,
},
["Vórtice de Ursol"] = {
102793,
102794,
118283,
127797,
},
["Corrupção do Asa da Morte"] = {
102797,
},
["Inicializar Na imensidão azul"] = {
102798,
},
["Evocar Zepelim"] = {
102811,
271907,
271916,
271917,
},
["The Great Banquet: Kill Credit"] = {
102819,
},
["O grande de banquete: Evocar Sumo Ancião Nuvem Branda"] = {
102828,
},
["Aura Guardiã do Alto Ancião"] = {
102834,
},
["Player Summon Scene"] = {
102838,
},
["Fade to Black INSTANT"] = {
102839,
112885,
129809,
281479,
},
["Evocar Zepelim Floresta de Jade"] = {
102840,
},
["Summon Camera 02"] = {
102842,
},
["Crédito do Sino da Mastro de Equilíbrio"] = {
102843,
},
["The Great Banquet: Quest Complete"] = {
102844,
},
["Cosmético de Alma Dragônica"] = {
102845,
108544,
109731,
},
["The Great Banquet: Knockdown Stone Fist"] = {
102847,
},
["Golpe Esmagador com Tentáculo"] = {
102848,
},
["Player Summon Scene 02"] = {
102849,
},
["Evocar Nau da Aliança"] = {
102850,
},
["Intro Verification Aura"] = {
102851,
},
["Balance Pole Exit Jump"] = {
102854,
},
["Forcecast Balance Pole Exit Jump"] = {
102856,
},
["Ping em Câmera"] = {
102858,
},
["Update Zone Auras + Boss Whisper"] = {
102863,
},
["Para a Feira!"] = {
102864,
},
["Arremessar Laranja"] = {
102865,
115678,
},
["Xiao: Faction Change Players"] = {
102876,
},
["Xiao: Faction Reset Players"] = {
102877,
},
["Aura de Caldeirão Fervente"] = {
102878,
},
["Evocar Caldeirão Fervente"] = {
102879,
},
["Ameaça do Caldeirão Fervente"] = {
102880,
},
["Corda de Caldeirão"] = {
102881,
},
["Coletando Cuidadosamente"] = {
102883,
},
["Expressão do chefe - Oficial 01"] = {
102884,
},
["Coletar Extrato de Folha-carmim"] = {
102885,
102887,
},
["Expressão do chefe - Oficial 02"] = {
102900,
},
["Expressão do chefe - Nazgrim 01"] = {
102903,
},
["Expressão do chefe - Nazgrim 02"] = {
102904,
},
["PNJ Aura de Malabarismo com Tocha"] = {
102905,
},
["Expressão do chefe - Goblin 01"] = {
102906,
},
["Expressão do chefe - Nazgrim 03"] = {
102907,
},
["Aura de Guardião do Caldeirão"] = {
102908,
},
["Respiração de Fogo"] = {
102910,
102911,
},
["Mortalha da Luminosidade"] = {
102915,
},
["Teleporta o jogador para a Floresta de Jade"] = {
102917,
},
["Cosmético de Portal Demoníaco"] = {
102918,
},
["Raio Cosmético de Alma Dragônica"] = {
102919,
},
["Portal para a Espiral Etérea"] = {
102920,
225335,
228648,
},
["Velocidade Vil"] = {
102922,
},
["Caixa de Tralhas Pesada"] = {
102923,
},
["Aura do Alto Ancião"] = {
102928,
},
["Player to Crash [TEMP]"] = {
102929,
},
["Teleporta o jogador para o Local da Queda"] = {
102930,
},
["Força Enraizante da Pegada Demoníaca"] = {
102937,
},
["Maldição da Rã"] = {
102938,
109314,
},
["Maldição do Gambá"] = {
102939,
},
["Maldição da Tartaruga"] = {
102940,
},
["Maldição da Garça"] = {
102941,
},
["Maldição do Crocodilo"] = {
102942,
},
["Interação do Ancião"] = {
102944,
},
["Cosmético de Espreitador do Manto Sombrio"] = {
102951,
},
["The Rumpus: Summon Combatant"] = {
102952,
},
["No Tumulto"] = {
102953,
},
["Forcecast Transform Crane"] = {
102955,
},
["Forcecast Transform Crocodile"] = {
102956,
},
["Forcecast Transform Fish"] = {
102957,
},
["Forcecast Transform Frog"] = {
102958,
},
["Forcecast Transform Skunk"] = {
102959,
},
["Forcecast Transform Turtle"] = {
102960,
},
["HMC Dummy Effect Demon Creator 1"] = {
102961,
},
["Cancel Transforms"] = {
102962,
},
["The Rumpus: Aura Complete"] = {
102963,
},
["CPR: General Trigger to Mishka"] = {
102964,
},
["Summon Mishka: Text Aura"] = {
102968,
102969,
},
["Kiryn Rescue Script"] = {
102970,
},
["Summon Kiryn"] = {
102971,
105977,
},
["Flag Kiryn Tracking Quest"] = {
102972,
},
["Abandonar Um lugar mais alto"] = {
102973,
},
["Clear Kiryn Tracking Quest"] = {
102974,
},
["Sombras Perseguidoras"] = {
102983,
102984,
102985,
},
["Rivett Rescue Script"] = {
102986,
},
["Flag Rivett Tracking Quest"] = {
102987,
},
["Evocar Pinno"] = {
102988,
105978,
106232,
113016,
125820,
131002,
},
["Salto do Pinno"] = {
102991,
},
["The Rumpus: Summon Brute"] = {
102993,
},
["Andar Sombrio"] = {
102994,
103020,
158783,
158785,
158786,
193595,
355675,
1237880,
},
["Cavidade Sombria"] = {
102995,
102996,
102997,
},
["Jogar Arroz"] = {
102998,
},
["Clear Rivett Tracking Quest"] = {
102999,
},
["Manto Sombrio"] = {
103004,
105915,
110231,
423566,
},
["Gorrok Rescue Script"] = {
103007,
},
["Sombras Sifonadas"] = {
103013,
103016,
},
["Flag Gorrok Tracking Quest"] = {
103014,
},
["Summon Gorrok"] = {
103015,
105980,
131003,
},
["Emboscador Sombrio"] = {
103018,
131262,
},
["Clear Gorrok Tracking Quest"] = {
103022,
},
["Shokia Rescue Script"] = {
103026,
},
["Flag Shokia Tracking Quest"] = {
103027,
},
["Summon Shokia"] = {
103028,
105981,
125808,
131005,
},
["Clear Shokia Tracking Quest"] = {
103029,
},
["Forcecast Ride Vehicle"] = {
103031,
107050,
},
["Force Reaction Tushui Monks"] = {
103051,
},
["Generic Quest Invisibility Detection 25"] = {
103059,
},
["Rock Jump A"] = {
103069,
},
["Rock Jump B"] = {
103070,
},
["Forcecast Rock Jump A"] = {
103071,
},
["Forcecast Rock Jump B"] = {
103072,
},
["Instakill Spawn Group"] = {
103073,
},
["Tartaruga de Negraluna"] = {
103074,
},
["Balão de Negraluna"] = {
103076,
140218,
},
["Rock Jump C"] = {
103077,
},
["Forcecast Rock Jump C"] = {
103078,
},
["Absorver"] = {
103079,
137174,
140564,
180086,
180088,
180089,
211453,
300683,
444458,
458173,
},
["Aura da Bolsa Esquerda"] = {
103080,
},
["Urso Dançante de Negraluna"] = {
103081,
},
["Aura da Bolsa Direita"] = {
103082,
},
["Electricity Aura"] = {
103105,
},
["Boss Emote - Unstable Solinoid"] = {
103106,
},
["Evocar Salva de Solenóide"] = {
103107,
},
["Cosmetic Rope Beam"] = {
103109,
119901,
119959,
},
["Libertar os jinyus"] = {
103115,
},
["Coagir o Espírito da Água"] = {
103116,
},
["The Great Banquet: Summon Wu's Mug"] = {
103120,
},
["The Great Banquet: Despawn Wu's Mug"] = {
103121,
},
["Capturar o Espírito da Água"] = {
103124,
},
["Pelotinho"] = {
103125,
},
["Enchendo Barril"] = {
103126,
},
["Bandeiras ao vento: Missão cumprida"] = {
103138,
},
["See Fires Script"] = {
103143,
},
["Jade Forest - Wreck of the Sky Shark - Invisibility Detection 15"] = {
103144,
},
["Jade Forest - Wreck of the Sky Shark - Invisibility Detection 16"] = {
103145,
},
["Jade Forest - Wreck of the Sky Shark - Invisibility Detection 17"] = {
103146,
},
["Jade Forest - Wreck of the Sky Shark - Invisibility Detection 18"] = {
103147,
},
["Retidão Lancinante"] = {
103149,
103151,
103161,
},
["Teleport to Playful Spirit Location 1"] = {
103152,
},
["Resíduo de Folha-carmim"] = {
103153,
},
["Teleport to Playful Spirit Location 2"] = {
103154,
},
["Teleport to Playful Spirit Location 3"] = {
103155,
},
["Teleport to Playful Spirit Location 4"] = {
103156,
},
["Costas Robustas: Aura de Arrasto Ligada"] = {
103157,
},
["Costas Robustas: Aura de Arrasto Desligada"] = {
103158,
},
["Summon Spirit of Water"] = {
103163,
103538,
104017,
105891,
108983,
},
["Alegre"] = {
103164,
118101,
1307934,
},
["Cancel See Eastern Fire"] = {
103165,
},
["Cancel See Western Fire"] = {
103166,
},
["Cancel See Southern Fire"] = {
103167,
},
["Cancel See Northern Fire"] = {
103168,
},
["Rena do Ajudante"] = {
103170,
},
["Vingança da Terra"] = {
103173,
103174,
103176,
103177,
103178,
165843,
},
["Sombras Infiltrantes"] = {
103175,
103182,
201037,
205014,
205015,
},
["Sangue Negro da Terra"] = {
103180,
103785,
103851,
},
["Salvar Filhote"] = {
103181,
},
["Cavalo da Montanha"] = {
103195,
},
["Cavalo Veloz da Montanha"] = {
103196,
},
["Evocar Dinamite Improvisada"] = {
103205,
},
["Companheiro de An Pelo ao Vento (Evocar)"] = {
103206,
},
["Risco de Proximidade"] = {
103220,
},
["Desjadificação"] = {
103224,
},
["Ativação da Catapulta"] = {
103231,
122204,
},
["Evocar Soldado Caído"] = {
103233,
},
["Olhar Destruidor"] = {
103236,
},
["The Debriefing 02: Summon Sully Vehicle"] = {
103237,
},
["The Debriefing 02: Teleport In"] = {
103239,
},
["Nau da Aliança"] = {
103240,
},
["Obediência Total"] = {
103241,
110096,
},
["Proximity Risk - TEST VERSION"] = {
103242,
},
["Spirit of Water Guardian Aura"] = {
103244,
},
["Water Spirit Guardian Aura"] = {
103245,
105890,
},
["Efeito de Evocar Tumba Congelada"] = {
103249,
},
["Gatilho de Evocar Tumba Congelada"] = {
103250,
},
["Montar Jaula de Guaxinim"] = {
103253,
},
["Jade Trovejante"] = {
103254,
},
["Pegar Orc"] = {
103259,
},
["Update Zone Auras, Phase Shift, and Interactions"] = {
103261,
177502,
232929,
334265,
},
["Relatório de Sully"] = {
103274,
},
["The Debriefing 02: Assemble Raccoon Cage Effect"] = {
103290,
},
["Ameaça do Manto Sombrio Eliminada"] = {
103319,
},
["Conteúdo do Carrinho de Balões"] = {
103320,
},
["Jade Trovejante (efeito)"] = {
103323,
},
["Hora do Crepúsculo"] = {
103327,
106174,
106370,
106371,
106389,
},
["Generic Quest Invisibility Detection 20"] = {
103339,
},
["Crepúsculo Lancinante"] = {
103362,
103363,
103526,
},
["Ativar Distribuidor de Módulos Teleguiados"] = {
103366,
},
["Bungie Jump 01"] = {
103367,
},
["Summon Bungie Bunny 01"] = {
103368,
},
["Bungie Beam"] = {
103397,
},
["Centro AOI"] = {
103399,
},
["Reverse Cast Bungie Beam"] = {
103401,
},
["Repor Guia do Aventureiro de Negraluna"] = {
103413,
},
["Bônus de Furtividade do Emboscador Sombrio"] = {
103420,
},
["Defensor Heroico"] = {
103421,
},
["Relatório de Rell"] = {
103422,
},
["The Debriefing 01: Summon Rell Vehicle"] = {
103425,
},
["The Debriefing 01: Teleport In"] = {
103428,
},
["Aura do Companheiro de An Pelo ao Vento"] = {
103429,
},
["The Debriefing 01: Summon Sully"] = {
103430,
},
["The Debriefing 01: Summon Little Yu"] = {
103431,
},
["The Debriefing 01: Despawn Summons"] = {
103432,
},
["Reverter Lançamento do Raio"] = {
103433,
},
["Sombras Perturbadoras"] = {
103434,
103948,
},
["Bungie Beam 02"] = {
103436,
},
["The Debriefing 01: Summon Master"] = {
103437,
},
["Summon Bungie BEAM Bunny 01"] = {
103439,
},
["Cancel Beam"] = {
103442,
151134,
},
["Bungie Beam 03"] = {
103443,
},
["The Debriefing 01: Amber's Anim Aura"] = {
103444,
},
["The Debriefing 01: Summon Foe"] = {
103445,
},
["Evocar Caixote de Suprimentos Intacto"] = {
103446,
},
["Player Summon Supply Crate"] = {
103447,
},
["Generic Quest Invisibility Detection 21"] = {
103458,
},
["Jadificação"] = {
103475,
104147,
104563,
134216,
},
["Examinar Estátua de Jade"] = {
103487,
},
["Cristal Ressoante"] = {
103494,
103545,
103640,
},
["Vazio da Obliteração"] = {
103521,
103571,
103627,
103946,
104002,
105336,
109187,
110780,
},
["Difusão do Caos"] = {
103527,
104031,
106836,
245584,
245585,
249078,
249079,
254615,
254616,
},
["Seleção de Alvo"] = {
103528,
260096,
278390,
288422,
293859,
},
["Verificação de Agro do Manto Sombrio, Furtividade"] = {
103530,
},
["The Debriefing 02: Southeastern Credit"] = {
103531,
},
["The Debriefing 02: Southwestern Credit"] = {
103532,
},
["The Debriefing 02: Northern Credit"] = {
103533,
},
["Perigo"] = {
103534,
250391,
257332,
262032,
280756,
305439,
359761,
},
["Trigger Water Spirit Completion"] = {
103535,
},
["The Debriefing 02: Summon Amber"] = {
103537,
},
["The Debriefing 02: Summon Little Yu"] = {
103539,
},
["The Debriefing 02: Summon Rell"] = {
103540,
},
["Seguro"] = {
103541,
317106,
},
["The Debriefing 02: Summon Master"] = {
103542,
},
["The Debriefing 02: Despawn Summons"] = {
103543,
},
["Tonque de Negraluna"] = {
103544,
},
["Zepelim de Negraluna"] = {
103549,
},
["Gatilho de Purificar Espírito"] = {
103551,
},
["Evocar Almirante Taylor"] = {
103552,
},
["Alvo de Purificar Espírito"] = {
103553,
},
["Raio de Jade"] = {
103554,
},
["Esfolamento de Jade"] = {
103555,
},
["Bomba de Fumaça Sufocante"] = {
103558,
103790,
1266593,
1266595,
},
["Interromper Esfolamento de Jade"] = {
103560,
},
["Barreira de Lâminas Inferior"] = {
103562,
},
["The Debriefing 03: Teleport In"] = {
103563,
},
["The Debriefing 03: Summon Yu Vehicle"] = {
103564,
},
["The Debriefing 03: Summon Sully"] = {
103566,
},
["The Debriefing 03: Summon Amber"] = {
103567,
},
["The Debriefing 03: Summon Rell"] = {
103568,
},
["The Debriefing 03: Summon Master"] = {
103569,
},
["Relatório de Yu"] = {
103570,
},
["Test - Fire Nova Aura"] = {
103574,
},
["The Debriefing 03: Sign Credit"] = {
103575,
},
["Torso Kill Credit"] = {
103576,
},
["Poça em Chamas"] = {
103577,
},
["Crescimento da Luz Purificadora"] = {
103579,
},
["The Debriefing 03: Despawn Summons"] = {
103580,
},
["Arm Kill Credit"] = {
103581,
},
["Evocar Luz Purificadora 1"] = {
103584,
},
["Evocar Luz Purificadora 2"] = {
103585,
},
["Evocar Luz Purificadora 3"] = {
103586,
},
["Pônei-marinho"] = {
103588,
},
["Míssil de Aparecimento de Serviçal Congelado 2"] = {
103589,
},
["Míssil de Aparecimento de Serviçal Congelado 3"] = {
103590,
},
["Evocar Karasshi Destemido"] = {
103592,
105882,
105899,
113087,
},
["Shoulder Kill Credit"] = {
103593,
},
["Visual de Aparecimento de Serviçal Congelado"] = {
103595,
},
["Head Kill Credit"] = {
103596,
},
["Mira da Luz Purificadora"] = {
103600,
},
["Fechado!"] = {
103602,
},
["Enfeitiçar Taylor"] = {
103605,
},
["The Debriefing 04: Teleport In"] = {
103608,
},
["The Debriefing 04: Summon Amber Vehicle"] = {
103609,
},
["Summon Scroll Completion Controller"] = {
103610,
},
["The Debriefing 04: Summon Master"] = {
103611,
},
["The Debriefing 04: Despawn Summons"] = {
103615,
},
["Relatório de Amber"] = {
103616,
103823,
103824,
},
["Derramamento de Sangue Periódico"] = {
103617,
},
["Blood Spurt Eyes Visual"] = {
103618,
},
["The Debriefing 04: Summon Sniper Rifle"] = {
103619,
},
["The Debriefing 04: Sniper Rifle Teleport"] = {
103620,
},
["The Debriefing 04: Summon Sully"] = {
103623,
},
["Corrupção Profunda"] = {
103628,
105171,
105173,
107975,
107976,
107977,
108220,
109389,
109390,
116319,
117739,
217942,
1256276,
1256278,
},
["The Debriefing 04: Summon Hozen Guard, Idle"] = {
103629,
},
["Evocar Rinoceronte de Montaria Treinado"] = {
103633,
},
["Vapores de Fusão"] = {
103635,
103968,
108233,
108235,
},
["Evocar Cristal Ressoante"] = {
103639,
},
["Borrifo de Meleca"] = {
103644,
151052,
151079,
152423,
152693,
152694,
250684,
},
["Impacto Purificante"] = {
103648,
103651,
241345,
295337,
295338,
295352,
295354,
295357,
295358,
295364,
295366,
299345,
299347,
303765,
323072,
323195,
334053,
389443,
454605,
1247922,
},
["Fumaça do Sonho"] = {
103652,
},
["Purificado"] = {
103653,
103654,
117235,
122840,
142654,
143523,
144452,
146022,
229279,
310362,
1301963,
},
["Summon Lotus Completion Controller"] = {
103659,
},
["Magiataque"] = {
103669,
109888,
143431,
145563,
},
["[DND] Release Spirit"] = {
103672,
},
["Auto-repulsão 50 Vertical"] = {
103673,
},
["Onda de Virtude"] = {
103676,
103677,
103678,
103680,
103681,
103684,
},
["Crescimento da Onda de Virtude"] = {
103683,
},
["The Debriefing 01: Force Summon Foe"] = {
103685,
},
["Espírito Quimérico"] = {
103691,
},
["[DND] Transformar Ancestral Ululante"] = {
103694,
},
["Golpe Primoroso"] = {
103695,
},
["Golpe Duplo"] = {
103696,
193607,
257464,
257465,
270697,
271310,
271455,
277291,
277907,
317904,
317905,
329744,
329745,
384157,
384177,
389247,
413473,
413474,
470296,
470316,
},
["Bruxa de Jade Evoca"] = {
103701,
},
["The Debriefing 01: Summon Leader"] = {
103702,
},
["The Debriefing 01: Force Summon Leader"] = {
103703,
},
["Sangue de Go'rath"] = {
103704,
103932,
109352,
109361,
109365,
},
["[DND] Soul Visual TEMP"] = {
103708,
},
["Cosmético de Quirumbro"] = {
103714,
103756,
},
["An Windfur (Boss Fight summon)"] = {
103715,
},
["Asira Drake Force Asira to Dismount"] = {
103719,
},
["Desmontar Asira"] = {
103720,
},
["Filhote Pandaren Escalando Árvore"] = {
103721,
},
["The Debriefing 02: Rell Credit"] = {
103722,
},
["Cosmético – Sono de Hidra"] = {
103723,
},
["Fogos de Artifício de Negraluna"] = {
103740,
},
["Chutar Destruidor Vazio"] = {
103745,
},
["Cosmetic - Freeze at Stand 0.0 sec Anim Kit (Death Cancels)"] = {
103749,
},
["The Debriefing 03: Little Statue Aura"] = {
103752,
},
["The Debriefing 03: Big Statue Aura"] = {
103753,
},
["Epifania Crepuscular"] = {
103754,
103755,
},
["Crepúsculo Devorador"] = {
103762,
},
["Remoção de Deslocamento"] = {
103764,
},
["Crepúsculo Corruptivo"] = {
103767,
103769,
},
["Mira do Crepúsculo Corruptivo"] = {
103768,
},
["Evocar Crepúsculo Corruptivo 1"] = {
103770,
},
["Evocar Crepúsculo Corruptivo 2"] = {
103771,
},
["Evocar Crepúsculo Corruptivo 3"] = {
103772,
},
["Crescimento do Crepúsculo Corruptivo"] = {
103773,
},
["Crepúsculo"] = {
103774,
103775,
137532,
137535,
236556,
243499,
259349,
371023,
1231378,
1231379,
1231521,
},
["Onda Crepuscular"] = {
103778,
103780,
103781,
103782,
103783,
103784,
},
["Generic Quest Invisibility Detection 29"] = {
103786,
},
["Control GUID Script Cast Dest (Use Override Points)"] = {
103789,
},
["Verificação de Agro do Manto Sombrio, Base"] = {
103793,
},
["The Debriefing 04: Hozen Guard Check"] = {
103794,
},
["The Debriefing 04: Spacer Aura 01"] = {
103811,
},
["The Debriefing 04: Spacer Aura 02"] = {
103812,
},
["Fogo Ascendente"] = {
103813,
103817,
},
["The Debriefing 04: Spacer Aura 03"] = {
103814,
},
["The Debriefing 04: Spacer Aura 04"] = {
103815,
},
["The Debriefing 04: Spacer Aura 05"] = {
103816,
},
["Totem do Fogo Ascendente"] = {
103819,
108374,
},
["The Debriefing 04: Force Switch to Seat 1"] = {
103820,
},
["Vórtice Terrestre"] = {
103821,
104512,
109615,
},
["The Debriefing 04: Force Switch to Seat 2"] = {
103825,
},
["Dose Dupla"] = {
103827,
273007,
273009,
350517,
358974,
1240213,
1240214,
},
["Armipotente"] = {
103828,
213427,
237744,
340718,
356353,
356356,
},
["The Debriefing 04: Summon Hozen Guard, Charge Stage 5"] = {
103839,
},
["Atirando em Sully"] = {
103841,
},
["The Debriefing 04: Sully's Unit Frame"] = {
103843,
},
["The Jade Witch update"] = {
103845,
},
["Essência Misteriosa Maior"] = {
103847,
},
["Essência Misteriosa Inferior"] = {
103848,
},
["The Debriefing 04: Summon 30 Second Timer"] = {
103849,
},
["Criar Fragmento Etéreo"] = {
103850,
},
["The Debriefing 04: Force Hozen Guard Check"] = {
103852,
},
["The Debriefing 04: Summon Hozen Guard, Wander"] = {
103854,
},
["Lançar Jade"] = {
103855,
},
["The Debriefing 04: Summon Hozen Guard, Patrol"] = {
103856,
},
["The Debriefing 04: Hozen Guard Check Backup"] = {
103858,
},
["Nova de Jade"] = {
103859,
},
["The Debriefing 04: Spacer Aura 06"] = {
103865,
},
["The Debriefing 04: Summon Barrel"] = {
103867,
},
["Teleporte para o Santuário Dragônico Negro"] = {
103868,
},
["The Debriefing 04: Summon 35 Second Timer"] = {
103871,
},
["Evocar Zin'Jun"] = {
103883,
},
["Energizar Cajado de Pei-Zhi"] = {
103884,
},
["Cajado de Pei-Zhi"] = {
103885,
},
["Descanse em paz"] = {
103897,
},
["The Debriefing 04: Copy Damage Aura"] = {
103898,
},
["The Debriefing 04: Body Aura"] = {
103899,
},
["Ping Zin'Jun 01"] = {
103900,
},
["Ping Zin'Jun 02"] = {
103901,
},
["Ping Zin'Jun 03"] = {
103902,
},
["Ping Zin'Jun 04"] = {
103903,
},
["Torrente Gélida"] = {
103904,
103962,
104050,
104055,
104058,
},
["The Debriefing 04: Summon Hellscream's Vanguard"] = {
103906,
},
["The Debriefing 04: Summon Hozen Guard, Charge Stage 6"] = {
103907,
},
["Evocar Gato da Bruxa de Jade"] = {
103910,
},
["Ping Zin'Jun 05"] = {
103912,
},
["Amedrontar"] = {
103913,
245231,
},
["Lute Comigo!"] = {
103920,
400385,
426561,
},
["Matar Tumba Congelada"] = {
103921,
},
["Duração da Luta"] = {
103925,
},
["Duração da Celebração"] = {
103929,
},
["Celebrar Bebendo!"] = {
103930,
},
["Celebrar!"] = {
103931,
444674,
444676,
},
["Águas da Eternidade"] = {
103952,
103954,
},
["Águas Curativas"] = {
103956,
164887,
178661,
260874,
303437,
389312,
},
["Lâmina Vil"] = {
103966,
183016,
183019,
183210,
183226,
183370,
183641,
183643,
187015,
203557,
204497,
213241,
213243,
232893,
233710,
236167,
240945,
241197,
290286,
290287,
290288,
472802,
1225127,
1225130,
},
["Conceder Sangue"] = {
103969,
},
["Queimadura Vil"] = {
103972,
184256,
217521,
217526,
217530,
218360,
222141,
224688,
231848,
239180,
239642,
241262,
243255,
248500,
248501,
248502,
251993,
},
["Interromper Conclusão do Ritual"] = {
103975,
},
["Chapa Quente Craniana"] = {
103977,
103997,
},
["[DND] Apanhador de Espíritos Visual"] = {
103979,
},
["Postura do Tigre Agressivo"] = {
103985,
},
["Ox Cart Guardian Aura"] = {
103986,
},
["Chamas Abissais"] = {
103992,
245208,
},
["The Debriefing 02: Summon Tiger"] = {
103994,
},
["The Debriefing 02: Force Summon Tiger"] = {
103995,
},
["Summon Ox"] = {
103999,
},
["Summon Ox Cart"] = {
104000,
},
["Ox Follow Trigger"] = {
104003,
},
["Ox Despawn Trigger"] = {
104004,
},
["Mira de Luz"] = {
104005,
},
["Empurrão"] = {
104008,
323151,
362166,
},
["Break Gong Credit"] = {
104012,
},
["Emote Stun"] = {
104015,
},
["Alvo Válido"] = {
104016,
198294,
},
["The Debriefing 02: Summon Raccoon"] = {
104021,
},
["Crédito de Jorro d'Água"] = {
104023,
},
["Interrupt the Ritual - Summon Pei-Zhi"] = {
104030,
},
["Interrupt the Ritual - Summon Shan Jitong"] = {
104032,
},
["Raio do Portal: Verde, Conector"] = {
104034,
},
["Raio do Portal: Verde, Próprio"] = {
104038,
},
["Lanterna Lunar"] = {
104047,
},
["Lanterna do Festival"] = {
104049,
},
["Selecionador de Alvo"] = {
104052,
},
["The Debriefing 02: Summon Ambushing Hozen"] = {
104053,
},
["The Debriefing 02: Force Summon Hozen"] = {
104054,
},
["Generic Dummy"] = {
104080,
},
["See Quest Invis 6 (Targeted)"] = {
104087,
},
["Cajado de Pei-Zhi Liberado"] = {
104105,
},
["The Debriefing 03: Summon Socks"] = {
104114,
},
["Libertar Espírito de Fogo"] = {
104115,
},
["Forcecast - Unleashed Staff of Pei-Zhi"] = {
104116,
},
["The Debriefing 03: Summon Widow"] = {
104119,
},
["Texto Sabedoria Símia"] = {
104126,
},
["Sabedoria Símia"] = {
104127,
},
["See Quest Invis 2 (Targeted)"] = {
104132,
},
["[DND] Magia Ritual de Shan Jitong"] = {
104149,
},
["The Mission: Forcecast Summon Cannon Bunny"] = {
104157,
},
["[DND] Ritual Magic Beam"] = {
104158,
},
["[DND] Ritual of Spiritbinding Bolt PZ"] = {
104173,
},
["[DND] Ritual of Spiritbinding Bolt Golem"] = {
104175,
},
["[DND] Trigger Ritual Bolt"] = {
104183,
},
["Cosmetic - Drunken Intoxication (Visual Only)"] = {
104186,
},
["Mordida Inebriante"] = {
104195,
},
["REMOVE Quest Invis 3 (Targeted)"] = {
104196,
},
["Impulso de Demônio"] = {
104205,
188857,
},
["Teste de Quadro de Unidade"] = {
104212,
},
["Disparo Lunar"] = {
104214,
104313,
104688,
423924,
},
["Recolhendo Amostra de Toxina"] = {
104215,
},
["Veneno Hozen de Kiryn"] = {
104236,
},
["Consomê de Carpa Dourada"] = {
104237,
},
["Lançar Veneno de Kiryn"] = {
104238,
},
["[DND] Shan Escapa"] = {
104241,
},
["Efeito da Planta Alcoolofóbica"] = {
104244,
},
["Bolinho de Peixe"] = {
104297,
},
["Bife de Tigre na Brasa"] = {
104298,
},
["Peixe das Flores Eternas"] = {
104299,
},
["Costela ao Camarão com Pimenta do Reino"] = {
104300,
},
["Cenouras Salteadas"] = {
104301,
},
["Fritada do Vale"] = {
104302,
},
["Bifum Névoa Marinha"] = {
104303,
},
["Sopa de Névoa Rodopiante"] = {
104304,
},
["Tartaruga na Brasa"] = {
104305,
},
["Ensopado de Peixe Mogu"] = {
104306,
},
["Bolinho de Camarão"] = {
104307,
},
["Salmão Espírito de Fogo"] = {
104308,
},
["Surpresa de Caranguejo ao Vapor"] = {
104309,
},
["Assado de Ave Selvagem"] = {
104310,
},
["Travessa de Dois Peixes"] = {
104311,
},
["Rolinhos Primavera Chuan Tian"] = {
104312,
},
["Evocar Espreitadores do Medo"] = {
104316,
193331,
193332,
196273,
196274,
196281,
334727,
364750,
364751,
418540,
418543,
464874,
464880,
464881,
474397,
474398,
474399,
},
["Diabrete Selvagem"] = {
104317,
215817,
215818,
215819,
279910,
296553,
464894,
1250204,
},
["Drenagem Psíquica"] = {
104322,
104323,
207175,
207412,
},
["Ventos Assustados"] = {
104332,
},
["Frightened Winds Aura"] = {
104333,
},
["+9 em Todos os Atributos"] = {
104335,
},
["Relatório de Riko"] = {
104342,
104344,
},
["Relatório de Kiryn"] = {
104343,
},
["Relatório de Shokia"] = {
104345,
104474,
104475,
},
["Vigília Sombria"] = {
104347,
109391,
206983,
444374,
1216093,
},
["Scouting Report 01: Summon Gorrok Vehicle"] = {
104348,
},
["Scouting Report 01: Summon Riko"] = {
104350,
},
["Scouting Report 01: Summon Shokia"] = {
104351,
},
["Scouting Report 01: Summon Kiryn"] = {
104353,
},
["Scouting Report 01: Teleport In"] = {
104354,
},
["Scouting Report 01: Summon Master"] = {
104355,
},
["Scouting Report 01: Despawn Summons"] = {
104357,
},
["Cosmetic - Loot Sparkles LARGE (Mod Aura Vision 1)"] = {
104361,
},
["Inicializar Chuva Ácida"] = {
104362,
},
["Evocar Veículo"] = {
104364,
154609,
267258,
267453,
332712,
339160,
345064,
1250260,
1250261,
1253883,
1286171,
1286186,
1286421,
1286426,
1290930,
1290932,
},
["Scouting Report 02: Summon Kiryn Vehicle"] = {
104365,
},
["Evocar Gizado"] = {
104366,
},
["Scouting Report 02: Summon Riko"] = {
104367,
},
["Scouting Report 02: Summon Shokia"] = {
104368,
},
["Scouting Report 02: Teleport In"] = {
104369,
},
["Scouting Report 02: Summon Master"] = {
104370,
},
["Scouting Report 02: Despawn Summons"] = {
104371,
},
["Sangue Negro de Go'rath"] = {
104377,
104378,
},
["Aura Imolante"] = {
104379,
104387,
357289,
357290,
357291,
},
["Mestre Cozinheiro Zen"] = {
104382,
125322,
},
["Elevado de Esquiva"] = {
104385,
},
["Superintelecto"] = {
104389,
},
["Superarmadura"] = {
104392,
},
["Lança das Trevas"] = {
104394,
},
["Atributos Gloriosos"] = {
104395,
},
["Vento Revigorante"] = {
104396,
109064,
},
["Scouting Report 03: Summon Riko Vehicle"] = {
104399,
},
["Muralha de Sombra"] = {
104400,
},
["Maior de Proteção"] = {
104401,
},
["Superior de Acerto Crítico"] = {
104404,
},
["Maior de Precisão"] = {
104408,
},
["Velocidade Embaçada"] = {
104409,
},
["Scouting Report 03: Summon Shokia"] = {
104410,
},
["Feitiço de Ejeção da Chuva Ácida"] = {
104411,
},
["Scouting Report 03: Summon Kiryn"] = {
104412,
},
["Scouting Report 03: Teleport In"] = {
104413,
},
["Passo do Pandaren"] = {
104414,
},
["Scouting Report 03: Summon Master"] = {
104415,
},
["Superior de Aceleração"] = {
104417,
},
["Scouting Report 03: Despawn Summons"] = {
104418,
},
["Superforça"] = {
104419,
},
["Superior de Maestria"] = {
104420,
},
["Borrifo Desembebedador"] = {
104422,
},
["Canção do Vento"] = {
104423,
104425,
104510,
125373,
126014,
},
["Espírito de Jade"] = {
104427,
104993,
},
["Força Elemental (DND)"] = {
104428,
},
["Força Elemental"] = {
104430,
116616,
154457,
154458,
},
["Feitiço de Ejeção INVOLUNTÁRIA da Chuva Ácida"] = {
104431,
},
["Aço Inquieto"] = {
104434,
118334,
118335,
120032,
272026,
408975,
408976,
},
["Colosso"] = {
104440,
116631,
},
["Água Corrente (DND)"] = {
104441,
},
["Canção do Rio"] = {
104442,
116660,
},
["Scouting Report 03: Summon Jinyu"] = {
104443,
},
["Scouting Report 03: Summon Scout"] = {
104444,
},
["Scouting Report 03: Force Summon Jinyu"] = {
104446,
},
["Scouting Report 03: Force Summon Scout"] = {
104447,
},
["Evocar Ji Pata de Fogo"] = {
104450,
105306,
117973,
},
["Scouting Report 04: Summon Shokia Vehicle"] = {
104462,
},
["Arremessar Estrela"] = {
104463,
},
["Impacto de Estrela de Arremesso"] = {
104464,
},
["Entrada Vil"] = {
104468,
},
["Scouting Report 04: Despawn Summons"] = {
104469,
},
["Peixe Explodido"] = {
104470,
},
["Scouting Report 04: Sniper Rifle Teleport"] = {
104471,
},
["Scouting Report 04: Summon Kiryn"] = {
104472,
},
["Parar História"] = {
104473,
},
["Scouting Report 04: Force Switch to Seat 1"] = {
104476,
},
["Scouting Report 04: Force Switch to Seat 2"] = {
104477,
},
["Carregar Anel Decodificador"] = {
104480,
},
["Scouting Report 04: Teleport In"] = {
104481,
},
["Scouting Report 04: Summon Jinyu Guard, Idle"] = {
104484,
},
["Scouting Report 04: Summon Jinyu Guard, Patrol"] = {
104485,
},
["Scouting Report 04: Summon Jinyu Guard, Wander"] = {
104486,
},
["Trigger Ji Air Plateau Departure"] = {
104489,
},
["Forcecast Trigger Ji Air Plateau Departure"] = {
104490,
},
["Jeremy's Dummy Aura"] = {
104494,
},
["Águas Alcoólicas"] = {
104495,
},
["Scouting Report 04: Summon Riko"] = {
104505,
},
["Ping Veículo"] = {
104508,
105131,
115050,
},
["Cantéolo"] = {
104509,
},
["Água Refrescante"] = {
104513,
367177,
},
["Pônei de Negraluna"] = {
104515,
},
["Vazão de Luz"] = {
104516,
104528,
},
["Carneiro de Khaz Modan"] = {
104517,
},
["Reverse Cast Rope Beam"] = {
104526,
},
["Florescer Venenoso"] = {
104527,
},
["Botão-da-morte 01"] = {
104529,
},
["Botão-da-morte 02"] = {
104530,
},
["Botão-da-morte 03"] = {
104531,
},
["Botão-da-morte 04"] = {
104532,
},
["Botão-da-morte 05"] = {
104533,
},
["Botão-da-morte 06"] = {
104535,
},
["Botão-da-morte 07"] = {
104536,
},
["Botão-da-morte 08"] = {
104538,
},
["Botão-da-morte 09"] = {
104539,
},
["Barragem de Lava"] = {
104540,
104545,
173480,
173482,
173484,
173489,
176356,
176357,
176358,
176369,
469713,
469716,
},
["Impacto do Botão-da-morte"] = {
104541,
},
["Entregar Cervo Bêbado"] = {
104542,
},
["Inicializar"] = {
104555,
143694,
196755,
217137,
218127,
},
["Enviar Ping de Pássaro"] = {
104560,
},
["Cantéolo (DND)"] = {
104561,
104562,
},
["Entregar Criptograma Chamuscado a Jogador"] = {
104569,
},
["Cosmetic - Skipping Aura"] = {
104570,
},
["Summon Aysa"] = {
104571,
106636,
114728,
115332,
115334,
115493,
117497,
118499,
120344,
126059,
},
["Reproduzir Filme - Asa da Morte 3"] = {
104574,
},
["Boss Emote - Jes-Tereth 01"] = {
104575,
},
["Boss Emote - Jes-Tereth 02"] = {
104576,
},
["Boss Emote - Varian 01"] = {
104577,
},
["Boss Emote - Varian 02"] = {
104578,
},
["Boss Emote - Varian 03"] = {
104579,
},
["Boss Emote - Varian 04"] = {
104580,
},
["Deciframento"] = {
104581,
},
["Boss Emote - Varian 05"] = {
104582,
},
["Boss Emote - Jes-Tereth 03"] = {
104583,
},
["Boss Emote - Taylor 01"] = {
104584,
},
["Boss Emote - Taylor 02"] = {
104585,
},
["Boss Emote - Taylor 03"] = {
104587,
},
["Boss Emote - Taylor 04"] = {
104588,
},
["Boss Emote - Taylor 05"] = {
104592,
},
["Forcecast Summon Aysa, Wind Chamber"] = {
104593,
},
["Chamado do Mago Espiritual"] = {
104596,
},
["Sentinel Eloria Credit"] = {
104609,
},
["Lumian Starwhisper Credit"] = {
104610,
},
["Nayeth Frostmoon Credit"] = {
104611,
},
["Trigger Aysa Wind Chamber Middle"] = {
104612,
},
["Finelar Mistwalker Credit"] = {
104613,
},
["Forcecast Trigger Aysa Wind Chamber Middle"] = {
104614,
},
["Trigger Aysa Wind Chamber Rear"] = {
104615,
},
["Forcecast Trigger Aysa Wind Chamber Rear"] = {
104616,
},
["Bicho Feliz"] = {
104619,
354102,
},
["Controle de Rolagem"] = {
104621,
105036,
105740,
105773,
105777,
},
["Criar Petição do Mercador"] = {
104629,
},
["Coletar Petição do Mercador"] = {
104644,
},
["Sequência de Morte da Viúva Pataverde"] = {
104656,
},
["[DND] Absorb Wayward Ancestor Trigger"] = {
104659,
},
["Evocar Ventonegro"] = {
104670,
},
["Cosmético do Debilitador do Senhor do Medo"] = {
104672,
},
["Scouting Report 02: Summon Harmless Raccoon"] = {
104676,
},
["Esfola Debilitante"] = {
104678,
},
["Scouting Report 02: Force Summon Alliance Soldier"] = {
104679,
},
["Scouting Report 02: Force Summon Raccoon"] = {
104680,
},
["Reversão de Jade"] = {
104681,
},
["Outra Rodada"] = {
104685,
},
["[DND] Wayward Ancestor Transform/Visual"] = {
104689,
},
["Scouting Report 03: Kiryn Transform"] = {
104696,
},
["Estilhaçar Voragem"] = {
104698,
},
["Shin Kill Credit"] = {
104701,
},
["[DND] De volta à natureza"] = {
104702,
},
["Rede de Jinyu"] = {
104716,
107355,
},
["Scouting Report 03: Summon Soldier"] = {
104719,
},
["Elmo de Soldado"] = {
104720,
},
["Scouting Report 04: Summon Soldier"] = {
104721,
},
["Scouting Report 04: Summon Master"] = {
104722,
},
["Companheiro de An Pelo ao Vento (Evocação Inicial)"] = {
104723,
},
["Hawk Wing Fire Effect"] = {
104724,
107476,
107477,
117638,
},
["Equipamento de Assassino"] = {
104726,
106283,
136033,
},
["Scouting Report 04: Summon Barrel"] = {
104728,
},
["Evocar Fera Espiritual Pacífica"] = {
104732,
},
["Aysa Wind Chamber Guardian Aura"] = {
104734,
},
["Infusão Herbal"] = {
104735,
},
["Evocar Espírito de Fera Enraivecido"] = {
104736,
},
["Arremessar Garrafa Espiritual"] = {
104737,
},
["Atirando"] = {
104739,
259174,
386192,
414549,
},
["Evocar Garrafa Espiritual"] = {
104740,
},
["Scouting Report 04: Summon Jinyu Guard, Charge Stage 3"] = {
104741,
},
["Scouting Report 04: Summon Jinyu Guard, Charge Stage 4"] = {
104744,
},
["Visão Demoníaca"] = {
104746,
186631,
213486,
},
["Submergir Máquina Toupeira"] = {
104747,
},
["Forcecast to Master for Aysa See Invis"] = {
104748,
},
["Captain Rufus Hardwick Credit"] = {
104755,
},
["Estilhaço de Alma"] = {
104756,
104759,
123171,
224369,
224370,
224372,
247054,
281592,
357275,
},
["Teleporte para o Santuário Dragônico Esmeralda"] = {
104761,
247889,
},
["Phase Shift: Dragon Fight + Normal"] = {
104762,
},
["Teleporte para o Santuário Dragônico Bronze"] = {
104764,
},
["The Debriefing 04: Arrow"] = {
104766,
},
["Visual de Aparecimento de Arcurion"] = {
104767,
},
["Scouting Report 04: Knock Out Soldier"] = {
104769,
},
["Evocar Companheiro de Jian"] = {
104770,
},
["Estado do Colar"] = {
104771,
},
["Determinação Interminável"] = {
104773,
173189,
},
["Criatura Invis a Si Mesma"] = {
104775,
},
["Summon Shadow Bunny"] = {
104782,
104866,
104867,
},
["Lâmina Mágica de Varo'then"] = {
104815,
104816,
104817,
104818,
104819,
},
["Lâmina Cravada"] = {
104820,
104823,
109542,
},
["Arco de Magiataque"] = {
104822,
105523,
105524,
},
["Fogo Desembebedador"] = {
104838,
},
["Fogos de Artifício Sobrecarregados"] = {
104855,
},
["[DND] Polymorph Impact Only Visual"] = {
104857,
},
["Efeito de Área de Dor Lancinante"] = {
104876,
},
["Boss Emote - Alison Devay 01"] = {
104881,
},
["Fúria de Shango"] = {
104888,
},
["Sangue Negro de Shu'ma"] = {
104894,
110746,
},
["Cerveja Torpe"] = {
104895,
},
["Sangue Sombrio de Shu'ma"] = {
104896,
110748,
},
["Sangue Carmesim de Shu'ma"] = {
104897,
110750,
},
["Sangue Ácido de Shu'ma"] = {
104898,
110743,
},
["Captain Ardan Blastbarrel Credit"] = {
104899,
},
["Sangue de Cobalto de Shu'ma"] = {
104900,
105027,
110747,
},
["Sangue Chamejante de Shu'ma"] = {
104901,
108221,
110753,
},
["Lager Explosiva"] = {
104909,
},
["Cartilha da Tripulação do Bombatonel"] = {
104910,
},
["Hobgoblin Furioso"] = {
104917,
},
["Banquete Pandarênico"] = {
104924,
104958,
105190,
},
["Toque Corruptor"] = {
104939,
108101,
203150,
203180,
245746,
245748,
254602,
254604,
},
["First Mate Williams Credit"] = {
104941,
},
["Meditar"] = {
104946,
104973,
107200,
118697,
119098,
121801,
124416,
125163,
130088,
141923,
260165,
290724,
378446,
},
["Meditate - Stun and Invis"] = {
104947,
104974,
114269,
},
["Kit de Paraquedista de Alma Dragônica"] = {
104953,
105008,
},
["Drenagem Vil"] = {
104961,
},
["Laço de Panda Vermelho"] = {
104962,
},
["Panda Vermelho Laçado"] = {
104971,
105512,
},
["Usar de Pé"] = {
104975,
114246,
298986,
},
["Drunk Red Panda Credit"] = {
104976,
},
["Ajoelhando-se"] = {
104978,
105591,
114247,
259299,
},
["Evocar Vela"] = {
104979,
114248,
291342,
},
["Sentar"] = {
104980,
139814,
149278,
149279,
1282505,
},
["Evocar Ka Pao"] = {
104985,
105094,
105667,
105838,
114561,
},
["Summon Mogu Attacker Force Cast"] = {
104987,
},
["Água na Cara"] = {
104988,
105142,
105604,
105719,
},
["Acordar"] = {
104992,
105608,
},
["Dádiva de Sargeras"] = {
104998,
180106,
233458,
233459,
233460,
233461,
233462,
233463,
233464,
233465,
233466,
233467,
233468,
233469,
},
["Evocar Visgo"] = {
104999,
105537,
313024,
336359,
373063,
383069,
384834,
437994,
438000,
},
["Evocar Elemental"] = {
105000,
135279,
158365,
222149,
267496,
267535,
287517,
346132,
346134,
347796,
347797,
354554,
354555,
364507,
370332,
455814,
},
["Controlador de Aparecimento"] = {
105003,
},
["Estilhaçamento de Cristal Vil"] = {
105004,
},
["Cometa Fulgurante"] = {
105007,
},
["Dádiva da Sargeras"] = {
105009,
},
["Speak to Shen-zin Su Credit"] = {
105010,
},
["[DND] Cancel Shapeshift and Mounts"] = {
105011,
},
["Escala Aumentada em 50%"] = {
105014,
},
["Uma ponte entre terra e céu"] = {
105015,
},
["Summon Pei-Zhi Actor (To Bridge Earth and Sky)"] = {
105016,
},
["Evocar Companheiro do Aprendiz Ji Furor Ébrio"] = {
105017,
},
["Force Cast - To Bridge Earth and Sky Intro"] = {
105019,
},
["Ver Invis de Missão 2 (demônio criador)"] = {
105029,
},
["Phase Transition (Fist)"] = {
105032,
},
["Sangue Calcinante"] = {
105033,
108218,
},
["[ph] Undead"] = {
105037,
},
["Rasgo Etéreo"] = {
105041,
140138,
140258,
186953,
189891,
194232,
194235,
194668,
198724,
198726,
198727,
199457,
200304,
219057,
},
["Mudança de Brilho de Cristal Vil"] = {
105046,
},
["Sabedoria das eras ACEITAR"] = {
105049,
},
["Ping Ka Pao"] = {
105051,
},
["Summon Dust Bunny"] = {
105052,
105650,
194044,
},
["Evocar Canisvil"] = {
105053,
105054,
148736,
148855,
168023,
170129,
180150,
180213,
224503,
224504,
360610,
},
["Arco Tesserato Periódico"] = {
105055,
},
["Nuvem de Fumaça de Ka Pao"] = {
105060,
},
["The Mission: Summon Stealth Bomber 1"] = {
105063,
},
["Detect Quest Invis 4 Target"] = {
105064,
},
["Barragem de Mísseis Arcanos"] = {
105066,
105068,
},
["Ódio Calcinante"] = {
105067,
105069,
444409,
444410,
444466,
},
["Tan-Chao State"] = {
105071,
},
["Mão de Eluna"] = {
105072,
109546,
},
["See Quest Invis 7 (Targeted)"] = {
105076,
},
["Destruição de Espreitador de Cristal Vil"] = {
105079,
},
["Generic Ride Aura Seat 1"] = {
105080,
},
["Lickity Lich"] = {
105086,
},
["Wisdom of the Ages Event Script"] = {
105087,
105660,
},
["Amostra de Sombra"] = {
105088,
},
["Stun Phase Summon"] = {
105089,
105262,
105664,
114258,
},
["Trigger Spirit of Fire at Temple"] = {
105090,
},
["Cerveja de Fogo"] = {
105091,
},
["Summon Personal Tan-Chao Bunny"] = {
105092,
},
["Nova de Fogo Vil"] = {
105093,
189957,
192440,
},
["Player See Incense"] = {
105097,
},
["The Mission: Summon Stealth Seat"] = {
105099,
},
["The Mission: Summon Stealth Bomber 2"] = {
105100,
},
["The Mission: Summon Stealth Bomber 3"] = {
105101,
},
["The Mission: Summon Stealth Bomber 4"] = {
105102,
},
["Meditation Script SEAT 02"] = {
105111,
105271,
114264,
},
["Névoa da Meditação"] = {
105112,
105272,
105716,
114266,
},
["Relaxe"] = {
105114,
},
["Overseer Moxx Credit"] = {
105116,
},
["Abrindo o Tan-Chao"] = {
105117,
},
["Espreitador de Cristal Vil Destruído"] = {
105119,
},
["Tan-Chao Energiza"] = {
105120,
},
["Leopardinho de Negraluna"] = {
105122,
},
["Movimento da Barra de Meditação"] = {
105125,
105276,
114424,
},
["Periodic Meditation Check"] = {
105127,
105275,
105672,
114423,
},
["Meditação FALHOU"] = {
105128,
105277,
114425,
},
["Inferno!"] = {
105141,
335528,
335532,
335538,
335544,
},
["Espelho da Visão Verdadeira"] = {
105147,
},
["Névoas Esmeralda"] = {
105148,
209251,
},
["Golpe de Ka Pao"] = {
105153,
},
["See Quest Invis 13"] = {
105156,
106474,
119305,
124263,
127680,
},
["See Quest Invis 14"] = {
105157,
106475,
119306,
124264,
},
["See Quest Invis 15"] = {
105158,
106493,
119307,
124265,
},
["See Quest Invis 16"] = {
105160,
106494,
124266,
},
["See Quest Invis 17"] = {
105161,
109067,
124267,
},
["See Quest Invis 18"] = {
105162,
124268,
175590,
},
["Player Summon Critters"] = {
105164,
},
["To Bridge Earth and Sky: General Trigger to Tan-Chao"] = {
105165,
},
["Vencer Missão"] = {
105167,
105317,
105669,
},
["Tan-Chao Flash"] = {
105168,
},
["Force Cast Summon Spy"] = {
105170,
},
["[DND] Spooky Vehicle Root"] = {
105172,
},
["Mão de Gul'dan"] = {
105174,
176725,
194227,
196282,
206844,
209125,
209126,
210015,
212256,
212258,
212262,
212721,
212722,
215736,
215738,
215739,
464890,
464895,
1250188,
1250273,
},
["Summon Butterfly 01"] = {
105175,
},
["Summon Butterfly 02"] = {
105176,
},
["Summon Butterfly 03"] = {
105178,
},
["Helen's Test Spell"] = {
105179,
},
["Espelho da Visão Verdadeira - Inocente"] = {
105180,
},
["Espelho da Visão Verdadeira - Culpado"] = {
105181,
},
["Tan-Chao State Final"] = {
105182,
},
["Summon Squirrel 01"] = {
105183,
},
["Summon Squirrel 02"] = {
105184,
},
["Summon Rabbit 01"] = {
105186,
},
["Summon Rabbit 02"] = {
105187,
},
["Tan-Chao Flash Final"] = {
105188,
},
["Cosmético de Conector de Cristal Vil"] = {
105192,
},
["Grande Banquete Pandarênico"] = {
105193,
105194,
},
["Conector Morto"] = {
105201,
},
["[DND] Spooky Ghost Aura"] = {
105202,
},
["Summon Butterfly 04"] = {
105203,
},
["Escorrer"] = {
105204,
},
["Cosmético de Ultraxion"] = {
105211,
},
["Dilatar Tempo"] = {
105214,
},
["Esfera Arcana Passiva Periódica"] = {
105217,
},
["Lança-chamas Abissal"] = {
105218,
},
["Evocar Espião Noctiélfico"] = {
105220,
},
["Birita"] = {
105222,
},
["Resíduo"] = {
105223,
120938,
122055,
145786,
145790,
248821,
295517,
323551,
323573,
328832,
},
["Fogo no Barco de Atracamento Noctiélfico"] = {
105227,
},
["Balão Verde"] = {
105228,
},
["Balão Amarelo"] = {
105229,
},
["Dor de Cabeça Latejante"] = {
105234,
},
["Dor de Cabeça Iminente"] = {
105235,
},
["To Bridge Earth and Sky: Clear My Mogu Summons"] = {
105236,
},
["To Bridge Earth and Sky: Force Cast Clear Summons"] = {
105237,
},
["Chama Imortal"] = {
105238,
1243320,
},
["Implosão de Portal Demoníaco"] = {
105239,
},
["Absorver Sangue"] = {
105241,
105244,
279036,
},
["Bater palma com uma mão inicializar"] = {
105242,
},
["Evocar Muralha de Fogo"] = {
105243,
},
["Cosmético Evocar Muralha de Fogo Vil PH"] = {
105247,
},
["Sangue Absorvido"] = {
105248,
},
["Pulso Cosmético Evocar Muralha de Fogo Vil PH"] = {
105250,
},
["To Bridge Earth and Sky: Summon Shan Jitong Actor Outro"] = {
105251,
},
["To Bridge Earth and Sky: Summon Pei-Zhi Actor Outro"] = {
105252,
},
["The Mission: Horde Cannon"] = {
105253,
105257,
105258,
},
["Tempestade Congelada"] = {
105256,
213083,
213085,
213130,
213131,
214191,
230330,
278487,
309400,
309451,
309572,
309573,
1235656,
1235658,
1235684,
1297738,
1297739,
1297740,
1297749,
1312759,
1312760,
},
["Trincheira Aquosa"] = {
105259,
110317,
113836,
},
["Shadow Hunter Urko'jin Credit"] = {
105264,
},
["Onda de Gelo"] = {
105265,
105314,
111854,
120036,
120037,
},
["[DND] Shan Jitong Transform"] = {
105283,
},
["Gelo Estilhaçado"] = {
105289,
396667,
408763,
455996,
},
["Evocar Chefe Hozen"] = {
105290,
},
["Golpe do Chefe"] = {
105291,
},
["Captain Cartheron Credit"] = {
105292,
},
["Lançar Nabo"] = {
105296,
105511,
105513,
},
["Lançar Melancia"] = {
105301,
105519,
},
["Corrente Cristalina"] = {
105311,
105482,
},
["Sobrecarga Cristalina"] = {
105312,
1233917,
},
["The Mission: Summon Crash Seat"] = {
105319,
},
["Ira dos Sonhos"] = {
105325,
428023,
428055,
},
["[DND] Cancel Action Bars on Quest Complete"] = {
105326,
},
["Summon Questgiver Bunny"] = {
105330,
},
["Desenterrar"] = {
105332,
176047,
432262,
},
["Summon Master Shang Xi"] = {
105333,
106623,
126040,
},
["Puxão do Portal"] = {
105334,
105335,
105339,
105386,
105438,
105531,
},
["Sombras"] = {
105340,
151151,
151152,
173497,
305026,
},
["Canal de Caça"] = {
105353,
},
["Laço do Rancheiro"] = {
105355,
105402,
},
["Contagem de Cervos"] = {
105356,
},
["Varar Armadura"] = {
105363,
105385,
198944,
},
["To Bridge Earth and Sky: Summon Shan Jitong Gate Bunny Outro"] = {
105364,
},
["Estado do Portão"] = {
105365,
},
["Placa Voando à Esquerda"] = {
105366,
},
["Conduto de Raio"] = {
105367,
105369,
105371,
105377,
275388,
275389,
275391,
275393,
275394,
318065,
467778,
468226,
},
["Barragem de Orquídeas"] = {
105368,
},
["Soco da Orquídea"] = {
105370,
},
["Loop"] = {
105374,
},
["Trava de Caça em Espreitador"] = {
105375,
},
["Darkened Horror State"] = {
105378,
},
["Pulso Cosmético de Caça"] = {
105379,
},
["Coletar Truta"] = {
105382,
},
["Orquídeas Purificando"] = {
105383,
},
["Placa Voando à Direita"] = {
105384,
},
["Cutilada de Dragão"] = {
105387,
148025,
},
["Cosmetic - Polution Aura"] = {
105389,
},
["Darkened Terror State"] = {
105390,
},
["Evocar Assento do Impacto"] = {
105393,
},
["Missão - Teleporte: Cavernas do Tempo (Compatível com LM)"] = {
105394,
},
["Looping Ground Suck Animkit"] = {
105395,
},
["Mergulho de Dragão"] = {
105398,
},
["Trava de Caça Fixada"] = {
105399,
},
["Devoração de Dragão"] = {
105400,
},
["Óleo Eletrificado"] = {
105406,
},
["Recently Shocked (DND)"] = {
105412,
},
["Vômito de Crocolisco"] = {
105414,
},
["The Mission: Summon Rell Nightwind"] = {
105415,
},
["Fingir de Morto (Afogado)"] = {
105419,
},
["Combinação de Cores"] = {
105420,
105435,
105436,
105437,
105439,
105440,
105441,
},
["Animkit do Final de Mannoroth"] = {
105422,
},
["Julgamentos do Sábio"] = {
105424,
105427,
},
["Strip Aura: Staff of Pei-Zhi (Target)"] = {
105428,
},
["Estraçalhamento de Dragão"] = {
105429,
},
["Atordoamento Demoníaco"] = {
105430,
},
["Filhotes!"] = {
105434,
},
["Debilitado"] = {
105442,
},
["Calor Pustuloso"] = {
105444,
105445,
417039,
420950,
420968,
427895,
428358,
428359,
452008,
},
["Colocar Armadilha"] = {
105447,
189038,
257903,
302587,
319980,
},
["Enchendo buracos de marmota"] = {
105450,
},
["Fogo-fátuo de Hyjal: Expressão do Chefe 1"] = {
105452,
},
["Fogo-fátuo de Hyjal: Expressão do Chefe 2"] = {
105453,
},
["Fogo-fátuo de Hyjal: Expressão do Chefe 3"] = {
105454,
},
["Fogo-fátuo de Hyjal: Expressão do Chefe 4"] = {
105455,
},
["Marmota Furiosa"] = {
105457,
},
["Marmotic Aura"] = {
105459,
},
["Cosmético de Círculo de Evocação de Caça"] = {
105460,
},
["Aparecimento de Círculo de Evocação de Caça"] = {
105462,
},
["Gatilho de Círculo de Evocação de Caça"] = {
105463,
},
["Cosmético de Tempestade de Raios"] = {
105466,
},
["Agro de Bola de Fogo Vil"] = {
105469,
105491,
},
["Lançar Tofu Mega Picante"] = {
105471,
105503,
105504,
},
["Aura Alta - Azul"] = {
105473,
},
["Aura Alta - Vermelho"] = {
105474,
},
["Aura Alta - Verde"] = {
105475,
126267,
135611,
},
["Aura Alta - Amarelo"] = {
105476,
132482,
135603,
135997,
},
["Aura Roxa, grande"] = {
105477,
},
["Aura Alta - Preta"] = {
105478,
},
["Plasma Calcinante"] = {
105479,
109379,
},
["Açoite de Chamas"] = {
105490,
},
["Cancelar Agro de Bola de Fogo Vil"] = {
105492,
},
["Presa Fácil"] = {
105493,
},
["Trava em Jogador Rastreada"] = {
105496,
},
["Soco Pelo ao Vento"] = {
105497,
},
["Summon Windfur Cyclone"] = {
105498,
},
["Lar Desembebedador"] = {
105499,
},
["Estado Zen"] = {
105501,
1241136,
},
["Evocar Senhorita Fanny"] = {
105508,
115583,
},
["Ataque-me Peroth'arn"] = {
105509,
},
["Tentáculos Agarradiços"] = {
105510,
105563,
161559,
161560,
315175,
315176,
330897,
337097,
1282887,
1282889,
},
["Caixa Aberta"] = {
105518,
},
["Frenesi Interminável"] = {
105521,
},
["Launch Friend"] = {
105522,
115587,
},
["Rapidez Vil"] = {
105526,
},
["Coloração Azul"] = {
105527,
108268,
150747,
},
["Cosmetic - Polution Aura 2"] = {
105529,
},
["Rugido Cosmético"] = {
105533,
},
["Explosão de Bola de Fogo Vil"] = {
105538,
},
["Difusão de Mana"] = {
105539,
108228,
110742,
},
["Absorver Energia Vil"] = {
105543,
},
["Decomposição Vil"] = {
105544,
},
["Perturbação Vil"] = {
105545,
},
["Fim Exaurido"] = {
105548,
},
["Aparecimento de Tentáculo Pustuloso"] = {
105549,
},
["Tentáculo Pustuloso Guiar Veículo"] = {
105550,
},
["Aparecimento de Tentáculos Pustulosos"] = {
105551,
},
["Item - Bônus 2P T13 de Cavaleiro da Morte de Sangue"] = {
105552,
},
["Entregar Sementes de Lótus"] = {
105553,
},
["Vontade Heroica"] = {
105554,
106108,
106175,
},
["De volta pra prisão: Criar Jian"] = {
105557,
},
["De volta pra prisão: Criar Ling"] = {
105558,
},
["De volta pra prisão: Criar Fu Tum"] = {
105559,
},
["Pedra do Alquimista Zen"] = {
105574,
136197,
},
["Feitiço de Conquista de Mannoroth"] = {
105576,
},
["Cerveja Água na Boca"] = {
105583,
127894,
},
["Evocar Bruma Imperceptível"] = {
105584,
},
["Item - Bônus 4P T13 de Cavaleiro da Morte de Sangue"] = {
105587,
},
["Prole Vampírica"] = {
105588,
},
["Mouthwatering Brew - Stun and Invis"] = {
105589,
},
["Beber"] = {
105590,
113703,
192001,
192128,
201312,
215753,
216339,
217880,
225738,
227227,
236393,
236817,
236819,
236820,
236822,
236823,
236824,
236825,
236826,
236827,
236879,
260151,
274913,
274914,
303634,
303680,
314646,
335690,
343552,
348436,
393042,
397125,
400193,
454702,
454703,
454704,
},
["Cosmético de Raio"] = {
105592,
109405,
109406,
},
["Bêbado"] = {
105594,
128800,
174714,
251260,
251712,
252300,
258256,
258871,
262613,
275612,
409892,
1216714,
1216719,
1216720,
1259494,
},
["Iniciar Sequência do Sonho"] = {
105597,
},
["Evocar Andarilho das Lendas Cho"] = {
105598,
120476,
124222,
124377,
141738,
},
["Meteoro de Elemêntio"] = {
105599,
106242,
},
["Poça de Aparecimento"] = {
105600,
105601,
105603,
424522,
424523,
1258343,
1258384,
1258393,
1258396,
},
["Item - Bônus 2P T13 de Cavaleiro da Morte DPS"] = {
105609,
},
["Holy Dissolve Out"] = {
105616,
241547,
245626,
},
["Frasco do Alquimista"] = {
105617,
114786,
},
["Frasco de Aperfeiçoamento"] = {
105618,
},
["Xamã Carranco"] = {
105633,
},
["Reverter Morte (Vértice Negro)"] = {
105634,
},
["Voltar para as Sombras"] = {
105635,
1244601,
1250857,
},
["Item - Bônus 4P T13 de Cavaleiro da Morte DPS"] = {
105646,
},
["Raio de Elemêntio"] = {
105651,
},
["Evocar Meteoro de Elemêntio"] = {
105658,
},
["Corte Psíquico"] = {
105671,
108922,
},
["Frightened Winds Offtime Aura"] = {
105678,
},
["Elixir do Hozen Louco"] = {
105682,
114754,
},
["Elixir da Paz"] = {
105685,
114764,
},
["Estandarte de Theramore"] = {
105690,
129624,
},
["Mordida de Vermingue"] = {
105697,
114765,
},
["Poção Maior da Sorte"] = {
105699,
},
["Poção de Concentração"] = {
105701,
114782,
},
["Poção da Serpente de Jade"] = {
105702,
114757,
},
["Poção Aguanegra"] = {
105707,
114774,
},
["Inspirado"] = {
105710,
133461,
133928,
134116,
134454,
134885,
135077,
135414,
135435,
192943,
224693,
235727,
256539,
301972,
343503,
1293623,
},
["Guerreiro Rápido"] = {
105711,
},
["Curador Rápido"] = {
105712,
},
["Item - Druida T13 Restauração 2P Bônus (Toque de Cura e Rejuvenescer)"] = {
105715,
},
["Item - Druid T13 Balance 4P Bonus (Starsurge)"] = {
105717,
},
["Reação de Demônio Marchando"] = {
105721,
},
["Item - Bônus 2P T13 de Druida de Equilíbrio (Nuvem de Insetos)"] = {
105722,
},
["Impacto de Elemêntio"] = {
105723,
110628,
110632,
},
["Rádio Foguete"] = {
105724,
},
["Item - Bônus 2P T13 de Druida Feral (Defesa Selvagem e Sangue na Água)"] = {
105725,
},
["Visual de Mini Bomba de Mana"] = {
105729,
},
["Item - Bônus 2P de Caçador T13 (Tiro Firme e Disparo da Naja)"] = {
105732,
},
["Item - Druid T13 Feral 4P Bonus (Might of Ursoc and Stampede)"] = {
105735,
},
["Poder de Ursoc"] = {
105737,
},
["Fortitude do Santo"] = {
105742,
},
["Item - Bônus 2P Paladino T13 Sagrado (Ira Vingativa)"] = {
105743,
},
["Item - Paladin T13 Protection 4P Bonus (Divine Guardian)"] = {
105744,
},
["Chamar Draco"] = {
105748,
105749,
105750,
105916,
},
["Cosmético Presa Fácil"] = {
105760,
},
["Evocar Presa Fácil"] = {
105761,
},
["Estímulo Espiritual"] = {
105763,
},
["Item - Bônus 2P T13 de Xamã de Restauração (Vagalhão de Mana)"] = {
105764,
},
["Item - Paladin T13 Retribution 2P Bonus (Judgment)"] = {
105765,
},
["Visual de Chamado dos Altaneiros"] = {
105766,
},
["Potencialização da Virtude"] = {
105767,
},
["Item - Bônus 4P de Restauração de Druida T13 (Rejuvenescer)"] = {
105770,
},
["Evocar Predador da Floresta Enfeitiçado"] = {
105772,
107012,
},
["Salto Temporal"] = {
105776,
105840,
109236,
},
["Desaparecimento da Área de Dor Lancinante"] = {
105778,
},
["Fúria dos Antepassados"] = {
105779,
},
["Item - Shaman T13 Elemental 2P Bonus (Elemental Mastery)"] = {
105780,
},
["Névoa Crescente"] = {
105781,
105782,
105783,
106234,
},
["Furto de Tempo"] = {
105785,
105791,
246834,
248050,
248051,
248466,
377510,
377511,
406543,
},
["Item – Bônus 4P T13 de Bruxo (Queimadura Anímica)"] = {
105787,
},
["Item - Mage T13 2P Bonus (Haste)"] = {
105788,
},
["Evocar Horror da Bruma"] = {
105789,
},
["Item - Bônus 4P T13 de Mago (Poder Arcano, Combustão e Veias Gélidas)"] = {
105790,
},
["Zona Temporal"] = {
105793,
105799,
105802,
105830,
105831,
106761,
106919,
107055,
107057,
108646,
},
["Lançar Pergaminho"] = {
105794,
},
["Iniciar Manopla de Ultraxion"] = {
105795,
},
["Item - Warrior T13 Arms and Fury 2P Bonus (Inner Rage)"] = {
105797,
},
["Item - Bônus 4P T13 de Paladino Sagrado (Resplendor Sagrado)"] = {
105798,
},
["Item - Paladin T13 Protection 2P Bonus (Judgment)"] = {
105800,
},
["Julgamento Tardio"] = {
105801,
},
["Agarrar Ovelha"] = {
105804,
},
["Vingador Sagrado"] = {
105809,
},
["Evocar Shang 01"] = {
105810,
},
["Evocar Shang 02"] = {
105811,
},
["Item - Bônus 4P T13 de Xamã Elemental (Sobrecarga Elemental)"] = {
105816,
},
["Item - Paladino T13 Retribuição 4P Bônus (Fanatismo)"] = {
105820,
},
["Ruptura no Tempo"] = {
105821,
},
["Ver Missão Invisibilidade 10"] = {
105822,
},
["Presença de Nozdormu"] = {
105823,
106027,
411076,
411079,
},
["Presença de Alexstrasza"] = {
105825,
106028,
411069,
411071,
412351,
420291,
},
["Graça Transitória"] = {
105826,
},
["Item - Sacerdote T13 Curador 2P Bônus (Palavra de Poder: Barreira e Hino Divino)"] = {
105827,
},
["Item - Priest T13 Healer 4P Bonus (Holy Word and Power Word: Shield)"] = {
105832,
},
["Núcleo Superaquecido"] = {
105834,
106264,
},
["Chen e Li Li: Summon Chen"] = {
105835,
},
["Chen e Li Li: Summon Li Li"] = {
105836,
},
["Chen e Li Li: Abandon"] = {
105837,
},
["Mordida Degenerativa"] = {
105841,
105842,
},
["Item - Priest T13 Shadow 2P Bonus (Shadow Word: Death)"] = {
105843,
},
["Item - Priest T13 Shadow 4P Bonus (Shadow Word: Pain)"] = {
105844,
},
["Impacto Nuclear"] = {
105845,
105846,
},
["Selar Brecha na Armadura"] = {
105847,
105848,
},
["Item - Bônus 2P T13 de Ladino (Truques do Ofício)"] = {
105849,
},
["Coloração Roxa"] = {
105850,
},
["Evocar Cerveja dos Sonhos"] = {
105852,
},
["Giro de Lâminas"] = {
105855,
105856,
105857,
168981,
168982,
168983,
168984,
461817,
461819,
1275176,
},
["Truques do Tempo"] = {
105864,
},
["Item - Bônus 4P T13 de Ladino (Dança das Sombras, Adrenalina e Vendeta)"] = {
105865,
},
["Item - Bônus 2P T13 de Xamã de Aperfeiçoamento (Arma da Voragem)"] = {
105866,
},
["Arremessar Jade"] = {
105868,
115363,
},
["Voragem Temporal"] = {
105869,
},
["Segurando Jade"] = {
105871,
},
["Item - Bônus 4P T13 de Xamã de Aperfeiçoamento (Espírito Feral)"] = {
105872,
},
["Item - Efeito 4P T13 de Xamã de Aperfeiçoamento (Espírito Feral)"] = {
105873,
},
["Item - Bônus 4P T13 de Xamã de Restauração (Graça do Andarilho Espiritual)"] = {
105876,
},
["Andarilho do Tempo"] = {
105877,
},
["Trigger Spirit of Water at Farm"] = {
105881,
},
["Evocar Pequeno Lu"] = {
105883,
},
["Summon Sully"] = {
105884,
106179,
107543,
113094,
125965,
},
["Evocar Rell"] = {
105885,
119485,
130889,
},
["Item – Bônus 2P de Bruxo T13 (Aceleração)"] = {
105888,
},
["Earth Spirit Guardian Aura"] = {
105889,
},
["Summon Spirit of Earth"] = {
105892,
108982,
118036,
},
["Trigger Spirit of Earth at Temple"] = {
105893,
},
["Hot Air Balloon Credit"] = {
105895,
},
["Essência dos Sonhos"] = {
105900,
105996,
106047,
106049,
109342,
109344,
412884,
412885,
412886,
},
["Evocar combinação de Tigre Cativo Jinyu"] = {
105901,
},
["Evocar Ki Ki"] = {
105902,
},
["Fonte de Magia"] = {
105903,
106048,
106050,
109346,
109347,
369459,
372571,
372581,
375783,
408083,
411212,
1289630,
},
["Completamente Fundida"] = {
105904,
},
["Corda de Prisioneiro Jinyu"] = {
105906,
},
["Item - Bônus 4P Armas e Fúria T13 Guerreiro (Golpe Colossal)"] = {
105907,
},
["Item – Guerreiro T13 Proteção 2P Bônus (Revanche)"] = {
105908,
},
["Escudo de Fúria"] = {
105909,
},
["Item – Guerreiro T13 Proteção 4P Bônus (Muralha de Escudos)"] = {
105911,
},
["Largar Jade"] = {
105912,
},
["Fortaleza de Escudo"] = {
105914,
},
["Evocar Pedaço de Jade"] = {
105917,
},
["Drop Jade Cover Cast"] = {
105918,
},
["Cronocaçador"] = {
105919,
108687,
},
["Item - Hunter T13 4P Bonus (Arcane Shot)"] = {
105921,
},
["Cosmético de Forçar Lançamento de Espreitador do Manto Sombrio"] = {
105922,
},
["Ajudante de Manto Sombrio de Illidan"] = {
105923,
},
["Cosmético Espreitador de Manto Sombrio de Illidan"] = {
105924,
},
["Luz Efêmera"] = {
105925,
105926,
109075,
109200,
129378,
405768,
405790,
},
["Desvanecer no Crepúsculo"] = {
105927,
},
["Ultraxion Cancelar Cosmético Reino Normal"] = {
105928,
},
["Ultraxion Cosmético Reino Normal"] = {
105929,
},
["Sangue Regenerativo"] = {
105932,
105934,
105937,
105969,
263933,
277247,
277564,
},
["Summon Elder Lusshan-Om"] = {
105938,
},
["Summon Jinyu Warrior"] = {
105940,
},
["Ninho"] = {
105944,
190279,
279916,
294716,
366625,
367446,
},
["Salto Shado-pan"] = {
105946,
105947,
105948,
105949,
105950,
105951,
105952,
105953,
105954,
105955,
105956,
105957,
105958,
105959,
105965,
105966,
106165,
106166,
106167,
106168,
106169,
106170,
115414,
115415,
115416,
},
["Inicializar Sinal de Fumaça"] = {
105960,
},
["Cajado do Parlágua"] = {
105961,
105970,
},
["Temporizador Inicial"] = {
105964,
},
["Summon Camera"] = {
105971,
},
["Summon Clone"] = {
105973,
207668,
},
["Evocar Cajado"] = {
105975,
105976,
120109,
339772,
},
["Summon Flare"] = {
105982,
},
["Golpear com Cajado"] = {
105983,
},
["Circunvolução Temporal"] = {
105984,
105992,
},
["Falar com a água"] = {
105991,
106001,
},
["Fenda Aquosa"] = {
105994,
105997,
106000,
},
["Summon Beam Target"] = {
105995,
202003,
},
["Ver Hozen"] = {
105998,
},
["Lançar Pescador Goblin"] = {
105999,
},
["Cosmético - Borrifo"] = {
106003,
107021,
},
["Degradação"] = {
106005,
},
["Forcecast Player to Summon Self"] = {
106006,
},
["Summon Flag"] = {
106007,
},
["Visão de Mostrasz"] = {
106015,
},
["Mann's Man: Rescue Hao"] = {
106017,
},
["Impacto de Atirar Pergaminho"] = {
106018,
},
["Criar Carne de Basilisco Cristajade"] = {
106020,
},
["Presença de Kalecgos"] = {
106026,
106029,
},
["Blackout into Ship Cinematic"] = {
106037,
},
["Tecelão de Encantos"] = {
106039,
},
["Tecencanto"] = {
106040,
},
["Arco Shado-Pan"] = {
106045,
106046,
106171,
106211,
106274,
119054,
119060,
119320,
},
["Teleportar Todos – Para a Belonave"] = {
106051,
},
["Aura de Dinamite"] = {
106052,
},
["Teleportar Indivíduo – Para as Costas do Asa da Morte"] = {
106054,
},
["Águas Corruptoras"] = {
106055,
179538,
259320,
259751,
276166,
298760,
299271,
464607,
464633,
},
["Evocar Peixe"] = {
106057,
125640,
130498,
},
["Teleportar Todos – Para Voragem"] = {
106058,
110758,
},
["Ping Splash"] = {
106059,
},
["Jogador Evoca Peixe"] = {
106060,
},
["Infiltrando-se em Corvoforte"] = {
106067,
136227,
},
["Evocar Anduin"] = {
106077,
106176,
113714,
113825,
133981,
133992,
135298,
238700,
242028,
242160,
431921,
439072,
},
["Último Defensor de Azeroth"] = {
106080,
106182,
106218,
106224,
106226,
106227,
110327,
129873,
},
["Confortar Espírito"] = {
106084,
},
["Reproduzir Filme - Asa da Morte 2"] = {
106085,
},
["Ping Splash 02"] = {
106086,
},
["Reproduzir Filme - Asa da Morte 1"] = {
106087,
},
["Evocar Ancestral"] = {
106088,
292404,
},
["Reproduzir Filme - Asa da Morte 4"] = {
106090,
},
["Teleportar Todos – Para a Base do Repouso das Serpes"] = {
106092,
},
["Teleportar Todos – Para o Topo do Repouso das Serpes"] = {
106093,
},
["Teleportar Indivíduo – Para o Olho da Eternidade"] = {
106094,
},
["Resgatar Minerador"] = {
106095,
155270,
},
["Hidrolança"] = {
106097,
106098,
106241,
106250,
396904,
396906,
397801,
397888,
},
["Desaparecer Peixe"] = {
106099,
},
["Névoa"] = {
106100,
},
["Purificar Ling"] = {
106102,
},
["Estouro de Água Corrompente"] = {
106104,
},
["Estouro de Águas Corrompidas"] = {
106105,
},
["Evocar Ling"] = {
106107,
},
["Liberar Dúvida"] = {
106112,
},
["Ling Completion Phase"] = {
106152,
106154,
},
["Forcecast Rescue Injured Sailor"] = {
106155,
},
["Blackout into Ship Cinematic Timer Aura"] = {
106157,
},
["Jade Mine Shale Spider Ping Miners"] = {
106158,
},
["Jade Mine Shale Spider Periodic"] = {
106159,
},
["Clear Phase Aura"] = {
106164,
},
["Launch A Prince's Decision"] = {
106172,
},
["Evocar Ren Pata Branca"] = {
106177,
},
["Evocar Lina Pata Branca"] = {
106178,
},
["Evocar Amber"] = {
106180,
},
["Nazgrim está perto"] = {
106188,
},
["Shokia Kill Credit"] = {
106189,
},
["Gorrok Kill Credit"] = {
106190,
},
["Kiryn Kill Credit"] = {
106191,
},
["Míssil de Arqueiro Panda"] = {
106197,
106202,
},
["Nível Alto de Alerta"] = {
106198,
182672,
201875,
213980,
216786,
},
["Corrupção Sanguínea: Morte"] = {
106199,
},
["Corrupção Sanguínea: Terra"] = {
106200,
},
["Sangue do Asa da Morte"] = {
106201,
},
["Balanço do Machado de Nazgrim"] = {
106203,
},
["Kah Kah Kill Credit"] = {
106204,
},
["Summon Cart Driver"] = {
106205,
},
["Forcecast Summon Cart Driver"] = {
106206,
},
["Corte do Machado de Nazgrim"] = {
106209,
},
["Cancel Cart Driver See Invis"] = {
106210,
},
["Por um Triz"] = {
106212,
109168,
109380,
},
["Sangue de Neltharion"] = {
106213,
},
["Shado-pan Gauntlet Cleanup"] = {
106214,
},
["Impacto da Hidrolança"] = {
106216,
},
["Criar Asa de Moscâmbar"] = {
106219,
},
["Aura de Tempo para Teleporte de Volta"] = {
106220,
109170,
109383,
},
["Skat Shooting Intro"] = {
106221,
},
["Abandonar Nazgrim"] = {
106223,
},
["Spawn Ambusher"] = {
106229,
},
["Spawn Ambusher Aura"] = {
106230,
},
["Evocar Gotícula Corrompida"] = {
106233,
106762,
121517,
123983,
},
["Chuva Erosiva"] = {
106236,
106544,
},
["Evocar Espreitador de Corvoforte"] = {
106237,
},
["Evocar Cauda"] = {
106239,
106240,
},
["Grogue de Nazgrim"] = {
106243,
},
["Crédito por Queimar Acampamento da Aliança"] = {
106245,
},
["Cosmetic - Burning Tent"] = {
106246,
},
["Entregar Grogue de Nazgrim"] = {
106256,
},
["Jade Cart Visual"] = {
106257,
},
["Lançar Nabo Pintado de Laranja"] = {
106263,
106266,
},
["Pulso de Hidrolança"] = {
106267,
106319,
},
["Transformar Nabo"] = {
106271,
},
["Distância Máxima de Plano de Corte"] = {
106272,
},
["Marca de Garra"] = {
106273,
},
["Trigger Master Li Fei, Fight Completion"] = {
106275,
},
["Curtindo Pandária adoidado: Evocar Li Li"] = {
106276,
132102,
},
["Remove Quest Invis Detection 3"] = {
106279,
},
["Summon Fire Central Temple Turn-in Controller"] = {
106282,
},
["Coletando Água Barrenta"] = {
106284,
106318,
},
["Summon Outhouse Hozu"] = {
106285,
},
["RC Ride Outhouse 01"] = {
106288,
},
["Ping Hozen 01"] = {
106289,
},
["Extrair Dúvida"] = {
106290,
},
["Ping Hozen 02"] = {
106291,
},
["Derramar Água Barrenta"] = {
106292,
},
["Coletar Água Barrenta"] = {
106294,
106309,
},
["Ping Hozen 03"] = {
106295,
},
["Ping Hozen 04"] = {
106296,
},
["Tentou Voar"] = {
106297,
109169,
109381,
},
["Aura de Tempo para Teleporte de Volta – Voar"] = {
106298,
109171,
109384,
},
["Conversa do Asa da Morte"] = {
106300,
},
["Cosmetic - Applaud"] = {
106301,
},
["Rugido do Asa da Morte"] = {
106302,
},
["Ping Hozen KILL"] = {
106303,
},
["Ping Hozen 05"] = {
106305,
},
["Jogar Fezes"] = {
106306,
},
["Jade Mines Arrival Event: Summon Controller / Trigger Cooldown"] = {
106308,
},
["Jade Mines Arrival Event: Summon Fleeing Miner 1"] = {
106311,
},
["Summon Earth Central Temple Turn-in Controller"] = {
106313,
},
["Jade Mines Arrival Event: Summon Fleeing Miner 2"] = {
106316,
},
["Jade Mines Arrival Event: Summon Fleeing Miner 3"] = {
106317,
},
["Jade Mines Arrival Event: Summon Dust Bunny"] = {
106320,
},
["Summon Player Vehicle"] = {
106321,
},
["Player Enter Vehicle"] = {
106322,
},
["Lançar Bomba de Metano"] = {
106323,
},
["Grandes mentes bebem parecido: Summon Chen"] = {
106324,
},
["Grandes mentes bebem parecido: Summon Li Li"] = {
106325,
},
["Lavar"] = {
106329,
106331,
106334,
115575,
},
["Golpe do Tornado"] = {
106330,
106332,
106345,
},
["Grandes mentes bebem parecido: Summon Mudmug"] = {
106336,
},
["Jade Mines Arrival Event: Cooldown"] = {
106341,
},
["Jade Mines Arrival Event: Camera Shake"] = {
106346,
},
["Force Cast - Jade Mines Arrival Event"] = {
106347,
},
["Pancada de Tornado"] = {
106352,
},
["Clawblade Visual Aura"] = {
106353,
},
["Aiyu Visual Aura"] = {
106354,
},
["Armadura de Batalha de Chufa"] = {
106356,
},
["Monstruosidade Instável"] = {
106372,
106376,
106377,
106378,
106379,
106380,
106381,
106390,
},
["Instabilidade Crescente"] = {
106373,
},
["Instabilidade Crepuscular"] = {
106374,
106375,
109176,
},
["Evocar Hozen com Peixe 1"] = {
106386,
},
["Evento de Peixe"] = {
106387,
344098,
},
["Erupção Crepuscular"] = {
106388,
},
["Evocar Hozen com Peixe (pré-lançar)"] = {
106392,
},
["Instabilidade Máxima"] = {
106395,
},
["Ofensiva do Crepúsculo"] = {
106401,
107586,
107588,
107589,
107927,
235815,
235846,
},
["Evocar Hozen com Peixe 2"] = {
106405,
},
["Evocar Hozen com Peixe 3"] = {
106406,
},
["Evocar Hozen com Peixe 2 (pré-lançar)"] = {
106407,
},
["Evocar Hozen com Peixe 3 (pré-lançar)"] = {
106408,
},
["Conversando com Anduin"] = {
106410,
},
["Summon Rivett EVENT"] = {
106411,
},
["Trigger Conversing with Anduin"] = {
106412,
},
["Bolha de Fogo"] = {
106413,
106470,
106532,
106533,
106534,
106535,
106721,
113760,
115324,
115325,
},
["Methane Bomb Triggered Effect"] = {
106416,
},
["Golpe de Palma"] = {
106421,
128435,
},
["Palma Trêmula"] = {
106422,
107079,
},
["Liberar Vibrações"] = {
106423,
},
["Preparar Bomba de Metano 03"] = {
106424,
},
["Preparar Bomba de Metano 01"] = {
106426,
},
["Ataque das Mil Mãos"] = {
106427,
106428,
},
["Chute Tornado"] = {
106433,
106434,
182675,
182677,
196085,
196086,
196087,
},
["Chute Voador"] = {
106439,
110279,
110283,
110646,
110647,
114487,
114488,
118411,
124002,
},
["Lançador Rápido"] = {
106442,
},
["Ladino Rápido"] = {
106443,
},
["Preparar Bomba de Metano 02"] = {
106445,
},
["Postura de Aparar"] = {
106447,
106454,
},
["Efeito de Aparo"] = {
106455,
},
["Presença de Ysera"] = {
106456,
106457,
411091,
411103,
},
["Evocar Agarrar Espírito"] = {
106458,
},
["Mímica de Agarrar Espírito"] = {
106459,
},
["Efeito de Mímica de Agarrar Espírito"] = {
106460,
},
["Evocar Água"] = {
106462,
106526,
},
["A Sonhadora"] = {
106463,
},
["Entrar no Sonho"] = {
106464,
206813,
1252560,
1252570,
1252572,
1252580,
1252584,
1252585,
1252588,
1252608,
1252679,
1270967,
},
["Trigger Cental Statue Fire Change"] = {
106465,
},
["Sonho"] = {
106466,
221635,
},
["An Pelo ao Vento Prompt de Gato"] = {
106468,
},
["Caçar"] = {
106476,
106865,
118961,
},
["Summon Jinyu Tactician"] = {
106478,
106529,
106541,
106542,
106543,
},
["Summon Jinyu Aura 01"] = {
106479,
},
["Agarrar Espírito Raio Trator"] = {
106480,
},
["Skat Shoot FAIL"] = {
106481,
},
["Skat Shot"] = {
106483,
},
["Legado: Evocar Chen"] = {
106484,
},
["Legado: Evocar Li Li"] = {
106485,
},
["Legado: Evocar Caneca de Barro"] = {
106486,
},
["Legado: Evocar Clone"] = {
106487,
},
["Golpe de Queda"] = {
106488,
106499,
},
["Manobra de Escalada"] = {
106489,
},
["Legado: Evocar Controlador"] = {
106491,
},
["Cosmético – Arremessar Faca"] = {
106492,
},
["Summon Jinyu Aura 02"] = {
106495,
},
["Summon Jinyu Aura 03"] = {
106496,
},
["Trigger Cental Brazier Fire Change"] = {
106497,
},
["Escuridão Iminente"] = {
106498,
109231,
262630,
262634,
262637,
274169,
277578,
277580,
277581,
1253325,
1253327,
},
["Manobra de Agarramento"] = {
106500,
123439,
123440,
},
["Cosmético – Ataque de Combate 1M (Bloqueado)"] = {
106501,
},
["Cosmético – Mão Secundária de Ataque de Combate (Bloqueado)"] = {
106502,
},
["Cosmético – Especial de Combate (c/ Impacto)"] = {
106504,
},
["Cosmético – Mão Secundária de Ataque de Combate (c/ Impacto)"] = {
106505,
},
["Cosmetic - Sit Zzz Breakable"] = {
106507,
},
["Virar para a Esquerda"] = {
106509,
},
["Virar para Centro-esquerda"] = {
106510,
},
["Virar para Centro-direita"] = {
106511,
},
["Virar para a Direita"] = {
106512,
},
["Virar para o Gatilho"] = {
106513,
},
["Agarrar Espírito"] = {
106514,
106539,
},
["Summon Jinyu Aura 00a"] = {
106515,
},
["Summon Jinyu Aura 00b"] = {
106516,
},
["Summon Jinyu Aura 00c"] = {
106517,
},
["Fonte Corrompida"] = {
106518,
},
["Fonte Corrupta"] = {
106519,
},
["Summon Shokia EVENT"] = {
106520,
},
["Player Summon Jinyu - SHOKIA TARGET"] = {
106528,
},
["Recuperar Corpo"] = {
106530,
},
["Ping Current Target"] = {
106531,
209670,
221755,
243891,
},
["Ping Shokia"] = {
106536,
},
["Shokia Initial Targets"] = {
106540,
},
["Inchar"] = {
106546,
},
["Sonhos despedaçados: Teleport In"] = {
106552,
},
["Sonhos despedaçados: Summon Master"] = {
106553,
},
["Sonhos despedaçados: Summon Chen Vehicle"] = {
106554,
},
["História de Chen"] = {
106555,
},
["Shan Jitong Kill Credit"] = {
106557,
},
["Failure Timer Aura"] = {
106558,
},
["Cerveja Esguichante"] = {
106560,
114381,
},
["Bigger Fish to Fry: Guardian Aura"] = {
106565,
},
["Evocar Corda com Gancho"] = {
106566,
},
["Eu sou um Gancho de Escalada"] = {
106567,
},
["Final de An Pelo ao Vento (Evocar)"] = {
106570,
},
["Forcecast Summon An Windfur"] = {
106572,
},
["Bigger Fish to Fry: Summon Warrior"] = {
106573,
},
["Bigger Fish to Fry: Summon Healer"] = {
106574,
},
["Bigger Fish to Fry: Summon Caster"] = {
106575,
},
["Bigger Fish to Fry: Summon Melee"] = {
106576,
},
["Update Area Triggers"] = {
106584,
133355,
},
["Wall Off PH"] = {
106586,
},
["Hora da Presa"] = {
106590,
106592,
106601,
106626,
106933,
106934,
},
["Curtindo Pandária adoidado: Summon Chen"] = {
106599,
},
["Aura de Agarrar Espírito Alvo Válido"] = {
106602,
},
["Summon Balloon Arrival Controller"] = {
106603,
},
["Forcecast Summon Balloon Arrival Controller"] = {
106604,
},
["Sonhos despedaçados: Summon Gao"] = {
106605,
},
["Estouro da Bolha"] = {
106612,
144443,
147444,
273309,
273335,
396486,
396492,
411163,
411643,
},
["Montar em Barril de Cerveja"] = {
106614,
},
["Espírito Equilibrado"] = {
106615,
},
["Beer Color (Cosmetic, Test)"] = {
106616,
},
["Sonhos despedaçados: Summon Beer Elemental"] = {
106618,
},
["Beer Beam (Cosmetic, Test)"] = {
106619,
},
["Proteção do Cajado de Jade"] = {
106620,
},
["Crédito por Plantar Bordão"] = {
106625,
},
["Sonhos despedaçados: Force Summon Beer Elemental"] = {
106627,
},
["Sonhos despedaçados: Summon Wuk-Wuk"] = {
106628,
},
["Sonhos despedaçados: Force Summon Wuk-Wuk"] = {
106629,
},
["Sonhos despedaçados: Summon Beer-Crazed Verming"] = {
106630,
},
["Sonhos despedaçados: Force Summon Beer-Crazed Verming"] = {
106631,
},
["Esmagar Espírito"] = {
106633,
191709,
191710,
},
["Espíritos Livres"] = {
106637,
},
["Forja d'Água"] = {
106640,
},
["Aço Giratório"] = {
106645,
106646,
106699,
106706,
162516,
174017,
174024,
174606,
174611,
450991,
451214,
},
["Rolling Barrel Cosmetic"] = {
106647,
233517,
},
["Explosão de Cerveja"] = {
106648,
106784,
107351,
233413,
233415,
233416,
239177,
239930,
},
["Faiscante Hozen"] = {
106650,
},
["Mutcho Loko"] = {
106651,
115978,
125361,
125362,
125363,
257756,
257757,
},
["Resíduo do Sha"] = {
106653,
143459,
395828,
395829,
395838,
},
["Hozu Party Hat 1"] = {
106655,
},
["Ventos Levitantes"] = {
106663,
106664,
106666,
106668,
106669,
106670,
106671,
106672,
106673,
106674,
106675,
106676,
106677,
106678,
113025,
113167,
113168,
113169,
113170,
113171,
},
["Forcecast Fire Turn-in Statue/Brazier Change"] = {
106665,
},
["Trigger Cental Statue Earth Change"] = {
106667,
},
["Corrupt Water Cosmetic"] = {
106679,
},
["Soltar Cajado"] = {
106680,
308650,
},
["Chamar Cajado"] = {
106681,
},
["Devolver Cajado"] = {
106682,
239935,
},
["Trigger Spirit of Water BEFORE Temple"] = {
106683,
},
["Forcecast Water Spirit Turn-in Trigger"] = {
106684,
},
["Forcecast Earth Turn-in Statue Change"] = {
106686,
},
["Trigger Spirit of Water at Temple"] = {
106688,
},
["Caminho dos Punhos Obstinados"] = {
106695,
},
["Punho Obstinado"] = {
106696,
},
["Efeito do Golpe"] = {
106697,
106983,
},
["Engolido"] = {
106698,
106793,
},
["Tombo"] = {
106708,
110062,
},
["Evasivo"] = {
106709,
140759,
315607,
315608,
315609,
},
["Raio de Bolha"] = {
106717,
106718,
265581,
},
["Barragem de Fogo"] = {
106723,
},
["Desconhecido"] = {
106727,
},
["Murchar Vontade"] = {
106736,
},
["Teleporte Shado-Pan"] = {
106738,
},
["Trombada de Onda"] = {
106739,
},
["Imagem Espelhada Shado-pan"] = {
106742,
106747,
106748,
},
["Teleporte Shado-pan"] = {
106743,
106749,
106750,
},
["Evocar Recipiente com Espíritos Furiosos"] = {
106751,
},
["Evocar Espírito Irritado"] = {
106752,
},
["Pandriarca Furor Ébrio Derrotado"] = {
106753,
},
["Taxi: Dawnblossom to Emperor's Omen"] = {
106758,
},
["General Trigger to Shen-zin Su"] = {
106759,
},
["Arremessar Tuscajado"] = {
106763,
},
["Cesta de Lótus"] = {
106764,
130956,
},
["Evocar Terror de Elemêntio"] = {
106765,
},
["Terror de Elemêntio"] = {
106766,
},
["Brew Barrel Periodic Trigger"] = {
106768,
115868,
115907,
233418,
},
["Explosão de Barril"] = {
106769,
107016,
114952,
114953,
115875,
122191,
123937,
130248,
141465,
207536,
233414,
233417,
342979,
},
["Liberado do Sha"] = {
106770,
},
["Águas Purificadoras"] = {
106771,
117283,
117309,
},
["Brew Barrel Cosmetic"] = {
106772,
},
["Combate Honorável"] = {
106773,
106774,
},
["Evocar Tentáculo Empalador"] = {
106775,
},
["Tentáculo Empalador"] = {
106776,
106777,
},
["Águas Corrompidas NÃO PREPARADAS"] = {
106778,
},
["Carpe Diem: Summon Warrior"] = {
106779,
},
["Carpe Diem: Summon Healer"] = {
106780,
},
["Carpe Diem: Summon Caster"] = {
106781,
},
["Carpe Diem: Summon Melee"] = {
106782,
},
["Carpe Diem: Guardian Aura"] = {
106783,
},
["Corte Distante"] = {
106786,
},
["Encharcado de Habanero"] = {
106787,
},
["Tesouro Reluzente"] = {
106788,
},
["Estilhaço"] = {
106789,
106791,
106794,
106818,
135593,
165951,
176306,
247044,
248238,
267052,
342690,
407313,
},
["Som de Introdução de Saltallus"] = {
106790,
},
["Feitiço da Manopla Direita"] = {
106792,
},
["Interromper Treinamento"] = {
106795,
},
["Punhos Obstinados 01: Summon Vehicle"] = {
106796,
},
["Essência de Jade"] = {
106797,
},
["Quest Invis 2"] = {
106809,
},
["Aprendiz Yufi"] = {
106810,
},
["[DND] Visual de Libélula"] = {
106813,
},
["Feitiço da Manopla Esquerda"] = {
106815,
},
["Syra Furor Ébrio"] = {
106816,
},
["Mestre Escriba Wei"] = {
106817,
},
["Bubble Shield Aura Canceller"] = {
106819,
128709,
},
["Dispersando"] = {
106824,
106837,
106838,
247073,
312799,
440874,
445951,
},
["Lançar Chi"] = {
106825,
},
["Lâminas Fumegantes"] = {
106826,
106827,
},
["Golpe da Serpente de Jade"] = {
106841,
398282,
},
["Ativar Proteção"] = {
106842,
106849,
106850,
},
["Acumulador de Sangue Corrompido"] = {
106843,
},
["Postura de Aparo"] = {
106844,
},
["Garrafada de Sapo"] = {
106845,
},
["AICast: Bottle Toad"] = {
106846,
},
["Cerveja Apagão"] = {
106851,
106857,
114930,
173039,
},
["Golpe dos Punhos da Fúria"] = {
106854,
},
["Chute da Serpente"] = {
106856,
},
["Fermentação"] = {
106859,
114451,
},
["Chute da Serpente de Jade"] = {
106864,
},
["Jato do Sha"] = {
106871,
106877,
117010,
117011,
},
["Esmagamento Desorientador"] = {
106872,
},
["Serpent Dance Trigger"] = {
106878,
},
["Jade Serpent Wave Stalker Periodic"] = {
106879,
},
["Armação do Dragão, Encolhimento"] = {
106881,
110969,
},
["Jade Serpent Dance Trigger"] = {
106882,
},
["Jade Serpent Wave Stalker Search"] = {
106883,
},
["Armação do Dragão, Atordoar"] = {
106884,
},
["Coletar Ovo de Andorinha"] = {
106890,
},
["Coletar Ovo de Garça"] = {
106892,
},
["Perceber Inimigos"] = {
106894,
},
["Evocar Serpente de Jade"] = {
106895,
108107,
115974,
142685,
},
["Alma de Jade"] = {
106909,
},
["Punhos Obstinados: Summon Bamboo Stack"] = {
106911,
},
["Punhos Obstinados: Summon Wood Stack"] = {
106912,
},
["Punhos Obstinados: Summon Stone Stack"] = {
106913,
},
["Regenerar"] = {
106920,
114419,
143356,
339029,
339049,
361672,
365110,
365227,
},
["Vida da Serpente de Jade"] = {
106924,
},
["Mordida Devoradora"] = {
106925,
161979,
161982,
183232,
260373,
278671,
},
["Shocking Aura"] = {
106926,
},
["Serpent Wave Summon (S)"] = {
106928,
},
["Serpent Wave Summon (E)"] = {
106930,
},
["Serpent Wave Summon (W)"] = {
106931,
},
["Fantasias da Dúvida"] = {
106935,
106936,
106937,
117731,
},
["Onda da Serpente"] = {
106938,
},
["Serpent Wave Visual"] = {
106939,
},
["Ativar Concentração"] = {
106940,
},
["Sombras da Destruição"] = {
106942,
106944,
},
["Ativar Bônus dos Aspectos"] = {
106943,
},
["Coração do Rio Rígido"] = {
106947,
},
["Coração do Rio Tempestuoso"] = {
106948,
},
["Coração do Rio Faiscante"] = {
106949,
},
["Coração do Rio Maciço"] = {
106950,
},
["Jade Selvagem Fumê"] = {
106953,
},
["Jade Selvagem Perfurante"] = {
106954,
},
["Jade Selvagem Elétrico"] = {
106955,
},
["Jade Selvagem do Sensei"] = {
106956,
},
["Jade Selvagem Fulgente"] = {
106957,
},
["Jade Selvagem Zen"] = {
106958,
},
["Serpent Wave Periodic"] = {
106959,
},
["Jade Selvagem Balanceado"] = {
106960,
},
["Jade Selvagem Vívido"] = {
106961,
},
["Jade Selvagem Turvo"] = {
106962,
},
["Atualizar Fase, Somente na Câmara Central"] = {
106963,
},
["Ativar Denalan, Entrega do Coração Enroscado em Musgo"] = {
106967,
},
["Ativar Denalan, Entrega da Fruta Brilhante"] = {
106968,
},
["Ativar Denalan, Entrega da Fronde Cintilante"] = {
106969,
},
["Ativar Denalan, Entrega da Terra de Denalan"] = {
106970,
},
["Punhos Obstinados: Break Bamboo Stack"] = {
106971,
},
["Flecha de Fogo"] = {
106972,
106973,
106979,
106992,
131241,
141785,
},
["Barra de Energia da Carga Estática"] = {
106974,
},
["Punhos Obstinados: Break Wood Stack"] = {
106977,
},
["Punhos Obstinados: Break Stone Stack"] = {
106978,
},
["Punhos Obstinados 02: Summon Vehicle"] = {
106980,
},
["Punhos Obstinados 03: Summon Vehicle"] = {
106981,
},
["Serpent Wave Summon Controller"] = {
106982,
},
["Punhos Obstinados 01: Summon Master"] = {
106985,
},
["Punhos Obstinados 02: Summon Master"] = {
106986,
},
["Punhos Obstinados 03: Summon Master"] = {
106987,
},
["Quest Launch: This is Zit"] = {
106990,
},
["Transformação do Meteoro de Elemêntio"] = {
106991,
110663,
},
["Jade Serpent Wave Trail Summon"] = {
106993,
},
["Busca da Onda da Serpente de Jade"] = {
106994,
},
["Jade Serpent Wave Summon Controller"] = {
106995,
},
["Prep de Guerra de Forte Bagarai"] = {
106997,
},
["Jade Serpent Wave Visual"] = {
107002,
},
["See Red Bang: This is Zit"] = {
107005,
},
["Red Bang: This is Zit"] = {
107006,
},
["Kill Credit: The Scryer's Dilemma"] = {
107007,
},
["Cancel Aura - See Red Bang: This is Zit"] = {
107008,
},
["Atacar Aspectos"] = {
107018,
},
["Guarda da Porta"] = {
107019,
114809,
114810,
},
["Cosmético - Lançar Pescador Goblin"] = {
107020,
},
["Cosmético - Peixe Explodido"] = {
107023,
},
["Cosmético - Aura de Dinamite"] = {
107025,
},
["Empalar Aspecto"] = {
107026,
107029,
},
["See Quest Invis 20"] = {
107027,
108695,
152426,
},
["See Quest Invis 21"] = {
107028,
129240,
152492,
152494,
},
["Ashyo's Vision: Summon Ashyo Actor (Escort)"] = {
107031,
},
["See Quest Invis 22"] = {
107032,
129241,
},
["See Quest Invis 23"] = {
107033,
129242,
},
["Corrupção do Sha"] = {
107034,
107052,
111237,
111785,
115086,
116318,
117052,
120000,
123947,
124055,
124337,
124429,
125270,
125283,
126348,
126618,
126625,
127887,
128099,
128220,
128240,
131045,
131530,
142872,
142885,
142889,
142891,
142892,
142893,
143579,
143580,
143708,
143869,
143870,
146042,
146049,
397887,
},
["Impacto de Jade"] = {
107035,
107048,
},
["Acerto Crítico de Combate"] = {
107043,
},
["Ilusão Aquática"] = {
107044,
},
["Fogo de Jade"] = {
107045,
107110,
127422,
127424,
},
["Golpe d'Água"] = {
107046,
},
["Golpe Empalador"] = {
107047,
121479,
},
["Onda da Serpente de Jade"] = {
107053,
118540,
119508,
},
["Jade Serpent Wave Periodic"] = {
107054,
},
["Ensinar Evocar Raptinho Batecauda"] = {
107066,
},
["Escalar Parede"] = {
107068,
107069,
107070,
109910,
268003,
},
["Centelha Fulgurante"] = {
107071,
107135,
},
["Epicurista"] = {
107072,
444970,
},
["Glutão"] = {
107073,
},
["Paz Interior"] = {
107074,
118526,
128814,
195243,
197073,
338577,
338579,
397768,
},
["Saltitante"] = {
107076,
},
["Fluido Viscoso"] = {
107077,
107078,
107088,
107091,
107092,
107122,
},
["Abraço do Destruidor"] = {
107082,
},
["Ódio"] = {
107084,
107085,
118328,
118524,
190830,
190833,
190836,
202862,
382419,
},
["Ensinar Evocar Panterinha"] = {
107086,
},
["Neblina do Ódio"] = {
107087,
},
["Ensinar Evocar Balão – ALIANÇA"] = {
107089,
},
["Ensinar Evocar Balão – HORDA"] = {
107090,
},
["Escolher um Jogador"] = {
107097,
},
["Míssil de Fogo de Jade"] = {
107098,
},
["Evocar Fogo de Jade"] = {
107103,
},
["Jade Fire Periodic"] = {
107108,
},
["Flores"] = {
107117,
160083,
},
["Carapaça Impenetrável"] = {
107118,
},
["Mate TODOS os Mantídeos Voadores!"] = {
107124,
},
["Faction Override"] = {
107132,
115621,
128361,
},
["Sha Amalgamation First Transformation"] = {
107134,
},
["Manto Magnético"] = {
107140,
},
["Parede de Luz Ativa"] = {
107141,
107145,
},
["Mandar Evento para Lorna"] = {
107142,
},
["Ping para Jogadores de Lorna"] = {
107143,
},
["Explosivos Mantídeos"] = {
107144,
},
["Carapaça Quebrada"] = {
107146,
111742,
126035,
442992,
},
["Assassino de Lorna"] = {
107147,
},
["Explosão de Munições Mantídeas"] = {
107153,
107197,
107215,
113654,
113655,
120552,
},
["Sobrecarga do Véu Magnético"] = {
107174,
},
["Ilusão Flamejante"] = {
107175,
},
["Sha Fountain Visual"] = {
107184,
},
["Munições Mantídeas"] = {
107188,
},
["Invisible Stacking Move Speed Increase"] = {
107199,
},
["Move Speed Increase"] = {
107201,
},
["Corcel de Tyrael"] = {
107203,
},
["Explosão Apimentada"] = {
107205,
},
["Sha Fountain Shrink Cloud"] = {
107206,
},
["Estouro de Munições Mantídeas"] = {
107216,
120551,
},
["Neblina de Ódio"] = {
107217,
273262,
273263,
273264,
},
["Broken Rope Cosmetic (for bug)"] = {
107219,
},
["Rope Cosmetic"] = {
107221,
129157,
132777,
141148,
},
["Raios de Fogo Solar"] = {
107223,
},
["Evocar Mantídeo Cospefogo"] = {
107266,
107267,
},
["Sha Fountain Summon Add Missile"] = {
107269,
},
["Sha Fountain Cleansed"] = {
107271,
},
["Ventos Engolidores"] = {
107272,
107273,
107274,
107275,
107279,
},
["Engulfing Winds Periodic Trigger"] = {
107278,
},
["Recarregando"] = {
107280,
108039,
141391,
149313,
158343,
160680,
185039,
259604,
306474,
387420,
397419,
},
["Sugar Energia"] = {
107283,
111004,
111005,
111006,
155873,
155881,
228342,
228362,
274095,
406981,
1303594,
1303596,
},
["Corrida Rápida"] = {
107284,
107290,
107342,
107343,
116297,
116298,
133713,
133714,
238127,
260287,
360391,
},
["Limpar Carga Estática"] = {
107292,
},
["Barra de Bananas"] = {
107297,
},
["Mente-colmeia"] = {
107314,
107324,
},
["Jadificado"] = {
107339,
125410,
},
["Evocar Protetorado da Colmeia"] = {
107345,
107346,
},
["Remover Barra de Bananas"] = {
107347,
},
["Sol"] = {
107349,
137075,
222081,
},
["Pergaminho do Chão"] = {
107350,
},
["Sha Fountain Summon Add"] = {
107353,
},
["Enxame Guinchador"] = {
107354,
111600,
111611,
111643,
111644,
},
["Ódio Crescente"] = {
107356,
107357,
127471,
364646,
364647,
364648,
},
["Prática com Bomba Jinyu"] = {
107358,
},
["Energia Jade"] = {
107384,
111452,
},
["Sapato na Cabeça"] = {
107393,
},
["Paraquedas Hozen"] = {
107394,
},
["Rolamento"] = {
107427,
109131,
109132,
110652,
113512,
127725,
131656,
131956,
131957,
131961,
132015,
132815,
170686,
173400,
173485,
194427,
271823,
286427,
286428,
290029,
290035,
361138,
361458,
361459,
427026,
436457,
439082,
458584,
458585,
},
["Chute do Sol Nascente"] = {
107428,
125150,
127734,
130784,
138713,
164390,
165145,
172783,
178341,
185099,
190823,
203858,
242006,
262840,
282285,
282286,
283771,
288152,
458593,
458594,
1296687,
},
["Guardião da Terra"] = {
107455,
472929,
},
["Sha Amalgamation Second Transformation"] = {
107485,
},
["Sha Amalgamation Third Transformation"] = {
107486,
},
["Teleporte Temporal"] = {
107493,
471454,
},
["Sha Amalgamation North Missile"] = {
107494,
},
["Cancelar Visão Missão Invis 1"] = {
107498,
},
["<DND> Monk Energy Driver"] = {
107500,
},
["Perdendo Velocidade"] = {
107513,
},
["Ordens de evacuação: Summon Wei Blacksoil"] = {
107515,
},
["Grifo Espectral"] = {
107516,
},
["Mantícora Espectral"] = {
107517,
},
["1Marcio's Test Spell [DNL]"] = {
107520,
},
["Ordens de evacuação: Summon Yoon"] = {
107524,
132044,
},
["Ordens de evacuação: Summon Ying"] = {
107525,
},
["Ordens de evacuação: Summon Huizhong"] = {
107527,
},
["Chamas da Punição"] = {
107532,
107536,
282939,
283063,
287513,
287659,
},
["Míssil de Cerco de Morchok"] = {
107541,
110307,
},
["Summon Nodd"] = {
107542,
},
["Ordens de evacuação: Summon Zhang"] = {
107546,
},
["Mishka Credit"] = {
107548,
},
["Abandon: Against All Odds"] = {
107549,
},
["Desvanecendo"] = {
107550,
279609,
1251061,
1265530,
1286858,
},
["Defender Repouso das Serpes"] = {
107576,
110763,
},
["Atacar Repouso das Serpes"] = {
107577,
110768,
},
["Ímpeto da Lâmina"] = {
107594,
107595,
124277,
124278,
124283,
124288,
124290,
124291,
124307,
124312,
124317,
124327,
124330,
128239,
216035,
216036,
256644,
256645,
271877,
271878,
271881,
271896,
377013,
418793,
418794,
418796,
1254460,
1254475,
1254477,
1254478,
1254479,
1254497,
1254498,
},
["Alexandrita Balanceada"] = {
107598,
},
["Alexandrita Fulgente"] = {
107599,
},
["Alexandrita Energizada"] = {
107600,
},
["Alexandrita Vigorosa"] = {
107601,
},
["Alexandrita Serrilhada"] = {
107602,
},
["Alexandrita Elétrica"] = {
107604,
},
["Alexandrita Fumê"] = {
107605,
},
["Alexandrita Ligeira"] = {
107606,
},
["Alexandrita Perfurante"] = {
107607,
},
["Alexandrita Pujante"] = {
107608,
},
["Alexandrita Radiante"] = {
107609,
},
["Alexandrita Régia"] = {
107610,
},
["Alexandrita do Sensei"] = {
107611,
},
["Alexandrita Estilhaçada"] = {
107612,
},
["Alexandrita Estável"] = {
107613,
},
["Alexandrita Turva"] = {
107614,
},
["Alexandrita Vívida"] = {
107615,
},
["Alexandrita Zen"] = {
107616,
},
["Lápis-lazúli Rígido"] = {
107617,
},
["Raio de Alma Dragônica Benéfico de Alex"] = {
107618,
},
["Lápis-lazúli Maciço"] = {
107619,
},
["Lápis-lazúli Faiscante"] = {
107620,
},
["Lápis-lazúli Tempestuoso"] = {
107621,
},
["Granada Pandariana Vistosa"] = {
107622,
},
["Granada Pandariana Brilhante"] = {
107623,
},
["Granada Pandariana Delicada"] = {
107624,
},
["Granada Pandariana Dardejante"] = {
107625,
},
["Granada Pandariana Precisa"] = {
107626,
},
["Pedra-ladina Precisa"] = {
107627,
},
["Pedra-ladina do Defensor"] = {
107628,
},
["Pedra-ladina Cinzelada"] = {
107630,
},
["Pedra-ladina Irisada"] = {
107631,
},
["Pedra-ladina do Guardião"] = {
107632,
},
["Pedra-ladina Misteriosa"] = {
107633,
},
["Pedra-ladina Purificada"] = {
107634,
},
["Pedra-ladina Retaliadora"] = {
107635,
},
["Pedra-ladina Cambiante"] = {
107636,
},
["Pedra-ladina Soberana"] = {
107637,
},
["Pedra-ladina Eterna"] = {
107638,
},
["Pedra-ladina Velada"] = {
107639,
},
["Pedra Solar Fraturada"] = {
107640,
},
["Pedra Solar Mística"] = {
107641,
},
["Pedra Solar Rápida"] = {
107642,
},
["Pedra Solar Lisa"] = {
107643,
},
["Pedra Solar Sutil"] = {
107644,
},
["Opala Tigre Proficiente"] = {
107645,
},
["Opala Tigre Ardilosa"] = {
107646,
},
["Opala Tigre do Campeão"] = {
107647,
},
["Opala Tigre Esmerada"] = {
107648,
},
["Opala Tigre Mortal"] = {
107649,
},
["Opala Tigre Hábil"] = {
107650,
},
["Opala Tigre Tenaz"] = {
107651,
},
["Opala Tigre Superior"] = {
107652,
},
["Opala Tigre Inscrita"] = {
107653,
},
["Opala Tigre Afiada"] = {
107654,
},
["Opala Tigre Luzidia"] = {
107655,
},
["Opala Tigre Polida"] = {
107656,
},
["Opala Tigre Potente"] = {
107657,
},
["Opala Tigre Temerária"] = {
107658,
},
["Opala Tigre Resoluta"] = {
107659,
},
["Opala Tigre Resplandecente"] = {
107660,
},
["Opala Tigre Habilidosa"] = {
107661,
},
["Opala Tigre Esplêndida"] = {
107662,
},
["Opala Tigre Impávida"] = {
107663,
},
["Hozu Hanging Bunny: Ride Vehicle"] = {
107664,
},
["Opala Tigre Tênue"] = {
107665,
},
["Opala Tigre Maligna"] = {
107666,
},
["Opala Tigre Obstinada"] = {
107667,
},
["Raio de Alma Dragônica Maléfico"] = {
107668,
},
["Ashyo's Vision: Summon Yue Actor"] = {
107669,
},
["Trava de Caça em Jogador"] = {
107670,
},
["O mestre oculto: Summon Lin"] = {
107673,
},
["Expressão de Sono"] = {
107674,
112925,
},
["Explosão do Raio de Alma Dragônica Maléfico"] = {
107680,
},
["Teleportar Jogadores – Portal do Pátio 1"] = {
107686,
},
["Teleportar Jogadores – Portal do Pátio 2"] = {
107687,
},
["Teleportar Jogadores – Portal do Pátio 3"] = {
107688,
},
["Teleportar Jogadores – Chefe do Pátio"] = {
107689,
},
["Teleportar Jogadores – Palácio de Azshara"] = {
107690,
},
["Teleportar Jogadores – Nascente da Eternidade"] = {
107691,
109885,
},
["Ametista Imperial Precisa"] = {
107693,
},
["Ametista Imperial do Defensor"] = {
107694,
},
["Ametista Imperial Cinzelada"] = {
107695,
},
["Ametista Imperial Irisada"] = {
107696,
},
["Ametista Imperial do Guardião"] = {
107697,
},
["Ametista Imperial Misteriosa"] = {
107698,
},
["Ametista Imperial Purificada"] = {
107699,
},
["Ametista Imperial Retaliadora"] = {
107700,
},
["Ametista Imperial Cambiante"] = {
107701,
},
["Ametista Imperial Soberana"] = {
107702,
},
["Ametista Imperial Eterna"] = {
107703,
},
["Ametista Imperial Velada"] = {
107704,
},
["Rubi Primordial Vistoso"] = {
107705,
},
["Rubi Primordial Brilhante"] = {
107706,
},
["Rubi Primordial Delicado"] = {
107707,
},
["Rubi Primordial Dardejante"] = {
107708,
},
["Rubi Primordial Preciso"] = {
107709,
},
["Resplendor do Sol Fraturado"] = {
107710,
},
["Resplendor do Sol Místico"] = {
107711,
},
["Resplendor do Sol Rápido"] = {
107712,
},
["Resplendor do Sol Liso"] = {
107713,
},
["Resplendor do Sol Sutil"] = {
107714,
},
["Ônix Vermelho Proficiente"] = {
107715,
},
["Ônix Vermelho Ardiloso"] = {
107716,
},
["Ônix Vermelho do Campeão"] = {
107717,
},
["Ônix Vermelho Esmerado"] = {
107718,
},
["Ônix Vermelho Mortal"] = {
107719,
},
["Ônix Vermelho Hábil"] = {
107720,
},
["Ônix Vermelho Tenaz"] = {
107721,
},
["Ônix Vermelho Superior"] = {
107722,
},
["Ônix Vermelho Inscrito"] = {
107723,
},
["Ônix Vermelho Afiado"] = {
107724,
},
["Ônix Vermelho Luzidio"] = {
107725,
},
["Ônix Vermelho Polido"] = {
107726,
},
["Ônix Vermelho Potente"] = {
107727,
},
["Ônix Vermelho Temerário"] = {
107728,
},
["Ônix Vermelho Resoluto"] = {
107729,
},
["Ônix Vermelho Resplandecente"] = {
107730,
},
["Ônix Vermelho Habilidoso"] = {
107731,
},
["Ônix Vermelho Esplêndido"] = {
107732,
},
["Ônix Vermelho Impávido"] = {
107733,
},
["Ônix Vermelho Tênue"] = {
107734,
},
["Ônix Vermelho Maléfico"] = {
107735,
},
["Ônix Vermelho Obstinado"] = {
107736,
},
["Jade Selvagem Energizado"] = {
107737,
},
["Jade Selvagem Vigoroso"] = {
107738,
},
["Jade Selvagem Serrilhado"] = {
107739,
},
["Jade Selvagem Ligeiro"] = {
107740,
},
["Jade Selvagem Pujante"] = {
107742,
},
["Jade Selvagem Radiante"] = {
107743,
},
["Jade Selvagem Régio"] = {
107744,
},
["Jade Selvagem Estilhaçado"] = {
107745,
},
["Jade Selvagem Estável"] = {
107746,
},
["Cerveja Roubada"] = {
107747,
},
["Diamante Primevo Ágil"] = {
107753,
},
["Diamante Primevo Austero"] = {
107754,
},
["Diamante Primevo Flamejante"] = {
107756,
},
["Diamante Primevo Destrutivo"] = {
107757,
},
["Diamante Primevo Fulgente"] = {
107758,
},
["Diamante Primevo Incandescente"] = {
107759,
},
["Diamante Primevo Enigmático"] = {
107760,
},
["Desvio"] = {
107761,
},
["Diamante Primevo Eterno"] = {
107762,
},
["Diamante Primevo Lépido"] = {
107763,
},
["Diamante Primevo Melancólico"] = {
107764,
},
["Diamante Primevo Impassivo"] = {
107765,
},
["Diamante Primevo Poderoso"] = {
107766,
},
["Diamante Primevo Reverberante"] = {
107767,
},
["Diamante Primevo Revitalizante"] = {
107768,
},
["Ashyo's Vision: Summon Ashyo Actor (Vision)"] = {
107771,
},
["Morte Instantânea da Harmonia Telúrica"] = {
107772,
107773,
},
["Lançar Fogos de Artifício"] = {
107781,
107782,
107790,
111312,
130734,
336211,
},
["Summon Ox, Cursed Pools -> Farmlands"] = {
107783,
111798,
},
["Summon Ox Cart, Cursed Pools -> Farmlands"] = {
107784,
},
["Item - Dragon Soul - Efeito Secundário - Agi Melee 1H Axe"] = {
107786,
},
["Inundação"] = {
107791,
107792,
107796,
107797,
393115,
1293792,
1294778,
1294880,
1294921,
},
["Ignição do Motor"] = {
107799,
1312420,
},
["Retardando as Areias"] = {
107804,
109842,
109844,
},
["Item - Dragon Soul - Proc - Int Versatile Staff"] = {
107805,
},
["Item - Dragon Soul - Efeito Secundário - Str Melee 2H Sword"] = {
107810,
},
["Evocar Serpente Brincalhona Lazúli"] = {
107811,
},
["Evocar Tentáculo dos Antigos"] = {
107818,
109838,
109840,
},
["Falando em Raiva"] = {
107821,
109856,
109858,
},
["Item - Dragon Soul - Efeito Secundário - Agi Ranged Gun"] = {
107822,
},
["Item - Dragon Soul - Proc - Agi Melee Polearm"] = {
107824,
},
["Ninguém Passará!"] = {
107825,
},
["A visão de Ashyo: Forçar Lançamento - Evocar Agente Yue"] = {
107826,
},
["Impacto da Corrupção"] = {
107831,
109851,
109854,
},
["Item - Dragon Soul - Efeito Secundário - Int Hit Dagger"] = {
107832,
},
["See Quest Invis 3 (Demon Creator)"] = {
107834,
},
["Item - Dragon Soul - Efeito Secundário - Int Spirit Mace 1H"] = {
107836,
},
["Ashyo Ajoelhando-se"] = {
107838,
},
["Ver Ashyo Sentado"] = {
107839,
},
["Draco Fulgurante"] = {
107842,
},
["Chat Emote Aura"] = {
107843,
},
["Precursor do Crepúsculo"] = {
107844,
},
["Aia da Mãe da Vida"] = {
107845,
},
["Dreno de Energia de Soldado Terrano"] = {
107849,
},
["Rabugento"] = {
107863,
186299,
},
["Aniquilação Arcana"] = {
107865,
107867,
234728,
242386,
242394,
245263,
245265,
272927,
272929,
272930,
272931,
},
["Raiva Crepuscular"] = {
107872,
},
["Lançador Disciplinado"] = {
107877,
},
["Mana Infinito"] = {
107880,
245264,
},
["Atualizado"] = {
107882,
176097,
},
["Item - Dragon Soul - Proc - Str Tank Sword"] = {
107895,
},
["Alvo de Enfrentar Maior Ameaça"] = {
107897,
},
["Proteção Demoníaca"] = {
107900,
245268,
},
["Sombra"] = {
107905,
162670,
199703,
220066,
222875,
226634,
246105,
431476,
432609,
452976,
466807,
},
["Glifo de Sombra"] = {
107906,
107907,
},
["Evocar Traças"] = {
107909,
},
["Launch Starting Quest, Monk"] = {
107915,
},
["Launch Starting Quest, Mage"] = {
107916,
},
["Launch Starting Quest, Hunter"] = {
107917,
},
["Crescimento Miraculoso de Pan"] = {
107918,
},
["Launch Starting Quest, Priest"] = {
107919,
},
["Launch Starting Quest, Rogue"] = {
107920,
},
["Launch Starting Quest, Shaman"] = {
107921,
},
["Launch Starting Quest, Warrior"] = {
107922,
},
["Semear Grãos"] = {
107931,
107933,
},
["Teleportar Jogadores – Entrada do Pátio"] = {
107934,
},
["Chute nas Costas"] = {
107936,
331747,
331748,
331749,
},
["Repulsão com Chute nas Costas"] = {
107937,
},
["Surra de Cauda"] = {
107938,
265908,
265909,
265910,
415062,
415066,
469090,
469093,
469167,
469168,
469173,
469174,
},
["Bafo de Cenoura"] = {
107943,
107944,
112944,
112945,
},
["Ágil"] = {
107947,
109714,
109715,
126554,
},
["Poder Extremo"] = {
107948,
109791,
109792,
113309,
},
["Força Titânica"] = {
107949,
107966,
109746,
109747,
109748,
109750,
124976,
},
["Conversa com Li Li"] = {
107950,
},
["Esquivo"] = {
107951,
109778,
109779,
115997,
183748,
373810,
373814,
},
["A resolução de Chen: Evocar Chen"] = {
107954,
},
["A resolução de Chen: Evocar Li Li A"] = {
107955,
},
["The Golden Dream: Initialize"] = {
107957,
},
["The Golden Dream: Play Scene"] = {
107958,
},
["Evocar Rompe-cerco"] = {
107959,
},
["Transe de Combate"] = {
107960,
109717,
109719,
},
["Item - Dragon Soul Stacking Agility Trinket"] = {
107961,
109718,
109720,
},
["Item - Dragon Soul Stacking Healer Trinket"] = {
107963,
109812,
109814,
},
["The Golden Dream: Outro Transition"] = {
107964,
},
["Item - Dragon Soul Stacking Strength Trinket"] = {
107967,
109749,
109751,
},
["Evasão Anormal"] = {
107968,
109780,
109782,
},
["Item - Dragon Soul Stacking Dodge Trinket"] = {
107969,
109781,
109783,
},
["Mente Combativa"] = {
107970,
109793,
109795,
},
["Item - Dragon Soul Stacking Caster Trinket"] = {
107971,
109794,
109796,
},
["The Golden Dream: Teleport"] = {
107972,
},
["Explosão da Alma Dragônica"] = {
107973,
},
["Trevas Profundas"] = {
107974,
139010,
245386,
},
["Teleportar Jogadores – Mirante de Azshara"] = {
107979,
},
["Cevada Maltada das Cavernas"] = {
107990,
130787,
},
["Visual de Emergir Membro"] = {
107991,
},
["Visual de Evocar Rompe-cerco"] = {
107996,
},
["Redemoinho Voraz"] = {
107997,
107998,
109752,
109753,
109754,
109755,
},
["Bem na Hora"] = {
108000,
108002,
109822,
109823,
109825,
109826,
},
["Evocar Rompe-cerco Periódico"] = {
108009,
},
["Balaço Pesado"] = {
108010,
},
["Fúria da Fera"] = {
108011,
109861,
109864,
},
["Evocar Rompe-cerco Periódico Cosmético"] = {
108012,
110160,
},
["Evocar Rompe-cerco Cosmético"] = {
108013,
110161,
},
["Furor Bestial"] = {
108016,
109860,
109863,
},
["East Temple Arrival: Teleport Player"] = {
108018,
},
["Detonar Cosmético"] = {
108024,
108054,
108062,
},
["Baluarte dos Dragões"] = {
108035,
},
["Arpão"] = {
108038,
125245,
147613,
147625,
186260,
190925,
190927,
209035,
212331,
212353,
232977,
232978,
232979,
235913,
271282,
271625,
288386,
288387,
324485,
324488,
324493,
348486,
361142,
374876,
377081,
386460,
468630,
468631,
468632,
468635,
1243587,
1243599,
1243603,
1243638,
1243644,
1243646,
1243711,
1263682,
1266476,
1266483,
1271760,
1271765,
1271775,
},
["Rugido Perturbador"] = {
108044,
160838,
160845,
160847,
160848,
160850,
},
["Queda Lenta B"] = {
108052,
},
["Remover Arma"] = {
108055,
108056,
108057,
108058,
108059,
108060,
108061,
},
["A resolução de Chen: Evocar Li Li B"] = {
108070,
},
["A resolução de Chen: Evocar Caneca de Barro"] = {
108071,
},
["Transformação em Fei"] = {
108074,
},
["Boss Emote - Jade Serpent 01"] = {
108083,
},
["Boss Emote - Jade Serpent 02"] = {
108084,
},
["Boss Emote - Jade Serpent 03"] = {
108085,
},
["Boss Emote - Jade Serpent 04"] = {
108086,
},
["Boss Emote - Jade Serpent 05"] = {
108087,
},
["Boss Emote - Jade Serpent 06"] = {
108088,
},
["Raio do Portal do Crepúsculo"] = {
108096,
},
["Summon Rope Climber"] = {
108097,
},
["Summon Rope Rappel"] = {
108098,
},
["Boss Emote - Jade Serpent 07"] = {
108100,
},
["Force Cast Rope Channel"] = {
108104,
},
["Regar Espinafre Verde Reluzente"] = {
108106,
},
["Regar Cenouras Gigantes"] = {
108108,
},
["Regar Repolhos"] = {
108109,
},
["Regar Beterrabas"] = {
108110,
},
["Regar Melões Enormes"] = {
108111,
},
["Regar Alho Elefante"] = {
108112,
},
["Regar Alface Folha Vermelha"] = {
108114,
},
["Encantar Arma - Ninja (Versão de Teste)"] = {
108115,
},
["Regador"] = {
108123,
159431,
282241,
282420,
282423,
291403,
291405,
347910,
1303847,
},
["Aura de Cura da Decomposição Vil"] = {
108124,
},
["Language Pandaren Neutral"] = {
108127,
},
["Surto Vil"] = {
108128,
184740,
184835,
186407,
211081,
241339,
242496,
},
["Regar Plantas"] = {
108129,
},
["Language Pandaren Alliance"] = {
108130,
},
["Language Pandaren Horde"] = {
108131,
},
["Explosão Maciça"] = {
108132,
142438,
163008,
265920,
},
["Fire Crash Cover"] = {
108149,
},
["Fire Crash Invis"] = {
108150,
},
["Fire Crash Kick"] = {
108152,
},
["Cancel Fire Crash Phase Shift"] = {
108153,
},
["Cosmetic - Stand, 40%"] = {
108155,
},
["Tapa Feio"] = {
108156,
},
["Coletar Erva"] = {
108157,
},
["Guerra das Ervas: Evocar Erva Suja 1"] = {
108158,
},
["Proteção do Tempo"] = {
108160,
},
["Proteção da Terra"] = {
108161,
},
["Proteção da Magia"] = {
108162,
},
["Proteção da Vida"] = {
108163,
},
["Proteção dos Sonhos"] = {
108164,
},
["Cura do Espírito"] = {
108171,
},
["Salva Crepuscular"] = {
108172,
236442,
236516,
},
["Recomposição da Natureza"] = {
108174,
},
["Se anima, Uwe-Mo: Empurrão"] = {
108175,
},
["Guerra das Ervas: Evocar Erva Suja 2"] = {
108176,
},
["Guerra das Ervas: Evocar Erva Suja 3"] = {
108177,
},
["Se anima, Uwe-Mo: Ativador de Rolamento"] = {
108178,
},
["Guerra das Ervas: Evocar Erva Suja 4"] = {
108179,
},
["Submissão Crepuscular"] = {
108183,
},
["Guerra das Ervas: Evocar Erva Feia 1"] = {
108184,
},
["Guerra das Ervas: Evocar Erva Feia 2"] = {
108185,
},
["Guerra das Ervas: Evocar Erva Feia 3"] = {
108186,
},
["Guerra das Ervas: Evocar Erva Feia 4"] = {
108187,
},
["Guerra das Ervas: Evocar Erva Fina 1"] = {
108188,
108205,
},
["Guerra das Ervas: Evocar Erva Fina 2"] = {
108189,
},
["Guerra das Ervas: Evocar Erva Fina 3"] = {
108191,
},
["Guerra das Ervas: Evocar Erva Fina 4"] = {
108192,
},
["Sifão da Morte"] = {
108196,
116783,
},
["Pisar na Erva"] = {
108197,
},
["Garra de Sanguinávido"] = {
108199,
114869,
146599,
374050,
397268,
397269,
397270,
},
["Solo Profanado"] = {
108201,
115018,
118009,
201066,
201076,
223122,
345009,
365909,
},
["Teleportar Indivíduo – Para a Base do Repouso das Serpes"] = {
108202,
},
["Visual de Teleporte – Ativo"] = {
108203,
},
["Força da Língua"] = {
108206,
},
["Anim Replacement - Walk to Whirlwind"] = {
108207,
},
["Concentração Sombria"] = {
108209,
112942,
187665,
},
["Golpe no Nervo"] = {
108210,
112947,
},
["Truques Sujos"] = {
108216,
198652,
198653,
},
["Guerra das Ervas"] = {
108219,
114494,
},
["Visual de Teleporte – Desativado"] = {
108227,
},
["Bomba de Gás Erva-já-era"] = {
108229,
108237,
},
["Evocar Checagem da Cara"] = {
108231,
},
["Céu do Sha"] = {
108232,
124350,
124355,
135689,
},
["Conversar com Panda Triste"] = {
108234,
},
["Ride Demon Creator - Seat 2"] = {
108236,
},
["Carregar Alma Dragônica"] = {
108242,
108243,
108471,
108472,
108473,
108833,
108836,
108837,
108838,
},
["Guerra das Ervas: Evocar Bomba de Gás"] = {
108244,
},
["Chute Giratório"] = {
108262,
128436,
255288,
1238360,
},
["Teleportar Indivíduo – Para Belonave"] = {
108263,
},
["Alegria do Minerador de Dados"] = {
108267,
},
["Totem de Baluarte Pétreo"] = {
108270,
},
["Totem Andavento"] = {
108273,
114896,
},
["Evocar Fantasma do Sha"] = {
108277,
},
["Totem de Maré Curativa"] = {
108280,
127945,
143474,
145558,
146722,
146753,
270497,
343205,
},
["Conselho dos Ancestrais"] = {
108281,
114911,
291508,
305138,
305140,
},
["Eco dos Elementos"] = {
108283,
333919,
},
["Persistência Totêmica"] = {
108284,
},
["Revocação Totêmica"] = {
108285,
383256,
},
["Projeção Totêmica"] = {
108287,
},
["Coração das Selvas"] = {
108291,
108292,
108293,
108294,
1261867,
1261868,
1261870,
1261872,
},
["Instinto Assassino"] = {
108299,
272369,
273887,
372555,
372556,
454625,
1310253,
},
["Fase Normal + Encontro da Masmorra 2"] = {
108338,
},
["Regeneração Sombria"] = {
108359,
},
["Sorvo de Alma"] = {
108366,
108370,
150679,
150709,
150710,
152331,
228254,
228255,
228974,
405908,
1311653,
},
["Aura Guardiã de Mina Garra de Barro"] = {
108399,
},
["O ataque das cenouras assassinas: Evocar Mina"] = {
108404,
},
["Pacto Sombrio"] = {
108416,
151327,
200816,
441741,
441744,
441745,
1297684,
1297686,
},
["Gatilho de Estouro de Lava"] = {
108437,
},
["Flecha de Gelo"] = {
108443,
110695,
126111,
126113,
126114,
126115,
},
["Jogar Cenoura"] = {
108444,
118560,
409408,
429970,
},
["Seda Bruta"] = {
108448,
},
["Teleportar Indivíduo – Para Voragem"] = {
108449,
110658,
},
["Desespero"] = {
108450,
114739,
128168,
128169,
132229,
132367,
144728,
145725,
200642,
202863,
202866,
216020,
223100,
270830,
291910,
297548,
297555,
297556,
304634,
307359,
307375,
357144,
365220,
390147,
390157,
1249034,
1249035,
1265323,
1271469,
1297986,
1297992,
1307009,
1307032,
},
["Jogar Cenoura com Força"] = {
108458,
},
["Visual de Salto Esmagador"] = {
108481,
},
["Agro do Repouso das Serpes"] = {
108488,
},
["Grito de Bronze 1"] = {
108496,
},
["Teleporte para o Encontro PTR"] = {
108498,
108500,
},
["Grimório do Serviço"] = {
108501,
216187,
},
["Grimório de Sacrificar"] = {
108503,
159024,
196099,
196100,
},
["Arroto Sedoso"] = {
108504,
},
["Grito de Bronze 2"] = {
108513,
},
["Grito de Bronze 3"] = {
108514,
},
["Grito de Bronze 4"] = {
108515,
},
["Salto para Dest"] = {
108516,
},
["Lançar Forçado Salto para Dest"] = {
108517,
},
["Alma Dragônica Carregada"] = {
108530,
108531,
},
["Bomba Nuclear de Defesa do Repouso das Serpes"] = {
108536,
},
["Alimentar Larva de Bicho-da-seda"] = {
108554,
},
["Cabeça do Caneca de Barro"] = {
108564,
},
["Canhão de Fogos de Artifício Roubado"] = {
108565,
127932,
},
["Tempo da Cidade do Panda Triste - Leve"] = {
108577,
},
["Montar Draco"] = {
108582,
149852,
149885,
210463,
},
["Forçar Evocador a Guiar Veículo"] = {
108583,
165986,
183066,
183432,
184069,
213505,
240481,
302158,
1226787,
},
["Evocar Draco"] = {
108584,
108650,
108651,
149175,
149176,
262402,
316728,
319269,
},
["Cross Rocks to Pool of Reflection Credit"] = {
108590,
},
["Parasita Corruptor"] = {
108597,
108601,
108649,
},
["Cosmético – Voar"] = {
108599,
},
["Efeito de Rolamento do Panda Triste"] = {
108607,
},
["Visual de Passo Furtivo – Cosmético"] = {
108611,
108614,
},
["Raio de Alma Dragônica Benéfico de Ysera"] = {
108615,
},
["Raio de Alma Dragônica Benéfico de Sori"] = {
108616,
},
["Ox Cart Rope Left"] = {
108627,
108877,
111809,
115269,
120795,
},
["Encolhimento de Veículo"] = {
108628,
108641,
},
["Cosmético – Raio Lunar Roxo"] = {
108642,
},
["Puxar Corda de Paraquedas"] = {
108689,
},
["Ox Cart Rope Right"] = {
108691,
108878,
111810,
115270,
120801,
},
["Fardos de Feno do Carro de Boi"] = {
108692,
},
["See Quest Invis 19"] = {
108694,
124269,
},
["Balance Pole Visual, Short"] = {
108696,
},
["Balance Pole Exit Me Aura"] = {
108697,
},
["Balance Pole Ejection"] = {
108698,
},
["Create Shimmering Lotus"] = {
108700,
},
["Raio de Alma Dragônica Maléfico (Asa da Morte)"] = {
108759,
},
["Halo de Salto"] = {
108764,
108774,
},
["Efeito Cosmético Distorcido pelo Tempo"] = {
108780,
},
["Distorcido pelo Tempo"] = {
108781,
456666,
459064,
459069,
459073,
},
["Summon Stack of Reeds"] = {
108786,
},
["Reação Parasitária"] = {
108787,
},
["Erupção de Sangue Negro"] = {
108794,
108799,
},
["Cabeçada do Jojo, Impacto na Pilha de Juncos"] = {
108798,
},
["Quebrar Barril"] = {
108800,
108803,
108816,
284268,
},
["Escudo de Seda"] = {
108801,
},
["Dummy Nuke Unit String ID"] = {
108802,
},
["Summon Jojo Ironbrow"] = {
108808,
108830,
108845,
108857,
},
["Raio de Alma Dragônica Maléfico (Deus Antigo)"] = {
108809,
},
["Libertar Caça-mariposa"] = {
108811,
},
["Corrupção Instável"] = {
108813,
147183,
147198,
147389,
147391,
429493,
429499,
1302756,
1302757,
1302761,
1314090,
1314091,
1314092,
1314093,
1315798,
},
["Evocar Sedonata Torpe"] = {
108815,
},
["Quebrando o barril"] = {
108817,
},
["Lágrimas de Pandária"] = {
108818,
},
["Embarrilado"] = {
108825,
},
["Explosão do Raio de Alma Dragônica Maléfico (Deus Antigo)"] = {
108826,
},
["Summon Stack of Planks"] = {
108827,
},
["Cabeçada do Jojo, Impacto na Pilha de Tábuas"] = {
108831,
},
["Banquisas"] = {
108839,
1246982,
1246984,
},
["Efeito de Imagem de Tyrygosa"] = {
108841,
},
["Cabeçada do Jojo, Impacto na Pilha de Blocos"] = {
108846,
},
["Summon Stack of Blocks"] = {
108847,
},
["Sono (Hozen)"] = {
108848,
},
["Táxi – Degraus do Destino até Thrallmar"] = {
108849,
},
["Golpe de Asa da Morte"] = {
108850,
},
["Summon Tiger Stand"] = {
108858,
},
["Arremessar Mantra"] = {
108863,
},
["Evocar Mantra"] = {
108865,
},
["Chute Trovoada"] = {
108866,
387748,
},
["Intro Tyrygosa"] = {
108867,
},
["Lago das Rãs"] = {
108870,
},
["Evocar Chen Malte do Trovão"] = {
108871,
109483,
109507,
122969,
122974,
123010,
123066,
},
["Evocar Li Li"] = {
108872,
109484,
109508,
110414,
1257557,
1259854,
1285458,
1285943,
1286038,
},
["Evocar Caneca de Barro"] = {
108873,
109485,
109509,
110431,
111635,
111707,
111708,
111710,
111711,
115466,
},
["Ox Cart Invisibility"] = {
108887,
},
["Cancel Ox Cart Invisibility"] = {
108888,
},
["Evocar Ashyo, o Esperto"] = {
108889,
},
["Evocar Kang Cajado Espinhoso"] = {
108890,
111678,
111681,
},
["Evocar Ken-Ken"] = {
108891,
},
["Evocar Lin Pata Tenra"] = {
108892,
},
["Escolha de Facção"] = {
108897,
},
["Heal Shen-zin Su Credit"] = {
108898,
},
["Cajado do Mestre Shang Xi"] = {
108900,
126160,
126161,
},
["Ressoar Final"] = {
108905,
108913,
},
["Generic Guardian Aura"] = {
108907,
132021,
},
["Entrar no Vale-tudo"] = {
108919,
113212,
113213,
113216,
113219,
113224,
113227,
113228,
},
["Sair do Vale-tudo"] = {
108923,
113246,
213414,
},
["Evocar Imagem de Tyrygosa"] = {
108924,
},
["Gatilho de Teleportador"] = {
108925,
},
["Blackout into Healed Phase"] = {
108926,
},
["Blackout into Healed Phase Timer Aura"] = {
108927,
},
["Teleporte Arcurion Morto"] = {
108928,
},
["Teleporte Asira Morta"] = {
108929,
},
["Teleporte Benedictus"] = {
108930,
},
["Summon Ox, Skyfire Crash > Temple"] = {
108932,
},
["Summon Ox Cart, Skyfire Crash > Temple"] = {
108933,
},
["Falcão Mergulhando para Terra"] = {
108935,
108955,
108971,
},
["Voadora Sombria"] = {
108936,
108943,
108944,
},
["Bebê Elefante Toma um Banho"] = {
108937,
108938,
},
["Vale-tudo de Negraluna"] = {
108941,
},
["Baluarte Angelical"] = {
108945,
114214,
114216,
},
["Pés de Fúria"] = {
108957,
108958,
},
["Arrombamento e Invasão"] = {
108969,
},
["Evocar Tentáculo Cosmético"] = {
108970,
},
["Nível de Equipamento Modificado (Somente PTR)"] = {
108972,
},
["Alterar o Tempo"] = {
108978,
110909,
127140,
1219545,
},
["Summon Spirit of Air"] = {
108985,
},
["Evocar Fahrad"] = {
108987,
109913,
},
["Evocar Mostrasz"] = {
108988,
},
["Summon Controller Bunny"] = {
108989,
208954,
261576,
},
["Evocar Wrathion"] = {
108990,
109914,
126714,
140019,
141646,
141745,
141809,
141860,
142122,
142276,
142288,
142652,
147214,
307524,
376347,
376351,
},
["Evocar Veículo de Vídeo"] = {
108991,
109916,
110990,
},
["Evocar Dublê de Jogador"] = {
108993,
109915,
},
["Ver Fahrad na Varanda"] = {
109004,
},
["Reiniciar Sem-rosto"] = {
109016,
},
["Evocar Kohcrom"] = {
109017,
},
["Ver Fahrad na Sala de Mapas"] = {
109018,
},
["Barragem de Seda"] = {
109019,
},
["Ver Wrathion na Sala de Mapas"] = {
109020,
},
["Destruir Toda a Vida"] = {
109048,
},
["Chuva de Mulboresa"] = {
109058,
},
["Saudação de Pandarena \"Eu sou menina\""] = {
109060,
},
["Summon Lightning"] = {
109062,
},
["Ocultar Wrathion Temporariamente"] = {
109065,
},
["Dragonete Pandaren"] = {
109078,
131411,
},
["Toma isso!"] = {
109081,
},
["Sangue Coagulante"] = {
109082,
109087,
109089,
109091,
109102,
},
["Boxe de Bêbado"] = {
109084,
},
["Mira da Ruína do Lorde Bombington"] = {
109085,
109086,
127115,
},
["Bico Perfurante"] = {
109088,
117457,
464817,
},
["Fan the Flames: Throw Wood"] = {
109090,
},
["Mira Espelhada"] = {
109092,
109093,
127116,
},
["Barril de Pólvora do Arrombador"] = {
109094,
127124,
},
["Fan the Flames: Blow Air"] = {
109095,
},
["Guardian Killed - Phase Shift/Aura Update/Master Ping"] = {
109096,
},
["Jatos Aquáticos"] = {
109099,
131459,
},
["Disparar TODOS os fogos de artifício!"] = {
109103,
109104,
},
["Fan the Flames: Blow Air Big"] = {
109105,
},
["Fan the Flames: Credit"] = {
109107,
},
["Fan the Flames: Blow Air Bigger"] = {
109109,
},
["Zero Mana + Zero Regeneração + 90 Max"] = {
109121,
},
["Imagens Espelhadas"] = {
109126,
118220,
183731,
183734,
183740,
183780,
183885,
184268,
187043,
187044,
282046,
282047,
282049,
424198,
424208,
1264095,
},
["Kit de Substituição de Animação de Caçadora Distorcida pelo Tempo"] = {
109127,
},
["Tubarão Terrestre G91"] = {
109130,
124199,
127127,
},
["Macaco nas costas!"] = {
109134,
109136,
},
["Keg Carry"] = {
109137,
},
["Drunk Keg Carry"] = {
109138,
109139,
},
["Huo Anim Replacement"] = {
109140,
},
["Virada do Destino"] = {
109142,
123254,
265258,
265259,
390972,
390978,
},
["Trigger Master Shang Xi Final Escort Say"] = {
109143,
},
["Force Trigger Master Shang Xi Final Escort Say"] = {
109144,
},
["Olho de Zazzo"] = {
109156,
109374,
},
["Infiltrando-se em Guilnéas"] = {
109157,
136229,
},
["Ver Zazzo em Guilnéas"] = {
109158,
},
["Drenagem Sombria"] = {
109177,
201904,
202747,
245442,
458853,
1264328,
},
["Despawn Fire Spirit"] = {
109178,
},
["Evocar Espreitador Uivo Sombrio"] = {
109179,
},
["O Sino dos Mil Sussurros"] = {
109181,
},
["Aura de Conquista de Ultraxion"] = {
109188,
},
["Cancelar Aura de Zazzo"] = {
109189,
109386,
},
["Olho de Go'rath"] = {
109190,
},
["Garra de Go'rath"] = {
109191,
},
["Ultraxion HP Nerf"] = {
109192,
},
["Mangual de Go'rath"] = {
109193,
},
["Conquista Falha de Ultraxion"] = {
109194,
},
["Remover Sangue"] = {
109195,
},
["Arremesso de Tentáculo"] = {
109197,
109214,
109233,
109237,
109238,
109240,
109241,
109243,
109258,
},
["Mangual Selvagem"] = {
109199,
162133,
221298,
226935,
271401,
271492,
317499,
},
["O Quanto Antes"] = {
109215,
118922,
441301,
},
["Aura de Tempo para Teleporte de Volta – Vitória"] = {
109235,
109385,
},
["Off Hand Weapon Equipped Credit"] = {
109239,
},
["De Volta ao Canhão!"] = {
109244,
},
["Fogo no Navio"] = {
109245,
},
["Presença da Alma Dragônica"] = {
109247,
},
["Disparo Aprisionador"] = {
109248,
117405,
117526,
117553,
285290,
292451,
},
["Poder dos Aspectos"] = {
109251,
109252,
109253,
109254,
109255,
109256,
109257,
},
["Águia de Ferro"] = {
109260,
},
["Arquivístico"] = {
109265,
109266,
109270,
109271,
109273,
109274,
109277,
109278,
109279,
109283,
109284,
109285,
109287,
109288,
109289,
109291,
109292,
109293,
},
["Se anima, Uwe-Mo: Evocar Veículo de Uwe-Mo"] = {
109267,
},
["Summon Completion Event Bunny"] = {
109275,
109309,
109658,
109676,
},
["Cheer Up, Yi-Mo: Guardian Aura"] = {
109280,
},
["Cancelador da Aura de Ultraxion"] = {
109281,
},
["Aperto Congelado"] = {
109295,
109296,
109305,
109307,
109317,
109318,
336445,
336469,
},
["Transformar: Alurmi"] = {
109297,
},
["Fuga por Pouco"] = {
109298,
115928,
128405,
136634,
190062,
190067,
190073,
205551,
205552,
205553,
228722,
229076,
298922,
},
["Impacto de Rolamento do Panda Triste"] = {
109300,
},
["Exaltação"] = {
109304,
128594,
282225,
282227,
284341,
284342,
337790,
373042,
},
["Ver Zazzo em Karazhan"] = {
109320,
},
["Canhão de Água"] = {
109322,
467568,
467570,
1217725,
1217727,
},
["Hora do Crepúsculo: Lançamento"] = {
109323,
},
["Despawn Earth and Water"] = {
109324,
},
["Floco de Gelo"] = {
109325,
},
["Rastreador de Conquista"] = {
109326,
219163,
},
["Fogo do Sha"] = {
109328,
130773,
},
["Barra de Absorver Sangue"] = {
109329,
},
["Se anima, Uwe-Mo: Ping de Conclusão"] = {
109330,
},
["Se anima, Uwe-Mo: Efeito de Conclusão"] = {
109332,
},
["Corrupção Gélida"] = {
109333,
},
["Summon Walking Stick"] = {
109335,
},
["Trigger Walking Stick Blossom"] = {
109336,
},
["Lerdeza de Floco de Gelo"] = {
109337,
110316,
},
["Se anima, Uwe-Mo: Aura de Conclusão"] = {
109338,
},
["Olho do Arcano"] = {
109366,
},
["Evocar Mago Reserva"] = {
109370,
},
["Se anima, Uwe-Mo: Transição de Introdução"] = {
109375,
},
["Infiltração nas Ruínas de Karazhan"] = {
109376,
136230,
},
["Remoção da Alma Dragônica"] = {
109377,
},
["Equipar item aleatório"] = {
109388,
},
["Cosmético de Intro de Ultraxion"] = {
109395,
},
["Cuspe de Gosma"] = {
109396,
},
["Raio Cosmético de Intro de Ultraxion"] = {
109397,
109399,
109402,
109403,
109404,
109407,
109408,
109412,
},
["Portais"] = {
109400,
109401,
},
["Grilhões de Gelo"] = {
109423,
},
["Fora dos Limites!"] = {
109433,
225001,
378838,
378839,
406849,
},
["Desenrolar dos Eventos"] = {
109438,
109439,
109451,
109452,
109453,
109498,
109499,
109500,
109501,
109502,
109503,
109660,
109661,
109662,
109663,
110946,
110952,
},
["Incêndio no Convés"] = {
109445,
110095,
},
["Evocar Serpente de Guerra"] = {
109469,
127885,
},
["Aparecimento de Incêndio no Convés"] = {
109470,
},
["Hagara Alterando Direção"] = {
109474,
},
["Alma Dragônica"] = {
109475,
109707,
109726,
467861,
},
["Caixa-de-céu de Acalmar Voragem"] = {
109480,
},
["Carroça de Cerveja Cheia"] = {
109481,
109493,
109494,
},
["Evocar Carroça de Cerveja"] = {
109486,
109510,
},
["Andar na Carroça de Cerveja"] = {
109495,
},
["Palma Trovejante"] = {
109497,
},
["Fissura da Dúvida"] = {
109504,
},
["Evocar Controlador"] = {
109506,
111185,
111254,
122988,
123272,
135246,
154454,
162109,
163925,
164040,
},
["Evocar Fedegão"] = {
109511,
},
["Batendo à porta B: Phase Aura"] = {
109514,
},
["Diálogo"] = {
109518,
109519,
109520,
109521,
109522,
109523,
109524,
109644,
109645,
109646,
109647,
109648,
109652,
109653,
109675,
110440,
275133,
334620,
},
["Abrir Portal do Olho da Eternidade"] = {
109527,
},
["Bênção do Pelo ao Vento"] = {
109536,
},
["Bênção de Áurea Cevada"] = {
109537,
},
["Bênção do Cajado Espinhoso"] = {
109538,
},
["Pilar de Tempestade"] = {
109541,
109563,
},
["Desaparecimento de Órfão de Mamute"] = {
109555,
},
["Pilares de Tempestade"] = {
109557,
},
["Fúria Jade"] = {
109643,
},
["Jadificação - ReadyBow"] = {
109651,
},
["Som de Motor"] = {
109654,
},
["Ressurreição da Mãe da Vida"] = {
109655,
},
["Despawn Master Shang Xi and Update Auras"] = {
109656,
},
["Vontade do Uivo Sombrio"] = {
109664,
},
["Voltar para o Templo[PH ICON]"] = {
109668,
},
["Machados de Raios de Hagara"] = {
109670,
},
["Machados de Gelo de Hagara"] = {
109671,
},
["Blackout"] = {
109672,
},
["Salto da Aranha"] = {
109677,
},
["Aparição do Crepúsculo"] = {
109684,
109906,
},
["Máscara da Dúvida"] = {
109705,
148365,
},
["Raiva do Uivo Sombrio"] = {
109706,
},
["Ativar Grito de Aspecto"] = {
109708,
109727,
},
["Ligavida"] = {
109756,
},
["Faxina na casa: Defeated Mudmug, Blackout"] = {
109757,
},
["Faxina na casa: Defeated Li Li, Blackout"] = {
109758,
},
["Faxina na casa: Defeated Chen, Blackout"] = {
109759,
},
["Faxina na casa: Enter Dungeon, Blackout"] = {
109760,
},
["Se anima, Uwe-Mo: Evocar Atacante"] = {
109768,
},
["Corrupção do Portal"] = {
109809,
},
["Item - Dragon Soul - Proc - Str Tank Sword LFR"] = {
109829,
},
["Item - Dragon Soul - Proc - Str Tank Sword Heroic"] = {
109832,
},
["Teleportar Indivíduo – Para o Topo do Repouso das Serpes"] = {
109835,
},
["Item - Dragon Soul - Proc - Str Melee 2H Sword LFR"] = {
109839,
},
["Item - Dragon Soul - Proc - Str Melee 2H Sword Heroic"] = {
109841,
},
["Item - Dragon Soul - Proc - Int Versatile Staff LFR"] = {
109843,
},
["Ativar Evento de Táxi Bronze"] = {
109845,
},
["Item - Dragon Soul - Proc - Int Versatile Staff Heroic"] = {
109846,
},
["Item - Dragon Soul - Proc - Int Spirit Mace 1H LFR"] = {
109848,
},
["Item - Dragon Soul - Proc - Int Spirit Mace 1H Heroic"] = {
109850,
},
["Item - Dragon Soul - Proc - Int Hit Dagger LFR"] = {
109853,
},
["Item - Dragon Soul - Proc - Int Hit Dagger Heroic"] = {
109855,
},
["Item - Dragon Soul - Proc - Agi Ranged Gun LFR"] = {
109857,
},
["Item - Dragon Soul - Proc - Agi Ranged Gun Heroic"] = {
109859,
},
["Item - Dragon Soul - Proc - Agi Melee Polearm LFR"] = {
109862,
},
["Item - Dragon Soul - Proc - Agi Melee Polearm Heroic"] = {
109865,
},
["Item - Dragon Soul - Proc - Agi Melee 1H Axe LFR"] = {
109866,
},
["Item - Dragon Soul - Proc - Agi Melee 1H Axe Heroic"] = {
109873,
},
["Sussurro de Zon'ozz: Agro"] = {
109874,
},
["Sussurro de Zon'ozz: Intro"] = {
109875,
},
["Sussurro de Zon'ozz: Morte"] = {
109876,
},
["Sussurro de Zon'ozz: Matar"] = {
109877,
},
["Sussurro de Zon'ozz: Fase"] = {
109878,
},
["Sussurro de Zon'ozz: Sombras"] = {
109879,
},
["Sussurro de Zon'ozz: Vácuo"] = {
109880,
},
["Desmantelar Aprimorado"] = {
109882,
109883,
},
["Arma Infusa em Magia Arcana"] = {
109886,
109887,
},
["Armadura Infusa em Magia Arcana"] = {
109892,
109893,
},
["Sussurro de Yor'sahj: Intro"] = {
109894,
},
["Sussurro de Yor'sahj: Agro"] = {
109895,
},
["Sussurro de Yor'sahj: Morte"] = {
109896,
},
["Sussurro de Yor'sahj: Matar"] = {
109897,
},
["Sussurro de Yor'sahj: Lacaios"] = {
109898,
},
["Sussurro de Yor'sahj: Corrupção"] = {
109899,
},
["Mostrasz Fala Durante o Voo"] = {
109902,
},
["Fuga do Crepúsculo"] = {
109904,
},
["Geração de Ameaça Reduzida"] = {
109905,
},
["Fúria de Wrathion"] = {
109920,
},
["Asas Lendárias"] = {
109921,
},
["Forma Verdadeira de Fahrad"] = {
109922,
},
["Morte de Fahrad"] = {
109923,
},
["Forma Verdadeira de Wrathion"] = {
109924,
},
["Clean up Cutscene and Drop Phase"] = {
109925,
},
["Force Player to Clean Up Cutscene"] = {
109926,
},
["Matador de Passo Furtivo"] = {
109932,
109938,
},
["Aquafogo de Negraluna"] = {
109933,
185562,
},
["Visão de Assassino"] = {
109934,
109935,
},
["Cosmético de Visão de Assassino"] = {
109936,
109937,
},
["Item - Adagas Lendárias da Alma Dragônica"] = {
109939,
109956,
109960,
},
["Destruir Pilar"] = {
109940,
180113,
},
["Sombras do Destruidor"] = {
109941,
},
["PNJ Imune"] = {
109942,
},
["Gosto de Carne"] = {
109943,
},
["Geodo Cristalino"] = {
109946,
151112,
},
["Geodo Revestido de Elemêntio"] = {
109947,
},
["Geodo Perfeito"] = {
109948,
},
["Fúria do Destruidor"] = {
109949,
109950,
},
["Arremesso de Cadáver"] = {
109952,
},
["Revelar as Sombras"] = {
109954,
},
["Couraça Espiritual"] = {
109964,
114908,
},
["Sombras Fulgurantes"] = {
109968,
109969,
109970,
109980,
109981,
109988,
},
["Incendiar Alma Dragônica"] = {
109971,
110065,
},
["Não Entre!"] = {
109972,
109976,
109977,
110966,
134810,
},
["Dispensar Pequeno Ajudante do Inverno"] = {
109978,
},
["Dispensar Ajudante do Papai Inverno"] = {
109979,
},
["Verificação de Anti-Exploração de LDV"] = {
109983,
109984,
},
["Munições Voláteis"] = {
109985,
109986,
},
["Munições do Estábulo"] = {
109987,
},
["Dormindo no Serviço"] = {
109989,
},
["Lançar Missão – O Calculista"] = {
109991,
},
["Véu"] = {
109992,
110002,
130705,
178888,
178892,
},
["Mestre da Luta Livre"] = {
109993,
109996,
120411,
},
["Insígnia de Luta Livre"] = {
109994,
109995,
173455,
},
["Temporário"] = {
109997,
109998,
255596,
},
["Rosário"] = {
109999,
110000,
},
["Eu sou a Unidade de Armazenamento Arcano"] = {
110005,
},
["Defesa de Halthar"] = {
110006,
},
["Finta do Sumo Xamã"] = {
110007,
},
["Chama da Vigia de Zhu"] = {
110027,
},
["Alma dos Aspectos"] = {
110029,
},
["Experimento 12-B"] = {
110039,
},
["Olhos de Elfo Noturno Corrompido"] = {
110048,
},
["Coração dos Aspectos"] = {
110051,
},
["Teleport Self"] = {
110057,
397554,
},
["Gilneas Fail Teleport Cover"] = {
110059,
},
["Incendiar Aspectos da Alma Dragônica"] = {
110067,
},
["Distrair Demônios Estacionário"] = {
110082,
},
["Teleportar Jogadores – Portal do Pátio 1 Consertado"] = {
110083,
},
["Teleportar Jogadores – Portal do Pátio 2 Consertado"] = {
110084,
},
["Teleportar Jogadores – Portal do Pátio 3 Consertado"] = {
110085,
},
["Teleportar Jogadores – Chefe do Pátio Consertado"] = {
110086,
},
["Teleportar Jogadores – Palácio de Azshara Consertado"] = {
110087,
},
["Teleportar Jogadores – Nascente da Eternidade Consertado"] = {
110088,
},
["Teleportar Jogadores – Entrada do Pátio Consertado"] = {
110089,
},
["Teleportar Jogadores – Mirante de Azshara Consertado"] = {
110090,
},
["Dano Periódico de Fogo no Convés"] = {
110092,
},
["Chama Memorial"] = {
110093,
},
["Sombras da Dúvida"] = {
110099,
443436,
443437,
448560,
448561,
},
["Distrair Demônios 2"] = {
110100,
},
["Golfada de Lodo"] = {
110102,
110297,
215667,
},
["Ativar Fora dos Limites!"] = {
110104,
},
["Agarrar Corda"] = {
110108,
},
["Gerar Manifestação do Sha"] = {
110109,
},
["Evocar Kang Cajado espinhoso"] = {
110110,
110111,
},
["Presença de Cajado Espinhoso"] = {
110113,
},
["Mirror Image Aura (With Weapons)"] = {
110115,
},
["Dispensar Kang Cajado Espinhoso"] = {
110116,
},
["Impacto do Sha"] = {
110117,
114999,
117009,
122034,
127337,
134829,
134831,
138681,
},
["Esfola do Sha"] = {
110119,
},
["Nova do Sha"] = {
110120,
129886,
145989,
},
["Projétil de Distrair Demônio"] = {
110121,
},
["Queda"] = {
110122,
140936,
150875,
168467,
226812,
251089,
282245,
283394,
287796,
287797,
307313,
321036,
321090,
324199,
350544,
351341,
351345,
357080,
358299,
400153,
400455,
412452,
428775,
435457,
435513,
435514,
435737,
435742,
435761,
435763,
1284473,
},
["Mostrasz Cai da Escada"] = {
110124,
},
["Determinação Despedaçada"] = {
110125,
307371,
397927,
397928,
},
["Água da Juventude"] = {
110126,
},
["See Wrathion in Combat Ring"] = {
110128,
},
["Viagem no Tempo"] = {
110134,
110135,
110136,
123979,
290245,
290246,
316193,
317785,
317928,
317931,
372329,
387377,
415082,
1213445,
1279798,
1279800,
},
["Uma vida por uma vida"] = {
110145,
110148,
},
["Fogo de Bordo"] = {
110153,
110157,
193356,
219015,
268246,
268260,
278439,
278441,
278443,
279577,
279585,
286409,
286437,
287937,
288067,
288070,
288077,
288078,
288211,
288212,
288214,
288218,
288220,
288223,
290242,
290881,
1239445,
1239486,
1239488,
},
["Jump Charge Dest"] = {
110159,
},
["(DND) Tonk Target Tracker (ENEMY VEHICLE)"] = {
110162,
},
["Possuído pelo Sha"] = {
110164,
},
["Colocar Máscara"] = {
110169,
110697,
115092,
},
["Corda de Seda"] = {
110171,
},
["Evocar Filhote Vermelho"] = {
110172,
110573,
},
["Evocar Filhote Verde"] = {
110174,
110354,
110459,
110572,
127148,
},
["Evocar Filhote Azul"] = {
110175,
110353,
110458,
110571,
127149,
},
["Escorregadia"] = {
110182,
},
["Um barril na cabeça"] = {
110183,
},
["Barril retirado"] = {
110184,
},
["Estourar a bolha minúscula"] = {
110186,
},
["Bolha minúscula"] = {
110187,
},
["Bolhas minúsculas"] = {
110188,
401322,
},
["Escudo Aquoso"] = {
110189,
110190,
110198,
201268,
298826,
},
["Estourar a bolha do Eddy"] = {
110199,
},
["Evocar Possessão de Sha"] = {
110203,
},
["Lesser Sha Spawn Visual"] = {
110204,
},
["Limpeza de Demônio Órfão"] = {
110205,
},
["Lâminas com Peso Extra"] = {
110211,
},
["Mortalha da Consumição"] = {
110214,
110215,
},
["Arremessar Banana"] = {
110216,
110217,
110220,
110221,
263700,
271645,
370998,
370999,
371043,
},
["See Monument in Combat Ring"] = {
110224,
},
["Legendary Replay Phase Aura"] = {
110225,
},
["Ping Roanlark"] = {
110229,
},
["Substituir Ovo de Serpente Vermelha"] = {
110237,
},
["Substituir Ovo de Serpente Verde"] = {
110238,
},
["Substituir Ovo de Serpente Azul"] = {
110239,
},
["Barragem de Bananas"] = {
110240,
114143,
114144,
114145,
427661,
427662,
427663,
427664,
427665,
},
["Substituir Ovo de Serpente"] = {
110242,
},
["Demon Marching Sound, Loop"] = {
110249,
},
["Sha Corrompido"] = {
110253,
},
["Mente Corrupta"] = {
110259,
114799,
},
["Attack Me [Do Not Translate]"] = {
110289,
},
["Palavra do Sha: Dor"] = {
110290,
},
["Palavra do Sha: Corrupção"] = {
110291,
},
["Palavra do Sha: Dúvida"] = {
110294,
},
["Noggenfogger Elixir [PH]"] = {
110298,
},
["Atenuar"] = {
110310,
397766,
},
["Sifão de Vitalidade"] = {
110312,
350339,
},
["Siphon Vitality (DND)"] = {
110315,
},
["Se anima, Uwe-Mo: Ativador de Transição de Saída"] = {
110318,
},
["Palavra do Sha: Sofrimento"] = {
110323,
},
["Desaparecimento Shado-Pan"] = {
110324,
110443,
110451,
110454,
115410,
},
["Palavra do Sha: Agonia"] = {
110326,
},
["Bombas de Fumaça Shado-Pan"] = {
110331,
110347,
110348,
},
["Se anima, Uwe-Mo: Efeito de Transição de Saída"] = {
110333,
},
["Evocar Instrutor Espinho Celeste"] = {
110338,
111047,
},
["Crescer Planta"] = {
110349,
},
["Evocar Ovo Azul"] = {
110350,
},
["Evocar Ovo Verde"] = {
110351,
},
["Evocar Ovo Amarelo"] = {
110352,
},
["Evocar Filhote Amarelo"] = {
110355,
110460,
127147,
},
["Semente Misteriosa (DND)"] = {
110366,
110369,
110370,
110371,
110372,
110373,
},
["Criar Folha de Chá Verde (DND)"] = {
110374,
},
["Criar Papoula-da-chuva (DND)"] = {
110375,
110376,
},
["Explodir Bola"] = {
110377,
},
["Mestre em Arqueologia Zen"] = {
110394,
},
["Evocar Manifestação do Desespero"] = {
110397,
},
["Mestre Ferreiro Zen"] = {
110398,
},
["Mestre Encantador Zen"] = {
110401,
},
["Mestre Engenheiro Zen"] = {
110404,
},
["Mestre Socorrista Zen"] = {
110408,
},
["Mestre Pescador Zen"] = {
110412,
},
["Mestre Herborista Zen"] = {
110415,
},
["Mestre Escriba Zen"] = {
110418,
},
["Mestre Joalheiro Zen"] = {
110421,
},
["Mestre Coureiro Zen"] = {
110424,
},
["Mestre Alfaiate Zen"] = {
110427,
},
["Barrilando pela estrada: Segurando 3 Barris"] = {
110429,
},
["Pass My GUID as Dot Variable"] = {
110432,
},
["Criar Pincel de Gavião"] = {
110434,
},
["Aplicar diretamente na testa: Crédito de Abate da Máscara"] = {
110437,
},
["Aplicar diretamente na testa: Script de Lançamento de Cidadão Curado"] = {
110438,
},
["Sha Corruption Shrink Cloud"] = {
110441,
},
["Bomba de Fumaça Shado-Pan"] = {
110444,
},
["Cosmetic - Loot Sparkles Med-Large (Mod Aura Vision 1)"] = {
110448,
},
["Percatripa Respirando"] = {
110449,
110450,
},
["General Trigger (Override Points) Demon Creator"] = {
110452,
},
["Aplicar diretamente na testa: Repossessão de Cidadão por Sha"] = {
110453,
},
["Alimentar Filhote"] = {
110455,
137528,
264559,
},
["Criar Carne Salcosteira"] = {
110456,
},
["Evocar Filhote"] = {
110457,
110569,
127146,
283159,
},
["Aplicar diretamente na testa: Visual da Máscara"] = {
110461,
},
["Nalice Transform [INTERNAL ONLY]"] = {
110464,
},
["Evocar Alvo de Canhão Chufa"] = {
110465,
},
["Canhão de armadura de Chufa"] = {
110466,
110471,
110475,
},
["Barragem Armadura de Chufa"] = {
110467,
},
["Reduzir Chance de Aparar e Bloquear 100%"] = {
110470,
},
["Desespero de Zhu: Evocar Epítome do Desespero"] = {
110472,
},
["Desespero de Zhu: Transição de Saída 1"] = {
110473,
},
["Desespero de Zhu: Conclusão de Saída 2"] = {
110476,
},
["Summon Bees"] = {
110480,
},
["Salto do Telhado"] = {
110487,
},
["Cosmético de Alma Dragônica (Carregado)"] = {
110489,
},
["Summon Hatchling Vehicle"] = {
110511,
},
["Dust Visual"] = {
110518,
},
["Retorno Corporal"] = {
110536,
110537,
110544,
},
["Desespero de Zhu: Evocar Ken-Ken"] = {
110552,
},
["Evocar Quebra-chão Brojai"] = {
110553,
},
["[DNT] Force Cast Tried to Fly"] = {
110556,
},
["Jogar Bola de Sombro"] = {
110560,
},
["Summon Survive Krasarang Ambush"] = {
110561,
},
["Malabarismo"] = {
110562,
114718,
114743,
114744,
114745,
366308,
366313,
366338,
366679,
366683,
465264,
},
["Saída de Matéria Médica"] = {
110563,
},
["Por que tão sério?: Conclusão"] = {
110564,
},
["Alvo de Evocação"] = {
110568,
175957,
465286,
},
["Perdeu a bola!"] = {
110584,
465302,
},
["Área de Sombra"] = {
110603,
110622,
},
["Evocar Alvo Nulo"] = {
110605,
465307,
},
["Evocar Agente de Manifestação do Desespero (Por que tão sério?)"] = {
110606,
},
["Sad Rain Cloud"] = {
110613,
},
["Por que tão sério?: Desvario de Ken"] = {
110616,
},
["Por que tão sério?: Ver Acovardamento de Ken"] = {
110620,
},
["Visão de Sentinela"] = {
110623,
},
["Expressão"] = {
110644,
131797,
154756,
227374,
465298,
},
["Máscara excêntrica de caveira"] = {
110648,
},
["Deathwing Buffeted Animkit"] = {
110649,
},
["Chute Nocaute"] = {
110651,
},
["Malte-fu"] = {
110653,
},
["Desespero de Zhu: Evocar Uwe-Mo"] = {
110654,
},
["Unknown Evil Cosmetic Test"] = {
110656,
},
["Desespero de Zhu: Transição de Introdução"] = {
110657,
},
["Tempo da Cidade do Panda Triste - Médio"] = {
110666,
},
["Tempo da Cidade do Panda Triste - Pesado"] = {
110667,
},
["Ventos de Popa"] = {
110668,
},
["Anel de Nuvens"] = {
110669,
110678,
110679,
},
["Desespero de Zhu: GT para Ken"] = {
110670,
},
["Cloud Ring Visual"] = {
110671,
110672,
110673,
129282,
},
["Cosmetic - Freeze Anim"] = {
110674,
},
["Desespero de Zhu: Abandonar Limpeza"] = {
110676,
},
["Ping Cloud"] = {
110677,
},
["Summon Serpent Vehicle"] = {
110680,
110732,
110847,
110856,
},
["Evocar Serpente Verde"] = {
110682,
110734,
110858,
110949,
110978,
111045,
},
["Cavalgando Serpente"] = {
110699,
},
["Desespero de Zhu: GT para Uwe-Mo"] = {
110703,
},
["Pipas"] = {
110723,
},
["Desespero de Zhu: Crédito de Uwe-Mo Curado"] = {
110729,
},
["Evocar Serpente Azul"] = {
110733,
110857,
110948,
110977,
111044,
},
["Evocar Serpente Vermelha"] = {
110735,
110979,
111043,
},
["Evocar Instrutora Lâmina de Vento"] = {
110736,
110875,
110976,
111042,
},
["Evocar Rel'ara"] = {
110737,
},
["Presença Agourenta"] = {
110740,
209058,
281718,
},
["Estrela Divina"] = {
110744,
110745,
122121,
122128,
383356,
390845,
390981,
},
["Corda-guia"] = {
110749,
110757,
110759,
},
["Evoca Rosarães Guima Jr."] = {
110751,
},
["Evoca Rosarães Guima"] = {
110752,
},
["Forcecast Summon Hemet"] = {
110754,
},
["Reiniciar Maestria Paterna"] = {
110756,
},
["Enchant Weapon - Pandamonium (DNT)"] = {
110764,
},
["Jogar Melancia"] = {
110769,
110973,
118657,
129088,
},
["Melancia na cara!"] = {
110770,
},
["Abóbora na cara!"] = {
110771,
110773,
},
["Jogar Abóbora"] = {
110772,
110774,
},
["Vegetais Mortais"] = {
110775,
111268,
},
["Desespero de Zhu: Forçar Lançamento Evocar Epítome do Desespero"] = {
110776,
},
["Desespero de Zhu: Forçar Lançamento de GT para Uwe-Mo"] = {
110777,
},
["Fracasso"] = {
110779,
219296,
251312,
261380,
417173,
},
["Tiro no Escuro"] = {
110781,
257505,
257506,
},
["Nozdormu Teleport Spell 1"] = {
110793,
},
["Nozdormu Teleport Spell 2"] = {
110794,
},
["Nozdormu Teleport Spell 3"] = {
110795,
},
["Ver Missão Invis 8 (Ken-Ken)"] = {
110796,
},
["Desespero de Zhu: Forçar Lançamento Ver Ken-Ken Recrutador"] = {
110800,
},
["Got Flag 1"] = {
110815,
},
["Got Flag 2"] = {
110816,
},
["Got Flag 3"] = {
110817,
},
["Got Flag 4"] = {
110818,
},
["Got Flag 5"] = {
110819,
},
["Got Flag 6"] = {
110820,
},
["Got Flag 7"] = {
110821,
},
["Got Flag 8"] = {
110822,
},
["Got Flag 9"] = {
110823,
},
["Got Flag 10"] = {
110824,
},
["Floating Combat Text Bug"] = {
110834,
},
["A Besta está Próxima"] = {
110845,
},
["Looping Sit Anim Kit (Special, Non-Meditating)"] = {
110846,
},
["Alma Sobrecarregada"] = {
110852,
111129,
},
["Evocar Serpente Amarela"] = {
110859,
110950,
},
["Summon Rider 1"] = {
110860,
},
["Summon Rider 1 Mount"] = {
110861,
},
["Summon Rider 2 Mount"] = {
110862,
},
["Summon Rider 3 Mount"] = {
110863,
},
["Summon Rider 4 Mount"] = {
110864,
},
["Summon Rider 5 Mount"] = {
110865,
},
["Summon Rider 5"] = {
110866,
},
["Summon Rider 4"] = {
110867,
},
["Summon Rider 3"] = {
110868,
},
["Summon Rider 2"] = {
110869,
},
["Posição"] = {
110876,
370621,
},
["Emote - 'GO'"] = {
110879,
},
["1º Lugar"] = {
110880,
},
["2º Lugar"] = {
110881,
},
["3º Lugar"] = {
110882,
},
["4º Lugar"] = {
110883,
},
["5º Lugar"] = {
110884,
},
["6º Lugar"] = {
110885,
},
["Sair do veículo"] = {
110911,
112953,
213544,
301149,
325934,
332640,
},
["Aura de Incêndio no Leste"] = {
110939,
},
["Summon Eastern Fire Bunny"] = {
110940,
},
["Aura Abrasadora Pequena"] = {
110941,
},
["Alma Atacante"] = {
110945,
},
["Urro Cavernoso"] = {
110947,
},
["Track Master Auras"] = {
110951,
},
["Mãos da Pureza"] = {
110953,
110954,
},
["Golpe Fanático"] = {
110956,
},
["Summon Northern Fire Bunny"] = {
110957,
},
["Aura de Incêndio no Norte"] = {
110958,
},
["Player Farm - Plots 1-4"] = {
110961,
},
["Player Farm - Summon Tilled Soil"] = {
110962,
},
["Player Farm - Summon Untilled Soil"] = {
110964,
},
["Player Farm - Summon Parched Green Cabbage"] = {
110965,
},
["Player Farm - Summon Growing Green Cabbage"] = {
110967,
},
["Player Farm - Summon Ripe Green Cabbage"] = {
110970,
},
["Aura de Incêndio no Sul"] = {
110971,
},
["Summon Southern Fire Bunny"] = {
110972,
},
["Evocar Doza"] = {
110974,
},
["Evocar Dezco"] = {
110984,
},
["Evocar Nala"] = {
110985,
},
["Evocar Leza"] = {
110986,
},
["Evocar Kang"] = {
110987,
},
["Evocar Dublê do Jogador"] = {
110988,
},
["Summon Camera Target"] = {
110989,
111188,
111257,
},
["Evocar Trilha da Guerra"] = {
110999,
},
["Forcecast Summon Warpath"] = {
111000,
111001,
},
["Arar a Terra"] = {
111003,
115344,
},
["Teia de Teiacinza"] = {
111009,
},
["Player Farm - Crop Where Am I?"] = {
111011,
},
["Player Farm - Plot You Are Here"] = {
111016,
},
["Prevenção de Arco Voltaico"] = {
111018,
},
["Player Farm - Summon Plot 1"] = {
111019,
},
["Evocar Voz de Leza"] = {
111020,
},
["Player Farm - Summon Plot 2"] = {
111021,
},
["Player Farm - Plot 1 Bit A Flag"] = {
111022,
},
["Player Farm - Plot 1 Bit B Flag"] = {
111023,
},
["Player Farm - Plot 1 Mod Bit A Flag"] = {
111025,
},
["Player Farm - Plot 1 Mod Bit B Flag"] = {
111026,
},
["Player Farm - Plot 1 Bit A Clear"] = {
111027,
},
["Player Farm - Plot 1 Bit B Clear"] = {
111028,
},
["Player Farm - Plot 1 Mod Bit A Clear"] = {
111029,
},
["Player Farm - Plot 1 Mod Bit B Clear"] = {
111030,
},
["Player Farm - Tilled"] = {
111034,
},
["Player Farm - Creator Check Heartbeat"] = {
111035,
},
["Evocar Anciã Anli"] = {
111048,
},
["Evocar Jenova"] = {
111049,
},
["Chuva de Flores de Cerejeira"] = {
111083,
},
["Player Farm - Plot 2 Bit A Flag"] = {
111084,
},
["Player Farm - Plot 2 Bit A Clear"] = {
111085,
},
["Player Farm - Plot 2 Bit B Clear"] = {
111086,
},
["Player Farm - Plot 2 Bit B Flag"] = {
111087,
},
["Player Farm - Plot 2 Mod Bit A Flag"] = {
111088,
},
["Player Farm - Plot 2 Mod Bit A Clear"] = {
111089,
},
["Player Farm - Plot 2 Mod Bit B Clear"] = {
111090,
},
["Player Farm - Plot 2 Mod Bit B Flag"] = {
111091,
},
["Evocar Flores"] = {
111092,
},
["Plantar Repolho Verde"] = {
111102,
},
["Player Farm - Green Cabbage Planted"] = {
111105,
},
["Summon Ashweb Hatchlings"] = {
111106,
},
["Julgar"] = {
111107,
},
["Regador Enferrujado"] = {
111108,
251780,
274501,
},
["Tratado"] = {
111109,
258742,
},
["Player Farm - Plot 1 Daily Bit Flag"] = {
111114,
},
["Player Farm - Plot 1 Daily Bit Clear"] = {
111115,
},
["Player Farm - Plot 2 Daily Bit Flag"] = {
111116,
},
["Player Farm - Plot 2 Daily Bit Clear"] = {
111117,
},
["Colher Repolho Verde"] = {
111123,
},
["Player Farm - Harvested"] = {
111126,
},
["Front Bebê"] = {
111135,
},
["Muffin Cosmetic"] = {
111148,
},
["Evocar Jogador 1"] = {
111175,
111244,
},
["Evocar Jogador 2"] = {
111176,
111245,
},
["Evocar Jogador 3"] = {
111177,
111246,
},
["Evocar Jogador 4"] = {
111178,
111247,
},
["Evocar Jogador 5"] = {
111179,
111248,
},
["Evocar Mestre 1"] = {
111180,
111249,
},
["Evocar Mestre 2"] = {
111181,
111250,
},
["Evocar Mestre 3"] = {
111182,
111251,
},
["Evocar Mestre 4"] = {
111183,
111252,
},
["Evocar Mestre 5"] = {
111184,
111253,
},
["Summon Camera Vehicle"] = {
111186,
111255,
},
["Portal para o Monte Kun-Lai"] = {
111194,
},
["Libertar Prisioneiro"] = {
111206,
166213,
166214,
167022,
167023,
170007,
170019,
170021,
170022,
170023,
172630,
172710,
172711,
172712,
172713,
197448,
197449,
211429,
236504,
240591,
241438,
312101,
},
["Aperto Gélido"] = {
111209,
111239,
111856,
114886,
278542,
279684,
279685,
},
["Aparência de Serpente Marinha de Anduin"] = {
111214,
},
["Espadas da Luz"] = {
111215,
111216,
111394,
112955,
},
["Alcance do Dragão"] = {
111217,
},
["Evocar Melancia 1"] = {
111225,
},
["Evocar Melancia 2"] = {
111226,
},
["Evocar Melancia 3"] = {
111227,
},
["Muralha de Gelo"] = {
111231,
122443,
122449,
122450,
122451,
122482,
134587,
145314,
205161,
250732,
265041,
290445,
290446,
302457,
352278,
353703,
354036,
355623,
397239,
397240,
397241,
},
["Altar dos Duendes"] = {
111235,
},
["Foo Dog State"] = {
111241,
},
["Reviver o Guardião"] = {
111242,
},
["Phylactery Filled"] = {
111256,
},
["Dispositivo Explosivo"] = {
111260,
},
["Evocar Explosivos"] = {
111261,
},
["Atirar Ovo"] = {
111262,
111273,
141952,
466593,
1266874,
1284661,
},
["Comer Ovo Pequeno"] = {
111265,
},
["Comer Ovo Médio"] = {
111267,
},
["Socar Ovo Grande"] = {
111269,
},
["Abóbora Mortal"] = {
111270,
111272,
},
["Arcane Blast"] = {
111271,
242957,
},
["Punch Trigger"] = {
111274,
},
["Venda"] = {
111276,
142221,
204813,
},
["Melancia Mortal"] = {
111278,
},
["Evocar Ovo"] = {
111279,
161003,
242378,
242384,
},
["Evocar Pássaro"] = {
111280,
},
["Mestre do Ataque"] = {
111302,
},
["Segurar Ovo Pequeno"] = {
111313,
},
["Impacto de Chama Memorial"] = {
111314,
},
["Segurar Ovo Médio"] = {
111317,
},
["Armadura Pesada"] = {
111323,
113959,
235614,
},
["Barreira de Escudos"] = {
111324,
},
["Investida do Cachorro PH"] = {
111335,
},
["Atrair Sha"] = {
111393,
111395,
111431,
},
["Bônus de Corrida de Rolamento"] = {
111396,
},
["Entregar Vida"] = {
111398,
},
["Impulso Ardente"] = {
111400,
137205,
175370,
176092,
176106,
176115,
176117,
178204,
201270,
201276,
201286,
202541,
202542,
202543,
202544,
202545,
456728,
456729,
456730,
},
["Acalmando"] = {
111406,
160430,
248951,
262239,
268299,
280299,
281874,
},
["Determinação Inabalável"] = {
111418,
182234,
182496,
182497,
182531,
216693,
216699,
216700,
216701,
216702,
216703,
216704,
216705,
216706,
216707,
217042,
335629,
335635,
384073,
384074,
},
["Fill Phylactery"] = {
111441,
},
["Bônus de Velocidade"] = {
111445,
277757,
},
["Reviver Enviado de Arado de Pedra"] = {
111446,
},
["Evocar Yoon"] = {
111466,
111536,
114602,
},
["Degraus de Gelo"] = {
111524,
},
["Summon Western Fire Bunny"] = {
111525,
},
["Aura de Incêndio no Oeste"] = {
111526,
},
["Smoke From Fire Wide"] = {
111534,
},
["Evocar Mung-Mung"] = {
111537,
114605,
131310,
},
["Evocar Fung"] = {
111538,
114604,
131321,
},
["Evocar Garra de Barro"] = {
111539,
114603,
},
["Colher Reluzídeo da Clareira"] = {
111543,
},
["Cancel Intro Aura"] = {
111545,
},
["Tomo de Fogo"] = {
111574,
},
["Cachorro Faminto"] = {
111578,
111581,
111582,
111589,
111598,
},
["Explosão de Sha"] = {
111579,
111812,
114340,
129696,
135902,
},
["Expurgo Abrasador"] = {
111580,
},
["Sha Queimando"] = {
111588,
},
["Estilhaçar Prisão"] = {
111595,
334389,
},
["Ira do Gelo"] = {
111610,
111616,
},
["Loot Pomfruit Ping"] = {
111625,
},
["Force Pomfruit"] = {
111626,
},
["Tinta"] = {
111627,
185163,
195107,
314789,
314790,
},
["Arrebentar Alma"] = {
111631,
114658,
321038,
},
["Conjurar Portal"] = {
111633,
114567,
400905,
},
["Wrack Soul"] = {
111637,
},
["Mau Cachorro"] = {
111638,
},
["Acorrentado"] = {
111641,
134728,
138549,
145572,
149249,
149250,
151543,
166822,
192195,
192196,
192198,
192200,
192214,
192485,
192486,
201792,
201793,
207879,
207892,
226146,
226172,
226182,
226197,
226199,
229367,
235205,
235207,
235208,
235210,
247913,
253251,
267943,
270388,
271027,
288063,
288064,
296631,
296633,
296947,
299155,
299328,
300162,
300163,
300165,
301788,
324708,
324709,
329895,
333788,
333904,
336590,
340337,
343528,
343546,
343654,
344216,
344945,
346165,
349956,
350701,
351319,
351954,
352180,
354005,
354008,
354009,
354010,
354012,
359100,
359894,
432223,
432231,
432232,
470152,
470153,
1224585,
},
["Alma Fulgurante"] = {
111642,
235365,
389176,
411008,
422067,
423530,
426898,
},
["Tinta dos Sonhos"] = {
111645,
},
["Tinta Luz Estelar"] = {
111646,
},
["Cão Furioso 1"] = {
111647,
},
["Cão Furioso 2"] = {
111648,
},
["Angústia Liberada"] = {
111649,
219785,
352013,
},
["Cão Furioso 3"] = {
111650,
},
["Swirling Pool Aura"] = {
111651,
},
["The Great Water Hunt: Credit"] = {
111654,
},
["Mudmug Gathering Aura"] = {
111655,
},
["Evocar Tanque Sabotado"] = {
111657,
},
["Dog Fixate, Apply"] = {
111658,
},
["Dog Fixate, Clear Last"] = {
111659,
},
["Dog Fixate, Clear All"] = {
111660,
},
["Esmagar!"] = {
111662,
111666,
166031,
299182,
313972,
333679,
333682,
333687,
432474,
432480,
433708,
444349,
1251018,
},
["Pulso do Tanque"] = {
111663,
111664,
},
["Dog Fixate, Clear End"] = {
111665,
},
["Cabeçada Poderosa"] = {
111668,
111671,
118685,
121468,
130772,
264098,
},
["Evocar Livros"] = {
111669,
141345,
141346,
},
["Requisito para Ressurreição"] = {
111672,
},
["Controlar Morto-vivo"] = {
111673,
},
["Reiniciar Cachorro"] = {
111674,
},
["Evocar Sorrateiro Joga-dente"] = {
111675,
},
["The Great Water Hunt: Attack Player"] = {
111676,
},
["Sifonando Glóbulo de Água"] = {
111677,
},
["Evocar Rastejante Mordiscágua"] = {
111679,
},
["Evocar Beliscador da Clareira"] = {
111680,
},
["Vulnerability Visual"] = {
111682,
},
["Fogo Solar Rodopiante"] = {
111683,
111720,
},
["Lilian Recombine Cosmetic"] = {
111687,
},
["Explosão de Glóbulo de Água"] = {
111689,
},
["Ritual de Purificação"] = {
111690,
126848,
207215,
407402,
408146,
408171,
410895,
},
["The Great Water Hunt: Holding 2 Barrels"] = {
111692,
},
["The Great Water Hunt: Holding 3 Barrels"] = {
111693,
},
["The Great Water Hunt: Holding 1 Barrel"] = {
111694,
},
["Boneco Arqueiro"] = {
111697,
111699,
},
["Aparições"] = {
111698,
112060,
},
["Evocar Arauto do Enxame"] = {
111702,
},
["Verificador de Estaca"] = {
111703,
111704,
},
["Sombrio"] = {
111705,
120767,
131234,
244816,
278370,
314787,
316646,
464040,
1215813,
1253899,
1268703,
},
["Spirit-Touched Water Effect"] = {
111709,
},
["Evocar Adicionais"] = {
111714,
111740,
131260,
131261,
144489,
154467,
156694,
160959,
181156,
181301,
182262,
230262,
287161,
287440,
},
["Serviçal Preso"] = {
111715,
231394,
231398,
},
["Arqueiro Mantídeo Engolfador"] = {
111716,
111718,
},
["Pacto Necrótico"] = {
111722,
},
["Explosão de Fogo Solar"] = {
111737,
},
["Ping Haohan"] = {
111741,
},
["Incineração Sombria"] = {
111752,
},
["Encanto do Tececanto."] = {
111760,
},
["Atacar com Arqueiros"] = {
111763,
111767,
},
["Extrair Sha"] = {
111764,
111768,
111806,
111807,
},
["Iniciar missão - A prisão arcana"] = {
111765,
},
["Periodic Trigger P2"] = {
111769,
},
["Cosmetic - Trapped Portal to Darnassus"] = {
111770,
},
["Libertos"] = {
111772,
},
["Estoque Sombrio"] = {
111773,
111775,
276729,
},
["Barragem Espiritual"] = {
111774,
125621,
125622,
134674,
168621,
168622,
168624,
256869,
256873,
256875,
256879,
329754,
},
["Shadow Shiv Vehicle Aura"] = {
111776,
},
["Explosão de Carne"] = {
111778,
111779,
111780,
130618,
130620,
130621,
130622,
144378,
151953,
151954,
151957,
},
["Dar a Entrega"] = {
111784,
},
["Summon Ox Cart, Two Statues -> Village, Uneventful"] = {
111788,
},
["Dar Presente Favorito"] = {
111791,
},
["Dar Comida"] = {
111795,
111799,
111815,
111817,
111819,
111821,
111823,
111825,
111904,
111906,
},
["Dar Presente"] = {
111797,
111802,
111816,
111818,
111822,
111824,
111903,
111905,
1249821,
},
["Lâmina Profana"] = {
111801,
},
["Viagem grátis"] = {
111803,
},
["Evocar Ash"] = {
111808,
},
["Forcecast Summon Ash"] = {
111811,
},
["Evocar Lyalia"] = {
111814,
},
["Exaltado"] = {
111820,
},
["Veneno Antigo"] = {
111826,
},
["Delivery Cart Start Trigger"] = {
111827,
},
["Spirit-Touched Water Effect Trial  01"] = {
111829,
},
["Carta de Negraluna de Névoas"] = {
111830,
},
["Summon Incursion Sentinel"] = {
111831,
111832,
},
["Summon Lyalia"] = {
111833,
},
["Forcecast Summon Incursion Sentinel"] = {
111834,
111835,
},
["Instintos de Matilha"] = {
111837,
111839,
},
["Membro da Matilha"] = {
111838,
},
["Saudável"] = {
111840,
},
["Bebida Revigorante"] = {
111841,
1265140,
1265145,
},
["Comida Revigorante"] = {
111842,
},
["Evocar Vaeldrin"] = {
111843,
112872,
},
["Visão Mental de Vaeldrin"] = {
111844,
},
["Autoempalamento e Desarmamento"] = {
111846,
},
["Recuperar Espada"] = {
111847,
},
["Cancelar Empalar"] = {
111848,
386952,
},
["Transferir Vida"] = {
111849,
112853,
},
["Prisão de Raios"] = {
111850,
117398,
117436,
122874,
244044,
},
["Loot Sparkles (Mod Aura Vision 2)"] = {
111851,
},
["Impacto do Fogo Solar"] = {
111853,
},
["Lâmina Enferrujada"] = {
111855,
222471,
},
["Criação de Carta Negraluna"] = {
111857,
},
["Dead Sleep (Mushan)"] = {
111858,
},
["Grimório: Diabrete"] = {
111859,
},
["Baralho do Tigre"] = {
111860,
},
["Baralho do Boi"] = {
111868,
},
["Baralho da Garça"] = {
111876,
},
["Baralho da Serpente"] = {
111884,
},
["Pandaren Spirit Kill Credit"] = {
111893,
},
["Comida de Cachorro"] = {
111894,
113098,
113099,
},
["Grimório: Emissário do Caos"] = {
111895,
},
["Grimório: Súcubo"] = {
111896,
},
["Grimório: Caçador Vil"] = {
111897,
},
["Grimório: Guarda Vil"] = {
111898,
},
["Gostoso"] = {
111900,
122913,
},
["Provocação Gostosa"] = {
111901,
},
["Leque Inscrito"] = {
111908,
},
["Leque de Jade Inscrito"] = {
111909,
},
["Leque Vermelho Inscrito"] = {
111910,
},
["Relatório de Alynna"] = {
111914,
},
["Fogos de Artifício de Colheita de Romãs"] = {
111915,
},
["Empanturrado"] = {
111916,
139037,
214573,
214574,
424057,
428642,
450047,
450048,
467924,
467925,
1227319,
1227566,
},
["Cajado de Papoula-da-chuva"] = {
111917,
},
["Cajado da Garça Inscrito"] = {
111918,
},
["Cajado da Serpente Inscrito"] = {
111919,
},
["Cajado de Ferro Fantasmagórico"] = {
111920,
},
["Cajado do Tigre Inscrito"] = {
111921,
},
["Barra de Poder da Cerveja Explosiva de Blanche"] = {
112038,
},
["Fogos de Artifício Shado-Pan"] = {
112039,
112875,
},
["Preparar"] = {
112040,
128741,
134374,
267930,
311891,
474005,
1262603,
1279080,
1279082,
},
["Explosão de Fogos de Artifício Shado-Pan"] = {
112041,
},
["Presença Ameaçadora"] = {
112042,
134477,
328203,
328205,
441181,
441201,
},
["Pergaminho Rúnico de Fortitude III"] = {
112045,
},
["Evocar Aniquilador Mogu"] = {
112050,
},
["Forcecast Summon Mogu Reaver"] = {
112051,
},
["Small Aura"] = {
112052,
},
["Medium Aura"] = {
112053,
},
["Large Aura"] = {
112054,
},
["Orbe do Poder"] = {
112055,
116524,
121164,
121175,
121176,
121177,
125344,
125345,
125346,
125347,
127163,
127959,
141681,
362323,
383686,
399311,
422684,
},
["Vítima da prisão arcana"] = {
112056,
},
["Cosmetic Soul Rip (Lilian Voss)"] = {
112057,
112058,
},
["Encantamento Potente de Resiliência - Torso - Somente Teste"] = {
112059,
},
["Shadowpan Scout Found Credit"] = {
112061,
},
["Camo-vértice (rosa-roxo)"] = {
112062,
},
["Evocar Espírito de Lilian Voss"] = {
112063,
},
["Small Zone Rectangle"] = {
112072,
},
["Medium Zone Rectangle"] = {
112073,
},
["Large Zone Rectangle"] = {
112074,
},
["Cachorro Muito Faminto"] = {
112075,
112076,
112077,
112090,
112093,
},
["Cosmetic Soul Rip Beam (Spirit)"] = {
112081,
},
["Shadowpan Scout Speak Ping"] = {
112083,
},
["Atirar Sol"] = {
112085,
},
["Passagem insegura: Crédito de Abate"] = {
112094,
},
["Small Zone Sphere"] = {
112097,
},
["Medium Zone Sphere"] = {
112098,
},
["Large Zone Sphere"] = {
112099,
},
["Habilidade de Glifo"] = {
112104,
},
["Definir Glifo"] = {
112105,
124403,
},
["Glifo de Banquete do Falcão"] = {
112429,
115943,
},
["Glifo de Fúria Ardente"] = {
112430,
115946,
},
["Glifo de Raio Tigre Crepitante"] = {
112462,
},
["Glifo de Honra"] = {
112464,
125732,
},
["Glifo do Chute do Tigre Ascendente"] = {
112466,
125151,
},
["Glifo de Posição de Luta"] = {
112469,
},
["Céus"] = {
112660,
},
["Banquete do Falcão"] = {
112792,
115944,
},
["Máscara Espectral"] = {
112833,
119012,
119030,
119032,
},
["Survival Ring Flame Area"] = {
112834,
},
["Survival Ring Flame Power Bar"] = {
112836,
},
["Sprite Arremessa Estrela"] = {
112837,
},
["Evocar Orbe do Vale do Poder"] = {
112839,
},
["Casulo"] = {
112844,
},
["Colisão de Evocar Casulo"] = {
112845,
},
["Evocar Casulo"] = {
112846,
},
["Liberar Casulo"] = {
112851,
},
["Infusão de Vaeldrin"] = {
112852,
},
["Atingidor por Sha"] = {
112855,
},
["Estrela de Arremesso Envenenada"] = {
112856,
},
["Veneno Agressivo"] = {
112865,
},
["Evocar Senhor do Caos."] = {
112867,
},
["Evocar Shivarra"] = {
112868,
267994,
},
["Evocar Observador"] = {
112869,
168138,
180352,
},
["Evocar Guardião Colérico"] = {
112870,
159005,
202967,
267995,
360609,
},
["Shadowpan Firework Player Trigger"] = {
112876,
},
["Survival Ring Flame Success Credit"] = {
112877,
},
["Nutrimento Primevo"] = {
112879,
140741,
},
["Passagem insegura: Início"] = {
112881,
},
["Passagem insegura: Emboscada 1"] = {
112886,
},
["Nuvem de Fumaça da Armadilha para Hozen"] = {
112895,
},
["Ringue de Batalha"] = {
112897,
292248,
292293,
297014,
442633,
1227534,
1227590,
},
["Battle Ring Attacker Ping"] = {
112898,
292301,
297015,
312205,
420519,
},
["Área do Ringue de Batalha"] = {
112899,
},
["Passagem insegura: Evocar Emboscador A"] = {
112900,
},
["Passagem insegura: Evocar Emboscador B"] = {
112901,
},
["Passagem insegura: Salva de Fluviaço"] = {
112903,
},
["Repulsão do Derrotado"] = {
112905,
292499,
292506,
},
["Forcecast Defeated Knockback"] = {
112906,
},
["On Kill Proc"] = {
112907,
},
["Santuário do Ringue de Batalha"] = {
112909,
292465,
420518,
},
["+10 Pontos de vitória!"] = {
112910,
},
["Salva de Ódio"] = {
112911,
},
["+3 Pontos de Vitória!"] = {
112912,
},
["+4 Pontos de Vitória!"] = {
112913,
},
["+5 Pontos de Vitória!"] = {
112914,
},
["Cancelar Ringue de Batalha"] = {
112915,
},
["Passagem insegura: Visual de Flecha"] = {
112916,
},
["Poça de Sombras"] = {
112918,
112929,
221212,
221213,
249469,
},
["Sem Armadura"] = {
112920,
113969,
113970,
116535,
153464,
},
["Evocar Abissal"] = {
112921,
112922,
140762,
140763,
157214,
157216,
157899,
157904,
159562,
159569,
159603,
159610,
159613,
159617,
159655,
159656,
159657,
159658,
159659,
159660,
159681,
164508,
170046,
},
["Passagem insegura: Evocar Emboscador C"] = {
112923,
},
["Passagem insegura: Evocar Emboscador D"] = {
112924,
},
["Evocar Deimoguarda"] = {
112926,
112927,
157897,
},
["Golpe Decapitante"] = {
112930,
},
["Anel da Malícia"] = {
112932,
112933,
112969,
131521,
131522,
},
["Botar pra Fora"] = {
112954,
},
["Evocar Bafo de Cenoura"] = {
112956,
},
["Passagem insegura: Evocar Refugiados"] = {
112959,
},
["Open Keg Cosmetic"] = {
112960,
},
["Force Cast"] = {
112962,
181020,
181031,
181042,
182608,
182611,
200579,
202369,
202371,
209257,
212215,
},
["Enfunavento"] = {
112992,
112993,
},
["Olho da Legião"] = {
112994,
172119,
172120,
172133,
},
["Pergaminho da Sabedoria"] = {
112996,
},
["Passagem insegura: Visual de Flecha até Cancelamento"] = {
113008,
},
["Relatório de Nala"] = {
113010,
},
["Flechas de Fogo do Inferno"] = {
113017,
},
["Give Dog Food Bucket"] = {
113019,
},
["Toque de Fraqueza"] = {
113022,
},
["Passagem insegura: Evocar Refugiado A"] = {
113026,
},
["Binan Village Intro Event: Summon Kun-Lai Refugee 000"] = {
113027,
},
["Jogar Balde de Comida de Cachorro Suculenta"] = {
113029,
},
["Trigger Nearby Pandaren Spirit"] = {
113031,
},
["Passagem insegura: Evocar Refugiado B"] = {
113032,
},
["Passagem insegura: Evocar Refugiado C"] = {
113033,
},
["Passagem insegura: Evocar Refugiado D"] = {
113034,
},
["Binan Village Intro Event: Summon Yaungol Invader 000"] = {
113035,
},
["Binan Village Intro Event: Kill Refugee 000"] = {
113036,
},
["Binan Village Intro Event: Kill Yaungol Invader 000"] = {
113038,
},
["Binan Village Intro Event: Summon Binan Warrior 000"] = {
113040,
},
["Passagem insegura: Forçar Lançar Emboscada 1"] = {
113042,
},
["Inscrição da Pérola da Serpente Secreta"] = {
113044,
127022,
},
["Inscrição da Asa da Garça Secreta"] = {
113045,
127023,
},
["Inscrição da Garra do Tigre Secreta"] = {
113046,
127021,
},
["Inscrição da Presa do Tigre Secreta"] = {
113047,
127020,
},
["Inscrição do Chifre do Boi Secreta"] = {
113048,
127024,
},
["Passagem insegura: Rolamento de Koro"] = {
113053,
},
["Andando na Névoa"] = {
113066,
},
["Binan Village Intro Event: Summon Kun-Lai Refugee 001"] = {
113070,
},
["Binan Village Intro Event: Summon Yaungol Invader 001"] = {
113071,
},
["Binan Village Intro Event: Summon Binan Warrior 001"] = {
113077,
},
["Binan Village Intro Event: Kill Refugee 001"] = {
113079,
},
["Binan Village Intro Event: Kill Yaungol Invader 001"] = {
113080,
},
["Evocar Rell Ventonegro"] = {
113088,
},
["Force Demon Creator to Script Cast Points 0"] = {
113093,
},
["Aspecto do Caçador de Demônios"] = {
113095,
},
["Unsafe Passage: Cancel Ambusher A Aura"] = {
113096,
},
["Unsafe Passage: Cancel Ambusher B Aura"] = {
113097,
},
["Dogs to Location"] = {
113106,
},
["Cachorro Dormindo"] = {
113114,
},
["D'uuurps Cosmetic"] = {
113118,
},
["Prisão Arcana"] = {
113119,
171366,
171368,
171369,
171370,
174850,
229150,
238318,
238320,
238321,
238322,
238323,
388851,
398947,
1237728,
},
["Draco Vil"] = {
113120,
},
["Ancestral Brewmaster Cosmetic"] = {
113124,
114955,
},
["Criar Cerveja"] = {
113126,
124926,
},
["Passagem insegura: Ajude Koro a subir"] = {
113142,
},
["Ergam-se!"] = {
113143,
113144,
},
["Generic Red Cat's Mark"] = {
113145,
},
["Passagem insegura: GT para Koro"] = {
113146,
},
["Casulo Diminuto"] = {
113149,
113151,
113152,
113823,
113824,
},
["Passagem insegura: Emboscada 2"] = {
113153,
},
["Passagem insegura: Forçar Lançar Emboscada 2"] = {
113154,
},
["Passagem insegura: Evocar Emboscador E"] = {
113155,
},
["Passagem insegura: Evocar Emboscador F"] = {
113156,
},
["Passagem insegura: Efeito de Deslizamento do Tocaieiro"] = {
113157,
},
["Passagem insegura: Ativador de Deslizamento do Tocaieiro"] = {
113158,
},
["Massacre dos Yaungóis"] = {
113161,
},
["Call Out Their Leader: Summon Yaungol War Leader"] = {
113165,
},
["Cancel Generic Quest Invisibility Detection 2"] = {
113166,
},
["Unsafe Passage: Cancel Ambusher E Aura"] = {
113172,
},
["Unsafe Passage: Cancel Ambusher F Aura"] = {
113173,
},
["Alvo Móvel"] = {
113174,
},
["Capacete de Mergulho"] = {
113175,
119689,
203260,
262788,
264846,
276114,
1213473,
},
["Passagem insegura: Abate de Koro"] = {
113189,
},
["Passagem insegura: Evocar Agente de Escolta"] = {
113191,
},
["Cosmetic - Bloodlust (State Only)"] = {
113192,
},
["Serpente das Nuvens de Jade"] = {
113199,
},
["Call Out Their Leader: Area Aura"] = {
113243,
},
["Faction Choice Trigger Spell: Alliance"] = {
113244,
},
["Faction Choice Trigger Spell: Horde"] = {
113245,
},
["Cosmetic - Fire"] = {
113258,
130483,
130492,
150436,
},
["Cosmetic - Smoke"] = {
113259,
185867,
329330,
},
["Generic Dummy Aura"] = {
113262,
114350,
119895,
130282,
131054,
135782,
136526,
143824,
288171,
},
["Indicador de PNJ"] = {
113270,
},
["Dor Explosiva"] = {
113280,
113312,
114882,
},
["Combinando Retalhos"] = {
113282,
},
["Dit-Da-Jow"] = {
113285,
},
["Hit Medicine: Injured Binan Warrior Healing Tracker"] = {
113311,
},
["Intensidade"] = {
113315,
113316,
113394,
246163,
246164,
434254,
1264649,
},
["Procurar Aldeia Barbatana de Pérola"] = {
113343,
},
["Trêbado"] = {
113351,
},
["Rumo à selva: Crédito e Item"] = {
113352,
},
["Fragmento Restaurador"] = {
113354,
},
["Vagem Irritante"] = {
113355,
},
["Lançar Missão - Reagrupar"] = {
113358,
},
["Queimador de Livros"] = {
113364,
113366,
},
["Yak Statuette Cosmetic"] = {
113365,
},
["Permanent Feign Death (Stun) (No Visual)"] = {
113368,
},
["Rumo à selva: Eu sou uma lança"] = {
113371,
},
["Dissipação"] = {
113379,
121094,
183513,
194283,
195543,
195993,
195997,
209360,
214369,
227379,
232896,
233167,
239806,
256361,
265007,
372187,
398121,
417524,
},
["Buscando Inimigos"] = {
113384,
},
["Efeito de Portal: Flor da Manhã"] = {
113391,
},
["Lição Severa"] = {
113395,
113420,
113473,
124003,
315254,
},
["Archery Target Dummy Vehicle Record"] = {
113399,
114877,
},
["Kill Credit - Peiji Alerage"] = {
113431,
},
["Kill Credit - Toya Flamelager"] = {
113432,
},
["Nome da cópia"] = {
113435,
},
["Defesa Heroica"] = {
113436,
125574,
125575,
125576,
},
["Cosmetic - Monk Blackout Kick (State Only)"] = {
113443,
},
["Maculado pela Ira"] = {
113468,
},
["Crescimento de Cogumelo"] = {
113499,
154560,
154561,
174532,
174533,
174534,
178951,
},
["Summon Hozu Warrior"] = {
113502,
},
["Golpe Jade"] = {
113503,
126949,
},
["Espada de Vento"] = {
113504,
},
["Boss Emote - Emperor 1"] = {
113527,
},
["Boss Emote - Emperor 2"] = {
113528,
},
["Boss Emote - Emperor 3"] = {
113529,
},
["Boss Emote - Emperor 4"] = {
113530,
},
["Barril nas Costas"] = {
113532,
},
["Forcecast Player to Summon Flag"] = {
113538,
},
["Estandarte do Lótus Dourado, No Chão"] = {
113540,
},
["Evocar Lo Cevada Flamejante"] = {
113541,
113834,
},
["Estandarte do Lótus Dourado, Levantar"] = {
113543,
},
["Golden Lotus Banner Interact Ping"] = {
113556,
},
["Campo de Refugiados Ato II: Início"] = {
113615,
},
["Queimando Livros"] = {
113616,
113620,
},
["Forçar Lançamento - Campo de Refugiados Ato II: Início"] = {
113617,
},
["Refugee Camp Act II: Ping to Begin"] = {
113619,
},
["Infecção Malyriana"] = {
113624,
},
["Cosmetic - Loot Sparkles (2.00)"] = {
113628,
113994,
115909,
450113,
1304234,
},
["Coletar Poeira"] = {
113635,
113640,
},
["Sopro do Dragão Maior"] = {
113641,
113653,
113657,
114795,
},
["Disparo Atordoante"] = {
113642,
},
["Tece-ossos"] = {
113647,
},
["Deslizante das Copas"] = {
113649,
},
["Controlador do Comandante Caçador"] = {
113670,
113688,
},
["Saco de Grãos"] = {
113671,
130197,
},
["Largar o Saco de Grãos"] = {
113681,
},
["Mente Acelerada"] = {
113682,
},
["Queimadura de Queima-tripa"] = {
113684,
113698,
},
["Phylactery Destroyed"] = {
113685,
},
["Evocar Ossoguarda Trançado"] = {
113686,
113803,
113820,
113821,
},
["Force Cast Free Mothfighter"] = {
113692,
},
["Boss Emote - Meditation Instruction"] = {
113693,
},
["See Quest Invis 4"] = {
113702,
127456,
},
["Salto Fixado"] = {
113708,
124112,
},
["Aprisionado em Seda"] = {
113715,
},
["Evocar Hozen"] = {
113716,
113717,
113718,
},
["Fadas Prestativas"] = {
113720,
114887,
},
["Staggering Shot Dummy"] = {
113725,
},
["Giro Ilusório"] = {
113730,
113737,
113774,
113775,
113808,
114048,
115130,
231622,
},
["O suor sombrio"] = {
113732,
},
["Transição Espiritual"] = {
113735,
184293,
184553,
},
["Punho Pata Branca"] = {
113736,
},
["Atordoamento Pata Branca"] = {
113738,
},
["Force Cast Summon"] = {
113743,
},
["Evocar Ren"] = {
113744,
},
["Force Cast Summon Ren"] = {
113745,
},
["Abandon Aura"] = {
113748,
},
["Canalização do Duende da Floresta"] = {
113749,
},
["Vórtice de Água"] = {
113762,
123807,
},
["Ferrugem"] = {
113763,
113765,
296077,
395755,
432098,
},
["Chute Tempestade de Fogo"] = {
113764,
113766,
},
["Queimar a Corda"] = {
113771,
},
["Baforada de Fumaça"] = {
113777,
234620,
},
["Evocação Energizada"] = {
113782,
303679,
},
["Arremessar Escudo Antimotim"] = {
113783,
},
["Fragmento de Crocolisco"] = {
113790,
},
["Alvo de Arqueiros"] = {
113791,
},
["Transformação em Crocolisco"] = {
113793,
},
["Bênção das Águas"] = {
113797,
276226,
},
["Canalização de Duende d'Água"] = {
113798,
124134,
},
["Revitalizar Natureza"] = {
113804,
113805,
123836,
},
["Tempestade Furiosa"] = {
113806,
122302,
123862,
123863,
215293,
215296,
215314,
358041,
358049,
371331,
371332,
376323,
377322,
378449,
383106,
385569,
388094,
392797,
395962,
405290,
1240856,
1240857,
},
["Teleporte Antiexploração"] = {
113817,
},
["Soco do Falcão"] = {
113826,
401292,
401293,
},
["Evocar Syra Furor Ébrio"] = {
113835,
},
["Summon Actors"] = {
113837,
},
["Force Cast Summon Actors"] = {
113839,
},
["Force Cast Summon Syra Alerage"] = {
113840,
},
["Cosmetic - Ready Thrown (Upper Body) Anim Kit"] = {
113841,
},
["Mácula da Ira"] = {
113843,
},
["Tiro Perfeito"] = {
113845,
},
["Abater os Fracos"] = {
113847,
248645,
248662,
315832,
316037,
316077,
329395,
351686,
453056,
1259886,
},
["Arcane Bomb"] = {
113852,
113854,
123702,
},
["Alma Negra: Instabilidade"] = {
113858,
},
["Alma Negra: Padecimento"] = {
113860,
},
["Carregando Tesouro"] = {
113863,
113874,
113875,
113876,
363697,
387070,
387082,
},
["Brasa de Ritual Kunzen"] = {
113864,
},
["Escudo Ósseo Aprimorado"] = {
113865,
374715,
},
["Estouro de Luz"] = {
113866,
137165,
160066,
194445,
195636,
197716,
219679,
251580,
427601,
427603,
1227876,
},
["Raio de Ritual Kunzen"] = {
113870,
},
["Espírito Rodopiantes"] = {
113871,
113872,
},
["Remover Talento"] = {
113873,
127649,
127650,
},
["Área de Ritual Kunzen"] = {
113877,
},
["Dano de Ritual Kunzen"] = {
113879,
},
["Sha Wall Crawler Despawn Aura"] = {
113887,
},
["Passagem insegura: Visual de Flecha até Cancelamento (NE)"] = {
113888,
},
["Passagem insegura: Visual de Flecha até Cancelamento (TA)"] = {
113889,
},
["Chutar Brasa"] = {
113891,
},
["Taxi: Glassfin Village to Dawnblossom"] = {
113893,
},
["Posicionar Fogos de Artifício"] = {
113897,
},
["0 Carga Verde"] = {
113930,
},
["0 Carga Roxa"] = {
113931,
},
["Preparar Canhão"] = {
113933,
},
["Carrying Treasure Cancel"] = {
113940,
},
["Criar Ensopado"] = {
113950,
},
["Largar Ouro"] = {
113951,
113954,
113956,
},
["Hora da Soneca"] = {
113955,
164495,
},
["Inspirar Defensor da Asa de Garça"] = {
113958,
},
["Templo da Garça - Transformar em Assombração do Desespero"] = {
113960,
},
["Efeito de Lamento de Desespero"] = {
113961,
},
["Espinho de Porco-espinho"] = {
113967,
},
["Jogo de Chá Pandarênico"] = {
113968,
},
["Tabuleiro de Jogo Pandarênico"] = {
113971,
},
["Conjunto de Canecas Gêmeas do Ancião Cervejeiro Quan Tou Meh"] = {
113972,
},
["Bengala do Ancião Cervejeiro Ren Yun"] = {
113973,
},
["Barril Vazio do Ancião Cervejeiro Xin Wo Yin"] = {
113974,
},
["Espelho de Bronze Entalhado"] = {
113975,
},
["Estatueta Funerária de Porcelana Filetada em Ouro"] = {
113976,
},
["Latas de Boticário"] = {
113977,
},
["Pérola de Yu'lon"] = {
113978,
},
["Estandarte de Niuzao"] = {
113979,
},
["Guarda-chuva de Chi-Ji"] = {
113980,
},
["Lança de Xuen"] = {
113981,
},
["Grilhões da Rebelião"] = {
113982,
},
["Pedra Rúnica Rachada"] = {
113983,
},
["Braço de Terracota"] = {
113984,
},
["Chicote de Ossos Petrificados"] = {
113985,
},
["Insígnia do Rei Trovão"] = {
113986,
},
["Éditos do Rei Trovão"] = {
113987,
},
["Amuleto de Ferro"] = {
113988,
},
["Ferro de Marcar do Senhor da Guerra"] = {
113989,
},
["Moeda Mogu"] = {
113990,
},
["Livro-caixa de Monumento Desgastado"] = {
113991,
},
["Estatueta Quílen"] = {
113992,
130486,
},
["Boneco Anatômico"] = {
113993,
130505,
},
["CLICK ME!"] = {
113995,
},
["Lamento de Desespero"] = {
113998,
},
["Espigão Ósseo"] = {
113999,
321654,
321662,
321756,
339642,
339647,
339650,
339652,
1292613,
1292615,
1292616,
1292617,
1305703,
1305704,
1305705,
1305767,
1305768,
1305771,
1311772,
},
["Arremesso Perfurante"] = {
114004,
114017,
114020,
114021,
114086,
114087,
},
["Rugido Profundo"] = {
114006,
218117,
},
["Talhar Armadura"] = {
114011,
},
["Antecipação"] = {
114015,
253728,
342968,
344994,
},
["Investida do Touro"] = {
114016,
114019,
114031,
174460,
178948,
187406,
255654,
255723,
306398,
309655,
309659,
314371,
356457,
356458,
},
["Mortalha da Ocultação"] = {
114018,
115834,
115851,
115855,
262176,
264521,
264599,
264888,
275302,
297000,
297001,
297095,
360316,
471143,
},
["Jogar Estátua"] = {
114022,
},
["Ferida Cruel"] = {
114026,
115774,
140274,
334960,
368651,
},
["Houndmaster Controller Aura"] = {
114027,
},
["Máscara Qu Mo"] = {
114033,
},
["Fadiga do Prisioneiro"] = {
114034,
},
["Houndmaster Controller, Dog Pause"] = {
114036,
},
["Usando a Máscara Qu Mo"] = {
114037,
},
["Exorcizando a Manifestação da Ira"] = {
114040,
},
["Houndmaster Controller, Transition Pause"] = {
114041,
},
["Houndmaster Controller, Death Pause"] = {
114042,
},
["Erva-goma"] = {
114054,
114058,
114060,
120013,
},
["Limpar Espaços Vazios"] = {
114055,
},
["Soulflame Visual"] = {
114057,
},
["Rapidez Maravilhosa"] = {
114061,
114062,
},
["Flag Tracking Quest"] = {
114063,
118463,
267190,
286719,
371096,
423387,
423883,
425628,
425629,
425630,
425631,
428497,
428498,
428499,
428501,
428502,
428503,
428504,
428505,
428506,
428507,
431951,
432951,
447279,
1215022,
1246760,
},
["Clear Tracking Quest"] = {
114064,
129834,
},
["Montar Iaque"] = {
114065,
114793,
122730,
305782,
},
["Lavar Iaque"] = {
114067,
},
["Force Cast Wash Yak"] = {
114068,
},
["Pós-aceleração"] = {
114071,
},
["Cheiro de Pinho Refrescante"] = {
114072,
},
["Bone Cosmetic"] = {
114076,
114077,
},
["DENTES ENORMES E AFIADOS!"] = {
114078,
114080,
114109,
},
["Redemoinho de Ossos"] = {
114079,
},
["Névoa da Restauração"] = {
114083,
294020,
},
["Faixa Cruel"] = {
114085,
},
["Açoite de Vento"] = {
114089,
147051,
},
["Coelho de Negraluna"] = {
114090,
},
["Açoite de Vento com Mão Secundária"] = {
114093,
},
["Summon Yak"] = {
114096,
},
["Alma da Floresta"] = {
114107,
114108,
114113,
158476,
158477,
158478,
168250,
168255,
},
["Summon Hijacked Yak"] = {
114115,
},
["Cosmetic - Rope (Breath -> LeftHand, Demon Creator)"] = {
114116,
},
["Descontrole do Macaco"] = {
114117,
114140,
},
["Quest - Jade Forest (Gauging Our Progress: Shokia Credit)"] = {
114127,
},
["Quest - Jade Forest (Gauging Our Progress: Kiryn Credit)"] = {
114136,
},
["Ataque de Iaque"] = {
114137,
},
["Quest - Jade Forest (Gauging Our Progress: Rivett Credit)"] = {
114138,
},
["Sede de Sangue Fervente"] = {
114141,
114148,
114155,
},
["Erupção da Poça da Ira"] = {
114146,
},
["Investida Poderosa"] = {
114147,
},
["Tapa Tapa"] = {
114149,
},
["Feitiço Abandonar missão"] = {
114151,
},
["Espírito Indestrutível"] = {
114154,
1256763,
1256765,
},
["Evocar Exposição Jumbo"] = {
114156,
},
["Martelo da Luz"] = {
114158,
114918,
114919,
122773,
135517,
158402,
158411,
158412,
215382,
215383,
414966,
},
["Estudando"] = {
114159,
371146,
375086,
375750,
375805,
375806,
375813,
375819,
375827,
375835,
376061,
376067,
376068,
377674,
377675,
377677,
377678,
377682,
377683,
377684,
377685,
377686,
377688,
384364,
384369,
384370,
384371,
384372,
384373,
384375,
384418,
384421,
384422,
384423,
384424,
384426,
384427,
384428,
384891,
385483,
386533,
386534,
386535,
391591,
392779,
392780,
392781,
392782,
392783,
392784,
392785,
392786,
392787,
392788,
392789,
392923,
393123,
393124,
393125,
393126,
393127,
393128,
393129,
393130,
393131,
393132,
393133,
393134,
393135,
393136,
393137,
393138,
393139,
393140,
393141,
393142,
393144,
393145,
393153,
393154,
393155,
393156,
393157,
393158,
393159,
393160,
393161,
393162,
393163,
393224,
393225,
393226,
393227,
393228,
393229,
393230,
393231,
393232,
393233,
393234,
393235,
393236,
393237,
393238,
393239,
393240,
393241,
393242,
393243,
393244,
393245,
393328,
394217,
394221,
394222,
394223,
394224,
394225,
394226,
394227,
394228,
394229,
394230,
394232,
394233,
394234,
409538,
409540,
409544,
409545,
409547,
409549,
409550,
409551,
409559,
409561,
409562,
409563,
409566,
409567,
409568,
409570,
409571,
409573,
409575,
410035,
410036,
410037,
410038,
410039,
410040,
410041,
410042,
410043,
410044,
410045,
410046,
410047,
410048,
410049,
410050,
410051,
410052,
410053,
410054,
410055,
410056,
450698,
450793,
450818,
450819,
450821,
450824,
450827,
450828,
450835,
450836,
450840,
452259,
452260,
453371,
453372,
453440,
453443,
453444,
453447,
453448,
453450,
453452,
453453,
453454,
453455,
453456,
453880,
453883,
454023,
454355,
454358,
454451,
457715,
457717,
457718,
457719,
457720,
457721,
457722,
457723,
457724,
457725,
457726,
458432,
458477,
458681,
458690,
458719,
458722,
458726,
458728,
458729,
458731,
458733,
458734,
458738,
459885,
459886,
459887,
459888,
459889,
459890,
459891,
459892,
459893,
459894,
459895,
459896,
459897,
459898,
459899,
459900,
459901,
459902,
459903,
459904,
459905,
459906,
459907,
459908,
459909,
459910,
459911,
459912,
459913,
459914,
459915,
459916,
459917,
460234,
460240,
460258,
462138,
462141,
462142,
462143,
462144,
462146,
462902,
462903,
462904,
462905,
462906,
462907,
462908,
462909,
462910,
462911,
462912,
462913,
462914,
462915,
462916,
462917,
463199,
463200,
463201,
463202,
463203,
463204,
463205,
470728,
470729,
470730,
470731,
470732,
470733,
470735,
470736,
470737,
470738,
470739,
1215496,
1218643,
1218644,
1218645,
1218646,
1218647,
1218648,
1218649,
1218650,
1218651,
1218652,
1218653,
1223243,
1223324,
1225342,
1225344,
1225358,
1225644,
1225646,
1225652,
1225655,
1225656,
1225658,
1225660,
1225662,
1225666,
1225667,
1225668,
1225669,
1241733,
1241734,
1241735,
1241736,
1241737,
1241738,
1241739,
1241740,
1241741,
1241742,
1241743,
1241745,
1241747,
1241748,
1241749,
1241751,
1243844,
1250888,
1251165,
1251166,
1251168,
1251672,
1251673,
1251674,
1251675,
1258394,
1261784,
1261829,
1263262,
1263265,
1264572,
1264601,
1264602,
1264604,
1264607,
1264608,
1264609,
1264610,
1269210,
1269211,
1269212,
1270530,
1270531,
1270532,
1270533,
1270534,
1270535,
1270536,
1270537,
1270538,
1270539,
1270540,
1280988,
1280992,
1282284,
1282300,
1282301,
1282302,
1282303,
1282304,
1282305,
1282306,
1282307,
1282308,
1282309,
1294335,
1294802,
1294806,
1294808,
1294809,
1294810,
1294812,
1294813,
1294816,
1294818,
1294819,
1309200,
1309202,
},
["Quest - Jade Forest (Gauging Our Progress: Riko Credit)"] = {
114161,
},
["Prisma Sagrado"] = {
114165,
114852,
114862,
114870,
114871,
121551,
121552,
},
["So Much Fury: Pool of Fury 01"] = {
114167,
},
["Summon Anointed Yak Herd"] = {
114169,
114501,
},
["Pastor de Iaques"] = {
114171,
114534,
},
["Poça de Ira"] = {
114172,
},
["Despawn Anointed Yak Herd"] = {
114173,
},
["Coagulação"] = {
114176,
1304666,
},
["Morte do Enxerto de Carne"] = {
114177,
},
["Enxerto de Carne"] = {
114178,
},
["Suicídio do Horror de Carne"] = {
114179,
},
["So Much Fury: Pool of Anger 04"] = {
114180,
},
["Proteção Escarlate"] = {
114185,
114219,
},
["Ride Vehicle Seat 1"] = {
114186,
},
["Seat 2 Despawn"] = {
114188,
},
["Lilian Voss Intro Beam Left"] = {
114194,
},
["So Much Fury: Cosmetic Beam to Jinyu Consumables"] = {
114195,
},
["Carregar Jade"] = {
114196,
},
["Lilian Voss Intro Beam Right"] = {
114199,
},
["Lilian Voss Intro Beam Center"] = {
114200,
},
["Intro Gandling Channel"] = {
114201,
},
["So Much Fury: Cosmetic Shadowbolt to Fury Leviathan"] = {
114204,
},
["Estandarte da Caveira"] = {
114206,
385348,
385377,
},
["Bodum Almiscarado"] = {
114209,
},
["Taxi: Serpent's Spine to Statue Top"] = {
114210,
},
["Taxi: Statue Top to Serpent's Spine"] = {
114211,
},
["Refugando"] = {
114215,
},
["Binan Village: Area Trigger A Talk Controller Aura"] = {
114217,
},
["Taxi Spline - Forte Bagarai to Platô Ka Pao"] = {
114218,
},
["Binan Village: Area Trigger E Talk Controller Aura"] = {
114220,
},
["Dummy Summon"] = {
114221,
},
["Binan Village: Area Trigger Mayor Talk Controller Aura"] = {
114224,
},
["Intro Ending"] = {
114225,
},
["Lilian Cosmetic"] = {
114231,
},
["Entregar Jade"] = {
114233,
},
["Binan Village: Area Trigger G Talk Controller Aura"] = {
114240,
},
["Botão-da-morte"] = {
114241,
114242,
119887,
119888,
119890,
119944,
119945,
215761,
215763,
215836,
218415,
219196,
337651,
337653,
337655,
341693,
},
["Cosmetic - Fly"] = {
114243,
},
["Binan Village: Area Trigger Apothecary Talk Controller Aura"] = {
114244,
},
["Posicionando Herança"] = {
114245,
},
["Cosmetic Channel"] = {
114252,
151839,
225782,
231433,
287547,
337217,
1225822,
1252439,
1252446,
1255201,
1271695,
1271696,
1271697,
},
["Pre-Battle Meditation Initialize"] = {
114253,
},
["Turma Dispensada"] = {
114254,
},
["Kun-Lai Pass: Area Trigger Commander Talk Controller Aura"] = {
114256,
},
["Chamar Cachorro"] = {
114259,
114260,
114390,
124927,
},
["Jinyu Mere: Area Trigger Questgivers Talk Controller Aura"] = {
114261,
},
["Reanimar Cadáver"] = {
114262,
323838,
324000,
324009,
324016,
324023,
324025,
324066,
325009,
328974,
},
["Cachorro Faminto do Chefe"] = {
114265,
},
["Culpa Opressiva"] = {
114272,
362481,
},
["Evocar Essência do Sha"] = {
114273,
},
["Essence of Sha Spawn Effect"] = {
114275,
},
["Essence of Sha Transform"] = {
114276,
},
["So Much Fury: Fury Leviathan Dies"] = {
114277,
},
["Forma de Arvoroso"] = {
114282,
176295,
201171,
},
["Ouvidos Zunindo"] = {
114283,
},
["Ajuste de Anim Reserva de Pulante"] = {
114284,
},
["Obscenidade Torpe"] = {
114285,
},
["Blinking Explosion Cosmetic"] = {
114287,
114289,
},
["Plantar Munições"] = {
114288,
},
["Pavio Piscante"] = {
114290,
},
["Cerveja Explosiva"] = {
114291,
116027,
},
["Evocar Bode de Batalha"] = {
114292,
114294,
},
["Gravity Well Pet Trigger"] = {
114293,
},
["Energia Pura"] = {
114297,
},
["Arcos de Tesla"] = {
114298,
114303,
114304,
},
["Forma Astral"] = {
114302,
},
["Cosmetic - Stunned Sleep (Sleep Anim with Stun Head)"] = {
114305,
},
["Sha Haunt Missile Impact"] = {
114306,
},
["Míssil do Sha"] = {
114307,
128790,
},
["Player Summon Paos"] = {
114315,
},
["Cosmetic - Heal (Kneeling)"] = {
114325,
},
["Camuflagem do Espírito"] = {
114326,
},
["Pegada da Jade"] = {
114331,
},
["Tábua do Oráculo"] = {
114332,
114348,
},
["Emperor's Omen: Reveal Panel 1"] = {
114334,
},
["Emperor's Omen: Reveal Panel 2"] = {
114335,
},
["Detect Quest Invis 5"] = {
114336,
},
["Detect Quest Invis 6"] = {
114337,
},
["Queda!"] = {
114342,
114345,
},
["Jade Mines Arrival Event: Dust Explosion Effect"] = {
114343,
},
["Jade Mines Arrival Event: Dust Explosion Trigger"] = {
114344,
},
["Monkey Idol: Explode Idol 001"] = {
114346,
},
["Não me Encolha de Novo"] = {
114347,
},
["Hopling Summoner 1"] = {
114351,
114352,
},
["Hopling Summoner 2"] = {
114353,
114354,
},
["Hopling Summoner 3"] = {
114356,
114357,
},
["Hopling Summoner 4"] = {
114358,
114359,
},
["Hopling Summoner 5"] = {
114360,
114361,
},
["So Much Fury: Pool of Anger 05"] = {
114362,
},
["Evocador Saltador (Explosivo)"] = {
114363,
114364,
},
["Cena do Barril de Saltallus"] = {
114366,
},
["Som do Guinchado de Saltallus"] = {
114367,
},
["Na Mão do Palhaço"] = {
114370,
},
["Evocar Pao 01"] = {
114375,
},
["Cerveja Jorrante"] = {
114379,
114380,
},
["Transformação de Pa Pao 01"] = {
114383,
},
["Nascido do Fogo"] = {
114384,
114447,
},
["Carbonatação"] = {
114386,
115003,
116162,
116164,
116168,
116170,
},
["Evocar Pao 02"] = {
114387,
},
["Evocar Pao 03"] = {
114388,
},
["Sha Ping Paos"] = {
114389,
},
["Pao Mata Sha"] = {
114392,
},
["Scouting Report 02: Anduin Credit"] = {
114396,
},
["Candelabro em Chamas"] = {
114399,
},
["Vela Negra"] = {
114400,
114411,
114412,
114473,
},
["Binan Village: Area Trigger Admiral Taylor Talk Controller Aura"] = {
114402,
},
["Tentáculos do Caos"] = {
114404,
131037,
131038,
131039,
189421,
245049,
251285,
277595,
369063,
1250691,
1269866,
1269878,
},
["Binan Village: Area Trigger General Nazgrim Talk Controller Aura"] = {
114405,
},
["Chama Crescente"] = {
114410,
114435,
},
["Aranhas-ácaro"] = {
114418,
},
["Raio de Meditação"] = {
114420,
},
["Pei-Back: GT to Huanying"] = {
114421,
},
["Exterminador de Ervas"] = {
114427,
},
["Plantar Esporos"] = {
114430,
},
["Expandindo a fazenda"] = {
114431,
114483,
114624,
},
["Pei-Back: Cancel Spiritbound"] = {
114433,
},
["Clear Auras (Subset)"] = {
114436,
},
["Killl Credit"] = {
114437,
},
["Boss Emote - Cinematic"] = {
114438,
},
["Lançar Vela"] = {
114439,
407201,
407202,
},
["Pei-Back: GT to Pei-Zhi"] = {
114440,
},
["Dinamite Arremessada"] = {
114443,
},
["Cosmetic - Smoking Corpse (Chest)"] = {
114444,
},
["Rising Flame Visual 2"] = {
114445,
114446,
},
["Problema de barriga"] = {
114448,
},
["Lâminas Dançantes"] = {
114449,
391683,
391688,
458120,
458125,
},
["Curar Problema de Barriga"] = {
114450,
},
["Cosmetic - On Fire"] = {
114452,
},
["Summon Ox Cart, Farmlands -> Temple"] = {
114453,
},
["Summon Ox, Farmlands -> Temple"] = {
114454,
},
["Barragem de Lâminas"] = {
114456,
217221,
217222,
217226,
221866,
221867,
221876,
222543,
222596,
222600,
222604,
222605,
222615,
222670,
222686,
222688,
222690,
257870,
257871,
280293,
280295,
},
["Pegadas Suspeitas Identificadas"] = {
114457,
},
["Bolhinhas"] = {
114458,
114459,
},
["Evocar Totem da Tempestade"] = {
114462,
127011,
},
["Muralha de Espuma"] = {
114466,
114467,
},
["Espuma"] = {
114468,
114470,
116178,
116179,
116182,
},
["Caranguejos"] = {
114471,
},
["Bastião Laminado"] = {
114472,
114476,
},
["Chama Tremeluzente"] = {
114474,
203949,
393308,
},
["Pele de Cera"] = {
114479,
},
["Sorriso Ousado"] = {
114480,
},
["Idle Anim Dummy"] = {
114485,
},
["Funcionando"] = {
114486,
},
["Rastreio do Chute Voador"] = {
114495,
},
["Pegar Transporte"] = {
114496,
},
["Prep de Guerra da Aldeia Barbatana de Pérola"] = {
114497,
},
["Bomba Tigre: REFLETIR!"] = {
114498,
},
["Evocar Interação com Bomba Tigre"] = {
114499,
},
["Segunda Guerra das Ervas: Treinamento Completo"] = {
114503,
},
["Pular na Marmota"] = {
114505,
},
["Bai Gon: Summon Marmot N"] = {
114507,
},
["Bai Gon: Summon Marmot S"] = {
114508,
},
["Bai Gon: Summon Insects N"] = {
114509,
},
["Bai Gon: Summon Insects S"] = {
114510,
},
["Bai Gon: Get Sprayed"] = {
114511,
},
["Infestado de Insetos"] = {
114512,
},
["[DNT] Quest Complete: A Fizzy Fusion TRACKER"] = {
114513,
},
["Evocar Cão Sem Dono"] = {
114514,
},
["A Bênção da Juta"] = {
114516,
128081,
},
["Bai Gon"] = {
114517,
114573,
},
["Bai Gon: Summon Marmot Close"] = {
114523,
},
["Bai Gon: Get Sprayed Visual"] = {
114525,
},
["Hammer Cosmetic"] = {
114530,
114531,
114532,
114533,
},
["Incenso de Viagem"] = {
114535,
},
["Essência de Grômulo"] = {
114536,
},
["[DNT] Quest Complete: Fun for the Little Ones TRACKER"] = {
114539,
},
["Burlap Trail Ambush pull"] = {
114544,
},
["Raio de Cerveja"] = {
114548,
115650,
115651,
115652,
116155,
118104,
147345,
},
["Evocar Saltador (Martelo)"] = {
114553,
114554,
},
["Evocar Cão de Guarda"] = {
114555,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
