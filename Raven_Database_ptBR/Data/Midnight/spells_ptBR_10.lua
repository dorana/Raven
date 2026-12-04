local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "ptBR" then return end

local spells = {
["Trindade"] = {
214205,
290793,
},
["Loop de Ociosidade de Ethel Água Sagaz"] = {
214207,
},
["Inicializar - Mítico"] = {
214209,
},
["Inicializar - LR"] = {
214210,
},
["Loop de Movimento de Ethel Água Sagaz"] = {
214211,
225676,
},
["Evocar Atormentador 01 (Lacaio Diabrete)"] = {
214214,
},
["Evocar Atormentador 02 (Lacaio Diabrete)"] = {
214215,
},
["Evocar Atormentador 03 (Lacaio Diabrete)"] = {
214217,
},
["Evocar Atormentador 04 (Lacaio Diabrete)"] = {
214218,
},
["Evocar Atormentador (Chefe Sátiro)"] = {
214219,
},
["Proteção da Nascente da Noite"] = {
214221,
},
["Maldição Final de Kazaak"] = {
214225,
214292,
387483,
},
["Lâmina em Arco"] = {
214226,
},
["VO Trigger"] = {
214234,
},
["Ilusão a Granel"] = {
214242,
},
["Immortal Soul: Illidan Client-Side Scene - Kayn"] = {
214243,
},
["Proteção do Ritual Gigante"] = {
214246,
},
["Proteção de Atenuação de Vileza Ativada"] = {
214247,
},
["Alha'ara Summoning Conversation"] = {
214250,
},
["Cosmetic Holy Cast"] = {
214252,
},
["Alha'ara Triggers Spirits"] = {
214258,
},
["Tormentas da Tempestade"] = {
214260,
214265,
214273,
214452,
},
["Alma Gasta"] = {
214261,
},
["Choque da Tempestade"] = {
214262,
},
["Execução Demoníaca"] = {
214270,
},
["Sedução Demoníaca"] = {
214271,
},
["Galera do Mumuzinho"] = {
214272,
},
["Senegos Scene"] = {
214276,
},
["Conjuração"] = {
214277,
214283,
355066,
355080,
355082,
},
["Poça de Óleo Pequena"] = {
214280,
214281,
},
["Líder dos Illidari: Saudação Illidari"] = {
214282,
},
["Loop Parado de Ethel Água Sagaz"] = {
214285,
},
["Supressão do Éter"] = {
214286,
218287,
225243,
},
["Conversation: Signal Flare"] = {
214287,
},
["Equipar Arma Recuperada"] = {
214290,
},
["Alha'ara Ergue Barba Salobra"] = {
214291,
},
["Vovó tá Aqui"] = {
214293,
},
["Amarras Demoníacas"] = {
214298,
},
["Corte Crepitante"] = {
214301,
224510,
},
["Millhouse Random Conversation Trigger"] = {
214306,
},
["Espinheira do Pesadelo"] = {
214308,
},
["Cancel Ethel Summon"] = {
214309,
},
["Conversation - TH - Entrance"] = {
214314,
},
["Kill Credit: Emmarel Shadewarden"] = {
214317,
},
["Conversation - TH - Withered Stage 2"] = {
214318,
},
["Recompensa de Vitória de Mar Indócil (Santuário 02)"] = {
214319,
},
["Conversation - TH - One Switch Stage 2"] = {
214321,
},
["Alce de Montaria"] = {
214322,
},
["Deslizamento pelo Tempo"] = {
214324,
},
["Emboscada Torpe"] = {
214328,
214339,
214346,
214348,
215215,
215219,
215253,
},
["Ping Snaggle"] = {
214329,
},
["Cetro das Marés AFK Aura"] = {
214330,
},
["Hunter - Mech Pet Chat"] = {
214331,
},
["Lançar Portal do Demônio"] = {
214332,
},
["Moose Round-Up Area Trigger Entered"] = {
214333,
214347,
},
["Cuidando da Maré"] = {
214334,
},
["Amplificado"] = {
214337,
469272,
469274,
},
["Hunter - Treble Arrives"] = {
214343,
},
["Ping Guardians"] = {
214344,
307843,
312028,
312075,
314887,
},
["Signo de Evocação Superior do Walfrido"] = {
214345,
337020,
},
["Essência do Pesadelo"] = {
214349,
214350,
},
["Ping Boss"] = {
214352,
281704,
},
["Seguidor: Ragnvald Filho de Draco"] = {
214353,
},
["Seguidora: Finna Bjornsdottir"] = {
214354,
},
["Explosão Demoníaca"] = {
214355,
},
["Lançar Boleadeira"] = {
214357,
214473,
214542,
214544,
220419,
220420,
},
["Gancho Demoníaco"] = {
214358,
},
["Anel de Gelo Vil"] = {
214359,
214364,
},
["Bolas Launcher Test"] = {
214360,
},
["Orathis Holding Seed Visual"] = {
214362,
},
["Aquecimento de Cenário de Aquisição do Ladino de Assassinato"] = {
214363,
228927,
},
["Corpo Cristalino"] = {
214366,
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
214392,
214401,
},
["Valewalker Guardian Aura"] = {
214393,
},
["Descarga de Mana"] = {
214394,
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
214403,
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
["Chamas Sufocantes"] = {
214449,
214459,
},
["Pesadelos Envolventes"] = {
214454,
214460,
214462,
214463,
214505,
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
214479,
220467,
220468,
},
["Cristal do Meridiano Radiante"] = {
214482,
},
["Cordão de Maiev, Sacerdotisa da Lua"] = {
214484,
},
["Energize (Longer, DNT)"] = {
214487,
},
["Pesadelo Devorador"] = {
214488,
214490,
},
["Anomalia Retardante"] = {
214489,
214491,
},
["Almas do Pesadelo"] = {
214497,
},
["Conversation - Boss Defeated"] = {
214498,
},
["Fogo do Inferno e Enxofre"] = {
214500,
214503,
214539,
},
["Kill Credit: Unseen Protection"] = {
214504,
},
["Estrelas Ecoantes"] = {
214508,
214519,
226104,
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
214515,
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
["Pesadelo em Colapso"] = {
214540,
214543,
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
["Modificador de Escala 90-110%"] = {
214567,
},
["Desaparecimento de Corine"] = {
214568,
},
["Grilhões de Treinamento da Família Zodyck"] = {
214569,
},
["Skjoldr, Santuário de Ivagont"] = {
214576,
},
["Cascavéis"] = {
214579,
214581,
214641,
240711,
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
["Essência de Sonho: Vale Gris"] = {
214587,
214588,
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
["Essência de Sonho: Floresta do Crepúsculo"] = {
214599,
214601,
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
["Essência de Sonho: Feralas"] = {
214604,
214605,
},
["Potencialização do Caos"] = {
214606,
251328,
383900,
403284,
403287,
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
410631,
410654,
411718,
450138,
450150,
1237083,
1238919,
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
["Essência de Sonho: Terras Agrestes"] = {
214610,
214612,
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
423997,
424000,
424258,
424666,
},
["Rastreador Dormindo"] = {
214617,
},
["Runa de Armadilha de Energia Arcana"] = {
214619,
},
["Punhos de Xalan, o Temido"] = {
214620,
},
["Fortitude do Senhora da Guerra"] = {
214622,
214624,
},
["Estouro de Chama Sombria"] = {
214627,
214628,
242554,
242555,
242565,
242643,
242644,
406783,
1257799,
1257802,
},
["Setas Despedaçadoras"] = {
214629,
},
["Aura da Armadilha de Energia Arcana"] = {
214630,
},
["Inspiração de Dejahna"] = {
214633,
214637,
281456,
},
["Seta de Ébano"] = {
214634,
214851,
228599,
257537,
257538,
284752,
284815,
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
["Escamas Metálicas"] = {
214643,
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
["Bandagem Abençoada"] = {
214689,
227820,
228760,
259483,
259484,
},
["Blindagem Quebradiça"] = {
214691,
},
["Placas Ressonantes"] = {
214693,
214698,
214700,
214704,
},
["Abraço de Firix"] = {
214694,
214705,
234689,
234693,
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
["Raiva da Tempestade"] = {
214713,
217365,
},
["Pegada Vil e Teleporte"] = {
214719,
214730,
214751,
},
["As presas de Ashamane - Abandonar"] = {
214722,
214724,
214727,
},
["Entrar em Ventobravo"] = {
214723,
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
214747,
214748,
214749,
214757,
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
["Ébano Gélido"] = {
214775,
},
["Tá Frio Lá Fora"] = {
214776,
},
["Fragmento Serrilhado"] = {
214777,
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
470374,
},
["Scrolls Conversation"] = {
214788,
},
["Limpa-fundos Abissais d'Água Salgada"] = {
214791,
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
214814,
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
["Drenar Futuro"] = {
214834,
},
["Confrontation at the Black Temple: Step 01 Completed Conversation - Part 1"] = {
214835,
},
["Barril Flamejante"] = {
214852,
},
["Dummy Tooltip and General Passive"] = {
214859,
214863,
214866,
214867,
},
["Feras do Pesadelo"] = {
214876,
},
["Nevoeiro Aprisionante"] = {
214877,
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
["Aliadas da Natureza Corrompidas"] = {
214884,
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
["Envolto em gelo"] = {
214962,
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
["Bolha Gasosa"] = {
214971,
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
214993,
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
["Pausar o Tempo"] = {
215005,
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
["Aceitar Missão: A Sina do Andarilho do Vale"] = {
215021,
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
["Restos Mágicos"] = {
215043,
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
["As Paredes Caíram"] = {
215057,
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
215068,
215069,
215074,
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
215090,
215157,
},
["Experimento"] = {
215093,
},
["Vértebras de Naj'entus"] = {
215096,
227201,
227203,
},
["Teleportar: Para fora da Câmara de Alodi"] = {
215097,
},
["Lançar Zagaia"] = {
215106,
373924,
},
["Missão cumprida: A Sina do Andarilho do Vale"] = {
215108,
},
["Os Regicidas"] = {
215112,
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
["Gosma em Solidificação"] = {
215120,
215126,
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
["Regurgitação Fétida"] = {
215127,
224437,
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
247414,
284298,
284739,
284742,
284975,
360173,
435393,
1217320,
1219667,
},
["Campeã: Kor'vas Sangrespinho"] = {
215148,
},
["Olhos Caídos de Raddon"] = {
215149,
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
["Hipogrifo Esquecido"] = {
215159,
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
["Vigor do Deus do Trovão"] = {
215176,
},
["Jeremy's Test Decal"] = {
215180,
},
["Chamas do Fosso"] = {
215183,
},
["Atirar Lança"] = {
215185,
215187,
259603,
259608,
259609,
},
["Gurglrgmrgl!"] = {
215186,
223412,
},
["Gut Fish - Visual"] = {
215190,
},
["Gema Estranha"] = {
215193,
227164,
},
["Fiar Gradual"] = {
215196,
215197,
215198,
},
["Pergaminho da Runa de Gelo"] = {
215199,
215208,
},
["Atravancar"] = {
215204,
},
["Colhendo Água Arcana"] = {
215207,
},
["Último Suspiro de Anund"] = {
215209,
215210,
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
["Impacto Emborcador"] = {
215236,
},
["Emborcar"] = {
215237,
215283,
231200,
},
["Pergaminho da Runa Calcinante"] = {
215239,
215240,
},
["Kill Credit: Blacksmith Kyriel"] = {
215242,
},
["Fale com PNJ"] = {
215243,
},
["Pergaminho da Runa do Meridiano"] = {
215244,
215246,
215249,
},
["Varredor Automático"] = {
215245,
215252,
},
["Mortalha dos Naglfar"] = {
215247,
215248,
},
["Sedução da Mãe Shahraz"] = {
215250,
236523,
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
["Ecos Frágeis"] = {
215266,
225281,
225292,
225294,
225297,
225298,
225366,
429020,
},
["Eco Frágil"] = {
215267,
215270,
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
413593,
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
215294,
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
["Boost 2.0 - Creatre - Pyroblast Caster - Spawn Actions"] = {
215305,
},
["Açoite de Dor"] = {
215306,
},
["AI Cast - Felblaze Oil"] = {
215308,
},
["Aplicando"] = {
215309,
298668,
319666,
319697,
319698,
319699,
445523,
1255295,
1261058,
1266227,
},
["Óleo Brasavil"] = {
215310,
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
215315,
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
["Caixote Inconspícuo"] = {
215329,
},
["Coordenar"] = {
215333,
},
["Toque do Éter"] = {
215334,
254066,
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
296176,
426061,
426063,
426064,
426066,
428943,
429491,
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
["Infortúnio dos Fenecidos"] = {
215369,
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
215410,
215415,
215427,
215432,
215445,
215446,
215447,
215487,
226530,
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
215435,
215448,
451546,
451564,
},
["Convecção"] = {
215440,
215441,
372083,
372085,
372086,
416715,
},
["Peçonha Necrótica"] = {
215443,
215449,
215451,
215452,
215459,
215460,
215461,
215464,
215469,
218831,
233434,
259369,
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
["Expelir Sombras"] = {
215466,
215471,
215475,
234217,
234283,
234529,
234875,
},
["Sombra Desmoronante"] = {
215467,
215476,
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
["Poço do Espírito"] = {
215484,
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
["Indumentária: Armadura de Placas do Gladiador Brutal"] = {
215490,
},
["Aparição Fantasmagórica"] = {
215491,
},
["Ruptura Violenta"] = {
215503,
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
["Armamentos do Desafiante de Draenor"] = {
215536,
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
["Mestre Artífice Tumulasa"] = {
215545,
},
["Protect Lyana: Participation Aura"] = {
215548,
},
["Kill Credit: Protect Lyana"] = {
215549,
},
["Sedução Fantasmagórica"] = {
215552,
},
["Fim de Evento"] = {
215554,
1230112,
},
["Rataranhão"] = {
215558,
},
["Coruja Pigmeia"] = {
215560,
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
215576,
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
215582,
222037,
222996,
222997,
269256,
},
["Malace nas Terras Vraikalen: Aliança - Taxi Dalaran Desaprendido --> Valdisdall"] = {
215595,
},
["Malace nas Terras Vraikalen: Horda- Taxi Dalaran Desaprendido --> Valdisdall"] = {
215597,
},
["Encantamento Sagrado"] = {
215598,
215601,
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
220288,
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
217824,
},
["Vingança do Justicar"] = {
215661,
408394,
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
["Secreção Turva"] = {
215678,
215683,
215717,
},
["Phin Ping - Open Cocoon"] = {
215682,
},
["Conversation - God-King Scene"] = {
215685,
216972,
},
["Entrar no Castelo Violeta"] = {
215687,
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
["Cria Amplificador Arcano"] = {
215740,
},
["Uivo Agonizante"] = {
215742,
},
["Revelar Demônio"] = {
215743,
},
["Afiar Espada"] = {
215744,
},
["Cria de Serpentrix"] = {
215745,
215750,
358859,
},
["Grito Desnorteante"] = {
215746,
},
["Sucção"] = {
215749,
219647,
239477,
},
["Organizador de Partículas"] = {
215751,
},
["Tiro Incapacitante"] = {
215755,
215756,
},
["Pedrex"] = {
215757,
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
["Flamescama"] = {
215766,
215767,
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
215820,
215825,
251355,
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
["Evoca Familiares Vis"] = {
215842,
},
["Zone Support - All Zones / Building Activation Manager"] = {
215843,
},
["Familiar Vil"] = {
215844,
215847,
},
["Esporos Dispersos"] = {
215845,
},
["Bolsa de Seis Almas"] = {
215850,
215853,
215858,
215865,
215866,
215867,
215868,
215869,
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
215860,
215872,
215876,
},
["Sombras Espreitadoras"] = {
215861,
215873,
215883,
436950,
436996,
},
["Evento: Jogador para Vargoth"] = {
215862,
},
["Aura: Vargoth Ping Player"] = {
215863,
},
["Marés Altas"] = {
215874,
218554,
242458,
268027,
440293,
1283141,
1283142,
1283144,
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
["Máter dos Diabretes - Construir Diabrete Aleatório"] = {
215892,
},
["Fingir de Morto Permanente (Queimado v2)"] = {
215899,
},
["Energia Volátil"] = {
215902,
215908,
215913,
215917,
230236,
230241,
230242,
451303,
1255489,
},
["Explosão do Orbe Vil"] = {
215905,
},
["Pedra de Vida de Iralma"] = {
215909,
},
["Varinha de Hadggar v2"] = {
215910,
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
["Botas da Eficiência"] = {
215915,
},
["Roupa Emergencial de Pirata"] = {
215916,
},
["Truthguard Area Trigger"] = {
215919,
227258,
254055,
},
["Nova Guardiã"] = {
215921,
},
["Ver Orik Fidélio"] = {
215922,
215924,
},
["Ver Travard"] = {
215926,
215927,
},
["Rastejante Explosivo"] = {
215929,
},
["Ver Efrina"] = {
215930,
215932,
},
["Ver Tahu"] = {
215933,
215934,
},
["Livro de Insultos Levemente Amassado"] = {
215935,
},
["Sugar Alma"] = {
215936,
215938,
215940,
304164,
},
["Centelha da Varinha"] = {
215937,
},
["Cosmetic - Holy Glow"] = {
215939,
},
["Conduíte da Alma"] = {
215941,
215942,
362298,
362428,
362436,
362437,
},
["Pústula Doentia"] = {
215943,
215945,
215946,
215950,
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
215956,
215964,
215965,
216010,
216011,
216012,
216013,
216014,
216015,
},
["Curiosidade de Xavier"] = {
215957,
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
215971,
215975,
},
["Pesadelo Carniceiro"] = {
215973,
215988,
465266,
466079,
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
215993,
235984,
235992,
},
["Transformar em Fenecido"] = {
215994,
},
["Olhar de Odyn"] = {
215997,
},
["_JKL - Aciton Set Focus Bug"] = {
215998,
},
["Caos Corruptor"] = {
216009,
245510,
246591,
246592,
249077,
254614,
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
260585,
262248,
279035,
281780,
369031,
400608,
427468,
427474,
428691,
441897,
},
["Ferida Volátil"] = {
216024,
},
["Zona de Éter"] = {
216026,
216027,
465283,
465284,
},
["Campeão: Belath Aurolume"] = {
216031,
},
["Evoca Lorde Maximiliano Tyrosus"] = {
216037,
216261,
},
["Item Aura"] = {
216042,
},
["Chama Terrível"] = {
216043,
},
["Grito dos Atormentados"] = {
216044,
},
["Indumentária: Malha Encadeada da Cruzada Escarlate"] = {
216045,
},
["Indumentária: Escama da Cruzada Escarlate"] = {
216046,
},
["Evoca Guviena"] = {
216056,
216057,
},
["Perseverança do Mártir do Ébano"] = {
216059,
237844,
},
["Evoca Arquimago Vargoth"] = {
216060,
},
["Sombra do Perscrutador"] = {
216066,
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
["Starting Area Marker (H)"] = {
216079,
},
["O Arquimago Vargoth está próximo"] = {
216080,
},
["Esquilo-Bomba Mecânico"] = {
216085,
216092,
216093,
},
["Batida Descontrolada"] = {
216088,
},
["Ritssyn Esgardechama"] = {
216089,
},
["Ora, nozes!"] = {
216099,
},
["Impacto Descontrolado"] = {
216110,
216111,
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
269973,
},
["Corrupção Sanguínea"] = {
216128,
252595,
252600,
253579,
255045,
255705,
262987,
277048,
454007,
},
["Presa Corrompida"] = {
216129,
},
["Evocar Tentáculo com Olho Contraído"] = {
216131,
216132,
},
["Caça-Mortalhas"] = {
216133,
},
["Esgardechama"] = {
216139,
},
["Dança das Penas"] = {
216142,
216198,
216205,
},
["Distorção Infinita"] = {
216146,
},
["Natureza Flamejante"] = {
216152,
216159,
},
["Gêmeas Eredar"] = {
216153,
216156,
216162,
},
["Evocar as Gêmeas Eredar"] = {
216154,
},
["Lady Látega"] = {
216157,
},
["Grã-bruxa Alythessa"] = {
216160,
},
["Teleporte do Solo do Óculus"] = {
216163,
},
["Batida Almavil"] = {
216164,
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
216186,
},
["Evoca Cristais Pulsantes"] = {
216193,
},
["Seta de Alma Sombria"] = {
216210,
},
["Conversation - Vydhar Flavor"] = {
216211,
},
["Voar para Tenda Tirocerto"] = {
216213,
216216,
},
["Foco Ritual"] = {
216215,
216223,
216226,
216529,
216530,
216534,
},
["Resolução Fulgurante"] = {
216227,
},
["Signo do Poder"] = {
216228,
216229,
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
["Lambida de Chamas"] = {
216267,
228226,
228227,
228228,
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
["Visão Restrita"] = {
216277,
216289,
},
["Gelando Osso"] = {
216291,
216294,
},
["Até o Fim"] = {
216293,
},
["Impacto Enregelado"] = {
216296,
216304,
},
["Evocar Pedregulho"] = {
216297,
},
["Evocar Estilhaço"] = {
216298,
},
["Ímpeto de Essência"] = {
216303,
},
["Pedra da Alma dos Filhos da Noite"] = {
216307,
233595,
233621,
235223,
},
["O Punho de Prata"] = {
216318,
},
["Comer Sentado"] = {
216322,
262289,
},
["Cruzado Vingador"] = {
216331,
216371,
281465,
394088,
},
["Ensopado de Batata"] = {
216333,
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
["Signo: Dragão"] = {
216344,
},
["Signo: Caçador"] = {
216345,
},
["Costelas"] = {
216347,
216354,
},
["Bombardeio Arcano"] = {
216349,
216350,
216351,
291230,
332892,
352556,
384581,
424951,
424953,
458423,
458433,
458438,
458439,
458444,
472723,
472734,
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
["Purificante"] = {
216384,
251657,
},
["Carregando Dois Barris"] = {
216397,
217943,
},
["Runa Purificada"] = {
216403,
216404,
251665,
251666,
},
["Profanação Torpe"] = {
216408,
},
["Expurgo da Sombra"] = {
216409,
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
["Imbuir a Luz"] = {
216418,
},
["Barra de Feitiço de Sacerdote Sagrado"] = {
216419,
},
["Explosão de Fogo"] = {
216427,
216428,
216429,
},
["\"Terceiro-Vento\""] = {
216431,
},
["Punho Gélido"] = {
216432,
259323,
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
["Mão do Julgamento"] = {
216444,
},
["Cancel Eitrigg Aura"] = {
216447,
},
["Mova-se como ninguém: Rastros do Diabrete Sorrateiro"] = {
216454,
},
["Bolha Salobra"] = {
216456,
216460,
216462,
297324,
297333,
297335,
297338,
297396,
297397,
297398,
297402,
302989,
302992,
303272,
303276,
},
["Instabilidade de Estilhaço"] = {
216457,
1260264,
1260269,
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
["Faz Nevar"] = {
216467,
},
["Poção de Água Salgada"] = {
216468,
},
["Expressão - MãosFechadas"] = {
216469,
},
["Conversation: Emmarel End Speech"] = {
216477,
218560,
},
["Esmagão Energético"] = {
216478,
216485,
216495,
216498,
},
["Juramento"] = {
216483,
216502,
},
["Evocar Dalton"] = {
216497,
},
["Caos Infinito"] = {
216501,
278442,
278473,
278477,
317627,
317630,
317631,
317634,
317699,
},
["Cancel Dalton Aura"] = {
216503,
},
["Onda Esmagadora"] = {
216504,
216507,
216517,
276984,
276985,
276986,
276988,
375385,
},
["Cosmetic - Kathra Beam State"] = {
216505,
},
["Gambito da Chama Negra"] = {
216506,
216509,
216992,
216995,
217000,
217006,
},
["Sorte Celestial"] = {
216519,
216521,
},
["Demonology Skull Visual Test"] = {
216524,
},
["A Oferta Final: Evocar Kil'jaeden"] = {
216525,
},
["Óculos da Visão Cervejárica XL"] = {
216526,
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
["Indumentária: Conjunto de Placas do Gladiador Pugnaz"] = {
216541,
216542,
},
["Indumentária: Conjunto de Medoplacas do Gladiador Pugnaz"] = {
216543,
216544,
},
["Indumentária: Conjunto em Escamas do Gladiador Pugnaz"] = {
216545,
216546,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Pugnaz"] = {
216547,
216548,
},
["Indumentária: Armadura Encadeada do Gladiador Pugnaz"] = {
216549,
216550,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Pugnaz"] = {
216551,
216552,
},
["Indumentária: Armadura de Pele de Ferro do Gladiador Pugnaz"] = {
216553,
216554,
},
["Indumentária: Armadura de Couro do Gladiador Pugnaz"] = {
216555,
216556,
},
["Indumentária: Armadura de Seda do Gladiador Pugnaz"] = {
216557,
216558,
},
["Indumentária: Armadura de Cetim do Gladiador Pugnaz"] = {
216559,
216560,
},
["Indumentária: Armadura de Tramavil do Gladiador Pugnaz"] = {
216561,
216562,
},
["Cosmetic - Demonic Circle - Teleport Visual"] = {
216563,
},
["Indumentária: Armadura Encadeada do Combatente Primevo"] = {
216565,
216566,
},
["Indumentária: Armadura de Couro de Dragão do Combatente Primevo"] = {
216567,
216568,
},
["Indumentária: Conjunto de Medoplacas do Combatente Primevo"] = {
216569,
216570,
},
["Indumentária: Armadura de Tramavil do Combatente Primevo"] = {
216571,
216572,
},
["Indumentária: Armadura de Pele de Ferro do Combatente Primevo"] = {
216573,
216574,
},
["Indumentária: Armadura de Couro do Combatente Primevo"] = {
216575,
216576,
},
["Indumentária: Conjunto de Placas do Combatente Primevo"] = {
216577,
216578,
},
["Indumentária: Armadura de Cota Anilhada do Combatente Primevo"] = {
216579,
216580,
},
["Indumentária: Armadura de Cetim do Combatente Primevo"] = {
216581,
216582,
},
["Indumentária: Conjunto em Escamas do Combatente Primevo"] = {
216583,
216584,
},
["Indumentária: Armadura de Seda do Combatente Primevo"] = {
216585,
216586,
},
["Indumentária: Armadura Encadeada do Gladiador Primevo"] = {
216587,
216588,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Primevo"] = {
216589,
216590,
},
["Indumentária: Conjunto de Medoplacas do Gladiador Primevo"] = {
216591,
216592,
},
["Indumentária: Armadura de Tramavil do Gladiador Primevo"] = {
216593,
216594,
},
["Indumentária: Armadura de Pele de Ferro do Gladiador Primevo"] = {
216595,
216596,
},
["Indumentária: Armadura de Couro do Gladiador Primevo"] = {
216597,
216598,
},
["Indumentária: Conjunto de Placas do Gladiador Primevo"] = {
216599,
216600,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Primevo"] = {
216601,
216602,
},
["Indumentária: Armadura de Cetim do Gladiador Primevo"] = {
216603,
216604,
},
["Indumentária: Conjunto em Escamas do Gladiador Primevo"] = {
216605,
216606,
},
["Indumentária: Armadura de Seda do Gladiador Primevo"] = {
216607,
216608,
},
["Visitantes Inesperados: Caria e Varedis Saem"] = {
216609,
},
["Indumentária: Armadura Encadeada do Combatente Pugnaz"] = {
216610,
216611,
},
["Indumentária: Armadura de Couro de Dragão do Combatente Pugnaz"] = {
216612,
216613,
},
["Indumentária: Conjunto de Medoplacas do Combatente Pugnaz"] = {
216614,
216615,
},
["Indumentária: Armadura de Tramavil do Combatente Pugnaz"] = {
216616,
216617,
},
["Indumentária: Armadura de Pele de Ferro do Combatente Pugnaz"] = {
216618,
216619,
},
["Indumentária: Armadura de Couro do Combatente Pugnaz"] = {
216620,
216621,
},
["Indumentária: Conjunto de Placas do Combatente Pugnaz"] = {
216622,
216623,
},
["Indumentária: Armadura de Cota Anilhada do Combatente Pugnaz"] = {
216624,
216625,
},
["Indumentária: Armadura de Cetim do Combatente Pugnaz"] = {
216626,
216627,
},
["Indumentária: Conjunto em Escamas do Combatente Pugnaz"] = {
216628,
216629,
},
["Indumentária: Armadura de Seda do Combatente Pugnaz"] = {
216630,
216631,
},
["Armadura Encadeada do Combatente Indomado"] = {
216632,
216633,
},
["Indumentária: Armadura de Couro de Dragão do Combatente Indomado"] = {
216634,
216635,
},
["Indumentária: Conjunto de Medoplacas do Combatente Indomado"] = {
216636,
216637,
},
["Indumentária: Armadura de Tramavil do Combatente Indomado"] = {
216638,
216639,
},
["Indumentária: Armadura de Pele de Ferro do Combatente Indomado"] = {
216640,
216641,
},
["Indumentária: Armadura de Couro do Combatente Indomado"] = {
216642,
216643,
},
["Indumentária: Conjunto de Placas do Combatente Indomado"] = {
216644,
216645,
},
["Indumentária: Armadura de Cota Anilhada do Combatente Indomado"] = {
216646,
216647,
},
["Indumentária: Armadura de Cetim do Combatente Indomado"] = {
216648,
216649,
},
["Indumentária: Conjunto em Escamas do Combatente Indomado"] = {
216650,
216651,
},
["Indumentária: Armadura de Seda do Combatente Indomado"] = {
216652,
216653,
},
["Indumentária: Armadura Encadeada do Gladiador Indomado"] = {
216654,
216655,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Indomado"] = {
216656,
216657,
},
["Indumentária: Conjunto de Medoplacas do Gladiador Indomado"] = {
216658,
216659,
},
["Indumentária: Armadura de Tramavil do Gladiador Indomado"] = {
216660,
216661,
},
["Indumentária: Armadura de Pele de Ferro do Gladiador Indomado"] = {
216662,
216663,
},
["Indumentária: Armadura de Couro do Gladiador Indomado"] = {
216664,
216665,
},
["Indumentária: Conjunto de Placas do Gladiador Indomado"] = {
216666,
216667,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Indomado"] = {
216668,
216669,
},
["Indumentária: Armadura de Cetim do Gladiador Indomado"] = {
216670,
216671,
},
["Indumentária: Conjunto em Escamas do Gladiador Indomado"] = {
216672,
216673,
},
["Indumentária: Armadura de Seda do Gladiador Indomado"] = {
216674,
216675,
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
["Pulso Frígido"] = {
216697,
460623,
},
["Fingir e Voltar à Vida"] = {
216709,
},
["Alma Atormentada Consumir"] = {
216714,
},
["Estouro Etéreo"] = {
216718,
1235362,
1271479,
1295237,
1295243,
},
["Anel de Sombras"] = {
216723,
216725,
216726,
216727,
216728,
},
["Arsenal: Armas do Combatente Primevo"] = {
216729,
216730,
},
["Arsenal: Armas do Combatente Pugnaz"] = {
216731,
216732,
},
["Arsenal: Armas do Combatente Indomado"] = {
216733,
216734,
},
["Arsenal: Armas do Gladiador Primevo"] = {
216735,
216736,
},
["Arsenal: Armas do Gladiador Indomado"] = {
216738,
216739,
},
["Arsenal: Armas do Gladiador Pugnaz"] = {
216740,
216741,
},
["Poder Excessivo"] = {
216745,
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
234686,
235047,
235048,
235049,
235050,
345067,
},
["Expulsão de Energia"] = {
216763,
216765,
216766,
216770,
216771,
216772,
216779,
386077,
386338,
},
["Brasa Vil"] = {
216768,
216781,
216794,
227446,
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
["Dança dos Espinhos"] = {
216796,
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
["Poção do Desafio"] = {
216802,
},
["Poção da Invisibilidade Trivial"] = {
216805,
},
["Salto Maléfico"] = {
216808,
216834,
},
["Poção dos Sentidos Aguçados"] = {
216810,
},
["Projeção Espiritual"] = {
216816,
},
["Você faz bang!"] = {
216817,
216822,
},
["Ashildir Capturada"] = {
216818,
},
["Arroba de Maçãs"] = {
216827,
},
["Noitose"] = {
216830,
216832,
216877,
216878,
219334,
},
["Evocar Constructo"] = {
216835,
252240,
313731,
365779,
},
["Resíduo de Luz"] = {
216837,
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
1266403,
},
["Devorar Barata"] = {
216854,
},
["Protegido pela Luz"] = {
216855,
216857,
},
["Aura: Remoção do Guardião Vargoth"] = {
216858,
},
["Perplexidade Fúngica"] = {
216859,
},
["Julgamentos do Puro"] = {
216860,
216869,
217848,
355858,
355867,
356047,
},
["Credit - Ritual Stone Destroyed"] = {
216863,
},
["Absorver Aethril"] = {
216865,
},
["Sedativo Temporário"] = {
216867,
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
216909,
217039,
},
["Onda de Medo"] = {
216911,
216917,
216919,
249246,
249248,
},
["Ondas de Medo"] = {
216916,
249250,
},
["Frasco de Mana de Kel'danath"] = {
216918,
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
["Agarrar Núcleo de Força"] = {
216932,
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
["Somente Interno - Criar Tropas de Bruxo"] = {
216989,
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
["Nuvem Letárgica"] = {
217012,
249240,
356985,
360229,
360235,
360239,
360260,
},
["Teleporte para Covil de Kyrtos"] = {
217015,
},
["Sentidos Amplificados"] = {
217016,
},
["Letárgico"] = {
217017,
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
217040,
217043,
217044,
249242,
249244,
249245,
},
["Remanente Devorador"] = {
217046,
217048,
217054,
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
["Erupção de Mana"] = {
217085,
225404,
405870,
1226383,
1226431,
},
["Proteção Letárgica"] = {
217086,
},
["Golpe das Lâminas Gêmeas"] = {
217087,
},
["Apunhalada Perfurante"] = {
217091,
},
["Loucura Sombria"] = {
217093,
249228,
},
["Conheça sua presa"] = {
217094,
},
["Raiva Faminta"] = {
217095,
},
["Brilhoso"] = {
217096,
225822,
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
["Cúpula do Trovão"] = {
217114,
217115,
217116,
217117,
217118,
},
["Nevoeiro Arrepiante"] = {
217119,
217121,
217122,
217125,
217126,
217130,
},
["Cosmetic - Daze (Head Swirl, Looping)"] = {
217120,
},
["Vento Vivo"] = {
217123,
217127,
217129,
217131,
217139,
217141,
},
["Espinhos do Pesadelo"] = {
217124,
217132,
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
["Tomo das Ilusões - Azeroth"] = {
217151,
},
["Surfe Lunar"] = {
217153,
217155,
281521,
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
1264014,
1264044,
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
["Desembaraçar"] = {
217165,
},
["Conheça sua presa - Mecânico"] = {
217168,
},
["Caçador Mecânico"] = {
217170,
},
["Tomo das Ilusões - Terralém"] = {
217171,
},
["Tomo das Ilusões - Nortúndria"] = {
217172,
},
["Tomo das Ilusões - Cataclismo"] = {
217173,
},
["Tomo das Ilusões - Lordes Elementais"] = {
217174,
},
["Tomo das Ilusões - Pandária"] = {
217175,
},
["Tomo das Ilusões - Segredos dos Shado-Pan"] = {
217177,
},
["Retroceder Ferimentos"] = {
217178,
},
["Agarrar Fenecido"] = {
217179,
220642,
220646,
220648,
},
["Tomo das Ilusões - Draenor"] = {
217180,
},
["Ularogg Cosmetic"] = {
217181,
},
["Torrente de Vento"] = {
217182,
217190,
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
["Filhote de Arraia"] = {
217218,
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
["Torrente Descontrolada"] = {
217229,
},
["Azedo!"] = {
217232,
},
["Intro Jump"] = {
217233,
217234,
},
["Ciclone Libertado"] = {
217239,
217276,
217279,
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
["Jorro Massivo"] = {
217249,
217277,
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
["Ilusão: Fogo Solar"] = {
217257,
},
["Ilusão: Congelar Alma"] = {
217258,
},
["Teleporte - Arcada Pedranegra"] = {
217259,
},
["Ilusão: Proteção de Lâmina"] = {
217261,
},
["Ilusão: Colosso"] = {
217265,
},
["Ilusão: Marca da Lua Negra"] = {
217267,
},
["Folhacardo - Levanta Folha-de-sonho"] = {
217268,
},
["Ilusão: Marca da Mão Despedaçada"] = {
217269,
},
["Ilusão: Marca dos Olhos Sangrentos"] = {
217270,
},
["Ilusão: Marca da Rocha Negra"] = {
217271,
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
["Thistleleaf Cluster Guard - Conversation"] = {
217293,
},
["Banana"] = {
217294,
255123,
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
["Rajada Concentrada"] = {
217338,
217340,
217341,
217345,
241773,
241775,
},
["Falha em Forçar Lançamento"] = {
217339,
},
["Teia Torpe"] = {
217342,
256401,
261911,
434828,
434830,
435466,
439205,
},
["Evocar Mascote Apata para Voar para Alta Montanha"] = {
217343,
},
["Eletrificar"] = {
217344,
217352,
247542,
250078,
294239,
297861,
304746,
304747,
},
["Força do Vento"] = {
217347,
217348,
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
["Vórtice Turbulento"] = {
217360,
217361,
217362,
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
["Ataques Uivantes"] = {
217398,
217401,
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
217414,
225091,
225094,
225095,
424359,
},
["Tormenta Vil"] = {
217417,
217421,
217424,
217425,
217728,
217729,
217730,
217731,
},
["Ilusão: Pesadelo"] = {
217435,
},
["Aceleração da Câmara de Amadurecimento"] = {
217437,
217438,
},
["Ilusão: Cronos"] = {
217440,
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
["Ilusão: Gelo da Morte"] = {
217453,
},
["Espíritos Espirituais"] = {
217461,
},
["Fase Elya"] = {
217472,
217619,
},
["Olhar de Collidus, o Observador Dimensional"] = {
217473,
217474,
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
["Saison Tempestuosa"] = {
217481,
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
["Bock Gordok"] = {
217489,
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
217495,
231363,
334417,
},
["Fragmento da Prisão do Traidor"] = {
217496,
217500,
},
["Cerveja Vermelha como Sangue de Mannoroth"] = {
217504,
},
["Stomp Fruit Success Dialog Trigger"] = {
217506,
223158,
},
["Luz de Tich"] = {
217507,
},
["Fixação"] = {
217508,
327902,
337617,
340797,
340827,
343496,
357161,
425020,
428993,
439830,
439884,
439886,
440189,
442250,
442251,
445553,
445554,
446268,
446271,
465365,
},
["The Invasion of Niskara: Step 01 - Summon Fel Bat Rescue Vehicle"] = {
217513,
},
["Mácula Transbordante"] = {
217517,
217518,
217527,
217529,
},
["Pilares do Portal Negro"] = {
217519,
217551,
337065,
337096,
346499,
346500,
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
["Fonte Volátil"] = {
217553,
},
["Estouro Caótico"] = {
217554,
217555,
217590,
217715,
223421,
223422,
223424,
223425,
223428,
289393,
290358,
426771,
426786,
1214959,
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
217581,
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
217583,
395650,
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
["Flamavil Viva"] = {
217593,
217595,
217600,
},
["Build Troop - Warlock A - Black Harvest Invokers"] = {
217594,
},
["Chapéu Místico de Calouro"] = {
217597,
},
["Enigmas Concluídos - Manter"] = {
217606,
},
["Brewmaster - General Trigger 50"] = {
217608,
},
["Triturar Cristal"] = {
217613,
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
217634,
217642,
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
["Tomo das Ilusões: Segredos dos Shado-Pan"] = {
217651,
},
["Cristais do Meridiano Pequenos"] = {
217652,
},
["Tomo das Ilusões: Draenor"] = {
217655,
},
["Bunny de Aparecimento da Nascente da Noite"] = {
217656,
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
["Requisite a Visita do Mestre"] = {
217668,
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
222192,
222200,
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
["Arremessar Salsicha"] = {
217685,
},
["Impacto de Arremessar Salsicha"] = {
217686,
},
["Refeição Conjurada de Meryl"] = {
217687,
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
["Dever de Casa Extra"] = {
217704,
217821,
},
["Efeito Encontro"] = {
217706,
},
["Detenção!"] = {
217707,
},
["Famoso Chapéu de Salsicha do Gravil Trança d'Oiro"] = {
217708,
},
["Iniciar Inferno de Balas"] = {
217709,
217711,
217712,
217713,
217714,
},
["Expulso!"] = {
217710,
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
["Incineratus"] = {
217724,
217726,
217732,
217737,
},
["Bombardeio Orbital"] = {
217734,
217736,
222182,
},
["Manto de Chamas Vis"] = {
217735,
217741,
},
["Investida do Javali"] = {
217738,
},
["Rasgo Arcano"] = {
217739,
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
225022,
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
["Ilusão: Runa da Gelâmina"] = {
217776,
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
217786,
217787,
217788,
219638,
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
["Poço Gravitacional Vil"] = {
217809,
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
["Recuperando Fu Zan"] = {
217814,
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
["Pulso Volátil"] = {
217826,
217940,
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
["Isca Hipermagnética"] = {
217835,
},
["Sardinha Aurifágica"] = {
217836,
},
["Globo de Cola Grudenta à Beça"] = {
217837,
},
["Gerador de Microvórtices"] = {
217838,
},
["Cristal dos Desejos"] = {
217839,
},
["Agente de Ligação Alquímico"] = {
217840,
},
["Varinha da Sucção"] = {
217841,
225104,
},
["Estrela-do-mar na Corda"] = {
217842,
},
["Criar Frasco de Energia da Nascente da Noite"] = {
217843,
},
["Aparato Recolhedor Portátil"] = {
217844,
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
["Desvele as Runas"] = {
217857,
},
["Runas de Anteparo"] = {
217858,
217859,
},
["Ativar Cela 3-5x1"] = {
217865,
},
["Marca de Sigvid"] = {
217866,
217867,
217873,
},
["Bomba Ardente"] = {
217874,
217877,
217879,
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
["Seta de Sal"] = {
217884,
217991,
298820,
},
["Aeosera Escondida"] = {
217885,
},
["Limpar Aura de Aeosera"] = {
217886,
},
["Quintessência Irrestrita"] = {
217887,
218277,
222542,
},
["Energias Brutas"] = {
217892,
217899,
305361,
},
["Chamas Irascíveis"] = {
217893,
217897,
217900,
217903,
217907,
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
["Fantasia de Grommash Maravilhosa"] = {
217917,
},
["Ping Rowboat"] = {
217918,
},
["Cometa Gélido"] = {
217919,
217920,
217921,
217922,
217925,
217928,
217929,
218390,
},
["Estouro Febril"] = {
217923,
},
["Mar Bravio"] = {
217926,
},
["Pisada Infernal"] = {
217931,
217934,
248505,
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
218631,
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
217987,
217989,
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
["Perdição de Kil'jaeden"] = {
218004,
},
["Machado Rúnico Chamejante"] = {
218006,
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
["Giro Rúnico"] = {
218017,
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
["Portal para Mascotes Portátil"] = {
218078,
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
["Rugido das Águas Profundas"] = {
218090,
218112,
},
["Kramer Test MC"] = {
218106,
219447,
},
["Pesadelo Puro"] = {
218108,
},
["Golpe do Vigia"] = {
218109,
254325,
},
["Labareda da Tocha"] = {
218110,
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
["Conjurar Runa Arcana"] = {
218128,
},
["Recuperar Baú 02"] = {
218129,
},
["Fantasia de Banshee"] = {
218131,
218132,
},
["Vingança de Uldgar"] = {
218133,
218134,
218135,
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
218148,
218152,
218155,
223734,
225134,
225746,
229737,
},
["Peregrinação"] = {
218156,
},
["Pose de Outro Mundo"] = {
218158,
},
["Evoca a Escolta da Caravana de Vinho"] = {
218159,
},
["Trinca-pedra"] = {
218165,
226885,
295546,
309688,
309711,
},
["Saco de Farinha"] = {
218171,
},
["Coice do Boi"] = {
218174,
},
["Spawn - Replace 2H with 2HL"] = {
218176,
},
["Julgamento Maior"] = {
218178,
231644,
231663,
414019,
},
["Further Training: Kill Credit"] = {
218179,
218180,
218181,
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
["Desbloquear Berserker Fenecido"] = {
218195,
},
["Elmo Berserk de Ondry'el"] = {
218196,
},
["Aranha Demoníaca"] = {
218202,
},
["Barragem de Gelo"] = {
218206,
218207,
264969,
264972,
264973,
264986,
264987,
264988,
264989,
264990,
264991,
264992,
264998,
264999,
289199,
289208,
375716,
375717,
375718,
387652,
387655,
449871,
449873,
1257605,
1257608,
1257614,
1257644,
1259277,
1260307,
1273023,
1273024,
1276948,
1276959,
1276967,
1276973,
1280104,
1280115,
1280117,
1280118,
1310270,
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
218217,
252283,
439488,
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
293024,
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
218246,
258747,
258748,
},
["Drgl Grgl Flrgl Drgl"] = {
218250,
218251,
},
["Fragmento de Pedra de Meridiano Reconfortante"] = {
218252,
},
["Elo dos Sussurros Calmantes"] = {
218254,
},
["Máscara da Fúria do Arcanista"] = {
218257,
},
["Batida Meteórica"] = {
218258,
},
["Desbloquear Mana-fúria"] = {
218259,
},
["Lentes do Mago-vidente Dellian"] = {
218260,
},
["The Invasion of Niskara: Felsoul Jailer Soul Prison - Channel"] = {
218264,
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
["Desbloquear Mago-vidente"] = {
218270,
},
["Desbloquear Arauto Estelar"] = {
218271,
},
["Conversation - Skovald Defeated"] = {
218272,
},
["Sorver Vida"] = {
218274,
229706,
},
["Evocar Arauto Estelar Fenecido"] = {
218276,
},
["Guloseima para Ajudantes Sinistra"] = {
218279,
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
218304,
218357,
218424,
219259,
219278,
219340,
223414,
},
["Elemental Menor"] = {
218306,
218307,
218308,
},
["Lâminas Ofuscantes"] = {
218309,
},
["Aspecto do Urso"] = {
218310,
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
["Arrastado para Helheim"] = {
218321,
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
["Égide Ousada"] = {
218329,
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
218350,
218352,
218353,
218354,
248656,
248657,
248658,
248659,
252621,
252622,
252623,
252624,
},
["Véu da Noite"] = {
218351,
},
["Canalização Trança Verde 2"] = {
218355,
},
["Ataque Furiavil"] = {
218356,
},
["Pancada da Legião"] = {
218359,
},
["Fragmento de Argus"] = {
218361,
218362,
218363,
218509,
248651,
248653,
248654,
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
["Fixando Boia"] = {
218377,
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
248851,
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
["Arco Brasavil"] = {
218404,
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
["Sifonar Magia"] = {
218427,
218429,
218432,
},
["Descarga Violenta"] = {
218435,
},
["Caos Controlado"] = {
218438,
218447,
218463,
218466,
218470,
219950,
1276816,
},
["Ataque Bicovento"] = {
218439,
227431,
227468,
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
406069,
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
["Fôlego Lazúli"] = {
218498,
218500,
411657,
},
["Capaz de Saltar: Teleportar para Centro de Comando no Castelo Almavil"] = {
218499,
},
["Golpes Recursivos"] = {
218502,
218503,
218508,
225135,
225736,
225739,
},
["Reiniciar jogo"] = {
218511,
},
["Espírito da Águia"] = {
218513,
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
["Queimadura Eólica"] = {
218519,
},
["Esfera de Plasma"] = {
218520,
223243,
},
["Golpe de Bigorna"] = {
218524,
401306,
408533,
408578,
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
["Eu tenho uma garra!"] = {
218538,
},
["Eu tenho uma concha!"] = {
218540,
},
["Eu tenho um óleo!"] = {
218541,
},
["Eu tenho uma areia!"] = {
218542,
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
["Borrifo Curativo"] = {
218549,
},
["Águas Esmagadoras"] = {
218555,
218556,
268028,
268029,
287521,
287522,
287524,
440296,
440297,
},
["Torvelhinho Rúnico"] = {
218562,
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
["Descarga de Terrífero"] = {
218592,
218594,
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
["Corda do Acusado Injustamente"] = {
218599,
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
218620,
241189,
},
["Redemoinho Vil"] = {
218622,
241096,
241098,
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
218639,
218651,
248767,
248768,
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
["Chama Destrutiva"] = {
218652,
248764,
},
["Criar Carregamento - Tropa - Caçador - Atiradores Peritos"] = {
218653,
},
["Construir Tropa - Atiradores Peritos Caçadores"] = {
218655,
},
["Carne Calcinada"] = {
218657,
218659,
264002,
336639,
336640,
408204,
},
["Last, But Not Least: Quest Accept Private Conversation"] = {
218658,
},
["Grito de Aria"] = {
218660,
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
218672,
218674,
218680,
218688,
248758,
248759,
248760,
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
375049,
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
1236556,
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
["Poça de Corrupção"] = {
218759,
},
["Incineração em Massa"] = {
218763,
},
["Saída da Câmara do Nexus"] = {
218764,
},
["Indumentária: Armadura de Placa de Forja Vil"] = {
218766,
},
["Indumentária: Armadura de Malha de Corrente Vil"] = {
218767,
},
["Indumentária: Armadura de Couro Neblivil"] = {
218768,
},
["Indumentária: Armadura de Tecido Vilinfusa"] = {
218769,
},
["Forjamento Vil"] = {
218770,
218771,
218772,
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
["Evocar Esferas de Plasma"] = {
218774,
},
["Pronto para ser coletado"] = {
218779,
},
["Explosão de Plasma"] = {
218780,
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
218807,
218809,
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
387672,
395784,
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
["Eclipse Arcano"] = {
218838,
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
["Vigília Estrelança"] = {
218844,
218845,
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
["Dano de Salto da Tempestade"] = {
218851,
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
218859,
},
["Clarividência"] = {
218858,
218869,
317394,
428940,
},
["Encontrou Timirgos"] = {
218860,
},
["Isca Arcana"] = {
218861,
},
["Impacto Ilusório"] = {
218862,
},
["Chão Pestilento"] = {
218866,
218878,
},
["Kill Credit - Objective Complete"] = {
218870,
},
["Uivo Perdido"] = {
218871,
},
["Terminar Clarividência"] = {
218873,
},
["Chen Malte do Trovão"] = {
218874,
218876,
},
["Maldição Sussurrante"] = {
218875,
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
["Chamas Endiabradas"] = {
218888,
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
["Efusão"] = {
218907,
218912,
218913,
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
225525,
},
["Carapaça Carmesim"] = {
218983,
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
225524,
},
["Carapaça Congelada"] = {
218991,
},
["Montaria Alada Aventura JxJ"] = {
218994,
},
["Conversation - D-Block Intro"] = {
218995,
},
["Golpe com Vela!"] = {
219002,
},
["Raise Ghouls - Aura"] = {
219005,
},
["Fenda Flamejante"] = {
219013,
219048,
219056,
219059,
248770,
248771,
248772,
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
219037,
465237,
465240,
1236822,
},
["Portal Atrator do Caos"] = {
219036,
},
["Campo Energizante"] = {
219038,
219042,
219043,
219044,
},
["Abraço da Mãe"] = {
219045,
219068,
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
225533,
},
["O Caminho da Floresta"] = {
219094,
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
["Olho da Escuridão"] = {
219112,
219118,
249067,
249068,
},
["Escudo Afiado"] = {
219115,
219122,
},
["Rugido Enfurecido"] = {
219121,
394423,
},
["Cosmetic Portal Visual"] = {
219124,
},
["Vômito de Peixe Podre"] = {
219126,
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
219135,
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
1245381,
},
["Graça de Malorne"] = {
219147,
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
["12º Aniversário do WoW"] = {
219159,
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
["Sombras Secretas"] = {
219176,
219178,
219180,
249069,
249070,
249071,
},
["Glifo do Estábulo Atroz"] = {
219183,
225538,
},
["Estábulo Atroz"] = {
219184,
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
219190,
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
["Quebrando Gancho"] = {
219203,
},
["Segurar Rifles"] = {
219208,
},
["Investida Esmeralda"] = {
219209,
219210,
219261,
219372,
219373,
219408,
},
["Evocar Guardião Remulos."] = {
219211,
},
["Glifo de Bagata em Criaturas"] = {
219213,
225550,
},
["Bagata em Criaturas"] = {
219214,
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
219243,
219244,
219245,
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
["Distração Cara"] = {
219256,
},
["Gerar Diabretes"] = {
219258,
},
["Sobrecarga Algifúria"] = {
219271,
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
["Promessa de Calamidade"] = {
219292,
},
["Objetivo atingido"] = {
219295,
225461,
},
["Tratador Blindado"] = {
219298,
},
["Repulsão da Rajada"] = {
219299,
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
["Olhos pra cima"] = {
219306,
219315,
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
["Seta Gelo Vil"] = {
219341,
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
["Borrifo Corrosivo"] = {
219349,
},
["Teias Cáusticas"] = {
219364,
219366,
448346,
},
["Instinto Materno"] = {
219370,
},
["Bola de Aranhas"] = {
219374,
219375,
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
390241,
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
239538,
},
["Marca do Algoz"] = {
219427,
219428,
219429,
219430,
219433,
},
["Hati - Dimensionar Aura"] = {
219435,
},
["Grimório da Shivarra"] = {
219437,
225556,
},
["The Raven's Eye: Private Conversation"] = {
219438,
},
["Kramer Test MC Summon"] = {
219439,
},
["Grimório do Senhor do Caos"] = {
219446,
225558,
},
["Grimório do Abissal"] = {
219460,
225553,
},
["Canalização de Damastilha"] = {
219465,
},
["Grimório do Guardião Colérico"] = {
219468,
225559,
},
["Evocar Orbes Explosivos"] = {
219469,
249440,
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
219488,
219496,
219498,
},
["Infernal Aviltado"] = {
219479,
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
["Nevasca de Gelo Vil"] = {
219505,
219506,
},
["Nova Corenegro"] = {
219507,
},
["Reunindo os Tece-sonhos: Abandonar"] = {
219508,
},
["Raio do Boi Crepitante"] = {
219509,
219511,
},
["Glifo do Raio do Boi Crepitante"] = {
219510,
232274,
},
["Raio da Garça Crepitante"] = {
219512,
219514,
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
219522,
219541,
219576,
},
["Garras Envenenadas"] = {
219523,
255754,
},
["Peste Putrefata"] = {
219524,
412990,
},
["Saudação de Arluin Faseada"] = {
219526,
},
["Insígnia dos Valarjares"] = {
219527,
228617,
240032,
241226,
1249738,
},
["Insígnia dos Tece-sonhos"] = {
219528,
228614,
240033,
241223,
1249744,
},
["Insígnia da Corte de Farondis"] = {
219529,
228613,
240034,
241222,
1249745,
},
["Insígnia da Tribo Alta Montanha"] = {
219530,
228615,
240035,
241224,
1249742,
},
["Insígnia das Guardiãs"] = {
219531,
228618,
240036,
241221,
1249736,
},
["Insígnia dos Noctívoros"] = {
219532,
228616,
240037,
241225,
1249739,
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
225547,
},
["Graça de Yu'lon"] = {
219558,
414131,
414143,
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
["Impacto Letal de Gelo Vil"] = {
219571,
},
["Arremessar Diabrete Flamavil"] = {
219575,
241917,
241918,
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
["Pólen Tormentoso"] = {
219580,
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
["Implosão de Flamavil"] = {
219586,
241919,
},
["Efeito de Trogg Estourado"] = {
219587,
},
["Tremendo nas Bases"] = {
219591,
219600,
},
["Glifo de Abrasamento"] = {
219592,
225546,
},
["Arremessar Diabrete Trapaceiro"] = {
219593,
241921,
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
225976,
226002,
},
["Near Rax Aura"] = {
219613,
},
["Enlouquecido!"] = {
219614,
219618,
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
["Lança da Corrupção Explosiva"] = {
219627,
},
["Glifo de Proporções Polimórficas"] = {
219630,
225545,
},
["Acender o Pavio"] = {
219631,
223215,
268412,
428464,
441545,
},
["Proporções Polimórficas"] = {
219632,
219641,
},
["Foguetes KA-0S"] = {
219635,
219639,
},
["Corrupção Explosiva"] = {
219636,
269805,
272504,
272505,
272506,
272508,
274262,
275756,
275759,
275781,
277082,
277083,
277088,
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
219675,
},
["Plantar a Carga"] = {
219666,
},
["Desvanecimento Fantasmagórico"] = {
219670,
},
["Addie Chiabrejo"] = {
219671,
},
["Estado de Cristal"] = {
219672,
},
["Glifo de Estouro de Luz"] = {
219678,
225549,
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
219698,
219699,
},
["Evocar Emmarel Guardassombra"] = {
219700,
},
["Deciphering the Letter: Client-Side Scene"] = {
219701,
},
["Evocar Irmãs"] = {
219702,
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
["Test Enslave"] = {
219707,
},
["Crânio do Demônio"] = {
219708,
},
["Legion Invader Spawn Visual (Sisters)"] = {
219709,
},
["Artefato Envelhecido - Entrega"] = {
219710,
},
["Almas Tocadas pela Vileza"] = {
219714,
},
["Terra Escurecida"] = {
219717,
219718,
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
219735,
219736,
219737,
219738,
},
["Create Shipment - Troop - Shaman - B - Lesser Elementals Tutorial"] = {
219743,
},
["Glifo de Almas Tocadas pelo Mana"] = {
219744,
225529,
},
["Build Troop - Shaman - Lesser Elementals Tutorial"] = {
219745,
},
["Almas Tocadas por Mana"] = {
219746,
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
["Sanidade Sustentada"] = {
219772,
},
["Feitiço de Cobertura do Galho Cristalizado"] = {
219773,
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
219779,
280011,
280143,
280149,
363116,
363133,
363233,
364020,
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
["Ossuário"] = {
219786,
219788,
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
219798,
},
["Create Shipment - Troop - Demon Hunter - Ashtongue Warriors Tutorial"] = {
219796,
},
["Build Troop - Demon Hunter - Ashtongue Warriors Tutorial"] = {
219797,
},
["Erupção Maculada"] = {
219799,
219800,
219804,
219805,
},
["Create Shipment - Troop - Death Knight - Ghouls Tutorial"] = {
219801,
},
["Build Troop - Death Knight - Ghouls Tutorial"] = {
219802,
},
["Initialize - Heroic"] = {
219806,
},
["Cronomatizar"] = {
219808,
},
["Lápide"] = {
219809,
},
["Absorver Pedras de Meridiano"] = {
219813,
},
["Orbes Temporais"] = {
219815,
},
["Bomba de Pavio Curto"] = {
219817,
219997,
219999,
220000,
220001,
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
["Chamas Crepitantes"] = {
219832,
},
["Foguetes H-AV-0C"] = {
219833,
219838,
},
["Cetro de Sargeras"] = {
219839,
},
["Luz de A'dal"] = {
219840,
},
["Evocar Hipogrifo de Montaria"] = {
219844,
222257,
222258,
222259,
222260,
},
["Vínculo de Fogo-fátuo"] = {
219856,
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
["Cristal de Concentração Vil"] = {
219871,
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
224471,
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
["Meteoro Sombrio"] = {
219934,
219939,
219940,
219944,
223066,
223119,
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
["Marca de Baldrazar"] = {
219957,
219958,
},
["Marca Explosiva"] = {
219959,
374567,
374570,
374582,
},
["Mente Degradada"] = {
219963,
405631,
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
["Ferida Torpe"] = {
219991,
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
["Peixenado"] = {
220008,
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
220021,
220025,
},
["A Magia do Voo"] = {
220023,
},
["Terminar Missão"] = {
220026,
228899,
},
["Descarga de Energia de Meridiano"] = {
220027,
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
["Investida Condutora"] = {
220043,
220048,
220049,
220053,
220059,
223920,
223921,
396983,
396993,
397051,
397052,
},
["Teleporte: Pátio das Estrelas"] = {
220052,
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
220074,
1246983,
1246985,
},
["Ping Boros"] = {
220077,
},
["Maldição de Ursaaj"] = {
220084,
},
["Borrifo Estagnante"] = {
220089,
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
["Brumas Apodrecidas"] = {
220097,
220100,
220102,
220105,
},
["Emmarel Guardassombra AoE Boneco"] = {
220099,
},
["Exposição Arcana"] = {
220114,
1292204,
1298978,
},
["Arnês do Rataranhão"] = {
220123,
220124,
220218,
},
["Auxílio da Arquimaga Modera"] = {
220126,
},
["Tormenta Crepitante"] = {
220129,
220130,
220132,
220133,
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
220192,
},
["Uma Distração Ardente: Temporizador Explosivo"] = {
220149,
},
["Asas Inativas"] = {
220158,
},
["Descarga Gigantesca"] = {
220162,
},
["Salto Guinchante"] = {
220163,
220167,
},
["Batida Violenta"] = {
220168,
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
["Bananas Douradas"] = {
220181,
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
["Chamas Errantes de Floki"] = {
220190,
},
["Talho Cruzado"] = {
220191,
220204,
220220,
},
["Evocar Cria da Luz"] = {
220193,
},
["Plano Mestre"] = {
220195,
},
["Chama Errante de Floki"] = {
220196,
},
["Batida Ártica"] = {
220197,
220199,
220200,
392709,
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
220207,
220214,
296101,
363534,
363558,
384089,
395012,
395013,
414303,
414304,
414305,
421554,
436146,
436147,
436149,
442583,
},
["Arneses do Rataranhão"] = {
220208,
220229,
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
225527,
},
["Asas Vis"] = {
220230,
231981,
},
["Asas Esfarrapadas"] = {
220231,
},
["Evocar Astrix"] = {
220235,
},
["Belarugas Ninjas Mutantes"] = {
220236,
},
["Isca Vil"] = {
220237,
271655,
},
["Glifo de Inimigos-vis"] = {
220240,
225528,
},
["Inimigos-vis"] = {
220241,
},
["Glifo dos Inimigos de Sombra"] = {
220244,
225530,
},
["Inimigos de Sombra"] = {
220245,
},
["Descarga de Crocolisco"] = {
220253,
},
["Play Scene: Cenarius Lost"] = {
220254,
},
["Arco-íris Cadente"] = {
220255,
},
["Apito Guinchante"] = {
220260,
},
["Contrato de Vínculo com Diabrete"] = {
220265,
},
["Contrato da Irmã Viúva"] = {
220266,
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
["Varinha de Mana Selvagem"] = {
220273,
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
["Protetor da Luz"] = {
220278,
},
["Glifo de Combustão"] = {
220279,
225548,
},
["JxJ Cada um por si"] = {
220282,
},
["Talho de Luz"] = {
220283,
},
["Rogue Sprint Drop Smoke Periodic"] = {
220284,
},
["Direção de Facção"] = {
220286,
},
["Evocar Sem-rosto"] = {
220287,
},
["Controle Mental de Murloc"] = {
220292,
},
["Resgatar Yalia"] = {
220294,
},
["Refugo"] = {
220295,
220354,
},
["Event - Tattersail Talk"] = {
220296,
},
["Munição Arcana"] = {
220297,
220298,
},
["Atraído para Sombras"] = {
220306,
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
["Barreira de Energia Vil"] = {
220324,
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
["Lançadão"] = {
220340,
220367,
1247653,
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
["Cosmetic - Water Splash on Landing Interrupt 02 - Splash"] = {
220362,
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
277064,
356892,
356897,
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
["Rastro de Sombra"] = {
220441,
},
["Rastro de Sombras"] = {
220443,
245069,
245083,
245087,
329841,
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
220478,
},
["Warm Up Tiger Temple Scenario"] = {
220479,
},
["Corcel da Morte da Lâmina de Ébano"] = {
220480,
},
["Orbe Desestabilizado"] = {
220481,
220482,
220498,
220500,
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
["Nuvem Vil"] = {
220494,
220495,
231828,
231829,
},
["Dragão Feliz"] = {
220496,
},
["Atrair Jorhuttam"] = {
220497,
},
["7.0 DK Order Hall Mount Dummy"] = {
220499,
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
["7.0 Paladin Order Hall Mount Dummy"] = {
220508,
},
["Manta de Sela do Totem de Sangue"] = {
220510,
220511,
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
["Conjurar Mistura"] = {
220522,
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
["Bruma Corrompida"] = {
220572,
},
["Visão de Pontos de Vida Baixos de Curador"] = {
220574,
},
["Sombracai"] = {
220575,
220576,
220578,
261988,
261993,
261996,
262002,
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
["Emanação dos Ventos"] = {
220584,
},
["Impacto Estagnante"] = {
220585,
277041,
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
["Ler as Estrelas"] = {
220618,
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
220622,
277043,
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
220639,
220641,
},
["Cobertura de Carga de Pena Nevada"] = {
220643,
},
["Ânima das Almas Retorcida"] = {
220645,
},
["Autoatordoamento para Sempre - Expressão de Atordoamento"] = {
220649,
},
["Runas do Escurecimento"] = {
220651,
},
["Gancho do Ceifaosso"] = {
220655,
},
["Máscara do Mortívago"] = {
220658,
},
["Ping Guardian"] = {
220659,
},
["Baluarte do Guardião de Ferro"] = {
220662,
},
["Flor do Sol"] = {
220663,
224301,
},
["Sapatos Escorregadios"] = {
220664,
},
["Pó de Fumaça"] = {
220665,
257793,
},
["Ativar Quadro de Unidade"] = {
220669,
},
["Pena do Espírito da Lua"] = {
220670,
},
["Marca do Guardião da Clareira"] = {
220676,
},
["Semente dos Eternos"] = {
220679,
},
["Fúria de Kalecgos"] = {
220680,
220906,
220912,
},
["Planos do Grande Arquiteto"] = {
220681,
},
["Facas Debilitantes"] = {
220682,
},
["Notas de Syriel Quedalúnula: Guardacórax"] = {
220683,
},
["Último Suspiro da Floresta"] = {
220684,
},
["Investida do Ovelhomante"] = {
220688,
},
["Desígnio das Estrelas"] = {
220690,
},
["Cristal Sempre-ardente"] = {
220691,
},
["Lenda do Rei Macaco"] = {
220692,
},
["Sopro da Serpente Imorredoura"] = {
220693,
},
["Punho de Tempestade"] = {
220694,
},
["Segredos Perdidos do Vigia"] = {
220696,
},
["Nobre Chique"] = {
220697,
},
["Poção da Astúcia de Valira"] = {
220698,
},
["Fagulha do Exarca Caído"] = {
220699,
},
["Elixir da Velocidade de Taoshi"] = {
220700,
},
["Coração da Corrupção"] = {
220701,
},
["Desgovernado"] = {
220702,
220725,
},
["Escritos do Fim"] = {
220703,
},
["Cajado dos Lumenatos"] = {
220705,
224310,
},
["Garra de N'Zoth"] = {
220706,
},
["O Código do Osso Quebrado"] = {
220708,
},
["Tomo dos Venenos de Outro Mundo"] = {
220709,
},
["Códice Perdido dos Amani"] = {
220710,
},
["Tônico da Agilidade de Tess"] = {
220711,
},
["Maça de Guerra de Shirvallah"] = {
220712,
},
["Mistura de Batalha de Jorach"] = {
220714,
},
["Espiral da Rainha Afogada"] = {
220715,
},
["Rito do Carrasco"] = {
220718,
},
["Mistura Evasiva de Garona"] = {
220722,
},
["Face do Primeiro Arauto do Despertar"] = {
220724,
},
["Página de Diário de Aponi"] = {
220726,
},
["A Joia Ardente de Sargeras"] = {
220729,
},
["Poção de Energia Infinita de Tethys"] = {
220730,
},
["Strom'kar, a Rompelâminas"] = {
220731,
},
["Os Mata-dragões"] = {
220732,
228132,
},
["Sangue Ardente do Quebramundo"] = {
220734,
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
["Pergaminho de Teleporte: Corvoforte"] = {
220746,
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
["Arremetida Sombria"] = {
220765,
220894,
},
["Desbloqueio de Aparência Oculta - Sacerdote, Disciplina"] = {
220766,
},
["Teleporte: Niskara"] = {
220767,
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
["Bênção do Alto Vindicante"] = {
220785,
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
["PNJ junta-se ao seu grupo"] = {
220846,
},
["Caixote Suspeito"] = {
220856,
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
220916,
221967,
221980,
363965,
363970,
363982,
1282643,
1282656,
},
["Liberação Impressionante"] = {
220918,
220919,
220922,
},
["Chocar Abominação"] = {
220921,
},
["Companheiro Animal"] = {
220923,
267116,
},
["Nascente da Noite Distorcida"] = {
220925,
228335,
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
["Veneno Tóxico"] = {
220941,
287505,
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
["Flag Rogue Vault Looted Quest"] = {
220965,
221763,
221765,
},
["Juntas Petrificadas"] = {
220969,
},
["Muco Vil"] = {
220979,
220983,
220984,
221122,
},
["Sopro de Mana"] = {
220980,
},
["Primeiro Round: Aura Guardiã de Profúnduro"] = {
220988,
},
["Thal'kiel's Consumption SKULL TEST"] = {
220990,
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
["Atirar no Porco da Sarjeta"] = {
221027,
},
["Decomposição Instável"] = {
221028,
221029,
221030,
},
["Ult Porco da Sarjeta"] = {
221031,
221032,
},
["Enxame Pútrido"] = {
221033,
221034,
221035,
221036,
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
["Onda de Decomposição"] = {
221059,
265668,
278789,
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
221076,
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
["Velen Segura o Coração da Luz"] = {
221152,
},
["Compactar o Caos"] = {
221160,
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
221174,
},
["Rect Area Fill Bug"] = {
221167,
},
["Missão de Helgar Disponível"] = {
221168,
},
["Tempestade Temporal"] = {
221185,
221192,
221194,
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
["Onda de Sombras"] = {
221205,
221206,
},
["Eu sou o Cajado de Adelee"] = {
221207,
},
["Eu sou o Diário de Adelee"] = {
221214,
},
["Spray de Bile"] = {
221215,
221218,
},
["Reformar Livro"] = {
221224,
221229,
},
["Reformando"] = {
221230,
260384,
},
["Arcanist Rescue Kill Credit"] = {
221233,
},
["Concede Planador de Segurança de Portal"] = {
221234,
},
["Golpe de Cutelo"] = {
221243,
221244,
301818,
},
["Maldição do Demonarca"] = {
221246,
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
["Evocar Timolain"] = {
221259,
},
["Teleporte: Shal'Aran"] = {
221260,
222816,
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
["Golpe das Marés"] = {
221287,
},
["Convocar Ataque"] = {
221288,
},
["Clear Brew Power Meter - Self"] = {
221291,
},
["Escudo da Noite"] = {
221292,
},
["Lançar Caixote"] = {
221293,
1259129,
},
["Tree FX Torrent"] = {
221294,
},
["Baluarte de Azzinoth"] = {
221299,
221408,
221414,
},
["Explosão de O'ros"] = {
221301,
},
["Condicionamento Mental"] = {
221302,
398077,
},
["Estalo de Manavento"] = {
221305,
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
221340,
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
["Orbe Aniquilador"] = {
221329,
221333,
221344,
221345,
},
["Evocar Mariella"] = {
221330,
},
["Mariella está Perto"] = {
221331,
},
["Intelecto Arcano do Arquimago Vargoth"] = {
221335,
},
["Arrebentar Pilar"] = {
221338,
},
["Aceitar Missão: Uma Mudança de Estações"] = {
221339,
},
["The Imposter: Quest Accept"] = {
221342,
},
["Um Pequeno Par de Óculos"] = {
221346,
},
["Liberar Energia da Nascente da Noite"] = {
221347,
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
["Veneno Fendente"] = {
221363,
221371,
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
["Evocar Ratos Pestilentos"] = {
221377,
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
["Barragem Piroclasta Vil"] = {
221394,
230114,
},
["Exúvia Venenosa"] = {
221395,
},
["Capitão Selecionado"] = {
221396,
222957,
},
["Explodir Ratos"] = {
221401,
},
["Explosão de Rato"] = {
221406,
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
361227,
366150,
369500,
369501,
401317,
404889,
406826,
406827,
406828,
411584,
458699,
461526,
471435,
1225694,
1262257,
1262674,
1268892,
1268907,
1268908,
1268913,
},
["UNUSED - Summon Shadow Dagger History Bunny"] = {
221426,
},
["Visão de Odyn"] = {
221427,
},
["Bat Ping - Return"] = {
221428,
},
["Replicar: Dádiva de Mannoroth"] = {
221439,
221444,
221459,
221610,
},
["Disparo de Morteiro Espectral"] = {
221442,
},
["Uivo Gélido"] = {
221443,
270467,
275040,
},
["Clamor do Gelo"] = {
221446,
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
["Telúmino"] = {
221477,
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
["Essência Purificada"] = {
221486,
227013,
},
["Clamor das Estrelas"] = {
221487,
},
["Essência da Destruição"] = {
221489,
},
["Lírio d'Água Hipnótico"] = {
221492,
},
["Clamor das Chamas"] = {
221493,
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
["Clamor da Magia"] = {
221511,
277056,
},
["Teleporte: Templo Eterluz"] = {
221513,
},
["Niskara - Hymdall - Cabeça Falante 01"] = {
221517,
},
["Grito dos Mortos - Criar Tropa Aleatória"] = {
221518,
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
["Cerveja Pata-veloz"] = {
221526,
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
["Cerveja Canção Celeste"] = {
221543,
},
["Cerveja Coração-forte"] = {
221544,
},
["Cerveja Barriga-de-bolha"] = {
221545,
},
["Cerveja Pulmão-do-mar"] = {
221547,
},
["Cerveja Pé-na-água"] = {
221548,
},
["Cerveja Pé-de-pena"] = {
221549,
},
["Cerveja Corregira"] = {
221550,
},
["Torção Arcana"] = {
221552,
221554,
241290,
},
["Dádiva de Mannoroth"] = {
221556,
},
["Cerveja Encantexugo"] = {
221558,
},
["Feitiço de Cobertura Rola-barril"] = {
221559,
},
["Ativar Constructos"] = {
221560,
221612,
},
["Toque Enervante"] = {
221563,
225201,
},
["Maestria Mágica"] = {
221564,
},
["Evocar Bunny Geral da Adaga Sombria"] = {
221565,
},
["Detonar: Dádiva de Mannoroth"] = {
221566,
221568,
221609,
221611,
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
["Lâminas Vis Rodopiantes"] = {
221579,
},
["Conquista do Anel Esmeralda Concluída"] = {
221583,
},
["Fazer o Céu Cair"] = {
221584,
},
["Ventos Esmeralda"] = {
221585,
221631,
421024,
421027,
421097,
},
["General Trigger 2 to Shadow Dagger Bunny"] = {
221590,
},
["Balançar Arma"] = {
221591,
221604,
221614,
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
221685,
},
["Cântico"] = {
221628,
1290303,
1331099,
},
["Fervor Vil"] = {
221632,
221633,
},
["Redemoinho de Chamas"] = {
221634,
221659,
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
338002,
},
["Águas Calmantes"] = {
221677,
221678,
272989,
273018,
273019,
293865,
293911,
298265,
344346,
400975,
404313,
404318,
},
["Bônus de Vida"] = {
221679,
},
["Fanático da Horda"] = {
221683,
},
["Entusiasta da Aliança"] = {
221684,
},
["Barriga-de-bolha"] = {
221686,
},
["Chuva Arcana"] = {
221687,
221693,
221697,
303833,
303879,
303880,
303881,
388884,
388885,
388886,
388887,
388888,
388889,
388895,
388898,
388899,
},
["Detonação Massacrante"] = {
221688,
},
["Bônus de Bolha"] = {
221689,
},
["Unguento Prateado"] = {
221690,
221691,
221692,
},
["Fúria do Deus Selvagem"] = {
221695,
},
["Disparo d'Água"] = {
221698,
},
["Teleportar Passageiro para Vashj'ir"] = {
221700,
},
["Detonar Constructo"] = {
221702,
},
["Círculo de Conjuração"] = {
221703,
221705,
236800,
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
221715,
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
["Aura de Letargia"] = {
221736,
221738,
},
["Abominação"] = {
221737,
224831,
},
["Lampejo de Mana"] = {
221739,
},
["Flag 1"] = {
221740,
},
["Olhar do Julgamento"] = {
221742,
221743,
221745,
221747,
226912,
},
["Animar: Dádiva de Mannoroth"] = {
221746,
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
["Rasga-carne"] = {
221767,
},
["Tempestade, Terra e Fogo: Fixar"] = {
221771,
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
["Escrevendo uma Lenda"] = {
221777,
},
["Campeão: Taoshi"] = {
221778,
},
["Campeão: Mestre Mathias Shaw"] = {
221779,
},
["Solo Devastado"] = {
221781,
},
["Combat Ally Suppression"] = {
221782,
228953,
},
["Instinto de Sede de Sangue"] = {
221786,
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
["Ampola Envenenada"] = {
221797,
},
["Evocar Garona Meiorken"] = {
221798,
},
["Impacto de Explosão Arcana"] = {
221801,
},
["Pestilência Sorvedora"] = {
221805,
},
["Flag 2"] = {
221810,
},
["Enxame Pestilento"] = {
221811,
221812,
326135,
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
["Gás Desorientador"] = {
221830,
221832,
221838,
},
["Disparo Sobrecarregado"] = {
221831,
221833,
},
["Entrega"] = {
221834,
311516,
311517,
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
["Ciclone Atormentador"] = {
221845,
221857,
221865,
},
["Presas das Sombras"] = {
221856,
236740,
},
["Quest Return Conversation"] = {
221858,
},
["Sombras Cristalinas"] = {
221862,
},
["Fragmento Espiritual"] = {
221873,
221878,
},
["Travessia do Éter"] = {
221875,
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
["Fogo-fátuo da Purificação"] = {
221903,
221992,
},
["Censo Demográfico da Barra dos Tempos Idos"] = {
221904,
},
["Transmutante"] = {
221906,
},
["Morelita Desprendida"] = {
221907,
},
["Gatoruja Predadora"] = {
221908,
},
["Conversation: Paladin Appears"] = {
221910,
},
["Super Pré-lançamento Sagrado"] = {
221911,
},
["Chamusco Vil"] = {
221912,
},
["7.0 Follower Equipment - All - Green - Order Hall Resources"] = {
221914,
},
["7.0 Follower Equipment - All - Blue - Order Hall Resources"] = {
221915,
},
["7.0 Follower Equipment - All - Purple - Order Hall Resources"] = {
221916,
},
["7.0 Follower Equipment - All - Green - World Quest Gold"] = {
221917,
},
["7.0 Follower Equipment - All - Blue - World Quest Gold"] = {
221918,
},
["7.0 Follower Equipment - All - Purple - World Quest Gold"] = {
221919,
},
["7.0 Follower Equipment - All - Green - Mission Duration"] = {
221920,
},
["7.0 Follower Equipment - All - Blue - Mission Duration"] = {
221921,
},
["7.0 Follower Equipment - All - Purple - Mission Duration"] = {
221922,
},
["7.0 Follower Equipment - All - Green - Success Chance"] = {
221923,
},
["7.0 Follower Equipment - All - Blue - Success Chance"] = {
221924,
},
["7.0 Follower Equipment - All - Purple - Success Chance"] = {
221925,
},
["7.0 Follower Equipment - All - Legendary - Order Hall Resources World Quest Gold"] = {
221926,
},
["7.0 Follower Equipment - All - Legendary - Order Hall Resources Mission Duration"] = {
221927,
},
["7.0 Follower Equipment - All - Legendary - Order Hall Resources Success Chance"] = {
221928,
},
["7.0 Follower Equipment - All - Legendary - World Quest Gold Order Hall Resources"] = {
221929,
},
["7.0 Follower Equipment - All - Legendary - World Quest Gold Mission Duration"] = {
221930,
},
["7.0 Follower Equipment - All - Legendary - World Quest Gold Success Chance"] = {
221931,
},
["7.0 Follower Equipment - All - Legendary - Mission Duration Order Hall Resources"] = {
221932,
},
["7.0 Follower Equipment - All - Legendary - Mission Duration World Quest Gold"] = {
221933,
},
["7.0 Follower Equipment - All - Legendary - Mission Duration Success Chance"] = {
221934,
},
["7.0 Follower Equipment - All - Legendary - Success Chance Order Hall Resources"] = {
221935,
},
["7.0 Follower Equipment - All - Legendary - Success Chance World Quest Gold"] = {
221936,
},
["7.0 Follower Equipment - All - Legendary - Success Chance Mission Duration"] = {
221937,
},
["7.0 Follower Equipment - Rogue - Green - Troop Affinity A"] = {
221938,
},
["7.0 Follower Equipment - Rogue - Purple - Troop Affinity A"] = {
221939,
},
["7.0 Follower Equipment - Rogue - Blue - Troop Affinity B"] = {
221940,
},
["7.0 Follower Equipment - Rogue - Purple - Troop Affinity B"] = {
221941,
},
["7.0 Follower Equipment - Demon Hunter - Green - Troop Affinity A"] = {
221942,
},
["7.0 Follower Equipment - Demon Hunter - Purple - Troop Affinity A"] = {
221943,
},
["7.0 Follower Equipment - Demon Hunter - Blue - Troop Affinity B"] = {
221944,
},
["7.0 Follower Equipment - Demon Hunter - Purple - Troop Affinity B"] = {
221945,
},
["7.0 Follower Equipment - Shaman - Green - Troop Affinity A"] = {
221946,
},
["7.0 Follower Equipment - Shaman - Purple - Troop Affinity A"] = {
221947,
},
["7.0 Follower Equipment - Shaman - Blue - Troop Affinity B"] = {
221948,
},
["7.0 Follower Equipment - Shaman - Purple - Troop Affinity B"] = {
221949,
},
["7.0 Follower Equipment - Mage - Green - Troop Affinity A"] = {
221950,
},
["7.0 Follower Equipment - Mage - Purple - Troop Affinity A"] = {
221951,
},
["7.0 Follower Equipment - Mage - Blue - Troop Affinity B"] = {
221952,
},
["7.0 Follower Equipment - Mage - Purple - Troop Affinity B"] = {
221953,
},
["7.0 Follower Equipment - Hunter - Green - Troop Affinity A"] = {
221954,
},
["7.0 Follower Equipment - Hunter - Purple - Troop Affinity A"] = {
221955,
},
["7.0 Follower Equipment - Hunter - Blue - Troop Affinity B"] = {
221956,
},
["7.0 Follower Equipment - Hunter - Purple - Troop Affinity B"] = {
221957,
},
["7.0 Follower Equipment - Warrior - Green - Troop Affinity A"] = {
221958,
},
["7.0 Follower Equipment - Warrior - Purple - Troop Affinity A"] = {
221959,
},
["7.0 Follower Equipment - Warrior - Blue - Troop Affinity B"] = {
221960,
},
["7.0 Follower Equipment - Warrior - Purple - Troop Affinity B"] = {
221961,
},
["7.0 Follower Equipment - Warlock - Green - Troop Affinity A"] = {
221962,
},
["7.0 Follower Equipment - Warlock - Purple - Troop Affinity A"] = {
221963,
},
["7.0 Follower Equipment - Warlock - Blue - Troop Affinity B"] = {
221964,
},
["7.0 Follower Equipment - Warlock - Purple - Troop Affinity B"] = {
221965,
},
["7.0 Follower Equipment - Monk - Green - Troop Affinity A"] = {
221966,
},
["7.0 Follower Equipment - Monk - Purple - Troop Affinity A"] = {
221968,
},
["7.0 Follower Equipment - Monk - Blue - Troop Affinity B"] = {
221969,
},
["7.0 Follower Equipment - Monk - Purple - Troop Affinity B"] = {
221970,
},
["7.0 Follower Equipment - Druid - Green - Troop Affinity A"] = {
221971,
},
["7.0 Follower Equipment - Druid - Purple - Troop Affinity A"] = {
221972,
},
["7.0 Follower Equipment - Druid - Blue - Troop Affinity B"] = {
221973,
},
["7.0 Follower Equipment - Druid - Purple - Troop Affinity B"] = {
221974,
},
["7.0 Follower Equipment - Paladin - Green - Troop Affinity A"] = {
221975,
},
["7.0 Follower Equipment - Paladin - Purple - Troop Affinity A"] = {
221976,
},
["7.0 Follower Equipment - Paladin - Blue - Troop Affinity B"] = {
221977,
},
["7.0 Follower Equipment - Paladin - Purple - Troop Affinity B"] = {
221978,
},
["7.0 Follower Equipment - Priest - Green - Troop Affinity A"] = {
221979,
},
["7.0 Follower Equipment - Priest - Purple - Troop Affinity A"] = {
221981,
},
["7.0 Follower Equipment - Priest - Blue - Troop Affinity B"] = {
221982,
},
["7.0 Follower Equipment - Priest - Purple - Troop Affinity B"] = {
221983,
},
["7.0 Follower Equipment - Death Knight - Green - Troop Affinity A"] = {
221984,
},
["7.0 Follower Equipment - Death Knight - Purple - Troop Affinity A"] = {
221985,
},
["7.0 Follower Equipment - Death Knight - Blue - Troop Affinity B"] = {
221986,
},
["7.0 Follower Equipment - Death Knight - Purple - Troop Affinity B"] = {
221987,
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
222003,
222007,
222009,
222011,
280333,
},
["Esmagamento de Raios"] = {
222008,
},
["O Dom do Profeta"] = {
222014,
222137,
233796,
},
["Icor Pesadelar"] = {
222015,
222023,
222025,
222027,
},
["Infusão em Natureza"] = {
222020,
397356,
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
["Intrépido"] = {
222040,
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
["Vínculo Celestial"] = {
222057,
222058,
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
["Lâmina Infernal"] = {
222078,
},
["Repreensão Odiosa"] = {
222082,
222085,
222086,
222103,
222104,
},
["Alonso Faol"] = {
222094,
222095,
},
["O jogador está em combate"] = {
222097,
},
["Semente das Chamas"] = {
222101,
222102,
422333,
422426,
423261,
423302,
424665,
424978,
425403,
430582,
430584,
},
["Bônus de Respiração Subaquática"] = {
222105,
},
["Bônus de Andar sobre a Água"] = {
222106,
},
["Chamas Turbulentas"] = {
222108,
222111,
},
["Clarão do Paraíso"] = {
222109,
225992,
},
["Pólen Revigorante"] = {
222114,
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
["Gorja Corrosiva"] = {
222125,
222126,
222136,
222374,
241109,
241111,
241113,
241117,
241278,
250548,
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
222131,
222153,
232692,
437620,
437839,
437960,
463609,
464259,
1245582,
1245586,
1245591,
1245594,
1245595,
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
["Impacto Mental em Massa"] = {
222145,
249260,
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
222167,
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
["Baluarte de Meridiano"] = {
222174,
222176,
},
["Morte Vinda das Sombras"] = {
222177,
},
["Delírio"] = {
222178,
233396,
233397,
249256,
},
["Kit de Substituição de Animação do Punho de Prata"] = {
222181,
},
["Bomba de Draco"] = {
222185,
222404,
},
["Convocar Legião de Diabretes"] = {
222186,
222188,
222195,
},
["Icor Volátil"] = {
222187,
222191,
222194,
222197,
},
["Espinho"] = {
222198,
222199,
222213,
222217,
},
["Alívio do Anjo da Cura"] = {
222201,
},
["Ginete de Bronze Prestigioso"] = {
222202,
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
222317,
},
["Brincando com Fósforos"] = {
222206,
},
["Na Sala do Chefe"] = {
222210,
},
["Verificação Periódica do Tornado de Aço"] = {
222214,
},
["Estupor da Runa de Armadilha"] = {
222218,
},
["Que entre o Vraikal"] = {
222220,
},
["Impacto de Hargal"] = {
222221,
},
["Sopro Fulgurante"] = {
222224,
222229,
226690,
226691,
241180,
252673,
402344,
405626,
409093,
409094,
409238,
410684,
},
["Fertilizar"] = {
222225,
222433,
223104,
255875,
},
["Expelir"] = {
222227,
362316,
403270,
403309,
403371,
403427,
448143,
448146,
450137,
451405,
463247,
463248,
},
["Ah, Nau!"] = {
222228,
222232,
},
["Entusiasmo Peçonhento"] = {
222231,
},
["Gerar Aniquilador Vil"] = {
222234,
},
["Ginete Real Prestigioso"] = {
222236,
},
["Ginete Florestal Prestigioso"] = {
222237,
},
["Ginete Ebúrneo Prestigioso"] = {
222238,
},
["Ginete Lazúli Prestigioso"] = {
222240,
},
["Ginete da Meia-noite Prestigioso"] = {
222241,
},
["Punhos de Lasca de Gelo"] = {
222243,
222244,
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
["Traztormenta"] = {
222251,
},
["The Invasion of Niskara: Step 07 - Kil'jaeden Despawn"] = {
222254,
},
["Rocket Fishing Credit"] = {
222261,
},
["Determinação Lúgubre"] = {
222267,
222278,
},
["Retidão da Aurorita"] = {
222268,
},
["Orientação da Voragem"] = {
222269,
},
["Andarilho Silvestre"] = {
222270,
},
["Presença Tranquila"] = {
222272,
222294,
},
["Vantagem Sutil"] = {
222273,
},
["Completamente Pervertido"] = {
222274,
222302,
},
["Feitiçaria Arbitrária"] = {
222276,
},
["Aurorita"] = {
222277,
},
["Cuspe Maculado"] = {
222279,
222280,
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
["Machado do Tornado de Aço de Hargal"] = {
222331,
},
["Desaparecer com o Machado"] = {
222332,
},
["Cristal de Mana Ancestral"] = {
222333,
233126,
},
["Fragmentos de Mana Ancestral"] = {
222334,
},
["Gema de Mana Ancestral"] = {
222335,
222336,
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
["Baú de Roupas: Trajes de Festa Descartáveis"] = {
222367,
},
["Conjunto Terrafúria"] = {
222369,
},
["Juntar Veneno"] = {
222371,
222375,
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
["Verme"] = {
222382,
222406,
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
222394,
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
["Palavra de Poder: Égide"] = {
222403,
},
["Lenda Não Escrita"] = {
222408,
},
["Aluneth Dalaran Whispers Four-Hour Timer"] = {
222412,
},
["AI Cast - Gazing"] = {
222420,
},
["Aterrorizado!"] = {
222421,
325426,
371842,
406326,
1234800,
1236609,
1251885,
1265020,
1286549,
},
["Cercado por Trolls!"] = {
222422,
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
["Olhar de Cinzasa"] = {
222446,
222447,
222448,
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
["Uivo Vingativo"] = {
222477,
344776,
345559,
},
["Reflexo Sombrio"] = {
222478,
222479,
222481,
222485,
},
["Maremoto"] = {
222482,
222483,
},
["Talho Imundo"] = {
222484,
277035,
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
260069,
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
222508,
222510,
222511,
},
["Frenesi Feral"] = {
222509,
274837,
274838,
412269,
412271,
412279,
},
["Aliados da Natureza"] = {
222512,
},
["Olhos Transbordantes"] = {
222513,
222515,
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
["Sopro do Draco Purificado"] = {
222520,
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
222528,
222530,
},
["Impacto Debilitante"] = {
222526,
222527,
},
["Teleporte de Recuperação de Il'gynoth"] = {
222531,
},
["Bruma Congelante"] = {
222532,
222537,
},
["Verificador de Classe"] = {
222534,
222613,
},
["Interrogatório Corrompido"] = {
222535,
},
["Congelação"] = {
222536,
233583,
239639,
},
["7.0 - Class Hall - Monk - Troop Unlock - Ox Initiate - Destroy Item Creator"] = {
222539,
},
["Espalha-vileza"] = {
222540,
222544,
222554,
223006,
},
["Corruptor Vil"] = {
222541,
223005,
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
["7.0 - Class Hall - Rogue - Troop Unlock - Lonika Stillblade - Destroy Item Creator"] = {
222551,
},
["Dádiva do Corruptor Vil"] = {
222552,
},
["7.0 - Class Hall - Demon Hunter - Tech Tree Unlock - Destroy Item Creator"] = {
222553,
},
["7.0 - Class Hall - Shaman - Troop Unlock - Elementals - Destroy Item Creator"] = {
222555,
},
["7.0 - Class Hall - Shaman - Tech Tree Unlock - Destroy Item Creator"] = {
222556,
227784,
},
["7.0 - Class Hall - Mage - Troop Unlock - Archmage Omniara - Destroy Item Creator"] = {
222557,
},
["7.0 - Class Hall - Mage - Tech Tree Unlock - Destroy Item Creator"] = {
222558,
},
["7.0 - Class Hall - Hunter - Troop Unlock - Troop A - Destroy Item Creator"] = {
222559,
},
["7.0 - Class Hall - Warrior - Troop Unlock - Troop A - Destroy Item Creator"] = {
222560,
},
["7.0 - Class Hall - Warrior - Tech Tree Unlock - Destroy Item Creator"] = {
222561,
},
["7.0 - Class Hall - Druid - Troop Unlock - Troop A - Destroy Item Creator"] = {
222562,
},
["7.0 - Class Hall - Druid - Tech Tree Unlock - Destroy Item Creator"] = {
222563,
},
["7.0 - Class Hall - Paladin - Troop Unlock - Troop A - Destroy Item Creator"] = {
222564,
},
["7.0 - Class Hall - Paladin - Tech Tree Unlock - Destroy Item Creator"] = {
222565,
},
["7.0 - Class Hall - Priest - Troop Unlock - Troop A - Destroy Item Creator"] = {
222566,
},
["7.0 - Class Hall - Priest - Tech Tree Unlock - Destroy Item Creator"] = {
222567,
},
["7.0 - Class Hall - Death Knight - Troop Unlock - Troop A - Destroy Item Creator"] = {
222568,
},
["7.0 - Class Hall - Death Knight - Tech Tree Unlock - Destroy Item Creator"] = {
222569,
},
["7.0 - Class Hall - Tech Tree - Paladin - WQ Nuke"] = {
222574,
},
["7.0 - Class Hall - Priest - Tech Tree - Prayer of Fortitude"] = {
222577,
},
["Bênção da Ordem"] = {
222578,
},
["7.0 - Class Hall - Tech Tree - Warrior  - WQ Nuke"] = {
222579,
},
["7.0 - Class Hall - Tech Tree - Demon Hunter  - WQ Nuke"] = {
222580,
},
["Empalado em Vileza"] = {
222581,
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
222593,
222595,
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
["Berrante Vraikal Forjado em Tempestade"] = {
222630,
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
222641,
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
["Thal'kiel Main Area Talk Buff"] = {
222649,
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
["Corrupção Ótica"] = {
222671,
222672,
222673,
222674,
222675,
},
["Sair do Fogo-fátuo"] = {
222680,
},
["Grouper Trigger"] = {
222684,
},
["Vulto Vinculador"] = {
222685,
},
["Amarras do Pesadelo"] = {
222687,
},
["Pedra de Regresso de Dalaran"] = {
222695,
450410,
1245828,
},
["Tur Patafúria"] = {
222696,
222697,
222752,
222762,
222763,
},
["Soar o Gjallarhorn"] = {
222701,
},
["Sonhos Envenenados"] = {
222705,
222706,
222711,
222715,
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
["Barragem de Terror"] = {
222716,
},
["Conspurcação"] = {
222719,
222725,
222760,
365300,
},
["Xavius Intro"] = {
222726,
},
["Entrar no Templo Eterluz"] = {
222727,
},
["Plantar Árvore"] = {
222728,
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
222769,
222770,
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
222778,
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
["Tintura Nóxia"] = {
222781,
222784,
},
["Conjunto de Malorne"] = {
222792,
},
["Mirada Torturante"] = {
222793,
222824,
329376,
329377,
},
["Ripostar Medonho"] = {
222794,
},
["Conversation - Azsuna Felguard"] = {
222800,
},
["Tabuleta, Vai!"] = {
222801,
222898,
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
222851,
222854,
},
["Dádiva do Sedento de Mana"] = {
222852,
222855,
},
["Dádiva do Caçador de Sangue"] = {
222853,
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
222895,
227615,
227621,
228249,
228958,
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
["Lâmina de Enxofre"] = {
222906,
},
["Espelho de Narcissa"] = {
222907,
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
222912,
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
274441,
274442,
274443,
390713,
459567,
459572,
},
["Irradiando Pesadelo"] = {
222932,
222934,
},
["Congelamento Instantâneo de Hodir"] = {
222933,
},
["A Change in Scenery"] = {
222937,
},
["100 de Mana Ancestral"] = {
222942,
},
["300 de Mana Ancestral"] = {
222945,
},
["150 de Mana Ancestral"] = {
222947,
},
["Revis Capitão"] = {
222949,
},
["200 de Mana Ancestral"] = {
222950,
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
["Teleporte: Câmara de Eyir"] = {
222967,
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
222978,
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
["Triunfo da Luz"] = {
222992,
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
223011,
223017,
226976,
248157,
248158,
276316,
276317,
},
["Habitante das Profundezas"] = {
223018,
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
["Evocar Esferas do Caos"] = {
223034,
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
["Terror em Erupção"] = {
223038,
},
["Jogadores Entram na Clareira da Lua"] = {
223040,
},
["Remanescente Arcano de Falanaar"] = {
223041,
241232,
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
["Golpe Refrator"] = {
223047,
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
["Bezerro Ribeirinho"] = {
223110,
},
["Void Bunny"] = {
223113,
},
["Torpor Final"] = {
223121,
},
["Sobrecarga de Luz"] = {
223126,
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
["Miçanga Prismática"] = {
223143,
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
["Dádiva de Argus"] = {
223163,
223164,
223165,
223173,
},
["Sobrecarregado com Luz"] = {
223166,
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
["Portal para Suramar 01"] = {
223209,
223229,
},
["Planted Dirt Mound 1 Tracking Aura"] = {
223211,
},
["Planted Dirt Mound 2 Tracking Aura"] = {
223212,
},
["Teleportar para a Fissura"] = {
223216,
223217,
223237,
225811,
},
["Cervejaria"] = {
223218,
},
["Evocar Esferas da Natureza Caóticas"] = {
223219,
},
["Abençoado"] = {
223220,
278680,
},
["7.0 - Class Hall - Warrior - Loyalty of the Valarjar Troop Grant"] = {
223224,
},
["Conjunto de Armadura do Mantenedor da Lei"] = {
223231,
},
["Conjunto de Armadura do Julgamento"] = {
223238,
},
["Portal para Suramar 02"] = {
223245,
223257,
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
["Queimem!"] = {
223299,
},
["Peixeira do Guaiamum"] = {
223303,
},
["Encontrar Osso"] = {
223305,
},
["Conceder Fé"] = {
223306,
343618,
},
["Carne Calcinante"] = {
223307,
223308,
},
["Lerdeza Ilusória"] = {
223311,
},
["Cutilada Meteórica"] = {
223312,
359812,
360378,
},
["Portal para Suramar 03"] = {
223313,
223314,
},
["O Exército Illidari: Shivarra - Sacrificando Sevis Flameluz 03"] = {
223315,
},
["Corda do Mestre de Matilha"] = {
223318,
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
223333,
226670,
240958,
241714,
242780,
244623,
250913,
},
["Atualização Noctívoro Famélico"] = {
223334,
263159,
},
["Convidado de Odyn"] = {
223335,
},
["Filhotinho de Quirígneo"] = {
223339,
},
["Boneco Consumir Fruta"] = {
223340,
},
["Cavalo de Guerra Guilneano Cruel"] = {
223341,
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
["Triciclo de Guerra Cruel"] = {
223354,
},
["Bile Gosmenta"] = {
223355,
223357,
223361,
223364,
},
["Evocar Sinalizador de Hadggar"] = {
223356,
},
["Corginélio"] = {
223359,
},
["Guerrastruz Cruel"] = {
223363,
},
["Evoca Bolha de Erunak para Vashj'ir"] = {
223369,
},
["Transformar Lente de Teleporte"] = {
223370,
},
["Afinidade com Éter"] = {
223371,
223372,
},
["Vomitadão"] = {
223373,
223374,
223391,
223401,
223403,
223404,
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
223381,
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
["Natureza Caótica"] = {
223386,
223387,
223389,
},
["Salva de Ira Medonha"] = {
223392,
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
["Lagan"] = {
223409,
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
420128,
},
["Esporos do Pesadelo"] = {
223423,
223427,
228509,
},
["Rastro de Sangue"] = {
223426,
223520,
224067,
224069,
224070,
249259,
249263,
249264,
1284567,
},
["Salto Fulgurante"] = {
223433,
223435,
1298300,
1298301,
1298302,
},
["Conjunto de Vestimenta da Profecia"] = {
223436,
},
["Colapso da Noite"] = {
223437,
},
["Celebrado Demais"] = {
223439,
},
["Poluir"] = {
223441,
},
["Devolver Sinalizador de Telemancia Móvel"] = {
223444,
},
["Máscara de Festa Caseira"] = {
223446,
},
["Núcleo da Depravação"] = {
223447,
223513,
223514,
223515,
223516,
223517,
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
472782,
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
["Queda de Vento"] = {
223488,
},
["Totem de Queda de Vento"] = {
223491,
223493,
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
["Arnês Bélico do Chifre Celeste"] = {
223497,
},
["Arnês Bélico da Crina Corrente"] = {
223498,
},
["Arnês Bélico do Totem de Sangue"] = {
223499,
},
["Arnês Bélico de Alta Montanha"] = {
223500,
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
223594,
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
["Onda de Depravação"] = {
223521,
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
223549,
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
["Céu Cadente"] = {
223567,
223568,
223597,
},
["Conjurar Frasco de Chamarcana"] = {
223570,
},
["Frutinhas Espirituais"] = {
223573,
},
["Elekk de Guerra Cruel"] = {
223578,
279150,
279155,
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
["Explosão Mística"] = {
223585,
223588,
1278011,
1278012,
},
["Chuva Estelar Sombria"] = {
223589,
223590,
223596,
},
["Frutassol"] = {
223595,
},
["Cordões de Mana"] = {
223598,
},
["Presença Fenecida"] = {
223599,
223632,
},
["Frutinhas Oníricas"] = {
223602,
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
225042,
245040,
250623,
252250,
252255,
252256,
252257,
252310,
259032,
419144,
421922,
421923,
430443,
451395,
451396,
451397,
},
["Setas Moldadas pela Noite"] = {
223623,
223624,
223627,
223628,
223634,
223646,
223708,
},
["Escudo da Legião"] = {
223626,
227142,
},
["Efeito de Aparecimento de Constructo Arcano"] = {
223629,
},
["Lançar Lírio d'Água Hipnótico"] = {
223631,
},
["Golpe Gosmento"] = {
223633,
},
["Lightbound Object Crash Visual"] = {
223638,
},
["Espalhador Vil de Bolso"] = {
223639,
},
["Globo de Vileza"] = {
223640,
223642,
223644,
223645,
},
["Estouro Assombroso"] = {
223647,
223650,
},
["Impulso Gosmento"] = {
223655,
223668,
223671,
223674,
234585,
},
["Encalhando"] = {
223656,
223663,
},
["Detenha Gul'dan: Aceitar Missão"] = {
223661,
},
["Óculos de Espião Estilosos"] = {
223665,
},
["Caulespinho"] = {
223667,
},
["Botão de G'Hanir"] = {
223670,
},
["Lançamento Reverso: Revelar"] = {
223672,
},
["Flor do Bosque Onírico Perfeita"] = {
223676,
},
["75 de Mana Ancestral"] = {
223677,
},
["Uma Estrela Cadente"] = {
223679,
223694,
},
["Cancel Holy Wrath"] = {
223683,
},
["Cancel Arcane Bar"] = {
223684,
},
["Energia Estável Noturna"] = {
223685,
223686,
223688,
223689,
},
["Insanidade Súbita"] = {
223687,
},
["Uma Estrela Cadente para Dan"] = {
223690,
},
["Caos Verdadeiro"] = {
223693,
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
223712,
223714,
223716,
223718,
},
["Equipamento de Batalha Couraçado"] = {
223711,
},
["Mais... MAIS, MAIS, MAIS!"] = {
223715,
223723,
223725,
223737,
},
["Conjunto de Armadura do Armipotente"] = {
223717,
},
["Death Cosmetic State"] = {
223721,
},
["Pólen de Helianto"] = {
223722,
},
["Rugido Troante"] = {
223730,
1283721,
},
["Arrebenta Membros"] = {
223731,
},
["Galho Antigo"] = {
223733,
},
["Cosmetic - Carrying Basket 1"] = {
223738,
},
["Conjunto de Armadura do Destruidor"] = {
223739,
},
["Aumentar Dano"] = {
223740,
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
["Brasão do Heroísmo"] = {
223753,
223756,
},
["Brasão da Chacina"] = {
223754,
223757,
},
["Brasão da Devastação"] = {
223755,
223758,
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
235918,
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
223805,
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
["Extrator de Lenha Mecanizado"] = {
223814,
},
["Desígnio Divino"] = {
223817,
223819,
408458,
408459,
},
["Acalmar Raposa"] = {
223825,
},
["Ramo de Arcan'dor"] = {
223826,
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
["Teleportar para Karazhan"] = {
223838,
},
["Rocha de Estimação"] = {
223839,
},
["Toxina Sedutora"] = {
223843,
223873,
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
["Mísseis de Fogo Místico"] = {
223866,
223869,
},
["Evocar Espreitador"] = {
223867,
},
["Summon Stalker Cosmetic Aura"] = {
223870,
},
["Chamar Assassinos"] = {
223874,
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
223922,
224235,
224677,
227892,
342601,
342607,
342609,
1223521,
1224070,
1273004,
},
["Nova Pervertida"] = {
223923,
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
["Canções da Horda"] = {
223937,
223940,
},
["Canções da Aliança"] = {
223938,
223941,
},
["Bocaturva Segura o Coração da Luz"] = {
223942,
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
["Jorro de Vitríolo"] = {
223957,
},
["7.0 Follower Equipment - All - Blue - Short Duration"] = {
223959,
},
["7.0 Follower Equipment - All - Green - Short Duration"] = {
223960,
},
["7.0 Follower Equipment - All - Purple - Short Duration"] = {
223961,
},
["Voar para Áquerus"] = {
223962,
},
["Escuridão Corruptora"] = {
223965,
223966,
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
367299,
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
["7.0 Follower Equipment - All - Green - Long Duration"] = {
223978,
},
["7.0 Follower Equipment - All - Blue - Long Duration"] = {
223979,
},
["7.0 Follower Equipment - All - Purple - Long Duration"] = {
223980,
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
["Aprimoramento Profanado"] = {
224001,
284307,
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
["7.0 - Class Hall - Hunter - Tech Tree Unlock - Destroy Item Creator"] = {
224034,
},
["7.0 - Class Hall - Warlock - Tech Tree Unlock - Destroy Item Creator"] = {
224038,
},
["Feixe Ultranegro"] = {
224039,
224040,
},
["Punhos Vis"] = {
224041,
224042,
},
["Ovin Desbloqueado"] = {
224045,
225696,
},
["Spawn Flameweaver Ovin Buff Trigger"] = {
224046,
},
["Fúria de Tecechamas"] = {
224047,
},
["Vácuo Caótico"] = {
224049,
224053,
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
["Explosão de Sangue"] = {
224056,
},
["Sanha do Demossauro"] = {
224059,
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
431200,
441994,
449487,
464059,
1266684,
},
["Mordida do Demossauro"] = {
224073,
224074,
},
["Coleira Elétrica do Demossauro"] = {
224076,
224078,
},
["Eliminar Inseto"] = {
224083,
},
["Exterminar Inseto"] = {
224084,
},
["Devastação Mental"] = {
224087,
224088,
238584,
316711,
316713,
},
["Narcolepsia"] = {
224091,
249257,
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
["Marca da Corça"] = {
224123,
},
["Tending Cosmetic"] = {
224124,
},
["Gume Gélido"] = {
224126,
247240,
},
["Surto Crepitante"] = {
224127,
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
["Arcano da Nascente da Noite"] = {
224146,
224147,
},
["Artimanha de Jacin"] = {
224148,
224149,
},
["Juramento do Traidor"] = {
224150,
224151,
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
224164,
224165,
224167,
},
["Ping Palanquin"] = {
224168,
},
["Infusão do Mestre da Caça"] = {
224169,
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
["Impacto Estelar"] = {
224181,
224194,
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
["Despedaçar Meridiano"] = {
224199,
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
["Despedaçamento em Arco"] = {
224205,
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
["Selar Sina"] = {
224229,
},
["Lançamento de Talfurion"] = {
224231,
},
["Sina Desgraçada"] = {
224234,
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
["Nascente Arcana"] = {
224246,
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
456627,
456630,
456634,
456689,
},
["Cura Lenta"] = {
224267,
},
["Celestial"] = {
224270,
224271,
224272,
},
["Teleporte: Crisol Lunar"] = {
224273,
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
["Owen Test"] = {
224300,
},
["Empurrar item - Pelego Pestilento de Nythendra"] = {
224308,
},
["Totem Inacabado"] = {
224309,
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
["Solenidade"] = {
224346,
224347,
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
["Feixe de Cronos"] = {
224359,
224366,
224383,
},
["Polimorfia de Volatilidade Inimaginável"] = {
224362,
},
["Pré-carregar aparência de fase pessoal de PxA"] = {
224367,
},
["Fazer desaparecer aparência de fase pessoal de PxA imediatamente"] = {
224368,
},
["Seta Luminosa"] = {
224378,
},
["Urna Funerária Encantada"] = {
224379,
},
["Anotações de Pesquisa de Krytos"] = {
224380,
},
["Cristal de Meridiano Volátil"] = {
224381,
},
["Pedra Infinita"] = {
224382,
},
["Chamada de Habilidade de Lacaio Maníaco 01"] = {
224386,
},
["Golpe Estelar"] = {
224387,
225374,
},
["Aura de Calor Abrasante"] = {
224388,
224389,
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
["Elekk de Pelúcia de Lembrança"] = {
224397,
},
["Apanhar Elekk"] = {
224398,
},
["Conversation: TEST"] = {
224400,
},
["Raptor de Pelúcia de Lembrança"] = {
224401,
},
["Apanhar Raptor"] = {
224402,
},
["Escriba da Corte"] = {
224403,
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
["Almoço do Demossauro"] = {
224412,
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
["Rasgo de Ashamane"] = {
224435,
},
["Cosmetic Use Standing Loop"] = {
224439,
},
["Mudar de Facção"] = {
224443,
},
["Sorvendo"] = {
224447,
255725,
},
["Cuspindo Veneno"] = {
224464,
224465,
},
["Aura de Energia"] = {
224470,
},
["Aura de Energia nível 02"] = {
224472,
},
["Pelenosa"] = {
224481,
},
["Reverter Ferimentos"] = {
224488,
},
["Mistura Clássica dos Andarilhos da Pedra de Fogo"] = {
224489,
},
["Lâmina Arcana"] = {
224511,
262907,
262926,
1252909,
1252910,
1265561,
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
["1 de Mana Ancestral"] = {
224531,
224533,
},
["3 de Mana Ancestral"] = {
224534,
},
["5 de Mana Ancestral"] = {
224535,
},
["Açoitadeira do Pesadelo"] = {
224536,
},
["Criar Armamentos"] = {
224540,
},
["Ping Iron Defenders"] = {
224545,
},
["Worgen Conversation"] = {
224546,
},
["Fome de Zevrim"] = {
224550,
},
["Água Frígida"] = {
224558,
224559,
},
["Marca Celestial"] = {
224560,
224561,
},
["Energizar Moreia de Mana"] = {
224562,
},
["Arma Envolta em Chamas"] = {
224567,
224569,
260062,
260064,
},
["Supressão em Massa"] = {
224568,
},
["Os Alfanjes do Terror"] = {
224571,
224582,
232684,
},
["Aviso de Aquecimento"] = {
224592,
},
["Arremetida Vil"] = {
224596,
224600,
1293021,
1293022,
1293023,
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
["Projétil de Fogovil"] = {
224656,
384657,
},
["Chamado da Ninhada"] = {
224659,
224661,
225227,
438877,
438879,
438883,
},
["Veneno de Aranita Malévola"] = {
224662,
224663,
},
["Teleporte: Falanaar"] = {
224669,
},
["Teleporte: Lua Minguante"] = {
224670,
228971,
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
["Energia Vil Condensada"] = {
224679,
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
["Nascente de Lava"] = {
224702,
},
["Julgamento Sumário"] = {
224704,
},
["O Apanhador de Sonhos de Esmeralda"] = {
224706,
},
["Lançar Refugo"] = {
224707,
224708,
224709,
},
["Estouro de Nascente de Lava"] = {
224710,
},
["Ping do Boneco de Ailen"] = {
224714,
},
["Lavar Dinheiro"] = {
224716,
},
["Carrasco Fantasma"] = {
224725,
224727,
224728,
},
["Drenar Tempo"] = {
224731,
},
["Investida da Cavalaria"] = {
224732,
},
["Lâminas de Flamavil"] = {
224734,
},
["Encantamento: Vento"] = {
224739,
},
["Encantamento: Chamas"] = {
224741,
},
["Bribe Arluin Credit/Mana Spend 2"] = {
224742,
},
["Analisar"] = {
224743,
261376,
261377,
329904,
370874,
},
["Livros-caixa Vivos"] = {
224745,
224746,
},
["Dilacerando Ossos"] = {
224751,
224752,
},
["O Mar!"] = {
224753,
},
["Fissura Meridional"] = {
224760,
224761,
224762,
233023,
233091,
233092,
},
["Ave de Rapina"] = {
224764,
224765,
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
["+15 Pesca"] = {
224781,
},
["Disparo da Escuridão"] = {
224782,
},
["Saída de Kalecgos"] = {
224784,
},
["Daglop Riding Visual"] = {
224785,
},
["Arvoroso do Pesadelo"] = {
224786,
},
["Recarga de Aura: Interrogado"] = {
224789,
},
["Incunábulo da Verdade"] = {
224791,
},
["Brilho Arcano"] = {
224792,
},
["Estase do Coração da Luz"] = {
224793,
224802,
},
["Rastro de Lodo"] = {
224794,
224798,
224799,
},
["Golpe Astral"] = {
224795,
},
["Celestial Calf Passive"] = {
224796,
},
["Celestial Calf Periodic"] = {
224797,
},
["Sopro Astral"] = {
224801,
374361,
387401,
454361,
},
["Celestial Calf Visual"] = {
224808,
},
["Pela Horda!"] = {
224811,
251500,
261586,
264299,
289061,
425747,
472305,
},
["Pilha de Ossos e Troços – Construir Aberração"] = {
224813,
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
["Portal: Salão do Guardião (Teleporte)"] = {
224836,
},
["Cinturão de Proto-escama Imaculado"] = {
224837,
224852,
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
224884,
224887,
224892,
},
["Transformação do Raptor Elemental"] = {
224854,
428470,
},
["Shadowy Ghost Visual State, Blue"] = {
224864,
294848,
},
["Teleporte: Dalaran – Ilhas Partidas"] = {
224869,
},
["Vasculhar o corpo"] = {
224870,
224876,
224883,
},
["Portal: Dalaran – Ilhas Partidas"] = {
224871,
224873,
},
["Resplendor da Luz"] = {
224874,
251640,
251643,
251644,
252712,
252717,
},
["Crédito – Essência do Carrasco"] = {
224875,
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
["Luz Acachapante"] = {
224882,
},
["Canalizar Míssil Arcano"] = {
224885,
},
["Poder de Trol'kalar"] = {
224886,
},
["Cutilada de Trol'kalar"] = {
224888,
},
["Teleporte de Un'goro para..."] = {
224889,
225589,
},
["Destruir Prisão Vil"] = {
224890,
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
224913,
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
["Pesadelo Pavoroso"] = {
224937,
},
["Pior Pesadelo"] = {
224938,
},
["Pesadelo Encarnado"] = {
224939,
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
224974,
224975,
224976,
224978,
},
["Glaives"] = {
224980,
225197,
289465,
},
["Eco de Falanaar"] = {
224986,
224987,
224989,
},
["Projeção de um Futuro Fal'dorei"] = {
224992,
},
["Fila para o Cenário do Arcâneo"] = {
224994,
},
["Supressão Sombria"] = {
224995,
},
["Estágio 3 Cena"] = {
224996,
224998,
},
["Potencialização de Iridi"] = {
224999,
},
["Arremesso de Aranha"] = {
225000,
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
["Energia Ardente"] = {
225019,
},
["Cristais de Vinculação de Aegwynn"] = {
225020,
225027,
225028,
225030,
},
["Vê só o que quer"] = {
225021,
},
["Posicionando Pergaminho Ancestral de Meitre"] = {
225023,
225025,
225026,
},
["Evocar Verstok"] = {
225029,
},
["Carapaça Viva"] = {
225033,
},
["Manter Evocação: Iadreth"] = {
225034,
},
["Aegisjalmur, os Guarda-braços do Espanto"] = {
225036,
225056,
},
["Mácula do Pesadelo"] = {
225048,
},
["Focar Sentidos"] = {
225049,
},
["Sentidos Focados"] = {
225051,
},
["Poda"] = {
225052,
},
["Illidan Test Spell 01"] = {
225053,
225054,
},
["Explosão de Árvore"] = {
225058,
},
["Armadura Fortalecida"] = {
225059,
225060,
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
["Veneno Corruptor"] = {
225067,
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
["Raízes Espoliadoras"] = {
225073,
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
["Chuva de Imundície"] = {
225079,
225081,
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
["Portal: Saída de Ulduar (Teleporte)"] = {
225097,
},
["Horde Aggro Area Trigger Large"] = {
225098,
},
["Alliance  Aggro Area Trigger Large"] = {
225099,
},
["Estação de Recarga"] = {
225100,
},
["Recarga Poderosa"] = {
225101,
},
["Teleporte Vil"] = {
225103,
},
["Jorro Arcânico"] = {
225105,
},
["Conversa da Morte de Krosus"] = {
225106,
},
["As Lâminas de Guerra Aldrachi"] = {
225107,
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
["Ataque Arcano"] = {
225119,
},
["_JKL - SQL Reference"] = {
225121,
},
["Onda de Choque Cristalina"] = {
225123,
225716,
1224414,
1226823,
1233411,
1233416,
1243721,
1279371,
},
["Acelerando"] = {
225125,
225719,
278253,
},
["Bolo Delicioso!"] = {
225126,
225723,
231290,
},
["Revés Arcano"] = {
225127,
385343,
},
["Tranquilidade da Nascente da Noite"] = {
225128,
225724,
225725,
229670,
},
["Triunvirato"] = {
225129,
},
["Constelações"] = {
225136,
},
["Portal Estelar"] = {
225137,
},
["Presciência"] = {
225139,
409311,
410089,
424293,
},
["Contrato Infernal"] = {
225140,
},
["Raiva Enlouquecida Vil"] = {
225141,
225777,
},
["Pacto Nefasto"] = {
225142,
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
["Vê o que não quer ver"] = {
225151,
},
["Tudo ou nada: Teleporte de Oculeth"] = {
225154,
},
["Armadilha de Dedo do Frizzo"] = {
225155,
281262,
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
["Pacto do Diabrete"] = {
225167,
},
["Evocar Senhor do Fogo"] = {
225172,
225178,
},
["Lápide do Carniçal"] = {
225173,
},
["Sinalizador Grislíngua"] = {
225179,
},
["Casca Encantada"] = {
225181,
},
["Ordens dos Arqueiros"] = {
225182,
},
["Promessa do Iniciado do Boi"] = {
225185,
},
["Jura do Escudeiro"] = {
225186,
},
["Votos do Acólito"] = {
225187,
},
["Cartaz de Procura-se Bandido"] = {
225188,
},
["Marca Terrana"] = {
225189,
},
["Elo Rúnico do Aspirante"] = {
225190,
},
["Benax"] = {
225200,
},
["Growing Egg Sac Cosmetic"] = {
225204,
225259,
},
["Teleporta para Áquerus"] = {
225206,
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
344226,
},
["Foguetes!"] = {
225228,
225229,
277458,
457432,
460864,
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
["Chamas!"] = {
225235,
225237,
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
["Terror Duradouro"] = {
225263,
},
["AI Cast Mana Spend 2"] = {
225264,
},
["AI Cast Feed Theryn"] = {
225265,
},
["Laboratório Secreto do Putricida"] = {
225276,
225295,
},
["Mordida Flamejante"] = {
225286,
},
["Canção das Chamas"] = {
225290,
1228226,
},
["Voluntary Vehicle Exit Spell - Cancel Immunity"] = {
225293,
},
["Tosse Podre"] = {
225296,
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
["Setas do Caos Aleatórias"] = {
225318,
},
["Ira do Draco"] = {
225324,
225325,
225329,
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
474008,
},
["Lançamento da Transformação em Pássaro"] = {
225386,
},
["Rastreador de Energia da Transformação em Aranha"] = {
225387,
},
["Escudo Protetor"] = {
225389,
225391,
225399,
1226097,
},
["Pó Estelar"] = {
225390,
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
["Fusão de Comida"] = {
225405,
225406,
},
["Uivo Pesaroso"] = {
225407,
},
["Salva Definhante"] = {
225410,
},
["Sifão em Massa"] = {
225412,
},
["Maldição Noturna"] = {
225414,
225415,
},
["Drenar os Vivos"] = {
225420,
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
323546,
323557,
337045,
355315,
},
["Portal da Cidade: Shala'nir"] = {
225428,
},
["Self-Stun + Visual"] = {
225431,
},
["Portal da Cidade: Sashj'tar"] = {
225434,
},
["Portal da Cidade: Kal'delar"] = {
225435,
},
["Portal da Cidade: Faronaar"] = {
225436,
},
["Violent Winds Cosmetic"] = {
225437,
225438,
225439,
225441,
},
["Portal da Cidade: Lian'tril"] = {
225440,
},
["Extrato do Sangue de Sargeras"] = {
225443,
},
["Marcha do Grão-Lorde"] = {
225455,
},
["Talho Selvagem"] = {
225466,
255931,
},
["Estado de Espera do Eco Temporal - Anel Arcanético"] = {
225471,
},
["Montar Canhão Vil"] = {
225477,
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
["Dádiva dos Elementos"] = {
225506,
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
["Carregar Bomba-mágica"] = {
225513,
},
["Céu Vil"] = {
225515,
},
["Glifo da Corça"] = {
225531,
},
["Glifo de Florescer Outonal"] = {
225534,
233059,
},
["Metamorfose Sanguínea"] = {
225562,
250451,
258080,
},
["Canalização de Pesadelo"] = {
225565,
},
["Evocação de Perscrutador do Frenesi"] = {
225566,
},
["Insígnia da Honra"] = {
225567,
},
["Teleportal Lens Transform SMALL"] = {
225569,
},
["Perscrutador Envia Ping para Famélico"] = {
225570,
},
["Portal para Suramar 04"] = {
225571,
225582,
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
["Liberação Arcânica"] = {
225583,
},
["Impedimento 04 do Portal para Suramar"] = {
225584,
},
["Conjurar Água de Geleira"] = {
225586,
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
["Conversa de Thal'kiel - Caveira Matraqueira"] = {
225633,
225634,
225636,
225639,
225640,
225641,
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
["Sapujo"] = {
225663,
1294165,
},
["Peluscante"] = {
225664,
},
["Portal para Suramar 05"] = {
225665,
225667,
},
["Impedimento 05 do Portal para Suramar"] = {
225666,
},
["Vuuuuush!"] = {
225668,
},
["Melhoria de qualidade"] = {
225669,
},
["Reverse Cast Roc Trigger (DEMON CREATOR)"] = {
225671,
},
["Portal para Suramar 06"] = {
225673,
225675,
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
["Promessas de N'ero"] = {
225683,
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
["Pegar Murloc"] = {
225687,
},
["Murloc de Pelúcia de Lembrança"] = {
225688,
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
["Repulsão de Dargrul para o Fundo do Cenário"] = {
225704,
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
["Patada Arcana"] = {
225721,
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
["Signo do Hipopótamo"] = {
225749,
},
["Ansioso pela Batalha"] = {
225750,
225751,
},
["Signo da Lebre"] = {
225752,
},
["Signo do Dragão"] = {
225753,
},
["Portão da Morte de Dalaran"] = {
225754,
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
["Traquinas"] = {
225761,
},
["Meteoro do Éter"] = {
225764,
},
["Hipogrifo Pena de Meridiano"] = {
225765,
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
225781,
225784,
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
225790,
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
["Mojo Extragrosso"] = {
225798,
},
["Distorção Temporal Maior"] = {
225800,
},
["Magia Lacrada"] = {
225801,
225802,
225803,
},
["Pilares da Noite"] = {
225804,
225805,
225806,
225807,
},
["Inversão Temporal"] = {
225809,
},
["Evocação de Espelho"] = {
225816,
},
["Catalisador de Mana"] = {
225818,
},
["Criar Pia de Mana"] = {
225819,
},
["Banho Arcano"] = {
225820,
},
["Criar Chuveiro Arcano"] = {
225821,
},
["Posicionar Globo de Luz"] = {
225824,
},
["Evocar Anomalia Astral"] = {
225825,
},
["Dispersar Corço"] = {
225827,
253715,
},
["Abrindo Caixa de Pó"] = {
225828,
},
["Evocar Infernal Colossal"] = {
225830,
},
["Boneco Infernal Colossal"] = {
225831,
},
["Fogo-fátuo do Brilho da Noite"] = {
225832,
225836,
},
["Sonho do Despertar"] = {
225835,
225838,
225839,
278513,
278958,
392221,
392223,
},
["Reflexo Cintilante"] = {
225840,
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
["Destino Escolhido"] = {
225845,
225846,
},
["Enviar Evento de Reiniciação"] = {
225849,
},
["Illidan Colide com o Chão"] = {
225850,
},
["Rechaçar Força"] = {
225851,
},
["Espinheiras Envenenadas"] = {
225856,
225858,
},
["Torrente de Água"] = {
225859,
442095,
442098,
442100,
1272335,
1272336,
1280112,
1282742,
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
["Prospecção em Massa de Pedra de Meridiano"] = {
225902,
},
["Prospecção em Massa de Vilardósia"] = {
225904,
},
["Veneno de Alma"] = {
225908,
225909,
},
["Ruptura Interna"] = {
225917,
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
["Essência Absorvida"] = {
225953,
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
["Poste Furioso"] = {
226040,
},
["Voz do Trovão - Abandonar Teleporte"] = {
226042,
},
["Voz do Trovão - Abandonar"] = {
226043,
},
["Simetria de Shivarra"] = {
226045,
226318,
},
["Transformação em Druida"] = {
226046,
},
["Poste Feliz"] = {
226047,
},
["Poste Pensativo"] = {
226048,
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
226066,
},
["Ajudando os Elementos"] = {
226064,
},
["Portal de Transporte de Joel"] = {
226065,
},
["Chamado Guinchado"] = {
226070,
226079,
},
["Reagrupar"] = {
226071,
238576,
240005,
433115,
463931,
1217475,
1224481,
1225919,
1263289,
},
["Pesadelos Lúcidos"] = {
226075,
},
["Chão Ensombrado"] = {
226081,
},
["Chão Enflamado"] = {
226082,
},
["Permitir Aura de Batida Terrestre"] = {
226086,
},
["Eletro-choque XLC"] = {
226087,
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
["Forjar Gato-de-sabre"] = {
226095,
},
["Forjar Hipogrifo"] = {
226097,
},
["Armas Heroicas: Paladino"] = {
226101,
},
["Seta da Noite"] = {
226102,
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
["Cobertura de Infusão de Meridiano"] = {
226147,
},
["Eletro-choque XLH"] = {
226148,
},
["Eletro-choque XLR"] = {
226149,
},
["Eletro-choque XLA"] = {
226151,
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
229877,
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
226165,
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
["Ampola de Gosma Verde"] = {
226175,
},
["Forceitem Owlcat Feather"] = {
226176,
},
["Torrente Liberada"] = {
226177,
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
["Reconstituição Arcana"] = {
226206,
},
["Miasma Sombrio"] = {
226207,
335699,
335711,
337180,
1246231,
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
1286140,
1286141,
1286219,
1286642,
},
["Forceitem First Book"] = {
226223,
},
["Forceitem Reward Book"] = {
226224,
},
["Ressonância Volátil"] = {
226229,
1228446,
1228453,
},
["Vaga Esperança"] = {
226231,
},
["Códice da Mente Tranquila"] = {
226234,
226241,
226248,
227239,
227240,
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
["Caos Definhante"] = {
226246,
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
226267,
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
["Ascensão Demoníaca"] = {
226285,
226362,
226383,
},
["Teleporte da Horda"] = {
226286,
},
["7.0 Demon Hunter Order Hall Cosmetic - See World Quest Nuke Core"] = {
226288,
},
["Anotações de Pesquisa Perdidas"] = {
226297,
},
["Ponto de Luz Banshee"] = {
226299,
},
["Tornou-se Amigo do Manassabre"] = {
226306,
},
["Corrupção de Pedra de Meridiano"] = {
226307,
},
["Ajudante Cervo"] = {
226308,
},
["Módulo Energizado"] = {
226310,
226461,
},
["Forma Espiritual de Águia"] = {
226319,
},
["Chama d'Alma da Fortificação"] = {
226322,
226323,
},
["Chama d'Alma da Diligência"] = {
226325,
226333,
},
["Chama d'Alma da Percepção"] = {
226326,
226334,
},
["Chama d'Alma do Rejuvenescimento"] = {
226327,
226335,
},
["Chama d'Alma do Castigo"] = {
226329,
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
394795,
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
["Maldição da Noite"] = {
226407,
},
["Fogo Noturno"] = {
226408,
231436,
357451,
357454,
422535,
422536,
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
226425,
226426,
226427,
289513,
289514,
358464,
358465,
369117,
369118,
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
226450,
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
226469,
226478,
},
["Icor Sanguíneo"] = {
226489,
226510,
226512,
340299,
340324,
342073,
},
["Brasas Vis"] = {
226495,
226506,
226683,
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
["Seta do Crepúsculo"] = {
226511,
267169,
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
["Sabedobola Maravilinda"] = {
226682,
},
["Noite Devoradora"] = {
226687,
262809,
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
["Detonar Corrompido"] = {
226713,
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
226764,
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
["Corço Resgatado"] = {
226813,
},
["Escudo de Reinhardt"] = {
226825,
},
["Bile de Serpe"] = {
226837,
},
["Lançador de Cápsula de Detonação Magnetizada"] = {
226841,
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
["Feixe de Mana"] = {
226868,
},
["Frasco de Mana de Durant"] = {
226869,
},
["Dragon Transform Cancel"] = {
226871,
},
["Impacto Calcinante"] = {
226874,
},
["Chamado de Xi'ra"] = {
226875,
226878,
},
["Valente"] = {
226876,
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
["TEMP"] = {
226891,
226892,
226893,
226894,
226895,
226896,
226897,
226898,
226899,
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
["Cuspir Icor"] = {
226936,
271498,
304799,
304800,
304804,
304806,
317500,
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
["Detonar 2.0"] = {
226949,
},
["Cosmetic - Drink Mug"] = {
226952,
},
["Rastreador de Cara"] = {
226953,
226954,
},
["Expulsão Parasítica"] = {
226955,
1242850,
1242864,
1242865,
1254199,
1265015,
1265016,
1275554,
1275555,
1275556,
1275557,
1275558,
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
226975,
226979,
226980,
226982,
226988,
227002,
227004,
227007,
227008,
227014,
227015,
227016,
227018,
227019,
227020,
227021,
227024,
227025,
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
231941,
},
["Chute Furioso"] = {
227033,
},
["Neutralizar Energias Anômalas"] = {
227039,
},
["Cortado"] = {
227040,
1312815,
},
["Tomo da Mente Tranquila"] = {
227041,
227043,
},
["Ataque Automático de Illidan"] = {
227044,
},
["Tempestade Infernal"] = {
227047,
},
["Consertar Portal"] = {
227048,
227050,
},
["Portal para Suramar"] = {
227049,
241142,
259125,
1234254,
},
["Murquinho Legionário"] = {
227051,
},
["Murquinho Capitão-cavaleiro"] = {
227052,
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
333889,
474380,
},
["Uma distração ardente: Cena do Cliente"] = {
227076,
},
["Essência do Arcano"] = {
227077,
227387,
227608,
227609,
227705,
},
["Queda da Lua"] = {
227082,
227083,
},
["Bomba-mágica Carregada"] = {
227088,
227092,
},
["Verificador de Mana"] = {
227090,
},
["Presagelo"] = {
227093,
},
["Fixar Demônio das Sombras"] = {
227101,
},
["Tempestofúria"] = {
227102,
227104,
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
["Largar Ovo do Coelhinho de Jardinova"] = {
227112,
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
["Arcano Potencializado +4"] = {
227144,
},
["Arcano Potencializado +12"] = {
227145,
},
["Arcano Potencializado +30"] = {
227146,
228207,
},
["Área Assegurada"] = {
227147,
},
["Periodic Trigger Dummy"] = {
227152,
227163,
227552,
},
["Deflexão Concentrada"] = {
227153,
},
["Fúria do Cosmos"] = {
227154,
227232,
},
["Arcano Potencializado +16"] = {
227159,
},
["Águia Guerreira"] = {
227160,
227231,
},
["Faseado no Éter"] = {
227162,
},
["Arcano Potencializado +8"] = {
227165,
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
252154,
},
["Boost 2.0 [Shaman|Enh] - Advanced Combat B - Watcher"] = {
227175,
},
["Boost 2.0 [Druid|Balance] - Advanced Combat B - Watcher"] = {
227176,
},
["Trevas Amplificadas"] = {
227178,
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
["Temporal Orb"] = {
227217,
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
["Grito Corrompido"] = {
227233,
227234,
227235,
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
["Evocar Energia Volátil"] = {
227267,
234416,
},
["Energia Volátil Passiva"] = {
227268,
},
["Abandon Quest - Karazhan Pre-Launch"] = {
227271,
},
["Sobrepor Raio de Interação - 4 m"] = {
227273,
},
["Concentrated Alluring Perfume Spill - Visual Test"] = {
227275,
},
["Cosmetic Gwindle Wand"] = {
227276,
},
["Descarga de Poder"] = {
227278,
227279,
227285,
227289,
227465,
},
["Evocar Orbe da Noite"] = {
227282,
227283,
},
["Casca Lisa"] = {
227292,
},
["Coalescer Poder"] = {
227297,
230210,
230212,
230225,
},
["Erupção Arcanética"] = {
227300,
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
["Energia Meridiana"] = {
227305,
},
["DNT - Rudaux's Dance Floor"] = {
227309,
},
["Avanços Cristacorvo"] = {
227311,
},
["Estocada Venenosa"] = {
227319,
227325,
228065,
},
["Evocar Mackay Barbarruiva"] = {
227324,
},
["Glutonaria"] = {
227327,
227330,
264004,
349627,
},
["Apito do Mestre de Voo"] = {
227334,
227343,
248906,
253937,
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
["Mezair"] = {
227339,
227693,
254644,
},
["Seta Brilhante"] = {
227341,
242481,
},
["Evocar Thalanor"] = {
227342,
},
["Bruma Ascendente"] = {
227344,
},
["Magia Magnífica"] = {
227346,
227347,
227538,
227776,
232235,
},
["IGC dissolve test"] = {
227352,
},
["[DNT] Perma Stunned Till Death"] = {
227355,
},
["Capturing the Gateway: Abandon"] = {
227357,
},
["Explosão de Mana"] = {
227364,
},
["Investida Espectral"] = {
227365,
227367,
227587,
227645,
288959,
288960,
306818,
306822,
306823,
329753,
329757,
},
["Mod Scale +10% [DNT]"] = {
227369,
},
["Encontro Vincula Aura (Sala Quebrada)"] = {
227371,
},
["Lamento de Mãe"] = {
227372,
},
["Quest Launch: Suramar Breadcrumb"] = {
227373,
},
["Evocar Manamaníaco de Lunapoente"] = {
227375,
},
["Mão Inicial"] = {
227388,
233428,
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
227405,
227406,
227444,
227447,
},
["Controlador de Energia de Odyn - Sagrado"] = {
227407,
},
["Novo Crescimento"] = {
227408,
227409,
},
["Resplendor Maravilhoso"] = {
227410,
227416,
},
["Controlador de Energia de Odyn - Trovão"] = {
227411,
},
["Poção do Amor nº 13"] = {
227412,
},
["Ventania Flamejante Arrebatadora"] = {
227449,
227452,
227453,
227467,
227471,
},
["Asas do Assistente Alado"] = {
227450,
},
["Energizar Devorador de Mana"] = {
227451,
232066,
},
["Arremessar \"Coisas\""] = {
227461,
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
["Ventania Flamejante"] = {
227480,
230213,
230215,
230226,
231952,
231963,
231978,
},
["Caos Estourante"] = {
227492,
},
["Chapéu de Vela"] = {
227497,
},
["Roupa de Governanta"] = {
227505,
},
["Essência Dizimadora"] = {
227507,
},
["Contrição em Massa"] = {
227508,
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
269787,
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
227524,
227528,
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
["Muco Ígneo"] = {
227539,
228758,
232777,
357619,
357634,
357640,
},
["Bônus de Cobertura H"] = {
227540,
},
["Seta Soturna"] = {
227543,
364240,
},
["Escudo Ablativo"] = {
227548,
},
["Foice Vil"] = {
227550,
227551,
227554,
227557,
227571,
227574,
228163,
243518,
243521,
},
["Anteparo Arruinamago"] = {
227553,
},
["Fúria da Vileza"] = {
227556,
},
["Tomo da Mente Limpa"] = {
227561,
227563,
},
["Códice da Mente Limpa"] = {
227562,
227564,
227565,
227569,
},
["Cuspe Salgado"] = {
227566,
228768,
232798,
357620,
357636,
357644,
},
["Rasteira Flamejante"] = {
227568,
390169,
},
["Descarga Negra"] = {
227570,
228769,
232800,
357626,
357635,
357643,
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
357628,
357630,
358834,
358835,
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
["Braços Potencializados"] = {
227616,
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
["Odyn's Test"] = {
227626,
},
["Projéteis Perfurantes"] = {
227628,
227641,
227644,
},
["Impacto Infalível"] = {
227629,
229644,
230989,
230990,
231277,
231278,
303878,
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
227640,
},
["Vinculado à Luz"] = {
227656,
227822,
227829,
228900,
},
["_JKL - SQL Helper"] = {
227668,
},
["Quebra-vontade"] = {
227670,
227672,
},
["Voo Arcano"] = {
227671,
},
["Alma de Illidan"] = {
227674,
227677,
231213,
231226,
231256,
231262,
231263,
231264,
},
["Jarod Dummy [DNT]"] = {
227708,
},
["Broxigar Dummy [DNT]"] = {
227710,
},
["Elementos Misturados"] = {
227720,
227721,
227735,
},
["Evocar Runa de Armadilha"] = {
227722,
229048,
},
["Pedra Divinatória de Mana"] = {
227723,
},
["Drusa de Mana Ancestral Cintilante"] = {
227729,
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
["Ritual do Trovão"] = {
227777,
227780,
230222,
230224,
230228,
},
["Inverno Incessante"] = {
227779,
227806,
228222,
228232,
228588,
},
["Solo sagrado"] = {
227789,
227793,
227848,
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
227807,
227808,
227959,
232250,
238021,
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
["Baluarte Sagrado"] = {
227817,
253072,
432459,
432496,
432607,
432800,
},
["Ping Bruxa Má"] = {
227819,
},
["Cavalgar Vassoura"] = {
227821,
},
["Guardar Casaco"] = {
227832,
227844,
227845,
227846,
227851,
},
["Already Has Artifact"] = {
227842,
227849,
},
["Conhecimento do Artefato"] = {
227850,
238562,
},
["Vulnerabilidade das Épocas"] = {
227856,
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
["Leque de Seis Penas"] = {
227868,
227869,
},
["Seta Eólica"] = {
227870,
410760,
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
["Vínculo Estático"] = {
227919,
227928,
227932,
227935,
},
["Cortina Final"] = {
227925,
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
["Berrante de Gjallar"] = {
227953,
228136,
},
["Tartaruga de Guerra Arcadiana"] = {
227956,
},
["Flamígneo"] = {
227964,
},
["Carimbar Ingresso"] = {
227965,
},
["Sopro de Aquabílis"] = {
227967,
228851,
230216,
230229,
},
["Desaparecimento de Energia Volátil"] = {
227968,
},
["Summon Khadgar's Upgraded Servant 1"] = {
227969,
},
["Lodo Aquabílis"] = {
227970,
227972,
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
["Ferrugem de Aquabílis"] = {
227982,
},
["Fã Raivoso"] = {
227983,
},
["Dragão da Tempestade do Gladiador Víndice"] = {
227986,
},
["Sineta da Janta!"] = {
227987,
},
["Dragão da Tempestade do Gladiador Destemido"] = {
227988,
},
["Dragão da Tempestade do Gladiador Execrável"] = {
227989,
},
["Liquefação de Aquabílis"] = {
227990,
227992,
227993,
228984,
},
["Dragão da Tempestade do Gladiador Feroz"] = {
227991,
},
["Dragão da Tempestade do Gladiador Bravio"] = {
227994,
},
["Dragão da Tempestade do Gladiador Dominador"] = {
227995,
},
["Tremer Câmera Terremoto 10s"] = {
227997,
},
["Aquabílis Corrosiva"] = {
227998,
},
["Moedas do Céu"] = {
227999,
228000,
228001,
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
["Borrifo de Sopa"] = {
228011,
},
["Falido"] = {
228014,
},
["Sobras"] = {
228015,
228019,
244819,
244820,
254895,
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
228627,
228854,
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
["Guardião da Rainha dos Esquecidos"] = {
228048,
228049,
},
["Explosão Maculada"] = {
228053,
},
["Orbe da Corrosão"] = {
228056,
228057,
228058,
228059,
228060,
228061,
228062,
228063,
230267,
232496,
235206,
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
228127,
230195,
230898,
245098,
254383,
375942,
378060,
383173,
383358,
455398,
458233,
458264,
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
228139,
},
["Observando o Cosmos"] = {
228140,
},
["Incensário Gigante de Marfisi"] = {
228141,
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
["Tabuleta Arcana de Falanaar"] = {
228211,
241228,
},
["Marcador de Área do Início da Arena"] = {
228212,
},
["Espanação Extrema"] = {
228213,
228215,
228221,
232165,
},
["Solucionando um Quebra-cabeça"] = {
228214,
},
["Energia Protegida"] = {
228217,
},
["Bloqueador de Feitiços"] = {
228219,
},
["Luz Preservante"] = {
228223,
},
["Calor Sensual"] = {
228225,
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
["Lamento Aterrorizante"] = {
228239,
},
["Toque Amaldiçoado"] = {
228241,
},
["Runic Brand - Clean Up"] = {
228242,
},
["Lambida de Gelo"] = {
228246,
228247,
228248,
},
["Lambida de Sombra"] = {
228250,
228251,
228253,
},
["Cosmetic - Alpha State 0%"] = {
228258,
272648,
305449,
},
["Rehgar Intro [DNT]"] = {
228263,
},
["Expulsão Anímica"] = {
228267,
},
["Mae Stance Cosmetic"] = {
228268,
},
["Coletando Amostra"] = {
228271,
401397,
},
["Grilhões da Servidão"] = {
228277,
},
["Ovo Pessoal"] = {
228290,
},
["Cutilada Etérea"] = {
228293,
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
1287396,
},
["Caos Purificador"] = {
228299,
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
228315,
253069,
253074,
272755,
272757,
308838,
310784,
},
["Seta Etérea"] = {
228316,
},
["Braseiro Próximo"] = {
228317,
},
["Investida Volátil"] = {
228320,
228328,
228331,
228333,
},
["Escudo de Krota"] = {
228323,
},
["Imagem do Guardião"] = {
228334,
228338,
228339,
},
["Descarregar Essência"] = {
228337,
230239,
},
["Agarrar Fogo"] = {
228341,
228359,
},
["Dissolução Arcana de Entrada"] = {
228343,
1278930,
},
["Calafrio do Inverno"] = {
228358,
361156,
371776,
385305,
},
["Coração da Luz"] = {
228367,
231242,
231243,
231244,
231245,
},
["Sopro de Pavor"] = {
228368,
228370,
228371,
},
["Brumas de Helheim"] = {
228372,
},
["Terror do Afogado"] = {
228374,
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
446202,
446207,
446210,
},
["Glifo de Pouso Trovejante"] = {
228378,
228381,
},
["Pouso Trovejante"] = {
228379,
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
228402,
228403,
228404,
},
["Marca da Sacerdotisa Ancestral"] = {
228400,
228401,
228408,
228409,
228410,
},
["Marca do Soldado Treinado"] = {
228405,
228406,
228407,
},
["Acesso às Ruínas de Falanaar"] = {
228411,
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
["Jornada pelo Tempo"] = {
228447,
},
["Fortitude dos Filhos da Noite"] = {
228448,
228449,
},
["Energia Estabilizada"] = {
228450,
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
["Gosto de Mana"] = {
228461,
},
["Sinete de Melandrus"] = {
228462,
233001,
233005,
},
["Brysngamen, Torque de Helheim"] = {
228463,
228464,
},
["Instintos de Bjorn"] = {
228465,
},
["Fragmento de Poder"] = {
228467,
228468,
},
["Good Tile Passed (DNT)"] = {
228480,
},
["Log Visual"] = {
228482,
},
["Coração Demoníaco Flamejante"] = {
228483,
228489,
},
["Coração Demoníaco Sombrio"] = {
228484,
228490,
},
["Coração Demoníaco Coercivo"] = {
228485,
228491,
},
["Coração Demoníaco Sussurrante"] = {
228486,
228492,
},
["Coração Demoníaco Imenso"] = {
228487,
228493,
},
["Ira dos Filhos da Noite"] = {
228495,
},
["7.0 - Class Hall - Mage - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228500,
},
["7.0 - Class Hall - Death Knight - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228501,
},
["7.0 - Class Hall - Demon Hunter - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228502,
},
["7.0 - Class Hall - Paladin - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228503,
},
["7.0 - Class Hall - Warlock - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228504,
},
["7.0 - Class Hall - Warrior - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228505,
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
["Parte-corações"] = {
228528,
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
["Perfume Encantador"] = {
228559,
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
["Urna Assombrada"] = {
228626,
348723,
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
228684,
228809,
228817,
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
["Canalizar Inseto"] = {
228711,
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
228730,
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
["Espuma Volátil Flamejante"] = {
228744,
228794,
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
270641,
400835,
400836,
},
["Pavio"] = {
228795,
228820,
228821,
389878,
449264,
1264332,
1264335,
},
["Incendiar Alma"] = {
228796,
228800,
237188,
237189,
403403,
404385,
},
["Tentáculo Apresador"] = {
228797,
228828,
229334,
},
["Distorção em FX"] = {
228802,
},
["Tempestade em Formação"] = {
228803,
},
["Espuma Volátil Salgada"] = {
228810,
228811,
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
["Espuma Volátil Sombria"] = {
228818,
228819,
},
["Vontade do Rei da Montanha"] = {
228825,
},
["Ossos Ardentes"] = {
228829,
228830,
228844,
},
["Mod Scale Increase"] = {
228831,
228832,
},
["Fragmentos Serrilhados"] = {
228834,
},
["Cosmetic Mana Drain"] = {
228840,
},
["Descendo de Rapel"] = {
228841,
263705,
},
["Escudo Estilhaça-ossos"] = {
228845,
},
["Detonação do Escudo Estilhaça-ossos"] = {
228848,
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
["Está Aceso"] = {
228867,
},
["Nova Corrosiva"] = {
228872,
},
["Golpe Desconsagrado"] = {
228875,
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
228883,
228884,
},
["Exibir Símbolo"] = {
228886,
},
["_JKL - DEBUG - Print Success"] = {
228888,
},
["Correnteza Sombria"] = {
228889,
},
["Borrifada Frígida"] = {
228891,
},
["Jogador Ouvindo os Líderes"] = {
228893,
},
["_JKL - History Test"] = {
228901,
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
["Prova de Odyn"] = {
228911,
},
["Lança Forjada em Tempestade"] = {
228914,
228915,
228918,
228932,
239142,
},
["Arraia Aguanegra"] = {
228919,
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
["Profanação de Cadáver"] = {
228941,
},
["Disponível"] = {
228943,
1247553,
},
["Test Periodic Proc Visual"] = {
228945,
228946,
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
["Arremessar Orbe Aquático"] = {
228982,
},
["Poça Cáustica"] = {
228993,
228994,
},
["Veneno Cáustico"] = {
228995,
297538,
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
["Coletar Essência de Alma"] = {
229007,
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
["Cabeça Falante de Aargoss"] = {
229016,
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
229041,
229043,
229045,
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
229061,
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
["Deimogorja"] = {
229090,
},
["Nevold Nanico"] = {
229091,
},
["Enxameador Nerubiano"] = {
229092,
},
["Raivíneo de Magma"] = {
229093,
},
["Protodragonete Férreo"] = {
229094,
},
["Servidor Forjado em Runas"] = {
229095,
},
["Filhote do Sacrário"] = {
229096,
},
["Raivíneo do Inverno"] = {
229097,
},
["Flagestalo"] = {
229098,
},
["Ultratonk G0-R41-0N"] = {
229099,
},
["Tentáculo Rastejante"] = {
229100,
},
["Fragmósseo"] = {
229101,
},
["Putribafo"] = {
229103,
},
["Dragonetinho Alma Partida"] = {
229104,
},
["Carnisservo"] = {
229105,
},
["Alma Perversa"] = {
229106,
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
["Reversão Arcana"] = {
229145,
},
["Desintegrar"] = {
229151,
229153,
229933,
250443,
356995,
362355,
362357,
366738,
366739,
369093,
369503,
369694,
369787,
369819,
369841,
369842,
377214,
387189,
405391,
405392,
405413,
405423,
405457,
424128,
430825,
1236949,
1239288,
1264151,
1264159,
1264196,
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
["Campo de Barreira"] = {
229156,
229893,
},
["Evocar Fenecido Furioso"] = {
229158,
229203,
},
["Sombras Caóticas"] = {
229159,
},
["Transformar: Sanguinávido"] = {
229167,
},
["Test for Players"] = {
229168,
229169,
},
["Plantando uma Proteção"] = {
229170,
},
["Transformar: Lorde Vil Zakuun"] = {
229172,
},
["Limpeza de Salva"] = {
229173,
},
["Runa Vantus: Odyn"] = {
229174,
229177,
229180,
229183,
229186,
},
["Runa Vantus: Guarm"] = {
229175,
229178,
229181,
229184,
229187,
},
["Runa Vantus: Helya"] = {
229176,
229179,
229182,
229185,
229188,
},
["Arcânimo Invertido"] = {
229190,
},
["Legion Portal Credit"] = {
229191,
},
["Surto Gravitacional"] = {
229192,
},
["Nagrand Crowd Reaction Trigger"] = {
229193,
229194,
},
["Teleporte de Masmorra PrG: Olho da Eternidade"] = {
229196,
},
["Iluminar Casa"] = {
229202,
229289,
229295,
229296,
229297,
},
["Iluminar Casas Pretas"] = {
229204,
},
["Nagrand Low Health Cooldown Aura"] = {
229205,
},
["Poção do Poder Prolongado"] = {
229206,
229217,
229218,
229220,
},
["Fenecidos Dissolvem Em"] = {
229208,
},
["Iluminar Casas Brancas"] = {
229210,
},
["Arena de Nagrand - Equipe Brado Guerreiro"] = {
229211,
},
["Arena de Nagrand - Equipe Lobo do Gelo"] = {
229212,
},
["Arremessar Orbe de Telemancia"] = {
229213,
230839,
231094,
},
["Inicializar Peças"] = {
229214,
},
["Pista de Dança Eletrizante"] = {
229215,
229223,
229227,
229232,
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
["Conceder Recursos da Ordem (200)"] = {
229238,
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
["Tempestade Rimbombante"] = {
229254,
229255,
229256,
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
229292,
229298,
229562,
229563,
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
["Sombras Reverberantes"] = {
229307,
},
["Escondendo-se"] = {
229308,
381959,
442431,
453858,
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
229329,
229331,
229335,
229567,
229568,
229569,
229570,
},
["Disfarce de Língua de Serpe"] = {
229332,
231046,
},
["7.1 - Class Hall - Build Troop - Moroes - Random Dinner Guest"] = {
229338,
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
229371,
229372,
229544,
229545,
229546,
229557,
229558,
229559,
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
["Movimento da Rainha"] = {
229380,
229382,
229384,
229392,
229411,
},
["Ban-Lu, Mascote do Grão-mestre"] = {
229385,
240963,
},
["Falcolobo Leal do Mestre da Caça"] = {
229386,
239829,
},
["Subjugador Prolevil do Senhor da Morte"] = {
229387,
241411,
},
["Serpe de Guerra Sedenta de Sangue do Senhor da Batalha"] = {
229388,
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
["[DNT] Fenecidos drenam Andaris"] = {
229409,
},
["Estouro da Tempestade"] = {
229413,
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
["Rei Move-se"] = {
229423,
},
["Movimento do Rei"] = {
229424,
},
["Talho Real"] = {
229425,
229426,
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
233234,
},
["Guiar veículo"] = {
229435,
232721,
234082,
},
["Kill Credit - Spoke with Valtrois"] = {
229437,
},
["Falcolobo Tenaz do Mestre da Caça"] = {
229438,
},
["Falcolobo Hediondo do Mestre da Caça"] = {
229439,
},
["Peça de Xadrez"] = {
229442,
229467,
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
["Teleporte: Enigma da Nuvem"] = {
229462,
},
["Concurso de Dança"] = {
229465,
},
["Mover Peça"] = {
229468,
},
["Andaris teleporta-se v2"] = {
229473,
},
["Bloquear Riquixá de Cerveja Gelada"] = {
229475,
229476,
},
["Mítico - Chamar Lacaio"] = {
229478,
},
["Urso de Guerra Cruel"] = {
229486,
229487,
},
["Armamento dos Filhos da Noite – Cajado"] = {
229488,
},
["Realeza"] = {
229489,
303348,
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
229499,
248959,
259350,
361175,
1242486,
1250088,
1250094,
1263514,
1266382,
1266622,
1266623,
},
["Teleporte: Salão Púrpura"] = {
229500,
},
["Leão de Guerra Cruel"] = {
229512,
},
["[DNT] Shield Link"] = {
229514,
},
["Tocar Sino"] = {
229516,
335055,
335200,
346845,
346874,
346883,
346884,
346885,
346886,
346887,
346888,
346889,
346890,
},
["Lança da Montanha Ascendente"] = {
229517,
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
["Omogron"] = {
229587,
},
["Explosão Acionada"] = {
229588,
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
229682,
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
["Presa de Veneno"] = {
229693,
265722,
389515,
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
229701,
258864,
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
["Extend Hatchling Duration"] = {
229709,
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
["Cascata Estelar"] = {
229738,
229739,
229740,
229741,
423617,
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
["Anulação Arcana"] = {
229751,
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
["Lodo de Labutador"] = {
229797,
},
["Explosão de Labutador"] = {
229802,
229816,
},
["Pular do Alto até Helheim"] = {
229808,
236618,
},
["Seta de Labutador"] = {
229809,
271143,
},
["Aura: 7.2 Helheim"] = {
229810,
},
["Salva de Setas de Labutador"] = {
229812,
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
229879,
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
["Ativar Aracnodrone"] = {
229833,
},
["Manchado de Óleo"] = {
229835,
229867,
229868,
},
["Fluido de Labutador"] = {
229836,
229869,
229870,
},
["Grandes Raios Vermelhos"] = {
229837,
229871,
229872,
},
["Raio da Morte Arcano"] = {
229838,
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
["Indumentária: Armadura Enegrecida dos Défias"] = {
229863,
},
["Momento de Zen"] = {
229865,
229866,
},
["Camera Shake Test"] = {
229873,
},
["Teste de Tremer Câmera"] = {
229874,
},
["Orbe Zen"] = {
229878,
229884,
},
["Vai, Vai, Vai"] = {
229882,
},
["Terminar"] = {
229886,
229887,
229889,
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
["Barreira de Demônio"] = {
229900,
235139,
},
["Evocar Arma"] = {
229903,
},
["Briga: Misturada do Brado Guerreiro"] = {
229908,
},
["Soul Harvest Visual"] = {
229911,
},
["Hadggar está aqui!"] = {
229913,
229914,
},
["Tormento Infernal"] = {
229917,
},
["Caminho do Desespero"] = {
229918,
229926,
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
["Funil de Energia"] = {
229928,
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
["Cartão de Briga: Guardião do Pesar"] = {
229936,
},
["Colocar Signo"] = {
229941,
},
["Especialidade de Oculeth"] = {
229942,
},
["Cartão de Briga: Manada de Pinguins"] = {
229955,
},
["Cartão de Briga: Batalha Fermentada"] = {
229956,
},
["Cartão de Briga: Sênia"] = {
229957,
},
["Entre Tempos"] = {
229958,
},
["Cartão de Briga: Briga 05"] = {
229959,
},
["Cartão de Briga: Briga 06"] = {
229960,
},
["Mente Desinquieta"] = {
229961,
},
["Cartão de Briga: Briga 07"] = {
229962,
},
["Cartão de Briga: Briga 08"] = {
229963,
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
["Casa Ardente"] = {
229988,
229989,
},
["Berrante de Helya"] = {
229991,
233883,
233975,
233980,
233984,
240186,
},
["Lançador de Fragmentos"] = {
229993,
229994,
234683,
},
["Controlar Morteiro Vil"] = {
229995,
},
["Risada Maníaca"] = {
229998,
302181,
},
["Evocando Brumas"] = {
229999,
279731,
},
["Chamar Aprisionados"] = {
230000,
230106,
},
["Corte Fulgurante de Tendão"] = {
230002,
},
["Verificar se Escudo está Ativo"] = {
230004,
230006,
230053,
},
["Devorar Vileza"] = {
230008,
230009,
230845,
230848,
230971,
230973,
},
["Conferir Tempo"] = {
230010,
230049,
},
["Garrote Cruel"] = {
230011,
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
["Imp Mother Spawn Spell"] = {
230021,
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
["Peste Volátil"] = {
230034,
230096,
230097,
},
["Sombra Volátil"] = {
230035,
},
["Conversa de Chegada"] = {
230037,
},
["Poção do Poder Prolongado do Brigão"] = {
230039,
},
["Atropelo Corpo a Corpo"] = {
230045,
296344,
301621,
},
["Omelete de Falcossauro Condimentada"] = {
230046,
},
["Bucha Emplumada"] = {
230047,
},
["Esfregar Bucha"] = {
230048,
},
["Lâmina de Força"] = {
230050,
},
["Ping Simulado Silgryn e Kal"] = {
230051,
},
["Lança de Energia"] = {
230057,
},
["Frenesi de Falcossauro"] = {
230059,
230400,
},
["Remo de Barco"] = {
230062,
},
["Muco Sombrio"] = {
230066,
230067,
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
313460,
1279657,
},
["Estabilizar Fissura"] = {
230084,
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
230101,
239990,
265407,
345553,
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
230121,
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
["Imp Mother Trigger"] = {
230158,
},
["Estocada de Poder"] = {
230160,
},
["Evocar Diabrete da Horda"] = {
230163,
230164,
230165,
230359,
236681,
242995,
242998,
242999,
243000,
243001,
},
["Aura de Item"] = {
230167,
230207,
230211,
},
["Teste de Iniciação"] = {
230193,
230492,
},
["Águas Negras"] = {
230197,
1240091,
},
["Casa limpa"] = {
230199,
},
["Sono de Falcossauro"] = {
230200,
},
["Fardo da Dor"] = {
230201,
230214,
234747,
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
["Mana Absorvido"] = {
230221,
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
["Ferrão Negro"] = {
230237,
230238,
},
["Kill Credit: Nightborne Prisoner"] = {
230243,
},
["Retalhador Arcano"] = {
230244,
232665,
232667,
},
["Coalescer Almas"] = {
230247,
},
["Corrupção das Sombras"] = {
230248,
456718,
},
["Bolsa do Desafiante"] = {
230250,
},
["Almas Coalescidas"] = {
230251,
230254,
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
["Criar Rubi da Rocha Negra"] = {
230264,
},
["Imbuído em Energia Vil"] = {
230269,
},
["Peladão da Selva do Espinhaço"] = {
230272,
},
["Profundezas Sombrias"] = {
230273,
230274,
240273,
240274,
292127,
},
["Manipulação Meridional"] = {
230275,
},
["Mandíbulas das Profundezas"] = {
230276,
240275,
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
["Pele de Lava"] = {
230286,
},
["Tanque"] = {
230287,
},
["Blindagem Vil"] = {
230289,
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
["Balangandã da Brasa Incandescente"] = {
230295,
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
["Fidalgo"] = {
230332,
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
230345,
232249,
232254,
233024,
244548,
244580,
244581,
244582,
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
["Fúria de Ágata"] = {
230350,
242878,
242879,
242880,
242885,
},
["Evocar Horda de Diabretes"] = {
230351,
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
["Garra de Marfim"] = {
230357,
},
["Cosmético de Assento de Veículo"] = {
230361,
},
["Projetor de Barreira"] = {
230366,
230369,
},
["Defesarco"] = {
230371,
231948,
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
230381,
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
1235030,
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
467237,
467239,
},
["Pisou numa Mina"] = {
230386,
},
["Construir Ninho"] = {
230387,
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
["Folha Regurgitada"] = {
230396,
},
["Pena de Marfim"] = {
230398,
},
["Falcostruz de Marfim"] = {
230401,
},
["GGWP"] = {
230406,
230448,
230449,
230450,
230451,
320672,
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
["Emanar Poder Vil"] = {
230431,
},
["Amante Ciumenta"] = {
230436,
},
["Espeto Infernal"] = {
230439,
233019,
233021,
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
237599,
},
["Escudeiro Obediente"] = {
230443,
},
["Brutinho Obediente"] = {
230444,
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
230459,
230460,
230461,
230462,
230463,
293516,
},
["Desmontar Lançanegra"] = {
230467,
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
317808,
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
["Gorgrond - Maddening Whorl Visual - PRK"] = {
230677,
},
["Shadowmoon Dungeon - Ner'zhul - Ritual of Bones Area Trigger - CRT"] = {
230678,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 4 - CRT"] = {
230679,
},
["Demon Vanguard - Boss - Malevolent Crash 2. Create Fel Pool"] = {
230680,
},
["Mage - Arcane Orb"] = {
230681,
},
["Foundry Raid - Beastmaster - Flame Infusion - KLH"] = {
230682,
},
["Foundry Raid - Beastmaster - Superheated Shrapnel - KLH"] = {
230683,
},
["Foundry Raid - Beastmaster - Inferno Breath - KLH"] = {
230684,
},
["Foundry Raid - Iron Maidens - Rogue - Withering Shadows 3. Area Trigger"] = {
230685,
},
["Gorgrond 6.0: zto - Goren Acid Pool"] = {
230686,
},
["Talador - Zorkra's Fall - Shadow Rift"] = {
230687,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 1 (Cosmetic) - CRT"] = {
230688,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 2 (Cosmetic) - CRT"] = {
230689,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 3 (cosmetic) - CRT"] = {
230690,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 3 (cosmetic SIDEWAYS) - CRT"] = {
230691,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 1 (Cosmetic SIDEWAYS) - CRT"] = {
230692,
},
["Talador 6.0 - Mage Tower - Nature Resist Mushroom - GJC"] = {
230693,
},
["Talador 6.0 - Mage Tower - Launch Up Mushroom - GJC"] = {
230694,
},
["Frostfire Ridge - Gronn Grotto - Slowfall - KLH"] = {
230695,
},
["Talador 6.x - Hami - Dash - 03 Area Trigger - Left - MRN"] = {
230696,
},
["TEST GJC"] = {
230697,
},
["Shadowmoon Valley 6.x:LWB - The Shimmering Mor - Vignette - The Crystal Blade of Torvath - Area Tri"] = {
230698,
},
["Foundry Raid - Shaman - Zerk - Cosmetic Fire Wave Right - MRN"] = {
230699,
},
["Foundry Raid - Shaman - Zerk - Cosmetic Fire Wave Left - MRN"] = {
230700,
},
["Talador 6.x - Hami - Dash - 03 Area Trigger - Right - MRN"] = {
230701,
},
["Ostrich - Tier 3 - Flap - 01 Area Trigger - MRN"] = {
230702,
},
["Highmaul Raid - DEBUG - Arena Teleport"] = {
230703,
},
["Auchindoun 6.0 - Azzakel - Demon Pool"] = {
230704,
},
["Blackrock Train Depot - Environment - Teleport To Train Trigger - KJD"] = {
230705,
},
["Spires of Arak:(LWB) - Vignette - The Egg of Varasha - Active VFX"] = {
230706,
},
["Shadowmoon Rune Trap - MRN"] = {
230707,
},
["Spires of Arak:(LWB) - Incense VFX"] = {
230708,
},
["6.0 Ashran - Toy - Proxy Bot"] = {
230709,
},
["Overgrown Outpost - Boss 1 - Trash Cosmetics - 0Xb Area Trigger - MRN"] = {
230710,
},
["Highmaul Raid - House Fire"] = {
230711,
},
["Shadowmoon POI - Safe Area - 5-man Zone - MRN"] = {
230712,
},
["Shadowmoon POI - Safe Area - Entry Point - MRN"] = {
230713,
},
["Shadowmoon POI - Safe Area - 3-man Area - MRN"] = {
230714,
},
["Ashran - Graveyard Immunity - Hallowed Ground (Alliance)"] = {
230715,
},
["Legendary 6.0 - Trail of Garona"] = {
230716,
},
["Sparring Arena - Thundering Heartbeats"] = {
230717,
},
["Ashran - Graveyard Immunity - Hallowed Ground (Horde)"] = {
230718,
},
["Everbloom - Big Fire"] = {
230719,
},
["Everbloom - Small Fire"] = {
230720,
},
["The Coliseum - Teleport to Coliseum Floor Battle Not Started"] = {
230721,
},
["Stormheim: (DLA) - Intro - Static Field Trap"] = {
230722,
},
["Isle of Conquest- Graveyard Immunity - Hallowed Ground (Horde)"] = {
230723,
},
["Isle of Conquest - Graveyard Immunity - Hallowed Ground (Alliance)"] = {
230724,
},
["6.2 Hellfire Raid - Gorefiend - Stomach Exit Trigger - MRN"] = {
230725,
},
["Spires of Arak - Lost Veil Anzu - Entrance Area Trigger"] = {
230726,
},
["6.2 Tanaan - Treasure 000 - Shadow Effect - LWB"] = {
230727,
},
["Broken Shore 7.0 - Ashbringer - Dest Avoidance - Fel Fire Area Trigger - GJC"] = {
230728,
},
["Legion Dungeon - Fel Stream Visual"] = {
230729,
},
["Legion Dungeon - Fel Stream Visual 2"] = {
230730,
},
["Legion Dungeon - Portal Visual"] = {
230731,
},
["6.2 Hellfire Raid - Kilrogg Deadeye - Fel Pool"] = {
230732,
},
["7.0 Legion - Fel - Fel Slagblast"] = {
230733,
},
["Foundry Raid - Hanz & Franz - Smoke Visual"] = {
230734,
},
["7.0 Kirin Tor Shore - Protective Dome - CRT"] = {
230735,
},
["Legion Dungeon - Fel Fire Visual"] = {
230736,
},
["7.0 Azsuna - Rift 01 - East Chasm -> West Chasm"] = {
230737,
},
["7.0 Azsuna - Rift 01 - West Chasm -> East Chasm"] = {
230738,
},
["7.0 Legion Invasion - Impassible Shield"] = {
230739,
},
["7.0 Highmountain - Thunder Totem - Teleport top to base"] = {
230740,
},
["7.0 Artifacts - DH - Havoc - Acquisition - Interrogation - Violet Hold Entrance - GJC"] = {
230741,
},
["7.0 Artifacts - DH - Havoc - Acquisition - Interrogation - Violet Hold Exit - GJC"] = {
230742,
},
["Fel Fire Area Trigger"] = {
230743,
},
["7.0 - Azsuna - Demon Invasion - Fel Beam - CRT"] = {
230744,
},
["7.0 Artifacts - Icecrown - Mal'Ganis Movement Aura - LWB"] = {
230745,
},
["7.0 Naga Dungeon - Wrath of Azshara - Tidal Wave - KLH"] = {
230746,
},
["Warden Dungeon - Trash - Boss 4 - Elune's Light - Ambient"] = {
230748,
},
["7.0 Artifacts - Monk - Start Order Formation - Dust Fall VFX"] = {
230749,
},
["7.0 Artifact - Demon Hunter - Varedis - Throw Glaive (2) Area Trigger 2 - CRT"] = {
230750,
},
["7.0 Artifacts - Druid Shrine - Toy - Aviana's Feather - GJC"] = {
230751,
},
["7.0 Artifacts - Hunter - Surv - Mist Damage - JMC"] = {
230752,
},
["Item - Stormheim - Static Field Trap"] = {
230753,
},
["7.0 Professions - Herbalism - Foxflower Scraps"] = {
230754,
},
["7.0 Artifacts - Frost Mage - Ebonchill Power - Frozen Orb Area Trigger"] = {
230755,
},
["Warden Dungeon - Trash - Spiderling - Barbed Web"] = {
230756,
},
["Creature - Holy Word: Sanctuary"] = {
230757,
},
["Legion Invasion - Legion Creep Test"] = {
230758,
},
["7.0 Artifact - Fury Warr - Thick Fog Area Trigger - CRT"] = {
230759,
},
["Valhallas - Teleporter - From Hunting Grounds - MRN"] = {
230760,
},
["Avenger's Shield (Creature, Scalable, Area Trigger Out and Return)"] = {
230761,
},
["7.0 Helheim Dungeon - Cosmetic - Soul Cage Visuals A - KJD"] = {
230762,
},
["7.0 Helheim Dungeon - Cosmetic - Soul Cage Visuals B - KJD"] = {
230763,
},
["Broken Shore Scenario 7.0 - Area Effects X"] = {
230764,
},
["Warden Dungeon - Boss 4 - Walkway"] = {
230765,
},
["Warden Dungeon - Boss 4 - Door Balcony"] = {
230766,
},
["7.0 Artifacts - Hunter - Surv - Boss Damage Mists - JMC"] = {
230767,
},
["7.0 Suramar: (DLA) - Teleporter Puzzle - Drift Charge"] = {
230768,
},
["7.0 Artifacts - Deadwind Harvester (Warlock) - Ariden Knockback Trigger - TSH"] = {
230769,
},
["PvP Talent - Monk - Ride the Wind"] = {
230772,
},
["7.0 Professions - Fishing - Drop Fish"] = {
230773,
},
["Darkbrul Arena - Deep Shadows"] = {
230774,
},
["7.0 Adventure - PvP Towers - Arcane Orb - DWAB"] = {
230775,
},
["Darkbrul Arena Exit"] = {
230776,
},
["Darkbrul Arena Exit (Visual Only)"] = {
230777,
},
["7.0 Highmountain - Adventure (\"Mists Take You\", Mistladen Windfury 00, Area Trigger ) - ZtO"] = {
230778,
},
["Azsuna Finale - Khadgar's Shield - PRK"] = {
230779,
},
["7.0 Artifact - Druid - Rest - Acquisition - Emerald Dream - Choking Fog Area Trigger - GJC"] = {
230780,
},
["7.0 Artifacts - Nexus Vault - Heated Ground Trigger - TSH"] = {
230781,
},
["Suramar Raid - Dooomlord - Treasure Trest Visuals - MRN"] = {
230782,
},
["7.0 Artifacts - Druid - Guardian - Claws of Ursoc Barrier - Active VFX - LWB"] = {
230783,
},
["7.0 Artifacts - Nexus Vault - Arcane Ground Trigger (Narrow) (CSA)"] = {
230784,
},
["7.0 Artifacts - Nexus Vault - Unstable Ground Trigger (CSA)"] = {
230785,
},
["7.0 Artifacts - Rogue - Subtlety - Stage 1 - Center Damage Trigger - GJC"] = {
230786,
},
["7.0 Artifacts - Rogue - Subtlety - Stage 4 - Center Damage Trigger - GJC"] = {
230787,
},
["7.0 Val'Sharah - Temple of Elune - Moonbeam Visual (JAK)"] = {
230788,
},
["7.0 Order Hall - Mage - Ch 3 - Nightborn Vault - Arcane Gate Trap Large - SBV"] = {
230789,
},
["7.0 Artifacts - Monk - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230790,
},
["7.0 Artifact - Holy Paladin - Light Sphere - CRT"] = {
230791,
},
["7.0 - Destiny Unfulfilled - Raid Marker Red  - CRT"] = {
230792,
},
["7.0 - Destiny Unfulfilled - Raid Marker Blue  - CRT"] = {
230793,
},
["7.0 - Destiny Unfulfilled - Raid Marker Purple - CRT"] = {
230794,
},
["Stormheim - Southern Coast - Drake Food - RZN"] = {
230795,
},
["7.0 Highmountain: zto - Skyhorn Strafing Run"] = {
230796,
},
["7.0 Artifacts - Rogue - Assass - Acquisition - Stage All - Crowd Concealment - GJC"] = {
230797,
},
["Stormheim - Gates of Valhallas - Holy Fog (Small)"] = {
230798,
},
["Stormheim - Gates of Valhallas - Holy Fog (Large)"] = {
230799,
},
["7.0 - Destiny Unfulfilled - Raid Marker Orange - CRT"] = {
230800,
},
["7.0 Suramar - Moon Guard - Bubble Visual (JAK)"] = {
230801,
},
["7.0 Azsuna Adventure - Rare Elite Forever Rise - Hippogryph - 03 Area Trigger - Right - KLH"] = {
230802,
},
["7.0 Azsuna Adventure - Rare Elite Forever Rise - Hippogryph - Left - KLH"] = {
230803,
},
["Mage - Frozen Orb <PvP Talent Version>"] = {
230804,
},
["7.0 Artifacts - Priest - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230805,
},
["7.0 Val'sharah: zto - \"Lost Wisp\" - Grouper Trigger"] = {
230806,
},
["7.0 Artifacts - Warrior - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230807,
},
["7.0 Artifacts - Shaman - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230808,
},
["7.0 Artifacts - Warlock - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230809,
},
["7.0 Val'sharah - Fog Beast Spawn Area Trigger (RKS)"] = {
230810,
},
["Mage - Frozen Orb"] = {
230811,
},
["7.0 Artifacts - Deadwind Executioner - Weapon Visual - TSH"] = {
230812,
},
["7.0 Artifacts - Paladin - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230813,
},
["7.0 Artifacts - DH - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230814,
},
["7.0 Nightmare Raid - UnGoro Trash - Nightmare Pool - SAN"] = {
230815,
},
["7.0 Nightmare Raid - Trash - Tainted Bloodpetal Lasher - Spores 1. Area Trigger - SAN"] = {
230816,
},
["7.0 Artifacts - Nexus Vault - Arcane Mage - Aluneth Scroll Area 1 (CSA)"] = {
230817,
},
["7.0 Artifacts - Nexus Vault - Arcane Mage - Aluneth Scroll Area 2 (CSA)"] = {
230818,
},
["7.0 Artifacts - Nexus Vault - Arcane Mage - Aluneth Scroll Area 3 (CSA)"] = {
230819,
},
["7.0 Order Hall - Mage - Ch 3 - Nightborn Vault - Arcane Gate Trap Rune - SBV"] = {
230820,
},
["7.0 Artifacts - DK - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230821,
},
["7.0 Artifacts - Rogue - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230822,
},
["7.0 Artifacts - Mage - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230823,
},
["7.0 Professions - Fishing - Margoss' Retreat - Glow - PRK"] = {
230824,
},
["7.0 Order Hall - Warrior - Ch 3 - Ulduar - Fel Barrier - SBV"] = {
230825,
},
["7.0 Order Hall - Warrior - Ch 3 - Ulduar - Fel Barrier Large - SBV"] = {
230826,
},
["7.0 Suramar - City - Chapter Four - Lightning Cloud Spell Visual (JAK)"] = {
230827,
},
["Suramar Raid - Doomlord - Fel Goop - MRN"] = {
230828,
},
["7.0 Artifacts - Order Hall Portal - Warrior (CSA)"] = {
230829,
},
["7.0 Val'Sharah - Black Rook Rumble - Damage Powerup "] = {
230830,
},
["7.0 Val'Sharah - Black Rook Rumble - Speed Powerup "] = {
230831,
},
["7.0 Val'Sharah - Black Rook Rumble - Defense Powerup "] = {
230832,
},
["7.0 Val'Sharah - Black Rook Rumble - Healing Powerup "] = {
230833,
},
["7.0 Val'Sharah - Black Rook Rumble - Stealth Powerup "] = {
230834,
},
["7.0 Suramar: (DLA) - Arcway Scenario - Thalyssra's Barrier"] = {
230835,
},
["7.0 Artifacts - Druid - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230836,
},
["7.0 Artifacts - Hunter - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230837,
},
["7.0 Order Hall - Mage - Ch 3 - Nightborn Vault - Arcane Gate Trap - SBV"] = {
230838,
},
["Evocar Fenecido Faminto"] = {
230840,
230841,
},
["Início de Rodada"] = {
230842,
},
["Iniciar Experimento"] = {
230843,
230969,
},
["Basilisco Parrudo do Brigão"] = {
230844,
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
["Vínculos Infernais"] = {
230869,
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
["Alma Vil"] = {
230901,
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
["Evocar Lacaio Arcano"] = {
230931,
231261,
235834,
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
["Tambores da Montanha"] = {
230935,
230936,
230954,
230955,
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
["Evocar Diabrete Serviçal"] = {
230943,
230944,
},
["Chamar Serviçais"] = {
230945,
274255,
274256,
},
["Sonda de Mana"] = {
230946,
230948,
},
["Efeito de Sonda Terrestre"] = {
230949,
},
["Lodo Ocultante"] = {
230950,
230959,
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
230975,
252472,
},
["Canalização de Tauriel"] = {
230977,
},
["Evocar Portal para a Fase das Vacas"] = {
230979,
},
["Imp Dummy Aura"] = {
230983,
},
["Imp Counter"] = {
230984,
},
["Aura Simulada: NUM BARCO"] = {
230985,
},
["Entrar"] = {
230986,
1253752,
},
["Manassabre do Arcanista"] = {
230987,
},
["Escorpião de Guerra Cruel"] = {
230988,
},
["Credit - Xylem Escapes"] = {
230991,
},
["Capa de Sombra"] = {
230993,
230994,
230995,
230996,
231632,
},
["Óculos de Visão Meridiana"] = {
230998,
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
["Emanações Arcanas"] = {
231005,
},
["Enviar Ping de Evocações"] = {
231010,
},
["Treinamento de Fenecidos"] = {
231014,
},
["Saco Rasgado de Suprimentos para Ajudantes"] = {
231015,
},
["Urubu Albino"] = {
231017,
},
["Golpe Congelante"] = {
231029,
},
["Recrescimento Aprimorado"] = {
231032,
},
["Cura Duradoura"] = {
231040,
},
["Selecionador de Feitiços"] = {
231045,
},
["Fogo Solar Aprimorado"] = {
231050,
},
["Espreitar Aprimorado"] = {
231052,
405834,
},
["Analisando Energia Meridiana"] = {
231062,
},
["Garras Impiedosas"] = {
231063,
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
["Flor Roxa"] = {
231129,
},
["Bolsinha"] = {
231142,
300933,
},
["Colher Suja"] = {
231143,
},
["Dentes Falsos"] = {
231144,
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
["Langor Arcano"] = {
231174,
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
["Soul Steal Cosmetic"] = {
231206,
},
["Comandar Fenecidos"] = {
231207,
},
["Impulso Arcano"] = {
231208,
231209,
297909,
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
231240,
234437,
},
["Filhote de Dardejante do Sol"] = {
231215,
},
["Golpes em Cascata"] = {
231222,
231225,
231233,
231514,
231518,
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
["Runa Dilacerante"] = {
231251,
},
["Meteoro Arcano"] = {
231254,
231258,
231406,
231407,
231408,
},
["Tem Lacaio"] = {
231259,
},
["Leite de Cabra Quente e Azedo"] = {
231260,
},
["Nevoeiro de Guerra"] = {
231275,
239469,
284312,
286851,
301197,
},
["Area Trigger Visual - Twilight's Hammer Vertical Portal Persistent"] = {
231276,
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
231316,
},
["Compulsão Aduladora"] = {
231315,
231331,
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
["Ignimpacto Supremo"] = {
231324,
},
["Bile Cáustica"] = {
231325,
231327,
275156,
275159,
275170,
},
["Recuperar Cartão Perfurado"] = {
231326,
},
["Explosão Terminal"] = {
231330,
231332,
231528,
},
["Fortaleza Celeste"] = {
231335,
},
["Imersão Vil"] = {
231336,
},
["Montar Sabre-da-noite"] = {
231347,
},
["Punição Radiante"] = {
231350,
231355,
},
["Afluência da Nascente da Noite"] = {
231352,
231737,
231741,
231742,
233545,
},
["Eco do Resplendor"] = {
231357,
},
["Transformar Valarjar"] = {
231360,
231451,
},
["Breaking Out: Hidden Kill Credits to Player on Login Area-Assigned Aura"] = {
231371,
},
["Poder do Grão-lorde"] = {
231372,
},
["Evocar Cubo da Memória"] = {
231375,
},
["Golpe da Sentinela"] = {
231381,
273610,
278214,
278215,
424217,
424241,
},
["Rajada Dilacerante"] = {
231382,
},
["Castigo Divino"] = {
231383,
406155,
},
["Raio Divino"] = {
231385,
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
231395,
233025,
381774,
},
["Teleporte: Terraço da Lua Perene"] = {
231400,
231401,
},
["Alma Escravizada"] = {
231409,
},
["Patuá da Vida Pequeno"] = {
231415,
1239922,
1239923,
},
["Fatiador Corrosivo"] = {
231416,
231417,
231418,
231420,
},
["Patuá da Inércia Pequeno"] = {
231422,
1239917,
1239918,
},
["Patuá da Força"] = {
231423,
1239915,
1239916,
},
["Patuá da Destreza"] = {
231424,
1239913,
1239914,
},
["Larry Soul"] = {
231425,
},
["Serpe de Brasas Fumegantes"] = {
231428,
},
["Ignichoque"] = {
231431,
231441,
231446,
},
["Agouro Assassino do Umbralâmina"] = {
231434,
240982,
},
["Corcel Dourado do Grão-lorde"] = {
231435,
241853,
},
["Forma de Asaluna do Arquidruida"] = {
231437,
241857,
243612,
243616,
243619,
243719,
},
["Tormenta Furiosa do Clarividente"] = {
231442,
241852,
},
["Prévia de Armadura: Ouro"] = {
231449,
},
["Bombardeio Radiante"] = {
231452,
231455,
},
["Destruir Pináculo do Infortúnio"] = {
231457,
},
["Cutilada do Arcano"] = {
231461,
},
["Chuvarada de Granizo"] = {
231464,
231467,
231469,
231552,
},
["Teleporte de Elisande"] = {
231470,
},
["Salva de Neve"] = {
231487,
},
["Cria de Ceifador"] = {
231490,
},
["Spire of Woe - Damage Effect"] = {
231492,
231517,
},
["Class Hall - Brawlers - Fight 01 - Overmax Reward Credit"] = {
231494,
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
231502,
1239909,
1239911,
},
["Patuá Grande do Impávido"] = {
231503,
1239903,
1239905,
},
["Portal da Cidade"] = {
231504,
231505,
350944,
471236,
1277185,
},
["Posicionando Bomba"] = {
231508,
},
["Patuá da Peçonha"] = {
231510,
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
["Agouro Letal do Umbralâmina"] = {
231523,
},
["Agouro Funesto do Umbralâmina"] = {
231524,
},
["Agouro Carmesim do Umbralâmina"] = {
231525,
},
["Bola de Enterrada Roxa"] = {
231529,
},
["Runa da Tortura"] = {
231531,
},
["Raio Eletrizante"] = {
231532,
},
["Interromper Runa"] = {
231534,
},
["Golpe Castigante"] = {
231535,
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
1242834,
},
["Luz da Recomposição"] = {
231542,
},
["Exaltação Aprimorada"] = {
231546,
},
["Lâmina Sagrada"] = {
231547,
251605,
283572,
283573,
383342,
},
["Arpão Aprimorado"] = {
231550,
},
["Long Range Trigger"] = {
231557,
},
["Quebrar Concentração"] = {
231559,
231563,
231920,
243820,
243821,
243822,
},
["Helyatose"] = {
231561,
235130,
},
["Cutilada Arqueante"] = {
231564,
},
["Progress Update"] = {
231566,
},
["Kro'nak Appears"] = {
231569,
},
["Sopro do Draco"] = {
231570,
231571,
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
["Corcel Vingativo do Grão-lorde"] = {
231587,
},
["Corcel Vigilante do Grão-lorde"] = {
231588,
},
["Corcel Valoroso do Grão-lorde"] = {
231589,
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
["Vivificar Aprimorado"] = {
231602,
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
["Bônus de Armadura de Torso"] = {
231626,
},
["Chifre da Serpe Gélida"] = {
231628,
231629,
363344,
},
["Onda de Sente o Baixo!"] = {
231631,
},
["Fonte de Essência"] = {
231633,
353937,
},
["Marcou Ponto"] = {
231636,
},
["Indumentária: Vestimenta dos Mortos Escolhidos"] = {
231638,
231671,
231672,
231673,
},
["On Quest"] = {
231640,
},
["Criar Manifesto"] = {
231641,
},
["Torre do Resplendor"] = {
231642,
},
["Gatilho de Sente o Baixo!"] = {
231643,
},
["Simular Vida"] = {
231649,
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
["Ofensiva Radiante"] = {
231667,
},
["Indumentária: Induto dos Mortos Escolhidos"] = {
231674,
231675,
231676,
231677,
1218722,
1218723,
1218724,
1218725,
},
["Indumentária: Correntes dos Mortos Escolhidos"] = {
231678,
231679,
231680,
231681,
1218726,
1218727,
1218728,
1218729,
},
["Indumentária: Placa Funerária dos Mortos Escolhidos"] = {
231683,
231684,
231685,
231686,
1218730,
1218731,
1218732,
1218733,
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
["Corte Calcinante"] = {
231708,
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
231735,
240013,
240014,
240019,
304254,
334884,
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
["Portal: Costa Partida"] = {
231757,
},
["Lembrar Jogador"] = {
231758,
},
["Pronto para Costa Partida"] = {
231760,
},
["Dissipar Runas"] = {
231761,
},
["Portal: Costa Partida (Teleporte)"] = {
231762,
},
["Portal Effect: The Broken Shore"] = {
231763,
},
["Sensores de Precisão"] = {
231764,
},
["Águas Ensopantes"] = {
231768,
},
["Escudo Infernal"] = {
231769,
},
["Mordida Mordaz"] = {
231772,
231774,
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
["Tônico Kura-Tudo da Coroa S.A."] = {
231784,
},
["Enterrada"] = {
231789,
},
["Conflagrar Aprimorado"] = {
231793,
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
231832,
281178,
},
["Colocar Bomba Arcana"] = {
231839,
231840,
},
["Arte da Guerra"] = {
231843,
267344,
317912,
406064,
406086,
1299636,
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
1286946,
1301000,
1301007,
},
["Teleporte: Espiral Etérea"] = {
231857,
237663,
361504,
},
["Erupção Desolada"] = {
231862,
231863,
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
231884,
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
["Boca Seca"] = {
231901,
242395,
},
["Variações de Humor"] = {
231903,
231905,
},
["Cuidar de Ferimentos"] = {
231904,
239950,
},
["Revés do Almôndega"] = {
231908,
},
["Cancel Elements of Fire Application"] = {
231909,
},
["Choque Prismático"] = {
231914,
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
["Centelha de Mana"] = {
231939,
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
["Arc-capacitor Flutuante"] = {
231943,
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
["Torso dos Previstos"] = {
231953,
},
["Luvas dos Previstos"] = {
231954,
},
["Elmo dos Previstos"] = {
231955,
},
["Perneiras dos Previstos"] = {
231956,
},
["Omoplatas dos Previstos"] = {
231957,
},
["Manto dos Previstos"] = {
231958,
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
["Class Hall - Brawlers - Fight 02 - Overmax Reward Credit"] = {
231979,
},
["Aceleração do Tempo"] = {
231980,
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
["Class Hall - Brawlers - Fight 03 - Overmax Reward Credit"] = {
231991,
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
232275,
},
["Corcel Confiável"] = {
231997,
},
["Desgaste Serrilhado"] = {
231998,
},
["Class Hall - Brawlers - Fight 04 - Overmax Reward Credit"] = {
232002,
},
["Cancelar Projetar Vida"] = {
232005,
},
["Class Hall - Brawlers - Intro - Reward Credit"] = {
232010,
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
241048,
241062,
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
["Erupção Arcânica"] = {
232080,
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
["Dar Fruta"] = {
232112,
},
["Portal das Terras do Fogo"] = {
232115,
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
298247,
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
["Descarga Gélida"] = {
232174,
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
["Evocar Elementais Temporais Pequenos"] = {
232193,
232194,
},
["Esfera de Energia Estranha"] = {
232195,
},
["Pó Vil"] = {
232196,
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
["Corte Demoníaco"] = {
232212,
},
["Digno"] = {
232214,
355794,
356415,
},
["Armadilha de Feixe Anímico"] = {
232218,
},
["Golpes Vis"] = {
232220,
232221,
232223,
},
["Fervura"] = {
232225,
425517,
},
["Refrigerar"] = {
232226,
},
["Fechar Fenda Instável"] = {
232228,
},
["Dilaceração Espiritual"] = {
232231,
232236,
232237,
1259255,
1273097,
1297110,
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
232592,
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
["Ataque de Magia Vil"] = {
232259,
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
["Sangue Maculado Vil"] = {
232272,
},
["Engrenagem Motorizada em Sentido Horário"] = {
232276,
},
["Engrenagem em Sentido Anti-horário"] = {
232280,
},
["Teleporte para Elisande"] = {
232281,
232284,
},
["Engrenagem em Sentido Horário"] = {
232283,
},
["Tontura Jurássica"] = {
232285,
},
["Teleportar para Câmara"] = {
232286,
232287,
},
["Teleporte para Gul'dan"] = {
232291,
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
["Impacto Flamejante Vil"] = {
232315,
},
["Cuspe Flamejante Vil"] = {
232316,
232317,
232318,
232319,
232320,
},
["Tomo Vinculante Diabólico"] = {
232323,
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
["Chama Ancestral"] = {
232332,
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
232396,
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
["Scott's Fireball"] = {
232356,
},
["Punho de Magma"] = {
232360,
298969,
298971,
338331,
372311,
372372,
393520,
393528,
},
["Scott's Fire Nova"] = {
232372,
},
["Ventos Aguilhoantes"] = {
232373,
},
["Onda Glacial"] = {
232376,
},
["Harmonia Astral"] = {
232378,
},
["Dark Reflection Cosmetic"] = {
232389,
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
["Sabre-das-chamas Primevo"] = {
232405,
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
232450,
232452,
},
["Soar Mrgrglhjorn"] = {
232454,
},
["Sair da Instância Imperceptível"] = {
232456,
},
["Teleporte: Baluarte da Noite"] = {
232457,
232539,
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
["Ódio Sombrio"] = {
232488,
},
["Camera 02 Aura - North Road"] = {
232489,
},
["Switch Camera"] = {
232490,
232524,
},
["Ondulação no Tempo"] = {
232491,
},
["Brian's LFG Dungeon Teleport"] = {
232492,
},
["Absorção de Chamas"] = {
232498,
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
["Verme Abissal"] = {
232519,
},
["Obter Unidade de Jogador"] = {
232522,
233508,
234363,
},
["Tartaruga de Guerra Cruel"] = {
232523,
232525,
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
232634,
236921,
236929,
236934,
410537,
410538,
410539,
421328,
421329,
421332,
421333,
421334,
427252,
},
["Tranca de Porta"] = {
232575,
},
["Canalizar Visual do Totem da Calha Curativa"] = {
232576,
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
["Prisma da Alma dos Illidari"] = {
232607,
},
["Visual de Aparecimento de Illidan em Helheim"] = {
232611,
},
["Flutuador: Pepe de Madeira"] = {
232613,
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
["Roedor de Tamanho Normal"] = {
232648,
},
["Atordoamento de Estilhaço de Alma"] = {
232651,
232655,
},
["Poder Fenomenal"] = {
232656,
267179,
280351,
361364,
},
["Teleporte: Martelo Vil"] = {
232657,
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
232702,
232703,
},
["Teleporte para as Catacumbas"] = {
232704,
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
232722,
232723,
232732,
234547,
234548,
234809,
234821,
},
["Bolha de Bile"] = {
232726,
},
["Portão da Morte do Fosso de Saron"] = {
232727,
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
234621,
244561,
247116,
247117,
247120,
287509,
},
["Convocar Sarukel"] = {
232746,
},
["Ácido da Hidra"] = {
232754,
234332,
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
["Golpe Irascível"] = {
232858,
},
["Fúria dos Céus"] = {
232859,
232860,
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
232867,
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
232880,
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
["Teleporte: Provação da Bravura"] = {
232892,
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
1297693,
1297694,
1297695,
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
232905,
232913,
232916,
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
["D'Bynn"] = {
232980,
233541,
236560,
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
233004,
241990,
242012,
251414,
251418,
253611,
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
["Com o Dedinho Levantado"] = {
233027,
},
["Contenção de Cadáver"] = {
233029,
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
233062,
233078,
},
["Caçador Viloc Voando"] = {
233063,
},
["Continência do Campeão"] = {
233069,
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
234814,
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
233139,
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
["Semente das Trevas"] = {
233164,
233248,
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
["Tremor Demoníaco"] = {
233196,
233201,
233205,
233963,
236370,
243152,
243161,
243164,
243165,
243168,
},
["Evocar Sigryn"] = {
233207,
233208,
240397,
240503,
},
["Meteoros de Fragmento Vil"] = {
233213,
235855,
247925,
},
["Meteoro de Fragmento Vil"] = {
233214,
233216,
235853,
235854,
247924,
247926,
1247011,
1270409,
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
233226,
233227,
236110,
236111,
},
["Patada Calcinante"] = {
233228,
},
["Rede da Assassina"] = {
233230,
},
["Carpa Manalisca"] = {
233232,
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
["Abraço do Eclipse"] = {
233263,
233264,
},
["Graça de Aviana"] = {
233265,
},
["Chuva de Enxofre"] = {
233266,
233285,
238587,
238588,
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
233281,
233289,
233290,
235943,
1265804,
},
["Screen Effect - Red"] = {
233271,
},
["Glifo de Florescer Crepuscular"] = {
233275,
233278,
},
["Screen Effect - B&W"] = {
233276,
},
["Florescer Crepuscular"] = {
233277,
},
["Nova Estilhaçante"] = {
233283,
304228,
304229,
304230,
},
["Detonação Umbral"] = {
233284,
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
1262240,
1262244,
1262246,
1262248,
1263546,
1264465,
1264496,
1264499,
1264512,
},
["Gingado Tosco"] = {
233307,
233308,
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
["Suprimentos Úmidos para Ajudantes"] = {
233325,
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
["Esporo Sempre-vivo"] = {
233331,
},
["Caninana da Caverna"] = {
233333,
},
["Peçonhento Jovem"] = {
233335,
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
["Tapete Voador Tecido de Meridiano"] = {
233364,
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
["Bebida Vil"] = {
233384,
233385,
243641,
},
["Exército Estranho"] = {
233386,
233387,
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
233405,
233407,
251322,
251323,
465606,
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
233520,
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
["Aplicar Contra-agente"] = {
233438,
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
["Ruína do Corruptor Vil"] = {
233474,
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
["Devolver Poder"] = {
233492,
},
["Kill Credit: Kneel to Maximillian"] = {
233493,
},
["Agonia Instável - Contágio"] = {
233494,
285149,
},
["Marcador da Caminhada Temporal em Brumas"] = {
233495,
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
["Brasas Estrondosas"] = {
233515,
233516,
233519,
},
["Bafo de Cerva Tempestuosa"] = {
233521,
},
["Visual de Chegada de Teleporte"] = {
233522,
},
["Paracord"] = {
233525,
},
["Lamaçal Ensopado"] = {
233526,
233530,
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
["Matriz Corrompida"] = {
233556,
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
["Incitar Pânico"] = {
233568,
233569,
233570,
237178,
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
["Indumentária: Armadura Encadeada do Gladiador Terrível"] = {
233578,
},
["Tempestade Congelante"] = {
233579,
233584,
233585,
233586,
336316,
336318,
336319,
336321,
336380,
363535,
363544,
364544,
},
["General Trigger 99 to Navarroggs"] = {
233836,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Terrível"] = {
233580,
},
["Fortificado em Chamas"] = {
233581,
233582,
},
["Atualização de Missão"] = {
233587,
239329,
},
["Indumentária: Conjunto de Medoplacas do Gladiador Terrível"] = {
233588,
},
["Detonação Brasavil"] = {
233593,
},
["Fantasia de Cabeça de Dragão Vermelho"] = {
233594,
},
["Fantasia de Corpo de Dragão Vermelho"] = {
233598,
},
["Fantasia de Cauda de Dragão Vermelho"] = {
233599,
},
["Imunidade a Incitar Pânico"] = {
233600,
},
["Infusão de Poder Vil"] = {
233601,
},
["Indumentária: Armadura de Tramavil do Gladiador Terrível"] = {
233602,
},
["Indumentária: Armadura de Pele de Ferro do Gladiador Terrível"] = {
233603,
},
["Indumentária: Armadura de Couro do Gladiador Terrível"] = {
233604,
},
["Indumentária: Conjunto de Placa do Gladiador Terrível"] = {
233605,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Terrível"] = {
233606,
},
["Indumentária: Armadura de Cetim do Gladiador Terrível"] = {
233607,
},
["Indumentária: Conjunto em Escamas do Gladiador Terrível"] = {
233608,
},
["Indumentária: Armadura de Seda do Gladiador Terrível"] = {
233609,
},
["Indumentária: Armadura Encadeada do Gladiador Atroz"] = {
233610,
233611,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Atroz"] = {
233612,
233651,
},
["Indumentária: Conjunto de Medoplacas do Gladiador Atroz"] = {
233613,
233653,
},
["Indumentária: Armadura de Tramavil do Gladiador Atroz"] = {
233615,
233654,
},
["Visual de Item - Máscara de Katum"] = {
233616,
},
["Indumentária: Armadura de Pele de Ferro do Gladiador Atroz"] = {
233617,
233655,
},
["Indumentária: Armadura de Couro do Gladiador Atroz"] = {
233618,
233656,
},
["Souls For The Soulstone: Soulstone Ping"] = {
233619,
},
["Almas para a Pedra da Alma: Míssil Espectral"] = {
233622,
},
["Indumentária: Conjunto de Placa do Gladiador Atroz"] = {
233624,
233657,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Atroz"] = {
233625,
233658,
},
["Tess Está Por Perto"] = {
233627,
},
["Indumentária: Armadura de Cetim do Gladiador Atroz"] = {
233628,
233659,
},
["Indumentária: Conjunto em Escamas do Gladiador Atroz"] = {
233630,
233660,
},
["Indumentária: Armadura de Seda do Gladiador Atroz"] = {
233632,
233662,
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
["Renovação Vilanesca"] = {
233645,
},
["Credit - Torvald Found"] = {
233646,
},
["Tarantulita"] = {
233647,
},
["Raiva Vilanesca"] = {
233648,
},
["Naxxizinha"] = {
233649,
},
["Heartinho"] = {
233650,
},
["Cosmetic - Fel Ball Channeling"] = {
233661,
},
["Barreira Frígida"] = {
233667,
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
["Bomba Viva Aprimorada"] = {
233727,
233728,
233742,
233787,
233788,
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
["Seta Glacial"] = {
233760,
259324,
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
233777,
233778,
240517,
240819,
240823,
243117,
245376,
245377,
252502,
252503,
},
["Conversation - Bloodtotem Shout"] = {
233779,
},
["Canalização Piromântica"] = {
233780,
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
["Gualixim"] = {
233805,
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
["TEST DNT"] = {
233811,
},
["Trashy Cosmetic"] = {
233813,
233815,
233819,
},
["Horde War Effort Credit"] = {
233814,
},
["Linha de Meridiano"] = {
233817,
},
["_JKL - Transform suppression test"] = {
233818,
},
["Gosma Vil Corrosiva"] = {
233820,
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
["Infecção Virulenta"] = {
233850,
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
233856,
234755,
241008,
295293,
295305,
295310,
295317,
295333,
295351,
295363,
299316,
299317,
299318,
299320,
299343,
299346,
316970,
316971,
316972,
319349,
319350,
319351,
349954,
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
233862,
233863,
233871,
233880,
237677,
},
["Despachado"] = {
233864,
},
["Brutamontes Serpentálio – Criar Tropa"] = {
233865,
},
["Saltar para a Câmara de Eyir"] = {
233866,
233867,
},
["[DNT] Kill Credit - Dual Boss Scenario Complete"] = {
233870,
},
["Guerreiro do Temível Totem – Criar Tropa"] = {
233875,
},
["Conversation - End RP"] = {
233876,
},
["Feixe Vinculador"] = {
233877,
233878,
240628,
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
["Pé de Coelho da Sorte"] = {
233893,
},
["Escuridão Sufocante"] = {
233894,
233895,
233901,
339471,
339474,
339478,
341850,
416236,
416238,
416857,
422393,
449217,
1286944,
1286947,
1286954,
1286955,
1286958,
1300247,
1302949,
1302951,
1303165,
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
["Detonação de Infernal"] = {
233900,
},
["Empurrar Item - Pelego Pestilento de Nythendra"] = {
233902,
},
["Consagrar"] = {
233903,
236730,
236731,
236732,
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
374916,
396072,
396074,
396108,
396109,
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
["Ventilar"] = {
233962,
},
["Evocar Guarda de Honra"] = {
233968,
},
["Kam Xi'raff"] = {
233978,
233997,
281457,
},
["Saltar para o Pântano"] = {
233982,
233985,
233988,
},
["Angústia Ecoante"] = {
233983,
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
["Expulsão Vil"] = {
234003,
234005,
251326,
},
["Resonating Energy - Cosmetic Aura 01"] = {
234004,
},
["Toque de Sargeras"] = {
234008,
234009,
234012,
234013,
239057,
239058,
239204,
239205,
239206,
239207,
239287,
240827,
240834,
240840,
243280,
243281,
},
["Resonating Energy - Cosmetic Aura 02"] = {
234010,
},
["Estouro Atormentador"] = {
234015,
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
["Arremessar Escudo Abissal"] = {
234024,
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
["Shadow of Mephistroth Cosmetic"] = {
234034,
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
["Remanente da Corrupção"] = {
234041,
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
234059,
234062,
239482,
275144,
275147,
275148,
347461,
347462,
},
["Aliado de Odyn"] = {
234070,
},
["Romper Realidades"] = {
234074,
234085,
234090,
235413,
235471,
235572,
236419,
239132,
239152,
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
234106,
234108,
},
["Sufocador"] = {
234110,
234111,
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
["Cutilada Alastrante"] = {
234129,
},
["Viajar para Stratholme"] = {
234130,
},
["Correr pra Casa"] = {
234132,
},
["Entalhe Vil"] = {
234133,
234135,
238310,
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
["Tech Art Test"] = {
234162,
},
["Pisar no Visgo"] = {
234163,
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
["Intro Start"] = {
234181,
},
["Veste de Sectário do Crepúsculo"] = {
234182,
},
["Azsuna 01 - Update"] = {
234183,
},
["Capucho de Sectário do Crepúsculo"] = {
234184,
},
["Dragonas de Sectário do Crepúsculo"] = {
234185,
},
["Reconvocação dos Valarjares"] = {
234187,
},
["Fora da Poça"] = {
234190,
},
["Alívio"] = {
234193,
277343,
355459,
},
["Cusparada Gélida"] = {
234194,
271858,
275973,
277826,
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
234271,
234272,
},
["Chama Faminta"] = {
234269,
234284,
234285,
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
["Carne em Pó"] = {
234290,
},
["Lâmina Anímica"] = {
234292,
234293,
236010,
338088,
},
["Chuva de Armagedom"] = {
234295,
234309,
234310,
240832,
},
["Ping Warlock"] = {
234296,
},
["Punho da Justiça"] = {
234299,
},
["Fluxo Temporal"] = {
234302,
},
["Choque de Energia"] = {
234303,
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
["Convocar \"Precioso\""] = {
234314,
234315,
},
["Evocar Guardião – Vindicante Dran'aan"] = {
234321,
},
["Vindicante Dran'aan"] = {
234322,
},
["Cenário Completado"] = {
234324,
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
["Mordida Doentia"] = {
234385,
},
["Recuperar"] = {
234399,
322074,
322076,
322078,
325143,
378146,
413961,
422993,
1217907,
},
["Cosmetic - Earth Beam"] = {
234403,
},
["Pedra ao Pó"] = {
234404,
},
["Rachadura Sagrada"] = {
234408,
},
["Bomba Negra"] = {
234409,
234411,
},
["Abrir Jaula da Legião"] = {
234410,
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
234417,
234418,
236674,
240396,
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
234449,
1261691,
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
["Garras Psi"] = {
234461,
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
["Comenda dos Klaxxi"] = {
234502,
},
["Comenda do Shado-Pan"] = {
234503,
},
["Comenda do Lótus Dourado"] = {
234504,
},
["Comenda dos Celestiais Majestosos"] = {
234505,
},
["Comenda da Investida Fendessol"] = {
234506,
},
["Comenda da Ofensiva do Kirin Tor"] = {
234507,
},
["Comenda dos Lavradores"] = {
234509,
},
["Comenda da Ordem da Serpente das Nuvens"] = {
234510,
},
["Comenda da Ofensiva de Dominância"] = {
234511,
},
["Comenda da Operação: Muralha de Escudos"] = {
234512,
},
["Comenda do Ataque Shado-Pan"] = {
234513,
},
["Comenda dos Pescadores"] = {
234514,
},
["Comenda do Imperador Shaohao"] = {
234515,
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
["Tremer Câmera – Muito Grande"] = {
234539,
},
["Escolha: Ladino"] = {
234551,
},
["Escolher Salão da Ordem"] = {
234552,
},
["Escolha: Mago"] = {
234553,
},
["Cancelar: Evocar Morcevil (Para Tumba de Sargeras)"] = {
234554,
},
["Filhote Infinito"] = {
234555,
},
["Espírito do Paradoxo"] = {
234556,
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
["Coletando Calor"] = {
234573,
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
["Earth Shock (Test: Small)"] = {
234581,
},
["Earth Shock (Test: Medium)"] = {
234582,
},
["Earth Shock (Test: Large)"] = {
234583,
},
["Earth Shock (Test: Finisher)"] = {
234584,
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
234634,
234635,
234636,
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
["A Costa Partida (Teleporte)"] = {
234642,
235553,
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
244908,
},
["Construção Naval"] = {
234647,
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
["Determinação de Saruan"] = {
234653,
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
["Feixe Cruel"] = {
234660,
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
234674,
234675,
},
["Cancel/Complete Scene - Artifact Trait Unlock"] = {
234684,
},
["Seguidor: Eitrigg/Darius"] = {
234688,
},
["Ruptura Sombria"] = {
234694,
322564,
322566,
322571,
345932,
345933,
345934,
407294,
407296,
407297,
407298,
407299,
424493,
431299,
1278960,
1278963,
1278964,
1278967,
1278978,
},
["Val'sharah Assault - Conversation"] = {
234697,
},
["Play Scene - Maximillian Artifact Unlock"] = {
234706,
},
["Plano Oculto de Rammal"] = {
234710,
234711,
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
["Indumentária: Armadura Encadeada do Gladiador Orgulhoso"] = {
234729,
234753,
},
["Estrondar"] = {
234730,
},
["Carga de Profundidade Comemorativa"] = {
234731,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Orgulhoso"] = {
234732,
234754,
},
["Indumentária: Conjunto de Medoplacas do Gladiador Orgulhoso"] = {
234733,
234757,
},
["Pó de Sumiço Emprestado"] = {
234734,
234778,
234779,
},
["Indumentária: Armadura de Tramavil do Gladiador Orgulhoso"] = {
234735,
234759,
},
["Meio que Furtivo"] = {
234736,
},
["Aura de Efeitos Rituais"] = {
234737,
},
["Indumentária: Armadura de Pele de Ferro do Gladiador Orgulhoso"] = {
234738,
234760,
},
["Indumentária: Armadura de Couro do Gladiador Orgulhoso"] = {
234739,
234766,
},
["Disco Voador"] = {
234740,
238602,
},
["Portal: Mata Carmesim (Teleporte)"] = {
234742,
},
["Portal Effect: Crimson Thicket"] = {
234743,
},
["Portal: Mata Carmesim"] = {
234744,
},
["Disco Voador Rakeeshi"] = {
234745,
},
["Indumentária: Conjunto de Placa do Gladiador Orgulhoso"] = {
234748,
234767,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Orgulhoso"] = {
234749,
234768,
},
["Indumentária: Armadura de Cetim do Gladiador Orgulhoso"] = {
234750,
234769,
},
["Indumentária: Conjunto em Escamas do Gladiador Orgulhoso"] = {
234751,
234770,
},
["Indumentária: Armadura de Seda do Gladiador Orgulhoso"] = {
234752,
234771,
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
417962,
1251017,
1251416,
1288903,
},
["Mojo Jurássico"] = {
234781,
},
["Holy Ritual - Cosmetic (Short Cast)"] = {
234782,
},
["Pequeno Sopro Flamejante"] = {
234785,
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
234817,
234819,
234824,
234830,
},
["Brasas Furiosas"] = {
234825,
234826,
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
["Último Suspiro de Maraad"] = {
234848,
234862,
340458,
340459,
388018,
388019,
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
347062,
},
["Ruína das Sombras"] = {
234877,
236615,
},
["Indumentária: Armadura Encadeada do Gladiador Tirano"] = {
234883,
234924,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Tirano"] = {
234887,
234925,
},
["Evocar Inquisidor"] = {
234888,
},
["Ira dos Criadores"] = {
234891,
234896,
234917,
235014,
236432,
236433,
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
["Indumentária: Conjunto de Medoplacas do Gladiador Tirano"] = {
234907,
234926,
},
["Indumentária: Armadura de Tramavil do Gladiador Tirano"] = {
234909,
234927,
},
["Indumentária: Armadura de Cetim do Gladiador Tirano"] = {
234910,
234934,
},
["Indumentária: Armadura de Pele de Ferro do Gladiador Tirano"] = {
234911,
234928,
},
["Indumentária: Armadura de Couro do Gladiador Tirano"] = {
234912,
234930,
},
["Darius Crowley"] = {
234913,
234914,
234915,
234916,
},
["Indumentária: Conjunto de Placa do Gladiador Tirano"] = {
234918,
234932,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Tirano"] = {
234919,
234933,
},
["Indumentária: Conjunto em Escamas do Gladiador Tirano"] = {
234921,
234935,
},
["Indumentária: Armadura de Seda do Gladiador Tirano"] = {
234923,
234936,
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
["Indumentária: Armadura de Seda do Gladiador Malévolo"] = {
234940,
},
["Esperando Balão"] = {
234941,
},
["Indumentária: Conjunto em Escamas do Gladiador Malévolo"] = {
234942,
},
["Indumentária: Conjunto de Placa do Gladiador Malévolo"] = {
234943,
},
["Balão: Encontrar Jogadores"] = {
234944,
},
["Indumentária: Armadura de Pele de Ferro do Gladiador Malévolo"] = {
234945,
},
["Andar de Balão"] = {
234947,
},
["Indumentária: Armadura de Couro do Gladiador Malévolo"] = {
234948,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Malévolo"] = {
234949,
},
["Indumentária: Armadura de Cetim do Gladiador Malévolo"] = {
234950,
},
["Indumentária: Armadura de Tramavil do Gladiador Malévolo"] = {
234951,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Malévolo"] = {
234952,
},
["Indumentária: Conjunto de Medoplacas do Gladiador Malévolo"] = {
234953,
},
["Indumentária: Armadura Encadeada do Gladiador Malévolo"] = {
234954,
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
["Desintegração Vil"] = {
234959,
},
["Comportamento Rude"] = {
234965,
},
["Varinha da Dissipação"] = {
234966,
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
346867,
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
["Sufusão Lunar"] = {
234995,
},
["Sufusão Umbral"] = {
234996,
},
["Launch Broken Shore Intro"] = {
234997,
},
["Expurgo Astral"] = {
234998,
},
["Fantasma Corpóreo"] = {
234999,
},
["Proteção Férrea"] = {
235003,
235006,
},
["Escravizar Demônio Aprimorado"] = {
235004,
235010,
},
["Skeleton Boss Summon"] = {
235005,
},
["Preço do Progresso"] = {
235011,
235012,
1233429,
},
["Skeleton Boss Summon - 02"] = {
235013,
},
["Melão-colia"] = {
235015,
235016,
},
["Furúnculo Fermentoso"] = {
235017,
235018,
},
["Iniciativa do Assassino do Mestre"] = {
235022,
235027,
},
["Baluarte Titânico"] = {
235028,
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
["Intro Flight"] = {
235032,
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
["Carinho de X'oni"] = {
235039,
235040,
},
["Táticas de Matilha"] = {
235043,
260224,
321014,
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
235053,
235054,
337291,
393039,
},
["Singularidade Rompedora"] = {
235058,
235059,
312724,
1226649,
1226710,
},
["Táxi"] = {
235063,
235102,
236301,
337456,
350813,
384289,
384300,
384307,
384308,
384309,
397463,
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
["Heal"] = {
235092,
},
["Play Scene - Stormheim Legion Ship"] = {
235096,
},
["Skorn"] = {
235097,
},
["Evocar Balão: Trommheim"] = {
235098,
},
["Dispel Magic"] = {
235101,
},
["Cosmetic Spawn - Shadow Portal In"] = {
235104,
281474,
},
["Evocar Aberração"] = {
235108,
},
["Horrores do Éter"] = {
235110,
},
["Fortalecimento"] = {
235111,
235115,
251357,
251581,
251586,
257877,
263653,
276223,
276224,
276225,
278427,
280303,
357852,
},
["Infernal Fumegante"] = {
235112,
},
["Portal: O Torreão de Dalaran (Teleporte)"] = {
235116,
},
["Portal Effect: The Dalaran Spire"] = {
235118,
},
["Evocações de Diabretes"] = {
235119,
},
["Chama do Medo em Erupção"] = {
235120,
},
["Escudo Potencializado"] = {
235121,
},
["Ataque da Legião"] = {
235122,
},
["Portal: Torreão de Dalaran"] = {
235124,
236231,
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
["Arsenal: Armas do Gladiador Malévolo"] = {
235129,
},
["Evocar Balão: Azsuna"] = {
235131,
},
["Teleporte: Faronaar"] = {
235132,
},
["Arsenal: Armas do Gladiador Tirano"] = {
235134,
235135,
},
["Evocar Balão: Floresta do Canto Cristalino"] = {
235136,
},
["Arsenal: Armas do Gladiador Orgulhoso"] = {
235137,
235141,
},
["Vingança de Ágata"] = {
235140,
},
["Arsenal: Armas do Gladiador Atroz"] = {
235142,
235144,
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
235156,
235157,
},
["Evocar Balão: Nagrand"] = {
235158,
},
["Fragmento de Cristal Vil"] = {
235168,
},
["Renascimento do Ódio de Arquimonde"] = {
235169,
235188,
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
235200,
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
["Raiva de Ágata"] = {
235212,
},
["Míssil de Evocar Geist"] = {
235217,
},
["Ruptura do Gelo"] = {
235219,
269771,
321699,
358894,
358897,
358898,
358899,
},
["Evento – Gerar Mãe dos Diabretes"] = {
235225,
},
["Armando Gatilho de Dalaran"] = {
235226,
},
["Tempo de Gelo"] = {
235227,
},
["Ilusão Quebrada"] = {
235229,
},
["Lufada Vil"] = {
235230,
235236,
235237,
251265,
251266,
},
["Dano Direto"] = {
235231,
},
["Raemien Sumir"] = {
235234,
},
["Apunhalar Sombra"] = {
235241,
235242,
},
["Seguidora: Aelthalyste"] = {
235243,
},
["Esporógino"] = {
235258,
},
["Impacto de Lava Vil"] = {
235259,
235261,
},
["Trufa Pungente"] = {
235260,
235264,
1232260,
},
["Vitalo Fúngico"] = {
235265,
},
["Instabilidade em Massa"] = {
235267,
243243,
243266,
},
["Fantasma Lunar"] = {
235268,
},
["Touca"] = {
235269,
},
["Fantasma Lunar (Gato)"] = {
235270,
},
["Remanescente da Esperança"] = {
235272,
235293,
235295,
235301,
241604,
243560,
248739,
},
["Espiral da Gravidade"] = {
235273,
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
["Saco de Esporos Curativos"] = {
235292,
},
["Domo de Sombra"] = {
235294,
},
["Tormento Infinito"] = {
235296,
235298,
275476,
275485,
326039,
328673,
},
["Isolamento Glacial"] = {
235297,
},
["Bigorna e Cajado"] = {
235299,
235300,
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
["O Prisioneiro da Legião"] = {
235305,
247174,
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
["Barreira Fulgurante"] = {
235313,
235314,
255714,
255715,
295238,
295239,
414662,
1265927,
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
235769,
235770,
278459,
278460,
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
364255,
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
235423,
},
["Fragmento de Alma da Área dos Serviçais"] = {
235421,
},
["Fragmento de Alma do Salão de Ópera"] = {
235422,
},
["Olhar de Raiva Vil"] = {
235425,
235561,
235562,
235566,
},
["Dragão Crescente"] = {
235426,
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
["Barreira Prismática"] = {
235450,
414663,
1239672,
1240881,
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
235472,
241382,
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
["Espírito da Chama das Trevas"] = {
235524,
235543,
235551,
337541,
337542,
337543,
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
235528,
315793,
315808,
315858,
316451,
372719,
384999,
408183,
},
["Fagulha Potencializada"] = {
235529,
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
["Graça do Criador"] = {
235534,
},
["Hunter in the Hub"] = {
235535,
},
["Rogue in the Hub"] = {
235537,
},
["Vigor do Demônio"] = {
235538,
1250230,
},
["Flight Escape Fade"] = {
235539,
},
["Lutar Escapar"] = {
235540,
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
["Marcha da Morte"] = {
235556,
},
["Teleport to Healer Scenario [DNT]"] = {
235557,
},
["Hemostasia da Cranioflora"] = {
235558,
},
["Hemostasia"] = {
235559,
273946,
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
235569,
241624,
241635,
},
["Cavalgar Brutamontes"] = {
235570,
},
["Martelo da Obliteração"] = {
235573,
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
235578,
443031,
443042,
443053,
443061,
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
["Sumir Completado"] = {
235591,
},
["Coração Gelado"] = {
235592,
299819,
299848,
342905,
},
["Death Knight  in the Hub"] = {
235598,
},
["Coração Gélido"] = {
235599,
248397,
248406,
356364,
358109,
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
["Âmago Gélido da Consorte"] = {
235605,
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
["Chama da Raiva Vil"] = {
235663,
},
["Alcaloide Lipófilo"] = {
235666,
},
["Coelho Explosivo!"] = {
235669,
235683,
235792,
},
["Spawn-in Stalker Visual"] = {
235674,
},
["Esporos Explosivos"] = {
235675,
235676,
235677,
269872,
269880,
269893,
1291881,
1291883,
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
235689,
235790,
},
["Estabilizador Giroscópico Ver. 2.0"] = {
235691,
},
["Marca do Mestre"] = {
235695,
235699,
235703,
},
["Marca do Versátil"] = {
235696,
235700,
235704,
},
["Marca do Veloz"] = {
235697,
235701,
235705,
},
["Marca do Letal"] = {
235698,
235702,
235706,
},
["Carta Carregada"] = {
235709,
},
["Golpe de Artefato"] = {
235710,
},
["Deslocamento Cronológico"] = {
235711,
236298,
236299,
},
["Estabilização Giroscópica"] = {
235712,
},
["Abrigo de Rin"] = {
235719,
235750,
281301,
},
["Arqueólogo de Ruínas"] = {
235720,
},
["Dragonas da Obediência"] = {
235721,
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
235731,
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
235741,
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
["Racha-cucas Sob Medida"] = {
235753,
},
["Racha-cucas Rústicos"] = {
235754,
},
["Racha-cucas Encadeados"] = {
235755,
},
["Racha-cucas Pesados"] = {
235756,
},
["Tolo Apaixonado Resistente"] = {
235759,
},
["Rastreador de Renovação de Runa"] = {
235760,
},
["Evocar um Centro de Comando"] = {
235763,
},
["Arraia de Mana Negresporo"] = {
235764,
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
["Bateria de Demólitus Recarregável"] = {
235775,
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
235794,
235795,
},
["Totem do Crepúsculo"] = {
235814,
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
["Surto do Crepúsculo"] = {
235856,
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
["Fúria de Alexstrasza"] = {
235870,
334277,
},
["Conjuração de Sombra"] = {
235871,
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
235890,
235907,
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
["Talha Vil"] = {
235901,
},
["Guard Points Driver"] = {
235902,
},
["Inspiração Demoníaca"] = {
235908,
235909,
386858,
386861,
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
["Tecido de Ignição Pirotéxica"] = {
235940,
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
["Jaula de Ossos"] = {
235952,
},
["Fúria do Sol"] = {
235953,
235954,
235955,
236423,
341316,
},
["Trapeira Vil"] = {
235957,
235958,
235959,
235960,
235962,
235970,
},
["Visão do Futuro de Velen"] = {
235966,
235967,
},
["Escuridão Agarradora"] = {
235968,
458099,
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
235989,
236011,
236065,
238018,
238570,
},
["Toxina Fecundadora"] = {
235990,
},
["Anseio Ardente de Kil'jaeden"] = {
235991,
235999,
236062,
237665,
},
["Salva de Veneno"] = {
235993,
235995,
235996,
460008,
460031,
1298253,
},
["Cosmetic Fel Orb"] = {
235994,
},
["Esse Cara é uma Tartaruga"] = {
235997,
},
["Visão de Terror"] = {
236003,
242668,
242677,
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
1252049,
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
["Abolir Corrupção"] = {
236024,
236643,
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
["Velocidade Frenética"] = {
236058,
236060,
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
236073,
236074,
},
["Ajuda de Cantonegro"] = {
236078,
236079,
},
["Navio Gerado"] = {
236082,
},
["Das Cinzas ao Pó"] = {
236106,
383283,
383300,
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
["Colher e Plantar"] = {
236114,
281494,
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
["Imp Energy Aura"] = {
236136,
},
["Corrompido pela Vileza"] = {
236137,
239088,
239444,
250631,
},
["Jeremy's Flight Aura"] = {
236139,
},
["Sobrecarga de Diabrete de Fogo"] = {
236140,
236143,
},
["Explosão de Aniquilador"] = {
236141,
},
["Mestre Metamorfo"] = {
236144,
236185,
236187,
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
["Plague Burst"] = {
236150,
},
["Área Pestilenta"] = {
236161,
236163,
243095,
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
236174,
236176,
281496,
},
["Chama Aniquiladora"] = {
236175,
236223,
426553,
426564,
},
["Aniquilador Solar"] = {
236182,
236225,
},
["Luz Purificante"] = {
236186,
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
236197,
236210,
236211,
242468,
242472,
242566,
},
["Lealdade do Arauto do Despertar"] = {
236199,
236200,
281495,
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
236235,
236241,
237588,
323693,
323718,
323733,
323734,
325640,
331623,
337444,
340655,
358272,
386997,
386998,
440348,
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
["Creep Camp - On All Killed"] = {
236267,
},
["Sobrecarga de Diabrete Sombrio"] = {
236269,
236274,
236275,
},
["Obliteração Vil"] = {
236277,
241589,
},
["Prisioneiro de Belac"] = {
236283,
},
["Lava-iaque Portátil"] = {
236284,
},
["Tonhão Gronntesco"] = {
236285,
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
259035,
},
["Disparo Incorpóreo"] = {
236304,
236305,
236306,
237570,
248911,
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
["Queimadura Estelar"] = {
236329,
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
236354,
236355,
236356,
244607,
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
["Veneno de Vilgorja"] = {
236372,
},
["Reflexão Sombria: Ululante"] = {
236378,
},
["Pranto Pesaroso"] = {
236381,
241564,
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
236390,
238434,
},
["Última Chamada"] = {
236391,
236392,
242684,
468942,
468945,
468949,
468952,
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
["Barra de Poder da Égide"] = {
236421,
},
["Égide Drenada"] = {
236424,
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
236447,
},
["Protocolo de Fortificação"] = {
236450,
},
["Lord Commander Alexius Spawn Taunt Conversation"] = {
236451,
},
["Revanche do Zelador"] = {
236452,
236453,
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
236478,
236479,
},
["Tempestade de Glaives"] = {
236480,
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
329455,
329574,
},
["Descobrir uma História de Odyn"] = {
236495,
},
["Reflexão Sombria: Maligno"] = {
236498,
},
["Resplendor Definitivo"] = {
236499,
},
["Reflexão Maligna"] = {
236500,
},
["Arauto das Marés"] = {
236501,
236502,
},
["Absorvedor de Essência de Demônio"] = {
236503,
},
["Quietus"] = {
236507,
236595,
236673,
236678,
242620,
449634,
},
["Descobrir Uma História dos Valarjares"] = {
236508,
},
["Armadura Óssea"] = {
236513,
},
["Queimadura Lunar"] = {
236518,
236519,
},
["Esporos Venenosos"] = {
236524,
244338,
269871,
269879,
269894,
308279,
373761,
},
["Despetrificar"] = {
236525,
},
["Açoitadeiras Fulminantes"] = {
236527,
236592,
239756,
},
["Estremecimento nas Trevas"] = {
236528,
},
["Glaive Crepuscular"] = {
236529,
236541,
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
["Ruína Apartadora"] = {
236542,
236563,
236564,
},
["Aparta Ruinosa"] = {
236544,
236567,
236568,
},
["Zuks Exterminatus"] = {
236545,
236546,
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
["Véu do Enganador"] = {
236555,
241983,
242696,
},
["Tempestade Elemental"] = {
236558,
392768,
},
["Grilhões dos Illidari"] = {
236559,
236576,
},
["Cosmetic - Army of the Dead Channel"] = {
236565,
240012,
},
["Investida do Carcereiro"] = {
236569,
236609,
},
["Cosmetic - Army of the Dead - 2 - Periodic Effect"] = {
236570,
},
["Detecção de Alma Demoníaca"] = {
236578,
},
["Surto de Ácido"] = {
236582,
236583,
236587,
},
["Angústia Maligna"] = {
236597,
236631,
244392,
},
["Frost Nova"] = {
236601,
},
["Angústia da Alma"] = {
236602,
},
["Canalização de Caos"] = {
236616,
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
236627,
238673,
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
["Açoitadeiras Suculentas"] = {
236639,
},
["Seiva Tóxica"] = {
236640,
239037,
},
["Estilhaçamento Vil"] = {
236642,
},
["Ouro"] = {
236648,
246829,
308005,
384520,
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
["Domínio do Gelo"] = {
236662,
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
["Salto de Tatu-bomba"] = {
236680,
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
["Guincho Letal"] = {
236697,
},
["Rompido"] = {
236707,
395751,
},
["Fragment of Obliteration Cosmetic Missile"] = {
236708,
},
["Reflexão Sombria: Erupção"] = {
236710,
},
["Reflexão em Erupção"] = {
236711,
},
["Sinalizador Lunar"] = {
236712,
},
["Fuzilaria Lunar"] = {
236717,
236726,
237351,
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
242826,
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
["Peste Pustulenta"] = {
236761,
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
["Armadilha Altamente Explosiva"] = {
236775,
236776,
236777,
},
["Transition to Battlefield"] = {
236778,
},
["7.2 Class Hall - Maximillian - Aqcuisition - Kickoff - Pickup Item"] = {
236779,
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
236793,
236794,
236796,
236808,
236809,
316607,
316608,
438999,
439012,
439024,
1270859,
1284452,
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
["Forca Pútrida"] = {
236811,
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
236834,
236835,
236836,
237094,
238465,
},
["Carga Solar"] = {
236837,
236838,
236843,
236895,
236901,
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
236875,
236886,
236894,
236913,
236914,
236932,
},
["Evocar Chamusquitos"] = {
236888,
236889,
236890,
236891,
236892,
384139,
384140,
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
260434,
313279,
},
["Lança Varredora"] = {
236948,
236972,
238448,
238449,
238450,
238451,
238453,
378950,
},
["Presas Sinistras"] = {
236952,
236954,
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
["Pat Test Frostbolt"] = {
236977,
},
["Recomposição Ancestral"] = {
236982,
},
["Sweeping Spear - Visual"] = {
236990,
},
["Masmorra de Batalha de Mascotes: Minas Mortas"] = {
237003,
},
["Lança Glacial"] = {
237004,
237005,
237012,
237026,
},
["Mod Scale 90-100%"] = {
237007,
},
["Lasca de Gelo"] = {
237033,
},
["Evocar Centelhas"] = {
237040,
237041,
237042,
237043,
237044,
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
285469,
285470,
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
460640,
470340,
470341,
472431,
1217012,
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
411006,
411007,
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
["Em pânico"] = {
237179,
237182,
},
["Olhos Tímidos"] = {
237180,
237181,
},
["Tremeluzente"] = {
237183,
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
["Drake Barrier Visual"] = {
237248,
},
["Dragonetinho da Revoada Sangrenta"] = {
237250,
},
["Dragonetinho Ninhálgida"] = {
237251,
},
["Dragonetinho Prolevil"] = {
237252,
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
["Catador das Dunas"] = {
237286,
},
["Hiena Alabastrina"] = {
237287,
},
["Rédeas da Hiena de Guerra de Ônix"] = {
237288,
288378,
},
["Voltar a Zoroth"] = {
237289,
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
237294,
324701,
345339,
441762,
1255530,
1255531,
1255533,
1255550,
1255556,
1269039,
1269222,
1271951,
1272852,
1291873,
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
237357,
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
["Rasgo no Plano"] = {
237370,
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
["Aroma Agradável"] = {
237391,
242022,
},
["Cosmetic Ley-Powered Crystal Channel"] = {
237392,
},
["Indumentária: Armadura de Seda do Combatente Víndice"] = {
237402,
237404,
},
["Indumentária: Conjunto em Escamas do Combatente Víndice"] = {
237405,
237406,
},
["Indumentária: Armadura de Cetim do Combatente Víndice"] = {
237407,
237408,
},
["Indumentária: Armadura de Cota Anilhada do Combatente Víndice"] = {
237409,
237410,
},
["Indumentária: Conjunto de Placa do Combatente Víndice"] = {
237411,
237412,
},
["Indumentária: Armadura de Couro do Combatente Víndice"] = {
237413,
237414,
},
["Indumentária: Armadura de Pele de Ferro do Combatente Víndice"] = {
237415,
237416,
},
["Indumentária: Armadura de Tramavil do Combatente Víndice"] = {
237417,
237418,
},
["Indumentária: Conjunto de Medoplaca do Combatente Víndice"] = {
237419,
237420,
},
["Indumentária: Armadura de Couro de Dragão do Combatente Víndice"] = {
237421,
237422,
},
["Indumentária: Armadura Encadeada do Combatente Víndice"] = {
237423,
237424,
},
["Indumentária: Armadura de Tramavil do Gladiador Víndice"] = {
237425,
237426,
},
["Indumentária: Armadura de Cetim do Gladiador Víndice"] = {
237427,
237428,
},
["Indumentária: Armadura de Seda do Gladiador Víndice"] = {
237429,
237430,
},
["Indumentária: Armadura de Couro do Gladiador Víndice"] = {
237431,
237432,
},
["Indumentária: Armadura de Pele de Ferro do Gladiador Víndice"] = {
237433,
237434,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Víndice"] = {
237435,
237436,
},
["Indumentária: Armadura Encadeada do Gladiador Víndice"] = {
237437,
237438,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Víndice"] = {
237439,
237440,
},
["Indumentária: Conjunto em Escamas do Gladiador Víndice"] = {
237441,
237442,
},
["Indumentária: Conjunto de Medoplaca do Gladiador Víndice"] = {
237443,
237444,
},
["Indumentária: Conjunto de Placa do Gladiador Víndice"] = {
237445,
237446,
},
["Indumentária: Armadura de Tecido do Combatente Destemido"] = {
237451,
237452,
},
["Indumentária: Conjunto de Placa do Combatente Destemido"] = {
237455,
237456,
},
["Indumentária: Armadura de Couro do Combatente Destemido"] = {
237457,
237458,
},
["Indumentária: Armadura de Malha do Combatente Destemido"] = {
237467,
237468,
},
["Indumentária: Armadura de Tramavil do Gladiador Destemido"] = {
237469,
237470,
},
["Indumentária: Armadura de Cetim do Gladiador Destemido"] = {
237471,
237472,
},
["Indumentária: Armadura de Seda do Gladiador Destemido"] = {
237473,
237474,
},
["Indumentária: Armadura de Couro do Gladiador Destemido"] = {
237475,
237476,
},
["Indumentária: Armadura de Pele de Ferro do Gladiador Destemido"] = {
237477,
237478,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Destemido"] = {
237479,
237480,
},
["Indumentária: Armadura Encadeada do Gladiador Destemido"] = {
237481,
237482,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Destemido"] = {
237483,
237484,
},
["Indumentária: Conjunto em Escamas do Gladiador Destemido"] = {
237485,
237486,
},
["Indumentária: Conjunto de Medoplaca do Gladiador Destemido"] = {
237487,
237488,
},
["Indumentária: Conjunto de Placa do Gladiador Destemido"] = {
237489,
237490,
},
["Indumentária: Armadura de Tramavil do Gladiador Destemido de Elite"] = {
237491,
237492,
},
["Indumentária: Armadura de Cetim do Gladiador Destemido de Elite"] = {
237493,
237494,
},
["Indumentária: Armadura de Seda do Gladiador Destemido de Elite"] = {
237495,
237496,
},
["Indumentária: Armadura de Couro do Gladiador Destemido de Elite"] = {
237497,
237498,
},
["Indumentária: Armadura de Pele de Ferro do Gladiador Destemido de Elite"] = {
237499,
237500,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Destemido de Elite"] = {
237501,
237502,
},
["Indumentária: Armadura Encadeada do Gladiador Destemido de Elite"] = {
237503,
237504,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Destemido de Elite"] = {
237505,
237506,
},
["Indumentária: Conjunto em Escamas do Gladiador Destemido de Elite"] = {
237507,
237508,
},
["Indumentária: Conjunto de Medoplaca do Gladiador Destemido de Elite"] = {
237509,
237510,
},
["Indumentária: Conjunto de Placa do Gladiador Destemido de Elite"] = {
237511,
237512,
},
["Indumentária: Armadura de Pelevil do Gladiador Destemido de Elite"] = {
237513,
237514,
},
["Indumentária: Armadura de Tramavil do Gladiador Víndice de Elite"] = {
237515,
237516,
},
["Indumentária: Armadura de Cetim do Gladiador Víndice de Elite"] = {
237517,
237518,
},
["Indumentária: Armadura de Seda do Gladiador Víndice de Elite"] = {
237519,
237520,
},
["Indumentária: Armadura de Couro do Gladiador Víndice de Elite"] = {
237521,
237522,
},
["Indumentária: Armadura de Pele de Ferro do Gladiador Víndice de Elite"] = {
237523,
237524,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Víndice de Elite"] = {
237525,
237526,
},
["Indumentária: Armadura Encadeada do Gladiador Víndice de Elite"] = {
237527,
237528,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Víndice de Elite"] = {
237529,
237530,
},
["Indumentária: Conjunto em Escamas do Gladiador Víndice de Elite"] = {
237531,
237532,
},
["Indumentária: Conjunto de Medoplaca do Gladiador Víndice de Elite"] = {
237533,
237534,
},
["Indumentária: Conjunto de Placa do Gladiador Víndice de Elite"] = {
237535,
237536,
},
["Indumentária: Armadura de Pelevil do Gladiador Víndice de Elite"] = {
237537,
237538,
},
["Indumentária: Armadura de Pelevil do Combatente Víndice de Elite"] = {
237539,
237540,
},
["Indumentária: Armadura de Pelevil do Gladiador Víndice"] = {
237541,
237542,
},
["Indumentária: Armadura de Pelevil do Gladiador Destemido"] = {
237545,
237546,
},
["Mergulhando no Caos"] = {
237551,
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
["Rejuvenescimento Vil"] = {
237558,
},
["Hunter Mount Scenario"] = {
237559,
},
["Chuva Pustulenta"] = {
237565,
237566,
237567,
237568,
},
["Realizando Ritual"] = {
237572,
321072,
321075,
321087,
},
["Celeridade Ardente"] = {
237573,
237577,
237583,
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
["Reflexão Sombria: Desespero"] = {
237590,
},
["Earth Cyclone Visual"] = {
237592,
},
["Cosmetic - Water Channel"] = {
237594,
279908,
},
["Canalizar Elemental do Ar"] = {
237595,
},
["Dilaceramento Calcinatório"] = {
237596,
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
["Glaive Espectral"] = {
237633,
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
237671,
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
237711,
237714,
237721,
},
["Ping Almai - Balcony 1"] = {
237719,
},
["Explosão Reversa"] = {
237722,
248812,
267836,
267838,
267841,
267842,
290025,
387627,
387793,
391382,
395501,
395624,
395725,
395736,
395742,
463499,
463500,
},
["Reflexo Desesperado"] = {
237724,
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
["Detonação Lunar"] = {
237782,
},
["Ping Construct"] = {
237783,
},
["Runa Vantus: Avatar Caído"] = {
237795,
237820,
},
["Runa Vantus: Goroth"] = {
237796,
237821,
},
["Runa Vantus: Irmãs da Lua"] = {
237797,
237822,
},
["Runa Vantus: Donzela da Vigilância"] = {
237798,
237823,
},
["Runa Vantus: Harjatan"] = {
237799,
237824,
},
["Runa Vantus: Kil'jaeden"] = {
237800,
237825,
},
["Runa Vantus: Senhora Sassz'ine"] = {
237801,
237826,
},
["Runa Vantus: O Anfitrião Desolado"] = {
237802,
237827,
},
["Runa Vantus: Inquisição Demoníaca"] = {
237803,
237828,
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
237853,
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
["Poção de Cura Valorosa"] = {
237875,
},
["Poção de Armadura Valorosa"] = {
237876,
},
["Envenenado com Vileza"] = {
237887,
238565,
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
237896,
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
238001,
},
["Totem de Surto Vil"] = {
237903,
243224,
},
["Cosmetic - Red Ghost Aura State"] = {
237904,
},
["Escudo da Corrupção"] = {
237907,
},
["Iniciar Canalização"] = {
237909,
},
["Dilúvio de Daumyr"] = {
237915,
},
["\"We Ride!\" Complete Dummy"] = {
237916,
},
["Perseguindo"] = {
237938,
},
["Totem de Prisão Terrena Vil"] = {
237942,
},
["Client Scene: All NPCs Cheer IGC"] = {
237944,
},
["Sangue do Pai"] = {
237945,
237946,
},
["Ídolo Drogbar"] = {
237951,
237953,
237954,
237955,
},
["Redução de Dano de Queda"] = {
237956,
274236,
},
["Égide Vil"] = {
237957,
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
["Remanência de Luz"] = {
237994,
238028,
},
["Sapador Medíocre"] = {
237995,
},
["Flamavil Fumegante"] = {
237996,
238000,
238003,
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
["Nova de Força Cataclísmica"] = {
238005,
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
["Ecos de Luz"] = {
238035,
238037,
238041,
238311,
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
405300,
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
316473,
316481,
316484,
316510,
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
267611,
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
243234,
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
270232,
270233,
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
242981,
},
["Tirania da Dor"] = {
238099,
242094,
},
["Misericórdia do Anjo"] = {
238100,
},
["Preparado Denso"] = {
238102,
240523,
240525,
},
["Vigor do Terroraço"] = {
238103,
},
["Invólucro de Sombras"] = {
238104,
266216,
298097,
414003,
457902,
},
["Voragem Dilatante"] = {
238105,
381707,
},
["Mudanças no Ar"] = {
238106,
381517,
381518,
383059,
},
["Sementes Sinistras"] = {
238108,
},
["Mandíbulas da Sombra"] = {
238109,
242922,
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
240606,
240607,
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
242712,
},
["Ecos de Ohn'ara"] = {
238125,
},
["Tempo e Espaço"] = {
238126,
240689,
240692,
},
["Erupção Glacial"] = {
238128,
242851,
},
["Gole Rápido"] = {
238129,
383764,
388505,
},
["Sussurros de Shaohao"] = {
238130,
242400,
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
243241,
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
240842,
334046,
334168,
},
["Águas Profundas"] = {
238143,
276816,
295530,
295531,
295570,
301875,
301877,
301879,
301882,
313173,
313186,
313187,
313190,
1284945,
1284952,
},
["Ascendência de Thal'kiel"] = {
238145,
242832,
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
272866,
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
243016,
},
["Criar Item"] = {
238151,
238153,
238154,
238155,
238156,
238157,
238158,
238159,
238160,
238161,
238162,
238163,
238164,
238165,
238166,
238167,
238168,
238169,
238170,
238171,
238172,
238173,
238174,
238175,
238176,
238177,
238178,
238179,
238180,
238181,
238182,
238183,
238184,
238185,
238186,
238187,
238188,
238189,
238190,
238191,
238192,
238193,
238194,
238195,
238196,
238197,
238198,
238199,
238200,
238201,
238202,
238203,
238204,
238205,
238206,
238207,
238208,
238209,
238210,
238211,
238212,
238213,
238214,
238215,
238216,
238217,
238218,
238219,
238220,
238221,
238222,
238223,
238224,
238225,
238226,
238227,
238228,
238229,
238230,
238231,
238232,
238233,
238235,
238236,
238237,
238238,
238239,
238240,
238241,
238242,
238243,
238254,
238255,
238256,
238257,
238258,
238259,
238260,
238261,
238262,
238263,
238264,
238265,
238266,
238267,
238268,
238269,
238270,
238271,
238272,
238273,
238274,
238275,
238276,
238277,
238278,
238279,
238280,
238281,
238282,
238283,
238284,
238285,
238286,
238287,
238288,
238289,
238290,
238291,
238292,
238293,
238294,
238295,
238296,
238297,
238298,
238436,
239581,
239583,
239584,
239586,
239587,
239589,
239590,
239591,
239592,
239596,
239597,
239598,
239599,
239600,
239601,
239602,
239603,
239604,
239605,
239606,
239607,
239608,
239609,
239610,
239611,
239612,
239613,
239614,
239615,
239616,
239617,
239618,
239619,
239620,
239621,
239622,
239910,
243727,
243728,
243729,
243730,
243731,
243732,
243733,
243734,
243735,
243736,
243738,
243740,
243741,
243742,
243743,
243744,
243745,
243746,
244352,
244353,
244354,
244355,
244356,
244357,
244358,
244359,
244360,
244363,
244365,
244367,
244369,
244370,
244372,
244374,
244375,
244376,
244377,
244378,
244379,
244423,
244424,
244425,
244426,
244427,
244428,
244429,
244430,
244431,
244432,
244434,
244435,
244436,
244437,
244438,
305183,
306454,
449788,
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
238300,
369336,
369337,
},
["Evocar Espírito Altaneiro Dócil"] = {
238301,
},
["Test Insignia"] = {
238308,
},
["Mod Scale 100%"] = {
238309,
},
["Evocar Nodo Lucrativo"] = {
238314,
238404,
},
["Remanência Vil"] = {
238316,
238408,
},
["Transformar Altaneiro"] = {
238317,
},
["Tempestade Turbilhante"] = {
238319,
238326,
238327,
238334,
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
1240460,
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
["Ecos Vis"] = {
238416,
238417,
238419,
238420,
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
["7.2 Broken Shore: zto - Drogbar Fists (RKS)"] = {
238426,
},
["Chama do Medo Explosiva"] = {
238429,
238430,
238455,
340796,
342560,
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
["Corcel Iracundo de Enxofre do Senhor do Éter"] = {
238452,
},
["Corcel Iracundo Amaldiçoado do Senhor do Éter"] = {
238454,
},
["Evocar Caveira do Lorde Abissal"] = {
238456,
},
["Evocar Chifre"] = {
238457,
},
["Resíduo de Alma"] = {
238459,
358495,
},
["Runa da Bravura"] = {
238466,
},
["Luz do Tece-sonhos"] = {
238467,
},
["Escamas Vis Endurecidas"] = {
238471,
243184,
},
["Extinguir Vida"] = {
238472,
238475,
},
["Endurecer Escamas Vis"] = {
238473,
},
["CA"] = {
238474,
},
["Escamas Enfraquecidas"] = {
238476,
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
["Ficção Confinante"] = {
238480,
},
["Evocar Corcel Vil"] = {
238481,
},
["Biografia Encantadora"] = {
238483,
238484,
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
["Medolita"] = {
238498,
},
["Golpe da Sombra"] = {
238499,
},
["Chama do Medo Concentrada"] = {
238502,
238505,
},
["Erupção Medonha Concentrada"] = {
238503,
},
["Arcane Dissolve Out"] = {
238504,
255976,
},
["Dissolução da Resistência de Entrada"] = {
238506,
},
["Marcha dos Fenecidos"] = {
238509,
238510,
238511,
238512,
},
["Jogar Caixote Língua de Serpe"] = {
238520,
238522,
},
["Marca da Resistência"] = {
238521,
},
["Farpas Vis"] = {
238523,
238524,
},
["Horse Race Portal Visual"] = {
238525,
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
["Engraxando as Engrenagens"] = {
238534,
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
238546,
},
["Recomposição Demoníaca"] = {
238543,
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
["Cerva Selvagem"] = {
238550,
},
["Banquete dos Caçadores"] = {
238551,
},
["Tacar Osso"] = {
238552,
238553,
},
["Evocar Águia de Guerra da Intro"] = {
238554,
},
["Runa Vantus: Tumba de Sargeras"] = {
238555,
238577,
238578,
238579,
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
["Bílis Negra"] = {
238563,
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
251626,
253613,
},
["Barganha Negra"] = {
238591,
267407,
267409,
273405,
273406,
442184,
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
["Maldição dos Vermes"] = {
238626,
238628,
238629,
},
["Doug Test - new Spell"] = {
238631,
},
["Doug test - new spell for visuals"] = {
238632,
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
["Saque IAQ"] = {
238640,
},
["Ping Ryanna"] = {
238644,
},
["Urro Selvagem"] = {
238657,
241758,
},
["Espírito Selvagem"] = {
238658,
328520,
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
428816,
428907,
428915,
428918,
},
["Sátira Sufocante"] = {
238678,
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
238691,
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
["Indumentária: Armadura de Tramavil do Gladiador Cataclísmico"] = {
238704,
},
["Indumentária: Armadura de Cetim do Gladiador Cataclísmico"] = {
238706,
},
["Indumentária: Armadura de Seda do Gladiador Cataclísmico"] = {
238708,
},
["Indumentária: Armadura de Couro do Gladiador Cataclísmico"] = {
238710,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Cataclísmico"] = {
238712,
},
["Indumentária: Armadura Encadeada do Gladiador Cataclísmico"] = {
238714,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Cataclísmico"] = {
238716,
},
["Indumentária: Conjunto em Escamas do Gladiador Cataclísmico"] = {
238718,
},
["Indumentária: Conjunto de Medoplaca do Gladiador Cataclísmico"] = {
238720,
},
["Indumentária: Conjunto de Placa do Gladiador Cataclísmico"] = {
238722,
},
["Indumentária: Armadura de Tramavil do Gladiador Cataclísmico de Elite"] = {
238724,
},
["Indumentária: Armadura de Cetim do Gladiador Cataclísmico de Elite"] = {
238726,
},
["Indumentária: Armadura de Seda do Gladiador Cataclísmico de Elite"] = {
238728,
},
["Indumentária: Armadura de Couro do Gladiador Cataclísmico de Elite"] = {
238730,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Cataclísmico de Elite"] = {
238732,
},
["Indumentária: Armadura Encadeada do Gladiador Cataclísmico de Elite"] = {
238734,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Cataclísmico de Elite"] = {
238736,
},
["Indumentária: Conjunto em Escamas do Gladiador Cataclísmico de Elite"] = {
238738,
},
["Indumentária: Conjunto de Medoplaca do Gladiador Cataclísmico de Elite"] = {
238740,
},
["Indumentária: Conjunto de Placa do Gladiador Cataclísmico de Elite"] = {
238742,
},
["Indumentária: Armadura de Tramavil do Gladiador Inclemente"] = {
238744,
},
["Indumentária: Armadura de Cetim do Gladiador Inclemente"] = {
238746,
},
["Indumentária: Armadura de Seda do Gladiador Inclemente"] = {
238748,
},
["Indumentária: Armadura de Couro do Gladiador Inclemente"] = {
238750,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Inclemente"] = {
238752,
},
["Indumentária: Armadura Encadeada do Gladiador Inclemente"] = {
238754,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Inclemente"] = {
238756,
},
["Indumentária: Conjunto em Escamas do Gladiador Inclemente"] = {
238758,
},
["Indumentária: Conjunto de Medoplaca do Gladiador Inclemente"] = {
238760,
},
["Indumentária: Conjunto de Placa do Gladiador Inclemente"] = {
238762,
},
["Indumentária: Armadura de Tramavil do Gladiador Inclemente de Elite"] = {
238764,
},
["Indumentária: Armadura de Cetim do Gladiador Inclemente de Elite"] = {
238766,
},
["Indumentária: Armadura de Seda do Gladiador Inclemente de Elite"] = {
238768,
},
["Indumentária: Armadura de Couro do Gladiador Inclemente de Elite"] = {
238770,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Inclemente de Elite"] = {
238772,
},
["Indumentária: Armadura Encadeada do Gladiador Inclemente de Elite"] = {
238774,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Inclemente de Elite"] = {
238776,
},
["Indumentária: Conjunto em Escamas do Gladiador Inclemente de Elite"] = {
238778,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Brutal"] = {
238948,
},
["Indumentária: Conjunto de Medoplaca do Gladiador Inclemente de Elite"] = {
238780,
},
["Indumentária: Conjunto de Placa do Gladiador Inclemente de Elite"] = {
238782,
},
["Indumentária: Armadura de Tramavil do Gladiador Cruel"] = {
238784,
},
["Indumentária: Armadura de Cetim do Gladiador Cruel"] = {
238786,
},
["Indumentária: Armadura de Seda do Gladiador Cruel"] = {
238788,
},
["Indumentária: Armadura de Couro do Gladiador Cruel"] = {
238790,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Cruel"] = {
238792,
},
["Indumentária: Armadura Encadeada do Gladiador Cruel"] = {
238794,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Cruel"] = {
238796,
},
["Indumentária: Conjunto em Escamas do Gladiador Cruel"] = {
238798,
},
["Indumentária: Conjunto de Medoplaca do Gladiador Cruel"] = {
238800,
},
["Indumentária: Conjunto de Placa do Gladiador Cruel"] = {
238802,
},
["Indumentária: Armadura de Tramavil do Gladiador Sedento de Sangue"] = {
238804,
},
["Indumentária: Armadura de Cetim do Gladiador Sedento de Sangue"] = {
238806,
},
["Indumentária: Armadura de Seda do Gladiador Sedento de Sangue"] = {
238808,
},
["Indumentária: Armadura de Couro do Gladiador Sedento de Sangue"] = {
238810,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Sedento de Sangue"] = {
238812,
},
["Indumentária: Armadura Encadeada do Gladiador Sedento de Sangue"] = {
238814,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Sedento de Sangue"] = {
238816,
},
["Indumentária: Conjunto em Escamas do Gladiador Sedento de Sangue"] = {
238818,
},
["Indumentária: Conjunto de Medoplaca do Gladiador Sedento de Sangue"] = {
238820,
},
["Indumentária: Conjunto de Placa do Gladiador Sedento de Sangue"] = {
238822,
},
["Indumentária: Armadura de Tramavil do Gladiador Colérico"] = {
238824,
},
["Indumentária: Armadura de Cetim do Gladiador Colérico"] = {
238826,
},
["Indumentária: Armadura de Seda do Gladiador Colérico"] = {
238828,
},
["Indumentária: Armadura de Couro do Gladiador Colérico"] = {
238830,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Colérico"] = {
238832,
},
["Indumentária: Armadura Encadeada do Gladiador Colérico"] = {
238834,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Colérico"] = {
238836,
},
["Indumentária: Armadura em Escamas do Gladiador Colérico"] = {
238838,
},
["Indumentária: Armadura de Medoplaca do Gladiador Colérico"] = {
238840,
},
["Indumentária: Armadura de Placa do Gladiador Colérico"] = {
238842,
},
["Indumentária: Armadura de Tramavil do Gladiador Implacável"] = {
238844,
},
["Indumentária: Armadura de Cetim do Gladiador Implacável"] = {
238846,
},
["Indumentária: Armadura de Seda do Gladiador Implacável"] = {
238848,
},
["Indumentária: Armadura de Couro do Gladiador Implacável"] = {
238850,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Implacável"] = {
238852,
},
["Indumentária: Armadura Encadeada do Gladiador Implacável"] = {
238854,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Implacável"] = {
238856,
},
["Indumentária: Armadura em Escamas do Gladiador Implacável"] = {
238858,
},
["Indumentária: Armadura de Medoplaca do Gladiador Implacável"] = {
238860,
},
["Indumentária: Armadura de Placa do Gladiador Implacável"] = {
238862,
},
["Indumentária: Armadura de Tramavil do Gladiador Furioso"] = {
238864,
},
["Indumentária: Armadura de Cetim do Gladiador Furioso"] = {
238866,
},
["Indumentária: Armadura de Seda do Gladiador Furioso"] = {
238868,
},
["Indumentária: Armadura de Couro do Gladiador Furioso"] = {
238870,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Furioso"] = {
238872,
},
["Indumentária: Armadura Encadeada do Gladiador Furioso"] = {
238874,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Furioso"] = {
238876,
},
["Indumentária: Armadura em Escamas do Gladiador Furioso"] = {
238878,
},
["Indumentária: Armadura de Medoplaca do Gladiador Furioso"] = {
238880,
},
["Indumentária: Armadura de Placa do Gladiador Furioso"] = {
238882,
},
["Indumentária: Armadura de Tramavil do Gladiador Mortal"] = {
238884,
},
["Indumentária: Armadura de Cetim do Gladiador Mortal"] = {
238886,
},
["Indumentária: Armadura de Seda do Gladiador Mortal"] = {
238888,
},
["Indumentária: Armadura de Couro do Gladiador Mortal"] = {
238890,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Mortal"] = {
238892,
},
["Indumentária: Armadura Encadeada do Gladiador Mortal"] = {
238894,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Mortal"] = {
238896,
},
["Indumentária: Armadura em Escamas do Gladiador Mortal"] = {
238898,
},
["Indumentária: Armadura de Medoplaca do Gladiador Mortal"] = {
238900,
},
["Indumentária: Armadura de Placa do Gladiador Mortal"] = {
238902,
},
["Indumentária: Armadura de Tramavil do Gladiador Odioso"] = {
238904,
},
["Indumentária: Armadura de Cetim do Gladiador Odioso"] = {
238906,
},
["Indumentária: Armadura de Seda do Gladiador Odioso"] = {
238908,
},
["Indumentária: Armadura de Couro do Gladiador Odioso"] = {
238910,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Odioso"] = {
238912,
},
["Indumentária: Armadura Encadeada do Gladiador Odioso"] = {
238914,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Odioso"] = {
238916,
},
["Indumentária: Armadura em Escamas do Gladiador Odioso"] = {
238918,
},
["Indumentária: Armadura de Medoplaca do Gladiador Odioso"] = {
238920,
},
["Indumentária: Armadura de Placa do Gladiador Odioso"] = {
238922,
},
["Indumentária: Armadura de Tramavil do Gladiador Selvagem"] = {
238924,
},
["Indumentária: Armadura de Cetim do Gladiador Selvagem"] = {
238926,
},
["Indumentária: Armadura de Seda do Gladiador Selvagem"] = {
238928,
},
["Indumentária: Armadura de Couro do Gladiador Selvagem"] = {
238930,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Selvagem"] = {
238932,
},
["Indumentária: Armadura Encadeada do Gladiador Selvagem"] = {
238934,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Selvagem"] = {
238936,
},
["Indumentária: Armadura em Escamas do Gladiador Selvagem"] = {
238938,
},
["Indumentária: Armadura de Medoplaca do Gladiador Selvagem"] = {
238940,
},
["Indumentária: Armadura de Placa do Gladiador Selvagem"] = {
238942,
},
["Indumentária: Armadura de Tramavil do Gladiador Brutal"] = {
238944,
},
["Indumentária: Armadura de Cetim do Gladiador Brutal"] = {
238945,
},
["Indumentária: Armadura de Seda do Gladiador Brutal"] = {
238946,
},
["Indumentária: Armadura de Couro do Gladiador Brutal"] = {
238947,
},
["Indumentária: Armadura Encadeada do Gladiador Brutal"] = {
238949,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Brutal"] = {
238950,
},
["Indumentária: Armadura em Escamas do Gladiador Brutal"] = {
238951,
},
["Indumentária: Armadura de Medoplaca do Gladiador Brutal"] = {
238952,
},
["Indumentária: Armadura de Placa do Gladiador Brutal"] = {
238953,
},
["Indumentária: Armadura de Tramavil do Gladiador Vingativo"] = {
238954,
},
["Indumentária: Armadura de Cetim do Gladiador Vingativo"] = {
238955,
},
["Indumentária: Armadura de Seda do Gladiador Vingativo"] = {
238956,
},
["Indumentária: Armadura de Couro do Gladiador Vingativo"] = {
238957,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Vingativo"] = {
238958,
},
["Indumentária: Armadura Encadeada do Gladiador Vingativo"] = {
238959,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Vingativo"] = {
238960,
},
["Indumentária: Armadura em Escamas do Gladiador Vingativo"] = {
238961,
},
["Indumentária: Armadura de Medoplaca do Gladiador Vingativo"] = {
238962,
},
["Indumentária: Armadura de Placa do Gladiador Vingativo"] = {
238963,
},
["Indumentária: Armadura de Tramavil do Gladiador Impiedoso"] = {
238964,
},
["Indumentária: Armadura de Cetim do Gladiador Impiedoso"] = {
238965,
},
["Indumentária: Armadura de Seda do Gladiador Impiedoso"] = {
238966,
},
["Indumentária: Armadura de Couro do Gladiador Impiedoso"] = {
238967,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Impiedoso"] = {
238968,
},
["Indumentária: Armadura Encadeada do Gladiador Impiedoso"] = {
238969,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Impiedoso"] = {
238970,
},
["Indumentária: Armadura em Escamas do Gladiador Impiedoso"] = {
238971,
},
["Indumentária: Armadura de Medoplaca do Gladiador Impiedoso"] = {
238972,
},
["Indumentária: Armadura de Placa do Gladiador Impiedoso"] = {
238973,
},
["Indumentária: Armadura de Tramavil do Gladiador"] = {
238974,
},
["Indumentária: Armadura de Cetim do Gladiador"] = {
238975,
},
["Indumentária: Armadura de Seda do Gladiador"] = {
238976,
},
["Indumentária: Armadura de Couro do Gladiador"] = {
238977,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador"] = {
238978,
},
["Indumentária: Armadura Encadeada do Gladiador"] = {
238979,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador"] = {
238980,
},
["Indumentária: Armadura em Escamas do Gladiador"] = {
238981,
},
["Indumentária: Armadura de Medoplaca do Gladiador"] = {
238982,
},
["Indumentária: Armadura de Placa do Gladiador"] = {
238983,
},
["Bolsos Poeirentos"] = {
238986,
},
["Players In Instance Check"] = {
238987,
},
["Espinhos Farpados"] = {
238990,
238991,
},
["Raiva Vraikal"] = {
238992,
},
["Death FX"] = {
238993,
},
["Fogovil Fenecedor"] = {
238994,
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
239006,
239007,
239014,
239015,
288572,
312855,
343090,
364447,
409126,
1249584,
1249585,
1267201,
1268666,
1295191,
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
239013,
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
["Arsenal: Armas do Gladiador"] = {
239038,
},
["Arsenal: Armas do Gladiador Impiedoso"] = {
239039,
},
["Arsenal: Armas do Gladiador Vingativo"] = {
239040,
},
["Arsenal: Armas do Gladiador Brutal"] = {
239041,
},
["Concordância da Queda da Legião"] = {
239042,
242583,
242584,
242586,
243096,
},
["Arsenal: Armas do Gladiador Selvagem"] = {
239043,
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
["Crolusco de Obsidiana"] = {
239049,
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
239069,
239071,
248801,
},
["Lasan, Mayla & Commander Stage 9 Eliminate Conversation"] = {
239073,
},
["Conduíte da Sombra"] = {
239084,
239085,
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
["Arremessar Tomo Arcano"] = {
239101,
239113,
240429,
242836,
242837,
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
239135,
239136,
239144,
},
["Vilessência"] = {
239137,
},
["Aprimoramento de Vilessência"] = {
239138,
239139,
239140,
239141,
},
["Livro do Inverno Eterno"] = {
239145,
239156,
242838,
},
["Arremessar Tomo Gélido"] = {
239146,
240380,
240384,
242839,
},
["Retorno de Tessália ao Santuário"] = {
239148,
239241,
},
["Fragmentação Espontânea"] = {
239153,
239158,
239159,
241697,
241728,
},
["Apertão Gravitacional"] = {
239154,
239155,
},
["Dissolução Vil de Saída"] = {
239160,
1242968,
},
["Tomo do Silêncio Perpétuo"] = {
239161,
239162,
240556,
242840,
},
["Arremessar Tomo do Silêncio"] = {
239163,
240554,
242841,
},
["Escolher Livro"] = {
239165,
},
["\"Avanço da Natureza\" Aceito"] = {
239170,
},
["Vileza Derretida"] = {
239172,
239178,
240249,
240363,
240364,
241556,
241557,
250907,
},
["Aplicar Fase de Combate da Clareira da Lua"] = {
239174,
},
["Extraindo"] = {
239181,
239183,
239195,
251866,
301058,
311512,
311513,
363865,
},
["Cosmetic Fire Patch Visual"] = {
239182,
},
["Descosturando"] = {
239184,
239186,
},
["Tingindo"] = {
239185,
},
["Consertando"] = {
239187,
239189,
250209,
258877,
272322,
272811,
272813,
279604,
286562,
287523,
289067,
289068,
289069,
289070,
291491,
293702,
313599,
314204,
317723,
320080,
323768,
333306,
333690,
359362,
392129,
398284,
404322,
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
459302,
459305,
459308,
459309,
459310,
472378,
473148,
1241817,
1268929,
1271768,
},
["Polindo"] = {
239188,
258630,
},
["Desmontando"] = {
239190,
239194,
},
["Forjaria de Martelos"] = {
239191,
239192,
239193,
},
["Untando"] = {
239196,
468258,
},
["Costurando"] = {
239197,
},
["End Scene"] = {
239198,
239200,
},
["Escuridão Duradoura"] = {
239212,
420588,
442577,
442580,
442581,
457056,
457273,
1280075,
},
["Combustão Vil"] = {
239213,
},
["Olhar Ofuscante"] = {
239215,
239217,
239232,
},
["Teleporte Para Caverna Secretíssima"] = {
239218,
},
["Teleporte Para Fora da Caverna Secretíssima"] = {
239219,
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
239235,
239236,
239237,
239238,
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
["Fogo da Lua"] = {
239264,
},
["Tempestade Peçonhenta"] = {
239265,
239266,
239268,
239269,
1309418,
},
["Detonação Flamejante"] = {
239267,
394558,
394619,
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
["Torrente Estrondosa"] = {
239277,
239279,
},
["Teias Viscosas"] = {
239278,
239281,
},
["Arremessar Glóbulo"] = {
239284,
239286,
},
["Camadas Ardentes"] = {
239288,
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
["Soco Ensopante"] = {
239310,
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
["Banir Pesadelos"] = {
239334,
},
["Ice Lance"] = {
239335,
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
["Estouro Angustiado"] = {
239358,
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
239362,
239369,
239375,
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
["Dor da Culpa"] = {
239401,
},
["Vórtice Aguilhoante"] = {
239402,
239405,
239406,
240919,
240920,
240922,
242482,
},
["Ondulação Curativa"] = {
239404,
239455,
239456,
239909,
},
["Celumbra, a Dicotomia da Noite"] = {
239412,
},
["Refúgio Eterno da Sentinela"] = {
239413,
241331,
241846,
},
["Poleiro da Vigilância"] = {
239414,
241332,
242066,
},
["Coragem Incessante de Rethu"] = {
239415,
241330,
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
239439,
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
239595,
239640,
239641,
239896,
},
["Borrasca Congelante"] = {
239451,
239452,
239527,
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
["Conjurar Guia de Visão"] = {
239466,
},
["Ciclone da Tempestade de Areia - Aleatório"] = {
239467,
},
["Aura de Idioma"] = {
239470,
},
["Rohash Kill Credit"] = {
239472,
},
["Libertar Seu Espírito"] = {
239475,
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
["Erupção Caótica"] = {
239486,
241004,
241005,
245017,
},
["Lobo Comendo"] = {
239490,
257295,
},
["Scenario Quest Available"] = {
239493,
},
["Presa Pestilenta"] = {
239504,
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
["Chamar Infernal"] = {
239546,
414748,
},
["Chamar Emissário do Caos"] = {
239547,
},
["Ingredientes Preparados"] = {
239550,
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
["Poça do Gêiser Vil"] = {
239562,
},
["Percepção Demoníaca"] = {
239564,
},
["Death Knight Mount Scenario 1 Exit"] = {
239571,
},
["Encontrar-se com Tessália"] = {
239572,
},
["Globo de Energia Vil"] = {
239574,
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
["Evocar Olho que Tudo Vê"] = {
239623,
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
239757,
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
239657,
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
239666,
256899,
},
["Maldição do Incandescente"] = {
239667,
239670,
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
["Impacto de Nihil"] = {
239746,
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
239761,
239762,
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
["Tanque de Guerra Qiraji Azul"] = {
239766,
},
["Tanque de Guerra Qiraji Vermelho"] = {
239767,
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
["Pulo do Gato Vil"] = {
239780,
239783,
},
["Impacto de Essência"] = {
239781,
},
["Revés Maior"] = {
239782,
},
["Trash Add - Summon Cosmetic"] = {
239784,
},
["Obelisco Demoníaco"] = {
239785,
239852,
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
["Armadura da Jaula da Alma"] = {
239808,
},
["Dissipado"] = {
239809,
},
["Treco Telúrico de Therazane"] = {
239815,
239831,
239832,
},
["Bico Purulento"] = {
239817,
},
["Death Knight Mount Scenario 2"] = {
239820,
},
["Impacto Rúnico Profanado"] = {
239821,
239836,
},
["Asas de Morcevil Esfarrapadas"] = {
239826,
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
["Esfera Fulminante"] = {
239871,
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
242670,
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
239905,
242065,
},
["Granadas de Cerva Tempestuosa"] = {
239906,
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
["Foco"] = {
239920,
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
["Queimadura Corruptiva"] = {
239940,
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
["Potencialização da Cerveja Vil"] = {
239959,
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
["Recarga da Campanha"] = {
239972,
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
240000,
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
["Uivo do Além"] = {
240009,
},
["Banindo"] = {
240010,
},
["Broken Shore - Cosmetic - Army of the Dead - 2 - Periodic Effect"] = {
240011,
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
["Counterspell"] = {
240029,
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
["Insígnia da Queda da Legião"] = {
240039,
1249740,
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
["Seta Meridiana"] = {
240050,
},
["7.2 PVP Weekly Quest - Bonus Roll Loot - Arena (10v10)"] = {
240051,
},
["7.2 PVP Weekly Quest - Bonus Roll Prompt - Arena (10v10)"] = {
240052,
},
["Açoitadeira Fulminante"] = {
240054,
},
["Ligar Luz Dourada"] = {
240055,
},
["Secreção Suculenta"] = {
240061,
240063,
240065,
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
["Ice Barrier"] = {
240074,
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
["Blink"] = {
240081,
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
240094,
241430,
},
["Maldição Calcinante"] = {
240100,
},
["Cansaço"] = {
240102,
},
["Saraivada Pestilenta"] = {
240110,
240115,
369135,
369158,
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
["Portal da Dominação"] = {
240123,
},
["Reação de Antaen"] = {
240124,
},
["Seguidor Entra no Grupo"] = {
240128,
},
["Hypothermia"] = {
240132,
},
["Ice Block"] = {
240133,
},
["Poeira"] = {
240139,
240140,
240141,
246032,
249989,
},
["Magni Conversation"] = {
240143,
240289,
240291,
240292,
240557,
243522,
},
["Naco"] = {
240144,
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
["Entrar no Cenário da Costa Partida"] = {
240156,
},
["Smite"] = {
240159,
},
["Holy Fire"] = {
240160,
},
["Transferência Imperceptível ao Cenário da Costa Partida"] = {
240161,
240189,
},
["Transferência de Aquecimento ao Cenário da Costa Partida"] = {
240162,
},
["Flash Heal"] = {
240163,
},
["Renew"] = {
240164,
},
["Curando Ferimentos"] = {
240165,
325222,
342600,
},
["Purify"] = {
240166,
},
["Prayer of Healing"] = {
240167,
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
["Evocar Espalhador Vil"] = {
240194,
240195,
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
["Saraivada Vil"] = {
240205,
240206,
240208,
251408,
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
["Criar Pelego Tocado por Fogo-fátuo"] = {
240220,
},
["Something's Fishy (HIDDEN)"] = {
240223,
},
["Usar Casa do Hrul"] = {
240234,
},
["Fúria Cegante"] = {
240236,
},
["Play Scene: Village Intro"] = {
240239,
},
["Blinding Rage - Light Fog"] = {
240241,
},
["Blinding Rage - Medium Fog"] = {
240242,
},
["Blinding Rage - Heavy Fog"] = {
240243,
},
["Transformar: Dragão Vermelho"] = {
240244,
},
["Visual da Proteção de Aegwynn"] = {
240255,
},
["Capturar Coruja"] = {
240257,
},
["Incinerar Ferimentos"] = {
240259,
},
["Santuário Infiltrado - Conversa"] = {
240260,
},
["Cosmetic Water Entrance"] = {
240261,
},
["Evocar Súcubo Vil"] = {
240263,
},
["Evocar Súcubo das Sombras"] = {
240266,
},
["Iceburg Scene Kill Credit"] = {
240267,
},
["Orbe da Sedutora Vil"] = {
240268,
},
["Grimório do Súcubo das Sombras"] = {
240271,
240272,
},
["Módulo do Apocalipse"] = {
240277,
244152,
253300,
258007,
258206,
258207,
},
["Espírito do Pai das Corujas Capturado"] = {
240284,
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
240295,
245857,
245858,
245859,
245861,
1253950,
1253953,
1255208,
1255335,
1255348,
1257701,
1257721,
1257722,
1257736,
1257745,
1278803,
1278866,
1278878,
},
["Stormheim 03 - Update"] = {
240296,
},
["Portal da Dominação Maior"] = {
240297,
},
["Evocar Than'otalion"] = {
240298,
},
["Portal da Tempestade de Fogo"] = {
240299,
},
["Portal da Tempestade de Fogo Maior"] = {
240300,
},
["Evocar Skulguloth"] = {
240301,
},
["Portal da Chacina"] = {
240302,
},
["Portal da Chacina Maior"] = {
240303,
},
["Evocar General Xillious"] = {
240304,
},
["Portal da Fera de Guerra"] = {
240305,
},
["Portal da Fera de Guerra Maior"] = {
240306,
},
["Evocar An'thyna"] = {
240307,
},
["Portal da Engenharia"] = {
240308,
},
["Portal da Engenharia Maior"] = {
240309,
},
["Evocar Obliterador Vil"] = {
240310,
},
["Portal do Tormento"] = {
240311,
},
["Portal do Tormento Maior"] = {
240312,
},
["Evocar Illisthyndria"] = {
240313,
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
["Punhalada Vil"] = {
240323,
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
["Criar Martelo dos Heróis Esquecidos"] = {
240353,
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
["Criar Escama Guardiã Primeva"] = {
240386,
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
["Cosmetic - Vision Orb State"] = {
240392,
},
["Escort Trigger 01"] = {
240399,
},
["Núcleo Podre"] = {
240400,
240401,
240403,
240404,
},
["Faiscante"] = {
240402,
245987,
},
["Generic Retrigger"] = {
240405,
},
["Escort Trigger 02"] = {
240409,
},
["AI Gulch"] = {
240424,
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
240439,
242942,
242944,
243107,
1266486,
},
["Alertar Jogadores de Mais Murlocs Chegando"] = {
240440,
},
["Magni Cosmetic"] = {
240441,
240442,
},
["Explosivos"] = {
240444,
243110,
243175,
243180,
341671,
},
["Seta d'Água Profanada"] = {
240451,
},
["Pronto para voar até a nave da Legião"] = {
240452,
240610,
},
["Barril Salobro"] = {
240453,
240454,
},
["Uivo Assombroso"] = {
240460,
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
["Vômito de Diabretes"] = {
240468,
},
["Teach Taxi Node: Vindicaar"] = {
240469,
},
["Explosovo"] = {
240472,
240473,
240490,
240519,
243660,
300308,
1268802,
1268961,
1270611,
1286972,
1290432,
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
["Identificar Lendário"] = {
240485,
240487,
240508,
240509,
240510,
240511,
240512,
240513,
240514,
240515,
240516,
240518,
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
["Caverlodo Grudento"] = {
240498,
},
["Ping Passing Villagers - 3"] = {
240500,
},
["Colocar Bomba"] = {
240502,
240697,
},
["AI Gulch Start"] = {
240504,
},
["AI Gulch Stop"] = {
240505,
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
241606,
328214,
328217,
330723,
336161,
336162,
336396,
336444,
341662,
341663,
351734,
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
240532,
},
["Feixe Extremo"] = {
240533,
},
["Generic - Spawn Alpha (70%)"] = {
240534,
},
["Mrrgrlrgr Agressivo"] = {
240540,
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
240574,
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
["Abraço das Marés"] = {
240599,
240604,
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
["Matriz Maculada"] = {
240623,
240631,
240675,
240746,
240748,
240758,
240760,
},
["Expulsão da Ira"] = {
240624,
},
["Bênção de Rezan"] = {
240625,
271726,
},
["Glóbulo"] = {
240626,
},
["Brute Stomp"] = {
240627,
},
["Brute Shout"] = {
240632,
},
["Chuva de Vileza"] = {
240637,
240642,
240652,
248326,
248329,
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
240690,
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
240696,
240702,
240703,
240799,
406151,
406152,
406153,
406322,
406851,
408857,
},
["Bird Summoned Khadgar Conversation"] = {
240699,
},
["Teleporter Activation Sequence"] = {
240708,
},
["Sorte-sim do Fu Tum"] = {
240713,
},
["Torso dos Antecedentes"] = {
240716,
},
["Luvas dos Antecedentes"] = {
240717,
},
["Elmo dos Antecedentes"] = {
240718,
},
["Perneiras dos Antecedentes"] = {
240719,
},
["Omoplatas dos Antecedentes"] = {
240720,
},
["Manto dos Antecedentes"] = {
240721,
},
["Alertar Jogadores de Murlocs Chegando"] = {
240724,
},
["Imunidade ao Estouro Aquoso"] = {
240726,
},
["Totem da Fúria Tectônica de Norgabbon"] = {
240729,
},
["Bomba de Polimorfia"] = {
240735,
240737,
418585,
418589,
418591,
418614,
418717,
418720,
418740,
418757,
421541,
425410,
427258,
427259,
427262,
429121,
429123,
},
["Mão de Arax'ath"] = {
240736,
240750,
240751,
240752,
240753,
},
["Dissolução de Saída de Mephistroph"] = {
240738,
241909,
243384,
},
["Fúria Tectônica"] = {
240739,
240740,
240755,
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
240764,
240767,
240769,
240829,
240830,
240831,
},
["Alertar Jogadores de Nagas Chegando"] = {
240765,
},
["Magia Dissonante"] = {
240766,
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
["Ban-Fu, Filhote de Ban-Lu"] = {
240794,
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
["Cocuruto de Demônio"] = {
240801,
},
["Totem Flutuante"] = {
240802,
},
["Elmo de Madeira Entalhado"] = {
240803,
},
["Réplica de Gôndola"] = {
240804,
},
["Stage 5 - Illidan's Arrival"] = {
240805,
},
["Face da Floresta"] = {
240806,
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
["Açoite da Insanidade"] = {
240843,
344838,
},
["Ping do Comerciante Troll"] = {
240844,
},
["See Troll Trader"] = {
240845,
},
["Muro da Ruína"] = {
240846,
240847,
240848,
240849,
241298,
241299,
241300,
241301,
},
["Borrifos"] = {
240850,
},
["Área de Destruição da Sentinax"] = {
240852,
240865,
},
["Mestre Bu"] = {
240853,
},
["Aplicador de Mangual"] = {
240856,
240863,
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
252925,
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
240890,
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
["Desperte!"] = {
240897,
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
["Nevoeiro Vil"] = {
240907,
},
["Impacto de Armagedom"] = {
240908,
},
["Salva de Armagedom"] = {
240911,
240912,
240915,
240916,
},
["Montaria da Sujeira de Fantasma Lunar"] = {
240917,
},
["Montaria da Sujeira de Fantasma Umbral"] = {
240918,
},
["Crescimento Vil"] = {
240924,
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
["Corte Ardente"] = {
240935,
},
["Sangrataque"] = {
240936,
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
240966,
},
["Telectroporte"] = {
240967,
240969,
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
["Teleporte: Catedral da Noite Eterna"] = {
240988,
},
["Altamente Fortalecido"] = {
240989,
},
["Teleporte: Tumba de Sargeras"] = {
240991,
},
["Teleporte: Harjatan, o Mandrião"] = {
240992,
},
["Teleporte: Senhora Sassz'ine"] = {
240993,
},
["Teleporte: Irmãs da Lua"] = {
240994,
},
["Teleporte: O Anfitrião Desolado"] = {
240995,
},
["Teleporte: Inquisição Demoníaca"] = {
240996,
},
["Teleporte: Donzela da Vigilância"] = {
240997,
},
["Teleporte: Avatar Caído"] = {
240998,
},
["Teleporte: Kil'jaeden"] = {
240999,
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
241015,
243389,
243390,
253235,
253236,
253509,
253510,
319277,
319282,
404747,
404748,
404750,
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
241032,
},
["Vibração do Passeio de Carrossel - Parar"] = {
241035,
},
["Impacto Lunar"] = {
241043,
},
["Detonação Toroidal"] = {
241044,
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
241057,
241058,
241059,
241060,
},
["Liberar Sha - Evocar Sha"] = {
241063,
},
["Golden Retriever"] = {
241072,
},
["Orbe de Voo do Velen"] = {
241078,
},
["Cria do Fosso"] = {
241081,
},
["Disco de Voo do Hadggar"] = {
241084,
},
["Tormento Vil"] = {
241087,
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
["Presa Vil"] = {
241106,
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
241169,
416040,
416048,
416056,
424065,
424076,
426763,
426936,
429260,
},
["Bomba Lunar"] = {
241170,
241171,
241172,
},
["Cutilada Umbral"] = {
241173,
},
["Salto Astral"] = {
241174,
},
["Ferimento Astral"] = {
241175,
},
["Cutilada Enorme"] = {
241179,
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
241191,
},
["Poder da Harmonia Telúrica"] = {
241202,
},
["Força da Harmonia Telúrica"] = {
241203,
},
["Graça de Eluna"] = {
241204,
241206,
443046,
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
["Disparo Astral"] = {
241213,
},
["Orbe Estático"] = {
241215,
265482,
265493,
265495,
286833,
286838,
303375,
},
["Play Scene: Exodar Arrives"] = {
241217,
},
["Área Estática"] = {
241220,
},
["Impacto Vil Potencializado"] = {
241233,
241242,
241244,
241250,
241255,
241256,
},
["Disparo Escurecedor"] = {
241234,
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
["Dedo Gélido Amedrontador"] = {
241254,
241258,
},
["Degradação da Colheita Negra"] = {
241257,
},
["Névoa Duradoura"] = {
241259,
241261,
},
["Bônus de Alistamento"] = {
241260,
},
["Rajada Eletrocutante"] = {
241263,
241265,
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
["Grito dos Condenados"] = {
241275,
363179,
},
["Campeão: O Grande Akazamzarak"] = {
241277,
},
["Cisalma"] = {
241280,
},
["Poça Cheia de Névoa"] = {
241281,
241286,
},
["Silenciar Akazamzarak"] = {
241282,
241493,
},
["Ouvir Akazamzarak"] = {
241283,
},
["Poças Cheias de Névoa"] = {
241289,
},
["Jorro Vil"] = {
241294,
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
241312,
},
["Colisão da Alma"] = {
241310,
},
["Salva de Correntes Espirituais"] = {
241311,
},
["Cosmético - Queimadura Ácida"] = {
241314,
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
241334,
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
246182,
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
241343,
241344,
260641,
267997,
316254,
316257,
320593,
320651,
320673,
320676,
326746,
326747,
326748,
326749,
426574,
426576,
1213376,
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
["Maldição da Exaustão em Massa"] = {
241354,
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
308310,
},
["Hammer Placed VO"] = {
241365,
241366,
},
["Golpe Angustiante"] = {
241367,
241385,
360284,
360287,
360288,
362711,
366629,
366631,
366632,
},
["Tears Placed VO"] = {
241368,
241370,
},
["Tidestone Placed VO"] = {
241372,
241373,
},
["Barreira Luminescente"] = {
241374,
241379,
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
["Pedregulho de Escória"] = {
241390,
},
["Frozen"] = {
241392,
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
["7.2 Broken Shore - Buildings - Command Center - Buff - Follower Token - Tracking Quest"] = {
241421,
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
241454,
243785,
},
["Unstable Nether Portal Activated"] = {
241467,
},
["Matriz de Reconstituição"] = {
241468,
241469,
},
["Pedregulho de Fogovil"] = {
241473,
241475,
241477,
241502,
241523,
243570,
},
["Rachadura Profunda"] = {
241474,
},
["Elemental de Vapor"] = {
241478,
},
["Evocar Elemental de Vapor"] = {
241480,
361083,
361123,
},
["Estouro de Vapor"] = {
241481,
241485,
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
["Drenar Éter"] = {
241495,
},
["Projéteis de Fogovil"] = {
241497,
241498,
241503,
241506,
241507,
241508,
253912,
253914,
},
["Brecha Tempestavil"] = {
241499,
241500,
},
["Fragmento Aderente"] = {
241505,
241510,
},
["Acionar Matriz de Reconstituição"] = {
241512,
},
["Circulando, Circulando!"] = {
241519,
},
["Frenzy Check"] = {
241520,
},
["Reconstituição Lancinante"] = {
241521,
},
["Crystal Spike Check"] = {
241522,
},
["Angústia Explosiva"] = {
241524,
},
["Objective Complete: Lady Katherine's Court"] = {
241525,
},
["Teleporte para Tol Dagor"] = {
241526,
272270,
},
["Arsenal: Armas do Gladiador Cataclísmico"] = {
241527,
},
["Arsenal: Armas do Gladiador Mortal"] = {
241528,
},
["Arsenal: Armas do Gladiador Furioso"] = {
241529,
},
["Arsenal: Armas do Gladiador Odioso"] = {
241530,
},
["Arsenal: Armas do Gladiador Implacável"] = {
241531,
},
["Arsenal: Armas do Gladiador Inclemente"] = {
241532,
},
["Arsenal: Armas do Gladiador Cruel"] = {
241533,
},
["Arsenal: Armas do Gladiador Colérico"] = {
241534,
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
241544,
243388,
253232,
306756,
306758,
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
241567,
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
["Emissão Podre"] = {
241603,
},
["Cosmetic - Velen's Staff"] = {
241605,
},
["Presença Calcinante"] = {
241607,
241609,
247401,
247411,
251800,
251801,
251802,
1258480,
1258481,
1258482,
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
["Energia Pustulenta"] = {
241625,
241626,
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
241638,
241639,
241641,
241642,
242699,
242700,
},
["Mod Scale -40% to -60%"] = {
241643,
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
241663,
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
["Águas Batidas"] = {
241680,
},
["Alturus Credit"] = {
241692,
},
["Proteção da Corte"] = {
241695,
241699,
},
["Início do Evento"] = {
241696,
},
["Expurgar Arcano"] = {
241700,
},
["Alma Sombria Desestabilizada"] = {
241702,
242074,
},
["_JKL - Search Test word1word2"] = {
241707,
},
["Campo da Ira"] = {
241709,
},
["Pedra d'Água"] = {
241710,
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
["Fúria de Jormog"] = {
241719,
},
["Olhar Cego de Illidan"] = {
241721,
},
["PTR Flying Cheat"] = {
241726,
},
["Alma Devastada"] = {
241729,
},
["Lasan & Mayla Stage 5 Escort Conversation pt 2"] = {
241730,
},
["Heroic Trigger Mistress Speaking to Naga"] = {
241736,
},
["Maldição de Gul'dan"] = {
241742,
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
241765,
241770,
241771,
},
["Visão Amaldiçoada"] = {
241768,
279058,
},
["Uivo Sobrenatural"] = {
241772,
},
["Presas Tocadas pela Vileza"] = {
241778,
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
["Cosmetic - Nightmare State"] = {
241782,
245004,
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
["Sombra Sufocante"] = {
241822,
},
["Cena do Console Ativa"] = {
241823,
},
["Orientação de Talanji"] = {
241824,
241827,
242590,
},
["Pisada Atropelante"] = {
241828,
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
["Imundície Malcheirosa"] = {
241837,
241838,
243777,
},
["Geração de Aspirante a Valkira"] = {
241839,
},
["No Palco"] = {
241844,
243100,
243530,
},
["Protocolo de Sedação de Sonhos"] = {
241845,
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
["Evocar Verme Entocado"] = {
241893,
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
["Evocar Alma Sombria"] = {
241901,
},
["Shadowsoul Warning Visual"] = {
241905,
},
["Olho do Kirin Tor"] = {
241910,
241911,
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
["Abraço Amargo"] = {
241924,
},
["Jormog Self Stun"] = {
241925,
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
["Ossos Gelados"] = {
241943,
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
["Usando o Simulador de Invasão da Legião"] = {
241968,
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
["Tocha de Cremação"] = {
241992,
250353,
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
["Nova de Sombra Gélida"] = {
242021,
242023,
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
["Evocar Reflexão Sombria: Erupção"] = {
242032,
},
["Cuspe Cáustico"] = {
242033,
256362,
276945,
276946,
294552,
294553,
308932,
361556,
362851,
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
["Filho de Skória"] = {
242047,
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
242069,
242077,
309817,
309821,
309826,
},
["Forma de Coruja Espiritual"] = {
242070,
242072,
242105,
242110,
},
["Diabretes!"] = {
242071,
242073,
242075,
253692,
253693,
253696,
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
242145,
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
["7.2 Follower Equipment - All - Legendary - Order Hall Resources Artifact Power"] = {
242121,
},
["7.2 Follower Equipment - All - Legendary - Success Chance Bonus vs Hazard"] = {
242122,
},
["7.2 Follower Equipment - All - Legendary - Success Chance Bonus vs Minions"] = {
242123,
},
["7.2 Follower Equipment - All - Legendary - Success Chance Bonus vs Spells"] = {
242124,
},
["7.2 Follower Equipment - All - Legendary - Success Chance Mission Duration"] = {
242125,
},
["7.2 Follower Equipment - All - Legendary - World Quest Gold Artifact Power"] = {
242126,
},
["Cartela de Título"] = {
242127,
},
["7.2 Follower Equipment - All - Legendary - World Quest Gold Order Hall Resources"] = {
242128,
},
["7.2 Follower Equipment - Warrior - Purple - Troop Affinity C"] = {
242131,
},
["7.2 Follower Equipment - Warlock - Purple - Troop Affinity C"] = {
242132,
},
["7.2 Follower Equipment - Shaman - Purple - Troop Affinity C"] = {
242133,
},
["7.2 Follower Equipment - Rogue - Purple - Troop Affinity C"] = {
242134,
},
["7.2 Follower Equipment - Priest - Purple - Troop Affinity C"] = {
242135,
},
["7.2 Follower Equipment - Paladin - Purple - Troop Affinity C"] = {
242136,
},
["7.2 Follower Equipment - Monk - Purple - Troop Affinity C"] = {
242137,
},
["7.2 Follower Equipment - Mage - Purple - Troop Affinity C"] = {
242138,
},
["7.2 Follower Equipment - Hunter - Purple - Troop Affinity C"] = {
242139,
},
["7.2 Follower Equipment - Druid - Purple - Troop Affinity C"] = {
242140,
},
["7.2 Follower Equipment - Demon Hunter - Purple - Troop Affinity C"] = {
242141,
},
["7.2 Follower Equipment - Death Knight - Purple - Troop Affinity C"] = {
242142,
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
["_JKL - Movement Test - Watcher"] = {
242150,
},
["Estouro Cáustico"] = {
242153,
242156,
242157,
242161,
242162,
1318849,
1318850,
1318851,
},
["Afinidade Híbrida"] = {
242155,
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
["Luz Arrebatadora"] = {
242185,
250340,
},
["Atingir Estalactite"] = {
242187,
},
["Cenarius Fel Centrum Conversation"] = {
242198,
},
["Cenarius Taunt Legion Conversation"] = {
242200,
},
["Pele Infernal"] = {
242207,
242209,
},
["Cinzas Infernais"] = {
242215,
242218,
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
["Signo da Versatilidade"] = {
242230,
},
["Item - Druid T20 Balance 2P Bonus"] = {
242231,
},
["Aceleração Astral"] = {
242232,
1299499,
1299500,
1299501,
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
["Presença Mortífera"] = {
242247,
},
["Item - Mage T20 Fire 2P Bonus"] = {
242249,
},
["Item - Mage T20 Fire 4P Bonus"] = {
242250,
},
["Crítico Massivo"] = {
242251,
},
["Item - Mage T20 Frost 2P Bonus"] = {
242252,
},
["Massa Congelada"] = {
242253,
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
["Proteção do Vingador"] = {
242265,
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
["Andarilho das Ruínas Zibelino"] = {
242305,
},
["Caos Incandescente"] = {
242306,
242308,
242309,
},
["Activate Fake Exodar Device"] = {
242310,
},
["Saraivada Salgada"] = {
242311,
242312,
242314,
},
["Item - Druid T20 Restoration 4P Bonus"] = {
242313,
},
["Eflorescência Florescente"] = {
242315,
},
["Cusparada"] = {
242324,
},
["Consciência Pesada"] = {
242325,
242327,
424856,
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
["Portal: Darnassus (Sarah's Test Teleport)"] = {
242365,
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
["Evocar Cuspidor de Bile"] = {
242379,
243167,
},
["Highmountain Scene Visual"] = {
242380,
},
["Ventos Sombrios"] = {
242382,
242388,
271868,
271869,
},
["Cosmetic - Void Shader"] = {
242383,
281446,
},
["Faseamento Sombrio"] = {
242392,
},
["Barreira de Chamas"] = {
242393,
426990,
467655,
467657,
},
["Exaustão do Caos"] = {
242397,
242466,
},
["Marcador de Missão de Briga"] = {
242399,
},
["Indumentária: Conjunto de Medoplaca do Gladiador Execrável de Elite"] = {
242408,
242409,
},
["Indumentária: Armadura de Medoplaca do Gladiador Execrável"] = {
242410,
242411,
},
["Indumentária: Armadura de Pelevil do Gladiador Execrável de Elite"] = {
242412,
242413,
},
["Indumentária: Armadura de Pelevil do Gladiador Execrável"] = {
242414,
242415,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Execrável de Elite"] = {
242416,
242417,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Execrável"] = {
242418,
242419,
},
["Indumentária: Armadura Encadeada do Gladiador Execrável de Elite"] = {
242420,
242421,
},
["Indumentária: Armadura Encadeada do Gladiador Execrável"] = {
242422,
242423,
},
["Indumentária: Armadura de Seda do Gladiador Execrável de Elite"] = {
242424,
242425,
},
["Indumentária: Armadura de Seda do Gladiador Execrável"] = {
242426,
242427,
},
["Indumentária: Armadura de Pele de Ferro do Gladiador Execrável de Elite"] = {
242428,
242429,
},
["Indumentária: Armadura de Pele de Ferro do Gladiador Execrável"] = {
242430,
242431,
},
["Indumentária: Conjunto em Escamas do Gladiador Execrável de Elite"] = {
242432,
242433,
},
["Indumentária: Conjunto em Escamas do Gladiador Execrável"] = {
242434,
242435,
},
["Indumentária: Armadura de Cetim do Gladiador Execrável de Elite"] = {
242436,
242437,
},
["Indumentária: Armadura de Cetim do Gladiador Execrável"] = {
242438,
242439,
},
["Indumentária: Armadura de Couro do Gladiador Execrável de Elite"] = {
242440,
242441,
},
["Indumentária: Armadura de Couro do Gladiador Execrável"] = {
242442,
242443,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Execrável de Elite"] = {
242444,
242445,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Execrável"] = {
242446,
242447,
},
["Indumentária: Armadura de Tramavil do Gladiador Execrável de Elite"] = {
242448,
242449,
},
["Indumentária: Armadura de Tramavil do Gladiador Execrável"] = {
242450,
242451,
},
["Indumentária: Conjunto de Placa do Gladiador Execrável de Elite"] = {
242452,
242453,
},
["Indumentária: Conjunto de Placa do Gladiador Execrável"] = {
242454,
242455,
},
["Expel Shadows Ended Convo"] = {
242456,
},
["Expel Shadows Started Convo 01"] = {
242457,
},
["Abraço Oceânico"] = {
242459,
242460,
242461,
242462,
242463,
242464,
242465,
242467,
242474,
282770,
282777,
282788,
282940,
303301,
},
["Estouro de Carniça"] = {
242470,
242480,
242489,
242540,
},
["Biscoito de Animais"] = {
242473,
},
["Ressudar Sombra"] = {
242475,
242476,
},
["Óleo de Pétala Vil"] = {
242477,
},
["Cabeça Falante de Superchispa"] = {
242483,
242484,
},
["Ataque Envenenante"] = {
242488,
257436,
257437,
},
["Pranto das Almas Perdidas"] = {
242494,
},
["Toxina Incessante"] = {
242497,
},
["Indumentária: Conjunto de Medoplaca do Combatente Execrável"] = {
242498,
242499,
},
["Indumentária: Armadura de Pelevil do Combatente Execrável"] = {
242500,
242501,
},
["Indumentária: Armadura de Couro de Dragão do Combatente Execrável"] = {
242502,
242503,
},
["Indumentária: Armadura Encadeada do Combatente Execrável"] = {
242504,
242505,
},
["Indumentária: Armadura de Seda do Combatente Execrável"] = {
242506,
242507,
},
["Indumentária: Armadura de Pele de Ferro do Combatente Execrável"] = {
242508,
242509,
},
["Indumentária: Armadura em Escamas do Combatente Execrável"] = {
242510,
242511,
},
["Indumentária: Armadura de Cetim do Combatente Execrável"] = {
242512,
242513,
},
["Indumentária: Armadura de Couro do Combatente Execrável"] = {
242514,
242515,
},
["Indumentária: Armadura de Cota Anilhada do Combatente Execrável"] = {
242516,
242517,
},
["Indumentária: Armadura de Tramavil do Combatente Execrável"] = {
242518,
242519,
},
["Indumentária: Armadura de Placa do Combatente Execrável"] = {
242520,
242521,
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
242524,
242525,
246560,
251526,
251531,
270625,
275621,
279897,
279901,
1233592,
1233594,
1233595,
1233596,
1234397,
1234398,
1234399,
1234400,
1234401,
1261118,
},
["Resgatar Filhotes"] = {
242529,
242727,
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
["Combinação do Caos"] = {
242538,
},
["Horde Flag Glow Visual"] = {
242539,
},
["Cálice do Luar"] = {
242541,
},
["Infusão Lunar"] = {
242543,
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
242551,
1215355,
1215360,
1215387,
1215388,
1215708,
},
["Prisão de Sangue"] = {
242552,
},
["Tempestade de Glaives Umbrais"] = {
242553,
242556,
242561,
364271,
},
["Glaives Umbrais Estilhaçantes"] = {
242557,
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
["Mudança Parcial de Mundo"] = {
242569,
},
["Coruja Espectral"] = {
242570,
},
["Seta Espectral"] = {
242571,
255999,
270493,
315076,
318773,
388741,
1295122,
1295125,
},
["Orbe da Imolação"] = {
242574,
242576,
242577,
242578,
},
["Kill Credit - Examine Crystal"] = {
242579,
},
["Diabrete Fujão"] = {
242587,
242588,
242589,
242594,
},
["Espreitador Vil Fujão"] = {
242591,
242592,
242593,
},
["Demônio Fujão"] = {
242595,
252309,
},
["Cabeças Falantes de Arkhaan"] = {
242596,
},
["Drusa Estiletérea"] = {
242598,
242627,
},
["Insígnia da Queda da Legião Maior"] = {
242603,
},
["Vigor Demoníaco"] = {
242611,
242612,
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
["Graça dos Criadores"] = {
242616,
242617,
},
["Baluarte da Graça"] = {
242618,
},
["Matriz Purificadora"] = {
242619,
},
["Mão Que Guia"] = {
242622,
248747,
},
["Maquinações Frutíferas"] = {
242623,
},
["Astúcia do Enganador"] = {
242628,
242629,
242630,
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
["Toque Febril"] = {
242650,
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
["Sujismice"] = {
242666,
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
242689,
255460,
},
["Efusão do Caos"] = {
242691,
242692,
},
["Dissipar Sombras"] = {
242695,
},
["Baforada de Fogo Potencializada"] = {
242698,
},
["Talhamentes"] = {
242704,
243289,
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
242710,
242713,
},
["Labareda Sagrada"] = {
242715,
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
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
