local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "ptBR" then return end

local spells = {
["Proteção de Lâmina"] = {
64441,
},
["Big Bang"] = {
64443,
64584,
222761,
},
["Remover Jogador da Fase"] = {
64445,
},
["Ativar Defensor Feral"] = {
64447,
64449,
},
["Gatilho de Evocação de Ativar Defensor Feral"] = {
64448,
},
["Evocar Matéria Negra Incontida"] = {
64450,
},
["Essência Feral"] = {
64455,
},
["Eliminação da Aplicação da Essência Feral"] = {
64456,
},
["Essência Feral Penetrante"] = {
64457,
64458,
64459,
64675,
64676,
},
["Fingir de Morto Permanente (Sem Anim) (Raiz)"] = {
64461,
},
["Estado Afogado"] = {
64462,
77564,
117509,
},
["Desaparecimento dos Robôs de Assalto"] = {
64463,
},
["Sinalizador das Sombras"] = {
64465,
},
["Visual de Evocar Área de Caos"] = {
64470,
},
["Boneco Genérico (Auto-alvo)"] = {
64471,
},
["Força do Criador"] = {
64473,
64474,
64475,
},
["Arremessar Pedregulho do Brucutu"] = {
64477,
},
["Ataque Feral"] = {
64478,
64669,
1266319,
1266321,
},
["Patas Sombrias"] = {
64479,
},
["Desaparecimento na Água"] = {
64480,
},
["Reduzir Chance de Acerto Crítico em 100%"] = {
64481,
},
["Torre da Vida"] = {
64482,
},
["Ascender aos Céus"] = {
64487,
},
["Temporizador Fora de Fase"] = {
64488,
},
["Ímpeto Feral"] = {
64489,
64496,
64674,
74566,
76492,
},
["Transformação do Cavaleiro Negro"] = {
64490,
105159,
},
["Aparecimento Recente"] = {
64497,
72954,
},
["Transformação do Cavaleiro Negro 2"] = {
64498,
},
["Sinal para Corcel Argênteo"] = {
64500,
},
["Forçar Lançamento de Sinal para Corcel Argênteo"] = {
64501,
},
["Água"] = {
64502,
64503,
230770,
272831,
401084,
},
["Escudo das Trevas"] = {
64505,
301117,
352823,
407779,
},
["Contador do Quebra-escudo"] = {
64507,
},
["Evocar e Montar MAG"] = {
64508,
},
["Código de Resposta Alfa"] = {
64510,
64581,
1290194,
1290195,
},
["Imune: Maldições"] = {
64515,
},
["Escala da Montaria 135%"] = {
64523,
},
["Discos Platinados de Batalha"] = {
64524,
},
["Discos Platinados de Feitiçaria"] = {
64525,
},
["Escala da Montaria 115%"] = {
64526,
},
["Discos Platinados de Velocidade"] = {
64527,
},
["Derreter Gelo"] = {
64528,
64540,
64543,
},
["Procurar Jogadores"] = {
64547,
70331,
70332,
168926,
169071,
225848,
312056,
312057,
337599,
},
["Égide da Lança Partida"] = {
64549,
},
["Flecha Quebra-escudos"] = {
64550,
},
["[DND] Defend Aura (05 seconds)"] = {
64553,
},
["Insano Periódico"] = {
64554,
64555,
},
["Resistência Final da Lança Partida"] = {
64557,
},
["Arremessar Balde d'Água"] = {
64558,
64732,
113949,
130754,
160170,
163060,
217784,
258656,
},
["Gatilho de Evocar Difusão de Chamas"] = {
64562,
},
["Inicial de Evocar Chamas"] = {
64563,
64567,
},
["Evocar Difusão de Chamas"] = {
64564,
},
["Astranaar em chamas!: Fumaça"] = {
64565,
},
["Reserva de Sangue"] = {
64568,
64569,
},
["Supressor de Chamas"] = {
64570,
65192,
},
["Astranaar em chamas!: Ver Invisibilidade 01"] = {
64572,
},
["Astranaar em chamas!: Invisibilidade"] = {
64573,
},
["Astranaar em chamas!: Ver Invisibilidade 02"] = {
64574,
},
["Táxi - Machadada para Zoram'gar"] = {
64575,
},
["Mudança de Fase do Paço dos Ossos"] = {
64576,
},
["Machadada para Zoram'gar"] = {
64577,
},
["Devolver Fogo: Missão Cumprida"] = {
64578,
},
["Clímax do Raio de Evento de Algalon"] = {
64580,
1290192,
1290317,
1290402,
},
["Modo de Emergência"] = {
64582,
65101,
},
["Preparação do Paço dos Ossos"] = {
64583,
},
["Bomba de Natureza"] = {
64587,
64600,
64604,
64606,
64648,
64650,
},
["Fumaça do Braseiro"] = {
64601,
},
["Evocar Protetor Vingativo Possuído"] = {
64602,
},
["Forçar Lançamento Evocar Protetor Vingativo"] = {
64603,
},
["Evocar Foco do Carvalho do Vale Gris"] = {
64608,
},
["Evocar Carvalho do Vale Gris"] = {
64609,
},
["Ejetar Passageiro 4"] = {
64614,
64632,
},
["Partículas do Monte de Neve"] = {
64615,
},
["Sirena Ensurdecedora"] = {
64616,
84151,
},
["Busca Ígnea"] = {
64617,
64618,
},
["Gatilho de Evocar Extintômato"] = {
64620,
},
["Evocar Extintômato"] = {
64621,
64622,
},
["Ejetar Passageiro 5"] = {
64633,
71767,
},
["Ejetar Passageiro 6"] = {
64634,
},
["Ejetar Passageiro 7"] = {
64635,
},
["Ejetar Passageiro 8"] = {
64636,
},
["Escudo do Elemental Vingativo Invernal"] = {
64644,
},
["Sabedoria Corrupta"] = {
64646,
},
["Cegueira de Neve"] = {
64647,
64654,
},
["Reduzir Chance de Aparar 100%"] = {
64651,
},
["Cavalo de Guerra Descarnado Azul"] = {
64656,
},
["Kodo Branco"] = {
64657,
},
["Ravassauro Pelenoso"] = {
64659,
},
["Kit de Primeiros Socorros"] = {
64660,
400397,
},
["Mantícora Emprestada"] = {
64665,
64761,
64762,
},
["Campo Magnético"] = {
64668,
120099,
120100,
120101,
120102,
120118,
120119,
314455,
314458,
314464,
},
["Jogar Bomba Incendiária"] = {
64671,
},
["Aura Periódica de Jogar Bomba Incendiária"] = {
64672,
},
["Laser Focalizado"] = {
64683,
64684,
64685,
64687,
64691,
86956,
87115,
},
["Laser Focalizado Visual"] = {
64690,
},
["Espremer até a Morte"] = {
64702,
64708,
102860,
102861,
},
["Evocar Mecânico de Corda"] = {
64703,
},
["Balança do Destino"] = {
64707,
},
["Tremor da Pancada Aérea"] = {
64710,
64715,
},
["Chama Viva"] = {
64712,
101320,
101321,
101322,
101323,
175583,
175585,
361469,
361500,
361509,
364664,
369398,
370260,
370262,
377277,
383880,
385757,
390389,
399787,
401382,
412551,
418108,
421806,
421820,
421821,
421887,
423904,
424490,
424508,
428500,
428652,
430803,
430806,
430817,
},
["Chamas dos Céus"] = {
64713,
64714,
},
["[DND] ReadyJoust Pose Aura"] = {
64718,
},
["Emissão de Chamas"] = {
64720,
64721,
291946,
291949,
1219086,
1219087,
},
["Raio Ocular Focalizado Imune Mecânica"] = {
64722,
},
["[DND] ReadyJoust Pose Effect"] = {
64723,
},
["Ventos Superaquecidos"] = {
64724,
64737,
64746,
66277,
66278,
76157,
},
["Gargantilha de Esmeralda"] = {
64725,
},
["Amuleto de Safira Celeste"] = {
64726,
},
["Anel Rúnico de Mana"] = {
64727,
},
["Sinete Escarlate"] = {
64728,
},
["Clâmide Guardafria"] = {
64729,
},
["Manto da Neve Carmesim"] = {
64730,
},
["Tartaruga Marinha"] = {
64731,
},
["Item - Bônus 2P Corpo a Corpo de Cavaleiro da Morte T8"] = {
64735,
},
["Item - Bônus 4P Corpo a Corpo de Cavaleiro da Morte T8"] = {
64736,
},
["Prova da Fé"] = {
64738,
64739,
},
["Fluido de Energia"] = {
64740,
64747,
64863,
64876,
413813,
},
["Apelo de Pandora"] = {
64741,
64742,
},
["Item - Bônus 2P Tanque de Cavaleiro da Morte T8"] = {
64744,
},
["Item - Bônus 4P Tanque de Cavaleiro da Morte T8"] = {
64745,
64748,
},
["Volte para Astranaar!"] = {
64750,
},
["Dissipar Montaria Emprestada"] = {
64751,
},
["Item - Bônus 2P Feral de Druida T8"] = {
64752,
},
["Reaparecimento do Braço de Kologarn Visual"] = {
64753,
},
["Item - Bônus 4P Feral de Druida T8"] = {
64754,
},
["Item - Bônus 2P de Restauração de Druida T8"] = {
64756,
},
["Item - Bônus 4P de Restauração de Druida T8"] = {
64760,
},
["Coração de Ferro"] = {
64763,
192450,
369684,
391395,
},
["O Coração do General"] = {
64764,
64765,
},
["Barragem de Laser"] = {
64766,
64769,
},
["Danificado"] = {
64770,
67323,
123818,
141340,
278402,
284433,
292841,
295519,
295520,
295524,
295525,
295526,
295528,
296738,
296739,
296740,
304473,
359696,
364440,
405319,
1282767,
1295794,
},
["Fundir Armadura"] = {
64771,
64821,
78127,
78128,
},
["Cauda do Cometa"] = {
64772,
64786,
},
["Armadura Fundida"] = {
64774,
},
["Transformação de Sif"] = {
64778,
},
["Salto Carregado"] = {
64779,
64781,
64788,
64822,
},
["[DND] Joust Music"] = {
64780,
},
["Táxi – Entrada de Azshara para a Paliçada Mor'shan"] = {
64782,
},
["Dispositivo de Deslocamento"] = {
64783,
},
["[DND] Herald Music"] = {
64787,
},
["Feitiço de Táxi da Entrada de Azshara para Paliçada Mor'shan"] = {
64789,
},
["Sangue do Deus Antigo"] = {
64790,
64792,
},
["[DND] No Music"] = {
64794,
64857,
75766,
75783,
},
["[DND] Dalaran -> Argent Tournament"] = {
64795,
},
["[DND] NPC Whisper"] = {
64798,
},
["Pedra da Ira"] = {
64800,
},
["Fim do Controle do Bombômato Murloc"] = {
64802,
},
["Darnassus Vencida"] = {
64805,
},
["[DND] NPC Whisper - Balance"] = {
64806,
},
["[DND] NPC Whisper - Lance"] = {
64807,
},
["Exodar Vencida"] = {
64808,
},
["Gnomeregan Vencida"] = {
64809,
},
["Altaforja Vencida"] = {
64810,
},
["Orgrimmar Vencida"] = {
64811,
},
["Sen'Jin Vencida"] = {
64812,
},
["Luaprata Vencida"] = {
64813,
},
["Ventobravo Vencida"] = {
64814,
},
["Penhasco do Trovão Vencida"] = {
64815,
},
["Cidade Baixa Vencida"] = {
64816,
},
["Item - Bônus 2P de Equilíbrio de Druida T8"] = {
64818,
},
["Salto Devastador"] = {
64819,
64820,
64942,
64943,
126902,
126903,
151541,
151542,
211835,
211852,
211863,
271175,
271178,
313733,
313734,
333739,
333742,
392660,
398676,
398678,
398829,
398938,
406287,
406289,
406291,
406363,
406382,
408117,
408959,
410417,
410418,
413114,
418125,
418126,
420960,
420961,
442592,
},
["Item - Bônus 4P de Equilíbrio de Druida T8"] = {
64824,
},
["[DND] No Music - Trigger"] = {
64826,
},
["Crédito de Morte de Murloc (Forçar Feitiço em Jogador)"] = {
64827,
},
["Teste de Eliminar Ameaça"] = {
64828,
},
["[DND] Bested Trigger Gnomeregan"] = {
64830,
},
["[DND] Bested Trigger Darnassus"] = {
64831,
},
["[DND] Bested Trigger Ironforge"] = {
64832,
},
["[DND] Bested Trigger Orgrimmar"] = {
64833,
},
["[DND] Bested Trigger Sen'jin"] = {
64834,
},
["[DND] Bested Trigger Silvermoon"] = {
64835,
},
["[DND] Bested Trigger Stormwind"] = {
64836,
},
["[DND] Bested Trigger Thunder Bluff"] = {
64837,
},
["[DND] Bested Trigger Exodar"] = {
64838,
},
["[DND] Bested Trigger Undercity"] = {
64839,
},
["Punhos Flamejantes"] = {
64842,
169804,
175341,
175345,
246907,
},
["Hino Divino"] = {
64843,
64844,
70619,
125562,
131773,
282667,
282668,
},
["Jatos de Chamas Rúnicas"] = {
64847,
64988,
},
["Runa Flamejante"] = {
64851,
64852,
64989,
64990,
},
["Evocar Aura de Assassino"] = {
64853,
},
["Item - Bônus 2P de Caçador T8"] = {
64854,
},
["Item - Bônus 4P de Caçador T8"] = {
64860,
},
["Disparos Precisos"] = {
64861,
},
["Evocar Assassino"] = {
64862,
231604,
231620,
233221,
233235,
233236,
238646,
348745,
349921,
350062,
350064,
},
["Explosão Rúnica"] = {
64864,
64945,
},
["Chama Cinzelada com Runas"] = {
64865,
64946,
},
["Gatilho Periódico do Espreitador da Runa Flamejante"] = {
64866,
64947,
},
["Item - Bônus Mago T8 2P"] = {
64867,
},
["Práxis"] = {
64868,
},
["Item - Bônus Mago T8 4P"] = {
64869,
},
["Explosão do Detonador"] = {
64873,
64875,
},
["Endurecer Punhos"] = {
64877,
},
["Item - Paladino T8 Retribuição 2P Bônus"] = {
64878,
},
["Item - Paladino T8 Retribuição 4P Bônus"] = {
64879,
},
["[DND] Squire Shut Off"] = {
64880,
},
["Item - Paladino T8 Proteção 2P Bônus"] = {
64881,
},
["Item - Paladino T8 Proteção 4P Bônus"] = {
64882,
},
["Égide"] = {
64883,
67631,
},
["[DND] Bested Any Fireworks"] = {
64885,
},
["[DND] Squire Cry"] = {
64886,
},
["[DND] Squire Laugh"] = {
64887,
},
["Item - Paladino T8 Sagrado 2P Bônus"] = {
64890,
},
["Recomposição Sagrada"] = {
64891,
196779,
196781,
391154,
391156,
},
["[DND] Bested Argent Crusade"] = {
64892,
},
["[DND] Bested Trigger Argent Crusade"] = {
64893,
},
["Choro de Criança Orc"] = {
64894,
},
["Item - Paladino T8 Sagrado 4P Bônus"] = {
64895,
},
["[DND] Player Lost  - Trigger"] = {
64896,
},
["Fundir Metal"] = {
64897,
64968,
223068,
},
["Morte Instantânea do Aracnópodo"] = {
64898,
64900,
},
["Símbolo de Esperança"] = {
64901,
265144,
},
["Fusão"] = {
64902,
64969,
145132,
145765,
363955,
364035,
364038,
365324,
365325,
366309,
366312,
419184,
419185,
419326,
423480,
423482,
431131,
1217954,
1217964,
},
["Fundir Raios"] = {
64903,
64970,
},
["Item - Sacerdote T8 Sombras 2P Bônus"] = {
64906,
},
["Mente Errante"] = {
64907,
},
["Item - Sacerdote T8 Sombras 4P Bônus"] = {
64908,
},
["Item - Sacerdote T8 Curador 2P Bônus"] = {
64910,
},
["Poder Disciplinado"] = {
64911,
},
["Item - Sacerdote T8 Curador 4P Bônus"] = {
64912,
},
["Item - Ladino T8 2P Bônus"] = {
64914,
},
["Item - Ladino T8 4P Bônus"] = {
64915,
},
["Item - Xamã T8 Aperfeiçoamento 2P Bônus"] = {
64916,
},
["Item - Xamã T8 Aperfeiçoamento 4P Bônus"] = {
64917,
},
["Item - Xamã T8 Restauração 2P Bônus"] = {
64921,
},
["Item - Xamã T8 Restauração 4P Bônus"] = {
64922,
},
["Evocar Bomba Murloc Possuída"] = {
64923,
},
["Forçar Lançamento Evocar Bomba Murloc"] = {
64924,
},
["Item - Xamã T8 Elemental 2P Bônus"] = {
64925,
},
["Serpe Gélida do Gladiador Mortal"] = {
64927,
},
["Item - Xamã T8 Elemental 4P Bônus"] = {
64928,
},
["Item – Bruxo T8 2P Bônus"] = {
64931,
},
["Item – Bruxo T8 4P Bônus"] = {
64932,
},
["Item – Guerreiro T8 Proteção 2P Bônus"] = {
64933,
},
["Item – Guerreiro T8 Proteção 4P Bônus"] = {
64934,
64936,
},
["Item – Guerreiro T8 Corpo a Corpo 2P Bônus"] = {
64938,
},
["Item – Guerreiro T8 Corpo a Corpo 4P Bônus"] = {
64939,
},
["Cosmético – Baixa Nuvem Relampejante"] = {
64965,
},
["Torreta de Gelo"] = {
64966,
},
["Campo Elétrico"] = {
64972,
132724,
132731,
136717,
136718,
137376,
137990,
138003,
309747,
378459,
378460,
395366,
395367,
},
["Cavalo Descarnado Preto"] = {
64977,
},
["Evocar Tentáculo Derrotado Aleatório"] = {
64981,
282131,
},
["Evocar Tentáculo Esmagador Derrotado"] = {
64982,
},
["Evocar Tentáculo Constritor Derrotado"] = {
64983,
},
["Evocar Tentáculo Corruptor Derrotado"] = {
64984,
},
["Subir no Relâmpago"] = {
64986,
263821,
427337,
},
["Big Blizzard Bear [PH]"] = {
64992,
64993,
},
["Evocar Azeroth"] = {
64994,
97460,
},
["Berserk VO Gatilho"] = {
64995,
},
["Recriação"] = {
64996,
139117,
139120,
139121,
369060,
369178,
369180,
},
["Chegada"] = {
64997,
330312,
333681,
346543,
372112,
387208,
404051,
405212,
405320,
406813,
},
["Inspiração Meteórica"] = {
64999,
65000,
},
["Trança de Cabelo de Orc"] = {
65001,
},
["Lembrança de Sif"] = {
65002,
},
["Lembranças de Amor"] = {
65003,
},
["Prontidão dos Elementos"] = {
65004,
65005,
},
["Olho da Grande Mãe"] = {
65006,
65007,
},
["Montar Thessera"] = {
65009,
65423,
},
["Custo de Feitiço Reduzido"] = {
65010,
91171,
},
["Pedra da Fornalha"] = {
65011,
},
["Selo Real do Rei Llane"] = {
65012,
},
["Infusão de Pirita"] = {
65013,
65014,
},
["Crédito de Desflorestamento."] = {
65015,
},
["Conquista do Sopro Flamejante"] = {
65016,
},
["Generic Quest Invisibility \"4,\" Quest"] = {
65017,
},
["Generic Quest Invisibility Detection 0 (DND)"] = {
65018,
},
["Pedra Rúnica de Mjolnir"] = {
65019,
65020,
},
["Nova Auberdine: Ver Invis de Missão 4"] = {
65021,
},
["[DND] Master Ends Duel"] = {
65022,
},
["Foco do Enxame do Guardião"] = {
65029,
},
["Aura do Robomba-321"] = {
65032,
},
["Dilaceração Constringente"] = {
65033,
},
["Veneno Acidífero"] = {
65035,
},
["[DND] Create Tournament Brew"] = {
65036,
},
["[DND] Toss Tournament Brew"] = {
65039,
},
["Fogo Nem-Tão-Amigo"] = {
65040,
},
["[DND] Tournament Brew Aura"] = {
65041,
},
["Teleporte para a Prisão de Yogg-Saron"] = {
65042,
},
["Murchão"] = {
65046,
},
["Crédito do Farol"] = {
65054,
},
["Crédito da Estátua de Magni"] = {
65055,
},
["Crédito da Visita de Malfurion"] = {
65056,
},
["Crédito das Docas de Catraca"] = {
65057,
},
["Crédito de Pira de Caerne"] = {
65058,
},
["Crédito da Visita de Sylvana"] = {
65059,
},
["Seta Crepuscular"] = {
65060,
78129,
84883,
103776,
103777,
186975,
343118,
343120,
343121,
},
["Teleporte para o Bonde de Ulduar"] = {
65061,
},
["Salva Esmeralda"] = {
65063,
},
["Matriz de Defesa"] = {
65070,
154916,
245259,
263868,
267810,
267821,
267831,
267832,
267833,
279687,
279692,
346579,
348080,
348081,
350419,
350827,
354682,
354686,
412737,
412738,
448230,
},
["Acorrentado aos Estábulos"] = {
65072,
},
["Compactador de Sucata"] = {
65073,
65106,
466336,
466337,
467109,
467132,
467135,
},
["Torre das Chamas"] = {
65075,
},
["Torre das Tempestades"] = {
65076,
},
["Torre do Gelo"] = {
65077,
65079,
},
["Compactado"] = {
65078,
65105,
},
["Sucata Cortada"] = {
65080,
65104,
},
["Quebrando as Correntes"] = {
65086,
},
["Serras dos Robôs de Resgate Visual"] = {
65087,
},
["Laminosserra do Sucatinho"] = {
65088,
},
["Laminosserras"] = {
65089,
65090,
65102,
65103,
},
["Efeito do Som da Laminosserra Periódico"] = {
65093,
},
["Som da Laminosserra Periódico"] = {
65094,
},
["Repulsão do Elevador"] = {
65096,
65100,
},
["Pico do Trovão: Invisibilidade - Aliança"] = {
65097,
},
["Pico do Trovão: Ver Invisibilidade - Aliança"] = {
65098,
},
["Ativar Serras dos Recuperabots"] = {
65099,
},
["Matar Todos os Constructos"] = {
65109,
},
["O Constructo Está Batendo em Você"] = {
65110,
65111,
},
["Feitiço de Cone"] = {
65112,
},
["Aviso de Encerramento da Abóbada de Arcavon"] = {
65124,
},
["Capturando"] = {
65125,
84743,
97372,
97383,
97388,
97389,
98322,
98323,
98324,
112934,
124491,
124492,
133444,
156098,
166018,
184226,
184227,
184275,
184276,
190009,
190016,
223600,
244197,
253820,
253821,
253823,
253824,
254316,
255257,
255988,
256486,
256505,
258306,
317255,
318148,
319460,
321450,
332571,
471344,
1224403,
1231088,
1239174,
1280652,
},
["Faísca do Fogo-fátuo da Costa Negra"] = {
65127,
},
["Dead Target Missile Bug"] = {
65131,
},
["Evocar Saqueador Lança Partida"] = {
65136,
},
["Aura Periódica de Malygos"] = {
65137,
},
["Evocar Veículo de Keristrasza"] = {
65138,
},
["Cavalgar Keristrasza"] = {
65140,
},
["Mudança de Fase Genérica 1"] = {
65141,
},
["Desfiladeiro da Lança Partida: Ver Invis de Missão 1"] = {
65144,
},
["Desfiladeiro da Lança Partida: Ver Invis de Missão 2"] = {
65145,
},
["Criar Semente de Terra"] = {
65154,
},
["Transformação da Fase 2"] = {
65157,
},
["Efeito de Evocar Raízes Férreas Reforçadas"] = {
65158,
},
["Gatilho de Evocar Raízes Férreas Reforçadas"] = {
65159,
},
["Efeito de Evocar Raízes Férreas"] = {
65160,
},
["Gatilho de Evocar Raízes Férreas"] = {
65161,
},
["Jogador Cavalga Keristrasza"] = {
65162,
},
["Portal do Crepúsculo"] = {
65164,
95012,
95013,
95014,
95209,
95210,
98094,
98109,
},
["[DND] Combatant Stun Aura"] = {
65165,
},
["Apague esse fogo!: Evocar Vagalhão Gelante"] = {
65171,
},
["Pico do Trovão: Invisibilidade - Horda"] = {
65175,
},
["Pico do Trovão: Ver Invisibilidade - Horda"] = {
65176,
},
["[DND] Trigger End Combat"] = {
65177,
},
["Vagalhão Gelante"] = {
65178,
},
["Desfiladeiro da Lança Partida: Invisibilidade de Missão 1"] = {
65180,
},
["Mudança de Fase 1: Desfiladeiro da Lança Partida"] = {
65181,
},
["Evocar Filhote de Pelenoso"] = {
65183,
},
["Bola de Fogo do Dragão Vermelho Periódica"] = {
65185,
},
["Vórtice: Evocar Vórtex Elemental"] = {
65186,
},
["Vórtex Elemental"] = {
65187,
},
["Proteção da Costa Negra"] = {
65188,
},
["[DND] Defend Aura (09 seconds)"] = {
65190,
},
["Consumido"] = {
65191,
85261,
100932,
245024,
250464,
389068,
392362,
445794,
445795,
453865,
453938,
453939,
453940,
459285,
459286,
459419,
459428,
1263995,
1263997,
1299588,
},
["Protegido contra Consumição"] = {
65193,
},
["Salvem a árvore!: Personagem Script Lançamento de Fofoca"] = {
65194,
},
["Criar Óleo de Brumaçoite"] = {
65196,
},
["Alimentar Filhote de Pelenoso"] = {
65200,
65258,
65265,
},
["Cosmético Fantasmagórico"] = {
65202,
287328,
290565,
336751,
425486,
431487,
1263251,
},
["Jogar Óleo"] = {
65203,
125413,
125415,
132734,
},
["A Fera à Solta"] = {
65204,
},
["Matriz de Desestabilização"] = {
65206,
65210,
},
["Destruição do Artefato"] = {
65207,
},
["Periódico de Murchar"] = {
65212,
},
["Aura de Jogar Óleo"] = {
65213,
},
["Imolação Suprema"] = {
65214,
},
["Conflagração Infernal"] = {
65215,
},
["Vingança do Vórtice"] = {
65216,
},
["Evocar Raio do Farol"] = {
65217,
},
["Eliminar Fogos"] = {
65224,
65229,
65354,
},
["Raio Celeste"] = {
65231,
},
["Extinguir Chamas"] = {
65232,
74359,
103160,
169833,
197819,
},
["Retorno para o Vórtice"] = {
65233,
},
["Vórtice: Aura do Vórtex Elemental Subindo e Descendo"] = {
65234,
},
["Teleportar para Local Seguro"] = {
65235,
220882,
303045,
303046,
303049,
303050,
450411,
1287043,
1287044,
},
["Charges Remaining: Summon Satchel Charge A"] = {
65236,
},
["Vórtice: Crédito pela Morte do Lorde Magmathar"] = {
65237,
},
["Muito Bem Alimentado"] = {
65247,
154295,
},
["Mares turbulentos"] = {
65249,
257073,
257079,
257084,
257265,
},
["Buraco de Verme"] = {
65250,
},
["Gatilho do Buraco de Verme"] = {
65251,
},
["Mistura da Raiva Infinita"] = {
65252,
},
["Mistura da Serpe Gélida"] = {
65253,
},
["Mistura de Puro Mojo"] = {
65254,
},
["Mistura de Sangue Pétreo"] = {
65255,
},
["Despertado"] = {
65257,
},
["Yoth'al aparece"] = {
65259,
},
["Ameaçar Yoth'al"] = {
65261,
},
["Gradação de Equipamentos"] = {
65266,
65635,
65636,
66666,
66667,
66668,
87852,
91401,
},
["Construir"] = {
65273,
65275,
188126,
188127,
188128,
188129,
188130,
188131,
188132,
188133,
188134,
188135,
188136,
188137,
188138,
188139,
188140,
188141,
188142,
188143,
188145,
188146,
189327,
189328,
189329,
189330,
189331,
189332,
189333,
189334,
189335,
189336,
189337,
189338,
189339,
189340,
189341,
189342,
189343,
189344,
189345,
189346,
189347,
189348,
189349,
189350,
189351,
189352,
189353,
189354,
189355,
189356,
189365,
189366,
189367,
189368,
189369,
189370,
189371,
189372,
189373,
189374,
189376,
189377,
189378,
189379,
189380,
189381,
189382,
189383,
189384,
189385,
189388,
189390,
189391,
189392,
189393,
189394,
189395,
189396,
189397,
189398,
189399,
189400,
189401,
189402,
189403,
189404,
189405,
189406,
189407,
189408,
189409,
189410,
189411,
189412,
189413,
189414,
189415,
189416,
189417,
189418,
190713,
191189,
191190,
191191,
191942,
191981,
410293,
},
["Nuvem de construção"] = {
65274,
},
["Chamuscado"] = {
65280,
194365,
196232,
244054,
244091,
245097,
411118,
424595,
1214695,
1220867,
},
["Enviar Ping para Artefato"] = {
65300,
},
["Contador Diário de Raptor Pelenoso"] = {
65302,
},
["Equipar Lança-chamas"] = {
65303,
},
["Artefato Retorna o Ping"] = {
65305,
},
["Evocar Pilha de Tesouro Enterrada"] = {
65306,
},
["Missão Terminal do Titã Completa"] = {
65310,
},
["Falha Supermassiva"] = {
65311,
},
["Crédito Buraco Negro"] = {
65312,
},
["Cosmético – Visual de Impacto de Polimorfia"] = {
65313,
},
["Nas mãos dos perversos: Ver Invisibilidade de Missão 2"] = {
65314,
},
["Nas mãos dos perversos: Ver Invisibilidade de Missão 1"] = {
65315,
},
["Nas mãos dos perversos: Invisibilidade de Missão 1"] = {
65316,
},
["Nas mãos dos perversos: Invisibilidade de Missão 2"] = {
65317,
},
["Nas mãos dos perversos: Ver Alavanca de Invisibilidade 1"] = {
65318,
},
["Nas mãos dos perversos: Ver Alavanca de Invisibilidade 2"] = {
65319,
},
["Táxi - Zoram'gar para Posto de Vigia Grito Infernal"] = {
65320,
},
["Zoram'gar para Posto de Vigia Grito Infernal"] = {
65321,
},
["Subir no Veículo Armas de Kologarn"] = {
65343,
},
["Consumido por Artefato"] = {
65344,
},
["Mina de Proximidade"] = {
65345,
65346,
156379,
167311,
},
["Visual do Elemental do Fogo Livre"] = {
65348,
},
["Chamar Órfão Oráculo"] = {
65352,
},
["Chamar Órfão Guaxinante"] = {
65353,
},
["Nevoeiro Devorador"] = {
65356,
},
["Gato Tricolor"] = {
65358,
},
["Apito de Órfão Oráculo"] = {
65359,
},
["Apito de Órfão Guaxinante"] = {
65360,
},
["Evocar Totem Reconfortante Energizado"] = {
65361,
},
["Concha Ocupada"] = {
65364,
},
["Remanente do Elemental do Fogo"] = {
65366,
65367,
65368,
},
["Elemental do Fogo Furioso"] = {
65369,
},
["Voltar-se para jogador mais próximo"] = {
65371,
},
["Evocar Hipogrifo do Bosque Antigo Possuído"] = {
65372,
},
["Proteger Animal Selvagem"] = {
65373,
},
["Crédito da Matriarca Aria"] = {
65374,
},
["Crédito de Bocaina Velha"] = {
65378,
65379,
},
["Oraculinho Curioso"] = {
65381,
},
["Guaxinantinho Curioso"] = {
65382,
},
["Deixa para Montar Hipogrifo"] = {
65383,
},
["Montar Hipogrifo do Bosque"] = {
65384,
},
["Hipogrifo do Bosque alça voo"] = {
65385,
},
["Honrar os Mortos"] = {
65386,
65495,
},
["Crédito do Santuário Dragônico Bronze"] = {
65391,
65392,
},
["Flores dos Mortos"] = {
65393,
},
["Enviar Ping para Passageiro Um"] = {
65394,
},
["Sombra de Shadumbra"] = {
65396,
},
["Olho do Vórtice - Detectar Invisibilidade de Missão 1"] = {
65397,
},
["Olho do Vórtice - Detectar Invisibilidade de Missão 2"] = {
65398,
},
["Olho do Vórtice - Detectar Invisibilidade de Missão 3"] = {
65399,
},
["Coma Gastronômico"] = {
65400,
},
["Força o Jogador a Evocar Montaria"] = {
65401,
},
["Volte para o Refúgio Bosque Real!"] = {
65404,
},
["Salvem a árvore!: Saída de Teleporte Involuntário da Sombra de Shadumbra"] = {
65405,
},
["Bênção da Deusa"] = {
65408,
},
["No Pesadelo"] = {
65409,
},
["Salvem a árvore!: Expressão do Chefe para Pontos de Vida Baixos Sombra de Shadumbra"] = {
65413,
},
["Demolidor Brado Guerreiro Explode"] = {
65417,
},
["Forçar Lançamento de Montar Thessera (Caverna)"] = {
65424,
},
["Olho do Vórtice - Detectar Invisibilidade de Missão 4"] = {
65425,
},
["À espreita"] = {
65426,
},
["Evocar Sumo Oráculo Suu-ruu"] = {
65428,
},
["Explosão de Artefato"] = {
65429,
160224,
},
["Evocar Ancião Kekeké"] = {
65430,
},
["Alterar Veículo do Dan"] = {
65431,
},
["Gavinha de Baixo: Efeito Básico"] = {
65432,
},
["Lançar Explosivos do Pulga"] = {
65433,
65550,
},
["Submergir e Desaparecer"] = {
65434,
},
["Reconstruir Artefato"] = {
65435,
},
["Elekk Rosa Diminuto"] = {
65436,
65437,
},
["Explosão da Carroça Quebrada"] = {
65438,
},
["Serpe Gélida do Gladiador Furioso"] = {
65439,
},
["Explodir Carroça: Raio"] = {
65440,
},
["Remover Ver Invis"] = {
65445,
99671,
},
["Gavinha de Baixo: Constringir Cobertura"] = {
65447,
},
["Gavinha de Baixo: Constringir Guiar Veículo"] = {
65448,
},
["Crédito de Inteligência da Glaive do Mestre"] = {
65449,
65463,
},
["Constringir"] = {
65450,
71816,
78340,
151800,
},
["Usando o Controlador de MiniZep"] = {
65451,
},
["Abraço do Vento"] = {
65453,
},
["Pão dos Mortos"] = {
65454,
},
["Gatilho de Explodir Demônio"] = {
65456,
},
["Explodir Encolhimento de Demônio"] = {
65457,
},
["Salvem a árvore!: Controlador de Expressão de Chefe da Sombra de Shadumbra"] = {
65458,
},
["Vela de Espírito"] = {
65459,
65460,
},
["Devastranaar Veículo"] = {
65461,
},
["Contagem Regressiva de Explodir Encolhimento de Demônio"] = {
65462,
},
["Salvem a árvore!: Controlador de Saída de Teleporte Involuntário da Sombra de Shadumbra"] = {
65464,
},
["Salvem a árvore!: Missão Cumprida - Sair da Sombra de Shadumbra"] = {
65465,
},
["Cavalgar Kodo de Caravana"] = {
65466,
},
["Contagem Regressiva de Gatilho de Explodir Demônio"] = {
65467,
},
["Montar Mantícora"] = {
65469,
398230,
},
["Forçar Mestre Montar Mantícora"] = {
65470,
},
["Fase de Missão 1"] = {
65471,
},
["Evocar Mantícora"] = {
65478,
81779,
143364,
262172,
262183,
333254,
398238,
403029,
},
["Volte para a Base!"] = {
65481,
},
["Largar da Fase"] = {
65484,
},
["Deixa para Montar Kodo de Caravana (Parte 01)"] = {
65485,
},
["Evocar Kodo Parte 1"] = {
65486,
},
["Lançar Explosivo"] = {
65489,
117631,
},
["Armado e Perigoso"] = {
65491,
},
["Eeeia"] = {
65493,
96609,
96745,
},
["Chamar um Kodo de Carga"] = {
65494,
},
["Evocar Saqueador Crinavalha Furioso"] = {
65496,
},
["Detecção de Invisibilidade de Missão 3"] = {
65497,
},
["Aura de Ver Invis de Missão"] = {
65498,
},
["Invisibilidade de Missão 3"] = {
65499,
},
["Evocar Amiguinho da Falésia Invernal"] = {
65500,
},
["Evocar Amiguinho da Clareira Nevada"] = {
65501,
},
["Crédito dos Companheiros de Brincadeira"] = {
65502,
65503,
},
["Gatilho da Fase de Constelação"] = {
65508,
},
["Efeito da Fase de Constelação"] = {
65509,
},
["Aparência do PNJ de Fofoca – CervaFest"] = {
65511,
},
["Enviar Ping para Órfão Oráculo"] = {
65512,
},
["Enviar Ping para Órfão Guaxinante"] = {
65513,
},
["Purificação da Lágrima de Eluna"] = {
65514,
},
["Cabana do Krolg: Forçar Reação Aplicada a Área"] = {
65515,
},
["Evocar Caçadora Sentinela"] = {
65517,
},
["Cosmético – Visual do Fogo Lunar (Somente Impacto – Grande)"] = {
65518,
},
["Viagem ao Poço Lunar: Purificação da Lágrima de Eluna 02"] = {
65519,
},
["Aparência do PNJ de Fofoca – Véu de Inverno"] = {
65522,
},
["Aparência do PNJ de Fofoca – Padrão"] = {
65523,
},
["Aparência do PNJ de Fofoca – Festival da Lua"] = {
65524,
},
["Aparência do PNJ de Fofoca – Noturnália"] = {
65525,
},
["Aparência do PNJ de Fofoca – Solstício"] = {
65526,
},
["Aparência do PNJ de Fofoca – Espírito Esportivo"] = {
65527,
},
["Aparência do PNJ de Fofoca – Dia do Pirata"] = {
65528,
},
["Aparência do PNJ de Fofoca – Dia dos Mortos (DdM)"] = {
65529,
},
["Crédito pela Morte da Sentinela"] = {
65530,
},
["Crédito de Alexstrasza"] = {
65531,
65532,
},
["Fingindo de Morto"] = {
65535,
143370,
443622,
1222737,
},
["Crédito pela Morte do Arremessador"] = {
65537,
},
["Evocar Arremessador"] = {
65538,
},
["Enviar Ping para Arremessador"] = {
65539,
},
["Berloque PvP"] = {
65547,
},
["Gruta de Ban'ethil: Ver Invis de Missão 1"] = {
65548,
},
["Gruta de Ban'ethil: Ver Invis de Missão 2"] = {
65549,
},
["Impacto de Devastranaar"] = {
65551,
},
["CSA Dummy Effect Self 2"] = {
65552,
},
["CSA Dummy Effect Self 3"] = {
65553,
},
["CSA Dummy Effect Self 4"] = {
65554,
},
["CSA Dummy Effect Self 5"] = {
65555,
},
["Deixa para Desmontar de Caravana de Kodo (Parte 01)"] = {
65557,
},
["Névoa-guia Visual"] = {
65558,
},
["Evocar Névoa-guia"] = {
65560,
},
["AICast Evocar Névoa-guia"] = {
65562,
},
["CSA Dummy Effect Self 6"] = {
65563,
},
["Crédito de Grandioso"] = {
65564,
},
["Créditos de Rosarães"] = {
65565,
},
["Summon Blastraaar Bunny"] = {
65568,
},
["Gavinha de Baixo: Constringir Cobertura versus NPC"] = {
65569,
},
["Oferenda de Cristal"] = {
65571,
},
["PNJ de Fofoca – Checagem de Santuário"] = {
65572,
},
["Espantado"] = {
65575,
336649,
361179,
1247701,
},
["Alvejado!"] = {
65576,
67531,
},
["Bem no Olho!"] = {
65578,
},
["Pousar Thessera"] = {
65579,
},
["Rede de Grol'dom"] = {
65580,
},
["Preso na Rede"] = {
65581,
},
["Segurar Rifle de Ar"] = {
65582,
},
["Remover Fase"] = {
65583,
305545,
},
["Crescimento da Natureza"] = {
65584,
},
["Ponto de Chumbinho!"] = {
65591,
},
["[DND] Pellet Point Visual"] = {
65592,
},
["[DND] Pellet Points Visual Max"] = {
65593,
},
["Cancelar Garra de Pedra"] = {
65594,
},
["Evocar Crinavalha Manietado"] = {
65595,
},
["Corda de Crinavalha Manietado"] = {
65596,
},
["Bomba de Luz"] = {
65598,
},
["Pegar um Crinavalha Manietado"] = {
65599,
},
["Ataque-me!"] = {
65600,
100446,
286023,
286553,
287398,
287406,
290477,
295586,
296337,
374805,
},
["Arrastando um Crinavalha"] = {
65601,
},
["Vingança de Eluna"] = {
65602,
241238,
},
["Entregar Crinavalha Manietado"] = {
65603,
},
["Evocar Aliada da Natureza"] = {
65604,
},
["Semente Explosiva"] = {
65605,
65624,
},
["Cura da Luz da Lua"] = {
65606,
},
["Óculos da Visão Cervejárica"] = {
65607,
},
["Aura de Arrastar Crinavalha"] = {
65608,
},
["w"] = {
65609,
},
["Gatilho de Arrastar Crinavalha"] = {
65610,
},
["Arremessar Boneca de Trapos"] = {
65611,
65613,
65614,
},
["Coração Corrompido"] = {
65615,
300435,
},
["Segurar Boneca de Trapos"] = {
65616,
},
["Estado de Segurar Boneca de Trapos"] = {
65617,
},
["Pergunte-me"] = {
65618,
},
["Chute-me"] = {
65619,
},
["Soque-me"] = {
65620,
},
["Faça cócegas em mim"] = {
65621,
},
["Bastão de Dartol"] = {
65622,
65752,
},
["Curve-se diante de mim"] = {
65623,
},
["Evocar Aliadas da Natureza"] = {
65626,
},
["Pio"] = {
65628,
},
["Sórdido"] = {
65629,
},
["Visual do Estado da Chuva Estelar"] = {
65630,
74265,
},
["Ensolarado"] = {
65631,
333570,
420164,
1256770,
},
["Visual do Eclipse"] = {
65632,
},
["Lançamento Arcano Visual"] = {
65633,
},
["Charm Break Hardcoded"] = {
65634,
},
["Grande Elekk Vermelho"] = {
65637,
},
["Sabre-da-lua Veloz"] = {
65638,
},
["Falcostruz Vermelho Veloz"] = {
65639,
},
["Corcel Cinza Veloz"] = {
65640,
},
["Grande Kodo Dourado"] = {
65641,
},
["Turbostruz"] = {
65642,
},
["Carneiro Violeta Veloz"] = {
65643,
},
["Raptor Roxo Veloz"] = {
65644,
},
["Cavalo de Guerra Descarnado Branco"] = {
65645,
},
["Lobo Grená Veloz"] = {
65646,
},
["Bomba Fedida do Galhofeiro"] = {
65649,
},
["Tiro com Arco da Sentinela de Astranaar"] = {
65650,
},
["Gatilho de Bomba Fedorenta"] = {
65652,
},
["Míssil de Bomba Fedorenta"] = {
65653,
},
["Evocar Maldilança"] = {
65655,
},
["Evocar Vulto dos Kaldorei"] = {
65656,
65668,
65672,
65674,
65676,
},
["Forçar Lançamento Evocar Vulto dos Kaldorei"] = {
65657,
65678,
65679,
65680,
65681,
},
["Sem Galhardete"] = {
65659,
},
["Evocar Kodo Parte 2"] = {
65662,
},
["Chamar um Kodo de Carga 2"] = {
65663,
},
["Raptor Pelenoso 1,25"] = {
65664,
},
["Raptor Pelenoso 1,50"] = {
65665,
},
["Raptor Pelenoso 1,75"] = {
65666,
},
["Deixa para Montar Kodo de Caravana (Parte 02)"] = {
65669,
},
["Combustível Bélico Azul"] = {
65673,
},
["Tanque Cheio"] = {
65675,
65677,
},
["Guerrobô"] = {
65682,
},
["Combustível Bélico Vermelho"] = {
65683,
},
["Essência das Trevas"] = {
65684,
272277,
},
["[DND] Warbot Lightning"] = {
65685,
65718,
},
["Essência da Luz"] = {
65686,
220356,
},
["[DND] Warbot - Periodic Aura -  Lightning - Red"] = {
65687,
},
["Interromper Flus"] = {
65688,
},
["[DND] Warbot - Periodic Aura - Lightning Blue"] = {
65689,
},
["[DND] Warbot - Periodic Trigger - Blue"] = {
65690,
},
["[DND] Warbot - Periodic Aura - Blue"] = {
65691,
},
["Evocar Lâmina Ardente"] = {
65692,
96513,
96786,
},
["[DND] Warbot - Trigger - Move To Battle-Bot"] = {
65693,
},
["[DND] Warbot Melee"] = {
65694,
},
["Deixa para Desmontar de Caravana de Kodo (Parte 02)"] = {
65695,
},
["Evocar Alvo da Caçada"] = {
65696,
65701,
96783,
96784,
96938,
96939,
},
["O Buraco do Tatu/Refúgio Brisaprata: Ver Invisibilidade - Aliança"] = {
65697,
},
["[DND] Warbot - Periodic Aura - Red"] = {
65698,
},
["[DND] Warbot - Periodic Trigger - Red"] = {
65699,
},
["Flooz Test"] = {
65700,
},
["Evocar Deixa de Alvos da Caçada"] = {
65702,
96782,
},
["[DND] Warbot Suicide"] = {
65703,
},
["Desfigurar Face"] = {
65704,
96792,
},
["Impacto Flus"] = {
65706,
},
["[DND] Warbot Damage Self"] = {
65707,
},
["Deixa para Atacar"] = {
65708,
70865,
96785,
115559,
},
["Acampamento do Bolyun: Invisibilidade 01"] = {
65709,
},
["Acampamento do Bolyun: Invisibilidade 02"] = {
65710,
},
["Aura da Essência da Luz"] = {
65712,
},
["Acertar Saqueador na Cara"] = {
65713,
96806,
},
["Acampamento do Bolyun: Ver Invisibilidade 01"] = {
65714,
},
["Acampamento do Bolyun: Ver Invisibilidade 02"] = {
65715,
},
["As correntes do coração: Ver Alavanca de Invisibilidade 1"] = {
65716,
},
["As correntes do coração: Ver Alavanca de Invisibilidade 2"] = {
65717,
},
["Escuridão Reforçada"] = {
65724,
},
["[DND] Explosion"] = {
65725,
},
["Invisibilidade do Assassino de Vale Gris"] = {
65726,
},
["Altar de Aessina: Mudança de Fase de Missão I"] = {
65727,
},
["Efeito de Portal: Península Fogo do Inferno, Aliança"] = {
65728,
},
["Efeito de Portal: Península Fogo do Inferno, Horda"] = {
65729,
},
["A resistência final: Missão Cumprida"] = {
65731,
},
["Altar de Aessina: Ver Invisibilidade 01"] = {
65732,
},
["A resistência final: Invisibilidade 01"] = {
65733,
},
["Cosmético – Fumaça de Ferraria (Torso)"] = {
65734,
},
["Dissimulação do Assassino"] = {
65736,
},
["Aura Simulada dos Óculos do Enguiço"] = {
65738,
},
["Raio de Detecção Élfica do Aziago"] = {
65739,
},
["Posicionar Estandarte dos Dente Sangrento"] = {
65740,
},
["Casebre Olho-d'Água: Ver Invis de Missão 1"] = {
65742,
},
["Upper Deck - Montaria Galinácea"] = {
65744,
},
["Caminho de Cenarius"] = {
65745,
174063,
211370,
},
["Luz Reforçada"] = {
65748,
},
["Evocar Guia de Tonga"] = {
65751,
},
["Olhos de Tonga"] = {
65753,
},
["[DND] Warbot Attack Aura"] = {
65755,
},
["O verdadeiro poder do bastão: Ver Invisibilidade 3 - Aliança"] = {
65756,
},
["O verdadeiro poder do bastão: Personagem Forçar Lançamento de Fofoca"] = {
65757,
},
["O verdadeiro poder do bastão: Invisibilidade de Missão 3"] = {
65758,
},
["Começar Você é uma Bomba!"] = {
65759,
},
["Evocar Retalhador Reprogramado"] = {
65760,
},
["Garras Extra Afiadas"] = {
65762,
},
["Evocar Espírito de Tonga"] = {
65763,
},
["Forçar Mestre Subir no Retalhador"] = {
65764,
},
["Torrente de Luz"] = {
65766,
109186,
114255,
128654,
176640,
176666,
1247200,
},
["Torrente Luminosa"] = {
65767,
1251616,
1251621,
},
["Torrente Sombria"] = {
65769,
155014,
155015,
155016,
155018,
197562,
197564,
197565,
250318,
250319,
250324,
254046,
254047,
254049,
254194,
254200,
254202,
254204,
260216,
270340,
270341,
361633,
1289595,
1289597,
1289598,
1289600,
1295603,
1295606,
},
["Evocar Guardião do Vale Gris 00"] = {
65770,
},
["Começar Missão do Pico Cabeça-de-trovão"] = {
65771,
},
["Crédito pela Missão do Pico Cabeça-de-trovão"] = {
65773,
},
["Escaravelho do Enxame"] = {
65774,
},
["Mandíbulas Encharcadas de Ácido"] = {
65775,
},
["Chiclete Cor-de-rosa"] = {
65780,
},
["Efeito do Chiclete Cor-de-rosa"] = {
65781,
},
["Criar Chiclete Cor-de-rosa"] = {
65782,
},
["Piñata de Ogro"] = {
65783,
},
["A Caminho"] = {
65784,
267879,
},
["Ejetar Todos os Passageiros Genérico"] = {
65785,
},
["Jogar Laminosserra"] = {
65786,
67212,
},
["Pilha de Doces"] = {
65788,
1262890,
},
["Bola de Luz Passivo"] = {
65794,
66312,
},
["Luz Desatada"] = {
65795,
68997,
68999,
177264,
264652,
264654,
334447,
},
["Bola da Escuridão Passivo"] = {
65796,
66314,
},
["Atordoar Retalhador"] = {
65803,
},
["Fixar Estandarte da Horda"] = {
65804,
248105,
},
["Evocar Arqueiros de Vale Gris 00"] = {
65805,
},
["Tiro do Arqueiro de Vale Gris"] = {
65806,
},
["Escuridão Desatada"] = {
65808,
405661,
},
["Efeito 2 da Essência da Luz"] = {
65811,
},
["Efeito de Chuva Estelar"] = {
65822,
},
["Evocar Arqueiros de Vale Gris 01"] = {
65823,
},
["Evocar Arqueiros de Vale Gris 02"] = {
65824,
},
["Clique Neutro do Estandarte do Aeroporto"] = {
65825,
},
["Clique Neutro do Estandarte das Docas"] = {
65826,
},
["Efeito 2 da Essência das Trevas"] = {
65827,
},
["Torrente de Velocidade"] = {
65828,
},
["Evocar Guardião do Vale Gris 01"] = {
65829,
},
["Evocar Arqueiros de Vale Gris 03"] = {
65830,
},
["Condição da Bomba: Excelente"] = {
65831,
65898,
},
["Condição da Bomba: 80%"] = {
65832,
},
["Condição da Bomba: 60%"] = {
65833,
},
["Condição da Bomba: 40%"] = {
65834,
},
["Condição da Bomba: Crítica"] = {
65835,
},
["Feitiço de Saída do Retalhador Reprogramado"] = {
65836,
},
["Chicote da Natureza"] = {
65837,
231454,
362934,
},
["Mestre Boneco 80%"] = {
65838,
},
["Mestre Boneco 60%"] = {
65839,
},
["Mestre Boneco 40%"] = {
65840,
},
["Mestre Boneco 20%"] = {
65841,
},
["Esporos Nojentos"] = {
65842,
},
["Evocar Arqueiros de Vale Gris 04"] = {
65844,
},
["Evocar Arqueiros de Vale Gris 05"] = {
65845,
},
["Evocar Guardião do Vale Gris 02"] = {
65846,
},
["Evocar Guardião do Vale Gris 03"] = {
65847,
},
["Evocar Guardião do Vale Gris 04"] = {
65848,
},
["Plantar Cultura de Fungos"] = {
65849,
},
["Evocar Arqueiros de Vale Gris 06"] = {
65850,
},
["Evocar Arqueiros de Vale Gris 07"] = {
65851,
},
["Evocar Guardião do Vale Gris 05"] = {
65852,
},
["Evocar Guardião do Vale Gris 06"] = {
65853,
},
["Nuvem de Insetos"] = {
65855,
83017,
114506,
114515,
118073,
125010,
165154,
182907,
210507,
215169,
247076,
353652,
415462,
},
["Escudo das Luzes"] = {
65858,
},
["Permafrio"] = {
65872,
65882,
66185,
66193,
68786,
70326,
86081,
86082,
207200,
341932,
341933,
372736,
372739,
421173,
461089,
},
["Auto-repulsão"] = {
65873,
},
["Escudo de Escuridão"] = {
65874,
117697,
219646,
1302825,
},
["Pacto das Gêmeas"] = {
65875,
65876,
},
["Poder das Gêmeas"] = {
65879,
65916,
},
["Armadilha Gélida"] = {
65880,
72215,
72216,
80018,
128951,
165769,
245459,
},
["Bomba de Cura"] = {
65886,
69361,
69554,
88394,
88395,
},
["Bomba de Conserto"] = {
65887,
},
["Evocar Arqueiros de Vale Gris 08"] = {
65888,
},
["Evocar Arqueiros de Vale Gris 09"] = {
65889,
},
["Evocar Arqueiros de Vale Gris 10"] = {
65890,
},
["Evocar Arqueiros de Vale Gris 11"] = {
65891,
},
["Evocar Arqueiros de Vale Gris 12"] = {
65892,
},
["Evocar Arqueiros de Vale Gris 13"] = {
65893,
},
["Evocar Guardião do Vale Gris 07"] = {
65894,
},
["Evocar Guardião do Vale Gris 08"] = {
65895,
},
["Evocar Guardião do Vale Gris 09"] = {
65896,
},
["Evocar Guardião do Vale Gris 10"] = {
65897,
},
["Mestre Boneco Curado"] = {
65899,
},
["Evocar Guardião do Vale Gris 11"] = {
65900,
},
["Evocar Guardião do Vale Gris 12"] = {
65901,
},
["Evocar Guardião do Vale Gris 13"] = {
65902,
},
["Evocar Guardião do Vale Gris 14"] = {
65903,
},
["Evocar Arqueiros de Vale Gris 14"] = {
65904,
},
["Evocar Arqueiros de Vale Gris 15"] = {
65905,
},
["Evocar Arqueiros de Vale Gris 16"] = {
65906,
},
["Evocar Guardião do Vale Gris 15"] = {
65907,
},
["Evocar Guardião do Vale Gris 16"] = {
65908,
},
["Evocar Guardião do Vale Gris 17"] = {
65909,
},
["Evocar Guardião do Vale Gris 18"] = {
65910,
},
["Ativar Habilidades do Veículo"] = {
65911,
},
["Luz da Lua"] = {
65912,
66164,
102479,
260478,
299283,
},
["Desativar Retalhador"] = {
65914,
281974,
},
["Remover Aura do Jogador"] = {
65915,
},
["Galo Mágico"] = {
65917,
66122,
66123,
66124,
},
["Espinhos Perseguidores"] = {
65920,
65921,
65922,
65923,
66169,
66170,
66181,
67470,
},
["Ataque Inexorável"] = {
65925,
253593,
253594,
253595,
253597,
278662,
278670,
281043,
},
["Atordoamento da Investida"] = {
65929,
},
["Voltar-se para jogador mais próximo 2"] = {
65933,
},
["Criatura – Expressão - Arroto"] = {
65937,
},
["Zoom 15"] = {
65942,
},
["Zoom 30"] = {
65944,
},
["Zoom 5"] = {
65945,
},
["Rapidez de Val'kyr"] = {
65949,
},
["Toque da Luz"] = {
65950,
125561,
385349,
385352,
385354,
},
["Evocar Canissangue de Guilnéas"] = {
65953,
},
["Experiência"] = {
65964,
180419,
225517,
255249,
347495,
347496,
347497,
347498,
347499,
357445,
357447,
357448,
362986,
372463,
372464,
372466,
372924,
373417,
373418,
373419,
373420,
386816,
1270182,
},
["Encolher + Medo"] = {
65965,
},
["Bam Megabomba: Atirando - Cosmético"] = {
65977,
},
["Arma de Labaredas"] = {
65979,
78150,
78273,
160098,
160099,
318038,
319778,
334294,
420257,
420281,
1265363,
},
["Submersão de Anub'arak"] = {
65981,
},
["Puxada da Maré"] = {
65984,
286991,
},
["Fingir de Morto Permanente (Raiz Silenciar Pacificar)"] = {
65985,
},
["Arma da Voragem"] = {
65986,
65988,
78152,
78153,
159513,
187880,
187881,
187890,
295547,
295548,
344179,
412692,
420263,
420266,
467442,
1219440,
},
["Destruição de Rebimboca"] = {
65996,
},
["Feitiço de Saída VOLUNTÁRIA"] = {
65999,
},
["Pessoas Teleportadas"] = {
66002,
},
["Mão da Proteção"] = {
66009,
87772,
150630,
151703,
460468,
463161,
463164,
},
["Talho Congelante"] = {
66012,
},
["Absorver Corrupção"] = {
66015,
},
["Explodir Mina do Retalhador"] = {
66016,
},
["Morte Explosiva"] = {
66022,
150218,
},
["Retalhador de Rede"] = {
66024,
},
["Aura da Morte Explosiva"] = {
66025,
},
["Queimar Rede"] = {
66026,
},
["Forçar Lançamento Vingança de Eluna"] = {
66027,
},
["Grunhinho"] = {
66030,
67370,
},
["Auto-Repulsão 5"] = {
66033,
105528,
117525,
301642,
399938,
},
["Destrancar Portão da Gruta de Ban'ethil"] = {
66039,
},
["Forçar Lançamento Evocar Canissangue de Guilnéas"] = {
66040,
},
["Vórtice de Luz"] = {
66046,
66048,
},
["Cosmético – Sopro de Fogo"] = {
66049,
},
["Lúpulo Fresco dos Anões"] = {
66050,
},
["Lúpulo Fresco dos Goblins"] = {
66051,
},
["Lúpulo Fresco de CervaFest"] = {
66052,
},
["Vórtice Negro"] = {
66058,
66059,
341363,
341461,
341523,
341524,
},
["Criatura Especial 2 Recarga de Boneco"] = {
66061,
},
["Agulhas Gêmeas"] = {
66069,
66075,
},
["Enredamento"] = {
66071,
170856,
247563,
},
["Bordoada das Gêmeas Val'kyren"] = {
66072,
66073,
},
["Efeito de Portal: Península Fogo do Inferno – Falha – Nível Muito Baixo"] = {
66074,
},
["Gatilho de Evocação de Munição"] = {
66077,
},
["Efeito de Evocação da Munição de Luz"] = {
66078,
},
["Aura de Guardiã Caçadora"] = {
66080,
},
["Efeito de Guardiã Caçadora"] = {
66082,
},
["Flechas de Raio"] = {
66083,
66084,
66085,
66095,
},
["Hipogrifo do Pacto de Prata"] = {
66087,
},
["Falcodrago de Fendessol"] = {
66088,
},
["Corcel Quel'dorei"] = {
66090,
},
["Falcostruz de Fendessol"] = {
66091,
},
["Morelita Cintilante"] = {
66096,
66101,
66102,
},
["Escoltando foguete: Evocar Sonda Goblin de Curto Alcance"] = {
66106,
},
["Efeito de Evocação da Munição das Trevas"] = {
66107,
},
["Pilotando Sonda Goblin de Curto Alcance"] = {
66108,
},
["Escoltando foguete: Impacto do Foguete"] = {
66110,
},
["Cosmetic - Sleep Zzz"] = {
66111,
145953,
222124,
246849,
246865,
257448,
266099,
302892,
308936,
327881,
330271,
425026,
425028,
425359,
},
["Mão da Liberdade"] = {
66115,
},
["Segurar Chave"] = {
66119,
},
["Criar Marca de Honra do Brado Guerreiro (Empate)"] = {
66126,
},
["Para o alto e avante!: Crédito pela Morte + Explosão"] = {
66127,
},
["Frenesi Aracnídeo"] = {
66128,
66129,
},
["Forçar Lançamento de Evocar Caçadora Sentinela"] = {
66130,
},
["Empatia Gêmea"] = {
66132,
66133,
},
["Cápsulas de Fuga Goblínicas: Evocar Controlador"] = {
66136,
},
["Cápsulas de Fuga Goblínicas: Evocar Sobrevivente Goblin Vivo"] = {
66137,
},
["Cápsulas de Fuga Goblínicas: Evocar Sobrevivente Goblin Morto"] = {
66138,
},
["Criatura – Ogro – Usar Chapéu de Pirata (DGK)"] = {
66139,
},
["Gatilho de Evocação da Munição de Luz"] = {
66140,
},
["Gatilho de Evocação da Munição das Trevas"] = {
66141,
},
["Macacos Atiradores de Bombas: Arremessar Bomba Cosmética"] = {
66142,
},
["Faça você mesmo: Marca do Gato - Érico"] = {
66146,
},
["Controlador de Munição Periódico"] = {
66149,
},
["Controlador de Munição Efeito de Evocar Periódico da Luz"] = {
66150,
},
["Controlador de Munição Efeito de Evocar Trevas"] = {
66151,
},
["Controlador de Munição Evocar Gatilho Periódico da Luz"] = {
66152,
},
["Controlador de Munição Evocar Gatilho Periódico das Trevas"] = {
66153,
},
["Criar Diagramas de Navio"] = {
66155,
},
["Defensor honorável"] = {
66157,
68652,
},
["Visualização da Água da Vingança de Eluna"] = {
66163,
},
["Plantar Mina Limpet"] = {
66165,
},
["Cancelar Vingança de Eluna"] = {
66166,
},
["Marionete Macabra"] = {
66175,
},
["Quebrar Algemas"] = {
66176,
},
["Runa Constante"] = {
66187,
},
["Golpe da Morte com a Mão Secundária"] = {
66188,
283547,
},
["Pré-golpe"] = {
66189,
},
["Gatilho de Ativação"] = {
66194,
},
["Golpe Gélido com a Mão Secundária"] = {
66196,
283530,
},
["Chama da Legião"] = {
66197,
66199,
66200,
66201,
66877,
184289,
184290,
457430,
457431,
},
["Obliterar com a Mão Secundária"] = {
66198,
283522,
1264083,
},
["Soar Trompa Sinalizadora Pirata"] = {
66204,
},
["Gatilho de Imunidade"] = {
66205,
},
["Nível"] = {
66208,
},
["Toque de Jaraxxus"] = {
66209,
},
["Maldição do Éter"] = {
66210,
66211,
},
["Insígnia do Lobo do Gelo"] = {
66213,
66214,
},
["Evocar Fogo em Árvore"] = {
66219,
66225,
},
["Temporizador do Aziago"] = {
66220,
},
["Reiniciar Aziago"] = {
66221,
},
["Crepitar"] = {
66222,
319125,
319717,
352780,
390302,
411568,
411569,
},
["Motim Concluído"] = {
66226,
},
["Ver Portal de Pilar de Fogo"] = {
66234,
},
["Incinerar Carne"] = {
66237,
66243,
},
["Teleporte: Campos do Torneio Argênteo"] = {
66238,
},
["Estandarte do Cruzado Argênteo"] = {
66241,
},
["Inferno Ardente"] = {
66242,
},
["Fragmentos de Pedregulho"] = {
66247,
},
["Trombada de Pedregulho"] = {
66249,
145519,
},
["Passe o Peru"] = {
66250,
},
["Erupção Infernal"] = {
66252,
66253,
66255,
66258,
100749,
207881,
207883,
207887,
211457,
248253,
410020,
411647,
},
["Evocar Ciclone de Fogo"] = {
66254,
},
["Canal do Olho"] = {
66256,
},
["Tiro com Arco"] = {
66257,
},
["Passe a Farofa"] = {
66259,
},
["Passe a Torta"] = {
66260,
},
["Passe os Mirtilos"] = {
66261,
},
["Passe as Batatas Doces"] = {
66262,
},
["Portal Etéreo"] = {
66263,
66264,
66269,
75136,
104625,
104648,
150795,
150796,
150797,
155062,
186951,
224363,
233246,
233247,
267217,
267218,
303980,
303981,
303982,
303986,
303987,
418544,
1245168,
1251809,
1251814,
1256205,
},
["Bombas de Cequatrum"] = {
66265,
},
["Aceleração Automática"] = {
66267,
},
["Posicionar Bomba de Cequatrum"] = {
66268,
},
["Plepalando Almadilha pla Laptor"] = {
66280,
},
["Aguilhão da Dor Torturante"] = {
66281,
66283,
66285,
66316,
68727,
},
["Glito Estlidente da Almadilha Laptor"] = {
66282,
},
["Encher a Almadilha pla Laptor"] = {
66286,
},
["Senhora da Dor Pilota Veículo"] = {
66287,
},
["Empanturrado de Peru"] = {
66291,
},
["Empanturrado de Batatas Doces"] = {
66292,
},
["Empanturrado de Farofa"] = {
66293,
},
["Empanturrado de Torta"] = {
66294,
},
["Empanturrado de Mirtilo"] = {
66295,
},
["Buzinar"] = {
66298,
},
["Rádio"] = {
66299,
},
["Manda ver!"] = {
66300,
},
["Dando um rolé com os mano: Carango - Repulsão"] = {
66301,
},
["Fantasia de Peregrino"] = {
66303,
},
["Chapéu do Peregrino"] = {
66304,
},
["Eletrocutor do Cinto de Mil-e-1-Utilidades Goblin"] = {
66306,
},
["Recém-acordado"] = {
66311,
},
["[DND] Spawn Grow"] = {
66321,
102754,
},
["Chute a gol: Evocar Asa da Morte"] = {
66322,
},
["Toca Nerubiana"] = {
66324,
},
["Efeito da Bordoada do Lorde Jaraxxus"] = {
66326,
},
["Bordoada do Lorde Jaraxxus"] = {
66327,
},
["Mandar Evento Local 21959 para Aranha das Torres de Pedra"] = {
66329,
},
["Pisada Atordoante"] = {
66330,
},
["Entocador Nerubiano"] = {
66332,
66333,
},
["Beijo da Amante"] = {
66334,
66335,
66336,
66359,
66425,
},
["Olho-de-zul Régio"] = {
66338,
},
["Evocar Escaravelho"] = {
66339,
66340,
310660,
},
["Salto para Mão"] = {
66342,
},
["Espectador - Forçar Vozerio"] = {
66345,
66348,
66349,
66350,
66352,
66353,
66354,
66355,
66356,
66357,
},
["Galhardete de Luaprata"] = {
66360,
},
["Galhardete da Cruzada Argêntea"] = {
66361,
},
["Galhardete da Exodar"] = {
66362,
},
["Galhardete de Altaforja"] = {
66363,
},
["Galhardete da Lâmina de Ébano"] = {
66364,
},
["Galhardete da Cidade Baixa"] = {
66365,
},
["Galhardete de Gnomeregan"] = {
66366,
},
["Galhardete de Ventobravo"] = {
66367,
},
["Galhardete de Darnassus"] = {
66368,
},
["Galhardete de Orgrimmar"] = {
66369,
},
["Galhardete do Penhasco do Trovão"] = {
66370,
},
["Galhardete de Sen'jin"] = {
66371,
},
["[DND] Pass The Cranberries Achievement"] = {
66372,
},
["[DND] Pass The Turkey Achievement"] = {
66373,
},
["[DND] Pass The Pie Achievement"] = {
66374,
},
["[DND] Pass The Stuffing Achievement"] = {
66375,
},
["[DND] Pass The Sweet Potatoes Achievement"] = {
66376,
},
["Golpe Shivânico"] = {
66378,
},
["[DND] Argent Raid - Spectator - Force Response - Salute"] = {
66382,
66383,
},
["[DND] Argent Raid - Spectator - Force Response - Cheer"] = {
66384,
66385,
},
["[DND] Argent Raid - Spectator - Force Response - Rude"] = {
66386,
66387,
},
["Ler Ritos Finais"] = {
66390,
},
["Espectador - FX - Gatilho - Fogos de Artifício - Orc"] = {
66391,
},
["Carango"] = {
66392,
},
["Dando um rolé com os mano: Evocar Carango"] = {
66393,
},
["Raide Argênteo - Fogos de Artifício - Vermelho"] = {
66400,
},
["Espectador - FX - Gatilho - Fogos de Artifício - Humano"] = {
66401,
},
["Raide Argênteo - Fogos de Artifício - Azul"] = {
66402,
},
["Dando um rolé com os mano: Invisibilidade 01 - \"Reco-reco\""] = {
66403,
},
["Dando um rolé com os mano: Invisibilidade 02 - \"Bolão\""] = {
66404,
},
["Dando um rolé com os mano: Invisibilidade 03 - \"Azeitona\""] = {
66405,
},
["Nevolado!"] = {
66406,
},
["Batedor"] = {
66408,
145148,
168430,
},
["Raide Argênteo - Espectador - Mestre - FX - Fogos de Artifício"] = {
66409,
},
["Raide Argênteo - Espectador - Mestre - FX - Incentivo"] = {
66410,
},
["Evocar Tualiq Proxy"] = {
66411,
},
["Evocar Espírito de Tualiq"] = {
66412,
},
["Evocar Grifo do Torneio Argênteo"] = {
66413,
},
["Aura Periódica Ataque-me"] = {
66416,
96781,
115599,
154970,
156403,
},
["Raide Argênteo - Espectador - Mestre - FX - Saudação"] = {
66417,
},
["Raide Argênteo - Espectador - Mestre - FX - Vaia"] = {
66420,
},
["Deixa para Ataque-me"] = {
66421,
96780,
115598,
154969,
156402,
},
["Raide Argênteo - Espectador - Mestre - FX - Vozerio"] = {
66423,
66457,
66677,
},
["Acabou de Montar"] = {
66424,
96809,
115633,
374991,
},
["Atacante Partiu"] = {
66426,
96779,
115634,
},
["Olho-de-zul Estável"] = {
66428,
},
["Olho-de-zul Ligeiro"] = {
66429,
},
["Olho-de-zul Serrilhado"] = {
66431,
},
["Medolita Eterna"] = {
66432,
},
["Olho-de-zul Vigoroso"] = {
66434,
},
["Olho-de-zul Fumê"] = {
66435,
},
["Olho-de-zul Relampejante"] = {
66439,
},
["Olho-de-zul Radiante"] = {
66441,
},
["Olho-de-zul Energizado"] = {
66442,
},
["Olho-de-zul Estilhaçado"] = {
66443,
},
["Olho-de-zul Turvo"] = {
66445,
},
["Rubi Cardinal Brilhante"] = {
66446,
},
["Rubi Cardinal Vistoso"] = {
66447,
},
["Rubi Cardinal Delicado"] = {
66448,
},
["Rubi Cardinal Exato"] = {
66450,
},
["Âmbar-do-rei Sutil"] = {
66452,
},
["Rubi Cardinal Dardejante"] = {
66453,
},
["Raide Argênteo - Espectador - Mestre - FX - Confetes"] = {
66460,
},
["Raide Argênteo - Espectador - Mestre - FX - Aleatório"] = {
66461,
},
["Lançar Rede"] = {
66474,
133308,
274502,
298559,
343565,
373484,
374860,
385850,
385851,
390883,
390888,
399228,
401380,
},
["Jogador em Montaria Voadora de Torneio"] = {
66475,
},
["Banquete Abundante"] = {
66476,
66486,
},
["Banquete"] = {
66477,
115642,
115643,
133493,
159953,
159954,
160744,
175216,
201599,
201600,
207073,
236497,
236574,
236575,
259451,
259459,
289535,
290464,
297058,
298777,
300661,
300663,
308457,
308460,
313309,
313312,
377897,
417308,
437093,
450523,
451937,
455403,
455404,
1217217,
1217241,
1217247,
1217252,
1262511,
1269223,
},
["Evocar Espoliador Forjado em Tempestade"] = {
66491,
},
["Máquina Toupeira Forjada em Tempestade"] = {
66492,
},
["Inferno Vil"] = {
66495,
66496,
189813,
189814,
189815,
213860,
213861,
213862,
371761,
371762,
1223720,
1223725,
1225567,
1228238,
1228242,
1228243,
1228278,
1233007,
1233008,
1233009,
1233010,
1239260,
1239269,
1245384,
},
["Zircônio Majestoso Maciço"] = {
66497,
},
["Zircônio Majestoso Rutilante"] = {
66498,
},
["Zircônio Majestoso Tempestuoso"] = {
66499,
},
["Zircônio Majestoso Rígido"] = {
66501,
},
["Âmbar-do-rei Liso"] = {
66502,
},
["Âmbar-do-rei Místico"] = {
66505,
},
["Âmbar-do-rei Veloz"] = {
66506,
},
["Contagem de Aparecimento do Kraken"] = {
66507,
},
["Reiniciar Limpeza"] = {
66508,
},
["Evocar Yormungar do Abismo"] = {
66510,
},
["Batucar Tambor"] = {
66512,
},
["Gatilho de Inferno Vil"] = {
66517,
},
["Canhão da Aeronau"] = {
66518,
66529,
66655,
},
["Tigre de Jade"] = {
66520,
},
["Ver Montes de Neve da Aliança"] = {
66522,
},
["Ver Montes de Neve da Horda"] = {
66523,
},
["Abrir Jaula Preta"] = {
66531,
},
["Choque Vil"] = {
66533,
187459,
220187,
222265,
238645,
242730,
},
["Foguete Incendiário"] = {
66541,
66542,
246445,
246446,
273727,
273728,
},
["Evocar Memória"] = {
66543,
66545,
66691,
66692,
66694,
66695,
66696,
66697,
66698,
66699,
66700,
66701,
66702,
66703,
66704,
66705,
66706,
66707,
66708,
66709,
66710,
66711,
66712,
66713,
66714,
66715,
},
["Aura Amarela"] = {
66544,
344829,
},
["Confessar"] = {
66547,
66680,
233652,
233679,
234364,
},
["Pesadelo Lúcido"] = {
66552,
96757,
183404,
200243,
210068,
221057,
247402,
313274,
1253461,
1253462,
1253488,
1253491,
1254168,
},
["Medolita Soberana"] = {
66554,
},
["Medolita Purificada"] = {
66556,
},
["Medolita Cambiante"] = {
66557,
},
["Medolita do Defensor"] = {
66560,
},
["Medolita do Guardião"] = {
66561,
},
["Medolita Misteriosa"] = {
66562,
},
["Ametrina Inscrita"] = {
66567,
},
["Ametrina Mortal"] = {
66568,
},
["Ametrina Potente"] = {
66569,
},
["Medolita Velada"] = {
66570,
},
["Ametrina Obstinada"] = {
66571,
},
["Medolita Cinzelada"] = {
66572,
},
["Medolita Irisada"] = {
66573,
},
["Ametrina Temerária"] = {
66574,
},
["Medolita Precisa"] = {
66576,
},
["Ametrina do Campeão"] = {
66579,
},
["Ametrina Impávida"] = {
66581,
},
["Ametrina Resplandecente"] = {
66582,
},
["Ametrina Tenaz"] = {
66583,
},
["Ametrina Hábil"] = {
66584,
},
["Ametrina Luzidia"] = {
66585,
},
["Ametrina Resoluta"] = {
66586,
},
["Criar Item – Óculos da Visão Cervejárica"] = {
66592,
},
["Dando um rolé com os mano: Evocar Reco-reco"] = {
66597,
},
["Explosão do Dente na Morte do Kraken"] = {
66598,
},
["Dando um rolé com os mano: Evocar Bolão"] = {
66599,
},
["Dando um rolé com os mano: Evocar Azeitona"] = {
66600,
},
["Aura Azul"] = {
66601,
103053,
1216797,
},
["Aura Vermelha"] = {
66602,
1216796,
},
["Aparência do PNJ de Fofoca – Todos, Espectador do Raide Argênteo, Cruzado"] = {
66603,
},
["Bucaneiro de Borraquilha"] = {
66606,
70016,
70065,
},
["Raide Argênteo - Espectador - Galhardete do PNJ"] = {
66608,
},
["Dando um rolé com os mano: Carango - Feitiço de Repulsão"] = {
66611,
},
["Sombras do Passado"] = {
66619,
},
["Ferimentos Antigos"] = {
66620,
},
["Evocar o Chamabruma"] = {
66621,
},
["Aura de Nuvem"] = {
66625,
},
["Clique no Portal da Belonave da Aliança"] = {
66629,
},
["Portal da Belonave da Aliança"] = {
66630,
66634,
},
["Raiva Crescente"] = {
66636,
121246,
136323,
136324,
333069,
342728,
451033,
},
["Portal da Belonave da Horda"] = {
66637,
66640,
},
["Clique do Portal da Belonave da Horda"] = {
66638,
},
["Bater na Porta"] = {
66639,
},
["Trompa de Guerra Kvaldir"] = {
66642,
},
["Dando um rolé com os mano: Reevocar Reco-reco"] = {
66644,
},
["Dando um rolé com os mano: Reevocar Bolão"] = {
66645,
},
["Dando um rolé com os mano: Reevocar Azeitona"] = {
66646,
},
["Masmorra Argêntea - Evocar Campeão - 01"] = {
66654,
},
["Transmutar: Ametrina"] = {
66658,
66891,
},
["Transmutar: Rubi Cardinal"] = {
66659,
66887,
},
["Transmutar: Âmbar-do-rei"] = {
66660,
66892,
},
["Exibir Estandarte Capturado"] = {
66661,
},
["Transmutar: Medolita"] = {
66662,
66890,
},
["Transmutar: Zircônio Majestoso"] = {
66663,
66888,
},
["Transmutar: Olho-de-zul"] = {
66664,
66784,
},
["Sopro Ardente"] = {
66665,
66670,
166040,
166041,
233163,
294914,
294915,
316781,
382566,
392091,
392390,
},
["Bomba de Cequatrum Enorme"] = {
66669,
},
["Masmorra Argêntea - Evocar Campeão - 02"] = {
66671,
},
["Impacto da Bomba de Cequatrum Enorme"] = {
66672,
},
["Masmorra Argêntea - Evocar Campeão - 03"] = {
66673,
},
["Posicionar Bomba de Cequatrum Enorme"] = {
66674,
},
["Efeito de Desaparecimento de Memória"] = {
66675,
},
["Brasa Flamejante"] = {
66681,
66682,
66684,
66690,
},
["Impacto Colossal"] = {
66683,
76895,
88253,
88287,
182359,
235581,
271832,
342911,
},
["Clique Neutro do Estandarte da Pedreira"] = {
66686,
},
["Clique Neutro do Estandarte da Plataforma de Petróleo"] = {
66687,
},
["Sopro Ártico"] = {
66688,
66689,
72847,
72848,
},
["Raide Argênteo - ARAUTO - Anunciar Jogador"] = {
66716,
},
["Kraken Spear Quest Credit"] = {
66717,
},
["Raide Argênteo - ARAUTO - Pulso"] = {
66718,
},
["Bênção da Paz"] = {
66719,
},
["Fúria Ardente"] = {
66721,
66895,
112793,
115993,
147703,
195813,
390404,
417561,
417633,
},
["Ovos novos: Evocar Ovos de Raptor Espinhoso - Mestre"] = {
66723,
},
["Espoleta Dirigindo"] = {
66724,
},
["Punhos Meteóricos"] = {
66725,
66765,
66808,
66809,
},
["Ovos novos: Evocar Ovos de Raptor Espinhoso"] = {
66726,
},
["Cocori-BUM: Efeito de Saque do Frango Selvagem"] = {
66727,
},
["Pula, pirata!: Disparar Canhão - Efeito"] = {
66728,
},
["Giro de 360"] = {
66730,
},
["Queimadura do Gelo"] = {
66731,
431103,
},
["Evocar Kvaldir Irritado"] = {
66737,
},
["Evocar Tubarão-anequim do Mar do Norte"] = {
66738,
},
["Evocar Tubarão-raposo do Mar do Norte"] = {
66739,
},
["Evocar Tubarão-azul do Mar do Norte"] = {
66740,
},
["Jogar Isca na Água"] = {
66741,
451878,
456116,
},
["Pegar Isca"] = {
66742,
},
["Explosão de Gelo"] = {
66743,
69168,
69169,
161816,
206921,
224692,
381588,
1313450,
},
["Fazer Jogador Destruir Totens"] = {
66744,
},
["Summon Frost Burst Bunny"] = {
66746,
},
["Totem da Harmonia Telúrica"] = {
66747,
},
["Aura de Queimadura do Gelo"] = {
66748,
},
["Solo Gelado"] = {
66757,
},
["Estupor Atordoante"] = {
66758,
},
["Escudo do Cavaleiro Negro"] = {
66763,
},
["Boneco de Raio de Olho Gélido 1"] = {
66764,
},
["Mágica Liberta"] = {
66769,
93556,
204204,
},
["Cabeçada Feroz"] = {
66770,
},
["Tremer Câmera Terremoto"] = {
66772,
73238,
248719,
},
["Fazer Jogador Evocar Retalhador"] = {
66775,
},
["Reprogramando"] = {
66778,
},
["O novo você: Criar Paçoquinhas"] = {
66779,
},
["O novo você: Criar Balangandã Brilhoso"] = {
66780,
},
["O novo você: Criar Roupa Nova Estilosa"] = {
66781,
},
["O novo você: Criar Óculos Maneiros"] = {
66782,
},
["Crédito do Túmulo do Cavaleiro Negro"] = {
66785,
},
["Pilotar um Retalhador"] = {
66787,
},
["Cuspidela de Fogo"] = {
66796,
70356,
},
["Empurrão da Morte"] = {
66797,
},
["Descanso da Morte"] = {
66798,
67731,
67745,
},
["[DND] Argent Dungeon - Attack Herald - 03 - Feign Death"] = {
66804,
},
["Argent Raid - Spectator - Master - FX - Bunny - Random Target, Spell"] = {
66810,
},
["Serra Circular"] = {
66811,
83825,
130778,
284158,
},
["Argent Raid - Spectator - Master - FX - Bunny Aura - Random Target, Spell"] = {
66812,
},
["Cuspidela Acidífera"] = {
66818,
66819,
166381,
166382,
},
["Vômito Derretido"] = {
66820,
66821,
98032,
98043,
99583,
99584,
387960,
},
["Evocar Francoatirador"] = {
66822,
},
["Toxina Paralisante"] = {
66823,
305974,
},
["Mordida Paralisante"] = {
66824,
162986,
},
["Portal Arcano"] = {
66827,
215317,
215654,
215684,
215696,
215700,
215888,
215889,
215890,
215893,
215895,
305030,
387427,
387452,
387463,
387465,
387487,
387501,
400934,
},
["Super Controlador de Feitiço"] = {
66829,
},
["Evocar Worgen Voraz"] = {
66836,
},
["Chamado dos Elementos"] = {
66842,
89631,
147815,
172830,
267060,
383011,
},
["Chamado dos Antepassados"] = {
66843,
443450,
445624,
447206,
447244,
449468,
450511,
451031,
451137,
467646,
1238269,
},
["Chamado dos Espíritos"] = {
66844,
},
["Cavalo de Guerra Descarnado Ocre"] = {
66846,
},
["Sabre-da-aurora Listrado"] = {
66847,
},
["Evocar Worgen Voraz (Lado Alternativo)"] = {
66849,
},
["Deixa para Ativar Lâminas"] = {
66852,
},
["Prisão de Guilnéas – Periodic Dummy"] = {
66853,
},
["Acompanhando de perto: Evocar Petramagus Trogg de Pedra"] = {
66854,
},
["Ver Montes de Neve da Aliança 2"] = {
66855,
},
["Canalizar Evocação de Kraken"] = {
66857,
},
["Chute a gol: Ataque do Asa da Morte"] = {
66858,
},
["Deixa para Início de Missão"] = {
66859,
66898,
66939,
},
["Salto Energético"] = {
66860,
},
["Forçar Lançamento de Salto Energético"] = {
66861,
},
["Resplendor"] = {
66862,
66935,
90311,
126640,
129981,
129982,
414307,
414308,
414309,
443534,
454785,
455393,
1226805,
1226806,
1282458,
1296323,
1296324,
1296325,
1296326,
1296327,
1296328,
1296331,
1296332,
1296333,
1296334,
1296361,
1296362,
1296363,
1296398,
1333182,
},
["Lançar Lâmina"] = {
66868,
},
["Bile Incandescente"] = {
66869,
66870,
66879,
239523,
270280,
289484,
329424,
1294163,
1294177,
1294178,
1294182,
1294185,
1294187,
1294191,
1294192,
1295950,
},
["Poça de Visco"] = {
66881,
66882,
66883,
223571,
223574,
223601,
226205,
},
["Fase de Missão - Defenda os portões"] = {
66886,
},
["Lançador de Granadas"] = {
66893,
280359,
280361,
280362,
},
["Periódico da Prisão de Guilnéas"] = {
66894,
},
["Dano de Granada"] = {
66896,
},
["Deixa para Ativar Granadas"] = {
66897,
},
["Clique do Portal da Belonave"] = {
66899,
131469,
131603,
346250,
},
["Spray Paralisante"] = {
66901,
},
["Spray Incandescente"] = {
66902,
},
["Corcel Argênteo"] = {
66906,
},
["Cavalo de Guerra Argênteo"] = {
66907,
67466,
},
["Conjunto Incrível de Festa"] = {
66908,
},
["Borbulhante"] = {
66909,
75042,
168831,
301975,
415131,
424674,
},
["Balde"] = {
66910,
75044,
93236,
},
["Dançar"] = {
66911,
75046,
146573,
195831,
241843,
433086,
1266758,
},
["Tira-gostos"] = {
66913,
75050,
},
["Guilnéas – Missão – Forçar Lançamento do Periódico da Prisão de Guilnéas"] = {
66914,
},
["Por um Triz Completo"] = {
66915,
},
["Convidado Feliz"] = {
66916,
},
["A alma da festa: Fogos de Artifício - Azuis"] = {
66917,
},
["A alma da festa: Fogos de Artifício - Verdes"] = {
66918,
},
["A alma da festa: Fogos de Artifício - Vermelhos"] = {
66919,
},
["Filhote de Pelenoso Surgindo"] = {
66924,
},
["Evocar Worgen Voraz (Lado Alternativo 2)"] = {
66925,
},
["Verificação de Aparecimento de Raptor Pelenoso"] = {
66926,
},
["A alma da festa: Roupa - Feminina"] = {
66927,
},
["A alma da festa: Roupa - Masculina"] = {
66928,
},
["A alma da festa: Paparazzi"] = {
66929,
},
["A alma da festa: Evocar Globo Espelhado"] = {
66930,
},
["A alma da festa: Evocar Balde"] = {
66931,
},
["Remover Aura"] = {
66932,
154357,
156202,
},
["Deixa para Ativar Cura"] = {
66938,
},
["Verificar Estado do Recrutador"] = {
66942,
96109,
},
["Verificar Recrutador Periódico"] = {
66943,
96021,
},
["Golpe Acidífero"] = {
66954,
},
["Clique Neutro no Estandarte da Bastilha da Aliança"] = {
66955,
},
["Clique Neutro do Estandarte da Bastilha da Horda"] = {
66957,
},
["Terreno Tormentoso Visual"] = {
66969,
68302,
},
["A alma da festa: Roupa - Secundária"] = {
66985,
},
["Masmorra Argêntea - Obter Contagem de Jogadores"] = {
66986,
},
["Capacete de Pigmeu"] = {
66987,
},
["Fase de Missão - Aura da Vitória"] = {
66993,
},
["Explosão do Dente na Morte do Kraken - Criar Dente"] = {
66994,
},
["Só no sapatinho: Raio para Mão Direita"] = {
66999,
},
["Evocar Cavalo de Crowley"] = {
67001,
82992,
},
["Iniciar Evocação de Crowley"] = {
67002,
},
["Evocar Crowley (Montado)"] = {
67003,
},
["Evocar Força de Crowley"] = {
67004,
},
["Evocar Vulto"] = {
67005,
356071,
356072,
},
["Bug de Roubo de Feitiço"] = {
67007,
},
["Frasco do Norte"] = {
67019,
},
["Lançar Coquetel Superexplosivo"] = {
67020,
},
["Carregando um Goblin"] = {
67032,
69619,
91695,
},
["Completar Missão Diária da Ilha da Conquista"] = {
67033,
},
["Gatilho 1"] = {
67036,
},
["Argent Squire/Gruntling - Mounting Check - Aura"] = {
67039,
},
["Canal do Ritualista das Trevas"] = {
67040,
},
["Cem anos de perdão: Criar Mercadoria Roubada"] = {
67041,
},
["Pegar ou Tacar"] = {
67053,
},
["Aura de Cavalgar a Montaria do Furien"] = {
67054,
},
["Evocar Montaria do Furien"] = {
67055,
},
["Conceder Pônei Argênteo"] = {
67056,
},
["Forçar Mestre a Cavalgar a Montaria do Furien"] = {
67058,
},
["Cavalgar a Montaria do Furien"] = {
67062,
},
["Veste Real Mortaluna"] = {
67064,
67144,
},
["Braçadeiras Reais Mortaluna"] = {
67065,
67147,
},
["Veste de Merlin"] = {
67066,
67146,
},
["Braçadeiras Adornadas do Teurgo"] = {
67079,
67145,
},
["Peitoral Nerubiano Enfeitiçado"] = {
67080,
67136,
},
["Braçadeiras de Quitina Preta"] = {
67081,
67137,
},
["Peitoral de Escama de Dragão do Cruzado"] = {
67082,
67138,
},
["Braçadeiras de Escama de Dragão do Cruzado"] = {
67083,
67143,
},
["Vestes do Eclipse Lunar"] = {
67084,
67140,
},
["Guarda-braços Umbraluna"] = {
67085,
67141,
},
["Carapaça da Ruína do Cavaleiro"] = {
67086,
67142,
},
["Braçadeiras da Morte Rápida"] = {
67087,
67139,
},
["Peitoral do Cavaleiro Branco"] = {
67091,
67130,
},
["Quebra-lâminas de Saronita"] = {
67092,
67131,
},
["Couraça de Titânio"] = {
67093,
67132,
},
["Guarda-punhos Espiculados de Titânio"] = {
67094,
67133,
},
["Peitoral Forjado em Sol"] = {
67095,
67134,
},
["Braçadeiras Forjadas em Sol"] = {
67096,
67135,
},
["Cosmético – Imolação (Área)"] = {
67112,
},
["Item - Bônus 2P Corpo a Corpo de Cavaleiro da Morte T9"] = {
67115,
},
["Poder Profano"] = {
67117,
69167,
91107,
93686,
93730,
316977,
316978,
1250742,
},
["Item - Bônus 4P Corpo a Corpo de Cavaleiro da Morte T9"] = {
67118,
},
["Item - Bônus 2P de Tanque de Cavaleiro da Morte T9"] = {
67119,
},
["Item - Bônus 4P de Tanque de Cavaleiro da Morte T9"] = {
67120,
},
["Item - Bônus 2P Feral de Druida T9"] = {
67121,
},
["Efeito de Fogos de Artifício 1"] = {
67122,
},
["Item - Bônus 4P Feral de Druida T9"] = {
67123,
},
["Fogos de Artifício dos Explosivos 2"] = {
67124,
},
["Item - Bônus 2P de Equilíbrio de Druida T9 (Fogo Lunar)"] = {
67125,
},
["Item - Bônus 4P de Equilíbrio de Druida T9 (Fogo Estelar)"] = {
67126,
},
["Item - Druida T9 Restauração 2P Bônus (Toque de Cura)"] = {
67127,
},
["Item - Bônus 4P de Restauração de Druida T9 (Rejuvenescer)"] = {
67128,
},
["Item - Bônus 2P de Caçador T9"] = {
67150,
},
["Item - Bônus 4P de Caçador T9 (Tiro Firme)"] = {
67151,
},
["Item - Bônus Mago T9 2P"] = {
67164,
},
["Item - Bônus Mago T9 4P (Bola de Fogo, Seta de Gelo, Seta de Fogofrio e Impacto Arcano)"] = {
67185,
},
["Item - Paladino T9 Tanque 2P Bônus"] = {
67186,
},
["Item - Paladino T9 Tanque 4P Bônus"] = {
67187,
},
["Item - Paladino T9 Retribuição 2P Bônus (Vingança Íntegra)"] = {
67188,
},
["Item - Paladin T9 Retribution 4P Bonus (Judgment)"] = {
67189,
},
["Item - Bônus 2P Paladino T9 Sagrado (Ira Vingativa)"] = {
67190,
},
["Item - Paladino T9 Sagrado 4P Bônus (Clarão de Luz)"] = {
67191,
},
["Item - Sacerdote T9 Sombras 2P Bônus (Toque Vampírico)"] = {
67193,
},
["Fonte de Luz"] = {
67194,
71864,
71866,
102405,
126135,
126141,
243532,
372835,
372838,
439820,
440616,
},
["Salva de Lâminas"] = {
67195,
67199,
67200,
77744,
77745,
77751,
142135,
142136,
142137,
148962,
148963,
214164,
214165,
214166,
325056,
325057,
325058,
325074,
325082,
329103,
},
["Chuva de Luz"] = {
67196,
67197,
102406,
102407,
125604,
},
["Item - Sacerdote T9 Sombras 4P Bônus (Açoite Mental)"] = {
67198,
},
["Item - Sacerdote T9 Cura 2P Bônus (Prece da Recomposição)"] = {
67201,
},
["Item - Sacerdote T9 Cura 4P Bônus (Égide Divina e Renovação Potencializada)"] = {
67202,
},
["Item - Ladino T9 2P Bônus (Ruptura)"] = {
67209,
},
["Item - Ladino T9 4P Bônus (Hemorragia, Golpe Sinistro, Punhalada pelas Costas, Mutilar)"] = {
67211,
},
["Soco Explosivo"] = {
67219,
},
["Item - Shaman T9 Enhancement 2P Bonus (Stormstrike)"] = {
67220,
},
["Item - Xamã T9 Aperfeiçoamento 4P Bônus (Ataque da Tempestade)"] = {
67221,
},
["Item - Xamã T9 Restauração 2P Bônus (Contracorrente)"] = {
67225,
},
["Item - Xamã T9 Restauração 4P Bônus (Cura Encadeada)"] = {
67226,
},
["Item - Xamã T9 Elemental 2P Bônus (Choque Flamejante)"] = {
67227,
},
["Item - Xamã T9 Elemental 4P Bônus (Estouro de Lava)"] = {
67228,
},
["Item – Bruxo T9 2P Bônus"] = {
67230,
},
["Item – Bruxo T9 4P Bônus (Imolação, Corrupção e Agonia Instável)"] = {
67231,
},
["Brincando"] = {
67232,
419974,
423134,
465639,
},
["Rajada de Pancadas"] = {
67233,
76729,
76730,
},
["Item – Guerreiro T9 Corpo a Corpo 2P Bônus (Postura de Berserker e Postura de Batalha)"] = {
67234,
},
["Luz Fulgurante"] = {
67247,
67254,
413403,
},
["Desenraizar"] = {
67252,
},
["Criar a Chave do Castelo Violeta"] = {
67253,
},
["Meditação Final"] = {
67255,
},
["Item – Guerreiro T9 Corpo a Corpo 4P Bônus (Bônus de Crít)"] = {
67268,
},
["Item – Guerreiro T9 Tanque 2P Bônus (Provocar)"] = {
67269,
},
["Item – Guerreiro T9 Tanque 4P Bônus (Levantar Escudo)"] = {
67273,
},
["Evocar Montaria do Furien II"] = {
67277,
},
["Efeito de Canhão Rebelde"] = {
67278,
},
["Canhão Rebelde"] = {
67279,
},
["Arremesso de Adaga"] = {
67280,
177093,
272379,
369781,
},
["Suicide Dummy Spell"] = {
67285,
},
["Dentro da Mina Aberta"] = {
67286,
},
["Notificar Explosivos"] = {
67287,
},
["Aura de Evocar Falcodrago II"] = {
67293,
},
["Deixa de Atire em Mim"] = {
67294,
},
["Masmorra Argêntea - Evocar Onda de Serventes do Campeão"] = {
67295,
},
["Incêndio no Barco"] = {
67302,
},
["Forçar Mestre a Cavalgar a Montaria do Furien II"] = {
67321,
},
["Soldador de Raios Goblínico"] = {
67324,
67325,
67326,
},
["Cansado"] = {
67334,
67401,
68852,
283321,
1287968,
},
["Teleporte de Queda na Belonave"] = {
67335,
},
["Serpe Gélida do Gladiador Implacável"] = {
67336,
},
["Crédito pela Morte da Catedral de Eluna"] = {
67342,
},
["Crédito pela Morte do Templo de Eluna"] = {
67343,
},
["Crédito pela Morte do Santuário de Eluna"] = {
67344,
},
["Masmorra Argêntea - Campeão - Seletor de Galhardete de PNJ"] = {
67347,
},
["Permanecer Parado"] = {
67348,
},
["Atingido"] = {
67349,
321859,
},
["Evocar Josiah"] = {
67350,
},
["Bônus Falso de Raio Ocular Focalizado"] = {
67351,
},
["Forçar Lançamento Evocar Josiah"] = {
67352,
},
["Puxa-para"] = {
67357,
99020,
},
["Incêndio na Porta"] = {
67359,
},
["Recarnificação"] = {
67362,
},
["Rifle Gauss C-14"] = {
67366,
},
["Recarnificado"] = {
67367,
},
["Tarefa no Banco"] = {
67368,
68849,
},
["Concentração do Grunhinho"] = {
67369,
},
["Coletar Pirita"] = {
67372,
},
["Escudeiro Cansado"] = {
67374,
},
["Carteiro Escudeiro"] = {
67376,
},
["Escudeiro Comprador"] = {
67377,
},
["Ejetar Passageiro"] = {
67393,
78643,
},
["Masmorra Argêntea - Evocar Chefe 4"] = {
67396,
},
["Investida Zergnídea"] = {
67397,
1224657,
1224666,
1224667,
},
["Periódico do Zergnídeo"] = {
67398,
1224658,
1224660,
1224664,
},
["Zergnídeo Passivo"] = {
67399,
1224659,
1224661,
1224663,
},
["Ataque Zergnídeo"] = {
67400,
1224656,
1224665,
},
["Espremer Melões"] = {
67402,
},
["Reflexo de Eluna"] = {
67404,
68708,
},
["Crédito pela Morte do Palácio de Eluna"] = {
67405,
},
["Invisibilidade da Discípula de Eluna Q1"] = {
67406,
},
["Tocaieiro Dentessangue – Salto"] = {
67408,
},
["Vórtice Tênue"] = {
67409,
},
["Evocar Vórtice Tênue"] = {
67410,
},
["Sifonar Espíritos"] = {
67411,
1239739,
1239740,
1299316,
1299317,
},
["Vórtice dos Ventos"] = {
67412,
},
["Dartinho"] = {
67413,
},
["Raptinho Anormal"] = {
67414,
},
["Raptinho de Gundrak"] = {
67415,
},
["Raptinho Saltitante"] = {
67416,
},
["Raptinho Obsidiano"] = {
67417,
},
["Ravassaurinho"] = {
67418,
},
["Raptinho Rasgaqueixo"] = {
67419,
},
["Raptinho Razzashi"] = {
67420,
},
["Vórtice Tempestuoso"] = {
67421,
},
["Vórtice Tumultuoso"] = {
67422,
},
["Vórtice Jorrante"] = {
67423,
},
["Vórtice Fervente"] = {
67425,
},
["Pulo do Raptinho Saltitante"] = {
67427,
},
["Raptinho Saltitante Periódico"] = {
67428,
},
["Passeio do Raptinho Saltitante"] = {
67429,
},
["Pulo do Raptinho Saltitante para o Mestre"] = {
67430,
},
["Crédito pela Morte da Missão"] = {
67431,
},
["Criar Gema do Vórtice"] = {
67432,
},
["Cápsulas de Fuga Goblínicas: Aura de Controlador do Príncipe Mercador"] = {
67433,
},
["Coleira"] = {
67434,
75237,
234094,
240111,
},
["Boné Engenhoso para Enganar Patetas de Roberto"] = {
67435,
},
["Sabotagem de Explosivos"] = {
67438,
},
["Limpeza de Lingote de Ferro"] = {
67464,
},
["Mestre de Limpeza de Lingote de Ferro"] = {
67465,
},
["Força o jogador a se livrar dos Lingotes"] = {
67467,
},
["Vômito de Bêbado"] = {
67468,
},
["Invisibilidade do Cavaleiro Negro"] = {
67469,
},
["Ver Cavaleiro Negro Invis"] = {
67471,
},
["Ferramentas de Arrombamento de Cofre"] = {
67476,
},
["[DND] Herald Face Black Knight"] = {
67482,
},
["The Great Bank Heist: Summon Bunny Vehicle"] = {
67488,
},
["Cofre arrombado!"] = {
67492,
},
["O grande assalto ao banco: Poder Correto"] = {
67493,
},
["O grande assalto ao banco: Poder Incorreto"] = {
67494,
},
["The Great Bank Heist: Bunny - Drill Aura"] = {
67495,
},
["The Great Bank Heist: Bunny - Explosives Aura"] = {
67496,
},
["The Great Bank Heist: Bunny - Listen Aura"] = {
67497,
},
["The Great Bank Heist: Bunny - Lockpick Aura"] = {
67498,
},
["The Great Bank Heist: Bunny - G-Ray Aura"] = {
67499,
},
["Criar Gema de Vórtice Furioso"] = {
67500,
},
["Evocar Vórtice Furioso"] = {
67501,
},
["Temporizador"] = {
67502,
104949,
104981,
105130,
105279,
105596,
114428,
116423,
125753,
128422,
128423,
141557,
141577,
141578,
141579,
141580,
141581,
141582,
141583,
141584,
141585,
141586,
141588,
141589,
141590,
142039,
142087,
142088,
153405,
154131,
317440,
319124,
319862,
332919,
333212,
355879,
356896,
356900,
358558,
373661,
373670,
373671,
373672,
373845,
376975,
376981,
412302,
412303,
412304,
412305,
412306,
412307,
412308,
412309,
412412,
412673,
1250658,
},
["Bravura Rebelde"] = {
67503,
},
["Evocar Veículo de Vórtice Furioso"] = {
67504,
},
["Vórtice Furioso"] = {
67505,
},
["Tempo esgotado!"] = {
67506,
},
["Explosivo Quebra-tudo"] = {
67508,
},
["Forçar Mestre Montar no Vórtice Furioso"] = {
67509,
},
["Montar no Vórtice Furioso"] = {
67510,
},
["Broca de Jakamita"] = {
67522,
},
["Clarão de Fogo"] = {
67523,
101476,
101477,
392451,
392452,
392457,
},
["Orelhoscópio"] = {
67524,
},
["Arrombador Mil e Uma Trancas"] = {
67525,
},
["Fabuloso Raio-G"] = {
67526,
},
["Pantera de Ônix"] = {
67527,
},
["Bagata da Recomposição"] = {
67534,
67535,
},
["Achar Anel de Kalytha"] = {
67536,
},
["Restaurar Munição"] = {
67538,
},
["Esfera Gélida"] = {
67539,
},
["Arremesso Giratório"] = {
67546,
67550,
67560,
67730,
67821,
},
["Remover Essência de Val'kyr"] = {
67547,
},
["Estado do Buraco Negro (Túmulo do Cavaleiro Negro)"] = {
67549,
},
["Raide Argênteo - Espectador - Mestre - FX - Saudação (Jogador Aleatório)"] = {
67551,
},
["Cascata de Pétalas"] = {
67554,
},
["O grande assalto ao banco: Interagir com o Cofre"] = {
67555,
},
["Chapéu de Mestre-cuca"] = {
67556,
91154,
266304,
266454,
275060,
321173,
409057,
},
["Teleporte Argênteo Desligado"] = {
67565,
67566,
},
["Evocar Topógrafa Goblina"] = {
67569,
},
["Escoltando um Topógrafo"] = {
67570,
},
["Começo de Missão de Agrimensura"] = {
67571,
},
["Fim do Vórtice"] = {
67572,
},
["Perseguido por Anub'arak"] = {
67574,
},
["Dreno Espiritual"] = {
67576,
265511,
337705,
337709,
1294760,
},
["Granada de Clarão"] = {
67578,
},
["O grande assalto ao banco: Feitiço de Saída do Veículo"] = {
67579,
},
["Evocar Vulto de Ódio"] = {
67581,
},
["Levantamento Norte"] = {
67582,
},
["Levantamento Oeste"] = {
67583,
},
["Levantamento Leste"] = {
67584,
},
["Levantamento Norte Completo"] = {
67585,
},
["Levantamento Oeste Completo"] = {
67586,
},
["Levantamento Leste Completo"] = {
67587,
},
["Agrimensurando"] = {
67588,
},
["Pulso de Levantamento"] = {
67589,
},
["Energizando"] = {
67590,
152188,
152189,
152191,
152192,
152194,
152198,
152200,
152201,
152202,
152203,
190746,
280751,
395625,
1219680,
},
["Bênção de Quebramar"] = {
67591,
},
["Frasco de Veneno"] = {
67594,
67701,
78704,
78705,
146307,
},
["Repulsão Periódica"] = {
67601,
99908,
351069,
},
["Repulsão do Vórtice Furioso"] = {
67605,
},
["Berloque de Tanque do Coliseu 5"] = {
67653,
},
["Mana Mana"] = {
67666,
},
["Berloque de Curador do Coliseu 5"] = {
67667,
},
["Poder Elusivo"] = {
67669,
71579,
},
["Berloque de Lançador do Coliseu 5"] = {
67670,
},
["Berloque de Corpo a Corpo do Coliseu 5"] = {
67672,
},
["Fase do Portão"] = {
67673,
},
["Bombas Catapumba"] = {
67682,
},
["Celeridade"] = {
67683,
91173,
115173,
166354,
174440,
186138,
209534,
340087,
383032,
},
["Hospitalidade"] = {
67684,
311316,
317040,
},
["Dificuldades Mecânicas"] = {
67685,
},
["Ele Me Gosmou"] = {
67687,
},
["Improvisando"] = {
67688,
208428,
210922,
},
["Contra-explosão Fantasmagórica"] = {
67689,
},
["Fumaça (Escala x2,00)"] = {
67690,
},
["Aplacar a Tempestade"] = {
67692,
},
["Ressurreição do Cavaleiro Negro"] = {
67693,
},
["Táticas de Defesa"] = {
67694,
},
["Recolocar Mod em Fase"] = {
67697,
},
["Item - Berloque de Curador Normal 25 Coliseu"] = {
67698,
},
["Item - Berloque Corpo a Corpo Normal 25 Coliseu"] = {
67702,
},
["Inigualável"] = {
67703,
67708,
67772,
67773,
219882,
219883,
219884,
},
["Memórias dos Mortos"] = {
67704,
},
["Ressuscitar o Cadáver de Arelas Estelúmen"] = {
67705,
},
["Regenerar Vórtice"] = {
67707,
},
["Item - Berloque de Lançador Normal 25 Coliseu"] = {
67712,
},
["Partícula de Chama"] = {
67713,
343230,
},
["Ressuscitar o Cadáver de Jaeren Jurassolar"] = {
67715,
},
["Ajustado para Kalytha"] = {
67717,
},
["Poder Ascendente"] = {
67726,
67740,
1214123,
1220717,
},
["Endurecer Armadura"] = {
67728,
67742,
153674,
201055,
},
["Destroy all Frost Patches"] = {
67732,
},
["Oferecer Sacrifício"] = {
67733,
},
["Cosmético – Canal de Raio Azul"] = {
67734,
},
["Volatilidade"] = {
67735,
67743,
325959,
325961,
369089,
369090,
369091,
},
["Poder Volátil"] = {
67736,
67744,
1270343,
},
["Fúria Ascendida"] = {
67737,
67746,
1271799,
},
["Fúria Crescente"] = {
67738,
67747,
136010,
137502,
167148,
195944,
195945,
1271687,
1271783,
1271788,
1271796,
},
["Destruir Veículo"] = {
67748,
},
["Explosão do Carniçal"] = {
67751,
67754,
70787,
},
["Item - Berloque de Curador Heroico 25 Coliseu"] = {
67752,
},
["Item - Berloque de Lançador Heroico 25 Coliseu"] = {
67758,
},
["Estilhaço de Chama"] = {
67759,
430346,
},
["Forçar Lançamento – Evocar Cavalo de Crowley"] = {
67766,
},
["Dotação Divina"] = {
67768,
},
["Fumaça do Braseiro de Eluna"] = {
67770,
},
["Item - Berloque Corpo a Corpo Heroico 25 Coliseu"] = {
67771,
},
["Dobra Dimensional: K3"] = {
67775,
67790,
},
["Detecção de Invisibilidade de Crowley"] = {
67784,
},
["Ritual de Guerra de Eluna"] = {
67785,
},
["Oferenda de Sabre de Sátiro"] = {
67786,
},
["Raio de Eluna"] = {
67787,
},
["Impacto do Míssil de Eluna"] = {
67788,
},
["Phase - Quest Zone-Specific 04"] = {
67789,
},
["Polimorfia Entômica"] = {
67794,
},
["Cinto Gravitacional"] = {
67795,
},
["Pisada no Inseto"] = {
67800,
},
["Braço de Profanação"] = {
67802,
67803,
196179,
},
["Atacar Tocaieiro"] = {
67805,
},
["Combate Mental"] = {
67806,
},
["Evocar Mastim Guilneano"] = {
67807,
},
["Mordida da Morte"] = {
67808,
67820,
},
["Paspalho"] = {
67809,
},
["Batalha Mental"] = {
67810,
79674,
79675,
},
["Crédito de Carne de Dinossauro"] = {
67817,
},
["Crédito de Carne de Silitídeo"] = {
67818,
},
["Crédito de Ovo de Silitídeo"] = {
67819,
},
["Evocar Barata"] = {
67822,
},
["Marcado para Morrer"] = {
67823,
137619,
140149,
143218,
156096,
168261,
168275,
168347,
173099,
188876,
190529,
190533,
},
["Casquete Gnômica do Pensamento"] = {
67824,
},
["Jarbas"] = {
67826,
68067,
157066,
},
["Aura de Montaria Simulada"] = {
67828,
},
["Míssil de Crânio Alvejado"] = {
67831,
},
["Evocar Ninho de Rapineiro"] = {
67832,
},
["Buraco de Minhoca"] = {
67833,
163830,
},
["Tundra Boreana"] = {
67834,
258517,
258585,
},
["Bacia Sholazar"] = {
67835,
258522,
258590,
},
["Coroa de Gelo"] = {
67836,
258524,
258592,
385135,
455239,
},
["Picos Tempestuosos"] = {
67837,
258523,
258591,
455241,
},
["Fiorde Uivante"] = {
67838,
258518,
258586,
},
["Elmo de Controle Mental"] = {
67840,
},
["Raio de Espírito"] = {
67841,
248039,
248041,
248042,
248043,
},
["Evocar Assistente Arcano Pessoal"] = {
67842,
},
["Forçar Lançamento de Evocar Assistente Arcano Pessoal"] = {
67843,
},
["Cápsulas de Fuga Goblínicas: Evocar Príncipe Mercador Gallywix"] = {
67845,
},
["[DND] Salute Trag"] = {
67846,
},
["Fase de Missão 01"] = {
67851,
},
["Fase de Missão 02"] = {
67852,
},
["Fase de Missão 03"] = {
67853,
},
["Fase de Missão 04"] = {
67854,
},
["Pisoteado"] = {
67867,
67868,
123847,
173349,
289212,
},
["Batendo à porta"] = {
67869,
109559,
431653,
431656,
431658,
},
["Cólera Viva"] = {
67887,
},
["Colocar Ovo de Rapineiro"] = {
67893,
94215,
},
["Evocar Ovo de Rapineiro"] = {
67894,
},
["Despawn Early Adoption Bunny"] = {
67895,
},
["Despawn Player KC Bunny"] = {
67897,
},
["Evocar Rapineiro"] = {
67904,
},
["Completar Adoção antecipada"] = {
67911,
},
["Crédito pela Morte Adoção antecipada"] = {
67912,
},
["Evocar Basilisco Mordiscão"] = {
67913,
},
["Summon Mortar bunny"] = {
67914,
},
["Ogiva de Morteiro"] = {
67916,
},
["Bananas de Nitro-potássio"] = {
67917,
},
["[DND] NPC - Check Target Aura"] = {
67918,
},
["Bananas Explosivas"] = {
67919,
},
["Gerador de Buraco de Minhoca: Nortúndria"] = {
67920,
},
["Evocar Carga Arcana"] = {
67922,
},
["Mirar Barragem de Morteiro"] = {
67923,
},
["Cosmético – Correntes para Escravizar a Si Próprio Novo (Lorde Jaraxxus)"] = {
67924,
},
["Pulso de Detecção Arcana"] = {
67926,
},
["Pedra Fumegante"] = {
67927,
},
["Dano de Morteiro"] = {
67928,
},
["Evocar Pedaço de Basalto Animado"] = {
67950,
},
["Summon Besalt Bunny"] = {
67960,
67961,
67962,
},
["Resistência Desesperada"] = {
67963,
},
["Besalt Bunny Spell Spawner"] = {
67964,
},
["Lançar Sacerdote do Ar"] = {
68007,
},
["Evocar Holofote"] = {
68041,
},
["Começar Tour de Korrah"] = {
68045,
},
["Evocar Hipogrifo da Korrah"] = {
68046,
},
["Policarpo: Seta Sombria - Cosmética"] = {
68047,
},
["Sujeira Persistente"] = {
68048,
},
["Forçar Mestre Subir na Montaria de Korrah"] = {
68049,
},
["Subir na Montaria de Korrah"] = {
68050,
},
["Despedida de Jarbas"] = {
68052,
},
["Luís Queiro: Bola de Fogo - Cosmética"] = {
68053,
},
["Compromisso Urgente"] = {
68054,
},
["Lobo Veloz da Horda"] = {
68056,
},
["Corcel Veloz da Aliança"] = {
68057,
},
["Evocar Pataóssea Faminta"] = {
68058,
},
["Picaretas nas mãos de macacos: Evocar Minerador Assustado"] = {
68059,
},
["Picaretas nas mãos de macacos: Desaparecer Minerador Assustado"] = {
68060,
},
["Picaretas nas mãos de macacos: Aceitar Missão"] = {
68061,
},
["Picaretas nas mãos de macacos: Aura de Controlador de Minerador Assustado"] = {
68062,
},
["Picaretas nas mãos de macacos: Missão Cumprida"] = {
68063,
},
["Picaretas nas mãos de macacos: Evocar Vagonete de Minério"] = {
68064,
},
["Picaretas nas mãos de macacos: Transformar Vagonete de Minério"] = {
68065,
},
["Picaretas nas mãos de macacos: Novo Minerador de Fofoca"] = {
68069,
},
["Evocar Cidadão e Worgen"] = {
68070,
80281,
},
["Picaretas nas mãos de macacos: Sussurro para Controlador no Retorno do Combate"] = {
68071,
},
["Picaretas nas mãos de macacos: Evocar Pedaço de Jakamita"] = {
68072,
},
["Picaretas nas mãos de macacos: Pedaço de Jakamita Andando no Vagonete de Minério no Aparecimento"] = {
68074,
},
["Consertar Canhão"] = {
68077,
68078,
124801,
124810,
},
["Criar Fantasia de Naga"] = {
68079,
},
["Anomaly"] = {
68080,
},
["Subterrâneo"] = {
68081,
},
["Disparar Morteiro!"] = {
68083,
},
["Remover Toque de Luz/Sombra de Val'kyr"] = {
68084,
},
["Disfarce de Naga"] = {
68086,
68165,
68167,
},
["Cidadão Justo"] = {
68087,
},
["Respiração de Naga"] = {
68121,
},
["Picaretas nas mãos de macacos: Corrente do Vagonete de Minério"] = {
68122,
},
["Evocar Afunda-barcos"] = {
68129,
},
["Raio e Trovão"] = {
68163,
374185,
374214,
374215,
374216,
374217,
374218,
374219,
374220,
374761,
374767,
374772,
376668,
376669,
376829,
377078,
377080,
397923,
},
["Glifo de Raio e Trovão"] = {
68164,
68166,
115942,
},
["Aura do Tridente Sibilâmina"] = {
68171,
},
["Bênção de Neptulon"] = {
68174,
},
["Crédito pela Morte do Serviçal"] = {
68175,
},
["Crédito pela Morte do Serviçal - Fêmea"] = {
68176,
},
["Toque da Naga"] = {
68177,
},
["Efeito de Class Training Credit"] = {
68179,
},
["Class Training Credit Periodic"] = {
68180,
},
["Aura do Cajado Sibilâmina"] = {
68181,
},
["Estilhaçar Cascalho"] = {
68182,
},
["Eject Passenger 1"] = {
68183,
},
["Guarda da Tempestade"] = {
68185,
},
["Conquista dos Escaravelhos de Anub'arak 10"] = {
68186,
},
["Cavalo de Guerra Branco do Cruzado"] = {
68187,
},
["Cavalo de Guerra Preto do Cruzado"] = {
68188,
},
["Essência de Gelo"] = {
68189,
},
["Explosão de Cascalho"] = {
68191,
},
["Fragmento de Cascalho 00"] = {
68192,
},
["Destruir Batida do Piso"] = {
68193,
},
["Conquista de Eadric"] = {
68197,
},
["Fragmento de Cascalho 01"] = {
68199,
},
["Fragmento de Cascalho 02"] = {
68200,
},
["Criar Tabuleta de Neptulon"] = {
68201,
},
["Evocar Fragmento de Tabuleta 01"] = {
68202,
},
["Evocar Fragmento de Tabuleta 02"] = {
68203,
},
["Evocar Fragmento de Tabuleta 03"] = {
68204,
},
["Evocar Fragmento de Tabuleta 04"] = {
68205,
},
["Conquista do Confessor"] = {
68206,
},
["Tirar Disfarce de Naga"] = {
68210,
},
["Bate-ervas"] = {
68211,
68212,
68213,
68824,
114429,
},
["Bate-ervas: Canalizar Raio"] = {
68214,
},
["Weed Whacker: Despawn Weed Whacker Channel Bunny"] = {
68215,
},
["Weed Whacker: Summon Weed Whacker Channel Bunny"] = {
68216,
},
["Weed Whacker: Weed Whacker Channel Bunny Ride Character on Spawn"] = {
68217,
},
["Por um Fio de Cabelo"] = {
68218,
},
["Resgatar Krennan"] = {
68219,
68228,
},
["Montar Hydronis"] = {
68220,
},
["Evocar Cavalo de Greymane"] = {
68221,
},
["Evocar Hydronis"] = {
68222,
},
["Vehicle Enter Dummy - LAB"] = {
68223,
},
["Forçar Mestre Montar no Lorde Hydronis"] = {
68224,
},
["Montar Lorde Hydronis"] = {
68225,
},
["Bate-ervas: Explosão de Planta"] = {
68226,
},
["Bate-ervas: Controlador de Explosão de Planta"] = {
68227,
},
["Detecção de Invisibilidade de Missão 1"] = {
68229,
84761,
89366,
},
["Tonteira"] = {
68230,
198524,
201070,
202493,
211023,
212131,
290900,
320975,
415499,
453018,
},
["Capturing The Unknown: Bunny 1 Invis & State Visual"] = {
68231,
},
["Forçar Lançamento Evocar Cavalo de Greymane"] = {
68232,
},
["Evocar Alma Chorosa"] = {
68233,
},
["Forçar Lançamento Mastim"] = {
68234,
},
["Efeito de Canhão Confiscado"] = {
68236,
},
["Cosmético – Ataque Simulado do Lançador 1M"] = {
68241,
},
["Fase - Missão Específica de Zona 1"] = {
68243,
},
["Inativo 0,5 s"] = {
68245,
},
["Queimadura de Frio"] = {
68246,
72004,
72120,
136922,
136937,
136990,
137575,
198120,
198121,
201957,
220107,
378756,
378760,
},
["Des-elite Naga"] = {
68247,
},
["Míssil d'Água"] = {
68250,
396783,
},
["+10 Para Todos os Atributos"] = {
68251,
},
["Lágrima do Pesadelo"] = {
68253,
},
["Cápsulas de Fuga Goblínicas: Visual de Nadadeiras Termohidráticas"] = {
68256,
},
["Não vá para a luz!: Boneco de volta para o Doutor"] = {
68257,
},
["Nadadeiras Termohidráticas"] = {
68258,
},
["Ataque de 1M mais Agro"] = {
68259,
68262,
},
["Script de Detecção de Invis"] = {
68261,
},
["Gavinha Estrangulante: Cobertura de Estrangulamento"] = {
68264,
},
["Gavinha Estrangulante: Guiar Veículo de Estrangulamento"] = {
68267,
},
["Cosmético – Escudo de Força Arcana (Verde)"] = {
68268,
},
["Fogo Ruim"] = {
68278,
},
["As pinturas rupestres: LançamentoIA para Jogador"] = {
68279,
},
["CCJ Altamira"] = {
68280,
},
["KTC Snapflash"] = {
68281,
},
["Bate-ervas: Evocar Caçador Orc 01"] = {
68286,
},
["Bate-ervas: Evocar Caçador Orc 02"] = {
68287,
},
["Bate-ervas: Missão Cumprida"] = {
68289,
},
["Infestação de Sanguessugas"] = {
68290,
},
["Criar Sanguessuga Repleta de Sangue"] = {
68291,
},
["Evocar Sanguessuga Repleta de Sangue"] = {
68292,
},
["Cobertura de Sanguessuga Sangrenta"] = {
68293,
},
["Gavinha Estrangulante: Visual de Raízes Enredantes"] = {
68295,
},
["As pinturas rupestres: Efeito da CCJ Altamira"] = {
68296,
},
["Evocar Concocção para Kodos"] = {
68304,
},
["Infravermelho de sangue: Aura de Assassino da AVIN"] = {
68322,
},
["Atrair Kodo Enraivecido"] = {
68324,
},
["Transformar Kodo em Recuperação"] = {
68325,
},
["Infravermelho de sangue: Aura de Assinatura de Calor - Humanoide (80%)"] = {
68327,
},
["Portal para Dalaran"] = {
68328,
71512,
181008,
200186,
209812,
215151,
230156,
396418,
},
["DanTeleport"] = {
68329,
},
["Efeito de Script de Crédito pela Morte"] = {
68330,
78281,
78512,
},
["Desaprender Engenharia Gnômica"] = {
68333,
},
["Desaprender Engenharia Goblínica"] = {
68334,
},
["Infravermelho de sangue: Evocar Batedor Orc"] = {
68336,
},
["Infravermelho de sangue: Desaparecer Batedor Orc"] = {
68337,
},
["Batedor Orc"] = {
68338,
},
["Infravermelho de sangue: Missão Aceita."] = {
68344,
},
["Infravermelho de sangue: Missão Cumprida"] = {
68345,
},
["Infravermelho de sangue: Novo Batedor Orc de Fofoca"] = {
68346,
},
["Evocar Transporte Automatizado de Laboratório"] = {
68348,
},
["As pinturas rupestres: Remover Ver Invis 1"] = {
68349,
},
["Contador de Lançar Pelenoso"] = {
68350,
},
["Serpente Crepuscular"] = {
68351,
},
["Evocar Monturo Fértil"] = {
68353,
},
["Concentração de Evocar Monturo Fértil"] = {
68354,
},
["Descarga de Núcleo"] = {
68356,
},
["Conquista Veículo Destruído"] = {
68357,
},
["Alimentar com Carne Visual"] = {
68358,
95967,
},
["Alimentar com Ovo de Silitídeo Visual"] = {
68359,
},
["Alimentar com Carne de Silitídeo Visual"] = {
68360,
},
["Crédito de Dirigir"] = {
68362,
68363,
68364,
68365,
},
["Crédito de Bomba"] = {
68366,
68367,
},
["Acender Luzes"] = {
68368,
},
["Evocar Núcleo de Azsharita"] = {
68370,
},
["Infravermelho de sangue: Desaparecimento de Batedor Orc ou Morte"] = {
68371,
},
["Evocar Empurrador Hobgoblin"] = {
68374,
},
["Me Empurra"] = {
68375,
},
["Lentes Infravermelhas de Calor"] = {
68376,
69303,
77396,
77397,
78049,
78050,
396079,
},
["Carregar Cequatrum Enorme"] = {
68377,
},
["Crédito de Missão por Entrega do Núcleo"] = {
68379,
},
["Superaquecendo"] = {
68380,
},
["Evocar Montaria de Centauro Kolkar"] = {
68381,
},
["Evocar Centauro Kolkar"] = {
68382,
},
["Forçar Mestre Montar Centauro Kolkar"] = {
68383,
},
["Montar Centauro Kolkar"] = {
68384,
},
["Colocar Lança"] = {
68385,
386825,
},
["Carga valiosa: Aceitar Missão"] = {
68386,
},
["Girocóptero!"] = {
68387,
},
["Arremessadora de Astranaar"] = {
68388,
},
["Superaquecimento Periódico"] = {
68389,
},
["Euxplodi"] = {
68393,
},
["Submersão do Entocador"] = {
68394,
},
["Morte Instantânea da Val'kyr das Trevas"] = {
68400,
},
["Morte Instantânea da Val'kyr da Luz"] = {
68401,
},
["Estado de Aura Vulnerável"] = {
68402,
},
["Estado de Aura de Encontro de Raide"] = {
68403,
},
["Encontre-me lá em cima: Aceitar Missão"] = {
68407,
},
["A vingança do Chefe Guerreiro: Aceitar Missão"] = {
68408,
},
["A vingança do Chefe Guerreiro: Aura Para o Mirante Selvagem"] = {
68409,
},
["Absorver Elemental da Água"] = {
68411,
},
["Crédito de Absorver Elemental da Água"] = {
68412,
},
["Esponjoso!"] = {
68413,
},
["Crédito pela Morte da Lança"] = {
68414,
},
["Raiva Corrupta"] = {
68415,
1309670,
},
["Papel de Embrulho – Feitiço de Teste"] = {
68417,
},
["Embrulho vazio - Feitiço de Teste"] = {
68418,
},
["Canal de Absorver Elemental da Água"] = {
68419,
},
["Forçar Reação de Magram"] = {
68420,
},
["Encontre-me lá em cima: Aura de Controlador de Fase da Missão"] = {
68421,
},
["Evocar Lorde da Água Escaldante"] = {
68422,
},
["Portal de Walfrido"] = {
68424,
},
["Encontre-me lá em cima: Missão Cumprida"] = {
68425,
},
["Ciclone dos Elementos"] = {
68436,
},
["A vingança do Chefe Guerreiro: Ao Abandonar Missão"] = {
68438,
},
["A vingança do Chefe Guerreiro: Ao Completar Objetivo de PNJ"] = {
68439,
},
["Ajoelhar-se"] = {
68442,
101394,
114045,
115368,
120415,
125920,
142479,
152029,
153964,
185585,
194836,
216481,
234219,
234220,
234221,
311758,
312008,
313220,
317228,
317229,
343497,
343499,
350625,
350627,
1235420,
1264544,
1279134,
},
["Esquiva Ébria"] = {
68443,
101293,
127967,
},
["Espírito da Tempestade"] = {
68451,
363668,
364473,
411100,
},
["Espírito do Mar"] = {
68452,
},
["Tremores do Cataclismo"] = {
68454,
},
["Forçar Reação Gelkis"] = {
68455,
},
["Canhão da Bastilha"] = {
68458,
},
["Lançamento Forçado de Aranha Espreitadeira"] = {
68468,
},
["Evocar Aranha Espreitadeira"] = {
68469,
},
["[ph] Looking for Love"] = {
68470,
68471,
},
["[ph] Perfume In Love"] = {
68472,
},
["Remover Lança"] = {
68474,
71462,
117924,
330307,
401004,
401006,
401007,
401012,
401034,
406814,
},
["Forçar Reação Gelkis 4"] = {
68475,
},
["Detecção de Invisibilidade de Missão Maraudon 1"] = {
68477,
},
["Aura Periódica de Perfume"] = {
68478,
},
["Aura Periódica de Colônia"] = {
68479,
},
["Phase - Quest Zone-Specific 05"] = {
68480,
},
["Phase - Quest Zone-Specific 06"] = {
68481,
},
["Phase - Quest Zone-Specific 07"] = {
68482,
},
["Phase - Quest Zone-Specific 08"] = {
68483,
},
["A vingança do Chefe Guerreiro: Escada de Corda A"] = {
68488,
},
["A vingança do Chefe Guerreiro: Escada de Corda B"] = {
68489,
},
["Destruir Relíquias Profanadas"] = {
68490,
},
["Evocar Assassino Renegado"] = {
68491,
},
["Forçar Lançamento Evocar Assassino Renegado"] = {
68492,
},
["[ph] Exotic Perfume"] = {
68494,
},
["Agro da Munição"] = {
68497,
},
["Decolagem do OOX"] = {
68499,
},
["Entrada pela Porta dos Fundos"] = {
68502,
},
["[ph] Exotic Cologne"] = {
68513,
},
["Conquista dos Escaravelhos de Anub'arak 25"] = {
68515,
},
["[DND] Summon Bunny"] = {
68516,
},
["Dominar Demônio"] = {
68524,
213463,
225561,
},
["Encantar Lorde Azrethoc"] = {
68525,
},
["Imune a Perfume"] = {
68529,
},
["Imune a Colônia"] = {
68530,
},
["Chapéu de Teurgo Encardido"] = {
68531,
},
["Lançamento Forçado de Crédito de Que Bonita Sua Roupa"] = {
68536,
},
["Crédito de Que Bonita Sua Roupa"] = {
68537,
},
["Aura de Lançamento Forçado de Que Bonita Sua Roupa"] = {
68543,
},
["Urro do Lorde Azrethoc"] = {
68545,
},
["Tocha Sombria"] = {
68548,
232504,
},
["Efeito de Tocha Sombria"] = {
68549,
},
["Limpar Veículo do Dan"] = {
68550,
},
["Escudo Vingador do Dan"] = {
68551,
},
["Aura de Cavalgar Montaria de Karnum"] = {
68553,
},
["Evocar Montaria de Karnum"] = {
68554,
},
["Barril Posicionado"] = {
68555,
},
["Forçar Mestre a Cavalgar Montaria de Karnum"] = {
68556,
},
["Cavalgar Montaria de Karnum"] = {
68557,
},
["Guilnéas – Missão – Abominação Mate-me"] = {
68558,
},
["Guilnéas – Explosão de Abominação Horrenda"] = {
68560,
},
["Generic Dummy – (Infinite) – LAB"] = {
68561,
},
["Lançar Concocção"] = {
68564,
338147,
338148,
},
["Impacto da Concocção"] = {
68568,
},
["Siren Kill Credit"] = {
68570,
},
["Cosmético – Radiação Verde (Corpo Inteiro)"] = {
68571,
},
["Voar para Casa"] = {
68577,
199465,
199466,
},
["Força do Centeio"] = {
68578,
},
["Aura de Bombardeio da Montaria de Karnum"] = {
68579,
},
["Salto Energético 2"] = {
68583,
},
["Forçar Lançamento de Salto Energético 2"] = {
68584,
},
["Explosão do Gigante do Mar"] = {
68585,
},
["Perfume Sedutor"] = {
68589,
68641,
},
["Égide do Campeão"] = {
68595,
},
["Guilnéas – Missão – Salvem James"] = {
68596,
},
["Guilnéas – Missão – Salvem Cynthia"] = {
68597,
},
["Guilnéas – Missão – Salvem Ashley"] = {
68598,
},
["Vehicle Exit Dummy (Seat 2) - LAB"] = {
68599,
},
["Nocautear Maquinista"] = {
68600,
},
["Evocar Detonação Arcana"] = {
68601,
},
["Aura de Detonação Arcana"] = {
68603,
},
["Gatilho de Detonação Arcana"] = {
68606,
},
["Spray de Perfume Sedutor"] = {
68607,
},
["[DND] Summon Love is in the Air Add"] = {
68610,
},
["Mira de Detonação Arcana"] = {
68612,
},
["Colônia Irresistível Concentrada Derramada"] = {
68614,
68934,
},
["Raide Argênteo - Espectador - Aliança Vibra"] = {
68616,
},
["Raide Argênteo - Espectador - Horda Vibra"] = {
68617,
},
["Remover Disfarce de Naga"] = {
68619,
},
["Maldição dos Worgens"] = {
68630,
68631,
69123,
69587,
},
["Evocar Godfrey Individualmente"] = {
68632,
},
["Evocar Krennan Individualmente"] = {
68633,
},
["Evocar Greymane Individualmente"] = {
68634,
},
["Forçar Lançamento Evocar Godfrey Individualmente"] = {
68635,
},
["Forçar Lançamento Evocar Greymane Individualmente"] = {
68636,
},
["Forçar Lançamento Evocar Krennan Individualmente"] = {
68637,
},
["Introdução de Worgen Completa"] = {
68638,
68643,
},
["Forçar Lançamento Introdução de Worgen Completa"] = {
68639,
},
["Imunidade a Agrilhoamento/Atordoamento"] = {
68642,
},
["[DND] Love is in the Air Boss Validate Area"] = {
68644,
},
["Mochila-foguete"] = {
68645,
68721,
69188,
69193,
72359,
73077,
77814,
77816,
110054,
159147,
269585,
287989,
1213208,
},
["Crédito de Confusão de Fogo"] = {
68648,
},
["Crédito de Confusão de Gelo"] = {
68649,
},
["Crédito de Confusão Arcana"] = {
68650,
},
["Crédito de Confusão de Sombra"] = {
68651,
},
["Ver Invis de Missão 1"] = {
68653,
69723,
69949,
73147,
75577,
77639,
77650,
77667,
78038,
78526,
78944,
78946,
79771,
80438,
80759,
80831,
80915,
81802,
82210,
82225,
83303,
83723,
83850,
84021,
84347,
84435,
84595,
84637,
84892,
84893,
85001,
85002,
85087,
86637,
88176,
88507,
88583,
89974,
92359,
92430,
92896,
97741,
98536,
98605,
98675,
99150,
103398,
103974,
105025,
106035,
106101,
},
["Naco de Carne Comido"] = {
68654,
},
["Força o Jogador a se Livrar da Carne"] = {
68655,
},
["Crédito pela Morte de Segredo da Azsharita"] = {
68656,
},
["Disparo da Arma de Rede"] = {
68658,
},
["Me Fulminar"] = {
68661,
},
["Pistola Fulminadora"] = {
68664,
},
["Desestabilização"] = {
68665,
394644,
394648,
},
["Forçar Lançamento de Carregado"] = {
68666,
},
["Surto de Adrenalina"] = {
68667,
344782,
1265359,
1265560,
},
["Chamar Reforços"] = {
68668,
111755,
111756,
158701,
167979,
167980,
192072,
192073,
196563,
239954,
242717,
},
["Evocar Espancador"] = {
68673,
68674,
68679,
270432,
270433,
},
["Evocar Ventilhão"] = {
68675,
},
["Ordem de Retorno"] = {
68676,
},
["Evocar Centauro Comandante"] = {
68677,
},
["Requisitar Cura"] = {
68680,
},
["Lançamento Forçado de Crédito de Confusão Arcana"] = {
68681,
},
["Chamar Mastins de Ataque"] = {
68682,
},
["Aura de Pedra de Gelo"] = {
68688,
},
["Aura de Cavalgar Montaria da Matilde"] = {
68689,
},
["Aura de Pedra de Fogo"] = {
68690,
},
["Aura de Pedra de Sombra"] = {
68691,
},
["Evocar Montaria da Matilde"] = {
68693,
},
["Ver Portal das Sombras"] = {
68694,
},
["Ver Portal de Fogo"] = {
68695,
},
["Ver Portal de Gelo"] = {
68696,
},
["Portal de Gelo"] = {
68697,
},
["Portal de Fogo"] = {
68698,
1301470,
},
["Forçar Mestre a Cavalgar Montaria da Matilde"] = {
68700,
},
["Cavalgar Montaria da Matilde"] = {
68701,
},
["Emanações Prolongadas"] = {
68704,
},
["Experimento de Azsharita 01 Kill Credit"] = {
68705,
},
["Boneco do Melquias"] = {
68706,
},
["Forçar Lançamento Cataclismo I"] = {
68709,
69027,
},
["Encolhecido"] = {
68710,
},
["Forçar Reação de Magram 4"] = {
68713,
},
["Zona de Forçar Reação de Magram"] = {
68714,
},
["Zona de Forçar Reação de Magram 4"] = {
68715,
},
["Refinaria de Petróleo"] = {
68719,
68722,
},
["Pedreira"] = {
68720,
68723,
},
["Zona de Forçar Reação Gelkis"] = {
68724,
},
["Zona de Forçar Reação Gelkis 4"] = {
68725,
},
["Cavalgando um Rato"] = {
68726,
},
["Apressar"] = {
68728,
},
["Aura de Evocar Centauro"] = {
68729,
},
["Afogamento"] = {
68730,
89662,
235866,
241362,
264427,
428171,
},
["Boneco de Resgatar Vítima em Afogamento"] = {
68731,
},
["Crédito pela Morte de Agogridon"] = {
68734,
},
["Resgatar Vigilante em Afogamento"] = {
68735,
105520,
129340,
},
["Resgatar Miliciano em Afogamento"] = {
68736,
},
["Efeito de Salvar Miliciano em Afogamento"] = {
68737,
68738,
},
["Miliciano em Afogamento Dummy"] = {
68739,
},
["Drowning Vehicle Exit Dummy"] = {
68740,
68741,
},
["Boneco de Interação"] = {
68742,
68743,
142439,
1291131,
},
["Queda para Portal da Morte"] = {
68744,
},
["Desencolher"] = {
68745,
},
["Pisada Gigante"] = {
68746,
144596,
388844,
388857,
469303,
1214690,
},
["Lança-força Gigante"] = {
68747,
},
["Forçar Lançamento de Mágica Liberta"] = {
68748,
},
["Fase de Missão 05"] = {
68750,
},
["[PH] Love is in the Air Boss Perfume Periodic"] = {
68751,
},
["Tocar Zumbidor"] = {
68752,
},
["Lança-força Zumbidor"] = {
68765,
},
["Pipa Morsana"] = {
68767,
},
["Pequeno Garanhão Branco"] = {
68768,
},
["Pequeno Raptor Marfim"] = {
68769,
},
["Morte para Agogridon Concluída"] = {
68770,
},
["Forjar Lâmina Congelada"] = {
68774,
},
["Onda Frígida"] = {
68778,
405412,
405415,
405416,
},
["Capacete de Vocalização do Raptor"] = {
68779,
},
["Semblante Congelado"] = {
68780,
68781,
},
["Forjar Maça Gelonata"] = {
68785,
},
["Evocar Golpeforte Recuperado"] = {
68787,
},
["Lançar Saronita"] = {
68788,
68789,
1261281,
1261282,
1261286,
1261292,
1261294,
1261295,
1261299,
1261335,
1262049,
1272183,
1272761,
1272776,
1278303,
},
["Rocha de Saronita"] = {
68792,
68794,
68795,
},
["Perdição Mágica"] = {
68793,
},
["Jogador Abre Jaula de Raptor"] = {
68796,
},
["Canal do Guard'almas"] = {
68797,
},
["Perfume Sedutor Concentrado Derramado"] = {
68798,
68927,
},
["Lançar Perfume"] = {
68799,
},
["Temporizador de Respiração Profunda"] = {
68800,
},
["Jaula de Raptor: Deixa do Jogador"] = {
68801,
},
["Para o alto e avante!: Evocar Estilingue de Foguete - Personagem"] = {
68804,
},
["Estilingue de Foguete"] = {
68805,
},
["Para o alto e avante!: Forçar Lançamento do Foguete de Estilingue"] = {
68806,
},
["Tigrinho Espectral"] = {
68810,
},
["Para o alto e avante!: Forçar Lançamento do Estilingue de Foguete"] = {
68813,
},
["Para o alto e avante!: Aceitar Missão"] = {
68815,
},
["Espirrar Sangue pela Boca Periodicamente"] = {
68816,
},
["Para o alto e avante!: Evocar Estilingue de Foguete - Príncipe Mercador Gallywix"] = {
68817,
},
["Para o alto e avante!: Forçar Lançamento do Príncipe Mercador Gallywix"] = {
68819,
},
["Reação em Cadeia"] = {
68821,
195418,
195419,
278309,
278310,
},
["Deixa do Foguete para o Jogador"] = {
68822,
},
["Deixa do Jogador para os Raptores"] = {
68823,
},
["Batedor Orc: Ameaça"] = {
68830,
},
["Raio Canalizado do Guard'almas02"] = {
68834,
},
["Totem Abrasador Instável"] = {
68835,
},
["Cancelar Aura do Veículo do Jogador"] = {
68836,
},
["Impacto da Canalização da Alma"] = {
68837,
},
["A vingança do Chefe Guerreiro: Escada de Corda A - Cobertura"] = {
68838,
},
["Alma Corrompida"] = {
68839,
85790,
155229,
184700,
200674,
296295,
387121,
387130,
392269,
392305,
},
["A vingança do Chefe Guerreiro: Escada de Corda B - Cobertura"] = {
68840,
},
["Lançar Colônia"] = {
68841,
},
["Elemental Instável Incontido!"] = {
68842,
68880,
68901,
68919,
},
["Retribuição de Fogo Instável"] = {
68843,
},
["Tocar Animação de Ataque Periodicamente"] = {
68845,
},
["Extrair Alma Corrompida"] = {
68846,
},
["Nova de Fogo Instável"] = {
68847,
},
["Atordoamento Nocauteante"] = {
68848,
318834,
412571,
412572,
412573,
456598,
459258,
464209,
464765,
1213820,
1226807,
1264166,
1276838,
1277454,
},
["Carteiro Brutinho"] = {
68850,
},
["Brutinho Comprador"] = {
68851,
},
["Visual de Alma do Poço das Almas"] = {
68855,
126262,
},
["Evocar Mini Elemental - Fogo"] = {
68856,
},
["Efeito Visual Periódico do Poço das Almas"] = {
68857,
68859,
68860,
},
["Visual do Banimento Roxo"] = {
68862,
},
["Ressutura"] = {
68864,
},
["Acender esta Lâmpada"] = {
68865,
},
["Tempestade de Almas"] = {
68870,
68872,
68886,
68896,
68897,
68898,
68904,
68905,
68906,
68907,
68921,
68925,
69008,
330716,
330720,
341913,
341914,
357986,
357987,
1303552,
1303554,
1303555,
},
["Almas Ululantes"] = {
68871,
68873,
68875,
68876,
68899,
68912,
236072,
236075,
242609,
329978,
342207,
},
["Totem de Torrente Curativa Instável"] = {
68874,
},
["Evocar Mini Elemental - Ar"] = {
68877,
},
["Evocar Mini Elemental - Água"] = {
68878,
},
["Retribuição de Água Instável"] = {
68879,
},
["Nova de Água Instável"] = {
68881,
},
["Silenciar Tolo"] = {
68884,
},
["Tenho Pena do Tolo"] = {
68885,
},
["Evocar Elfo Noturno Moicano"] = {
68887,
},
["Totem Litopele Instável"] = {
68891,
},
["Moicano Máximo"] = {
68892,
},
["Evocar Mini Elemental - Terra"] = {
68894,
},
["Retribuição de Terra Instável"] = {
68900,
},
["Nova de Terra Instável"] = {
68902,
},
["Pegar Cavalo"] = {
68903,
},
["Laçar Cavalo"] = {
68908,
},
["Totem Cólera dos Ares Instável"] = {
68910,
},
["Evocar Gargall"] = {
68911,
},
["Retribuição de Ar Instável"] = {
68915,
},
["Boneco de Cavalo da Montanha"] = {
68916,
},
["Crédito de Cavalo da Montanha"] = {
68917,
},
["Força o Jogador a Provocar a Trator"] = {
68918,
},
["As pinturas rupestres: Ver Invis de Mestre de Arena"] = {
68920,
},
["Nova de Ar Instável"] = {
68922,
},
["Enfurecer o Trator"] = {
68923,
},
["Metamorfose de Druida"] = {
68929,
},
["Prole de Onyxia"] = {
68930,
},
["Gatilho Periódico de Metamorfose de Druida"] = {
68931,
68977,
},
["Totem Cólera dos Ares"] = {
68933,
},
["A Cidade Portátil: Detonador da Cidade Portátil - Efeito 1"] = {
68935,
},
["As pinturas rupestres: Remover Ver Invis 2"] = {
68936,
},
["As pinturas rupestres: Remover Ver Invis 4"] = {
68937,
},
["A Cidade Portátil: Detonador da A Cidade Portátil - Cobertura"] = {
68938,
},
["Almas Incontidas"] = {
68939,
68967,
68979,
},
["Canal de Corda"] = {
68940,
108102,
},
["As pinturas rupestres: Remover Ver Invis 3"] = {
68943,
},
["Crédito pela Morte de Exorcismo da Trator"] = {
68944,
},
["Retornar ao Acampamento"] = {
68945,
312372,
},
["Colônia Irresistível"] = {
68946,
68947,
},
["Vaporizador de Colônia Irresistível"] = {
68948,
},
["Lançamento Forçado do Cataclismo"] = {
68954,
},
["Reação Instável"] = {
68957,
461763,
461766,
},
["Incendiar Arma"] = {
68959,
68960,
124086,
124090,
},
["[DND] Lingering Fumes Targetting (starter)"] = {
68965,
},
["[DND] Love is in the Air Boss Trigger Vial Bunny"] = {
68966,
},
["Evocar Guarda do Covil"] = {
68968,
},
["Argent Tournament Alliance Event Counter"] = {
68971,
},
["Para o penhasco, e avante!: Aceitar Missão"] = {
68973,
},
["Cavalgando em Bastia"] = {
68974,
},
["Agressividade"] = {
68975,
},
["Aberração"] = {
68976,
},
["Rancapele"] = {
68978,
},
["Inverno Impiedoso"] = {
68981,
68983,
69780,
69781,
72259,
163326,
163327,
184637,
184639,
196770,
196771,
211793,
283559,
283560,
283561,
284349,
284352,
316794,
362542,
362543,
362545,
391934,
391946,
417338,
417350,
417411,
417416,
417419,
459189,
459190,
459191,
1233152,
1240264,
1240265,
1240266,
1243159,
},
["Impacto Fantasma"] = {
68982,
},
["Evocar Constructo Arcano"] = {
68990,
109367,
220981,
223651,
},
["Velonero"] = {
68992,
},
["Fonte de Luz Instável"] = {
68993,
},
["Esfolado Vivo"] = {
68995,
84560,
},
["Duas Formas"] = {
68996,
},
["Caos Arcano"] = {
68998,
371688,
384249,
398939,
398940,
398977,
406854,
406858,
406859,
406860,
406862,
406864,
406865,
},
["Argent Tournament Horde Event Counter"] = {
69000,
},
["Dragonetinho Onyxiano"] = {
69002,
69004,
69005,
69006,
},
["[DND] Argent Tournament - Event Controller - Alliance"] = {
69003,
},
["[DND] Argent Tournament - Event Controller - Horde"] = {
69007,
},
["Barragem Explosiva"] = {
69009,
69011,
69012,
69015,
69019,
69263,
79567,
79655,
432332,
432333,
432334,
432419,
433361,
1252410,
},
["Perto da Morte!"] = {
69010,
},
["Não vá para a luz!: Missão Cumprida"] = {
69013,
},
["Corpse Teleport"] = {
69016,
},
["Orbe Explosivo"] = {
69017,
219462,
219464,
240445,
249439,
},
["Não vá para a luz!: Evocar Doutor Sócrates"] = {
69018,
},
["Chute Potente"] = {
69021,
},
["Cabo de Chupeta"] = {
69022,
},
["Alma Espelhada"] = {
69023,
69034,
69048,
69051,
},
["Lixo Tóxico"] = {
69024,
70274,
83019,
315900,
315904,
316247,
316249,
316252,
316253,
},
["Boneco de Raio de Olho Gélido 02"] = {
69025,
},
["Boneco de Raio de Olho Gélido 03"] = {
69026,
},
["Confusão de Perseguição"] = {
69029,
},
["Busca de Alvo de Val'kyr"] = {
69030,
},
["Aura de Raio de Olho Gélido 01"] = {
69032,
},
["Aura de Raio de Olho Gélido 02"] = {
69033,
},
["Aura de Raio de Olho Gélido 03"] = {
69036,
},
["Evocar Val'kyr"] = {
69037,
71843,
71844,
84162,
274599,
355051,
459155,
459156,
459157,
459179,
},
["[DND] Love is in the Air Boss Trigger Vial Bunny B"] = {
69038,
},
["[DND] Holiday - Love is in the Air Boss - Bunny Lockdown"] = {
69039,
},
["Não vá para a luz!: Teleporte de Localização Inicial"] = {
69040,
},
["Barragem de Foguetes"] = {
69041,
72587,
81529,
84763,
121961,
188719,
197016,
197017,
212772,
223431,
223432,
271731,
271732,
271734,
271737,
271763,
280154,
294103,
294111,
294112,
294128,
301517,
301526,
301532,
301549,
301550,
466421,
466434,
466437,
466438,
470977,
470978,
472867,
473277,
473279,
473550,
473553,
473556,
473557,
473558,
474052,
474064,
1216113,
1216416,
1216417,
1216455,
1216460,
1216525,
1216526,
1216531,
1216661,
1220490,
1286917,
},
["Tempo é Dinheiro"] = {
69042,
1225537,
1225540,
1225542,
},
["Não vá para a luz!: Desaparecimento do Doutor Sócrates"] = {
69043,
},
["As Melhores Ofertas"] = {
69044,
},
["A Poção que Desce Redondo"] = {
69045,
},
["Hobgoblin de Carga"] = {
69046,
77534,
},
["Disfarce de Embaixadora"] = {
69054,
},
["Corte Ósseo"] = {
69055,
85736,
},
["Mortalha de Runas"] = {
69056,
},
["Cemitério de Espigões Ósseos"] = {
69057,
73142,
165842,
273088,
273089,
273090,
},
["Seta de Sombra Gélida"] = {
69058,
1294811,
1294815,
},
["Amigo do Bocanera"] = {
69059,
},
["Cancelar Aura Aliada"] = {
69064,
},
["Empalado"] = {
69065,
156743,
166765,
175020,
262285,
282772,
283073,
294571,
350940,
384260,
436348,
445864,
449857,
450172,
451572,
1253879,
1265842,
1266621,
},
["Escudo de Ossos"] = {
69069,
69642,
91629,
91631,
140524,
140525,
},
["Tempestade de Ossos"] = {
69075,
69076,
170775,
306141,
306513,
329865,
1256874,
1256876,
},
["Phase - Quest Zone-Specific 09"] = {
69077,
},
["Phase - Quest Zone-Specific 10"] = {
69078,
},
["Encontre-me lá em cima: Evocar o Chefe Guerreiro"] = {
69079,
},
["Salva de Ossos"] = {
69080,
96871,
96874,
96875,
},
["Carga valiosa: Forçar Lançamento do Girocóptero"] = {
69081,
},
["Remoção de Essência de Gelo"] = {
69084,
},
["Não vá para a luz!: Forçar Lançamento do Doutor para Personagem"] = {
69085,
},
["Não vá para a luz!: Boneco do Personagem para o Fajardo Trincatraca"] = {
69086,
},
["Esfera de Gelo"] = {
69090,
420388,
420390,
420392,
420393,
420414,
420423,
},
["Pulso de Gelo"] = {
69091,
69092,
69099,
},
["Arremessar Barril"] = {
69094,
},
["[DND] Argent Tournament - Event Controller Tirion - Alliance"] = {
69095,
},
["[DND] Argent Tournament - Event Controller Tirion - Horde"] = {
69096,
},
["[DND] Love is in the Air Boss Register Aggro"] = {
69097,
},
["[DND] Love is in the Air Boss Remove Aggro"] = {
69098,
},
["[DND] Love is in the Air Boss Trigger Add Spawn"] = {
69101,
},
["Evocar Esfera de Gelo"] = {
69103,
69104,
},
["Visual do Terror d'Alma"] = {
69105,
69663,
},
["Aura de Matança"] = {
69106,
77546,
},
["Aura de Invis de Matança"] = {
69107,
},
["Estouro de Gelo"] = {
69108,
213796,
213807,
246265,
},
["Busca de Alvo do Estouro de Gelo"] = {
69109,
69110,
},
["Resgate dos Vigias Afogados de Greymane"] = {
69112,
},
["Gatilho de Estouro Flamejante"] = {
69114,
},
["Inativo 0,25 s - Explodir"] = {
69118,
},
["Inativo 0,75 s - Explodir"] = {
69119,
69302,
},
["Inativo 1 s - Explodir"] = {
69120,
71428,
},
["Inativo 0,5 s - Explodir"] = {
69122,
69301,
},
["Escuridão Infiltrante"] = {
69124,
},
["Praga Gasosa"] = {
69125,
69126,
69152,
69154,
69157,
69159,
69161,
69162,
69163,
69164,
},
["Calafrio do Trono"] = {
69127,
},
["Estourado"] = {
69129,
173032,
193219,
},
["Enfermidade da Alma"] = {
69131,
},
["Letargia"] = {
69133,
81075,
138949,
181494,
181495,
243398,
248320,
265427,
287825,
326868,
},
["Barreira do Crepúsculo"] = {
69135,
1237105,
1252788,
1266578,
1287957,
},
["Visual da Aparição Detestável"] = {
69136,
69658,
},
["Ver Invis de Missão 2"] = {
69141,
69948,
73148,
75344,
77640,
77652,
77668,
78039,
79772,
81803,
82272,
83306,
83823,
83882,
84909,
85015,
87403,
88474,
88585,
89011,
92431,
92897,
94554,
97742,
98537,
98728,
99151,
103796,
103980,
105026,
106109,
106114,
106244,
110026,
165879,
},
["Evocar Malicion"] = {
69143,
},
["Canalização de Raios"] = {
69149,
71043,
74742,
82872,
220594,
237593,
},
["Aura de Sopro Gélido"] = {
69150,
},
["Pancada Vigorosa"] = {
69155,
},
["Inalar Praga"] = {
69165,
},
["Praga Inalada"] = {
69166,
},
["Aura de Explosão de Gelo"] = {
69170,
},
["Cancelar Visual de Peste Destruidora Baixa"] = {
69171,
},
["Marca do Lorde Supremo"] = {
69172,
69189,
69190,
},
["Visual de Raio Refletidos na Janela"] = {
69174,
},
["Apertar Cordão 01"] = {
69177,
},
["Evocar Kalecgos"] = {
69178,
98069,
98435,
98573,
99884,
},
["Aguilhões de Gelo"] = {
69184,
76876,
132980,
141416,
},
["Pistola de Gancho"] = {
69185,
182292,
182293,
182295,
182297,
182298,
182467,
182469,
182470,
182471,
182478,
182487,
182488,
182489,
182490,
182491,
182492,
182546,
182547,
182548,
182549,
182550,
182551,
182648,
182649,
182650,
182651,
182652,
182653,
182941,
182943,
183015,
215225,
215226,
215227,
215228,
232931,
324297,
324298,
347339,
},
["Corda Preta Espiralada"] = {
69186,
},
["Armadura de Pontas Gélidas"] = {
69187,
},
["Eu sou uma Lança"] = {
69191,
},
["Estouro de Foguete"] = {
69192,
},
["Forçar Jogador a Apertar o Cabo do Laçador"] = {
69194,
},
["Praga Lancinante"] = {
69195,
},
["No tronco"] = {
69196,
143975,
163149,
},
["Visual do Espírito Enraivecido"] = {
69197,
69198,
},
["Gatilho dos Aguilhões de Gelo"] = {
69199,
},
["Espírito Enraivecido"] = {
69200,
69201,
},
["Lente de Congelamento Criomático 16"] = {
69202,
69230,
},
["Ajudante Sonolento"] = {
69204,
69205,
79328,
184620,
},
["Escalar o Prédio"] = {
69213,
69214,
69215,
},
["[DND] Holdiay - Love is in the Air - Boss - Table Appear"] = {
69216,
},
["Destrancando Jaula do Crepúsculo"] = {
69217,
},
["[DND] Holiday - Love is in the Air - Summon Table"] = {
69218,
},
["Twilight Prisoner: Dummy from Player"] = {
69219,
},
["Prisioneiro do Crepúsculo: Forçar Lançamento da Jaula"] = {
69220,
},
["Evocar Reflexos"] = {
69223,
},
["Forçar Jogador à Torre 01"] = {
69224,
},
["Forçar Jogador à Torre 02"] = {
69225,
},
["Forçar Jogador à Torre 03"] = {
69226,
},
["Impacto Gelado"] = {
69232,
69233,
69238,
71376,
71377,
71380,
1271074,
},
["Tremer Câmera – Tremor"] = {
69235,
155371,
},
["Aura da Visão de Thrall 00"] = {
69236,
},
["Gás Torpe"] = {
69240,
69244,
69248,
71307,
72270,
72272,
72274,
72276,
212338,
282161,
318913,
318919,
323750,
},
["Guincho da Alma"] = {
69242,
},
["Criar Granada de Moicano"] = {
69243,
},
["Gelogeada"] = {
69245,
69246,
312839,
},
["Teleporte da Visão de Thrall"] = {
69247,
},
["Apertar Cordão 02"] = {
69249,
},
["Forçar Jogador a Lançar a Sequência de Laçador"] = {
69250,
},
["Maldição do Senhor dos Worgens"] = {
69251,
},
["Explosão Gélida"] = {
69252,
153618,
453432,
},
["Evocar Faíscas"] = {
69253,
},
["Andar de Carruagem"] = {
69254,
308685,
317513,
},
["Evocar Cavalo Veloz da Montanha"] = {
69255,
},
["Forçar Lançamento Evocar Cavalo Veloz da Montanha"] = {
69256,
},
["Telescópio de Teste de Guilnéas"] = {
69257,
},
["Forçar Lançamento Telescópio de Guilnéas"] = {
69258,
},
["Aura da Visão de Thrall 02"] = {
69259,
},
["Aura da Visão de Thrall 01"] = {
69260,
},
["Forçaritem Suprimento Militar"] = {
69261,
},
["Cobertura de Suprimentos Militares"] = {
69262,
},
["Armar Explosivos"] = {
69265,
},
["Evocar Visão Veículo"] = {
69266,
77379,
},
["Force Master Ride Bunny"] = {
69267,
77418,
},
["Cortar Auras de Visão"] = {
69268,
77405,
},
["Língua Goblin"] = {
69269,
},
["Língua Guilneana"] = {
69270,
},
["Retorno do Teleporte da Visão de Thrall"] = {
69271,
},
["Preparar Paraquedas"] = {
69272,
},
["Marca do Gelodonte"] = {
69275,
},
["Esporo de Gás"] = {
69278,
69279,
},
["Rodada de Morteiro"] = {
69280,
},
["Impacto de Morteiro"] = {
69281,
124963,
144315,
144316,
144556,
145407,
146027,
148869,
148870,
148871,
148872,
156531,
159112,
159307,
160191,
},
["Jerônimo!"] = {
69282,
},
["Não vá para a luz!: Mestre"] = {
69283,
},
["Raio Invisível"] = {
69289,
86341,
86424,
86822,
91553,
93476,
},
["Esporos Empesteados"] = {
69290,
},
["Inoculado"] = {
69291,
81227,
403021,
},
["Jogador Lançamento IA Raio"] = {
69292,
},
["Pular da Torre"] = {
69295,
},
["Câmera da Invasão"] = {
69296,
69297,
},
["Cancelar Resistência à Praga"] = {
69298,
},
["Estilhaçar Prisão Gélida"] = {
69299,
},
["Tornar Lucius Vulnerável"] = {
69300,
},
["Mestre Enviar Evento 01"] = {
69306,
},
["Enviar Evento 01"] = {
69307,
},
["Evocar Phábio"] = {
69309,
69598,
88384,
},
["Sinalizador do G.O.P.E."] = {
69310,
},
["Evocar Mathiaz"] = {
69311,
69596,
88382,
},
["Evocar Samalandra"] = {
69312,
88383,
156846,
},
["Evocar Néttu"] = {
69313,
69595,
88380,
},
["Evocar Tique"] = {
69314,
69594,
88381,
149900,
157191,
245931,
},
["Morrer em um Incêndio"] = {
69315,
},
["Phábio: Rifle Pronto"] = {
69317,
88397,
},
["Phábio: Rifle Não Pronto"] = {
69318,
88396,
},
["Vida pela Metade"] = {
69319,
},
["Mathiaz: Rifle Pronto"] = {
69320,
88390,
},
["Mathiaz: Rifle Não Pronto"] = {
69321,
88389,
},
["G.O.P.E.: Rifle em Espera"] = {
69322,
88403,
},
["G.O.P.E.: Rifle Não Pronto"] = {
69323,
88402,
},
["Forma Espiritual"] = {
69324,
96568,
96642,
180665,
180822,
349869,
352446,
352749,
353232,
355708,
355789,
360799,
360907,
},
["Montando"] = {
69328,
75935,
75943,
261141,
263139,
272577,
294913,
352560,
358278,
359607,
359716,
362462,
375097,
471342,
1213755,
1213756,
1272083,
1272104,
},
["Voando em uma Mantícora"] = {
69329,
},
["Mestre Enviar Evento 02"] = {
69331,
},
["Enviar Evento 02"] = {
69332,
},
["Enviar Evento 03"] = {
69333,
},
["Enviar Evento 04"] = {
69334,
},
["Enviar Evento 05"] = {
69335,
},
["Desativação de Feitiço de G.O.P.E."] = {
69336,
},
["Mestre Enviar Evento 03"] = {
69337,
},
["Mestre Enviar Evento 04"] = {
69338,
},
["Mestre Enviar Evento 05"] = {
69339,
},
["Evocar Espírito de Águia"] = {
69340,
193756,
194058,
194059,
194060,
205362,
},
["Barco do Amor"] = {
69341,
227150,
227155,
394194,
},
["Enviar Evento 06"] = {
69343,
},
["Mestre Enviar Evento 06"] = {
69344,
},
["Canal do Thrall"] = {
69345,
},
["Gatilho Ocioso Aleatório"] = {
69346,
88387,
},
["Poder Necromântico"] = {
69347,
69753,
},
["Gatilho de \"Protejam-se\""] = {
69348,
88400,
},
["Gatilho de \"Em formação\""] = {
69349,
88404,
},
["Romântico"] = {
69352,
},
["Protegendo-se!"] = {
69353,
},
["Fogo Concentrado!"] = {
69354,
88843,
},
["Segurando uma Bomba"] = {
69356,
},
["Lançamento de Bomba"] = {
69367,
69435,
180034,
180035,
180037,
180094,
184542,
184745,
184746,
194441,
274201,
282710,
287021,
465750,
1250502,
},
["Granada de Azsharita"] = {
69368,
88408,
},
["Evocar Barco do Amor"] = {
69371,
70846,
70863,
},
["Escolhedor de Trilha"] = {
69372,
},
["Lançar Fogo"] = {
69375,
88392,
},
["Projétil de Fumaça"] = {
69376,
},
["Bênção dos Reis Esquecidos"] = {
69378,
72586,
},
["Gatilho de Agro Aleatório"] = {
69379,
88388,
},
["Gatilho de Evento de Bomba do Tique"] = {
69380,
},
["Benevolência da Luz"] = {
69382,
166781,
},
["Fome Negra"] = {
69383,
69384,
217138,
},
["Pergaminho Rúnico de Fortitude"] = {
69385,
},
["Tambores dos Reis Esquecidos"] = {
69386,
},
["Tambores Selvagens"] = {
69388,
78164,
},
["Evocar Espírito de Lobo"] = {
69390,
},
["Bênção Sombria"] = {
69391,
76061,
150244,
150265,
},
["Tentáculo versus Grembul"] = {
69394,
},
["Draco Onyxiano"] = {
69395,
},
["Cavalgar Tentáculo A"] = {
69396,
},
["Rasgar Alma"] = {
69397,
69398,
116274,
116275,
116276,
126199,
126224,
126230,
126231,
131673,
131675,
131677,
184174,
189533,
189547,
190670,
220893,
239810,
249921,
249923,
249924,
259145,
259182,
259186,
259187,
259190,
259191,
330880,
334797,
337667,
337668,
337670,
337671,
337672,
337673,
337674,
337675,
337676,
346330,
410598,
410615,
410616,
},
["Impacto Incinerador"] = {
69401,
69402,
70174,
70175,
202290,
233220,
254256,
270370,
423467,
},
["Cavalgar Tentáculo B"] = {
69407,
},
["Tentáculo versus Belinda"] = {
69408,
},
["Ceifador de Almas"] = {
69409,
69410,
154514,
199853,
201424,
218615,
288307,
343294,
343295,
362771,
362772,
362773,
362774,
362775,
362777,
440002,
448229,
459495,
459496,
469172,
469180,
1241521,
},
["Evocar Naga Atacante"] = {
69411,
},
["Fragmentação Abissal"] = {
69412,
1246803,
},
["Estrangulando"] = {
69413,
70569,
},
["Repulsão Tentacular"] = {
69414,
84566,
},
["Batida com Tentáculo"] = {
69415,
213420,
228731,
231295,
231296,
231298,
267364,
267382,
267385,
271487,
271491,
271596,
277249,
303831,
303832,
304076,
304077,
304079,
304083,
313363,
341839,
343435,
406057,
406058,
456879,
456880,
456884,
1213426,
1213427,
1227280,
1227621,
1243723,
},
["Pedra Rúnica Explosiva"] = {
69417,
392393,
},
["Aura de Restos de Pedra Rúnica"] = {
69418,
},
["Evocar Golpeforte Reforçado"] = {
69419,
},
["Crédito de Pedra Rúnica de Iralisca"] = {
69432,
},
["Guiar Catapulta dos Renegados"] = {
69434,
},
["Coração de Arkkoroc"] = {
69437,
},
["Amostra de Satisfação"] = {
69438,
},
["Cancelar Carregar Coração de Arkkoroc"] = {
69440,
},
["Jato de Perfume"] = {
69445,
},
["Cãozinho-magma"] = {
69452,
},
["Confortar Espírito da Terra"] = {
69453,
},
["Jogador Lançar Evocar Tentáculos"] = {
69457,
},
["Evocar Tentáculos"] = {
69459,
104972,
105535,
244770,
245038,
},
["Jogador Cavalga Tentáculo"] = {
69460,
},
["Criar Espinho Empalador"] = {
69465,
105151,
},
["Drenagem de Calor"] = {
69470,
69471,
357294,
357297,
357303,
357304,
},
["Impacto de Espinho Empalador"] = {
69481,
},
["Desforra Negra"] = {
69482,
69483,
},
["Phase - Quest Zone-Specific 11"] = {
69484,
},
["Phase - Quest Zone-Specific 12"] = {
69485,
},
["Phase - Quest Zone-Specific 13"] = {
69486,
},
["Superaquecimento"] = {
69487,
69488,
86633,
218228,
218229,
357222,
357223,
408509,
412636,
466753,
},
["Amostra de Chocolate"] = {
69489,
},
["Aura de Trevas"] = {
69490,
69491,
71110,
93717,
93718,
93719,
},
["Cosmético – Nuvem de Fumaça Ondulante"] = {
69494,
},
["Colecionador de Patuás"] = {
69510,
},
["Patuá da Sorte"] = {
69511,
},
["Loaned Flying Mound Linked Aura (DND)"] = {
69512,
},
["Confronto Final: Controle de Saída Fora da Área"] = {
69513,
},
["Evocar Morto-vivo"] = {
69516,
},
["Feitiço de Entrada do Tentáculo"] = {
69518,
},
["Saronita"] = {
69521,
},
["Summon Submerge Bunny"] = {
69522,
},
["Ride Submerge Bunny"] = {
69523,
},
["Submerge Bunny Phase - Alliance"] = {
69524,
},
["Seta Sombria Carregada"] = {
69528,
},
["Tributo dos Elfos Sangrentos a Grom"] = {
69530,
},
["Criar Pulseira de Patuás Adoráveis"] = {
69531,
},
["Tributo Draeneico a Uther"] = {
69533,
},
["Evocar Montaria"] = {
69534,
164049,
213960,
270237,
270239,
1220959,
},
["Grifinho"] = {
69535,
},
["Manticorinha"] = {
69536,
},
["Combinação de Gosmita"] = {
69537,
69538,
},
["Tigre Zipao"] = {
69539,
},
["Evocar Gosma Grande"] = {
69540,
},
["Monge Pandaren"] = {
69541,
69800,
},
["Gatilho de Arremessar Calças"] = {
69542,
},
["Gatilho de Arremessar Camisa"] = {
69543,
},
["Gatilho de Lançar Roupas Íntimas"] = {
69544,
},
["Gatilho de Homem Atingido"] = {
69546,
},
["Gatilho de Lançar Água"] = {
69548,
},
["Teleportar até Mestre"] = {
69550,
},
["Teleportar até Mestre (Alcance Mínimo)"] = {
69551,
},
["Combinação de Gosma Grande"] = {
69552,
69553,
},
["Batida do Coração do Mestre do G.O.P.E."] = {
69555,
},
["Desaparecimento do Gatilho"] = {
69556,
88406,
},
["Desaparecimento do Gatilho do Mestre"] = {
69557,
88405,
},
["Gosma Instável"] = {
69558,
},
["Jato de Colônia"] = {
69563,
},
["Padejado!"] = {
69572,
},
["Corte em Arco"] = {
69579,
},
["Carne Pustulante"] = {
69581,
198547,
},
["Teleportar para Valormok"] = {
69588,
},
["Evocar Imagem de Andorel"] = {
69589,
},
["Forçar Jogador a Evocar Andorel"] = {
69590,
},
["Jogar Camisa"] = {
69593,
},
["Evocar Salamandra"] = {
69597,
245677,
361068,
389552,
},
["Aumentar Dano Mágico 222"] = {
69599,
},
["Jogar Calças"] = {
69600,
},
["Jogar Roupas Íntimas"] = {
69601,
},
["Posição Congelada"] = {
69609,
},
["Combinação dos Bônus de Gosma Grande"] = {
69610,
69611,
69617,
},
["Detonação de Superfície a Superfície"] = {
69612,
},
["Jogar Água"] = {
69614,
170668,
361921,
365330,
365433,
399513,
399682,
399683,
399686,
399698,
399703,
401112,
451050,
},
["Impacto de Pedregulho"] = {
69620,
80453,
},
["Sinal de Estilhaçar Goblin"] = {
69621,
},
["Jogador Ejeta Voluntariamente da Nave"] = {
69623,
},
["Evocar Sacerdote Voador"] = {
69624,
},
["Gosto de Sangue"] = {
69634,
73858,
213738,
372011,
372012,
},
["Aura de Extintor de Incêndio"] = {
69635,
},
["Aparecimento do Carniçal Enraivecido"] = {
69636,
},
["Aparecimento do Mandingueiro Revivido"] = {
69639,
},
["Ajudande Grifo/Mantícora - Aura de Checagem de Montaria"] = {
69641,
368791,
},
["Gatilho de Gosma Instável"] = {
69644,
},
["Determinação Desesperada"] = {
69647,
},
["Tomar Terrenos de Frente para a Praia"] = {
69648,
},
["Jorro d'Água (Si Mesmo)"] = {
69657,
},
["Evocação (Somente Visual)"] = {
69659,
},
["Força o Jogador a Evocar Goblin de Laboratório"] = {
69661,
},
["Lavanderia de Aquanos"] = {
69664,
377715,
},
["Disfarce de Fendessol"] = {
69672,
70973,
70974,
},
["Disfarce do Pacto de Prata"] = {
69673,
70971,
70972,
},
["Infecção Mutante"] = {
69674,
69706,
70003,
70004,
70005,
70006,
70090,
},
["Cosmético – Estado Alpha 50%"] = {
69676,
},
["Kel'thuzinho"] = {
69677,
},
["Artilharia de Foguetes"] = {
69678,
69679,
70609,
71371,
},
["Mini Impacto Gélido"] = {
69681,
},
["Concentração de Kel'thuzinho"] = {
69682,
},
["Kel'thuzinho Passivo"] = {
69683,
},
["Mudança de Fase 1: Cordilheira Esquecida"] = {
69684,
},
["Forçar Lançamento de Mudança de Fase 1: Cordilheira Esquecida"] = {
69685,
},
["Pageando Raptores"] = {
69704,
},
["Abaixo de Zero"] = {
69705,
380154,
},
["Libertar o Raptor"] = {
69707,
},
["Aumentar Dano Mágico 250"] = {
69709,
},
["Anulação da Invisibilidade da Jaula do Javatusco de Mulgore"] = {
69721,
},
["Criar Lâminas Antigas Forjadas por Dragões"] = {
69722,
},
["Aura do Ajudante do Lich OnKill"] = {
69731,
},
["Aura do Ajudante do Lich"] = {
69732,
},
["Cura por Cauterização"] = {
69733,
69734,
284973,
285026,
405116,
},
["Ajudante do Lich OnSummon"] = {
69735,
},
["Aura do Ajudante do Lich Remover"] = {
69736,
},
["Estilhaço Reluzente da Escama - Efeito ao Equip"] = {
69739,
},
["GAF"] = {
69743,
},
["Gerador de Área de Furtividade"] = {
69744,
135158,
},
["General Trigger 2 to Vehicle"] = {
69745,
},
["General Trigger 1 From Passenger 2"] = {
69748,
},
["Estilhaço Reluzente da Escama Curar o Selecionador"] = {
69749,
},
["Gosma Irradiante Fraca"] = {
69750,
69751,
},
["Ver Invis de Missão 3"] = {
69752,
69915,
73205,
75334,
77669,
77698,
77933,
78040,
82335,
83906,
85077,
88514,
88653,
88703,
90907,
92479,
92901,
97743,
100467,
103797,
104161,
105110,
106110,
106278,
110052,
},
["Estilhaço Purificado de Escama Curar o Selecionador"] = {
69754,
},
["Estilhaço Purificado de Escama - Efeito ao Equip"] = {
69755,
},
["Arnês Bélico"] = {
69756,
146989,
190732,
193918,
244142,
},
["Menção Honrosa dos Filhos de Hodir"] = {
69757,
},
["Gosma Irradiante"] = {
69760,
69761,
},
["Magia não Encadeada"] = {
69762,
},
["Ruptura do Atordoamento"] = {
69763,
69764,
69765,
70200,
},
["Evocar Muralha de Gelo"] = {
69767,
69768,
},
["Criar Fogos de Artifício Roxos Perpétuos"] = {
69773,
},
["Criar Ídolo de Ogro Entalhado"] = {
69777,
},
["Inundação de Gosmas"] = {
69782,
69783,
69785,
69788,
69789,
69796,
69797,
69798,
69799,
69801,
69802,
},
["Destruir Muralha"] = {
69784,
70224,
70225,
137517,
},
["Feitiço de Táxi da Estação Sul da Foguetovia para Cidade Goblínica"] = {
69791,
},
["Force Player Ride Submerge Bunny"] = {
69792,
},
["Forçar Lançamento Montar Girocóptero"] = {
69793,
},
["Evocar Girocóptero"] = {
69794,
92676,
93054,
157260,
157876,
276249,
277238,
280606,
299855,
383484,
383741,
},
["Gatilho de Inundação de Gosmas"] = {
69795,
},
["Gatilho de Dragão Crepuscular"] = {
69803,
},
["Forçar Lançamento de Gatilho de Dragão Crepuscular"] = {
69804,
},
["Estandarte de Batalha Rompe-céus"] = {
69808,
},
["Estandarte de Batalha Kor'kron"] = {
69809,
141394,
},
["Evocar Estandarte de Batalha Rompe-céus"] = {
69810,
},
["Evocar Estandarte de Batalha Kor'kron"] = {
69811,
},
["Morte?"] = {
69812,
},
["Combatente do Gás: Torrente de Gás"] = {
69813,
},
["Forçar Teleporte de Queda para Morte"] = {
69814,
},
["Evocar Carniçal Enraivecido"] = {
69817,
69818,
},
["Evocar Kodo Andarilho do Sol"] = {
69820,
},
["Combatente do Gás: Mangueira de Gás"] = {
69821,
},
["Cancelar Morte Fingida"] = {
69825,
},
["Evocar Nobre Kodo Andarilho do Sol"] = {
69826,
},
["Emboscada do Temível Totem!"] = {
69827,
69834,
},
["Clone dos Salões da Reflexão"] = {
69828,
69837,
},
["Explosão de Gosma Instável"] = {
69832,
69833,
69839,
},
["Evocar Abominação Claudicante"] = {
69835,
},
["Evocar Mandingueiro Revivido"] = {
69836,
},
["Reforjar Quel'Delar"] = {
69838,
},
["Evocar Explosão de Gosma Instável"] = {
69840,
},
["Sopro de Fogofrio"] = {
69841,
150101,
150102,
284911,
},
["Seleção de Alvo dos Salões da Reflexão"] = {
69843,
},
["Cor do Vértice: Vermelho Claro"] = {
69844,
},
["Clavada"] = {
69851,
203671,
257088,
},
["Transformar Kalecgos em Kalec"] = {
69852,
},
["Crédito de Morte de Malicion"] = {
69853,
},
["Evocar Crocolisco do Pântano"] = {
69854,
},
["Curar Montanhista Ferido"] = {
69855,
},
["Provocar Arthas"] = {
69857,
},
["Roubo do Estandarte de Koroth"] = {
69858,
},
["Visual de Caldeirão das Almas"] = {
69859,
},
["Visual do Fantasma dos Salões da Reflexão"] = {
69861,
},
["Isca Sombria"] = {
69862,
},
["Sob as Sombras Entristecidas"] = {
69863,
},
["Desabrochar dos Sertões"] = {
69867,
},
["Ride Vehicle [TEST]"] = {
69870,
},
["Torrente de Peste"] = {
69871,
},
["Forçar Lançamento de Evocação de Sombras"] = {
69872,
},
["Cosmético – Ataque de Combate 1M (Impacto)"] = {
69873,
},
["Recuperado"] = {
69874,
1216088,
},
["Aparição de PNJ Armipotente - Orgrimmar"] = {
69875,
},
["Invis Maior"] = {
69876,
69918,
},
["Transformação do General de Brigada da Aliança (Ventobravo)"] = {
69877,
},
["Evocar Vinha"] = {
69878,
154810,
},
["Evocar Míssil de Alma Chorosa"] = {
69881,
},
["Consumir Sombra"] = {
69883,
},
["Consumir Aura de Sombra"] = {
69884,
},
["Enervado"] = {
69885,
346361,
456865,
457018,
1221402,
},
["Salto para Unidade"] = {
69886,
82435,
},
["Cancelar Aplicação de Crédito de Gelo"] = {
69888,
},
["Copiar Arma (Sem Ameaça)"] = {
69891,
69893,
153698,
},
["Copiar Arma da Mão Secundária (Sem Ameaça)"] = {
69892,
69896,
},
["Jogar Artefato Inestimável"] = {
69897,
104959,
201175,
201176,
434659,
434661,
434662,
},
["Refletir Feitiço"] = {
69901,
},
["Canal de Cadeia Arcana"] = {
69907,
},
["Suicídio (Sem Log) – Salões da Reflexão"] = {
69908,
},
["Temperar Quel'Delar"] = {
69922,
},
["Gatilho Sem Sentido"] = {
69928,
88391,
},
["Torrente Espiritual"] = {
69929,
},
["Golpe Pernicioso"] = {
69933,
},
["Forçar Lançamento de Gatilho Sem Sentido"] = {
69935,
},
["Visualização de Imagem Espelhada"] = {
69940,
},
["Fase Normal + Encontro da Masmorra 1"] = {
69942,
108333,
},
["Forçar Lançamento de Evocar Gargall"] = {
69943,
},
["Criar Sinalizador do G.O.P.E."] = {
69944,
},
["Forçar Lançamento de Sinalizador do G.O.P.E."] = {
69945,
},
["Evocar Girocóptero Militar"] = {
69946,
},
["Evocar Pedrisco de Basalto"] = {
69947,
},
["Forçar Lançamento de Atualização Invs de Ruínas de Nordressa"] = {
69950,
},
["Batida do Coração de Assistente Arcano"] = {
69951,
},
["Ver Portal da Torre"] = {
69952,
93380,
},
["Portal de Torre"] = {
69953,
},
["Abrir Portal dos Magos"] = {
69954,
168623,
196603,
},
["Desaparecimento de Almas Chorosas"] = {
69955,
},
["Devolver Quel'Delar Temperada"] = {
69956,
},
["Glifo de Golpe do Flagelo"] = {
69961,
},
["Evocar Quel'Delar Má"] = {
69966,
},
["A rispidez necessária: Evocar Jogador do Flamingo de Bondebico 000"] = {
69971,
},
["A rispidez necessária: Evocar Jogador do Flamingo de Bondebico 001"] = {
69976,
},
["A rispidez necessária: Evocar Jogador do Flamingo de Bondebico 002"] = {
69977,
},
["A rispidez necessária: Evocar Jogador do Flamingo de Bondebico 003"] = {
69978,
},
["A rispidez necessária: Evocar Jogador do Flamingo de Bondebico 004"] = {
69979,
},
["A rispidez necessária: Evocar Jogador do Flamingo de Bondebico 005"] = {
69980,
},
["A rispidez necessária: Evocar Jogador do Flamingo de Bondebico 006"] = {
69981,
},
["A rispidez necessária: Evocar Jogador do Flamingo de Bondebico 007"] = {
69982,
},
["A rispidez necessária: Desaparecer Jogadores do Flamingo de Bondebico"] = {
69987,
},
["Alvo de chute a gol: Som do Asa da Morte 4"] = {
69988,
},
["A rispidez necessária: Aura na Missão"] = {
69990,
},
["Fala, troll, que eu te escuto: Aura de Gatilho de Troll"] = {
69991,
},
["Lançar Futebomba"] = {
69992,
69993,
},
["Inteligência"] = {
69994,
286533,
},
["Fala, troll, que eu te escuto: Gatilho de Fala do Adivinho Jubafria"] = {
69995,
},
["Pergaminho Rúnico da Inteligência"] = {
69996,
},
["Efeito Secundário de Batendo em Você de Abominação Verde"] = {
70001,
},
["Efeito de Batendo em Você de Abominação Verde"] = {
70002,
},
["Crédito pela Morte do Adivinho SE"] = {
70007,
},
["Crédito pela Morte do Adivinho SO"] = {
70008,
},
["Crédito pela Morte do Adivinho O"] = {
70009,
},
["Entregar Armas Confiscadas"] = {
70011,
},
["Redimido"] = {
70012,
290792,
},
["Compulsão Quel'Delar"] = {
70013,
},
["A rispidez necessária: Evocar Bucaneiro de Borraquilha"] = {
70015,
},
["Disparo do Canhão da Belonave"] = {
70017,
70021,
70246,
110254,
110255,
},
["Escalar o Morro"] = {
70018,
70019,
70020,
70024,
70025,
70026,
},
["Visual de Bomba Gélida Adquirindo Alvo"] = {
70022,
},
["Tubalâmina"] = {
70027,
},
["Faça as malas - Missão Cumprida"] = {
70032,
},
["Faça as malas: Evocar o Girocóptero do Milo"] = {
70035,
},
["Viajando no Giro do Milo"] = {
70036,
},
["Grande Arnês Bélico"] = {
70038,
},
["Ver Pedras do Túnel de Cristálgida - Ver Invis de Missão 1"] = {
70042,
},
["Ver Milo Girapontada - Ver Invis de Missão 2"] = {
70044,
},
["Invisibilidade do Milo Girapontada - Invis Missão 2"] = {
70045,
},
["Uma viagem à Altaforja - Missão Cumprida"] = {
70046,
},
["Siga aquele girocóptero - Iniciar Missão"] = {
70047,
},
["[DND] Lich Pet"] = {
70049,
70050,
},
["Chutar Futebomba"] = {
70051,
70052,
},
["Reviver Campeão"] = {
70053,
},
["ID da Facção: Horda"] = {
70056,
70059,
70060,
},
["ID da Facção: Aliança"] = {
70057,
70058,
70061,
1219330,
},
["Chute a gol: Sinalizar de Volta para Retalhador"] = {
70062,
},
["Fúria da Gélido Lamento"] = {
70063,
72350,
72351,
},
["Morte pelo Espinheiro"] = {
70064,
},
["Evocação do Tentáculo de Espinheira"] = {
70066,
},
["Gatilho Periódico de Inundação de Gosmas"] = {
70069,
},
["Fala, troll, que eu te escuto: Missão Cumprida"] = {
70071,
},
["Fala, troll, que eu te escuto: Iniciar Missão"] = {
70072,
},
["Spray Químico"] = {
70074,
227376,
},
["Chute a gol: Evocar Bucaneiro de Borraquilha"] = {
70075,
},
["Afago da Morte"] = {
70078,
195292,
282128,
285213,
288415,
290540,
290557,
391877,
391885,
},
["Cancelar Gatilho Periódico de Inundação de Gosmas"] = {
70079,
},
["Ciclone de Fogo"] = {
70085,
87508,
98443,
237591,
428986,
},
["Chute a gol: Marca do Gato Aura e Invis"] = {
70086,
},
["Queimadura"] = {
70087,
86426,
188045,
192433,
376956,
407487,
428661,
428663,
441558,
1253913,
},
["DefinirVida (100%)"] = {
70088,
},
["Morte-viva"] = {
70089,
444633,
444634,
},
["Efeito do Ciclone de Fogo"] = {
70091,
},
["Gatilho de Escravo"] = {
70098,
},
["Aura de Gatilho de Escravo"] = {
70099,
},
["Gatilho de Formação de Escravo"] = {
70100,
},
["Evocação do Ciclone de Fogo"] = {
70101,
},
["Medo do Ciclone de Fogo"] = {
70102,
},
["Teleportar para Nave Inimiga"] = {
70104,
},
["Phase - Quest Zone-Specific 05 - BS"] = {
70105,
},
["Gelado até os Ossos"] = {
70106,
137085,
144216,
200202,
210268,
342736,
342744,
386855,
},
["Frio Saturador"] = {
70107,
70109,
370898,
381773,
431145,
},
["Visual de Nuvem de Terra Ácida (Roxo)"] = {
70108,
},
["Efeito do Script do Beijo da Amante"] = {
70110,
},
["Aura Empoeirada"] = {
70111,
337583,
},
["Fingir de Morto Permanente (Em Chamas)"] = {
70112,
},
["Disparada – Sem Visual"] = {
70113,
},
["Ameaça (5k) – Somente Jogador"] = {
70114,
79246,
},
["1% de Aura de Ameaça"] = {
70115,
74500,
},
["Verificação de Ausência"] = {
70119,
},
["No Convés do Rompe-céus"] = {
70120,
},
["No Convés do Martelo de Orgrim"] = {
70121,
},
["Frio Virulento"] = {
70123,
},
["Caça às Girafas"] = {
70124,
},
["Sinalizador Gélido"] = {
70126,
92307,
},
["Bofetada Mística"] = {
70127,
70128,
},
["Caça às Presas"] = {
70129,
},
["Nevasca Potencializada"] = {
70130,
70131,
70132,
},
["Lâmina Envenenada"] = {
70133,
164460,
170689,
177940,
177943,
412236,
412245,
451758,
1239775,
},
["Teste de Veículo"] = {
70143,
},
["Efeito do Crédito de Classe"] = {
70146,
},
["Dun Morogh – Vale Cristálgida – Periódico de Crédito de Classe"] = {
70147,
},
["Dun Morogh - Vale Cristálgida - Forçar Lançamento de Crédito de Classe"] = {
70148,
},
["Jogador Abre Jaula de Costagulha"] = {
70149,
},
["Arremessar Tocha (Atacar 1M)"] = {
70152,
124200,
},
["Javaliço de Montaria"] = {
70154,
},
["Soprar Trompa do Desafio"] = {
70155,
},
["Evocar Incendiário Costagulha"] = {
70156,
},
["Garrafa Verde"] = {
70158,
71630,
71702,
71826,
},
["Garrafa Laranja"] = {
70160,
71627,
71703,
71827,
},
["Lançar Machado"] = {
70161,
159318,
237870,
237879,
237880,
237881,
237882,
237886,
244206,
252324,
262152,
262153,
},
["MENOR DE DEFESA"] = {
70163,
},
["Evocar Javali de Assalto Costagulha"] = {
70165,
},
["Muralha Impenetrável de Escudos"] = {
70166,
},
["Force Player to Summon Boar"] = {
70167,
},
["Jato de Vômito"] = {
70169,
70176,
78830,
},
["[DND] Dustfall"] = {
70179,
},
["Feitiço Defensivo do PNJ Amigável"] = {
70187,
},
["Análise de Ar Perfumado"] = {
70192,
},
["Mudança de Fase de Quel'Delar"] = {
70193,
},
["Vínculo Negro"] = {
70194,
139358,
180796,
186262,
186273,
246943,
246944,
246945,
274646,
289165,
289168,
329326,
329431,
1223253,
},
["[PH] Portable Hole"] = {
70195,
},
["Lança de Empalação"] = {
70196,
71443,
122220,
122224,
126415,
191927,
191946,
191975,
191977,
192094,
193183,
268796,
1302943,
1302944,
1302945,
1302946,
1302948,
},
["Emergência 171: Forçar Lançamento Gerador Sobrecarregado Mestre"] = {
70197,
},
["Emergência 171: Evocar Gerador Sobrecarregado"] = {
70198,
},
["Retirada Ofuscante"] = {
70199,
},
["É Val'kyr"] = {
70203,
},
["Domar Javali"] = {
70214,
},
["Inchaço Gasoso"] = {
70215,
70672,
},
["Tame Boar Trigger"] = {
70216,
},
["Atordoamento para Domar Javali"] = {
70217,
},
["Rede de Javali"] = {
70218,
},
["Seleção de Alvo Corpo a Corpo"] = {
70219,
70222,
70294,
70295,
},
["Emergência 171: Desaparecer Gerador Sobrecarregado"] = {
70220,
},
["Evocar Javali de Crinavalha"] = {
70221,
},
["Emergência 171: Mestre Gerador Sobrecarregado"] = {
70223,
},
["Emergência 171: Visual do Gerador Sobrecarregado"] = {
70226,
},
["Sangue Potencializado"] = {
70227,
70232,
70304,
70320,
70711,
141484,
141504,
},
["Perfume \"VITÓRIA\""] = {
70233,
},
["Perfume \"Encantadora\""] = {
70234,
},
["Perfume \"Para Sempre\""] = {
70235,
},
["Emergência 171: Visual do Vazamento do Fogão"] = {
70236,
},
["Emergência 171: Forçar Lançamento Vazamento do Fogão Mestre"] = {
70238,
},
["Emergência 171: Vazamento do Fogão Mestre"] = {
70239,
},
["Emergência 171: Desaparecer Vazamento do Fogão"] = {
70240,
},
["Emergência 171: Evocar Vazamento do Fogão Mestre"] = {
70241,
},
["Colônia \"Bravata\""] = {
70242,
},
["Colônia \"INCONDICIONAL\""] = {
70243,
},
["Colônia \"Feitiçaria\""] = {
70244,
},
["Emergência 171: Forçar Lançamento de Leito Fumegante Pré-lançado Mestre"] = {
70245,
},
["Emergência 171: Leito Fumegante Mestre"] = {
70247,
},
["Emergência 171: Desaparecer Leito Fumegante"] = {
70248,
},
["Emergência 171: Evocar Leito Fumegante"] = {
70249,
},
["Emergência 171: Visual de Leito Fumegante"] = {
70250,
},
["Emergência 171: Leito Fumegante Pré-lançado Mestre"] = {
70251,
},
["Emergência 171: Evocar Gasômato"] = {
70252,
},
["Emergência 171: LançarIA Gasômato Mestre"] = {
70253,
},
["Emergência 171: Gasômato Mestre"] = {
70254,
},
["Emergência 171: Desaparecer Gasômato"] = {
70255,
},
["Emergência 171: Fluxo de Gás do Gasômato"] = {
70256,
},
["Emergência 171: Explosão do Gasômato"] = {
70259,
},
["Emergência 171: Gasômato Lança Script para Personagem"] = {
70260,
},
["Validação"] = {
70261,
70364,
70505,
73301,
73328,
73329,
},
["Emergência 171: Explosão + Fogo"] = {
70262,
},
["Captura da Bandeira"] = {
70263,
70365,
70506,
401576,
},
["Crédito de Thalorien Buscalva"] = {
70265,
},
["Provocar Carniçais Invasores"] = {
70266,
},
["Provocar Saqueadores de Cripta"] = {
70267,
},
["Emergência 171: Invis 1 de Missão do Analista de Sinistros"] = {
70268,
},
["Manto de Garrafuso"] = {
70287,
},
["Botas Cenarianas Abençoadas"] = {
70555,
},
["Efeito de Passar de Nível – Vermelho"] = {
70288,
},
["Armadilha de Repelir Capanga da Coroa"] = {
70289,
},
["Chamado de Repelir Capanga da Coroa"] = {
70290,
},
["Cunhalva"] = {
70291,
70305,
70306,
71323,
71325,
},
["Golpe Glacial"] = {
70292,
71316,
342240,
384357,
466467,
466469,
470194,
},
["Controlador de Orbe – Ativar"] = {
70293,
},
["Defendendo o Ponto"] = {
70297,
73321,
350088,
},
["Visual do Redemoinho (Quel'Delar)"] = {
70300,
},
["Evocar Aliança"] = {
70301,
},
["Poeira Cegante"] = {
70302,
127952,
353202,
},
["Ataque-me"] = {
70303,
73317,
146539,
150425,
153324,
183507,
209879,
211013,
234280,
240004,
247133,
319546,
404519,
411258,
447441,
},
["Evocar para Aliança"] = {
70307,
},
["Transformação Mutante"] = {
70308,
70311,
70402,
70405,
71503,
},
["Arremesso Dilacerante"] = {
70309,
174500,
204201,
204207,
204209,
214433,
},
["Horde Defense Credit"] = {
70310,
},
["Recapturando"] = {
70312,
70315,
},
["Guarda-cérebro"] = {
70313,
},
["Vá Embora"] = {
70314,
73316,
},
["As economias de uma vida: Entregue as chaves"] = {
70318,
},
["As economias de uma vida: Forçar Lançamento Evocar o Carango"] = {
70319,
},
["As economias de uma vida: Evocar o Carango"] = {
70321,
},
["As economias de uma vida: Carango Derrapa"] = {
70325,
},
["As economias de uma vida: Carango - Gatilho de Repulsão"] = {
70329,
},
["As economias de uma vida: Carango - Repulsão"] = {
70330,
},
["Peste Necrótica"] = {
70337,
70338,
},
["Mod de Dano do Chefe Amigável"] = {
70339,
},
["Fúria do Leão"] = {
70340,
},
["Poça de Visgo"] = {
70341,
70342,
70343,
70346,
160343,
160348,
221115,
221116,
221119,
221121,
331083,
404837,
404838,
404839,
406561,
406657,
406670,
406685,
406692,
406723,
411457,
413660,
432875,
432910,
432913,
436856,
436868,
},
["Aumentar Monte"] = {
70345,
91861,
94639,
119937,
143463,
},
["Mochila-foguete Usável"] = {
70348,
},
["Evocar Barril"] = {
70349,
122167,
262672,
369354,
},
["Carregar Barril"] = {
70350,
131820,
184732,
184733,
249732,
260516,
289024,
302318,
306708,
312430,
317266,
317397,
329088,
1235262,
1241997,
},
["Experimento Instável"] = {
70351,
},
["Variável da Gosma"] = {
70352,
},
["Variável do Gás"] = {
70353,
},
["Resgatar Aldeão Escravizado"] = {
70354,
},
["Efeito da Cuspidela de Fogo"] = {
70357,
},
["Evocar Carnisservos"] = {
70358,
},
["Efeito de Evocar Carnisservos"] = {
70359,
},
["Comer Gosma"] = {
70360,
},
["Forja de Mograine"] = {
70366,
},
["Chama Azul da Forja"] = {
70367,
},
["Efeito de Caminhada Subaquática"] = {
70368,
},
["Evocar Horror Claudicante"] = {
70372,
191759,
},
["Drenagem de Poder do Veículo da Abominação"] = {
70385,
},
["As economias de uma vida: Escada de Corda - Cobertura"] = {
70389,
},
["As economias de uma vida: Escada de Corda"] = {
70390,
},
["Marca Negra"] = {
70392,
142037,
240127,
257004,
257005,
},
["Talho de Carniçal"] = {
70396,
},
["Corrupção do Arauto Infernal"] = {
70401,
70424,
},
["Fita do Precioso"] = {
70404,
72968,
},
["Gates of Mulgore Kill Credit"] = {
70406,
},
["Polimorfia: Aranha"] = {
70410,
72106,
},
["Visão de Olhos de Águia"] = {
70411,
},
["Rojão"] = {
70413,
},
["Transformar Invisível"] = {
70414,
282527,
430713,
},
["Cosmético – Área em Chamas 0.5 (EnquantoMorto)"] = {
70415,
},
["O novo você: Criar Balangandã Brilhoso Cobertura"] = {
70417,
},
["Direcionamento à Distância"] = {
70418,
70419,
},
["Criar Espírito dos Taurens"] = {
70420,
},
["Maldição Vampírica"] = {
70423,
},
["Rastejante de Pesadelo"] = {
70427,
},
["Sangrar"] = {
70432,
},
["Golpe Profano"] = {
70437,
},
["Sussurro de Raide da Transformação Mutante"] = {
70438,
},
["Subtração de Áspide: Criar Cobertura de Áspide Irritada"] = {
70441,
},
["Criar Áspide Irritada"] = {
70442,
},
["Teleportar Jogadores ao Reiniciar"] = {
70446,
71284,
},
["Adesivo da Gosma Volátil"] = {
70447,
},
["Ímpeto Vampírico"] = {
70449,
},
["Lançamento Gélido"] = {
70452,
},
["Aura Vinculada à Erupção de Gosma"] = {
70453,
},
["O novo você: Criar Óculos Maneiros Cobertura"] = {
70454,
},
["O novo você: Criar Roupa Nova Estilosa Cobertura"] = {
70455,
},
["Busca Periódica por Erupção de Gosma"] = {
70457,
},
["Sementes Reconfortantes"] = {
70458,
},
["Efeito de Busca por Erupção de Gosma"] = {
70459,
},
["Jatos de Chama Fria"] = {
70460,
99286,
},
["Armadilha de Chama Fria"] = {
70461,
},
["Cosmético – Frenesi Corujante"] = {
70462,
},
["Salva de Lanças de Gelo"] = {
70464,
},
["Raio de Luz da Nascente do Sol"] = {
70466,
},
["Raio da Forja de Mograine"] = {
70471,
},
["Um quaquilhão de paçoquinhas?!: Pedregulho Flamejante"] = {
70472,
},
["Um quaquilhão de paçoquinhas?!: Evocar Pedregulho Flamejante do Lançador"] = {
70473,
},
["Aura de Raio de Luz da Nascente do Sol"] = {
70474,
},
["Nuvem de Insetos Gigante"] = {
70475,
},
["Ritos Funéreos"] = {
70476,
},
["Purificar Quel'Delar"] = {
70477,
70548,
},
["Jaka'Cola"] = {
70478,
70483,
165312,
165334,
201134,
462426,
466393,
466394,
466396,
},
["Liberação do Espírito"] = {
70479,
70480,
70481,
70482,
134229,
262189,
},
["Evocar Insetos Pestilentos"] = {
70484,
},
["Salto para um Local Aleatório"] = {
70485,
},
["Jaka'Cola: Jogar fora Vazia"] = {
70486,
},
["Visual do Escudo Sacro"] = {
70491,
},
["Erupção de Gosma"] = {
70492,
},
["Ira de Quel'Delar"] = {
70493,
},
["Cosmético – Explosão, Sombra"] = {
70494,
74348,
},
["Efeito de Evocar Espíritos Torpes"] = {
70497,
70499,
},
["Espíritos Torpes"] = {
70498,
},
["Periódico Visual de Evocar Espíritos Torpes"] = {
70500,
},
["Busca de Alvo do Movimento do Espírito Torpe"] = {
70501,
},
["Busca de Alvo do Dano do Espírito Torpe"] = {
70502,
70534,
},
["Aura do Limiar das Sombras"] = {
70504,
},
["Summon Shadow's Edge Bunny"] = {
70508,
},
["Explosão Azul"] = {
70509,
296209,
},
["Sequela de Gelo"] = {
70518,
},
["Sequela de Gelo 2"] = {
70520,
},
["Tonteira de Negraluna"] = {
70523,
},
["Chamado de Jaina"] = {
70525,
70527,
70623,
},
["Summon Axe Bunny"] = {
70526,
},
["Mestre Evocar Machado"] = {
70528,
},
["Evocar Machado do Limiar das Sombras"] = {
70529,
},
["Proteção contra Raio de Gosma Volátil"] = {
70530,
},
["Evocar Montaria de Punhossangue"] = {
70531,
},
["Evocar Vanguarda de Punhossangue (Frente)"] = {
70532,
},
["Evocar Vanguarda de Punhossangue (Traseira)"] = {
70533,
},
["Alarme de Espírito"] = {
70536,
70545,
70546,
70547,
},
["Evasiva de Rejuvenescimento"] = {
70538,
},
["Gosma Regurgitada"] = {
70539,
},
["Prisão Gelada"] = {
70540,
383075,
383149,
},
["Infestar"] = {
70541,
170139,
170155,
170156,
170193,
170194,
170195,
191639,
277567,
277774,
277779,
277781,
277786,
277791,
277803,
278440,
278444,
278456,
442257,
442259,
443325,
443654,
443655,
443656,
443657,
450528,
1240586,
1308864,
1308865,
1309382,
1309398,
1311050,
1311053,
1312066,
},
["Talho Mutante"] = {
70542,
},
["Pegadas Floridas"] = {
70544,
},
["Perneiras da Morte Tecida"] = {
70550,
},
["Botas de Gelo da Morte"] = {
70551,
},
["Perneiras Tecelume"] = {
70552,
},
["Sandálias da Consagração"] = {
70553,
},
["Culotes da Natureza Incontida"] = {
70554,
},
["Perneiras Laminatas"] = {
70556,
},
["Pisantes da Morte Iminente"] = {
70557,
},
["Perneiras Infusas em Raio"] = {
70558,
},
["Botas Almaterrena"] = {
70559,
},
["Guarda-pernas Dracônicos Lascossos"] = {
70560,
},
["Botinas Firmes como Rocha"] = {
70561,
},
["Coxotes Puriaço"] = {
70562,
},
["Protetores da Vida"] = {
70563,
},
["Coxotes da Morte Dolorosa"] = {
70565,
},
["Esmaga-osso Congelado no Inferno"] = {
70566,
},
["Pilares do Poder"] = {
70567,
},
["Botas do Levante Majestoso"] = {
70568,
},
["Force Player to Summon Wolf"] = {
70570,
},
["Visual de Área Sagrada"] = {
70571,
},
["Garra da Agonia"] = {
70572,
133325,
191030,
},
["Coração Doce"] = {
70574,
70575,
70576,
70577,
70578,
70579,
70580,
70581,
},
["Atordoamento do Lich Rei"] = {
70583,
},
["Evento de Arremessar"] = {
70585,
70587,
},
["Arremessar Quel'Delar"] = {
70586,
70700,
},
["Lich Rei Repele Martelo"] = {
70590,
},
["Garganta do Pesadelo"] = {
70593,
},
["Seta Criomortis"] = {
70594,
70599,
},
["Lançamento do Vingador da Luz"] = {
70595,
},
["Falha na Bola de Fogo"] = {
70597,
},
["Fúria de Sindragosa"] = {
70598,
70608,
171686,
190778,
224399,
},
["Evocar Vingador da Luz"] = {
70603,
},
["Vingador da Luz"] = {
70606,
251079,
251080,
288631,
1251666,
1251667,
1251669,
1251670,
1251671,
1253867,
1253868,
1253869,
1253870,
1253871,
},
["Falha no Teleporte"] = {
70607,
},
["Checagem Periódica de Falha do Evento"] = {
70610,
},
["Checagem de Falha do Evento"] = {
70611,
},
["Pug Esperto"] = {
70613,
},
["FdA Especial"] = {
70614,
},
["Falha na Invisibilidade"] = {
70621,
},
["Gar'dul está no Comando"] = {
70622,
},
["Punhossangue está no Comando"] = {
70624,
},
["Sequela de Gelo – Fingir de Morto"] = {
70630,
},
["Brandir Tocha"] = {
70631,
424546,
},
["Pulverizar Vísceras"] = {
70633,
},
["Chamado de Sylvana"] = {
70636,
70638,
70639,
70642,
},
["Transformar em Não interage"] = {
70637,
},
["As pinturas rupestres: Ponto Cego do Jogador"] = {
70641,
},
["Zap Vegard Bunny"] = {
70643,
},
["Evocar Vegard"] = {
70644,
},
["Correntes de Sombras"] = {
70645,
118783,
},
["Amor – Criar Livro-caixa do Choroso"] = {
70646,
},
["Criar Kit de Colecionador de Patuás Adoráveis"] = {
70648,
},
["As pinturas rupestres: Efeito de Tela do Jogador"] = {
70649,
},
["Item - Bônus 2P Tanque de Cavaleiro da Morte T10"] = {
70650,
},
["Raio do Portal de Fogo"] = {
70651,
},
["Item - Bônus 4P Tanque de Cavaleiro da Morte T10"] = {
70652,
},
["Lich Rei Fulmina o Jogador"] = {
70653,
},
["Item - Bônus 2P Corpo a Corpo de Cavaleiro da Morte T10"] = {
70655,
},
["Item - Bônus 4P Corpo a Corpo de Cavaleiro da Morte T10"] = {
70656,
},
["Vantagem"] = {
70657,
353566,
385380,
385382,
386611,
},
["Item - Bônus 2P de Restauração de Druida T10"] = {
70658,
},
["Dispositivo de Prazer Gnômico"] = {
70660,
},
["Capturing The Unknown: See Invis Target Bunny 1"] = {
70661,
},
["Cosmético – Portal, Sombra"] = {
70662,
},
["Item - Bônus 4P de Restauração de Druida T10 (Rejuvenescer)"] = {
70664,
},
["Aparecimento de Alma"] = {
70665,
},
["Alma Aprisionada"] = {
70666,
72611,
209236,
351708,
},
["Som de Aparecimento da Gélido Lamento"] = {
70667,
},
["Aparecimento do Verme Pútrido"] = {
70668,
},
["Putrefação Parasita"] = {
70671,
70710,
},
["Desaparecimento do Lich Rei"] = {
70673,
},
["Poder Vampírico"] = {
70674,
70677,
},
["Gerador do Verme Pútrido"] = {
70675,
70676,
},
["Capturing The Unknown: See Invis Target Bunny 2"] = {
70678,
},
["Desaparecimento de Alma"] = {
70679,
},
["Capturing The Unknown: See Invis Target Bunny 3"] = {
70680,
},
["Capturing The Unknown: See Invis Target Bunny 4"] = {
70681,
},
["Míssil do Caldeirão das Almas"] = {
70682,
},
["Raio do Portal de Gelo"] = {
70684,
},
["Raio do Portal das Sombras"] = {
70685,
},
["Capturing The Unknown: Bunny 2 Invis & State Visual"] = {
70686,
},
["Capturing The Unknown: Bunny 3 Invis & State Visual"] = {
70687,
},
["Capturing The Unknown: Bunny 4 Invis & State Visual"] = {
70688,
},
["Aura de Desaparecimento de Alma"] = {
70689,
},
["Escudo do Lich Rei"] = {
70692,
},
["Desaparecimento de Uther"] = {
70693,
},
["Dominância de Chaga de Guerra"] = {
70694,
70697,
},
["Phase - Quest Zone-Specific 14"] = {
70695,
},
["Phase - Quest Zone-Specific 15"] = {
70696,
},
["Vontade de Quel'Delar"] = {
70698,
},
["Estado Afogado Cosmético (Afogado Anim)"] = {
70699,
},
["Gás Expungido"] = {
70701,
},
["Coluna de Gelo"] = {
70702,
70704,
70715,
131559,
},
["Determinar Estado Mundial de Quel'Delar"] = {
70703,
},
["Estandarte Lâmina Ardente"] = {
70705,
162270,
},
["Efeito de Passar de Nível – Vermelho – Gigante"] = {
70706,
},
["Visual da Fúria dos Ventos"] = {
70707,
},
["Efeito de Passar de Nível – Azul – Gigante"] = {
70708,
},
["Remover Mochilas-foguete"] = {
70713,
},
["Armadura Congélida"] = {
70714,
},
["Item - Bônus 2P de Equilíbrio de Druida T10"] = {
70718,
},
["Essência do Capturado"] = {
70719,
70720,
73035,
73036,
},
["Presságio da Perdição"] = {
70721,
},
["Item - Bônus 4P de Equilíbrio de Druida T10"] = {
70723,
},
["Item - Bônus 2P Feral de Druida T10"] = {
70724,
},
["Item - Bônus 4P Feral de Druida T10"] = {
70726,
},
["Item - Bônus 2P de Caçador T10"] = {
70727,
},
["Item - Bônus 4P de Caçador T10"] = {
70730,
},
["Escudo de Vegard 2"] = {
70731,
},
["Barragem de Glaives"] = {
70732,
},
["Lançar Glaive"] = {
70735,
70736,
70741,
70742,
84875,
84876,
135491,
},
["Vegard Evoca Carniçais"] = {
70737,
},
["Alarme de Geist"] = {
70739,
70740,
},
["FdA Especial - Vegard"] = {
70743,
},
["Estouro Ácido"] = {
70744,
158807,
158834,
160255,
160256,
},
["Enviar Ping para Evocador de Carniçal"] = {
70745,
},
["Teleportar para a Nascente do Sol"] = {
70746,
},
["Núcleo do Esquadrão"] = {
70747,
},
["Item - Bônus Mago T10 4P"] = {
70748,
},
["Item - Bônus de Mago T10 2P"] = {
70752,
},
["Item - Bônus Paladino T10 Sagrado 2P"] = {
70755,
},
["Item - Bônus Paladino T10 Sagrado 4P"] = {
70756,
},
["Santidade"] = {
70757,
},
["Item - Paladino T10 Proteção 2P Bônus"] = {
70758,
},
["Libertação"] = {
70760,
196633,
291308,
327914,
336250,
362196,
369914,
370488,
372301,
374541,
399291,
400409,
441163,
441164,
441165,
441166,
461070,
461287,
461471,
1242230,
1256761,
},
["Item - Paladino T10 Proteção 4P Bônus"] = {
70761,
},
["Item - Paladin T10 Retribution 4P Bonus"] = {
70762,
},
["Visual de Portal Onírico"] = {
70763,
71304,
},
["Fantasia de Cidadão"] = {
70764,
71084,
71315,
71368,
73104,
73809,
73810,
73811,
73812,
73813,
73814,
73815,
73922,
73923,
73924,
73925,
73927,
73928,
73929,
73930,
73931,
73932,
73933,
73934,
73935,
73936,
73937,
73938,
73939,
73940,
73941,
73942,
},
["Item - Paladino T10 Retribuição 2P Bônus"] = {
70765,
},
["Estado Onírico"] = {
70766,
408471,
424248,
450346,
},
["Mortalha do Oculto"] = {
70768,
},
["Tempestade Divina!"] = {
70769,
},
["Item - Sacerdote T10 Curador 2P Bônus"] = {
70770,
},
["Cartão Adorável"] = {
70771,
70774,
70777,
70779,
},
["Cura Abençoada"] = {
70772,
},
["Teleporte para o Martelo da Luz"] = {
70781,
},
["Toque do Carniçal"] = {
70782,
},
["Enviar Ping para Vingador da Luz"] = {
70784,
},
["Visual da Bomba Sagrada"] = {
70785,
},
["Explosão da Bomba Sagrada"] = {
70786,
},
["Aura Sagrada"] = {
70788,
},
["Aura de Fulminar Carniçais"] = {
70789,
},
["Fulminar Carniçais"] = {
70790,
},
["Temporizador de Aura Sagrada"] = {
70791,
},
["Matar Vegard"] = {
70792,
},
["Forçar reação 0 ao Aliado, Forçar Reação"] = {
70793,
},
["Efeito da Armadilha Congelante"] = {
70794,
},
["Evocar Batedora Sombria"] = {
70795,
},
["Talismã de Belysra"] = {
70797,
},
["Item - Sacerdote T10 Curador 4P Bônus"] = {
70798,
},
["Item - Sacerdote T10 Sombras 2P Bônus"] = {
70800,
},
["Item - Sacerdote T10 Sombras 4P Bônus"] = {
70801,
},
["Desordem"] = {
70802,
308618,
},
["Item - Ladino T10 4P Bônus"] = {
70803,
},
["Item - Ladino T10 2P Bônus"] = {
70805,
},
["Correntes Rápidas"] = {
70806,
},
["Item - Xamã T10 Restauração 2P Bônus"] = {
70807,
},
["Item - Xamã T10 Restauração 4P Bônus"] = {
70808,
},
["Item - Xamã T10 Elemental 2P Bônus"] = {
70811,
},
["Proteção contra Inchaço Gasoso"] = {
70812,
},
["Desmembramento"] = {
70813,
308661,
},
["Item - Xamã T10 Elemental 4P Bônus"] = {
70817,
},
["Morte de Vegard"] = {
70822,
},
["Evocar Restos Mortais"] = {
70828,
307761,
},
["Raiva Elemental"] = {
70829,
400473,
},
["Item - Xamã T10 Aperfeiçoamento 2P Bônus"] = {
70830,
},
["Poder do Redemoinho"] = {
70831,
},
["Item - Xamã T10 Aperfeiçoamento 4P Bônus"] = {
70832,
},
["Salvaguarda da Batedora Sombria"] = {
70833,
},
["Item – Bruxo T10 2P Bônus"] = {
70839,
},
["Mentes Errantes"] = {
70840,
},
["Item – Bruxo T10 4P Bônus"] = {
70841,
},
["Barreira de Mana"] = {
70842,
87299,
104221,
190472,
},
["Item – Guerreiro T10 Proteção 2P Bônus"] = {
70843,
},
["Item – Guerreiro T10 Proteção 4P Bônus"] = {
70844,
},
["Item – Guerreiro T10 Corpo a Corpo 4P Bônus"] = {
70847,
},
["Míssil Quel'Delar"] = {
70848,
},
["Carga Extra!"] = {
70849,
},
["Meleca Maleável"] = {
70852,
70853,
72295,
72296,
72297,
341879,
341880,
341881,
},
["Item – Guerreiro T10 Corpo a Corpo 2P Bônus"] = {
70854,
},
["Bebe-sangue"] = {
70855,
214976,
},
["Teleporte para o Oratório dos Malditos"] = {
70856,
},
["Teleporte para a Paliçada de Crânios"] = {
70857,
},
["Teleporte para o Alto do Mortífero"] = {
70858,
},
["Teleporte para o Pináculo Superior"] = {
70859,
},
["Teleporte para o Trono de Gelo"] = {
70860,
202645,
205923,
},
["Teleporte para o Covil de Sindragosa"] = {
70861,
},
["Evocar Esqueleto de Vegard"] = {
70862,
},
["Vingança de Vegard"] = {
70864,
},
["Essência da Rainha de Sangue"] = {
70867,
70871,
70872,
70879,
70949,
70950,
433925,
},
["Arremesso de Martelo"] = {
70870,
175668,
189076,
189917,
329089,
332968,
472465,
},
["Vigor Esmeralda"] = {
70873,
},
["Apito de Garrassangre"] = {
70874,
},
["Aura de Filhote de Garrassangre"] = {
70875,
},
["Nuvem Onírica"] = {
70876,
},
["Sede de Sangue Frenética"] = {
70877,
72151,
72649,
202792,
205175,
434075,
},
["Enfrente o Espreitador de Spray de Gosma"] = {
70881,
},
["Gatilho de Evocar Spray Viscoso"] = {
70882,
},
["Evocar Spray Viscoso"] = {
70883,
},
["Escola de Ajudantes"] = {
70884,
},
["Disparo de Gancho"] = {
70885,
87937,
195155,
256597,
},
["Sede de Vegard"] = {
70886,
},
["Force Player to Cast Chain"] = {
70887,
},
["Correntes de Disparo de Gancho"] = {
70888,
},
["Phase – Quest Zone-Specific 1"] = {
70889,
},
["Evocar Mascote de Troll"] = {
70892,
},
["Evocar Vingador da Luz II"] = {
70894,
},
["Potencialização Negra"] = {
70896,
70901,
93747,
185448,
209323,
209329,
211947,
227731,
251321,
252596,
272279,
427151,
427152,
},
["Martírio Negro"] = {
70897,
70903,
71236,
},
["Evocar Raptor Batizado"] = {
70898,
},
["Aura Guardiã de Raptor Batizado"] = {
70899,
},
["Evocar Aura de Raptor Batizado"] = {
70902,
},
["Impacto Criomortis"] = {
70905,
70906,
357652,
357653,
},
["Aterrissagem Dura"] = {
70910,
122457,
156537,
198150,
199242,
231977,
275777,
371315,
},
["Peste Liberada"] = {
70911,
},
["Temporizador de Evocação: Supressor"] = {
70912,
},
["Temporizador de Evocação: Esqueleto Fulgurante"] = {
70913,
},
["Temporizador de Evocação: Zumbi Virulento"] = {
70914,
},
["Temporizador de Evocação: Abominação Glutona"] = {
70915,
},
["Temporizador de Evocação: Arquimago Revivido"] = {
70916,
},
["Busca Periódica por Peste Liberada"] = {
70917,
},
["Lançamento de Corda de Raptor"] = {
70918,
},
["Aperto de Corda de Raptor"] = {
70919,
},
["Busca por Efeito de Peste Liberada"] = {
70920,
},
["Evocar Abominação Glutona"] = {
70921,
70922,
},
["Frenesi Incontrolável"] = {
70923,
70924,
202804,
},
["Montar em Raptor Batizado"] = {
70925,
},
["Forçar Lançamento de Montar em Raptor Batizado"] = {
70926,
},
["Corda de Raptor"] = {
70927,
},
["Rainha de Sangue Lana'thel – Controle Mental em Mim"] = {
70931,
},
["Evocar Esqueleto Flamejante"] = {
70932,
},
["Evocar Esqueleto Fulgurante"] = {
70933,
},
["Invocação de Sangue"] = {
70934,
70952,
70981,
70982,
70983,
71582,
71596,
},
["Evocar Supressor"] = {
70935,
70936,
},
["Elimina todas as penalidades"] = {
70939,
88067,
92594,
105560,
118444,
130421,
132215,
132245,
},
["Crédito de Entrega de Raptor"] = {
70941,
},
["Estouro de Lava Humano"] = {
70942,
},
["Crédito de Laço de Raptor"] = {
70943,
},
["Forçar Lançamento de Aura de Evocação de Raptor"] = {
70944,
},
["Mordida Vampírica"] = {
70946,
71726,
71837,
202805,
258825,
367375,
474237,
},
["Cosmético – Moscas (Torso)"] = {
70951,
},
["Enjoo de Peste"] = {
70953,
},
["Cosmético – Moscas (Cabeça)"] = {
70954,
},
["Proteção contra Repique de Peste Liberada"] = {
70955,
},
["Cosmético – Moscas (Torso e Cabeça)"] = {
70956,
},
["Mahka"] = {
70957,
},
["Evocar Fanático Reanimado"] = {
70958,
},
["Mastigando Espirros de Sangue"] = {
70959,
},
["Rajada Óssea"] = {
70960,
91419,
91420,
},
["Ossos Estilhaçados"] = {
70961,
70963,
377640,
377642,
},
["Evocar Seguidor Reanimado"] = {
70962,
},
["Repulsão 50 Sem Registro"] = {
70966,
},
["Evocar Vingador da Luz III"] = {
70967,
},
["Love Scene Trigger 01"] = {
70968,
},
["Martelar Escudo"] = {
70970,
},
["Force Player to Summon Mahka"] = {
70976,
},
["Evocar Mankrik"] = {
70977,
96590,
262622,
},
["Force Player to Summon Mankrik"] = {
70978,
},
["Mortalha do Pesar"] = {
70985,
70986,
203033,
203035,
203057,
1256683,
},
["Transformação de Kalecgos"] = {
70993,
98612,
382168,
382169,
382172,
382175,
1238361,
},
["Presença dos Decaídos"] = {
70994,
70995,
71952,
},
["Crédito de Missão de Amostra"] = {
71002,
},
["Toque de Vegard"] = {
71003,
71040,
},
["Criar Spray de Perfume"] = {
71004,
},
["Criar Spray de Colônia"] = {
71005,
},
["Criar Amostra de Chocolate"] = {
71006,
},
["Aguilhoador"] = {
71007,
313608,
},
["Evocar Rastreador Tal'doren"] = {
71008,
},
["Forçar Lançamento Evocar Rastreador Tal'doren"] = {
71011,
},
["Love Scene Start Trigger"] = {
71016,
},
["Force Player to Start Love Scene"] = {
71017,
},
["Retirar Rastreadores"] = {
71018,
},
["Definhar"] = {
71023,
142989,
143919,
207689,
254360,
254361,
259921,
259928,
1269304,
},
["Grau 1 da Árvore de Talentos"] = {
71026,
},
["Grau 2 da Árvore de Talentos"] = {
71027,
},
["Grau 3 da Árvore de Talentos"] = {
71028,
},
["Impacto Glacial"] = {
71029,
368640,
369017,
369018,
424120,
},
["Evocar Zumbi Virulento"] = {
71031,
71032,
},
["A Calma do Noviço"] = {
71033,
},
["Missão de Rastreamento de Introdução de Troll"] = {
71035,
},
["Evocar Tobias"] = {
71036,
72470,
},
["Gatilho de Zuni Nível 1"] = {
71037,
},
["Marcador de Tanque"] = {
71038,
71039,
},
["Desertor da Masmorra"] = {
71041,
144075,
},
["Forçar Lançamento Evocar Tobias"] = {
71042,
72471,
},
["Evocar Enxameador Silitídeo"] = {
71059,
},
["Chifre de Tal'doren"] = {
71061,
},
["Force Player to Summon Silithid Swarmer"] = {
71062,
},
["Force Player to Summon Silithid Grub"] = {
71063,
},
["Visual de Alvo de Tiki 1"] = {
71064,
},
["Visual de Alvo de Tiki 2"] = {
71065,
},
["Visual de Alvo de Tiki 3"] = {
71066,
},
["Saronita Reforjada"] = {
71067,
},
["Executar GCD Reduzido"] = {
71069,
},
["Invocação de Sangue (V) Míssil"] = {
71070,
},
["Batida GCD Reduzida"] = {
71072,
},
["Invocação de Sangue (V) Mover"] = {
71075,
},
["Evocar Arquimago Revivido"] = {
71076,
71078,
},
["Arrebentar com Cauda"] = {
71077,
},
["Invocação de Sangue (K) Mover"] = {
71079,
},
["Invocação de Sangue (K) Míssil"] = {
71080,
},
["Invocação de Sangue (T) Míssil"] = {
71081,
},
["Invocação de Sangue (T) Mover"] = {
71082,
},
["Vácuo de Mana"] = {
71085,
71086,
71179,
105034,
105505,
105530,
105534,
105536,
108222,
108223,
108224,
388863,
388866,
388868,
},
["Rosa Adorável"] = {
71087,
275539,
},
["Pus Borbulhante"] = {
71089,
},
["A Cidade Portátil: Detonador da A Cidade Portátil - Efeito 2"] = {
71091,
},
["Cerveja Quase Maior do Ezra Carranca"] = {
71092,
},
["It's A Town-In-A-Box: Summon Smoke Bunny 01"] = {
71093,
},
["A Cidade Portátil: Efeito de Fumaça de ForjarArmas de Dalaran"] = {
71094,
},
["It's A Town-In-A-Box: Summon Smoke Bunny 02"] = {
71095,
},
["It's A Town-In-A-Box: Summon Smoke Bunny 03"] = {
71096,
},
["It's A Town-In-A-Box: Summon Smoke Bunny 04"] = {
71097,
},
["Spray de Botocação"] = {
71103,
},
["Despertar Zumbis Pestilentos"] = {
71159,
},
["Fedor Pestilento"] = {
71160,
71805,
},
["Iluminação Divina"] = {
71166,
269243,
},
["Necessidade Insaciada"] = {
71168,
},
["Destino das Sombras"] = {
71169,
},
["Fogos de Artifício Controlados Remotamente"] = {
71170,
},
["Modelo da Nascente do Sol"] = {
71171,
},
["Faça-me uma Caneca"] = {
71185,
},
["Experiente"] = {
71188,
163079,
},
["Raiva do Andassonho"] = {
71189,
},
["Veterano"] = {
71193,
84655,
163080,
},
["Elite"] = {
71195,
396395,
},
["Deslizamento Onírico"] = {
71196,
},
["Poço de Tal'doren"] = {
71200,
},
["Experiência de Batalha"] = {
71201,
},
["Toque da Insignificância"] = {
71204,
106113,
},
["Aparecimento do Cofre"] = {
71207,
},
["Sabotagem"] = {
71225,
107093,
107094,
107119,
107268,
107291,
110097,
113645,
142565,
152744,
153064,
158148,
165603,
184565,
194808,
194809,
211643,
252164,
282358,
283320,
283376,
284061,
286402,
288860,
288864,
431845,
439981,
440060,
440061,
440062,
440064,
440066,
440067,
440068,
442595,
},
["Cabeça de Queijo"] = {
71230,
},
["Fofoca da Forja de Mograine"] = {
71231,
},
["Salto Selvagem"] = {
71232,
87844,
87846,
140080,
140081,
140082,
278976,
278988,
396089,
396091,
396093,
1267650,
1267754,
1267894,
1269914,
1269915,
},
["Determinação do Adepto"] = {
71234,
},
["Determinação do Fanático"] = {
71235,
},
["Maldição de Torpor"] = {
71237,
},
["Guiar Lançadora de Glaives"] = {
71238,
},
["Lembranças Ancestrais"] = {
71239,
},
["Morte de Alvo de Tiki"] = {
71240,
},
["Evocar Zuni (Nível 1)"] = {
71241,
91404,
},
["Presença do Senhor da Guerra"] = {
71244,
},
["Suprimir Sussuros"] = {
71248,
},
["Bomba de Gás Asfixiante"] = {
71255,
},
["Golpe Barbaresco"] = {
71257,
},
["Gatilho Periódico de Bomba de Gás Asfixiante"] = {
71259,
},
["Sombras Enxameadas"] = {
71264,
71265,
71266,
71267,
71268,
71277,
71861,
72985,
182801,
238501,
},
["Calafrio Ártico"] = {
71270,
71271,
},
["Evocar Bomba de Gás Asfixiante (Dest)"] = {
71273,
},
["Orbe Congelado"] = {
71274,
71285,
71286,
72067,
72068,
72081,
72082,
72091,
72092,
72093,
72094,
82736,
84714,
84721,
92267,
92269,
92270,
92302,
92303,
95883,
99250,
136564,
165443,
165501,
195643,
198149,
289308,
327137,
361372,
362625,
397645,
397646,
397709,
397710,
397711,
397712,
1322163,
1322164,
},
["Evocar Bomba de Gás Asfixiante (Leste)"] = {
71275,
},
["Evocar Bomba de Gás Asfixiante (Oeste)"] = {
71276,
},
["Gás Asfixiante"] = {
71278,
279195,
279196,
279197,
302139,
325526,
368858,
368859,
369762,
369763,
},
["Explosão de Gás Asfixiante"] = {
71279,
},
["Gatilho de Explosão Periódica de Bomba de Gás Asfixiante"] = {
71280,
},
["Gatilho de Escravo Mais Próximo"] = {
71281,
},
["Forçar Lançamento de Gatilho de Escravo"] = {
71291,
},
["Evocar Portal Onírico"] = {
71301,
71305,
72220,
72223,
72224,
72225,
},
["Despertar de Ymarjar Caído"] = {
71302,
},
["Evocar Ymarjar"] = {
71303,
},
["Ventos Retorcidos"] = {
71306,
},
["Crédito pela Morte de Krick"] = {
71308,
},
["Puxar Limiar das Sombras"] = {
71310,
},
["Invisibilidade de Caladis Setalume"] = {
71311,
},
["Invisibilidade de Myralion Ardessol"] = {
71312,
},
["Ver Caladis Setalume Invis"] = {
71313,
},
["Ver Myralion Ardessol Invis"] = {
71314,
},
["Recarga da Masmorra"] = {
71328,
},
["Cosmético – Fumaça de Ferraria (Mundo)"] = {
71333,
},
["Aparecer Semente de Açoitadeira"] = {
71334,
},
["Pacto dos Decaídos"] = {
71336,
71340,
71341,
71390,
},
["Choque de Concussão"] = {
71337,
1243018,
1243063,
},
["Parte-corações X-45"] = {
71342,
},
["Capturar Semente de Açoitadeira"] = {
71349,
},
["Iniciar Missão de Salões da Reflexão"] = {
71351,
71542,
},
["Crédito Pela Morte de Fugir de Arthas"] = {
71352,
},
["Efeito de Capturar Semente de Açoitadeira"] = {
71353,
},
["Bônus de Experiência de Herança +5%"] = {
71354,
},
["Ovos novos: Visual de Ovo de Frango Selvagem"] = {
71355,
},
["Comandar Dragonete"] = {
71357,
},
["Evocar Pétala Sangrenta Juvenil"] = {
71358,
},
["Raio de Canal Invisível"] = {
71359,
74345,
76883,
156095,
224413,
390451,
423227,
},
["Efeito da Morte da Açoitadeira de Un'Goro"] = {
71360,
},
["Efeito da Morte de Grupo de Açoitadeiras"] = {
71364,
},
["Congelar Guardas"] = {
71365,
},
["Nadando em Piche"] = {
71366,
},
["Aura de Gatilho de Natação Retardada no poço de piche Lakkari"] = {
71374,
},
["Visual de Aspersor de Praga Gasosa"] = {
71379,
},
["Aura de Temporizador do Machado de Mograine"] = {
71385,
},
["Florete dos Patriotas Guilneanos"] = {
71388,
},
["Desarmar Mograine"] = {
71389,
},
["Sussurro de Evento do Lich Rei"] = {
71391,
},
["Aura de Supressão de Sussurro de LR"] = {
71392,
},
["Raiva dos Caídos"] = {
71396,
216272,
},
["Item - Berloque de Corpo a Corpo Emblema 25 Coroa de Gelo"] = {
71397,
},
["Velocidade do Escoltado 6->10"] = {
71398,
},
["Velocidade do Escoltado 6->13"] = {
71399,
},
["Raiva Gélida"] = {
71401,
71541,
424165,
},
["Item - Berloque de Corpo a Corpo Normal 10 Coroa de Gelo"] = {
71402,
},
["Falhas Fatais"] = {
71403,
},
["Item - Berloque Corpo a Corpo Masmorra Coroa de Gelo"] = {
71404,
},
["Lança Sombria"] = {
71405,
85644,
85645,
139465,
327481,
341890,
1279666,
1279667,
},
["Capacitor da Ira"] = {
71406,
71545,
348249,
},
["A-Me Seleciona e Corre para o Gorila Mais Próximo"] = {
71407,
},
["Cosmético – Conjurar Item Estado Visual"] = {
71408,
},
["Cosmético – Estado de Visual de Coibição"] = {
71409,
},
["Cosmético – Som Ocioso de Tanque a Vapor"] = {
71411,
},
["Evocação de Gosma Verde"] = {
71412,
71413,
},
["Evocação de Gosma Laranja"] = {
71414,
71415,
},
["O maior ovo de todos os tempos: Gatilho de Aura da Barragem de Foguetes do Mecafrango"] = {
71416,
},
["O maior ovo de todos os tempos: Efeito de Aura da Barragem de Foguetes do Mecafrango"] = {
71417,
},
["Velocidade do Escoltado 6->6"] = {
71418,
},
["Cosmético – Som Ocioso de Aníquilus"] = {
71419,
},
["Rachar Coco"] = {
71421,
},
["The Biggest Egg Ever: Summon The Biggest Egg Ever Visual Bunny"] = {
71422,
},
["O maior ovo de todos os tempos: Sobrecarga do Mecafrango"] = {
71423,
},
["Gatilho de Poça de Visgo"] = {
71424,
},
["Gatilho de Evocar Poça de Visgo 1"] = {
71425,
},
["Raio Energizado"] = {
71431,
},
["Partícula de Raiva"] = {
71432,
348251,
},
["Raiva manifesta"] = {
71433,
71434,
},
["+10 Pesca"] = {
71435,
95243,
128586,
174472,
},
["Teleporte: Angra do Butim"] = {
71436,
},
["Efeito de Passar de Nível – Vermelho – Grande"] = {
71437,
},
["Gatilho de Suicídio de Explosão de Gosma Instável"] = {
71441,
},
["Evocar Grasnínio"] = {
71442,
},
["Seta de Sangue do Crepúsculo"] = {
71445,
71446,
71471,
71818,
341878,
},
["Borrifo de Seta de Sangue"] = {
71447,
341877,
},
["Forçar Jogador a Evocar Instrutor de Druidas"] = {
71448,
},
["Evocar Instrutor de Druidas"] = {
71449,
},
["Uniforme do Serviço de Entregas da Coroa"] = {
71450,
},
["Feitiço de Pulso de Encontrar Donzela"] = {
71452,
},
["Salvando donzelas: Aceitar Missão"] = {
71453,
},
["Forçar Lançamento Aura de Crédito de Classe"] = {
71454,
},
["Pé na Tábua!"] = {
71455,
126870,
322447,
},
["Visão de Donzela - Ver Invis 1"] = {
71456,
},
["Invisibilidade da Donzela - Invis de Missão 1"] = {
71457,
},
["Evocar Maximiliano 1"] = {
71458,
},
["Contrabando da Químicos Coroa S.A."] = {
71459,
},
["Matando dragões: Aceitar Missão"] = {
71460,
},
["Rezando aos espíritos: Aceitar Missão"] = {
71461,
},
["Escudo de Éter"] = {
71463,
155110,
155113,
156729,
316869,
},
["Surto Divino"] = {
71464,
71465,
},
["Estouro de Éter"] = {
71468,
},
["Aura de Encontrar Donzela"] = {
71470,
},
["Evocar Vista de Veículo"] = {
71472,
},
["Força dos Taunka"] = {
71484,
71561,
},
["Agilidade de Vraikal"] = {
71485,
71556,
},
["Poder dos Taunka"] = {
71486,
71558,
449281,
},
["Mira dos Anões de Ferro"] = {
71491,
71559,
449282,
},
["Velocidade do Vraikal"] = {
71492,
71560,
449278,
},
["Evocar Tara e Doreen"] = {
71493,
},
["Impacto Vingativo"] = {
71494,
71544,
131034,
258441,
258442,
},
["Force Player to Summon Explosion View"] = {
71496,
},
["Aura de Teleportar e Remover"] = {
71497,
},
["Ver Maximiliano - Ver Invis de Missão 2"] = {
71498,
},
["Invisibilidade do Maximiliano - Invis de Missão 2"] = {
71499,
},
["Aura Guardiã de Maximillian de Un'Goro"] = {
71502,
},
["Aura de Imagem Espelhada"] = {
71505,
76757,
79483,
84259,
84286,
85912,
86270,
86784,
87671,
88630,
90746,
91428,
91712,
93996,
97283,
97579,
97651,
98067,
98581,
100856,
111232,
147365,
179401,
179402,
179403,
287843,
310787,
},
["Evocar Duplo"] = {
71506,
},
["Bastante Perfumado"] = {
71507,
},
["Recentemente Analisado"] = {
71508,
},
["Soldado da Batalha por Guilnéas"] = {
71511,
72069,
309714,
},
["Forçar Jogador a Lançar Imagem Espelhada"] = {
71513,
74317,
88631,
},
["Crédito de Infusão profana"] = {
71518,
},
["Item - Berloque de Corpo a Corpo Normal 25 Coroa de Gelo"] = {
71519,
},
["Pulso Bastante Perfumado"] = {
71520,
},
["Suprimentos da Químicos Coroa S.A."] = {
71522,
71539,
},
["Lançamento de Barril Pestilento"] = {
71526,
71804,
71867,
219983,
220849,
},
["Crédito de Encontrar Sylvana"] = {
71536,
},
["Crédito de Encontrar Jaina"] = {
71538,
},
["Item - Berloque Corpo a Corpo Heroico 10 Coroa de Gelo"] = {
71540,
},
["Dar Bofetada em Ringo"] = {
71543,
},
["Item - Berloque Corpo a Corpo Heroico 25 Coroa de Gelo"] = {
71562,
},
["Precisão Mortal"] = {
71563,
71564,
381542,
},
["Reabastecido"] = {
71566,
457797,
},
["Item - Berloque de Curador Masmorra Coroa de Gelo"] = {
71567,
},
["Urgência"] = {
71568,
431045,
},
["Fortitude Aumentada"] = {
71569,
},
["Poder Cultivado"] = {
71570,
71572,
},
["Item - Berloque de Lançador Normal 10 Coroa de Gelo"] = {
71571,
},
["Item - Berloque de Lançador Heroico 10 Coroa de Gelo"] = {
71573,
},
["Envigorado"] = {
71575,
71577,
92043,
377163,
1249105,
1292191,
},
["Item - Berloque de Tanque Normal 10 Coroa de Gelo"] = {
71576,
},
["Item - Berloque Tanque Heroico 10 Coroa de Gelo"] = {
71578,
},
["Coroa de Gelo – Anel de Reputação – Caminho do Lançador"] = {
71581,
},
["Coroa de Gelo – Anel de Reputação – Caminho do Lançador – Limpar Outros"] = {
71583,
},
["Revitalizado"] = {
71584,
},
["Item - Berloque de Curador Emblema 25 Coroa de Gelo"] = {
71585,
},
["Mochila do Lançapeste"] = {
71589,
71856,
71869,
89285,
89286,
250088,
},
["Cosmético – Explosão (Vagão de Produtos Químicos)"] = {
71599,
},
["Jorro de Poder"] = {
71600,
71643,
250245,
353234,
353237,
353279,
353280,
356972,
},
["Item - Base 1 Berloque de Lançador Heroico 25 Coroa de Gelo"] = {
71602,
71645,
},
["Força Mutante"] = {
71603,
71604,
},
["Item - 2 Berloque de Lançador Normal 25 Coroa de Gelo"] = {
71606,
},
["Libertação da Luz"] = {
71607,
71646,
425518,
431562,
433674,
433732,
},
["O maior ovo de todos os tempos: Fonte de Ovos"] = {
71608,
},
["Ecos da Luz"] = {
71610,
71641,
},
["Item - 2 Berloque de Curador Normal 25 Coroa de Gelo"] = {
71611,
},
["Evocar Visão de Charlga"] = {
71612,
},
["Gás Lacrimejante"] = {
71615,
71617,
71618,
257363,
257371,
257398,
268022,
271269,
271270,
},
["Critérios Prontos para Garganta do Pesadelo"] = {
71619,
},
["Cancelar Gás Lacrimejante"] = {
71620,
},
["Criar Mistura"] = {
71621,
71704,
},
["Talho Delirante"] = {
71623,
72261,
72264,
},
["Crédito pela Morte Donzela do Litoral"] = {
71629,
},
["Destruir Pertences Sanguinélficos"] = {
71632,
},
["Item - 1 Berloque de Tanque Normal 25 Coroa de Gelo"] = {
71634,
},
["Égide de Dalaran"] = {
71635,
71638,
},
["Item - 2 Berloque de Lançador Heroico 25 Coroa de Gelo"] = {
71637,
},
["Item - 1 Berloque Tanque Heroico 25 Coroa de Gelo"] = {
71640,
},
["Item - 2 Berloque de Curador Heroico 25 Coroa de Gelo"] = {
71642,
},
["Mecatubarão X-Plode"] = {
71648,
71661,
},
["Crédito pela Morte Donzela no Penhasco"] = {
71649,
},
["Coroa de Gelo – Anel de Reputação – Caminho do Corpo a Corpo"] = {
71650,
},
["Coroa de Gelo – Anel de Reputação – Caminho do Corpo a Corpo – Limpar Outros"] = {
71651,
},
["Coroa de Gelo – Anel de Reputação – Caminho do Tanque – Limpar Outros"] = {
71652,
},
["Coroa de Gelo – Anel de Reputação – Caminho do Tanque"] = {
71653,
},
["Coroa de Gelo – Anel de Reputação – Caminho do Curador – Limpar Outros"] = {
71654,
},
["Coroa de Gelo – Anel de Reputação – Caminho do Curador"] = {
71655,
},
["Falou com Mankrik"] = {
71656,
},
["Barragem de Ovos Mortal"] = {
71657,
},
["Barragem Explo-gema"] = {
71658,
},
["Raio Laser do Cacete"] = {
71659,
},
["Goblin em pele de tubarão: Controlador do Mecatubarão X-Plode"] = {
71662,
},
["Goblin em pele de tubarão: Aura Visual do Mecatubarão X-Plode"] = {
71663,
},
["Goblin em pele de tubarão: Controlador do Mecatubarão X-Plode Sobre a Água"] = {
71664,
},
["Asfixia"] = {
71665,
},
["Matar Grasnínio"] = {
71682,
},
["Crédito pela Morte Donzela do Norte"] = {
71683,
},
["Localizador de Fósseis 3000"] = {
71684,
},
["Goblin em pele de tubarão: Saída Involuntária - Efeito"] = {
71685,
},
["Generic Quest Invisibility 1 Cancel (SELF)"] = {
71689,
},
["Goblin em pele de tubarão: Saída Involuntária - Mestre"] = {
71690,
},
["Pescador"] = {
71692,
},
["Purificar Mutação"] = {
71693,
},
["Sussurro de Raide de Purificar Mutação"] = {
71694,
},
["Matéria de Pesadelo Matar Acompanhador"] = {
71695,
},
["Matéria de Pesadelo Aura Morta"] = {
71696,
},
["Escavar Osso de Dinossauro Enorme"] = {
71697,
},
["Matéria de Pesadelo Cancelar Aura"] = {
71701,
},
["Evocar Águia Guerreira"] = {
71705,
},
["Sinalizador Energizado"] = {
71708,
245364,
245392,
245415,
245416,
245417,
246037,
246051,
246052,
246053,
246054,
246055,
246056,
},
["Esfera de Chamas Periódica"] = {
71709,
},
["Evocar Maximiliano 2"] = {
71710,
},
["Evocar Abominação de Gray"] = {
71711,
},
["Evocar Choroso"] = {
71712,
71744,
71751,
71762,
71763,
71765,
},
["Busca no Banco"] = {
71713,
71759,
},
["Esfera de Chamas"] = {
71714,
},
["Foguete do Choroso"] = {
71715,
},
["Feitiço de Pulso de Encontrar Fúria de Vapor"] = {
71716,
},
["Aura de Encontrar Fúria de Vapor"] = {
71717,
},
["Conjurar Chama"] = {
71718,
124260,
124270,
124284,
124286,
},
["Evocar Esfera de Chamas"] = {
71719,
72041,
},
["Fúria de Vapor Jogador Crédito pela Morte"] = {
71720,
},
["Mestre Raiz"] = {
71722,
},
["Gatilho de Prisioneiro Tauren"] = {
71724,
},
["Nuvem Pestilenta dos Renegados"] = {
71732,
},
["Banco esquadrinhado"] = {
71734,
},
["Goblin em pele de tubarão: Não Pule"] = {
71735,
},
["Casa de Leilões esquadrinhada"] = {
71739,
},
["Barbearia esquadrinhada"] = {
71742,
},
["Busca na Casa de Leilões"] = {
71745,
71760,
},
["Goblin em pele de tubarão: Aviso de Saída do Estreito Hostil"] = {
71749,
},
["Não dá para ver nada!"] = {
71750,
},
["Busca na Barbearia"] = {
71752,
71758,
},
["Determinação Abalada"] = {
71753,
71754,
150813,
225003,
},
["Crafty Bomb"] = {
71755,
},
["Efeito Secundário da Esfera de Chamas"] = {
71756,
},
["Doente"] = {
71764,
101864,
215406,
386720,
},
["Mudança de Fase 1: Ilhas do Eco"] = {
71768,
},
["Proteção de Tanque contra Feitiço de Gosma"] = {
71770,
},
["Un'Goro Pit Bunny - Instakill Dinosaur"] = {
71771,
},
["Redemoinho de Setas de Sangue"] = {
71772,
71899,
},
["Jogar Carne"] = {
71775,
110356,
143825,
145860,
213137,
245489,
336158,
338653,
338939,
},
["Invisibilidade de Choroso Ferrujoguete"] = {
71776,
},
["Ver Choroso Ferrujoguete Invis"] = {
71777,
},
["Martelo da Traição"] = {
71784,
},
["Teleporte do Colosso Infante"] = {
71790,
},
["Explosão Venenosa"] = {
71791,
97516,
166066,
},
["Transformação do Colosso Infante Gorish"] = {
71794,
},
["Crédito pela Morte do Colosso Infante Gorish"] = {
71795,
},
["Caça aos Dragões de Maximiliano"] = {
71798,
},
["Investida de Maximiliano"] = {
71799,
},
["Aura de Encontrar Dragão de Maximiliano"] = {
71800,
},
["Vashj'elan Siren: Water Cosmetic"] = {
71802,
},
["Centelhas Reluzentes"] = {
71806,
71807,
341957,
341958,
},
["Jogavisgo"] = {
71808,
},
["Serpe Gélida do Gladiador Colérico"] = {
71810,
},
["Estranho Tentáculo: Constringir Guiar Veículo"] = {
71813,
},
["Estranho Tentáculo: Constringir Cobertura"] = {
71814,
},
["Lança Sombria Energizada"] = {
71815,
},
["Raio Laranja Cosmético de Transição de Fase"] = {
71823,
},
["Raio Verde Cosmético de Transição de Fase"] = {
71825,
},
["Transformação do Barril Pestilento"] = {
71830,
},
["Image of Nozdormu Transform (DO NOT TRANSLATE)"] = {
71832,
},
["Aura de Dimetrodonte Ilusório 2"] = {
71833,
},
["Item - Efeito Secundário Arma de Longo Alcance Normal 25 Coroa de Gelo"] = {
71835,
},
["Item - Efeito Secundário Arma Longo Alcance Heroico 25 Coroa de Gelo"] = {
71836,
},
["Monturinho Tóxico"] = {
71840,
},
["Item - Efeito Secundário Arma Lançador Normal 25 Coroa de Gelo"] = {
71845,
},
["Item - Efeito Secundário Arma Lançador Heroico 25 Coroa de Gelo"] = {
71846,
},
["Ataque do Matador de Bichos"] = {
71847,
},
["Matador de Bichos"] = {
71849,
},
["Aumentar Poder Mágico"] = {
71851,
71852,
71853,
71860,
},
["Crescimento do Monturinho Tóxico"] = {
71854,
},
["O Cartel Borraquilha tá na área: Forçar Lançamento"] = {
71855,
},
["Estandarte Cartel Borraquilha"] = {
71857,
1218159,
},
["Poder de Ataque 150"] = {
71858,
},
["Teleporte Desligado da Coroa de Gelo"] = {
71862,
71863,
},
["Item - Efeito Secundário Arma Curador Normal 25 Coroa de Gelo"] = {
71865,
},
["Item - Efeito Secundário Arma Curador Heroico 25 Coroa de Gelo"] = {
71868,
},
["Item - Efeito Secundário Arma Tanque Normal 25 Coroa de Gelo"] = {
71871,
},
["Item - Efeito Secundário Arma Tanque Heroico 25 Coroa de Gelo"] = {
71873,
},
["Devoração do Monturinho Tóxico"] = {
71874,
},
["Toque Necrótico"] = {
71875,
71877,
71879,
309566,
309567,
315088,
322879,
360261,
},
["Item - Efeito Secundário Arma de Combate Corpo a Corpo Lento Normal 25 Coroa de Gelo"] = {
71876,
},
["Agrar Escravo Mais Próximo"] = {
72180,
},
["Item - Efeito Secundário Arma de Combate Corpo a Corpo Lento Heroico 25 Coroa de Gelo"] = {
71878,
},
["Item - Efeito Secundário Adaga Normal 25 Coroa de Gelo"] = {
71880,
},
["Shadow Resonance"] = {
71891,
},
["Item - Efeito Secundário Adaga Heroico 25 Coroa de Gelo"] = {
71892,
},
["Beber Poções"] = {
71893,
},
["Visual de Transformação do Barril Pestilento"] = {
71895,
},
["Oferendas Funéreas"] = {
71898,
},
["Item - Lamento Sombrio Lendário"] = {
71903,
},
["Ruína do Caos"] = {
71904,
73422,
355829,
356043,
356046,
357349,
359396,
359435,
359436,
359437,
},
["Fragmento de Alma"] = {
71905,
82224,
96962,
97131,
137641,
137643,
137645,
137670,
184178,
190257,
203795,
204062,
204255,
204256,
216195,
219712,
219724,
219739,
219741,
264944,
265024,
296967,
296981,
297017,
328957,
345802,
345803,
356042,
421879,
421977,
422427,
1222385,
1223412,
1225208,
1231086,
1286765,
1286772,
1286774,
1286839,
1297886,
1309400,
},
["Estranho Tentáculo: Efeito Básico"] = {
71910,
},
["Pônei Inflável Irresistível"] = {
71914,
},
["Evocar Lenhador do Posto da Honra"] = {
71915,
},
["Pônei Inflável Irresistível: Controle de Proximidade de Filhote de Naga - Mestre"] = {
71917,
},
["Pônei Inflável Irresistível: Evocar Filhote de Naga 02"] = {
71918,
},
["Pônei Inflável Irresistível: Atrair Filhote de Naga 01"] = {
71919,
},
["Salto Feral"] = {
71921,
82828,
100872,
236448,
},
["Cancelar Falou com Mankrik"] = {
71922,
},
["Nuvem de Pesadelo"] = {
71939,
71970,
373370,
373371,
373380,
373388,
},
["Pesadelos Pervertidos"] = {
71940,
71941,
},
["Vórtice de Impacto"] = {
71944,
71945,
72037,
72633,
},
["Pesadelos"] = {
71946,
122770,
122775,
122777,
191641,
191642,
193069,
200177,
205661,
205662,
209709,
209905,
214712,
221791,
224502,
311124,
311772,
331902,
331903,
},
["Visual da Máscara de Gás (Roxo)"] = {
71947,
},
["Copiar Dano"] = {
71948,
87230,
125458,
130211,
179505,
180331,
180563,
},
["Sede de Sangue Frenética Visual"] = {
71949,
},
["Aura de Resplendor"] = {
71953,
288541,
288543,
},
["Campeão Sagrado"] = {
71954,
},
["Ataques Concentrados"] = {
71955,
},
["Chuvas Reabastecedoras"] = {
71956,
},
["Raspar Piche Grudento"] = {
71969,
71978,
},
["Batendo em Você Proc"] = {
71971,
},
["Efeito de Batendo em Você"] = {
71972,
},
["Cuspe de Serpente"] = {
71973,
142772,
},
["Proteção da Serpente"] = {
71974,
142770,
210856,
247568,
247570,
258215,
344727,
344729,
1292499,
1297029,
1297030,
1317601,
},
["Evocar Portal do Pesadelo"] = {
71977,
71987,
72480,
72481,
72482,
72483,
},
["Visual do Portal do Pesadelo (Pré-efeito)"] = {
71986,
},
["Emanações Torpes"] = {
71988,
},
["Un'Goro Pit Bunny Aura"] = {
71989,
},
["Afinidade Sombria"] = {
71990,
},
["Un'Goro Pit Bunny - Quest Credit"] = {
71991,
},
["Force Player to Summon Lumberjack"] = {
71992,
},
["Marreta Congelada"] = {
71993,
72122,
},
["Visual do Portal do Pesadelo"] = {
71994,
76714,
},
["Evocar Manifestação"] = {
71996,
},
["Forçar Jogador a Acrescentar Evocações"] = {
71997,
},
["Ruínas de Vashj'elan: Ver Invisibilidade de Missão de Ás"] = {
71999,
},
["Fortaleza de Jogador"] = {
72000,
},
["Rendição, senão...: Aceitar Missão"] = {
72001,
},
["Efeito de Canhão da Pedra Incandescente"] = {
72009,
},
["Canhão da Pedra Incandescente"] = {
72013,
},
["Tormento Gélido"] = {
72034,
278541,
372452,
},
["Rendição, senão...: Crédito por Morte"] = {
72035,
},
["Tormento Gélido Visual"] = {
72036,
},
["Vórtice de Choque Energizado"] = {
72038,
72039,
},
["Conjurar Chama Energizada"] = {
72040,
},
["Evocar Monte de Terra Suspeito"] = {
72042,
},
["Dilúvio de Sombras"] = {
72044,
},
["Torrente Congelada"] = {
72045,
},
["Summon Channel Bunny"] = {
72046,
},
["Bomba Cinética"] = {
72052,
72053,
72080,
},
["Visual da Bomba Cinética"] = {
72054,
},
["Escudo de Absorção"] = {
72055,
},
["Evocar Manifestação de AICast"] = {
72056,
},
["Rendição, senão...: Evocar Ás"] = {
72058,
},
["Instável"] = {
72059,
130977,
133096,
145951,
155826,
162276,
171937,
172383,
236496,
244638,
264869,
288014,
375509,
474006,
1256785,
1256786,
1290225,
},
["Mortalha de Proteção"] = {
72065,
},
["Mortalha de Proteção contra Feitiços"] = {
72066,
},
["Colocar Fetiche Territorial"] = {
72070,
},
["Fetiche Territorial"] = {
72072,
},
["Rendição, senão...: Evocar Filhotes de Naga"] = {
72073,
},
["Rendição, senão...: Criatura Sem Rosto das Profundezas - Efeito de Raio"] = {
72076,
},
["Rendição, senão...: Aura de Estandarte Goblínico"] = {
72077,
},
["BFGC Limpeza"] = {
72078,
},
["Vida da Orbe de Gelo Periódico"] = {
72079,
},
["Agro Aleatório"] = {
72084,
83878,
},
["Rendição, senão...: Desaparecimento de Evocações"] = {
72085,
},
["Rendição, senão...: Evocar Mestre"] = {
72086,
},
["Repulsão da Bomba Cinética"] = {
72087,
},
["Terreno Congelante"] = {
72090,
335960,
336389,
345631,
},
["Visual de Lançamento de Orbe de Sangue"] = {
72099,
},
["Visual de Estado de Orbe de Sangue"] = {
72100,
},
["Genn Contra Sylvana"] = {
72107,
},
["Escudo da Banshee"] = {
72112,
},
["Lamento da Rainha Banshee"] = {
72113,
},
["Liam Sylvana Dummy"] = {
72115,
},
["Atirar em Liam"] = {
72116,
},
["Efeito de Raio da Torre de Un'Goro"] = {
72117,
},
["Rendição, senão...: Criatura Sem Rosto das Profundezas - Anim de Congelar"] = {
72126,
},
["Un'Goro: Visão Titânica (Ver Invis 03)"] = {
72127,
},
["Un'Goro: Visão Titânica (Ver Invis 03) (5 s de duração)"] = {
72128,
},
["Un'Goro: Invisibilidade Titânica (Invis 03)"] = {
72129,
},
["Visual de Ativação do Espírito"] = {
72130,
},
["Remover Sangue Potencializado"] = {
72131,
},
["Dor e Sofrimento"] = {
72133,
74115,
74116,
74117,
93581,
93605,
93608,
93609,
390689,
1215094,
},
["Ameaça do Podridor"] = {
72135,
},
["Periódico do Podridor"] = {
72136,
},
["Cosmético da Torre de Un'Goro - Oeste"] = {
72138,
},
["Cosmético da Torre de Un'Goro - Norte"] = {
72139,
},
["Efeito de Raio da Torre de Un'Goro - Norte"] = {
72140,
},
["Efeito de Raio da Torre de Un'Goro - Leste"] = {
72141,
},
["Cosmético da Torre de Un'Goro - Leste"] = {
72142,
},
["Resíduo de Praga Laranja"] = {
72144,
},
["Resíduo de Praga Verde"] = {
72145,
},
["Missão - J.D. Neri - Qualquer Missão da Torre Cumprida"] = {
72150,
},
["Missão - J.D. Neri - Forçar Lançamento de Qualquer Missão da Torre Cumprida"] = {
72152,
},
["Sede Saciada"] = {
72154,
},
["Colher Espécime de Praga"] = {
72155,
},
["Pétala Sangrenta Ilusória"] = {
72156,
},
["Fase de Missão 06"] = {
72157,
},
["O Terraço do Moldador - Efeito do Portal para o Terraço"] = {
72158,
},
["O Terraço do Moldador - Do Portal para o Terraço"] = {
72159,
},
["O Terraço do Moldador - Efeito do Portal para o Posto Avançado do Levita"] = {
72160,
},
["O Terraço do Moldador - Portal para o Posto Avançado do Levita"] = {
72161,
},
["#N/D"] = {
72165,
73997,
77275,
},
["Eterna vigia superior - Pétala Sangrenta"] = {
72168,
},
["Chamar Fera Sangrenta"] = {
72172,
72173,
72356,
72357,
72358,
},
["Pterrordax Ilusório"] = {
72174,
},
["Eterna vigia superior - Efeito de Teleporte de Pterrordax"] = {
72175,
},
["Vínculo Sanguíneo"] = {
72176,
72178,
72195,
72202,
254017,
276091,
330580,
355761,
355767,
355768,
355769,
355804,
357347,
359395,
359420,
359421,
359422,
},
["Pterrorágil"] = {
72177,
},
["Eterna vigia superior - Aura de Pterrordax"] = {
72179,
},
["Gorila Ilusório"] = {
72181,
},
["Eterna vigia superior - Efeito de Teleporte de Gorila"] = {
72182,
},
["Conhecimento de Gorila"] = {
72183,
},
["Conhecimento de Pisoteador"] = {
72184,
},
["Conhecimento de Trovejador"] = {
72185,
},
["Eterna vigia superior - Crédito pela Morte de Gorila"] = {
72186,
},
["Eterna vigia superior - Aura de Gorila"] = {
72187,
},
["Dimetrodonte Ilusório"] = {
72189,
},
["Humanoides Mordidos"] = {
72190,
},
["Eterna vigia superior - Efeito de Teleporte de Dimetrodonte"] = {
72191,
},
["Eterna vigia superior - Crédito pela Morte de Dimetrodonte"] = {
72192,
},
["Eterna vigia superior - Crédito pela Morte de Pterrordax"] = {
72193,
},
["Eterna vigia superior - Aura de Dimetrodonte"] = {
72197,
},
["Enfurecimento Torturado"] = {
72203,
},
["Unidade de Carga Saltadora"] = {
72204,
82101,
86212,
124388,
124497,
305768,
},
["Raio da Forja de Mograine II"] = {
72209,
},
["Armadura Ossuda"] = {
72210,
},
["Summon Shadowmourne Bunny"] = {
72212,
},
["Evocar Machado Lamento Sombrio"] = {
72213,
},
["Inchaço Gástrico"] = {
72214,
72219,
72231,
212383,
},
["Aura da Armadilha Gélida"] = {
72217,
80019,
},
["Sorte da Extração"] = {
72221,
},
["Flecha Amaldiçoada"] = {
72222,
},
["Explosão Gástrica"] = {
72227,
},
["Espírito Enfraquecido"] = {
72232,
191995,
},
["Evocar General Guerruivo"] = {
72236,
},
["Eterna vigia superior - Efeito de Objetivo da Pétala Sangrenta Cumprido"] = {
72237,
},
["Evocar Sylvana"] = {
72238,
85150,
85864,
186524,
186551,
186563,
366540,
},
["Evocar Mestre"] = {
72239,
167419,
},
["Eliminador C.B."] = {
72240,
},
["Eterna vigia superior - Efeito de Teleporte da Pétala Sangrenta"] = {
72241,
},
["Energia Zero + Regen Zero"] = {
72242,
},
["Liberte os prisioneiros: Evocar Xamã de Trema-trema"] = {
72243,
},
["Ciclone de Ithis"] = {
72244,
},
["Evocar Quental"] = {
72245,
},
["Bomba de Ferro"] = {
72246,
72247,
159386,
168404,
168406,
},
["Forçar Lançamento de Pedir Ajuda de Suprimentos Descartados"] = {
72248,
},
["Chama dos Mares"] = {
72250,
},
["Marca do Campeão Caído"] = {
72254,
72255,
72256,
72260,
72293,
},
["Remover Marcas do Campeão Caído"] = {
72257,
},
["Disparo de Gelo"] = {
72268,
},
["Gatilho de Gás Torpe"] = {
72285,
},
["Invencível"] = {
72286,
},
["Evocar Gatilho de Gás Torpe"] = {
72287,
},
["Crédito de Missão de Infusão Gélida"] = {
72289,
},
["Lâmina Imbuída de Gelo"] = {
72290,
},
["Infusão Gélida"] = {
72292,
371887,
372565,
372568,
373727,
386046,
1308625,
},
["Comendo Refugiados"] = {
72294,
},
["Evocação de Meleca Maleável"] = {
72298,
},
["Gatilho de Evocação de Meleca Maleável"] = {
72299,
},
["Visual de Raio de Sangue PernaD"] = {
72301,
},
["Visual de Raio de Sangue PernaE"] = {
72302,
},
["Visual de Raio de Sangue MãoE"] = {
72303,
},
["Visual de Raio de Sangue MãoD"] = {
72304,
},
["Barragem de Almas"] = {
72305,
255982,
271031,
271033,
271034,
271038,
275448,
287535,
287548,
287556,
1277099,
1280307,
1292384,
1292391,
},
["Visual de Seta de Sangue do Crepúsculo"] = {
72313,
},
["Círculo de Destruição"] = {
72320,
},
["BFGC – Tentativa de Começar"] = {
72328,
},
["Arremesso de Adaga Envenenada"] = {
72333,
},
["Impacto da Descarga de Foguete"] = {
72337,
},
["Lançar Foguete Salva-vidas"] = {
72339,
},
["Teleportar Jogadores ao Vencer"] = {
72340,
186426,
},
["Criatura Alucinatória"] = {
72341,
},
["Alucinação"] = {
72342,
72343,
72344,
150693,
150694,
150695,
150696,
154137,
154219,
154260,
154280,
188821,
188828,
188879,
188880,
188882,
201765,
203140,
220140,
400160,
},
["Trancar Jogadores e Bater no Peito"] = {
72346,
72347,
},
["Evocar Barco de Resgate do Foguete"] = {
72348,
},
["BFGC Completo"] = {
72349,
},
["Liam Slain Dummy"] = {
72361,
},
["Poço da Corrupção"] = {
72362,
},
["Carne Corrompida"] = {
72363,
},
["Disparo da Mochila-foguete de Resgate"] = {
72364,
75710,
},
["Poder de Sangue"] = {
72370,
72371,
},
["Terenas Menethil"] = {
72372,
},
["Mochila-foguete Acesa"] = {
72374,
},
["Cantar Alvo"] = {
72375,
},
["Nova de Sangue"] = {
72378,
72379,
72380,
257252,
323544,
332335,
454008,
1277694,
},
["Poder da Tartaruga"] = {
72381,
125343,
125349,
},
["Canal do Poder da Tartaruga"] = {
72382,
},
["Toque Corrompido"] = {
72383,
149207,
149209,
185494,
206019,
206020,
318785,
318788,
318875,
318880,
},
["Desaparecimento dos Renegados"] = {
72384,
},
["Ameaça da Banshee"] = {
72386,
},
["Banshee Periódica"] = {
72387,
},
["Na Plataforma de Observação"] = {
72388,
},
["Desesperança"] = {
72390,
72391,
72393,
72395,
72396,
72397,
237725,
237728,
297574,
297582,
297593,
297598,
361993,
365958,
365962,
365966,
365971,
368660,
},
["Lançar Passeio de Tartaruga Reverso"] = {
72394,
},
["Gélido Lamento Quebrada"] = {
72398,
72399,
72405,
},
["Transformação Mutante Espelha Nome"] = {
72401,
72402,
},
["Evocar Gélido Lamento Quebrada"] = {
72406,
72407,
73017,
73021,
74081,
},
["Runa de Sangue"] = {
72408,
72409,
72410,
1233480,
1233572,
},
["Aceitar Missão do Lamento Sombrio"] = {
72411,
},
["Campeão Forjado em Gelo"] = {
72412,
},
["Item - Corpo a Corpo Anel Reputação Coroa de Gelo"] = {
72413,
},
["Defensor Forjado em Gelo"] = {
72414,
},
["Item - Gatilho de Tanque Anel Reputação Coroa de Gelo"] = {
72415,
},
["Sábio Forjado em Gelo"] = {
72416,
},
["Item - Gatilho de Lançador Anel Reputação Coroa de Gelo"] = {
72417,
},
["Conhecimento Arrepiante"] = {
72418,
},
["Item - Gatilho de Curador Anel Reputação Coroa de Gelo"] = {
72419,
},
["Evocar Terenas"] = {
72420,
},
["Golpe Trêmulo"] = {
72422,
},
["Ressurreição em Massa"] = {
72423,
72429,
113134,
151170,
212036,
360447,
398418,
398427,
461532,
1215250,
},
["Infusão de Vida"] = {
72424,
72465,
315603,
315668,
326683,
356188,
385940,
397354,
},
["Desespero Iminente"] = {
72426,
119583,
},
["Horror Profanador"] = {
72435,
341945,
},
["Gaseous Bloat Dummy Targeted"] = {
72437,
},
["Peste Mutante"] = {
72451,
72454,
72745,
},
["Preservação da Alma"] = {
72466,
},
["Evocar Alexandros"] = {
72468,
},
["Aparecimento de Alexandros"] = {
72469,
},
["Morcego de Montaria Capturado"] = {
72472,
},
["Voar de Volta"] = {
72473,
72849,
},
["HFS General Dummy"] = {
72474,
},
["HFS General Dummy Forçar Lançamento"] = {
72475,
},
["AI Cast HFS Master"] = {
72476,
},
["Evocar Espíritos"] = {
72478,
115148,
},
["Evocar A-Me 01 Lento"] = {
72514,
},
["A-Me 01 Crédito de Escolta de Missão"] = {
72515,
},
["Evocar A-Me 01 Médio"] = {
72516,
},
["Evocar A-Me 01 Rápido"] = {
72517,
},
["Pedir Ajuda de Suprimentos Descartados"] = {
72519,
},
["Jogar Rumolotov"] = {
72520,
},
["Visual Baixo de Lamento Sombrio"] = {
72521,
},
["Visual Alto de Lamento Sombrio"] = {
72523,
},
["Evocar Veículo Pimenta"] = {
72524,
},
["Gelo Mortífero"] = {
72531,
},
["Bandeiras do Oficial Sinalizador"] = {
72534,
},
["Chamar Megs"] = {
72547,
},
["Terenas Perde no Interior"] = {
72572,
},
["Teleportar para Narain Suavestilo"] = {
73214,
},
["Liberte os prisioneiros: Boneco para Goblin ao Morrer"] = {
72580,
},
["Corpo e alma: Evocar Corpo de Sërguëi"] = {
72592,
},
["Restaurar Alma"] = {
72595,
73650,
256949,
256950,
257246,
},
["Evocar Grifo de Guardanorte"] = {
72596,
72609,
},
["Arrastando o Corpo de Sërguëi"] = {
72599,
},
["Force Cast Summon Gryphon"] = {
72600,
72610,
},
["Evocar Rainha Demossauro"] = {
72601,
},
["Rocket Barrage Periodic Trigger"] = {
72602,
},
["Corpo e alma: Enviar Evento de Evocação"] = {
72604,
},
["Corpo e alma: AICast Jogar Corpo de Sërguëi"] = {
72605,
},
["Dar Armadura"] = {
72612,
},
["Teleporte de Naxxramas – Saída de Sapphiron"] = {
72613,
},
["Corpo e alma: Chama Azul"] = {
72614,
},
["Jogar Armadura de Maximiliano"] = {
72616,
},
["Teleporte de Naxxramas – Entrada de Sapphiron"] = {
72617,
},
["Limpar Peste Mutante"] = {
72618,
},
["Atualizar Feitiços de Pimenta"] = {
72626,
},
["Zona Antimagia (Pequena)"] = {
72628,
},
["Poço das Almas (pequeno)"] = {
72630,
},
["Corpo e alma: Aura de Arrastar Corpo de Sërguëi"] = {
72631,
72634,
},
["Corpo e alma: Gatilho de Arrastar o Corpo de Sërguëi"] = {
72632,
},
["Corpo e alma: Jogar Corpo de Sërguëi"] = {
72642,
},
["Corpo e alma: AICast Enviar Evento de Evocação"] = {
72643,
},
["Corpo e alma: Transformar Corpo de Sërguëi"] = {
72646,
},
["Corpo e Alma: Corpo de Sërguëi - Master"] = {
72652,
},
["Saw Barrage Periodic Trigger"] = {
72653,
},
["Barragem de Serra"] = {
72654,
},
["Corpo e alma: Desaparecimento de Evocações"] = {
72655,
},
["Corpo e alma: Personagem Forçar Lançamento de Fofoca"] = {
72656,
},
["Corpo e alma: Criar Corpo de Sërguëi"] = {
72658,
},
["Atirar Naco de Hiena"] = {
72659,
},
["Piratas em Chamas"] = {
72660,
},
["Gerador de Isca para Silitídeos"] = {
72661,
},
["Fase de Missão 07"] = {
72676,
},
["Evocar Silitídeo Domado"] = {
72677,
},
["Força o Jogador a Evocar Silitídeo Capturado"] = {
72678,
},
["Alma Ceifada"] = {
72679,
73028,
158800,
158974,
209087,
},
["Arrastando um Silitídeo"] = {
72681,
},
["Atualizar Auras da Catedral"] = {
72683,
},
["Morte de Bucha de Canhão"] = {
72685,
},
["Rope Ladder – Port Side – Forcecast"] = {
72686,
},
["Escada de Corda – Bombordo"] = {
72689,
},
["Rope Ladder – Starboard Side – Forcecast"] = {
72690,
},
["Escada de Corda – Estibordo"] = {
72691,
},
["Eu sou um Bote (Hálito)"] = {
72692,
},
["Cidade Portátil: Sob Ataque: Disparar Canhão - PNJ"] = {
72695,
},
["Eu sou um Bote (Cabeça)"] = {
72697,
},
["Atacar Alvo Dest (Sem Registro)"] = {
72700,
107981,
},
["Evocar Esmagavagas"] = {
72707,
},
["Ímpeto de Pulo do Esmagavagas"] = {
72709,
},
["Bote Afunda"] = {
72710,
},
["Evocar Almas"] = {
72711,
196078,
196925,
273081,
273082,
273083,
273084,
273085,
1289040,
},
["Falric/Aura de Desaparecimento de Marwyn"] = {
72712,
},
["Pele Resistente"] = {
72723,
},
["Imunidades da Valithria"] = {
72724,
},
["Desaparecimento de Gélido Lamento"] = {
72726,
},
["Cosmético – Estado de Golpe da Peste – Verde"] = {
72727,
},
["Equipar Gélido Lamento"] = {
72729,
},
["Raio Preto"] = {
72735,
},
["Controlar Enxameador"] = {
72736,
},
["Disparar Bateria"] = {
72741,
},
["Determinação dos Renegados Gatilho de Recarga"] = {
72752,
},
["Impacto da Bateria de Guardanorte"] = {
72755,
},
["PvP - Racial + PvP Trinket Shared Trigger (DPS + Tanks)"] = {
72757,
},
["Forçar Jogador a Montar no Veículo de Resgate do Foguete"] = {
72759,
},
["Gatilho Geral 1 (Evocador Alvo)"] = {
72760,
},
["Guilnéas – Andar de Carruagem"] = {
72761,
},
["Gatilho de Entrada de Barco de Resgate do Foguete"] = {
72765,
},
["Trilha de Feromônios"] = {
72766,
123106,
123120,
},
["Evocar Carruagem"] = {
72767,
},
["Cheiro de Sangue"] = {
72769,
72771,
81690,
123857,
124389,
124390,
124434,
125478,
126063,
158712,
158713,
169752,
188504,
193532,
196801,
196828,
196838,
198800,
210663,
210664,
213887,
213888,
270588,
277679,
277731,
285564,
285646,
322871,
342794,
374030,
381799,
394080,
1265355,
1265399,
1310378,
1310428,
1310433,
1310434,
},
["Abracadáver!"] = {
72770,
},
["Evocar Cavalo da Montanha Corpulento"] = {
72772,
},
["Forçar Lançamento Evocar Cavalo da Montanha Corpulento"] = {
72773,
},
["Guilnéas – Tal'doren – Evocar Lorna"] = {
72774,
},
["Guilnéas – Tal'doren – Evocar Godfrey"] = {
72775,
},
["Guilnéas – Tal'doren – Evocar Greymane"] = {
72776,
},
["Senhor de Tal'doren"] = {
72777,
},
["Cosmético – Estado de Golpe da Peste – Vermelho"] = {
72778,
},
["Último Recurso Concluída"] = {
72788,
72799,
},
["Aprender as Habilidades Raciais de Worgen 1"] = {
72792,
},
["Em Transformação"] = {
72794,
350175,
418584,
},
["Conquistador Ninhálgida Congélido"] = {
72807,
},
["Conquistador Ninhálgida Ensanguentado"] = {
72808,
},
["Limpeza de Evento em Tal'doren"] = {
72818,
},
["Lorna Envia Ping para Crowley"] = {
72819,
},
["Forçar Lançamento Lorna Envia Ping para Crowley"] = {
72820,
},
["Godfrey Envia Ping para Crowley"] = {
72821,
},
["Forçar Lançamento Godfrey Envia Ping para Crowley"] = {
72822,
},
["Greymane Envia Ping para Crowley"] = {
72823,
},
["Forçar Lançamento Greymane Envia Ping para Crowley"] = {
72824,
},
["Forçar Lançamento Limpeza de Tal'doren"] = {
72825,
},
["Forçar Lançamento Senhor de Tal'doren"] = {
72829,
},
["Queimando"] = {
72839,
98950,
99029,
142043,
155634,
155635,
156604,
162977,
164331,
166668,
166670,
170511,
171406,
175594,
183445,
183446,
196223,
205029,
215663,
215706,
215707,
223134,
246460,
246462,
251029,
253011,
253012,
255790,
258303,
258304,
263439,
266963,
266964,
267053,
273297,
274265,
274593,
279759,
282051,
283960,
288951,
352590,
352885,
369921,
369924,
400829,
424836,
424838,
473532,
473756,
473757,
474115,
1226048,
1227580,
1227581,
1262897,
1289372,
1295740,
1295742,
1305306,
},
["Experimento Volátil"] = {
72840,
},
["Eliminador C.B.: Disparar Canhão - Cobertura"] = {
72844,
},
["Rvasiva da Peste"] = {
72846,
},
["Colocar Oferendas Abençoadas"] = {
72853,
},
["Aprender Duas Formas"] = {
72857,
},
["Cosmético – Atordoar (sem Girada de Cabeça)"] = {
72866,
},
["Mordida de Worgen"] = {
72870,
},
["Bandeiras"] = {
72880,
},
["Infectado Recentemente"] = {
72884,
},
["Zumbis versus Botas-foguete Superpropulsoras: Dano - Gatilho"] = {
72885,
},
["Zumbis versus Botas-foguete Superpropulsoras: Dano - Efeito"] = {
72886,
},
["Botas-foguete Superpropulsoras"] = {
72887,
72891,
},
["Zumbis versus Botas-foguete Superpropulsoras: Evocar Feitiço"] = {
72889,
},
["Canhão de Campo de Paxton"] = {
72894,
},
["Disparando Canhão de Campo"] = {
72896,
},
["Zumbis versus Botas-foguete Superpropulsoras: AICast ao Tomar Assento"] = {
72897,
},
["Iniciar Missão EA Salões da Reflexão"] = {
72900,
},
["Forcecast Fire Cannon"] = {
72909,
},
["Cerimônia do Teleporte de Arthas"] = {
72915,
},
["Atirar Escudo de Maximiliano"] = {
72916,
},
["Aura de Cura de Maximiliano"] = {
72917,
},
["Conquista"] = {
72928,
72959,
158942,
186489,
186493,
216968,
229676,
253750,
254759,
298316,
328808,
392838,
},
["Transformação em Zumbi"] = {
72935,
},
["Os três terrores: Evocar Zumbi Goblin - Oystein Nord"] = {
72936,
},
["Os três terrores: Evocar Zumbi Goblin - Oystein Sor"] = {
72937,
},
["Os três terrores: Evocar Zumbi Goblin - Oystein Ost"] = {
72938,
},
["Os três terrores: Poder da Tartaruga"] = {
72939,
},
["Os três terrores: Míssil Espectral"] = {
72941,
},
["Cosmético – Explode, depois queima"] = {
72942,
},
["Zumbis versus Botas-foguete Superpropulsoras: Novas Botas de Fofoca"] = {
72948,
},
["Evocar Orc Flamejante"] = {
72950,
},
["Força o Jogador a Evocar Barco de Resgate do Foguete"] = {
72956,
},
["Chamado do Cavacorne"] = {
72957,
},
["Verme Pútrido"] = {
72962,
},
["Mordida Arranca-pedaço"] = {
72967,
},
["Botas-fogueeeeeeeete!: Destruir Aceitar Missão"] = {
72970,
},
["Botas-foguete Carregadas de Pó Irado"] = {
72971,
74028,
},
["Enxameador Controlado Mentalmente"] = {
72976,
},
["Força o Jogador a Evocar Enxameador Controlado Mentalmente"] = {
72977,
},
["Liberar Rugifúria"] = {
72978,
178663,
},
["Force Player to Cast Event"] = {
72979,
},
["Traje Reformado de Ogro"] = {
72984,
},
["Gatilho de Fofoca Genérica"] = {
72990,
},
["Volcanoth!: Terremoto"] = {
72993,
},
["O Limiar das Sombras"] = {
72995,
},
["Forçar Jogador a Lançar Gatilho de Fofoca Genérica"] = {
72997,
},
["Volcanoth!: Botazuca - FX Extra"] = {
73000,
},
["BFGC – Local de Teleporte 1"] = {
73002,
},
["BFGC – Local de Teleporte 2"] = {
73006,
},
["BFGC – Local de Teleporte 3"] = {
73007,
},
["BFGC – Local de Teleporte 4"] = {
73008,
},
["BFGC – Local de Teleporte 5"] = {
73009,
},
["BFGC – Local de Teleporte 6"] = {
73010,
},
["BFGC – Local de Teleporte 7"] = {
73011,
},
["Teleportar para Ação"] = {
73012,
},
["Surto de Sombra"] = {
73013,
210541,
221732,
221734,
330106,
330299,
330456,
444269,
467936,
},
["Surto de Gelo"] = {
73014,
},
["Volcanoth!: Sopro Flamejante Cosmético"] = {
73016,
},
["Penalidade de Esquiva/Crit da Classe Ladino"] = {
73059,
},
["Volcanoth!: Crédito pela Morte"] = {
73060,
},
["Fase de Missão 08"] = {
73065,
},
["Botazuca"] = {
73066,
},
["Arremessar Bocado"] = {
73068,
},
["Incitar Terror"] = {
73070,
434151,
458478,
},
["Provocar Morbidus"] = {
73075,
},
["Visual do Teleporte da sala da Gélido Lamento."] = {
73078,
},
["Volcanoth!: Jato de Fogo"] = {
73080,
},
["Preparar Radiageigertrom"] = {
73082,
},
["Evocar Lilian Voss"] = {
73084,
91874,
202837,
},
["Evocar Flagelo de Plangemortis"] = {
73085,
},
["Evocar Morto-vivo Aleatório"] = {
73086,
},
["Morte Iminente!"] = {
73090,
},
["Sopro Vulcânico"] = {
73097,
},
["Aura de Rastreamento Canibalizar Escarlate"] = {
73099,
},
["Aura de Espaçador de Canibalizar Escarlate"] = {
73101,
},
["Velhos amigos: Evocar Bombardeiro Voador"] = {
73105,
},
["Plangemortis - Classe Crédito Periódico"] = {
73106,
},
["Plangemortis - Classe Crédito Forçar Lançamento"] = {
73107,
},
["Correia de Murloc"] = {
73108,
95847,
},
["Evocar Saltapoças de Pinavil Capturado"] = {
73109,
},
["Evocar Saltapoças: Forçar Lançamento"] = {
73110,
},
["Old Friends: Giant Fireball Bunny State - Trigger"] = {
73111,
},
["Velhos amigos: Espoleta Berra 02"] = {
73112,
},
["Volcanoth!: Escada de Corda do Bombardeiro Voador"] = {
73116,
},
["Colhendo"] = {
73123,
155095,
160333,
182302,
205190,
205192,
205676,
205677,
205679,
205680,
205681,
205682,
205683,
205684,
213393,
246731,
252179,
252180,
261857,
277303,
277304,
298985,
369822,
369896,
370440,
370443,
374579,
375491,
385211,
408789,
411452,
416681,
461181,
461361,
1223541,
1230794,
1242586,
1242671,
1242673,
1242679,
1242680,
1243490,
1275755,
1294428,
1295889,
1299380,
1308936,
1309429,
},
["Volcanoth!: Controlador de Área de Morte Iminente"] = {
73125,
},
["Old Friends: Summon Giant Fireball Bunny"] = {
73127,
},
["Aura de Evocar Zuni (Nível 4)"] = {
73130,
},
["Evocar Zuni (Nível 4)"] = {
73131,
},
["Aura Guardiã de Zuni"] = {
73132,
},
["Girinos Amedrontados"] = {
73133,
},
["Aura de Assustar Girino"] = {
73134,
},
["Velhos amigos: Aceitar Missão & Vincular"] = {
73135,
},
["Evocar Vinha com Erupção de Solo"] = {
73136,
},
["Máquina Voadora da Espoleta"] = {
73137,
},
["Tuscajado"] = {
73141,
},
["Velhos amigos: Escada de Corda do Bombardeiro Voador"] = {
73149,
},
["Evocar Infiltrador Worgen"] = {
73150,
},
["Runas Verdes"] = {
73151,
},
["Velhos amigos: Desaparecimento das Evocações"] = {
73153,
},
["Volcanoth!: Boneco para Espoleta Chaveforte"] = {
73156,
},
["Fumaça de Visão de Vol'jin"] = {
73158,
},
["Reproduzir Filme"] = {
73159,
93477,
107000,
110112,
226860,
226866,
226867,
228642,
228643,
228644,
231376,
231377,
231378,
231379,
231380,
278255,
279138,
279140,
280063,
285576,
285578,
292716,
298912,
298913,
298914,
298917,
298918,
298919,
298920,
298924,
325721,
328580,
340763,
350393,
359204,
364196,
381709,
408936,
408987,
408988,
408989,
408991,
408993,
408994,
449530,
449531,
453777,
453779,
465250,
466106,
1214016,
1214017,
1214019,
1217772,
1217774,
1217778,
1225198,
1231650,
1240685,
1253711,
1253712,
1279524,
1279738,
1279761,
1282014,
1282414,
1282866,
1301058,
1301490,
1310042,
1310043,
1310044,
1314052,
1322552,
1322555,
1322572,
1322638,
},
["Vigilância"] = {
73162,
114030,
122710,
134879,
454679,
454680,
},
["Cosmético – Explosão de Cadáver"] = {
73163,
},
["Bater em Valanar"] = {
73164,
73165,
},
["Infiltrador Worgen - Evocar Trilha Furtiva"] = {
73167,
},
["Rituais de Visão"] = {
73169,
},
["Gatilho Periódico de Gás Lacrimejante"] = {
73170,
},
["Old Friends: Area Trigger 1 Bunny to Character"] = {
73171,
},
["Old Friends: Giant Fireball Bunny Fiery End"] = {
73172,
},
["Call of the Shoveltusk <DND>"] = {
73175,
73176,
},
["Summon Worgen Dust Bunny"] = {
73179,
},
["Evocar Vulto de Agamand"] = {
73180,
},
["Old Friends: Giant Fireball Bunny State - Visual 01"] = {
73181,
},
["Old Friends: Giant Fireball Bunny State - Visual 02"] = {
73182,
},
["Evocar Vulto de Agamand - Forçar Lançamento"] = {
73183,
},
["Evocar Vulto de Agamand (Versão PNJ)"] = {
73184,
},
["Velhos amigos: Espoleta Berra 03"] = {
73185,
},
["Old Friends: Area Trigger 2 Bunny to Character"] = {
73186,
},
["Old Friends: Area Trigger 3 Bunny to Character"] = {
73187,
},
["Velhos amigos: Espoleta Berra 04"] = {
73188,
},
["Velhos amigos: Bombardeiro Voador em Chamas"] = {
73191,
},
["Velhos amigos: Bombardeiro Voador Soltando Fumaça"] = {
73192,
},
["Volcanoth!: Explosão Volcanoth Morte"] = {
73193,
},
["Volcanoth!: Summon Volcanoth Dead Explosion Bunny"] = {
73194,
},
["Old Friends: Area Trigger 4 Bunny to Character"] = {
73195,
},
["Velhos amigos: Espoleta Berra 05"] = {
73196,
},
["Old Friends: Area Trigger 5 Bunny to Character"] = {
73197,
},
["Velhos amigos: Espoleta Berra 06"] = {
73198,
},
["Brinquedos – Explosivos Silitídeos"] = {
73199,
},
["Velhos amigos: Espoleta Berra 07"] = {
73200,
},
["Old Friends: Area Trigger 6 Bunny to Character"] = {
73201,
},
["Velhos amigos: Bombardeiro Acelerar"] = {
73203,
},
["Forçar Reação Silitídeo"] = {
73204,
},
["Ver Invis de Missão 4"] = {
73206,
82336,
84190,
85311,
88516,
88654,
92549,
97744,
102194,
102872,
104566,
104618,
105096,
105397,
106111,
108835,
110053,
},
["Detectar Feromônios"] = {
73207,
},
["Evocar Garrassangre Espancador Possuído"] = {
73208,
},
["Forçar Lançamento de Evocar Garrassangre Espancador"] = {
73209,
},
["Mostrar Espelho"] = {
73210,
},
["Detonar Silitídeo"] = {
73211,
},
["Expressão – Gritar (Sem Bainha)"] = {
73213,
},
["Feitiço de Crédito da Colmeia Hazzali"] = {
73215,
},
["Old Friends: Area Trigger 7 Bunny to Character"] = {
73216,
},
["Velhos Amigos: Espoleta Berra 08"] = {
73217,
},
["Expressão – Sentar (Sem Bainha)"] = {
73220,
},
["Cornalina Vistosa"] = {
73222,
},
["Cornalina Delicada"] = {
73223,
},
["Cornalina Dardejante"] = {
73224,
},
["Cornalina Brilhante"] = {
73225,
},
["Cornalina Exata"] = {
73226,
},
["Zefirita Maciça"] = {
73227,
},
["Zefirita Rutilante"] = {
73228,
},
["Zefirita Tempestuosa"] = {
73229,
},
["Zefirita Rígida"] = {
73230,
},
["Alicita Sutil"] = {
73231,
},
["Alicita Lisa"] = {
73232,
},
["Alicita Mística"] = {
73233,
},
["Alicita Veloz"] = {
73234,
},
["Gatilho de Terremoto"] = {
73235,
},
["Alicita Fraturada"] = {
73239,
},
["Noctilita Soberana"] = {
73240,
},
["Noctilita Cambiante"] = {
73241,
},
["Noctilita do Defensor"] = {
73242,
},
["Noctilita Eterna"] = {
73243,
},
["Noctilita do Guardião"] = {
73244,
},
["Noctilita Purificada"] = {
73245,
},
["Noctilita Cinzelada"] = {
73246,
},
["Noctilita Irisada"] = {
73247,
},
["Noctilita Retaliadora"] = {
73248,
},
["Noctilita Velada"] = {
73249,
},
["Noctilita Precisa"] = {
73250,
},
["Impacto da Bomba Destruidora de Piratas"] = {
73256,
},
["Bomba Destruidora de Piratas"] = {
73257,
},
["Hessonita Polida"] = {
73258,
},
["Hessonita Resoluta"] = {
73259,
},
["Hessonita Inscrita"] = {
73260,
},
["Hessonita Mortal"] = {
73262,
},
["Desenho: Hessonita Potente"] = {
73263,
},
["Hessonita Tenaz"] = {
73264,
},
["Hessonita Hábil"] = {
73265,
},
["Hessonita Temerária"] = {
73266,
},
["Hessonita Habilidosa"] = {
73267,
},
["Hessonita Proficiente"] = {
73268,
},
["Hessonita de Qualidade"] = {
73269,
},
["Hessonita Ardilosa"] = {
73270,
},
["Hessonita Afiada"] = {
73271,
},
["Jaspe Régio"] = {
73272,
},
["Jaspe Ligeiro"] = {
73273,
},
["Jaspe Serrilhado"] = {
73274,
},
["Jaspe Perfurante"] = {
73275,
},
["Jaspe Estável"] = {
73276,
},
["Jaspe Vigoroso"] = {
73277,
},
["Jaspe Relampejante"] = {
73278,
},
["Jaspe Pujante"] = {
73279,
},
["Jaspe Zen"] = {
73280,
},
["Jaspe do Sensei"] = {
73281,
},
["Rifle em Repouso"] = {
73282,
277198,
279937,
},
["Aura da Visão das Faíscas de Criatura"] = {
73283,
},
["Faíscas de Criatura"] = {
73284,
},
["Rifle no Ombro"] = {
73285,
279951,
},
["Rifle Pronto"] = {
73286,
73911,
279953,
},
["Colocar Vela de Sinalização"] = {
73287,
},
["Inativo 0,1 s"] = {
73289,
},
["Consertar Estatueta – Pantera Demoníaca"] = {
73290,
},
["Impacto do Burguer Eletrossauro"] = {
73293,
},
["Raio de Energia de Chama dos Mares"] = {
73294,
},
["Evocar Aura de Manifestação"] = {
73295,
},
["Apagar Chama dos Mares"] = {
73296,
},
["Regeneração de Mana Louca"] = {
73299,
},
["Evocar Zuni (Nível 2)"] = {
73302,
},
["Lançamento Forçado de Evocar Zuni (Nível 2)"] = {
73303,
},
["Aura Sombria - Uber"] = {
73305,
},
["Evocar Lilian Voss (Guardião)"] = {
73306,
},
["Estouro Cerebral da Lilian"] = {
73307,
},
["Salto Sombrio da Lilian"] = {
73308,
407583,
},
["Garra da Morte da Lilian"] = {
73309,
407584,
},
["Alliance Defense Credit"] = {
73310,
},
["Evocar Horda"] = {
73311,
},
["Evocar para Horda"] = {
73312,
},
["Corcel da Morte Carmesim"] = {
73313,
},
["Evocar Barco de Resgate do Foguete da Aliança"] = {
73314,
},
["Força o Jogador a Evocar Barco de Resgate do Foguete [A]"] = {
73315,
},
["Ilustre Grão-mestre Joalheiro"] = {
73319,
},
["Ilusão Gelonata"] = {
73320,
},
["Efeito de Passar de Nível – Azul"] = {
73322,
},
["Portal: Dalaran"] = {
73324,
135253,
},
["Salto da Fé"] = {
73325,
92832,
92833,
95751,
97640,
97817,
173133,
335355,
335373,
335389,
336471,
346428,
346429,
384975,
440206,
441464,
441467,
441471,
441472,
449003,
},
["Tabardo do Arauto da Luz"] = {
73326,
},
["Expulse os paraquedistas!: Evocar Paraquedista da Aliança"] = {
73327,
},
["Expressão – Perguntar (Sem Bainha)"] = {
73330,
},
["Lamento dos Altaneiros"] = {
73331,
73332,
73333,
},
["Revocar Vanira"] = {
73334,
},
["Rubi Infernal Vistoso"] = {
73335,
},
["Rubi Infernal Delicado"] = {
73336,
},
["Rubi Infernal Dardejante"] = {
73337,
},
["Rubi Infernal Brilhante"] = {
73338,
},
["Rubi Infernal Exato"] = {
73339,
},
["Safira Oceânica Maciça"] = {
73340,
},
["Safira Oceânica Rutilante"] = {
73341,
},
["Safira Oceânica Tempestuosa"] = {
73343,
},
["Safira Oceânica Rígida"] = {
73344,
},
["Âmbar Raro Sutil"] = {
73345,
},
["Âmbar Raro Liso"] = {
73346,
},
["Âmbar Raro Místico"] = {
73347,
},
["Âmbar Raro Veloz"] = {
73348,
},
["Âmbar Raro Fraturado"] = {
73349,
},
["Olho-de-demônio Soberano"] = {
73350,
},
["Olho-de-demônio Cambiante"] = {
73351,
},
["Olho-de-demônio do Defensor"] = {
73352,
},
["Olho-de-demônio Eterno"] = {
73353,
},
["Olho-de-demônio do Guardião"] = {
73354,
},
["Olho-de-demônio Purificado"] = {
73355,
},
["Olho-de-demônio Cinzelado"] = {
73356,
},
["Olho-de-demônio Irisado"] = {
73357,
},
["Olho-de-demônio Retaliador"] = {
73358,
},
["Olho-de-demônio Velado"] = {
73359,
},
["Olho-de-demônio Preciso"] = {
73360,
},
["Topázio Incandescente Polido"] = {
73361,
},
["Topázio Incandescente Resoluto"] = {
73362,
},
["Cosmético – Paraquedas (Somente Visual – Cancelar Debaixo d'Água)"] = {
73363,
},
["Topázio Incandescente Inscrito"] = {
73364,
},
["Topázio Incandescente Mortal"] = {
73365,
},
["Topázio Incandescente Potente"] = {
73366,
},
["Topázio Incandescente Tenaz"] = {
73367,
},
["Topázio Incandescente Hábil"] = {
73368,
},
["Topázio Incandescente Temerário"] = {
73369,
},
["Topázio Incandescente Habilidoso"] = {
73370,
},
["Topázio Incandescente Proficiente"] = {
73371,
},
["Topázio Incandescente de Qualidade"] = {
73372,
},
["Topázio Incandescente Ardiloso"] = {
73373,
},
["Topázio Incandescente Afiado"] = {
73374,
},
["Esmeralda Onírica Régia"] = {
73375,
},
["Esmeralda Onírica Ligeira"] = {
73376,
},
["Esmeralda Onírica Serrilhada"] = {
73377,
},
["Esmeralda Onírica Perfurante"] = {
73378,
},
["Esmeralda Onírica Estável"] = {
73379,
},
["Esmeralda Onírica Vigorosa"] = {
73380,
},
["Esmeralda Onírica Relampejante"] = {
73381,
},
["Esmeralda Onírica Pujante"] = {
73382,
},
["Esmeralda Onírica Zen"] = {
73383,
},
["Esmeralda Onírica do Sensei"] = {
73384,
},
["Eu Sou a Lei"] = {
73385,
},
["Pirar"] = {
73386,
},
["Ponham-nos a Ferros"] = {
73387,
},
["Expulse os paraquedistas!: Atirar - Cobertura"] = {
73388,
},
["Expulse os paraquedistas!: Contador"] = {
73390,
},
["Cosmético – Estado Alpha 100%"] = {
73391,
},
["Totem de Torrente de Mana"] = {
73393,
},
["Torrente de Mana"] = {
73394,
},
["Olho-da-quimera Vistoso"] = {
73396,
},
["Olho-da-quimera Delicado"] = {
73397,
},
["Olho-da-quimera Dardejante"] = {
73398,
},
["Olho-da-quimera Brilhante"] = {
73399,
},
["Olho-da-quimera Exato"] = {
73400,
},
["Olho-da-quimera Maciço"] = {
73401,
},
["Olho-da-quimera Rutilante"] = {
73402,
},
["Olho-da-quimera Tempestuoso"] = {
73403,
},
["Olho-da-quimera Rígido"] = {
73404,
},
["Olho-da-quimera Sutil"] = {
73405,
},
["Olho-da-quimera Liso"] = {
73406,
},
["Olho-da-quimera Místico"] = {
73407,
},
["Olho-da-quimera Veloz"] = {
73408,
},
["Olho-da-quimera Fraturado"] = {
73409,
},
["Não erre!"] = {
73411,
},
["Desarmando minas (à maneira goblin): Ver Invisibilidade 01"] = {
73415,
},
["Algibeira de Granadas"] = {
73417,
},
["Embaixador Gaines está como Refém"] = {
73418,
},
["O embaixador Gaines foi libertado"] = {
73419,
},
["Desarmando minas (à maneira goblin): Algibeira de Granadas - Efeito"] = {
73425,
},
["Ver Invis 1"] = {
73426,
},
["Orgulho de Kezan"] = {
73427,
},
["O Orgulho de Kezan: Alerta de Saída da Área"] = {
73428,
},
["O Orgulho de Kezan: Evocar o Orgulho de Kezan"] = {
73430,
},
["O Orgulho de Kezan: Forçar Lançamento Bombardeiro de Fofoca"] = {
73431,
},
["Cicatriz da Alma"] = {
73432,
},
["Evocar Oráculo Menor de Pinavil Capturado"] = {
73433,
},
["Evocar Oráculo Menor: Forçar Lançamento"] = {
73434,
},
["Ver Invis de Missão 01 (Manchinha)"] = {
73437,
},
["Ver Invis de Missão 02 (Fagulha)"] = {
73438,
},
["Manchinha Invisibilidade"] = {
73439,
},
["Fagulha Invisibilidade"] = {
73440,
},
["Evocar Coletor de Insetos Capturado"] = {
73441,
},
["Baluarte de Montalvo"] = {
73442,
},
["Sanders Pendurado"] = {
73443,
},
["Pé do Foguete do Sanders"] = {
73444,
},
["O Orgulho de Kezan: Aura de Velocidade de Voo"] = {
73446,
},
["Correntes da Servidão"] = {
73447,
73448,
73449,
298691,
298701,
298704,
298770,
},
["Repouso"] = {
73450,
},
["Salto Sombrio da Lilian - Evento"] = {
73453,
},
["O Orgulho de Kezan: Paraquedas - Mestre"] = {
73455,
},
["Domar Quiropúsculo Vampírico"] = {
73458,
73461,
},
["Domar Urso Pestilento"] = {
73459,
73462,
},
["Domar Trevateia Malévola"] = {
73460,
73463,
},
["Diamante Umbraspírito Lépido"] = {
73464,
},
["Diamante Umbraspírito Caótico"] = {
73465,
},
["Diamante Umbraspírito Fortificante"] = {
73466,
},
["Diamante Umbraspírito Eterno"] = {
73467,
},
["Diamante Umbraspírito Austero"] = {
73468,
},
["Diamante Umbraspírito Fulgurante"] = {
73469,
},
["Diamante Umbraspírito Incandescente"] = {
73470,
},
["Diamante Umbraspírito Revitalizante"] = {
73471,
},
["Diamante Umbraspírito Destrutivo"] = {
73472,
},
["Diamante Umbraspírito Poderoso"] = {
73473,
},
["Diamante Umbraspírito Enigmático"] = {
73474,
},
["Diamante Umbraspírito Impassível"] = {
73475,
},
["Diamante Umbraspírito Esquecido"] = {
73476,
},
["Foguetes Doninha Selvagem"] = {
73477,
},
["Prisma de Fogo"] = {
73478,
},
["Domínio da Lilian"] = {
73479,
},
["O Orgulho de Kezan: Caça Furtivo de Gnomeregan em Chamas"] = {
73481,
},
["Disfarce de Barril"] = {
73482,
},
["O Orgulho de Kezan: Orgulho de Kezan - Soltando Fumaça"] = {
73490,
},
["Jato Flamejante"] = {
73491,
87238,
159202,
159311,
175942,
175946,
261708,
283947,
285479,
291163,
291166,
295025,
299046,
299048,
325512,
325513,
325514,
327800,
328060,
328061,
328139,
328140,
328142,
328143,
328148,
328149,
328150,
328152,
328154,
328155,
328251,
328300,
328303,
328304,
328307,
396769,
396770,
396771,
414154,
450399,
473054,
1217030,
},
["O Orgulho de Kezan: Orgulho de Kezan - Em Chamas"] = {
73493,
},
["Anel de Jaspe"] = {
73494,
},
["Anel de Hessonita"] = {
73495,
},
["Pingente de Alicita"] = {
73496,
},
["Gargantilha de Noctilita"] = {
73497,
},
["Anel de Lâminas"] = {
73498,
},
["Marisco Abissal"] = {
73500,
},
["Transformação de Val'kyr"] = {
73501,
},
["Anel dos Elementos Antagônicos"] = {
73502,
},
["Anel de Moebius de Elemêntio"] = {
73503,
},
["Gargantilha de Elemêntio Entrelaçada"] = {
73504,
},
["Olho-das-muitas-mortes"] = {
73505,
},
["Guardião de Elemêntio"] = {
73506,
},
["Raio de Noctilita"] = {
73507,
},
["Estouro das Sombras"] = {
73510,
1231479,
},
["Descarga de Vapor"] = {
73511,
},
["Pele do Tanque Lobo"] = {
73512,
},
["Cone de Raio"] = {
73515,
74088,
76518,
76519,
76521,
76635,
77614,
},
["Efeito de Sucatear Tanque de Cerco"] = {
73516,
},
["Teleportar para Nublacuca"] = {
73517,
},
["Voo de Introdução de Hyjal"] = {
73518,
},
["Intro de Hyjal, Teleporte"] = {
73519,
},
["Anel de Elemêntio do Destruidor"] = {
73520,
},
["Medalhão de Elemêntio Brônzeo"] = {
73521,
},
["Rei dos Javalis"] = {
73522,
},
["Rigor Mortis"] = {
73523,
357165,
1258619,
1258638,
1258640,
1315562,
},
["Ressurreição de Val'kyr"] = {
73524,
},
["Armadilha de Sombras"] = {
73525,
73529,
73530,
74282,
215724,
215727,
215732,
282584,
},
["Hawthorne Foi Morto"] = {
73526,
},
["Nova de Choque"] = {
73527,
},
["Hawthorne está Vivo"] = {
73528,
},
["Montado em Bastia"] = {
73531,
},
["Vamos cavalgar: Aceitar Missão"] = {
73532,
},
["Crédito Pela Morte de Bruxa do Mar"] = {
73534,
},
["Evocar Armadilha de Sombras"] = {
73539,
73540,
},
["Pantera Demoníaca"] = {
73549,
},
["Guardião Terrano"] = {
73550,
},
["Serpente Cravejada"] = {
73551,
},
["Coruja Onírica"] = {
73552,
},
["Pássaro-correio das Ilhas Perdidas: Bolsa de Correio - Jogar"] = {
73554,
},
["Mailbox Bunny: Find Lost Isles Mail Bird"] = {
73557,
},
["Pássaro-correio das Ilhas Perdidas: Bolsa de Correio - Segurar"] = {
73558,
},
["Pássaro-correio das Ilhas Perdidas: Temporizador de Aura"] = {
73561,
},
["Maldição da Carne"] = {
73562,
},
["Revestimento do Avião"] = {
73563,
},
["Cosmético – Atordoamento (Permanente – Somente Girada de Cabeça)"] = {
73566,
},
["Jaka'Cola te dá IDEIAS! (TM): Ver Missão Conjunto Masmorra 2.0 Invisibilidade"] = {
73568,
},
["Mina de Trabalhos Forçados de Gallywix: Gatilho de Terremoto"] = {
73569,
},
["Mina de Trabalhos Forçados de Gallywix: Terremoto Tremer Câmera"] = {
73570,
},
["Lançamento Forçado de Evocar Zuni (Nível 4)"] = {
73571,
},
["Bomba Espiritual"] = {
73572,
134592,
134600,
134609,
134610,
191332,
218677,
218678,
218685,
226376,
226377,
226379,
226380,
247454,
247455,
1222459,
1222499,
1222507,
1242259,
},
["Pilotar Máquina Voadora dos Duas-tranças"] = {
73573,
},
["Force Player to Mount Flying Machine"] = {
73575,
},
["Evocar Máquina Voadora dos Duas-tranças"] = {
73577,
},
["Force Player to Summon Twinbraid's Flying Machine"] = {
73578,
},
["Evocar Bomba Espiritual"] = {
73579,
73581,
74299,
74300,
74302,
},
["Segura Firme!"] = {
73580,
368614,
},
["Gatilho de Espírito Torpe (Dentro, Heroico)"] = {
73582,
},
["Jaka'Cola Zero-um"] = {
73583,
73599,
73605,
171388,
},
["Bigorna de Fjorn - Ver Invisibilidade de Missão 3 (No Evocador)"] = {
73586,
},
["Explosão da Asa Esquerda"] = {
73587,
},
["Explosão da Asa Direita"] = {
73588,
},
["Crédito de Fala de Vol'jin"] = {
73589,
},
["Cancelar Aura de Voo"] = {
73590,
},
["Flying Mission Kill Credit"] = {
73591,
},
["Quest Phase - Bael'dun is Burning"] = {
73592,
},
["Liberte-lhes as mentes: Ver Invisibilidade de Missão 01 - Ás"] = {
73593,
},
["Liberte-lhes as mentes: Ver Invisibilidade de Missão 02 - Azeitona"] = {
73595,
},
["Liberte-lhes as mentes: Ver Invisibilidade de Missão 03 - Bolão"] = {
73597,
},
["Vítima do Acidente com a Máquina Voadora"] = {
73600,
},
["Liberte-lhes as mentes: Evocar Ás"] = {
73601,
},
["Liberte-lhes as mentes: Ás Libertado"] = {
73602,
},
["Jaka'Cola te dá IDEIAS! (TM): Evocar Assistente Grilly"] = {
73603,
},
["Jaka'Cola te dá IDEIAS! (TM): Missão Cumprida"] = {
73604,
},
["Mina de Trabalhos Forçados de Gallywix: Ver Invis & Evocar Controlador"] = {
73606,
},
["Jaka'Cola te dá IDEIAS! (TM): Nas Primeiras Evocações do Assistente Grilly"] = {
73607,
},
["Liberte-lhes as mentes: Re-evocar Ás"] = {
73608,
},
["Liberte-lhes as mentes: Evocar Azeitona"] = {
73609,
},
["Liberte-lhes as mentes: Re-evocar Azeitona"] = {
73610,
},
["Liberte-lhes as mentes: Evocar Bolão"] = {
73611,
},
["Liberte-lhes as mentes: Re-evocar Bolão"] = {
73612,
},
["Liberte-lhes as mentes: Azeitona Libertado"] = {
73613,
},
["Liberte-lhes as mentes: Bolão Libertado"] = {
73614,
},
["Jaka'Cola te dá IDEIAS! (TM): Desaparecimento do Assistente Grilly"] = {
73615,
},
["Jaka'Cola te dá IDEIAS! (TM): Evocar Controlador do Assistente Grilly"] = {
73616,
},
["Intimidado"] = {
73617,
164504,
262341,
328434,
},
["Poeira Estelar"] = {
73619,
73622,
102173,
145236,
229110,
},
["Espinhos de Cornalina"] = {
73620,
},
["O Perfurador"] = {
73621,
},
["Óculos Escuros de Vidrilho"] = {
73623,
},
["Monóculo de Safira do Joalheiro"] = {
73624,
73626,
},
["Monóculo de Rubi do Joalheiro"] = {
73625,
},
["Monóculo de Âmbar do Joalheiro"] = {
73627,
},
["Cosmético – Nuvem de Fumaça Ondulante (Grande)"] = {
73628,
},
["Evocar Elekk do Exarca"] = {
73629,
120123,
},
["Evocar Elekk do Grão-Exarca"] = {
73630,
250373,
},
["Jaka'Cola te dá IDEIAS! (TM): Boneco para Assistente Grilly"] = {
73631,
},
["Mina de Trabalhos Forçados de Gallywix: Desaparecimento de Aliados Evocados"] = {
73632,
},
["Liberte-lhes as mentes: Evocar Controlador de Ás"] = {
73633,
},
["Liberte-lhes as mentes: Desaparecimento de Ás"] = {
73634,
},
["Liberte-lhes as mentes: Evocar Controlador do Azeitona"] = {
73635,
},
["Liberte-lhes as mentes: Desaparecimento do Azeitona"] = {
73636,
},
["Liberte-lhes as mentes: Evocar Controlador do Bolão"] = {
73637,
},
["Liberte-lhes as mentes: Desaparecimento do Bolão"] = {
73638,
},
["Estatueta – Rei dos Javalis"] = {
73639,
},
["Estatueta – Pantera Demoníaca"] = {
73640,
},
["Estatueta – Guardião Terrano"] = {
73641,
},
["Estatueta – Serpente Cravejada"] = {
73642,
},
["Estatueta – Coruja Onírica"] = {
73643,
},
["Jaka'Cola te dá IDEIAS! (TM): Re-evocar Assistente Grilly"] = {
73648,
},
["Ceifar Almas"] = {
73654,
73823,
216698,
388317,
},
["Orbe do Sol"] = {
73658,
},
["Vale das Provações - Classe Crédito Periódico"] = {
73661,
},
["Vale das Provações - Classe Crédito Forçar Lançamento"] = {
73662,
},
["Deixa para Extintor de Incêndio"] = {
73664,
},
["Poeira Estelar n.º 2"] = {
73667,
},
["Proteção contra Incêndio de Emergência"] = {
73668,
},
["Cosmético – Comer Carne (sem faíscas)"] = {
73669,
},
["Inferno de Bael'Dun"] = {
73670,
},
["Totem de Extração de Veneno"] = {
73673,
73674,
},
["Aura de Destroços Queimados"] = {
73677,
},
["Evocar Lobo de Montaria de Durotar"] = {
73678,
},
["Escavando os Destroços"] = {
73679,
},
["Liberar Vida"] = {
73685,
},
["Do Passageiro: Ejetar Todos os Passageiros"] = {
73690,
},
["Evocar Caravana de Guardanorte A"] = {
73691,
},
["Punhos Derretidos"] = {
73692,
101865,
101866,
101867,
126908,
126909,
126910,
224521,
224522,
407508,
407509,
},
["Golpe em Arco"] = {
73693,
99931,
222065,
270205,
280570,
387135,
},
["Runa de Cura"] = {
73695,
89548,
89549,
198934,
198936,
372591,
},
["Fissura do Caos"] = {
73698,
73699,
185043,
241675,
241677,
242833,
242960,
243062,
253035,
305244,
305339,
354642,
354849,
354867,
354887,
},
["Infusão do Caos"] = {
73700,
77461,
77470,
161578,
207048,
207058,
236272,
242848,
243416,
244300,
244303,
251623,
251692,
254580,
288525,
307334,
307377,
417327,
448157,
450088,
450089,
450090,
450093,
450612,
1214612,
1223874,
1232782,
1245960,
1248229,
1252641,
1252642,
1262508,
1264223,
1264229,
1266838,
1271081,
1287333,
1287336,
1287358,
},
["Calças do Mar"] = {
73701,
74516,
75966,
76377,
86672,
99828,
194615,
432519,
},
["Pedra da Alma de Ruinumbra"] = {
73702,
},
["Uma Pedra no Meio do Caminho: Evocar Baú da Pedra da Alma de Ruinumbra"] = {
73703,
},
["Cosmético – Ressurreição com Pedra da Alma"] = {
73704,
},
["Bruto Ferido do Monte Navalha - Cancelar Fingir de Morto"] = {
73705,
},
["Uma Pedra no Meio do Caminho: Boneco para Assistente Grilly"] = {
73711,
},
["Arthas Court of Bones Exit Dummy"] = {
73712,
},
["Restaurar Auras Locais no Paço dos Ossos"] = {
73714,
},
["Leave Submerge Bunny"] = {
73716,
},
["Condutividade"] = {
73718,
139508,
263256,
263371,
263374,
298591,
298592,
298593,
1270723,
},
["Ver Desabamento de Lufa-lufa"] = {
73720,
},
["Tempestade Iminente"] = {
73721,
73722,
77518,
77544,
77545,
77557,
194912,
198299,
211805,
218552,
218553,
218557,
218563,
260084,
260086,
260090,
273409,
273412,
273414,
273415,
288131,
376098,
376117,
376118,
376144,
376151,
376154,
377705,
385312,
394864,
454907,
1251356,
1251357,
1251366,
1251367,
1254864,
1254867,
1254869,
1254870,
1264790,
1264791,
1264796,
},
["Uma Pedra no Meio do Caminho: Ruinumbra ao Morrer"] = {
73723,
},
["[DND] Test Cheer"] = {
73725,
},
["Teleportar Jogador da Aliança"] = {
73727,
},
["Teleportar Jogador da Horda"] = {
73728,
},
["Efeito de Tela de Afogado"] = {
73734,
78846,
79042,
},
["Cortar Intro Invis"] = {
73735,
},
["Evocar Caravana de Guardanorte B"] = {
73736,
},
["Evocar Caravana de Guardanorte C"] = {
73737,
},
["Enviar Ping para Recrutador"] = {
73738,
},
["Force Player Into Phase"] = {
73739,
},
["Evocar Telescópio 01 (Raggaran)"] = {
73741,
},
["Evocar Embarcação de Pesquisa"] = {
73742,
},
["Passeio louco de vagonete: Gatilho de Entrar no Vagonete"] = {
73744,
},
["Passeio louco de vagonete: Efeito de Entrar no Vagonete"] = {
73745,
},
["Passeio louco de vagonete: Evocar Vagonete da Mina"] = {
73746,
},
["Passeando no Vagonete da Mina"] = {
73747,
86626,
},
["Force Cast Summon Survey Craft"] = {
73748,
},
["Enviar Efeito de Evocação de Naga"] = {
73749,
},
["Passeio louco de vagonete: Saída - Mestre"] = {
73755,
},
["Fase de Missão 09"] = {
73756,
},
["Visual de Borrifo de Andar sobre a Água"] = {
73758,
},
["Passeio louco de vagonete: Aceitar Missão"] = {
73759,
},
["Ataque Naga"] = {
73760,
},
["Base de Aumento de Poder de Jogador na Coroa de Gelo"] = {
73761,
},
["Evocar Telescópio 02 (Tekla)"] = {
73763,
},
["Evocar Telescópio 03 (Misha)"] = {
73764,
},
["Evocar Telescópio 04 (Zen'Taji)"] = {
73765,
},
["Passeio louco de vagonete: Verificador de Abandonar Missão"] = {
73766,
},
["Passeio louco de vagonete: Som do Vagonete da Mina 01"] = {
73767,
},
["Passeio louco de vagonete: Som do Vagonete da Mina 02"] = {
73768,
},
["[DND] Salute Quest Valid"] = {
73770,
},
["[DND] Salute Quest Credit"] = {
73771,
},
["Luneta de Thonk"] = {
73817,
},
["[DND] Dance Quest Valid"] = {
73829,
},
["[DND] Dance Quest Credit"] = {
73830,
},
["[DND] Roar Quest Valid"] = {
73831,
},
["[DND] Roar Quest Credit"] = {
73832,
},
["[DND] Cheer Quest Credit"] = {
73833,
},
["[DND] Cheer Quest Valid"] = {
73834,
},
["[DND] Test Salute"] = {
73835,
},
["[DND] Test Roar"] = {
73836,
},
["[DND] Test Dance"] = {
73837,
},
["Release The Valves: Dummy to Bunny"] = {
73838,
},
["Cosmético – Impacto de Vapor d'Água (Inclinado 90 graus para a frente)"] = {
73839,
},
["Evocar o Lobo"] = {
73840,
},
["Caçando"] = {
73841,
115959,
159148,
},
["Prêmio de Reputação: Morte do chefe"] = {
73843,
},
["Evocar Elemento Heliante"] = {
73847,
},
["Evocar Elementino Heliante"] = {
73848,
},
["Que emocionante é uma partida de futebomba: Jogador do Flamingo de Bondebico ao Morrer"] = {
73852,
},
["Visual do Anel Flamejante 2"] = {
73853,
},
["Evocar os Cães de Guerra"] = {
73854,
},
["Tapa na Caveira"] = {
73855,
},
["Doença Corruptora"] = {
73865,
},
["O Kodo - Atordoar Lobo"] = {
73866,
},
["Cascos Estrondosos"] = {
73868,
},
["Robô de Petróleo da CCJ: Cosmético Periódico de Laser Cortante"] = {
73871,
},
["Engolfado em Chamas"] = {
73876,
},
["O chefe está batendo em você"] = {
73878,
73879,
91333,
91334,
183870,
},
["[DND] Test Stop Dance"] = {
73886,
},
["Good-bye, Sweet Oil: Summon Explosion Controller Bunny"] = {
73888,
},
["Bênção do Espírito do Ar"] = {
73889,
},
["Óleo por óleo, acidente por acidente: Explosões 02"] = {
73890,
},
["Óleo por óleo, acidente por acidente: Explosões 03"] = {
73891,
},
["Grande Botão Vermelho"] = {
73892,
275549,
283388,
283392,
283393,
283890,
287792,
},
["Óleo por óleo, acidente por acidente: Ver Invisibilidade de Missão"] = {
73893,
},
["Óleo por óleo, acidente por acidente: Ver Controlador de Missão"] = {
73894,
},
["Pelo de Lo'shall"] = {
73897,
},
["Gótico de Durotar - Lok'lub"] = {
73898,
},
["Golpe Primevo"] = {
73899,
79926,
},
["Óleo por óleo, acidente por acidente: Verificador de Explosão"] = {
73900,
},
["Gótico de Durotar - Krella"] = {
73901,
},
["Óleo por óleo, acidente por acidente: Explosões 01"] = {
73904,
},
["Óleo por óleo, acidente por acidente: Balançar Câmera de Personagem"] = {
73905,
},
["Concha de Caracol"] = {
73907,
134434,
},
["Efeito de Flertar de Gail"] = {
73908,
},
["Aura de Flertar de Gail"] = {
73909,
},
["Gatilho de Gradação de Equipamentos"] = {
73917,
},
["Fardo do Crepúsculo"] = {
73918,
},
["Invis de Missão de Durotar 1 - Lobo e Kodos"] = {
73919,
},
["Chuva Curativa"] = {
73920,
73921,
83504,
83505,
127363,
132763,
142923,
142924,
166387,
166388,
215729,
215730,
456366,
456770,
1297697,
1298679,
1307888,
},
["Velocidade de escape: Jaula"] = {
73926,
},
["Incentivar"] = {
73943,
73952,
73953,
74035,
74046,
74062,
74071,
74080,
75078,
75086,
75088,
90095,
91036,
},
["Teleportar para o Colossal Oeste"] = {
73944,
},
["Atar Corda"] = {
73945,
},
["Escravos São Libertados"] = {
73946,
},
["Velocidade de escape: Ao Interagir"] = {
73947,
},
["Velocidade de escape: Foguetes"] = {
73948,
},
["Teleportar de Volta ao Acampamento"] = {
73949,
},
["Levantar Lagarto Trovejante Afogado - Alvo"] = {
73950,
},
["Levantar Lagarto Trovejante Afogado - Efeito"] = {
73951,
},
["[DND] Persuaded"] = {
73954,
73955,
73960,
75075,
75106,
75107,
},
["Award Ysondre Kill Credit"] = {
73956,
},
["Evocar Suprimentos Crepusculares"] = {
73959,
},
["Coroa de Gelo – Anel de Reputação – Caminho da Força"] = {
73961,
},
["Toxina Cegante"] = {
73963,
},
["Velocidade de escape: Criar Foguetes Propulsores de Estágio Único"] = {
73966,
},
["Velocidade de Escape: Personagem Forçar Lançamento de Fofoca"] = {
73967,
},
["Evocar Veículo Arpoador (Solo)"] = {
73969,
},
["Subir a Bordo de Veículo Arpoador"] = {
73970,
},
["Evocar Provedor do Crepúsculo"] = {
73971,
},
["Verificar um Provedor"] = {
73972,
},
["Marcador de Localização de Pôster"] = {
73973,
74144,
},
["Dama Guerreira Naz'jar"] = {
73974,
77565,
78264,
},
["Bafo Doentio"] = {
73976,
93589,
},
["Bênção de Dadanga"] = {
73978,
},
["Em Busca de Artefatos"] = {
73979,
74642,
74643,
74644,
74645,
74646,
74647,
},
["[DND] Random Talk"] = {
73980,
73985,
},
["Sim"] = {
73982,
283978,
283985,
283996,
284008,
284043,
284045,
422093,
464027,
464028,
464029,
},
["Não"] = {
73983,
283980,
283986,
283997,
284009,
284044,
284046,
422095,
464035,
464037,
464038,
},
["Treinamento Mental"] = {
73984,
73996,
},
["Choque Profundo"] = {
73987,
},
["Evocar Lâmina Kor'kron"] = {
73988,
},
["O melhor uniforme de futebomba do mundo"] = {
73989,
},
["Revés de Kor'kron"] = {
73990,
},
["O confronto final: Ao Interagir - Evocar"] = {
73991,
},
["Teleportar para Estrada 01"] = {
73992,
},
["Buraco do Escravo: Ver Invisibilidade de Missão 01"] = {
73993,
},
["Golaço"] = {
73994,
376317,
},
["Resposta Evasiva"] = {
73995,
},
["Contato ilegal"] = {
73998,
},
["Ativos Tóxicos"] = {
73999,
},
["Espalhar Ativos Tóxicos"] = {
74000,
},
["Prontidão de Combate"] = {
74001,
},
["Redução"] = {
74003,
220532,
224433,
},
["Justa Causa"] = {
74004,
},
["Fluxo de Receitas"] = {
74005,
},
["O confronto final: Príncipe Mercador Gallywix - Fluxo de Receitas - Visual"] = {
74006,
},
["Alerta de Saída da Área!"] = {
74007,
1242508,
},
["Responda à Pergunta!"] = {
74008,
74009,
},
["Resposta Positiva Correta"] = {
74010,
},
["Resposta Positiva Incorreta"] = {
74011,
},
["Resposta Negativa Correta"] = {
74012,
},
["Resposta Negativa Incorreta"] = {
74013,
},
["O confronto final: O Melhor Uniforme de Futebomba do Mundo - Saída Voluntária - Efeito"] = {
74014,
},
["O confronto final: O Melhor Uniforme de Futebomba do Mundo - Saída Voluntária - Mestre"] = {
74015,
},
["O confronto final: O Melhor Uniforme de Futebomba do Mundo - Saída Involuntária - Mestre"] = {
74016,
},
["O confronto final: O Melhor Uniforme de Futebomba do Mundo - Saída Involuntária - Efeito"] = {
74017,
},
["Remover a mão do Bulho."] = {
74024,
},
["Fase de Missão 10"] = {
74025,
},
["O emissário do Chefe Guerreiro: Teleportar & Vincular para Orgrimmar"] = {
74029,
},
["Raptor de Montaria"] = {
74030,
},
["Message For Saurfang: Summon Raptor"] = {
74031,
},
["Message For Saurfang: Quest Accept"] = {
74032,
},
["Colocar Pôster"] = {
74033,
74098,
},
["Motivado"] = {
74034,
197495,
257956,
334470,
},
["Evocar Fluxo de Energia"] = {
74042,
82385,
90739,
},
["Visual de Fluxo de Energia"] = {
74043,
},
["Periódico do Fluxo de Energia"] = {
74044,
},
["Gatilho de Aparecimento de Fluxo de Energia"] = {
74047,
82377,
90741,
},
["Visual de Saltar Através da Janela d'Água"] = {
74048,
},
["O emissário do Chefe Guerreiro: Aceitar Missão"] = {
74049,
},
["O emissário do Chefe Guerreiro: Evocar Goblin Capturado 000"] = {
74050,
},
["O emissário do Chefe Guerreiro: Evocar Goblin Capturado 001"] = {
74051,
},
["O emissário do Chefe Guerreiro: Evocar Goblin Capturado 002"] = {
74052,
},
["O emissário do Chefe Guerreiro: Evocar Goblin Capturado 003"] = {
74053,
},
["O emissário do Chefe Guerreiro: Evocar Goblin Capturado 004"] = {
74054,
},
["O emissário do Chefe Guerreiro: Evocar Goblin Capturado 005"] = {
74055,
},
["O emissário do Chefe Guerreiro: Evocar Goblin Capturado 006"] = {
74056,
},
["O emissário do Chefe Guerreiro: Evocar Goblin Capturado 007"] = {
74057,
},
["O emissário do Chefe Guerreiro: Evocar Goblin Capturado 008"] = {
74058,
},
["O emissário do Chefe Guerreiro: Evocar Goblin Capturado 009"] = {
74059,
},
["Os Olhos de Licantote"] = {
74060,
},
["Miasma do Terror"] = {
74061,
},
["O emissário do Chefe Guerreiro: Verificação de Abandonar Missão"] = {
74064,
},
["O emissário do Chefe Guerreiro: Desaparecimento de Goblins Capturados"] = {
74065,
},
["Congelado!"] = {
74066,
},
["Tentáculo versus Samir"] = {
74067,
},
["Cavalgar Tentáculo D"] = {
74068,
},
["Aparecimento de Aura da Invisibilidade"] = {
74069,
},
["Vulcão: Pedregulho Flamejante - Sul"] = {
74070,
},
["Vulcão: Pedregulho Flamejante - Oeste"] = {
74072,
},
["Olho Vigilante do Recrutador"] = {
74073,
},
["Sifão da Peste"] = {
74074,
},
["Incenso Ardente"] = {
74075,
435883,
},
["Vulcão: Pedregulho Flamejante - Norte"] = {
74076,
},
["Evocar Espírito de Lo'Gosh"] = {
74077,
74475,
},
["Evocar Espírito de Goldrinn"] = {
74078,
74474,
},
["Bênção Elemental"] = {
74079,
75341,
},
["Validação de Deus-lobo"] = {
74083,
},
["Forçar Jogador a Evocar o Deus-lobo"] = {
74084,
},
["Vulcão: Pedregulho Flamejante - Leste"] = {
74085,
},
["Destruir Alma"] = {
74086,
},
["Nocautear Recruta"] = {
74087,
},
["Chamar Recruta"] = {
74089,
},
["Matar Todos os Jogadores"] = {
74090,
},
["O Santuário de Goldrinn foi Invadido"] = {
74091,
},
["EI Phase"] = {
74092,
},
["Phase - Quest Zone-Specific 16"] = {
74093,
},
["Phase - Quest Zone-Specific 17"] = {
74094,
},
["Phase - Quest Zone-Specific 18"] = {
74095,
},
["Phase - Quest Zone-Specific 19"] = {
74096,
},
["Phase - Quest Zone-Specific 20"] = {
74097,
},
["Evocar Cidadão de Orgrimmar"] = {
74099,
},
["Economias de Uma Vida: Teleportar e Vincular para as Ilhas Perdidas"] = {
74100,
},
["Volcanoth!: Missão Cumprida"] = {
74103,
},
["Ventos Solares"] = {
74104,
74105,
74106,
74107,
74108,
74109,
309705,
309706,
425548,
425564,
425568,
},
["[DND] Create Motivateatron"] = {
74111,
},
["Volcanoth!: Vincular Missão Abandonada"] = {
74113,
},
["Seguindo"] = {
74114,
160757,
160760,
293039,
299719,
},
["Visual de Evocar Pôster"] = {
74120,
74819,
},
["Peçonha Debilitante"] = {
74121,
358447,
424614,
1295123,
1318893,
},
["Jato Corrosivo"] = {
74122,
81635,
81636,
87393,
},
["Creator Spell Test - Trigger 1"] = {
74124,
},
["Cosmético – Brilho do Portal Roxo"] = {
74127,
},
["Cavalgar Tentáculo E"] = {
74130,
},
["Tentáculo versus Adarrah"] = {
74131,
},
["Maestria"] = {
74132,
74226,
74238,
104338,
114585,
165485,
165535,
165824,
},
["Véu Celeste"] = {
74133,
74372,
74373,
79370,
},
["Chuva Astral"] = {
74134,
74135,
74365,
74366,
74370,
74371,
},
["Supernova"] = {
74136,
74137,
76670,
99112,
146815,
154135,
157980,
226739,
244598,
244601,
372373,
395196,
395199,
395201,
424139,
424140,
424146,
424180,
424376,
424377,
426015,
426016,
429162,
429164,
429169,
429170,
429171,
432957,
1232948,
1232973,
1232978,
1232986,
1253066,
1253069,
1253071,
},
["Evocar Cria de Árderos"] = {
74138,
},
["Cavalgar Tentáculo F"] = {
74139,
},
["Tentáculo versus Mack"] = {
74140,
},
["Detecção de Invisibilidade de Missão 123 FLORESTA KELP'THAR"] = {
74141,
},
["Alimentar Cria de Árderos"] = {
74142,
},
["Sopro da Pequena Grande Chama"] = {
74143,
76665,
},
["Detecção de Invisibilidade de Missão na Floresta Kelp'thar 1"] = {
74145,
},
["Detecção de Invisibilidade de Missão na Floresta Kelp'thar 2"] = {
74146,
},
["Detecção de Invisibilidade de Missão na Floresta Kelp'thar 3"] = {
74147,
},
["Discursar"] = {
74148,
74219,
74222,
},
["Visualização de Céu Estrelado"] = {
74149,
},
["Soprar Bolha"] = {
74151,
75746,
77825,
},
["Discurso Realizado"] = {
74154,
74155,
74156,
},
["Perna Esquerda"] = {
74157,
},
["Gorloc Morto"] = {
74158,
},
["Perna Direita"] = {
74159,
},
["Cria de Árderos alimentada"] = {
74161,
},
["Massacre do Robô-açougueiro"] = {
74168,
},
["Cocorico-BUM: Criar  Fogos de Artifício de Controle Remoto"] = {
74171,
},
["Cocorico-BUM: Personagem Forçar Lançamento de Fofoca"] = {
74172,
},
["Instalar Robô-açougueiro"] = {
74175,
},
["Evocar Robô-açougueiro para o Cadáver"] = {
74176,
},
["Cocorico-BUM: Visual de Fogos de Artifício de Controle Remoto"] = {
74177,
},
["Lança-de-fogo Crepuscular Equipada"] = {
74180,
},
["Bater Asas"] = {
74183,
164862,
213327,
221186,
221188,
256469,
266934,
332710,
382688,
389119,
457306,
1214430,
1214472,
1248368,
1252575,
},
["Crédito por Disparar"] = {
74184,
},
["Resposta do Disparo"] = {
74185,
},
["Essência Celestial Maior"] = {
74186,
},
["Essência Celestial Inferior"] = {
74187,
},
["Criar Pedaço do Paraíso"] = {
74188,
},
["Vitalidade Terrena"] = {
74189,
},
["+7 em Todos os Atributos"] = {
74190,
},
["Potente de Atributos"] = {
74191,
},
["Inferior de Poder"] = {
74192,
},
["Evocar Tanque"] = {
74203,
74204,
74205,
},
["[DND] Create Teleporter"] = {
74206,
},
["Ruptura Elemental"] = {
74208,
},
["Reproduzir Discurso"] = {
74209,
},
["Excepcional de Força"] = {
74212,
104390,
},
["Armadura Potente"] = {
74214,
},
["Maior de Aceleração"] = {
74220,
74239,
104407,
104416,
},
["Canto Celeste"] = {
74224,
74225,
},
["Criar Item do Robô-açougueiro"] = {
74227,
},
["Força Jogador a Criar Robô-açougueiro"] = {
74228,
},
["Nuvem Cerebral"] = {
74233,
},
["Torrente de Poder"] = {
74241,
74242,
},
["Andavento"] = {
74243,
74244,
76534,
76557,
166812,
166841,
166842,
175362,
175367,
175368,
183480,
},
["Maior de Acerto Crítico"] = {
74247,
74248,
},
["+8 em Todos os Atributos"] = {
74249,
},
["Inigualável de Atributos"] = {
74250,
},
["Passo do Assassino"] = {
74252,
},
["Andalava"] = {
74253,
},
["Maior de Maestria"] = {
74255,
},
["Recuperar Artefato"] = {
74257,
},
["Ilustre Grão-mestre Encantador"] = {
74259,
},
["Servidor Libertado"] = {
74260,
},
["Imagem Espelhada W"] = {
74261,
},
["Imagem Espelhada E"] = {
74262,
},
["Imagem Espelhada N"] = {
74263,
},
["Visualização do Estado do Escudo de Mana"] = {
74266,
},
["Disfarce da Seita"] = {
74267,
92240,
},
["Track Archaeology Chests"] = {
74268,
},
["Caldeirão do Fogo"] = {
74269,
},
["Na Sala do Gélido Lamento"] = {
74276,
},
["Aura de Foguetes Terrestres"] = {
74283,
},
["Aplicar Aura de Foguetes Terrestres"] = {
74285,
74286,
},
["Aura de Fogo"] = {
74287,
233958,
298616,
},
["Aura de Terra"] = {
74288,
},
["Visual do Estado dos Lacaios"] = {
74289,
},
["Aura de Ar"] = {
74290,
},
["Evocar Bombardeiro GT"] = {
74291,
},
["Potencialização do Crepúsculo"] = {
74292,
86724,
373179,
},
["Validação de Fogo"] = {
74293,
},
["Concha Pulmoespiral"] = {
74298,
},
["Explosão de Imagem"] = {
74301,
},
["Reinicializar todas as Auras Elementais"] = {
74303,
},
["Validação de Terra"] = {
74304,
},
["Validação de Ar"] = {
74305,
},
["Destruidor de Tanque"] = {
74307,
74749,
459627,
465865,
474061,
},
["Validação de Água"] = {
74308,
},
["Tocha de Shandris"] = {
74309,
},
["GT Phase"] = {
74310,
},
["Disparar Foguete"] = {
74311,
74430,
135536,
135537,
},
["Transição Astral"] = {
74312,
108271,
263786,
292158,
},
["Impacto de Foguetes Terrestres"] = {
74313,
},
["Evocar Ilusão do Olho do Crepúsculo"] = {
74315,
},
["Visual de Explosão de Deslocamento Astral"] = {
74331,
74333,
90443,
},
["Forçar Jogador a Evocar o Olho do Crepúsculo"] = {
74334,
},
["Eu sou um Anzol"] = {
74344,
182727,
},
["Seguido por Kristoff"] = {
74351,
},
["Asas dos Malditos"] = {
74352,
},
["Familiar Astral NE"] = {
74353,
},
["Familiar Astral NO"] = {
74354,
},
["Chamado Celestial"] = {
74355,
74362,
74364,
115948,
116094,
},
["Visual do Estado dos Lacaios (orb)"] = {
74356,
},
["Detectar Marcador de Localização de Pôster"] = {
74357,
74358,
},
["Kristoff Está Pendurado na Corrente"] = {
74360,
},
["Periódico de Evocar Val'kyr"] = {
74361,
},
["Familiar Astral N"] = {
74363,
},
["Forçar Jogador a Evocar Kristoff"] = {
74368,
},
["Raio Flamejante"] = {
74369,
},
["Raio d'Água"] = {
74375,
299749,
299800,
304221,
367557,
368149,
368172,
368308,
436053,
},
["Trigger Spell: Kristoff Escapes"] = {
74376,
},
["Force Player to Trigger Kristoff Escape"] = {
74377,
},
["Cancelar Aura de Kristoff"] = {
74378,
94522,
},
["Raio Elétrico"] = {
74380,
80409,
145743,
145971,
258355,
258356,
},
["Feitiço do Controlador de Chuva Astral"] = {
74381,
},
["Feitiço do Controlador do Escudo de Mana"] = {
74382,
},
["Feitiço do Controlador de Familiar Astral"] = {
74383,
},
["Transe Espiritual"] = {
74386,
},
["Trigger Spell: Attacked by Ogre"] = {
74387,
},
["Trigger Spell: Discover Apocrypha"] = {
74388,
},
["Force Player to Trigger Ogre Comment"] = {
74389,
},
["Force Player to Trigger Apocrypha Comment"] = {
74390,
},
["Gota de Lava"] = {
74394,
82641,
179192,
179193,
179197,
372209,
372210,
372211,
394966,
394967,
394968,
},
["Evocar Arauto das Chamas"] = {
74398,
},
["Cosmético – Impacto de Equilíbrio da Natureza"] = {
74408,
},
["Selar Portal Onírico"] = {
74409,
},
["Arena - Aura Periódica"] = {
74410,
},
["Campo de batalha - Atenuação"] = {
74411,
},
["Revocação de Emergência"] = {
74412,
75510,
75553,
},
["Capturar Alma de Gordok"] = {
74415,
},
["Soprar Bolha para Si"] = {
74416,
},
["Evocar Elemental do Fogo Enraivecido"] = {
74418,
},
["Cosmético – Base de Nuvem Tempestuosa"] = {
74419,
},
["Evocar Elemental da Borrasca Enraivecido"] = {
74423,
74773,
},
["Forçar Lançamento de Evocar Elemental do Fogo Enraivecido"] = {
74424,
},
["Cosmético – Golpe com Raio"] = {
74425,
},
["Pairar – Forçar Animação"] = {
74426,
},
["Vinculação de Fase de Monstro Pós-mar"] = {
74427,
},
["Cosmético – Preparar Estado Direcionado de Feitiço (Natureza)"] = {
74428,
},
["Mack Bolha"] = {
74432,
},
["Transformar em Velino de Encantamento"] = {
74433,
},
["Evocar Mack Bolha"] = {
74435,
},
["Ragnaros"] = {
74436,
},
["Lançamento Forçado de Evocar Ragnaros"] = {
74437,
},
["Samir Bolha"] = {
74442,
},
["Evocar Samir"] = {
74443,
},
["Cancelar Aura Energizada"] = {
74444,
},
["Carregar Val'kyr"] = {
74445,
},
["Detecção de Invisibilidade de Ysondra 1"] = {
74447,
},
["Adarrah Bolha"] = {
74448,
},
["Evocar Adarrah"] = {
74449,
86751,
},
["Conjurar Veste do Recruta"] = {
74451,
88001,
},
["Sinalizador de Chamas"] = {
74453,
},
["Escudo do Poder XL-1"] = {
74458,
},
["Detecção de Invisibilidade de Missão em Rasgassal 4567"] = {
74459,
},
["Aura de Não Interação"] = {
74460,
},
["[DND] Boom"] = {
74461,
74463,
},
["Soldados Invis"] = {
74462,
},
["Tremer Câmera"] = {
74464,
94955,
101106,
151230,
151232,
151239,
151240,
220434,
244340,
244341,
253224,
254270,
254272,
254952,
268949,
1277928,
1295013,
},
["Evocar Rochas em Queda"] = {
74465,
74545,
},
["Invisibilidade de Elemental do Fogo Enraivecido"] = {
74466,
},
["Detectar Invisibilidade do Elemental do Fogo Enraivecido"] = {
74467,
},
["Aura do Para-raios 01"] = {
74468,
},
["Aura do Para-raios 02"] = {
74469,
},
["Mochila de Paraquedas"] = {
74471,
91835,
94210,
130888,
136133,
251403,
},
["Guardar Temor"] = {
74472,
},
["Conversar"] = {
74473,
74548,
74549,
74913,
75234,
85192,
86781,
149738,
205580,
205581,
205582,
205584,
205585,
274798,
325998,
461362,
1216447,
1216448,
},
["Adarrah Invis"] = {
74476,
},
["Samir Invis"] = {
74477,
},
["Mack Invis"] = {
74478,
},
["Detecção de Invisibilidade de Missão 4567"] = {
74480,
},
["Ver Adarrah"] = {
74481,
},
["Ver Mack"] = {
74482,
},
["Ver Samir CAVERNA"] = {
74483,
},
["Ver Soldados"] = {
74484,
},
["Transformação de Cristal"] = {
74485,
},
["Transmitir Mensagem de Cristal"] = {
74486,
},
["Forçar Caracol-peneira"] = {
74489,
},
["Mensageiro do Juízo Final"] = {
74491,
86619,
},
["Canalização Trança Verde"] = {
74492,
1227041,
},
["Couro Selvagem"] = {
74493,
84950,
},
["Transe"] = {
74494,
1240179,
1332072,
1332073,
},
["Teste de Ataque Múltiplo"] = {
74499,
},
["Táticas Brilhantes"] = {
74501,
74719,
},
["Marca Enervante"] = {
74502,
74505,
},
["Proteção do Cirurgião-geral"] = {
74503,
},
["Carregar Val'kyr (PODE LANÇAR VERIFICAÇÃO)"] = {
74506,
},
["Poder Sugado"] = {
74507,
},
["De frente para o Canal"] = {
74508,
116351,
},
["Onda Repelente"] = {
74509,
},
["Evocar Clone"] = {
74511,
91538,
93976,
94243,
94273,
94537,
94573,
97244,
97631,
98068,
98572,
99810,
99872,
102494,
146727,
171732,
429713,
452115,
1220968,
1224778,
},
["Alimentar com Frutinhas"] = {
74513,
},
["Detectar Infiltrador"] = {
74514,
},
["Lançamento Forçado de Detectar Infiltrador"] = {
74515,
},
["Ilustre Grão-mestre Minerador"] = {
74518,
},
["Ilustre Grão-mestre Herborista"] = {
74520,
},
["Ilustre Grão-mestre Esfolador"] = {
74523,
},
["Fundir Pirita"] = {
74529,
},
["Fundir Elemêntio"] = {
74530,
},
["Impacto Crepuscular"] = {
74533,
76194,
78121,
82723,
86369,
86371,
87947,
89280,
99148,
99393,
104504,
107583,
294707,
295667,
295738,
295895,
295896,
300657,
300681,
302386,
},
["Evocar Isca Abissal"] = {
74534,
},
["Hyjal em Chamas"] = {
74535,
},
["Corda de Isca Abissal"] = {
74536,
},
["Presas com Ponta Envenenada"] = {
74538,
126634,
126636,
129462,
},
["Gatilho de Arraia Abissal"] = {
74539,
},
["Aura de Gatilho de Arraia Abissal"] = {
74540,
},
["Corte Serrilhado"] = {
74542,
87395,
128051,
269169,
277517,
277518,
293089,
308891,
1258207,
},
["Aura Terrena de Golpe Flamejante"] = {
74543,
},
["Veneno Pustulante"] = {
74544,
74547,
},
["Barbatanas Hidrodinâmicas"] = {
74546,
},
["Explosão Enorme"] = {
74550,
},
["Evocar Brasa Ardente"] = {
74551,
},
["Evocar Elemental da Rocha"] = {
74552,
},
["Bandagem de Seribrasa"] = {
74556,
},
["Bandagem Grossa de Seribrasa"] = {
74557,
},
["Bandagem de Campo: Seribrasa Densa"] = {
74558,
},
["Ilustre Grão-mestre Socorrista"] = {
74560,
},
["Evocar Espírito da Água"] = {
74561,
},
["Combustão Abrasadora"] = {
74562,
74607,
74610,
},
["Visual da Correia de Murloc"] = {
74563,
74568,
},
["Evocar' Árvore"] = {
74565,
},
["Marca de Combustão"] = {
74567,
},
["Corda de Cavalgada Abissal, Pendurado Atrás"] = {
74570,
},
["Bênção de Ysondra"] = {
74572,
},
["Assento de Montaria, Iniciando Atrás"] = {
74573,
},
["Forçar Lançamento de Cavalgada Abissal"] = {
74574,
},
["Seta de Pesadelo"] = {
74578,
189984,
200185,
204808,
206920,
212834,
222110,
225899,
247009,
425873,
},
["Forçar Lançamento de Corda de Cavalgada"] = {
74580,
},
["Crise de Identidade"] = {
74589,
408172,
},
["Explosão, Natureza (3,0)"] = {
74605,
},
["Evocar Cavalo-marinho Abissal"] = {
74609,
},
["Twilight Sermon Horde Start Event"] = {
74611,
},
["Twilight Sermon Alliance Start Event"] = {
74614,
},
["Chamas do Crepúsculo"] = {
74616,
75466,
75473,
75931,
75932,
75938,
75939,
77643,
86199,
86228,
86585,
95822,
105572,
105579,
105580,
105605,
105607,
105610,
105611,
105612,
105613,
105614,
105615,
105652,
105653,
105654,
105655,
105656,
105657,
105659,
105661,
105662,
105663,
105700,
105703,
105705,
105817,
108049,
108050,
108051,
108053,
108076,
109681,
109682,
109703,
109704,
302387,
302388,
302390,
},
["Chama Azul"] = {
74617,
190596,
267209,
},
["Resgatando"] = {
74618,
74654,
75140,
155123,
186268,
189686,
193939,
194116,
195028,
208125,
208126,
210119,
210328,
215656,
220835,
220844,
220845,
230375,
230475,
233663,
235185,
239487,
242632,
243720,
244682,
245423,
245673,
254276,
255799,
258695,
259224,
259368,
259492,
260491,
263220,
264816,
265300,
265906,
266943,
267051,
270377,
272373,
272734,
273129,
273138,
273619,
278796,
278828,
278829,
278832,
278839,
278843,
278845,
278846,
278852,
278854,
278855,
278856,
283839,
310141,
310591,
311331,
327057,
350281,
355997,
359909,
360204,
360205,
360208,
363254,
367877,
370237,
371595,
374756,
374777,
383502,
386239,
387512,
389563,
400634,
415156,
415161,
418157,
429234,
431277,
431281,
431282,
431538,
443523,
448793,
452189,
459352,
464657,
468627,
468749,
471537,
473584,
474449,
1214622,
1216691,
1226248,
1227849,
1257535,
1257944,
1285812,
1286608,
1288510,
1288924,
1291579,
1302710,
1303355,
1309764,
},
["Evocar Tudo Abissal"] = {
74619,
},
["Escudo de Durak Visual"] = {
74621,
},
["Forçar Lançamento de Corda de Cavalgada Abissal"] = {
74628,
},
["Combustão Periódica"] = {
74629,
},
["Visual do Anel Flamejante"] = {
74632,
},
["Força da Mão"] = {
74633,
},
["Cerco de Chão"] = {
74634,
74636,
},
["Impacto do Meteoro"] = {
74637,
74641,
74648,
74712,
74713,
74717,
74718,
98500,
98517,
171017,
171018,
171152,
171154,
171156,
396406,
396439,
396455,
396463,
396552,
396891,
},
["Evocação de Cerco de Chão"] = {
74639,
},
["Gatilho de Evocação de Cerco de Chão"] = {
74640,
},
["Avançando"] = {
74651,
133260,
},
["Saltar para Frente"] = {
74652,
},
["Teleportar para o Colossal Leste"] = {
74655,
},
["Teleportar de Volta ao Repouso do Sonhador"] = {
74656,
},
["Canal de Escudo de Durak"] = {
74662,
},
["Guiando um Corço"] = {
74663,
},
["Cervinho Ferido Morto ou Resgatado"] = {
74664,
},
["Corda de Cavalgada Abissal, Pendurado Perto"] = {
74665,
},
["Corda de Cavalgada Abissal, Pendurado em Cima"] = {
74666,
},
["Transformação do Escudo de Durak Estágio 2"] = {
74667,
},
["Gatilho de Evocação de Ataque Relâmpago"] = {
74668,
},
["Evocação de Ataque Relâmpago"] = {
74669,
},
["Ataque Relâmpago"] = {
74670,
74675,
155866,
179886,
179889,
179897,
185240,
185242,
190627,
190628,
236839,
238330,
238331,
238332,
238333,
},
["Verificação de Velocidade"] = {
74671,
},
["Sucesso de Evento"] = {
74672,
},
["Fracasso de Evento"] = {
74673,
},
["Convocar Hipogrifo Selvagem"] = {
74674,
},
["Eu sou uma Lanterna"] = {
74676,
},
["Vínculo de Tyrus"] = {
74677,
74678,
},
["Aviso de Segurar Firme (Velocidade)"] = {
74679,
},
["Canalizar Fluxo"] = {
74697,
},
["Malícia de Modgud"] = {
74699,
90170,
},
["Teleportar de Volta para Plataforma Abissal"] = {
74700,
},
["Evocar Resgate de Erunak"] = {
74701,
},
["Forçar Lançamento de Resgate de Erunak"] = {
74702,
},
["Forçar Lançamento de Isca Abissal"] = {
74704,
},
["Soldado Especial Invis"] = {
74705,
},
["Ver Soldado Especial"] = {
74706,
},
["Detecção de Invisibilidade de Missão 45678"] = {
74708,
},
["Forçar Lançamento de Explosão Enorme"] = {
74710,
},
["Corda de Cavalgada Abissal, Mãos Conectadas"] = {
74711,
},
["Chifre Negro Convencido"] = {
74722,
},
["Evocar Faiscaflamas Livres"] = {
74723,
},
["Evocar Larápio da Horda"] = {
74727,
},
["Forçar o Jogador a Evocar Larápio da Horda"] = {
74728,
},
["Lamento Folhoso"] = {
74729,
74737,
},
["Evocar Draco Esmeralda"] = {
74730,
75638,
},
["Assento de Montaria, Segurando Atrás"] = {
74731,
},
["Lançamento Forçado – Evocar Faiscaflamas Livres"] = {
74732,
},
["Assento de Montaria, Nadando para Esquerda"] = {
74733,
},
["Assento de Montaria, Nadando para Direita"] = {
74734,
},
["Gnomiconfiança"] = {
74735,
},
["Sopro de Draco Pairavento"] = {
74736,
},
["Convocar Fogo-fátuo Selvagem"] = {
74738,
},
["Segurar Firme!"] = {
74739,
86332,
},
["Virar para Esquerda"] = {
74740,
},
["Virar para Direita"] = {
74741,
},
["Assento de Montaria, Nadando Atrás"] = {
74743,
},
["Forçar Lançamento de Assento de Montaria, Nadando Atrás"] = {
74748,
},
["Convocar Arvoroso Selvagem"] = {
74756,
},
["Pollard FDA Crédito pela Morte"] = {
74757,
},
["Rastrear Rotação"] = {
74758,
138525,
},
["Garrafa de Grogue"] = {
74759,
75541,
75542,
},
["Evocar Senhor Infernal Subjugado"] = {
74760,
},
["Cancelar Pollard Ver Invis"] = {
74761,
},
["Bomba Radioativa"] = {
74764,
},
["Evento de Velocidade"] = {
74765,
},
["Flecha Azul Grande"] = {
74767,
80185,
87864,
},
["Corte Crepuscular"] = {
74768,
74769,
},
["Checagem Esquerda"] = {
74770,
},
["Checagem Direita"] = {
74771,
},
["Impacto Tempestuoso"] = {
74772,
85979,
85980,
220378,
220379,
220384,
278080,
375459,
381512,
381513,
381514,
381515,
388433,
392381,
394802,
395531,
395831,
400382,
436249,
436251,
436252,
},
["Forçar Lançamento Evocar Elemental da Borrasca Enraivecido"] = {
74774,
},
["Estado de Estilhaço Estelar"] = {
74780,
},
["Brado da Retardar"] = {
74781,
},
["Detecção de Invisibilidade de Beira Fundo 1"] = {
74783,
},
["Erupção de Solo e Lava"] = {
74787,
},
["Anel de Fogo"] = {
74788,
74825,
119541,
119544,
119549,
119567,
119573,
119590,
353082,
353084,
353102,
353103,
},
["GT Over Phase"] = {
74789,
},
["Choque Estelar"] = {
74791,
},
["Perda de Agarre"] = {
74794,
},
["Marca de Consumição"] = {
74795,
1252114,
1252115,
},
["Bomba de Tinta"] = {
74797,
},
["[DND] Quest Credit"] = {
74801,
75389,
412719,
},
["Consumição Periódica"] = {
74803,
},
["Evocar Verínias"] = {
74804,
},
["Visual de Transformação de Verínias"] = {
74805,
},
["Sopro Negro"] = {
74806,
93611,
93612,
94633,
94635,
248301,
248302,
252769,
252770,
254074,
254075,
1294280,
},
["Reino Crepuscular"] = {
74807,
},
["Fase Crepuscular"] = {
74808,
},
["Evocar Portal Crepuscular"] = {
74809,
86287,
86288,
86289,
},
["Deixar o Reino Crepuscular"] = {
74812,
},
["Evocar Cidadão de Ventobravo"] = {
74820,
},
["Corporalidade"] = {
74826,
74827,
74828,
74829,
74830,
74831,
74832,
74833,
74834,
74835,
74836,
},
["Doença de Modgud"] = {
74837,
},
["Tragam o Ódio"] = {
74840,
},
["Forçar Lançamento Ódio"] = {
74841,
},
["Capote de Gnomeregan"] = {
74842,
},
["Evocar Espreitador das Profundezas Vashj'ir"] = {
74843,
104986,
},
["Evocar Naga AICast"] = {
74844,
},
["Evocar Aura de Naga"] = {
74845,
74995,
},
["Ferida Sangrenta"] = {
74846,
113855,
135528,
200103,
231999,
252750,
296777,
326298,
361049,
},
["Capote de Orgrimmar"] = {
74847,
},
["Mudança de Fase 2: Intro Caverna"] = {
74848,
},
["Mudança de Fase 3: Intro Caverna"] = {
74849,
},
["Mudança de Fase 1: Intro Caverna"] = {
74850,
},
["Aura do Ciclone de Fogo"] = {
74851,
},
["Hipogrifo Fulgurante"] = {
74854,
74855,
74856,
},
["Forçar Lançamento de Mudança de Fase 3: Intro Caverna"] = {
74857,
},
["Forçar Lançamento de Mudança de Fase 2: Intro Caverna"] = {
74858,
},
["Evocar Skardyn"] = {
74859,
428281,
453049,
453054,
453259,
},
["Evocar Espreitador das Profundezas Vashj'ir (para PNJ)"] = {
74861,
},
["Tyrus Chifre Negro Está Cativo"] = {
74862,
},
["Bênção de Loa"] = {
74865,
75169,
1258017,
},
["Correntes de Fandral"] = {
74866,
76236,
},
["Cosmético de Escravizar Gronn"] = {
74867,
74884,
},
["Evocar Pollard"] = {
74874,
},
["Bolha Pollard"] = {
74877,
},
["Aura de Visão Vincular Pollard"] = {
74879,
},
["Liberar Tyrus Chifre Negro dos Grilhões"] = {
74882,
},
["Chifre Negro se Liberta"] = {
74883,
},
["Vincular Visão a Pollard"] = {
74886,
},
["Gatilho de Murloc"] = {
74889,
76890,
},
["Estátua instantânea"] = {
74890,
75055,
75058,
75731,
},
["Aura de Evocar Pollard do Jogador"] = {
74891,
},
["Forcecast Summon Blackhorn"] = {
74892,
},
["Evocar Pollard Naga"] = {
74893,
},
["Evocar Fandral"] = {
74894,
},
["Lançamento Forçado de Evocar Fandral"] = {
74895,
},
["Montar em Naga"] = {
74896,
75035,
},
["Cancelar Aura de Zona"] = {
74897,
},
["Goblin em pele de tubarão: Em 50 pct dos Pontos de Vida do Chefe Expressão para Controlador"] = {
74899,
},
["Expressão – Atacar Desarmado"] = {
74900,
100853,
1232785,
},
["Arrastando Naga Morta"] = {
74901,
},
["Temporada de Caça: Repulsão Elemental"] = {
74902,
},
["Harmonizar"] = {
74903,
457072,
457101,
465360,
468644,
1245447,
1245926,
},
["Pegar Sapo Sen'jin"] = {
74904,
74905,
},
["Falange Pessoal"] = {
74908,
74914,
223584,
},
["Pancada de Relance"] = {
74909,
},
["Eu sou uma Escada"] = {
74915,
},
["O confronto final: Missão Cumprida"] = {
74916,
},
["Estado do Sapo Espião"] = {
74917,
},
["Rinoceronte Branco Lanoso"] = {
74918,
},
["Escalar Árvore"] = {
74920,
97363,
97427,
},
["Subir"] = {
74922,
93483,
240575,
259945,
263717,
287428,
288445,
291200,
299545,
311726,
311727,
311731,
334234,
334242,
337589,
347549,
398273,
1297639,
},
["O emissário do Chefe Guerreiro: Personagem Forçar Lançamento de Fofoca"] = {
74924,
},
["[DND] Bat Transform"] = {
74929,
},
["Escudo de Luz"] = {
74930,
74938,
76573,
80747,
83697,
83698,
150762,
192018,
192022,
192035,
228162,
228270,
228272,
249711,
},
["[DND] Tiger Transform"] = {
74931,
},
["Gelito Frígido"] = {
74932,
},
["Inspirar!"] = {
74934,
},
["Incitar!"] = {
74935,
},
["Adular!"] = {
74937,
},
["Aura Frígida do Gelito Frígido"] = {
74939,
},
["Assento da Árvore 01"] = {
74940,
},
["Saraivada de Flechas Flamejantes"] = {
74945,
},
["Gatilho Periódico da Saraivada de Flechas Flamejantes"] = {
74946,
},
["Desistir"] = {
74947,
394408,
},
["Discurso do Crepúsculo"] = {
74948,
},
["Remover Aura de Escalar Árvore"] = {
74949,
97364,
},
["Aura de Resfriamento do Gelito Frígido"] = {
74957,
},
["Inspiração"] = {
74961,
150697,
178690,
178694,
190495,
215962,
227098,
227099,
313388,
320105,
343591,
358837,
361950,
390676,
390677,
},
["Louco"] = {
74962,
},
["Divisibilidade"] = {
74963,
},
["Peça de Tecido de Seribrasa"] = {
74964,
},
["[DND] Summon Crab"] = {
74965,
},
["Enviar Ping"] = {
74966,
98073,
110166,
114391,
133482,
144353,
166339,
233800,
234087,
251209,
254056,
254057,
283212,
309691,
311954,
318422,
335281,
335380,
335385,
335386,
360234,
360238,
449914,
},
["Generic Mod Aura Vision - Quest Zone-Specific 01"] = {
74967,
},
["Generic Mod Aura Vision - Quest Zone-Specific 02"] = {
74968,
},
["Evocar Sapo Harmonizado"] = {
74970,
},
["Estado do Sinalizador Vermelho"] = {
74971,
},
["Brumagris"] = {
74972,
},
["Descer"] = {
74974,
75070,
169272,
169275,
169278,
169322,
172643,
240576,
259715,
303871,
312655,
},
["Roubar Bolsa"] = {
74975,
},
["Rugido Desnorteador"] = {
74976,
377707,
},
["Liberem os Sapos!"] = {
74977,
},
["Echo Isles: Unlearned Spy Frog Taxi"] = {
74978,
},
["Invisibilidade de Sapo Espião"] = {
74980,
},
["Lâminas Duplas"] = {
74981,
},
["Ver Invisibilidade de Sapo Espião"] = {
74982,
},
["Olhar Petrificante"] = {
74983,
77503,
86581,
86676,
133769,
133770,
133772,
140248,
200429,
200431,
242038,
242042,
257626,
257628,
258390,
263841,
270410,
373521,
374719,
392425,
392432,
461886,
461891,
},
["Pisada Potente"] = {
74984,
136855,
147638,
147641,
206355,
216000,
227363,
227586,
228669,
228670,
322740,
382832,
434761,
449922,
454523,
1236559,
1236560,
1242270,
},
["Subjugar Naga - ATIVADO"] = {
74988,
},
["Evocar Plumaluna Antigo"] = {
74989,
},
["Forçar o Jogador a Evocar Ancestral"] = {
74991,
},
["Evocar Troll Hediondo"] = {
74992,
},
["Colocar Totem de Prisão Terrena Modificado"] = {
74994,
},
["Evocar Caranguejo de Areia Branca"] = {
74997,
},
["Pegar Arma"] = {
75000,
174397,
},
["Ímpeto com Pulo"] = {
75002,
80585,
121190,
131942,
160072,
200396,
237564,
244991,
},
["Evocar Enguia Dentagulha"] = {
75003,
},
["Beliscão"] = {
75004,
120468,
214053,
217394,
222180,
243563,
256065,
259462,
297584,
389255,
468672,
468677,
472323,
},
["Subjugar Naga"] = {
75005,
},
["Evocar Troll Hediondo 2"] = {
75006,
},
["Evocar Caranguejo de Areia Chefe"] = {
75009,
},
["Crédito Pela Morte do Totem de Sambino."] = {
75010,
},
["Cova do Totem do Sambino"] = {
75013,
},
["Uivo de Loucura"] = {
75014,
},
["Maldição das Sombras"] = {
75015,
284256,
},
["Terra Profanada"] = {
75016,
117986,
117988,
117989,
118091,
143959,
143960,
143961,
144357,
237710,
237715,
306726,
306750,
306752,
306828,
314565,
1298457,
1298460,
1298462,
1298466,
1298591,
1298684,
1307210,
1307211,
1307212,
1307213,
1314196,
},
["Títere do Zalazane"] = {
75018,
75496,
},
["Ira do Crepúsculo"] = {
75019,
75020,
},
["Olhar Prismático"] = {
75021,
},
["Eu sou um Trampolim"] = {
75022,
},
["Ímpeto de Chamas"] = {
75024,
75025,
248368,
248369,
},
["Efeito de Entrada do Bwonsamdi"] = {
75028,
},
["Forçar Jogador a Montar em Naga"] = {
75030,
},
["Totem Modificado Próximo"] = {
75036,
},
["Forçaritem Totem da Terra Aleatório"] = {
75037,
},
["Visual de Brilho do Guerreiro da Carranca"] = {
75041,
},
["Ativar Efeito do Guerreiro da Carranca"] = {
75053,
},
["Corrupção Sombria"] = {
75054,
293796,
293924,
295155,
300709,
307516,
},
["Batida Empaladora"] = {
75056,
75057,
199026,
358623,
358627,
358630,
358631,
},
["Foco Crítico"] = {
75060,
191328,
215107,
372013,
},
["Gosto de Corrupção"] = {
75061,
},
["Divisão Crepuscular"] = {
75063,
},
["Puxar Rédeas"] = {
75067,
269492,
368621,
},
["Efeito de Fixar"] = {
75071,
},
["Ping Inferno"] = {
75072,
},
["Voluntário"] = {
75076,
},
["Calor Ardente"] = {
75077,
75083,
77768,
82301,
92934,
369006,
421639,
},
["Dom de Bwonsamdi"] = {
75080,
272122,
277237,
278296,
284446,
284568,
285981,
288189,
289169,
290373,
},
["Tambores de Guerra de Vol'jin"] = {
75082,
75102,
},
["Dom de Bwonsamdi – Forçar Lançamento"] = {
75085,
},
["Forçaritem Totem de Prisão Terrena do Sambino"] = {
75087,
},
["Coloque Totem da Garra de Pedra Modificado"] = {
75089,
},
["Coloque Totem da Força da Terra Modificado"] = {
75090,
},
["Coloque Totem Litopele Modificado"] = {
75091,
},
["Efeitos de Escalar Árvore"] = {
75092,
},
["Forçaritem Totem da Garra de Pedra do Sambino"] = {
75093,
},
["Forçaritem Totem Litopele do Sambino"] = {
75094,
},
["Forçaritem Totem da Força da Terra do Sambino"] = {
75095,
},
["Evocar Espírito do Trovão"] = {
75096,
},
["Só no sapatinho: Disfarce de Imbecil"] = {
75098,
},
["Escudo do Zalazane"] = {
75099,
75223,
75497,
},
["Vórtice de Toshe"] = {
75104,
},
["Restos Mortais de Zalazane"] = {
75105,
},
["Evocar Bwonsamdi"] = {
75108,
244684,
254160,
254165,
272644,
},
["Gatilho de Vórtice de Toshe"] = {
75109,
},
["Carro CR (Azul) Olhar e Acalmar"] = {
75110,
},
["Controle-remoto do Carrinho Bate-bate Azul"] = {
75111,
},
["Evocar Vórtice de Toshe"] = {
75112,
},
["Pulo do Urso"] = {
75119,
},
["A alma da festa: PJ - Borbulhante"] = {
75122,
},
["A alma da festa: PJ - Dançar"] = {
75123,
},
["A alma da festa: PJ - Tira-gostos"] = {
75124,
},
["Tempestade de Lâminas"] = {
75125,
75126,
93372,
93373,
125301,
125310,
125312,
125325,
125327,
131429,
131444,
166748,
166849,
170459,
191893,
241954,
241955,
241956,
358496,
358501,
},
["Matar Jogadores do Gélido Lamento"] = {
75127,
},
["Cidadão de Kezan na Geral: Jogar Lata de Jaka'Cola"] = {
75133,
},
["Robô-foguete Azul de Corda"] = {
75134,
},
["Bonequinha de Trapos Azul"] = {
75135,
},
["Taca-urso"] = {
75139,
97395,
},
["Sonho da Muralha Celeste"] = {
75141,
},
["Sonho do Geodomo"] = {
75142,
},
["Sonho de Hyjal"] = {
75144,
},
["Sonho de Ragnaros"] = {
75145,
},
["Sonho de Azshara"] = {
75146,
},
["Espírito do Tigre"] = {
75147,
},
["Rede de Seribrasa"] = {
75148,
75247,
},
["Magilinha Fantasma"] = {
75149,
75255,
},
["Magilinha Fantasma Poderosa"] = {
75150,
75310,
},
["Magilinha Encantada"] = {
75151,
75250,
},
["Magilinha Encantada Poderosa"] = {
75152,
75309,
},
["Ilustre Grão-mestre Alfaiate"] = {
75157,
},
["Laceração Sanguinária"] = {
75160,
},
["Estraçalhamento Giratório"] = {
75161,
},
["Aura do Espírito do Tigre"] = {
75165,
},
["Aura do Espírito do Tigre (Cavalgador)"] = {
75166,
},
["Cancelar Espírito do Tigre"] = {
75167,
},
["Mortalha da Matriarca"] = {
75179,
},
["Detectar QZS 3"] = {
75180,
},
["Evocar Zen'tabra"] = {
75181,
142430,
},
["Forçar Lançamento de Evocar Zen'tabra"] = {
75182,
},
["Desenrolar Tecido de Seribrasa"] = {
75183,
},
["Deixa de Zen'tabra"] = {
75185,
},
["Forçar Lançamento de Espírito do Tigre"] = {
75186,
},
["Evocar Matriarca Tigresa"] = {
75187,
},
["Forçar Lançamento de Evocar Matriarca Tigresa"] = {
75188,
},
["Montar em Tartaruga Marinha"] = {
75189,
},
["Enfraquecimento"] = {
75192,
378079,
378080,
},
["Enviar Ping para Zen'tabra"] = {
75195,
},
["Forçar Lançamento de Enviar Ping para Zen'tabra"] = {
75196,
},
["Crédito de Zen'tabra"] = {
75197,
},
["Desaparecimento de Tartaruga"] = {
75200,
},
["Cavalo Marinho de Vashj'ir"] = {
75207,
},
["Criar Caixa de Tabardos"] = {
75209,
},
["Visual do Espetinho de Erunak"] = {
75210,
},
["Brunichama"] = {
75211,
87373,
},
["Gatilho de Evocar Zen'tabra Controlador"] = {
75212,
},
["Expressão do Chefe & Aura de Não Evocação"] = {
75213,
},
["Visual da Máscara da Carranca 01"] = {
75214,
75228,
},
["[DND] Travel Transform"] = {
75216,
},
["Enviar Ping para Espetinho de Erunak"] = {
75217,
},
["Invocação de Chama"] = {
75218,
75222,
75232,
75233,
93777,
93778,
93779,
},
["Visual da Máscara da Carranca 02"] = {
75219,
75229,
},
["Visual da Máscara da Carranca 03"] = {
75220,
75230,
},
["Alcance de Detecção de Mod Aumentado"] = {
75224,
76651,
},
["Invocação da Chama Sombria"] = {
75225,
448013,
448028,
},
["Coração de Chocolate - Genérico"] = {
75226,
176795,
},
["Evocar Fogotusco"] = {
75227,
},
["Chama Sombria Invocada"] = {
75235,
},
["Transformar Espetinho"] = {
75236,
},
["Nova de Chama Sombria"] = {
75238,
169035,
169036,
203346,
222575,
222576,
410139,
},
["Deixa para Bufar"] = {
75239,
},
["Pisada Reverberante"] = {
75241,
360213,
},
["Soco de Rocha"] = {
75242,
263622,
},
["Phase - Quest Zone-Specific 9 - Emerald Dream"] = {
75243,
},
["Talho"] = {
75244,
130524,
132966,
158083,
168383,
168598,
170371,
185497,
189067,
260058,
261044,
290434,
290755,
294183,
298580,
341889,
341931,
357082,
387238,
392465,
395028,
406765,
428679,
431147,
455148,
1215092,
1217079,
1223617,
1236626,
1253926,
1253941,
1253959,
1253964,
1254039,
1323252,
1328940,
1332548,
},
["Seta Sombria Incandescente"] = {
75245,
75246,
},
["Cinto de Necrosseda"] = {
75248,
},
["Braçadeiras de Necrosseda"] = {
75249,
},
["Omoplatas de Necrosseda"] = {
75251,
},
["Botas de Necrosseda"] = {
75252,
},
["Luvas de Necrosseda"] = {
75253,
},
["Perneiras de Necrosseda"] = {
75254,
},
["Capucho de Necrosseda"] = {
75256,
},
["Veste de Necrosseda"] = {
75257,
},
["Cinto Cura-espírito"] = {
75258,
},
["Braçadeiras Cura-espírito"] = {
75259,
},
["Omoplatas Cura-espírito"] = {
75260,
},
["Botas Cura-espírito"] = {
75261,
},
["Luvas Cura-Espírito"] = {
75262,
},
["Perneiras Cura-espírito"] = {
75263,
},
["Bolsa de Seribrasa"] = {
75264,
},
["Sacola Sobrenatural"] = {
75265,
},
["Capucho Cura-espírito"] = {
75266,
},
["Veste Cura-espírito"] = {
75267,
},
["Bolsa de Expedição Hyjal"] = {
75268,
},
["Cinto de Ignitrama Cruel"] = {
75269,
},
["Braçadeiras de Seribrasa Cruéis"] = {
75270,
},
["Revés Retalhador"] = {
75271,
1312026,
},
["Crepúsculo Infiltrante"] = {
75274,
75317,
75318,
104534,
104537,
},
["Aura de Temporizador de Tartaruga"] = {
75276,
},
["Temporizador de Tartaruga Expirado"] = {
75277,
},
["Evocar Tubarão"] = {
75278,
278136,
},
["Atacar Tartaruga"] = {
75279,
},
["Radiação Vermelha Grande"] = {
75280,
},
["Summon Turtle Death Bunny"] = {
75281,
},
["Montar em Tubarão"] = {
75282,
256410,
},
["Sangue de Tartaruga"] = {
75283,
},
["Evocar Espreitador das Profundezas Vashj'ir (para QGs)"] = {
75284,
},
["Remover Fase Área 3 e Invis 3"] = {
75286,
},
["Traje de Gala de Seribrasa Preto"] = {
75288,
},
["Cartola da Alta Sociedade"] = {
75289,
},
["Braçadeiras de Ignitrama Cruéis"] = {
75290,
},
["Omoplatas de Seribrasa Cruéis"] = {
75291,
},
["Omoplatas de Ignitrama Cruéis"] = {
75292,
},
["Cinto de Seribrasa Cruel"] = {
75293,
},
["Botas de Ignitrama Cruéis"] = {
75294,
},
["Luvas de Seribrasa Cruéis"] = {
75295,
},
["Luvas de Ignitrama Cruéis"] = {
75296,
},
["Botas de Seribrasa Cruéis"] = {
75297,
},
["Cinto das Profundezas"] = {
75298,
},
["Cinto sem Sonhos"] = {
75299,
},
["Culotes dos Pesadelos Reparados"] = {
75300,
},
["Pantalonas do Ascendido pelas Chamas"] = {
75301,
},
["Calças de Ignitrama Cruéis"] = {
75302,
},
["Veste de Ignitrama Cruel"] = {
75303,
},
["Capucho de Ignitrama Cruel"] = {
75304,
},
["Veste de Seribrasa Cruel"] = {
75305,
},
["Capucho de Seribrasa Cruel"] = {
75306,
},
["Calças de Seribrasa Cruéis"] = {
75307,
},
["Bolsa Ilusória"] = {
75308,
},
["Tsunami"] = {
75311,
76045,
76560,
76567,
89183,
},
["Repulsão de Tsunami"] = {
75312,
},
["Soar Gongo Ritual"] = {
75313,
},
["Omen Event Credit"] = {
75319,
},
["Chama de Valiona"] = {
75321,
},
["Hino Reverberante"] = {
75322,
75323,
},
["Direcionado Removido da Fase 3"] = {
75324,
},
["O Barcódromo: Forçar Lançamento de Fofoca - Horda"] = {
75325,
},
["O Barcódromo: Forçar Lançamento de Fofoca - Aliança"] = {
75326,
},
["Levitação da Voz dos Espíritos"] = {
75333,
},
["O Barcódromo: Evocar Explorador da Água"] = {
75335,
},
["Explorador da Água"] = {
75337,
},
["Poço do Pesadelo"] = {
75340,
303818,
303819,
303956,
303958,
},
["Lança de Caça de Toshe"] = {
75342,
},
["Evocar Balão de Ar do Sambino"] = {
75345,
},
["Inflar Balão de Ar"] = {
75346,
},
["Ruptura do Solo"] = {
75347,
},
["Sombras Inertes"] = {
75348,
75350,
75351,
},
["Dente do Mordisco"] = {
75352,
},
["Fragmentação de Tartaruga"] = {
75353,
},
["Uivo Horripilante"] = {
75355,
84813,
452440,
452441,
452442,
},
["Punhada"] = {
75356,
394019,
},
["O Barcódromo: Evocar Viajante da Água"] = {
75357,
},
["Viajante da Água"] = {
75358,
},
["Conhaque Envelhecido"] = {
75359,
},
["Corte Valentão"] = {
75361,
255614,
},
["Florete Enferrujado"] = {
75363,
82595,
},
["Grande Caboom"] = {
75364,
},
["Ossos de Bwonsamdi DpT"] = {
75373,
},
["Medo Periódico dos Ossos de Balonsamedi"] = {
75374,
},
["Partes de Tartaruga 01"] = {
75375,
},
["Partes de Tartaruga 02"] = {
75376,
},
["Investida de Balonsamedi"] = {
75377,
},
["Visual de Escavar"] = {
75379,
},
["Parrrla!"] = {
75380,
},
["Crédito Pela Morte do Balão de Ar do Sambino"] = {
75386,
},
["Pequeno Tapete de Lunatrama"] = {
75387,
},
["Corte Oxidante"] = {
75388,
},
["Criar Isca de Tubarão"] = {
75390,
},
["Evocar Isca de Tubarão"] = {
75393,
254813,
},
["Isca do Mordisco"] = {
75394,
},
["Entabuado"] = {
75395,
82599,
},
["Limpar Penalidades"] = {
75396,
},
["Treinamento de Agilidade"] = {
75397,
},
["Crédito do Ódio Ardente"] = {
75398,
},
["Evocar Tubarão Sedento de Sangue"] = {
75399,
},
["Isca de Tubarão"] = {
75400,
},
["Force Creator Ping Bunny"] = {
75401,
},
["Mestre Enviar Ping para Saco"] = {
75402,
},
["Saco Enviar Ping para Tubarão"] = {
75403,
},
["Aura de Queda para Morte"] = {
75404,
},
["Aura de Tubarão para Saco"] = {
75405,
},
["Saco Montar em Tubarão"] = {
75406,
},
["Aura de Tubarão para Criador"] = {
75407,
},
["Criador Montar em Tubarão"] = {
75408,
},
["Virar à esquerda"] = {
75409,
193392,
},
["Ascender"] = {
75410,
166712,
218204,
1289903,
1289904,
1289939,
1289940,
1289947,
1289948,
1309739,
},
["Virar à direita"] = {
75411,
193393,
},
["Grito de Convocação"] = {
75414,
75415,
407124,
},
["Reagrupamento"] = {
75416,
87761,
93954,
165551,
165570,
},
["Mounting Check"] = {
75420,
},
["Echo Isles: Unlearned Troll Recruit Taxi"] = {
75421,
},
["Echo Isles: Unlearned Troll Battle Taxi"] = {
75422,
},
["Ossos de Bwonsamdi"] = {
75425,
},
["Aura dos Ossos de Bwonsamdi"] = {
75426,
},
["O Rachacrânios"] = {
75428,
75543,
},
["Aparecimento de Aura da Invisibilidade (QZS 2)"] = {
75433,
},
["Ver Invis de Sapo Sen'jin"] = {
75434,
},
["Claviforme"] = {
75436,
},
["Correntes da Desgraça"] = {
75437,
75441,
75464,
75539,
82189,
82192,
82196,
95301,
},
["Disparo Negro"] = {
75439,
140339,
192398,
1213305,
1213313,
},
["Descender"] = {
75443,
98851,
99097,
99442,
218107,
445591,
1289889,
1289891,
1289937,
1289938,
1289945,
1289946,
},
["Chute de Balonsamedi"] = {
75448,
},
["Esplate"] = {
75449,
209138,
},
["+16 Pontos de Honra"] = {
75450,
},
["Forçar Raio-corda"] = {
75451,
},
["Raio-corda 2"] = {
75452,
},
["Cosmético – Escudo de Força Arcana (Azul – grande)"] = {
75454,
},
["Item - Berloque de Corpo a Corpo 25 Câmara dos Aspectos"] = {
75455,
},
["Crepúsculo Perfurante"] = {
75456,
75458,
},
["Item - Berloque de Corpo a Corpo Heroico 25 Câmara dos Aspectos"] = {
75457,
},
["Ejetar Somente Visual!"] = {
75459,
},
["Evocar Escaravelho Adornado"] = {
75462,
},
["Toca do Besouro"] = {
75463,
},
["Item - Berloque de Atirador 25 Câmara dos Aspectos"] = {
75465,
},
["Aura de Temporizador de Tubarão"] = {
75467,
},
["Corrompido"] = {
75468,
79773,
79774,
145052,
191595,
232350,
232357,
232358,
232364,
287042,
307274,
307283,
309624,
312640,
315681,
315897,
316232,
472941,
1300808,
},
["Totem de Chama Ativado"] = {
75470,
},
["Totem de Chama Defendido"] = {
75471,
},
["Reverter Lançar Criador Montar em Tubarão"] = {
75472,
},
["Item - Berloque de Atirador Heroico 25 Câmara dos Aspectos"] = {
75474,
},
["Item - Berloque de Tanque 25 Câmara dos Aspectos"] = {
75475,
},
["Mortalha do Crepúsculo"] = {
75476,
75483,
251334,
1302590,
1302592,
},
["Agilidade Escamosa"] = {
75477,
75480,
},
["Evocar Carbonizador"] = {
75478,
},
["Crédito Pela Morte da Visão Espiritual"] = {
75479,
},
["Item - Berloque de Tanque Heroico 25 Câmara dos Aspectos"] = {
75481,
},
["Evocar Espírito do Clarividente Gadra"] = {
75482,
},
["Puro Gênio"] = {
75487,
},
["Raiva do Ogro"] = {
75488,
},
["Naja"] = {
75489,
},
["Olhos do Crepúsculo"] = {
75490,
75495,
},
["Visão Espiritual 2"] = {
75492,
},
["Renovação Crepuscular"] = {
75493,
75494,
},
["Visual da Lança de Gelo"] = {
75498,
},
["Temporizador de Isca de Tubarão"] = {
75499,
},
["Temporizador de Tubarão Expirado"] = {
75500,
},
["Evocar Tartaruga Isca de Tubarão"] = {
75501,
},
["Aviso de Mestre de Isca de Tubarão"] = {
75502,
},
["Tartaruga Ferida Enviar Ping"] = {
75503,
},
["Forçar Lançamento de Montar em Tubarão"] = {
75504,
},
["Cancelar Efeito de Tela"] = {
75505,
},
["Vínculo de Visão de Câmera"] = {
75508,
75512,
},
["Recomposição Crepuscular"] = {
75509,
},
["Fingir de Morto Permanente (Estado Afogado)"] = {
75511,
},
["Aparecimento de Aura da Invisibilidade (QZM)"] = {
75513,
},
["Ver Invisibilidade da Comemoração"] = {
75514,
},
["Evocar Câmera"] = {
75516,
97635,
97718,
98065,
98567,
102493,
102805,
},
["Explosão Ptah"] = {
75519,
},
["Corrupção Crepuscular"] = {
75520,
75566,
75569,
76188,
107852,
107864,
373065,
},
["Evocar Horror Poeirósseo"] = {
75521,
},
["Crédito Pela Morte da Naga Morta"] = {
75522,
},
["Destino da Naga Morta Atingido"] = {
75523,
},
["Expressão do Chefe"] = {
75524,
82943,
82947,
227515,
228996,
313353,
314393,
330998,
401691,
},
["Criar Cobertura de Filhote de Cinzescama"] = {
75525,
},
["Criar Filhote de Cinzescama"] = {
75526,
},
["Toque Assombrado"] = {
75527,
},
["Alma Torturada"] = {
75528,
200831,
250709,
},
["Foco Ágil"] = {
75529,
},
["Trama de Teias Grudenta"] = {
75530,
99219,
99223,
99230,
99231,
224457,
341750,
372030,
372160,
372680,
378232,
397123,
456212,
456213,
},
["Orgulho de Gnomeregan"] = {
75531,
},
["Orgulho dos Lançanegra"] = {
75532,
},
["Sagacidade Astuta"] = {
75533,
},
["Soltar Isca"] = {
75535,
76694,
},
["Eu sou um Pedaço de Carne"] = {
75537,
},
["Crédito Pela Morte da Cavalgada Abissal"] = {
75538,
},
["Seta de Chamas"] = {
75540,
77370,
144568,
144570,
162351,
162369,
219202,
246923,
262166,
289357,
376063,
377447,
383224,
383225,
428563,
456772,
},
["Areia Movediça"] = {
75546,
75547,
75548,
89396,
89648,
136521,
136851,
136860,
136861,
137572,
137698,
137699,
137700,
137756,
137757,
137759,
137760,
137761,
137762,
137763,
137764,
137765,
137800,
137801,
137802,
137803,
137804,
137805,
137806,
192040,
192041,
192042,
192043,
192046,
192047,
192053,
261906,
261909,
261914,
261915,
},
["Briga de bar!: Jogar Garrafa de Grogue - Aliança"] = {
75551,
},
["Briga de bar!: Jogar Garrafa de Grogue - Horda"] = {
75552,
},
["Ascendência das Chamas"] = {
75554,
75567,
},
["Impacto de Lava"] = {
75556,
173514,
173516,
173517,
173518,
173529,
173530,
176332,
176333,
176334,
176335,
176336,
176338,
176345,
176767,
176768,
178176,
178177,
178179,
178180,
280041,
394344,
394346,
394361,
445781,
452252,
454767,
454807,
454808,
454809,
1259086,
},
["Golpe Ascendente"] = {
75557,
335197,
335215,
335261,
335267,
342957,
},
["Briga de bar!: Lançar Coxa de Peru - Aliança"] = {
75558,
},
["Briga de bar!: Lançar Coxa de Peru - Horda"] = {
75559,
},
["Entregar Foguete Salva-vidas"] = {
75560,
75635,
},
["Bomba Antipirata"] = {
75561,
},
["Arremessar Orbe Aquoso"] = {
75564,
},
["Recuperando Carapaça"] = {
75570,
},
["Crédito de Armadilha de Serpente Enxameante"] = {
75574,
},
["Crédito de Armadilha de Serpente Enxameante (Final)"] = {
75575,
},
["Forçar Jogador a Pegar Fragmento de Concha"] = {
75576,
},
["Remover Ver Invis Direcionado 1"] = {
75578,
},
["Barcaça: Alerta de Saída da Área"] = {
75579,
},
["Desaparecimento do Balão de Ar"] = {
75581,
},
["Infligir Dor"] = {
75590,
76497,
},
["Ajuste de Contas Divino"] = {
75591,
75592,
},
["Quebrar Magnetita"] = {
75594,
},
["Entrega de Torcendo um Silitídeo"] = {
75595,
},
["Tapete Voador Gélido"] = {
75596,
75597,
},
["Canhões: Bala de Canhão d'Água"] = {
75598,
},
["Parede Carmesim"] = {
75599,
},
["Verificação de Facção do Resgate do Foguete"] = {
75600,
},
["Barragem Crepuscular"] = {
75601,
107286,
107287,
107439,
107501,
302299,
302300,
302301,
302303,
302305,
343147,
343152,
343153,
1281579,
},
["Eu sou uma Grande Corrente Gigante"] = {
75602,
},
["Golpe da Nêmesis"] = {
75603,
75604,
},
["See Tortolla Chain 01"] = {
75605,
},
["See Tortolla Chain 02"] = {
75606,
},
["Forçar Lançamento de Perda de Agarre"] = {
75607,
},
["Ajoelhado em Súplica"] = {
75608,
},
["Desmoronar da Ruína"] = {
75609,
},
["Evolução"] = {
75610,
75697,
136209,
139144,
174069,
174454,
174455,
174456,
174457,
315827,
315829,
454986,
454987,
},
["Explosão Crepuscular"] = {
75611,
77623,
77624,
78950,
84207,
},
["Dragão Celestial"] = {
75613,
},
["Corcel Celestial"] = {
75614,
},
["Cancel Chain 01 Invisibility"] = {
75615,
},
["Cancel Chain 02 Invisibility"] = {
75616,
},
["Postura Ômega"] = {
75622,
75623,
77106,
},
["Crescimento Energizante"] = {
75624,
89124,
},
["Evocar um Dominador do Crepúsculo"] = {
75625,
},
["Forçar Jogador a Evocar Dominador"] = {
75626,
},
["Capacete de Mergulho do Barcódromo"] = {
75627,
75651,
},
["Chocar"] = {
75629,
133700,
133702,
133752,
134336,
134812,
137534,
138905,
198242,
219535,
255506,
255513,
264233,
264239,
264240,
266178,
267244,
271815,
273713,
298112,
298117,
299400,
311252,
318351,
328067,
432656,
435006,
436408,
446769,
458898,
459554,
1215406,
1250203,
1250813,
1257110,
1289205,
1293059,
1293077,
1293079,
1296738,
1298363,
1298585,
1298586,
1299245,
1300624,
1300696,
1303022,
1303024,
1303029,
1303030,
1303033,
1303034,
1308863,
},
["Evocar uma Tartaruguinha"] = {
75630,
},
["Briga de bar!: Jogar Garrafa de Grogue - Rebu Latafuso & Zamek"] = {
75631,
},
["Aura de Grandes Bolhas de Água"] = {
75632,
144352,
},
["Aura de Intro da Fase 1"] = {
75633,
},
["Gatilho Periódico de Aura de Fase"] = {
75634,
1214215,
},
["Voo do Draco Esmeralda"] = {
75639,
},
["Evocar Corruptor"] = {
75640,
},
["Culinária Extrema"] = {
75643,
},
["Drenar Essência"] = {
75645,
104905,
104906,
108610,
173356,
174740,
176701,
176859,
183510,
184672,
186048,
199837,
205111,
205112,
240314,
256878,
266036,
288411,
310206,
314992,
314993,
314994,
314995,
320861,
325815,
325821,
325823,
325835,
327052,
327771,
327773,
339782,
339788,
339888,
346651,
346653,
346654,
351675,
351676,
382087,
444401,
444461,
448096,
448097,
448098,
1229485,
1229488,
1294356,
1294357,
1294358,
},
["Ride Submerge Bunny Seat 2"] = {
75647,
},
["Montar em Tigre de Balanço"] = {
75648,
},
["Essência de Dragão Etéreo"] = {
75649,
75650,
75653,
75654,
},
["O banheiro submerso: Evocar Campeão de Corrida Miglen - Aliança"] = {
75652,
},
["Evocar Espreitador do Vento Sombrio"] = {
75655,
},
["Gatilho de Vento Sombrio"] = {
75656,
},
["Vento Sombrio"] = {
75664,
75692,
75694,
449939,
449983,
449985,
450001,
450006,
450021,
450022,
450645,
461513,
462996,
},
["Consumir Energia Vital"] = {
75665,
75718,
75725,
75818,
79766,
79767,
79768,
80968,
},
["Segunda Entrada do Portal de Chamas"] = {
75667,
},
["Revés Aéreo"] = {
75668,
},
["Revés Aéreo (efeito)"] = {
75669,
},
["Ache meu tentáculo"] = {
75670,
},
["Reverso Lançar Criador Cavalgar Tentáculo"] = {
75671,
},
["Find My Submerge Bunny"] = {
75672,
},
["Find My Submerge Bunny 2"] = {
75673,
},
["Force Player Ride Submerge Bunny 2"] = {
75674,
},
["Gatilho de Vento Sombrio Gatilho da Velocidade de Corrida"] = {
75675,
},
["Leva 0: Intro"] = {
75679,
},
["Evocar Atacante Naga"] = {
75680,
},
["Enviar Ping para Guarda"] = {
75682,
262826,
262830,
},
["Maré Alta"] = {
75683,
157154,
193497,
201977,
201981,
264820,
264825,
268690,
268691,
270892,
287519,
288675,
371425,
409259,
428155,
},
["Puxão Empalador"] = {
75684,
75685,
75686,
79583,
82742,
82745,
92072,
121747,
121754,
},
["Visual de Vagem de Sementino"] = {
75687,
},
["Pé-de-cabra de Pirata"] = {
75689,
},
["Criar Lança-de-fogo"] = {
75691,
},
["Capote dos Lançanegra"] = {
75693,
},
["Tridente Giratório"] = {
75698,
76619,
},
["Esporos Nocivos"] = {
75702,
320179,
320180,
320182,
324118,
333136,
341993,
342022,
1215628,
1215630,
1215636,
},
["Leva 1"] = {
75703,
401014,
},
["Evocar Corruptor Sem-rosto"] = {
75704,
},
["Soco de Naga"] = {
75705,
75891,
},
["Raio Etéreo Periódico"] = {
75706,
},
["O banheiro submerso: Evocar Caxabu - Horda"] = {
75707,
},
["Ride Submerge Bunny Seat 3"] = {
75711,
},
["Evocar Ovo do Crepúsculo"] = {
75723,
},
["Sementes da Discórdia"] = {
75724,
},
["Evocar Erunak"] = {
75726,
77963,
},
["Temporizador – 005,0 Segundos"] = {
75727,
},
["Ataque de Justa Adiante"] = {
75728,
},
["Voando em um Guardião"] = {
75729,
88612,
},
["Mochila-foguete de Emergência"] = {
75730,
75991,
162896,
162897,
},
["Evolução Crepuscular"] = {
75732,
},
["Seta de Lava"] = {
75733,
76110,
76128,
76171,
81531,
81561,
87710,
98981,
147060,
188618,
206427,
371618,
383231,
388177,
396925,
397386,
406566,
419388,
422037,
426834,
427037,
427059,
458688,
1228176,
1255883,
1289194,
},
["Encontrar Naga"] = {
75734,
},
["Lançamento Reverso de Estouro de Lava"] = {
75735,
},
["Fuga de Emergência"] = {
75736,
},
["Evocar Balão de Resgate do Foguete"] = {
75737,
76107,
},
["Força o Jogador a Evocar Balão de Resgate do Foguete"] = {
75738,
},
["Fuga de Megs ou Kelsey"] = {
75742,
},
["Summon Naga Death Bunny"] = {
75743,
},
["Explosão Naga"] = {
75744,
},
["Explosão Subaquática Visual"] = {
75745,
},
["Paraquedas (Fixo)"] = {
75747,
},
["Forçar Jogador Bolha Veículo"] = {
75750,
},
["Soprar Bolha para Si - Intro"] = {
75751,
},
["Cancelar Aura da Mochila-foguete"] = {
75752,
},
["Mochila-foguete de Emergência Radikal"] = {
75753,
},
["Fuga de Emergência Radikal"] = {
75754,
},
["Temporizador de Apagão"] = {
75757,
},
["Acordar Morto"] = {
75759,
84356,
98387,
102931,
105280,
122344,
},
["[DND] Music"] = {
75760,
75765,
75767,
75782,
1328409,
1328410,
1328415,
1328416,
1328425,
},
["Impacto de Bolhas"] = {
75761,
79765,
114965,
114966,
126923,
220422,
227420,
227434,
256458,
267793,
267806,
304907,
304908,
389257,
389279,
},
["Botão de Pétala Sangrenta"] = {
75768,
},
["Estado de Broto de Pétala Sangrenta"] = {
75770,
},
["Arma Ardente"] = {
75772,
75773,
},
["Evocar Botão de Pétala Sangrenta"] = {
75774,
},
["Arremessar Engrenagens"] = {
75775,
279260,
},
["Feitiço de Teste para Alvo"] = {
75776,
75794,
},
["Intro Invis"] = {
75777,
},
["[DND] Marker"] = {
75779,
},
["[DND] See Quest Invisibility 1"] = {
75780,
},
["Remover Aura de Montaria"] = {
75781,
},
["Golpe Debilitador"] = {
75789,
},
["Crescimento Desenfreado"] = {
75790,
164290,
164294,
164295,
164296,
164302,
164306,
164375,
164554,
164556,
173116,
173132,
182762,
182763,
182764,
210827,
210835,
219248,
266103,
266105,
278515,
338434,
338455,
344783,
390127,
394032,
394033,
404521,
441483,
441487,
},
["Corpo Debilitado"] = {
75792,
},
["Evocar Broto de Pétala Sangrenta"] = {
75795,
},
["Voando em um Guardião [Combate]"] = {
75803,
},
["Ataque de Justa Adiante [Combate]"] = {
75804,
},
["Resolver Combate"] = {
75805,
},
["Visual de Quebrar Janela d'Água"] = {
75808,
},
["Escudo de Pesadelos"] = {
75809,
},
["Brian's 4.0 Taxi Start Spell"] = {
75812,
},
["Canhões: Bala de Canhão do Barcódromo"] = {
75819,
},
["Pesadelos Manifestos"] = {
75820,
293509,
293517,
293701,
303585,
303609,
303610,
303612,
},
["Pesadelo Manifesto"] = {
75821,
},
["Visual de Pesadelo Manifesto"] = {
75822,
},
["Comando Negro"] = {
75823,
222409,
327528,
355492,
},
["Impositores Prontos"] = {
75824,
},
["Criar Mantel de Escamas de Naga"] = {
75828,
},
["Criar Escama de Naga Impecável"] = {
75832,
},
["Iniciados Prontos"] = {
75834,
},
["Leva 2"] = {
75836,
401015,
},
["Armadura de Mercúrio"] = {
75842,
75854,
},
["Visual de Meleca Maleável"] = {
75845,
},
["Armadura de Mercúrio Superaquecida"] = {
75846,
76015,
},
["Nuvem de Cheiro de Anêmona"] = {
75850,
},
["Mestre de Emboscada Pirata"] = {
75856,
},
["Aliança Corrente do bem Ver Invis"] = {
75857,
},
["Emboscada Pirata"] = {
75858,
},
["Piratas bons de mira: Evocar Barcaça"] = {
75859,
},
["Barcaça"] = {
75860,
75912,
76003,
76025,
76203,
76204,
},
["Sombras Vinculantes"] = {
75861,
79466,
},
["Eliminar Sonhos/Pesadelos"] = {
75863,
},
["Zona Natural de Gavinhas"] = {
75864,
},
["Gatilho de Bola de Fogo"] = {
75865,
},
["Montar Gavinhas"] = {
75867,
},
["Extração de Químicos de Anêmona"] = {
75868,
},
["Vashj'ir Intro Estonteado"] = {
75869,
},
["Floresta Kelp'thar Invis Trocar 2-3"] = {
75870,
},
["Aura Luzidia"] = {
75885,
75886,
},
["Despertar Chamas"] = {
75888,
},
["Evocar Batedor Zin'jatar"] = {
75890,
},
["Evocar Taylor [P-5]"] = {
75892,
},
["Evocar Erunak [P-5]"] = {
75893,
},
["Evocar Soldado 1 [P-5]"] = {
75894,
},
["Evocar Soldado 2 [P-5]"] = {
75895,
},
["Evocar Soldado 3 [P-5]"] = {
75896,
},
["Evocar Soldado 4 [P-5]"] = {
75897,
},
["Evocar Soldado 5 [P-5]"] = {
75898,
},
["Evocar Soldado 6 [P-5]"] = {
75899,
},
["Aura de Fase de Entrar em Briga"] = {
75900,
},
["Aura da Fase 5 - Cortassal e Tumba de Honra"] = {
75901,
},
["Evocar Naga 00"] = {
75904,
},
["Forçar Criador a Evocar Naga"] = {
75905,
77878,
},
["XTzinho"] = {
75906,
},
["Cutilada em Arco"] = {
75907,
233018,
235916,
},
["Pula, pirata!: Eu sou um Bote (Cabeça)"] = {
75908,
},
["Pula, pirata!: Eu sou um Bote (Fôlego)"] = {
75909,
},
["Pula, pirata!: Bote Afunda"] = {
75910,
},
["Oblívio"] = {
75911,
297983,
360180,
362319,
364528,
364531,
368962,
368963,
368964,
370133,
370134,
401951,
401952,
405291,
405293,
406436,
407222,
410086,
410636,
417537,
1229325,
1229326,
1229327,
1230666,
1249077,
},
["Eu sou um Pedregulho Flamejante"] = {
75916,
},
["Taylor Etiquetar Naga"] = {
75917,
},
["Evocar Guardião de Peixe de Anêmona"] = {
75918,
},
["Guardião de Peixe de Anêmona"] = {
75919,
105305,
105329,
},
["Remover Intervenção Divina"] = {
75920,
},
["Taylor Enviar Ping para Mascotes"] = {
75921,
},
["Pedra Calcinante"] = {
75922,
},
["Desilusão"] = {
75924,
210738,
221536,
},
["Enfrentando Salvador"] = {
75925,
},
["Taylor Enviar Ping para Mascotes 01"] = {
75927,
},
["Gatilho de Chamas do Crepúsculo"] = {
75928,
86194,
},
["Ímpeto Aquático"] = {
75929,
},
["Base de Chamas do Crepúsculo"] = {
75933,
},
["Sedento por Sangue"] = {
75941,
},
["Ilusão Vodu"] = {
75942,
},
["Fogo e Chamas"] = {
75946,
194678,
194680,
196222,
},
["Foguete de Passeio X-53"] = {
75953,
75973,
},
["Disparo Emaranhante"] = {
75961,
},
["Cortassal Invis a Si Mesmo"] = {
75963,
},
["Monte Completo"] = {
75968,
75969,
},
["Floresta Kelp'thar Detecção de Invisibilidade de Missão Erunak"] = {
75974,
},
["Erunak Invis"] = {
75975,
},
["Pula, pirata!: Evocar Barcaça"] = {
75976,
},
["Resgate Aéreo"] = {
75978,
},
["Aguardando Resgate"] = {
75981,
},
["Remover Aura de Montaria com Resgate"] = {
75982,
},
["Cultivo do Éden"] = {
75988,
98142,
},
["Bolhado"] = {
75989,
133658,
},
["Balão de Resgate do Foguete Armado!"] = {
75990,
},
["Florescer"] = {
75994,
126605,
184879,
185019,
197721,
262590,
262785,
428398,
1246343,
1261079,
},
["[DND]Talk"] = {
75996,
},
["Esporos de Fungos"] = {
76001,
80564,
174704,
174706,
277536,
277547,
443808,
1271141,
1271145,
1271146,
1271147,
1271149,
},
["Metal Ardente"] = {
76002,
},
["Absorver Terra"] = {
76004,
76005,
},
["Jorro de Lava"] = {
76007,
88536,
93692,
94343,
},
["Explosão Abrasadora"] = {
76010,
87822,
99977,
102562,
110261,
110263,
},
["Linha Aérea"] = {
76011,
},
["Leva de Ovos"] = {
76012,
},
["Escudo Rochoso Serrilhado"] = {
76014,
},
["Raio de Erunak"] = {
76016,
},
["Estado Visual da Introdução de Ulthok"] = {
76017,
},
["Impacto do Visual da Introdução de Ulthok"] = {
76018,
},
["Bolhas de Tanque de Ar"] = {
76020,
},
["Impacto do Teto do Visual da Introdução de Ulthok"] = {
76021,
},
["Rochedos Serrilhados"] = {
76022,
},
["Transferir Fase 5-6"] = {
76024,
},
["Absorver Água"] = {
76029,
},
["Aplicar Substâncias Químicas de Anêmona"] = {
76033,
},
["Lâminas Infusas de Água"] = {
76036,
},
["Aura da Fase 6 - Cortassal e Tumba de Honra"] = {
76039,
},
["Respirador"] = {
76040,
},
["Evocar Cabeça-de-martelo Oceânico"] = {
76042,
},
["Talho de Espinho"] = {
76044,
},
["Fenda Negra"] = {
76047,
76066,
76085,
91371,
91375,
173756,
243999,
244003,
244005,
},
["[DND] Lil' XT"] = {
76069,
76071,
76079,
76092,
76096,
76098,
76099,
76114,
76116,
},
["Ciclone Liberto"] = {
76080,
76081,
},
["Fracasso no Evento Cúpula do Trovão"] = {
76082,
},
["Pare de Me Cutucar"] = {
76091,
},
["Ferimento de Queimadura"] = {
76093,
99399,
99401,
201080,
224602,
346278,
346279,
391189,
391191,
394904,
394906,
397113,
1222970,
},
["Absorver Relâmpago"] = {
76095,
},
["Evocar Forçar Lançamento de Tubarão"] = {
76106,
},
["Forçar Lançamento de Emboscada Pirata"] = {
76115,
},
["Cosmético – Congelamento Profundo de Gelo (visual + animação enraizamento e congelamento)"] = {
76117,
},
["Ímpeto Voraz"] = {
76118,
},
["Carregando um Urso"] = {
76119,
},
["Livrar-se de Urso"] = {
76120,
},
["Aura de Evocar Abdutor"] = {
76121,
77902,
},
["Evocar Abdutor"] = {
76122,
77990,
81526,
},
["Forçar Criador a Montar em Abdutor"] = {
76123,
},
["Encontrar Abdutor"] = {
76124,
},
["Lançamento Reverso de Montar"] = {
76125,
},
["Criador Evocar Resgate Erunak 02"] = {
76126,
},
["Evocar Resgate Erunak 02"] = {
76127,
},
["Detecção de Invisibilidade de Missão 1 - Beira Fundo"] = {
76129,
},
["Ver Prevenção de Invis"] = {
76130,
},
["Atualização de Barra de Feitiço da Copa Arbórea"] = {
76132,
97400,
},
["Suor Acidífero"] = {
76136,
76137,
},
["Repulsão de Gronn Cosmético"] = {
76138,
},
["Movido pelo Fogo"] = {
76139,
},
["Engolfado"] = {
76140,
84599,
},
["Retorno do Urso"] = {
76141,
},
["Movido pela Terra"] = {
76142,
},
["Pontos de Vida Baixos"] = {
76143,
89084,
},
["Restauração Terrena"] = {
76144,
},
["Movido pelo Vento"] = {
76145,
},
["Movido pela Água"] = {
76148,
},
["Borrifo Refrescante"] = {
76149,
},
["Iludir"] = {
76151,
168948,
242651,
242653,
},
["Transformar Taylor"] = {
76152,
},
["Pirogênicos"] = {
76158,
76159,
218637,
},
["Dispersão de Chamas"] = {
76160,
},
["Piratas bons de mira: Ejetar - Pular Carga Dest"] = {
76161,
},
["Primeira Entrada do Portal de Chamas"] = {
76162,
},
["Sombra de Obsidius"] = {
76164,
},
["Golpe Incandescente"] = {
76165,
76166,
},
["Inquieto"] = {
76167,
290019,
},
["Fivela de Cinto de Açoébano"] = {
76168,
76439,
},
["Abrir Jaula da Horda"] = {
76172,
},
["Obsídio Dobrado"] = {
76178,
},
["Braçadeiras de Obsídio Endurecido"] = {
76179,
},
["Manoplas de Obsídio Endurecido"] = {
76180,
},
["Cinto de Obsídio Endurecido"] = {
76181,
},
["Botas de Obsídio Endurecido"] = {
76182,
},
["Totens de Vol'jin"] = {
76183,
},
["Raios Alfa"] = {
76184,
76904,
76907,
76912,
76956,
91205,
},
["Pancada Rochosa"] = {
76185,
},
["99% de Redução de Dano"] = {
76187,
101386,
},
["Véu Crepuscular"] = {
76189,
76190,
1254722,
1254929,
},
["Gatilho Periódico do Impacto Crepuscular"] = {
76192,
},
["Evocar Naga Morta Pessoal"] = {
76193,
},
["Inferno Fulgurante"] = {
76195,
76217,
92153,
92154,
357179,
357181,
357182,
357183,
405665,
408097,
408201,
},
["Táxi – Vashj'ir – Densanévoa -> Maré Prateada"] = {
76197,
},
["Táxi – Vashj'ir – Maré Prateada -> Covil do Contrabandista"] = {
76198,
},
["Fúria do Lobo"] = {
76201,
97498,
97605,
},
["Esmagamento Sísmico"] = {
76202,
82264,
424888,
},
["Sopro de Draco Tecechamas Esmeralda"] = {
76205,
},
["Aura do Veículo de Jogador Contorcedor de Mentes"] = {
76206,
},
["Evocar Vingança Antiga Direita"] = {
76208,
},
["Evocar Vingança Antiga Esquerda"] = {
76209,
},
["Evocar Tecechamas Esmeralda"] = {
76212,
},
["Autoatordoamento – 6 segundos"] = {
76216,
},
["Garra Fantasmagórica"] = {
76218,
},
["Detecção de Invisibilidade Curta 1"] = {
76219,
},
["Canal de Barreira"] = {
76221,
},
["Visual do Controle Mental"] = {
76222,
},
["Muralha de Chamas"] = {
76223,
99243,
123965,
123966,
391614,
404083,
421944,
},
["Ver Invis (Normal)"] = {
76226,
},
["Invis (Normal)"] = {
76227,
},
["Invis (Especial)"] = {
76228,
},
["Ver Invis (Especial)"] = {
76229,
},
["Névoa Mental"] = {
76230,
76231,
76234,
181396,
181397,
245094,
245099,
246318,
315677,
},
["Raiva da Terra"] = {
76233,
95724,
},
["Aura do Criador de Fandral"] = {
76237,
},
["Enviar Ping para Ysera 1"] = {
76238,
},
["Enviar Ping para Ysera 2"] = {
76239,
},
["Enviar Ping para Ysera 0"] = {
76240,
},
["Destruindo Núcleo"] = {
76241,
},
["Script de Abominação Reanimada"] = {
76244,
},
["Abom de Área Restrita"] = {
76245,
},
["Bunsplosão"] = {
76248,
},
["Perícias com Armas"] = {
76249,
76290,
76292,
76294,
76296,
76297,
76298,
76299,
76300,
76301,
106902,
202783,
352372,
},
["Perícias com Armaduras"] = {
76250,
76268,
76271,
76272,
76273,
76275,
76276,
76277,
76279,
76282,
106904,
202782,
366522,
},
["Frio de Coroa de Gelo"] = {
76251,
76253,
76395,
77812,
77813,
},
["Línguas"] = {
76252,
79738,
79739,
79740,
79741,
79742,
79743,
79744,
79746,
79747,
79748,
79749,
131701,
143368,
143369,
262438,
262486,
273105,
274743,
292489,
292495,
312766,
312769,
362633,
362634,
443602,
443603,
1238201,
1238202,
},
["Visual de Alarme de Perímetro Naga (Chão)"] = {
76256,
},
["Omoplatas de Obsídio Endurecido"] = {
76258,
},
["Guarda-pernas de Obsídio Endurecido"] = {
76259,
},
["Elmo de Obsídio Endurecido"] = {
76260,
},
["Peitoral de Obsídio Endurecido"] = {
76261,
},
["Braçadeiras de Aço Rubro"] = {
76262,
},
["Manoplas de Aço Rubro"] = {
76263,
},
["Cinto de Aço Rubro"] = {
76264,
},
["Botas de Aço Rubro"] = {
76265,
},
["Omoplatas de Aço Rubro"] = {
76266,
},
["Guarda-pernas de Aço Rubro"] = {
76267,
},
["Elmo de Aço Rubro"] = {
76269,
},
["Peitoral de Aço Rubro"] = {
76270,
},
["Ameaça do Caixote de Suprimentos"] = {
76278,
},
["Braçadeiras Forjadas em Tempestade"] = {
76280,
},
["Manoplas Forjadas em Tempestade"] = {
76281,
},
["Cinto Forjado em Tempestade"] = {
76283,
},
["Canal de Boneco"] = {
76284,
},
["Botas Forjadas em Tempestade"] = {
76285,
},
["Omoplatas Forjadas em Tempestade"] = {
76286,
},
["Guarda-pernas Forjados em Tempestade"] = {
76287,
},
["Elmo Forjado em Tempestade"] = {
76288,
},
["Peitoral Forjado em Tempestade"] = {
76289,
},
["Escudo de Obsídio Endurecido"] = {
76291,
},
["Escudo Forjado em Tempestade"] = {
76293,
},
["Muralha de Pedra"] = {
76295,
},
["Evocar Sentinela Azsh'ir"] = {
76302,
},
["Proteção Crepuscular"] = {
76303,
},
["Forçar Lançamento de Evocar Sentinela Naga"] = {
76304,
},
["Fôlego de Adarrah"] = {
76305,
76306,
},
["Absorver Magia"] = {
76307,
76308,
},
["Boneco Totalmente Genérico"] = {
76309,
},
["Jogador Ver Adarrah"] = {
76310,
},
["Evocar Habitante das Terras do Fogo"] = {
76311,
},
["Esmaga-terra"] = {
76312,
},
["Jogador Evocar Adarrah"] = {
76313,
},
["Escudo Crepuscular Fulgurante"] = {
76314,
},
["Evocar Habitante da Muralha Celeste"] = {
76315,
},
["Evocar Habitante de Geodomo"] = {
76316,
},
["Jogador Ver Adarrah CAVERNA"] = {
76317,
},
["Ver Adarrah CAVERNA"] = {
76318,
},
["Capacete Especial"] = {
76321,
94186,
},
["Evocar Cofre do Malho de Cinzas"] = {
76322,
},
["Ver Samir"] = {
76326,
},
["Chama Corrompida"] = {
76332,
426733,
427429,
},
["Samir Salvo"] = {
76333,
},
["Culinária - Cosmético"] = {
76334,
},
["Corrupção Ardente"] = {
76335,
},
["Forçar Pulmoespiral"] = {
76337,
},
["Evocar Orbe do Sol"] = {
76338,
80352,
},
["Agonia Implacável"] = {
76339,
76341,
},
["Arcano Retorcido"] = {
76340,
79446,
},
["Evocar Mack"] = {
76342,
},
["Samir Enviar Ping para Mack"] = {
76343,
},
["Vazamento d'Água"] = {
76345,
76347,
},
["Mack Montar em Samir"] = {
76346,
},
["Samir Arrastar Corda do Mack"] = {
76348,
},
["Eu sou um Portal Branco"] = {
76349,
},
["Pulmoespiral"] = {
76350,
},
["Bênção do Sol"] = {
76352,
76355,
272785,
},
["Portal para o Oceano Abissal"] = {
76353,
},
["Infravermelho de sangue: Aura de Assinatura de Calor - Fera"] = {
76354,
},
["Infravermelho de sangue: Aura de Assinatura de Calor - Humanoide (120%)"] = {
76356,
},
["Visual de Chifre de Crânio de Carneiro"] = {
76357,
},
["Helios Burn"] = {
76359,
},
["Crescimento da Corrupção Instável"] = {
76362,
},
["Onda de Corrupção"] = {
76363,
270373,
270385,
270386,
270428,
273477,
273480,
275703,
395843,
395846,
395848,
395849,
},
["Evocar Carneiro de Crinassangue"] = {
76364,
},
["QID 13913 Complete"] = {
76365,
},
["Infravermelho de sangue: Aura de Assinatura de Calor - Fera (50%)"] = {
76367,
},
["Domínio do Feitor-chefe Crinassangue"] = {
76368,
},
["Seta de Chama Sombria"] = {
76369,
182172,
311622,
420575,
447966,
},
["Crepúsculo Distorcido"] = {
76370,
76373,
},
["Infravermelho de sangue: Aura de Assinatura de Calor - Humanoide (175%)"] = {
76371,
},
["Evocar Meteoro"] = {
76375,
87694,
87698,
87709,
87807,
},
["Ajudar Campeão"] = {
76376,
},
["Entranhas Transformar"] = {
76381,
},
["Isca de Orca"] = {
76382,
},
["Aura de Lava Fervente"] = {
76386,
},
["Silencie os canhões: Fogo Cosmético de Canhão das Raízes dos Mares do Sul"] = {
76387,
},
["Evocar Orca"] = {
76390,
},
["Talho Arcano"] = {
76392,
206641,
211428,
1231222,
1231224,
1235368,
1235408,
},
["Rumo à Lama"] = {
76393,
},
["Maldição dos Natizúlis"] = {
76394,
},
["Orca Enviar Ping para Isca"] = {
76396,
},
["Jogador Ver Fogueira APAGADA"] = {
76398,
},
["Carga Carmesim"] = {
76404,
},
["Primeira Saída do Portal de Chamas"] = {
76405,
},
["Onda de Choque Carmesim"] = {
76409,
},
["Moedor de Carne"] = {
76411,
76413,
175665,
175666,
176157,
176158,
198518,
198519,
220966,
220967,
269846,
269848,
453740,
453746,
},
["Gatilho de Moedor de Carne do Dizzy"] = {
76414,
},
["Trompa de Cenarius"] = {
76421,
},
["Ameaça Genérica"] = {
76422,
},
["Raiva dos Taunka"] = {
76423,
},
["Estouro de Estática"] = {
76429,
137162,
172672,
241216,
241229,
},
["Navalha do Degolador"] = {
76433,
},
["Estoque Forjado em Frio"] = {
76434,
},
["Adaga Gravada a Fogo"] = {
76435,
},
["Martelo de Força Vital"] = {
76436,
},
["Executor de Obsídio"] = {
76437,
},
["Chave-mestra de Obsídio"] = {
76438,
94574,
},
["Espigão de Escudo de Pírio"] = {
76440,
92436,
92437,
},
["Espigão de Escudo de Elemêntio"] = {
76441,
92432,
92433,
},
["Corrente de Arma de Pírio"] = {
76442,
93448,
},
["Cota de Elemêntio Temperado"] = {
76443,
},
["Cinturão de Elemêntio Temperado"] = {
76444,
},
["Necroplacas de Elemêntio"] = {
76445,
},
["Cinturão da Dor de Elemêntio"] = {
76446,
},
["Couraça Leve de Elemêntio"] = {
76447,
},
["Cinto Leve de Elemêntio"] = {
76448,
},
["Lâmina Enfeitiçada de Elemêntio"] = {
76449,
},
["Martelo de Elemêntio"] = {
76450,
},
["Foice de Elemêntio"] = {
76451,
},
["Racha-ossos de Elemêntio"] = {
76452,
},
["Estoque de Elemêntio"] = {
76453,
},
["Terraguarda de Elemêntio"] = {
76454,
},
["Escudo Tonante de Elemêntio"] = {
76455,
},
["Braçadeiras de Pírio Cruéis"] = {
76456,
},
["Manoplas de Pírio Cruéis"] = {
76457,
},
["Cinto de Pírio Cruel"] = {
76458,
},
["Botas de Pírio Cruéis"] = {
76459,
},
["Omoplatas de Pírio Cruéis"] = {
76461,
},
["Guarda-pernas de Pírio Cruéis"] = {
76462,
},
["Elmo de Pírio Cruel"] = {
76463,
},
["Peitoral de Pírio Cruel"] = {
76464,
},
["Braçadeiras de Pírio Ornadas Cruéis"] = {
76465,
},
["Manoplas de Pírio Ornadas Cruéis"] = {
76466,
},
["Cinto de Pírio Ornado Cruel"] = {
76467,
},
["Botas de Pírio Ornadas Cruéis"] = {
76468,
},
["Omoplatas de Pírio Ornadas Cruéis"] = {
76469,
},
["Guarda-pernas de Pírio Ornados Cruéis"] = {
76470,
},
["Elmo de Pírio Ornado Cruel"] = {
76471,
},
["Peitoral de Pírio Ornado Cruel"] = {
76472,
},
["Lança-gume de Obsídio"] = {
76474,
},
["Criar Presa"] = {
76477,
76482,
},
["Atiçador Muito Quente"] = {
76478,
},
["Gnomofone"] = {
76479,
80689,
},
["Jogador Ver Baú de Adarrah"] = {
76483,
},
["Grilhões"] = {
76484,
292910,
294160,
308228,
308229,
316081,
318024,
318192,
330877,
344207,
},
["Surra Selvagem"] = {
76487,
141293,
155290,
173374,
173375,
173376,
238246,
},
["Tesouro Falso"] = {
76488,
},
["Emboscada de Incinerador"] = {
76493,
},
["Evocar Saqueador Kerr"] = {
76496,
},
["Matar Senhor"] = {
76498,
76499,
},
["Ver Harrison"] = {
76501,
},
["Lâmina Furacórdia"] = {
76502,
},
["Jogador Ver Fogueira Acesa"] = {
76503,
},
["Jogar Barril"] = {
76505,
108793,
108810,
109488,
109489,
109490,
109567,
118273,
121966,
121967,
122541,
130269,
131406,
131851,
203574,
329083,
434376,
448442,
1235366,
1235367,
1237849,
1240344,
1240351,
},
["Punção de Garra"] = {
76507,
},
["Aura de Missão Cumprida"] = {
76513,
},
["Chamas Desnorteadoras"] = {
76514,
},
["Enviar Ping para Samir"] = {
76515,
},
["Fogo em Erupção"] = {
76517,
},
["Golpe Alfa"] = {
76523,
81212,
148910,
},
["Redemoinho Atroz"] = {
76524,
126907,
126912,
},
["Aguilhão de Gahz'rilla"] = {
76525,
},
["Summon Gahz'rilla Spike Bunny"] = {
76527,
},
["Repulsão do Aguilhão de Gahz'rilla"] = {
76528,
},
["Evocar Atrasador de Repulsão do Aguilhão de Gahz'rilla"] = {
76529,
},
["Selecionador de Alvo do Aguilhão de Gahz'rilla"] = {
76530,
},
["Ventos de Aviana"] = {
76531,
},
["Sopro de Sincelos"] = {
76533,
},
["Criar Lanche Marinho Encantado"] = {
76536,
},
["Jogador Ver Mack"] = {
76538,
},
["Correntes de Bombas"] = {
76541,
76542,
76543,
76544,
76545,
},
["Invis Consciente Mack"] = {
76548,
},
["Jogar Lanche Marinho"] = {
76550,
},
["Summon Gahz'rilla Spike Bunny Trigger"] = {
76553,
},
["Colocar Crânio de Draco"] = {
76559,
},
["Golpe Gravitacional"] = {
76561,
},
["Transformação de Espreitador Andavento"] = {
76562,
},
["Evocar Saqueador Azsh'ir"] = {
76563,
},
["Jogar Minério de Ferro"] = {
76565,
76566,
96420,
},
["Geleira de Gahz'rilla"] = {
76568,
},
["Evocar Ping de Reforços Naga"] = {
76569,
},
["Evocar Aura de Reforços Naga"] = {
76570,
},
["Arremesso Curto"] = {
76572,
},
["Sangue do Evoluído"] = {
76574,
76575,
},
["Limpar Minério Evocado"] = {
76576,
},
["Bênção de Azshara"] = {
76580,
},
["Entranhas de Caranguejo"] = {
76581,
},
["Tô nas Mina"] = {
76585,
76586,
},
["Evocar Mangual Voraz"] = {
76587,
},
["Esmagamento Sombrio"] = {
76590,
158694,
272283,
288694,
295214,
295215,
296142,
296155,
310780,
422414,
432675,
432743,
446419,
474511,
},
["Socar Terra"] = {
76593,
93767,
93768,
106807,
106808,
140245,
142640,
144776,
166977,
170905,
176615,
177605,
178623,
180461,
180464,
220395,
220396,
244986,
244987,
265966,
270527,
298531,
298534,
320028,
320408,
320409,
320530,
320531,
320544,
373637,
377583,
377584,
377586,
394777,
425974,
1215102,
1215103,
1234586,
},
["Portal: Hyjal"] = {
76597,
},
["Efeito de Portal: Hyjal"] = {
76598,
},
["Ativar Sinalizadores"] = {
76599,
},
["Desabilitar Sinalizadores"] = {
76600,
},
["Summon Spinning Trident Bunny"] = {
76602,
},
["Rasgo Caótico"] = {
76604,
76609,
199598,
426913,
},
["Bunny Ride Vehicle"] = {
76605,
},
["Desabilitar Raios do Sinalizador E"] = {
76606,
},
["Tambores do Deus Tartaruga"] = {
76607,
},
["Desabilitar Raios do Sinalizador D"] = {
76608,
},
["Maestria: Sincelo"] = {
76613,
321684,
},
["Exaustão de Calor"] = {
76617,
1281873,
1281874,
},
["Impacto Lazúli"] = {
76620,
403601,
403602,
},
["Evocar Corrupção Instável"] = {
76623,
},
["Raio-corda de Espetinho"] = {
76624,
},
["Evocar Corrupções Instáveis"] = {
76625,
},
["Conjurar Feição Retorcida"] = {
76626,
76673,
},
["Míssil de Gatilho de Conjurar Feição Retorcida"] = {
76627,
},
["Babar Lava"] = {
76628,
},
["Detect: Quest Invis Default"] = {
76629,
},
["Detect: Quest Invis Zone 1"] = {
76630,
80695,
81299,
83232,
89275,
91067,
92285,
},
["Apply Quest Invis Default"] = {
76631,
78285,
},
["Visual de Míssil Totalmente Congelado"] = {
76632,
},
["Apply Quest Invis Zone 1"] = {
76633,
78284,
80694,
80698,
83231,
89274,
90826,
92284,
},
["Dilatação"] = {
76634,
76636,
1296976,
},
["[PH] Teleport: Hyjal"] = {
76637,
},
["[PH] Teleport: Vashj'ir - Alliance"] = {
76638,
},
["[PH] Teleport: Vashj'ir - Horde"] = {
76639,
},
["[PH] Teleport: Vashj'ir - Alliance Port"] = {
76640,
},
["Jogador Ver Mack com o Rosto para Baixo"] = {
76641,
},
["Ferimento Grave de Mordida"] = {
76642,
},
["Dispensar Orbe da Ascensão"] = {
76643,
},
["Criar Medalhão da Lady La-La"] = {
76644,
},
["Evocar Balão de Ar Quente Pessoal"] = {
76645,
78347,
78352,
},
["Passear de Balão de Ar Quente"] = {
76646,
95247,
},
["Passeio de Balão Goblínico"] = {
76647,
},
["Balloon Kill Credit"] = {
76648,
},
["Passeio Personalizado de Aronus"] = {
76649,
},
["Vigia do Destino – Atualizar Auras de Zona"] = {
76652,
},
["Enviar Ping para Jared"] = {
76653,
},
["Evocar Jared Cantonegro"] = {
76654,
},
["Evocar Elementalista Ortell"] = {
76655,
},
["Maestria: Mestre das Feras"] = {
76657,
},
["Investida Cruel"] = {
76664,
154531,
154532,
154575,
454728,
454730,
454737,
},
["Ilustre Grão-mestre Ferreiro"] = {
76667,
},
["Maestria: Baluarte Divino"] = {
76671,
317907,
},
["Salto de Tobias"] = {
76678,
},
["Labareda Desarmadora"] = {
76679,
},
["Calor Fulgurante"] = {
76683,
78136,
99125,
99126,
99128,
99129,
99144,
99145,
100459,
100460,
401862,
402357,
402370,
402499,
402617,
406307,
406728,
407111,
457735,
458964,
1244188,
1244189,
},
["Queimadura do Caos"] = {
76684,
77128,
214907,
260191,
260337,
1266404,
1266413,
},
["Crepúsculo Energizador"] = {
76685,
76692,
76693,
},
["Enviar Ping para Cavalos da Montanha"] = {
76689,
},
["Forçar Lançamento Enviar Ping para Cavalos da Montanha"] = {
76690,
},
["Lançamento Reverso de Montar Isca"] = {
76695,
76744,
},
["Vincular Visão de Isca"] = {
76696,
},
["Temporizador de Evocar Mordisco"] = {
76697,
},
["Sentado"] = {
76701,
80612,
89279,
177436,
265579,
268930,
268934,
432644,
457550,
457551,
1214251,
1215874,
1286438,
},
["Evocar Mordisco"] = {
76707,
},
["Assombrado: Evocar Espírito de Tony Duas-presas"] = {
76708,
},
["Enviar Ping para Isca do Mordisco"] = {
76709,
},
["Mente Encadeada"] = {
76711,
451761,
},
["Enviar Ping para Mordisco"] = {
76712,
},
["Enviar Ping para Isca do Mordisco 01"] = {
76713,
},
["Impacto Traiçoeiro"] = {
76715,
},
["Salva Final"] = {
76718,
},
["Encharcado"] = {
76721,
82762,
171061,
215887,
240455,
241573,
241574,
283779,
296693,
298107,
299152,
387359,
1292875,
},
["Oferenda"] = {
76724,
259140,
259141,
389152,
394242,
1241512,
1241828,
1241829,
},
["Bait Bunny Explosion"] = {
76731,
},
["Fagulhas Encadeadas"] = {
76732,
},
["Abrindo Jaula da Horda"] = {
76734,
},
["Dente do Mordisco 00"] = {
76736,
},
["Dente do Mordisco 01"] = {
76738,
},
["Dente do Mordisco 02"] = {
76739,
},
["Ferimento Crítico de Batalha"] = {
76740,
},
["Evocar Caçadora Capturada"] = {
76742,
},
["Luz de Aviana"] = {
76743,
},
["Observar Mordisco"] = {
76745,
},
["Evocar o Rasganterror"] = {
76746,
},
["Ver Invis Teleportar Crédito pela Morte do Mordisco"] = {
76747,
},
["Pés Alados"] = {
76748,
},
["Evocar o Fagulhaço"] = {
76749,
},
["Boca Ensanguentada do Mordisco"] = {
76750,
},
["Oferendas: Escada de Corda A - Cobertura"] = {
76751,
},
["Oferendas: Escada de Corda A"] = {
76752,
},
["Aura de Clonar a Si"] = {
76753,
},
["Script de Efeito de Jogador Lançar Imagem Espelhada"] = {
76754,
79484,
84261,
},
["Oferendas: Escada de Corda B - Cobertura"] = {
76755,
},
["Oferendas: Escada de Corda B"] = {
76756,
},
["Assombrado: Corrente de Almas"] = {
76758,
},
["Chamando Blaithe"] = {
76759,
},
["Ver Dentes do Mordisco"] = {
76761,
},
["Abrindo Jaula da Caçadora Illiona"] = {
76762,
},
["Conduíte das Chamas"] = {
76766,
76768,
444843,
},
["Serra Medonha"] = {
76771,
76772,
},
["Azjentus Ping 000"] = {
76773,
},
["Azjentus BM Say 000"] = {
76774,
},
["Azjentus Ping 000 (Master)"] = {
76775,
},
["Pântano Nóxio"] = {
76776,
77218,
},
["Azjentus Ping 001"] = {
76777,
},
["Azjentus Ping 001 (Master)"] = {
76778,
},
["Arrebenta Rocha"] = {
76779,
76782,
},
["Canalizar Portal do Caos"] = {
76784,
},
["Visão Convincente"] = {
76787,
},
["Intensidade da Dama Guerreira"] = {
76788,
},
["Cobertura da Intensidade da Dama Guerreira"] = {
76789,
},
["Escudo de Bolhas"] = {
76790,
76793,
84507,
106563,
106720,
128708,
147333,
147340,
147450,
181372,
196031,
200884,
224717,
242533,
275865,
304217,
382125,
456721,
},
["Ovo da Luz de Aviana"] = {
76791,
},
["Pele Petrificada"] = {
76792,
},
["Prender Corrente"] = {
76795,
},
["Visão Convincente Parte 02"] = {
76796,
},
["Gêiser Concentrado"] = {
76797,
76798,
},
["Forçar Jogador a Montar em Isca de Jogador"] = {
76799,
},
["Montar em Isca de Jogador"] = {
76800,
},
["Chamado do Draco do Crepúsculo"] = {
76802,
},
["Maestria: Assassino Potente"] = {
76803,
319473,
},
["Maestria: Adaga de Bloqueio"] = {
76806,
},
["Maestria: Carrasco"] = {
76808,
},
["Entranhas de Verme"] = {
76814,
},
["Sopro Crepuscular"] = {
76817,
78143,
82876,
86819,
90083,
92627,
93544,
104230,
104373,
104374,
104375,
104376,
105858,
110212,
275995,
295681,
296480,
296481,
302363,
307020,
307297,
316588,
1237905,
},
["Forçar Jogador Evocar Mordisco II"] = {
76818,
},
["Evocar Mordisco II"] = {
76819,
},
["Mais preparativos: Butim da Vida Selvagem Cintila"] = {
76821,
},
["Encantamento Ígneo"] = {
76822,
251888,
251917,
253582,
253583,
253654,
253664,
},
["Encantamento de Gelo"] = {
76823,
225729,
},
["Emboscada por Tessália"] = {
76835,
},
["Enviar Ping para Isca de Jogador"] = {
76839,
},
["Enviar Ping para Mordisco II"] = {
76840,
},
["Mastigada Periódica do Mordisco"] = {
76842,
},
["Mastigada do Mordisco"] = {
76844,
},
["Atordoamento do Puxão Magnético"] = {
76848,
},
["Efeito de Centelhas"] = {
76850,
},
["Fagulhaço"] = {
76851,
76852,
},
["Ride Bait Bunny"] = {
76853,
},
["Forçar Jogador a Montar Mordisco II"] = {
76854,
},
["Maestria: Fúria Desagrilhoada"] = {
76856,
},
["Maestria: Bloqueio Crítico"] = {
76857,
},
["Disparar Lança-arpão"] = {
76859,
},
["Arremesso Magnético"] = {
76860,
76872,
78181,
156464,
156465,
156466,
},
["Enfraquecer Carne"] = {
76861,
},
["Aura de Transformação de Tessália"] = {
76863,
},
["Summon Harpoon Aura Bunny"] = {
76864,
},
["Semente do Caos"] = {
76865,
76870,
76874,
76888,
221317,
221326,
221336,
221337,
221382,
224268,
224269,
276297,
},
["Harpoon Aura Bunny Periodic"] = {
76866,
},
["Aura do Arpão"] = {
76867,
},
["Mantendo como Refém"] = {
76868,
239225,
},
["Cajado de Alma"] = {
76873,
},
["Canal de Dança Sombria"] = {
76877,
},
["Temporizador de Preparação de Mastigada do Mordisco"] = {
76878,
},
["Arpão para Mordisco"] = {
76882,
},
["Invis Passageiro"] = {
76884,
},
["O mago louco: Bola de Fogo - Cosmético"] = {
76885,
},
["O mago louco: Seta de Gelo - Cosmético"] = {
76886,
},
["Raio Congelante"] = {
76889,
77055,
78178,
78179,
148942,
},
["Estocada Serpentina"] = {
76892,
},
["Teleporte de Pedra-sangrenta"] = {
76896,
76897,
78923,
78924,
95274,
},
["Forçar Revés"] = {
76898,
},
["Golpe Ameaçador"] = {
76901,
144527,
},
["Prisão Antimagia"] = {
76903,
},
["Mordisco II Ejetar - Limpar Auras"] = {
76911,
},
["Evocar Sr. Pp"] = {
76919,
},
["Evocar Alice"] = {
76920,
},
["Dissolver Minério"] = {
76958,
},
["Tornado Selvagem"] = {
76963,
76992,
76993,
},
["Chamar Biguipapa"] = {
76966,
},
["Controlar Biguipapa"] = {
76967,
},
["Equipamentos de Catador"] = {
76973,
},
["Cosmético – Impacto de Vapor d'Água"] = {
76974,
},
["O mago louco: Transformação do Johnson \"Depenado\""] = {
76988,
},
["Explosão Sangrenta (ENORME)"] = {
76989,
137968,
},
["O mago louco: No Cajado de Alma"] = {
76990,
},
["Spear Bunny Transform"] = {
76991,
},
["Deixa para Morte"] = {
76994,
},
["Rasgo Sônico Periódico"] = {
76995,
},
["Mordisco Cancelar Periódico"] = {
76996,
},
["Desaparecimento de Alice"] = {
76997,
},
["Forçar Deixa para Morte"] = {
76998,
},
["Rasgo Sônico"] = {
76999,
77850,
},
["Aura de Término do Mordisco"] = {
77000,
},
["Devorar Almas"] = {
77001,
78312,
212821,
253504,
},
["Deixa para Liberação"] = {
77002,
},
["Forçar Deixa para Liberação"] = {
77003,
},
["Crédito pela Morte do Mordisco II"] = {
77004,
},
["Carcaça do Mordisco Ver Invis"] = {
77005,
},
["Sussurrar para Biguipapa"] = {
77006,
77008,
},
["Enviar Ping de Ativação de Dispositivo Élfico"] = {
77007,
},
["Battlemaiden Controller Bunny Ping"] = {
77009,
},
["Visões da Dama Guerreira Naz'jar"] = {
77010,
},
["O mago louco: Ressurreição"] = {
77011,
},
["Aura do Duende Elemental, Fogo"] = {
77012,
},
["Ver Invis de Missão 6, Magia"] = {
77013,
},
["Alma do Mago Louco Tirth"] = {
77014,
96000,
},
["Raspador de Incendicita"] = {
77020,
},
["Reinado do Caos"] = {
77023,
77024,
77026,
77030,
77053,
77059,
77060,
77061,
77213,
1237721,
1240126,
},
["Habilidade da Dama Guerreira Definida 1"] = {
77035,
},
["Habilidade da Dama Guerreira Definida 2"] = {
77036,
},
["Habilidade da Dama Guerreira Definida 3"] = {
77037,
},
["Habilidade da Dama Guerreira Definida 1,5"] = {
77038,
78099,
},
["Mestre de Habilidade da Dama Guerreira Definida"] = {
77039,
},
["Ver Esqueleto do Harrisson"] = {
77040,
},
["Evocar Marion Alaverme"] = {
77041,
},
["Forma do Corvo da Tempestade"] = {
77042,
},
["Forçar Evocação de Marion"] = {
77043,
},
["Aura de Gatilho de Veículo de Caixa"] = {
77044,
},
["Feitiço de Gatilho de Veículo de Caixa"] = {
77049,
},
["Desaparecimento de Passageiros"] = {
77050,
211704,
},
["Evocar Caixa"] = {
77052,
},
["Ver Tessália no Santuário"] = {
77063,
},
["Raio da Torre"] = {
77064,
},
["Passagem Subterrânea"] = {
77070,
},
["Mudança de Fase do Bosque de Thal'darah"] = {
77078,
},
["Chamar Azulaço"] = {
77079,
77301,
},
["Estale o Chicote!"] = {
77080,
},
["Passagem Subterrânea (Pequena)"] = {
77081,
},
["Estase Dolorosa"] = {
77085,
},
["Fogo de Morteiro"] = {
77091,
},
["Evocar Obstrutor Devoto da Sombra N"] = {
77092,
},
["Fogo de Morteiro 2"] = {
77101,
},
["Evocar Obstrutor Devoto da Sombra NW"] = {
77115,
},
["Evocar Obstrutor Devoto da Sombra SW"] = {
77116,
},
["Acúmulo de Crescimento da Postura Ômega"] = {
77117,
},
["Evocar Obstrutor Devoto da Sombra SE"] = {
77118,
},
["Efeito de Crescimento da Postura Ômega"] = {
77119,
},
["Evocar Obstrutor Devoto da Sombra NE"] = {
77120,
},
["Gatilho da Aranha da Postura Ômega"] = {
77121,
},
["Visual de Área da Aranha da Postura Ômega"] = {
77126,
},
["Efeito da Aranha da Postura Ômega"] = {
77127,
},
["Interromper Ritual"] = {
77129,
87026,
87142,
181690,
},
["Purificar o Espírito"] = {
77130,
173153,
210263,
210266,
262350,
267598,
},
["Ver Profeta de Porcelana"] = {
77132,
},
["Visual do Espreitador da Postura Ômega"] = {
77137,
},
["Evocar Cadáver de Loramus"] = {
77159,
},
["Setas Nímbus"] = {
77160,
295811,
},
["Aura de Transformar Pirata Imortal"] = {
77192,
},
["Aura de Transformar Oficial Morto-vivo"] = {
77193,
},
["Aura de Transformar Harrison"] = {
77195,
},
["Ver Profeta de Peltre"] = {
77207,
},
["Aura do Ritual de Loramus"] = {
77211,
},
["Raio Ocular do Ritual de Loramus"] = {
77214,
},
["Maestria: Suplícios Potentes"] = {
77215,
},
["Noxious Mire"] = {
77217,
},
["Maestria: Mestre Demonologista"] = {
77219,
},
["Maestria: Energias Caóticas"] = {
77220,
},
["Maestria: Elementos Melhorados"] = {
77223,
},
["Blindagem"] = {
77224,
154907,
250999,
297166,
342849,
},
["Maestria: Cura Profunda"] = {
77226,
},
["Cosmético – Nuvem Tempestuosa de Raio 2"] = {
77227,
},
["Câmera"] = {
77229,
},
["Arrancar Armadura"] = {
77231,
},
["Onda de Rocha"] = {
77234,
167054,
},
["Combatente Galath: Canalização de Raios & Nuvem Tempestuosa de Raio 2"] = {
77236,
},
["Armadura Voadora"] = {
77237,
},
["Punhos Carregados"] = {
77238,
156759,
156764,
326562,
338638,
338966,
454191,
},
["Inferno Furioso"] = {
77241,
77262,
391479,
391544,
391550,
391551,
391552,
391555,
392119,
394415,
394416,
397713,
397718,
405659,
417634,
419330,
419343,
419352,
420866,
420867,
422548,
426994,
426995,
426996,
429557,
429560,
429568,
},
["Missão Cumprida - O altar das tempestades"] = {
77250,
},
["Erupção de Lava"] = {
77273,
97317,
175857,
175878,
175882,
175883,
175886,
396178,
396179,
396180,
406581,
},
["Pés Quentes"] = {
77276,
77277,
393004,
},
["Irradiação"] = {
77278,
77279,
77280,
},
["Conclusão de Missão do Quebrador de Peltre"] = {
77281,
},
["Ver Harrison Final"] = {
77282,
},
["Crédito Pela Morte da Visão da Dama Guerreira 1"] = {
77283,
},
["Crédito Pela Morte da Visão da Dama Guerreira 2"] = {
77284,
},
["Crédito Pela Morte da Visão da Dama Guerreira 3"] = {
77285,
},
["Aura de Campo de Manto das Sombras"] = {
77286,
},
["Devolver Jogador ao Primeiro Ponto de Visão"] = {
77287,
},
["Manto das Sombras Desativado"] = {
77288,
},
["Transform Bunny Ping - On First Vision"] = {
77289,
},
["Transform Bunny Ping - On Second Vision"] = {
77290,
},
["Transform Bunny Ping - On Third Vision"] = {
77291,
},
["Lâmina da Dama Guerreira Naz'jar"] = {
77292,
},
["Forçar Lançamento de Evocar Dama Guerreira, Visão 1"] = {
77293,
},
["Evocar Filhote de Sethria"] = {
77294,
},
["Kit de Decalque Rudimentar"] = {
77295,
},
["Criar Decalque Desalinhado"] = {
77296,
},
["Criar Decalque Rasgado"] = {
77297,
},
["Criar Decalque Borrado"] = {
77298,
},
["Criar Decalque Manchado"] = {
77299,
},
["Fuzileiro Atire em Mim"] = {
77300,
},
["Prisão dos Altaneiros"] = {
77303,
77304,
77305,
77306,
77307,
},
["Evocar Ovo de Aviana"] = {
77308,
},
["Evocar Tessália para Ovo"] = {
77309,
},
["Partes de Tartaruga 00"] = {
77310,
},
["Aura de Totem de Constrição"] = {
77311,
},
["Evocar Draconiano"] = {
77312,
},
["Reabastecer Munição"] = {
77313,
},
["Queimar Totem de Constrição"] = {
77314,
},
["Evocar Druidas para Resgatar Ovo"] = {
77319,
},
["Evocar Raia Explosiva Adestrada da Aliança"] = {
77322,
},
["Evocar Resgate de Thunk"] = {
77324,
},
["Forçar Lançamento de Ataque às Ruínas da Aliança"] = {
77325,
},
["Evocar Resgate de Rendel"] = {
77326,
},
["Marca do Casco Fendido"] = {
77327,
},
["Abandonar Caixa"] = {
77329,
},
["Explosivos Improvisados"] = {
77330,
127408,
264955,
264970,
468988,
},
["Choque-O-Mático do Hexasfrega"] = {
77332,
},
["Prisão de Bolhas"] = {
77335,
77336,
77339,
},
["Efeito de Evocar Prisão de Bolhas"] = {
77337,
},
["Gatilho de Evocar Prisão de Bolhas"] = {
77338,
},
["Passagem de Bombardeio Concluída, Lateral Próxima"] = {
77340,
},
["Morte Instantânea de Prisão de Bolhas"] = {
77341,
},
["Passagem de Bombardeio Concluída, Lateral Afastada"] = {
77342,
},
["Forçar Lançamento de Passagem de Bombardeio Concluída, Lateral Próxima"] = {
77343,
},
["Forçar Lançamento de Passagem de Bombardeio Concluída, Lateral Afastada"] = {
77344,
},
["Chamado da Tempestade"] = {
77345,
190863,
190865,
190881,
193755,
208621,
253815,
266977,
266978,
278582,
285259,
376046,
392382,
393079,
393083,
393087,
471706,
},
["Rojão Sinalizador"] = {
77346,
},
["Bomba Aquática"] = {
77347,
77349,
77350,
77351,
145206,
145208,
},
["Estado de Escuridão"] = {
77348,
77458,
},
["Evocar Peitarra"] = {
77352,
},
["Transformação de Dragão"] = {
77355,
77358,
94005,
109232,
307024,
405237,
},
["Mudança de Fase 4: Ruínas de Vashj'ir"] = {
77359,
},
["Pego no ato!"] = {
77360,
},
["Aura de Gatilho de Sentinela do Portal"] = {
77361,
},
["Suprimento de Ar"] = {
77362,
},
["Aura de Validação de Sentinela do Portal"] = {
77363,
},
["Examinando"] = {
77364,
187307,
188183,
203396,
210122,
211629,
214263,
215521,
215523,
215525,
215527,
215528,
220937,
228020,
228933,
228936,
250855,
250856,
250857,
301196,
310825,
315877,
326164,
331103,
339962,
339985,
344050,
359092,
359453,
359463,
359623,
360397,
360398,
360399,
360400,
362434,
363545,
366136,
368022,
372812,
381332,
386796,
408850,
456829,
456848,
456852,
1229750,
1229753,
1233145,
1233358,
1233359,
1233486,
1235083,
1235089,
1235092,
1235094,
1276908,
1276931,
1285657,
1287656,
1287765,
1287863,
1288527,
1289381,
1309816,
1309849,
},
["Dê-me abrigo! Crédito pela Morte"] = {
77365,
},
["Bênção do Falaondas"] = {
77367,
77368,
381946,
},
["Transformação de Battok"] = {
77369,
},
["Determinação do Caçador de Demônios"] = {
77371,
},
["Força da Mão Demoníaca de Loramus"] = {
77372,
},
["Vidência"] = {
77375,
86382,
292082,
300172,
300335,
1223482,
1248122,
},
["Erunak Visão Teleporte"] = {
77376,
},
["Erunak Visão Retorno do Teleporte"] = {
77377,
},
["Aura de Visão de Erunak 01"] = {
77378,
},
["Faca de Pedra"] = {
77380,
},
["Transferir Alma"] = {
77382,
},
["Proteja a perfuratriz: Visual de Perfuratriz de Petróleo/Mestre de Aura de Som"] = {
77383,
},
["Perfuratriz de Petróleo Próxima"] = {
77384,
},
["Proteja a perfuratriz: Evocar Espancador Galath"] = {
77385,
},
["Proteja a perfuratriz: Evocar Combatente Galath"] = {
77386,
},
["Proteja a perfuratriz: Evocar Cavalgante Galath"] = {
77387,
},
["Demônio Loramus Atordoar"] = {
77388,
},
["Lançamento de Pedra"] = {
77389,
163085,
185980,
202772,
202773,
},
["Instale uma Perfuratriz de Petróleo"] = {
77390,
},
["Tempo Restante para Bombear"] = {
77391,
},
["Ovo Reluzente"] = {
77392,
},
["Lançador Pessoal Super Seguro"] = {
77393,
},
["Prece a Aviana"] = {
77394,
},
["Assinatura de Calor"] = {
77395,
},
["Crédito por Resgatar Soldado Ferido"] = {
77398,
},
["Proteja a perfuratriz: Grande Fonte"] = {
77401,
},
["Ver Ovo de Aviana no Santuário"] = {
77402,
},
["Ver Aviana no Santuário"] = {
77403,
},
["Paraquedas AUT Gnômico"] = {
77404,
77436,
},
["Morte de Loramus"] = {
77406,
},
["Quest Credit: Leave No Man Behind"] = {
77408,
},
["Não Deixe Ninguém para Trás"] = {
77412,
199037,
199038,
},
["Cavar Areia"] = {
77414,
},
["Lançar Poeira"] = {
77415,
80382,
},
["Plantando Feixe de Dinamite"] = {
77416,
},
["Coletando Granito Carbonizado"] = {
77420,
},
["Ver Pollard P2"] = {
77421,
},
["Ver Pollard Q2"] = {
77423,
},
["Prepare-se para o lançamento!"] = {
77424,
},
["Evocar Lacaio Incandescente"] = {
77426,
},
["Evocar Erunak na Desanévoa"] = {
77429,
},
["Evocar Moana na Densanévoa"] = {
77430,
},
["Forçar Lançamento Infiltra-tron"] = {
77431,
},
["Evocar Rendel na Densanévoa"] = {
77432,
},
["Cumprimento da Espeleologia"] = {
77433,
},
["Chamado dos ventos: Raio de Whrrrl"] = {
77435,
},
["Protocolo de Destruição"] = {
77437,
},
["Rendel Forçar Jogador a Evocar Totem"] = {
77439,
},
["Evocar Totem"] = {
77440,
118293,
118294,
118295,
118296,
374057,
375065,
},
["Cortar Ver Invis"] = {
77444,
103108,
147215,
},
["Ver Gruta Densanévoa Q3"] = {
77445,
},
["jogador Lançar Ver Invis Q3 - ALIANÇA"] = {
77446,
},
["Evocar Pollard na Densanévoa"] = {
77447,
},
["Jogador Lançar Pollard Evocar"] = {
77448,
},
["Estouro de Lava Sobrecarregado"] = {
77451,
285466,
290424,
290427,
},
["Mácula de Sargeras"] = {
77452,
77469,
},
["Evocar Trapaceiro Ilusório"] = {
77453,
},
["Rockpool Rope Beam Tigger"] = {
77454,
},
["Rockpool Rope Beam R"] = {
77455,
},
["Cordas de Poçapétrea"] = {
77456,
},
["Luzes Ofuscantes"] = {
77457,
196810,
},
["Estado de Míssil"] = {
77463,
},
["Maculado"] = {
77468,
201988,
267944,
274148,
291579,
296544,
311260,
312497,
312499,
312500,
},
["Estouro do Caos"] = {
77475,
153320,
170111,
186128,
186129,
186130,
186914,
206965,
214425,
214426,
214486,
280056,
294638,
294639,
294640,
315919,
317695,
318525,
318532,
1227052,
1233814,
1239828,
1239829,
1245798,
1252952,
1252953,
1269172,
1269173,
1269183,
1270066,
},
["Evocar Caixote da Maré Sangrenta"] = {
77476,
},
["Evocar Girino Poçapétrea"] = {
77480,
},
["Evocar Murloc Poçapétrea"] = {
77481,
},
["Maestria: Eco de Luz"] = {
77485,
},
["Maestria: Loucura"] = {
77486,
},
["Eco de Luz"] = {
77489,
1242991,
1243021,
1243022,
1245974,
1252844,
1252850,
1252851,
1252854,
1252855,
1252899,
1252907,
1256319,
1256320,
},
["Aura Ardente de Nordu"] = {
77490,
},
["Maestria: Garras de Navalha"] = {
77493,
},
["Maestria: Harmonia"] = {
77495,
},
["Sopro de Al'Akir"] = {
77496,
77497,
77498,
},
["Aura de Anim de Morte do Mordisco"] = {
77499,
},
["Aura de Ameaça de Grundig"] = {
77506,
77507,
},
["Adicionar Ovos"] = {
77509,
},
["Adicionar Ancas de Carneiro"] = {
77510,
},
["Adicionar Queijo"] = {
77511,
},
["O CHIADO"] = {
77512,
},
["Maestria: Escudo de Sangue"] = {
77513,
},
["Maestria: Coração Congelado"] = {
77514,
},
["Maestria: Terroraço"] = {
77515,
1250728,
},
["Toxina Temerária"] = {
77517,
451379,
},
["Ver Hamuul no Santuário de Malorne"] = {
77519,
},
["Ver Hamuul no Bosque de Aessina"] = {
77520,
},
["Forçar Reação: Respeitado pelos Temível Totem"] = {
77521,
},
["Visual do Caixote da Maré Sangrenta"] = {
77523,
},
["Transformar: Leão (Guerreiro)"] = {
77524,
},
["Transformar: Mestre"] = {
77525,
},
["Jogar Caixote de Armas da Aliança"] = {
77526,
},
["Fervor Renovado!"] = {
77527,
77528,
},
["Temível Totem em Chamas"] = {
77529,
},
["Largar Baú de General da Horda"] = {
77530,
},
["Caixa-de-céu da Aldeia Apareje"] = {
77532,
},
["Escudo de Sangue"] = {
77535,
179364,
218281,
259620,
262190,
262211,
263217,
265139,
266230,
276540,
277999,
292345,
},
["False Idols: Idol to Bunny"] = {
77542,
},
["O futuro da Poçapétrea: Lançar Missão"] = {
77549,
},
["Aura do Mar Proibido"] = {
77551,
},
["Evocar Trovão Encadeado"] = {
77553,
},
["Raio do Canal de Nespirah"] = {
77554,
},
["Flamejante"] = {
77559,
},
["Caixote Abandonado da Maré Sangrenta Crédito pela Morte"] = {
77563,
},
["Forçar Lançamento de Evocar Dama Guerreira, Visão 2"] = {
77566,
},
["Marca dos Magram"] = {
77567,
},
["Liberar Aberrações"] = {
77569,
92703,
92704,
},
["Ritual de Sangue"] = {
77573,
158078,
159722,
164870,
202013,
215070,
215073,
215075,
215079,
215083,
215119,
248300,
253221,
254014,
254956,
261922,
265031,
268264,
268265,
274466,
277813,
277814,
279011,
279012,
279886,
},
["Evocar Veículo Flutuante"] = {
77574,
},
["Sopro Pétreo"] = {
77576,
93559,
96127,
96134,
156844,
156845,
156852,
163816,
173180,
173181,
174615,
174617,
254843,
270408,
330453,
346866,
374192,
393266,
408622,
413993,
413996,
414001,
414007,
414009,
},
["Evocar Aessina"] = {
77577,
},
["Salvem a sentinela: Anim & Invis da Sentinela de Feralas Capturada"] = {
77578,
},
["Os bravos e destemidos: Anim & Invis do Valente de Vento Livre Capturado"] = {
77579,
},
["Ritual do Amuleto"] = {
77581,
},
["Salvem a sentinela: Sentinela de Feralas Capturada ao Interagir"] = {
77583,
},
["Os bravos e destemidos: Valente de Vento Livre Capturado ao Interagir"] = {
77584,
},
["Sobrecarga da Bomba"] = {
77585,
},
["Explosão de Óleo"] = {
77586,
77587,
77588,
},
["Devolver Jogador ao Segundo Ponto de Visão"] = {
77590,
},
["Visual da Infusão do Caos"] = {
77591,
77592,
},
["Revitalizado!"] = {
77593,
},
["Forçar Jogador a Evocar Aessina"] = {
77594,
},
["Force Player to Summon Float Bunny"] = {
77595,
},
["Lágrimas de Cenarius"] = {
77597,
},
["Remover a fase em chamas de Hyjal"] = {
77598,
},
["Validar Táxi para o Mirante de Thal'darah"] = {
77599,
},
["Táxi para o Mirante de Thal'darah"] = {
77600,
},
["Visgo Debilitante"] = {
77602,
77615,
77948,
92910,
365155,
365165,
},
["Desarraigar Mini Açoitadeiras"] = {
77603,
77604,
},
["Simulacro Negro"] = {
77606,
77608,
77616,
94984,
},
["Portal do Caos"] = {
77607,
150781,
151842,
159571,
159781,
170485,
171920,
249973,
250012,
261614,
261615,
275025,
275246,
275284,
288635,
304301,
306074,
307510,
315269,
319029,
453701,
453755,
463496,
1231750,
1231751,
1233501,
1233509,
1234436,
1245062,
1245386,
1245845,
1245855,
1245873,
1245877,
1245882,
1245913,
1247533,
1254430,
1256846,
1265605,
1265609,
1265626,
1265628,
1267212,
1267229,
1267230,
1267274,
1269238,
1277953,
1281409,
1283270,
1283275,
1283328,
1283329,
1293389,
1293390,
},
["Estrondo Ressonante"] = {
77611,
77709,
78168,
},
["Modulação"] = {
77612,
},
["Desejo Ardente"] = {
77617,
77625,
},
["Evocar Caranguejo Buscafundo"] = {
77621,
},
["Seta de Supressão"] = {
77626,
},
["Evocar Lacaio de Fogo"] = {
77627,
},
["Resgatar Jovem Druida"] = {
77628,
},
["Largar Jovem Druida"] = {
77629,
},
["Comandante de Hipogrifos de Thal'darah"] = {
77630,
},
["Apito de Hipogrifo de Thal'darah"] = {
77631,
},
["Evocar Duarn"] = {
77632,
},
["Crédito pelo Senhor das Profundezas Zin'jatar"] = {
77633,
},
["Crédito de Feitor Idra'kess"] = {
77634,
},
["Crédito de Lady Sira'kess"] = {
77635,
},
["Bomba Nuclear"] = {
77636,
78187,
84321,
103119,
133259,
325468,
},
["Fumaça Nuclear"] = {
77637,
},
["Evocar Hipogrifo de Thal'darah"] = {
77638,
},
["Enviar Ping de Execução de Kvaldir"] = {
77641,
},
["Estandarte do Martelo do Crepúsculo"] = {
77642,
},
["Ping Bunny"] = {
77644,
122816,
407668,
429526,
},
["Sangrevil"] = {
77645,
80174,
431146,
},
["Vilinfuso"] = {
77647,
84325,
206980,
217905,
217908,
217912,
},
["Cavalgando Hipogrifo de Thal'darah"] = {
77648,
},
["Canalização Trança Verde (Duarn)"] = {
77651,
},
["Execução"] = {
77654,
83519,
85584,
85685,
85944,
98594,
98959,
98960,
150826,
150833,
150834,
202361,
202364,
205233,
371072,
371652,
1283606,
},
["Ejetar Bomba"] = {
77660,
},
["Terceira Entrada do Portal de Chamas"] = {
77662,
},
["Lançar Corda"] = {
77664,
398591,
},
["Mudança de Fase 5: Ruínas de Vashj'ir"] = {
77665,
},
["Redemoinho Ígneo"] = {
77666,
77670,
361451,
362178,
397207,
397208,
397714,
397715,
397716,
397717,
421469,
421470,
427343,
427344,
427348,
428999,
431777,
432746,
432748,
432750,
443931,
443935,
443936,
443937,
},
["Pedra da Respiração"] = {
77671,
},
["Pulso Sonar"] = {
77672,
77675,
92526,
92530,
147976,
147979,
},
["Evocação de Pulso Sonar"] = {
77673,
},
["Gatilho do Periódico de Pulso Sonar"] = {
77674,
},
["Pronto Arremessado com Zagaia"] = {
77677,
},
["Aprisionar a Si"] = {
77678,
},
["Impacto Chamuscante"] = {
77679,
294292,
294548,
294550,
355736,
355737,
355738,
371786,
381292,
383347,
388371,
412560,
419248,
},
["Evocar Soldado Aprisionado 000"] = {
77680,
},
["Forçar Jogador a Evocar Soldado Aprisionado 000"] = {
77681,
},
["Arremessar Rede"] = {
77682,
138436,
},
["Saquear Caranguejo Buscafundo"] = {
77684,
},
["Forçar Jogador a Evocar Soldado Aprisionado 001"] = {
77685,
},
["Evocar Soldado Aprisionado 001"] = {
77686,
},
["Forçar Jogador a Evocar Soldado Aprisionado 002"] = {
77687,
},
["Evocar Soldado Aprisionado 002"] = {
77688,
},
["Golfada de Lava"] = {
77689,
77690,
77839,
99335,
99336,
99868,
153494,
153498,
153513,
175259,
213778,
},
["Dummy Spacer Aura - 0.5 Second"] = {
77691,
},
["Forçar Jogador a Evocar Soldado Aprisionado 003"] = {
77696,
},
["Evocar Soldado Aprisionado 003"] = {
77697,
},
["Estouro de Magma"] = {
77703,
152598,
382563,
382564,
390974,
392125,
392126,
403578,
403579,
403583,
1228152,
1254719,
},
["Evocar Soldado Aprisionado 004"] = {
77704,
},
["Forçar Jogador a Evocar Soldado Aprisionado 004"] = {
77705,
},
["Aura de Balão de Resgate"] = {
77706,
},
["Aura Sangrenta Vermelha"] = {
77707,
},
["Forçar Jogador a Evocar Soldado Aprisionado 005"] = {
77708,
},
["Evocar Soldado Aprisionado 005"] = {
77710,
},
["Evocar Soldado Aprisionado 006"] = {
77713,
},
["Forçar Jogador a Evocar Soldado Aprisionado 006"] = {
77714,
},
["Vertigem"] = {
77717,
173586,
},
["Evocar Emboscador Idra'kess"] = {
77719,
},
["Trama Sombria"] = {
77721,
90673,
90674,
90678,
186686,
346111,
},
["Chicotada Caótica"] = {
77722,
},
["Evocar Soldado Aprisionado 007"] = {
77723,
},
["Forçar Jogador a Evocar Soldado Aprisionado 007"] = {
77724,
},
["Evocar Filho de Tortolla"] = {
77725,
},
["Evocar Soldado Aprisionado 008"] = {
77726,
},
["Forçar Jogador a Evocar Soldado Aprisionado 008"] = {
77727,
},
["Evocar Soldado Aprisionado 009"] = {
77728,
},
["Forçar Jogador a Evocar Filho de Tortolla"] = {
77729,
},
["Forçar Jogador a Evocar Soldado Aprisionado 009"] = {
77730,
},
["Gota d'Água"] = {
77731,
},
["Evocar Soldado Aprisionado 010"] = {
77732,
},
["Parasita de Lava"] = {
77969,
78019,
78020,
78936,
105637,
},
["Forçar Jogador a Evocar Soldado Aprisionado 010"] = {
77733,
},
["Evocar Soldado Aprisionado 011"] = {
77734,
},
["Forçar Jogador a Evocar Soldado Aprisionado 011"] = {
77735,
},
["Poder de Tartaruga!"] = {
77736,
},
["Evocar Soldado Aprisionado 012"] = {
77737,
},
["Forçar Jogador a Evocar Soldado Aprisionado 012"] = {
77738,
},
["Evocar Soldado Aprisionado 013"] = {
77739,
},
["Forçar Jogador a Evocar Soldado Aprisionado 013"] = {
77740,
},
["Sinalizador de Resgate"] = {
77741,
},
["Efeito de Brilho Vermelho do Cristal de Nêmesis"] = {
77742,
},
["Evocar Emboscador Idra'kess - Acerto de 50%"] = {
77750,
},
["Exame de Cristal de Nêmesis"] = {
77753,
},
["Forçar Jogador a Examinar o Cristal de Nêmesis"] = {
77754,
},
["Torrente de Lava"] = {
77756,
77762,
100549,
148204,
174928,
449556,
},
["Escavar Pratareia"] = {
77759,
},
["Calafrio Penetrante"] = {
77760,
77763,
207072,
373678,
373679,
373681,
},
["Estouro da Manada"] = {
77761,
77764,
106898,
259168,
441493,
441497,
441498,
},
["Casco de Tortolla"] = {
77770,
77775,
},
["Evocar Lançadora de Glaives Darnassiana"] = {
77771,
77772,
},
["Furtividade do Saqueador Jubafria"] = {
77780,
},
["Chamas Sônicas"] = {
77782,
78864,
78945,
},
["Quase Feroz"] = {
77783,
},
["Detecção de Invisibilidade da Espiral Imortal 1"] = {
77784,
},
["Remover Aura de Tartaruga"] = {
77785,
},
["Chamas Debilitantes"] = {
77786,
100505,
100506,
126033,
134394,
134395,
134396,
134981,
134982,
358013,
358017,
358018,
358042,
358070,
},
["Sopro Lanhante"] = {
77788,
77791,
346612,
},
["Fogo no Pântano"] = {
77789,
},
["Erunak Ver Invisibilidade da Espiral Imortal"] = {
77790,
},
["Crédito da Defesa de Ambarmanso"] = {
77792,
},
["Terceira Saída do Portal de Chamas"] = {
77802,
},
["Forçar Lançamento: Evocar Caranguejo Buscafundo"] = {
77804,
},
["Coleira de Mastim"] = {
77807,
},
["Correntes de Mastim"] = {
77809,
},
["Esplate de Ovo"] = {
77810,
},
["Segunda Saída do Portal de Chamas"] = {
77815,
},
["Dar Runa do Retorno"] = {
77819,
},
["Runa do Retorno"] = {
77820,
},
["Cavar em Busca de Artefatos"] = {
77821,
},
["Ver Guerreiros em Afogamento"] = {
77822,
},
["Ver Soldados em Afogamento"] = {
77823,
},
["Generic Quest Invisibility D 2.0"] = {
77824,
},
["Sopro de Chamas Sombrias"] = {
77826,
213607,
213608,
216006,
405829,
405830,
406368,
406369,
410223,
410225,
418468,
418469,
420994,
421925,
448564,
448566,
449443,
449494,
1291519,
},
["Cue Fandral to Despawn"] = {
77828,
},
["Sono de Trogg"] = {
77831,
253518,
},
["Forçar Lançamento de Evocar Emboscador Idra'kess - Mestre"] = {
77834,
},
["Horda Corrente do bem Ver Invis"] = {
77835,
},
["Detecção de Invisibilidade de Missão da Horda 2"] = {
77837,
},
["Esfera Impenetrável"] = {
77841,
},
["Determinação Quebrada"] = {
77843,
},
["Evocar Carroça de Krom'gar"] = {
77847,
},
["A bordo da Carroça de Krom'gar"] = {
77848,
},
["General Trigger 1 to Vehicle"] = {
77849,
128871,
},
["Bruto de Krom'gar"] = {
77851,
},
["Ver Invis de Missão 4, Missão"] = {
77852,
77860,
},
["Quest Complete: 25945"] = {
77853,
},
["Cosmetic - Dark Channeling (State Effect, Non-Channeled)"] = {
77854,
},
["Cosmético – Canalização Arcana (Efeito de Estado, Não Canalizado)"] = {
77855,
},
["Tudo menos máscaras: Criar Cabeça Impiedosa"] = {
77856,
},
["Transformar Nazgrim"] = {
77857,
},
["Espiral Imortal Invis Trocar 2-3"] = {
77858,
},
["Detecção de Invisibilidade de Missão da Espiral Imortal 3"] = {
77859,
},
["Ver Missão Invis 5"] = {
77861,
85339,
88234,
95477,
},
["Cancelar Ver Invis de Jorlan"] = {
77862,
},
["Generic Quest Invisibility \"5,\" Dungeon Set 2.0"] = {
77863,
},
["Aura de Fase de Entrar em Briga HORDA"] = {
77864,
},
["Evocar Nazgrim [P-7]"] = {
77865,
},
["Evocar Erunak [P-7]"] = {
77866,
},
["Evocar Guerreiro1 [P-7]"] = {
77867,
},
["Evocar Guerreiro 2 [P-7]"] = {
77868,
},
["Evocar Guerreiro 3 [P-7]"] = {
77869,
},
["Evocar Guerreiro 4 [P-7]"] = {
77870,
},
["Evocar Guerreiro 5 [P-7]"] = {
77871,
},
["Aura da Fase 8 - Espiral Imortal e Destino da Legião"] = {
77872,
},
["Aura da Fase 7 - Espiral Imortal e Destino da Legião"] = {
77873,
},
["Espiral Imortal Invis a Si Mesmo"] = {
77874,
},
["Nazgrim Enviar Ping para Mascotes"] = {
77875,
},
["Nazgrim Etiquetar Naga"] = {
77877,
},
["Evocar Naga 01"] = {
77879,
},
["Evocar Abcesso de Nespirah (Leste)"] = {
77880,
},
["Evocar Batedor Azsh'ir"] = {
77882,
},
["Nazgrim Enviar Ping para Mascotes 01"] = {
77883,
},
["Curso d'Água"] = {
77885,
131948,
131950,
},
["Evocar Abcesso de Nespirah (Norte)"] = {
77886,
},
["Evocar Abcesso de Nespirah (Nordeste)"] = {
77887,
},
["Evocar Abcesso de Nespirah (Noroeste)"] = {
77888,
},
["Evocar Abcesso de Nespirah (Sul)"] = {
77890,
},
["Evocar Abcesso de Nespirah (Sudeste)"] = {
77891,
},
["Evocar Abcesso de Nespirah (Sudoeste)"] = {
77892,
},
["Evocar Abcesso de Nespirah (Oeste)"] = {
77893,
},
["Sopro de Azshara"] = {
77894,
},
["Bolha e Abcesso Evocar - Mestre"] = {
77895,
},
["Remover Pilha da Esfera Impenetrável"] = {
77897,
},
["Remover Pilha da Esfera Impenetrável - Forçar Lançamento"] = {
77899,
},
["Transferir Fase 7-8"] = {
77903,
},
["Visual de Espinho"] = {
77904,
83480,
},
["Evocar Tumba Gélida"] = {
77906,
},
["Autoempalamento"] = {
77907,
},
["Freeze Anim (Ready 1H)"] = {
77910,
},
["Radiação Vermelha (Pequena)"] = {
77911,
},
["Medicamento"] = {
77912,
},
["Balançar Gancho"] = {
77913,
},
["Ver Invis de Missão 6"] = {
77914,
85817,
90436,
90726,
92275,
94703,
97746,
98541,
},
["Evocar Cavalo-marinho de Fuga (Horda)"] = {
77915,
},
["Seletor de Caldeirão"] = {
77916,
},
["Lançar Gancho"] = {
77917,
77941,
182725,
184306,
187766,
},
["Tempestade de Raios"] = {
77918,
79047,
81562,
105465,
105467,
118003,
118004,
118005,
118007,
118008,
118077,
120562,
136192,
137260,
137261,
137283,
137313,
137966,
138187,
138234,
138299,
139982,
140549,
140551,
140553,
140554,
140555,
140560,
140774,
140775,
140808,
140811,
140819,
163724,
205467,
205475,
205476,
205520,
213079,
213087,
213088,
213093,
238620,
240171,
240173,
240176,
245137,
276258,
276260,
276262,
302722,
302733,
302734,
302736,
307308,
307311,
308176,
372136,
372138,
372144,
376182,
377760,
377762,
382173,
382174,
392486,
392488,
392572,
396986,
404707,
404708,
404709,
404710,
404712,
404715,
447926,
447927,
447929,
447930,
1296942,
},
["Evocar Cavalo-marinho de Fuga (Aliança)"] = {
77920,
},
["Golpe Coleante"] = {
77921,
},
["Ver Invis de Missão 5, D Set 2.0"] = {
77923,
78042,
},
["Arremessar Garrafa Vermelha"] = {
77925,
77928,
},
["Evocar Cavalo-marinho de Fuga (Mestre)"] = {
77927,
},
["Visual de Corrente"] = {
77929,
77940,
79025,
79026,
79573,
85851,
178080,
},
["Mudança de Fase 6: Ruínas de Vashj'ir"] = {
77930,
},
["Mudança de Fase 7: Ruínas de Vashj'ir"] = {
77931,
},
["Arremessar Garrafa Azul"] = {
77932,
77934,
},
["Evocar Erunak (Nespirah)"] = {
77936,
},
["Arremessar Garrafa Verde"] = {
77937,
77938,
},
["Forçar Lançamento de Evocar Erunak (Nespirah)"] = {
77945,
},
["Generic Quest Invisibility \"6,\" Shaman Spirit"] = {
77947,
},
["Forçar Lançamento de Evocar Duarn/Erunak"] = {
77958,
},
["Evocar Caranguejo Buscafundo II"] = {
77959,
},
["Mordida Ambreosa"] = {
77962,
},
["Efeito de Míssil de Chama Calcinante"] = {
77967,
},
["Armar Mina Terrestre"] = {
77976,
},
["\"Mata-elfos\""] = {
77979,
},
["Invisibilidade Temporária de Jogador"] = {
77980,
},
["Cancelar Invis Temporária"] = {
77981,
},
["[DND]Play"] = {
77984,
},
["Cai de cabeça: Teleporte - Aliança"] = {
77986,
},
["Catalisador do Crescimento"] = {
77987,
},
["Cai de cabeça: Evocar o Impiedoso que Controla Você"] = {
77988,
},
["Aura de Artefato"] = {
77989,
},
["Liberar Todos os Lacaios"] = {
77991,
},
["Golpe Abalador"] = {
77993,
},
["Cai de cabeça: Aura de Imagem Espelhada do Impiedoso que Controlou Você"] = {
77996,
},
["Criador Evocar Resgate de Erunak P8"] = {
77997,
},
["[DND] Play"] = {
77999,
78000,
78001,
78002,
78003,
},
["O Impiedoso"] = {
78004,
265006,
},
["Evocar Resgate de Erunak P8"] = {
78005,
},
["Evocar Resgate de Thunk P8"] = {
78007,
},
["Cai de cabeça: Evocar o Impiedoso que Controlou Você"] = {
78008,
},
["Evocar Resgate de Rendel P8"] = {
78009,
},
["Mochila do Fiasco"] = {
78012,
},
["Fogaréu"] = {
78018,
78023,
78272,
78540,
78545,
78554,
78555,
78970,
78971,
78995,
78998,
180252,
294865,
294867,
294869,
345457,
358749,
393781,
393782,
},
["Cai de cabeça: Evocar Engenheiro Hexasfrega"] = {
78021,
},
["Cai de cabeça: Evocar Fiasco Girafuso"] = {
78022,
},
["Visual de Fogaréu"] = {
78024,
},
["Dun Morogh – Voo Não Aprendido para a Base Aérea de Altaforja"] = {
78025,
},
["Gatilho de Bola de Fogo Sônica"] = {
78030,
},
["Forçar Lançamento Começar Voo para Base Aérea"] = {
78035,
},
["Ver Gurrok P1"] = {
78036,
},
["Cosmético – Estado de Estrangular"] = {
78037,
},
["Ver Invis de Missão 4 (Missão)"] = {
78041,
},
["Ver Invis de Missão 6, Espírito Xamã"] = {
78044,
},
["Ver Gurrok Q1"] = {
78045,
},
["Isca"] = {
78047,
81945,
216209,
307078,
309001,
},
["Evocar Raia Explosiva Adestrada da Horda"] = {
78051,
},
["Limpar Lentes Infravermelhas de Calor"] = {
78052,
},
["Forçar Lançamento de Ataque às Ruínas da Horda"] = {
78053,
},
["Sargento de Krom'gar"] = {
78054,
},
["Ver Invis de Missão 7, Cerveja do Mês"] = {
78055,
},
["Generic Quest Invisibility \"7,\"  Brew of the Month"] = {
78056,
},
["Conclusão da Espeleologia - HORDA"] = {
78063,
},
["Evocar Moana na Densanévoa - HORDA"] = {
78065,
},
["Jogador Lançar Evocação de Gurrok"] = {
78067,
},
["Evocar Gurrok na Densanévoa"] = {
78070,
},
["Baforada Sônica"] = {
78075,
78098,
78100,
},
["Cortar Ver Invis Gurrok"] = {
78076,
},
["Evocar Rendel na Densanévoa HORDA"] = {
78077,
},
["Ver Pollard Q4"] = {
78078,
},
["Ver Gurrok D2"] = {
78079,
},
["Jogador Lançar Ver Invis Q3 - HORDA"] = {
78080,
},
["Completar Missão Diária Batalha por Guilnéas"] = {
78081,
78082,
},
["Cai de cabeça: Evocar Jorlan Gumecerto"] = {
78083,
},
["Cai de cabeça: Evocar-Guarda-de Sangue Toldrek"] = {
78084,
},
["Cai de cabeça: Evocar Tenente Topper, a \"Gostosa\""] = {
78085,
},
["Cai de cabeça: Evocar Sargento Gertrudes"] = {
78086,
},
["Cosmético – Acovardar (Cintura para Cima) Kit de Animação"] = {
78087,
160138,
},
["Evocação de Baforada Sônica"] = {
78091,
},
["Rastreamento"] = {
78092,
178842,
251599,
324610,
375338,
397741,
404923,
406605,
423477,
474095,
},
["Jatos de Magma"] = {
78094,
78095,
78124,
78194,
93018,
93022,
125394,
133608,
},
["Infecção Parasitária"] = {
78097,
78941,
},
["Fogos de Artifício de Centelhas Vermelhas (Não Registrar)"] = {
78102,
},
["Fogos de Artifício da Rosa Amarela (Não Registrar)"] = {
78103,
},
["Fogos de Artifício Azuis (Não Registrar)"] = {
78104,
},
["Fogos de Artifício Verdes (Não Registrar)"] = {
78105,
},
["Fogos de Artifício Roxos (Não Registrar)"] = {
78106,
},
["Teleportar para Rut'theran"] = {
78107,
},
["Evocar Invasor Ferro Negro"] = {
78109,
},
["Não Selecionável"] = {
78111,
328544,
},
["Cai de cabeça: Teleporte - Horda"] = {
78112,
},
["Onda de Choque Crepuscular"] = {
78113,
79565,
100016,
},
["Investida do Crepúsculo"] = {
78114,
86584,
93551,
95362,
456751,
},
["Bola de Fogo Sônica"] = {
78115,
},
["Ver Soldados Aprisionados"] = {
78118,
},
["Ver Guerreiros Aprisionados"] = {
78119,
},
["Força Total Sem Regen"] = {
78120,
},
["Escudo Fulgurante"] = {
78125,
101484,
},
["Labaredas Energizantes"] = {
78133,
78134,
78135,
},
["Armadura Fulgurante"] = {
78137,
247083,
},
["Fenda do Crepúsculo"] = {
78160,
93546,
},
["Kit de Armadura Selvagem Pesada"] = {
78166,
78437,
},
["Cosmético – Teste de Canalização de Raio Elétrico de Geodomo 00"] = {
78167,
},
["Armadura de Perna Carbonizada"] = {
78169,
78419,
},
["Armadura de Perna Crepuscular"] = {
78170,
78420,
},
["Armadura de Perna de Escama de Dragão"] = {
78171,
78477,
},
["Armadura de Perna de Chamuscama"] = {
78172,
78478,
},
["Estado de Expressão de Segurar Rifle"] = {
78174,
},
["Cosmético – Teste de Canalização de Raio Elétrico de Geodomo 02"] = {
78182,
},
["Cauterizar Ferida"] = {
78183,
111601,
111632,
166661,
1290199,
},
["Trinchar Carne"] = {
78184,
268214,
303162,
442615,
1226037,
},
["Forçar Jogador a Evocar Guerreiro Prisioneiro 000"] = {
78185,
},
["Atrair Mordiscador"] = {
78186,
},
["Evocar Guerreiro Aprisionado 000"] = {
78188,
},
["Cosmético – Teste de Canalização de Raio Elétrico de Geodomo 04"] = {
78190,
},
["Mordiscador Aprisionado"] = {
78191,
},
["Cosmético – Rocha de Geodomo"] = {
78193,
},
["Chamar Meteoro"] = {
78196,
288920,
288921,
288922,
288925,
},
["Canalização Crepuscular"] = {
78198,
88113,
293044,
},
["Armadura Sufocante"] = {
78199,
},
["Zero Absoluto"] = {
78201,
78206,
78208,
78223,
206585,
258660,
334692,
334693,
372456,
372458,
372990,
373004,
375450,
377047,
377048,
377233,
377237,
387838,
387880,
387928,
388008,
396722,
},
["Transformação Visual Intro 1"] = {
78205,
},
["Baforada de Fogaréu"] = {
78207,
78221,
78353,
78354,
78503,
},
["Impacto de Meteoro"] = {
78209,
87701,
99287,
182580,
212380,
},
["Forçar Jogador a Evocar Guerreiro Aprisionado 001"] = {
78210,
},
["Canalização de Fundir Armadura"] = {
78211,
79536,
},
["Evocar Guerreiro Aprisionado 001"] = {
78212,
},
["Evocação de Baforada de Fogaréu"] = {
78213,
},
["Forçar Jogador a Evocar Guerreiro Aprisionado 002"] = {
78214,
},
["Evocar Guerreiro Aprisionado 002"] = {
78215,
},
["Efeito de Bolha"] = {
78216,
278614,
392725,
},
["Gatilho de Aumento de Velocidade"] = {
78217,
},
["Efeito de Aumento de Velocidade"] = {
78218,
},
["Brilho do Caranguejo"] = {
78224,
},
["Nova Ácida"] = {
78225,
460092,
},
["Canalização da Chamanascente Crepuscular"] = {
78226,
},
["Lançamento Inverso de Baforada de Fogaréu"] = {
78230,
},
["Forçar Jogador a Evocar Guerreiro Aprisionado 003"] = {
78231,
},
["Evocar Guerreiro Aprisionado 003"] = {
78232,
},
["Evocar Guerreiro Aprisionado 004"] = {
78233,
},
["Evocar Guerreiro Aprisionado 005"] = {
78234,
},
["Evocar Guerreiro Aprisionado 006"] = {
78235,
},
["Evocar Guerreiro Aprisionado 007"] = {
78236,
},
["Evocar Guerreiro Aprisionado 008"] = {
78237,
},
["Evocar Guerreiro Aprisionado 009"] = {
78238,
},
["Evocar Guerreiro Aprisionado 010"] = {
78239,
},
["Evocar Guerreiro Aprisionado 011"] = {
78240,
},
["Evocar Guerreiro Aprisionado 012"] = {
78241,
},
["Evocar Guerreiro Aprisionado 013"] = {
78242,
},
["Precisão Crepuscular"] = {
78243,
},
["Forçar Jogador a Evocar Guerreiro Aprisionado 004"] = {
78246,
},
["Forçar Jogador a Evocar Guerreiro Aprisionado 005"] = {
78247,
},
["Forçar Jogador a Evocar Guerreiro Aprisionado 006"] = {
78248,
},
["Forçar Jogador a Evocar Guerreiro Aprisionado 007"] = {
78249,
},
["Forçar Jogador a Evocar Guerreiro Aprisionado 008"] = {
78250,
},
["Forçar Jogador a Evocar Guerreiro Aprisionado 009"] = {
78251,
},
["Forçar Jogador a Evocar Guerreiro Aprisionado 010"] = {
78252,
},
["Forçar Jogador a Evocar Guerreiro Aprisionado 011"] = {
78253,
},
["Forçar Jogador a Evocar Guerreiro Aprisionado 012"] = {
78254,
},
["Forçar Jogador a Evocar Guerreiro Aprisionado 013"] = {
78255,
},
["Chamar Papaizão"] = {
78256,
},
["Controlar Papaizão"] = {
78257,
},
["Sussurrar para Papaizão"] = {
78258,
78259,
},
["Evocar Sr. P"] = {
78260,
},
["Devolver Jogador para Ponto de Visão Final"] = {
78262,
},
["Mudança de Fase 3: Terraço Quel'Durmar"] = {
78263,
},
["Forçar Lançamento de Evocar Dama Guerreira, Visão 3"] = {
78265,
},
["Crédito de Ordens de Sacerdotisa da Maré Sira'kess"] = {
78266,
},
["Crédito de Ordens de Invocador das Profundezas Azrajar"] = {
78267,
},
["Crédito de Ordens de Guarda de Honra Naz'jar"] = {
78268,
},
["Quest Credit: That's Why They Call Them Peons"] = {
78269,
},
["Evocar Vingador Kvaldir"] = {
78270,
},
["Mudança de Fase 1 Floresta Kelp'thar e Currais"] = {
78271,
},
["Criatura - Efeito Secundário da Arma de Labaredas"] = {
78275,
},
["Capacete de Mergulho Cachorrinho"] = {
78276,
},
["Evocar Dispositivo Enguiexplosiva"] = {
78277,
78514,
},
["Atrair Enguia"] = {
78278,
78511,
},
["Dispositivo Enguiexplosiva"] = {
78279,
78516,
},
["Evocar Oskar Cavaclave"] = {
78283,
},
["Controlar Canhão Goblin"] = {
78286,
},
["Dominar Criatura"] = {
78287,
294156,
},
["Dominar Grande Tubarão Dominado - ACIONADO"] = {
78288,
},
["Forçar Jogador a Montar em Tubarão"] = {
78289,
},
["Montar em Tubarão Faminto"] = {
78290,
},
["Aura do Bombardeiro de Altaforja"] = {
78291,
},
["Lançar bombas!"] = {
78292,
88094,
102209,
102210,
102211,
132935,
132938,
132939,
132940,
141440,
141441,
153802,
155913,
176297,
271438,
275545,
275546,
},
["Comer Naga"] = {
78296,
},
["Voltar para a Segurança"] = {
78297,
},
["Aura de Isca de Tubarão"] = {
78300,
},
["Facilitador de Ataque de Tubarão"] = {
78301,
},
["Devore-me!"] = {
78302,
267926,
267929,
435132,
435134,
1282210,
},
["Feitiço de Comer Naga"] = {
78303,
},
["Crédito pela Morte para Alvo do Mestre"] = {
78305,
},
["Legionário de Krom'gar"] = {
78306,
78310,
},
["Aura de Verificação de Missão"] = {
78307,
},
["Aura de Permitir Retornar"] = {
78308,
},
["Controle de Patente Militar de Krom'gar"] = {
78309,
},
["Limpar Auras"] = {
78311,
105105,
105288,
105670,
114267,
283941,
456232,
},
["Mais sangue para as profundezas: Resistência a Tubarão de Falaondas Valoren"] = {
78313,
},
["Guarda Incentivar"] = {
78314,
},
["Chicoteie-os"] = {
78315,
},
["Chicoteado!"] = {
78317,
78327,
},
["Fase - Zona de Missão-Específica 02"] = {
78318,
},
["Transferir Fase 2-1"] = {
78319,
},
["Fase - Zona de Missão-Específica 01"] = {
78321,
},
["Mudança de Fase 8: Terraço de Quel'Durmar"] = {
78322,
},
["Mudança de Fase 9: Terraço de Quel'Durmar"] = {
78323,
},
["Mudança de Fase 10: Terraço de Quel'Durmar"] = {
78324,
},
["Libertando Wil'hai: Verificação de Wil'hai se Libertar"] = {
78326,
},
["Forçar Lançamento de Mudança de Fase 9: Terraço de Quel'Durmar"] = {
78329,
},
["Forçar Lançamento de Mudança de Fase 10: Terraço de Quel'Durmar"] = {
78330,
},
["Mestre de Fase Final de Dama Guerreira"] = {
78332,
},
["Libertando Wil'hai: Tentáculo Horrendo - Constringir Cobertura"] = {
78333,
},
["Penalidade de Kobold Subjugado"] = {
78334,
},
["Dissipar Contador de Kobolds Subjugados"] = {
78335,
},
["Poder Vodu"] = {
78336,
78337,
78338,
258950,
},
["Tentáculo Horrendo: Constringir Guiar Veículo"] = {
78339,
},
["Soprar Trompa de Guerra Kobold"] = {
78341,
},
["Limpando a sujeira: Aura de Profanar-me"] = {
78342,
},
["Limpando a sujeira: Raio de Corrupção das Profundezas"] = {
78343,
},
["Limpando a sujeira: Visual de Profanado"] = {
78344,
},
["Campeão de Krom'gar"] = {
78345,
78346,
},
["Bomba de Gás Natural"] = {
78348,
78349,
},
["Ver Espiões da Aliança"] = {
78350,
},
["Espião da Aliança Visual"] = {
78351,
},
["Estado de Bombardeiro Flamejante"] = {
78357,
},
["Limpando a sujeira: Visual do Raio de Corrupção das Profundezas"] = {
78361,
},
["Mutilado até a Morte"] = {
78362,
},
["Equipamento de Combate a Incêndio"] = {
78363,
},
["Totem de Confinamento de Erunak"] = {
78365,
},
["Totem adentro: Boneco para Totem ao Morrer"] = {
78366,
},
["Totem adentro: Aura de Área do Totem de Confinamento do Erunak - Gatilho"] = {
78368,
},
["Evocar Demolidor de Krom'gar"] = {
78374,
},
["Kit de Armadura Selvagem"] = {
78379,
},
["Manto Selvagem"] = {
78380,
},
["Thorzinho"] = {
78381,
},
["Cosmético - Chama Calcinante"] = {
78382,
},
["Cosmético - Efeito de Míssil de Chama Calcinante"] = {
78383,
},
["Chama Calcinante Visual"] = {
78387,
},
["Braçadeiras Tsunami"] = {
78388,
},
["Reagrupar Defesa Aérea"] = {
78389,
},
["Mordiscador Escondido"] = {
78392,
},
["Plantar o Estandarte de Altaforja"] = {
78395,
},
["Cinto Tsunami"] = {
78396,
},
["Rede à Prova de Fogo"] = {
78397,
},
["Braçadeiras Marcanegra"] = {
78398,
},
["Luvas Marcanegra"] = {
78399,
},
["Braçadeiras Ventaneiras"] = {
78400,
},
["Luvas Ventaneiras"] = {
78401,
},
["Braçadeiras Conchavalha"] = {
78402,
},
["Descontrole Derretido"] = {
78403,
},
["Omoplatas Conchavalha"] = {
78404,
},
["Manto de Escama Endurecida"] = {
78405,
},
["Luvas Tsunami"] = {
78406,
},
["Botas Marcanegra"] = {
78407,
},
["Botas Ventaneiras"] = {
78408,
},
["Botas Conchavalha"] = {
78409,
},
["Botas Tsunami"] = {
78410,
},
["Omoplatas Marcanegra"] = {
78411,
},
["Cinto Ventaneiro"] = {
78413,
},
["Luvas Conchavalha"] = {
78414,
},
["Omoplatas Tsunami"] = {
78415,
},
["Cinto Marcanegra"] = {
78416,
},
["Omoplatas Ventaneiras"] = {
78417,
},
["Cinto Conchavalha"] = {
78418,
},
["Couraça Tsunami"] = {
78423,
},
["Elmo Marcanegra"] = {
78424,
},
["Perneiras Ventaneiras"] = {
78425,
},
["Elmo Conchavalha"] = {
78426,
},
["Perneiras Tsunami"] = {
78427,
},
["Couraça Marcanegra"] = {
78428,
},
["Torso Ventaneiro"] = {
78429,
},
["Perneiras Conchavalha"] = {
78430,
},
["Periódico de Fogo da Baforada de Fogaréu"] = {
78431,
},
["Elmo Tsunami"] = {
78432,
},
["Perneiras Marcanegra"] = {
78433,
},
["Elmo Ventaneiro"] = {
78434,
},
["Torso Conchavalha"] = {
78435,
},
["Couro Selvagem Pesado"] = {
78436,
},
["Manto das Feras"] = {
78438,
},
["Manto de Guerra"] = {
78439,
},
["Braçadeiras de Couro de Serpe Cruéis"] = {
78444,
},
["Cinto de Couro de Serpe Cruel"] = {
78445,
},
["Braçadeiras de Couro Cruéis"] = {
78446,
},
["Luvas de Couro Cruéis"] = {
78447,
},
["Braçadeiras de Chamuscama Cruéis"] = {
78448,
},
["Luvas de Chamuscama Cruéis"] = {
78449,
},
["Braçadeiras de Escama de Dragão Cruéis"] = {
78450,
},
["Omoplatas de Escama de Dragão Cruéis"] = {
78451,
},
["Luvas de Couro de Serpe Cruéis"] = {
78452,
},
["Botas de Couro de Serpe Cruéis"] = {
78453,
},
["Botas de Couro Cruéis"] = {
78454,
},
["Omoplatas de Couro Cruéis"] = {
78455,
},
["Botas de Chamuscama Cruéis"] = {
78456,
},
["Cinto de Chamuscama Cruel"] = {
78457,
},
["Botas de Escama de Dragão Cruéis"] = {
78458,
},
["Luvas de Escama de Dragão Cruéis"] = {
78459,
},
["Cinto dos Sussurros Nefastos"] = {
78461,
},
["Açoite de Coriscouro"] = {
78462,
},
["Cinturão de Cordas Viperinas"] = {
78463,
},
["Omoplatas de Couro de Serpe Cruéis"] = {
78464,
},
["Visual de Espreitar Isca"] = {
78466,
},
["Peitoral de Couro de Serpe Cruel"] = {
78467,
},
["Cinto de Couro Cruel"] = {
78468,
},
["Elmo de Couro Cruel"] = {
78469,
},
["Omoplatas de Chamuscama Cruéis"] = {
78470,
},
["Perneiras de Chamuscama Cruéis"] = {
78471,
},
["Cinto de Escama de Dragão Cruel"] = {
78473,
},
["Elmo de Escama de Dragão Cruel"] = {
78474,
},
["Manto Navalhada"] = {
78475,
},
["Manto Crepuscular de Escama de Dragão"] = {
78476,
},
["Perneiras de Couro de Serpe Cruéis"] = {
78479,
},
["Elmo de Couro de Serpe Cruel"] = {
78480,
},
["Peitoral de Couro Cruel"] = {
78481,
},
["Perneiras de Couro Cruéis"] = {
78482,
},
["Peitoral de Chamuscama Cruel"] = {
78483,
},
["Elmo de Chamuscama Cruel"] = {
78484,
},
["Perneiras de Escama de Dragão Cruéis"] = {
78485,
},
["Peitoral de Escama de Dragão Cruel"] = {
78486,
},
["Couraça da Fúria da Natureza"] = {
78487,
},
["Guarda-peito do Assassino"] = {
78488,
},
["Couraça de Escama Crepuscular"] = {
78489,
},
["Túnica do Matador de Dragões"] = {
78490,
},
["Chamado do Dragonete"] = {
78491,
},
["Bomba Martelo de Ferro"] = {
78499,
},
["Dun Morogh: Táxi de Base Aérea Desaprendido"] = {
78510,
},
["Vórtice de Areia"] = {
78515,
79109,
79399,
79441,
79447,
83096,
83097,
93570,
173390,
306516,
306517,
},
["Cliffwalker Post Phase Quest 05"] = {
78517,
},
["Cliffwalker Post Phase Quest 06"] = {
78518,
},
["Evocar Lobo"] = {
78519,
153723,
164384,
164398,
},
["Evocar Quebraossos Kvaldir"] = {
78520,
},
["Forçar Lançamento de Evocar Quebraossos Kvaldir"] = {
78522,
},
["Totem adentro: Aura de Área do Totem de Confinamento do Erunak - Efeito"] = {
78523,
},
["Transferir Fase 1-2"] = {
78525,
},
["Batalha por Guilnéas"] = {
78528,
},
["General de Krom'gar"] = {
78529,
},
["Teleporte para Vórtice de Areia"] = {
78531,
},
["Ele virá: Visual de Fonte de Energia"] = {
78532,
},
["Ele virá: Visual de Estrondo no Chão"] = {
78541,
},
["Extrair Óleo"] = {
78547,
},
["Ele virá: Fissura no Chão"] = {
78552,
},
["Coletar"] = {
78557,
78558,
129508,
149463,
160470,
233827,
233828,
313052,
332129,
357299,
357301,
357307,
357319,
368334,
388727,
389120,
389150,
389899,
391134,
399000,
399001,
419824,
440549,
457914,
457919,
1224360,
1224362,
1226375,
1226430,
1226433,
1226434,
1226435,
1226438,
1226481,
1226490,
1226495,
1239068,
1239352,
1239394,
1241888,
1241889,
1243407,
1243414,
1243436,
1243440,
1243469,
1243565,
1243810,
1243812,
1243913,
1243992,
1244003,
1244027,
1244041,
1244047,
1244052,
1244060,
1244063,
1244072,
1244086,
1245660,
1245766,
1245781,
1245785,
1245973,
1245977,
1246000,
1246007,
1246012,
1246014,
1246043,
1246045,
1246046,
1246049,
1246050,
1246051,
1246052,
1246054,
1246055,
1248480,
1248482,
1248484,
1248485,
1248486,
1250115,
1250116,
1250117,
1250118,
1250124,
1257321,
1258748,
1258766,
1258846,
1258936,
1259065,
1259092,
1260761,
1265623,
},
["Efeito de Extrair Óleo"] = {
78559,
},
["Ele virá: Visual de Aceitar Missão"] = {
78571,
},
["Tornar Transparente"] = {
78572,
93403,
},
["Fogo do Andarilho da Montanha"] = {
78573,
},
["Flecha Cospefogo"] = {
78587,
},
["O combustível perfeito: Lógica de Mistura"] = {
78598,
},
["Gatilho de Modulação de Chama Ofuscante"] = {
78603,
},
["Ele virá: Controlador do Raio de Ick'thys"] = {
78604,
},
["Ele virá: Visual de Raio de Ick'thys"] = {
78605,
},
["Ele virá: Terremoto de Estrondo no Chão"] = {
78607,
},
["Cosmético – Nuvem de Fumaça Ondulante (5s)"] = {
78608,
},
["Cosmético – Nuvem de Fumaça Ondulante (1s)"] = {
78609,
},
["Cosmético – Queimar (1 s)"] = {
78610,
},
["Laço do Cavalo-marinho"] = {
78612,
},
["Nossos vizinhos aquáticos: Transformar Cavalo-marinho"] = {
78615,
},
["Nossos vizinhos aquáticos: Transformar Mangual"] = {
78616,
},
["Filhos do Asa da Morte"] = {
78619,
78620,
80785,
80787,
},
["Barragem de Chamas Sombrias"] = {
78621,
},
["Temporary Aura Phase Quest 01"] = {
78626,
},
["Óleo de Pedrafunda"] = {
78627,
78639,
78640,
80486,
},
["Prisão"] = {
78628,
},
["Fúria Tempestuosa"] = {
78630,
267003,
},
["Via Expressa"] = {
78631,
78632,
},
["Queridinho"] = {
78634,
78635,
},
["Perp Pulso de Andar"] = {
78641,
},
["Crédito por Prender Skoriamalho"] = {
78642,
},
["Totem Severo"] = {
78648,
},
["Asfixia de Garrosh"] = {
78666,
84749,
},
["Montar Garrosh"] = {
78668,
},
["Arqueologia"] = {
78670,
88961,
89718,
89719,
89720,
89721,
89722,
110393,
158762,
195127,
278910,
},
["Quest Complete Cliffwalker Finale"] = {
78671,
},
["Ironforge: Unlearned Loch Modan Taxi"] = {
78672,
},
["Ruptura de Gancho"] = {
78673,
},
["Surto Estelar"] = {
78674,
98994,
98995,
99118,
123330,
162627,
164087,
197626,
213797,
292659,
1236640,
1236917,
1264677,
1271222,
},
["Cliffwalker Post Phase Quest 07"] = {
78676,
},
["Saraivada de Ossos"] = {
78679,
78682,
78684,
},
["Dun Morogh – Voo Não Aprendido para a Pedreira Gol'Bolar"] = {
78680,
},
["Efeitos de Joustezinho Azul"] = {
78681,
},
["Joustezinho Azul"] = {
78683,
},
["Joustezinho Dourado"] = {
78685,
},
["Efeitos de Joustezinho Dourado"] = {
78686,
},
["Cortando a conexão com L'ghorek: Raio d'Água para Ogros"] = {
78688,
},
["Cortando a conexão com L'ghorek: Raio d'Água para Tentáculo"] = {
78689,
},
["Atualizar Auras da Catedral e do Santuário"] = {
78690,
},
["Visual Lodo Tóxico 1"] = {
78691,
},
["Decolar Anim Kit Intro 4"] = {
78692,
},
["Concha Subterrânea: Terremoto"] = {
78694,
},
["Bandeira de Rigor Mortis"] = {
78695,
},
["Recarregamento do Controlador"] = {
78696,
},
["Recarregamento"] = {
78697,
78698,
78699,
78700,
},
["Motores de Zepelim Goblin"] = {
78701,
},
["Forma Fantasma"] = {
78703,
78837,
},
["Brado Ameaçador"] = {
78710,
81753,
91034,
},
["L'ghorek: Raio de Luz Ascendente"] = {
78715,
},
["Comunicando-se com os Ancestrais: Atividade Cerebral de L‘ghorek"] = {
78716,
},
["Ver Invis de Missão 8"] = {
78717,
83069,
83071,
85315,
97748,
98989,
},
["Generic Quest Invisibility 8"] = {
78718,
},
["Forçar Lançamento de Transe Espiritual"] = {
78720,
},
["Repulsão do Bino"] = {
78721,
},
["Drenagem de Energia do Conselho"] = {
78725,
},
["Disfarce Impiedoso"] = {
78729,
},
["Efeito Secundário de Início de Luta Intro 5A"] = {
78730,
},
["Aparecimento de Catador"] = {
78731,
},
["Ativado"] = {
78740,
78741,
165430,
216047,
266232,
266233,
266234,
266235,
1247313,
1250415,
1250843,
1263098,
1265393,
},
["Raio Borbulhante"] = {
78742,
78743,
78744,
93500,
93501,
96996,
96997,
101683,
101684,
},
["Gatilho do Periódico de Recarregamento do Controlador"] = {
78745,
},
["Desligamento"] = {
78746,
288774,
1213891,
1213896,
1213898,
1214041,
1221430,
1221432,
},
["Mão de Azshara"] = {
78747,
78748,
},
["Transformação do Espreitador Intro 2"] = {
78750,
},
["Aura Encolhedora Intro 3"] = {
78753,
},
["Batida com Tentáculo 01"] = {
78758,
},
["Pedras rúnicas da vinculação: Raio Candidato"] = {
78766,
},
["Pedras rúnicas da vinculação: Raio de Elemental Forçado"] = {
78767,
},
["Pedras rúnicas da vinculação: Evocação de Elemental em Curso"] = {
78768,
},
["Ascend No More!: Ancient Conduit Bunny Explosion"] = {
78771,
},
["Pedras rúnicas da vinculação: Transformação de Elemental Forçado 1"] = {
78774,
},
["Cosmético – Escudo de Força de Fogo (Azul)"] = {
78775,
},
["Poção Misteriosa"] = {
78778,
80487,
105704,
},
["Visual Lodo Tóxico 2"] = {
78779,
},
["Enviar Ping para Soldados (Saltar do Navio)"] = {
78782,
},
["Visual Lodo Tóxico 3"] = {
78783,
},
["Evocar Rei Varian Wrynn"] = {
78786,
78794,
},
["Evocar Zepelim 1"] = {
78787,
},
["Gatilho de Reação do Rei Wrynn"] = {
78803,
78804,
78805,
},
["Formação de Zepelim Assento 7"] = {
78806,
},
["Granada de Mão de Botãozinho"] = {
78811,
79059,
},
["Evocar Zepelim 2"] = {
78818,
},
["Evocar Zepelim 3"] = {
78819,
},
["Evocar Zepelim 4"] = {
78820,
},
["Torpedo"] = {
78824,
78825,
94827,
95659,
147594,
147599,
287202,
},
["Evocar Naga"] = {
78829,
177764,
178006,
},
["Cancelar Aura de Wrynn"] = {
78833,
},
["Flecha Flamejante (Acertar)"] = {
78834,
},
["Escudo de Espigões de Elemêntio"] = {
78835,
78859,
94660,
},
["Flecha Flamejante (Errar)"] = {
78836,
},
["Flecha Explosiva de Elomara"] = {
78838,
},
["Massacre Sombrio"] = {
78839,
1245032,
1245033,
1245034,
1245035,
1245036,
1245037,
1245038,
1245039,
1245171,
1245203,
1246204,
1290002,
},
["Temporizador de Massacre Sombrio"] = {
78840,
},
["Efeito Especial Frota Aérea Grande"] = {
78843,
},
["Efeito Especial da Flotilha Aérea - Esquerda"] = {
78844,
},
["Evocar Espírito Guilneano Afogado (Masculino)"] = {
78847,
},
["Evocar Espírito Guilneano Afogado (Feminino)"] = {
78848,
},
["Evocar Espírito Guilneano Afogado (Mestre)"] = {
78849,
},
["Ascender nunca mais!: Aparência de Canalizar para Candidato do Crepúsculo"] = {
78850,
},
["Areias Asfixiantes"] = {
78851,
},
["Chamar Corcel de Ventobravo"] = {
78852,
},
["Voo de Espírito Guilneano Afogado"] = {
78853,
},
["Forçar Corcel de Ventobravo"] = {
78854,
},
["Porta-estandarte de Ventobravo"] = {
78855,
240406,
},
["Escada de Corda"] = {
78856,
137626,
150850,
182883,
182889,
182890,
182891,
182892,
183711,
265903,
269225,
273849,
277196,
278048,
281151,
284680,
286327,
287427,
288444,
289784,
317555,
},
["Forçar Lançamento de Escada de Corda"] = {
78857,
137627,
},
["Estado do Técnico Irradiado"] = {
78858,
},
["Efeito Especial da Flotilha Aérea - Direita"] = {
78860,
},
["Pulso Periódico Crepuscular"] = {
78861,
92957,
},
["Pulso Crepuscular"] = {
78862,
92958,
},
["Fase de Evento 10 da Brecha Abissal - Aliança"] = {
78863,
},
["Garrosh aeronau FX"] = {
78865,
},
["Transmutar: Elementos Vivos"] = {
78866,
},
["Devastação"] = {
78868,
78875,
78891,
80240,
126631,
170964,
194831,
194835,
201093,
226414,
335174,
356926,
356927,
357941,
357949,
357952,
365740,
367960,
405850,
406357,
424345,
424347,
454735,
1226304,
1242195,
1242196,
1242198,
1242199,
1242206,
1242236,
1256004,
1259064,
},
["Estado de Óculos na Testa"] = {
78874,
},
["Cutilada com Pulo"] = {
78894,
83622,
90905,
96437,
132247,
208192,
},
["Imbuído em Gelo"] = {
78895,
82666,
},
["Imbuído em Fogo"] = {
78896,
204690,
},
["Barulhento!"] = {
78897,
},
["Gatilho de Devastação"] = {
78898,
},
["Kit de Primeiros Socorros do Gus"] = {
78899,
},
["Cosmético – Kit de Anim de Adoração"] = {
78900,
},
["Cura do Socorrista Goblin"] = {
78901,
78929,
},
["Efeito de Terra Queimada"] = {
78902,
},
["Estado de Girando Descontrolado"] = {
78905,
},
["Socorrista Goblin"] = {
78906,
},
["Quebrar Concentração de Feitiço"] = {
78909,
},
["Frota Aérea Vira para Longe"] = {
78911,
},
["Toque Carinhoso do Socorrista Goblin"] = {
78920,
},
["Evocar Socorrista Goblin"] = {
78922,
},
["Soco Sujo"] = {
78925,
324683,
},
["Óculos Escuros do Horatio"] = {
78935,
},
["Vômito Infecto"] = {
78937,
},
["Baluarte de Elemêntio"] = {
78939,
196153,
1228492,
1230226,
1230277,
1230278,
1230293,
1230311,
1230615,
},
["Ascender nunca mais!: Candidato do Crepúsculo Transformar em Ascendente"] = {
78942,
},
["Teleportar (Submarino da Aliança)"] = {
78947,
},
["Teleportar (Submarino da Horda)"] = {
78948,
},
["Extermínio do crepúsculo: Pedra Rúnica da Vinculação Harmonizada - Evocar Torrente Possuída"] = {
78952,
},
["Cosmético – Sopro Crepuscular"] = {
78954,
},
["Torrente"] = {
78955,
124935,
195525,
197805,
198495,
200072,
201991,
201992,
220390,
220391,
220394,
228514,
267096,
267101,
267105,
267110,
267111,
267112,
275848,
275849,
275970,
275976,
275978,
302639,
302699,
302714,
302718,
363743,
364058,
364253,
364425,
368452,
368453,
371422,
382530,
382541,
386026,
388862,
389466,
389467,
1216639,
1264307,
},
["Fale novamente com L'ghorek!"] = {
78956,
},
["Limpeza do Ar de Estrondo Ressonante"] = {
78958,
},
["Cosmético – Ataque de Combate 1M (Estocada)"] = {
78959,
},
["Impacto Ferino"] = {
78960,
},
["Impacto Ferino Crítico"] = {
78961,
},
["Feitiço de Cura do Socorrista Goblin"] = {
78962,
},
["Aura de Cura do Socorrista Goblin"] = {
78963,
},
["Toque Carinhoso"] = {
78965,
},
["Lançamento Inverso de Fogaréu"] = {
78967,
},
["Ruína Aquosa"] = {
78968,
79019,
1241853,
},
["Da lama ao caos: Criar Cobertura de Caranguejo do Canal"] = {
78974,
},
["Da lama ao caos: Criar Caranguejo do Canal"] = {
78975,
},
["Extermínio do crepúsculo: Devoto do Crepúsculo para Míssil Ascendente"] = {
78977,
},
["Bolsa de Pelego Maculado"] = {
78978,
},
["Perna Esmagada de Espreitanoite"] = {
78979,
},
["Pasta de Cérebro de Guinchador"] = {
78980,
},
["Mistura Demoníaca"] = {
78981,
78983,
},
["Recipiente Demoníaco"] = {
78982,
78984,
},
["Quebrar Transe de Marl"] = {
78985,
},
["Escudo do Marl"] = {
78986,
},
["Cosmético – Evocação de Neptulon"] = {
78997,
},
["Estilhaço Sísmico"] = {
79002,
79009,
79015,
79021,
86856,
86858,
86860,
86862,
86863,
},
["Fase de Evento 20 da Brecha Abissal - Aliança"] = {
79003,
},
["Ponto de Vulnerabilidade"] = {
79010,
79011,
},
["Recuperação Acelerada"] = {
79012,
},
["Direcionando Estilhaço Sísmico"] = {
79013,
80511,
},
["Carga do Estilhaço Sísmico"] = {
79014,
},
["Ressequir"] = {
79020,
},
["Medida de Segurança de Incineração"] = {
79023,
79035,
},
["Pulo no Trampolim"] = {
79024,
79040,
79043,
79044,
79046,
},
["Phase - Quest Zone-Specific 21"] = {
79041,
},
["Pedra Rúnica da Vinculação Harmonizada"] = {
79045,
},
["Gatilho de Pós Visão de Falaondas 1"] = {
79048,
},
["O Amuleto de Grol: Evocar Gol"] = {
79049,
},
["Escudo de Energia"] = {
79050,
82858,
133154,
262412,
466299,
1236134,
1236278,
1236993,
1241241,
},
["Aura de Evocar Naga do Jogador"] = {
79051,
81375,
},
["Jogador Evocar Naga"] = {
79053,
},
["Visual de Detectar Demônios"] = {
79083,
},
["Energia Livre"] = {
79084,
285420,
},
["Estilhaços de Terra"] = {
79088,
81563,
84931,
84934,
84935,
84945,
159079,
159080,
},
["Ira de Neptulon"] = {
79091,
},
["Lâminas Inquietas"] = {
79096,
},
["Águas Cruéis"] = {
79111,
},
["Escuridão Antiga"] = {
79113,
79115,
},
["Galho do Borra-botas"] = {
79116,
145536,
},
["Totem de Encolhimento de Valoren"] = {
79127,
},
["Feridas Envenenadas"] = {
79134,
},
["Forçar Lançamento Aura de Crédito Classe"] = {
79137,
},
["Libertando Wil'hai: Raio de Encolhimento"] = {
79139,
},
["Vendeta"] = {
79140,
256495,
},
["Cosmético – Evocação Abissal (Lançador)"] = {
79142,
},
["Carrinho do Borra-botas"] = {
79143,
},
["Cosmético – Evocação Abissal (Alvo)"] = {
79144,
},
["Cosmético – Evocação Abissal (Evocação)"] = {
79145,
},
["Abismo Eterno"] = {
79149,
},
["Corpo Corrompido"] = {
79155,
},
["Guarda Real – Postura de Sentido"] = {
79157,
},
["Cosmético – Portar Rifle em posição de sentido"] = {
79158,
},
["Remover Nova Congelante"] = {
79159,
},
["Botas Ribombantes"] = {
79160,
79161,
79162,
79167,
},
["Boom Boots Bunny Aura"] = {
79163,
},
["Enviar Ping para Taylor"] = {
79164,
},
["Boom Boots Bunny Scale"] = {
79166,
},
["Agro a Borra-botas"] = {
79168,
},
["Evocar Saqueador Bonecucho"] = {
79169,
79170,
79171,
79172,
79173,
},
["Spray de Areia"] = {
79174,
152258,
196127,
196129,
386993,
392285,
395174,
},
["Bate-e-corta"] = {
79175,
79176,
133056,
133057,
},
["Informação do Borra-botas"] = {
79177,
79178,
79179,
79181,
79182,
79183,
79184,
},
["Início de Deixa para Morte"] = {
79180,
},
["Cue Thisalee String ID Change"] = {
79185,
},
["Início de Deixa para Liberação"] = {
79186,
},
["Disparo de Várias Sombras"] = {
79187,
},
["Missão Cumprida: Os Espíritos das Fontes Termais Golakka"] = {
79188,
},
["Mortalha de Sombras"] = {
79192,
},
["Evocar Seguidor"] = {
79193,
79196,
79199,
79200,
79201,
},
["Chamado da Irmandade"] = {
79202,
},
["Enfumaçado"] = {
79203,
},
["Pular para a plataforma"] = {
79205,
},
["Graça do Andarilho Espiritual"] = {
79206,
412180,
441615,
441617,
441619,
441620,
},
["Estado de Bomba Radioativa"] = {
79212,
},
["Explosão Aquática"] = {
79222,
},
["Onda de Concussão"] = {
79223,
},
["Bênção de Sira'kess"] = {
79226,
},
["Op: Crédito pela Retomada de Gnomeregan"] = {
79227,
},
["Rugido de Neptulon."] = {
79228,
},
["Detectar Invis de Missão 1"] = {
79229,
},
["Grupo de Fase de Submarino"] = {
79230,
},
["Mudança de Fase 16: O Verne"] = {
79231,
},
["Hino de Sira'kess"] = {
79232,
},
["Aura de Ameaça de 1%"] = {
79233,
},
["Chama Grande"] = {
79235,
},
["Chama Pequena"] = {
79236,
},
["Crédito Pela Morte de Embarcar em Submarino"] = {
79237,
83107,
},
["Crédito Pela Morte de Sub-caverna"] = {
79238,
83106,
},
["Levar Passageiros da Aliança para Terra"] = {
79239,
},
["Forçar Lançamento de Levar Passageiros da Aliança para Terra"] = {
79240,
},
["Levar Passageiros da Horda para Terra"] = {
79241,
},
["Forçar Lançamento de Levar Passageiros da Horda para Terra"] = {
79242,
},
["Barragem de Fogo Antiaéreo"] = {
79247,
94069,
},
["Buscar Jogador"] = {
79248,
},
["Sandbag Visual [DND]"] = {
79252,
},
["Estado dos explosivos roubados"] = {
79253,
},
["Evocar Casa do Lu"] = {
79262,
},
["Evocar Falagrum"] = {
79263,
79762,
},
["Evocar Vulto Sombrio"] = {
79265,
79551,
79552,
167449,
},
["Impacto da Barragem de Fogo Antiaéreo"] = {
79266,
},
["Evocar Veículo de Naga Congelado"] = {
79267,
},
["Lançamento Reverso de Montaria"] = {
79269,
84682,
90326,
90428,
91550,
93647,
},
["Enviar Ping para Naga"] = {
79271,
},
["Estilhaçar Gelo de Naga"] = {
79272,
81037,
81520,
},
["Desaparecimento de Atores Veiojango"] = {
79273,
},
["Forçar Desaparecimento de Atores Veiojango"] = {
79274,
},
["Crédito de Missão: Evento Veiojango"] = {
79275,
},
["Bobó de lagostim: Criar Cobertura de Lagostim Lamacento"] = {
79276,
},
["Bobó de lagostim: Criar Lagostim Lamacento"] = {
79277,
},
["Gatilho Geral 1: Figura"] = {
79278,
79279,
},
["Gatilho Geral 2: Figura"] = {
79281,
79283,
},
["Gatilho Geral 3: Figura"] = {
79284,
79285,
},
["Gatilho Geral 4: Figura"] = {
79287,
79288,
},
["Gatilho Geral 1: Falagrum"] = {
79290,
79291,
},
["Gatilho Geral 2: Falagrum"] = {
79292,
79293,
},
["Gatilho Geral 3: Falagrum"] = {
79294,
79295,
},
["Gatilho Geral 4: Falagrum"] = {
79297,
79298,
},
["Gatilho Geral 5: Falagrum"] = {
79299,
79300,
},
["Domínio"] = {
79318,
94211,
95900,
345180,
345181,
},
["Tapa no Dragão"] = {
79320,
79321,
},
["Liberar sua Mente"] = {
79323,
98932,
145111,
145112,
},
["Picado!"] = {
79324,
},
["Visual de Congelamento de Naga"] = {
79325,
},
["Golpes Energizantes"] = {
79329,
335646,
},
["Zepelim do Garrosh Incendiado"] = {
79331,
},
["Lança-concha"] = {
79337,
},
["Cinzas Explosivas"] = {
79339,
79347,
},
["Evocar Poço Gravitacional"] = {
79340,
},
["Detectar Invis de Missão 2"] = {
79341,
},
["Aplicar Invis de Missão Zona 2"] = {
79343,
},
["Cosmético – Quebra-escudos de Mago"] = {
79344,
},
["Retirar Ver Invis de Missão 01/Aplicar Invis de Missão 02"] = {
79346,
},
["Visual de Congelamento de Naga 01"] = {
79348,
},
["Visual de Congelamento de Naga 02"] = {
79349,
},
["Visual de Congelamento de Naga 03"] = {
79350,
},
["Agarras de Força"] = {
79351,
79354,
79357,
79358,
79359,
180727,
180729,
},
["Sombra da Covardia"] = {
79353,
79355,
80963,
},
["Visgo Rastejante"] = {
79356,
},
["Summon Camera Bunny"] = {
79360,
82257,
83027,
84294,
84672,
85330,
86268,
86792,
87684,
91539,
93464,
93941,
93982,
94052,
94134,
94189,
94238,
94270,
94536,
94572,
},
["Fênix do Crepúsculo"] = {
79361,
},
["Visgo de Pele Ensebada"] = {
79362,
},
["FDA Evocar Câmera de Jogador"] = {
79363,
},
["Reverse Cast Ride Camera Bunny"] = {
79364,
},
["Montar em Câmera"] = {
79365,
},
["Estado de Portal da Água"] = {
79366,
},
["Segurando uma Bala de Canhão"] = {
79367,
134062,
},
["Teleporte de Evento de Vashj'ir"] = {
79369,
},
["Estado de Parafuso"] = {
79371,
},
["Cabeça de Sapato"] = {
79372,
},
["Motores de Zepelim Goblin - Manobra em Parafuso Liberada"] = {
79373,
},
["Efeito de Evocar Rede"] = {
79375,
},
["Rede de Morte Instantânea"] = {
79378,
},
["Trombada de Bala de Canhão"] = {
79379,
},
["Rockpool Rope Beam L"] = {
79380,
},
["Flor de Rethiel"] = {
79382,
},
["Batida Marítima"] = {
79384,
},
["Erupção Tóxica"] = {
79391,
175719,
175720,
175722,
175731,
175742,
395987,
395988,
1224114,
1296567,
},
["Controle do Ponto de Combustão do Incêndio"] = {
79392,
},
["Crescimento do Incêndio"] = {
79393,
},
["Mordida da Garoupa"] = {
79395,
},
["Aura de Queima do Incêndio"] = {
79396,
},
["Nuvem de Limo"] = {
79398,
},
["Peçonha da Escamoura"] = {
79400,
},
["Verificar Localização Válida para Incêndio"] = {
79401,
},
["Tambores Revatusco"] = {
79402,
},
["Evocação do Incêndio"] = {
79405,
},
["Perolatadura"] = {
79409,
},
["Perolatado"] = {
79410,
},
["Águas Pútridas"] = {
79411,
274991,
275014,
275051,
},
["Evocar Multibô"] = {
79412,
},
["Brilho Secreto"] = {
79413,
},
["Toque Frágil"] = {
79414,
},
["Aura de Multibô"] = {
79415,
},
["Aura de Multibô Periódico"] = {
79416,
},
["Mordida Tóxica"] = {
79417,
171658,
172377,
172378,
260307,
1216320,
1217336,
},
["Salto de Paraquedas"] = {
79418,
94154,
},
["Forçar Lançamento Evocar Multibô"] = {
79419,
},
["Desaparecimento de Poça Tóxica"] = {
79421,
},
["Crédito da Poça Tóxica ao Mestre"] = {
79422,
},
["Pancadas Ceifadoras"] = {
79423,
79425,
},
["Limpar Poça Tóxica"] = {
79424,
},
["Ímpeto Frenético"] = {
79426,
},
["Do Abismo"] = {
79427,
230227,
},
["Suporte de Paraquedas"] = {
79428,
},
["Totem de Resistência Elemental"] = {
79429,
},
["Totem de Labaredas"] = {
79431,
},
["Decolagem do Foguete"] = {
79434,
},
["Desaparecer Multibô GS-9x"] = {
79435,
},
["Acordar Golem Colheiteiro"] = {
79436,
},
["Mordelisca"] = {
79442,
87471,
124835,
},
["Passo na Areia"] = {
79443,
1243007,
},
["Batida Corporal"] = {
79448,
79449,
80180,
80184,
97198,
97199,
97252,
118650,
118651,
127342,
140199,
140202,
153395,
153686,
154175,
154785,
155747,
155962,
155984,
156892,
159646,
176738,
303687,
303689,
},
["Oferecer Ensopado de Cerro Oeste"] = {
79450,
},
["Barriga Cheia"] = {
79451,
215365,
290068,
302936,
377087,
437114,
},
["Canalização Sombria com Bolha"] = {
79452,
},
["Caneca de Peltre Enânica"] = {
79453,
},
["Expressar – Borrifo de Lava de Magorja"] = {
79461,
},
["Elixir Fantasma"] = {
79468,
80477,
},
["Frasco de Pele de Aço"] = {
79469,
80719,
92729,
105694,
},
["Frasco da Mente Dracônica"] = {
79470,
80720,
92730,
105691,
},
["Frasco dos Ventos"] = {
79471,
80721,
92725,
105689,
},
["Frasco de Força Titânica"] = {
79472,
80723,
92731,
105696,
},
["Emplastro Colante Explosivo: Visual de Esfola-pedra"] = {
79473,
},
["Elixir das Nagas"] = {
79474,
80480,
105683,
},
["Armadura Terrena"] = {
79475,
105698,
358231,
},
["Poder Vulcânico"] = {
79476,
},
["Elixir da Naja"] = {
79477,
80484,
},
["Forçar Item Lâmina da Dama Guerreira Naz'jar"] = {
79478,
},
["Golpe do Entalhador"] = {
79479,
},
["Elixir da Terra Profunda"] = {
79480,
80488,
105681,
},
["Precisão Impossível"] = {
79481,
105686,
},
["Clonar Ping de Veículo com Câmera"] = {
79485,
},
["Asas de Akil'darah"] = {
79486,
79496,
83482,
},
["Golpe Atordoante com Escudo"] = {
79487,
},
["Aplicar Invis de Missão Zona 0"] = {
79488,
},
["Detectar Invis de Missão 0"] = {
79489,
},
["Mordida Infecciosa"] = {
79490,
182338,
195303,
337945,
369818,
373581,
440996,
1270791,
},
["Clone Bunny Transform"] = {
79491,
},
["Ponto de Combustão de Evocação do Incêndio"] = {
79492,
},
["Teleport to Clone Bunny"] = {
79493,
},
["Forçar Sinalizador de Resgate"] = {
79494,
},
["Reverse Cast Teleport to Bunny"] = {
79495,
},
["Aplicar Invis de Missão Zona 3"] = {
79497,
},
["Detectar Invis de Missão 3"] = {
79498,
},
["Obtendo Alvo"] = {
79499,
79501,
88492,
229241,
},
["Controle de Akil'darah"] = {
79500,
},
["Summon Clone Bunny"] = {
79502,
},
["Expressar Conversa"] = {
79506,
375002,
},
["Poder dos Kvaldir"] = {
79507,
},
["Raio de Neptulon 00"] = {
79511,
},
["Gongo Sonante"] = {
79512,
},
["Tocha Tiki"] = {
79513,
},
["Mudança de Fase 19: Brecha Abissal"] = {
79514,
},
["Perna Quebrada"] = {
79517,
122786,
123500,
163685,
},
["Pavor Subjugador"] = {
79518,
83229,
308100,
308101,
308192,
},
["Raio de Naz'jar 00"] = {
79519,
},
["Mira Kearnen"] = {
79520,
},
["Ataque de Neptulon com Colisão de Sombras"] = {
79521,
},
["Efeito Secundário de Fogo de Francoatirador"] = {
79522,
},
["Fogo de Francoatirador"] = {
79523,
},
["Corpo Corrompido (Próprio)"] = {
79527,
79898,
},
["Aplicar Invis de Missão Mágica de Zona"] = {
79531,
},
["Visual de Dispersão"] = {
79532,
},
["Visual de Bomba de Dispersão"] = {
79533,
},
["Crédito de Missão: 26290"] = {
79534,
},
["Efeito de Feitiço Neptulon v Naz'jar"] = {
79535,
},
["Corda Estranguladora"] = {
79537,
},
["Lançamento Reverso de Montaria Naga"] = {
79538,
},
["Sobrecarga Psiônica"] = {
79544,
},
["Inspeção"] = {
79545,
248712,
333717,
367384,
372637,
373505,
373506,
373507,
373508,
389418,
414269,
414276,
425209,
},
["Ataque Âncora!"] = {
79546,
},
["Corda da Âncora"] = {
79547,
},
["Evocar Âncora"] = {
79548,
},
["Aplicar Invis de Missão Masmorra Conjunto 2.0"] = {
79549,
},
["Detectar Invis de Missão Masmorra Conjunto 2.0"] = {
79550,
},
["Pavilhão da Irmandade"] = {
79553,
},
["Peixada"] = {
79554,
115040,
131702,
302358,
},
["Desaparecimento de Vulto Sombrio"] = {
79555,
},
["Arremesso de Peixe"] = {
79556,
216486,
225322,
368413,
},
["Aura de Evocação de Cancelar Figura Sombria"] = {
79557,
},
["Bioluminescência"] = {
79558,
128094,
276896,
276913,
277449,
292133,
292200,
292426,
295260,
301968,
},
["Luz Luxescala"] = {
79559,
},
["Mordida Esmagadora"] = {
79560,
80362,
80604,
123918,
131226,
147430,
153697,
186189,
195105,
206795,
312542,
343722,
393411,
},
["Fervor Sangrento"] = {
79561,
131150,
268604,
268605,
378063,
1247193,
},
["Bola de Fogo Crepuscular"] = {
79564,
100015,
105555,
105556,
294222,
},
["Disciplina"] = {
79568,
148462,
199704,
419835,
419839,
419852,
420561,
},
["Demolidor Ausente"] = {
79569,
},
["Sinal para o Demolidor Capturado"] = {
79570,
},
["Lança"] = {
79572,
191903,
192021,
271882,
359233,
359257,
361324,
368951,
369351,
374859,
398860,
398887,
},
["Bufada Furiosa"] = {
79581,
},
["Barreira"] = {
79582,
170146,
170150,
170663,
170665,
231705,
254866,
257318,
286103,
286104,
286163,
300531,
300532,
313319,
372821,
373018,
376458,
417319,
424108,
1226439,
1229008,
1229016,
1249573,
1319315,
1319322,
},
["Chamado da Serpente"] = {
79585,
110688,
1300746,
1300747,
1300748,
1300749,
1300751,
1304012,
1304269,
1304270,
1304271,
1308371,
1308465,
1308466,
1311056,
1315270,
1315353,
1315541,
1315805,
},
["Visão do Passado"] = {
79586,
79620,
411387,
},
["Visão do Passado (Aura de Montaria)"] = {
79587,
},
["Criar Cobertura de Aranito Espocante"] = {
79588,
},
["Teleportar para a Entrada das Minas Mortas"] = {
79590,
},
["Criar Aranito Espocante"] = {
79591,
},
["Evocar Ajudante"] = {
79593,
79594,
79595,
79596,
79597,
79598,
79599,
79600,
79601,
79602,
79603,
107924,
117782,
143601,
153724,
156647,
159584,
178622,
203387,
203391,
203426,
203431,
203432,
203434,
203435,
216120,
259084,
259085,
259086,
259087,
272652,
274905,
274907,
275255,
294659,
294662,
298535,
298536,
312338,
312339,
314013,
339559,
450464,
464086,
1227416,
1230110,
},
["Evocação de Submarino - Aliança"] = {
79605,
},
["Borrifo Peçonhento"] = {
79607,
126227,
1289620,
1289622,
1289623,
1300576,
1303316,
1303318,
1303319,
},
["Intro de Submarino"] = {
79612,
},
["Ignição Explosiva"] = {
79617,
98839,
98972,
117828,
1217359,
},
["Gerador de Energia"] = {
79624,
79626,
79628,
79629,
233855,
470071,
470072,
470073,
470074,
470075,
},
["Peçonha Necrossangue"] = {
79625,
80479,
},
["Ímpeto de Draconídeo"] = {
79630,
},
["Velocidade Potente"] = {
79632,
105684,
},
["Agilidade de Tol'vir"] = {
79633,
},
["Força do Golem"] = {
79634,
105706,
},
["Elixir do Mestre"] = {
79635,
80497,
105688,
},
["Sem Queda de Pluma"] = {
79636,
},
["Força Melhorada"] = {
79638,
},
["Agilidade Melhorada"] = {
79639,
},
["Intelecto Melhorado"] = {
79640,
},
["Evocação de Submarino - Horda"] = {
79641,
},
["Teleportar Veículo com Câmera da Aliança"] = {
79642,
82258,
},
["Mount Camera Bunny"] = {
79644,
},
["Summon Submarine Camera Bunny"] = {
79647,
},
["Um Raptinho Batecauda: Evocar Filhote Recrutador"] = {
79648,
},
["Teleportar para Sub"] = {
79649,
},
["Um Raptinho Batecauda: Aura Guardiã de Filhote"] = {
79651,
},
["Forçar Jogador a Evocar Câmera"] = {
79652,
},
["Criar Mapa"] = {
79653,
},
["Um Raptinho Batecauda: Aura Periódica"] = {
79656,
},
["Falar com Espírito Caído"] = {
79657,
79658,
79699,
79700,
},
["Um Raptinho Batecauda: Abordar Carne de Murloc"] = {
79659,
},
["Um Raptinho Batecauda: Ataca Murloc"] = {
79660,
},
["Um Raptinho Batecauda: Crédito pela Morte de Comer Murloc"] = {
79661,
},
["Um Raptinho Batecauda: Aura de Visual de Comer Murloc"] = {
79662,
},
["Evocar Capitão Miguel Mantoforte"] = {
79663,
},
["Evocar Horatio Laine"] = {
79664,
},
["Evocar Esperança Saldanha"] = {
79665,
},
["Evocar Investigador de Ventobravo 01"] = {
79666,
},
["Evocar Investigador de Ventobravo 02"] = {
79667,
},
["Evocar Capitão Danuvin"] = {
79668,
},
["Evocar Batedor Galiaan"] = {
79669,
},
["Evocar Rosnarrasga"] = {
79670,
},
["Desaparecimento de Atores ROB"] = {
79672,
},
["Bolhas Submarinas"] = {
79676,
},
["Atualiza Mudança de Fase (Jogador)"] = {
79677,
},
["Um Raptinho Batecauda: Visual de Troll com Crânio na Boca"] = {
79678,
},
["Evocar Todos os Atores"] = {
79679,
},
["Executar Conjunto de Ações"] = {
79680,
},
["A Lashtail Hatchling: Skull Bunny Calls Players"] = {
79681,
},
["Controlar Ajudante"] = {
79682,
93321,
93322,
},
["Um Raptinho Batecauda: Abordar Pilha de Crânios"] = {
79685,
},
["Um Raptinho Batecauda: Visual de Troll com Crânio na Boca (Aparecimento)"] = {
79686,
},
["Laçada de Elemêntio"] = {
79688,
},
["Passivo de Túnel"] = {
79690,
82786,
84862,
},
["Ativar explosões dos barris de pólvora"] = {
79695,
},
["Um Raptinho Batecauda: Abordar Fetiche Enterrado (H)"] = {
79696,
},
["Ver Fortaleza Jubafria Invis"] = {
79701,
},
["Um Raptinho Batecauda: Visual de Fetiche na Boca (H)"] = {
79702,
},
["Aparecimento de Fumaça (Guardião das Sombras Défias)"] = {
79705,
},
["Um Raptinho Batecauda: Visual de Cavar"] = {
79706,
},
["Evocar Guardião das Sombras Défias"] = {
79708,
79712,
},
["Transformação de Vanessa"] = {
79709,
},
["Aniquilador Arcano"] = {
79710,
},
["Intro Pré-submarino"] = {
79713,
},
["Um Raptinho Batecauda: Criar Fetiche (H)"] = {
79714,
},
["Proclamação da Harmonia Telúrica"] = {
79715,
},
["Localizar"] = {
79719,
208197,
},
["Saltar da Jaula"] = {
79720,
},
["Amarrar os Mocinhos"] = {
79723,
79795,
},
["Amarrado"] = {
79724,
167469,
171967,
181555,
214139,
248932,
250699,
254203,
254963,
256441,
262096,
268975,
275757,
275758,
284671,
305504,
372280,
429628,
},
["Prisão Sombria de Segurança Máxima"] = {
79725,
},
["Um Raptinho Batecauda: Abordar Rosto de Gan'zulah"] = {
79734,
},
["Energia Convertida"] = {
79735,
},
["Crédito de Terraguarda Aliviado"] = {
79736,
},
["Ejeção Genérica de Todos os Passageiros - Sempre Permitir"] = {
79737,
},
["Rosnarrasga Transforma Humano"] = {
79745,
},
["Destruir Mecanotanque"] = {
79751,
},
["Goblin Pendurado em Alguma Coisa"] = {
79752,
},
["Vanessa VanCleef Gatilhopróprio"] = {
79755,
},
["Goblin Carregando um Caixote Metálico"] = {
79756,
},
["Gatilho de Gigante Cambaleante"] = {
79757,
},
["Crédito de Missão: Evento Final Défias"] = {
79758,
},
["Evocar Helix"] = {
79763,
},
["Gigante Cambaleante"] = {
79764,
},
["Sangrelorde Mandokir: Atitude de Mandokir"] = {
79769,
},
["Sangrelorde Mandokir: Atitude de Nimboya"] = {
79770,
},
["Evocar Sentinela Terraguarda"] = {
79775,
},
["Canhão Pesado"] = {
79776,
79777,
458048,
458050,
458854,
},
["Gatilho de Arremesso de Tocha"] = {
79779,
},
["Cosmético – Explosão de Caldeirão"] = {
79780,
},
["Sentinela Cega"] = {
79781,
},
["Orbe da Corrupção"] = {
79782,
227903,
227906,
227920,
227921,
227926,
227930,
227938,
227939,
228382,
228592,
228593,
229119,
231180,
232497,
234637,
265677,
265783,
267234,
267239,
267334,
},
["Sangrelorde Mandokir: Evocar Mandokir Correndo (H)"] = {
79783,
},
["Um Raptinho Batecauda: Evocar Filhote (Mandokir)"] = {
79784,
},
["Gatilho Geral: 1 Miguel"] = {
79785,
},
["Gatilho Geral: 1 Esperança"] = {
79786,
},
["Gatilho Geral: 1 Rosnarrasga"] = {
79787,
},
["Gatilho Geral: 1 Horatio"] = {
79788,
},
["Gatilho Geral: 10 Guardiãs da Sombra"] = {
79789,
},
["Gatilho Geral: 2 Miguel"] = {
79790,
},
["Gatilho Geral: 10 Helix"] = {
79791,
},
["Gatilho Geral: 10 Rosnarrasga"] = {
79792,
},
["Gatilho Geral: 10 Falagrum"] = {
79793,
},
["Gatilho Geral: 10 Esperança"] = {
79794,
},
["Engasgo de Monorokk"] = {
79796,
},
["Raio de Laçada de Elemêntio"] = {
79798,
},
["Salto de Monorokk"] = {
79799,
},
["Giro de Atordoamento de Gigante Cambaleante"] = {
79800,
},
["Ongolongo – Visual de Corrente"] = {
79806,
79807,
},
["Incêndio Início"] = {
79813,
},
["Visão da Mente de Zul'Gurub"] = {
79821,
},
["Evocar Cogumelo Instável"] = {
79825,
},
["[DND] War Harness Visual 03"] = {
79827,
},
["Investida Feral - Felino"] = {
79830,
},
["[DND] War Harness Visual 02"] = {
79832,
},
["Ver raptor: Evocar Raptor"] = {
79834,
},
["Concha Embebida em Veneno"] = {
79835,
},
["Correntes Mestiças"] = {
79836,
85866,
},
["Engraxar Sapato"] = {
79837,
192930,
},
["Ver raptor: Evocar Mandokir"] = {
79838,
},
["Ver raptor: Forçar Lançamento de Evocar Mandokir"] = {
79839,
},
["Endurecer"] = {
79840,
270444,
378420,
381721,
1218053,
1227478,
1248317,
1270890,
},
["Goblin Segurando uma Rebitadeira"] = {
79841,
},
["Crédito de Impor Confronto"] = {
79843,
},
["Goblin Usando uma Rebitadeira"] = {
79844,
},
["Ver raptor: Teleportar para Dentro"] = {
79845,
},
["Ver raptor: Forçar Lançamento de Teleportar para Fora"] = {
79861,
},
["Fase 20 para Normal"] = {
79867,
},
["Ongolongo Arrebenta!"] = {
79875,
},
["Condutor de Raios"] = {
79888,
79889,
},
["Escudo Instável"] = {
79900,
79910,
},
["Choque Estático"] = {
79908,
79911,
79912,
84546,
84547,
84553,
84554,
84555,
84556,
87873,
93267,
107099,
135680,
135695,
135703,
136813,
151681,
151683,
151684,
161204,
161205,
204655,
204656,
204657,
255830,
255831,
263257,
284118,
300492,
366538,
375653,
375715,
381614,
467297,
471089,
1280960,
},
["Carregando uma Rebimboca"] = {
79919,
},
["Vida Compartilhada"] = {
79920,
114711,
115667,
115729,
117189,
117190,
144224,
144225,
161041,
161042,
167090,
167091,
167093,
167094,
172386,
172387,
172450,
172452,
173769,
173770,
173771,
173772,
185508,
185524,
185525,
185534,
185535,
186366,
212403,
212404,
228748,
228750,
229009,
229010,
235215,
235216,
235878,
235879,
236963,
236964,
245260,
245261,
248884,
248885,
282895,
282896,
309723,
335927,
365991,
365995,
365997,
370200,
370201,
420088,
467056,
467057,
470653,
470654,
},
["Revistar Ramatorpe"] = {
79929,
},
["Crédito pela derrota de Esmagrenagem"] = {
79931,
},
["Cosmético – Teste de Canalização de Raio Elétrico de Geodomo 06"] = {
79935,
},
["Acertar Makaxêra"] = {
79936,
},
["Evocar Rebimboca"] = {
79948,
},
["Ser raptor: Evocar Raptor 1"] = {
79952,
},
["Ser raptor: Forçar Lançamento de Teleportar para Dentro (Mestre)"] = {
79953,
},
["Vínculo Anímico"] = {
79957,
108415,
108446,
108447,
150297,
186144,
190614,
203409,
203436,
244051,
249929,
281541,
281542,
},
["Selo da Retidão"] = {
79962,
81454,
130433,
130434,
283682,
343110,
343111,
},
["Aura de Concentração"] = {
79963,
81455,
317920,
344220,
},
["Selo da Verdade"] = {
79972,
165745,
},
["Controle Mental de Zul'Gurub"] = {
79975,
},
["Evocar Elemental Terraguarda"] = {
79983,
},
["Caixa-de-céu do Morro da Sentinela"] = {
80005,
},
["Evocar Elementalista Terraguarda (Reportando-se)"] = {
80008,
},
["Embebido em Veneno"] = {
80011,
},
["Tiro Quimérico - Serpente"] = {
80013,
},
["Expungir Veneno"] = {
80014,
},
["Dando Bronca"] = {
80017,
},
["Comer Rede"] = {
80022,
},
["Tecnologia Sangrenta"] = {
80028,
466860,
1215218,
1218318,
1229338,
},
["Corte Flamejante"] = {
80031,
},
["Raiva Vingativa"] = {
80035,
327155,
},
["Erupção de Magma"] = {
80038,
80039,
80052,
150764,
150776,
150777,
150783,
150784,
162296,
162297,
162340,
375890,
383061,
389357,
389366,
389368,
389390,
389725,
392019,
395349,
426778,
426782,
445048,
},
["Terra Trêmula"] = {
80040,
92788,
192297,
264867,
276684,
318836,
322788,
1220973,
1221160,
1247035,
},
["Acender Fogueira das Carrancas"] = {
80046,
},
["Soltar Crânio"] = {
80049,
},
["Protocolo de Veneno"] = {
80053,
80085,
},
["Estouro Crepuscular"] = {
80058,
106415,
},
["Geodomo - Evento do Mornorokk - Encadeado"] = {
80069,
},
["Fogos de Artifício Roxos"] = {
80070,
202702,
},
["Fogos de Artifício de Centelhas Vermelhas (Não Lançar)"] = {
80072,
},
["Impacto do Ciclone de Ossos"] = {
80073,
},
["Rede de Tramaférrea"] = {
80074,
},
["Roubar Comida de Raptor"] = {
80080,
},
["Ser raptor: Criar Galho em Chamas"] = {
80083,
},
["Bomba de Veneno"] = {
80086,
80089,
80092,
124201,
124205,
124777,
124778,
124787,
192660,
255544,
255545,
255546,
266129,
266142,
266144,
303382,
303384,
340564,
340565,
340566,
419666,
1257178,
1257271,
1257272,
1257273,
},
["Jogar Dado 01"] = {
80087,
},
["Teleportar para Caverna Rocha Negra"] = {
80088,
80090,
},
["Jogar Dado 02"] = {
80091,
},
["Poça de Veneno"] = {
80095,
80097,
96796,
107114,
160347,
295360,
1222484,
},
["Canhão Mekkatorque"] = {
80098,
},
["[DND] Yell"] = {
80099,
80100,
80104,
80105,
80106,
},
["Mirar"] = {
80101,
80147,
80197,
105285,
142948,
144759,
},
["[DND] Ping Mekkatorque"] = {
80107,
},
["Galho em Chamas"] = {
80108,
},
["Exagerando"] = {
80109,
91951,
},
["Mísseis Mekkatorque"] = {
80110,
},
["Ser raptor: Criar Crânio Gurubashi"] = {
80111,
},
["Corrente de Pedrisco, Mão Esquerda"] = {
80112,
},
["Corrente de Pedrisco, Mão Direita"] = {
80113,
},
["Crânio Gurubashi"] = {
80114,
},
["Raio Mekkatorque"] = {
80115,
80148,
80165,
80172,
},
["Corrente de Pedrisco, Principal"] = {
80116,
},
["Ser raptor: Teleportar em 1"] = {
80119,
},
["Ser raptor: Teleportar em 2"] = {
80120,
},
["Ser raptor: Teleportar em 3"] = {
80121,
},
["Ser raptor: Teleportar em 4"] = {
80122,
},
["Ser raptor: Evocar Raptor 2"] = {
80123,
},
["Ser raptor: Evocar Raptor 3"] = {
80124,
},
["Ser raptor: Evocar Raptor 4"] = {
80125,
},
["Goblin Carregando um Caixote da Horda"] = {
80126,
},
["Ser raptor: Teleportar para Dentro (Mestre)"] = {
80131,
},
["Escuridão Livre"] = {
80132,
},
["Garra Perfurante"] = {
80145,
80155,
172650,
},
["Bomba Química"] = {
80157,
80159,
463829,
463830,
},
["Perdendo o Equilíbrio"] = {
80160,
152556,
},
["Nuvem Química"] = {
80161,
80162,
80163,
80164,
},
["Cosmetic – Zap!"] = {
80170,
},
["Cosmetic – Zap! Right Hand"] = {
80171,
},
["Incêndio no Vinhedo"] = {
80175,
80187,
},
["Estado de Expressão Atordoamento (metade da velocidade)"] = {
80181,
105358,
},
["Agro aos alvos próximos"] = {
80189,
80196,
82390,
82391,
},
["Ser raptor: Jindo Blast 2"] = {
80191,
},
["Ser raptor: Jindo Blast 3"] = {
80192,
},
["Ser raptor: Guiar Veículo Assento 2"] = {
80193,
},
["Ser raptor: Guiar Veículo Assento 3"] = {
80194,
},
["Mangueira d'Água"] = {
80198,
430811,
430816,
430820,
432079,
},
["Borrifar Água"] = {
80199,
80208,
96028,
96029,
140814,
189827,
189828,
},
["Mirando Raio"] = {
80201,
},
["Patada Furiosa"] = {
80206,
80340,
100875,
122735,
164634,
},
["Bolsa de Comida para Raptor"] = {
80210,
},
["Teleporte Temporário"] = {
80211,
128798,
301063,
},
["Lufada de Poeira"] = {
80215,
},
["Autossilêncio"] = {
80217,
},
["Missão Fase 2"] = {
80219,
},
["Dano Mekkatorque!"] = {
80220,
},
["Abater"] = {
80221,
80222,
138413,
138414,
220986,
220987,
1245453,
1245455,
},
["Vapor"] = {
80223,
172087,
290554,
391237,
391238,
},
["Aura de Intro da Fase 2"] = {
80224,
411082,
},
["Gatilho Periódico de Aura de Fase (2)"] = {
80225,
},
["Aura Guardiã de Balão de Ar do Sambino"] = {
80226,
},
["Corda de Arrastar Naga Morta"] = {
80227,
},
["Rapidez Demoníaca"] = {
80228,
80229,
},
["Trompa dos Anciãos"] = {
80230,
},
["Táxi - Do Penhasco do Trovão para Orgrimmar"] = {
80231,
},
["Transmutar: Diamante Umbraspírito"] = {
80237,
},
["Repulsão Tentacular (H)"] = {
80241,
},
["Evocar Hipogrifo de Plumaluna"] = {
80242,
},
["Transmutar: Vero-ouro"] = {
80243,
},
["Transmutar: Barra de Pírio"] = {
80244,
},
["Transmutar: Rubi Infernal"] = {
80245,
},
["Transmutar: Safira Oceânica"] = {
80246,
},
["Transmutar: Âmbar Raro"] = {
80247,
},
["Transmutar: Olho-de-demônio"] = {
80248,
},
["Jogador Lança Tentáculo Evocar HORDA"] = {
80249,
},
["Transmutar: Topázio Incandescente"] = {
80250,
},
["Transmutar: Esmeralda Onírica"] = {
80251,
},
["Evocar Tentáculo HORDA"] = {
80253,
},
["Ache meu tentáculo HORDA"] = {
80254,
},
["Teleporte: Geodomo"] = {
80256,
80262,
},
["Tentáculo versus Turgore"] = {
80257,
},
["Cavalgar Tentáculo A HORDA"] = {
80258,
},
["Tentáculo versus Kurzel"] = {
80259,
},
["Cavalgar Tentáculo B HORDA"] = {
80260,
},
["Batida com Tentáculo HORDA"] = {
80261,
},
["Poção para Achar Tesouros"] = {
80263,
80726,
},
["Poção de Ilusão"] = {
80265,
80269,
},
["Camuflagem de Talrendis"] = {
80266,
},
["Repulsão Tentacular HORDA"] = {
80267,
},
["Saltar da Ponte"] = {
80273,
},
["Cosmético – Troll Falando"] = {
80274,
},
["A chave mestra: Criar Tesouro Mosh'Ogg Aberto"] = {
80277,
},
["Saltar da Plataforma"] = {
80300,
},
["Saltar sobre Karsh"] = {
80303,
},
["Saltar sobre Grupos de Perfuradores"] = {
80305,
},
["Saltar em Obsidius"] = {
80320,
},
["Guiar Veículo Draco"] = {
80343,
103989,
},
["Seta de Fogo Vil"] = {
80344,
104318,
138747,
150688,
191434,
247423,
334591,
464893,
1296875,
},
["Arrebentar Corrente"] = {
80351,
},
["Gatilho de Proteção de Passagem de Bombardeio"] = {
80364,
},
["Efeito de Proteção de Passagem de Bombardeio"] = {
80366,
},
["Eliminar Poder da Linhagem"] = {
80373,
},
["Estado do Lançador Pessoal Super Seguro"] = {
80381,
},
["Ensopado do Borra-botas"] = {
80384,
},
["Estilhaçar Drusa de Cristal de Jade"] = {
80389,
},
["Inspecionar Canhoneiro Assassinado"] = {
80393,
},
["Transformação do Escavador Evocado"] = {
80407,
},
["Criar Emplastro Colante Explosivo"] = {
80410,
},
["Evocar Vesperguarda do Crepúsculo"] = {
80412,
},
["Emplastro Colante Explosivo"] = {
80413,
},
["Transformar Óculos de Tock Molavivaz"] = {
80414,
},
["Maravilha cura-ativa: Visual de Emplastro Colante Explosivo"] = {
80417,
},
["Imunidade"] = {
80418,
255716,
330780,
1224583,
1311574,
1311637,
},
["Forçar Lançamento da Ameaça do Carniçal"] = {
80434,
},
["Inspecionar Concha Fragmentada"] = {
80436,
},
["Tem coisas que só o Arauto da Terra faz por você: Aceitar Missão"] = {
80439,
},
["Tem coisas que só o Arauto da Terra faz por você: Reevocar Sílex Rochamanto"] = {
80441,
},
["Sílex Rochamanto"] = {
80442,
},
["Inspecionar Capitão Esmaga-crânios"] = {
80446,
},
["Sondar"] = {
80451,
261856,
},
["Compósito de Cristal de Jade"] = {
80462,
},
["Quando Expressar /aceno para Carneiro Roubado"] = {
80464,
},
["Morte Instantânea"] = {
80468,
99316,
101333,
102133,
118443,
190345,
195625,
213303,
233218,
419503,
420645,
456976,
1228328,
1290726,
},
["Ritual de Shadra"] = {
80469,
},
["Canalização Trança Branca"] = {
80470,
83481,
},
["Poção de Força"] = {
80471,
},
["Tônico de Vida"] = {
80473,
},
["Shadra Retalhada – Visual de Gosma Verde"] = {
80474,
},
["Marca do Pata Molhada"] = {
80475,
},
["Explosão (Tempo de Lançamento)"] = {
80476,
},
["Poção Terrena"] = {
80478,
},
["Poção Vulcânica"] = {
80481,
},
["Poção de Foco"] = {
80482,
},
["Canalizar Colher Bruma Branca"] = {
80485,
},
["Canalizar Expelir Bruma Branca"] = {
80489,
},
["Poção Potente de Rejuvenescimento"] = {
80490,
},
["Elixir da Precisão Impossível"] = {
80491,
},
["Elixir Prismático"] = {
80492,
105687,
134873,
},
["Elixir da Velocidade Potente"] = {
80493,
},
["Poção Mítica de Mana"] = {
80494,
},
["Poção dos Tol'vir"] = {
80495,
},
["Poção de Sangue de Golem"] = {
80496,
},
["Poção Mítica de Cura"] = {
80498,
},
["Wild Frog!"] = {
80499,
},
["Pedra da Vida do Alquimista"] = {
80508,
},
["Lançar Sujeira"] = {
80512,
83012,
104717,
372486,
},
["Triturar"] = {
80513,
189287,
295356,
301999,
302001,
},
["Frenesi Imortal"] = {
80514,
80515,
88616,
},
["Tentáculo versus Samir (H)"] = {
80516,
},
["Tentáculo versus Adarrah (H)"] = {
80517,
},
["Tentáculo versus Mack (H)"] = {
80518,
},
["Cavalgar Tentáculo D (H)"] = {
80519,
},
["Cavalgar Tentáculo E (H)"] = {
80520,
},
["Cavalgar Tentáculo F (H)"] = {
80521,
},
["Dirigir Bêbado"] = {
80523,
},
["Evocar Composto de Cristal de Jade"] = {
80524,
},
["Aura de Exclusão do Cabeça-de-martelo Oceânico"] = {
80526,
},
["Ser raptor: Alertar Troll"] = {
80528,
},
["Ser raptor: Aggro Troll"] = {
80529,
},
["Ser raptor: Aura de Ameaça"] = {
80530,
},
["Contagem Regressiva para a Explosão Gnômica"] = {
80531,
},
["Perfuração de Armadura"] = {
80532,
},
["Ser raptor: Invisibilidade do Jogador"] = {
80533,
},
["Isca de Verme"] = {
80534,
1250067,
1250232,
},
["Cosmético – Moscaandarparatrás"] = {
80545,
},
["Impacto de Bile"] = {
80546,
},
["Anotações do Designer"] = {
80554,
80556,
80558,
},
["Gume Flamejante"] = {
80561,
},
["Evocar Contaminação Vivente"] = {
80562,
},
["Ruptura da Terra"] = {
80563,
},
["Táxi – Ruína do Martelo até Revansabre"] = {
80568,
},
["Imitar"] = {
80569,
80570,
420814,
446885,
},
["Visual do Espelho do Névoa Mental"] = {
80581,
80582,
80583,
},
["Poeira de Base de Kor"] = {
80584,
},
["Rajada Gume Pétreo"] = {
80586,
80590,
},
["Trombar e Arrebentar"] = {
80597,
},
["Evocar Desafiante de Gurubashi"] = {
80598,
82594,
},
["Rolando e Trolando – Ah, Sou um Barril"] = {
80599,
},
["Pisada Flamejante"] = {
80600,
81064,
99530,
100156,
205828,
205829,
404203,
404208,
404223,
425045,
},
["Desafio de Gurubashi: Determinar Modelo de Feitiço"] = {
80603,
},
["Cutilada Maligna"] = {
80606,
},
["Andar entre as Chamas"] = {
80607,
},
["Deslizando n'Água"] = {
80610,
},
["Visual Fantasma Azul"] = {
80611,
},
["Pisada Esmagadora"] = {
80613,
126232,
131046,
139378,
166032,
182866,
182868,
218305,
224440,
224513,
228388,
232202,
232203,
254877,
329909,
343072,
372701,
393876,
395402,
395404,
395407,
417945,
1230619,
1230621,
1230634,
1231887,
1231890,
1231893,
},
["Bandeira de Desafio de Gurubashi"] = {
80614,
},
["Filetar Tamboril-real"] = {
80615,
},
["Ácido Muriático"] = {
80616,
},
["Varredura Colossal"] = {
80618,
},
["Expelir Bruma Branca"] = {
80619,
},
["Colher Bruma Branca"] = {
80620,
},
["Poder Roubado"] = {
80627,
211529,
211530,
211583,
211592,
214936,
241010,
273680,
363609,
363611,
387602,
387603,
387604,
387605,
448305,
},
["Grifo Acelerante do Brazie"] = {
80628,
},
["Aceleração da Montaria Voadora"] = {
80629,
},
["Batida com Tentáculo 01 HORDA"] = {
80630,
},
["Coração de Pedra"] = {
80631,
149942,
199227,
199230,
199233,
225947,
281208,
281209,
281210,
1253322,
},
["Guiar Veículo da Vanguarda"] = {
80632,
},
["Crédito de Mor'norokk"] = {
80633,
},
["Fingido"] = {
80636,
},
["Toque Calcinante"] = {
80638,
259829,
269644,
304820,
402824,
404694,
404703,
},
["Dentro das Forjas"] = {
80640,
},
["Aljava do Keeshan"] = {
80642,
},
["Estalactite"] = {
80643,
80647,
80650,
80654,
80656,
81027,
81028,
81035,
133360,
133385,
133387,
133388,
133572,
133638,
238027,
238302,
451892,
1233017,
1233018,
1233019,
1233020,
1233021,
1233022,
},
["Sangue Pétreo"] = {
80655,
280475,
1240171,
1240227,
1332071,
},
["Táxi Bicoafiado – Acampamento para Jintha'Alor"] = {
80657,
},
["Estandarte do Petrarca"] = {
80658,
},
["Ácido Pontajaspe"] = {
80659,
80660,
},
["Bênção do Petrarca: Visual do Estandarte do Petrarca"] = {
80664,
},
["Aura Guardiã de Cascalho"] = {
80666,
92613,
},
["Aura de Evocação de Cascalho"] = {
80667,
},
["Bênção do Petrarca"] = {
80668,
},
["Bênção do Petrarca: Estandarte Bate no Chão"] = {
80669,
},
["Bênção do Petrarca: Estandarte do Petrarca - Cobertura"] = {
80670,
},
["Apply Quest Invis Zone 2"] = {
80671,
80697,
80699,
83738,
89276,
90827,
92286,
},
["Detect: Quest Invis Zone 2"] = {
80672,
80696,
83739,
89277,
91068,
92287,
},
["Crédito de Missão Reserva da Dama Guerreira"] = {
80674,
},
["Reagente de Avalanche"] = {
80675,
},
["Submerge Bunny Phase - Horde"] = {
80677,
},
["Evocar Corta-cristal Pontajaspe"] = {
80678,
},
["Submerge Bunny Entrance - Master"] = {
80679,
},
["Crédito de Evento Cristal de Pedregulho"] = {
80680,
},
["Forçar Lançamento de Evocar Corta-cristal Pontajaspe"] = {
80686,
},
["Enviar Efeito de Evocação de Naga HORDA"] = {
80687,
},
["Script de Evento de Naga"] = {
80688,
},
["Bicovento"] = {
80690,
84071,
218230,
},
["Enviar Ping para Passageiros"] = {
80691,
},
["Escada de Corda - Bombordo - Forçar Lançamento"] = {
80692,
},
["Escada de Corda - Bombordo"] = {
80693,
},
["Evocar Transporte de Costa"] = {
80700,
},
["Sangue por toda parte"] = {
80701,
},
["Controlar Gorjala"] = {
80702,
80704,
},
["Geodomo - Evento do Interrogatório - Encadeada"] = {
80706,
},
["Desaparecimento de Gorjala"] = {
80707,
},
["Evocar Serviçais do Vento"] = {
80708,
80709,
80710,
80711,
80712,
},
["Forçar Lançamento Serviçais do Vento"] = {
80713,
80714,
},
["Forçar Lançamento – Transporte de Costa"] = {
80717,
},
["Peso da Coroa"] = {
80718,
80722,
},
["Poção do Geodomo"] = {
80725,
},
["Pena de Morte"] = {
80727,
80728,
80729,
80736,
80738,
85176,
127314,
127324,
163250,
280483,
280484,
280486,
280492,
343527,
348619,
356759,
356766,
386579,
386581,
386593,
386594,
386595,
386596,
386597,
386598,
387113,
387200,
387212,
403607,
403608,
404745,
406919,
1234189,
1248983,
1248985,
1248994,
1249008,
1249024,
1249066,
1249067,
1249122,
1249123,
1249127,
1250839,
1260251,
1276368,
1276386,
1280159,
1283763,
},
["Ilustre Grão-mestre Alquimista"] = {
80732,
105208,
},
["Segurando um Remo"] = {
80733,
81534,
},
["Evocar Transporte de Navios"] = {
80737,
},
["Erguer Pedregulho Enorme"] = {
80739,
},
["Teleport"] = {
80740,
80741,
280783,
280796,
280805,
280814,
280819,
280822,
281616,
282064,
284790,
286091,
286092,
286731,
299694,
344236,
},
["Forçar Lançamento – Transporte de Navios"] = {
80742,
},
["Bomba Digestiva do Orgus"] = {
80746,
},
["Decolagem na Foguetovia"] = {
80749,
97256,
},
["Evocar Transporte da Foguetovia"] = {
80751,
80793,
80822,
80840,
80865,
80866,
80867,
80896,
80897,
80898,
80899,
80900,
80901,
80902,
80903,
80904,
80905,
80906,
80907,
80908,
},
["Aura de Partida, Mudança de Org"] = {
80752,
},
["Queimar Shadra"] = {
80753,
},
["Morte do Bartolomeu"] = {
80754,
},
["Retalhar Shadra"] = {
80755,
},
["Morte Instantânea de Chaveforte"] = {
80756,
},
["Desmontar Alvo"] = {
80757,
85894,
},
["Bolo Formigueiro de Cerro Oeste"] = {
80760,
},
["Ritual de sangue"] = {
80761,
136374,
136376,
158079,
159724,
165663,
180486,
187299,
187395,
187410,
},
["Espírito de Forjaversa"] = {
80762,
},
["Espírito de Marretalho"] = {
80763,
},
["Espírito de Magmacarpo"] = {
80764,
},
["Espírito de Thaurissan"] = {
80766,
},
["Espírito de Ferrastro"] = {
80767,
},
["Espírito de Furiadastra"] = {
80768,
},
["Espírito de Umbraforja"] = {
80769,
},
["Espírito de Rutílio"] = {
80770,
},
["Aura de Partida, Extremo Sul"] = {
80774,
},
["Aura de Partida, Mudança de Gallywix"] = {
80775,
},
["Aura de Partida, Mudança Norte"] = {
80777,
},
["Aura de Partida, Extremo Norte"] = {
80779,
},
["Alimentar Bicavalha Adestrado"] = {
80782,
},
["[DND] Summon Technician"] = {
80783,
80823,
},
["Moedor de pedra!: Evocar Miracristal Mortal"] = {
80784,
},
["Evocar o Negociador"] = {
80786,
},
["Escoltando o Negociador"] = {
80788,
},
["Asas de Hir'eek"] = {
80789,
},
["Forçar Jogador a Evocar Negociador"] = {
80790,
},
["Negócios obscuros: Montar em Morcego"] = {
80791,
},
["Negócios obscuros: Lançamento Reverso de Montar em Morcego"] = {
80792,
},
["Reduzir Velocidade"] = {
80795,
},
["Forçar Lançamento de Aceleração"] = {
80796,
},
["Generic Quest Invisibility 5"] = {
80797,
},
["Fissura de Lava"] = {
80798,
80803,
},
["Forçar Lançamento de Reduzir Velocidade"] = {
80799,
},
["Poça de Lava"] = {
80801,
90391,
90406,
93519,
93547,
93682,
93721,
94340,
98378,
98712,
123967,
145621,
145622,
153523,
229402,
370034,
370036,
370042,
370049,
393562,
393563,
396748,
449337,
454810,
458662,
464198,
},
["Negócios obscuros: Cosmético das Asas de Hir'eek 1"] = {
80802,
},
["Guiar Veículo na Foguetovia"] = {
80804,
},
["Negócios obscuros: Cosmético das Asas de Hir'eek 2"] = {
80805,
},
["Cosmético – Estado Alpha 0%"] = {
80808,
168396,
},
["Comentário de Deixa: Curandeiro"] = {
80809,
80810,
},
["Negócios obscuros: Evocar Zanzil"] = {
80811,
},
["Negócios obscuros: Evocar Jin'do"] = {
80812,
},
["Negócios obscuros: Forçar Lançamento de Evocar Trolls"] = {
80813,
},
["Negócios obscuros: Forçar Evocação das Asas de Hir'eek e Crédito"] = {
80814,
},
["Apply Quest Invis Zone 3"] = {
80815,
83988,
89956,
90828,
92288,
},
["Apply Quest Invis Zone 4"] = {
80816,
84183,
},
["Detect: Quest Invis Zone 3"] = {
80817,
83989,
89957,
91069,
92289,
},
["Detect: Quest Invis Zone 4"] = {
80818,
84184,
},
["Passo Florestal"] = {
80820,
},
["Tronco da Floresta"] = {
80821,
},
["Comentário de Deixa: Vida Longa"] = {
80825,
80827,
},
["Comentário de Deixa: Chefe Guerreiro"] = {
80826,
},
["Deixa para Forçar: Chefe Guerreiro"] = {
80828,
},
["[DND] Summon"] = {
80829,
213432,
},
["Pelo buraco do troll: Portal para ZG"] = {
80830,
},
["Deixa: Aparecimento de Chefe Guerreiro"] = {
80832,
},
["Deixa para Forçar: Aparecimento de Chefe Guerreiro"] = {
80833,
},
["Arqueólogo Aprendiz"] = {
80836,
},
["Alta-sacerdotisa Jeklik: Visual de Jeklik Morta"] = {
80837,
},
["Alta-sacerdotisa Jeklik: Visual de Jeklik Curando"] = {
80838,
},
["Aura Secreta de Zanzil"] = {
80839,
},
["Alta-sacerdotisa Jeklik: Crédito FDA"] = {
80841,
},
["Evocar Mor'ghor"] = {
80842,
},
["Raio Lunar"] = {
80843,
82109,
145312,
},
["Alta-sacerdotisa Jeklik: Explosão Tróllica"] = {
80844,
},
["Alta-sacerdotisa Jeklik: Osso"] = {
80845,
},
["Alta-sacerdotisa Jeklik: Carne"] = {
80846,
},
["Alta-sacerdotisa Jeklik: Carne Ensanguentada"] = {
80847,
},
["Suspensão Hiperacelerada"] = {
80848,
},
["Aura de Explosão do Foguete"] = {
80851,
},
["Generic Quest Invisibility 10"] = {
80852,
},
["Alta-sacerdotisa Jeklik: Zanzil Teleportar 05"] = {
80853,
},
["Alta-sacerdotisa Jeklik: Teleportal Jeklik"] = {
80854,
},
["Foguetes do Carrinho de Munição"] = {
80855,
},
["Elixir de Zanzil"] = {
80856,
80924,
81073,
83864,
83867,
},
["Brilho Cosmético Laranja"] = {
80857,
},
["Evocar Capanga de Mor'ghor 1"] = {
80858,
},
["Evocar Capanga de Mor'ghor 2"] = {
80859,
},
["Forçar Jogador a Evocar Chefe Guerreiro"] = {
80862,
},
["Cooldown: Creature Special 2 (25s)"] = {
80864,
136938,
},
["Isca de Olho de Cervo"] = {
80868,
},
["Raio de Suspensão Hiperacelerado"] = {
80869,
},
["Concessão de Thaurissan"] = {
80871,
},
["Concessão de Rutílio"] = {
80872,
},
["Concessão de Umbraforja"] = {
80873,
},
["Concessão de Furiadastra"] = {
80874,
},
["Concessão de Ferrastro"] = {
80875,
},
["Concessão de Magmacarpo"] = {
80876,
},
["Concessão de Marretalho"] = {
80877,
},
["Concessão de Forjaversa"] = {
80878,
},
["Alta-sacerdotisa Jeklik: Ameaça de Zanzil"] = {
80880,
},
["Pistola de Raios Fulminadora"] = {
80881,
},
["Alta-sacerdotisa Jeklik: Zanzil Teleportar 04"] = {
80882,
},
["Alta-sacerdotisa Jeklik: Zanzil Teleportar 03"] = {
80883,
},
["Alta-sacerdotisa Jeklik: Zanzil Teleportar 02"] = {
80884,
},
["Alta-sacerdotisa Jeklik: Zanzil Teleportar 01"] = {
80885,
},
["Libertando Danforth"] = {
80887,
},
["Alta-sacerdotisa Jeklik: Forçar Encarar Jeklik"] = {
80888,
},
["Evocar Messner"] = {
80893,
},
["Estilhaços de Cristal"] = {
80895,
80912,
80913,
92116,
92117,
92122,
159030,
159031,
160284,
160285,
178515,
178516,
194209,
216981,
216987,
216990,
220603,
220604,
220605,
220607,
220609,
220611,
422250,
422272,
422273,
422294,
},
["Deixa para Negociações de Mor'ghor"] = {
80909,
},
["Deixa para Forçar: Início de Mor'ghor"] = {
80910,
},
["Cada vez mais fundo em Zul'Gurub: Portal para Venoxis"] = {
80914,
},
["Visgo de Lesma"] = {
80917,
1216493,
},
["Estilhaço de Cristal"] = {
80919,
81015,
92150,
92165,
92176,
203191,
203212,
422261,
460974,
},
["Sumo Sacerdote Venoxis: Forçar Encarar Venoxis"] = {
80923,
},
["Aura de Equipe de Cristarrubra"] = {
80925,
},
["Estado de Escudo Trogg"] = {
80928,
},
["Marcar Mestre como Dispensado"] = {
80929,
290238,
},
["Sumo Sacerdote Venoxis: Visual de Venoxis Morto"] = {
80931,
},
["Sumo Sacerdote Venoxis: Visual de Venoxis Curando"] = {
80932,
},
["Sumo Sacerdote Venoxis: Zanzil Teleportar 01"] = {
80934,
},
["Sumo Sacerdote Venoxis: Zanzil Teleportar 02"] = {
80935,
},
["Sumo Sacerdote Venoxis: Zanzil Teleportar 03"] = {
80936,
},
["Sumo Sacerdote Venoxis: Zanzil Teleportar 04"] = {
80937,
},
["Sumo Sacerdote Venoxis: Zanzil Teleportar 05"] = {
80938,
},
["Sumo Sacerdote Venoxis: Teleportar Venoxis"] = {
80939,
},
["Evocar Jorgensen"] = {
80940,
81447,
81552,
},
["Evocar Krakauer"] = {
80941,
},
["Evocar Danforth"] = {
80943,
},
["Lançar Fungo"] = {
80944,
},
["Morcego Petrificado"] = {
80945,
},
["Evocar Hipogrifo de Plumaluna – Retorno"] = {
80946,
},
["Faca Filetadora de Razgar"] = {
80948,
},
["Dirigível do Chaveforte"] = {
80949,
},
["Remover Aura de Negociador"] = {
80950,
},
["Forçar Morcego Petrificado"] = {
80952,
},
["Ímpeto Trovejante"] = {
80953,
80954,
80957,
},
["Sumo Sacerdote Venoxis: Teleportar para Fora H"] = {
80955,
},
["Sumo Sacerdote Venoxis: Evocar Veículo de Resgate"] = {
80956,
},
["Gigante Petrificado"] = {
80958,
},
["Nocauteado"] = {
80959,
137311,
139335,
187762,
200565,
211139,
213899,
235596,
378118,
449661,
451306,
457094,
471265,
471269,
1224526,
1227179,
1253314,
1293353,
},
["Sumo Sacerdote Venoxis: Forçar Lançamento de Evocar Veículo de Resgate"] = {
80960,
},
["Sumo Sacerdote Venoxis: Evocar Bagateiro"] = {
80961,
},
["Matar Peixe-pedra Dourado"] = {
80962,
},
["Maldição dos Legashi"] = {
80966,
},
["Fetiche de Chabal"] = {
80985,
},
["Barragem de Chamas"] = {
80986,
80993,
80996,
137704,
137705,
},
["Kit de Conserto de Veiofundo"] = {
80987,
},
["Convocar Dragoleta Selvagem"] = {
80989,
},
["Evocar Sabotador"] = {
80994,
386119,
386125,
386126,
386320,
386747,
386748,
394943,
},
["Convocar Gigante Selvagem da Montanha"] = {
80995,
},
["Reunião"] = {
81000,
},
["Raiva de Jin'do"] = {
81002,
},
["Apply Quest Invis Zone 5"] = {
81003,
84240,
},
["Detect: Quest Invis Zone 5"] = {
81004,
84241,
},
["Hadouken"] = {
81005,
},
["Labareda Sombria"] = {
81007,
111585,
111587,
111609,
111628,
195401,
},
["Apply Quest Invis Zone 6"] = {
81009,
84449,
},
["Detect: Quest Invis Zone 6"] = {
81010,
84450,
},
["Domínio de Jin'do"] = {
81011,
},
["Sumo Sacerdote Venoxis: Teleporte de Jin'do"] = {
81012,
},
["Chute do Dragão Flamejante"] = {
81014,
},
["Apply Quest Invis Zone 7"] = {
81018,
84684,
},
["Detect: Quest Invis Zone 7"] = {
81019,
84685,
},
["Gigante Petrificado 2"] = {
81025,
},
["Borrifo Marítimo"] = {
81026,
},
["Centelha de Labareda Sombria"] = {
81031,
},
["Ver Invis de Missão 10"] = {
81032,
83936,
84891,
85088,
85355,
85484,
85805,
85808,
86835,
87006,
87176,
87424,
87468,
87690,
87820,
88144,
88475,
88582,
89536,
89699,
90836,
96876,
98538,
151349,
348618,
},
["Nova Tóxica"] = {
81039,
},
["Estado do carregamento de sacola"] = {
81041,
},
["Corte Afiado"] = {
81043,
135892,
},
["Dentada Rápida"] = {
81045,
81046,
},
["Queimadura Fervente"] = {
81049,
},
["Golpe Calcinante"] = {
81050,
164364,
470635,
},
["Golpe com Laser"] = {
81063,
81065,
81066,
81067,
144456,
},
["Ritual de Tarak"] = {
81071,
},
["Impacto Ecoante"] = {
81072,
344740,
1309148,
1309150,
1309151,
},
["Soltar Elixir de Zanzil"] = {
81078,
},
["Apply Quest Invis Zone 8"] = {
81079,
84705,
},
["Detect: Quest Invis Zone 8"] = {
81080,
84706,
},
["Correntes da Crueldade"] = {
81081,
81085,
},
["Escudo de Cogumelos do Trogg, Vermelho (Braço)"] = {
81083,
},
["Escudo de Cogumelos do Trogg, Branco (Braço)"] = {
81084,
},
["Escudo de Cogumelos do Trogg, Vermelho (Costas)"] = {
81086,
},
["Bruma Vermelha"] = {
81095,
81096,
84510,
302455,
1265789,
},
["Punhos de Titã: Fúria Obcecada"] = {
81099,
},
["Veloférreo"] = {
81122,
192081,
201629,
231070,
292601,
389157,
426512,
},
["Transformar Câmera - Submarino Vashj'ir"] = {
81124,
},
["Teleportal Veículo com Câmera"] = {
81129,
},
["Dilaceração da Terra"] = {
81133,
},
["Flagelo Vermelho"] = {
81136,
81141,
},
["Grogue"] = {
81153,
},
["Triagem no front: FX de Saque"] = {
81154,
},
["Transmissão da Equipe Banda"] = {
81155,
},
["Correntes A Raio"] = {
81158,
},
["Correntes A Aço"] = {
81159,
},
["Summon HORDE Submarine Camera Bunny"] = {
81160,
},
["Mestre de Transmissão da Equipe Banda"] = {
81161,
},
["Ordens da Chama"] = {
81171,
81186,
81188,
87578,
87579,
87582,
176753,
},
["Visual do Espreitador das Ordens da Chama"] = {
81172,
},
["Correntes B Aço"] = {
81174,
},
["Correntes B Raio"] = {
81175,
},
["Correntes C Aço"] = {
81176,
},
["Correntes C Raio"] = {
81177,
},
["Névoa da Memória"] = {
81178,
},
["Muito leve"] = {
81179,
},
["Evocar Zaela"] = {
81180,
},
["Evocar Gorthul"] = {
81182,
},
["Trono de Nefarius"] = {
81183,
},
["Braseiro Enânico"] = {
81184,
},
["Teleportar para Trono das Marés"] = {
81185,
81187,
},
["Deixa para Aproximação de Zaela"] = {
81189,
},
["Deixa para Forçar: Aproximação de Zaela"] = {
81190,
},
["Angústia Implacável"] = {
81193,
122832,
},
["Destruição Flamejante"] = {
81194,
81527,
81528,
82131,
82132,
82133,
82722,
218642,
218650,
218654,
248763,
248765,
248766,
},
["Comentário de Deixa de Conclusão de Missão de Zaela"] = {
81197,
},
["Eletrocutar"] = {
81198,
81272,
88427,
126350,
158338,
178442,
189509,
206642,
206647,
267013,
267278,
267521,
267526,
291132,
298669,
298671,
},
["Ilustre Grão-mestre Coureiro"] = {
81200,
},
["Apply Quest Invis Zone 9"] = {
81201,
84710,
},
["Detect: Quest Invis Zone 9"] = {
81202,
84711,
},
["Eu sou um falso Mestre de Voo"] = {
81204,
},
["Marca dos Patábua"] = {
81211,
},
["Verificação de Segurança de Molinomo"] = {
81213,
},
["Dragonete Cego"] = {
81214,
},
["Crescimento Elemental"] = {
81215,
},
["Borrão"] = {
81216,
177566,
195450,
198589,
202818,
202819,
212800,
292222,
},
["Punhado de Poção"] = {
81217,
},
["Mistura Especial de Tigule"] = {
81220,
},
["Aplicar Mistura"] = {
81221,
},
["Roda-vento do Lorvarius, Assear"] = {
81222,
},
["Roda-vento do Lorvarius, Vermelho"] = {
81223,
},
["Toxina Silitídea"] = {
81224,
},
["Roda-vento do Lorvarius, Evocado Assear"] = {
81225,
},
["Aura Guardiã do Roda-vento"] = {
81226,
},
["Potencialização Rúnica"] = {
81229,
193486,
197892,
},
["Quebrar Porta"] = {
81232,
},
["Absorver Fogo Lançamento Inverso"] = {
81233,
},
["Bandana do Keeshan"] = {
81234,
},
["Repulsão da Serpe do Círculo"] = {
81235,
},
["Carga da Serpe do Círculo"] = {
81237,
},
["Cosmético – Estado de Morto"] = {
81238,
},
["Apply Quest Invis Zone 10"] = {
81240,
81242,
84938,
},
["Detect: Quest Invis Zone 10"] = {
81241,
81255,
84937,
},
["Evocar Barcaça do Keeshan"] = {
81243,
},
["Orc Carregando Troncos"] = {
81245,
},
["Cosmetic - Desecration"] = {
81247,
},
["Cosmetic - Desecration (scale x0.5)"] = {
81250,
},
["Cheio de Carne"] = {
81252,
},
["Gatilho de Barcaça 01"] = {
81257,
},
["Gatilho de Barcaça 02"] = {
81258,
},
["Motor do Barco de Messner"] = {
81260,
},
["Eflorescência"] = {
81262,
81269,
145205,
220184,
228952,
429570,
429573,
429575,
1232285,
},
["Riverboat Trigger 03"] = {
81263,
},
["Riverboat Trigger 04"] = {
81264,
},
["Crédito de Missão de Barcaça"] = {
81265,
},
["Apply Quest Invis Zone 11"] = {
81266,
85038,
},
["Detect: Quest Invis Zone 11"] = {
81267,
85039,
},
["Atualizar Aura do Jogador"] = {
81270,
},
["Poção no Quadril"] = {
81271,
},
["Redemoinho de Poeira"] = {
81276,
},
["Estouro Sangrento"] = {
81280,
269795,
269907,
269908,
269911,
269916,
269924,
272941,
272942,
278637,
278641,
1248711,
1248714,
},
["Crescimento Fúngico"] = {
81281,
164717,
169945,
287402,
414091,
452699,
452702,
1242750,
1242753,
1242758,
1280213,
1295745,
1299484,
1299485,
1299486,
},
["Carne"] = {
81284,
},
["Chamar Umbraluna"] = {
81293,
},
["Hora do Martelo"] = {
81295,
81296,
123974,
170615,
170618,
209229,
},
["Enxame de Aranhas"] = {
81302,
440387,
},
["Evolução Fúngica"] = {
81304,
159666,
159692,
159702,
159715,
},
["Barragem de Rochas"] = {
81305,
81306,
},
["Evocar Horror Fungi"] = {
81307,
},
["Forçar Lançamento de Evocar Horror Fungi"] = {
81308,
},
["Desmoronamento"] = {
81309,
115441,
126531,
126551,
126557,
126567,
134364,
134365,
134475,
134476,
134539,
134849,
134915,
135058,
135059,
135060,
140431,
166223,
173191,
173192,
173195,
173196,
175297,
204067,
204068,
208294,
208295,
234144,
234148,
234150,
234246,
258629,
263223,
263228,
264855,
264857,
264858,
277519,
277526,
294995,
294999,
295006,
297266,
297283,
297290,
297293,
369910,
369911,
375215,
375222,
375227,
381240,
381243,
382009,
385415,
385818,
386501,
400301,
405347,
409000,
409001,
409005,
409009,
414828,
422270,
422271,
422274,
422275,
423081,
423149,
442092,
442102,
442103,
442116,
442166,
452094,
452098,
452103,
452104,
452105,
452270,
452272,
452274,
452289,
454731,
454746,
454756,
454770,
454772,
462947,
462948,
462949,
463064,
463065,
463066,
463069,
463890,
463892,
463893,
463896,
464718,
464719,
1219236,
1237221,
1301574,
1301575,
1301576,
1301983,
},
["Entrando para os Vela Sangrenta: Definir Facção Vela Sangrenta Respeitado"] = {
81310,
},
["Me parece um tauren pirata: O Sacrifício de Malhada"] = {
81311,
},
["Me parece um tauren pirata: Morte de Malhada"] = {
81313,
},
["Me parece um tauren pirata: Criar Chapéu"] = {
81315,
},
["Explosão do Cogumelo da Cova"] = {
81318,
},
["Explosão de Explogumelo"] = {
81319,
},
["Lançar Explogumelo"] = {
81320,
},
["Me parece um tauren pirata: Guiar Veículo Assento 1"] = {
81321,
},
["Me parece um tauren pirata: Guiar Veículo Assento 2"] = {
81322,
},
["Me parece um tauren pirata: Forçar Troca para 1"] = {
81323,
},
["Me parece um tauren pirata: Forçar Troca para 2"] = {
81324,
},
["Missão - Chutar Cabeça do Chifre do Mar"] = {
81329,
},
["Poder dos Ermos Gélidos"] = {
81333,
343252,
},
["FeitiçoPersonalizado03"] = {
81341,
212632,
},
["Plantar Cequatrum"] = {
81342,
81365,
82585,
},
["Acompanhando de perto: Catapulta Terrena - Mestre de FX"] = {
81344,
},
["Kit de Campanha da Companhia Bravo"] = {
81345,
81373,
81462,
82580,
82587,
},
["Entrei de gaiato no navio: Evocar Mancha"] = {
81346,
},
["Entrei de gaiato no navio: Evocar Controlador"] = {
81347,
},
["Esfregue o convés"] = {
81349,
},
["Balançar o Pilar"] = {
81350,
},
["Trogg Morto"] = {
81352,
},
["Entrei de gaiato no navio: Esfregar Mancha"] = {
81353,
},
["Aura da Marca do Caçador"] = {
81355,
446883,
},
["Entrei de gaiato no navio: Crédito"] = {
81357,
},
["Devolver Ping de Lovarius"] = {
81359,
},
["Crédito Pela Escolta de Açúcar-cande"] = {
81360,
},
["Explosão de Submarino 00"] = {
81364,
},
["Criar Distração"] = {
81367,
211036,
},
["Enviar Ping para Carruagem"] = {
81368,
},
["Visual de Distração"] = {
81370,
},
["Clorofórmio"] = {
81371,
81372,
82579,
},
["Veneno Asaltiva"] = {
81376,
},
["Fase 21 - HORDA Evento de Neptulon"] = {
81377,
},
["Golpe com Salto"] = {
81378,
},
["Martela-dor"] = {
81419,
},
["Salto 1"] = {
81421,
},
["Salto 2"] = {
81422,
405463,
},
["Salto 3"] = {
81423,
405464,
},
["Forçar Lançamento Pulo da Belonave 01"] = {
81424,
},
["Forçar Lançamento Pulo da Belonave 02"] = {
81425,
},
["Detectar Furtividade"] = {
81426,
},
["Retórica"] = {
81427,
},
["Canto da Persuasão"] = {
81428,
},
["Frieza"] = {
81430,
231719,
288424,
288425,
288426,
},
["Evocar Transporte de Uma Superfície a Outra"] = {
81432,
},
["O fim de muitos piratas: Evocar Ladrão de Lima"] = {
81443,
},
["Enviar Ping para Montanhista"] = {
81446,
},
["Desaparecimento de Jorgensen"] = {
81458,
},
["Golpe Tenaz"] = {
81460,
},
["Tempestade de Poeira"] = {
81463,
81508,
107675,
107677,
107682,
340831,
340832,
412387,
412388,
412390,
412391,
},
["Invisibilidade de Missão Genérica 1 (Quebrar ao Combater)"] = {
81464,
},
["Teleporte Ninja"] = {
81465,
},
["Efeito de Teleporte Ninja"] = {
81466,
},
["Intuição do Caolho"] = {
81471,
},
["Nossos inimigos mortais: Evocar Caolho"] = {
81490,
},
["Aceleração, Aprimorada"] = {
81492,
},
["Reduzir Velocidade, Aprimorado"] = {
81494,
},
["Apply Quest Invis Zone 12"] = {
81496,
85089,
},
["Detect: Quest Invis Zone 12"] = {
81497,
85090,
95468,
},
["Nossos inimigos mortais: Aura de Área do Caolho"] = {
81498,
},
["Nossos inimigos mortais: Cancelar Aura de Área do Caolho"] = {
81501,
},
["Dispositivo de Relocação de Lodo"] = {
81503,
},
["Spray de Lodo"] = {
81504,
298904,
301760,
},
["Retalhador Auxiliar Lançado por Foguete"] = {
81505,
},
["Fogo!"] = {
81506,
81541,
125611,
132971,
133364,
141844,
141845,
141846,
143219,
143220,
143222,
277963,
279654,
313286,
411227,
434051,
434114,
442363,
442364,
443908,
443909,
1214601,
1216521,
},
["Efeito de Fogo!"] = {
81507,
81540,
},
["Cosmetic - Loot Sparkles (Mod Aura Vision 2)"] = {
81509,
},
["Preparar..."] = {
81513,
},
["Apontar..."] = {
81514,
},
["Abrindo Prisão de Rocha Negra"] = {
81515,
},
["Início da Luta de Onyxia 1 Periódico"] = {
81516,
},
["Início da Luta de Onyxia 2 Periódico"] = {
81517,
},
["Estilhaçar Estilhaço de Gelo 00"] = {
81522,
},
["Estilhaçar Estilhaço de Gelo 01"] = {
81523,
},
["Velho Detona: Crédito"] = {
81524,
},
["Recuperação de Naga do Erunak"] = {
81525,
},
["Refrescar Periodicamente Aura de Naga"] = {
81533,
},
["Evocar Pacote de Açúcar-cande"] = {
81535,
},
["Gatilho Periódico da Labareda"] = {
81536,
82136,
82182,
},
["Barco de Assalto dos Vela Sangrenta"] = {
81537,
},
["Aura Guardiã de Açúcar-cande"] = {
81539,
},
["Clorofórmio Usado"] = {
81544,
},
["Distração Usada"] = {
81545,
},
["Ping de Finalização de Açúcar-cande"] = {
81546,
},
["Camuflagem Usada"] = {
81547,
},
["Visão de Aura Modificada, Missão Específica para a Zona 01"] = {
81548,
91870,
92551,
94623,
},
["Em respeito aos mortos: FX de Saque - Firo Maniferro"] = {
81550,
},
["Cancelar Camuflagem"] = {
81554,
},
["Cosmético – Fogo de Árvore 2 (Com Som)"] = {
81555,
},
["Ordens da Sombra"] = {
81556,
81557,
81558,
87574,
87575,
87583,
},
["Visual do Espreitador das Ordens da Sombra"] = {
81559,
},
["Fase 21 para Normal"] = {
81564,
},
["Lançamento Reverso de Absorver Sombra"] = {
81565,
},
["Absorver Sombra"] = {
81566,
},
["Voltar à Praia"] = {
81570,
274196,
274494,
},
["Sombras Desenfreadas"] = {
81571,
325594,
},
["Sombras Energizadas"] = {
81572,
145180,
407088,
},
["Baforada Retumbante"] = {
81573,
},
["Apply Quest Invis Zone 13"] = {
81580,
85319,
},
["Detect: Quest Invis Zone 13"] = {
81581,
85320,
},
["Aura de Vida da Fase 2 de Nefarian"] = {
81582,
},
["Apply Quest Invis Zone 14"] = {
81583,
85368,
},
["Detect: Quest Invis Zone 14"] = {
81584,
85369,
},
["Render's Valley Camera"] = {
81607,
},
["Rede de Trogg de Pedra"] = {
81608,
},
["Naz'jar Camera Bunny Beam"] = {
81610,
},
["Evocar Seguidores Corrompidos"] = {
81611,
81618,
81628,
82713,
},
["Evocar Guerreiro Presa do Dragão"] = {
81612,
81647,
},
["Reverse Cast Ride Camera Bunny (Seat 2)"] = {
81616,
84311,
},
["Andar na Câmera - Assento 2"] = {
81617,
84687,
98709,
},
["Camera do Vale dos Laceradores (Aura de Montaria)"] = {
81619,
},
["Detonation Quest Credit"] = {
81620,
},
["Teleportar para Garganta do Barro Seco"] = {
81621,
},
["Acompanhando de perto: Evocar Catapulta Terrena"] = {
81622,
},
["Causando um motim: Gatilho 1"] = {
81623,
},
["Guerreiro Presa do Dragão"] = {
81624,
},
["Explosão do Vale dos Laceradores (GRANDE)"] = {
81631,
},
["Salva de Cristal"] = {
81634,
81637,
81638,
86881,
92012,
213868,
216300,
216306,
216308,
1298266,
1298267,
1298268,
},
["Explosão do Vale dos Laceradores (NUCLEAR)"] = {
81639,
},
["Causando um motim: Gatilho 2"] = {
81640,
},
["Raio de Neptulon 01"] = {
81641,
},
["Açoite de Pó"] = {
81642,
81643,
81644,
81646,
81652,
81673,
83856,
83857,
134556,
359829,
},
["Xamã Presa do Dragão"] = {
81645,
},
["Deixa para Forçar: Evocar Guerreiro Masculino"] = {
81649,
},
["Costagulha"] = {
81653,
},
["Disparo Desajeitado"] = {
81654,
},
["Caixa-de-céu do Fumaça"] = {
81663,
},
["Domínio Determina o Espreitador do Portal Mais Distante"] = {
81664,
},
["Evocar Espreitador do Domínio (Norte)"] = {
81665,
},
["Force Cue: Summon Warrior Female"] = {
81676,
},
["Evocar Xamã Presa do Dragão"] = {
81684,
81686,
},
["Colisão Corruptora"] = {
81685,
81689,
},
["Force Cue: Summon Shaman Male"] = {
81687,
},
["Force Cue: Summon Shaman Female"] = {
81688,
},
["Guampatusco"] = {
81691,
},
["Guerreiro Presa do Dragão Liberto ou Morto"] = {
81692,
},
["Xamã Presa do Dragão Liberto ou Morto"] = {
81693,
},
["Tripulação de Mareforte: Transformar John"] = {
81696,
},
["Tripulação de Mareforte: Transformar Shawn"] = {
81697,
},
["Tripulação de Mareforte: Transformar Mary"] = {
81698,
},
["Tripulação de Mareforte: Transformar Novamente em Humano"] = {
81699,
},
["Arcanjo"] = {
81700,
84594,
197862,
},
["Solução de Curtimento"] = {
81702,
81704,
},
["Gatilho Periódico da Solução de Curtimento"] = {
81703,
},
["Corte Escalpelante"] = {
81705,
},
["Raiva Peçonhenta"] = {
81706,
},
["Raio do Portal do Domínio"] = {
81709,
},
["Fratura"] = {
81710,
81711,
146744,
146899,
146901,
146906,
147200,
147201,
147202,
147203,
148513,
148514,
193505,
198752,
198891,
263642,
370763,
385331,
398447,
398448,
398449,
398450,
398451,
400381,
427361,
1222337,
1222365,
1241833,
1241837,
1241856,
1241908,
1241940,
1241999,
1242224,
1242257,
},
["Visual de Mensageiro do Juízo Final"] = {
81712,
81718,
81719,
81721,
81723,
81726,
81727,
81728,
81729,
81731,
81732,
81733,
81734,
81735,
81736,
81737,
81738,
81739,
81740,
81741,
},
["Depravação"] = {
81713,
},
["Óculos Escuros Matadores Bio-ópticos Reforçados"] = {
81714,
},
["Óculos Escuros Matadores Bio-ópticos Especializados"] = {
81715,
},
["Matassombras Bio-óptico Mortal"] = {
81716,
},
["Generic Quest Invisibility 14"] = {
81717,
86877,
},
["Óculos Escuros Matadores Bio-ópticos Energizados"] = {
81720,
},
["Óculos Escuros Matadores Bio-ópticos Ágeis"] = {
81722,
},
["Matassombras Bio-óptico Camuflado"] = {
81724,
},
["Matassombras Bio-óptico Leve"] = {
81725,
},
["Detecção de Invisibilidade de Missão Genérica 14"] = {
81742,
},
["Rumdumal: Aplicar Aura de Fase com Estrondo"] = {
81743,
},
["Horda"] = {
81744,
193864,
195838,
244530,
245597,
285861,
},
["Evocar Espreitador do Domínio (Leste)"] = {
81745,
},
["Evocar Espreitador do Domínio (Sul)"] = {
81746,
},
["Evocar Espreitador do Domínio (Oeste)"] = {
81747,
},
["Aliança"] = {
81748,
193863,
195843,
227577,
244529,
273398,
279099,
285860,
},
["Expiação"] = {
81749,
81751,
94472,
194384,
195178,
292010,
292011,
331836,
346703,
390832,
390844,
451513,
451577,
451769,
},
["Gatilho do Portal do Domínio"] = {
81752,
},
["Motivar"] = {
81754,
},
["Sangue Derramado do Deus Antigo"] = {
81757,
81761,
81771,
},
["Corda Cosmética"] = {
81759,
87926,
},
["Brilho de Lanterna"] = {
81767,
},
["Efeito de Transformação Combate do Worgen"] = {
81768,
108142,
},
["Som de Estática"] = {
81769,
},
["Pedra do Trovão"] = {
81770,
},
["Esforço"] = {
81772,
267764,
},
["Explosão Final"] = {
81774,
},
["Mordida Corrompida"] = {
81775,
81777,
102224,
102226,
260147,
},
["Destravando Proteção de Ilgalar"] = {
81776,
},
["Teste da Cripta: atribui ao jogador a reputação mínima de Reverenciado pela Facção Aurora Argêntea"] = {
81778,
},
["Forçar Lançamento de Evocar Mantícora"] = {
81780,
},
["Damsel's Bad Luck: Summon Boarding Bunny"] = {
81783,
},
["Damsel's Bad Luck: Summon Disembarking Bunny"] = {
81784,
},
["A (má) Sorte da Donzela: Forçar Embarcar"] = {
81785,
},
["A (má) Sorte da Donzela: Forçar Desembarcar"] = {
81786,
},
["A (má) Sorte da Donzela: Visual de Corda"] = {
81787,
},
["A (má) Sorte da Donzela: Forçar Corda"] = {
81788,
},
["A (má) Sorte da Donzela: Cancelar Corda"] = {
81789,
},
["Por Guilnéas!"] = {
81790,
},
["Crédito de Doane"] = {
81791,
},
["Detect: Quest Invis Zone 15"] = {
81794,
85513,
},
["Apply Quest Invis Zone 15"] = {
81795,
85514,
},
["Teleporte (LF)"] = {
81796,
},
["Teleporte (RF)"] = {
81798,
},
["Teleporte (RB)"] = {
81799,
},
["Teleporte (LB)"] = {
81800,
},
["Carga Espancadora"] = {
81801,
81816,
81828,
},
["Detect: Quest Invis Zone 16"] = {
81804,
85598,
},
["Apply Quest Invis Zone 16"] = {
81805,
81806,
85599,
},
["Evocar Tanque de Cerco da Companhia Bravo"] = {
81808,
},
["Raio Telúrico"] = {
81810,
},
["Evocar Aura de Temporizador do Espírito do Clarividente Gadra"] = {
81811,
},
["Visão Espiritual 3"] = {
81812,
},
["Make Interactible Cone"] = {
81813,
},
["AoBB: Disparo de Canhão NE 01"] = {
81815,
},
["AoBB: Disparo de Canhão NE 02"] = {
81818,
},
["AoBB: Disparo de Canhão NE 03"] = {
81819,
},
["Reverse Cast Ride Camera Bunny (Seat 3)"] = {
81820,
84301,
},
["AoBB: Disparo de Canhão NO 01"] = {
81821,
},
["AoBB: Disparo de Canhão NO 02"] = {
81822,
},
["AoBB: Disparo de Canhão NO 03"] = {
81823,
},
["Andar na Câmera - Assento 3"] = {
81824,
84780,
98707,
},
["AoBB: Disparo de Canhão SO 01"] = {
81825,
},
["AoBB: Disparo de Canhão SO 02"] = {
81826,
},
["AoBB: Disparo de Canhão SO 03"] = {
81827,
},
["Corrupção Doentia"] = {
81829,
81831,
82235,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 08"] = {
81832,
},
["AoBB: Disparo de Canhão do Cabo"] = {
81833,
},
["Voltar-se para direção aleatória"] = {
81834,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 10"] = {
81835,
},
["Corrupção Acelerada"] = {
81836,
81943,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 12"] = {
81837,
},
["Teleporte da Carga Espancadora"] = {
81838,
81839,
81864,
},
["Dirigir Submarino Perseguir Veículo"] = {
81849,
},
["Cutilada do Chifre do Mar"] = {
81850,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 15"] = {
81859,
},
["Raio de Rastreamento de Submarino da Aliança"] = {
81860,
},
["Cinco Açoitamentos"] = {
82522,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 17"] = {
81862,
},
["Substituição do Kit de Anim"] = {
81865,
},
["Raio de Rastreamento de Submarino da Horda"] = {
81867,
},
["Evocar Hipogrifo"] = {
81877,
203004,
229743,
279480,
285745,
311750,
337767,
},
["Kill Credit Blackrock Invader"] = {
81878,
},
["Atualizar Interações"] = {
81882,
94482,
95926,
107829,
111845,
125433,
134730,
161006,
186527,
187114,
228471,
238589,
239063,
241945,
287223,
319040,
336671,
350386,
448372,
1223915,
1301503,
},
["A jornada final dos Mareforte: Evocar Mantícora"] = {
81883,
},
["A jornada final dos Mareforte: Impacto de Explosivos"] = {
81885,
},
["Lançar Bombas de Mão"] = {
81886,
},
["Retornar à Angra do Butim"] = {
81887,
},
["Summon Camera Channel Test Case"] = {
81889,
},
["A jornada final dos Mareforte: Forçar Fase AoBB"] = {
81890,
},
["A jornada final dos Mareforte: Cortar Aura de Fase AoBB"] = {
81891,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 19"] = {
81892,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 21"] = {
81893,
},
["A jornada final dos Mareforte: Efeito de Explosivos"] = {
81895,
},
["Feitiço para Desmontar de Mantícora"] = {
81896,
},
["Apply Quest Invis Zone 17"] = {
81897,
},
["Detect: Quest Invis Zone 17"] = {
81898,
},
["A derrota dos Vela Sangrenta: Evocar Explosão 01"] = {
81909,
},
["A derrota dos Vela Sangrenta: Explosão Enorme"] = {
81912,
},
["A derrota dos Vela Sangrenta: Evocar Explosão 02"] = {
81916,
},
["A derrota dos Vela Sangrenta: Evocar Explosão 03"] = {
81918,
},
["A derrota dos Vela Sangrenta: Evocar Explosão 04"] = {
81920,
},
["A derrota dos Vela Sangrenta: Evocar Explosão 05"] = {
81921,
},
["A derrota dos Vela Sangrenta: Evocar Explosão 06"] = {
81922,
},
["A derrota dos Vela Sangrenta: Evocar Explosão 07"] = {
81923,
},
["A derrota dos Vela Sangrenta: Evocar Explosão 08"] = {
81924,
},
["A derrota dos Vela Sangrenta: Evocar Explosão 09"] = {
81925,
},
["A derrota dos Vela Sangrenta: Evocar Explosão 10"] = {
81926,
},
["Assento 2"] = {
81927,
},
["Forçar Lançamento Assento 2"] = {
81928,
},
["Mira de Raios-X Gnômica"] = {
81932,
84428,
},
["Localizador de Perigos R19"] = {
81933,
84408,
},
["Kit de Remoção de Lingueta de Segurança"] = {
81934,
84410,
},
["Destruidor Pessoal de Mundos"] = {
81937,
84412,
},
["Fúria do Paraíso"] = {
81939,
81940,
81941,
81942,
},
["Movimento Vodu"] = {
81944,
},
["Investida Atordoante"] = {
81949,
81957,
},
["Evocar Guardião Pessoal (Amistoso)"] = {
81950,
},
["Lançamento Reverso de Montaria - Assento 2"] = {
81951,
},
["Dirigir Submarino Perseguir Veículo - Assento 2"] = {
81952,
},
["Evocar Fulgor Negro"] = {
81953,
82097,
},
["Escudo de Terra Corrompida"] = {
81954,
},
["Mudança de Fase do Combate Final"] = {
81955,
},
["Cosmético – Braços em Pânico"] = {
81959,
},
["A derrota dos Vela Sangrenta: Evocar Explosão em Si"] = {
81963,
},
["Libertando Wil'hai: Tentáculo Horrendo Encolhido - Constringir Cobertura"] = {
81965,
},
["Corda 1"] = {
81974,
},
["A derrota dos Vela Sangrenta: Autoatordoamento"] = {
81981,
},
["A derrota dos Vela Sangrenta: Aura de Espaçador"] = {
81986,
},
["A derrota dos Vela Sangrenta: Teleportar"] = {
81991,
},
["Corda 2"] = {
81992,
},
["Evocar Guardião Pessoal (Keeshan)"] = {
82002,
82091,
},
["Evocar Guardião Pessoal (Messner)"] = {
82004,
82090,
},
["Evocar Guardião Pessoal (Jorgensen)"] = {
82005,
82089,
},
["Evocar Guardião Pessoal (Danforth)"] = {
82007,
82088,
},
["Evocar Guardião Pessoal (Krakauer)"] = {
82008,
82087,
},
["Combate Final"] = {
82010,
82086,
},
["Alta Classe"] = {
82020,
},
["Jogador Evocar Naga HORDA"] = {
82021,
},
["O confronto final: Aura do Melhor Uniforme de Futebomba do Mundo 01"] = {
82022,
},
["O confronto final: Aura do Melhor Uniforme de Futebomba do Mundo 02"] = {
82023,
},
["Tomando conta do negócio: Incentivo da Espoleta"] = {
82025,
},
["A derrota dos Vela Sangrenta: Evocar Grito"] = {
82026,
},
["Acompanhando de perto: Evocar Esmurrador Pedragulha"] = {
82027,
},
["Juju Vodu"] = {
82028,
},
["Chamar Galvão"] = {
82029,
},
["Furilouco Vil"] = {
82033,
},
["Rebenta-espinha"] = {
82036,
82040,
},
["Cadê o combustível?: Evocar Mordamagma"] = {
82043,
},
["Totem do Fogo de Almada"] = {
82044,
},
["Catapulta Terrana"] = {
82046,
82261,
},
["Cor do Vértice: Preto (100%)"] = {
82047,
},
["Batida de Mor'ghor"] = {
82048,
82049,
82050,
},
["A derrota dos Vela Sangrenta: Evocar Mantícora"] = {
82051,
},
["Alerta de Alvo"] = {
82052,
},
["A derrota dos Vela Sangrenta: Dormindo"] = {
82054,
},
["Evocar Olívio Espargosa"] = {
82055,
},
["Evocar Medrisco"] = {
82056,
},
["Evocar Guilhotina"] = {
82057,
},
["Ampola de Espargosa"] = {
82058,
294343,
},
["Apply Quest Invis Zone 18"] = {
82059,
},
["Detect: Quest Invis Zone 18"] = {
82060,
},
["Transmissão da Companhia Bravo"] = {
82065,
},
["Chamar Fulgor Negro"] = {
82066,
},
["Transformação de Fulgor Negro"] = {
82067,
},
["Fulgor Negro"] = {
82068,
82069,
},
["Suturino Ataca – Disparar Caixa-de-céu"] = {
82071,
},
["Fulgor Negro Derrotado"] = {
82077,
},
["Limpar Aura de Fulgor Negro"] = {
82092,
},
["Evocar Veículo Periscópio"] = {
82093,
},
["Gatilho para Keeshan"] = {
82095,
},
["Crédito de Morte de Fulgor Negro"] = {
82096,
},
["Subir no Fulgor Negro"] = {
82098,
},
["Apply Quest Invis Zone 19"] = {
82099,
},
["Detect: Quest Invis Zone 19"] = {
82100,
},
["Abalo de Terra"] = {
82102,
175428,
257747,
259721,
304196,
304199,
304201,
},
["Raio de Câmera de Sub"] = {
82103,
},
["Marca de Shandris"] = {
82108,
},
["Pilar Flamejante da Ruína"] = {
82119,
},
["Aura de Provocar Shadra"] = {
82121,
},
["Pulsação de Provocação"] = {
82122,
},
["Corrupção: Deformadora"] = {
82125,
},
["Pedir Ajuda"] = {
82137,
158590,
173233,
186668,
261499,
292217,
299784,
299903,
325716,
330039,
338471,
342378,
364986,
444808,
444836,
444918,
445126,
445312,
448251,
449830,
449837,
463103,
463110,
1227400,
1318983,
},
["Evocar Arauto da Terra Torunscar"] = {
82138,
},
["Enviar Ping de Therazane 000"] = {
82141,
},
["Enviar Ping de Therazane 000, Mestre"] = {
82142,
},
["Enviar Ping de Therazane 001"] = {
82143,
},
["Enviar Ping de Therazane 001, Mestre"] = {
82144,
},
["Enviar Ping de Therazane 002"] = {
82145,
},
["Enviar Ping de Therazane 002, Mestre"] = {
82146,
},
["Enviar Ping de Therazane 003"] = {
82147,
},
["Enviar Ping de Therazane 003, Mestre"] = {
82148,
},
["Enviar Ping de Therazane 004"] = {
82149,
},
["Enviar Ping de Therazane 004, Mestre"] = {
82150,
},
["Enviar Ping de Therazane 005"] = {
82152,
},
["Enviar Ping de Therazane 005, Mestre"] = {
82153,
},
["Enviar Ping de Therazane 006"] = {
82154,
},
["Enviar Ping de Therazane 006, Mestre"] = {
82155,
},
["Enviar Ping de Therazane 007"] = {
82156,
},
["Enviar Ping de Therazane 007, Mestre"] = {
82157,
},
["Enviar Ping de Therazane 008"] = {
82159,
},
["Enviar Ping de Therazane 008, Mestre"] = {
82160,
},
["Enviar Ping de Therazane 009"] = {
82161,
},
["Enviar Ping de Therazane 009, Mestre"] = {
82162,
},
["Enviar Ping de Therazane 010"] = {
82164,
},
["Enviar Ping de Therazane 010, Mestre"] = {
82165,
},
["Ancorado"] = {
82166,
262924,
262925,
262930,
269509,
269649,
274885,
336153,
336154,
},
["Corrupção Deformadora"] = {
82167,
},
["Prece da Deusa da Lua"] = {
82169,
1270773,
},
["Corrupção Absoluta"] = {
82170,
82193,
196103,
260997,
},
["Resposta de Eluna"] = {
82171,
1270774,
},
["Efeito da Resposta de Eluna"] = {
82172,
},
["Mascote Mecânico Desarmificado"] = {
82173,
84413,
},
["Frasco flamejante"] = {
82178,
},
["Injetor de Cura Espinal"] = {
82184,
82200,
},
["Sorvedor de Mana Z50"] = {
82186,
},
["Evocar Besouro"] = {
82188,
82190,
},
["Nuvem de Incenso Reconfortante"] = {
82194,
82198,
82199,
},
["Lamento da Escuridão"] = {
82195,
82197,
82203,
82425,
82533,
},
["Mergulho Dilacerante"] = {
82202,
391308,
},
["Engenheiro Jr."] = {
82204,
},
["Setas Explosivas"] = {
82207,
},
["Enviar Ping de Ataque-me de Dragões de Pedra"] = {
82208,
},
["Reação de Transferência de Ameaça de Incenso Reconfortante"] = {
82211,
},
["Poupados da loucura: Evocar Berrin"] = {
82212,
},
["Poupados da loucura: Evocar Junis"] = {
82213,
},
["Poupados da loucura: Evocar Osborn"] = {
82214,
},
["Enviar Ping para Mestre de Dragões de Pedra"] = {
82222,
},
["Teleportar para o Acampamento dos Rebeldes"] = {
82223,
},
["Esmagamento da Ogralâmina"] = {
82228,
82247,
82248,
82249,
82250,
},
["Naz'jar versus Sub 00"] = {
82229,
},
["Força o Jogador a Evocar Guilhotina"] = {
82231,
},
["Generic Quest Invisibility 1 Cancel (CURRENT TARGET)"] = {
82232,
},
["Um Raptinho Batecauda: Abordar Carne de Basilisco"] = {
82233,
},
["Força o Jogador a Evocar Olívio Espargosa"] = {
82234,
},
["Força o Jogador a Evocar Medrisco"] = {
82236,
},
["Atualizar Mudança de Fase"] = {
82238,
1285945,
1299477,
},
["Chapter III Phase Shift Aura"] = {
82239,
},
["Transformar Câmera - Vashj'ir - Naz'jar versus Submarino"] = {
82251,
},
["Golpear Cristal Ressoante"] = {
82260,
},
["Medrisco Sufocante"] = {
82262,
},
["Almas Fundidas"] = {
82263,
},
["Floresta do Crepúsculo – Esganado por Noel"] = {
82266,
},
["Evocar Emerine"] = {
82269,
},
["Cortar Ver Invis de Missão 1"] = {
82270,
},
["Forçar Lançamento: Ver Invis de Missão 1"] = {
82271,
},
["Evocar Zaela Final e Atualizar Invis"] = {
82273,
},
["Evocar Krogg Final"] = {
82274,
},
["Generic - Dummy to Demon Creator"] = {
82279,
},
["Atualiza Mudança de Fase e Evoca PNJs"] = {
82283,
},
["Estase Elemental"] = {
82285,
},
["Uivando para a lua – Recuperar Detecção de Invis de Missão"] = {
82286,
},
["Resfriado"] = {
82287,
141371,
},
["Visão do Recrutador de Monte Corvo (Missão 01)"] = {
82288,
},
["Visão do Recrutador de Monte Corvo (Missão 02)"] = {
82289,
},
["Jogador Dá a Deixa para Garrosh 01"] = {
82290,
},
["Jogador Dá a Deixa para Garrosh 02"] = {
82291,
},
["Forçar Garrosh Deixa 01"] = {
82292,
},
["Invis Missão Uivando para a lua - Aceitar Cancelar"] = {
82293,
},
["Disparar Catapulta"] = {
82294,
124017,
},
["Morte do Draco Voador"] = {
82295,
},
["Forçar Garrosh Deixa 02"] = {
82296,
},
["Pedra do Trovão Explosiva"] = {
82297,
},
["Para longe do front: Disparar Catapulta - PNJ A"] = {
82298,
},
["Sangue Purulento"] = {
82299,
82337,
},
["Alliance Sub Camera Bunny Beam"] = {
82302,
},
["Lançamento Reverso de Montaria - Assento 2 - Genérico"] = {
82315,
},
["Guiar Veículo - Assento 2 - Do Lançamento Reverso Genérico"] = {
82316,
},
["Um Raptinho Batecauda: Abordar Fetiche Enterrado (A)"] = {
82323,
},
["Um Raptinho Batecauda: Criar Fetiche (A)"] = {
82324,
},
["Deixa para Lacaios Presa do Dragão Desaparecerem"] = {
82325,
},
["Um Raptinho Batecauda: Visual de Fetiche na Boca (A)"] = {
82328,
},
["Teleporte (Terra)"] = {
82329,
},
["Teleporte (Ar)"] = {
82330,
},
["Teleporte (Fogo)"] = {
82331,
},
["Teleporte (Água)"] = {
82332,
},
["Sangue Pútrido"] = {
82333,
263225,
263227,
263334,
269301,
269303,
300965,
},
["Orc Carregando Bloco de Pedra"] = {
82334,
},
["Sangrelorde Mandokir: Evocar Mandokir Correndo (A)"] = {
82340,
},
["Generic Quest Invisibility 4"] = {
82343,
},
["Fundir Saúde"] = {
82344,
},
["Para longe do front: Disparar Catapulta - PNJ B"] = {
82351,
},
["Sifão Sombrio"] = {
82354,
82355,
136319,
136987,
138312,
138313,
294119,
295312,
},
["Visual da Corrupção do Deus Antigo"] = {
82356,
},
["Felicidade"] = {
82357,
291561,
},
["Generic Quest Invisibility 6"] = {
82358,
},
["Desativado"] = {
82360,
156538,
210257,
241358,
245357,
247196,
267367,
274503,
305671,
326926,
332673,
462043,
1216492,
1236921,
1236978,
},
["Respiração Subaquática"] = {
82367,
86482,
},
["Esmagamento Gélido"] = {
82376,
204989,
222282,
},
["Enlamear"] = {
82383,
},
["Parar Coração"] = {
82393,
},
["Efeito de Afogamento Pós-sub"] = {
82398,
},
["Ver raptor: Teleportar para Fora A"] = {
82399,
},
["Transferir para Evento de Neptulon - Aliança"] = {
82400,
},
["Ver raptor: Teleportar para Fora H"] = {
82401,
},
["Magnetizado!"] = {
82403,
},
["Ver raptor: Teleportar para Fora Mestre"] = {
82404,
},
["Cosmetic - Chain Lightning (single)(long pre-cast)"] = {
82405,
},
["Escudo Reverso"] = {
82406,
},
["Choque Doloroso"] = {
82407,
127333,
},
["Raio Debilitante"] = {
82411,
155504,
155505,
324744,
346257,
364030,
369983,
},
["Criações Sombrias"] = {
82414,
82433,
},
["Onda Atenuadora"] = {
82415,
},
["Morte do Draco Voador, No Chão"] = {
82418,
},
["Efeito de Afogamento Pós-sub (Aliança)"] = {
82440,
},
["Teleportar Veículo com Câmera da Aliança 01"] = {
82449,
},
["Portal Presa do Dragão para Orgrimmar"] = {
82450,
},
["Transformar Tentóculo"] = {
82451,
},
["Crédito Pela Audiência com Therazane"] = {
82453,
},
["Visual do Portal para Orgrimmar"] = {
82454,
},
["Evocar Barcaça"] = {
82457,
354324,
},
["Brotos nunca mais: Erupção do Chão e então Aura de Desaparecimento"] = {
82458,
},
["Celebração no Porto Presa do Dragão"] = {
82472,
},
["Visibilidade do Portal Presa do Dragão"] = {
82477,
},
["Acima do meu salário: Táxi Aéreo"] = {
82501,
},
["Escavação da Liga dos Exploradores: Voo de Táxi"] = {
82504,
},
["Cinquenta Açoitamentos"] = {
82506,
},
["Impacto de Cho"] = {
82518,
86028,
},
["Impacto de Gall"] = {
82523,
86029,
},
["Fúria de Cho'gall"] = {
82524,
86027,
},
["Cosmético – Canalização Telúrica (Omni c/ efeitos do Mundo)"] = {
82526,
},
["Bolhas Submarinas de Lado"] = {
82527,
},
["Explosão Petrificante"] = {
82528,
82534,
},
["Raio de Olho"] = {
82529,
},
["Voltar-se para jogador aleatório"] = {
82530,
82532,
136393,
140764,
140772,
141064,
},
["Escuridão Envolvente"] = {
82531,
220308,
287876,
404171,
404173,
404176,
1226844,
1244997,
1264505,
1264522,
},
["Brotos nunca mais: Evocar Guardião de Guerra"] = {
82535,
},
["Guardião de Guerra"] = {
82537,
},
["VELHO_Comando para Matar"] = {
82538,
},
["Fetiche de Maywiki"] = {
82540,
},
["Impunidade do Crepúsculo"] = {
82548,
},
["Evocar Zoltrik + Draco"] = {
82553,
},
["Aura de Pedregulho"] = {
82555,
82556,
},
["Câmera de Canal de Raios"] = {
82557,
106506,
},
["Feitiço de Aparecimento de Gorjala do Desfiladeiro"] = {
82558,
},
["Desaparecimento de Gorjala do Desfiladeiro"] = {
82561,
},
["Desacelerar"] = {
82562,
126159,
333108,
333109,
372704,
372705,
432415,
},
["Trinchar carne"] = {
82563,
},
["Passeio de Pedregulho Elevador"] = {
82566,
},
["Aura Guardiã Genérica, Gatilho 98"] = {
82568,
},
["Fazer Ajudante Esperar"] = {
82569,
},
["Fazer Ajudante Seguir"] = {
82570,
},
["Cosmético – Rochas Xamânicas"] = {
82571,
},
["Armadilha do Crepúsculo Norte"] = {
82572,
},
["Armadilha do Crepúsculo Oeste"] = {
82573,
},
["Armadilha do Crepúsculo Sul"] = {
82574,
},
["Armadilha do Crepúsculo Leste"] = {
82575,
},
["Raio da Armadilha do Crepúsculo"] = {
82576,
},
["Reverse Cast Ride Camera Bunny (Seat 4)"] = {
82581,
84318,
},
["Andar na Câmera - Assento 4"] = {
82582,
94066,
},
["Kraken Camera Bunny Beam"] = {
82583,
},
["Guiar Veículo (Kraken versus Neptulon)"] = {
82584,
},
["Evoca Veículo de Draco de Pedra"] = {
82586,
},
["Bombas de Fumaça Asfixiante"] = {
82589,
},
["Forçar Lançamento de Evocar Dracos"] = {
82590,
},
["Cancelar Kit de Campanha da Companhia Bravo"] = {
82591,
82592,
},
["Malcriação"] = {
82604,
},
["Sumo Sacerdote Venoxis: Evocar Balão (H)"] = {
82605,
},
["Sumo Sacerdote Venoxis: Evocar Avião (A)"] = {
82606,
},
["Sumo Sacerdote Venoxis: Teleportar para Fora A"] = {
82607,
},
["Biplano da Liga dos Exploradores"] = {
82609,
},
["Arremetida do Javatusco"] = {
82610,
},
["Golpe Vingativo"] = {
82611,
},
["Orc Carregando um Fardo de Feno"] = {
82612,
},
["Enfardando Feno"] = {
82614,
},
["Golpe Concentrado"] = {
82615,
245331,
265371,
472047,
},
["Golpes Concentrados"] = {
82616,
124982,
124983,
255628,
255632,
384760,
},
["Visual do Portal para Presa do Dragão"] = {
82620,
},
["Portal de Orgrimmar para Presa do Dragão"] = {
82621,
},
["Peste das Eras"] = {
82622,
82637,
82640,
},
["Resgate o Petrarca... e o Sílex: Correntes da Mão Esquerda"] = {
82623,
},
["Resgate o Petrarca... e o Sílex: Correntes da Mão Direita"] = {
82624,
},
["Escudo de Plasma Aterrado"] = {
82626,
84427,
},
["Forçar Lançamento de Desaparecimento do Gatilho"] = {
82628,
},
["Bônus de Ataque da Torre"] = {
82629,
},
["Consumir Sangue do Deus Antigo"] = {
82630,
82634,
82659,
},
["Égide de Chamas"] = {
82631,
244383,
246707,
},
["Salto Flamejante"] = {
82635,
155596,
173220,
173221,
},
["Sauranok Está Visível"] = {
82638,
},
["Gosma Flamejante"] = {
82644,
94730,
},
["Dragonete de Elemêntio"] = {
82645,
84418,
},
["Ser raptor: Congelar Filhote"] = {
82646,
},
["Clima – Chuva Forte"] = {
82651,
},
["Guiar Veículo (Forçar Dono a Guiar, Sem Restrições)"] = {
82653,
88197,
213174,
},
["Sangue Ardente"] = {
82660,
82662,
96326,
96330,
98957,
99993,
105401,
105408,
137976,
143781,
143782,
143783,
143784,
238988,
353236,
390213,
},
["Impregnado de Chamas"] = {
82663,
413977,
},
["Coração de Gelo"] = {
82665,
82667,
209707,
209721,
287460,
287461,
289220,
289221,
299818,
1247799,
},
["Espigão de Escudo com Lâmina"] = {
82671,
},
["Teleporte com Defeito"] = {
82674,
1220498,
},
["Teleport (DND)"] = {
82677,
82678,
82679,
82680,
82681,
95066,
95067,
95068,
95069,
95070,
95071,
95072,
95073,
95074,
95075,
95076,
95077,
95078,
95079,
95080,
95081,
95082,
95083,
95084,
95085,
95086,
95087,
95088,
95089,
95090,
95091,
95092,
95093,
95094,
95095,
95096,
95097,
95098,
95099,
95100,
95101,
95102,
95103,
95104,
95105,
95106,
95107,
95108,
95109,
95110,
95111,
95112,
95113,
95114,
95117,
95118,
95119,
95120,
95121,
95122,
95123,
95124,
95125,
95126,
95127,
95128,
95129,
95130,
95131,
95132,
95133,
95134,
95135,
95136,
95137,
95138,
95139,
95140,
95141,
95142,
95143,
95144,
95145,
95146,
95147,
95148,
95149,
95150,
95151,
95152,
95153,
95154,
95155,
95156,
95157,
95158,
95159,
95160,
95161,
95162,
210765,
210767,
210771,
210775,
210776,
210778,
210782,
210785,
210793,
},
["Jogar Dinamite"] = {
82698,
267895,
273385,
},
["Bomba d'Água"] = {
82699,
82700,
405555,
405619,
},
["Mina Terrestre Detonante"] = {
82702,
},
["Atração das Marés"] = {
82703,
},
["Quebrar e Arremessar"] = {
82704,
},
["Mistura do Lépido"] = {
82705,
91106,
},
["Início de Teleporte Temporário"] = {
82709,
128799,
301062,
},
["Casquete de Gosma"] = {
82710,
},
["Evocar Seguidor Corrompido"] = {
82712,
},
["Esconder-se nas Sombras"] = {
82715,
},
["Aparecimento dos Hidrúnculos"] = {
82718,
},
["Aparecimento do Hidrúnculo"] = {
82719,
},
["Lançamento Reverso de Guiar Veículo (HC) no Criador de Demônio"] = {
82721,
},
["Olho da Tormenta"] = {
82724,
89107,
136824,
192304,
192305,
200682,
200715,
200901,
200902,
200906,
200911,
203955,
203963,
211127,
295919,
296393,
300498,
300499,
371355,
376129,
381708,
394938,
404584,
420610,
1323050,
},
["Bombardeio do Crepúsculo"] = {
82725,
82743,
1218604,
1218605,
1218609,
},
["Mestre do Bombardeio do Crepúsculo"] = {
82727,
},
["Sopro Flamejante do Crepúsculo"] = {
82730,
85349,
},
["Aura do Sopro Flamejante do Crepúsculo"] = {
82740,
85350,
},
["Temporizador do Sopro Flamejante do Crepúsculo"] = {
82741,
},
["Língua Marcada"] = {
82744,
},
["Cobrir com Gelo"] = {
82746,
92548,
388316,
388379,
388381,
388459,
391804,
1247798,
},
["O Machado da Mutilação Terrena"] = {
82747,
},
["Soro do Tormento"] = {
82750,
93585,
277111,
},
["Hidro Lança"] = {
82752,
125988,
},
["Ritual de Sangria"] = {
82753,
93587,
},
["Sanguessugas Ferozes"] = {
82754,
},
["Evocar Sanguessugas Ferozes"] = {
82757,
},
["Temporizador do Sopro Flamejante do Crepúsculo, Curto"] = {
82758,
},
["Mistura de Raiva Incontida"] = {
82759,
},
["Salto do Leviatã"] = {
82761,
},
["Peste Infecciosa"] = {
82768,
82769,
},
["Gatilho do Início do Voo"] = {
82770,
},
["Geodomo - Visual da Pedra da Tempestade"] = {
82771,
82780,
},
["Congelado"] = {
82772,
125234,
129091,
129092,
129148,
149939,
150464,
150465,
150466,
151107,
154817,
165266,
174050,
174955,
184641,
184799,
187776,
196314,
200354,
202037,
219812,
222538,
236666,
245530,
251709,
283375,
295807,
298018,
305781,
440579,
466571,
1244439,
1259638,
1271762,
1271763,
},
["Gatilho do Grito do Início do Voo"] = {
82773,
},
["Ilustre Grão-mestre Engenheiro"] = {
82775,
},
["Pular nos Dracos!"] = {
82776,
82779,
},
["Lançamento Reverso de Guiar Veículo, Assento 2"] = {
82778,
106617,
319954,
},
["Recolher os mortos: FX de Saque"] = {
82781,
},
["Sentindo-se Estranho"] = {
82783,
},
["Bebe-poder"] = {
82784,
},
["Emborrachado"] = {
82785,
},
["Raio de Naz'jar 01"] = {
82787,
},
["Disfarce Inteligente de Planta"] = {
82788,
},
["Túnel de Boca"] = {
82790,
},
["Chamar Crocolisco"] = {
82791,
},
["Chamar Falcão"] = {
82792,
},
["Tiro de Fogo Ramificado"] = {
82794,
277113,
},
["Muito Queimado"] = {
82795,
},
["Garrafoice"] = {
82796,
},
["Mordida com Pulo"] = {
82797,
98701,
248471,
},
["Olhos Arregalados"] = {
82798,
},
["Feromônio Potente de Murloc"] = {
82799,
},
["Picareta do Capataz"] = {
82801,
},
["Rajada de Açoites"] = {
82802,
82803,
207658,
207659,
415568,
415570,
},
["Invis de Missão Anduin Wrynn"] = {
82804,
},
["Murloc Pheromone Mass Trigger"] = {
82805,
},
["Escoltando o Príncipe"] = {
82806,
},
["Resplandecência"] = {
82807,
82808,
},
["Anduin na Sala do Trono"] = {
82809,
},
["Esporo Selvagem"] = {
82810,
},
["Sonhos Corrompidos"] = {
82811,
},
["Malevolência Incandescente"] = {
82813,
},
["Crédito Pela Escolta do Demônio do Vento"] = {
82814,
},
["Reprimenda Gelada"] = {
82817,
},
["Virar-se de Costas para o Alvo Atual"] = {
82818,
},
["Virar-se de Costas para Mim"] = {
82819,
},
["Campo de Invisibilidade"] = {
82820,
84348,
84424,
},
["Evocar Anduin [Sala do Trono]"] = {
82823,
},
["Recolher os mortos: Evocar Cadáver de Irmã Risonha."] = {
82824,
},
["Forçar Jogador a Atualizar Auras"] = {
82826,
103068,
},
["Chamar Impacto de Raio"] = {
82827,
},
["Poeira Sufocante"] = {
82829,
192799,
192800,
},
["Trombada Esmagadora"] = {
82830,
},
["Estado de Explosão de Poeira"] = {
82831,
},
["Toxicologia"] = {
82832,
82833,
},
["Vórtice de Areia (Duplo com Contrabalanço)"] = {
82835,
},
["Vulnerável"] = {
82840,
118676,
124802,
179512,
229495,
238247,
286004,
286186,
307197,
373702,
373705,
1253045,
1289510,
1292190,
},
["Trombada Rochosa"] = {
82841,
257549,
},
["Subir no Balão de Resgate do Foguete"] = {
82842,
},
["Nuvem Tempestuosa de Raio de Uldum (Grande)"] = {
82843,
},
["Disparo Tóxico"] = {
82844,
},
["O Machado da Mutilação Terrena: Retorno do Machado"] = {
82845,
},
["Visões de Agamaggon"] = {
82846,
},
["Cosmético – Expressão de Impacto de Alvo – Ponto (Somente Animação)"] = {
82849,
},
["Fixação Flamejante"] = {
82850,
},
["Uno com a terra: Evocar Veículo Terrestre"] = {
82852,
},
["Uno com a terra"] = {
82853,
},
["Rompimento do Campo"] = {
82854,
},
["Ofuscante"] = {
82855,
},
["Salto Infernal"] = {
82856,
82857,
87645,
87647,
87650,
87653,
},
["Ímpeto Infernal"] = {
82859,
82860,
88579,
},
["Evocar Berserker Espetosso"] = {
82861,
},
["Uno com a terra: Aura de Escavar de Veículo Terrestre"] = {
82863,
},
["Proteção contra Batida Empaladora"] = {
82864,
},
["Transformação de Elemental do Ar"] = {
82865,
},
["Nascimento do Elemental Vingativo"] = {
82866,
85981,
},
["Armadilha do Crepúsculo"] = {
82869,
83852,
},
["Evocar Grifo de Anduin"] = {
82870,
},
["Mirando Visgo Cáustico"] = {
82871,
},
["Evocar Berserker Espetosso: Míssil"] = {
82875,
},
["Barragem da Fenda"] = {
82878,
},
["Ataques corpo a corpo de Chimaeron"] = {
82879,
},
["Estado de Chama Sombria"] = {
82880,
},
["Quebrar"] = {
82881,
110514,
328595,
333837,
343931,
434651,
1262624,
},
["Óculos de Godfrey"] = {
82888,
},
["Mortalidade"] = {
82890,
82934,
},
["Evocar Veículo de Redemoinho de Vashj'ir"] = {
82891,
},
["Atualizar Vínculo para o Solar dos Greymane"] = {
82892,
},
["Atualizar Auras da Zona – FdA"] = {
82896,
},
["Teleportar Sob Redemoinho"] = {
82903,
},
["Habilidades de Khímaron"] = {
82904,
},
["Gatilho de Evocar Veículo de Redemoinho de Vashj'ir"] = {
82905,
},
["Míssil de Visgo Cáustico"] = {
82913,
},
["Sangue Apodrecendo"] = {
82914,
},
["Teleporte 2"] = {
82916,
},
["Em respeito aos mortos: FX de Saque - Dinis, o Purificador"] = {
82917,
},
["Corrupção Pulverizada"] = {
82919,
},
["Bombardeio"] = {
82921,
106729,
106866,
106885,
116633,
119512,
119798,
120199,
120200,
120202,
120559,
126824,
126826,
126827,
126828,
126829,
126830,
126831,
126837,
129244,
129612,
133556,
133557,
147088,
147122,
147131,
147132,
147133,
147135,
147138,
147139,
147140,
148301,
148302,
148310,
148311,
156640,
156641,
156657,
156659,
156660,
156821,
171876,
171879,
180282,
180285,
180358,
180359,
184281,
197786,
197787,
197788,
229283,
229285,
229286,
229287,
229288,
229290,
229291,
235077,
235078,
240230,
249666,
249667,
249668,
249671,
251624,
254996,
262521,
262548,
265918,
265919,
265921,
265922,
265925,
265926,
265930,
267271,
267447,
269144,
275471,
275588,
275591,
275592,
275656,
275657,
275658,
275663,
275664,
275668,
275669,
279616,
279617,
280631,
284724,
284726,
285826,
285827,
285828,
286279,
286281,
286292,
286299,
286300,
286329,
286360,
286362,
286383,
286384,
286385,
289779,
290030,
290233,
290236,
290237,
290239,
327757,
327760,
327763,
327764,
327789,
355167,
355173,
356200,
378880,
386875,
404443,
405804,
412251,
430222,
430228,
468131,
468135,
468136,
473714,
1288342,
1288347,
1288348,
1296949,
1296951,
},
["Tão sozinho: Canalizar Corda"] = {
82922,
},
["Explosão de Bomba Viva"] = {
82923,
},
["Morte Instantânea Montes Gêmeos"] = {
82927,
135352,
135354,
},
["Um certo tchan: Explosão de Caldeirão"] = {
82933,
},
["Visgo Cáustico"] = {
82935,
244838,
244849,
301352,
301393,
301406,
301869,
},
["Um certo tchan: Projétil de Caldeirão"] = {
82936,
},
["Pirataria"] = {
82942,
},
["Cárcere de Gelo Cosmético"] = {
82950,
},
["AoBB: Pirata Worgen Bêbado Cantando"] = {
82951,
},
["Molas"] = {
82952,
},
["Tinta de Ozumat"] = {
82953,
},
["Evocar Espreitador das Profundezas Azjentus"] = {
82956,
},
["Enviar Ping de Sira'kess 000"] = {
82957,
},
["Enviar Ping de Sira'kess 000 (Mestre)"] = {
82958,
},
["O Lobo - Jogador Troca Assento"] = {
82959,
},
["Salto da Introdução de Ulthok"] = {
82960,
},
["Tem Doce"] = {
82961,
82962,
82966,
},
["Gatilho de Durak"] = {
82963,
},
["Enviar Ping de Lady Naz'jar 000"] = {
82964,
},
["Enviar Ping de Lady Naz'jar 000 (Mestre)"] = {
82965,
},
["Enviar Ping de Lady Naz'jar 001"] = {
82967,
},
["Enviar Ping de Lady Naz'jar 001 (Mestre)"] = {
82968,
},
["Transformação de Durak"] = {
82969,
},
["Tem Doce – Posso Pegá Um?"] = {
82970,
},
["Espírito de Agamaggan"] = {
82971,
},
["Impacto Elétrico"] = {
82973,
289153,
460847,
460863,
460873,
},
["Janela Quebra"] = {
82974,
},
["Evocar Espreitador das Profundezas Zin'jatar"] = {
82975,
},
["Evocar Feitor Idra'kess"] = {
82976,
},
["Evocar Sacerdotisa da Maré Sira'kess"] = {
82977,
},
["Cosmético – Estado Alpha 25%"] = {
82978,
110277,
110533,
},
["Generic Quest Invisibility, Magic"] = {
82979,
},
["Ambiente Submarino"] = {
82983,
},
["Aura de Exclusão do Túnel Norte"] = {
82990,
},
["Aura de Exclusão do Terraço Noroeste"] = {
82991,
},
["Câmera de Liam"] = {
82993,
},
["Forçar Lançamento Câmera de Liam"] = {
82994,
},
["Evocar Balão de Resgate, Horda"] = {
82995,
},
["Cavalgar Tentáculo"] = {
82996,
83040,
},
["Forçar Lançamento de Evocar Balão de Resgate, Horda"] = {
82997,
},
["Corda de Suprimento de Ar do Sambino"] = {
82998,
},
["Ver Invis de Missão 14"] = {
82999,
83365,
84035,
84501,
86876,
89153,
91947,
98352,
98354,
98549,
},
["Crédito por Defender a Fissura"] = {
83000,
},
["Arma Infecciosa"] = {
83011,
},
["Expectativa da Batalha"] = {
83020,
83022,
},
["Verificação de Mudança de Forma"] = {
83023,
},
["Naz'jar versus Sub 01"] = {
83024,
},
["Topógrafa Morre"] = {
83025,
},
["Transformar Câmera - Vashj'ir - Naz'jar versus HORDA Sub"] = {
83026,
},
["Teleportar HORDA Veículo com Câmera"] = {
83028,
},
["Horde Sub Camera Bunny Beam"] = {
83029,
},
["Horde Sub Camera Bunny Beam 01"] = {
83030,
},
["Efeito de Afogamento Pós-sub (HORDA)"] = {
83031,
},
["Transferir para Evento de Neptulon - HORDA"] = {
83032,
},
["Fase 20 - Evento de Neptulon - Aliança"] = {
83033,
},
["FDA Evocar Câmera de Jogador HORDA"] = {
83034,
},
["Summon Camera Bunny - HORDE"] = {
83035,
},
["Naz'jar Camera Bunny Beam H"] = {
83036,
},
["Kraken Camera Bunny Beam HORDE"] = {
83037,
},
["Raio de Naz'jar HORDA 00"] = {
83038,
},
["Guiar Veículo (Kraken versus Neptulon) HORDA"] = {
83039,
},
["Raio de Naz'jar 01 HORDA"] = {
83041,
},
["Detecção de Invisibilidade de Missão 6"] = {
83042,
89969,
},
["Detecção de Invisibilidade 8"] = {
83043,
},
["FDA Ver Invis de Missão 8"] = {
83044,
},
["AOE Ver Invis de Missão 6"] = {
83045,
},
["Explosão de Nuvens"] = {
83048,
83051,
83790,
124065,
420115,
420119,
420120,
420129,
420131,
420133,
},
["Dun Morogh – Vale Cristálgida – Forçar Lançamento de Crédito de Julgamento"] = {
83052,
},
["Dun Morogh – Vale Cristálgida – Periódico de Crédito de Julgamento"] = {
83053,
},
["Efeito de Gelo Cosmético"] = {
83056,
},
["Efeito de Nuvem de Gelo Cosmético"] = {
83065,
},
["Bebê de Volta"] = {
83072,
109810,
404278,
},
["Deixa de Fuga de Jogador"] = {
83075,
96614,
96746,
115558,
},
["Não que...: Aura de Milho"] = {
83076,
},
["Não que...: Aura de Maçã"] = {
83079,
},
["Generic Quest Invisibility 15"] = {
83080,
},
["Ver Invis de Missão 15"] = {
83081,
83671,
84712,
86879,
89184,
91948,
98361,
98550,
},
["Evocar Zumbis"] = {
83086,
},
["Pele Viscosa"] = {
83088,
},
["Spam de Fogo Lunar"] = {
83091,
},
["Escavar Terra"] = {
83095,
118646,
164276,
194175,
202142,
281397,
361396,
460183,
},
["Para-raios"] = {
83099,
89666,
89667,
89668,
89690,
96698,
105342,
105343,
109180,
116569,
123489,
156498,
156501,
156505,
156507,
156509,
156733,
168391,
168466,
197209,
197568,
210689,
211466,
211499,
212943,
260073,
260074,
260075,
278205,
278206,
278207,
301502,
301503,
311249,
311250,
356703,
359032,
372142,
372839,
374873,
374875,
385313,
385314,
385316,
386178,
386179,
386180,
396282,
396284,
396289,
396290,
443471,
443472,
443473,
443498,
443503,
1249381,
1316412,
1316413,
1316415,
},
["Cancelar Visão de Aura Modificada"] = {
83102,
85559,
},
["Doença Latente: Evocar Emaranhado de Peste"] = {
83105,
},
["Granada de Mão"] = {
83108,
},
["O fluxo interminável: Crédito pela Morte"] = {
83109,
},
["Visual de Mina Terrestre Tol'vir"] = {
83110,
},
["Gatilho de Busca do Jogador de Minas Terrestres"] = {
83111,
},
["Efeito de Busca do Jogador de Minas Terrestres"] = {
83112,
},
["Más Intenções"] = {
83113,
338576,
},
["Pônei Inflável Irresistível: Atrair Filhote de Naga 03"] = {
83115,
},
["Pônei Inflável Irresistível: Atrair Filhote de Naga 04"] = {
83116,
},
["Eu sou um Portal do Crepúsculo"] = {
83117,
},
["Aura de Montaria de Ozumat"] = {
83119,
},
["Impacto do Globo de Ozumat"] = {
83120,
},
["Evocar Necroguarda de Andorhal"] = {
83121,
},
["Arremessar Minas Terrestres"] = {
83122,
},
["Impacto do Globo de Ozumat Periódico"] = {
83126,
},
["Visual do Espreitador da Onda de Choque"] = {
83127,
},
["Efeito de Evocação Periódico do Visual da Onda de Choque"] = {
83128,
},
["Gatilho de Evocação Periódico do Visual da Onda de Choque"] = {
83129,
},
["Evocar Alvo da Onda de Choque N"] = {
83131,
},
["Evocar Alvo da Onda de Choque S"] = {
83132,
},
["Evocar Alvo da Onda de Choque L"] = {
83133,
},
["Evocar Alvo da Onda de Choque O"] = {
83134,
},
["Evocar Defensor de Andorhal"] = {
83135,
},
["Cutilada Tripaberta"] = {
83136,
83939,
},
["Mod Velocidade 100%"] = {
83141,
1310383,
},
["Pônei Inflável Irresistível: FX de Saque"] = {
83142,
},
["Script Mestre Soldado Renegado"] = {
83149,
83997,
84139,
84140,
},
["Soldado Renegado (Homem, Humano 01)"] = {
83150,
},
["Absorve Tempestades"] = {
83151,
},
["Soldado Renegada (Mulher, Humana 01)"] = {
83152,
},
["Velocidade de Nado 65"] = {
83159,
},
["Soldado Renegado (Homem, Humano 02)"] = {
83163,
},
["Soldado Renegado (Homem, Humano 03)"] = {
83164,
},
["Soldado Renegado (Homem, Humano 04)"] = {
83165,
},
["Soldado Renegada (Mulher, Humana 02)"] = {
83166,
},
["Soldado Renegada (Mulher, Humana 03)"] = {
83167,
},
["Soldado Renegada (Mulher, Humana 04)"] = {
83168,
},
["Tempestade da Tormenta"] = {
83170,
83406,
83414,
83446,
84512,
84616,
165329,
165330,
188212,
},
["Armadilha Mística"] = {
83171,
83644,
},
["Encontrar Raposa-de-cauda-branca"] = {
83172,
},
["Reviver Renegado"] = {
83173,
83993,
84143,
84197,
85197,
85411,
85950,
274625,
},
["Aura de Encontrar Raposa-de-cauda-branca"] = {
83174,
},
["Acovardar"] = {
83175,
177586,
177958,
248724,
250247,
260619,
262090,
265543,
292042,
310175,
330722,
365210,
423472,
431003,
460523,
1223432,
1303864,
},
["Posicionar Barris do Trépido"] = {
83176,
},
["Quem precisa de caldeirões: Tambores Posicionados"] = {
83230,
},
["Campo Pedravil – Radiação Verde (Muito Grande)"] = {
83234,
},
["Cosmético – Estado do Vértice Roxo"] = {
83237,
},
["Buraco Negro Branco"] = {
83238,
},
["Carregar para janela"] = {
83240,
83653,
},
["Pular para o chão"] = {
83241,
83652,
144956,
145231,
161346,
162742,
181436,
},
["Chamar Ajudante 2"] = {
83242,
321186,
},
["Chamar Ajudante 3"] = {
83243,
},
["Chamar Ajudante 4"] = {
83244,
},
["Chamar Ajudante 5"] = {
83245,
},
["Ver Invis de Missão 11"] = {
83304,
83937,
84890,
84907,
85356,
85753,
85806,
85967,
86836,
87007,
87425,
87692,
89700,
90845,
91868,
97466,
98510,
},
["Generic Quest Invisibility 11"] = {
83305,
},
["Ver Invis de Missão 12"] = {
83322,
83938,
85797,
86837,
87428,
97523,
98512,
},
["Generic Quest Invisibility 12"] = {
83323,
},
["Duro Impacto"] = {
83339,
},
["Evocar Ajudante Murloc Periódico"] = {
83357,
83416,
},
["Efeito de Evocar Murloc"] = {
83358,
},
["Gatilho de Evocar Murloc"] = {
83360,
},
["Totem do Fogo"] = {
83361,
120217,
},
["Geodomo - Intro Câmera"] = {
83362,
},
["Canal Dummy Genérico"] = {
83363,
},
["Ver Invis de Missão 13"] = {
83364,
84019,
85818,
86875,
91898,
98344,
98347,
98513,
},
["Uivo do Dimetrodonte"] = {
83367,
224933,
},
["Visual de Arremessar"] = {
83371,
},
["Totem da Terra"] = {
83373,
120218,
},
["Totem da Água"] = {
83374,
97499,
120214,
},
["Totem do Ar"] = {
83375,
120219,
443880,
},
["Assento 3"] = {
83376,
},
["Forçar Lançamento Assento 3"] = {
83377,
},
["Assento 4"] = {
83379,
},
["Forçar Lançamento Assento 4"] = {
83380,
},
["Saída de Vapor"] = {
83382,
83383,
92399,
92401,
147865,
147866,
153160,
222091,
222092,
293602,
393751,
393752,
393997,
437107,
452882,
1286890,
1286892,
1286893,
1286894,
1294228,
1294231,
1294232,
},
["Crédito de Boas-vindas a Pinhaprata"] = {
83384,
},
["Forçar Lançamento Intro Camera"] = {
83390,
},
["Maruut Conversation Credit"] = {
83407,
},
["Não que...: Evocar Abóbora Debulhadora"] = {
83409,
},
["Não que...: Evocar Espectro da Maçã"] = {
83410,
},
["Não que...: Evocar Espreitalo Milharino"] = {
83411,
},
["Forçar Voo"] = {
83412,
},
["Catedral do Canal Sombrio da Patrulheira Sombria Velonara gjc"] = {
83413,
},
["Subjugar Vontade"] = {
83432,
84246,
},
["Efeito de Evocar Ajudante Lt"] = {
83435,
},
["Evocar Ajudante Lt Periódico"] = {
83436,
},
["Gatilho de Evocar Ajudante Lt"] = {
83437,
},
["Evocar Ajudante do Lançador Periódico"] = {
83440,
},
["Gatilho de Evocar Ajudante do Lançador"] = {
83441,
},
["Efeito de Evocar Ajudante do Lançador"] = {
83442,
},
["Libertar Dragão"] = {
83447,
83589,
83590,
83591,
},
["Forma Aquática (Visual)"] = {
83448,
},
["Forçar Jogador a Evocar Anduin"] = {
83451,
},
["Escoltando Zen'Kiki"] = {
83456,
83819,
},
["Sem Custo de Mana, Regeneração de Mana"] = {
83458,
},
["Garra Emaranhadora"] = {
83463,
159068,
169632,
169635,
},
["Correntes Mágicas"] = {
83464,
83467,
84238,
86802,
86803,
86805,
},
["Busca de Evocação da Onda de Choque"] = {
83466,
},
["Instrutor de Mísseis Arcanos"] = {
83470,
},
["Ventos Açoitantes"] = {
83472,
83498,
375569,
},
["Agro de Ciclone"] = {
83475,
},
["Ejetar Passageiros 3-8"] = {
83477,
},
["Explosão d'Água (Baixo)"] = {
83479,
},
["Enviar Ping de Tempestário"] = {
83483,
},
["O pior druida: Morte de Vida Selvagem"] = {
83484,
},
["Aura Guardiã de Zen'Kiki"] = {
83485,
},
["Interromper Portão"] = {
83883,
},
["Táxi Bicoafiado – Acampamento para Jintha'Alor – Forçar Lançamento"] = {
83486,
},
["Extermínio"] = {
83489,
83490,
306740,
},
["Chamar Ventos"] = {
83491,
},
["Bênção de Al'Akir"] = {
83493,
},
["Táxi: Ninho da Águia até Posto Avançado Penafúria"] = {
83496,
},
["Pelego de Vidro"] = {
83497,
},
["Ventos Revoltos"] = {
83500,
160948,
167203,
296389,
328576,
359592,
455631,
},
["Chama Eterna"] = {
83503,
156322,
187053,
187054,
315209,
461432,
},
["Pestilência de Ozumat"] = {
83506,
83518,
83525,
83561,
83585,
83607,
83608,
83672,
},
["Poder Inatural"] = {
83507,
299150,
299151,
},
["Sem Custo de Mana"] = {
83511,
},
["Cure-me!"] = {
83514,
83517,
84281,
129534,
},
["Libertação de Escravo"] = {
83522,
},
["Névoa de Ruinerva"] = {
83523,
},
["Evocar Pestilência de Ozumat"] = {
83524,
83606,
},
["Areias Cintilantes"] = {
83567,
},
["[DND] Falling"] = {
83569,
},
["Preparado de Praga"] = {
83573,
83575,
},
["Adesivo Acidífero"] = {
83574,
},
["Interrogando"] = {
83577,
130713,
247396,
1282106,
},
["Aterrado"] = {
83581,
116610,
139252,
194899,
204719,
},
["Evocar Morcego Renegado"] = {
83584,
},
["Divagação Insana"] = {
83586,
},
["Interrogar escravo"] = {
83588,
},
["Ascensão Terrena"] = {
83593,
},
["Caminhada Sombria"] = {
83599,
87543,
},
["Aura de Morcego Renegado"] = {
83600,
},
["Dilação Temporal"] = {
83601,
210339,
210345,
233296,
233297,
233298,
357170,
361029,
393828,
},
["Evocação de Arremessar Minas Terrestres"] = {
83602,
},
["Toque de Pedra"] = {
83603,
},
["Evocar Mustangue de Amparo"] = {
83604,
},
["Relinchar"] = {
83605,
},
["Veneno Atrófico"] = {
83609,
381637,
392388,
},
["Humano Carregando um Barril"] = {
83610,
},
["Cegueira Etérea"] = {
83611,
},
["Ventos Ciclônicos"] = {
83612,
84092,
},
["Humano Carregando uma Tábua"] = {
83615,
},
["Matar Aranha"] = {
83621,
},
["Golpe Elétrico"] = {
83624,
83625,
},
["Banho de Sangue"] = {
83639,
83640,
90394,
90395,
90923,
90925,
113344,
114056,
114084,
160247,
186727,
186728,
197039,
272554,
315261,
335096,
381626,
461288,
473995,
474001,
1213797,
1213832,
},
["Crédito pela Morte de Matar Aranha"] = {
83642,
},
["Espuma Escorregadia"] = {
83643,
83645,
274507,
274516,
},
["Gatilho do Alvo de Arremessar Minas Terrestres"] = {
83646,
},
["Efeito de Evocação de Ajudante Pipa"] = {
83647,
},
["Gatilho de Evocar Ajudante Pipa"] = {
83648,
},
["Evocação de Ajudante Pipa Periódico"] = {
83649,
},
["Golpe Furioso"] = {
83650,
85288,
85384,
96103,
121445,
316452,
316453,
},
["Velocidade de Atração de Aparecimento de Ajudante"] = {
83651,
},
["Punho de Martelo"] = {
83654,
83655,
117219,
141104,
},
["Evocar Espíritos Flamejantes"] = {
83656,
},
["Fitaverno"] = {
83657,
},
["Evocar Câmera de Final de Templo"] = {
83659,
},
["Evocação Dracônica"] = {
83660,
},
["Test Missile"] = {
83663,
},
["Sopro de Koristrasza"] = {
83664,
},
["Visual de Atrair Ajudante"] = {
83665,
},
["Verificação de Frigífero"] = {
83674,
},
["Deixa para Interrogatório de Anduin"] = {
83679,
},
["Definir Vida (Aleatório 75-100%)"] = {
83680,
},
["Fogaçoite"] = {
83690,
170080,
171084,
470207,
},
["Ataque Frenético"] = {
83693,
107120,
107121,
125900,
125902,
134983,
146527,
146531,
146535,
146536,
236720,
236725,
279051,
279052,
279056,
279061,
340056,
391140,
409756,
},
["Prelúdio para Fogaçoite"] = {
83694,
},
["Temporizador de Câmera de Final de Templo"] = {
83696,
},
["Caixote de Trogg"] = {
83699,
},
["Mudança de Fase: Conclusão do Templo"] = {
83700,
},
["Cosmético - Kit de Animação de Estátua de Uldum"] = {
83702,
87617,
87640,
},
["Sobre a água"] = {
83704,
},
["Sopro Chamuscante"] = {
83707,
83855,
143767,
294480,
294482,
372201,
372202,
372203,
395184,
405708,
},
["Interrogatório de Anduin"] = {
83708,
},
["Rachar Terra"] = {
83714,
83736,
84175,
141913,
141916,
153600,
153632,
153636,
153637,
},
["Bomba Pestilenta"] = {
83716,
266459,
266926,
266948,
266953,
267648,
277542,
277553,
328489,
328498,
328501,
332310,
332330,
341408,
357608,
},
["Asas de Chamas"] = {
83729,
98619,
98624,
98630,
170819,
170820,
221844,
},
["Cosmético – Base de Estado de Raio Ígneo"] = {
83740,
},
["Cosmético – Base de Estado de Raio de Gelo"] = {
83741,
},
["Cosmético – Base de Estado de Raio Elétrico"] = {
83742,
},
["Cosmético – Base de Estado de Raio de Chamas do Crepúsculo"] = {
83743,
},
["Proteção da Água"] = {
83745,
},
["Proteção do Ar"] = {
83746,
},
["Minitake"] = {
83747,
},
["Evocar Sicária Iório"] = {
83751,
},
["Evocar Crowley"] = {
83752,
84055,
85877,
187008,
187011,
187020,
},
["Evocar Dentessangue"] = {
83753,
84054,
85878,
90209,
},
["Desaparecimento de Todas as Evocações"] = {
83754,
83770,
83840,
83935,
84011,
84065,
84066,
84173,
84174,
84940,
85080,
85165,
85166,
85520,
85865,
90204,
90749,
91357,
91392,
97583,
168608,
},
["Cancelar Evocação"] = {
83755,
},
["Evocar Esconderijo"] = {
83756,
},
["Combata fogo, água e ar com...: Haethen Kaul - Boneco de Seta d'Água"] = {
83757,
},
["Combata fogo, água e ar com...: Haethen Kaul - Boneco de Seta de Fogo"] = {
83758,
},
["Combata fogo, água e ar com...: Haethen Kaul - Boneco de Seta de Ar"] = {
83759,
},
["Aura de Matar Aranha"] = {
83761,
},
["Evocar Crowley/Mestre Dentessangue"] = {
83762,
},
["Armoire Camera"] = {
83763,
83764,
84103,
84111,
},
["Combata fogo, água e ar com...: Haethen Kaul - Boneco de Seta de Terra"] = {
83765,
},
["Forma de Urso (Visual)"] = {
83766,
},
["Armore Camera"] = {
83768,
83769,
84104,
84112,
},
["Mustangue de Amparo"] = {
83771,
},
["Conversation Trigger 01"] = {
83773,
83774,
83782,
84076,
},
["Conversation Trigger 02"] = {
83775,
83777,
83955,
84077,
85602,
},
["Conversation Trigger 03"] = {
83779,
83787,
85604,
},
["Dardo de Zarabatana Tóxico"] = {
83780,
},
["Lançamento Reverso de Guiar Veículo"] = {
83781,
83904,
84109,
84470,
84898,
91945,
119963,
183933,
192549,
198177,
211703,
296886,
304226,
305113,
465246,
},
["Conversation Trigger 04"] = {
83784,
85202,
85606,
},
["Kill Credit Yorick"] = {
83786,
},
["Esconder-se no Armário"] = {
83788,
},
["Pisar em Cogumelo"] = {
83789,
},
["Seta de Ar"] = {
83791,
83822,
},
["Encher um Saco de Crescimento Miraculoso dos Verlok"] = {
83792,
},
["Armoire Invis"] = {
83793,
},
["Fervor Fúngico"] = {
83796,
},
["Cuspe de Kirtonos"] = {
83797,
},
["Seta de Terra"] = {
83799,
301888,
392530,
},
["Aura de Cuspe de Gárgula"] = {
83800,
},
["Tococharco"] = {
83803,
},
["Armapíleo"] = {
83804,
},
["Truquetrufa"] = {
83805,
},
["Cosmético – Canal do Ar"] = {
83809,
},
["Cosmético – Canalização de Água"] = {
83810,
},
["Cosmético – Canalização Ígnea"] = {
83811,
},
["Ursovil Cativo Libertado"] = {
83813,
},
["Terra Esmagadora"] = {
83824,
165314,
165346,
240634,
240636,
240653,
240688,
374238,
409258,
},
["Teia de Tremeteia"] = {
83826,
83827,
},
["Entranhas de Vaca Visíveis"] = {
83828,
},
["Lobo do Mar Bêbado"] = {
83829,
83831,
83832,
},
["Neblina Martelo Feroz Cosmética"] = {
83830,
},
["Evocar Caixote Orc"] = {
83835,
},
["Evocar Artilheiro do Crepúsculo"] = {
83836,
},
["Pegar Caixote Orc"] = {
83837,
83838,
},
["Lobinho do Mar Orc"] = {
83839,
},
["Kill Credit Sea Dog Crate"] = {
83843,
},
["Encerrar Emboscada"] = {
83846,
},
["Posicionar Carne de Basilisco"] = {
83851,
},
["Fogo da Maré do Norte"] = {
83859,
},
["Aguilhão Pétreo"] = {
83861,
170925,
170926,
170927,
170928,
343060,
343063,
343067,
369674,
},
["Gatilho Lobinho do Mar"] = {
83865,
},
["Inativo 1,25 s - Explodir"] = {
83880,
83881,
},
["Passando Mal"] = {
83885,
89491,
255503,
287027,
},
["Crédito pelo Portão do Crepúsculo"] = {
83886,
},
["Portão Elemental Completo"] = {
83887,
},
["Mulgore – Vale Cristálgida – Crédito Periódico de Julgamento"] = {
83888,
},
["Inativo 1,5 s - Explodir"] = {
83890,
83891,
},
["Inativo 1,75 s - Explodir"] = {
83892,
83893,
},
["Inativo 2 s - Explodir"] = {
83894,
83895,
},
["Efeito de Consumição"] = {
83900,
},
["Trombada de Barril"] = {
83901,
},
["Libertar Frango do Mato Mutante Doente"] = {
83902,
},
["Explosão do Frango do Mato!"] = {
83903,
},
["Boca de Gorjala"] = {
83907,
},
["Eliminar Surto das Marés"] = {
83909,
},
["Cancelar Cavalgada Consumição"] = {
83911,
},
["Aura de Entrada"] = {
83912,
},
["Aura de Saída"] = {
83913,
},
["Aguilhão Cerebral"] = {
83915,
},
["Eavesdropping Credit"] = {
83916,
},
["Lançar Shuriken"] = {
83918,
114014,
118914,
121300,
193411,
193412,
},
["Libertar Vítima Encasulada"] = {
83919,
83921,
83927,
},
["Arremessar Bananas"] = {
83920,
},
["Lâmina Encharcada de Grogue"] = {
83930,
},
["Evocar Currupacos"] = {
83932,
},
["Posicionar Estandarte da Harmonia Telúrica"] = {
83934,
},
["Reforçar"] = {
83942,
83943,
},
["Lar Acelerado"] = {
83944,
},
["Rápida e Mortal"] = {
83950,
84559,
},
["Correio da Guilda"] = {
83951,
},
["Envolto em Sombras"] = {
83952,
158550,
},
["Justiça Seja Feita"] = {
83953,
118483,
},
["Sopro Superaquecido"] = {
83956,
},
["Chamas Dançantes"] = {
83957,
83962,
84106,
120348,
149975,
149980,
150529,
217603,
217607,
246654,
},
["Banco Móvel"] = {
83958,
},
["Menção Honrosa"] = {
83959,
83960,
},
["Difusão de Ágata"] = {
83978,
},
["Vínculo das Val'kyren"] = {
83979,
84204,
},
["Evocar Navestruz"] = {
83980,
},
["Evocar Ágata"] = {
83982,
85152,
85870,
91768,
},
["Suco de Limão"] = {
83983,
},
["Chamas de Escapamento de Navestruz"] = {
83984,
},
["Borrifo Empesteado"] = {
83985,
83986,
88945,
88946,
89440,
89441,
96365,
96366,
192613,
192614,
248956,
255226,
261748,
268652,
282163,
282167,
282781,
283878,
284989,
286400,
},
["Eliminar Poder de Espírito"] = {
83987,
},
["Notificar Ágata"] = {
83990,
},
["Deslizamento Diagonal"] = {
83991,
},
["Evocar Gárgula de Ébano"] = {
83994,
},
["Efeito de Deslizamento Diagonal"] = {
83995,
},
["Summon FTM 01"] = {
83998,
},
["Summon FTM 02"] = {
83999,
},
["Summon FTM 03"] = {
84000,
},
["Summon FTM 04"] = {
84001,
},
["Summon FTF 01"] = {
84002,
},
["Summon FTF 02"] = {
84003,
},
["Summon FTF 03"] = {
84004,
},
["Summon FTF 04"] = {
84005,
},
["Montar em Gárgula"] = {
84006,
},
["Forçar Lançamento de Montar em Gárgula"] = {
84007,
},
["Arrebentar Laçada de Elemêntio"] = {
84008,
},
["Liberar Gárgula de Ébano"] = {
84009,
},
["Uivo-da-ruína"] = {
84012,
84992,
},
["Trevas Profanas"] = {
84013,
},
["Punição Profana"] = {
84014,
},
["Evocar Val'kyr Enfeitiçada"] = {
84016,
84149,
84198,
},
["Voo das Val'kyren"] = {
84017,
84691,
84692,
84693,
84695,
85073,
85074,
},
["Escudo do Ar"] = {
84018,
},
["Generic Quest Invisibility 13"] = {
84020,
},
["Erga-se!"] = {
84022,
},
["Acompanhando de perto: Armar Catapulta Terrena"] = {
84023,
},
["Acompanhando de perto: Corpo da Catapulta Terrena 01"] = {
84024,
},
["Acompanhando de perto: Corpo da Catapulta Terrena 02"] = {
84025,
},
["Acompanhando de perto: Roda da Catapulta Terrena"] = {
84026,
},
["Acompanhando de perto: Raio da Catapulta Terrena 01"] = {
84027,
},
["Acompanhando de perto: Raio da Catapulta Terrena 02"] = {
84028,
},
["Efeito de Evocação de Erga-se!"] = {
84029,
},
["Golpe na Espinha"] = {
84031,
96099,
},
["Samuelson Desmascarado"] = {
84033,
},
["Atualizar Auras da Zona e Mudança de Fase (Criador do Demônio)"] = {
84034,
},
["Fundir Obsídio"] = {
84038,
},
["Diamant Ping 000"] = {
84040,
},
["Diamant Ping 000, Mestre"] = {
84041,
},
["Diamant Ping 001"] = {
84042,
},
["Diamant Ping 001, Mestre"] = {
84043,
},
["Diamant Ping 002"] = {
84044,
},
["Diamant Ping 002, Mestre"] = {
84045,
},
["Diamant Ping 003"] = {
84046,
},
["Diamant Ping 003, Mestre"] = {
84047,
},
["Diamant Ping 004"] = {
84048,
},
["Diamant Ping 004, Mestre"] = {
84049,
},
["Diamant Ping 005"] = {
84050,
},
["Diamant Ping 005, Mestre"] = {
84051,
},
["Escudo Crepuscular"] = {
84052,
},
["Evocar Atores de Fenris"] = {
84053,
},
["Evocar Phin Odelic"] = {
84056,
},
["Evocar Bartolo Ginsetti"] = {
84057,
},
["Evocar Historiador Dibbs"] = {
84058,
},
["Evocar Magistrado Henrique Maleb"] = {
84059,
},
["Evocar Zelador Smithers"] = {
84060,
},
["Evocar Sofia"] = {
84061,
},
["Estado de Expressão – Aplaudir / Torcer"] = {
84062,
},
["Cosmético – Estado de Morto (Kit de Animação)"] = {
84063,
364075,
},
["Explosão do Aguilhão Pétreo"] = {
84064,
},
["Evocar Câmera Fenris"] = {
84068,
},
["Evocar Therazane"] = {
84069,
},
["Estado de Expressão – Gritar / Torcer"] = {
84070,
},
["Estado de Expressão – Exclamar / Não"] = {
84072,
},
["Geodomo - Intro Teleporte"] = {
84073,
},
["Visual de Evocar Cofre"] = {
84074,
},
["General Trigger 08"] = {
84078,
},
["General Trigger 09"] = {
84079,
},
["Arremessar Faca"] = {
84088,
103597,
419460,
1222072,
1222086,
},
["Assento 02"] = {
84090,
84091,
90791,
90792,
91658,
91659,
},
["Forçar Lançamento Teleporte"] = {
84093,
},
["Sangue dos Worgens"] = {
84094,
84095,
84096,
84097,
84098,
84099,
},
["Lanças do Caçador de Cabeças"] = {
84100,
},
["Geodomo - Intro Táxi"] = {
84101,
},
["General Trigger 10"] = {
84102,
84107,
},
["Bolha de Gosmexplosão"] = {
84105,
},
["Canal Inverso de Ozumat"] = {
84110,
},
["Force Cast Fenris Camera"] = {
84113,
},
["General Trigger 11"] = {
84114,
253555,
263800,
281053,
},
["Canal de Absorção de Cristal"] = {
84115,
},
["Colocar Status de Tolerado com Therazane"] = {
84116,
},
["Ver Invis de Missão 16"] = {
84117,
87015,
89340,
91970,
98415,
98539,
},
["Sentar no Chão / Ciclo de Sentar / Levantar quando Desaparecer"] = {
84119,
},
["Cosmético – Impacto de Golpe (Somente Visual – Base – sem som)"] = {
84121,
},
["Peçonha Paralisante"] = {
84125,
88876,
243568,
401338,
447456,
447532,
447533,
447539,
449942,
},
["Chamar Escorpídeo"] = {
84126,
89424,
},
["Evocar Atores de Lordaeron"] = {
84127,
},
["Evocar Sylvana + Cavalo"] = {
84128,
},
["Evocar SR Pedravil 01"] = {
84129,
},
["Evocar SR Pedravil 02"] = {
84130,
},
["Evocar SR Pedravil 03"] = {
84131,
},
["Evocar SR Andorhal 01"] = {
84132,
},
["Evocar SR Andorhal 02"] = {
84133,
},
["Evocar SR Andorhal 03"] = {
84134,
},
["Evocar SR Andorhal 04"] = {
84135,
},
["Ativar Mercadorias"] = {
84136,
84138,
84141,
84142,
84144,
},
["Notificar Val'kyr"] = {
84145,
84195,
},
["Fio da Navalha"] = {
84146,
198313,
1253053,
},
["Pistola de Radiação"] = {
84148,
},
["Resíduo Tóxico"] = {
84150,
305245,
305720,
371002,
},
["Sirena Lamentosa"] = {
84152,
},
["Gatilho de Conclusão de Aceita um quebra-queixo"] = {
84153,
},
["Chamado às Armas"] = {
84155,
161332,
161334,
161337,
161340,
161341,
161363,
161364,
161368,
161369,
161370,
161371,
161676,
161677,
161678,
161679,
161904,
161929,
161930,
161931,
164978,
166291,
166331,
173678,
174884,
174888,
176427,
176429,
176455,
176456,
188735,
258372,
283662,
284524,
338387,
339625,
339626,
339637,
339646,
345917,
348123,
356684,
364858,
395266,
395268,
397251,
},
["Cancelar Aura de Evocação de Cascalho"] = {
84156,
},
["Draco Caído"] = {
84160,
},
["Captura de energia"] = {
84163,
},
["Evocar Cavalo de Guerra dos Renegados"] = {
84164,
},
["Cavalgar Cavalo de Sylvana"] = {
84166,
},
["Evocar Totem Exaurido"] = {
84169,
},
["Depleted Totem Credit"] = {
84170,
},
["Soldado Renegado"] = {
84177,
},
["Cobertura de Morcego das Trevas Petrificado"] = {
84178,
},
["General Trigger 01"] = {
84179,
84194,
270887,
},
["Mate-me"] = {
84180,
84181,
},
["Lordaeron Completa"] = {
84185,
},
["Animação Padrão sem Variação"] = {
84188,
110851,
},
["Aura de Área de Lordaeron"] = {
84189,
},
["Desaparecimento de Guardiã Val'kyr Enfeitiçada"] = {
84191,
},
["Baralho de Ofícios"] = {
84193,
},
["Continência de Deimoguarda"] = {
84199,
84200,
},
["O juízo: Evocar Sylvana"] = {
84208,
},
["O juízo: Evocar Koltirus"] = {
84209,
},
["Glifo de Deflexão"] = {
84210,
84212,
},
["O juízo: Evocar Câmera"] = {
84211,
},
["Engenhosidade Gnômica"] = {
84213,
194543,
},
["O juízo: Alvo de Canalização Sylvana"] = {
84214,
},
["Adoração da Naga"] = {
84216,
},
["Twilight Sermon Completion Credit"] = {
84217,
},
["O juízo: Evocar Portal"] = {
84218,
},
["O juízo: Alvo de Canalização Koltirus"] = {
84219,
},
["O juízo: Alvo de Canalização Portal"] = {
84221,
},
["Veículo – Mudar para Assento 1"] = {
84223,
},
["Veículo – Mudar para Assento 2"] = {
84224,
},
["Veículo – Mudar para Assento 3"] = {
84225,
},
["Veículo – Mudar para Assento 4"] = {
84226,
},
["Vínculo do Espírito Feral"] = {
84230,
84231,
84236,
84237,
},
["O juízo: Corrente 01"] = {
84239,
},
["Evocar Crocolisco"] = {
84242,
105309,
},
["Furtivo"] = {
84244,
127438,
128434,
176643,
176645,
176661,
288022,
342366,
343019,
},
["Esporos Vis"] = {
84245,
},
["O juízo: Forçar Fase"] = {
84252,
},
["O juízo: Script Mestre"] = {
84255,
},
["Esmagamento de Caveira"] = {
84256,
277112,
407284,
407285,
},
["O juízo: Cancelar Fase e Teleportar"] = {
84257,
},
["O juízo: Evocar Seu Doppelgänger"] = {
84258,
},
["Garra Rastejante"] = {
84263,
92137,
},
["Barril de Pólvora"] = {
84265,
119033,
119034,
196318,
196321,
196322,
205236,
205237,
205238,
205239,
205291,
1298916,
},
["Evocar Cavalo"] = {
84267,
},
["Evocar Lady Humps"] = {
84268,
86753,
},
["Lançamento Reverso de Montaria - PERSONALIZADO"] = {
84273,
},
["Ride Bunny - Seat 2"] = {
84275,
},
["Estado de Explosão de Poeira Pequeno"] = {
84277,
},
["Evocar Harrison"] = {
84278,
87673,
89360,
90384,
90727,
91527,
92855,
94010,
94051,
94249,
94276,
94576,
},
["Evocar Baú 00"] = {
84279,
},
["Evocar Baú 01"] = {
84280,
},
["Corte do Flagelo"] = {
84282,
},
["Summon Brazier Bunny"] = {
84284,
},
["Evocar Imagem Clonada"] = {
84285,
85911,
86266,
86782,
87668,
90717,
94055,
94141,
},
["Lançamento Reverso de Imagem Espelhada"] = {
84287,
91429,
97650,
98066,
98580,
111233,
153034,
},
["Crédito de Liberar Gárgula de Ébano"] = {
84289,
},
["A Different Approach: Bunny to Zen'Kiki"] = {
84290,
},
["Evocar Pigmeu"] = {
84291,
},
["Temporizador de Fase"] = {
84292,
},
["Fase de Missão 1 e Transformar"] = {
84293,
},
["Enviar Ping para Todas as Evocações 01"] = {
84295,
},
["Estontear-se"] = {
84296,
87691,
},
["Pavio Aceso"] = {
84299,
137481,
423517,
450716,
453207,
465559,
1218010,
},
["Visão de Aura Mod de Pavio"] = {
84300,
},
["Enviar Ping para Todas as Evocações 02"] = {
84302,
},
["Enviar Ping para Harrison 00"] = {
84303,
},
["Lançamento Reverso - Enviar Ping para Harrison"] = {
84304,
},
["Encharcamento Total"] = {
84305,
},
["Encharcamento"] = {
84306,
375249,
458290,
458292,
},
["Ressurreição Negra"] = {
84307,
332697,
332830,
333031,
1252852,
},
["O bom povo de Amparo: Crédito de Vant"] = {
84312,
},
["O bom povo de Amparo: Crédito de Mendelev"] = {
84313,
},
["Evocar Baús"] = {
84314,
},
["O bom povo de Amparo: Crédito de Bia"] = {
84315,
},
["O bom povo de Amparo: Crédito de Álphus"] = {
84316,
},
["Guiar Veículo - Assento 4"] = {
84319,
},
["Jogador Aparecimento de Bomba Nuclear"] = {
84320,
},
["Summon Nuke Bunny"] = {
84322,
},
["Reproduzir Som de Alarme"] = {
84326,
},
["Sacrifício Ardente"] = {
84327,
147422,
},
["Jogador Aparecimento de Baús Veículo"] = {
84328,
},
["Baús Invisível Raio"] = {
84329,
},
["Evocar Baús Veículo"] = {
84330,
},
["Forma Vil"] = {
84331,
},
["Visual de Metamorfose"] = {
84332,
},
["Evocar Malhorrendo"] = {
84333,
},
["Teleportar Câmera"] = {
84334,
84830,
86952,
89322,
89351,
90802,
91427,
93475,
93944,
93948,
94018,
94056,
94190,
94250,
95489,
97399,
98080,
246109,
},
["Reverse Cast Ride Camera Bunny (Seat 5)"] = {
84335,
},
["Guiar Veículo - Assento 5"] = {
84336,
},
["Ejetar Criador de Demônios"] = {
84337,
},
["Teleportar Jogador"] = {
84338,
89349,
90093,
90341,
90496,
90812,
91747,
91820,
92101,
94546,
94689,
95222,
95856,
97003,
97410,
97629,
97665,
97714,
97932,
97937,
98063,
98156,
98823,
102784,
102835,
104421,
104548,
105056,
106009,
110360,
110535,
110778,
110998,
113741,
114601,
116373,
116602,
117759,
125382,
129944,
129947,
137541,
139936,
140740,
141259,
141311,
170303,
170392,
217765,
236016,
246089,
272114,
290972,
305326,
305597,
316718,
319082,
347277,
347295,
},
["Camera Bunny Eject"] = {
84339,
},
["Carga de Cequatrum Volátil"] = {
84340,
84409,
190169,
190174,
190175,
},
["Ejetar-se"] = {
84341,
411037,
},
["Saque-o-rangue"] = {
84342,
84421,
140736,
225762,
},
["Raio do Relacionamento"] = {
84343,
},
["Projetor Holográfico"] = {
84349,
253416,
253435,
},
["Zumbido Irritante"] = {
84350,
},
["Churrasco Goblin"] = {
84351,
84352,
84429,
},
["Muito Satisfeito"] = {
84354,
},
["Visual de Pedra"] = {
84355,
},
["Criar Portal (Portal Azul)"] = {
84358,
},
["Portal Azul"] = {
84359,
},
["Subir no Bicovento"] = {
84362,
},
["Conclusão de Sem capitão nem tripulação"] = {
84363,
},
["Câmera 1"] = {
84364,
},
["Câmera 2"] = {
84365,
},
["Teleportar - Guarnição Baradin"] = {
84367,
},
["Grilhões Arcanos"] = {
84368,
210603,
375237,
392337,
399025,
452448,
452451,
},
["Evocar Pilha de Ouro"] = {
84369,
},
["Zeppy Cosmetic"] = {
84371,
},
["Chamas Estalantes"] = {
84372,
99088,
99089,
128880,
},
["Evocar Tambor e Chamas"] = {
84373,
},
["Turíbulo Sagrado"] = {
84375,
},
["Explosão d'Água"] = {
84376,
90524,
100598,
226848,
268989,
271568,
385293,
400990,
464509,
},
["Bênção de Uther: Aura de Área"] = {
84377,
},
["Bênção de Uther"] = {
84378,
85752,
187359,
},
["Coletar Insígnia dos Renegados"] = {
84379,
},
["Teleportar - Escoriodutos"] = {
84380,
},
["Teleportar – Vigia do Guardião"] = {
84381,
},
["Teleportar - Guarnição Encouraçada"] = {
84382,
},
["Teleportar - Torre Leste"] = {
84383,
},
["Teleportar - Torre Sul"] = {
84384,
},
["Teleportar - Torre Oeste"] = {
84385,
},
["Halo de Ofélia"] = {
84388,
},
["Assalto Vil"] = {
84390,
84391,
84392,
186554,
190080,
190081,
190083,
190086,
},
["Crédito de Tawn Pedra Nevada"] = {
84397,
},
["Crédito da Tempestária Mylra"] = {
84398,
},
["Crédito de Hargoth Flamaturva"] = {
84399,
},
["Transformação de Ofélia"] = {
84400,
},
["Omoplatas de Crânios"] = {
84401,
},
["Punhado de Parafusos de Obsídio"] = {
84403,
},
["Óculos Autênticos do Engenheiro Jr."] = {
84406,
},
["Rebitadeira de Alta Potência"] = {
84411,
},
["Caixa de Pesca do Mestre Anzol"] = {
84415,
},
["Caixa de Ferramentas de Elemêntio"] = {
84416,
},
["Vara Estrondosa Volátil"] = {
84417,
},
["Espeta-goela Afinado com Precisão"] = {
84420,
},
["Assassino de Papelão"] = {
84425,
94548,
},
["Hálito Vil"] = {
84426,
84466,
},
["Isca Giratória Temperada"] = {
84430,
95244,
},
["Aniquilador de Galinhas Superpoderoso"] = {
84431,
},
["Coice 5.000"] = {
84432,
},
["Lançar Missão"] = {
84437,
85968,
86592,
87965,
93079,
93217,
96356,
97334,
97335,
97336,
101618,
102796,
103090,
105423,
106467,
111622,
112086,
118019,
118577,
128267,
129199,
129202,
129207,
129209,
129214,
130044,
130057,
130058,
130059,
130064,
130072,
130565,
130566,
130567,
130568,
130570,
130572,
130578,
130582,
131745,
131749,
175328,
175354,
175363,
180189,
180190,
180191,
180194,
180201,
180206,
231367,
235106,
235665,
235715,
235716,
235722,
235858,
236050,
236051,
236052,
236053,
264733,
273245,
273250,
275292,
281532,
310656,
},
["Gavinhas de Ar"] = {
84438,
84441,
},
["Rasgar Rosto"] = {
84440,
89217,
99945,
99947,
99948,
100129,
},
["Efeito do Sopro Vil"] = {
84443,
},
["Explosão Sangrenta (Verde) (Mundo)"] = {
84444,
},
["Barreira Cristalina"] = {
84445,
},
["Criar Cajado das Estrelas"] = {
84446,
},
["Amarre ao Mastro"] = {
84447,
},
["Evocar Reservista Provinciano 1 (Ajudante)"] = {
84452,
},
["Gatilho Geral 1 nas Rochas"] = {
84453,
},
["Maré Sangrenta"] = {
84454,
90946,
},
["Evocar Reservista Provinciano 2"] = {
84456,
},
["Evocar Reservista Provinciano 3"] = {
84457,
},
["Evocar Reservista Provinciano 4"] = {
84458,
},
["Detectar Aura Cintilante"] = {
84459,
},
["Treino de Combate"] = {
84460,
323071,
343235,
},
["Aura Cintilante"] = {
84461,
89097,
93096,
244081,
},
["Comuna da Terra"] = {
84462,
},
["Portal para Voragem"] = {
84463,
84464,
},
["General Trigger 2 to Current Target"] = {
84471,
},
["Inicializar Escoltar Harrison"] = {
84473,
84476,
},
["Evocar Harrison 00"] = {
84475,
},
["Aura de Harrison"] = {
84477,
},
["Harrison Enviar Ping Auto Aplicado"] = {
84478,
},
["Harrison Ping Self Removed"] = {
84479,
},
["A Milícia dos Fazendeiros"] = {
84480,
},
["Generic Quest Invisibility Detection 10"] = {
84481,
105362,
},
["Evocar Reservista Provinciano 1 (Guardião)"] = {
84482,
},
["A depravação dos Renegados: Evocar Câmera"] = {
84483,
},
["A depravação dos Renegados: Evocar Aradne"] = {
84484,
},
["Cascalho"] = {
84492,
},
["Surto Cristalino"] = {
84493,
},
["General Trigger 4 to Current Target"] = {
84494,
},
["Corrupção Vil"] = {
84497,
84498,
180715,
180771,
182042,
182159,
184383,
184396,
184398,
184430,
184817,
184820,
184821,
184823,
184826,
184827,
185856,
188796,
189508,
193979,
227287,
227318,
228658,
230142,
232068,
232872,
236436,
237175,
237176,
237187,
237393,
237846,
237847,
239026,
239461,
240087,
241424,
241429,
416206,
422562,
1214370,
1272258,
},
["A depravação dos Renegados: Evocar Val'kyr 2"] = {
84503,
},
["Forçar Lançamento de Armapíleo"] = {
84508,
},
["Mortalmente Ferido"] = {
84511,
93469,
130855,
183989,
247540,
},
["Teleportar para Geodomo"] = {
84513,
84515,
},
["Barril de Cerveja Explosiva"] = {
84514,
84516,
84517,
},
["Estrondo do Trovão"] = {
84521,
84522,
188644,
220082,
},
["[DND] Immune"] = {
84523,
},
["A depravação dos Renegados: Forçar Fase"] = {
84525,
},
["Instabilidade Elétrica"] = {
84526,
84527,
84529,
},
["Frenesi de Cerveja"] = {
84528,
},
["Raio Canalizador de Câmera Genérico"] = {
84530,
},
["Rede Cosmética"] = {
84531,
84536,
112838,
160214,
},
["A depravação dos Renegados: Raio de Aradne"] = {
84532,
},
["Fanatismo"] = {
84535,
111376,
269262,
269267,
270596,
278615,
278982,
278989,
284459,
314179,
1237886,
},
["Atração Estática"] = {
84545,
87618,
87619,
171094,
171098,
210927,
211062,
211400,
351960,
390286,
390335,
390338,
390437,
390438,
390450,
394391,
394406,
396004,
412610,
412611,
412612,
415214,
},
["Pilotar Demolidor Orc"] = {
84549,
84569,
},
["Depleção"] = {
84550,
146360,
},
["Ferido Deitado 1"] = {
84557,
},
["Ferido Deitado 2"] = {
84558,
},
["Sangue na Água"] = {
84563,
128014,
142212,
153237,
153248,
175378,
175379,
216263,
270547,
276431,
276433,
279893,
279895,
297927,
297942,
358443,
358459,
358460,
358461,
},
["Barreira de Lâminas"] = {
84567,
103419,
149661,
149664,
149696,
},
["Torção de Fase"] = {
84568,
},
["Abandonar Demolidor"] = {
84573,
},
["Torrente a Jato"] = {
84576,
84577,
84578,
84610,
89771,
90675,
90676,
390949,
390956,
390995,
391000,
391001,
405103,
405113,
405125,
462817,
462820,
465947,
465948,
465949,
},
["Ventos Defletores"] = {
84589,
},
["[DND] Branching Death"] = {
84592,
},
["Torrente de Tempestade"] = {
84596,
84603,
88055,
88056,
136498,
201845,
201846,
275336,
276726,
386694,
387261,
387269,
387333,
388691,
388762,
396158,
399054,
404238,
427518,
447996,
456045,
456046,
456047,
456048,
456049,
466486,
},
["Empedrado"] = {
84597,
141200,
141201,
397705,
},
["Evocar Harrison 01"] = {
84600,
},
["Harrison Arremessar Cajado"] = {
84602,
},
["Bônus de Controle do Defensor"] = {
84606,
},
["Bastião da Defesa"] = {
84608,
199128,
},
["Salva da Seta d'Água"] = {
84618,
84623,
},
["Summon Staff Bunny"] = {
84624,
},
["Missão Aprontando alguma coisa Cumprida"] = {
84625,
},
["Impacto do Cajado"] = {
84639,
},
["Tempestade de Granizo"] = {
84644,
86367,
258754,
258755,
1286760,
1286762,
1286763,
1286769,
1286788,
1286949,
1287414,
},
["Calafrio Eólico"] = {
84645,
239549,
449731,
},
["Aura de Temporizador de Veículo"] = {
84648,
},
["Crédito de Interação com Norsala"] = {
84649,
},
["Transformar Cajado"] = {
84656,
},
["Sentinela de Feralas"] = {
84657,
},
["Valente de Vento Livre"] = {
84658,
},
["Visual de Raio Lunar"] = {
84660,
96433,
98717,
128281,
240200,
240977,
},
["Generic Quest Invisibility 16"] = {
84667,
},
["Mudança de Fase 1"] = {
84676,
},
["Raio de Câmera do Cajado"] = {
84681,
},
["Guiar Veículo - Assento 1 - Do Lançamento Reverso Genérico"] = {
84683,
},
["Lançamento Reverso de Montaria S2"] = {
84686,
},
["Jogador Emite Raio"] = {
84688,
},
["Curto-circuito Visual"] = {
84689,
93530,
},
["Curto-circuito Visual 01"] = {
84690,
},
["[DND] Create Item - Sapta (H)"] = {
84694,
},
["[DND] Create Item - Sapta (A)"] = {
84696,
},
["[DND] Create Item - Totem (H)"] = {
84697,
},
["[DND] Create Item - Totem (A)"] = {
84698,
},
["Teleporte para o Trono de Therazane"] = {
84699,
100335,
},
["Teleporte para o Templo da Terra"] = {
84700,
},
["Impacto de Raio"] = {
84701,
111544,
},
["Brilho Azul"] = {
84702,
},
["Raio do Cajado Para Sentinela"] = {
84703,
},
["Ver Invis de Missão 17"] = {
84704,
90941,
91971,
94680,
98218,
},
["Ver Invis de Missão 18"] = {
84707,
87236,
89216,
94477,
98071,
},
["Presença de Cenarius"] = {
84708,
86464,
},
["Poção Tóxica"] = {
84713,
114873,
},
["Controle da Cabeça de Praia"] = {
84719,
84720,
},
["Torcer Fase"] = {
84737,
84838,
},
["Base de Brilho Azul"] = {
84744,
},
["Raio Reserva do Cajado Para Sentinela"] = {
84750,
},
["Raptor Fossilizado"] = {
84751,
90619,
},
["Filhote Fossilizado"] = {
84752,
89693,
},
["Invisibilidade de Missão 10"] = {
84753,
348617,
},
["Montar em Veículo de Tol Barad"] = {
84754,
},
["Invisibilidade de Missão 15"] = {
84755,
},
["Invisibilidade de Missão 5"] = {
84756,
88195,
},
["Invisibilidade de Missão 20"] = {
84757,
},
["Detecção de Invisibilidade de Missão 5"] = {
84758,
89521,
89531,
89559,
91416,
},
["Detecção de Invisibilidade de Missão 10"] = {
84759,
91639,
},
["Detecção de Invisibilidade de Missão 20"] = {
84760,
},
["Beam Test"] = {
84764,
},
["Detecção de Invisibilidade de Missão 10 JOGADOR"] = {
84771,
},
["Detecção de Invisibilidade de Missão 5 JOGADOR"] = {
84772,
},
["Aura de Temporizador - Invis Detect 10"] = {
84773,
},
["Detecção de Invisibilidade de Missão 15 JOGADOR"] = {
84774,
},
["Aura de Temporizador - Invis Detect 20"] = {
84775,
},
["Detecção de Invisibilidade de Missão 20 JOGADOR"] = {
84777,
},
["Aura de Temporizador - Cancelar Ver Invis 5 e 10"] = {
84778,
},
["Lançamento Reverso de Montaria S3 (CRIADOR DEMONÍACO)"] = {
84779,
},
["Raio da Câmera para Estátua"] = {
84781,
85333,
},
["Aura de Temporizador - Add Ver Invis 15"] = {
84787,
},
["Aura Cosmética de Fogo do Tostacarnes"] = {
84788,
},
["Começo Cosmético de Fogo do Tostacarnes"] = {
84789,
},
["Dispositivo de Comunicação dos Renegados"] = {
84793,
},
["Caneca de Peltre Enânica 2"] = {
84796,
},
["Dardo de Zarabatana Paralisante"] = {
84799,
},
["Augh"] = {
84805,
84808,
84809,
},
["Lâmina Órquica"] = {
84818,
},
["Anã Carregando um Barril Crepuscular"] = {
84823,
},
["Efeito de Som 00"] = {
84826,
},
["Proficiência em Escudo"] = {
84827,
169688,
184927,
},
["Desmantelar"] = {
84832,
207777,
359282,
386488,
386490,
390515,
},
["Golpe Cortante"] = {
84834,
164163,
},
["Artilharia Chegando"] = {
84841,
},
["Laminalma"] = {
84849,
84850,
189188,
200084,
},
["Poça Negra"] = {
84853,
},
["Sombras Vorazes"] = {
84856,
84859,
103021,
103023,
},
["Estilhaço Rochoso"] = {
84857,
},
["Barragem de Artilharia"] = {
84858,
84864,
108040,
108041,
175840,
175856,
175858,
175859,
175860,
175861,
175862,
175863,
175870,
175874,
177852,
177864,
177876,
177877,
177878,
177879,
177880,
177881,
177882,
177900,
246110,
269089,
269090,
269091,
269092,
285929,
467424,
467426,
467427,
},
["Efeito de Estouro de Chão do Tentáculo"] = {
84860,
},
["Transformação do Tentáculo de Iso'rath"] = {
84861,
},
["Seta Dourada"] = {
84869,
},
["Start Quest: Master Sergeant Zaren"] = {
84870,
},
["Chafurdar"] = {
84873,
},
["Generic Quest Invisibility 1 (Vehicle)"] = {
84877,
},
["Protorraio"] = {
84878,
},
["Enlouquecer"] = {
84881,
139324,
139325,
296080,
301491,
303540,
},
["Gilneas Camera 01"] = {
84882,
84884,
},
["Gilneas Camera 02"] = {
84885,
},
["Generic Quest Invisibility 9"] = {
84886,
},
["Malhonegro"] = {
84887,
84888,
354358,
},
["Ver Invis de Missão 9"] = {
84889,
84894,
94050,
98115,
99040,
},
["Aura de Fogo da Asa Telúrica (ADICIONAR RESTIÇÃO DE ÁREA)"] = {
84895,
},
["Evocar Caravana de Fiona"] = {
84897,
85066,
85393,
},
["Putrefazer"] = {
84900,
139316,
139317,
390220,
1244030,
1247378,
1255821,
1270443,
1270475,
1277016,
},
["Grupo de Viagem"] = {
84901,
},
["Evocar Tarenar Golpessol"] = {
84902,
85217,
85402,
85405,
},
["Chocalho de Ossos: Evocar Arikara"] = {
84903,
},
["Pergaminho da História: Evocar Arikara"] = {
84905,
},
["Tambores da Guerra: Evocar Arikara"] = {
84906,
},
["Generic Quest Invisibility 2 (Vehicle)"] = {
84908,
},
["Lâmina de Caça do Josefo"] = {
84910,
},
["Semente de Lava"] = {
84911,
84913,
},
["Pluma de Lava"] = {
84912,
166516,
166518,
166519,
},
["Gelo Líquido"] = {
84914,
84915,
84917,
},
["Aura Criogênica"] = {
84918,
},
["Assento 03"] = {
84920,
84921,
90794,
90795,
91660,
91661,
},
["Artefatos Shu'halo"] = {
84925,
},
["Assento 01"] = {
84926,
84927,
},
["Quest Credit: What Tomorrow Brings"] = {
84929,
},
["Teleporte para Telescópio"] = {
84930,
},
["Summon Gilneas Camera"] = {
84936,
},
["Evocar Artura"] = {
84941,
85154,
85869,
},
["Difusão de Artura/Belmonte"] = {
84942,
},
["Gilneas Summon Master Aura"] = {
84943,
},
["Evocar Belmonte"] = {
84944,
85079,
},
["Esmagamento Gravitacional"] = {
84948,
84952,
314054,
315576,
},
["Evocando a serpente: Chocalho de Ossos"] = {
84949,
},
["Evocando a serpente: Pergaminho da História"] = {
84953,
},
["Evocando a serpente: Tambores da Guerra"] = {
84954,
},
["Ver Invis de Missão 19"] = {
84955,
94478,
94683,
98070,
},
["Chamado do Céu"] = {
84956,
90750,
90755,
},
["Generic Quest Invisibility 19"] = {
84957,
},
["Tranquilizado"] = {
84958,
286380,
340488,
465184,
},
["Em meio à morte, vida: Aura de Flor"] = {
84961,
},
["Inquisição"] = {
84963,
111341,
200439,
202527,
204239,
207028,
219697,
},
["Sementes de Rayne"] = {
84964,
},
["Turbilhão"] = {
84965,
84978,
84980,
84988,
84989,
85016,
85017,
85021,
85063,
85394,
85395,
85396,
85397,
87713,
87740,
87742,
89498,
89499,
89500,
89501,
95911,
95912,
207065,
207067,
207090,
207095,
207119,
207146,
212034,
212058,
214244,
236457,
255809,
301180,
301190,
301428,
302036,
305085,
309840,
309841,
309842,
315626,
315637,
322893,
388569,
415041,
441257,
1254359,
1285641,
1285646,
1285779,
},
["Chamado da Vitória"] = {
84966,
92224,
99713,
99740,
102434,
105133,
126679,
},
["Chamado de Dominância"] = {
84968,
92225,
99712,
99741,
102437,
105134,
126683,
},
["Chamado da Conquista"] = {
84969,
92226,
99711,
99739,
102441,
105132,
126690,
},
["Efeito de Sobrecarga"] = {
84972,
},
["Preparar Modo de Cerco"] = {
84974,
},
["General Trigger 01 => Belmont"] = {
84975,
},
["Tower Range Finder"] = {
84979,
},
["Nada de armas para vocês!: Fogo do Cavalete de Armas"] = {
84981,
},
["Tempestades Reunidas"] = {
84982,
84983,
84986,
84987,
},
["Creator See Invis"] = {
84984,
},
["Cosmético – Cadeias (Base -> Mão Esquerda)"] = {
84990,
},
["Cosmético – Cadeias (Base -> Mão Direita)"] = {
84991,
},
["Transformação de Rayne"] = {
84995,
},
["Marcador de Raide 1"] = {
84996,
},
["Marcador de Raide 2"] = {
84997,
},
["Marcador de Raide 3"] = {
84998,
},
["Marcador de Raide 4"] = {
84999,
},
["Marcador de Raide 5"] = {
85000,
},
["Óleo de Acônito"] = {
85003,
},
["Surto de Conquista"] = {
85011,
85022,
92216,
92220,
92221,
99717,
99718,
99748,
99749,
102439,
102440,
105135,
105136,
126707,
126708,
182059,
182060,
182068,
182072,
190026,
190028,
},
["Inicializar Evento"] = {
85012,
106268,
},
["Surto de Dominância"] = {
85013,
85024,
85027,
92218,
92219,
99719,
99720,
99742,
99743,
102435,
102436,
105137,
105138,
126705,
126706,
182057,
182058,
182067,
182070,
190027,
190030,
},
["Surto de Vitória"] = {
85014,
85032,
85034,
92217,
99721,
99722,
99746,
99747,
102432,
102433,
105139,
105140,
126700,
126702,
182062,
182063,
182069,
182071,
190025,
190029,
},
["Evocar Harrison 02"] = {
85018,
},
["Evocar Sentinela 00"] = {
85019,
},
["Godfrey Quest Credit"] = {
85036,
},
["Atualizar as Interações de Godfrey"] = {
85037,
},
["Teleporte para Vashj'ir"] = {
85040,
221694,
},
["Grande Cruzado"] = {
85043,
85416,
},
["Raio da Corda do Harrison"] = {
85051,
},
["Crescimento da Cerveja Forte do Cervaforte"] = {
85070,
},
["Sombras Trançadas"] = {
85072,
},
["Generic Quest Invisibility 3 (Vehicle)"] = {
85076,
},
["Leave Siege Mode"] = {
85078,
},
["General Trigger 02"] = {
85081,
},
["Ventania Uivante"] = {
85084,
85085,
85086,
85136,
85137,
85158,
85159,
129963,
129964,
217966,
217967,
217968,
},
["Quest Credit: The Great Escape"] = {
85091,
},
["Atualizar Auras do Jogador"] = {
85092,
},
["Honra e força: Evocar Ladinos"] = {
85093,
},
["Honra e força: Evocar Ladino SO"] = {
85094,
},
["Honra e força: Evocar Ladino SE"] = {
85095,
},
["Generic Quest Invisibility 7"] = {
85096,
},
["Ver Invis de Missão 7"] = {
85097,
90431,
91950,
92033,
94704,
97747,
98542,
},
["Criador Evoca Destroços"] = {
85116,
},
["Arremessado Visual"] = {
85118,
},
["Canhão de Cerco"] = {
85122,
85123,
85125,
85167,
183699,
224969,
235536,
235542,
260164,
263277,
},
["Disfarce de Sectário da Morte"] = {
85141,
},
["Summon Watcher Mount Bunny MAIN"] = {
85142,
},
["Coletar Amostra de Líquido"] = {
85144,
},
["Evocar Infantaria de Neferset 1"] = {
85148,
},
["Evocar Atores da Frente Renegada"] = {
85149,
},
["Evocar Cromush"] = {
85151,
85868,
90407,
90408,
},
["Evocar Dália"] = {
85153,
85871,
},
["Evocar Walden"] = {
85155,
85518,
85926,
},
["Evocar Godfrey"] = {
85156,
85517,
85925,
},
["Evocar Ashbury"] = {
85157,
85519,
},
["Watcher Ride Bunny"] = {
85160,
},
["Evocar Infantaria de Neferset 2"] = {
85162,
},
["Evocar Infantaria de Neferset 3"] = {
85163,
},
["Summon Forsaken Front Camera"] = {
85164,
},
["Evocar Guarda de Neferset 1"] = {
85168,
},
["Evocar Guarda de Neferset 2"] = {
85169,
},
["Defesa de Choque"] = {
85170,
86611,
86613,
86614,
86618,
86630,
86635,
94490,
96042,
},
["Mestre de Batalha Nahom"] = {
85171,
},
["Cosmético – Explosão de Caldeirão (FdA)"] = {
85172,
},
["Cosmético – GRANDE Explosão de Caldeirão (AdE)"] = {
85173,
},
["Chamas Gélidas"] = {
85174,
},
["Godfrey Kill Credit"] = {
85177,
},
["Shrink"] = {
85178,
},
["Evocar Infantaria de Ramkahen 1"] = {
85180,
},
["Forjar Centelhas"] = {
85185,
},
["Ping Infantaria de Ramkahen"] = {
85187,
},
["Mover Infantaria de Ramkahen"] = {
85188,
85212,
},
["Orc Levando Ovo de Dragão Vermelho"] = {
85193,
},
["Partida Falsa"] = {
85194,
363282,
},
["Orc Levando Ovo de Dragão Vermelho no Ombro"] = {
85196,
},
["Transformação de Godfrey"] = {
85198,
},
["Transformação de Ashbury"] = {
85200,
},
["Transformação de Walden"] = {
85201,
},
["Mirar Criador de Demônios"] = {
85203,
},
["Forcecast Nahom Battle Master"] = {
85204,
},
["Cancel 85149"] = {
85206,
},
["Summon Nahom Battle Camera"] = {
85208,
},
["Invis de Missão 12"] = {
85213,
},
["Evocar Bruto Mordacha"] = {
85214,
},
["Desaparecimento Mesmo Criador"] = {
85215,
},
["Evocar Gidwin Fitáurea"] = {
85218,
85404,
96564,
},
["Evocar Arqueiros de Ramkahen 1"] = {
85224,
},
["Ping Light Bunny"] = {
85225,
},
["Mover Arqueiros de Ramkahen"] = {
85226,
},
["Resplendor do Sol"] = {
85227,
90113,
92728,
131695,
},
["Humano Levando Ovo de Dragão Vermelho"] = {
85229,
},
["Humano Levando Ovo de Dragão Vermelho no Ombro"] = {
85230,
},
["Anão Levando Ovo de Dragão Vermelho"] = {
85231,
},
["Hálito Fétido"] = {
85234,
183051,
397401,
},
["Putrefação de Cadáver"] = {
85236,
331651,
},
["Impacto Lampejante"] = {
85237,
},
["Explosão de Poeira"] = {
85238,
94026,
120296,
133874,
138970,
165427,
283759,
298776,
327169,
393856,
440704,
},
["Summon Dust Bunny 00"] = {
85239,
},
["Evocar Enxame Barulhento"] = {
85243,
},
["Mácula do Worgen"] = {
85244,
98531,
98532,
},
["Pigmeu"] = {
85246,
},
["Impacto Explosivo Mágico"] = {
85249,
134651,
},
["Enterrar Lâmina"] = {
85252,
},
["Veredito do Templário"] = {
85256,
138165,
138169,
192218,
213842,
224266,
267346,
283585,
339538,
383302,
404427,
},
["Encantamento de Lucan"] = {
85262,
},
["Evocar Guardião Argênteo NO"] = {
85263,
},
["Evocar Guardião Argênteo NE"] = {
85264,
},
["Evocar Guardião Argênteo SE"] = {
85265,
},
["Evocar Guardião Argênteo SO"] = {
85266,
},
["Aparar Queda"] = {
85268,
85269,
85274,
85275,
85282,
89517,
89522,
89524,
89525,
89526,
214109,
214110,
255634,
255635,
255636,
255637,
391049,
},
["Evocar Lirastrasza"] = {
85270,
},
["Transformação de Lirastrasza em Elfa Superior"] = {
85271,
},
["Evocação de Efeito Periódico do Raio do Portal"] = {
85276,
},
["Peçonha de Shadra"] = {
85278,
},
["Esmagar Crânio com os Dois Punhos"] = {
85279,
85280,
},
["Ressuscitar Furtivamente"] = {
85281,
},
["Acompanhar Sentinela - Local do Pé"] = {
85286,
},
["Aura de Transporte de Fase"] = {
85287,
},
["Visual de Poça de Sangue Empoçado"] = {
85290,
102254,
},
["Busca Furtiva"] = {
85291,
85294,
86456,
86493,
413555,
413557,
413565,
},
["Estado de Agarrar Sentinela Rubra"] = {
85292,
},
["Rasante de Draco"] = {
85293,
},
["Evocar Sentinela Rubra"] = {
85295,
},
["Summon Ride Bunny - Foot"] = {
85296,
},
["Aura de Fase da Tela de Carregamento"] = {
85297,
},
["Enviar Ping Local do Pé"] = {
85298,
},
["Lançamento Reverso de Montaria Assento 1"] = {
85299,
192114,
328162,
330655,
438460,
438461,
438462,
438463,
438464,
438465,
438466,
438467,
438468,
438469,
438470,
1303444,
},
["Summon Ride Bunny - Calf"] = {
85300,
},
["Enviar Ping Local da Perna"] = {
85301,
},
["Summon Ride Bunny - Hand"] = {
85302,
},
["Enviar Ping Local da Mão"] = {
85303,
},
["Summon Ride Bunny - Arm"] = {
85304,
},
["Enviar Ping Local do Braço"] = {
85305,
},
["Summon Ride Bunny - Neck"] = {
85306,
},
["Enviar Ping Local do Pescoço"] = {
85307,
},
["Teste da cripta"] = {
85308,
},
["Sentinela Enviar Ping Local da Cabeça"] = {
85309,
},
["Enviar Ping Local da Cabeça"] = {
85310,
},
["Summon Ride Bunny - Head"] = {
85312,
},
["Enviar Ping Local do Pulo"] = {
85313,
},
["Generic Quest Invisibility 4 (Vehicle)"] = {
85314,
},
["Raio da Corda do Harrison 01"] = {
85316,
},
["Portal para a Cratera de Dalaran"] = {
85317,
},
["Portal para o Sepulcro"] = {
85318,
},
["Evocar Saltador"] = {
85321,
},
["Evocar Portal"] = {
85322,
162408,
179475,
189995,
217643,
298360,
318091,
323840,
323857,
389588,
421526,
421579,
1287924,
},
["Raio da Corda do Harrison 02"] = {
85323,
},
["Forçar Lançamento de Evocar Lirastrasza"] = {
85324,
},
["Surpresa da Caixa de Presentes do Landro"] = {
85325,
},
["Sentinela Enviar Ping Montaria"] = {
85326,
},
["Destruir o Corpo de Thresh'jin"] = {
85327,
},
["Desabilitando o Impacto"] = {
85328,
},
["Câmera no Raio de Harrison"] = {
85329,
},
["Criador Evocar Câmera"] = {
85331,
},
["Crédito da Lirastrasza"] = {
85332,
},
["Evocar Vex'tul"] = {
85334,
},
["Morte de Vex'tul"] = {
85337,
},
["Evocar Alvo no Torso"] = {
85338,
},
["Reparos Dragônicos"] = {
85340,
85343,
85344,
85345,
294204,
294210,
300294,
376247,
},
["Enviar Ping Dust Bunnies"] = {
85341,
},
["Cosmético – Estado Alpha 0% – Permitir Enquanto Morto"] = {
85342,
},
["Summon Dust Bunny 01"] = {
85346,
},
["Sentinela Enviar Ping Cavaleiro"] = {
85347,
},
["Summon Dust Bunny 02"] = {
85348,
},
["Gravemente Ferido"] = {
85352,
130854,
148491,
204237,
208093,
210985,
211699,
307887,
431918,
},
["Crédito do Reparador Rubro"] = {
85353,
},
["Fôlego de Baiacu"] = {
85354,
91722,
},
["Enviar Ping Atores Finais"] = {
85357,
},
["Transport Phase Bunny Spell"] = {
85358,
},
["Forma de Worgen Druida"] = {
85359,
},
["Portal para Lenhâmbar"] = {
85360,
},
["Deslocamento Transdimensional"] = {
85361,
},
["Fúria de Al'Akir"] = {
85365,
85367,
},
["Dardo de Zarabatana Anim Substituição"] = {
85370,
},
["Resgatar Sobrevivente"] = {
85372,
},
["Raio Dimensional"] = {
85373,
},
["Efeito de Aparecimento de Esqueleto"] = {
85374,
},
["Evocar Raio"] = {
85375,
106984,
107202,
},
["Kill Credit: TD Warfare Chapter III"] = {
85376,
},
["Estouro de Areia"] = {
85377,
85843,
},
["Evocar Thordun"] = {
85378,
},
["Crédito pela Morte de Escolta Martelo Feroz"] = {
85382,
},
["Plantando Sementes Rubi"] = {
85389,
},
["Atualizar Auras/Fases do Jogador"] = {
85398,
85954,
89457,
94634,
134209,
150096,
153431,
1218007,
},
["Generic Quest Invisibility 5 (Vehicle)"] = {
85399,
},
["Colapso Dimensional"] = {
85400,
},
["Chama Debilitante"] = {
85401,
221093,
221269,
221270,
286541,
421315,
421316,
423610,
423614,
},
["Detect: Quest Invis Zone 20 (Ambermill Shield)"] = {
85406,
},
["Astúcia da Raposa"] = {
85690,
},
["Sobre ogros e gorjalas: Arremessar Pedregulho Cosmético - Sul"] = {
85407,
},
["Estado de Sono Gravemente Ferido"] = {
85408,
},
["Transformação do Mago de Lenhâmbar"] = {
85409,
},
["Transformação do Arquimago Altaeric"] = {
85410,
},
["Sangue Empoçado"] = {
85412,
85470,
85471,
85476,
},
["Visual de Crescer Sangue Empoçado"] = {
85413,
85414,
},
["Ver Thordun na Costa"] = {
85426,
},
["Ver Thordun em Beiralta"] = {
85427,
},
["Transformar Sangue Empoçado"] = {
85430,
},
["Sinalizador de Quiroscuro"] = {
85431,
},
["Visual de Sinalizador de Quiroscuro"] = {
85432,
},
["Maldição do Guardião da Tumba"] = {
85434,
},
["Caixa de Saques do Landro"] = {
85435,
},
["Lâmina Maléfica"] = {
85436,
115024,
333376,
333387,
344230,
},
["Evocar Flor, Vermelha"] = {
85439,
},
["Evocar Flor, Vermelha Alta"] = {
85440,
},
["Evocar Flor, Roxa"] = {
85441,
},
["Evocar Flor, Roxa Alta"] = {
85442,
},
["Evocar Flor, Verde"] = {
85443,
},
["Evocar Flor, Verde Alta"] = {
85444,
},
["Encantamento de Narianna"] = {
85447,
},
["Mestre de Detonação"] = {
85450,
},
["Caminhar da Morte"] = {
85451,
},
["Stray Land Mine - Summon Explosion Bunny"] = {
85452,
},
["Informação de Engenheiro de Cerco do Flagelo"] = {
85453,
},
["Sobre ogros e gorjalas: Arremessar Pedregulho Cosmético - Norte"] = {
85465,
},
["Visual de Lançamento Manual"] = {
85469,
85475,
},
["Forçar Reinicialização do Raio Laser"] = {
85472,
},
["[DND] Hide Text"] = {
85474,
},
["Sangue Coagulado"] = {
85477,
258525,
311145,
340559,
463730,
1302517,
},
["Sinalizador de Artilharia"] = {
85478,
85481,
},
["Sinal de alerta: Bala de Canhão - Sul"] = {
85485,
},
["Sinal de alerta: Bala de Canhão - Sudoeste"] = {
85486,
},
["Sinal de alerta: Bala de Canhão - Nordeste"] = {
85489,
},
["Forçar Ovo Rubro"] = {
85491,
},
["Sinal de alerta: Bala de Canhão - Norte"] = {
85493,
},
["Kit de Mercenário de Uldum"] = {
85500,
},
["Temporizador de Sopro Flamejante Rubro"] = {
85501,
},
["Aura do Sopro Flamejante Rubro"] = {
85502,
},
["Sopro Flamejante Rubro"] = {
85503,
},
["Bombardeio Rubro"] = {
85505,
85506,
},
["Mestre do Bombardeio Rubro"] = {
85507,
},
["Difusão da Frente de Batalha"] = {
85515,
},
["Battlefront Summon Master Aura"] = {
85516,
},
["Égide Torpe"] = {
85521,
},
["Mina Terrestre Periódico"] = {
85523,
},
["Poder dos Renegados"] = {
85524,
280844,
416272,
},
["Chamado de Lordaeron"] = {
85525,
},
["Moldar Portal"] = {
85528,
85529,
},
["Visual de Portal para Ventobravo"] = {
85530,
},
["Visual de Pré-luta: Norte"] = {
85532,
},
["Ver Portal em Beiralta"] = {
85533,
},
["Tentáculos Fumacentos"] = {
85535,
},
["Visual de Pré-luta: Oeste"] = {
85537,
},
["Visual de Pré-luta: Leste"] = {
85538,
},
["Portal de Ventobravo para Beiralta"] = {
85545,
},
["Portal de Beiralta para Ventobravo"] = {
85546,
},
["Visão de Aura Modificada - Diário do Batedor"] = {
85548,
},
["Cosmético – Faíscas do Saque (Mod de Visão de Aura 1)"] = {
85549,
112882,
116228,
},
["Reanimar Besta de Carne"] = {
85550,
},
["Evoca Tentáculos Fumacentos"] = {
85551,
},
["Aviso aos viajantes: Evocar Grifo Martelo Feroz"] = {
85552,
},
["O Canhão do Barão – Paraquedas Periódico"] = {
85557,
},
["O Canhão do Barão - Forçar Lançamento Aura de Queda"] = {
85558,
},
["Centelhas de Saque (Mod Aura Visão 1)"] = {
85560,
},
["Visual de Portal para Beiralta"] = {
85561,
},
["Realidade Deslocada"] = {
85564,
291411,
},
["Summon Baron's Cannon Bunny"] = {
85565,
},
["Ventos Ensurdecedores"] = {
85573,
89136,
93166,
},
["Ventos Definhadores"] = {
85576,
89137,
},
["Ventos Congelantes"] = {
85578,
89135,
93163,
118438,
118441,
136260,
141397,
192033,
192037,
192038,
192052,
198348,
198484,
326787,
326788,
326795,
327364,
327478,
375654,
382103,
382106,
1216953,
1247554,
},
["Quest Credit: Of No Consequence"] = {
85580,
},
["Of No Consequence Dummy"] = {
85581,
},
["Paraquedas Explosivo Bondebico"] = {
85582,
},
["Evocar Fonte de Luz Argêntea"] = {
85590,
},
["Brilho da Fonte de Luz"] = {
85591,
},
["Barragem de Luz"] = {
85593,
258051,
258052,
258055,
288481,
312631,
312632,
312633,
455905,
455906,
459194,
1254706,
1266210,
1266212,
1266223,
1271228,
1271229,
1271233,
1271234,
},
["Sobrecarga Sagrada"] = {
85594,
},
["Visual da Barragem de Luz"] = {
85601,
},
["Force Trigger"] = {
85603,
85605,
85607,
85744,
},
["Pedra de Regresso de Gidwin"] = {
85609,
},
["Corda da Mão Esquerda de Fiona"] = {
85610,
},
["Corda da Mão Direita de Fiona"] = {
85611,
},
["Patuá da Sorte da Fiona"] = {
85612,
},
["Óleo para Armas do Gidwin"] = {
85613,
},
["Talismã do Tarenar"] = {
85614,
},
["Boneca de Pâmela"] = {
85615,
},
["Embraces de Vex'tul"] = {
85616,
},
["Diário do Argus"] = {
85617,
},
["Pedra do Rimblat"] = {
85618,
},
["Engrenagem do Beezil"] = {
85619,
},
["Tarô de Alquimia"] = {
85621,
85857,
85858,
85859,
85860,
},
["Carne de Hambúrguer Especial do Yance"] = {
85624,
},
["Missão Invis 7"] = {
85629,
},
["Estande de Tentáculo Lento"] = {
85630,
85632,
85633,
},
["Quem quer Kor'kron?: Evocar Mantícora Cachamorra"] = {
85631,
},
["Explosão de Luz"] = {
85634,
},
["Força de Vex'tul"] = {
85635,
},
["Repouso do Espírito da Terra"] = {
85636,
},
["Cura Periódica de Mascote"] = {
85642,
},
["RDG: Evocar Gidwin Fitáurea"] = {
85649,
},
["RDG: Evocar Baronesa Anastari"] = {
85650,
},
["RDG: Evocar Tarenar Golpessol"] = {
85651,
},
["RDG: Evocar Fiona"] = {
85652,
},
["RDG: Evocar Rimblat Quebraterra"] = {
85653,
},
["Visual de Azil"] = {
85654,
},
["RDG: Evocar Argus Sinalto"] = {
85655,
},
["RDG: Evocar Vex'tul (Vivo)"] = {
85656,
},
["RDG: Evocar Lorde Raimundo George"] = {
85657,
},
["RDG: Evocar Vex'tul (Morto)"] = {
85658,
},
["RDG: Evocar Pâmela Trilharrubra"] = {
85659,
},
["RDG: Evocar Câmera"] = {
85663,
},
["Chamas Sombrias"] = {
85664,
85679,
166813,
376473,
},
["A fé move o Montanha: Explosivos Escondidos Detonados"] = {
85665,
},
["Provocação do Guardião"] = {
85667,
},
["Chute Circular"] = {
85668,
115156,
121250,
128304,
128305,
131761,
138708,
165553,
182680,
},
["Script de Protetores de Agro"] = {
85670,
},
["Buscador de Alcance da Torre Periódico"] = {
85671,
},
["Protetores de Agro"] = {
85672,
},
["Palavra de Glória"] = {
85673,
150631,
280098,
315921,
},
["Evocar Dempsey"] = {
85678,
},
["RDG: Evocar Doppelgänger"] = {
85680,
},
["Lançamento de Bota"] = {
85681,
},
["RDG: Aura de Imagem Espelhada"] = {
85682,
},
["RDG: Efeito de Script Jogador Lança Imagem Espelhada"] = {
85683,
},
["Animação Parada Somente Variação 0"] = {
85684,
},
["Summon Infernal Dummy"] = {
85686,
},
["Aura dos Protetores de Agro"] = {
85688,
},
["Comungar com os Espíritos"] = {
85695,
85707,
85708,
85781,
85782,
85783,
},
["Visão de Safira"] = {
85697,
},
["A fé move o Montanha: Evocar Britacrânios, o Montanha"] = {
85698,
},
["Golpe dos Presa do Dragão"] = {
85700,
146704,
146747,
},
["A fé move o Montanha: Nuvem Roxa"] = {
85701,
},
["Cancelar Visão de Safira"] = {
85703,
},
["Areias Sufocantes Visual"] = {
85704,
},
["Poder Sagrado!"] = {
85705,
},
["Abençoado pelo Fogo"] = {
85709,
},
["Abençoado pelo Ar"] = {
85711,
},
["Abençoado pela Terra"] = {
85712,
},
["Ignídea"] = {
85717,
85718,
99017,
166489,
166490,
166491,
166492,
166560,
166562,
166567,
166572,
},
["Cadente"] = {
85719,
87850,
124084,
189634,
189635,
},
["Sinalizador de Ataque"] = {
85720,
243345,
243350,
243351,
243352,
243353,
},
["Pipoca"] = {
85723,
85724,
85729,
243617,
},
["Esmagamento Desarmado"] = {
85732,
},
["Suco Repugnante"] = {
85733,
},
["Esmagamento de Abóbora"] = {
85735,
},
["Podre por Dentro"] = {
85737,
},
["Conversation Trigger 06"] = {
85743,
},
["Crowley Subjugado e Capturado"] = {
85750,
},
["Evocar Trogg Enraivecido"] = {
85754,
},
["Verificador de Distância de Ventos"] = {
85763,
},
["Bruma de Bomba Pestilenta"] = {
85764,
85765,
},
["Raio de Atração TAD"] = {
85771,
},
["Montar TAD"] = {
85772,
},
["Barragem Goblin"] = {
85773,
85774,
},
["Forçar Lançamento Montar TAD"] = {
85775,
},
["Summon Mortar Bunny"] = {
85778,
},
["Cosmético – Estado Alpha 50% (Permitir Enquanto Morto)"] = {
85779,
},
["Lamento de Agonia"] = {
85780,
},
["Evocar Heth'Jatar"] = {
85784,
},
["Pergaminho Rúnico de Fortitude II"] = {
85785,
},
["Corruptor de Almas"] = {
85788,
},
["Raiva da Nuvem Negra"] = {
85791,
},
["Estilhaçar Alma"] = {
85792,
111594,
111596,
115438,
209980,
209981,
210038,
219811,
219814,
219818,
219819,
219820,
219821,
222797,
222798,
222799,
222802,
318349,
321126,
328955,
395035,
395037,
395043,
1218617,
1218619,
1218620,
1317484,
1317487,
1317490,
1317491,
1317564,
},
["Criar Diário do Batedor"] = {
85796,
},
["Criar Óculos Quebrados"] = {
85798,
},
["Queimadura Fásica"] = {
85799,
},
["DPS Bônus de Dano Crítico do Lançador"] = {
85801,
},
["Curador Abnegado"] = {
85804,
114250,
216777,
469434,
469435,
},
["Cancelar Evocação Tarenar Golpessol"] = {
85807,
},
["Generic Quest Invisibility 6 (Vehicle)"] = {
85809,
},
["Ver Invis de Missão 20"] = {
85810,
87867,
89215,
89949,
91953,
98304,
99354,
},
["Chamado do Chefe"] = {
85812,
85814,
85815,
},
["Generic Quest Invisibility 20"] = {
85813,
},
["RDG: Evocar Beezil Esmerilhadeiro"] = {
85833,
},
["Fortitude Ancestral"] = {
85838,
85856,
207400,
207401,
239934,
},
["Crescimento Adrenal"] = {
85847,
},
["Feitiço do Bate-papo da Mascote"] = {
85848,
},
["Boneca de Pâmela - Evocar"] = {
85849,
},
["Alma do Caos"] = {
85850,
85852,
85853,
140521,
140522,
175816,
},
["Visual de Corrente 2"] = {
85861,
},
["Morteiro Sendo Disparado"] = {
85862,
},
["Esmagamento Troglodita"] = {
85867,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
