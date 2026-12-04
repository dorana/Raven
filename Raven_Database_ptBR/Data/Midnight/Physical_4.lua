local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Orathis Holding Seed Visual"] = {
214362,
},
["Aquecimento de Cenário de Aquisição do Ladino de Assassinato"] = {
214363,
228927,
},
["Lâminas do Assassino"] = {
214368,
},
["Grimório dos Caminhos Arcanos"] = {
214370,
},
["Mova-se como Ninguém: Portal Vil"] = {
214378,
},
["Inspecionando Caixote"] = {
214379,
},
["Seguidor: Svergan Manto Tempestuoso"] = {
214381,
},
["Seguidor: Hymdall"] = {
214382,
},
["Seguidor: Anão de Ferro"] = {
214383,
},
["Seguidor: Rei Ymiron"] = {
214384,
},
["Seguidor: Thorim"] = {
214385,
},
["Seguidor: Hodir"] = {
214386,
},
["Teleportar para Fora de Eredar"] = {
214390,
},
["Infiltrando-se"] = {
214391,
345716,
},
["Olhar Letárgico"] = {
214401,
},
["Valewalker Guardian Aura"] = {
214393,
},
["Barba Salobra Ressuscitado"] = {
214395,
},
["Conversation - TH - Ruin Entrance"] = {
214398,
},
["Teleportar para Fora de Vargoth"] = {
214400,
},
["Stellagosa Guardian + Scene Aura"] = {
214402,
},
["Poder de Magtheridon"] = {
214404,
},
["Conversation - TH - Jump End"] = {
214405,
},
["Evocar Guardião Andarilho do Vale"] = {
214406,
},
["Manter Evocação: Guardião Andarilho do Vale"] = {
214407,
},
["Salto Trovejante"] = {
214408,
214409,
},
["Barril Cheio"] = {
214428,
},
["Conversation - Arrived at Meryl"] = {
214432,
},
["Fist of Ra-Den AFK Aura"] = {
214438,
},
["Vigia das Tempestades"] = {
214440,
},
["Evocar Portal do Demônio"] = {
214442,
},
["Conversation - TH - Door Instructions Stage 2"] = {
214446,
},
["Chifres Dilacerantes"] = {
214448,
214453,
},
["Pesadelos Envolventes"] = {
214460,
214462,
214463,
},
["Balido do Coração Partido"] = {
214461,
},
["Conversation - Alodi Talk - Dogs - JMC"] = {
214465,
},
["Conversation - Alodi Talk - Upper Area - JMC"] = {
214466,
},
["Conversation - Alodi Talk - Cliff - JMC"] = {
214467,
},
["Caminhando na Trilha Arrasavento"] = {
214468,
},
["Ping Raging Tempests"] = {
214470,
},
["Pisada Pesada"] = {
214472,
},
["Conversation - TH - Enter Arachnid Section Stage 5"] = {
214474,
},
["Boleadeira Flamejante"] = {
214476,
220467,
},
["Energize (Longer, DNT)"] = {
214487,
},
["Pesadelo Devorador"] = {
214488,
214490,
},
["Almas do Pesadelo"] = {
214497,
},
["Conversation - Boss Defeated"] = {
214498,
},
["Kill Credit: Unseen Protection"] = {
214504,
},
["Estrelas Ecoantes"] = {
214508,
214519,
},
["Ping Ebonhorn"] = {
214509,
},
["Invisibilidade Demoníaca"] = {
214510,
},
["Remover Barreira"] = {
214512,
220011,
334801,
1235643,
1235644,
},
["Lua Carmesim"] = {
214513,
214518,
214520,
214521,
214523,
},
["Ira Celeste"] = {
214514,
},
["Brumas da Sabedoria"] = {
214516,
},
["Vestuário de Finley"] = {
214517,
},
["Lança de Pesadelo"] = {
214529,
},
["Mova-se como Ninguém: Caixote Explode"] = {
214531,
},
["Confronto no Templo Negro: Teleporte para cenário Templo Negro - Versão Altruis"] = {
214536,
},
["Evocar Lançador de Boleadeira"] = {
214537,
219123,
214538,
},
["Pisada Forte"] = {
214541,
395936,
412283,
412614,
},
["Conversation - Alodi Talk - Flying To Scenario - JMC"] = {
214546,
},
["Sublevar"] = {
214552,
},
["Abandon Bolas Quest"] = {
214554,
},
["Evocar Barão"] = {
214555,
},
["Barão está Próximo"] = {
214556,
},
["Ping de Combate de Escolta de Corine"] = {
214558,
},
["Cancel Summon Aura"] = {
214562,
},
["Hunter - Rush Arrives"] = {
214563,
},
["Desaparecimento de Corine"] = {
214568,
},
["Enervar Chifre-rúnico"] = {
214580,
214590,
},
["Captura de Verstok"] = {
214585,
},
["Cancel/Complete Scene - Verstok's Capture"] = {
214586,
},
["Arcane Channeling - Credit Scenario"] = {
214592,
},
["Ritual Nível 1"] = {
214595,
},
["Investida Territorial"] = {
214596,
214597,
},
["Lançar Barril de Peixes"] = {
214598,
},
["Ritual Nível 2"] = {
214600,
},
["Ritual Nível 3"] = {
214602,
},
["Forcado"] = {
214603,
},
["Potencialização do Caos"] = {
403303,
403304,
403305,
403306,
403308,
404557,
404564,
406915,
406916,
406917,
406920,
406922,
408577,
411718,
450138,
1238921,
1238922,
},
["Barra de Feitiço do Ritual Gigante"] = {
214607,
},
["Caixa-de-céu Pré-costa Partida"] = {
214608,
226036,
},
["Irritação!"] = {
214613,
275370,
455062,
},
["Armadilha de Energia Arcana"] = {
214615,
254084,
},
["Essência de Sonho"] = {
214616,
214623,
424666,
},
["Rastreador Dormindo"] = {
214617,
},
["Runa de Armadilha de Energia Arcana"] = {
214619,
},
["Fortitude do Senhora da Guerra"] = {
214624,
},
["Estouro de Chama Sombria"] = {
1257799,
},
["Setas Despedaçadoras"] = {
214629,
},
["Aura da Armadilha de Energia Arcana"] = {
214630,
},
["Erro de Decalque"] = {
214635,
},
["Nevoeiro Vermelho"] = {
214638,
},
["Local do Lançador de Boleadeira"] = {
214639,
},
["Desaparecimento de Iadreth"] = {
214640,
},
["Evocar Portal para o Templo Negro"] = {
214642,
},
["Desmaio"] = {
214644,
214646,
214647,
251597,
251598,
251600,
370638,
370641,
400224,
400225,
410812,
410813,
},
["Exaustão do Senhor da Guerra"] = {
214648,
},
["Guardião Barão"] = {
214650,
},
["Prevention Aura"] = {
214658,
246117,
},
["Gelo Nove"] = {
214664,
},
["Benção"] = {
214667,
},
["Estacando"] = {
214669,
},
["Pequeno Tambor"] = {
214674,
},
["Dente Afiado"] = {
214675,
214676,
258798,
},
["Chamada da Transformação Maníaca do Lacaio Vermelho 02"] = {
214678,
},
["Chamada da Transformação Maníaca do Lacaio Vermelho 03"] = {
214679,
},
["Chamada da Transformação Maníaca do Lacaio Vermelho 04"] = {
214680,
},
["Chamada da Transformação Maníaca do Lacaio Vermelho 05"] = {
214681,
},
["Disfarce de Fumaça"] = {
214682,
},
["Guardião Hadggar"] = {
214684,
},
["Blindagem Quebradiça"] = {
214691,
},
["Placas Ressonantes"] = {
214693,
214698,
},
["Portal da Emboscada Vil"] = {
214695,
},
["Chaves Arcanas"] = {
214696,
},
["Explosão de Chegada do Portal Vil"] = {
214699,
},
["Explosão do Portal Vil"] = {
214701,
},
["Largar Chaves"] = {
214702,
},
["Salvador da Explosão do Pesadelo"] = {
214706,
},
["Semente Antiga"] = {
214708,
1257875,
},
["Vandros Cosmetic Channel"] = {
214709,
},
["Pegada Vil e Teleporte"] = {
214730,
214751,
},
["As presas de Ashamane - Abandonar"] = {
214722,
214724,
214727,
},
["Destruir Artefato: Presas de Ashamane"] = {
214725,
},
["Entrar no Barco"] = {
214728,
268925,
271618,
},
["Conversation - Fel Ambush"] = {
214729,
},
["Visão de Asas de Ébano"] = {
214733,
},
["Presas Retalhadoras"] = {
214736,
},
["Magos Encontrados"] = {
214741,
},
["Marcador Infinito de Helbrine"] = {
214742,
},
["Almas Atormentadas"] = {
214744,
216695,
},
["Estrela em Ascensão"] = {
388849,
},
["Boss Reveal Scene: Frost Mage"] = {
214758,
},
["Evocar Tambor"] = {
214759,
},
["Definir você para fase do tambor"] = {
214760,
},
["Cancel/Complete Scene - Frost Mage Boss Reveal"] = {
214762,
},
["Criar Pilha de Tomos"] = {
214763,
},
["Criar Louça Fina"] = {
214764,
},
["Criar Robe de Thalyssra"] = {
214765,
},
["Pergaminhos Coletados"] = {
214767,
},
["Fase: Critério Concluído de \"Um segredo ancestral\""] = {
214768,
},
["Remoção do Guardião Millhouse"] = {
214770,
},
["Evocar Tambor para Lista de Ameaça"] = {
214772,
},
["Conversation - Lose the Staff"] = {
214773,
},
["Hakkar Aparece"] = {
214774,
},
["Tá Frio Lá Fora"] = {
214776,
},
["Teleportar: para fora do reino Eredar"] = {
214778,
},
["Conversation - Get Out of Eredar Realm"] = {
214780,
},
["Chocar Ovo de Aranha"] = {
214781,
266139,
},
["Cancel Temp Aura"] = {
214783,
},
["Accept Conversation"] = {
214784,
219986,
243507,
243537,
},
["Dress Conversation"] = {
214785,
},
["Tomes Conversation"] = {
214786,
},
["Gerar Filhotes"] = {
214787,
214792,
470366,
470368,
},
["Scrolls Conversation"] = {
214788,
},
["Talho de Alfanje"] = {
214794,
269996,
274957,
277300,
},
["Glaives de Guerra do Caos"] = {
214795,
},
["Lâminas Sangrentas"] = {
214797,
214801,
},
["Uivo de Ingvar"] = {
214802,
},
["Lamento de Svala"] = {
214803,
},
["Sinalizador de Fal'adora Ativado"] = {
214805,
},
["Réquiem de Angerboda"] = {
214807,
},
["Cintilapônei GG"] = {
214813,
},
["Despawn Door"] = {
214818,
},
["Canalizar Uso Ajoelhado"] = {
214819,
},
["Complete Conversation"] = {
214822,
217774,
227830,
227836,
242827,
245541,
250343,
},
["Troca Órfica"] = {
214824,
},
["Flechas de Vento"] = {
214826,
},
["Jeremy's Test Area Trigger"] = {
214833,
},
["Confrontation at the Black Temple: Step 01 Completed Conversation - Part 1"] = {
214835,
},
["Feras do Pesadelo"] = {
214876,
},
["Nevoeiro Aprisionante"] = {
214878,
225797,
},
["Transferência de Personalidade"] = {
214880,
215065,
},
["Constructo Desativado"] = {
214881,
},
["Personalidades Duplas"] = {
214882,
215066,
},
["Confronto no Templo Negro: Raio de Porta de Malévola"] = {
214885,
},
["Confronto no Templo Negro: Raio Ocular [Masculino]"] = {
214886,
},
["Confronto no Templo Negro: Akama captura o Illidari"] = {
214888,
},
["Cilada Relâmpago"] = {
214889,
},
["Evoca um Portal para Martelo Vil"] = {
214890,
},
["Confronto no Templo Negro: Teleporte para Martelo Vil"] = {
214891,
},
["Lábia de Thal'kiel – Espreitador do Medo"] = {
214902,
214941,
228745,
228747,
},
["A Gorja Faminta"] = {
214903,
},
["Calcinador da Carne"] = {
214906,
},
["Lábia de Thal'kiel – BLOQUEADOR do Espreitador do Medo"] = {
214908,
228746,
},
["Engole-almas"] = {
214909,
},
["Fúria de Goldrinn"] = {
214910,
},
["Presas do Primogênito"] = {
214911,
},
["Ligação com Ursoc"] = {
214912,
},
["Florescer de G'Hanir"] = {
214913,
},
["Espírito Vinculado"] = {
214914,
},
["Flechas Corta-vento"] = {
214915,
},
["Voz dos Deuses Selvagens"] = {
214916,
},
["Magilâmina Potencializada"] = {
214918,
},
["Maginato"] = {
214919,
},
["Robustez do Andarilho"] = {
214920,
},
["Golpes Pairavento"] = {
214922,
},
["Toque de Prata"] = {
214923,
},
["Luz Inexorável"] = {
214924,
},
["Chama Proibida"] = {
214925,
},
["Sussurros Obscuros"] = {
214927,
},
["Precisão de Assassino"] = {
214928,
},
["Aço Amaldiçoado"] = {
214929,
},
["Legilâmina"] = {
214930,
},
["Poder do Guardião da Tempestade"] = {
214931,
},
["Golpes Quebraterra"] = {
214932,
},
["Fluxo das Marés"] = {
214933,
382039,
},
["Poder Duradouro de Thal'kiel"] = {
214935,
},
["Aço Inquebrável"] = {
214937,
},
["Baluarte Inquebrável"] = {
214939,
},
["Agarre Infernal"] = {
214940,
},
["Revelação de Melris"] = {
214942,
},
["Lábia de Thal'kiel – Escravizar Demônio"] = {
214944,
},
["Lábia de Thal'kiel – BLOQUEADOR de Escravizar Demônio"] = {
214945,
},
["Lábia de Thal'kiel – Evocar Escravizar Demônio "] = {
214946,
},
["Lábia de Thal'kiel – Olho de Kilrogg"] = {
214947,
},
["Lábia de Thal'kiel – BLOQUEADOR de Olho de Kilrogg"] = {
214948,
},
["Lábia de Thal'kiel – Evocar Olho de Kilrogg"] = {
214949,
},
["Lábia de Thal'kiel – BLOQUEADOR de Portal Demoníaco"] = {
214950,
},
["Lábia de Thal'kiel – Portal Demoníaco"] = {
214951,
},
["Lábia de Thal'kiel – Evocar Portal Demoníaco"] = {
214952,
},
["Cólera de Svergan"] = {
214954,
},
["Combat Tracker"] = {
214955,
},
["Olhar Inquisidor"] = {
214957,
},
["Guardas Hostis"] = {
214959,
},
["Kill Credit: Ebyssian Flashback"] = {
214960,
},
["Redução de Dano Invisível"] = {
214963,
},
["Lâmina Sangrenta"] = {
214967,
},
["Evocar Orbe Atormentador"] = {
214970,
216934,
216935,
216936,
},
["Canal Sombrio DK"] = {
214973,
},
["Feixe do Cavaleiro da Morte"] = {
214978,
227814,
231506,
},
["Seguidor: Arquimago Kalec"] = {
214986,
},
["Cancel Disguise"] = {
214987,
},
["Chute para Derrubar"] = {
214989,
},
["Consumir os Vivos"] = {
214999,
215000,
215018,
},
["Coruja Guardiã"] = {
214994,
},
["Campeão: Akama"] = {
215001,
},
["Lábia de Thal'kiel – BLOQUEADOR do Ritual de Evocação"] = {
215002,
},
["Lábia de Thal'kiel – Evocar Ritual de Evocação"] = {
215003,
},
["Lábia de Thal'kiel – Ritual de Evocação"] = {
215004,
},
["Conversation - Vrykul Missing"] = {
215006,
},
["Capturar Canisvil"] = {
215007,
215010,
},
["Seguidora: Arquimaga Modera"] = {
215009,
},
["Rodando"] = {
215012,
},
["Frost Mage Questing Complete"] = {
215019,
215095,
215520,
},
["Arrancar pedaço"] = {
215025,
},
["Demon Illusion Spawn Cosmetic"] = {
215026,
},
["Deactivated Construct Cosmetic Freeze"] = {
215039,
},
["Fome Persistente"] = {
215041,
215059,
215063,
},
["Criar Carne Falsa"] = {
215044,
},
["Circuitos Resilientes"] = {
215045,
},
["Lançamento Arcano Omni"] = {
215046,
},
["Aura de Energia nível 01"] = {
215048,
},
["Arranhão Dilacerante"] = {
215056,
},
["Segurar Pedra"] = {
215060,
},
["Garras de Ferro"] = {
215061,
},
["Talho Tóxico"] = {
215062,
},
["Evocar Pedaço de Carne"] = {
215067,
},
["Comando de Tak'theritrix"] = {
215069,
},
["Entrar em transe – Rastro de Cherio"] = {
215071,
},
["Raiva Catártica"] = {
215072,
},
["Outra Metade – Rastro de Cheiro"] = {
215080,
},
["Falsa Investida"] = {
215082,
},
["Salto Evasivo"] = {
215084,
},
["Conversation: Noggenfogger"] = {
215085,
215086,
215118,
215619,
215621,
215622,
215623,
215624,
217577,
217578,
217579,
217580,
217585,
217586,
217591,
217596,
217598,
217599,
217601,
217602,
217604,
217605,
217609,
217610,
},
["Corça de Carga"] = {
215087,
},
["Comer Pernil"] = {
215088,
},
["Condutor do Destino"] = {
215157,
},
["Experimento"] = {
215093,
},
["Vértebras de Naj'entus"] = {
227201,
227203,
},
["Teleportar: Para fora da Câmara de Alodi"] = {
215097,
},
["Missão cumprida: A Sina do Andarilho do Vale"] = {
215108,
},
["Os Regicidas"] = {
215113,
215114,
215115,
},
["Campeão: Vulto de Akama"] = {
215116,
},
["Campeã: Mãe Matrona Malévola"] = {
215117,
},
["Sound Super Regen"] = {
215121,
},
["Sound Super Block"] = {
215122,
},
["Sound Super Crit"] = {
215123,
},
["Sound Super Parry"] = {
215124,
},
["Vento Vil"] = {
215125,
215142,
},
["Campeão: Altruis, o Sofredor"] = {
215129,
},
["Campeão: Kayn Solfúria"] = {
215133,
},
["[DNT]Holding Pearl"] = {
215135,
},
["Dar Areia Fina"] = {
215136,
},
["Campeã: Asha Corvocanto"] = {
215138,
},
["Canalização Longa"] = {
215141,
},
["Viajar para Nova Dalaran"] = {
215144,
},
["Cosmetic - Kneel and Read"] = {
215145,
},
["Estabilizando"] = {
215146,
215147,
233342,
284298,
284739,
284742,
284975,
360173,
1217320,
1219667,
},
["Campeã: Kor'vas Sangrespinho"] = {
215148,
},
["Beber Sentado"] = {
215150,
},
["Seguidor: Millhouse Manavento"] = {
215152,
},
["Chegar ao Centro com Semente"] = {
215153,
},
["Isca de Verme-meridiano"] = {
215154,
},
["Arremessar Murloc"] = {
215156,
215161,
295723,
388563,
388572,
},
["Seguidor: Elemental Arcano"] = {
215164,
},
["Devorador de Vidas"] = {
215165,
},
["Atingido por Fragmento"] = {
215166,
},
["Poça de Sangue de Pedaço de Carne Emporcalhada"] = {
215167,
},
["Seguidor: Ravandwyr"] = {
215168,
},
["Evocar Narrador"] = {
215170,
},
["Seguidor: Esara Verrix"] = {
215171,
},
["Jeremy's Test Decal"] = {
215180,
},
["Chamas do Fosso"] = {
215183,
},
["Atirar Lança"] = {
215185,
259603,
259608,
},
["Gurglrgmrgl!"] = {
215186,
223412,
},
["Gut Fish - Visual"] = {
215190,
},
["Gema Estranha"] = {
227164,
},
["Fiar Gradual"] = {
215197,
215198,
},
["Pergaminho da Runa de Gelo"] = {
215199,
},
["Cure-me"] = {
215211,
369407,
},
["Durabilidade Demoníaca"] = {
215223,
},
["Caixote de Armamento Lazúli"] = {
215229,
},
["Fúria Aterradora"] = {
215233,
215234,
},
["Emborcar"] = {
215237,
},
["Pergaminho da Runa Calcinante"] = {
215239,
},
["Kill Credit: Blacksmith Kyriel"] = {
215242,
},
["Fale com PNJ"] = {
215243,
},
["Pergaminho da Runa do Meridiano"] = {
215244,
},
["Varredor Automático"] = {
215245,
215252,
},
["Sedução da Mãe Shahraz"] = {
215250,
},
["Modificador de Escala -40%"] = {
215251,
},
["Sobreposição da Visão Espectral"] = {
215254,
},
["Perseguição Rápida"] = {
216028,
},
["Confrontation at the Black Temple: Step 01 Completed Conversation - Part 2"] = {
215255,
},
["Trazendo a Luz..."] = {
215258,
},
["Confrontation at the Black Temple: Teleport Visual"] = {
215261,
},
["Zona de Missão de Encaminhamento já adquirida"] = {
215269,
},
["Incineração Diabril"] = {
215273,
},
["Mira"] = {
215274,
244696,
},
["Rasgão Caótico"] = {
215276,
219117,
394243,
},
["Cola Entregue"] = {
215281,
},
["Nuvens de Tempestade"] = {
436201,
},
["AI Cast - Forbidden Tome"] = {
215295,
},
["Revanche na Jaula"] = {
215299,
215321,
},
["Orbe de Vidência"] = {
215301,
},
["Cancel Forbidden Tome Aura"] = {
215304,
},
["AI Cast - Felblaze Oil"] = {
215308,
},
["Aplicando"] = {
319666,
319697,
319698,
319699,
445523,
1255295,
1261058,
1266227,
},
["Crescimento Abundante"] = {
215312,
223518,
223603,
280551,
},
["Sentidos Endurecidos"] = {
215313,
},
["Corrente de Ar"] = {
313425,
313430,
},
["Crystal Dummy Aura 1"] = {
215316,
},
["Crystal Dummy Aura 2"] = {
215325,
},
["Crystal Dummy Aura 3"] = {
215326,
},
["Crystal Dummy Aura 4"] = {
215327,
},
["Crystal Dummy Aura 5"] = {
215328,
},
["Coordenar"] = {
215333,
},
["Lança de Aspecto Perverso"] = {
215337,
215342,
215346,
},
["AI Cast - Vrykul Spear"] = {
215339,
},
["Confronto no Templo Negro: Raio Ocular [Female]"] = {
215343,
},
["Confrontation at the Black Temple: Caught Visual"] = {
215344,
},
["Summon Long-Forgotten Hippogryph"] = {
215345,
},
["Ganchos do Trovão"] = {
215348,
215349,
},
["AI Cast - Plate of Leftovers"] = {
215356,
},
["Dissipar Barreira"] = {
215359,
230934,
},
["Evocar Ossos"] = {
215363,
},
["Garra Carpal"] = {
215364,
},
["Poder de Taurson"] = {
215366,
215367,
},
["Demonic Improvements: Loramus' Story Conversation"] = {
215368,
},
["Nocaute!"] = {
215373,
},
["A Gorja Precisa Comer"] = {
215377,
},
["Armas dos Elementos"] = {
215381,
},
["Ping Captive"] = {
215384,
287473,
312519,
320264,
},
["Evocar Than"] = {
215389,
},
["Evocar Estynna"] = {
215392,
},
["Fragmento de Alma Inferior"] = {
215393,
},
["Pedrada"] = {
215394,
},
["Batida Cambaleante"] = {
215395,
357862,
},
["Farejador Mestre"] = {
215403,
},
["Urro dos Espíritos"] = {
215445,
215447,
215487,
},
["Confronto no Templo Negro: Teleportar para cenário Templo Negro - Versão Kayn"] = {
215411,
},
["Começar o Encantamento"] = {
215417,
},
["Encantando"] = {
215421,
455538,
},
["Confronto no Templo Negro: Evocar Vulto de Akama"] = {
215422,
},
["Boost 2.0 [Priest|Disc] - Advanced Combat B - Watcher"] = {
215423,
},
["Boost 2.0 [Priest|Disc] - Advanced Combat A - Watcher"] = {
215424,
},
["Evocar Garona"] = {
215426,
},
["Ciclogênese"] = {
215431,
215434,
},
["Vigília da Sentinela"] = {
451546,
},
["Convecção"] = {
215440,
215441,
372083,
416715,
},
["Peçonha Necrótica"] = {
215449,
215451,
215452,
215459,
215469,
218831,
331192,
358012,
},
["Seguidor: Yvelyn"] = {
215453,
},
["Evoca Taça de Vinho de Mana"] = {
215462,
},
["Suramar - Ly'leth City Intro Scene - JSB"] = {
215465,
},
["Arrive in Suramar Intro"] = {
215470,
},
["Set Quest Credit for Ebonchill"] = {
215477,
},
["Postura Evasiva"] = {
215479,
322120,
},
["Evocar Verene"] = {
215481,
},
["AI Cast - Empyrean Society Brazier"] = {
215483,
},
["Nave da Legião"] = {
215486,
225710,
226225,
235074,
241214,
},
["Golpe Chifrudo"] = {
215488,
},
["Aparição Fantasmagórica"] = {
215491,
},
["Suspenso"] = {
215504,
1292824,
},
["Evocar Aranito Espocante"] = {
215505,
215507,
215508,
},
["Penas Serrilhadas"] = {
215506,
},
["AI Cast - Vargoth's Retreat Doughnut"] = {
215522,
},
["AI Cast - Vargoth's Retreat Crystal Ball"] = {
215524,
},
["AI Cast - Vargoth's Retreat Scroll"] = {
215526,
},
["AI Cast - Vargoth's Retreat Journal"] = {
215529,
},
["Desaparecer com Pedro"] = {
215531,
},
["Evocar Pedro"] = {
215532,
},
["Trauma"] = {
215537,
215538,
},
["Set Quest Credit for non Frost Mages"] = {
215539,
},
["Aura: Remoção de Kalec"] = {
215540,
},
["Phin Ping - Right Pile"] = {
215541,
},
["Phin Ping - Wrong Cocoon"] = {
215542,
},
["Phin Ping - Right Cocoon"] = {
215543,
},
["Kill Credit: Mrgls of Endearment"] = {
215544,
},
["Protect Lyana: Participation Aura"] = {
215548,
},
["Kill Credit: Protect Lyana"] = {
215549,
},
["Fim de Evento"] = {
215554,
1230112,
},
["Caixote de Armamento Lazúli Encantado"] = {
215561,
},
["Ping Arthas"] = {
215563,
283766,
},
["Pássaro na Mão"] = {
215564,
},
["Caixa-de-céu do Éter Falsa"] = {
215565,
233573,
},
["Raiva Interior"] = {
215573,
},
["Enviar Evento: Onda 1"] = {
215575,
},
["Caminhada nas Brumas"] = {
353110,
353111,
},
["Enviar Evento: Onda 2"] = {
215578,
},
["Enviar Evento: Onda 3"] = {
215580,
},
["Pulsing Egg Cosmetic"] = {
215581,
},
["Unhas Rasgantes"] = {
269256,
},
["Malace nas Terras Vraikalen: Aliança - Taxi Dalaran Desaprendido --> Valdisdall"] = {
215595,
},
["Malace nas Terras Vraikalen: Horda- Taxi Dalaran Desaprendido --> Valdisdall"] = {
215597,
},
["Ilusão: Nenhuma"] = {
215600,
},
["Bat Ghost Visual"] = {
215605,
},
["Legion Expansion Started Tracking Quest"] = {
215608,
},
["Braseiro Fantasmagórico"] = {
215620,
},
["Fervura de Ossos"] = {
215633,
215708,
},
["Impaled Visual"] = {
215635,
},
["Kill Credit: Close Legion Portal"] = {
215642,
},
["Evocar Guarda (Combate)"] = {
215651,
},
["Escudo de Virtude"] = {
215652,
},
["Feitiço de evocação de boneco elemental instável"] = {
215665,
},
["Preload Suramar Intro Personal Phase"] = {
215671,
},
["Portal para o Pico da Serenidade"] = {
216029,
312010,
},
["Criar Carregamento - Tropa - Bruxo - Diabrete - Bando de Diabretes Selvagens"] = {
215673,
},
["Construir Tropa - Diabrete - Bando de Diabretes Selvagens"] = {
215674,
},
["Abandon Quest: Trail of Echoes"] = {
215675,
},
["Phin Ping - Open Cocoon"] = {
215682,
},
["Conversation - God-King Scene"] = {
215685,
216972,
},
["Evocar Elemental Instável"] = {
215691,
},
["Talho dos Mares"] = {
215697,
},
["Escondido"] = {
215703,
270504,
305606,
311989,
316903,
326945,
335793,
343082,
343084,
350395,
355461,
372191,
463324,
463325,
471118,
471138,
},
["Kill Credit: Archmage Khadgar"] = {
215704,
},
["Cosmetic Lava Eruption"] = {
215716,
},
["Criar Carregamento - Tropa - Bruxo - Demônios Guardiões Coléricos Vis"] = {
215718,
},
["Construir Tropa - Demônios Guardiões Coléricos Vis"] = {
215719,
},
["Rasga-tripa"] = {
215721,
},
["Elinna Walking Conversation"] = {
215722,
},
["Tributo dos Worgen a Uther"] = {
215726,
},
["Tributo dos Pandarens a Uther"] = {
215728,
},
["Ajoelha e Segura o Arco"] = {
215731,
},
["Scene: Moonfall Outro"] = {
215733,
},
["Tributo dos Goblins a Grom"] = {
215734,
},
["Tributo dos Pandarens a Grom"] = {
215735,
},
["Olhos Vis"] = {
215737,
231985,
233560,
233677,
236261,
},
["Revelar Demônio"] = {
215743,
},
["Afiar Espada"] = {
215744,
},
["Cria de Serpentrix"] = {
215750,
},
["Sucção"] = {
215749,
219647,
239477,
},
["Tiro Incapacitante"] = {
215755,
215756,
},
["Bomba de Impacto"] = {
215759,
},
["Implosão Vil"] = {
215762,
},
["Implosão Vil sub feitiço 02"] = {
215764,
},
["Labareda de Luz"] = {
215768,
355851,
356084,
},
["Strange Bedfellows: Spawn Lochaber Spacer Aura & Malace Met Kill Credit"] = {
215770,
},
["Aura: Vargoth Resgatado"] = {
215772,
},
["Teleportar para o Salão da Ordem dos Caçadores de Demônios"] = {
215782,
232170,
},
["Teleportar para o Salão da Ordem dos Cavaleiros da Morte"] = {
215783,
},
["Teleportar para o Salão da Ordem dos Druidas"] = {
215784,
},
["Teleportar para o Salão da Ordem dos Caçadores"] = {
215786,
},
["Teleportar para o Salão da Ordem dos Magos"] = {
215787,
},
["Teleportar para o Salão da Ordem dos Monges"] = {
215788,
},
["Teleportar para o Salão da Ordem dos Paladinos"] = {
215789,
235568,
},
["Teleportar para o Salão da Ordem dos Sacerdotes"] = {
215790,
},
["Teleportar para o Salão da Ordem dos Ladinos"] = {
215791,
},
["Teleportar para o Coração de Azeroth"] = {
215792,
},
["Teleportar para o Salão da Ordem dos Bruxos"] = {
215793,
},
["Teleportar para o Salão da Ordem dos Guerreiros"] = {
215794,
},
["Bocarra"] = {
215796,
427996,
},
["Abraço de Urso"] = {
215799,
},
["Diabrete"] = {
215809,
215812,
215814,
},
["Bafo Imundo"] = {
261716,
290241,
},
["Demônio Guarda Vil"] = {
215822,
215824,
215826,
},
["Demônio Guardião Colérico Vil"] = {
215827,
215828,
215829,
},
["Acólito da Colheita Negra"] = {
215832,
215833,
215834,
},
["Set Quest Credit for End of Saga"] = {
215838,
},
["Zone Support - All Zones / Building Activation Manager"] = {
215843,
},
["Familiar Vil"] = {
215847,
},
["Bolsa de Seis Almas"] = {
215850,
218837,
},
["Cancel Ride Vethir"] = {
215851,
},
["Devoto da Verdade"] = {
215854,
215903,
215907,
215951,
227259,
},
["Terra em Chamas"] = {
215856,
215872,
},
["Evento: Jogador para Vargoth"] = {
215862,
},
["Aura: Vargoth Ping Player"] = {
215863,
},
["Marés Altas"] = {
1283142,
1283343,
1283349,
1283350,
},
["Boost 2.0 [Mage|Frost] - Watch for Ice Lance With Fingers of Frost"] = {
215878,
},
["Boost 2.0 [Mage|Frost] - On Ice Lance With Fingers of Frost"] = {
215880,
},
["Boost 2.0 [Mage|Frost] - Watch for Fingers of Frost"] = {
215881,
},
["Cosmetic Fel Eruption"] = {
215882,
},
["Fingir de Morto Permanente (Queimado v2)"] = {
215899,
},
["Energia Volátil"] = {
215908,
451303,
},
["Longevidade Atroz"] = {
215911,
},
["Eco Revelador"] = {
215912,
},
["Conversation - Vethir Flavor"] = {
215914,
},
["Truthguard Area Trigger"] = {
215919,
227258,
254055,
},
["Ver Orik Fidélio"] = {
215922,
215924,
},
["Ver Travard"] = {
215926,
215927,
},
["Ver Efrina"] = {
215930,
215932,
},
["Ver Tahu"] = {
215933,
215934,
},
["Sugar Alma"] = {
304164,
},
["Centelha da Varinha"] = {
215937,
},
["Cosmetic - Holy Glow"] = {
215939,
},
["Conduíte da Alma"] = {
362298,
362436,
},
["Wand Spark Guardian Aura"] = {
215947,
},
["Evocar: Centelha da Varinha 1"] = {
215948,
},
["Evocar: Centelha da Varinha 2"] = {
215953,
},
["Evocar: Centelha da Varinha 3"] = {
215954,
},
["Caminho do Valarjar"] = {
215964,
215965,
216010,
216011,
216012,
216013,
216014,
216015,
},
["Feixe Duplo"] = {
215961,
},
["Enlevado"] = {
215966,
234268,
},
["Boost 2.0 [Mage|Frost] - Frost Nova Refunder"] = {
215968,
},
["Poderio Sagrado"] = {
215970,
},
["Rajada de Sangue Violenta"] = {
215975,
},
["Pesadelo Carniceiro"] = {
215973,
},
["Evocar Calydus"] = {
215979,
},
["Selia Area Trigger"] = {
215981,
},
["Espírito do Redentor"] = {
215982,
217941,
},
["Quin'el Area Trigger"] = {
215983,
},
["Coura Area Trigger"] = {
215984,
},
["Nenhuma Brasa Surge"] = {
215991,
},
["Aguilhão de Mana"] = {
235984,
},
["Transformar em Fenecido"] = {
215994,
},
["Olhar de Odyn"] = {
215997,
},
["Caos Corruptor"] = {
246591,
284395,
},
["Saltar para a Fortaleza Celeste"] = {
216016,
},
["Evocar: Centelha da Varinha 4"] = {
216017,
},
["Vestuário do Papai Murloc"] = {
216018,
},
["Vestuário da Mamãe Murloc"] = {
216021,
},
["Feixe de Orbyth"] = {
216022,
},
["Barreira Sagrada"] = {
216023,
249365,
262248,
281780,
369031,
400608,
428691,
441897,
},
["Zona de Éter"] = {
216026,
465283,
},
["Campeão: Belath Aurolume"] = {
216031,
},
["Evoca Lorde Maximiliano Tyrosus"] = {
216037,
216261,
},
["Grito dos Atormentados"] = {
216044,
},
["Evoca Guviena"] = {
216056,
216057,
},
["Evoca Arquimago Vargoth"] = {
216060,
},
["Sombra do Perscrutador"] = {
216068,
216069,
216070,
216091,
216103,
},
["Raiva Destruidora"] = {
216072,
216073,
},
["Surto de Bruma"] = {
216074,
},
["Set Quest Credit for Brother's Trail"] = {
216077,
},
["Starting Area Marker (A)"] = {
216078,
},
["O Arquimago Vargoth está próximo"] = {
216080,
},
["Esquilo-Bomba Mecânico"] = {
216092,
216093,
},
["Batida Descontrolada"] = {
216088,
},
["Ritssyn Esgardechama"] = {
216089,
},
["Limpar Área"] = {
216112,
},
["Phin Ping - Bad Pile"] = {
216119,
},
["Evocação da Luz"] = {
216122,
},
["Calafrio Mortal"] = {
216123,
216155,
216177,
},
["Corrupção Sanguínea"] = {
252600,
253579,
255045,
255705,
262987,
},
["Caça-Mortalhas"] = {
216133,
},
["Dança das Penas"] = {
216198,
216205,
},
["Natureza Flamejante"] = {
216152,
},
["Gêmeas Eredar"] = {
216153,
216156,
216162,
},
["Lady Látega"] = {
216157,
},
["Grã-bruxa Alythessa"] = {
216160,
},
["Aura: Pedra da Alma dos Filhos da Noite Usável"] = {
216166,
},
["Conferir Invisibilidade"] = {
216171,
},
["Golpes Primorosos"] = {
216172,
},
["Evoca Veículo de Resgate Morcevil"] = {
216174,
225306,
},
["Revelação de Su Hee"] = {
216179,
},
["Ruptura de Energia"] = {
216184,
216185,
},
["Evoca Cristais Pulsantes"] = {
216193,
},
["Conversation - Vydhar Flavor"] = {
216211,
},
["Voar para Tenda Tirocerto"] = {
216213,
216216,
},
["Foco Ritual"] = {
216530,
216534,
},
["Signo do Poder"] = {
216228,
},
["Receita: Máscara de Couro Bélico (Grau 2)"] = {
216231,
},
["Receita: Luvas de Couro Bélico (Grau 2)"] = {
216232,
},
["Receita: Calças de Couro Bélico (Grau 2)"] = {
216233,
},
["Receita: Guantes Batalhantes (Grau 2)"] = {
216234,
},
["Receita: Elmo Batalhante (Grau 2)"] = {
216235,
},
["Receita: Perneiras Batalhantes (Grau 2)"] = {
216236,
},
["Poder Cristalino"] = {
216248,
216252,
},
["Aprisionar em Chamas"] = {
216256,
216257,
221429,
221430,
},
["Rastros do Lado do Cliente"] = {
216258,
221806,
},
["Contemplação Profunda"] = {
216268,
},
["Aura de Permissão"] = {
216269,
},
["Talhos Selvagens"] = {
216273,
390864,
},
["Muitos Cairão"] = {
216274,
},
["Conversation: Champion Kira"] = {
216275,
},
["Evocar Pedregulho"] = {
216297,
},
["Evocar Estilhaço"] = {
216298,
},
["Pedra da Alma dos Filhos da Noite"] = {
216307,
235223,
},
["Comer Sentado"] = {
216322,
262289,
},
["Cruzado Vingador"] = {
394088,
},
["Ensopado de Batata"] = {
216334,
},
["Legion Invasion Spawn Cosmetic"] = {
216335,
222514,
},
["Reiniciar Missão"] = {
216336,
283843,
},
["Represália da Natureza"] = {
216340,
},
["Entalhes em Runas"] = {
216341,
268207,
268210,
469379,
},
["Costelas"] = {
216354,
},
["Bombardeio Arcano"] = {
291230,
352556,
424951,
458423,
458438,
458439,
458444,
},
["Filho d'Água"] = {
216355,
},
["Leave for Broken Shore Client Scene"] = {
216356,
},
["Gravação em Runas"] = {
216357,
216358,
},
["Inferno em Ascensão"] = {
216359,
216369,
},
["Ajuste de Transbordo de PV Mítico"] = {
216362,
},
["Manter Evocação: Pedro"] = {
216364,
},
["Balista Explosiva"] = {
216365,
},
["Ressurgência da Terra"] = {
216366,
},
["Corrente Eterna Periódica"] = {
216370,
},
["Lançador da Batalha pela Exodar"] = {
216378,
},
["Kathra'natir Cosmetic Beam"] = {
216381,
},
["Carregando Dois Barris"] = {
216397,
217943,
},
["Padecimento"] = {
216412,
238558,
362189,
362190,
},
["Banimento Arcano"] = {
216414,
},
["Conversation: Yalia Yells"] = {
216415,
},
["Barra de Feitiço de Sacerdote de Disciplina"] = {
216416,
},
["Barra de Feitiço de Sacerdote Sagrado"] = {
216419,
},
["Explosão de Fogo"] = {
216427,
},
["Carregando Barril - Braço Direito"] = {
216439,
},
["Carregando Barril - Braço Esquerdo"] = {
216440,
},
["Evocar Eitrigg"] = {
216443,
233790,
269222,
277385,
277386,
305920,
},
["Cancel Eitrigg Aura"] = {
216447,
},
["Mova-se como ninguém: Rastros do Diabrete Sorrateiro"] = {
216454,
},
["Bolha Salobra"] = {
216460,
216462,
297324,
297335,
297338,
297398,
297402,
303276,
},
["Instabilidade de Estilhaço"] = {
216457,
},
["Tormented Soul Spawn"] = {
216459,
},
["Pescador Telúmino"] = {
216461,
216487,
216489,
216490,
216491,
216492,
},
["Divisão de Estilhaço"] = {
216466,
},
["Expressão - MãosFechadas"] = {
216469,
},
["Conversation: Emmarel End Speech"] = {
216477,
218560,
},
["Juramento"] = {
216483,
216502,
},
["Evocar Dalton"] = {
216497,
},
["Caos Infinito"] = {
278442,
278473,
278477,
},
["Cancel Dalton Aura"] = {
216503,
},
["Onda Esmagadora"] = {
276984,
276985,
276986,
276988,
375385,
},
["Cosmetic - Kathra Beam State"] = {
216505,
},
["Demonology Skull Visual Test"] = {
216524,
},
["A Oferta Final: Evocar Kil'jaeden"] = {
216525,
},
["A Oferta Final: Evocar Portal"] = {
216532,
},
["A Oferta Final: Runas de Portal"] = {
216533,
},
["Genérico - Tremer Câmera Terremoto - 4 s - Visto Apenas Pelo Lançador"] = {
216537,
},
["Cosmetic - Demonic Circle - Teleport Visual [Spawn]"] = {
216540,
},
["Cosmetic - Demonic Circle - Teleport Visual"] = {
216563,
},
["Visitantes Inesperados: Caria e Varedis Saem"] = {
216609,
},
["The Invasion of Niskara: Teleport to the Niskara Scenario - Altruis Version"] = {
216677,
},
["The Invasion of Niskara: Scenario Start Client-Side Scene"] = {
216678,
},
["Ativando Painel de Controle"] = {
216679,
232566,
232591,
},
["The Invasion of Niskara: Teleport to the Niskara Scenario - Kayn Version"] = {
216680,
},
["Cristal de Gelo"] = {
216696,
},
["Fingir e Voltar à Vida"] = {
216709,
},
["Alma Atormentada Consumir"] = {
216714,
},
["Estouro Etéreo"] = {
1235362,
},
["Anel de Sombras"] = {
216725,
216728,
},
["Poder Excessivo"] = {
216746,
459275,
459276,
459282,
459320,
},
["Evocar Exilado Fenecido"] = {
216747,
219220,
223091,
223745,
},
["Evocar Berserker Fenecido"] = {
216750,
},
["Evocar Mana-fúria Fenecido"] = {
216752,
},
["Evocar Mago-vidente Fenecido"] = {
216753,
},
["Onda Negra"] = {
216756,
216866,
234685,
235047,
235048,
235049,
235050,
},
["Expulsão de Energia"] = {
216765,
216766,
216770,
216771,
216772,
386077,
386338,
},
["Legertha Cosmetics"] = {
216778,
},
["Ping Guard"] = {
216784,
370202,
370210,
370214,
},
["Seguidor: Loren Casco Feroz"] = {
216785,
},
["Seguidor: Rexxar"] = {
216787,
273025,
},
["Seguidora: Senhora das Feras Hilaire"] = {
216788,
},
["Seguidora: Addie Chiabrejo"] = {
216789,
},
["Seguidor: Rosarães Guima"] = {
216790,
},
["Seguidor: Guarda-caça Blake"] = {
216791,
},
["Ping Citizen"] = {
216792,
334278,
},
["Seguidor: Halduron Asaluz"] = {
216793,
},
["Phin Ping - Check House"] = {
216795,
},
["Devorar Fanático"] = {
216797,
216826,
},
["Revocar Glaives"] = {
216799,
},
["Roubando Ovo"] = {
216800,
216809,
216811,
},
["O Enigma da Terra Concluído"] = {
216801,
216840,
},
["Salto Maléfico"] = {
216808,
},
["Projeção Espiritual"] = {
216816,
},
["Ashildir Capturada"] = {
216818,
},
["Evocar Constructo"] = {
216835,
252240,
313731,
365779,
},
["Conversation - H - Saurfang Flight"] = {
216838,
},
["Enigmas Concluídos"] = {
216839,
},
["Enigma da Flor Concluído"] = {
216841,
216842,
},
["Chutar Porta"] = {
216844,
217035,
},
["Enigma da Pureza Concluído"] = {
216845,
216846,
},
["Clava Sísmica"] = {
216847,
},
["Vileza da Pedra da Alma dos Filhos da Noite"] = {
216848,
},
["Dever Sagrado"] = {
216853,
},
["Devorar Barata"] = {
216854,
},
["Protegido pela Luz"] = {
216855,
},
["Aura: Remoção do Guardião Vargoth"] = {
216858,
},
["Perplexidade Fúngica"] = {
216859,
},
["Julgamentos do Puro"] = {
216860,
217848,
355858,
},
["Credit - Ritual Stone Destroyed"] = {
216863,
},
["Absorver Aethril"] = {
216865,
},
["Agarrar Papa-mosca"] = {
216874,
},
["Avatar da Sombra"] = {
216885,
216887,
216888,
},
["Conversation - A - Danath Flight"] = {
216892,
},
["Poder da Luz"] = {
216894,
},
["Dissolver Caos"] = {
216900,
252489,
297330,
404172,
1221942,
1227907,
1236915,
1237943,
},
["Dano Temporizado"] = {
216902,
},
["Amor Mrlglr"] = {
216905,
},
["Força Devoradora de Mundos"] = {
217039,
},
["Onda de Medo"] = {
216911,
249246,
},
["7.0 Artifacts - Monk - Wyrmtounge - Carrying Grain"] = {
216921,
},
["Largar Grãos"] = {
216922,
},
["Seguidora: Julia Celeste"] = {
216923,
},
["Seguidora: Delas Presaluna"] = {
216924,
},
["Seguidor: Arator, o Redentor"] = {
216925,
},
["Seguidor: Lothráxion"] = {
216926,
},
["The Invasion of Niskara: Fly"] = {
216927,
},
["Comandar Fenecido - Modo Desordem"] = {
216937,
},
["Comandar Fenecido - Modo Seguir"] = {
216938,
},
["Sigam-me!"] = {
216942,
},
["Desordem!"] = {
216943,
216958,
317773,
317789,
319564,
},
["Nightborne Civilian Trust [DNT]"] = {
216949,
},
["Fantasia de Liteira"] = {
216951,
228113,
},
["Kill Credit: Requesting Reinforcements"] = {
216954,
},
["Kill Credit: Farstriders"] = {
216955,
},
["Kill Credit: Rexxar"] = {
216956,
},
["Portador Frente Direita"] = {
216959,
},
["Filhote Canisvil"] = {
216962,
224201,
},
["Ressonância Elemental"] = {
216964,
216970,
1258895,
},
["Barra de Energia Roxa"] = {
216966,
},
["Aura Guardiã de Transição Silgryn"] = {
216971,
},
["Credit - God-King Scene"] = {
216973,
},
["Conversation: Vereesa Help"] = {
216975,
},
["Conversation - Havi's Task"] = {
216979,
},
["Evocar Liteira"] = {
216980,
},
["Dancing Fox Aura"] = {
216982,
},
["Dissolver Olho do Caos"] = {
216984,
},
["The Invasion of Niskara: Fade to Black"] = {
216986,
},
["Absorver Energia Instável"] = {
216998,
381574,
},
["Asfixia Bestial"] = {
217002,
217007,
},
["Nevoeiro Letárgico"] = {
217003,
217018,
249235,
249239,
356984,
},
["Temporizador de Ressurreição"] = {
217004,
1250031,
},
["Vítima"] = {
217005,
},
["Teleporte para Covil de Kyrtos"] = {
217015,
},
["Sentidos Amplificados"] = {
217016,
},
["Sentidos Entorpecidos"] = {
217021,
},
["Galhada Pontiaguda"] = {
217023,
},
["Evoca Lacaios da Turba Furiosa"] = {
217028,
},
["Sumir Espectro"] = {
217038,
},
["Ilusão Sombria"] = {
217044,
249242,
},
["Cosmetic - Kathra Explosion"] = {
217047,
},
["Pisar na Manafruta"] = {
217056,
217057,
217062,
},
["Golpe do Julgamento"] = {
217058,
},
["Intro Skybox"] = {
217061,
},
["Ativando Pedra da Alma dos Filhos da Noite"] = {
217063,
},
["Mordida Pesarosa"] = {
217066,
},
["AI Cast - Empowered Runestone"] = {
217072,
},
["Coletar Barata"] = {
217074,
},
["Pedra Rúnica Energizada"] = {
217077,
},
["Abates Gloriosos"] = {
217078,
},
["Canal Invisível"] = {
217084,
382195,
},
["Proteção Letárgica"] = {
217086,
},
["Apunhalada Perfurante"] = {
217091,
},
["Conheça sua presa"] = {
217094,
},
["Raiva Faminta"] = {
217095,
},
["Brilhoso"] = {
217096,
227149,
},
["The Invasion of Niskara: Step 01 - Summon Artillery Vehicle"] = {
217100,
},
["Vigor Vil"] = {
217101,
},
["Artilharia do Martelo Vil"] = {
217102,
},
["Carregando Craca"] = {
217103,
},
["The Invasion of Niskara: Step 01 - Channel at Artillery Vehicle Facing Target"] = {
217105,
},
["Nevoeiro Arrepiante"] = {
217125,
},
["Cosmetic - Daze (Head Swirl, Looping)"] = {
217120,
},
["Espinhos do Pesadelo"] = {
217124,
},
["Transformar Cruzado"] = {
217133,
},
["Aquecer Para Guerreiro de Fúria Cenário de Aquisição"] = {
217143,
},
["Começar Jogo"] = {
217144,
271446,
271585,
272999,
273000,
273001,
273002,
273003,
276200,
},
["The Invasion of Niskara: Step 01 - Legion Devastator - Fel Cannon Cast"] = {
217147,
},
["Surfe Lunar"] = {
217155,
},
["Estocada Serrilhada"] = {
217385,
},
["The Invasion of Niskara: Step 01 - Legion Devastator - Fel Cannon Effect"] = {
217154,
},
["Ritual"] = {
217156,
235089,
235095,
235099,
235100,
258386,
258388,
278135,
293036,
293041,
308920,
312166,
319449,
320133,
329890,
338139,
1242450,
1257630,
1257652,
},
["Ferida Feia"] = {
217157,
311122,
313674,
},
["Armas Serrilhadas"] = {
217158,
},
["Barragem de Arpão"] = {
217160,
246286,
276198,
276252,
},
["Repreensão Arcana"] = {
217161,
},
["Limpar Jogo"] = {
217162,
},
["Corrupção de Folha-de-sonho"] = {
217164,
},
["Conheça sua presa - Mecânico"] = {
217168,
},
["Caçador Mecânico"] = {
217170,
},
["Agarrar Fenecido"] = {
217179,
220642,
220646,
220648,
},
["Ularogg Cosmetic"] = {
217181,
},
["Torrente de Vento"] = {
217197,
},
["Produzindo Vinho Arcano Não Fortificado"] = {
217189,
223149,
},
["Vintner Iltheux Fruit Stomp Start Conversation"] = {
217192,
},
["Parede de Paulada"] = {
217193,
217195,
},
["Provando..."] = {
217194,
},
["Nectar Credit"] = {
217199,
},
["Draught Credit"] = {
217201,
},
["Uvas Pisadas"] = {
217202,
},
["Adicionar Pomonegro"] = {
217203,
},
["Adicionar Água Purificada"] = {
217204,
},
["Adicionar Lírio Noturno"] = {
217205,
},
["Adiciona Água Pura"] = {
217213,
},
["Add Pure Water - First"] = {
217214,
},
["Intensamente Doce"] = {
217215,
},
["Adicionar Grãos"] = {
217216,
},
["Add Grain - First"] = {
217217,
},
["Adicionar Cerfedida"] = {
217219,
},
["Add Smelly Brew - First"] = {
217220,
},
["Energizar Lanterna"] = {
217223,
217231,
217275,
},
["Adicionar Bananas"] = {
217224,
},
["Add Bananas - First"] = {
217225,
},
["Azedo!"] = {
217232,
},
["Intro Jump"] = {
217233,
217234,
},
["Conversation - Helya"] = {
217241,
},
["Monkey King - General Trigger 49"] = {
217244,
},
["Pure Water Credit"] = {
217248,
},
["Água Pura Adicionada"] = {
217251,
},
["Fracasso - Texto de Fracasso de Tempo Esgotado"] = {
217252,
},
["Vapor de Águas Puras"] = {
217256,
},
["Teleporte - Arcada Pedranegra"] = {
217259,
},
["Folhacardo - Levanta Folha-de-sonho"] = {
217268,
},
["Entrar na Costa Partida - Aliança"] = {
217273,
},
["Fracasso - Rei Macaco Diz Texto Aleatório de Fracasso"] = {
217274,
},
["Grão"] = {
217278,
},
["Grain Credit"] = {
217280,
},
["Produzindo Vinho Arcano Falhou"] = {
217281,
},
["Grãos Adicionados"] = {
217282,
},
["Gorjala Ataca Construção"] = {
217284,
},
["Cerfedida"] = {
217286,
},
["Smelly Brew Credit"] = {
217287,
},
["Vapor de Cerfedida"] = {
217288,
},
["Thassarian"] = {
217289,
},
["Cerfedida Adicionada"] = {
217290,
},
["Reputação com Margoss"] = {
217291,
219392,
},
["Remove Pilha de Uvas Pisadas"] = {
217292,
223159,
},
["Banana"] = {
217294,
},
["Banana Credit"] = {
217295,
},
["Banana Adicionada"] = {
217296,
},
["O Desafio do Rei Macaco - Principal"] = {
217297,
},
["Evento - Mordida de Guarm"] = {
217298,
},
["Evoca Mestre Rei Macaco"] = {
217302,
},
["Mordida de Guarm"] = {
217303,
},
["Evoca Rei Macaco"] = {
217304,
},
["Seguidor: Meryl Tempestavil"] = {
217305,
},
["Conheça sua presa - Fera"] = {
217306,
},
["Caçador de Feras"] = {
217307,
},
["Conheça sua presa - Demônio"] = {
217308,
},
["Evocar Margaux"] = {
217309,
},
["Seguidor: Arquimago Vargoth"] = {
217310,
},
["Conheça sua presa - Dragão"] = {
217312,
},
["Caçador de Dragões"] = {
217313,
},
["Conheça sua presa - Elemental"] = {
217314,
},
["Caçador de Elementais"] = {
217315,
},
["Conheça sua presa - Gigante"] = {
217316,
},
["Caçador de Gigantes"] = {
217317,
},
["Conheça sua presa - Morto-vivo"] = {
217318,
},
["Caçador de Mortos-vivos"] = {
217319,
},
["Conheça sua presa - Humanoide"] = {
217320,
},
["Medidor Poder da Cerveja"] = {
217321,
},
["Caçador de Humanoides"] = {
217322,
},
["Trigger Remove Stack of Stomp Grapes"] = {
217323,
},
["Trigger Remove Shadefruit"] = {
217327,
},
["Trigger Remove Purified Water"] = {
217328,
},
["Trigger Remove Night Lily"] = {
217329,
},
["Cerveja Concluída"] = {
217331,
},
["Brew Complete Aura"] = {
217332,
},
["Abandon Q:42868"] = {
217333,
},
["Encher Medidor Poder da Cerveja"] = {
217334,
},
["Diminuir Medidor Poder da Cerveja"] = {
217336,
217346,
},
["Reiniciar Medidor Poder da Cerveja"] = {
217337,
},
["Falha em Forçar Lançamento"] = {
217339,
},
["Teia Torpe"] = {
434828,
439205,
},
["Evocar Mascote Apata para Voar para Alta Montanha"] = {
217343,
},
["Teleporte - Local Inicial do Atacante"] = {
217350,
},
["Teleporte - Local Inicial do Defensor"] = {
217351,
},
["Defeito Arcano"] = {
217354,
},
["General Trigger 50"] = {
217356,
},
["Ashildir Range Trigger"] = {
217358,
},
["Aging Chamber Kill Credit"] = {
217359,
},
["Teleporter Switch Open Visual"] = {
217366,
},
["Ping Margaux 1"] = {
217367,
},
["Pesadelo Sobrepujante"] = {
217368,
},
["Ping Margaux 2"] = {
217370,
},
["Orchard Kill Credit"] = {
217371,
},
["Ping Margaux 3"] = {
217372,
},
["Distribution Kill Credit"] = {
217374,
},
["Overwhelming Nightmare Visual"] = {
217375,
},
["Condenar à Morte"] = {
217376,
217377,
},
["Última Mensagem"] = {
217378,
217379,
217528,
217566,
217567,
217569,
217570,
},
["Mísseis Espectrais"] = {
217386,
233447,
},
["Sentenciado à Morte"] = {
217389,
},
["The Invasion of Niskara: Step 01 - Legion Devastator - Fel Cannon PC Effect"] = {
217393,
},
["Conversation: Muradin"] = {
217395,
217396,
217397,
217399,
217403,
217404,
217415,
217531,
217533,
217536,
217539,
217544,
217550,
217557,
217558,
217560,
217561,
217568,
217571,
217573,
217574,
},
["Segurar Peixe"] = {
217400,
267970,
375027,
},
["Lançar Peixe"] = {
217402,
240780,
240781,
240793,
269927,
1292439,
1292440,
1292470,
1292791,
1292792,
1295817,
1295819,
1295821,
},
["Conversation: Falstad"] = {
217411,
217564,
217565,
},
["Giro Arcano"] = {
225091,
225094,
225095,
},
["Tormenta Vil"] = {
217421,
217424,
217729,
217730,
},
["Aceleração da Câmara de Amadurecimento"] = {
217437,
217438,
},
["Evocar Pipa do Tak-Tak (Taxi Blecaute)"] = {
217441,
},
["Voar para Pandária"] = {
217442,
217444,
},
["Aplicar Descansando - Jogador em Ambiente Interno"] = {
217443,
},
["Test - Current Object Target"] = {
217445,
},
["Fase Elya"] = {
217472,
217619,
},
["Olhar de Collidus, o Observador Dimensional"] = {
226902,
},
["Uivo de Hati"] = {
217475,
217477,
217503,
},
["Throw Shadefruit Visual"] = {
217476,
},
["Subjugação Vil"] = {
217480,
},
["Throw Purified Water Visual"] = {
217482,
},
["Throw Silver Jasmine Visual"] = {
217485,
},
["Evocar Místico Rochavil"] = {
217486,
217487,
},
["Evocar Domador de Feras Rochavil"] = {
217488,
},
["Tormenta Volátil"] = {
217491,
217556,
217562,
217575,
},
["Harmonizar raio: Azul"] = {
217492,
},
["Armadura Ardente"] = {
334417,
},
["Fragmento da Prisão do Traidor"] = {
217500,
},
["Luz de Tich"] = {
217507,
},
["Fixação"] = {
217508,
337617,
340797,
340827,
343496,
357161,
425020,
428993,
440189,
445553,
445554,
446268,
446271,
465365,
},
["The Invasion of Niskara: Step 01 - Summon Fel Bat Rescue Vehicle"] = {
217513,
},
["Pilares do Portal Negro"] = {
217551,
337096,
},
["The Invasion of Niskara: Step 01 - Felbat Rescue Exit Seat Spell"] = {
217520,
},
["Suramar Demon Reaction Ping - Demon"] = {
217538,
},
["Draco de Pedra Liberto"] = {
217547,
},
["Positioner Child Test"] = {
217552,
},
["Estouro Caótico"] = {
223428,
},
["Raiva Ancestral: Fogo"] = {
217563,
},
["Bloodtotem Ancestor Cosmetic"] = {
217572,
},
["A Última Mensagem: Abandonar Missão"] = {
217576,
},
["Ataque Torturado"] = {
217620,
217629,
},
["Lâmina Salobra"] = {
217582,
217584,
217587,
217588,
},
["Tormento Arcano"] = {
395651,
1278280,
1278777,
1278781,
1278787,
1278904,
1278905,
1278931,
1278972,
1279016,
},
["Criar Carregamento - Tropa - Bruxo - Acólito - Evocadores da Colheita Negra"] = {
217592,
},
["Build Troop - Warlock A - Black Harvest Invokers"] = {
217594,
},
["Enigmas Concluídos - Manter"] = {
217606,
},
["Brewmaster - General Trigger 50"] = {
217608,
},
["Teleporte Para Espreitador da Aliança"] = {
217614,
228799,
},
["Nascente da Noite - Míssil"] = {
217616,
},
["Viajar para Templo da Serpente de Jade"] = {
217618,
},
["Credit - Shield Examined"] = {
217623,
},
["Transformar Elya"] = {
217632,
},
["Faixa Invernal de Ovídio"] = {
217647,
},
["Nightwell Font - Kill Credit"] = {
217636,
},
["Tomo das Ilusões: Azeroth"] = {
217637,
},
["Coletando Energia"] = {
217640,
218813,
},
["Tomo das Ilusões: Terralém"] = {
217641,
},
["Tomo das Ilusões: Nortúndria"] = {
217644,
},
["Tomo das Ilusões: Cataclismo"] = {
217645,
},
["Ressuscitando Terra"] = {
217648,
},
["Tomo das Ilusões: Lordes Elementais"] = {
217649,
},
["Tomo das Ilusões: Pandária"] = {
217650,
},
["Cristais do Meridiano Pequenos"] = {
217652,
},
["Scenario - Summon Summerpetal 1a"] = {
217659,
},
["Elya Books A"] = {
217664,
},
["Elya Books B"] = {
217665,
},
["Scenario - Summon Summerpetal 2"] = {
217666,
},
["Scenario - Summon Monkey King 1a"] = {
217667,
},
["Scenario - Summon Monkey King 2"] = {
217669,
},
["Infuse Arcwine Kill Credit"] = {
217672,
},
["Ping Daglop - Questgiver"] = {
217678,
},
["Fortalecendo"] = {
217679,
222208,
},
["The Invasion of Niskara: Step 02 - Demon Hunters Jump"] = {
217680,
},
["Evocadores da Colheita Negra"] = {
217682,
217683,
217684,
224291,
224292,
224293,
},
["Impacto de Arremessar Salsicha"] = {
217686,
},
["Credit - Shield Examined (Delay)"] = {
217696,
},
["Evocar Espião Filho da Noite"] = {
217698,
},
["Guardião Opalescente"] = {
217700,
},
["Efeito Encontro"] = {
217706,
},
["Iniciar Inferno de Balas"] = {
217709,
217711,
217712,
217713,
217714,
},
["Tomb of Sargeras VFX"] = {
217717,
},
["Evocar Espreitador de Escudo"] = {
217718,
},
["Terminar Inferno de Balas"] = {
217720,
},
["_JKL - Transform Test 2"] = {
217722,
},
["Bombardeio Orbital"] = {
217734,
217736,
222182,
},
["Manto de Chamas Vis"] = {
217741,
},
["Investida do Javali"] = {
217738,
},
["Rasgo Arcano"] = {
217823,
290014,
},
["Carregando Ovos"] = {
217743,
},
["Partir"] = {
217751,
221360,
},
["Evocar Sargento Filho da Noite"] = {
217753,
},
["Motor Vil"] = {
217754,
225713,
226226,
235783,
240062,
241764,
241769,
},
["Evocar Tenente Piet"] = {
217755,
},
["Cabeça Falante de Elvira"] = {
217757,
},
["Cabeça Falante de Oculeth"] = {
217758,
},
["Vineyard Teleport and Kill Credit"] = {
217759,
},
["Play Hub Scene: Chapter 1"] = {
217760,
},
["Compartilhar Vinho Arcano"] = {
217761,
},
["Fórmula: Tomo das Ilusões: Lordes Elementais"] = {
217762,
},
["Fulminar Insetos"] = {
217763,
225024,
},
["Pinga Selvagem de Lorcan"] = {
217764,
},
["The Invasion of Niskara: Step 02 - Altruis/Kayn Give the Order Private Conversation"] = {
217767,
},
["Bribe Arluin Credit/Mana Spend"] = {
217772,
},
["Centro de Comando da Legião: Pluma de Motor"] = {
217773,
},
["Devorar Mente"] = {
217777,
217778,
},
["Atualização de Fase"] = {
217781,
332832,
},
["Cosmetic - Cower (Upper Body) Anim Kit"] = {
217783,
},
["Bomba de Fogovil"] = {
217785,
},
["Evocar Boros"] = {
217789,
},
["Salto no Morcevil"] = {
217798,
},
["Evocar Julia Celeste"] = {
217799,
224350,
},
["Morcevil Niskarano Sem Cavaleiro Periódico"] = {
217811,
},
["O Destino de Hodir"] = {
217812,
},
["Fu Zan"] = {
217813,
},
["Salto Potencializado"] = {
217815,
218028,
1285695,
},
["Wave Event Start Ready"] = {
217816,
},
["Wave Event Conversation"] = {
217817,
},
["Voo para a Ilha Errante"] = {
217818,
217819,
217820,
},
["Efeitos de Aparecimento"] = {
217822,
},
["Ryan's Test Spell"] = {
217827,
},
["Pickup Trigger Convo"] = {
217829,
},
["Raiva Ancestral: Gelo"] = {
217831,
},
["The Trial at the Temple - Abandon"] = {
217833,
217862,
217863,
217864,
},
["Raiva Ancestral: Arcano"] = {
217834,
},
["Criar Frasco de Energia da Nascente da Noite"] = {
217843,
},
["Pickup Arcwine Credit"] = {
217845,
},
["Kill Credit: Survival Failed"] = {
217847,
},
["Matilha Espiritual"] = {
217850,
226888,
},
["Ativar Cela 3-5x1"] = {
217865,
},
["Abrir Porta da Cela"] = {
217881,
},
["Segurar Remos"] = {
217882,
217910,
},
["Aura Supressora de Poder Lendária"] = {
217883,
},
["Aeosera Escondida"] = {
217885,
},
["Limpar Aura de Aeosera"] = {
217886,
},
["Quintessência Irrestrita"] = {
218277,
222542,
},
["Energias Brutas"] = {
305361,
},
["Evocar Clarividente Nobambo"] = {
217895,
},
["Ritual de Nobambo"] = {
217896,
},
["Construindo..."] = {
217898,
},
["Começar a Remar"] = {
217904,
},
["Parar de Remar"] = {
217906,
},
["Taxi de Saída"] = {
217915,
},
["Ping Rowboat"] = {
217918,
},
["Cometa Gélido"] = {
217920,
},
["Pisada Infernal"] = {
217931,
248506,
},
["Indicador Fora de alcance"] = {
217932,
228413,
},
["Update Quest Extra data"] = {
217935,
},
["Descartar Barris"] = {
217944,
},
["Descartar Barril da Esquerda"] = {
217945,
},
["Meteor Slash Visual Effect"] = {
217950,
},
["Meteor Slash Visual"] = {
217951,
},
["Prole de Pesadelo"] = {
217953,
218629,
218630,
218632,
},
["Destruir Garrafa"] = {
217960,
},
["Chamar o Martelo Vil"] = {
217961,
219975,
},
["Kill Credit: New Blood"] = {
217962,
},
["The Invasion of Niskara: Fel Hammer Beam - Channel"] = {
217963,
},
["Ovo Fossilizado"] = {
217964,
},
["The Invasion of Niskara: Step 05 - Call in the Fel Hammer - Part 2"] = {
217965,
},
["Feitiço de Criar Sentinela"] = {
217971,
},
["Casulo de Espuma do Mar"] = {
217976,
},
["Ajoelha-esconde"] = {
217977,
},
["Spire Visual Bunny State"] = {
217980,
235533,
},
["Convocar Defensores"] = {
217984,
},
["Infecção Atormentadora"] = {
217990,
},
["The Invasion of Niskara: Step 06 - Kil'jaeden Base FX & Damaging Area Trigger"] = {
217988,
},
["Wardens: Intro Conversation"] = {
217999,
},
["Recuperar Baú 01"] = {
218002,
},
["Boneco de Interação de Velen"] = {
218007,
},
["Descartar Barril da Direita"] = {
218008,
},
["Wardens: Outro Conversation"] = {
218010,
},
["Ressonância Cristalina"] = {
218020,
218021,
},
["Lâminas Renomadas"] = {
218022,
},
["Honra do Herói"] = {
218023,
218029,
218036,
218084,
218086,
328583,
328584,
},
["The Invasion of Niskara: Fel Hammer Beam - Effect"] = {
218052,
},
["Aranita Venenosa Evocou Cria de Aranha"] = {
218073,
},
["Batida Gigante"] = {
218077,
},
["Aparecimento da Âncora de Cadáver de Ambiente"] = {
218079,
},
["Cosmetic ettin throw"] = {
218080,
},
["Lamiluna"] = {
218081,
218085,
},
["Coletar Baú"] = {
218088,
},
["Pesadelo Puro"] = {
218108,
},
["Golpe do Vigia"] = {
218109,
254325,
},
["Cortar Carne em Cubinhos"] = {
218111,
218167,
},
["Detectar Feitor Invis"] = {
218116,
},
["Missão Invis"] = {
218119,
},
["Caravan Escort Death Aura"] = {
218120,
},
["Deepholm Fly In Intro Scene"] = {
218125,
},
["Recuperar Baú 02"] = {
218129,
},
["Vigor Arcano"] = {
218136,
},
["Recuperar Baú 03"] = {
218139,
},
["Conversation - Gryphon Argument"] = {
218147,
},
["Colapso Solar"] = {
218152,
223734,
},
["Peregrinação"] = {
218156,
},
["Pose de Outro Mundo"] = {
218158,
},
["Saco de Farinha"] = {
218171,
},
["Spawn - Replace 2H with 2HL"] = {
218176,
},
["Julgamento Maior"] = {
218178,
},
["Mais Treinamento"] = {
218182,
218185,
218186,
},
["Destruir Portal"] = {
218184,
220176,
227788,
245882,
247315,
},
["Armadilha de Urso Velha"] = {
218188,
},
["O Desmoronamento: Teleportar de Volta para a Entrada"] = {
218193,
},
["Elmo Berserk de Ondry'el"] = {
218196,
},
["Aranha Demoníaca"] = {
218202,
},
["Barragem de Gelo"] = {
264969,
264987,
264989,
264991,
264992,
264999,
289199,
289208,
449873,
1280104,
1280115,
1280117,
1310307,
},
["Evocar Finna Bjornsdottir"] = {
218210,
},
["Finna Bjornsdottir está próxima"] = {
218211,
},
["Evocar Guarda da Esquerda"] = {
218212,
},
["Evocar Guarda da Direita"] = {
218213,
},
["Evocar Ragnvald Filho de Draco"] = {
218214,
},
["Evocar Guardas"] = {
218215,
},
["Ragnvald Filho de Draco está próximo"] = {
218216,
},
["Liberar Energia"] = {
439491,
439492,
439493,
439494,
},
["Aura: Ações da Guardiã Finna"] = {
218221,
},
["Aura: Ações do Guardião Ragnvald"] = {
218223,
},
["Drenar Energia"] = {
218224,
240497,
250497,
252042,
},
["Evocar Bicovento"] = {
218227,
223171,
},
["Efeito de Corda de Gancho de Escalada"] = {
218242,
219382,
219388,
286604,
286620,
414440,
},
["The Invasion of Niskara: Step 07 - Scenario End Client-Side Scene"] = {
218243,
},
["The Invasion of Niskara: Step 05 - Everyone Step Back"] = {
218244,
},
["Torrente Ártica"] = {
218245,
},
["Drgl Grgl Flrgl Drgl"] = {
218250,
218251,
},
["Máscara da Fúria do Arcanista"] = {
218257,
},
["Batida Meteórica"] = {
218258,
},
["Lentes do Mago-vidente Dellian"] = {
218260,
},
["Conversation - Portal Destroyed"] = {
218265,
},
["The Invasion of Niskara: Felsoul Jailer Soul Prison - Missile"] = {
218266,
},
["Conversation - Last Portal Destroyed"] = {
218267,
},
["Disco do Arauto Estelar"] = {
218269,
},
["Conversation - Skovald Defeated"] = {
218272,
},
["Evocar Arauto Estelar Fenecido"] = {
218276,
},
["Boost 2.0 [Druid|Feral] - Advanced Combat A - Watcher"] = {
218282,
},
["Boost 2.0 [Druid|Feral] - Advanced Combat B - Watcher"] = {
218283,
},
["Conversation - Havi Transform"] = {
218288,
},
["Salvaguardar Cidadão Aterrorizado"] = {
218296,
},
["Rota de Voo"] = {
218299,
218950,
351457,
},
["Create Shipment - Troop - Shaman - B - Greater Elementals"] = {
218300,
},
["Build Troop - Shaman - Greater Elementals"] = {
218301,
},
["Create Shipment - Troop - Shaman - Geomancers"] = {
218302,
},
["Build Troop - Shaman A - Geomancers"] = {
218303,
},
["Grilhão Parasita"] = {
218357,
219259,
219278,
},
["Elemental Menor"] = {
218306,
218307,
218308,
},
["Lâminas Ofuscantes"] = {
218309,
},
["Elemental Maior"] = {
218313,
218314,
218315,
},
["Conversation Complete"] = {
218316,
218318,
228511,
},
["Canalizar Runa Vil"] = {
218319,
},
["Ping Celestos"] = {
218320,
},
["The Invasion of Niskara: Step 07 - Teleport to the Fel Hammer"] = {
218323,
},
["Pega Fogo"] = {
218325,
},
["Anúncio para Capeta"] = {
218328,
},
["Kill Credit: Shadow Council Information"] = {
218330,
},
["Arauto da Terra"] = {
218331,
218332,
218334,
},
["Ascendente"] = {
218339,
218340,
218341,
468245,
468248,
},
["Fixar Parasita"] = {
218342,
},
["Mensagens de Morcevil"] = {
218347,
},
["Preso por Vileza"] = {
218354,
248659,
252624,
},
["Véu da Noite"] = {
218351,
},
["Canalização Trança Verde 2"] = {
218355,
},
["Pancada da Legião"] = {
218359,
},
["Fragmento de Argus"] = {
218361,
218509,
248653,
248655,
},
["The Invasion of Niskara: Step 07 - Malevolence Reply for Teleport TH Private Conversation"] = {
218365,
},
["The Invasion of Niskara: Step 07 - Altruis/Kayn Call for Teleport Private Conversation"] = {
218366,
},
["Maldição da Árvore Retorcida"] = {
218367,
},
["Rafting Visual, Fishing Barrel, Shadowy"] = {
218370,
},
["Pesca em Jangada de Alynrus"] = {
218371,
},
["The Invasion of Niskara: Step 07 - Illidari Teleport Out Visual"] = {
218372,
},
["Artifact Upgrade Transition Test - 1 - Windwalker"] = {
218373,
},
["Artifact Upgrade Transition Test - 2 - Brewmaster"] = {
218374,
},
["Artifact Upgrade Transition Test - 3 - Frost DK"] = {
218376,
},
["Val'sharah - Fall of the Awakened Scene - Wrap Up Event"] = {
218378,
},
["Presente de Luraura"] = {
218379,
},
["Salão de Classe de Xamã para Silithus"] = {
218380,
},
["Silithus para Salão de Classe de Xamã"] = {
218381,
},
["Rauren Cosmetic Singing"] = {
218383,
},
["Frenesi de Mordida"] = {
218385,
218401,
},
["Chamado da Luz"] = {
218391,
218392,
},
["Porta do Quartel"] = {
218393,
},
["Viaje para o Geodomo com Mylra"] = {
218394,
},
["Force Player to Cast Deepholm Fly In Intro Scene"] = {
218395,
},
["Portal: Castelo Violeta"] = {
218398,
},
["Disparo Decepador"] = {
218399,
218417,
},
["Força o Jogador a Cancelar Desvanecer Sombrio"] = {
218400,
},
["Boost 2.0 [Monk|Wind] - Advanced Combat A - Watcher"] = {
218402,
},
["Boost 2.0 [Monk|Wind] - Advanced Combat B - Watcher"] = {
218403,
},
["Pânico nas Ruas"] = {
218405,
},
["Recipiente Vazio"] = {
218411,
},
["Canalizar Essência"] = {
218414,
},
["Treco Prismático"] = {
218418,
},
["Conversation: Khadgar Speech"] = {
218421,
},
["Cadáver Marcado pela Vileza"] = {
218423,
229744,
229745,
},
["Caos Controlado"] = {
218447,
1276816,
},
["Ysera Pós-corrupção"] = {
218440,
},
["Vórtice Protetor"] = {
218441,
},
["Flight Intro Complete - Cue Thrall"] = {
218443,
},
["Parada da Liteira"] = {
218445,
},
["Impulso de Salto da Liteira"] = {
218446,
},
["Contido"] = {
218452,
294354,
378278,
395466,
395482,
399763,
1297785,
},
["Recuperar Baú 04"] = {
218455,
},
["Recuperar Baú 05"] = {
218458,
},
["Recuperar Baú 06"] = {
218460,
},
["Recuperar Baú 07"] = {
218462,
},
["Recuperar Baú 08"] = {
218465,
},
["Recuperar Baú 09"] = {
218468,
},
["Recuperar Baú 10"] = {
218471,
},
["Recuperar Baú 11"] = {
218473,
},
["Recuperar Baú 12"] = {
218475,
},
["Recuperar Baú 13"] = {
218478,
},
["Recuperar Baú 14"] = {
218480,
},
["Recuperar Baú 15"] = {
218482,
},
["Recuperar Baú 16"] = {
218485,
},
["Recuperar Baú 17"] = {
218487,
},
["Recuperar Baú 18"] = {
218489,
},
["Portal: Alta Montanha"] = {
218490,
},
["Pronto para interagir"] = {
218491,
},
["Desaparecer Quartel"] = {
218493,
},
["Teleporte Masmorra LFG Jeremy"] = {
218495,
},
["Destruir Quartel"] = {
218496,
227775,
},
["Borrelho Capturado"] = {
218497,
},
["Capaz de Saltar: Teleportar para Centro de Comando no Castelo Almavil"] = {
218499,
},
["Golpes Recursivos"] = {
218502,
218503,
218508,
225736,
225739,
},
["Reiniciar jogo"] = {
218511,
},
["Salto Predatório"] = {
218514,
218515,
},
["Imagem da Legião"] = {
218517,
},
["Matar Balista Improvisada"] = {
218518,
},
["Golpe de Bigorna"] = {
218524,
408533,
410264,
},
["Geomante"] = {
218525,
218526,
218527,
},
["Out of Bounds Trigger"] = {
218530,
},
["Chamar ajuda"] = {
218535,
249306,
},
["Dark Storm Cosmetic"] = {
218536,
221588,
221600,
},
["Out of Bounds Teleport Cosmetic"] = {
218544,
},
["Disfarce de Jergosh"] = {
218545,
},
["Cavaleiro da Morte - Mograine"] = {
218547,
218550,
},
["Cavaleiro da Morte - Ordenar Formação"] = {
218548,
},
["Águas Esmagadoras"] = {
218556,
268029,
287521,
287524,
440296,
},
["Pele de Alma"] = {
218565,
218567,
},
["Pele Vil"] = {
218566,
},
["Resistência Final de Kanthor"] = {
218578,
},
["Atordoamento da Bolha"] = {
218579,
218582,
},
["Aeosera Rescue Conversation"] = {
218590,
},
["Bat - General Trigger 5 to Passengers"] = {
218591,
},
["Remover Maldição Árvore Retorcida"] = {
218593,
},
["Corrente Pesada"] = {
218597,
},
["Visão de Morcego"] = {
218598,
},
["Bat - General Trigger 10 to Boss"] = {
218600,
},
["Feixe do Coletor de Mana"] = {
218601,
},
["Fúria dos Mantursinos"] = {
218602,
218803,
311736,
},
["Névoa da Fissura de Aln"] = {
218606,
},
["Garras do Tigre"] = {
218607,
},
["Teleporte Nadador"] = {
218611,
225595,
},
["Alimento para o Demônio"] = {
218612,
},
["Torre Destruída 1"] = {
218618,
224901,
224902,
},
["Torre Destruída 2"] = {
218619,
224903,
224904,
},
["Esmagamento Vil"] = {
241189,
},
["Evocar Pipa do Tak-Tak"] = {
218623,
},
["Stage 2 Scene"] = {
218626,
},
["[DND]"] = {
218628,
},
["Rakeesh comanda lacaios"] = {
218634,
},
["Visão Distante Estágio 2"] = {
218636,
224983,
},
["Chamas Destrutivas"] = {
218651,
248767,
},
["Arqueira"] = {
218643,
218644,
218645,
},
["Atiradores Peritos"] = {
218646,
218647,
218648,
},
["Criar Carregamento - Tropa - Caçador - Atiradores Peritos"] = {
218653,
},
["Construir Tropa - Atiradores Peritos Caçadores"] = {
218655,
},
["Carne Calcinada"] = {
264002,
336639,
336640,
},
["Last, But Not Least: Quest Accept Private Conversation"] = {
218658,
},
["Criar Carregamento - Tropa - Caçador - Patrulheiros"] = {
218661,
},
["Construir Tropa - Patrulheiros Caçadores"] = {
218662,
},
["Rastreadores"] = {
218663,
218664,
218665,
},
["Patrulheiros"] = {
218666,
218667,
218668,
},
["Campeã: Garona Meiorken"] = {
218670,
},
["Ondas de Lava"] = {
218674,
248761,
},
["Campeã: Allari, a Devoralmas"] = {
218681,
},
["Campeão: Jace Tecetrevas"] = {
218682,
},
["Erupção Cavil"] = {
218683,
},
["Elemental da Água"] = {
218689,
218690,
218691,
},
["Golem Arcano"] = {
218692,
218693,
218694,
},
["Criar Carregamento - Tropa - Mago - Golem Arcano"] = {
218695,
},
["Construir Tropa - Mago - Golem Arcano"] = {
218696,
},
["Aprendiz"] = {
218699,
218700,
218701,
331070,
331071,
331073,
331074,
331075,
331076,
331077,
331078,
331079,
331080,
331081,
331082,
331086,
331087,
331088,
331089,
331090,
331091,
331092,
331093,
331094,
331095,
331096,
331097,
},
["Conjurador"] = {
218702,
218703,
218704,
},
["Criar Carregamento - Tropa - Mago - Conjurador"] = {
218705,
},
["Construir Tropa - Mago - Conjurador"] = {
218706,
},
["Evocar Montaria Aeosera"] = {
218707,
},
["Mesa de Refeição"] = {
218708,
},
["Criar Carregamento - Tropa - Druida - Arvoroso"] = {
218709,
},
["Construir Tropa - Druida - Arvoroso"] = {
218710,
},
["Vida Natural"] = {
218711,
},
["Cancel Aeosera Aura"] = {
218712,
},
["Arvoroso"] = {
218716,
218717,
218718,
},
["Dríade"] = {
218719,
218720,
218721,
},
["Criar Carregamento - Tropa - Paladino - Falange do Punho de Prata"] = {
218725,
},
["Construir Tropa - Tropa - Paladino - Falange do Punho de Prata"] = {
218726,
},
["Criar Carregamento - Tropa - Paladino - Templário do Punho de Prata"] = {
218727,
},
["Construir Tropa - Paladino - Templário do Punho de Prata"] = {
218728,
},
["Escudeiro do Punho de Prata"] = {
218729,
218730,
218731,
},
["Falange do Punho de Prata"] = {
218732,
218733,
218734,
},
["Campeão do Punho de Prata"] = {
218738,
218739,
218740,
},
["Criar Carregamento - Tropa - Guerreiro - Valarjar Forjado em Tempestade"] = {
218742,
},
["Construir Tropa - Guerreiro - Valarjar Forjado em Tempestade"] = {
218743,
},
["Criar Carregamento - Tropa - Guerreiro - Dama Escudeira Valkira"] = {
218744,
},
["I Am the Slayer!: Kill Credit & Send Event to Salute"] = {
218745,
},
["Construir Tropa - Guerreiro - Dama Escudeira Valkira"] = {
218746,
},
["I Am the Slayer!: Private Conversation"] = {
218754,
},
["Saída da Câmara do Nexus"] = {
218764,
},
["Forjamento Vil"] = {
218770,
218771,
218775,
218776,
218777,
221900,
221901,
221902,
},
["Pergaminhos de Meitre"] = {
218773,
},
["Pronto para ser coletado"] = {
218779,
},
["Aspirantes Valarjares"] = {
218781,
218782,
218783,
},
["Valarjar Forjado em Tempestade"] = {
218784,
218785,
218786,
},
["Dama Escudeira"] = {
218787,
218788,
218789,
},
["Dama Escudeira Valkira"] = {
218790,
218791,
218792,
},
["Suor Sanguíneo"] = {
218799,
},
["Fiery Visual"] = {
218802,
223748,
},
["Redenção de Eluna"] = {
218805,
},
["Chamado da Noite"] = {
218820,
218821,
220249,
220250,
220251,
},
["_JKL - Pause Idle Animation"] = {
218808,
},
["Evocar Morcego Terrífero"] = {
218810,
218811,
},
["Salto da Tempestade"] = {
218814,
},
["Montaria Grande Gamo do Fronte da Tempestade"] = {
218815,
},
["Nodo de Linha do Meridiano"] = {
218817,
},
["Dragon Attack Conversation"] = {
218818,
},
["Coletar Energia Meridiana"] = {
218819,
218830,
},
["Olhar da Val'kyr"] = {
218822,
218834,
218835,
218836,
218850,
218877,
},
["Prova de Combate"] = {
218826,
},
["Energia Meridiana já coletada"] = {
218827,
},
["Ativar todos os Nodos de Linha do Meridiano"] = {
218828,
},
["Force Player to Play Dragon Attack Conversation"] = {
218833,
},
["Desativar todos os Nodos de Linha do Meridiano"] = {
218839,
},
["Boost 2.0 [DeathKnight|Unholy] - Advanced Combat A - Watcher"] = {
218840,
},
["Boost 2.0 [DeathKnight|Unholy] - Advanced Combat B - Watcher"] = {
218841,
},
["Ativar Ilusões"] = {
218843,
218848,
},
["Abrir Porta"] = {
218846,
218863,
218864,
218865,
218867,
218868,
222329,
230980,
286415,
340866,
},
["Energia cheia"] = {
218847,
},
["Needlerock Wrapup Conversation"] = {
218849,
},
["Cosmetic Arrival"] = {
218852,
},
["Boost 2.0 - Player Death Fake"] = {
218854,
},
["Investida da Tormenta"] = {
218855,
218856,
218857,
},
["Clarividência"] = {
218869,
317394,
},
["Kill Credit - Objective Complete"] = {
218870,
},
["Terminar Clarividência"] = {
218873,
},
["Chen Malte do Trovão"] = {
218874,
218876,
},
["Augurar"] = {
218879,
218942,
321374,
1223477,
1230351,
1231326,
},
["Open Door FX"] = {
218881,
},
["Trigger - Monkey King Summon"] = {
218882,
},
["Trigger - Summerpetal Summon"] = {
218883,
},
["Montaria Urso de Guerra do Fronte da Tempestade"] = {
218891,
},
["Ler Mensagem Codificada"] = {
218893,
},
["Montaria Terrestre Aventura JxJ"] = {
218901,
},
["Transformação do Barril"] = {
218902,
},
["Esforços de Guerra Concentrados"] = {
218904,
},
["Criar Carregamento - Tropa - Caçador de Demônios - Mirmidão Naga"] = {
218905,
},
["Construir Tropa - Caçador de Demônios - Mirmidão Naga"] = {
218906,
},
["Criar Carregamento - Tropa - Caçador de Demônios - Fúria Illidari"] = {
218908,
},
["Construir Tropa - Caçador de Demônios - Fúria Illidari "] = {
218909,
},
["Rola-barril"] = {
218911,
218920,
},
["Guerreiro Grislíngua"] = {
218914,
218915,
218916,
},
["Mirmidão Naga"] = {
218917,
218918,
218919,
298291,
},
["Adepto Illidari"] = {
218921,
218922,
218923,
},
["Fúria Illidari"] = {
218924,
218925,
218926,
},
["Ending Conversation"] = {
218929,
},
["Nova Entrópica Potencializada"] = {
218930,
219824,
219846,
},
["Lâminas Gêmeas do Enganador"] = {
218932,
218933,
218936,
},
["Último Feixe de Estação do Meridiano"] = {
218935,
},
["Mangual"] = {
218943,
240854,
240862,
258203,
275168,
},
["Armadilha Ilusória"] = {
218944,
218948,
},
["Inicializar Timirgos"] = {
218945,
},
["Remover Timirgos"] = {
218946,
},
["Cenário Geodomo - Aquecimento"] = {
218949,
},
["A Time to Reflect Kill Credit"] = {
218952,
},
["Feixe da Estação do Meridiano Alto"] = {
218957,
},
["Garra Tempestária"] = {
218964,
},
["Melodia de Mylune"] = {
218965,
219192,
},
["Reviver Carniçais"] = {
218968,
},
["Melodia de Mylune - Evocar Bicho"] = {
218976,
},
["Glifo da Carapaça Carmesim"] = {
218979,
},
["Pintura Frágil"] = {
218986,
},
["Sons de ataque automático de Coração de Carvalho"] = {
218987,
218993,
},
["Glifo da Carapaça Gelada"] = {
218989,
},
["Montaria Alada Aventura JxJ"] = {
218994,
},
["Conversation - D-Block Intro"] = {
218995,
},
["Raise Ghouls - Aura"] = {
219005,
},
["Fenda Flamejante"] = {
219056,
},
["Transformar Graveto de Carneiro"] = {
219021,
},
["Armadura Resoluta"] = {
219024,
},
["Armadura Vulnerável"] = {
219025,
},
["Ímpeto Sangrento"] = {
219033,
219034,
219035,
465237,
465240,
1236822,
},
["Portal Atrator do Caos"] = {
219036,
},
["Abraço da Mãe"] = {
227351,
},
["Tracking the Tideskorn: Abandon"] = {
219050,
},
["Wall Hook Visual"] = {
219063,
},
["Montar Veículo Artilharia"] = {
219066,
},
["Evocar Espreitador do Raio Ocular"] = {
219067,
219074,
},
["FOGO!"] = {
219072,
219080,
},
["Pré-requisito de fase"] = {
219076,
228629,
},
["Salvo Rodopiante"] = {
219081,
},
["Melodia de Mylune - Verificar AdE Bicho"] = {
219082,
},
["Teleporte para Caverna"] = {
219086,
},
["Teleporte para Terra"] = {
219089,
},
["Glifo do Caminho da Floresta"] = {
219093,
},
["Aumentar Poder"] = {
219096,
},
["Reduzir Poder"] = {
219097,
},
["Melodia de Mylune - Desaparecimento AdE Bicho"] = {
219099,
},
["Escudo Afiado"] = {
219115,
219122,
},
["Rugido Enfurecido"] = {
219121,
},
["Cosmetic Portal Visual"] = {
219124,
},
["Alvo da Artilharia"] = {
219127,
},
["Patada Subjugante"] = {
219128,
222469,
},
["Remover Alvo da Artilharia"] = {
219130,
},
["Poço da Graça"] = {
219136,
},
["Devorar Garça"] = {
219137,
},
["Ativar Cristal Vil"] = {
219144,
},
["Arremesso de Sucata"] = {
219146,
},
["Atrair Mal'Dreth"] = {
219148,
},
["Kobold Scavenger Cosmetic"] = {
219149,
},
["Máscara do Carranca"] = {
219150,
221071,
},
["Sifonar Energia Vil."] = {
219151,
},
["Carniçais"] = {
219154,
219155,
219156,
},
["Evocar Mylune"] = {
219164,
},
["Criar Carregamento - Tropa - Cavaleiro da Morte - Geists"] = {
219168,
},
["Construir Tropa - Cavaleiro da Morte - Geists"] = {
219169,
},
["Criar Carregamento - Tropa - Cavaleiro da Morte - Assolador de Ébano"] = {
219170,
},
["Construir Tropa - Cavaleiro da Morte - Assolador de Ébano"] = {
219172,
},
["Glifo do Estábulo Atroz"] = {
219183,
},
["Cavaleiros de Ébano"] = {
219185,
219186,
219187,
},
["Campeões de Ébano"] = {
219188,
219189,
219191,
},
["Batida de Garra"] = {
278371,
460057,
},
["Atroz"] = {
219197,
},
["Impacto Brilhante"] = {
219200,
219204,
219205,
219206,
219207,
277464,
},
["Evocar Dragoletas"] = {
219201,
},
["Segurar Rifles"] = {
219208,
},
["Investida Esmeralda"] = {
219210,
219261,
},
["Evocar Guardião Remulos."] = {
219211,
},
["Glifo de Bagata em Criaturas"] = {
219213,
},
["Correventos"] = {
219222,
219223,
347504,
347602,
347604,
347605,
347606,
347957,
350426,
350737,
351187,
352211,
352303,
356191,
357216,
358847,
358848,
358964,
358975,
358981,
358990,
358993,
359135,
359471,
},
["Velen Comanda o Escolhido da Luz"] = {
219224,
},
["The Raven's Eye: Chat Emote from Quest Accept Conversation"] = {
219225,
},
["Moeda de Ouro"] = {
219232,
1214649,
},
["Arco da Moeda de Ouro"] = {
219236,
},
["Ricochete Sangrento"] = {
219237,
219239,
219240,
219242,
},
["Lâmina Enegrecida"] = {
219238,
},
["Sósia Sombria"] = {
219251,
},
["Piso"] = {
219246,
219250,
219262,
251308,
251313,
272971,
},
["Aura de Elmo"] = {
219273,
},
["Fixar Desordem"] = {
219274,
},
["Ombro Esquerdo"] = {
219276,
},
["Ombro Direito"] = {
219277,
},
["Blindado!"] = {
219279,
},
["Scenario Start Conversation"] = {
219280,
},
["Objetivo atingido"] = {
219295,
225461,
},
["Tratador Blindado"] = {
219298,
},
["Ladrões"] = {
219300,
219301,
219302,
},
["Bandidos Défias"] = {
219303,
219304,
219305,
},
["Investida da Vontade Férrea"] = {
219307,
},
["Atualização do objetivo de Velen"] = {
219309,
},
["Taran Zhu Evocado Recentemente"] = {
219311,
},
["Projétil Aura Elmo "] = {
219312,
},
["Criar Carregamento - Tropa - Ladino - Ladrões Défias"] = {
219313,
},
["Construir Tropa - Ladino - Ladrões Défias"] = {
219314,
},
["Projétil Aura Ombro Esquerdo"] = {
219317,
},
["Projétil Aura Ombro Direito"] = {
219318,
},
["Duelistas"] = {
219319,
219320,
219321,
},
["Piratas"] = {
219322,
219324,
219326,
},
["Criar Carregamento - Tropa - Ladino - Duelistas"] = {
219330,
},
["Construir Tropa - Ladino - Duelistas"] = {
219332,
},
["Debaixo da Mesa"] = {
219337,
257735,
},
["Teleporte: Guarnição Baradin"] = {
219338,
},
["Campo Inferno de Balas"] = {
219342,
},
["7.0 - Class Hall - All - Armaments"] = {
219343,
},
["Evocar Escravo Murloc"] = {
219344,
221398,
},
["Triscadente Ósseo"] = {
219346,
219347,
},
["Instinto Materno"] = {
219370,
},
["Chamar Águias"] = {
219376,
219377,
219380,
},
["Eye of Dalaran Visual"] = {
219391,
},
["Rasante da Águia"] = {
219397,
390253,
390278,
},
["Bravura do Comandante"] = {
219410,
219565,
219567,
219568,
219634,
219650,
},
["Estripador Dimensional"] = {
219415,
457025,
},
["Geração Infernal"] = {
219418,
219419,
219443,
219452,
239528,
239530,
},
["Marca do Algoz"] = {
219427,
219428,
219429,
219433,
},
["The Raven's Eye: Private Conversation"] = {
219438,
},
["Canalização de Damastilha"] = {
219465,
},
["Evocar Naralex"] = {
219470,
},
["Eternal Unrest: Ghost Spawn Visual"] = {
219473,
},
["Limpa-ruas"] = {
219475,
219477,
219482,
219483,
219496,
},
["Traje de Véu de Inverno Descartável"] = {
219485,
222368,
},
["Illusions Explode Area Trigger"] = {
219489,
},
["Ilusão - Explodir-se"] = {
219491,
},
["Cosmetic Exit"] = {
219499,
},
["Cosmetic Arrival No Portal"] = {
219500,
},
["Deepholm Fly-In - Cancel Scene"] = {
219501,
},
["Reunindo os Tece-sonhos: Abandonar"] = {
219508,
},
["Glifo do Raio do Boi Crepitante"] = {
219510,
},
["Artifact Upgrade Transition Test - 4 - Arms Warrior"] = {
219516,
},
["Rakeesh Reage a Portais"] = {
219517,
219667,
},
["O Pão que o Diabrete Amassou"] = {
219519,
},
["Evocar Senhor da Ira Aviltado"] = {
219541,
219576,
},
["Garras Envenenadas"] = {
255754,
},
["Saudação de Arluin Faseada"] = {
219526,
},
["Arremessar Bolha do Pesadelo"] = {
219539,
219545,
219566,
},
["Diálogo de Conclusão de Arluin"] = {
219543,
},
["Diálogo de Início de Arluin"] = {
219547,
},
["Niskara - Odyn - Cabeça Falante 01"] = {
219550,
},
["Conversation - Aegis Turn-In"] = {
219552,
},
["Folhagem Tormentosa"] = {
219554,
219579,
},
["Glifo da Graça de Yu'lon"] = {
219557,
},
["Graça de Yu'lon"] = {
414131,
},
["Procurar Timirgos"] = {
219564,
},
["Arremessar Sucata"] = {
219569,
223179,
241914,
294035,
294298,
337354,
432540,
440551,
1291933,
1291934,
1291935,
1306014,
1306127,
1306137,
1306145,
},
["Imagem de Mimiron Aura Simulada"] = {
219570,
},
["Baba Sombria"] = {
219577,
},
["Aquele Ali é Meu!"] = {
219578,
219590,
219637,
219640,
219652,
},
["Inquietação Eterna: Míssil Espectral 02"] = {
219581,
},
["Inquietação Eterna: Míssil Espectral 01"] = {
219582,
},
["Legion Invader Spawn Visual (Crash to Ground)"] = {
219584,
},
["Efeito de Trogg Estourado"] = {
219587,
},
["Tremendo nas Bases"] = {
219591,
219600,
},
["Desbloquear Missões de Mimiron"] = {
219599,
},
["Limpar a Neve"] = {
219601,
219602,
219610,
219612,
219625,
},
["Chefe de Masmorra Valarjar - Reputação"] = {
219605,
},
["Explodir Troggs"] = {
219606,
},
["Chefe de Masmorra da Tribo Alta Montanha - Reputação"] = {
219607,
},
["Chefe de Masmorra das Guardiãs - Reputação"] = {
219609,
},
["Infusão de Meridiano"] = {
219611,
219836,
},
["Near Rax Aura"] = {
219613,
},
["Enlouquecido!"] = {
219614,
219623,
219628,
219629,
243926,
},
["Boost 2.0 [All] - On Talk to Paragon"] = {
219615,
},
["Criar Carregamento - Tropa - Bruxo - Diabrete - Tutorial de Diabrete"] = {
219621,
},
["Poção Experimental"] = {
219622,
219723,
219725,
219726,
219730,
219731,
219841,
219842,
219845,
219862,
219863,
219864,
219988,
},
["Acender o Pavio"] = {
268412,
428464,
441545,
},
["Corrupção Explosiva"] = {
269805,
275756,
275759,
275781,
277082,
},
["Ruína!"] = {
219642,
},
["RUÍÍÍÍÍÍÍNAAAAAA!!!!"] = {
219649,
},
["Ulduar Final Boss Conversation"] = {
219658,
},
["Distribuição de Peças"] = {
219662,
},
["Armas Heroicas"] = {
219663,
222351,
},
["Dar Trocador de Essência"] = {
219664,
},
["Corrupção Aprisionada"] = {
219665,
},
["Plantar a Carga"] = {
219666,
},
["Addie Chiabrejo"] = {
219671,
},
["Estado de Cristal"] = {
219672,
},
["Glifo de Estouro de Luz"] = {
219678,
},
["Cancel Eye Aura"] = {
219684,
},
["Cosmetic Nightborne Small Arcane Bomb"] = {
219685,
},
["Evocar Cristal do Pesadelo"] = {
219695,
},
["Eredar Sorcerer Vehicle Visual"] = {
219696,
},
["Ataque de Emmarel"] = {
219699,
},
["Evocar Emmarel Guardassombra"] = {
219700,
},
["Deciphering the Letter: Client-Side Scene"] = {
219701,
},
["Evocar Irmãs"] = {
219703,
219704,
},
["Portal Demoníaco para Dalaran"] = {
219705,
221318,
},
["Conversation - End Scenario"] = {
219706,
219927,
},
["Legion Invader Spawn Visual (Sisters)"] = {
219709,
},
["Artefato Envelhecido - Entrega"] = {
219710,
},
["Terra Escurecida"] = {
219717,
},
["Garra do Terror"] = {
219719,
219720,
},
["Aquela Bisbilhotada de Leve"] = {
219722,
},
["Campanha: Tutorial - Tropas Construídas"] = {
219728,
},
["Construir Tropa - Diabrete - Tutorial"] = {
219732,
},
["Investida da Natureza"] = {
219733,
219734,
},
["Create Shipment - Troop - Shaman - B - Lesser Elementals Tutorial"] = {
219743,
},
["Glifo de Almas Tocadas pelo Mana"] = {
219744,
},
["Build Troop - Shaman - Lesser Elementals Tutorial"] = {
219745,
},
["Conversation: Helcular"] = {
219747,
219749,
219750,
219751,
219752,
219753,
219754,
219755,
220299,
220300,
220301,
220302,
220303,
220305,
220307,
220309,
220310,
220311,
220312,
220313,
220314,
220315,
220316,
220317,
},
["Seguidora: Calia Menethil"] = {
219756,
},
["Seguidora: Alta-sacerdotisa Ishanah"] = {
219757,
},
["Seguidora: Zabra Gatta"] = {
219758,
},
["Seguidora: Yalia Sábio Sussurro"] = {
219759,
},
["Seguidor: Cria da Luz"] = {
219761,
},
["Seguidora: Protetora Mariella"] = {
219762,
},
["Seguidora: Natália Selina"] = {
219763,
},
["Seguidor: Alonso Faol"] = {
219764,
},
["Create Shipment - Troop - Monk - Niuzao - Ox Initiate Tutorial"] = {
219765,
},
["Build Troop - Student of Niuzao - Ox Initiate Tutorial"] = {
219766,
},
["Conversa de Andarilho do Vale 2"] = {
219768,
},
["Conversa de Andarilho do Vale 3"] = {
219769,
},
["Conversa de Andarilho do Vale 4"] = {
219770,
},
["Conversa de Andarilho do Vale 1"] = {
219771,
},
["Create Shipment - Troop - Warrior - Valajar Aspirant Tutorial"] = {
219776,
},
["Build Troop - Warrior - Valajar Aspirant Tutorial"] = {
219777,
},
["Evocar Andarilho do Vale"] = {
219778,
},
["Marcha dos Malditos"] = {
280011,
280143,
280149,
363116,
363133,
1316728,
1316797,
},
["Imunidade da Marcha dos Malditos"] = {
219780,
},
["Create Shipment - Troop - Rogue - Bandits  Tutorial"] = {
219781,
},
["Build Troop - Rogue - Bandits Tutorial"] = {
219782,
},
["Create Shipment - Troop - Paladin - Silver Hand Squires Tutorial"] = {
219783,
},
["Build Troop - Paladin Silver Hand Squires Tutorial"] = {
219784,
},
["Create Shipment - Troop - Mage - Water Elementals Tutorial"] = {
219787,
},
["Build Troop - Mage Water Elementals Tutorial"] = {
219789,
},
["Create Shipment - Troop - Hunter - Archers Tutorial"] = {
219790,
},
["Build Troop - Hunter Archers Tutorial"] = {
219791,
},
["Create Shipment - Troop - Druid - Treant Tutorial"] = {
219792,
},
["Build Troop - Druid Treant Tutorial"] = {
219793,
},
["Subvoo"] = {
219794,
219795,
},
["Create Shipment - Troop - Demon Hunter - Ashtongue Warriors Tutorial"] = {
219796,
},
["Build Troop - Demon Hunter - Ashtongue Warriors Tutorial"] = {
219797,
},
["Erupção Maculada"] = {
219800,
219804,
},
["Create Shipment - Troop - Death Knight - Ghouls Tutorial"] = {
219801,
},
["Build Troop - Death Knight - Ghouls Tutorial"] = {
219802,
},
["Absorver Pedras de Meridiano"] = {
219813,
},
["Bomba de Pavio Curto"] = {
219817,
219997,
220000,
},
["Boat Area Trigger"] = {
219822,
},
["Cosmetic Nightborne Large Arcane Bomb"] = {
219825,
},
["Mas que bela nave!"] = {
219828,
},
["Warlock Scepter Scene"] = {
219829,
},
["Foguetes H-AV-0C"] = {
219838,
},
["Evocar Hipogrifo de Montaria"] = {
219844,
222257,
222258,
222259,
222260,
},
["Ascensão de Fantasma Purificado"] = {
219857,
},
["Localizar Vítima"] = {
219867,
},
["Vítima Encontrada"] = {
219868,
},
["Kill Credit: Listened to Gul'dan"] = {
219870,
},
["Saltar para a Vítima"] = {
219872,
},
["Aura de Reverência"] = {
219873,
},
["Voar para Final"] = {
219877,
219917,
},
["Acólito"] = {
219878,
219879,
219880,
},
["Plantar Semente Onírica"] = {
219881,
},
["Create Shipment - Troop - Priest - Paragons"] = {
219886,
},
["Build Troop - Priest - Paragons"] = {
219887,
},
["Create Shipment - Troop - Priest - Acolytes Tutorial"] = {
219888,
},
["Build Troop - Priest - Acolytes Tutorial"] = {
219889,
},
["Zelote"] = {
219896,
219897,
219898,
},
["Zelote das Trevas"] = {
219899,
219900,
219901,
},
["Create Shipment - Troop - Priest - Dark Zealots"] = {
219903,
},
["Build Troop - Priest - Dark Zealots"] = {
219905,
},
["Aura de Profanação"] = {
219909,
},
["[DND] Leave"] = {
219912,
223913,
272703,
272781,
},
["Abandon Quest - Dest Warlock - Ritual Ruination"] = {
219918,
219919,
},
["Sobrecarga nos Portais"] = {
219920,
219923,
},
["Jogar Legume"] = {
219921,
},
["Veículo de Jogar Legume"] = {
219922,
},
["Impacto Vegetal"] = {
219924,
},
["Borrifo de Ensopado"] = {
219925,
},
["Sair do Veículo"] = {
219926,
219951,
219952,
252132,
338564,
344248,
369953,
370399,
372199,
394722,
1283279,
1304679,
},
["Segurar Legume"] = {
219928,
},
["Cancel Hold Veggie"] = {
219931,
},
["Veículo de Jogar Caranguejo"] = {
219933,
},
["Jogar Caranguejo"] = {
219935,
},
["Impacto do Caranguejo"] = {
219936,
},
["Segurar Caranguejo"] = {
219937,
},
["Cancel Hold Crab"] = {
219938,
},
["Conversa de Andarilho do Vale 5"] = {
219942,
},
["Veículo de Jogar Grãos"] = {
219945,
},
["Jogar Grãos Nutritivos"] = {
219946,
},
["Impacto dos Grãos"] = {
219947,
},
["Segurar Grãos"] = {
219948,
},
["Cancel Hold Grains"] = {
219949,
},
["Manter Evocar Andarilho do Vale"] = {
219953,
},
["Ping Valewalker 1"] = {
219954,
},
["Ysera Malfurion Conversation"] = {
219955,
},
["Ping Valewalker 2"] = {
219956,
},
["Marca Explosiva"] = {
374567,
},
["Mente Degradada"] = {
219963,
},
["Force Add Advert"] = {
219968,
219971,
219972,
219973,
219974,
224898,
224961,
224962,
224963,
224964,
224965,
224966,
},
["Launch Quest: Mother Ozram"] = {
219969,
},
["Pesquisa do Conhecimento do Artefato"] = {
219976,
222454,
222455,
222456,
222457,
222458,
222459,
222460,
222461,
222462,
222463,
222464,
235765,
237255,
237256,
237257,
237258,
237259,
237262,
237263,
237264,
237265,
237266,
237267,
237268,
},
["Consumir Medalhão Calcinado"] = {
219977,
},
["Ignimpacto Vil"] = {
219980,
},
["Forçar Lançamento de Ignimpacto Vil"] = {
219981,
},
["Estraçalhar Torpe"] = {
219987,
},
["Evocar Canhoneiro Dargal"] = {
219989,
220009,
228199,
},
["Evocar Comandante Jared Cantonegro"] = {
219993,
219994,
220055,
220056,
226685,
226686,
},
["Cosmetic Cannibalize"] = {
219996,
225476,
},
["Cronista"] = {
219998,
},
["Soltar Armadilhas Estáticas"] = {
220002,
220003,
},
["Harmonização Arcana"] = {
220004,
},
["Harmonização do Gelo"] = {
220007,
411649,
},
["Bolha Mágica"] = {
220014,
},
["Barreira Mágica de Nulificação"] = {
220015,
},
["Bolha de Voo Flutuante"] = {
220019,
228185,
},
["Iadreth Ping - In Combat"] = {
220020,
},
["Banquete dos Esgotos"] = {
220025,
},
["A Magia do Voo"] = {
220023,
},
["Terminar Missão"] = {
220026,
228899,
},
["Cancel Summoned Jace"] = {
220028,
},
["Explosive Blast (Long)"] = {
220029,
},
["Explosive Blast (Medium)"] = {
220030,
},
["Explosive Blast (Short)"] = {
220031,
},
["Iadreth Ping - Banter"] = {
220033,
},
["Recuperar Artefato Arcano"] = {
220034,
},
["Artefato Arcano"] = {
220035,
},
["Bode Comendo"] = {
220036,
},
["Conversation: Communication Orbs"] = {
220038,
},
["Restaurar Barreira"] = {
220039,
},
["Reparar Barreira"] = {
220041,
},
["Drogbar Fishing Vendor Cosmetic"] = {
220042,
},
["Remove Barrier Auras"] = {
220054,
},
["Evocar Jarod e Montaria"] = {
220057,
},
["Imagem de Hadggar"] = {
220061,
},
["Ilusão Aprimorada"] = {
220063,
},
["Pulsação de Artefato da Barra dos Tempos Idos"] = {
220068,
},
["Artefato Envelhecido"] = {
220069,
},
["A Estátua Desperta"] = {
220072,
},
["Visgo do Caos"] = {
1246983,
},
["Ping Boros"] = {
220077,
},
["Conversation - Rogers Walk"] = {
220090,
220091,
},
["Potencialização Gélida"] = {
220092,
},
["Potencialização Ígnea"] = {
220093,
},
["Cobertura de Tiro Múltiplo"] = {
220096,
},
["Emmarel Guardassombra AoE Boneco"] = {
220099,
},
["Exposição Arcana"] = {
1292204,
1298978,
},
["Arnês do Rataranhão"] = {
220124,
220218,
},
["Auxílio da Arquimaga Modera"] = {
220126,
},
["Tormenta Crepitante"] = {
220130,
},
["Detonador"] = {
220131,
},
["Posicionando Bombas"] = {
220137,
220215,
220216,
220217,
474546,
1233414,
},
["Event - Salute Dragoons"] = {
220142,
},
["Espiral Cortante"] = {
220148,
},
["Uma Distração Ardente: Temporizador Explosivo"] = {
220149,
},
["Salto Guinchante"] = {
220163,
220167,
},
["Campeã: Valira Sanguinar"] = {
220172,
},
["Travessia Dimensional"] = {
220175,
},
["Cobertura das Sombras"] = {
220180,
},
["Evocar Velócis"] = {
220182,
},
["Pedido de Ajuda de Nobambo"] = {
220183,
},
["Aura de Seleção de alvo de Nythendra"] = {
220189,
},
["Talho Cruzado"] = {
220204,
},
["Batida Ártica"] = {
220199,
},
["Parachute Pack Visual"] = {
220202,
},
["Fatiar"] = {
220205,
},
["Interação de Nobambo"] = {
220206,
},
["Retroceder"] = {
421554,
436146,
436147,
436149,
442583,
},
["Arneses do Rataranhão"] = {
220208,
},
["Bônus de Ameaça"] = {
220209,
1283720,
},
["Pancada Dilacerante"] = {
220222,
},
["Heir Kill Credit W/Validator"] = {
220223,
},
["Heir Kill Credit - Force Cast"] = {
220224,
},
["Glifo das Asas Vis"] = {
220225,
220228,
},
["Asas Vis"] = {
231981,
},
["Isca Vil"] = {
271655,
},
["Glifo de Inimigos-vis"] = {
220240,
},
["Glifo dos Inimigos de Sombra"] = {
220244,
},
["Play Scene: Cenarius Lost"] = {
220254,
},
["Nightmare Dissolve - Cenarius Scene"] = {
220270,
},
["Conversation - Sylvanas Walk"] = {
220271,
220290,
},
["A Burning Distraction: Client-Side Scene"] = {
220272,
},
["Sylvana Falando"] = {
220274,
},
["Sylvana Falando Para"] = {
220275,
},
["Evocar Espreitador de Refugo"] = {
220277,
},
["Glifo de Combustão"] = {
220279,
},
["JxJ Cada um por si"] = {
220282,
},
["Rogue Sprint Drop Smoke Periodic"] = {
220284,
},
["Direção de Facção"] = {
220286,
},
["Controle Mental de Murloc"] = {
220292,
},
["Resgatar Yalia"] = {
220294,
},
["Refugo"] = {
220295,
},
["Event - Tattersail Talk"] = {
220296,
},
["Xuen Ruins Intro Conversation 01"] = {
220319,
},
["Xuen Ruins Intro Conversation 02"] = {
220320,
},
["Xuen Ruins Intro Conversation 03"] = {
220321,
},
["Xuen Ruins Intro Conversation 04"] = {
220322,
},
["Xuen Ruins Intro Conversation 05"] = {
220323,
},
["Mastigar Jaula"] = {
220326,
},
["Mergulho com Garras"] = {
220332,
220333,
220336,
},
["Aura de Barreira de Energia Vil"] = {
220334,
220353,
},
["Reiniciar Objetivos Bônus"] = {
220345,
220466,
375900,
},
["Destroços Serrilhados"] = {
220352,
},
["Morte de Skarn"] = {
220355,
},
["Marca da Garça"] = {
220357,
228287,
},
["Golpes Ciclônicos"] = {
220358,
},
["O Mestre Espião Cativo: Evocar Taoshi"] = {
220359,
},
["Taoshi"] = {
220360,
},
["AI Cast - Cursed Coins"] = {
220363,
},
["Maldição do Boca do Inferno"] = {
220366,
},
["Garra Dupla"] = {
220372,
220376,
},
["Getsam Cosmetic"] = {
220373,
},
["Demonic Portal to Krasus Landing"] = {
220374,
},
["Reiniciar Objetivos Bônus para Zero"] = {
220375,
},
["Expansão da Ninhada"] = {
220377,
220386,
220416,
},
["7.0 - Class Hall - All - Seal of Fate"] = {
220380,
},
["Getsam Cosmetic Radius"] = {
220382,
},
["Chamar Visgosso Ondulante"] = {
220385,
},
["Kalec chega"] = {
220389,
220392,
220393,
220398,
222148,
222150,
222151,
222152,
225398,
225400,
},
["Chamado do Capitão"] = {
220399,
220400,
220401,
220402,
220406,
},
["Fluxo de Corrupção"] = {
220403,
},
["Cubo Mágico"] = {
220407,
},
["O Mestre Espião Cativo: Recarga de Sumir Limpa"] = {
220408,
},
["Dádiva de Helya"] = {
220409,
220411,
220414,
277062,
277063,
356892,
},
["Enigmas"] = {
220410,
},
["Lançador de Boleadeira de Montaria"] = {
220413,
},
["Garras de Cutelo"] = {
220418,
},
["Iniciador de Missão"] = {
220423,
},
["Boost 2.0 - Healer - Cleanse Infantry Special"] = {
220424,
},
["Boost 2.0 - Cleanse Me"] = {
220425,
},
["Esmurrar com Garra"] = {
220426,
},
["Inspirar Tripulação"] = {
220428,
220431,
},
["Ativar Chave de Evocação"] = {
220430,
},
["Evocar Demônio Raro"] = {
220432,
},
["Rede do Circuito dos Magos"] = {
220435,
220449,
220450,
220451,
220452,
220453,
220463,
220464,
220465,
223429,
223430,
},
["Bofetada Rachacrânio"] = {
220436,
},
["Rastro de Sombras"] = {
245083,
329845,
},
["Kill Credit: Velen's Vision"] = {
220446,
},
["Interrogation Ping Aura"] = {
220448,
},
["Visão de Velen"] = {
220461,
},
["Despertar da Luz"] = {
220473,
220898,
220905,
},
["Furunculoso"] = {
220475,
220476,
220477,
},
["Warm Up Tiger Temple Scenario"] = {
220479,
},
["Corcel da Morte da Lâmina de Ébano"] = {
220480,
},
["Orbe Desestabilizado"] = {
220482,
220498,
220502,
},
["Corcel da Morte de Nazgrim"] = {
220484,
},
["Dragão Nervoso"] = {
220486,
},
["Corcel da Morte de Matatroll"] = {
220488,
},
["Corcel da Morte de Cristalba"] = {
220489,
},
["Corcel da Morte de Mograine"] = {
220491,
},
["Dragão Feliz"] = {
220496,
},
["Fracasso da Resistência Final de Nobambo"] = {
220503,
},
["Corcel Punho de Prata"] = {
220504,
220507,
281296,
},
["Kodo Punho de Prata"] = {
220505,
},
["Elekk Punho de Prata"] = {
220506,
},
["Manta de Sela do Totem de Sangue"] = {
233046,
},
["Degradado com Pontos de Vida Baixos"] = {
220512,
220573,
},
["Lançador da Batalha por Exodar"] = {
220513,
},
["Krosus de Véu de Inverno"] = {
220518,
290339,
290341,
290342,
290343,
290345,
290349,
290443,
},
["Fala de Rogério"] = {
220527,
},
["Provocando uma Briga: Feixe Vil"] = {
220528,
},
["Alvo Atingido"] = {
220529,
220531,
},
["Golpe de Duas Presas"] = {
220530,
},
["Mordida Insaciável"] = {
220534,
},
["Animar Misturas"] = {
220535,
},
["Fala de Rogério Para"] = {
220536,
},
["Criar Poça de Mistura"] = {
220537,
},
["Evocar Elemental de Mistura"] = {
220544,
},
["Insatiable Bristlefur Cosmetic"] = {
220546,
},
["Druid Root - Ground"] = {
220554,
},
["Montar Manassabre"] = {
220556,
225401,
},
["Druid Root - Flying Target"] = {
220557,
},
["Evocar Gelo"] = {
220571,
},
["Visão de Pontos de Vida Baixos de Curador"] = {
220574,
},
["Sombracai"] = {
220575,
220576,
220578,
},
["Cosmetic Use Standing"] = {
220577,
},
["Cosmetic Kneel Down to Stand Up"] = {
220579,
},
["Seta de Estilhaço"] = {
220583,
},
["Provocando uma Briga: Teleporte da Saída do Esgoto"] = {
220588,
},
["Por Ben"] = {
220589,
},
["Temporizador de Fala 01"] = {
220590,
},
["Temporizador de Fala 02"] = {
220591,
},
["Abrir Cubo Mágico"] = {
220592,
},
["Hidden Appearance Unlock - Rogue, Combat"] = {
220593,
},
["Evocar Su'esh"] = {
220595,
220614,
},
["Pré-Lançamento - Funeral - Ventobravo - Voo 3"] = {
220598,
},
["Expulsão Venenosa"] = {
220606,
220608,
220613,
},
["Carregar Fase da Sentinela de Espírito"] = {
220619,
},
["Martelo de Paladino"] = {
220620,
},
["Instantly Despawn Personal Phase - Hunter"] = {
220621,
},
["Golpe Decadente"] = {
313213,
330697,
},
["Devorar Demônio"] = {
220624,
221254,
},
["Áugure Estelar Etraeus"] = {
220629,
220630,
},
["Magilâmina Aluriel"] = {
220633,
220634,
},
["Pisada da Guardiã"] = {
220635,
},
["Feixe Aniquilador"] = {
220641,
},
["Cobertura de Carga de Pena Nevada"] = {
220643,
},
["Autoatordoamento para Sempre - Expressão de Atordoamento"] = {
220649,
},
["Ping Guardian"] = {
220659,
},
["Pó de Fumaça"] = {
257793,
},
["Ativar Quadro de Unidade"] = {
220669,
},
["Fúria de Kalecgos"] = {
220680,
220906,
},
["Nobre Chique"] = {
220697,
},
["Poção da Astúcia de Valira"] = {
220698,
},
["Elixir da Velocidade de Taoshi"] = {
220700,
},
["Desgovernado"] = {
220702,
220725,
},
["Tônico da Agilidade de Tess"] = {
220711,
},
["Mistura de Batalha de Jorach"] = {
220714,
},
["Mistura Evasiva de Garona"] = {
220722,
},
["Poção de Energia Infinita de Tethys"] = {
220730,
},
["Desbloqueio de Aparência Oculta - Cavaleiro da Morte, Sangue"] = {
220737,
},
["Desbloqueio de Aparência Oculta - Cavaleiro da Morte, Gelo"] = {
220740,
},
["Desbloqueio de Aparência Oculta - Cavaleiro da Morte, Profano"] = {
220742,
},
["Desbloqueio de Aparência Oculta - Caçador de Demônios, Devastação"] = {
220744,
},
["Desbloqueio de Aparência Oculta - Caçador de Demônios, Vingança"] = {
220745,
},
["Desbloqueio de Aparência Oculta - Druida, Equilíbrio"] = {
220747,
},
["Desbloqueio de Aparência Oculta - Druida, Feral"] = {
220748,
},
["Desbloqueio de Aparência Oculta - Druida, Guardião"] = {
220749,
},
["Desbloqueio de Aparência Oculta - Druida, Restauração"] = {
220750,
},
["Desbloqueio de Aparência Oculta - Caçador, Senhor das Feras"] = {
220751,
},
["Desbloqueio de Aparência Oculta - Caçador, Atirador Perito"] = {
220752,
},
["Desbloqueio de Aparência Oculta - Caçador, Sobrevivência"] = {
220753,
},
["Desbloqueio de Aparência Oculta - Mago, Arcano"] = {
220754,
},
["Desbloqueio de Aparência Oculta - Mago, Fogo"] = {
220755,
},
["Desbloqueio de Aparência Oculta - Mago, Gelo"] = {
220756,
},
["Desbloqueio de Aparência Oculta - Monge, Mestre Cervejeiro"] = {
220757,
},
["Desbloqueio de Aparência Oculta - Monge, Tecelão da Névoa"] = {
220758,
},
["Desbloqueio de Aparência Oculta - Monge, Andarilho do Vento"] = {
220759,
},
["Desbloqueio de Aparência Oculta - Paladino, Sagrado"] = {
220760,
},
["Desbloqueio de Aparência Oculta - Paladino, Proteção"] = {
220761,
},
["Desbloqueio de Aparência Oculta - Paladino, Retribuição"] = {
220762,
},
["Adicionar Aparição Heroico"] = {
220763,
220788,
},
["Linha e Anzol"] = {
220764,
220769,
220772,
220775,
},
["Desbloqueio de Aparência Oculta - Sacerdote, Disciplina"] = {
220766,
},
["Desbloqueio de Aparência Oculta - Sacerdote, Sagrado"] = {
220768,
},
["Desbloqueio de Aparência Oculta - Sacerdote, Sombra"] = {
220770,
},
["Desbloqueio de Aparência Oculta - Ladino, Assassinato"] = {
220771,
},
["Desbloqueio de Aparência Oculta - Ladino, Subterfúgio"] = {
220773,
},
["Desbloqueio de Aparência Oculta - Xamã, Elemental"] = {
220774,
},
["Desbloqueio de Aparência Oculta - Xamã, Aperfeiçoamento"] = {
220776,
},
["Desbloqueio de Aparência Oculta - Xamã, Restauração"] = {
220777,
},
["Desbloqueio de Aparência Oculta - Bruxo, Suplício"] = {
220778,
},
["Desbloqueio de Aparência Oculta - Bruxo, Demonologia"] = {
220779,
},
["Desbloqueio de Aparência Oculta - Bruxo, Destruição"] = {
220780,
},
["Desbloqueio de Aparência Oculta - Guerreiro, Armas"] = {
220781,
},
["Desbloqueio de Aparência Oculta - Guerreiro, Fúria"] = {
220782,
},
["Desbloqueio de Aparência Oculta - Guerreiro, Proteção"] = {
220783,
},
["Livro de Histórias de Artefatos Roubado"] = {
220784,
},
["Esmagamento Duplo"] = {
220786,
468579,
468580,
},
["Teleporte: Passagem Brasavil"] = {
220787,
},
["Bênção do Espírito de Águia Ativada"] = {
220789,
},
["7.0 World Quests - Launch Faction Quest Unlock"] = {
220790,
},
["Kill Credit: Eagle Blessing"] = {
220791,
},
["Vigília da Luz"] = {
220792,
220887,
},
["Evocar Decalque de Solo Santificado"] = {
220793,
},
["Evoca Aponi"] = {
220794,
},
["Emmarel Guardassombra Pena Nevada AoE Boneco"] = {
220796,
},
["Krosus - Guardião de Ajudantes"] = {
220799,
220802,
220848,
222702,
},
["Glifo de Metamorfose Assustadora"] = {
220831,
},
["Vigília"] = {
220842,
220843,
},
["Talixae Chamarco de Véu de Inverno"] = {
220861,
},
["Rei Barbafunda de Véu de Inverno"] = {
220862,
},
["Caixa Suspeita"] = {
220865,
},
["Cancel Spirit Form"] = {
220869,
},
["Evoca Forma Voadora Espiritual"] = {
220870,
220900,
226290,
},
["Illysanna Cristacorvo de Véu de Inverno"] = {
220873,
},
["Fogo-fátuo de Luz"] = {
220880,
},
["Liberar Luz"] = {
220881,
},
["Sylvanas Attack Conversation - Intro 03"] = {
220884,
},
["Sylvanas Attack Conversation - Outro 02"] = {
220885,
},
["Sylvanas Attack Conversation - Outro 03"] = {
220886,
},
["Greymane Attack Conversation - Intro 03"] = {
220888,
},
["Greymane Attack Conversation - Outro 03"] = {
220889,
},
["Teleporte + Aplicar Ilusão"] = {
220891,
},
["Teleportar para Taverna"] = {
220892,
},
["Cenário de Aquisição de Aquecimento para Caçador de Sobrevivência"] = {
220899,
},
["Guardian Stomp Cosmetic Sound"] = {
220902,
},
["Gerar Trovejardus"] = {
220904,
},
["Desaparecimento de Trovejardus"] = {
220909,
},
["Solo Maculado"] = {
220911,
221967,
221980,
1282643,
},
["Chocar Abominação"] = {
220921,
},
["Companheiro Animal"] = {
220923,
267116,
},
["Animal Companion - Misha"] = {
220927,
},
["Animal Companion - Leokk"] = {
220929,
},
["Informações da Legião"] = {
220935,
},
["Cobrir Adagas"] = {
220940,
},
["Conversation: Save Arator"] = {
220960,
222154,
},
["Conversation: Save Delas"] = {
220962,
},
["Mirada Petrificante"] = {
220963,
},
["Juntas Petrificadas"] = {
220969,
},
["Muco Vil"] = {
220979,
},
["Primeiro Round: Aura Guardiã de Profúnduro"] = {
220988,
},
["Voto Decisivo"] = {
220991,
220992,
},
["Arcanista Shal'iman - Nível 3"] = {
220993,
},
["Arcavellus - Nível 3"] = {
220994,
},
["Brogozog - Nível 3"] = {
220995,
},
["Capitão Volo'ren - Nível 3"] = {
220996,
},
["Senhor da Ruína Kazrok - Nível 3"] = {
220997,
},
["Senhor Infernal - Nível 3"] = {
220998,
},
["Inquisitor Tivos - Level 3"] = {
220999,
},
["Normantis, o Deposto - Nível 3"] = {
221000,
},
["Sifonus - Nível 3"] = {
221001,
},
["Vorthax - Nível 3"] = {
221002,
},
["Armipotente Mox'na - Nível 3"] = {
221003,
},
["Bodash, o Acumulador - Nível 3"] = {
221004,
},
["Trevas Vorazes - Nível 3"] = {
221005,
},
["Gurbog, o Esmurrador - Nível 3"] = {
221006,
},
["Shara Hálito Vil - Nível 3"] = {
221007,
},
["Egyl, o Resistente - Nível 3"] = {
221008,
},
["Fathnyr - Nível 3"] = {
221009,
},
["Glimar Punho de Ferro - Nível 3"] = {
221010,
},
["Hannval, o Carniceiro - Nível 3"] = {
221011,
},
["Isel, a Marreta - Nível 3"] = {
221012,
},
["O Rei sem Nome - Nível 3"] = {
221013,
},
["Thane Irglov - Nível 3"] = {
221014,
},
["Tiptog, o Perdido - Nível 3"] = {
221015,
},
["Urgev, o Esfolador - Nível 3"] = {
221016,
},
["Prolemadre Shu'malis - Nível 3"] = {
221017,
},
["Cyrillina - Nível 3"] = {
221018,
},
["Sanaar - Nível 3"] = {
221019,
},
["Vis'ileth - Nível 3"] = {
221020,
},
["Kiranys Murmussombra - Nível 3"] = {
221021,
},
["Perrexx - Nível 3"] = {
221022,
},
["Crani'vax - Nível 3"] = {
221023,
},
["Theryssia - Nível 3"] = {
221024,
},
["Thondrax - Nível 3"] = {
221025,
},
["Gancho de Mão Secundária"] = {
221026,
},
["Decomposição Instável"] = {
221030,
},
["Ult Porco da Sarjeta"] = {
221031,
},
["Enxame Pútrido"] = {
221035,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 01"] = {
221037,
},
["Marca de Gancho de Porco da Sarjeta"] = {
221038,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 02"] = {
221039,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 03"] = {
221040,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 04"] = {
221041,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 05"] = {
221042,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 06"] = {
221044,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 07"] = {
221045,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 01"] = {
221046,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 02"] = {
221047,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 03"] = {
221048,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 04"] = {
221049,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 05"] = {
221050,
},
["Salto de Gancho"] = {
221051,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 06"] = {
221052,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 07"] = {
221053,
},
["Evoca Gancho de Porco da Sarjeta"] = {
221054,
},
["Puxa Gancho de Porco da Sarjeta"] = {
221055,
},
["Gancho com Corrente de Porco da Sarjeta"] = {
221056,
221060,
},
["Força de Gancho de Porco da Sarjeta"] = {
221058,
},
["Gancho Invertido de Porco da Sarjeta"] = {
221061,
},
["Pancada de Martelo"] = {
221069,
266933,
266962,
272188,
},
["Proteção de Escudo"] = {
221070,
},
["Tiro do Carranca"] = {
221075,
},
["Largar Armas de Fogo"] = {
221082,
221083,
221084,
},
["Cosmetic - Human Male Kneeling + Spyglass"] = {
221085,
},
["Cosmetic Eat Cake"] = {
221086,
},
["Sob o Manto das Trevas: Teleportar para Ventobravo"] = {
221088,
},
["Cosmetic Drink Wine"] = {
221091,
},
["Menagerie Finale Cosmetic Phase"] = {
221099,
},
["Cosmetic Arcane Rune Base"] = {
221101,
},
["Cosmetic - Lightning Strike"] = {
221102,
},
["Pequena Ilusão Dançarina Filho da Noite"] = {
221103,
},
["Pequena Ilusão Dançarina Filha da Noite"] = {
221104,
},
["Evocar Randril"] = {
221118,
},
["Gerar Visgo"] = {
221123,
376463,
},
["Evocar Adicionar Visgo"] = {
221124,
},
["Lançar a Volta da Legião"] = {
221136,
225763,
},
["Legion Pre-Launch Patch Quest Launch"] = {
221137,
},
["Evocar Zaepher"] = {
221138,
},
["Velen para O'ros"] = {
221150,
},
["Compactar o Caos"] = {
221162,
},
["Missões Ativadas para Aparência de Armas"] = {
221161,
},
["Pisada com Salto"] = {
221163,
221165,
},
["Impacto de Mana"] = {
221166,
},
["Missão de Helgar Disponível"] = {
221168,
},
["Putricide's Journal Area Trigger"] = {
221190,
221195,
},
["Ymiron Gossip Credit"] = {
221201,
},
["Leash Trigger"] = {
221203,
221248,
},
["Eu sou o Cajado de Adelee"] = {
221207,
},
["Eu sou o Diário de Adelee"] = {
221214,
},
["Reformar Livro"] = {
221224,
221229,
},
["Reformando"] = {
221230,
},
["Arcanist Rescue Kill Credit"] = {
221233,
},
["Concede Planador de Segurança de Portal"] = {
221234,
},
["Golpe de Cutelo"] = {
301818,
},
["Clue 02 Conversation"] = {
221252,
},
["Vibra!"] = {
221257,
311926,
},
["Aplaude!"] = {
221258,
},
["Teleporte: Shal'Aran"] = {
229436,
},
["Inspecionar Caixote"] = {
221263,
},
["Transformação do Caixote"] = {
221264,
},
["Desativar Nobambo"] = {
221266,
},
["Selecionar Capitão"] = {
221272,
},
["Su'esh Greeting Trigger"] = {
221273,
},
["Resgatar Apóstata"] = {
221274,
},
["Porta de Saída da Aventura de Su'esh"] = {
221275,
},
["Iniciar Nobambo"] = {
221276,
},
["Chamar pelo Escudo"] = {
221277,
},
["Animal Companion - Huffer"] = {
221278,
},
["Cosmetic - Arcane Lightning"] = {
221279,
},
["Animal Companion - Spirit"] = {
221280,
},
["Kill Credit: Onslaught Apostate"] = {
221281,
},
["Segredos do Kirin Tor"] = {
221282,
221321,
},
["Fazer desaparecer fase pessoal imediatamente - Bruxo - Tumba de Sargeras"] = {
221286,
},
["Convocar Ataque"] = {
221288,
},
["Clear Brew Power Meter - Self"] = {
221291,
},
["Lançar Caixote"] = {
221293,
1259129,
},
["Tree FX Torrent"] = {
221294,
},
["Explosão de O'ros"] = {
221301,
},
["Percepção de Leokk"] = {
221310,
221332,
},
["The Imposter: Grapple Point Interact 01"] = {
221311,
},
["Potencialização Apocalíptica"] = {
221315,
221334,
},
["The Imposter: 1st Grapple Point Interact 02"] = {
221316,
},
["Sifão da Nascente da Noite"] = {
221319,
},
["Tree FX Manastorm Crackle"] = {
221320,
},
["Evocar Infernal Fantasflâmeo"] = {
221323,
},
["Rugido Bruto"] = {
221328,
},
["Evocar Mariella"] = {
221330,
},
["Mariella está Perto"] = {
221331,
},
["Arrebentar Pilar"] = {
221338,
},
["The Imposter: Quest Accept"] = {
221342,
},
["Atacaaaar!"] = {
221348,
221350,
228826,
228827,
1264243,
},
["Rancarrabo"] = {
221352,
},
["Rugido Atormentador"] = {
221355,
},
["Conversation: War Council"] = {
221359,
},
["Falar com Delas"] = {
221361,
},
["Repreender"] = {
221362,
},
["Urso Esfomeado"] = {
221365,
221367,
},
["Cancel Conversation: War Council"] = {
221366,
},
["Ping de Su'esh - Feito"] = {
221369,
},
["The Imposter: SI:7 - Unshareable Personal Phase"] = {
221370,
},
["Malfurion Ping - Poof"] = {
221373,
},
["Malfurion Ping - Satyr 2"] = {
221374,
},
["Malfurion Ping - Dead Druid"] = {
221375,
},
["Evocar Sátiro"] = {
221379,
},
["Ímpeto Cortante"] = {
221383,
221384,
},
["Procura-se: Morto!"] = {
221385,
},
["A ascensão de Skovald"] = {
221387,
221390,
221576,
},
["Aspecto de Escarpeiro"] = {
221392,
},
["Conversation - End of Nightmare Raid Shadow Priest"] = {
221393,
},
["Capitão Selecionado"] = {
221396,
222957,
},
["Infernal Spawn Cosmetics"] = {
221410,
224174,
240367,
},
["Evocar Morteiro Espectral"] = {
221411,
},
["Exército de Rãs"] = {
221412,
},
["Aspecto de Worg da Tempestade"] = {
221413,
},
["Aspecto de Cervo da Tempestade"] = {
221415,
},
["Aspecto de Urso de Guerra"] = {
221416,
},
["Conversation - Monk Upgrade"] = {
221417,
},
["Retornar"] = {
221420,
243304,
261007,
267449,
275231,
277183,
285063,
285066,
369501,
401317,
404889,
406826,
406827,
406828,
411584,
471435,
1225694,
1262674,
1268892,
1268907,
1268908,
1268913,
},
["UNUSED - Summon Shadow Dagger History Bunny"] = {
221426,
},
["Bat Ping - Return"] = {
221428,
},
["Clamor do Gelo"] = {
373818,
},
["Sob o Manto das Trevas/O Impostor: Evocar Franco-atirador da AVIN"] = {
221448,
},
["Tyrande se aproxima de Shala'nir"] = {
221449,
},
["First Objective Approach (Malf only)"] = {
221450,
},
["UNUSED - Shadow Dagger History - Bunny Talks"] = {
221451,
},
["Primeiro Objetivo Concluído"] = {
221452,
},
["Sair do Primeiro Objetivo"] = {
221453,
},
["Quarto Objetivo Concluído - A"] = {
221454,
},
["Quarto Objetivo Concluído - H"] = {
221455,
},
["Segundo Objetivo Concluído"] = {
221456,
},
["Sair do Segundo Objetivo"] = {
221457,
},
["Terceiro Objetivo Concluído"] = {
221458,
},
["Energias Caóticas"] = {
221460,
221464,
221465,
},
["Malfurion Ping - Satyr 1"] = {
221466,
},
["Conversation - Death Knight Upgrade"] = {
221469,
},
["Conversation - DH - Altruis Upgrade"] = {
221470,
},
["Conversation - DH - Kayn Upgrade"] = {
221471,
},
["Conversation - Druid Upgrade"] = {
221473,
},
["Artifact XP"] = {
221475,
},
["The Imposter: SI:7 Sniper Shot 01"] = {
221479,
},
["The Imposter: SI:7 Sniper Shot 02"] = {
221480,
},
["The Imposter: Hay Bale - 01. Interact Charge"] = {
221481,
},
["The Imposter: Hay Bale - 02. Area Trigger"] = {
221482,
},
["Escondido e Protegido"] = {
221483,
},
["Lançando Feitiços"] = {
221485,
},
["Lírio d'Água Hipnótico"] = {
221492,
},
["Clamor das Chamas"] = {
251411,
251412,
251413,
},
["Conversation - Hunter Upgrade"] = {
221494,
},
["Conversation - Mage Upgrade"] = {
221495,
},
["Vanessa VanCleef"] = {
221497,
},
["Conversation - Paladin Upgrade"] = {
221498,
},
["Conversation - Priest Upgrade"] = {
221499,
},
["Conversation - Rogue Upgrade"] = {
221500,
},
["Conversation - Shaman Upgrade"] = {
221501,
},
["Conversation - Warlock Upgrade"] = {
221503,
},
["Conversation - Warrior Upgrade"] = {
221505,
},
["The Imposter: 2nd Grapple Point Interact 02"] = {
221506,
},
["The Imposter: Stormwind City Guard Stealth Detection Circle"] = {
221508,
},
["Voltar à Fortaleza Celeste"] = {
221509,
231348,
},
["Teleporte: Templo Eterluz"] = {
221513,
},
["Niskara - Hymdall - Cabeça Falante 01"] = {
221517,
},
["Coração de Zin-Azshari"] = {
221520,
},
["Canalizar Menestrel"] = {
221522,
},
["Capturado por Nagaz"] = {
221523,
},
["Comungar com as Estrelas"] = {
221529,
},
["Espírito de Encantamento"] = {
221530,
221531,
221532,
221537,
221538,
221539,
221555,
},
["Item - 7.0 Order Hall - Strength - Class Set - 6P Bonus"] = {
221533,
},
["Item - 7.0 Order Hall - Intellect - Class Set - 6P Bonus"] = {
221534,
},
["Item - 7.0 Order Hall - Agility - Class Set - 6P Bonus"] = {
221535,
},
["Torção Arcana"] = {
221552,
},
["Feitiço de Cobertura Rola-barril"] = {
221559,
},
["Ativar Constructos"] = {
221560,
221612,
},
["Evocar Bunny Geral da Adaga Sombria"] = {
221565,
},
["General Trigger 1 to Shadow Dagger Bunny"] = {
221569,
},
["Energizar Escudo de Distorção"] = {
221572,
},
["Escudo de Distorção"] = {
221573,
},
["Kill Credit: Queen Bretta"] = {
221574,
},
["Flag Quest - Tree Stage 02"] = {
221575,
},
["Flag Quest - Tree Stage 03"] = {
221578,
},
["Conquista do Anel Esmeralda Concluída"] = {
221583,
},
["Fazer o Céu Cair"] = {
221584,
},
["Ventos Esmeralda"] = {
221631,
421027,
},
["General Trigger 2 to Shadow Dagger Bunny"] = {
221590,
},
["Flag Quest - Tree Stage 04"] = {
221593,
},
["UNUSED - Shadow Dagger Kill - Attempt Buff"] = {
221594,
},
["Escarpeiro da Fronte da Tempestade"] = {
221595,
},
["Marca do Herdeiro"] = {
221598,
},
["Flag Paladin Charger Mount"] = {
221601,
},
["General Trigger 3 to Shadow Dagger Bunny"] = {
221607,
},
["Regeneração Heroica"] = {
221615,
221616,
},
["Fortitude Heroica"] = {
221617,
221618,
223338,
},
["Aura de Falha na Conquista"] = {
221619,
},
["Poder do Senhor da Morte"] = {
221620,
221621,
},
["Unha e Carne"] = {
221622,
},
["Flag DK Dreadsteed Mount"] = {
221623,
},
["Vindicante Boros"] = {
221626,
},
["Gêiser Torrencial"] = {
221627,
221629,
},
["Cântico"] = {
1290303,
1331099,
},
["Fervor Vil"] = {
221632,
221633,
},
["Fortalecimento Esmeralda"] = {
221636,
221637,
},
["Diligência Esmeralda"] = {
221638,
221639,
},
["Bônus de Velocidade de Movimento"] = {
221640,
},
["Ferocidade do Mestre da Caça"] = {
221642,
221643,
},
["Sabedoria do Grão-mestre"] = {
221651,
221652,
},
["Bênção do Punho de Prata"] = {
221653,
221654,
},
["Ira do Vindicante"] = {
221657,
},
["Reiniciar Mana"] = {
221658,
},
["Avidez do Assombrante"] = {
221662,
221663,
},
["Poderio da Voragem"] = {
221664,
221665,
},
["Vapor de Mana"] = {
221666,
226080,
},
["Fúria do Senhor do Éter"] = {
221667,
221668,
},
["Mão de Odyn"] = {
221669,
221670,
},
["Urso de Guerra da Fronte da Tempestade"] = {
221671,
},
["Grande Gamo da Fronte da Tempestade"] = {
221672,
},
["Worg da Fronte da Tempestade"] = {
221673,
},
["Bônus de Dano Celeste"] = {
221674,
},
["Coletar Essência"] = {
221675,
229681,
},
["Águas Calmantes"] = {
221677,
221678,
273018,
293865,
293911,
298265,
400975,
},
["Bônus de Vida"] = {
221679,
},
["Barriga-de-bolha"] = {
221686,
},
["Chuva Arcana"] = {
221687,
221693,
388886,
},
["Bônus de Bolha"] = {
221689,
},
["Unguento Prateado"] = {
221691,
221692,
},
["Teleportar Passageiro para Vashj'ir"] = {
221700,
},
["Detonar Constructo"] = {
221702,
},
["Círculo de Conjuração"] = {
221705,
236801,
},
["Jatos d'Água"] = {
221706,
},
["Força do Vindicante"] = {
221707,
},
["Terror do Vindicante"] = {
221708,
},
["Efeitos Sonoros de Girocóptero"] = {
221709,
},
["Dreno de Essência"] = {
221711,
265658,
265660,
265664,
265666,
275553,
275554,
1257500,
},
["Arator, o Redentor"] = {
221714,
},
["7.0 Stormheim - Nashal's Watch - Achievement Trigger - TSH"] = {
221718,
},
["Redentor"] = {
221722,
},
["Estourar Bolsa de Ovos"] = {
221726,
223438,
},
["Masmorras da Adaga Sombria - Tente Conversar"] = {
221735,
},
["Abominação"] = {
221737,
224831,
},
["Flag 1"] = {
221740,
},
["Olhar do Julgamento"] = {
221742,
226912,
},
["Impulso Rodopiante"] = {
221749,
},
["Pergaminho de Exibição de Item Raro no Cofre"] = {
221750,
},
["Caixote de Exibição de Item Raro no Cofre"] = {
221751,
},
["Teleportação"] = {
221753,
366840,
367288,
},
["Evocar Cristalba"] = {
221756,
444251,
454389,
},
["Apunhalada Penosa"] = {
221759,
},
["The Imposter: Demonic Teleport 02"] = {
221760,
},
["Evocar Matatroll"] = {
221762,
444254,
454390,
},
["Gadanhos de Ferro"] = {
221773,
},
["Afinidade Sanguinária"] = {
221775,
},
["The Imposter: Return Teleport to Dalaran"] = {
221776,
},
["Campeão: Taoshi"] = {
221778,
},
["Campeão: Mestre Mathias Shaw"] = {
221779,
},
["Combat Ally Suppression"] = {
221782,
228953,
},
["Criar Lenda"] = {
221788,
},
["AI Cast - Incanting"] = {
221789,
},
["Ossos sagrados"] = {
221790,
221793,
},
["Os Helarjares Surgiram"] = {
221794,
221795,
},
["Evocar Garona Meiorken"] = {
221798,
},
["Impacto de Explosão Arcana"] = {
221801,
},
["Flag 2"] = {
221810,
},
["Enxame Pestilento"] = {
326136,
},
["Flag 3"] = {
221813,
},
["Flag 4"] = {
221814,
},
["Flag 5"] = {
221817,
},
["Conversation: D"] = {
221818,
},
["Conversation: E"] = {
221819,
},
["Asas Guardiãs"] = {
221820,
},
["Flag A"] = {
221821,
},
["Flag B"] = {
221822,
},
["Flag C"] = {
221823,
},
["Flag D"] = {
221824,
},
["Flag E"] = {
221825,
},
["Flag F"] = {
221826,
},
["Flag G"] = {
221827,
},
["Flag H"] = {
221828,
},
["Shadowy Ghost Visual, Bright"] = {
221829,
},
["Disparo Sobrecarregado"] = {
221831,
221833,
},
["Entrega"] = {
221834,
311516,
322138,
},
["Micologia do Pesadelo"] = {
221835,
},
["Sombras do Caos"] = {
221836,
},
["Bolha de Erunak"] = {
221840,
},
["Luz da Guarda Fiel"] = {
221841,
},
["Presas das Sombras"] = {
221856,
},
["Quest Return Conversation"] = {
221858,
},
["Sombras Cristalinas"] = {
221862,
},
["Fragmento Espiritual"] = {
221878,
},
["Fixar Sombras Revolventes"] = {
221877,
},
["Conversation: B"] = {
221881,
},
["Sopro de Thal'kiel"] = {
221882,
},
["Braços Cruzados"] = {
221884,
},
["Clear Rogue Vault Quest"] = {
221896,
},
["Chegada Imperial"] = {
221898,
},
["Cancel Ride Aura"] = {
221899,
221905,
},
["Censo Demográfico da Barra dos Tempos Idos"] = {
221904,
},
["Conversation: Paladin Appears"] = {
221910,
},
["Super Pré-lançamento Sagrado"] = {
221911,
},
["Rakeesh Provoca Velen"] = {
221995,
},
["Cosmetic - Moonwell Visual State"] = {
221996,
},
["Contendo a Tempestade"] = {
221999,
222000,
},
["Bufa"] = {
222002,
222011,
},
["Icor Pesadelar"] = {
222027,
},
["Pegar Carregamento"] = {
222033,
},
["Dark Shielding Prevention Aura"] = {
222034,
},
["Frenesi da Rainha"] = {
222038,
},
["Furtividade de Aprendiz"] = {
222044,
},
["Ovo de Aranha"] = {
222045,
222047,
1216760,
1216762,
1216763,
},
["Solicitar Potencialização"] = {
222048,
},
["Ferido com Queimadura Vil"] = {
222051,
},
["Santificar Solo"] = {
222053,
233797,
234687,
},
["Corra!"] = {
222054,
246541,
},
["Explosion Ping"] = {
222056,
},
["Andarilha da Teia"] = {
222063,
},
["Flag I"] = {
222064,
},
["Flag J"] = {
222067,
},
["Zabra Gatta"] = {
222071,
},
["Felweaver Cosmetics"] = {
222073,
},
["Esperando"] = {
222077,
222093,
250549,
255159,
255160,
286129,
289603,
299579,
299582,
299675,
302680,
308559,
310814,
310843,
310844,
312032,
312033,
312035,
326416,
410543,
418803,
431816,
442811,
446913,
446915,
449822,
449832,
449913,
451458,
1252862,
},
["Alonso Faol"] = {
222094,
222095,
},
["O jogador está em combate"] = {
222097,
},
["Semente das Chamas"] = {
423261,
424978,
425403,
},
["Bônus de Respiração Subaquática"] = {
222105,
},
["Bônus de Andar sobre a Água"] = {
222106,
},
["Clarão do Paraíso"] = {
222109,
225992,
},
["Pólen Revigorante"] = {
252056,
},
["Nevoeiro do Pesadelo"] = {
222115,
},
["Well-Rested Tracking Aura"] = {
222119,
230389,
},
["Nevoeiro Terrível"] = {
222121,
223016,
},
["Abandon Quest - Dest Warlock - Scenario"] = {
222123,
},
["Aura do Piso - Sagrada"] = {
222127,
},
["Informações da AVIN"] = {
222129,
222132,
222147,
223309,
223310,
223360,
},
["Phase 2 Conversation"] = {
222130,
},
["Fenda Etérea"] = {
437960,
1245582,
1245586,
1245591,
1245596,
1245725,
},
["Phase 3 Conversation"] = {
222133,
},
["Phase 4 Conversation"] = {
222134,
},
["Resultado do Censo Demográfico da Barra dos Tempos Idos"] = {
222135,
},
["Evocar Elemental Naga Desvinculado"] = {
222139,
},
["Runa de Estado - Sagrada"] = {
222144,
},
["Pedir Evocação"] = {
222146,
},
["Cintiladomo - Sagrado"] = {
222158,
},
["Fel Dissolve In & Random Scale (90-120)"] = {
222159,
},
["Ke'lorin Desbloqueado"] = {
222160,
225691,
},
["Spawn Arcanist Ke'lorin Buff Trigger"] = {
222163,
},
["Membros Horrendos"] = {
222166,
},
["Batida Terrível"] = {
222168,
},
["Conversation: G"] = {
222170,
222767,
},
["Sussurro de Morte de Il'gynoth"] = {
222173,
},
["Morte Vinda das Sombras"] = {
222177,
},
["Delírio"] = {
233396,
},
["Kit de Substituição de Animação do Punho de Prata"] = {
222181,
},
["Bomba de Draco"] = {
222185,
},
["Convocar Legião de Diabretes"] = {
222186,
222188,
222195,
},
["Espinho"] = {
222199,
222213,
},
["Alívio do Anjo da Cura"] = {
222201,
},
["Efeito de Evocar Portal"] = {
222203,
},
["Marca de Thassarian"] = {
222204,
222205,
222226,
222245,
222308,
222313,
},
["Na Sala do Chefe"] = {
222210,
},
["Verificação Periódica do Tornado de Aço"] = {
222214,
},
["Que entre o Vraikal"] = {
222220,
},
["Impacto de Hargal"] = {
222221,
},
["Fertilizar"] = {
222433,
223104,
},
["Expelir"] = {
403270,
403427,
463247,
463248,
},
["Ah, Nau!"] = {
222228,
222232,
},
["Gerar Aniquilador Vil"] = {
222234,
},
["Navio em Chamas"] = {
222247,
},
["Ping Hurt Murlocs"] = {
222248,
},
["Telegruporte do Blingtron"] = {
222249,
},
["Rugido Desencorajador"] = {
222250,
342135,
},
["The Invasion of Niskara: Step 07 - Kil'jaeden Despawn"] = {
222254,
},
["Rocket Fishing Credit"] = {
222261,
},
["Determinação Lúgubre"] = {
222278,
},
["Presença Tranquila"] = {
222294,
},
["Completamente Pervertido"] = {
222302,
},
["Aurorita"] = {
222277,
},
["Chutar Ninho"] = {
222281,
269109,
367358,
367407,
367408,
367409,
},
["Mirando nos Olhos"] = {
222288,
},
["Ai! Meus Olhos!"] = {
222289,
},
["Evocar Ajudante Caranguejo"] = {
222290,
},
["7.0 - Class Hall - Tech Tree - Death Knight - WQ Nuke"] = {
222296,
},
["Anim Override - FlyAttackUnarmed -> AttackUnarmed"] = {
222297,
},
["Efeito Secundário da Polimorfia - Azsuna"] = {
222298,
},
["Aluneth Dungeon Whispers Two-Hour Timer"] = {
222299,
},
["Runófilo"] = {
222300,
},
["Que Saia o Vraikal"] = {
222303,
},
["Falar com Liadrin"] = {
222307,
},
["Aura Curta - Roxa"] = {
222309,
},
["Aniquilação Vil de O'ros"] = {
222310,
},
["Transformar em Guarda Demoníaca"] = {
222311,
},
["Conversation - DH - Chooser"] = {
222314,
},
["Largar o Machado de Helgar"] = {
222316,
},
["Harmonização com o Caos"] = {
222319,
},
["Teleporte: Meredil"] = {
222327,
},
["Velen Cura O'ros"] = {
222328,
},
["Desaparecer com o Machado"] = {
222332,
},
["Efeito Secundário da Polimorfia - Alta Montanha"] = {
222337,
},
["Efeito Secundário da Polimorfia - Val'sharah"] = {
222339,
},
["Cura da Voragem"] = {
222342,
},
["Golpe Murloc"] = {
222343,
},
["Efeito Secundário da Polimorfia - Trommheim"] = {
222344,
},
["Efeito Secundário da Polimorfia - Suramar"] = {
222347,
},
["Evocar Ovelha Volátil"] = {
222349,
222352,
},
["Evocar Kayn"] = {
222353,
},
["Selo de Corvoforte"] = {
222357,
222717,
},
["Fantasias Festivas"] = {
222360,
},
["Ovelha Negra?"] = {
222361,
},
["Último Salto de Hargal"] = {
222363,
},
["Bônus de Queda Lenta"] = {
222364,
},
["Evocar Koltirus Tecemorte"] = {
222366,
},
["Conjunto Terrafúria"] = {
222369,
},
["Juntar Veneno"] = {
222371,
222413,
222415,
222470,
},
["Desaparecer com os Cavalgantes"] = {
222373,
},
["Lothráxion: Corrente Vil"] = {
222376,
222377,
},
["Currency Increase - Feeding Shal'Aran"] = {
222380,
},
["Currency Increase - The Valewalker's Burden"] = {
222381,
},
["Currency Increase - Thalyssra's Abode"] = {
222383,
},
["Currency Increase - How It's Made: Arcwine"] = {
222384,
},
["Currency Increase - Make Your Mark"] = {
222385,
},
["Lentes das Marés"] = {
222386,
},
["Explodir Pedregulho"] = {
222388,
},
["7.0 - Class Hall - Tech Tree - Warlock - WQ Nuke"] = {
222391,
},
["Mordida Ácida"] = {
263863,
},
["Aluneth Dalaran Whispers (Voice)"] = {
222395,
},
["Evocar Bunny de Dalaran de Aluneth"] = {
222398,
},
["Pontapé Murloc"] = {
222400,
},
["Aluneth Dalaran Whispers Control"] = {
222401,
},
["Aluneth Dalaran Whispers Four-Hour Timer"] = {
222412,
},
["AI Cast - Gazing"] = {
222420,
},
["Aterrorizado!"] = {
325426,
371842,
406326,
1234800,
1236609,
1251885,
1265020,
1286549,
},
["Aluneth General  Whispers One-Hour Timer"] = {
222423,
},
["Portalizar"] = {
222425,
},
["Aluneth OOM Whispers (Voice)"] = {
222426,
},
["Evocar Bunny de SM de Aluneth"] = {
222427,
},
["Lançar Medo nos Trolls"] = {
222428,
},
["Aluneth Invis Whispers (Voice)"] = {
222430,
},
["Evocar Bunny de Invisibilidade de Aluneth"] = {
222431,
},
["Caminho Oculto"] = {
222432,
},
["Boost 2.0 [DeathKnight|Unholy] - On Scourge Strike with Festering Wounds"] = {
222434,
},
["7.0 - Class Hall - Tech Tree - Mage  - WQ Nuke"] = {
222436,
},
["Boost 2.0 [DeathKnight|Unholy] - Basic Combat - Festering Wounds / Scourge Strike - Watcher"] = {
222437,
},
["Evocar Crias"] = {
222445,
222449,
},
["Gerar Verme"] = {
222450,
},
["Pisada Amaciante"] = {
222467,
},
["ImmunePC"] = {
222468,
398697,
},
["Reflexo Sombrio"] = {
222485,
},
["Maremoto"] = {
222482,
222483,
},
["Talho Imundo"] = {
396325,
},
["Alertar Jogadores sobre o Maremoto"] = {
222486,
},
["Mentalidade de Matilha"] = {
222489,
222490,
222492,
392248,
452157,
472358,
},
["Fúria da Matilha"] = {
222495,
},
["Conversation: Freeing the Stranger"] = {
222497,
},
["Chacoalhar Sabre"] = {
222501,
412346,
},
["Clarões de Aço"] = {
222502,
222503,
},
["Chamado dos Mares"] = {
222504,
},
["Rakeesh Entra no Aniquilador"] = {
222505,
222506,
},
["Derramamento Volátil"] = {
222507,
222510,
},
["Frenesi Feral"] = {
222509,
274837,
274838,
412269,
412271,
412279,
},
["Enviar Efeito de Aparecimento de Ovelha"] = {
222516,
225670,
},
["Bênção do Ancião Purificado"] = {
222517,
},
["Bênção do Fogo-fátuo Purificado"] = {
222518,
},
["Bênção da Irmã Purificada"] = {
222519,
},
["Pré-carregar T-Rex da Fase de Missão Mundial"] = {
222521,
},
["Rakeesh Intro"] = {
222522,
},
["Evocar Olho Debilitante"] = {
222523,
},
["Gêiser Explosivo"] = {
222524,
222530,
},
["Teleporte de Recuperação de Il'gynoth"] = {
222531,
},
["Bruma Congelante"] = {
222532,
},
["Verificador de Classe"] = {
222534,
222613,
},
["Congelação"] = {
222536,
},
["Espalha-vileza"] = {
222554,
},
["Teleporte: Propriedade dos Lunastre"] = {
222545,
},
["Teleporte: Campo da Parada"] = {
222546,
},
["Teleporte: Tel'anor"] = {
222547,
},
["Teleporte: Guarda da Lua"] = {
222548,
},
["Teleporte: Sacrário da Ordem"] = {
222549,
229237,
},
["Teleporte: Castelo Almavil"] = {
222550,
},
["7.0 - Class Hall - Tech Tree - Paladin - WQ Nuke"] = {
222574,
},
["7.0 - Class Hall - Priest - Tech Tree - Prayer of Fortitude"] = {
222577,
},
["7.0 - Class Hall - Tech Tree - Warrior  - WQ Nuke"] = {
222579,
},
["7.0 - Class Hall - Tech Tree - Demon Hunter  - WQ Nuke"] = {
222580,
},
["Dádiva dos Guardiões"] = {
222583,
},
["5000% Ameaça"] = {
222584,
},
["10000% Ameaça"] = {
222585,
},
["Dar Cobertura Lançando Cura"] = {
222586,
},
["Dar Cobertura Lançando Rejuvenescer"] = {
222587,
},
["Substituição da Animação de Glaive"] = {
222589,
},
["Conjunto das Dez Tempestades"] = {
222590,
},
["Orbe de Essência"] = {
222591,
222592,
222597,
332191,
},
["Conjunto do Tempestário"] = {
222598,
},
["Revil Gerado"] = {
222599,
},
["Aluneth Food Whispers (Voice)"] = {
222601,
},
["Evocar Bunny de Comida de Aluneth"] = {
222602,
},
["O Quebraterra"] = {
222603,
},
["Criar Carregamento - Tropa - Druida - Anciente da Guerra"] = {
222606,
},
["Anciente da Guerra"] = {
222607,
},
["Construir Tropa - Anciente da Guerra"] = {
222608,
},
["Aluneth Spellsteal Whispers (Voice)"] = {
222609,
},
["Evocar Bunny de Roubar Feitiço de Aluneth"] = {
222610,
},
["Aluneth Portal Whispers (Voice)"] = {
222611,
},
["Evocar Bunny de Portal de Aluneth"] = {
222612,
},
["Conjunto Ciclone"] = {
222614,
},
["Botão Ligado"] = {
222616,
},
["Campeões de Ordem Aparecem"] = {
222618,
},
["Vanguarda Sanguínea"] = {
222619,
222621,
},
["Evocar Cavaleiro Sangrento (Esquerda 1)"] = {
222624,
},
["Bônus de Rolamento"] = {
222625,
},
["Evocar Cavaleiro Sangrento (Esquerda 2)"] = {
222626,
},
["Evocar Cavaleiro Sangrento (Direita 1)"] = {
222627,
},
["Evocar Cavaleiro Sangrento (Direita 2)"] = {
222628,
},
["Pira do Caos"] = {
222629,
222631,
},
["Martelo da Perdição Sinaliza os Guardas"] = {
222632,
},
["Credit Check"] = {
222633,
},
["Conjunto Cataclismo"] = {
222635,
},
["Doomhammer Capital Cities Aura"] = {
222638,
},
["Conjunto Rasga-céus"] = {
222639,
},
["Selecionador do Flautista Feiticeiro"] = {
222640,
},
["Patuá do Flautista Feiticeiro"] = {
228512,
},
["[DND]Threat"] = {
222642,
},
["Conjunto Quebraterra dos Heróis"] = {
222643,
},
["Vigor da Natureza"] = {
222644,
},
["Conjunto Quebramundo Valoroso"] = {
222645,
},
["Seguidor da Luz"] = {
222646,
},
["Conjunto de Nobambo da Conquista"] = {
222647,
},
["Virtudes da Luz"] = {
222648,
},
["Evocar Bunny Geral de Thal'kiel"] = {
222651,
},
["General Trigger 2 to Thal'kiel Bunny"] = {
222653,
},
["Conjunto de Thrall da Conquista"] = {
222654,
},
["Conjunto de Bruxa Glacial"] = {
222655,
},
["Combat Time Controller"] = {
222657,
222666,
223012,
},
["Masmorras da Thal'kiel - Tente Conversar"] = {
222659,
243585,
243586,
},
["Evocar Bunny de História de Thal'kiel"] = {
222660,
},
["Scythe of Elune Visual"] = {
222661,
},
["Bônus do Flautista Feiticeiro"] = {
222664,
},
["Consumir Loucura"] = {
222665,
},
["Combat Timeout"] = {
222668,
222669,
},
["Grouper Trigger"] = {
222684,
},
["Tur Patafúria"] = {
222696,
222697,
222752,
222762,
222763,
},
["Evocar Thalyssra"] = {
222712,
228697,
229263,
300640,
301778,
301781,
},
["Dream Conversation 1"] = {
222713,
},
["Dream Conversation 2"] = {
222714,
},
["Conspurcação"] = {
222719,
222725,
},
["Xavius Intro"] = {
222726,
},
["Plantar Árvore"] = {
418094,
},
["Prêmio de Honra"] = {
222730,
275379,
275473,
},
["Conversation - Azsuna Imp"] = {
222733,
},
["Conversation - Azsuna Voidwalker"] = {
222735,
},
["Conversation - Azsuna Succubus"] = {
222741,
},
["Aniquilador Vil AoEntrarEmCombate"] = {
222744,
},
["Conversation - Azsuna"] = {
222746,
},
["Morte de Rakeesh"] = {
222748,
},
["Conversa de Thal'kiel"] = {
222749,
222825,
222844,
222869,
222899,
222921,
},
["Portal: Templo Eterluz"] = {
222754,
},
["Conjunto do Traje Cenariano"] = {
222759,
},
["Vapores Pustulantes"] = {
222764,
},
["Conjunto do Traje Tempesfúria"] = {
222766,
},
["Ferimentos Mortais Terríveis"] = {
222771,
},
["Assustar Urso"] = {
222772,
},
["Visgo Carregado"] = {
222774,
222788,
},
["Rugido Pesadelar"] = {
222776,
},
["Conjunto do Traje da Gênese"] = {
222777,
},
["Retornar ao Templo Eterluz"] = {
222779,
},
["Traje Andassonho"] = {
222780,
},
["Conjunto de Malorne"] = {
222792,
},
["Ripostar Medonho"] = {
222794,
},
["Conversation - Azsuna Felguard"] = {
222800,
},
["Tabuleta, Vai!"] = {
222801,
},
["Rakeesh Foge"] = {
222803,
},
["Conversation - Azsuna Shivarra"] = {
222804,
},
["Rakeesh Morre"] = {
222805,
},
["Conversation - Azsuna Terrorguard"] = {
222806,
},
["Conversation - Azsuna Voidlord"] = {
222808,
},
["Conversation - Azsuna Observer"] = {
222811,
},
["Conjunto Nordrassil"] = {
222812,
},
["Conjunto Coração Trovejante"] = {
222815,
},
["Cosmetic Felstalker Eat"] = {
222818,
},
["Consumido pela Vileza"] = {
222819,
},
["Fagulha Capturado"] = {
222823,
},
["Dvalen Runaferro"] = {
222828,
},
["Cosmetic Brimstone"] = {
222830,
},
["Conjunto Andassonho dos Heróis"] = {
222831,
},
["Turbax Capturado"] = {
222832,
},
["Conversation - Highmountain Imp"] = {
222833,
},
["Conversation - Highmountain Voidwalker"] = {
222834,
},
["Conversation - Highmountain Succubus"] = {
222835,
},
["Conversation - Highmountain Felguard"] = {
222836,
},
["Conversation - Highmountain Shivarra"] = {
222837,
},
["Conversation - Highmountain Terrorguard"] = {
222838,
},
["Conversation - Highmountain Voidlord"] = {
222839,
},
["Conversation - Highmountain Observer"] = {
222840,
},
["Evocar Vulto de Akama"] = {
222841,
},
["Conversation - Highmountain"] = {
222843,
},
["Estalachico Capturado"] = {
222845,
},
["Labareda Capturada"] = {
222846,
},
["Tretínio Capturado"] = {
222847,
},
["Grudento Capturado"] = {
222848,
},
["Conversation: Finale"] = {
222849,
},
["Conversation - Stormheim Imp"] = {
222850,
},
["Dádiva do Catador"] = {
222854,
},
["Dádiva do Sedento de Mana"] = {
222855,
},
["Dádiva do Caçador de Sangue"] = {
222856,
},
["Disfaço Chique"] = {
222857,
},
["Cavaleiros da Morte Atordoados"] = {
222858,
},
["Conversation - Stormheim Voidwalker"] = {
222860,
},
["Conversation - Stormheim Succubus"] = {
222861,
},
["Conversation - Stormheim Felguard"] = {
222862,
},
["Conversation - Stormheim Shivarra"] = {
222864,
},
["Conversation - Stormheim Terrorguard"] = {
222865,
},
["Conversation - Stormheim Voidlord"] = {
222866,
},
["Conversation - Stormheim Observer"] = {
222867,
},
["Conversation - Stormheim"] = {
222868,
},
["_JKL - Healer Damage Me"] = {
222870,
},
["Disco"] = {
222874,
226635,
},
["Conjunto Noturcanto dos Valorosos"] = {
222878,
},
["Demossauro do Pesadelo"] = {
222879,
},
["Seta do Inferno"] = {
222880,
},
["Conversation - Val'sharah Imp"] = {
222882,
},
["Conversation - Val'sharah Voidwalker"] = {
222884,
},
["Conversation - Val'sharah Succubus"] = {
222885,
},
["Conversation - Val'sharah Felguard"] = {
222886,
},
["Conversation - Val'sharah Shivarra"] = {
222887,
},
["Conversation - Val'sharah Terrorguard"] = {
222888,
},
["Conversation - Val'sharah Voidlord"] = {
222890,
},
["Conversation - Val'sharah Observer"] = {
222893,
},
["Conversation - Val'sharah"] = {
222894,
},
["Conjunto de Malfurion da Conquista"] = {
222896,
},
["Conversation - Suramar Imp"] = {
222901,
},
["Menestrel Passivo"] = {
222904,
},
["Menestrel Periódico"] = {
222905,
},
["Rakeesh Entra em Combate"] = {
222908,
},
["Teleporte Senhor do Medo"] = {
222909,
222910,
},
["Conversation - Suramar Voidwalker"] = {
222911,
},
["Modificador de Escala 175%"] = {
309994,
},
["Treco de Arco-íris"] = {
222913,
},
["Conversation - Suramar Succubus"] = {
222914,
},
["Conversation - Suramar Felguard"] = {
222915,
},
["Conversation - Suramar Shivarra"] = {
222916,
},
["Conversation - Suramar Terrorguard"] = {
222917,
},
["Conversation - Suramar Voidlord"] = {
222918,
},
["Conversation - Suramar Observer"] = {
222919,
},
["Conversation - Suramar"] = {
222920,
},
["Conjunto de Runa Totem da Conquista"] = {
222922,
},
["Conjunto Tece-açoite"] = {
222923,
},
["Golpe Titânico"] = {
222926,
401248,
410240,
417339,
},
["Evocar Altruis, o Sofredor"] = {
222927,
},
["Dança da Morte"] = {
222928,
222952,
274442,
274443,
390713,
459567,
459572,
},
["Congelamento Instantâneo de Hodir"] = {
222933,
},
["A Change in Scenery"] = {
222937,
},
["Revis Capitão"] = {
222949,
},
["Velen e Rakeesh"] = {
222953,
},
["Advanced Telemancy Beacon 1 (Commons)"] = {
222959,
},
["Conjunto de Armadura do Espreita-gigantes"] = {
222960,
},
["Kill Credit: \"Leying Lines: 02\""] = {
222961,
},
["Kill Credit: \"Leying Lines: Moonwhisper Gulch\""] = {
222962,
},
["Kill Credit: \"Leying Lines: 05\""] = {
222963,
},
["Evocar Belath Aurolume"] = {
222965,
},
["Advanced Telemancy Beacon 2 (Bazaar)"] = {
222966,
},
["Advanced Telemancy Beacon 3 (Vigil)"] = {
222968,
},
["Conjunto de Armadura do Espreita-dragão"] = {
222969,
},
["Conjunto de Vestes do Atirador"] = {
222970,
},
["Armadura do Criptalante"] = {
222972,
},
["Conjunto de Armadura do Espreitador Demoníaco"] = {
222974,
},
["General Trigger 1 to Thal'kiel Bunny"] = {
222975,
228385,
},
["Conjunto de Armadura do Espreitador do Abismo"] = {
222976,
},
["Sinalizador de Telemancia Avançado"] = {
222982,
223070,
223078,
},
["Conjunto de Armadura do Espreita-gronns"] = {
222979,
},
["Conjunto de Equipamento de Batalha do Criptalante dos Heróis"] = {
222980,
},
["Conjunto de Equipamento de Batalha Espreitaflagelo dos Valorosos"] = {
222989,
},
["Conjunto de Equipamento de Batalha de Correventos da Conquista"] = {
222990,
},
["Conjunto de Perseguição de Correventos da Conquista"] = {
222991,
},
["Conjunto de Equipamento de Batalha do Caçador de Sangue Ahn'Kahar"] = {
222993,
},
["boneco de ade"] = {
222994,
},
["Colhendo Ventos"] = {
222998,
222999,
223000,
},
["Conversation: Gallywix"] = {
223001,
223003,
223004,
223080,
223081,
223083,
223085,
223086,
223087,
223088,
223090,
223092,
223096,
223097,
223099,
223103,
223105,
223106,
223123,
223124,
223125,
223127,
223128,
223129,
},
["Lótus Preto de Crescimento Lento"] = {
223002,
},
["Fatalmente Ferido"] = {
223008,
},
["Emboscada Ignóbil"] = {
223009,
223013,
223014,
223015,
223020,
223022,
223023,
223024,
223026,
223028,
223029,
},
["Envenenar Adaga"] = {
223010,
},
["Arroto Torpe"] = {
226976,
},
["Evocar Brotação Estranha"] = {
223019,
},
["Sob o Manto das Trevas: Aceitar Missão"] = {
223025,
},
["Pestilence Trigger"] = {
223032,
},
["The Imposter: The Old Barracks - Unshareable Personal Phase"] = {
223035,
},
["Rune Visual"] = {
223037,
320438,
320440,
320441,
320442,
376897,
376902,
376903,
376904,
},
["Jogadores Entram na Clareira da Lua"] = {
223040,
},
["Evocar Meryl"] = {
223042,
224331,
},
["Procurar por Dois Vargoths"] = {
223043,
},
["Cajado Vargoth Ativo"] = {
223044,
},
["Ping Meryl"] = {
223046,
},
["Vargoth and Vargoth Conversation"] = {
223053,
},
["Meryl Clonado"] = {
223059,
},
["Sussurrar para Jogadores"] = {
223063,
},
["A Pilhagem do Covil: Baú do Tesouro Saqueado"] = {
223095,
},
["Meryl Gerado"] = {
223102,
},
["Void Bunny"] = {
223113,
},
["Centelhas"] = {
223131,
384738,
1265002,
1265659,
1265660,
1265661,
1265662,
1265663,
1265664,
1265665,
1265666,
},
["Poder Colossal de Thorim"] = {
223135,
},
["Carinho de Mãe"] = {
223136,
223137,
},
["Morte do Senhor do Medo"] = {
223141,
},
["Esconder PNJs de 2ª Escolha"] = {
223142,
},
["Evocar Graddoc"] = {
223144,
225442,
225444,
},
["Estado do Caos Tênue"] = {
223145,
},
["Cosmetic Boss Intro Stance"] = {
223146,
},
["Margaux Fruit Stomp Start Conversation"] = {
223150,
},
["Questionar Libertino Stelleris"] = {
223151,
},
["Onda de Choque Poderosíssima"] = {
223155,
},
["Conjunto de Paramentos do Arcanista"] = {
223156,
},
["Cosmetic Fel Bolt"] = {
223157,
},
["Veículo de Montaria do Chefe"] = {
223162,
},
["Conjunto de Paramentos do Vento Etéreo"] = {
223168,
},
["Um Banquete de Jarl"] = {
223172,
223174,
},
["Jogo Justo"] = {
223176,
},
["Dádiva de Emeriss"] = {
223178,
},
["Dádiva de Lethon"] = {
223180,
},
["Dádiva de Taerar"] = {
223181,
},
["Cutilada da Glaive"] = {
223182,
},
["Conjunto de Paramentos de Fogofrio"] = {
223183,
},
["Corvo da Tempestade"] = {
223184,
223185,
},
["Conjunto de Paramentos dos Aldor"] = {
223186,
},
["Conjunto de Paramentos de Tirisfal"] = {
223187,
},
["Conjunto de Paramentos da Tormenta"] = {
223188,
},
["Conjunto de Trajes de Fogofrio dos Heróis"] = {
223189,
},
["Renascimento de O'ros"] = {
223190,
},
["Conjunto de Trajes do Kirin Tor dos Valorosos"] = {
223191,
},
["Conjunto de Paramentos de Hadggar da Conquista"] = {
223192,
},
["Conjunto de Paramentos do Andassol da Conquista"] = {
223194,
},
["Conjunto de Paramentos do Mago Sangrento"] = {
223195,
},
["Sem Guardas"] = {
223202,
},
["Time Stop Aura"] = {
223207,
},
["Efeito da Morte de O'ros"] = {
223208,
},
["Planted Dirt Mound 1 Tracking Aura"] = {
223211,
},
["Planted Dirt Mound 2 Tracking Aura"] = {
223212,
},
["Teleportar para a Fissura"] = {
223217,
223237,
225811,
},
["Cervejaria"] = {
223218,
},
["Abençoado"] = {
223220,
278680,
},
["Conjunto de Armadura do Mantenedor da Lei"] = {
223231,
},
["Conjunto de Armadura do Julgamento"] = {
223238,
},
["Armadura da Redenção"] = {
223247,
},
["Conjunto do Justicar"] = {
223252,
},
["Conjunto da Forja de Cristal"] = {
223255,
},
["Conjunto do Arauto da Luz"] = {
223262,
},
["Conjunto da Redenção dos Heróis"] = {
223263,
},
["Efeito de Coluna do Portal para Suramar"] = {
223264,
225997,
},
["Conjunto da Égide dos Valorosos"] = {
223265,
},
["Conjunto de Turalyon da Conquista"] = {
223266,
},
["Conjunto de Liadrin da Conquista"] = {
223267,
},
["Conjunto do Devoto da Luz"] = {
223268,
},
["Desenho Rúnico: Arcano 01"] = {
223278,
},
["Desenho Rúnico: Arcano 02"] = {
223279,
},
["Desenho Rúnico: Arcano 03"] = {
223280,
},
["Desenho Rúnico: Arcano 04"] = {
223281,
},
["Desenho Rúnico: Fogo 01"] = {
223282,
},
["Desenho Rúnico: Fogo 02"] = {
223283,
},
["Desenho Rúnico: Fogo 03"] = {
223284,
},
["Desenho Rúnico: Fogo 04"] = {
223285,
},
["Desenho Rúnico: Gelo 01"] = {
223286,
},
["Desenho Rúnico: Gelo 02"] = {
223287,
},
["Desenho Rúnico: Gelo 03"] = {
223288,
},
["Desenho Rúnico: Gelo 04"] = {
223289,
},
["Lâmina de Beliscanela"] = {
223290,
},
["Encontrar Osso"] = {
223305,
},
["Conceder Fé"] = {
343618,
},
["Lerdeza Ilusória"] = {
223311,
},
["Cutilada Meteórica"] = {
359812,
360378,
},
["O Exército Illidari: Shivarra - Sacrificando Sevis Flameluz 03"] = {
223315,
},
["Absorvendo Essência"] = {
223322,
223451,
404157,
404219,
404221,
},
["Ativar Pilar de Sondagem do Norte"] = {
223324,
},
["Ativar Pilar de Sondagem do Oeste"] = {
223325,
},
["Ativar Pilar de Sondagem do Leste"] = {
223326,
},
["Ativar Pilar de Sondagem do Sul"] = {
223327,
},
["Impacto da Glaive"] = {
242780,
250913,
},
["Atualização Noctívoro Famélico"] = {
223334,
263159,
},
["Convidado de Odyn"] = {
223335,
},
["Boneco Consumir Fruta"] = {
223340,
},
["Launch Return Quest"] = {
223342,
},
["Fruta em Mãos"] = {
223343,
},
["Caneta Encantada Periódica"] = {
223345,
},
["Caneta Encantada Passiva"] = {
223346,
},
["Curado"] = {
223347,
},
["Evoca Bolha para Vashj'ir"] = {
223348,
},
["Determine o Local Destino da Bolha"] = {
223353,
},
["Bile Gosmenta"] = {
223357,
223361,
},
["Evocar Sinalizador de Hadggar"] = {
223356,
},
["Evoca Bolha de Erunak para Vashj'ir"] = {
223369,
},
["Transformar Lente de Teleporte"] = {
223370,
},
["Planted Dirt Random Plant 1 Aura"] = {
223375,
223453,
},
["Planted Dirt Random Plant 2 Aura"] = {
223376,
223454,
},
["Planted Dirt Random Plant 3 Aura"] = {
223377,
223456,
},
["Planted Dirt Random Plant 4 Aura"] = {
223378,
223457,
},
["Planted Dirt Random Plant 5 Aura"] = {
223379,
223458,
},
["Planted Dirt Random Plant 6 Aura"] = {
223380,
223459,
},
["Ira Terrível"] = {
334128,
},
["Planted Dirt Random Plant 7 Aura"] = {
223382,
223460,
},
["Planted Dirt Rare  Plant 8 Aura"] = {
223383,
223461,
},
["Planted Dirt Rare  Plant 9 Aura"] = {
223384,
223462,
},
["Planted Dirt Rare  Plant 10 Aura"] = {
223385,
},
["Pétala Sangrenta Maculada"] = {
223400,
},
["Marcar Todos"] = {
223405,
},
["7.0 Artifacts - 2nd and 3rd Artifact Failsafe"] = {
223406,
},
["Energia do Pesadelo"] = {
223408,
223410,
223482,
224200,
},
["Cosmetic Nightmare Shadowy Appearance"] = {
223416,
},
["Evocar Espírito Medonho"] = {
223417,
},
["Prato de Banquete"] = {
223418,
},
["Investida Medonha"] = {
223419,
223504,
242326,
242328,
242329,
242330,
},
["Batida Estrondeante"] = {
223420,
},
["Rastro de Sangue"] = {
223426,
223520,
224067,
224070,
249259,
249264,
1284567,
},
["Salto Fulgurante"] = {
1298300,
1298301,
},
["Conjunto de Vestimenta da Profecia"] = {
223436,
},
["Celebrado Demais"] = {
223439,
},
["Conjunto de Vestimenta da Transcendência"] = {
223448,
},
["Vestimenta da Fé"] = {
223449,
},
["Helya Conversation - Post Helheim for Fury Warriors"] = {
223464,
},
["Conjunto Encarnado"] = {
223465,
},
["Conjunto do Avatar"] = {
223466,
},
["Conjunto da Absolvição"] = {
223467,
},
["Conjunto da Fé"] = {
223468,
},
["Conjunto da Santificação"] = {
223469,
},
["Conjunto da Conquista de Velen"] = {
223470,
},
["Conjunto da Conquista de Zabra"] = {
223471,
},
["Conjunto do Acólito Carmesim"] = {
223472,
},
["Prestar Respeito"] = {
223475,
251372,
1293465,
1300043,
1300054,
},
["Conjunto de Armadura do Matador Noturno"] = {
223477,
},
["Erguer a Caneca"] = {
223478,
},
["Insultar"] = {
223479,
225659,
1217479,
},
["Conjunto de Armadura Dentessangue"] = {
223480,
},
["Conjunto de Armadura Ceifa-ossos"] = {
223481,
},
["Conjunto de Aço Etéreo"] = {
223483,
},
["Conjunto do Manto da Morte"] = {
223484,
},
["Conjunto de Armadura do Matador"] = {
223485,
},
["Conjunto de Equipamento de Batalha Ceifa-ossos dos Heróis"] = {
223486,
},
["Conjunto de Equipamento de Batalha Deimogume dos Valorosos"] = {
223487,
},
["Totem de Queda de Vento"] = {
223491,
},
["Conjunto de Equipamento de Batalha de VanCleef da Conquista"] = {
223492,
},
["Atiesh para Hadggar"] = {
223494,
},
["Conjunto de Equipamento de Batalha de Garona da Conquista"] = {
223495,
},
["Conjunto do Equipamento de Batalha da Umbralâmina"] = {
223496,
},
["Evocar Grifo de Hadggar"] = {
223501,
},
["Panfleto"] = {
223505,
241997,
},
["Impacto Medonho"] = {
223506,
},
["Ídolo Socalesk"] = {
223507,
},
["IAAD"] = {
223508,
224003,
},
["Fogo-fátuo"] = {
223509,
223510,
276240,
1265882,
},
["Rastejo Lodoso"] = {
223511,
},
["Espalhar Corrupção"] = {
223519,
},
["Druid Order Hall Plant Plot 1 Looted"] = {
223523,
},
["Oreth, o Sórdido - Nível 3"] = {
223524,
},
["Mestre de Cerco Aedrin - Nível 3"] = {
223525,
},
["Guardião Thor'el - Nível 3"] = {
223526,
},
["Mal'Dreth, o Corruptor - Nível 3"] = {
223527,
},
["Cadraeus - Nível 3"] = {
223529,
},
["Boticário Faldren - Nível 3"] = {
223530,
},
["Magíster Phaedris - Nível 3"] = {
223531,
},
["Tenente Strathmar - Nível 3"] = {
223532,
},
["Hertha Grimdottir - Nível 3"] = {
223533,
},
["Shal'an - Nível 3"] = {
223534,
},
["Demon Hunter Start"] = {
223536,
},
["Espalhando Pesadelo"] = {
223541,
},
["Druid Order Hall Plant Plot 2 Looted"] = {
223542,
},
["Fúria dos Vraikalen"] = {
223543,
},
["Conjunto de Traje Vilcórdio"] = {
223544,
},
["Castelo Corvo Negro Hora do Dia"] = {
223545,
},
["Conjunto de Traje da Nêmesis"] = {
223546,
},
["Conjunto de Vestuário do Arauto da Ruína"] = {
223547,
},
["Traje Coração Pestilento"] = {
223548,
},
["Arremessar Chamarcana"] = {
223556,
},
["Conjunto de Traje do Coração Vazio"] = {
223550,
},
["Conjunto de Traje do Corruptor"] = {
223551,
},
["Conjunto de Traje Maléfico"] = {
223552,
},
["Conjunto de Indumentária do Coração Pestilento dos Heróis"] = {
223553,
},
["Conjunto de Traje Mortífero dos Valorosos"] = {
223554,
},
["Conjunto de Paramentos de Kel'Thuzad da Conquista"] = {
223555,
},
["Conjunto de Paramentos de Gul'dan da Conquista"] = {
223558,
},
["Conjunto de Paramentos do Covil Sombrio"] = {
223560,
},
["Libertar Kayn e Altruis: Novo"] = {
223563,
},
["Quebra Nozes"] = {
223564,
},
["Torch TEST"] = {
223566,
},
["Conjurar Frasco de Chamarcana"] = {
223570,
},
["Elekk de Guerra Cruel"] = {
279150,
},
["Finna, Falange Pessoal"] = {
223580,
},
["Cultivando Cogumelo"] = {
223581,
},
["Finna Bjornsdottir Evocada Recentemente"] = {
223583,
},
["Presença Fenecida"] = {
223599,
},
["Adicionar Livro: Kobold A"] = {
223604,
},
["Adicionar Livro: Kobold B"] = {
223605,
},
["Adicionar Livro: Kobold C"] = {
223606,
},
["Adicionar Livro: Skrog A"] = {
223607,
},
["Adicionar Livro: Skrog B"] = {
223608,
},
["Adicionar Livro: Skrog C"] = {
223609,
},
["Adicionar Livro: Dragão A"] = {
223610,
},
["Adicionar Livro: Dragão B"] = {
223611,
},
["Adicionar Livro: Dragão C"] = {
223612,
},
["Corromper"] = {
223620,
250623,
252250,
252255,
252256,
252257,
252310,
259032,
419144,
421922,
},
["Escudo da Legião"] = {
223626,
},
["Efeito de Aparecimento de Constructo Arcano"] = {
223629,
},
["Lançar Lírio d'Água Hipnótico"] = {
223631,
},
["Lightbound Object Crash Visual"] = {
223638,
},
["Globo de Vileza"] = {
223640,
223644,
223645,
},
["Impulso Gosmento"] = {
223671,
},
["Encalhando"] = {
223656,
223663,
},
["Detenha Gul'dan: Aceitar Missão"] = {
223661,
},
["Lançamento Reverso: Revelar"] = {
223672,
},
["Cancel Holy Wrath"] = {
223683,
},
["Cancel Arcane Bar"] = {
223684,
},
["Ping Harbor Citizens"] = {
223696,
},
["Existência Fenecida"] = {
223698,
223702,
},
["Conjunto do Equipamento de Batalha do Poder"] = {
223700,
},
["Cutilada Repulsiva"] = {
223704,
324323,
},
["Conjunto do Equipamento de Batalha da Ira"] = {
223705,
},
["Manastilha Instável"] = {
223707,
},
["Conjunto do Equipamento de Guerra do Conquistador"] = {
223709,
},
["Visgo Estourando"] = {
223710,
223714,
223716,
},
["Equipamento de Batalha Couraçado"] = {
223711,
},
["Conjunto de Armadura do Armipotente"] = {
223717,
},
["Death Cosmetic State"] = {
223721,
},
["Arrebenta Membros"] = {
223731,
},
["Cosmetic - Carrying Basket 1"] = {
223738,
},
["Conjunto de Armadura do Destruidor"] = {
223739,
},
["Cosmetic - Carrying Basket 2"] = {
223741,
},
["Conjunto do Massacre"] = {
223743,
},
["Evocar Trôpego Fenecido"] = {
223744,
},
["Conjunto Couraçado dos Heróis"] = {
223746,
},
["Conjunto do Quebra-cerco dos Valorosos"] = {
223749,
},
["Tremer Câmera Terremoto 3s"] = {
223751,
},
["Conjunto da Conquista dos Wrynn"] = {
223752,
},
["Conjunto da Conquista de Grito Infernal"] = {
223759,
},
["Conjunto do Senhor Ymarjar"] = {
223760,
},
["Dano Aumentado"] = {
223761,
},
["Boost 2.0 [All] - Check For Pet"] = {
223763,
},
["Conjunto da Vestimenta Enigmática"] = {
223765,
},
["Boost 2.0 [All] - Check For Poison"] = {
223767,
},
["Jogar Cocô"] = {
223769,
},
["Conjunto do Equipamento de Batalha do Vingador"] = {
223770,
},
["Conjunto dos Paramentos do Oráculo"] = {
223771,
},
["Abraço do Causamortis"] = {
223772,
},
["Em um Livro"] = {
223773,
223774,
},
["Detonação de Armadilha Arcana"] = {
223786,
232990,
},
["Pensamentos Sombrios"] = {
223802,
223994,
1240388,
},
["Ataques da Legião"] = {
223803,
224043,
},
["Fenda Dimensional Avançado"] = {
223806,
223807,
223808,
223809,
223810,
223811,
223812,
},
["Quest Credit: Legion Attacks"] = {
223813,
},
["Desígnio Divino"] = {
223817,
408459,
},
["Acalmar Raposa"] = {
223825,
},
["Ramo de Arcan'dor"] = {
223827,
223845,
223871,
},
["Tracking Quest - Stormheim Teleport"] = {
223834,
},
["Tracking Quest - Azsuna Teleport"] = {
223835,
},
["Tracking Quest - Val'sharah  Teleport"] = {
223836,
},
["Tracking Quest - Suramar Teleport"] = {
223837,
},
["Projeto de Arqueologia"] = {
223844,
223846,
223848,
223849,
223850,
223851,
223852,
223853,
223854,
223855,
223856,
223857,
223858,
},
["Fenecido Enfeitiçado Avançado"] = {
223847,
},
["Withered Guardian Aura Timer Advanced"] = {
223862,
},
["Azuregos Evocado"] = {
223863,
},
["Azuregos Summoned Cancel"] = {
223864,
},
["Evocar Espreitador"] = {
223867,
},
["Summon Stalker Cosmetic Aura"] = {
223870,
},
["Chamar Assassinos"] = {
223924,
223925,
223926,
},
["Transformar-se em Aliado"] = {
223892,
223943,
},
["Entregar-se às Trevas"] = {
223898,
},
["Disfarce Ilusório"] = {
223901,
223931,
},
["Canalização de Azuregos"] = {
223908,
},
["Mente Frágil"] = {
223915,
},
["Aura da Caveira do Andarilho Manari"] = {
223917,
},
["Totem Corrompido"] = {
223918,
},
["Ritual de Fatalidade"] = {
1223521,
1224070,
},
["Luz da Caverna"] = {
223928,
228548,
228557,
1301271,
1301279,
1303724,
1315029,
1315030,
1315031,
},
["Dissolver Alma"] = {
223932,
},
["Alianças Oscilantes"] = {
223934,
},
["Aliado das Trevas"] = {
223935,
},
["Trilliax Dead Cosmetic"] = {
223945,
},
["Golpe na Jugular"] = {
223948,
},
["Consome Alma"] = {
223949,
},
["Intro Convo"] = {
223950,
},
["Erupção Lodosa"] = {
223955,
223958,
},
["Voar para Áquerus"] = {
223962,
},
["Kill Credit: \"The Fox and the Hound, Part 2, Defend Fox\""] = {
223969,
},
["Kill Credit: \"The Fox and the Hound, Part 2, Confront Fox Starter\""] = {
223970,
},
["Impulso do Caçador"] = {
223971,
247145,
},
["[DND] Resume Step Pointer"] = {
223973,
},
["Olhar dos Condenados"] = {
223974,
},
["Colocar"] = {
223976,
350465,
369950,
372016,
374799,
374806,
374809,
397573,
398435,
398655,
398656,
398657,
398658,
399325,
400500,
400502,
403918,
406583,
406586,
423519,
436098,
},
["Cosmetic - Reading Book"] = {
223977,
417397,
425593,
435565,
441838,
448184,
450339,
1214683,
},
["Conjunto Flagelonato dos Heróis"] = {
223981,
},
["Conjunto com Runas Negras dos Valorosos"] = {
223982,
},
["Conjunto da Conquista de Thassarian"] = {
223983,
},
["Conjunto da Conquista de Koltirus"] = {
223984,
},
["Conjunto do Senhor do Flagelo"] = {
223986,
},
["Conjunto de Placa Magma"] = {
223988,
},
["Conjunto de Necroplacas de Elemêntio"] = {
223989,
},
["Conjunto de Osteoplacas Necróticas"] = {
223990,
},
["Ameaça 1 - 15 Metros"] = {
223991,
},
["Conjunto da Catacumba Perdida"] = {
223992,
},
["All-Consuming Maw Set"] = {
223993,
},
["Conjunto do Medo Ciclópico"] = {
223995,
},
["Conversation: Quest Complete"] = {
224002,
231268,
},
["Ameaça 1 - 40 Metros"] = {
224006,
},
["Conjunto da Garça Vermelha"] = {
224011,
},
["Conjunto Encanta-fogo"] = {
224012,
},
["Evocar Corressol"] = {
224013,
},
["Conjunto dos Sete Selos Sagrados"] = {
224014,
},
["Animkit - Kneel and Pet"] = {
224016,
},
["Conjunto do Olhar Lúgubre"] = {
224017,
},
["Olho do Furacão"] = {
224019,
},
["Demon Hunter Tier 19"] = {
224022,
},
["Virinya Desbloqueada"] = {
224027,
225693,
},
["Spawn Tempomancer Virinya Buff Trigger"] = {
224029,
},
["Graça da Tempomante"] = {
224030,
},
["100% de Redução de Dano"] = {
224031,
},
["Temporizador de Transformação"] = {
224032,
},
["Ovin Desbloqueado"] = {
224045,
225696,
},
["Spawn Flameweaver Ovin Buff Trigger"] = {
224046,
},
["Broto"] = {
224050,
},
["Submersão de Krosus"] = {
224051,
},
["Cosmetic - Warden Cave Light (Scale x0.15)"] = {
224052,
},
["Cosmetic - Warden Orange Cave Light (Scale x0.50)"] = {
224054,
},
["Sanha do Demossauro"] = {
224060,
224061,
},
["Saquear Cadáver"] = {
224063,
},
["Quebramundo dos Valorosos"] = {
224068,
},
["Luz de Vela"] = {
224071,
449487,
464059,
},
["Mordida do Demossauro"] = {
224074,
},
["Eliminar Inseto"] = {
224083,
},
["Exterminar Inseto"] = {
224084,
},
["Devastação Mental"] = {
316711,
316713,
},
["Objeto Envolto em Luz Avistado"] = {
224097,
},
["Poder dos Cavaleiros"] = {
224099,
224100,
224101,
224104,
},
["Velen deita Rakeesh"] = {
224102,
},
["Clareza de Visão"] = {
224106,
},
["Fazer desaparecer fase pessoal imediatamente - Bruxo - Castro das Flechas"] = {
224110,
},
["Palito de Salsichão"] = {
224113,
369912,
},
["Estabelecendo Aura de Estouro de Raios"] = {
224117,
},
["Controle de Estouro de Raios"] = {
224118,
},
["Sopro Meridional"] = {
224120,
},
["Aura de Estouro de Raios"] = {
224121,
},
["Gume Gélido"] = {
247240,
},
["Estouro Vermelho"] = {
224129,
},
["Pergaminhos, Signos e os Costumes dos Filhos da Noite"] = {
224130,
},
["Cosmetic Watering"] = {
224131,
},
["Amarrunas Pervertidas"] = {
224132,
},
["Aura Feral"] = {
224134,
224581,
224587,
224597,
224628,
224636,
},
["Brumas Errantes"] = {
224141,
224142,
},
["Caçada Rápida"] = {
224143,
},
["Fazer desaparecer fase pessoal imediatamente - Mago de Gelo"] = {
224152,
},
["Informar Rota de Voo"] = {
224156,
},
["Absorvendo Poder"] = {
224159,
224360,
},
["Manassabre Curioso Desbloqueado"] = {
224163,
225698,
},
["Briga de Gorjala"] = {
224165,
224167,
},
["Ping Palanquin"] = {
224168,
},
["Infusão do Mestre da Caça"] = {
224170,
224172,
224173,
},
["Correr Desembestado"] = {
224176,
},
["Fazer desaparecer fase pessoal imediatamente - Paladino Sagrado"] = {
224180,
},
["Launch Quest - A Forgotten Enemy"] = {
224183,
224220,
},
["Launch Quest - Eyes of the Dragon"] = {
224184,
224221,
},
["Reserva da Recrutadora Gelarra"] = {
224185,
},
["Transladação"] = {
224186,
224187,
},
["Maestria Meridional"] = {
224189,
224565,
},
["Supressão de geração de carregamento de tropas"] = {
224190,
},
["Lançador de Legado dos Cristacorvo"] = {
224191,
},
["Mariposa"] = {
224192,
},
["Serpente das Nuvens"] = {
224195,
},
["Água-viva"] = {
224198,
271669,
299587,
299613,
},
["Gatinho de Mana"] = {
224202,
261366,
261367,
261368,
261369,
},
["Espírito da Estrada Onírica"] = {
224203,
224207,
},
["Peixe"] = {
224208,
},
["Bênção da Incineração"] = {
224210,
},
["Launch Quest - Harnessing the Holy Fire"] = {
224212,
},
["Launch Quest - Unleashing Judgement"] = {
224213,
},
["Launch Quest - The Nexus Vault"] = {
224215,
224224,
},
["Launch Quest - Harnessing the Arcane"] = {
224222,
},
["Launch Quest - Arcane Unleashed"] = {
224223,
},
["Bênção da Montanha"] = {
224226,
},
["Bênção da Rapidez"] = {
224228,
},
["Lançamento de Talfurion"] = {
224231,
},
["Vineyard Minigame Tracking Aura"] = {
224237,
},
["Remove Stack of Vineyard Minigame Tracking Aura"] = {
224238,
},
["7.0 Order Campaign - Dalaran Aura"] = {
224240,
},
["Fissuras da Sombra"] = {
224241,
},
["Volte ao Martelo Vil: Asha Corvocanto 02 - Evocar"] = {
224244,
},
["Tracking the Enemy A"] = {
224245,
},
["Evocar Danica, a Recuperadora"] = {
224250,
},
["Tracking the Enemy B"] = {
224251,
},
["Tracking the Enemy C"] = {
224252,
},
["Cosmetic: Arcane Barrage Impact"] = {
224254,
},
["Volte ao Martelo Vil: Aceitar Missão 01"] = {
224255,
},
["Ativação do Golem"] = {
224256,
},
["Chumbo Grosso"] = {
224265,
294864,
456630,
456634,
456689,
},
["Celestial"] = {
224270,
224271,
224272,
},
["Kill Credit: Meet Khadgar in Karazhan"] = {
224275,
},
["Demônios da Treva"] = {
224277,
},
["Cosmetic Dissolve - Farthing"] = {
224283,
},
["Volte à Câmara das Sombras: Valira Sanguinar 02 - Evocar"] = {
224286,
},
["Volte à Câmara das Sombras: Aceitar Missão 01"] = {
224288,
},
["Abandon Quest - Priest - Light and Void"] = {
224295,
},
["Energia Noturna"] = {
224299,
224303,
},
["Totem Inacabado"] = {
228494,
},
["Rota do Táxi"] = {
224318,
308187,
323773,
},
["Imp Summons"] = {
224319,
},
["Escudada!"] = {
224324,
},
["Cosmetic Arc Well Look"] = {
224325,
},
["Evocar Arquidruida Hamuul Runa Totem"] = {
224335,
},
["Ping de Meryl"] = {
224337,
},
["Evocar Acólito"] = {
224338,
},
["Evocar Sacerdote Encapuzado"] = {
224339,
},
["Energizar Vigia Crepuscular"] = {
224348,
},
["Chamada de Habilidade de Lacaio Mordomo 02"] = {
224355,
},
["Cancel Nights"] = {
224357,
},
["Pré-carregar aparência de fase pessoal de PxA"] = {
224367,
},
["Fazer desaparecer aparência de fase pessoal de PxA imediatamente"] = {
224368,
},
["Chamada de Habilidade de Lacaio Maníaco 01"] = {
224386,
},
["Aparência de Ulthalesh"] = {
224395,
224396,
224405,
224651,
224652,
224653,
228646,
},
["Conversation: TEST"] = {
224400,
},
["Buff Me - Warpwalking"] = {
224404,
},
["Sopa de Macarrão do Pé-de-remo"] = {
224406,
},
["Gramalost Grelhado e Caldeirada do Arcâneo"] = {
224407,
},
["Iscas de Peixe"] = {
224408,
},
["Almísken Moído na Palha de Milho"] = {
224409,
},
["Torrada com Pasta Picante e Levedura de Vinheiro"] = {
224410,
},
["Pão Frito de Queijo Individual"] = {
224411,
},
["Buff Me -  Leyline Mastery 01"] = {
224414,
},
["Buff Me -  Leyline Mastery 02"] = {
224415,
},
["Buff Me -  Leyline Mastery 03"] = {
224416,
},
["Buff Me -  Leyline Mastery 04"] = {
224417,
},
["Buff Me -  Leyline Mastery 05"] = {
224418,
},
["Buff Me -  Leyline Mastery 06"] = {
224419,
},
["Buff Me -  Leyline Mastery 07"] = {
224420,
},
["Buff Me -  Leyline Mastery 08"] = {
224421,
},
["Suprimir Runas Vantus"] = {
224422,
},
["Machado Ancestral"] = {
224426,
224427,
},
["Lâmina Ancestral"] = {
224428,
},
["Cosmetic Use Standing Loop"] = {
224439,
},
["Mudar de Facção"] = {
224443,
},
["Sorvendo"] = {
255725,
},
["Cuspindo Veneno"] = {
224464,
},
["Aura de Energia"] = {
224470,
},
["Aura de Energia nível 02"] = {
224472,
},
["Lâmina Arcana"] = {
262907,
262926,
},
["Teleportar para fora do Lago de Invérnia"] = {
224517,
},
["Ataque de Glaive"] = {
224518,
},
["Teleporte – LDT"] = {
224520,
},
["Ping Iron Defenders"] = {
224545,
},
["Worgen Conversation"] = {
224546,
},
["Marca Celestial"] = {
224560,
},
["Energizar Moreia de Mana"] = {
224562,
},
["Os Alfanjes do Terror"] = {
224571,
224582,
},
["Aviso de Aquecimento"] = {
224592,
},
["Arremetida Vil"] = {
224596,
},
["Glaive de Guerra L"] = {
224622,
224623,
},
["Pisada Repulsora"] = {
224646,
},
["Atualizar Títulos"] = {
224648,
},
["Astrólogo Filho da Noite vê planetas"] = {
224655,
},
["Chamado da Ninhada"] = {
224661,
438877,
438879,
438883,
},
["Veneno de Aranita Malévola"] = {
224663,
},
["Teleporte: Falanaar"] = {
224669,
},
["Teleporte: Lua Minguante"] = {
224670,
},
["Golpe de Martelo"] = {
224673,
},
["Teleporte: Vinhedo do Crepúsculo"] = {
224674,
},
["Ping Ranzana"] = {
224676,
},
["Cosmetic - Stun (Permanent - Head Swirl Only, Attached to Top of Head)"] = {
224686,
},
["Estouro Azul"] = {
224690,
},
["Estouro Verde"] = {
224691,
},
["Talho Súbito"] = {
224698,
},
["Lançar Refugo"] = {
224707,
224709,
},
["Estouro de Nascente de Lava"] = {
224710,
},
["Ping do Boneco de Ailen"] = {
224714,
},
["Investida da Cavalaria"] = {
224732,
},
["Bribe Arluin Credit/Mana Spend 2"] = {
224742,
},
["Analisar"] = {
261376,
261377,
},
["Fissura Meridional"] = {
224760,
224761,
233023,
233091,
233092,
},
["Ave de Rapina"] = {
224764,
},
["Proteção da Primeira Arcanista"] = {
224772,
},
["Chamado do Carrasco"] = {
224776,
224778,
224779,
},
["Ping Skeleton"] = {
224780,
},
["Saída de Kalecgos"] = {
224784,
},
["Daglop Riding Visual"] = {
224785,
},
["Recarga de Aura: Interrogado"] = {
224789,
},
["Brilho Arcano"] = {
224792,
},
["Estase do Coração da Luz"] = {
224793,
224802,
},
["Celestial Calf Passive"] = {
224796,
},
["Celestial Calf Periodic"] = {
224797,
},
["Sopro Astral"] = {
387401,
},
["Pela Horda!"] = {
251500,
261586,
264299,
289061,
425747,
472305,
},
["Cosmetic Nightborne Reading Book"] = {
224814,
},
["Pisada Furiosa"] = {
224817,
},
["Jato da Nascente"] = {
224820,
},
["Toque de Cristal Nível 1"] = {
224822,
},
["Campo de Contenção"] = {
224825,
224829,
332452,
347254,
366171,
366173,
366179,
373780,
373781,
373783,
373968,
1258595,
},
["Evocar Terra"] = {
224826,
},
["Buff Me - Ward of the First Arcanist"] = {
224828,
},
["Rastejantes de Teia"] = {
224833,
},
["Ritual do Carrasco"] = {
224834,
224835,
224844,
},
["Mana Orb Visual"] = {
224840,
},
["Graça do Mar"] = {
224841,
},
["Illidari Stand Summoned Demon Hunters: Teleport Visual"] = {
224843,
},
["Prisão Etérea"] = {
224851,
224853,
224855,
224872,
},
["Transformação do Raptor Elemental"] = {
224854,
428470,
},
["Shadowy Ghost Visual State, Blue"] = {
224864,
294848,
},
["Vasculhar o corpo"] = {
224870,
224876,
224883,
},
["Resplendor da Luz"] = {
251640,
251643,
252712,
252717,
},
["Teleporte para Un'goro"] = {
224877,
},
["Teleporte para o Penhasco do Trovão"] = {
224878,
},
["Teleporte para a Estrada Onírica Esmeralda"] = {
224879,
294044,
},
["Teleporte para a Serra Gris"] = {
224880,
},
["Canalizar Míssil Arcano"] = {
224885,
},
["Cutilada de Trol'kalar"] = {
224888,
},
["Teleporte de Un'goro para..."] = {
224889,
225589,
},
["Teleporte do Penhasco do Trovão para..."] = {
224891,
},
["Teleporte da Estrada Onírica Esmeralda para..."] = {
224893,
},
["Teleporte da Serra Gris para..."] = {
224894,
},
["Azgalor Intro Yell"] = {
224899,
},
["Torre Destruída 3"] = {
224905,
},
["Conversa da Chegada de Azgalor"] = {
224906,
},
["Enxame de Meteoros Vis"] = {
224908,
224912,
},
["Conversa do Combate com Azgalor"] = {
224909,
},
["Conversa de 25% de Azgalor"] = {
224910,
},
["Conversa da Morte de Azgalor"] = {
224911,
},
["Fila para a Cidade Murada"] = {
224915,
},
["Fila para o Santuário Arcano"] = {
224916,
},
["Fila para o Terraço do Imperador"] = {
224917,
},
["Fila para os Escoriodutos"] = {
224918,
},
["Fila para a Forja Negra"] = {
224919,
},
["Fila para o Guarnição de Ferro"] = {
224920,
},
["Fila para o Crisol do Mão Negra"] = {
224921,
},
["Fila para a Fenda do Inferno"] = {
224922,
},
["Fila para os Salões de Sangue"] = {
224923,
},
["Fila para o Bastião das Sombras"] = {
224924,
},
["Fila para a Ascensão do Destruidor"] = {
224925,
},
["Fila para o Portão Negro"] = {
224926,
},
["Evocar Xamã da Harmonia Telúrica"] = {
224927,
},
["Evocar Caçador de Cabeças da Lançanegra"] = {
224928,
},
["Il'gynoth Knockback Trigger"] = {
224929,
},
["Repulsão de Il'gynoth"] = {
224930,
},
["Evocar Illidan"] = {
224931,
224932,
226792,
},
["Montar em Costacoral"] = {
224935,
},
["Cristal de Poder Corrompido"] = {
224936,
},
["CHANGE FINAL WORLD TAB LOC TO 1220 Teleport from Ravencrest's Legacy"] = {
224940,
},
["À porta da morte"] = {
224941,
},
["Propósito da Legião"] = {
224944,
},
["Conversa no Fundo do Penhasco"] = {
224945,
},
["Passar para Conversa com Sylvana"] = {
224946,
},
["Estágio 2 Cena"] = {
224947,
},
["Conversa na Chegada do Portal"] = {
224948,
},
["Force Add Brain"] = {
224949,
},
["Conversa com Thrall sobre Toque de Cristal"] = {
224950,
},
["Conversa de Fim de Etapa"] = {
224951,
},
["Evocar Valentes do Penhasco do Trovão"] = {
224952,
},
["Evocar Patrulheiras Sombrias"] = {
224954,
},
["Canhões de Fogo do Inferno Periódicos 1"] = {
224956,
},
["Canhões de Fogo do Inferno Periódicos 2"] = {
224958,
},
["Canhões de Fogo do Inferno Periódicos 3"] = {
224960,
},
["Abismo Infinito"] = {
224976,
},
["Glaives"] = {
224980,
225197,
289465,
},
["Eco de Falanaar"] = {
224986,
224987,
},
["Fila para o Cenário do Arcâneo"] = {
224994,
},
["Estágio 3 Cena"] = {
224996,
224998,
},
["Arremesso de Aranha"] = {
452227,
},
["Aranha"] = {
225002,
225007,
225008,
225009,
225010,
225011,
225012,
225013,
225014,
225251,
},
["Conveses Interiores"] = {
225004,
},
["Aura de Hostilidade de Aluneth"] = {
225015,
},
["Voo para o Bosque Onírico"] = {
225016,
},
["Aranhas!"] = {
225017,
},
["Cristais de Vinculação de Aegwynn"] = {
225020,
225027,
225028,
225030,
},
["Posicionando Pergaminho Ancestral de Meitre"] = {
225023,
225025,
225026,
},
["Evocar Verstok"] = {
225029,
},
["Manter Evocação: Iadreth"] = {
225034,
},
["Mácula do Pesadelo"] = {
225048,
},
["Illidan Test Spell 01"] = {
225054,
},
["Explosão de Árvore"] = {
225058,
},
["Campeão: Marin Nublacuca"] = {
225061,
},
["Tempestárvore 1"] = {
225063,
},
["Tempestárvore 2"] = {
225064,
},
["Tempestárvore 3"] = {
225065,
},
["Aplicar Auras de Tempestárvore"] = {
225066,
},
["Infundir em Essência Vital"] = {
225068,
},
["Conversa de 75% de Krosus"] = {
225069,
},
["Conversa de 50% de Krosus"] = {
225070,
},
["Conversa de 25% de Krosus"] = {
225071,
},
["Aquecer Para Guerreiro de Prot Cenário de Aquisição"] = {
225072,
},
["Interface de jogador travado"] = {
225074,
},
["Branco Mental"] = {
225076,
},
["Campeão: Almirante de Frota Tethys"] = {
225077,
},
["Aquecer Para Guerreiro em Armas Cenário de Aquisição"] = {
225086,
},
["Campeão: Lorde Corvoforte"] = {
225088,
},
["Aura: Hodir sobe 1"] = {
225090,
},
["Abraço dos Aspectos"] = {
225092,
},
["Horde Aggro Area Trigger Large"] = {
225098,
},
["Alliance  Aggro Area Trigger Large"] = {
225099,
},
["Teleporte Vil"] = {
225103,
},
["Conversa da Morte de Krosus"] = {
225106,
},
["Conversa de Estágio 5 do Abismo"] = {
225109,
},
["Conversa de Tyrande"] = {
225111,
},
["Enviar Ping para Tyrande 0"] = {
225112,
},
["Pular do Alto até Val'Sharah"] = {
225114,
225115,
},
["Criar Conversa"] = {
225117,
226278,
228178,
228759,
},
["_JKL - SQL Reference"] = {
225121,
},
["Onda de Choque Cristalina"] = {
225716,
1233411,
1233416,
1243721,
1279371,
},
["Acelerando"] = {
225719,
278253,
},
["Bolo Delicioso!"] = {
225723,
231290,
},
["Revés Arcano"] = {
385343,
},
["Tranquilidade da Nascente da Noite"] = {
225724,
},
["Presciência"] = {
424293,
},
["Pacto Nefasto"] = {
225774,
},
["Entrar na Costa Partida da Horda"] = {
225143,
},
["Entra na Costa Partida"] = {
225144,
},
["Cena do Cliente Saída para a Costa Partida"] = {
225147,
},
["Tudo ou nada: Teleporte de Oculeth"] = {
225154,
},
["Aceitar Missão: Tudo ou nada"] = {
225159,
},
["Pular do Alto até Azsuna"] = {
225162,
225163,
},
["Evocar Cachorros de Fogo"] = {
225164,
225165,
225174,
225175,
},
["Erupção de Brasavil"] = {
225166,
225169,
225171,
},
["Evocar Senhor do Fogo"] = {
225172,
225178,
},
["Growing Egg Sac Cosmetic"] = {
225204,
225259,
},
["Ataque Implacável"] = {
225207,
225208,
},
["Abandon Quest - Grommash Pre-Launch"] = {
225209,
},
["Imunidade – Arcana"] = {
225210,
},
["Vehicle Boot Spell - Cancel Immunity"] = {
225211,
},
["Trigger Shadefruit Visual"] = {
225213,
},
["Trigger Purified Water Visual"] = {
225216,
},
["Trigger Night Lily Visual"] = {
225217,
},
["Tiro Múltiplo da Escuridão"] = {
225218,
},
["Pular do Alto até Trommheim"] = {
225219,
225220,
},
["Corte Perverso"] = {
225222,
},
["Foguetes!"] = {
225228,
225229,
},
["Pular do Alto até Suramar"] = {
225232,
225233,
},
["Conversa Final"] = {
225234,
225236,
225242,
277266,
},
["Conversa de 1ª Leva de Mortos"] = {
225239,
},
["Cutilada Turbinada"] = {
225240,
225241,
},
["Verificador de Suborno de Arluin"] = {
225244,
225245,
},
["Ativa Nodos de Linha do Meridiano próximos"] = {
225246,
},
["Verificador de Theryn Alimentado"] = {
225248,
},
["Explosão desencadeada ao libertar Aluneth"] = {
225253,
},
["AI Cast Mana Spend"] = {
225257,
},
["Evocar Aranita Venenosa"] = {
225260,
225261,
225262,
},
["AI Cast Mana Spend 2"] = {
225264,
},
["AI Cast Feed Theryn"] = {
225265,
},
["Canção das Chamas"] = {
1228226,
},
["Voluntary Vehicle Exit Spell - Cancel Immunity"] = {
225293,
},
["Cancel Aura: Collecting Energy"] = {
225299,
},
["Cena da Tumba do Bruxo"] = {
225301,
},
["Tumba de Sargeras: Queda do Teleporte de Volta"] = {
225303,
},
["Esforçando"] = {
225305,
},
["Talho Fundo"] = {
225309,
225310,
225312,
},
["Cosmetic - Chaos Portal"] = {
225314,
},
["Ensinar Nodos de Taxi da Águia"] = {
225315,
},
["Ira do Draco"] = {
225324,
225325,
},
["Mujico Capturado"] = {
225326,
},
["Mujico Atingido pelo Peixe"] = {
225327,
},
["Consolação na Luz"] = {
225328,
},
["Manter Evocação: Guardiã Thalyssra 01"] = {
225331,
},
["Evocar Guardiã Thalyssra 01"] = {
225332,
},
["Evocar Guardião Arluin 01"] = {
225333,
},
["Manter Evocação: Guardião Arluin 01"] = {
225334,
},
["Illidan Tempesfúria"] = {
225336,
},
["Arluin 01 Area Trigger"] = {
225337,
},
["Thalyssra 01 Area Trigger"] = {
225338,
},
["Safety in the Shadows"] = {
225339,
},
["Olhos cegos"] = {
225342,
},
["Cadáver Drenado"] = {
225345,
},
["Aura de Livro 1"] = {
225351,
},
["Aura de Livro 2"] = {
225352,
225353,
},
["Máximo de Rep da Guarda da Lua"] = {
225354,
},
["Aura de Eco 1"] = {
225359,
},
["Aura de Eco 2"] = {
225360,
225361,
},
["Halteres Drogbares - Rosca Bíceps"] = {
225363,
235911,
},
["Rastreador de Energia da Transformação em Pássaro Inicial"] = {
225364,
},
["Não é Possível Tontear"] = {
225367,
},
["Barrier Aura 1"] = {
225369,
},
["Barrier Aura 2"] = {
225370,
225371,
},
["Rastreador de Energia da Transformação em Pássaro"] = {
225375,
},
["Lançamento da Transformação em Aranha"] = {
225376,
},
["Estágio 02: Guardiões Correm para Porta"] = {
225377,
225378,
},
["Cuspir Sangue"] = {
225379,
225380,
225381,
225382,
225383,
225384,
225385,
},
["Lançamento da Transformação em Pássaro"] = {
225386,
},
["Rastreador de Energia da Transformação em Aranha"] = {
225387,
},
["Escudo Protetor"] = {
1226097,
},
["Luz Verde Vil"] = {
225392,
},
["Pulo do Alto - Estado do Veículo Concluído - JMC"] = {
225394,
},
["Posicionando..."] = {
225402,
},
["Piscar o Ping da Vítima"] = {
225403,
},
["Voto de Delas"] = {
225421,
},
["Pelúcia Mágica"] = {
225422,
},
["Levante-se, Paladino"] = {
225423,
225426,
},
["Localizar Alvo em Frenesi"] = {
225424,
},
["Frenesi Voraz"] = {
225425,
225509,
225511,
337045,
},
["Self-Stun + Visual"] = {
225431,
},
["Violent Winds Cosmetic"] = {
225437,
225438,
225439,
225441,
},
["Talho Selvagem"] = {
225466,
255931,
},
["Estado de Espera do Eco Temporal - Anel Arcanético"] = {
225471,
},
["Tudo em Chamas!"] = {
225479,
},
["Pergaminho Mágico"] = {
225480,
},
["Rasgo Atroz"] = {
225484,
427635,
446779,
},
["Aura de Exclusão de Alvo"] = {
225486,
},
["Livro Mágico"] = {
225491,
},
["Iniciar Cenário do Templo de Eluna"] = {
225492,
},
["Llorian Desbloqueado"] = {
225493,
227086,
},
["Estado de Espera do Eco Temporal - Feixes Delfúricos"] = {
225494,
},
["Artefato Saqueável"] = {
225496,
},
["Infusão Corrompida"] = {
225497,
225503,
},
["Pode Lançar Ritual Maligno"] = {
225498,
},
["Conversation - Warrior Havi Intro"] = {
225499,
},
["Cena do Cliente Ataque Demoníaco"] = {
225500,
225644,
226700,
226847,
},
["Cena das Balas de Canhão"] = {
225502,
},
["Cancel Wounds All Around"] = {
225504,
},
["Estado de Espera do Eco Temporal - Tormento Permeliativo"] = {
225507,
},
["Estado de Espera do Eco Temporal - Orbe das Épocas"] = {
225508,
},
["Tiro do Vigilante"] = {
225510,
},
["Céu Vil"] = {
225515,
},
["Glifo de Florescer Outonal"] = {
233059,
},
["Metamorfose Sanguínea"] = {
250451,
258080,
},
["Canalização de Pesadelo"] = {
225565,
},
["Evocação de Perscrutador do Frenesi"] = {
225566,
},
["Teleportal Lens Transform SMALL"] = {
225569,
},
["Perscrutador Envia Ping para Famélico"] = {
225570,
},
["Falha ao Evocar Ovelha"] = {
225572,
},
["Campeão: Thassarian"] = {
225575,
},
["Serra dos Ventos Risonhos"] = {
225576,
},
["Campeão: Nazgrim"] = {
225577,
},
["Beber da Nascente da Noite"] = {
225579,
},
["Campeão: Koltirus"] = {
225580,
},
["Cerva Tempestuosa: Abandonar"] = {
225581,
},
["Impedimento 04 do Portal para Suramar"] = {
225584,
},
["Campeão: Thoras Matatroll"] = {
225587,
},
["Alvo Prioritário"] = {
225591,
1242343,
},
["Teleportar para Espreitador da Horda"] = {
225594,
228798,
290400,
},
["Cadeira Mágica"] = {
225612,
},
["Ping de Saco de Ovos Ressequido"] = {
225618,
},
["Crédito de Bandeira: Aerodel"] = {
225625,
},
["Pedestal dos Cavaleiros da Morte"] = {
225626,
},
["Evocar Aerodel"] = {
225628,
},
["Posicionando P.E.M."] = {
225629,
},
["EMP Visual State"] = {
225630,
225631,
225632,
226022,
},
["Falar com Allari"] = {
225648,
},
["Black Rook Rumble - Teleport Out Gate"] = {
225651,
},
["Tesouro"] = {
225652,
257826,
},
["Saudações"] = {
225656,
461559,
},
["Ameaçar Gnomo"] = {
225658,
},
["Poder Heroico"] = {
225660,
1292058,
},
["Cancel Finale Cutscene"] = {
225661,
},
["Peluscante"] = {
225664,
},
["Impedimento 05 do Portal para Suramar"] = {
225666,
},
["Vuuuuush!"] = {
225668,
},
["Reverse Cast Roc Trigger (DEMON CREATOR)"] = {
225671,
},
["Impedimento 06 do Portal para Suramar"] = {
225674,
},
["Alimentar Filho da Noite Deplorável"] = {
225677,
225690,
},
["Marcador"] = {
225681,
229939,
278475,
345080,
423422,
423444,
423450,
423454,
},
["Contemple, uma Arma dos Anciões"] = {
225684,
},
["Nada Pra Ver Aqui"] = {
225685,
},
["Reação da Arma Druídica"] = {
225686,
},
["Bate-papo sobre a Foice"] = {
225689,
},
["Campeão: Alta-inquisidora Cristalba"] = {
225692,
},
["Claws of Ursoc Chat"] = {
225694,
},
["Bate-papo sobre as Presas de Ashamane"] = {
225695,
225709,
},
["Bate-papo sobre G'Hanir"] = {
225697,
225714,
},
["Campeão: Pançapodre"] = {
225701,
},
["Conter Demônio"] = {
225702,
},
["Campeão: Amal'thazad"] = {
225703,
},
["Campeão: Dárion Mograine"] = {
225705,
},
["Cosmetic - Imp Summon"] = {
225706,
},
["Bate-papo sobre as Garras de Ursoc"] = {
225707,
},
["Evocação de Favílius"] = {
225708,
},
["Estado de Espera do Eco Temporal - Estouro Confluente"] = {
225711,
},
["Estado de Espera do Eco Temporal - Singularidade Expansiva"] = {
225712,
},
["Ativar Coruja Guardiã"] = {
225728,
463466,
},
["Encantamento Arcano"] = {
225730,
},
["Bolha do Sapujo"] = {
225740,
},
["Remoção da Bolha do Sapujo"] = {
225741,
},
["Exit Portal Convo"] = {
225742,
},
["Portal da Legião Niskarano"] = {
225745,
},
["Teleportar para a Lança de Guerra"] = {
225747,
},
["Teleportar para Escudo Tonante"] = {
225748,
},
["Ansioso pela Batalha"] = {
225750,
225751,
},
["Passiva do Sapujo"] = {
225755,
},
["Localizar Alvo Sapujo"] = {
225756,
},
["Sapujo Alvejado"] = {
225757,
},
["Ysera Visuals"] = {
225758,
},
["Teleporte de Saída de Segurança"] = {
225759,
226060,
274682,
275024,
},
["Saída do Barril do Chifre de Ébano"] = {
225760,
},
["Matriz de Defesa Desbloqueada"] = {
225773,
225775,
},
["Dívida com o Diabo"] = {
225776,
},
["Worker Intro Ebonhorn Convo"] = {
225779,
},
["Fragmento Enfeitiçado"] = {
225780,
},
["Cosmetic Channel Visual"] = {
225783,
},
["Ally Attack 01"] = {
225785,
},
["Ally Attack 02"] = {
225786,
225789,
225791,
225793,
},
["Signo do Guerreiro"] = {
225787,
},
["Purificando"] = {
294449,
296278,
296292,
296315,
300203,
304911,
306608,
307733,
307885,
308210,
319184,
325356,
406549,
427848,
444171,
},
["Ally Attack 03"] = {
225792,
},
["O Chifre de Ébano Sai"] = {
225794,
},
["Pilares da Noite"] = {
225805,
225806,
},
["Evocação de Espelho"] = {
225816,
},
["Banho Arcano"] = {
225820,
},
["Dispersar Corço"] = {
225827,
253715,
},
["Fogo-fátuo do Brilho da Noite"] = {
225836,
},
["Sonho do Despertar"] = {
225835,
225838,
225839,
278958,
392221,
392223,
},
["Onde Arthas matou o próprio pai"] = {
225841,
},
["Manastorm FX Tornado"] = {
225842,
},
["Manastorm FX Crackle"] = {
225844,
},
["Enviar Evento de Reiniciação"] = {
225849,
},
["Illidan Colide com o Chão"] = {
225850,
},
["Torrente de Água"] = {
1272336,
1291261,
},
["Enviar a Habilidade Ativa para a Barra"] = {
225860,
225862,
225863,
225864,
225865,
225866,
225867,
225868,
225869,
225870,
225872,
225873,
225874,
225875,
225876,
225877,
225878,
225879,
225880,
225881,
225882,
225883,
225884,
225885,
225886,
225887,
225888,
225889,
225890,
225891,
225892,
225893,
225894,
},
["Evento de Chegada"] = {
225918,
},
["Teleporte: Altar de Kron"] = {
225920,
},
["Cosmetic - Chef's Hat visual for Hozen"] = {
225922,
},
["Face StringID - Facing Bunny"] = {
225923,
},
["_JKL - Global Player Test"] = {
225924,
},
["Arru - Nível 3"] = {
225930,
},
["Espiçardo - Nível 3"] = {
225931,
},
["Gralhashuk, o Faminto - Nível 3"] = {
225932,
},
["Infusão Espiritual"] = {
225934,
},
["Sekhan - Nível 3"] = {
225935,
},
["Lerdo - Nível 3"] = {
225936,
},
["Iris Cosmetic"] = {
225937,
},
["Chifrancião Majestoso - Nível 3"] = {
225941,
},
["Teleportar para o Sonho Esmeralda"] = {
225949,
},
["Cosmetic - Secret Weapon Channeling"] = {
225950,
},
["Cosmetic Spirit Font Look"] = {
225952,
},
["Teleporte do Xavius para o Sonho Esmeralda"] = {
225954,
},
["Tracking Quest - W2 - Dalaran - Talked to Khadgar"] = {
225957,
},
["Lançador de Feitiços"] = {
225958,
},
["Abandon - Clear Quest"] = {
225959,
226345,
232282,
},
["AI Cast - Vargoth's Retreat Magic Book"] = {
225961,
},
["Salto Sedento de Sangue"] = {
225962,
225963,
},
["Chegou na Forja de Odyn"] = {
225964,
},
["Bunny de Evocar Sapujo"] = {
225965,
},
["7.0 - Class Hall - All - Armaments - Hunter"] = {
225966,
},
["7.0 - Class Hall - All - Armaments - Death Knight"] = {
225967,
},
["7.0 - Class Hall - All - Armaments - Demon Hunter"] = {
225968,
},
["7.0 - Class Hall - All - Armaments - Druid"] = {
225969,
},
["7.0 - Class Hall - All - Armaments - Mage"] = {
225970,
},
["7.0 - Class Hall - All - Armaments - Monk"] = {
225971,
},
["7.0 - Class Hall - All - Armaments - Paladin"] = {
225972,
},
["7.0 - Class Hall - All - Armaments - Priest"] = {
225974,
},
["7.0 - Class Hall - All - Armaments - Rogue"] = {
225975,
},
["7.0 - Class Hall - All - Armaments - Shaman"] = {
225977,
},
["7.0 - Class Hall - All - Armaments - Warlock"] = {
225978,
},
["7.0 - Class Hall - All - Armaments - Warrior"] = {
225979,
},
["7.0 - Class Hall - All - Seal of Fate - Death Knight"] = {
225980,
},
["7.0 - Class Hall - All - Seal of Fate - Demon Hunter"] = {
225981,
},
["7.0 - Class Hall - All - Seal of Fate - Druid"] = {
225982,
},
["7.0 - Class Hall - All - Seal of Fate - Hunter"] = {
225983,
},
["7.0 - Class Hall - All - Seal of Fate - Mage"] = {
225984,
},
["7.0 - Class Hall - All - Seal of Fate - Monk"] = {
225985,
},
["7.0 - Class Hall - All - Seal of Fate - Paladin"] = {
225986,
},
["7.0 - Class Hall - All - Seal of Fate - Priest"] = {
225987,
},
["7.0 - Class Hall - All - Seal of Fate - Rogue"] = {
225988,
},
["7.0 - Class Hall - All - Seal of Fate - Shaman"] = {
225989,
},
["7.0 - Class Hall - All - Seal of Fate - Warlock"] = {
225990,
},
["7.0 - Class Hall - All - Seal of Fate - Warrior"] = {
225991,
},
["Saindo da Passagem"] = {
225993,
},
["Removido do Círculo"] = {
225994,
},
["Celestial Calf Passive 2"] = {
225996,
},
["Evacuar"] = {
226000,
278684,
278753,
279114,
279116,
290514,
290515,
434244,
434245,
},
["Celestial Calf Passive 2 Removal"] = {
226001,
},
["Testing Energize"] = {
226004,
},
["Cosmetic Ley Ward Visual"] = {
226007,
},
["Saída do Templo da Serpente de Jade"] = {
226008,
},
["Elerethe Intro Convo"] = {
226009,
},
["Charco Medonho - Nível 3"] = {
226010,
},
["Nerumbra - Nível 3"] = {
226011,
},
["Sirsei - Nível 3"] = {
226012,
},
["Bahagar - Nível 3"] = {
226013,
},
["Revocação Arcana"] = {
226016,
},
["Transformação Inicial do Druida"] = {
226017,
},
["Forma de Aracnídeo"] = {
226020,
},
["Escudo dos Magus"] = {
226023,
226024,
},
["Forma de Druida"] = {
226025,
},
["Defesa Arcana"] = {
226033,
},
["Holy Fire Aura - Cosmetic"] = {
226035,
},
["Transformação em Pássaro"] = {
226039,
228513,
},
["Voz do Trovão - Abandonar Teleporte"] = {
226042,
},
["Voz do Trovão - Abandonar"] = {
226043,
},
["Simetria de Shivarra"] = {
226318,
},
["Transformação em Druida"] = {
226046,
},
["Martelo nas Profundezas - Abandonar"] = {
226049,
},
["Martelo nas Profundezas - Abandonar Teleporte"] = {
226050,
},
["Placa Incandescente do Quebramundo checado"] = {
226053,
},
["Caveira do Executado"] = {
226054,
},
["Transformação em Aranha"] = {
226055,
228523,
},
["Sobrepor raio de interação - 15 metros"] = {
226058,
},
["Wardens: Outro Conversation (Humanoid)"] = {
226059,
},
["Colisão Propagante"] = {
226061,
},
["Ajudando os Elementos"] = {
226064,
},
["Chamado Guinchado"] = {
226070,
226079,
},
["Reagrupar"] = {
226071,
238576,
240005,
463931,
1217475,
1224481,
1225919,
1263289,
},
["Pesadelos Lúcidos"] = {
226075,
},
["Permitir Aura de Batida Terrestre"] = {
226086,
},
["Posicionar Carga de Cequatrum - Horda"] = {
226090,
},
["Interação de Arluin"] = {
226092,
},
["Posicionar Carga de Cequatrum - Aliança"] = {
226094,
},
["Armas Heroicas: Paladino"] = {
226101,
},
["Luvas de Escama Leves"] = {
226105,
},
["Braçadeiras de Escama Leves"] = {
226106,
},
["Cinto de Escama Leve"] = {
226107,
},
["Gibão de Escama Leve"] = {
226108,
},
["Botas de Escama Leves"] = {
226109,
},
["Botinas Xamânicas"] = {
226110,
},
["Calças de Escama Leves"] = {
226111,
},
["Cota Encadeada"] = {
226112,
},
["Botas Encadeadas"] = {
226113,
},
["Peitoral de Escama Estalante"] = {
226114,
},
["Perneiras Encadeadas Azuis"] = {
226115,
},
["Braçadeiras Encadeadas"] = {
226116,
},
["Perneiras Encadeadas"] = {
226117,
},
["Manoplas Encadeadas"] = {
226118,
},
["Cinto Encadeado"] = {
226119,
},
["Palas de Escama Feérica"] = {
226120,
},
["Brafoneiras Encadeadas"] = {
226121,
},
["Guantes Elementais"] = {
226122,
},
["Manoplas de Escama Pesadas"] = {
226123,
},
["Braceletes de Escama Pesados"] = {
226124,
},
["Calcilhas de Escama Feérica"] = {
226125,
},
["Calças de Escama Pesadas"] = {
226126,
},
["Cilha de Escama Feérica"] = {
226127,
},
["Camisa de Escama Pesada"] = {
226128,
},
["Brafoneiras de Escama Pesadas"] = {
226129,
},
["Gibão de Escama Feérica"] = {
226130,
},
["Luvas de Escama Feérica"] = {
226131,
},
["Cinto de Escama Pesado"] = {
226132,
},
["Braceletes de Escama Feérica"] = {
226133,
},
["Botas de Escama Pesadas"] = {
226134,
},
["Capuz de Escama Pesado"] = {
226135,
},
["Diadema de Escama Feérica"] = {
226136,
},
["Botas de Escama Feérica"] = {
226137,
},
["Dá Pedra Demoníaca a um Jogador"] = {
226138,
},
["Reforjar Familiar"] = {
226140,
},
["Conversation: Train Troop A"] = {
226143,
},
["Ping de Infusão de Meridiano"] = {
226152,
},
["Boost 2.0 [Hunter|Beast] - Pacify Pet"] = {
226154,
},
["Boost 2.0 [InfantrySpecial] - Force Exit Combat"] = {
226155,
},
["Marca do Espírito da Lua"] = {
226156,
226157,
226158,
},
["Conserto Máximo"] = {
226159,
},
["Chegar em Meredil"] = {
226160,
226161,
},
["Em uma Missão"] = {
226701,
},
["O Recipiente Desaparecido: Abandonar"] = {
226162,
},
["Cobertura de Infusão Espiritual"] = {
226163,
},
["Ping de Infusão Espiritual"] = {
226164,
},
["Estática"] = {
253866,
264785,
},
["Todos os Mísseis"] = {
226166,
226167,
226168,
},
["Aparecimento Omegaplugue"] = {
226171,
},
["Crédito de Abate: Lorde Maximiliano Tyrosus"] = {
226173,
},
["Forceitem Owlcat Feather"] = {
226176,
},
["Torrente Liberada"] = {
226181,
226195,
226196,
},
["Roll Trigger"] = {
226179,
226418,
},
["Xavius Energize Phase 1"] = {
226184,
},
["Xavius Energize Phase 3"] = {
226185,
},
["Cosmetic Naga Weapon Rack Form"] = {
226188,
},
["Final do Cenário Arcâneo: Entrar em Shal'Aran"] = {
226189,
},
["7.0 Paladin Order Hall Cosmetic - See World Quest Nuke Templar"] = {
226190,
},
["Xavius Energize Start"] = {
226192,
},
["Xavius Energize Phase 2"] = {
226193,
},
["Profundeza Atormentada"] = {
226194,
},
["Evocar Cabeça de Hadggar"] = {
226201,
226202,
},
["Cosmetic - Large Arcane Explosion"] = {
226204,
},
["Miasma Sombrio"] = {
226207,
335699,
335711,
337180,
},
["Combat Ally - Cancel"] = {
226208,
},
["Overrun Cancel Aura"] = {
226213,
},
["Manifestar"] = {
226218,
243010,
261783,
284986,
285246,
1257647,
1259816,
1264221,
},
["Forceitem First Book"] = {
226223,
},
["Forceitem Reward Book"] = {
226224,
},
["Ressonância Volátil"] = {
1228446,
},
["Códice da Mente Tranquila"] = {
226234,
},
["Stefan Gelabarba - Repulsão"] = {
226235,
},
["Boulder Shield Visual"] = {
226238,
226239,
226240,
},
["Ruína!!!"] = {
226243,
},
["Repelir Stefan Gelabarba"] = {
226247,
},
["Chifre Celeste"] = {
226252,
226255,
226260,
226268,
},
["Cancel Snowfeather Aura"] = {
226253,
},
["Tracking Quest - W2 - Dalaran - Talked to Brann"] = {
226254,
},
["Efeito de Coluna do Portal para Suramar (Casa de Barcos)"] = {
226261,
},
["Caixa-de-céu de Xi'ra"] = {
226265,
},
["Mensagem Final: Feixe Sagrado"] = {
226266,
},
["Removedor de Bagunça Potente"] = {
226270,
},
["Códice de Comando: Correntes"] = {
226272,
},
["Libertar Manassabre Aviltado"] = {
226280,
226289,
},
["AI Cast - Fel Portal"] = {
226282,
},
["1.000.000 de Dano de Cerco"] = {
226283,
},
["Teleporte da Horda"] = {
226286,
},
["7.0 Demon Hunter Order Hall Cosmetic - See World Quest Nuke Core"] = {
226288,
},
["Ponto de Luz Banshee"] = {
226299,
},
["Corrupção de Pedra de Meridiano"] = {
226307,
},
["Ajudante Cervo"] = {
226308,
},
["Módulo Energizado"] = {
226461,
},
["Forma Espiritual de Águia"] = {
226319,
},
["Chama d'Alma da Fortificação"] = {
226323,
},
["Chama d'Alma da Diligência"] = {
226333,
},
["Chama d'Alma da Percepção"] = {
226334,
},
["Chama d'Alma do Rejuvenescimento"] = {
226335,
},
["Chama d'Alma do Castigo"] = {
226336,
},
["Demon Hunter Buff 6"] = {
226330,
},
["Demon Hunter Implementation 6"] = {
226337,
},
["Demon Hunter Implementation 7"] = {
226338,
},
["Demon Hunter Buff 7"] = {
226341,
},
["Desbravador das Ilhas Partidas"] = {
226342,
233368,
329288,
},
["Cosmetic Nightborne Goober Visual"] = {
226343,
},
["Estilhaçar Pedra"] = {
226347,
},
["Crédito de Botas Empoeiradas"] = {
226348,
},
["Morte de Cervo"] = {
226356,
},
["Crédito de Fuga do Viveiro"] = {
226358,
},
["7.0 Paladin Order Hall Cosmetic - See World Quest Nuke - Shipment State"] = {
226360,
},
["Tracking Quest - W2 - Dalaran - Jaina Leaves"] = {
226363,
},
["Glaiveando"] = {
226365,
},
["Glaives Gravadas em Vileza"] = {
226367,
226454,
},
["Segurando as Lágrimas de Eluna"] = {
226373,
},
["Para a Grande Treva Infinita"] = {
226374,
226375,
},
["Curling Rope Cord"] = {
226390,
},
["Ajudante Mecânico"] = {
226391,
},
["Ajudante Hidra"] = {
226395,
},
["Ajudante Rylak"] = {
226397,
},
["Ajudante Fera-do-rio"] = {
226398,
},
["Ajudante Escornante"] = {
226399,
},
["Ajudante Fenoceronte"] = {
226400,
},
["Caixa-de-céu de Cena de Dalaran - Legion"] = {
226402,
},
["Caixa-de-céu de Cena de Dalaran - Limpar"] = {
226403,
},
["Patada Incandescente"] = {
226406,
315740,
},
["Fogo Noturno"] = {
357451,
422535,
},
["Evocar Mensageiro Sacerdote"] = {
226409,
226412,
},
["Cancel Priest Breadcrumb"] = {
226410,
226413,
},
["Evocar Vítima"] = {
226411,
},
["Ebonhorn Vault Door Convo"] = {
226416,
},
["Portal para a Serra Fogofrio Pronto"] = {
226417,
},
["Detectar Localização de Baú do Tesouro"] = {
226419,
},
["Chão Derretido"] = {
369117,
},
["Malevolência de Fogo-fátuo Corrompido"] = {
226446,
},
["Projeção Astral"] = {
226448,
},
["AI Cast - Nightmare Crystal"] = {
226449,
},
["Acumulando"] = {
373493,
},
["Cosmetic Nightborne Goober Visual (Closed)"] = {
226453,
},
["Entalhe do Meridiano"] = {
226455,
},
["AI Cast - Inferno Water"] = {
226456,
},
["Água Infernal"] = {
226478,
},
["Icor Sanguíneo"] = {
226489,
},
["Glaive Gravada em Vileza 2"] = {
226501,
},
["Reproduzir cena do cliente: Broxigar Destroça Face"] = {
226502,
},
["Proteção Oculta: Abandonar"] = {
226507,
},
["Teleportar Refeição"] = {
226508,
},
["Inimigos do Ar: Abandonar"] = {
226509,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Loot - Boss 01"] = {
226523,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Loot - Boss 02"] = {
226524,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Loot - Boss 03"] = {
226525,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Loot - Boss 04"] = {
226526,
},
["LADRÃO!"] = {
226527,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Loot - Boss 01"] = {
226533,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Loot - Boss 02"] = {
226535,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Loot - Boss 03"] = {
226536,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Loot - Boss 04"] = {
226538,
},
["Meal Visual"] = {
226540,
},
["7.0 Dungeon - Court of Stars - Bonus Roll Loot - Boss 01"] = {
226550,
},
["7.0 Dungeon - Court of Stars - Bonus Roll Loot - Boss 02"] = {
226552,
},
["7.0 Dungeon - Court of Stars - Bonus Roll Loot - Boss 03"] = {
226553,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Loot - Boss 05"] = {
226555,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Loot - Boss 02"] = {
226557,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Loot - Boss 03"] = {
226558,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Loot - Boss 04"] = {
226560,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Loot - Boss 01"] = {
226564,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Loot - Boss 01"] = {
226565,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Loot - Boss 02"] = {
226566,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Loot - Boss 03"] = {
226567,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Loot - Boss 04"] = {
226568,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Loot - Boss 05"] = {
226569,
},
["7.0 Dungeon - Maw of Souls - Bonus Roll Loot - Boss 01"] = {
226570,
},
["7.0 Dungeon - Maw of Souls - Bonus Roll Loot - Boss 02"] = {
226571,
},
["7.0 Dungeon - Maw of Souls - Bonus Roll Loot - Boss 03"] = {
226572,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Loot - Boss 01"] = {
226573,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Loot - Boss 02"] = {
226574,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Loot - Boss 03"] = {
226575,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Loot - Boss 04"] = {
226576,
},
["7.0 Dungeon - The Arcway - Bonus Roll Loot - Boss 01"] = {
226577,
},
["7.0 Dungeon - The Arcway - Bonus Roll Loot - Boss 02"] = {
226578,
},
["7.0 Dungeon - The Arcway - Bonus Roll Loot - Boss 03"] = {
226579,
},
["7.0 Dungeon - The Arcway - Bonus Roll Loot - Boss 04"] = {
226580,
},
["7.0 Dungeon - The Arcway - Bonus Roll Loot - Boss 05"] = {
226581,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Loot - Boss 01"] = {
226582,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Loot - Boss 02"] = {
226583,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Loot - Boss 03"] = {
226584,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Loot - Boss 04"] = {
226585,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Loot - Boss 05"] = {
226586,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 01"] = {
226587,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 02"] = {
226588,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 03"] = {
226589,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 04"] = {
226590,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 05"] = {
226591,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 06"] = {
226592,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 07"] = {
226593,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 08"] = {
226594,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Prompt - Boss 01"] = {
226595,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Prompt - Boss 02"] = {
226599,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Prompt - Boss 03"] = {
226600,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Prompt - Boss 04"] = {
226603,
},
["7.0 Dungeon - Court of Stars - Bonus Roll Prompt - Boss 01"] = {
226605,
},
["7.0 Dungeon - Court of Stars - Bonus Roll Prompt - Boss 02"] = {
226607,
},
["7.0 Dungeon - Court of Stars - Bonus Roll Prompt - Boss 03"] = {
226608,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Prompt - Boss 01"] = {
226610,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Prompt - Boss 02"] = {
226611,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Prompt - Boss 03"] = {
226613,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Prompt - Boss 04"] = {
226615,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Prompt - Boss 01"] = {
226618,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Prompt - Boss 02"] = {
226619,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Prompt - Boss 03"] = {
226621,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Prompt - Boss 04"] = {
226622,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Prompt - Boss 05"] = {
226624,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Prompt - Boss 05"] = {
226625,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Prompt - Boss 02"] = {
226626,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Prompt - Boss 03"] = {
226627,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Prompt - Boss 04"] = {
226629,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Prompt - Boss 01"] = {
226636,
},
["7.0 Dungeon - Maw of Souls - Bonus Roll Prompt - Boss 01"] = {
226637,
},
["7.0 Dungeon - Maw of Souls - Bonus Roll Prompt - Boss 02"] = {
226638,
},
["7.0 Dungeon - Maw of Souls - Bonus Roll Prompt - Boss 03"] = {
226639,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Prompt - Boss 01"] = {
226640,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Prompt - Boss 02"] = {
226641,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Prompt - Boss 03"] = {
226642,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Prompt - Boss 04"] = {
226643,
},
["7.0 Dungeon - The Arcway - Bonus Roll Prompt - Boss 01"] = {
226644,
},
["7.0 Dungeon - The Arcway - Bonus Roll Prompt - Boss 02"] = {
226645,
},
["7.0 Dungeon - The Arcway - Bonus Roll Prompt - Boss 03"] = {
226646,
},
["7.0 Dungeon - The Arcway - Bonus Roll Prompt - Boss 04"] = {
226647,
},
["7.0 Dungeon - The Arcway - Bonus Roll Prompt - Boss 05"] = {
226648,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Prompt - Boss 01"] = {
226649,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Prompt - Boss 02"] = {
226652,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Prompt - Boss 03"] = {
226653,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Prompt - Boss 04"] = {
226654,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Prompt - Boss 05"] = {
226655,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 01"] = {
226656,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 02"] = {
226657,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 03"] = {
226658,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 04"] = {
226659,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 05"] = {
226660,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 06"] = {
226661,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 07"] = {
226662,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 08"] = {
226663,
},
["Vil Concentrado"] = {
226668,
},
["Crédito de Abate: Profeta Velen"] = {
226669,
},
["Transformar Serviçal"] = {
226677,
},
["Teleport Self - Visual Only"] = {
226678,
},
["Golpe Enfraquecedor"] = {
226679,
311019,
},
["Dedos Vis"] = {
226680,
},
["Ping de Nível Alto de Alerta de Demônio"] = {
226697,
},
["Ver Alvo Pequeno A"] = {
226702,
},
["Ver Alvo Pequeno B"] = {
226703,
},
["Ver Alvo Pequeno C"] = {
226704,
},
["Ver Interruptor Pequeno"] = {
226705,
},
["Ver Algo Grande A"] = {
226706,
},
["Ver Algo Grande B"] = {
226707,
},
["Ver Algo Grande C"] = {
226708,
},
["Ver Interruptor Grande"] = {
226709,
},
["Falar com Sylvana"] = {
226711,
},
["Evocar Broxigar, o Vermelho"] = {
226712,
226714,
},
["Bumper Ping"] = {
226715,
},
["General Trigger 1 to Self"] = {
226721,
237874,
},
["Resposta Hadglobo"] = {
226723,
},
["Raiva de Gorjala"] = {
226737,
},
["Kill Credit: Plan Made"] = {
226758,
},
["Sangue novo: Abandonar"] = {
226762,
},
["Estabilizar Portal"] = {
234818,
235023,
352411,
},
["Pancada com Punho da Arma"] = {
226770,
},
["Genérico - Fade-in de 2s"] = {
226777,
},
["Cosmetic Knockback"] = {
226781,
1228475,
},
["Montar Escada"] = {
226789,
},
["Desaparecimento de Grande Casco"] = {
226800,
},
["Voltou da Grande Treva Infinita"] = {
226811,
},
["Escudo de Reinhardt"] = {
226825,
},
["Conversation - Mograine Intro"] = {
226844,
},
["Sangue do nosso inimigo: Abandonar"] = {
226849,
},
["Quando a Vontade não falta, abre-se um caminho: Abandonar"] = {
226850,
},
["Seguir os passos: Abandonar"] = {
226851,
},
["Revelação do Lorde Abissal Concluída"] = {
226853,
},
["Revelação do Lorde Abissal"] = {
226854,
228117,
},
["Fonte do Meridiano de Shal'Aran"] = {
226856,
},
["Conhecedor de Vinho Arcano"] = {
226857,
},
["Kill Credit: Dreadlord"] = {
226858,
},
["Kill Credit: Pit Lord"] = {
226859,
},
["Conversa de Baixo Nível de Thrall e Demônio"] = {
226861,
},
["Amplificação Arcana"] = {
226862,
},
["Forçar o Jogador a Iniciar Conversa de Baixo Nível"] = {
226864,
},
["Toque de Arcan'dor"] = {
226865,
},
["Frasco de Mana de Durant"] = {
226869,
},
["Dragon Transform Cancel"] = {
226871,
},
["Chamado de Xi'ra"] = {
226875,
226878,
},
["Harpoon Kill Credit"] = {
226883,
},
["Thrall Divaga"] = {
226886,
},
["Forçar o Jogador a Iniciar Divagação de Thrall"] = {
226887,
},
["Grande Aura Azul com Base de Fúria dos Ventos"] = {
226903,
},
["Bugfix"] = {
226904,
},
["Kill Credit: Campfire"] = {
226913,
},
["Forceitem Dalaran Hearhstone"] = {
226914,
},
["Kill Credit: Sword"] = {
226915,
},
["Kill Credit: Statue"] = {
226916,
},
["Erunak e Adelee Falam Sobre o Cetro"] = {
226917,
},
["Meryl Acamado"] = {
226918,
},
["Combat Ally - Cancel Passive Bonus Buffs"] = {
226919,
},
["Energia Fulminante"] = {
226931,
},
["Conversation: Khadgar - Delay"] = {
226933,
},
["Corrida de Trincheira"] = {
226938,
},
["Coleta de Mana Ancestral"] = {
226941,
226945,
226946,
},
["Energia Estranha"] = {
226944,
},
["Cosmetic - Drink Mug"] = {
226952,
},
["Rastreador de Cara"] = {
226953,
226954,
},
["Expulsão Parasítica"] = {
1242850,
1242864,
1242865,
1254199,
1265015,
1265016,
1275554,
1275555,
1275557,
1283297,
1283298,
},
["Chamar Xi'ra"] = {
226956,
226962,
226964,
226968,
226973,
228309,
},
["Lembrança Antiga"] = {
226957,
226961,
226965,
226969,
226972,
},
["Visões do Titã Sombrio"] = {
226979,
226980,
226982,
226988,
227002,
227004,
227007,
227014,
227015,
227016,
227018,
227019,
227020,
227024,
227031,
227032,
},
["Diálogo de Encerramento"] = {
226983,
232065,
232289,
232411,
232422,
239865,
239870,
240283,
240321,
263493,
263531,
264044,
264183,
269189,
269210,
269212,
270247,
270254,
270256,
273793,
273802,
277369,
277371,
332349,
},
["Ferocidade Demoníaca"] = {
226991,
},
["Boost 2.0 [Druid|Balance] - Wait for Moonfire"] = {
227003,
},
["Boost 2.0 [Druid|Balance] - Wait for Solar Wrath Astral Power"] = {
227012,
},
["Centelha do Meridiano"] = {
227023,
},
["Cortado"] = {
1312815,
},
["Tomo da Mente Tranquila"] = {
227041,
},
["Ataque Automático de Illidan"] = {
227044,
},
["Consertar Portal"] = {
227048,
227050,
},
["Portal para Suramar"] = {
241142,
259125,
1234254,
},
["Expressão ao Jogador falhou"] = {
227053,
},
["Fila para Sair para a Costa Partida"] = {
227058,
},
["Evocar Acólito da Guarda da Lua"] = {
227059,
227060,
227062,
227063,
227064,
227066,
227604,
227605,
227606,
227607,
},
["IGC Sarg spell test"] = {
227065,
},
["Dominância Vil"] = {
227072,
474380,
},
["Uma distração ardente: Cena do Cliente"] = {
227076,
},
["Queda da Lua"] = {
227083,
},
["Verificador de Mana"] = {
227090,
},
["Tempestofúria"] = {
227102,
},
["Faint Arcane Echo Visual"] = {
227109,
},
["Blinking Arcane Echo Visual"] = {
227110,
},
["Pulsing Arcane Echo Visual"] = {
227111,
},
["7.0 Raid World Boss Bonus Roll"] = {
227117,
227118,
227119,
227120,
227121,
227122,
227123,
227124,
227125,
227126,
227127,
},
["7.0 Raid World Boss - Bonus Roll Prompt"] = {
227128,
227129,
227130,
227131,
227132,
227133,
227134,
227135,
227136,
227137,
227138,
},
["Periodic Trigger Dummy"] = {
227152,
227163,
227552,
},
["Fúria do Cosmos"] = {
227154,
},
["Águia Guerreira"] = {
227160,
},
["[DNT] Cosmetic - Heart State - Love Canoe"] = {
227166,
},
["Evocar Alodi"] = {
227167,
},
["Precipitação"] = {
227174,
235781,
},
["Boost 2.0 [Shaman|Enh] - Advanced Combat B - Watcher"] = {
227175,
},
["Boost 2.0 [Druid|Balance] - Advanced Combat B - Watcher"] = {
227176,
},
["Ryan's Test Aura"] = {
227182,
},
["[UNUSED]The Right Weapon for the Job: In Oceanus Cove Cave Micro"] = {
227204,
},
["Estágio 04 completo"] = {
227205,
},
["2o portal aberto"] = {
227210,
},
["Use Fúria do Cosmos"] = {
227211,
},
["Voar até o Castelo Almavil"] = {
227214,
227218,
},
["Children's Week - Magni Conv"] = {
227222,
},
["Invisibilidade do Castelo Grommash"] = {
227223,
},
["Children's Week - Sylvanas Conv"] = {
227224,
},
["Quebra-cerco"] = {
227237,
227328,
280772,
280773,
},
["Teleporte para Cima"] = {
227244,
227245,
},
["Segacedi Obscuration Aura"] = {
227248,
},
["Criar Campo de Obstrução Segacedê"] = {
227249,
},
["Montaria Rápida"] = {
227252,
},
["Comandante dos Fenecidos"] = {
227261,
},
["Abandon Quest - Karazhan Pre-Launch"] = {
227271,
},
["Sobrepor Raio de Interação - 4 m"] = {
227273,
},
["Cosmetic Gwindle Wand"] = {
227276,
},
["Evocar Orbe da Noite"] = {
227282,
227283,
},
["Coalescer Poder"] = {
227297,
230210,
230212,
230225,
},
["Missões Mundiais"] = {
227303,
273743,
273746,
304905,
304906,
338946,
344241,
},
["DNT - Rudaux's Dance Floor"] = {
227309,
},
["Avanços Cristacorvo"] = {
227311,
},
["Estocada Venenosa"] = {
227319,
},
["Evocar Mackay Barbarruiva"] = {
227324,
},
["Glutonaria"] = {
227327,
227330,
264004,
},
["Apito do Mestre de Voo"] = {
227334,
227343,
272863,
299200,
299319,
},
["Cosmetic Quest Highlight [INTERNAL ONLY]"] = {
227335,
},
["Sem Cavaleiro"] = {
227338,
},
["Evocar Thalanor"] = {
227342,
},
["Magia Magnífica"] = {
227346,
227347,
227538,
232235,
},
["[DNT] Perma Stunned Till Death"] = {
227355,
},
["Capturing the Gateway: Abandon"] = {
227357,
},
["Investida Espectral"] = {
227365,
227367,
227587,
306818,
306823,
},
["Mod Scale +10% [DNT]"] = {
227369,
},
["Encontro Vincula Aura (Sala Quebrada)"] = {
227371,
},
["Quest Launch: Suramar Breadcrumb"] = {
227373,
},
["Evocar Manamaníaco de Lunapoente"] = {
227375,
},
["Letal à Bordo"] = {
227389,
227390,
},
["A Moeda"] = {
227392,
227395,
},
["Topo do Convés"] = {
227393,
227396,
},
["Mão Cheia"] = {
227394,
227397,
},
["Desafiar Gravidade"] = {
227406,
227444,
227447,
},
["Controlador de Energia de Odyn - Sagrado"] = {
227407,
},
["Novo Crescimento"] = {
227408,
},
["Resplendor Maravilhoso"] = {
227410,
},
["Controlador de Energia de Odyn - Trovão"] = {
227411,
},
["Asas do Assistente Alado"] = {
227450,
},
["Energizar Devorador de Mana"] = {
227451,
232066,
},
["Beira do Redemoinho"] = {
227463,
227469,
227472,
227473,
},
["[DNT] Fire"] = {
227464,
413811,
466398,
1224510,
1224513,
1253629,
1253651,
1253653,
1253655,
1253659,
1253671,
1253681,
},
["Absorver Mana Livre"] = {
227466,
},
["[DNT] Kill Credit - Prot Ritual Complete"] = {
227470,
},
["Desmontado"] = {
227474,
269318,
1295040,
},
["Diálogo de introdução de Vandros"] = {
227476,
},
["Chapéu de Vela"] = {
227497,
},
["Roupa de Governanta"] = {
227505,
},
["Multicéfalo"] = {
227512,
227642,
},
["Presas Dardejantes"] = {
227514,
256390,
256391,
269624,
269625,
270651,
},
["Boost 2.0 - Abandon broken shore 3b quest"] = {
227516,
},
["Boost 2.0 - Flag intro quests 1 and 2 complete"] = {
227517,
},
["Vácuo de Energia"] = {
227523,
},
["Teleport from Lost Wisp [DNT]"] = {
227533,
},
["Diálogo de Confirmação de Aquisição de Especialização"] = {
227534,
228033,
228034,
228035,
228036,
228037,
228038,
228039,
228040,
228041,
228042,
228043,
228044,
228045,
228046,
228047,
228081,
228082,
228083,
228084,
228085,
228087,
228089,
228090,
228091,
228092,
228093,
228094,
228095,
228096,
228097,
228098,
228099,
228100,
228101,
228103,
},
["[DNT] Kill Credit - Allaris Killed"] = {
227537,
},
["Bônus de Cobertura H"] = {
227540,
},
["Tomo da Mente Limpa"] = {
227563,
},
["Códice da Mente Limpa"] = {
227565,
227569,
},
["Sopro do Guardião"] = {
227573,
227658,
227660,
227666,
227667,
227669,
227673,
228187,
232773,
232774,
232775,
232776,
232801,
232802,
232803,
232804,
232805,
232806,
232807,
232808,
232809,
232810,
232811,
},
["Alertar Jogadores sobre a Magia Magnífica"] = {
227589,
},
["Preparador Básico"] = {
227599,
},
["Intervalo"] = {
227601,
415347,
415348,
415350,
415351,
415353,
429312,
429313,
1273410,
},
["Fim do Intervalo"] = {
227603,
},
["Sem limite"] = {
227613,
},
["Investida com Salto"] = {
227617,
230245,
271309,
308667,
308668,
317386,
323139,
323140,
323141,
331506,
346786,
1213925,
1213926,
1254111,
},
["A Ópera Danadinha de Karazhan Entra em combate"] = {
227619,
},
["Manto das Trevas"] = {
227635,
357419,
},
["Golpe Montado"] = {
227636,
272523,
},
["Redemoinho Férreo"] = {
227637,
227643,
227646,
227651,
},
["Pisoteada"] = {
227638,
},
["Vinculado à Luz"] = {
227829,
},
["_JKL - SQL Helper"] = {
227668,
},
["Voo Arcano"] = {
227671,
},
["Jarod Dummy [DNT]"] = {
227708,
},
["Broxigar Dummy [DNT]"] = {
227710,
},
["Evocar Runa de Armadilha"] = {
227722,
229048,
},
["Convocação do Conselho"] = {
227740,
},
["Spy Followed Credit"] = {
227748,
},
["Modificador de Escala 0%"] = {
227770,
},
["Global - Replace Stand With Ready1h (Spawn)"] = {
227771,
},
["Global - Replace Stand With Ready2h (Spawn)"] = {
227772,
},
["Global - Replace Stand With Ready Rifle (Spawn)"] = {
227773,
},
["Global - Replace Stand With Ready Bow (Spawn)"] = {
227774,
},
["Teleporte Estágio 2"] = {
227791,
227792,
},
["Cena de Execução"] = {
227801,
227803,
},
["Tempestade da Justiça"] = {
227802,
232250,
},
["Imunidade à Lança de Luz"] = {
227815,
},
["Investida Abrupta"] = {
227816,
227833,
228344,
229480,
},
["Ping Bruxa Má"] = {
227819,
},
["Cavalgar Vassoura"] = {
227821,
},
["Guardar Casaco"] = {
227844,
227845,
227846,
},
["Already Has Artifact"] = {
227842,
227849,
},
["Conhecimento do Artefato"] = {
227850,
238562,
},
["Teleporte: Dalaran - Cena Vista"] = {
227857,
},
["Legion Launch Day - Auto Teleport"] = {
227858,
227859,
228934,
228968,
228969,
},
["Play Teleport Dalaran Scene"] = {
227861,
},
["Diálogo de Introdução Danadinho da Ópera 7.1"] = {
227864,
},
["Introdução de Odyn Concluída"] = {
227865,
},
["Pre-Launch Khadgar State"] = {
227866,
},
["Pesquisa de Culinária - Cavala Prateada"] = {
227867,
},
["No piscar dos olhos"] = {
227871,
319651,
},
["Expurgo Horrendo"] = {
227872,
},
["Fallen Steeds: Abandon"] = {
227873,
},
["Obtenção Profana: Abandonar"] = {
227874,
},
["Legion Launch Patch Quest Launch"] = {
227875,
258792,
265316,
281351,
},
["Ventos"] = {
227878,
},
["Trabalhando com as Guardiãs: Abandonar"] = {
227879,
},
["Preparations for Invasion: Abandon"] = {
227880,
},
["Saltar Para Batalha"] = {
227882,
228688,
},
["Salto Estrondoso"] = {
227883,
227894,
227902,
229350,
},
["Inversor"] = {
227884,
},
["Awakening the Light: Abandon"] = {
227885,
},
["Sussurro de Extração de Poder"] = {
227888,
},
["Despistando a AVIN: Abandonar"] = {
227890,
},
["Onde será que está Mathias?: Abandonar"] = {
227893,
},
["Retorno às Terras do Fogo: Abandonar"] = {
227895,
},
["Potencializando a alma: Abandonar"] = {
227897,
},
["Decoração de Caldeirão"] = {
227898,
},
["O leão caído"] = {
227899,
},
["Armadilha Fantasma"] = {
227900,
227908,
227909,
227960,
228685,
228691,
228692,
228693,
232685,
},
["Preparing for War: Abandon"] = {
227901,
},
["O destino da Horda"] = {
227911,
},
["Fonte de Freya: Abandonar"] = {
227916,
},
["Festival de Poesia"] = {
227917,
},
["Sob Holofotes"] = {
227931,
312926,
},
["Limpar Efeitos Temporários"] = {
227936,
},
["Pular Introdução da Costa Partida"] = {
227951,
227952,
},
["Carimbar Ingresso"] = {
227965,
},
["Sopro de Aquabílis"] = {
228851,
},
["Desaparecimento de Energia Volátil"] = {
227968,
},
["Summon Khadgar's Upgraded Servant 1"] = {
227969,
},
["Summon Khadgar's Upgraded Servant 2"] = {
227971,
},
["Tempestade de Livros"] = {
227978,
334686,
334716,
334720,
},
["General Trigger 1 (AE)"] = {
227979,
301348,
},
["Fã Raivoso"] = {
227983,
},
["Tremer Câmera Terremoto 10s"] = {
227997,
},
["Moedas do Céu"] = {
227999,
228000,
228008,
228009,
},
["Summon Khadgar's Upgraded Servant 3"] = {
228002,
},
["Doação Caridosa"] = {
228010,
228017,
},
["Falido"] = {
228014,
},
["Sobras"] = {
228015,
},
["Vínculo dos Valarjares"] = {
228016,
228018,
229469,
229529,
229530,
},
["Infusão das Brumas"] = {
228021,
},
["Poder do Val'kyr"] = {
228022,
},
["Poder dos Valarjares"] = {
228024,
},
["Already Has Key"] = {
228031,
},
["Orbe da Corrosão"] = {
228057,
228059,
228061,
},
["Aura: Hodir Thorim Room Entry"] = {
228071,
},
["Aura: Hodir Thorim Room Exit"] = {
228072,
},
["Ressequido"] = {
228105,
},
["Alerta: Anarquia"] = {
228116,
1306585,
},
["[DNT] Suramar Nightborn At Attention"] = {
228118,
228119,
231655,
},
["Decomposição"] = {
228121,
230195,
230898,
375942,
378060,
383173,
383358,
455398,
458233,
},
["Warm Up Seamless Scenario"] = {
228122,
228123,
228124,
228126,
228129,
},
["Lança-brumas"] = {
228125,
231736,
231852,
232327,
},
["Preparação para a Masmorra"] = {
228128,
},
["Start Boss 2 Intro Conversation"] = {
228134,
},
["Dádiva do Éter"] = {
228138,
},
["Incensado"] = {
228142,
},
["Terra de Ninguém"] = {
228157,
},
["Na Central"] = {
228158,
},
["No Carrilcruel"] = {
228159,
},
["(DNT) Tyrande Talks to Elothir 1"] = {
228169,
},
["Teleporte do Destino não Cumprido"] = {
228170,
},
["Wait 3 Seconds then Phase Shift"] = {
228172,
},
["Cosmetic - Alpha State 75%"] = {
228176,
},
["[DNT] Check for Shadow Artifact"] = {
228179,
},
["Warden Tower PvP Flag"] = {
228181,
},
["Kill Credit: Ancient Mana Node"] = {
228183,
},
["Growing Egg Sac Cosmetic [DO NOT TRANSLATE]"] = {
228192,
},
["Convocado para Lutar"] = {
228194,
},
["Bicho Solto"] = {
228201,
},
["Criar Pedra Divinatória de Mana"] = {
228203,
},
["Marcador de Área do Início da Arena"] = {
228212,
},
["Espanação Extrema"] = {
228213,
228221,
232165,
},
["Energia Protegida"] = {
228217,
},
["Bloqueador de Feitiços"] = {
228219,
},
["7FX Nightborne Arcane Portal State"] = {
228230,
},
["Summon Shadow Dagger General  Bunny"] = {
228236,
},
["Preparação Característica"] = {
228237,
},
["Runic Brand - Clean Up"] = {
228242,
},
["Cosmetic - Alpha State 0%"] = {
228258,
272648,
305449,
},
["Rehgar Intro [DNT]"] = {
228263,
},
["Mae Stance Cosmetic"] = {
228268,
},
["Coletando Amostra"] = {
401397,
},
["Phase 1 - Stormforged Periodic"] = {
228296,
},
["Phase 1 - Draw Power Periodic"] = {
228297,
},
["Dummy Spell"] = {
228298,
228301,
228307,
228308,
229084,
279401,
279402,
279405,
279427,
279430,
280500,
280501,
280503,
280504,
280505,
280506,
280507,
280508,
280509,
280510,
304040,
},
["Éter Recompositor"] = {
228304,
},
["Dilaceração Obstinada"] = {
228305,
},
["Aprender Desbravador das Ilhas Partidas"] = {
228311,
233367,
},
["Chuva Caótica"] = {
228314,
},
["Braseiro Próximo"] = {
228317,
},
["Investida Volátil"] = {
228328,
228331,
},
["Agarrar Fogo"] = {
228341,
228359,
},
["Dissolução Arcana de Entrada"] = {
228343,
},
["Calafrio do Inverno"] = {
371776,
385305,
},
["Sopro de Pavor"] = {
228370,
},
["Brumas de Helheim"] = {
228372,
},
["Cadáver do Tesouro"] = {
228375,
228392,
},
["Âncora"] = {
228376,
258873,
259397,
273694,
280993,
283380,
436334,
},
["Glifo de Pouso Trovejante"] = {
228378,
},
["Summon Thal'kiel History Bunny"] = {
228387,
},
["Vincular Matéria Espiritual"] = {
228393,
},
["Marca do Pelego Grosso"] = {
228398,
228399,
},
["Marca da Sacerdotisa Ancestral"] = {
228400,
228401,
},
["Enviar Ping aos Espoliadores Guardas Vis"] = {
228412,
},
["Arcane Font FX - Medium"] = {
228420,
},
["Spell Override: First Arcanist's Token"] = {
228427,
},
["Avançar e Esmagar"] = {
228431,
},
["Cosmetic: Nightborne Omni Cast"] = {
228432,
},
["The Imposter: Hay Bale - 03. Hay Bale Explosion"] = {
228433,
},
["Aura da Corrente utilizada"] = {
228434,
},
["Altar Area Dummy"] = {
228435,
},
["Energia Estabilizada"] = {
228451,
228452,
228453,
228454,
228455,
228456,
228457,
228458,
228459,
228460,
},
["Sinete de Melandrus"] = {
233001,
233005,
},
["Brysngamen, Torque de Helheim"] = {
228464,
},
["Instintos de Bjorn"] = {
228465,
},
["Good Tile Passed (DNT)"] = {
228480,
},
["Log Visual"] = {
228482,
},
["Coração Demoníaco Flamejante"] = {
228489,
},
["Coração Demoníaco Sombrio"] = {
228490,
},
["Coração Demoníaco Coercivo"] = {
228491,
},
["Coração Demoníaco Sussurrante"] = {
228492,
},
["Coração Demoníaco Imenso"] = {
228493,
},
["Ira dos Filhos da Noite"] = {
228495,
},
["Conversation: Hakkar Appears"] = {
228506,
},
["Conversation: Hakkar Attacks"] = {
228510,
},
["Proteção de Segurança"] = {
228517,
},
["Batida de Âncora"] = {
228519,
230997,
283190,
},
["Caçador de Demônios: Feitiço Inicial"] = {
228520,
298915,
},
["Flerte"] = {
228526,
},
["Ysera Corruption Movie"] = {
228531,
},
["Marca de Aquaos"] = {
228538,
},
["Forma Metamorfoseada"] = {
228545,
},
["Reform Visual"] = {
228558,
272405,
},
["Fila para a Gorja de Nashal na Horda"] = {
228560,
},
["Reform Visual State 1"] = {
228568,
},
["Reform Visual State 2"] = {
228569,
},
["Seduzido"] = {
228576,
},
["Poder Engolfante"] = {
228577,
},
["Aura da Decomposição"] = {
228581,
},
["Limpeza da Cena"] = {
228584,
},
["Sylendra Talking Head"] = {
228586,
},
["Fade to Black - LAB"] = {
228590,
},
["Rastreamento dos Mareskárnio: Abandonar"] = {
228622,
},
["Saving Foreman Oslow: Despawn Subdued Ettin on Kill Credit [DNT]"] = {
228623,
},
["Summon Karazhan Upside Down Trash Vehicle"] = {
228677,
},
["IGC_Movie_test"] = {
228679,
},
["Demônio Questionado"] = {
228682,
},
["Espuma Volátil"] = {
228824,
},
["Gnome Male Mask"] = {
228689,
},
["Regras JxJ Ativadas para o Boneco"] = {
228695,
},
["Princípios da Guerra"] = {
228696,
},
["Evocar Coelhinho de Levitação"] = {
228702,
},
["Globo de Luz Kal'dorei"] = {
228704,
228705,
},
["Cosemtic Phase Aura"] = {
228706,
},
["Fila para a Gorja de Nashal"] = {
228712,
},
["Cena de Intro"] = {
228719,
240155,
},
["O Retorno ao Templo Negro: Reproduzir Filme"] = {
228721,
298916,
},
["Golpe com Tentáculo"] = {
228728,
228767,
1262008,
},
["AICast Dye Fabric [DNT]"] = {
228732,
},
["Transição de Lança - Sagrado"] = {
228734,
},
["Transição de Lança - Trovão"] = {
228740,
},
["Kit de Jatos Goblínicos"] = {
228764,
},
["Jatos Goblínicos"] = {
228765,
286109,
},
["Atocaiar Cidadãos"] = {
228771,
},
["Fulminar Civil"] = {
228774,
},
["Criar Conversa: Outro de O Fardo do Andarilho do Vale"] = {
228777,
},
["Imunizar Todos"] = {
228779,
326701,
},
["Poder Fluido"] = {
228789,
270638,
270640,
400836,
},
["Pavio"] = {
228795,
228820,
228821,
1264332,
1264335,
},
["Tentáculo Apresador"] = {
228797,
228828,
229334,
},
["Distorção em FX"] = {
228802,
},
["Tiro de Canhão!"] = {
228812,
228815,
},
["Fogo no Pavio"] = {
228816,
228822,
228823,
1264333,
1264334,
},
["Vontade do Rei da Montanha"] = {
228825,
},
["Ossos Ardentes"] = {
228830,
},
["Fragmentos Serrilhados"] = {
228834,
},
["Descendo de Rapel"] = {
228841,
263705,
},
["Frenesi dos Worgens"] = {
228850,
},
["Corrida do Alce"] = {
228855,
228856,
228857,
228860,
228866,
},
["Gerador de Mana Ativo"] = {
228861,
},
["Escudo Principal Ativo"] = {
228865,
},
["Acorrentados Juntos"] = {
228876,
312383,
324194,
},
["Início da Fila"] = {
228878,
},
["Ajuste de Contas Profano"] = {
228884,
},
["_JKL - DEBUG - Print Success"] = {
228888,
},
["Jogador Ouvindo os Líderes"] = {
228893,
},
["Controlador de Gatilho em Área"] = {
228907,
366145,
366146,
366147,
},
["Examinar Sinalizador"] = {
228908,
228989,
228990,
},
["Fingir de Morto Permanente (Queimado, PV Parciais, Vil)"] = {
228909,
},
["Lança Forjada em Tempestade"] = {
228932,
},
["Coletar Vaso"] = {
228922,
229000,
},
["Enjaular Ping Liberto"] = {
228926,
},
["Clue 3"] = {
228939,
},
["Disponível"] = {
228943,
1247553,
},
["Evocar Fragmento de Alma"] = {
228950,
},
["Evocar Gôndola dos Filhos da Noite"] = {
228951,
},
["Grito de Morte do Corcel Onírico"] = {
228965,
},
["Mensagem de Oculeth"] = {
228966,
},
["Evan O'Shivers - Burnt Aura"] = {
228970,
},
["Gate Siege - Cutscene"] = {
228972,
},
["Orbe Aquático"] = {
228975,
228977,
},
["Coldmist Stalker Spawn"] = {
228976,
},
["Coldmist Stalker Web Spawn"] = {
228980,
},
["Língua de Serpe Comendo Carne"] = {
228997,
228999,
},
["Cancel Maintain Summon: Thalyssra"] = {
229001,
},
["Cancel Maintain Summon: Arluin"] = {
229002,
},
["Transformar: Mestre de Cerco Mar'tak"] = {
229008,
},
["Seleção de alvo - Sendo Fixado"] = {
229011,
},
["Transformar: Kormrok"] = {
229014,
},
["Passeio de Barco dos Filhos da Noite"] = {
229015,
},
["Diálogo de Conclusão de Um Problema Élfico"] = {
229017,
229073,
},
["Preparar Remo de 2M"] = {
229019,
},
["Escudo de Brasa"] = {
229025,
},
["Transformar: Kilrogg Olho Morto"] = {
229033,
},
["Aquecendo Cenário Cerco a Suramar"] = {
229034,
},
["Transformar: Gurtogg Fervessangue"] = {
229036,
},
["Transformar: Tirana Velhari"] = {
229040,
},
["Bolsa de Tramasseda Imbuída"] = {
229062,
},
["Transformar: Xhul'horac"] = {
229046,
},
["Transformar: Mannoroth"] = {
229057,
},
["Transformar: Arquimonde"] = {
229058,
},
["Passeio de Barco"] = {
229059,
229549,
},
["Evocar Brilhoso"] = {
229065,
},
["Cancel Aura: Carry Oculeth"] = {
229067,
},
["Diálogo de Introdução"] = {
229068,
229364,
229482,
229668,
229672,
230278,
230279,
230426,
230427,
230485,
230494,
230856,
230876,
230938,
240282,
240320,
262565,
264043,
264182,
269190,
269209,
269211,
270245,
270253,
270255,
273789,
273801,
277368,
277370,
305610,
305614,
324674,
324675,
324711,
324799,
332348,
},
["Diálogo de Aceitar Um Rosto Familiar"] = {
229069,
},
["Eco de Medivh"] = {
229074,
234508,
234820,
},
["Presença de Medivh"] = {
229077,
},
["Língua de Serpe Dilacerando"] = {
229080,
229081,
},
["Arremessar Vinho Arcano"] = {
229082,
},
["Structure Credit"] = {
229088,
},
["Alma Perversa"] = {
1286653,
},
["Reviver Brilhoso"] = {
229111,
229143,
229146,
},
["BUG - Immune: Knockback causing grey cast bars"] = {
229118,
},
["Tirambaço"] = {
229120,
229123,
229124,
229125,
229127,
270535,
},
["Gate Siege - Aftermath Scene"] = {
229128,
},
["Escorregadio Morto"] = {
229130,
},
["Evocar Escorregadio"] = {
229131,
},
["Interação de Medivh"] = {
229132,
},
["Recentemente Fixado"] = {
229135,
},
["Desintegrar"] = {
229153,
229933,
362357,
366738,
366739,
369694,
369787,
405391,
405413,
1239288,
1264151,
},
["Sente-se"] = {
229152,
},
["Desafio Final"] = {
229154,
},
["Evento de Enviar Carcereiro"] = {
229155,
},
["Transformar: Sanguinávido"] = {
229167,
},
["Test for Players"] = {
229168,
229169,
},
["Transformar: Lorde Vil Zakuun"] = {
229172,
},
["Limpeza de Salva"] = {
229173,
},
["Runa Vantus: Odyn"] = {
229186,
},
["Runa Vantus: Guarm"] = {
229187,
},
["Runa Vantus: Helya"] = {
229188,
},
["Arcânimo Invertido"] = {
229190,
},
["Legion Portal Credit"] = {
229191,
},
["Nagrand Crowd Reaction Trigger"] = {
229193,
229194,
},
["Teleporte de Masmorra PrG: Olho da Eternidade"] = {
229196,
},
["Nagrand Low Health Cooldown Aura"] = {
229205,
},
["Fenecidos Dissolvem Em"] = {
229208,
},
["Arena de Nagrand - Equipe Brado Guerreiro"] = {
229211,
},
["Arena de Nagrand - Equipe Lobo do Gelo"] = {
229212,
},
["Pista de Dança Eletrizante"] = {
229215,
229223,
229227,
229316,
229317,
229318,
229319,
229320,
229321,
229322,
229324,
229625,
229626,
229628,
229629,
229630,
229631,
229632,
229633,
229634,
229635,
229636,
229637,
229638,
229640,
229641,
229642,
229686,
236033,
236034,
236035,
236036,
236037,
236038,
236039,
236040,
236041,
236042,
},
["COLISÃO FLAMEJANTE PRÓXIMA"] = {
229216,
},
["CORTAR ALMA PRÓXIMA"] = {
229219,
},
["Onda Sonora"] = {
229221,
231710,
},
["Abandon Quest - Suramar Finale Scenario"] = {
229222,
},
["Cerco Concluído"] = {
229224,
},
["Dissolução Caótica de Saída"] = {
229225,
259767,
328572,
},
["Transformação Nocturno"] = {
229226,
},
["Holograma"] = {
229229,
231696,
237741,
250664,
275498,
290650,
313537,
326453,
340514,
342524,
356964,
466883,
467255,
474042,
1221340,
},
["Cosmetic - Stunned State"] = {
229230,
},
["Identificar Lembrança"] = {
229233,
229234,
229235,
},
["Pergaminho Rúnico Misterioso"] = {
229239,
229240,
229268,
229274,
229440,
230391,
230394,
},
["Comando: Feixe Vil"] = {
229242,
},
["Fel Beam Visual"] = {
229245,
229246,
},
["Dreadmaw Cosmetic"] = {
229257,
229259,
},
["Tristão"] = {
229260,
},
["Presença da Primeira Arcanista"] = {
229266,
},
["Mente Imbuída"] = {
229267,
},
["Snobold Cosmetic"] = {
229271,
229272,
},
["Magma Rageling Cosmetic"] = {
229275,
229276,
},
["Winter Rageling Cosmetic"] = {
229277,
229278,
},
["Runeforged Servitor Cosmetic"] = {
229280,
229281,
229282,
},
["Comando: Bombardeio"] = {
229284,
},
["Movimento do Cavalo"] = {
229298,
229562,
229564,
229565,
},
["Acesso Liberado"] = {
229299,
229348,
1280667,
},
["Invisibilidade da Arcanista"] = {
229301,
229881,
},
["Revivendo Morto-vivo"] = {
229302,
},
["Boneshard Cosmetic"] = {
229303,
229304,
},
["Explosão de Gerador de Mana"] = {
229306,
},
["Escondendo-se"] = {
229308,
381959,
442431,
471882,
},
["Blightbreath Cosmetic"] = {
229309,
229310,
},
["Drudge Ghoul Cosmetic"] = {
229311,
229312,
},
["Stardust Cosmetic"] = {
229314,
229315,
},
["Desafio"] = {
229323,
229405,
229513,
244594,
283789,
459803,
},
["Horizontal Dummy"] = {
229325,
},
["Vertical Dummy"] = {
229326,
},
["Movimento da Torre"] = {
229567,
229569,
229570,
},
["Passarela Superior Thalyssra Ping"] = {
229340,
},
["Entrada da Cidade Thalyssra Ping"] = {
229341,
},
["Terraço da Ordem Thalyssra Ping"] = {
229342,
},
["Galeria do Artífice Thalyssra Ping"] = {
229343,
},
["Bazar Thalyssra Ping"] = {
229344,
},
["Lua Minguante Thalyssra Ping"] = {
229345,
},
["Make Dazzle Visible"] = {
229351,
},
["Alimentando Pássaros"] = {
229353,
},
["Dazzle Fixate"] = {
229357,
},
["Teleporte: Farol"] = {
229361,
},
["Cena de Encerramento do Cenário do Cerco"] = {
229362,
},
["Hadggar e Oculeth Fazem Provocações"] = {
229368,
},
["Teleporte de Andaris"] = {
229369,
},
["Movimento do Bispo"] = {
229544,
229546,
229557,
229558,
229560,
229561,
},
["Disco Prismático do Arquimago"] = {
229376,
241854,
287982,
},
["Defensor Devoto da Luz do Sumo Sacerdote"] = {
229377,
240981,
},
["Ban-Lu, Mascote do Grão-mestre"] = {
240963,
},
["Falcolobo Leal do Mestre da Caça"] = {
239829,
},
["Subjugador Prolevil do Senhor da Morte"] = {
241411,
},
["Serpe de Guerra Sedenta de Sangue do Senhor da Batalha"] = {
241491,
},
["TEMP Vashj'ir Intro Workaround"] = {
229390,
},
["Diálogo Rando 01"] = {
229391,
},
["Cosmetic - Teleport"] = {
229397,
231577,
238689,
460889,
1214985,
1286511,
},
["7.X - Fix boosted characters who abandon Broken Shore"] = {
229399,
},
["Escudo de Força de Andaris"] = {
229401,
229885,
},
["Arremessar Semente da Ruína"] = {
229403,
229406,
229412,
},
["Obtendo a Aparência"] = {
229414,
234765,
},
["Triunfo do Desafiante"] = {
229415,
229416,
229418,
229907,
229932,
229970,
234764,
},
["Guinchador Quebrantado Vil do Assassino"] = {
229417,
241856,
},
["Fome, Fome"] = {
229419,
},
["Kill Credit - Secured Breach"] = {
229421,
},
["Talho Real"] = {
229427,
229429,
229574,
},
["Voo para Pico de Thorim"] = {
229431,
},
["Teleporte: Porto de Astravar"] = {
229432,
},
["Nuvem Encantada"] = {
229433,
463615,
463617,
463618,
},
["Armar Cidadão Rebelde"] = {
229434,
},
["Guiar veículo"] = {
234082,
},
["Kill Credit - Spoke with Valtrois"] = {
229437,
},
["Peça de Xadrez"] = {
229442,
229470,
},
["Pandaren Morto"] = {
229447,
},
["Huln Flashback: Summon Vehicle TEST"] = {
229448,
},
["Teleport from Huln Flashback TEST"] = {
229449,
},
["Vitória do Carrinho Aliado"] = {
229450,
235816,
},
["Vitória do Carrinho Inimigo"] = {
229452,
},
["Montar na Nuvem"] = {
229453,
},
["Puxar Riquixá de Cerveja Gelada"] = {
229460,
229464,
229497,
},
["Concurso de Dança"] = {
229465,
},
["Bloquear Riquixá de Cerveja Gelada"] = {
229475,
229476,
},
["Mítico - Chamar Lacaio"] = {
229478,
},
["Armamento dos Filhos da Noite – Cajado"] = {
229488,
},
["Realeza"] = {
229489,
458027,
464941,
464942,
},
["Corte do Rei"] = {
229490,
229493,
},
["Chute do Mestre Cervejeiro"] = {
229491,
229492,
},
["Posicionar Armadilha"] = {
229498,
},
["Meia-noite"] = {
248959,
259350,
361175,
},
["Teleporte: Salão Púrpura"] = {
229500,
},
["Tocar Sino"] = {
229516,
335055,
335200,
},
["Orgulho Enânico"] = {
229518,
229519,
230363,
},
["Kill Credit: Talk to Kalec"] = {
229520,
},
["Kill Credit: Talk to Meryl"] = {
229521,
},
["Desaparecimento de Clone de Pássaro"] = {
229523,
},
["Kill Credit: Talk to Ari"] = {
229525,
},
["Aprender Rastrear Unidades Mecânicas"] = {
229536,
},
["Colocar Vinho"] = {
229537,
},
["Segurando Goró"] = {
229539,
},
["Boss Aura"] = {
229540,
},
["Despejando Grogue"] = {
229542,
229547,
},
["Armamento dos Filhos da Noite – Quebra-feitiço"] = {
229543,
},
["Archaeology Trap - Highborne - Quest"] = {
229553,
},
["Dar Goró"] = {
229554,
},
["Evocar Espírito Rochoso Furioso"] = {
229555,
},
["Limpar Tabuleiro"] = {
229566,
},
["Mover Peças"] = {
229572,
},
["Passos Irados"] = {
229573,
229578,
229586,
},
["Risada Desdenhadora"] = {
229585,
},
["Indecisão"] = {
229589,
},
["Fel FX"] = {
229590,
},
["Portal Transformado"] = {
229598,
},
["Inanimado"] = {
229606,
},
["Pancada Pesada"] = {
229611,
465905,
},
["Evocar Rebelde Filho da Noite"] = {
229624,
},
["Evocar Rebelde Noctívoro"] = {
229627,
},
["Treinar Rebeldes"] = {
229643,
},
["Portal de Energia"] = {
229650,
229651,
},
["Fogo Gélido"] = {
229652,
},
["Kill Credit - Big Talk Done"] = {
229653,
},
["Chapéu de Aprendiz"] = {
229654,
},
["Odyn Achievement - Purple Tell"] = {
229656,
},
["Poder do Hipopótamo"] = {
229657,
},
["Odyn Achievement - Red Tell"] = {
229658,
},
["Odyn Achievement - Yellow Tell"] = {
229659,
},
["Odyn Achievement - Blue Tell"] = {
229660,
},
["Odyn Achievement - Green Tell"] = {
229661,
},
["Dragonas de Aprendiz"] = {
229663,
},
["Veste do Aprendiz"] = {
229664,
},
["Queimar Vestes"] = {
229666,
230961,
230963,
},
["Proteção de Telemancia"] = {
229667,
},
["Remover Aura Simulada"] = {
229675,
},
["Imolação Exultante"] = {
229679,
229680,
229683,
229943,
229949,
},
["Proficiência Rúnica"] = {
229684,
},
["Filhote de Esfiapluma"] = {
229687,
237356,
237359,
},
["Enviar Ping Medivh"] = {
229688,
},
["Arranhão"] = {
229692,
256337,
257258,
277623,
316511,
328291,
428669,
429932,
434526,
437289,
437829,
448818,
450188,
458361,
1219383,
},
["Nightborne Arcane Beam (Cosmetic)"] = {
229695,
},
["Debandada"] = {
229696,
229697,
229698,
},
["Chocando Esfiapluma"] = {
229699,
},
["Fogo de Supressão"] = {
265624,
278012,
},
["Gerar Holograma"] = {
229702,
},
["Salvar Wienhaus"] = {
229707,
229708,
},
["Esguicho de Esfolamento"] = {
229710,
},
["Seguidor: Tristão"] = {
229712,
},
["Rastrear Essência"] = {
229713,
},
["Teleportar Mercadorias"] = {
229718,
},
["DPS Corpo a Corpo"] = {
229721,
},
["AdE"] = {
229722,
},
["Ping de Fim de Ritual"] = {
229724,
},
["Roubar Armamento"] = {
229725,
},
["Dummy Ping - Vignette 1"] = {
229727,
},
["Ritual 1 Concluído Enviar Ping"] = {
229728,
},
["Ritual 2 Concluído Enviar Ping"] = {
229729,
},
["Colocar Queijo"] = {
229732,
},
["Soco Demoníaco Explosivo"] = {
229733,
},
["Colocar Costela Assada"] = {
229734,
},
["Sonny/Wes Morto"] = {
229736,
},
["Canalizar Energia Telúrica"] = {
229748,
},
["Escudo da Porta do Raide"] = {
229749,
},
["Escudarcano Fortificado"] = {
229750,
},
["Gerar General Zeonar"] = {
229752,
},
["Carregar Portal"] = {
229753,
},
["Teleporte: Cidadela Violeta"] = {
229754,
231855,
},
["Alerta de Feitiço"] = {
229757,
229758,
229759,
229760,
229761,
229762,
229763,
229764,
268942,
327415,
},
["Trolling Them - Kill Credit"] = {
229765,
},
["Programação Imperfeita"] = {
229768,
229769,
229770,
229821,
},
["Gema Imbuída em Sombras"] = {
229771,
},
["Gema Imbuída em Fogo"] = {
229772,
},
["Gema Imbuída em Energia Arcana"] = {
229773,
},
["Guarda da Cidade Voluntário"] = {
229774,
231163,
231193,
},
["Gema Imbuída em Gelo"] = {
229777,
},
["Explosão de Labutador"] = {
229816,
},
["Pular do Alto até Helheim"] = {
236618,
},
["Aura: 7.2 Helheim"] = {
229810,
},
["Sombra Ativada"] = {
229815,
},
["Fogo Ativado"] = {
229817,
},
["Arcano Ativado"] = {
229818,
},
["Gelo Ativado"] = {
229819,
},
["Caixote Farpado"] = {
229820,
229966,
},
["Força de Vontade Selvagem"] = {
229822,
},
["Boost 2.0 [Mage|Frost] - Watch for Flurry and  Brainfreeze"] = {
229823,
},
["Boost 2.0 [Mage|Frost] - On Flurry with Brainfreeze"] = {
229824,
},
["Resgatar Refugiado"] = {
229827,
229909,
229916,
229919,
},
["Criar Projéteis"] = {
229828,
},
["Voar até o Castelo Corvo Negro"] = {
229829,
},
["Vinho Colocado"] = {
229830,
},
["Carne Colocada"] = {
229831,
234066,
},
["Queijo Colocado"] = {
229832,
},
["Manchado de Óleo"] = {
229835,
229867,
},
["Fluido de Labutador"] = {
229869,
229870,
},
["Grandes Raios Vermelhos"] = {
229871,
229872,
},
["Refugee Tracker Aura"] = {
229839,
},
["Cancel One Refugee Tracker Aura"] = {
229840,
},
["Quebra-cabeça: Fracasso"] = {
229841,
},
["Introdução de Tristão"] = {
229842,
},
["Voar até o Topo do Castelo Corvo Negro"] = {
229844,
},
["Armas Antiaéreas"] = {
229845,
229846,
},
["Chamada de Habilidade de Tristão - Guardar Casaco"] = {
229847,
229848,
},
["Chamada de Habilidade de Tristão - Expurgo Horrendo"] = {
229849,
229850,
},
["Tempestade, Terra, Fogo"] = {
229853,
229855,
229856,
236177,
236178,
236179,
},
["Momento de Zen"] = {
229866,
},
["Orbe Zen"] = {
229878,
229884,
},
["Vai, Vai, Vai"] = {
229882,
},
["Garra Saltitante"] = {
229888,
229890,
},
["Fragmento Destruído"] = {
229894,
},
["Grasnado de Alerta"] = {
229895,
},
["Evocar Arma"] = {
229903,
},
["Briga: Misturada do Brado Guerreiro"] = {
229908,
},
["Hadggar está aqui!"] = {
229913,
229914,
},
["Defesas Temporais"] = {
229920,
},
["Canalização de Terra/Vento de Lunelli"] = {
229922,
},
["Garra Dilacerante"] = {
229923,
263852,
266505,
289848,
374865,
396476,
444944,
470383,
1216056,
1258136,
1295274,
},
["Rastreador de Energia"] = {
229929,
234632,
236630,
236633,
236634,
239338,
268745,
270561,
286645,
287213,
287243,
292979,
296465,
325852,
331565,
348739,
},
["Force Reaction 1"] = {
229930,
},
["Teleporte: De Volta a Hadggar Pós-Cerco"] = {
229931,
},
["Pontas Queimadas"] = {
229934,
},
["Progression Conversation"] = {
229935,
},
["Colocar Signo"] = {
229941,
},
["Especialidade de Oculeth"] = {
229942,
},
["Entre Tempos"] = {
229958,
},
["Mente Desinquieta"] = {
229961,
},
["Protegido por Hadggar"] = {
229964,
},
["Evocar Escudo"] = {
229965,
},
["Passe o Orbe!"] = {
229977,
229978,
},
["\"Ordens da Mãe\" Concluída"] = {
229979,
},
["General Trigger 10 to Khadgar"] = {
229981,
},
["Console da Legião"] = {
229982,
229986,
},
["Orbe Passado"] = {
229987,
},
["Berrante de Helya"] = {
233883,
233975,
233980,
233984,
240186,
},
["Evocando Brumas"] = {
229999,
279731,
},
["Chamar Aprisionados"] = {
230000,
230106,
},
["Verificar se Escudo está Ativo"] = {
230006,
},
["Devorar Vileza"] = {
230009,
},
["Conferir Tempo"] = {
230049,
},
["Impotente"] = {
230013,
},
["Prisioneiros do Barco de Ejeção"] = {
230014,
},
["Viagens Grátis de Zepelim"] = {
230018,
},
["Bebida Grátis!"] = {
230023,
},
["Poções Grátis!"] = {
230025,
},
["Anjo da Cura dos Brigões"] = {
230027,
},
["Incentivo à Participação Financeira"] = {
230029,
},
["Tocar Sino dos Serviçais"] = {
230030,
},
["Lutas Aleatórias"] = {
230033,
},
["Conversa de Chegada"] = {
230037,
},
["Atropelo Corpo a Corpo"] = {
230045,
296344,
301621,
},
["Ping Simulado Silgryn e Kal"] = {
230051,
},
["Frenesi de Falcossauro"] = {
230059,
},
["Remo de Barco"] = {
230062,
},
["Evocar Prisioneiro Filho da Noite"] = {
230071,
230099,
},
["Filhote de Pena Nevada"] = {
230073,
230433,
},
["Filhote de Bicaustero"] = {
230074,
230434,
},
["Filhote de Garraguda"] = {
230075,
230435,
},
["Filhote de Sanguinolhos"] = {
230076,
230437,
},
["Invasion Objective Complete"] = {
230077,
},
["Anulação"] = {
230083,
230094,
230098,
230115,
},
["Estabilizar Fissura"] = {
230086,
230089,
230258,
},
["Dentro da Área de Fase do Santuário"] = {
230092,
},
["Evocar Cristal Vil"] = {
230093,
230111,
230112,
230192,
},
["[DNT] Cosmetic - Heart State - Love Canoe - Periodic"] = {
230095,
},
["Aprender Filhote de Pena Nevada"] = {
230100,
},
["Sineta da Janta"] = {
265407,
},
["Bastante Satisfeito"] = {
230102,
230103,
230104,
230105,
},
["Evocar Gôndola de Resgate"] = {
230107,
},
["Aprender Filhote de Garraguda"] = {
230108,
},
["Aprender Filhote de Bicaustero"] = {
230109,
},
["Aprender Filhote de Sanguinolhos"] = {
230110,
},
["Agro de Aprendiz"] = {
230113,
},
["Herói Ogrotesco Abatido"] = {
230116,
},
["Enviar Ping de Cristal"] = {
230117,
},
["Teleporte: Karazhan"] = {
230118,
373515,
},
["Portal Ativado"] = {
230119,
1242877,
},
["Familiar do Guardião"] = {
230166,
},
["Guardiãs: Diálogo de Introdução (Falcossauros)"] = {
230126,
},
["Guardiãs: Diálogo de Encerramento (Falcossauros)"] = {
230137,
},
["Surpresa"] = {
230138,
1222228,
},
["Disparo da Hidra"] = {
230139,
230143,
232753,
240427,
242997,
},
["Preload Personal Phase"] = {
230145,
},
["Administrador Fiel"] = {
230155,
},
["Aura de Item"] = {
230167,
230207,
230211,
},
["Águas Negras"] = {
1240091,
},
["Casa limpa"] = {
230199,
},
["Sono de Falcossauro"] = {
230200,
},
["Hexagon Spell FX"] = {
230204,
},
["Kill Credit: Portal Activated"] = {
230205,
},
["Vilaprimorado"] = {
230217,
},
["Jogando Campo Bagateado"] = {
230220,
},
["No Falcosaur Quest Aura"] = {
230230,
},
["Ouro dos Brigões"] = {
230231,
},
["General Trigger 1 On Falcosaur"] = {
230233,
},
["General Trigger 2 On Falcosaur"] = {
230234,
},
["General Trigger 3 On Falcosaur"] = {
230235,
},
["Kill Credit: Nightborne Prisoner"] = {
230243,
},
["Coalescer Almas"] = {
230247,
},
["Corrupção das Sombras"] = {
230248,
},
["Bolsa do Desafiante"] = {
230250,
},
["Almas Coalescidas"] = {
230251,
},
["Wounded Druid - Credit Aura"] = {
230253,
},
["Wounded Druid - Kill Credit"] = {
230256,
},
["Arremetida Aérea"] = {
230263,
230346,
232039,
245072,
245074,
320535,
471074,
},
["Imbuído em Energia Vil"] = {
230269,
},
["Peladão da Selva do Espinhaço"] = {
230272,
},
["Profundezas Sombrias"] = {
230274,
240274,
},
["Manipulação Meridional"] = {
230275,
},
["Cria da Legião"] = {
230280,
},
["Cobertura do Diálogo de Introdução"] = {
230283,
230428,
231364,
},
["Outro Conversation Cover"] = {
230284,
230432,
231368,
},
["Tanque"] = {
230287,
},
["TEST KMS"] = {
230290,
},
["Táxi de Stellagosa"] = {
230291,
},
["Acionar Campos de Energia"] = {
230293,
230453,
230454,
230455,
230456,
},
["[DND] Ring"] = {
230296,
230299,
230300,
230301,
230302,
230303,
230304,
230305,
230306,
230307,
230308,
230309,
230310,
230311,
230312,
230313,
230314,
230315,
230316,
230317,
230318,
230319,
230320,
281099,
290802,
290809,
296124,
296125,
296130,
296131,
319477,
319478,
319479,
319480,
319482,
319483,
319484,
319485,
},
["DPS de Longo Alcance"] = {
230322,
},
["Chefe Duplo"] = {
230326,
},
["Campo de Energia Negativa"] = {
230328,
},
["Retornar à Posição Inicial"] = {
230334,
},
["CC"] = {
230335,
},
["Objetivo Alcançado"] = {
230336,
251307,
},
["Ping Ship"] = {
230337,
},
["Campo Energético do Objetivo"] = {
230338,
},
["Cometa Estrondoso"] = {
230339,
232254,
233024,
244580,
244581,
},
["Híbrido"] = {
230340,
},
["Force Demon Creator to Ride Me"] = {
230341,
248281,
265716,
287276,
},
["Conclusão da Introdução da Vingança da Garra"] = {
230349,
},
["Boss RP Convo Cover"] = {
230353,
},
["Definir-se Para Fase da Nau de Batalha"] = {
230354,
},
["Fire RP Conversation"] = {
230355,
},
["Cosmético de Assento de Veículo"] = {
230361,
},
["Defesarco"] = {
230371,
231968,
231969,
},
["Kit de Salto"] = {
230373,
230374,
},
["Tabuleiro de Campo Bagateado"] = {
230378,
},
["Marca de Presa"] = {
282208,
282209,
},
["Caçada bem-sucedida"] = {
230382,
},
["Caçado"] = {
230383,
284586,
313193,
315043,
346188,
431332,
1225784,
1235035,
1237918,
1250947,
1293476,
1296161,
},
["Fome Consumidora"] = {
230384,
230855,
230920,
234459,
234661,
467239,
},
["Dragonas do Floema"] = {
230388,
},
["Bem-disposto"] = {
230390,
},
["Criar Dragonas"] = {
230395,
230447,
},
["End Quest"] = {
230407,
230900,
},
["Missões Mundiais Helarjares"] = {
230408,
},
["Aparecimento de Portador das Runas"] = {
230415,
},
["Legion Invasion Spawn (Imp)"] = {
230417,
},
["Salto do Vale da Névoa"] = {
230424,
230425,
},
["Espeto Infernal"] = {
230439,
233019,
233050,
233055,
233514,
241872,
},
["Ponto de Controle"] = {
230440,
272975,
1285728,
},
["Voltar"] = {
230441,
239314,
443183,
},
["Revés Devastador"] = {
230442,
},
["Enviar Ping fenecidos"] = {
230445,
},
["Falha Pequena"] = {
230446,
},
["Ping Apprentice"] = {
230457,
},
["Iniciando uma Partida de Campo Bagateado"] = {
230460,
},
["Forjando Lançanegra"] = {
230470,
},
["Kill Credit: Fel Energy expended"] = {
230473,
},
["Tracking Quest"] = {
230474,
230874,
230909,
230933,
231868,
231933,
231934,
232823,
247027,
247077,
247115,
247140,
247169,
247204,
247337,
262290,
278276,
332198,
332588,
343829,
343926,
343943,
350866,
350867,
350868,
350869,
350870,
357754,
359465,
403674,
403675,
430702,
438423,
438424,
438425,
438426,
438427,
438428,
438429,
438430,
438431,
438432,
438433,
470833,
},
["Queda de Pluma"] = {
230477,
245071,
335675,
378153,
1235339,
1246024,
},
["Veste do Raethas"] = {
230478,
},
["Barco Longo"] = {
230479,
230480,
230481,
230483,
},
["Tremor de Terra"] = {
230488,
406026,
},
["Destruir Cristal Vil"] = {
230489,
},
["Chapéu do Lobos"] = {
230498,
},
["Bênção da Purificação"] = {
230499,
},
["Boost 2.0 - Default Talent Driver"] = {
230503,
},
["Draco Capturado"] = {
230506,
},
["Canalização Orgulhosa"] = {
230507,
},
["Destruir Canhão Vil"] = {
230670,
242721,
},
["Experimentos com Almavil"] = {
230671,
},
["Evocar Fenecido"] = {
230673,
230674,
230850,
230851,
230853,
230854,
231026,
231027,
231028,
231865,
},
["7.0 Professions - Fishing - Drop Fish"] = {
230773,
},
["Início de Rodada"] = {
230842,
},
["Iniciar Experimento"] = {
230843,
230969,
},
["Berloque de Escudeiro Orgulhoso"] = {
230846,
},
["Berloque de Brutinho Orgulhoso"] = {
230847,
},
["Criar Chapéu"] = {
230849,
},
["Cancel the Game"] = {
230858,
},
["Aura de Experimento 1"] = {
230868,
},
["Aura de Experimento 2"] = {
230870,
},
["Aura de Experimento 3"] = {
230871,
},
["Tempo Restante"] = {
230872,
230885,
230886,
230887,
231668,
232557,
293510,
452815,
},
["Torm Ataca Porta 2h"] = {
230873,
},
["Barril Certo Selecionado"] = {
230877,
},
["Barril Errado Selecionado"] = {
230878,
},
["Torm Ataca Porta 1h"] = {
230880,
},
["Selecionar Barril"] = {
230882,
},
["Experimento Avançado"] = {
230883,
},
["Iniciar Rodada"] = {
230884,
230891,
},
["Em Missão"] = {
230893,
},
["Pônei Orgulhoso"] = {
230894,
},
["Desaparecimento das Evocações"] = {
230899,
230978,
239634,
267582,
304458,
305417,
321961,
328555,
1282646,
1288456,
},
["Rodada Bem-sucedida"] = {
230902,
},
["Lobo Orgulhoso"] = {
230904,
},
["Jogo Concluído"] = {
230907,
231959,
231960,
231961,
231962,
},
["Desaparecimento de Tabuleiro"] = {
230908,
},
["Rodada Malsucedida"] = {
230910,
},
["Conversa: Entrar na Área de Sondagem"] = {
230918,
},
["Conversa: Sondagem Concluída"] = {
230919,
},
["Credit - Apprentice Questioned"] = {
230921,
},
["Conversa: Experimentos Concluídos"] = {
230922,
},
["Bônus de Tempo"] = {
230923,
350441,
},
["Credit - Kyla Questioned"] = {
230924,
},
["Credit - Elaine Questioned"] = {
230925,
},
["Credit - Girrum Questioned"] = {
230926,
},
["Credit - Ku'ash Questioned"] = {
230927,
},
["Credit - Wix Questioned"] = {
230928,
},
["Credit - Kimzi Questioned"] = {
230929,
},
["Credit - Neal Questioned"] = {
230930,
},
["Orbe"] = {
230932,
265315,
265348,
269487,
269756,
326713,
326769,
326770,
329249,
334774,
423277,
423278,
423279,
423280,
423281,
423282,
423283,
423284,
423285,
459829,
1232134,
1303580,
1303583,
},
["Desativar Cristais"] = {
230937,
},
["Livro"] = {
230940,
465654,
},
["Mu"] = {
230942,
},
["Chamar Serviçais"] = {
274255,
274256,
},
["Sonda de Mana"] = {
230948,
},
["Prereq - Xylem's Tower"] = {
230952,
},
["Raio Meridiano"] = {
230953,
},
["Chifre de Boi"] = {
230957,
},
["Correntes do Banimento"] = {
230958,
231147,
231155,
231157,
231158,
},
["A Fase Secreta das Vacas"] = {
230964,
230965,
},
["Fingir de Morto Permanente (Queimado, Vil, AnimKit de Afogado)"] = {
230967,
},
["Banir Sombra"] = {
230968,
232750,
},
["Resistência a Vileza"] = {
230970,
},
["Diligência Temporal"] = {
252472,
},
["Canalização de Tauriel"] = {
230977,
},
["Evocar Portal para a Fase das Vacas"] = {
230979,
},
["Aura Simulada: NUM BARCO"] = {
230985,
},
["Entrar"] = {
230986,
1253752,
},
["Credit - Xylem Escapes"] = {
230991,
},
["Capa de Sombra"] = {
230994,
230995,
230996,
231632,
},
["O Vaso do Mestre"] = {
231000,
},
["Cosmetic Shadow Wrap Spawn Spell"] = {
231001,
},
["Garras Farpadas"] = {
231003,
},
["Enviar Ping de Evocações"] = {
231010,
},
["Treinamento de Fenecidos"] = {
231014,
},
["Selecionador de Feitiços"] = {
231045,
},
["Analisando Energia Meridiana"] = {
231062,
},
["Reflexo Relâmpago"] = {
231065,
},
["Golpe Pedregulho"] = {
231086,
231124,
},
["Destruir Artefato: Garranha"] = {
231089,
},
["Evocar Fenecido Resistente"] = {
231090,
231093,
},
["Configuração de Caçador de Demônios"] = {
231104,
},
["Tesouros da Costa Partida"] = {
231115,
},
["Bolsinha"] = {
300933,
},
["Aura de Escudo Vil"] = {
231145,
},
["Creature Fel Shield"] = {
231153,
},
["Condição para Deixar Veículo de Murquinho"] = {
231161,
},
["Radiação Vil Inferior"] = {
231186,
},
["Canhão de Fogovil"] = {
231187,
231189,
231216,
231217,
231218,
231219,
231220,
231221,
},
["Aplicar Bandagem na Matriarca"] = {
231191,
231197,
231198,
231199,
},
["Evocar Invasor"] = {
231192,
},
["Pré-lançamento de Teleporte"] = {
231202,
237661,
361505,
},
["Impulso Arcano"] = {
297910,
},
["Runa de Estado - Lunar"] = {
231210,
231236,
231239,
},
["Estado da Runa das Sombras"] = {
231211,
231235,
231238,
},
["Drenar Vileza"] = {
231212,
231232,
231234,
234437,
},
["Golpes em Cascata"] = {
231222,
231514,
},
["Ping Rune"] = {
231224,
243860,
},
["Troca de Runa"] = {
231227,
231237,
231246,
243858,
243864,
243867,
},
["TEMP - CHANGE ME"] = {
231241,
},
["Encantamento Encorajador"] = {
231248,
},
["Encorajamento Arcano"] = {
231250,
},
["Meteoro Arcano"] = {
231254,
},
["Tem Lacaio"] = {
231259,
},
["Nevoeiro de Guerra"] = {
231275,
239469,
284312,
286851,
301197,
},
["Aceitar Murça"] = {
231289,
},
["Enviar Ping a Arluelle"] = {
231292,
},
["Conversa entre Thalyssra e Arluelle"] = {
231294,
},
["Conchas"] = {
231301,
},
["Caixa de Ferramentas"] = {
231302,
},
["Alma da Vidência"] = {
231306,
},
["Desaparecimento de Mascote"] = {
231313,
},
["Açoite Arcanético"] = {
231314,
},
["Instakill Self"] = {
231320,
},
["Cóptero"] = {
231322,
},
["Tomo"] = {
231323,
433920,
433921,
433922,
434007,
434008,
434009,
434011,
434012,
434013,
434461,
},
["Recuperar Cartão Perfurado"] = {
231326,
},
["Explosão Terminal"] = {
231330,
231528,
},
["Imersão Vil"] = {
231336,
},
["Afluência da Nascente da Noite"] = {
231352,
},
["Transformar Valarjar"] = {
231360,
231451,
},
["Breaking Out: Hidden Kill Credits to Player on Login Area-Assigned Aura"] = {
231371,
},
["Golpe da Sentinela"] = {
231381,
273610,
278214,
278215,
424217,
424241,
},
["Castigo Divino"] = {
406155,
},
["Raio Divino"] = {
251614,
},
["Ativar Batida com Tentáculo"] = {
231386,
},
["Soul Shield Prevention Aura"] = {
231387,
232760,
},
["_JKL - test merge"] = {
231389,
},
["Quebrar o Vínculo"] = {
231391,
},
["Erupção Ardente"] = {
233025,
},
["Teleporte: Terraço da Lua Perene"] = {
231400,
231401,
},
["Alma Escravizada"] = {
231409,
},
["Patuá da Vida Pequeno"] = {
1239922,
},
["Patuá da Inércia Pequeno"] = {
1239917,
},
["Patuá da Força"] = {
1239915,
},
["Patuá da Destreza"] = {
1239913,
},
["Larry Soul"] = {
231425,
},
["Agouro Assassino do Umbralâmina"] = {
240982,
},
["Corcel Dourado do Grão-lorde"] = {
241853,
},
["Forma de Asaluna do Arquidruida"] = {
241857,
243612,
243616,
243619,
243719,
},
["Tormenta Furiosa do Clarividente"] = {
241852,
},
["Prévia de Armadura: Ouro"] = {
231449,
},
["Bombardeio Radiante"] = {
231452,
},
["Destruir Pináculo do Infortúnio"] = {
231457,
},
["Cutilada do Arcano"] = {
231461,
},
["Cria de Ceifador"] = {
231490,
},
["Spire of Woe - Damage Effect"] = {
231492,
231517,
},
["Escravizar Alma"] = {
231497,
233874,
240235,
},
["Feixe do Pináculo do Infortúnio"] = {
231498,
231516,
},
["Patuá Grande da Serpente"] = {
1239909,
},
["Patuá Grande do Impávido"] = {
1239903,
},
["Posicionando Bomba"] = {
231508,
},
["Boost Experience - Gryphon Safety Timer"] = {
231511,
},
["Boost Experience - Gryphon Safety Timer - Teleport"] = {
231515,
},
["Conversation: Nerus Appears"] = {
231520,
},
["Armor Cosmetic Spawn-In"] = {
231521,
},
["Bola de Enterrada Roxa"] = {
231529,
},
["Runa da Tortura"] = {
231531,
},
["Interromper Runa"] = {
231534,
},
["Golpe Castigante"] = {
470116,
},
["Temp Cutscene"] = {
231536,
234237,
326547,
326550,
},
["Force Reaction Demons"] = {
231537,
},
["Fio de Alarme"] = {
231539,
231540,
231553,
},
["Luz da Recomposição"] = {
231542,
},
["Long Range Trigger"] = {
231557,
},
["Helyatose"] = {
231561,
235130,
},
["Progress Update"] = {
231566,
},
["Kro'nak Appears"] = {
231569,
},
["Sopro do Draco"] = {
231572,
231573,
231574,
231575,
},
["Estatutário"] = {
231576,
231591,
231597,
231599,
},
["Teleporte de Masmorra PrG"] = {
231585,
232526,
232536,
233379,
233380,
234517,
284249,
306975,
324186,
337212,
361511,
},
["Diálogo de Introdução de Victória"] = {
231593,
},
["Colocando Oferenda"] = {
231600,
1239490,
},
["AI Cast - Placing Offering"] = {
231601,
},
["Ch 5 Intro Event Complete"] = {
231607,
231693,
},
["Acionou Gatilho da Área de Reunião de Alces"] = {
231608,
231609,
},
["Cosmetic - lift off"] = {
231613,
},
["Evocar Karam"] = {
231614,
231615,
},
["Dispensar Karam"] = {
231616,
},
["Slowfall Area Trigger"] = {
231617,
},
["Ameaças Ocultas"] = {
231621,
},
["Shot Taken Marker"] = {
231624,
},
["Sound Wave Trigger"] = {
231625,
},
["Chifre da Serpe Gélida"] = {
231629,
},
["Onda de Sente o Baixo!"] = {
231631,
},
["Fonte de Essência"] = {
353937,
},
["Marcou Ponto"] = {
231636,
},
["On Quest"] = {
231640,
},
["Criar Manifesto"] = {
231641,
},
["Gatilho de Sente o Baixo!"] = {
231643,
},
["Simular Vida"] = {
231734,
233144,
},
["Gatilho de Alcance de Enterrada"] = {
231650,
},
["Enterrar"] = {
231651,
311069,
},
["[DNT] Harbor Nightborne At Attention"] = {
231654,
},
["Long Range Override"] = {
231658,
},
["Dunk Range Override"] = {
231660,
},
["Sente o Baixo!"] = {
231662,
},
["Projetar Vida"] = {
231664,
231936,
231983,
232008,
232009,
},
["Rozzeleth Está Por Perto"] = {
231666,
},
["Disparada Aprimorada"] = {
231691,
},
["Voo para Costa Partida"] = {
231695,
},
["RP Visto"] = {
231697,
},
["Evocar Holograma"] = {
231698,
},
["Enviar Ping aos fenecidos"] = {
231699,
},
["Cosmetic Rising Souls"] = {
231700,
},
["Elementos do Fogo"] = {
231704,
},
["Evento de Ari"] = {
231706,
},
["Arcane Beam (Cosmetic)"] = {
231707,
235204,
236337,
},
["Sound Wave Passive"] = {
231711,
},
["Passiva de Sente o Baixo!"] = {
231713,
},
["Cosmetic - Visual Shell Shield"] = {
231715,
},
["Dispersando Energia Ígnea"] = {
231717,
237279,
},
["Inspecionar Orbe de Vidência da Vigia Crepuscular"] = {
231720,
},
["Vida Simulada"] = {
231724,
231767,
232355,
232362,
232363,
232365,
232366,
232367,
232369,
232370,
234172,
},
["Evocar Chefe Assassino"] = {
231728,
},
["Fumaça Desorientadora"] = {
231730,
},
["Ping Karam - Assassin Boss"] = {
231733,
},
["Devorar Alma"] = {
240014,
},
["Ping Karam - Run to Broken Shore"] = {
231739,
},
["Teleporte para Crisol Lunar"] = {
231740,
},
["Nightborne Soulstone Fel - Imprisoned"] = {
231745,
},
["Ventania Arcana"] = {
231747,
231759,
},
["Suplicando"] = {
231748,
338294,
},
["Aguardando Julgamento"] = {
231751,
},
["Lembrar Jogador"] = {
231758,
},
["Dissipar Runas"] = {
231761,
},
["Portal Effect: The Broken Shore"] = {
231763,
},
["Sensores de Precisão"] = {
231764,
},
["Mordida Mordaz"] = {
231772,
},
["Blackfeather Messenger Kill Credit"] = {
231776,
},
["Almôndega com Fome"] = {
231779,
231782,
},
["Enxame Asavil"] = {
231781,
},
["Kill Phase"] = {
231783,
244525,
},
["Enterrada"] = {
231789,
},
["Conflagrar Aprimorado"] = {
454550,
},
["Fire Wave 01"] = {
231797,
},
["kill credit"] = {
231798,
},
["Mensagem de Ly'leth 1"] = {
231801,
},
["Mensagem de Ly'leth 2"] = {
231802,
},
["Mensagem de Ly'leth 3"] = {
231803,
},
["Mensagem de Ly'leth 4"] = {
231804,
},
["Fire Wave 02"] = {
231805,
},
["Fire Wave 03"] = {
231806,
},
["Fire Wave 04"] = {
231807,
},
["Fire Wave 05"] = {
231808,
},
["Drenagem de Memória"] = {
231810,
},
["Summon Fire Elemental - Wave 01"] = {
231812,
},
["Bola de Enterrada Verde"] = {
231813,
},
["Bola de Enterrada Laranja"] = {
231814,
},
["Afogar Sectário"] = {
231815,
},
["Puxar Sectário"] = {
231816,
},
["Aguardando Julgamento: Invisibilidade de Criatura"] = {
231819,
},
["Levia Location Credit"] = {
231820,
},
["Levia Information  Credit"] = {
231821,
},
["Debulhando"] = {
231823,
},
["Canal Sagrado"] = {
231825,
245688,
468602,
},
["Ping Karam - Run to 3rd Loc"] = {
231826,
},
["Lâmina da Ira"] = {
281178,
},
["Colocar Bomba Arcana"] = {
231839,
231840,
},
["Arte da Guerra"] = {
231843,
},
["Brinquedinho de Morder do Guarm"] = {
231846,
235900,
},
["Usar Gema"] = {
231849,
},
["Queda Dimensional"] = {
231851,
},
["Fúria Desenfreada"] = {
231854,
231881,
231896,
247403,
1286945,
1301000,
1301007,
},
["Teleporte: Espiral Etérea"] = {
231857,
237663,
361504,
},
["Gema Ativada"] = {
231864,
232268,
232269,
232270,
},
["Proteção Fenecida"] = {
231866,
},
["Vazamento Desagradável"] = {
231867,
231875,
231879,
},
["Vínculo Galerozento"] = {
231869,
},
["Largar o Osso"] = {
231874,
231913,
232036,
235737,
},
["Dispersando Energia Ígnea - Raio Ígneo"] = {
231877,
},
["Teleporte: Nova Dalaran"] = {
231880,
},
["Teleporte: Costa Partida"] = {
231882,
232870,
},
["Fire Wave 01 - Missile 01"] = {
231891,
},
["Fire Wave 01 - Missile 02"] = {
231892,
},
["Fire Wave 01 - Missile 03"] = {
231893,
},
["Fire Wave 01 - Missile 04"] = {
231894,
},
["Transformação Enlouquecida Vil"] = {
231897,
},
["Fire Disc - Uninteractible Effect"] = {
231898,
},
["Variações de Humor"] = {
231903,
231905,
},
["Cuidar de Ferimentos"] = {
239950,
},
["Revés do Almôndega"] = {
231908,
},
["Cancel Elements of Fire Application"] = {
231909,
},
["Explosão de Portal"] = {
231916,
235046,
},
["Fingir de Morto Permanente (Queimado Arcano v2)"] = {
231918,
},
["Escudo de Mina Terrestre"] = {
231919,
},
["Implantes Oculares"] = {
231921,
},
["Summon Fire Elemental - Wave 02"] = {
231922,
},
["Fire Wave 02 - Missile 01"] = {
231923,
},
["Demônio de Teleporte"] = {
231927,
465783,
},
["Lançamento"] = {
231930,
},
["Reluzente"] = {
231940,
231965,
},
["Potencializar Portal"] = {
231942,
334994,
353540,
358684,
},
["Posicionando Disruptor"] = {
231944,
},
["Arco Inferior"] = {
231945,
},
["Arco Igual"] = {
231946,
},
["Arco Superior"] = {
231947,
},
["Azsuna 03 - Update"] = {
231949,
},
["Arinor Appears"] = {
231951,
},
["7.1.5 Class Hall - Brawlers - Fight One Success - Kill Credit"] = {
231964,
},
["Céu Simulado"] = {
231970,
281846,
},
["Evocar Disco de Fogo"] = {
231972,
},
["Evocar Disco de Gelo"] = {
231973,
},
["Evocar Disco Arcano"] = {
231974,
},
["Barreira Arcana do Reabastecimento"] = {
231982,
},
["Pingente de Pedravil"] = {
231984,
},
["Elementos Arcanos"] = {
231986,
},
["Disco Arcano - Efeito Sem Interação"] = {
231987,
},
["Cancel Elements of Arcane Application"] = {
231988,
},
["Destruição Sagrada"] = {
231989,
232001,
},
["Elementos Gélidos"] = {
231992,
},
["Disco Gélido - Efeito Sem Interação"] = {
231993,
},
["Cancel Elements of Frost Application"] = {
231994,
},
["Glifo do Corcel Confiável"] = {
231996,
},
["Desgaste Serrilhado"] = {
231998,
},
["Cancelar Projetar Vida"] = {
232005,
},
["Summon Fire Elemental - Wave 03"] = {
232011,
},
["Summon Fire Elemental - Wave 04"] = {
232012,
},
["Voar para Mardum"] = {
232013,
},
["Fire Wave 03 - Missile 01"] = {
232014,
},
["Fire Wave 03 - Missile 02"] = {
232015,
},
["Fire Wave 03 - Missile 03"] = {
232016,
},
["Fire Wave 04 - Missile 01"] = {
232018,
},
["Fire Wave 04 - Missile 02"] = {
232019,
},
["Summon Fire Elemental - Wave 05"] = {
232022,
},
["Fire Wave 05 - Missile 01"] = {
232024,
},
["Manto de Runas Lampejantes"] = {
232025,
},
["Frost Wave 01"] = {
232029,
},
["Frost Wave 02"] = {
232030,
},
["Frost Wave 03"] = {
232031,
},
["Frost Wave 04"] = {
232032,
},
["Frost Wave 05"] = {
232033,
},
["Dispersando Energia Gélida"] = {
232034,
237283,
},
["Campo de Decolagem"] = {
232041,
245081,
},
["Osso Estilhaçante"] = {
232048,
232050,
},
["Pegada Pestilenta"] = {
232051,
232052,
232053,
},
["Parede de Energia"] = {
232058,
},
["Piso de Energia"] = {
232059,
},
["Atrair"] = {
232061,
247026,
1249626,
1280043,
1281413,
1283696,
},
["Potencialização Sagrada"] = {
232067,
},
["Espírito Libertado"] = {
232069,
263291,
},
["Livro Emprateleirado"] = {
232070,
},
["Livro Grande Demais"] = {
232071,
},
["Kill Credit: Legion Portal Closed"] = {
232078,
},
["Terrie - Decal Test"] = {
232081,
},
["Ativar Sinalizador de Pulso Meridional"] = {
232082,
},
["Emprateleirar"] = {
232083,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 01"] = {
232088,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 02"] = {
232089,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 03"] = {
232090,
},
["Coletar Energia"] = {
232379,
253407,
1228108,
1228140,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 04"] = {
232091,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 05"] = {
232092,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 06"] = {
232093,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 07"] = {
232094,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 08"] = {
232095,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 09"] = {
232096,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 10"] = {
232097,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 11"] = {
232098,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 01"] = {
232099,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 02"] = {
232100,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 03"] = {
232101,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 04"] = {
232102,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 05"] = {
232103,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 06"] = {
232104,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 07"] = {
232105,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 08"] = {
232106,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 09"] = {
232107,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 10"] = {
232108,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 11"] = {
232109,
},
["Find Dash Target"] = {
232110,
},
["Portal das Terras do Fogo"] = {
232116,
232119,
232120,
},
["Enviar Ping para Thalyssra Atual Concluída"] = {
232117,
},
["Crown Visual"] = {
232122,
},
["Hydmall Aggro VO"] = {
232131,
},
["Hyrja Aggro VO"] = {
232132,
},
["Transformar: Vil"] = {
232133,
232140,
},
["Jabe Sangrento"] = {
232135,
},
["Garfos Dardejantes"] = {
232137,
232142,
232144,
},
["Criar Aranha Sobepedra"] = {
232138,
},
["Summon Frost Elemental - Wave 01"] = {
232139,
},
["Frost Wave 01 - Missile 01"] = {
232141,
},
["Sentidos Demoníacos"] = {
232143,
},
["Frost Wave 01 - Missile 02"] = {
232145,
},
["Frost Wave 01 - Missile 03"] = {
232146,
},
["Frost Wave 01 - Missile 04"] = {
232147,
},
["Frost Wave 01 - Missile 05"] = {
232148,
},
["Frost Wave 01 - Missile 06"] = {
232149,
},
["Kara Kazham!"] = {
232153,
232154,
},
["Library Phase Area Trigger"] = {
232155,
},
["Serviço Espectral"] = {
232156,
},
["Feixe de Sentinela"] = {
232160,
232180,
232415,
232421,
286703,
298245,
310986,
401089,
1277013,
},
["Start Conversation: Fel Hammer in Trouble"] = {
232164,
},
["AI Cast - Illidari Gateway"] = {
232171,
},
["Investida Berserk"] = {
232173,
},
["Conversa Concluída no Refúgio Minguante"] = {
232179,
},
["Investigate Ritual Credit"] = {
232181,
},
["Gorja Voraz"] = {
232183,
232184,
},
["Investigate Levia Notes Credit"] = {
232187,
},
["Investigate Succubi Book Credit"] = {
232188,
},
["Crystal Wave Event Credit"] = {
232189,
},
["_JKL - Targeting Test"] = {
232190,
},
["Rugido de Comando"] = {
232192,
239425,
239426,
239427,
448847,
1300220,
1300229,
1300245,
},
["Atropelo Berserk"] = {
232197,
232224,
},
["Blink Visual"] = {
232198,
},
["Teleporte: Câmara de Teste de Oculeth"] = {
232201,
},
["Evocar Cosemares"] = {
232204,
},
["Despawn Frost Elementals - Wave 01"] = {
232205,
},
["Digno"] = {
232214,
356415,
},
["Armadilha de Feixe Anímico"] = {
232218,
},
["Fervura"] = {
425517,
},
["Fechar Fenda Instável"] = {
232228,
},
["Dilaceração Espiritual"] = {
1273097,
},
["Em Nível Alto de Alerta"] = {
232234,
1224465,
},
["Enterrando"] = {
232238,
275166,
},
["Dominar Alma"] = {
232246,
},
["Violão de Doze Cordas"] = {
232247,
232596,
232597,
232598,
232599,
},
["A fuga: Explosão da Prisão Illidari"] = {
232248,
},
["Evocar Fenecido Mau"] = {
232251,
},
["Arremetida Jurássica"] = {
232252,
232261,
232267,
1259083,
1259085,
},
["Forçar Evocador a Evocar Fenecido Mau"] = {
232253,
},
["Essência de Titã"] = {
232255,
232258,
},
["7.1 Suramar Chapter Quests"] = {
232262,
},
["Localizar Alvo Atrás do Jogador"] = {
232263,
},
["Dash Buff"] = {
232266,
},
["Engrenagem Motorizada em Sentido Horário"] = {
232276,
},
["Engrenagem em Sentido Anti-horário"] = {
232280,
},
["Teleporte para Elisande"] = {
232284,
},
["Engrenagem em Sentido Horário"] = {
232283,
},
["Tontura Jurássica"] = {
232285,
},
["Teleportar para Câmara"] = {
232287,
},
["Teleporte para Gul'dan"] = {
232292,
},
["Determinação Jurássica"] = {
232293,
},
["Viajar ao Olho da Eternidade"] = {
232296,
},
["Speak with Kalec Credit"] = {
232298,
},
["Distância de visão"] = {
232299,
},
["Cancelar Distância de Visão"] = {
232300,
},
["Teste do Escolhido"] = {
232301,
},
["Azsuna 04 - Update"] = {
232303,
},
["Dentro"] = {
232304,
253226,
330891,
},
["Conversation - Felsoul Experiments Intro"] = {
232311,
},
["Conversation: Nerus Champion"] = {
232312,
},
["Conversation - Felsoul Experiments Final"] = {
232313,
},
["V.O Controller"] = {
232314,
},
["Contágio Vil"] = {
232326,
233070,
233074,
233376,
235860,
},
["Portão Sitiado - Introdução"] = {
232328,
},
["Portão Sitiado - Introdução, Limpeza"] = {
232329,
},
["Summon Frost Elemental - Wave 02"] = {
232335,
},
["Frost Wave 02 - Missile 01"] = {
232336,
},
["Frost Wave 02 - Missile 02"] = {
232337,
},
["Frost Wave 02 - Missile 03"] = {
232338,
},
["Frost Wave 02 - Missile 04"] = {
232339,
},
["Totem da Calha Curativa"] = {
232343,
232383,
},
["Totem da Proteção"] = {
232344,
232377,
},
["Totem Revigorante"] = {
232345,
232387,
},
["Reagrupamento dos Kvaldir"] = {
232346,
},
["Evocar Kor'vas"] = {
232347,
},
["Kor'vas Sangrespinho Está Perto"] = {
232348,
},
["Totem da Ferocidade"] = {
232349,
232380,
},
["Evocar Vandel"] = {
232351,
},
["Lady S'theno"] = {
232353,
235506,
235507,
235508,
235509,
},
["Punho de Magma"] = {
298969,
298971,
338331,
},
["Harmonia Astral"] = {
232378,
},
["Osso Predileto de Guarm"] = {
232391,
232393,
},
["Battle Camera"] = {
232392,
},
["Ryan's Test Spell 2"] = {
232394,
},
["Evocar Controlador de Eventos Onda"] = {
232395,
},
["Caixa-de-céu da Legion"] = {
232407,
},
["Corcel Iracundo Caótico do Senhor do Éter"] = {
232412,
241851,
},
["Rompendo Linhas de Meridiano"] = {
232413,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 01"] = {
232424,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 02"] = {
232426,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 03"] = {
232427,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 04"] = {
232428,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 05"] = {
232429,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 06"] = {
232430,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 07"] = {
232431,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 08"] = {
232432,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 09"] = {
232433,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 10"] = {
232434,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 01"] = {
232436,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 02"] = {
232437,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 03"] = {
232438,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 04"] = {
232439,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 05"] = {
232440,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 06"] = {
232441,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 07"] = {
232442,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 08"] = {
232443,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 09"] = {
232444,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 10"] = {
232445,
},
["Axioma Corrompido"] = {
232449,
232452,
},
["Sair da Instância Imperceptível"] = {
232456,
},
["Teleporte: Baluarte da Noite"] = {
262338,
265577,
},
["Evocar Minerva"] = {
232458,
236456,
},
["Ping Mother"] = {
232459,
},
["Minerva Está Perto"] = {
232460,
},
["Disco Flutuante de Aprendiz"] = {
232461,
},
["7.1 Raid Trial of Valor - Bonus Roll Loot - Boss 01"] = {
232462,
},
["7.1 Raid Trial of Valor - Bonus Roll Loot - Boss 02"] = {
232463,
},
["7.1 Raid Trial of Valor - Bonus Roll Loot - Boss 03"] = {
232464,
},
["7.1 Raid Trial of Valor - Bonus Roll Prompt - Boss 01"] = {
232466,
},
["7.1 Raid Trial of Valor - Bonus Roll Prompt - Boss 02"] = {
232467,
},
["7.1 Raid Trial of Valor - Bonus Roll Prompt - Boss 03"] = {
232468,
},
["Teleporte: Entrada do Raide"] = {
232470,
},
["Conversa no Baluarte da Noite"] = {
232475,
},
["Play Scene 1"] = {
232480,
232486,
},
["Cancel Auras and Clean Up"] = {
232481,
},
["Camera 01 Aura - Graveyard"] = {
232487,
},
["Camera 02 Aura - North Road"] = {
232489,
},
["Switch Camera"] = {
232490,
232524,
},
["Brian's LFG Dungeon Teleport"] = {
232492,
},
["Gatilho de Área de Projétil"] = {
232503,
},
["Evocar Tocha Sombria"] = {
232505,
},
["Shadow Torch Area Trigger"] = {
232506,
},
["Encontrar Tocha Sombrias"] = {
232507,
},
["Missile Charge to Torch"] = {
232509,
},
["Play Scene 2"] = {
232515,
232516,
},
["Erguer Daumyr"] = {
232517,
236415,
},
["Cancel Timer Bar"] = {
232518,
},
["Obter Unidade de Jogador"] = {
232522,
233508,
234363,
},
["Estrelas Agonizantes"] = {
232546,
410544,
410559,
},
["Astromancer Stars Pre-Combat Visual [DO NOT TRANSLATE]"] = {
232550,
},
["Teleport from Ship [DNT]"] = {
232558,
234203,
},
["Backup if Quest Complete"] = {
232560,
},
["Minerva Cavalga Prolemadre"] = {
232561,
},
["Play Scene 3"] = {
232562,
232563,
},
["Verificação de Falconete do Celesfogo"] = {
232564,
},
["Forçar Lançamento: Verificação de Falconete do Celesfogo"] = {
232565,
},
["Fire Wave 01 - Missile 05"] = {
232567,
},
["Fire Wave 01 - Missile 06"] = {
232568,
},
["Chuva de Brasas"] = {
232574,
410537,
410538,
421329,
},
["Tranca de Porta"] = {
232575,
},
["Canalizar Visual do Totem Revigorante"] = {
232577,
},
["Canalizar Visual do Totem da Ferocidade"] = {
232578,
},
["Canalizar Visual do Totem da Proteção"] = {
232579,
},
["Teleporte de Odyn"] = {
232580,
232581,
},
["Teleporte Escolhido"] = {
232582,
232583,
},
["Play Scene 4"] = {
232589,
232590,
},
["Pronto Para Decolar"] = {
232595,
},
["Visual de Aparecimento de Illidan em Helheim"] = {
232611,
},
["Visual do Prisma da Alma"] = {
232616,
},
["Visibilidade de Kor'vas na Sacada"] = {
232619,
},
["Visibilidade de Kor'vas na Sacada - Cancelar Aura"] = {
232620,
},
["Alterar com Estilhaço de Alma"] = {
232626,
232627,
},
["Seguidora: Lady S'theno"] = {
232628,
},
["Masmorra de Batalha de Mascotes: Caverna Ululante"] = {
232629,
},
["Queda Dimensional Queda Média"] = {
232630,
},
["Cenário: Bichos Ululantes"] = {
232631,
},
["Rain of Embers - Area Creator"] = {
232638,
},
["Saltar para Cenário da Fúria"] = {
232639,
232731,
232825,
},
["Baile de Máscaras: Manassabre"] = {
232641,
},
["Disfarce de Manassabre do Arcanista"] = {
232644,
},
["Atordoamento de Estilhaço de Alma"] = {
232651,
232655,
},
["Uma Noite em Karazhan"] = {
232663,
},
["Título de Diretor"] = {
232676,
},
["Ghost Equipment Cosmetic"] = {
232686,
},
["Ping Soul Well 0"] = {
232688,
},
["Ping Soul Well 1"] = {
232689,
},
["Ping Soul Well 2"] = {
232690,
},
["Ping Soul Well 3"] = {
232691,
},
["Ping Soul Well 4"] = {
232693,
},
["Ping Soul Well 5"] = {
232694,
},
["Ghost Beam Cosmetic"] = {
232695,
232715,
232716,
250528,
250625,
},
["Teleporte para o Pátio"] = {
232703,
},
["Teleporte para as Catacumbas"] = {
232705,
},
["Transformação: Chefe Guerreiro"] = {
232710,
},
["Transformação: Necrólito"] = {
232711,
},
["Transformação: Bruxo"] = {
232712,
},
["Transformação: Lobo"] = {
232713,
},
["Chefe Vraikal Cavalga Draco"] = {
232714,
},
["Reverse Cast Ride"] = {
232720,
},
["Tornado Cortante"] = {
232723,
232732,
234548,
234809,
234821,
},
["Fire Wave 03 - Missile 04"] = {
232734,
},
["Fire Wave 03 - Missile 05"] = {
232735,
},
["Fire Wave 03 - Missile 06"] = {
232736,
},
["Fire Wave 03 - Missile 07"] = {
232737,
},
["Fire Wave 03 - Missile 08"] = {
232738,
},
["Gorja Devoradora"] = {
232745,
232819,
232884,
232886,
233389,
244561,
247116,
247117,
247120,
287509,
},
["Evocar Ossunet"] = {
232756,
},
["Chamar Vellius"] = {
232757,
},
["Mente Dominada"] = {
232759,
},
["Reduzir Escudo da Alma"] = {
232763,
},
["Kill Credit - Entered Breach Portal"] = {
232766,
},
["Masquerade Completed - Criteria Check"] = {
232768,
},
["Pedravil Recuperada"] = {
232778,
232815,
232817,
},
["First Aid - Singed Note Credit"] = {
232783,
},
["First Aid - Singed Letter Credit"] = {
232784,
},
["First Aid - Singed Plea Credit"] = {
232785,
},
["First Aid - Fevered Note Credit"] = {
232786,
},
["First Aid - Fevered Letter Credit"] = {
232787,
},
["First Aid - Fevered Plea Credit"] = {
232788,
},
["First Aid - Fevered Prayer Credit"] = {
232789,
},
["First Aid - Fevered Request Credit"] = {
232790,
},
["First Aid - Crumpled Letter Credit"] = {
232791,
},
["First Aid - Crumpled Note Credit"] = {
232792,
},
["First Aid - Crumpled Request Credit"] = {
232793,
},
["First Aid - Bloody Letter Credit"] = {
232794,
},
["First Aid - Bloody Note Credit"] = {
232795,
},
["First Aid - Bloody Plea Credit"] = {
232796,
},
["First Aid - Bloody Prayer Credit"] = {
232797,
},
["First Aid - Bloody Request Credit"] = {
232799,
},
["Aura de Pedravil"] = {
232813,
},
["7.0 Raid Nighthold - Determination Line Push Loot - Boss 06"] = {
232816,
},
["Eu Escolho Você!"] = {
232828,
232831,
},
["Reiniciar Aparição de Hati"] = {
232830,
},
["Cintilação Peculiar"] = {
232847,
},
["Fist Bump"] = {
232854,
},
["Pouso Seguro"] = {
232856,
338335,
},
["Fúria dos Céus"] = {
232861,
340708,
384656,
},
["Complete Flight - Speak Trigger"] = {
232862,
},
["Concluir Voo"] = {
232863,
232864,
},
["Zerar Medidor de Poder - Próprio"] = {
232865,
},
["Bolacha"] = {
232871,
},
["Summon Fel Creep Area Triggers"] = {
232869,
},
["7.1 Raid Trial of Valor - Artifact Power - Boss 01"] = {
232873,
},
["Flare Gun - Aura"] = {
232874,
232875,
},
["Essência de Niuzao"] = {
232876,
232877,
},
["Remover Bolacha"] = {
232878,
},
["Completamente Carregado"] = {
401169,
},
["Devorar Tudo"] = {
232885,
240430,
240438,
},
["Gatilho de Área de Muro"] = {
232887,
},
["[DND] Cleanup"] = {
232895,
252318,
},
["Disparo de Fogovil"] = {
232897,
233733,
233753,
},
["Bombardeio de Fogovil"] = {
232898,
233743,
233751,
},
["Screen Effect - Saturated"] = {
232900,
},
["Screen Effect - Night Vision"] = {
232901,
},
["Tinta Maculadora"] = {
232902,
232903,
232918,
233302,
234178,
},
["Ocultar Kor'vas"] = {
232904,
},
["Start Conversation: Stormstout Brewery in Trouble"] = {
232906,
},
["Nuvem de Neve"] = {
232907,
400716,
},
["Snowfall Cloud (Large)"] = {
232908,
},
["Voar para Cervejaria Malte do Trovão"] = {
232910,
},
["[DNT] Arluelle Interact"] = {
232911,
},
["Tinta Nojenta"] = {
232919,
},
["Chapéu Vermelho Genérico de Véu de Inverno"] = {
232920,
},
["Voar de Pipa para Cervejaria Malte do Trovão"] = {
232926,
},
["Boost 2.0 [Hunter|Survival] - Watcher"] = {
232927,
},
["Summon Tak-Tak's Kite (TO Stormstout Brewery Scenario)"] = {
232928,
},
["Set Spell Template"] = {
232953,
},
["Something's Not Quite Right Cleanup"] = {
232976,
},
["Pisar em Larva Voraz"] = {
232981,
},
["Chapéu da CervaFest"] = {
232983,
},
["Cosmetic Nature Cast"] = {
232989,
},
["Cosmetic - Magic Channel Omni"] = {
232992,
},
["Draw Power - Mythic - Clean Up"] = {
233002,
},
["Aura de Flamavil"] = {
251414,
},
["Apontando"] = {
233007,
387778,
391541,
422992,
},
["Evocar Tanoeiro Pandaren"] = {
233014,
},
["Temp Fel Shader"] = {
233026,
},
["Contenção de Cadáver"] = {
233033,
},
["7.1 PTR Only Suramar Catchup"] = {
233032,
},
["Viloc"] = {
233034,
233040,
233041,
233114,
237547,
},
["Caçador Viloc"] = {
233039,
},
["Evocar Murgulis"] = {
233047,
233049,
},
["Explosão da Porta da Cervejaria"] = {
233051,
},
["[DNT] Quest Fix for Broken Warlock Dest Artifacts"] = {
233056,
},
["Ardência Infernal"] = {
233078,
},
["Caçador Viloc Voando"] = {
233063,
},
["Armadura Abrasiva"] = {
233071,
},
["Bacalhau Maculado"] = {
233072,
},
["Verificação de Área do Bacalhau Maculado"] = {
233073,
},
["Hide Ward A"] = {
233076,
},
["Ward Visual"] = {
233077,
},
["Ping Almai"] = {
233079,
},
["Queimem Tudo!"] = {
233080,
},
["Aura de Aparecimento de Goroth"] = {
233081,
},
["Eye of Aman'thul Ward Tracing"] = {
233087,
},
["Gerar Explosão da Legião"] = {
233089,
},
["Spawn Aura"] = {
233090,
308571,
},
["Palavra Sombria"] = {
233095,
},
["Clear Quest"] = {
233096,
},
["Cura não Testada"] = {
233099,
233100,
233105,
233106,
},
["Peixe Detectado"] = {
233109,
},
["Largar Comida de Murloc"] = {
233115,
233116,
},
["Lembrete Incerto"] = {
233117,
},
["Malfurion Cavalga Malorne"] = {
233118,
},
["Bacalhau Maculado Ardente"] = {
233120,
},
["Zemorath Aparece"] = {
233125,
},
["Transformar Mascote de Batalha"] = {
233130,
},
["Olhos do Triunvirato"] = {
233136,
},
["Tomou Cerva Tempestuosa"] = {
233137,
},
["Missões de Arqueologia"] = {
233138,
233149,
},
["Raios de Luz"] = {
233143,
241623,
241627,
},
["Teleporte: Saída Secreta"] = {
233151,
233152,
},
["Ping Naga Brute"] = {
233157,
},
["Gerar Temporizador"] = {
233166,
},
["Mage - Follower Visibility Aura"] = {
233169,
},
["Quebrada de Mente"] = {
233171,
233174,
233186,
233187,
233212,
},
["Evocar Cervejeira Almai"] = {
233172,
},
["Cervejeira Almai"] = {
233173,
},
["Ping Almai - Upstairs 1"] = {
233178,
},
["Eriçado"] = {
233179,
},
["Ping Almai - Upstairs 2"] = {
233180,
},
["Ping Almai - Downstairs 1"] = {
233181,
},
["Ping Almai - Downstairs 2"] = {
233182,
},
["Ping Almai - Stage 3 Door"] = {
233183,
},
["Ping Almai - Stage 3 Ready to Exit"] = {
233184,
},
["Cria de Gzzaj"] = {
233185,
233197,
233198,
233199,
},
["Bebendo Cerva Tempestuosa"] = {
233188,
},
["Ping Almai - Stage 3 Start"] = {
233189,
},
["Evocar Sigryn"] = {
233207,
233208,
240397,
240503,
},
["Ping Almai - Stage 4 Start"] = {
233215,
},
["Legado de Skovald"] = {
233222,
},
["Gossip Option 1 Aura"] = {
233223,
},
["Perseguição Horripilante"] = {
233224,
233225,
233227,
236110,
236111,
},
["Rede da Assassina"] = {
233230,
},
["Salto da Varanda"] = {
233233,
233238,
},
["Armado!"] = {
233239,
},
["Cria do Demônio"] = {
233240,
241409,
251298,
},
["Beber Cerva Tempestuosa"] = {
233241,
},
["Uma Trégua Temporária"] = {
233251,
236683,
},
["Summon Fire Elemental Add - Wave 05"] = {
233252,
},
["Fire Add - Wave 05 - Missile 01"] = {
233253,
},
["Fire Add - Wave 05 - Missile 02"] = {
233254,
},
["Fire Add - Wave 05 - Missile 03"] = {
233255,
},
["Fire Add - Wave 05 - Missile 04"] = {
233256,
},
["Fire Add - Wave 05 - Missile 05"] = {
233257,
},
["Fire Add - Wave 05 - Missile 06"] = {
233258,
},
["Fire Add - Wave 05 - Missile 07"] = {
233259,
},
["Fire Add - Wave 05 - Missile 08"] = {
233260,
},
["Credit - Talk to Priestess"] = {
233262,
},
["Graça de Aviana"] = {
233265,
},
["Chuva de Enxofre"] = {
233266,
238587,
238659,
},
["Aura de Não Interação - Chefe de Fogo"] = {
233267,
},
["Estrela Estilhaçante"] = {
233269,
233272,
233274,
233279,
233289,
233290,
235943,
},
["Screen Effect - Red"] = {
233271,
},
["Glifo de Florescer Crepuscular"] = {
233275,
},
["Screen Effect - B&W"] = {
233276,
},
["Nova Estilhaçante"] = {
304230,
},
["Planador"] = {
233286,
233287,
384739,
387566,
401643,
},
["Paranoico"] = {
233292,
290021,
},
["Fire Disc - Dissolve In"] = {
233300,
},
["Rasgo da Fissura"] = {
233303,
1264465,
1264496,
},
["Gingado Tosco"] = {
233307,
233309,
},
["Screen Effect Cover"] = {
233311,
},
["Beemote Estranho"] = {
233313,
},
["Screen Effect - Pen & Ink"] = {
233320,
},
["Screen Effect - Nether"] = {
233321,
},
["Screen Effect - Death"] = {
233322,
},
["Screen Effect - Yellow"] = {
233323,
},
["Screen Effect - Purple"] = {
233326,
},
["Screen Effect - Icy"] = {
233327,
},
["Engenhoca de Distração de Recarga Ativa"] = {
233329,
},
["Conversation - Enter Vault"] = {
233336,
},
["Controlador Vis"] = {
233338,
},
["Cancelar Controlador Vis"] = {
233339,
},
["É Mesmo um Druida"] = {
233340,
},
["Ping Almai - Stage 5 Trigger 1"] = {
233341,
},
["Desaparecer Clones"] = {
233347,
269293,
283611,
334281,
339330,
339416,
},
["Dissipar Aura - Fogo"] = {
233349,
},
["Verificação de Missão"] = {
233350,
233352,
286785,
},
["Dissipar Aura - Arcano"] = {
233351,
},
["Dissipar Aura - Gelo"] = {
233353,
},
["Conversation - Eyir RP"] = {
233354,
233846,
233847,
},
["Sigryn - Correr e Ajoelhar"] = {
233355,
},
["Sigryn - Apagar RP"] = {
233356,
},
["Sigryn - Sair da Câmara"] = {
233357,
},
["Reiniciar Computador"] = {
233369,
},
["Barril de Pólvora Vazando"] = {
233370,
},
["Olhar de Aman'Thul"] = {
233373,
233375,
233377,
233378,
},
["Phase Prereq - Runeseer"] = {
233381,
},
["Cavalo Estranho"] = {
233392,
},
["Proteção Mítica"] = {
233393,
},
["Arma Rúnica Energizada"] = {
233394,
},
["Fúria de Gul'dan"] = {
233398,
},
["Remover Fluido Malevo"] = {
233399,
239147,
},
["Rajada Vil"] = {
233407,
251322,
465607,
},
["Última Dança"] = {
233412,
},
["Foice de Osso"] = {
233420,
233423,
},
["Dispersando Energia Arcana"] = {
233424,
237271,
},
["Passar a Foice"] = {
233426,
},
["Fase de Morte - Vidente das Runas"] = {
233427,
},
["Golpes Frígidos"] = {
233429,
233548,
233553,
},
["Tormento Insuportável"] = {
233430,
243324,
},
["Penas Calcificadas"] = {
233431,
233432,
233435,
},
["Phase Prereq - Drekirjar"] = {
233437,
},
["[DNT] Feltotem Cosmetics"] = {
233439,
},
["Fumaça-relâmpago"] = {
233440,
233442,
},
["Cabeça Falante de Kalec – Primeira Onda Concluída"] = {
233445,
},
["Reforma Sombria"] = {
233449,
},
["Ativar Minerva"] = {
233450,
237673,
},
["Evocar Barril de Cerva Tempestuosa"] = {
233452,
},
["Barril de Cerva Tempestuosa"] = {
233453,
235818,
237331,
},
["Fase de Morte - Drekirjar"] = {
233454,
},
["Battle Pet Companion Resummon"] = {
233470,
233471,
},
["Ira de Kruul"] = {
233472,
237381,
237382,
},
["Matar Cenário"] = {
233480,
233501,
233793,
234400,
},
["Kill Credit: Talk to Maximillian"] = {
233491,
},
["Kill Credit: Kneel to Maximillian"] = {
233493,
},
["Marcador da Caminhada Temporal em Brumas"] = {
233840,
},
["Rastreador de Morte"] = {
233500,
},
["Sobrecarregar Geradores do Motor"] = {
233505,
},
["Teleporte: Torre de Tauriel"] = {
233510,
},
["Conversation: Become Champion"] = {
233513,
},
["Visual de Chegada de Teleporte"] = {
233522,
},
["Lamaçal Ensopado"] = {
233526,
},
["Bora Ficar Esquisito"] = {
233527,
233536,
},
["Conversation - Part II"] = {
233528,
},
["Poder Devolvido"] = {
233531,
233533,
233552,
},
["Cancel Aura Stack (Override Points)"] = {
233532,
},
["Chamado da Sereia"] = {
233535,
},
["Segurar Livro"] = {
233538,
338341,
},
["CABUM"] = {
233546,
},
["Ativar Pilar"] = {
233555,
},
["Noromonde Aparece"] = {
233557,
},
["Evocar Clone Adormecido"] = {
233561,
},
["Clonar Jogador"] = {
233562,
255571,
255572,
255573,
262594,
342876,
},
["Aplicando Raiz-de-mana"] = {
233571,
},
["Frost Wave 01 - Missile 07"] = {
233574,
},
["Frost Wave 01 - Missile 08"] = {
233575,
},
["Frost Wave 01 - Missile 09"] = {
233576,
},
["Tempestade Congelante"] = {
336380,
363544,
},
["General Trigger 99 to Navarroggs"] = {
233836,
},
["Fortificado em Chamas"] = {
233581,
},
["Atualização de Missão"] = {
233587,
239329,
},
["Imunidade a Incitar Pânico"] = {
233600,
},
["Visual de Item - Máscara de Katum"] = {
233616,
},
["Souls For The Soulstone: Soulstone Ping"] = {
233619,
},
["Almas para a Pedra da Alma: Míssil Espectral"] = {
233622,
},
["Tess Está Por Perto"] = {
233627,
},
["Evocar Tess"] = {
233637,
291975,
291976,
292216,
292457,
292467,
292468,
428720,
428722,
},
["Evocar Lilian"] = {
233638,
273875,
},
["Lilian Está Perto"] = {
233639,
},
["Varredura Limpa"] = {
233640,
},
["Comandante da Queda da Legião"] = {
233641,
},
["Broken Shore Assistance Proc"] = {
233642,
},
["Credit - Torvald Found"] = {
233646,
},
["Cosmetic - Fel Ball Channeling"] = {
233661,
},
["Voar Para Baixo do Castelo Corvo Negro"] = {
233668,
},
["Almoço pra Família"] = {
233669,
233671,
233676,
},
["Vulnerável a Fogo"] = {
233672,
},
["Efeito de Desembaraço"] = {
233674,
},
["Guardião Para o Topo da Rampa"] = {
233678,
},
["Dissolver Teleporte"] = {
233684,
},
["Ignorar Cor da Barra de Energia"] = {
233685,
272625,
272626,
272627,
272830,
284225,
284429,
290273,
290392,
290536,
292658,
299970,
301659,
301660,
301661,
},
["Summon Small Frost Elemental - Wave 03"] = {
233686,
},
["Frost Wave 03 - Missile 01"] = {
233687,
},
["Summon Big Frost Elemental - Wave 03"] = {
233688,
},
["Frost Wave 03 - Missile 02"] = {
233689,
},
["Frost Wave 03 - Missile 03"] = {
233691,
},
["Frost Wave 03 - Missile 04"] = {
233692,
},
["Frost Wave 03 - Missile 05"] = {
233694,
},
["Frost Wave 03 - Missile 06"] = {
233695,
},
["Summon Big Frost Elemental - Wave 04"] = {
233711,
},
["Summon Small Frost Elemental - Wave 04"] = {
233712,
},
["Frost Wave 04 - Missile 01"] = {
233713,
},
["Frost Wave 04 - Missile 02"] = {
233714,
},
["Frost Wave 04 - Missile 03"] = {
233715,
},
["Frost Wave 04 - Missile 04"] = {
233716,
},
["Frost Wave 04 - Missile 05"] = {
233717,
},
["Frost Wave 04 - Missile 06"] = {
233718,
},
["Frost Wave 04 - Missile 07"] = {
233720,
},
["Frost Wave 04 - Missile 08"] = {
233721,
},
["Pular Para os Salões da Bravura"] = {
233729,
233730,
},
["Orientação de Eyir"] = {
233731,
233869,
},
["Evocar Serviçal"] = {
233734,
233776,
239505,
241445,
395674,
},
["Transformar: Rainha"] = {
233735,
233745,
},
["Código de Autodestruição A"] = {
233736,
},
["Código de Autodestruição B"] = {
233738,
},
["Ativar Defeito"] = {
233749,
},
["Armadura de Penaférrea"] = {
233752,
},
["Guardião Celestial"] = {
233754,
234081,
},
["Tomar Arma"] = {
233759,
},
["Summon Big Frost Elemental - Wave 05"] = {
233761,
},
["Frost Wave 05 - Large Missile"] = {
233762,
},
["Evocar a Fúria do Gelo"] = {
233763,
},
["Summon Small Frost Elemental - Wave 05"] = {
233764,
},
["Controlar as Brumas"] = {
233765,
233766,
233954,
},
["Frost Wave 05 - Small Missile - North"] = {
233767,
},
["Frost Wave 05 - Small Missile - South"] = {
233768,
},
["Frost Wave 05 - Small Missile - East"] = {
233769,
},
["Frost Wave 05 - Small Missile - West"] = {
233770,
},
["Evocar Fagulhas de Gelo"] = {
233771,
},
["Summon Final Boss - Wave 05"] = {
233772,
},
["Frost Wave 05 - Missile 01"] = {
233773,
},
["Cancelar Dispersar"] = {
233774,
},
["Remover Barril de Pólvora Vazando"] = {
233775,
},
["Ataque de Fogovil"] = {
233778,
240517,
240819,
240823,
252502,
252503,
},
["Conversation - Bloodtotem Shout"] = {
233779,
},
["Champions: Summon Vehicle TEST"] = {
233781,
},
["Kill Credit -  Encountered Final Boss Outside [DNT]"] = {
233789,
},
["Evoca o Lorde Darius"] = {
233791,
},
["Kill Credit: Rally the Troops"] = {
233802,
234540,
234541,
},
["Fire Add - Wave 05 - Return Missile"] = {
233803,
},
["Teleport to Dual Boss Scenario [DNT]"] = {
233804,
},
["Chefe do Fogo – Reformar"] = {
233806,
},
["Atacar Barreira"] = {
233807,
233809,
264330,
264331,
},
["Teleport to Dual Boss Scenario Free [DNT]"] = {
233808,
361510,
},
["Trashy Cosmetic"] = {
233813,
233815,
233819,
},
["Linha de Meridiano"] = {
233817,
},
["_JKL - Transform suppression test"] = {
233818,
},
["Controlador de Música do Raide da Tumba"] = {
233824,
},
["Raiz-de-mana"] = {
233829,
},
["Ninho Queimando"] = {
233833,
},
["Maximiliano de Vila Norte"] = {
233834,
233972,
234868,
234870,
234871,
234872,
},
["[DNT]Teleport: To Navarrogg"] = {
233837,
},
["Fratura de Meridiano"] = {
233841,
},
["Lixo"] = {
233842,
324354,
1253980,
},
["Clona na Caverna"] = {
233843,
},
["Transformar - Sigryn Normal"] = {
233848,
},
["Eitrigg"] = {
233853,
234904,
234905,
234906,
234908,
},
["Lorde Darius Crowley"] = {
233854,
},
["Protocolo de Purificação"] = {
234755,
241008,
295293,
295351,
295363,
299343,
299346,
316972,
},
["Eitrigg Resgatado"] = {
233857,
},
["Explosão de Ninho de Falcossauro"] = {
233858,
},
["Dissipar Ocultação"] = {
233859,
},
["Credit - Sigryn"] = {
233860,
},
["Chapéu de Canela"] = {
233861,
},
["Bafo de Dragão Aprimorado"] = {
233871,
233880,
},
["Despachado"] = {
233864,
},
["Saltar para a Câmara de Eyir"] = {
233866,
233867,
},
["[DNT] Kill Credit - Dual Boss Scenario Complete"] = {
233870,
},
["Conversation - End RP"] = {
233876,
},
["Feixe Vinculador"] = {
233878,
},
["[DNT]Teleport: Out of Dual Boss Scenario"] = {
233879,
},
["Pista do Disco de Fogo"] = {
233884,
},
["Priest Mount Scenario"] = {
233888,
},
["Evocar Kvaldir"] = {
233891,
240175,
},
["Berserker Kvaldir"] = {
233892,
},
["Escuridão Sufocante"] = {
339474,
341850,
416236,
1286954,
1286955,
1286958,
1300247,
1302949,
1303392,
1310730,
},
["Lorde Darius Resgatado"] = {
233896,
},
["Solo Protegido"] = {
233897,
},
["Squish Roach Aura"] = {
233898,
},
["Pisar na Barata"] = {
233899,
},
["Empurrar Item - Pelego Pestilento de Nythendra"] = {
233902,
},
["Cabeça Falante de Kalec – Segunda Onda de Fogo Completada"] = {
233904,
},
["Cabeça Falante de Kalec – Quarta Onda de Fogo Completada"] = {
233905,
},
["Cabeça Falante de Kalec – Segunda Onda de Gelo Completada"] = {
233906,
},
["Cabeça Falante de Kalec – Quarta Onda de Gelo Completada"] = {
233907,
},
["Cabeça Falante de Kalec – Segunda Onda Arcana Completada"] = {
233908,
},
["Cabeça Falante de Kalec – Quarta Onda Arcana Completada"] = {
233909,
},
["Summon Arcane Elemental - Wave 01"] = {
233910,
},
["Arcane Wave 01 - Missile 01"] = {
233911,
},
["Arcane Wave 01"] = {
233912,
},
["Arcane Wave 02"] = {
233913,
},
["Arcane Wave 03"] = {
233914,
},
["Arcane Wave 04"] = {
233915,
},
["Arcane Wave 05"] = {
233916,
},
["Arcane Wave 01 - Missile 02"] = {
233918,
},
["Arcane Wave 01 - Missile 03"] = {
233919,
},
["Arcane Wave 01 - Missile 04"] = {
233920,
},
["Arcane Wave 01 - Missile 05"] = {
233921,
},
["Arcane Wave 01 - Missile 06"] = {
233922,
},
["Summon Arcane Elemental - Wave 02"] = {
233927,
},
["Arcane Wave 02 - Missile 01"] = {
233928,
},
["Summon Arcane Elemental - Wave 03 - Small"] = {
233929,
},
["Summon Arcane Elemental - Wave 03 - Big"] = {
233930,
},
["Arcane Wave 03 - Missile 01"] = {
233931,
},
["Arcane Wave 03 - Missile 02"] = {
233932,
},
["Arcane Wave 03 - Missile 03"] = {
233933,
},
["Arcane Wave 03 - Missile 04"] = {
233934,
},
["Arcane Wave 03 - Missile 05"] = {
233935,
},
["Summon Arcane Elemental - Wave 04"] = {
233936,
},
["Arcane Wave 04 - Missile 01"] = {
233937,
},
["Arcane Wave 04 - Missile 02"] = {
233938,
},
["Summon Arcane Elemental - Wave 05"] = {
233939,
},
["Arcane Wave 05 - Missile 01"] = {
233940,
},
["Dominância do Arcano"] = {
233941,
},
["Dominância do Fogo"] = {
233942,
},
["Dominância do Gelo"] = {
233943,
},
["Teleporte: Mil Agulhas"] = {
233947,
},
["Dissolver Prisão de Luz"] = {
233948,
},
["Chamar Kvaldir"] = {
233949,
233967,
233969,
234652,
240177,
},
["Potencialização da Matriz"] = {
233961,
},
["Evocar Guarda de Honra"] = {
233968,
},
["Saltar para o Pântano"] = {
233982,
233985,
233988,
},
["Cena: Mephistroph Chega"] = {
233986,
},
["Ping Kvaldir"] = {
233987,
233990,
233991,
},
["Evocar Chaves"] = {
233989,
},
["Desestabilizar Portais"] = {
233993,
},
["Cabeça Falante de Kalec – Primeiro Disco Concluído"] = {
233998,
},
["Cabeça Falante de Kalec – Dois Discos Concluídos"] = {
233999,
},
["Cabeça Falante de Kalec – Todos os Discos Concluídos"] = {
234000,
},
["Concentração Duradoura"] = {
234002,
},
["Resonating Energy - Cosmetic Aura 01"] = {
234004,
},
["Toque de Sargeras"] = {
240834,
240840,
},
["Resonating Energy - Cosmetic Aura 02"] = {
234010,
},
["Ataque Motivado"] = {
234016,
234039,
234128,
240789,
},
["Resonating Energy - Cosmetic - Send Event"] = {
234017,
},
["Gerar Montaria Arcana"] = {
234020,
},
["Kalecgos to Kalec Transform"] = {
234026,
},
["Player Force Cast - Summon Mount"] = {
234027,
},
["Favor de Odyn"] = {
234030,
},
["Arena Low Health Cooldown Aura"] = {
234031,
},
["Gatilho de Reação da Arena da Lâmina Afiada"] = {
234032,
},
["Evento de Jogo da Arena da Lâmina Afiada"] = {
234033,
},
["Gerar Montaria de Fogo"] = {
234035,
},
["Gerar Montaria de Gelo"] = {
234036,
},
["Viajar para o Salão da Ordem dos Magos"] = {
234037,
},
["Os Olhos de Odyn Estão em Você"] = {
234040,
},
["Avatar de Odyn"] = {
234043,
234044,
},
["Salva de Flechas"] = {
234051,
234058,
},
["Kill Credit -  Found Marshlands [DNT]"] = {
234056,
},
["Caos Liberado"] = {
234057,
239482,
275147,
347461,
347462,
},
["Aliado de Odyn"] = {
234070,
},
["Romper Realidades"] = {
234085,
234090,
235413,
235471,
},
["Salto Forjado em Tempestade"] = {
234086,
234091,
234092,
234093,
234096,
234097,
234098,
234099,
234100,
},
["Confrontado"] = {
234095,
},
["Repreensão Farpada"] = {
234108,
},
["Fardo do Poder"] = {
234119,
234121,
234327,
451035,
451049,
},
["Teleporte para a Costa Partida"] = {
234123,
},
["Viajar para Stratholme"] = {
234130,
},
["Correr pra Casa"] = {
234132,
},
["Atordoamento Vil"] = {
234136,
},
["AI Cast AoE"] = {
234139,
280221,
280224,
280226,
280231,
280233,
280234,
280235,
280237,
280242,
280247,
280266,
280272,
280281,
280347,
280356,
280363,
280648,
280649,
280650,
280651,
280652,
280803,
280994,
280997,
280999,
281002,
281004,
281005,
281006,
281010,
281016,
281017,
281018,
281019,
281020,
413834,
413896,
413900,
417035,
428461,
428785,
428793,
430475,
445785,
448180,
453175,
472214,
1226424,
1233799,
1233818,
1233820,
1233878,
1253645,
1258596,
1258854,
1258863,
1266559,
1266988,
1286838,
1308373,
1308374,
1308397,
1308539,
1308565,
1308573,
1308744,
1308760,
1308761,
1312043,
1315320,
1315321,
1315397,
1315398,
1315400,
1315403,
1315416,
1315452,
1315461,
1315476,
1315597,
1315603,
1315606,
1315608,
1315610,
1315613,
1315616,
1315617,
1315621,
1315624,
1315625,
1315679,
1315729,
1315734,
1316519,
1316787,
1317572,
1320647,
1321603,
1326068,
},
["Raide: Outro de Gul'dan"] = {
234147,
240316,
},
["Não Pode Interagir"] = {
234151,
},
["Pop Slime Aura"] = {
234156,
},
["Teste de Shwayder"] = {
234159,
234164,
},
["Fase Normal"] = {
234160,
317992,
},
["Set Target to Normal Phase"] = {
234166,
},
["Evocar Navio Vela Negra"] = {
234173,
234174,
234201,
},
["Teleportar do Navio Vela Negra"] = {
234176,
},
["Azsuna 01 - Update"] = {
234183,
},
["Reconvocação dos Valarjares"] = {
234187,
},
["Fora da Poça"] = {
234190,
},
["Alívio"] = {
277343,
355459,
},
["7.2 Broken Shore - Hub - Mage - Flavor - Hammer NPC (JAK)"] = {
234197,
},
["Cavalgar Hipogrifo"] = {
234200,
234209,
332635,
},
["_JKL - Test Visual Placer"] = {
234202,
},
["7.2 Class Hall - Maximillian of Northshire - Acquisition - Kickoff Mail"] = {
234211,
234212,
},
["ID de String de Boneco"] = {
234223,
},
["Sobrecarregar Energia"] = {
234224,
239157,
},
["Escudeiro, Classe Peão"] = {
234227,
},
["Kill Credit: Squires Training Progress - 5"] = {
234228,
},
["Ping Beholder"] = {
234232,
},
["Catgar"] = {
234234,
},
["Picaretada de Operário de Forjavil"] = {
234238,
},
["Brann Response"] = {
234255,
},
["Pedra da Ruína Sobrecarregada"] = {
234258,
234260,
},
["Seguidor: Maximiliano de Vila Norte"] = {
234259,
},
["Sair da Plataforma"] = {
234261,
234262,
},
["Seguidor: Almai"] = {
234265,
},
["Tempestade de Ciclones"] = {
234266,
234272,
},
["Viaja para a Costa Partida na Pipa"] = {
234273,
},
["Summon Tak-Tak's Kite (TO Broken Shore)"] = {
234274,
},
["Estado Chamando"] = {
234276,
},
["Efeito de Solo Sagrado"] = {
234277,
234279,
},
["Visão Noturna"] = {
234288,
},
["Lâmina Anímica"] = {
338088,
},
["Ping Warlock"] = {
234296,
},
["Punho da Justiça"] = {
234299,
},
["Conversation: Revealed"] = {
234304,
},
["Salto Cinzento"] = {
234305,
234361,
234365,
234371,
},
["Possessão Negra"] = {
234312,
333360,
},
["Garrofóbico"] = {
234313,
},
["Evocar Guardião – Vindicante Dran'aan"] = {
234321,
},
["Vindicante Dran'aan"] = {
234322,
},
["Fel Centrum Cosmetic"] = {
234331,
},
["Evocar Guardião – Fiona Trovejo"] = {
234333,
},
["Evocar Guardião – Vindicante Edhri"] = {
234334,
},
["Evocar Guardião – Kralgon Barbaluz"] = {
234335,
},
["Evocar Guardião – Phillip Trovejo"] = {
234336,
},
["Evocar Guardião – Thelsia Carvalhal"] = {
234337,
},
["Evocar Guardiã – Rasean Luzcadente"] = {
234338,
},
["Evocar Guardião – Alawa Sabina"] = {
234339,
},
["Evocar Guardião – Guldek Escudopétreo"] = {
234340,
},
["Evocar Guardião – Nalenn Rasgacárdio"] = {
234341,
},
["Evocar Guardião – Melhen Lumefúria"] = {
234342,
},
["Evocar Guardião – Tayen Couraça"] = {
234343,
},
["Alawa Sabina"] = {
234344,
},
["Fiona Trovejo"] = {
234345,
},
["VPP Phasing"] = {
234347,
},
["Míssil de Erupção Vil"] = {
234348,
234381,
},
["Guldek Escudopétreo"] = {
234349,
},
["Kralgon Barbaluz"] = {
234350,
},
["Boneco Periódico de Lava"] = {
234351,
},
["Melhen Lumefúria"] = {
234352,
},
["Nalenn Rasgacárdio"] = {
234353,
},
["Phillip Trovejo"] = {
234354,
},
["Rasean Luzcadente"] = {
234355,
},
["Tayen Couraça"] = {
234356,
},
["Thelsia Carvalhal"] = {
234357,
},
["Vindicante Edhri"] = {
234358,
},
["Olhar de Illidan"] = {
234359,
234393,
},
["Telégrafo de Erupção Vil"] = {
234366,
234367,
234368,
},
["Dispensar Fiona Trovejo"] = {
234372,
},
["Dispensar Kralgon Barbaluz"] = {
234373,
},
["Dispensar Phillip Trovejo"] = {
234374,
},
["Dispensar Thelsia Carvalhal"] = {
234375,
},
["Dispensar Vindicante Dran'aan"] = {
234376,
},
["Dispensar Vindicante Edhri"] = {
234377,
},
["Fixação Voraz"] = {
234378,
234379,
},
["Fel Periodic Trigger"] = {
234380,
234383,
234386,
},
["Míssil Periódico de Lava"] = {
234384,
234387,
},
["Recuperar"] = {
322074,
322076,
322078,
325143,
378146,
413961,
422993,
},
["Cosmetic - Earth Beam"] = {
234403,
},
["Cosmetic - Earth Elemental Channel"] = {
234412,
377808,
},
["Cosmetic - Water Elemental Channel"] = {
234414,
},
["Permitir Troca de Talentos"] = {
234415,
},
["Chuva do Destruidor"] = {
236674,
241036,
241039,
241040,
},
["Escudeiro"] = {
234419,
},
["Libertar Cidadão de Suramar"] = {
234420,
},
["Cosmetic - Healing"] = {
234429,
437712,
},
["Cosmetic - Lightning Beam Channel"] = {
234430,
240106,
},
["Cosmetic - Water Beam Channel"] = {
234431,
},
["Cosmetic - Earth Beam Channel"] = {
234433,
},
["[DNT] Kill Credit - Fel Worm Egg"] = {
234435,
},
["Cosmetic - Fire Beam Channel"] = {
234436,
240108,
},
["Kill Credit: Squires Training Progress - 10"] = {
234438,
},
["Kill Credit: Squires Training Progress - 20"] = {
234439,
},
["Kill Credit: Squires Training - Level Up To Apprentice"] = {
234442,
},
["Kill Credit: Squires Training - Level Up To Journeyman"] = {
234443,
},
["Kill Credit: Squires Training - Level Up To First"] = {
234444,
},
["Barquejando"] = {
1261791,
1261792,
},
["Escudeiro, Classe Aprendiz"] = {
234455,
},
["Escudeiro, Classe Profissional"] = {
234456,
},
["Treinamento de Escudeiro"] = {
234457,
},
["Dia do Barco"] = {
234458,
},
["Visual de Embarcação"] = {
234460,
},
["Velen Visual"] = {
234462,
},
["Golpe Estremecedor"] = {
234472,
234473,
},
["Infernal Spike Protection Aura"] = {
234475,
},
["Dispensar Alawa Sabina"] = {
234477,
},
["Dispensar Guldek Escudopétreo"] = {
234478,
},
["Dispensar Melhen Lumefúria"] = {
234479,
},
["Dispensar Nalenn Rasgacárdio"] = {
234480,
},
["Dispensar Rasean Luzcadente"] = {
234481,
},
["Dispensar Tayen Couraça"] = {
234482,
},
["Pipoco da Espingarda"] = {
234489,
234492,
},
["Interrogatório Vil"] = {
234498,
},
["Launch Val'sharah DS Scenario"] = {
234499,
},
["Prole Vil"] = {
234516,
},
["Evocar Morcevil (Para Tumba de Sargeras)"] = {
234519,
},
["Escudeiro, Primeira Classe"] = {
234522,
},
["Crédito de Bola ao Alto"] = {
234524,
},
["Summon NPC Felbat (To Tomb of Sargerus)"] = {
234525,
},
["Bola ao Alto"] = {
234526,
},
["Ativar Gerar Grupo"] = {
234530,
},
["Convocar Tropas"] = {
234538,
},
["Escolha: Ladino"] = {
234551,
},
["Escolha: Mago"] = {
234553,
},
["Cancelar: Evocar Morcevil (Para Tumba de Sargeras)"] = {
234554,
},
["Escolha: Guerreiro"] = {
234557,
},
["Escolha: Sacerdote"] = {
234558,
},
["Poção de Cura Insular"] = {
234564,
},
["Moon Area Trigger"] = {
234565,
},
["Disco Flutuante Rakeeshi"] = {
234567,
234569,
},
["Cosmetic - Path of Cenarius"] = {
234568,
421896,
},
["Escolha: Paladino"] = {
234570,
},
["Cosmetic - Tranquility"] = {
234571,
},
["Cosmetic Arcane Channel"] = {
234572,
},
["Cosmetic Portal Look"] = {
234574,
},
["Unbeleyvable Cleanup"] = {
234575,
},
["Escolha: Xamã"] = {
234576,
},
["Cosmetic Arcane Wall Visual"] = {
234577,
303979,
},
["Escolha: Caçador de Demônios"] = {
234578,
},
["Rune Visual (Rux)"] = {
234579,
},
["Permanent Feign Death (Desaturate, Fel Dissolve)"] = {
234586,
},
["Moon Area Trigger Waning"] = {
234587,
},
["Franco-atirador Paciente"] = {
234588,
234610,
},
["Rune Visual (Zrul)"] = {
234589,
},
["Rune Visual (Talar)"] = {
234591,
},
["Andando de Transporte"] = {
234592,
245787,
268991,
269037,
269046,
272623,
278429,
278430,
278544,
278554,
278560,
278566,
278581,
278585,
278596,
278611,
278618,
278622,
278628,
278640,
278646,
278648,
278649,
278652,
278653,
279988,
279999,
},
["Rune Visual (Dregla)"] = {
234594,
},
["Escolha: Druida"] = {
234596,
},
["RecarregaTudo"] = {
234597,
},
["Patuá Inscrito"] = {
234598,
},
["Escolha: Caçador"] = {
234599,
},
["Escolha: Monge"] = {
234600,
},
["Escolha: Bruxo"] = {
234603,
},
["Escolha: Cavaleiro da Morte"] = {
234604,
},
["7.1 Tavern District Peaceful Phase"] = {
234608,
},
["7.1 Tavern District Attack Phase"] = {
234609,
},
["Felreaver Test Phase"] = {
234612,
},
["Rune Visual (Taam)"] = {
234613,
},
["Rune Visual (Cyiq)"] = {
234615,
},
["Prender Aníquilus"] = {
234616,
234624,
234625,
234627,
234640,
},
["Rune Visual (Xiur)"] = {
234617,
},
["Rune Visual (Igannok)"] = {
234618,
},
["Descarga Vil"] = {
234628,
234629,
234630,
234635,
234655,
},
["Ventilando"] = {
234633,
234698,
310648,
},
["Hora de Brincar!"] = {
234638,
},
["Desaparecimento de Filhotes Adotivos"] = {
234641,
},
["Ganho de Azerita"] = {
234643,
271605,
277098,
277099,
277100,
277101,
277102,
277103,
277104,
281037,
},
["Barco por Perto"] = {
234645,
},
["Armadilha Espetosso"] = {
234646,
},
["Teleporte da Cripta Mogu"] = {
234649,
250613,
},
["Iniciar Missão"] = {
234651,
278113,
284076,
285241,
285242,
285244,
285249,
321200,
321201,
325496,
326143,
336364,
337925,
345901,
349792,
444445,
},
["Play Scene - Val'sharah Legion Ship"] = {
234656,
243430,
243545,
},
["Moon Area Trigger Darkside"] = {
234657,
},
["Moon Area Trigger Darkside Waning"] = {
234659,
},
["Lado Luminoso da Lua"] = {
234664,
},
["Destravar Especialização de Artefato"] = {
234667,
234681,
},
["Pegar o Presente"] = {
234670,
234679,
},
["Door Effect - Cosmetic"] = {
234671,
},
["Pisada Etérea"] = {
234672,
234673,
},
["Cancel/Complete Scene - Artifact Trait Unlock"] = {
234684,
},
["Seguidor: Eitrigg/Darius"] = {
234688,
},
["Ruptura Sombria"] = {
322566,
322571,
407297,
1278964,
1278978,
},
["Val'sharah Assault - Conversation"] = {
234697,
},
["Play Scene - Maximillian Artifact Unlock"] = {
234706,
},
["Acampamento Avançado"] = {
234719,
234727,
235088,
},
["Regata"] = {
234720,
234721,
},
["Festa de Barcos!"] = {
234722,
},
["Manobra de Barco Irada"] = {
234726,
},
["Estrondar"] = {
234730,
},
["Carga de Profundidade Comemorativa"] = {
234731,
},
["Pó de Sumiço Emprestado"] = {
234734,
234778,
234779,
},
["Meio que Furtivo"] = {
234736,
},
["Aura de Efeitos Rituais"] = {
234737,
},
["Disco Voador"] = {
234740,
238602,
},
["Portal Effect: Crimson Thicket"] = {
234743,
},
["Disco Voador Rakeeshi"] = {
234745,
},
["Gigantesco"] = {
234758,
456648,
459050,
459054,
459059,
472185,
1232624,
},
["Carapaça Ossuda"] = {
234763,
},
["Holy Ritual - Cosmetic"] = {
234772,
},
["Credit - Wand Shop"] = {
234773,
},
["Imbuindo"] = {
234775,
236812,
236813,
315611,
326093,
326968,
326983,
1251017,
1251416,
1288903,
},
["Holy Ritual - Cosmetic (Short Cast)"] = {
234782,
},
["Gerenciador de Seguidores"] = {
234787,
},
["Evocar Varredores"] = {
234788,
234789,
},
["Ao Meu Lado"] = {
234795,
234796,
},
["Bifrost Visual"] = {
234799,
},
["Skyjump Cosmetic"] = {
234800,
},
["Gerar Portal"] = {
234803,
},
["Drenagem de Energia Vil"] = {
234806,
},
["Olhos Tormentosos"] = {
234810,
234811,
},
["Defeito do Portal"] = {
234815,
},
["Solidão Negra"] = {
234819,
},
["Wave Event Tracker"] = {
234828,
},
["Wave Event Start"] = {
234829,
},
["Teleporte de Balão"] = {
234831,
},
["Wave Event Complete"] = {
234840,
},
["Esqueletos se Levantem"] = {
234860,
},
["Jarod Climb Tower Conversation"] = {
234861,
},
["Jarod Eliminate Lieutenant Conversation"] = {
234863,
},
["Drenagem de Alma"] = {
234864,
234987,
241674,
},
["Cenarius Ship Transport Conversation"] = {
234865,
},
["Cosmetic - Lightning Paw"] = {
234866,
},
["Centelha do Titã Sombrio"] = {
234873,
239309,
242883,
},
["Sifão Necrótico"] = {
234874,
324797,
},
["Evocar Inquisidor"] = {
234888,
},
["Ira dos Criadores"] = {
235014,
237339,
},
["Ativar: Zrul"] = {
234900,
},
["Desativar: Zrul"] = {
234902,
},
["Cosmetic Fel Centrum Channel"] = {
234903,
},
["Darius Crowley"] = {
234913,
234914,
234915,
234916,
},
["Evocar Balão: Uldum"] = {
234937,
},
["Atrair Garça"] = {
234938,
},
["Cosmetic Fiery Brand"] = {
234939,
},
["Esperando Balão"] = {
234941,
},
["Balão: Encontrar Jogadores"] = {
234944,
},
["Andar de Balão"] = {
234947,
},
["Atocaiar"] = {
234955,
260046,
265941,
},
["Evocação de Esqueleto"] = {
234956,
},
["Evocação de Figura Sombria"] = {
234957,
},
["Cenário do Escudo Torreão"] = {
234958,
},
["Comportamento Rude"] = {
234965,
},
["Varinha da Dissipação"] = {
243043,
},
["Ativar: Talar"] = {
234967,
},
["Desativar: Telaar"] = {
234968,
},
["Ativar: Rux"] = {
234969,
},
["Desativar: Rux"] = {
234970,
},
["Ativar: Dregla"] = {
234971,
},
["Desativar: Dregla"] = {
234972,
},
["Ativar: Taam"] = {
234973,
},
["Desativar: Taam"] = {
234974,
},
["Ativar: Cyiq"] = {
234975,
},
["Desativar: Cyiq"] = {
234976,
},
["Ativar: Xiur"] = {
234977,
},
["Desativar: Xiur"] = {
234978,
},
["Ativar: Igannok"] = {
234979,
},
["Desativar: Igannok"] = {
234980,
},
["Marcar Missão de Rastreamento"] = {
234985,
278028,
298959,
299135,
300760,
302637,
302967,
302968,
302969,
302970,
1292545,
1294673,
1298241,
1298242,
},
["Leave Scenario - Exit Portal"] = {
234986,
},
["Evocar Balão: Suramar"] = {
234993,
},
["Launch Broken Shore Intro"] = {
234997,
},
["Proteção Férrea"] = {
235006,
},
["Escravizar Demônio Aprimorado"] = {
235004,
},
["Skeleton Boss Summon"] = {
235005,
},
["Preço do Progresso"] = {
235012,
},
["Skeleton Boss Summon - 02"] = {
235013,
},
["Melão-colia"] = {
235016,
},
["Iniciativa do Assassino do Mestre"] = {
235027,
},
["Baluarte Titânico"] = {
236069,
413024,
413026,
413027,
},
["Evocar Syaith"] = {
235030,
},
["Demônio Emprestado"] = {
235031,
},
["Ping Controller"] = {
235034,
316956,
},
["Ritual Fracassado"] = {
235036,
311898,
},
["Guardião Quebradiço"] = {
235037,
254702,
},
["Empurrar Caixote"] = {
235038,
},
["Táticas de Matilha"] = {
235043,
260224,
367510,
367511,
469766,
469771,
},
["AI Cast - Placing"] = {
235044,
},
["Reiniciar Ritual"] = {
235045,
},
["Capacitor do Imperador"] = {
235054,
337291,
393039,
},
["Singularidade Rompedora"] = {
312724,
},
["Táxi"] = {
235063,
235102,
236301,
350813,
384289,
384300,
384307,
384308,
384309,
397464,
397465,
397470,
397471,
397491,
415805,
431393,
431396,
437303,
438477,
1243086,
},
["Canisvil Comendo"] = {
235068,
235069,
},
["LASER DE NAVIO"] = {
235073,
235075,
},
["Bombardeio de Navio"] = {
235076,
},
["Evocar Canaz"] = {
235079,
},
["Alertar os Jogadores sobre o Bombardeio Vil"] = {
235086,
},
["Fel Bomber Cosmetic Visual"] = {
235087,
},
["Mortal Strike"] = {
235090,
},
["Play Scene - Stormheim Legion Ship"] = {
235096,
},
["Evocar Balão: Trommheim"] = {
235098,
},
["Cosmetic Spawn - Shadow Portal In"] = {
235104,
281474,
},
["Fortalecimento"] = {
251357,
251581,
251586,
257877,
263653,
276223,
276224,
276225,
280303,
357852,
},
["Portal Effect: The Dalaran Spire"] = {
235118,
},
["Evocações de Diabretes"] = {
235119,
},
["Escudo Potencializado"] = {
235121,
},
["Ataque da Legião"] = {
235122,
},
["Gerar Fhambar"] = {
235126,
},
["Evocar Balão: Alta Montanha"] = {
235127,
},
["Vehicle Talk 1"] = {
235128,
},
["Evocar Balão: Azsuna"] = {
235131,
},
["Teleporte: Faronaar"] = {
235132,
},
["Evocar Balão: Floresta do Canto Cristalino"] = {
235136,
},
["Geist – Pendurar na parede"] = {
235143,
},
["Cordana"] = {
235150,
},
["Dantalionax"] = {
235151,
},
["Bertrug"] = {
235152,
},
["Sael'orn"] = {
235153,
},
["Navio para a Fuga da Torre"] = {
235154,
},
["Conversão de Vida Potencializada"] = {
235157,
},
["Evocar Balão: Nagrand"] = {
235158,
},
["Fragmento de Cristal Vil"] = {
235168,
},
["Começar Escolta"] = {
235171,
285370,
},
["Gatilho de Verificação de Distância"] = {
235175,
},
["Gatilho de 1a Parada"] = {
235177,
},
["Gatilho de 2a Parada"] = {
235178,
},
["Gatilho de 3a Parada"] = {
235179,
},
["Evocar Fhambar"] = {
235180,
235181,
},
["Dispensar Fhambar"] = {
235182,
},
["Evocar Manassabre"] = {
235183,
},
["Potencializado pela Vileza"] = {
235186,
239495,
},
["Cristais Vis Exauridos"] = {
235187,
},
["Investigar a Costa Partida: Abandono"] = {
235190,
},
["Esmaga Esmaga Esmaga"] = {
235192,
235193,
},
["Teleport to Healer Scenario Free [DNT]"] = {
235194,
361508,
},
["Nightborne Soulstone Fel - Shielded - Large"] = {
235195,
},
["Sarah Test Beam"] = {
235196,
},
["Evocar Geist"] = {
235197,
},
["Aura Test"] = {
284904,
346687,
370268,
},
["Crescimento de Jaeh"] = {
235202,
},
["Levia Acorrentada"] = {
235211,
},
["Míssil de Evocar Geist"] = {
235217,
},
["Ruptura do Gelo"] = {
321699,
},
["Evento – Gerar Mãe dos Diabretes"] = {
235225,
},
["Armando Gatilho de Dalaran"] = {
235226,
},
["Ilusão Quebrada"] = {
235229,
},
["Lufada Vil"] = {
235237,
251265,
},
["Dano Direto"] = {
235231,
},
["Raemien Sumir"] = {
235234,
},
["Seguidora: Aelthalyste"] = {
235243,
},
["Trufa Pungente"] = {
235264,
},
["Fantasma Lunar"] = {
235268,
},
["Fantasma Lunar (Gato)"] = {
235270,
},
["Remanescente da Esperança"] = {
235272,
235301,
243560,
248739,
},
["Seguidor: Aethas Fendessol"] = {
235274,
},
["Triforte"] = {
235275,
},
["Estado Negro"] = {
235277,
},
["Estado da Zona Sombria"] = {
235278,
},
["Seguidora: Tessália"] = {
235279,
},
["Evocar Chefe Geist"] = {
235280,
},
["Geist Boss Summon - 02"] = {
235281,
},
["Seguidor: Nerus Presa Lunar"] = {
235283,
},
["Gerar Demônio das Sombras"] = {
235284,
},
["Zombie Boss Summon - 02"] = {
235287,
},
["Evocar Chefe Zumbi"] = {
235288,
},
["No reino das sombras"] = {
235289,
},
["Bigorna e Cajado"] = {
235299,
236605,
},
["Seguidor: Kanrethad Ebanez"] = {
235302,
},
["Coleção de Ossos"] = {
235303,
},
["Seguidora: Caçanoite Syrenne"] = {
235304,
},
["Asas de Osso Serrilhado"] = {
235306,
235307,
},
["Grito de Socorro"] = {
235310,
},
["Shadowspawn Spawn Aura"] = {
235312,
},
["Evocar Loquinho"] = {
235315,
},
["Seguidora: Minerva"] = {
235318,
},
["Domo Sagrado"] = {
235319,
},
["Evocar Guardião – Grayson Quebrassombra"] = {
235320,
},
["Lorde Grayson Quebrassombra"] = {
235321,
},
["Evocar Birbucho"] = {
235322,
},
["Evocar Grudentino"] = {
235323,
},
["Evocar Bolhas"] = {
235325,
},
["Evocar Blimbão"] = {
235326,
},
["Evocar Flops"] = {
235327,
},
["Evocar Salsus"] = {
235328,
},
["Evocar Lrmrgrmr"] = {
235329,
},
["Evocar Escamoso"] = {
235330,
},
["Evocar Biritinho"] = {
235331,
},
["Evocar Murcoso"] = {
235332,
},
["Evocar Pancada"] = {
235333,
},
["Evocar Splush"] = {
235334,
},
["Evocar Babão"] = {
235335,
},
["Evocar Gilzinho"] = {
235336,
},
["Evocar Loco"] = {
235337,
},
["Evocar Glr-Glr"] = {
235338,
},
["Evocar Respingo"] = {
235339,
},
["Evocar Zé"] = {
235340,
},
["Evocar Estevão"] = {
235341,
},
["Evocar Murquinho Jr."] = {
235343,
},
["Evocar Bebeto"] = {
235344,
},
["Evocar Bjorrgl"] = {
235345,
},
["Evocar Ariel"] = {
235346,
},
["Evocar Lalla"] = {
235347,
},
["Evocar Coral"] = {
235348,
},
["Evocar Glrgélia"] = {
235349,
},
["Evocar Conchita"] = {
235350,
},
["Evocar Glrliana"] = {
235351,
},
["Evocar Grrlgmr"] = {
235352,
},
["Portal da Taberna"] = {
235372,
},
["Kanrethad Ebanez"] = {
235386,
235387,
235388,
235389,
},
["Magatha Temível Totem"] = {
235392,
235393,
235394,
235395,
},
["Lilian Voss"] = {
235397,
235398,
235399,
235400,
},
["PreCombat Moon Trigger"] = {
235401,
},
["Tess Greymane"] = {
235402,
235403,
235404,
235405,
},
["Aelthalyste"] = {
235407,
235408,
235409,
235410,
},
["Teleport to Being Strangled [DNT]"] = {
235412,
},
["Seguidora: Magatha"] = {
235414,
},
["Dispensar Grayson Quebrassombra"] = {
235415,
},
["Dismiss Summon Grayson - Spawn Grayson 02"] = {
235416,
},
["Fragmento de Alma do Curador"] = {
235417,
},
["Fragmento de Alma dos Quartos de Hóspedes"] = {
235418,
},
["Fragmento de Alma do Salão de Banquete"] = {
235419,
},
["Munição Vil"] = {
235420,
},
["Fragmento de Alma da Área dos Serviçais"] = {
235421,
},
["Fragmento de Alma do Salão de Ópera"] = {
235422,
},
["Olhar de Raiva Vil"] = {
235561,
235566,
},
["Substituição da Animação - Ocioso -> Atordoar"] = {
235427,
},
["Chapéu de Viking"] = {
235430,
},
["Javali Costagulha"] = {
235431,
},
["Chapéu de Lula"] = {
235432,
},
["Shadow Effect - Skeleton Pile - Cosmetic"] = {
235433,
},
["Bigode"] = {
235434,
},
["Pomada de Raiz-de-mana"] = {
235436,
},
["Infectado Vil"] = {
235438,
235504,
235517,
},
["Nerus Presa Lunar"] = {
235451,
235452,
235454,
235455,
},
["Canal Arcano 2"] = {
235453,
},
["Gerar Reparador da Queda da Legião"] = {
235459,
},
["Almai"] = {
235464,
235465,
235466,
235467,
},
["Seguidora: Lilian ou Tess"] = {
235468,
},
["Steal Aegis RP Finale"] = {
241384,
},
["Fragment of Creation Cosmetic"] = {
235477,
},
["Earth Dust Cloud, Small"] = {
235478,
},
["Fragment of Obliteration Cosmetic"] = {
235479,
},
["PH - Soul Fragments Reduce Cooldown of Empower Wards"] = {
235480,
},
["Uivador Litodente"] = {
235483,
},
["No Meio da Testa Aprimorado"] = {
235484,
},
["O Grande Akazamzarak"] = {
235488,
235489,
235490,
235491,
},
["Aethas Fendessol"] = {
235492,
235493,
235494,
235495,
236219,
},
["Caçanoite Syrenne"] = {
235496,
235497,
235498,
235499,
},
["Falcão Bico Sangrento"] = {
235505,
},
["Minerva Melancorvo"] = {
235513,
235514,
235515,
235516,
},
["Fragment Pop Cover"] = {
235521,
},
["Shaman in the Hub"] = {
235522,
},
["[DNT] Kill Credit - Healer Scenario Complete"] = {
235526,
},
["Teleporte – Covil da Mãe dos Diabretes"] = {
235527,
237660,
361506,
},
["Potencialização Titânica"] = {
315793,
316451,
372719,
384999,
},
["Druid in the Hub"] = {
235530,
},
["Predador Aviltado"] = {
235531,
},
["Javali Aviltado"] = {
235532,
},
["Hunter in the Hub"] = {
235535,
},
["Rogue in the Hub"] = {
235537,
},
["Vigor do Demônio"] = {
1250230,
},
["Lutar Escapar"] = {
235541,
},
["Undead Respawn Cosmetic"] = {
235544,
},
["Fragment of Creation Explosion (Cosmetic)"] = {
235554,
},
["Fragment of Obliteration Explosion (Cosmetic)"] = {
235555,
},
["Teleport to Healer Scenario [DNT]"] = {
235557,
},
["Hemostasia"] = {
235559,
273947,
},
["Evocar Crinassombra"] = {
235563,
},
["Colocar Barda"] = {
235564,
},
["Conter Crinassombra"] = {
235565,
},
["Grayson Coloca Água Benta"] = {
235567,
},
["Martelo da Criação"] = {
241624,
241635,
},
["Martelo da Obliteração"] = {
241634,
241636,
250793,
},
["7.1.5 Test Bonus Roll Prompt"] = {
235574,
235575,
},
["7.1.5 Test Bonus Roll Loot"] = {
235576,
},
["Pegada do Além"] = {
443031,
443042,
},
["Evocar Hipogrifo Táxi"] = {
235579,
},
["Mão do Além"] = {
235580,
235602,
235607,
235609,
235619,
237562,
},
["Aura de Espada"] = {
235582,
},
["[DNT]Teleport: To Shadowsong"] = {
235584,
},
["Milagreiro"] = {
235587,
},
["Entregar"] = {
235588,
},
["Presença do Espírito"] = {
235589,
235629,
},
["Reino Corpóreo"] = {
235590,
},
["Coração Gelado"] = {
299848,
},
["Death Knight  in the Hub"] = {
235598,
},
["Julgamento de Delas"] = {
235600,
},
["Monk  in the Hub"] = {
235601,
},
["Paladin in the Hub"] = {
235604,
},
["Mage in the Hub"] = {
235606,
},
["Warrior in the Hub"] = {
235608,
},
["Demon Hunter in the Hub"] = {
235610,
},
["Warlock in the Hub"] = {
235611,
},
["Impulso com Salto para Plataforma"] = {
235613,
},
["Sem armadura"] = {
235615,
235961,
},
["TEMP TELEPORT"] = {
235616,
},
["Cenarius Ship Evac Conversation"] = {
235618,
},
["Erga-se"] = {
235628,
},
["Véu do Além"] = {
235631,
},
["AI Brain - AI Advert - Add Advertisement - Allow Dupes (Override Points)"] = {
235640,
},
["Passos Furiosos"] = {
235641,
235642,
},
["Kill Credit: Relics collected"] = {
235648,
},
["Escurecer para Transição"] = {
235649,
263421,
},
["Peçonha Venenosa"] = {
235652,
},
["Adaptação: Pele Venenosa"] = {
235654,
},
["Adaptação: Adrenalina"] = {
235655,
},
["Adaptação: Pés Pesados"] = {
235656,
},
["Adaptação: Esporos"] = {
235658,
},
["Adaptação: Sangue Cáustico"] = {
235659,
},
["Adaptação: Instabilidade Cronométrica"] = {
235660,
},
["Coelho Explosivo!"] = {
235683,
},
["Spawn-in Stalker Visual"] = {
235674,
},
["Esporos Explosivos"] = {
235675,
235676,
1291881,
1291884,
1291895,
1291900,
},
["Permanent Feign Death (Flies)"] = {
235678,
},
["Dádiva de Cenarius"] = {
235680,
235682,
235685,
235686,
},
["Intangível"] = {
235684,
235707,
235708,
419844,
},
["Stormheim Assault - Conversation"] = {
235687,
235690,
238607,
},
["Escolha uma Carta!"] = {
235688,
},
["Golpe de Artefato"] = {
235710,
},
["Estabilização Giroscópica"] = {
235712,
},
["Arqueólogo de Ruínas"] = {
235720,
},
["Dragonas da Obediência"] = {
247993,
},
["Assistente de Ferreiro"] = {
235723,
},
["Launch Stormheim DS Scenario"] = {
235724,
},
["Ping Stheno"] = {
235729,
},
["Dádiva do Construtor"] = {
237293,
},
["Evento de Envio: Martelo Vil Problemático"] = {
235733,
},
["Libertando Draco"] = {
235735,
},
["Advertência: Eu sou um jogador"] = {
235738,
},
["Invisible Channel"] = {
235739,
},
["Destino do Impulso de Salto no Chão"] = {
235740,
},
["Concluir Cena de Bombardeio 2"] = {
235743,
},
["Concluir Cena de Bombardeio"] = {
235744,
},
["Pancada de Madeira"] = {
235751,
},
["Rastreador de Renovação de Runa"] = {
235760,
},
["Evocar um Centro de Comando"] = {
235763,
},
["Ornato da Taberna"] = {
235773,
235776,
235925,
236394,
236395,
236396,
236397,
236398,
236399,
236400,
236401,
236402,
236403,
236404,
236405,
236406,
236407,
236408,
236409,
236410,
236411,
236412,
236413,
236414,
},
["Premeditação"] = {
235777,
343160,
343170,
343173,
},
["Diagrama: Bateria de Demólitus Recarregável"] = {
235779,
},
["Vileza Gasosa"] = {
235791,
},
["Onda Iniciada"] = {
235793,
},
["Dádiva do Dono de Zoológico"] = {
235795,
},
["Acender Fogo Vil"] = {
235819,
},
["Cosmetic Legion Console Screen"] = {
235821,
},
["Start Wave 01"] = {
235822,
},
["Portal Trigger 01"] = {
235827,
243458,
},
["Golpe de Dessangramento"] = {
235832,
241070,
},
["Alexius Derrotado"] = {
235848,
},
["Suplício Vil"] = {
235851,
},
["Essência de Fragmentos"] = {
235859,
236061,
250500,
},
["Start Wave 02"] = {
235862,
},
["Start Wave 03"] = {
235863,
},
["Open Portal 04"] = {
235864,
},
["Lilian Response"] = {
235872,
236005,
},
["Demon Ship Point Marker"] = {
235880,
},
["Portal Trigger 02"] = {
235881,
},
["Portal Trigger 03"] = {
235882,
243140,
},
["Portal Trigger 04"] = {
235883,
},
["Rachadura Desmoronando"] = {
235885,
235889,
},
["Chamar Bando"] = {
235886,
235887,
235888,
},
["Punho dos Illidari"] = {
235893,
},
["Área de Flutuação Arcana"] = {
235895,
},
["Poção de Derretimento da Pele"] = {
235896,
},
["Fé da Irmandade"] = {
235897,
235898,
},
["Guard Points Driver"] = {
235902,
},
["Inspiração Demoníaca"] = {
235908,
235909,
},
["Halteres Drogbares – Levantamento Acima da Cabeça"] = {
235912,
},
["Golpes Enlouquecidos"] = {
235926,
235928,
},
["Viagem aos Salões da Bravura"] = {
235929,
1277827,
},
["Sussurra"] = {
235930,
235931,
},
["Barrel Ride Ping"] = {
235936,
},
["Mestre e Comandante"] = {
235941,
},
["Podridão Consumante"] = {
235942,
},
["Evocar Desordeiros"] = {
235948,
235949,
},
["Fúria do Sol"] = {
235953,
235954,
235955,
341316,
},
["Trapeira Vil"] = {
235957,
235958,
235962,
},
["Aos Salões da Bravura"] = {
235971,
235972,
},
["Fúria Sangrevil"] = {
235977,
},
["Cosmetic Portal Channel"] = {
235981,
235987,
},
["Bombardeio Vil – Projétil"] = {
235986,
},
["Gritos Atormentados"] = {
235988,
236065,
238570,
},
["Anseio Ardente de Kil'jaeden"] = {
237665,
},
["Salva de Veneno"] = {
235993,
235995,
235996,
460008,
1298253,
},
["Cosmetic Fel Orb"] = {
235994,
},
["Esse Cara é uma Tartaruga"] = {
235997,
},
["Luta de Damrul – Cena"] = {
236004,
},
["Salões da Bravura"] = {
236006,
},
["Client Scene - Fade In/Out"] = {
236007,
259864,
343478,
},
["Luta de Damrul – Configuração"] = {
236009,
},
["Rapidez de Malorne"] = {
236012,
236147,
},
["Sala VIP Grátis"] = {
236013,
},
["Devorado"] = {
236014,
236066,
359991,
412422,
1232272,
1234344,
1247180,
1276292,
},
["Teleportador Damrul"] = {
236017,
},
["Força das Selvas"] = {
236019,
236440,
236716,
289045,
},
["Ferimento Feroz"] = {
236020,
236021,
},
["Luta de Damrul – Começar Luta"] = {
236022,
},
["Mutilar Enraivecido"] = {
236025,
236026,
},
["Damrul Derrotado"] = {
236028,
},
["Cosmetic - Player Move To"] = {
236029,
383923,
},
["Omanawkwa Fight - Scene"] = {
236030,
},
["Omanawkwa Fight - Setup"] = {
236031,
},
["Omanawkwa Fight - Begin Fighting"] = {
236032,
},
["Omanawkwa Derrotado"] = {
236043,
},
["Asrea Derrotada"] = {
236044,
},
["Asrea Fight - Scene"] = {
236045,
},
["Asrea Fight - Setup"] = {
236046,
},
["Asrea Fight - Begin Fighting"] = {
236047,
},
["Damrul Desafiado"] = {
236048,
},
["Omanawkwa Desafiado"] = {
236049,
},
["Larva"] = {
236054,
236055,
236057,
},
["Conversation Intro"] = {
236056,
243645,
243989,
246498,
249020,
249940,
250196,
},
["Controlando a Vileza"] = {
236059,
},
["Cosmetic Drake Channel"] = {
236063,
236064,
},
["Momento de Clareza"] = {
236068,
307530,
360428,
},
["Pólen Vil"] = {
236070,
236071,
},
["Ajuda de Cantonegro"] = {
236078,
236079,
},
["Navio Gerado"] = {
236082,
},
["Das Cinzas ao Pó"] = {
383283,
},
["Broken Shore Intro Conversation"] = {
236107,
},
["Cipó de Cristal"] = {
236108,
},
["Play Scene - Stormheim Legion Ship Spawn"] = {
236109,
},
["Teleporte Incorpóreo"] = {
236115,
236224,
},
["Cosmetic Rune Channel"] = {
236116,
236117,
},
["Cosmetic Fel Sparks"] = {
236118,
237390,
},
["Energizar Cipó"] = {
236119,
},
["Consumir Cipó"] = {
236120,
236124,
},
["Cosmetic Altar Channel"] = {
236121,
236122,
},
["Cosmetic Fel Lightning Orb"] = {
236123,
},
["Conversation - Ready for Assault"] = {
236125,
},
["Evocar Cipó"] = {
236126,
236127,
371129,
},
["Esporos Energizados"] = {
236128,
},
["Corrompido pela Vileza"] = {
250631,
},
["Jeremy's Flight Aura"] = {
236139,
},
["Explosão de Aniquilador"] = {
236141,
},
["Mestre Metamorfo"] = {
236144,
236185,
236188,
289237,
290640,
295966,
411143,
411144,
411146,
411231,
411266,
411267,
411269,
411270,
},
["Gancho do Suturino"] = {
236146,
236159,
},
["Velocidade Estrondosa"] = {
236148,
},
["Cosmetic Periodic Fel Scorch"] = {
236149,
236151,
},
["[DNT] Kill Credit - Entered Heroes' Rest"] = {
236166,
},
["Cosmetic Fel Cannon Channel"] = {
236168,
236169,
},
["Raio Lunar do Terminal"] = {
236171,
},
["Aulas de Espaço-tempo"] = {
236176,
},
["Chama Aniquiladora"] = {
426553,
},
["Luz Purificante"] = {
269310,
274737,
304553,
305490,
318960,
},
["Infusão Demoníaca"] = {
236189,
},
["Evocar Pterodáctilo"] = {
236192,
},
["_JKL - Local Game Event Test"] = {
236195,
},
["Cuspir Bile"] = {
236210,
236211,
242468,
242566,
},
["Lealdade do Arauto do Despertar"] = {
236200,
},
["Bolsa do Brigão - Ash'katzuum"] = {
236201,
},
["Bolsa do Brigão - Dig Din"] = {
236202,
},
["Bolsa do Brigão - Uma Gaivota"] = {
236203,
},
["Bolsa do Brigão - Bruce"] = {
236205,
},
["Bolsa do Brigão - Sanguinolento"] = {
236206,
},
["Bolsa do Brigão - Unguloxx"] = {
236207,
},
["Bolsa do Brigão - Hexos"] = {
236208,
},
["Tornar Disponível"] = {
236209,
},
["Asrea Desafiada"] = {
236212,
},
["Vigia da Morte"] = {
236213,
},
["Evocar Tricerátops"] = {
236214,
},
["Pulso de Coleta de Unidades"] = {
236216,
},
["Evoca Aethas Fendessol"] = {
236218,
},
["Converter Almas"] = {
236228,
252689,
},
["Grito Primevo"] = {
236230,
},
["Launch Scenario"] = {
236232,
236350,
},
["Revelação Bruta"] = {
236234,
},
["Apodrecimento d'Alma"] = {
323718,
323733,
337444,
},
["Escudo do Protetor"] = {
236240,
},
["Teleportar para Martelo da Luz"] = {
236243,
},
["Teleportar para o Trono de Gelo"] = {
236244,
},
["Bug 485783 - Positioner difference depending on caster"] = {
236246,
},
["Escalonamento de Nível"] = {
236254,
},
["Fuga de Cantonegro"] = {
236265,
},
["Prisioneiro de Belac"] = {
236283,
},
["Odyn Talking Head - Damrul Defeated"] = {
236286,
},
["Odyn Talking Head - Omanawkwa Defeated"] = {
236287,
},
["Odyn Talking Head - Asrea Defeated"] = {
236288,
},
["Odyn Talking Head - Final Fight 01"] = {
236289,
},
["Odyn Talking Head - Final Fight 02"] = {
236290,
},
["Odyn Talking Head - Final Fight 03"] = {
236291,
},
["Hrefna Fight - Scene"] = {
236292,
},
["Hrefna Fight - Setup"] = {
236293,
},
["Hrefna Fight - Begin Fighting"] = {
236294,
},
["Hrefna Derrotada"] = {
236295,
},
["Poço de Piche"] = {
236297,
},
["Disparo Incorpóreo"] = {
236304,
236305,
237570,
},
["Tempestade da Destruição"] = {
236308,
424597,
},
["AI Cast - Dalaran Spire Crystal"] = {
236313,
},
["Vazar"] = {
236314,
236315,
236316,
},
["Kit de Prontidão do Balonista Aprendiz"] = {
236318,
236323,
},
["Viajar para o Salão da Ordem dos Guerreiros"] = {
236319,
},
["Fantasma Corpóreo (Montaria)"] = {
236324,
},
["Vulnerabilidade Astral"] = {
236330,
},
["Absorver Piche"] = {
236335,
236339,
243931,
},
["Endurecer Piche"] = {
236336,
},
["Piche Fervente"] = {
236338,
},
["Pulo do Sabre"] = {
236344,
236345,
},
["Schnottz Tem Que Ir"] = {
236346,
236349,
236371,
},
["Essência Vinculada"] = {
236351,
238580,
238585,
},
["Inabalado"] = {
236352,
},
["Chamas de Zoroth"] = {
429657,
},
["Fonte de Eluna"] = {
236357,
},
["Golpe de Piche"] = {
236358,
},
["Preso no Piche"] = {
236360,
},
["Evocar Mangravil"] = {
236362,
},
["Pranto Pesaroso"] = {
241597,
},
["Resumo de Missão"] = {
236382,
236383,
},
["Revés Colossal"] = {
236387,
},
["Avatar de Eyir"] = {
238434,
},
["Última Chamada"] = {
236391,
236392,
242684,
468942,
468945,
468949,
470974,
1250126,
},
["Raise Daumyr Spawn"] = {
236416,
},
["Achados e Perdidos: Chapéus"] = {
236417,
},
["Proteção de Aegwynn"] = {
236420,
241565,
241569,
241593,
},
["Odyn Free Drakes Conversation"] = {
236425,
},
["Odyn Bombing Run Conversation"] = {
236426,
},
["Odyn Sabotage Ship Conversation"] = {
236427,
},
["Odyn Weaken Ship Conversation"] = {
236428,
},
["Odyn Final Congrats Conversation"] = {
236429,
},
["Chão Queimado"] = {
236434,
},
["Create Shipment - Troop - Mage - Guardians"] = {
236443,
},
["Construir Tropa - Mago Guardião"] = {
236444,
},
["Avental de Osso do Açougueiro"] = {
236446,
},
["Lord Commander Alexius Spawn Taunt Conversation"] = {
236451,
},
["Revanche do Zelador"] = {
236452,
},
["Cosmetic - Starfall State Channel"] = {
236462,
},
["Stormheim Scenario In Phase 2"] = {
236463,
},
["Marisco Perolado"] = {
236467,
265135,
},
["Coisa do Pesadelo"] = {
236470,
},
["Evocar Balão: Vale dos Quatro Ventos"] = {
236472,
},
["Início da Bola da Morte"] = {
236473,
},
["Reflexão Ululante"] = {
236475,
252715,
},
["Salto de Fogovil"] = {
236476,
},
["Frases Trocadilhescas de Coração de Carvalho"] = {
236479,
},
["Tempestade de Glaives"] = {
239378,
239379,
239381,
239382,
239383,
239384,
239385,
239386,
1235255,
1235257,
1264586,
1264588,
1264589,
1264630,
},
["Portal Trigger Finale"] = {
236481,
},
["Ride Freed Drake & Set Phase"] = {
236485,
},
["Alma Demoníaca Potencializada"] = {
236492,
},
["Essência de Demônio"] = {
236493,
},
["Desolado"] = {
236494,
},
["Resplendor Definitivo"] = {
236499,
},
["Arauto das Marés"] = {
236501,
236502,
},
["Absorvedor de Essência de Demônio"] = {
236503,
},
["Quietus"] = {
236673,
236678,
242620,
449634,
},
["Armadura Óssea"] = {
236513,
},
["Queimadura Lunar"] = {
236518,
},
["Esporos Venenosos"] = {
308279,
373761,
},
["Despetrificar"] = {
236525,
},
["Glaive Crepuscular"] = {
236529,
237561,
},
["Mod Scale +25%"] = {
236530,
},
["Incendiar Navio"] = {
236531,
},
["Saco de Objetos Recuperados"] = {
236535,
},
["Kill Credit: Power Source"] = {
236536,
},
["Largar Saco de Objetos Recuperados"] = {
236538,
},
["Cosmetic Stormheim Portal Look"] = {
236539,
},
["Glaive Lunar"] = {
236547,
282269,
282271,
286274,
},
["Desencorpar"] = {
236550,
},
["Tempestade Elemental"] = {
236558,
392768,
},
["Cosmetic - Army of the Dead Channel"] = {
236565,
240012,
},
["Investida do Carcereiro"] = {
236569,
236609,
},
["Detecção de Alma Demoníaca"] = {
236578,
},
["Canalização de Caos"] = {
245344,
276941,
287009,
299214,
305531,
310255,
417495,
447099,
1226122,
},
["_JKL - Collect Game Objects"] = {
236621,
},
["Pular do Alto até a Costa Partida"] = {
236624,
},
["Fulminação Floral"] = {
240839,
},
["Translocação de Tesouro"] = {
236629,
},
["Teleporte: Voragem"] = {
236635,
},
["Demonizado"] = {
236636,
},
["Neutro"] = {
236637,
244531,
},
["Transformar-se em Língua de Serpe"] = {
236638,
},
["Estilhaçamento Vil"] = {
236642,
},
["Ouro"] = {
236648,
246829,
308005,
415567,
1216292,
1216293,
},
["Roxo"] = {
236649,
},
["Distorção d'Alma"] = {
236658,
},
["Demonizar"] = {
236661,
},
["Polimorfize-me"] = {
236664,
},
["Magia Mogu"] = {
236667,
},
["Abater Morcego"] = {
236676,
},
["Puro Osso"] = {
236686,
},
["Correntes Demoníacas"] = {
236687,
},
["Fragment of Creation Cosmetic Missile"] = {
236690,
},
["Boneco – Interrogar"] = {
236691,
},
["Open Portal 05"] = {
236692,
},
["Cosmetic - Warlock Summon Channeling"] = {
236693,
},
["Convocar Garralua"] = {
236694,
},
["Portal Trigger 05"] = {
236695,
},
["Rompido"] = {
236707,
395751,
},
["Fragment of Obliteration Cosmetic Missile"] = {
236708,
},
["Fuzilaria Lunar"] = {
236726,
},
["Crédito de Abate: \"O cão e a raposa, Parte 3, Acalme a raposa\""] = {
236718,
},
["Opened Power Up"] = {
236721,
},
["Dádiva do Imperador"] = {
236722,
},
["Auditoria"] = {
236729,
},
["Descoberta!"] = {
236733,
},
["Ameaça de Ritual"] = {
236734,
},
["Blade's Edge Arena King VO Cooldown Aura"] = {
236744,
},
["Puro Osso – Parafuso"] = {
236749,
},
["Puro Osso – Pino de Ancoragem"] = {
236755,
},
["Credit - Huntsman Questioned"] = {
236764,
},
["Credit - Priestess Questioned"] = {
236765,
},
["Credit - Watcher Questioned"] = {
236767,
},
["Força Mental"] = {
236771,
},
["Silver Hand Knight Blessing of Kings Trigger"] = {
236774,
},
["Transition to Battlefield"] = {
236778,
},
["Explosão de Bolo 01"] = {
236781,
},
["Explosão de Bolo 02"] = {
236782,
},
["Explosão de Carne 01"] = {
236784,
},
["Explosão de Carne 02"] = {
236786,
},
["Impacto Tóxico"] = {
316607,
},
["7.2 Class Hall - Maximillian of Northshire - Aqcuisition - 03 - Force Completion"] = {
236797,
},
["Esfarrapar"] = {
236802,
},
["Evocar Zumbis Pestilentos"] = {
236803,
236805,
},
["Não Pega Vela!"] = {
236804,
236844,
1291938,
},
["Sangria de Sargeras"] = {
236821,
396592,
},
["Escudo Casco de Aço"] = {
236828,
238039,
},
["Batida Casco de Aço"] = {
236829,
236830,
236831,
},
["Caminho de Eyir"] = {
238465,
},
["Cosmetic Fel Bomb"] = {
236852,
236853,
236865,
},
["Seat 1"] = {
236858,
},
["Seat 2"] = {
236859,
},
["Seat 3"] = {
236860,
},
["Seat 4"] = {
236861,
},
["Sky Jump 01"] = {
236866,
236867,
},
["Sky Jump 02"] = {
236868,
236869,
},
["Sky Jump 03"] = {
236870,
236871,
},
["Sky Jump 04"] = {
236872,
236873,
},
["Clanque"] = {
236886,
236894,
236932,
},
["Evocar Chamusquitos"] = {
236889,
236891,
236892,
},
["Cosmetic Fel Lightning Channel (Self)"] = {
236902,
},
["Poder Crepitante"] = {
236907,
236909,
},
["Drible Superior"] = {
236923,
},
["Drible Inferior"] = {
236924,
},
["Bola em Campo"] = {
236926,
},
["Capture Point 1"] = {
236931,
},
["Blau!"] = {
236945,
},
["Arremesso do Caos"] = {
236947,
260432,
},
["Lança Varredora"] = {
236948,
236972,
238448,
238451,
238453,
378950,
},
["Presas Sinistras"] = {
236952,
},
["Morte Fulgurante"] = {
236966,
},
["Território da Aliança"] = {
236968,
},
["Capture Point 2"] = {
236976,
},
["Sweeping Spear - Visual"] = {
236990,
},
["Masmorra de Batalha de Mascotes: Minas Mortas"] = {
237003,
},
["Mod Scale 90-100%"] = {
237007,
},
["Evocar Centelhas"] = {
237041,
237042,
237043,
},
["7.2 Broken Shore - Buildings - Mage Tower - Set Tracking Currency to 0"] = {
237065,
},
["Retorno"] = {
237066,
273482,
330305,
330309,
374292,
1287705,
},
["Choque do Trovão"] = {
237068,
237069,
},
["Navio da Legião Ardente"] = {
237072,
},
["Vitalidade Mística"] = {
237076,
},
["Organizando a Correspondência"] = {
237081,
261854,
},
["Sair"] = {
237082,
283202,
284794,
284795,
287486,
302724,
351945,
352350,
387078,
404786,
404798,
407845,
440945,
447223,
470340,
470341,
1226554,
1239286,
1249798,
1252129,
1253288,
1262407,
1262617,
1285790,
1285792,
},
["Launch Azsuna DS Scenario"] = {
237126,
},
["Pesquisa Disponível"] = {
237128,
237133,
237387,
237389,
},
["Dissipando"] = {
237134,
307746,
307771,
429890,
439848,
462808,
1245869,
1292531,
1297637,
},
["7.2 Broken Shore - Buildings - Enable Mage Tower Buff for Player"] = {
237135,
},
["General Trigger 19 (Target Self and Summons)"] = {
237136,
},
["Instruído"] = {
237137,
},
["NENHUM"] = {
237140,
240978,
240983,
240984,
240990,
},
["Frenesi dos Morcegos"] = {
237172,
},
["Explosão Vil Instável"] = {
237173,
237174,
237654,
},
["Batedor Reanimado"] = {
237177,
237185,
},
["Olhos Tímidos"] = {
237180,
237181,
},
["Mago Reanimado"] = {
237184,
},
["Arqueiro Reanimado"] = {
237186,
},
["Blade Dance: Cosmetic Attacks"] = {
237195,
},
["Illidari Reinforcements: Hearbeat Ping"] = {
237214,
},
["Spawn with Stun (Until Cancelled) w/ Stun Anim"] = {
237219,
},
["Colher Cristal"] = {
237240,
237241,
},
["Cristal Colhido"] = {
237242,
},
["Ventos Maculados"] = {
237247,
},
["Chefe Arcano – Projétil"] = {
237269,
},
["Jogar os Dados"] = {
237270,
237273,
237274,
237275,
251841,
263629,
1259750,
1304225,
},
["Evocar Chefe Arcano"] = {
237272,
},
["Clava Pulverizadora"] = {
237276,
},
["Chefe do Fogo – Projétil"] = {
237278,
},
["Portal do Corcel Medonho"] = {
237280,
},
["Chefe do Gelo – Projétil"] = {
237282,
},
["Melee Override [DNT]"] = {
237284,
},
["Hyena Mount White (PH)"] = {
237285,
},
["Rédeas da Hiena de Guerra de Ônix"] = {
288378,
},
["Carregando Saque"] = {
237290,
271613,
},
["Carregando Suprimentos"] = {
237292,
369548,
369550,
369835,
1239428,
},
["Tremeluzir"] = {
1255530,
1255531,
1255556,
1269039,
},
["Complete Artifact Research (Do not Localize)"] = {
237310,
237311,
237313,
237314,
237315,
237316,
237317,
237318,
237319,
237321,
237322,
237323,
},
["Create Artifact Knowledge Shipment - Hunter (Do Not Localize)"] = {
237329,
},
["Energizar Goroth"] = {
237333,
},
["Barrel Ride Achievement Credit"] = {
237348,
},
["Fora de Controle"] = {
1231030,
},
["Create Artifact Knowledge Shipment - Death Knight (Do Not Localize)"] = {
237358,
},
["Create Artifact Knowledge Shipment - Demon Hunter (Do Not Localize)"] = {
237360,
},
["Create Artifact Knowledge Shipment - Druid (Do Not Localize)"] = {
237361,
},
["Create Artifact Knowledge Shipment - Mage (Do Not Localize)"] = {
237362,
},
["Create Artifact Knowledge Shipment - Monk  (Do Not Localize)"] = {
237363,
},
["Create Artifact Knowledge Shipment - Paladin (Do Not Localize)"] = {
237364,
},
["Create Artifact Knowledge Shipment - Priest (Do Not Localize)"] = {
237365,
},
["Create Artifact Knowledge Shipment - Rogue (Do Not Localize)"] = {
237366,
},
["Create Artifact Knowledge Shipment - Shaman (Do Not Localize)"] = {
237367,
},
["Create Artifact Knowledge Shipment - Warlock (Do Not Localize)"] = {
237368,
},
["Create Artifact Knowledge Shipment - Warrior (Do Not Localize)"] = {
237369,
},
["Complete Artifact Knowledge Shipments - Master (Do Not Localize)"] = {
237374,
},
["Cosmetic Construct Channel"] = {
237378,
},
["Cosmetic Crystal Channel"] = {
237380,
},
["AI Cast - Destroying"] = {
237385,
},
["Cosmetic Ley-Powered Crystal Channel"] = {
237392,
},
["Kirin Tor Sky Ward Aura"] = {
237553,
},
["Mod Scale -25%"] = {
237554,
},
["FX Test - Terrie - EdgeFade Hack"] = {
237555,
},
["Hunter Mount Scenario"] = {
237559,
},
["Chuva Pustulenta"] = {
237566,
237567,
},
["Realizando Ritual"] = {
237572,
321072,
321075,
321087,
},
["Fel Burn (Cosmetic)"] = {
237579,
},
["Credit - Bloodbringer Gossip"] = {
237580,
},
["Fel Blood - Cosmetic"] = {
237586,
},
["Earth Cyclone Visual"] = {
237592,
},
["Cosmetic - Water Channel"] = {
237594,
279908,
},
["Scared Cosmetic"] = {
237597,
},
["Print Threat Per Target Periodic"] = {
237598,
},
["Evocar Águia de Guerra"] = {
237603,
},
["Raio de Luz – Boneco de Som"] = {
237604,
},
["Proteção do Chifre Celeste"] = {
237606,
},
["Carregar Cerveja"] = {
237608,
},
["Convocar Águia de Guerra"] = {
237609,
},
["Evocar Cervejeiro Malte do Trovão"] = {
237610,
237612,
237614,
},
["Cervejeiro Malte do Trovão"] = {
237611,
237613,
237615,
},
["Ping Passenger"] = {
237617,
350753,
},
["Ping Brewer 1"] = {
237619,
},
["Ping Brewer 2"] = {
237620,
},
["Ping Brewer 3"] = {
237621,
},
["Teleport to God Queen Scenario [DNT]"] = {
237622,
237664,
241107,
},
["Defensor – Ping do Boneco"] = {
237626,
},
["Cosmetic Fireball"] = {
237639,
},
["Cosmetic Pyroblast"] = {
237640,
},
["Cosmetic Fire Blast"] = {
237641,
},
["Cosmetic Meteor"] = {
237642,
},
["Cosmetic Arcane Blast"] = {
237643,
},
["Cosmetic Arcane Barrage"] = {
237644,
},
["Cosmetic Arcane Missile (Missile)"] = {
237645,
},
["Cosmetic Arcane Missile (Channel)"] = {
237646,
},
["Cosmetic Arcane Orb"] = {
237647,
},
["7.2 Scenario - Azsuna - Fel Fireball Stalker Cosmetic - RZN"] = {
237648,
},
["Cosmetic Frostbolt"] = {
237649,
},
["Cosmetic Ice Lance"] = {
237650,
},
["Cosmetic Flurry"] = {
237651,
},
["Gerar Manopla de Diabretes Vis"] = {
237653,
},
["Vileza Radioativa Maior"] = {
237655,
},
["Vileza Radioativa Mortal"] = {
237656,
},
["Reusar"] = {
237659,
},
["Fel Fire Ejector 3-Piece Cosmetic"] = {
237667,
},
["Mago Amalg"] = {
237668,
},
["Vincular aos Ossos"] = {
237669,
},
["Ejeção de Fogovil"] = {
237672,
},
["Quest Check"] = {
237678,
237679,
},
["Ping Almai - WI"] = {
237682,
},
["Controlador de Ejetor de Fogovil"] = {
237684,
},
["Portando a Chama de Thorim"] = {
237685,
},
["Manter na Vertical"] = {
237686,
},
["Fenryr Comendo"] = {
237687,
},
["Gobbo"] = {
237693,
},
["BS World Quest Mode"] = {
237707,
},
["Odyn no Status Cerveja"] = {
237709,
},
["Granada de Atordoamento Arcano"] = {
237721,
},
["Ping Almai - Balcony 1"] = {
237719,
},
["Explosão Reversa"] = {
267836,
267842,
387793,
},
["Olhar da Soberba"] = {
237726,
},
["Defesa de Alta Montanha"] = {
237734,
},
["Lançar Cenário"] = {
237735,
},
["Hotmogu"] = {
237738,
},
["Evocar Veículo de Daumyr"] = {
237749,
237885,
},
["Farondis Assist Blue Drakes Conversation"] = {
237750,
237753,
},
["Farondis Orders Extraction Conversation"] = {
237754,
},
["Xeritas Stage 4 Orders Felweaver Conversation"] = {
237756,
},
["Xeritas Stage 5 Taunts Party Conversation"] = {
237757,
},
["Dissolver-se nas Sombras"] = {
237758,
},
["Golpe Rasante"] = {
237762,
237763,
},
["Teleporte: Plataforma de Evocação"] = {
237767,
},
["Ping Construct"] = {
237783,
},
["Runa Vantus: Avatar Caído"] = {
237795,
},
["Runa Vantus: Goroth"] = {
237796,
},
["Runa Vantus: Irmãs da Lua"] = {
237797,
},
["Runa Vantus: Donzela da Vigilância"] = {
237798,
},
["Runa Vantus: Harjatan"] = {
237799,
},
["Runa Vantus: Kil'jaeden"] = {
237800,
},
["Runa Vantus: Senhora Sassz'ine"] = {
237801,
},
["Runa Vantus: O Anfitrião Desolado"] = {
237802,
},
["Runa Vantus: Inquisição Demoníaca"] = {
237803,
},
["Ping Almai - Boss Dead"] = {
237835,
},
["Remoção da Guardiã Almai"] = {
237836,
},
["Vraikal no Status Cerveja"] = {
237837,
},
["Concentrado em Goldrinn"] = {
237839,
},
["Cenário: Minas Mortas"] = {
237840,
},
["Fantasma Azul"] = {
237848,
},
["Torre de Magus Ôgrica"] = {
237852,
},
["Canhões de Convés"] = {
243589,
},
["Atraso de Diálogo de Ira"] = {
237856,
},
["Client Scene: All NPCs Cheer"] = {
237858,
},
["Cancela todas as Metamorfoses, Transformações e Imagens Espelhadas, depois sobe na Montaria"] = {
237859,
},
["Borrão Vil"] = {
237872,
},
["Envenenado com Vileza"] = {
237887,
},
["Investida Soberba"] = {
237891,
238462,
238469,
},
["Colisão Sombria"] = {
237892,
237893,
237894,
237895,
237901,
237902,
},
["Espírito Acalmado"] = {
237897,
},
["Ira de Daumyr"] = {
237898,
237899,
237905,
237906,
},
["Escudo da Corrupção"] = {
237907,
},
["Iniciar Canalização"] = {
237909,
},
["\"We Ride!\" Complete Dummy"] = {
237916,
},
["Perseguindo"] = {
237938,
},
["Client Scene: All NPCs Cheer IGC"] = {
237944,
},
["Sangue do Pai"] = {
237945,
},
["Ídolo Drogbar"] = {
237951,
237953,
237954,
},
["Redução de Dano de Queda"] = {
237956,
274236,
},
["Ancestral Casco de Aço"] = {
237974,
237976,
237992,
238022,
238023,
238025,
},
["Reforços Raros"] = {
237993,
},
["Sapador Medíocre"] = {
237995,
},
["Aturdir de Leve"] = {
237997,
},
["Reforços Illidari: Ping de Piscar de Olhos"] = {
237999,
},
["Spirit Visual State"] = {
238002,
238663,
},
["Vehicle Dummy 1"] = {
238007,
},
["Vehicle Dummy 2"] = {
238008,
},
["Bombardeio de Minerva de Daumyr"] = {
238009,
},
["Convocar"] = {
238012,
238422,
238526,
},
["Evocar Xamã Crina Corrente"] = {
238013,
},
["Orbe da Bravura"] = {
238014,
238017,
238019,
238020,
243584,
},
["Alertar os Jogadores sobre a Nova de Força"] = {
238016,
},
["Águia Chifre Celeste na Espera"] = {
238034,
},
["Canalização de Mor'zul"] = {
238036,
},
["Banquete Carniceiro"] = {
238042,
},
["Gelidez Rúnica"] = {
238043,
},
["Açoite de Sombras"] = {
238044,
},
["Olhos Abertos"] = {
238045,
},
["Ordálio Duradouro"] = {
238046,
},
["Luz da Estrela da Noite"] = {
238047,
},
["Garras Estraçalhadoras"] = {
238048,
},
["Luz da Lua Esplendorosa"] = {
238049,
},
["Restauração Eterna"] = {
238050,
},
["Serpentes Rastejantes"] = {
238051,
},
["Flechas Infalíveis"] = {
238052,
},
["Mandíbulas do Mangusto"] = {
238053,
},
["Intensidade de Aegwynn"] = {
238054,
},
["Pré-ignição"] = {
238055,
},
["Lança de Obsidiana"] = {
238056,
},
["Fórmula das Trevas"] = {
238057,
},
["Tentáculos do Reviver"] = {
238058,
},
["Transtorno Tripolar"] = {
238059,
316528,
316529,
316536,
316600,
},
["Munificência de Tyr"] = {
238060,
},
["Égide Sagrada"] = {
238061,
385515,
},
["Veredito Íntegro"] = {
238062,
238996,
267610,
},
["Brandura"] = {
238063,
},
["Carícia dos Naaru"] = {
238064,
},
["Escuridão Bestial"] = {
238065,
},
["Estrangulador"] = {
238066,
},
["Sabremétrica"] = {
238067,
},
["Desestabilização Elemental"] = {
238069,
},
["Martelo Estrondoso"] = {
238070,
},
["Andamaré"] = {
238071,
},
["Esquadrinhante"] = {
238072,
},
["Mão Esquerda das Trevas"] = {
238073,
238998,
},
["Tempestade de Espadas"] = {
238075,
261581,
261583,
385512,
388903,
439601,
},
["Pulso de Batalha"] = {
238076,
},
["Bastião dos Aspectos"] = {
238077,
},
["Calafrios Rúnicos"] = {
238079,
},
["Emissário da Morte"] = {
238080,
},
["Almas em Erupção"] = {
238082,
243160,
},
["Altos e Baixos"] = {
238083,
},
["Fúria de Ashamane"] = {
238084,
240670,
},
["Talha-carne"] = {
238085,
},
["Alegria da Primavera"] = {
238086,
240484,
},
["Talho-relâmpago"] = {
238087,
},
["Vínculo da Garra"] = {
238089,
},
["Avareza de Aluneth"] = {
238090,
},
["Calor da Fênix"] = {
238091,
240671,
},
["Chuva Congelante"] = {
238092,
240555,
373131,
389604,
389620,
389637,
389966,
389971,
390180,
390186,
390191,
390205,
394074,
395191,
},
["Protelar"] = {
238093,
},
["Brumas Efusivas"] = {
238094,
},
["Mestre das Combinações"] = {
238095,
240672,
},
["Defensor da Verdade"] = {
238097,
240059,
},
["Bênção da Crematória"] = {
238098,
},
["Tirania da Dor"] = {
238099,
},
["Misericórdia do Anjo"] = {
238100,
},
["Preparado Denso"] = {
238102,
240523,
},
["Vigor do Terroraço"] = {
238103,
},
["Invólucro de Sombras"] = {
238104,
},
["Voragem Dilatante"] = {
238105,
381707,
},
["Mudanças no Ar"] = {
238106,
},
["Sementes Sinistras"] = {
238108,
},
["Mandíbulas da Sombra"] = {
238109,
},
["Alma do Massacre"] = {
238111,
240432,
},
["Sangue das Juras"] = {
238112,
},
["Escamas Rebrilhantes"] = {
238113,
},
["Bebedor de Almas"] = {
238114,
240558,
},
["Quebra-tronos"] = {
238115,
},
["Garras Negras"] = {
238116,
},
["Ofensiva Caótica"] = {
238117,
},
["Invocação Circadiana"] = {
238119,
},
["Fragilidade do Dessangrador"] = {
238120,
},
["Semblante Patagórico"] = {
238121,
},
["Profundamente Enraizado"] = {
238122,
},
["Comandante Naja"] = {
238123,
243042,
},
["Estouro Ciclônico"] = {
238124,
},
["Ecos de Ohn'ara"] = {
238125,
},
["Tempo e Espaço"] = {
238126,
},
["Erupção Glacial"] = {
238128,
},
["Gole Rápido"] = {
238129,
383764,
388505,
},
["Sussurros de Shaohao"] = {
238130,
},
["Aurora Sagrada"] = {
238132,
243174,
},
["Impávido Abençoado"] = {
238133,
242869,
},
["Julgar Indigno"] = {
238134,
},
["Barreira Eterna"] = {
238135,
},
["Ondulação Cósmica"] = {
238136,
},
["Açoito da Insanidade"] = {
238137,
},
["Circulação Sinistra"] = {
238138,
},
["Dados Viciados"] = {
238139,
240837,
256170,
256171,
447389,
1216708,
},
["Tempestade Sísmica"] = {
238141,
},
["Chamas Açoitantes"] = {
238142,
},
["Águas Profundas"] = {
238143,
276816,
295530,
295531,
295570,
313173,
313186,
1284945,
1284952,
},
["Ascendência de Thal'kiel"] = {
238145,
},
["Fissura de Chamas"] = {
238146,
242983,
243045,
423874,
423884,
1280875,
},
["Precisão do Carrasco"] = {
238147,
242188,
262128,
272867,
272870,
386633,
386634,
},
["Morte e Glória"] = {
238148,
},
["Trovão de Neltharion"] = {
238149,
},
["Criar Item"] = {
238215,
238216,
238217,
238225,
238226,
238233,
238235,
238240,
238241,
238278,
238280,
238290,
238291,
238293,
238294,
238295,
238436,
239910,
305183,
306454,
},
["Feixe do Pilar"] = {
238244,
238335,
240630,
},
["Corrente Agarrante"] = {
238253,
},
["Evocar Espírito Tauren Furioso"] = {
238299,
},
["Terreno Difícil"] = {
369336,
369337,
},
["Evocar Espírito Altaneiro Dócil"] = {
238301,
},
["Mod Scale 100%"] = {
238309,
},
["Evocar Nodo Lucrativo"] = {
238314,
238404,
},
["Transformar Altaneiro"] = {
238317,
},
["Tempestade Turbilhante"] = {
238319,
},
["Masmorra de Batalha de Mascotes: Gnomeregan"] = {
238324,
285637,
286154,
},
["White Banish State - No Sound"] = {
238325,
},
["Limpar"] = {
238407,
281604,
291565,
330275,
334976,
344584,
344585,
363040,
418032,
1246506,
1250159,
1288868,
},
["Evocar Espírito Altaneiro Perturbado"] = {
238409,
238411,
238412,
238414,
},
["Player Cover Aura"] = {
238413,
},
["Evocar Tumba Coletiva"] = {
238415,
},
["Evocar Diário"] = {
238421,
},
["Tribos de Alta Montanha"] = {
238423,
},
["Efeito Evocado"] = {
238424,
},
["Player Cover Aura - Heal Ping"] = {
238425,
281997,
},
["Cinematics Test Lighting"] = {
238433,
},
["Chutaço"] = {
238437,
},
["Player Cover Aura - Resurrect Ping"] = {
238438,
},
["Evocar Súcubos"] = {
238439,
238440,
238441,
},
["Evocar Lorde Abissal Reanimado"] = {
238447,
},
["Evocar Caveira do Lorde Abissal"] = {
238456,
},
["Evocar Chifre"] = {
238457,
},
["Resíduo de Alma"] = {
238459,
},
["Runa da Bravura"] = {
238466,
},
["Luz do Tece-sonhos"] = {
238467,
},
["CA"] = {
238474,
},
["Biblioteca Maravilhosa"] = {
238477,
238479,
243488,
243489,
243490,
243491,
243492,
243493,
243600,
243601,
243602,
243603,
243606,
243607,
243608,
243823,
},
["Rumo às Terras Sombrias"] = {
238478,
},
["Evocar Corcel Vil"] = {
238481,
},
["Intro Concluída"] = {
238491,
},
["Evocar Nodo Demoníaco"] = {
238494,
238495,
238496,
},
["Signo do Lírio Crepuscular"] = {
238497,
238507,
238508,
},
["Arcane Dissolve Out"] = {
238504,
255976,
},
["Dissolução da Resistência de Entrada"] = {
238506,
},
["Jogar Caixote Língua de Serpe"] = {
238520,
238522,
},
["Marca da Resistência"] = {
238521,
},
["Armadilha de Arqueologia - Taurens de Alta Montanha"] = {
238528,
},
["Vá à Plataforma Asavil"] = {
238529,
},
["Armadilha de Arqueologia - Altaneiros"] = {
238530,
},
["Armadilha de Arqueologia - Demoníaca"] = {
238531,
},
["Absorvendo o Poder de Eluna"] = {
238533,
},
["Launch Highmountain DS Scenario"] = {
238536,
},
["Warm Up Shine of Aviana Scenario"] = {
238539,
},
["Manastilhas Ancestrais"] = {
238541,
238542,
},
["Verme Enterrado Fixar"] = {
238544,
},
["Desaparecimento de Espírito Blanche"] = {
238545,
},
["Roubar Corcel Vil"] = {
238547,
},
["Anotações de Pesquisa de Artefato coletadas"] = {
238548,
},
["Começar Fase 2"] = {
238549,
},
["Evocar Águia de Guerra da Intro"] = {
238554,
},
["[DNT] Activate Hidden Artifact Forge"] = {
238556,
},
["Conversation - Part I"] = {
238557,
},
["Pescoço Anelado"] = {
238561,
},
["Guardian RP Aura"] = {
238564,
},
["Tratador de Morcegos - Acorrentar Asavil Selvagem"] = {
238567,
},
["Lançar Cenário do Alerta de Azeroth"] = {
238571,
},
["Teleporte para o Pântano"] = {
238581,
},
["Esmagamento Odioso"] = {
238586,
253613,
},
["Lâmina Estripadora"] = {
238594,
253610,
},
["Táxi Girocóptero"] = {
238596,
},
["Leap 01"] = {
238597,
238638,
268820,
},
["Leap 02"] = {
238599,
},
["Redução de Pulsação"] = {
238600,
},
["Laçado"] = {
238603,
252012,
316323,
377613,
},
["Saudação Vethir"] = {
238604,
},
["Final Kill Credit"] = {
238608,
},
["Montar Asavil Selvagem - seguro"] = {
238609,
},
["Scenario Complete Credit"] = {
238610,
},
["Viagem ao Martelo Vil"] = {
238611,
},
["First Kill Credit"] = {
238612,
},
["Second Kill Credit"] = {
238613,
},
["Sangramento Periódico"] = {
238614,
238615,
},
["Saudar Falcolobo"] = {
238625,
},
["Doug Test - new Spell"] = {
238631,
},
["Farreando a Noite Inteira"] = {
238633,
238635,
},
["Cosmetic Drogbar Fist Blocker"] = {
238634,
},
["Cosmetic Nature Cast (Instant)"] = {
238636,
},
["Ping Ryanna"] = {
238644,
},
["Urro Selvagem"] = {
238657,
241758,
},
["Patada Selvagem"] = {
238660,
401366,
},
["Criação Selvagem"] = {
238664,
238665,
238670,
238671,
},
["Fuja de Tugar"] = {
238667,
},
["Fel Arcane Beam (Cosmetic)"] = {
238672,
},
["Vento Ventania"] = {
238676,
238680,
241755,
357896,
357903,
357907,
357908,
385748,
428907,
},
["Atualização"] = {
238683,
243478,
},
["Batalha Final"] = {
238684,
},
["Lança da Vingança"] = {
238690,
},
["Plantando Explosivo"] = {
238699,
},
["Tessália está Perto"] = {
238702,
239119,
239202,
},
["Transformar Verme Enterrado"] = {
238703,
},
["Bolsos Poeirentos"] = {
238986,
},
["Players In Instance Check"] = {
238987,
},
["Espinhos Farpados"] = {
238990,
},
["Raiva Vraikal"] = {
238992,
},
["Death FX"] = {
238993,
},
["Priest Hover Test"] = {
238997,
},
["Biologia Arcana"] = {
239000,
243307,
},
["Corpóreo"] = {
239002,
464371,
},
["Dissonância"] = {
239014,
239015,
288572,
312855,
409126,
},
["Evoca uma Águia de Guerra dos Taurens Cativa"] = {
239009,
},
["8.0 Prototype - Despawn Ecology Controller"] = {
239011,
},
["RShwayder Test 01"] = {
239012,
},
["Mecatraje Forjado a Luz"] = {
250830,
251486,
251487,
254808,
},
["Palidez Anímica"] = {
239016,
239978,
},
["Destruir Nau da Legião"] = {
239017,
241543,
241682,
},
["Guardian Cosmetics"] = {
239018,
},
["Ping Thisalee - Questgiver"] = {
239019,
239127,
},
["Lança nas Costas"] = {
239020,
},
["Cuidado"] = {
239023,
},
["Illidan Cosmetic Combat"] = {
239024,
243271,
},
["Concordância da Queda da Legião"] = {
239042,
242583,
242584,
242586,
243096,
},
["Oferenda a Aviana posicionada"] = {
239044,
},
["Lasan Stage 0 Intro Conversation"] = {
239045,
},
["Mayla Stage 2 Assistant Request Conversation"] = {
239046,
},
["Aura: Ready for Portal"] = {
239051,
},
["Chamado da Aranha"] = {
239052,
239053,
},
["Stomp - Credit"] = {
239055,
},
["Novelo Vil"] = {
239056,
363299,
363301,
},
["Doom Guard LT Ambush Convo"] = {
239059,
},
["Fel Haze Not Visible"] = {
239060,
},
["\"Lobo Solitário\" Aceito"] = {
239061,
},
["Lasan & Mayla Stage 5 Escort Conversation"] = {
239066,
},
["Estouro de Fragmento"] = {
239068,
},
["Lasan, Mayla & Commander Stage 9 Eliminate Conversation"] = {
239073,
},
["Kill Credit: Spotter Location"] = {
239087,
},
["Chapéu Gigante"] = {
239090,
},
["Lasan & Mayla Stage 6 Review Orders Conversation"] = {
239091,
},
["_JKL - Async"] = {
239092,
},
["Geração de Cria Espontânea"] = {
239105,
},
["Kill Demon Boss"] = {
239108,
},
["Spontaneous Obliteration Spawn"] = {
239111,
},
["Highmountain Assault - Conversation"] = {
239115,
},
["Lasan Stage 10 Escape Conversation"] = {
239116,
},
["Treasure Hunting Tracking Quest"] = {
239121,
},
["_JKL - Async Test"] = {
239122,
},
["Chamado do Portal"] = {
239123,
},
["Conversation - Arax'ath TH"] = {
239124,
},
["Gatilho de Retorno"] = {
239125,
},
["Chamado de Goldrinn"] = {
239126,
},
["Viajar para Muralha Celeste"] = {
239128,
},
["_JKL - Async Setup"] = {
239133,
},
["Lasan Stage 6 Leaves Conversation"] = {
239134,
},
["Erupção Atormentada"] = {
239136,
},
["Vilessência"] = {
239137,
},
["Aprimoramento de Vilessência"] = {
239138,
},
["Retorno de Tessália ao Santuário"] = {
239148,
239241,
},
["Fragmentação Espontânea"] = {
239159,
},
["Dissolução Vil de Saída"] = {
239160,
1242968,
},
["Escolher Livro"] = {
239165,
},
["\"Avanço da Natureza\" Aceito"] = {
239170,
},
["Vileza Derretida"] = {
240363,
241556,
250907,
},
["Aplicar Fase de Combate da Clareira da Lua"] = {
239174,
},
["Extraindo"] = {
251866,
301058,
311512,
311513,
363865,
},
["Cosmetic Fire Patch Visual"] = {
239182,
},
["Consertando"] = {
258877,
272322,
272811,
272813,
279604,
286562,
293702,
313599,
314204,
317723,
320080,
323768,
359362,
392129,
398284,
407181,
412192,
412197,
412228,
412563,
412564,
445540,
445817,
446784,
450541,
472378,
473148,
1268929,
1271768,
},
["Untando"] = {
468258,
},
["End Scene"] = {
239198,
239200,
},
["Escuridão Duradoura"] = {
457056,
457273,
},
["Combustão Vil"] = {
239213,
},
["Olhar Ofuscante"] = {
239232,
},
["Proteção de Trovejardus"] = {
239222,
},
["Criar Carregamento - Tropa - Guerreiro - Força de Ataque"] = {
239228,
},
["Criar Tropa - Guerreiro - Força de Ataque"] = {
239229,
},
["Voar Para Segurança"] = {
239231,
},
["Destruição Concentrada"] = {
239236,
239237,
},
["Cosmetic Whirlwind"] = {
239239,
},
["Platform Jump - East > North"] = {
239240,
},
["Platform Jump - North > East"] = {
239252,
},
["Platform Jump - East > South"] = {
239257,
},
["Platform Jump - North > West"] = {
239258,
},
["Platform Jump - West > North"] = {
239259,
},
["Platform Jump - West > South"] = {
239260,
},
["Platform Jump - South > West"] = {
239261,
},
["Platform Jump - South > East"] = {
239262,
},
["Platform Jump - Land Cosmetic"] = {
239263,
},
["Tempestade Peçonhenta"] = {
239265,
239269,
1309418,
},
["Limpaquoso"] = {
239270,
298290,
310557,
1328463,
},
["Criar Carregamento - Tropa - Cavaleiro da Morte - Friarrasas dos Cavaleiros de Ébano"] = {
239273,
},
["Criar Tropa - Cavaleiro da Morte - Friarrasas dos Cavaleiros de Ébano"] = {
239274,
},
["Fogovil Medonho"] = {
239275,
},
["Teias Viscosas"] = {
239278,
239281,
},
["Arremessar Glóbulo"] = {
239284,
},
["Kill Credit: Fire"] = {
239289,
},
["Transformação de Karla"] = {
239299,
},
["Retornar a Limpaquoso"] = {
239300,
298308,
},
["Teleporte: Chapéu de Akazamzarak"] = {
239303,
},
["\"Vínculo do Bosque\" Aceito"] = {
239311,
},
["Criar Carregamento - Tropa - Caçador de Demônios - Shivarra"] = {
239312,
},
["Criar Tropa - Caçador de Demônios - Shivarra"] = {
239313,
},
["Criar Carregamento - Tropa - Druida - Guardiões do Bosque Onírico"] = {
239318,
},
["Criar Tropa - Druida - Guardiões do Bosque Onírico"] = {
239319,
},
["Criar Carregamento - Tropa - Caçador - Caçadores Filhos da Noite"] = {
239321,
},
["Criar Tropa - Caçador - Caçadores Filhos da Noite"] = {
239322,
},
["Criar Carregamento - Tropa - Monge - Mestres da Serenidade"] = {
239324,
},
["Criar Tropa - Monge - Mestres da Serenidade"] = {
239325,
},
["Funil de Alma do Berrante de Helya"] = {
239328,
},
["Filtrar Vileza"] = {
239331,
},
["Presença Purificante"] = {
239336,
},
["Evocar Campeão"] = {
239341,
239346,
},
["Evocar Daglop"] = {
239342,
},
["Infazzar Escapou"] = {
239345,
},
["Energia Vil Curiosa"] = {
239351,
},
["Shoulder Demon - Clean-Up"] = {
239354,
},
["Gambler Intro Conversation"] = {
239355,
},
["Gororoba de Campeão"] = {
239356,
},
["Cosmético da Luz Aberrante"] = {
239359,
},
["Aberrance Pop Cover"] = {
239360,
},
["Cosmético da Vileza Aberrante"] = {
239361,
},
["Fugu Delicioso"] = {
239369,
239388,
239393,
239403,
},
["Hipogrifo Espectral Veloz"] = {
239363,
},
["Criar Carregamento - Tropa - Paladino - Cruzados do Punho de Prata"] = {
239365,
},
["Criar Tropa - Tropa - Paladino - Cruzados do Punho de Prata"] = {
239366,
},
["Criar Carregamento - Tropa - Sacerdote - Sacerdotes Encapuzados"] = {
239367,
},
["Criar Tropa - Sacerdote - Sacerdotes Encapuzados"] = {
239368,
},
["Criar Carregamento - Tropa - Ladino - Assassinos do Corvoforte"] = {
239370,
},
["Criar Tropa - Ladino - Assassinos do Corvoforte"] = {
239371,
},
["Lançar Feitiço de Eluna das Sombras"] = {
239372,
},
["Criar Carregamento - Tropa - Xamã - Protetores da Harmonia Telúrica"] = {
239373,
},
["Construir Tropa - Xamã - Protetores da Harmonia Telúrica"] = {
239374,
},
["Criar Tropa - Bruxo - Demônios Guardas Vis"] = {
239377,
},
["Preso Pelo Estilhaço Ancestral"] = {
239380,
239437,
},
["Largar Balde"] = {
239389,
239410,
},
["Estilhaço de Vinculação Ancestral"] = {
239390,
},
["20% de Bônus"] = {
239395,
},
["10% de Bônus de Mitigação"] = {
239396,
},
["Cenário - Aquecimento - Você Não Pode Tirar o Céu de Mim"] = {
239400,
},
["Vórtice Aguilhoante"] = {
239406,
240919,
240920,
242482,
},
["Ondulação Curativa"] = {
239404,
239455,
239456,
},
["Celumbra, a Dicotomia da Noite"] = {
239412,
},
["Refúgio Eterno da Sentinela"] = {
239413,
241846,
},
["Poleiro da Vigilância"] = {
239414,
242066,
},
["Coragem Incessante de Rethu"] = {
239415,
242597,
242599,
242601,
},
["Thunderaan Kill Credit"] = {
239416,
},
["Eventos Finais"] = {
239421,
},
["Tubarão Medonho"] = {
239423,
239424,
239430,
239434,
239435,
239436,
},
["Arrebentação Obliterante"] = {
251921,
},
["Cosmetic - Giant Demonic Circle"] = {
239440,
},
["Portal de Áquerus"] = {
239443,
239445,
},
["Som do Portal"] = {
239449,
},
["Tormenta de Gelo"] = {
239450,
},
["Ventos Reconfortantes"] = {
239457,
261525,
},
["Destruir Balde"] = {
239463,
},
["Ocultar Cena de Jogador"] = {
239464,
278009,
291516,
},
["Sensação Inexplicável"] = {
239465,
},
["Ciclone da Tempestade de Areia - Aleatório"] = {
239467,
},
["Rohash Kill Credit"] = {
239472,
},
["Nezir Kill Credit"] = {
239478,
},
["Anshal Kill Credit"] = {
239479,
},
["Cena de Iceberg"] = {
239480,
},
["Espectro Gélido"] = {
239481,
},
["Agarrar Câmera"] = {
239483,
},
["Illidan Aparece"] = {
239484,
},
["Illidan Some"] = {
239485,
},
["Lobo Comendo"] = {
239490,
257295,
},
["Scenario Quest Available"] = {
239493,
},
["Lethecus Kill Credit"] = {
239516,
},
["Reaction Aura"] = {
239517,
},
["Bronze Dragon Conversation"] = {
239518,
},
["Send Event - Distressed NPC"] = {
239521,
},
["General Trigger 1 to Jarod"] = {
239542,
},
["Controlled Chaos Visual"] = {
239551,
239552,
239553,
},
["Red Dragon Conversation 2"] = {
239555,
},
["Death Knight Mount Scenario 1"] = {
239557,
},
["Death Knight Mount Scenario 1 Exit"] = {
239571,
},
["Encontrar-se com Tessália"] = {
239572,
},
["Thal'kiel's Conversation"] = {
239576,
252928,
},
["Bloqueador"] = {
239578,
243910,
253348,
274298,
276735,
280183,
280261,
406824,
465786,
465788,
465794,
1217192,
1217196,
1217197,
1218099,
1218100,
1218101,
1271771,
1271774,
1272150,
1272151,
1286085,
1293179,
1308090,
},
["Conversation - Broken Shore 1"] = {
239585,
},
["Conversation - Broken Shore 2"] = {
239588,
},
["Conversation - Broken Shore 3"] = {
239593,
},
["Conversation - Broken Shore 4"] = {
239594,
},
["Legion 7.2 Patch Quest Launch"] = {
239624,
},
["Conversation - Broken Shore 5"] = {
239626,
},
["Conversation - Broken Shore 6"] = {
239627,
},
["Conversation - Broken Shore 7"] = {
239628,
},
["Conversation - Broken Shore 8"] = {
239629,
},
["Conversation - Broken Shore 9"] = {
239630,
},
["Essência Redimida"] = {
239638,
},
["Chefes - Regeneração de Energia"] = {
239643,
},
["Tesouros Vis"] = {
239645,
},
["Caçador Épico"] = {
239647,
},
["Forças da Ordem"] = {
239648,
},
["Golpe Meridiano"] = {
239654,
239655,
},
["Mephistroph Derrotado"] = {
239658,
},
["Enviar Bruxo de Demonologia - Mephistroph Derrotado - Evento"] = {
239659,
},
["Evocar Temível Totem"] = {
239662,
239664,
239678,
239679,
239680,
},
["Detonação Anímica"] = {
256899,
},
["Chamado da Matilha"] = {
239669,
239671,
},
["Explosão de Fogo-fátuo"] = {
239672,
},
["Peixe na Rede"] = {
239673,
},
["Intensificação"] = {
239676,
239695,
239696,
239698,
239699,
239700,
239701,
239702,
239703,
239704,
239705,
239706,
239707,
239708,
239709,
239710,
239711,
239712,
239713,
239714,
239715,
239716,
239719,
239720,
239722,
239723,
239724,
239725,
239726,
239727,
239728,
239729,
239730,
239731,
239732,
239733,
},
["Gambler Flavor Conversation"] = {
239682,
239683,
239684,
239685,
239686,
},
["Jogar Bolsa"] = {
239690,
},
["Acampamento da Legião Invadido"] = {
239691,
239692,
},
["Envolver Alma"] = {
239697,
},
["Kil'jaeden Derrotado"] = {
239747,
239763,
},
["Enviar Demonologia - Kil'jaeden Derrotado - Evento"] = {
239748,
},
["Vil Explosivo"] = {
239754,
239755,
239788,
239789,
239791,
239792,
239793,
239794,
},
["Reação do Machado"] = {
239758,
},
["Enviar CdM de Sangue - Kil'jaeden Derrotado - Evento"] = {
239764,
},
["Tanque de Guerra Qiraji Roxo"] = {
239769,
},
["Tanque de Guerra Qiraji Preto"] = {
239770,
},
["Atamar Kvaldir"] = {
239777,
},
["Não Lançar Funil de Vida"] = {
239779,
},
["Revés Maior"] = {
239782,
},
["Trash Add - Summon Cosmetic"] = {
239784,
},
["Reanimação Profana"] = {
239786,
},
["Zéfiros do Rejuvenescimento"] = {
239787,
},
["Osteoputrefação Instável"] = {
239790,
},
["Cosmetic - Bird in Mouth"] = {
239799,
},
["Canalizar Lança-orbe"] = {
239800,
},
["Carry Bag"] = {
239803,
},
["Enviar Ping do Altar"] = {
239805,
},
["Dissipado"] = {
239809,
},
["Death Knight Mount Scenario 2"] = {
239820,
},
["Asas de Morcevil Esfarrapadas"] = {
245779,
246465,
},
["Batendo em Você!"] = {
239827,
239830,
},
["Outro  Conversation"] = {
239842,
},
["Intro"] = {
239847,
1226841,
1281808,
1281978,
},
["Cancelar Ondulação Curativa"] = {
239881,
},
["Bênção de Trovejardus"] = {
239882,
},
["Raio de Gelo e Vileza"] = {
239883,
},
["Arcane Channeling"] = {
239886,
239888,
},
["Raio de Ar e Vileza"] = {
239892,
},
["Raio de Fogo e Vileza"] = {
239893,
},
["Lançamento de Hozen"] = {
239897,
},
["Aura Infernal"] = {
239898,
},
["Cerveja Propulsora"] = {
239899,
},
["Evocação de Morto-vivo Feral"] = {
239900,
239901,
},
["Intro Beam"] = {
239903,
239904,
},
["Vara de Salto dos Hozens"] = {
242065,
},
["Lâmina Pingando"] = {
239907,
239915,
},
["Caixa-de-céu da Geleira"] = {
239911,
},
["Cutscene"] = {
239912,
260706,
260707,
},
["Central Stalker Aura"] = {
239913,
239914,
},
["Baú Escondido dos Língua de Serpe Saqueado"] = {
239916,
},
["Protocolo de Contenção Vil"] = {
239917,
239925,
239985,
239986,
},
["7.2 Broken Shore - Buildings - Mage Tower - Unlock Kill Credit"] = {
239922,
},
["Cancelar Aura de Ensopado"] = {
239926,
},
["Cancelar Aura de Entrada (Direita)"] = {
239929,
},
["Garravis"] = {
239931,
239932,
245509,
},
["Santuário Antigo"] = {
239933,
},
["Sabedoria Ancestral"] = {
239936,
1238279,
},
["Ventos Ancestrais"] = {
239937,
},
["Cancelar Aura de Entrada (Esquerda)"] = {
239938,
},
["Tempo de Perseguição do Verme Entocado"] = {
239942,
},
["Visual Aleatório de Runa JxJ"] = {
239945,
},
["Play Scene - Mage Tower Unlocked"] = {
239949,
},
["Crescentes e Minguantes"] = {
239952,
},
["7.2 Broken Shore - Buildings - Mage Tower - Unlock Kill Credit and Cinematic"] = {
239955,
},
["Play Scene - Command Center Unlocked"] = {
239956,
},
["Ciclone de Trovejardus"] = {
239957,
242401,
242402,
242403,
242404,
242405,
242406,
242407,
},
["Cosmetic Cyclone"] = {
239958,
},
["Dissolução de Garralua de Entrada"] = {
239960,
},
["7.2 Broken Shore - Buildings - Nether Disruptor - Unlock Kill Credit and Play Scene"] = {
239961,
},
["Play Scene - Nether Disruptor Unlocked"] = {
239962,
},
["Esforços de Guerra"] = {
239966,
},
["Sele o Seu Destino"] = {
239967,
},
["O Destino lhe Sorri"] = {
239968,
},
["Eternévoa"] = {
239969,
258515,
258583,
},
["Teleporte para Marco da Liberdade"] = {
239973,
244591,
},
["Segredos Dracônicos - Aceitar Conversa"] = {
239979,
},
["All Dragons Done Conversation"] = {
239980,
},
["DEBUG - Output PvP Template"] = {
239984,
},
["Codex Read  Kill Credit"] = {
239987,
},
["Convocar Serpe Gélida"] = {
239989,
},
["Evocar Aleifir de Montaria"] = {
239994,
},
["Evocar Hrafsir de Montaria"] = {
239996,
},
["Evocar Erilar de Montaria"] = {
239997,
},
["Runa Mística"] = {
239998,
},
["Ler Códice - Conversa"] = {
239999,
},
["Massacre do Dragão"] = {
240318,
},
["Teleportar de Volta para Salão da Ordem - Xamã"] = {
240001,
},
["Cosmetic Fire Orb State"] = {
240002,
},
["Ride Stage 2 Bombing Drake"] = {
240003,
},
["pattymack - Test - Hunter - Cobra Shot"] = {
240007,
},
["Medo de Filhote de Morcevil"] = {
240008,
},
["Banindo"] = {
240010,
},
["Escudo de Zeritas"] = {
240016,
},
["7.2 Broken Shore - Buildings - Activation Buff - Manager"] = {
240022,
},
["Evocar Magatha"] = {
240023,
},
["AI Test - Nearby Unit Tracker"] = {
240025,
},
["Bug - Area Trigger Server Crash"] = {
240026,
},
["Dano de Arremessar Pedregulho"] = {
240027,
},
["Magatha está Perto"] = {
240030,
},
["Play Scene - Azsuna  Legion Ship"] = {
240031,
},
["Multi-Shot"] = {
240038,
},
["7.2 PVP Weekly Quest - Bonus Roll Loot - Arena (2v2)"] = {
240041,
},
["7.2 PVP Weekly Quest - Bonus Roll Prompt - Arena (2v2)"] = {
240042,
},
["Correnteza Meridiana"] = {
240043,
},
["Cosmetic Bone Shield"] = {
240046,
},
["7.2 PVP Weekly Quest - Bonus Roll Loot - Arena (3v3)"] = {
240047,
},
["7.2 PVP Weekly Quest - Bonus Roll Prompt - Arena (3v3)"] = {
240048,
},
["7.2 PVP Weekly Quest - Bonus Roll Loot - Arena (10v10)"] = {
240051,
},
["7.2 PVP Weekly Quest - Bonus Roll Prompt - Arena (10v10)"] = {
240052,
},
["Ligar Luz Dourada"] = {
240055,
},
["Vínculo da Colisão de Sombras"] = {
240067,
},
["Trigger Self and Summons 1"] = {
240068,
},
["Trigger Self and Summons 2"] = {
240069,
},
["Trigger Self and Summons 3"] = {
240070,
},
["Respeitável"] = {
240072,
240979,
},
["Disparo Cuidadoso"] = {
240075,
},
["Trigger Self and Summons 4"] = {
240076,
},
["Trigger Self and Summons 5"] = {
240077,
397504,
},
["Trigger Self and Summons 6"] = {
240078,
391578,
},
["Trigger Self and Summons 7"] = {
240079,
},
["PattyMack - Test - Shoot"] = {
240080,
},
["Trigger Self and Summons 8"] = {
240082,
},
["Usar Tear da Graça da Rainha"] = {
240092,
},
["A Pedra da Ruína"] = {
240093,
240142,
},
["Criar Estelatrama e Umbratrama"] = {
241430,
},
["Reproduzir Cena - Nave da Legião de Alta Montanha"] = {
240118,
},
["Arremessar Bomba Vil"] = {
240119,
},
["Dispensar Campeão"] = {
240122,
},
["Reação de Antaen"] = {
240124,
},
["Seguidor Entra no Grupo"] = {
240128,
},
["Poeira"] = {
240139,
240140,
240141,
246032,
},
["Magni Conversation"] = {
240143,
240289,
240291,
240292,
240557,
243522,
},
["Trigger Self and Summons 9"] = {
240145,
},
["Magni Communication Crystal"] = {
240146,
},
["Ajustando"] = {
240153,
240178,
240179,
362281,
362284,
362285,
362289,
448976,
},
["Transferência Imperceptível ao Cenário da Costa Partida"] = {
240161,
240189,
},
["Transferência de Aquecimento ao Cenário da Costa Partida"] = {
240162,
},
["Curando Ferimentos"] = {
325222,
},
["Trigger Self and Summons 10"] = {
240174,
},
["Doomstone Overload"] = {
240185,
},
["Trigger Self and Summons 11"] = {
240187,
},
["Intimidating Shout"] = {
240190,
},
["A graça de Eluna"] = {
240192,
241002,
},
["Execute"] = {
240193,
},
["Hamstring"] = {
240196,
},
["Disengage"] = {
240197,
},
["Pummel"] = {
240198,
},
["Evocar Espírito Aviltado"] = {
240201,
},
["Bladestorm"] = {
240203,
240204,
},
["Aura de Reação"] = {
240207,
},
["Montar em Daumyr"] = {
240211,
},
["Squelch Fel Reaver Warning Sound"] = {
240214,
},
["Loa Visual - Gold"] = {
240215,
},
["Something's Fishy (HIDDEN)"] = {
240223,
},
["Usar Casa do Hrul"] = {
240234,
},
["Play Scene: Village Intro"] = {
240239,
},
["Transformar: Dragão Vermelho"] = {
240244,
},
["Visual da Proteção de Aegwynn"] = {
240255,
},
["Santuário Infiltrado - Conversa"] = {
240260,
},
["Cosmetic Water Entrance"] = {
240261,
},
["Iceburg Scene Kill Credit"] = {
240267,
},
["Módulo do Apocalipse"] = {
258007,
258206,
258207,
},
["Carregar Morto"] = {
240286,
},
["Kill Credit - Ancient Pylon"] = {
240287,
250216,
},
["Resposta da Captura da Coruja"] = {
240290,
},
["Dilaceramento Calcinante"] = {
240293,
240294,
245858,
245859,
1253950,
1253953,
1255208,
1255348,
1257701,
1257721,
1257722,
1257736,
1278803,
1278866,
1278878,
},
["Stormheim 03 - Update"] = {
240296,
},
["Alma Decrescente"] = {
240317,
240324,
240325,
240326,
240348,
240356,
240358,
240359,
240365,
},
["Indumentária: Loriga do Punho de Prata"] = {
240328,
},
["Surgimento de Anomalia Titânica"] = {
240330,
240351,
},
["Gatilho Geral 4 para Si"] = {
240334,
},
["Kill all Naga Brute Adds"] = {
240336,
},
["Gatilho Geral 5 para Si"] = {
240338,
},
["Starter Area Trigger"] = {
240341,
},
["Lower Area Trigger"] = {
240342,
},
["Enviar Ping para Controlador de Ovos Míticos"] = {
240343,
},
["Upper Area Trigger"] = {
240344,
},
["Chocar Ovo Mítico Vermelho"] = {
240345,
},
["Sair Voando"] = {
240346,
242654,
347576,
420197,
},
["Alertar Jogadores sobre Ovos Chocando"] = {
240347,
},
["Kill Credit - Shield Power Crystal"] = {
240355,
},
["Chocar Girino Murloc Mítico Vermelho"] = {
240360,
},
["Gerar Caranguejo"] = {
240362,
},
["Kill Legionfall Cosmetic"] = {
240371,
240373,
},
["Dar Água Benta"] = {
240372,
},
["Geração de Visão Angustiante"] = {
240374,
},
["Pesadelos Coalescentes"] = {
240375,
},
["Usar Aura da Pedra do Firmamento"] = {
240383,
},
["Evocar Mascote de Teste de Arne"] = {
240385,
},
["Usar Aura de Celea"] = {
240387,
},
["Learn Arne's Test Pet"] = {
240388,
},
["Distorção de Chegada"] = {
240389,
241767,
246888,
246896,
247214,
248891,
},
["Berrante Vraikal"] = {
240391,
},
["Escort Trigger 01"] = {
240399,
},
["Faiscante"] = {
240402,
},
["Generic Retrigger"] = {
240405,
},
["Escort Trigger 02"] = {
240409,
},
["Beacon Impact"] = {
240425,
},
["Pedra da Alma do Telmo"] = {
240426,
},
["Chegada do Exército da Luz"] = {
240434,
},
["Bufê de Frutos do Mar"] = {
240435,
},
["Evocar Monstruosidade"] = {
1266486,
},
["Alertar Jogadores de Mais Murlocs Chegando"] = {
240440,
},
["Explosivos"] = {
240444,
243110,
243175,
243180,
341671,
},
["Pronto para voar até a nave da Legião"] = {
240452,
240610,
},
["Berserk Buff Visual"] = {
240461,
},
["Speed Buff Visual"] = {
240462,
},
["Food Buff Visual"] = {
240463,
},
["Teach Taxi Node: Vindicaar"] = {
240469,
},
["Explosovo"] = {
240472,
240490,
243660,
},
["Flight Path: Exodar -> Broken Village"] = {
240474,
},
["Iniciar Introdução da Costa Partida"] = {
240476,
243588,
},
["Descer no Toboágua"] = {
240482,
},
["Cosmetic - Archimonde Fel Orb State"] = {
240486,
},
["Toboágua"] = {
240488,
},
["Ping Passing Villagers"] = {
240492,
},
["Ping Passing Villagers - 2"] = {
240493,
},
["Consumir Vileza"] = {
240495,
},
["Devolver ao remetente"] = {
240496,
240499,
},
["Ping Passing Villagers - 3"] = {
240500,
},
["Colocar Bomba"] = {
240502,
240697,
},
["Flight Path: Broken Village -> Exodar"] = {
240506,
},
["Caixótimo"] = {
240507,
240520,
},
["Crescente"] = {
240526,
},
["Bingo!"] = {
240527,
240530,
240531,
240535,
240536,
240537,
240538,
},
["Minguante"] = {
240528,
1315300,
},
["Raio de Luar"] = {
240529,
},
["Feixe Extremo"] = {
240533,
},
["Generic - Spawn Alpha (70%)"] = {
240534,
},
["Bombas de Mana Adquiridas"] = {
240541,
},
["Exterminadores: Marca do Caçador"] = {
240542,
},
["Explosão do Feixe Extremo"] = {
240544,
},
["Bolha de Velen"] = {
240545,
},
["Kill Credit: \"Whispers of a Frightened World\""] = {
240546,
},
["Whispers of a Frightened World Push"] = {
240549,
},
["Magni Sholazar Conversation"] = {
240552,
},
["Aura de Pés para Ely"] = {
240553,
},
["Sertões Set. 4.x - DGK - Missão Carav Escolta Para a Caravana da Encruzilhada - Segurar Rifle (ELM)"] = {
240565,
},
["Concussive Shot"] = {
240566,
},
["Kill Command"] = {
240567,
240568,
},
["Counter Shot"] = {
240569,
},
["Call Pet"] = {
240570,
},
["Freezing Trap"] = {
240571,
240572,
},
["Impulso da Serpente"] = {
240580,
240592,
},
["Entregar Fichas"] = {
240590,
240730,
240731,
240732,
240733,
240734,
320244,
},
["Ilyssia das Águas"] = {
240593,
},
["Ban-Lu Intro"] = {
240596,
},
["Visual de Estado de Portal Instável"] = {
240600,
},
["Teleportar-se Para Dentro do Monastério Shado-Pan"] = {
240602,
},
["Teleportar-se Para a Nave de Comando do Meio"] = {
240603,
},
["Rompendo Portais Etéreos"] = {
240605,
},
["Conversation: Player Arrives in Stormwind Throne Room"] = {
240612,
},
["Ativar Pilares"] = {
240614,
},
["Pés Nervosos"] = {
240621,
},
["Expulsão da Ira"] = {
240624,
},
["Bênção de Rezan"] = {
240625,
271726,
},
["Brute Stomp"] = {
240627,
},
["Brute Shout"] = {
240632,
},
["Chuva de Vileza"] = {
248326,
248332,
250554,
},
["7.2 Raid - Tomb of Sargeras - Push Loot - Boss 09"] = {
240639,
},
["A Sombra da Sentinax"] = {
240640,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 01"] = {
240641,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 02"] = {
240643,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 03"] = {
240644,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 04"] = {
240645,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 05"] = {
240646,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 06"] = {
240647,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 07"] = {
240648,
},
["Ping (20y Radius)"] = {
240649,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 08"] = {
240650,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 09"] = {
240651,
},
["Expulsion of Anger - Small Missiles"] = {
240654,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 01"] = {
240655,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 02"] = {
240656,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 03"] = {
240657,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 04"] = {
240658,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 05"] = {
240659,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 06"] = {
240660,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 07"] = {
240661,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 08"] = {
240662,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 09"] = {
240663,
},
["Pegar Bombas"] = {
240664,
412247,
},
["Expulsion of Anger - Big Missile"] = {
240665,
},
["Expulsion of Anger - Summon Sha"] = {
240666,
},
["Cancelar Aplicações de Pés Nervosos"] = {
240667,
},
["Evocar Combatente da Queda da Legião"] = {
240668,
},
["Akule Chifre do Rio"] = {
240677,
},
["Diabrius"] = {
240678,
},
["Guardiã Raynae"] = {
240679,
},
["Sha'leth"] = {
240680,
},
["Corbyn"] = {
240681,
},
["Ping Brute"] = {
240682,
},
["Visuais de Brutamontes"] = {
240683,
},
["Pegada 1"] = {
240684,
},
["7.2 Broken Shore - Buildings - Enable Command Center Buff for Player"] = {
240685,
},
["7.2 Broken Shore - Buildings - Enable Nether Disruptor Buff for Player"] = {
240686,
},
["Armadilha de Aegwynn"] = {
240700,
240704,
240705,
240822,
240825,
},
["Pegada 2"] = {
240691,
},
["Pegada 4"] = {
240693,
},
["Pegada 3"] = {
240694,
},
["Comunhão com a Água"] = {
240695,
},
["Chamas da Ruína"] = {
406151,
406322,
},
["Bird Summoned Khadgar Conversation"] = {
240699,
},
["Alertar Jogadores de Murlocs Chegando"] = {
240724,
},
["Imunidade ao Estouro Aquoso"] = {
240726,
},
["Bomba de Polimorfia"] = {
418591,
418717,
},
["Fúria Tectônica"] = {
240740,
},
["Explosão do Motor da Alma"] = {
240741,
},
["Fulminação Vil"] = {
240742,
240744,
},
["Fera do Fardo"] = {
240743,
297181,
},
["Dungeon Steps 3 Intro Convo"] = {
240747,
},
["Dungeon Maiev Steps Outro Convo"] = {
240749,
},
["Kill Eredar"] = {
240762,
},
["Semente de Zoroth"] = {
240830,
240831,
},
["Alertar Jogadores de Nagas Chegando"] = {
240765,
},
["Murro Sagrado"] = {
240768,
},
["Alertar Jogador Alvejado"] = {
240771,
},
["Exterminadores: Energizar"] = {
240772,
},
["Plant FeederBotanist RP"] = {
240773,
240779,
240787,
},
["Exterminadores: Desenergizar"] = {
240775,
241791,
},
["pattymack - test - Hunter - Aimed Shot"] = {
240776,
},
["xxOLD -Beast of Burden"] = {
240778,
},
["Master Bu Finale"] = {
240783,
240785,
},
["Enviar Ping de Libertação da Jaula"] = {
240791,
},
["Imunidade ao Ataque Motivado"] = {
240792,
255483,
},
["Missão de Ataque Iniciada"] = {
240795,
},
["Citadel -> Nexus Teleport"] = {
240796,
},
["Nexus -> Citadel Teleport"] = {
240797,
},
["Stage 5 - Illidan's Arrival"] = {
240805,
},
["Stage 2 - Secure the Beach"] = {
240807,
},
["Stage 3 - Take Deliverance Point"] = {
240808,
},
["Stage 3 - Boss Start"] = {
240809,
},
["Stage 4 - Start"] = {
240810,
},
["Stage 4 - Maiev/Velen Arrive"] = {
240811,
},
["Stage 4 - Arganoth 1"] = {
240812,
},
["Stage 4 - Arganoth 2"] = {
240813,
},
["Stage 4 - Arganoth 50%"] = {
240814,
},
["Stage 4 - Arganoth Death"] = {
240815,
},
["Stage 4 - Arganoth Combat Start"] = {
240816,
},
["Stage 6 - Gate"] = {
240817,
},
["Exterminadores: Evocação"] = {
240818,
241820,
241825,
249047,
},
["Stage 7 - Arcane Bomb Intro"] = {
240820,
},
["Prevenção"] = {
240821,
},
["Stage 7 - Raven Arrival"] = {
240826,
},
["Martelo de Odyn"] = {
240828,
240861,
},
["Stage 8 - Mephistroth Start"] = {
240833,
},
["Stage 8 - Get Ready"] = {
240835,
},
["Stage 3 - Boss Dead"] = {
240838,
},
["Stage 3 - End"] = {
240841,
},
["Ping do Comerciante Troll"] = {
240844,
},
["See Troll Trader"] = {
240845,
},
["Área de Destruição da Sentinax"] = {
240852,
240865,
},
["Mestre Bu"] = {
240853,
},
["Wyrmtongue  RP"] = {
240859,
},
["Livro de Diabrete RP"] = {
240864,
240892,
240905,
},
["Concocção Imunda"] = {
240868,
240869,
},
["Transição de Porto de Ventobravo para Boralus"] = {
240872,
240873,
240876,
240881,
269767,
293939,
293941,
},
["Catalisador Volátil"] = {
240880,
240883,
},
["Estrondo de Luz"] = {
240893,
240925,
241000,
},
["Cosmético - Explosão Vil"] = {
240894,
},
["Mestre Bu Neve"] = {
240896,
},
["Exterminadores: Aplicações"] = {
240898,
},
["Velen Conversation 01"] = {
240899,
},
["Velen Conversation 02"] = {
240900,
},
["Velen Conversation 03"] = {
240901,
},
["Jakra'zet Conversation"] = {
240902,
},
["Exterminadores: Aumentar Aplicações"] = {
240904,
},
["Salva de Armagedom"] = {
240916,
},
["Montaria da Sujeira de Fantasma Lunar"] = {
240917,
},
["Montaria da Sujeira de Fantasma Umbral"] = {
240918,
},
["Crescimento Vil"] = {
240926,
240927,
},
["Trail of Ban-Lu Quest Accept"] = {
240929,
240930,
240931,
},
["Kill Phase - Xylem's Tower"] = {
240932,
},
["Sangrataque"] = {
240937,
240939,
},
["Cosmetic - Velen Phase Transition"] = {
240938,
},
["Master Bu Intro Kill Credit"] = {
240940,
},
["Revelar Espíritos"] = {
240941,
},
["Vídeo Final do Monge"] = {
240942,
},
["Dungeon Steps 3 Outro Convo"] = {
240949,
},
["Cobra Shot"] = {
240950,
},
["Remover Casca Endurecida"] = {
240957,
},
["Teste do Andrew"] = {
240959,
},
["Conversation Test"] = {
240960,
370266,
370671,
},
["Teleporte Após Passeio de Barco"] = {
240964,
},
["Vileza Espumante"] = {
240965,
},
["Telectroporte"] = {
240967,
},
["Shield Aura"] = {
240968,
},
["Kill Self and Ping Shield"] = {
240975,
},
["Leve Feito Pluma"] = {
240980,
241538,
},
["Rédeas Reforçadas"] = {
240985,
241540,
},
["Campeões Dignos"] = {
240986,
},
["Bem Preparado"] = {
240987,
},
["Altamente Fortalecido"] = {
240989,
},
["Dissolução de Entrada de Domatrax"] = {
241001,
},
["Liberar Sha"] = {
241003,
241061,
},
["Verificador de Limite"] = {
241012,
},
["Legion 7.3 Patch Quest Launch"] = {
241013,
246048,
},
["Rajada Sombria"] = {
241014,
243389,
253235,
253510,
319277,
319282,
},
["Evocar Tauren Crina Corrente"] = {
241016,
241017,
},
["Fortitude da Lâmina de Ébano"] = {
241018,
},
["Transformação de Naga"] = {
241022,
},
["Iniciar Evento"] = {
241025,
313103,
323514,
343000,
414211,
},
["Holy Precast Base"] = {
241026,
},
["Desolação da Lua"] = {
241027,
241028,
},
["Vibração do Passeio de Carrossel - Parar"] = {
241035,
},
["Coletar Tambor"] = {
241046,
},
["Ferocidade da Lâmina de Ébano"] = {
241047,
},
["Astúcia da Lâmina de Ébano"] = {
241050,
},
["Reagrupar Tropas"] = {
241055,
241056,
},
["Barragem Estelar"] = {
241058,
241060,
},
["Liberar Sha - Evocar Sha"] = {
241063,
},
["Golden Retriever"] = {
241072,
},
["Cria do Fosso"] = {
241081,
},
["Voo do Illidan"] = {
241089,
},
["Ferocidade dos Illidari"] = {
241090,
},
["Durabilidade dos Illidari"] = {
241091,
},
["Resplendor do Círculo Cenariano"] = {
241099,
},
["Ferocidade do Círculo Cenariano"] = {
241100,
},
["Fortitude do Círculo Cenariano"] = {
241101,
},
["Graça do Círculo Cenariano"] = {
241102,
},
["Avatar Transition VO"] = {
241103,
},
["Arpão de Empalamento"] = {
241108,
241116,
271893,
},
["Vínculo do Caminho Oculto"] = {
241110,
},
["Canalização Cosmética de Direção"] = {
241112,
},
["Acuidade do Caminho Oculto"] = {
241114,
},
["Ferocidade do Caminho Oculto"] = {
241115,
},
["Evocar Eco"] = {
241119,
},
["Intensidade de Tirisgarde"] = {
241121,
},
["Instabilidade de Tirisgarde"] = {
241124,
},
["Frigidez de Tirisgarde"] = {
241125,
},
["Portal para Alta Montanha"] = {
241129,
},
["Resistência do Templo Partido"] = {
241131,
},
["Névoas do Templo Partido"] = {
241134,
},
["Ferocidade do Templo Partido"] = {
241136,
},
["Portal para Val'sharah"] = {
241139,
429286,
433025,
},
["Portal para Trommheim"] = {
241140,
417836,
},
["Eco de Sujeira"] = {
241141,
},
["Luz do Punho de Prata"] = {
241145,
},
["Baluarte do Punho de Prata"] = {
241146,
},
["Ferocidade do Punho de Prata"] = {
241147,
},
["Vontade do Conclave"] = {
241148,
},
["Luz do Conclave"] = {
241149,
},
["Escuridão do Conclave"] = {
241150,
},
["Silêncio dos Destronados"] = {
241152,
},
["Bravata dos Destronados"] = {
241153,
},
["Sombras dos Destronados"] = {
241154,
},
["Destruição Umbral"] = {
241168,
424065,
},
["Bomba Lunar"] = {
241171,
},
["Salto Astral"] = {
241174,
},
["Garra do Rei do Fosso"] = {
241185,
241194,
},
["Ocultar Escolhida da Luz"] = {
241188,
},
["Área Vil"] = {
241190,
},
["Poder da Harmonia Telúrica"] = {
241202,
},
["Força da Harmonia Telúrica"] = {
241203,
},
["Eco da Harmonia Telúrica"] = {
241205,
},
["Transformação de Daumyr"] = {
241209,
},
["Pre-Finale Intro Conversation"] = {
241210,
},
["Evocação da Horda"] = {
241211,
284196,
},
["Orbe Estático"] = {
241215,
265482,
303375,
},
["Play Scene: Exodar Arrives"] = {
241217,
},
["Impacto Vil Potencializado"] = {
241242,
241244,
241250,
241255,
241256,
},
["Chamando Casa"] = {
241236,
},
["Missão do Cão - Bandeira da Guarnição"] = {
241239,
},
["Mgarglgargl"] = {
241240,
},
["Enxames da Colheita Negra"] = {
241252,
},
["Chamas da Colheita Negra"] = {
241253,
},
["Degradação da Colheita Negra"] = {
241257,
},
["Bônus de Alistamento"] = {
241260,
},
["Rajada Eletrocutante"] = {
241263,
241285,
},
["Armas dos Valarjares"] = {
241264,
},
["Rally Visual"] = {
241266,
},
["Proteção dos Valarjares"] = {
241270,
},
["Campeão: O Grande Akazamzarak"] = {
241277,
},
["Silenciar Akazamzarak"] = {
241282,
241493,
},
["Ouvir Akazamzarak"] = {
241283,
},
["Desafio de Naxxramas"] = {
241296,
},
["Contingência"] = {
241302,
241303,
247966,
},
["Jogar Raio"] = {
241306,
},
["Marca do Primeiro"] = {
241318,
},
["Definir Daumyr à Fase"] = {
241319,
},
["Feitiço de Teste do Luis"] = {
241322,
},
["Cutilada Falsa"] = {
241323,
},
["Cosmético de Tempestade de Raios Minúscula"] = {
241327,
},
["Exterminators: Searchlight Visual"] = {
241328,
},
["Evocando Tempestade"] = {
241329,
377414,
377426,
},
["Exterminators: Area Trigger Aura"] = {
241333,
},
["A Dicotomia da Noite"] = {
242600,
},
["Cancelar Aura de Rastreamento"] = {
241335,
},
["Fingir de Morto Permanente (Queimado, Vil)"] = {
241337,
},
["Exterminadores: Alerta"] = {
241338,
},
["Spawn"] = {
241342,
245625,
246183,
246951,
246959,
246960,
255685,
259020,
272000,
272048,
272943,
273011,
274184,
276853,
281864,
281865,
319739,
336565,
336589,
343544,
343545,
345664,
350613,
350662,
350663,
350664,
350666,
350668,
350669,
350670,
351347,
351610,
351616,
369511,
462125,
1232899,
},
["Cuspe de Bile"] = {
320651,
326746,
},
["Rastreador de Missão"] = {
241349,
},
["Limpar Rastreador de Missão"] = {
241350,
},
["Gerar Cosméticos"] = {
241351,
241353,
346697,
},
["Cover Spell - Kill Credit"] = {
241352,
},
["Teleportar Asrea"] = {
241356,
},
["Encounter End Bug"] = {
241357,
},
["Grand Fin-ale Achievement Aura"] = {
241361,
},
["Evocar Demônios"] = {
241364,
},
["Hammer Placed VO"] = {
241365,
241366,
},
["Golpe Angustiante"] = {
241385,
360284,
362711,
366629,
366631,
},
["Tears Placed VO"] = {
241368,
241370,
},
["Tidestone Placed VO"] = {
241372,
241373,
},
["All Pillars Placed VO"] = {
241376,
241378,
},
["Return To Aegwynn VO"] = {
241380,
},
["Naga Wing Intro VO"] = {
241386,
},
["Night Elf Wing VO"] = {
241388,
},
["Da Vida à Morte"] = {
241389,
241391,
1258906,
},
["Stalactite swirly visual"] = {
241395,
},
["Visual do Portal da Sentinax"] = {
241397,
},
["Laser da Sentinax"] = {
241399,
241400,
241403,
241404,
241405,
241406,
241407,
},
["Teleport to"] = {
241402,
241410,
},
["Cabeça Falante de Odyn - Luta Final 04"] = {
241408,
},
["Raiva do Ancião"] = {
241415,
241416,
},
["Dissolução de Entrada do Portal da Sentinax"] = {
241418,
},
["Dissolução de Entrada do Portal da Sentinax: Chefe"] = {
241419,
},
["Murlofundo"] = {
241420,
},
["Lança Ardente"] = {
241422,
},
["Pedramar de Golganneth"] = {
241423,
},
["Matar Todos os Murlocs Ativos"] = {
241425,
},
["Dissolução de Entrada do Disruptor Etéreo"] = {
241426,
},
["Bênção da Mãe Terra"] = {
241427,
241428,
},
["Estágio Dois: As Hordas Ardentes"] = {
241435,
},
["Golpe da Onda Sônica"] = {
241436,
},
["Estágio Um: A Marcha dos Guardas Vis"] = {
241437,
},
["Velen Escort 1"] = {
241443,
},
["Fingir de Morto Permanente (Congelado)"] = {
241444,
},
["Dádiva de Eyir"] = {
241450,
241451,
},
["Para Argus!"] = {
243785,
},
["Unstable Nether Portal Activated"] = {
241467,
},
["Pedregulho de Fogovil"] = {
241473,
241477,
},
["Rachadura Profunda"] = {
241474,
},
["Elemental de Vapor"] = {
241478,
},
["7.2 Broken Shore - Buildings - Activation Buff - Nether Disruptor - Seal Your Fate - Day 2 - Trackin"] = {
241482,
},
["Voltar ao Áquerus"] = {
241483,
},
["Override Energy Bar Color"] = {
241486,
245029,
245753,
},
["Iniciar Provação do Estilo"] = {
241487,
},
["Brimstone Infernal Spawn Aura"] = {
241488,
},
["7.2 Broken Shore - Buildings - Activation Buff - Nether Disruptor - Seal Your Fate - Day 3 - Trackin"] = {
241489,
},
["7.2 Broken Shore - Buildings - Activation Buff - Nether Disruptor - Seal Your Fate - Day 1 - Trackin"] = {
241490,
},
["Brecha Tempestavil"] = {
241499,
241500,
},
["Fragmento Aderente"] = {
241510,
},
["Circulando, Circulando!"] = {
241519,
},
["Frenzy Check"] = {
241520,
},
["Crystal Spike Check"] = {
241522,
},
["Objective Complete: Lady Katherine's Court"] = {
241525,
},
["Teleporte para Tol Dagor"] = {
241526,
},
["Você Não Pode Tirar o Céu de Mim"] = {
241539,
241541,
},
["Totem de Norgabbon"] = {
241542,
241553,
},
["Flecha do Caos"] = {
306756,
306861,
},
["Flight Path: Exodar -> Darkfall Ridge"] = {
241548,
},
["Flight Path: Darkfall Ridge -> Exodar"] = {
241550,
},
["Chocar Ovo Mítico Azul"] = {
241558,
},
["Chocar Ovos Míticos Verdes"] = {
241559,
},
["Chocar Girino Murloc Mítico Azul"] = {
241562,
},
["Chocar Girino Murloc Mítico Verde"] = {
241563,
},
["Absorver Conhecimento Ancestral"] = {
241575,
245143,
245144,
245145,
245146,
},
["Player Detected"] = {
241571,
247177,
247178,
},
["Detecção do Holofote"] = {
241572,
},
["Summon Wave 1"] = {
241578,
},
["Reiniciar Embate"] = {
241579,
},
["Start Wave 2"] = {
241580,
},
["Summon Krokul 1"] = {
241581,
},
["Start Wave 3"] = {
241582,
},
["Start Wave 4"] = {
241583,
},
["Summon Void Broken 1"] = {
241584,
},
["Summon Wave 4"] = {
241585,
},
["Embate Concluído"] = {
241586,
},
["Pés de Chumbo"] = {
241595,
306583,
},
["Verificação Não Interativa"] = {
241596,
},
["Vigia Doentia"] = {
241600,
},
["Ping Cultist"] = {
241601,
241602,
},
["Cosmetic - Velen's Staff"] = {
241605,
},
["Presença Calcinante"] = {
247401,
251801,
},
["Summon Velen's Staff"] = {
241612,
},
["Summon Wave 2"] = {
241614,
},
["Summon Krokul 2"] = {
241615,
},
["Summon Krokul 3"] = {
241616,
},
["Summon Void Broken 2"] = {
241617,
},
["Summon Wave 3"] = {
241618,
},
["Velen Channel 1"] = {
241621,
},
["Velen Channel 2"] = {
241628,
},
["Velen Channel 3"] = {
241630,
},
["Velen Channel 4"] = {
241631,
},
["Águas Densas"] = {
241637,
},
["Estouro Capacitante"] = {
241639,
241642,
242699,
},
["Evocar Feixe"] = {
241647,
248612,
},
["Gerar Portal Anímico"] = {
241648,
},
["Vórtice do Sonho"] = {
241649,
},
["Azsuna Scenario Commander Defeated Credit"] = {
241650,
},
["Val'sharah Scenario Commander Defeated Credit"] = {
241651,
},
["Highmountain Scenario Commander Defeated Credit"] = {
241652,
},
["Stormheim Scenario Commander Defeated Credit"] = {
241653,
},
["Glifo do Súcubo das Sombras"] = {
241658,
},
["Portal para o Sacrário de Alturus"] = {
241659,
},
["Portal para Karazhan"] = {
241660,
},
["Prole de Sênegos"] = {
241670,
241684,
},
["Alturus Credit"] = {
241692,
},
["Proteção da Corte"] = {
241695,
},
["Início do Evento"] = {
241696,
},
["Fluxo Arcano"] = {
241711,
},
["Fixação da Fragmentação Espontânea"] = {
241713,
241727,
},
["Tri-Disc of Frost - Cosmetic"] = {
241715,
},
["PTR Flying Cheat"] = {
241726,
},
["Lasan & Mayla Stage 5 Escort Conversation pt 2"] = {
241730,
},
["Heroic Trigger Mistress Speaking to Naga"] = {
241736,
},
["Harjatan Introduction Conversation"] = {
241744,
},
["Trigger Mistress Speaking on Harjatan Death"] = {
241745,
},
["Esconderijo de Dresanoth"] = {
241747,
241777,
},
["Reset Quest"] = {
241751,
},
["Coruja Asaluna"] = {
241754,
},
["Holy Fade In (Spawn)"] = {
241756,
},
["Exterminator Brute Spawn"] = {
241757,
},
["Rota de Voo da Costa Partida"] = {
241761,
},
["Orbe de Jade"] = {
241762,
241770,
},
["Uivo Sobrenatural"] = {
241772,
},
["Lança das Valkiras"] = {
241779,
241783,
241800,
241802,
},
["Exterminadores"] = {
241781,
241821,
241826,
},
["Evocar Alleria"] = {
241786,
251382,
251384,
258930,
258931,
439073,
468564,
1233163,
1233164,
},
["Post Gauntlet RP"] = {
241789,
},
["Corrida Tenza"] = {
241792,
241793,
},
["Ping Clones"] = {
241805,
312135,
},
["[DNT] Nazmir Trail Beacon Visual"] = {
241806,
},
["Evocar Fissura do Caos"] = {
241812,
},
["Espírito do Falcolobo"] = {
241813,
},
["Wolfhawk Finale Visual"] = {
241814,
241816,
},
["Aparência de Dresanoth"] = {
241815,
},
["Dissolução de Entrada de Mephistroph"] = {
241817,
},
["Step 3 Conversation"] = {
241818,
},
["Step 5 Conversation"] = {
241819,
},
["Cena do Console Ativa"] = {
241823,
},
["Orientação de Talanji"] = {
241824,
241827,
242590,
},
["Escoltando Talanji"] = {
241830,
241832,
257091,
},
["Vestes Pré-concurso"] = {
241834,
},
["Luz Estelar de Celumbra"] = {
241835,
},
["Sombra de Celumbra"] = {
241836,
},
["Geração de Aspirante a Valkira"] = {
241839,
},
["No Palco"] = {
241844,
243100,
243530,
},
["Valkira"] = {
241847,
},
["Teleportar Para Palco da Esquerda"] = {
241848,
},
["Saída da Aspirante a Valkira"] = {
241850,
},
["Teleportar Para Palco da Direita"] = {
241865,
},
["Votando"] = {
241866,
},
["Esmagamento Ósseo"] = {
241867,
},
["Votar: Participante A"] = {
241868,
},
["Votar: Participante B"] = {
241870,
},
["Casco de Ferro"] = {
241882,
241883,
258801,
},
["Caos Sussurrante"] = {
241884,
},
["Votar!"] = {
241886,
},
["Chifre Caótico"] = {
241890,
},
["Equino do Caos"] = {
241891,
},
["Xamã Crina Corrente"] = {
241895,
},
["Demonstração de Força"] = {
241898,
241899,
241906,
241908,
339818,
339825,
},
["Shadowsoul Warning Visual"] = {
241905,
},
["Olho do Kirin Tor"] = {
241910,
},
["Círculo de Seleção: Esquerda"] = {
241912,
},
["Círculo de Seleção: Direita"] = {
241913,
},
["Dummy - Hanging Broken"] = {
241916,
},
["Nexus -> Eonar"] = {
241922,
},
["Eonar -> Nexus"] = {
241923,
},
["Owen Test Aura"] = {
241926,
},
["Guardiã"] = {
241927,
241929,
241930,
},
["Pulo do Alto para a Costa Partida"] = {
241928,
241931,
},
["Batalha por Azsuna Concluída"] = {
241938,
},
["Injetar Ovos"] = {
241939,
241940,
},
["Estouro de Crias"] = {
241941,
241944,
},
["Pulsação Acelerada"] = {
241942,
},
["Engineer -> Shivan"] = {
241948,
},
["Shivan -> Engineer"] = {
241949,
},
["Gigante Despertado!"] = {
241957,
},
["Arcane Visual"] = {
241967,
275470,
275472,
275475,
},
["Anti-Grav"] = {
241971,
},
["Canhão Vil"] = {
241974,
241975,
241977,
},
["Challenger - Clean Up"] = {
241976,
},
["Motores a Toda"] = {
241978,
},
["Disco de Montaria"] = {
241993,
},
["7.2 Broken Shore - Buildings - Activation Buff - Mage Tower - Knowledgeable - On Loot Effect"] = {
241995,
},
["7.2 Broken Shore - Buildings - Activation Buff - Mage Tower - Knowledgeable - On Loot Create Item"] = {
241996,
},
["Teleport Players to TK Arcatraz"] = {
241998,
},
["Teleport Players to Argus Vindicaar"] = {
241999,
},
["Item - Death Knight T20 Blood 2P Bonus"] = {
242001,
},
["Estouro de Chi Imortal"] = {
242007,
242011,
},
["Item - Death Knight T20 Blood 4P Bonus"] = {
242009,
},
["Guardião do Túmulo"] = {
242010,
},
["Kill Phase - Outcast"] = {
242020,
243155,
},
["Transforma-se em um Ovo com Cólica"] = {
242027,
},
["Transforma-se em um Ovo Gotejante"] = {
242030,
},
["Transforma-se em um Ovo Doentio"] = {
242031,
},
["Cuspe Cáustico"] = {
362853,
},
["Colicky Egg Aura"] = {
242039,
},
["Drippy Egg Aura"] = {
242040,
},
["Sickly Egg Aura"] = {
242041,
},
["Credit - Jarl Velbrand"] = {
242045,
},
["Player Taxi"] = {
242053,
},
["Runa Energizada"] = {
242057,
},
["Item - Death Knight T20 Frost 2P Bonus"] = {
242058,
},
["Demon Bloodhound Master Search"] = {
242059,
},
["Fel Blood - Steam Effect"] = {
242060,
},
["Item - Death Knight T20 Frost 4P Bonus"] = {
242063,
},
["Item - Death Knight T20 Unholy 2P Bonus"] = {
242064,
},
["Cosmetic - Shadow Portal"] = {
242067,
},
["Olhar do Caos"] = {
242077,
},
["Forma de Coruja Espiritual"] = {
242070,
242072,
242105,
242110,
},
["Fel Bat Flight - Intro"] = {
242079,
},
["Fel Bat Flight - Outro"] = {
242080,
},
["Oro's Overlook 7.2: Event Start"] = {
242082,
},
["NPC Taxi Effect"] = {
242083,
},
["Participante à Esquerda"] = {
242086,
},
["Participante à Direita"] = {
242087,
},
["Laser State"] = {
242089,
},
["Teleportar Centro do Palco"] = {
242091,
},
["Limpeza de Segurança da Égide"] = {
242097,
},
["Scenario End"] = {
242101,
},
["Estouro da Chama da Ruína"] = {
242102,
},
["Luis - Test 01"] = {
242104,
},
["Luis' Test Spell - Eyes"] = {
242106,
},
["Polymorph Proc - Val'sharah"] = {
242115,
},
["Cartela de Título"] = {
242127,
},
["Pegar Pedra do Vindicante"] = {
242143,
},
["Legion Ship Visual"] = {
242144,
242333,
},
["Primeiro Lugar"] = {
242146,
},
["Segundo lugar"] = {
242147,
},
["Terceiro lugar"] = {
242148,
},
["Prêmio de Consolação"] = {
242149,
},
["Estouro Cáustico"] = {
1318849,
},
["Guiar Veículo Daglop"] = {
242163,
},
["Spawn Ambush"] = {
242169,
},
["Missões Mundiais da Costa Partida"] = {
242180,
},
["Cenarius Fel Centrum Conversation"] = {
242198,
},
["Cenarius Taunt Legion Conversation"] = {
242200,
},
["Pele Infernal"] = {
242209,
},
["Item - Death Knight T20 Unholy 4P Bonus"] = {
242225,
},
["Item - Demon Hunter T20 Havoc 2P Bonus"] = {
242226,
},
["Item - Demon Hunter T20 Havoc 4P Bonus"] = {
242227,
},
["Item - Demon Hunter T20 Vengeance 2P Bonus"] = {
242228,
},
["Item - Demon Hunter T20 Vengeance 4P Bonus"] = {
242229,
},
["Item - Druid T20 Balance 2P Bonus"] = {
242231,
},
["Aceleração Astral"] = {
1299499,
1299500,
},
["Item - Druid T20 Balance 4P Bonus"] = {
242233,
},
["Item - Druid T20 Feral 2P Bonus"] = {
242234,
},
["Item - Druid T20 Feral 4P Bonus"] = {
242235,
},
["Item - Druid T20 Guardian 2P Bonus"] = {
242236,
},
["Item - Druid T20 Guardian 4P Bonus"] = {
242237,
},
["Item - Druid T20 Restoration 2P Bonus"] = {
242238,
},
["Item - Hunter T20 Beast Mastery 2P Bonus"] = {
242239,
},
["Item - Hunter T20 Beast Mastery 4P Bonus"] = {
242240,
},
["Item - Hunter T20 Marksmanship 4P Bonus"] = {
242241,
242242,
},
["Precisão Crítica"] = {
242243,
},
["Item - Hunter T20 Survival 2P Bonus"] = {
242244,
},
["Item - Hunter T20 Survival 4P Bonus"] = {
242245,
},
["Item - Mage T20 Arcane 2P Bonus"] = {
242246,
242248,
},
["Item - Mage T20 Fire 2P Bonus"] = {
242249,
},
["Item - Mage T20 Fire 4P Bonus"] = {
242250,
},
["Item - Mage T20 Frost 2P Bonus"] = {
242252,
},
["Item - Mage T20 Frost 4P Bonus"] = {
242254,
},
["Item - Monk T20 Brewmaster 2P Bonus"] = {
242255,
},
["Item - Monk T20 Brewmaster 4P Bonus"] = {
242256,
},
["Item - Monk T20 Mistweaver 2P Bonus"] = {
242257,
},
["Item - Monk T20 Mistweaver 4P Bonus"] = {
242258,
},
["Item - Monk T20 Windwalker 2P Bonus"] = {
242259,
},
["Item - Monk T20 Windwalker 4P Bonus"] = {
242260,
},
["Item - Paladin T20 Holy 2P Bonus"] = {
242261,
},
["Item - Paladin T20 Holy 4P Bonus"] = {
242262,
},
["Item - Paladin T20 Protection 2P Bonus"] = {
242263,
},
["Item - Paladin T20 Protection 4P Bonus"] = {
242264,
},
["Item - Paladin T20 Retribution 2P Bonus"] = {
242266,
},
["Item - Paladin T20 Retribution 4P Bonus"] = {
242267,
},
["Item - Priest T20 Discipline 2P Bonus"] = {
242268,
},
["Item - Priest T20 Discipline 4P Bonus"] = {
242269,
},
["Item - Priest T20 Holy 2P Bonus"] = {
242270,
},
["Item - Priest T20 Holy 4P Bonus"] = {
242271,
},
["Item - Priest T20 Shadow 2P Bonus"] = {
242272,
},
["Item - Priest T20 Shadow 4P Bonus"] = {
242273,
},
["Item - Rogue T20 Assassination 4P Bonus"] = {
242274,
},
["Item - Rogue T20 Assassination 2P Bonus"] = {
242275,
},
["Item - Rogue T20 Outlaw 2P Bonus"] = {
242276,
},
["Item - Rogue T20 Outlaw 4P Bonus"] = {
242278,
},
["Item - Rogue T20 Subtlety 2P Bonus"] = {
242279,
},
["Item - Rogue T20 Subtlety 4P Bonus"] = {
242280,
},
["Item - Shaman T20 Elemental 2P Bonus"] = {
242281,
},
["Item - Shaman T20 Elemental 4P Bonus"] = {
242282,
},
["Item - Shaman T20 Enhancement 2P Bonus"] = {
242283,
},
["Item - Shaman T20 Enhancement 4P Bonus"] = {
242285,
},
["Item - Shaman T20 Restoration 2P Bonus"] = {
242287,
},
["Item - Shaman T20 Restoration 4P Bonus"] = {
242288,
},
["Item - Warlock T20 Affliction 2P Bonus"] = {
242290,
},
["Item - Warlock T20 Affliction 4P Bonus"] = {
242291,
},
["Item - Warlock T20 Demonology 2P Bonus"] = {
242293,
},
["Item - Warlock T20 Demonology 4P Bonus"] = {
242294,
},
["Item - Warlock T20 Destruction 2P Bonus"] = {
242295,
},
["Item - Warlock T20 Destruction 4P Bonus"] = {
242296,
},
["Item - Warrior T20 Arms 4P Bonus"] = {
242297,
},
["Item - Warrior T20 Arms 2P Bonus"] = {
242298,
},
["Item - Warrior T20 Fury 2P Bonus"] = {
242299,
},
["Sede Enfurecedora"] = {
242300,
},
["Item - Warrior T20 Fury 4P Bonus"] = {
242301,
},
["Item - Warrior T20 Protection 2P Bonus"] = {
242302,
},
["Proteção Raivosa"] = {
242303,
},
["Activate Fake Exodar Device"] = {
242310,
},
["Item - Druid T20 Restoration 4P Bonus"] = {
242313,
},
["Creature - Acceleration"] = {
242331,
242332,
},
["Backup Kill Credit"] = {
242341,
377977,
},
["Divisão Fulgurante"] = {
242358,
},
["[DNT] General Trigger 1"] = {
242361,
},
["[DNT] General Trigger 10"] = {
242362,
},
["[DNT] General Trigger 15"] = {
242363,
},
["[DNT] General Trigger 25"] = {
242364,
},
["Earthmother Totems Visual"] = {
242369,
},
["Tornado Cosmético"] = {
242371,
},
["Torando Flight - Intro"] = {
242372,
},
["Item - Warrior T20 Protection 4P Bonus"] = {
242373,
},
["Thunderaan Talking Head - Intro"] = {
242374,
},
["Kil'jaeden Take Off Sound"] = {
242377,
},
["Highmountain Scene Visual"] = {
242380,
},
["Cosmetic - Void Shader"] = {
242383,
281446,
},
["Faseamento Sombrio"] = {
242392,
},
["Barreira de Chamas"] = {
426990,
467655,
467657,
},
["Exaustão do Caos"] = {
242397,
},
["Marcador de Missão de Briga"] = {
242399,
},
["Expel Shadows Ended Convo"] = {
242456,
},
["Expel Shadows Started Convo 01"] = {
242457,
},
["Estouro de Carniça"] = {
242540,
},
["Ressudar Sombra"] = {
242475,
},
["Óleo de Pétala Vil"] = {
242477,
},
["Cabeça Falante de Superchispa"] = {
242483,
242484,
},
["Ataque Envenenante"] = {
257436,
},
["Confirmação"] = {
242522,
310190,
311572,
313504,
313505,
372077,
372094,
},
["Passada Acelerada"] = {
242523,
242527,
},
["O Horror que Vem de Baixo"] = {
251526,
270625,
275621,
279897,
279901,
1233592,
1234397,
},
["Resgatar Filhotes"] = {
242529,
},
["[DNT] General Trigger 30"] = {
242531,
},
["[DNT] General Trigger 35"] = {
242532,
},
["[DNT] General Trigger 40"] = {
242537,
},
["Horde Flag Glow Visual"] = {
242539,
},
["Fel-touched Herb Cosmetic"] = {
242546,
},
["Preço do Caos"] = {
242547,
},
["Trovoada Íntegra"] = {
242548,
},
["Concentração Vil"] = {
1215355,
1215360,
1215387,
1215388,
},
["Prisão de Sangue"] = {
242552,
},
["Posicionar Alvos Terrestres"] = {
242559,
242787,
},
["Alliance Flag Glow Visual"] = {
242562,
},
["[DNT] General Trigger 50"] = {
242567,
},
["Kill Credit - Examine Crystal"] = {
242579,
},
["Demônio Fujão"] = {
252309,
},
["Cabeças Falantes de Arkhaan"] = {
242596,
},
["Fragmento de Vigor"] = {
242613,
242614,
243627,
243628,
243629,
243630,
244584,
244585,
244586,
244587,
},
["Baluarte da Graça"] = {
242618,
},
["Sickly Fixate Hidden Aura"] = {
242631,
},
["Stolen Warriors Visible"] = {
242634,
},
["Angústia Dominante"] = {
242641,
},
["Tamborilar"] = {
242652,
},
["Saída"] = {
242656,
370684,
370685,
351305,
351406,
351477,
351844,
363652,
363653,
392327,
423793,
424700,
428108,
459439,
460683,
461052,
469212,
1221147,
1221205,
1221206,
1252447,
},
["Last Call Aura"] = {
242657,
242658,
},
["Teleporte para Centro da Arena"] = {
242659,
},
["Almas Desvanecentes"] = {
242661,
},
["Sujismundo"] = {
242664,
242665,
242671,
242672,
242678,
},
["Ringue dos Valorosos"] = {
242667,
},
["Cosmetic - Memory Crystal State"] = {
242681,
},
["Summon Talanji's Ride (DNT)"] = {
242682,
},
["Reverse Cast Ride Seat 1 (Talanji)"] = {
242683,
},
["Dissipar Manifestação"] = {
255460,
},
["Efusão do Caos"] = {
242691,
242692,
},
["[DNT] General Trigger 55"] = {
242706,
},
["Sussurro da Sombra"] = {
242707,
},
["Olhar Sinistro"] = {
242708,
242709,
242713,
},
["Evocação de Arkhaan"] = {
242716,
},
["Alleria Summon"] = {
242718,
},
["Cover Spell - Arkhaan's Plan"] = {
242719,
},
["Reforço Rápido"] = {
242722,
},
["Tropas de Choque"] = {
242725,
242731,
242732,
242736,
242737,
242738,
},
["Rei Anduin"] = {
242726,
},
["Talho de Garra"] = {
242735,
263144,
271873,
386107,
},
["Destino: Superfície de Argus"] = {
242746,
244805,
},
["Remover Ombreiras"] = {
242748,
},
["Remover Elmo"] = {
242749,
353385,
},
["Remover Escudo"] = {
242750,
},
["Guarda Vil Brutamontes"] = {
242751,
242752,
242753,
},
["Escudo do Vingador Maior"] = {
242754,
},
["Spawn Cosmetic"] = {
242755,
253695,
253756,
275412,
420106,
},
["PvP Rune Random Visual"] = {
242756,
},
["Protetores da Harmonia Telúrica"] = {
242761,
242762,
242763,
},
["Assassinos do Corvoforte"] = {
242764,
242765,
242766,
},
["Raízes Torpes"] = {
242779,
},
["Wave 1 Event"] = {
242773,
},
["Wave 2 Event"] = {
242774,
},
["Wave 3 Event"] = {
242775,
},
["Sacerdote Encapuzado"] = {
242776,
242777,
242778,
},
["Cruzados do Punho de Prata"] = {
242781,
242782,
242783,
},
["Destino: Eredath"] = {
242784,
244809,
},
["Mestres da Serenidade"] = {
242789,
242790,
242791,
},
["Guardiões do Kirin Tor"] = {
242793,
242794,
242795,
},
["Caçadores Filhos da Noite"] = {
242802,
242803,
242804,
},
["Ilusão: Tirania Demoníaca"] = {
242835,
},
["Guardiões do Bosque Onírico"] = {
242807,
242809,
242810,
},
["Destino: Centro do Mundo"] = {
242808,
244810,
},
["Quest Accept Conversation"] = {
242814,
},
["Mil Açoites"] = {
242815,
242816,
},
["Friarrasas dos Cavaleiros de Ébano"] = {
242817,
242819,
242820,
},
["Escort Conversation 1"] = {
242818,
},
["Escort Conversation 2"] = {
242821,
},
["Escort Conversation 3"] = {
242822,
},
["Surra Atroz"] = {
242828,
},
["Ping Alleria"] = {
242829,
},
["Caminhada do Corvo"] = {
242843,
242844,
},
["Potencializado Pelo Caos"] = {
242846,
424259,
},
["Batalha por Alta Montanha Concluída"] = {
242849,
},
["Batalha por Val'sharah Concluída"] = {
242850,
},
["Enlouquecido pelo Caos"] = {
242853,
},
["Credit - Torvald Killed"] = {
242865,
},
["Curar"] = {
242870,
},
["Criteria Complete Conversation"] = {
242871,
243541,
246939,
},
["Sentinax Cooldown"] = {
242872,
},
["Expulsão Sangrenta"] = {
242877,
},
["AI Test - Ability Test"] = {
242888,
},
["Kil'jaden Intro Conversation"] = {
242902,
},
["Fúria Propagadora"] = {
242903,
},
["Infernal Cosmetics"] = {
242907,
},
["Baquetas"] = {
242908,
},
["Feixe Calcinante"] = {
242918,
},
["Perigos: Tempestade Visual"] = {
242919,
},
["Leque de Facas Virulentas"] = {
242926,
},
["Microfone"] = {
242932,
},
["Disfarçado"] = {
242933,
251833,
251835,
254045,
256026,
256028,
276773,
293965,
294042,
294047,
308079,
},
["Atualizar Mudança de Fase (Própria) e Aura de Área (Própria)"] = {
242941,
},
["Fuzuê de Murlocs"] = {
242945,
242946,
},
["Barra de Poder de Kanrethad"] = {
242947,
},
["Aura Energizante de Kanrethad"] = {
242948,
242949,
},
["Holy Beam Visual"] = {
242959,
},
["PvP Brawl Quest"] = {
242961,
},
["Fundido ao Caos"] = {
242962,
242963,
},
["7.2 Raid World Boss Bonus Roll"] = {
242965,
242966,
242967,
242968,
},
["7.2 Raid World Boss - Bonus Roll Prompt"] = {
242969,
242970,
242971,
242972,
},
["Tempestade de Raios Vis"] = {
242974,
242979,
},
["Disco Removido"] = {
242976,
242977,
},
["Amaldiçoado pelo Sangue"] = {
242988,
},
["Dark Solitude Safety Clear"] = {
242991,
},
["Reforços"] = {
242992,
242993,
},
["Nevoeiro Pútrido"] = {
243004,
},
["Devorar Inteiro"] = {
243005,
},
["Terminando Construção"] = {
243007,
243008,
243009,
},
["Conversation DNT"] = {
243013,
},
["Prevention Aura DNT"] = {
243014,
243015,
243343,
},
["Abraço de Alleria"] = {
243019,
243020,
245314,
253055,
253056,
253057,
},
["Locus Walker Convo 1"] = {
243026,
},
["[DNT] Spawn Holograms"] = {
243030,
},
["Locus Walker Convo 2"] = {
243031,
},
["Locus Walker Convo 3"] = {
243032,
},
["Locus Walker Convo 4"] = {
243033,
},
["Fel Titan Intro VO"] = {
243036,
},
["Criteria Complete"] = {
243037,
},
["Set Can't Talk to 1"] = {
243040,
},
["Set Can't Talk to 0"] = {
243041,
},
["Captain Yathae Becomes Active Conversation"] = {
243044,
},
["Setas Calcinantes"] = {
243046,
423885,
1280879,
},
["Lunaspyre Becomes Active Conversation"] = {
243047,
},
["Ultimate Time Conversation"] = {
243048,
},
["Kasparian Kill Conversation A"] = {
243051,
},
["Kasparian Kill Conversation B"] = {
243052,
},
["Kasparian Kill Conversation C"] = {
243053,
},
["Teleporte para Caverna Ululante"] = {
243054,
},
["MoonStrike Kill Conversation A"] = {
243056,
},
["MoonStrike Kill Conversation B"] = {
243057,
},
["MoonStrike Kill Conversation C"] = {
243058,
},
["Lunaspyre Kill Conversation A"] = {
243059,
},
["Lunaspyre Kill Conversation B"] = {
243060,
},
["Lunaspyre Kill Conversation C"] = {
243061,
},
["Summon Unstable Portal Boss DNT"] = {
243064,
243065,
243076,
243077,
243078,
243080,
243081,
243082,
243083,
243084,
243085,
},
["Evento de Onda Concluído"] = {
243066,
243067,
243068,
},
["Ligação Instável"] = {
243069,
},
["Victory Conversation"] = {
243071,
246087,
246088,
},
["Death Conversation"] = {
243072,
329617,
},
["Nether Dissolve Out DNT"] = {
243075,
},
["4 Second Can't Talk"] = {
243079,
},
["Rastreador de Cemitério"] = {
243087,
},
["Detection Aura"] = {
243088,
249044,
},
["Shadow of Mephistroth Dissolve Out"] = {
243090,
},
["Líder de Pelotão"] = {
243097,
243103,
243105,
},
["AI Test - Skill Marker Aura"] = {
243098,
},
["Acionar Pelotão 1"] = {
243099,
},
["Teleporte Fora do Palco"] = {
243101,
243528,
248241,
248242,
},
["Acionar Pelotão 2"] = {
243102,
},
["Acionar Pelotão 3"] = {
243104,
},
["Squad Leader - SPAWNS ARE NOT DONE YET, USE AT OWN RISK"] = {
243106,
},
["Explosão de flores"] = {
243109,
},
["Rotten Emission Death Aura"] = {
243115,
},
["Haste Test"] = {
243119,
},
["Tomb of Sargeras - Thal'kiel - 01"] = {
243125,
243130,
},
["Portal Trigger 02 (Red)"] = {
243137,
},
["Pé de Valsa"] = {
243138,
246050,
},
["Tomb of Sargeras - Thal'kiel - 02"] = {
243141,
243142,
},
["Tomb of Sargeras - Thal'kiel - 03"] = {
243143,
243144,
},
["Tomb of Sargeras - Thal'kiel - 04"] = {
243145,
243146,
},
["Tomb of Sargeras - Thal'kiel - 05"] = {
243147,
243148,
243151,
},
["Pillar Cosmetic"] = {
243149,
},
["Tomb of Sargeras - Thal'kiel - 06"] = {
243150,
},
["Conversation - Wave Start"] = {
243162,
},
["Tomb of Sargeras - Thal'kiel - 07"] = {
243169,
243170,
},
["Portal do Telmo"] = {
243172,
},
["Velho K'zlotec"] = {
243181,
243186,
},
["Hozen Vaulting DNT"] = {
243185,
},
["Graça do Dançarino da Lâmina"] = {
243188,
},
["Conhecimento Perdido Descoberto"] = {
243189,
},
["[DNT] Aluneth - Whispers About Aegwynn"] = {
243191,
243204,
243206,
243250,
243253,
243263,
243268,
},
["Agressivo"] = {
243192,
243193,
},
["Intro Conversation DNT"] = {
243194,
},
["Outro Conversation DNT"] = {
243195,
},
["Violão"] = {
243196,
},
["Odyn"] = {
243199,
},
["Proteção da Queda da Legião"] = {
243202,
},
["Shadow Dome State"] = {
243207,
},
["Vassourão Furtado"] = {
243222,
},
["Canhão da Ira"] = {
243211,
243235,
243437,
},
["Summon Blood Troll"] = {
243213,
},
["Escalonar K'zlotec"] = {
243216,
},
["World - Send General Trigger 1 To Self - 5s"] = {
243218,
},
["Promoção em Campo - Jogador Abateu Inimigo"] = {
243225,
},
["Promoção em Campo"] = {
243226,
439403,
},
["Soldado"] = {
243229,
},
["Oficial"] = {
243230,
},
["Kill Credit - Activate Drop Pod"] = {
243239,
},
["Saga Romance Apimentado"] = {
243244,
},
["Tapa-olho Estiloso"] = {
243247,
},
["Stylish Eyepatch Tracker"] = {
243249,
},
["Levemente Serelepe"] = {
243256,
},
["Consideravelmente Atiçado"] = {
243258,
},
["Bastante Empolgado"] = {
243259,
},
["Totalmente Descontrolado"] = {
243261,
},
["Potencialização de Eluna"] = {
243262,
},
["Pedra da Ruína"] = {
320929,
},
["Luz de Velen"] = {
1227286,
},
["Teleporte: Ilha Névoa Lazúli"] = {
243270,
247215,
247217,
},
["Aegwynn Intro RP"] = {
243273,
},
["Khadgar Spawn Cosmetic"] = {
243274,
},
["Contra-agente do Contágio"] = {
243277,
},
["Joga todos os jogadores para fora da Nave da Legião."] = {
243278,
243279,
},
["Cosmetic Fel Beam"] = {
243287,
},
["Cosmetic Holy Beam"] = {
243288,
},
["Estado de Conflito de Feixe"] = {
243291,
},
["Cortador Vil"] = {
243292,
243295,
243296,
243297,
},
["Summon Intro Dread Raven"] = {
243303,
},
["Virtos"] = {
243308,
},
["Promoção em Campo - Promover Generais"] = {
243309,
},
["Teleporte para Ponto de Êxodo"] = {
243310,
254664,
},
["Warfront General"] = {
243311,
},
["Stage 4 Conversation"] = {
243312,
265211,
},
["Espíritos Eredares Após a Morte"] = {
243314,
},
["Stage 2 Room 1 Conversation"] = {
243316,
},
["Bony Xuk Backup DNT"] = {
243318,
},
["Amolar Arma"] = {
243322,
333484,
369521,
},
["Urso de Batalha Marrom"] = {
243323,
},
["Espíritos Sombrios"] = {
243329,
243330,
243331,
},
["Post Trash Explosion Effect"] = {
243332,
},
["All Phases [DNT]"] = {
243335,
},
["Portal para o Comando Avançado"] = {
243337,
},
["Teleporte para Fim do Triunvirato"] = {
243339,
},
["Queda da Legião"] = {
243341,
},
["Sino do Navio"] = {
243342,
},
["Terror Coalescente"] = {
243346,
},
["Terror Sobrelevante"] = {
243349,
},
["Sorria e Segure a Onda"] = {
243355,
},
["Ping Player Aura - 10 seconds DNT"] = {
243368,
},
["Larry Test, Lightbloom"] = {
243372,
},
["Arremetida do Caos"] = {
243392,
276779,
276780,
},
["Lerdeza das Sombras"] = {
243395,
243396,
},
["Evocar Aglomerado de Estiléteres"] = {
243403,
},
["Summon Direhorn Hatchling"] = {
243426,
},
["Alcance de Taeshalach"] = {
243431,
244675,
245990,
252584,
},
["Filhote de Escornante"] = {
243432,
},
["Direhorn Hatchling"] = {
243434,
},
["The Beam (DNT)"] = {
243436,
},
["Whisper Trigger"] = {
243441,
243442,
},
["Estouro de Segurança da Pedra do Vindicante"] = {
243443,
},
["Guardião Escornante"] = {
243445,
243446,
243447,
},
["Phase Update Aura"] = {
243449,
},
["Phase Update + Fire Event"] = {
243450,
},
["Ping Direhorn Hatchling"] = {
243453,
},
["Bug 485783 - Positioner difference depending on caster 7.2"] = {
243457,
},
["Whispers of a Frightened World Phasing"] = {
243462,
},
["Projétil Pútrido"] = {
243463,
},
["Direhorn Training - Summon Vehicle"] = {
243475,
},
["Infusão Caótica"] = {
243476,
243483,
},
["Homem-urso"] = {
243479,
243595,
},
["Cosmetic Shadow Sky"] = {
243480,
},
["Sholazar Guardian Conversation"] = {
243481,
243482,
},
["Agrupamento"] = {
243486,
324812,
352145,
353215,
},
["Noite"] = {
243502,
414789,
417680,
},
["Shrieking Hellbat Non-Target Aura"] = {
243504,
},
["Presença Caótica"] = {
243508,
431239,
434208,
},
["Quest Abandon DNT"] = {
243515,
},
["[DNT] General Trigger 53"] = {
243519,
},
["Montar!"] = {
243520,
340399,
442689,
442693,
442699,
442703,
442705,
442706,
464298,
464301,
468391,
},
["Olhe Dentro do Caos"] = {
243535,
},
["Aprender Tanque de Guerra Qiraji Preto"] = {
243538,
},
["Teleporte para Incursão da Guarda Sombria"] = {
243543,
},
["Visão do Espírito"] = {
243544,
},
["Player Detection"] = {
243546,
247354,
},
["Facção"] = {
243548,
249707,
249751,
253673,
260913,
},
["Provação do Estilo"] = {
243549,
470923,
},
["Destruir Portais da Legião"] = {
243550,
},
["Bruto da Horda"] = {
243551,
281584,
},
["Mira de Jogar Lança"] = {
243552,
},
["Mísseis Sagrados"] = {
243555,
},
["Agressiva"] = {
243557,
243559,
},
["Objective 3 Complete"] = {
243558,
},
["Q:47241 - 47244 Abandon"] = {
243562,
245123,
},
["Idle Actions DNT"] = {
243565,
},
["Cosmetic - Skull Hat DNT"] = {
243567,
},
["Carry Basket of Plants"] = {
243569,
243572,
},
["Estrela-do-mar Grudenta"] = {
243576,
264742,
},
["Seamless Transfer to Broken Shore Scenario"] = {
243582,
},
["Create Speed Trigger"] = {
243583,
},
["Dungeon Finale Convo"] = {
243591,
},
["Hittin Ya (15 Seconds)"] = {
243593,
},
["Skirmish Test Buff"] = {
243594,
},
["Bomba Nuclear de Mentira"] = {
263617,
},
["Cancel Aura DNT"] = {
243609,
},
["Tomb Scene [DNT]"] = {
243614,
},
["Boas-vindas a Zuldazar"] = {
243620,
273059,
},
["Agarrão Ululante"] = {
243626,
},
["Runa Mogu"] = {
243632,
248005,
},
["Teleporter Arrival"] = {
243634,
243787,
},
["Caixa-de-céu do Espírito"] = {
243635,
},
["Cemitério Investigado"] = {
243638,
},
["Sisters Intro Conversation"] = {
243640,
},
["Feixe de Cordas"] = {
243642,
244982,
1237260,
},
["Conversation Outro"] = {
243646,
243990,
246499,
249941,
250197,
},
["Comer Alimento"] = {
441949,
},
["Abater a Alma"] = {
243653,
},
["Missão de Contenda JxJ"] = {
243673,
246267,
306738,
306739,
369856,
369857,
1286457,
},
["VPP Glide Mount Test"] = {
243676,
},
["Segurar Tocha"] = {
243679,
247256,
261692,
261772,
282578,
314644,
318431,
406084,
424548,
424678,
430245,
},
["Mod Scale -25% - -35%"] = {
243685,
},
["Quiver Visual"] = {
243691,
},
["Evocar Leitura"] = {
243695,
},
["Treino de Combate do Escornante"] = {
243698,
},
["Evocar Maça"] = {
243701,
245271,
},
["Launch Personal Phase Event"] = {
243703,
},
["Evocar Abigail Lerner"] = {
243704,
},
["Abigail está Perto"] = {
243706,
},
["Scavenging"] = {
243711,
},
["Agarra Sombria"] = {
243716,
243717,
343509,
343521,
345832,
},
["Ceganeve"] = {
243724,
},
["Activate Cheat Death Aura"] = {
243748,
},
["Red Statue Aura"] = {
243752,
},
["Aura de Estátua Azul"] = {
243753,
252902,
},
["Yellow Statue Aura"] = {
243754,
},
["Escolha de Área de Zandalar"] = {
243756,
},
["Interact - Apply/Remove Red"] = {
243758,
243760,
252865,
252866,
},
["Azul"] = {
243761,
261138,
},
["Interact - Apply/Remove Blue"] = {
243763,
243764,
252859,
252860,
},
["Interact - Apply/Remove Yellow"] = {
243768,
252873,
},
["Interact- Apply/Remove Yellow"] = {
243769,
252872,
},
["Orange Aura Bun"] = {
243772,
},
["Green Aura Bun"] = {
243773,
},
["Purple Aura Bun"] = {
243774,
},
["Objective 3 - Ambush"] = {
243776,
},
["Dissolução do Reflexo Desesperado"] = {
243778,
},
["Credit - Agatha"] = {
243786,
},
["Alma Amaldiçoada"] = {
243794,
243803,
243827,
243838,
243839,
243847,
243884,
247118,
287017,
353453,
},
["Bomba de Vulcão Vil"] = {
243796,
},
["Marcador de Mapa"] = {
243801,
},
["Map Marker (100 Yds)"] = {
243802,
},
["Temp Fire Visuals"] = {
243804,
},
["Destruindo Ídolo"] = {
243807,
},
["Convoy Escort"] = {
243817,
},
["Evocar Mascote de Batalha Favorita Aleatória"] = {
243819,
},
["Outro Scene (DNT)"] = {
243824,
},
["Defendendo o Capitão Martelongo"] = {
243826,
},
["Disparada em Pânico"] = {
243830,
},
["Crescimento Rápido"] = {
243831,
243832,
246881,
282500,
319367,
347528,
353787,
353832,
353833,
353834,
},
["Alimentando..."] = {
244020,
274235,
},
["As Mortes de Crona"] = {
243836,
245930,
245947,
},
["Laser Field - Visual"] = {
243837,
246789,
},
["Summon Direhorn Juvenile"] = {
243840,
},
["Escornante Jovem"] = {
243841,
},
["Cintilação da Alma"] = {
243844,
243845,
},
["Direhorn Training - Teleport Upon Vehicle Abandon"] = {
243848,
245697,
},
["Cursed Soul - Ping"] = {
243852,
},
["Primeira Emboscada"] = {
243854,
},
["Escort Start Trigger"] = {
243856,
},
["Safe Rune State 02"] = {
243857,
},
["Hazard Rune State 02"] = {
243863,
},
["Hazard Rune State 01"] = {
243866,
},
["Safe Rune State 01"] = {
243868,
},
["Hazard Rune State 03"] = {
243871,
},
["Safe Rune State 03"] = {
243872,
},
["Convo - 1st Ambush"] = {
243873,
},
["Disparando Catapulta"] = {
243874,
},
["Reading"] = {
243880,
243930,
243936,
243947,
243954,
},
["Em pânico!"] = {
243881,
424650,
442436,
},
["Segunda Emboscada"] = {
243882,
},
["Voar na Mantícora"] = {
243885,
},
["Evocar Iorrico"] = {
243887,
},
["Pônei Inflável Azul"] = {
243888,
347874,
347887,
347891,
},
["Evocar Assombrante"] = {
243890,
248305,
254588,
254589,
254590,
},
["Conversation: Escort Kaja"] = {
243892,
},
["Para o Outro Lado"] = {
243894,
243895,
244951,
},
["Teleporte para Andorhal"] = {
243905,
},
["Teleporte para Stratholme"] = {
243907,
302185,
321674,
},
["Teleporte para a Nascente da Eternidade"] = {
243911,
246179,
},
["Pônei Inflável Laranja"] = {
243913,
},
["Pônei Inflável Verde"] = {
243914,
},
["REUSE ME"] = {
243916,
259865,
293073,
298610,
356884,
},
["Teleporte para o Repouso das Serpes"] = {
243918,
247195,
247992,
},
["Pterrordax"] = {
262818,
1266370,
},
["Maldição da Alma Vinculada"] = {
243924,
},
["Control Aura"] = {
243957,
},
["Distance Check"] = {
243959,
},
["Desestabilizando"] = {
243962,
},
["Sussurro nas Trevas"] = {
244326,
},
["Temp Torment Flame Visual"] = {
243969,
},
["Temp Torment Frost Visual"] = {
243970,
},
["Temp Torment Fel Visual"] = {
243971,
},
["Temp Torment Shadow Visual"] = {
243972,
},
["Kill Credit: Moonkin Dance Instructor"] = {
243985,
},
["Kill Credit: Moonkin Moonfire Instructor"] = {
243986,
},
["Kill Credit: Moonkin Naptime Instructor"] = {
243987,
},
["Decapitado"] = {
243993,
},
["Calmed State"] = {
243995,
},
["Marcando..."] = {
244009,
},
["Evocar Novaes"] = {
244010,
283398,
},
["Piche Flamejante"] = {
255247,
255783,
},
["Bastões de Dança Roxos"] = {
246218,
},
["Portal: Zoroth"] = {
244017,
244073,
244075,
244111,
244112,
244393,
248538,
254507,
254508,
257939,
},
["Escuridão Irruptiva"] = {
314777,
},
["Summon Void Lord Pet"] = {
244022,
},
["Bombardeio da Nave de Comando"] = {
244031,
},
["Dilaceração de Chamas"] = {
244208,
},
["Professor de Soneca"] = {
244036,
},
["[DNT] General Trigger 16"] = {
244039,
},
["Presa Marcada"] = {
244522,
257156,
},
["Summon Mine Cart A"] = {
244045,
},
["Summon Mine Cart B"] = {
244046,
},
["Summon Mine Cart C"] = {
244047,
},
["Mine Cart FX"] = {
244048,
},
["Tocado na Alma"] = {
244053,
251444,
},
["Sifonar Corrupção"] = {
244578,
},
["Incendiar Corrupção"] = {
244471,
},
["Olhar Desolado"] = {
244064,
244441,
244768,
},
["Insânia do Traidor"] = {
244067,
},
["Peso das Trevas"] = {
244069,
244071,
244679,
254429,
254444,
340691,
},
["Toque de Lava"] = {
244072,
244084,
244086,
244095,
249119,
249241,
},
["Reino Físico"] = {
244074,
},
["Instrutor Fogo Lunar"] = {
244076,
},
["Professor de Dança"] = {
244079,
},
["Creature - Summon Direhorn Hatchling"] = {
244080,
},
["Physical Realm (Cosmetic)"] = {
244087,
},
["Balanço de Tela"] = {
244088,
345525,
419124,
423303,
425482,
437959,
472050,
1226538,
1245710,
1251161,
1251162,
1251163,
1308245,
},
["Eredar Brute After Death"] = {
244090,
},
["Mine Cart FX End"] = {
244096,
},
["Blindagem Espessa"] = {
244101,
},
["Warfronts - Barrens - Day Manager"] = {
244102,
},
["Summon Rifu"] = {
244104,
},
["Consumir Esfera"] = {
244107,
244115,
244159,
},
["Direhorn Training - Reset Course"] = {
244117,
},
["Recordação de Tyrande"] = {
244120,
},
["Estado do Verme"] = {
244121,
},
["Kill Credit - Beacon Placed"] = {
244123,
},
["Conversation - Notley Grabbed"] = {
244127,
},
["Portal: Rancora"] = {
244129,
244136,
244137,
244138,
244139,
244404,
244730,
248539,
254510,
254511,
257941,
},
["Detonação Consumidora"] = {
251366,
},
["Bwu'ja Inspirado"] = {
244140,
},
["Entrar no Módulo"] = {
244141,
},
["Céus Hostis"] = {
244143,
},
["Portal: Nathreza"] = {
244144,
244145,
244146,
244148,
244149,
244401,
248537,
254514,
254515,
257942,
},
["Lunisquitos"] = {
244151,
244155,
244157,
244158,
},
["Sinalizador Derretido"] = {
244160,
244162,
244169,
},
["7.2.5 Raid World Boss - Bonus Roll Prompt"] = {
244164,
244165,
244166,
244182,
244183,
244184,
},
["Abandon - Q47242"] = {
244167,
244462,
244463,
},
["7.2.5 Raid World Boss Bonus Roll"] = {
244168,
244170,
244171,
244185,
244186,
244187,
},
["Dummy de Prox de Alvo"] = {
244173,
244181,
},
["Reforço Aéreo"] = {
291874,
291880,
291916,
291918,
291922,
291930,
361595,
361596,
371090,
381677,
384380,
},
["Faction Override (Purple Team)"] = {
244192,
},
["Sobrescrever Facção (Equipe Ouro)"] = {
244196,
},
["Runa de Velocidade de Corrida"] = {
244198,
468984,
1285615,
},
["Necrópole - Evocar Bwu'ja"] = {
244201,
},
["Botão de Lírio Calmante"] = {
244203,
251122,
},
["Clearing Scene"] = {
244285,
},
["Quebrador de Inimigos"] = {
244291,
245458,
256224,
258686,
},
["Velen Escort 2"] = {
244295,
},
["Convo - 2nd Ambush"] = {
244306,
},
["Teleportar para as Minas Mortas"] = {
244311,
},
["Golpe Forjante"] = {
244312,
254919,
257978,
},
["Mina de Fogo"] = {
244313,
},
["Armadilha Espiritual"] = {
244322,
244323,
1287156,
},
["Olhos do Caçador Sombrio"] = {
244324,
},
["Summon Rokhan"] = {
244325,
},
["Shadow Dissolve In"] = {
244331,
},
["Is Camp Contested"] = {
244333,
244702,
244703,
},
["Terceira Emboscada"] = {
244334,
},
["Brilho Reluzente"] = {
244339,
},
["Inspecionar"] = {
244342,
258116,
395870,
396032,
410189,
412632,
1226691,
1245378,
},
["Jogar Brinquedo"] = {
244343,
},
["End Trigger"] = {
244347,
},
["Pet Toy - Fetch Ball - Come Here"] = {
244349,
},
["Invadindo"] = {
244350,
1245416,
1245761,
},
["Necrópole - Manter Bwu'ja"] = {
244351,
},
["Barreira Destruída"] = {
244380,
},
["Despawn All"] = {
244382,
262561,
272567,
276080,
283351,
},
["Espinheiras Ferroantes"] = {
244384,
},
["Cicatriz Psíquica"] = {
253417,
},
["Injetor Vil"] = {
244390,
244414,
},
["Barreira Está Quebrando"] = {
244394,
245192,
},
["Salva Calcinante"] = {
244395,
244398,
246360,
246368,
246369,
454868,
},
["Dizimação"] = {
244399,
245338,
245768,
245790,
246686,
246691,
252793,
252798,
387176,
387180,
454873,
456985,
},
["Final do Circuito de Treino"] = {
244413,
},
["Direhorn Training - Course Complete"] = {
244417,
},
["Mudança Umbrática"] = {
247576,
274665,
},
["Direhorn Training - Update Auras"] = {
244446,
},
["Plataforma: Nexus"] = {
244450,
},
["Plataforma: Zoroth"] = {
244454,
244455,
251144,
},
["Credit - Captain Read"] = {
244456,
},
["Interacting with Wardkeeper Malo"] = {
244461,
},
["Dispensado"] = {
244474,
},
["Null Palm (DEPRECATED)"] = {
244479,
244483,
244503,
},
["Credit - Quartermaster Notley"] = {
244482,
},
["Credit - Ensign Yorrick"] = {
244484,
},
["Credit - Lieutenant Mace"] = {
244485,
},
["Direhorn Training - Complete"] = {
244491,
},
["Antídoto Luósculo"] = {
247409,
},
["Grid Test"] = {
244498,
},
["Kill Credit - Training Course Complete"] = {
244499,
},
["Vínculo de Manapuff: Cerro Oeste"] = {
244502,
},
["Vínculo de Manapuff: Caverna Ululante"] = {
244506,
},
["Sororidade dos Sargerei"] = {
244509,
},
["Onda Tranquilizante"] = {
244510,
},
["Plataforma: Rancora"] = {
244512,
244515,
251145,
},
["Plataforma: Nathreza"] = {
244513,
245055,
251146,
},
["Infestado pelo Caos"] = {
244519,
251649,
296692,
300204,
304166,
307279,
1306868,
},
["Convo - Walk Through Gate"] = {
244520,
},
["Prevenção de Vis"] = {
244521,
},
["Vis Prevention - Cancel"] = {
244523,
},
["Tambor Cerimonial"] = {
244524,
244527,
},
["Ceremonial Drum"] = {
244528,
},
["Saudação de Rastakhan"] = {
244534,
258384,
},
["Rastakhan Throne Approach Conversation"] = {
244535,
},
["Recrutadora"] = {
244542,
},
["Summon Prickly Fruit"] = {
244545,
},
["Mortal Strike Test"] = {
244546,
},
["Crona"] = {
244549,
},
["O Futuro!"] = {
244550,
},
["Bênção de Akunda"] = {
244553,
264780,
265774,
265775,
265776,
272329,
},
["Morte do Resquício de Alma"] = {
244558,
},
["Q: 47248 Accepted"] = {
244564,
},
["Q: 47248 Objective"] = {
244565,
},
["Amar é Morrer - Concluído"] = {
244568,
244569,
},
["Tambor dos Espíritos"] = {
244573,
},
["Cosmetic - Raptor Plushie Hat DNT"] = {
244577,
},
["Sifonado"] = {
248819,
392253,
},
["Lodo do Caos"] = {
1251533,
1251534,
},
["Caminho Desolado"] = {
244589,
244831,
},
["Credit - Escape into Gol Inath"] = {
244592,
},
["Expulsão Sombria"] = {
358241,
1290434,
},
["Caos Coalescido"] = {
244602,
246139,
1277350,
},
["Coalesced Void Spawn In"] = {
244603,
},
["Ryuli - Clone Prevention Aura"] = {
244604,
},
["Ryuli Area Trigger Aura"] = {
244605,
},
["[DNT] - Credit Ritualists Dead"] = {
244606,
},
["Summon Spirit - Drum Beat"] = {
244609,
},
["DEBUG"] = {
244611,
},
["Chamas Eternas"] = {
245211,
245277,
},
["Erguer Escudo"] = {
244617,
},
["Segurar Arma de Haste Para Cima"] = {
244622,
},
["Potencialização da Alma"] = {
338924,
347054,
347055,
347058,
353744,
356854,
},
["Predição"] = {
345324,
345345,
384861,
384862,
384863,
384864,
384865,
},
["Fixate Phase Aura"] = {
244646,
},
["Máscara de Gi'dai"] = {
244658,
},
["Legion Cruiser Cosmetic"] = {
244660,
},
["Send Event: Alleria Appears"] = {
244662,
},
["Geração de Cristal Tranquilizante de Draenei"] = {
244666,
},
["Boss DEBUG Script"] = {
244669,
},
["Visão de Gi'dai"] = {
244671,
},
["Areias Desacelerantes"] = {
244672,
244707,
244726,
377838,
},
["Alleria Peers into the Void"] = {
244673,
250677,
},
["Debug Weather"] = {
244674,
},
["Portal de Transporte"] = {
244687,
244692,
244706,
245485,
245486,
246192,
246194,
},
["[DNT] - Credit Talk To Tokka"] = {
244683,
},
["[DNT] - Credit Talk To Javani"] = {
244685,
},
["Técnica de Taeshalach"] = {
244688,
256208,
},
["Kill Credit - Inspect Abandoned Altar"] = {
244691,
},
["Rastro de Chamas"] = {
247158,
254257,
},
["Kill Credit - Inspect Naaru Figurine"] = {
244698,
},
["Teleport To Scenario DNT"] = {
244700,
},
["Kill Credit - Inspect Wall Scrawling"] = {
244701,
248862,
},
["Calming Beam Helper Version"] = {
244708,
},
["Evocar Bateria Forjada a Luz"] = {
244710,
255314,
255315,
},
["Q: 47250 Accepted"] = {
244715,
244723,
},
["Encerramento de Kil'jaeden"] = {
244719,
246240,
},
["AI Cast - Unlocking"] = {
244720,
244727,
244873,
244876,
},
["Ejeção Umbrática"] = {
244731,
244732,
1272074,
1286735,
1286736,
},
["Tormento de Khaz'goroth"] = {
244733,
250333,
259066,
},
["Luz Perfurante"] = {
244738,
254303,
254312,
278236,
288488,
289128,
},
["Tormento de Norgannon"] = {
244740,
250334,
259069,
},
["Entrar em Zo'bal"] = {
244741,
},
["Drekal Is Near"] = {
244746,
},
["Summon Drekal"] = {
244747,
248832,
},
["Escuridão Uivante"] = {
245538,
},
["Voar para Zul'jan"] = {
244752,
269365,
},
["Preces de Arkhaan"] = {
244754,
244755,
244757,
244759,
244760,
244822,
},
["Tormento de Golganneth"] = {
244756,
249793,
259070,
},
["Gallywix & Nathanos Conversation - Zocalo"] = {
244765,
},
["Início da Vinculação"] = {
244766,
},
["Tentáculos Umbráticos"] = {
244769,
},
["Summon Tentacle Immunity"] = {
244771,
},
["Remove Summon Tentacle Immunity"] = {
244772,
},
["Fatiamento Estalante"] = {
244776,
260651,
388897,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Loot - Boss 01"] = {
244777,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Loot - Boss 02"] = {
244778,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Loot - Boss 03"] = {
244779,
},
["Area Farclip Override"] = {
244780,
245258,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Loot - Boss 04"] = {
244781,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Prompt - Boss 01"] = {
244782,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Prompt - Boss 02"] = {
244783,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Prompt - Boss 03"] = {
244784,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Prompt - Boss 04"] = {
244786,
},
["Varrida Ampla"] = {
244787,
},
["Cabeça Falante de Rokhan"] = {
244788,
},
["Direhorn Training - Vehicle Abandon - Ping Controller"] = {
244791,
},
["\"Seu Próximo Movimento\" ao Abandonar"] = {
244796,
},
["Caroneiros Filhotes"] = {
244797,
},
["Inferno Escurecedor"] = {
244798,
244801,
},
["Anim Replacement - New Drunk"] = {
244807,
282999,
},
["Boneco de Área de Efeito Todo Mundo Berra"] = {
244815,
},
["Borrasca Etérea"] = {
244834,
},
["Caos Pulsante"] = {
244841,
244842,
244843,
428428,
},
["Estocar"] = {
244845,
261866,
277296,
277901,
370559,
},
["8.0 Town Crier - Offhand Scroll"] = {
244848,
274049,
},
["8.0 Town Crier - Offhand Scroll Open"] = {
244851,
274048,
},
["Detonação Cáustica"] = {
244864,
},
["Punição Estilhaçante"] = {
244854,
244857,
244858,
},
["8.0 Carry Barrel New Anim"] = {
244863,
},
["Knockdown Area Trigger Ping Creator"] = {
244865,
},
["Knockdown Area Trigger"] = {
244866,
252305,
},
["8.0 Carry Sack New Anim"] = {
244867,
},
["Scrubbing Floor (w/ brush + bubbles)"] = {
244868,
},
["Q47529 Abandon"] = {
244871,
},
["8.0 Carry Crate New Anim"] = {
244874,
303500,
},
["Investida Audaz"] = {
244884,
244885,
},
["Égide Corrompida"] = {
244894,
},
["Update Interactions DNT"] = {
244897,
},
["Kill Me"] = {
244898,
},
["Disparo Preciso"] = {
244900,
428377,
},
["Emissor de Escudo Vil"] = {
244902,
255140,
},
["Ativar Escudo Vil"] = {
244907,
},
["Sorver Essência"] = {
244918,
},
["Conversation: Into the Dunes"] = {
244919,
246649,
246651,
246652,
246665,
280354,
},
["Hellfire Rune Visual"] = {
244921,
},
["Umbral Lasher Base Visual"] = {
244924,
},
["Invólucro de Sedavil"] = {
244942,
244946,
244948,
},
["Distorção do Caos"] = {
244934,
244940,
1242840,
1282348,
},
["Summon Empowered Tentacles"] = {
244943,
},
["Evocar Piromante"] = {
244944,
},
["Summon Defender"] = {
244947,
},
["Grande Entrada"] = {
244950,
330708,
330709,
454769,
},
["Parede Ululante"] = {
244953,
244955,
245001,
},
["Contador de Reforços"] = {
244958,
},
["Planícies Sibilantes"] = {
244960,
244961,
},
["Alma Que Segue"] = {
244963,
},
["Arrastando Carroça"] = {
244964,
},
["Núcleo Caótico"] = {
244965,
},
["Sucumbir à Escuridão"] = {
244968,
339132,
339133,
},
["Entregue ao Caos"] = {
244970,
},
["Orbe da Alma"] = {
244977,
},
["Alma Absorvida"] = {
244978,
},
["Mounting Check Aura"] = {
244981,
},
["Ativar Talentos JxJ"] = {
244983,
},
["Azerite Credit"] = {
244990,
},
["Feitiço de Montaria"] = {
244993,
348125,
1232173,
1285449,
1285460,
1285717,
1285718,
},
["Plant Bomb Trigger"] = {
244995,
246354,
246355,
246356,
},
["Kill Bat Trigger"] = {
244997,
},
["Colocar Bomba - Substituir"] = {
245003,
},
["Ativação do Tentáculo do Caos"] = {
245006,
},
["Casca Escorreguenta"] = {
245009,
},
["Equilíbrio do Mestre Cervejeiro"] = {
245013,
},
["Escolha do Loa de Nazmir"] = {
245019,
},
["Evocação Sombria"] = {
245020,
},
["Fogo Definhante"] = {
245292,
},
["Caos Aglomerador"] = {
245028,
249346,
1266823,
},
["Power Acordes"] = {
245031,
245032,
245140,
},
["Mente Explodida"] = {
245034,
288933,
},
["Summon Ember"] = {
245042,
245056,
},
["Blood Dissolve In"] = {
245044,
},
["Cosmetic - Raptor Eating - DNT"] = {
245047,
},
["Heal Gryphon"] = {
245048,
},
["Criar Livro de Códigos do Exército da Luz"] = {
245051,
},
["Chamar as Sombras"] = {
245052,
245054,
},
["Create 2nd Missive"] = {
245053,
},
["Destruição Sombria"] = {
245059,
277275,
317545,
},
["Fã Meia-boca"] = {
245063,
},
["Fã de Verdade"] = {
245065,
},
["Fã de Carteirinha"] = {
245066,
},
["Cicatriz das Sombras"] = {
245077,
245151,
},
["Dispensar Carroça de Ouriço"] = {
245084,
},
["Water Boss Cosmetic"] = {
245091,
},
["Popó"] = {
245092,
},
["Liberando Espírito"] = {
254041,
},
["Fã Número Um"] = {
245102,
},
["Sombras Nauseantes"] = {
245104,
},
["Pulo do Palco"] = {
245105,
246701,
246702,
470094,
470095,
470099,
470100,
},
["Mudança"] = {
245106,
245107,
245109,
245390,
346613,
346614,
1223215,
1223229,
1223231,
1223255,
1223256,
1223303,
1223309,
1223377,
1223411,
},
["Batida Estilhaçante"] = {
447204,
447232,
447243,
1233583,
},
["[DNT]Conversation - Post Fight With Jhasan"] = {
245110,
},
["[DNT] - Credit Rescue Mutumba"] = {
245112,
},
["Receiving Message"] = {
245120,
},
["Abandon - Q47241 - 47244"] = {
245122,
},
["Escolhedor do Canhão"] = {
245124,
},
["Transform Invisible Cannon"] = {
245125,
},
["Erga-se, Antaen"] = {
245132,
},
["Tesouro Amaldiçoado de Zem'lan"] = {
245147,
},
["Na Galera"] = {
245148,
},
["Ééééé"] = {
245152,
},
["Uhuuu Iééé!"] = {
245154,
},
["Uoooooouuu!"] = {
245155,
},
["Kill Credit TK Lahzarrun"] = {
245158,
},
["Mina Entrópica"] = {
245159,
245161,
245304,
257262,
},
["Baixo"] = {
245160,
261066,
1240841,
},
["Melancolia Opressora"] = {
245240,
},
["Fragmento do Desespero"] = {
245164,
245165,
1261647,
},
["Set Vignette Record Override Points DNT"] = {
245171,
},
["Void Tear Open"] = {
245176,
},
["Intro Convo DNT"] = {
245182,
},
["No Repouso das Serpes"] = {
245183,
},
["Crash Targeting Aura"] = {
245187,
},
["Criar Casca Escorreguenta"] = {
245195,
},
["Céu do Caos"] = {
245196,
1296936,
},
["Void Tendrils 01"] = {
245197,
},
["Void Tendrils 02"] = {
245198,
},
["Mergulho de Fogo Solar"] = {
245199,
},
["Ping Mace"] = {
245201,
},
["Void Tendrils 03"] = {
245202,
},
["Void Tendrils 04"] = {
245203,
},
["Atravessando"] = {
245205,
245213,
250841,
},
["Dizimação do Caos"] = {
245206,
},
["Attack2H"] = {
245207,
},
["Send Portal Open Event"] = {
245209,
},
["Dummy Ping Boss"] = {
245210,
},
["Boss Stalker Transform"] = {
245212,
},
["Crash Targeting Aura (No Players)"] = {
245216,
},
["Cannon Shield State"] = {
245222,
},
["Assumindo o comando"] = {
245227,
245229,
},
["Soulbound - Mambu"] = {
245232,
},
["Vindo do Caos"] = {
245235,
245236,
247911,
},
["Void Despair Visual Aura"] = {
245238,
},
["Resquício de Angústia"] = {
245241,
249057,
1263543,
1263544,
1263545,
},
["Cancel Void Walking"] = {
245248,
},
["Chá das Cinco"] = {
245251,
},
["Kill Credit: Any Cannon Destroyed"] = {
245252,
255261,
255262,
},
["Palidez Funesta"] = {
245255,
},
["Ira do Profeta"] = {
245262,
246222,
},
["Colhendo..."] = {
245269,
},
["Controlador Vis de Maça"] = {
245273,
},
["Mace Vis Controller Cancel"] = {
245274,
},
["Armadilha do Caos"] = {
245278,
245873,
246027,
470698,
1227026,
},
["Credit - Crossbows Active"] = {
245279,
},
["Colapso do Caos"] = {
245280,
245282,
245347,
309466,
309771,
},
["Crona RP: Todos os Diálogos Concluídos"] = {
245283,
},
["Picareta de Mineração"] = {
245284,
},
["Aniquilação Potencializada"] = {
245288,
},
["Dizimação Potencializada"] = {
245294,
},
["Event - Guards Attack"] = {
245297,
},
["Create Arena Trigger"] = {
245306,
265940,
},
["Tempestade de Trevas"] = {
252861,
},
["Suspeito"] = {
245308,
309746,
338580,
},
["Servindo Chá"] = {
245309,
},
["Pedestal GDI - Comerciante de Tecido"] = {
245311,
},
["Q: 47248 Guranteed Urn"] = {
245318,
},
["Pendurado"] = {
245319,
253963,
},
["Pedestal GDI - Comerciante de Couro"] = {
245320,
},
["Pedestal GDI - Comerciante de Malha"] = {
245321,
},
["Pedestal GDI - Comerciante de Placas"] = {
245322,
},
["Pedestal GDI - Comerciante de Berloques"] = {
245323,
},
["Pedestal GDI - Comerciante de Acessórios"] = {
245324,
},
["Pedestal GDI - Comerciante de Lendários"] = {
245326,
},
["Vida do Metal"] = {
245327,
},
["Mudança Etérea"] = {
1223426,
},
["Escudo de Orbe Vil"] = {
245334,
},
["Bombardeio Sagrado"] = {
245335,
},
["Pedestal GDI - Relíquias"] = {
245339,
},
["Pedestal GDI - Geral"] = {
245340,
},
["Pedestal GDI - Encantamentos"] = {
245341,
},
["Feed Moonkin Hatchling (Visual)"] = {
245342,
},
["Feed Moonkin Hatchling (Visual - Poo)"] = {
245345,
},
["Concentração Titânica"] = {
245346,
245704,
245825,
251086,
},
["Ancient Troll Spirit - Visual"] = {
245352,
},
["Pedestal GDI - Equipamentos de Tipo"] = {
245353,
},
["Consequência do Caçador de Cabeças Jô"] = {
245356,
},
["Desespero Crescente"] = {
245360,
245362,
329619,
},
["Poço do Caos"] = {
245361,
245365,
245373,
306643,
},
["Contagem de Pontos"] = {
245363,
},
["Grande Barragem"] = {
245366,
245368,
},
["Pegar Moscaluz"] = {
245367,
340097,
},
["Mão Secundária de Estandarte"] = {
245369,
},
["Desfiladeiro das Trevas"] = {
245370,
245371,
250546,
250547,
},
["Mod de Artefato da Caminhada Temporal"] = {
245372,
},
["Blood Spirit Cosmetic Spell with Hover"] = {
245374,
},
["Gatilho de Barco por Perto"] = {
245380,
},
["Lâmina Tóxica"] = {
257281,
},
["Lamento de Naaru"] = {
245393,
248535,
},
["Marcar para Ataque!"] = {
245398,
},
["Credit - Captain Denholm"] = {
245401,
},
["Conversation - Enter Drustvar"] = {
245407,
},
["Quest Invis"] = {
245408,
},
["Destruindo Jarra de Almas"] = {
245409,
},
["Summon Training Controller"] = {
245427,
},
["Patch - Mod Aura Vision - Quest Zone-Specific 1"] = {
245428,
},
["Maintain Controller Bunny"] = {
245429,
},
["Channeled Spell (Template)"] = {
245430,
},
["Carrinho do Mathiaz"] = {
245432,
},
["Summon Combat 1 Entry Gate"] = {
245433,
},
["Cancel Aura and Update Phase"] = {
245434,
},
["Open Combat 1 Entry Gate"] = {
245435,
},
["Summon Combat 1 Exit Gate"] = {
245436,
},
["Void Rift State"] = {
245439,
},
["Painel RP"] = {
245441,
},
["Conversation - Billboard"] = {
245443,
},
["Infernal Tower 1"] = {
245447,
},
["Summon Devilsaur"] = {
245450,
},
["Training Course - Ping Devilsaur & Handlers"] = {
245454,
},
["Dissipar Ação"] = {
245455,
},
["Arremessar Armadilha Gélida"] = {
245456,
245457,
},
["Summon Handler 1"] = {
245460,
},
["Summon Finale Handler"] = {
245461,
},
["Summon Handler 3"] = {
245462,
},
["Fazendo Oferenda ao Loa Sapo"] = {
245464,
},
["Em Busca de Zulsan"] = {
245465,
},
["Zulsan Summoned"] = {
245466,
},
["Pilha de Areia"] = {
245476,
280298,
280357,
280414,
280471,
},
["Diálogo de Introdução de Aegwynn"] = {
245480,
},
["Mod Aura Vision - Quest Zone-Specific 01"] = {
245482,
},
["Experimento Sombrio"] = {
245483,
252680,
252681,
252683,
252684,
252685,
},
["[DNT] Frog Loa Offering Event Tracking Aura"] = {
245488,
},
["Shadow Dissolve In (Slow)"] = {
245490,
},
["Soltar Moscaluzes"] = {
245491,
},
["Pedestal GDI - Pedras-chave"] = {
245492,
},
["Feixe Etéreo"] = {
245493,
},
["Fracasso no Evento de Oferenda"] = {
245494,
},
["Trigger Remove Stack of Throw Meat"] = {
245496,
},
["Trigger Remove Stack of Release Glowflies"] = {
245497,
},
["Disparar Arma"] = {
245500,
277023,
281167,
},
["Colisão do Dragão"] = {
245501,
245503,
},
["Remove Stack of Offering Event Aura"] = {
245502,
},
["Big Water Bubbles Aura"] = {
245506,
},
["Raio Aprisionado"] = {
245507,
},
["Infernal Tower Visual"] = {
245508,
},
["Potencialização Umbrática"] = {
245512,
245519,
},
["Decimator Cannon Eject"] = {
245515,
},
["Reiniciar Confronto"] = {
245516,
},
["Update Phase - Delay 10s"] = {
245521,
},
["Annihilator Cannon Eject"] = {
245527,
},
["[DNT] Trigger Remove Meat"] = {
245528,
},
["[DNT] Trigger Remove Flies"] = {
245529,
},
["Update Phase - SendEvent + UpdatePhase"] = {
245531,
},
["Cosmetic Transform"] = {
245534,
253847,
253853,
},
["Aura de Lich"] = {
245535,
},
["Dispensar Escolta"] = {
245536,
},
["Interação com Crona OK"] = {
245539,
},
["Adaptação Vil"] = {
245542,
},
["Pedestal GDI - Teleporte"] = {
245545,
},
["50.000 de Ouro"] = {
245547,
},
["Pedestal GDI - Ouro"] = {
245548,
},
["Interação de Fofoca"] = {
245551,
},
["[DNT] Summon a Bunch of Glowflies"] = {
245553,
},
["[DNT] Trigger Throw Meat Visual"] = {
245554,
},
["[DNT] Throw Meat Visual"] = {
245555,
},
["Open Combat 1 Exit Gate"] = {
245560,
},
["Batida Agressiva"] = {
245561,
},
["Fila para Caminhada Temporal: Templo Negro"] = {
245562,
},
["Mordida de Brincadeira"] = {
245563,
},
["Arrebentar Ribas"] = {
245564,
},
["Close Combat 1 Entry Gate"] = {
245567,
},
["Krokuun"] = {
245568,
245569,
},
["Lightforged Beacon Arrival"] = {
245570,
},
["Esmagar Outros"] = {
245576,
},
["Aura de Senhor do Medo"] = {
245577,
},
["Aura de Sátiro"] = {
245578,
},
["Aura de Deus do Caos"] = {
245579,
},
["Player Check Aura"] = {
245580,
},
["Chamas de Taeshalach"] = {
245581,
245582,
245583,
},
["Close Combat 1 Exit Gate"] = {
245589,
},
["Rasgo Energético"] = {
245591,
},
["AI Regen / Crit"] = {
245594,
264071,
281824,
284397,
292578,
292657,
292758,
292780,
295235,
295334,
296952,
297414,
430526,
},
["Pyresoul Rune Visual"] = {
245596,
},
["Canhão Ignalma"] = {
245598,
},
["Colapso Implosivo"] = {
245599,
245602,
},
["Agressão Acelerada"] = {
245600,
247750,
247760,
247902,
247904,
},
["Seta Umbrática"] = {
1237745,
1275583,
1277360,
},
["Determinação do Dragão"] = {
245604,
},
["Passiva Cronocarismático"] = {
245607,
},
["Cover Spell"] = {
245608,
250053,
250055,
250057,
250059,
254449,
255054,
255132,
256868,
282783,
282791,
283571,
283763,
},
["Broken Shore Treasure Daily [DNT]"] = {
245609,
},
["Moedas de Vento"] = {
245645,
},
["Ilha Concluída"] = {
245618,
},
["Descida da Aranha do Teto"] = {
245624,
},
["Sabre Rodopiante"] = {
245630,
246486,
},
["Cosmetic - Question Mark White"] = {
245633,
},
["Aliança da Equipe Roxa"] = {
245635,
},
["Absolvido"] = {
245637,
},
["Sequência de Shurikens"] = {
245639,
245640,
},
["Raiva do Caos"] = {
245647,
},
["Cobras Envasadas"] = {
245654,
},
["Caos Propagante"] = {
245655,
},
["Placing Tablet"] = {
245666,
245667,
245668,
245669,
245670,
},
["Sombra Escura"] = {
245687,
},
["Segurar Remo"] = {
245690,
250943,
278111,
},
["Summon Breakable Barrier 1"] = {
245695,
},
["Door Visuals"] = {
245696,
},
["Legion Assault Scenario Quest Reset [DNT]"] = {
245699,
245700,
245701,
245702,
},
["Golpe Ruinoso"] = {
246660,
246671,
254578,
254579,
},
["Direhorn Training - Vehicle Abandon"] = {
245711,
},
["Cancelar Infusões"] = {
245713,
},
["Summon Breakable Barrier 2"] = {
245714,
},
["Abrir Barreira"] = {
245716,
245717,
},
["Dump Auras"] = {
245726,
252910,
},
["Direhorn Training - Clear Quest"] = {
245733,
},
["Murchamento Sombrio"] = {
245735,
},
["Dilaceração do Caos"] = {
245736,
254583,
},
["Estiloso!"] = {
245743,
},
["Nomi Snacks Visual"] = {
245761,
},
["Essência da Mãe da Vida"] = {
245764,
253875,
},
["Colisão do Caos"] = {
245773,
},
["Interrupção Sombria"] = {
245774,
},
["Fogos de Artifício da Linha de Partida"] = {
245776,
},
["Pod Spawn Transition Cosmetic Missile"] = {
245777,
245785,
},
["Efusão Umbrática"] = {
245778,
},
["Surto de Vida"] = {
245781,
245782,
245786,
253874,
254506,
255079,
},
["Mudança Sombria"] = {
245783,
245784,
254070,
254071,
254072,
},
["Defesas Endurecidas"] = {
245788,
},
["Pod Retreat Transition Cosmetic Missile"] = {
245791,
245793,
},
["Arpão do Caos"] = {
245795,
245796,
},
["Escuridão Devastadora"] = {
245800,
245801,
245802,
348648,
348649,
1246584,
},
["Flanqueamento Umbral"] = {
245819,
245820,
245821,
245829,
245837,
247245,
247246,
},
["Sean's Test Spell"] = {
245828,
},
["Poder do Loa Sapo"] = {
245831,
245832,
265126,
265128,
},
["Broken Shore Nether Portal onDeath [DNT]"] = {
245834,
245846,
},
["Imunidade a Flanqueamento Umbral"] = {
245840,
},
["Contador de Tiques"] = {
245845,
},
["Cancel Ticker Timer"] = {
245847,
},
["Launch Emerald Dragonshrine Quest"] = {
245850,
},
["Quest Launch: Fangcaller Sk'eth"] = {
245867,
},
["Destroços da Libação"] = {
245876,
245878,
},
["Estouro Devastador"] = {
245879,
248395,
252097,
},
["Planetary Shift"] = {
245881,
245887,
},
["Ataque Eletrocutante"] = {
245884,
},
["The Libation's Landing - Abandon"] = {
245893,
},
["Canalização Vil Omni"] = {
245899,
248706,
},
["Exército Espectral de Norgannon"] = {
245904,
},
["Salto no Ponto"] = {
245925,
245929,
245974,
245976,
},
["Ataque Grandioso"] = {
245932,
245986,
},
["Determinação de Kruul"] = {
245941,
},
["Paraquedas Meia-boca"] = {
245942,
245943,
},
["Broken Shore Nether Portal Daily [DNT]"] = {
245944,
},
["Descompressão Rápida"] = {
245946,
245950,
245954,
},
["World Boss Damage Reduction"] = {
245948,
},
["Descenso Imprudente"] = {
245952,
},
["Teleport Disconnected Highmountain Scenario Player"] = {
245959,
},
["[DNT] General Trigger 1 If Quest Complete"] = {
245961,
},
["Red Dragonshrine Gossip Complete"] = {
245962,
},
["Black Dragonshrine Gossip Complete"] = {
245963,
},
["Green Dragonshrine Gossip Complete"] = {
245964,
},
["Blue Dragonshrine Gossip Complete"] = {
245965,
},
["Dissipar Ilusão"] = {
245966,
312596,
312616,
312701,
312716,
315737,
},
["Prancha Capenga"] = {
245968,
279979,
279980,
279982,
279985,
},
["Xícara de Água"] = {
245972,
},
["Duas Xícaras de Água"] = {
245975,
},
["Corredores Diretos"] = {
245979,
245980,
1279528,
},
["Hunted Phase Aura"] = {
245982,
},
["Mortalha Negra"] = {
260237,
},
["Deflexão de Orbe Arcano"] = {
246005,
},
["Vindo da Vileza"] = {
246009,
},
["Arcane Orb Volleyball 1"] = {
246010,
},
["Arcane Orb Volleyball 2"] = {
246011,
},
["Remoção da Mortalha Umbrática"] = {
246013,
},
["Evocar Saque Capturado"] = {
246015,
},
["Captured Loot Visual"] = {
246017,
246018,
246020,
},
["Cosmetic Feign Death"] = {
246019,
325988,
468172,
},
["8.0 Town Crier - Bell and Scroll"] = {
246022,
},
["Training Course - Ping Devilsaur"] = {
246024,
},
["Direhorn Combat Training - Immunity"] = {
246028,
},
["Matriz Cristalina"] = {
246031,
},
["Runa Espiritual"] = {
246033,
},
["[DNT] General Trigger 99"] = {
246040,
262416,
1244115,
},
["Generic - Instakill Self - Bloody"] = {
246041,
},
["Kill Credit Speak to Romuul"] = {
246044,
},
["Kill Credit Vindicator's Stone History"] = {
246045,
},
["Consumo de Essência"] = {
246047,
247784,
},
["Eredar Spirit Death State"] = {
246059,
},
["Bolsa do Brigão - Splat"] = {
246061,
},
["Bolsa do Brigão - O Urso e a Bela Dama"] = {
246064,
},
["Vida Selvagem Brutal"] = {
246066,
},
["Bolsa do Brigão - Grande Caboom"] = {
246067,
},
["Bolsa do Brigão - Ty'thar"] = {
246068,
},
["Fogos de Artifício do Portão da Corrida"] = {
246069,
1279765,
},
["Fogos de Artifício da Linha de Chegada"] = {
246070,
},
["Bolsa do Brigão - Bocafiada"] = {
246071,
},
["Armação da Artilharia"] = {
246076,
},
["Evocar Artilharia"] = {
246078,
272111,
},
["Bolsa do Brigão - Vô Pé-de-pano"] = {
246080,
},
["Bolsa do Brigão - Meca-Bruce"] = {
246099,
},
["Bolsa do Brigão - Pinguinho e Pingota"] = {
246100,
},
["Reverse Ride ARTILLERY SPECIAL"] = {
246101,
},
["Montar na Artilharia"] = {
246102,
},
["Bolsa do Brigão - Ro-Shambo"] = {
246104,
},
["Bolsa do Brigão - Blingtron 3000"] = {
246106,
},
["Felslate Anchor - Cancel Aura"] = {
246107,
},
["Bolsa do Brigão - Mingo Cavaterra"] = {
246108,
},
["Segurar Buquê"] = {
246112,
},
["Naga Credit Dummy"] = {
246114,
},
["Raiva Bestial"] = {
246116,
},
["Bolsa do Brigão - Herói Cego"] = {
246119,
},
["Item - Hunter T20 Beast Mastery 2P Bonus Driver"] = {
246126,
},
["Redemoinho Mortífero"] = {
246127,
},
["Raio de Deus"] = {
246130,
},
["Encolher"] = {
246131,
246132,
246675,
259281,
259291,
282428,
287342,
287357,
290128,
291440,
292494,
294230,
296396,
296400,
296401,
362492,
365352,
420646,
443980,
1214828,
1228091,
1279194,
1292567,
1292568,
},
["Palma da Anulação"] = {
246133,
246135,
259982,
},
["Beam Down"] = {
246141,
246866,
},
["Cover Spell - Delay Event"] = {
246142,
},
["Kill Credit - Event"] = {
246143,
},
["Cluster Bomb"] = {
246144,
},
["Abrigando"] = {
246145,
},
["Enxame de Morcevil"] = {
246160,
},
["Olhar da Destruição"] = {
246171,
},
["Poder de Argus"] = {
246172,
},
["Ira Torpe"] = {
246173,
},
["Cristal Descontrolado"] = {
246174,
246184,
},
["Fel Eruption Channel"] = {
246176,
},
["Teleporte para o Trono da Rainha Azshara"] = {
246178,
},
["Ping Artillery - Cluster"] = {
246181,
},
["Descontrolado"] = {
246185,
246897,
246965,
254391,
466093,
467542,
472990,
1216193,
1217752,
1217756,
},
["Visões do Presa de Ouro"] = {
246186,
},
["Fel Dissolve In"] = {
246187,
},
["Teleporte para Kil'jaeden"] = {
246189,
},
["Ceifador do Acorde da Morte"] = {
246191,
},
["Ping Artillery - AP"] = {
246200,
},
["Cápsula Potencializada com Azerita"] = {
246203,
},
["Bolsa do Brigão - Clanque"] = {
246212,
},
["Barragem Sagrada"] = {
246214,
246219,
246254,
},
["Eco de Apresentação"] = {
246215,
},
["Grobathan Credit Dummy"] = {
246217,
},
["Item - Mage T20 Arcane 4P Bonus"] = {
246225,
},
["Summon Water"] = {
246232,
},
["Alerta Máximo"] = {
246233,
254769,
386603,
},
["Alleria Wave Event Starter Conversation"] = {
246234,
},
["Naxxy Cosmetic"] = {
246238,
246239,
},
["Convocar a Tempestade"] = {
246243,
381305,
},
["Infernal Tower 2"] = {
246252,
},
["Lucromatizador"] = {
246255,
259503,
259504,
},
["Argus Dungeon Wave Event Portal Visual Marker"] = {
246258,
},
["Ping Artillery - Default"] = {
246259,
},
["Artillery - Switch to Seat 2"] = {
246268,
},
["Forma de Crona"] = {
246269,
},
["Maldição Eterna de Zem'lan"] = {
246270,
248425,
254366,
},
["Artillery - Switch to Seat 3"] = {
246271,
},
["Estamos Sendo Atacados!"] = {
246278,
246279,
246298,
246300,
246314,
248631,
248632,
248755,
248756,
},
["Canhões de Zeb'ahari"] = {
246285,
},
["Automati-Deck"] = {
246290,
},
["Pacote de Cards Aprimorado"] = {
246292,
},
["Montar Tabuleiro"] = {
246293,
},
["Guardar"] = {
246294,
376113,
},
["Ira Vil"] = {
246296,
246297,
},
["Jogar Partida"] = {
246308,
246343,
},
["Artilharia da Paráxis"] = {
246313,
248836,
},
["Lâmina da Negação"] = {
246317,
},
["AI Cast - Opening"] = {
246323,
},
["Força Entrópica"] = {
246324,
},
["Surto de Brumas"] = {
246328,
},
["Pés Velozes"] = {
246330,
382260,
450503,
},
["Whisper all players"] = {
246342,
},
["Morte de um Titã"] = {
246344,
},
["Vitória da Casa"] = {
246346,
},
["Vitória dos Convidados"] = {
246347,
},
["Kill Credit: Hakasi rescued"] = {
246349,
},
["Despawn All Summons & Update Auras"] = {
246352,
},
["Auto Shot"] = {
246353,
},
["Kill Credit: Mekaru rescued"] = {
246358,
},
["Kill Credit: Kinaki rescued"] = {
246359,
},
["Kill Credit: Nisha rescued"] = {
246361,
},
["Hunter's Sight (Hunter Found)"] = {
246363,
},
["Visão do Caçador"] = {
246364,
},
["Hunter's Sight (Hunter Missing)"] = {
246365,
},
["Romper Teia"] = {
246388,
328317,
},
["Sono Descarnado"] = {
246409,
},
["Pergaminho dos Eredun"] = {
246415,
},
["Perfídia do Profanador"] = {
246423,
},
["Fome de Varimatras"] = {
246424,
},
["Ativar Guarda-costas e Pedra do Vindicante"] = {
246431,
},
["Warn Players of Fragment of Despair"] = {
246435,
249905,
},
["Volcano Camera Shake - 4 sec"] = {
246439,
},
["Warn Fixated Player"] = {
246440,
},
["8.0 Wheelbarrow New Anim"] = {
246441,
},
["Ativar Atalho"] = {
246443,
},
["Spiderling Squish Aura"] = {
246448,
},
["Golpe Estalante"] = {
246450,
},
["Tique Sai"] = {
246452,
},
["Q47599 Abandon"] = {
246453,
},
["Alimentado pelo Tormento"] = {
246454,
246455,
247141,
},
["Q 47597 Abandon"] = {
246456,
},
["Máscara de Guerra Pintada à Mão"] = {
246457,
},
["Q47601 Accepted - NPC 1"] = {
246468,
},
["Q47601 Accepted - NPC 2"] = {
246469,
},
["Q47601 Accepted - NPC 3"] = {
246470,
},
["Engodo do Caos"] = {
1232918,
},
["Dump Auras - Current Complete"] = {
246477,
},
["Música"] = {
397477,
419584,
419588,
442606,
442607,
442608,
442609,
466941,
473880,
1223523,
1266760,
1285130,
},
["Q47601 Accepted - NPC 4"] = {
246480,
},
["Q47601 Accepted - NPC 5"] = {
246484,
},
["Q47601 Accepted"] = {
246485,
247967,
247969,
247970,
247971,
},
["Em Estado Versátil"] = {
246487,
},
["Hardened Shell (Red Visual)"] = {
246491,
},
["Hardened Shell (Blue Visual)"] = {
246492,
},
["Hardened Shell (Green Visual)"] = {
246493,
},
["Activate Heartwell Target"] = {
246494,
},
["Image Cosmetics"] = {
246495,
},
["Sinalizador Etéreo"] = {
246514,
},
["Destroy 7ER Inn Medium"] = {
246515,
},
["Protocolo do Apocalipse"] = {
246516,
},
["Sabotaging - Summon Horde Researcher"] = {
246517,
},
["Sabotaging - Summon Alliance Surveyor"] = {
246518,
},
["Penitente"] = {
246519,
341421,
},
["Sabotando"] = {
246520,
281102,
},
["Postura de Guarda Tortollana"] = {
246529,
},
["Mexer Pés"] = {
246546,
},
["Blindagem Férrea Pesada"] = {
246547,
},
["Grade de Defesa Eletrocinética"] = {
246548,
},
["AI Warsong Gulch - Unit Has Flag AI Need Aura"] = {
246549,
},
["Reagente de Alquimia Experimental"] = {
246553,
},
["Nocaute"] = {
246555,
282514,
471653,
},
["Adrenalina Menor"] = {
246558,
},
["Mathiaz Saudando"] = {
246565,
},
["AI Cast - Drinking"] = {
246577,
},
["Guitarrista"] = {
246583,
},
["Baixista"] = {
246584,
},
["Baterista"] = {
246585,
350657,
},
["Vocalista"] = {
246586,
},
["Skeleton Sleep On Spawn"] = {
246588,
},
["Elementos Concentrados"] = {
246594,
},
["Impacto Apocalíptico"] = {
246599,
246629,
250533,
},
["Entropic Mine Radius Cosmetic"] = {
246601,
},
["Desvanecimento Descarnado"] = {
246622,
},
["Ping Rune - Despawn"] = {
246627,
},
["Cancel All Auras"] = {
246628,
353819,
},
["Estamos Sendo Atacados de Novo!"] = {
246635,
246636,
246637,
248753,
248754,
},
["Field Evaluation - Abandon"] = {
246639,
},
["Salões Infinitos"] = {
246640,
247796,
},
["Estilhaço Negro"] = {
246653,
254619,
419936,
},
["Lá Embaixo"] = {
246642,
},
["Void Tear Visual"] = {
246643,
},
["Passe de Prisioneiro"] = {
246644,
},
["Império Sethrak"] = {
246647,
},
["Orbe Titânico"] = {
246648,
474730,
},
["Aura de Temporizador do Cenário de Crona"] = {
246650,
},
["Vileza Explosiva"] = {
249969,
},
["Explosão Titânica"] = {
246656,
},
["Garras do Caos"] = {
246669,
246672,
246673,
246684,
403358,
403360,
408448,
411236,
411242,
467908,
},
["Carregando Abobrinha"] = {
246680,
},
["Teleport Players to Argus Vindicaar on Abandon"] = {
246683,
},
["Carregando Abóbora"] = {
246693,
},
["Estouro de Saurolisco"] = {
246694,
},
["Summon Mobile Area Trigger (R to L)"] = {
246695,
},
["Carregando Cenouras"] = {
246699,
},
["Laser Field - Area Trigger Visual"] = {
246700,
},
["Carregando Nabos"] = {
246703,
},
["Evocar Escudo de Luz"] = {
246709,
248515,
},
["Aprimorar"] = {
296653,
345966,
345970,
345971,
356612,
370354,
387544,
397769,
397770,
397771,
411637,
411641,
411642,
412988,
413396,
413397,
425694,
425695,
425715,
425749,
425752,
441874,
441875,
441876,
441878,
441880,
459244,
459245,
459255,
459272,
459278,
470063,
470065,
470066,
470067,
470107,
1221089,
1221090,
1221094,
1221104,
1247097,
1247104,
1247116,
1247132,
1247133,
1257670,
1257671,
1257678,
1257679,
1271356,
1271360,
1271365,
1271368,
1271370,
1280766,
1280767,
1280768,
1280770,
1282785,
1282786,
1297712,
1297713,
1297714,
1297715,
1297716,
1309287,
1309289,
1309819,
1309821,
1309822,
1310580,
1310581,
1310585,
1310586,
},
["Mochila-foguete da Cora"] = {
246712,
247445,
},
["Estouro de Dunasa"] = {
246713,
},
["Summon Mobile Area Trigger (L to R)"] = {
246718,
},
["Blast Off! DNT"] = {
246720,
},
["Summon Mobile Area Trigger (F to B)"] = {
246721,
},
["Devolver Mochila-foguete"] = {
246727,
255387,
},
["Summon Mobile Area Trigger (B to F)"] = {
246728,
},
["Cura pra Ressaca"] = {
246730,
},
["Item - Shaman T20 Restoration 2P Bonus Dummy Crit Marker"] = {
246733,
},
["Coletando Artefato"] = {
246734,
},
["Rei Rastakhan"] = {
246736,
246737,
},
["Carregando Carne de Iaque"] = {
246738,
291074,
},
["Carregar Água"] = {
246740,
},
["South Rocks Phase"] = {
246741,
},
["North Rocks Phase"] = {
246742,
},
["East Rocks Phase"] = {
246743,
},
["West Rocks Phase"] = {
246744,
},
["Bomba Diabólica"] = {
246746,
246754,
248214,
},
["Essência Estabilizada"] = {
246747,
},
["Criticamente na Vibe"] = {
246749,
},
["Bolas da Morte Arcana"] = {
246752,
},
["Gume do Oblívio"] = {
246765,
},
["Adrenalina Bombando"] = {
246766,
},
["Erguer Rastakhan"] = {
246768,
246781,
246782,
},
["Chuva Espiritual"] = {
246771,
},
["Caos Mental"] = {
246774,
},
["Smaller Bloody Explosion"] = {
246777,
246838,
258108,
},
["Ping Start Rune"] = {
246778,
},
["Dança dos Corredores Diretos"] = {
246780,
},
["Desativar Proteções"] = {
246783,
},
["Neve Leve"] = {
246784,
281429,
},
["Door Visual"] = {
246786,
332242,
333058,
},
["Cosmetic Flies"] = {
246790,
},
["Neve Pesada"] = {
246791,
},
["Arruinador"] = {
246793,
246798,
246833,
255617,
},
["Chuva Leve"] = {
246794,
},
["Chuva Pesada"] = {
246795,
},
["Cinzas Leves"] = {
246796,
},
["Cinzas Pesadas"] = {
246797,
},
["Item - Warrior T20 Arms 2P Bonus Target Finder"] = {
246799,
},
["Local"] = {
246803,
},
["Juggle Sphere (Other, Slow)"] = {
246810,
},
["Juggle Sphere (Other, Medium)"] = {
246811,
},
["Juggle Sphere (Other, Fast)"] = {
246812,
},
["Sphere Toss (Shadow), Fast"] = {
246813,
},
["Sphere Toss (Shadow), Medium"] = {
246814,
},
["Sphere Toss (Shadow), Slow"] = {
246815,
},
["Sphere Toss (Shadow), Self"] = {
246816,
},
["Juggle Sphere (Self)"] = {
246817,
},
["Insígnias Transtemporais"] = {
246818,
},
["Scene: Out Like Flynn Jailbreak"] = {
246821,
},
["Juggle Sphere (Catch)"] = {
246823,
},
["Warfronts Prototype - Troops Spawner"] = {
246825,
},
["Resgate de Sacerdote"] = {
246842,
},
["Afogamento Espalhafatoso"] = {
246844,
},
["Capturando Local"] = {
246845,
246979,
246986,
246993,
247010,
},
["Move Alleria Area Trigger"] = {
246858,
},
["Projétil da Fissura da Onda"] = {
246859,
246860,
246861,
1262304,
1266430,
},
["Direct Runners Dance (Left Hand)"] = {
246862,
},
["Entocando-se"] = {
246863,
248962,
307349,
450155,
1277032,
1277034,
},
["Direct Runners (Left Hand)"] = {
246864,
},
["Juggle Sphere (Missed, Explosion Visual)"] = {
246873,
},
["Surgimento de Espírito Atormentado"] = {
246875,
},
["Saprish Calls in Reinforcements 01"] = {
246876,
},
["Saprish Calls in Reinforcements 02"] = {
246878,
},
["Saprish Calls in Reinforcements 03"] = {
246879,
},
["Saprish Surge"] = {
246880,
},
["Intelicraft"] = {
246882,
},
["Explosão da Muralha de Gelo"] = {
246883,
},
["Legion Ship - Large"] = {
246885,
},
["Disable Beacons"] = {
246886,
},
["Fenda Caótica"] = {
246887,
246898,
302256,
350394,
},
["Trigger Nearby Rounds"] = {
246894,
260105,
},
["Ativar Holofotes"] = {
246899,
},
["Create Ground Target"] = {
246901,
},
["Vinculação Ancestral"] = {
246902,
},
["Laceração Fumegante"] = {
246904,
289355,
},
["Channel Spotlight Ground Target"] = {
246905,
},
["Inside Rift Boundary"] = {
246906,
},
["Amaldiçoado"] = {
246908,
246932,
247182,
248423,
248917,
258625,
262911,
262912,
278677,
341770,
1283470,
1283474,
},
["Machado Calcificado"] = {
246912,
246914,
},
["Deslocamento para o Caos"] = {
246913,
},
["Fade to Black - 2 Seconds - Client Scene"] = {
246915,
},
["Dizimação Descontrolada"] = {
246919,
},
["Kevin's Test Spell"] = {
246921,
},
["Contenção do Caos"] = {
246922,
},
["Olhocraft"] = {
246924,
},
["Vinculação: Nathreza"] = {
246929,
},
["Manter Evocação: Fuga da Prisão de Filinto"] = {
246931,
},
["Evocar Guardião de Filinto"] = {
246933,
255486,
},
["Open Lock - Current Target"] = {
246934,
280003,
},
["Teleporte para a Entrada Traseira de Neltharion"] = {
246936,
246937,
},
["Wave Event - Upper Nether Gate"] = {
246953,
},
["Wave Event - Lower Nether Gate"] = {
246954,
},
["Wave Event - Lower Void Breach"] = {
246955,
},
["Wave Event - Upper Void Breach"] = {
246956,
},
["Wave Event - Ruined Overlook"] = {
246957,
},
["Wave Event - Template Foundation"] = {
246958,
},
["Teleporte de Navarrogg"] = {
246961,
},
["Aceleração Temerosa"] = {
246962,
},
["Espinhos Torpes"] = {
246966,
},
["Devorar Urok"] = {
246967,
},
["Glifo de Estilhaços Flutuantes"] = {
246972,
},
["Glifo de Estilhaços Abrasantes"] = {
246975,
},
["Warn the Tribes Kill Credit"] = {
246977,
},
["Port In do Dragão do Tempo"] = {
246980,
},
["Feridas Vis"] = {
246989,
},
["Impacto Enorme"] = {
246994,
},
["Glifo de Estilhaços Vilificados"] = {
246997,
},
["Summon TEST"] = {
247000,
},
["Explodindo"] = {
266471,
},
["Tempo Roubado"] = {
247004,
},
["A Corrida Deve Continuar!"] = {
247005,
},
["Caixa de Lembrança"] = {
247020,
247021,
247022,
247023,
247024,
247025,
},
["Aura de Fase"] = {
247030,
283937,
},
["Accept TH"] = {
247035,
247132,
249010,
249018,
249022,
249025,
249026,
249028,
249030,
249032,
249034,
249036,
249038,
249040,
249042,
249988,
250125,
253441,
253444,
253446,
253449,
253451,
253453,
253456,
253458,
253460,
253462,
253464,
253466,
253468,
253470,
253472,
253474,
253476,
253478,
253480,
253482,
253484,
253486,
253488,
253490,
253492,
263435,
263452,
263566,
263660,
263752,
263797,
264273,
264283,
265158,
265325,
265340,
265425,
266046,
267121,
268921,
269080,
269577,
270181,
270204,
270249,
270251,
270257,
270260,
270262,
270550,
270552,
270554,
270556,
286003,
},
["Complete TH"] = {
247036,
247134,
249011,
249019,
249023,
249024,
249027,
249029,
249031,
249033,
249035,
249037,
249039,
249041,
249043,
250126,
253442,
253445,
253447,
253450,
253452,
253454,
253455,
253457,
253459,
253461,
253463,
253465,
253467,
253469,
253471,
253473,
253475,
253477,
253479,
253481,
253483,
253485,
253487,
253489,
253491,
263437,
263454,
263567,
263661,
263754,
263826,
264274,
264284,
265159,
265328,
265343,
265426,
266048,
268922,
269082,
269578,
270182,
270206,
270250,
270252,
270259,
270261,
270263,
270551,
270553,
270555,
270558,
},
["Frenesi Enlouquecido"] = {
247038,
},
["Interação com Barco de Fuga"] = {
247045,
},
["Ghost State V2 (Purple)"] = {
247046,
},
["Carregando Bomba"] = {
247050,
},
["Armando Bomba"] = {
247056,
},
["Reverse Cast Threat"] = {
247058,
},
["Destrancar"] = {
287476,
291577,
302870,
322097,
336558,
345400,
352846,
357366,
1302385,
},
["Entrar na Fissura"] = {
247069,
},
["Mod Scale 50%"] = {
247070,
},
["Me Pegue!"] = {
247072,
247080,
},
["Cuspir Goblin"] = {
247081,
},
["Chromie - Player Periodic Aura"] = {
247086,
},
["Teleporte para a Fissura"] = {
247087,
247213,
247232,
},
["Dragon Crash Passive"] = {
247089,
247090,
},
["Accelerated Aggression Passive"] = {
247092,
},
["Dragon's Determination Passive"] = {
247093,
},
["Fortuitidade"] = {
247094,
247689,
},
["Teleporte da Fissura"] = {
247095,
247203,
247234,
},
["Rapid Recovery Passive"] = {
247096,
247097,
},
["Chrono Charisma Passive"] = {
247099,
},
["Insight Passive"] = {
247101,
},
["Passiva de Parar o Tempo"] = {
247102,
247103,
},
["Acceleration Passive"] = {
247104,
247105,
},
["Manipulate Time Passive"] = {
247107,
},
["Evocar Carne de Iaque"] = {
247109,
},
["Blessing of the Bronze Dragonflight Passive"] = {
247111,
},
["Tempo Parado"] = {
247125,
248586,
},
["Manipular o Tempo"] = {
247128,
},
["Provisionamento em Azeroth"] = {
247129,
},
["Create Crystal + Kill Credit"] = {
247137,
},
["Em Comunhão"] = {
247139,
},
["Primeiríssimo Estilhaço de Tempo Concluído"] = {
247144,
},
["Revelação da Alma"] = {
247148,
},
["Ambient Scene - Frog Lair"] = {
247150,
},
["Queimar Bandeira"] = {
247156,
},
["Jobber Kill Credit"] = {
247160,
},
["Anchoring Crystal Kill Credit"] = {
247161,
},
["Dissolver Cadáver"] = {
247163,
265640,
},
["Rift Closing Conversation"] = {
247164,
},
["Exit Camera Shake Periodic"] = {
247165,
247166,
},
["Cosmetic Rift Closing Missile"] = {
247168,
},
["Spotlight Ground Bunny"] = {
247170,
},
["Martelo Colocado"] = {
247171,
},
["Lágrimas Colocadas"] = {
247172,
},
["Pedramar Colocada"] = {
247173,
},
["Segurar Utensílios"] = {
247184,
247185,
},
["8.0 Blowdart Anim Replacement"] = {
247187,
},
["Retomando Shalamayne"] = {
247188,
},
["Ataque de Kil'jaeden"] = {
247190,
},
["Sobrevivência em Kalimdor"] = {
247191,
},
["Abrindo a Tumba"] = {
247192,
},
["Poção do Crescimento Monstruoso"] = {
247193,
},
["Confrontando o Enganador"] = {
247194,
},
["Mestre de Poções"] = {
247198,
},
["Saída de Hanzabu"] = {
247199,
},
["Remover Saída de Hanzabu"] = {
247200,
},
["Sobrecarga de Armadilhas"] = {
247206,
},
["Aimed Shot"] = {
247208,
},
["Caminhar por Kalimdor com a Mãe Terra"] = {
247212,
},
["Blood Troll Army Scene"] = {
247216,
},
["Golpe Enraivecido"] = {
247218,
1251714,
},
["Mente Vazia"] = {
247226,
},
["A Campanha em Azeroth"] = {
247227,
},
["Getaway Boat Conversation 01"] = {
247230,
},
["Nave Batedora da Legião"] = {
247233,
250380,
},
["Avistado pela Legião"] = {
247235,
},
["Achievement Summon"] = {
247238,
},
["Fera Atroz: Rã"] = {
247242,
},
["Perto de Acampamento"] = {
247243,
247906,
},
["Ponto de Pressão"] = {
247255,
337482,
393053,
},
["Frascos Voláteis"] = {
247257,
247283,
},
["Cobertura de Chocar Ovo Mítico"] = {
247258,
},
["Evocando..."] = {
247259,
},
["[DNT] Reverse Cast Ride Seat 1 (Mutumba)"] = {
247263,
},
["De Volta ao Trabalho"] = {
247266,
247296,
247298,
247300,
248389,
248392,
248394,
248707,
248711,
248718,
256100,
257504,
259061,
},
["Passo"] = {
247268,
248454,
341581,
},
["Scene: Out Like Flynn Getaway Boat"] = {
247271,
},
["Getaway Boat Conversation 02"] = {
247275,
},
["Abrindo..."] = {
247277,
257819,
311691,
311692,
311716,
},
["Miniboss Kill Credit"] = {
247278,
},
["Estapear"] = {
247280,
},
["Warn Players of Missed Unchecked Rage"] = {
247281,
},
["Evocar Turalyon"] = {
247282,
},
["Golpe de Emboscador"] = {
247284,
},
["Manter Evocação"] = {
247287,
284103,
307986,
307991,
307993,
307995,
307997,
307999,
317523,
439074,
},
["Traseiro"] = {
247291,
},
["Lodo Rastejante"] = {
247292,
247306,
},
["Summon Kimbul Visual"] = {
247293,
247304,
},
["Crânio Coberto de Gosma"] = {
247294,
},
["Faca Coberta de Gosma"] = {
247301,
},
["Osso Coberto de Gosma"] = {
247302,
},
["Mojo Ancestral"] = {
247309,
},
["Vunanju Summon Visual"] = {
247311,
},
["Kill Credit Search Arcatraz"] = {
247313,
},
["Absorção de Dano Evitável"] = {
247317,
},
["Orbe Vermelho"] = {
247321,
},
["Orbe Azul"] = {
247322,
},
["Orbe Amarelo"] = {
247323,
},
["Orbe Roxo"] = {
247324,
},
["Orbe Verde"] = {
247326,
},
["Meio-galope"] = {
247327,
248455,
},
["Feras Amaldiçoadas"] = {
247328,
},
["Runa Azul"] = {
247331,
},
["Runa Vermelha"] = {
247333,
},
["Runa Amarela"] = {
247334,
},
["Runa Roxa"] = {
247335,
},
["Runa Verde"] = {
247336,
},
["Red Orb Phase"] = {
247338,
},
["Blue Orb Phase"] = {
247339,
},
["Green Orb Phase"] = {
247340,
},
["Purple Orb Phase"] = {
247341,
},
["Yellow Orb Phase"] = {
247342,
},
["Red Rune Phase"] = {
247343,
},
["Blue Rune Phase"] = {
247344,
},
["Green Rune Phase"] = {
247345,
},
["Purple Rune Phase"] = {
247346,
},
["Yellow Rune Phase"] = {
247347,
},
["Teleporte para a Sala Final"] = {
247348,
},
["Teleporte para Fora"] = {
247349,
},
["Main Room North"] = {
247350,
},
["Main Room South"] = {
247351,
},
["Main Room East"] = {
247352,
},
["Main Room West"] = {
247353,
},
["Bate Forte o Tambor"] = {
247356,
247359,
247538,
247562,
},
["Lançar Estilhaço de Tempo"] = {
247357,
247364,
247365,
247366,
},
["Teleporte: Conservatório do Arcano"] = {
247363,
},
["Granada Pulsante"] = {
247373,
247375,
247376,
247381,
247386,
247397,
247668,
248223,
},
["Selar Porta de Estase"] = {
247377,
},
["Suspiro Sonolento"] = {
247379,
247382,
},
["Infecção de Carrapatroz"] = {
247383,
},
["Granada Pulsante Potencializada"] = {
247398,
247400,
248154,
248155,
248156,
},
["Permanent Feign Death (Submerged Anim)"] = {
247399,
},
["Show Chronoportals POI"] = {
247405,
},
["Hyjal Limpo"] = {
247406,
},
["Stratholme Limpa"] = {
247407,
},
["Nascente da Eternidade Limpa"] = {
247408,
},
["Cidadela"] = {
247434,
},
["Náusea"] = {
247441,
},
["Espiral Ativa"] = {
247446,
},
["Gás da Praga"] = {
247450,
247569,
249013,
282199,
282242,
282614,
},
["Chapéu do Capitão"] = {
247462,
},
["[DNT] Summon Frog Loa for Death Ritual"] = {
247470,
},
["Roubando Chapéu"] = {
247471,
},
["Quepe de Marinheiro"] = {
247472,
},
["Abandon"] = {
247473,
256159,
339678,
},
["Retornar aos Sapos"] = {
247475,
247478,
247482,
},
["Complete"] = {
247476,
},
["Xenedar"] = {
247479,
},
["Disputando"] = {
247481,
},
["Cerveja Olho de Tigre"] = {
247483,
248643,
248646,
248689,
1261703,
1261724,
1261844,
1261849,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Loot - Boss 01"] = {
247484,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Loot - Boss 02"] = {
247485,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Loot - Boss 03"] = {
247486,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Loot - Boss 04"] = {
247487,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Prompt - Boss 01"] = {
247488,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Prompt - Boss 02"] = {
247489,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Prompt - Boss 03"] = {
247490,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Prompt - Boss 04"] = {
247491,
},
["Plantar"] = {
259857,
259859,
259861,
337577,
340814,
341124,
345428,
345433,
345684,
430934,
},
["Enviar Ping para Jogador"] = {
247496,
317232,
},
["Eliminar Ameaça"] = {
247500,
248097,
267725,
395114,
},
["Eliminar Minha Ameaça"] = {
247501,
247504,
354207,
},
["Colocando Incenso"] = {
261418,
267183,
},
["Preparar Morteiro"] = {
247514,
265884,
},
["Estabelecer Vínculos"] = {
247519,
},
["Livro de Evocação"] = {
247522,
},
["Dump Auras Lite"] = {
247527,
},
["Summon Taelia Guardian"] = {
247528,
},
["Maintain Summon: Taelia Hub Tour"] = {
247532,
},
["Beat Da Drums - Drum Beat"] = {
247539,
},
["Elfo Caótico"] = {
247541,
},
["Casca Emaranhante"] = {
247543,
},
["Visão de Rastakhan"] = {
247545,
},
["Ativando Totens"] = {
247581,
247789,
247790,
},
["Hub Tour Conversation 01"] = {
247583,
},
["Procurar por Mineradores"] = {
247606,
},
["Debug Wave Portal Teleport"] = {
247626,
},
["Eredar Spirit Death State (Large)"] = {
247636,
},
["Ferry Dock Objective Complete"] = {
247639,
},
["Disfarce de Grimpagris"] = {
266248,
266466,
},
["Sombra de Azeroth"] = {
247647,
},
["Subjugar e Capturar"] = {
247651,
},
["Hub Tour Conversation 02"] = {
247652,
},
["Força Letal"] = {
247653,
355479,
},
["Criar Portal da Legião"] = {
247654,
},
["Hub Tour Conversation 03"] = {
247655,
},
["Canibalismo de Troll Sangrento"] = {
247656,
},
["General Trigger 1 to Spider"] = {
247660,
},
["Charred Boulder Spawn"] = {
247661,
},
["Hub Tour Conversation 00"] = {
247663,
},
["Tocar Música"] = {
247666,
291152,
291157,
291158,
291159,
291160,
291161,
308656,
},
["Terminar Música"] = {
247667,
},
["Hub Tour Conversation Ferry"] = {
247669,
},
["Create Rift Foozle"] = {
247670,
},
["Rift Completion Tracking"] = {
247671,
},
["Aprimorar Fissura Mambembe"] = {
247672,
},
["Troll Sangrento Comendo Osso"] = {
247682,
},
["Continuidade de Lembrança"] = {
247692,
247693,
},
["Pedra do Alquimista Astral"] = {
247697,
},
["Impactos Carregados"] = {
247704,
247707,
247711,
247727,
248254,
248968,
257197,
},
["Por Cima do Ombro"] = {
247705,
273994,
},
["Client Scene"] = {
247706,
250914,
255921,
255979,
257835,
260407,
261530,
261637,
261852,
261853,
262196,
268649,
268650,
268732,
271136,
271528,
271529,
274083,
274084,
278754,
281026,
281694,
281963,
290404,
398147,
398148,
},
["Peitoral Empirítico"] = {
248870,
},
["Crystal State"] = {
247715,
},
["Gravitational Reduction Slippers - Jump"] = {
247719,
247720,
247721,
247722,
247723,
247724,
247725,
247726,
247728,
247729,
},
["Aura do Devoto"] = {
247735,
},
["Bênção do Devoto"] = {
247736,
},
["Criar Apanhador de Pesadelos"] = {
247738,
},
["Aura de Escala dos Mobs do Vale Alterac"] = {
247743,
},
["Arrive in Andorhal Conversation B"] = {
247747,
},
["Bank Objective Complete"] = {
247748,
},
["Hub Tour Conversation Bank"] = {
247749,
},
["Flight Master Objective Complete"] = {
247752,
},
["Hub Tour Conversation Flight Master"] = {
247753,
},
["Corrida por Gnomeregan"] = {
247759,
247768,
},
["Cronocarismático"] = {
247769,
247770,
},
["Presença Remanescente"] = {
247787,
},
["Éter Perene"] = {
247788,
},
["Soltar Demossauro"] = {
247794,
},
["Frog Talk 1"] = {
247797,
},
["Absorb Avoidable Damage (Raid)"] = {
247798,
},
["Cancel Absorb Avoidable Damage (Raid)"] = {
247799,
},
["Frog Talk 2"] = {
247806,
},
["Conversa de Sapo Concluída"] = {
247810,
},
["Shoak Apunhalado"] = {
247811,
},
["Glória-astral"] = {
247812,
247813,
247814,
247827,
},
["Técnica de Herborismo: Glória-astral (Grau 1)"] = {
247815,
},
["Técnica de Herborismo: Glória-astral (Grau 2)"] = {
247817,
},
["Técnica de Herborismo: Glória-astral (Grau 3)"] = {
247818,
},
["Vibração da Multidão"] = {
247821,
},
["Enter Tavern Objective Complete"] = {
247828,
},
["Evoca um Guardião da Fissura Superior"] = {
247831,
},
["Astral Glory - Heal Effect"] = {
247833,
},
["Argus Dungeon Portal Visual"] = {
247840,
},
["Couro Bestial"] = {
247842,
247843,
247844,
},
["Técnica de Esfolamento: Couro Bestial (Grau 1)"] = {
247845,
},
["Técnica de Esfolamento: Couro Bestial (Grau 2)"] = {
247846,
},
["Técnica de Esfolamento: Couro Bestial (Grau 3)"] = {
247847,
},
["Depósito de Empirita"] = {
247848,
247849,
247850,
},
["Estrato de Empirita"] = {
247851,
247852,
247853,
},
["Técnica de mineração: Depósito de Empirita"] = {
247854,
247855,
247856,
},
["Técnica de mineração: Estrato de Empirita"] = {
247857,
247858,
247859,
},
["Warrior Skyjumped"] = {
247860,
},
["Receita: Trituração em Massa de Glória-astral"] = {
247862,
},
["Cosmetic Blood Channel"] = {
247863,
},
["Tortura Sangrenta"] = {
247864,
},
["Set Health % (Uses Override Points) (No Health Regen)"] = {
247866,
},
["Check for Unbound Rifts/Cast Dark Torrent"] = {
247870,
},
["Examinando..."] = {
247874,
251293,
263729,
303574,
371783,
429832,
},
["Armadilha para Caranguejo"] = {
247882,
},
["Rompimento do Caos"] = {
247878,
},
["Energizar Familiar"] = {
247879,
},
["Capturar Ponto"] = {
247883,
247884,
},
["Teleporte para o Santuário Dragônico Obsidiano"] = {
247885,
},
["Teleporte para o Santuário Dragônico Lazúli"] = {
247887,
},
["Liberando"] = {
247890,
440460,
470913,
1257538,
1287193,
},
["Dança das Brumas"] = {
247891,
},
["Hub Tour Conversation Inn"] = {
247894,
},
["Summon Kaja"] = {
247900,
256629,
258379,
},
["Evocar Caos Minguantes"] = {
247909,
},
["Islands Health And Damage Increase"] = {
247910,
},
["Proteger Evocador"] = {
247919,
},
["Lura Phase Picker"] = {
247920,
},
["Play Scene - Goroth Intro"] = {
247931,
},
["Destinos de Aventura em Kalimdor"] = {
247933,
},
["Guia de Viagem dos Reinos do Leste"] = {
247936,
},
["Cena de Dizimação do Caos"] = {
247942,
},
["Teleporte de Fissura"] = {
247950,
247951,
250466,
251594,
251595,
251674,
251675,
251676,
251677,
251678,
255190,
255214,
255215,
255216,
255217,
255218,
},
["Canibalismo de Jal'aya"] = {
247952,
},
["Fio Explosivo"] = {
247955,
248237,
},
["Aceitar"] = {
247958,
253289,
287861,
290380,
290381,
290383,
290385,
290387,
290389,
306519,
395768,
395773,
395775,
395776,
395777,
395778,
395779,
395780,
397890,
397894,
397902,
397905,
424007,
424011,
424017,
424021,
},
["Lightforged Dissolve In"] = {
247963,
},
["Puxar Objeto"] = {
247965,
},
["Q47601 - Newt maintain"] = {
247968,
},
["Ping Area"] = {
247972,
253944,
254142,
254145,
256030,
256601,
265155,
},
["Cancel Summon"] = {
247973,
247974,
247975,
247976,
247977,
},
["Escolha: Taurens Altamonteses"] = {
247978,
},
["Escolha: Filhos da Noite"] = {
247980,
},
["Conversation: Randall Moves"] = {
247981,
},
["Escolher Aliado"] = {
247982,
251726,
},
["Kill Credit: Warguard Rakera"] = {
247986,
248498,
},
["Lightforged Beacon Departure"] = {
247987,
},
["Aqui, Porquinho"] = {
247991,
},
["Chromie Leash/Teleporter"] = {
248024,
},
["Aptidão com Esfera Verdejante"] = {
248026,
},
["Tortaka Spirit Aura"] = {
248038,
},
["Protocolo de Expurgação"] = {
248048,
258020,
354742,
456948,
456952,
456986,
},
["Divisão de Essência"] = {
248049,
248232,
},
["War-Adept Essence Visual"] = {
248052,
},
["Casca Ígnea"] = {
248053,
},
["Bênção de Pa'kul"] = {
248054,
},
["Avanço Sombrio"] = {
248055,
248059,
254600,
},
["8.0 Wheelbarrow New Anim (Vehicle)"] = {
248056,
},
["Pistola do Filinto"] = {
248062,
248082,
248115,
274574,
420178,
420187,
},
["Bênção de Torcali"] = {
248063,
},
["Rifts Exit Point Storage"] = {
248064,
},
["Impacto de Estilhaço Potencializado"] = {
248076,
248077,
248079,
248080,
248309,
},
["Desativar Nascente do Coração"] = {
248078,
},
["Ofidioglossia"] = {
248085,
},
["Bênção de Gonk"] = {
248086,
},
["Celeridade dos Correventos"] = {
248088,
},
["Manto do Predador Oculto"] = {
248212,
},
["Barrel Visual"] = {
248090,
},
["Rei do Fosso"] = {
248092,
},
["Evocação Etérea"] = {
248093,
},
["Evocar Tenente Corpo a Corpo"] = {
248095,
},
["Summon Caster Lieutenant"] = {
248096,
},
["Fragmentos Estilhaçados de Sindragosa"] = {
248176,
},
["Expurgo do Inquisidor Escarlate"] = {
248289,
},
["Bravura da Horda"] = {
248104,
},
["A Coroa Vazia"] = {
248201,
},
["Send Event Delay"] = {
248108,
},
["O Primeiro dos Mortos"] = {
248210,
},
["Gritadores da Morte"] = {
248119,
},
["Ritual de Dissipação"] = {
248123,
248125,
},
["Protegido com Runas"] = {
248127,
},
["Resto Escurecido"] = {
248128,
248129,
},
["ANIM TEST"] = {
248131,
248991,
248992,
248993,
},
["Stir Anim Test"] = {
248132,
},
["Impacto Estígio"] = {
331689,
356206,
356207,
},
["Sharpen Anim Test"] = {
248138,
},
["Pour Anim Test"] = {
248140,
},
["Fixar ao Chão"] = {
248141,
},
["Olho do Tornado"] = {
248142,
248145,
},
["Near Wave Event Aura"] = {
248143,
},
["Wave Marker Aura Tall"] = {
248144,
},
["Testemunhando"] = {
248160,
249810,
249916,
255198,
275581,
276103,
276106,
276107,
},
["Montar Rezan"] = {
248162,
},
["Soltar Rezan"] = {
248164,
272998,
},
["Cone da Morte"] = {
364644,
},
["Névoa Mortal"] = {
266981,
},
["Açougueiro Dracopresa"] = {
248172,
},
["Raiva da Serpe Gélida"] = {
248177,
},
["Berserk Valarjar"] = {
248179,
},
["Rezan"] = {
248180,
},
["Activate Vindicaar Target"] = {
248188,
},
["Conversation with Rezan and Rastakhan"] = {
248189,
},
["Ilhas"] = {
259547,
286094,
286491,
298511,
},
["Credit - fetish interact"] = {
248192,
},
["Pergaminho do Inferno"] = {
253210,
},
["Mochilas Voadoras"] = {
248194,
248995,
},
["Aura de Corte de Distância de Kil'jaeden"] = {
248197,
},
["Tumba de Sargeras - Espírito de Netrezaar - 2"] = {
248202,
},
["Música Dance"] = {
248203,
248207,
},
["Perto de Porto"] = {
248204,
},
["Reencontro"] = {
248205,
},
["Tumba de Sargeras - Espírito de Netrezaar"] = {
248206,
},
["Conversation: Reunited"] = {
248213,
},
["Update Phase Shift Zone Aura"] = {
248216,
452571,
},
["Pergaminho da Orientação"] = {
248217,
256812,
},
["Trilha-guia Tortollana"] = {
248220,
},
["Reação Sombria"] = {
248221,
},
["Plataforma de Salto"] = {
248222,
361924,
361925,
378306,
378390,
386209,
386213,
388481,
1239212,
},
["PH - Teleport to Foundry"] = {
248234,
248235,
},
["Estouro de Lodo"] = {
248236,
},
["Bruma do Charco"] = {
248243,
},
["Escolher Julgamento da Luz"] = {
248244,
},
["Ganhou Ponto"] = {
248246,
},
["Perdeu Ponto"] = {
248247,
},
["Pouso Infernal"] = {
248250,
255472,
},
["General Trigger 22 to Self"] = {
248258,
},
["Águas do Afogamento"] = {
248270,
},
["Evocar Mecatraje Forjado a Luz"] = {
248272,
248273,
255492,
},
["A Dama de Alabastro"] = {
335928,
},
["Kin'garoth Energize Periodic"] = {
248303,
248316,
},
["Evocação Selvagem"] = {
248304,
254592,
281218,
401131,
},
["Evocar Corta-céu"] = {
248306,
},
["Evocar Espreitador Dimensional"] = {
248307,
467807,
1242534,
},
["Destruir Ovos"] = {
248310,
},
["Explosão do Fungo Exuberante"] = {
248318,
},
["Consume Energy 100%"] = {
248319,
},
["Conversation - Mayor's Bulletin"] = {
248322,
},
["Credit - Farmer's Journal"] = {
248323,
},
["Credit  - Ava's Note"] = {
248324,
},
["Credit - Rancher's Letter"] = {
248325,
},
["Construir Estábulos"] = {
248331,
248337,
248341,
248378,
248379,
248380,
},
["Warfront Command Bar"] = {
248343,
},
["Carregar Cogumelo"] = {
248344,
313155,
},
["Marca do Segundo"] = {
248362,
},
["PPLP Active"] = {
248363,
},
["Rastro Vil"] = {
248365,
250151,
250170,
},
["Ferro"] = {
248366,
259942,
260801,
282542,
282546,
},
["Ruína Engolfante"] = {
248370,
},
["Lança de Naga"] = {
248371,
},
["Credit - Charm Removed"] = {
248372,
},
["Receita: Elixir de Sangue Leve"] = {
248381,
},
["Usar Apanhador de Pesadelos"] = {
248398,
},
["Receita: Lágrimas dos Naaru"] = {
248402,
},
["Receita: Pedra do Alquimista Astral"] = {
248403,
},
["Hazards: Storm Visual"] = {
248407,
},
["Armadilha Instável"] = {
248411,
248412,
248413,
254595,
254596,
254597,
},
["Charm Visual"] = {
248415,
},
["Active Charm Visual"] = {
248416,
},
["Pour Hold Anim Test"] = {
248418,
},
["Witch Circle Visual"] = {
248420,
},
["Usando o Pergaminho do Inferno..."] = {
248421,
},
["Taca Fogo Nisso!"] = {
248422,
},
["Colhendo Poder"] = {
353288,
355049,
},
["Montar em Cavalo"] = {
248426,
248440,
},
["Generic Fire Dissolve Out"] = {
248427,
},
["Credit - Eastern Effigy"] = {
248428,
},
["Credit - Southern Effigy"] = {
248429,
},
["Credit - Western Effigy"] = {
248430,
},
["Stratholme Intro Scene"] = {
248435,
},
["Pergaminho da Cura Milagrosa"] = {
248438,
},
["Astúcia do Patrulheiro"] = {
248443,
408518,
408579,
},
["Tique de Geração"] = {
248447,
},
["Cena de Intro de Andorhal"] = {
248448,
},
["Cena de Intro de Hyjal"] = {
248449,
},
["Cena de Intro da Nascente da Eternidade"] = {
248450,
},
["Open L'ura's Door Conversation"] = {
248451,
},
["Door Barrier Visual"] = {
248453,
},
["Abrir Porta na Barreira"] = {
248460,
248461,
1265989,
1270790,
},
["Credit - Lesser Effigy"] = {
248462,
},
["Guiar Xi'ra"] = {
248463,
},
["Fogos de Artifício do Penhasco do Trovão"] = {
248464,
},
["Mistress Ssin Intro"] = {
248465,
},
["Fogos de Artifício de Comemoração"] = {
248469,
1252155,
},
["Voar para o Bosque da Solidão"] = {
248470,
},
["Cosmetic - Kneel and Channel"] = {
248472,
},
["Percepção de Campo de Batalha"] = {
248473,
},
["Evocar Batedor"] = {
248474,
},
["Maldição da Morte"] = {
248476,
255674,
271231,
271919,
278242,
},
["Teleport: Death Realm (Fake)"] = {
248477,
248560,
},
["Evocar Cajado de Saprish"] = {
248480,
1266451,
},
["Visual do Cajado de Saprish"] = {
248481,
},
["Summon Jump Marker"] = {
248482,
},
["Dreadlord Spawn"] = {
248493,
},
["Golpe Amplo de Foice"] = {
248499,
342050,
342581,
},
["Céu de Deus Antigo"] = {
248514,
},
["Intrusão"] = {
248518,
},
["Talgath Appears"] = {
248520,
},
["Shadowy Illusion Visual"] = {
248524,
},
["Nadador Letal"] = {
248528,
},
["Cancel Shark Form"] = {
248530,
},
["Oferenda de Gral"] = {
248534,
},
["Teleportar para a Vindicaar"] = {
248543,
250329,
250362,
250365,
250367,
251898,
251906,
251907,
258297,
258298,
},
["A chegada"] = {
248544,
},
["Disco Voador da Legião"] = {
248550,
},
["Evocar Enganador da Cripta"] = {
248551,
},
["Teleporte: Refúgio Outonal"] = {
248554,
248561,
265251,
},
["Reverter Lançamento de Montaria de Crona"] = {
248555,
},
["Montar em Cooper"] = {
248559,
},
["Spire of Woe Trigger"] = {
248564,
},
["Kill Credit: Any Spire Dismantled"] = {
248565,
},
["Baú de Ouro"] = {
248568,
248571,
248573,
},
["Step 2 Start Conversation"] = {
248574,
},
["Warfront Cleanup"] = {
248575,
},
["Deus Antigo Chifre de Ébano vencido"] = {
248576,
249007,
},
["Step 3 Start Conversation"] = {
248577,
},
["Step 3 End Conversation"] = {
248578,
},
["Bônus 2.0 - Curandeiro - Ativar Evento de Cura"] = {
248581,
},
["Instruções: Âncora de Vilardósia"] = {
248582,
},
["Carapaça de Krubbs"] = {
248584,
},
["Instruções: Peitoral Empirítico"] = {
248589,
},
["Águas Retentoras"] = {
273276,
},
["Diagrama: Sapatilhas de Redução Gravitacional"] = {
248600,
},
["Evocar Elemental da Maré Aprisionado"] = {
248605,
272257,
278986,
},
["Procurar Vilões"] = {
248607,
248608,
248611,
267844,
},
["Holy Beam (Base to Base)"] = {
248610,
},
["Talgath Conversation"] = {
248614,
},
["Velen Flashback: Sargeras Appears to the Triumvirate"] = {
248615,
248617,
},
["Despawn Personal Phase"] = {
248618,
254370,
279110,
285750,
294169,
295156,
295611,
296680,
298541,
309824,
325979,
325980,
325993,
326578,
326591,
326592,
340029,
343583,
346996,
407400,
430781,
},
["Spin Up Personal Phase"] = {
248619,
},
["Entrar Para Matar"] = {
248621,
248622,
252095,
},
["Prece Final"] = {
248628,
},
["A Gangue Está de Volta"] = {
248630,
},
["Voar de Foguete para fora da Vastidão Partida"] = {
248633,
},
["Samalandra Prepara Foguete"] = {
248634,
},
["Revelar Foguete"] = {
248635,
},
["Q47596 Turn-in"] = {
248647,
248649,
},
["Cerveja Olho de Tigre!"] = {
248648,
},
["Diagrama: Gerador de Buraco de Minhoca: Argus"] = {
248661,
},
["Grenja Skull: Gossip Option 1"] = {
248666,
},
["Zelo da Luz"] = {
248667,
},
["TEST Ride Vehicle"] = {
248670,
},
["Grenja Skull: Gossip Option 2"] = {
248673,
},
["Evocar Ponto de Captura de Azerita"] = {
248674,
262748,
262749,
},
["Grenja Skull: Gossip Option 3"] = {
248677,
},
["Grenja Skull: Gossip Option 4"] = {
248678,
},
["Summon Cannon"] = {
248679,
},
["Volni Skull: Gossip Option 1"] = {
248680,
},
["Volni Skull: Gossip Option 2"] = {
248681,
},
["Volni Skull: Gossip Option 3"] = {
248682,
},
["Volni Skull: Gossip Option 4"] = {
248683,
},
["Man'zul Skull: Gossip Option 1"] = {
248684,
},
["Man'zul Skull: Gossip Option 2"] = {
248685,
},
["Man'zul Skull: Gossip Option 3"] = {
248686,
},
["Man'zul Skull: Gossip Option 4"] = {
248687,
},
["Ativar Azerita"] = {
248688,
305698,
},
["Talgath Encounter End"] = {
248692,
248693,
},
["Melodia do Mar"] = {
248694,
289974,
289975,
1240083,
},
["Objetivo Concluído: Tiro de Barril"] = {
248699,
},
["Montar em Burro"] = {
248703,
},
["Shoot Barrel Conversation"] = {
248704,
},
["_JKL - Behavior Tree - Apply Marker Aura - X"] = {
248723,
},
["Ecos da Ruína"] = {
248835,
},
["7.3 Argus Dungeon - Void Brute Mythic Image"] = {
248727,
},
["Barril de Peixes"] = {
248728,
},
["Chamado Queimante"] = {
248729,
},
["O Chamado da Sirena: Forçar Lançamento de Reproduzir Cena"] = {
248731,
},
["Laçar Naga"] = {
248734,
},
["The Siren's Call: Teleport 2"] = {
248738,
},
["Warn Players of Eternal Twilight"] = {
248742,
},
["Crédito de Nara Juba Agreste"] = {
248746,
},
["Crédito de Kador Canta Nuvens"] = {
248751,
},
["Desenho: Calções de Teceluma (Ranque 1)"] = {
248752,
},
["Artimanha dos Ladrões"] = {
248762,
},
["Mortalha dos Ecos Arcanos"] = {
250832,
251491,
251492,
254809,
},
["Limpeza a Vapor"] = {
248782,
},
["Lança da Ruína"] = {
248789,
},
["Lista de Desenhos: Lapidação de Argus"] = {
248792,
},
["Crédito de Aponi Crina Clara"] = {
248793,
},
["Lista de Desenhos: Coroas de Argus"] = {
248797,
},
["Lista de moldes: Couraria de Argus"] = {
248798,
},
["Impulso do Cruzado"] = {
248802,
249982,
},
["Ping Da White Shark"] = {
248805,
},
["Cortar Cebolas"] = {
248808,
250130,
},
["Evocar Níquel"] = {
248809,
},
["Permanent Feign Death (Stun, Untrackable, Force Var 0)"] = {
248811,
},
["Eligible for Personal Phase"] = {
248816,
254937,
},
["Silêncio Consumidor"] = {
248818,
},
["Cão de Caça"] = {
248828,
1319857,
},
["Spawn Event 1 Check"] = {
248834,
},
["Macaquice de Invisibilidade"] = {
248838,
283930,
},
["Spawn Clone"] = {
248840,
},
["Spawn Event 2 Check"] = {
248852,
},
["Spawn Event 3 Check"] = {
248853,
},
["Spawn Event 4 Check"] = {
248854,
},
["Maestria em Portais"] = {
248855,
},
["Sifão Mágico"] = {
248857,
250179,
},
["Água da Visão"] = {
248858,
},
["Rebites Empiríticos"] = {
248864,
},
["Cosmetic - Ball On Horn DNT"] = {
248866,
},
["Guarda-peito Empirítico"] = {
248867,
},
["Cosmetic - Flowers On Head DNT"] = {
248868,
},
["Guarda-costas Empirítico"] = {
248869,
},
["Protótipo de Sapatilhas de Redução Gravitacional"] = {
248873,
248874,
248875,
},
["Calibrando Sapatilhas"] = {
248876,
248877,
},
["Prototype Gravitational Reduction Slippers - Jump 01"] = {
248879,
},
["Prototype Gravitational Reduction Slippers - Jump 02"] = {
248880,
},
["Prototype Gravitational Reduction Slippers - Jump 03"] = {
248881,
},
["Enredado!"] = {
248883,
},
["Carregar Algibeira"] = {
248886,
},
["Transfasear"] = {
248893,
},
["Holy Fade In with Light Beam (Spawn)"] = {
248895,
},
["Teleportar para o Sinalizador de Recuo"] = {
248899,
},
["A Harsh Mistress - Clear Auras"] = {
248903,
},
["Poção de Potencialização"] = {
248905,
},
["A Harsh Mistress - Text Aura 01"] = {
248907,
},
["A Harsh Mistress - Text Aura 02"] = {
248908,
},
["Destroy Mats - Abandon - Empyrial Breastplate"] = {
248916,
},
["Tocado pela Tempestade"] = {
371581,
388935,
389544,
389592,
389608,
},
["Reproduzir Cena do Cliente"] = {
248923,
248955,
258631,
258633,
279570,
281154,
},
["Feeding Dinos DNT"] = {
248924,
},
["Teleporte de Abandonar Veículo"] = {
248935,
249937,
249939,
},
["Vodu da Liberdade"] = {
248936,
},
["Diadema Empirítico"] = {
248937,
},
["Suporte de Hessonita Empirítico"] = {
248938,
},
["Suporte de Malaquita Florida Empirítico"] = {
248939,
},
["Coroa Empirítica"] = {
248940,
},
["Destroy Mats - Abandon - Empyrial Crown"] = {
248943,
},
["Rachaduras no Chão"] = {
248946,
288423,
},
["Corpo Calcinado"] = {
248949,
},
["Horde Spawner"] = {
248950,
},
["Grant Light's Judgment Trigger"] = {
248952,
},
["Periodic"] = {
248957,
},
["Insetos que Picam"] = {
248961,
},
["Animation Test - Cauldron"] = {
248963,
},
["Estilhaçando..."] = {
248964,
313950,
},
["Abandon Scenario - Felwing Ledge"] = {
248966,
},
["Abandon Scenario - Dispersion of the Discs"] = {
248967,
},
["Abandon Scenario - Stirring in the Shadows"] = {
248969,
},
["Abandon Scenario - Throne of the Four Winds"] = {
248971,
},
["Abandon Scenario - Trial of Rage"] = {
248973,
},
["Animation Test - Sharpening Stone"] = {
248975,
},
["Animation Test - Jar Hold"] = {
248977,
},
["Quebrantado Vil"] = {
248978,
248979,
},
["Quebrantado Caótico"] = {
248980,
248981,
},
["Exército da Luz"] = {
248982,
248983,
},
["Conceder Chamado da Luz"] = {
248997,
},
["Animation Test - Troll Wheelbarrow"] = {
248998,
},
["Conceder Dispositivo Ocultador Vindicaar"] = {
249000,
},
["Conceder Sinalizador de Teleporte Vindicaar"] = {
249001,
},
["Escolher Sinalizador de Teleporte Vindicaar"] = {
249002,
},
["Escolher Mecatraje Forjado a Luz"] = {
249003,
},
["Conceder Mecatraje Forjado a Luz"] = {
249004,
},
["Spawn Door"] = {
249005,
},
["Grande Mudança"] = {
249009,
},
["Criar Cebola"] = {
249012,
},
["Feedback - Burning Embers"] = {
249015,
},
["Bear Fishing"] = {
249045,
},
["Placed Kill Credit"] = {
249046,
249938,
250116,
258232,
},
["Apocalypse Blast Trigger"] = {
249048,
},
["+2 Pontos de vitória!"] = {
249049,
},
["+1 Ponto de vitória!"] = {
249050,
},
["+16 Pontos de vitória!"] = {
249051,
},
["+12 Pontos de vitória!"] = {
249052,
},
["Empowerment - Yellow"] = {
249053,
249907,
},
["Empowerment - Red"] = {
249054,
249908,
},
["Empowerment - Green"] = {
249055,
249909,
},
["Empowerment - Blue"] = {
249056,
249910,
},
["Cancel Aura and Update Phase Shift"] = {
249059,
392769,
},
["Area Trigger - On Enter Cast Spell On Area Trigger Creator (Only Own Summons)"] = {
249061,
},
["Area Trigger - On Leave Cast Spell On Area Trigger Creator (Only Own Summons)"] = {
249062,
},
["Bota pra Fora"] = {
249063,
256204,
},
["7.3 Test (Area Trigger Range Check Summons) - ELM"] = {
249064,
},
["Sapos Capturados"] = {
249076,
},
["Falar com Legalista de Zul"] = {
249083,
277176,
277177,
},
["Fera Mensageira"] = {
249092,
249093,
},
["Teleportador"] = {
249094,
1224523,
1230515,
1230526,
1230527,
1264244,
1264261,
1264267,
},
["Mod Scale +40 %"] = {
249096,
},
["Battle Suit Cosmetic Field of Fire"] = {
249099,
249100,
},
["Credit - Onion Looted"] = {
249102,
},
["Arrombando os Portões"] = {
249106,
249107,
},
["Libertar Moscas-de-sangue"] = {
249108,
250131,
},
["Administrando Peçonha"] = {
249110,
250132,
},
["Boss Fell Reaver Approach"] = {
249111,
249112,
},
["Boss Fel Reaver Defeated"] = {
249117,
},
["Drain Sapped Voidlord Cosmetic"] = {
249120,
},
["Ruína Final"] = {
249121,
467900,
},
["Boss Portal Keeper Approach"] = {
249124,
},
["Boss Portal Keeper Defeated"] = {
249125,
},
["Escudo de Doença"] = {
249129,
},
["Famished Broken Cannibalize Ooze Cosmetic"] = {
249133,
},
["Aegwynn's Ward Visual"] = {
249136,
249161,
},
["Boss Hounds Approach"] = {
249145,
249424,
},
["Boss Hounds Defeated"] = {
249147,
},
["Boss War Council Approach"] = {
249152,
},
["Boss War Council Defeated"] = {
249154,
},
["Boss Eonar Approach"] = {
249247,
},
["Fissura Ardente"] = {
249253,
249254,
},
["Fissura Vil"] = {
249265,
},
["Fissura Negra"] = {
249269,
254100,
},
["Agarrão"] = {
249274,
249721,
249812,
249813,
261509,
261512,
281472,
345955,
400672,
403009,
1295604,
1295605,
},
["Summon Demon Combatant"] = {
249280,
},
["Transformar Eonar"] = {
249296,
},
["Golpe Enlouquecido"] = {
249298,
},
["Evocar Combatente Forjado a Luz"] = {
249321,
255706,
},
["Attunement - Yellow"] = {
249323,
},
["Attunement - Red"] = {
249324,
},
["Attunement - Green"] = {
249325,
},
["Attunement - Blue"] = {
249326,
},
["Reforjando Chave da Armaria"] = {
249330,
},
["Summon Ethereal Guards"] = {
249335,
249336,
},
["Translação Planetária"] = {
249347,
},
["Velocidade de Cruzeiro"] = {
249352,
},
["Modo Aparição"] = {
249359,
249362,
},
["Summon Skeletons"] = {
249363,
},
["Enfaixando..."] = {
249366,
},
["Boss Eonar Saved"] = {
249373,
},
["Baú de Suprimentos de Guerra"] = {
249376,
249378,
},
["Cosmetic Heal Channel"] = {
249402,
},
["Desgraça"] = {
249425,
249429,
249430,
249453,
428522,
434635,
434636,
},
["Visuais de Porta"] = {
249432,
},
["Wing 01 Cleared"] = {
249441,
249674,
},
["Partida da Vindicaar"] = {
249454,
},
["Chegada da Vindicaar"] = {
249456,
},
["Fragment Cosmetic Cover"] = {
249470,
},
["Todo o Leme a Bombordo!"] = {
249489,
},
["Todo o Leme a Estibordo!"] = {
249490,
},
["Velocidade Máxima à Frente!"] = {
249491,
},
["Kul Tiran Corvette"] = {
249498,
},
["Generic - Town Advert - Socialize with passerby (target self)"] = {
249526,
},
["Demolido"] = {
249535,
356039,
},
["Motores"] = {
249536,
},
["Corrida Impactante"] = {
249544,
},
["Canhões de Bombordo, Disparar!"] = {
249592,
},
["Canhões a Estibordo, Disparar!"] = {
249594,
},
["Vento Favorável"] = {
249597,
308200,
374154,
375556,
378105,
},
["Generic - Town NPC - Worker - Push Need - Carry Load to Drop Point, Self"] = {
249650,
},
["Selo da Armaria"] = {
249655,
},
["Abrir a Armaria"] = {
249656,
},
["Dizimação Reveberante"] = {
249680,
249686,
},
["Generic - Town NPC - Worker - Remove Need - Carry Load to Drop Point, Self"] = {
249683,
},
["Começar Partida"] = {
249685,
249862,
253671,
253672,
},
["Trocar Assento"] = {
249695,
},
["Cortando Comida"] = {
249697,
},
["Reiniciar Facção"] = {
249708,
253674,
260915,
},
["Boss Bounty Hunter Approach"] = {
249794,
},
["Boss Engineer Approach"] = {
249802,
},
["Commander Atalaa Killed"] = {
249805,
},
["Boss Engineer Defeated"] = {
249807,
},
["Attack Aura"] = {
249865,
},
["Vencedor"] = {
249868,
255320,
255335,
369809,
369810,
412514,
},
["Micronax"] = {
249889,
},
["Garras Calcinantes"] = {
249875,
},
["Onda Virulenta"] = {
249880,
249881,
},
["Foco de Micronax"] = {
249888,
},
["Retribuição Sagrada"] = {
249897,
250366,
254521,
254523,
},
["Holy Retribution Cosmetic"] = {
249898,
249899,
},
["Summon Breakable Barrier 3"] = {
249906,
},
["Training Course - Ping Controller"] = {
249911,
},
["Gerar Porta"] = {
249915,
249950,
},
["Aprimoramento de Armas"] = {
249920,
},
["Vazamento Vil"] = {
249922,
},
["Máscara de Mandingueiro"] = {
249925,
},
["Crialma"] = {
249926,
},
["Dissolução de Saída"] = {
249944,
262165,
},
["Start the Shadowguard Assault Conversation"] = {
249945,
},
["Destruir a Muralha, Começar o Ataque"] = {
249952,
},
["Obliterum Primevo"] = {
249954,
249956,
249957,
249958,
249959,
249960,
249961,
249962,
249964,
249965,
249966,
},
["Evocar Andarilho Imaterial Após Chefe 2"] = {
249955,
},
["Locus Walker Takes the Staff Pt 1 Conversation"] = {
249963,
},
["Despawn Saprish's Staff"] = {
249967,
},
["Arma Sagrada"] = {
249976,
},
["Céu Fulgurante"] = {
249984,
270758,
},
["Sem Resíduo de Azerita"] = {
249986,
},
["Alleria Initial Conversation"] = {
249987,
},
["Poder dos Loas"] = {
1314933,
},
["Ejeção Sombria"] = {
249994,
},
["Velocidade Absurda"] = {
249998,
},
["Leeching Power Step 02 Convo"] = {
249999,
},
["Alleria Describes L'ura Conversation"] = {
250011,
},
["Ecos de Shadra"] = {
250020,
256116,
257066,
257074,
257291,
258611,
263092,
263094,
},
["Leeching Power Intro Convo"] = {
250014,
},
["Leeching Power Step 03 Convo"] = {
250015,
},
["Leeching Power Step Outro Convo"] = {
250016,
},
["Start Final Argus Dungeon Scene (No Cutscene)"] = {
250018,
},
["Alleria Transforms Conversation (No Cutscene)"] = {
250019,
},
["Start Final Argus Dungeon Scene (With Cutscene)"] = {
250021,
},
["Alleria Transforms Conversation (With Cutscene) Pt 1"] = {
250024,
},
["Alleria Transforms Conversation (With Cutscene) Pt 2"] = {
250025,
},
["Flame Conversation"] = {
250026,
},
["Forma de Alleria do Caos"] = {
250027,
},
["Determinar Fim da Masmorra de Argus"] = {
250029,
},
["Drenando Sangue"] = {
250031,
},
["VT"] = {
250035,
},
["ADRPVT Ended"] = {
250038,
},
["Defesa? Que defesa?"] = {
250044,
},
["Create Etching"] = {
250052,
250054,
250056,
250058,
},
["Ativar Estacionário"] = {
250061,
},
["Desativar Estacionário"] = {
250062,
},
["Pergaminho da Orientação de Kajosh"] = {
250082,
},
["Credit - Lucille Waycrest"] = {
250087,
},
["Carga Explosiva"] = {
250090,
271451,
329598,
469375,
469384,
470047,
470049,
470158,
},
["Ping Reade"] = {
250098,
},
["Conversation - Area Secured"] = {
250099,
},
["Vigilante Ativado"] = {
250100,
},
["Meneio Esquelético"] = {
250102,
},
["Credit - Villager 01 Questioned"] = {
250105,
},
["Credit - Villager 02 Questioned"] = {
250106,
},
["Credit - Villager 03 Questioned"] = {
250107,
},
["Credit - Villager 04 Questioned"] = {
250108,
},
["Credit - Villager 05 Questioned"] = {
250109,
},
["Credit - Villager Questioned"] = {
250110,
},
["Lo'gwush, o Valente"] = {
250115,
},
["Impacto do Decolar!"] = {
250117,
},
["Ping Lucille"] = {
250118,
},
["Tell Rebecca to Move to Loc C"] = {
250119,
},
["Hunter's Mark"] = {
250124,
},
["Toque de Krag'wa"] = {
259947,
},
["Dissipar Toque de Krag'wa"] = {
250134,
},
["Vulnerable"] = {
250137,
},
["Passos Imundos"] = {
314361,
314364,
},
["Granada de Azerita"] = {
250141,
258672,
274680,
},
["Runa Vantus: Aggramar"] = {
250143,
250144,
},
["Runa Vantus: Argus, o Descriador"] = {
250145,
250146,
},
["Runa Vantus: Kin'garoth"] = {
250147,
250148,
},
["Runa Vantus: Eonar, a Mãe da Vida"] = {
250149,
250150,
},
["Runa Vantus: Quebramundo Garothi"] = {
250152,
250153,
},
["Bolsas de Sangue"] = {
250154,
},
["Runa Vantus: Canisvis de Sargeras"] = {
250155,
250156,
},
["Runa Vantus: Imonar, o Caçador de Almas"] = {
250157,
250158,
},
["Runa Vantus: Guarda-portal Hasabel"] = {
250159,
250160,
},
["Runa Vantus: Conciliábulo de Shivarra"] = {
250162,
250163,
},
["Runa Vantus: Varimatras"] = {
250164,
250165,
},
["Runa Vantus: Conselho de Guerra"] = {
250166,
250167,
},
["Velen Flashback: Escape from Argus"] = {
250174,
254671,
},
["Bolsa Explosiva Forjada a Luz"] = {
250175,
},
["Despawn Velen"] = {
250178,
},
["Amplificar Rasgo do Caos"] = {
250182,
250185,
251115,
251116,
},
["Feixe Impactante"] = {
250186,
253000,
},
["Max Energy"] = {
250189,
},
["Totem de Reanimação"] = {
253626,
},
["Evocar Fera Sangrenta, Em Chamas"] = {
250198,
},
["Coletar Verme-de-ouvido"] = {
250199,
},
["Queimado com Fogo"] = {
250201,
},
["Filho da Luz e da Sombra"] = {
250203,
254677,
1270272,
},
["Transdobra Concluída"] = {
250204,
},
["Bursting Shot"] = {
250205,
250206,
250207,
},
["Totem da Alma"] = {
250210,
255642,
},
["Chuvastral"] = {
250225,
250226,
},
["Âncora Anímica"] = {
250229,
256675,
259537,
},
["Event - Onions Cut"] = {
250231,
},
["Event - Flies Released"] = {
250232,
},
["Event - Toxin Given"] = {
250233,
},
["Feixe de Obliteração"] = {
250234,
250235,
250236,
250237,
250239,
250242,
252459,
279896,
280935,
},
["Dilação de Poder"] = {
250244,
},
["Poder Minguante"] = {
250246,
427626,
},
["Void Portal Channel"] = {
250250,
},
["Precognição Temporal"] = {
250252,
250253,
252488,
},
["Preparar Arma"] = {
250254,
},
["Lança de Choque Potencializada"] = {
250255,
},
["Salto Tóxico"] = {
250708,
395961,
},
["Transformação de Dragão para Humanoide"] = {
250260,
},
["Larga Isso!"] = {
250261,
267134,
},
["Pergaminhos Roubados"] = {
250265,
},
["Generic Energize 50 Energy"] = {
250274,
},
["Submerged - NYI"] = {
250277,
},
["Dardos Envenenados"] = {
250278,
},
["Traje Danificado"] = {
250279,
250286,
},
["Pergaminho de Ilusão: Pivete"] = {
250284,
},
["Recém-Envenenado"] = {
250291,
},
["Recarga do Julgamento da Luz"] = {
250300,
},
["Check if both quests are completed"] = {
250304,
},
["Largar Bolsa de Sangue"] = {
250308,
250310,
},
["Libertar Forjado a Luz"] = {
250325,
},
["Aliado Forjado a Luz"] = {
250327,
250336,
250339,
250341,
},
["Tormento de Aman'Thul"] = {
250335,
252479,
259068,
},
["Evocar Zumbi Espiritual"] = {
250338,
},
["Nature Dissolve Out DNT"] = {
250344,
},
["Chicotada com Língua"] = {
250351,
275563,
287798,
287874,
360432,
371444,
387245,
433514,
1257845,
1295092,
},
["Seguidor de Bwonsamdi"] = {
250354,
},
["PNJ Queimando Cadáveres"] = {
250358,
},
["Habitante da Caverna"] = {
250364,
},
["Fedor Tóxico"] = {
301826,
},
["Coração de Luz"] = {
250383,
},
["Carapaça Refrativa"] = {
250386,
},
["Evocar Vermes-de-ouvido"] = {
250387,
},
["Investida Felina"] = {
250396,
250397,
250398,
250399,
},
["Test Armor"] = {
250400,
},
["Evacuando"] = {
250404,
319079,
319295,
319760,
1239742,
},
["Carne Crua"] = {
294947,
},
["Traje Destruído"] = {
250427,
},
["Animações de Bêbado"] = {
250429,
},
["Ativação da Matriz"] = {
250430,
},
["Matrix Bunny"] = {
250431,
},
["Mecatraje Forjado a Luz Ativado"] = {
250437,
},
["Consumir Alimento"] = {
250438,
250439,
250493,
},
["Rompe-terra"] = {
250453,
418119,
433216,
435020,
435022,
435024,
},
["Ladrilho de Nuvem"] = {
250459,
330751,
},
["Comunicação Sanguínea"] = {
250465,
},
["A Colorful Key - Kill Credit - Blue Gem"] = {
250468,
},
["A Colorful Key - Kill Credit - Red Gem"] = {
250469,
},
["A Colorful Key - Kill Credit - Green Gem"] = {
250470,
},
["A Colorful Key - Kill Credit - Orange Gem"] = {
250471,
},
["A Colorful Key - Kill Credit - Purple Gem"] = {
250472,
},
["A Colorful Key - Kill Credit - Yellow Gem"] = {
250473,
},
["Buff Ground Visual"] = {
250476,
},
["Ladrilho de Espeto"] = {
250477,
},
["Armadilhas Mogus"] = {
250480,
},
["Aumento de Cura e Dano da Ilha"] = {
250483,
},
["AI Avoidance Stalker"] = {
250496,
},
["Taxi Node"] = {
250498,
},
["[DNT] Q: 47696 General Trigger 1"] = {
250506,
},
["[DNT] Q: 47696 General Trigger 2"] = {
250508,
},
["AI Cast - Blue Gem"] = {
250512,
},
["AI Cast - Green Gem"] = {
250513,
},
["AI Cast - Orange Gem"] = {
250514,
},
["AI Cast - Purple Gem"] = {
250515,
},
["AI Cast - Red Gem"] = {
250516,
},
["AI Cast - Yellow Gem"] = {
250517,
},
["Tremor de Pouso"] = {
250519,
250520,
},
["Tremor de Raio"] = {
250521,
},
["Raio Amarelo"] = {
250525,
},
["Raio Laranja"] = {
250526,
},
["Essência de Espírito"] = {
1233447,
1284646,
1293072,
1293091,
},
["Escudo de Lich"] = {
250532,
},
["Feixe Final"] = {
250534,
},
["Anim Replacement - Siren Stand"] = {
250535,
},
["Class Hall - Brawlers - Fight 04 - Clear Overmax Reward Credit"] = {
250536,
},
["Class Hall - Brawlers - Fight 03 - Clear Overmax Reward Credit"] = {
250537,
},
["Class Hall - Brawlers - Fight 02 - Clear Overmax Reward Credit"] = {
250538,
},
["Class Hall - Brawlers - Fight 01 - Clear Overmax Reward Credit"] = {
250539,
},
["Class Hall - Brawlers - Intro - Clear Reward Credit"] = {
250540,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 01"] = {
250541,
},
["[DNT] Q: 47696 General Trigger 3"] = {
250542,
},
["Canção de Lugeia"] = {
250543,
},
["Cutucar Lich"] = {
250544,
},
["Teach Taxi Node: Vindicaar 1"] = {
250545,
},
["Players Cast Ending"] = {
250553,
},
["Ritual de Bwonsamdi"] = {
250560,
},
["Acendendo Tocha..."] = {
250572,
},
["Rugido Surpreendente"] = {
250573,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 02"] = {
250574,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 03"] = {
250575,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 04"] = {
250576,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 05"] = {
250577,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 06"] = {
250578,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 07"] = {
250579,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 08"] = {
250580,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 09"] = {
250581,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 10"] = {
250582,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 11"] = {
250583,
},
["Canalização de Estase"] = {
250584,
251046,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 01"] = {
250588,
},
["Cosmetic - Emote Eat (Blood)"] = {
250594,
},
["Incenso de Batalha"] = {
250595,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 02"] = {
250598,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 03"] = {
250600,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 04"] = {
250601,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 05"] = {
250602,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 06"] = {
250603,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 07"] = {
250604,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 08"] = {
250605,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 09"] = {
250606,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 10"] = {
250607,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 11"] = {
250608,
},
["Kill Credit: Chronicler Arnlek (H)"] = {
250612,
},
["Placeholder Pacing Quest"] = {
250614,
250615,
},
["Summon Turalyon and Event Validation"] = {
250620,
},
["Colapsar Alma"] = {
250624,
},
["Explosão de Filactério"] = {
250626,
},
["Validated Quest Accept"] = {
250633,
254816,
254831,
258666,
262110,
},
["Chama Coalescida"] = {
250634,
250676,
253082,
},
["Black Hole Channel"] = {
250635,
},
["Board Vehicle - Trip 001"] = {
250636,
},
["Periodic Void Missile"] = {
250640,
250643,
250644,
254745,
254746,
},
["Unguento do Chefe"] = {
251088,
},
["Void Orb Channel"] = {
250649,
},
["Encounter Start"] = {
250650,
},
["General Trigger 1:  Chronicler Arnlek (H)"] = {
250651,
},
["Void Affliction Channel"] = {
250654,
},
["Xibala Spawned DNT"] = {
250657,
},
["Ping para Jogador de Xibala"] = {
250659,
},
["Arrebentar Fissura"] = {
250660,
250661,
250730,
250850,
251679,
251680,
251681,
},
["Assombração Fantasmagórica"] = {
250665,
255281,
255364,
255468,
},
["Estouro Anímico"] = {
1226093,
1226112,
1239729,
},
["Marcado pela Peste"] = {
250674,
250678,
},
["Algo se Mexe"] = {
250687,
250688,
250689,
250690,
},
["Acúmulo Arcano"] = {
378074,
},
["Arrival at Wing 03"] = {
250695,
},
["Entrar em Área Sagrada"] = {
250698,
},
["Aggramar Boss Approach"] = {
250700,
250728,
},
["Pyrox Trigger Aura"] = {
250705,
},
["Summon Trigger"] = {
250710,
},
["Esfera Animada"] = {
250715,
250717,
},
["Fonte da Corrente de Almas"] = {
250719,
256668,
},
["Ensinar Nodo de Transporte: Guarida dos Krokul"] = {
250720,
},
["Fissura Fumegante"] = {
250722,
},
["Check World State"] = {
250731,
},
["Pomada de Lírio-fúnebre"] = {
250733,
},
["Copiar Aparência"] = {
250738,
460992,
},
["Visão da Tumba"] = {
250741,
},
["Force Cast Copy Appearance"] = {
250743,
},
["Sealed Void Cache Visual"] = {
250745,
},
["Olhar Cósmico"] = {
250752,
250755,
250757,
250758,
250763,
250824,
250900,
},
["Lodo Liberado"] = {
250764,
},
["Caos Sorvedouro"] = {
251498,
},
["Sorvedouro do Caos"] = {
451311,
},
["Segurando uma Maçã"] = {
250769,
},
["Segurando uma Poção"] = {
250770,
},
["Munições Explosivas"] = {
250771,
250772,
},
["Carregando Canhão"] = {
252505,
},
["Sangramento Renegado de Patrício Chagas"] = {
250778,
},
["Consertando Chagas"] = {
250780,
254820,
},
["Restaurando Pernas..."] = {
250782,
},
["Fissura Exotérmica"] = {
250789,
},
["Alleria Se Liberta"] = {
250791,
},
["Determinação da Correventos"] = {
250792,
250794,
},
["Check if all quests are completed"] = {
250795,
},
["Aproximar-se de Varimatras"] = {
250797,
},
["Iniciar Cenário de Desbloqueio dos Elfos Caóticos"] = {
250798,
},
["Impacto do Feixe Anímico"] = {
250799,
},
["Estouro Piroclástico"] = {
250805,
250807,
250808,
},
["Chefe do Conciliábulo Derrotado"] = {
250806,
},
["Enter Ruins Talking Head"] = {
250810,
},
["Sugador Cerebral"] = {
250811,
},
["Comer Mosca"] = {
250812,
},
["Evocar Gatilho de Área de Rastejante"] = {
250816,
255603,
255604,
},
["Segurar Martelo e Prego"] = {
250817,
362776,
},
["Quebrando..."] = {
250819,
252030,
264391,
},
["Pressão Crescente"] = {
280385,
},
["Chama Purificadora"] = {
267795,
267802,
268173,
268176,
268392,
268393,
268789,
274192,
},
["Incitado"] = {
250826,
250828,
},
["Coração Vil de Argus"] = {
250827,
251493,
251494,
254810,
},
["Sinalizador de Teleporte Vindicaar"] = {
250831,
},
["Current Complete Talking Head"] = {
250833,
},
["Tentáculo do Caos"] = {
277652,
277654,
312720,
453395,
473288,
},
["Introducing Yourself"] = {
250837,
},
["Completion Event"] = {
250838,
},
["Current Complete Delay"] = {
250839,
},
["Completion Event Delay"] = {
250842,
250843,
},
["Gema do Clamacéus"] = {
250845,
250849,
250996,
},
["Evaporado"] = {
250847,
},
["Nave em Colisão"] = {
250852,
},
["Brilho de Caverna"] = {
250854,
},
["Evocar Homem de Vime"] = {
250858,
251555,
},
["Range Check Area Trigger"] = {
250861,
},
["Summon Joan escort NPC"] = {
250862,
},
["Pisada Imprudente"] = {
250863,
250868,
290543,
290544,
},
["Ambush 1"] = {
250864,
},
["Favorecimento do Mar"] = {
250865,
250866,
255452,
},
["Poção de Cura Costeira"] = {
252382,
252383,
},
["Poção de Mana Costeira"] = {
252385,
252386,
},
["Poção de Rejuvenescimento Costeira"] = {
252388,
252389,
},
["Phase Exclusion Aura"] = {
250874,
258437,
},
["Phase Exclusion Aura Cancel"] = {
250875,
},
["Lançamento de Água"] = {
250876,
},
["Vindicaar"] = {
250877,
},
["Poção do Passo Leve"] = {
252394,
252395,
},
["Fortificação de Eterluz"] = {
250879,
},
["Bombardeio de Choquevil"] = {
250880,
250887,
250888,
290546,
290548,
290549,
},
["Soul Beam Visible DNT"] = {
250881,
},
["Cancel Aura: Soul Beam Visible DNT"] = {
250882,
},
["Cosmetic - Smoking Corpse"] = {
250883,
},
["Kill Credit - Crest of Knowledge"] = {
250884,
},
["Andar de Barco a Remo"] = {
250886,
},
["Vindicaar Goes Gold"] = {
250890,
250892,
},
["Ambush 2"] = {
250894,
},
["PH Wicker Man Transform"] = {
250902,
},
["Salto Sangrento"] = {
250904,
250909,
},
["Teach Taxi Node: Destiny Point"] = {
250905,
},
["Chamado do Espreitador do Caos"] = {
251035,
},
["Paixonite"] = {
250911,
},
["Bombardeio de Devastador"] = {
250916,
251186,
251205,
1238442,
},
["Paraquedas Foguete"] = {
250917,
250921,
361929,
},
["Imunidade a Lodo Vil"] = {
250924,
},
["Colisão da Cisão"] = {
251276,
},
["Ambiente"] = {
250928,
250930,
},
["Mácula do Deus do Sangue"] = {
250932,
},
["Garras Enferrujadas"] = {
250937,
250938,
},
["Cancel Ride Rowboat"] = {
250940,
},
["Gema do Clamacéus Sobrecarregada"] = {
250942,
250959,
250995,
},
["Orbe Anímico"] = {
250944,
},
["Cancel Target Hold Oar"] = {
250945,
},
["Advertência: Sou um Bicho"] = {
250946,
},
["Morte Instantânea: Bicho"] = {
250948,
},
["Seta do Julgamento"] = {
250949,
},
["Expulsão Torpe"] = {
269836,
269842,
},
["Lâminas Ceifadoras"] = {
250951,
250953,
},
["Essência Duradoura"] = {
250954,
},
["Poção do Ocultamento"] = {
250960,
252400,
252401,
},
["Esmagamento Medonho"] = {
250961,
250962,
},
["Ímpeto Subjugante"] = {
250963,
254432,
},
["Seta do Julgamento - Lançamento Reverso"] = {
250965,
},
["Introduction Conversation"] = {
250967,
250968,
250969,
250970,
250973,
250974,
250975,
250976,
250977,
250978,
250979,
250980,
250981,
250982,
250983,
250984,
250986,
250987,
250988,
250989,
250990,
250991,
250992,
250993,
251003,
251004,
251005,
251006,
251010,
251011,
251012,
251013,
251014,
251015,
251016,
},
["Estabelecendo Base"] = {
250994,
},
["Alertar sobre a Gema do Clamacéus"] = {
250997,
},
["Desenho de Círculo de Ritual"] = {
251002,
},
["Step Advance Conversation"] = {
251008,
},
["Credit - Cairn interact"] = {
251019,
},
["Entregar Peixes"] = {
251025,
},
["Evocar Campo de Batalha de Combatente Forjado a Luz"] = {
251036,
},
["Summon Flynn Escort"] = {
251037,
},
["Aparição do Etéreo do Caos"] = {
251038,
},
["Tosquia Dilacerante"] = {
251040,
254320,
},
["Teleporte: Vindicaar"] = {
251041,
},
["Impulso Medonho"] = {
251042,
251043,
},
["Runa Vil Explosiva"] = {
251047,
},
["Coração de Porco"] = {
251049,
},
["Explosões"] = {
251052,
251060,
},
["Tunelação"] = {
251053,
251054,
251055,
251056,
},
["Garras Infiltrantes"] = {
251058,
},
["Filinto Joga Frasco"] = {
251065,
},
["Círculo de Luz"] = {
251076,
251077,
348540,
1229377,
1256029,
},
["Visões Sombrias"] = {
251083,
},
["Macerar Ingredientes"] = {
251087,
},
["Ordenar Bombardeio"] = {
251091,
},
["Meneio Medonho"] = {
251094,
},
["Caminho Roxo"] = {
251095,
},
["Caminho Laranja"] = {
251097,
},
["Caminho Verde"] = {
251098,
},
["Marcas de Gato do Caminho Roxo"] = {
251101,
},
["Beat Da Drums - Ritual"] = {
251106,
},
["Plantar Bomba"] = {
251112,
251174,
251175,
},
["Call of the Void Stalker"] = {
251121,
},
["Esporos Encrustados"] = {
251123,
},
["Esfera Glacial"] = {
251128,
},
["Escudo Íntegro"] = {
251133,
},
["Tempestade do Caos do Elfo Caótico"] = {
251139,
262605,
},
["Travessa"] = {
251140,
280936,
299038,
312783,
317289,
317830,
318386,
318435,
321977,
323470,
323621,
323634,
333084,
333834,
337506,
},
["Poção de Névoa Marinha"] = {
252397,
252398,
},
["Vuush!"] = {
275329,
275330,
},
["Talo de Esporo"] = {
251153,
},
["Onda Vil"] = {
251155,
},
["Misturas Instáveis"] = {
251164,
},
["Passar Por Cima"] = {
251167,
267009,
338480,
},
["Vileza Crepitante"] = {
251170,
251173,
},
["Turalyon Talkie 1"] = {
251171,
},
["Turalyon Talkie 2"] = {
251177,
},
["Turalyon Talkie 3"] = {
251178,
},
["Turalyon Talkie 4"] = {
251179,
},
["Turalyon Talkie 5"] = {
251180,
},
["Turalyon Talkie 6"] = {
251181,
},
["Turalyon Talkie 7"] = {
251182,
},
["8.0 Nazmir Hand-off - Summons Aura"] = {
251183,
},
["Manter Evocação de Rokhan"] = {
251184,
251236,
},
["Surra Voadora"] = {
251187,
251188,
257969,
257970,
257971,
264682,
264683,
323107,
323110,
330693,
330694,
427292,
427293,
428096,
428097,
454629,
454630,
454634,
},
["Explosão do Estaleiro"] = {
251189,
},
["Rift Teleport"] = {
251190,
251210,
251213,
251215,
251222,
251226,
},
["Liberar a Luz"] = {
251192,
},
["Estado de Sorvos"] = {
251193,
},
["Manter Evocação de Jo'Chunga"] = {
251195,
256335,
},
["Evocar Narez"] = {
251196,
},
["Manter Evocação de Bwu'ja"] = {
251197,
},
["Manter Evocação de Narez"] = {
251200,
},
["Manter Evocação de Zel'duk"] = {
251201,
},
["Evocar Zel'duk"] = {
251202,
},
["Cosmético - Círculo Demoníaco (Escala x2; Visual na Frente)"] = {
251204,
},
["Tell Rebecca to Move onto the Path for the Escort"] = {
251207,
},
["Elfo Caótico - Visual do Portal da Aparição Caótica"] = {
251208,
},
["Totem da Traineira"] = {
251216,
},
["Aparição do Chefe da Fissura"] = {
251212,
},
["Cutucar Rokhan"] = {
251221,
},
["Cristal Vil Instável"] = {
251225,
251233,
},
["Baldrazar Intro Convo"] = {
251227,
},
["Reanimar Constructo"] = {
251229,
251237,
},
["Poção de Pele de Aço"] = {
252334,
252335,
},
["Cancel Rokhan Summon"] = {
251239,
},
["Cancel Aura: Critter Advert"] = {
251241,
},
["Inspiração Medonha"] = {
251245,
},
["Destruindo Cofre de Almas"] = {
251249,
},
["Ajudante de Keula"] = {
251253,
251257,
},
["Assustar Pterrordax"] = {
251262,
251263,
},
["Ghostly Troll Child - Complete"] = {
251270,
},
["Fazer Desaparecer Fase Pessoal Imediatamente"] = {
251273,
269345,
},
["Rugido Pterrorizante"] = {
251274,
},
["Pterrordax Berrante"] = {
251275,
},
["Lâminas Corrompidas"] = {
251279,
251280,
251282,
},
["Venha a Mim"] = {
251283,
},
["Obedecer"] = {
251284,
},
["Arrow (Miss)"] = {
251287,
},
["Pegar Cobre"] = {
251289,
251297,
},
["Mãos de Garras"] = {
251292,
},
["Dar Cobre"] = {
251294,
},
["Cosmetic - Corpse Explosion"] = {
251295,
},
["Labirinto"] = {
251301,
251304,
},
["Explosão Reversa Colossal"] = {
251302,
330461,
338362,
},
["Transmutar: Plantas em Minério"] = {
251305,
},
["Transmutar: Plantas em Tecido"] = {
251306,
},
["Transmutar: Minério em Plantas"] = {
251309,
},
["Transmutar: Minério em Gemas"] = {
251311,
},
["Poção do Sangue Irruptivo"] = {
252341,
252342,
265514,
},
["Feixe Imperioso"] = {
251317,
251318,
},
["Forma da Grande Águia"] = {
251320,
},
["Vazamento Cáustico"] = {
251324,
},
["Cuspir Piche"] = {
251329,
},
["Tapa Oleoso"] = {
251330,
},
["Golpe do Anoitecer"] = {
251337,
251338,
},
["Uivo de Outro Mundo"] = {
251341,
},
["Luneta de Filinto"] = {
251342,
280097,
},
["Forma Sanguínea"] = {
251344,
254119,
},
["_JKL - EF test"] = {
251351,
},
["Concentrando Poder"] = {
251356,
},
["Shadowy Ghost Visual Angry"] = {
251361,
},
["Construir Prédio"] = {
251362,
251407,
251410,
251476,
251477,
255867,
255868,
255869,
259031,
259176,
259559,
259560,
259992,
260017,
260024,
260039,
264536,
},
["Cajado do Cavernícola Gélido"] = {
251364,
253705,
265287,
265693,
265694,
265695,
},
["Recrutar"] = {
251365,
251994,
252032,
266063,
266064,
269390,
269391,
269639,
274068,
274069,
},
["Teleport A- Start"] = {
251367,
},
["Teleport B - Dismantled Portal"] = {
251368,
},
["Teleport C - Image of Saprish"] = {
251369,
},
["Teleport D - Voidforge"] = {
251370,
},
["Seaweed Credit"] = {
251371,
},
["Golpe Quádruplo"] = {
251386,
251399,
},
["Dissolução de Saída de Deus Antigo"] = {
251389,
},
["Destruir Porta"] = {
251391,
258059,
},
["Ethereal Talkie 01"] = {
251393,
},
["Ethereal Talkie 02"] = {
251394,
},
["Ethereal Talkie 03"] = {
251395,
},
["Ethereal Talkie 04"] = {
251396,
},
["Summon Finale Gate"] = {
251397,
},
["Fechar Portal Final"] = {
251398,
},
["Carregar Foice"] = {
251400,
},
["Incontrolável"] = {
251401,
},
["Carregar Pacote"] = {
251405,
},
["Kill Credit: Peon"] = {
251415,
},
["Evocar Peão"] = {
251420,
},
["Legion Ship Invasion Spawn"] = {
251446,
},
["Escória do Fosso"] = {
251452,
251455,
251456,
},
["Abraço Abissal"] = {
442422,
},
["Espreitar do Caos"] = {
251459,
251461,
},
["Training Course - Ping Devilsaur & Finale Handler"] = {
251460,
},
["Lançar Destroços"] = {
251462,
},
["Cristal Matricial da Vindicaar"] = {
251463,
255529,
},
["Credit - Evelyn Pare"] = {
251464,
},
["Druid Transform Visual"] = {
251471,
},
["Complete Scenario / Teleport To Deliverance Point"] = {
251472,
},
["Restriction Aura [DNT]"] = {
251474,
282270,
},
["Vindicaar Destroys Door"] = {
251475,
},
["Anteparo Protetor"] = {
251501,
},
["Absorvendo Força Vital"] = {
251503,
},
["Aprimorar Construção"] = {
251511,
251512,
259524,
259525,
260082,
260085,
},
["Ofensiva Sagrada"] = {
251521,
},
["Healthstone"] = {
251527,
},
["Explosão Reversa Arcanética"] = {
251529,
},
["Send Event - Vindicaar Destroys Door"] = {
251530,
},
["Evocar Fantasma Libertado do Caçador"] = {
251536,
},
["Chamar Sar'jun"] = {
251537,
},
["Dádiva do Andarilho Imaterial"] = {
251538,
251539,
251543,
251561,
},
["Antiejeção"] = {
251540,
},
["Tell Riders to Abandon Vehicle"] = {
251544,
},
["Credit - Wicker Burned"] = {
251545,
},
["Calor do Braseiro"] = {
251547,
},
["Hunter Phase Exclusion Aura"] = {
251551,
},
["Hunter Phase Exclusion Aura Cancel"] = {
251552,
},
["Verificar Estado do Mundo"] = {
251553,
},
["Kill Credit - Dangerous Dino"] = {
251554,
},
["Exclusão de Fase"] = {
251556,
253002,
253872,
254186,
254939,
264152,
},
["Cancel Phase Exclusion"] = {
251557,
253003,
254179,
254187,
254940,
259528,
264156,
},
["Ping Wicker Man"] = {
251558,
},
["Current Complete Conversation"] = {
251560,
},
["Summon Ice"] = {
251562,
},
["Frio Debilitante"] = {
251563,
},
["Equipe Roxa"] = {
251567,
251578,
},
["Aura de Dissipação"] = {
251568,
},
["Priest Phase Exclusion Aura"] = {
251573,
},
["Priest Phase Exclusion Aura Cancel"] = {
251574,
},
["Mandar Clemência Andar até Loc B"] = {
251576,
},
["Horda da Equipe Roxa"] = {
251579,
},
["Cosmetic - Infected Corpse"] = {
251583,
},
["Estouro de Sombra"] = {
251585,
},
["Barragem Divina"] = {
251590,
251591,
251593,
},
["Em Chamas, Dissolver"] = {
251602,
},
["Cadáver Infectado Morto"] = {
251604,
},
["Cadáver Infectado Morto Em Chamas"] = {
251607,
},
["Cajado de Velen"] = {
251608,
},
["Evocar Arminho"] = {
251610,
},
["Drenando Almas"] = {
251615,
251663,
},
["Vínculo de Sangue"] = {
251616,
337957,
1267028,
1267044,
},
["Rito da Vinculação"] = {
251630,
},
["Poder Calcinante"] = {
254457,
},
["Cutucar Urok"] = {
251639,
},
["Deixar Homem de Vime"] = {
251647,
251648,
},
["Totem de Loti"] = {
251650,
251652,
272027,
},
["Ejetar Homem de Vime"] = {
251653,
251655,
251669,
},
["Atualizar Auras da Zona e Mudança de Fase - Atraso de 1 Segundo"] = {
251654,
},
["Poder de Sur'jan"] = {
251664,
},
["Check if part 1 quests have all been accepted"] = {
251670,
255816,
},
["Insígnia do Grande Exército"] = {
251671,
},
["Fúria do Grande Exército"] = {
251673,
251926,
},
["Forja do Caos Ativa"] = {
251686,
251688,
},
["Check if part 1 quests have all been completed"] = {
251687,
},
["Raiva da Máter"] = {
251689,
},
["Barril de Pólvora de Azerita"] = {
251693,
251694,
280820,
280821,
280833,
},
["Training Course - Ping Finale Handler - Bait Event"] = {
251710,
},
["Expulsão de Piche"] = {
251714,
251715,
},
["Ajudante de Pa'kul"] = {
251717,
},
["Escolha: Elfo Caótico"] = {
251724,
},
["Escolha: Draenei Forjado a Luz"] = {
251725,
},
["Dádiva Ancestral"] = {
290254,
290641,
},
["Bênção Ancestral"] = {
251729,
},
["Orbes Vis"] = {
251731,
251732,
},
["Ventos do Tormento"] = {
251739,
},
["Escuridão Opressora"] = {
447023,
447025,
447042,
447047,
447049,
447075,
447104,
447107,
447112,
447119,
447120,
447150,
447154,
447236,
447237,
450633,
450635,
463083,
},
["Erupção Vil em Massa"] = {
251745,
251747,
},
["Ata, o Senhor Alado"] = {
251746,
252916,
257179,
289965,
289967,
},
["Item - Hunter T21 Survival 2P Bonus"] = {
251751,
},
["Item - Hunter T21 Survival 4P Bonus"] = {
251752,
},
["Item - Hunter T21 Marksmanship 4P Bonus"] = {
251753,
},
["Item - Hunter T21 Marksmanship 2P Bonus"] = {
251754,
},
["Item - Hunter T21 Beast Mastery 2P Bonus"] = {
251755,
},
["Item - Hunter T21 Beast Mastery 4P Bonus"] = {
251756,
},
["Item - Shaman T21 Elemental 2P Bonus"] = {
251757,
},
["Item - Shaman T21 Elemental 4P Bonus"] = {
251758,
},
["Foice Medonha"] = {
251759,
251763,
251766,
251768,
},
["Morte de Drenassangue"] = {
251760,
251775,
251784,
},
["Item - Shaman T21 Enhancement 4P Bonus"] = {
251761,
},
["Item - Shaman T21 Enhancement 2P Bonus"] = {
251762,
},
["Item - Shaman T21 Restoration 2P Bonus"] = {
251764,
},
["Item - Shaman T21 Restoration 4P Bonus"] = {
251765,
},
["Item - Demon Hunter T21 Havoc 2P Bonus"] = {
251767,
},
["Item - Demon Hunter T21 Havoc 4P Bonus"] = {
251769,
},
["Item - Demon Hunter T21 Vengeance 2P Bonus"] = {
251770,
},
["Lava Volátil"] = {
251772,
251916,
252649,
},
["Item - Demon Hunter T21 Vengeance 4P Bonus"] = {
251774,
},
["Item - Rogue T21 Assassination 2P Bonus"] = {
251776,
},
["Item - Rogue T21 Assassination 4P Bonus"] = {
251777,
},
["Item - Rogue T21 Outlaw 2P Bonus"] = {
251778,
},
["Gume da Obliteração"] = {
251779,
251815,
252049,
252152,
255826,
255839,
258687,
342066,
342067,
342068,
342585,
342586,
342587,
342658,
343027,
},
["Água Ensanguentada"] = {
251781,
251782,
252019,
252024,
},
["Item - Rogue T21 Outlaw 4P Bonus"] = {
251783,
},
["Item - Rogue T21 Subtlety 2P Bonus"] = {
251785,
},
["Pilotar Mecatraje"] = {
251786,
251807,
},
["Hidratada"] = {
251787,
},
["Item - Rogue T21 Subtlety 4P Bonus"] = {
251788,
},
["Item - Druid  T21 Feral 2P Bonus"] = {
251789,
},
["Item - Druid  T21 Feral 4P Bonus"] = {
251790,
},
["Item - Druid  T21 Guardian 2P Bonus"] = {
251791,
},
["Item - Druid  T21 Guardian 4P Bonus"] = {
251792,
},
["Teach Taxi Node: Xenedar"] = {
251793,
},
["Fera Ferida"] = {
251797,
},
["Ímpeto Dilacerante"] = {
251798,
251799,
},
["Item - Druid  T21 Balance 2P Bonus"] = {
251803,
},
["Corcel Penhasque"] = {
251804,
},
["Destruindo..."] = {
251805,
1301132,
},
["Item - Druid  T21 Balance 4P Bonus"] = {
251809,
},
["Tristeza"] = {
251810,
},
["Sabedoria do Grande Exército"] = {
251812,
251930,
},
["Item - Druid  T21 Restoration 2P Bonus"] = {
251813,
},
["Item - Druid  T21 Restoration 4P Bonus"] = {
251814,
},
["Urgência do Grande Exército"] = {
251817,
251929,
},
["Breakable WALean 02 (Female Only, No Weapon Flip)"] = {
251818,
},
["Breakable WALean 02 (Female Only)"] = {
251819,
},
["Breakable WALean 01"] = {
251820,
},
["Item - Monk T21 Windwalker 2P Bonus"] = {
251821,
},
["Item - Monk T21 Windwalker 4P Bonus"] = {
251823,
},
["Item - Monk T21 Mistweaver 2P Bonus"] = {
251825,
},
["Item - Monk T21 Mistweaver 4P Bonus"] = {
251826,
},
["Item - Monk T21 Brewmaster 2P Bonus"] = {
251829,
},
["Item - Monk T21 Brewmaster 4P Bonus"] = {
251830,
},
["Item - Priest T21 Holy 2P Bonus"] = {
251831,
},
["Transmutar: Expulsom"] = {
251832,
},
["Frasco das Correntes Marítimas"] = {
252348,
252349,
},
["Frasco das Profundezas Infinitas"] = {
252351,
252352,
},
["Frasco do Horizonte Vasto"] = {
252354,
252355,
},
["Frasco da Correnteza"] = {
252357,
252358,
},
["Seguido"] = {
251840,
},
["Item - Priest T21 Holy 4P Bonus"] = {
251842,
},
["Item - Priest T21 Discipline 2P Bonus"] = {
251843,
},
["Item - Priest T21 Discipline 4P Bonus"] = {
251844,
},
["Item - Priest T21 Shadow 2P Bonus"] = {
251845,
},
["Item - Priest T21 Shadow 4P Bonus"] = {
251846,
},
["Item - Warlock T21 Affliction 2P Bonus"] = {
251847,
},
["Item - Warlock T21 Affliction 4P Bonus"] = {
251849,
},
["Item - Warlock T21 Demonology 2P Bonus"] = {
251851,
},
["Item - Warlock T21 Demonology 4P Bonus"] = {
251852,
},
["Breakable WASit"] = {
251853,
},
["Item - Warlock T21 Destruction 2P Bonus"] = {
251854,
},
["Item - Warlock T21 Destruction 4P Bonus"] = {
251855,
},
["Breakable WAGuardStand 01"] = {
251856,
},
["Item - Mage T21 Fire 2P Bonus"] = {
251857,
},
["Item - Mage T21 Fire 4P Bonus"] = {
251858,
},
["Item - Mage T21 Frost 2P Bonus"] = {
251859,
},
["Item - Mage T21 Frost 4P Bonus"] = {
251860,
},
["Item - Mage T21 Arcane 2P Bonus"] = {
251861,
},
["Item - Mage T21 Arcane 4P Bonus"] = {
251862,
},
["Item - Paladin T21 Holy 2P Bonus"] = {
251863,
},
["Breakable WAGuardStand 01 (Casual Head)"] = {
251864,
},
["Item - Paladin T21 Holy 4P Bonus"] = {
251865,
},
["Item - Paladin T21 Retribution 2P Bonus"] = {
251867,
},
["Item - Paladin T21 Retribution 4P Bonus"] = {
251868,
},
["Item - Paladin T21 Protection 2P Bonus"] = {
251869,
},
["Item - Paladin T21 Protection 4P Bonus"] = {
251870,
},
["Item - Death Knight T21 Unholy 2P Bonus"] = {
251871,
},
["Item - Death Knight T21 Unholy 4P Bonus"] = {
251872,
},
["Item - Death Knight T21 Frost 2P Bonus"] = {
251873,
},
["Teletransportar"] = {
251874,
},
["Item - Death Knight T21 Frost 4P Bonus"] = {
251875,
},
["Item - Death Knight T21 Blood 2P Bonus"] = {
251876,
},
["Item - Death Knight T21 Blood 4P Bonus"] = {
251877,
},
["Item - Warrior T21 Arms 2P Bonus"] = {
251878,
},
["Item - Warrior T21 Arms 4P Bonus"] = {
251879,
},
["Item - Warrior T21 Fury 2P Bonus"] = {
251880,
},
["Item - Warrior T21 Fury 4P Bonus"] = {
251881,
},
["Item - Warrior T21 Protection 2P Bonus"] = {
251882,
251883,
},
["Liberação Ígnea"] = {
251891,
},
["Quitina Vil"] = {
251892,
},
["Passos Ardentes"] = {
251896,
251900,
251918,
474231,
},
["Totem do Clarividente"] = {
251899,
},
["Lava Derretida"] = {
252735,
},
["Jogar Boleadeira"] = {
251909,
},
["Retornar ao Terraço"] = {
251903,
},
["Sementino de Cardoliana"] = {
251905,
},
["Iniciar Cenário de Desbloqueio dos Filhos da Noite"] = {
251908,
},
["Apocalipse Iminente"] = {
251910,
253054,
444040,
444244,
},
["Runas Calcinantes"] = {
251919,
},
["Morteiros Ígneos"] = {
251924,
251931,
},
["Ventos de Kareth"] = {
251927,
251928,
251939,
},
["Colocando"] = {
251932,
254340,
260288,
261402,
262067,
265309,
276438,
277807,
291267,
291322,
291323,
291325,
291326,
295289,
295854,
300953,
303511,
313340,
313348,
315459,
315526,
317360,
344665,
346001,
354678,
354680,
354684,
354696,
354697,
354732,
359627,
360360,
361830,
363406,
375636,
388731,
388744,
410546,
427038,
430890,
430896,
434709,
437202,
443692,
443693,
446763,
448390,
448391,
449865,
450354,
450366,
452729,
454543,
455469,
458907,
463307,
464829,
467130,
468204,
471346,
473912,
1215536,
1221270,
1223535,
1223556,
1225326,
1226916,
1227658,
1227719,
1233238,
1237328,
1239460,
1239461,
1239635,
1240291,
1241855,
1246550,
1246670,
1246671,
1246672,
1246675,
1251292,
1251324,
1251325,
1254925,
1259723,
1266336,
1266517,
1272674,
1273069,
1273876,
1283705,
1289680,
1292864,
1295820,
1303118,
1310793,
1310984,
},
["Missões Mundiais na Floresta Petrificada"] = {
251934,
},
["Mordida Torpe"] = {
1282244,
},
["Voz de Pa'kul"] = {
251956,
251978,
},
["Olho de Shatug"] = {
251967,
256718,
},
["Olho de F'harg"] = {
251968,
256719,
},
["Resgatar Soldado"] = {
251973,
},
["Chamarcado"] = {
251974,
},
["Arrastar Soldado"] = {
251976,
},
["Pingando Peçonha"] = {
251980,
},
["Ashvane Cannon Visual"] = {
251983,
},
["Presa Avistada"] = {
251987,
},
["Atacar Presa"] = {
251988,
},
["Oficina"] = {
251998,
274619,
282599,
285162,
},
["Eonar Cosmetic Wisp"] = {
252003,
},
["Fera Infectada"] = {
252004,
},
["Infecção Esquelética"] = {
252006,
},
["Emanações Vis"] = {
252010,
},
["Boss Spawned"] = {
252015,
},
["Ritual Stone Area Trigger"] = {
252016,
},
["Ritual de Fortalecimento"] = {
252020,
252028,
252047,
},
["Eonar Cosmetic Fireflies"] = {
252021,
},
["Conduíte de Zem'lan"] = {
252022,
},
["Trocar Canazes"] = {
252025,
252074,
},
["Check if part 2 quests have all been completed"] = {
252026,
253241,
},
["Consumir Talo de Esporo"] = {
252029,
},
["Socorrer"] = {
252031,
},
["Impacto Dispersante"] = {
252035,
252123,
260495,
},
["Rugido Majestoso"] = {
252037,
},
["Lágrima do Suserano"] = {
252038,
},
["Eonar Cosmetic Bird"] = {
252039,
},
["Camera Shake"] = {
252041,
},
["Check if part 3 quests have all been completed"] = {
252043,
},
["Cogumelo Revigorante"] = {
252048,
252052,
},
["Fragmento de Alma Arruinada"] = {
252060,
},
["Fogo Purificador"] = {
1312161,
},
["7.3 Rifts - Blood - Blood Vial Stalker"] = {
252068,
},
["Cosmetic - Interactable"] = {
252082,
},
["Vinhas Sagradas"] = {
252083,
252085,
252086,
},
["Farfalhar"] = {
252092,
},
["Flaco Exposto"] = {
252094,
},
["Lareira Morna"] = {
252096,
},
["Efeito de Fluxo do Caos"] = {
252102,
252104,
},
["Fogo Antiaéreo"] = {
252107,
},
["Fragmento da Sombra"] = {
252108,
},
["Sacrifício de Sangue para Zem'lan"] = {
252110,
},
["Foco Concentrado"] = {
252118,
},
["Poça de Esporos"] = {
252120,
252289,
},
["Esporos Enlouquecedores"] = {
252121,
252122,
252338,
},
["AI Cast - Blood Sacrifice to Zem'lan"] = {
252124,
},
["Estado de Runa Vermelha"] = {
252125,
},
["Check if part 2 quests have been accepted"] = {
252127,
},
["Imitação"] = {
252128,
},
["Arremessando Rocha"] = {
252130,
},
["Impacto de Rocha"] = {
252131,
372067,
387312,
387739,
440400,
},
["Blue Rune State"] = {
252133,
},
["Esporo Carregado"] = {
252135,
},
["Edge of Obliteration Warning Vis"] = {
252136,
},
["Enfurecido Pela Vileza"] = {
252137,
},
["Força Terrana"] = {
252141,
},
["Evocar Familiar Manatado"] = {
252145,
},
["Sobrecarregar Familiar"] = {
252146,
},
["Elementos Expostos"] = {
252151,
260694,
269808,
},
["Transe de Ritual"] = {
252155,
252156,
},
["Quadro de Unidade"] = {
252157,
262260,
},
["Fúria do Traidor"] = {
252165,
},
["Kill Credit: Northeastern Foothold"] = {
252167,
},
["Kill Credit: Southern Foothold"] = {
252168,
},
["Vinha Energizada"] = {
252176,
252183,
},
["Talo de Esporo Corrompido"] = {
252177,
},
["Grade de Defesa Cristalina"] = {
252184,
252186,
252187,
252188,
},
["Taxi Node: Conservatory of the Arcane"] = {
252192,
},
["Sinalizador Forjado a Luz: Conservatório do Arcano"] = {
252193,
},
["Sinalizador Forjado a Luz: Reflexo do Profeta"] = {
252194,
},
["Taxi Node: Prophet's Reflection"] = {
252195,
},
["Sinalizador Forjado a Luz: Incursão da Guarda Sombria"] = {
252196,
},
["Taxi Node: Shadowguard Incursion"] = {
252197,
},
["Sinalizador Forjado a Luz: O Fim do Triunvirato"] = {
252199,
},
["Taxi Node: Triumvirate's End"] = {
252200,
},
["Sinalizador Forjado a Luz: Guarida dos Krokul"] = {
252201,
},
["Sinalizador Forjado a Luz: Ponto de Destino"] = {
252203,
},
["Armas de Aço"] = {
252214,
},
["Arremetida do Tigre"] = {
252216,
},
["Taxi Node: City Center"] = {
252219,
254089,
},
["Sinalizador Forjado a Luz: Centro da Cidade"] = {
252220,
},
["Bala de Canhão de Azerita"] = {
252231,
},
["Ignore Snare Effects"] = {
252235,
},
["Consumir Bala de Canhão de Azerita"] = {
252238,
},
["Pisada de Urok"] = {
252239,
},
["Atrair Fogo"] = {
252241,
},
["Matriz Defensiva"] = {
252242,
},
["Escolher Matriz"] = {
252243,
},
["Matriz Ofensiva"] = {
252245,
},
["Neutral ForceReaction"] = {
252246,
},
["Instabilidade Temporal"] = {
252249,
252263,
},
["Teach Taxi Node: Hope's Landing"] = {
252251,
},
["Teach Taxi Node: Northeastern Camp"] = {
252252,
},
["Teach Taxi Node: Southern Camp"] = {
252253,
},
["Carry Bomb"] = {
252260,
},
["Estremecendo Chão"] = {
252262,
257624,
},
["Orbe de Neve"] = {
252268,
},
["Atordoamento"] = {
252273,
273244,
322663,
},
["Cheiro Esquisito"] = {
252275,
},
["Venenos Virulentos"] = {
381543,
},
["Alma Volátil"] = {
252280,
},
["Familiares Libertados"] = {
252282,
},
["Sabres Afiados"] = {
252285,
},
["Uivo Revelador"] = {
252286,
},
["Reverse Cast Ride Ashvane Cannon"] = {
252287,
},
["Aguenta Aí"] = {
252290,
},
["Explosão Trólica"] = {
252291,
},
["Reforjando Chave da Armaria - Gatilho"] = {
252293,
},
["Conversa: Carroça Vai Embora"] = {
252294,
},
["Conversation: Jorak Confronted"] = {
252299,
},
["Conversation: Jorak Spotted"] = {
252306,
},
["TEST  - Dripping Wet"] = {
252307,
},
["Test - Decal Wet"] = {
252308,
},
["Colisão Sobrenatural"] = {
252311,
252312,
},
["Brecha de Energia"] = {
252315,
252317,
},
["Teach Taxi Node: Stygian Wake"] = {
252319,
},
["Apunhalado"] = {
252321,
252323,
258898,
258900,
258912,
1249336,
},
["Morrendo de Fome"] = {
252322,
313662,
334274,
338351,
},
["Credit Pulse- Stuck in P Phase"] = {
252325,
},
["Doug Test - Dancing Blade"] = {
252326,
},
["Bloody Channel Cosmetic"] = {
252327,
},
["Golpe Cruzado"] = {
252329,
},
["Poção do Reabastecimento"] = {
252337,
252339,
},
["Poção da Morte Crescente"] = {
252344,
252345,
},
["Tintura do Combate Renovado Infinita"] = {
252361,
252362,
},
["Inoculação"] = {
252364,
433290,
},
["Pedra do Alquimista da Sirena"] = {
252368,
252369,
},
["Tintura de Poder Fracionado Infinita"] = {
252376,
252377,
},
["Pedra do Alquimista Jorrante"] = {
252379,
252380,
},
["Destilado de Engano do Demitri"] = {
252391,
252392,
},
["Teleporte de Moleque"] = {
252404,
},
["Broto-do-rio"] = {
252405,
252406,
252407,
},
["Musgo-estrela"] = {
252408,
252409,
252410,
},
["Mordida-de-akunda"] = {
252411,
252412,
252413,
},
["Beijo-do-inverno"] = {
252415,
252416,
252417,
},
["Pólen de Sirena"] = {
252418,
252419,
252420,
},
["Talo-marinho"] = {
252421,
252422,
252423,
},
["Erva-ancorina"] = {
252424,
252425,
252426,
},
["Técnica de Herborismo: Broto-do-rio (Grau 1)"] = {
252427,
},
["Técnica de Herborismo: Broto-do-rio (Grau 2)"] = {
252428,
},
["Técnica de Herborismo: Broto-do-rio (Grau 3)"] = {
252429,
},
["Técnica de Herborismo: Musgo-estrela (Grau 1)"] = {
252430,
},
["Técnica de Herborismo: Musgo-estrela (Grau 2)"] = {
252431,
},
["Técnica de Herborismo: Musgo-estrela (Grau 3)"] = {
252432,
},
["Técnica de Herborismo: Mordida-de-akunda (Grau 1)"] = {
252433,
},
["Técnica de Herborismo: Mordida-de-akunda (Grau 2)"] = {
252434,
},
["Técnica de Herborismo: Mordida-de-akunda (Grau 3)"] = {
252435,
},
["Técnica de Herborismo: Beijo-do-inverno (Grau 1)"] = {
252436,
},
["Técnica de Herborismo: Beijo-do-inverno (Grau 2)"] = {
252437,
},
["Técnica de Herborismo: Beijo-do-inverno (Grau 3)"] = {
252439,
},
["Técnica de Herborismo: Pólen de Sirena (Grau 1)"] = {
252440,
},
["Técnica de Herborismo: Pólen de Sirena (Grau 2)"] = {
252441,
},
["Técnica de Herborismo: Pólen de Sirena (Grau 3)"] = {
252442,
},
["Técnica de Herborismo: Talo-marinho (Grau 1)"] = {
252443,
},
["Técnica de Herborismo: Talo-marinho (Grau 2)"] = {
252444,
},
["Técnica de Herborismo: Talo-marinho (Grau 3)"] = {
252445,
},
["Técnica de Herborismo: Erva-ancorina (Grau 1)"] = {
252446,
},
["Técnica de Herborismo: Erva-ancorina (Grau 2)"] = {
252447,
},
["Técnica de Herborismo: Erva-ancorina (Grau 3)"] = {
252448,
},
["Cosmetic - Chef's Hat visual for Troggs"] = {
252449,
},
["Impacto Esmagador"] = {
252450,
252453,
406431,
406806,
423663,
},
["Golpe do Zelote"] = {
252454,
1214911,
},
["Golpe do Caçador Vil"] = {
252461,
},
["Aparecimento Cosmético"] = {
252464,
},
["Cutilada do Carrasco"] = {
252465,
},
["Convocar Casamata"] = {
252471,
},
["Força Negra"] = {
330890,
},
["Seta Medonha"] = {
288966,
288970,
289973,
},
["Andando"] = {
252477,
275871,
319693,
330076,
330078,
},
["AI Cast - Moving"] = {
252478,
330066,
},
["Tethered Goods Visual (Barrel)"] = {
252480,
},
["Kul Tiras Rope Beam"] = {
252481,
252554,
},
["Mercadorias Amarradas"] = {
252484,
},
["Fingir de Morto Permanente (Poça de Sangue e Moscas, sem anim)"] = {
252486,
},
["Sincronicidade"] = {
252490,
},
["Iniciar Investida de Ataque"] = {
252493,
},
["Voltar ao Pouso da Esperança"] = {
252494,
},
["Cancel Piloting Aura"] = {
252495,
},
["Enter Antorus Credit"] = {
252497,
},
["Infusão Ácida"] = {
252501,
},
["Escudo da Luz"] = {
252509,
252832,
252973,
441127,
441132,
},
["Os Discos de Norgannon"] = {
252516,
},
["Ritual do Morcego"] = {
252517,
252780,
},
["Ativar Fissura Fumegante"] = {
252518,
},
["Disparo Caótico"] = {
470747,
470750,
1220965,
1220966,
1233772,
1260724,
},
["Fissura Exotérmica Ativa"] = {
252522,
},
["Tornar Área Interativa"] = {
252525,
},
["Hidden Quest"] = {
252527,
},
["Caos Gritante"] = {
252529,
},
["Abandon - Sneaking into Shaldra'mah"] = {
252535,
252853,
252855,
},
["Tethered Goods Visual (Pool Pony)"] = {
252537,
},
["Vórtice Umbrático"] = {
252539,
1259772,
1259779,
},
["Patada com Garras"] = {
252540,
},
["Soprador de Folhas"] = {
252542,
},
["Luz de Absolarn"] = {
252543,
252546,
252547,
},
["Tethered Goods Visual (Crate)"] = {
252548,
},
["Chamas de Ruvaraad"] = {
252549,
252551,
252552,
},
["Tethered Goods Visual (Bobber)"] = {
252553,
},
["Mercadorias Amarradas - Concluído"] = {
252558,
},
["Segurar Plantas"] = {
252561,
},
["Segurar Entranhas"] = {
252562,
},
["Segurar Grão"] = {
252563,
},
["Segurar Vime"] = {
252564,
},
["Tethered Goods Pulled - Barrel"] = {
252565,
},
["Segurar Ossos"] = {
252566,
},
["Segurar Pergaminhos"] = {
252568,
},
["Fim de Transição"] = {
252570,
},
["Segurar Fruta"] = {
252572,
},
["Missões Mundiais de Krokuun"] = {
252573,
},
["Missões Mundiais do Castelo Nath'raxas"] = {
252574,
},
["Missões Mundiais nos Ermos Antoranos"] = {
252576,
},
["Chamar Grifos"] = {
252583,
},
["Force Cast: Summon Tethered Barrel"] = {
252587,
},
["Hexlord Raal Conversation"] = {
252588,
},
["Evocar: Peixe Debatidiço"] = {
252592,
},
["Flopping Fish Visual"] = {
252594,
},
["Bênção de Zardrax"] = {
252597,
252601,
},
["Evocar Edu Lancastre"] = {
252598,
},
["Edu Está Perto"] = {
252599,
},
["Nascimento Sangrento"] = {
252603,
266269,
},
["Adoração a Zardrax"] = {
252605,
},
["Voar para a Sentinax"] = {
252613,
},
["Potencialização de Sangue"] = {
252618,
253682,
261517,
271577,
271578,
},
["Energia Inquieta"] = {
1214947,
1215040,
},
["Derrubar Totem"] = {
252627,
},
["Missões Mundiais de Eredath"] = {
252632,
},
["Remover Oferendas"] = {
252633,
},
["Bando de Guerra"] = {
252636,
252638,
275792,
},
["Tethered Goods Pulled - Pool Pony"] = {
252639,
},
["Saltito de Pônei"] = {
252642,
},
["Force Cast: Pony Bounce"] = {
252643,
},
["Potencializar Zardrax"] = {
252644,
},
["Tethered Goods Pulled - Crate"] = {
252645,
},
["Force Cast: Summon Crate Contents"] = {
252646,
},
["Terrie - Decal Test - For Engineering"] = {
252647,
},
["Evocar: Conteúdo do Caixote"] = {
252650,
},
["Tethered Goods Pulled - Bobber"] = {
252652,
},
["Evocar: Caranguejo"] = {
252653,
},
["Máquina Toupeira"] = {
252654,
265225,
381847,
381852,
389798,
389835,
1223742,
},
["Evocar Raio de Deus"] = {
252655,
},
["Potencializar Adorador"] = {
252658,
},
["Credit - Offering Given"] = {
252667,
},
["Offering - Entrails"] = {
252671,
},
["Soltura"] = {
252674,
},
["Offering - Wicker"] = {
252675,
},
["Terrie - Decal Test - For Engineering (Blendadd)"] = {
252676,
},
["Offering - Bones"] = {
252677,
},
["Offering - Fruit"] = {
252678,
},
["Offering - Herbs"] = {
252679,
},
["Offering - Grain"] = {
252682,
},
["Offering - Scrolls"] = {
252686,
},
["Ataque de Peçonhento"] = {
252687,
},
["Montar em Saurolisco"] = {
252688,
},
["Jabe Atocaiado"] = {
252692,
265678,
},
["Tambores"] = {
252693,
},
["Coleta de Sangue"] = {
252696,
254762,
261751,
},
["Desmoronamento de Fissura"] = {
252699,
},
["Estouro Sangrento de Totem"] = {
252700,
},
["Gancho Colossal"] = {
252701,
},
["Potencializar Bruxa"] = {
252706,
},
["Conduíte do Caos"] = {
252714,
299180,
299181,
299215,
299216,
299217,
299226,
299265,
299266,
},
["Sentir Sinais Vitais"] = {
252719,
},
["6FX Bonfire"] = {
252723,
},
["Carrinho de Mão Cheio de Mojo"] = {
252724,
},
["Égide Fulgurante"] = {
374839,
374842,
377165,
377170,
377172,
377175,
377186,
392626,
},
["Gestos Sombrios"] = {
252732,
257945,
},
["Guarda de Honra Adormecida"] = {
252737,
},
["Talho Umbrático"] = {
427022,
427102,
},
["Propulsão"] = {
252751,
323390,
361246,
363135,
436028,
464125,
464127,
464128,
464129,
464130,
464131,
464132,
464133,
464134,
464135,
471755,
1215073,
1215074,
1215078,
},
["Predador-alfa"] = {
252752,
255984,
1223813,
1277025,
},
["Missões Mundiais no Terraço de Kil'jaeden"] = {
252755,
},
["Talon Firing at Battle Suit Cosmetic"] = {
252756,
252759,
},
["Escolha de Loa"] = {
252757,
},
["Missões Mundiais de Eredath Oeste"] = {
252761,
},
["Escolhendo Gonk"] = {
252763,
},
["Escolhendo Pa'kul"] = {
252764,
},
["Solstício Solar"] = {
252767,
},
["Domador de Fogo"] = {
252778,
},
["Recusar Zardrax"] = {
252782,
},
["Quebra"] = {
252783,
320655,
330636,
357990,
366402,
389572,
},
["Ping: Elemental to Water Totem"] = {
252786,
},
["Battle Suit Cosmetic Bombardment"] = {
252787,
252789,
252791,
252792,
},
["Jo'chunga Fala"] = {
252788,
},
["Jo'chunga Concluído"] = {
252800,
},
["Seguir Jo'chunga"] = {
252802,
},
["Enfraquecer Vodu"] = {
252829,
},
["Embalo da Luz"] = {
252827,
252828,
},
["Summon"] = {
252833,
258791,
260414,
260623,
260625,
260627,
260628,
363313,
},
["Event - Wickerite Chant"] = {
252836,
},
["Imagem Espelhada de Zardrax"] = {
252840,
},
["Projeções de Zardrax"] = {
252842,
},
["Evocar Imagens Espelhadas"] = {
252843,
252851,
252852,
315111,
},
["Arremetida Rápida"] = {
252847,
390481,
390485,
391738,
392592,
392629,
},
["Foco Radiante"] = {
252848,
454559,
454560,
454782,
},
["Marca do Cônsul"] = {
252858,
},
["Marca do Erudito"] = {
252863,
},
["Marca do Arauto do Despertar"] = {
252869,
},
["Pegar Larva"] = {
252871,
449228,
},
["Bônus Aleatório"] = {
252876,
},
["Coberto de Abelhas!"] = {
252877,
},
["Battle Suit Firing at Talon Cosmetic"] = {
252878,
252880,
},
["Credit - Edwin Saved"] = {
252881,
},
["Escuridão Caótica"] = {
252888,
},
["Aura de Estátua Vermelha"] = {
252903,
},
["Aura de Estátua Amarela"] = {
252904,
},
["Evocar Imagem Espelhada"] = {
252908,
315121,
315122,
315123,
315124,
315125,
},
["Projeção Fantasmagórica"] = {
252911,
1250975,
1285430,
},
["Imagem Espelhada Destruída"] = {
252913,
},
["Seca Artificial"] = {
252914,
},
["Tristeza Sombria"] = {
252922,
},
["Chamando"] = {
252924,
337100,
435227,
},
["Convicção do Conciliábulo"] = {
252929,
},
["Snake Cosmetic"] = {
252930,
},
["Argus - Thal'kiel - 01"] = {
252935,
252937,
},
["Armadilha de Thun'ka"] = {
252939,
},
["Argus - Thal'kiel - 02"] = {
252940,
252941,
},
["Argus - Thal'kiel - 03"] = {
252942,
252943,
},
["Argus - Thal'kiel - 04"] = {
252944,
252945,
},
["Seat - Thal'kiel - 01"] = {
252947,
252948,
},
["Banir do Caos"] = {
252949,
},
["Seat - Thal'kiel - 02"] = {
252951,
252952,
},
["Seat - Thal'kiel - 03"] = {
252953,
252954,
},
["Raid - Thal'kiel - 01"] = {
252955,
252956,
},
["Raid - Thal'kiel - 02"] = {
252957,
252958,
},
["Generic - Spawn Alpha w/ Yellow Vertex Glow (50%)"] = {
252959,
},
["Raid - Thal'kiel - 03"] = {
252960,
252961,
},
["Raid - Thal'kiel - 04"] = {
252962,
252963,
},
["Raid - Thal'kiel - 05"] = {
252964,
252965,
},
["Raid - Thal'kiel - 06"] = {
252966,
252967,
},
["Raptor de Guerra"] = {
252968,
},
["Argus - Xal'atath - 01"] = {
252969,
252970,
},
["Argus - Xal'atath - 02"] = {
252971,
252972,
},
["Argus - Xal'atath - 03"] = {
252974,
252975,
},
["Argus - Xal'atath - 04"] = {
252976,
252977,
},
["Argus - Xal'atath - 05"] = {
252978,
252979,
},
["Seat - Xal'atath - 01"] = {
252980,
252981,
},
["Seat - Xal'atath - 02"] = {
252982,
252983,
},
["Seat - Xal'atath - 03"] = {
252984,
252985,
},
["Raid - Xal'atath - 01"] = {
252986,
252987,
254913,
254914,
254915,
254916,
254917,
254918,
254921,
254922,
254923,
254925,
},
["Raid - Xal'atath - 02"] = {
252988,
252993,
},
["Raid - Xal'atath - 03"] = {
252989,
252994,
},
["Raid - Xal'atath - 04"] = {
252990,
252995,
},
["Raid - Xal'atath - 05"] = {
252991,
252996,
},
["Raid - Xal'atath - 06"] = {
252992,
252997,
},
["Bug ID: 501763"] = {
252998,
},
["AI Cast - Summon Thun'ka the Witherer"] = {
253009,
},
["Profanar Altar"] = {
253010,
},
["Ativar Reação de Alleria"] = {
253013,
},
["Raiva de Gul'dan"] = {
253014,
257926,
},
["Presença do Comandante"] = {
315168,
315309,
},
["Talho Sanguinário"] = {
253028,
},
["Golpe de Arpão"] = {
253030,
455430,
},
["Entrar no Grupo do Evocador"] = {
253031,
},
["Cancelar Andança do Caos"] = {
253034,
},
["Chamar Pterrordax"] = {
253041,
281048,
},
["Praticar Investida"] = {
253044,
},
["Louvor a Thun'ka"] = {
253045,
},
["Libertando RP"] = {
253047,
},
["Colossus Trigger"] = {
253053,
253067,
253091,
},
["Battle Suit Firing at Fel Reaver Cosmetic"] = {
253060,
253062,
253066,
},
["AI Cast - Communing"] = {
253063,
253766,
},
["Arco do Abutre"] = {
253064,
},
["Expor Ferida"] = {
253077,
},
["Cutilada Feroz"] = {
253079,
},
["Montar em Rosa"] = {
253086,
290230,
},
["Reacendido"] = {
253101,
},
["Retorno a Dazar'alor"] = {
253104,
},
["Placas de Casco Reforçadas com Monelita"] = {
253110,
267557,
286015,
},
["Estribos Reforçados com Monelita"] = {
253112,
267559,
286017,
286018,
},
["Escudo Reforçado com Monelita"] = {
253113,
},
["Escudo de Tempestaço"] = {
253116,
253117,
},
["Abotocador Magnético"] = {
253122,
},
["Alfanje Reforçado com Monelita"] = {
253125,
},
["9.0 Blacksmithing - Modified Crafting Reagent 02"] = {
253129,
},
["Quebra-deque Reforçado com Monelita"] = {
253132,
},
["Espadão Reforçado com Monelita"] = {
253135,
},
["Estoque Reforçado com Monelita"] = {
253138,
},
["Arma de Haste Reforçada com Monelita"] = {
253141,
},
["Magilâmina do Combatente Honorável"] = {
256786,
},
["Regulador Atitudinal de Precisão"] = {
253150,
253151,
},
["Adaga de Tempestaço"] = {
253156,
253157,
},
["Lança de Tempestaço"] = {
253159,
253160,
},
["Peitoral Reforçado com Monelita"] = {
253162,
},
["Botas Reforçadas com Monelita"] = {
253165,
},
["Manoplas Reforçadas com Monelita"] = {
253168,
},
["Elmo Reforçado com Monelita"] = {
253171,
},
["Grevas Reforçadas com Monelita"] = {
253174,
},
["Brafoneiras Reforçadas com Monelita"] = {
253177,
},
["Cinta Reforçada com Monelita"] = {
253180,
},
["Guarda-braços Reforçados com Monelita"] = {
253183,
},
["Guarda-pernas de Tempestaço"] = {
253186,
},
["Cinturão de Tempestaço"] = {
253190,
},
["Fechar Portais"] = {
253199,
},
["Irritar Garraérea"] = {
253204,
},
["Khaz'gorian Hammer - Aura (DNT)"] = {
296048,
},
["Ping Priestess"] = {
253208,
253209,
253212,
},
["Consumir Chama"] = {
253211,
444088,
},
["Aterrissagem do Traje de Batalha"] = {
253214,
253832,
},
["Flamestouro"] = {
253217,
},
["É Hora do Show"] = {
253231,
258649,
},
["Alleria Elfo Caótico Lançar Transformação"] = {
253233,
253234,
},
["Evocar Majo"] = {
253237,
},
["Ataque Impiedoso"] = {
253239,
253279,
344956,
344957,
409983,
},
["Estripando"] = {
253245,
},
["Evocar Joma"] = {
253247,
},
["Bombardeio da Legião"] = {
256327,
},
["Recolhendo"] = {
253249,
253270,
259055,
272612,
},
["Impacto Ártico"] = {
253257,
420171,
},
["Ciclo da Legião"] = {
253260,
},
["Fervor da Legião"] = {
253261,
},
["Mente em Expansão"] = {
253262,
},
["Rupturing Singularity Stalker Visual"] = {
253267,
},
["Medo de Poz'ga"] = {
253271,
253272,
},
["Aceitar Missão Validade"] = {
253274,
272917,
273440,
},
["Dar Peixes"] = {
253283,
},
["Majo Cavalga Cavalo"] = {
253294,
},
["Board Vehicle - Trip 002"] = {
253298,
},
["Pensador Célere"] = {
253299,
},
["Teleport Visuals"] = {
253303,
},
["Minas de Fogo"] = {
253320,
256025,
},
["Harpoon Jab Visual"] = {
253319,
},
["Legado de Gorshalak"] = {
255987,
},
["Escudo do Vindicante"] = {
253331,
},
["Depósito de Monelita"] = {
253333,
253334,
253335,
},
["Depósito de Prata Procelosa"] = {
253336,
253337,
253338,
},
["Depósito de Platina"] = {
253339,
253340,
253341,
},
["Jazida de Monelita"] = {
253342,
253343,
253344,
},
["Jazida de Prata Procelosa"] = {
253345,
253346,
253347,
},
["Técnica de mineração: Depósito de Monelita (Grau 1)"] = {
253349,
},
["Técnica de mineração: Depósito de Monelita (Grau 2)"] = {
253350,
},
["Técnica de mineração: Depósito de Monelita (Grau 3)"] = {
253351,
},
["Técnica de mineração: Depósito de Prata Procelosa (Grau 1)"] = {
253352,
},
["Técnica de mineração: Depósito de Prata Procelosa (Grau 2)"] = {
253353,
},
["Técnica de mineração: Depósito de Prata Procelosa (Grau 3)"] = {
253354,
},
["Técnica de mineração: Depósito de Platina (Grau 1)"] = {
253355,
},
["Técnica de mineração: Depósito de Platina (Grau 2)"] = {
253356,
},
["Técnica de mineração: Depósito de Platina (Grau 3)"] = {
253357,
},
["Técnica de mineração: Jazida de Monelita (Grau 1)"] = {
253358,
},
["Técnica de mineração: Jazida de Monelita (Grau 2)"] = {
253359,
},
["Técnica de mineração: Jazida de Monelita (Grau 3)"] = {
253360,
},
["Técnica de mineração: Jazida de Prata Procelosa (Grau 1)"] = {
253361,
},
["Técnica de mineração: Jazida de Prata Procelosa (Grau 2)"] = {
253362,
},
["Técnica de mineração: Jazida de Prata Procelosa (Grau 3)"] = {
253363,
},
["Equipamentos em Krokuun"] = {
253365,
},
["Missões em Krokuun"] = {
253368,
},
["Equipamento de Eredath"] = {
253369,
},
["Missões de Eredath"] = {
253370,
},
["Equipamentos dos Forjados a Luz"] = {
253375,
},
["Missões dos Forjado a Luz"] = {
253376,
},
["Mestre das Runas"] = {
253381,
},
["Veterano de Guerra"] = {
253382,
279423,
},
["Lâmina com Peso Extra"] = {
253383,
347227,
},
["Cancelar Ataque Psíquico"] = {
253386,
},
["Maldição de Jani"] = {
253391,
253420,
262388,
262414,
262574,
262575,
263002,
263003,
266309,
266311,
268290,
268291,
273416,
},
["O Grandioso"] = {
253394,
253395,
},
["Comunhão com Jani"] = {
253397,
262169,
262409,
262563,
262918,
262933,
262954,
262971,
262978,
262998,
266123,
266165,
266189,
266283,
268252,
289079,
294105,
},
["Morder Nokano"] = {
253398,
},
["Destruído"] = {
253406,
377941,
390443,
438437,
},
["Sinalizador Forjado a Luz: Campos Estilhaçados"] = {
253409,
},
["Sinalizador Forjado a Luz: Ermos Antoranos"] = {
253410,
},
["Eonar Cosmetic Globe"] = {
253411,
},
["Sinalizador Forjado a Luz: Ponto de Apoio da Luz"] = {
253412,
},
["Sinalizador Forjado a Luz: O Covil Velado"] = {
253413,
},
["Curse of Jani Wrap Up"] = {
253414,
253415,
268292,
268293,
},
["Ping Dog to Fetch"] = {
253419,
},
["Cancelar Aproximação do Chefe Aggramar"] = {
253426,
},
["Kill Credit: Meerah"] = {
253427,
265470,
},
["Muro de Ferro"] = {
253428,
},
["Preces Atendidas"] = {
253437,
391387,
394289,
},
["Criar Gerador de Portais do Andarilho do Éter"] = {
253439,
},
["Esperança Perpétua"] = {
253443,
},
["Throw Bolas Visual"] = {
253495,
},
["Advertência: eu sou um jogador, siga-me"] = {
253496,
},
["Evocar Lorde Kennings"] = {
253497,
},
["Estilo"] = {
253498,
},
["Limpeza da Comunhão com Jani"] = {
253499,
262170,
},
["Summon Cooper"] = {
253500,
},
["Kennings Está Por Perto"] = {
253501,
},
["_JKL - Mirror Player Visual Test"] = {
253503,
},
["Potencialização do Bando de Guerra"] = {
253507,
},
["Mordida Sêxtupla"] = {
253516,
},
["Heroic Leap"] = {
253519,
253521,
},
["Sopro do Vigilante"] = {
253527,
},
["Muralha do Defensor"] = {
253528,
253535,
},
["Lançamento Reverso de Montar em Cooper"] = {
253529,
},
["Evocar Alvo de Corrupção - Lado da Guerra"] = {
253533,
},
["Bombardeio Infernal"] = {
253537,
253541,
253542,
253559,
253560,
253561,
},
["Horse Show Master Aura"] = {
253540,
},
["Pontos de Alvo de Gnoll"] = {
253551,
253591,
},
["General Trigger 22"] = {
253556,
},
["General Trigger 33"] = {
253557,
},
["General Trigger 44"] = {
253558,
},
["Estrela da Ruína"] = {
253568,
},
["Evocar Bella"] = {
253565,
253720,
},
["Carregar Esporumelo"] = {
253566,
},
["Barganhar"] = {
253567,
},
["Class Interaction"] = {
253572,
},
["Spore Stalk Interaction"] = {
253573,
},
["Rolamento de Ranishu"] = {
253574,
262456,
},
["Pele Regenerativa"] = {
253575,
},
["Evocar Espírito de Acólito"] = {
253576,
},
["Evocar Alvo de Corrupção - Lado do Lançador"] = {
253577,
},
["Oferenda de Jorak"] = {
253587,
},
["Geração de Holograma"] = {
253589,
},
["Passagem de Magura"] = {
253596,
},
["Achievement Trigger"] = {
253604,
},
["Argus Dungeon WQ Dungeon Creature Intro 01"] = {
253608,
},
["Argus Dungeon WQ Dungeon Creature Intro 02"] = {
253615,
},
["Argus Dungeon WQ Dungeon Creature Intro 03"] = {
253616,
},
["Argus Dungeon WQ Dungeon Rift Intro 01"] = {
253617,
},
["Argus Dungeon WQ Dungeon Rift Intro 02"] = {
253618,
},
["Argus Dungeon WQ Dungeon Creature Outro 01"] = {
253619,
},
["Argus Dungeon WQ Dungeon Creature Outro 02"] = {
253620,
},
["Argus Dungeon WQ Dungeon Creature Outro 03"] = {
253621,
},
["Argus Dungeon WQ Dungeon Rift Outro 01"] = {
253622,
},
["Argus Dungeon WQ Dungeon Rift Outro 02"] = {
253623,
},
["Dummy - Can Fite"] = {
253630,
253635,
},
["Teleporte da Legião em Marcha"] = {
253636,
},
["Hanging Fiend Trigger"] = {
253642,
253732,
},
["Iniciar Cenário de Desbloqueio"] = {
253643,
253751,
255266,
273325,
274462,
279743,
279815,
},
["Teleportar Jogadores para Superfície de Eredath"] = {
253646,
254212,
254899,
},
["Lightly Roasted Cleanup"] = {
253658,
},
["Iniciar Apresentação"] = {
253659,
},
["Summon P Vis Vehicle"] = {
253668,
},
["Evocar Adversário"] = {
253669,
255336,
262608,
},
["Despawn Ping"] = {
253670,
275248,
},
["Pontuação"] = {
253689,
376285,
},
["Trovejante"] = {
253694,
396363,
396402,
396428,
396429,
397359,
397398,
1250726,
},
["Evocar Ajudante de Senhor do Caos"] = {
253698,
},
["Glifo de Tortura"] = {
253699,
},
["Alpinista de Osso"] = {
253702,
},
["Banir Arauto da Ruína"] = {
253706,
253727,
},
["Amarras de Tortura"] = {
253708,
},
["Credit - Supplies Recovered"] = {
253716,
},
["Credit - Barrel Recovered"] = {
253717,
},
["Credit - Lockbox Recovered"] = {
253718,
},
["Credit - Bucket Recovered"] = {
253719,
},
["Baluarte da Urucubaca"] = {
253721,
258653,
268931,
},
["Obter Pontuação do Cavalgante"] = {
253722,
},
["Evocar Alvo de Gnoll"] = {
253726,
},
["Módulo de Recriação"] = {
253729,
256389,
},
["Friálgida"] = {
253730,
},
["General Trigger 55"] = {
253734,
},
["Descuido"] = {
253877,
253882,
253885,
253886,
253887,
},
["Inside Dark Ritual Rune 1"] = {
253740,
},
["Hanging Fiend Cosmetic"] = {
253741,
253742,
},
["Inside Dark Ritual Rune 2"] = {
253743,
},
["Inside Dark Ritual Rune 3"] = {
253744,
},
["Evocação em Massa de Alvos Gnolls"] = {
253746,
},
["Tacar Cascalho"] = {
253749,
},
["Orbe da Vida"] = {
253754,
254155,
254156,
254157,
254158,
},
["Bloqueador de Conversa"] = {
253762,
},
["000"] = {
253764,
},
["Doug Test - Reorigination Module"] = {
253769,
},
["Akunda Fala"] = {
253770,
},
["Control Active 1"] = {
253775,
},
["Control Inactive 1"] = {
253779,
},
["Control Active 2"] = {
253780,
},
["Control Active 3"] = {
253781,
},
["Control Inactive 2"] = {
253782,
},
["Control Inactive 3"] = {
253783,
},
["Causando Caos"] = {
253789,
},
["Fingir de Morto Permanente (Terreno, Não Rastreável, Imune)"] = {
253798,
},
["Caçador do Caos"] = {
1215372,
},
["Fluxo do Sangue"] = {
253803,
},
["Abraço do Caos"] = {
283156,
283665,
284734,
286769,
312933,
435041,
445902,
449625,
},
["Chamando Mecatraje"] = {
253829,
253830,
253935,
253936,
},
["Eletrocozimento"] = {
253831,
},
["Fim do Crepúsculo"] = {
253849,
253850,
},
["Trompa de Guerra da Montanha"] = {
253908,
272923,
},
["Kill Credit: Enter The Eternal Spring"] = {
253856,
},
["Eating Contest Champion"] = {
253860,
},
["Acusar"] = {
253861,
253864,
},
["Rei Nhac-nhac"] = {
253863,
},
["WRONG"] = {
253869,
},
["Escolher Colmilhuda"] = {
253870,
},
["Toque de G'huun"] = {
253876,
262972,
},
["Escolher Rompe-água"] = {
253878,
},
["Dissolve In/Out Test"] = {
253883,
},
["Barragem Debilitante"] = {
253890,
253891,
},
["Dádiva do Mar"] = {
257306,
1222913,
},
["Rompe-água Morre"] = {
253892,
},
["Máscara de Ranishu Roubada"] = {
253893,
},
["Colmilhuda Morre"] = {
253899,
},
["Rebellious Drudge Aura"] = {
253904,
},
["Trigger Drudge"] = {
253905,
254077,
},
["Teleporte para a Nave de Vishax"] = {
253910,
},
["Teleporte de saída da Nave de Vishax"] = {
253911,
},
["Destruir Vida Selvagem"] = {
253919,
253920,
253922,
253923,
253943,
253945,
253946,
253959,
},
["Clarão do Caos"] = {
310390,
310393,
310396,
310404,
},
["Retorno à Escuridão"] = {
253933,
253934,
},
["Saliva Sombria"] = {
253939,
253940,
},
["Revelar"] = {
253947,
254382,
263655,
312732,
362962,
365803,
373128,
376656,
376663,
394292,
412237,
418492,
425627,
1255211,
},
["Kill Credit: Trial Passed"] = {
253954,
},
["Trono Ardente"] = {
253955,
},
["Cosmetic - Water Beam Channel (with Anim)"] = {
253961,
},
["Matar Bode"] = {
253962,
},
["Eonar Cosmetic Flower Growth"] = {
253964,
},
["Yeti Morto"] = {
253965,
},
["Ritual de Vime"] = {
253970,
},
["Uivo de Terror"] = {
253971,
},
["Emissor de Portal Instável"] = {
253992,
},
["Bookcase Visual"] = {
253981,
},
["Máscara do Devorador Ranishu"] = {
253986,
},
["Levantando Poeira"] = {
253988,
253989,
269184,
},
["Enfeitiçado"] = {
253996,
254001,
257881,
259634,
259635,
259712,
259716,
273813,
281391,
414396,
1255268,
},
["Alimentar o Rei Nhac-nhac"] = {
254010,
},
["Alertar Jogadores de Erupção Etérea"] = {
253999,
},
["Teleporte de Ajudante dos Esgotos de Dalaran"] = {
254013,
},
["Cancelar Projétil"] = {
254019,
},
["Mortalha Escurecida"] = {
254020,
},
["Summon Ranishu Swarmer"] = {
254023,
},
["Kill Credit: Trolls Questioned"] = {
254025,
},
["Criar Osso de Demônio"] = {
254030,
},
["Criar Osso de Ur'zul"] = {
254031,
},
["Onda Vingativa"] = {
254036,
},
["Criar Osso de Diabrete"] = {
254033,
},
["Criar Efígie de Ossos"] = {
254037,
},
["Guinchado Estilhaçante"] = {
254044,
411309,
},
["Crack Shot!"] = {
254048,
},
["Quebrar Presa"] = {
254053,
},
["Cartola de Bolinho"] = {
254059,
},
["Bolinho!"] = {
254060,
254061,
},
["Saprish de Véu de Inverno"] = {
254068,
},
["Open Door"] = {
254073,
},
["Varimatras de Véu de Inverno"] = {
254076,
},
["Disgusting Feast Spawn Visual"] = {
254078,
},
["Esmagamento Umbrático"] = {
254079,
254091,
254092,
272478,
272485,
272488,
},
["Runa Augari"] = {
254086,
},
["Conversa: Direções"] = {
254087,
},
["Conversa: Zumbis"] = {
254088,
},
["Empurrar Pelo Ensanguentado"] = {
254090,
},
["Base do Tentáculo"] = {
254095,
271955,
},
["Mother Rosula Hint Area"] = {
254098,
},
["Evocar Alvo de Zepelim"] = {
254103,
281187,
},
["Caixa de Entidades Maculadas pelo Caos"] = {
254110,
254112,
254113,
254114,
254115,
254116,
254117,
254118,
},
["Provar Banquete Nojento"] = {
254109,
},
["Crisol de Eterluz"] = {
254111,
},
["Kill Credit: Ranah"] = {
254120,
},
["Masmorra: Sede do Triunvirato"] = {
254121,
},
["Spawn Elementals"] = {
254124,
},
["Maintain Summon - Alleria"] = {
254126,
},
["Pergaminho Selado"] = {
254129,
},
["Pod Passenger Cover"] = {
254132,
},
["Summon Mythic Bats Periodic"] = {
254133,
},
["Mojo Envenenado"] = {
254134,
},
["Summon Ranishu Swarmer Follower"] = {
254138,
},
["Ping Threat List"] = {
254139,
256031,
},
["Alta-sacerdotisa Zenja"] = {
254140,
},
["Ping Arkhaan"] = {
254146,
255192,
},
["Pega o Jantar!"] = {
254152,
},
["Urso-cinzento Esfolado"] = {
254159,
},
["Lifebinder Construct Visual"] = {
254167,
},
["Pisada Sísmica"] = {
254168,
333827,
1257517,
1260175,
},
["Evocar Lucília"] = {
254171,
},
["Pergaminho de Combustão"] = {
254184,
254726,
267321,
279534,
},
["Explosão do Ritual de Sangue"] = {
254189,
},
["Gatilho de Área de Anjo Pranteador"] = {
254191,
},
["Trogg Amarrado"] = {
254193,
},
["Dano ao Arrastar Trogg"] = {
254205,
},
["Aperto Sangrento"] = {
254207,
254241,
254246,
254247,
254248,
},
["Zelo aos Mortos"] = {
254208,
},
["Drag Trogg Damage Periodic"] = {
254209,
},
["Fora de Vista"] = {
254214,
362956,
},
["Fel Dissolve Out"] = {
254220,
257307,
},
["Suspensão da Execução Retirada"] = {
254223,
},
["Glifo da Cria da Luz"] = {
254225,
},
["Filho do Caos"] = {
1244618,
1244619,
},
["Glifo do Filho do Caos"] = {
254233,
},
["Glifo da Absolvição Sombria"] = {
254236,
},
["Determinado"] = {
254250,
288021,
},
["Evocar Torga"] = {
254254,
},
["Grito Voraz"] = {
254266,
},
["PTR End Game Cheat"] = {
254274,
},
["Ventilação"] = {
254275,
254277,
},
["Gorja Escravizadora"] = {
254278,
},
["Mandíbula Serrilhada"] = {
254280,
256715,
261976,
264209,
264210,
277309,
453947,
},
["Teleportar Jogadores para Vindicaar em Argus"] = {
254282,
},
["Jarra de Mojo"] = {
254283,
},
["Check if part 5 quests have been accepted"] = {
254284,
},
["Víbora Atacante"] = {
254285,
},
["Board Vehicle - Trip 003"] = {
254300,
},
["Check if part 6 quests have been accepted"] = {
254305,
},
["Força da Montanha"] = {
254308,
437068,
},
["Proteção Augari"] = {
254310,
},
["Titans Assemble Movie"] = {
254311,
},
["Event - Frostmange Engaged"] = {
254313,
},
["Chefe Aggramar derrotado"] = {
254315,
},
["Spider Conversation"] = {
254321,
},
["Soul Transfer Cosmetic"] = {
254322,
},
["Check if part 7 quests have been accepted"] = {
254324,
},
["Barreira da Morte"] = {
254326,
},
["Totem Santificador Colocado"] = {
254330,
},
["Tower Fire Visual"] = {
254336,
},
["Manter Posições"] = {
254339,
298193,
298204,
298351,
298352,
299274,
299277,
},
["Saltar em Hir'eek"] = {
254343,
},
["Expurgo Sagrado"] = {
254345,
254349,
},
["Play Scene: Vindicaar Shoots Wall"] = {
254355,
},
["Cutucar Ju'ngo"] = {
254358,
},
["Toque do Deus do Sangue"] = {
254359,
},
["Add Spawn"] = {
254363,
},
["Explosão de Jun'go"] = {
254367,
},
["Canalizar Raio"] = {
254369,
258205,
262995,
265515,
265673,
269382,
270890,
272175,
390777,
},
["Impacto de Laser"] = {
254377,
254378,
267897,
275450,
275451,
275737,
275738,
},
["Saquear"] = {
254389,
271755,
325798,
1261772,
},
["Aprender Explorar Argus"] = {
254390,
},
["Explorador de Argus"] = {
254392,
1262734,
},
["Liberar Escuridão"] = {
474107,
},
["Lírio-fúnebre"] = {
254395,
},
["Pergaminho do Eterno Retorno"] = {
268031,
},
["Tornar-se Torga"] = {
254401,
},
["Eterno Retorno"] = {
254404,
},
["Cubo da Descoberta"] = {
254406,
},
["Major Corrupting Circle Credit"] = {
254407,
},
["Tornar-se Torga Bebê"] = {
254408,
},
["Ping Elemental Spawn"] = {
254426,
},
["Transição de Visão da Tumba"] = {
254433,
},
["7.3 Raid World Boss Bonus Roll"] = {
254434,
254436,
254438,
254440,
254442,
254445,
},
["7.3 Raid World Boss - Bonus Roll Prompt"] = {
254435,
254437,
254439,
254441,
254443,
254446,
},
["Pontos de Grito Passados 0"] = {
254447,
},
["Proteção a Fogovil"] = {
254448,
},
["Apito de Voo Aprimorado"] = {
254462,
},
["Poça Conspurcada"] = {
254463,
},
["Bridão do Corcel Valoroso"] = {
254465,
},
["Bridão do Corcel Vingativo"] = {
254467,
},
["Bridão do Corcel Vigilante"] = {
254469,
},
["Bridão do Corcel Dourado"] = {
254475,
},
["Butim Roubado"] = {
254484,
},
["Runa de Poder Roxa"] = {
254487,
},
["Runa de Poder Verde"] = {
254488,
},
["Runa de Poder Laranja"] = {
254489,
},
["Voar Para Fora do Covil de Hir'eek"] = {
254490,
},
["Minor Corrupting Circle Credit"] = {
254492,
},
["Adorador de Bwonsamdi Profanado"] = {
254493,
},
["Salto Assustador"] = {
254496,
254500,
254501,
254502,
},
["Mergulhar Fundo"] = {
254497,
},
["1Raid Transition 01"] = {
254498,
},
["Raid Transition 02"] = {
254499,
},
["Devolver Luminosfera"] = {
254504,
},
["Voltar a Zo'bal"] = {
254505,
},
["Canhão Enânico"] = {
254516,
},
["Areia Luzente"] = {
254519,
},
["Território Hostil"] = {
254536,
},
["Vindicante Elevado"] = {
254539,
},
["7.3 Raid - Antorus - Push Loot - Boss 11"] = {
254540,
},
["7.3 Raid - Antorus - Push Loot - Boss 05"] = {
254542,
},
["Estilhaçar Efígie"] = {
254551,
},
["Cancel Deathcursed"] = {
254558,
255675,
},
["Conversation: Fire!"] = {
254561,
},
["Conversation: Assassins Spotted"] = {
254563,
},
["Summon Whisper Stalker"] = {
254569,
},
["Cavalgar Fera de Batalha"] = {
254571,
254832,
},
["Chapéu-Escudo Murloc"] = {
254572,
},
["Penitência do Profeta"] = {
254573,
},
["O Signo do Despertar"] = {
254576,
},
["Dádiva dos Constantes"] = {
254591,
},
["+6 Pesca"] = {
254605,
},
["Event Throttle"] = {
254627,
},
["Credit - Feed Burned"] = {
254647,
},
["Approach Varimathras"] = {
254650,
},
["Teleporte para o Lócus do Observador"] = {
254665,
},
["Teleporte do Lócus do Observador"] = {
254666,
254669,
},
["Conversa: Última Vez, em Eredath"] = {
254668,
},
["Pet Cosmetic"] = {
254675,
254676,
254678,
254679,
254680,
254681,
254682,
254683,
254684,
254685,
254686,
254687,
254688,
254689,
254690,
254691,
254692,
254693,
254829,
255032,
255390,
255391,
256642,
256643,
260613,
},
["Summon Subdued Exile"] = {
254704,
},
["Kill Summoned Combatant"] = {
254705,
254709,
},
["Dádiva do Portaluz"] = {
254707,
},
["Shield Bash Summoned Combatant"] = {
254708,
},
["Extraindo Núcleo"] = {
254710,
},
["Ataque Descendente"] = {
254711,
317894,
},
["Fumaça Enganadora"] = {
254716,
},
["Nova Defeituosa"] = {
254718,
},
["Summon Soultainted Cobra"] = {
254721,
},
["Harmonizando Cristal"] = {
254722,
},
["Flanquear"] = {
254724,
1256938,
},
["Açoitamento Sombrio"] = {
254727,
254732,
260256,
},
["Baine Visuals"] = {
254729,
},
["Murmúrios do Reino"] = {
254730,
},
["Vindicar"] = {
254736,
},
["Cosmetic - Yellow Crystal Cosmetic Aura"] = {
254737,
},
["Abrir Rochas"] = {
254743,
},
["Liberação do Caos"] = {
254744,
1278148,
},
["S.F.E. Interceptor Passive"] = {
254753,
},
["Backpack Credit"] = {
254754,
},
["Journal Found Credit"] = {
254755,
},
["Uuna"] = {
260548,
260576,
260578,
262319,
},
["Argus Intro"] = {
254765,
},
["Ressurreição de Xi'ra"] = {
254766,
},
["Alleria's Encounter"] = {
254768,
},
["Mandar Marcus Andar até Loc B"] = {
254770,
},
["Golpe Reverberante Potencializado"] = {
254795,
},
["Bomba Diabólica Potencializada"] = {
254796,
},
["Arruinador Potencializado"] = {
254797,
},
["COSMETIC - Arcane Dissolve Out"] = {
254799,
1244360,
},
["Fúria dos Antigos"] = {
254801,
},
["Credit - Trap Sprung"] = {
254804,
},
["Libertar T'Paartos"] = {
254819,
255084,
},
["Set ImmuneNPC ON"] = {
254815,
},
["Presas de Rasgatripa"] = {
254818,
},
["Spawn Relic Elementals"] = {
254821,
},
["Gerar Relíquia"] = {
254822,
},
["Abandonar Combate"] = {
254823,
290601,
},
["Vontade Trovejante"] = {
254871,
},
["Segurando Caneca Vazia"] = {
254878,
267324,
},
["Peixe Fresco"] = {
384842,
384847,
384848,
385492,
},
["Raid - Aluneth  - 01"] = {
254902,
},
["Raid - Aluneth - 01"] = {
254903,
},
["Revitalizar Obelisco Espiritual"] = {
254904,
},
["Raid - Aluneth  - 02"] = {
254905,
},
["Raid - Aluneth  - 03"] = {
254906,
},
["Raid - Aluneth  - 04"] = {
254907,
},
["Raid - Aluneth  - 05"] = {
254908,
},
["Raid - Aluneth - 02"] = {
254909,
},
["Raid - Aluneth - 03"] = {
254910,
},
["Raid - Aluneth - 04"] = {
254911,
},
["Raid - Aluneth - 05"] = {
254912,
},
["Mordida Tripla"] = {
330676,
330677,
388688,
1248434,
1248436,
},
["Comerciante de Linguiça Amaldiçoado"] = {
254930,
},
["Espíritos Velem por Você"] = {
254931,
255728,
},
["Corda Improvisada"] = {
254941,
},
["Ossos Petrificados"] = {
254945,
},
["Suicídio de T-Rex Esquelético Gigante"] = {
254947,
},
["Constructo Forjado em Almas"] = {
254973,
},
["Borrifo de Moeda"] = {
254960,
267138,
},
["Maestria em Bater Carteiras"] = {
254975,
},
["Bola de Raios"] = {
254976,
254985,
254986,
254987,
254988,
254989,
258209,
471323,
471333,
471337,
},
["Máquina Voadora Portátil"] = {
254977,
},
["Disparo de Raio"] = {
260740,
},
["Spawn Skeleton - NOT USED"] = {
254984,
},
["Recompensa Bônus da Arena"] = {
254990,
255025,
},
["Testing"] = {
254997,
},
["Velho Rotana"] = {
254998,
271238,
},
["Memória de Zem'lan"] = {
255000,
255027,
},
["Tripunhalada"] = {
255009,
},
["Pele de Cobra"] = {
255012,
},
["Carry Crate Cosmetic"] = {
255013,
},
["Credit - Jar Found"] = {
255014,
},
["Queimando Efígie"] = {
255031,
255033,
255036,
},
["Herborismo de Kul Tiraz"] = {
265833,
},
["Mineração de Kul Tiraz"] = {
265852,
},
["Hologramificar (Azul, 70% Alfa, Sem Entrada)"] = {
255042,
},
["Frenesi Lunar"] = {
255046,
},
["Chamando de Zardrax"] = {
255052,
},
["Quebrador de Inimigos Potencializado"] = {
255059,
255060,
},
["Esfolamento de Kul Tiraz"] = {
265870,
},
["Regresso Veloz"] = {
255067,
},
["Criação Ágil"] = {
255069,
},
["Selo de Acerto Crítico"] = {
255086,
},
["Selo de Aceleração"] = {
255087,
},
["Selo de Maestria"] = {
255088,
},
["Selo de Versatilidade"] = {
255089,
},
["Pacto de Acerto Crítico"] = {
255090,
},
["Pacto de Aceleração"] = {
255091,
},
["Pacto de Maestria"] = {
255092,
},
["Pacto de Versatilidade"] = {
255093,
},
["Pré-requisito de Fase"] = {
255080,
263954,
},
["Aura de Vínculo Externo"] = {
255081,
},
["Sumiço de Zardrax"] = {
255083,
},
["Paráxis Chegando"] = {
255102,
},
["Surto Costeiro"] = {
255104,
255148,
},
["9.0 Blacksmithing - Modified Crafting Reagent 03"] = {
255106,
},
["9.0 Blacksmithing - Modified Crafting Reagent 04"] = {
255107,
},
["Drenagem"] = {
255111,
294129,
294162,
321107,
322695,
336181,
336193,
337276,
337371,
360930,
},
["Resistência do Andarilho"] = {
255114,
},
["Concedendo Poder"] = {
255125,
},
["Laranja"] = {
466242,
},
["Torrente dos Elementos"] = {
255130,
255150,
267685,
},
["AI Cast - Zem'lan Bone Pile"] = {
255133,
},
["Ataque da Força Tempestuosa"] = {
255142,
255151,
267612,
376758,
},
["Golpes Decepadores"] = {
255144,
255146,
277312,
277315,
},
["Abrir Baú Augari"] = {
255145,
},
["Campo de Batalha: Portal Sangrento"] = {
255154,
},
["Ping Vehicle Units"] = {
255156,
},
["Update Phase Shift (Player)"] = {
255157,
},
["Remover Vodu do Inferno"] = {
255174,
},
["Garras do Terror"] = {
255189,
404743,
404744,
406597,
},
["Forja da Luz"] = {
255191,
255650,
},
["Portas Gigantes"] = {
255193,
},
["Ping Adds"] = {
255195,
},
["Rei-pirata Zem'lan"] = {
255196,
},
["Avatar de Aggramar"] = {
255199,
},
["Dádiva de Aggramar"] = {
255200,
},
["Sacrifício de Aggramar"] = {
255201,
},
["Sacrificar Jamboya"] = {
255202,
},
["Coleta de Sangue, Potencializador de Zardrax"] = {
255204,
},
["8.0 Carry Log"] = {
255205,
430135,
},
["Battle Scene Static"] = {
255219,
},
["Sifonar Sangue"] = {
1295229,
},
["Dádiva da Rainha"] = {
302268,
},
["Polimorfado"] = {
386368,
393769,
459457,
1259621,
1259622,
1259623,
1259624,
1292634,
1292635,
1292636,
1292637,
1292638,
1292644,
},
["Pele Refletiva"] = {
255229,
},
["Argus Outro"] = {
255233,
255235,
},
["Give Kill Credit"] = {
255238,
257755,
276022,
},
["Pique de Grogue Aguado"] = {
255243,
},
["Exploding Aura"] = {
255250,
},
["F.R.I.T.O."] = {
255392,
255393,
},
["Remando (Esquerda)"] = {
255263,
269246,
},
["Battle Scene War Council Alive"] = {
255264,
},
["Tripulação Pirata (Bicorne, Azul)"] = {
255267,
},
["Projeção de Filactério"] = {
255268,
},
["Spirit of Redemption"] = {
255270,
},
["Intendente Tulmac"] = {
255272,
},
["Capitão Pirata (Azul)"] = {
255273,
},
["Tripulação Pirata (Tapa-olho)"] = {
255275,
},
["Raiva Canibal"] = {
255276,
},
["Tripulação Pirata (Tapa-olho, Esquerdo)"] = {
255277,
},
["Dissolução de Kel'vax"] = {
255278,
},
["Giro Rodopiante"] = {
255279,
255282,
255307,
255308,
337351,
337352,
},
["Imediato Pirata (Azul)"] = {
255280,
},
["Battle Scene War Council Defeated"] = {
255287,
},
["Drenando Essência"] = {
255289,
},
["Battle Scene Portal Keeper Defeated"] = {
255291,
},
["Segurando Placa de Pirata"] = {
255292,
},
["Vinculado a Bwonsamdi"] = {
255293,
},
["Dissolução de Seguidor de Bwonsamdi"] = {
255295,
},
["Voadora Giratória"] = {
255300,
255303,
255305,
},
["Aman'thul Energy Controller"] = {
255306,
},
["Self Combat Ping"] = {
255333,
255334,
255340,
},
["Evocar Veículo P Vis"] = {
255337,
},
["Block Ping"] = {
255338,
},
["Grapple Ping"] = {
255339,
},
["AI Cast - Sumber's Totem"] = {
255346,
},
["Jarra"] = {
255351,
},
["Ossos Ressecados Ancestrais"] = {
255365,
255444,
},
["Sethrak - Pronto para o Combate"] = {
255367,
},
["Summon Dolly"] = {
255368,
},
["Boneca está Perto"] = {
255369,
},
["Ataque Corpo a Corpo de Sethrak"] = {
255370,
},
["Visão Aterrorizante"] = {
282521,
},
["Summon Dot"] = {
255376,
},
["Biriba está Perto"] = {
255377,
},
["Hipopótamo da Tripulação Pirata"] = {
255382,
},
["Máscara Tiki de Murloc"] = {
255383,
},
["Treino de Ataque Corpo a Corpo de Sethrak"] = {
255385,
},
["Seguir"] = {
255386,
1233996,
},
["Mochila-foguete do Ferriny"] = {
255389,
},
["Vetor da Peste Termoacelerado"] = {
255395,
255396,
},
["Granada Abotocadora Orgânica"] = {
255407,
255408,
},
["Atirar no Homem de Vime"] = {
255416,
},
["Bizmo's Bountiful Bag of Bombs Aura"] = {
255417,
},
["Vulnerabilidade Física"] = {
255418,
},
["Vulnerabilidade ao Sagrado"] = {
255419,
283476,
},
["Pisão de Guerra"] = {
255424,
},
["Shoot Wickerman Trigger"] = {
255426,
},
["Reverse Cast Ride Vehicle"] = {
255427,
255428,
258344,
289028,
292278,
},
["Vulnerabilidade à Sombra"] = {
255430,
283493,
},
["Vulnerabilidade ao Arcano"] = {
255433,
283494,
303673,
366381,
},
["Dentes Serrilhados"] = {
255434,
454587,
},
["Mestre do Grogue"] = {
255443,
},
["Corromper Sangue"] = {
255446,
},
["Credit - large Cairn interact"] = {
255450,
},
["Elemental Cosmetic Channel"] = {
255451,
},
["Destruidor de Tempestaço Superajustado"] = {
255457,
255458,
},
["Golpe Rebelde"] = {
255461,
},
["Bouncer Area Trigger"] = {
255462,
},
["Chat Emote Passed Points 0 @ Target"] = {
255466,
},
["Pisar em Aranito Espocante"] = {
255469,
403230,
},
["Cria Sangrenta"] = {
255470,
},
["Coleção de Mascotes Interdimensionais"] = {
256080,
256082,
},
["Lâminas dos Eternos"] = {
255478,
},
["Nascido do Sangue"] = {
255479,
339578,
},
["Manter Evocação: Guardião de Filinto"] = {
255485,
},
["Ping Flynn Guardian"] = {
255487,
},
["Credit - Egg sac interact"] = {
255489,
},
["Advertência: eu sou um jogador"] = {
255490,
},
["Deslizador de Superfície XA-1000"] = {
256073,
256074,
},
["Velocidade de Corrida Aleatória"] = {
255494,
},
["Hora do Dia"] = {
255495,
264875,
267914,
267915,
274810,
274811,
274812,
313254,
1231593,
1231596,
1231597,
1231599,
},
["Espada do Cosmos"] = {
255496,
},
["Interação de Zumbi"] = {
255501,
},
["Erupção de Tocha"] = {
255508,
},
["Egg Hatch Spawn In"] = {
255509,
},
["Pontos de Invasão Maiores"] = {
255510,
},
["Presença de Bwonsamdi"] = {
255512,
275525,
341843,
},
["Ruínas de Zo'bal"] = {
255519,
},
["Void Channelling"] = {
255522,
},
["Morte de Kel'vax"] = {
255524,
},
["Golem Bom"] = {
255527,
},
["Golem Mau"] = {
255531,
},
["Poder de Zardrax Expulso"] = {
255532,
},
["Teleport In Visual"] = {
255534,
},
["Mosquete de Sucata Brilhante"] = {
255538,
255539,
},
["Canal de Vento"] = {
255540,
},
["Check For Players [DNT]"] = {
255547,
},
["Cortar Corda"] = {
255548,
},
["Lança Negra"] = {
255553,
255845,
},
["Corda Pesada"] = {
255561,
255562,
255563,
255564,
272520,
272840,
284448,
},
["Investida Frenética"] = {
255567,
260430,
265541,
299914,
299915,
299917,
357512,
},
["Cauda Açoitadora"] = {
255569,
},
["Crédito de Abate: Falar com Vorrik"] = {
255570,
},
["Entrar em Veículo de Homem de Vime"] = {
255578,
255621,
},
["Garras Douradas"] = {
255579,
255581,
},
["Expulsão"] = {
255580,
362174,
470259,
1230581,
1230592,
},
["Ouro Derretido"] = {
255583,
255584,
255591,
265915,
377017,
1218157,
1310759,
},
["Apito de Caveira Rastari"] = {
256090,
263018,
263597,
263598,
},
["Aparecimento de Monóculo"] = {
255590,
},
["Barricada Destruída"] = {
255598,
315432,
},
["Boss Emote Passed Points 0 @ Target"] = {
255600,
},
["Agarrando"] = {
255608,
},
["Mordida de Mangusto"] = {
255616,
259387,
265888,
282222,
},
["Torrente de Raios"] = {
255618,
444034,
444044,
444123,
464868,
1214322,
1238691,
},
["Caldeirão de Ouro Maculado de Sangue"] = {
255619,
},
["Usar Expressão"] = {
255623,
},
["Remover Clones"] = {
255624,
342877,
},
["Ira de Lei Shen"] = {
255625,
},
["Estocada Perfurante"] = {
255627,
271841,
},
["Pancada Trovejante"] = {
255630,
265496,
265497,
265512,
265519,
273748,
273750,
273751,
273756,
273757,
281100,
},
["Usar Pomada"] = {
255633,
},
["Desforra da Luz"] = {
255652,
},
["Orgulho de Chifre de Ferro"] = {
255655,
},
["Sabendo Usar, Não Vai Faltar"] = {
255656,
258851,
},
["Permissão para Fugir"] = {
255657,
414042,
},
["Montanhista"] = {
255658,
},
["Tenacidade Rústica"] = {
255659,
},
["História antiga"] = {
255663,
},
["Afinidade Mágica"] = {
255665,
},
["Conexão Etérea"] = {
255667,
},
["Calafrio da Noite"] = {
255668,
},
["Abraço Entrópico"] = {
255669,
470224,
1270087,
},
["Serenidade Sobrenatural"] = {
255670,
},
["Desestimulando"] = {
255671,
},
["Concentração de Caçador -40%"] = {
255677,
},
["Nota Rompedora"] = {
255680,
},
["Credit - Seething Cache"] = {
255681,
},
["Ping String ID"] = {
255682,
264756,
271308,
272101,
273039,
274370,
275321,
280495,
287516,
},
["Suporte de Área - Todas as Áreas / Gerente de Ativação de Estrutura"] = {
255686,
},
["Jorro Forçado"] = {
255687,
},
["Spell Vis Debug"] = {
255694,
},
["Expelir Vermes"] = {
255697,
},
["Dormente"] = {
255700,
319129,
353120,
384085,
428042,
446123,
468790,
},
["Summon Sandcharger"] = {
255703,
},
["Credit - Wicker Man Charmed"] = {
255707,
},
["Spawn Incited Sandcharger"] = {
255708,
},
["O Vodu"] = {
255717,
},
["Pronto"] = {
255719,
271571,
272909,
285203,
290227,
290229,
369984,
369986,
369987,
369988,
414062,
437885,
439061,
468544,
1231189,
1276189,
},
["Summon Mindsucker"] = {
255721,
},
["Ajoelhou, Tem que Curar"] = {
255727,
272673,
307389,
},
["Forçar Piloto a Mudar para Assento 2"] = {
255734,
296351,
},
["Esguicho de Colmeia"] = {
255735,
312484,
},
["Cosmetic - Vile Corruption"] = {
255739,
257894,
257896,
257898,
257907,
257909,
257910,
},
["Brutalidade da Legião"] = {
255742,
},
["Dissipar Profanação"] = {
255743,
},
["Malícia da Legião"] = {
255744,
},
["Force Driver to Abandon Vehicle"] = {
255748,
},
["Ride Hozen Hang Bunny"] = {
255749,
},
["Torrente Ululante"] = {
255751,
255752,
255753,
},
["Cosmetic - WASit02 and Drink Breakable"] = {
255756,
},
["Cosmetic - Vile Corruption Burst"] = {
255757,
},
["Cuspe da Naja"] = {
255759,
},
["Invocação de Trovão"] = {
255765,
},
["Garras de G'huun"] = {
255767,
},
["Criar Madeira Serrada +50"] = {
255774,
},
["Investida Flamejante"] = {
255780,
263244,
419196,
419203,
},
["Criar Ferro +50"] = {
255786,
},
["Cadáver Marcado"] = {
255789,
255791,
255961,
255963,
290737,
},
["GM - Hidden"] = {
255792,
},
["Ancore-me"] = {
255801,
},
["Heal Me"] = {
255806,
},
["Necropolis Ghost Scene"] = {
255807,
},
["Sirena Seletora"] = {
255808,
},
["Malho Dilacerante"] = {
255814,
270845,
319145,
472196,
1295737,
},
["Raiva do Fanático"] = {
255824,
},
["Diário de Rakera"] = {
255829,
},
["Cutucar G'huun"] = {
255850,
},
["Destrinchar Torga"] = {
255853,
},
["Nullification Totem Periodic"] = {
255862,
},
["Totem de Anulação"] = {
255863,
},
["Evocar Brício"] = {
255864,
},
["Devorar Crorg"] = {
255865,
},
["Nullification Totem Aura Credit"] = {
255866,
},
["Trigger A"] = {
255871,
},
["Trigger B"] = {
255872,
},
["Trigger C"] = {
255873,
},
["Kill Credit: Tortollan Freed"] = {
255874,
},
["Kill Credit: Ranishu Food"] = {
255877,
},
["Koloa Cage Accept"] = {
255885,
},
["Cronista 1"] = {
255892,
},
["Remover Cronista 1"] = {
255896,
},
["Agrilhoando"] = {
355138,
1250411,
},
["Prisioneiro Sethrak"] = {
255900,
255902,
},
["Vulnerabilidade Lancinante"] = {
255909,
},
["Guarda 1"] = {
255912,
},
["Remover Guarda 1"] = {
255913,
},
["Guarda 2"] = {
255922,
},
["Remover Guarda 2"] = {
255923,
},
["Poder Cósmico"] = {
364821,
431125,
1240158,
},
["Encantamento de Projetor de Horror Holográfico - Cinto"] = {
269205,
},
["Encantamento de Amplificador de Espaço Pessoal - Cinto"] = {
269208,
},
["Mensagem de Illidan"] = {
255942,
},
["Personal Clone Despawn"] = {
255944,
255950,
},
["Libertar Drekal"] = {
255947,
},
["Imprison"] = {
255949,
},
["Atacaaaar"] = {
255952,
},
["Amplificador de Espaço Pessoal"] = {
255974,
},
["Roubar Berloque"] = {
255977,
337356,
},
["Punt"] = {
255996,
256624,
257056,
},
["Colocando Caveira"] = {
255997,
},
["Bombardeio Torpe"] = {
256000,
256005,
256035,
256040,
256042,
257272,
257273,
278992,
278993,
},
["Cristal de Illidan"] = {
256006,
256012,
256015,
},
["Motivador de Montaria por Eletrochoque"] = {
256070,
256071,
},
["Anim Replacement: 1H to 1H Pierce"] = {
256013,
},
["Conversation: Heart of Sethraliss"] = {
256027,
},
["Chegada da Frota"] = {
256032,
256033,
256081,
},
["Oba!"] = {
256043,
},
["Trigger Poop"] = {
256052,
},
["Spawn Parrot"] = {
256056,
},
["Ignição Cruzada"] = {
256057,
256078,
256079,
265161,
},
["Cerveja Revitalizante"] = {
256064,
263274,
263292,
263296,
},
["Saqueador da Horda"] = {
256063,
281590,
},
["Tiro na Barriga"] = {
256076,
273470,
},
["Chamado Espiritual"] = {
256086,
},
["AI Cast - Goldtusk Visions"] = {
256093,
},
["AI Cast - Goldtusk Visions (After Quest)"] = {
256094,
},
["Xamã da Horda"] = {
256097,
281589,
},
["Viceroy Nezhar Death Transform [DNT]"] = {
256104,
},
["Disparo de Pólvora de Azerita"] = {
256107,
},
["Disparo Ponta de Lança"] = {
256108,
},
["PH Goblin Hovercraft (Blue)"] = {
256121,
},
["PH Goblin Hovercraft (Red)"] = {
256124,
},
["PH Goblin Hovercraft (Green)"] = {
256125,
},
["Estouro de Florassilva"] = {
256127,
},
["Carry Crate (Zandalari) With Kneeling"] = {
256129,
},
["Carry Crate Stack (Zandalari) With Kneeling"] = {
256130,
},
["Poção da Celeridade Espectral"] = {
256133,
},
["Poção da Pureza d'Alma"] = {
256134,
},
["Golpe Fervoroso"] = {
256138,
},
["Não Vê Jo'Chunga"] = {
256139,
},
["Cancel Don't See Jo'Chunga"] = {
256140,
},
["Conversation: Confront Jakra'zet"] = {
256141,
},
["Coberto de Mel"] = {
256142,
},
["Dissipar Disfarce"] = {
256150,
256152,
256168,
},
["Reposicionador de Vestuário Portátil"] = {
256154,
256155,
},
["Drekal Confronted"] = {
256157,
},
["Carry Barrel (Zandalari) With Kneeling"] = {
256160,
},
["Azerita Fulgurante"] = {
256493,
},
["Pó Cegante"] = {
256165,
291490,
1253884,
1253888,
},
["Summon Bladeguard Tarkaj"] = {
256166,
},
["Offer Water"] = {
256172,
},
["AI Cast - Give Water"] = {
256173,
},
["Soltando..."] = {
256174,
258544,
408028,
},
["Offer Bandages"] = {
256175,
},
["AI Cast - Give Bandages"] = {
256176,
},
["Offer Food"] = {
256177,
},
["AI Cast - Give Food"] = {
256178,
},
["Offer Bed"] = {
256179,
},
["AI Cast - Offer Bed"] = {
256180,
},
["Gancho Retrátil"] = {
256188,
},
["Void Hands Cosmetic"] = {
256197,
},
["Munição de Azerita: Incendiária"] = {
256198,
},
["Munição de Azerita: Impacto"] = {
256199,
},
["Peçonha Paradora de Corações"] = {
256200,
256474,
263116,
},
["Mochila Voadora"] = {
256205,
322353,
326791,
326793,
329046,
329047,
448487,
},
["Munição de Impacto"] = {
256207,
256227,
},
["Comedor Desleixado"] = {
256210,
},
["Lançador de Futebomba"] = {
256214,
},
["Trituração em Massa de Broto-do-rio"] = {
256217,
},
["Trituração em Massa de Musgo-estrela"] = {
256218,
},
["Trituração em Massa de Mordida-de-akunda"] = {
256219,
},
["Trituração em Massa de Beijo-do-inverno"] = {
256220,
},
["Trituração em Massa de Pólen de Sirena"] = {
256221,
},
["Balido"] = {
256222,
275569,
},
["Trituração em Massa de Talo-marinho"] = {
256223,
},
["Códice da Mente Quieta"] = {
256229,
256232,
256233,
},
["Tomo da Mente Quieta"] = {
256231,
256235,
256236,
},
["Carta de Negraluna da Guerra"] = {
256245,
278527,
},
["Receptáculo Inscrito do Misticismo"] = {
256247,
256248,
},
["Cajado da Diligência de Viridium"] = {
256253,
},
["Cajado da Intuição de Rubelita"] = {
256254,
},
["Cajado da Diligência de Laríbola"] = {
256255,
256256,
},
["Cajado da Intuição de Diamante Escarlate"] = {
256258,
256259,
},
["Visão Mandingada"] = {
256274,
},
["Contrato: Almirantado Proudmore"] = {
256275,
},
["Contrato: Ordem das Brasas"] = {
256278,
},
["Contrato: Rastro da Tempestade"] = {
256281,
},
["Contrato: Império Zandalari"] = {
256284,
},
["Contrato: Expedição de Talanji"] = {
256287,
},
["Contrato: Voldunai"] = {
256290,
},
["Contrato: Peregrinos Tortollanos"] = {
256294,
},
["Contrato: Campeões de Azeroth"] = {
256297,
},
["Pena Sanguínea de Lana'thel"] = {
256301,
},
["Trituração em Massa de Erva-ancorina"] = {
256308,
},
["Corte de Vida"] = {
256309,
},
["Golpe Farpado"] = {
256314,
},
["Fúria de Hir'eek"] = {
256316,
256328,
256530,
256531,
256917,
},
["Tambor Volátil"] = {
256317,
256318,
256319,
},
["Barriga Dura"] = {
256320,
256670,
},
["Check if Q48800 and Q49078 are completed"] = {
256326,
},
["O Golpe"] = {
256332,
256345,
279079,
279082,
},
["Carapaça Pontiaguda"] = {
256339,
256340,
},
["Dentro da Poça de Sangue"] = {
256341,
},
["Cutucar Jo'Chunga"] = {
256348,
},
["Montar em Hir'eek"] = {
256352,
256353,
},
["Dinoficação Elevada"] = {
256354,
},
["Mordida Cruel"] = {
256355,
392006,
444972,
465820,
},
["Jogar Tubarão"] = {
256358,
256420,
256424,
256584,
},
["Objetivo Concluído: Tomar Bebida"] = {
256360,
},
["Soco Estripador"] = {
256363,
},
["Montado em Tubarão da Direita"] = {
256368,
},
["Veículo de Mergulho de Hir'eek"] = {
256373,
},
["Minor Dinofication"] = {
256384,
},
["Pátio do Templo"] = {
256385,
256386,
},
["Sequência de Iniciação"] = {
256388,
258029,
},
["Conversa: As Chaves dos Guardiões"] = {
256392,
},
["Dissolução Arcana de Saída"] = {
256395,
256543,
},
["Cancelar Cavalgar Hir'eek"] = {
256400,
},
["Montado em Tubarão da Esquerda"] = {
256402,
},
["Tubarão de Tornado"] = {
256405,
256546,
},
["Pesquisa de Armaria"] = {
256413,
283318,
285243,
},
["Check Player Possessed Aura (Hexxed Sight)"] = {
256414,
},
["\"Testando\""] = {
256416,
},
["Check Player Possessed Aura (Unnerving Howl)"] = {
256417,
},
["Check Player Possessed Aura (Pallid Glare)"] = {
256418,
},
["Check Player Possessed Aura (Cursed Hoof)"] = {
256419,
},
["Aprimoramento de Armas de Aço"] = {
256433,
},
["Conversation: Singing"] = {
256435,
},
["Summon Shadow Trigger"] = {
256436,
},
["Habutu"] = {
256437,
},
["Zolani"] = {
256438,
},
["Aprimoramento de Armadura de Aço"] = {
256449,
},
["Armadura de Aço"] = {
256454,
264740,
},
["Trigger Golganneth Ability"] = {
256471,
},
["Zarabatana"] = {
256478,
},
["Assustar Girino"] = {
256481,
},
["Eject Passenger 2"] = {
256485,
},
["Reverse Cast Ride Seat 1 (DEMON CREATOR)"] = {
256487,
},
["Carregando Munições"] = {
256496,
285497,
348494,
1241255,
},
["Terror de Sangue"] = {
256548,
},
["Anel de Cianita"] = {
256501,
272230,
},
["Arf Arf"] = {
256506,
},
["Anel de Solarita"] = {
256507,
272226,
},
["Anel de Berilo Dourado"] = {
256508,
272227,
},
["Anel de Kubilina"] = {
256509,
272228,
},
["Aro de Âmbar Fulgurante"] = {
256510,
256514,
},
["Aro de Olho-de-coruja"] = {
256511,
256516,
},
["Aro de Ametista da Maré"] = {
256512,
256518,
},
["Aro de Quartzo Real"] = {
256513,
256520,
},
["Cair com Fred"] = {
256527,
256528,
},
["Conversation Delay Aura"] = {
256533,
},
["Falling on Jo'chunga Conversation"] = {
256534,
},
["Fingir Acovardamento"] = {
256540,
256547,
256549,
},
["O Fim de Todas as Coisas"] = {
256544,
1287477,
},
["Tubarão Agitado"] = {
256550,
256551,
256553,
256555,
},
["Cutucar Jo'Chunga para Destacar"] = {
256554,
},
["Saiu da Poça de Sangue"] = {
256556,
},
["Cutuca Jo'Chunga para Remover Destaque"] = {
256557,
},
["Boneco de Grifo Terminado"] = {
256558,
},
["Comido por Hir'eek"] = {
256560,
},
["Hir'eek Come Sacrifício"] = {
256562,
},
["Summon Gryphon Vehicle"] = {
256566,
256729,
},
["Visual de Aviso de Névoa Mortal"] = {
256570,
},
["In Spawned WMO"] = {
256571,
},
["Marca dos Condenados"] = {
256573,
350505,
350837,
351376,
},
["Cartola de Porco"] = {
256574,
},
["Óculos de Porco"] = {
256576,
},
["Depositar com Cuidado"] = {
256578,
348496,
},
["Energy Regen"] = {
256579,
256586,
257247,
257536,
258681,
306224,
},
["Fugir de Ranishu"] = {
256580,
},
["Pisada!"] = {
256581,
441012,
448351,
472345,
1233454,
},
["Boina de Porco"] = {
256582,
},
["reuseme"] = {
256596,
268707,
268727,
296744,
},
["Cinto de Porco"] = {
256598,
},
["Estouro à Queima-roupa"] = {
256600,
},
["Elmo de Esqueleto Drusto"] = {
256604,
},
["Pilha de Ossos"] = {
256606,
256608,
256634,
256708,
256720,
260679,
324083,
1234068,
1276319,
1276498,
1276502,
1276504,
1276506,
1276510,
1278748,
1278749,
1278994,
},
["Montar em Canhão"] = {
256609,
272137,
},
["Prospecção em Massa de Monelita"] = {
256611,
},
["Prospecção em Massa de Prata Procelosa"] = {
256613,
},
["Bastão de Choque"] = {
256615,
},
["Quebra-dentes"] = {
256616,
},
["Arpão Rompe-onda"] = {
256617,
256618,
},
["Prospecção em Massa de Platina"] = {
256622,
},
["Bordoada Babada"] = {
256627,
},
["Kaja Is Near"] = {
256628,
258378,
},
["Summon Rakera"] = {
256630,
},
["Rakera está Perto"] = {
256631,
280396,
},
["Raptor Reanimado"] = {
256633,
257525,
},
["AI Controller - Remove Need"] = {
256646,
},
["Não Vê Jomubu"] = {
256654,
},
["Cancel Don't See Jomubu"] = {
256655,
},
["Totem Apanhador de Almas"] = {
256725,
},
["Soul Siphon Ping"] = {
256662,
},
["Carcaça Desalmada"] = {
256665,
},
["Outrigger Harpoon Dummy"] = {
256669,
260493,
260494,
},
["Summon Kenzou"] = {
256672,
},
["Porco Pendurado"] = {
256677,
},
["Summon Tacha NOT USED"] = {
256680,
},
["Summon Omi"] = {
256684,
},
["Solarita Mortal"] = {
256689,
},
["Cianita Versátil"] = {
256690,
},
["Viridium Abrangente"] = {
256691,
},
["Kubilina Primorosa"] = {
256692,
},
["Rubelita Natátil"] = {
256693,
},
["Berilo Dourado Veloz"] = {
256694,
},
["Quartzo Real Versátil"] = {
256695,
},
["Âmbar Fulgurante Mortal"] = {
256696,
},
["Ametista da Maré Primorosa"] = {
256698,
},
["Olho-de-coruja Veloz"] = {
256699,
},
["Olho-de-kraken da Força"] = {
256700,
},
["Olho-de-kraken da Agilidade"] = {
256701,
},
["Olho-de-kraken do Intelecto"] = {
256702,
},
["Cancel Spirit Journey"] = {
256704,
},
["Aço Cantante"] = {
256709,
},
["Arsenal Ardente"] = {
265688,
},
["Go"] = {
256712,
},
["Nascente do Sol (Caos)"] = {
256717,
256876,
256877,
},
["Ping Summons String ID"] = {
256721,
},
["Visão Ancestral, Herege"] = {
256722,
},
["Conversation: Friends"] = {
256726,
},
["Ping String ID NOT USED"] = {
256727,
},
["Conversation: That's Mine!"] = {
256728,
},
["Recuperar Filactério"] = {
256733,
},
["Barda de Couro Grosseiro"] = {
256790,
},
["Tambores da Voragem"] = {
256791,
},
["Cristal de Concentração"] = {
256741,
256743,
256744,
256746,
256747,
},
["Traje de Mergulho de Brilhescama"] = {
256792,
},
["Capacete de Mergulho de Brilhescama"] = {
256793,
},
["Botinas de Couro Grosseiro"] = {
256748,
},
["Colete de Couro Grosseiro"] = {
256749,
},
["Manoplas de Couro Grosseiro"] = {
256750,
},
["Elmo de Couro Grosseiro"] = {
256751,
},
["Perneiras de Couro Grosseiro"] = {
256752,
},
["Shadow Dissolve Out"] = {
256753,
264928,
},
["Brafoneiras de Couro Grosseiro"] = {
256754,
},
["Cinta de Couro Grosseiro"] = {
256755,
},
["Guarda-braços de Couro Grosseiro"] = {
256756,
},
["Guarda-braços de Brilhescama"] = {
256757,
},
["Cinta de Brilhescama"] = {
256758,
},
["Brafoneiras de Brilhescama"] = {
256759,
},
["Perneiras de Brilhescama"] = {
256760,
},
["Elmo de Brilhescama"] = {
256761,
},
["Manoplas de Brilhescama"] = {
256762,
},
["Colete de Brilhescama"] = {
256763,
},
["Botinas de Brilhescama"] = {
256764,
},
["Botas da Tempestade Endurecidas"] = {
256765,
},
["Perneiras da Tempestade Endurecidas"] = {
256768,
},
["Botas de Brumescama"] = {
256771,
},
["Perneiras de Brumescama"] = {
256774,
},
["Golpeador de Brilhescama"] = {
256777,
},
["Cestus de Couro Grosseiro"] = {
256778,
},
["Soqueira de Brumescama"] = {
256779,
256780,
},
["Soqueira da Tempestade Endurecida"] = {
256782,
256783,
},
["Montar em Constructo"] = {
256785,
272690,
},
["Arco Recurvo da Baía"] = {
256787,
256788,
},
["Lâmina de Sovela de Diamante Curvada"] = {
256794,
},
["Conversation: Discovery"] = {
256795,
},
["Ping Death"] = {
256797,
},
["Surv 8 - Flanking Strike"] = {
256802,
},
["Feixe Fantasma"] = {
256804,
},
["Shadow Dissolve In (Very Slow)"] = {
256808,
},
["Olhar Revelador"] = {
256811,
370223,
370754,
371042,
397215,
},
["Barril de Grogue Cáustico"] = {
256813,
},
["Marca do Panteão"] = {
257233,
},
["Baluarte Celestial"] = {
256816,
},
["Vestígio do Esclarecimento"] = {
256818,
},
["Flor de Esmeralda"] = {
257503,
365261,
},
["Surto de Conhecimento"] = {
256828,
},
["Olhar do Panteão"] = {
256829,
},
["Caminho dos Titãs"] = {
256830,
},
["Fortitude de Aggramar"] = {
256831,
},
["Grandeza de Aman'Thul"] = {
256832,
},
["Abandonar Keula"] = {
256837,
},
["Golem: Summon Spirit"] = {
256841,
},
["Atribuir Necessidade"] = {
256843,
},
["Golem: Spirit Summon to Threat List"] = {
256845,
},
["Pontaria Certeira"] = {
256846,
},
["Jo'Chunga Cavalga Junto"] = {
256847,
},
["Poder dino"] = {
256850,
},
["Tabuleiro de Guerra — Neutro"] = {
256856,
},
["Ping Jo'chunga to appear"] = {
256858,
},
["Animar Golem"] = {
256859,
256860,
},
["Jo'Chunga Aparece em Hir'eek"] = {
256861,
},
["Chamado de Keula"] = {
256862,
},
["Vehicle Safe Fall"] = {
256863,
},
["Tiro Veloz"] = {
256864,
},
["Emboscada de Ferro"] = {
256866,
257270,
},
["Bate Forte"] = {
256867,
273681,
381885,
},
["Estilhaço de Osso"] = {
256880,
266035,
},
["Refugiado Acovardado"] = {
256883,
},
["Evocar Alma Voraz"] = {
256891,
},
["Corrupção de Sangue"] = {
256892,
},
["Alma Voraz"] = {
256894,
},
["Mandíbulas Apertadas"] = {
256897,
256928,
},
["Summon Deathkeeper Chala"] = {
256898,
},
["Segurar Capacete"] = {
256902,
257943,
},
["Pra Cima Deles"] = {
256903,
256910,
256961,
461409,
1253138,
},
["Summon Crate"] = {
256909,
},
["Jogar Caixotes"] = {
256911,
256967,
},
["Summon Hound"] = {
256912,
},
["Lâmina Farpada"] = {
256913,
256914,
},
["Tubarão-martelo"] = {
256918,
},
["Tubarão Dentesserra"] = {
256923,
},
["Evocar Cão Espinhento"] = {
256930,
},
["Evocar Chefe Tak"] = {
256933,
},
["Chefe Tak Está Por Perto"] = {
256934,
},
["Evocar Guarda Espinhoso"] = {
256936,
},
["Filme de Introdução do Panteão"] = {
256945,
},
["Dissolução de Entrada de Chefe do Caos"] = {
256946,
},
["Fissura Espacial"] = {
256948,
257034,
257040,
1247312,
1297867,
},
["Cinzachama"] = {
256953,
257016,
},
["Bad Voodoo - Dummy"] = {
256956,
},
["Carapaça à Prova 'Água"] = {
256957,
},
["Decomposição Pútrida"] = {
258722,
258724,
258725,
258726,
},
["Barragem Espinhosa"] = {
256962,
256964,
256965,
265760,
265761,
},
["Mestre das Feras Morre"] = {
256972,
},
["Fera Morre"] = {
256974,
},
["Carregando Alma Contida"] = {
256975,
},
["Disparo de Pólvora"] = {
256979,
274830,
},
["Pisão Assustado"] = {
256981,
256983,
256991,
256992,
256995,
256996,
262606,
},
["Coletar Carga"] = {
256985,
},
["Alma Restaurada"] = {
256987,
},
["Spirit Cosmetic Spell with Hover Lower Body"] = {
256988,
},
["Pouso da Investida com Salto"] = {
256989,
},
["Metralha"] = {
256990,
258381,
},
["Cosmetic Dead Hanging"] = {
257012,
},
["Espeto Estilhaçado"] = {
257017,
257020,
265757,
265758,
},
["Cosmetic Dead Hanging While Kneeling"] = {
257018,
},
["Cosmetic Dead Drowned (Drowned Frozen) (DNT)"] = {
257022,
},
["Inicialização Insular"] = {
257025,
},
["Fazfagulha"] = {
259273,
271839,
271840,
},
["Cosmetic Dead While Chanting"] = {
257029,
},
["Investida Debulhante"] = {
257037,
257038,
},
["Vínculo Feral"] = {
257042,
257043,
},
["Chuva de Decomposição"] = {
257047,
257060,
257061,
},
["Larry Bug Test"] = {
257057,
},
["Armamento"] = {
257068,
262327,
263052,
263053,
},
["Dominar os Fracos"] = {
257070,
},
["Dagger Foot Cosmetic"] = {
257071,
},
["Evocar Golias Farpado"] = {
257085,
},
["Sandálias de Linho Borrifado pela Maré"] = {
257095,
},
["Meias-luvas de Linho Borrifado pela Maré"] = {
257096,
},
["Capuz de Linho Borrifado pela Maré"] = {
257097,
},
["Calças de Linho Borrifado pela Maré"] = {
257099,
},
["Pancada Cutilante"] = {
257100,
},
["Espaldares de Linho Borrifado pela Maré"] = {
257101,
},
["Cinto de Linho Borrifado pela Maré"] = {
257102,
},
["Braçadeiras de Linho Borrifado pela Maré"] = {
257103,
},
["Veste de Linho Borrifado pela Maré"] = {
257104,
},
["Manto de Linho Borrifado pela Maré"] = {
257107,
},
["Manto do Mar Profundo Bordado"] = {
257114,
257115,
},
["Luvas do Mar Profundo Bordadas"] = {
257118,
},
["Calções do Mar Profundo Bordados"] = {
257122,
},
["Bolsa do Mar Profundo"] = {
257125,
257126,
},
["Bandeira de Batalha: Espírito da Liberdade"] = {
257131,
257132,
},
["Bandeira de Batalha: Defesa em Falange"] = {
257134,
257135,
},
["Bandeira de Batalha: Rapidez do Agrupamento"] = {
257137,
257138,
},
["REUSE ME (DNT)"] = {
257140,
282721,
283036,
283037,
283096,
290660,
},
["Pet - Hot Air Balloon (DNT)"] = {
257141,
},
["Os Mojo"] = {
257142,
},
["Agarrão Terrano"] = {
257143,
275821,
387657,
},
["Coleta de Couro"] = {
257146,
257147,
257148,
},
["Coleta de Escamas"] = {
257149,
257150,
257151,
},
["Coleta de Ossos"] = {
257152,
257153,
257154,
},
["Técnica de Esfolamento: Coleta de Couro (Grau 1)"] = {
257155,
},
["Técnica de Esfolamento: Coleta de Couro (Grau 2)"] = {
257158,
},
["Técnica de Esfolamento: Coleta de Couro (Grau 3)"] = {
257159,
},
["Técnica de Esfolamento: Coleta de Ossos (Grau 1)"] = {
257162,
},
["Técnica de Esfolamento: Coleta de Ossos (Grau 2)"] = {
257163,
},
["Técnica de Esfolamento: Coleta de Ossos (Grau 3)"] = {
257164,
},
["Técnica de Esfolamento: Coleta de Escamas (Grau 1)"] = {
257165,
},
["Técnica de Esfolamento: Coleta de Escamas (Grau 2)"] = {
257166,
},
["Técnica de Esfolamento: Coleta de Escamas (Grau 3)"] = {
257167,
},
["Update Phase Shift and Zone Auras and Despawn Summons"] = {
257177,
},
["Montaria Está Morta"] = {
257180,
},
["Evocar Guardião Lenhador"] = {
257194,
257198,
281891,
281892,
},
["Bomba de Núcleo de Lava"] = {
257201,
257202,
},
["Fantasia de Cavalo Imundo"] = {
257204,
257205,
},
["Cremação Sagrada"] = {
257206,
},
["Check if all quests are accepted (DNT)"] = {
257210,
},
["Barra de Energia de Khaz'goroth"] = {
257213,
},
["Canalizando Forja Titânica"] = {
257214,
},
["Forja Titânica"] = {
257215,
258408,
258419,
258420,
258422,
258423,
258424,
258425,
258431,
258432,
258433,
258434,
258435,
258436,
},
["Enxotando"] = {
257217,
279313,
295626,
1219657,
1262675,
},
["Bolsa"] = {
257219,
},
["Investida Rasante"] = {
257221,
257222,
257224,
266988,
266989,
},
["Presas Farpadas"] = {
257223,
},
["Garra Espinhosa"] = {
257225,
264140,
277395,
},
["Zicha Morreu"] = {
257227,
257245,
},
["Explosão Farpada"] = {
257228,
},
["Enquanto Corria a Barca!"] = {
257229,
},
["Talanji Correndo"] = {
257248,
257249,
},
["Pelagem Espinhosa"] = {
257250,
257251,
},
["Play Chapter 1 Movie (DNT)"] = {
257255,
},
["Evocar Lenhador"] = {
257259,
257261,
},
["Sabre Velozvento"] = {
257269,
413139,
413140,
413143,
413147,
413149,
},
["Alvejado"] = {
309312,
},
["Hunter Focus -40%"] = {
257280,
},
["Sussurros Misteriosos"] = {
257290,
},
["Brasa de Raiva"] = {
257298,
257300,
},
["Bomba de Pólvora Negra"] = {
257314,
},
["Os Dazar'ai Cumprida"] = {
257323,
},
["Colisão Escornante"] = {
257326,
},
["Guard'almas"] = {
274459,
314797,
},
["Você Foi Avisado"] = {
257329,
257331,
257335,
262038,
305442,
305443,
},
["Garras de Choque"] = {
1217295,
},
["Cervo Comendo"] = {
257341,
},
["Ataque Inabalável"] = {
257345,
},
["Fechado"] = {
257386,
},
["Estado de Segurar Arco"] = {
257389,
},
["Esmagamento Pontiagudo"] = {
257396,
},
["Ira do Golem"] = {
257400,
257401,
},
["Dados Viciados: A Postos!"] = {
257402,
},
["Hook Despawn"] = {
257406,
257439,
},
["Chamas da Mochila Voadora"] = {
257416,
448491,
1219172,
},
["Zagaia Espinhenta"] = {
257429,
},
["A Postos!"] = {
257435,
278552,
278555,
1239350,
1239859,
},
["Sethrak - Guarding"] = {
257441,
},
["Abraço Verdejante"] = {
1242514,
},
["No Gancho"] = {
257452,
257459,
321768,
},
["Pterrordax Solto"] = {
257456,
},
["Jogar Espinhas de Peixe"] = {
257457,
},
["Golpe Rápido"] = {
257462,
316995,
429374,
469928,
469929,
},
["Sethrak - Combat Ready, Boss"] = {
257463,
},
["Summon Pterrordax Hatchling"] = {
257466,
},
["Olhar da Alma"] = {
257467,
},
["Fortalecendo Gema do Clamacéus"] = {
257469,
257486,
257487,
},
["Concha Incrustada"] = {
257477,
},
["Arremesso de Lança Carregado"] = {
257492,
257493,
},
["Rastro Corta-água"] = {
257494,
},
["Guardião Florestal"] = {
257499,
1217474,
1217484,
},
["Uivo Formidável"] = {
257502,
},
["Cosmetic - WASit02 and Fish Breakable"] = {
257507,
280186,
},
["Libertar Rak'jani"] = {
257509,
266203,
},
["Subjugação do Clamacéus"] = {
257512,
},
["Encontrar Todas as Pilhas"] = {
257513,
},
["Ossos Inquietos"] = {
257515,
},
["Golpe Podre"] = {
257518,
},
["Coelho Comendo"] = {
257529,
},
["Armadilha de Javatusco"] = {
257539,
},
["Corte Tortuoso"] = {
257543,
257544,
},
["Cosmetic - Boar Eating"] = {
257545,
},
["Evocar Rebento de Rakjan"] = {
257547,
},
["Uivo Fúnebre"] = {
257548,
},
["Client Scene Start"] = {
257550,
264346,
},
["Client Scene Aura Cancel"] = {
257551,
},
["Golpe Terrano"] = {
404482,
},
["Pedra Rodopiante"] = {
257553,
},
["[NOT USED] Summon Hatchling (Orange)"] = {
257557,
},
["[NOT USED] Summon Black Hatchling"] = {
257560,
},
["[NOT USED] Summon Hatchling (Brown)"] = {
257562,
},
["A Chegada"] = {
257565,
},
["Tainted Guardian Idle (DNT)"] = {
257566,
},
["Morte de Esqueleto"] = {
257569,
257573,
257574,
257576,
},
["Add All Players in 300 yards to Tap List (Dead or Alive)"] = {
257581,
},
["Olhar da Fúria"] = {
257582,
271526,
},
["Fuga de Argus"] = {
257586,
},
["A Decisão do Triunvirato"] = {
257587,
},
["Visão de Correventos"] = {
257589,
},
["Animação Terrana"] = {
257590,
257592,
},
["Dádiva da Coroa"] = {
257591,
},
["Gerar Furitérreo"] = {
257595,
},
["Infusão de Azerita"] = {
257596,
271698,
275807,
275808,
275813,
275814,
275817,
275818,
276102,
276104,
276105,
},
["Pterrordax Resgatado"] = {
257599,
},
["Carruagem do Chaud"] = {
257604,
},
["Evocação de Argus"] = {
257605,
},
["Argus Saindo"] = {
257606,
},
["Molhado"] = {
257607,
257854,
},
["Expulsão Assombrosa"] = {
257610,
},
["Tiros de Mestre"] = {
257621,
257622,
1220290,
1220309,
1220353,
1220370,
1222788,
1225925,
1225935,
},
["Witch Doctor Spoken"] = {
257623,
},
["Colisão Terrana"] = {
257629,
},
["Ping Summons: End Rak'jan Bombing Run"] = {
257646,
},
["Gancho Selvagem"] = {
257647,
},
["Soltar o Grogue"] = {
257648,
257699,
},
["Fúria Fervente"] = {
257649,
257650,
283206,
283207,
283208,
408737,
408757,
},
["Fumaça Sufocante"] = {
257651,
},
["Raiva Aterrada"] = {
257659,
257660,
257661,
},
["Summon Rak'jan the Unbroken Vehicle"] = {
257668,
},
["Breakable WAHammer 01"] = {
257669,
257888,
258240,
260439,
},
["Fúria de G'huun"] = {
257670,
},
["Energia Vital"] = {
257673,
},
["Spawn Oozes"] = {
257681,
},
["Ping Ooze Spawn"] = {
257682,
},
["Máscara Tiki"] = {
257685,
277065,
},
["See Venrik Cower Emote"] = {
257686,
},
["Expressão de Acovardamento de Venrik"] = {
257687,
},
["Largou Caneca de Grogue Cáustico"] = {
257698,
},
["Teleporte para Atal'Dazar"] = {
275277,
293667,
},
["Páginas da Tese sobre Presas de Javali"] = {
257706,
},
["Coberto de Visgo!"] = {
257707,
453243,
453254,
453426,
},
["8.0 Blacksmithing"] = {
257709,
},
["8.0 Blacksmithing - Teach"] = {
257710,
},
["Serra-de-osso Cerimonial"] = {
257715,
},
["Tomo Rúnico Ancestral"] = {
257716,
},
["Alfanje Estripador"] = {
257717,
},
["Lâmina Serrilhada do Drusto"] = {
257718,
},
["Fetiche Ritual"] = {
257719,
},
["Vaso Akun'Jar"] = {
257720,
},
["Urna da Passagem"] = {
257721,
},
["Ídolo de Rezan"] = {
257722,
},
["Capuz da Grã-boticária"] = {
257723,
},
["Máscara Vodu do Bwonsamdi"] = {
257724,
},
["Rasgar o Véu"] = {
257731,
},
["Chão Despedaçado"] = {
257732,
},
["Raiva Cegante"] = {
257739,
257741,
343371,
343372,
420525,
420531,
420604,
422139,
455549,
455551,
455555,
},
["Tiro Engalfinhante"] = {
261233,
},
["Cancel S.E.L.F.I.E. Camera."] = {
257752,
},
["Diplomacia: Amani"] = {
257758,
},
["Ampola de Mojo Selvagem"] = {
257770,
},
["Homem de Vime Ocioso"] = {
257771,
},
["Estágio da Peste"] = {
257774,
},
["Diplomacia: Zangareia"] = {
257779,
},
["Ficando Feio"] = {
257780,
},
["Mojo do Golpe da Aparição"] = {
257782,
},
["Adagas Dardejantes"] = {
257785,
263019,
263020,
265503,
},
["Freehold Arena Personal Phase"] = {
257786,
},
["Passeio de Barcaça"] = {
257788,
257789,
},
["Disabled Portal Visual"] = {
257792,
},
["Passeio de Barcaça, Evocar Troll"] = {
257794,
},
["Bebida Vampírica"] = {
257798,
},
["Paramentos Corta-água"] = {
257800,
},
["Despawn Freehold Arena Personal Phase"] = {
257801,
},
["Azshara"] = {
257809,
},
["Preparando Barcaça"] = {
257811,
},
["Soltar Prisioneiro"] = {
257814,
265644,
326925,
},
["Sob Uma Bandeira"] = {
257821,
},
["[DNT] Summon Ungo"] = {
257822,
},
["[DNT] Despawn Cauldron + WD"] = {
257824,
},
["[DNT] Summon Cauldron"] = {
257825,
257838,
257844,
},
["Gorduroso"] = {
257829,
257950,
},
["Ringue do Butim - Rodada 1 - Introdução"] = {
257830,
282337,
282338,
282339,
282340,
282341,
282342,
},
["Pegando..."] = {
257831,
318682,
409487,
409516,
409517,
409680,
414438,
414510,
414519,
417278,
419129,
423485,
423490,
426798,
426801,
427545,
428174,
428228,
428235,
428237,
1302187,
},
["Guincha!"] = {
257832,
},
["Worshipper Empower (DNT)"] = {
257836,
},
["[DNT] Summon Iri"] = {
257839,
},
["General Trigger - 132 - Self"] = {
257843,
},
["[DNT] Summon Kor"] = {
257845,
},
["Ringue do Butim - Rodada 2 - Introdução"] = {
257850,
},
["Canalização de Bruxa"] = {
257853,
},
["Fase de Barcaça"] = {
257873,
},
["Enfurecer Esqueletos"] = {
257874,
},
["Maldito, Imundo, Fedorento, Ladrão de Balas!"] = {
257875,
},
["Ringue do Butim - Rodada 4 - Introdução"] = {
257876,
},
["Summon Escape Gryphon"] = {
257897,
},
["Motivação Dolorosa"] = {
257899,
},
["Quique de Carapaça"] = {
257900,
257901,
257904,
257905,
257906,
},
["Raiva Incontida"] = {
284883,
},
["Espírito da Mãe"] = {
257912,
},
["Destruir Efígie"] = {
257913,
1257871,
1257903,
},
["Pegar Porco"] = {
257915,
257917,
},
["Defesa Valente"] = {
257916,
},
["Urna das Vozes"] = {
257918,
277739,
277740,
},
["Spirit Release"] = {
257922,
257923,
257924,
},
["Breakable WAScrubbing 01"] = {
257925,
314020,
},
["Medo de Sargeras"] = {
257931,
258739,
},
["Chefe dos Dados Harlan Sussurro 01"] = {
257934,
},
["Chefe dos Dados Harlan Sussurro 02"] = {
257935,
},
["Chamado da Matriarca"] = {
257936,
257951,
261467,
261475,
},
["Chefe dos Dados Harlan Sussurro 03"] = {
257937,
},
["Chefe dos Dados Harlan Sussurro 04"] = {
257940,
},
["Calor da Caçada"] = {
257944,
257946,
312365,
1265051,
},
["Efeito de Foguinho"] = {
257948,
},
["Kill Credit: Voice"] = {
257953,
},
["Kill Credit: Eyes"] = {
257954,
},
["Fel Reaver Hover"] = {
257955,
},
["Tiki Mask (Zandalari)"] = {
257957,
258061,
},
["Death Titan Floating in Space Visual"] = {
257967,
},
["Hidratar"] = {
257982,
431683,
},
["Contrariando"] = {
257988,
},
["Criar Couro"] = {
257993,
},
["Criar Malha"] = {
257994,
},
["Criar Placa"] = {
257995,
},
["Embriaguez Zuvembi"] = {
257998,
259060,
},
["Procurar Poças"] = {
258002,
},
["Poça Sanguínea"] = {
1301052,
},
["Fury Subsides"] = {
258006,
},
["Áudio de Elevador"] = {
258008,
},
["Divisando as Profundezas"] = {
258010,
258011,
},
["Passeio de Barcaça, Evocar Troll Esquelético"] = {
258019,
},
["Colmeia de Biliasa se Quebra"] = {
258023,
},
["Doug Test - Undesaturate Aura"] = {
258028,
},
["AI Whisper Points 0 @ Target"] = {
258031,
314967,
},
["Energy Fill [DNT]"] = {
258032,
265249,
276280,
},
["Energy Drain [DNT]"] = {
258033,
265250,
274558,
274561,
},
["Foice Mortal"] = {
258039,
},
["Essência Titânica"] = {
258040,
},
["Argus P1 Energy Controller"] = {
258041,
},
["Argus P2 Energy Controller"] = {
258042,
},
["Alma Irruptiva"] = {
258043,
},
["Argus P4 Energy Controller"] = {
258044,
},
["Blood Troll Dive (DNT)"] = {
258048,
},
["Passeio de Barcaça, Evocar Cavalga-morcego"] = {
258049,
},
["Ping Eel Aggro"] = {
258056,
},
["Kill Credit: Zul"] = {
258057,
},
["Fetiche de Mojo do Hanzabu"] = {
258062,
},
["Tributo à Morte"] = {
258063,
},
["Passeio de Barcaça, Evocar Talanji"] = {
258064,
},
["Trigger Talanji Death Beam (DNT)"] = {
258067,
},
["Fúria Diminui"] = {
258069,
},
["Mordida Sarnenta"] = {
258075,
260016,
},
["Feixe da Efígie"] = {
258077,
},
["Rugido Arrepiante"] = {
258078,
259854,
},
["Mordida Gigantesca"] = {
258079,
326909,
352868,
},
["Cosmetic - Ready Thrown Anim Kit"] = {
258081,
},
["Garras Geladas"] = {
258082,
372683,
373803,
},
["Mythic P1 Cleanup"] = {
258083,
},
["Conversation: Healed"] = {
258091,
},
["Mojo de Fogo"] = {
258092,
},
["Argus Mythic Transform"] = {
258104,
},
["Alerta de Detonação"] = {
258123,
},
["Evento de Repulsão de Efígie"] = {
258127,
},
["8FX Bonfire (With Sound)"] = {
258131,
},
["Ataque das Açoitadeiras"] = {
258132,
},
["Passo das Sombras"] = {
258133,
389424,
391642,
420886,
1286169,
1286173,
},
["Lanceta Improvisada"] = {
258134,
},
["Pegada Drenante"] = {
258136,
258137,
258140,
},
["Phase Prereq - Helena's House"] = {
258145,
},
["Mordida Infesta"] = {
258147,
},
["Impacto de Sal"] = {
271046,
},
["Taz'dingo!"] = {
258154,
265319,
},
["Pencil In Ear - Gnome - Cosmetic"] = {
258161,
},
["Conversation: Wagon Ready"] = {
258163,
},
["Cutilada Dupla"] = {
258183,
258184,
265323,
265324,
265332,
265341,
},
["Trigger Spell"] = {
258185,
},
["Cutilada Esmagadora"] = {
258186,
},
["Fratura da Terra"] = {
258188,
},
["Fúria da Fênix"] = {
258189,
258191,
},
["Chapéu dos Maré-férrea"] = {
258192,
},
["Credit - Cyril White"] = {
258198,
},
["Espinhos Empaladores"] = {
258200,
258201,
258204,
277415,
},
["Saltar até Hir'eek"] = {
258213,
258217,
},
["Zala'marTalking - 01"] = {
258214,
},
["Lançar Seiva"] = {
258223,
},
["Arremessar Mina"] = {
258224,
472633,
},
["Proteção do Cume"] = {
258225,
},
["General Trigger 3"] = {
258229,
262886,
275069,
319987,
320792,
1300357,
1300359,
},
["Luva Pesada"] = {
258230,
},
["Dardo de Espinho Sonífero"] = {
258236,
259226,
261567,
},
["Impulso Pétreo"] = {
258237,
},
["Zala'mar Talking - 02"] = {
258238,
},
["Digging Through The Past - Deliver Book Credit"] = {
258239,
},
["Aqui, Garoto!"] = {
259592,
},
["combat test"] = {
258243,
},
["Zala'mar Talking - 03"] = {
258244,
},
["Subjugar Guardião Maculado"] = {
258246,
},
["Aninhado"] = {
258247,
466036,
},
["AI Cast - Give Weapon: Swords"] = {
258248,
},
["AI Cast - Give Helmet"] = {
258251,
},
["AI Cast - Give Banner"] = {
258253,
},
["Detentor das Chaves"] = {
258254,
},
["Estouro de Corrupção Torpe"] = {
258255,
},
["Bomba Espinhosa"] = {
258258,
260148,
260149,
},
["Quest Credit - The Sea Shrine - Investigate"] = {
258263,
},
["Nisha está Perto"] = {
258265,
309504,
},
["Summon Nisha"] = {
258266,
},
["Nisha Guardian Spawn - Equipment Check"] = {
258267,
},
["Tem Espadas"] = {
258271,
},
["Abóbora"] = {
258273,
258292,
},
["Pistol Shot - Kul Tiran Axe Spell Visual"] = {
258274,
},
["Tem Cajado"] = {
258275,
},
["Has Scythe"] = {
258276,
},
["Tem Capacete"] = {
258277,
},
["Tem Estandarte"] = {
258279,
},
["Summon Lil' Tika"] = {
258280,
},
["Nisha Guardian - Helmet"] = {
258281,
},
["Maintain Summon - Lil' Tika"] = {
258282,
},
["Ping Raptor Baby - Quest Complete"] = {
258283,
},
["Nisha Guardian - Banner"] = {
258284,
},
["Phase Prereq - Tea Party"] = {
258286,
},
["AI Cast - Give Weapon: Staff"] = {
258287,
},
["AI Cast - Give Weapon: Sethrak Scythe"] = {
258289,
},
["Kill Credit (DNT)"] = {
258293,
1288339,
258294,
258307,
268043,
321013,
321341,
321668,
323023,
324465,
324491,
331681,
332813,
332925,
333328,
334085,
356617,
356768,
356780,
356858,
356882,
356903,
357395,
363281,
374266,
375409,
376602,
377275,
377424,
377529,
381898,
382011,
389187,
390559,
390731,
390735,
390739,
390743,
394755,
396389,
396398,
398146,
398429,
398457,
403837,
432811,
468759,
1225313,
1225314,
1226358,
1226409,
1226603,
1226701,
1226722,
1226735,
1226771,
1226775,
1226791,
1226912,
1226959,
1226965,
1227070,
1227392,
1227752,
1228089,
1228090,
1228112,
1228118,
1228121,
1228122,
1228123,
1228232,
1228275,
1228276,
1228277,
1228309,
1228310,
1228311,
1228312,
1228346,
1228434,
1228730,
1229022,
1229023,
1229025,
1229027,
1229068,
1229069,
1229070,
1229180,
1229182,
1229184,
1229259,
1229350,
1229355,
1229707,
1229738,
1230191,
1230303,
1230337,
1230348,
1230559,
1230614,
1230991,
1231205,
1231302,
1231419,
1231421,
1231422,
1231423,
1231512,
1231562,
1231563,
1231564,
1231565,
1231666,
1231728,
1231781,
1231905,
1231957,
1231958,
1231960,
1231961,
1231963,
1231973,
1231977,
1231998,
1232381,
1232583,
1232594,
1232595,
1232642,
1232805,
1232827,
1232889,
1233063,
1233068,
1233089,
1233161,
1233180,
1233279,
1233510,
1233658,
1233810,
1233811,
1233812,
1233889,
1233914,
1233961,
1234007,
1234008,
1234081,
1234198,
1234203,
1234711,
1235084,
1235085,
1235086,
1235087,
1235304,
1235697,
1235699,
1235700,
1235702,
1235800,
1235980,
1235981,
1235982,
1235983,
1235991,
1237005,
1237229,
1237243,
1237248,
1237249,
1237250,
1237296,
1237705,
1237733,
1237820,
1237841,
1237946,
1238003,
1238011,
1238148,
1238357,
1238448,
1238690,
1238864,
1238992,
1238993,
1239055,
1239056,
1239060,
1239061,
1239064,
1239102,
1239104,
1239105,
1239165,
1239453,
1239561,
1239566,
1239624,
1239636,
1239637,
1239687,
1239690,
1239692,
1239695,
1239698,
1239808,
1240007,
1240230,
1240572,
1240825,
1241055,
1241062,
1241063,
1241071,
1241072,
1241074,
1241081,
1241258,
1241608,
1242360,
1242511,
1242516,
1242538,
1242748,
1243098,
1243099,
1243100,
1243101,
1243269,
1243645,
1243754,
1243869,
1244044,
1244488,
1244522,
1244938,
1245106,
1245107,
1245108,
1245109,
1245172,
1245185,
1245374,
1245451,
1245488,
1245491,
1245494,
1245512,
1245718,
1245737,
1245738,
1245739,
1245740,
1245799,
1245800,
1245801,
1245804,
1245805,
1245806,
1245807,
1245808,
1245809,
1245810,
1245811,
1245812,
1245813,
1245814,
1245815,
1245816,
1245817,
1245818,
1245819,
1245820,
1245821,
1245822,
1246063,
1246064,
1246339,
1246356,
1246533,
1246534,
1246535,
1246547,
1246624,
1246658,
1246872,
1246994,
1246995,
1246996,
1247023,
1247024,
1247277,
1247541,
1247543,
1247567,
1247680,
1248017,
1248632,
1248767,
1248779,
1248838,
1249532,
1249904,
1250022,
1250474,
1250488,
1250641,
1250643,
1250645,
1250647,
1250863,
1250946,
1251076,
1251078,
1251404,
1251648,
1251810,
1251994,
1252014,
1252015,
1252536,
1252537,
1252562,
1252563,
1252568,
1252569,
1252571,
1252573,
1252583,
1252792,
1253077,
1253955,
1253956,
1254001,
1254003,
1254005,
1254006,
1254009,
1254011,
1254012,
1254014,
1254027,
1254028,
1254029,
1254031,
1254033,
1254267,
1254862,
1254866,
1254868,
1255181,
1255458,
1255561,
1256084,
1256088,
1256094,
1256114,
1256297,
1256377,
1256513,
1256514,
1256515,
1256633,
1256634,
1256662,
1256663,
1256668,
1256670,
1256721,
1257277,
1257331,
1257568,
1257787,
1257805,
1257881,
1257899,
1258000,
1258002,
1258029,
1258059,
1258094,
1258111,
1258187,
1258249,
1258250,
1258259,
1258262,
1258387,
1258388,
1258390,
1258399,
1258477,
1258628,
1258779,
1258785,
1258791,
1258793,
1258795,
1258796,
1258855,
1258943,
1258982,
1258985,
1258999,
1259267,
1259268,
1259269,
1259385,
1259401,
1259414,
1259435,
1259473,
1259506,
1259759,
1260002,
1260014,
1260053,
1260065,
1260240,
1260391,
1260392,
1260433,
1260437,
1260438,
1260468,
1260721,
1260802,
1261054,
1261277,
1261580,
1261581,
1261646,
1261955,
1261964,
1262153,
1262259,
1262874,
1263312,
1263402,
1263418,
1263437,
1263503,
1263596,
1263609,
1264667,
1264672,
1264793,
1264907,
1265373,
1265410,
1266092,
1266114,
1266463,
1266477,
1266550,
1266552,
1266629,
1266812,
1266824,
1266990,
1268719,
1268777,
1268778,
1268779,
1268780,
1269003,
1269296,
1270183,
1270434,
1270785,
1270861,
1270971,
1271200,
1271219,
1271330,
1271345,
1271403,
1271404,
1271591,
1271845,
1272066,
1272303,
1272313,
1272619,
1272654,
1272656,
1272657,
1272659,
1272836,
1272861,
1272954,
1272964,
1273304,
1276194,
1276245,
1276251,
1276254,
1276255,
1277023,
1277435,
1277791,
1277792,
1277850,
1277977,
1278085,
1278120,
1278804,
1278900,
1279061,
1279135,
1279727,
1279733,
1279735,
1279787,
1280100,
1280635,
1281436,
1281898,
1282627,
1282657,
1282867,
1282949,
1283050,
1283784,
1284953,
1284985,
1285011,
1285047,
1285426,
1285654,
1285672,
1285674,
1285679,
1285721,
1285797,
1285806,
1285852,
1285953,
1285959,
1285960,
1285963,
1285967,
1286063,
1286067,
1286101,
1286116,
1286117,
1286157,
1286162,
1286163,
1286230,
1286256,
1286296,
1286300,
1286311,
1286346,
1286376,
1286379,
1286380,
1286382,
1286393,
1286418,
1286494,
1286507,
1286508,
1286548,
1286552,
1286558,
1286575,
1286659,
1286673,
1286692,
1286710,
1286910,
1286975,
1286977,
1287033,
1287039,
1287089,
1287103,
1287307,
1287309,
1287310,
1287341,
1287356,
1287394,
1287417,
1287418,
1287419,
1287699,
1287744,
1287748,
1287777,
1288644,
1288645,
1288650,
1288663,
1289301,
1290164,
1290455,
1290483,
1290484,
1290487,
1290948,
1290951,
1291264,
1291325,
1291422,
1291479,
1291586,
1291666,
1292284,
1292346,
1292462,
1292491,
1293283,
1293621,
1293785,
1293935,
1294045,
1294075,
1294421,
1294538,
1294758,
1295054,
1295375,
1295376,
1295733,
1297669,
1298114,
1298702,
1298703,
1298704,
1298705,
1298706,
1298708,
1298709,
1298710,
1298711,
1298712,
1299978,
1300060,
1300179,
1300182,
1300183,
1300184,
1300203,
1300315,
1300319,
1300368,
1300370,
1300632,
1300688,
1300693,
1300731,
1300758,
1300832,
1300887,
1301985,
1302386,
1303212,
1307879,
1308088,
1308098,
1308099,
1308120,
1310364,
1310368,
1310370,
1313550,
1314944,
1316979,
1316980,
1317220,
1318904,
1318906,
1320859,
1320958,
1320968,
1320988,
1327717,
1288831,
1291625,
1291626,
1291627,
1291628,
1293453,
1293625,
1301251,
1301262,
1301305,
1301321,
1301409,
1301419,
1301542,
1301545,
1301569,
1302021,
1302050,
1302164,
1302168,
1302240,
1308934,
1309753,
1310202,
},
["NOT THE FACE"] = {
258295,
258296,
259375,
},
["Chamar Gavião"] = {
258299,
},
["Brincando de Pique-pega"] = {
258301,
258330,
258331,
258332,
},
["Despawn Tika"] = {
258302,
},
["Instruções de Natal'hakata"] = {
258308,
},
["Bwonsamdi Final Convo (DNT)"] = {
258311,
},
["Summon Salton"] = {
258312,
},
["Algema"] = {
258313,
},
["Kill Credit Loti"] = {
258314,
},
["Teleporte para Cenário"] = {
258315,
304327,
},
["Segurar Braço"] = {
258316,
},
["Escudo Antimotim"] = {
258317,
},
["Opened Bwonsamdi's Gate (DNT)"] = {
258319,
313730,
},
["Segurar Perna"] = {
258320,
},
["Lâmina Imunda"] = {
258321,
},
["Quest Credit - Jewel of the Tides - Talk to Salton"] = {
258322,
},
["Sea Shrine - Glow Effect"] = {
258325,
},
["Vapores Enfurecedores"] = {
258329,
},
["Chaveiro da Angra do Facão"] = {
258333,
},
["Abandon - Remove Tracking Quests"] = {
258335,
},
["Barril de Blecaute"] = {
258337,
258338,
258874,
258875,
258878,
},
["Gorilla Sleep On Spawn"] = {
258343,
},
["Event - Witch Trial Started"] = {
258345,
},
["Teleport Despawn"] = {
258351,
},
["End Fight Conversation"] = {
258353,
},
["Despawn Tortollan Summons"] = {
258358,
},
["Jogar Madeira"] = {
258362,
443803,
443804,
},
["Pilha de Sucata"] = {
258365,
},
["Death Titan Test"] = {
258369,
},
["Garras do Descriador"] = {
258373,
258375,
},
["Trick Shots Aimed Shot Targeting"] = {
258374,
},
["Trick Shots Rapid Fire Targeting"] = {
258376,
},
["Quest Credit - The Violet Shrine - Investigate"] = {
258377,
},
["Rakera Avistada"] = {
258380,
},
["Conversation: Rakera Spotted"] = {
258382,
},
["Estado de Fotógrafo"] = {
258389,
258395,
258396,
},
["Encarregado da Serraria"] = {
258391,
},
["Sobras de Armadura"] = {
258393,
258397,
},
["Kill Credit - Armor Scraps - Normal"] = {
258394,
},
["Barge Ride, Summon T-Rex"] = {
258400,
},
["Barragem de Sangue"] = {
258401,
258405,
323156,
},
["Wicker Man Aura"] = {
258402,
},
["Summon Peon"] = {
258411,
},
["Summon Stump"] = {
258413,
},
["General Trigger 4"] = {
258414,
321878,
},
["Evocar Morcego de Troll Sangrento"] = {
258426,
},
["Conexão do Arco-íris"] = {
258428,
},
["Machado do Lenhador"] = {
258430,
259001,
289744,
290150,
},
["Trigger Talanji Take a Breather (DNT)"] = {
258438,
},
["Passeio de Barcaça, Evocar Bruxa de Sangue Cazex"] = {
258439,
},
["Evocar T-Rex Final"] = {
258440,
258460,
},
["Trigger Talanji Trigger Finale (DNT)"] = {
258443,
},
["Quest Backup"] = {
258444,
258445,
},
["Kill Credit - Armor Scraps - Knights"] = {
258446,
},
["Kill Credit - Armor Scraps - Riflemen"] = {
258447,
},
["Kill Credit - Armor Scraps - Harthan Lightblade"] = {
258448,
},
["Kill Credit - Armor Scraps - Delen Brightwood"] = {
258449,
},
["Escort Phase Exclusion Aura Cancel"] = {
258450,
},
["Tell Joan to Start Escort"] = {
258451,
},
["Recém-petrificado"] = {
258453,
},
["Produção de Tropas"] = {
258456,
},
["Despawn Blood Troll Ambusher Summons"] = {
258457,
},
["Despawn All Riverboat Summons"] = {
258458,
},
["Update Phase Shift - 25s Delay"] = {
258459,
},
["Quest Credit - The Storm Shrine - Investigate"] = {
258461,
},
["Akunda Libertada"] = {
258462,
281152,
},
["Fila para Caminhada Temporal: Ulduar"] = {
258464,
},
["Ilha"] = {
258467,
},
["Lembrar"] = {
258470,
258471,
},
["Conversation: Rakera Remembers"] = {
258476,
},
["Sertões Setentrionais"] = {
258477,
},
["Vale Gris"] = {
258479,
258553,
},
["Subjugar Elementos"] = {
258480,
},
["Cordilheira das Torres de Pedra"] = {
258481,
258555,
},
["Sertões Meridionais"] = {
258482,
258557,
},
["Mil Agulhas"] = {
258484,
258559,
},
["Feralas"] = {
258485,
258560,
},
["Pântano Vadeoso"] = {
258486,
258561,
},
["Tanaris"] = {
258487,
258562,
},
["Selva Maleva"] = {
258488,
258563,
1288386,
},
["Hibérnia"] = {
258489,
258564,
},
["Cratera Un'Goro"] = {
258490,
258565,
},
["Silithus"] = {
258491,
258566,
},
["Floresta de Pinhaprata"] = {
258492,
},
["Terra Fantasma"] = {
258493,
},
["Contraforte de Eira dos Montes"] = {
258495,
},
["Planalto Arathi"] = {
258497,
258567,
},
["Selva do Espinhaço Setentrional"] = {
258498,
258568,
},
["Terras Agrestes"] = {
258499,
258569,
},
["Cabo do Espinhaço"] = {
258500,
258570,
},
["Terras Pestilentas Ocidentais"] = {
258501,
258571,
},
["Pântano das Mágoas"] = {
258502,
258572,
},
["Ermos"] = {
258503,
258573,
},
["Garganta Abrasadora"] = {
258504,
258574,
},
["Barreira do Inferno"] = {
258505,
258575,
},
["Estepes Ardentes"] = {
258508,
258576,
},
["Terras Pestilentas Orientais"] = {
258509,
258577,
},
["Península Fogo do Inferno"] = {
258510,
258578,
},
["Pântano Zíngaro"] = {
258511,
258579,
},
["Mata Terokkar"] = {
258512,
258580,
},
["Nagrand"] = {
258513,
258541,
258581,
258608,
455237,
},
["Montanhas da Lâmina Afiada"] = {
258514,
258582,
},
["Vale da Lua Negra"] = {
258516,
258584,
258604,
455234,
},
["Ermo das Serpes"] = {
258519,
258587,
},
["Serra Gris"] = {
258520,
258588,
455238,
},
["Zul'Drak"] = {
258521,
258589,
},
["Monte Hyjal"] = {
258526,
258593,
455229,
},
["Vashj'ir"] = {
258527,
258594,
},
["Geodomo"] = {
258528,
258595,
},
["Uldum"] = {
258529,
258596,
455232,
},
["Planalto do Crepúsculo"] = {
258530,
258597,
300078,
300079,
455233,
},
["Floresta de Jade"] = {
258531,
258598,
450734,
},
["Vale dos Quatro Ventos"] = {
258532,
258599,
455553,
},
["Selva de Krasarang"] = {
258533,
258600,
},
["Monte Kun-Lai"] = {
258534,
258601,
451776,
},
["Estepes de Taolong"] = {
258535,
258602,
},
["Ermo do Medo"] = {
258536,
258603,
},
["Serra Fogofrio"] = {
258537,
},
["Gorgrond"] = {
258538,
258605,
455236,
},
["Talador"] = {
258539,
258606,
},
["Agulhas de Arak"] = {
258540,
258607,
},
["Exit Barge Phase (DNT)"] = {
258545,
258547,
},
["Conversation: Jakra'zet's Plan"] = {
258546,
},
["Costa Negra"] = {
258548,
285803,
285804,
285805,
288172,
288174,
290266,
290268,
},
["Cerro Oeste"] = {
258549,
},
["Loch Modan"] = {
258550,
},
["Ilha Névoa Rubra"] = {
258551,
},
["Montanhas Cristarrubra"] = {
258552,
},
["Floresta do Crepúsculo"] = {
258554,
1263003,
},
["Pantanal"] = {
258556,
},
["Sino da Convocação"] = {
258609,
},
["Crédito de Abate Posicionado"] = {
258613,
},
["Canal Mágico"] = {
258616,
},
["Quest Credit - Shrine of the Sands - Investigate"] = {
258619,
},
["Quest Credit - The Shrine of Nature - Investigate"] = {
258620,
},
["Quest Credit - The Crimson Shrine - Investigate"] = {
258621,
},
["Prisoner Intro Conversation"] = {
258623,
},
["Prisoner Outro Conversation"] = {
258624,
},
["Quest Credit - Not All That Glitters - First Objective"] = {
258641,
},
["Rubellite - Swim Speed Bonus +5% (DNT)"] = {
258645,
},
["Libertar Saurolisco"] = {
258655,
},
["Sarah's Second Spell Test"] = {
258658,
},
["Pesquisa"] = {
258665,
404647,
404658,
464597,
},
["Anel de Escalada"] = {
258668,
258669,
259768,
},
["Cosmetic Red Gem - Aura"] = {
258671,
},
["Cosmetic Green Gem - Aura"] = {
258679,
},
["REUSEME"] = {
258680,
372720,
372752,
},
["Cosmetic Blue Gem - Aura"] = {
258682,
},
["Retorcer Espírito"] = {
258689,
259075,
259228,
},
["Backup Credit - Find Edwin"] = {
258692,
},
["Backup Credit - Save  Edwin"] = {
258693,
},
["Redefinir Ping"] = {
258694,
258708,
259789,
261929,
},
["Summon Wood"] = {
258700,
258701,
259599,
259600,
259601,
},
["Area Death (Non-Players)"] = {
258702,
},
["Ouro Corrompido"] = {
258703,
277072,
},
["Backup Credit - Save  Edwin, Again"] = {
258710,
},
["Fluxo Espiritual"] = {
258712,
},
["Cleanup"] = {
258715,
279923,
280638,
},
["Resgatar Coçadinha"] = {
258717,
},
["Arranhado!"] = {
258718,
},
["Giant Jewel - Cosmetic"] = {
258720,
},
["Fetiche Porcino Pendurado"] = {
258721,
},
["Produção de Veículo"] = {
258728,
},
["Filtro de Plano de Fundo"] = {
258730,
},
["Poder de Sargeras"] = {
258731,
},
["Apito Militar"] = {
261734,
},
["Filtro de Terras do Fogo"] = {
258749,
},
["Filtro de Gélido Lamento"] = {
258750,
},
["Filtro de Sha"] = {
258751,
},
["Filtro do Crepúsculo"] = {
258752,
},
["Tapa no Ombro"] = {
258756,
},
["Jogar Remo"] = {
258757,
},
["Green Jewel - Bunny - Cosmetic"] = {
258759,
},
["Blue Jewel - Bunny - Cosmetic"] = {
258760,
},
["Cosmetic - Ground Smoke Blue (50% scale)"] = {
258761,
},
["Red Jewel - Bunny - Cosmetic"] = {
258762,
},
["Evocar Baine"] = {
258763,
258764,
285361,
},
["Vault Gem - Blue Beam"] = {
258765,
},
["Vault Gem - Green Beam"] = {
258766,
},
["Vault Gem - Red Beam"] = {
258767,
},
["Corte Divisor"] = {
258768,
},
["Esmeralda Estilhaçada"] = {
258774,
},
["Safira Estilhaçada"] = {
258775,
},
["Jorro Marítimo"] = {
258777,
},
["First 3 Shrines Complete - Samuel RP"] = {
258784,
},
["Fogo em Fúria"] = {
258785,
260873,
},
["Impacto de Pipoca"] = {
258786,
},
["Roupa de Lenhador"] = {
258788,
259335,
259337,
259338,
},
["Summon Taelia"] = {
258789,
},
["Summon Pike"] = {
258790,
},
["Cosmetic - Reading Book, Standing"] = {
258793,
273259,
389531,
393603,
397765,
},
["Vaga-Luzente"] = {
258796,
258797,
},
["Desenho: Foco do Quebra-joias"] = {
258800,
},
["Filtro Argus"] = {
258803,
258811,
258817,
},
["Caldeirão Borbulhante"] = {
1285455,
1288466,
},
["Você conseguiu!"] = {
258812,
},
["Feitiço de Teste do Jeremy"] = {
258813,
},
["Filtro Crepúsculo"] = {
258815,
},
["Da'jul's Fire Stance (DNT)"] = {
258816,
},
["Filtro Gélido Lamento"] = {
258818,
},
["Filtro Sha"] = {
258819,
},
["Filtro Terras do Fogo"] = {
258820,
},
["Testando Testando 123"] = {
258821,
},
["Force Summoner to Ride Vehicle"] = {
258827,
},
["Lâmina da Aniquilação"] = {
258832,
258833,
258834,
258835,
329613,
},
["Alma Dilacerada"] = {
258836,
258839,
258939,
260899,
},
["Foice Dilaceradora de Almas"] = {
258838,
},
["Cosmetic Dead Drowned (DNT)"] = {
258840,
434531,
},
["Cosmetic Blood Melt Away (DNT)"] = {
258842,
},
["GENERIC - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
258843,
290609,
397462,
409843,
430251,
430944,
452761,
453579,
454480,
1236771,
1238692,
1245559,
1245893,
1261541,
1269821,
1288320,
1288340,
1291833,
1317512,
},
["Set Threat -1 [DNT]"] = {
258847,
263146,
},
["Dummy Ping"] = {
258849,
263451,
},
["Capacete de Mergulho Antigo"] = {
258852,
},
["Limpar Fantasmas"] = {
258853,
},
["Quest Credit - The Missing Chapter - Search for Clues"] = {
258856,
},
["Quebrar Essência"] = {
258860,
320338,
1245759,
},
["Criar Tradução"] = {
258861,
},
["Vasculhar Constructo Despedaçado"] = {
258862,
},
["Intervenção do Profeta"] = {
258870,
},
["Sentar e Conversar"] = {
258872,
},
["A Garantia do Chefe"] = {
258880,
258884,
},
["Rastro de Ruína"] = {
258881,
},
["Lamentando"] = {
258882,
},
["Ciclo de ódio"] = {
258887,
},
["Projétil Perfurante"] = {
258901,
},
["Plataforma Amp de FOR-Ç"] = {
258902,
},
["Ops."] = {
258909,
},
["Evocar Ten. Alvorada"] = {
258940,
263740,
},
["Manter Evocações"] = {
258941,
263741,
263759,
263768,
274729,
275696,
283608,
298086,
305503,
305958,
325456,
343589,
1286170,
1286185,
1286422,
1286424,
1287926,
1287939,
},
["A Mão de Antu'sul"] = {
258943,
},
["Kill Credit: Entranced Soldiers rescued"] = {
258944,
},
["First 3 Shrines Complete - Seshuli RP (DNT)"] = {
258947,
},
["Hipnotizado"] = {
258951,
267825,
471086,
1214598,
1253318,
},
["Mask Interact 1"] = {
258952,
258961,
},
["Mask Interact 2"] = {
258953,
258962,
},
["Mask Interact 3"] = {
258955,
258963,
},
["Summon Brother Pike"] = {
258958,
},
["Aviso para Abandonar"] = {
258959,
},
["Cosmetic State Effects"] = {
258964,
},
["(TEST) Legion Blacksmithing"] = {
258965,
},
["(TEST) Legion Blacksmith"] = {
258966,
},
["Catalisador de Azerita"] = {
258971,
258973,
258983,
},
["JKL - Teste de Projétil"] = {
258975,
},
["Missão em Serviço Especial"] = {
258997,
259058,
259067,
259078,
259080,
259081,
},
["Broken Gate Approach Boss Whisper"] = {
259021,
},
["Ping Pike"] = {
259024,
},
["Cancel Avatar of Aggramar"] = {
259033,
},
["Cosmetic - Osprey in Mouth"] = {
259034,
},
["Passar Balde d'Água"] = {
259036,
},
["Agarro"] = {
259038,
1280590,
},
["Visual: Grab On"] = {
259039,
},
["Summon Corpse"] = {
259040,
},
["Ensinar Nodo de Transporte: K3, Picos Tempestuosos"] = {
259042,
},
["Ônus Esquecido"] = {
270297,
270298,
270299,
277747,
278062,
279222,
},
["Portões Alcançados"] = {
259045,
},
["Carry Crate (Troll Male)"] = {
259046,
259050,
},
["Tem Alma"] = {
259048,
277758,
277762,
284212,
325662,
340489,
},
["Caixote do Juca"] = {
259049,
},
["Sharpen Weapon (Troll Male)"] = {
259051,
},
["Dissolução de Saída de Água"] = {
259053,
1253646,
1291651,
},
["Carregar Canhão"] = {
259056,
},
["Removendo"] = {
259059,
306360,
417934,
432925,
434634,
453348,
1253508,
},
["Forward Thrust"] = {
259065,
},
["Bonus Roll 3.0"] = {
259072,
},
["Summon Battalion Laborer"] = {
259073,
},
["Pegar Canhão"] = {
259076,
},
["Acendendo..."] = {
259082,
},
["Lenhador"] = {
259083,
259340,
1233533,
1233534,
1233636,
1266232,
},
["Reap Soul"] = {
259088,
},
["Warfront NPC"] = {
259089,
265395,
265398,
265399,
265400,
266161,
279514,
},
["Final Zuldazar"] = {
259090,
},
["Zuldazar Finale - Final Stage"] = {
259091,
},
["Kill Credit: Evidence collected"] = {
259093,
},
["Teleporte para Lordaeron"] = {
259094,
},
["Definir Vida Aleatória, 30-50%"] = {
259095,
},
["COSMETIC - Bonfire (DNT)"] = {
259096,
280981,
},
["Uma bagatela"] = {
259103,
259107,
259108,
259109,
},
["Saltar para Hir'eek"] = {
259111,
},
["Bringing Hexy Back"] = {
259112,
259113,
259114,
259115,
},
["Máscara Tiki da Morte"] = {
259116,
},
["Conversation: Rikal Reacts"] = {
259117,
},
["Portal para o Totem do Trovão"] = {
259122,
},
["Fatalmente Corrompido"] = {
259123,
},
["Incomodando"] = {
259126,
},
["Heavyweight [DNT]"] = {
259134,
},
["Destruição de Cristal"] = {
259135,
},
["Posicionar Canhão"] = {
259137,
},
["DEBUG - Get Cursor Loc"] = {
259142,
},
["Inversão de Crescimento"] = {
259143,
},
["Chamado do Abismo"] = {
259148,
264595,
264940,
446079,
446081,
464931,
},
["Segurando uma bebida."] = {
259149,
},
["Destrancando..."] = {
259152,
370789,
370881,
},
["Boost 2.0 [DemonHunter|Havoc] - Set CD for Eye Beam for practice"] = {
259153,
},
["Enfurecendo..."] = {
259154,
},
["Summon Lieutenant Bauer"] = {
259155,
},
["Summon Specialist Wembley"] = {
259156,
},
["Hauer está Perto"] = {
259157,
},
["Wenderson está Perto"] = {
259158,
},
["Evocar Aliados"] = {
259159,
},
["Ímpeto Escornador"] = {
259160,
},
["Velocidade de Gonk"] = {
259161,
},
["Pouso Explosivo"] = {
259163,
},
["Pronto para Remar"] = {
259164,
},
["Misteriorizado"] = {
259167,
259229,
281670,
},
["Credit - Witch Stuff  Destroyed"] = {
259169,
},
["Credit - Carved Stone Clue One"] = {
259170,
},
["Credit - Carved Stone Clue Two"] = {
259171,
},
["Credit - Carved Stone Clue Three"] = {
259172,
},
["Arpão de Zeth'jir"] = {
259173,
259276,
259305,
259312,
259314,
259316,
},
["Mesa de Construção"] = {
259175,
},
["Senhor da Guerra Zul-ka Morto"] = {
259177,
},
["Atal'Dazar"] = {
259178,
},
["Recrutando"] = {
259179,
275953,
276694,
351895,
351905,
},
["Boost 2.0 [DemonHunter|Havoc] - Advanced Combat B - Watcher"] = {
259181,
},
["Kill Credit: Urn"] = {
259183,
259211,
},
["Kill Credit: Potion"] = {
259184,
},
["Kill Credit: Gong"] = {
259185,
},
["Kill Credit: Urn 2"] = {
259192,
},
["Cris da Maré Saqueado"] = {
259193,
},
["Sinalizador Abissal Saqueado"] = {
259196,
},
["Dragonas do Clamaondas Saqueadas"] = {
259197,
},
["Kill Credit: Kraken slain"] = {
259198,
},
["Todas as Almas Recuperadas"] = {
259199,
},
["Credit - Carved Stone Clue Four"] = {
259200,
},
["Dragonas do Clamaondas"] = {
259203,
259475,
},
["Todas as Ancoragens Destruídas"] = {
259204,
},
["Espírito do Ouro"] = {
259205,
},
["Lady Trovamare morta"] = {
259206,
},
["Alma Recuperada"] = {
259207,
319637,
331146,
},
["Ancoragem Destruída"] = {
259208,
},
["Evocar Espírito do Ouro"] = {
259209,
},
["Constellar Combat Checker"] = {
259210,
},
["Despawn Summons and Update Phase"] = {
259215,
},
["Vol'Jamba Phasing"] = {
259221,
},
["Cavalgar Har'leena"] = {
259223,
},
["Set Health 10% (DNT)"] = {
259227,
1261556,
},
["Quebraondas"] = {
259232,
277216,
426762,
},
["Fetiche de Jin'Tiki"] = {
259234,
},
["Titan Keeper Malfunction (DNT)"] = {
259237,
},
["Phase Update"] = {
259239,
},
["Dummy Poof"] = {
259240,
},
["8.0 Carry Barrel New Anim (Upper Body Anim Kit)"] = {
259244,
},
["_JKL - WoS Visual Test"] = {
259245,
},
["Void Rift Incoming Visual"] = {
259248,
},
["Credit - Recruit Inducted"] = {
259251,
},
["Ding!"] = {
259253,
},
["Credit - Captain Cleardawn"] = {
259256,
},
["Credit - Ensign Mace"] = {
259257,
},
["Credit - Ensign Sterntide"] = {
259258,
},
["Credit - Lieutenant Yorrick"] = {
259259,
},
["Credit - Falconter Notley"] = {
259260,
},
["Blood Absorb (DNT)"] = {
259265,
},
["Blood Infuse (DNT)"] = {
259266,
},
["Acende o candieiro!"] = {
259289,
},
["Summon Pterrordax"] = {
259268,
},
["Clear Taxi Aura"] = {
259269,
},
["Ataque Flanqueante"] = {
259272,
259278,
259516,
269751,
269752,
269754,
462037,
462038,
462039,
462041,
1249903,
},
["Sair de Área RP"] = {
259274,
},
["PRINT ALL INCOMING SPELL DAMAGE"] = {
259280,
},
["Advertência de Objetivo do Jogador"] = {
259286,
},
["It's Lit!"] = {
259287,
},
["General Trigger 7"] = {
259288,
270111,
270112,
},
["Ejeção Tardia"] = {
259292,
},
["Credit - Notes Taken"] = {
259297,
},
["Esmaga-cabeça"] = {
259298,
},
["Punhado de Cálamos"] = {
259300,
},
["Meneio Amplo"] = {
259302,
295492,
295493,
316855,
344935,
446462,
},
["Feixe de Fissura de Alleria"] = {
259307,
},
["Feixe de Fissura Arcana"] = {
259308,
},
["Reverse Cast Ride Vigil Hill Cannon"] = {
259310,
},
["Raiva Esfomeada"] = {
259313,
},
["Feixe de Fissura do Fogo"] = {
259317,
},
["Poder Abissal"] = {
259318,
},
["Ataques com Arpão"] = {
259319,
},
["Drusa de Azerita"] = {
259326,
},
["Giro Gangrenoso"] = {
259328,
},
["Torrente Congelante"] = {
259352,
},
["Área de Areia"] = {
259330,
},
["Desenho: Pena Sanguínea de Lana'thel"] = {
259346,
},
["Samuel Avisado"] = {
259347,
},
["Ordens a Samuel"] = {
259348,
},
["Mandar Pique para Casa"] = {
259351,
},
["Cancel Brother Pike"] = {
259354,
},
["Credit - Ritual Circle"] = {
259356,
},
["Estandarte de Batalha dos Proudmore"] = {
259360,
},
["Pedras Despertas"] = {
259359,
},
["Ping Raptor Baby - Discover Chief's Corpse"] = {
259371,
},
["Kill Credit - Rescue Tika"] = {
259372,
},
["Lançar Cabeça de Peixe"] = {
259378,
},
["Golpe do Comandante"] = {
259380,
},
["Check if part 2 quests have been accepted (DNT)"] = {
259381,
},
["Talho de Concha"] = {
259382,
303215,
},
["Revolta da Maré"] = {
259386,
259576,
},
["Fúria do Mangusto"] = {
259388,
282223,
1252708,
},
["Chakrans"] = {
259391,
259396,
259398,
260420,
267605,
267617,
267666,
},
["Don't See Second Titan Keeper (DNT)"] = {
259392,
},
["Cancel Don't See Second Titan Keeper (DNT)"] = {
259393,
},
["Check if part 2 quests have been completed (DNT)"] = {
259394,
},
["Credit - Cellar Explored"] = {
259401,
},
["Fissura Espacial - OCULTADOR"] = {
259407,
},
["Banquete de Cozinha de Navio"] = {
259418,
259419,
},
["Banquete Abundante do Capitão"] = {
259421,
},
["Kul Tiramisu"] = {
259411,
259412,
},
["Pernil Assado com Mel"] = {
259414,
259415,
},
["Tortas de Fruta-corvo"] = {
259424,
259425,
},
["Peixe com Batatas do Pântano"] = {
259427,
259428,
},
["Bagre Grelhado"] = {
259430,
259431,
},
["Lombinho Condimentado"] = {
259433,
259434,
},
["Pão de Loa"] = {
259436,
259437,
},
["Torta do Marinheiro"] = {
259439,
259440,
},
["Sarapatroll"] = {
259442,
259443,
},
["Cioba Condimentada"] = {
259445,
259446,
},
["Canhão Titânico"] = {
259461,
259677,
},
["Explosão de T-Rex"] = {
259463,
},
["T-Rex Explode - BONE MISSILE (DNT)"] = {
259464,
},
["T-Rex Explode - Spawn Bones (DNT)"] = {
259466,
},
["Dádiva de Gonk"] = {
259473,
},
["Cris da Maré"] = {
259476,
265336,
},
["Sinalizador Abissal"] = {
259477,
264864,
265601,
},
["Dádiva de Pa'kul"] = {
259480,
},
["Capitão Aliado"] = {
259481,
},
["Essência Disfarçada"] = {
259488,
},
["Nacos Gordurentos"] = {
259494,
259498,
},
["Bomba de Fogo Indômito"] = {
259495,
265163,
282214,
282216,
390382,
1253171,
},
["Presentear Paramentos"] = {
259515,
274958,
},
["Titan Conversation (DNT)"] = {
259508,
},
["Criar Isca"] = {
259509,
389867,
389986,
},
["Guardião da Nascente"] = {
259510,
275263,
},
["Destruction"] = {
259511,
},
["Pedra Cantante"] = {
259513,
260814,
},
["Exibir Pedra Cantante"] = {
259514,
259518,
},
["Fortalecer Portal"] = {
259517,
},
["O bando de guerra"] = {
259522,
259567,
259755,
},
["Phase Exclusion"] = {
259526,
},
["Event - Cleardawn Leaves"] = {
259530,
},
["Espírito do Loa"] = {
259535,
},
["Chegada do Teleporte"] = {
259544,
},
["Summon Gral"] = {
259548,
},
["Cadeira de Pescador do Haroldo"] = {
259549,
259566,
},
["Soco Potente"] = {
259551,
290462,
},
["Bloodbound Ledger - Kill Credit"] = {
259555,
},
["Perscrutando a Escuridão"] = {
259562,
266115,
283105,
301168,
},
["Client Scene Start (DNT)"] = {
262199,
262205,
281409,
335769,
},
["Escudo do Guardião Titânico"] = {
259570,
},
["Blood Troll Army Scene (DNT)"] = {
259571,
},
["Titan Hezrel Ride (STM)"] = {
259577,
},
["Argus Mythic Heal"] = {
259581,
},
["Configuração de Cerco"] = {
259585,
},
["Bloodbound Ledger - Missile - Left Hand - SCS"] = {
259588,
},
["Aceito"] = {
259589,
282727,
},
["Ira de Azshara"] = {
259590,
300997,
1234392,
1234393,
1234394,
1234395,
1234396,
},
["Bloodbound Ledger - Missile - Right Hand - SCS"] = {
259591,
},
["Atrás Deles!"] = {
259593,
},
["Acordado!"] = {
259594,
},
["Trigger Self and Summons"] = {
259596,
},
["Preparar Canhões"] = {
259605,
259607,
},
["Proteção de Hezrel"] = {
259611,
},
["Édito do Sacrifício"] = {
259624,
259628,
},
["Dilema do Prisioneiro"] = {
259614,
260263,
266463,
266465,
266472,
267601,
},
["Ataque de Cerco"] = {
259615,
264290,
270875,
274125,
},
["Warn about Bloody Apocalypse (DNT)"] = {
259617,
},
["Rasgo Repulsivo"] = {
259618,
},
["Trenó Pinguínico"] = {
259622,
281133,
},
["Ateena Kill Credit (DNT)"] = {
259629,
},
["Pausa Oportuna"] = {
259630,
},
["Penguin Slide Override"] = {
259631,
},
["Graça de Rastakhan"] = {
259654,
},
["Falloff (Dest)"] = {
259655,
},
["Evocar Guardião - Avatar do Sacrifício"] = {
259663,
},
["Contrato de Sangue: Sacrifício"] = {
259665,
259666,
},
["Summon Talanji to ride Hezrel (DNT)"] = {
259667,
},
["Desacelerado pela Neve"] = {
259669,
},
["Soak (Dest)"] = {
259671,
},
["Kite Beam (Highmountain, Triangle)"] = {
259680,
},
["Kite Beam (Highmountain, Eagle)"] = {
259681,
},
["Fortalecendo..."] = {
259684,
},
["Carry Crate (Horde) With Kneeling"] = {
259686,
},
["Perseguição de Yeti"] = {
259687,
},
["Louco de Mel"] = {
259688,
},
["Cancel Yeti Chase"] = {
259689,
},
["Bênção de Gral"] = {
259690,
262556,
299760,
299761,
299763,
299765,
299775,
299782,
},
["Signing"] = {
259695,
259931,
},
["Jogar Fruta"] = {
259698,
},
["Teleport to Pengling Sledding Start"] = {
259699,
},
["Area Denial"] = {
259704,
},
["Brutossauro da Caravana"] = {
259705,
},
["Dog Ping"] = {
259713,
},
["Esporos em Decomposição"] = {
324883,
},
["Calafrio de Gral"] = {
259722,
},
["Destruir Círculo da Vinculação"] = {
259726,
263864,
},
["Erguer Berserker"] = {
259733,
},
["Ouvidos Tapados"] = {
259737,
},
["Zone Aura - Screen Effect - Pen and Ink"] = {
259738,
},
["Garras Pétreas"] = {
259739,
343159,
},
["Pergaminho da Mão do Destino"] = {
259742,
259876,
263714,
},
["Black Slime - Aggro Visual"] = {
259743,
},
["Portão da Fortaleza"] = {
259745,
},
["Gancho do Destino"] = {
259747,
259770,
},
["Black Ink - Aggro Player"] = {
259748,
},
["Pedra do Destino"] = {
259752,
},
["Summon Panicked Quilboar"] = {
259757,
},
["Tesoura do Destino"] = {
259759,
},
["Pedra de Afiar"] = {
259761,
448794,
},
["Cena do Cliente - Intro - Configuração"] = {
259762,
},
["Papel do Destino"] = {
259764,
259818,
},
["Acenar a Mão do Destino"] = {
259769,
},
["Investida Sagrada"] = {
259772,
259773,
361395,
361402,
361407,
361413,
1229246,
1229247,
},
["Detonação Instável"] = {
259780,
},
["Sorte do Destino"] = {
259779,
259781,
},
["Rune 01 - Cosmetic"] = {
259790,
},
["[DNT] Data Analysis"] = {
259791,
259813,
260112,
267615,
},
["Revitalização do Destino"] = {
259794,
},
["Escovão"] = {
259795,
},
["Lucky (Remove Aura)"] = {
259796,
},
["Doomed (Remove Aura)"] = {
259797,
},
["Encharcado de Mel"] = {
259798,
},
["[DNT] Entered Central Platform"] = {
259799,
},
["Rune 02 - Cosmetic"] = {
259803,
},
["Rune 03 - Cosmetic"] = {
259804,
},
["Rune 04 - Cosmetic"] = {
259805,
},
["Frasco de Fogo Vulpera"] = {
259814,
259949,
},
["Trigger Hand of Fate to Stop (DNT)"] = {
259808,
},
["Hand of Fate Appear (DNT)"] = {
259809,
},
["Maintain Summon: Humphrey"] = {
259810,
},
["Hand of Fate Vanish (DNT)"] = {
259811,
},
["Conjured Ancient Trample (DNT)"] = {
259815,
},
["Carregando Jarra"] = {
259816,
},
["Balista Mata-céu"] = {
259819,
286399,
},
["Peneirando Gentilmente"] = {
259820,
260035,
268805,
},
["Segurando Jarra"] = {
259822,
},
["Garra Talhadora"] = {
259825,
},
["Kill Credit - Dirt Pile"] = {
259826,
},
["Ritual Complete - Kill Credit"] = {
259828,
},
["Glaive Gigantesca"] = {
259832,
277373,
},
["Anúncio de Pa'kul"] = {
259834,
},
["Rezan Conversation"] = {
259835,
},
["Runa Ativada"] = {
259838,
},
["Orbe Sangrenta"] = {
259839,
},
["Making Alchemical Fire"] = {
259841,
},
["S.E.L.F.I.E Pose (Blood Elf Male)"] = {
259842,
},
["Teleportar de Volta à Superfície"] = {
259843,
},
["Flex Pose (Blood Elf Female)"] = {
259844,
},
["Dissipate (DNT)"] = {
259847,
337933,
},
["Trovoada Reverberante"] = {
265969,
265976,
265980,
265981,
265982,
265983,
265984,
265985,
},
["Presa"] = {
259855,
346909,
350569,
350665,
389112,
1225022,
1225026,
1225030,
1225157,
1225160,
1225173,
1225701,
1227885,
1228279,
1228302,
1228315,
1228337,
1228340,
1230918,
1230922,
1231131,
1231134,
1256727,
},
["Vagem de Esporos atingida por Habilidade do Chefe"] = {
259862,
},
["Frango Cru"] = {
259863,
259866,
259871,
259881,
},
["Confiança Perdida"] = {
259869,
},
["Trigger Remove Saltpeter"] = {
259877,
},
["Add Saltpeter"] = {
259878,
},
["Falha na Criação de Fogo Alquímico"] = {
259879,
},
["Falconhurst Alchemist Minigame Tracking Aura"] = {
259884,
},
["Enxame Zumbidor"] = {
259885,
259886,
},
["Remove a Stack of Falconhurst Alchemist Minigame Tracking Aura"] = {
259887,
},
["Head Cosmetic - Idej"] = {
259889,
},
["Instalando Núcleo"] = {
259890,
473406,
1216649,
},
["Fogo de Assar"] = {
259893,
259894,
273270,
},
["Summon Sweeper"] = {
259901,
},
["Trigger Remove Hearthbloom"] = {
259902,
},
["Spray de Molho"] = {
259912,
},
["Add Hearthbloom"] = {
259905,
},
["Summon Penny Hardwick"] = {
259908,
},
["Acompanhando Pâmela Hardwick"] = {
259909,
},
["Trigger Remove Sulfur"] = {
259910,
},
["Add Sulfur"] = {
259914,
},
["Add Volatile Sap"] = {
259915,
},
["Trigger Remove Volatile Sap"] = {
259916,
},
["Cancel Sweeper Aura"] = {
259917,
263031,
},
["Carry Plate (Taco) With Work - Zandalari Female"] = {
259920,
},
["Carry Plate (Pepper) With Work - Zandalari Female"] = {
259922,
},
["Recrutar Peões"] = {
259923,
},
["Fila para a Batalha de Stromgarde"] = {
259925,
275149,
},
["Cancel Escort Penny"] = {
259926,
},
["Ping Gravy Target"] = {
259927,
},
["Misturando"] = {
279940,
},
["Frango Delicioso"] = {
259932,
},
["Virar à Esquerda"] = {
259933,
271602,
},
["Ordens de Falcoaria"] = {
259934,
},
["Cancel Falconry Orders"] = {
259935,
},
["Evocar Frango Delicioso"] = {
259936,
},
["Bota de Aço"] = {
259939,
},
["Impacto Propulsor"] = {
1217672,
1217674,
1233590,
},
["Lançar Frasco de Fogo"] = {
259941,
},
["Virar à Direita"] = {
259944,
271601,
1233906,
1239713,
},
["Mergulhar"] = {
259946,
},
["Void Summons (DNT)"] = {
259951,
263065,
},
["Projétil Ósseo"] = {
259952,
},
["Carry Bottle (Monkey) With Work - Zandalari Female"] = {
259954,
},
["Carry Bottle (Skull) With Work - Zandalari Female"] = {
259955,
},
["Aggro Winston"] = {
259961,
},
["Cursed Falcon Area Trigger"] = {
259962,
},
["Atacar Winston"] = {
259963,
},
["Ejetar Falcão"] = {
259967,
},
["Feixe de Vagem de Esporo"] = {
259968,
},
["Validar Crorguinho"] = {
259969,
},
["Urok Fake Devour (DNT)"] = {
259970,
},
["Drum (Goblin Male)"] = {
259972,
},
["Drum (Zandalari Male)"] = {
259974,
},
["Urok Chewing (DNT)"] = {
259976,
},
["Torrente Flamejante"] = {
259978,
259981,
},
["Evocações de Grifo"] = {
259988,
},
["Dreadtick Burst (DNT)"] = {
259989,
259991,
260003,
267941,
},
["Impulso da Garra"] = {
259994,
},
["Laço com Crorguinho"] = {
259996,
},
["Chamado da Rainha d'Areia"] = {
260001,
},
["Encadernação"] = {
260002,
260004,
260358,
},
["Drum (Orc Female)"] = {
260005,
},
["Choque da Tormenta"] = {
260008,
},
["Cosmetic - SitHigh and Drink Breakable (Zandalari Bottle)"] = {
260010,
265886,
},
["Vulnerable to Hungering Souls"] = {
260022,
},
["Trigger Saltpeter Visual"] = {
260027,
},
["Trigger Hearthbloom Visual"] = {
260028,
},
["Trigger Sulfur Visual"] = {
260029,
},
["Trigger Volatile Sap Visual"] = {
260030,
},
["Throw Hearthbloom Visual"] = {
260038,
},
["Don't See New Corpses - (DNT)"] = {
260041,
},
["Cancel Don't See New Corpses - (DNT)"] = {
260042,
},
["Rugido Rebelde"] = {
260047,
},
["Brush With Death - Begin Scene A"] = {
260049,
},
["Segurar Folha de Palmeira"] = {
260050,
},
["Cascata Entrópica"] = {
260051,
},
["Gume Vil"] = {
260059,
260063,
},
["Dreadtick Bomb (DNT)"] = {
260061,
},
["Espancamento Cruel"] = {
260067,
260266,
267108,
272237,
},
["Throw Sulfur Visual"] = {
260071,
},
["Throw Saltpeter Visual"] = {
260076,
},
["Throw Volatile Sap Visual"] = {
260077,
},
["Chamado de Crorguinho"] = {
260078,
},
["Dreadtick Bomb Pull (DNT)"] = {
260080,
260081,
},
["Seta de Besta"] = {
260094,
260095,
260144,
},
["Cursed Crossbowman Area Trigger"] = {
260097,
},
["Ímpeto Destrutivo"] = {
260100,
260101,
},
["Balas de Canhão Carregadas"] = {
260104,
},
["Sur'jan Not Geared (DNT)"] = {
260107,
},
["Sur'jan Left Shoulder (DNT)"] = {
260108,
},
["Sur'jan Both Shoulders (DNT)"] = {
260109,
},
["Sur'jan Fully Geared (DNT)"] = {
260110,
},
["Caderno Manchado de Mel"] = {
260114,
},
["Brush With Death - Cancel Scene"] = {
260115,
},
["Brush With Death - Cancel Scene - Targeted"] = {
260116,
},
["Caneta Encantada - Veículo"] = {
260117,
},
["Brush With Death - Begin Scene C"] = {
260118,
},
["Brush With Death - Slow Speed"] = {
260119,
},
["Introdução de Drustvar"] = {
260120,
260121,
},
["Death Realm Phase Out"] = {
260122,
265739,
},
["Check if part 3 quests have all been accepted"] = {
260124,
},
["Gluttonous Honey Slime Credit Pulse"] = {
260125,
260126,
},
["Mead Barrel Credit"] = {
260127,
},
["Alerta da Caverna"] = {
260128,
},
["Pérola Iridescente"] = {
260130,
299098,
},
["Hanging Man Aura"] = {
260133,
},
["Tosquiado"] = {
260134,
},
["Desviar"] = {
260135,
363567,
402620,
1217201,
1217204,
1217205,
1284461,
1324278,
},
["Pérola Manchada"] = {
260146,
},
["Siege Over, Move Cleardawn to Mayor"] = {
260150,
},
["Sentar e Beber"] = {
260152,
},
["Com bala na agulha"] = {
260153,
260167,
},
["Check if part 2 quests have all been accepted (DNT)"] = {
260155,
},
["Dizer a Claralvor para fazer o clone e, depois, ir para o Local B"] = {
260156,
},
["Local Sagrado"] = {
260157,
},
["Parar de Atirar"] = {
260158,
},
["Fatiamento Maníaco"] = {
260163,
},
["Cavalo de Proudmore 2"] = {
260176,
},
["Brush With Death - Rune 01 Credit"] = {
260178,
},
["Brush With Death - Rune 02 Credit"] = {
260179,
},
["Brush With Death - Rune 03 Credit"] = {
260180,
},
["Brush With Death - Begin Scene B"] = {
260181,
},
["Brush With Death - Eject Player"] = {
260187,
},
["Configuração: Broca"] = {
260189,
},
["Configuração: Combate"] = {
260190,
},
["Brush With Death - Quest Abandon"] = {
260192,
},
["Pulverização com Broca"] = {
260193,
260194,
260202,
261657,
270926,
271456,
},
["Loa Dissolve In (DNT)"] = {
260195,
},
["Destino Inevitável"] = {
260197,
},
["Loa Dissolve Out (DNT)"] = {
260198,
},
["Chamado do Loa"] = {
260203,
271985,
271987,
274920,
},
["Summon Torga (DNT)"] = {
260204,
},
["Tell player to summon Torga (DNT)"] = {
260206,
},
["Summon Krag'wa  (DNT)"] = {
260207,
},
["Summon Hir'eek  (DNT)"] = {
260208,
},
["Summon Bwonsamdi  (DNT)"] = {
260209,
},
["Tell player to summon Krag'wa  (DNT)"] = {
260210,
},
["Pilotar Lavrador"] = {
260590,
},
["Tell player to summon Hir'eek  (DNT)"] = {
260211,
},
["Tell player to summon Bwonsamdi  (DNT)"] = {
260212,
},
["Caos Duradouro"] = {
1270371,
},
["Summon Brug"] = {
260219,
},
["Tática de Guerrilha"] = {
260221,
},
["Advertência"] = {
260225,
260406,
262185,
272862,
424625,
425677,
428014,
429431,
429772,
429796,
431526,
434504,
1217699,
1217843,
1217846,
1217932,
1219120,
1263664,
1263702,
},
["Mistura Volátil"] = {
260230,
},
["Tiros Precisos"] = {
260240,
260242,
270436,
270437,
1257703,
},
["Mordida da Hidra"] = {
282908,
},
["Training Dummy - Zandalari Mask 01"] = {
260245,
},
["Sanguinário"] = {
260248,
260249,
},
["Training Dummy - Night Elf Mask"] = {
260250,
290181,
},
["Training Dummy - Orc Mask"] = {
260251,
},
["Training Dummy - Zandalari Mask 02"] = {
260252,
},
["Training Dummy - Troll Female Mask"] = {
260253,
281565,
},
["Training Dummy - Troll Male Mask"] = {
260254,
290182,
},
["Espreitando..."] = {
260255,
260261,
},
["Início da Vinheta da Fera de Vime"] = {
260260,
260296,
},
["Limpeza da Guerra dos Campodouro"] = {
260278,
},
["Metralhadora Giratória"] = {
260279,
260280,
266171,
266172,
1214798,
1214809,
1214813,
1225115,
},
["Cosmetic - Sit + Sleep Zzz"] = {
260284,
},
["Ponta da Lança"] = {
260285,
260286,
381654,
381657,
460852,
471536,
1280140,
},
["Corte Dilacerante"] = {
260291,
},
["Leque de Agulhas"] = {
260293,
},
["Boleadeira Ártica"] = {
260297,
390231,
},
["Cerzidura de Alma"] = {
260302,
},
["Mestre Atirador Perito"] = {
260309,
269576,
},
["Spell Training Test"] = {
260314,
},
["Reinício da Vinheta da Fera de Vime"] = {
260319,
},
["Druidesa-de-guerra Loti"] = {
260328,
262083,
},
["Marca do Bando de Guerra"] = {
260329,
262084,
},
["Aves de Rapina"] = {
260331,
},
["Kill Credit: Weapon Looted"] = {
260345,
},
["Velozvento"] = {
260347,
},
["Test Targeting Spell"] = {
260350,
},
["Summon Blood Tick"] = {
260353,
260768,
},
["Singularidade Nulificadora"] = {
260359,
},
["Efeito de Impacto do Míssil"] = {
260357,
},
["Salto com Garra"] = {
260365,
260366,
265528,
303761,
303762,
303794,
1275900,
1275901,
1275902,
},
["Otimização"] = {
260367,
342076,
},
["Summon Blood Tick - Tantrum"] = {
260368,
},
["Escudo de Força"] = {
300011,
},
["Segurar Dinamite"] = {
260377,
},
["Chave de Triciclo de Guerra"] = {
260379,
},
["Potencialização de Azerita"] = {
260380,
268539,
268632,
280769,
},
["Aggro Outrigger"] = {
260383,
},
["Pular da Balsa"] = {
260388,
},
["Summon Larva - Tantrum"] = {
260390,
},
["Evocar Larva"] = {
260391,
260411,
},
["Barricade Credit"] = {
260392,
},
["Disparos Letais"] = {
260393,
260395,
269502,
},
["Lumber Credit"] = {
260394,
},
["Cosmetic - Hanging Skull"] = {
260396,
},
["Cosmetic - SitGround and Talk Breakable"] = {
260397,
},
["Cosmetic - Sit and Talk Breakable Effect"] = {
260398,
},
["Cosmetic - WASit01 and Talk Breakable"] = {
260399,
435509,
},
["Tiros em Sequência"] = {
260404,
},
["Fim do Discurso"] = {
260408,
263478,
},
["Lote Avinagrado"] = {
260428,
},
["Sapador Goblin"] = {
260413,
},
["Diz aos Ouvintes para se Dispersarem"] = {
260417,
},
["Auto Attack Override"] = {
260422,
},
["Projétil dos Chakrans"] = {
260426,
267933,
279797,
},
["Cosmetic - SitLow and Drink Breakable (Zandalari Bottle)"] = {
260433,
280988,
},
["Instintos Primevos"] = {
260440,
265952,
279807,
279810,
},
["Summon Larva - Charge"] = {
260441,
},
["Instinto Primevo: Ferocidade"] = {
260442,
267104,
},
["Instinto Primevo: Rapidez"] = {
260443,
267133,
},
["Large Fetish Credit"] = {
260444,
},
["Small Fetish Credit"] = {
260445,
},
["Summon Blood Tick - Charge"] = {
260446,
},
["Fragmentos de Uul"] = {
260448,
260449,
260451,
},
["Cosmetic - SitLow and Throw Seeds Breakable (Zandalari Sack)"] = {
260450,
},
["Cosmetic - Sit and Throw Seeds Breakable Effect"] = {
260452,
},
["Presas Serrilhadas"] = {
260455,
314870,
314871,
},
["Tentáculos de Uul"] = {
260459,
260460,
260461,
260467,
},
["Escuridão Eruptiva"] = {
260465,
260504,
1214634,
1214638,
},
["Destroying Circle Credit"] = {
260469,
},
["Cosmetic - SpecialUnarmed (With Target)"] = {
260470,
},
["Cosmetic - AttackUnarmed (With Target)"] = {
260471,
340726,
},
["Cosmético de Ajudante"] = {
260472,
},
["Carregamento de Pergaminhos"] = {
260473,
},
["AI Cast - Collecting"] = {
260489,
},
["Tell Questgivers to Move"] = {
260492,
},
["Blood Tick Spawn Visual"] = {
260496,
},
["Analisar Portal"] = {
260497,
303795,
303874,
},
["Breakable WAStandEat 01"] = {
260503,
},
["Disparo Salmourado"] = {
260505,
260511,
},
["Battle of Bloodfire Ravine - Start"] = {
260507,
},
["Kill Credit: Defend the Hatching Egg"] = {
260510,
},
["Summon Concerned Child"] = {
260514,
},
["Maintain Summon: Concerned Child"] = {
260515,
},
["Cancel Summon: Concerned Child"] = {
260517,
},
["Evocar Otto"] = {
260518,
},
["Otto está Próximo"] = {
260519,
},
["Ping Demon Creator"] = {
260521,
},
["Otto está Ansioso"] = {
260523,
},
["Esconder"] = {
260526,
265661,
274147,
362717,
362781,
378819,
378820,
409388,
1229684,
},
["Lightning Rod Cosmetic"] = {
260528,
},
["Target Lightning Rod"] = {
260529,
},
["Mãos de Peixe"] = {
260537,
},
["Lightning Rod Controller"] = {
260540,
},
["Queimada"] = {
260541,
321832,
321833,
321836,
336752,
336755,
336762,
336813,
386662,
},
["Shadow Realm"] = {
260542,
},
["Nuu"] = {
260543,
},
["Varinha"] = {
260544,
},
["Coroa"] = {
260545,
},
["Espinhos Anímicos"] = {
260551,
267907,
267911,
267912,
},
["Soul Thorns (DEPRECATED)"] = {
260552,
260553,
},
["Interagível"] = {
260565,
},
["Transformação do Totem do Fogo"] = {
260571,
},
["Caderno Manchado de Mel Descoberto"] = {
260574,
260583,
},
["Battle of Bloodfire Ravine - Start Event"] = {
260584,
},
["Hino da Vinculação"] = {
260589,
260595,
260596,
},
["Ride Winston Vehicle"] = {
260591,
},
["Bota Ensopada de Mel Descoberta"] = {
260592,
260594,
},
["Kill Credit: Speak with Chronicler Kugro"] = {
260597,
},
["Ira Abissal"] = {
260598,
},
["Cancel Summon on Creator"] = {
260600,
},
["Marcador de Observação"] = {
260601,
290484,
},
["Remover Caderno Manchado de Mel"] = {
260603,
},
["Avanço Duplo"] = {
260604,
260605,
260606,
},
["Catalisador Reativo"] = {
260607,
},
["Extrato Entorpecedor"] = {
260616,
},
["Set Self to Phase"] = {
260620,
270767,
},
["Cosmetic - Parrot Pirate Hat"] = {
260621,
},
["Rachacrânio"] = {
260643,
427040,
447261,
447268,
},
["Mayor Phase Exclusion Aura"] = {
260656,
},
["Mayor Phase Exclusion Aura Cancel"] = {
260657,
},
["Óculos no Gorila"] = {
260676,
},
["Dizer para o Alquimista se Mover"] = {
260680,
},
["Cosmetic Explosion - Casting the First Stone"] = {
260682,
},
["Tremor de Ossos"] = {
260683,
},
["Mistura Nóxia"] = {
315807,
},
["Battle Ping"] = {
260689,
260690,
},
["Ajudando"] = {
260693,
322064,
342888,
343954,
351499,
352645,
352646,
352978,
361223,
377375,
410175,
430254,
430626,
449764,
467002,
1224314,
1227813,
1232135,
},
["Seta Espinhosa"] = {
260697,
260701,
370635,
},
["Estado do Devorador de Almas"] = {
260704,
},
["Aplicação de Onda 0"] = {
260711,
},
["Spawn Wave 1"] = {
260715,
284791,
},
["Tradição dos Altamonteses"] = {
260718,
},
["Aplicação de Onda 1"] = {
260719,
},
["Spawn Wave 2"] = {
260721,
},
["Potencialização de Jakamita"] = {
260722,
260865,
260868,
260877,
261432,
262045,
287171,
},
["Tradição dos Shal'dorei"] = {
260723,
},
["Tradição dos Ren'dorei"] = {
260724,
},
["Tradição dos Forjados a Luz"] = {
260725,
},
["Uuna Campfire Periodic"] = {
260726,
260727,
260730,
},
["Cosmetic Explosion - Ocular Extracts"] = {
260729,
},
["Cosmetic Explosion - Changing the Scenery"] = {
260731,
},
["Libertar Esquilo"] = {
260732,
},
["Cosmetic Effects - Elric Whalgrene"] = {
260736,
260739,
},
["Cosmetic Effects - Smoky"] = {
260737,
},
["Resíduo de Azerita"] = {
260738,
273413,
282921,
282980,
282981,
282982,
298499,
},
["Urtigas Serrilhadas"] = {
260741,
},
["Mortalha Mortal"] = {
260750,
265067,
281706,
},
["Guardião da Colmeia Enfurecido"] = {
260751,
},
["Attack1H>Parry [DNT]"] = {
260752,
450618,
1216534,
1284955,
},
["Cosmetic - CombatAbility1H01 (Target Parry)"] = {
260754,
},
["Cosmetic - CombatAbility1H01Off (With Target)"] = {
260755,
},
["Cosmetic - CombatAbility1HBig01 (With Target)"] = {
260756,
},
["Bolha do Arbusto - Saque"] = {
260757,
},
["Jinson Resgatado"] = {
260759,
260761,
},
["Metamorphosis - Stage 2"] = {
260766,
},
["Metamorphosis - Stage 3"] = {
260767,
},
["Transmutar: Arbusto em Bolhas"] = {
260770,
},
["Disparo Infalível"] = {
260771,
},
["Marca do Espírito"] = {
260775,
},
["Aranha Pendurada"] = {
260777,
260778,
320532,
328118,
372846,
413182,
413184,
},
["Kill Credit: Find Jinson"] = {
260781,
260784,
},
["Evocar Jinson"] = {
260788,
},
["Fogueira de Acampamento de Saída"] = {
260794,
},
["Quebrar Casulo"] = {
260795,
},
["Soul Eater Actionset"] = {
260796,
261121,
},
["Libertar Gorila Pacifista"] = {
260797,
262099,
},
["Miráster"] = {
260799,
1253751,
},
["Abelha-rainha Honorária"] = {
260800,
},
["Iron Deposit - Medium"] = {
260803,
},
["Íris Focalizadora"] = {
260805,
},
["Atualizar Fase"] = {
260807,
},
["Summon Blood Tick - Breath"] = {
260809,
},
["Summon Larva - Breath"] = {
260812,
},
["Não Mais Abelha-rainha Honorária"] = {
260818,
},
["Estocada do Defensor"] = {
260824,
},
["Painel de Controle"] = {
260832,
},
["Dissolução do Totem"] = {
260833,
},
["Ataque Vigilante"] = {
260834,
289642,
},
["Belas Botas!"] = {
260841,
},
["[DND] Adventure Calls Flagging"] = {
260842,
},
["Esguichando"] = {
260843,
},
["Canalização da Pedra Cantante"] = {
260844,
},
["Examinar Pedra Cantante"] = {
260845,
},
["Segurar Pedra Cantante"] = {
260846,
},
["Coletar Cogumortes"] = {
260849,
},
["Destruir Pedra Cantante"] = {
260850,
},
["Pegar a Íris"] = {
260852,
},
["Largar a Íris"] = {
260853,
260854,
},
["Libertar Tsunga"] = {
260858,
},
["Bat Scene Static (DNT)"] = {
260860,
264222,
},
["Descansando"] = {
260861,
340329,
1224911,
1273314,
1285174,
},
["A Batalha pela Ravina Rubrofogo - Suavizador de Transição"] = {
260864,
},
["Evocar Fazendeiro Perdido"] = {
260869,
261841,
},
["Manter Evocação: Fazendeiro Perdido"] = {
260870,
},
["Cancelar Evocação: Fazendeiro Perdido"] = {
260871,
},
["Evocar Minerador"] = {
260872,
280496,
},
["Lobo Espiritual"] = {
260878,
260881,
260882,
},
["Asa da Tempestade"] = {
260880,
260908,
260989,
},
["Supressão do Caos"] = {
260888,
470126,
},
["Podridão Rastejante"] = {
260889,
260891,
260894,
261496,
},
["Manipulação da Alma"] = {
260907,
260923,
},
["Slow Test"] = {
260909,
},
["Hex Grid"] = {
260911,
},
["Esfria Aí!"] = {
260918,
260950,
261103,
},
["Tempestade de Aço"] = {
260924,
273454,
273455,
382953,
},
["Vela de Volta"] = {
260927,
},
["Cosmético - Respingo do Trenó do Pinguim"] = {
260945,
},
["Final de Uuna"] = {
260947,
261160,
261161,
261188,
},
["Cosmético - Projétil"] = {
260948,
},
["Olhar Férreo"] = {
260953,
260954,
},
["Máscara do Lançador"] = {
260975,
},
["Lamparina de Cabeça"] = {
260980,
},
["Scuttling Charge - Engine room"] = {
260981,
},
["Bota Catingosa"] = {
260988,
},
["Convocação do Trovão"] = {
260990,
},
["Cavalgar Ravassauro"] = {
260992,
},
["Cosmético - Orbe Congelado"] = {
260996,
},
["Nechala"] = {
261005,
261006,
},
["Tacar Bota"] = {
261017,
},
["Ravasaur Racing - Jump Override"] = {
261019,
},
["Bebedor da Alma"] = {
294332,
294333,
295005,
},
["Zan'ya Ataca!"] = {
261024,
},
["Vela Brilhantemente Chamejante"] = {
261025,
261189,
},
["Redemoinho Copioso"] = {
261028,
},
["Summon Boot"] = {
261030,
},
["Cena"] = {
261031,
265351,
315716,
316231,
},
["Explosão de Fedor"] = {
261033,
},
["Aborrecida"] = {
261037,
},
["A Tempestade se Acerca"] = {
261040,
},
["Escavação Frenética"] = {
261043,
261054,
},
["Mirada Distante"] = {
261055,
},
["Evocar Leon"] = {
261058,
261155,
},
["Cima"] = {
261065,
1240840,
},
["Direito"] = {
261068,
},
["Fedor Terrível"] = {
261082,
},
["Colisão de Furacão"] = {
261088,
261092,
261107,
261167,
261186,
},
["A Torcanata"] = {
261089,
},
["Reach Top Deck - Stage 2"] = {
261094,
},
["Evocar Praga"] = {
261096,
261098,
},
["Credit - Chest Looted"] = {
261097,
261229,
},
["Teleport To Ambush Scenario (Alliance)"] = {
261105,
},
["Forca do Carrasco"] = {
261106,
261108,
261428,
},
["Lanças Sobressalentes"] = {
261116,
},
["Fantasma Fantástico"] = {
261117,
},
["Scuttling Charge - Main Gun"] = {
261119,
},
["Torcanata"] = {
261133,
279269,
},
["Verde"] = {
261139,
},
["Subir no Morcego"] = {
261145,
},
["Rede de Caça"] = {
261148,
261150,
287094,
},
["A Caçada Começou"] = {
261149,
},
["Muralha da Morte"] = {
261156,
261158,
274232,
290686,
1299379,
},
["Chama de Torcali"] = {
261157,
},
["Scuttling Charge - Command"] = {
261159,
},
["Ataque do Berserker"] = {
261163,
},
["Gnomobliteração"] = {
261164,
261740,
},
["Fim da Cavalgada no Morcego"] = {
261176,
},
["Jogar Terra"] = {
261193,
},
["Exército dos Mortos Congelados"] = {
261194,
261197,
},
["Grogue Nutritivo"] = {
261196,
},
["Summon Demon Creator"] = {
261202,
},
["Mover-se"] = {
261203,
272083,
272096,
431087,
431088,
436192,
457073,
457393,
457420,
},
["Evisceração Requintada"] = {
261219,
},
["G.O.P.E. - Malu"] = {
261224,
},
["G.O.P.E. - Babalu"] = {
261225,
},
["G.O.P.E. - Marilu"] = {
261226,
},
["Rastreador Fantasma"] = {
261228,
1290382,
},
["Rifle com Gancho"] = {
261230,
261244,
},
["Grapple Rifle Cosmetic"] = {
261240,
},
["Refração Estelar"] = {
261247,
261255,
},
["Refração Estelar Azul"] = {
261248,
},
["Refração Estelar Verde"] = {
261249,
},
["Refração Estelar Vermelha"] = {
261250,
},
["Refração Estelar Amarela"] = {
261251,
},
["Refrator Estelar Redondo"] = {
261252,
},
["Refrator Estelar Angular"] = {
261253,
},
["Refrator Estelar Serrilhado"] = {
261254,
},
["Detector de Azerita"] = {
261256,
},
["Armadura Anímica"] = {
261264,
271590,
},
["Escudo de Cascaferro"] = {
261265,
},
["Frasco de Mojo Já-já"] = {
261269,
261271,
},
["Ativador Genérico Reverso 9"] = {
261281,
289891,
},
["Sucesso"] = {
261290,
265181,
265182,
271696,
287862,
440730,
},
["Torcanata Checkpoint 01"] = {
261300,
},
["Torcanata Checkpoint 02"] = {
261303,
},
["Torcanata Checkpoint 03"] = {
261304,
},
["Torcanata Checkpoint 04"] = {
261305,
},
["Torcanata Checkpoint 05"] = {
261306,
},
["TORCANATA!"] = {
261315,
},
["Raio de Luz de Uuna"] = {
261316,
},
["Propulsor de Fusão"] = {
261331,
},
["Uuna Trigger"] = {
261332,
261333,
261334,
261335,
261336,
261338,
261339,
261340,
},
["Tabuleiro de Guerra"] = {
261341,
},
["Sair do Núcleo de Fusão"] = {
261345,
316691,
316694,
316705,
},
["Acumular Energia"] = {
261351,
261356,
261357,
261358,
},
["Carinho"] = {
261363,
277560,
293081,
312368,
321337,
327075,
333610,
333902,
337459,
339596,
340628,
358343,
358349,
358354,
358355,
358646,
382727,
384533,
384569,
384984,
386060,
389957,
390584,
391472,
391971,
392904,
394200,
397575,
405390,
406024,
410732,
},
["Ronronando"] = {
261364,
},
["Arranhão de Mana"] = {
261365,
},
["Pulso de Análise"] = {
261378,
},
["A Mente Coletiva"] = {
261400,
},
["Unido à Mente Coletiva"] = {
261396,
292555,
},
["Despawn Shroom"] = {
261404,
},
["Esconder Cogumelo"] = {
261405,
},
["Abraço"] = {
261407,
},
["Atualizar Fase da Garganta do Gorila"] = {
261419,
},
["Oferecendo Refeição"] = {
261420,
},
["Poção de Rejuvenescimento Espiritual"] = {
261423,
},
["Poção do Espírito Oculto"] = {
261424,
},
["Vodu do Amor"] = {
261425,
},
["Talanji na Ravina Rubrofogo"] = {
261426,
},
["Talanji em Rubrofogo"] = {
261427,
},
["Seta de Prata"] = {
261429,
1248605,
1248694,
1248695,
1283542,
1283576,
1283577,
1283578,
1289561,
1289579,
1289613,
1297726,
1327403,
1327458,
},
["Validação de Crorg"] = {
261430,
},
["Love Voodoo Cover Spell"] = {
261436,
},
["Patógeno Virulento"] = {
261439,
261441,
},
["Revestimento de Prata"] = {
261442,
},
["Golpe Prateado"] = {
261443,
},
["Cosmetic - SitGround and Drink Breakable (Tankard)"] = {
261444,
},
["Seta Lancinante"] = {
268281,
},
["Transferência de Vitalidade"] = {
261446,
267953,
},
["Vitalidade Pútrida"] = {
261447,
},
["Cosmetic Spark"] = {
261457,
261458,
},
["Cosmetic Resonance"] = {
261459,
261460,
261489,
},
["Cosmetic Transformation"] = {
261461,
},
["Create Area Trigger - Transformation Credit"] = {
261462,
261566,
},
["Receita: Esfera de Transmutação de Silas"] = {
261463,
},
["Primeira Saída de Vapor de Jakamita"] = {
261469,
},
["Desbruxadora"] = {
262094,
},
["Estilhaço de Prata"] = {
261482,
261483,
263231,
},
["Falconhurst Storytime Aura"] = {
261484,
},
["Evocar Talanji - Passeio Pelo Porto"] = {
261485,
},
["Talanji Está Perto"] = {
261486,
},
["General Trigger 6 to Self"] = {
261490,
},
["Q: 50138 Ping Talanji - 3"] = {
261500,
},
["Q: 50138 Ping Talanji - 2"] = {
261503,
},
["Q: 50138 Ping Talanji - 1"] = {
261505,
},
["Balaço"] = {
261507,
261787,
},
["Blood Troll Rope Beam"] = {
261513,
},
["Torre Arrebenta!"] = {
261516,
},
["Soltar Jaula"] = {
261520,
},
["Raspando Gentilmente"] = {
261533,
261534,
},
["Throw Barrel (Zandalari)"] = {
261535,
},
["Acionar Barril de Hidromel"] = {
261537,
},
["Carry Barrel (Zandalari)"] = {
261538,
},
["Exposição de Talanji"] = {
261541,
261549,
265711,
},
["Hálito de Menta"] = {
261542,
},
["Criar Ampola Vazia"] = {
261543,
},
["Destruir Ampola Vazia"] = {
261544,
},
["Coletar Visgo"] = {
261545,
},
["Silêncio Mental"] = {
261547,
},
["Uivo Aterrador"] = {
261560,
261718,
},
["Coletando Espuma"] = {
261554,
261555,
},
["Gravitobomba 3000"] = {
261623,
},
["Cosmetic - SitHigh and Talk Breakable"] = {
261557,
},
["Evocar Onda Grandiosa"] = {
261559,
},
["Ping Villager"] = {
261569,
},
["Clear Tracking Quests"] = {
261573,
261643,
271851,
273248,
273885,
273886,
273888,
273938,
273939,
273940,
326081,
},
["Essência Coalescida"] = {
261575,
278225,
},
["Carregando Balde d'Água"] = {
261577,
417326,
},
["Brinquedo no Golem"] = {
261590,
},
["Cosmetic Despawn"] = {
261596,
},
["Simple 200 Threat"] = {
261599,
},
["Fogo da Casinha"] = {
261603,
},
["Consumindo Espíritos"] = {
261630,
},
["Fuga da Jaula"] = {
261606,
},
["Training Dummy - Ogre Male Mask"] = {
261607,
},
["Cápsula Explosiva"] = {
261609,
},
["Você Está Indo Bem!"] = {
261613,
357646,
},
["Corre-correio"] = {
261616,
390599,
1230335,
1285160,
},
["Verificação Seloz"] = {
261617,
},
["Cosmetic - Reading Pandaren Book (Zandalari)"] = {
261619,
},
["Hologram-ify (Purple, 90% Alpha, No Fade In)"] = {
261627,
},
["Tiro Perscrutador"] = {
261649,
},
["Poção Escudopétreo"] = {
261635,
},
["Alimentar Pterrordax"] = {
261639,
261647,
},
["Tabuleiro de Guerra — Aliança"] = {
261654,
},
["Tabuleiro de Guerra — Horda"] = {
261655,
},
["Poção Mágica do Amor"] = {
261656,
},
["Resina Viscosa"] = {
261658,
261660,
261662,
},
["Ritual Sethrak"] = {
261661,
},
["Criar Azerita Roubada"] = {
261663,
},
["Madeira"] = {
269789,
282590,
},
["Supressão do Caos 2"] = {
261666,
},
["Queimacéu Destruído"] = {
261668,
},
["Ondulação Sombria"] = {
261672,
},
["Estouro de Artilharia"] = {
261676,
261690,
},
["Quebraterra"] = {
261677,
263114,
270411,
270414,
319292,
443499,
456254,
468626,
},
["Voragem Estígia"] = {
261680,
261681,
},
["Airship Cannon Blast Cosmetic Effect"] = {
261696,
},
["Validated Completion Event"] = {
261698,
},
["Fruta Espinhenta"] = {
261699,
},
["Cosmetic Stun"] = {
261700,
},
["Vórtice Sufocante"] = {
261771,
},
["Mail Sorting Credit Small"] = {
261702,
},
["Mail Sorting Credit Large"] = {
261703,
},
["Carroça de Carne"] = {
261705,
},
["Arremesso de Lança Zandalari"] = {
261709,
},
["Cabeçada Bruta"] = {
261711,
264587,
264596,
},
["Cilindro de Praga"] = {
261723,
261724,
},
["Campo de Crescimento de Abelhas"] = {
261727,
261733,
261800,
},
["Preparando Sinal de Fumaça"] = {
261729,
261736,
},
["Corte de Pá"] = {
261730,
},
["Vibrasserra"] = {
261731,
},
["Areia Cegante"] = {
261732,
263914,
269970,
271457,
271777,
273704,
275192,
300474,
389364,
},
["Areia Lanhante"] = {
261735,
274207,
278711,
1299241,
1310302,
},
["Exit Fusion Core"] = {
261738,
261775,
},
["Maré Cambiante"] = {
261742,
},
["Conduíte da Tormenta"] = {
261746,
261747,
},
["Cala Strategize Kill Credit"] = {
261749,
},
["Jangalar Strategize Kill Credit"] = {
261750,
},
["Poor Defenseless Person"] = {
261754,
261757,
},
["Sitting + Fishing"] = {
261761,
266042,
281526,
},
["Rastrear Tabuleiros de Guerra"] = {
261764,
},
["Força Interior"] = {
261767,
261769,
272347,
},
["Véu dos Loa"] = {
261768,
},
["Outrage"] = {
261778,
},
["Kill Credit - Essence of Storms - POI Boss"] = {
261781,
},
["Disfarce do Espreitador de Serpentes"] = {
261782,
},
["[PH] Temporary Boss Emote"] = {
261784,
407193,
1237119,
1237183,
},
["Motivar Prospector"] = {
261785,
},
["Evocar Elemental Inferior do Ar"] = {
261799,
},
["Cosmetic - Water Splash on Landing Interrupt (Large)"] = {
261802,
},
["Hir'eek - Switch to Seat 3"] = {
261803,
},
["Arremesso de Hir'eek"] = {
261805,
},
["Evacuar!"] = {
261807,
261808,
283805,
283970,
308046,
},
["Pacto do Falcoeiro"] = {
261809,
},
["Ataque Extrator"] = {
261811,
433002,
},
["Chamar Leonardo"] = {
261812,
},
["Evocar Elemental Elevado do Ar"] = {
261813,
},
["Evocar Elemental Maior do Ar"] = {
261814,
},
["Evocar Elemental Inferior da Areia"] = {
261815,
},
["Evocar Elemental Elevado da Areia"] = {
261816,
},
["Evocar Elemental Maior da Areia"] = {
261817,
},
["Eye of Aman'thul Credit"] = {
261818,
},
["Ativação de Estou Usando um Amuleto"] = {
261819,
},
["Aura de Estou Usando um Amuleto"] = {
261820,
},
["Corte de Sabre"] = {
261827,
277399,
},
["Guarda Forte"] = {
261828,
},
["Estado de Orbe Verde"] = {
261831,
},
["Graça do Falcão"] = {
261834,
},
["Dar Apito"] = {
261837,
},
["Winston Ferido"] = {
261839,
},
["Ataque Carregado"] = {
359203,
385263,
},
["Maintain Summon: Lost Farmer"] = {
261842,
},
["Cancel Summon: Lost Farmer"] = {
261843,
},
["Reconhecimento Concluído"] = {
261844,
},
["Queen Bee Dead"] = {
261847,
},
["Barricadas Destruídas"] = {
261849,
},
["Mail Sorting Credit Mythic"] = {
261855,
},
["Chamado dos Ventos"] = {
261858,
},
["Canção da Sina"] = {
261859,
},
["Golpe Entalhador"] = {
261861,
},
["AI Cast - Summon Hungry Pterrordax Vehicle - Outside City"] = {
261862,
},
["AI Cast - Summon Hungry Pterrordax Vehicle - Inside City"] = {
261863,
},
["Impulso Enraivecido"] = {
261867,
},
["Fazer Doação Pequena"] = {
261869,
},
["Fazer Doação Média"] = {
261870,
},
["Fazer Doação Grande"] = {
261871,
},
["Arremessar Armadilha"] = {
261874,
261878,
276006,
287210,
317650,
317652,
319445,
319979,
320010,
320020,
354272,
354284,
},
["AI Cast - Small Donation"] = {
261875,
},
["AI Cast - Medium Donation"] = {
261876,
},
["AI Cast - Large Donation"] = {
261877,
},
["Armadilha de Mandíbula de Aço"] = {
261882,
},
["Cage Open Credit"] = {
261885,
},
["Esmagando Gentilmente"] = {
261890,
},
["Esmagando gentilmente"] = {
261891,
},
["Abrasão"] = {
261894,
},
["Aprisionado em Mel"] = {
261895,
},
["Fingindo Ferimento"] = {
261896,
},
["Estilhaçar Mel"] = {
261898,
},
["Fórmula de Agressão Voduzada"] = {
261899,
},
["Key Obtained Credit"] = {
261903,
},
["Reforçar Carapaça"] = {
261904,
},
["Cosmetic - Crawg Sleep"] = {
261905,
},
["Garras Bestiais"] = {
261907,
261924,
},
["Criar Ampola de Visgo de Mel"] = {
261908,
},
["Azeroth Scaling Aura"] = {
261912,
},
["Reflexos Penetrantes"] = {
261917,
},
["Cosmetic - Stage Fire"] = {
261918,
},
["Cosmetic - Stage Spotlight"] = {
261923,
},
["Evocar Huiteco"] = {
261930,
261937,
},
["Apagar Huiteco"] = {
261931,
},
["Cancel Huiteco Aura"] = {
261933,
},
["Ponto de Investida com Salto"] = {
261940,
272747,
},
["Carne Podre"] = {
261942,
261945,
316281,
384953,
384961,
},
["Cosmetic - SitGround - Lower Body Anim Kit - Breakable"] = {
261943,
},
["Credit - Ballaster Rescued"] = {
261946,
},
["Punho do Tigre Branco"] = {
261947,
261977,
261978,
},
["Investida Silitídea"] = {
261949,
261950,
261958,
},
["Coletar Cuspitis"] = {
261952,
},
["Achievement Tracker"] = {
261954,
261955,
261956,
},
["Redemoinho Brutal"] = {
261962,
},
["Cosmetic - In Love Heart State (No Sound)"] = {
261964,
},
["Cosmetic - ArtBowLoop - Full Body No Head Anim Kit - Breakable"] = {
261965,
},
["Cosmetic - SitMed and Laugh Breakable"] = {
261969,
},
["Cosmetic - Sit and Laugh Breakable Effect"] = {
261970,
},
["Dar Equipamento"] = {
261972,
},
["Patadas Selvagens"] = {
261973,
},
["Cuspitis"] = {
1224434,
},
["Ferocidade da Alcateia"] = {
261983,
},
["Ferreiro Trabalhando"] = {
261985,
},
["Ping Elsie"] = {
261987,
},
["The Beauty of Marketing Fail Conversation"] = {
261990,
},
["Advertência de Jogador"] = {
261992,
},
["Silithus Airships Quest Invisibility 27"] = {
261999,
},
["Astúcia da Alcateia"] = {
262001,
},
["Cancel Soothe"] = {
262005,
},
["Cheio de Arpões"] = {
262008,
},
["Evocar Cidadão Hostil"] = {
262010,
},
["Boots Obtained Credit"] = {
262012,
},
["Gauntlet Obtained Credit"] = {
262013,
},
["Crédito de Obtenção da Espada"] = {
262015,
},
["Arma de Gordura"] = {
262019,
267980,
280455,
},
["Curiass Obtained Credit"] = {
262020,
},
["Empunhar Desbruxadora"] = {
262021,
},
["Out of Bounds - 02 - Summon Visual: You Were Warned"] = {
262033,
},
["Abstinência de Jakamita"] = {
262036,
},
["Despawn Taelia Clone"] = {
262039,
},
["8.0 Carry Hay"] = {
262042,
},
["Reajuste Tectônico"] = {
262047,
},
["Chutar Bagre"] = {
262049,
},
["Event Delay"] = {
262050,
262051,
262052,
262053,
},
["Canhão Portátil"] = {
262058,
},
["Freshwater Hermit Tracking Aura"] = {
262059,
},
["Pegou um Peixe"] = {
262060,
},
["Filhos da Noite"] = {
262061,
},
["Elfos Caóticos"] = {
262062,
},
["Taurens Altamonteses"] = {
262063,
},
["Draeneis Forjados a Luz"] = {
262064,
},
["Locomoção Via Trajetória Balística"] = {
262069,
262070,
},
["Hemorragia Nasal"] = {
262076,
},
["Colocando Cabeça"] = {
262077,
},
["Vínculo Totêmico"] = {
262081,
},
["Território Desconhecido"] = {
262086,
262087,
262088,
262141,
284674,
292374,
292375,
},
["Sair da Plataforma Amp de FOR-Ç"] = {
262091,
},
["Inalar Vapor"] = {
262092,
},
["Carne do Açougueiro"] = {
262093,
262095,
},
["Essência das Tempestades"] = {
262103,
287111,
},
["Pegar Coração"] = {
262104,
},
["Enviar Ping a Aliados"] = {
262106,
},
["Banimento do Reino da Morte"] = {
262109,
262148,
},
["Maestria: Feridas Profundas"] = {
262111,
},
["Chamando a Tempestade"] = {
262113,
262116,
},
["Missão Mel-lior Procurar Direito Cumprida"] = {
262118,
},
["Amarrados"] = {
262121,
},
["Remove Evocações e Atualiza a Fase"] = {
262123,
},
["Cosmetic - Love Brutosaur"] = {
262124,
},
["Pua de Murloc"] = {
262126,
},
["Estouro de Brasas"] = {
262127,
},
["Rosnado de Crorg"] = {
262129,
},
["Crawg Reposition 1"] = {
262130,
},
["Guizo da Morte"] = {
262131,
1299053,
1299080,
},
["Amaka Devorada"] = {
262132,
},
["Crorg Salta o Chefe"] = {
262133,
262134,
262135,
262137,
},
["Libertar Crorgs"] = {
262136,
},
["Evocar Rokhan"] = {
262138,
262139,
262140,
285776,
285777,
},
["Garras Vorazes"] = {
262142,
262143,
296525,
296593,
1306333,
1306335,
1306338,
1306341,
1306342,
},
["Couraçado"] = {
262150,
315961,
315962,
},
["Exit Conversation"] = {
262160,
},
["Ver Outros"] = {
262163,
},
["Evocar Enxameador Sanguíneo"] = {
262167,
},
["No Mana Regen"] = {
262173,
},
["Servidor Quebra"] = {
262175,
},
["Cartola"] = {
262182,
262273,
455574,
1305997,
},
["Jani Cache 01 - Wrap Up 01"] = {
262193,
262961,
266145,
},
["Tenacidade da Alcateia"] = {
262197,
},
["Hammers - Forgemaster Zak'aal"] = {
262201,
},
["Communing with Jani Clean-up"] = {
262203,
262410,
262564,
262919,
262921,
262934,
262935,
262955,
262956,
262973,
262974,
262979,
262981,
262999,
266125,
266126,
266166,
266168,
266194,
266196,
266284,
268284,
},
["Amoroso Muito Grande"] = {
262204,
},
["Ameaça Simples de 200"] = {
262207,
},
["Interact Toggle"] = {
262209,
},
["Ira de Rezan"] = {
262210,
},
["Evocações de Sangue"] = {
262212,
262214,
262215,
},
["Tentáculos Esmagadores"] = {
262216,
},
["Remover"] = {
262217,
262218,
276923,
464275,
1237887,
},
["Comando de Sangue"] = {
262219,
},
["Troca de Fase de Talanji"] = {
262223,
262224,
},
["Maldição Roubamentes"] = {
262229,
},
["Sob Ataque"] = {
262230,
268428,
274901,
282669,
288752,
444931,
},
["Cegado pela Luz"] = {
341701,
345263,
1230926,
},
["Terror Avassalador"] = {
262255,
262256,
},
["Carne Cozida"] = {
262257,
},
["Elemental de Mel"] = {
262261,
},
["Sangue Volátil"] = {
1225044,
1225046,
1226528,
},
["Cosmetic - Cowering with Seagull on Head"] = {
262264,
262267,
},
["Alleria Cria Fissura"] = {
262272,
},
["Surra Terrível"] = {
262274,
262277,
},
["O que Penso de Você"] = {
262275,
},
["Vitalidade das Marés"] = {
262276,
},
["Bagateado."] = {
264840,
},
["Morteiro de Stromgarde"] = {
275761,
},
["Pisada de Onda de Choque"] = {
262288,
},
["Controlador de Energia da Quimera"] = {
262293,
},
["Credit: First Statue"] = {
262294,
},
["Credit: Second Statue"] = {
262295,
},
["Credit: Third Statue"] = {
262296,
},
["Crorg de Carga"] = {
262297,
},
["Cosmetic - Alpha State 75% (Allow While Dead)"] = {
262298,
},
["Credit: First Statue Totem"] = {
262299,
},
["Credit: Second Statue Totem"] = {
262300,
},
["Credit: Third Statue Totem"] = {
262301,
},
["Cosmetic - Explode, then Burn (Small)"] = {
262302,
},
["Credit - Flask of Viscous Mojo"] = {
262306,
},
["Teleporte para Posto do Peregrino"] = {
293678,
},
["Miasma Fétido"] = {
274409,
},
["Paroxismo Pútrido"] = {
274417,
},
["Empurrar Pena de Rapinante-do-céu"] = {
262320,
},
["Empurrar Pelego de Cervo"] = {
262321,
},
["Ritual  Fetish Credit One"] = {
262322,
},
["Ritual  Fetish Credit Two"] = {
262323,
},
["Ritual  Fetish Credit Three"] = {
262325,
},
["Talanji Credit"] = {
262328,
},
["A Tempestade se Vai"] = {
262329,
},
["Elmo de Baine"] = {
262331,
},
["Invadir"] = {
262334,
},
["Cancelar Câmera S.E.L.F.I.E."] = {
262340,
355384,
385092,
1226562,
1231661,
},
["Última Pergunta - Martelando a informação"] = {
262344,
},
["Pulso de Estática"] = {
434604,
434611,
434612,
},
["Totem Corruptor"] = {
262351,
},
["Marcador de Gatilho da Área de Apagão do Salto de Paraquedas"] = {
262358,
},
["Sem Dano de Queda"] = {
262359,
284310,
351342,
397777,
},
["Essência Atraente"] = {
262364,
},
["Arrebentando"] = {
262367,
},
["Procurar Vagens Maduras"] = {
262368,
},
["Consumir Corrupção"] = {
262370,
},
["Mine Detection - Fixating"] = {
262372,
275097,
},
["Evocar Fragmentos de Pilar"] = {
262373,
},
["Projétil de Fragmento de Pilar"] = {
262374,
},
["Pilotar Demolidor"] = {
265117,
},
["Buscar e Destruir"] = {
262377,
262391,
279825,
311530,
311531,
311534,
311535,
463733,
463734,
463738,
471434,
471437,
1215356,
1217689,
1219526,
1219538,
},
["Frenesi Fétido"] = {
262378,
},
["Mine Detection - Emerge"] = {
262380,
},
["Remover Fragmentos"] = {
262381,
},
["Colocar Mina Rastejante"] = {
262382,
262383,
262384,
},
["Banquete Grotesco"] = {
262390,
262393,
262411,
},
["Shadow Channelling V2"] = {
262394,
275020,
},
["Give Ashton Potion Credit"] = {
262403,
},
["Trombada Bruta - Pequeno Acréscimo"] = {
262415,
},
["Carregar Madeira Serrada"] = {
262422,
},
["Cosmetic - Spellcast (With Target)"] = {
262427,
},
["Cosmetic - MountSpecial (With Target)"] = {
262428,
},
["Feixe de Hidromel"] = {
262429,
267465,
},
["Salto a Jato"] = {
262436,
},
["Língua Shalassiana"] = {
262439,
},
["Subir a Bordo do Serviço de Barcos Zandalari"] = {
262441,
},
["Escritório do Chefe do Correio"] = {
262442,
},
["Evocar Barco"] = {
262443,
270682,
271790,
287708,
},
["Trombada Bruta"] = {
262444,
},
["Carregando Bombas Fedidas"] = {
262445,
},
["Caldeirão de Vodu"] = {
262446,
},
["Voodoo Cauldron Kill Credit"] = {
262447,
},
["Retículo"] = {
262448,
},
["Desaparecimento de Rastakhan"] = {
262450,
262598,
},
["Rastakhan Area Trigger"] = {
262451,
262599,
},
["Língua Talassiana - Aliança"] = {
262454,
},
["Thumper Thump - Despawn Bunny"] = {
262455,
},
["Morto"] = {
262458,
265629,
405307,
408284,
415697,
440307,
456679,
},
["Big Hunter Mon Wrap Up"] = {
262459,
262460,
},
["Aura de Vis de Rastakhan"] = {
262461,
},
["Cancelar Aura de Vis de Rastakhan"] = {
262462,
},
["Mata-insetos"] = {
262465,
},
["Casamata Portátil de Cavalente"] = {
262578,
262585,
},
["Evocar Verme Pequeno"] = {
262468,
},
["Aparecimento de Verme"] = {
262474,
262475,
},
["Chamando... Pérola Medonha"] = {
262476,
278239,
},
["Chamando... Mugambala"] = {
262477,
278394,
},
["Bunny Dust Cosmetic"] = {
262478,
},
["Validar Pérola Medonha"] = {
262479,
},
["Validar Rastari"] = {
262480,
},
["Sair do Rastari"] = {
262481,
},
["Sair do Pérola Medonha"] = {
262482,
},
["Soem o Alarme"] = {
262483,
},
["Olhar de Jarkadiax"] = {
262492,
},
["Cosmetic - Stink Bomb 30 sec (RMV)"] = {
262495,
},
["Armadura Sagrada de Sur'jan"] = {
262496,
},
["Rugido Dissonante"] = {
262503,
335250,
382954,
},
["Azerite Captured - Alliance Cosmetic FX"] = {
262508,
},
["Acerta-peito de Azerita"] = {
262510,
262513,
262515,
262516,
281534,
},
["Azerite Captured - Horde Cosmetic FX"] = {
262512,
},
["Vigia Experiente"] = {
262518,
},
["Enviar Ping a Habitante do Barraco"] = {
262520,
},
["Ejetor Automático de Explosivos"] = {
262523,
},
["Evocar Habitante do Barraco"] = {
262527,
},
["[NOT USED] AI Cast - Summon Gonk Vehicle - In Lair of Gonk"] = {
262528,
},
["[NOT USED] Accompany Gonk"] = {
262529,
262842,
},
["Lançar Falcão"] = {
262530,
262553,
263339,
263340,
263355,
},
["Segurar Falcão"] = {
262531,
262532,
262626,
263337,
263342,
},
["Evocar Falcão"] = {
262550,
313620,
},
["Evocar Rastakhan"] = {
262555,
274243,
279795,
279796,
279808,
},
["Expurgar Corrupção"] = {
269373,
},
["Postura de Provocação"] = {
262560,
},
["Gral Vai Embora"] = {
262562,
},
["Bolha Pairando"] = {
262566,
},
["Chapéu de Mercador Troll"] = {
262567,
262583,
},
["Baú Mortífero: Evocar Anzol"] = {
262570,
262651,
262704,
},
["Evocar Bailey"] = {
262572,
},
["Cancelar Corda"] = {
262576,
453125,
},
["Arremessar Coelho"] = {
262579,
262584,
262586,
},
["Iniciar Duelo!"] = {
262581,
262754,
},
["Sair da Casamata Portátil de Cavalente"] = {
262587,
},
["Morder Brutossauro da Caravana"] = {
262592,
},
["Lebre Pendurada"] = {
262595,
},
["Ping Units 03"] = {
262596,
},
["Armadura Fendida"] = {
262600,
},
["Defendendo o Mastro Superior"] = {
262602,
},
["Cancelar Aura de Duelo"] = {
262603,
},
["Rede com Pandulho"] = {
262610,
276096,
358642,
},
["Bomba de Óleo"] = {
262611,
},
["Manter Evocação de Mankrik"] = {
262620,
},
["Cancelar Evocação de Mankrik"] = {
262623,
},
["Espíritos Elementais"] = {
262624,
262629,
262717,
},
["Epílogo de Silithus – Aliança"] = {
262638,
},
["Epílogo de Silithus – Horda"] = {
262640,
},
["Largar Passageiro"] = {
262643,
},
["Configuração Inicial de Duelo"] = {
262645,
},
["Roubar Chapéu de Mercador"] = {
262646,
},
["Bubble Visual"] = {
262650,
},
["Baú Mortífero: Remover Anzol"] = {
262654,
},
["The Great Hat Robbery Wrap Up"] = {
262659,
262660,
},
["Evocar Rique"] = {
262662,
262864,
},
["Empurrado"] = {
262664,
262726,
},
["Burning Adrenaline"] = {
262666,
},
["Urro"] = {
262668,
274299,
316853,
466716,
},
["Castigo Pirata"] = {
262673,
262674,
262678,
278540,
},
["Golpe Imprudente"] = {
262684,
},
["Grand Finale"] = {
262695,
262853,
},
["IGC - Suppress Transform Test"] = {
262698,
},
["Forçar Reação de Therazane"] = {
262703,
},
["Rique está Próximo"] = {
262705,
},
["Barril está Próximo"] = {
262706,
},
["Distração da Dina"] = {
262707,
},
["Baú Mortífero: Evocar Linha"] = {
262709,
262710,
},
["[NOT USED] Summon Gonk"] = {
262711,
},
["Go Fishin' Credit"] = {
262712,
},
["Ormhun Captured - Cosmetic Aura"] = {
262715,
},
["Evocar Filho de Gonk 1"] = {
262716,
},
["Evocar Filho de Gonk 2"] = {
262718,
},
["Ofensiva Tenebrosa"] = {
277468,
},
["Enviar Ping a Duelista"] = {
262720,
},
["Anvil Captured - Cosmetic Aura"] = {
262721,
},
["Baú Mortífero: Remover Linha"] = {
262724,
},
["Lembrando"] = {
262729,
262730,
283185,
283803,
},
["Detectar Javatusco"] = {
262731,
},
["Kill Credit: Vajera the Huntress"] = {
262734,
},
["Cosmetic - Entangling Roots Visual"] = {
262737,
334361,
},
["Cosmetic - Sleep - Lower Body Anim Kit - Breakable"] = {
262738,
},
["Consertar Demolidor"] = {
262740,
262747,
},
["[NOT USED] Summon Blessed Hatchling 1"] = {
262741,
},
["[NOT USED] Summon Blessed Hatchling 2"] = {
262742,
},
["[NOT USED] Summon Blessed Hatchling 3"] = {
262743,
},
["Kill Credit: Place Egg"] = {
262745,
262795,
},
["[NOT USED] Raptors Defend Zajera"] = {
262746,
},
["Chave Grande"] = {
262753,
262781,
285196,
285197,
},
["Generic - Heart over Head Cast"] = {
262755,
},
["Sem Experiência"] = {
262759,
292242,
},
["Capacete de Minerador"] = {
262763,
},
["Pterrordax Estridente"] = {
262764,
},
["Cancel Aura - Pterrordax Hatchling"] = {
262765,
262821,
},
["Alertar os Habitantes"] = {
262768,
},
["Enviar Ping a Filhote"] = {
262770,
},
["Desequilibrado!"] = {
262777,
},
["Enviar Último Ping ao Assento"] = {
262778,
},
["Equipar-se com Rifle"] = {
262784,
1220876,
},
["[NOT USED] Ping Gonk - Time To Rampage"] = {
262786,
},
["Mountain of Fish Created Credit"] = {
262787,
},
["Cabeça de Bolha"] = {
262790,
},
["Polimorfando"] = {
262793,
},
["Ormhun Escolhido"] = {
262796,
},
["Gonk Buff + Vehicle Area Trigger"] = {
262797,
},
["Bigorna Escolhida"] = {
262798,
},
["Filhote de Pterrordax"] = {
262800,
265945,
},
["Abandon Spell"] = {
262803,
},
["Repulsão de Gonk"] = {
262805,
},
["Acólita Mali"] = {
262806,
262807,
},
["Sozinho: Voltar ao Ninho"] = {
262808,
},
["Evocar Hareth"] = {
262812,
},
["Kill Credit: Invading Headhunter"] = {
262813,
},
["Evocar Benício"] = {
262814,
},
["Evocar Saraleine"] = {
262815,
},
["Alimentar Dino"] = {
262816,
266016,
266089,
},
["Evocar Alevino"] = {
262817,
},
["Detecção Genérica de Invisibilidade de Missão 1"] = {
262822,
},
["Chuva de Peixes"] = {
262827,
262828,
},
["Enviar Ping a Duelista para Finale"] = {
262829,
},
["Mankrik Testemunha Pooka"] = {
262831,
},
["Abandonar o Grande Roubo de Chapéu"] = {
262832,
},
["Resgatar Pa'kul"] = {
262834,
},
["Acionar Viagem de Mankrik"] = {
262836,
},
["[NOT USED] Ping Gonk - Boss is Dead"] = {
262843,
},
["General Trigger to Rain of Fish"] = {
262844,
},
["Já Tem Artefato"] = {
262852,
},
["Ordenar Movimento de Redemoinho"] = {
262857,
262873,
262874,
267072,
},
["Alliance Wins Point FX"] = {
311051,
},
["Horde Wins Point FX"] = {
311040,
},
["Segurar Comes & Bebes"] = {
262862,
},
["Update Phases On Expire"] = {
262867,
},
["Gerar Colosso"] = {
262868,
262870,
},
["Kill Credit Delay"] = {
262877,
262882,
387268,
},
["Arremessar Linha"] = {
262883,
275733,
275735,
},
["Pelego Demoníaco"] = {
262885,
},
["Fechar Acordo"] = {
262887,
262909,
275235,
},
["Anvil Chosen - Quest Complete"] = {
262891,
},
["Anvil Chosen - Clear Quest"] = {
262893,
},
["Baú Mortífero: Evocar Chumbada"] = {
262895,
262914,
},
["Pronto para Saltar"] = {
262896,
},
["Hunf"] = {
262897,
262913,
},
["Baú Mortífero: Remover Chumbada"] = {
262899,
278774,
281336,
},
["Hunf Hunf"] = {
262900,
262901,
},
["Ping Bee Farm Guardian on Death"] = {
262915,
},
["Jani Cache 04 - Wrap Up 01"] = {
262922,
},
["Ping Ancel on Farm Discovery"] = {
262927,
},
["Carregar Pedras"] = {
262928,
263662,
267664,
1229416,
},
["Jani Cache 05 - Wrap Up 01"] = {
262936,
},
["Ataque Tóxico"] = {
262938,
262939,
},
["Toque"] = {
262948,
},
["Phase Shift - Shrine of Shadra - Clean Up"] = {
262949,
},
["Estágio de Yazma"] = {
262950,
},
["Cosmetic - Explosive Timer"] = {
262967,
},
["Cosmetic - Dynamite Fuse"] = {
262969,
},
["Jani Cache 02 - Wrap Up 01"] = {
262975,
266170,
},
["Submeter"] = {
262976,
262977,
418711,
1250040,
1270556,
},
["Barreira de Sangue"] = {
262980,
269281,
322766,
323482,
},
["Jani Cache 03 - Wrap Up 01"] = {
262982,
266199,
},
["Conjurar Raio"] = {
309727,
},
["Cosmetic - Grilling"] = {
262988,
},
["Dinamite Imbuída em Azerita"] = {
263796,
},
["Tocha Ardente"] = {
262991,
262992,
},
["Redemoinho de Páginas"] = {
262994,
},
["Animated Spellbook - Totem - Aura"] = {
262996,
},
["Ping Ancel on Gluttonous Slime"] = {
263001,
},
["Ferraria – Classic"] = {
263004,
},
["Ferraria – Terralém"] = {
263005,
},
["Ferraria – Nortúndria"] = {
263006,
},
["Ferraria – Cataclysm"] = {
263007,
},
["Ferraria – Pandária"] = {
263008,
},
["Ferraria – Draenor"] = {
263009,
},
["Ferraria – Legion"] = {
263010,
},
["Listen to Ashton Credit"] = {
263011,
},
["Tell Baby Torga to Despawn (DNT)"] = {
263012,
},
["Holding Baby Torga (DNT)"] = {
263013,
289936,
},
["Carregando Moeda"] = {
263014,
},
["Training Dummy - Darkspear Troll Mask 01"] = {
263015,
},
["Training Dummy - Darkspear Troll Mask 02"] = {
263016,
},
["Training Dummy - Darkspear Troll Mask 03"] = {
263017,
},
["Sagacidade da Prisão"] = {
263022,
},
["Animated Spellbook - Whirlwind - Area Trigger"] = {
263023,
},
["Remover Carregando Moeda"] = {
263024,
},
["Taking the Loa Road Wrap Up"] = {
263025,
263026,
},
["Sarah Buff Test"] = {
263028,
},
["Conversa: Primeiro Monte de Terra Removido"] = {
263034,
},
["Cosmetic - MountSpecial (With AOE Target)"] = {
263035,
},
["Colmeia de Florassilva se Quebra"] = {
263036,
},
["Alimentar Açoitadeira Sangrenta"] = {
263042,
},
["Remover Bombas Fedidas"] = {
263050,
},
["Void Summon (DNT)"] = {
263051,
},
["Void Dissolve Out W/ Special Script to make invis (DNT)"] = {
263054,
},
["Cosmetic - Plant in Mouth"] = {
263057,
},
["Cosmetic Teleport"] = {
263071,
263072,
},
["Void Pull (DNT)"] = {
263075,
},
["Escravo Mental"] = {
263077,
},
["Cosmetic Spirit Channel"] = {
263078,
263079,
263081,
263121,
},
["Cosmetic Boss Channel"] = {
263082,
},
["Canalizar Raio Ígneo"] = {
263084,
},
["Experimento Alquímico"] = {
263086,
264309,
},
["Carregando Bota"] = {
263090,
},
["Sem Botas"] = {
263097,
},
["Create Scene"] = {
263099,
263101,
345167,
345177,
},
["Roubar Botas do Rosarães"] = {
263104,
},
["Grimório do Outro Lado"] = {
263111,
},
["Carregar Pergaminhos"] = {
263118,
310753,
328845,
},
["Cosmetic - Unarmed Drumming - Breakable"] = {
263119,
},
["Lança de Caçador"] = {
263120,
},
["Arremesso de Lança Zangareia"] = {
263122,
},
["Chamar Tentáculo"] = {
263123,
263124,
},
["Escuridão Ascendente"] = {
268916,
297822,
297875,
},
["[NOT USED] Summon Rhan'ka"] = {
263130,
},
["Hezrel's mount ride (DNT)"] = {
263133,
267567,
},
["Maestria: Vínculo Espiritual"] = {
263135,
459722,
459726,
},
["Giant Banana (Right Hand)"] = {
263136,
},
["Zulsan's Skull (Head)"] = {
263137,
},
["Vinculação Espiritual"] = {
263141,
},
["Hezrel Slam Onto Ground (DNT)"] = {
263147,
},
["Libertar Espírito Agrilhoado"] = {
263158,
},
["Abandonar Maluco Caçador"] = {
263175,
},
["Enter Briarback Kraul Credit"] = {
263192,
},
["Ímpeto de Mineração"] = {
263199,
263211,
},
["Lança de Pedra"] = {
1215943,
},
["Despertar Espiritual"] = {
263204,
392051,
392066,
1270375,
},
["Entrada Recusada"] = {
263205,
},
["[NOT USED] Ping Rhan'ka Guardian"] = {
263210,
263273,
},
["Ride Goblin Pummeler (DNT)"] = {
263213,
},
["Ordenar Explosão"] = {
263214,
264648,
},
["Prisão da Moeda Amaldiçoada"] = {
263219,
},
["Marca do Deus do Sangue"] = {
263224,
},
["Colmeia de Ferrareia se Quebra"] = {
263232,
},
["Forçar Lembrança"] = {
263251,
},
["Início do Cenário A Extração de Ventobravo"] = {
263252,
342623,
},
["Agachar-se"] = {
263272,
1235022,
},
["Drust King's Shadow kill credit"] = {
263279,
},
["Cosmetic - Cower Breakable"] = {
263280,
},
["Pegando emprestado"] = {
263282,
},
["Estouro da Fênix"] = {
263285,
},
["Segurar Fronde de Palmeira"] = {
263286,
},
["Evocar Fera de Vime"] = {
263293,
263294,
263299,
},
["Order Blast (DNT)"] = {
263301,
263306,
264650,
284391,
288100,
289154,
289158,
338000,
},
["Sair do A.M.O.D."] = {
263302,
},
["Sair do Mecanoide"] = {
263303,
264649,
264744,
},
["Conversa: História do Deserto"] = {
263305,
},
["Credit - Cage Opened"] = {
263308,
},
["Send Event - Rhan'ka Jump Out of Hiding"] = {
263311,
},
["Montar em Águia"] = {
263312,
273183,
1258004,
},
["Ordenar Movimentação dos Recrutadores da Floresta Sul"] = {
263322,
},
["Mel Estilhaçado"] = {
263324,
},
["Conversa: Templo Avistado"] = {
263327,
},
["Libertar Sam Robinson"] = {
263329,
},
["Summon Fettered Deluge"] = {
263331,
},
["Entrar em Fase de Reino da Morte"] = {
263332,
},
["Alarm Bot Location Ping location"] = {
263348,
},
["Maldição de Bruxa"] = {
263352,
},
["Disparando..."] = {
263353,
},
["Dar Sinal aos Canhões"] = {
263356,
},
["Círculo dos Elementos"] = {
263357,
275109,
},
["Heat Visual"] = {
263359,
},
["General Trigger 3 to Current Target"] = {
263363,
},
["General Trigger 6 to Current Target"] = {
263364,
},
["Send Event - Spawn Spirits"] = {
263366,
},
["Regurgitação Horrenda"] = {
263380,
263384,
},
["Recurso"] = {
263369,
1284946,
},
["Descansando um Pouco"] = {
263370,
323699,
},
["Matriz de Poder"] = {
263418,
274174,
274559,
274566,
},
["Depositar Matriz de Poder"] = {
263373,
},
["Breakable Standing Scrubbing 01"] = {
263379,
},
["Pulso de Alarme do Alarmobô"] = {
263381,
266996,
},
["Kill Credit: Padlock"] = {
263382,
},
["Teleporte: Paliçada"] = {
263386,
269934,
},
["Arremetida Voltaica"] = {
263389,
263391,
263424,
263425,
263432,
263751,
274322,
274342,
},
["Kill Credit: Gate"] = {
263392,
},
["Arremesso de Chifre"] = {
263398,
375058,
},
["Leia mais"] = {
263400,
},
["Credit - Cannon Fired"] = {
263402,
},
["Em espera"] = {
263404,
},
["Gelatinous Cocoon - Deprecated"] = {
263407,
},
["Cosmetic - Hold Mug Kul Tiras Tankard"] = {
263410,
369877,
},
["Arenito"] = {
263411,
},
["Contador de Jogador da Nuvem de Gafanhotos"] = {
263422,
},
["Travar Mandíbula"] = {
263423,
},
["Gerar Gafanhotos"] = {
263428,
263430,
263431,
},
["Cosmetic - Drink Bamboo Mug"] = {
263434,
},
["Fisiologia Imperfeita"] = {
273214,
},
["Cosmetic - Eat Sethrak Kebab (Worm)"] = {
263438,
},
["Núcleo Elétrico"] = {
263445,
},
["Cosmetic - WAHang01 Breakable - With Dead"] = {
263460,
},
["Feitiço de Missão"] = {
263465,
},
["Grant Wrex Found Credit"] = {
263466,
},
["Alma Sacrificada"] = {
263469,
},
["Evocar Wrex"] = {
263470,
},
["Water Shield (DNT)"] = {
263479,
},
["Evocar Criatura"] = {
263480,
263486,
},
["Impacto da Recriação"] = {
263482,
263504,
267761,
269439,
},
["Summon Critter (Rabbit)"] = {
263488,
},
["Summon Monster (Honey Slime)"] = {
263490,
},
["Mod Scale -60%"] = {
263498,
},
["Ativar Conduíte"] = {
263499,
},
["Shadowell Visual"] = {
263500,
},
["Coletar Informações"] = {
263505,
},
["Controlando as Ondas"] = {
263509,
},
["O Bando de Guerra"] = {
263514,
263518,
},
["6FX Small Fire Purple (Base)"] = {
263515,
},
["Balançar Tela + Derrubar"] = {
263516,
},
["Crédito de Abate + Atualizar Interações"] = {
263517,
},
["Impacto de Foguete"] = {
263519,
263520,
263521,
},
["Sewer Pipe Interact"] = {
263522,
263523,
263524,
},
["Cidade de Ouro"] = {
263525,
263526,
291619,
},
["Curve Ball (DNT)"] = {
263528,
},
["Bola Curva"] = {
263529,
},
["Bot AI Follow Advert"] = {
263532,
305743,
306160,
307245,
},
["Investida Brusca"] = {
263533,
},
["Corrente Encorajadora"] = {
263534,
263541,
269641,
269642,
},
["Proteção da Alma"] = {
263535,
364591,
},
["Coletar Tinta"] = {
263543,
},
["Direhorn Training Course Bystanders"] = {
263547,
},
["Coletar Biqueira de Tinta"] = {
263548,
},
["Mod Scale -75%"] = {
263551,
},
["Remover Água-viva"] = {
263559,
},
["Corcel Veloz"] = {
263560,
},
["Pode ser Puxado"] = {
263568,
},
["Imbatível"] = {
263570,
263572,
},
["Carregar uma Placa"] = {
263582,
},
["Pegar Comida"] = {
263584,
420252,
420315,
},
["Debandada Esmagadora"] = {
263588,
270823,
},
["Medidas Desesperadas"] = {
263601,
},
["Montar em Kodo"] = {
263606,
},
["Emboscada!"] = {
263608,
322055,
322056,
322058,
322059,
332414,
332416,
332417,
1272296,
},
["Evocar Kodo de Guerra"] = {
263609,
},
["Anim Override"] = {
263611,
263612,
},
["Prerrogativa do Rei"] = {
263613,
263615,
},
["Conversa: Raal x Loti"] = {
263614,
263625,
},
["Lobo Louco"] = {
263616,
263618,
263620,
},
["Restaurando Gema do Clamacéus"] = {
267376,
},
["Cinzas de Theramore"] = {
263623,
},
["Máscara da Morte"] = {
263624,
},
["Atualiza Mudança de Fase e Aura de Área"] = {
263631,
},
["Largar Comida"] = {
263634,
},
["Varal"] = {
263635,
263636,
263637,
},
["General Defensive Passive - Cloth"] = {
263643,
281832,
288257,
290092,
},
["General Defensive Passive - Plate"] = {
263644,
281825,
288261,
290476,
290533,
},
["Limpar Comida Podre"] = {
263645,
},
["Enviar Ping a Aldeão"] = {
263649,
},
["Sangue Turbulento"] = {
263688,
265385,
},
["Kill Credit: Gem Collected"] = {
263663,
},
["Dádiva da Bruxa: Excelência"] = {
263664,
264815,
},
["Create Totem + Kill Credit"] = {
263666,
},
["Exaustor"] = {
263673,
},
["Tabuleta de Sulthis 1"] = {
263674,
},
["Nutrientes"] = {
263675,
},
["Tabuleta de Sulthis 2"] = {
263676,
},
["Tabuleta de Sulthis 3"] = {
263677,
},
["Tabuleta de Sulthis 4"] = {
263678,
},
["Tabuleta de Sulthis"] = {
263680,
},
["Remédio Fitoterápico"] = {
263681,
},
["Clear Quests"] = {
263683,
},
["Padrão Alfa de Lançamento de Banana"] = {
263684,
},
["Veneno Sufocante"] = {
263685,
},
["Doença Devastadora"] = {
263690,
},
["Ciência Simiesca"] = {
263696,
263699,
263702,
},
["Create Whistle + Kill Credit"] = {
263697,
},
["Dádiva da Bruxa: Fortitude"] = {
263708,
264811,
},
["Sair dos Canais"] = {
263709,
},
["Cancelar Pergaminho do Destino"] = {
263710,
},
["Maldição de Bruxa: Embriaguez"] = {
263721,
264812,
},
["Summon Enraged Water Elemental (DNT)"] = {
263730,
},
["Summon Tortollan Monster  (DNT)"] = {
263733,
},
["Poke Tortollan Summoner (DNT)"] = {
263734,
},
["Coluna de Fumaça"] = {
263744,
},
["Cancel Check if all quests are accepted (DNT)"] = {
263747,
263749,
},
["Gerar Míssil"] = {
263748,
263755,
311348,
311349,
},
["Barreira de Talanji"] = {
263750,
},
["Evocar Mestre Azinhal"] = {
263760,
},
["Evocar Aprendiz Martino Uchoa"] = {
263767,
},
["Rotating Ring"] = {
263769,
},
["Soar Cabeça"] = {
263770,
},
["Segurando Caixote"] = {
263771,
299356,
407149,
},
["Presença Intimidadora"] = {
263781,
288642,
288644,
288653,
288654,
},
["AI Cast - Sethrak Cannon"] = {
263782,
},
["General Defensive Passive - Mail"] = {
263784,
281829,
284216,
290393,
295529,
},
["Rugido Agourento"] = {
263789,
},
["Alcance Ancestral"] = {
263790,
382732,
},
["Queimadura Elétrica"] = {
263792,
},
["Honey Bear Vignette Chest Credit"] = {
263793,
},
["Olho da Tempestade"] = {
263795,
387620,
},
["Control Demolisher Kill Credit"] = {
263798,
},
["Sangrentauro"] = {
263801,
},
["Death Realm Phase In"] = {
263802,
},
["Create Dart + Kill Credit"] = {
263810,
},
["Cataplasma Medicinal"] = {
263811,
},
["Tempestade de Flechas"] = {
263814,
},
["Redução de Perda de Durabilidade"] = {
263815,
},
["Chega de Tolice"] = {
263816,
},
["Asas Vigorosas"] = {
263818,
},
["Evocar Triciclo de Guerra"] = {
263820,
},
["Incapacitado"] = {
263822,
329508,
465696,
1225131,
},
["AI Cast - Sethrak Banner (DNT)"] = {
263825,
},
["Queimar Estandarte de Guerra"] = {
263827,
},
["Dorpe - Visual Passivo"] = {
263828,
},
["Azerite  Beam Channel"] = {
263830,
},
["Dádiva da Bruxa: Raiva"] = {
263831,
264814,
},
["Dádiva da Bruxa: Vigor Extra"] = {
263833,
264813,
},
["Surgimento de Morta-voz"] = {
263835,
},
["Credit - Journal Read"] = {
263842,
263849,
},
["General Defensive Passive - Leather"] = {
263843,
281831,
288254,
288259,
288260,
290270,
},
["Armadilha Terrestre de Servidor de Vime"] = {
263844,
},
["AI Cast - Sethrak Supplies (DNT)"] = {
263847,
},
["Aguilhoada Tóxica"] = {
263858,
},
["Escudo de Escamas"] = {
263865,
},
["Pele de Obsidiana"] = {
263867,
315198,
},
["Eriçar"] = {
263869,
},
["AI Cast - Krolusk Feed"] = {
263875,
},
["Collecting NOT USED"] = {
263876,
},
["Perspicácia do Dragão"] = {
263887,
},
["Surra Frenética"] = {
263889,
263893,
293052,
},
["Arranhão Serrilhado"] = {
263899,
},
["Rapidez da Serpente"] = {
263904,
},
["O Terror do Urzal"] = {
263906,
},
["Cosmetic - ChannelCastDirected Breakable"] = {
263907,
},
["Kill Credit - Writings"] = {
263913,
},
["Grufo"] = {
263920,
263921,
},
["Armadilha em Espera de Servidor de Vime"] = {
263923,
},
["Em Espera"] = {
263924,
},
["Pegada Amaldiçoada"] = {
263928,
},
["Raízes Farpadas"] = {
263930,
263931,
},
["Send Event: Stage Complete"] = {
263935,
263936,
},
["Costalva"] = {
263938,
263939,
},
["Águas Vivas"] = {
263944,
},
["Cenário Concluído"] = {
263948,
263949,
263950,
286662,
342657,
1286378,
},
["Energias Instáveis"] = {
263956,
},
["Nó de Cobras"] = {
1290029,
1290030,
1290031,
},
["Velas de Proteção"] = {
263961,
264027,
},
["Proteção Retumbante"] = {
263962,
269279,
270568,
},
["Healing Zalu'To (DNT)"] = {
263967,
},
["Zalu'To Injured (DNT)"] = {
263969,
},
["Evocar O'no"] = {
263973,
},
["Remover O'no"] = {
263974,
},
["Latent Fire Power (DNT)"] = {
263976,
},
["Potencializado com Azerita"] = {
263978,
270813,
271993,
298725,
298732,
},
["Coalescência"] = {
263980,
450529,
469101,
1257987,
},
["Onda de Peçonha"] = {
263985,
263986,
1287330,
1298376,
1298377,
1298378,
1298379,
1300451,
1300452,
1300453,
1300457,
1300458,
1300459,
1309406,
1315241,
},
["Redemoinho Elemental"] = {
270667,
},
["Ouça Meu Chamado"] = {
271681,
443444,
},
["Evocando a Ira"] = {
263990,
},
["Matemática Teórica"] = {
263991,
},
["Relocar"] = {
263992,
263997,
264298,
264300,
347427,
354263,
354264,
367351,
417952,
417954,
418021,
418022,
1252702,
},
["Crédito - Portão Leste Aberto"] = {
263993,
},
["Crédito - Portão Sul Aberto"] = {
263994,
},
["Crédito - Portão Oeste Aberto"] = {
263995,
},
["Morte Rastejante"] = {
264000,
},
["Cosmetic - UseStanding (Sethrak Crystal) Breakable"] = {
264005,
},
["Início do Cenário Final dos Zandalari"] = {
264009,
},
["Skeleton Freeze State"] = {
264011,
},
["Cachoeira"] = {
264014,
403529,
},
["Torrente Torrencial"] = {
264016,
},
["Aplicar Botas"] = {
264018,
},
["Montar em Raptor"] = {
264019,
267373,
285742,
285743,
286011,
286012,
286020,
286025,
286138,
286139,
286580,
286588,
286971,
},
["Summon Zul'Ajin (DNT)"] = {
264020,
264021,
264231,
},
["Manter Evocação: O'no"] = {
264030,
},
["Enxame Rastejante"] = {
264032,
},
["Montar em Winston"] = {
264036,
},
["Lançamento Reverso de Montar em Winston"] = {
264037,
},
["Desvencilhamento do Engodo Sombrio"] = {
264045,
},
["Verificar"] = {
264048,
326953,
327044,
327861,
355690,
383378,
444765,
444766,
1262934,
1262938,
},
["Dispensar Elemental de Magma"] = {
264051,
},
["AI Cast - Spy on Korthek"] = {
264054,
},
["8.0 PH Reputation - Nazmir"] = {
264060,
},
["8.0 PH Reputation - Zuldazar - FIX FACTION"] = {
264061,
},
["8.0 PH Reputation - Vol'dun"] = {
264062,
},
["8.0 PH Reputation - Tiragarde"] = {
264063,
},
["Grant Clue Credit"] = {
264065,
},
["8.0 PH Reputation - Drustvar"] = {
264066,
},
["Estado de Visual Fantasma Sombrio, Azul"] = {
264067,
283907,
},
["King Freeze State"] = {
264068,
},
["8.0 PH Reputation - Stormsong"] = {
264069,
},
["Frenesi do Machado"] = {
264070,
264074,
264075,
},
["8.0 PH Reputation - Tortollan"] = {
264072,
},
["8.0 PH Reputation - Magni"] = {
264073,
},
["8.0 PH Reputation - War Effort - Horde"] = {
264076,
},
["8.0 PH Reputation - War Effort - Alliance"] = {
264077,
},
["Cosmético - Estado de Espinho"] = {
264079,
},
["Pergaminho Misterioso"] = {
264081,
},
["Talho de Chifre"] = {
264084,
},
["Tocar o Rebu"] = {
264090,
264275,
},
["Crédito de Abate: Encontro com Korthek"] = {
264093,
},
["Início de Cena do Cliente"] = {
264095,
},
["Especialista em Armas"] = {
264096,
},
["Estado de Congelamento de Esqueleto"] = {
264097,
},
["Onda de Fogo"] = {
264099,
264282,
},
["Speed + Transform"] = {
264100,
},
["Investida Súbita"] = {
264102,
274260,
274261,
313169,
462234,
462235,
462236,
462237,
},
["Fetiche Potencializado com Fogo"] = {
264107,
264142,
},
["Lâmina Tenebrosa"] = {
264110,
},
["Chamas dos Antepassados"] = {
264113,
},
["Evocar Diabo Vil"] = {
474408,
},
["Eletropotência"] = {
264121,
},
["Eu Sou uma Cobra"] = {
264124,
},
["Event - First Witch"] = {
264128,
},
["Matar Bruxa"] = {
264132,
264133,
},
["Event - Second Witch"] = {
264134,
},
["Event - Third Witch"] = {
264136,
},
["Em Combate com Jogadores"] = {
264139,
},
["Escornante Derrotado"] = {
264143,
264157,
},
["Vinculação Abissal"] = {
264147,
264148,
},
["_JKL - Scaling Damage Test"] = {
264154,
},
["(TEST) Legion Engineering"] = {
264160,
264161,
},
["Dinomancia: Escornante"] = {
264164,
},
["Remover Clones Pessoais"] = {
264165,
},
["Burnt (DNT)"] = {
264167,
},
["Undead  Transform (DNT)"] = {
264168,
},
["Cena do Pátio"] = {
264169,
264171,
},
["Alma Queimada"] = {
264170,
},
["Entocar"] = {
264172,
408488,
409293,
409304,
411370,
445995,
446000,
446006,
451160,
456174,
460351,
472853,
473527,
1251138,
1251795,
1290760,
1290787,
1297305,
1298777,
1304972,
1304974,
1304977,
1306828,
1309060,
1309063,
1309066,
1309068,
1310313,
1310742,
1314074,
1315876,
},
["Seta de Bruxa Fatal"] = {
264174,
},
["Summon Jin'Tiki  (DNT)"] = {
264175,
},
["Summon Zalu'To (DNT)"] = {
264176,
264228,
},
["Summon Jin'Tiki (DNT)"] = {
264179,
264229,
},
["Summon Zalu'To  (DNT)"] = {
264180,
},
["Sem Combustível"] = {
264181,
466656,
},
["(TEST) Pandaria Engineering"] = {
264190,
264191,
},
["Ride Raptor (DNT)"] = {
264193,
},
["Mandíbulas Podres"] = {
264195,
},
["No Ritmo"] = {
272733,
407404,
407405,
461797,
},
["Rebote Rodopiante"] = {
264199,
},
["Ping Lumberjack"] = {
264203,
},
["Cena de Ambiente do Final dos Zandalari"] = {
264207,
},
["Alquimia de Terralém"] = {
264213,
264214,
},
["Poção de Enfraquecimento"] = {
264216,
},
["Alquimia de Nortúndria"] = {
264220,
264221,
},
["Montar no Velho K'zlotec"] = {
264223,
264610,
264839,
},
["Impacto de Fogo Selvagem"] = {
264224,
264225,
264226,
},
["Cancel All Summons (DNT)"] = {
264227,
264237,
264242,
267568,
270574,
271803,
283180,
283262,
283342,
283400,
283402,
283897,
284756,
285234,
285748,
286111,
287859,
287864,
287867,
288233,
288252,
288255,
288355,
288628,
288664,
288707,
289173,
289969,
289970,
292635,
294028,
298000,
298005,
300729,
305071,
321993,
321994,
322077,
344257,
345379,
345380,
350842,
376336,
376337,
377403,
1226349,
1230294,
},
["[NOT USED] NYI Sethrin Saps OOC Target"] = {
264230,
},
["Alquimia de Cataclysm"] = {
264243,
264244,
},
["Alquimia de Pandária"] = {
264245,
264246,
},
["Alquimia de Draenor"] = {
264247,
264248,
},
["Alquimia de Legion"] = {
264250,
264251,
},
["Alquimia de Kul Tiraz"] = {
264255,
264256,
},
["Cosmetic - Combat Attack 2HL 02"] = {
264278,
},
["Cosmetic - Sethrak Cleave 2HL - With Impact"] = {
264279,
},
["Force Player Into Seat 4 (DNT)"] = {
264287,
283230,
},
["Force Player Into Seat 1 (DNT)"] = {
264289,
},
["Conversa: Julwaba Encontrada"] = {
264295,
},
["Cosmetic - Sleep"] = {
264296,
1225513,
},
["Comando para Atacar"] = {
264302,
},
["Táxi de Javali"] = {
264303,
},
["Revés Selvagem"] = {
264305,
},
["Conversa: Aliados Improváveis"] = {
264308,
},
["Dedução Letal"] = {
264311,
},
["Assassino da Horda"] = {
264314,
},
["Board Vehicle"] = {
264319,
},
["Enviar Ping a Raimundo ao Cumprir Missão"] = {
264322,
},
["Gelo Espinhoso"] = {
264324,
},
["Summon Invisible Bunny (DNT)"] = {
264329,
},
["Batida de Tartaruga"] = {
264333,
},
["Mutilado"] = {
264335,
},
["Cosmetic - Attack1H (Target CombatWound)"] = {
264336,
},
["Cosmetic - Attack2H (Target CombatWound)"] = {
264337,
},
["Cosmetic - SitGround and Use - Breakable"] = {
264338,
281130,
},
["Cosmetic - SitGround and Eat Breakable (Sethrak Kebab, Right Hand)"] = {
264339,
},
["Teleporte: Local Inicial"] = {
264340,
},
["Ping Prisoner"] = {
264341,
271978,
272022,
},
["Saco de Carregamento Sethrak"] = {
264342,
},
["Kill Credit: Korthek Market"] = {
264347,
},
["Golpe Cauda do Tigre"] = {
264348,
},
["Thrakne Guardian Spawn - Give Staff to Self"] = {
264356,
},
["[NOT USED] Ping Rak'jani Hatchling Guardian"] = {
264357,
},
["Cabeça Falante de Inora"] = {
264358,
},
["Barreira Móvel"] = {
264359,
},
["Agilidade Alada"] = {
264360,
},
["Brasas"] = {
1278780,
1291113,
},
["Brasa Ardente"] = {
377469,
377473,
377477,
377519,
377531,
},
["Amor Pelos Filhos"] = {
264368,
},
["Client Scene Start: Korthek Floating"] = {
264370,
},
["Crédito de Abate: Torre de Korthek"] = {
264373,
},
["Crédito de Abate: Torre Oeste"] = {
264374,
},
["Arandela Fulgurante"] = {
264379,
264389,
},
["Crédito de Abate: Torre Leste"] = {
264380,
},
["Consumir Fragmentos"] = {
264384,
264385,
},
["Vulnerável (+200%) para Habilidades do Comandante (Confronto 3; Oculto)"] = {
264386,
},
["Fragmento de Alma Consumido"] = {
264387,
},
["Aceitar CF"] = {
264393,
265604,
},
["Final Tropeçante"] = {
264399,
},
["Concluir CF"] = {
264395,
265607,
},
["Talismã Espectral"] = {
264396,
},
["Extração Vigorosa"] = {
264397,
},
["Batida com Casco"] = {
264400,
},
["Envelhecido em Barril"] = {
264401,
308346,
},
["Raio da Torre Oeste"] = {
264405,
},
["Criar Dardo + Crédito de Abate"] = {
264406,
},
["Soldado da Horda"] = {
264408,
},
["Explosivo Teleguiado"] = {
264411,
264456,
},
["Assassino da Aliança"] = {
264415,
},
["Soldado da Aliança"] = {
264420,
},
["Cancelar Aura: Barreira de Nulificação"] = {
264423,
},
["Raio da Torre Leste"] = {
264426,
},
["Controlador de Fixação de Guerreiro Qiraji"] = {
264428,
264701,
},
["Armadura de Monelita"] = {
264430,
264519,
},
["Armas de Monelita"] = {
264431,
264514,
},
["Ferraria de Terralém"] = {
264436,
264437,
},
["Ferraria de Nortúndria"] = {
264438,
264439,
},
["Ferraria de Cataclysm"] = {
264440,
264441,
},
["Ferraria de Pandária"] = {
264442,
264443,
},
["Ferraria de Draenor"] = {
264444,
264445,
},
["Ferraria de Legion"] = {
264446,
264447,
},
["Ferraria de Kul Tiraz"] = {
264448,
264449,
},
["Armas de Prata Procelosa"] = {
264450,
264513,
},
["Armadura de Prata Procelosa"] = {
264451,
264517,
},
["Armadura de Platina"] = {
264452,
264516,
},
["Armas de Platina"] = {
264453,
264515,
},
["Aumento de Moeda - Deixe Sua Marca"] = {
264454,
},
["Encantamento de Terralém"] = {
264460,
264461,
},
["Encantamento de Nortúndria"] = {
264462,
264463,
},
["Encantamento de Cataclysm"] = {
264464,
264466,
},
["Encantamento de Pandária"] = {
264467,
264468,
},
["Encantamento de Draenor"] = {
264469,
264470,
},
["Encantamento de Legion"] = {
264471,
264472,
},
["Encantamento de Kul Tiraz"] = {
264473,
264474,
},
["Aperto das Profundezas"] = {
264522,
},
["Engenharia de Terralém"] = {
264479,
264480,
},
["Engenharia de Nortúndria"] = {
264481,
264482,
},
["Engenharia de Cataclysm"] = {
264483,
264484,
},
["Engenharia de Pandária"] = {
264485,
264486,
},
["Engenharia de Draenor"] = {
264487,
264488,
},
["Libertar Malak"] = {
264489,
},
["Engenharia de Legion"] = {
264490,
264491,
},
["Engenharia de Kul Tiraz"] = {
264492,
264493,
},
["Escrivania de Terralém"] = {
264496,
264497,
},
["Escrivania de Nortúndria"] = {
264498,
264499,
},
["Escrivania de Cataclysm"] = {
264500,
264501,
},
["Escrivania de Pandária"] = {
264502,
264503,
},
["Escrivania de Draenor"] = {
264504,
264505,
},
["Escrivania de Legion"] = {
264506,
264507,
},
["Escrivania de Kul Tiraz"] = {
264508,
264509,
},
["Retorno Irregular"] = {
264512,
},
["[NOT USED] Ping Sethrin + Thrakne Guardians"] = {
264518,
},
["Ping Raimond on Quest Start"] = {
264523,
},
["Distensor Retro-Ocular Noturno Empírico"] = {
264524,
},
["Armadilha de Estilhaços"] = {
264525,
264527,
264529,
},
["Tentáculos Rastejantes"] = {
264528,
264552,
268165,
268166,
268168,
329707,
329709,
},
["Joalheria de Terralém"] = {
264534,
264535,
},
["Joalheria de Nortúndria"] = {
264537,
264538,
},
["Joalheria de Cataclysm"] = {
264539,
264541,
},
["Joalheria de Pandária"] = {
264542,
264543,
},
["Joalheria de Draenor"] = {
264544,
264545,
},
["Joalheria de Legion"] = {
264546,
264547,
},
["Joalheria de Kul Tiraz"] = {
264548,
264549,
},
["Fragmento Estilhaçante"] = {
264550,
},
["Attack1H>CombatWound [DNT]"] = {
264554,
391582,
1262593,
},
["Sethrak - 1h Combat Ready (DNT)"] = {
264555,
},
["Golpe Rompedor"] = {
264556,
},
["Salmoura Sufocante"] = {
264703,
264714,
},
["Pregoeiro"] = {
264567,
},
["Qiraji Warrior Fixate Controller"] = {
264570,
},
["Sethrak Cannon Aura"] = {
264575,
},
["Couraria de Terralém"] = {
264579,
264580,
},
["Couraria de Nortúndria"] = {
264581,
264582,
},
["Couraria de Cataclysm"] = {
264583,
264584,
},
["Couraria de Pandária"] = {
264585,
264586,
},
["Couraria de Draenor"] = {
264588,
264589,
},
["Couraria de Legion"] = {
264590,
264591,
},
["Couraria de Kul Tiraz"] = {
264592,
264593,
},
["Cuidando do Bar"] = {
264605,
},
["Cerveja Revigorante da Angra do Facão"] = {
264608,
264715,
265056,
},
["Ping Event"] = {
264615,
265378,
317720,
},
["Alfaiataria de Terralém"] = {
264618,
264619,
},
["Alfaiataria de Nortúndria"] = {
264620,
264621,
},
["Alfaiataria de Cataclysm"] = {
264622,
264623,
},
["Alfaiataria de Pandária"] = {
264624,
264625,
},
["Alfaiataria de Draenor"] = {
264626,
264627,
},
["Alfaiataria de Legion"] = {
264628,
264629,
},
["Alfaiataria de Kul Tiraz"] = {
264630,
264631,
},
["Culinária do Classic"] = {
264632,
},
["Culinária de Terralém"] = {
264634,
264635,
},
["Culinária de Nortúndria"] = {
264636,
264637,
},
["Culinária de Cataclysm"] = {
264638,
264639,
},
["Culinária de Pandária"] = {
264640,
264641,
},
["Culinária de Draenor"] = {
264642,
264643,
},
["Culinária de Legion"] = {
264644,
264645,
},
["Culinária de Kul Tiraz"] = {
264646,
264647,
},
["Client Scene - Spire Lightning"] = {
264653,
},
["Marés Esmagadoras"] = {
1287513,
1287522,
1287552,
},
["Navios Entram na Masmorra"] = {
264659,
},
["Bandagens Pútridas"] = {
264660,
},
["Sede do Predador"] = {
264663,
284301,
},
["Evocar Pique"] = {
264664,
264784,
283298,
},
["Círculo da Vida"] = {
387228,
},
["Mandíbulas Fétidas"] = {
264669,
},
["Don't Fixate Me Aura"] = {
264671,
},
["Início de Cena do Cliente: Queda de Korthek"] = {
264674,
},
["Justiça Desenfreada"] = {
264677,
264685,
},
["Navio Entra na Masmorra"] = {
264678,
},
["Pisada Robusta"] = {
264686,
},
["Presa Sangrenta"] = {
264688,
},
["8.0 Town Crier - Offhand Goblin Wanted Poster"] = {
264692,
},
["Expulsão Pútrida"] = {
264693,
264697,
},
["Barra de Tempo"] = {
264699,
},
["Escamas Fortalecidas"] = {
264705,
},
["Escamas Refletoras"] = {
264706,
},
["Evento de Crescimento"] = {
264708,
},
["Krag'wa"] = {
264709,
274970,
},
["Garras Tóxicas"] = {
264713,
},
["Armor Visual - Grunt - Rank 1"] = {
264720,
},
["Consumir Tudo"] = {
264730,
274105,
},
["Eye Beam Stalker Transform"] = {
264738,
264865,
},
["Habilidade de Tempos de Guerra"] = {
264739,
},
["Ride AFMOD (DNT)"] = {
264743,
},
["Channel Lightning From Staff - DO NOT USE"] = {
264748,
},
["Cortada"] = {
264755,
},
["Event - Inquisitors Charge"] = {
264758,
},
["Pergaminho de Guerra do Intelecto"] = {
264766,
},
["Pergaminho de Guerra do Brado de Batalha"] = {
264767,
},
["Passo Faiscante"] = {
264765,
267287,
},
["Pergaminho de Guerra da Fortitude"] = {
264769,
},
["Genn Chega"] = {
264770,
264771,
264772,
},
["Tinta Ultramarina"] = {
264776,
},
["Tinta Carmesim"] = {
264777,
},
["Tinta Viridente"] = {
264778,
},
["Buraco Engolidor"] = {
264794,
},
["Ping Drone"] = {
264806,
318297,
},
["Sair do A.F.M.O.D."] = {
264810,
},
["General Proc Aura"] = {
264817,
281826,
},
["Dádiva da Bruxa: Seletor do Bônus de Todos os Atributos"] = {
264819,
},
["Dádiva da Bruxa: Seletor do Bônus de Vigor Extra"] = {
264821,
},
["Maldição de Bruxa: Seletor do Bônus de Dano"] = {
264823,
},
["Maldição da Bruxa: Seletor do Bônus de Raiva Morosa"] = {
264827,
},
["Maldição de Bruxa: Seletor do Bônus de Embriaguez"] = {
264828,
},
["Armor Visual - Grunt - Rank 2"] = {
264832,
},
["Armor Visual - Grunt - Rank 3"] = {
264833,
},
["Kill Credit: Krag'wa"] = {
264834,
},
["Talismã Vinculador"] = {
264836,
264860,
},
["Combat Player Damage Check"] = {
264841,
},
["Montar em Pa'kul"] = {
264845,
},
["Torre Oeste Ativa"] = {
264861,
},
["Torre Leste Ativa"] = {
264862,
},
["Dissolução de Entrada de Raio"] = {
264866,
},
["Segurando uma Poção Fedorenta"] = {
264870,
},
["Testing Gunpowder (DNT)"] = {
264872,
},
["Crow's Nest Scope (DND)"] = {
264876,
},
["Mira do Ninho do Corvo"] = {
264878,
264960,
264961,
},
["Construção de Horror Ósseo"] = {
264879,
},
["Dummy Aura: Small Fire"] = {
264882,
},
["Lesser Healing Potion (Not For Combat)"] = {
264883,
},
["Dummy Aura: Medium Fire"] = {
264884,
},
["Dummy Aura: Short Vertical Fire"] = {
264885,
},
["Evocar Lorash"] = {
264886,
264887,
275297,
},
["Liquidação Brutal"] = {
264893,
264906,
264907,
},
["Horror Ósseo"] = {
264895,
},
["Feição Horripilante"] = {
1255584,
},
["Muito Irritado"] = {
264897,
},
["Jump To Dest"] = {
264901,
},
["Águas Irrompentes"] = {
264911,
264912,
264913,
264941,
264943,
265030,
},
["Evocar Horror Ósseo"] = {
264905,
},
["Ativos Congelados"] = {
264909,
},
["Largar Porquinho"] = {
264910,
},
["Trigger Raimond Conversation"] = {
264915,
},
["Socando"] = {
264918,
},
["Resgatado"] = {
264920,
},
["Mojo de Sangue"] = {
264924,
},
["Evocar Moxi Travigira"] = {
264925,
264926,
},
["Water Dissolve In"] = {
264929,
},
["Destruir Tentáculo"] = {
264930,
},
["Chamar Serviçal"] = {
264931,
264936,
},
["Don't Stalk me - Complete"] = {
264935,
267122,
},
["Cosmetic - Dragon Stomp"] = {
264937,
},
["AI Aggro VO Tag"] = {
264939,
},
["Arco Sethrak"] = {
264946,
},
["Talho Repulsivo"] = {
264947,
},
["Consume Servant Ping"] = {
264948,
},
["Fagulha Titânica Cosmética"] = {
264950,
},
["Fagulha Titânica"] = {
265061,
266470,
267019,
},
["Mira de Monelita da Diligência"] = {
264957,
264964,
264966,
},
["Monelite Scope of Alacrity (DND)"] = {
264958,
},
["Order Vehicle to Eject All Passengers"] = {
264963,
},
["Ping Flynn Guardian 3"] = {
264965,
},
["Suprimir Dor"] = {
264968,
},
["Old God FX"] = {
264974,
264976,
269587,
269618,
274647,
},
["Efeito de Flashback"] = {
264975,
265459,
},
["Ajuda do Soldado"] = {
264982,
},
["Human Corpse Visual"] = {
264983,
265068,
},
["Prece do Loa: Barreira"] = {
264994,
283977,
287466,
287581,
},
["Consumir Serviçal"] = {
265002,
},
["Bem-alimentado"] = {
265005,
},
["Signal Gryphons Credit"] = {
265008,
},
["Geyser Cosmetic"] = {
265012,
},
["Colheita de Sangue"] = {
265015,
265016,
},
["Armor Visual - Axe Thrower - Rank 3"] = {
265017,
},
["Armor Visual - Axe Thrower - Rank 2"] = {
265022,
},
["Armor Visual - Axe Thrower - Rank 1"] = {
265026,
},
["Summon Taxi"] = {
265029,
},
["Armor Visual - Tauren Warrior - Rank 1"] = {
265033,
},
["Preparando Poção"] = {
265035,
265063,
},
["Armor Visual - Tauren Warrior - Rank 2"] = {
265038,
},
["Armor Visual - Tauren Warrior - Rank 3"] = {
265039,
},
["Concentrar Fogo no Alvo"] = {
265040,
},
["Sacrifício de Sangue"] = {
265042,
265283,
268973,
268978,
269003,
269010,
1306517,
1306549,
1306550,
1306641,
1306657,
},
["Chamar Crustáceo"] = {
265044,
265048,
265050,
},
["Designação de Líder de Bot"] = {
265053,
},
["Segurar Flores"] = {
265055,
},
["Talismã da Servidão"] = {
265062,
},
["Grogue de Autoconfiança da Angra do Facão"] = {
265085,
265086,
265088,
},
["Incendiary Ammunition (DND)"] = {
265090,
},
["Dádiva de G'huun"] = {
265091,
265160,
},
["Chamas do Profeta Sombrio"] = {
265093,
265120,
265121,
265122,
},
["Frost-Laced Ammunition (DND)"] = {
265094,
},
["Munição Revestida de Gelo"] = {
265100,
265101,
},
["Varinha do Crepúsculo Encantada"] = {
265105,
},
["Varinha do Umbral do Encantador"] = {
265106,
},
["Cetro Mágico do Encantador"] = {
265110,
265111,
},
["Horde 02 Currency Turn-in Everything"] = {
265113,
},
["World PvP Currency"] = {
265114,
},
["Deslocador Temporal Instável"] = {
283914,
},
["RP Trigger"] = {
265118,
},
["Pillar FX"] = {
265123,
},
["Coin Missile 3"] = {
265125,
},
["Explodir!"] = {
265131,
},
["Pronto para Explodir"] = {
265132,
},
["Moxi Bomb Comment"] = {
265134,
},
["Teleporte: Brennadam"] = {
265136,
},
["Cosmetic - Mine Armed"] = {
265142,
},
["Impacto Invernal"] = {
265146,
},
["Espirais Constringentes"] = {
265150,
},
["A Desalmada"] = {
265152,
},
["Add Warp In Cosmetic"] = {
265164,
},
["Investida Escornadora"] = {
265165,
265166,
},
["Cerveja Cáustica da Angra do Facão"] = {
265168,
265171,
},
["[DNT] Send Event - RTC Complete"] = {
265191,
},
["Clear Weapons"] = {
265195,
},
["Evocar Orbe de Sangue"] = {
265196,
},
["Normalidade"] = {
265197,
},
["Periodic Shield Beam"] = {
265198,
},
["Dummy Aura: Large Fire"] = {
265200,
},
["Dummy Aura: Smoke Cloud"] = {
265201,
},
["Explosivos de Moxi"] = {
265204,
},
["Stormwind Burning"] = {
265207,
},
["Voo de Pa'kul"] = {
265210,
},
["Stage 5 Conversation"] = {
265213,
},
["Stage 7 Conversation"] = {
265214,
},
["Zandalar Finale Scenario - Opening Scene"] = {
265216,
},
["Liquefazer"] = {
321786,
321813,
321814,
321815,
440900,
452395,
},
["Evocar Alarmobô"] = {
265218,
265411,
},
["Poder do Rei Drusto"] = {
265220,
},
["Produção em massa"] = {
265222,
},
["Explorador de Masmorras"] = {
265223,
},
["Forjado nas Chamas"] = {
265224,
},
["Whisper Threat List Points0"] = {
265228,
},
["Lançar os Dados"] = {
265241,
},
["Tell Cleardawn to Move to Gol Osigr"] = {
265242,
},
["Stage 1"] = {
265244,
},
["Teleporte: Vale Trovamare"] = {
265247,
},
["Moxi Magnet comment"] = {
265257,
},
["Resgatar Grudinho"] = {
265262,
},
["AI Cast - Pterrodax Egg"] = {
265263,
},
["Visgo do Esgoto"] = {
265271,
},
["Helm Visual"] = {
265286,
265289,
},
["Mantícora"] = {
265288,
265290,
},
["Liquefy Cancel Cosmetic"] = {
265291,
281103,
},
["[NOT USED] Summon Kiro Guardian"] = {
265298,
265505,
265526,
},
["[NOT USED] Summon Nisha Guardian"] = {
265302,
265500,
},
["Evocar Sementino"] = {
265304,
},
["Evocar Planta Ruim"] = {
265305,
},
["Berserker"] = {
265311,
},
["Chapéu de Pirata Medonho"] = {
265313,
},
["Wrath of Azshara Object"] = {
265329,
},
["Lendo Ordens de Dispensa"] = {
265330,
},
["Focinhada"] = {
265337,
},
["Enxame de Diabretes"] = {
434474,
434476,
434479,
},
["Enterro Maculado"] = {
265342,
},
["Praga de Sapo"] = {
265354,
},
["Evocar K'thir"] = {
265355,
},
["Purificar Mácula da Terra Podre"] = {
265356,
},
["Trapaça Turbulenta"] = {
265402,
265437,
},
["Impactos de Areia"] = {
265367,
275364,
},
["Defesa Espirituosa"] = {
265368,
},
["Rastelo de Kimbul"] = {
265375,
},
["Lerdeza Enganchada"] = {
265377,
},
["Aqui!"] = {
265379,
},
["Marching Death Trigger"] = {
265381,
},
["Prece do Loa: Regeneração"] = {
265382,
},
["Ventos do Inverno"] = {
265383,
},
["Da Morte Surge a Vida"] = {
265384,
},
["Área de Dor"] = {
265386,
},
["Postura Sacrificial"] = {
265389,
},
["Jogar Sucata"] = {
265390,
461315,
474438,
},
["Alvoroço Carnudo"] = {
265391,
265392,
265393,
},
["Armadilhas Congelantes"] = {
265394,
},
["Salgueiro Petrificado"] = {
265413,
},
["Rasgarruína de Mão Negra"] = {
265414,
},
["Caçando Nagas"] = {
265417,
265564,
268597,
273574,
},
["Cancelar Forma de Tubarão"] = {
265418,
265556,
345123,
},
["Laminegra de Shahram"] = {
265419,
},
["Instruções Obtidas"] = {
265424,
},
["Ataque de Tubarão"] = {
265430,
},
["Add Shield Block Flat"] = {
265432,
},
["Roiling Deceit Stalker Transform"] = {
265434,
265435,
},
["Kiro Complete"] = {
265436,
},
["Carne Fedorenta"] = {
265438,
},
["Scatter Shot Protection Aura"] = {
265441,
},
["Tintura das Correntes Marítimas"] = {
265442,
},
["Tintura das Profundezas Infinitas"] = {
265443,
},
["Tintura do Horizonte Vasto"] = {
265444,
},
["Tintura da Correnteza"] = {
265446,
},
["Permanent Feign Death On Spawn"] = {
265448,
},
["Clonar Criança"] = {
265453,
},
["Língua: Gnomês Binário"] = {
265460,
},
["Língua: Goblinês Binário"] = {
265461,
},
["Língua: Kalimaico"] = {
265462,
},
["Língua: Luniscante"] = {
265463,
},
["Língua: Murloquês"] = {
265464,
},
["Língua: Shath'Yar"] = {
265465,
},
["Língua: Duendês"] = {
265466,
},
["Língua: Morbidiano"] = {
265467,
},
["Rak'jan Ride (DNT)"] = {
265471,
265472,
265548,
273976,
273985,
},
["Modificador de Língua Shath'Yar"] = {
265473,
},
["Tintura Infinita do Combate Renovado"] = {
265476,
},
["Fuga da Criança"] = {
265483,
},
["Explosão de Moxi"] = {
265484,
},
["Button Trigger"] = {
265485,
340508,
},
["Perímetro Infantil"] = {
265486,
280904,
},
["Despawn Kid Ping"] = {
265492,
},
["Ping Trigger Target"] = {
265494,
268863,
},
["Forma de Espinho"] = {
265501,
},
["[NOT USED] Summon Vorrik Guardian"] = {
265507,
},
["Comer Lixo"] = {
265509,
},
["Credit - Ceremony Observed"] = {
265513,
},
["Para Zandalar"] = {
265516,
265517,
},
["Aperto do Abismo"] = {
265518,
265520,
},
["Forma de Raptor"] = {
283966,
},
["Forma de Escornante"] = {
284018,
},
["Correr"] = {
265531,
286032,
286061,
286062,
1254165,
1254166,
1254167,
},
["Mandíbula Sangrenta"] = {
265533,
},
["Stab1"] = {
265545,
},
["Stab2"] = {
265546,
},
["HitReact1"] = {
265547,
},
["Rak'jan Ride, Clear (DNT)"] = {
265549,
273981,
},
["Ping Summons (DNT)"] = {
265550,
284557,
1226332,
},
["Barragem de Vorrik"] = {
265551,
},
["Impulso Elétrico"] = {
265552,
265553,
265555,
},
["Summon Hatchling Questgiver [NOT USED]"] = {
265565,
},
["Investida Estrondosa"] = {
265566,
368032,
368034,
368048,
368060,
},
["HitReact2"] = {
265571,
},
["AttackMelee1"] = {
265572,
},
["AttackCast1"] = {
265573,
},
["Revelar Passado"] = {
265576,
},
["Garra Mordaz"] = {
265583,
},
["Pele de Camaleão"] = {
265585,
},
["Placeholder IGC"] = {
265586,
265587,
},
["Abandon WQ"] = {
265588,
265589,
265590,
265592,
},
["Scenario Start FTB"] = {
265595,
},
["Conversation: Temple Arrival"] = {
265599,
},
["Cosmético: Recuperando Lança"] = {
265600,
},
["Akunda"] = {
265605,
265623,
272212,
272214,
272215,
},
["Crédito - Quinta Pista da Pedra Entalhada"] = {
265606,
},
["Chamar Jovem"] = {
265613,
265616,
},
["Investida Gélida"] = {
265614,
265615,
},
["Fosso de Afogamento"] = {
265621,
265634,
},
["Mísseis d'Água"] = {
265626,
},
["Summon Vorrik (DNT)"] = {
265628,
},
["Doença de Mastim"] = {
265630,
},
["Vitória 1"] = {
265631,
},
["Rak'jan Ride, Clear, No teleport  (DNT)"] = {
265632,
},
["Transformação em Cadáver"] = {
265635,
},
["Surra de Quebrar os Ossos"] = {
265636,
265638,
},
["Vitória 2"] = {
265637,
},
["Evocar Faxineiro"] = {
265641,
},
["Interação de Baú de Maokka"] = {
265643,
},
["Crédito de Abate: Peça ajuda a Pa'kul"] = {
265645,
},
["Frase Codificada"] = {
265652,
265756,
},
["Drenar Alvo"] = {
265653,
},
["Arfada de Negação"] = {
265667,
},
["Poder de Krag'wa"] = {
265655,
265657,
},
["Evocar Espião"] = {
265659,
307330,
},
["Lá vem o faxineiro!"] = {
265671,
},
["Barra de Crescimento"] = {
265674,
265746,
265762,
265768,
268244,
275583,
275593,
275605,
},
["Vorigg - Visual Passivo"] = {
265675,
},
["[DNT] WQ: 50786 General Trigger 3"] = {
265676,
},
["Adagas Reluzentes"] = {
265679,
329916,
},
["Nevoeiro Nóxio"] = {
265682,
325836,
},
["Flag Quest and Add Rep"] = {
265692,
},
["Energia de Azerita"] = {
265701,
265702,
267276,
298757,
298758,
298759,
299678,
299679,
299680,
300062,
300063,
300064,
302924,
302926,
302927,
},
["Cena do Cliente"] = {
265706,
279529,
292173,
298180,
},
["Marcar Missão e Adicionar Reputação"] = {
265710,
},
["Aura Bloqueadora"] = {
265714,
351822,
362592,
362595,
362596,
362597,
368394,
375608,
409869,
418063,
418645,
426614,
432368,
451262,
1216154,
1219454,
1234032,
1271846,
1291420,
},
["Impacto Sangue-do-mar"] = {
265717,
},
["7.3.5 Boost 110 - Artifact Quest Credit Per Spec [DNT]"] = {
265719,
265727,
265996,
282728,
},
["Teste Etéreo"] = {
265728,
},
["Rajada de Granadas"] = {
265729,
265730,
265733,
265744,
},
["Montaria de Vorrik"] = {
265732,
},
["Drenar Essência de Alma"] = {
265741,
},
["Sucateando"] = {
265742,
291207,
},
["Drenar Essência de Golias"] = {
265743,
},
["_JKL - item expansion test"] = {
265745,
},
["[DNT] WQ: 50613 General Trigger 1"] = {
265747,
},
["Canhão Devastador"] = {
265751,
267172,
279516,
279517,
280324,
280325,
283004,
287851,
287890,
288166,
288289,
289928,
290502,
290704,
},
["Orbe Recuperado"] = {
265755,
},
["Evocar Guardiã Taelia"] = {
265766,
277352,
},
["Cuspir Ouro"] = {
1306736,
},
["Aparência de Drenagem de Golias"] = {
265777,
265778,
265779,
},
["Presença de Azerita"] = {
265782,
288187,
},
["Ping Crestfallen Villager"] = {
265785,
},
["Ping Nisha Guardian"] = {
265786,
},
["Alquimia de Zandalar"] = {
265787,
265788,
},
["Criatura de Pedras Desperta"] = {
265790,
},
["Tempestade de Areia Azul"] = {
265794,
},
["Captured Villager Channeled Beam"] = {
265797,
},
["Dispersar Tempestade"] = {
265801,
},
["Ferraria de Zandalar"] = {
265803,
265804,
},
["Encantamento de Zandalar"] = {
265805,
265806,
},
["Engenharia de Zandalar"] = {
265807,
265808,
},
["Escrivania de Zandalar"] = {
265809,
265810,
},
["Joalheria de Zandalar"] = {
265811,
265812,
},
["Couraria de Zandalar"] = {
265813,
265814,
},
["Alfaiataria de Zandalar"] = {
265815,
265816,
},
["Culinária de Zandalar"] = {
265817,
265818,
},
["Herborismo de Terralém"] = {
265822,
},
["Herborismo de Nortúndria"] = {
265824,
},
["Herborismo de Cataclysm"] = {
265826,
},
["Herborismo de Pandária"] = {
265828,
},
["Herborismo de Draenor"] = {
265830,
},
["Herborismo de Legion"] = {
265832,
},
["Herborismo de Zandalar"] = {
265836,
},
["Mineração de Terralém"] = {
265840,
},
["Mineração de Nortúndria"] = {
265842,
},
["Mineração de Cataclysm"] = {
265844,
},
["Mineração de Pandária"] = {
265846,
},
["Mineração de Draenor"] = {
265848,
},
["Mineração de Legion"] = {
265850,
},
["Mineração de Zandalar"] = {
265854,
},
["Esfolamento de Terralém"] = {
265858,
},
["Esfolamento de Nortúndria"] = {
265860,
},
["Esfolamento de Cataclysm"] = {
265862,
},
["Esfolamento de Pandária"] = {
265864,
},
["Esfolamento de Draenor"] = {
265866,
},
["Esfolamento de Legion"] = {
265868,
},
["Esfolamento de Zandalar"] = {
265872,
},
["Generic - Spawn Alpha (10%)"] = {
265873,
},
["Potencializar Capitão"] = {
265874,
},
["Spy Transform"] = {
265875,
},
["Zeth'jir Cannon Aura"] = {
265890,
},
["Escornado Até a Morte"] = {
265891,
},
["Korthek Finale Scene (DNT)"] = {
265894,
},
["Blood Stain Credit"] = {
265897,
},
["Instantly Despawn Personal Phase (DNT)"] = {
265899,
},
["Amarrar"] = {
265901,
265994,
267300,
267302,
268629,
268643,
268645,
1249333,
},
["Teleport for Korthek Scene (DNT)"] = {
265902,
},
["Tabuleiro"] = {
265904,
269221,
273850,
},
["Emote to Player: Stand var 1"] = {
265907,
},
["Acumular Carga"] = {
265912,
},
["Client Scene: Exposing Ashvane"] = {
265916,
},
["Client Scene Complete/Cancel"] = {
265917,
},
["Chamado de Lucre"] = {
265923,
},
["Estandarte Vulperino"] = {
265929,
},
["Lanterna Coberta"] = {
265934,
},
["Oferecer Peixe"] = {
265936,
},
["9.0 Blacksmithing - Crafted Reagent 05"] = {
265938,
},
["9.0 Blacksmithing - Crafted Reagent 06"] = {
265939,
},
["Credit - Flowers Placed"] = {
265944,
},
["Ping Hatchling"] = {
265947,
},
["Denticulado"] = {
265948,
},
["Dentes Serrilhados de Demossauro"] = {
265950,
},
["Credit - Speak to Lord Waycrest"] = {
265951,
},
["Toque de Ouro"] = {
265953,
},
["Ping Roarke on Quest Accept"] = {
265955,
},
["Do Lado de Fora"] = {
265960,
},
["Cosmetic - Attack2H (Target CombatWound - Emote)"] = {
265961,
},
["Nível de Energia"] = {
265970,
265971,
265972,
366484,
},
["Indução"] = {
1291817,
1309525,
},
["Pináculo Elétrico"] = {
265977,
265979,
265986,
265988,
265990,
274006,
1290378,
1291597,
1291618,
1309413,
1309426,
1309488,
1309491,
},
["Núcleo de Energia"] = {
265989,
313104,
313106,
313107,
},
["Esplendor"] = {
370425,
},
["Absorbing Lifeforce (DNT)"] = {
265993,
},
["Gerar Vermes"] = {
265997,
266003,
278437,
278438,
},
["Azerite Test Missile Chest"] = {
266007,
},
["Vasculhando..."] = {
266014,
},
["Chafariz"] = {
266017,
},
["Centelha Caótica"] = {
266022,
},
["Explosão de Visgo"] = {
266023,
321210,
},
["Cheiro Repugnante"] = {
266033,
},
["Hanging Corpse Visual"] = {
266038,
},
["Erupção de Esgoto"] = {
266043,
},
["Hanging Corpse Rope Visual"] = {
266051,
},
["Grito de Tartaruga"] = {
266052,
},
["Decaying Corpse Visual"] = {
266057,
266084,
},
["Charged Bolt Protection Aura"] = {
266060,
},
["Reset Ping"] = {
266062,
266138,
280243,
319442,
},
["Colocar Peixe"] = {
266075,
},
["Credit - Lady Waycrest Found"] = {
266085,
},
["Segurando uma Caveira"] = {
266088,
},
["Gerar Vermes Carniceiros"] = {
266090,
},
["Current Eat Target Tracker"] = {
266092,
},
["Jump Nearby Random"] = {
266093,
},
["Add 700 Rep"] = {
266094,
},
["Mandar Atacantes se Dispersarem"] = {
266096,
},
["Destruir Carga Fumegante"] = {
266098,
},
["Ping Barricade Guard"] = {
266100,
},
["Dormindo na Rede"] = {
266101,
},
["Taxi to the Golden Throne"] = {
266110,
},
["Coleta de Arma"] = {
266111,
},
["Bolhinhas de Sabão"] = {
266112,
},
["Whispering Horror Spawn Cosmetics"] = {
266113,
},
["Cuspe de Pedra"] = {
266114,
266965,
},
["Tocha Quentíssima"] = {
266117,
},
["Barreira de Vórtice"] = {
266119,
266290,
266292,
},
["Credit - Assassin Boss Killed"] = {
266131,
},
["Cuidar do Ovo"] = {
266133,
},
["Cosmetic - Goblin with a Flamethrower"] = {
266140,
},
["Trovador Beligerante"] = {
266143,
},
["Rope Channel (current target, Chest caster, base target)"] = {
266148,
},
["Azerite Test Missile Bar"] = {
266149,
},
["Feixe Assombrado"] = {
266150,
},
["Poder Eriçado"] = {
266163,
279634,
281853,
282474,
284517,
284518,
},
["Limpando Neve"] = {
266169,
},
["Clone Player Appearance"] = {
266179,
},
["Essência Medonha"] = {
272829,
},
["Projéteis de Fogo Cruzado"] = {
266182,
284270,
},
["Fogo Alquímico"] = {
266188,
266198,
266211,
},
["Aura de Proteção Contra Projéteis de Fogo Cruzado"] = {
266193,
},
["Rope Channel (current target, Chest caster, Chest target)"] = {
266195,
},
["Rope Aura (current target, Chest caster, Chest target)"] = {
266197,
},
["Evocar Pipa"] = {
266200,
267038,
},
["AI Cast - Vorrik Release"] = {
266202,
},
["Kul Tiras: Tiragarde Sound; Region: Prison - Sodden Depths - Bloody Explosion Breath"] = {
266205,
},
["Machados Rodopiantes"] = {
266206,
1300768,
1301560,
},
["Evocar Infante"] = {
266212,
},
["Fornecer Fogo Alquímico"] = {
266214,
266217,
266219,
},
["Limpar Tudo"] = {
266215,
266218,
266272,
266274,
267092,
267095,
267097,
267098,
267100,
267145,
267146,
277171,
},
["Ping Juvie"] = {
266221,
},
["Positive Ping"] = {
266222,
267086,
},
["Avatar de Sethraliss"] = {
266223,
1301347,
1302942,
},
["Teleportar de Volta ao Abrigo"] = {
266224,
267094,
},
["Guilda dos Duelistas"] = {
266226,
266236,
266239,
266242,
266243,
272354,
272410,
273180,
273386,
273777,
},
["Area Trigger Visual - Positive 1"] = {
266227,
},
["Area Trigger Visual - Positive 2"] = {
266228,
},
["Machado Decepante"] = {
266231,
},
["Revés Debilitante"] = {
266237,
266240,
266241,
},
["Remexer Tumba"] = {
266244,
266247,
266250,
266251,
},
["Completion Ping"] = {
266246,
266254,
267173,
272583,
},
["Energização Periódica"] = {
266255,
415092,
},
["Evocar Escravizador Tocado Pela Morte"] = {
266258,
266260,
266264,
266266,
},
["Confiança Abalada"] = {
266259,
},
["Turbulência"] = {
266261,
},
["Negative Area Trigger Visual"] = {
266262,
},
["Drust King Portal Visual"] = {
266263,
},
["Ping Pterro"] = {
266268,
266270,
267088,
267091,
},
["Limpeza de Estimulador de Fazenda"] = {
266271,
},
["Friendly Unit Monitor"] = {
266282,
},
["Investida de Teia"] = {
266287,
266289,
266293,
},
["Fim do Guardião"] = {
266294,
},
["Cosmetic - Goblin Supply Pile"] = {
266295,
},
["Voltar ao início"] = {
266296,
266297,
267113,
267114,
},
["Abandono de Surpresa de Saurídeo"] = {
266303,
},
["Tell Cleardawn and Webb to Move to Ashton"] = {
266305,
},
["Warn Players of Alchemical Fire"] = {
266307,
},
["Alma Esgotada"] = {
266316,
},
["Restringir"] = {
266319,
334533,
},
["Tocado pela Morte"] = {
266453,
},
["Arremessando Chamas"] = {
266455,
},
["Acquire Alchemist Phase Exclusion Aura"] = {
266456,
},
["Acquire Alchemist Phase Exclusion Aura Cancel"] = {
266458,
},
["Absorção de Azerita"] = {
266461,
267655,
284977,
284979,
},
["Ping Sezahjin"] = {
266462,
},
["Batida de Canhão"] = {
266464,
},
["Evocar Crescimento Ósseo"] = {
266468,
},
["Lente da Morte"] = {
266474,
266478,
266482,
266485,
266489,
},
["Evocar Multidão"] = {
266476,
266477,
365530,
365532,
365533,
365534,
365535,
365536,
365537,
},
["Evocar Habilidade de Enxame"] = {
266481,
},
["Roubar Chapéu de Mestre-cuca"] = {
266484,
},
["Infusão: Batalha"] = {
266486,
},
["Explain to Ashton Credit"] = {
266487,
},
["Essência da Tempestade"] = {
266491,
293271,
293280,
293283,
293284,
293285,
293295,
293297,
293366,
},
["Ashton spoken to Credit"] = {
266492,
},
["Pisadão"] = {
266495,
},
["Wisp Visual"] = {
266497,
},
["Estilhaço de Alma Potencializado"] = {
266504,
},
["Redefinir Estilhaço de Alma"] = {
266507,
},
["Controlador Para-raios"] = {
266513,
},
["Ataque Coordenado"] = {
266779,
360969,
361735,
369875,
377572,
1249769,
1249986,
1249989,
},
["Spawn Silithid Warrior"] = {
266913,
},
["Evocar Corcel Proudmore"] = {
266914,
},
["Saurid Surprise Wrap Up"] = {
266915,
266916,
},
["Doug Test - Rep Bar"] = {
266919,
},
["Nascido na Selva"] = {
341451,
},
["Montaria Adolescente"] = {
266922,
},
["Incapaz de Marcar Ben'jin"] = {
266928,
},
["Totem Tell Player To Create Area Trigger"] = {
266930,
},
["Epa!"] = {
266931,
},
["Glóbulos de Azerita"] = {
279955,
},
["Farejado!"] = {
266938,
},
["Sai da Frente"] = {
266939,
266940,
266941,
266951,
267494,
404677,
404679,
404685,
},
["Paramentos dos Dentenegro"] = {
266950,
},
["Paramentos dos Ratos de Porão"] = {
266952,
},
["Carregando Criminoso"] = {
266955,
},
["Tell Cleardawn to go back to Mayor"] = {
266956,
},
["Blood Gate Cinematic"] = {
266958,
266959,
},
["Making Alchemical Fire Failed: Jumping"] = {
266960,
},
["Saurid Quest Invisibility 1"] = {
266961,
},
["Imbuído na Tempestade"] = {
266980,
},
["Puxando Corda"] = {
266984,
421505,
421507,
421514,
421517,
421518,
421537,
421538,
1247034,
},
["Coletar Água"] = {
266986,
431693,
},
["Estátua Tombada"] = {
266997,
},
["Feixe de Estátua"] = {
266990,
},
["Reverse Cast Statue Beam"] = {
266991,
},
["Brawl Intro Conversation"] = {
266995,
281338,
},
["Impacto de Punho"] = {
267000,
267001,
},
["Lâmina da Fissura"] = {
267005,
},
["Cosmetic - SitGround and Cry Breakable"] = {
267006,
},
["Cry (Upper Body) Breakable Effect"] = {
267007,
},
["Cavalo Lento"] = {
267011,
},
["Impacto de Estátua"] = {
267012,
},
["Feign Death With Reverse Death AnimKit After"] = {
267016,
},
["Event - Treadward Appears"] = {
267017,
268000,
},
["Enforcavinhas"] = {
267024,
267039,
},
["Armadilha de Animal"] = {
267025,
267042,
},
["Flor Gigante"] = {
267026,
267043,
},
["Lanterna Reluzente"] = {
267028,
267044,
},
["Semente Brilhante"] = {
267029,
267040,
},
["Caixote Pesado"] = {
267030,
267041,
286791,
},
["Estripado"] = {
267032,
},
["Expectorar"] = {
267035,
},
["Porta Batida"] = {
267036,
267073,
267074,
267075,
267076,
267078,
267679,
267681,
},
["Evocar Adolescente"] = {
267046,
},
["Sabres Sombrios"] = {
270565,
},
["Shadowy Sabers - Visual"] = {
267056,
},
["Void Creature - Whirlwind - Area Trigger"] = {
267061,
},
["Failure: Aura Removal Delay"] = {
267062,
},
["Failure: Aura Cancellation"] = {
267063,
},
["Heart of Azeroth Scene (DNT)"] = {
267070,
268798,
},
["Praga de G'huun"] = {
267080,
267103,
},
["Ir para Arena"] = {
267082,
},
["Minigame Failure Visual"] = {
267084,
},
["Ping Sub"] = {
267093,
},
["Ping Vulpera Boss Fight Allies - End Fight"] = {
267106,
},
["Poder Restaurado"] = {
267107,
},
["Criar Guarnição: Zandalar"] = {
267109,
},
["Combustão Súbita"] = {
267115,
},
["Passos"] = {
267119,
},
["Mais Perto"] = {
267128,
},
["Segurar Martelo"] = {
267132,
279952,
1265374,
1312024,
},
["Chutar Garrafa"] = {
267135,
},
["Evocar Mecanostruz"] = {
267136,
},
["Evocar Pterrordax de Montaria"] = {
267142,
},
["Evocar Raal e Ata"] = {
267143,
},
["Aura de Raal"] = {
267147,
267148,
267149,
},
["Desertor Encontrado"] = {
267150,
},
["Mortubarão"] = {
267174,
},
["Reação de Criança Tortollana"] = {
267175,
},
["SCS - SQL"] = {
267176,
},
["Pôr Incenso"] = {
267184,
355202,
400696,
},
["Projétil de Borrifo de Moeda"] = {
267185,
},
["Ira do Tigre"] = {
267188,
267254,
},
["Feixe Cosmético de Evocar Lançador de Anub'ar"] = {
267191,
},
["Spawn Nerubian Caster"] = {
267192,
278194,
278196,
},
["Bandagem de Linho Borrifado pela Maré"] = {
267201,
},
["Bandagem do Mar Profundo"] = {
267202,
},
["Bombardeiros de Bile de Flagelo"] = {
267211,
267212,
282248,
},
["Almas Sacrificadas"] = {
267214,
272591,
},
["Consumição Demoníaca"] = {
267215,
267971,
267972,
},
["Validate Isle 1 Complete"] = {
267219,
},
["Kneel/Use Standing Channel"] = {
267221,
},
["Encanto Relaxante"] = {
267225,
},
["N'Zoth Stalker Transform"] = {
267236,
},
["N'Zoth Ability Stalker Transform"] = {
267238,
},
["Pegar Pergaminho"] = {
267240,
},
["8.0 Carry Planks"] = {
267243,
},
["Zandalar Forever - Closing Scene"] = {
267245,
267247,
283883,
289366,
},
["Despawn Silithid Warrior"] = {
267249,
},
["Bombardeio de Aeronau"] = {
267250,
267289,
267378,
},
["Jogar Azerita"] = {
267252,
},
["Segurar Espólios"] = {
267263,
},
["Largar Espólios"] = {
267265,
},
["Kua'fon"] = {
301841,
},
["Carroça de Obstáculo"] = {
267281,
281615,
},
["Evocar Demossauro"] = {
267282,
},
["Obstáculo Atingido"] = {
267286,
},
["Teleporte Para Início"] = {
267294,
342669,
},
["FTB"] = {
267297,
},
["Retorno da Frota"] = {
267298,
},
["Tábua de Obstáculo"] = {
267307,
},
["Poder do Caos"] = {
267312,
413106,
},
["Maestria: Julgamento do Grão-Lorde"] = {
267316,
},
["Nazmir Template Fix"] = {
267317,
},
["Barcaça Kultirena"] = {
267320,
},
["Pilha de Lenha de Obstáculo"] = {
267323,
},
["Dados da Sorte do Arlão"] = {
267337,
},
["Cancelar Pergaminho de Combustão"] = {
267338,
},
["Disparo de Priscilla"] = {
267339,
},
["Baluarte de Vorrik"] = {
267347,
},
["Goró dos Ratos de Porão"] = {
267351,
281357,
},
["Barril de Obstáculo"] = {
267355,
281617,
},
["Farristas Ratos de Porão"] = {
267358,
},
["Garras da Cidade Submersa"] = {
267425,
267442,
267542,
274556,
278209,
},
["Recarga de Vorrik"] = {
267361,
},
["Comunhão Velada"] = {
267362,
},
["[NOT USED] Lightning Orb Collector"] = {
267366,
},
["Silêncio dos Loa"] = {
267369,
},
["Abraço da Floresta"] = {
267374,
},
["Mel Grudento"] = {
267379,
438980,
438997,
439003,
439005,
},
["Imagem de Lorde Trovamare"] = {
267384,
},
["Interagir (Evocar Crolusco de Korthek)"] = {
267386,
},
["Segurar Caneco de Mendigo"] = {
267387,
},
["Witch Doctor Summon Visual"] = {
267388,
},
["Hora de Lutar!"] = {
267389,
},
["Headhunter Summon Visual"] = {
267394,
},
["Berserker Summon Visual"] = {
267395,
},
["Cosmetic Pistol"] = {
267396,
},
["Pavise (DNT)"] = {
267400,
},
["Highlander (DNT)"] = {
267401,
},
["AOE Knockback + Eject All Passengers"] = {
267403,
},
["Haymaker  (DNT)"] = {
267405,
},
["AOE Knockback"] = {
267411,
279950,
},
["Cosmetic Missile Transform"] = {
267413,
},
["Teleportar Alvo Até Si"] = {
267414,
267415,
319517,
},
["Kill Credit to Tap List"] = {
267416,
},
["Carrinho de Mão com Repolhos"] = {
267417,
281626,
},
["Kill Credit AOE"] = {
267420,
},
["Evocar Ben'jin de Projeção de Jangalar"] = {
267421,
},
["Boss 1 Assist"] = {
267422,
},
["Cradle Baby"] = {
267424,
},
["Cradle Cat"] = {
267426,
},
["Cradle Basket"] = {
267429,
},
["Canalização de Brutossauro"] = {
267431,
},
["Ativar Mecanoide"] = {
267433,
1213893,
},
["Send Witches on their way"] = {
267436,
},
["Boss 2 Assist"] = {
267437,
},
["Evocar Maka'fon de Projeção de Jangalar"] = {
267440,
269497,
},
["Machado Serrilhado"] = {
267441,
407120,
456653,
},
["Waycrest Manor - Horde Intro RP"] = {
267446,
},
["JKL - Grow"] = {
267450,
},
["Ride Battle Krolusk - Player (Reverse Cast)"] = {
267451,
},
["Waycrest Manor - Alliance Intro RP Part 01"] = {
267460,
},
["Morte por Eletrocução"] = {
267463,
},
["Waycrest Manor - Alliance Intro RP Part 02"] = {
267469,
},
["Fagulhas Soltas"] = {
267473,
267493,
268598,
271297,
273233,
273235,
273240,
274564,
274568,
281428,
},
["Summon Debris Pile (PH)"] = {
267475,
},
["X Marca o Local"] = {
267481,
333403,
},
["Destruction FX"] = {
267485,
},
["Berserker Assist Teleport"] = {
267491,
},
["Impacto de Hidromel"] = {
267507,
},
["Direcionando"] = {
267497,
324798,
324800,
},
["Cancel Elemental Aura"] = {
267502,
},
["Dar Arma"] = {
267503,
267577,
329920,
},
["Mil Bocarras"] = {
267509,
},
["Waycrest Manor - First Boss Defeated (Alliance)"] = {
267510,
},
["Waycrest Manor - First Boss Defeated (Horde)"] = {
267512,
},
["Waycrest Manor - Second Boss Defeated (Alliance)"] = {
267514,
},
["Waycrest Manor - Second Boss Defeated (Horde)"] = {
267516,
},
["Waycrest Manor - Third Boss Defeated (Alliance)"] = {
267518,
},
["Teleporte de Ajuda de Mandingueiro"] = {
267519,
273050,
},
["Waycrest Manor - Third Boss Defeated (Both)"] = {
267520,
},
["Surto Cortante"] = {
267522,
267523,
},
["A Cidade Submersa"] = {
267524,
267525,
},
["Cosmetic - WABound01 (With Shackles) Breakable"] = {
267527,
462839,
},
["Aplicar Carga"] = {
267529,
},
["Redemoinho de Lâminas"] = {
267531,
272377,
},
["Estupefato"] = {
267534,
},
["Korthek's Lightning Aura"] = {
267536,
},
["Verificar Andamento"] = {
267538,
},
["Kill Credit to Player"] = {
267539,
267540,
275739,
275750,
278461,
327938,
327939,
340862,
345221,
1242144,
1242145,
},
["Kul Tiran Cannon Visual"] = {
267541,
},
["Upa, Cavalinho!"] = {
267546,
},
["Dinheiro Insuficiente"] = {
267547,
},
["Rastro do Leviatã"] = {
267548,
},
["Presença Divina Perturbadora"] = {
267552,
268275,
},
["Frenesi de Pólen"] = {
267553,
},
["_JKL - Item Enchantment Test"] = {
267554,
},
["_JKL - Item Enchantment Test - Enchantment A"] = {
267555,
},
["Acampamento de Socorristas"] = {
267563,
},
["Mago Gnomo"] = {
267564,
},
["Balas de Canhão"] = {
267565,
},
["Shredder Credit"] = {
267566,
},
["Waycrest Manor - Waycrests Defeated (Horde)"] = {
267595,
267609,
},
["Waycrest Manor - Waycrests Defeated (Alliance)"] = {
267597,
},
["Sucesso de Conquista"] = {
267613,
270325,
1276229,
},
["Galho do Fortalecimento"] = {
267614,
},
["Teleporte: Silithus"] = {
269799,
453374,
},
["AI Cast - Destroy Suppression Gate"] = {
267623,
},
["Destruir Portão de Supressão"] = {
267624,
},
["Marca de Cinzas"] = {
267627,
},
["Mansão Capelo - Aproximação de Gorak Tul"] = {
267628,
},
["Missões Mundiais de Magni"] = {
267630,
},
["Kill Credit: Iron"] = {
267632,
275921,
},
["Introdução de Nazmir Concluída"] = {
267635,
},
["Ritual da Tempestade"] = {
267644,
},
["Portal das Sombras - Visual"] = {
267638,
},
["Projéteis de Órgão"] = {
267643,
267646,
},
["Absorvendo Azerita"] = {
267647,
268335,
269702,
269704,
277418,
284236,
},
["Scarpa Entra na Luta"] = {
267651,
267652,
},
["Grix Trabalhando na Forja"] = {
267653,
},
["Grix Trabalhando na Bigorna"] = {
267658,
281608,
},
["Chamando Peão"] = {
267661,
},
["Depósitos de Ferro"] = {
267662,
},
["Investida de Scarpa"] = {
267668,
267670,
},
["Transformar Projétil Cosmético"] = {
267669,
},
["Ventos da Guerra"] = {
269214,
270675,
},
["Correção de Modelo de Nazmir"] = {
267673,
},
["Garras de Espinhos"] = {
267676,
},
["Brumas Cegantes"] = {
267682,
},
["Veios de Azerita"] = {
270673,
270674,
283311,
},
["Fim da Conversa de Perseguição"] = {
267689,
},
["Cabeça Falante de Priscilla 1"] = {
267691,
},
["Cabeça Falante de Priscilla 2"] = {
267692,
},
["Cabeça Falante de Priscilla 3"] = {
267693,
},
["Waycrest Manor - Lady Waycrest Approach Conversation"] = {
267694,
},
["Carregar Balas de Canhão"] = {
267695,
273601,
275815,
},
["Waycrest Manor - Gorak Tul Defeated"] = {
267696,
},
["Área da Coleira de Arena - Gatilho 100 m / 80 m"] = {
267699,
},
["Atrelar Proteção"] = {
267701,
},
["Crédito de Clâncio"] = {
267703,
},
["Crédito de Fixi"] = {
267704,
},
["Crédito de Ambrósio"] = {
267705,
},
["Crédito de Claus"] = {
267706,
},
["Abrir Caixão"] = {
267758,
271290,
1316958,
1316960,
},
["Mácula"] = {
267759,
},
["Alerta de Proteção Contra Longo Alcance"] = {
267760,
},
["Machado Medonho"] = {
267762,
},
["Ensinar Nodo de Transporte: Balsa - Estação Leste"] = {
267765,
},
["Cosmético Básico de Caos Salobre"] = {
267766,
},
["Reservas de Ferro"] = {
267773,
282551,
},
["Área da Coleira de Arena - Gatilho 70 m / 50 m"] = {
267779,
},
["Projétil de Aceleração Arcana"] = {
267780,
},
["Xun Xun Question Credit"] = {
267781,
},
["Repleto de Essência"] = {
267784,
281186,
},
["Disparo Terrível"] = {
267786,
},
["Corrupção de Azerita"] = {
267788,
267921,
268351,
271960,
272044,
272174,
275981,
276067,
},
["Barco a Remo Kultireno"] = {
267794,
270468,
271202,
277551,
},
["Bot AI Regroup Advert"] = {
267808,
},
["Cosmetic Dark Etching"] = {
267811,
267812,
},
["Hospedeiro de Sangue"] = {
268099,
268103,
},
["Ocupante da 1ª Sala"] = {
267814,
},
["Propósito Sombrio"] = {
268074,
269507,
},
["Ocupante da 2ª Sala"] = {
267817,
},
["Ocupante da 3ª Sala"] = {
267819,
},
["Canção de Nahjeen"] = {
267822,
},
["Ferida Azerítica"] = {
285629,
},
["Cosmetic - WAHang01 (With Shackles) Breakable"] = {
267827,
},
["Garrafa de Zauljin"] = {
267828,
},
["Definir Mapa da Pedra-chave: Bosque Corenegro"] = {
1237297,
},
["Repulsão da Caverna"] = {
267837,
},
["Marcar Como Mau"] = {
267843,
},
["Capacete Resgatado"] = {
267876,
},
["Atador de Feridas"] = {
270677,
},
["Recomposição Concentrada"] = {
272258,
372355,
},
["Salvador"] = {
270679,
},
["Calafrio Revigorante"] = {
272275,
},
["Recuperação Efêmera"] = {
272570,
272572,
289362,
},
["Proteção de Rapidez"] = {
267902,
},
["Presságios Abençoados"] = {
271818,
},
["Ping Bilgewater"] = {
267893,
},
["Cutilada Impediente"] = {
267899,
},
["Dynamite Trigger"] = {
267900,
},
["Bênção de Ladoférreo"] = {
267901,
},
["Proteção de Reforço"] = {
267903,
},
["Zombie Appear (DNT)"] = {
267906,
267908,
267909,
267910,
},
["Coração de Azeroth"] = {
271170,
271184,
271378,
275824,
275825,
275828,
277282,
277286,
277336,
277384,
280027,
283189,
285628,
285630,
285649,
285651,
285657,
292125,
292126,
292136,
295053,
296709,
302869,
305260,
305270,
311981,
471443,
1264161,
1264163,
},
["Guardião Eterno"] = {
269351,
269361,
},
["Pergaminho Couraçado"] = {
267925,
},
["Alpha Flagging Area Trigger Script"] = {
267927,
},
["Cajado"] = {
267928,
},
["Partida da Balsa"] = {
267932,
},
["Cosmetic Lord Waycrest Knockdown"] = {
267937,
},
["Ping Miranda"] = {
267939,
},
["Urok Dreadtick Burst (DNT)"] = {
267940,
},
["Reativar Defesas"] = {
267957,
},
["Próximo Túnel de Vento: Leste"] = {
267967,
},
["Próximo Túnel de Vento: Oeste"] = {
267968,
},
["Essência Interligada"] = {
267979,
},
["Reservas de Ferro - Pode Coletar"] = {
268026,
},
["Abandona Krag'wa, o Terrível."] = {
268032,
},
["Cestinha de Berço"] = {
268034,
268057,
268058,
268060,
268083,
},
["Almas Ardentes"] = {
268045,
268047,
},
["Teleporte para Nazmir"] = {
268064,
274186,
},
["Cancel Summons (DNT)"] = {
268066,
284562,
284607,
287445,
287452,
},
["Tell Cesi to Move into Cove"] = {
268073,
},
["Aura de Apatia"] = {
268077,
268080,
},
["Expurgo Purificante"] = {
268089,
269051,
279200,
},
["Comungar"] = {
268094,
424689,
424696,
424748,
424749,
424884,
424885,
427386,
427396,
430931,
},
["Erro - Excesso de Ferro"] = {
268096,
},
["Erro - Sem Ferro para Coletar"] = {
268101,
},
["Força Minguante"] = {
268140,
268144,
},
["Cleanup Rope Cannnon"] = {
268153,
},
["Carry Treasure Chest (Zandalari, Iron)"] = {
268158,
},
["Amarrar Canhão"] = {
268167,
},
["Tormento Ritualístico"] = {
268170,
268672,
},
["Ritual Atormentador"] = {
268171,
268673,
},
["Carry Gold Nugget (Large)"] = {
268172,
},
["Aniquilador do Caos"] = {
268175,
},
["Carry Statue (Mogu Golden)"] = {
268179,
},
["Ritual do Vento"] = {
268195,
274440,
297981,
298006,
},
["Chocar Ovos Verdes"] = {
268199,
},
["Chocar Ovos Marrons"] = {
268200,
},
["Ler Pergaminhos"] = {
268205,
},
["Portal Macabro"] = {
268208,
},
["Testemunhar Visão do Passado"] = {
268369,
268371,
},
["Magia Paramosca"] = {
268613,
},
["General Trigger 'A\" (Self and Summons - 50 Yds)"] = {
268213,
},
["Rochadeia"] = {
268215,
},
["Escavar Areia"] = {
268225,
},
["Carry Treasure Chest (Zandalari, Gold)"] = {
268227,
},
["Revés Carmesim"] = {
268230,
},
["Registrando Local"] = {
268232,
},
["Morcego Mensageiro de Nazmani"] = {
268235,
268410,
},
["Tempestade Quebra-barco"] = {
268236,
},
["Imediato Jamboya"] = {
268241,
},
["Feixe Defensivo de Uldir"] = {
268245,
269827,
274921,
275228,
275441,
277717,
277742,
277961,
277973,
280436,
281412,
281642,
281644,
},
["Arena de Fora"] = {
268247,
268269,
},
["Summon Stalker that Pings Summoner"] = {
268249,
},
["Phase 1"] = {
268250,
},
["Phase 2"] = {
268251,
},
["O Grandão"] = {
268258,
268259,
275637,
406527,
406557,
406681,
406691,
},
["Evocar Cria de G'huun"] = {
268262,
268266,
268268,
271813,
},
["Wracking Bolt Ping"] = {
268272,
},
["Esmagamento Profundo"] = {
268279,
},
["Força da Pureza"] = {
268286,
},
["Recuperando Placas de Identificação"] = {
268295,
271936,
},
["Intendente da Mordida"] = {
268297,
},
["Start Wave Event"] = {
268302,
},
["Xô!"] = {
268303,
407808,
445247,
},
["Largando"] = {
268304,
},
["Cadência Dissonante"] = {
268306,
268307,
},
["Disfarce Cambiante"] = {
268312,
274305,
},
["Devoração de Raptor"] = {
268313,
},
["Voo do Besouro"] = {
268330,
268331,
268333,
268334,
},
["Cosmetic - WAHang01 (With Shackles + Chain) Breakable"] = {
268342,
},
["Retirada às Pressas"] = {
269036,
272418,
},
["Fita"] = {
268349,
},
["Fúria do Mar"] = {
268350,
},
["NLC Game Object Test"] = {
268360,
},
["Voando?"] = {
268372,
},
["Voar é Difícil"] = {
268374,
},
["Ping Dread Captain"] = {
268383,
},
["Abandon Quest: Out Like Flynn"] = {
268384,
},
["Resquícios Contagiosos"] = {
268385,
},
["Ativar Extrator"] = {
268389,
285835,
285853,
},
["Ataque Mental"] = {
296537,
},
["Reverse Cast Ride Vehicle, Seat 3"] = {
268396,
},
["Template Secondary Stat Proc"] = {
268399,
},
["Template Secondary Stat Buff"] = {
268400,
},
["Template Primary Stat Proc"] = {
268401,
},
["Template Primary Stat Buff"] = {
268402,
},
["Andar em Veículo de Desembarque"] = {
268407,
272323,
},
["Canhão Portátil de Disparo Encolhedor"] = {
268409,
},
["Disparo Encolhedor"] = {
268411,
},
["Evocar Taelia"] = {
268414,
268418,
269760,
271253,
272200,
363882,
363883,
363889,
363892,
},
["Canhão de Areia"] = {
268422,
},
["Veículo de Desembarque - Ejetar"] = {
268425,
},
["Vehicle - Switch to Seat 7"] = {
268426,
},
["Evocar Victoria"] = {
268430,
},
["Fortificação de Azerita"] = {
268435,
270658,
270659,
},
["Besta do Ataque da Tempestade"] = {
268436,
},
["Feição Impassível"] = {
268437,
270117,
270654,
},
["Vibrações Benéficas"] = {
268439,
},
["Range Check Prevention"] = {
268442,
},
["Salva Medonha"] = {
268928,
268933,
268944,
273557,
273558,
273660,
273661,
273662,
273663,
279568,
},
["Praga Duradoura"] = {
268450,
},
["Início da Leva 1"] = {
268451,
},
["Shrapnel Ping"] = {
268457,
272604,
},
["Sede de Aventura"] = {
268462,
},
["Sede de Tesouro"] = {
268464,
},
["Seta da Possessão"] = {
268465,
268470,
},
["Doido por um Goró"] = {
268468,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Loot - Boss 01"] = {
268471,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Prompt - Boss 01"] = {
268472,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Loot - Boss 02"] = {
268476,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Prompt - Boss 02"] = {
268477,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Loot - Boss 03"] = {
268478,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Prompt - Boss 03"] = {
268479,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Loot - Boss 04"] = {
268480,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Prompt - Boss 04"] = {
268481,
},
["Evocar Escoltados"] = {
268482,
},
["Jogar Tronco"] = {
268483,
},
["Usar Máscara"] = {
268485,
},
["Velho Mordosso"] = {
268490,
},
["Picareta"] = {
268499,
277865,
},
["Peçonha da Víbora"] = {
268501,
268552,
},
["Sininhos da Ventania"] = {
268518,
},
["Barganha por Poder"] = {
268519,
},
["Relíquia dos Criadores"] = {
268520,
},
["Intimidador Troll"] = {
268521,
},
["Alguim do Primevista"] = {
268522,
},
["Barreira de Som"] = {
268532,
314323,
314332,
314384,
},
["Necessidades Supridas"] = {
268534,
},
["Melhor do Show"] = {
268536,
},
["Exposição"] = {
268547,
},
["Pote de Mel Luminoso"] = {
268558,
},
["Contas de Oração de Rikal"] = {
268567,
},
["Impedir Fuga"] = {
268582,
},
["Informação de Interação"] = {
268585,
},
["Combo de Lâminas"] = {
268586,
268587,
268589,
268590,
268591,
269503,
1303205,
},
["Destino do Investida com Salto"] = {
268593,
},
["Passo Longo"] = {
268594,
270621,
270653,
},
["Baluarte das Massas"] = {
270655,
270656,
270657,
309366,
},
["Pelego de Azerita"] = {
268596,
270576,
270579,
},
["Velocidade Vampírica"] = {
268599,
269238,
269239,
270652,
434029,
},
["Autoconfiança"] = {
268600,
270660,
270661,
309352,
},
["Visão do Mestre"] = {
268602,
},
["Catalisador Goblínico"] = {
268607,
},
["Manipulador de Potência"] = {
268609,
},
["Veneno Presabílica"] = {
268611,
},
["Maldição do Bicho-do-sono"] = {
268612,
},
["Onda de Vodu"] = {
268616,
},
["Ferido Gravemente"] = {
268618,
},
["Frenesi de Dimetrodonte"] = {
268619,
},
["PH Verse Buff - Zuldazar"] = {
268622,
},
["Bomba de Fumaça do Ocupante da 1ª Sala"] = {
268625,
},
["Evocar Perfurador"] = {
268626,
},
["Rainha Vermelha - Quarto Um"] = {
268631,
284585,
},
["2nd Room Occupant Smoke Bomb"] = {
268634,
},
["3rd Room Occupant Smoke Bomb"] = {
268636,
},
["Red Queen - Room Two"] = {
268637,
},
["Red Queen - Room Three"] = {
268638,
284592,
},
["Não Passou na Verificação de Combate"] = {
268639,
},
["Verificação de Combate"] = {
268640,
},
["Lança-enxame de Ranishu"] = {
268642,
},
["Passou na Verificação de Combate"] = {
268644,
},
["Wave 2 Start"] = {
268646,
},
["Enxame de Ranishus"] = {
268647,
},
["Luz das Chamas"] = {
268648,
},
["Ira das Tempestades"] = {
268653,
268654,
268655,
268656,
268657,
268658,
268659,
268660,
268663,
268671,
270129,
270130,
270131,
276914,
276915,
276917,
},
["Queimar Canoa"] = {
268666,
},
["Portal do Além"] = {
268674,
268685,
},
["Wave 3 Start"] = {
268675,
},
["Vara de Pescar na Areia"] = {
268692,
},
["Revelação de Zul"] = {
268693,
268738,
},
["Evocar Ovelha Negra"] = {
268694,
},
["Alimentar Hiena"] = {
268695,
268802,
},
["Oferecer Petisco"] = {
268696,
354098,
},
["Cancel Summon: Black Sheep"] = {
268697,
},
["Gerar Pólvora"] = {
268698,
},
["Hub Tour Conversation 04"] = {
268699,
},
["Trigger Dive Bomb"] = {
268711,
},
["Bolsa de Bombas"] = {
268712,
},
["Andar no Barco de Jamboya"] = {
268716,
268881,
},
["NOT USED"] = {
272714,
276706,
319936,
319939,
323410,
325023,
327890,
327892,
327894,
330020,
330061,
330074,
333908,
339972,
340112,
438768,
460616,
},
["Barco de Jamboya"] = {
268720,
},
["Summon First Mate Jamboya Guardian"] = {
268731,
},
["Send Event - Pirates Swim to Boat"] = {
268733,
},
["Ataque da Horda"] = {
268750,
275098,
},
["Remover Victoria"] = {
268751,
},
["Conversation: Enter Harbormaster's Office"] = {
268759,
},
["Torrente Rodopiante"] = {
268779,
},
["Saltar do Navio"] = {
268770,
},
["Despawn Victoria & Taelia"] = {
268773,
},
["Munição Instável"] = {
268963,
268976,
268986,
268995,
},
["Armadura de Batalha Amani"] = {
268776,
},
["Retirando"] = {
268782,
},
["Ejetar Capitão do Navio"] = {
268784,
},
["Carregar Saco de Grãos"] = {
268799,
279563,
1232067,
},
["Conversation: First Dirt Pile Removed"] = {
268806,
},
["Mutação Instável"] = {
409876,
},
["Drustvar Dungeon WQ Controller"] = {
268814,
},
["Canalização de Azerita"] = {
268817,
},
["Aura Pavorosa"] = {
268819,
},
["Waycrest Manor - WQ Conversation 01 (Alliance)"] = {
268823,
},
["Waycrest Manor - WQ Conversation 02 (Alliance)"] = {
268824,
},
["Sopro Rejuvenescedor"] = {
268826,
268848,
269498,
},
["Waycrest Manor - WQ Conversation 03 (Alliance)"] = {
268827,
},
["Waycrest Manor - WQ Conversation 01 (Horde)"] = {
268829,
},
["Coletando Leite"] = {
276716,
},
["Waycrest Manor - WQ Conversation 02 (Horde)"] = {
268832,
},
["Conversation: Cyrus Scene"] = {
268834,
},
["Waycrest Manor - WQ Conversation 03 (Horde)"] = {
268835,
},
["Enfermidade Sombria"] = {
268837,
},
["Mochila de Dinamite"] = {
268838,
},
["Ordenhada"] = {
268840,
},
["Temp Phase Aura (DNT)"] = {
268841,
},
["Bode Errado!"] = {
268845,
},
["Lâmina do Eco"] = {
268846,
473261,
},
["Desaparecimento de Taelia"] = {
268847,
},
["Navegação Versátil"] = {
268854,
268855,
268856,
268878,
},
["Clone de Sangue Corrompido"] = {
268853,
268871,
268875,
279675,
279694,
},
["Asa Veloz"] = {
268857,
},
["Waycrest Manor - WQ Conversation 03 Outro (Horde)"] = {
268859,
},
["Waycrest Manor - WQ Conversation 03 Outro (Alliance)"] = {
268860,
},
["Visual Test Dummy"] = {
268862,
},
["Waycrest Manor - WQ Conversation 02 Outro (Horde)"] = {
268864,
},
["Waycrest Manor - WQ Conversation 02 Outro (Alliance)"] = {
268866,
},
["Interruptor"] = {
268867,
311809,
362860,
},
["Ping Jamboya Guardian"] = {
268868,
},
["Waycrest Manor - WQ Conversation 01 Outro (Horde)"] = {
268869,
},
["Waycrest Manor - WQ Conversation 01 Outro (Alliance)"] = {
268870,
},
["Bridge FX"] = {
268874,
},
["Ponte"] = {
268876,
},
["Jamboya's Treasure (On Boat)"] = {
268882,
},
["Tocando Flauta"] = {
268883,
268885,
333270,
409872,
},
["Rugido de Gelar Ossos"] = {
268886,
},
["Navegação Rápida"] = {
268887,
268888,
268893,
268895,
},
["Pacote de Marie Coletado"] = {
268889,
},
["Navegação Primorosa"] = {
268898,
268899,
268900,
268902,
},
["Navegação Mortal"] = {
268904,
268905,
268906,
268908,
},
["Navegação Impávida"] = {
268910,
268911,
268912,
268914,
},
["Evoca o Imediato Jamboya."] = {
268920,
274170,
},
["Pegar Tesouro"] = {
268929,
},
["Salto Estremecedor"] = {
268932,
268936,
392087,
392088,
435455,
435461,
435511,
435512,
435731,
435733,
435758,
435762,
1303323,
1303324,
1303325,
1303326,
1303327,
1303328,
},
["First Mate Jamboya Spawn - Treasure Check"] = {
268937,
},
["Quartermaster Tulmac Spawn - Treasure Check"] = {
268939,
},
["Jukanga the Snitch Spawn - Treasure Check"] = {
268941,
},
["Gunner Bosanya Spawn - Treasure Check"] = {
268943,
},
["Evocar Intendente Tulmac"] = {
268946,
274181,
},
["Defender Retaguarda"] = {
268947,
},
["Evocar Artilheiro Bosanya"] = {
268957,
},
["Evoca Jucanga, o Caguete."] = {
268961,
274183,
},
["Plantando sementes"] = {
268962,
398599,
},
["Rede de Linho Borrifado pela Maré"] = {
268982,
},
["Rede do Mar Profundo Enganchada"] = {
268983,
},
["Carry Gold Nugget (Large) - Anim Kit Upper Body"] = {
268968,
},
["Periódico do Totem Ceifador de Almas"] = {
268977,
269074,
},
["Totem Ceifador de Almas"] = {
269060,
269084,
},
["Sequência de Canhão"] = {
268981,
286326,
286387,
},
["Entrada do Acampamento Ventadoiro"] = {
268992,
},
["Esqueletos Juntam-se ao Vulpera"] = {
268997,
},
["Defender Lado Esquerdo"] = {
269000,
},
["Defender Lado Direito"] = {
269004,
},
["Controlando Canhão"] = {
269008,
},
["Evocar Carne"] = {
269013,
269018,
269019,
269020,
269024,
269025,
269026,
269027,
},
["Defend Active Aura"] = {
269016,
},
["Mel Cristalizado"] = {
269017,
},
["Despertar do Caos"] = {
269094,
269095,
294176,
294191,
294196,
},
["Borrifo de Geração de Raptor"] = {
269023,
},
["Aura Guardiã de Ciro"] = {
269028,
},
["Sai do Convés"] = {
269029,
},
["Aura Guardiã de Genn"] = {
269030,
},
["Reivindicando"] = {
269033,
269035,
274140,
276746,
276747,
412642,
1233250,
1294640,
},
[" Lança-enxame de Ranishu"] = {
269038,
},
["Clone do Jogador"] = {
269041,
269042,
361669,
},
["Concocção Experimental"] = {
269045,
376193,
},
["Arremesso Fulgurante"] = {
269047,
269048,
269052,
269061,
269070,
},
["Explosão de Areia"] = {
269049,
296432,
},
["Find Cyrus Objective Complete"] = {
269054,
},
["Visual de Antes da Luta de Dazar"] = {
269055,
},
["Forma de Sombra de Zul"] = {
269058,
},
["Jamboya's Treasure (On Land)"] = {
269059,
},
["Chave-mestra de Monelita"] = {
269064,
},
["Pergaminho de Desbloqueio"] = {
269063,
269065,
},
["Ira de Viq'Goth"] = {
269073,
277528,
277529,
277534,
},
["Zul->Dazar Shadow Channel"] = {
269077,
},
["Alistado"] = {
269083,
282559,
289954,
},
["Projétil de Açoite do Caos"] = {
269098,
},
["Bastão das Marés"] = {
269101,
269102,
269277,
269307,
276701,
278788,
},
["Quest Bang - Zone Choice Map"] = {
269105,
274053,
},
["Scouting Map - Choice Complete"] = {
269106,
},
["Orb of Corruption Soak Visual"] = {
269113,
269114,
269117,
},
["Cosmetic Missile Transform (Lady Waycrest)"] = {
269118,
},
["Cosmetic Beguiled"] = {
269121,
},
["Encantamento de Escudo de Plasma Miniaturizado - Cinto"] = {
269126,
},
["Cosmetic Beguiling Villager Channel"] = {
269128,
},
["Carga Acumulada"] = {
269129,
1215774,
},
["Dobramentes Antigo"] = {
269309,
},
["Bonebeak Egg Trigger"] = {
269141,
},
["Adam's Clone Test"] = {
269147,
},
["Chamado dos Caídos de Stromgarde"] = {
269148,
269152,
269161,
269165,
269166,
269167,
269171,
269173,
269280,
269283,
269284,
269285,
269286,
269287,
269288,
},
["Carregar Fardo de Feno"] = {
269149,
},
["Cosmetic - Lloyd with Leonard"] = {
269150,
},
["Cosmetic Witch Frog Usage"] = {
269151,
},
["Viajar para Vol'dun"] = {
269154,
273827,
},
["Poça Ígnea"] = {
269155,
269402,
},
["Amarrar Mina Marítima"] = {
269156,
},
["Estado de Reanimação de Zul"] = {
269157,
},
["Evocar Coelhinho de Deslizamento"] = {
269160,
},
["Invisible Channel Beam"] = {
269162,
},
["Cosmético - Decolagem de Gavião"] = {
269175,
},
["Enviar Ping a Ovos"] = {
269178,
},
["Efeito de Portal: Zuldazar"] = {
269181,
292890,
},
["Translocador Titânico"] = {
269183,
295439,
318381,
318384,
},
["Projetor de Horror Holográfico"] = {
269186,
},
["Client Scene: A Nation Divided"] = {
269191,
},
["Evocar Bruto"] = {
269197,
},
["Evocar Lança-machado"] = {
269198,
},
["Evocar Xamã"] = {
269199,
278964,
},
["Evocar Cavalga-lobo"] = {
269200,
},
["Criar Besouro"] = {
269202,
},
["Borrifador de Fogo"] = {
269206,
},
["Corte Cosmético"] = {
269213,
},
["Abandonar - 51170"] = {
269215,
},
["Fogueira para Cozinhar Cosmética"] = {
269216,
},
["Alimentar Rakataka"] = {
269219,
269223,
},
["Evocar Gallywix"] = {
269224,
},
["Salto da Caça"] = {
269230,
269231,
269232,
270500,
270502,
270503,
277802,
277804,
277805,
},
["Remando (Direita)"] = {
269236,
269240,
},
["Bastião da Integridade"] = {
269245,
},
["André Zaren"] = {
269263,
},
["Cancelar André Zaren"] = {
269264,
},
["Runa Vantus: Taloc"] = {
269268,
269276,
},
["Runa Vantus: M.A.D.R.E."] = {
269269,
269405,
},
["Runa Vantus: Zek'voz"] = {
269270,
269407,
},
["Runa Vantus: Devoradora Fétida"] = {
269271,
269408,
},
["Runa Vantus: Vectis"] = {
269272,
269409,
},
["Runa Vantus: Zul"] = {
269273,
269411,
},
["Runa Vantus: Mythrax"] = {
269274,
269412,
},
["Runa Vantus: G'huun"] = {
269275,
269413,
},
["Preso na Armadilha de Urso"] = {
269290,
},
["Faces de Sangue"] = {
269291,
269292,
},
["Cosmético - Armadilha Armada"] = {
269294,
},
["Evento Compartilhado"] = {
269296,
},
["Borrifo de Óleo"] = {
269304,
269306,
331140,
331143,
331158,
331159,
},
["Contaminante"] = {
269308,
270627,
},
["Adeus de Keula"] = {
269311,
},
["Impacto Final"] = {
269314,
},
["Cavalo"] = {
269316,
},
["Evocar Lobo de Montaria"] = {
269317,
},
["Coberto de Óleo"] = {
346523,
467848,
},
["Crédito de Missão Reserva de AdE"] = {
269326,
269327,
},
["Coletando Madeira Serrada"] = {
269331,
},
["Evocar Arvoroso"] = {
269333,
},
["Teste do Doug - Teste de Cena do Cliente"] = {
269337,
},
["Cancelar - Ajudante de Keula"] = {
269339,
},
["Tomar a Iniciativa"] = {
269343,
},
["Evocar Triciclo"] = {
269348,
},
["Evocar Todos"] = {
269350,
},
["Braseiro"] = {
269353,
},
["Aura Guardiã de Triciclo"] = {
269354,
},
["Aura Guardiã de Eitrigg"] = {
269356,
},
["Aura Guardiã de Gallywix"] = {
269358,
},
["Efeitos do Chão"] = {
269362,
269363,
},
["Banquete Podre Cosmético"] = {
269364,
},
["Devorar Banquete"] = {
269367,
},
["Malabarismo com Facas"] = {
269370,
},
["Banquete Envia Ping a Raal"] = {
269371,
},
["Cancelar Aura de Exclusão de Fase de Chefe Bruxa Morta"] = {
269374,
},
["Aura de Exclusão de Fase de Chefe Bruxa Morta"] = {
269375,
},
["Controlador de Padrão de Espetos"] = {
269377,
},
["Noite Longa"] = {
269379,
269380,
270611,
389781,
},
["Efeito de Criação de Ponte"] = {
269388,
},
["Carregando Banquete"] = {
269398,
},
["Servir Banquete"] = {
269400,
},
["Manning a Cannon"] = {
269403,
},
["Feast Ping Revelers"] = {
269404,
},
["Cleanup Event"] = {
269410,
},
["Sibilo de Vapor"] = {
269417,
},
["Manoplas de Placa do Combatente Honorável"] = {
269421,
},
["Botas de Placa do Combatente Honorável"] = {
269424,
},
["Redemoinho de Vácuo"] = {
269427,
},
["Fire Puddle - UNUSED"] = {
269428,
},
["Gryphon Ride Periodic Energize Trigger"] = {
269436,
},
["Gryphon Grip Periodic Controller Aura"] = {
269437,
},
["Gryphon Ride Grip Aura"] = {
269438,
},
["Afoguear"] = {
309983,
},
["Olho de Sethraliss"] = {
269443,
1225647,
1225650,
1225651,
},
["Grevas de Placa do Combatente Honorável"] = {
269444,
},
["Tranco de Grifo"] = {
269445,
},
["Cinta de Placa do Combatente Honorável"] = {
269448,
},
["Guarda-braços de Placa do Combatente Honorável"] = {
269451,
},
["Escudo do Combatente Honorável"] = {
269458,
},
["Alfanje do Combatente Honorável"] = {
269464,
},
["Quebra-deque do Combatente Honorável"] = {
269470,
},
["Estoque do Combatente Honorável"] = {
269476,
},
["Arma de Haste do Combatente Honorável"] = {
269479,
},
["Apanhador de Asinheira"] = {
269482,
277376,
277402,
277433,
278562,
},
["Lar"] = {
269483,
},
["Impulso Bruto"] = {
269491,
},
["Vítima da Teia da Selva Libertada"] = {
269499,
},
["Conversation and Summons"] = {
269500,
},
["Rato Volátil"] = {
269501,
},
["Botinas de Couro do Combatente Honorável"] = {
269516,
},
["Manoplas de Couro do Combatente Honorável"] = {
269519,
},
["Perneiras de Couro do Combatente Honorável"] = {
269522,
},
["Cinta de Couro do Combatente Honorável"] = {
269525,
},
["Guarda-braços de Couro do Combatente Honorável"] = {
269528,
},
["Botinas de Malha do Combatente Honorável"] = {
269531,
},
["Manoplas de Malha do Combatente Honorável"] = {
269534,
},
["Perneiras de Malha do Combatente Honorável"] = {
269537,
},
["Cinta de Malha do Combatente Honorável"] = {
269540,
},
["Guarda-braços de Malha do Combatente Honorável"] = {
269543,
},
["Arco do Combatente Honorável"] = {
269552,
},
["Tormento da Tormenta"] = {
269555,
},
["Agradecimento"] = {
269557,
},
["Magilinha Penosa"] = {
279184,
},
["Magilinha Discreta"] = {
269559,
279183,
},
["Braceletes da Sina"] = {
269561,
270649,
270650,
},
["Teleporte para Gorak Tul"] = {
269562,
},
["Explosão de Madeira (Menor)"] = {
269565,
},
["Caminho da Cura"] = {
269567,
},
["Graça do Golpeador"] = {
269570,
},
["Beber da Xícara Kultirena"] = {
269572,
281876,
},
["Teleporte para Sala do Órgão"] = {
269573,
},
["Abandon Q:51229"] = {
269574,
},
["Evocar Elementalista Ferro Negro"] = {
269575,
},
["Ninar Gato"] = {
269579,
},
["Içar âncoras!"] = {
269580,
},
["Kill Credit: Report to Anduin"] = {
269581,
},
["Placeholder: Vision of Sailor's Memory"] = {
269582,
},
["Evocar Goblin"] = {
269584,
},
["Pisar em Verme"] = {
269586,
269589,
274726,
274727,
},
["Peças de Reparo"] = {
269588,
269948,
},
["Clarão Meteórico"] = {
269594,
270647,
},
["Manto de Cetim do Combatente Honorável"] = {
269596,
},
["Botas de Cetim do Combatente Honorável"] = {
269599,
},
["Meias-luvas de Cetim do Combatente Honorável"] = {
269602,
},
["Calças de Cetim do Combatente Honorável"] = {
269605,
},
["Cinto de Cetim do Combatente Honorável"] = {
269608,
},
["Braçadeiras de Cetim do Combatente Honorável"] = {
269611,
},
["Redenção do Vento Abandonado"] = {
269614,
},
["Zul Summon Visual"] = {
269619,
269623,
},
["Pegar Cebola"] = {
269620,
},
["Cerveja Revigorante"] = {
270639,
},
["Impacto de Azerita"] = {
269630,
269631,
272032,
272033,
272736,
274734,
281441,
281451,
281458,
283211,
283362,
283384,
298207,
},
["Evocar Irmão Pique"] = {
269633,
272446,
},
["Âncora de Peso"] = {
269646,
},
["Mandar Claralvor e Uchoa Para a Floresta"] = {
269653,
},
["Biscoitos Fresquinhos"] = {
269654,
270676,
},
["Bomba Patogênica"] = {
269676,
},
["Rachar"] = {
270539,
348145,
353519,
443921,
451378,
1233984,
},
["Azerite - Poor Loot"] = {
269685,
},
["Player Force Cast - Azerite Poor Loot"] = {
269687,
270333,
},
["Azerite - Rare Loot"] = {
269694,
},
["Azerite - Poor Loot, Current Target"] = {
269695,
},
["Azerite - Uncommon Loot"] = {
269697,
},
["Alerta de Óleo"] = {
269699,
},
["Ping Golems"] = {
281046,
281047,
},
["Tempestade de Pedras"] = {
269706,
},
["Azerite - Common Loot, Current Target"] = {
269707,
},
["Pó \"Mágico\""] = {
269708,
},
["Azerite - Uncommon Loot, Current Target"] = {
269709,
},
["Azerite - Rare Loot, Current Target"] = {
269710,
},
["Santuário do Porão"] = {
269714,
},
["Cetro Mágico do Combatente Honorável"] = {
269715,
},
["PH Crit Buff - Zuldazar 2"] = {
269717,
},
["Abotocador do Combatente Honorável"] = {
269724,
},
["Destruidor de Tempestaço do Combatente Honorável"] = {
269727,
},
["Teleporte para Drustvar"] = {
269730,
},
["Cajado Intuitivo do Combatente Honorável"] = {
269734,
},
["Predador Alfa"] = {
269737,
},
["Event - Spawn Villagers"] = {
269738,
},
["Receptáculo Cinzelado do Combatente Honorável"] = {
269740,
},
["Evocar Abelhas!"] = {
269749,
},
["Aromatic Pollen - Dummy Kill Credit"] = {
269750,
},
["Agarre Oleoso"] = {
269758,
},
["Rajada Arrepiante"] = {
269763,
269764,
},
["Evocar Samuel Guilhem"] = {
269765,
272447,
},
["Escolta Armada"] = {
269772,
},
["Teleportar para Fora do Navio"] = {
269775,
281460,
},
["Energia de Jakamita"] = {
269783,
},
["Onda de Sangue"] = {
274040,
274050,
384361,
384362,
1225117,
1225146,
1225156,
1226527,
1254826,
},
["Olhar Perfurador de Almas"] = {
269797,
},
["Fogo Indômito Sem Recarga"] = {
269802,
},
["Phase 3"] = {
269803,
},
["No Wildfire Cooldown Proc Trigger"] = {
269804,
},
["Infecção Fúngica"] = {
269806,
269809,
269830,
427172,
442197,
454199,
},
["Sair da Fila de Lordaeron"] = {
269807,
},
["Wicker Army Client Scene Aura"] = {
269812,
},
["Cancel Grip Checker"] = {
269814,
},
["Vômito Periódico"] = {
269819,
},
["Player Force Cast - Azerite Poor Loot, Demon Creator"] = {
269820,
},
["Azerite - Poor Loot from Empowerment"] = {
269821,
},
["Conversation: Nisha's Bargain"] = {
269826,
},
["Teleporte: Thalyssra"] = {
269829,
276290,
},
["Cancelar Barra de Agarre"] = {
269835,
},
["Estoque Dardejante"] = {
269837,
},
["Missão do Biscoito Iniciada"] = {
269839,
},
["Segurar Biscoitos"] = {
269841,
},
["Ferro Temperado"] = {
269851,
},
["Bênção das Profundezas"] = {
269854,
1276572,
},
["Sucatear"] = {
269855,
269856,
},
["Scrap Helper (DO NOT DISPLAY)"] = {
269857,
},
["Harmonização com o Sucateiro"] = {
269858,
},
["Teleportar-se para Jaina"] = {
269865,
},
["Evocar Cão de Vime"] = {
269867,
},
["Cosmetic - Vulpera Mining"] = {
269870,
},
["Golpe Subjugante"] = {
269882,
274511,
},
["Poder Liberto de Zem'lan"] = {
269883,
},
["Agressividade Residual"] = {
269885,
},
["Tempo de Ebulição"] = {
269887,
},
["Soco Descontrolado"] = {
269890,
},
["Seletor de Lançamento de Esporos"] = {
269895,
},
["Vigor Embrionário"] = {
269896,
},
["Raízes Provedoras"] = {
269902,
},
["Uno com o Mar"] = {
269904,
271584,
},
["Zul Trash Event State"] = {
269905,
},
["Florescer Fúngico"] = {
287545,
287546,
287549,
317502,
320156,
320254,
415297,
415368,
415369,
1222473,
},
["Cogumelo em Decomposição"] = {
269909,
269913,
},
["Beber Leite Morno"] = {
269920,
270466,
},
["Defesa Vigilante"] = {
269928,
1257546,
},
["Desordem da MADRE"] = {
269929,
280982,
},
["Brennadam Square Phasing"] = {
269933,
},
["Chamatroz"] = {
269940,
},
["Peixe no Palito"] = {
269944,
},
["Ping Hartman"] = {
269946,
},
["Send General Trigger 90"] = {
269953,
270109,
},
["Hut A Credit"] = {
269959,
},
["Hut B Credit"] = {
269961,
},
["Hut D Credit"] = {
269963,
},
["Hut E Credit"] = {
269964,
},
["Poço do Desespero"] = {
269965,
},
["Prender Peças de Reparo"] = {
269974,
},
["Destroy Boat Ping"] = {
269982,
},
["Soltar Peças de Reparo"] = {
269983,
},
["Laser de Cianita Aumentador"] = {
269985,
269987,
269989,
269991,
269992,
},
["Agarrando Canhão"] = {
269993,
},
["Liberar Canhão"] = {
269995,
269997,
},
["Batida de Supressão"] = {
270002,
270003,
},
["Fixar Atenção em Kisha"] = {
270004,
},
["Barragem Defensiva"] = {
288753,
},
["Teleporte para Zuldazar"] = {
270014,
275049,
279510,
285575,
1321389,
},
["Redemoinhos de Poeira"] = {
270018,
},
["Inibidores Soltos"] = {
270016,
},
["Golpe Impingidor"] = {
270017,
},
["Witch FX"] = {
270027,
270401,
},
["Bater Tambor"] = {
270031,
270077,
270082,
270093,
270095,
270096,
270097,
270098,
270102,
270105,
270106,
270134,
},
["Trilha de Centelhas"] = {
270039,
1222936,
},
["Salto Atropelante"] = {
270040,
270043,
275374,
275375,
},
["Summon Spark Bunny"] = {
270041,
},
["Abandonar Missão: A corte da Grã-senhora Katherine"] = {
270046,
},
["Contagem de Canhão"] = {
270048,
},
["Evocar Abominação"] = {
270050,
308590,
308591,
308764,
308765,
308766,
308767,
308813,
308820,
312083,
314036,
315108,
318917,
319017,
319020,
338380,
339224,
339242,
339253,
339256,
339361,
340320,
340336,
340877,
342617,
342626,
342637,
342958,
342971,
342972,
342973,
342986,
343136,
343228,
343233,
343253,
343351,
343436,
343917,
345063,
345937,
347166,
347260,
347263,
347599,
385988,
},
["AI Cast - Give Shield"] = {
270055,
},
["Tem Escudo"] = {
270060,
},
["Lâminas Ocultas"] = {
270061,
270070,
280718,
},
["Kill Credit: Helmet Found"] = {
270072,
},
["Kill Credit: Banner Found"] = {
270074,
},
["Kill Credit: Shield Found"] = {
270076,
},
["Acordar em Tol Dagor"] = {
270081,
281057,
281332,
},
["Machados Entalhados"] = {
270084,
},
["Botão direito"] = {
270101,
},
["Cria de Esporo Putrefato"] = {
270104,
},
["Fixação do Esporo Putrefato"] = {
270107,
},
["Cosmetic - SitMed and Drink Breakable (Zandalari Bottle)"] = {
270114,
},
["Recarga do Sino dos Mortos"] = {
270115,
},
["Morte Apodrecida"] = {
270116,
},
["Acima da Média"] = {
270118,
},
["Vasculhar"] = {
270119,
428111,
430471,
432272,
444380,
460176,
464741,
468263,
469257,
473996,
473997,
1220866,
1243143,
1243147,
1243150,
1286603,
},
["Arranquem a Cabeça Deles!"] = {
270124,
},
["Revés Pesado"] = {
270132,
271448,
277295,
},
["Investida Sobrepujante"] = {
270137,
},
["Olho Treinado"] = {
270143,
},
["General PVP Damaged Aura"] = {
270144,
},
["Ping Raven"] = {
270147,
},
["Door FX"] = {
270154,
},
["Pilar de Alma"] = {
270158,
270159,
},
["The Siren's Call: Teleport 1"] = {
270164,
},
["Evocar Garoupa Voraz"] = {
270172,
},
["Impacto Umbrático"] = {
334917,
334918,
},
["O Chamado da Sirena: Reproduzir Cena"] = {
270175,
280060,
},
["Teleporte de Chegada de Magni"] = {
270180,
},
["Cem Golpes"] = {
270190,
270191,
},
["Portal Effect: Silithus"] = {
270192,
278490,
},
["Totem de Bolhas"] = {
297902,
},
["Braceletes Elementais"] = {
297713,
},
["Minipropulsor GG-118"] = {
270198,
296420,
296426,
},
["Medo de Rato"] = {
270211,
},
["No NPC Damage Below 75%"] = {
270214,
},
["No NPC Damage Below 50%"] = {
270216,
},
["No NPC Damage Below 25%"] = {
270217,
1299008,
},
["Dissolução de Sangue"] = {
270218,
281563,
},
["Jabe Duplo"] = {
270219,
270220,
},
["No NPC Damage Below 5%"] = {
270221,
281961,
},
["Sombras da Morte"] = {
270223,
},
["Assolador Sanguíneo"] = {
270225,
270321,
270326,
270337,
307521,
307523,
307526,
},
["Trigger Conversation Bunny"] = {
270226,
},
["Enviar Ping a Nisha"] = {
270228,
},
["Andar de Carroça"] = {
375603,
1235621,
},
["Comunicação de Magni"] = {
270230,
},
["Proteção Sórdida"] = {
298020,
},
["Dispensar Samuel Guilhem"] = {
270240,
},
["Dispensar Taelia"] = {
270242,
},
["Dispensar Irmão Pique"] = {
270243,
},
["Rasgassombra"] = {
270244,
},
["Pilotando uma Perfuratriz"] = {
270268,
},
["Subir a Bordo de Veículo"] = {
270271,
272961,
},
["Cosmético do Reposicionador de Vestuário Portátil"] = {
270274,
},
["Conversa: Amigos em Lugares Estranhos"] = {
270275,
},
["Feixe da Purificação"] = {
270284,
},
["Efeitos de Chão da Bruxa"] = {
270291,
},
["Apunhalado, Fantasmagórico"] = {
270294,
},
["Urubus Vorazes"] = {
270711,
},
["Interdimensional Companion Repository Cosmetic"] = {
270307,
},
["Evocar Urso Holográfico"] = {
270309,
},
["Ciclo em Pé"] = {
270311,
},
["Pré-lançamento de Azerita"] = {
270314,
},
["Chuva de Espinhos"] = {
270316,
270435,
},
["Evocar Mina Marítima"] = {
270317,
270319,
},
["Bomba de Feromônios"] = {
270327,
271015,
},
["Devorador de Cobras"] = {
270324,
},
["Hemorragia Interna"] = {
270343,
381627,
381628,
},
["Evocar Gato Holográfico"] = {
270344,
},
["Evocar Lobo Holográfico"] = {
270345,
},
["Evocar Raptor Holográfico"] = {
270346,
},
["Evocar Mecanoide de Galinha Holográfica"] = {
270347,
},
["Destruir Sino dos Mortos"] = {
270350,
},
["Ataque Distanciador"] = {
270358,
270359,
},
["Mover Perfuratriz"] = {
270364,
},
["Moedor Goblínico"] = {
270375,
270376,
},
["Golpe Divisor"] = {
270378,
307577,
316859,
376429,
377900,
390548,
390718,
390720,
390721,
390724,
411439,
},
["Zul Pre Boss 2 Convo"] = {
270382,
},
["Evocar Ai'twen"] = {
270384,
270389,
},
["Cristal de Luz"] = {
297227,
297259,
},
["Summon Ai'twen, Reset"] = {
270391,
},
["Play RTC: SSC"] = {
270393,
},
["Prisoner Wagon Visual"] = {
270396,
},
["Águas Espirituais"] = {
297903,
},
["Raízes Libertas"] = {
297595,
},
["Folhas Laminadas"] = {
270404,
},
["Granada de Fogo"] = {
270418,
},
["Atirar Pedra"] = {
282893,
1214711,
},
["Defesa do Templo Iniciada"] = {
270420,
},
["Em Terra"] = {
270426,
},
["Fase de Morte"] = {
297169,
},
["Winter's Kiss - Quest Kill Credit"] = {
270441,
},
["Mistura Nutritiva"] = {
270442,
277288,
},
["Kill Credit: Speak to James"] = {
270446,
},
["Corrupção Crescente"] = {
270447,
},
["Golpe do Inquisidor"] = {
270448,
},
["Canalização de Bruxa Velha Omni"] = {
270452,
},
["Estocada Dilacerante"] = {
270458,
},
["Erupção de Pedra"] = {
273772,
273773,
377394,
387045,
},
["Força Sísmica"] = {
375015,
378053,
},
["Toque Decrépito"] = {
270469,
},
["Feitiço da Estátua de Zul'jin"] = {
270470,
},
["Evocar Soldado Raso"] = {
270472,
},
["Flechas Serrilhadas"] = {
270473,
418009,
},
["Projétil Espiritual"] = {
270475,
1214659,
1214661,
1214671,
1214788,
1214824,
1214825,
1214856,
1214858,
1214859,
1214881,
1214888,
1214901,
1214978,
1214979,
1214981,
1214982,
1215035,
1219156,
1219159,
1219160,
1219168,
1219169,
1219170,
},
["Golpe Potente"] = {
270478,
278947,
429576,
},
["Investida Violenta"] = {
270482,
270485,
},
["Aço Serrilhado"] = {
270486,
},
["Lâmina Decepadora"] = {
270487,
},
["Conversation: The Keepers' Keys"] = {
270489,
},
["Beijo-do-inverno - Trocar"] = {
270512,
},
["Revolta Sísmica"] = {
270514,
334338,
334498,
337595,
342569,
},
["Barragem de Azerita"] = {
456896,
456897,
456977,
},
["Início de Missão"] = {
270517,
279267,
280217,
318308,
325642,
339093,
345483,
345488,
345734,
345735,
348733,
349867,
360028,
362891,
365454,
389706,
394401,
398560,
416858,
426093,
426129,
426140,
426165,
432022,
433233,
436876,
439987,
},
["Aparecimento de Paraquedista"] = {
270518,
},
["Move Ashton to proper phase"] = {
270519,
},
["Mordida-de-akunda - Trocar"] = {
270521,
},
["Akunda's Bite - Quest Kill Credit"] = {
270522,
},
["51402 Outro"] = {
270523,
},
["Porrada na Cabeça"] = {
270524,
},
["Pedra de Regresso do Gary"] = {
270525,
},
["Portal Effect: Kul'tiras"] = {
270530,
},
["Introdução de Magni"] = {
270534,
270541,
274757,
},
["Azeroth Apunhalada"] = {
270537,
},
["Livrórtice"] = {
270540,
277520,
},
["Mordida Amaldiçoada"] = {
270546,
},
["Emersão de Tentáculo"] = {
308349,
316347,
316348,
},
["Véu Esmaecido"] = {
270566,
270567,
},
["Combinação de Bomba-robô Pressurizada"] = {
270570,
},
["Escolha de Área da Base de Zandalar"] = {
270571,
},
["Lançamento de Mina Marítima"] = {
270572,
},
["Maintain Summon Talanji's Ride (DNT)"] = {
270573,
},
["Lobocicleta"] = {
270575,
},
["Bolhas Debaixo d'Água"] = {
270578,
},
["Enviar Ping a Grifo para Montar"] = {
270580,
},
["Mordida Ampla"] = {
270582,
},
["Campeão de Azeroth"] = {
270583,
270584,
270586,
270643,
280712,
280713,
},
["Tempo Restante para Defender"] = {
270587,
},
["Racha-casco"] = {
270590,
},
["Folhas Espinhentas"] = {
270594,
},
["Giving Back to Nature: Summon Starving Hornet"] = {
270602,
},
["Evocar Demolidor"] = {
270605,
277454,
279586,
300735,
},
["Reproduzir Cena: Procissão de Jaina"] = {
270608,
},
["Toki Talk Intro"] = {
270612,
},
["Rastro da Tempestade"] = {
270616,
},
["Abraço Esmagador"] = {
270623,
270624,
270626,
280485,
328429,
328431,
328432,
329197,
329201,
329220,
329222,
329223,
329224,
329225,
329226,
329227,
329228,
334290,
335090,
345429,
},
["Evocar Interface de Feitiço de Ai'twen"] = {
270629,
},
["Global - 2h Ready"] = {
270630,
},
["Cristais Engastados"] = {
270631,
},
["Cristal Engastado"] = {
270632,
270633,
},
["Evocar Todos os Equipamentos de Ai'twen"] = {
270636,
},
["Aguamaré Imunda"] = {
270645,
270646,
},
["Equipamento Metade dos Equipamentos de Ai'twen"] = {
270664,
},
["Surra Arcana"] = {
270670,
270671,
},
["Ritual da Bruxa Velha"] = {
270672,
},
["Read Scroll + Talk"] = {
270680,
},
["Chamando... Atal'Gral"] = {
270681,
},
["Chamando... Porto"] = {
270683,
},
["Estilhaço de Azerita"] = {
270684,
},
["Tifo"] = {
270686,
},
["Entrance Teleport"] = {
270687,
},
["Elevator Teleport"] = {
270688,
},
["Mythrax Teleport"] = {
270689,
},
["G'huun Teleport"] = {
270690,
},
["Zul Despawn Cosmetic Trash"] = {
270692,
},
["Lanceta Venenosa"] = {
270698,
271329,
},
["Void Dissolve Out"] = {
270699,
276692,
277050,
},
["Terror Evocado"] = {
270700,
},
["Redemoinho Espiritual"] = {
270718,
},
["Onda Congelada"] = {
288504,
},
["Clear Auras"] = {
270706,
271954,
},
["Exército de Almas Vinculadas"] = {
270708,
270709,
},
["Curse-bound Soul Cosmetic"] = {
270710,
},
["Evocar Urubu"] = {
270713,
270714,
},
["Will of the Corruptor Beam"] = {
270717,
},
["No Barco"] = {
270719,
},
["Teleporte para Xibala"] = {
275287,
280214,
},
["Ping Buzzards"] = {
270724,
},
["Bens do Acampamento"] = {
270727,
},
["Induto de Pirata"] = {
270820,
},
["Corsário Corta-água"] = {
270824,
},
["Atraído pela Morte"] = {
270829,
},
["Golpe Zeloso"] = {
270833,
},
["Andar no Vagão da Mina"] = {
270834,
},
["Presas Afiadas"] = {
270836,
1236566,
1264774,
1264775,
},
["Rato de Porão"] = {
270837,
},
["Dissolve FX"] = {
270841,
},
["Pearl FX"] = {
270843,
},
["Saqueador Maré-férrea"] = {
270844,
},
["Pinceiro Adornado"] = {
270866,
},
["Veneno Duradouro"] = {
270869,
},
["Adornado com Joias"] = {
270870,
},
["Crosta Erodida"] = {
270871,
270877,
270879,
},
["Caster Cosmetic"] = {
270873,
},
["Bombardear Stromgarde"] = {
270874,
},
["Escorno Feroz"] = {
270878,
279136,
},
["Brigão Dentenegro"] = {
270881,
},
["Evocar Revoada"] = {
270899,
270902,
270903,
270904,
270905,
270960,
270961,
270962,
270963,
270964,
},
["Recarga do Texto do Sino dos Mortos"] = {
270900,
},
["Oferenda de Alga Marinha"] = {
270934,
},
["Grande Explosão"] = {
270935,
},
["Caverna Próxima"] = {
270936,
},
["R.A.D.A.R."] = {
270938,
270939,
},
["Ocultar Porta"] = {
270953,
},
["Nisha"] = {
270955,
},
["Phasing: Broken Tusk"] = {
270966,
},
["Nascido nas Chamas"] = {
270969,
},
["Impacto de Vinhas"] = {
270970,
},
["Arremesso de Tridente"] = {
270972,
},
["Fera de Guerra Kodo"] = {
270983,
},
["Boomerang Test"] = {
270985,
},
["Chamar a Fera"] = {
270987,
},
["Eco do Chamado"] = {
270991,
},
["Virar Pirata"] = {
270994,
},
["Vazamento de Óleo"] = {
270996,
},
["Corrente de Mina Marítima da Empreendimentos S.A."] = {
271000,
},
["Cena de Pouso do Foguete"] = {
271003,
},
["Teleporte da Cena de Pouso do Foguete"] = {
271004,
},
["Torrente Rejuvenescedora"] = {
271006,
271010,
},
["Redemoinho de Sombra"] = {
271007,
271008,
},
["Morte Fácil do Arauto da Praga"] = {
271018,
},
["Ameaçador"] = {
271017,
},
["Evocar Vespas!"] = {
271019,
},
["Kill Credit: Loot Potion"] = {
271021,
},
["Mudar de Assento"] = {
271022,
285924,
286475,
287043,
287348,
287834,
322434,
322448,
322456,
322739,
322747,
322748,
333256,
348940,
348944,
348949,
1238809,
1238813,
1238828,
1238829,
1238830,
1238831,
1238832,
1238833,
1238835,
1238837,
},
["Espírito do Lince"] = {
271024,
},
["Fúria do Lince"] = {
271036,
271043,
},
["Teleport to Gorak Tul Area Trigger"] = {
271039,
},
["Teleport to Basement Area Trigger"] = {
271040,
},
["Comer de Pé"] = {
271042,
},
["Passageiro"] = {
271044,
},
["Túnel Secreto"] = {
271051,
271056,
},
["Credit - Cairn Kill"] = {
271062,
},
["Carry Scroll Case"] = {
271063,
},
["Cosmetic Crossbow Shot"] = {
271068,
},
["Carroça Próxima"] = {
271069,
},
["Concha dos Sussurros Sombrios"] = {
271071,
},
["Ferida Salgada"] = {
271077,
},
["Escapamento de Chamas"] = {
271078,
277587,
277594,
277598,
},
["Cosmetic Focusing Iris Look"] = {
271079,
},
["Cosmetic Organ Missile Transform"] = {
271080,
},
["Cosmetic - Human Male Kul Tiran Spyglass"] = {
271087,
},
["Fonte Purificadora"] = {
271094,
},
["Olho Brilhante de Rezan"] = {
271102,
271103,
},
["Olho do Açougueiro"] = {
271105,
},
["Furando"] = {
271108,
271114,
271186,
272378,
},
["Soltar Pedregulho"] = {
271138,
1306071,
1311720,
1311721,
},
["Escoltando Casca Grossa"] = {
271157,
},
["Casco"] = {
271173,
271338,
271340,
271341,
271342,
271343,
271344,
271345,
271346,
271347,
271348,
271349,
271350,
271351,
271352,
271353,
271354,
271355,
271356,
271357,
271358,
271359,
271360,
271361,
271362,
271363,
271939,
},
["Flutuação da Tartaruga"] = {
271177,
271179,
},
["Capitão Pirata (Verde)"] = {
271188,
},
["Capitão Pirata (Cinza)"] = {
271189,
},
["Presença Indescritível"] = {
271193,
275724,
},
["Carry Book Stack"] = {
271195,
},
["Explosão Grande"] = {
271199,
348750,
397440,
411092,
463024,
},
["Intendente Mestre dos Piratas/Chefe"] = {
271200,
},
["Atirador Mestre dos Piratas"] = {
271201,
},
["Portal Effect: Zuldazar"] = {
271203,
},
["Substituir Sistema"] = {
271207,
},
["Efeito do Portal: Kul Tiraz"] = {
271208,
},
["Tripulação Pirata (Bandana, Vermelha)"] = {
271209,
},
["Tripulação Pirata (Bandana, Preta)"] = {
271212,
},
["Reabastecimento Total de Combustível"] = {
271218,
},
["Não Me Interrompa"] = {
271221,
},
["Iniciar Cerco"] = {
271223,
},
["Talanji Dissipa Barreira"] = {
271226,
},
["Tripulação Pirata (Bandana, Azul)"] = {
271228,
},
["Canto Purificador"] = {
271229,
},
["Maleta"] = {
271230,
},
["Amplificador de Toque da Morte"] = {
271232,
271233,
},
["Cena do Cliente: Ciro e Genn"] = {
271234,
},
["Set Phase"] = {
271239,
273047,
273063,
},
["Crédito de Efígie"] = {
271248,
},
["Crédito de Abate + Explosão de Repulsão"] = {
271251,
},
["Ritual Bestial"] = {
271255,
},
["Incerteza"] = {
271258,
271260,
271263,
271266,
271267,
},
["Modelo de Acúmulo de Poder de Azerita"] = {
271259,
271261,
271262,
},
["Lançamento de IA - Soando"] = {
271264,
},
["Trollando"] = {
271265,
277350,
277351,
277354,
277355,
},
["Golpe Serrilhado"] = {
271272,
315711,
334929,
1247058,
},
["Dizer à Zallestrasza que Comece"] = {
271275,
},
["Barreira d'Água"] = {
277769,
},
["QA Visual Debug Enchant"] = {
271277,
},
["Todos para Fora!"] = {
271280,
271284,
271311,
271312,
271860,
271861,
271862,
271863,
},
["Relíquia Perdida"] = {
271281,
},
["Golpe Dourado"] = {
271285,
},
["Batida do Tesouro"] = {
271286,
},
["Evocar Caranguejo Voraz"] = {
271289,
},
["Correnteza Fluida"] = {
271293,
271294,
271313,
271330,
},
["Clava do Escorno"] = {
271519,
271636,
271714,
},
["Teleporte para Trovamare"] = {
271304,
},
["Cosmetic - SitGround and Drink Breakable (Zandalari Bottle)"] = {
271307,
},
["Cosmetic - Teaching from a Book"] = {
271317,
272187,
292924,
},
["Colarinho da Tropa de Ataque"] = {
271318,
},
["Vai logo!"] = {
271320,
},
["Jump 01"] = {
271321,
271322,
271323,
271324,
},
["Jump 02"] = {
271325,
271326,
271327,
271328,
},
["Shadowy Ghost Visual - Sound"] = {
271331,
},
["Talho em Arco"] = {
271332,
},
["Cosmetic - Taking Notes"] = {
271334,
397499,
424726,
},
["Espeto de Tentáculo"] = {
271335,
271336,
271339,
271481,
},
["Cosmetic - Reading over Table"] = {
271364,
},
["Regresso Seguro"] = {
271365,
},
["Cancel Aura: Blind Eye"] = {
271368,
},
["Escudo do Regresso"] = {
271370,
292182,
},
["Defeito!"] = {
271372,
271380,
271382,
271385,
271390,
271786,
271787,
271801,
299436,
1213474,
},
["Portão Aberto"] = {
271375,
324721,
},
["Buquê"] = {
271377,
},
["Jogo dos Cascos"] = {
271379,
},
["Kill Credit: Question Sister Adrianna"] = {
271383,
},
["Kill Credit: Question Brother Darrel"] = {
271386,
},
["Kill Credit: Question Sister Celicia"] = {
271387,
},
["Kill Credit: Question Brother Alen"] = {
271388,
},
["Expulsão Horrenda"] = {
271389,
},
["Travel to Monastery Kill Credit"] = {
271391,
},
["Salpicando pólvora"] = {
271399,
},
["PvP Supply Drop Open"] = {
271400,
},
["Travel to Stormsong Kill Credit"] = {
271402,
},
["Wedding Gift Credit"] = {
271403,
},
["PvP Supply Drop Open - Alliance Wins (Drustvar)"] = {
271404,
},
["Dialog"] = {
271405,
271407,
271408,
271413,
271414,
271415,
271417,
271418,
271419,
271420,
271421,
271422,
271423,
271424,
271425,
271426,
271453,
271454,
271458,
271459,
271460,
278327,
278329,
278330,
278331,
278333,
278335,
278336,
278337,
278339,
278340,
278342,
278348,
278352,
278358,
278360,
278361,
278362,
278363,
},
["Borrasca Torrencial"] = {
271410,
271416,
},
["PvP Supply Drop Open - Horde Wins (Drustvar)"] = {
271427,
},
["Spawn Neutral Crate On Ground"] = {
271429,
},
["Regresso Recarregado"] = {
271431,
},
["Spawn Air Drop (Crate with Parachute)"] = {
271436,
},
["Pancada de Pá"] = {
271442,
273604,
},
["Selecionar"] = {
271450,
},
["Credit - All Offerings"] = {
271461,
},
["Marcador de Colocar Oferenda"] = {
271463,
},
["Disparar Canhão Portátil"] = {
271766,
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
["Carapaça Cristalina"] = {
271537,
271538,
271539,
},
["Proteção Ablativa"] = {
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
271559,
},
["Afloramento"] = {
271558,
271560,
274963,
274964,
},
["Fluido Embalsamador"] = {
271563,
1306083,
},
["Borrifar Fluido"] = {
271566,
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
["Dummy Aura: Tar Puddle"] = {
271635,
},
["Shul-Nagruth Eye Tentacle Visuals"] = {
271639,
},
["Dummy Aura: Medium Fire Low Slow"] = {
271642,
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
["Montar Cavalo de Madeira"] = {
271704,
},
["Tieing a Prisoner Cosmetic"] = {
271706,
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
["Caixote"] = {
271767,
271773,
},
["Barra de Energia Descontrolada"] = {
271771,
},
["Esmagamento de Azerita"] = {
271779,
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
["Facas Dardejantes"] = {
271806,
},
["Arrumar Tabuleiro de Jogo"] = {
271807,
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
1217551,
},
["Soltar a Fera"] = {
271883,
},
["Patada Lateral"] = {
271886,
},
["Barragem Abissal"] = {
271888,
},
["Estática Sanguínea"] = {
271890,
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
["Teleporte: Thros"] = {
271921,
1285987,
},
["Canhão de Azerita"] = {
273378,
277750,
282689,
284398,
284576,
286917,
304191,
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
["Fonte das Trevas"] = {
272024,
273360,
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
},
["Tecnóculos Telescópicos AZ3-R1-T4"] = {
272059,
},
["Bifocais Biônicos AZ3-R1-T4"] = {
272062,
},
["Optovisores Ortogonais AZ3-R1-T4"] = {
272065,
},
["Luz Duradoura"] = {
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
["Gorja das Profundezas"] = {
272243,
},
["Naufrágio"] = {
272245,
},
["Presas Coleantes"] = {
272249,
},
["Terra Chacoalhada"] = {
272250,
272255,
},
["Querela Enânica"] = {
272259,
},
["Fúria da Mãe-da-guerra"] = {
272266,
},
["Escama da Tempestade Endurecida"] = {
272278,
},
["Sair do Canhão"] = {
272286,
},
["Lembrança Indesejada"] = {
272287,
272371,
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
["Selo do Destino Implacável"] = {
272311,
272314,
},
["Ira de Zul"] = {
272313,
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
["Lufar Azerita"] = {
272349,
},
["Punhos do Quebra-cerco"] = {
272353,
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
304913,
},
["Evocar a Liga de Arathor"] = {
272423,
272424,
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
["Evocar Recrutadores"] = {
272448,
},
["Lâminas Condutoras"] = {
272452,
272453,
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
["Chamado da Presa"] = {
272473,
272474,
},
["AE Credit"] = {
272479,
},
["Massacre Radical"] = {
272486,
272489,
272490,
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
["Kill Credit: Pull Lever"] = {
272515,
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
["Combustível Volátil"] = {
272568,
273199,
444355,
},
["Comer Isca"] = {
272569,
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
["Sea Mine Toss Activate"] = {
272589,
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
272635,
272653,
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
272726,
},
["Cidadela de Gelo"] = {
272719,
272721,
272723,
},
["Start Conversation - Kiro Mount"] = {
272720,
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
272739,
272741,
},
["Kill Credit: Kiro In Camp"] = {
272740,
},
["Dispersão de Fogo Indômito"] = {
272743,
272744,
272760,
336896,
336900,
},
["Fúria Primordial"] = {
272748,
272749,
272753,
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
["Totem do Sol"] = {
272779,
272784,
},
["Loot Bag"] = {
272789,
},
["Cerveja Fervente"] = {
272797,
},
["Evocar Corruptores"] = {
272800,
272803,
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
["Ribombo Ensurdecedor"] = {
272825,
279006,
339415,
383613,
},
["Ataque dos Loas"] = {
272826,
},
["Gosma Viscosa"] = {
272828,
300859,
427458,
},
["Send Event - Rhan'ka Runs Into Dead Man's Pass"] = {
272832,
},
["Send Event - Rhan'ka Runs into Dead Man's Pass"] = {
272835,
},
["Massacrar os Fracos"] = {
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
272872,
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
["Aproximação de Gonk"] = {
272889,
},
["Lucidez Lancinante"] = {
272892,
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
["Slow Fall + Safe Fall"] = {
272921,
310963,
323459,
},
["Arroto Sangrento"] = {
273666,
273668,
273678,
},
["Chamas da Diligência"] = {
272933,
272934,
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
272956,
272957,
448928,
1240814,
1266521,
1295818,
},
["Poça Virulenta"] = {
345630,
},
["Gelo Compactado"] = {
272969,
272970,
},
["Baluarte da Luz"] = {
272977,
},
["Raio Vulcânico"] = {
272980,
272981,
},
["Bolha Aprisionadora"] = {
354625,
},
["Deleite com a Dor"] = {
272985,
272986,
343011,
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
},
["Sopro do Mártir"] = {
273032,
273034,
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
["Non DK Finale Ping to Zallestrasza"] = {
273094,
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
["Fúria de Rezan"] = {
273153,
273792,
273794,
281834,
429229,
429233,
},
["Comando de Rezan"] = {
273154,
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
["Desatolamento"] = {
273197,
275686,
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
273232,
343311,
343312,
},
["Armadura Infernal"] = {
273237,
273238,
320331,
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
273358,
},
["Analisando"] = {
273257,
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
["Veneno Latente"] = {
273284,
273286,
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
273292,
273298,
273299,
275673,
},
["Abandono de No Caminho do Loa"] = {
273303,
},
["Ride Bubble Bunny"] = {
273305,
},
["Bubble Bunny"] = {
273306,
},
["Por Bem ou Por Mal"] = {
390786,
},
["Activate Object - Custom0"] = {
273317,
},
["Activate Object - Custom1"] = {
273318,
},
["Tempestade Cerebral"] = {
273327,
273330,
288460,
1215423,
1217227,
},
["Bruma Transbordante"] = {
273334,
273348,
388511,
388512,
388513,
},
["Preaquecimento"] = {
273332,
273333,
},
["No Siege Tower Target"] = {
273336,
},
["Ferocidade Indomada"] = {
273339,
},
["Ferocidade Estraçalhante"] = {
273340,
},
["Remove ImmunePC"] = {
273342,
},
["Instintos Primorosos"] = {
273349,
},
["Alcance Invernal"] = {
273347,
},
["Ativar Olho Esquerdo"] = {
273351,
},
["Ativar Olho Direito"] = {
273352,
},
["Restauração Coordenada"] = {
273353,
},
["Interceptação Arcana"] = {
273356,
},
["Poder da Lua"] = {
273389,
273390,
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
["Teleporte para Trovamare, Castelo Marvigia"] = {
273408,
279495,
279579,
},
["Vingança Soturna"] = {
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
["Choque Defeituoso"] = {
273457,
},
["Evocar Canoa"] = {
273458,
},
["Ataques Atordoantes"] = {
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
339371,
383344,
1236150,
},
["Encolhimento Aleatório"] = {
273474,
},
["Poder do Vento"] = {
273484,
273535,
},
["Power of Wind (DNT)"] = {
273487,
},
["Ativar Essência do Caos"] = {
273494,
},
["Impacto de Obliteração"] = {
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
["Montar Elemental"] = {
273518,
273519,
},
["Óbito Inevitável"] = {
273522,
334319,
363466,
364452,
364453,
},
["Flama Umbrática"] = {
273524,
405798,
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
["Portal Abissal"] = {
273544,
273587,
277607,
277608,
314032,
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
["Evocar Filhote de Naja Guardião"] = {
273600,
},
["Cava Ossos"] = {
273605,
},
["Islands Scene - Horde Start"] = {
273613,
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
},
["Fixação Parasitária"] = {
273667,
},
["Crédito de Abate: Cuidar de plantas"] = {
273669,
},
["Evocar Crorg"] = {
273670,
273687,
274791,
},
["Lançamento de IA - Regando"] = {
273679,
},
["Maquinações Meticulosas"] = {
273684,
273685,
273703,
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
287200,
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
1242776,
1253015,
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
["Absorção do Caos"] = {
273783,
273786,
273788,
},
["Ping de Nathanos"] = {
273795,
273796,
},
["Entalhe de Maokka"] = {
273798,
},
["Teleportar para fora da estrutura"] = {
273804,
273805,
273806,
273807,
273808,
276698,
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
["Nathanos está Perto"] = {
273824,
},
["Segredos das Profundezas"] = {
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
273835,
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
["Disarm Cosmetic"] = {
273943,
},
["Salva do Caos"] = {
1230903,
1242171,
},
["Voracidade"] = {
1330111,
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
273961,
277089,
277090,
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
},
["Rompimento de Cristal"] = {
273986,
315146,
352836,
},
["Velocidade dos Espíritos"] = {
273992,
},
["Eu Vou Pescar"] = {
273993,
},
["Aura de Cristal"] = {
273998,
315145,
},
["Firestick Cosmetic"] = {
273999,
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
["Reinício do Destino da Dama ao Abandonar"] = {
274058,
},
["Pluft Plaft Zum"] = {
274059,
},
["O Gambito do Rei"] = {
274060,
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
274071,
},
["Espinho de Cacto"] = {
274077,
},
["Poder Purulento"] = {
274373,
},
["Remover Carrapato Sangrento"] = {
274082,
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
274146,
},
["Pintoso"] = {
274150,
},
["Água Lamacenta"] = {
274152,
},
["Fragmento de Energia"] = {
1246612,
},
["Passo d'Água"] = {
274154,
274157,
274159,
276907,
276908,
},
["Cinto Cravejado do Escornante"] = {
274162,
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
["Evocar Pena da Tempestade, Redefinir"] = {
274204,
1250312,
1290942,
},
["Energia Esgotada"] = {
274205,
1283554,
},
["Depth Charges (On Boat)"] = {
274211,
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
1227639,
1227641,
1227642,
1227778,
1227793,
},
["Rastakhan Escort Control"] = {
274227,
},
["Placa de Tempestade de Areia"] = {
274233,
},
["Areias Cambiantes"] = {
277440,
375655,
375657,
375664,
},
["Montar em Ranishu"] = {
274238,
},
["Loriga Frenética"] = {
274239,
},
["Frenesi Selvagem"] = {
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
},
["Storm Feather Return Home Aura"] = {
274250,
},
["Storm Feather Return Home Remove Aura"] = {
274251,
},
["Expulsão Estática"] = {
274258,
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
["Você é o Próximo!"] = {
274350,
390925,
},
["Raiva de Rezan"] = {
274351,
274352,
},
["Evocar Odrogtap"] = {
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
},
["Lutando Sujo"] = {
274377,
314599,
},
["Proteção Lúgubre"] = {
274379,
391571,
},
["Armadilhas para Ratos"] = {
274383,
274384,
274386,
274389,
295945,
},
["Ardessol"] = {
274398,
},
["Arremetida de Duelista"] = {
274400,
281074,
1214778,
1214779,
1214784,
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
274425,
274426,
},
["Morte de Idej"] = {
274428,
},
["Rachaduras Caóticas no Chão"] = {
274439,
},
["Visão Infalível"] = {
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
["Pestes"] = {
274473,
},
["Morcego de Montaria"] = {
274474,
288709,
},
["Evocar Raptor Esquelético"] = {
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
["Water Visual 4"] = {
274489,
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
["Mordida Escabrosa"] = {
274555,
},
["INTERNAL BOT - 30 Sec Drain"] = {
274557,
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
},
["Arremetida com Rolamento"] = {
274584,
},
["Brumas Revigorantes"] = {
274586,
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
["Honrando"] = {
274595,
381256,
},
["Mestre dos Impactos"] = {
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
278654,
},
["Cancelar Visão da Mente"] = {
274759,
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
["Sopro Glacial"] = {
274891,
393417,
393443,
},
["Espeto de Permafrio"] = {
274896,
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
368379,
},
["Magilinha Resiliente"] = {
279182,
},
["Transferência Conflagrante"] = {
274975,
},
["Globo de Vida"] = {
274978,
274980,
274982,
},
["Interrupção de Combate"] = {
274987,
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
["Ira de Bwonsamdi"] = {
275046,
284663,
284666,
284673,
284687,
},
["Palavra de Bwonsamdi"] = {
275047,
301757,
},
["Seguidor do Abismo"] = {
275050,
275116,
},
["Ira de Krag'wa"] = {
282633,
282635,
282636,
282683,
284709,
},
["Teleporte: Porto do Saque"] = {
275058,
},
["Flor-pétrea"] = {
275059,
},
["Dilatação Sanguínea"] = {
275065,
},
["Laço de Alpaca Eletrificado Ultrasseguro"] = {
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
["General Trigger 66"] = {
275117,
},
["General Trigger 88"] = {
275119,
},
["Frasco de Invisibilidade"] = {
276676,
276702,
280850,
280863,
280864,
280871,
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
["Harli, a Veloz"] = {
275131,
},
["General Trigger 89"] = {
275134,
},
["General Trigger 90"] = {
275136,
},
["Evocar Flicka"] = {
275139,
275202,
280616,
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
["Chamado de Zujothgul"] = {
275348,
275349,
},
["Ping Jaina"] = {
275167,
},
["Vai, Fura Gostoso (Cima)"] = {
275169,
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
},
["Cuspe Cravejado"] = {
275179,
275181,
},
["Cuspe Arenoso"] = {
275183,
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
["Barreira Vampírica"] = {
275214,
},
["Impacto Vampírico"] = {
275221,
275674,
280340,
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
["Carapaça Rígida"] = {
275351,
275352,
275354,
366202,
389258,
389271,
423323,
},
["Descontrole Trovejante"] = {
275363,
275365,
},
["Calamidade Cascateante"] = {
275376,
275378,
},
["Eco dos Elementais"] = {
462864,
},
["Ping Night Elf Refugee RP (Tavern)"] = {
275392,
},
["Potencial Explosivo"] = {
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
275429,
387259,
387263,
},
["Carniçal Menor"] = {
1242998,
1255830,
},
["Chance de Bloqueio Aumentada"] = {
275434,
},
["Carry Drink Tray"] = {
275437,
275444,
278078,
281012,
},
["Uivo Vulcânico"] = {
275453,
275455,
},
["Mortos Vorazes"] = {
275460,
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
342809,
342813,
344009,
1261111,
1261113,
1261159,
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
["Defeito no Armário"] = {
275524,
275565,
},
["Prova do Poder"] = {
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
391209,
},
["Deadliest Cache: Desummon Sinker"] = {
275603,
},
["Terror Pleno"] = {
275607,
},
["Pastar"] = {
275610,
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
["Cena do Retorno de Gusberto"] = {
275625,
},
["Fôlego do Santuário"] = {
275630,
275640,
275646,
275660,
275661,
275662,
275666,
},
["Golpes Pulverizadores"] = {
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
["Arremessar Folhas"] = {
275641,
},
["Jogar Bola de Fogo"] = {
275649,
},
["Cosmetic - Stand and Drink Breakable (Tankard)"] = {
275652,
},
["Arremesso Rochoso"] = {
275665,
432121,
432122,
},
["Rugido Tremendo"] = {
275671,
},
["Lever Test"] = {
275676,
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
["Cultivar Abóbora"] = {
275714,
},
["Arco de Fogo"] = {
275719,
},
["Ativar Teleportador"] = {
275721,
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
["Rocket Boots: Smoke & Ground Effect"] = {
275763,
},
["Enxame Espocante"] = {
275772,
},
["Sethrak Missiles (Spiral Vortex - FINAL EXPLOSION)"] = {
275780,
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
["Aura Derretida"] = {
275797,
345521,
},
["Teleporte: Fortaleza Proudmore"] = {
275801,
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
["Ping Questgivers"] = {
275833,
},
["Camada de Veneno Lancinante"] = {
275835,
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
["Revestimento Reforçado"] = {
275864,
275867,
1220894,
},
["Energy Bar Cosmetics"] = {
275872,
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
},
["Ping Flynn, Reached Chest"] = {
275890,
},
["Rendição de Duelo"] = {
275891,
},
["Dilaceração de Kimbul"] = {
275895,
},
["Lâmina nas Sombras"] = {
279752,
279754,
},
["Simão Confrontado"] = {
275902,
},
["Cadáver Encontrado"] = {
275904,
},
["Garras Pervertidas"] = {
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
["Esquema com Bwonsamdi"] = {
275915,
275916,
},
["Door Click Prevention"] = {
275920,
},
["Abraço dos Decaídos"] = {
275926,
},
["Redemoinho Serrilhado"] = {
275927,
275993,
},
["Decomposição Lancinante"] = {
275930,
},
["Poder Fervente"] = {
275935,
275936,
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
["Picos Brumosos"] = {
280386,
388682,
},
["Fumaça Nóxia"] = {
275982,
275985,
},
["Auto-Complete"] = {
275988,
278037,
},
["Catalisador Torrencial"] = {
275992,
},
["Nature Visual 3 - Grow Flowers Nearby"] = {
276001,
},
["Nature Visual 3 - Target"] = {
276002,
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
},
["Salva Devastadora"] = {
276010,
276016,
276017,
276035,
},
["Mandíbulas de Ferro"] = {
276026,
410973,
410978,
410980,
410981,
},
["Emissário da Destruição"] = {
276023,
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
1316505,
1316506,
1316507,
1316816,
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
276076,
},
["Evocar Crânio de Troll"] = {
276074,
},
["Evocar Pterrordax Juvenil"] = {
276078,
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
["Pedra Hidroscópica"] = {
276090,
276168,
276169,
276170,
281396,
281398,
},
["Adagas Talhantes"] = {
276099,
},
["Will of the Corruptor Cosmetic"] = {
276115,
},
["O Verdadeiro Líder de Zandalar"] = {
276119,
},
["Glifo do Voador Humilde"] = {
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
["Armado e Pronto"] = {
276149,
},
["Sol da Aurora"] = {
276153,
276154,
},
["Casca Escarpada"] = {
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
["Montar em Celerasa"] = {
276220,
276221,
276700,
276906,
276909,
},
["Ride Swiftwing (DNT)"] = {
276222,
281079,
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
["Ping Flynn, Show Contract"] = {
276279,
276295,
276296,
},
["Batida Giratória"] = {
276292,
},
["Ler Contrato"] = {
276293,
276298,
},
["Resgate de Lula"] = {
276300,
},
["Está Pensando em Quê?"] = {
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
["Colocar Documentos Falsos"] = {
276423,
},
["Ping Nightborne"] = {
276430,
},
["Carne em Decomposição"] = {
276432,
},
["Despawn Loh"] = {
276437,
},
["Resíduo Abissal"] = {
276440,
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
["Tem Torrente de Tempestade"] = {
276673,
281450,
281454,
},
["Lula em Mim Explode"] = {
276678,
},
["A Glaive Ensanguentada de Vol'jin"] = {
276686,
},
["Purificar Cidadãos do Refúgio Outonal"] = {
276687,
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
376774,
408583,
408585,
},
["Caos Consumido"] = {
1228003,
1236610,
1322634,
},
["Vamos Conversar"] = {
276770,
},
["Evocar Falstad"] = {
276782,
},
["Evocar Combatente Pirata"] = {
276786,
},
["Descarga Voltaica"] = {
276794,
276795,
276825,
276833,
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
392161,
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
304376,
},
["Evocar Zelão"] = {
276895,
284460,
},
["Zelão está Perto"] = {
276897,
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
["Chamar Falstad"] = {
276935,
},
["Ride Swiftwing - Player (Reverse Cast)"] = {
276942,
},
["Causa Perdida"] = {
276943,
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
["Caldeirão Místico"] = {
276971,
276975,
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
},
["Chest Exclusion Aura Cancel and Update"] = {
276990,
},
["Fervura Irruptiva"] = {
276994,
277005,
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
["Cancel Chair Aura"] = {
277033,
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
334828,
334855,
334857,
377514,
},
["Ping Katherine, RP"] = {
277095,
},
["Cosmetic - Reciting a Spell"] = {
277096,
433541,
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
277131,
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
["Nazmir Raid Blood Orb Cosmetic Visual"] = {
277246,
},
["Seta Corruptiva"] = {
364649,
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
["Capítulo 2"] = {
277270,
},
["Destruição Natural"] = {
277276,
},
["Destruição Solar"] = {
277278,
},
["Destruição Arcanética"] = {
277280,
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
["Examinar os Livros"] = {
277348,
},
["Enviar Ping a RP de Refugiado Morto-vivo (Vale dos Espíritos)"] = {
277349,
},
["Evocar Treco"] = {
277360,
},
["Âncora Pessoal"] = {
277362,
277406,
},
["Poeira de Arrastamento"] = {
277372,
},
["Armadilha de Montar - Criador de Demônio (Lançamento Inverso)"] = {
277374,
},
["Missão Concluída"] = {
277378,
277379,
277381,
277382,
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
},
["Toxina de Caçador"] = {
277424,
},
["Protocolo de Segurança"] = {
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
278060,
278061,
},
["Ruína do Herói"] = {
277463,
},
["Produzir Ar"] = {
277467,
},
["Pancada de Carne"] = {
277475,
277477,
},
["Salto Espancador"] = {
1239651,
1239652,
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
["8.0 Raid - Uldir - Push Loot - Boss 02"] = {
277539,
},
["Conversation - Hammer Throw"] = {
277543,
},
["Acender o Pavio!"] = {
277549,
277550,
289588,
289591,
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
["Mordida da Naja"] = {
277634,
277635,
},
["Preparar para o Impacto"] = {
278122,
278124,
386029,
386030,
},
["Fúria Infinita"] = {
278130,
278134,
},
["Onda Sísmica"] = {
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
277705,
277706,
387355,
},
["Mira Estável"] = {
277957,
277959,
},
["Borrão de Garras"] = {
277966,
277969,
},
["Costas Transbordantes"] = {
278077,
383222,
},
["Cancel Conversations"] = {
277662,
},
["Túnel de Gelo"] = {
277902,
277904,
},
["Ressonância Ancestral"] = {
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
278707,
278710,
},
["Afogar o Passado"] = {
277670,
277924,
281255,
},
["Choque Sináptico"] = {
277958,
277960,
},
["Summoned NPC for Ritual"] = {
277672,
},
["Ataque Relâmpago do Salteador"] = {
277723,
277724,
277725,
},
["Void Tentacle Cosmetic Base"] = {
277677,
},
["Luz Infinita"] = {
1249233,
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
["Send Event - Shandris Runs Into Cabin"] = {
277815,
},
["Lâminas Brutais"] = {
277817,
277818,
},
["Orbe Ártico"] = {
277824,
},
["Adagas Enregeladas"] = {
277829,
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
["Fardo Insuportável"] = {
277971,
},
["Disc Boss Achievement Tester"] = {
277978,
277979,
277988,
},
["Cosmetic - Blood Channel (Breakable)"] = {
277983,
},
["Evocar a Conquista da Caixa-enigma de Yogg-Saron"] = {
277987,
},
["Evocar San'layn"] = {
277993,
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
["Conjunto de Ações"] = {
278054,
},
["Orbe do Moldassangue Carregado"] = {
278055,
},
["Botas-foguete"] = {
278058,
291588,
292586,
457424,
},
["Sobrecarga Titânica"] = {
278070,
},
["Dreven Personal Phase"] = {
278071,
},
["Mordida Elétrica"] = {
1290797,
},
["Rune 01 State Toggle"] = {
278073,
},
["Partilha do Fardo"] = {
278075,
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
["TEST - Always Clear Sky - Debug Mode"] = {
278091,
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
},
["Golpe do Martelo da Tempestade"] = {
278137,
278189,
278191,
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
["Poder Duradouro de Xalzaix"] = {
278155,
},
["Mirada de Xalzaix"] = {
279924,
293822,
},
["Tentáculo de G'huun Derrotado"] = {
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
["Chamando... Zeb'ahari"] = {
278187,
},
["Chamando... Volta para Atal'Gral"] = {
278197,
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
["Check Bobber"] = {
278221,
},
["Ping Self - 7. Need Crimson Gale"] = {
278240,
},
["Borrasca Escarlate"] = {
278245,
},
["Alliance Boss 04 Defeated Convo 02"] = {
278247,
},
["Tempestade de Folhâminas"] = {
278249,
},
["Event - Taelia Arrives"] = {
278250,
},
["Bênção da Luz Eterna"] = {
278254,
},
["Ping Self - 8. Boss Is Dead"] = {
278256,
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
["Terror das Profundezas"] = {
313231,
},
["Força de Kraulok"] = {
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
312712,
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
["Ódio Sanguíneo"] = {
278359,
},
["Luz Reduzida"] = {
278369,
401503,
},
["Escuro feito Piche"] = {
278373,
},
["Malevolência Aumentada"] = {
278377,
},
["Intensidade Sombria"] = {
278379,
},
["Tormenta Marítima"] = {
278381,
},
["Tempestade Irascível"] = {
356987,
},
["Instintos do Coração Gélido"] = {
278388,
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
["Weather - Heavy Rain (Unique)"] = {
278408,
},
["Golpe Evasivo"] = {
278409,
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
278476,
},
["Quebrado"] = {
278478,
},
["Arma Rúnica Eterna"] = {
278534,
278543,
},
["Gelo Matador"] = {
278603,
},
["Preço"] = {
278483,
},
["Ossos dos Malditos"] = {
279502,
279503,
},
["Portal Effect: Stormwind"] = {
278492,
},
["Espadas Sedentas"] = {
278729,
278736,
},
["Portal Effect: Orgrimmar"] = {
278496,
},
["Cosmetic - Sit (WASit01) - Kmart"] = {
278498,
},
["Olhos da Fúria"] = {
279442,
},
["Círculo da Vinculação"] = {
278766,
278769,
389718,
},
["Ritual de Ascensão"] = {
278503,
},
["Zênite"] = {
279070,
1249625,
},
["Estilhaços Lunares"] = {
415169,
},
["Mãos de Cirurgião"] = {
278508,
},
["Lacerações Jorrantes"] = {
279468,
279471,
},
["Regeneração Sanguinolenta"] = {
279536,
279537,
},
["Ira do Guardião"] = {
279540,
279541,
},
["Salmão da Meia-noite"] = {
278517,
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
["Recarregamento Rápido"] = {
431156,
},
["Sobrevivência na Selva"] = {
279589,
},
["Bem Pertinho"] = {
279591,
279593,
},
["Centelha Galvanizadora"] = {
279080,
279081,
},
["Incineração Duplicativa"] = {
279084,
},
["Mente Ígnea"] = {
383499,
},
["Bar da Areia"] = {
278545,
},
["Carrying War Trike Battery"] = {
278547,
},
["Fetiche das Almas"] = {
278556,
278563,
278567,
},
["Treinamento de Niuzao"] = {
278767,
383714,
383733,
},
["Furúnculos e Feridas"] = {
278570,
},
["Movimentação Evasiva"] = {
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
279603,
388551,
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
391330,
},
["Infusão da Tempestade"] = {
278583,
1258889,
},
["Tooltip Test"] = {
278588,
},
["Prisão Marítima"] = {
278601,
},
["Aurora Despontante"] = {
1253363,
1253370,
},
["Escudo Pairante"] = {
378457,
},
["Ping Treasure Chest"] = {
278606,
},
["Transformar - Forma de Urso do Druida - Elfo Noturno"] = {
278608,
},
["Vanguarda Inspiradora"] = {
393022,
},
["Cosmetic - Stand and Drink Breakable (Meat)"] = {
278613,
},
["Dispensa do Clone Pessoal"] = {
278616,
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
["Substituição de Poder de Exibição de Taloc"] = {
278647,
},
["Dom de Jani"] = {
278650,
},
["Chama Sagrada"] = {
444548,
},
["Cartão Vermelho"] = {
278660,
278669,
278673,
},
["Sufocação Oculta"] = {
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
278962,
},
["Ás na Manga"] = {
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
278981,
382505,
470677,
470678,
},
["Harmonia Natural"] = {
279027,
281823,
443442,
},
["Arremesso de Grogue"] = {
278702,
},
["Zandalar Arena VO Cooldown Aura"] = {
278700,
},
["Surto Abissal"] = {
278704,
},
["Constituição Aberrante"] = {
278714,
},
["Espíritos Esguichantes"] = {
279504,
288384,
462383,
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
1260209,
},
["Chamado Pavoroso"] = {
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
387396,
},
["Conhecimento Proibido"] = {
279665,
279666,
300053,
359015,
389840,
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
278744,
},
["Devastação Contínua"] = {
387569,
},
["Inferno Caótico"] = {
279672,
279673,
},
["Coração de Azeroth Fortalecido"] = {
278756,
},
["Raiva Fervente"] = {
278840,
278841,
},
["Saraivada Audaciosa"] = {
279632,
283810,
293104,
293105,
1279954,
},
["Substituição de Feromônios de Abelha"] = {
278759,
},
["Represália Impiedosa"] = {
278991,
278999,
},
["Fortaleza de Ferro"] = {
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
["Gatilho de Reação de Arena - Vida Baixa"] = {
278775,
},
["Gatilho de Reação de Arena"] = {
278776,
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
["Ping Amaki Trolls"] = {
278798,
},
["Comando do Líquen Rei"] = {
278802,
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
["Água Envenenada"] = {
278811,
},
["Graça do Leão"] = {
278812,
},
["Rede Pesada"] = {
278822,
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
["Erupção Sanguínea"] = {
278848,
278850,
278857,
},
["Autografar Livro"] = {
278858,
},
["Calafrio das Runas"] = {
278862,
},
["Reação de Sangue-do-mar"] = {
278863,
},
["Turbocarregado"] = {
278865,
1220413,
1220871,
},
["Trinchar e Espetar"] = {
278866,
},
["Lamipétala"] = {
278883,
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
["Evocar Insetos-de-sangue"] = {
278899,
},
["Armadilha de Herborismo - Agulha-de-sereia - Horda"] = {
278900,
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
["Rêmige Voo-certo"] = {
278930,
},
["Dente Serrilhado Afiado"] = {
278909,
},
["Arqueologia de Battle for Azeroth"] = {
278912,
},
["Pedra de Regresso de Heyman"] = {
278916,
278949,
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
["Dissolução do Raio"] = {
278965,
283844,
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
341966,
382803,
},
["Teleport + Abandon"] = {
279018,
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
},
["Batida de Caneco"] = {
279060,
303467,
305027,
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
["Fogueira Acesa de Akunda"] = {
279077,
},
["Caveira do Viajante"] = {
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
424444,
433283,
435478,
},
["Aura da Caixa-de-céu"] = {
279122,
},
["Phasing"] = {
279123,
279124,
},
["Andar no Submarino"] = {
279130,
279131,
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
279162,
279163,
},
["Poção de Batalha da Agilidade"] = {
279159,
279160,
},
["Poção de Batalha da Força"] = {
279168,
279169,
},
["Poção de Batalha do Vigor"] = {
279165,
279166,
},
["Crorg Comendo"] = {
279156,
},
["Esconderijo de Heyman"] = {
279158,
},
["Esporte Sangrento"] = {
279193,
279194,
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
["Bagateiro Amaldiçoado"] = {
372390,
},
["Taberna de Torga"] = {
279229,
},
["Mais Explosão"] = {
279235,
},
["Destroços da Explosão"] = {
279236,
},
["Flagelo de Zem'lan"] = {
279324,
},
["Campeão dos Vulperas"] = {
279327,
},
["Esquiduna"] = {
279328,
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
315379,
315791,
316955,
317311,
320152,
321298,
321439,
325714,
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
359596,
359609,
359644,
360353,
361411,
361497,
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
432461,
433814,
433942,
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
444520,
444846,
446013,
449565,
450709,
451264,
455389,
455969,
456449,
459810,
459821,
459926,
459959,
460081,
462294,
462367,
462405,
462412,
463014,
463191,
463230,
463304,
463310,
463311,
463315,
464474,
464651,
465563,
465889,
465901,
467100,
468683,
468684,
468685,
468686,
468697,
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
1215762,
1216144,
1219175,
1219237,
1219719,
1220470,
1220697,
1220704,
1221760,
1221817,
1229473,
1230617,
1231427,
1231429,
1235670,
1239449,
1241849,
1243841,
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
1286451,
1287469,
1288589,
1289673,
1290460,
1291033,
1291093,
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
},
["[DNT] Cancel Aura"] = {
279286,
289656,
305424,
306240,
306446,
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
1239365,
1268740,
1270374,
1270388,
1270389,
1270390,
1272291,
1284812,
1288755,
1290693,
1291711,
1291864,
1293595,
1294047,
1295194,
1296171,
1300592,
1302387,
1315463,
1318911,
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
345037,
},
["[DNT] Cosmetic - Paintbrush in Mouth"] = {
279293,
},
["[DNT] Aura Test"] = {
279300,
},
["Fúria da Serpe Gélida"] = {
279306,
279307,
1229418,
1229441,
1256635,
1256655,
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
["+20 de Engenharia de Zandalar"] = {
279349,
},
["Negócios Escusos"] = {
279353,
},
["Bênção das Chuvas sobre a Angra do Facão"] = {
279358,
},
["Lendas dos Sábios das Marés"] = {
279360,
},
["Dispensa Honrosa"] = {
279364,
},
["Fascinante"] = {
281875,
},
["Baú Mortífero"] = {
279369,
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
358670,
358671,
358672,
358673,
358674,
396940,
396941,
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
["Melodia Apaziguadora"] = {
279412,
},
["Front de Guerra: A Batalha por Stromgarde"] = {
279414,
279443,
},
["Corte do Açougueiro"] = {
279416,
},
["Ataque Inclemente"] = {
279447,
},
["Flash da Câmera"] = {
279451,
},
["Flauta Perdida"] = {
279458,
},
["Beleza Desconcertante"] = {
279463,
},
["Ataques Salobros"] = {
279470,
279472,
},
["Distúrbio Temporal"] = {
279482,
},
["Regresso"] = {
360819,
365972,
369285,
369483,
},
["Dissolução"] = {
279492,
312518,
312520,
368161,
373572,
373574,
373575,
373576,
373577,
373621,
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
},
["Teleporte para Boralus"] = {
279520,
},
["Névoa de Sangue"] = {
279525,
1263743,
},
["Genn"] = {
279530,
},
["Passeio Subaquático"] = {
279535,
381321,
},
["Onda de Água Salgada"] = {
279542,
},
["Golpe Ancorante"] = {
279544,
},
["Estado Visual de Sombra"] = {
279551,
},
["Juba Espessa"] = {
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
["Lâminas Revolventes"] = {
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
["Carrinho de Bar"] = {
279639,
281819,
},
["Espírito Vivaz"] = {
279646,
279648,
289335,
},
["Nazmir Raid - Disc Boss - Temp Teleport"] = {
279644,
},
["Pow"] = {
279658,
},
["Carregar Pedaço de Azerita"] = {
279668,
279682,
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
279711,
279713,
312050,
340811,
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
["Energy Gain [DNT]"] = {
279747,
},
["Sair da Máquina Toupeira"] = {
279753,
288162,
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
279779,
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
279791,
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
["Evocar Batata"] = {
279820,
},
["Cavalga-grifo"] = {
279823,
},
["Potencial Ígneo"] = {
279830,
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
279855,
},
["Comandante Supremo"] = {
279879,
279884,
279885,
305599,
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
279911,
279913,
},
["Aterrissagem Forçada"] = {
279912,
},
["Golpe de Palma Aberta"] = {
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
279927,
},
["Sporonite Bomb Achievement Credit"] = {
279931,
},
["Discordant Cadenza Trigger Aura"] = {
279933,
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
["Teleporte para a Base do Elevador"] = {
279964,
},
["Podridão Nóxia"] = {
279994,
},
["Potencializar o Coração"] = {
279969,
279970,
279971,
295708,
},
["Forma Espectral"] = {
1227721,
1229378,
},
["Esvaziar Saco de Alimentos"] = {
279984,
},
["Jogar Pedra Mágica e Divertida"] = {
279995,
},
["Fortalecendo o coração"] = {
280083,
280100,
280150,
280153,
280156,
280424,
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
["Distorcer Magia"] = {
280018,
},
["Cancel Shredder Summon"] = {
280019,
},
["Dragonas Nebulosas"] = {
280020,
},
["Espírito da Matilha"] = {
280021,
280203,
},
["Momento de Glória"] = {
280023,
280209,
280210,
311206,
311207,
311209,
},
["Potencializar Coração"] = {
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
["Eco do Tempo"] = {
280057,
281224,
281225,
281629,
},
["Membro Fétido"] = {
297580,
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
["Estrela de Ferro Kor'kron"] = {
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
["Sinete Abandonado"] = {
280081,
},
["Forma de Val'kyr"] = {
280082,
},
["Gongo Cascasseca"] = {
280086,
},
["Potencialização do Coração"] = {
280087,
296483,
296764,
302907,
},
["Aumento de Nível de Item do Coração de Azeroth"] = {
280094,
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
["Chave de Cela Descartada"] = {
280118,
280124,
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
["Council of Captains Intro Conversation"] = {
280162,
},
["Barragem de Muitas Bombas"] = {
280163,
280662,
280663,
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
["Cosmetic - SitGround and Drink Breakable (Vulpera Gourd)"] = {
280194,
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
["Golpe Furioso Aprimorado"] = {
280270,
383854,
},
["Bruxalsicha"] = {
280271,
},
["Disparar Fogos de Artifício"] = {
280277,
280278,
},
["Aura Revitalizante"] = {
280279,
},
["Adaga nas Costas"] = {
280285,
280286,
},
["Sailor Interact"] = {
280300,
},
["Send Event - Meerah + Kiro Leave Vorrik's Sanctum"] = {
280305,
},
["Obliterar Fogo-fátuo"] = {
280309,
},
["Mordida Escurecida"] = {
280311,
},
["Council of Captains Outro Conversation"] = {
280314,
280341,
280342,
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
280383,
297466,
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
280408,
280409,
},
["Incitar a Matilha"] = {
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
280437,
280613,
288145,
},
["Consertar Bigorna Negra"] = {
280420,
},
["Pavor Esmagador"] = {
281439,
},
["Monstruosidade Macabra"] = {
280428,
},
["Turbilhão de Areia"] = {
280432,
280433,
},
["Liberar Coração de Azeroth"] = {
280431,
},
["Ruína do Rei Drusto"] = {
280434,
280435,
280445,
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
280708,
280709,
},
["Matriz de Laser"] = {
280702,
280703,
280706,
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
280778,
280780,
},
["Credit - Bloodfly"] = {
280578,
},
["Fúria Retaliatória"] = {
280785,
280787,
280788,
},
["Força Combinada"] = {
280848,
},
["Vontade Coletiva"] = {
280830,
280837,
},
["Concentração no Campo de Batalha"] = {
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
280806,
280809,
280810,
},
["Evocar Sábio das Marés"] = {
280599,
280600,
},
["Cabeça d'Água"] = {
280614,
280615,
},
["Poder do Libertador"] = {
280851,
280852,
},
["Última Dádiva"] = {
280860,
280861,
280862,
},
["Juntos Somos Mais Fortes"] = {
280865,
},
["Todos Juntos"] = {
280856,
280858,
},
["Precisão no Campo de Batalha"] = {
280854,
280855,
282720,
},
["Dedicação de Anduin"] = {
280872,
280874,
280876,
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
["Cota de Ferro Barbaresca"] = {
280671,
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
282480,
},
["Saída de Regresso"] = {
280726,
},
["Legion Legendary - Reduces Damage Taken"] = {
280738,
},
["Legion Legendary - Increase Healing Done"] = {
280739,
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
["Prendendo..."] = {
280825,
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
["Fogão a Óleo Yaungol"] = {
281286,
},
["Reproduzir Cena: Piratas Recuam"] = {
281292,
},
["[DNT] The Secret Weapon"] = {
281294,
},
["Crédito de Fetiche Pequeno"] = {
281299,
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
["Não Contestada"] = {
281561,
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
283857,
283858,
285447,
285449,
285450,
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
1256170,
1283695,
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
281674,
281675,
281676,
281678,
281679,
281682,
281684,
281685,
281686,
281688,
281805,
},
["Cosmetic Scene - Ships Attacking Daelin's Gate"] = {
281681,
},
["Boneco Punho de Prata"] = {
281695,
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
},
["Inquietude"] = {
281736,
281738,
281739,
281744,
},
["Flask of Invisibility (DNT)"] = {
281790,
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
["Blood Troll Cannibalize (DNT)"] = {
281885,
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
454437,
454438,
},
["Taunt Proc Aura"] = {
281908,
},
["Peixe Secreto"] = {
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
["Tapa Polido"] = {
281950,
},
["Rasante do Pterrordax"] = {
281954,
289674,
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
281995,
},
["Piranhudo"] = {
281983,
281984,
281985,
281990,
},
["Chibo Ferido"] = {
281994,
},
["Cura Imediata"] = {
281998,
284505,
},
["[DNT] Despawn and Slow Fall"] = {
282006,
282008,
},
["Estilhaçado"] = {
339480,
},
["Reentrar na Luta"] = {
282015,
},
["Flecha de Amor não Dói"] = {
282024,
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
},
["Serpente de Jade"] = {
282033,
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
306803,
459016,
},
["Martelo Íntegro"] = {
282073,
},
["Marreta Divina"] = {
287439,
},
["Philip Carter Tracey - Send Event"] = {
282075,
},
["Pacto dos Loas"] = {
282079,
282080,
},
["Combo Bestial"] = {
282082,
289556,
},
["Esmagamento Bestial"] = {
282083,
283078,
},
["EXPLODOMÁTICO 9000"] = {
282086,
282123,
282125,
286694,
377676,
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
282097,
282108,
},
["Dádiva do Vento"] = {
282098,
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
["Ira de Pa'kul"] = {
282107,
282118,
282827,
283690,
},
["Incorporar Herói: Cavaleiro da Peste"] = {
282111,
},
["Infiltração"] = {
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
329112,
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
},
["Braçadeiras de Cetim do Combatente Sinistro"] = {
282164,
},
["Cinto de Cetim do Combatente Sinistro"] = {
282168,
},
["Tridente do Mar Profundo"] = {
282171,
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
},
["Batida Reverberante"] = {
282179,
282180,
289055,
311116,
372971,
372973,
},
["Sabotar Bombas Pestilentas"] = {
282189,
},
["Míssil Perseguidor Megatômico"] = {
282190,
282212,
282213,
},
["Meias-luvas de Cetim do Combatente Sinistro"] = {
282191,
},
["Botas de Cetim do Combatente Sinistro"] = {
282194,
},
["Carregar Bomba Pestilenta"] = {
282197,
282232,
313308,
},
["Poção das Marés"] = {
282198,
},
["Abomination In Combat Spells"] = {
282201,
},
["Manto de Cetim do Combatente Sinistro"] = {
282204,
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
},
["Incorporar Herói: Guardião do Bosque"] = {
282284,
},
["Guarda-braços de Malha do Combatente Sinistro"] = {
282287,
},
["Cinta de Malha do Combatente Sinistro"] = {
282290,
},
["Orbe Ondanegra"] = {
282295,
},
["Abominable Enrage Ready"] = {
282297,
},
["Evocar Quimera Kaldorei"] = {
282300,
},
["Quimera Kaldorei"] = {
282304,
},
["Perneiras de Malha do Combatente Sinistro"] = {
282302,
},
["Manoplas de Malha do Combatente Sinistro"] = {
282306,
},
["Botinas de Malha do Combatente Sinistro"] = {
282309,
},
["Guarda-braços de Couro do Combatente Sinistro"] = {
282312,
},
["Cinta de Couro do Combatente Sinistro"] = {
282318,
},
["Perneiras de Couro do Combatente Sinistro"] = {
282321,
},
["Manoplas de Couro do Combatente Sinistro"] = {
282324,
},
["Botinas de Couro do Combatente Sinistro"] = {
282327,
},
["Raízes Agarrantes"] = {
354587,
354588,
},
["Bolsa de Bombas de Fumaça"] = {
282333,
282350,
},
["Forma de Gigante do Mar"] = {
282336,
287619,
},
["Cajado Intuitivo do Combatente Sinistro"] = {
282343,
},
["Guardião Bruto"] = {
282348,
},
["Abomination: Summon Vehicle"] = {
282355,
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
},
["Escudo de Força Gnômico"] = {
282401,
},
["Pulso Centelhante"] = {
282406,
284283,
},
["Combat Phase Aura"] = {
282421,
353039,
},
["Escamas Tempestuosas"] = {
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
282554,
282555,
282556,
},
["Shadowy Ghost Visual State, Purple"] = {
282464,
299145,
},
["Impacto Vodu"] = {
282467,
282468,
282469,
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
},
["Agarrão de Vinha"] = {
282507,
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
287817,
},
["Espectro da Morte"] = {
282523,
282526,
},
["Inventar!"] = {
282525,
282539,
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
["Iron Stores - Can Collect"] = {
282550,
},
["Armaria"] = {
282557,
285157,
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
282623,
},
["Explosão de Azerita Instável"] = {
282624,
},
["Forma Incompleta"] = {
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
["Pisão Potente"] = {
282676,
},
["Unlearn Inscription Recipes - Draenor Inscription Not Learned (DNT)"] = {
282677,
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
["Atirar Raio"] = {
282700,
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
295179,
1258176,
},
["Local Transportation - Zuldazar [DNT]"] = {
282744,
},
["O Tecido do Tempo"] = {
282746,
},
["Custódia das Profundezas"] = {
283066,
283070,
283075,
283092,
284772,
284801,
284803,
284806,
286696,
286698,
286701,
292653,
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
["Atordoamento do Golem Inerte"] = {
282764,
},
["Reencantar Vigia das Marés"] = {
282765,
},
["Encantar Vigia das Marés"] = {
282769,
},
["Couro de Naga"] = {
298466,
300797,
300800,
301076,
},
["Tiro de Tanque"] = {
282776,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Special Visual)"] = {
282787,
},
["Ativar Ira de Pa'kul"] = {
282789,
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
["Voo das Fadas"] = {
282799,
},
["Blindagem de Platina"] = {
282801,
},
["Receptáculo Cinzelado do Combatente Sinistro"] = {
282803,
},
["Abotocador do Combatente Sinistro"] = {
282806,
},
["Destruidor de Tempestaço do Combatente Sinistro"] = {
282809,
},
["Angústia Cindida"] = {
282812,
282813,
282814,
},
["Fogo - Grande Visual"] = {
282821,
},
["Evocar Pa'kul"] = {
282822,
},
["Plangência dos Caídos"] = {
282823,
286211,
286212,
286213,
},
["Furtivex 55 Roubado"] = {
282824,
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
},
["Darktide Cannon Death"] = {
282852,
},
["Summon Crawler Mine - Aura"] = {
282856,
},
["Arma de Haste do Combatente Sinistro"] = {
282859,
},
["Estoque do Combatente Sinistro"] = {
282862,
},
["Magilâmina do Combatente Sinistro"] = {
282865,
},
["Quebra-deque do Combatente Sinistro"] = {
282868,
},
["Alfanje do Combatente Sinistro"] = {
282871,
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
},
["Parador da Mina"] = {
282888,
},
["Guarda-braços de Placa do Combatente Sinistro"] = {
282889,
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
["On Deck Cosmetic"] = {
283003,
},
["Evocar Sentinela de Perímetro Reconfigurada"] = {
283007,
},
["Ataque Chocante"] = {
283013,
},
["Pisada na Poça"] = {
283017,
},
["A morte vem de cima"] = {
283019,
},
["Jorro Salobro"] = {
283024,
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
["Evocar Fenda Temporal"] = {
283074,
},
["Feixe Abotocador"] = {
283076,
},
["Escudo de Sal Marinho"] = {
283080,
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
["Increase Size - Cosmetic"] = {
283095,
426033,
449967,
},
["Ub3r-módulo: Bombômatos de Pavio Curto"] = {
283399,
},
["Canalizar Tecelã do Tempo Delormi"] = {
283099,
},
["Segurando Saco de Tesouro + Bandeira Pirata (Vulpera Macho)"] = {
283103,
},
["Explosão do Mecanoide"] = {
283113,
},
["Tostrabuco da Empreendimentos S.A."] = {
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
["Jogar Grogue"] = {
283125,
283138,
},
["Lamento Mortal"] = {
286919,
286920,
},
["Plantando Bomba de Azerita"] = {
283128,
},
["Aumento do Portal do Tempo"] = {
283131,
},
["Redução do Portal do Tempo"] = {
283132,
},
["Energizar Relíquia"] = {
283139,
},
["Braço Magnético"] = {
283143,
283146,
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
286117,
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
["Mão do Mar"] = {
283235,
284525,
},
["Cinta de Placa do Combatente Sinistro"] = {
283239,
},
["Grevas de Placa do Combatente Sinistro"] = {
283242,
},
["Manoplas de Placa do Combatente Sinistro"] = {
283245,
},
["Anims: Stand/Run/Fly/Swim/Walk/Sprint -> Hover"] = {
283246,
},
["Botas de Placa do Combatente Sinistro"] = {
283249,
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
283370,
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
354894,
},
["Vulnerabilidade à Peste"] = {
283495,
},
["Chave de Boca Goblínica Confiscada"] = {
283502,
},
["Consertar Veículo de Cerco"] = {
283506,
},
["Carga Volátil"] = {
283570,
287642,
291184,
291185,
368969,
},
["Fim do Efeito de Delormi Infinita"] = {
283519,
},
["Transição da Revoada Dragônica Infinita"] = {
283531,
},
["Forma de Alce"] = {
283536,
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
["Aturdido"] = {
283640,
284149,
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
["Chamado da Quimera"] = {
283683,
283684,
},
["Ira de Akunda"] = {
283692,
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
["Terra Calcinada"] = {
294563,
294709,
295664,
296375,
},
["Nanocombustão"] = {
283838,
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
["Evocar Magmita Explosiva"] = {
283956,
},
["Poça de Magma"] = {
283957,
},
["Evocar Prisioneiro da Horda"] = {
283963,
283964,
},
["Hold Disenchantable Item (DNT)"] = {
283967,
283968,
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
},
["Play RTC: [TSW] Tyrande's Denial Credit"] = {
284056,
},
["Play RTC: [TSW] Tyrande's Denial"] = {
284057,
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
284262,
288938,
288968,
},
["Genn Sai da Sala de Guerra"] = {
284170,
},
["Eliminar Ponto Final do Raio do AzerMEKA"] = {
284172,
},
["Explosão de Zepelins"] = {
284178,
},
["Ping Kimbul"] = {
284181,
},
["Zap!"] = {
284182,
366684,
391261,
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
},
["Opening Statements Conversation"] = {
284244,
291828,
},
["Barganha de Bwonsamdi"] = {
284245,
289422,
289424,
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
284292,
},
["Vincular Almas"] = {
284276,
284280,
297020,
297021,
},
["Contrato da Brigada da Honra"] = {
284295,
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
284358,
299653,
},
["Procela"] = {
284360,
284361,
284367,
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
},
["Ruína do Mar"] = {
284407,
},
["Encantar Núcleo de Poder Rúnico"] = {
284415,
},
["Solo Abrasador"] = {
425438,
},
["Evocar Orbe Gélido"] = {
284435,
},
["Geração de Aplicação de Selo da Desforra"] = {
284437,
},
["Cena da Morte de Vol'jin"] = {
284444,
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
["Terra Incontida"] = {
398883,
398941,
},
["Aura da Retaliação"] = {
284468,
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
["Ativador da Ira de Krag'wa"] = {
284490,
},
["Desativar Escudo Verde"] = {
284491,
},
["Ativador da Ira de Bwonsamdi"] = {
284492,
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
284503,
292691,
},
["Finalização de Xal"] = {
284504,
},
["Protocolo de Conserto"] = {
284507,
286309,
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
["Animus Concentrado"] = {
284614,
284624,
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
284639,
},
["Return with Bombs Credit"] = {
284641,
},
["Adaga Vazia"] = {
284646,
},
["Aura of Krag'wa"] = {
284650,
284655,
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
286537,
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
285188,
286729,
},
["Salto Meteórico"] = {
284686,
284715,
293439,
296039,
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
285252,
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
["Altar das Tempestades"] = {
284792,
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
284853,
284855,
284861,
284866,
285049,
288926,
},
["Ability Callout Gift of Wind Convo 03"] = {
284850,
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
["Translocation Pedestal Visual (Brackish Orb)"] = {
284931,
},
["Sofrimento em Massa"] = {
284935,
284936,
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
285070,
285071,
285072,
288061,
288109,
288113,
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
353496,
354014,
354301,
363285,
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
},
["Dádiva Concedida"] = {
285062,
},
["Nazjatar Rep Dude 2 - XP Bar"] = {
285065,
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
["Ondulação Marítima"] = {
285118,
287900,
288258,
290692,
290694,
},
["Breu Absoluto - Restaurar"] = {
285137,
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
285210,
285225,
},
["Andar no G.M.O.D."] = {
285182,
285183,
},
["Ping Nathanos"] = {
285189,
289249,
},
["Lâminas Serrilhadas Removíveis"] = {
285191,
},
["Atirar Espinheiro Agarrante"] = {
285219,
285220,
285870,
286149,
286172,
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
285321,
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
285932,
285951,
286110,
295737,
},
["Peste do Fogo"] = {
285346,
285347,
285355,
},
["Uivo da Tempestade"] = {
287144,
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
["Ajuda de Talanji"] = {
285358,
},
["Zênite da Dama Branca"] = {
285360,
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
["Mina de G.U.3.R.R.4."] = {
285377,
1215072,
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
294977,
},
["Luz Petrificante"] = {
285442,
},
["Dádiva de N'Zoth: Obscuridade"] = {
285446,
285457,
285461,
285462,
285465,
285467,
},
["Anel de Gelo"] = {
288213,
305501,
},
["Fluxo Congelado"] = {
285472,
},
["Lança-camisetas"] = {
285473,
285474,
},
["Surto de Jakamita"] = {
285476,
},
["Ferocidade do Skrog"] = {
285483,
},
["Pronto para Usar a Lanterna"] = {
285487,
285938,
},
["Poder dos Bocanera"] = {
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
285500,
},
["Focusing Ruby Visual"] = {
285502,
},
["Arcane Amethyst Visual"] = {
285505,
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
285713,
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
286695,
291156,
},
["Ghost Trap Stealth (DNT)"] = {
285593,
},
["Despertar Sombrio"] = {
285599,
285807,
286784,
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
["Cancelar todo o Ritual Val'kyr"] = {
285633,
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
["Elimina ameaça do outro barco"] = {
285656,
},
["Núcleo de Macacopositor"] = {
285658,
285661,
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
285895,
},
["AI Buff Watcher"] = {
285707,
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
285729,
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
["Water Channel Omni"] = {
285934,
},
["Plantando Explosivos"] = {
285943,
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
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
