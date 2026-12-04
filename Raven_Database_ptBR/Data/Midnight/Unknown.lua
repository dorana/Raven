local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Word of Recall Other"] = {
4,
},
["Suicídio"] = {
116325,
117455,
},
["Drenar Mana"] = {
14,
},
["Major Heal Self (TEST)"] = {
24,
},
["Atordoar"] = {
131030,
},
["Bind Self (TEST)"] = {
26,
},
["Invisibilidade"] = {
391028,
},
["Investida"] = {
287039,
},
["Polimorfia"] = {
166060,
173613,
181752,
185255,
334111,
360313,
1247629,
1264209,
},
["Banir"] = {
177306,
},
["Forma de Felino"] = {
1276743,
1276807,
},
[""] = {
414785,
230508,
269039,
345199,
},
["Batida"] = {
52063,
},
["Redemoinho"] = {
223153,
1285976,
1285977,
},
["Furtividade"] = {
289748,
},
["Fogo do Inferno"] = {
1316454,
1316455,
1316456,
},
["Lampejo"] = {
150429,
},
["Cura"] = {
120962,
},
["Liquidar"] = {
467059,
},
["Frenesi"] = {
117752,
169504,
1292035,
1310722,
},
["Abrindo"] = {
242078,
287582,
287667,
287670,
287671,
287675,
287676,
287677,
287678,
287679,
287680,
},
["Teleporte"] = {
47754,
115237,
143313,
150542,
211450,
211454,
217272,
226889,
226890,
279101,
280879,
280892,
280893,
288745,
303465,
321979,
322069,
322070,
332379,
333864,
345292,
356475,
356835,
358376,
368885,
369214,
430310,
430313,
430314,
430316,
461381,
1294898,
1297332,
},
["Detonar"] = {
117241,
},
["Explosão"] = {
100626,
100627,
105380,
187545,
},
["Congelamento"] = {
1214015,
},
["Atropelo"] = {
163174,
},
["Medo"] = {
246277,
},
["Estocada"] = {
214666,
},
["Pedra da Alma"] = {
201060,
},
["Disparar Canhão"] = {
111530,
},
["Espancar"] = {
347210,
},
["Rajada de Vento"] = {
76147,
},
["Travado"] = {
303152,
},
["Determinação dos Renegados"] = {
412757,
},
["Chamas"] = {
424110,
},
["Raio"] = {
147804,
},
["Sangue Amaldiçoado"] = {
314206,
},
["Nevasca"] = {
373198,
},
["Emboscar"] = {
271093,
271116,
},
["Fogo Lunar"] = {
428545,
},
["Energizar"] = {
142645,
337889,
369100,
},
["Ler Pergaminho"] = {
1264575,
},
["Impacto Arcano"] = {
231899,
231902,
},
["Portal: Orgrimmar"] = {
345469,
},
["Fixar"] = {
330967,
},
["Poder Arcano"] = {
225055,
},
["Tocha"] = {
281204,
},
["Rajada de Lâminas"] = {
331851,
},
["Fogo Sagrado"] = {
1309090,
},
["Aguilhão de Cristal"] = {
47936,
47941,
47942,
47943,
47947,
},
["Beber Poção de Cura"] = {
129130,
415444,
},
["Alteração de Fase"] = {
1284352,
},
["Bílis Pútrida"] = {
338681,
},
["Forma de Sombra"] = {
284439,
},
["Criar Crânio Ressonante"] = {
17269,
},
["Criar Farinha de Osso"] = {
17270,
},
["Reviver Morto"] = {
257846,
},
["Acender"] = {
285455,
},
["Portal das Sombras"] = {
282718,
297663,
},
["Conflagrar"] = {
120161,
},
["Feitiço de Teste"] = {
242495,
},
["Concentração"] = {
77442,
},
["Tiro Certo"] = {
131024,
},
["Repulsão"] = {
239315,
261481,
},
["Campo de Poeira"] = {
48329,
},
["Portal Demoníaco"] = {
130935,
207944,
210230,
},
["Parar o Tempo"] = {
246058,
},
["Sifão de Sangue"] = {
259195,
259222,
},
["Meteoro"] = {
120194,
120195,
},
["Luz Brilhante"] = {
138811,
},
["Criar Estilhaço de Alma"] = {
24827,
},
["Lança-chamas"] = {
133377,
133618,
417851,
},
["Lançar Foguete"] = {
294011,
294012,
294013,
294014,
},
["Torrente Arcana"] = {
297592,
},
["Deslocar"] = {
1252811,
1253250,
1278019,
1278020,
1278141,
1278142,
1280559,
1280561,
1280603,
1280604,
1280613,
1280614,
1280637,
1280638,
1280643,
1280644,
1280656,
1280657,
1282749,
1282752,
1282754,
1282756,
1284148,
1284156,
1284164,
1284165,
1284166,
1284167,
},
["Consumir"] = {
354890,
},
["Canção da Sirena"] = {
186969,
},
["Fúria Íntegra"] = {
150626,
169368,
},
["Criatura de Pesadelos"] = {
418110,
},
["Impacto do Caos"] = {
433974,
},
["Surto de Poder"] = {
137550,
},
["Puxão Magnético"] = {
120111,
},
["Transformar"] = {
181483,
181698,
181699,
206406,
261830,
},
["Salto"] = {
226923,
},
["Inalar"] = {
122852,
},
["Evocar Elemental das Cinzas"] = {
319419,
},
["Solo Sagrado"] = {
320737,
345059,
345062,
},
["Ciclone"] = {
1327112,
},
["Mergulho"] = {
188556,
188694,
},
["Distorção Espacial"] = {
1281444,
},
["Infusão Vil"] = {
233482,
233994,
233995,
234402,
237733,
240368,
},
["Teleporte para Dalaran"] = {
206277,
},
["Dança de Lâminas"] = {
104995,
194257,
1241260,
},
["Guinchado"] = {
1251461,
},
["Comunhão"] = {
327943,
327944,
327945,
},
["Fúria dos Ventos"] = {
163084,
},
["Consumir Essência"] = {
284891,
},
["Rajada"] = {
420955,
},
["Toque Gélido"] = {
70589,
70591,
},
["Lapso Gravitacional"] = {
241902,
},
["Demolir"] = {
1227756,
},
["Vislumbre das Sombras"] = {
34709,
225649,
422392,
},
["Estrondo"] = {
128053,
},
["Infusão"] = {
332921,
},
["Jorro d'Água"] = {
131548,
},
["Poder da Legião"] = {
221808,
},
["Arremessar Tocha"] = {
142251,
},
["Metamorfose"] = {
138033,
},
["Passo Furtivo"] = {
296264,
},
["Sopro do Caos"] = {
1283430,
},
["Imagem Espelhada"] = {
391033,
},
["Marca da Morte"] = {
433421,
},
["Impulso"] = {
88539,
},
["Giro"] = {
37363,
42563,
},
["Carga Elétrica"] = {
434466,
},
["Ferida Purulenta"] = {
1227025,
},
["Devorar"] = {
38979,
},
["Escudo Espiritual"] = {
130679,
},
["Banimento"] = {
116272,
},
["Descoberto"] = {
1226632,
},
["Raio-corda"] = {
308574,
},
["Guiar Veículo"] = {
137253,
164314,
250616,
250637,
250673,
252149,
253291,
253301,
253312,
253313,
253314,
254301,
254304,
254333,
254334,
254379,
254381,
264320,
264321,
264323,
266204,
270231,
270272,
270273,
272858,
272962,
286660,
305367,
305386,
305389,
307416,
308606,
308607,
308608,
333644,
334764,
365029,
374909,
396462,
396464,
407857,
432281,
443717,
452803,
464176,
1215210,
1223660,
},
["Descarga de Raios"] = {
386031,
},
["Fogo"] = {
454734,
},
["Fuga"] = {
279332,
},
["Raio Vil"] = {
183272,
193739,
},
["Derrubado"] = {
297911,
},
["Rugido Trovejante"] = {
127254,
},
["Poder da Tempestade"] = {
385793,
},
["Pancada"] = {
142996,
},
["Ferido"] = {
168215,
},
["Quest Complete"] = {
206864,
},
["Recentemente Inoculado"] = {
47675,
},
["Pouso do Jogador da Máquina Toupeira"] = {
47676,
},
["Evocar Clone de Telestra (Ígnea)"] = {
47707,
},
["Evocar Clone de Telestra (Arcana)"] = {
47708,
},
["Evocar Clone de Telestra (Gélida)"] = {
47709,
},
["Evocar Clones de Telestra"] = {
47710,
},
["Telestra Reaparece"] = {
47714,
},
["Efeito do Gongo"] = {
47730,
},
["Dança do Cavaleiro da Morte"] = {
47739,
},
["Mundo das Sombras"] = {
47740,
},
["Criatura de Sombra"] = {
47741,
47749,
},
["Fúria de Jin'arrak"] = {
47744,
},
["Aura de Luz do Ferro Negro, Azul"] = {
47759,
},
["Aura de Luz do Ferro Negro, Vermelha"] = {
47760,
},
["Missão da Máter do Cavaleiro Sem Cabeça Aceita"] = {
47768,
},
["Evento da Máter"] = {
47771,
},
["Distinção do Lorde Supremo"] = {
47786,
47787,
},
["Carregar Golem de Guerra"] = {
47799,
},
["Mina Terrestre do Brado Guerreiro"] = {
47839,
},
["Cosmético – Aura de Fantasma Roxa"] = {
47840,
},
["Raio Flagelador"] = {
47850,
},
["PEM"] = {
47911,
},
["Você é um...! (Pai)"] = {
47912,
},
["Montar no Zumbi"] = {
47914,
},
["Criar Zumbi Pestilento"] = {
47915,
},
["Combustível"] = {
47916,
},
["Controle de Tanque de Cerco"] = {
47963,
},
["[DND] Force Response - Salute (0. Aura)"] = {
47934,
},
["Cosmético – Queimadura Ácida"] = {
47946,
},
["Evocar Aguilhão de Cristal"] = {
47954,
47955,
47956,
47957,
57077,
57078,
57080,
57081,
},
["Aguilhões de Cristal"] = {
47958,
57082,
57083,
},
["Soldado Resgatado"] = {
47967,
47968,
},
["Baluarte do Senhor da Guerra"] = {
47975,
},
["Raio de Conversão Flagelador"] = {
47976,
},
["Táxi Hipogrifo para Invergarde"] = {
48013,
},
["Libertar Alma"] = {
1314358,
},
["Destruir Estrutura de Invergarde"] = {
48034,
48035,
},
["Orbe Visual"] = {
48044,
},
["Crédito por Foto de Anão de Ferro"] = {
48047,
},
["Canal do Orbe"] = {
48048,
},
["Você é um...! (Efeitos3)"] = {
48050,
},
["Espírito Esportivo: Participante (Efeito)"] = {
48056,
},
["Espírito Esportivo: Vencedor (Efeito)"] = {
48057,
},
["Colocar Oferenda"] = {
48059,
},
["Aura Esquecida"] = {
48143,
},
["Aumentar Som de Conflagração do Cavaleiro"] = {
48148,
},
["Som de Conflagração do Cavaleiro"] = {
48149,
},
["Espírito Esportivo: Participante"] = {
48163,
},
["Espírito Esportivo: Vencedor"] = {
48164,
},
["Canal de Arugal"] = {
48185,
},
["You're a ...! (Player Test #2 possess me)"] = {
48192,
},
["Jin'arrak Crédito pela Morte"] = {
48194,
},
["Aparição de Açoitadora Esmeralda"] = {
48195,
},
["Pestilento"] = {
48196,
},
["Aura do Curador"] = {
48200,
},
["Canal de Enfurecimento Total de Arugal"] = {
48202,
},
["Kodo Entregue"] = {
48203,
48204,
},
["Esmagar"] = {
48222,
48223,
},
["Pegar Esqueleto"] = {
48285,
},
["Jogar Esqueleto"] = {
48284,
},
["Selecionar Espírito"] = {
48306,
},
["Canalizar Ymiron -> Espírito"] = {
48307,
},
["Visual do Rei Espírito 01"] = {
48308,
},
["Curar Infecção"] = {
48309,
},
["Visual do Rei Espírito 02"] = {
48311,
},
["Visual do Rei Espírito 03"] = {
48312,
},
["Visual do Rei Espírito 04"] = {
48313,
},
["Canalizar Espírito -> Ymiron"] = {
48316,
},
["Casinha"] = {
48321,
48339,
},
["Indisposto"] = {
48323,
53017,
},
["Indisposto II"] = {
48324,
},
["Criar Sementes Âmbar"] = {
48330,
},
["Macaqueando"] = {
48333,
},
["Correntes de Tur"] = {
48334,
48398,
48399,
},
["Casinha II"] = {
48340,
},
["Indisposto III"] = {
48341,
},
["Gemido"] = {
48343,
},
["Aura de Agro do Aldeão de Invergarde Indefeso"] = {
48361,
48362,
},
["Gemidos da Casinha"] = {
48382,
},
["Feridas Infectadas"] = {
354571,
},
["Obliterar"] = {
358640,
},
["Ataque do Robô-foguete"] = {
49058,
},
["Instabilidade Violenta"] = {
49171,
},
["Táxi para o Recanto das Estrelas"] = {
49511,
},
["Propulsão a Foguete"] = {
142005,
142018,
},
["Grifo Táxi para Bastilha da Guarda Oeste"] = {
50028,
},
["Mutação de Licor Etéreo"] = {
50368,
},
["Anúncio do Instrutor de Montaria"] = {
50398,
},
["Efeito do Anúncio do Instrutor de Montaria"] = {
50399,
67109,
67110,
67111,
},
["Pré-visual de Aguilhão de Cristal"] = {
50442,
},
["Cavalgar Wilhelm"] = {
50556,
},
["Dilaceração Selvagem"] = {
50871,
},
["Foguete (Acerta Alvo)"] = {
50892,
},
["Feitiço de Teste do Kyle 2 (Uso Interno)"] = {
51220,
},
["Chamado do Etimidiano"] = {
52081,
},
["Elementos Dominados"] = {
52290,
},
["Defender"] = {
415971,
415975,
},
["Rugido Selvagem"] = {
52610,
62071,
},
["Poder Rúnico"] = {
138214,
195191,
},
["Deslocamento Temporal"] = {
296644,
},
["Boneca Vodu"] = {
122151,
},
["Aterrorizado"] = {
290022,
},
["Interrogatório"] = {
295816,
295826,
295827,
},
["Barreira Antimagia"] = {
205727,
},
["Nova Elétrica"] = {
57322,
140574,
},
["Duelo"] = {
62863,
},
["Remover Souvenir Assombrado"] = {
54041,
},
["Correntes Cosméticas"] = {
54319,
54321,
54324,
54327,
54328,
54549,
65612,
68341,
71211,
73964,
75843,
75844,
76489,
77531,
88964,
103875,
103876,
103877,
141553,
},
["Estouro"] = {
151358,
},
["Dança de Tyrael"] = {
54398,
},
["Salto Aéreo"] = {
231166,
},
["Fogos de Artifício de Dalaran"] = {
243501,
},
["Regurgitar"] = {
237600,
},
["Para Aeronau da Coroa de Gelo – Teleporte para Aeronau (A)"] = {
56917,
},
["Para Aeronau da Coroa de Gelo – Teleporte para Aeronau (H)"] = {
57417,
},
["Tempestade Arcana"] = {
1227785,
},
["Para Aeronau da Coroa de Gelo – Jogador – Aura – Gatilho do Teleporte para Dalaran"] = {
57461,
},
["Aeronau da Coroa de Gelo – A – Ataque – 03 Disparo de Canhão"] = {
57945,
},
["Aeronau da Coroa de Gelo – A – Ataque – 01 Verificação de Alvo"] = {
57962,
},
["Aeronau da Coroa de Gelo – A – Ataque – 02 Canhão Escudo Fogo"] = {
58021,
},
["Aeronau da Coroa de Gelo – H – Ataque – 01 Verificação de Alvo"] = {
58112,
},
["Amedrontado"] = {
218958,
},
["Teleportar"] = {
237355,
},
["Garra das Trevas"] = {
151313,
},
["Desmoronamento do Portal"] = {
1226741,
},
["Golpe Necrótico"] = {
115803,
},
["Deslizar"] = {
360868,
},
["Recheado com Peru"] = {
61813,
},
["Ajudante Senta"] = {
61853,
},
["Sopro Petrificante"] = {
216065,
},
["Broto de Teldrassil"] = {
62499,
62504,
},
["Atingido por Lança!"] = {
387155,
},
["Medo em Si Mesmo"] = {
68326,
},
["Vincular Visão a Carga de Profundidade"] = {
62695,
},
["Arremessar Zagaia"] = {
351185,
},
["Duelo Montado"] = {
62875,
},
["Imbuir"] = {
315696,
},
["Forçar Lançamento"] = {
154408,
},
["Convite para o Torneio Argênteo"] = {
63823,
},
["Convite para o Torneio Argênteo (Efeito)"] = {
63824,
},
["Potencializado"] = {
1301201,
},
["Enfraquecido"] = {
376834,
},
["Tentar Alvo Corpo-a-corpo"] = {
64204,
},
["Tentar Alvo de Longo Alcance"] = {
64211,
},
["Tentar Atacar o Alvo"] = {
64212,
},
["Sobrecarregado"] = {
353464,
},
["Força da Matilha"] = {
359768,
},
["Campo Magnético"] = {
120099,
120100,
120102,
120118,
120119,
},
["Salto Devastador"] = {
420961,
},
["Fusão"] = {
419326,
},
["[DND] Explosion"] = {
65725,
},
["Bomba de Cura"] = {
65886,
},
["Verificação de Aparecimento de Raptor Pelenoso"] = {
66926,
},
["Salva de Lâminas"] = {
325082,
},
["Rifle Gauss C-14"] = {
67366,
},
["Investida Zergnídea"] = {
1224657,
},
["Ataque Zergnídeo"] = {
67400,
1224656,
1224665,
},
["Memórias dos Mortos"] = {
67704,
},
["Nova de Ar Instável"] = {
68922,
},
["Dragonetinho Onyxiano"] = {
69006,
},
["Tremer Câmera – Tremor"] = {
69235,
155371,
},
["Rasgar Alma"] = {
116275,
116276,
131673,
131675,
131677,
},
["Criar Espinho Empalador"] = {
105151,
},
["Evocar Salamandra"] = {
361068,
389552,
},
["Redimido"] = {
70012,
},
["[DND] Dustfall"] = {
70179,
},
["Aterrissagem Dura"] = {
70910,
},
["Sabotagem"] = {
107268,
},
["Orbe Congelado"] = {
327137,
},
["Gás Asfixiante"] = {
279197,
},
["Copiar Dano"] = {
125458,
},
["Tempestade Iminente"] = {
376117,
},
["Miasma do Terror"] = {
74061,
},
["Disparar Foguete"] = {
135536,
135537,
},
["Tremer Câmera"] = {
151232,
151239,
151240,
},
["Transformação de Cristal"] = {
74485,
},
["Resgatando"] = {
370237,
386239,
},
["Impacto Tempestuoso"] = {
220379,
},
["Vincular Visão a Pollard"] = {
74886,
},
["Enviar Ping"] = {
133482,
166339,
},
["Rugido Desnorteador"] = {
377707,
},
["Brian's 4.0 Taxi Start Spell"] = {
75812,
},
["Restauração Terrena"] = {
76144,
},
["Borrifo Refrescante"] = {
76149,
},
["Observar Mordisco"] = {
76745,
},
["Examinando"] = {
187307,
228933,
},
["Evocar Totem"] = {
118293,
118294,
118295,
118296,
},
["Rockpool Rope Beam R"] = {
77455,
},
["Táxi para o Mirante de Thal'darah"] = {
77600,
},
["Portal do Caos"] = {
261615,
},
["Efeito de Brilho Vermelho do Cristal de Nêmesis"] = {
77742,
},
["Exame de Cristal de Nêmesis"] = {
77753,
},
["Rockpool Rope Beam L"] = {
79380,
},
["Flor de Rethiel"] = {
79382,
},
["Batida Corporal"] = {
127342,
},
["Fervor Sangrento"] = {
378063,
},
["Barreira"] = {
1226439,
},
["Ongolongo – Visual de Corrente"] = {
79806,
79807,
},
["Bruma Vermelha"] = {
302455,
},
["Estouro Sangrento"] = {
269907,
},
["Fogo!"] = {
125611,
1214601,
1216521,
},
["Corda Cosmética"] = {
81759,
87926,
},
["Desativado"] = {
241358,
247196,
},
["Congelado"] = {
154817,
},
["Ventos Revoltos"] = {
160948,
},
["Ejetar-se"] = {
411037,
},
["Treino de Combate"] = {
323071,
},
["[DND] Branching Death"] = {
84592,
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
["Raio da Corda do Harrison"] = {
85051,
},
["Explosão de Poeira"] = {
133874,
138970,
298776,
327169,
393856,
440704,
},
["Raio da Corda do Harrison 01"] = {
85316,
},
["Raio da Corda do Harrison 02"] = {
85323,
},
["Barragem de Luz"] = {
312633,
},
["Corda da Mão Esquerda de Fiona"] = {
85610,
},
["Corda da Mão Direita de Fiona"] = {
85611,
},
["Observar Mordisco 02"] = {
86437,
},
["Coletando"] = {
361757,
},
["Forma Etérea"] = {
296497,
},
["Estrela em Colapso"] = {
1244886,
},
["[DNT] Cancel"] = {
1239921,
1240087,
1241607,
},
["Capturado"] = {
305926,
},
["Saque"] = {
361520,
363134,
363158,
391985,
393390,
},
["Impacto da Metralhadora"] = {
93479,
},
["Marreta!"] = {
89442,
},
["Gaivota da Vila Montanha da Ferrugem"] = {
90268,
},
["Tatuzinho"] = {
96452,
},
["Túnel de Vento"] = {
373173,
},
["Desativar"] = {
292785,
},
["Raposinha"] = {
93698,
},
["Jato de Lança-chamas"] = {
91101,
},
["Adoração"] = {
91317,
},
["Kill Credit"] = {
1219013,
},
["Explosão de Vida"] = {
286276,
},
["Cosmético - Aura de Fantasma Multicolorida"] = {
93853,
},
["Raio-corda do Harrison 01"] = {
94020,
},
["Raio-corda do Harrison 02"] = {
94021,
},
["Tremer Câmera - Criador de Demônios"] = {
94157,
},
["Evocar Draenei"] = {
94400,
},
["Ride Vehicle"] = {
276783,
276788,
276789,
276796,
276799,
276801,
},
["Beber Poção de Mana"] = {
94527,
},
["Evocar Dançarinos da Espada"] = {
94691,
},
["Filhote de Coruscante Senta [DND]"] = {
95800,
},
["Moonkin Hatchling Dance [DND]"] = {
95801,
},
["Verificação de Aparecimento de Filhote de Sabre-do-inverno."] = {
96108,
},
["Em Auxílio a Bwemba"] = {
96613,
},
["Rede da Lâmina Ardente"] = {
96661,
},
["[ph] Crédito de Bwemba Limpa Veneno de Serpente"] = {
97295,
},
["Casulo de Teia de Cinzas"] = {
97503,
97535,
97539,
},
["Evocar Druida de Hyjal Capturado"] = {
97518,
97986,
},
["Evocar Guardiã da Sombra"] = {
97561,
},
["Correntes do Guardião"] = {
97586,
97994,
97996,
},
["Evocar Açoitadeira de Fogo"] = {
98144,
98212,
98220,
98298,
},
["Evocar Vinha Sufocadora"] = {
98217,
},
["Frenesi de Sangue"] = {
265069,
},
["Imolação de Tarecgosa"] = {
98271,
98425,
},
["Evocar Avrilla"] = {
98299,
},
["Summon Revived Tree"] = {
98372,
},
["Essência de Tarecgosa"] = {
100169,
},
["Rocha Desmoronando"] = {
127256,
},
["Controlador de Evocar Árvore Queimada"] = {
99227,
},
["Defensor de Grom'gol - Falhou"] = {
99420,
},
["Cintilar"] = {
274744,
296259,
},
["Permissão"] = {
306614,
306671,
306674,
},
["Test Spell"] = {
182100,
199342,
},
["Dummy"] = {
279428,
279429,
279431,
279432,
289831,
289832,
289833,
289835,
289837,
289838,
289839,
289840,
289841,
},
["Semente de Malfurion"] = {
100490,
},
["Esplendor da Natureza"] = {
100494,
},
["Dádiva de Malfurion"] = {
100507,
},
["Evocar Semente da Árvore Sentinela"] = {
100510,
},
["Plantando a Semente da Sentinela"] = {
100603,
},
["Foguete da Ricket"] = {
100607,
},
["Troféu Urso-cinzento"] = {
100776,
},
["Tiro de Canhão"] = {
283218,
},
["Procurando"] = {
265602,
265608,
265609,
265611,
265612,
},
["Cosmetic Rope Beam"] = {
103109,
119901,
119959,
},
["An Windfur (Boss Fight summon)"] = {
103715,
},
["Torrente Gélida"] = {
103962,
104050,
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
["Força Elemental"] = {
154458,
},
["Aço Inquieto"] = {
272026,
},
["[DND] Spooky Ghost Aura"] = {
105202,
},
["Frightened Winds Offtime Aura"] = {
105678,
},
["Estandarte de Theramore"] = {
105690,
},
["Rádio Foguete"] = {
105724,
},
["Giro de Lâminas"] = {
105856,
},
["Salto Shado-pan"] = {
115414,
115415,
115416,
},
["Arco Shado-Pan"] = {
106046,
106211,
119054,
119060,
},
["Evocar Anduin"] = {
106077,
113825,
133981,
133992,
},
["Impacto da Hidrolança"] = {
106216,
},
["Bolha de Fogo"] = {
115324,
115325,
},
["Caçar"] = {
106476,
106865,
118961,
},
["Shan Jitong Kill Credit"] = {
106557,
},
["Aço Giratório"] = {
106699,
},
["Lançar Chi"] = {
106825,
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
["Corrupção do Sha"] = {
127887,
},
["Escolher um Jogador"] = {
107097,
},
["Sugar Energia"] = {
228342,
},
["Ódio Crescente"] = {
364648,
},
["The Golden Dream: Teleport"] = {
107972,
},
["Puxar Corda de Paraquedas"] = {
108689,
},
["Imagens Espelhadas"] = {
109126,
118220,
},
["Queda"] = {
307313,
351341,
351345,
358299,
},
["Desaparecimento Shado-Pan"] = {
115410,
},
["Visão de Sentinela"] = {
110623,
},
["Espadas da Luz"] = {
112955,
},
["Reiniciar Cachorro"] = {
111674,
},
["Sombrio"] = {
120767,
},
["Sem Armadura"] = {
113969,
113970,
},
["Force Cast"] = {
112962,
},
["Buscando Inimigos"] = {
113384,
},
["Lamento de Desespero"] = {
113998,
},
["Chamado do Desespero"] = {
114849,
},
["Enfeitiçar Daggin"] = {
114894,
},
["Player Farm - Plot 1 Harvest Cooldown"] = {
115641,
},
["Player Farm - Plot 2 Harvest Cooldown"] = {
115645,
},
["Roda Punk"] = {
115674,
},
["Alcance Espiritual"] = {
116158,
},
["Bonecas Vodus"] = {
115999,
116000,
},
["Experienced Guide Despawn Trigger"] = {
116024,
},
["Despawn Experiended Guide"] = {
116025,
},
["No Além"] = {
116161,
116166,
116195,
},
["Evocar Totem Espiritual"] = {
116964,
},
["Fio Frágil da Vida"] = {
116227,
121475,
},
["Player Farm - Plot 3 Harvest Cooldown"] = {
116337,
},
["Player Farm - Plot 4 Harvest Cooldown"] = {
116338,
},
["Player Farm - Plot 5 Harvest Cooldown"] = {
116339,
},
["Player Farm - Plot 6 Harvest Cooldown"] = {
116340,
},
["Player Farm - Plot 7 Harvest Cooldown"] = {
116341,
},
["Morrendo"] = {
436198,
},
["Explosivos Trólicos"] = {
116545,
},
["Abandon Vehicle"] = {
116559,
},
["Caçada Trólica"] = {
116606,
116607,
},
["Conduto para o Reino Espiritual"] = {
116827,
122180,
122181,
},
["Comer"] = {
267631,
},
["Acessa o Mundo Espiritual"] = {
117002,
},
["Avivamento Espiritual"] = {
117543,
117544,
117545,
117546,
117547,
117548,
117549,
117687,
117688,
121068,
121070,
121071,
121072,
121089,
121091,
121111,
121112,
},
["Alma Frágil"] = {
117723,
},
["Fazendo a Passagem"] = {
117730,
},
["Evocar Chute da Sombra"] = {
117883,
117884,
},
["Coice do Troll Arrombador de Portas"] = {
117985,
},
["Dano Vodu"] = {
118058,
118059,
},
["Poça da Harmonia"] = {
118369,
},
["Quest - Kiun-Lai Summit - Give Explosives"] = {
118245,
},
["Cosmetic - Red Ghost Aura"] = {
118265,
},
["Destino Final"] = {
118469,
},
["Aparecimento do Canhoneiro"] = {
118511,
},
["Crescimento Gigantesco - 500%"] = {
118652,
141920,
},
["Montar na Caravana"] = {
268492,
},
["Bombas"] = {
119342,
},
["Ativar um líder de clã"] = {
119475,
},
["Initialize Clan Leaders Encounter"] = {
119501,
},
["Atacar Clã Rival"] = {
119533,
},
["Criar Caos"] = {
119679,
},
["Interagir com a Torre"] = {
119854,
},
["Bolha"] = {
258478,
429437,
},
["Quilen Pounce Targeting"] = {
119957,
},
["Dervixe Giratório"] = {
119981,
119982,
120063,
},
["Veículo de Montaria"] = {
120059,
},
["Moeda da Sorte"] = {
1248971,
},
["Voodoo Dolls in 5"] = {
120299,
},
["Voodoo Dolls Recast"] = {
120323,
},
["Gerenciador de Boneca Vodu"] = {
120357,
},
["Mod Scale 105-110%"] = {
120374,
123169,
},
["Mod Scale 115-120%"] = {
120375,
123168,
},
["Mod Scale 95-100%"] = {
120379,
123167,
},
["Challenge Mode Start - Send Event"] = {
120382,
},
["Interact Transition"] = {
120419,
},
["Drenar Barril"] = {
120448,
},
["Secou"] = {
120450,
},
["Pick Shockwave Target"] = {
120499,
},
["Ping"] = {
120510,
120602,
120603,
},
["Devolver Alma"] = {
120715,
},
["Arma-dragão Shado-Pan"] = {
120964,
},
["Ping Aura"] = {
120915,
121256,
133481,
144354,
},
["Grunt Aura - Melee"] = {
121658,
},
["Grunt Reaction - Melee"] = {
121660,
},
["Grunt Reaction - Ranged"] = {
121661,
},
["Grunt Aura - Ranged"] = {
121662,
},
["Grunt Aura - Periodically Check for Players"] = {
121746,
},
["Grunt Aura - Periodic Check for Players"] = {
121748,
},
["Grunt Aura - Player Jump Charge"] = {
121752,
},
["Copiar Pontos de Vida"] = {
122074,
},
["Efeito Secundário de Qualquer Acerto Nocivo"] = {
122077,
},
["Procurar Canhoneiros"] = {
122247,
},
["Sonic Ring Visual [DNT]"] = {
122334,
},
["Summon Sonic Rings - Tri Shot"] = {
122362,
},
["Summon Sonic Rings - 4 Diagonals"] = {
122365,
122366,
122367,
122368,
},
["Summon Sonic Rings - Sprial Clockwise"] = {
122375,
},
["Summon Sonic Rings - Ripple"] = {
122377,
},
["Summon Sonic Rings - Zig Zag - Leg B"] = {
122426,
},
["Summon Sonic Rings - Zag Zig - Leg B"] = {
122427,
},
["Summon Sonic Rings - Zig Zag - Leg C"] = {
122428,
},
["Summon Sonic Rings - Zag Zig - Leg C"] = {
122429,
},
["Summon Sonic Rings - Zig Zag - Leg D"] = {
122430,
},
["Summon Sonic Rings - Zag Zig - Leg D"] = {
122431,
},
["Summon Sonic Rings - 72 Left"] = {
122432,
},
["Summon Sonic Rings - 72 Right"] = {
122433,
},
["Summon Sonic Rings - 90 Left"] = {
122434,
},
["Summon Sonic Rings - 90 Right"] = {
122435,
},
["Summon Sonic Rings - Quad Shot"] = {
122437,
},
["Atenuação"] = {
122440,
122444,
122448,
122454,
122474,
122479,
122496,
122497,
122513,
122514,
123721,
123722,
127834,
},
["Summon Sonic Rings - Five Spokes"] = {
122491,
},
["Summon Sonic Rings - 144 Left"] = {
122494,
},
["Summon Sonic Rings - 144 Right"] = {
122495,
},
["Summon Sonic Rings - Backwards"] = {
122511,
},
["Summon Sonic Rings - Forward and Back"] = {
122512,
},
["Cancelamento de Ruídos"] = {
122706,
122707,
},
["Força e Verve"] = {
122713,
},
["Create Noise Cancelling Area Trigger"] = {
122731,
},
["Converter"] = {
122740,
},
["Exalar"] = {
122761,
},
["Limpar Garganta"] = {
122933,
},
["Atenuando"] = {
122970,
},
["Neófito"] = {
123119,
},
["Mogu'shan Palace - Loot Jade Quilen"] = {
123206,
},
["Mogu'shan Palace - Achievement - Jade Quilen Looted"] = {
123207,
},
["Mogu'shan Palace - Achievement - Jade Quilen Summon"] = {
123208,
},
["Referee Aura"] = {
123209,
},
["Atualização de Worldstate"] = {
123210,
},
["Evocar Quílen de Jade para Saque"] = {
123224,
},
["Disputa"] = {
123251,
123253,
},
["Ambush Quest Credit"] = {
123337,
},
["Cancel Aura"] = {
243156,
285941,
298547,
},
["Golpes Vitais"] = {
123421,
},
["Test"] = {
321184,
1213284,
1260213,
},
["Armadura de Ciclone"] = {
123491,
},
["Devoção Imorredoura"] = {
123502,
},
["Momentos Finais"] = {
123619,
},
["Impulso Zeloso"] = {
123638,
},
["Summon Sonic Rings - Three Spokes"] = {
123719,
},
["Feromônios do Zelo"] = {
123811,
123833,
124018,
},
["Summon Shomi (Force Cast)"] = {
123897,
},
["Mod Scale 95-120%"] = {
123978,
127595,
127596,
},
["Mogu'shan Palace - Achievement - Jade Quilen - Success"] = {
124352,
},
["Sonic Pulse Visual"] = {
124668,
},
["Evocar Pulso Sônico"] = {
124669,
},
["Pegar"] = {
383927,
386974,
},
["Reunited Quest Abandon Clean-Up"] = {
125065,
},
["Rons's Test Misc"] = {
125255,
},
["Quilen Reaction - Melee"] = {
125332,
},
["Quilen Aura - Melee"] = {
125333,
},
["Quilen Aura - Periodic Check for Players"] = {
125334,
},
["Quilen Aura - Periodically Check for Players"] = {
125335,
},
["Veículo de Montaria do Raggis"] = {
125386,
},
["Investida Subterrânea - Escolha um Alvo"] = {
125400,
},
["Apontar!"] = {
125609,
},
["Foguete de Ruk-Ruk"] = {
125613,
},
["test"] = {
244059,
},
["Heart of Fear - Zor'lok - Achievement - Loot Bug"] = {
125784,
},
["Parasita Zeloso"] = {
125785,
},
["Um Brinde a Você"] = {
125836,
},
["Macaco na Cara!"] = {
125929,
},
["Ativar Artefato"] = {
126022,
},
["Ruína Fumegante"] = {
126287,
126296,
},
["Asas de Mantídeo"] = {
127498,
},
["Talho Lateral"] = {
126887,
},
["Ruína de Jade"] = {
127258,
},
["Pisada de Jade"] = {
127259,
},
["Escolher Alvo para Terapia de Choque"] = {
127279,
},
["Vórtice do Sha"] = {
127336,
},
["Sha da Lança"] = {
127339,
},
["Fixação Furiosa"] = {
127340,
},
["Poça de Bile"] = {
127343,
},
["Escolher Alguém para Curar"] = {
127383,
},
["Quebrar Jaula Mantídea"] = {
127400,
},
["Chamado Primevo"] = {
127414,
},
["Arrombar Porta"] = {
127419,
127420,
127421,
},
["Eco de Zor'lok"] = {
127496,
},
["Ecoando"] = {
127545,
},
["Only Hover Idle [DNT]"] = {
127603,
},
["Activate Mogu Runes [DNT]"] = {
127605,
},
["Cancelar Troca de Hub da Horda"] = {
127613,
},
["Troca de Hub da Horda Completa"] = {
127614,
},
["[DNT] Explosion"] = {
428774,
},
["Mod Scale 95-120% + Sha Birth"] = {
128342,
},
["Shadow Geyser [DNT]"] = {
128420,
},
["Cosmetic - Green Ghost Aura"] = {
128665,
},
["[DNT]Change Seat - 3"] = {
128723,
},
["Colisão"] = {
463316,
},
["[DNT]Paoquin Hollow - Zijin Hollowfly spawn spell"] = {
129011,
},
["[DNT] Kick Players into Play"] = {
129354,
},
["[DNT] Jump into Play"] = {
129355,
},
["[DNT] Mantid Jump Into Fly"] = {
129414,
},
["Limpeza de Invasão Zouchin"] = {
129509,
},
["Player Farm - Plot 8 Harvest Cooldown"] = {
129524,
},
["Player Farm - Plot 9 Harvest Cooldown"] = {
129525,
},
["Player Farm - Plot 10 Harvest Cooldown"] = {
129526,
},
["Player Farm - Plot 11 Harvest Cooldown"] = {
129527,
},
["Player Farm - Plot 12 Harvest Cooldown"] = {
129528,
},
["Player Farm - Plot 13 Harvest Cooldown"] = {
129529,
},
["Player Farm - Plot 14 Harvest Cooldown"] = {
129530,
},
["Player Farm - Plot 15 Harvest Cooldown"] = {
129532,
},
["Player Farm - Plot 16 Harvest Cooldown"] = {
129533,
},
["Create Bonus Noise Cancelling Area Trigger [DNT]"] = {
130303,
},
["Fogo da Artilharia"] = {
130495,
130496,
},
["Cai dentro do combate"] = {
130528,
},
["Carregar Munição"] = {
246201,
246311,
},
["forçar"] = {
130921,
},
["fazer a garça fazer alguma coisa"] = {
130922,
},
["Teleporte de Portal Demoníaco"] = {
130936,
130943,
130944,
130945,
130946,
130947,
},
["[DNT] Make Player Vehicle"] = {
131035,
},
["Mordida de Tubarão"] = {
131109,
223968,
},
["[DNT] Shark Attack"] = {
131111,
},
["Visual do Horror Gélido"] = {
131348,
},
["Tremor Secundário"] = {
210712,
},
["Vermelho"] = {
131687,
},
["Nova de Poeira"] = {
131721,
},
["Desespero Congelado Visual"] = {
132094,
},
["[DNT] Summon Sonic Rings - 45 Left"] = {
132238,
},
["[DNT] Summon Sonic Rings - 45 Right"] = {
132239,
},
["[DNT] Summon Sonic Rings - 30 Left"] = {
132241,
},
["[DNT] Summon Sonic Rings - 30 Right"] = {
132242,
},
["[DNT] Summon Sonic Rings - 23 Right"] = {
132248,
},
["[DNT] Summon Sonic Rings - 23 Left"] = {
132249,
},
["Evento de Captura da Garça (H)"] = {
133173,
},
["Evento de Captura do Tigre (H)"] = {
133174,
},
["Evento de Captura da Garça (A)"] = {
133178,
},
["Evento de Captura do Tigre (A)"] = {
133179,
},
["Barragem de Foguetes Goblínicos"] = {
133223,
},
["Ruína Sombria"] = {
133341,
},
["Feitiço Temporário"] = {
133665,
133666,
133667,
133668,
133669,
},
["Metal Pesado"] = {
448416,
},
["Disparo de Fragmentação"] = {
246158,
},
["Abrir Baú"] = {
134337,
},
["Update Phase Shift"] = {
384178,
},
["Teste"] = {
303089,
303094,
306308,
395073,
395384,
430146,
453805,
},
["Evocar Sarannha"] = {
135119,
135126,
135198,
135208,
},
["Evocar Avartu"] = {
135135,
},
["Summon Darnassian Mage"] = {
135168,
},
["Evocar Ishi"] = {
135212,
135214,
},
["Teleporte para Luaprata"] = {
255827,
},
["Evocar Trepadeira Selvagem"] = {
135410,
},
["Investida Brutal"] = {
135429,
},
["Update Phases"] = {
294488,
368681,
},
["Mau Hálito"] = {
142994,
},
["Ventos Velozes"] = {
385154,
},
["Encantar Âmbar"] = {
135641,
},
["Encantar Mishka"] = {
135642,
},
["Encantar Sully"] = {
135653,
},
["Grande Comenda dos Klaxxi"] = {
275036,
},
["Barragem de Morteiro da Bertha"] = {
135833,
},
["Evocar Portal para Darnassus"] = {
135888,
},
["Palavra Sagrada: Punição"] = {
135925,
},
["Poder Liberado"] = {
135931,
136038,
},
["DLA Hotfix 000"] = {
135948,
},
["DLA Hotfix 001"] = {
135949,
},
["DLA Hotfix 002"] = {
135950,
},
["DLA Hotfix 003"] = {
135951,
},
["DLA Hotfix 004"] = {
135952,
},
["JLR Hotfix 001"] = {
135957,
},
["JLR Hotfix 002"] = {
135958,
},
["JLR Hotfix 003"] = {
135959,
},
["JLR Hotfix 004"] = {
135960,
},
["JLR Hotfix 005"] = {
135961,
},
["JLR Hotfix 006"] = {
135962,
},
["Encantar Kromthar"] = {
135968,
},
["Encantar Pinno"] = {
136078,
},
["Encantar Kiryn"] = {
136079,
},
["Encantar Shokia"] = {
136080,
},
["QA Test - Push Loot - Force Mailer"] = {
136651,
},
["Evocar Basilisco"] = {
361074,
},
["Test Spell 2"] = {
256466,
},
["Cosmetic - Ghost Aura"] = {
137135,
137321,
137549,
137649,
151033,
},
["Dor de Cabeça"] = {
1251622,
},
["Cosmetic - Buried Aura"] = {
137322,
},
["Scale Passengers"] = {
137324,
137325,
},
["Cosmetic - Turn Invisible"] = {
137358,
},
["Cosmetic - Soul Harvest"] = {
137383,
},
["Relâmpago"] = {
356745,
},
["Desejo de Viver"] = {
137551,
},
["Cosmetic - Health Equalize"] = {
137970,
},
["Cosmetic - Lightning Pillar Beam"] = {
138090,
},
["Cosmetic - Lightning Pillar Spark"] = {
138091,
138152,
138153,
},
["Fogo de Forja"] = {
210347,
},
["Point of Light Visual"] = {
138725,
},
["Brilliant Light Visual"] = {
138807,
},
["Descoberto!"] = {
168455,
},
["Flutuar"] = {
429473,
},
["Cosmetic - Red Pool"] = {
139088,
180573,
},
["Poça de Sangue"] = {
151080,
153018,
},
["Estandarte do Império Mantídeo"] = {
139775,
},
["Escama de Hidra"] = {
140029,
},
["Defender Self Stun DND"] = {
140120,
},
["Anvil Active Cosmetic DND"] = {
140134,
},
["Find Anvil Stalker Dest Dummy"] = {
140140,
},
["Defender High HP Cosmetic (DND)"] = {
140337,
},
["Perdição da Pedra"] = {
140486,
},
["Evocar Portal para a Ilha do Trovão"] = {
140491,
140492,
},
["Totem da Visão Distante"] = {
155101,
},
["Vaguear"] = {
433030,
},
["Reverse Cast Give Credit 1"] = {
141272,
},
["Reverse Cast Give Credit 2"] = {
141275,
},
["Reverse Cast Give Credit 3"] = {
141297,
},
["Rolar Dados Amaldiçoados"] = {
142061,
},
["Clear Dice Debuff"] = {
142467,
},
["Sopro da Águia Fênix"] = {
142643,
},
["Ghost Pirate Cosmetic"] = {
142873,
},
["Gerar Tratador Desativado"] = {
143486,
},
["Gerar Tratador Ativado"] = {
143488,
},
["Pronto para Lutar"] = {
287000,
},
["Erradicar"] = {
184592,
},
["Gerar Tartalisca-dragão Chefe"] = {
144055,
},
["Efeito de Limpeza do Espreitador"] = {
144219,
},
["Jaula Obsidiana"] = {
144603,
144621,
},
["[DND] Moon Moon Dance"] = {
144764,
},
["Inspiração de Ogro"] = {
145021,
},
["Launch Quest - Frostfire Ridge - Kill Guttra Wolfchew (JP3)"] = {
146579,
},
["Gerar"] = {
265296,
330539,
},
["Tesouro de Cahn"] = {
147020,
},
["Centrifugar NYI"] = {
147099,
},
["Complete Quest - Frostfire Ridge - Kill [Named Leader] (JP3)"] = {
147109,
},
["test - hw"] = {
147303,
},
["Troféu do Matador de Gigantes"] = {
147753,
},
["Ativando"] = {
291222,
1288951,
},
["Revolta"] = {
273615,
},
["Juramento do Guardião do Fogo"] = {
148387,
},
["Ataque com Foguete"] = {
283905,
298427,
298754,
298763,
302234,
302235,
456725,
},
["Fagulhas"] = {
1237894,
},
["Porta Explode"] = {
148964,
},
["Rugido de Mascote (Zao)"] = {
149281,
},
["Shadowmoon Valley - Foreling Forest - Free Drainei event - (Jp3)"] = {
149604,
},
["Racha-terra"] = {
150292,
150294,
150295,
},
["Arremessar Terra"] = {
150076,
},
["Arremessar Chama"] = {
150078,
},
["Impulso de Salto"] = {
190741,
},
["Guerreiro Javatusco"] = {
150591,
150592,
150593,
},
["Teia de Cipó"] = {
150712,
},
["Sorte"] = {
1233389,
1233573,
},
["Lançar Encolhimento"] = {
150814,
},
["Shadowmoon Valley 6.0 - Iron Horde - Trigger Summon Scouts finale in the Iron Horde area (JP3)"] = {
150835,
},
["Mod Scale 70-130%"] = {
151051,
},
["Carcaça Fresca"] = {
151064,
151121,
},
["Troféu de Ossos"] = {
151073,
151078,
},
["Pronto para o Combate"] = {
210418,
},
["Jagahari entrou para o grupo"] = {
151736,
},
["Jagahari Responds: Quest accepted Bully Beatdown (JP3)"] = {
151793,
},
["Jagahari Responds: Objective Completed- Spikey Shield (JP3)"] = {
151798,
},
["Puxada de Corrente"] = {
151806,
},
["Jagahari Responds: Objective Completed- Spikey Club (JP3)"] = {
151851,
},
["Jagahari Responds: Objective Completed- Jagahari's Charm (JP3)"] = {
151853,
},
["Resposta à Morte da Grande Planta"] = {
151877,
},
["Raigoso entrou para o grupo"] = {
152206,
},
["Cosmetic - Smoke Transform"] = {
152491,
},
["Resposta ao Ataque de Pássaro ao Líder do Bando"] = {
152501,
},
["Cannot Move Aura"] = {
152503,
},
["Cannot Mine Aura"] = {
152505,
},
["Troféu do Caçador de Gronn"] = {
152512,
},
["Y'kish Responds: Greatscar Intro- (JP3)"] = {
152554,
},
["Tracking Quest Complete - Greatscar Intro"] = {
152565,
},
["Chute Destruidor de Escudo"] = {
152677,
},
["X Tracker"] = {
152681,
},
["Y Tracker"] = {
152682,
},
["Dummy Spell - Y'kish responds to Greatscar Final Fight"] = {
152734,
},
["Espasmos de Morte"] = {
272796,
},
["Mod Scale 135-150%"] = {
152765,
},
["Mod Scale 65-80%"] = {
152790,
},
["Sobrepujado"] = {
1266468,
},
["Send Event"] = {
204322,
204323,
204325,
204326,
258129,
284746,
398596,
},
["Mod Scale 20-30%"] = {
152827,
},
["Send Sah'rhee Spawn Event"] = {
152900,
},
["Fúria Mordedora"] = {
152972,
},
["Energia a Vapor"] = {
153066,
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
["Objective Complete - Punishing the Pride - Swiftshadow Escapes - Y'kish talks (Jp3)"] = {
153143,
},
["Quest Complete - Punishing the Pride -  Y'kish Paths to Final postion (Jp3)"] = {
153148,
},
["Tracking Quest Complete - Saberon Servent Snip Scene."] = {
153155,
},
["Y'kish entrou para o grupo"] = {
153171,
},
["Cosmetic - Mini Dark Portal Shader"] = {
153219,
},
["Dark Portal Toy Summon Logic"] = {
153223,
},
["Esmigalhável"] = {
153270,
},
["Dummy Spell - Swiftshadow Lands"] = {
153507,
},
["Quest Complete - Punishing the Pride -  Y'kish Ending Text (Jp3)"] = {
153519,
},
["Enviar Evento"] = {
229505,
},
["Event Controller Spawn Wave 1"] = {
153835,
165335,
},
["Event Controller Spawn Wave 2"] = {
153837,
},
["Dummy Spell - Thaelin Responds (Quest Start)"] = {
154077,
},
["Intreraction Spell - Greblin Sparkshift"] = {
154434,
},
["Armada"] = {
291154,
291557,
441767,
1294843,
},
["Aplicador de Estado"] = {
154818,
},
["Test Interact Spell"] = {
154819,
},
["Tracking Quest Complete - Aklana Rescue"] = {
154937,
},
["Debug - Garrison - Event - Danger - Destroy Hiding Spots"] = {
154978,
},
["Ceifar"] = {
1301139,
1301140,
},
["Removendo Garrote de Escravo"] = {
155083,
},
["Destruindo Suprimentos de Mineração"] = {
155218,
},
["Abandonar missão"] = {
214310,
216321,
223323,
223489,
},
["Consumir Minério da Rocha Negra"] = {
155862,
},
["Borisari Quest Accept"] = {
155863,
},
["UNUSED"] = {
316431,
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
["Cosmetic"] = {
1249175,
},
["Cancelar Aura"] = {
1231769,
},
["Posicionando Totem"] = {
158194,
},
["Ritual Completo"] = {
158202,
},
["Flamestre Polimorfo"] = {
158214,
},
["Enviar Evento para Drek'Thar"] = {
158222,
},
["Cosmetic - Scary Ghost Form Aura"] = {
158254,
},
["Play Scene: End"] = {
158257,
},
["Allow Interact with Great Rylak"] = {
158359,
},
["Ondas de Chamas"] = {
424918,
},
["Abandonar Missão"] = {
188430,
398160,
398163,
398164,
398165,
398166,
},
["Caçada"] = {
202579,
},
["Rexxar Atira Goblin"] = {
159351,
},
["Cosmetic - 6.0 Invasion Ghost Form Aura"] = {
159471,
},
["Dispensar Espírito"] = {
159553,
},
["Sopro na Trombeta de Rexxar"] = {
159559,
},
["Dispensar Haratha"] = {
159578,
},
["Ratos Imundos Aceitos"] = {
159789,
},
["Aceitar missão \"Cortando a Ondanegra\""] = {
159941,
},
["Force Cast - Garrison Trees Summon Loggers - Clearing 001"] = {
160221,
},
["Force Cast - Khadgar Opens the Portal"] = {
160395,
},
["Test - Give Sword"] = {
160441,
},
["Seguidor 001"] = {
160471,
},
["Dummy Spell - Accept Plant the Flag"] = {
160611,
},
["Modificador de Escala 140%"] = {
160758,
},
["Abertura de Lua Negra"] = {
160811,
},
["Garrison Attack - Debug Event - Progress - Stage 1"] = {
160873,
},
["Garrison Attack - Debug Event - Progress - Stage 2"] = {
160874,
},
["Trigger Multispells (Establish Garrison)"] = {
161031,
},
["Trigger Multi Spells - Qiana Moonshadow accepts (Follower 001 Mission)"] = {
161050,
},
["Feixe de Correntes"] = {
226422,
},
["Ativar Feitiço Múltiplo - Minderadores entram na caverna"] = {
161216,
},
["Gatilho Feitiços múltiplos - Clipe Rei Florescer da Morte completo"] = {
161658,
},
["Portal"] = {
1270127,
},
["Garrison - Attack - Lightning Strike - Cosmetic"] = {
283299,
},
["Dispensar Rãs Enlameadas"] = {
162262,
},
["Marcar Catapultas"] = {
162376,
},
["Mod Scale -50%"] = {
162428,
},
["Modificador de Escala -70%"] = {
162457,
},
["Engatilhas feitiços múltiplos - Amor de Lula Completo"] = {
162471,
},
["Guarnição: Barraca de Pesca"] = {
162524,
},
["Dummy- Bloom Trap"] = {
162987,
},
["Trigger Multi Spells - Paralyzed Herbalist"] = {
163115,
},
["Cancelar"] = {
473419,
},
["Ritual Circle Credit A"] = {
163551,
},
["Iniciar Luta de Genessauros"] = {
163579,
},
["Ritual Circle Credit B"] = {
163648,
},
["Ritual Circle Credit C"] = {
163649,
},
["Reverse Cast Launch NPC Pet Battle"] = {
163778,
},
["Teto Desabando"] = {
163891,
},
["Sombras de Skettis: Completo"] = {
164046,
},
["Cancelar Evocações"] = {
164098,
365589,
},
["Armando Bomba de Fogo"] = {
164385,
},
["Guarnição: Mina"] = {
164500,
},
["Iniciar Diálogo"] = {
1219014,
},
["Forçar Lançamento - Crédito de abate - Baros corre para o Quartel"] = {
164562,
},
["Canhão de Pôneis"] = {
164607,
},
["Depuração - Guarnição - PNJ faz intervalo - Alvo atual"] = {
164748,
},
["Evocar Guarda da Garra Terokkar"] = {
164875,
},
["Escolha do Jogador"] = {
305226,
},
["Guarnição: Jardim de Herborismo"] = {
165077,
},
["Modificador de Escala - 20%"] = {
165091,
},
["Crédito de Abate"] = {
284843,
287454,
},
["Controlador de Evento Gera Onda 2"] = {
165342,
},
["Comungar com o Caos"] = {
1248060,
},
["Armado"] = {
396653,
453441,
},
["Destruir Esporo"] = {
165990,
},
["Pinno conduzir veículo"] = {
166064,
},
["Desencadear feitiços múltiplos - Rylak evocado - Aceitar Missão - Q34354"] = {
166912,
},
["Moedinhas de Ferro"] = {
166929,
166935,
166946,
166948,
166949,
166951,
166952,
166955,
166956,
166957,
166959,
166961,
166962,
166963,
178704,
},
["Astúcia do Rylak"] = {
167165,
},
["Ganchos de Aço"] = {
167252,
},
["Cena do Vaga-lume"] = {
167611,
},
["Poder"] = {
289670,
289671,
289752,
289758,
289763,
289764,
},
["Cena da Barata"] = {
168145,
},
["Luva de Poder Megamurro"] = {
168538,
},
["Iniciar diálogo: Espinho x Assassino da Lâmina Ardente 001"] = {
168585,
},
["Force Cast - Summon Burning Blade Assassin 003"] = {
168830,
},
["Trigger Multi Spells - Cancel Dummy Auras - Abandon Q36160 (Every Rose has its Thorn)"] = {
169055,
},
["Conservador de Sementes Tomen - Venda"] = {
169213,
},
["Aguilhão Terreno"] = {
381361,
},
["Desi Aventureira e o Pug"] = {
169353,
},
["Verificar Evocação"] = {
169510,
},
["Teleport (DNT)"] = {
1259832,
1259834,
},
["Guarnição - Ataque - Vitória - Sem Destruir as Estruturas"] = {
169636,
},
["Guarnição - Ataque - Vitória - Sem Destruir as Estruturas - Rachadores"] = {
169638,
},
["Guarnição - Ataque - Vitória - Sem Destruir as Estruturas - Senhor do Trovão"] = {
169639,
},
["Guarnição - Ataque - Vitória - Sem Destruir as Estruturas - Lua Negra"] = {
169640,
},
["Guarnição - Ataque - Vitória - Sem Destruir as Estruturas - Horda de Ferro"] = {
169641,
},
["Guarnição - Ataque - Vitória - Sem Destruir as Estruturas - Ogro"] = {
169642,
},
["Guarnição - Ataque - Vitória - Sem Destruir as Estruturas - Concílio das Sombras"] = {
169644,
},
["Guarnição - Ataque - Vitória - Ecologia - Primevos"] = {
169648,
},
["Guarnição - Ataque - Vitória - Ecologia - Rachadores"] = {
169649,
},
["Guarnição - Ataque - Vitória - Ecologia - Senhor do Trovão"] = {
169651,
},
["Guarnição - Ataque - Vitória - Ecologia - Lua Negra"] = {
169652,
},
["Guarnição - Ataque - Vitória - Ecologia - Horda de Ferro"] = {
169653,
},
["Guarnição - Ataque - Vitória - Ecologia - Ogro"] = {
169655,
},
["Guarnição - Ataque - Vitória - Ecologia - Concílio das Sombras"] = {
169656,
},
["Trigger Multi Spell - Breadcrumb (Deeper into the Blasted Lands)"] = {
169727,
},
["Trigger Multi Spell - Breadcrumb (Deeper into the Blasted Lands) (Maraad)"] = {
169739,
},
["Entrar na Máquina Toupeira"] = {
169974,
176641,
398460,
},
["Abandon Quest - Dirty Rats (Darktide Roost)"] = {
170768,
},
["O Caos"] = {
400659,
},
["Caos Devorador"] = {
1228182,
},
["[DND] Embedded Gold Icon"] = {
171242,
},
["Guiar Veículo Curado"] = {
171356,
},
["O Olho de Aman'Thul"] = {
171458,
},
["Marcador de Raide 6"] = {
171555,
},
["Marcador de Raide 7"] = {
171556,
},
["Marcador de Raide 8"] = {
171557,
},
["Ritual do Caos"] = {
1214717,
},
["Atacar guarnição - Missão de nível máximo"] = {
172806,
},
["Roben - Mestre-cuca de Campo - Diálogo"] = {
173041,
},
["Jantar de Ancião Elodor - Diálogo"] = {
173171,
},
["Ativar"] = {
411401,
422263,
1247306,
1247319,
1247321,
1263994,
1264474,
1266459,
},
["Beber Poção de Restauração"] = {
173848,
},
["Crédito do Pórtico"] = {
173932,
},
["Tremor da Manada"] = {
174797,
},
["Garrison - Reset Guard Race"] = {
174977,
},
["Tique"] = {
274430,
},
["Quantidade de Recompensa de Missão de Joalheria"] = {
176844,
},
["Criar Apito"] = {
177251,
177252,
177253,
177254,
177255,
177256,
},
["Camera Shake - Large"] = {
209055,
},
["TEST - DND"] = {
177324,
177325,
177326,
177327,
},
["Guarnição - Evocar Raio, MUITOS"] = {
177426,
},
["Trigger Multispells - Complete quest - 34692 (Delegating on Draenor)"] = {
177500,
},
["Nagrand 6.0:JP3 - Launch Quest - News for Nixxie (Alliance)"] = {
177981,
},
["Kill Credit - Nagrand 6.0:JP3 - Broken Precipice - Brokyo's Prized Possession"] = {
177989,
},
["Missão Completa - Listagem de Missão - Ver Baú Fechado - Horda - Ataque da Guarnição"] = {
178136,
},
["Ativar Multifeitiços - Aceitar Missão - O Coração Roubado"] = {
178146,
},
["Comer Caranguejo"] = {
178181,
},
["Falha na Missão - Posição segura"] = {
178783,
},
["Forçar Lançamento - Velen Back up - Força o feitiço 160856 no jogador"] = {
178790,
},
["Rastreamento de Missão Zerado - ver Greblin Chiadeira (Precipício Esfacelado)"] = {
178846,
},
["Rastreamento de Missão Zerado - ver Conchita Pakita (Bosque da Penumbra)"] = {
178855,
},
["Rastreamento de Missão Zerado - ver Thrall"] = {
178859,
},
["Ride Vehicle [DNT]"] = {
334956,
1281986,
},
["Chamas Espirituais"] = {
251131,
},
["Ira da Crematória"] = {
184323,
},
["Carregar Lampejo"] = {
179823,
},
["Surto de Sangue"] = {
438824,
},
["Invasão da Legião"] = {
384666,
},
["Cosmético - Aura de Fantasma Ensanguentado"] = {
180576,
},
["Tracking Quest Complete- Aggramar's Vault"] = {
180896,
},
["Tracking Quest Cleared- Aggramar's Vault"] = {
180900,
},
["Voar para a Costa Partida"] = {
233134,
233518,
233953,
},
["Evocar Malfurion"] = {
181853,
},
["Evocar E'lothir"] = {
181855,
},
["Evocar Koda Garra de Aço"] = {
181856,
},
["Summon Ysera Event Bunny"] = {
181857,
},
["Faminto"] = {
333726,
},
["Evocar Nyandra"] = {
181879,
},
["Destruir a Lanterna de Helira"] = {
182107,
},
["Sneak by Guarm: Remove Kvaldir Disguise"] = {
182109,
},
["Frenesi Vil"] = {
237307,
},
["Cosmetic - Drum Stick Hand Visual"] = {
182278,
},
["Soul Searching: Force Cast - Clone Target"] = {
182586,
},
["Ajoelhar-se Perante Helira"] = {
182599,
},
["Consumir Magia"] = {
182657,
},
["Luz"] = {
426766,
},
["Soltar Ovo"] = {
303962,
},
["Investida Sangue Pétreo"] = {
182871,
},
["Summon Infectious Grubs"] = {
183087,
},
["Evocação da Tempestade"] = {
183065,
191761,
},
["Set Invasion Type World State"] = {
183215,
},
["Summon Legion Portal"] = {
183217,
183340,
},
["Legion Spawn"] = {
183219,
},
["Colocando Sensor"] = {
183320,
190825,
},
["Ver Assombrador da Noite"] = {
183613,
},
["Chamas Corrompidas"] = {
419903,
},
["Kill Credit - Quest:Knocking on Valhalla's Door"] = {
183687,
},
["Summon Random Invasion Demon (Small)"] = {
183770,
},
["Modificador de Escala -17% a -23%"] = {
183953,
},
["Voar para Dalaran"] = {
212077,
},
["Soul Orb - Despawn"] = {
184509,
},
["Mascote - Dançar"] = {
184513,
},
["Mascote - Usar"] = {
184514,
},
["Mascote - Especial"] = {
184515,
},
["Despawn Area Trigger"] = {
184666,
},
["Barril"] = {
271182,
},
["ForceCast - Clone Demon Creator"] = {
184772,
},
["Mod % Dano Realizado +100% (Todas as escolas de magia)"] = {
184868,
},
["7.0 Artifact Treasure - Altar - Prayer Master"] = {
184961,
},
["Force Cast - Kneel Before Helira"] = {
185211,
},
["Fel Wall Prop Breaking - Earth"] = {
185273,
},
["Fel Wall Prop Breaking - Holy"] = {
185418,
190929,
},
["Frenesi Sangrento"] = {
209037,
},
["Abandon Quest"] = {
185793,
186014,
186149,
186171,
205469,
206719,
206806,
207214,
208657,
208996,
},
["Maculado pela Vileza"] = {
1293510,
1293546,
},
["DEBUG - 25 Demon Points"] = {
186212,
},
["Modificador de Escala 50-150%"] = {
186243,
1264218,
},
["Trabalhando"] = {
255134,
},
["Tracking Quest - Complete Quest \"God King Intro\""] = {
186498,
},
["Lighting Storm - Aggramar's Vault \"Quest Accepted\""] = {
186670,
},
["Forcecast - Summon Hawk (Holder of Giant Eyes)"] = {
186784,
},
["Tirolesa"] = {
363673,
363926,
},
["Kill Credit - Cleansing the Fountain"] = {
187192,
},
["Visual"] = {
371101,
371291,
436657,
},
["Guarnição: Estaleiro, Nível 2"] = {
187787,
},
["Guarnição: Estaleiro, Nível 3"] = {
187788,
},
["Xhul'horac Spawn Visual"] = {
187836,
},
["Cena Final"] = {
239499,
},
["Estilhaços Afiados"] = {
209718,
},
["Modificador de Escala 125%"] = {
188236,
},
["Energização da Tormenta"] = {
188372,
},
["Evocar Holograma de Cristacorvo"] = {
188412,
},
["Dispel Jarod Summon Aura"] = {
188509,
232600,
},
["Surto de Chamas do Totem da Tormenta"] = {
188653,
},
["Missão Reunião Cantonegro - Evocar Maiev"] = {
188954,
},
["Missão Reunião Cantonegro - Evocar Jarod"] = {
188955,
},
["Polymorph"] = {
189172,
246597,
255349,
255350,
259150,
},
["Logística Melhorada"] = {
189189,
},
["Descriação"] = {
189427,
},
["Não será alvo de Lança Explosiva"] = {
189496,
189765,
},
["Surto Terreno"] = {
189797,
},
["Teleporte para o Estaleiro"] = {
189842,
189843,
},
["Vignette (Rally the Wilds) Buff Received"] = {
189866,
},
["Standing Beside Train [INTERNAL ONLY]"] = {
189954,
},
["Fazer Amizade com a Tartaruga"] = {
190210,
},
["Onda de Choque Psiônica"] = {
190764,
},
["The Blades of the Fallen Prince Scene End"] = {
190794,
},
["Toque Drogbar"] = {
190980,
},
["Ativar Noturnália"] = {
191036,
},
["Ativar Véu de Inverno"] = {
191040,
},
["Desativar Feriados"] = {
191041,
},
["Modificador de Escala 95-120%"] = {
191450,
},
["Crescimento Gigantesco - 200%"] = {
191749,
},
["Modificador de Escala 200%"] = {
191779,
},
["7.0 Dalaran - Angry Dog"] = {
191828,
},
["Gerar Garra-de-Sabre"] = {
192045,
},
["Mexer Ensopado"] = {
192176,
},
["Dominância de Helya"] = {
192395,
},
["Cancel Aura - Holding Charon's Key"] = {
192685,
},
["Golpe de Mestre"] = {
192967,
},
["Energizar Thalyssra"] = {
193045,
},
["Alimentar Silgryn"] = {
193130,
},
["Energizar Silgryn"] = {
193133,
},
["Em qual número de feitiço nós estamos mesmo?"] = {
193181,
},
["Template - Cone AoE Weapon % Damage"] = {
193343,
},
["Nightmare Flight Test"] = {
193517,
},
["Montar Veículo"] = {
193555,
},
["Bum!"] = {
193697,
},
["Unused"] = {
194092,
247820,
},
["Modificador de Escala -80%"] = {
194145,
},
["Espelho Interdimensional"] = {
194292,
},
["Estrepes"] = {
1315057,
},
["Reative Constructo Arcano"] = {
194290,
},
["Início do Visgo do Murquinho"] = {
194394,
},
["Remover Infusão de Saylanna"] = {
194422,
},
["Remover Afinidade Meridional"] = {
194542,
},
["Controlador do Sifão de Mana"] = {
194870,
},
["Conversation"] = {
278238,
281693,
281697,
1229004,
},
["Leylight Binder - Red"] = {
195384,
},
["Leylight Binder - Orange"] = {
195385,
},
["Armadilha de Baú do Tesouro Desarmada"] = {
195492,
},
["Baú do Tesouro Desarmado"] = {
195641,
},
["Próximo Baú do Tesouro"] = {
195654,
195664,
195665,
195666,
195667,
195668,
195671,
195674,
195675,
},
["Último Baú do Tesouro"] = {
195680,
},
["Portal Explosion"] = {
196084,
},
["Consumo de Amigo de Bolso"] = {
196089,
},
["Assumindo Controle"] = {
203438,
},
["Summoned Effect"] = {
199249,
},
["Modificador de Escala 85-100%"] = {
196285,
},
["Starlight Focus Visual"] = {
196527,
},
["Varinha de Hadggar"] = {
196952,
},
["CSA Test Spell"] = {
197320,
},
["Tempo Tempestuoso"] = {
197420,
200699,
},
["Exército Solitário"] = {
333672,
},
["Águas Turbulentas"] = {
358298,
},
["Tentáculo"] = {
269430,
285205,
},
["Contrafeitiço Concentrado"] = {
197913,
},
["Virar a Mesa"] = {
386206,
},
["Intro Conversation"] = {
198227,
216102,
},
["Ping Vorgos For Liftoff"] = {
198746,
},
["Voar para Trommheim"] = {
207807,
},
["Módulo de Demólitus: Modo de Geração de Buraco de Minhoca"] = {
200161,
},
["Módulo de Demólitus: Modo de Conserto"] = {
200158,
},
["Módulo de Demólitus: Modo de Exibição de Fogos de Artifício"] = {
200160,
},
["Módulo de Demólitus: Modo de Distribuição de Petiscos"] = {
200157,
},
["Módulo de Demólitus: Modo Ostentação"] = {
200155,
},
["Módulo de Demólitus: Modo de Combate Tripulado"] = {
200162,
},
["Corrompida"] = {
463598,
},
["Runa Arcana"] = {
254082,
},
["Larry Temporário"] = {
199995,
},
["Modo de Exibição de Fogos de Artifício"] = {
367411,
},
["Modo de Distribuição de Petiscos"] = {
367415,
},
["Modo Ostentação"] = {
367412,
},
["Collect Credit: Animal Bits"] = {
200563,
},
["Weapon Trail Test"] = {
200577,
},
["Fale com Ardonu"] = {
200581,
},
["Spider Scene"] = {
200735,
},
["Dummy Interact Initiate- Nightfallen Valendrel"] = {
200890,
},
["Flag Tracking Quest: Dorion Fed"] = {
201068,
},
["Boost 2.0 [Mage] - Area Trigger - Short Cooldowns"] = {
230771,
},
["Boost 2.0 - SendEvent - Enable Area trigger"] = {
201083,
},
["Visão do Caos"] = {
299218,
299227,
299278,
302419,
},
["Energizar Oculeth"] = {
201451,
},
["Vivas dos Piratas"] = {
201461,
},
["Lâmina do Império Negro"] = {
285297,
291288,
},
["Cancel Aura - Headgun Goggles"] = {
201982,
},
["Kill Credit: Toryl Found"] = {
202186,
},
["Comunhão Astral"] = {
450599,
},
["Boost 2.0 - Teleport Into Dungeon"] = {
202392,
},
["Modificador de Escala 150%"] = {
202427,
},
["Equilíbrio Natural"] = {
427324,
},
["Toryl Random Lines Event"] = {
202547,
},
["Boost 2.0 - SendEvent - Spawn Wave 2"] = {
203010,
},
["Boost 2.0 - SendEvent - Spawn Wave 3"] = {
203012,
},
["Boost 2.0 - SendEvent - Spawn Wave 4"] = {
203013,
},
["Garras Maléficas"] = {
203242,
},
["Dummy Manafiend Interact"] = {
203347,
},
["Dissipar Marca"] = {
471499,
},
["Despawn Mana Focuser"] = {
203572,
},
["Maçãs Envenenadas"] = {
203573,
},
["Início de Primavera"] = {
428937,
},
["Dissipar Ilusões"] = {
203887,
217756,
},
["Farejar"] = {
203759,
},
["Ejetar Passageiro do Canhão Jandvik"] = {
203781,
},
["Despawn Dummy"] = {
203841,
},
["Summon Jandvik Citizen Master"] = {
203908,
},
["Arena Teleport"] = {
203911,
},
["Summon Jandvik Warrior Master"] = {
203934,
},
["Outro Conversation"] = {
212419,
216104,
216742,
},
["_JKL - push action set to player"] = {
204038,
},
["Trigger Brandolf Comment"] = {
204055,
},
["Energizar Valtrois"] = {
204178,
},
["Desmantelar Balista"] = {
204214,
},
["Event - Spawn Portals"] = {
204249,
},
["Afinidade Aquática"] = {
204388,
},
["Confluência da Natureza"] = {
204542,
},
["Criar Runa de Armadilha"] = {
204575,
},
["Ping do Boneco"] = {
204721,
},
["AI Cast"] = {
277683,
281464,
298071,
310053,
311257,
311258,
311259,
317527,
319372,
329358,
},
["_JKL - Multiple Resource Type"] = {
205019,
},
["Colar da Dominação"] = {
205061,
},
["Double Jump"] = {
205354,
},
["Voar Alto para a Tenda Tirocerto"] = {
205366,
},
["Remover Bônus de Aspirante"] = {
205586,
},
["Balista Consertada"] = {
205837,
},
["Ballista Spawn Effect"] = {
205845,
},
["TEST Missile IMPACT"] = {
205889,
},
["Powder Keg Self Explode"] = {
206205,
},
["Remove Powder Keg Aura"] = {
206217,
},
["Desolação Corrompedora"] = {
206362,
},
["Quest Credit: Derelict Powder Keg"] = {
206568,
},
["Clear Tracking Quest: Where's Our Wine?"] = {
206606,
},
["Flag Tracking Quest: Where's Our Wine?"] = {
206670,
},
["Canalizar Ira Sagrada"] = {
207099,
},
["Divisão Sombria"] = {
342134,
},
["Teleport Violet Citadel Spire Down - Deadwind"] = {
207371,
},
["Teleport Violet Citadel Spire Up - Deadwind"] = {
207374,
},
["Impacto do Arpão"] = {
207500,
},
["Malfurion Kill Credit"] = {
208446,
},
["Vontade da Natureza"] = {
208707,
},
["Summon Fel Stalkers"] = {
208759,
},
["Periodic Skeleton Summon 2"] = {
209557,
},
["Teleporte para Ulduar"] = {
292589,
},
["Mal-preparado"] = {
210421,
},
["Asa Cortante"] = {
210553,
},
["Teleportando"] = {
211120,
211584,
211593,
292670,
},
["Cortador Arcano"] = {
405306,
},
["Voar para o Templo das Tempestades"] = {
211653,
},
["Kit do Cervejeiro"] = {
211973,
},
["Desarraigar"] = {
1244325,
},
["Summon Void Wraith"] = {
212870,
},
["Summon Sentry"] = {
213210,
},
["Cama para Mascote"] = {
299578,
},
["Remover Baile de Máscaras"] = {
213462,
226740,
},
["Evocar Abominação Arcana"] = {
213885,
},
["Cosmetic Chains"] = {
230352,
},
["Alce de Montaria"] = {
214322,
},
["Modificador de Escala 90-110%"] = {
214567,
},
["Pegada Vil e Teleporte"] = {
214719,
},
["Entrar em Ventobravo"] = {
214723,
},
["Aceitar Missão: A Sina do Andarilho do Vale"] = {
215021,
},
["Boost 2.0 - Creatre - Pyroblast Caster - Spawn Actions"] = {
215305,
},
["Entrar no Castelo Violeta"] = {
215687,
},
["_JKL - Aciton Set Focus Bug"] = {
215998,
},
["Resolução Fulgurante"] = {
216227,
},
["Até o Fim"] = {
216293,
},
["Profanação Torpe"] = {
216408,
},
["Thistleleaf Cluster Guard - Conversation"] = {
217293,
},
["Stomp Fruit Success Dialog Trigger"] = {
217506,
223158,
},
["Evoca a Escolta da Caravana de Vinho"] = {
218159,
},
["Further Training: Kill Credit"] = {
218179,
218180,
218181,
},
["Quebrando Gancho"] = {
219203,
},
["Cosmetic - Water Splash on Landing Interrupt 02 - Splash"] = {
220362,
},
["Atirar no Porco da Sarjeta"] = {
221027,
},
["Ult Porco da Sarjeta"] = {
221032,
},
["Tiro do Carranca"] = {
221076,
},
["Aceitar Missão: Uma Mudança de Estações"] = {
221339,
},
["Machado do Tornado de Aço de Hargal"] = {
222331,
},
["Soar o Gjallarhorn"] = {
222701,
},
["Entrar no Templo Eterluz"] = {
222727,
},
["Modificador de Escala 175%"] = {
222912,
},
["Apanhar Elekk"] = {
224398,
},
["Apanhar Raptor"] = {
224402,
},
["Escudo Protetor"] = {
225399,
},
["Pegar Murloc"] = {
225687,
},
["Portal de Transporte de Joel"] = {
226065,
},
["Cobertura de Infusão de Meridiano"] = {
226147,
},
["Feixe de Mana"] = {
226868,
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
["IGC dissolve test"] = {
227352,
},
["Quebra-vontade"] = {
227670,
},
["Dummy Spell"] = {
1287396,
},
["Dissolução Arcana de Entrada"] = {
1278930,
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
["Mod Scale Increase"] = {
228831,
228832,
},
["_JKL - History Test"] = {
228901,
},
["Passeio de Barco"] = {
229061,
},
["Evocar Fenecido Furioso"] = {
229158,
229203,
},
["Teleporte: Enigma da Nuvem"] = {
229462,
},
["Tocar Sino"] = {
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
["Voar até o Castelo Corvo Negro"] = {
229879,
},
["Camera Shake Test"] = {
229873,
},
["Teste de Tremer Câmera"] = {
229874,
},
["Verificar se Escudo está Ativo"] = {
230004,
230053,
},
["Devorar Vileza"] = {
230008,
},
["Conferir Tempo"] = {
230010,
},
["Blindagem Vil"] = {
230289,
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
["Area Trigger Visual - Twilight's Hammer Vertical Portal Persistent"] = {
231276,
},
["Teleporte de Elisande"] = {
231470,
},
["Salva de Neve"] = {
231487,
},
["Evocar Elementais Temporais Pequenos"] = {
232193,
232194,
},
["D'Bynn"] = {
233541,
236560,
},
["Barquejando"] = {
1261691,
},
["Escolher Salão da Ordem"] = {
234552,
},
["Armadilha Espetosso"] = {
244908,
},
["Táxi"] = {
337456,
397463,
},
["Domo de Sombra"] = {
235294,
},
["Lutar Escapar"] = {
235540,
},
["Destino do Impulso de Salto no Chão"] = {
235741,
},
["Corrompido pela Vileza"] = {
236137,
239088,
239444,
},
["Aniquilador Solar"] = {
236182,
},
["Creep Camp - On All Killed"] = {
236267,
},
["Cosmetic - Army of the Dead - 2 - Periodic Effect"] = {
236570,
},
["Ouro"] = {
384520,
},
["Sair"] = {
460640,
472431,
1217012,
},
["Drake Barrier Visual"] = {
237248,
},
["Fora de Controle"] = {
237357,
},
["Rasgo no Plano"] = {
237370,
},
["Cosmetic - Red Ghost Aura State"] = {
237904,
},
["Limpar"] = {
1240460,
},
["7.2 Broken Shore: zto - Drogbar Fists (RKS)"] = {
238426,
},
["Horse Race Portal Visual"] = {
238525,
},
["Doug test - new spell for visuals"] = {
238632,
},
["Aprimoramento de Vilessência"] = {
239139,
239140,
239141,
},
["Consertando"] = {
1241817,
},
["Recarga da Campanha"] = {
239972,
},
["Broken Shore - Cosmetic - Army of the Dead - 2 - Periodic Effect"] = {
240011,
},
["Entrar no Cenário da Costa Partida"] = {
240156,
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
["Cosmetic - Vision Orb State"] = {
240392,
},
["AI Gulch"] = {
240424,
},
["Magni Cosmetic"] = {
240441,
240442,
},
["AI Gulch Start"] = {
240504,
},
["AI Gulch Stop"] = {
240505,
},
["Nevoeiro Vil"] = {
240907,
},
["Cutilada Enorme"] = {
241179,
},
["Cosmético - Queimadura Ácida"] = {
241314,
},
["Evocar Demônios"] = {
308310,
},
["Acionar Matriz de Reconstituição"] = {
241512,
},
["Mod Scale -40% to -60%"] = {
241643,
},
["_JKL - Search Test word1word2"] = {
241707,
},
["Cosmetic - Nightmare State"] = {
241782,
245004,
},
["Consciência Pesada"] = {
424856,
},
["Dissipar Sombras"] = {
242695,
},
["Kul Tiras Zone Choice"] = {
242771,
},
["Mod Scale 175%"] = {
242845,
},
["Get Wyrmtongue's Cache Key DNT"] = {
243198,
},
["Mogu Rune Visual"] = {
243633,
250621,
},
["Spawn Bunny"] = {
243850,
},
["Pterrordax"] = {
243919,
246244,
264306,
264307,
264731,
270258,
305241,
305242,
305243,
},
["Escornante"] = {
243944,
},
["Aprender Feitiço"] = {
435312,
},
["_JKL - Copy in place example"] = {
244409,
},
["Summon Empowered Tentacles"] = {
245037,
},
["Camera: Test - IGC"] = {
245732,
},
["Inkrot Transmog Test Spell"] = {
245755,
},
["Mudança Sombria"] = {
245789,
},
["Terror de Urok"] = {
246275,
},
["Flame State"] = {
246496,
},
["Aprimorar"] = {
385392,
385394,
385395,
385396,
},
["Fenda Caótica"] = {
419292,
419370,
},
["Send Event: Meet Velen Complete"] = {
247385,
},
["Barco do Randall"] = {
247435,
},
["Colocando Incenso"] = {
247502,
},
["Ferro"] = {
261664,
},
["_JKL - AI Behavior Tree Test"] = {
248536,
},
["Bônus 2.0 - Imune a Dano - Visual de Lançamento"] = {
248570,
},
["_JKL - Behavior Tree - Cancel Marker Aura - X"] = {
248726,
},
["Troll Forest Cafe: Area Trigger Rain F/X"] = {
249199,
},
["Shadow State"] = {
249500,
},
["Sair do Navio"] = {
249568,
},
["Fel State"] = {
249595,
},
["Visual de Fluxo Caótico"] = {
250522,
},
["Esfera Animada"] = {
250716,
255731,
},
["Shadow Pounce Achievement Effect"] = {
250747,
},
["Visual de Orbe do Caos"] = {
250809,
},
["Chama Purificadora"] = {
286467,
},
["Frasco de Filinto"] = {
251027,
},
["Urok's Area Trigger"] = {
251629,
},
["Reiniciar Feitiço"] = {
251720,
},
["Máquina Toupeira"] = {
390156,
},
["Infusão Alquímica"] = {
252927,
},
["Bombardeio da Legião"] = {
255713,
257364,
},
["Bênção dos Íntegros"] = {
254210,
},
["Ju'ngo Area Trigger"] = {
254357,
},
["Liberar Escuridão"] = {
474519,
},
["Flanquear"] = {
1311848,
1311849,
},
["Libertar T'Paartos"] = {
254817,
},
["Larry VFX Test"] = {
255507,
},
["Torrente de Raios"] = {
444057,
},
["Explosão do Corredor de Areia"] = {
255698,
},
["7.3.5 Nightborne - Void Creep Trail (RKS)"] = {
255704,
},
["_JKL - Favorites Auto Add Test"] = {
256602,
},
["Move"] = {
256713,
},
["REUSE ME (DNT)"] = {
282541,
},
["Infusão de Azerita"] = {
275806,
275812,
275819,
},
["Teleporte para Atal'Dazar"] = {
257700,
},
["Teleporte para Angra do Facão"] = {
257701,
},
["Canalização de Bruxa"] = {
266050,
},
["Teleporte para Portal da Nascente do Sol"] = {
257999,
},
["Fúria de Talanji"] = {
258066,
},
["Generic - Demon Creator Full Heal"] = {
258193,
},
["Kill Credit (DNT)"] = {
289210,
289938,
320090,
361456,
386217,
399737,
406114,
},
["Teleporte para Local da Cena Final"] = {
258348,
},
["Sobras de Armadura"] = {
261713,
},
["Explosão Necrótica"] = {
315907,
},
["Armadilha de Esgoto"] = {
258639,
},
["REUSEME"] = {
372867,
372889,
},
["Jeremy's Test Spell"] = {
258688,
},
["_JKL - SQL - Chain Cast 03a"] = {
258704,
},
["_JKL - SQL - Chain Cast 03b"] = {
258705,
},
["_JKL - SQL - Chain Cast 02"] = {
258706,
},
["_JKL - SQL - Chain Cast 01"] = {
258707,
},
["Projétil Assassino"] = {
259162,
},
["Client Scene Start (DNT)"] = {
259564,
},
["Podridão Irrestrita"] = {
273056,
},
["Start Personal Phase (DNT)"] = {
259685,
},
["Saciedade Total"] = {
259953,
},
["Destruir Larva"] = {
260418,
},
["Ajudando"] = {
410174,
},
["Modificador de Escala 130%"] = {
260742,
},
["Avante G.O.P.E.!"] = {
261223,
},
["Sucesso"] = {
383655,
},
["Andar em Vagonete da Mina"] = {
261487,
},
["Interact - Doodad & Creature Test - Quest Complete Spell"] = {
261501,
},
["Interact - Doodad & Creature Test - Quest Complete Display Spell 01"] = {
261502,
},
["Interact - Doodad & Creature Test - Quest Complete Display Spell 02"] = {
261504,
},
["Madeira"] = {
261665,
},
["Investida Silitídea"] = {
261959,
},
["Isca na Água"] = {
262003,
},
["JKL - Overwrite test"] = {
262437,
},
["Som de Aeronave ao Largar Suprimentos Aéreos"] = {
262457,
},
["_JKL - Revert Test"] = {
262533,
},
["Pergaminho da Flutuação"] = {
263241,
},
["Impacto de Cajado Ígneo"] = {
263403,
},
["Proteção da Alma"] = {
310588,
},
["Avatar do Deserto"] = {
263633,
263851,
},
["Gerar Lixo"] = {
263753,
},
["Marmota"] = {
263897,
},
["Evocar Lenhador Enredado"] = {
263955,
},
["Potencializado com Azerita"] = {
275765,
295050,
296706,
302866,
},
["Posicionando Distração"] = {
264310,
},
["Wisp Credit"] = {
264366,
},
["Batida com Casco"] = {
363729,
},
["Feitiço de Ataque"] = {
264429,
},
["Cleanup Enraging Vapors"] = {
264873,
},
["Preparar Poção"] = {
265060,
265064,
},
["Francesco Test - Aura"] = {
265156,
},
["Summon Shredder Reset Cooldown"] = {
265188,
},
["8.0 Drustvar - Corlain - Summon Winston (Vehicle) - Blow Whistle - Audio"] = {
265380,
},
["Mod Scale 115%"] = {
265731,
},
["Evocar Sucata"] = {
266078,
},
["Rompendo os Grilhões"] = {
266160,
266300,
272393,
272396,
272398,
272399,
},
["Absorção de Azerita"] = {
278126,
284976,
284978,
},
["Estátua Tombada"] = {
266987,
},
["Ira de Vorrik"] = {
267349,
},
["Disc Boss Phase One Token Dummy"] = {
267596,
},
["Disc Boss Default Token Dummy"] = {
267599,
},
["Disc Boss Phase Mythic  Token Dummy"] = {
267600,
},
["Morte de Fungimante"] = {
267654,
},
["Expurgo Purificante"] = {
269057,
},
["Cleanup Water Bucket"] = {
268390,
},
["_JKL - Spawn Spell Test"] = {
268760,
},
["Torrente Rodopiante"] = {
268768,
},
["_BUG - Revert Across Schemas With Clobber"] = {
268964,
},
["Voar ao Altar da Podridão"] = {
269323,
},
["Porcentagens de Vida de Dazar"] = {
269563,
},
["Impacto de Azerita"] = {
283405,
},
["Onda de Sangue"] = {
462268,
},
["Caule de Talo-marinho"] = {
270011,
},
["Evocar Abominação"] = {
344954,
344958,
344976,
344977,
344978,
344979,
344981,
344982,
344983,
344985,
344989,
346840,
347165,
347211,
347212,
},
["Andar de Carroça"] = {
270229,
},
["Projétil Espiritual"] = {
270476,
},
["Aparecimento de Espírito Trólico Amigável"] = {
270691,
},
["Mordida-de-akunda Carregada"] = {
270885,
},
["Evocar Inimigos Míticos"] = {
271099,
},
["Quebrando Correntes da Mina Marítima"] = {
271535,
},
["Ação 4"] = {
271825,
},
["Ação 5"] = {
271826,
},
["Mod Scale -23%"] = {
272359,
},
["Ataque Meneante"] = {
403787,
},
["Prato de Isca de Tubarão Pego"] = {
272722,
},
["Comida de Isca de Tubarão Pega"] = {
272725,
},
["Desafio de Jani Malsucedido"] = {
273156,
},
["Torcer a Faca"] = {
285436,
},
["_JKL - Stamp Test"] = {
273989,
},
["Salto de Alvo em Alvo"] = {
274078,
},
["Siege Trigger"] = {
274114,
279613,
},
["Areias Cambiantes"] = {
274234,
},
["Frenesi Selvagem"] = {
274240,
},
["Zul Phase Transition DJ Entry"] = {
274401,
},
["Tac"] = {
274431,
},
["Desativação Remota de Protocolo"] = {
274616,
},
["Coletar Prata Procelosa não Santificada"] = {
274691,
},
["Investida Descontrolada"] = {
324913,
},
["P3 Transition Visual"] = {
275151,
275152,
275153,
},
["Oferenda do Caos"] = {
275213,
},
["Criar Crânio"] = {
276065,
334787,
},
["Env"] = {
276245,
},
["Generic Ping to Self"] = {
276818,
336798,
},
["Tensão"] = {
277034,
},
["Remover Tensão"] = {
277268,
},
["Missão Concluída"] = {
471360,
},
["Mortalha do Arcanista"] = {
277748,
},
["[DNT] Jen's Flavor Spell"] = {
278686,
},
["Looted Treasure"] = {
278794,
},
["On the Eve - Kill Credit"] = {
278870,
281118,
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
["Phasing"] = {
279125,
279126,
279127,
279128,
},
["Flagelo de Zem'lan"] = {
279237,
},
["Campeão dos Vulperas"] = {
279238,
},
["Esquiduna"] = {
279239,
279240,
279241,
279242,
},
["Loa de uma História"] = {
279257,
},
["De Bar em Bar"] = {
279258,
},
["[DNT] Kill Credit"] = {
324477,
324478,
324481,
328646,
328648,
328653,
328962,
359505,
444513,
447011,
1213844,
1217264,
1246101,
1247299,
1254087,
1258079,
1258897,
1286023,
1286647,
1291096,
1314386,
},
["[DNT] Cancel Aura"] = {
308093,
453891,
453907,
1290663,
1291829,
1325498,
1325752,
},
["[DNT] Flavor Spell"] = {
279295,
279296,
279297,
279298,
},
["Backup Spell [DNT]"] = {
396942,
397028,
397029,
},
["Potencializando o Coração de Azeroth"] = {
279991,
280026,
280029,
},
["Firelands Lava Visual DNT"] = {
280090,
},
["Aumento de Nível de Item do Coração de Azeroth"] = {
295717,
},
["Bandeira de Rastreamento"] = {
1260255,
},
["Impacto Trovejante"] = {
297457,
},
["Ping Summons - Abandon Bombing Run"] = {
280836,
},
["Lil' Siege Tower Attack (DNT)"] = {
281220,
},
["Lil' War Machine Attack (DNT)"] = {
281232,
},
["Teste Doug - Alvoroço"] = {
281316,
},
["[DNT] Interact"] = {
283856,
283859,
285456,
285458,
},
["[DNT] Send Event"] = {
432360,
432456,
432553,
1242888,
},
["[DNT] Finale Summons"] = {
281673,
281677,
281680,
281683,
281687,
},
["Fail Quest \"Cities in Dust\" [DNT]"] = {
281701,
},
["Minnow Vac - Spawn Fish"] = {
281948,
},
["Isca de Águas Profundas"] = {
281953,
},
["Erics Test"] = {
282000,
},
["Tridente do Mar Profundo"] = {
283088,
},
["Limpeza das Bombas de Fumaça"] = {
282335,
},
["Inventar!"] = {
282591,
},
["Encontrar a Relíquia do Oceano"] = {
282698,
282712,
282714,
},
["Animar Destroços"] = {
282767,
},
["Our War Continues Kill Credit"] = {
282948,
},
["Dar Carta"] = {
282950,
},
["Portal Effect: Suramar Jeweled Estate"] = {
283001,
},
["Portal Effect: Northrend Bronze Dragonshrine"] = {
283081,
},
["Cabeça de Tridente"] = {
284416,
},
["Cabo de Tridente"] = {
284417,
},
["Impacto de Azerita Direcionado"] = {
283224,
},
["Portal Effect: Dazar'alor"] = {
283546,
},
["frost nova cosmetic"] = {
283589,
},
["Remover evocações mantidas"] = {
283605,
},
["Pedra do Caos encontrada"] = {
283669,
},
["Feitiço de Cobertura"] = {
296427,
},
["Potencialização do Coração de Azeroth"] = {
284183,
},
["Paint Sprayers - Green"] = {
284248,
},
["Xal'atath, a Lâmina do Império Negro"] = {
284289,
},
["Palavras de Akunda"] = {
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
},
["Cospe-setas"] = {
292692,
297952,
},
["Baluarte Solar"] = {
284547,
},
["Arcane Teleport Beacon"] = {
284612,
284617,
284619,
},
["Chamas de A'lar"] = {
284638,
284640,
},
["Evocar A'lar"] = {
284648,
},
["Ping Sira"] = {
284677,
},
["Cancel Auras (DNT)"] = {
285043,
},
["Restaurar Verde"] = {
285138,
},
["Ping Nathanos"] = {
285245,
},
["AI Grant Healthstone Charges"] = {
285192,
},
["Jatos Canalizados"] = {
1216286,
1216397,
},
["The Dead of Night Wrap Up"] = {
285463,
},
["Dead of Night Wrap Up"] = {
285464,
},
["Initial talk at Rastakhan's body (DNT)"] = {
285563,
291575,
},
["Posicionar Xal'atath"] = {
285862,
},
["Starboard Boarding Party Spawn"] = {
286470,
},
["Espíritos Harmoniosos"] = {
286488,
},
["Voltinha de Foguete"] = {
286860,
},
["Lançamento do Bombardeiro"] = {
286863,
},
["Andar no Bombardeiro do Relé"] = {
286926,
},
["Teleporte para o Porta-aeronaus"] = {
286952,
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
["Cancelar: Piloto Automático"] = {
286972,
},
["Efeitos do Bombardeiro do Relé"] = {
287002,
},
["Cancelar: Pronto para Lutar"] = {
287011,
},
["Piloto de Girocóptero - Masc 01"] = {
287035,
305608,
},
["Montar em Grong"] = {
287061,
287393,
287394,
287395,
287396,
287397,
},
["Autorrepulsão"] = {
348481,
},
["Port Boarding Party Spawn"] = {
287189,
},
["Explosão de Gás Empesteado"] = {
287236,
},
["Exército Tiki - Aura de Montaria (Ritual)"] = {
287326,
},
["Animar"] = {
317355,
},
["Pilotar"] = {
385340,
},
["Teleporte: Gnomeregan"] = {
288098,
},
["Teleporte: Salões Rochosos"] = {
288106,
},
["Doomsoul - Ride Aura"] = {
288446,
},
["Efeitos da Alma Ruinosa"] = {
288480,
},
["Efeitos da Alma Ruinosa (Ritual)"] = {
288489,
},
["Forçar Saque"] = {
456076,
},
["Rastakhan Teleport Cheat"] = {
288820,
},
["Prelate Teleport Cheat"] = {
288833,
},
["Headhunter Teleport Cheat"] = {
288834,
},
["Siegebreaker Teleport Cheat"] = {
288837,
},
["Bwonsamdi Teleport Cheat"] = {
288838,
},
["Xal'atath Desperto"] = {
289161,
},
["[DNT] - Flavor Spell 9"] = {
303150,
},
["Prisão de Luz"] = {
289747,
},
["Zuldazar Reuse Spell 06"] = {
289795,
},
["Protocolo do Escudo"] = {
289817,
},
["Tiro Rápido!"] = {
289845,
},
["Ás de Gnomeregan"] = {
290039,
},
["Abandon Quest (No Teleport)"] = {
290153,
},
["Concluir"] = {
1285472,
},
["Inativador do Batalhômato"] = {
290465,
},
["Evocações do Santuário Antigo"] = {
290503,
},
["Grânulo de Poder Ancestral"] = {
290518,
},
["Eletrozapeador 5000"] = {
290592,
290628,
296296,
},
["Disparador Volátil"] = {
290651,
293083,
},
["Arma 4"] = {
290612,
},
["Reenergiza-robô"] = {
290600,
291809,
},
["Teleport [DNT]"] = {
332558,
389613,
397556,
397557,
397558,
397562,
397563,
397564,
439845,
440318,
440321,
451540,
1226778,
},
["Despawn Mechs"] = {
290706,
},
["Despawn Mechs 2"] = {
290767,
},
["Reiniciar Luta de Orc"] = {
290782,
},
["Tutorial - Camera (DNT)"] = {
290800,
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
["Aplicar 1 Peça < 10"] = {
290877,
},
["Aplicar 10 Peças (Gerar)"] = {
290893,
},
["Aplicar 10 Peças (Repor)"] = {
290894,
},
["Reiniciar Luta de Jenkins"] = {
290914,
},
["[DNT] Cancel Vehicle"] = {
422607,
},
["Criar 3 Peças Sobressalentes"] = {
291195,
},
["8.1.5 Magni - Open Sesame"] = {
291199,
},
["8.1.5 Magni - Activate Consoles"] = {
291206,
},
["Conceder Bigorna"] = {
291312,
},
["Pilha de Ouro"] = {
1227528,
},
["Class Bombastic Move (DNT)"] = {
292157,
292160,
292161,
292163,
292165,
292168,
},
["Reação do Console de Ativação"] = {
292265,
},
["Brush With Death - Trial Canceled"] = {
292276,
},
["Supercolisor"] = {
292366,
297944,
},
["Start Conversation: Zandalari Start Accept"] = {
292535,
},
["Destroy Items (DNT)"] = {
292656,
},
["Formação"] = {
436997,
},
["Entrega Especial da Ricket"] = {
293066,
293069,
466453,
},
["Sanidade Perdida"] = {
292681,
},
["Limpar Migração"] = {
292812,
},
["Efeito do Portal: Fim do Destino"] = {
292834,
},
["Kill Credit - Drum of the Maelstrom"] = {
292959,
},
["[DNT] Flag Tracking Quest"] = {
367037,
406027,
},
["Dar os Pelegos ao Jogador"] = {
293049,
},
["Racetrack: Console 1 - Ride Aura"] = {
293122,
},
["Racetrack: Vehicle - Ride Aura"] = {
293163,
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
["Base Destruidora"] = {
293867,
},
["Glaivezuca"] = {
294108,
},
["Derrame de Tinta"] = {
294205,
295370,
},
["Verificar Drenagem de Bateria"] = {
294233,
},
["Ativar Torre de Segurança"] = {
294235,
},
["\"The Stuff Dreams Are Made Of\" Clean Up"] = {
294586,
},
["Aliados Chamados"] = {
294851,
},
["Fugindo"] = {
294974,
},
["Bloqueador Fugitivo"] = {
294975,
},
["O Fim do Crisol"] = {
294997,
},
["Relé de Transporte do Nulificador"] = {
295207,
},
["Dor Fantasma"] = {
295527,
},
["Cancel Golem Ritual Aura (DNT)"] = {
295468,
},
["Modificador de Escala: - 20%"] = {
295566,
},
["Depurar Baús"] = {
295631,
},
["Coleta"] = {
314724,
},
["Summon Bag of Cloth (DNT)"] = {
295880,
},
["Pulso das Trevas"] = {
437476,
},
["Totem de Purificação"] = {
296265,
},
["Evocar Caranguejo"] = {
361043,
373504,
},
["Cavalgar Espiacéu Taca-graxa"] = {
296463,
},
["Crescimento de Coral"] = {
299689,
},
["Cancel Cleansing Shards Aura"] = {
296618,
},
["Sistema de Defesa da Bobina de Tesla"] = {
296731,
},
["Aprimorar Item"] = {
296758,
297032,
306008,
306011,
306012,
},
["Evocar Niuzao"] = {
296818,
},
["Ir Para Outro Lugar"] = {
297011,
},
["Criar Diagrama de Núcleo de Força"] = {
297068,
},
["Chamas Intensas"] = {
297539,
},
["Cast Ice [DNT]"] = {
297583,
},
["Cancelar Manter Evocações"] = {
298091,
},
["Cancelar Talentos do Raide"] = {
298243,
},
["Montaria da Simetria"] = {
298248,
},
["Cancel Auras"] = {
298313,
298315,
330759,
},
["Choose to be Disloyal [DNT]"] = {
298408,
},
["Speak with Thrall Kill Credit [DNT]"] = {
298410,
},
["Spray de Tinta - Laranja"] = {
298469,
},
["Spray de Tinta - Azul"] = {
298471,
},
["Impacto do Lixo Atirado (MDE)"] = {
298483,
},
["Atirar Lixo"] = {
324150,
},
["Destruição da Catapulta"] = {
298501,
},
["Save Baine Credit [DNT]"] = {
298638,
},
["Speak with Nathanos Kill Credit [DNT]"] = {
298977,
},
["Reset Choice Quest [DNT]"] = {
299040,
},
["Speak with Lor'themar Credit [DNT]"] = {
299122,
},
["Tretas de Tonque"] = {
299209,
},
["Cosmético - Influência do Conduíte do Caos"] = {
299244,
},
["Croc"] = {
299618,
},
["Nefarian"] = {
299660,
},
["Dança das Ondas"] = {
299826,
},
["Borrifão"] = {
458166,
},
["[DNT] Credit - Objective Complete"] = {
315449,
},
["Malandragem Auditiva"] = {
299908,
},
["Cerco"] = {
302450,
},
["Bexiga Cheia de Ar"] = {
299997,
},
["Candelabro"] = {
300093,
},
["Corrente de Ânima"] = {
300112,
},
["Seguir caminho do táxi"] = {
300246,
},
["[DNT] Remove Item"] = {
381600,
381895,
381941,
382462,
},
["Scott Test Interactible Conditions"] = {
301202,
},
["Follow Taxi Path"] = {
301203,
},
["Aprimorar Manto"] = {
301500,
301579,
301589,
301600,
301601,
301602,
301603,
301604,
301605,
301606,
301608,
301609,
301610,
301613,
319707,
},
["Portão dos Doppel"] = {
301595,
},
["Imagem de Azshara"] = {
301597,
},
["Condições de Interação do Teste de Jake"] = {
301631,
},
["Modificador de Escala de 120%"] = {
301651,
},
["Seen Horde (DNT)"] = {
301707,
},
["Fogo Cosmético (Estrutura)"] = {
301908,
},
["Cuspir Moeda"] = {
302038,
302039,
},
["[DNT] Teleport"] = {
311095,
433558,
1225740,
1225811,
1227094,
1227433,
1246474,
1247373,
1250422,
1258119,
1259271,
1260727,
1262039,
1265365,
1265368,
1270578,
1278024,
1278031,
1278032,
1294893,
1294907,
},
["Montar na OOX-Bombardeira/MG"] = {
302217,
},
["Solesa Naksu [DNT] Name"] = {
302257,
},
["Anti-Gravity Backpack Ride [DNT]"] = {
302764,
},
["Placeholder [DNT]"] = {
303030,
},
["jkwon speel t1a"] = {
303099,
},
["jktes2a jkwon"] = {
303100,
},
["jkwon test3aa"] = {
303101,
},
["jkwontest4aa"] = {
303102,
},
["jkwon test 5a"] = {
303106,
},
["Supressão Aérea"] = {
303151,
},
["Pop!"] = {
303327,
},
["Equipar Armas de Azerita"] = {
303464,
},
["Assadeira do Junkbrat"] = {
303785,
},
["Larry Testing 11508"] = {
303512,
},
["Kate's Dummy Spell [DNT]"] = {
303514,
},
["[DNT] Stealth Gauntlet Clean Up"] = {
303528,
},
["Flag Tracking Quest [DNT]"] = {
396944,
397059,
},
["Incubação de Zoatroide"] = {
303965,
},
["Pancada de Água-viva"] = {
303966,
},
["Ping [DNT]"] = {
1238022,
},
["Trocar Saque"] = {
304596,
304597,
304598,
},
["Evocar Dracolisco"] = {
361078,
},
["Teste de Som da Abertura da Bolsa - Somente Som"] = {
305279,
},
["Teleporte Seguro de Barco"] = {
305310,
},
["Repreensão da Acusadora"] = {
305987,
},
["Retornar ao Portão"] = {
306170,
306182,
},
["[DNT] Start Conversation"] = {
422647,
},
["Doug Test - Enter Jailers Tower At Level X"] = {
306543,
},
["Criar Marreta"] = {
306762,
},
["Coletor de Ânima"] = {
306882,
},
["Torre do Carcereiro: Teleporte para o Andar 5"] = {
307184,
},
["Torre do Carcereiro: Teleporte para o Andar 10"] = {
307188,
},
["Torre do Carcereiro: Teleporte para o Andar 15"] = {
307190,
},
["Torre do Carcereiro: Teleporte para o Andar 20"] = {
307191,
},
["Stonehead Pickup + Throw Outside"] = {
307296,
},
["Stonehead Pickup + Throw Inside"] = {
307323,
307346,
},
["Stonehead Pickup + Hold"] = {
307325,
},
["Soando"] = {
307434,
317238,
351673,
351724,
351726,
351727,
351729,
351730,
351731,
351732,
},
["Projeção Ilusória"] = {
307725,
},
["Dragando"] = {
324216,
},
["Berrante de Alarme"] = {
307912,
},
["Fragmento de Arconte - Gerar Inimigos"] = {
307929,
},
["Kill Credit: Fronds"] = {
307935,
},
["Kill Credit: Gravel"] = {
307938,
},
["Kill Credit: Shroom"] = {
307939,
},
["Kill Credit: Root"] = {
307940,
},
["Kill Credit: Thorn"] = {
307941,
},
["Reformar Ossos"] = {
308057,
},
["Carregando Chaleira"] = {
308049,
},
["Destruir Cogumelos"] = {
308126,
},
["Teleporte para Necrópole"] = {
315789,
},
["Resquício de Insanidade"] = {
308675,
},
["Ativar Âncora Anímica"] = {
308714,
308740,
},
["Esforço Monstruoso"] = {
327000,
},
["Golpes Insanos"] = {
326999,
},
["[DNT]"] = {
462788,
463520,
463522,
1227720,
1227722,
1271334,
},
["Relocação"] = {
309322,
317259,
},
["Cancelar Furtividade"] = {
309972,
},
["Caçando Inquisidor Sorin"] = {
310240,
},
["Maintain Summon Temel: Inquisitor 1 [DNT]"] = {
310244,
},
["Caçando Inquisidor Predo"] = {
310256,
},
["Maintain Summon Temel: Inquisitor 2 [DNT]"] = {
310257,
},
["Caçando Inquisidora Otília"] = {
310261,
},
["Maintain Summon Temel: Inquisitor 3 [DNT]"] = {
310262,
},
["Caçando Inquisidor Traiano"] = {
310266,
},
["Maintain Summon Temel: Inquisitor 4 [DNT]"] = {
310267,
},
["Caçando a Alta-inquisidora Gabi"] = {
310272,
},
["Maintain Summon Temel: Inquisitor 5 [DNT]"] = {
310273,
},
["Caçando a Alta-inquisidora Radu"] = {
310278,
},
["Maintain Summon Temel: Inquisitor 6 [DNT]"] = {
310279,
},
["Caçando a Alta-inquisidora Magda"] = {
310283,
},
["Maintain Summon Temel: Inquisitor 7 [DNT]"] = {
310284,
},
["Caçando o Alto-inquisidor Dacian"] = {
310290,
},
["Maintain Summon Temel: Inquisitor 8 [DNT]"] = {
310291,
},
["Caçando o Grão-inquisidor Nico"] = {
310295,
},
["Maintain Summon Temel: Inquisitor 9 [DNT]"] = {
310297,
},
["Caçando a Grã-inquisidora Aurica"] = {
310303,
},
["Maintain Summon Temel: Inquisitor 10 [DNT]"] = {
310304,
},
["Abominação - Escolher"] = {
310429,
},
["P3G4-4LM4"] = {
343987,
},
["Cosmetic - Ardenweald Druid State [DNT]"] = {
310590,
},
["Andar Tóxico"] = {
310619,
},
["Cancel: Soul Ward [DNT]"] = {
310625,
},
["Summon Abomination - Visual"] = {
310707,
},
["Carry Me Away [DNT]"] = {
310716,
},
["Rever Memória"] = {
315330,
},
["Vomitório"] = {
310979,
},
["[DNT] Unused"] = {
321983,
375702,
},
["Posicionamento"] = {
411849,
},
["Espanando Ânima"] = {
313090,
},
["Evocar Fantasmas"] = {
311515,
},
["Twigin's Ride Aura"] = {
311795,
},
["Cancel Take City"] = {
312115,
},
["Cosmetic - Possessed Fae State"] = {
312156,
320814,
},
["Cancel Aura [DNT]"] = {
454858,
467126,
467871,
468404,
1228191,
1240307,
},
["Medo Aleatório"] = {
312207,
},
["Control Location - Reset 1"] = {
312314,
},
["Poça de Lodo"] = {
338870,
},
["Cosmetic - Wear Blindfold"] = {
312719,
},
["[DNT] Eject"] = {
312823,
},
["Carregando Tomos Proibidos"] = {
312993,
},
["Soltar Tomos Proibidos"] = {
312997,
},
["Ping Self - At Library [DNT]"] = {
313005,
},
["Crisálida Chocada Colocada"] = {
313013,
},
["Mostrar os Dentes"] = {
358726,
},
["Testemunho Obtido"] = {
313043,
},
["Chamas da Gorja"] = {
313296,
},
["Drone de Mina Terrestre Goblínica"] = {
313467,
},
["Transformação em Ogro"] = {
313583,
},
["Ogre Transformation (DNT)"] = {
313598,
},
["Abomination - Visual"] = {
313735,
},
["[DNT] Dummy"] = {
398407,
464205,
464522,
464574,
464576,
464577,
464910,
},
["[DNT] Credit - Rare Kill"] = {
313776,
313785,
},
["[DNT] Credit - Elite Kill"] = {
313777,
},
["Esmagamento"] = {
317175,
},
["Colocando Pedra da Gorja"] = {
314004,
},
["Mascarado"] = {
314025,
},
["Transferência de Ânima"] = {
324418,
},
["Ritual Necrótico"] = {
314144,
316979,
325406,
325408,
326249,
},
["Propósito da Pedra da Gorja Descoberto"] = {
314146,
314362,
321824,
},
["\"Tente Não Explodir\" Abandonada"] = {
314178,
},
["[DNT] Hold Mawstone"] = {
314210,
},
["Cancelar todas as Mecânicas de \"Tente Não Explodir\""] = {
314354,
},
["Orientação de Draka"] = {
314465,
314641,
},
["Enter Dungeon (DNT)"] = {
314521,
},
["Convicção de Kael'thas"] = {
314613,
314637,
},
["[DNT] Credit - 10% Defended"] = {
314674,
},
["Cosmetic - Drust Spectral Form"] = {
314761,
},
["Crisálida da Sonhadora Fixada"] = {
315016,
},
["Forma da Visão"] = {
315052,
315053,
315110,
456478,
},
["Lembrança"] = {
434318,
},
["Entrar no Fim do Sonho"] = {
315155,
},
["Defesas da Biblioteca"] = {
315166,
},
["Deixar o Fim do Sonho"] = {
315160,
},
["Ataque ao Templo"] = {
315345,
},
["Ping Ysera"] = {
315348,
},
["Concluir Fim do Sonho"] = {
315422,
},
["Feitiço de Transporte"] = {
320466,
},
["Ride Gargoyle [DNT]"] = {
315771,
315798,
315799,
315800,
315812,
315813,
362602,
366774,
},
["Cancel Shift Phase and Despawn [DNT]"] = {
315856,
343914,
},
["Cancel Shift Phase [DNT]"] = {
315896,
331352,
},
["Movimento de Emeni"] = {
316033,
},
["Cancelar Sombra Sinistra"] = {
316251,
},
["Test [DNT]"] = {
332441,
341806,
},
["ReviveCredit [DNT]"] = {
316673,
},
["Cosmetic - Ritual Component"] = {
316912,
},
["Absorção Necrótica"] = {
317017,
},
["Entrar na Batalha por Tirna Glayn"] = {
317071,
},
["[DNT] Corruiption Effect Debug"] = {
317267,
317441,
317446,
317447,
317448,
317449,
317451,
317452,
317454,
317455,
317456,
317457,
317461,
317462,
317463,
317469,
317471,
317472,
317476,
317477,
317479,
317482,
},
["Arrastar Mefiles"] = {
320178,
},
["Doug Test - Cackle"] = {
317438,
},
["Cosmetic - Slime Lab"] = {
317574,
},
["Cosmetic - Ardenweald Kate tests Stuff Spell [DNT]"] = {
317632,
},
["Cosmetic - Bastion Hostile Memory State"] = {
317804,
},
["[DNT] Credit - Elite Objective Complete"] = {
317832,
},
["Cosmetic - Bastion Friendly Memory State"] = {
317987,
},
["Entrar no Caminho da Totalidade"] = {
318008,
},
["Carregar Coração"] = {
318066,
},
["Arremessar Coração"] = {
318084,
},
["Maintain Summon Temel [DNT]"] = {
318089,
},
["[DNT] Summon Parts"] = {
318106,
},
["Cosmetic - Moonbeam State"] = {
318144,
},
["Cosmetic - Frozen Memory State"] = {
318150,
},
["Cosmetic - Night Warrior State"] = {
318183,
},
["Poder Purificante"] = {
318465,
},
["[DNT] Corruption Effect Debug"] = {
318500,
318501,
318502,
318503,
318504,
318505,
318506,
318507,
318508,
318509,
318510,
318511,
318512,
318513,
318514,
318515,
318516,
318517,
318518,
318519,
318520,
318521,
318522,
318523,
318524,
318526,
318527,
318528,
318529,
318530,
318531,
},
["Catch Renny: Ardenweald Credit"] = {
318805,
},
["Catch Renny: Bastion Credit"] = {
318806,
},
["Catch Renny: Maldraxxus Credit"] = {
318874,
},
["Efeito de Cancelar Espreita do Punho de Krengaath"] = {
319148,
},
["Summon Ash Elemental Add Unlurk FX"] = {
319272,
},
["Evocar Elemental das Cinzas Transmissão Local de Dados Forçados"] = {
319307,
},
["Polinização Rebrilhante"] = {
319308,
},
["Kill Credit: End of the Road"] = {
319312,
},
["Cosmetic - Slime Cauldron"] = {
319502,
},
["Esfolamento Meticuloso"] = {
322727,
},
["[DNT] Reuse Me [MTMM]"] = {
319515,
},
["Barricada"] = {
1243715,
},
["Teleport to Ledge [DNT]"] = {
356135,
},
["[DNT] Cancel Conversation"] = {
319759,
319768,
426100,
435099,
435346,
435530,
435562,
436301,
1308969,
},
["Grashaal Ride [DNT]"] = {
319948,
},
["Teleport to Balcony [DNT]"] = {
319950,
},
["Pegar Chave"] = {
355288,
355290,
355293,
},
["Remover Destroços"] = {
320426,
},
["Rastro Brilhante"] = {
320427,
},
["Slime Siphon - Spawn Nodules"] = {
320633,
},
["Portal Down Visual"] = {
320684,
},
["Xav"] = {
320695,
},
["Pilha de Cadáveres"] = {
334182,
},
["[DNT] Relocation"] = {
320977,
},
["Bomboleadeira"] = {
330555,
},
["Estufamento"] = {
321402,
},
["Ensinar Voo"] = {
321839,
},
["Fumaça Cegante"] = {
321986,
},
["Chaleira do Truco"] = {
322057,
},
["Caminhar"] = {
398149,
},
["Justiça de Mograine"] = {
322704,
322705,
},
["Portal de Zolramus"] = {
334907,
},
["Em Busca da Serenidade"] = {
322989,
},
["Perder-se em Pensamentos"] = {
323004,
},
["Discutir Sabores de Chá"] = {
323005,
},
["Desfrutar do Aroma"] = {
323007,
},
["Brotação Óssea"] = {
323055,
},
["Luz Abençoante"] = {
323070,
},
["Julgamento: Orgulho"] = {
323170,
},
["Right Answer [DNT]"] = {
323172,
},
["Julgamento: Abuso"] = {
323179,
},
["Julgamento: Covardia"] = {
323181,
},
["Julgamento: Ganância"] = {
323183,
},
["Julgamento: Hipocrisia"] = {
323185,
},
["Cancel: Accused Aura [DNT]"] = {
323196,
},
["Jake Test Spell [DNT]"] = {
323460,
},
["Guerra de Comida!"] = {
323562,
323574,
},
["Escolha 1 do Jogador"] = {
323754,
},
["Catar Arma"] = {
323956,
},
["Cosmetic - Cursed Ardenweald Druid State"] = {
324042,
},
["Coloração"] = {
324084,
353614,
},
["Brinde à sua Saúde!"] = {
324126,
},
["Kill Credit [DNT]"] = {
324320,
372928,
372984,
373066,
378265,
382202,
382208,
382209,
382653,
382655,
383053,
383054,
383056,
386261,
399068,
399083,
},
["História da Sibila Perdida"] = {
324554,
},
["Teleport to Mad Duke's Parlor [DNT]"] = {
324558,
},
["História de Theotar"] = {
324573,
},
["História de Vulca"] = {
324576,
},
["História de Truco e Treco"] = {
324582,
347809,
},
["Caldeirão das Almas"] = {
325487,
},
["Enviar Evento de Fofoca"] = {
325864,
326300,
336505,
},
["Arremessar Visgo"] = {
325946,
},
["Peçonhídeos"] = {
325977,
},
["[DNT] Create Conversation"] = {
1296482,
},
["Cancel Curse [DNT]"] = {
326116,
},
["Iniciar Missão 4"] = {
326250,
},
["[DNT] Quest Complete"] = {
1239296,
1239298,
1239299,
1239301,
1248018,
},
["[DNT] Credit: Mawforged Lock Opened"] = {
326604,
},
["Runecarver Backstory Converstation (DNT)"] = {
327074,
},
["Frente Fria"] = {
413292,
1316445,
1316446,
1316447,
},
["[DNT] Cauldron Escort"] = {
328597,
},
["Lunamora Seguida"] = {
327560,
},
["[DNT] Conversation"] = {
472942,
473835,
473879,
473888,
473894,
473905,
1239381,
1240096,
1241605,
1286152,
1287007,
},
["[DNT] Teleport to Safe Loc"] = {
328052,
337273,
337279,
465544,
465691,
465797,
},
["Lâmina Rúnica Concluída"] = {
328115,
},
["Trigger Portal Cosmetics A"] = {
328237,
},
["Torrente da Alma"] = {
328323,
328377,
328378,
},
["Forjando Lâmina Rúnica"] = {
328427,
},
["Conversa Brilhante"] = {
328522,
},
["[DNT] Kill Credit: Teleport to Second Floor"] = {
328638,
},
["Evocar Fênix"] = {
361535,
361536,
},
["AI Cast: Drink Tea [JDA]"] = {
328746,
},
["[DNT] Nightmare Mist"] = {
328855,
},
["Trigger Portal Cosmetics B"] = {
328989,
},
["Cancelar Reunir Sombras"] = {
328999,
},
["Cancel Distance Check Aura"] = {
329070,
},
["[DNT] Play Conversation"] = {
429209,
429210,
429212,
429213,
429218,
1239341,
1247300,
1247369,
1262046,
},
["Convocação"] = {
336166,
},
["Jogo de Chá de Theotar"] = {
329473,
},
["Bandeja de Chá de Theotar na Mão"] = {
329474,
},
["Xícara de Brindar de Theotar"] = {
329568,
},
["Trigger Portal Cosmetics C"] = {
329828,
},
["[DNT] Test"] = {
449362,
},
["Porta para Ardena"] = {
370341,
},
["Drain Nightseed (DNT)"] = {
330450,
},
["Drust Magic Leak (DNT)"] = {
330460,
},
["Holding Animacone, 1 (DNT)"] = {
330583,
},
["Holding Animacone, 2 (DNT)"] = {
330594,
},
["Holding Animacone, 3 (DNT)"] = {
330617,
},
["Regal Mistdancer Cosmetic Hands + Growth"] = {
330754,
},
["Propágulo de Semente Selvagem"] = {
330984,
},
["Tutuzinho"] = {
331438,
},
["Remover Berço Espiritual"] = {
331509,
},
["Blocker Aura: Spell 1 [DNT]"] = {
331693,
},
["Blocker Aura: Spell 2 [DNT]"] = {
331694,
},
["Blocker Aura: Spell 3 [DNT]"] = {
331696,
},
["Primeiro Brinquedo Encontrado"] = {
331857,
},
["Segundo Brinquedo Encontrado"] = {
331858,
},
["Terceiro Brinquedo Encontrado"] = {
331859,
},
["Quarto Brinquedo Encontrado"] = {
331860,
},
["Quinto Brinquedo Encontrado"] = {
331861,
},
["Sexto Brinquedo Encontrado"] = {
331862,
},
["Lunarlight Bud - Flag Quest"] = {
331875,
331876,
331877,
331878,
331879,
331880,
331881,
331882,
331883,
331884,
331885,
331886,
331887,
331888,
331889,
331890,
331891,
331892,
331893,
331894,
331896,
331897,
331898,
331899,
331900,
338283,
338284,
338285,
338286,
338287,
},
["DNT WIP"] = {
331973,
},
["Cancelar: Tudo"] = {
332221,
},
["Possession (DNT)"] = {
332285,
},
["[DNT] Speed Boost"] = {
421752,
425145,
},
["[DNT] Teleport Maw"] = {
332405,
},
["Asas de Lunamora"] = {
332434,
},
["Patrol: Proc [DNT]"] = {
332565,
},
["Fúria do Ceifador"] = {
332891,
},
["Cosmetic - Slime Party Hat and Cake"] = {
333140,
},
["Cosmetic - Necromancer Party Hat"] = {
333151,
},
["Ride Random Dancer Vehicle [DNT]"] = {
333245,
},
["Activate Stage Element [DNT]"] = {
333310,
},
["Teleport: Iven Vehicle [DNT]"] = {
333409,
},
["Ensaio de Dança"] = {
333410,
},
["Bump Random Dancer [DNT]"] = {
333539,
},
["Tentáculos do Pesadelo"] = {
333608,
},
["Water Sphere (Large) [DNT]"] = {
333655,
},
["TEST - Optional Reagent Messaging (DNT)"] = {
333656,
},
["Teleport: Gorm Vehicle [DNT]"] = {
333705,
},
["Burrowing [DNT]"] = {
333752,
},
["Carregando Garoupa"] = {
333952,
},
["Ping Self - In Water [DNT]"] = {
333954,
},
["Teleport: Cleaner Vehicle [DNT]"] = {
333971,
},
["Carregando Gormíneo"] = {
333992,
},
["Ping Self - In Crate [DNT]"] = {
333995,
},
["Ondas de Escuridão"] = {
334187,
},
["Conversation [DNT]"] = {
470150,
470151,
470180,
470191,
1266186,
},
["_JKL - Favorite Auto Test"] = {
334543,
},
["Esmagamento Terrano"] = {
407590,
},
["Armadilha de Ta'saran"] = {
334588,
},
["Baú Esquivo das Fadas"] = {
334627,
},
["Captura"] = {
334950,
336121,
},
["Cosmetic - Drust Soul Shade"] = {
334958,
},
["Iniciar Conversa de Escolha do Pacto"] = {
335029,
},
["Criar Mochila"] = {
335131,
},
["Memória"] = {
442980,
443034,
443060,
1304189,
},
["Mostra a Grana Aí"] = {
336113,
},
["Chaleira da Sorte do Truco"] = {
336325,
},
["[DNT] Dummy Ping"] = {
450814,
},
["Chaleira Formal"] = {
336676,
336689,
},
["Choose Teapot [DNT]"] = {
336686,
},
["Copie-me"] = {
337615,
},
["Exposto ao Perigo"] = {
344742,
},
["On Spawn, Ardenweald Soul Shader [DNT]"] = {
338310,
},
["Materiais de Trabalho Saqueados"] = {
338675,
},
["Declamação"] = {
338915,
},
["Restaurar"] = {
339329,
},
["Lançamento da IA"] = {
342225,
342567,
343959,
344099,
},
["Teste - Definir Kyriano"] = {
339431,
},
["Teste - Definir Nenhum"] = {
339432,
},
["Teste - Definir Necrolorde"] = {
339433,
},
["Teste - Definir Feério Noturno"] = {
339434,
},
["On Spawn, Revendreth Soul Shader [DNT]"] = {
339915,
},
["Flutuação Fúngica"] = {
340178,
},
["Cancel anchoring rune barrier [dnt]"] = {
340298,
},
["Transição de Fase de Xy'mox"] = {
340558,
},
["Carregando Lata de Ânima"] = {
340656,
},
["Kael'thas Dummy Data"] = {
341241,
},
["[DNT] Otherside Broker Boss Achievement Visuals"] = {
341281,
},
["Pronto para Arremessar"] = {
341464,
},
["Me Taca pro Alto!"] = {
341465,
},
["Me Taca pra Baixo!"] = {
341466,
},
["Me Taca pra Esquerda!"] = {
341467,
},
["Me Taca pra Direita!"] = {
341468,
},
["Guarda-sol Encantado"] = {
341469,
},
["Voo pelo Ar"] = {
341470,
},
["Alterar Tempo"] = {
348432,
},
["Gratidão dos Libertos"] = {
342276,
},
["Random Thing Happens (DNT)"] = {
342548,
},
["Cancel Shift Phase only [DNT]"] = {
342551,
},
["Repelir Kaal pt. 0 v2"] = {
342627,
},
["[DNT] Maw Gauntlet Clean Up"] = {
342692,
},
["[DNT] Drop Shard"] = {
342696,
},
["Maldraxxus"] = {
343261,
343262,
343263,
343264,
343265,
343266,
343267,
343268,
343269,
},
["[DNT] - Flavor 10"] = {
343337,
},
["[DNT] Pelagos Ascendant Spell VFX"] = {
343699,
},
["Out of Bounds! (Periodic - Warning)"] = {
344602,
344631,
344649,
},
["Táxi para o Bastião"] = {
344960,
},
["Táxi para Maldraxxus"] = {
344961,
},
["Táxi para Ardena"] = {
344962,
},
["Táxi para Revendreth"] = {
344963,
},
["Visual Effect [DNT]"] = {
345731,
},
["Especial de Montaria Mascote"] = {
346408,
},
["Visão Titânica"] = {
1226323,
1226328,
1226338,
},
["Consertando Sino"] = {
346730,
346872,
346893,
346895,
346897,
346899,
346901,
346903,
346905,
346907,
},
["Debug (DNT)"] = {
397078,
},
["Repaired: Bell 01 [DNT]"] = {
346749,
},
["Corpo de Visgo Reativo"] = {
346989,
},
["Repaired: Bell 02 [DNT]"] = {
347032,
},
["Repaired: Bell 03 [DNT]"] = {
347033,
},
["Repaired: Bell 04 [DNT]"] = {
347034,
},
["Repaired: Bell 05 [DNT]"] = {
347035,
},
["Visuals [DNT]"] = {
347194,
353850,
353893,
353913,
354418,
},
["Evocar Stânikos"] = {
347196,
},
["Punho Remendado"] = {
347209,
},
["Sylvana"] = {
353660,
355148,
},
["Soltar Animais"] = {
347739,
},
["Ping Random Unique Customer"] = {
348001,
},
["[DNT] Send Wave 01"] = {
348297,
},
["[DNT] Send Wave 02"] = {
348298,
},
["[DNT] Note Stacks"] = {
348563,
},
["Construction Finished [DNT]"] = {
348906,
},
["Cancel Entourage [ DNT]"] = {
349253,
},
["Gancho do Ventapita"] = {
349300,
},
["Construction Started [DNT]"] = {
349743,
},
["Foundation Spawned  [DNT]"] = {
349745,
},
["_JKL - test"] = {
349810,
},
["Test Sound - Broker Music Short Activate [DNT]"] = {
349915,
},
["Encerrar Batalha de Ardena"] = {
349960,
359263,
},
["Sair da Batalha de Ardena"] = {
349961,
},
["Entrar na Batalha de Ardena"] = {
349973,
351736,
},
["Cosmetic - Slime Helmet"] = {
350125,
},
["Lealdade de Skyja"] = {
350472,
356066,
356067,
356068,
},
["[DNT] Ceremony Trigger"] = {
350619,
},
["Voar para a Fortaleza Celeste"] = {
350751,
},
["Teleporte para Exoramas"] = {
350874,
},
["Teleporte para Superfície"] = {
350876,
},
["[DNT] Kill Credit: Incense"] = {
351048,
351784,
},
["[DNT] Kill Credit: Anima"] = {
351049,
},
["Propulsão à Frente"] = {
405723,
},
["[DNT] Kah-Than Delay"] = {
351259,
},
["[DNT] Kill Credit: Offering"] = {
351312,
},
["[DNT] Kill Credit: Journal"] = {
351783,
},
["[DNT] Kill Credit: Search Complete"] = {
351785,
},
["Teleport to Tremaculum Wall [DNT]"] = {
351934,
352298,
352544,
},
["Truco ao Resgate!"] = {
351935,
},
["Tear dos Destinos"] = {
352991,
},
["Carrinho de Mão de Chá"] = {
352228,
},
["Soulbind Trait [DNT]"] = {
352247,
},
["Missão de Temel"] = {
352299,
},
["Investida com Salto de Aldalil"] = {
352416,
},
["Crescidinho"] = {
352543,
352712,
352713,
352714,
352715,
352716,
352717,
},
["Equipamento da Gosmícula"] = {
352870,
},
["[DNT] Kill Credit: Infected"] = {
353222,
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
["Passeio de Xufa"] = {
353796,
},
["Teleport to Crucible of the Damned [DNT]"] = {
353801,
},
["Ira Libertada"] = {
354049,
},
["[DNT] Cancel Everything"] = {
354078,
354079,
354089,
375101,
417266,
417283,
419424,
419425,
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
["AI Cast Horn (DNT)"] = {
354134,
},
["Cobertura de Feitiço de Portal"] = {
354220,
},
["[DNT] Spawn"] = {
468477,
},
["Prisão d'Alma Largada"] = {
354601,
354651,
354652,
354814,
354817,
354819,
},
["[DNT] Uther Death"] = {
354605,
354609,
358886,
},
["Fagulha"] = {
354839,
},
["Explosão da Porta do Correio"] = {
354939,
},
["Corrida Atropelante"] = {
355186,
},
["Força Sobrecarregante"] = {
355364,
},
["Grilhões Górjuros"] = {
357843,
},
["Atenuação de Reorientação"] = {
355607,
},
["Cancel Everything [DNT]"] = {
368807,
368808,
},
["Doma do Silvestrito"] = {
356137,
},
["Grilhões de Imprecação"] = {
356568,
},
["Escolta de Suprimentos de Ataque"] = {
356670,
},
["[DNT] Area Trigger Visual"] = {
409390,
410347,
},
["Segurando Firme"] = {
357003,
371801,
400210,
406852,
},
["[DNT] Automa Sound Test - Talk Emote"] = {
357111,
},
["[DNT] Automa Sound Test - Talk Question Emote"] = {
357117,
},
["[DNT] Automa Sound Test - Talk Exclaim Emote"] = {
357118,
},
["[DNT] Test Spell"] = {
400151,
},
["Reforçando o Ataque"] = {
357487,
357488,
357490,
},
["So'leah Health Threshold [DNT]"] = {
357693,
},
["Gromito Bicanca"] = {
357939,
359012,
},
["Surfando"] = {
358147,
358246,
},
["[DNT] Flame Vent Trigger Visuals"] = {
358202,
},
["Segueonda Arvillo"] = {
358251,
},
["Mi Obet"] = {
364813,
},
["Fichas do Almanaque de Masmorras"] = {
358629,
},
["[DNT] Placeholder"] = {
358660,
358661,
358662,
},
["[DNT] Necklace Swap"] = {
358680,
},
["[DNT] Hexagon Movement 10 - Summon"] = {
359017,
},
["Etapa do Cenário da Reforçolândia"] = {
359163,
},
["Nuvem de Progenium"] = {
359212,
},
["[DND] Ride Vehicle"] = {
359810,
363302,
},
["Controlando o Robô Progenitor"] = {
359826,
},
["Gerar Mão"] = {
361239,
},
["Portal de Firim"] = {
362367,
362368,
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
["Local Reconhecido"] = {
360962,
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
},
["Evocar Tremespinha"] = {
361079,
},
["Evocar Tremespinhas"] = {
361125,
},
["Evocar Corvo de Fogo"] = {
361538,
361540,
390337,
},
["Evocar Magmamute"] = {
361545,
361547,
390330,
},
["Pocopoc Perspicaz"] = {
361928,
},
["Blocker Aura: Ability 1 (Dirt) [DNT]"] = {
362140,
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
["Gancho Automático"] = {
367105,
},
["Dica de Interface"] = {
362231,
362233,
362234,
362235,
440513,
},
["Determinação do Gladiador"] = {
366220,
366221,
366236,
},
["Saber Poderoso"] = {
369008,
},
["A Defesa Pocopoc"] = {
362784,
362865,
},
["Lightning Pools Visual"] = {
362971,
},
["Corrotinas de Suporte Ativadas"] = {
362993,
},
["Aeronau"] = {
453847,
},
["[DND] Cancel Auras"] = {
363380,
},
["Desativar Salto"] = {
363456,
},
["[DNT] Override Trigger"] = {
363820,
},
["Operário Amadurecido"] = {
363836,
363838,
},
["Caça ao Tesouro"] = {
363925,
},
["[DNT] Geyser Trigger"] = {
364104,
},
["10.0 The Forbidden Reach - Raszageth the Storm-Eater Trigger 002 (Visual)"] = {
365059,
},
["Fire Rifle Periodically [DNT]"] = {
365435,
},
["Comando de Neltharion Observado"] = {
365506,
},
["Artefato Estranho"] = {
1222222,
},
["Teste do Protótipo"] = {
365977,
},
["[DNT] Teleport Trigger"] = {
365983,
},
["[DNT] Visual"] = {
437364,
},
["Reconhecimento de Local"] = {
366319,
366320,
366321,
366322,
},
["Nodo Terrestre Aprendido 02"] = {
366577,
},
["Errático"] = {
366682,
},
["[DNT] Search"] = {
366717,
},
["Feixe Energizante"] = {
366798,
},
["Pular para a Frente"] = {
367328,
},
["[DNT] Complete Tracking Quest"] = {
384555,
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
["[DNT] Create Item"] = {
1259400,
},
["[DNT] Cancel Summons"] = {
367816,
367849,
367860,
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
1279018,
1279059,
1279737,
1281330,
1287160,
1287335,
},
["Jogar Escavadores Mágicos"] = {
368253,
},
["Escavação Mágica"] = {
368256,
382012,
},
["Dispensar Monarca Gnoll"] = {
368285,
},
["Lembrança Assombrosa"] = {
432892,
},
["Estilhaçamento do Recrescimento do Geoelemental"] = {
368343,
},
["Dispensar Monarca Gnoll Montado"] = {
368505,
},
["Passeio Aéreo Guiado!"] = {
368606,
},
["Teleporte para Krev'rel"] = {
368658,
},
["Cancel Tourguide [DNT]"] = {
368806,
},
["Boss Despawn Aura [DNT]"] = {
368928,
},
["[DNT] Destroy Yugosa's Bloody Journal Page"] = {
369104,
},
["Kill Count Advancement [DNT]"] = {
369131,
},
["Convo Starter [DNT]"] = {
369137,
},
["Ventos de Ohn'ahra"] = {
369393,
},
["Temporal Mote Destroy"] = {
369614,
},
["Question>Exclamation [DNT]"] = {
369704,
},
["Talk>Exclamation [DNT]"] = {
369705,
},
["Create Temporal Mote Pt 2 - Create"] = {
369715,
},
["Create Temporal Mote Pt 1 - AICast"] = {
369716,
},
["Fragmento de Pedra do Juramento"] = {
369773,
},
["Forja de Obsidiana"] = {
369783,
},
["Pedra do Juramento Obsidiana"] = {
369785,
},
["[DNT] Gleamfish Aura"] = {
369944,
},
["[DNT] Red Mist"] = {
370038,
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
["Chamar Salamandra"] = {
370139,
388975,
},
["[DNT] Collect Screechflight Pendant"] = {
370195,
},
["[DNT] Cancel - Screechflight Disguises"] = {
370199,
},
["[DNT] Gorloc Historian - Create Items"] = {
370213,
},
["Arremesso de Paraquedas"] = {
370219,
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
["[DND] Zoom 10"] = {
370281,
},
["[DNT] Curious Chest Found!"] = {
370282,
},
["Teleporte para Jardins Esmeraldinos"] = {
370352,
},
["Poção Reconfortante"] = {
370376,
371502,
},
["Incenso da Sagacidade"] = {
371234,
371250,
},
["Pairar!"] = {
370906,
},
["Create Gnawbone Armaments [DNT]"] = {
371088,
},
["Ovo no Ensopado"] = {
371285,
},
["[DNT] Cancel Screechflight Disguise"] = {
396082,
},
["End Climb [DNT]"] = {
371431,
},
["Salto do Peixe"] = {
371542,
371544,
},
["[DNT] Spell"] = {
411852,
},
["rleask Test Empowered Spell"] = {
371749,
},
["Kill Credit: Ipko Found [DNT]"] = {
371781,
},
["[DND] Zoom Dummy"] = {
371795,
},
["Despawn summoned units [DNT]"] = {
371882,
},
["[DNT] Play Scene"] = {
426153,
},
["Ovo Faz Bum"] = {
372333,
},
["[DNT] Barrier Argument + Kill Credit"] = {
372351,
},
["Prontidão para Batalha"] = {
427241,
},
["Geoscanner Test [DNS]"] = {
372758,
},
["Rochas de Arremesso"] = {
372908,
383057,
},
["Arremesso de Corda"] = {
373068,
383055,
},
["Açoite de Corda"] = {
373072,
373092,
},
["[DNT] Kill Credit - Pulling Door Bubble"] = {
373187,
},
["[DNT] Chromie Change to Dragon Form - Spell Ping"] = {
373193,
},
["[DNT] Cancel Snowstorm"] = {
373199,
},
["[DNT] Kill Credit - Drain Time Crystals"] = {
373260,
},
["[DNT] RIVER RAPIDS RIDE: Fish Target Visual"] = {
373551,
},
["Mail Aura Cancel"] = {
373587,
},
["Cancel Tracks Periodic Aura"] = {
373650,
},
["[DNT] Ward Periodic"] = {
373889,
},
["Gerar Chefe de Coleta"] = {
374069,
},
["[DNT] Ice Wyrm Avoidance Vis"] = {
374079,
},
["Resfriamento"] = {
398845,
},
["[DNT] Bound Shader"] = {
374589,
},
["Bruma Congelada"] = {
374628,
},
["[DNT] Net Visual"] = {
374749,
},
["Rescue Marmoset [DNT]"] = {
374818,
},
["[DNT]Titan Ward Ball Kill Credit 1"] = {
374978,
},
["[DNT]Corrupted Springwater Death"] = {
375224,
},
["Portal de Bronze"] = {
375488,
},
["Blade of the Storm-Eater Visual"] = {
375564,
},
["[DNT]Water Pylon Interact Spell"] = {
375566,
},
["[DNT] Rescuing Lukh"] = {
375589,
},
["[DNT]Cancel Carrying Aura"] = {
375595,
},
["Ciclone Enraivecido"] = {
375770,
},
["Teleport to Conservatory Outpost [DNT]"] = {
376451,
},
["Windfiend Summoning Trigger Visual"] = {
376462,
},
["Estandarte dos Exploradores de Herbologia"] = {
387229,
387249,
387251,
},
["Estandarte dos Exploradores de Geologia"] = {
387909,
387933,
387934,
},
["Imune a Neve Cegante"] = {
376830,
},
["[DNT]Lasher Emerge and Submerge Cosmetic"] = {
377049,
},
["Cower From Lightning [DNT]"] = {
377110,
},
["Elevador Dragônico"] = {
377123,
},
["[DND] Cancel Stasis"] = {
377132,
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
377352,
377425,
},
["Tânia Sabe o que Fazer no Console de Estase Central"] = {
377196,
},
["Bubble Stasis Failure [DNT]"] = {
377211,
},
["Adorno de Chamas"] = {
394405,
394409,
397346,
},
["Tocha Maníaca"] = {
395703,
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
["Projeção Onírica"] = {
377913,
},
["Suprimentos do Consórcio dos Artífices"] = {
377621,
},
["Golpes Tocados pela Terra"] = {
377661,
},
["Abra-te, Sésamo"] = {
377698,
},
["Estase de Bolha Retomada"] = {
377817,
},
["Corrida do Ouro"] = {
378206,
},
["Has Orb [DNT]"] = {
378252,
},
["Atrair Protodragão"] = {
378253,
},
["Fixar Limpeza"] = {
378263,
},
["Kill Credit: Captured ANY Proto-dragon [DNT]"] = {
378300,
},
["Kirin Tor Air Defense (DNT)"] = {
378308,
},
["Cosmetic - Lunar Aura"] = {
381242,
},
["Generic Target Visual [DNT]"] = {
381422,
},
["Ipko Target Visual [DNT]"] = {
381426,
},
["[DNT]Whelpling Despawn"] = {
381453,
},
["Playtest Teleport to Waking Shores"] = {
381499,
381510,
},
["Playtest Teleport to Ohn'ahran Plains"] = {
381505,
},
["Playtest Teleport to Azure Span"] = {
381508,
},
["Playtest Teleport to Thaldraszus"] = {
381509,
},
["[DNT] Summon Rift - Exit"] = {
381735,
},
["10.0 Explorers - Ch1 - Naleidea Offers Next Steps and then Leaves"] = {
381984,
},
["Picareta de Arremesso de Hefesta"] = {
382013,
},
["[DNT] Spectral Camera"] = {
382047,
},
["Ídolo da Decomposição Pura"] = {
382116,
388611,
},
["Teleport to Embassy [DNT]"] = {
382181,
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
["[DNT] Fire Prof Gear Conversation"] = {
382439,
},
["Vehicle Defense (DNT)"] = {
382534,
382635,
382637,
},
["Yes to Picking Up Kit [DNT]"] = {
382543,
},
["[DNT] Thomas New Bottle Cleanup"] = {
382568,
},
["Photo Spot Visual 1 [DNT]"] = {
382594,
},
["Photo Spot Visual 2 [DNT]"] = {
382599,
},
["Photo Spot Visual 3 [DNT]"] = {
382600,
},
["Summon Spheres (DNT)"] = {
382651,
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
["Q70041 Abandoned (DNT)"] = {
382915,
},
["[DNT] Kill Credit Jimothy"] = {
383144,
},
["[DNT] Kill Credit Jimothy Main"] = {
383145,
},
["Remove ALL Gear Auras [DNT]"] = {
383380,
},
["[DNT] Get Pulled"] = {
383434,
392328,
},
["Reaction Minigame (DNT)"] = {
383498,
383557,
},
["Jogo Concluído!"] = {
383662,
},
["[DNT]Titan Ward Ball Kill Credit 2"] = {
383713,
},
["[DNT]Titan Ward Ball Kill Credit 3"] = {
383715,
},
["Fique um Pouco"] = {
384091,
},
["Barreira Ablativa"] = {
389726,
},
["Temporalidade Arcana"] = {
383997,
},
["Smoky poof - area vfx [DNT]"] = {
384334,
},
["Chama Primeva"] = {
397114,
},
["[DNT]Cancel Sack Carrying Aura"] = {
384556,
},
["[DNT] Alchemy Spec Point Mentor"] = {
384722,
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
["Forçar Tesouro de Alquimia"] = {
384806,
},
["Cancelar Sufocamento I"] = {
384934,
},
["Teste de jogo Teleporte para Valdrakken"] = {
388916,
},
["[DNT] Personality Quiz Drop Aura"] = {
385858,
},
["Aura Kill [DNT]"] = {
386065,
},
["Carrying Slyvern Kits [DNT]"] = {
386238,
},
["[DNT] Honey Plum Visual (LQM)"] = {
386280,
},
["Revealed [DNT]"] = {
386345,
},
["[DNT] Collect Honey Plum"] = {
386351,
},
["Discard Totem [DND]"] = {
386643,
},
["Carona para o Filhote"] = {
386805,
},
["Golpe Trovejante"] = {
399605,
},
["Surfabolha"] = {
387188,
},
["Enviar Ping a Comentário"] = {
387226,
},
["[DNT] Cancel Aura - Time Traveling"] = {
387378,
},
["[DNT] Cancel Aura - Cooling Off"] = {
387380,
},
["Administer Medicine Gossip Cast [DNT]"] = {
388189,
},
["Throw Ball Back [DND]"] = {
388803,
},
["Catch [DND]"] = {
388806,
},
["Duck Standing on Turtle [DNT]"] = {
388833,
},
["Convocar Salamantra"] = {
388977,
},
["Kill Credit: Power Core Fully Attuned"] = {
389012,
},
["Núcleo de Força Totalmente Harmonizado"] = {
389023,
},
["Ottuk Ping [DNT]"] = {
389145,
},
["Capucho do Soprafogo"] = {
389173,
},
["[DNT] Spirit Form"] = {
389485,
},
["Ramo Ilusório: Incandescente"] = {
389777,
},
["Fragmento de Irideus"] = {
389785,
},
["[DNT] Risen Heroes Weapon Kill Credit"] = {
389901,
},
["Descansando com seu Falcão"] = {
390285,
},
["Pedra Ritual do Monarca"] = {
390638,
390652,
390829,
390830,
390863,
390866,
390884,
390887,
},
["Fogos de Artifício Lazúli"] = {
390641,
},
["Tarasek Flamescama"] = {
390716,
},
["Nevasca Localizada"] = {
391038,
},
["Morsapalooza Feliz"] = {
391067,
391069,
391070,
391071,
391072,
391073,
391074,
},
["Peixepalooza dos Morsanos Felizes"] = {
391053,
},
["Invocação Suprema"] = {
391132,
},
["Dragonete Obsidiano"] = {
391334,
},
["[DNT] Kill Credit - Rebellious Cliffs WQ"] = {
391173,
},
["Fantasia de Centauro de Baixo Orçamento"] = {
391605,
},
["[DNT] Flag Tracking Quest: Garden Party - 0X - Start"] = {
391778,
},
["[DNT] Flag Tracking Quest: Garden Party - XX - End"] = {
391779,
},
["Gorloc Shore Field Experiment Cancel [DNT]"] = {
391824,
},
["Raszageth Phase Transition Info Dummy"] = {
392000,
},
["Investida de Grufo"] = {
392011,
},
["Célula Arcana Instável"] = {
392148,
},
["[DNT] Despawn Aura"] = {
392154,
433387,
},
["[DNT] Pushed Snowball"] = {
392155,
},
["Desperta"] = {
392453,
},
["[DNT] Controller 2 hour timer"] = {
392604,
},
["Perform Actionset [DNT]"] = {
392676,
},
["Efeito de Cura"] = {
392746,
},
["[DND] Cancel Not Valid for Storms"] = {
393423,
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
["[DNT] Force Mount into Ready Anim"] = {
393837,
},
["[DNT] Yeti Wear Hard Construction Hat"] = {
394210,
},
["[DNT] Yeti Hold hobo Sack"] = {
394211,
},
["Review Box Positive response [DNT]"] = {
394353,
},
["Expelir Visgo"] = {
394666,
394668,
394691,
},
["Infinito"] = {
395074,
413624,
413659,
},
["Turn in Convo [DNT]"] = {
395276,
},
["[DNT] Cancel Player Stormbuff"] = {
395356,
},
["Surto Flamejante"] = {
407577,
},
["[DNT] Show Menu"] = {
395822,
},
["Surf Exit [DNT]"] = {
395890,
},
["Capitão Flamescama"] = {
396039,
},
["Caçar umas raias"] = {
396170,
},
["Estandarte dos Exploradores"] = {
396255,
396256,
396257,
},
["Slippery Salmon Despawn Timer (DNT)"] = {
396421,
},
["Clear Highlights (DNT)"] = {
396510,
},
["[DNT] Reward Baby Turtle"] = {
396747,
},
["Fonte Congelada"] = {
396804,
},
["[DNT] Fire Cloud Area Trigger Spell Visual"] = {
396852,
},
["[DNT] Cutting Winds Trigger Visual"] = {
397018,
},
["Atirar Comida de Hiena"] = {
397042,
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
["[DNT] Boulder Vehicle Area Trigger Visual"] = {
397126,
},
["[DNT]Boulder Spawn"] = {
397158,
},
["[DNT] Dirt Cloud Spell Visual"] = {
397162,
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
["Entrar no Bastilha Lobo do Gelo"] = {
397489,
},
["Cancelamento da Guardiã Brasathal"] = {
397731,
398706,
},
["[DNT] Kill Credit to Party"] = {
397760,
},
["Entrar no Depósito"] = {
397822,
},
["Sair da Câmara"] = {
397823,
400692,
},
["[PH] Enter Vehicle Tyr - Empty"] = {
398058,
},
["[PH] Exit Vehicle Tyr - Empty"] = {
398060,
},
["[PH] Forced Exit Vehicle Tyr - Empty"] = {
398062,
},
["Trading Post Customer 2 [DNT]"] = {
398125,
},
["Trading Post Customer 3 [DNT]"] = {
398126,
},
["Trading Post Customer 5 [DNT]"] = {
398128,
},
["Trading Post Customer 1 [DNT]"] = {
398129,
},
["Sent Event [DNT]"] = {
398551,
398664,
},
["Kill Credit for Zone Chosen (DNT)"] = {
398606,
398610,
399077,
400338,
403046,
},
["Arcane Erupt Delay (DNT)"] = {
398979,
},
["[DNT] Gathered Propoganda Kill Credit"] = {
399023,
},
["[DNT] Alex Maldra Conversation Kill Credit"] = {
399030,
},
["[DNT] Bronze Dragon Magic Burst"] = {
399318,
},
["[DNT] Cancel Deep Sniff"] = {
399660,
},
["Escavação Profunda"] = {
411041,
},
["Teleport - return to quest start [DNT]"] = {
400152,
},
["[DNT] Elemental Full of Snakes"] = {
400231,
},
["[DNT] Release Snake Missile"] = {
400281,
},
["[DNT] Summon Relocated Watersnakes"] = {
400282,
},
["[DNT] Alexstrasza and Belaphon Conversation Credit"] = {
400299,
},
["[DNT] Elemental Release Snakes"] = {
400390,
},
["[DNT] Out of Bounds"] = {
1280120,
},
["Lava Visual"] = {
400476,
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
["Entrar na Câmara"] = {
400675,
400689,
},
["Segurança de Gambiarras"] = {
400743,
},
["Fique um Pouco Mais"] = {
400902,
404337,
410989,
417802,
441114,
453613,
},
["Juntar-se à Equipe da Escama de Dragão"] = {
401369,
},
["Start Dig: Puzzle 23 [DNT]"] = {
401413,
410209,
},
["Pilha de Neve"] = {
401541,
},
["[DND] Teleport to Caldera Instantly"] = {
403116,
},
["(DNT) Kill Credit - Djaradin Forces Defeated"] = {
403126,
},
["(DNT) Kill Credit - Dragon Nests Zone Inspected"] = {
403128,
},
["[DNT] Remove Aura Stack"] = {
403276,
},
["Coleta de Pergaminhos"] = {
403407,
},
["Iniciar Ritual"] = {
403555,
},
["Fantasia"] = {
403597,
},
["10.1 - Ch01 - B1 - Abandon Spell"] = {
404179,
},
["[DNT] Move Wrathion to Endpoint"] = {
404489,
},
["Revogar Aroma de Farim"] = {
404511,
},
["Pedras Primordiais"] = {
404861,
},
["[DNT] Move Sabellian to Endpoint"] = {
404633,
},
["Todo o Leme a Bombordo"] = {
404653,
},
["[DND] Forbidden Racing: Reach 01 Complete Credit"] = {
404731,
},
["10.1 - Ch01 - D3 - Abandon Spell"] = {
404768,
},
["[DNT] Ping Wrathion - Antechamber - First Hallway Conversation"] = {
404811,
},
["[DNT] Ping Wrathion - Antechamber - Second Hallway Conversation"] = {
404817,
},
["[DNT] Ping Sabellian - Drained Djaradin Found Conversation"] = {
404822,
},
["[DNT] Ping Wrathion -  Upper Platform Entrance Staircase Conversation"] = {
404850,
},
["[DNT] Ping Wrathion - Lower Platform Staircase Conversation"] = {
404857,
},
["[DNT] Wind Resistance"] = {
404858,
},
["[DNT] Ping Wrathion - Talonstalker Kavia Conversation"] = {
404953,
},
["[DNT] Ping Kavia - Talonstalker Kavia Conversation"] = {
404963,
},
["Recarga de Zapeacelera"] = {
404984,
},
["[DNT] Raid Finale Rewatch Complete"] = {
405119,
},
["[DNT] Ping Sabellian - Djaradin Killed"] = {
405164,
},
["[DNT] Ping Wrathion - Before Final Room Conversation"] = {
405177,
},
["Orb Visibility [DNT]"] = {
405258,
},
["Voraxian and Veritistrasz [DNT]"] = {
405259,
},
["Taming the Elderwing [DNT]"] = {
405858,
},
["Treinar com Amythera"] = {
405972,
},
["Rune Lock Aura Ping [DNT]"] = {
406029,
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
["Erupção Onírica"] = {
433850,
1246652,
},
["[DNT] Ping Sabellian - First Djaradin Freed"] = {
406402,
},
["Canalização de Primevista de Fogo"] = {
412185,
412191,
412198,
},
["[DND] Grab Nearest Handhold"] = {
406866,
},
["Percursos Temporais"] = {
415803,
},
["[DNT] Bolster"] = {
407134,
},
["Teleport to Safety [DNT]"] = {
407186,
},
["[DNT]Center Conduit Activate Visual"] = {
407824,
},
["Câmera de Eric"] = {
407901,
},
["Manto de Esporos Ondulante"] = {
408391,
},
["[DNT] Hellsteel Bunker Buster"] = {
408389,
},
["[DNT] Ping Wrathion - Mount Up"] = {
408663,
},
["[DNT] Ping Sabellian - Mount Up"] = {
408664,
},
["[DNT] Ping Wrathion's Mount - Start Flight Path"] = {
408910,
},
["Dummy Spell Event"] = {
409006,
},
["Q02 - Abandon/Complete"] = {
409187,
},
["Test Kill Credit Spell [DNT]"] = {
409318,
},
["Push Conversation [DNT]"] = {
409392,
},
["Cancelamento de Aura e Crédito de Abate do Visgo de Incenso"] = {
409529,
},
["Defensor de Brasathal"] = {
409735,
},
["Push Loot [DNT]"] = {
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
},
["[DNT] Cancel Control Aura"] = {
410151,
},
["Start Dig [DNT]"] = {
410211,
},
["Start Dig: Puzzle 24 [DNT]"] = {
410408,
410410,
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
["Start Dig: Puzzle 07 [DNT]"] = {
410523,
410525,
410974,
410976,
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
["Portões da Guarnição"] = {
410801,
},
["Madam Shadow's Grimoire Cancel [DNT]"] = {
410957,
},
["VFX"] = {
1219495,
},
["Cancel Auras [DNT]"] = {
1234704,
1240477,
},
["Evocar Matriz de Conhecimento Titânico"] = {
411293,
},
["Poeira de Cascalho"] = {
411484,
},
["Eye of Kilrogg Cancel [DNT]"] = {
411567,
},
["Arremesso de Cristal Vil"] = {
411571,
},
["Marcar Cupom da Caverna Comrpado"] = {
411572,
},
["Nuvem Fedida"] = {
411598,
},
["Odor Horroroso"] = {
411600,
},
["Anel da Ostentação Flamejante"] = {
411827,
411831,
411833,
411846,
},
["[DNT] Stink Cloud"] = {
411963,
},
["[DNT]Self Damage"] = {
412006,
},
["Cosmetic Visual [DNT]"] = {
412010,
412648,
},
["Soulstone Cancel [DNT]"] = {
412098,
413956,
},
["Feixe do Limpador de Impurezas"] = {
412301,
},
["Limpador de Impurezas"] = {
412315,
},
["Capitão-do-céu Kragg"] = {
412329,
},
["Terra Rompedora"] = {
412370,
},
["[DNT] Cancel Convo"] = {
412384,
412392,
412439,
},
["Subjugate Cancel [DNT]"] = {
412458,
},
["Contribuir com Resquício Radiante"] = {
415778,
431257,
431945,
442523,
},
["[DNT] Legion You Active Aura"] = {
412641,
},
["Clone Testing [DNT]"] = {
412741,
},
["Saco de Resíduos da Chama Sombria"] = {
412880,
},
["Saco Grande de Resíduos da Chama Sombria"] = {
412881,
},
["Carne e Osso"] = {
412916,
},
["Sem Rumo nas Nuvens"] = {
413167,
},
["Tacar!"] = {
413702,
},
["Conversão de Chamas"] = {
413840,
420056,
427135,
},
["[DNT] Oil Puddle Visual"] = {
413849,
},
["Party Imp Burning Rush [DNT]"] = {
413911,
},
["[DNT] To the Black Empire Timeway"] = {
413930,
},
["(DNT) Kill Credit: Leave the City (MA)"] = {
414052,
},
["(DNT) Darkmoon Faire Teleport - Periodic Trigger"] = {
414058,
},
["Summon Clue Morsels [DNT]"] = {
414126,
415774,
415973,
416308,
416347,
416626,
418366,
418693,
421560,
},
["Confluxo dos Percursos Temporais"] = {
414216,
},
["(DNT) Darkmoon Faire Teleport - Periodic Trigger - Org"] = {
414232,
},
["[DNT] Thorny Vine Visual"] = {
414596,
},
["Defendendo a Árvore"] = {
415512,
},
["Event Push [DNT]"] = {
1265401,
},
["Criatura do Sonho"] = {
416811,
420351,
424811,
429610,
434250,
},
["[DNT] Test Force Equip"] = {
416997,
},
["Limpar Balde d'Água"] = {
417331,
},
["[DNT] Cancel Scene"] = {
417398,
},
["Baú"] = {
417624,
418005,
418006,
418007,
418259,
418309,
418312,
418320,
418321,
418323,
418324,
418325,
418326,
418327,
418367,
418381,
418383,
418384,
418385,
418386,
418387,
418388,
418389,
418390,
420623,
420626,
420760,
420761,
421191,
421192,
423150,
423152,
423213,
423214,
423217,
423220,
423985,
423986,
424078,
424079,
424270,
424271,
424278,
424280,
428383,
428384,
},
["NAK Test Spell 6 [DNT]"] = {
417804,
},
["Espírito de Cooperação"] = {
417805,
},
["Deslocamento do Sonho"] = {
417809,
},
["Uma Amizade Previsível"] = {
417815,
},
["Amplificar Vida"] = {
418012,
},
["Evocar Árvore"] = {
418040,
418044,
418048,
424045,
},
["Brecha Temporal"] = {
418102,
},
["Contribuição"] = {
430030,
430032,
},
["[DNT] Final conversation complete"] = {
418409,
},
["[DNT] Gnolls Defeated"] = {
418594,
},
["Contribute A"] = {
418634,
418646,
418648,
},
["Contribute B"] = {
418660,
418661,
418662,
},
["Contribute C"] = {
418663,
418664,
418665,
},
["Contribute D"] = {
418666,
418669,
418672,
},
["Contribute E"] = {
418667,
418670,
418673,
},
["Contribute F"] = {
418668,
418671,
418674,
418675,
},
["Além do Limite"] = {
418683,
430849,
},
["Contribute G"] = {
418728,
418734,
418737,
},
["Contribute H"] = {
418788,
418800,
418801,
},
["Artefato Perdido no Tempo"] = {
419187,
},
["Colisão Planetária"] = {
419507,
},
["Bolha de Bravura"] = {
420589,
},
["[DNT] Remove 1 stack"] = {
419311,
},
["Substituição dos Óculos"] = {
419376,
},
["[DNT] Done"] = {
444992,
457884,
},
["Colocando Tomo"] = {
419967,
},
["Empacotando Almoços"] = {
420132,
},
["[DNT] Despawn"] = {
454196,
},
["Selo da Distorção"] = {
420492,
},
["Encarnação: Luniscante"] = {
420540,
},
["[DNT] Druid Totem Energy Release - COSMETIC"] = {
420607,
},
["[DNT] 10.2.0 Mount Unlock - Q2 - Fertilizer Complete Credit"] = {
420704,
},
["Chamar Quirósporo"] = {
420777,
420778,
},
["Chegada em Imersões"] = {
420786,
},
["[DNT] 10.2.0 Mount Unlock - Q3 - Scene Watch Phasing 1. Cover/Delay Spell"] = {
421103,
},
["[DNT] Depart Tyrhold"] = {
421123,
},
["Contribute I"] = {
421124,
421125,
421126,
},
["Contribute J"] = {
421129,
421130,
421132,
},
["Contribute K"] = {
421139,
421144,
421157,
},
["Contribute L"] = {
421150,
421151,
421154,
},
["Contribute M"] = {
421194,
421195,
421198,
},
["[DNT] Carpe Diem Complete Cancel Aura"] = {
421232,
},
["[DNT] Sylvan Slalom Abandon Cancel Aura"] = {
421237,
},
["Investida da Guarda de Tyr"] = {
421314,
},
["[DNT] Edge Area Trigger Visual"] = {
421504,
},
["Transition Info Dummy"] = {
421528,
},
["Ampola de Água do Poço Lunar"] = {
421612,
422282,
422298,
422314,
426003,
426004,
},
["[DNT]Yeet Area Trigger Visual"] = {
421657,
},
["Discutir Plano B"] = {
421678,
},
["Fuga do Percurso Temporal de Elisande"] = {
421680,
},
["Lilian guardian trigger"] = {
421885,
},
["Árvore Flamejante"] = {
424089,
},
["[DNT] AdvFlyDown"] = {
421943,
},
["Capture Point Timer [DNT]"] = {
421980,
},
["Depositando Ingrediente"] = {
422418,
422433,
422435,
},
["Rain Bubble Interact [DNT]"] = {
422194,
},
["Teleportal"] = {
422197,
422198,
422199,
422200,
422201,
422202,
422203,
422204,
422205,
422206,
422207,
422208,
422209,
422210,
422211,
422212,
422258,
},
["[DNT] Repairing The Bellows Cover"] = {
422281,
},
["Segurando Raiz Laranja"] = {
422391,
},
["Segurando Verduras Selvagens"] = {
422425,
},
["Anciente Ígneo"] = {
424313,
},
["Pena Potencializada"] = {
422509,
422510,
425095,
},
["Contribute N"] = {
423229,
423232,
423233,
},
["Contribute P"] = {
423307,
423308,
423309,
424004,
},
["Contribute O"] = {
423310,
423311,
423312,
},
["[DNT] Heal Flower Visual"] = {
423565,
},
["Tiro-certo"] = {
423703,
424254,
},
["Poço de cera"] = {
423931,
},
["Grilhão de Sombra Apertado"] = {
424812,
424830,
424832,
},
["Contribute Q"] = {
423998,
424001,
},
["[DNT]Area Trigger Visuals - Green Column of Light"] = {
424059,
},
["Convocar Somnigarra"] = {
424705,
424707,
},
["[DNT] 10.2.0 Mount Unlock - Druidic Totem - Remove Corrupting Flames"] = {
424722,
},
["Convocar Siritisco"] = {
424789,
424790,
},
["Sonhos Selvagens"] = {
424848,
},
["Pavor Demoníaco"] = {
424849,
},
["Sonhos Devastadores"] = {
424850,
427407,
},
["Augúrio Elemental"] = {
424851,
},
["Tenacidade de Kalimdor"] = {
424853,
},
["Reciclagem do Sonho"] = {
424854,
425127,
},
["Sonhos Subterrâneos"] = {
424855,
},
["[DNT] Dream Surge Diminishing Returns Reset"] = {
425342,
},
["Pluma Caída"] = {
425657,
},
["Passar Fôlego Renovado para Barra De Ações"] = {
425783,
},
["Collision Warning Trigger"] = {
425786,
},
["Test Target Cover Spell"] = {
426170,
},
["Marés de Kul Tiraz"] = {
426274,
},
["Bênção Selvagem de Zandalar"] = {
426276,
},
["Sussurros da Nortúndria"] = {
426279,
},
["Luz dos Reinos do Leste"] = {
426280,
},
["Traços da Nascente da Noite"] = {
426281,
},
["Maestria em Especiarias Pandarianas"] = {
426282,
},
["[DNT] Send Local Event"] = {
426499,
430757,
},
["10.2 Raid - Dream - Critter - Firelands Moth - JZM"] = {
426807,
},
["Enxame em Frenesi"] = {
427035,
},
["[DNT] Fungarian Mind Rot"] = {
427094,
},
["[DNT] Platform Portal Visual"] = {
427246,
},
["[DNT] Lightning Aura"] = {
427264,
},
["Fusão à Sombra"] = {
427411,
427442,
},
["Moruud"] = {
427798,
},
["[DNT] Test Conversation"] = {
428154,
},
["10.2.5 AA Technoscrying - Scenario - Step 6578 - Conversation - Hidden Runes Instructions"] = {
428536,
},
["10.2.5 AA Technoscrying - Scenario - Step 6195 - Conversation - Relic Analysis Instructions"] = {
428537,
},
["Arvorosos da Lua"] = {
428544,
},
["Poder da Natureza"] = {
428859,
428866,
449001,
},
["Partida da Superflorada"] = {
428931,
},
["[DNT] Special Attack Enable Aura"] = {
429094,
},
["Florescer Abundante"] = {
429215,
},
["Durabilidade da Natureza"] = {
429227,
},
["[DNT] Replay Conversation"] = {
429236,
463898,
},
["Expansividade"] = {
429399,
},
["Bênção da Dríade"] = {
429415,
},
["Sítio Grande - Escavação - Cabeça Falante"] = {
429439,
429441,
429448,
429452,
429453,
429458,
},
["Sítio Grande - Tecnomancia - Cabeça Falante"] = {
429440,
429447,
429449,
},
["Large Site - Generic - Talking Head"] = {
429442,
429444,
429454,
429455,
429456,
429457,
430353,
430354,
430356,
},
["Sítio Grande - Pesquisa - Cabeça Falante"] = {
429443,
429445,
429446,
429450,
429451,
},
["Sítio Grande - Prep para Chefe - Cabeça Falante"] = {
429465,
},
["Conversa/Crédito de Abate"] = {
429817,
},
["Berros Calcinantes"] = {
430444,
},
["[DNT] Rubble Spawn Trigger"] = {
430145,
},
["[DNT] Bone Pile Spawn Trigger"] = {
430233,
},
["[DNT] Knockback on Spawn"] = {
430997,
},
["[DNT] Credit"] = {
1286312,
},
["Instruções do Caminho da Água"] = {
431824,
},
["Bênção do Luminar"] = {
431963,
},
["Disfarce de Pato"] = {
437723,
437729,
437731,
437735,
437736,
437738,
1292630,
},
["Training Spell - Kill Credit"] = {
432808,
},
["Testar Categoria de Alquimia"] = {
432817,
},
["Cristalização"] = {
433666,
433667,
433668,
433670,
433673,
},
["Onda Onírica"] = {
433831,
},
["Crystal Cover Just for Spell FX [DNT]"] = {
433876,
},
["Poder do Sonho"] = {
434220,
},
["[DNT] Ping Guardian"] = {
441389,
445939,
448320,
448945,
1238268,
1261479,
1268968,
},
["[DNT] Teleport Out Of Scenario"] = {
434515,
},
["Auxílio das Corventas"] = {
465354,
},
["[DNT] Kill Credit Clay"] = {
435098,
435529,
436300,
},
["[DNT] Kill Credit Combine Honey + Clay"] = {
435345,
},
["Soro do Prazer Irrestrito"] = {
435487,
},
["Cinto de Ampolas"] = {
435496,
},
["[DNT] Kill Credit Throw Honey"] = {
435561,
},
["Borrifo de Gigante da Montanha"] = {
436273,
},
["Espalhar Vaga-lumes"] = {
436591,
},
["Zezé Investiga a Usina de Força"] = {
436716,
},
["<DNT> Spawn Portal"] = {
436755,
},
["[DNT] Brew Pick Ups"] = {
436846,
},
["Blasfemita Dormente"] = {
437034,
},
["Final do Teleporte"] = {
437038,
},
["Ornamentos"] = {
437127,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Quest Accept Conversation"] = {
437536,
},
["Enviar Ping para Criatura com StringID perto de você"] = {
437548,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Station Conversation 1"] = {
437588,
},
["Zezé ZZ Investiga a Sala de Tubulação"] = {
437667,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Pipe Room Conversation"] = {
437672,
},
["Cancelamentos de Guardião"] = {
437706,
},
["[DNT] Fire Explosion"] = {
438448,
},
["NPC Teleport [DNT]"] = {
438664,
},
["[DNT] Endless Possbility Fixup Flag Account Quest"] = {
439032,
},
["Classe - Cavaleiro da Morte - Evocar - Fera Sangrenta"] = {
439193,
},
["Abandon ZZ Vehicle and Return [DNT]"] = {
439402,
},
["Convocar Cavalgaventos"] = {
439433,
},
["Resíduo Devorador"] = {
439569,
},
["Falar com Vanathia"] = {
439805,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe Ingress 1 Taxi"] = {
440512,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe Ingress - FPath Version"] = {
440535,
},
["[DNT] Drop Loot In Place"] = {
440587,
},
["Pink Elekk Aura Cancel"] = {
440686,
},
["Feromônios Fortificantes"] = {
441015,
},
["Feromônios Rançosos"] = {
441019,
441021,
},
["[DNT]Send Event - Ping Kalecgos and Cindrethresh to Walk"] = {
441102,
},
["Perturbado"] = {
460927,
},
["<DNT> Start Private Conversation"] = {
441509,
},
["Pata Molhada Lembrado"] = {
449777,
},
["[DNT] Summon Monster"] = {
441650,
441712,
441755,
441998,
441999,
447531,
448083,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - Defunct Golem Interact"] = {
441768,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G1 - Final Wave Ready"] = {
441797,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G2 - Final Wave Ready"] = {
441828,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G1 Ping to ZZ Interact"] = {
441831,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G2 Ping to ZZ Interact"] = {
441832,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G4 Ping to ZZ Interact"] = {
441834,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G3 - Final Wave Ready"] = {
441836,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G4 - Final Wave Ready"] = {
441837,
},
["Buscando"] = {
1226635,
},
["<DNT> Placeholder Text"] = {
442137,
},
["<DNT> Placeholder text"] = {
442160,
},
["Saída Próxima Aleatória"] = {
442361,
},
["Jaula de Sinistrama"] = {
442457,
},
["11.0 Z2 - Max Level - Climax - PERSONAL - War Golem Awaken"] = {
442937,
},
["teste de missão marcada"] = {
443474,
},
["[DNT] Kill Credit Sheep"] = {
443822,
},
["Teleport to Hillside [DNT]"] = {
444006,
},
["Stay a While [DNT]"] = {
1235106,
1240473,
1252763,
},
["<DNT> Start Conversation"] = {
1226931,
},
["[DND]Kill Credit"] = {
445022,
},
["[DNT] Blood Shader"] = {
445499,
},
["[DNT] Despawn Summons"] = {
1263413,
},
["[DNT] Clear Auras"] = {
1251808,
1284517,
},
["<DNT> Area Trigger"] = {
463669,
},
["[DNT] Shine On"] = {
445859,
},
["Deixar Esfera de Sombras"] = {
446626,
},
["[DNT] Cracker Open Visual"] = {
446795,
},
["<DNT> Test"] = {
447052,
},
["[DNT] Kill Credit Scanner 1"] = {
447449,
},
["[DNT] Kill Credit Scanner 2"] = {
447450,
},
["[DNT] Kill Credit Scanner 3 Containment Break"] = {
447451,
},
["[DNT] Activate Scanner"] = {
447518,
},
["[DNT] Deactivate Scanner"] = {
447536,
},
["Batenaz Roliço"] = {
447969,
},
["Portal para a Inframina"] = {
474404,
},
["Monstro Medonho"] = {
448382,
},
["Teleport to Starting Loc [DNT]"] = {
448423,
1248296,
},
["11.0 Z2 - Max Level - Q8 - PING - Zee-Zee Stationary - Quest Accept Conversation"] = {
448486,
},
["GUR Port (DNT)"] = {
448802,
448806,
},
["[DNT] Ping Haranir"] = {
448951,
},
["Luz Radiante"] = {
449686,
449720,
},
["Coleta de Pertences de Terrano"] = {
449150,
},
["Dagran - Para o Veio das Sombras - Aceitar Missão"] = {
449241,
},
["[DNT] Spy Trail"] = {
449408,
},
["Pronto para o Bote"] = {
449538,
},
["[DNT] 11.0 Z1 - Guarding Against Quest Cheaters (RPS)"] = {
449688,
},
["Erupção Ácida"] = {
462555,
},
["Viveiro"] = {
473232,
},
["Rocha Ígnea"] = {
450741,
450742,
450744,
},
["[DNT] Grant Kill Credit"] = {
457355,
},
["Pandemônio Presente"] = {
452188,
},
["Beemote Sombrio"] = {
451417,
},
["Conduítes Abissais"] = {
451802,
},
["Chave Rara da Imersão da Assembleia do Fosso comprada"] = {
451846,
},
["Zezé Religa a Usina de Força"] = {
452088,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Station Conversation 2"] = {
452089,
},
["[DNT] Activate Console"] = {
452426,
},
["[DNT] Deactivate Console"] = {
452427,
},
["[DNT]Dead Red Dragon"] = {
452549,
},
["Water Pulse Trap (DNT)"] = {
452672,
},
["[DNT]Dead Red Dragon Center"] = {
452751,
},
["Call Down Beam Visual"] = {
453033,
},
["Placeholder"] = {
461147,
461148,
},
["Awful [DNT]"] = {
453378,
},
["Poor [DNT]"] = {
453380,
},
["Ok [DNT]"] = {
453382,
},
["Good [DNT]"] = {
453383,
},
["Marca do Erradicador"] = {
454673,
454677,
},
["Acordes Radiantes"] = {
454043,
},
["[DNT] Lava Pit Visual"] = {
454284,
},
["Urrar"] = {
1264632,
},
["Bando Skardyn - Impacto no Solo da Investida com Salto"] = {
454678,
},
["Can See Lynx Treasure [DNT]"] = {
454713,
},
["Cat on a Walk [DNT]"] = {
454717,
},
["[DNT] Kill Credit Scanner 3"] = {
454800,
},
["Montar no Fio"] = {
455092,
},
["[DNT] Collect Page"] = {
455151,
},
["[DNT] Kill Credit Golf Ball"] = {
455208,
},
["[DNT] Bunny Ping"] = {
455235,
},
["[DNT] Deepsflayer Patrol Ping Spell"] = {
455592,
},
["[DNT] Clear Quest - Go Take Candle!"] = {
455880,
},
["[DNT] Collect Fragment"] = {
457197,
},
["[DNT] Unseeming Enemy Active Aura"] = {
457261,
},
["[DNT] Nizrek Trail"] = {
457523,
},
["Cuspir Globos d'Água"] = {
457565,
},
["11.0 Z1 - Max Level - Spell - TEST (RPS)"] = {
458495,
},
["Egg Swell (DNT)"] = {
458906,
},
["Caixa Lacrada"] = {
459063,
},
["[DNT] Dome Visuals"] = {
459226,
},
["[DNT] Ritual Summoning VFX"] = {
459298,
},
["[DNT] Lich Spawn Visuals"] = {
459301,
},
["Parar de Escalar"] = {
459357,
},
["Cosmetic - Slime Trash"] = {
459645,
},
["(DNT) Credit for Map Choice"] = {
459967,
},
["Crafting Order - Kill Credit"] = {
460118,
},
["[DNT] Activate Dummy Scanner"] = {
460318,
},
["[DNT] Deactivate Dummy Scanner"] = {
460319,
},
["Teleport to Station [DNT]"] = {
460650,
},
["Brilhar"] = {
460972,
},
["Teleport to Undermine [DNT]"] = {
461277,
},
["Create Pamphlet [DNT]"] = {
461445,
},
["Lendo Panfleto"] = {
461448,
},
["Centelha dos Legados"] = {
462005,
},
["Seta de Fragmento Gélido"] = {
462006,
},
["[DNT][DNT] Remove Mail Aura"] = {
462013,
},
["Seta Farpada"] = {
462017,
},
["Exsudação"] = {
462327,
462332,
468485,
},
["[DNT] Thoughtful Pursuits - Give Crystal Ocular Lenses"] = {
462420,
},
["[DNT] Thoughtful Pursuits - Give Thought Calculating Apparatus"] = {
462446,
},
["[DNT] Thoughtful Pursuits - Give Downy Helmet Liner"] = {
462448,
},
["Paviozinho"] = {
462733,
},
["Inside Bay - Teleport to Pipe 1 [DNT]"] = {
463239,
},
["[DNT] Collect Projection"] = {
463292,
},
["[DNT] Grant Talent"] = {
463326,
},
["Revivificador de Rocha"] = {
463623,
463947,
1216896,
},
["Limite da Visão"] = {
463508,
},
["Tempo Fragmentado"] = {
464041,
},
["Feitiço de Conclusão de \"O que há de mais fino\""] = {
464045,
},
["[DNT][DNT] Rep with Meerah"] = {
464069,
},
["[DNT][DNT] Reset Rep with Meerah"] = {
464077,
},
["[DNT] Floating Projections Jumpad Visuals"] = {
464167,
},
["[DNT] Stay Awhile"] = {
1286646,
},
["Seleção Eletromagnética"] = {
464589,
465453,
},
["Continuar"] = {
1285473,
},
["[DNT] Burning Oil"] = {
464977,
},
["Dízimo de Sangue"] = {
1306727,
},
["Definir Dados"] = {
465259,
465260,
469068,
472943,
474254,
1219674,
1220451,
1220452,
1220453,
1225241,
1226447,
},
["Aspirador de Ânima"] = {
465336,
1221227,
1249897,
1249905,
},
["[DNT]Ping Alveria to Fight"] = {
466645,
},
["Contribuir com a Grota do Calafrio"] = {
465565,
},
["Contribuir com o Escoadouro"] = {
465572,
},
["Contribuir com o Covil Inundado"] = {
465574,
},
["[DNT][DNT] Rep with Flynn"] = {
465673,
},
["Evocar Hiena Ignóbil"] = {
465711,
},
["Evocar Pássaro Cadáver"] = {
465712,
},
["Dummy plant attack"] = {
465852,
},
["name :D"] = {
466082,
},
["[DNT] Lightning Floor Visuals"] = {
466120,
1225007,
},
["Assumindo o Comando"] = {
466433,
},
["[ph] Detonate Bomb"] = {
466497,
},
["[DNT]Cancel Faerin Summon After Fight"] = {
466705,
},
["Deus Antigo"] = {
466712,
467277,
467284,
472348,
1237902,
},
["[DNT] Push Loot: Decoded Notes"] = {
467039,
},
["Mochila a Jato Experimental"] = {
467295,
},
["Pintador de Alvo N.U.C.L.E.A.R."] = {
467516,
471518,
},
["[DNT] Tracking Quest: Learn where to go"] = {
468126,
},
["[DNT] Tracking Quest: Learn Cooktholomew's Real Name"] = {
468127,
},
["[DNT] Push Loot: Case Notes for Pirate Gastronomy"] = {
468130,
},
["Prestes a Estourar"] = {
468549,
},
["Balloon Burst (DNT)"] = {
468718,
1213237,
1213262,
1213264,
1213265,
1213266,
1213267,
1213293,
1213294,
1213295,
1213296,
},
["[DNT] Push Loot: Lost & Found Chest"] = {
468742,
},
["[DNT] Abandoned Quest: Lost & Found"] = {
468937,
},
["[DNT] Remove Item: Well-Worn Journal"] = {
468992,
},
["[DNT] Remove Item: Jade Amulet"] = {
469007,
},
["[DNT] Remove Item: Potion Bottle"] = {
469013,
},
["[DNT] Remove Item: Mechanical Mouse"] = {
469018,
},
["[DNT] Remove Item: Ivory Locket"] = {
469019,
},
["[DNT] Tracking Quest: Learn Where Cooktholomew Bunked from Kelsey"] = {
469419,
},
["[DNT] Tracking Quest: Learn Where Cooktholomew Bunked from Mrs.G"] = {
469423,
},
["Excesso de Hype..."] = {
469662,
},
["[DNT] Blood Stain Visual"] = {
469826,
},
["Give Lime [DNT]"] = {
469973,
},
["Creme para Pulgas"] = {
470238,
},
["Bagunça!"] = {
470253,
},
["Gallywix"] = {
1223277,
1223363,
1223393,
1223406,
1223408,
1225712,
1225720,
1225721,
1225722,
1229312,
},
["Mecanonúcleo Goblínico"] = {
470674,
},
["<DNT> Knockback"] = {
470751,
},
["Desaparecer Drone"] = {
471410,
},
["[DNT] Ambush Jump"] = {
471540,
},
["Mergulho Fásico"] = {
1232207,
},
["Mirada de Xal'atath"] = {
471606,
471635,
471641,
472453,
472463,
472471,
472472,
472492,
472493,
},
["Salva Celestial"] = {
472881,
1214831,
},
["[DNT] Biker Weapons Destroyed Kill Credit"] = {
471639,
},
["Modificador de Escala 95-105%"] = {
471891,
},
["[DNT] Ping Bargus"] = {
472690,
},
["[DNT][DNT] Desolace Credit Check"] = {
472205,
},
["Moeda"] = {
1251296,
1251591,
1254073,
},
["[DNT] Geological Report"] = {
473301,
},
["[DNT] Technician Report"] = {
473305,
},
["[DNT] Botanical Report"] = {
473306,
},
["Difusor de Feromônios"] = {
473352,
474033,
},
["Portal para Cerro Oeste"] = {
473366,
},
["Campo Minado"] = {
473415,
},
["Ativando Console - Lançamento da IA"] = {
473749,
},
["Usar Força - Lançamento da IA"] = {
473783,
},
["Ativando Matriz de Defesa do Caos"] = {
473917,
},
["[DNT]Void Wall"] = {
474358,
},
["[DNT] Knockup Hole Cosmetics"] = {
474409,
},
["[DNT] zzVO - Test"] = {
474445,
},
["Companheiro Solitário"] = {
474747,
474751,
},
["[DNT] Ping Nearby"] = {
1214074,
1223228,
1237126,
},
["[DNT] Conveyor Area Trigger Visual"] = {
1213468,
1213472,
1213475,
},
["Presença Espiritual"] = {
1213779,
1213780,
1250990,
1265128,
},
["Learn Warband Scene Test"] = {
1214228,
},
["Arthas Transform [DNT]"] = {
1214456,
},
["Amplificador de Mecanúcleo"] = {
1216035,
1216036,
},
["Push Test (DNT)"] = {
1215069,
},
["RTC - Cancel All Player Actions (DNT)"] = {
1215070,
},
["Limolã Encharcada"] = {
1215759,
},
["Megamagnetização"] = {
1216504,
},
["[DNT] Party Zone Visual - White"] = {
1216715,
},
["Travessia da Fissura"] = {
1216723,
},
["[DNT] Oil Canister Soak Visual"] = {
1216736,
},
["[DNT] Party Zone Visual - Rainbow"] = {
1216766,
},
["Pulsar do Caos"] = {
1216821,
},
["Memórias de Eitrigg"] = {
1217534,
},
["Área de Expulsão"] = {
1224082,
},
["[DNT] Ballista Missiles"] = {
1218602,
},
["Anunciante do Oásis"] = {
1219196,
},
["Q4 Complete [DNT]"] = {
1219259,
},
["Pompous Mage Add Name Override Refresh [DNT]"] = {
1219335,
},
["Buzina"] = {
1219600,
1219601,
1219602,
1219603,
1219604,
},
["Enter Phase Diving"] = {
1219692,
},
["Exit Phase Diving"] = {
1219701,
1233909,
},
["11.2.7 - Horde Housing District - Test Endeavor - Reset Gather Quest - (JKM)"] = {
1220374,
},
["Protocolo: Expurgar"] = {
1224420,
},
["[DNT] Eject Landro"] = {
1221737,
},
["Ping Aggro (DNT)"] = {
1221229,
1238237,
1244207,
1246620,
1249283,
1249320,
1270884,
1286466,
},
["Ping Fans (DNT)"] = {
1221346,
},
["Ping Fans Start (DNT)"] = {
1221349,
},
["Onboarding Training Spell Grants Kill Credit (DAS)"] = {
1221682,
},
["Onboarding Training Spell Starts Convo (DAS)"] = {
1221723,
},
["Onboarding Training Spell Starts Convo and Kill Credit (DAS)"] = {
1222790,
},
["Mordidas Frenéticas"] = {
1311850,
},
["RTC Complete [DNT]"] = {
1223142,
1224207,
1235137,
},
["Teleport to Eagle Temple [DNT]"] = {
1223836,
},
["Inside Cave [DNT]"] = {
1223864,
},
["[DNT] Lightning Torrent Precast Area Trigger Visual"] = {
1224439,
},
["Respirômetro"] = {
1224700,
1271613,
1271614,
1271615,
1289396,
},
["Escolher Área"] = {
1225400,
},
["Travessia Fásica"] = {
1232328,
1247601,
},
["Cancel Scene 01 (DNT)"] = {
1225422,
},
["Cancel Guardian (DNT)"] = {
1225432,
1225609,
1294104,
},
["Abandon Q08 (DNT)"] = {
1225433,
},
["Pescador do Abismo"] = {
1225598,
},
["[DNT] Kid Reading Map"] = {
1225959,
},
["Gosma Devoradora"] = {
1225974,
1303526,
},
["[DNT] Q02ab Turn In Event"] = {
1227027,
},
["Enviar Ping a Leona - Ramon'ta derrotado"] = {
1227575,
},
["Modificador de Escala 200-300%"] = {
1227630,
},
["Cancel combat target (DNT)"] = {
1227646,
},
["Espreitador de Alvo de Revés"] = {
1227698,
},
["Prey Hunt Meter - Periodic Aura [DNT]"] = {
1227769,
1230202,
1231637,
},
["Invasores do Além"] = {
1227786,
},
["Sem Desafio"] = {
1227787,
},
["Precipitação do Ritual"] = {
1227951,
1227952,
1227953,
},
["Desprendido"] = {
1227956,
},
["Prey Hunt Meter - Proc Trigger [DNT]"] = {
1228514,
1230259,
1231643,
},
["Íris Focalizadora Prismática"] = {
1252411,
},
["Event send if Condition Met and Cancel Timepiece Aura [DNT]"] = {
1230591,
},
["Nulabomba - Passar por Cima"] = {
1230622,
},
["Modificador de Escala 105-130%"] = {
1231038,
},
["Energia Desprendida"] = {
1231043,
},
["Enemy Aura Test"] = {
1231089,
},
["Ping the Void Elf for Credit and Clone Scene"] = {
1232319,
},
["Kal'shin"] = {
1232635,
},
["Enviar Ping para Arator dar Suporte ao Elfo Caótico"] = {
1232531,
},
["Recuperar Tecnologia Roubada"] = {
1232984,
},
["Dispositivo de Informações Seguras Confiável"] = {
1233261,
},
["Test Spell (BJS)"] = {
1233420,
},
["Processamento de Madeira"] = {
1233580,
},
["Trocar Frutinhas"] = {
1233612,
},
["Wind Visual"] = {
1233875,
},
["Disfarce de Mascote Atrativo"] = {
1234072,
},
["[DNT] Cosmetic Plant"] = {
1234218,
},
["11.2 Delves - Kobolds01 - V04 - Void Bubble: Spell Visual (Hufton)"] = {
1234296,
},
["Cancel Scene 02 (DNT)"] = {
1234829,
},
["Cancel Scene 03 (DNT)"] = {
1234838,
},
["[DNT] End Run"] = {
1315703,
},
["Medidas Providenciais"] = {
1235067,
},
["Complete Q08 (DNT)"] = {
1235051,
},
["Naval"] = {
1235081,
},
["Cancel All Scenario Auras [DNT]"] = {
1235285,
},
["[DNT] Ccsmetic Fire"] = {
1235695,
},
["Pilar Etéreo"] = {
1235778,
1235835,
},
["Acionar Defesas"] = {
1236096,
1236113,
1236114,
1236117,
},
["Tracking Quest (DNT)"] = {
1236533,
},
["Superfloração"] = {
1237200,
},
["[DNT] Phased Souls"] = {
1237927,
},
["Captured Cultist (DNT)"] = {
1239163,
},
["Aprender Brinquedo: Eco de Xal'atath, a Lâmina do Império Negro"] = {
1239110,
},
["Erupção Cromática"] = {
1239387,
},
["[DNT] In Plot"] = {
1239847,
},
["Ping Paladin (DNT)"] = {
1240039,
},
["[DNT] Is in OC Delve"] = {
1240093,
},
["Destruição Total"] = {
1265978,
},
["Placa de Éter"] = {
1241382,
},
["Teleporte do Pórtico Tremeluzente"] = {
1241112,
},
["[DNT] Modify Gravity"] = {
1241422,
},
["11.2 - Renown - Renown UI Unlock"] = {
1241660,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Interact (Hufton)"] = {
1242183,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Part 3 Interact (Hufton)"] = {
1242369,
},
["12.0 Delves - DevouringHost01 - V01 - Barricade: Part 3 Interact (Hufton)"] = {
1242370,
},
["Ping Abandon (DNT)"] = {
1242417,
},
["Enviar Ping a Arator para Retornar de Missões"] = {
1242544,
},
["[DNT] Reuse Me"] = {
1242624,
},
["Bênção: Pedrada da Vitória"] = {
1273359,
},
["Bênção: Pedrada da Caçada"] = {
1273360,
},
["Bênção: Pedrada do Fogo"] = {
1273361,
},
["Bênção: Pedrada da Guerra"] = {
1273362,
},
["Teleporte Fásico"] = {
1243437,
1243438,
1243439,
1243441,
1243442,
1243444,
1243445,
1250106,
},
["[DNT] AICast - Phase-Port"] = {
1243878,
1243884,
1243886,
1243888,
1243889,
1243891,
1243895,
1243896,
},
["Kristy Test"] = {
1244185,
},
["Pipe Test Repro"] = {
1244375,
},
["Natureza em Fúria"] = {
1245149,
},
["[DNT] Luke Test AT Create"] = {
1244968,
},
["[DNT] Ping Blooming Corpse"] = {
1245133,
},
["Dispositivo Arcano Improvisado"] = {
1245134,
1283899,
1284488,
},
["Pipe Test Repro Copy 1"] = {
1245401,
},
["Pipe Test Repro Copy 2"] = {
1245403,
},
["[DNT] K'aresh Fox Noise"] = {
1245435,
},
["[DNT] Culling Malganis Convo Trigger - Conversation"] = {
1245533,
},
["[DNT] Culling Malganis Convo Trigger"] = {
1245534,
},
["Extrato Torturante"] = {
1252451,
},
["Ação de Empurrar Definida para Visitante Gnomecânico"] = {
1246311,
},
["Dream Burst - Periodic [DNT]"] = {
1246650,
},
["Chá de Brumaflora"] = {
1246776,
},
["Flecha Lancinante"] = {
1247197,
},
["Sob Proteção da Natureza"] = {
1247255,
},
["Tambor dos Vínculos Renovados"] = {
1247625,
1247626,
1247627,
1247628,
},
["11.2 Delves - Ethereals01 - V03 - Energy Pipe: Uninteractable Script (Hufton)"] = {
1247906,
},
["Coletar Frutinhas"] = {
1254962,
},
["[DNT] Cancel Trail 01"] = {
1248110,
},
["[DNT] Cancel Trail 02"] = {
1248202,
},
["[DNT] Cancel Trail 03"] = {
1248203,
},
["[DNT] Cancel Trail 04"] = {
1248204,
},
["[DNT] Waves On"] = {
1301745,
},
["[DNT] Cosmetic AreaTrigger"] = {
1249598,
},
["Valeera Test Add Rep"] = {
1249855,
},
["Teleport to Docks Start[DNT]"] = {
1249976,
1290057,
},
["Cheio de Enguias Elétricas"] = {
1250406,
},
["[DNT] Release Eel Missile"] = {
1250496,
},
["[DNT] Summon Cosmetic Eel"] = {
1250497,
},
["Ping Repeat Path (DNT)"] = {
1250649,
},
["Comer um Lanchinho"] = {
1250723,
},
["Cancel {DNT}"] = {
1251117,
},
["Amostras de Defesa"] = {
1251344,
},
["Visão de Russula"] = {
1251679,
},
["Matriz de Proteção de Pedra do Caos"] = {
1252022,
},
["Dispensar Tomo"] = {
1252088,
},
["Ping RP (DNT)"] = {
1252113,
1269293,
1269295,
1269299,
1271670,
},
["Aspirador Biológico"] = {
1252799,
},
["Rosé Gargalhante de Sheri"] = {
1253300,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Circle Visual"] = {
1254047,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Hide - Circle Visual"] = {
1254049,
},
["Colapso da Singularidade"] = {
1254159,
},
["Projeção de Chamas"] = {
1255547,
},
["Caosporte"] = {
1255858,
},
["[DNT] Player Count Threshold 01 - Cancel"] = {
1256072,
},
["[DNT] Player Count Threshold 02 - Cancel"] = {
1256073,
},
["[DNT] Player Count Threshold 03 - Cancel"] = {
1256074,
},
["[DNT] Player Count Threshold 04 - Cancel"] = {
1256075,
},
["[DNT] Player Count Threshold 05 - Cancel"] = {
1256076,
},
["[DNT] Harbinger Conversation"] = {
1256250,
},
["[DNT] Harbinger Cover"] = {
1256251,
},
["[DNT]  About the Radiant Song Conversation"] = {
1256264,
},
["Nulimaré"] = {
1256629,
},
["[DNT] Arrival in Dornegal/Coreway Conversation"] = {
1256332,
},
["[DNT]  Post echoes of compassion/Pre-Rookery Conversation"] = {
1256343,
},
["[DNT] Post Rookery Nerubian attack conversation"] = {
1256347,
},
["[DNT] To Taelloch"] = {
1256361,
},
["[DNT] Next Move/Find the Foreman"] = {
1256362,
},
["[DNT] Highspeakers Secret/Into the Machine"] = {
1256363,
},
["[DNT] Ringing Deeps Ending"] = {
1256516,
},
["[DNT] To Mereldar"] = {
1256529,
},
["[DNT] Pre Rise of the Reckoning"] = {
1256532,
},
["[DNT] to the Weaver's lair conversation"] = {
1256536,
},
["[DNT] back to Dornegal conversation"] = {
1256541,
},
["[DNT] Ansurek 2.5d"] = {
1256659,
},
["[DNT] Ansurek Story mode conversation"] = {
1256675,
},
["[DNT] Pre Boardroom Cinematic"] = {
1256719,
},
["[DNT] Post Boardroom Cinematic"] = {
1256720,
},
["[DNT] To K'aresh Conversation"] = {
1256724,
},
["[DNT] To Reshii Ribbons Conversation"] = {
1256728,
},
["DNT - Kill Credit"] = {
1256731,
},
["[DNT] More Reshii Ribbons Conversation"] = {
1256733,
},
["[DNT] Manipulated Wastelander Conversation"] = {
1256745,
},
["[DNT] Like a Knife Through Aether Conversation"] = {
1256756,
},
["Template - Trinket - Use"] = {
1256791,
},
["Dádiva de Aln'sharan"] = {
1256801,
},
["Coletar Sorte-sim"] = {
1257162,
},
["[DNT] Summon Drust Native Female"] = {
1257205,
},
["[DNT] Summon Drust Realm Monster"] = {
1257174,
1257201,
},
["[DNT] Pre Dawntower Conversation"] = {
1257594,
},
["[DNT] Post Rise of the Reckoning"] = {
1257645,
},
["[DNT] Post Into a Skittering City conversation"] = {
1257659,
},
["Housing Teleport (DNT)"] = {
1263365,
},
["Recompensa de Sorte-sim"] = {
1258346,
},
["[DNT] Teleport to Seeker Waiting Room"] = {
1260595,
},
["[DNT] Teleport to Tower Entrance"] = {
1260600,
},
["[DNT] Teleport to Hider Start"] = {
1260621,
},
["Bibelô do Comissário"] = {
1260809,
1260815,
},
["Enviar Ping a Leona - Ravenor foi derrotado"] = {
1261722,
},
["[DNT] Death of Hakkar Convo Trigger - Conversation"] = {
1261819,
},
["[DNT] Death of Hakkar Convo Trigger"] = {
1261820,
},
["[DNT] End Convo Trigger - Conversation"] = {
1261855,
},
["[DNT] Q05 End Convo Trigger"] = {
1261856,
},
["Kaiju Egg Visual"] = {
1261924,
},
["[DNT] WQ 12 - Completion"] = {
1261977,
},
["[DNT] Ping End Leona"] = {
1262027,
},
["Adicionar Pétalas de Sangue à Mistura"] = {
1262104,
},
["Decorating Mode (DNT)"] = {
1263381,
},
["Semente Suavemente Reluzente"] = {
1263648,
},
["Misterioso"] = {
1263918,
},
["Cosmetic - Unicorn Bunny"] = {
1264081,
},
["Auxílio de Nalorakk"] = {
1264172,
1266573,
1266574,
},
["Vehicle Touchdown [DNT]"] = {
1264313,
},
["Conceder Reputação"] = {
1264371,
},
["[DNT] Chest Looted Event"] = {
1264814,
},
["Aprisionando"] = {
1265545,
},
["12.0 Devourer - LLS - Q06 - Leona Returns Conversation + Scene"] = {
1266259,
},
["Skybridge Air Defense (DNT)"] = {
1266276,
1266277,
},
["Teleportar da Torre de Treinamento de Camuflagem e Captura"] = {
1266422,
},
["Teleportar para Torre de Treinamento de Camuflagem e Captura"] = {
1266429,
},
["[DNT] Summon Sparring Partner"] = {
1266588,
},
["[DNT] Clear Hole 1"] = {
1266567,
},
["[DNT] Ping Past Amani"] = {
1266569,
},
["[DNT] Clear Hole 2"] = {
1266575,
},
["[DNT] Clear Hole 3"] = {
1266576,
},
["Auxílio de Akil'zon"] = {
1266613,
},
["Auxílio de Jan'alai"] = {
1266615,
},
["[DNT] Ping Child"] = {
1266639,
},
["Ovo da Nascente do Sol"] = {
1266795,
},
["Sopro de Jan'alai"] = {
1269342,
1273039,
1275803,
1306269,
},
["[DNT] Teleporting"] = {
1267156,
},
["Aura do Visual de Rachadura"] = {
1268951,
},
["[DNT] Ping Big Mon"] = {
1268991,
},
["[DNT] Vulpera Squad Spawner Spell"] = {
1269075,
},
["[DNT] Double Charge Generic"] = {
1269114,
},
["[DNT] Aelric Puppetshow conversation"] = {
1269941,
},
["[DNT] Ping Combat Leona"] = {
1271238,
},
["Vórtice Estelar"] = {
1272603,
},
["Provisões para a Tempestade do Caos"] = {
1272997,
},
["Essenciais de Fim de Jogo"] = {
1272998,
},
["Mod Scale 90-110% + Illusion Cosmetic"] = {
1273079,
},
["Heranças de Atal'Aman: Aljava"] = {
1273365,
},
["Coleta de Incenso"] = {
1276079,
},
["Estouro da Vitoriosa"] = {
1276175,
},
["Estouro do Emboscador"] = {
1276176,
},
["Estouro do Berserker"] = {
1276180,
},
["12.0 [DNT] OLD (JKP)"] = {
1276290,
},
["[DNT] Anu'shalla, Shadow's Guidance Unlocked"] = {
1276806,
},
["Precipitação Peçonhenta"] = {
1277665,
1277666,
},
["Orientação de Lindormi"] = {
1284818,
},
["(DNT) Post Arcantina TLS Event"] = {
1278760,
},
["12.1 Delves - Fungarians03 - V04 - Intro NPC: Interact Spell"] = {
1279112,
},
["[DNT] Voidling Shader"] = {
1279439,
},
["[DNT] 12.0 Prey First Four Hunts Bonus Anguish"] = {
1279779,
},
["Fagulhas Florais"] = {
1280273,
},
["[DNT] Build Hex Brazier"] = {
1280303,
},
["Derramamento Tóxico"] = {
1291497,
},
["Caminhada da Visão"] = {
1280882,
},
["[DNT] On Complete"] = {
1280920,
},
["[DNT] Ping Ambush"] = {
1281122,
},
["Teleportar para o Ninho do Mestre"] = {
1281818,
1281819,
},
["Housing - Area Trigger Visuals - Medium Plot"] = {
1282351,
},
["Fonte Ofídica Sombria"] = {
1283829,
},
["Fonte Ofídica Ardente"] = {
1283830,
},
["Fonte Ofídica que Sangra"] = {
1283831,
},
["[DNT] Collected one lost animal"] = {
1285004,
},
["[DNT] Remove collected one lost animal aura"] = {
1285009,
},
["Examinado"] = {
1285677,
},
["Evocar Espectros"] = {
1285973,
},
["Play movie [DNT]"] = {
1286104,
1286122,
1286160,
1298000,
},
["Generator - Aqir Larva - Mature Action Set"] = {
1286245,
},
["[DNT] Ping Memory Amani"] = {
1286666,
},
["Cancelar Teleporte para Local Seguro"] = {
1287093,
},
["[DNT] Ping Amani at Battle Start"] = {
1287169,
},
["Teleport Normal (DNT)"] = {
1287348,
1287349,
},
["Teleport Far Away (DNT)"] = {
1287352,
},
["Sortear Nome Aleatório"] = {
1287698,
},
["Comerciante da Vizinhança"] = {
1287729,
1287783,
},
["Gêmeos"] = {
1288046,
},
["[DNT] Diver - Fresh Start"] = {
1288215,
1288216,
1288220,
},
["[DNT] Cast spells"] = {
1288516,
1289567,
1289571,
1289578,
},
["Pira de Fogo"] = {
1289219,
},
["Barreira Peçonhenta"] = {
1289294,
},
["Locate Prey Cancel [DNT]"] = {
1289418,
1329160,
},
["[DNT] Aol'ggin to Tekkan - After Wave"] = {
1289525,
},
["Apanhador de Almas"] = {
1290327,
1290627,
1290630,
},
["[DNT] Area Visuals"] = {
1290391,
1290461,
1290465,
},
["[DNT] Void Creature Portal Pointer"] = {
1290781,
},
["Gelo Perfurante"] = {
1297952,
},
["Baque Poderoso"] = {
1311871,
},
["Canteiro de Cogumolas"] = {
1297800,
},
["[DNT] PushLoot + Cancel Participation Aura"] = {
1292676,
1299108,
},
["[DNT] Summon Canoe"] = {
1294113,
},
["[DNT] Item Create"] = {
1294042,
},
["DNT 12.0.5 Event - Prop Hunt - Seeking - Ability - 2 - Dispel Magic - NEW TEST Impact"] = {
1294521,
},
["[DNT] Ping Target"] = {
1294956,
},
["olho"] = {
1296968,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile Impact"] = {
1297113,
},
["Cate Test Damage"] = {
1297214,
},
["[DNT] Cancel Override - Infuse With Void (JTL)"] = {
1297593,
},
["Forma Estranha de Dundun"] = {
1297821,
},
["Play Conversation then launch scenario [DNT]"] = {
1298002,
},
["Seamless Test (DNT)"] = {
1299126,
1299131,
},
["[DNT] Ritual Barrier Visual"] = {
1299263,
},
["[DNT] Lost Arvillo Event"] = {
1300133,
},
["Cusparada Energizada"] = {
1300400,
},
["Promotor da Taberna"] = {
1301172,
},
["Códice Corrosivo"] = {
1301269,
},
["[DNT] Corruption Aura"] = {
1301553,
},
["12.1 Curse Surge - Ritual Pole 3 Active - 1. Area Trigger Create"] = {
1301819,
},
["12.1 Curse Surge - Ritual Pole 2 Active - 1. Area Trigger Create"] = {
1301822,
},
["12.1 Curse Surge - Ritual Pole 1 Active - 1. Area Trigger Create"] = {
1301826,
},
["Abstinência de Peçonha"] = {
1302078,
},
["[DNT] Generic - Cosmic - Void Cosmic Shield"] = {
1303073,
1303074,
},
["[DNT] Test Transfer 02"] = {
1303464,
},
["[DNT] Test Transfer 03"] = {
1303465,
},
["[DNT] Void Cosmic Shield"] = {
1303888,
},
["Leave Vehicle - Teleport - Cancel Aura [DNT]"] = {
1304728,
1318543,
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
["Alcance do Modificador de Escala"] = {
1306263,
},
["Amuleto de Naj'kula"] = {
1306656,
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
["Amaldiçoado!"] = {
1308503,
},
["Frio Revigorante"] = {
1308624,
},
["Crescimento Gigantesco - 300%"] = {
1308642,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Character - Final Boss Kill"] = {
1309365,
},
["Cancelar Cenas"] = {
1310351,
},
["[DNT] Cancel Jeytha Aura"] = {
1310537,
1310538,
1310539,
1310540,
1310541,
1310542,
},
["[DNT] Shared Entrance Tooltip - Normal"] = {
1315274,
},
["[DNT] Kindo Fanfare"] = {
1315424,
},
["[DNT] Periodic Eye Spawn"] = {
1315762,
},
["[DNT] Abandon Vehicle and Teleport (AOC)"] = {
1316300,
},
["[DNT] Clear Interact Blocker"] = {
1316320,
},
["[DNT] 12.1.5 Labyrinth - (1) Door - Final Boss Room - Chamber Counter - Visual - 1)"] = {
1316867,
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
["[DNT] Shared Entrance Tooltip - Veteran"] = {
1320663,
1320664,
1320665,
},
["[DNT] 12.1.5 Labyrinth - Door - Area Trigger - Dummy - ZGS"] = {
1322161,
},
["12.1.5 Kithix - Campaign - Epilogue - Lor'themar Zul'jarra Convo (AS)"] = {
1301309,
},
["12.1.5 Kithix - Campaign - Epilogue - What the World Sees - Turn In (AS)"] = {
1302513,
},
["[DNT] Golly Chest Ride Vehicle"] = {
1315365,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
