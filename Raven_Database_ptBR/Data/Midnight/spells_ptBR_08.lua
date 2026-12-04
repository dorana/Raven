local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "ptBR" then return end

local spells = {
["Colisão Infernal"] = {
164655,
190433,
190470,
194641,
194642,
194643,
194644,
194646,
194648,
194649,
194650,
195142,
195143,
200956,
239649,
},
["Golpe Vil"] = {
164656,
179652,
181462,
181463,
186271,
188105,
190223,
191132,
204092,
205818,
211744,
211745,
219065,
220854,
222617,
222620,
236491,
236737,
238618,
239276,
240151,
240276,
240279,
250701,
250703,
432597,
},
["A Honra do Mestre de Espadas: Evocar Lantresor da Lâmina - Aliança"] = {
164664,
},
["A Honra do Mestre de Espadas: Evocar Lantresor da Lâmina - Horda"] = {
164666,
},
["Crédito do tesouro dos Giralança"] = {
164668,
},
["Campo de Ocultação"] = {
164675,
},
["Evento de Thaelin"] = {
164677,
},
["Portal Negro: Evento dos Anões"] = {
164678,
},
["Eclipse Negro"] = {
164685,
164686,
164704,
164705,
164706,
164710,
164974,
361548,
362276,
362806,
370814,
},
["Destrutiro"] = {
164687,
164688,
173846,
},
["Bandeira de evento de Thaelin"] = {
164691,
},
["Desencadear Thaelin"] = {
164692,
},
["Runa Lunar 1"] = {
164693,
},
["Runa Lunar 2"] = {
164695,
},
["Runa Lunar 3"] = {
164696,
},
["Fúria de Auchindoun"] = {
164703,
},
["Ira de Liadrin"] = {
164707,
164708,
},
["Crédito de Conquista"] = {
164711,
164737,
176322,
176326,
176328,
178379,
188429,
366295,
},
["Vinhas Nocivas"] = {
164712,
},
["Raízes Cosméticas"] = {
164715,
},
["Cancelar Casca Quebradiça"] = {
164718,
},
["Cancelar Casca Petrificada"] = {
164719,
},
["Tripulante Ferido"] = {
164720,
},
["+3 Mineração e Esfolamento"] = {
164722,
},
["Reveses Retalhadores"] = {
164730,
164731,
164732,
164733,
164734,
164735,
},
["Partes Preciosas Pulverizadas"] = {
164738,
},
["Bola de Bile"] = {
164740,
164741,
164742,
164743,
170824,
},
["Resíduo de Bile"] = {
164744,
164745,
},
["Devorar Carniça"] = {
164746,
},
["Sair da Espiral Etérea"] = {
164747,
},
["Depuração - Guarnição - PNJ faz intervalo - Alvo atual"] = {
164748,
},
["Cuspir Entranhas"] = {
164750,
},
["Teleportar para Fortificação"] = {
164751,
},
["Não usado"] = {
164752,
},
["Seta Torpe"] = {
164755,
164756,
164757,
1213778,
1289330,
1289334,
},
["Magma Volátil"] = {
164771,
164773,
164774,
164775,
164776,
164804,
462983,
},
["Barragem Piroclástica"] = {
164777,
164779,
164780,
},
["Seta Ardente"] = {
164793,
164794,
164795,
253666,
253667,
275789,
},
["Evocar Anão"] = {
164799,
},
["Evocar Humano"] = {
164800,
},
["Evocar Pandaren"] = {
164801,
},
["Evocar Cavalo de Carga"] = {
164802,
281192,
281193,
},
["Açoitador Gorgrond"] = {
164806,
},
["Teleporte para Replicação"] = {
164810,
},
["Torreta da Rocha Negra"] = {
164813,
167682,
},
["Disparar besta contra o alvo"] = {
164816,
168476,
168480,
168542,
168543,
269119,
325571,
346414,
},
["Evocar Quimera"] = {
164824,
},
["Disparar Besta Contra o Alvo"] = {
164825,
172648,
458730,
},
["Disparar Arco Contra o Alvo"] = {
164826,
326800,
},
["Disparar Besta Contra o Chão"] = {
164827,
},
["Evocar Orc Atmosfera"] = {
164829,
},
["Taxi: Da Guarnição de Fogofrio para o Elevado do Anacoreta, no Vale da Lua Negra."] = {
164831,
},
["Seguidor: Rangari Kaalya"] = {
164832,
},
["Barragem de Folhas"] = {
164834,
164836,
165113,
172714,
172715,
275767,
275768,
338490,
338508,
441513,
441515,
},
["Uivo Sangrador"] = {
164835,
},
["Espancamento Selvagem"] = {
164837,
447429,
447439,
447443,
},
["Luz Ofuscante Potencializada"] = {
164838,
},
["Boleadeira Serrilhada"] = {
164839,
171134,
},
["Foice do Íntegro"] = {
164840,
},
["Escudo de Ereduun"] = {
164853,
},
["Salto Ôgrico"] = {
164854,
},
["Sobrevivencialista"] = {
164856,
164857,
194347,
194348,
391011,
},
["Fase de Conclusão de Zamaya"] = {
164859,
164861,
},
["25x Moeda de Devolução da Aliança"] = {
164864,
166484,
},
["Cena: O Filão de Minério"] = {
164865,
},
["Aterrissagem Ôgrica"] = {
164868,
165096,
},
["Olhos Sangrentos Altar FX"] = {
164869,
},
["Olhos Sangrentos Hulk Canal FX"] = {
164871,
},
["Evocar Guarda da Garra Terokkar"] = {
164873,
164874,
164875,
164876,
},
["Olhos Sangrentos: Olho de Kilrogg"] = {
164877,
},
["Tempestade de Folhas"] = {
164878,
175194,
175195,
367379,
367380,
},
["Lançar Ovo Goren"] = {
164884,
},
["Pólen de Medônia"] = {
164885,
164886,
},
["Canalização Sagrada Teste"] = {
164890,
},
["Evocar Combatente Corpo a Corpo"] = {
164891,
},
["Evocar Combatente Lançador"] = {
164892,
},
["Evocar Totem do Vento Fulgurante"] = {
164896,
},
["Evocar Caçador Sombrio Ukambe"] = {
164898,
165056,
},
["Vento Fulgurante"] = {
164899,
164903,
},
["Evocar Jasper Fel"] = {
164900,
165060,
},
["Revés de Lava"] = {
164901,
164956,
},
["Arma de Haste em Punho"] = {
164902,
},
["Transformar: Pária Escravizado"] = {
164905,
165033,
},
["Investida com Pira"] = {
164906,
164908,
164909,
},
["Talho do Caos"] = {
164907,
200930,
222623,
224723,
251034,
311382,
315746,
316439,
408422,
408425,
408429,
408431,
408435,
1252089,
1263440,
1263484,
1263492,
1263494,
1266715,
1266718,
},
["Impacto Cinético"] = {
164915,
164917,
164918,
},
["Fossa"] = {
164924,
164926,
164927,
164928,
273123,
},
["Fosso de Lama"] = {
164939,
164940,
164941,
164942,
},
["Vida Destruidora"] = {
164943,
164964,
},
["Tempestade Insalubre"] = {
164944,
164945,
164946,
164947,
164948,
165269,
},
["Seta Telúrica"] = {
164951,
164952,
164953,
189720,
250586,
257181,
270453,
275820,
288729,
302275,
321188,
378155,
382249,
385166,
385171,
385652,
395594,
409016,
451261,
452888,
1226991,
1241214,
1278990,
1297935,
},
["Estrondo 3 (Impacto)"] = {
164954,
},
["Conduzir Veículo/Manter Evocação"] = {
164968,
},
["Fôlego Roubado"] = {
164969,
169291,
181366,
},
["Espinhos Dançantes"] = {
164973,
169571,
173762,
},
["Escolha do Jogador"] = {
164977,
165001,
176719,
176720,
191811,
191814,
213702,
219907,
222871,
222877,
223033,
223050,
223051,
223196,
223244,
223261,
223300,
223393,
223569,
223720,
223833,
226031,
226320,
226346,
226384,
226401,
226500,
226503,
226513,
226596,
226601,
226684,
226688,
226729,
226752,
226771,
229720,
305226,
311061,
1226829,
1238790,
1242858,
1244230,
1244231,
1244232,
1244233,
1244234,
1285599,
1310084,
1310085,
1310107,
1310109,
1310111,
1310112,
1310113,
1310114,
1310115,
1310632,
},
["Estalagem"] = {
164980,
164981,
165002,
165003,
176708,
176709,
176712,
176713,
180997,
181000,
},
["Posto Comercial"] = {
164982,
164983,
165004,
165006,
176710,
176711,
176715,
176716,
180996,
180998,
},
["Círculo de Poder Natural"] = {
164984,
164985,
},
["Cúpula do Áugure Sombrio FX Feixe"] = {
164986,
},
["Anel de Espinhos"] = {
164987,
},
["Cosmético – Estado de Redemoinho"] = {
164988,
},
["Uma Viagem Rápida"] = {
164995,
},
["Hino do Fogo"] = {
164998,
165204,
},
["Guarnição - Forçar Provocação - Guarda - Perigo"] = {
165005,
},
["Infundir Efígie"] = {
165007,
},
["Conjurar Orvalho"] = {
165011,
},
["Seguidor: Ang'kra, a Alquimista"] = {
165012,
},
["Conjurar Líquido Vivo"] = {
165014,
165015,
},
["Segurando Aranha Carniceira"] = {
165016,
},
["Conduzir Veículo Cancelar"] = {
165018,
},
["Glifo da Tempestade"] = {
165020,
},
["Evocar Canhãozinho"] = {
165022,
},
["Aura Dummy"] = {
165023,
165024,
165029,
165030,
},
["Evocar Efígie Ilusória"] = {
165025,
165107,
},
["Posicionar Efígies Ilusórias"] = {
165026,
165110,
},
["Aura Dummy - Ver Qiana Umbraluna (Entregar Missão de Seguidor)"] = {
165027,
},
["Cancelar Aura Dummy - Ver Qiana Umbraluna (Entregar Missão de Seguidor)"] = {
165028,
},
["Escoltando com Maraad"] = {
165032,
},
["Espirro Gélido"] = {
165034,
},
["Congelamento Cerebral"] = {
165035,
190446,
190447,
205423,
231584,
278813,
280605,
},
["Kilrogg Revela Aura de Fase"] = {
165052,
},
["Cancelar Aura de Fase"] = {
165053,
},
["Sifão das Trevas"] = {
165059,
},
["Olhos Sangrentos: Exército Sorrateiro"] = {
165061,
},
["É hora do lanche: Missão cumprida"] = {
165066,
},
["Câmara de Kure - Evocar Controlador de Bunny"] = {
165067,
},
["Fonte da Fartura"] = {
165068,
},
["Feitiço Controlador de Bunny"] = {
165069,
},
["Reverter Lançamento Evocar Camuflagem Pária"] = {
165070,
},
["Evocar Camuflagem Pária"] = {
165071,
},
["Pressionar Exército"] = {
165072,
},
["Cooptar Campinante Jovem "] = {
165073,
},
["Mais Filhotes: Missão Cumprida - Evocar Campinante Jovem 01"] = {
165074,
},
["Mais Filhotes: Missão Cumprida - Evocar Oli"] = {
165075,
},
["Guarnição: Jardim de Herborismo"] = {
165077,
},
["Mais Filhotes: Missão Cumprida - Evocar Vera"] = {
165079,
},
["Aventuras Frutíferas: Mod Visão Aura - Exclusivo de Missão 1"] = {
165080,
},
["Elekk Triste"] = {
165081,
},
["Fechar Fase Pessoal"] = {
165084,
230147,
},
["Fragmentos de Sincelo"] = {
165085,
165086,
},
["Iyu Chegou"] = {
165087,
},
["Santuário Congelado"] = {
165090,
},
["Modificador de Escala - 20%"] = {
165091,
},
["Santificado"] = {
165092,
},
["Tosse Virulenta"] = {
165093,
},
["Fantasma Visual"] = {
165094,
},
["Transformação de Decimatus"] = {
165095,
},
["Trevas Infinitas"] = {
165102,
313039,
313040,
313041,
},
["Depuração - Guarnição - Remover necessidade, paralisar alvo"] = {
165104,
},
["Acorrentar pé direito de Gronn"] = {
165105,
},
["Acorrentar pé esquerdo de Gronn"] = {
165106,
},
["Acorrentar braço esquerdo de Gronn"] = {
165108,
176002,
},
["Acorrentar braço direito de Gronn"] = {
165109,
176003,
},
["SMV - Guarnição - Aliança - Vincular"] = {
165111,
},
["Boneco do Espírito Errante"] = {
165112,
},
["Fantasma Sombrio Visual"] = {
165114,
173216,
},
["Sinal Hataaru - Primeiro Cristal"] = {
165118,
},
["Sinal Hataaru - Finalizado"] = {
165119,
},
["Roupa Goren"] = {
165120,
},
["Estouro Peçonhento"] = {
165123,
276048,
276054,
276159,
426350,
428450,
1289275,
1290774,
1291594,
1292476,
1303366,
1306230,
},
["Gavinhas Enlaçadoras"] = {
165124,
165125,
165130,
165147,
},
["Para de carregar cristal"] = {
165126,
},
["Corrente Ascendente"] = {
165131,
165511,
390860,
},
["Maldição de Krong"] = {
165134,
},
["Inanição"] = {
165135,
},
["Mais Filhotes: Missão Cumprida - Evocar Campinante Jovem 02"] = {
165136,
},
["Mais Filhotes: Missão Cumprida - Evocar Campinante Jovem 03"] = {
165137,
},
["Mais Filhotes: Missão Cumprida - Evocar Campinante Jovem 04"] = {
165139,
},
["Mais Filhotes: Missão Cumprida - Evocar Campinante Jovem 05"] = {
165140,
},
["Reproduzir cena do cliente: Chegada de Rexxar"] = {
165149,
},
["Baforada de Fogo"] = {
165150,
166296,
242687,
262406,
288815,
317494,
330907,
413902,
},
["Jogar peixe para o dragão"] = {
165153,
},
["[DNT] Cosmetic - Heart State"] = {
165155,
},
["Mais Filhotes: Missão Cumprida dummy evento para Digrem"] = {
165156,
},
["Teleportar para Trono dos Elementos"] = {
165158,
},
["Guarnição - Com caneca"] = {
165159,
},
["Mais Filhotes: Missão Cumprida Digrem Nocauteado"] = {
165160,
},
["Segurando Peixe"] = {
165163,
},
["Evocar Portal e forçar lançamento de Evocar Drek'thar"] = {
165165,
},
["Entreposto Abandonado - Ignorar força de movimento"] = {
165167,
},
["Ajuste Espectral"] = {
165170,
},
["Névoa Espectral"] = {
165171,
165235,
165801,
165869,
},
["Canção de Vitória da Aliança"] = {
165174,
165176,
},
["Nos Bulbos"] = {
165177,
},
["Corte do Caos"] = {
165178,
165181,
165675,
166123,
166128,
},
["Coletar Minério"] = {
165184,
437017,
},
["Amuleto de Sangarra"] = {
165185,
},
["Minério Prístino"] = {
165186,
},
["O Cristal do Hataaru é energizado"] = {
165187,
},
["Depuração - Guarnição - Forçar Advertência - Atacar Inimigo (curto)"] = {
165188,
},
["Depuração - Guarnição - Suprimir advertência - Atacar inimigo"] = {
165189,
},
["Maldição de Kor'lok"] = {
165192,
},
["Gavinha Enlaçadora"] = {
165198,
},
["Conjurar Vinhespinho Carnívoro"] = {
165199,
},
["Gavinha Enlaçadora - Morte"] = {
165200,
},
["Guinchado Desorientador"] = {
165203,
220060,
1238294,
1252805,
},
["Míssil de Cristal do Hataaru"] = {
165205,
},
["Morder Peixe"] = {
165207,
},
["Garras Infecciosas"] = {
165208,
316226,
454840,
454841,
1256584,
1256586,
},
["Crédito de Abate"] = {
165211,
165238,
186259,
186261,
241279,
241336,
254982,
273791,
276937,
277202,
283817,
284843,
286189,
287040,
287041,
287454,
287781,
299236,
299282,
299444,
299620,
299695,
299701,
300097,
300099,
300114,
300202,
302374,
304903,
304973,
305021,
305706,
305762,
305765,
305823,
305890,
306976,
307304,
318447,
319194,
319599,
319926,
321172,
343989,
343990,
344040,
344054,
344056,
344082,
344083,
344084,
344086,
344102,
344103,
344104,
344106,
344152,
344173,
344175,
344176,
344184,
344185,
344186,
344188,
344189,
344190,
344191,
344192,
344193,
344194,
344195,
344196,
344197,
344198,
344199,
344200,
344534,
344539,
344540,
344541,
344542,
344547,
344554,
344573,
345435,
345437,
347866,
347867,
348280,
348440,
348491,
359007,
360749,
368717,
368727,
368730,
368833,
368836,
368877,
370395,
371819,
411184,
},
["Impacto do Cristal do Hataaru"] = {
165212,
},
["Crescimento Enraivecido"] = {
165213,
169486,
},
["Evocar Arquiteto"] = {
165214,
},
["Forçar alvo atual a me conduzir"] = {
165217,
306535,
328327,
},
["Visão dos Elos"] = {
165218,
},
["Evocar Broto"] = {
165219,
},
["Quebrador de Pedras"] = {
165220,
165224,
165250,
405075,
405219,
405225,
405286,
1288484,
1288533,
1288538,
1289092,
1289153,
1289154,
1302772,
1310371,
},
["Infusão Ardente"] = {
165223,
},
["Vapores da Planta Carnívora"] = {
165226,
},
["Vapores da Papa-mosca"] = {
165227,
},
["Lança do Caçador de Gronns"] = {
165228,
},
["Seguidor: Ang'kra, a Alquimista - ALIANÇA"] = {
165229,
},
["Evocar Estalajadeiro"] = {
165240,
300542,
},
["Evocar - Hadggar (Abre portal)"] = {
165242,
},
["Cogu bom pra xuxu"] = {
165244,
165245,
},
["Pré-lançamento / Lançar projétil teste"] = {
165251,
},
["Carregar Balde"] = {
165253,
},
["Carregar Balde (Cheio)"] = {
165254,
},
["Evocar Hidra Argiana Doente"] = {
165256,
},
["Fugir do Crédito de Arena"] = {
165265,
},
["Evocar - Pippers (Portal)"] = {
165273,
},
["Evocar - Trabalhador  da Guarnição 001 (Portal)"] = {
165274,
},
["Summon - Assistant Brightstone 002 (Portal)"] = {
165275,
},
["Evocar - Trabalhador  da Guarnição 003 (Portal)"] = {
165276,
},
["Evocar - Trabalhador  da Guarnição 004 (Portal)"] = {
165277,
},
["Evocar - Sentinela Chuva Estelar 001 (Portal)"] = {
165278,
},
["Evocar Torre Apexis"] = {
165279,
},
["Evocar - Delas Presaluna (Portal)"] = {
165280,
},
["Evocar - Pilha de Madeira"] = {
165281,
165285,
},
["Guarnição - Anão - Carregando Lenha"] = {
165284,
},
["Crédito de abate - O portal se abre (reforço)"] = {
165289,
},
["Cosmético - Expressão Comer"] = {
165290,
},
["Transformar - Arquimago Hadggar - Forma de Corvo"] = {
165291,
},
["Campinho de Caça do Rosarães: Rosarães dispara um rifle"] = {
165292,
},
["Campinho de Caça do Rosarães: Rosarães arremessa uma dinamite"] = {
165293,
},
["Aura dummy - Ver Hadggar (abrindo portal)"] = {
165294,
},
["Cancelar aura dummy - Aura dummy - Ver Hadggar (abrindo portal)"] = {
165295,
},
["Grades Ardentes"] = {
165296,
165297,
},
["Evocar Grifo"] = {
165301,
252838,
262018,
262048,
277166,
322432,
332912,
},
["Pesquisa: Tinta da Meia-noite"] = {
165304,
},
["Comungar com Nobambo"] = {
165306,
},
["Campinho de Caça do Rosarães: Rosarães arremessa uma garrafa"] = {
165311,
},
["Projétil do Caos Cosmético"] = {
165316,
165317,
165877,
171058,
},
["Atacando com a Terra"] = {
165318,
165322,
},
["Mariposita Lampejante"] = {
165319,
},
["Item - Guerreiro T17 Armas 4P Bonus"] = {
165336,
},
["Item - Guerreiro T17 Fúria 2P Bônus"] = {
165337,
},
["Item – Guerreiro T17 Proteção 2P Bônus"] = {
165338,
},
["Mestre do Escudo"] = {
165340,
},
["Controlador de Evento Gera Onda 2"] = {
165342,
},
["Controlador de Evento Acumula Onda 1"] = {
165343,
},
["Item - Guerreiro T17 Armas 2P Bonus"] = {
165345,
},
["Sono do Dragão"] = {
165347,
},
["Barril de Cerveja do Rosarães"] = {
165348,
},
["Item - Guerreiro T17 Fúria 4P Bônus"] = {
165349,
},
["Motor do Alvoroço"] = {
165350,
},
["Item - Guerreiro T17 Proteção 4P Bônus"] = {
165351,
},
["Item - Monge T17 Mestre Cervejeiro 4P Bônus"] = {
165352,
},
["Item - Monge T17 Mestre Cervejeiro 2P Bônus"] = {
165353,
},
["Reflexo Rápido"] = {
165356,
},
["Giro Perfurante"] = {
165371,
165373,
165384,
165385,
},
["Aura de gatilho do Sistema de Defesa"] = {
165382,
},
["Insanidade do Éter"] = {
165388,
},
["Ativando Torreta"] = {
165401,
},
["Item - Monge T17 Andarilho do Vento 4P Bônus"] = {
165402,
},
["Item - Monge T17 Andarilho do Vento 2P Bônus"] = {
165403,
},
["Item - Monge T17 Tecelão da Névoa 2P Bônus"] = {
165404,
},
["Lança Laminosserras"] = {
165405,
},
["Item - Druida T17 Guardião 2P Bônus"] = {
165410,
},
["Anomalia Arcana"] = {
165412,
165413,
165414,
441959,
452865,
1225330,
1225332,
1225561,
1225563,
1225586,
1227776,
},
["Rajada Gélida"] = {
165416,
298014,
},
["Pegar Animal"] = {
165417,
},
["Especial Desarmado com Terra"] = {
165420,
},
["Item - Druida T17 Guardião 4P Bônus"] = {
165423,
},
["Nascimento Sombrio"] = {
165428,
296844,
297007,
},
["Evocar - Talbuque de Olho-claro"] = {
165429,
},
["Item - Druida T17 Feral de 2P Bônus"] = {
165431,
},
["Item - Bônus 4P Druida Feral T17"] = {
165432,
},
["Fale novamente com K'ara"] = {
165434,
},
["União Sombria"] = {
165435,
165436,
},
["Item - Druida T17 Restauração 2P Bônus"] = {
165437,
},
["Item - Bônus 2P Paladino Sagrado T17"] = {
165438,
},
["Item - Bônus 4P Paladino Retribuição T17"] = {
165439,
},
["Item - Bônus 2P Paladino Retribuição T17"] = {
165440,
},
["Larry testar torreta de polimorfia"] = {
165444,
},
["Item - Bônus 2P Paladino Proteção T17"] = {
165446,
},
["Barricada de Fé"] = {
165447,
},
["Item - Bruxo T17 Suplício 2P Bônus"] = {
165448,
},
["Item - Bruxo T17 Suplício 4P Bônus"] = {
165449,
},
["Item - Warlock T17 Demonology 2P Bonus"] = {
165450,
},
["Item - Warlock T17 Demonology 4P Bonus"] = {
165451,
},
["Item - Bruxo T17 Destruição 4P Bônus"] = {
165452,
},
["Item - Bruxo T17 Destruição 2P Bônus"] = {
165455,
},
["Pesquisa: Tinta do Leão"] = {
165456,
},
["Item - Mago T17 Fogo 2P Bônus"] = {
165458,
},
["Item - Mago T17 Fogo 4P Bônus"] = {
165459,
},
["Pesquisa: Tinta Flamejade"] = {
165460,
},
["Pesquisa: Tinta Celestial"] = {
165461,
},
["Pesquisa: Tinta Cintilante"] = {
165463,
},
["Pesquisa: Tinta Etérea"] = {
165464,
},
["Pesquisa: Tinta do Mar"] = {
165465,
},
["Pesquisa: Tinta Negropardo"] = {
165466,
},
["Pesquisa: Tinta dos Sonhos"] = {
165467,
},
["Item - Mago T17 Gelo 4P Bônus"] = {
165469,
},
["Item - Mago T17 Gelo 2P Bônus"] = {
165470,
},
["Item - Mago T17 Arcano 2P Bônus"] = {
165475,
},
["Item - Mago T17 Arcano 4P Bônus"] = {
165476,
},
["Item - Ladino T17 Combate 4P Bônus"] = {
165478,
},
["Item - Ladino T17 Combate 2P Bônus"] = {
165480,
},
["Item - Ladino T17 Subterfúgio 2P Bônus"] = {
165482,
},
["Drama Máximo"] = {
165483,
},
["Pó do Sono Visual"] = {
165489,
},
["Aquecer cenário Defesa de Karabor"] = {
165490,
},
["Equipamento Sofisticado"] = {
165491,
177292,
280115,
},
["Evocar Rexxar"] = {
165492,
165493,
166696,
166703,
167374,
167375,
168957,
220816,
284457,
285773,
285775,
460247,
460306,
},
["Evocar Cortador"] = {
165496,
165709,
165725,
},
["Esfera Sol"] = {
165497,
165498,
},
["O Poder da Aliança: Lançar Nagrand 6.0 Cenário Final"] = {
165499,
},
["O Poder da Aliança: Girar Cenário"] = {
165500,
},
["Arroto Elétrico"] = {
165502,
165503,
177901,
177902,
},
["Mycena Renovadora"] = {
165504,
},
["Garra Furiosa"] = {
165506,
165507,
178703,
268739,
268741,
268744,
},
["Lâminas Velozes"] = {
165509,
},
["Gargaveira"] = {
165512,
},
["Item - Ladino T17 Subterfúgio 4P Bônus"] = {
165514,
},
["Item - Ladino T17 Assassinato 2P Bônus"] = {
165516,
},
["Item - Caçador T17 Domínio das Feras 2P Bônus"] = {
165517,
},
["Item - Caçador T17 Domínio das Feras 4P Bônus"] = {
165518,
},
["Item - Caçador T17 Precisão 2P Bônus"] = {
165519,
},
["O Poder da Horda: Girar Cenário"] = {
165522,
},
["Item - Caçador T17 Precisão 4P Bônus"] = {
165525,
},
["O Poder da Horda: Lançar Nagrand 6.0 Cenário Final"] = {
165529,
},
["Defensor Ferido"] = {
165538,
},
["Item - Caçador T17 Sobrevivência 2P Bônus"] = {
165544,
},
["Item - Caçador T17 Sobrevivência 4P Bônus"] = {
165545,
},
["Item - Cavaleira da Morte T17 Gelo 2P Bônus"] = {
165547,
},
["Fugir da Arena"] = {
165549,
},
["O Poder da Aliança: Falar com o Vindicante Yrel Crédito de abate"] = {
165550,
},
["O Poder da Horda: Falar com Durotan Crédito de abate"] = {
165552,
},
["Desinfetante"] = {
165555,
165560,
},
["Gás Desinfetante"] = {
165562,
},
["Remontar Temporizador"] = {
165563,
},
["Pesquisa: Tinta Brilho da Lua"] = {
165564,
},
["Morte-viva de Lagostrok Cosmético"] = {
165565,
},
["Recuo"] = {
165566,
},
["Voadora"] = {
165567,
196052,
197372,
},
["Item - Cavaleiro da Morte T17 Gelo 4P Bônus"] = {
165568,
},
["Runa Congelada"] = {
165569,
178808,
},
["Item - Cavaleiro da Morte T17 Sangue 4P Bônus"] = {
165571,
},
["Remontar Toucinho"] = {
165572,
},
["Item - Cavaleiro da Morte T17 Profano 4P Bônus"] = {
165574,
},
["Item - Cavaleiro da Morte T17 Profano 2P Bônus"] = {
165575,
},
["Item - Xamã T17 Restauração 2P Bônus"] = {
165576,
},
["Item - Xamã T17 Elemental 2P Bônus"] = {
165577,
},
["Hálito do Cadáver"] = {
165578,
165579,
},
["Item - Bônus 4P T17 Elemental Xamã"] = {
165580,
},
["Missão Cumprida - Enviar ping para Zelote"] = {
165582,
},
["Veneno do Pesadelo"] = {
165586,
168889,
190622,
},
["Evocar Quartel"] = {
165588,
},
["Evocar Armaria"] = {
165590,
},
["Desencadear Fúria Mordedora"] = {
165592,
},
["Evocar Pesadelo"] = {
165593,
168891,
200687,
322283,
322284,
322285,
344437,
344441,
},
["Explosão de Pesadelo"] = {
165594,
168890,
332930,
332931,
},
["Olhar do Abismo"] = {
165595,
178543,
},
["Imagem Espelhada de Efígie Ilusória"] = {
165596,
},
["Gatilho de Área de Efígie Ilusória"] = {
165597,
},
["Desencadear Investida de Ferro"] = {
165598,
},
["Bônus de Velocidade da Caçada"] = {
165599,
},
["Talentos do Tipo 1 desbloqueados"] = {
165600,
},
["Cosmético - Fungo Retalhador do Prefeito Nurg"] = {
165602,
},
["Item - Bônus 2P T17 Aperfeiçoamento Xamã"] = {
165605,
},
["Infusão Solar"] = {
165606,
171503,
222010,
242544,
303234,
305930,
1252877,
1258205,
},
["Elos do caos"] = {
165607,
},
["Crédito de abate - Demolidor de Ferro"] = {
165608,
},
["Item - Bônus 4P T17 Aperfeiçoamento Xamã"] = {
165610,
},
["Evocar Naielle"] = {
165612,
},
["Fincar Estandarte"] = {
165613,
265924,
272019,
292178,
375846,
375886,
1218068,
1277187,
1277189,
},
["Item - Sacerdote T17 Disciplina 2P Efeito (Arcanjo)"] = {
165614,
},
["Evocar Guarda 3"] = {
165617,
},
["Evocar Aberração Fúngica"] = {
165619,
},
["Item - Sacerdote T17 Sagrado 2P Bônus"] = {
165621,
},
["Guarnição - Ataque - Vitória - Horda - Alto"] = {
165624,
},
["Teste Caixa-de-céu"] = {
165626,
},
["Guarnição - Atacar - Som de vitória (Música) - Horda"] = {
165627,
},
["Item - Sacerdote T17 Sombra 2P Bônus"] = {
165628,
},
["Item - Sacerdote T17 Sombra 4P Bônus"] = {
165629,
},
["Entrada de Maladaar e Qiana"] = {
165632,
},
["Entrada de Liadrin e Olin"] = {
165633,
},
["Item - Guerreiro WoD JxJ Armas 2P Bônus"] = {
165636,
},
["Atacar Cristal"] = {
165637,
},
["Item - Guerreiro WoD JxJ Fúria 2P Bônus"] = {
165639,
},
["Item - Guerreiro WoD JxJ Proteção 2P Bônus"] = {
165641,
},
["Matar Toucinho"] = {
165643,
},
["Vinheta: Evocar Lupe Laculatra"] = {
165653,
},
["Evocar - Explosão"] = {
165656,
},
["Ilha das Sombras"] = {
165660,
},
["Pacto Sacrificial"] = {
165662,
175555,
175556,
175900,
320004,
320005,
327574,
327611,
327965,
},
["Conduzindo Toucinho"] = {
165665,
},
["Égide Arcana"] = {
165667,
214089,
1232707,
1232711,
1232720,
1234422,
1234423,
1234424,
1234425,
1234426,
},
["Almas Coalescentes"] = {
165668,
},
["Item - Guerreiro WoD Guerreiro 4P Bônus"] = {
165670,
},
["Explosão de Flamavil"] = {
165671,
221388,
221389,
},
["Ácido de Flamavil"] = {
165673,
},
["Item - Dano instantâneo de efeito secundário de arma de uma mão"] = {
165678,
},
["Beijo das Chamas"] = {
165679,
},
["Chão Instável"] = {
165686,
211750,
256801,
344503,
403207,
403212,
403214,
},
["Totem de Monstruosidade do Caos"] = {
165689,
},
["Evocar Tripulante Ferido"] = {
165690,
},
["Item - Monk WoD PvP Brewmaster 2P Bonus"] = {
165691,
},
["Forçar lançamento de evocar Tripulante Ferido"] = {
165693,
},
["Monstruosidade do Caos"] = {
165694,
},
["Totem do Caos mantém a evocação"] = {
165695,
},
["Item - Monge WoD JxJ Tecelão da Névoa 4P Bônus"] = {
165697,
},
["Item - Druida WoD JxJ Feral 4P Bônus"] = {
165698,
},
["Item - Druida WoD JxJ Equilíbrio 2P Bônus"] = {
165701,
},
["Depuração - Guarnição - Remover Necessidade, Local de Pico (Correr)"] = {
165706,
},
["Item - Druida WoD JxJ Restauração 4P Bônus"] = {
165707,
},
["Anciente Calcinado"] = {
165710,
},
["Guarnição - Atacar - Pré geração de Goren"] = {
165716,
},
["Silencie as Máquinas de guerra: Evocar Máquina de Guerra da Horda de Ferro - Horda"] = {
165724,
},
["TESTE"] = {
165726,
1221437,
},
["Guarnição - Atacar - Pré geração de Goren, Atacar Guarda"] = {
165727,
},
["Aprender Especialização da Guarnição: Guardas da Mina"] = {
165728,
},
["Seguidor: Kaz, o Guinchador"] = {
165729,
},
["Forjar Tempestade"] = {
165756,
165759,
166649,
166768,
},
["Reerguer Cadáver"] = {
165765,
},
["Teia Venenosa"] = {
165776,
165777,
217382,
},
["Explosão de Aranitas"] = {
165780,
},
["Runa da Voracidade Infinda"] = {
165787,
165794,
},
["Guarnição - Atacar - Som de introdução de chefe - Rachadores"] = {
165789,
},
["Guarnição - Atacar - Som de introdução de chefe - Lacaios - Rachadores"] = {
165790,
},
["Comungar com o Caos"] = {
165791,
1248050,
1248055,
1248060,
1262475,
1263376,
1263378,
},
["Projétil do Caos"] = {
165792,
165793,
275584,
307268,
1242161,
1242387,
},
["Ritual de Queima"] = {
165795,
},
["Ao combate"] = {
165796,
},
["Dar crédito de missão participante de ritual"] = {
165799,
},
["Talbuque Telaari"] = {
165803,
},
["Cajado Ígneo do Mestre Guerreiro"] = {
165804,
},
["Evocar Carantonha"] = {
165805,
172365,
172380,
},
["Tempestade do Caos"] = {
165806,
165812,
165815,
165818,
167039,
167040,
171689,
171714,
244922,
244925,
244928,
260226,
260229,
260509,
260524,
260525,
286294,
286301,
316011,
316013,
316014,
316016,
426806,
426819,
427353,
427354,
1225336,
1226380,
1227729,
1259263,
1259408,
1263532,
1263767,
1265030,
},
["Aprimorar Arma"] = {
165808,
171652,
171653,
177361,
177362,
178250,
181407,
181411,
181413,
187500,
187504,
187506,
187523,
187527,
187529,
187535,
187550,
187552,
189236,
189237,
189238,
189239,
},
["Incinerador"] = {
165813,
165823,
165829,
464149,
464163,
464164,
464165,
467821,
1221385,
},
["Véu Profano"] = {
165814,
},
["Cena: Bota fogo"] = {
165816,
},
["Item - Ataque com efeito secundário de aceleração"] = {
165821,
},
["Item - Ataque com efeito secundário de maestria"] = {
165825,
},
["Ping Maraad - Iniciando as missões do Exarca"] = {
165827,
},
["Saltar Carga Demoníaca Criador + Conduza-me"] = {
165834,
},
["Item - Ataque com Efeito Secundário de Acerto Crítico"] = {
165835,
},
["Aprimorar Armadura"] = {
165836,
168095,
168120,
168865,
168867,
171223,
171224,
171640,
171649,
173014,
173023,
178247,
181406,
181408,
181409,
181410,
181412,
181414,
187499,
187501,
187502,
187503,
187505,
187507,
187522,
187524,
187525,
187526,
187528,
187530,
187537,
187538,
187539,
187541,
187546,
187551,
188675,
188677,
225158,
225160,
225161,
239242,
239245,
239246,
239247,
239248,
},
["Vinhas Penetrantes"] = {
165839,
},
["Item - Item com efeito secundário de versatilidade"] = {
165840,
},
["Distinção do Gladiador"] = {
165844,
181201,
344883,
365043,
396081,
1307761,
1317188,
},
["Noite Espessa"] = {
165846,
165876,
},
["Arfar"] = {
165851,
169714,
217745,
},
["Feitiço de Vinculação Eólica"] = {
165859,
},
["Pronto pro raide"] = {
165860,
},
["Turog Gatilho de Área"] = {
165861,
},
["Prévia da arena"] = {
165862,
},
["Evocar Dionor"] = {
165863,
},
["Carregado para longe."] = {
165865,
165868,
},
["Destruir Ponte"] = {
165867,
},
["Vácuo do Caos"] = {
165871,
},
["Escolher companheiro a ser evocado"] = {
165872,
},
["Salva de Setas Caóticas"] = {
165874,
165875,
269282,
288892,
288909,
303627,
309812,
311046,
311576,
314149,
314763,
314771,
315916,
317507,
463104,
1239448,
1239451,
1240722,
1240735,
},
["Abandonar \"Bota fogo\""] = {
165882,
},
["Evocar - Fuzileiro da Aliança 001"] = {
165883,
},
["Infernova"] = {
165884,
},
["Completar Missão"] = {
165885,
165887,
165888,
167134,
225108,
225113,
},
["Item - Paladino WoD JxJ Retribuição 2P Bônus"] = {
165886,
},
["Determinação Íntegra"] = {
165889,
},
["Evocar - Fuzileiro da Aliança 002"] = {
165890,
},
["Evocar - Fuzileiro da Aliança 003"] = {
165891,
},
["Aura de Brilhamelo"] = {
165892,
},
["Evocar - Fuzileiro da Aliança 004"] = {
165893,
},
["Evocar - Fuzileiro da Aliança 005"] = {
165894,
},
["Item - Paladino WoD JxJ Retribuição 4P Bônus"] = {
165895,
},
["Robustez do Malho Imponente"] = {
165898,
},
["Vida Primeva"] = {
165899,
},
["Cobertura de Eluna"] = {
165900,
},
["Brutalidade"] = {
165901,
188010,
198114,
1292193,
},
["Item - Paladino WoD JxJ Proteção 2P Bônus"] = {
165905,
},
["Impacto Racha-terra"] = {
165907,
},
["Impacto Quebra-terra"] = {
165908,
},
["Carregando Recipiente"] = {
165913,
},
["Aura de Shinri"] = {
165916,
},
["Ampliar... Aprimorar"] = {
165918,
},
["Lá vem o Solis"] = {
165919,
},
["Remover aumento de poder bunny (adiantar cone)"] = {
165928,
},
["Esporosplosão"] = {
165929,
173737,
427710,
441502,
441504,
445910,
1217589,
1280006,
},
["Aprender Especialização da Guarnição: Vagonetes "] = {
165930,
},
["Testar feitiço que faz tremer a câmera 1"] = {
165931,
},
["Foguete Goblínico"] = {
165932,
},
["Impacto Devastador"] = {
165934,
165935,
166174,
166175,
297990,
297992,
385930,
},
["Aterrissagem de Foguete Goblínico"] = {
165936,
},
["Testar feitiço que faz tremer a câmera"] = {
165937,
165938,
},
["Aumento de poder visual - Garfo - Feixes (guarnição)"] = {
165940,
},
["Aumento de poder visual - Garfo - Encontrar alvos válidos para garfo (guarnição), parente"] = {
165941,
},
["Aura Cosmética"] = {
165942,
167079,
180047,
},
["Aumento de poder visual - Garfo (guarnição)"] = {
165948,
178732,
178733,
},
["Armado"] = {
165949,
179670,
192444,
196769,
265491,
267489,
278786,
350079,
396653,
453441,
472815,
},
["Raízes Profundas"] = {
165950,
206852,
233755,
287610,
},
["Cancelar Raízes Profundas"] = {
165953,
},
["Ativando Foguete Goblínico"] = {
165955,
},
["Salta para aumento de poder (é alvejado) - Garfo, longo (guarnição)"] = {
165958,
},
["Macerar"] = {
165964,
165965,
166172,
},
["Item - Bruxo WoD JxJ Demonologia 4P Bônus"] = {
165967,
},
["Fúria Demoníaca"] = {
165968,
176777,
176780,
176782,
231778,
234397,
234398,
240934,
474197,
1223533,
},
["Evento - AO - PRIMITIVO - Salta para aumento de poder (guarnição) recarga"] = {
165969,
},
["Item - Bruxo WoD JxJ Destruição 4P Bônus"] = {
165970,
189209,
},
["Arremesso Telecinético"] = {
165971,
323142,
323143,
323148,
323150,
323209,
323221,
329262,
1237634,
},
["Raio Caça-fantasmas Goblínico"] = {
165972,
},
["Gato Mágico Voador"] = {
165974,
},
["Iniciar vigia do portal por Morgak"] = {
165975,
},
["Item - Mago WoD JxJ Fogo 2P Bônus"] = {
165977,
},
["Esmagamento Telecinético"] = {
165978,
},
["Máquina Voadora da Kimzee"] = {
165982,
166065,
},
["Conduzir Máquina Voadora"] = {
165984,
183067,
},
["Aumento de poder - Gatilho de área - Genérico - Ao gerar (guarnição)"] = {
165987,
},
["Destruir Esporo"] = {
165989,
165990,
},
["Visual de Caminho das Chamas (Grande)"] = {
165991,
},
["Cancelar Visual de Caminho das Chamas"] = {
165993,
},
["Item - Ladino WoD JxJ 2P Bônus"] = {
165995,
},
["Círculo de Runas Ôgrico"] = {
165998,
},
["Velocidade Espectral"] = {
165999,
},
["Orbe Telecinético"] = {
166000,
166069,
},
["Item - Caçador WoD JxJ 2P Bônus"] = {
166005,
},
["Para-raios!"] = {
166007,
},
["Encerrar vigia do portal por Morgak"] = {
166011,
},
["Item - Caçador WoD JxJ Sobrevivência 4P Bônus"] = {
166012,
},
["Luvetes Ardentes"] = {
166013,
},
["Dormindo"] = {
166014,
169479,
204765,
207221,
243958,
258336,
265229,
274520,
284190,
307464,
370501,
421213,
422429,
427307,
429729,
442224,
451743,
452305,
462833,
1223892,
1270851,
1292086,
1292092,
},
["Humificado"] = {
166019,
},
["Item - Cavaleiro da Morte WoD JxJ 2P Bônus"] = {
166020,
},
["Golpe Mórbido"] = {
166021,
},
["Faiscabum Flamejante (Cosmético)"] = {
166023,
},
["10x Moeda de Devolução da Horda"] = {
166025,
},
["Queimatador Explode (Cosmético)"] = {
166026,
},
["Brilho do Caos"] = {
166027,
},
["Consertar Item"] = {
166030,
166153,
166156,
166460,
166481,
166487,
166507,
166509,
166513,
166520,
166526,
166529,
166531,
166574,
166578,
166582,
166586,
166589,
166593,
166599,
166600,
166606,
166611,
166619,
166739,
166744,
166764,
166770,
166788,
166796,
166800,
166801,
166900,
166905,
166909,
166915,
166980,
166985,
167089,
167096,
},
["Arrebentar Solo Visuais"] = {
166042,
},
["Garrison - Construct - Power Up Control Visual"] = {
166043,
},
["Mapa do Tesouro: Vale da Lua Negra"] = {
166046,
170681,
},
["Mapa do Tesouro: Gorgrond"] = {
166047,
170682,
},
["Mapa do Tesouro: Talador"] = {
166048,
170683,
},
["Mapa do Tesouro: Agulhas de Arak"] = {
166049,
170684,
},
["Mapa do Tesouro: Nagrand"] = {
166050,
170685,
},
["Mapa do Tesouro: Selva de Tanaan"] = {
166051,
},
["Guiar Veículo (brinquedo da guarnição)"] = {
166052,
},
["Pular do Planador"] = {
166053,
},
["Seguidor: Juba d'Ouro, o Esfolador"] = {
166054,
},
["Enxerto de Musgo"] = {
166055,
},
["Item - Cavaleiro da Morte WoD JxJ Gelo 4P Bônus"] = {
166056,
},
["Lançamento Auxiliado de Foguete"] = {
166058,
},
["Evocar Maraad (Luta contra chefe da Barreira do Inferno)"] = {
166059,
},
["Item - Cavaleiro da Morte WoD JxJ Profano 4P Bônus"] = {
166061,
},
["Mercador da Morte"] = {
166062,
387223,
387235,
408376,
},
["Item - Bônus 4P T12 Xamã de Restauração WoD JxJ"] = {
166063,
},
["Pinno conduzir veículo"] = {
166064,
},
["Pincel"] = {
166067,
294174,
},
["Máquina Voadora da Kimzee - Pinno"] = {
166068,
},
["Elekk de Pelúcia"] = {
166071,
168849,
},
["Evocar Equipe de Exploração"] = {
166072,
},
["Evocar Equipe de Exploração (Lançamento reverso)"] = {
166073,
},
["Posicionando Sinalizador"] = {
166074,
1259434,
},
["Ativando Planador"] = {
166083,
166091,
},
["Giro Fulgurante"] = {
166085,
396856,
},
["Vingança da Tempestade"] = {
166087,
166093,
166114,
423839,
424371,
442345,
442355,
442456,
460190,
460194,
463423,
464271,
},
["Teleporte para fora do trono"] = {
166090,
},
["Garrison - Construct - Powerup - Vehicle - OnSpawn"] = {
166094,
},
["Cosmético - Explosão Elétrica"] = {
166095,
166446,
},
["Item - Shaman WoD PvP Elemental 4P Bonus"] = {
166096,
},
["Aumento de poder visual - Garfo - Encontrar alvos válidos para garfo (guarnição)"] = {
166097,
},
["Gatilho Geral 3"] = {
166098,
},
["Aumento de poder visual - Garfo - Feixes (guarnição), cosmético, enquanto NÃO está em movimento"] = {
166099,
},
["Concentração Ancestral"] = {
166100,
},
["Cromaug Morto - Gatilho Geral 10"] = {
166101,
},
["A- Verificar se os Vizires estão mortos (Cromaug)"] = {
166102,
166119,
},
["Item - Bônus 2P T12 Xamã de Aperfeiçoamento WoD JxJ"] = {
166103,
},
["Zulmork Morto - Gatilho Geral 9"] = {
166104,
},
["A- Verificar se os Vizires estão mortos (Zulmork)"] = {
166105,
166120,
},
["Vorgorsh Morto - Gatilho Geral 9"] = {
166106,
},
["A- Verificar se os Vizires estão mortos (Vorgosh)"] = {
166107,
166121,
},
["Evocar - Veneno"] = {
166108,
},
["Usar Luneta"] = {
166109,
263113,
287602,
287612,
},
["Seguidor: Artífice Romuul"] = {
166111,
},
["Aumento de poder visual - Garfo - Feixes (guarnição), enquanto está em movimento"] = {
166112,
},
["Seguidora: Fiona"] = {
166113,
},
["Aumento de poder visual - Garfo (guarnição), Estágio dos trilhos, parado"] = {
166115,
},
["Seguidor: Gidwin Fitáurea"] = {
166116,
},
["Seguidor: Tarenar Golpessol"] = {
166117,
},
["Cosmético - Explosão Abrasadora + Nova"] = {
166124,
},
["Energizar Poça de Aparecimento"] = {
166125,
},
["Seguidor: Roona"] = {
166126,
},
["Seguidora: Conchita Pakita"] = {
166127,
},
["Segurando a Bola"] = {
166129,
376312,
377111,
},
["Seguidor: Aprendiz de Artífice Andren"] = {
166130,
},
["Cosmético - Derrubar"] = {
166134,
166447,
},
["Seguidor: Rangari Chel"] = {
166135,
},
["Seguidora: Vindicante Onaala"] = {
166136,
},
["Presa-de-pérola Ancião"] = {
166137,
},
["Resplendor Cegante"] = {
166138,
166139,
166140,
309398,
316996,
316997,
},
["Seguidor: Rulkan"] = {
166141,
},
["Feitiço Interativo (Libertando)"] = {
166144,
},
["Char, o Ardente"] = {
166146,
},
["Açougueiro"] = {
166147,
},
["O Carniceiro"] = {
166148,
},
["Evocar Khaano 1"] = {
166151,
},
["Metamorfosear Poder: Saltar (guarnição)"] = {
166152,
},
["Metamorfosear Poder: Arremetida (guarnição)"] = {
166154,
},
["Metamorfosear Poder: Cura (guarnição)"] = {
166155,
},
["Aura de 1 segundo"] = {
166158,
},
["Evocar Relíquia Bunny"] = {
166160,
166251,
},
["Atordoar + Imunidade a repulsão"] = {
166164,
},
["Seguidora: Abatha, a Alquimista"] = {
166167,
},
["Ressaca do Conduto de Energia"] = {
166169,
},
["Equilíbrio"] = {
166176,
169482,
200576,
223256,
226745,
226773,
296665,
364489,
1294856,
1294860,
1294862,
1294864,
1294889,
},
["Vingança da Luz"] = {
166184,
},
["Flechas de Fogo"] = {
166186,
166903,
186006,
186008,
186012,
},
["Ritual da Vinculação: Reproduzir cena - Adentrando Terralba"] = {
166190,
},
["Ilusão de Reshad"] = {
166203,
},
["Rochedos Ogron"] = {
166206,
166208,
166209,
},
["Estilhaçar Ilusão"] = {
166211,
166212,
},
["Crédito de abate do Malho Sangrento"] = {
166215,
166217,
166258,
},
["Hora de fase da areninha matinal"] = {
166216,
},
["Romper o Malho Sangrento"] = {
166220,
166222,
},
["Armas Melhoradas"] = {
166221,
195777,
},
["Impulso do Javali"] = {
166224,
166225,
166226,
166288,
239772,
239773,
239774,
239776,
},
["Canalização de Botani"] = {
166228,
},
["Sol Botani"] = {
166229,
166231,
},
["Controlador de Ator Evocado"] = {
166235,
166236,
166237,
},
["Tirolesa do Espreitador Visuais"] = {
166239,
},
["Terras Sombrias Estado da Área"] = {
166240,
},
["Fase Pessoal"] = {
166243,
166254,
166256,
348194,
},
["Carregar Relíquia"] = {
166244,
},
["Remover fase pessoal"] = {
166245,
},
["5x 01 Moeda de Devolução da Aliança"] = {
166246,
},
["100x Moeda de Devolução da Aliança"] = {
166247,
166485,
177613,
},
["Abandonar Roona"] = {
166248,
},
["Carregar Relíquia bunny"] = {
166249,
},
["Portal do Trituralma"] = {
166250,
},
["Atar Alma"] = {
166253,
},
["Evento de Onda Morto"] = {
166257,
},
["Enviar Evento - Recepção da Estalagem"] = {
166287,
},
["Mordida Hidrófoba"] = {
166290,
174896,
328273,
372557,
383452,
394287,
1251539,
},
["Pedra de Gelo"] = {
166295,
166301,
},
["Evocar - Garranegra Seguidor"] = {
166297,
},
["Cancelar todas as auras com alvos"] = {
166299,
},
["Asa Rebrilhante"] = {
166300,
},
["Hora de Matar"] = {
166302,
},
["Gume Brilhante"] = {
166303,
166311,
166312,
166327,
166332,
166344,
166345,
},
["Evocar Sopro de Ectoplasma"] = {
166307,
},
["Cuspir Ectoplasma"] = {
166308,
166309,
},
["Tocaieiro do Caos"] = {
166310,
408063,
},
["Talentos Desbloqueados"] = {
166315,
},
["Metamorfosear Poder: Garfo (guarnição)"] = {
166316,
},
["Aumento de poder visual - Garfo (guarnição), Estágio dos trilhos, em movimento"] = {
166318,
},
["Crédito sob o Portal"] = {
166319,
},
["Míssil do Trituralma"] = {
166320,
166321,
},
["Aprender Especialização da Guarnição: Moedor de Pedras"] = {
166323,
},
["Estado do Trituralma"] = {
166325,
},
["[INTERNAL] - Destroy Toxin Barrel"] = {
166326,
},
["Gerar Ondas"] = {
166333,
},
["Crédito de Libertar Gul'dan"] = {
166334,
},
["Desencadear Cho'gall"] = {
166337,
},
["Zona do Trovão"] = {
166340,
166341,
166346,
},
["Detonar Bombas de Mana Crédito"] = {
166343,
},
["Guarnição - Atacar - Fazer sargento ignorar combate"] = {
166349,
},
["Missão de Reconhecimento"] = {
166350,
456918,
},
["Guarnição - Atacar - Forçar lançamento de fazer sargento ignorar combate"] = {
166351,
},
["Furtalma"] = {
166353,
214934,
},
["Transfusão de Poder"] = {
166355,
},
["Cajado Mágico de Cristalfogo"] = {
166356,
},
["Sangue de Ogro"] = {
166357,
},
["Crédito de Missão - Iniciar Ritual [INTERNO]"] = {
166358,
},
["Cajado de Guerra de Lâmina Insculpida"] = {
166359,
},
["Crédito de Missão - Terminar Ritual [INTERNO]"] = {
166360,
},
["Orgulho"] = {
166361,
173488,
305539,
},
["Cova de Goren Visual"] = {
166362,
},
["Tomo das Sombras"] = {
166363,
},
["Evocar Khaano no Coração Morto"] = {
166365,
173161,
175849,
},
["Cristal de Arma"] = {
166366,
},
["Cristal de Arma - Maior"] = {
166367,
},
["Suprimentos do Carrilcruel"] = {
166368,
166370,
},
["Evocar Khaano para o Final"] = {
166383,
171553,
},
["Fase de transição do Salvador do Ajudante "] = {
166384,
},
["Saquear Colmeia de Abelhas"] = {
166386,
},
["Poder de Replicação"] = {
166389,
},
["Conquista de Replicação"] = {
166391,
},
["Crédito de Libertar Cho'gall"] = {
166392,
},
["Crédito de Libertar Teron'gor"] = {
166393,
},
["Enterrar os Mortos"] = {
166394,
},
["Evento de Onda: Evocar Reshad"] = {
166395,
},
["Ataque Relâmpago Arcano"] = {
166397,
166398,
166399,
166404,
197797,
200248,
219536,
235833,
236704,
241069,
1219700,
},
["Chamas Ardentes"] = {
166400,
},
["Corpo Ardente"] = {
166401,
194065,
194067,
194068,
194069,
},
["Portal Negro: Torreões do Poder S"] = {
166402,
},
["Resplendor Ardente"] = {
166403,
166405,
1277557,
},
["Forçar Item: A Saga de Terokk"] = {
166406,
},
["Portal Negro: Liberdade de Cho'gall"] = {
166407,
},
["Portal Negro: Liberdade de Teron'gor"] = {
166408,
},
["Diálogo introdutório de Cho'gall"] = {
166415,
},
["Diálogo de Hadggar"] = {
166416,
},
["Diálogo de Grommash"] = {
166417,
},
["Fortificação da Energização"] = {
166418,
},
["Runa"] = {
166419,
174039,
224349,
261392,
292418,
350401,
350402,
350403,
350404,
},
["Tiro de Precisão"] = {
166420,
257440,
257450,
378907,
464655,
1217719,
},
["Golpe Tóxico"] = {
166421,
166428,
175465,
282069,
284737,
},
["BIC Efeito dummy 1"] = {
166423,
},
["Sound -  Loose File Test zZ-TEST ONLY-Zz"] = {
166424,
},
["Runa de Fortificação Ativa"] = {
166429,
},
["Cristal Inscrito"] = {
166430,
},
["Advertir (Horda)"] = {
166431,
},
["Cristal Volátil"] = {
166432,
},
["Depuração - Guarnição - Forçar necessidade, Necessidade de Fras"] = {
166433,
},
["Lança Rodopiante"] = {
166436,
166440,
},
["Cancelar ausência de dano de PNJ abaixo de 45-90%"] = {
166438,
166439,
},
["Cruzado Caído"] = {
166441,
333117,
},
["Relíquia de Supressão"] = {
166444,
},
["Flecha Incapacitante"] = {
166449,
},
["Evocar Táxi Mãe Corvo - Mestre"] = {
166450,
},
["Almas de Gul'dan Visual"] = {
166453,
},
["Evocar Voo de Dragoleta para o Entreposto"] = {
166454,
},
["Segredo de Syth: Evocar Reshad"] = {
166455,
},
["Tempestade da Dúvida"] = {
166456,
166458,
},
["Trilharma - Guerreiro - Fúria"] = {
166457,
},
["Configurando"] = {
166459,
166470,
},
["Florir da Malevolência"] = {
166461,
166462,
},
["Borrifada Torpe"] = {
166463,
},
["Evolução Parasítica: Fogo"] = {
166467,
},
["Evolução Parasítica: Gelo"] = {
166468,
},
["Evolução Parasítica: Arcano"] = {
166469,
},
["Volte ao Acampamento do Parlacorvo."] = {
166471,
},
["Evocar Animado Odioso"] = {
166472,
},
["Crisálida das Ideias"] = {
166474,
},
["Afinidade Ígnea"] = {
166475,
},
["Afinidade Gélida"] = {
166476,
},
["Liberar Tormenta"] = {
166478,
183788,
183804,
183806,
185008,
344913,
344914,
},
["Tumba de Gelo de Ug'lok"] = {
166480,
178346,
},
["Runa de Nulificação Potencializada"] = {
166482,
},
["5x 02 Moeda de Devolução da Aliança"] = {
166483,
},
["Caçadores de Eco: Evocar Reshad"] = {
166486,
},
["Presença Aterrorizante"] = {
166495,
166496,
307282,
307284,
307588,
307613,
307615,
313273,
399061,
},
["Aura Vil"] = {
166497,
231284,
},
["Missão de rastrear bandeiras - Enavra Varandi"] = {
166501,
},
["Cosmético - Espada Ôgrica"] = {
166506,
},
["Fazendo Desafio"] = {
166508,
},
["Para a pedreira!"] = {
166511,
169259,
},
["Ao Estádio!"] = {
166512,
169258,
},
["Fazer Oferta de Paz"] = {
166515,
},
["As Trevas se Reúnem: Evocar Reshad"] = {
166521,
},
["Vinhas Retalhadoras"] = {
166522,
170025,
361589,
},
["As Trevas se Reúnem: Evocar Percy"] = {
166527,
},
["Terra Rompida"] = {
166530,
166533,
166534,
166535,
172078,
196553,
407015,
407086,
422583,
1237858,
},
["Petisco de Barata Assada"] = {
166532,
166684,
},
["Espetinhos de Rato"] = {
166536,
},
["Vagonete (Aliança)"] = {
166537,
},
["Vagonete (Horda)"] = {
166538,
},
["Prisão Vil"] = {
166539,
168569,
180415,
180418,
181288,
182994,
183017,
184955,
185153,
185185,
185223,
204605,
204607,
204608,
204631,
226405,
241398,
},
["Costela de Javali Tostada"] = {
166540,
166687,
},
["Guarnição - Forçar advertência - Narrativa - Reunir guardas"] = {
166541,
},
["Canhão de Estilhaços"] = {
166543,
166545,
166595,
},
["As Trevas se Reúnem: Evocar Iskar"] = {
166548,
},
["Abandonar \"Batalha das Agulhas\""] = {
166549,
},
["Virar Carta"] = {
166550,
},
["As Trevas se Reúnem: Evocar Raastok"] = {
166552,
},
["As Trevas se Reúnem: Evocar Kura"] = {
166553,
},
["Loop de Canibalizar"] = {
166556,
},
["Na Mira!"] = {
166559,
166561,
293480,
293599,
},
["Leeroy Jenkins c/ Omoplatas do Devoto"] = {
166563,
},
["Impacto de Escória"] = {
166565,
166570,
166571,
203607,
203608,
},
["Evocar Chefe Enavra"] = {
166575,
},
["Enavra Evocar cosméticos"] = {
166576,
},
["Evocar Acólito Parlacorvo"] = {
166577,
168216,
168249,
},
["Carregando Minério Potencializado"] = {
166579,
},
["Guiar Veículo do Evocador"] = {
166581,
168344,
},
["Fleuma Letal"] = {
166587,
262228,
314522,
},
["Kit de Polimento de Armadura do Vindicante"] = {
166592,
},
["Folhas Serrilhadas"] = {
166594,
},
["Advertir (Aliança)"] = {
166596,
},
["Cosmético - Ogro canaliza terra (Tudo c/ efeitos do mundo)"] = {
166597,
},
["Forçar o Jogador a evocar Ka'alu"] = {
166602,
},
["Ventos Fortes"] = {
166603,
262647,
262652,
384744,
},
["Redemoinho de Espinhos"] = {
166605,
},
["Mascote Ativa"] = {
166615,
},
["Espirro Torpe"] = {
166620,
},
["Canalizando Magma"] = {
166622,
},
["Soldado Amador"] = {
166626,
},
["Bile Venenosa"] = {
166629,
},
["Caçadores de Eco: Evocar Percy"] = {
166630,
},
["Escudo de Impacto Ablativo"] = {
166634,
},
["Item - Druida T17 Feral 4P Bônus Efeito Secundário Condutor"] = {
166639,
},
["O Destino da Lua Negra"] = {
166644,
},
["Guarnição - Atacar - Cidadão aterrorizado 1 - Alvo atual"] = {
166645,
},
["Andando sobre o vento"] = {
166646,
},
["Evento de Onda: Evocar Percy"] = {
166647,
},
["Baú do Malho Sangrento"] = {
166648,
},
["Defesa Demoníaca"] = {
166650,
},
["Guarnição - PNJ Aterrorizado"] = {
166651,
},
["Destruindo Cristal"] = {
166653,
},
["Guarnição - PNJ Aterrorizado, Poste"] = {
166654,
},
["Rochas Voadoras"] = {
166656,
166667,
},
["Segredo de Syth: Evocar Percy"] = {
166657,
},
["Corda de Vinhas"] = {
166658,
166659,
166662,
},
["Depuração - Guarnição - Forçar necessidade - Fazendeiro Aterrorizado, Seguindo"] = {
166663,
},
["Cosmético - Tontear (Permanente - Somente girada de cabeça)"] = {
166665,
},
["Dar item - Espada do Strummer"] = {
166666,
},
["Carta dos Presságios"] = {
166669,
},
["Os outros: Boato de Crédito de abate do Árbitro Khan"] = {
166671,
},
["Transformação de Socrethar"] = {
166672,
},
["Golpe Corpo a corpo com uma mão"] = {
166674,
},
["Item - Bônus 4P Druida Equilíbrio T17"] = {
166677,
},
["Caso não seja líder, provoca erro"] = {
166678,
},
["Guarnição - Forçar advertência - Cidadão aterrorizado, seguir"] = {
166681,
},
["Ponte em Chamas"] = {
166683,
166685,
166721,
166730,
},
["Espetinhos de Rato Salteados"] = {
166686,
},
["Foguetes Permitidos"] = {
166688,
},
["Projéteis Permitidos"] = {
166689,
},
["Granadas Permitidas"] = {
166690,
},
["Fissura Demoníaca"] = {
166692,
214254,
214255,
214257,
214631,
242647,
242648,
242649,
},
["Ataque Decisivo"] = {
166693,
166695,
},
["Gatilho de som do elevador"] = {
166694,
},
["Página de Diário Carcomida"] = {
166697,
},
["Depuração - Guarnição - Cidadão Aterrorizado2"] = {
166699,
},
["\"Construir seu Quartel\" - Reforços"] = {
166700,
},
["Fase de Othaar"] = {
166705,
},
["Crédito de abate final 1 [INTERNO]"] = {
166709,
},
["Crédito de abate final 2 [INTERNO]"] = {
166710,
},
["Arremessar Minério"] = {
166711,
174877,
},
["Depuração - Guarnição - Cidadão Aterrorizado1 - Cidadão Aleatório"] = {
166713,
},
["Evocar Sapo Pançudo"] = {
166717,
},
["Evocar sapo pançudo"] = {
166718,
},
["Organismo Vivo"] = {
166719,
},
["Magma Ardente"] = {
166720,
398804,
},
["Arma Derretida"] = {
166722,
224125,
271924,
272664,
272665,
},
["Chuva Congelada"] = {
166723,
166726,
166913,
},
["Guarnição - Acrescentar ícone de vinheta - Cidadão aterrorizado"] = {
166724,
},
["Enviar Ping para Escavão Carvoparte"] = {
166741,
166747,
166763,
},
["Cosmético - Martelo Ôgrico"] = {
166742,
},
["Ocultar Filhotes"] = {
166745,
},
["Evocar - Fuzileiro da Horda 001"] = {
166746,
},
["Metamorfosear Poder: Escudo (guarnição)"] = {
166750,
},
["Flor Arcana"] = {
166751,
166752,
166753,
166754,
166755,
166756,
166757,
166758,
166759,
166760,
166761,
166802,
},
["Cutilada Sanguinolenta"] = {
166767,
273316,
348385,
},
["Depuração - Guarnição - Cidadão Aterrorizado3 (Seguindo Jogador)"] = {
166775,
},
["Decreto da Lei"] = {
166780,
},
["Piloto da Aliança"] = {
166784,
236928,
},
["Rasgadanho"] = {
166786,
},
["Vento Zéfiro"] = {
166789,
166811,
176265,
176266,
177139,
177142,
},
["Rasgadanho Evocar"] = {
166790,
},
["Fase da Irmã dos Segredos"] = {
166791,
},
["Rasgadanho chama bebês"] = {
166792,
166793,
166807,
},
["Torrente de Éter"] = {
166797,
166799,
},
["Coletar Vento Vivo"] = {
166798,
},
["Fantasmômetro 12000"] = {
166806,
},
["Amor de Bebê"] = {
166808,
},
["Evocar - Mestre de Espadas Ancião"] = {
166809,
},
["Duplo da Passagem de Bombardeio"] = {
166810,
},
["Vestígios da Vilania"] = {
166814,
},
["Canalização de Magma"] = {
166816,
},
["Piloto da Horda"] = {
166819,
236920,
},
["Teleporte da Arena: Voltar"] = {
166823,
},
["Telerporte da Arena: Avançar"] = {
166824,
},
["Linha de chegada (Aliança)"] = {
166825,
},
["Determinação Fulgurante"] = {
166831,
},
["Rastreamento Vil"] = {
166832,
},
["Cancelar Rastreamento Vil"] = {
166834,
},
["Evocar Thrall (Luta contra chefe da Barreira do Inferno)"] = {
166843,
},
["Golpe Decisivo"] = {
166845,
166993,
166994,
},
["Linha de chegada (Horda)"] = {
166851,
},
["Carrying Crate (Dwarf Male)"] = {
166852,
},
["Descascando"] = {
166853,
166857,
166858,
},
["Teleporte da Arena: Entrar"] = {
166854,
},
["Pegando a Vara de Pescar"] = {
166856,
167103,
},
["Som da multidão quando Vul'gor morre"] = {
166860,
},
["Karrath morre - som do público"] = {
166861,
},
["Demônio Interior"] = {
166862,
181606,
181608,
225198,
242951,
253765,
272176,
272178,
272182,
337313,
389693,
390137,
390139,
390145,
},
["Evocar Nobambo no Trono"] = {
166863,
},
["Questões de Abandono"] = {
166867,
},
["Piromaníaco"] = {
166868,
205020,
451466,
},
["O Vindicante Nobambo está seguindo você"] = {
166870,
},
["Instabilidade Arcana"] = {
166872,
390661,
},
["Raio Psíquico"] = {
166873,
166874,
166887,
166889,
167284,
167285,
167286,
},
["Cancelar auras do seguidor"] = {
166876,
},
["Renovação da Fonte de Luz"] = {
166879,
302500,
},
["Fingir de Morto Permanente (Laser)"] = {
166880,
166883,
166884,
},
["Item - Ladino T17 Assassinato 4P Bônus"] = {
166886,
},
["Terokk Ch. I Fase"] = {
166888,
},
["Evocar Drek'Thar no Trono"] = {
166890,
},
["Fúria do Racha-crânio"] = {
166898,
},
["Chakram Cortante"] = {
166904,
166907,
166908,
176625,
176626,
176627,
176630,
},
["Tiro Imobilizante"] = {
166906,
260749,
},
["Desencadear feitiços múltiplos - Rylak evocado - Aceitar Missão - Q34354"] = {
166912,
},
["Toca Vulcânica"] = {
166919,
},
["Evocar Ka'alu, a Mãe dos Corvos - Parlacorvos 1"] = {
166921,
168571,
},
["Evocar Ka'alu, a Mãe dos Corvos - Parlacorvos 2"] = {
166922,
168573,
},
["Evocar Ka'alu, a Mãe dos Corvos"] = {
166924,
168014,
168470,
177344,
},
["Cosmético Fingir de Morto"] = {
166925,
},
["Moedinhas de Ferro"] = {
166929,
166935,
166937,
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
["Evocar Ka'alu, a Mãe dos Corvos - Parlacorvos 3"] = {
166931,
168575,
},
["Reunião da Luz"] = {
166933,
166939,
168035,
},
["Ares Revigorantes"] = {
166938,
},
["Dummy Aura - See Rexxar Quest Giver 002(Darktide Roost)"] = {
166964,
},
["Revistando..."] = {
166966,
},
["Perto do Terraço da Aurora"] = {
166967,
},
["Crédito de abata: Fundição da Rocha Negra"] = {
167313,
},
["Cancelar aura dummy - aura dummy - ver Recrutador de Missões Rexxar 002"] = {
166970,
},
["Desencadear feitiços múltiplos - Mirante Ondanegra - Aceitar Missão - Q34450 (Resgate do Rylak)"] = {
166974,
},
["Lâmina do Exarca"] = {
166978,
},
["Zéfiro Cortante"] = {
166981,
266029,
},
["Evocar Anima (Ir para o topo do Mirante Ondanegra)"] = {
166983,
},
["Tornado Uivante"] = {
166984,
166986,
},
["Evocar o Peixão"] = {
166987,
},
["Coletor de Bomba Nuclear"] = {
166989,
},
["Fender"] = {
166997,
167006,
167007,
167544,
198496,
268091,
350732,
400417,
1235552,
1235554,
1235555,
},
["Presença Assombrosa"] = {
167009,
167010,
},
["Controlar Raios"] = {
167014,
},
["Chave dos Grilhões"] = {
167020,
},
["Estandarte Cinzento"] = {
167024,
167025,
167026,
},
["Tempestade Explosiva"] = {
167028,
167029,
167031,
167032,
},
["Cosmético Projétil de Tempestade do Caos"] = {
167033,
},
["Tanque de Escória"] = {
167034,
167035,
167036,
167038,
167041,
},
["Gerar Rei Feiticeiro"] = {
167047,
},
["Teleporte do rei para a Arena"] = {
167048,
},
["Diálogo Introdutório da Arena"] = {
167052,
},
["Frenesi Sanguinário"] = {
167057,
167058,
},
["Diálogo de Vul'gor derrotado"] = {
167059,
},
["Salto Curto"] = {
167063,
167064,
167066,
167067,
},
["Investida Dupla"] = {
167065,
},
["Batida Ancestral"] = {
167068,
},
["Baforada Pútrida"] = {
167071,
167072,
},
["Diálogo da fuga de Cho'gall "] = {
167073,
},
["Diálogo de Cho'gall foragido"] = {
167074,
},
["Cosméticos do Caos"] = {
167081,
},
["Cancelar aura da Pedra do Caos"] = {
167083,
},
["Ventos Corrompidos"] = {
167085,
167086,
167087,
},
["Caçadora Sombria Kajassa: Morte Instantânea Corpo a Corpo de 1 mão"] = {
167099,
},
["Caçadora Sombria Kajassa: Morte Instantânea Corpo a Corpo de 2 mãos"] = {
167101,
},
["Crédito de abate de Malho Sangrento"] = {
167102,
177659,
},
["Testar bônus de versatilidade"] = {
167104,
},
["Queimar Cadáver de Anciente"] = {
167108,
169216,
170769,
},
["Aguilhão Terminal"] = {
167109,
175675,
},
["Colisão Colossal"] = {
167110,
167111,
435328,
435341,
435342,
437824,
437841,
445123,
445290,
445291,
445292,
465833,
465837,
465863,
465872,
465873,
468234,
469580,
469778,
469781,
469784,
469847,
470032,
470034,
470044,
473201,
473202,
1218441,
1219076,
1220626,
1220627,
1222074,
1222076,
},
["Táxi: Da Guarnição da Lua Negra para o Mirante Ondanegra, no Vale da Lua Negra."] = {
167114,
},
["Evocar Trixxy Soldatranca"] = {
167116,
167154,
167160,
},
["Evocar Dilberto Trincaporca"] = {
167117,
167173,
167174,
167175,
},
["5X 03 Moeda de Devolução da Aliança"] = {
167121,
},
["25X Moeda de Devolução da Aliança"] = {
167122,
167125,
},
["100X Moeda de Devolução da Aliança"] = {
167123,
167126,
},
["5X 04 Moeda de Devolução da Aliança"] = {
167124,
},
["Brilho do Caos Fraco"] = {
167127,
},
["O Rei-gadanho: Iniciar"] = {
167128,
},
["Frenesi Zumbidor"] = {
167130,
},
["Cortando Carne"] = {
167133,
258691,
},
["Proteja a Rainha!"] = {
167136,
167137,
},
["O Rei-gadanho"] = {
167138,
},
["O Rei-gadanho: Evocar veículo"] = {
167140,
},
["Apunhalado pelas costas!"] = {
167142,
},
["Ver Aparato Laser"] = {
167144,
},
["Táxi: Da Guarnição de Fogofrio para o Mirante Ondanegra, no Vale da Lua Negra."] = {
167149,
},
["Evocar Azuka"] = {
167157,
},
["Contador"] = {
167159,
224614,
},
["O Rei-gadanho: Saída por teleporte"] = {
167162,
},
["Evocar cena do lado do cliente: Corvos"] = {
167163,
},
["Balão Sísmico"] = {
167164,
},
["Astúcia do Rylak"] = {
167165,
},
["Evocar bunny de diálogo"] = {
167166,
},
["Crédito de ponto de controle"] = {
167168,
168792,
},
["Teleportar para Solavera"] = {
167169,
},
["Evocar Brutalizador Solavera"] = {
167176,
167177,
},
["Compressão"] = {
167178,
},
["Cosmético arcano gera feitiço azul"] = {
167181,
},
["Enviar Ping Bunny - Fazer desaparecer antes"] = {
167182,
},
["Desencadear Hadggar 01"] = {
167183,
},
["Desencadear Hadggar 02"] = {
167184,
},
["Explosão de Bomba de Fragmentação"] = {
167185,
},
["Pancada Arcana"] = {
167186,
387067,
422813,
},
["Wor'var: Motivar Peão"] = {
167189,
},
["Item - Bônus 2P T17 de Cavaleiro da Morte de Sangue"] = {
167192,
},
["De Volta à Base!"] = {
167193,
169295,
},
["Canalizar Tempestade"] = {
167196,
289437,
470205,
},
["Gerar Vinhas"] = {
167197,
},
["Impacto de Água"] = {
167199,
170874,
259054,
275937,
278761,
289472,
289478,
289479,
289482,
451052,
},
["Ferida Arcana"] = {
167200,
225857,
1223222,
},
["Concentração dos Elementos"] = {
167205,
},
["Flecha Medicinal Amarela"] = {
167209,
1225181,
},
["Final: Barco da Horda"] = {
167212,
},
["Final: Barco da Aliança"] = {
167213,
},
["Seguidor: Brutus"] = {
167218,
},
["Crédito de abate - Jarro Ôgrico"] = {
167219,
},
["Teleportar para fora: Horda"] = {
167220,
},
["Teleporte para fora: Aliança"] = {
167221,
},
["Seguidor: Pugilista Maguula"] = {
167225,
},
["Evocar Brutus"] = {
167226,
},
["Zaela - Gatilho Geral 4 para os passageiros"] = {
167228,
},
["Fúria Imensa"] = {
167231,
},
["Corrente - da base ao pescoço"] = {
167235,
},
["Desencadear Túnel"] = {
167236,
},
["Aura dummy - ver Conchita Pakita (Completar missão - Guerra dos Espinhos)"] = {
167238,
},
["Tiro na Perna"] = {
167240,
},
["Cancelar aura dummy - ver Conchita Pakita"] = {
167243,
},
["Evocar Pugilista Maguula"] = {
167245,
},
["Esmagamento Terreno"] = {
167246,
295985,
295988,
335549,
},
["Almas Malditas"] = {
167247,
},
["Trespassado por Lanças"] = {
167248,
},
["Ganchos de Aço"] = {
167252,
167255,
},
["Cinzas de A'kumbo"] = {
167253,
},
["Testar estado do eixo"] = {
167256,
},
["Guarnição - Atacar - Cidadão Aterrorizado nos calcanhares"] = {
167258,
},
["Petroglifo de Obsidiana do Lobo do Gelo"] = {
167262,
},
["Evocar Flint Umbramais"] = {
167263,
},
["Crédito de abate: Assistiu à Reunião dos Senhores da Guerra"] = {
167265,
},
["Flor Generosa de Ba'ruun"] = {
167268,
},
["Devastador"] = {
167269,
168988,
236279,
236282,
458006,
458008,
},
["Golpes Pesados"] = {
167272,
168989,
366823,
},
["Sussurros de Rai'vosh"] = {
167273,
},
["Evocar Sangreflor"] = {
167274,
},
["Espírito de Shinri"] = {
167275,
174004,
},
["Talbuque Guardião"] = {
167276,
},
["Enfrentando Depuração"] = {
167278,
},
["Golpe Temerário"] = {
167287,
},
["Teleportar de Volta"] = {
167288,
},
["Evocar Jaula de Y'kish"] = {
167289,
},
["Abandonar Teleporte"] = {
167292,
},
["Chuva de Pedras"] = {
167295,
167300,
313768,
},
["Depuração - Guarnição - Bunny - Local Seguro"] = {
167297,
},
["Lançar à frente"] = {
167299,
},
["Pegando Cristais"] = {
167301,
},
["Cosmético de Pedra"] = {
167302,
167537,
168337,
},
["Gatilho geral 70 para si e para as evocações"] = {
167303,
},
["Cavalgar Prolemadre Assoladora"] = {
167307,
},
["Explodir Mina de Proximidade"] = {
167308,
},
["Crédito de abate: Magnaron Colossal"] = {
167310,
},
["Cosméticos do Poço das Almas"] = {
167312,
},
["Mate a sua centena: Evocar Combatente"] = {
167314,
},
["Base da Horda Defendida"] = {
167315,
167425,
},
["Queda de Terokk: Iniciar"] = {
167316,
},
["O Avatar de Terokk: Iniciar"] = {
167317,
},
["Esmagado"] = {
167318,
167348,
167357,
172131,
254875,
285671,
289858,
294928,
300895,
342396,
361941,
364000,
364015,
430555,
442242,
442296,
1234251,
1244367,
1251019,
},
["Passagem de bombardeio - Ponto de Captura Alvo 1"] = {
167320,
},
["Passagem de bombardeio - Ponto de Captura Alvo 2"] = {
167321,
},
["Passagem de bombardeio - Ponto de Captura Alvo 3"] = {
167322,
},
["Passagem de bombardeio - Ponto de Captura Alvo 4"] = {
167323,
},
["Passagem de bombardeio - Ponto de Captura Alvo 5"] = {
167324,
},
["Passagem de bombardeio - Ponto de Captura Alvo 6"] = {
167325,
},
["Lagostromancia"] = {
167326,
},
["Atordoado."] = {
167327,
178556,
},
["Voo do Entreposto para a Peleja da Sombra."] = {
167328,
167360,
},
["Mordida de Presavento"] = {
167329,
167334,
},
["Investida do Brigão"] = {
167331,
},
["Testar Cadeia de Raios"] = {
167332,
},
["Queda de Terokk"] = {
167333,
},
["Queda de Terokk: Evocar veículo"] = {
167335,
},
["Zomstrok"] = {
167336,
},
["Crédito de abate: Portões de Tanaan"] = {
167337,
},
["Evocar Maralvo"] = {
167338,
},
["Evocar Bandoleiro"] = {
167339,
167340,
},
["Gás Debilitante"] = {
167344,
},
["Super DPT Passivo"] = {
167347,
},
["Aura de Bondade de Juan"] = {
167349,
},
["Pegando Fogo"] = {
167356,
279506,
},
["Gorgrond - Barreira do Tesouro do Moinho - B1 - Forçar lançamento no veículo"] = {
167359,
},
["Estrelinha de Ferro"] = {
167362,
},
["Estouro de Escória"] = {
167370,
},
["Evocar Gosma Derretida"] = {
167372,
167376,
167377,
167378,
},
["Incenso Confusional"] = {
167379,
},
["Golpe dummy"] = {
167381,
},
["Evocar Patrulheira Sombria Velonara"] = {
167382,
176056,
176074,
},
["Evocar Hulda Umbralâmina"] = {
167383,
176095,
176100,
},
["HOTDP - Estandarte da Horda de Ferro"] = {
167384,
167640,
167711,
167712,
},
["Hipergolpe"] = {
167385,
335642,
1255962,
},
["Evocar Cria de Magcharco"] = {
167386,
167387,
167388,
},
["Broto Outonal"] = {
167389,
},
["Broto da Floresta"] = {
167390,
},
["Evocar Cria da Cria de Magcharco"] = {
167391,
167393,
167396,
},
["Broto de Alga"] = {
167392,
},
["Broto de Beladona"] = {
167394,
},
["Broto de Espoleta"] = {
167395,
},
["Broto do Sol"] = {
167397,
},
["Abrasando"] = {
167398,
464538,
},
["Transformar em Árvore"] = {
167399,
},
["Chute Frontal"] = {
167404,
},
["Queda de Terokk: Transfomar em amaldiçoado"] = {
167408,
},
["Bônus de Versatilidade"] = {
167409,
},
["Vigília de Hadggar"] = {
167410,
167421,
167459,
167461,
},
["Paralisado no tempo"] = {
167413,
},
["Caldeirão do Poder"] = {
167414,
},
["Gorgrond - Barreira do Tesouro do Moinho - Abrir método e validar"] = {
167416,
},
["Batida Tectônica"] = {
167417,
372735,
388211,
418121,
455251,
1264503,
},
["Evocar Kajassa"] = {
167418,
},
["Rugido Atemorizante"] = {
167427,
240577,
},
["Colocar Incenso"] = {
167443,
},
["Incenso Colocado"] = {
167444,
},
["Gatilho Geral 1"] = {
167447,
},
["Incenso"] = {
167448,
198730,
290725,
397747,
},
["Fracasso - Krika diz texto errado aleatório"] = {
167450,
},
["Crédito de Incenso"] = {
167452,
},
["Queda de Terokk: Apagão"] = {
167454,
},
["Explosão de Sombras"] = {
167458,
176236,
269833,
1242075,
1242076,
1242089,
},
["Cosmético - Explosão do Caos de si"] = {
167460,
1287554,
},
["Interagir com Cristal de Caos"] = {
167462,
},
["Desencadear Rokhan"] = {
167464,
},
["Canhão Destruidor"] = {
167466,
167467,
167468,
167471,
},
["Controlar Terra"] = {
167470,
},
["Perfurado por Lança"] = {
167473,
247394,
},
["Ler Pergaminho Sagrado"] = {
167475,
167476,
167745,
},
["Pergaminho Sagrado Escolhido"] = {
167481,
},
["Crédito do Pergaminho"] = {
167482,
},
["Arremessar Plumas Sagradas"] = {
167488,
167489,
},
["Plumas Sagradas"] = {
167490,
},
["Crédito de Penas"] = {
167491,
},
["Sem saída"] = {
167492,
167497,
167498,
167499,
168992,
},
["Colocar Água Benta"] = {
167493,
},
["A Água Benta foi colocada"] = {
167494,
},
["Crédito de Água Benta"] = {
167495,
},
["Água Benta"] = {
167496,
},
["Crédito de Fale com Presatroz"] = {
167500,
176304,
},
["Reproduzir cena do cliente: Gronn Mutilado"] = {
167506,
},
["Evocar Krikka"] = {
167507,
},
["Reproduzir cena do cliente: Crédito de Missão de Gronn Mutilado"] = {
167509,
},
["Forçar lançamento de Evocar Krikka"] = {
167511,
},
["Reproduzir cena do cliente: Cancelar Gronn Mutilado"] = {
167512,
},
["A Ferros"] = {
167513,
167515,
167524,
},
["Todas as habilidades desbloqueadas"] = {
167517,
167518,
168021,
},
["Armadilha de Rylak"] = {
167520,
},
["Evocar Mão Despedaçada"] = {
167521,
},
["Ordem do Rei-gadanho"] = {
167522,
},
["Olhos"] = {
167536,
},
["Carregando Caixote"] = {
167539,
171187,
171198,
171205,
173166,
188220,
189451,
261780,
279671,
280147,
313797,
372485,
373664,
377278,
377279,
382644,
390430,
390904,
399082,
407964,
457128,
457394,
1229166,
},
["Impacto do Orbe de Sangue"] = {
167540,
},
["Desenganchar"] = {
167545,
},
["Forçar Lançamento - Evocar Greblin Chiadeira (Recrutador de Missões)"] = {
167546,
},
["Queda de Terokk: Evocar ator Lithic"] = {
167548,
},
["Teleporte do Altar"] = {
167550,
},
["Canal do Orbe de Olhos Sangrentos"] = {
167551,
},
["Altar de Olhos Sangrentos FX (Vert)"] = {
167552,
},
["Osso Encontrado"] = {
167557,
},
["Sombra Cortante"] = {
167558,
167559,
170466,
174433,
},
["Veneno Destruidor"] = {
167565,
167566,
167569,
167728,
168589,
168606,
},
["Bicada, o Majestoso"] = {
167568,
},
["Elekk Ferido"] = {
167570,
},
["Concentração de Rajada de Gelo"] = {
167572,
},
["Abrir à Força"] = {
167573,
},
["Queda de Terokk: Evocar Guarda da Garra"] = {
167574,
},
["Gatilho Geral 1 para Rexxar"] = {
167575,
},
["Evocar Drek'Thar na Floresta dos Espíritos"] = {
167578,
},
["Evocar Nobambo na Floresta dos Espíritos"] = {
167579,
},
["Evocar Ka'alu"] = {
167580,
168579,
174120,
},
["Forçar Lançamento de Evocar Ka'alu"] = {
167581,
},
["Uivo Primevo"] = {
167583,
},
["Carregando Ouro"] = {
167588,
},
["Disparo Superaquecido"] = {
167589,
},
["Empurrar"] = {
167592,
218614,
237328,
249261,
249717,
253675,
253676,
255321,
255322,
258846,
264459,
317354,
320333,
321085,
345848,
359132,
362165,
1309457,
},
["Amputação da Lâmina de Punho"] = {
167593,
167613,
177400,
},
["Garras Dilacerantes"] = {
167597,
173173,
173876,
174820,
184025,
185425,
194639,
258143,
282444,
289560,
304538,
1244632,
1284583,
},
["Guarnição - Atacar - Estágio 3 - Encerrar estágio do cenário"] = {
167601,
},
["Pilotar Mecarretalhador"] = {
167608,
},
["Cena do Vaga-lume"] = {
167611,
},
["Guarnição - Forçar necessidade - Saída do Lenhador"] = {
167612,
},
["Bico Afiado"] = {
167614,
278139,
},
["Golpe Ressonante"] = {
167616,
},
["Lutar até a Morte"] = {
167624,
167751,
167776,
},
["Pena Sangrenta"] = {
167625,
167626,
167627,
},
["Cristal Destruidor"] = {
167628,
},
["Aura dummy - ver Greblin Chiadeira (Precipício Esfacelado)"] = {
167635,
},
["Cancelar aura dummy - ver Greblin Chiadeira (Precipício Esfacelado)"] = {
167636,
},
["Sair do Carrilcruel"] = {
167638,
167639,
167644,
167645,
},
["Borrifada de Sangue"] = {
167641,
185017,
188852,
188863,
188864,
188870,
386187,
},
["Estouro de Espetos"] = {
167642,
},
["Seguidor: Blook"] = {
167643,
},
["Soltar Penas"] = {
167647,
167648,
167649,
167650,
},
["Ativar todas as Pilhas de Cinzas"] = {
167651,
},
["Ruína Elemental"] = {
167652,
167653,
167654,
},
["Item - Cavaleiro da Morte T17 Gelo 4P Controlador"] = {
167655,
170205,
},
["Dormindo Sentado"] = {
167659,
279653,
},
["O Carrilcruel"] = {
167663,
167665,
174943,
174944,
387368,
387369,
},
["Míssil Arcano"] = {
167669,
},
["Arrebentando a Ondanegra"] = {
167673,
},
["Baforada Solar"] = {
167679,
167687,
1242138,
},
["Explosão do Pedregulho"] = {
167681,
472370,
},
["Item - Sacerdote T17 Sagrado 4P Bônus"] = {
167684,
},
["Garrison - Construct - Not Moving"] = {
167685,
},
["Evento de Hansel"] = {
167689,
},
["Crédito de abate da Ondanegra"] = {
167692,
167750,
167964,
170521,
170614,
170870,
171115,
},
["Item - Sacerdote T17 Disciplina 4P Efeito"] = {
167694,
},
["Limpar a Mente"] = {
167695,
},
["Item - Bônus 4P Paladino Sagrado T17"] = {
167697,
},
["Bandeira de evento de Hansel"] = {
167698,
},
["Item - Xamã T17 Restauração 4P Bônus"] = {
167702,
},
["Harmonia dos Elementos"] = {
167703,
},
["Desencadear Hansel"] = {
167704,
},
["Guarnição - Gerador Walla - Taverna"] = {
167705,
178678,
},
["Escotilhas de Chamas"] = {
167706,
177291,
280113,
},
["Radiação Solar"] = {
167708,
167710,
},
["Guarnição - Gerador Walla - Obter densidade de PNJ"] = {
167713,
},
["Item - Bônus 4P Druida Restauração T17"] = {
167714,
},
["Sabedoria da Natureza"] = {
167715,
177794,
},
["Orientação de Chi-ji"] = {
167717,
},
["Item - Monge T17 Tecelão da Névoa 4P Bônus"] = {
167718,
},
["Pedregulhos"] = {
167720,
226230,
},
["Armadilha de Ferro"] = {
167724,
180609,
},
["Bode Fantasmagórico"] = {
167731,
},
["Armadilha Armada"] = {
167733,
},
["Ferido!"] = {
167734,
172200,
1297031,
},
["5X 04 Moeda de Devolução da Horda"] = {
167735,
},
["25X 04 Moeda de Devolução da Horda"] = {
167736,
},
["100X 04 Moeda de Devolução da Horda"] = {
167737,
},
["Aura Calcinante"] = {
167738,
167739,
},
["Item - Bônus 4P Paladino Proteção T17"] = {
167740,
},
["Sangrento"] = {
167741,
167746,
},
["Defensor da Luz"] = {
167742,
},
["Vapor de Água Benta"] = {
167744,
},
["Aliado em potencial: Descarga de cena"] = {
167747,
},
["Vitória da Aliança"] = {
167748,
177783,
},
["Vitória da Horda"] = {
167749,
177782,
},
["Golpe Decapitador"] = {
167753,
},
["Arremessando Rocha Grande"] = {
167754,
},
["Guarnição - Porta-estandarte - Horda"] = {
167758,
},
["Enviar Ping pro Chefe usar Lançar"] = {
167760,
},
["Cosmético Uivo Sanguinário"] = {
167761,
},
["Absorver Vento"] = {
167763,
},
["Enviar Ping para Espreitador Sangrento"] = {
167766,
},
["Reproduzir introdução de Hadggar"] = {
167768,
173155,
},
["Teleportar para Tanaan"] = {
167771,
},
["Guarnição - Porta-estandarte - Definir novo local"] = {
167773,
},
["Explosão Cegante"] = {
167774,
396520,
},
["Guarnição - Porta-estandarte - Definir novo local (feitiço de interação)"] = {
167778,
},
["Guarnição - Porta-estandarte - Horda (sobre si)"] = {
167779,
},
["Óculos Escuros Ôgricos"] = {
167780,
},
["Visual de Pintura"] = {
167790,
},
["Furacão de Lâminas"] = {
167791,
},
["5X 03 Moeda de Devolução da Horda"] = {
167793,
},
["25X 03 Moeda de Devolução da Horda"] = {
167794,
},
["100X 03 Moeda de Devolução da Horda"] = {
167795,
},
["5X 02 Moeda de Devolução da Horda"] = {
167796,
},
["25X 02 Moeda de Devolução da Horda"] = {
167797,
},
["100X 02 Moeda de Devolução da Horda"] = {
167798,
},
["5X 01 Moeda de Devolução da Horda"] = {
167799,
},
["25X 01 Moeda de Devolução da Horda"] = {
167800,
},
["100X 01 Moeda de Devolução da Horda"] = {
167801,
},
["Evocar Porco-navalha"] = {
167802,
},
["Visual de Jennica"] = {
167804,
},
["Evocar Velonara"] = {
167805,
},
["Enviar Ping pro Chefe usar Investida Voadora"] = {
167813,
},
["Azuka Furiagume"] = {
167816,
},
["Evocar Hulda"] = {
167818,
},
["Bainha de Arma Ôgrica"] = {
167820,
},
["Portal para Ashran"] = {
167821,
167840,
},
["Goren comendo carne"] = {
167829,
167836,
},
["Destruir Cristal de Alma"] = {
167832,
},
["Óculos de Hipnose"] = {
167833,
},
["Portal para Gorgrond"] = {
167835,
373516,
},
["Permitir missão do seguidor Tormmok"] = {
167837,
},
["Hipnotizar Bicho"] = {
167839,
},
["Seguidor: Alto Centurião Tormmok"] = {
167843,
},
["Taxi: Shadowmoon Garrison to Broken Precipice, Nagrand"] = {
167848,
},
["Quadro de unidade"] = {
167854,
177684,
244310,
},
["Guarnição - Porta-estandarte - Loc - Aura"] = {
167858,
},
["Portal para Talador"] = {
167859,
},
["Portal para Nagrand"] = {
167861,
1223329,
},
["Tog, o Rasgaterra"] = {
167863,
},
["Guarnição - Definir ignorar combate"] = {
167864,
},
["Múrmur do Murmúrio"] = {
167865,
},
["Saquear e Pilhar"] = {
167874,
167875,
167876,
},
["Arrastar pelas Correntes"] = {
167879,
167880,
167881,
167882,
172860,
176287,
},
["Golpe da Garranegra"] = {
167883,
176227,
177134,
},
["Guarnição - Atacar - Estágio 3 - Iniciar Temporizador do Cenário"] = {
167886,
},
["Rocha Negra: Armando os prisioneiros (A)"] = {
167887,
},
["Animação pequena de Hadggar"] = {
167890,
},
["Animação grande de Hadggar"] = {
167891,
},
["Aggro Trigger"] = {
167892,
},
["Cortar Lenha"] = {
167895,
167896,
167897,
168641,
258409,
290604,
290606,
},
["Achar Lenho da Guarnição"] = {
167898,
167924,
},
["Alma Arruinada"] = {
167899,
167926,
340784,
340786,
344919,
352231,
352233,
363250,
363251,
},
["Desaparecimento dos Ajudantes"] = {
167900,
},
["Queda de Terokk: Apagão Mais Longo"] = {
167901,
},
["Antichama Vil"] = {
167909,
},
["Barco Longo Kvaldir"] = {
167910,
230464,
230491,
},
["Lenhador Aprendiz"] = {
167911,
},
["Códice Demoníaco"] = {
167916,
176538,
176543,
176545,
176546,
},
["Evocar Bruto Combatente"] = {
167918,
167939,
},
["Enviar Ping para Evocador de Combatentes"] = {
167919,
},
["Matar Combatente Evocado"] = {
167921,
273037,
365893,
},
["Poder"] = {
167922,
183130,
204277,
282002,
282003,
283845,
283846,
289670,
289671,
289749,
289750,
289751,
289752,
289753,
289754,
289755,
289756,
289757,
289758,
289759,
289760,
289761,
289762,
289763,
289764,
289920,
306206,
309006,
309010,
341429,
341430,
342788,
343483,
343518,
343868,
344613,
344687,
344831,
1246347,
1249354,
1249355,
1249356,
1249357,
1249358,
1249572,
},
["Me encontre na caverna: Aceitar missão"] = {
167925,
},
["Armadilha Acionada"] = {
167929,
167933,
169163,
169164,
169441,
169443,
169444,
182829,
277367,
317716,
317718,
317721,
317724,
317726,
317728,
},
["Evocar Combatente da Cavalaria"] = {
167930,
167938,
},
["Um Hospedeiro Digno: Aura de fase"] = {
167934,
},
["Evocar Homer"] = {
167936,
169166,
169168,
},
["Evocar Tomasino Campedra"] = {
167937,
169167,
169169,
},
["Iniciar Carregamento"] = {
167940,
},
["Um Hospedeiro Digno: Teleporte"] = {
167941,
},
["Cosmético - Pilar de lava ôgrico impacto na base (escala x 3,00)"] = {
167943,
},
["Lenhador Profissional"] = {
167946,
},
["Lenhador Especialista"] = {
167947,
},
["Pesquisa: Tinta do Ataguerras"] = {
167948,
167950,
},
["Montaria"] = {
167949,
168144,
168147,
256439,
312098,
363912,
368518,
369169,
1245622,
},
["Morte de Alma Atormentada"] = {
167951,
199383,
},
["Visual de Machado do Peão"] = {
167957,
},
["Mate a sua centena: Teleportar para o Centro"] = {
167960,
},
["Evocar Lenhador Peão da Horda"] = {
167961,
168043,
168200,
170206,
170501,
},
["Evocar Lenhador de Facção Recolhedor"] = {
167962,
167970,
168202,
170162,
170499,
},
["Hora de fase de desmoronamento adiantada"] = {
167963,
},
["Arbusto de Espinhos"] = {
167966,
167977,
},
["Trecho de Espinhos"] = {
167967,
177497,
},
["Estrela de Ouro"] = {
167971,
289409,
},
["Rapel do Lenhador"] = {
167972,
167974,
},
["Área de Emboscada"] = {
167973,
},
["Topo do Topo do Tanque"] = {
167976,
},
["Cerveja deliciosa"] = {
167982,
},
["Combater os Arakkoa"] = {
167990,
},
["Diálogo depois do evento da onda"] = {
167991,
},
["Chamar Vindicante Mo'mor"] = {
167995,
},
["O Avatar de Terokk: Evocar Veículo"] = {
167996,
},
["Chamar Caçadora Sombria Kajassa"] = {
167997,
},
["Lança-chamas de Geringonças"] = {
168000,
},
["Aterrissado"] = {
168007,
168106,
},
["Poder do Brado Guerreiro"] = {
168008,
168620,
},
["Insígnia de Flecha"] = {
168012,
},
["Evocar Mãe Corvo Varreventos - Mestre"] = {
168022,
},
["Lança-chamas de Geringonças Beliscapito - Mestre (ELP)"] = {
168024,
},
["Mochila da Madeireira"] = {
168026,
170069,
},
["Serrote da Madeireira"] = {
168028,
},
["Desafio das Chamas"] = {
168029,
168030,
},
["Flecha Fulgurante Cosmética"] = {
168031,
168033,
168034,
169188,
169189,
169190,
169191,
169196,
169197,
},
["Escavação"] = {
168044,
168045,
168046,
168057,
168058,
168060,
168061,
168062,
168066,
168073,
169127,
291447,
432613,
432620,
455799,
459344,
464631,
467704,
},
["Batalha das Agulhas - Gerar Chefe"] = {
168047,
},
["Cosmético - Empunhar fuzil e atirar B"] = {
168049,
},
["Cosmético - Atirar"] = {
168050,
},
["Guarnição - Evento - Atacar - Estrutura em chamas - Cosmético baixo"] = {
168052,
},
["Guarnição - Evento - Atacar - Estrutura em chamas - Cosmético médio"] = {
168054,
},
["Guarnição - Evento - Atacar - Estrutura em chamas - Cosmético alto (em chamas)"] = {
168056,
},
["Bênção Sombria de Shango"] = {
168063,
},
["Cosmético - Disparo B"] = {
168064,
},
["Convocar Heróis"] = {
168065,
},
["Cosmético - Empunhar fuzil e atirar A"] = {
168068,
},
["Cosmético - Disparo A"] = {
168069,
},
["Convocar Elementos"] = {
168070,
},
["Cura Cosmética"] = {
168074,
168075,
168076,
},
["Batalha das Agulhas - Evocar Campeão"] = {
168077,
},
["Grito Rompedor"] = {
168085,
},
["Saraivada Aniquiladora"] = {
168086,
168203,
169202,
},
["Torre Aniquiladora B"] = {
168087,
168090,
168091,
},
["Muralha Arcana"] = {
168089,
168098,
168099,
192933,
373290,
},
["Torre Aniquiladora A"] = {
168093,
168094,
168096,
},
["Bomba Retalhadora"] = {
168097,
},
["Gatilho de área do Queimador de Esporos"] = {
168100,
},
["Uivo Inquietante"] = {
168104,
178522,
196543,
255899,
357943,
},
["Maré Rápida"] = {
168105,
},
["Talentos do Tipo 2 desbloqueados"] = {
168109,
},
["Talentos do Tipo 3 desbloqueados"] = {
168110,
},
["Talentos do Tipo 4 desbloqueados"] = {
168111,
},
["Talentos do Tipo 5 desbloqueados"] = {
168113,
},
["Talentos do Tipo 6 desbloqueados"] = {
168114,
},
["Criar Luva"] = {
168115,
168686,
168709,
168722,
168735,
168748,
168761,
181724,
185212,
187902,
187914,
187922,
187930,
240422,
242858,
252889,
254634,
254635,
254636,
254777,
},
["Estabeleça sua guarnição"] = {
168116,
},
["Cosmético - Expressão Comer (Pão)"] = {
168117,
},
["OLD - Restaurar Dionor"] = {
168119,
},
["Montagem Delicada da Didi"] = {
168121,
169078,
},
["Tomar Chaves"] = {
168122,
233981,
},
["Atacar!"] = {
168125,
169784,
245399,
245400,
277702,
289572,
292151,
292154,
323965,
325271,
325273,
326156,
326163,
354339,
357760,
357763,
357764,
382431,
392274,
392290,
392428,
392431,
392433,
432511,
444424,
1233584,
1259633,
1262291,
},
["Lança-napalm"] = {
168127,
},
["Destrancar Baú"] = {
168128,
170675,
376925,
},
["Cajado do Cristaleiro"] = {
168130,
},
["Avatar de Terokk"] = {
168131,
174708,
},
["Definir Fase"] = {
168136,
271820,
},
["O Avatar de Terokk: Fase de Desaparecimento - LançamentoIA"] = {
168140,
178794,
},
["Definir Nível"] = {
168143,
168150,
168151,
168242,
168243,
168244,
168245,
168389,
},
["Cena da Barata"] = {
168145,
},
["Subir Nível"] = {
168154,
168155,
168156,
168157,
168158,
168159,
168160,
168161,
168162,
168235,
168236,
168237,
168238,
168239,
168240,
168241,
168246,
168395,
189387,
},
["Carregando Abóboras"] = {
168166,
172879,
},
["Gronn Esmaga"] = {
168167,
168227,
},
["Cosmético - Geração de Dionor FX"] = {
168170,
},
["Morcego"] = {
168171,
168173,
189823,
},
["Reciclagem"] = {
168178,
168179,
168180,
174798,
176598,
220971,
220972,
220973,
1229930,
},
["Crédito de arena"] = {
168182,
},
["Desencadear Carga"] = {
168185,
},
["Carregando Saco"] = {
168189,
172964,
370753,
},
["Ressuscitando Dionor"] = {
168190,
},
["Visual de Tumba"] = {
168193,
},
["Canalização do Necromante"] = {
168194,
},
["Carregando Abóboras 2"] = {
168195,
},
["Necromante canalizando projétil"] = {
168196,
},
["Míssil Teleguiado \"Namoscas\" XD-57"] = {
168207,
378089,
},
["Taxi: Frostfire Garrison to Broken Precipice, Nagrand"] = {
168209,
},
["Evocar Alvo de Salto"] = {
168211,
},
["Colisão da Estrela de Ferro"] = {
168217,
168218,
179530,
179531,
},
["Raio Abotocador Preservado"] = {
168224,
},
["Combustível de Foguete"] = {
168225,
194021,
},
["Asa Quebrada"] = {
168230,
},
["Dar Saque"] = {
168231,
},
["Evocar Máquina Voadora Portátil Descartável"] = {
168232,
170407,
},
["Plataforma de Lançamento de Ferro"] = {
168251,
168252,
},
["Decolar!"] = {
168253,
184194,
246719,
291613,
},
["Puxando"] = {
168254,
168256,
254149,
254166,
262751,
307271,
307840,
313684,
324361,
324363,
345964,
462615,
464746,
468294,
468295,
1270894,
},
["Visual de erguer ogro "] = {
168260,
},
["Enviar ping para Lâmina Trovejante"] = {
168262,
},
["Ping de Lâmina Trovejante Periódica"] = {
168263,
},
["Guarnição - Ataque - Vitória - Horda - Médio"] = {
168265,
},
["Guarnição - Ataque - Vitória - Horda - Baixo"] = {
168266,
},
["Ativar Guardião Esquecido"] = {
168267,
},
["Canalização cosmética"] = {
168271,
},
["Constructo Esquecido"] = {
168272,
168276,
},
["Dionor Evocado Permanente FX"] = {
168277,
},
["Som do Cântico de Karrath"] = {
168278,
},
["Ativar Motor Esquecido"] = {
168281,
},
["Enviar ping para Acólito"] = {
168282,
},
["Unidade de Carga Aérea"] = {
168283,
},
["Visual de Berloque"] = {
168285,
},
["O Avatar de Terokk: Matar Karrath"] = {
168287,
170424,
170439,
},
["Modelo de Feitiço de Arqueologia"] = {
168289,
},
["Machado Lobo do Gelo Mordido"] = {
168290,
},
["Scrimshaw do Ancestral Lobo do Gelo"] = {
168291,
},
["Sapatos de Neve de Pele de Lobo"] = {
168292,
},
["Tambores do Cantaguerras"] = {
168293,
},
["Rombo Gritante"] = {
168294,
},
["Pique Cerimonial do Brado Guerreiro"] = {
168295,
},
["Martelo do Metalúrgico"] = {
168296,
},
["Foles Elementais"] = {
168297,
184919,
},
["Navalha da Rocha Negra"] = {
168298,
},
["Machado Balanceado"] = {
168299,
},
["Adaga com Gancho"] = {
168300,
},
["Anzol de Pesca Farpado"] = {
168301,
},
["Olho Calcificado num Pote"] = {
168302,
},
["Agulhas de Tatuagem Cerimonial"] = {
168303,
},
["Ídolo de Marfim Rachado"] = {
168304,
},
["Talismã Ancestral"] = {
168305,
},
["Frasco de Flamóleo"] = {
168306,
},
["Colar de Dente de Gronn"] = {
168307,
},
["Profecia do Juízo Final"] = {
168308,
},
["Pedra de Sucessão Pedramalho"] = {
168309,
},
["Algemas de Pedra"] = {
168310,
},
["Figura de Ogro"] = {
168311,
},
["Pictograma Entalhado"] = {
168312,
},
["Escudo do Gladiador"] = {
168313,
},
["Almofariz e Pilão"] = {
168314,
},
["Olho de Har'gunn, o Cego"] = {
168315,
},
["Dentadura de Pedra"] = {
168316,
},
["Arnês de Cavalgar Rylak"] = {
168317,
},
["Estela com Decreto Imperial"] = {
168318,
},
["Anel de Dedo do Pé do Rei-feiticeiro"] = {
168319,
},
["Malho de Guerra do Chefe Guerramalho"] = {
168320,
},
["Apanhador de Sonhos"] = {
168321,
},
["Urna Funerária"] = {
168322,
},
["Pergaminhos Decretais"] = {
168323,
},
["Orbe Solar"] = {
168324,
313017,
1254323,
1254326,
1254353,
1254355,
},
["Relógio de Sol"] = {
168325,
},
["Máscara do Sacerdote da Garra"] = {
168326,
},
["Apanhador de Sonhos dos Exilados"] = {
168327,
},
["Cristal Apexis"] = {
168328,
},
["Hieróglifo Apexis"] = {
168329,
},
["Pergaminho Apexis"] = {
168330,
},
["Bicador de Terokk"] = {
168331,
},
["Criar Berloque"] = {
168339,
168678,
168701,
168714,
168727,
168740,
168753,
181732,
185220,
240421,
242864,
252882,
254782,
400691,
421775,
1270703,
},
["Lobo Fantasma de Aggra"] = {
168340,
},
["Sistema de Entregas \"Celesterror\""] = {
168342,
168343,
},
["Assar Marshmallow"] = {
168346,
260079,
1294726,
},
["Desaprender Cortar Lenha"] = {
168353,
},
["Lançamento de Cápsula"] = {
168354,
},
["Preso na Teia"] = {
168355,
168357,
168358,
178695,
178699,
178700,
178701,
215188,
226073,
450075,
450076,
450808,
},
["Soltar Peixe"] = {
168359,
202097,
202103,
214112,
385852,
392828,
},
["Impacto da Cápsula"] = {
168360,
180855,
181326,
181363,
187996,
},
["Minipropulsor GG-117"] = {
168362,
378090,
},
["Minivoo"] = {
168363,
270199,
296383,
404215,
},
["Peixe Pescado"] = {
168364,
373490,
1239108,
},
["Evocar Bétulus"] = {
168365,
177446,
},
["Frenesi das Bombas"] = {
168367,
},
["Chegada em Guarda das Feras"] = {
168368,
},
["Garras na Noite"] = {
168369,
168371,
168372,
},
["Vinha Agarradora"] = {
168375,
168376,
168377,
168378,
},
["Presas do Predador"] = {
168392,
},
["Tempestade Localizada"] = {
168393,
182333,
182334,
392400,
392917,
392918,
392919,
392920,
392921,
392922,
427404,
427439,
427455,
},
["O Avatar de Terokk: Transformar em Efígie"] = {
168397,
},
["Alvejamento de Fogo Rápido"] = {
168398,
},
["Salto do Berserker"] = {
168399,
168400,
168964,
168965,
168970,
},
["Área da Aura Passiva"] = {
168405,
},
["Galo-robô"] = {
168407,
168496,
168508,
},
["Estábulos da Horda: Trocar por Oficina 03"] = {
168411,
},
["Aspirante"] = {
168412,
168429,
351242,
},
["Terceiro-sargento"] = {
168415,
168432,
},
["Segundo-sargento"] = {
168416,
168433,
},
["Primeiro-sargento"] = {
168417,
},
["Cavaleiro"] = {
168418,
},
["Tenente-cavaleiro"] = {
168419,
},
["Capitão-cavaleiro"] = {
168420,
},
["Campeão-cavaleiro"] = {
168421,
},
["Tenente-comandante"] = {
168422,
},
["Comandante"] = {
168423,
243231,
},
["Marechal"] = {
168424,
},
["Marechal-de-campo"] = {
168425,
},
["Grão-marechal"] = {
168426,
},
["Protetor da Cidade"] = {
168427,
168428,
168444,
},
["Bruto"] = {
168431,
177004,
},
["Primeiro-Sargento"] = {
168434,
},
["Guarda Pétreo"] = {
168435,
},
["Guarda-de-sangue"] = {
168436,
},
["Legionário"] = {
168437,
},
["Centurião"] = {
168438,
},
["Campeão"] = {
168439,
277789,
278584,
283792,
},
["Tenente-general"] = {
168440,
},
["General"] = {
168441,
},
["Senhor da Guerra"] = {
168442,
278752,
279202,
279203,
},
["Sumo Senhor da Guerra"] = {
168443,
},
["Oficina da Horda: Trocar por Estábulos 03"] = {
168445,
},
["Isca de Aguilhoador Friospinha"] = {
168448,
},
["Estábulos da Aliança: Trocar por Oficina 03"] = {
168449,
},
["Oficina da Aliança: Trocar por Estábulos 03"] = {
168452,
},
["Armadura Quebrada"] = {
168460,
},
["Evocar Colisão de Cápsula da Horda de Ferro"] = {
168461,
168462,
},
["Evocar Escaramuçador da Horda de Ferro"] = {
168463,
168464,
},
["Pegar Peixe"] = {
168465,
345056,
391129,
1295441,
1310280,
1310292,
},
["Frenesi Ancestral"] = {
168468,
},
["Guarnição - Forçar Provocação - Guarda - Perigo - Cone - Chamar Guarda"] = {
168483,
},
["Guarnição - Forçar Provocação - Guarda - Perigo - Cone - [Entrar na fase 4]"] = {
168485,
},
["Segunda Casa"] = {
168487,
168499,
},
["Guarnição - Forçar Provocação - Guarda - Perigo - Cone - [Fase 2 - Onda 1 Morta] - Rachadores"] = {
168488,
},
["Guarnição - Forçar Provocação - Guarda - Perigo - Cone - [Introdução da fase 3] Rachadores"] = {
168490,
},
["Pegue a Luz!"] = {
168492,
},
["Atrair Almas"] = {
168493,
168526,
252017,
252018,
270804,
270808,
},
["Desencadear Explosão"] = {
168494,
},
["Arca"] = {
168498,
},
["Pular teste de construção de estrutura da Guarnição"] = {
168505,
},
["Artefato Antigo"] = {
168506,
176722,
},
["Criar Carregamento de Lenha"] = {
168507,
169082,
},
["Trocar Isca de Pesca"] = {
168510,
169212,
},
["Terminar Táxi"] = {
168512,
},
["Fogo da Torreta"] = {
168517,
185186,
194408,
},
["Testar Torre de Vigia"] = {
168519,
},
["Fortitude do Moldador"] = {
168520,
},
["Criar Lenho +05"] = {
168523,
},
["Criar Lenho +10"] = {
168524,
},
["Criar Lenho +20"] = {
168525,
},
["Forçar Explosão"] = {
168528,
},
["Missão: Explosão do Portal do Mago Parte 2"] = {
168529,
},
["Evocar Ka'alu, a Mãe dos Corvos - Reshad"] = {
168530,
168567,
},
["Bandeira do Brado Guerreiro"] = {
168531,
},
["Expelir Almas"] = {
168532,
168533,
},
["Maestria: Sobrecarga Elemental"] = {
168534,
},
["Luva de Poder Megamurro"] = {
168538,
},
["Guarnição - Forçar Provocação - Guarda - Perigo - Cone - [Fase 2 - Onda 2 Morta] - Primevos"] = {
168546,
},
["Torre de Vigia"] = {
168549,
168550,
173498,
},
["Torres de Vigia"] = {
168551,
},
["Luva de Poder Pneumática"] = {
168555,
168653,
},
["Enviar evento - Sobre Asas de Ébano completo"] = {
168558,
},
["Vingança dos Gor'vosh"] = {
168559,
},
["Nós protegeremos você! Horda"] = {
168560,
},
["Vulnerabilidade à Vingança de Gor'vosh"] = {
168561,
},
["Vinganças dos Cinzamalho"] = {
168564,
},
["Vulnerabilidade à Vingança dos Cinzamalho"] = {
168565,
},
["Mortalha de Chamas"] = {
168566,
},
["Comer Ogro"] = {
168570,
},
["Flagquest 36294"] = {
168572,
},
["Flagquest 36295"] = {
168574,
},
["Evocar Esfolador de Membros"] = {
168576,
},
["Cabana Vil"] = {
168577,
},
["Evocar Cavalgante Ravena 1"] = {
168580,
},
["Evocar Parlacorvos Ka'alu - Mestre"] = {
168581,
},
["Evocar Cavalgante Ravena 2"] = {
168582,
},
["Evocar Cavalgante Ravena 3"] = {
168583,
},
["Evocar Reshad"] = {
168584,
168918,
181338,
},
["Iniciar diálogo: Espinho x Assassino da Lâmina Ardente 001"] = {
168585,
},
["Força do Brado Guerreiro"] = {
168586,
168587,
},
["Lâmina Ululante"] = {
168590,
168591,
168592,
},
["Limpar o terreno a fogo"] = {
168593,
168594,
168599,
168603,
},
["Vingança do Destruidor"] = {
168595,
},
["Vingança do Moldador"] = {
168596,
},
["Reproduzir cena do cliente: Visão do espírito"] = {
168597,
},
["+10 Lenhos"] = {
168600,
},
["Vulnerabilidade à Vingança do Moldador"] = {
168601,
},
["Vulnerabilidade à Vingança do Destruidor"] = {
168602,
},
["Administrando"] = {
168609,
168610,
311013,
388502,
388504,
},
["Guarnição - Atacar - Prédio Queimando - Alto (Queimando) Forçar Lançamento em Alvo Terrestre"] = {
168611,
},
["Evocar Kolrigg Stoktron"] = {
168612,
},
["Evocar Lunzul"] = {
168613,
},
["Colisão de Canhão"] = {
168618,
168619,
279578,
279580,
},
["Saqueadores do Brado Guerreiro!"] = {
168626,
170185,
},
["Talho da Alma"] = {
168629,
467996,
},
["Enxofre"] = {
168630,
168633,
168637,
168638,
},
["Ring of Trials: Varamhu - Cosmetic Aura"] = {
168631,
},
["Totem do Ar Ativado"] = {
168632,
},
["Desativar Totens"] = {
168635,
},
["Raio Celestial, Raio"] = {
168640,
},
["Cor do Vértice: Vermelho Claro (Menos Horrorosa)"] = {
168642,
},
["Contratar Ulna Mangual"] = {
168643,
},
["Fantasma alfa cosmético gerar feitiço azul"] = {
168644,
},
["Contratar Bruma Petralume"] = {
168645,
176946,
},
["Rastejadora"] = {
168646,
},
["Criar Lenho"] = {
168647,
168942,
168954,
258427,
},
["Reagrupar Horda"] = {
168651,
},
["Logando crédito de Ordem de Serviço"] = {
168652,
},
["Lançar Chamas"] = {
168654,
168656,
254847,
254848,
254850,
254854,
254860,
254864,
},
["Varinha de Bolhas"] = {
168657,
},
["Cosmético - Fantasma"] = {
168665,
},
["Novilho de Campinante"] = {
168668,
},
["Aura de Controle do Kirin Tor"] = {
168673,
},
["Criar Arma"] = {
168677,
168700,
168713,
168726,
168739,
168752,
181733,
185222,
187910,
400693,
421776,
1261787,
},
["Criar Pescoço"] = {
168680,
168703,
168716,
168729,
168742,
168755,
181729,
185218,
187908,
240419,
242861,
252894,
254784,
},
["Criar Calças"] = {
168684,
168707,
168720,
168733,
168746,
168759,
181726,
185214,
187904,
187916,
187924,
187932,
240415,
242860,
252886,
254628,
254629,
254630,
254779,
294414,
},
["Criar Bota"] = {
168687,
168710,
168723,
168736,
168749,
168762,
181720,
185210,
187901,
187913,
187921,
187929,
240413,
242855,
},
["Criar Torso"] = {
168688,
168711,
168724,
168737,
168750,
168763,
181722,
185209,
187900,
187912,
187920,
187928,
240412,
242856,
252891,
254641,
254642,
254645,
254775,
295729,
295823,
296159,
296313,
302790,
310973,
326782,
326785,
},
["Cuspir Teia"] = {
168689,
168690,
434578,
},
["Barricada de Aniquilação do Garrosh"] = {
168692,
168693,
},
["Biscoito Scruby"] = {
168697,
168815,
},
["Evocar Scruby"] = {
168698,
168767,
},
["Provocação das Docas de Ferro 01"] = {
168765,
},
["Provocação das Docas de Ferro 02"] = {
168768,
},
["Provocação das Docas de Ferro 03"] = {
168769,
},
["Força Destrutiva"] = {
168770,
175061,
},
["Atordoar Jogador"] = {
168771,
},
["Totem da Terra Ativado"] = {
168773,
},
["Raio Celestial, Natureza"] = {
168775,
},
["Raio Celestial, Água"] = {
168777,
},
["Provocação das Docas de Ferro 04"] = {
168778,
},
["Raio Celestial, Fogo"] = {
168779,
},
["Totem da Água Ativado"] = {
168780,
},
["Totem do Fogo Ativado"] = {
168781,
},
["Ping Jogador"] = {
168782,
},
["Provocação das Docas de Ferro 05"] = {
168784,
},
["Provocação das Docas de Ferro 06"] = {
168785,
},
["Chefe Final"] = {
168786,
168788,
},
["Provocação das Docas de Ferro 07"] = {
168787,
},
["Desencadear Conversação"] = {
168789,
294854,
296217,
296299,
},
["Reconstituição Vil"] = {
168791,
},
["Signo da Garra da Morte"] = {
168793,
},
["Tomo de Lampejo"] = {
168795,
},
["Livro da Forma Voadora"] = {
168796,
},
["Pergaminho de Toque da Letalidade"] = {
168797,
},
["Manual do Gatuno"] = {
168798,
},
["Tabuleta de Lobo Fantasma"] = {
168799,
},
["Grimório de Conversão de Demônios"] = {
168800,
},
["Manual de Salto Heroico"] = {
168801,
},
["Incunábulo do Carcereiro"] = {
168802,
},
["Códice da Ascensão"] = {
168803,
},
["Vines Cosmetic Channel"] = {
168807,
},
["Vá para Casa, Rudy"] = {
168813,
},
["Seguidora: Kimzi Beliscapito"] = {
168816,
171588,
},
["Summon - Buring Blade Assassin 003"] = {
168817,
},
["Toxinas de Papa-mosca"] = {
168827,
168829,
},
["Force Cast - Summon Burning Blade Assassin 003"] = {
168830,
},
["Coragem Ébria"] = {
168832,
},
["[DND]Stacked The Deck"] = {
168834,
177839,
178541,
178542,
183895,
},
["Tecido Tramandinga"] = {
168835,
169669,
},
["Bordado de Tramandinga"] = {
168836,
168864,
},
["Dragonas de Tramandinga"] = {
168837,
},
["Capucho de Tramandinga"] = {
168838,
},
["Perneiras de Tramandinga"] = {
168839,
},
["Luvas de Tramandinga"] = {
168840,
},
["Veste de Tramandinga"] = {
168841,
},
["Braçadeiras de Tramandinga"] = {
168842,
},
["Sapatilhas de Tramandinga"] = {
168843,
},
["Cinto de Tramandinga"] = {
168844,
},
["Manto de Tramandinga Poderoso"] = {
168845,
},
["Manto de Tramandinga Ligeiro"] = {
168846,
},
["Manto de Tramandinga Brilhante"] = {
168847,
},
["Bolsa de Tramandinga"] = {
168848,
},
["Carpete Rastejante"] = {
168850,
},
["Tapete Voador em Miniatura"] = {
168851,
},
["Capucho Suntuoso"] = {
168852,
},
["Vestes Suntuosas"] = {
168853,
},
["Perneiras Suntuosas"] = {
168854,
},
["Essência de Tramandinga"] = {
168855,
},
["Essência de Tramandinga Maior"] = {
168856,
},
["Dar as Cartas"] = {
168857,
168899,
},
["Terraço da Aurora"] = {
168858,
},
["Terraço Sopravento"] = {
168859,
},
["Subtrai 5 moedas"] = {
168860,
},
["Dummy Aura - Garrison Attack 001"] = {
168862,
},
["Cancelar Aura Dummy - Aura Dummy - Ataque à Guarnição 001"] = {
168863,
},
["Duplo"] = {
168866,
195250,
219051,
},
["Isca de Patola de Conchaluna"] = {
168868,
},
["Remover Clone"] = {
168869,
},
["Loop de Ataque Cosmético"] = {
168872,
},
["Cosmetic - Shoot C"] = {
168875,
},
["Cosmético - Empunhar fuzil e atirar C"] = {
168876,
},
["Dummy Aura - Garrison attack fires on"] = {
168882,
},
["Cancelar Aura Dummy - Aura Dummy - Disparar ataque à Guarnição ATIVADO"] = {
168884,
},
["Escudo Elemental Ativado"] = {
168886,
},
["Seda Ácida"] = {
168892,
168893,
},
["Cosmetic - Love is in the Air Heart State"] = {
168896,
233822,
},
["Estrondo Terreno"] = {
168897,
},
["Canal de Ritual de Krikka"] = {
168898,
},
["Portal: Escudo Tonante"] = {
168900,
176246,
176247,
},
["Efeito do Portal: Escudo Tonante"] = {
168901,
176245,
},
["Efeito do Portal: Lança de Guerra"] = {
168904,
176241,
},
["Esporos de Fogo"] = {
168905,
},
["Esporos de Gelo"] = {
168906,
},
["Forçar lançamento de Evocar Reshad"] = {
168919,
},
["Evocar Percy"] = {
168920,
},
["Forçar lançamento de evocar Percy"] = {
168921,
},
["Evocar Guardas-garra"] = {
168924,
},
["Forçar lançamento de Evocar Guardas-garra"] = {
168925,
},
["Chute Tático"] = {
168930,
169413,
401065,
401067,
401069,
},
["Boleadeiras Explosivas"] = {
168931,
168932,
168946,
168953,
},
["Névoa Venenosa"] = {
168933,
},
["Justiça para Thrall: Fim do vídeo 01 - Cura completa"] = {
168934,
},
["Lança-chamas Cosmético"] = {
168937,
177621,
},
["Lâmina Devastadora"] = {
168939,
168955,
169073,
172538,
172891,
207057,
},
["Tiro Certo Cópia"] = {
168941,
},
["Inspiração do Líder"] = {
168947,
},
["Teste do Larry Polimorfia Saberon"] = {
168949,
},
["Visual de Impacto Violento"] = {
168951,
},
["Vídeo do cruzamento do portal"] = {
168956,
176927,
177075,
177076,
177077,
},
["Cristal de Defesa Aérea"] = {
168958,
169398,
169399,
},
["Totem da Terra Sagrado"] = {
168960,
168962,
168972,
},
["Cosmético - Caldeirão"] = {
168966,
178564,
},
["Evocar Cidadão"] = {
168973,
},
["Queda de Zepelim"] = {
168974,
},
["Novilho do Mar"] = {
168977,
},
["Reshad"] = {
168978,
},
["Estouro Demoníaco"] = {
168985,
},
["Conceder Saque"] = {
168990,
},
["Ping Aggra"] = {
168991,
},
["Morte do Guerreiro"] = {
168993,
},
["Campo Demoníaco"] = {
168995,
173604,
173714,
173795,
173885,
175168,
177959,
},
["Tempestade de Fogo V2 Periódico"] = {
168996,
},
["Torrente de Lâminas"] = {
169000,
169001,
169002,
169004,
169007,
},
["Ping Heróis da Horda"] = {
169003,
169337,
},
["Estrela de Ferro"] = {
169005,
169006,
},
["Transdobra"] = {
169009,
},
["Impacto Ígneo Vil"] = {
169017,
169019,
222570,
222571,
239759,
239760,
240456,
240457,
242356,
242357,
},
["Evocar Familiar de Fogovil"] = {
169021,
178577,
},
["Evocar Familiar de Chama Sombria"] = {
169026,
178578,
},
["Evocar Familiar Flamejante"] = {
169027,
178576,
},
["Protótipo de Motoca do Mecangenheiro"] = {
169029,
},
["Assento Ejetor Explosivo"] = {
169032,
},
["Paraquedas de Assento Ejetor"] = {
169034,
},
["Protótipo de Mecanotoca"] = {
169037,
},
["Grande Bota da Rocha Negra"] = {
169041,
},
["Erupção da Estrela de Ferro"] = {
169045,
169066,
169067,
},
["Bomba Nóxia"] = {
169048,
169058,
169059,
175647,
175650,
175657,
},
["Carregando Bomba Nóxia"] = {
169049,
},
["Carregando Bomba de Fumaça"] = {
169050,
},
["Carregando Bomba Psíquica"] = {
169051,
},
["Tracking Quest - Garrison Attack - Hide old Baros / Thorn / Brightstone"] = {
169052,
},
["Carregando Bomba de Clarão"] = {
169053,
},
["Clear Tracking Quest- Garrison Attack - Hide old Baros / Thorn / Brightstone"] = {
169054,
},
["Trigger Multi Spells - Cancel Dummy Auras - Abandon Q36160 (Every Rose has its Thorn)"] = {
169055,
},
["Complete Quest - Tracking Quest - Garrison Attack - See NEW Brightstone, Wolf Thorn"] = {
169057,
},
["Cancelar Marcado para Morrer"] = {
169065,
},
["Cosmético - Arqueologia"] = {
169068,
},
["Crédito de Correr para o Grupo"] = {
169070,
},
["Cancelar Barragem"] = {
169072,
},
["Teste do Boneco"] = {
169074,
},
["Raspagraxa Travarroda"] = {
169076,
},
["Engenhoca Magnífica de Morden"] = {
169077,
},
["Peças de Molagrenagem"] = {
169080,
178242,
},
["Pinturas de Guerra"] = {
169081,
},
["Fragmento Luminoso"] = {
169091,
},
["Cristal Temporal"] = {
169092,
178241,
},
["Fingir de Morto Permanente (Atordoar, Não Rastreável, Imune)"] = {
169093,
300332,
381913,
431790,
441883,
441884,
},
["Fúria do Vento"] = {
169095,
},
["Fúria do Fogo"] = {
169096,
},
["Fúria da Água"] = {
169098,
},
["Impacto de Baú de Veneno"] = {
169099,
},
["Sangue Vivificante"] = {
169101,
169102,
169214,
176138,
},
["Conquista de Boliche"] = {
169103,
169104,
169105,
},
["Seda de Aranha"] = {
169107,
169109,
169111,
169114,
169115,
169116,
},
["Dano Colateral"] = {
169108,
169110,
334779,
334783,
},
["Gênese"] = {
169124,
169126,
169390,
169613,
173537,
173539,
175974,
175975,
175976,
175977,
175978,
175979,
175980,
177548,
1302255,
},
["Gênese Açoitadeira"] = {
169125,
337558,
337559,
337560,
337561,
337562,
344784,
},
["Pernas Saltantes"] = {
169133,
169137,
169138,
},
["Resíduo do Saltador Sulcador"] = {
169134,
},
["Saltador Sulcador"] = {
169135,
},
["Salto de Anacoreta"] = {
169139,
},
["Criar Escada de Corda"] = {
169141,
},
["Visual de Escada de Corda"] = {
169142,
},
["Aura de Área de Ashran"] = {
169143,
},
["Boas-vindas a Ashran"] = {
169144,
169146,
},
["Portal de Ventobravo"] = {
169147,
},
["Mergulho Pútrido"] = {
169148,
169149,
169150,
},
["Aguilhoador Eletrizado"] = {
169152,
},
["Evocar Patife da Chama Sombria"] = {
169153,
},
["Evocar Trapaceiro de Fogovil"] = {
169154,
},
["Evocar Trapaceiro Flamejante"] = {
169155,
},
["Sopro Demoníaco"] = {
169159,
169184,
169185,
173208,
173209,
176337,
176339,
},
["Mágica de Teste pra Todo Lado do Jeremy"] = {
169160,
},
["Ferido e Deitado"] = {
169161,
},
["Jogador Causa dano ao Mão Negra"] = {
169162,
},
["Golpe Venenoso"] = {
169170,
169171,
169172,
215319,
259006,
278090,
317443,
},
["Cena de Magaron Arrebentando"] = {
169173,
},
["Forçar jogador a causa dano final a Mão Negra"] = {
169176,
},
["Cena de saída de ogron"] = {
169181,
},
["Gás Venenoso"] = {
169182,
169186,
171871,
175187,
},
["Emaranhamento"] = {
169192,
169237,
169240,
169247,
169251,
170124,
170126,
170127,
170132,
180836,
180837,
180838,
182591,
269678,
269679,
269680,
269681,
},
["Item de Couro 1"] = {
169193,
},
["Item de Couro 2"] = {
169194,
},
["Procurando Corpo"] = {
169195,
263761,
},
["Torre Aniquiladora D"] = {
169198,
169199,
},
["Saída de Lobos-espinhos"] = {
169200,
},
["Dummy Aura - Garrison Attack 002"] = {
169210,
},
["Cancelar Aura Dummy - Aura Dummy - Ataque à Guarnição 002"] = {
169211,
},
["Conservador de Sementes Tomen - Venda"] = {
169213,
},
["Filhote da Vigília da Morte"] = {
169220,
},
["Chamando Carantonha"] = {
169222,
},
["Verificação de Conquista: Militarista, expansionista"] = {
169226,
169227,
},
["Ping Durotan Final"] = {
169228,
},
["A Força da Horda"] = {
169230,
},
["Prisão Temporal"] = {
169235,
},
["Cabeçada (Cosmético)"] = {
169236,
169238,
169239,
},
["Morte de Xamã - Combatente Evocado"] = {
169242,
169243,
169245,
},
["Summon - Azuka Bladefury"] = {
169244,
},
["Cosmetic: Dummy Aura - See Azuka Bladefury"] = {
169252,
},
["Cancelar Aura Dummy - Cosmético: Aura Dummy - Ver Azuka Furiagume"] = {
169253,
},
["Marcar Botas de Tanaan"] = {
169254,
},
["Marcar Anel de Tanaan"] = {
169255,
},
["Marcar Mãos de Tanaan"] = {
169256,
},
["Marcar Pulso de Tanaan"] = {
169257,
},
["Germinar Laminárbora"] = {
169265,
169266,
169306,
169320,
},
["Cabo de Chupeta Hipercarregado 9000-XL"] = {
169268,
},
["Andar pela Teia"] = {
169271,
169293,
},
["Evocar Guardiões da Horda"] = {
169273,
169349,
169351,
169358,
169359,
169360,
169361,
},
["Salva Demolidora Cosmética"] = {
169282,
169285,
169286,
},
["Fera Queimada"] = {
169283,
},
["Crescimento Revitalizante"] = {
169287,
},
["Generic Tracking Aura [INTERNAL ONLY]"] = {
169289,
169290,
},
["Armadura Exoesqueletal Pneumática"] = {
169292,
},
["Portal: Lança de Guerra"] = {
169294,
176243,
176244,
},
["Guarnição - Ataque - Primevos - Gerar Aura da Planta"] = {
169299,
},
["Guarnição - Ataque - Primevos - Gerar Aura Visual da Planta"] = {
169301,
},
["Atordoar Durotan"] = {
169305,
169450,
},
["Guarnição - Ataque - Primevos - Gerar Visual da Planta"] = {
169313,
},
["Forçar Lançamento da Evocação do Orc Ancestral"] = {
169315,
},
["Reproduzir primeiro feitiço de vidência de Hadggar"] = {
169316,
},
["Aguilhão Terreno"] = {
169317,
381358,
381360,
381361,
381362,
},
["Evocar Antepassado Orc"] = {
169321,
},
["Descer - Feixe"] = {
169326,
},
["Evocar Ogro Ancestral"] = {
169327,
},
["Evocar Arakkoa Fantasmagórico"] = {
169328,
},
["Forçar Lançamento do Arakkoa Ancestral Fantasmagórico"] = {
169329,
},
["Forçar Evocação do Ogro Ancestral"] = {
169330,
},
["Fechaterra"] = {
169331,
169332,
},
["Justiça para Thrall: Garrosh finge de morto"] = {
169333,
},
["Terra Quebrada"] = {
169334,
169342,
169343,
},
["Reciclar Armadura"] = {
169335,
},
["Toque da Letalidade"] = {
169340,
},
["Pancada da Vitória"] = {
169344,
},
["Pilar Vil"] = {
169350,
},
["Espeto Vil"] = {
169352,
169354,
169362,
169364,
169377,
171239,
171240,
171241,
171243,
233219,
240107,
240109,
240222,
240224,
240225,
243163,
248696,
248697,
248701,
248702,
},
["Desi Aventureira e o Pug"] = {
169353,
},
["Flor da Canção"] = {
169355,
},
["Serenata Pura da Flor da Canção"] = {
169356,
},
["Guarnição - Ataque - Primevos - Vinhas atacando Estrutura"] = {
169357,
},
["Crédito de abate e Evocar bunny de diálogo"] = {
169363,
},
["Bênção dos Naaru"] = {
169365,
186555,
},
["Guarnição - Ataque - Primevos - Vinhas na Estrutura"] = {
169366,
},
["Escudo de Pedregulho"] = {
169372,
169373,
172038,
226236,
226237,
},
["Classudo"] = {
169374,
},
["Plantíneos Mordazes"] = {
169378,
},
["Escudo de Pedregulho Visual"] = {
169379,
169380,
169381,
},
["Salva Gasosa"] = {
169382,
169383,
},
["Criar Dialógo"] = {
169385,
170533,
},
["Libertar Moldapedra"] = {
169386,
},
["Chapéu de Aprendiz de Teurgo"] = {
169394,
},
["Evocar Kairoz (Chefe)"] = {
169396,
},
["Teleportador do Moldapedra"] = {
169397,
},
["Posicionando"] = {
169400,
178402,
230153,
235042,
241513,
242610,
316479,
331617,
331619,
334082,
334681,
336787,
338347,
343606,
},
["Esmagamento de Gronnídeo"] = {
169401,
169402,
},
["Pedra de Sangue"] = {
169403,
169404,
169405,
169406,
169407,
169408,
169409,
169410,
169411,
169412,
169596,
169604,
},
["Ataque Triplo"] = {
169418,
169424,
169577,
169579,
176292,
176293,
},
["Impacto Quebra-cerco"] = {
169419,
169420,
169423,
288372,
288374,
288377,
288379,
288380,
},
["Reivindicar"] = {
169421,
169422,
169455,
169457,
179988,
179989,
182310,
187380,
187381,
188391,
},
["Projétil Quebra-cerco"] = {
169427,
},
["Item de Carne 1"] = {
169434,
},
["Item de Carne 2"] = {
169435,
},
["REUSE"] = {
169436,
169439,
169440,
169442,
169446,
179295,
200239,
233282,
236418,
256010,
284473,
288127,
292109,
301486,
360723,
360731,
360732,
360735,
360736,
360739,
360741,
438009,
443939,
445743,
445749,
470395,
1244523,
1261247,
1271435,
1293121,
1293317,
1293324,
1293860,
1293861,
1293862,
1293865,
1295906,
1311814,
1312151,
},
["Item de Pele 1"] = {
169437,
},
["Item de Pele 2"] = {
169438,
},
["Erupção Nóxia"] = {
169445,
174921,
175997,
177145,
},
["Asas Sombrias"] = {
169451,
237730,
237759,
237761,
237769,
237772,
237833,
239089,
469184,
469188,
469189,
469193,
469198,
469202,
469204,
},
["Armadilha de Ferro Aprimorada"] = {
169454,
180610,
},
["Armadilha de Ferro Mortífera"] = {
169456,
},
["Cristal de Defesa do Ar"] = {
169458,
169459,
169496,
170921,
},
["Liberdade para nossos irmãos e irmãs: Evocar Lobo do Gelo - escala x1,00"] = {
169460,
},
["Liberdade para nossos irmãos e irmãs: Evocar Lobo do Gelo - escala x1,25"] = {
169461,
},
["Liberdade para nossos irmãos e irmãs: Evocar Aldeão de Wor'gol - Homem"] = {
169462,
},
["Liberdade para nossos irmãos e irmãs: Evocar Aldeão de Wor'gol - Mulher"] = {
169463,
},
["Missiva da Legião Ardente"] = {
169464,
172969,
172970,
172971,
172972,
172973,
172974,
172975,
172976,
172977,
172978,
172980,
},
["Guarnição - Ataque - Primevos - Gerar Aura da Planta, Vinha"] = {
169467,
},
["Carta Celeste"] = {
169468,
},
["Evocar Hadggar - Aprimoramento de Anel"] = {
169473,
},
["Destruir Canhão"] = {
169474,
},
["Canalizar Sombra"] = {
169475,
440253,
},
["Labaredas de Azuka"] = {
169485,
169578,
169625,
},
["Encontro com Hataaru"] = {
169487,
},
["Bocarra de Aço"] = {
169488,
},
["Mochila-foguete Goblínico"] = {
169489,
169490,
},
["Devorar Essência"] = {
169491,
184773,
184777,
187042,
239833,
239843,
251340,
253102,
253103,
299499,
299504,
328864,
333612,
333616,
333619,
367428,
394333,
394334,
422277,
424367,
455649,
455651,
1215999,
1216000,
1216002,
1234939,
},
["Banhado em Sangue"] = {
169492,
},
["Folhas Vivas"] = {
169494,
169495,
169497,
},
["Grito Ensurdecedor"] = {
169498,
191527,
},
["Cena Cheia"] = {
169501,
},
["Falar com Gurgthock"] = {
169505,
179941,
},
["Crédito de abate: Damek Barbabroto"] = {
169506,
},
["Fortalecido pelo Sangue"] = {
169507,
},
["Imbuir Tecido"] = {
169508,
170566,
},
["Iniciar A prova da fé"] = {
169509,
},
["Verificar Evocação"] = {
169510,
},
["Encontro com Tuulani"] = {
169511,
},
["Guarnição - Forçar Provocação - Gerar Planta - Evocar Plantíneo, corpo a corpo"] = {
169513,
},
["Guarnição - Forçar Provocação - Gerar Planta - Evocar Plantíneo, projétil"] = {
169514,
},
["Desfazer Encantamento de Gelo"] = {
169515,
},
["Evocar Torag Furiapedra"] = {
169517,
},
["Barragem de Veneno"] = {
169519,
169522,
270507,
270508,
401161,
401162,
401163,
1273011,
},
["Teleport (DNT)"] = {
169524,
169525,
169526,
169527,
169528,
169529,
169530,
169531,
169532,
169533,
169534,
169535,
169536,
169537,
169538,
169539,
169540,
169541,
169542,
169543,
169544,
169545,
169546,
169547,
169548,
169549,
169550,
169551,
169552,
169553,
169554,
169555,
169556,
169557,
169558,
169559,
169560,
169561,
169562,
284418,
288148,
288167,
289663,
289673,
289675,
301138,
305891,
312548,
319030,
322082,
342656,
346954,
346956,
351058,
351409,
352737,
354526,
357227,
359330,
359956,
363274,
371236,
371237,
372178,
373674,
404214,
404265,
405938,
411438,
418635,
438699,
467714,
467715,
467721,
467723,
467725,
467731,
468499,
468862,
468928,
472421,
474359,
474484,
474524,
474525,
474633,
474729,
1213243,
1213244,
1213340,
1213341,
1213653,
1213655,
1213789,
1213945,
1213948,
1213987,
1215651,
1215652,
1215654,
1215655,
1215657,
1215658,
1215661,
1215663,
1215664,
1215666,
1215667,
1215669,
1215670,
1215671,
1219303,
1240328,
1240583,
1240899,
1247771,
1255969,
1259832,
1259834,
1260875,
1261031,
1261651,
1261809,
1261810,
1285465,
1285984,
1286164,
1286189,
1286192,
1288209,
},
["Guarnição - Ataque - Vitória - Aliança - Alto"] = {
169564,
},
["Guarnição - Ataque - Vitória - Aliança - Médio"] = {
169565,
},
["Guarnição - Ataque - Vitória - Aliança - Baixo"] = {
169566,
},
["Lançar Semente"] = {
169567,
},
["Golpe em Onda"] = {
169569,
},
["Guarnição - Ataque - Primevos - Sopro da Folha"] = {
169573,
},
["Aniquilar Armadura"] = {
169581,
},
["Estilhaçar Encantamento"] = {
169582,
},
["Flecha Vermelha"] = {
169583,
},
["Espinhos Serrilhados"] = {
169584,
320517,
320518,
320519,
338959,
338960,
338963,
345754,
345755,
},
["Barril de Veneno"] = {
169586,
173793,
},
["Véu Terokk para Vigília da Garra"] = {
169588,
},
["Derretimento com Sucesso"] = {
169589,
},
["Guincho Clamoroso"] = {
169590,
},
["Chegada de Maraad"] = {
169591,
},
["Guarnição - Forçar Provocação - Guarda - Perigo - Cone - [Fase 2 - Onda 2 Morta] - Rachadores"] = {
169592,
},
["Guarnição - Forçar Provocação - Guarda - Perigo - Cone - [Fase 2 - Onda 1 Morta] - Primevos"] = {
169594,
},
["Visgo Escorregadio"] = {
169595,
169597,
},
["Encontro com Maraad"] = {
169600,
169646,
},
["Reprimenda"] = {
169601,
233951,
},
["Soldado de Cavalaria"] = {
169605,
},
["Clube Silver Dollar"] = {
169606,
},
["Mestre Batedor"] = {
169607,
},
["Recuperação Rápida"] = {
169608,
169647,
176253,
391368,
},
["Sobrevivente"] = {
169612,
1306651,
},
["Competidor"] = {
169616,
177374,
178854,
178856,
178857,
178858,
},
["Portão Final da Horda"] = {
169620,
},
["Guarnição - Ataque - Primevo - Gerar Planta - Ativar Florescer Rasgante"] = {
169624,
},
["Reproduzir cena DP"] = {
169627,
},
["Rei da Colina"] = {
169633,
},
["Guarnição - Ataque - Vitória - Sem Destruir as Estruturas"] = {
169636,
},
["Guarnição - Ataque - Vitória - Sem Destruir as Estruturas - Primevos"] = {
169637,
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
["Guarnição - Ataque - Primevo - Gerar Planta - Ativar Florescer Rasgante (Auto)"] = {
169645,
},
["Guarnição - Ataque - Vitória - Ecologia - Primevos"] = {
169648,
},
["Guarnição - Ataque - Vitória - Ecologia - Rachadores"] = {
169649,
},
["Montado"] = {
169650,
227584,
244457,
261963,
270265,
375372,
1229466,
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
["Bete Batestaca"] = {
169654,
},
["Guarnição - Ataque - Vitória - Ecologia - Ogro"] = {
169655,
},
["Guarnição - Ataque - Vitória - Ecologia - Concílio das Sombras"] = {
169656,
},
["Garras de Veneno"] = {
169658,
},
["Seguidor: Pilarco, o Sempre-verde"] = {
169659,
169661,
169663,
169664,
},
["Introdução de Garrosh da Horda"] = {
169660,
},
["Lançamento Reverso de Montaria de Yrel"] = {
169662,
},
["Escudo de Chamas"] = {
169665,
209109,
209592,
},
["Microdefensor Draeneico"] = {
169666,
},
["Pilar de Lava Vil Cosmético"] = {
169682,
195751,
},
["Arremessar Chakram"] = {
169687,
169689,
169690,
},
["Poder Ardente"] = {
169691,
169698,
169700,
},
["Caçarola de Elekk"] = {
169692,
},
["Corgi de Lava"] = {
169695,
},
["Bife Marinado de Elekk"] = {
169697,
},
["Costela de Elekk Picante"] = {
169701,
},
["Southshore Mob Scaling Aura"] = {
169704,
},
["Rabugem"] = {
169710,
},
["Camuflagem Filarca"] = {
169713,
},
["Florespinho Invasiva"] = {
169715,
},
["Cosmético: Dummy aura - ver Thrall estático 002"] = {
169717,
},
["CABEÇADAS!"] = {
169720,
169721,
},
["Explosão Vulcânica"] = {
169722,
402831,
406792,
465097,
465225,
465229,
465234,
},
["Solo Vulcânico"] = {
169723,
169724,
397505,
},
["Saraivada de Lava"] = {
169725,
},
["Evocar - Thrall (Bem estabelecido na Barreira do Inferno)"] = {
169726,
},
["Trigger Multi Spell - Breadcrumb (Deeper into the Blasted Lands)"] = {
169727,
},
["Gerar Primevo"] = {
169728,
},
["Astilha da Montanha Vazia"] = {
169729,
},
["Baluarte de Pedra"] = {
169732,
},
["Impacto Brutal"] = {
169733,
198512,
199553,
221144,
319719,
},
["Cosmético: Dummy aura - ver Maraad estático 002"] = {
169735,
},
["Evocar - Maraad (Bem estabelecido na Barreira do Inferno)"] = {
169738,
},
["Trigger Multi Spell - Breadcrumb (Deeper into the Blasted Lands) (Maraad)"] = {
169739,
},
["Esporo Controlado"] = {
169743,
},
["Evocar Hadggar - Jogo de Vidência"] = {
169745,
},
["Epidemia de Esporos"] = {
169747,
169828,
169829,
},
["Evocar Deema"] = {
169748,
},
["Canalização Solar"] = {
169751,
170594,
},
["Punho Íntegro"] = {
169754,
},
["Alvo de Eliminação"] = {
169759,
},
["Abrir Baú de Suprimentos da Aliança"] = {
169760,
},
["Abrir Baú de Suprimentos da Horda"] = {
169761,
178292,
},
["Teleporte: Docas de Ferro"] = {
169763,
},
["Teleporte: Auchindoun"] = {
169764,
},
["Teleporte: Beira-céu"] = {
169765,
},
["Teleporte: Central do Carrilcruel"] = {
169766,
},
["Teleporte: Entreposto Abandonado"] = {
169767,
},
["Teleporte: Sepulcrário da Lua Negra"] = {
169768,
396131,
},
["Teleporte: Pico da Rocha Negra Superior"] = {
169769,
},
["Teleporte: Malho Imponente"] = {
169770,
},
["Teleporte: Fundição da Rocha Negra"] = {
169771,
},
["Limpar Teleporte"] = {
169772,
169773,
169977,
169978,
286663,
288948,
369233,
369234,
369235,
},
["Camuflagem de D'kaan"] = {
169774,
},
["Cosmético - Firmar arco e atirar B"] = {
169777,
},
["Cosmético - Atirar Flecha"] = {
169778,
169782,
169913,
},
["Açoitar Pernas"] = {
169779,
},
["Cosmético - Firmar arco e atirar C"] = {
169780,
},
["Cosmético - Firmar arco e atirar A"] = {
169781,
},
["Grupo"] = {
169785,
247167,
},
["Atacar Maior Ameaça"] = {
169791,
},
["A prova dos campeões: Abandonar"] = {
169794,
},
["Apressar Teleporte"] = {
169795,
},
["Fenda Vil"] = {
169797,
169798,
197542,
197573,
197574,
197589,
197765,
197776,
200586,
200587,
212269,
215092,
218885,
218960,
223637,
},
["Teleportar Sob Elevador"] = {
169799,
169800,
},
["Perdendo Controle"] = {
169801,
305554,
305780,
350191,
350193,
350197,
421039,
421040,
},
["Escala de 300%"] = {
169802,
},
["Estouro Solar"] = {
169810,
313082,
},
["Copiar imagem sobre o alvo"] = {
169817,
},
["Feitiço de Criação de Imagem Esporífica"] = {
169818,
169819,
169820,
169821,
169822,
169884,
},
["Soltar Esporos"] = {
169834,
169835,
169836,
169837,
169838,
208939,
208940,
},
["Estouro de Lava Vil"] = {
169846,
},
["Recuperar Pertences"] = {
169853,
},
["Infecção de Esporos"] = {
169854,
1280873,
1280874,
1280877,
},
["Pertences dos Sha'tari"] = {
169855,
175616,
},
["Esporos Flutuantes"] = {
169856,
169877,
},
["Evocar Dr. Hadley Ricard"] = {
169857,
},
["Evocar Plantíneo - 0"] = {
169864,
},
["Enjoo de Transformação"] = {
169869,
},
["Aura de Caos Sombrio"] = {
169870,
},
["Explosão do Caos em si"] = {
169871,
},
["Evocar Picles"] = {
169875,
},
["Cosmetic Void Omni"] = {
169882,
},
["Evolução de Esporos"] = {
169885,
169886,
169887,
169888,
169889,
169890,
169891,
},
["O olho que tudo vê"] = {
169902,
},
["Barricada Aniquiladora da Aliança"] = {
169904,
},
["Barricada de Aniquilação do Garrosh da Aliança"] = {
169907,
},
["Torre Aniquiladora A da Aliança"] = {
169908,
},
["Torre Aniquiladora B da Aliança"] = {
169909,
},
["Torre Aniquiladora D da Aliança"] = {
169910,
},
["Cosmético de Salva Demolidora da Aliança"] = {
169911,
169912,
},
["Nós protegeremos você! Aliança"] = {
169914,
},
["Batida Vil"] = {
169917,
169918,
169919,
171236,
171237,
171238,
184334,
187994,
187995,
194979,
205090,
1216947,
},
["Portão Final da Aliança"] = {
169921,
},
["Introdução de Garrosh da Aliança"] = {
169922,
},
["Ferraria Draenoriana"] = {
169923,
},
["Alfaiataria Draenoriana"] = {
169924,
},
["Couraria Draenoriana"] = {
169925,
},
["Joalheira Draenoriana"] = {
169926,
},
["Segurar Carne"] = {
169927,
253985,
},
["Sobrepor raio de interação - 10 m"] = {
169928,
},
["Troncada Ampla"] = {
169929,
169930,
277482,
},
["Gerar Fragmento de Tectus"] = {
169931,
},
["Reagrupar Aliança"] = {
169934,
},
["Defensor Mutante"] = {
169935,
},
["Cajado de Oru'kai"] = {
169936,
169944,
},
["Atordoar Yrel"] = {
169937,
},
["Enviar ping para heróis da Aliança"] = {
169938,
},
["Enviar ping para Yrel final"] = {
169939,
},
["Fases de Limpeza"] = {
169940,
},
["Enviar ping para Yrel"] = {
169941,
},
["Fluxo Vil"] = {
169943,
},
["Guarnição - Atacar - Luz Ambiente - Primevos"] = {
169948,
},
["Raide Malho Imponente - Terra Fúria - Gerar Nuvem de Poeira"] = {
169949,
},
["Cena: O Exterminador Lauro foge"] = {
169950,
},
["Tapete Rastejante"] = {
169952,
},
["Evocar Magali"] = {
169953,
172890,
},
["Segurar Cálamo"] = {
169954,
},
["Evocar Cérebro Fúngico"] = {
169955,
},
["Elevado do Anacoreta Crédito de abate"] = {
169956,
169957,
169959,
169960,
169961,
},
["Munições da Horda de Ferro"] = {
169964,
},
["Destrua o Receptáculo de Pólen"] = {
169965,
},
["Portal do Demônio"] = {
169967,
174035,
183004,
186459,
189169,
189170,
189816,
189817,
196982,
226321,
229591,
229599,
229607,
229610,
231809,
247189,
384645,
},
["Atração Temporal"] = {
169970,
},
["Interromper Tempo Encantamento Alvo"] = {
169973,
},
["Entrar na Máquina Toupeira"] = {
169974,
170105,
176639,
176641,
279750,
280906,
280907,
280908,
280909,
280910,
280911,
280912,
280913,
280914,
280915,
280916,
280917,
280918,
280919,
280920,
280921,
280922,
280923,
280924,
281049,
281586,
281698,
288150,
398460,
438396,
438397,
438398,
438399,
438400,
438401,
438402,
438403,
438404,
438405,
438406,
470848,
470850,
1281026,
},
["Adentrar Máquina Toupeira"] = {
169975,
169983,
170110,
},
["Força da Aliança"] = {
169976,
},
["Evocar Guardiões da Aliança"] = {
169979,
169980,
169982,
169984,
169985,
169986,
169988,
},
["Seguidor: Almirante Taylor"] = {
169987,
169991,
},
["Interromper Tempo Encantamento Lançar"] = {
169990,
},
["Anomalia Temporal de Oru'kai"] = {
169996,
},
["Garrison - Attack - Primals - Mutated Defender Start"] = {
169999,
},
["Cosmético - Lança-gelo"] = {
170002,
},
["Evocar Lok'lub"] = {
170004,
170005,
170006,
},
["Cosmético de Lobos Congelados"] = {
170008,
},
["Cativo"] = {
170010,
252803,
253048,
259703,
316908,
413100,
1225297,
},
["Cristal de Alma"] = {
170011,
171966,
},
["Comer Fruta"] = {
170013,
1285000,
},
["Pólen de Brilhântemo"] = {
170016,
170017,
170018,
170348,
170349,
},
["Gorgrond - Obstáculo de Vinhas - A - Forçar lançamento no veículo"] = {
170026,
},
["Evocar Duna"] = {
170031,
},
["Flor de Leão-dourado"] = {
170033,
170043,
170075,
},
["Fuga Filarca"] = {
170034,
},
["Feixe do Orbe do Ritual de sangue"] = {
170044,
187398,
},
["Garrison - Attack - Primals - Mutated Defender Dies"] = {
170045,
},
["TEST Logging (NEW VISUAL)"] = {
170048,
},
["Azuka"] = {
170050,
170056,
},
["Evocar Glirin"] = {
170051,
172892,
},
["Dinamite Intersticial"] = {
170055,
},
["01 Moeda de Devolução da Horda Total"] = {
170057,
},
["Sobrepor raio de interação - 7 m"] = {
170060,
},
["Investida de Chamas"] = {
170061,
170063,
170067,
170068,
174873,
174874,
174875,
174876,
},
["Sobrepor raio de interação - 6 m"] = {
170064,
},
["Sobrepor raio de interação - 8 m"] = {
170065,
},
["Sobrepor raio de interação - 9 m"] = {
170066,
},
["Canal de Runa"] = {
170070,
170071,
170072,
170073,
209164,
216329,
216473,
216475,
216849,
216850,
216851,
216852,
216856,
217911,
217913,
217914,
},
["Runa de Aprisionamento do Castelo Violeta"] = {
170076,
},
["Evocar Toco"] = {
170079,
},
["Evocar Tripulante"] = {
170082,
},
["Pólen de Orquídea de Fogo"] = {
170083,
170084,
170085,
},
["Conhecimento Testado pelo Tempo"] = {
170086,
},
["Efeito Estátua"] = {
170087,
},
["Corrente de Durn à direita"] = {
170088,
171392,
},
["General Trigger 5"] = {
170089,
258642,
321879,
},
["Forçar Evocador a desencadear evento"] = {
170090,
},
["Corrente de Durn lançada"] = {
170093,
},
["Evocar Kimzi"] = {
170096,
},
["Fuga do Ladrão!"] = {
170097,
170108,
},
["Evocar Hotrod"] = {
170100,
},
["Transição de Kimzi"] = {
170101,
},
["Cetro de Oru'kai"] = {
170103,
170106,
},
["Anomalia de Gelo de Oru'kai"] = {
170104,
},
["Corrente de Durn à esquerda"] = {
170112,
},
["Screen Effect Test - For Tina"] = {
170113,
},
["Trilha Flamejante"] = {
170114,
170118,
170772,
},
["Aura de alvejamento invisível"] = {
170115,
},
["Durn esmaga orcs"] = {
170130,
},
["Pera Draenoriana"] = {
170131,
},
["Realizar LOD 1"] = {
170133,
},
["Realizar LOD 2"] = {
170134,
},
["Pó de Gema"] = {
170140,
},
["Duna rastreando aura"] = {
170142,
},
["Bloco de Gelo Considerável"] = {
170144,
},
["Óleo de Umbralâmina"] = {
170145,
},
["Genérico - Escala do PNJ em -50%"] = {
170147,
},
["Interromper o lançamento do Encantamento de Gelo"] = {
170149,
},
["Animação de pedregulho se quebrando"] = {
170151,
172371,
},
["Impacto de Umbralâmina"] = {
170152,
},
["Gosma Antilava"] = {
170153,
},
["Raiz de Durn"] = {
170154,
},
["Canal de Gelo"] = {
170157,
364613,
},
["Alimentar os Lobos do Caos"] = {
170158,
170168,
},
["Lambida"] = {
170159,
256350,
259235,
444946,
},
["Duna Volta Para o Pai"] = {
170160,
},
["Cosmético de Colônia de Esporos"] = {
170165,
170166,
170172,
},
["Fazer Desaparecer Duna"] = {
170167,
},
["Anciente Petrificado"] = {
170169,
},
["Pronto para Retalhar"] = {
170174,
1250586,
},
["Estilhaçar Canal"] = {
170175,
},
["Sombras Envolventes"] = {
170178,
},
["Guarnição - Forçar Provocação - Guarda - Perigo - Cone - [Introdução da fase 3] Primevos"] = {
170179,
},
["Conhecimento sobre Climas Frios"] = {
170184,
},
["Condutor de Mira Mortal"] = {
170186,
},
["Giro Dilacerante"] = {
170196,
217235,
251936,
256476,
260025,
273622,
275011,
1223077,
},
["Evocar Hadggar - Aprimorar Anel"] = {
170197,
170589,
},
["Proximidade do Altar"] = {
170198,
},
["Pacto Comercial"] = {
170200,
},
["Estocada Cruel"] = {
170201,
266946,
266947,
334939,
334942,
334945,
334953,
389054,
389055,
},
["Lâmina Rúnica Congelada"] = {
170202,
},
["Aura Gélida de Oru'kai"] = {
170203,
},
["Seta de Gelo de Oru'kai"] = {
170209,
},
["Cancelar Vislumbre das Sombras"] = {
170210,
},
["Seta Arcana de Oru'kai"] = {
170212,
},
["Aura Temporal de Oru'kai"] = {
170213,
},
["Implosão Sombria"] = {
170215,
},
["Desintegração de Lenhador"] = {
170217,
},
["Espalhar as Trevas"] = {
170218,
170220,
170415,
170420,
},
["Hadggar está se recuperando"] = {
170219,
},
["Fragmento Elemental"] = {
170221,
},
["Tocar \"Lendas de Azeroth\""] = {
170229,
},
["Guarnição - Atacar - Som de introdução do Gronnídeo"] = {
170231,
},
["Tocar \"A Legião Ardente\""] = {
170232,
},
["Tocar \"Ira do Lich Rei\""] = {
170233,
},
["Tocar \"A Ruptura\""] = {
170234,
},
["Tocar \"Coração de Pandária\""] = {
170257,
},
["Tocar \"Mundos Sitiados\""] = {
170264,
},
["Tocar \"Ventobravo\""] = {
170265,
},
["Tocar \"Alto-mar\""] = {
170266,
},
["Fuça"] = {
170267,
},
["Centelhatroz, o Tampinha"] = {
170268,
},
["Umbrogênito, Cria de Umbrogênito"] = {
170269,
},
["Ikky"] = {
170270,
177399,
},
["Arraiacéu"] = {
170271,
},
["Dente-de-leão Pavoroso"] = {
170272,
},
["Hidrinha"] = {
170273,
},
["Fantasma de Filhote de Lobo do Gelo"] = {
170274,
},
["Olho de Observação"] = {
170275,
234155,
},
["Alma da Forja"] = {
170276,
177169,
},
["Filho de Sethe"] = {
170277,
},
["Serviçal de Dêmidos"] = {
170278,
},
["Terror da Poça"] = {
170279,
},
["Devora-minério"] = {
170280,
},
["Filhote de Lobo do Gelo"] = {
170281,
},
["Ralapedra"] = {
170282,
},
["Filhote de Mira-véu"] = {
170283,
},
["Pygmy Cow (G4BC)"] = {
170284,
},
["Caçador de Frutas"] = {
170285,
},
["Vespa Óssea"] = {
170286,
},
["Bezerro Ribeirinho Albino"] = {
170287,
},
["Escorpídeo Mecânico"] = {
170288,
176732,
},
["Asatempéria"] = {
170289,
},
["Pygmy Cow (BSG)"] = {
170290,
},
["Asígnea"] = {
170291,
},
["Bô Celeste"] = {
170292,
},
["Guarnição - Atacar - Som de introdução do Gronnídeo 0"] = {
170294,
},
["Criar Rádio Cassete"] = {
170296,
},
["Pisada Supla"] = {
170299,
},
["Pisão Pisada"] = {
170300,
},
["Pisada Pisão"] = {
170302,
},
["Void Phase Screen Effect"] = {
170304,
},
["Fóssil, o Petrificado"] = {
170309,
},
["Munição"] = {
170310,
},
["Diálogo de Yrel"] = {
170315,
176838,
178710,
},
["Viu Grommash"] = {
170316,
},
["Impacto Infernal"] = {
170317,
170318,
170350,
170351,
180954,
185293,
188449,
202661,
215354,
223394,
236795,
239330,
394426,
438447,
},
["Decomposição Acelerada"] = {
170319,
},
["Cura da Infecção Dummy"] = {
170321,
},
["+5 de Munição!"] = {
170323,
172874,
},
["+15 de Munição!"] = {
170324,
},
["Giro Ceifdor"] = {
170325,
},
["02 Moeda de Devolução da Horda Total"] = {
170326,
},
["03 Moeda de Devolução da Horda Total"] = {
170327,
},
["04 Moeda de Devolução da Horda Total"] = {
170328,
},
["Gorgrond - Barreira do Tesouro do Moinho - A - Pilotar Retalhador - Confere"] = {
170329,
},
["01 Moeda de Devolução da Aliança Total"] = {
170330,
},
["02 Moeda de Devolução da Aliança Total"] = {
170331,
},
["03 Moeda de Devolução da Aliança Total"] = {
170332,
},
["04 Moeda de Devolução da Aliança Total"] = {
170333,
},
["Gorgrond - Barreira do Tesouro do Moinho - B2 - Evocar Retalhador Ligeirinho"] = {
170334,
},
["Coleira de Morcego"] = {
170335,
},
["Evocar Loruk (Gorgrond)"] = {
170338,
},
["Evocar Autuk (Nagrand)"] = {
170339,
},
["Evocar Hanuk (Agulhas)"] = {
170340,
},
["Evocar Kuruk (Lua Negra)"] = {
170341,
},
["00 Moeda de Devolução da Aliança Total"] = {
170342,
},
["00 Moeda de Devolução da Horda Total"] = {
170343,
},
["Máscara de Gargaveira"] = {
170345,
},
["Saquear Martelo"] = {
170346,
},
["Cão-magma"] = {
170347,
},
["Vazio Devorador"] = {
170353,
},
["Evocar Protetor de Minério"] = {
170356,
},
["Arremesso Tresvario"] = {
170367,
},
["Fêmur da Improbabilidade"] = {
170368,
},
["Giro de Amora"] = {
170369,
},
["Evocar Carroça"] = {
170370,
},
["Fúria Telúrica"] = {
170374,
170377,
170379,
391632,
451837,
},
["Empunhar Chakrams"] = {
170378,
},
["[DND]Raise Alchemy Skill"] = {
170380,
},
["Evocar Rakthoth"] = {
170382,
},
["Ascensão da Flora"] = {
170383,
},
["Forçar lançamento - Evocar Protetor de Minério"] = {
170384,
},
["Teleportador recarregando..."] = {
170385,
},
["Engenharia TP Aura - Missão Completa - TP Ativado"] = {
170386,
},
["Filhote de Passarinho: Conclusão do evento"] = {
170387,
},
["Evocar Cospespinho de Umbravale"] = {
170388,
},
["Evocar Cuspidor de Umbravale"] = {
170391,
},
["Funil de Alma"] = {
170394,
170396,
175688,
175690,
175691,
},
["Presa de Sorka"] = {
170395,
},
["Adaptação Rápida"] = {
170397,
182073,
},
["Caixa de Música de Kowalski"] = {
170398,
170410,
},
["Diamantes são eternos crédito de missão"] = {
170399,
},
["Puxão de Vinha"] = {
170400,
170404,
},
["Grilhão de Alma"] = {
170402,
321005,
321006,
321010,
321952,
},
["Poção de Cura de Ashran"] = {
170403,
},
["Chamado Sangrento de Marak"] = {
170405,
},
["Foguete Mensageiro"] = {
170406,
},
["Item - Mago T17 Gelo 4P Condutor de efeito secundário"] = {
170408,
},
["Sopro de Esporos"] = {
170411,
},
["Explosão da Cápsula"] = {
170412,
},
["Totem Vil"] = {
170414,
170416,
170417,
170426,
},
["Talho Perverso"] = {
170418,
},
["Diálogo de Durotan"] = {
170419,
},
["Esporo Coberto"] = {
170421,
},
["Disfarce de Assassinárvore"] = {
170425,
},
["Infestando"] = {
170427,
},
["Bota Ôgrica"] = {
170433,
170450,
},
["Frio de Oru'kai"] = {
170434,
},
["Criar Fragmento Luminoso"] = {
170440,
},
["Pilar de Arkonita"] = {
170441,
},
["Criar Cristal Temporal"] = {
170443,
},
["Anel de Fumaça"] = {
170445,
172847,
419731,
419829,
},
["Rolo Compressor"] = {
170448,
170449,
170464,
170475,
170483,
172351,
429643,
},
["Recrutar Brotico"] = {
170451,
},
["Gravador de LeBlanc"] = {
170453,
178408,
},
["Estilhaçar Arkonita"] = {
170454,
},
["Ilusão de Árvore de Talador"] = {
170455,
},
["Golpe Desajeitado"] = {
170456,
},
["Cristal de Arkonita"] = {
170461,
170462,
},
["Talho Carmesim"] = {
170465,
190133,
},
["Justiça para Thrall: Evocar flechada do Brado Guerreiro"] = {
170467,
},
["Talho Espectral"] = {
170468,
189288,
1255570,
1255577,
1262577,
},
["Combinar Runas Elementais"] = {
170470,
},
["Justiça para Thrall: flechada do Brado Guerreiro 01"] = {
170471,
},
["Efeito de Tela do Elixir das Sombras"] = {
170472,
},
["Justiça para Thrall: flechada do Brado Guerreiro 02"] = {
170473,
},
["Guarnição - Atacar - Danificar Construção"] = {
170476,
},
["Giro Entrópico"] = {
170480,
312831,
312832,
312836,
},
["Justiça para Thrall: Erro de Flechada do Brado Guerreiro"] = {
170492,
},
["Código de Honra"] = {
170493,
},
["Frasco da Conquista"] = {
170494,
},
["Rebenque Veloz"] = {
170495,
},
["Granadas Múltiplas"] = {
170496,
170497,
170498,
},
["Evocar Alexei Barov"] = {
170502,
},
["Evocar Weldon Barov"] = {
170503,
},
["Esporo Saltitante"] = {
170504,
170507,
170508,
170510,
342069,
},
["Guarnição: Viveiro de Mascotes"] = {
170506,
},
["Justiça para Thrall: Evocar Erro de Flechada do Brado Guerreiro"] = {
170513,
},
["Nuvem Insalubre"] = {
170515,
170519,
342109,
342110,
},
["Barov Visual Dummy"] = {
170516,
},
["Óculos de Raios X Frágil"] = {
170522,
},
["Condutor de Fúria dos Ventos do Espírito Feral"] = {
170523,
},
["Visão de Raio X"] = {
170524,
170525,
177609,
},
["Pintar Alvo"] = {
170526,
466882,
},
["Crédito de abate - Remessa de Grom'kar"] = {
170527,
},
["Explosão N.U.K.U.L.A.R."] = {
170529,
},
["Poção Revolta de Ashran"] = {
170530,
},
["Evocar o Protetor de Erválgida"] = {
170531,
},
["Perícia de Ashran"] = {
170532,
170535,
170536,
170537,
170538,
},
["Criatura - Fracasso 95"] = {
170534,
},
["Evocar o Protetor de Ervígnea"] = {
170539,
},
["Forçar Lançamento - Evocar Protetor de Ervígnea"] = {
170540,
},
["Evocar o Protetor de Florestrela"] = {
170541,
},
["Forçar Lançamento - Evocar Protetor de Florestrela"] = {
170542,
},
["Evocar o Protetor de Orquídea de Talador"] = {
170543,
},
["Forçar Lançamento - Evocar Protetor de Orquídea de Talador"] = {
170544,
},
["Evocar o Protetor de Papa-mosca de Gorgond"] = {
170545,
},
["Forçar Lançamento - Evocar Protetor de Papa-mosca de Gorgond"] = {
170546,
},
["Evocar o Protetor de Ponta-de-seta de Nagrand"] = {
170547,
},
["Forçar Lançamento - Evocar Protetor de Ponta-de-seta de Nagrand"] = {
170548,
},
["Seguidor: Alexei Barov"] = {
170550,
},
["Seguidor: Weldon Barov"] = {
170551,
},
["Criar Cobre"] = {
170552,
},
["Soro Maravilhoso de Krixel"] = {
170553,
170554,
},
["Sinalizador de Magali"] = {
170555,
},
["Sombras Flutuantes"] = {
170558,
},
["Bateria Anímica"] = {
170559,
170561,
170576,
},
["Trigger Creature Special 5 Sec"] = {
170560,
},
["Reproduzir cena: Rylak cosmético"] = {
170562,
},
["Demi"] = {
170563,
170564,
},
["Golpe Arqueado"] = {
170565,
},
["Chutar Ovo"] = {
170568,
170570,
},
["Ovado"] = {
170569,
203253,
},
["Agarre de Corrente"] = {
170574,
320678,
},
["Visual de Lâmina Rúnica Congelada"] = {
170575,
},
["Chamado da Rocha"] = {
170577,
170603,
170606,
},
["Sombras Dilaceradoras"] = {
170578,
},
["Barreira Negra"] = {
170580,
365890,
445013,
472504,
472505,
},
["Fingir de Morto (Sem cair)"] = {
170581,
},
["Dust Explosion Self"] = {
170582,
},
["Reproduzir cena da Magali"] = {
170583,
},
["Aceleração de Lâmina"] = {
170584,
},
["Voragem"] = {
170585,
170586,
170587,
170588,
187828,
255832,
255834,
255837,
299785,
343725,
},
["Sinalizador de Emergência"] = {
170591,
170593,
226748,
285052,
342909,
342910,
},
["Postura do Mestre"] = {
170595,
},
["Evocar Altauur"] = {
170600,
},
["Convocar Lenhadores"] = {
170601,
},
["Batida Pesada"] = {
170607,
357096,
},
["Evocar Hadggar - Cena de Garona"] = {
170609,
},
["Evocar Alexei Barov e Camponeses"] = {
170611,
},
["Evocar Peões/ Lenhadores - Mestre"] = {
170612,
},
["Visual do Sinalizador de Emergência"] = {
170613,
170649,
},
["Desertor de Mascotes"] = {
170616,
},
["Caos Consumidor"] = {
170617,
177307,
276767,
306645,
1231327,
1245068,
},
["Garra Maléfica"] = {
170619,
235155,
1261149,
1261153,
1279659,
},
["Reduction in Force Area Trigger"] = {
170623,
},
["Guarnição - Atacar - Lua Negra - Círculo de Evocação 1"] = {
170626,
},
["Glória do Senhor do Trovão"] = {
170627,
},
["Glória da Lua Negra"] = {
170628,
},
["Glória da Rocha Negra"] = {
170629,
},
["Glória do Brado Guerreiro"] = {
170630,
},
["Glória do Lobo do Gelo"] = {
170631,
},
["Almas Guinchadoras"] = {
170633,
},
["0Guarnição - Atacar - Lua Negra - Construindo Vórtice do Caos"] = {
170634,
},
["Arrastando Cadáver"] = {
170638,
},
["Missões da Magali cumpridas"] = {
170641,
},
["Missões de Glirin Cumpridas"] = {
170642,
},
["Caçador de Recompensas"] = {
170644,
170645,
},
["Quebrando ao Meio"] = {
170648,
},
["Genérico - Tremor leve da câmera ao lançar (Apenas jogadores - raio de 150 m)"] = {
170662,
},
["Gerar Goren"] = {
170670,
170671,
172678,
},
["Arremessar Machados"] = {
170673,
},
["Canal do Caos"] = {
170677,
207512,
207866,
207873,
244806,
274285,
313454,
},
["Salva de Correntes"] = {
170679,
170680,
171041,
173043,
},
["Gorgrond - Obstáculo de Vinhas - A - Pilotar Retalhador - confere"] = {
170688,
},
["Cosmético - Estado de Nuvem de Poeira"] = {
170690,
},
["Reproduzir kit de animação de obstáculo de tesouro do moinho"] = {
170692,
},
["Criar carregamento de plantas"] = {
170693,
178655,
},
["Criar carregamento da mina"] = {
170696,
178656,
},
["Cristal de Taladita"] = {
170700,
170832,
},
["Recristalizador de Taladita"] = {
170701,
173016,
178351,
178381,
178382,
178383,
},
["Amplificador de Taladita"] = {
170702,
},
["Amplificador de Taladita Maior"] = {
170703,
},
["Anel de Ferro Chamejante"] = {
170704,
},
["Anel de Ferro Cambiante"] = {
170705,
},
["Anel de Ferro Sussurrante"] = {
170706,
},
["Gargantilha de Ferro Chamejante"] = {
170707,
},
["Gargantilha de Ferro Cambiante"] = {
170708,
},
["Gargantilha de Ferro Sussurrante"] = {
170709,
},
["Anel da Rocha Negra Chamejante"] = {
170710,
},
["Anel de Rocha Negra Cambiante"] = {
170711,
},
["Anel da Rocha Negra Sussurrante"] = {
170712,
},
["Anel de Taladita Chamejante"] = {
170713,
},
["Anel de Taladita Cambiante"] = {
170714,
},
["Anel de Taladita Sussurrante"] = {
170715,
},
["Pingente de Taladita Chamejante"] = {
170716,
},
["Pingente de Taladita Cambiante"] = {
170717,
},
["Pingente de Taladita Sussurrante"] = {
170718,
},
["Taladita de Acerto Crítico"] = {
170719,
},
["Taladita de Aceleração"] = {
170720,
170722,
},
["Taladita de Maestria"] = {
170721,
},
["Taladita de Versatilidade"] = {
170723,
},
["Taladita de Vigor"] = {
170724,
},
["Taladita de Acerto Crítico Maior"] = {
170725,
},
["Taladita de Aceleração Maior"] = {
170726,
170728,
},
["Taladita de Maestria Maior"] = {
170727,
},
["Taladita de Versatilidade Maior"] = {
170729,
},
["Taladita de Vigor Maior"] = {
170730,
},
["Aprimoramentos"] = {
170733,
219866,
281376,
},
["Ativar Bombômatos"] = {
170736,
170737,
170739,
},
["Ativar Bombômato"] = {
170745,
},
["Entropia Negra"] = {
170746,
170747,
170748,
170749,
},
["Caos Envolvente"] = {
170752,
176277,
178801,
},
["Sombras Endêmicas"] = {
170753,
170754,
170765,
170766,
},
["Disfarce de Rastejante do Magma"] = {
170755,
},
["Sopro das Sombras"] = {
170757,
219960,
219961,
221249,
221251,
},
["Adestramento"] = {
170758,
},
["Gatilho de Ovo de Goren"] = {
170760,
},
["Necrose"] = {
170761,
207346,
216974,
337982,
338085,
360618,
},
["Mordida Necrótica"] = {
170762,
172720,
172723,
},
["Abandon Quest - Dirty Rats (Darktide Roost)"] = {
170768,
},
["Beber do Frasco"] = {
170770,
},
["Enxâmea Visual"] = {
170771,
},
["Caçula, a Lula"] = {
170774,
},
["Essência Destilada"] = {
170776,
},
["Símbolo do Caos"] = {
170781,
170782,
170783,
170813,
170854,
},
["Salva de Desvencilhamento"] = {
170786,
},
["Anel das Promessas Quebradas"] = {
170788,
},
["Visual de Umbracasca"] = {
170789,
},
["Teleporte para o Vale da Lua Negra"] = {
170790,
},
["Cura alvo ferido"] = {
170791,
},
["Cópia de Essência"] = {
170793,
170795,
170797,
},
["Item - Monge WoD JxJ Tecelão da Névoa 2P Bônus"] = {
170799,
},
["Abandon Quest Rylak Rescue (Darktide Roost)"] = {
170805,
},
["Proteção de Chi-Ji"] = {
170808,
},
["Libertar Pária Arakkoa"] = {
170810,
},
["Poça de Pestilência"] = {
170811,
170812,
170867,
170868,
},
["Portado do Estandarte da Horda de Ferro"] = {
170814,
},
["Evocar Anéis"] = {
170815,
170817,
203742,
420498,
},
["Korta está Perto"] = {
170816,
},
["Vento"] = {
170818,
219113,
220515,
250683,
316460,
385446,
1300930,
},
["Tormenta Caótica"] = {
170821,
170826,
196290,
196292,
196293,
196294,
196295,
},
["Aura Simulada - Ocultar Rylak - Missão \"Uma morte digna\""] = {
170822,
},
["Argola Fulgurante"] = {
170823,
},
["Cancelar Aura Dummy - Aura Dummy - Ocultar Rylak - Missão \"Uma morte digna\""] = {
170829,
},
["Paranoia de Zorkra"] = {
170830,
},
["Bafo de Talador"] = {
170833,
},
["Ilusão do Rastejante do Magma"] = {
170839,
},
["Sorver Água"] = {
170840,
170849,
},
["Forçar ação sobre si mesmo"] = {
170841,
},
["Desidratado"] = {
170842,
170843,
},
["Item - Druida WoD JxJ Feral 2P Bônus"] = {
170848,
},
["Beijo Atordoante"] = {
170852,
},
["Item - Druida WoD JxJ Restauração 2P Bônus"] = {
170853,
},
["Item - Paladino WoD JxJ Sagrado 2P Bônus"] = {
170860,
},
["Morte de Dessicar"] = {
170861,
},
["Feitiço de Vitória com 10 Argolas"] = {
170862,
},
["Feitiço de Vitória com 25 Argolas"] = {
170863,
},
["Feitiço de Vitória com 50 Argolas"] = {
170864,
},
["Adrian Throw Boulder Test Copy"] = {
170865,
},
["Asas Fulgurantes"] = {
170869,
},
["Erupção Aquosa"] = {
170872,
},
["Seta Pútrida"] = {
170873,
269897,
273514,
273896,
339934,
366710,
395946,
414945,
428889,
1221970,
},
["Flamóleo"] = {
170875,
170876,
},
["Item - Ladino WoD JxJ Subterfúgio 4P Bônus"] = {
170877,
},
["Sangue Frio"] = {
170882,
182304,
213981,
213983,
316449,
456330,
1264297,
},
["Item - Ladino WoD JxJ Assassinato 4P Bônus"] = {
170883,
},
["Item - Caçador WoD JxJ Precisão 4P Bônus"] = {
170884,
},
["+4 de Pesca"] = {
170885,
},
["Linha de Pescar da Sorte de Rook"] = {
170886,
},
["Oferecer Alma"] = {
170887,
},
["Mandíbula Destruidora"] = {
170889,
170890,
170891,
},
["Pedra do Feiticeiro de Ango'rosh"] = {
170895,
},
["Potencialização Pétrea"] = {
170896,
170897,
},
["Golpe corpo a corpo com duas mãos"] = {
170899,
},
["Comida e Bebida"] = {
170906,
192002,
195472,
225743,
251232,
257427,
257428,
272819,
279739,
297098,
308429,
308433,
318086,
327786,
340109,
360640,
369166,
396921,
452389,
455961,
458739,
460938,
462179,
470284,
470480,
471335,
1232065,
1269916,
1269917,
1284472,
1284501,
1286537,
1290927,
1290928,
1291849,
1291850,
1291851,
1291852,
1291853,
1291854,
1291855,
1291856,
1291857,
1291858,
1291859,
1291860,
1291940,
1291941,
1291942,
1291943,
1291944,
1291945,
1291946,
},
["Almoço de Talador Gostoso"] = {
170908,
},
["Voo do Entreposto para as Geringonças Beliscapito"] = {
170911,
170912,
},
["Cristal Defensivo"] = {
170922,
170924,
},
["Morte Cosmética"] = {
170929,
},
["Morte Cosmética Bônus"] = {
170930,
},
["Todo Enrolado"] = {
170932,
246387,
},
["Resplendor Renovador"] = {
170934,
171052,
171053,
171055,
},
["Veneno de Talador"] = {
170935,
170936,
},
["Engasga-gato Saberon"] = {
170937,
},
["Evocar Hadggar (Tanque)"] = {
170938,
},
["Evocar Crona (Cura)"] = {
170939,
},
["Lutar Aura Mestre - DPS"] = {
170940,
},
["Limpar Gerações"] = {
170941,
},
["Derrubar Pedra Rúnica"] = {
170943,
171449,
},
["Transforma-se em uma Efígie Ilusória"] = {
170944,
},
["Evocar Transição de Raastok"] = {
170945,
},
["Chamado do Andarilho do Tempo"] = {
170946,
},
["Animação de Evocação de Kairoz"] = {
170951,
},
["Enviar ping para Korta"] = {
170959,
},
["O Tempo Está do Nosso Lado"] = {
170962,
},
["Vivacidade"] = {
170965,
426702,
454857,
454859,
455391,
463611,
},
["O Caos"] = {
170969,
361241,
361242,
361501,
361832,
361834,
400659,
},
["O Rebanho"] = {
170970,
170976,
},
["A Distorção"] = {
170971,
},
["O Bárbaro"] = {
170972,
},
["Dobrar Orvalho"] = {
170973,
},
["Limpeza de Vitória"] = {
170977,
},
["Comprar"] = {
170978,
186693,
186694,
248377,
248531,
248532,
248533,
248545,
248546,
248822,
248823,
248824,
248825,
248826,
250010,
250724,
250725,
250726,
250727,
406588,
},
["Golpes Sônicos"] = {
170983,
170984,
},
["Sethe"] = {
170985,
170986,
},
["Evocar Crona (DPS)"] = {
170987,
},
["Evocar Hadggar (DPS)"] = {
170988,
},
["Lutar Aura Mestre - CURAS"] = {
170989,
},
["Lutar Aura Mestre - TANQUE"] = {
170990,
},
["Sangue de Sethe"] = {
170991,
},
["O Tempo Cura Todas as Feridas"] = {
170994,
171004,
},
["Costurar o tempo"] = {
171001,
171003,
},
["General Trigger 6"] = {
171007,
179396,
259270,
},
["Forçar Evocador a desencadear evento 6"] = {
171008,
},
["Crescimento Maligno"] = {
171009,
171010,
274576,
274577,
274582,
274664,
322304,
1322739,
1322745,
1322788,
1323021,
1323041,
},
["Presença Flamejante"] = {
171011,
171012,
417806,
418974,
418978,
418985,
423463,
1297064,
1297065,
1305901,
1305902,
},
["Crescimento Revigorante"] = {
171013,
171016,
},
["Estado de Hotrod Quebrado"] = {
171015,
},
["Armadura do Arquimago"] = {
171019,
},
["Esmagamento Fúngico"] = {
171020,
},
["Tocha Mágica"] = {
171021,
},
["Rugido Potente"] = {
171022,
235748,
270628,
273074,
377347,
392435,
416868,
416870,
},
["Labareda Mágica"] = {
171023,
},
["Desabamento"] = {
171028,
171032,
374013,
1293909,
},
["Impacto Etéreo Ígneo"] = {
171030,
},
["Fugir da Limpeza"] = {
171035,
},
["Grito de Guerra de Ferro"] = {
171036,
173042,
},
["Investida Abrasadora"] = {
171037,
171038,
171040,
},
["Barragem Limpa-convés"] = {
171039,
},
["Estocada Empaladora"] = {
171047,
},
["Atualiza Mudança de Fase e Interações"] = {
171048,
240879,
240882,
264261,
},
["Batalhas de Mascotes - Martelo Abençoado"] = {
171050,
},
["Caos Devorador"] = {
171057,
450801,
1214523,
1228179,
1228181,
1228182,
1228184,
1228194,
1236689,
1236690,
1236991,
1258585,
1258586,
1267104,
1267105,
1267111,
},
["Implosão do Caos"] = {
171059,
},
["Convocar Abissal"] = {
171064,
},
["Aura de Imolação Vil"] = {
171067,
171328,
},
["Escudo Entrópico"] = {
171070,
},
["Serpente Explosiva"] = {
171074,
171083,
},
["Cancelar Escudo Entrópico"] = {
171075,
},
["Reviver Mascotes de Batalha Aprimorado"] = {
171081,
},
["Coalescer o Caos"] = {
171088,
171089,
171091,
282524,
},
["Clear"] = {
171097,
174178,
180956,
180971,
180972,
180973,
180974,
},
["Fogos de Artifício de Cobra"] = {
171100,
171101,
},
["Globo de Água"] = {
171102,
171106,
225183,
},
["Fogo Negro"] = {
171103,
436265,
436267,
436269,
},
["Borrifo d'Água"] = {
171107,
},
["Lançamento Reverso Copiar Lista de Ameaça para Alvo"] = {
171108,
233140,
},
["Item - Shaman WoD PvP Elemental 2P Bonus"] = {
171109,
},
["Calor Abrasador"] = {
171112,
},
["Guarnição - Atacar - Lua Negra - Evocar feixe de círculo"] = {
171113,
},
["Filhote de Moamor"] = {
171118,
},
["Som de armadilha de ogro"] = {
171119,
},
["Adicionar Aura de Ataque"] = {
171120,
},
["Item - Bônus 4P T12 Xamã de Aperfeiçoamento WoD JxJ"] = {
171121,
},
["Item - Sacerdote WoD JxJ Disciplina 2P Bônus"] = {
171124,
},
["Caminho do Táxi até Gorgrond"] = {
171127,
},
["Diálogo entre Duna e Hefaísto"] = {
171128,
},
["Guarnição - Atacar - Lua Negra - Fazer desaparecer controlador de círculo (cosmético)"] = {
171129,
},
["Lança Serrilhada"] = {
171132,
173307,
},
["Soldador Elemental"] = {
171133,
},
["Guarnição - Atacar - Lua Negra - Evocando círculo gerar dentro"] = {
171137,
},
["Prisão das Sombras"] = {
171138,
171139,
171140,
},
["Item - Sacerdote WoD JxJ Disciplina 4P Bônus"] = {
171141,
},
["Item - Sacerdote WoD JxJ Sagrado 4P Bônus"] = {
171142,
},
["Céus Caóticos"] = {
171143,
171144,
171145,
},
["Item - Priest WoD JxJ Shadow 2P Bonus"] = {
171146,
},
["Guarnição - Atacar - Lua Negra - Caos atacando estrutura"] = {
171147,
},
["Veneno Vil de Garona"] = {
171149,
176091,
},
["Item - Sacerdote WoD JxJ Sombra 4P Bônus"] = {
171151,
},
["Item - Sacerdote WoD JxJ Sagrado 2P Bônus"] = {
171158,
},
["Vinhas Esmagadoras"] = {
171159,
},
["Evocar Weldon Barov e Camponeses"] = {
171160,
},
["Concentração Sagrada"] = {
171162,
196874,
221660,
221661,
},
["Trenó de Madeira Vermelho"] = {
171164,
192060,
},
["Incandescência Desalentadora"] = {
171166,
171168,
},
["Item - Mago WoD JxJ Fogo 4P Bônus"] = {
171169,
},
["Incendiário"] = {
171170,
205026,
378963,
425153,
},
["Brasas Imoladoras"] = {
171171,
171174,
171177,
171179,
171181,
},
["Antídoto de Veneno"] = {
171173,
},
["Foguete Esperto"] = {
171182,
171184,
},
["Guarnição - Atacar - Lua Negra - Evocando controlador de círculo"] = {
171188,
},
["Guarnição - Atacar - Lua Negra - Evocar Círculo - Fazer Desaparecer Nós Próximos"] = {
171190,
},
["Toxis Visgomofo Esmagado"] = {
171191,
},
["Seguidor: Atalmas Tuulani"] = {
171192,
},
["Inferno Absoluto"] = {
171194,
171196,
},
["Engenharia TP Aura - Figuração - Jogador sair de Elodor"] = {
171195,
},
["Maldição Perversa"] = {
171197,
171486,
171488,
},
["Brasas Intensificadas"] = {
171200,
},
["Seguidor: Aeda Brilhalvo"] = {
171202,
},
["Guarnição - Atacar - Lua Negra - Evocando círculo gerar aura"] = {
171203,
},
["Seguidora: Defensora Illona"] = {
171221,
},
["Ramalhete Místico da Primavera"] = {
171222,
},
["Efeito do Portal: Porto Despedaçado, Horda"] = {
171229,
},
["Evocar Kenos - Efeitos de Ponto Médio"] = {
171230,
},
["Pergaminho da Contação de Histórias"] = {
171234,
},
["Guarnição - Lua Negra - Gerar Esqueleto 1"] = {
171235,
},
["[DND] Embedded Gold Icon"] = {
171242,
},
["Seguidor: Ahm"] = {
171244,
},
["Pergaminho de Invisibilidade"] = {
171245,
255878,
},
["Pergaminho de Portal da Cidade"] = {
171247,
259731,
270819,
278212,
299697,
299699,
302809,
302810,
1263901,
},
["Efeito do Portal: Praia Despedaçada, Aliança"] = {
171248,
},
["Pergaminho de Proteção"] = {
171249,
},
["Pergaminho da Velocidade"] = {
171250,
},
["Guarnição - Atacar - Lua Negra - Evocar Rastreador Danificado de Construção"] = {
171251,
},
["Lançar Diária Opcional de Nível Máximo"] = {
171252,
172141,
},
["Pedra de Regresso da Guarnição"] = {
171253,
},
["Tracking Quest - Frostfire Bloodmaul Compound"] = {
171254,
171312,
},
["Tracking Quest - Shadowmoon Darktide Roost"] = {
171255,
171318,
},
["Escolha de Lançamento: Fogofrio do Malho Sangrento vs. Rylak da Lua Negra"] = {
171257,
},
["Elmo de Excursão"] = {
171260,
},
["Vestes de Excursão"] = {
171261,
},
["Pantalonas de Excursão"] = {
171262,
},
["Elmo de Viagem"] = {
171263,
},
["Túnica de Viagem"] = {
171264,
},
["Perneiras de Viagem"] = {
171265,
},
["Kit para Lustrar Couro"] = {
171266,
173362,
},
["Manto Lustrado Poderoso"] = {
171267,
},
["Manto Lustrado Ligeiro"] = {
171268,
},
["Manto Lustrado Brilhante"] = {
171269,
},
["Guarda-ombros Flexíveis"] = {
171270,
},
["Elmo Flexível"] = {
171271,
},
["Perneiras Flexíveis"] = {
171272,
},
["Luvas Flexíveis"] = {
171273,
},
["Colete Flexível"] = {
171274,
},
["Braçadeiras Flexíveis"] = {
171275,
},
["Botas Flexíveis"] = {
171276,
},
["Cinta Flexível"] = {
171277,
},
["Guarda-ombros de Jornada"] = {
171278,
},
["Elmo de Jornada"] = {
171279,
},
["Perneiras de Jornada"] = {
171280,
},
["Luvas de Jornada"] = {
171281,
},
["Túnica de Jornada"] = {
171282,
},
["Braçadeiras de Jornada"] = {
171283,
},
["Botas de Jornada"] = {
171284,
},
["Cinto de Jornada"] = {
171285,
},
["Essência Polida"] = {
171286,
},
["Essência Polida Maior"] = {
171287,
},
["Bolsa de Couro Lustrada"] = {
171288,
},
["Bolsa de Mineração Lustrada"] = {
171289,
},
["Bolsa de Escrivania Lustrada"] = {
171290,
},
["Arnês de Cavagaldura"] = {
171291,
},
["Tracking Quest - Frostfire Iron Siegeworks"] = {
171294,
171313,
},
["Tracking Quest - Frostfire Magnarok"] = {
171295,
171314,
},
["Tracking Quest - Shadowmoon Sanctum of Othaar"] = {
171296,
171319,
},
["Tracking Quest - Gorgrond Primal Forest"] = {
171297,
171315,
},
["Tracking Quest - Nagrand Broken Precipice"] = {
171298,
171316,
},
["Tracking Quest - Nagrand Sunspring Watchpost"] = {
171299,
171317,
},
["Tracking Quest - Spires Mushroom Swamp"] = {
171300,
171320,
},
["Tracking Quest - Spires Shadowmoon Cliffs"] = {
171301,
171321,
},
["Tracking Quest - Spires Upper Skettis"] = {
171302,
171322,
},
["Tracking Quest - (GROUP) Gorgrond Blackrock Foundry"] = {
171303,
171308,
},
["Tracking Quest - (GROUP) Nagrand Ring of Blood"] = {
171304,
171309,
},
["Tracking Quest - (GROUP) Talador Shattrath City, West"] = {
171305,
171310,
},
["Tracking Quest - (PVP) Ashran"] = {
171306,
171311,
},
["Tracking Quest - Talador Shattrath City, East"] = {
171307,
171323,
},
["Cuspe Sombrio"] = {
171329,
330435,
1221186,
1231931,
1261180,
},
["Evocação de Kenos - Efeitos do Vórtice"] = {
171330,
},
["Chamas da Pilhagem"] = {
171331,
171332,
171335,
},
["Cosmético - Evocação de Kenos - MRN"] = {
171337,
},
["Convocar Peões"] = {
171338,
},
["Ovo de Hidra"] = {
171339,
265554,
},
["Destruir Armadilha"] = {
171340,
},
["Retorcer Realidade"] = {
171342,
},
["Instância do Sapateiro"] = {
171344,
},
["Item - Mago WoD JxJ Arcano 2P Bônus"] = {
171349,
},
["Item - Mago WoD JxJ Arcano 4P Bônus"] = {
171351,
},
["Caminho Derretido"] = {
171352,
},
["Marrão"] = {
171353,
299438,
314611,
},
["Guiar Veículo Curado"] = {
171356,
},
["Máquina Voadora de Kimzi - Infecção Curada"] = {
171357,
},
["Genérico - Conjunto de Anim Reserva (Correr/Disparada --> Rolar)"] = {
171358,
},
["Mordida Estraçalhante"] = {
171359,
171371,
387049,
},
["Máquina Voadora de Kimzi - Infecção Curada 2"] = {
171360,
},
["Ovo Pintado"] = {
171361,
171363,
171376,
},
["Nuvem de Enxofre"] = {
171362,
171364,
},
["Guarnição - Atacar - Lua Negra - Evocar feixe de círculo controlador"] = {
171365,
},
["Substituir Pedra de Regresso Chamejante"] = {
171367,
},
["Fetiche Kerssang"] = {
171374,
},
["Item - Bruxo WoD JxJ Suplício 2P Bônus"] = {
171377,
},
["Item - Bruxo WoD JxJ Suplício 4P Bônus"] = {
171379,
},
["Potencialização Demoníaca"] = {
171380,
172681,
172682,
193396,
253430,
},
["Item - Bônus 2P T12 Xamã de Restauração WoD JxJ"] = {
171381,
},
["Vigor Espiritual"] = {
171382,
},
["Item - Bruxo WoD JxJ Destruição 2P Bônus"] = {
171383,
},
["Destruir Corda"] = {
171387,
},
["Chutar Plantíneo"] = {
171389,
174732,
},
["Couro Lustrado"] = {
171391,
171713,
},
["Item - Bruxo WoD JxJ Demonologia 2P Bônus"] = {
171393,
174610,
},
["Espeto da Corda"] = {
171395,
},
["Fortitude Demoníaca"] = {
171397,
386617,
},
["Acorrentar-se"] = {
171399,
181963,
182255,
},
["Correntes"] = {
171401,
184656,
241787,
241803,
246367,
248226,
255910,
267947,
286374,
286375,
287512,
287514,
298148,
298158,
298213,
298215,
317648,
319991,
324505,
326933,
331010,
334216,
334223,
334252,
334254,
346089,
346090,
346091,
346092,
346093,
346094,
347493,
347500,
351696,
370868,
370872,
370873,
376032,
},
["Evocar Espeto da Corda"] = {
171403,
},
["Item - Bruxo WoD JxJ Demonologia 2P Bônus (Bônus pequeno de PV)"] = {
171404,
},
["Pedra Esmagadora"] = {
171405,
171407,
171410,
184062,
184063,
334858,
334860,
413387,
},
["Item - Druida WoD JxJ Guardião 2P Bônus"] = {
171408,
},
["Interromper a canalização jogadores"] = {
171413,
},
["Bomba de Saque"] = {
171415,
171416,
171417,
171423,
171424,
171426,
171428,
171437,
171439,
},
["Destruir Corda Cosmético"] = {
171419,
},
["Posta com Óleo de Motor"] = {
171421,
},
["Detonação Ígnea"] = {
171425,
244709,
249210,
},
["Item - Paladino WoD JxJ Proteção 4P Bônus"] = {
171427,
},
["Item - WoD JxJ Bônus de Conjunto de Tanque PBAOE Localizador de Alvo"] = {
171431,
},
["Garona Teleporta para Longe"] = {
171435,
},
["Gronnídeo Corneante"] = {
171436,
},
["Ventos de Kalandrios"] = {
171441,
},
["Mordida de Lava"] = {
171444,
},
["Item - Monge WoD JxJ Mestre Cervejeiro 4P Bônus"] = {
171445,
},
["Visual de Mina Aquática"] = {
171447,
},
["Granada Altamente Explosiva"] = {
171448,
171451,
172620,
172666,
177123,
177124,
177125,
178296,
178297,
178298,
178299,
},
["Descer da Máquina Voadora - Pinno"] = {
171450,
},
["Escolha entre Serraria / Arena de Pugilato - Mudar escolha"] = {
171453,
171870,
},
["Cosmético - Arremessar Lança"] = {
171455,
},
["Item - Cavaleiro da Morte WoD JxJ Sangue 4P Bônus"] = {
171456,
},
["O Olho de Aman'Thul"] = {
171458,
206508,
206509,
206516,
206978,
209107,
227081,
227302,
227304,
227310,
227320,
227323,
227378,
227425,
227426,
227427,
227428,
227429,
227430,
227433,
227489,
227494,
227495,
227634,
227694,
227695,
227696,
227698,
227699,
227700,
227701,
227702,
227703,
227704,
227743,
227745,
227749,
227750,
227751,
227752,
227753,
227754,
227755,
227756,
227758,
227759,
227760,
232278,
232751,
232818,
232820,
232821,
232822,
232833,
232848,
232850,
232851,
232853,
},
["Investida Vil"] = {
171459,
171461,
171466,
219294,
232215,
235919,
235920,
},
["Evocar Goblins"] = {
171464,
},
["Salva de Lascas"] = {
171467,
171468,
171469,
},
["Fantasia de \"Alquimista Louco\""] = {
171470,
},
["Descer da Máquina Voadora - Kimzi"] = {
171472,
},
["Cristal de Caos Vazio"] = {
171473,
},
["Entrar reaprender mestre"] = {
171474,
},
["Essência do Caos"] = {
171477,
293454,
293461,
293514,
423686,
423689,
463767,
1233445,
1233475,
1266008,
},
["Item - Caçador WoD JxJ Domínio das Feras 4P Bônus"] = {
171478,
171481,
171482,
171483,
171484,
174519,
174520,
},
["Fantasia de Estrelinha"] = {
171479,
},
["Explosão de Mina Aquática"] = {
171485,
177814,
},
["Arco Desgastante"] = {
171487,
},
["Item - Druida WoD JxJ Guardião 4P Bônus"] = {
171489,
},
["Somente Raio de Infusão Solar"] = {
171490,
},
["Recomposição Animal"] = {
171491,
},
["[UNUSED] Logging Relearn Trigger"] = {
171492,
},
["Descer da Máquina Voadora - Resgate 1"] = {
171493,
},
["Item - Druida WoD JxJ Guardião 4P Bônus de Condução de Cura"] = {
171494,
},
["Descer da Máquina Voadora - Resgate 2"] = {
171495,
},
["Raio de Infusão Solar c/ Estado do Alvo"] = {
171497,
},
["Convocar Espírito Aquosos"] = {
171498,
171499,
},
["Frango do Mato"] = {
171500,
},
["Reproduzir cena do cliente: Ohrra Ossudo contra Magnaron"] = {
171501,
},
["Subir Escada"] = {
171502,
1263385,
1263386,
},
["Detonação Aquosa"] = {
171504,
201293,
},
["Visual de Chapéu de Pirata"] = {
171506,
},
["Efeitos da Explosão Solar"] = {
171507,
},
["Rastreando Missão - Ataque à Guarnição - Olhar o Baú Fechado (Cumprir Missão)"] = {
171508,
},
["Rastreando Missão - Ataque à Guarnição - Olhar o Baú Fechado (Limpar Missão)"] = {
171510,
},
["Cumprir missão - Onde há fumaça..."] = {
171511,
},
["Evocar Luma"] = {
171512,
},
["Batalhas de Mascotes 6.0 - Suprimentos para Mascotes"] = {
171513,
178508,
},
["Quest Invisibility 1"] = {
171514,
},
["Pedra de Treinamento Aquática"] = {
171515,
},
["Pedra de Treinamento Draconiana"] = {
171516,
},
["Pedra de Treinamento Humanoide"] = {
171517,
},
["Pedra de Treinamento Voadora"] = {
171518,
},
["Pedra de Treinamento Morta-viva"] = {
171519,
},
["Pedra de Treinamento dos Bichos"] = {
171520,
},
["Pedra de Treinamento Mágica"] = {
171521,
},
["Pedra de Treinamento Elemental"] = {
171522,
},
["Pedra de Treinamento Mecânica"] = {
171523,
},
["Pedra de Treinamento Impecável"] = {
171525,
},
["Poça Ácida"] = {
171530,
171533,
239208,
239209,
239210,
313672,
316047,
316049,
438956,
},
["Evocar Ancestral da Lua Negra"] = {
171531,
171532,
},
["Teleporte para o Portão 01"] = {
171534,
},
["Teleporte para o Portão 02"] = {
171535,
},
["Chuva Lunar"] = {
171536,
171540,
171542,
171576,
171577,
171578,
171584,
171585,
171586,
172403,
},
["Giro Ceifador"] = {
171537,
},
["Cancelar Evocação de Aura Dummy"] = {
171538,
},
["Alma Redentora"] = {
171541,
},
["Solidariedade do Trabalhador"] = {
171543,
171545,
},
["Fruta de Rabocardo"] = {
171548,
},
["Fogueira Aconchegante"] = {
171549,
},
["Ovo de Rylak Esmagado"] = {
171550,
},
["Rastejante das Brasas Fulgurantes"] = {
171552,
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
["Espírito da Vingança"] = {
171567,
185296,
185304,
185312,
185318,
185320,
197442,
197803,
197804,
},
["Armadilha de Estacas com Molas"] = {
171571,
171572,
},
["Espírito do Sofrimento"] = {
171573,
},
["Espírito da Paz"] = {
171574,
},
["Espírito da Ansiedade"] = {
171575,
},
["Arremessar Caixa de Munição Gigante"] = {
171580,
171583,
},
["Sopro da Tempestade de Fogo"] = {
171581,
171582,
171590,
},
["Gerar Kimzi"] = {
171587,
},
["Evocar Dragoleta - Táxi Aéreo para Cenário"] = {
171589,
},
["Evocar Assolador Risonho - Táxi Aéreo para Cenário"] = {
171593,
},
["Remover Máquina Voadora"] = {
171594,
},
["Portal para o Vale da Lua Negra"] = {
171595,
396417,
},
["Portal para a Serra Fogofrio"] = {
171596,
},
["Portal para as Agulhas de Arak"] = {
171597,
1277390,
},
["Aquecimento do Cenário de Gorgrond"] = {
171598,
},
["Ritual da Sucção"] = {
171601,
171611,
171679,
171680,
171681,
171682,
171683,
171684,
171685,
},
["Etiqueta de Desmonte Rápido"] = {
171603,
},
["Desmonte Rápido"] = {
171604,
},
["Raio do Amor"] = {
171607,
},
["Som"] = {
171608,
193726,
237731,
255362,
334416,
378219,
},
["Final de Gorgrond"] = {
171610,
172526,
172535,
176740,
176741,
176743,
},
["Alma Aterrorizante"] = {
171612,
171666,
171669,
171672,
171673,
171674,
171675,
171676,
171677,
171678,
},
["Totem do Inferno"] = {
171613,
},
["Fogos de Artifício Adoráveis"] = {
171615,
},
["Pisoteante Couro-crespo"] = {
171616,
},
["Casco Gélido Treinado"] = {
171617,
},
["Cascacoiro Ancião"] = {
171618,
},
["Casco Gélido da Tundra"] = {
171619,
},
["Boi Casco Sangrento"] = {
171620,
},
["Destruidor Cascoferro"] = {
171621,
},
["Campinante Mosqueado"] = {
171622,
},
["Campinante Treinado"] = {
171623,
},
["Presa-de-pérola Umbrapele"] = {
171624,
},
["Couropedra Empoeirado"] = {
171625,
},
["Presaferro Armadurado"] = {
171626,
},
["Javali de Batalha de Aço Negro"] = {
171627,
},
["Javaliço Petradente"] = {
171628,
},
["Javali de Gelo Armadurado"] = {
171629,
},
["Costagume Armadurado"] = {
171630,
},
["Crédito pela Conquista"] = {
171631,
173444,
173445,
173446,
173447,
173451,
314181,
1223307,
},
["Javaliço da Planície Congelada"] = {
171632,
},
["Goretusco Selvagem"] = {
171633,
},
["Costagume Domesticado"] = {
171634,
},
["Fuçafria Gigante"] = {
171635,
},
["Grande Cinzatusco"] = {
171636,
},
["Petradente Treinado"] = {
171637,
},
["Espojarrio Treinado"] = {
171638,
},
["Cosmético - Pássaro Morto"] = {
171639,
},
["Feitiço de vitória aura 50"] = {
171643,
},
["Feitiço de vitória aura 25"] = {
171644,
},
["Feitiço de vitória aura 10"] = {
171645,
},
["Fonte de Poder"] = {
171646,
171651,
227054,
227055,
},
["Destroços do Canhão de Ferro"] = {
171650,
},
["Foguetes de Fogo Rápidos"] = {
171654,
171659,
},
["Escolher seguidor: Rangari Chel"] = {
171655,
},
["Escolher seguidor: Aprendiz de Artífice Andren"] = {
171656,
},
["Escolher seguidora: Vindicante Onaala"] = {
171657,
},
["Cheio de Poder"] = {
171660,
},
["Escolher seguidor: abandonar missão"] = {
171661,
178302,
},
["Escolher seguidor: finalizar escolha"] = {
171662,
178301,
},
["Gerar Destroços do Canhão"] = {
171663,
171667,
171670,
},
["Projétil dos Destroços do Canhão de Ferro"] = {
171665,
171668,
171671,
},
["PRINT ALL INCOMING SPELLS"] = {
171687,
},
["Lingote de Vero-aço"] = {
171690,
171718,
},
["Elmo Abrasador"] = {
171691,
},
["Peitoral Abrasador"] = {
171692,
},
["Grevas Abrasadoras"] = {
171693,
},
["Machadão Forjado em Aço"] = {
171694,
},
["Sabre Forjado em Aço"] = {
171695,
},
["Adaga Forjada em Aço"] = {
171696,
},
["Martelo Forjado em Aço"] = {
171697,
},
["Escudo Forjado em Aço"] = {
171698,
},
["Triturador de Vero-aço"] = {
171699,
173347,
},
["Brafoneiras de Vero-aço"] = {
171700,
},
["Elmo de Vero-aço"] = {
171701,
},
["Grevas de Vero-aço"] = {
171702,
},
["Manoplas de Vero-aço"] = {
171703,
},
["Peitoral de Vero-aço"] = {
171704,
},
["Guarda-braços de Vero-aço"] = {
171705,
},
["Botas de Vero-aço"] = {
171706,
},
["Cinta de Vero-aço"] = {
171707,
},
["Essência de Vero-aço"] = {
171708,
},
["Aprimorador de Essência Maior"] = {
171709,
},
["Essência Forjada em Aço"] = {
171710,
},
["Essência Forjada em Aço Maior"] = {
171711,
},
["Explosão da Granada"] = {
171719,
},
["Ascendência Demoníaca"] = {
171721,
},
["Varinha da Neutralização"] = {
171722,
},
["Varinha de Roubar Mana"] = {
171723,
173001,
},
["Zone Aura - Test Aura"] = {
171724,
},
["Varinha de Escudo de Raios"] = {
171725,
},
["Torre Apexis - Feitiço de saída"] = {
171726,
},
["Enviar ping para Pilar Primário"] = {
171729,
},
["Enviar ping para Pilar Secundário"] = {
171730,
},
["Enviar ping para Pilar Terciário"] = {
171731,
},
["Evocar Ahm"] = {
171734,
},
["Jogar Treco"] = {
171739,
},
["Isca de Anzol de Nat"] = {
171740,
},
["Cancelar Aura da Isca de Anzol"] = {
171741,
},
["Seguidor: Nat Pagle"] = {
171742,
},
["Toxina Virulenta"] = {
171747,
},
["Visual de Espírito Perdido"] = {
171748,
},
["Estilhaçar Pedranegra"] = {
171749,
},
["Realimentação de Pedranegra"] = {
171750,
},
["Estilhaço de Ódio"] = {
171751,
171762,
171763,
},
["Ritual do Caos"] = {
171754,
171755,
171757,
274215,
287788,
305578,
309697,
312336,
313258,
316814,
318286,
318479,
318480,
422265,
458180,
1214717,
1214720,
1227312,
1227313,
1227314,
1227315,
1258682,
1258683,
1258684,
1261650,
},
["Cervejante Maltado"] = {
171758,
},
["Grelha para Linguiça Vapornalha"] = {
171760,
},
["Estandarte da CervaFest"] = {
171761,
},
["[DND] Seal"] = {
171765,
},
["Estado voador verificar aura"] = {
171766,
},
["Lendo"] = {
171767,
172524,
172694,
180437,
188192,
188872,
215272,
215278,
215298,
228937,
243876,
243878,
245653,
310659,
312393,
317901,
343890,
352486,
353824,
354222,
356203,
356208,
356214,
356215,
356216,
356258,
356373,
356615,
359657,
359658,
359706,
366983,
371883,
376362,
377712,
383901,
383902,
383903,
383904,
383905,
383906,
383907,
383908,
383909,
383910,
383911,
389743,
395613,
396727,
426210,
427693,
450934,
450935,
450936,
450937,
450938,
450940,
450942,
450943,
450944,
450945,
450947,
470494,
1228282,
1254495,
1255692,
1259300,
1259301,
1259302,
1259303,
1259305,
1259306,
1259307,
1259308,
1259309,
1259310,
1259313,
1303861,
},
["Encantamento de Proteção"] = {
171768,
171781,
399666,
},
["Juntar-se ao Ritual"] = {
171770,
},
["Canhão de Blixthraz"] = {
171772,
},
["Almofada de Abacaxi"] = {
171775,
},
["Almofada Felpuda Verde"] = {
171776,
},
["Verificador de patamar de Rugidan"] = {
171778,
},
["Almofada de Zevra"] = {
171779,
},
["Almofada Safári"] = {
171780,
},
["Controle do Retalhador Bate-bate"] = {
171782,
},
["Encantamento da Supremacia"] = {
171783,
},
["Projeção Armazenada"] = {
171785,
},
["Arroto Venenoso"] = {
171786,
171790,
171904,
174990,
174992,
},
["Encantamento da Rapidez"] = {
171787,
337275,
337278,
382293,
382294,
},
["Atordoamento da Projeção Armazenada"] = {
171789,
},
["Provação Visibilidade 01"] = {
171797,
},
["Provação Visibilidade 02"] = {
171798,
},
["Provação Visibilidade 03"] = {
171800,
},
["Provação Visibilidade 04"] = {
171801,
},
["Provação Visibilidade 05"] = {
171802,
},
["Glifo do Sol"] = {
171803,
182158,
},
["Positivo"] = {
171804,
},
["Fera-do-rio Safira"] = {
171824,
},
["Espojarrio Pelemusgo"] = {
171825,
},
["Fera-do-rio Lamacosta"] = {
171826,
},
["Infernal do Fogo do Inferno"] = {
171827,
},
["Falcão-agulha Solar"] = {
171828,
},
["Disparador Crinassombra"] = {
171829,
},
["Pé-de-brisa Ligeiro"] = {
171830,
},
["Peleprata Treinado"] = {
171831,
},
["Garanhão Pé-de-brisa"] = {
171832,
},
["Comespinhos Pálido"] = {
171833,
},
["Carneiro de Guerra Tresvario"] = {
171834,
},
["Raptor de Guerra Tresvario"] = {
171835,
},
["Garn Gorjaço"] = {
171836,
},
["Presabrava do Brado Guerreiro"] = {
171837,
},
["Lobo do Gelo Armadurado"] = {
171838,
},
["Lobo da Guerra Ladoférreo"] = {
171839,
},
["Infernal Chama Fria"] = {
171840,
},
["Rosnador Treinado"] = {
171841,
},
["Lobo do Gelo Veloz"] = {
171842,
},
["Lobo Atroz Cinzento"] = {
171843,
},
["Lobo Atroz Pelosujo"] = {
171844,
},
["Rodas Mortais do Senhor da Guerra"] = {
171845,
},
["Laminerrante do Campeão"] = {
171846,
},
["Corcel Crinagris"] = {
171847,
},
["Yeti de Guerra do Desafiante"] = {
171848,
},
["Gronnídeo Courosol"] = {
171849,
},
["Predador de Llothien"] = {
171850,
},
["Garn Uivo Noturno"] = {
171851,
},
["Reagrupar!"] = {
171853,
171855,
177847,
177848,
},
["Visual do Verbomônio"] = {
171854,
},
["Seta Pungente"] = {
171859,
},
["Destruindo Suprimentos"] = {
171860,
},
["Intromissão"] = {
171864,
},
["Espinhos Agarradiços"] = {
171873,
263891,
},
["Servomecanismo de Pulo"] = {
171874,
171875,
},
["Criar Carregamento - Ferraria - Missão de Introdução"] = {
171885,
173056,
},
["Cura Maculada"] = {
171886,
},
["Forçar LOD baixo"] = {
171887,
},
["Batida Solar"] = {
171889,
},
["O Sol"] = {
171891,
},
["Rede Estraçalhadora"] = {
171892,
},
["Crédito de abate de Canhãozão de Fogofrio"] = {
171895,
},
["Evocar Nisha - Voo até a Fissura da Fúria"] = {
171896,
171898,
},
["Criar Guarnição"] = {
171903,
171910,
171976,
171977,
309391,
316229,
322277,
},
["Aprimorar Guarnição"] = {
171905,
171913,
},
["Tocar o Caos"] = {
171907,
},
["Defesas Sombrias"] = {
171908,
},
["Birmanês Amaldiçoado"] = {
171912,
},
["Cacareco, o Extinto"] = {
171915,
},
["Terra, Erga-se!"] = {
171923,
},
["Efeito de Anomalia Temporal"] = {
171925,
},
["Armadilha da Mão Despedaçada"] = {
171927,
171931,
171932,
171994,
},
["Cutelo de Osso"] = {
171928,
},
["Fantasia de \"Pug-saron\""] = {
171930,
},
["Armar"] = {
171934,
},
["Estudar Diagramas"] = {
171936,
171939,
171940,
171954,
171955,
},
["Terminar Construções"] = {
171942,
171944,
172384,
172385,
174881,
174882,
},
["Guarnição - Atacar - Cidadão aterrorizado 1 - Pessoal"] = {
171947,
},
["Criar Carregamento - Ferraria"] = {
171949,
},
["Conduzir Demolidor de Ferro"] = {
171956,
},
["Fantasia Soberba de Lich Rei"] = {
171958,
},
["Criar Carregamento - Ferraria - Carregamento"] = {
171959,
173066,
},
["Evocar Recruta Tristan"] = {
171960,
},
["Cálamo Mágico"] = {
171962,
171980,
171981,
313898,
},
["Conceder Recursos"] = {
171964,
171965,
219962,
},
["Morte de Cristal"] = {
171969,
},
["Conceder Seguidores"] = {
171971,
171972,
171978,
171979,
},
["A Lâmina de Cristal de Torvath"] = {
171973,
},
["Taxi: Shadowmoon Garrison to Ashran Staging Area"] = {
171974,
},
["Grimório de Sinergia"] = {
171975,
},
["Sinergia Demoníaca"] = {
171982,
},
["Desamarrando"] = {
171983,
257837,
413109,
},
["Canalizar Energia Arcana"] = {
171984,
204625,
},
["Consumir Rylak"] = {
171985,
171986,
171988,
},
["Segurar Poção"] = {
171987,
175959,
333186,
1232222,
},
["Doutrinar"] = {
171991,
172013,
},
["Explosão Sangrenta do Ovo de Rylak (Verde, objeto-alvo)"] = {
171995,
},
["Explosão Sangrenta do Ovo de Rylak Grande (Verde, objeto-alvo)"] = {
171996,
},
["Fantasia de Visgo"] = {
172003,
172004,
},
["Seta Pustulosa"] = {
172005,
264971,
},
["Fantasia de Carniçal"] = {
172006,
172008,
},
["Fantasia de Abominação"] = {
172009,
172010,
},
["Consumir Caos"] = {
172011,
},
["Vapor Sufocante"] = {
172014,
172024,
},
["Fantasia de Geist"] = {
172015,
172017,
},
["Efeitos de Geração do Escravizador"] = {
172016,
},
["Veneno de Caudagulha"] = {
172019,
172023,
},
["Fantasia de Aranha"] = {
172020,
172022,
},
["Rosa Exuberante"] = {
172027,
172045,
},
["Segurar Cesta de Pães"] = {
172032,
},
["Disfarce de Goren"] = {
172033,
175832,
183110,
},
["Não cumpriu a missão 34355 Invisibilidade 25"] = {
172036,
},
["Subir na Corda"] = {
172037,
191253,
291202,
},
["Disfarce de Luchador"] = {
172039,
},
["Destruindo Portal"] = {
172041,
184693,
200598,
},
["Espetar Ossos"] = {
172042,
},
["Carregar Lenha"] = {
172044,
317350,
},
["Golpe Final"] = {
172046,
318102,
328927,
1259096,
},
["Fantasma Roxo"] = {
172047,
172048,
},
["Sol del Santo"] = {
172049,
172050,
},
["Demônio da Noite"] = {
172051,
172052,
},
["Coruja da Neve"] = {
172053,
172054,
},
["Não cumpriu a missão 34355 Ver invisibilidade 25"] = {
172055,
},
["Soco Rápido"] = {
172057,
172614,
},
["Saraivada de Raios de Pedra"] = {
172058,
},
["Evocar Ossos Reanimados"] = {
172059,
},
["Carregar Espada Quebrada"] = {
172063,
},
["Evocar Emboscador de Ferro"] = {
172064,
172065,
},
["Veneno Irradiante"] = {
172066,
172069,
},
["Carregar Espada Aquecida"] = {
172067,
},
["Perceptor Amórfico"] = {
172068,
172709,
172945,
173250,
178901,
},
["Carregar Espada Nova"] = {
172072,
},
["Tora Meteórica"] = {
172073,
172110,
},
["Cano de Atirar Bum!"] = {
172074,
172075,
},
["Cumpriu a missão 34355 Invisibilidade 26"] = {
172076,
},
["Estouro Cristalino"] = {
172077,
172108,
172109,
339693,
},
["Evocar Aparição de Beladona"] = {
172079,
},
["Cumpriu a missão 34355 Ver invisibilidade 26"] = {
172080,
},
["Pensamentos Emprestados"] = {
172084,
},
["Pensamentos Guardados"] = {
172089,
},
["Bolha de Realidade"] = {
172090,
},
["Cancelar Aura 172076"] = {
172091,
},
["Reproduzir introdução da missão"] = {
172095,
},
["Picareta de Mineração do Peão"] = {
172100,
},
["Ativar Ziri'ak"] = {
172102,
},
["Avançar Cenário"] = {
172103,
},
["Toque Gentil do Sangreflor"] = {
172107,
},
["Saraivada de Mana"] = {
172111,
172112,
1245611,
1245612,
1245615,
1245618,
},
["Libertar Prisioneiros"] = {
172113,
301534,
301538,
301539,
301540,
301541,
1249239,
},
["Estocada Terrana"] = {
172115,
},
["Reconstituição"] = {
172116,
172126,
1260918,
1260919,
1270273,
1286127,
1286323,
1287420,
1287471,
},
["Incenso Nauseante"] = {
172117,
},
["Apoiar-se na pá"] = {
172121,
},
["Visual de Máscara de Gargaveira"] = {
172123,
},
["Evocar Poste"] = {
172124,
},
["Amarras"] = {
172125,
1234576,
1234577,
1234578,
},
["Estão me Atacando!"] = {
172134,
},
["Pacto Distorcido pela Noite"] = {
172138,
},
["Shivarra"] = {
172143,
172144,
242811,
},
["Portal do Caos Instável"] = {
172152,
},
["Reproduzir primeira pista"] = {
172154,
},
["Reproduzir segunda pista"] = {
172155,
},
["Os amigos em um raio de 10 m saúdam"] = {
172156,
},
["Visual Fantasma Perdido no Tempo"] = {
172157,
},
["Despertar dos Mortos"] = {
172158,
172436,
172437,
178433,
178434,
266167,
266176,
},
["Energia Atrofiante"] = {
172159,
},
["Fragmentos do Caos"] = {
172161,
172162,
175175,
175176,
176875,
287637,
287656,
287658,
287660,
320412,
371834,
387386,
387387,
387390,
},
["Carga Extra"] = {
172175,
},
["Carga Extraída"] = {
172177,
174408,
},
["Justaposição Temporal - Abandono"] = {
172180,
},
["Aquabola"] = {
172182,
},
["Uma especialidade de Nakada"] = {
172183,
},
["Cobaia"] = {
172184,
},
["Alijar"] = {
172192,
172195,
},
["Ajudando..."] = {
172258,
},
["Olho de Anzu"] = {
172318,
172665,
172668,
179202,
181492,
181496,
185128,
},
["Serafim"] = {
172320,
172321,
},
["Míssil Rastreador de Rylak"] = {
172324,
179948,
},
["Botani Natureza Canalização Cosmética"] = {
172325,
},
["Conduzir Rylakinator Ondanegra 3000"] = {
172326,
},
["Definir você para fase normal"] = {
172329,
},
["Criar Explosão"] = {
172331,
},
["Seguidor: Almôndega"] = {
172335,
232004,
330698,
},
["Ventos Furiosos"] = {
172336,
172337,
184920,
221202,
221204,
228887,
},
["Controlar Realidade"] = {
172338,
172339,
},
["Conduzir Controles do Canhão"] = {
172340,
},
["Chamar Ventos Furiosos"] = {
172341,
},
["Conduzir Torreta de Ferro"] = {
172342,
},
["Reproduzir terceira pista"] = {
172344,
},
["Esterilizar"] = {
172345,
172346,
208499,
208500,
208501,
208506,
211615,
211617,
214582,
214583,
218247,
},
["Conduzir Estrela de Ferro"] = {
172348,
},
["Lançar Estrela de Ferro"] = {
172349,
},
["Uma escolha a fazer: Rastreador de evento de missão da Oficina completo - Horda 02"] = {
172353,
},
["Uma escolha a fazer: Rastreador de evento de missão da Oficina completo - Aliança 02"] = {
172354,
},
["Animar Ossos Velhos"] = {
172355,
},
["Uma escolha a fazer: Rastreador de evento de missão dos Estábulos completo - Aliança 02"] = {
172356,
},
["Uma escolha a fazer: Rastreador de evento de missão dos Estábulos completo - Horda 02"] = {
172358,
},
["Pisada Poeirenta"] = {
172362,
},
["Reproduzir quarta pista"] = {
172363,
},
["Gorgrond - Barreira do Tesouro da Arena - Abrir método e validar"] = {
172364,
},
["Talho Serrilhado"] = {
172366,
218506,
270463,
450176,
451246,
},
["Chamado da Mãe Corvo - Completar evento"] = {
172367,
},
["Antipeçonha da Guarda Negra"] = {
172368,
172541,
},
["Abandonar \"Chamado da Mãe Corvo\""] = {
172369,
},
["Direto para a Cadeia!"] = {
172370,
172372,
},
["Arrebentar Tendão"] = {
172374,
},
["Chamado da Mãe Corvo - Evocar"] = {
172375,
},
["Óleo de Amonita de Fogo"] = {
172376,
172542,
},
["Vapores Sufocantes"] = {
172379,
172382,
387582,
387584,
387589,
443850,
443851,
443852,
},
["Evocar SH-33p"] = {
172381,
},
["Test Poison"] = {
172389,
},
["Jorro de Veneno"] = {
172390,
1283385,
},
["Seguidor: Abu'gar"] = {
172392,
},
["Carregando Munição"] = {
172396,
172469,
172581,
462521,
},
["Manual: Sumir"] = {
172399,
},
["Largar a Munição"] = {
172407,
},
["Estado do Caos Sombrio"] = {
172408,
413720,
},
["Enviar ping para Cavalgante"] = {
172409,
},
["Test Disease"] = {
172410,
},
["Cristal Devastador"] = {
172411,
},
["Imbuído em Caos"] = {
172412,
220335,
420876,
1227471,
1233734,
1255429,
1261356,
},
["Armar Tenda"] = {
172413,
172501,
172502,
172503,
172504,
172505,
172507,
172508,
172509,
172510,
172511,
172512,
172513,
172514,
172515,
172516,
172517,
172518,
172519,
172520,
172521,
172522,
172523,
},
["Tornado Bravo"] = {
172415,
},
["Tocado pelo Caos: Tornado Bravo"] = {
172416,
},
["Test Effect - Poison"] = {
172418,
},
["Caos Destruidor"] = {
172421,
188267,
189210,
244789,
244906,
303926,
448403,
448405,
1263529,
1263530,
1263531,
1263534,
},
["Efeito de introdução 1"] = {
172422,
},
["Forçar envio de evento 1.0"] = {
172423,
},
["Rastreador de aura de bem disposto"] = {
172424,
},
["Bem disposto"] = {
172425,
222116,
},
["Impacto Desorientador"] = {
172426,
},
["Taxi: Frostfire Garrison to Ashran Staging Area, Ashran"] = {
172428,
},
["Tocado pelo Caos: Impacto Desorientador"] = {
172429,
},
["Efeito de introdução 2"] = {
172430,
},
["Forçar envio de evento 2.0"] = {
172431,
},
["Taxi: Shadowmoon Garrison to Bloodmaul Slag Mines, Frostfire Ridge"] = {
172432,
},
["Forçar envio de evento 3"] = {
172433,
},
["Efeito de introdução 3"] = {
172434,
},
["Test Magic Debuff"] = {
172435,
},
["Efeito de introdução 4"] = {
172439,
},
["Forçar envio de evento 4"] = {
172440,
},
["Efeito de introdução 5"] = {
172441,
},
["Forçar envio de evento 5"] = {
172442,
},
["Efeito de introdução 6"] = {
172443,
},
["Forçar envio de evento 6"] = {
172444,
},
["Ovo de Serpe Gélida"] = {
172445,
},
["Visual da Tenda"] = {
172446,
172462,
172463,
172464,
172465,
172467,
172468,
172470,
172471,
172472,
172473,
172476,
172478,
172480,
172484,
172487,
172488,
172489,
172490,
172491,
172492,
172493,
172494,
},
["Test Magic Debuff - Enemy"] = {
172447,
},
["Canalização Gélida do Rachador Vil"] = {
172448,
},
["Uivo Fantasmagórico"] = {
172449,
172451,
172453,
174555,
},
["Pisão Trovejante"] = {
172454,
},
["Canalização Ígnea do Rachador Vil"] = {
172455,
},
["Giro do Caos Cosmético"] = {
172456,
},
["Mod Aura Vision – Quest Zone-Specific 1"] = {
172458,
},
["Guardião do Ninho Ancestral"] = {
172460,
172632,
},
["Reshad rastreando"] = {
172461,
},
["Presa de Lobo do Gelo Ancestral"] = {
172466,
},
["Teleporte para a Biblioteca"] = {
172475,
},
["Reshad inicia ébano"] = {
172481,
},
["Seguidor: Croman"] = {
172483,
345915,
345962,
},
["Queimar o Manual de Treinamento"] = {
172496,
},
["Consegue ver a Forma Verdadeira de Kairoz"] = {
172506,
},
["Carneiroxplosão"] = {
172525,
},
["Gatilho Geral 55"] = {
172530,
},
["Largar o Manual"] = {
172531,
172532,
},
["Forçar gatilho geral 55"] = {
172533,
},
["Bandagem Antisséptica"] = {
172539,
},
["Pergaminho de Reabastecimento"] = {
172548,
},
["Aura do Controlador de Aparecimento de Nat Pagle"] = {
172552,
},
["Fúria do Rei-gadanho"] = {
172553,
},
["Segurar Gatinho"] = {
172554,
},
["Trupica, mas não cai!"] = {
172566,
},
["Cancelar Aura do Controlador de Aparecimento de Nat Pagle"] = {
172569,
},
["Trufa Fantasma"] = {
172571,
},
["Giro Aprisionador"] = {
172576,
172577,
172578,
172579,
},
["Goren Escavador Figurante"] = {
172580,
},
["Timer de Galinha"] = {
172584,
},
["Segurar Elekk de Pelúcia"] = {
172587,
},
["Evocar Recruta Bate Cascos"] = {
172590,
},
["Revés Forte"] = {
172602,
172615,
},
["Toque Fundidor"] = {
172607,
},
["Infestação Subversiva"] = {
172609,
},
["Gotículas Pegajosas"] = {
172612,
},
["Ventania Perturbadora"] = {
172613,
},
["Gerar Mocinhos"] = {
172617,
},
["Chama Implacável"] = {
172618,
175854,
},
["Seta Trespassadeira"] = {
172619,
179362,
},
["Rastreador de Conquista Luta-livre"] = {
172621,
185307,
},
["Chuva Torrencial"] = {
172622,
},
["Garrafa de Gordura"] = {
172625,
},
["Louvada seja a Luz"] = {
172626,
173487,
},
["Barreira Divina"] = {
172627,
},
["Frasco de Gordura"] = {
172628,
172629,
172649,
},
["Nocauteado."] = {
172631,
227567,
},
["Vale dos Sethekk: Evocar Guardião Kurekk"] = {
172633,
},
["Vale dos Sethekk: Guardião Kurekk"] = {
172634,
},
["Espinho Serrilhado"] = {
172635,
},
["Gordura Escorregadia"] = {
172636,
},
["Estado de Verificação de Eixo do Ponto de Amarra"] = {
172637,
},
["Hálito Tóxico"] = {
172640,
177909,
276315,
298502,
315980,
1306668,
1306669,
},
["Varinha da Morte"] = {
172641,
},
["Test Duration Reduction"] = {
172642,
},
["Magnetita do Arqueólogo Draenoriano"] = {
172644,
},
["Mapa do Arqueólogo Draenoriano"] = {
172645,
},
["Esporos Peculiares"] = {
172652,
},
["Fio Serrilhado"] = {
172657,
192315,
298739,
298756,
313673,
344311,
344312,
},
["Iniciar Diálogo de Introdução"] = {
172658,
},
["Guarnição - Atacar - Pré geração de ogro"] = {
172663,
},
["Canalização Vil do Rachador Vil"] = {
172664,
},
["Toque Chocante"] = {
172667,
386722,
},
["Guarnição - Atacar - Aparecimento de ogro"] = {
172671,
},
["Acessar Artefato"] = {
172674,
},
["Iniciar Conversa Pós-trash"] = {
172686,
},
["Salto Assolador"] = {
172689,
},
["Investida Desenfreada"] = {
172690,
172692,
},
["Refletor de Fogofrio"] = {
172693,
},
["Tubarão Terrestre"] = {
172695,
},
["Guardião Kurakk: Controlador das Colunas de Ninhos"] = {
172699,
},
["Isca Pega-tudo do Nat"] = {
172700,
},
["Gatilho Geral 2 (Alvejar a si e às evocações)"] = {
172701,
177406,
},
["Tacar Martelo"] = {
172703,
},
["Conservação de Poder"] = {
172707,
},
["Annul"] = {
172716,
},
["Rocha Desmoronadiça"] = {
172721,
},
["Golpe de Pedra"] = {
172722,
},
["Chamado da Grande Mãe"] = {
172729,
172730,
172731,
},
["Seguidora: Magali Xique-xique"] = {
172735,
},
["Vingança Primeva"] = {
172738,
172739,
172740,
},
["Decepador"] = {
172744,
172754,
},
["\"Que comece a caçada\" - Pré-carregamento de fase pessoal"] = {
172745,
},
["Seta do Escudo Divino"] = {
172755,
},
["Pepe"] = {
172762,
179795,
181943,
188244,
188245,
188246,
188247,
192473,
221341,
241731,
242014,
275094,
275443,
303586,
316936,
433945,
433973,
433977,
438544,
},
["Projétil Incendiário"] = {
172771,
176281,
176902,
},
["Arrebentar o Chão"] = {
172774,
258199,
314524,
314530,
314540,
314546,
336127,
343125,
343131,
343132,
343134,
343137,
374427,
374428,
374429,
397338,
399065,
465828,
1270860,
},
["Aranhas-gongo"] = {
172776,
},
["Estilhaços de Sangue"] = {
172788,
},
["Canalização Primeva"] = {
172789,
},
["Preencher Medidor de Poder do Ritual"] = {
172790,
},
["Medidor Poder do Ritual"] = {
172791,
},
["Aura de Consequência - Gatilho de aplausos"] = {
172792,
},
["Canalizando no Chefe"] = {
172793,
},
["Guarnição - Atacar - Luz Ambiente - Horda de Ferro"] = {
172794,
},
["Guarnição - Atacar - Luz Ambiente - Concílio das Sombras"] = {
172796,
},
["Guarnição - Atacar - Luz Ambiente - Lua Negra"] = {
172797,
},
["Guardião Kurakk: Gatilho de aceitamento de missão"] = {
172798,
},
["Projéteis Incendiários"] = {
172802,
},
["Cosmetic Green Fire - JSB"] = {
172804,
},
["Transformar em Estátua"] = {
172805,
179469,
180514,
},
["Atacar guarnição - Missão de nível máximo"] = {
172806,
},
["Seguidor: Glirin"] = {
172808,
},
["Acender Fogueira"] = {
172809,
372795,
},
["Aura de Resfriamento"] = {
172811,
},
["Linha de Chegada"] = {
172820,
347830,
1285729,
},
["Velocidade Desmedida"] = {
172822,
},
["Explosão de Teias"] = {
172827,
172828,
172832,
172850,
372124,
372129,
385083,
450597,
453110,
453114,
458087,
},
["Operar Lançador da Tropa"] = {
172831,
},
["Criar Carregamento - Alquimia - Missão de Introdução"] = {
172833,
173063,
},
["Criar Carregamento - Encantamento - Missão de Introdução"] = {
172834,
173064,
},
["Criar Carregamento - Engenharia - Missão de Introdução"] = {
172835,
173062,
},
["Criar Carregamento - Escrivania - Missão de Introdução"] = {
172836,
173060,
},
["Criar Carregamento - Joalheria - Missão de Introdução"] = {
172837,
173059,
},
["Criar Carregamento - Couraria - Missão de Introdução"] = {
172838,
173058,
},
["Criar Carregamento - Alfaiataria - Missão de Introdução"] = {
172839,
173057,
},
["Criar Carregamento - Alquimia - Carregamento"] = {
172840,
173067,
},
["Criar Carregamento - Encantamento - Carregamento"] = {
172841,
173065,
},
["Criar Carregamento - Engenharia - Carregamento"] = {
172842,
173072,
},
["Criar Carregamento - Escrivania - Carregamento"] = {
172843,
173071,
},
["Criar Carregamento - Joalheria - Carregamento"] = {
172844,
173070,
},
["Criar Carregamento - Couraria - Carregamento"] = {
172845,
173069,
},
["Criar Carregamento - Alfaiataria - Carregamento"] = {
172846,
173068,
},
["Energia Azul"] = {
172848,
},
["\"O mais velho\" - Pré-carregamento de fase pessoal"] = {
172849,
},
["Criar Carregamento - Alquimia"] = {
172853,
},
["Criar Carregamento - Encantamento"] = {
172854,
},
["Criar Carregamento - Engenharia"] = {
172855,
},
["Criar Carregamento - Escrivania"] = {
172856,
},
["Criar Carregamento - Joalheria"] = {
172857,
},
["Criar Carregamento - Couraria"] = {
172858,
},
["Criar Carregamento - Alfaiataria"] = {
172859,
},
["Efeito de evocação de arca"] = {
172861,
172934,
},
["Artefato Primevo"] = {
172862,
172875,
173905,
},
["Galpão de Munição"] = {
172863,
172867,
},
["Alívio da Fogueira"] = {
172868,
},
["Talho Agressivo"] = {
172885,
172889,
1258449,
1258450,
1258451,
},
["Seguidor: Espírito de Ohrra Ossudo"] = {
172894,
},
["Expelir Magia: Vil"] = {
172895,
172915,
172917,
},
["Lançar Sinalizador Periodicamente"] = {
172896,
},
["Evocar PNJs"] = {
172900,
172927,
},
["Enxame de Aranitas"] = {
172902,
172905,
},
["Visual de Gancho de Escalada"] = {
172909,
},
["Infestação de Aracnídeos"] = {
172913,
},
["Estouro Infestado"] = {
172914,
309403,
},
["Seguidor: Rangari Erdanii"] = {
172916,
},
["Choque de Barreira Elemental"] = {
172918,
},
["Evocar Gasganete"] = {
172926,
296876,
297516,
299856,
},
["Relíquia de Rukhmar"] = {
172929,
},
["Adicionar Incenso - Primeiro"] = {
172930,
},
["Desativando Pórtico"] = {
172931,
172937,
173802,
173810,
173814,
173818,
190371,
},
["Canal do Espírito"] = {
172932,
},
["Evocar Rangari Erdanii"] = {
172933,
},
["Canalização de Pilarco (Revitalizar Crescimento)"] = {
172936,
},
["Visual teste de encantamento Le Craft"] = {
172938,
},
["Rugido do Quebra-mundos"] = {
172942,
},
["Inspiração Brutal"] = {
172943,
},
["Detonar Granada de Ferro"] = {
172944,
},
["Você quer um folheto?"] = {
172946,
},
["Arremessar Quebra-portões"] = {
172952,
172953,
172961,
},
["Adicionar Água Benta - Primeiro"] = {
172954,
},
["Rastreador de Frasco"] = {
172956,
},
["Tire Tudo Deles"] = {
172957,
},
["Rastreador Frutas"] = {
172958,
},
["Rastreador de Gemas"] = {
172959,
},
["Cria Rastreador"] = {
172960,
},
["Quebra-portões"] = {
172963,
},
["Adicionar Penas - Primeiro"] = {
172985,
},
["Visual de teste de feitiço [Interno]"] = {
172988,
},
["Adicionar Pergaminho - Primeiro"] = {
172991,
},
["Tiro de Rifle com Gambiarra"] = {
172992,
},
["Impacto da Arma"] = {
172995,
},
["Tomar a Cerveja"] = {
172996,
},
["Tomo Proibido"] = {
172997,
},
["Lanticorinha"] = {
172998,
},
["Fio de Armadilha"] = {
172999,
173007,
},
["Gatilho geral 50"] = {
173004,
},
["Evocar Albi"] = {
173012,
173013,
},
["Canalização de Ritual do Zelote"] = {
173019,
},
["Evocar Zelote 1"] = {
173030,
},
["Evocar Zelote 2"] = {
173031,
},
["Descarga Eletrostática"] = {
173033,
173034,
283808,
},
["Evocar Zelote 3"] = {
173036,
},
["Arrebentado"] = {
173037,
213050,
294645,
428887,
1241844,
},
["Evocar Zelote 4"] = {
173038,
},
["Roben - Mestre-cuca de Campo - Diálogo"] = {
173041,
},
["Marcador de Solo"] = {
173048,
173073,
},
["Vinha Enroscadeira"] = {
173050,
},
["Inalando Incenso"] = {
173053,
},
["Cajado Trovejante e Vórtice"] = {
173074,
},
["Redemoinho de Correntes"] = {
173075,
173105,
173108,
},
["Presença do Campeão"] = {
173091,
177188,
},
["Essência Duradoura de Aegwynn"] = {
173101,
},
["Abelhas! ABELHAS! ABEEELHAAAS!"] = {
173102,
},
["Evocar Alfa do Caos"] = {
173119,
},
["AUGH"] = {
173125,
},
["Tremores Estrondosos"] = {
173128,
173130,
278709,
279522,
279523,
279553,
279556,
},
["Teleporte da Coruja"] = {
173136,
},
["Esporos Fúngicos"] = {
173137,
173139,
},
["Germinar"] = {
173138,
173146,
173152,
210866,
210971,
210974,
212174,
212175,
388796,
388797,
388798,
388799,
419697,
419710,
419724,
419732,
419759,
419797,
419803,
419863,
419894,
419895,
1256732,
1256734,
1256739,
1256741,
1256743,
1256750,
1256751,
1256753,
1256754,
1256759,
},
["Teleportar para Ashran - Aliança"] = {
173140,
},
["Sethe: Aceitar Missão"] = {
173141,
},
["Teleportar para Ashran - Horda"] = {
173143,
176802,
},
["Gavinhas Rejuvenescedoras"] = {
173159,
},
["Efeito do Portal: Talador"] = {
173162,
},
["Portal: Talador"] = {
173163,
},
["Jantar de Ancião Elodor - Diálogo"] = {
173171,
},
["Detonação de Vapor"] = {
173172,
},
["Mordida da Chama Dupla"] = {
173174,
222049,
},
["Impacto Elemental: Aceleração"] = {
173183,
},
["Impacto Elemental: Maestria"] = {
173184,
},
["Seguidor: Benjamim Giba"] = {
173193,
},
["Estado de Zíngara Vermelha"] = {
173194,
},
["Evocar Benjamim Giba"] = {
173199,
},
["Resgatar Cidadão"] = {
173200,
},
["Figuras Flamejantes"] = {
173217,
173218,
173219,
},
["Protótipo de Arma"] = {
173223,
173224,
},
["Visual de Protótipo de Arma"] = {
173225,
},
["Cristal da Lâmina Ardente"] = {
173226,
},
["Taxi: Shadowmoon Garrison to Pinchwhistle Gearworks, Spires"] = {
173227,
},
["Unhas Afiadas"] = {
173230,
},
["Cutilada Brutal"] = {
173237,
174491,
},
["Raiva de Batalha de Ferro"] = {
173238,
},
["Golpe Funesto"] = {
173240,
221139,
339975,
},
["Evocar Perceptor Amórfico"] = {
173242,
},
["Arrebenta, arrebenta!"] = {
173243,
},
["Pústulas Arrebentadiça"] = {
173247,
},
["Crédito de abate somente para jogador"] = {
173248,
324926,
344507,
344510,
},
["Pústulas Arrebentadiças"] = {
173249,
173252,
},
["Taxi: Frostfire Garrison to Pinchwhistle Gearworks, Spires"] = {
173251,
},
["Convocar Espíritos"] = {
173254,
173255,
323764,
337433,
391528,
440335,
},
["Corporalidade Fugaz"] = {
173256,
},
["Comando Profano"] = {
173257,
316941,
},
["Caminho do Táxi para Ashran"] = {
173259,
},
["Escudo Escudotrônico"] = {
173260,
173309,
},
["Desconcertar"] = {
173261,
},
["Destino do Bosque"] = {
173262,
173263,
173298,
},
["Pah!"] = {
173265,
},
["Mecamíssil"] = {
173266,
173308,
},
["Uivo de Gelar os Ossos"] = {
173267,
207865,
},
["Teleportar para Ashran"] = {
173268,
176807,
176809,
},
["Corte Devastador"] = {
173269,
173270,
173271,
214430,
},
["Fragmento de Espinha"] = {
173275,
173276,
173277,
173278,
},
["Descarga Volátil"] = {
173280,
267156,
277511,
450731,
},
["Evocar Lodo Volátil"] = {
173282,
},
["Energia Holográfica"] = {
173283,
},
["Poeira Infestada de Esporos"] = {
173284,
},
["Furacórdio do Rosarães (DND)"] = {
173286,
},
["Furacórdio do Rosarães"] = {
173287,
173288,
173289,
},
["Ser Senciente Metamorfoseado"] = {
173305,
},
["Ajuste de Contas"] = {
173313,
175366,
211348,
247676,
247677,
279448,
284449,
343724,
392885,
},
["Marca do Olho Sangrento"] = {
173321,
173322,
173323,
},
["Estrepes Serrilhados"] = {
173324,
173325,
173336,
1272285,
1272289,
1272299,
1272346,
1289621,
},
["Artilharia"] = {
173327,
173332,
173334,
182093,
182094,
182095,
182108,
182280,
182328,
186539,
191455,
},
["Colocar Comida Conjurada"] = {
173333,
},
["Solo Carregado"] = {
173341,
173344,
258231,
258234,
368476,
368715,
},
["Cria Tributo ao Conquistador"] = {
173348,
},
["Estouro Atropelador"] = {
173350,
173351,
173352,
173384,
},
["Remoldador de Vero-aço"] = {
173353,
173355,
},
["Bomba de Gelo"] = {
173357,
201960,
201961,
201986,
201989,
201993,
201994,
214584,
},
["Ogro Assustador"] = {
173359,
},
["Ping de Pancada Aérea"] = {
173361,
},
["Guarnição - Acrescentar Ícone de Vinheta - Inimigo Invasor "] = {
173364,
},
["Frio Feito Pedra"] = {
173365,
175397,
},
["Preparar Desarmado"] = {
173366,
},
["Brinquedo do Ajudante - Pegar Bolinha - Bola apanhada (Patinho de Borracha)"] = {
173369,
},
["Brinquedo do Ajudante - Pegar Bolinha (Patinho de Borracha) - Gatilho para mudar ação"] = {
173371,
},
["Cerveja Energizante"] = {
173377,
422031,
},
["Resplendor Sagrado"] = {
173379,
215433,
349923,
349929,
424431,
424432,
1259212,
},
["Botani Água Canalização Cosmética"] = {
173380,
},
["Sethe: Missão Cumprida"] = {
173381,
},
["Encerrar diálogo figurante bunny"] = {
173382,
},
["Brinquedo do Ajudante - Pegar Bolinha - Bola apanhada (Bola de futebol americano)"] = {
173385,
},
["Brinquedo do Ajudante - Pegar Bolinha (Bola de Futebol Americano) - Gatilho para mudar ação"] = {
173387,
},
["Iniciar P2"] = {
173389,
},
["Poder de Kairoz"] = {
173392,
},
["Sethe: Missão Cumprida 02"] = {
173393,
},
["Gatilho Geral 3 (Alvejar a si e às evocações)"] = {
173394,
},
["Brinquedo do Ajudante - Pegar Bolinha (Murloc de Pelúcia) - Gatilho para mudar ação"] = {
173396,
},
["Pet Toy - Fetch Ball - Throw Ball (Murloc Plush)"] = {
173397,
},
["Brinquedo do Ajudante - Pegar Bolinha - Bola apanhada (Murloc de Pelúcia)"] = {
173399,
},
["Atalho de Zangarra"] = {
173402,
},
["Evocar - Hadggar - Aliança - (Após a interação com o telescópio)"] = {
173403,
},
["Feitiço de Teste para Bug"] = {
173405,
},
["Brinquedo do Ajudante - Pegar Bolinha - Bola apanhada (Osso)"] = {
173407,
},
["Brinquedo do Ajudante - Pegar Bolinha (Osso) - Gatilho para mudar ação"] = {
173408,
},
["Enlevo Arcano"] = {
173410,
},
["Scroll Flip [Internal Only]"] = {
173413,
},
["Bola de Futebol Americano Pequena"] = {
173416,
},
["Cria Osso Quebrado"] = {
173417,
173492,
},
["Rejuvenescimento Arcano"] = {
173422,
},
["Segurar Artefato"] = {
173423,
},
["Pus Regurgitado"] = {
173427,
},
["Morte Ardente"] = {
173428,
283333,
290044,
},
["Wall Knockback FX"] = {
173433,
},
["Vai, vai, vai!"] = {
173436,
195355,
220185,
},
["Projétil Implacável"] = {
173442,
},
["Evocar - Hadggar - Horda - (Após a interação com o telescópio)"] = {
173443,
},
["Criar Carregamento - Posto Comercial"] = {
173448,
174292,
174293,
174294,
174295,
174296,
174297,
174298,
174299,
174300,
174301,
175225,
175226,
175227,
175228,
175229,
175230,
175231,
175232,
175233,
175234,
175235,
180787,
180788,
},
["Evocar Tormmok"] = {
173449,
},
["Manter Tormmok"] = {
173450,
},
["Tormmok rastreando missão"] = {
173452,
},
["Infusão Sangrenta"] = {
173453,
},
["Guarnição - Atacar - Concílio das Sombras - Evocar Controlador de Feixe Circular"] = {
173456,
},
["Guarnição - Atacar - Concílio das Sombras - Controlador Círculo de Evocação"] = {
173457,
},
["Guarnição - Atacar - Concílio das Sombras - Círculo de Evocação"] = {
173460,
},
["Standing in the Light [INTERNAL ONLY]"] = {
173462,
},
["Dar Item - Fogueira do Viajor"] = {
173463,
},
["Cancel Light [INTERNAL ONLY]"] = {
173464,
},
["Medidor de Poder de Ritual de Drenagem"] = {
173465,
},
["Dar Crédito de Missão à Capitã Brak"] = {
173466,
},
["Armamento Encantado"] = {
173467,
173472,
},
["Aura de Ritual Completo"] = {
173469,
},
["Presa Ácida"] = {
173471,
},
["Coluna de Luz de Hadggar"] = {
173473,
174131,
174575,
},
["Guarnição - Concílio das Sombras - Gerar Demônio"] = {
173475,
},
["Guarnição - Atacar - Concílio das Sombras - Gerar Aura de Círculo de Evocação"] = {
173476,
},
["Cancelar Coluna de Luz"] = {
173478,
174587,
},
["Fracasso - Krika diz texto errado de tempo esgotado"] = {
173483,
},
["Reduzir Medidor de Poder do Ritual"] = {
173486,
},
["Subir de Nível"] = {
173490,
},
["Ativação do Pórtico Ôgrico"] = {
173493,
173504,
173550,
173554,
173806,
173809,
173811,
173815,
173817,
173819,
173821,
190372,
190375,
},
["Fingir de Morto Permanente (Kit de animação de desabamento)"] = {
173495,
},
["Cirurgião de Ossos"] = {
173496,
},
["Nocaute no Ringue"] = {
173500,
174144,
},
["Ativando Pórtico"] = {
173503,
173553,
173797,
173808,
173816,
173820,
190374,
},
["Guarnição - Atacar - Concílio das Sombras - Evocar Feixe Circular"] = {
173508,
},
["Enfrentado Feitiço (1) - Unidade contra unidade"] = {
173509,
},
["Enfrentado Feitiço (2) - Unidade contra unidade"] = {
173510,
},
["Tempo de Lançamento de Feitiço"] = {
173511,
},
["Espírito Perene"] = {
173519,
},
["Lapela do Comandante da Vigia Branson"] = {
173520,
},
["Apelo Divino"] = {
173521,
415244,
415246,
},
["Target Tracking Aura"] = {
173523,
},
["Evocar Estrela de Ferro"] = {
173524,
173525,
283266,
},
["Vigia da Sombra"] = {
173528,
},
["Copiar lista de ameaças para o veículo"] = {
173531,
},
["Esporo Zangar"] = {
173532,
},
["Defenda Sua Posição"] = {
173534,
332754,
333083,
333085,
333087,
333089,
},
["Defender a Torre"] = {
173541,
},
["Esporo Carmesim"] = {
173542,
},
["Esporo do Charco Sombrio"] = {
173543,
},
["Esporo Marinho"] = {
173544,
},
["Bombardeio de Fogo Vil"] = {
173546,
178633,
},
["Esporo Brilhante"] = {
173547,
},
["Labor Severo"] = {
173548,
},
["Mantenha-se Firme!"] = {
173549,
},
["Chuva de Fogo Vil"] = {
173561,
},
["Alinhamento Celestial"] = {
173562,
194223,
383410,
390381,
395022,
},
["Veneno da Açoitadeira"] = {
173563,
337566,
441510,
},
["Força Controlável"] = {
173567,
},
["Equipar Elmo"] = {
173568,
272088,
},
["Naftalina"] = {
173569,
173570,
173573,
},
["Quebra-crânio"] = {
173577,
269187,
269192,
316609,
},
["Rugido Ribombante"] = {
173585,
},
["Viajar para Geringonças Beliscapito, Agulhas"] = {
173589,
},
["Pó Degenerativo"] = {
173592,
173593,
},
["Ritos dos Sacerdotes da Garra"] = {
173594,
173610,
},
["Essência Vital"] = {
173595,
330523,
330524,
330525,
330682,
},
["Runa Vil"] = {
173596,
173597,
173677,
173680,
173689,
173690,
173691,
173692,
173693,
173695,
173758,
173807,
177978,
180378,
227418,
},
["Selecionando Nêmesis Humano"] = {
173598,
},
["Selecionando Nemesis Enânico"] = {
173599,
},
["Selecionando Nêmesis Gnômico"] = {
173600,
},
["Selecionando Nêmesis Noctiélfico"] = {
173601,
},
["Selecionando Nêmesis Draeneico"] = {
173602,
},
["Selecionando Nêmesis Worgenin"] = {
173603,
},
["Selecionando Nêmesis Pandareno"] = {
173605,
174263,
},
["Evocar Script Mestre"] = {
173606,
},
["Disparo Reluzente"] = {
173607,
173608,
173609,
},
["Chamas Selvagens"] = {
173616,
173618,
173763,
173796,
173799,
173823,
173824,
173827,
400999,
401001,
401254,
401264,
406265,
406272,
1278896,
1278898,
1278901,
1278953,
1278955,
1278956,
1278958,
1278959,
},
["Nêmesis limpo"] = {
173617,
173747,
174213,
},
["Pilar de Pedra"] = {
173619,
173621,
173622,
173744,
173787,
173792,
173840,
173926,
173929,
173931,
173933,
173946,
173972,
175052,
375968,
375990,
375991,
376014,
376015,
},
["Fogo do Nêmesis"] = {
173620,
},
["Lata de Fumaça"] = {
173623,
173645,
},
["Vivianne rastreando missão"] = {
173624,
},
["Aeda Brilhalvo rastreando missão"] = {
173625,
},
["Sacerdote da Garra Ishaal rastreando missão"] = {
173626,
},
["Delvar Punho de Ferro rastreando missão"] = {
173627,
},
["Defensora Illona rastreando missão"] = {
173628,
},
["Evocar Vivianne"] = {
173630,
175951,
},
["Evocar Aeda Brilhalvo"] = {
173631,
175949,
},
["Evocar Sacerdote da Garra Ishaal"] = {
173632,
},
["Evocar Delvar Punho de Ferro"] = {
173633,
175947,
},
["Evocar Defensora Illona"] = {
173634,
175943,
},
["Manter Vivianne"] = {
173635,
175952,
},
["Manter Aeda Brilhalvo"] = {
173636,
175950,
},
["Manter Sacerdote da Garra Ishaal"] = {
173637,
},
["Manter Delvar Punho de Ferro"] = {
173638,
175948,
},
["Manter Defensora Illona"] = {
173639,
175945,
},
["Marca da Sentinela"] = {
173641,
219064,
1253601,
1266960,
},
["Broca"] = {
173643,
429579,
},
["Evocar Coruja Companheira"] = {
173644,
},
["Pórtico Ôgrico - Ativação"] = {
173646,
},
["Tormmok Derrotado"] = {
173649,
173656,
},
["Defensora Illona Derrotada"] = {
173657,
173662,
},
["Delvar Punho de Ferro Derrotado"] = {
173658,
173664,
},
["Sacerdote da Garra Ishaal Derrotado"] = {
173659,
173665,
},
["Aeda Brilhalvo Derrotado"] = {
173660,
173663,
},
["Vivianne Derrotada"] = {
173661,
173666,
},
["Crédito de abate: Peão Sênior II"] = {
173673,
},
["Tocado pelo Arcano"] = {
173679,
},
["Defesa de Karabor - Cena final"] = {
173681,
},
["Crisálida"] = {
173684,
173696,
173715,
173733,
202424,
},
["Laço"] = {
173686,
174070,
248722,
420910,
420912,
420914,
452010,
1218551,
1218555,
},
["Sekara inicia o assassinato de Ralshiara"] = {
173687,
},
["Defesa de Karabor - Cena da comemoração"] = {
173694,
},
["Era cilada! Gatilho de conquista"] = {
173698,
},
["Confirmação de Crédito da Horda"] = {
173699,
},
["Maturando"] = {
173700,
},
["Efeito de Laço muito longe"] = {
173701,
224787,
},
["Arrebentar Laço"] = {
173702,
224788,
},
["Estandarte de Batalha Temível"] = {
173703,
175077,
175087,
176302,
176314,
176316,
},
["Golpe de Esporos"] = {
173711,
273489,
},
["Evocar Cena - Capítulo 09 - Consequência"] = {
173712,
},
["Ilusão: Agilidade"] = {
173716,
},
["Ilusão: Mestre de Batalha"] = {
173717,
},
["Ilusão: Berserk"] = {
173718,
},
["Ilusão: Poder Mágico Maior"] = {
173719,
},
["Ilusão: Cruzado"] = {
173720,
},
["Ilusão: Força Elemental"] = {
173721,
},
["Ilusão: Carrasco"] = {
173722,
217253,
},
["Ilusão: Arma Ígnea"] = {
173723,
},
["Ilusão: Ocultação"] = {
173724,
},
["Ilusão: Soterrador"] = {
173725,
},
["Ilusão: Roubar Vida"] = {
173726,
},
["Ilusão: Mangusto"] = {
173727,
217255,
},
["Ilusão: Envenenado"] = {
173728,
217768,
},
["Ilusão: Torrente de Poder"] = {
173729,
217263,
},
["Ilusão: Surto de Feitiço"] = {
173730,
},
["Ilusão: Acerto"] = {
173731,
},
["Ilusão: Profano"] = {
173732,
},
["Evocar Quincas"] = {
173734,
},
["Cena de limpeza do cliente"] = {
173736,
},
["Resposta de Montaria"] = {
173738,
178824,
178825,
178826,
178827,
178829,
178830,
178831,
178832,
178833,
178834,
178835,
},
["Defesa de Karabor - Diálogo de comemoração"] = {
173739,
},
["Ativar"] = {
173741,
213850,
229575,
229694,
249972,
255679,
267589,
270010,
270054,
298542,
322999,
324713,
326089,
330426,
330427,
330432,
339485,
352830,
363752,
363754,
365986,
365987,
398092,
402701,
402702,
408296,
411401,
411402,
414310,
414311,
414343,
422263,
430331,
434222,
456426,
467383,
467385,
1229425,
1232433,
1240587,
1240588,
1241431,
1247306,
1247307,
1247318,
1247319,
1247320,
1247321,
1249106,
1251282,
1254531,
1254532,
1254537,
1254538,
1254540,
1254541,
1261673,
1261674,
1263994,
1263996,
1264474,
1264475,
1266229,
1266231,
1266235,
1266457,
1266459,
1267151,
1267152,
1269774,
1269776,
1269777,
1269778,
1269779,
1269780,
1269782,
1269783,
1269923,
1269924,
1276940,
1277566,
1277567,
1286596,
1288478,
1299606,
},
["Luz de Rukhmar"] = {
173742,
},
["Stalker Transform (2.0)"] = {
173743,
},
["Crédito de abate de talbuque"] = {
173745,
},
["Superarma"] = {
173748,
},
["Tiro de Seda"] = {
173749,
173750,
},
["Tempesfólia"] = {
173751,
173757,
},
["Visual do Triunfo de K'ara - Disparo"] = {
173752,
},
["Canalizar Caos"] = {
173753,
173754,
1251403,
},
["Summon Aluneth Credit"] = {
173755,
},
["Kill Aluneth Credit"] = {
173765,
},
["Aluneth Scroll Text 01"] = {
173767,
},
["Aluneth Scroll Text 02"] = {
173774,
},
["Aluneth Scroll Text 03"] = {
173775,
},
["Aluneth Scroll Text 04"] = {
173776,
},
["Aluneth Scroll Text 05"] = {
173777,
},
["Evocar Círculo de Evocação - N"] = {
173780,
174801,
},
["Evocar Círculo de Evocação - L"] = {
173781,
174802,
},
["Evocar Círculo de Evocação - S"] = {
173782,
174803,
},
["Evocar Círculo de Evocação - O"] = {
173783,
174804,
},
["Garrison - Attack - Shadow Council - Summon Summoning Circle Parent"] = {
173784,
},
["Arquejo Vil"] = {
173788,
},
["Fúria de Sanketsu"] = {
173794,
173822,
174722,
174727,
},
["Ontogênese Selvagem"] = {
173798,
173801,
173804,
},
["Reinício total de missão do Nêmesis"] = {
173800,
},
["Hálito Pétreo"] = {
173826,
},
["Talho Fulgurante"] = {
173828,
173829,
173830,
384597,
397011,
},
["Munição Congelada"] = {
173833,
205784,
205785,
},
["ROLKOR ESMAGA"] = {
173834,
173835,
},
["Livro de Diagramas da Guarnição"] = {
173838,
},
["Lâmina Ardente"] = {
173839,
173842,
189363,
241095,
313085,
366876,
366890,
},
["Poço das Brumas"] = {
173841,
},
["Maçã"] = {
173844,
},
["Estudar Diagrama da Guarnição de Nível 1"] = {
173845,
},
["Beber Poção de Restauração"] = {
173848,
},
["Teste de Agilidade"] = {
173850,
},
["Queimadura Perene"] = {
173855,
173860,
173863,
209549,
425574,
425575,
},
["Guarnição - Evento - Atacar - Estrutura em chamas - Cosmético baixo, Demoníaco"] = {
173858,
},
["Guarnição - Evento - Atacar - Estrutura em chamas - Cosmético médio, Demoníaco"] = {
173859,
},
["Fúria Desencavada"] = {
173864,
173888,
174066,
174084,
174089,
174105,
},
["Teste de Aceleração"] = {
173865,
},
["Cosméticos da geração de Katsou"] = {
173867,
},
["Diálogo de introdução (Aliado)"] = {
173868,
},
["Duas Presas"] = {
173869,
},
["Saraivada de Fogo"] = {
173870,
173871,
173873,
173874,
},
["Cristal Rúnico: Fogo Vil"] = {
173875,
173904,
173908,
},
["Arremetida Fulgurante"] = {
173884,
173889,
173890,
174259,
174261,
174264,
},
["Diálogo de introdução (Horda)"] = {
173887,
},
["Petrificar Bicho"] = {
173893,
},
["Espírito de Bashiok"] = {
173895,
},
["Visual de Bashiok"] = {
173899,
},
["Orbe de Sangue Volátil"] = {
173900,
451292,
},
["Banho de Sangue Volátil"] = {
173901,
},
["Seta de Sangue Volátil"] = {
173902,
173911,
174045,
},
["Aprimorado"] = {
173907,
214338,
},
["Evocar Diálogo Correto"] = {
173909,
},
["Kit de Cervejaria Ôgrica"] = {
173910,
},
["Sem poder"] = {
173912,
},
["Guarnição - Atacar - Concílio das Sombras - Aparecimento"] = {
173913,
},
["Arrebentalopagus"] = {
173914,
},
["Glorificado"] = {
173916,
320165,
},
["Runa de Terra Tremente"] = {
173917,
},
["Cristal Rúnico: Fogo"] = {
173921,
173923,
173925,
},
["Campo Repulsor"] = {
173922,
},
["Impacto Repulsor"] = {
173927,
},
["Jaula de Garona"] = {
173928,
},
["Crédito do Pórtico"] = {
173932,
},
["Guarnição - Atacar - TUDO - Saia de Verme Carniceiro "] = {
173934,
},
["Visual do Cogumelo de Khaano"] = {
173936,
},
["Reiniciar Pórtico Ôgrico"] = {
173938,
},
["Terra Tremente"] = {
173939,
259598,
263845,
424368,
1218248,
},
["Golpe Bruto"] = {
173942,
173943,
173944,
},
["Sinalizador da Prisão de Garona"] = {
173945,
},
["Cristal Rúnico: Arcano"] = {
173948,
173955,
173957,
173960,
},
["Fantasia de Pirata da Horda de Ferro"] = {
173956,
},
["Criar Coração Humano"] = {
173961,
},
["Transferência de Matéria"] = {
173962,
173963,
},
["Ampola de Veneno Torpe"] = {
173964,
},
["Evocar Murquinho"] = {
173966,
194088,
194089,
299286,
299382,
},
["Nascimento de Fangraal"] = {
173967,
},
["Luz Renovadora"] = {
173969,
},
["Infusão de Chamas!"] = {
173974,
173980,
},
["Leorajh Derrotado"] = {
173976,
173977,
},
["Dádiva de Anzu"] = {
173981,
},
["Chamado da Mãe-loba"] = {
173982,
},
["Lobo Guardião de Nagrand"] = {
173983,
},
["Recuperar Mercadorias Roubadas"] = {
173986,
},
["Leorajh rastreando missão"] = {
173988,
},
["Cristal Rúnico: Almas"] = {
173989,
174005,
174006,
},
["Área de Neutralização"] = {
173990,
},
["Evocar Leorajh"] = {
173993,
},
["Neutralizar"] = {
173994,
174003,
174011,
239544,
339113,
403398,
403399,
403439,
403442,
},
["Manter Leorajh"] = {
173995,
},
["Criar Coração Noctiélfico"] = {
173996,
},
["Criar Coração Enânico"] = {
173997,
},
["Criar Coração Gnômico"] = {
173998,
},
["Criar Coração Draeneico"] = {
173999,
},
["Criar Coração Pandareno"] = {
174000,
174290,
},
["Criar Coração Worgenin"] = {
174002,
},
["Grito do Brado Guerreiro"] = {
174007,
174151,
},
["Adaga Perfurante"] = {
174013,
},
["Poção de Visão Pálida"] = {
174018,
},
["Cristal Rúnico: Nova Arcana"] = {
174019,
},
["Transformar Deslocamento"] = {
174020,
174023,
},
["Traição Ribombante"] = {
174021,
174038,
174076,
},
["Transformar Fortificação"] = {
174022,
},
["Cristal Rúnico: Nova de Fogo Vil"] = {
174025,
},
["Visual Básico de Runa de Deslocamento"] = {
174026,
},
["Cristal Rúnico: Nova de Fogo"] = {
174027,
},
["Cristal Rúnico: Nova Anímica"] = {
174028,
174029,
},
["Oferenda à Mãe Corvo"] = {
174031,
},
["Visual Rúnico de Runa de Deslocamento"] = {
174033,
},
["Evocar Atalmas Aedraa"] = {
174036,
},
["Limpar Tormmok rastreando missão"] = {
174042,
},
["Visual Básico de Runa da Fortificação"] = {
174043,
},
["Visual Básico Runa de Replicação"] = {
174044,
},
["Limpar Aeda Brilhalvo rastreando missão"] = {
174051,
},
["Limpar Defensora Illona rastreando missão"] = {
174052,
},
["Limpar Delvar Punho de Ferro rastreando missão"] = {
174053,
},
["Limpar Leorajh rastreando missão"] = {
174054,
},
["Limpar Sacerdote da Garra Ishaal rastreando missão"] = {
174055,
},
["Limpar Vivianne rastreando missão"] = {
174056,
},
["8.0 Islands - Questgiver - Royston - Generic Aid"] = {
174065,
},
["Incendiar Covil dos Lobos"] = {
174068,
},
["Runa de Replicação Ativa"] = {
174085,
},
["Gatilho Geral 60"] = {
174086,
},
["Depuração - Guarnição - Atacar - Vira-casaca Traidor"] = {
174088,
},
["Gatilho Geral 60 Veículo"] = {
174090,
},
["Gatilho Geral 70 Veículo"] = {
174091,
},
["Evocar Tormak"] = {
174093,
},
["Gerar Tudo"] = {
174095,
178642,
},
["Crédito de Morte de Lobo"] = {
174096,
},
["Crédito de abate de Fera-do-rio"] = {
174097,
},
["Crédito de abate de Elekk"] = {
174098,
},
["Crédito de abate de Javali"] = {
174099,
},
["Crédito de abate de Fenoceronte"] = {
174100,
},
["Feixe Concentrado"] = {
174107,
1245308,
1245309,
1245310,
1245311,
1245312,
1245313,
1245314,
1245428,
1245434,
},
["Toque Ardente"] = {
174108,
373869,
},
["Incendiar Quartel"] = {
174109,
},
["Membros Compridos"] = {
174110,
174111,
},
["Bola de Fogo Pequena Cosmética"] = {
174115,
},
["Veneno Ressecante"] = {
174118,
},
["Feixe de Sangue"] = {
174119,
304591,
},
["Evocar Ka'alu Levado pelo Vento - Mestre"] = {
174121,
},
["Queimar Taverna"] = {
174122,
177671,
},
["Hemofagia"] = {
174123,
},
["Chuva de Sangue"] = {
174124,
294576,
294577,
294579,
294584,
294590,
311544,
311545,
311546,
311547,
454024,
454030,
454032,
},
["UsarAjoelhado"] = {
174127,
1279770,
},
["Leva 1 Diálogo"] = {
174129,
},
["Sucesso de Ka'alu"] = {
174132,
},
["Sibilar Irritante"] = {
174135,
},
["Garrison - Attack - Horde Infiltrator"] = {
174136,
178668,
},
["Leva 2 Diálogo"] = {
174138,
},
["Leva 3 Diálogo"] = {
174142,
},
["Fogo Grande"] = {
174150,
},
["Borrifo de Linfa"] = {
174152,
},
["Grito Subjugante"] = {
174162,
},
["Garrison - Attack - Mineral Thief"] = {
174175,
},
["Verificação de Reputação"] = {
174179,
174180,
174181,
174182,
174187,
174199,
174200,
174201,
174202,
174203,
174224,
174225,
174227,
174228,
174229,
174230,
174231,
174232,
174233,
174234,
174235,
174236,
174237,
174238,
174636,
174638,
174639,
174640,
174641,
174642,
174644,
174645,
174646,
174647,
174648,
174649,
174651,
174652,
174653,
174654,
174655,
174656,
174657,
174658,
174659,
174660,
174661,
174663,
174666,
174667,
174668,
174669,
174670,
174671,
174672,
174673,
174674,
174675,
174676,
174677,
174678,
174679,
174680,
174681,
174682,
174683,
174684,
174685,
174686,
174687,
174688,
174689,
174692,
174693,
174694,
174695,
174696,
174697,
174698,
174699,
174700,
174701,
174702,
174703,
},
["Habilidade de Tormmok: Avatar"] = {
174189,
},
["Human Credit"] = {
174190,
},
["Dwarf Credit"] = {
174191,
},
["Night Elf Credit"] = {
174192,
},
["Gnome Credit"] = {
174193,
},
["Draenei Credit"] = {
174194,
},
["Worgen Credit"] = {
174195,
},
["Pandaren Credit"] = {
174196,
174284,
},
["Agarre Radiante"] = {
174205,
174206,
174207,
},
["Brecha Sagrada"] = {
174214,
},
["Evocar Rosnador em Treinamento"] = {
174216,
},
["Evocar Casco Gélido em Processo de Adestramento"] = {
174218,
},
["Evocar Campinante em Treinamento"] = {
174219,
},
["Evocar Espojarrio em Treinamento"] = {
174220,
},
["Evocar Petradente em Treinamento"] = {
174221,
},
["Evocar Peleprata em Treinamento"] = {
174222,
},
["Remove String_ID"] = {
174226,
},
["Treinar Seguidor Outra Vez"] = {
174254,
},
["Selecionando Nêmesis Órquico"] = {
174255,
},
["Selecionando Nêmesis Renegado"] = {
174256,
},
["Selecionando Nêmesis Tauren"] = {
174257,
},
["Selecionando Nêmesis Trólico"] = {
174258,
},
["Selecionando Nêmesis Sanquinélfico"] = {
174260,
},
["Selecionando Nêmesis Goblínico"] = {
174262,
},
["Ciclone Fulgurante"] = {
174265,
174543,
174715,
},
["Efeitos de Geração de Katsou"] = {
174269,
},
["Carga N 25 m"] = {
174270,
},
["Carga NE 25 m"] = {
174271,
},
["Carga NO 25 m"] = {
174272,
},
["Disparada Relâmpago"] = {
174273,
174274,
174275,
174276,
174277,
},
["Orc Credit"] = {
174278,
},
["Forsaken Credit"] = {
174279,
},
["Troll Credit"] = {
174280,
},
["Tauren Credit"] = {
174281,
},
["Blood Elf Credit"] = {
174282,
},
["Goblin Credit"] = {
174283,
},
["Criar Coração Órquico"] = {
174285,
},
["Criar Coração Trólico"] = {
174286,
},
["Criar Coração Renegado"] = {
174287,
},
["Criar Coração Taureno"] = {
174288,
},
["Criar Coração Sanquinélfico"] = {
174289,
},
["Criar Coração Goblínico"] = {
174291,
},
["Ideia de Receita: Enguia Grelhada"] = {
174308,
},
["Ideia de Receita: Ensopado de Sorrateiro"] = {
174309,
},
["Ideia de Receita: Banquete das Águas"] = {
174310,
},
["Ideia de Receita: Banquete Sangrento"] = {
174311,
},
["Ideia de Receita: Presunto da Rocha Negra"] = {
174312,
},
["Ideia de Receita: Churrasco da Rocha Negra"] = {
174313,
},
["Ideia de Receita: Ensopado de Esturjão"] = {
174314,
},
["Ideia de Receita: Talbuque Tostado"] = {
174315,
},
["Ideia de Receita: Ensopado de Gelito"] = {
174316,
},
["Ideia de Receita: Bolinhos de Pestana Gordo"] = {
174317,
},
["Ideia de Receita: Fera-do-rio Refogada"] = {
174318,
},
["Ideia de Receita: Surpresa de Pestana"] = {
174319,
},
["Ideia de Receita: Lula-fogueira"] = {
174320,
},
["Ideia de Receita: Crepe de Rylak"] = {
174321,
},
["Ideia de Receita: Crepes de Lula"] = {
174322,
},
["Ideia de Receita: Salsichas de Fenoceronte"] = {
174323,
},
["Ideia de Receita: Ensopado de Gorgrond"] = {
174324,
},
["Ideia de Receita: Escorpião no Vapor"] = {
174325,
},
["Ideia de Receita: Bife Nutritivo de Elekk"] = {
174326,
},
["Ideia de Receita: Filé com Peixe de Talador"] = {
174327,
},
["Great-Tusk Kill Credit"] = {
174335,
174336,
},
["Rakkiri Kill Credit"] = {
174337,
174338,
},
["Riplash Kill Credit"] = {
174339,
174340,
174341,
},
["Gezz'ran Kill Credit"] = {
174342,
174343,
174344,
174345,
},
["Bulbapore Kill Credit"] = {
174346,
174347,
174348,
174349,
},
["Ogre Kill Credit"] = {
174350,
174351,
174352,
174353,
174354,
174355,
},
["Roc Kill Credit"] = {
174356,
174357,
174358,
174359,
174360,
174361,
},
["Orc Kill Credit"] = {
174362,
174363,
174364,
174365,
174366,
174367,
},
["Moth Kill Credit"] = {
174368,
174369,
174370,
174371,
174372,
174373,
},
["Elemental Kill Credit"] = {
174374,
174375,
174376,
174377,
174378,
174379,
},
["Wolf Kill Credit"] = {
174380,
174381,
174382,
174383,
174384,
174386,
},
["Arma de duas mão equipada"] = {
174385,
},
["Worm Kill Credit"] = {
174387,
174388,
174389,
174390,
174391,
174392,
},
["Comer Musgo"] = {
174393,
},
["Escudo Equipado"] = {
174398,
},
["Extrair Carga"] = {
174399,
},
["Ativar Sentinela"] = {
174400,
},
["Nova Vil"] = {
174403,
192547,
206517,
220627,
223395,
237308,
238643,
474240,
1223906,
},
["Núcleo Congelado"] = {
174404,
174405,
189179,
190509,
196913,
1292228,
1293880,
1293883,
},
["Talho Enorme"] = {
174409,
},
["Disparo Letal"] = {
174411,
272935,
272936,
272940,
},
["Chuva de Chumbo"] = {
174413,
174414,
184800,
184802,
184804,
},
["Montar Módulo de Cristal Arcano"] = {
174418,
},
["Espinhos Pregantes"] = {
174423,
},
["Grilhões de Ferro"] = {
174424,
174425,
292942,
346255,
346444,
346811,
346812,
347163,
},
["Missile FX [INTERNAL ONLY]"] = {
174426,
},
["Enfurecer Larvídeos"] = {
174427,
},
["Realidade Deformada"] = {
174430,
403900,
},
["Fonte de Éter"] = {
174434,
174435,
174437,
},
["Frasco Debilitante"] = {
174436,
},
["Quebrar Pernas"] = {
174438,
},
["Porretada Feroz"] = {
174439,
},
["Signo do Mão Negra"] = {
174441,
174443,
174444,
},
["Investida Implacável"] = {
174461,
174462,
174465,
174466,
330962,
330963,
334948,
1243993,
},
["Soco na Cara"] = {
174467,
},
["Minhoca Suprema"] = {
174471,
},
["Escudo de Sangue Corrompido"] = {
174474,
},
["Esfera de Sangue Corrompido"] = {
174480,
},
["Pulso Solar"] = {
174487,
174488,
174489,
174490,
},
["Retalhator X-5023"] = {
174501,
},
["Protocolo P.U.L.A."] = {
174502,
174504,
},
["Sublimega-Z Protogelo"] = {
174506,
},
["Reunir no Grupo"] = {
174507,
178158,
178159,
},
["Virar Unidade"] = {
174508,
},
["Montar Módulo de Controle de Leilões"] = {
174513,
},
["Fundir Módulo de Idiomas Universal"] = {
174515,
},
["Evocar Tocha"] = {
174517,
174518,
},
["Fundir Módulo de Super Resfriamento"] = {
174521,
},
["Fundir Módulo de Poder Cíclico"] = {
174522,
},
["Raiz Fúngica"] = {
174523,
174526,
174527,
},
["Incrível!"] = {
174524,
},
["Debug - Garrison - Attack - Cat Mark Red"] = {
174525,
},
["Lamuriento"] = {
174528,
},
["Habilidade de Illona: Guardião dos Reis Antigos"] = {
174537,
},
["Esporos de Cogumelo"] = {
174539,
},
["Transcendência Teleporte Visual Only"] = {
174542,
},
["Chuva de Cinzas"] = {
174547,
175308,
175309,
426986,
426989,
1281525,
1281526,
},
["Habilidade de Aeda: Evocar Infernal"] = {
174550,
},
["Ova de Peixe"] = {
174551,
},
["Habilidade de Delvar: Sopro de Sindragosa"] = {
174553,
},
["Destruir Totem do Brado Guerreiro"] = {
174554,
},
["Habilidade de Vivianne: Meteoro"] = {
174557,
},
["Habilidade de Ishaal: Últimos Ritos"] = {
174560,
},
["Habilidade de Leorajh: Sede de Sangue Primeva"] = {
174562,
},
["Florir Cogumelo"] = {
174563,
174565,
178952,
},
["Estouro Fúngico"] = {
174564,
1292177,
1292292,
1305618,
1305772,
1310992,
},
["Recompor Armadura"] = {
174566,
},
["Não tão rápido!"] = {
174567,
174568,
174571,
},
["Acordar Comerciante"] = {
174569,
},
["Serrando na serra"] = {
174570,
},
["Dano Arcano"] = {
174576,
},
["Você morreu"] = {
174577,
},
["Alimentar as Chamas"] = {
174579,
174580,
},
["World Broadcast Text Test"] = {
174582,
},
["Evocar Porter"] = {
174583,
174603,
},
["Evoca Totem Xamânico"] = {
174584,
174585,
},
["Foice Ceifadora"] = {
174586,
275355,
275359,
324079,
324424,
},
["Evocar Feixe Bunny"] = {
174588,
},
["Lâmina do Verdugo"] = {
174589,
},
["Laser de Cauda"] = {
174590,
174591,
},
["Comer Costelas"] = {
174594,
},
["Comer Frango"] = {
174598,
174778,
197742,
243870,
370740,
403448,
},
["Lâmina Ceifadora"] = {
174599,
},
["Evocar Caixote"] = {
174602,
369529,
369805,
},
["Alma Flamejante"] = {
174604,
174612,
174623,
238118,
},
["Conjurar Arma Fantasmagórica"] = {
174605,
174608,
},
["Peixe Pálido Cego"] = {
174613,
},
["Disparo de Vento"] = {
174614,
385031,
},
["Um hospedeiro digno: A transformação de Terokk"] = {
174616,
},
["Seguidora: Tessália Corvina"] = {
174618,
},
["Seguidor: Choluna"] = {
174619,
},
["Matilha Espectral"] = {
174620,
174621,
174622,
},
["Petrificado!"] = {
174624,
200434,
461897,
},
["Retorno Espectral"] = {
174625,
174626,
},
["Caravana do Malho Imponente"] = {
174630,
176184,
},
["Cristais Ressoantes"] = {
174634,
},
["Chifre Perdido do Rosarães"] = {
174650,
},
["Pergaminho de Invocação de Yu'lon, a Serpente de Jade"] = {
174662,
},
["Invocar Visual de Yu'lon"] = {
174691,
},
["Debug - Garrison - Spellbar - Test Walla"] = {
174705,
},
["Chili da Legião"] = {
174707,
},
["Ressurreição de Yu'lon"] = {
174710,
174711,
},
["Machados Giratórios"] = {
174717,
174720,
264114,
264141,
},
["Bomba Vil"] = {
174721,
174724,
174725,
181753,
229618,
229619,
229620,
229677,
229678,
233620,
},
["Avivar Fogueira"] = {
174723,
},
["Soltar Bombas Acesas"] = {
174726,
},
["Sacar Arma de fogo"] = {
174728,
},
["Monte de Bombas Acesas"] = {
174731,
},
["Machadada na Cara!"] = {
174734,
},
["Tumor Fúngico"] = {
174735,
174739,
174741,
174742,
174743,
},
["Machadorangue"] = {
174744,
174757,
},
["Elo da Morte"] = {
174745,
174746,
174747,
174748,
},
["Evocar Demônio Flamejante"] = {
174749,
},
["Sussurro do chefe Azuka"] = {
174751,
},
["Evocar Demônio da Chama Sombria"] = {
174753,
},
["Esferas Arcanas"] = {
174755,
174756,
},
["Machados de Pokhar"] = {
174759,
},
["Trompa Sinalizadora"] = {
174760,
329686,
350199,
},
["Aura de Rylak"] = {
174762,
174763,
},
["Queimar Missiva"] = {
174765,
},
["Carta Sargerei"] = {
174766,
},
["Lançador do Coliseu"] = {
174767,
176148,
},
["Evocar Pergaminho"] = {
174771,
174772,
},
["Vapor Estafante"] = {
174773,
174774,
},
["Arroto Pútrido"] = {
174775,
326175,
326177,
338679,
338706,
339347,
},
["Pisada Fétida"] = {
174777,
},
["Send Local Event 42929 to Headhunter"] = {
174783,
},
["Crescimento Regenerativo"] = {
174787,
},
["Coliseum Debug"] = {
174789,
},
["Impacto de Cavitação"] = {
174793,
276785,
},
["Tremor da Manada"] = {
174797,
},
["Saco do Saqueador Cosmético"] = {
174799,
},
["Garrison - Attack - Shadowmoon - Summon Summoning Circle Parent"] = {
174800,
},
["Explosão de Saque"] = {
174805,
175039,
175040,
175041,
},
["Garrison - Attack - Shadowmoon - Summon Circle Beam"] = {
174808,
},
["Garrison - Attack - Shadowmoon- Summoning Circle Spawn Aura"] = {
174813,
},
["Garrison - Attack - Shadowmoon- Summoning Circle"] = {
174814,
},
["Viperlash Vignette Conversation"] = {
174815,
},
["Gatilho de diálogo da área"] = {
174817,
},
["Garrison - Attack - Shadow Council - Summon Circle - Despawn Nearby Nodes"] = {
174818,
},
["Elmo de Khaano"] = {
174819,
},
["Garra Negra de Sethe"] = {
174822,
},
["Colar de Dente de Garn"] = {
174823,
},
["Magus da Guarnição"] = {
174827,
},
["Aprender a Dançar"] = {
174828,
},
["Profissional de Hearthstone"] = {
174829,
},
["Engolfar"] = {
174830,
174831,
321392,
321396,
321397,
322174,
},
["Atacar de Natação"] = {
174836,
},
["Canhão de Semente"] = {
174839,
},
["Obrigado!"] = {
174841,
},
["Pólen Reativo"] = {
174842,
},
["Saraivada de Setas de Lava Vil"] = {
174843,
},
["Talho Debilitante"] = {
174844,
},
["Totem Imundo"] = {
174845,
},
["Verificador da Morte"] = {
174846,
},
["Abandonar \"Reciclagem geral\""] = {
174851,
},
["Golpe Infernal"] = {
174858,
189110,
189111,
189112,
207965,
208461,
217392,
226778,
248664,
248715,
248716,
248720,
269778,
320791,
343016,
1220888,
1223602,
1223606,
1223608,
1223619,
1225483,
1227113,
1227115,
1227340,
1227380,
1230539,
1233670,
1233672,
1233674,
1246551,
},
["Detonação Nuclear"] = {
174859,
},
["Piranha Selvagem Crua"] = {
174862,
},
["Quebrar Ovos"] = {
174866,
174870,
175060,
},
["Carregando Minério"] = {
174871,
450692,
},
["Canalização de Fogo"] = {
174883,
},
["Benefício de Tormmok: Mestre de Armas"] = {
174886,
},
["Benefício de Illona: Luz Guia"] = {
174887,
},
["Benefício de Aeda: Ritual de Evocação"] = {
174889,
},
["Você está sendo teleportado."] = {
174890,
},
["Golpe de Wibson!"] = {
174891,
},
["Esconder Atrás de Wibson"] = {
174895,
},
["Fúria de Wibson"] = {
174899,
},
["Minas de Escória Instável"] = {
174900,
174901,
174902,
174903,
174911,
175199,
},
["Benefício de Delvar: Portão da Morte"] = {
174904,
},
["Sobrescrever Facção do Coliseu"] = {
174906,
},
["Grilhões de Garrosh"] = {
174907,
},
["Benefício de Vivianne: Portal: Guarnição"] = {
174909,
},
["Mina de Escória Instável"] = {
174910,
},
["Convocar Mordaço Espinhácida"] = {
174912,
},
["Relíquias do Brado Guerreiro"] = {
174913,
},
["Potencializar!"] = {
174914,
238485,
239221,
239223,
239224,
239227,
377060,
377061,
377062,
},
["Comando para Matar: Wibson"] = {
174915,
},
["Restos do Brado Guerreiro"] = {
174918,
},
["Guarnição - Ataque - Som de Intro - Aldeão Aterrorizado, Homem da Aliança"] = {
174919,
},
["Tomo Draeneico Roubado"] = {
174920,
},
["Restos de Lobinho"] = {
174922,
},
["Osso Corroído"] = {
174924,
},
["Benefício de Ishaal: Corvo Mensageiro"] = {
174927,
},
["Convocar Masticante Espinhácida"] = {
174929,
},
["Impacto de Folha"] = {
174931,
176291,
},
["Projétil extra de Arremesso Empalador"] = {
174933,
},
["Água Rejuvenescedora"] = {
174934,
},
["Acidificado!"] = {
174935,
},
["Monções de Espinhos"] = {
174936,
174937,
},
["Rastro Ácido"] = {
174938,
174958,
},
["Monturo de Terra"] = {
174942,
},
["Evocar Restos do Brado Guerreiro"] = {
174946,
},
["Potencialização Vil"] = {
174947,
180785,
181831,
183207,
183783,
183784,
183900,
183903,
183906,
185300,
186675,
193744,
200627,
200634,
219336,
220095,
234069,
245642,
251467,
362994,
},
["Evocar Restos de Lobinho"] = {
174948,
},
["Evocar Osso Corroído"] = {
174949,
},
["Ritual Rúnico"] = {
174950,
},
["Maldição da Legião"] = {
174952,
181275,
181276,
183325,
},
["Invocação Diabólica"] = {
174953,
},
["Rugido do Treme-terra"] = {
174954,
},
["Garrison - Attack - Intro Sound - Shadowmoon Summoner"] = {
174960,
},
["Garrison - Attack - Intro Sound - Horde Opportunist"] = {
174963,
},
["Benefício de Leorajh: Voz dos Ventos"] = {
174965,
},
["Não Usado"] = {
174966,
302140,
317988,
},
["Anúncio do Vencedor"] = {
174969,
},
["Nagrand: Taxi Node Alliance"] = {
174970,
},
["Nagrand: Taxi Node Horde"] = {
174972,
},
["Seguidor: Aknor Trazaço"] = {
174973,
},
["Seguidor: Sacerdote da Garra Ishaal"] = {
174975,
},
["Tormenta Instável"] = {
174976,
174981,
},
["Garrison - Reset Guard Race"] = {
174977,
},
["Ilusão: Drenagem de Sangue"] = {
174979,
217262,
},
["Revestimento de Óleo Ácido"] = {
174980,
174982,
},
["Quebre e Pague"] = {
174983,
},
["Seguidor: Leeroy Jenkins"] = {
174984,
},
["Espada de Tormmok"] = {
174985,
175019,
},
["Pensamentos Fragmentados"] = {
174988,
},
["Batida de Enxame"] = {
174989,
},
["Seguidor: Guarda da Garra Kurekk"] = {
174991,
},
["Evocar Vespafólias Aguilhoadoras"] = {
174993,
},
["Ar Cáustico"] = {
174994,
},
["Você Falhou"] = {
174995,
},
["Corrente Purificadora"] = {
174996,
},
["Sopro do Enxame"] = {
174997,
},
["Tank Healing"] = {
175000,
},
["Destruir objeto"] = {
175001,
383138,
},
["Tentáculo Descontrolado"] = {
175002,
175031,
175038,
},
["Arma Encantada"] = {
175007,
201828,
201829,
},
["Ssslept!"] = {
175008,
},
["Slept!"] = {
175009,
},
["ESMAGAR!"] = {
175011,
},
["Seguidor: Delvar Punho de Ferro"] = {
175015,
176224,
},
["Enviar Gatilho Geral"] = {
175016,
175073,
175079,
175080,
175211,
175213,
175214,
175249,
},
["Seguidor: Leorajh"] = {
175017,
},
["Test Flask"] = {
175021,
},
["Seguidor: Ziri'ak"] = {
175025,
},
["Mistura Asquerosa"] = {
175027,
},
["Evocação Arcana"] = {
175028,
175029,
},
["Legendary Test Spell [INTERNAL ONLY]"] = {
175030,
},
["Modo de cerco"] = {
175032,
},
["Posto Avançado Lança de Guerra para Castelo Escudo Tonante"] = {
175042,
},
["Gatilho geral"] = {
175044,
175045,
175046,
175048,
175049,
175050,
175083,
175084,
175201,
175203,
175204,
175205,
175206,
175239,
175242,
175243,
175244,
175251,
175252,
175253,
175254,
175255,
175257,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 3 Intro] Shadowmoon"] = {
175053,
},
["Chave"] = {
175054,
175063,
235627,
265256,
277864,
334269,
339458,
341337,
344640,
347338,
347340,
347343,
347344,
347345,
347385,
347386,
347387,
347388,
347389,
347390,
347391,
347393,
347394,
347395,
},
["Campeão do Coliseu"] = {
175059,
176747,
},
["Zape"] = {
175062,
253396,
},
["Fazer Picadinho"] = {
175064,
175066,
175067,
175068,
},
["Dancinha Maneira!"] = {
175065,
},
["Tique"] = {
175069,
274430,
},
["Ilusão: Espírito de Jade"] = {
175070,
217266,
},
["Ilusão: Marca Gélida"] = {
175071,
217448,
},
["Ilusão: Labareda"] = {
175072,
217447,
},
["Ilusão: Fúria dos Ventos"] = {
175074,
217450,
},
["Mordiscante Goren"] = {
175075,
},
["Ilusão: Terraviva"] = {
175076,
217446,
},
["Ilusão: Trinca-pedra"] = {
175078,
217449,
},
["Submergir Mordisco"] = {
175082,
},
["Ilusão: Recomposição"] = {
175085,
217264,
},
["Ilusão: Canção do Rio"] = {
175086,
},
["Animar Escória"] = {
175088,
175089,
175091,
175941,
175954,
175963,
},
["Atualizar Recursos ao Aplicar"] = {
175090,
},
["Estandarte de Batalha do Comandante"] = {
175092,
175095,
},
["Recompensa"] = {
175093,
175094,
178365,
178366,
384914,
384965,
385093,
395081,
397191,
461316,
},
["Sangue Profanado"] = {
175098,
175101,
},
["Seta de Sereno"] = {
175099,
},
["Foguete Gigante"] = {
175100,
175106,
182437,
},
["Explosivos Pessoais"] = {
175109,
175114,
175137,
182438,
182443,
182453,
182699,
},
["Nhac"] = {
175112,
385525,
385551,
385555,
388245,
388248,
454622,
},
["Carregar Saco"] = {
175121,
175394,
255711,
},
["Baforada de Sopro Espiritual"] = {
175124,
},
["Montaria Gronnídeo"] = {
175125,
},
["Coliseu Fora dos Limites"] = {
175126,
},
["Start P2 (Damaged Floor)"] = {
175127,
},
["Enxame de Mísseis"] = {
175128,
175130,
175131,
175133,
175134,
175138,
182439,
182440,
182454,
182455,
182456,
182457,
},
["Visgo Explosivo"] = {
175129,
175140,
175141,
},
["Raiva Contagiante"] = {
175142,
},
["When All Is Aligned - See Quest Invis 5"] = {
175143,
},
["Esmagador Enlaminado"] = {
175147,
175148,
175149,
175150,
},
["Mil Presas"] = {
175151,
},
["Frenesi do Diláceros"] = {
175153,
},
["Vínculo da Matilha"] = {
175154,
},
["Preparar 2HL"] = {
175155,
},
["Beliscão Doloroso"] = {
175156,
},
["Castelo Escudo Tonante para Posto Avançado Lança de Guerra"] = {
175157,
177799,
},
["Lançar Missão dos Exilados Exaltados"] = {
175159,
},
["Empurrador de Missão dos Exilados Exaltados"] = {
175160,
},
["Jorro de Bolhas"] = {
175161,
},
["Impacto Pétreo"] = {
175162,
394800,
},
["Ilusão: Chamas de Ragnaros"] = {
175165,
217451,
},
["Hora de matar a fome!"] = {
175169,
175170,
175171,
175172,
},
["Campo Caótico"] = {
175174,
175177,
175181,
175183,
1235726,
},
["Destruição dos Terraços"] = {
175178,
178300,
},
["Chão Ácido"] = {
175179,
},
["Fazer Maraad desaparecer"] = {
175180,
},
["Forçar lançamento - Evocar Protetor de Minério - Ashran"] = {
175185,
},
["Trevas Cadentes"] = {
175191,
175193,
},
["Destruição dos Terraços - cancelar cena"] = {
175198,
178295,
},
["Guarnição - Porta-estandarte - Horda - Evocar Escudeiro"] = {
175200,
},
["Guarnição - Porta-estandarte - Horda - Evocar Dama Escudeira"] = {
175202,
},
["Banquete Selvagem"] = {
175215,
},
["Adagas Envenenadas"] = {
175236,
175240,
277989,
277990,
},
["Garrison - Standard Bearer - Alliance (self)"] = {
175237,
},
["Guarnição - Porta-estandarte - Aliança"] = {
175238,
},
["Saliva Paralisante"] = {
175241,
},
["Set Health (Random 65%-85%)"] = {
175248,
244972,
},
["Sob pressão"] = {
175256,
},
["Submergir Goren Adulto"] = {
175258,
},
["Laceração Arcana"] = {
175270,
},
["Forçar Lançamento - Evocar Protetor de Ervígnea - Ashran"] = {
175277,
},
["Forçar Lançamento - Evocar Protetor de Erválgida - Ashran"] = {
175278,
},
["Supressão Propagante"] = {
175279,
},
["Forçar Lançamento - Evocar Protetor de Orquídea de Talador - Ashran"] = {
175280,
},
["Forçar Lançamento - Evocar Protetor de Papa-mosca de Gorgond - Ashran"] = {
175281,
},
["Forçar Lançamento - Evocar Protetor de Florestrela - Ashran"] = {
175282,
},
["Forçar Lançamento - Evocar Protetor de Ponta-de-seta de Nagrand - Ashran"] = {
175284,
},
["Carregando Caixote de Contenção de Escória"] = {
175285,
},
["Armadura Caótica"] = {
175286,
},
["Sean Albamar Conversa"] = {
175288,
},
["Atirar Caixote de Contenção de Escória"] = {
175290,
},
["Explosão de Escória"] = {
175295,
},
["Trevas Cadentes: Fazer desaparecer fase pessoal imediatamente"] = {
175298,
},
["Sopro de Cinzas"] = {
175302,
228785,
236561,
1283598,
1283600,
},
["O lado escuro da lua: fazer desaparecer fase pessoal imediatamente"] = {
175304,
},
["Tempestade Lazúli"] = {
175317,
175318,
175334,
},
["Fúria de Kromog"] = {
175329,
175330,
175331,
},
["Barulho de Foguete"] = {
175333,
},
["Buscando a verdade - Spawn check"] = {
175357,
},
["Uivo de Tremer os Ossos"] = {
175358,
228204,
},
["Ossos Encantados"] = {
175359,
},
["Chacoalho Pavoroso"] = {
175360,
},
["Rei da Garra: Aura Bloqueadora de Objetivo Bônus"] = {
175361,
},
["Sanketsu"] = {
175364,
},
["Isca de Nat"] = {
175369,
},
["Dentes Afiados"] = {
175372,
421432,
},
["Espancador de Cadáver"] = {
175373,
},
["Visual de Guarda-costas"] = {
175374,
175375,
175376,
175380,
175382,
175383,
175384,
175385,
},
["Preparar arma de 1M"] = {
175387,
},
["Tarô do Oceano"] = {
175389,
},
["Tarô Ridente"] = {
175390,
},
["Tracking Quest - See Rexxar Quest Giver 002 (Complete Quest)"] = {
175391,
},
["Tarô Selvagem"] = {
175392,
},
["Tracking Quest - See Rexxar Quest Giver 002 (Clear Quest)"] = {
175393,
},
["Na Varanda B"] = {
175398,
},
["Na Varanda A"] = {
175399,
},
["Mutilador de Ferro"] = {
175400,
175401,
},
["Escarro de Lava Rodopiante"] = {
175407,
175408,
},
["Bênção de K'ure"] = {
175409,
},
["Poder Incandescente"] = {
175410,
175411,
175412,
},
["Cosmético Akatha"] = {
175413,
},
["CAVE!!!"] = {
175415,
},
["Um disfarce inteligente"] = {
175416,
175819,
},
["Ventos Fulgurantes"] = {
175417,
175420,
175421,
175423,
175424,
},
["Sem Aura de Ressurreição"] = {
175422,
},
["Bênção de K'ara"] = {
175431,
175432,
},
["Revés Esmagador"] = {
175438,
222452,
357920,
},
["Aprimoramento Robusto"] = {
175439,
},
["Clear No Resurrect Aura"] = {
175440,
},
["Punho Esmagador"] = {
175443,
175444,
175452,
204611,
204613,
204643,
204644,
204645,
204646,
204649,
204650,
204651,
204658,
258149,
258151,
258152,
},
["Bênção de D'ore"] = {
175446,
175448,
175449,
},
["Roedor de Ossos"] = {
175453,
175454,
},
["Continência"] = {
175455,
191515,
191516,
220291,
220293,
220525,
220526,
},
["Hiper Aumento"] = {
175456,
},
["Aumento de Concentração"] = {
175457,
},
["Bota Fogo!"] = {
175458,
175459,
439616,
439698,
},
["Ajudante Escravo"] = {
175460,
},
["Talho Sádico"] = {
175461,
},
["Golpe Avassalador"] = {
175462,
},
["Frenesi Sádico"] = {
175463,
},
["Fazendo Carinho"] = {
175466,
175469,
224326,
255537,
346145,
366286,
366763,
431876,
},
["Toxina Potente"] = {
175467,
},
["Recuperar Artefatos"] = {
175470,
},
["Seta de Fogovil"] = {
175479,
180327,
228930,
234497,
237865,
242355,
251044,
340760,
342534,
423464,
},
["Chuva Vil"] = {
175480,
175484,
218760,
218761,
218762,
238306,
238307,
238312,
238313,
240231,
240232,
},
["Queimadura de Magma"] = {
175481,
407354,
407357,
464362,
},
["Comandos de Batalha"] = {
175482,
175485,
},
["Esmagamento Magmático"] = {
175483,
},
["Atacar Pálido"] = {
175491,
175505,
},
["Pálido Próximo"] = {
175492,
175504,
},
["Magnarok Kill Credit"] = {
175493,
175580,
177658,
},
["Teleporte para o Início do Coliseu"] = {
175494,
},
["Chamas Distorcidas"] = {
175495,
175497,
175501,
175506,
},
["Cancelar Auras Inválidas"] = {
175496,
},
["Labareda da Legião"] = {
175507,
175512,
},
["Um Hospedeiro Digno: Abandonar"] = {
175508,
},
["Luz Guia"] = {
175509,
175511,
175516,
181197,
181198,
293726,
293727,
294216,
294219,
294371,
1248423,
},
["Card de Hearthstone Autografado"] = {
175513,
},
["Escolher Alvo de Consumir"] = {
175514,
},
["Jogador na Varanda A"] = {
175515,
},
["Jogador na Varanda B"] = {
175518,
},
["A Essência da Chama"] = {
175519,
175600,
},
["Ímpeto Murloc"] = {
175520,
175521,
175523,
175524,
179088,
},
["Portal: Guarnição"] = {
175522,
175525,
},
["Dummy Interact (Looting)"] = {
175534,
},
["Recomposição Arcana"] = {
175535,
},
["Primeira vez na Guarnição"] = {
175536,
},
["Abaixe-se!"] = {
175537,
175538,
175889,
175890,
},
["Comunhão Caótica"] = {
175539,
},
["Firaga Kill Credit"] = {
175541,
},
["Intervenção Divina"] = {
175552,
175553,
175893,
348505,
},
["Abraço de Terokk"] = {
175560,
175561,
175921,
},
["Reacendendo..."] = {
175568,
},
["Queimado!"] = {
175569,
175602,
374294,
415311,
},
["Chuva de Lanças"] = {
175570,
175571,
175572,
175574,
184453,
184455,
184459,
1235596,
1235597,
1235611,
},
["Toque Caótico"] = {
175581,
},
["Essência da Chama Derramada"] = {
175582,
},
["Respingo de Essência da Chama"] = {
175584,
},
["Chamado do Caos"] = {
175589,
201864,
201867,
251468,
251469,
261413,
271700,
276959,
278218,
286371,
287124,
293947,
293948,
293959,
293980,
293982,
306365,
307376,
403973,
403977,
1221391,
1221395,
1221396,
1228192,
1228325,
1234230,
1234236,
1234237,
1234238,
1237837,
1237868,
1237869,
1237875,
1239412,
1239413,
1239415,
1244497,
1244498,
1244500,
1246134,
1246135,
1251405,
1251409,
1252408,
1252412,
1255462,
1255465,
1255470,
1256787,
1263866,
1263867,
1263868,
1270923,
},
["Quest Invis 18"] = {
175591,
},
["Potencialização de Arkonita"] = {
175592,
},
["Suprimentos do Concílio: Fortitude"] = {
175595,
175669,
},
["Suprimentos do Concílio: Velocidade"] = {
175596,
175667,
},
["Suprimentos do Concílio: Renovação"] = {
175597,
175662,
},
["Salto Devorador"] = {
175598,
},
["Garras Maculadas"] = {
175601,
},
["Escória Grudenta"] = {
175603,
175605,
},
["Ascender a Giralança"] = {
175604,
},
["Coletando..."] = {
175606,
199728,
203480,
213015,
275279,
275280,
278722,
278723,
311733,
311734,
312965,
312966,
377887,
401199,
438781,
466771,
466794,
466800,
466804,
1295768,
1295784,
1295787,
},
["Frenesi Negro"] = {
175607,
178586,
1303260,
1303261,
},
["Ascender a Karabor"] = {
175608,
},
["Libertar Chama"] = {
175609,
},
["Talho Arterial"] = {
175611,
219182,
},
["Liberar Chama"] = {
175612,
175613,
},
["Queimar Posses"] = {
175615,
},
["Presa Gélida"] = {
175617,
},
["Golpe de Tentáculo"] = {
175619,
245005,
},
["Bravura do Conselho"] = {
175623,
},
["Ferimentos Mortais Graves"] = {
175624,
},
["Cabeçada Ígnea"] = {
175626,
},
["Garra dos Proscritos"] = {
175630,
},
["Caveira Zoeira"] = {
175632,
175639,
},
["Estandarte de Batalha Inspirador"] = {
175637,
176252,
176300,
176303,
176313,
176315,
},
["Flecha Arcana"] = {
175641,
399033,
417699,
},
["Runa de Desintegração"] = {
175648,
175654,
1236583,
1236711,
},
["Pelo fogo sejam... fundidos?"] = {
175655,
},
["Slagnarok"] = {
175659,
},
["Pergaminho Portátil"] = {
175660,
213399,
341380,
},
["Gente, qual a necessidade disso?"] = {
175661,
},
["Suprimentos do Concílio"] = {
175663,
},
["Colocando Minério Explosivo na Mochila"] = {
175670,
},
["Saco Vazio"] = {
175671,
},
["Atirar Minério Explosivo"] = {
175672,
},
["Minério Explosivo"] = {
175674,
},
["Enxame de Caudagulha"] = {
175676,
175677,
},
["Controle da Natureza"] = {
175682,
},
["Repulsão Feral"] = {
175684,
},
["Poder Detentor"] = {
175686,
},
["Alma Caótica"] = {
175694,
175695,
175696,
175698,
},
["Técnica Incapacitante"] = {
175697,
},
["Draco Esmeralda"] = {
175700,
},
["Salva de Cerco"] = {
175703,
175704,
175705,
175706,
175709,
},
["Evocar Patife em Chamas"] = {
175711,
},
["Evocar Patife de Fogovil"] = {
175712,
},
["Evocar Trapaceiro de Chama Sombria"] = {
175713,
},
["Loucura, loucura, loucuuuura!"] = {
175714,
175828,
175829,
175831,
},
["Furtar"] = {
175715,
182747,
},
["Furtado"] = {
175716,
175717,
175718,
},
["Maré de Sangue"] = {
175721,
175723,
175728,
386357,
},
["Item - Reputação 6.0 - Orcs Lobo do Gelo - Honrado - Efeito Secundário do Berloque - Evocar Guardião"] = {
175724,
},
["Lobo do Gelo"] = {
175725,
},
["Impacto de Fogovil"] = {
175729,
175730,
175744,
175769,
1223204,
},
["Item - 6.0 Reputation - Council of Exarchs - Honored - Trinket Proc Summon Guardian"] = {
175732,
},
["Proteção do Paladino"] = {
175733,
},
["Item - Reputação 6.0 - Arakkoa Proscrito - Honrado - Efeito Secundário do Berloque - Evocar Guardião"] = {
175734,
},
["Guarda-costas Saberon"] = {
175735,
},
["Item - 6.0 Reputation - Steamwheedle Preservation Society - Honored - Trinket Proc Summon Guardian"] = {
175736,
},
["O Espancador"] = {
175737,
},
["Item - Reputação 6.0 - Orcs Gargaveira - Honrado - Efeito Secundário do Berloque - Evocar Guardião"] = {
175738,
},
["Berserker Gargaveira"] = {
175739,
},
["Item - Reputação 6.0 - Defesa Sha'tari - Honrado - Efeito Secundário do Berloque - Evocar Guardião"] = {
175740,
},
["Golem Sha'tari"] = {
175741,
},
["Garrison - Standard Bearer - Set New Spot (Set Guards to Ignore Combat)"] = {
175746,
},
["Garras Afiadas e Malvadas"] = {
175747,
},
["Bafo de Escória"] = {
175748,
175752,
196694,
207284,
226424,
},
["Prisão Eólica"] = {
175749,
360156,
},
["Cristal Fulgurante"] = {
175750,
},
["Sr. Belisco"] = {
175753,
},
["Passeio Radical do Sr. Belisco"] = {
175754,
},
["Distribuir Ração"] = {
175758,
175794,
},
["Som de Tique-taque"] = {
175759,
},
["Garrison - Guard (Battle Standard)"] = {
175760,
},
["Ídolo Arakkoa"] = {
175761,
},
["Notas do Cartógrafo Draenoriano"] = {
175764,
},
["Poder do Ogron"] = {
175766,
176029,
},
["6.0 Pet Battles - Pet Supplies (Bulging)"] = {
175767,
},
["Asas dos Proscritos"] = {
175771,
},
["Pilha de Pedregulhos"] = {
175772,
176610,
},
["Esfera de Nutrientes Ultrarrefinada Cosmética"] = {
175773,
},
["Gemas Reveladas"] = {
175777,
175778,
},
["Baú Revelado"] = {
175782,
175783,
},
["Agro de Visgo"] = {
175786,
},
["Batida Colossal"] = {
175788,
175789,
175791,
175793,
225132,
232044,
268348,
450406,
450407,
468832,
},
["Poção de Rapidez Draenoriana"] = {
175790,
175853,
},
["Libertar Trabalhador Arakkoa"] = {
175795,
},
["Superbem Alimentado"] = {
175797,
},
["Moral"] = {
175802,
178197,
},
["Ídolo"] = {
175805,
},
["Colar"] = {
175807,
},
["Recomposição Caótica"] = {
175809,
},
["Pisão Voraz"] = {
175810,
},
["Gigante do Mar - Efeito Temporário"] = {
175813,
},
["Poção de Ação Vivaz Draenoriana"] = {
175817,
175867,
299260,
},
["Feast (AI Cast)"] = {
175818,
},
["Raiva Pura"] = {
175821,
},
["Evocar Martelo"] = {
175822,
},
["Evocar Busto"] = {
175823,
},
["Evocar Ídolo"] = {
175824,
},
["Evocar Colar"] = {
175825,
},
["Investida Voraz"] = {
175826,
175846,
215928,
215931,
266935,
304204,
304206,
316951,
316952,
318370,
318371,
354255,
354259,
465785,
465791,
467105,
467106,
},
["Energia Apexis"] = {
175838,
175843,
},
["Andar sobre a Água Draenoriana"] = {
175841,
},
["Pesadelos Ilusórios"] = {
175847,
},
["Evocar Grulkor no Coração Morto"] = {
175852,
},
["Teleporte de Mar'gok"] = {
175855,
},
["A Retomada de Faronaar: Impacto do Incunábulo do Conhecimento Vil"] = {
175864,
},
["Poção de Invisibilidade Draenoriana"] = {
175865,
},
["Elixir de Respiração Aquática Draenoriano"] = {
175866,
},
["Poção de Raiva Pura"] = {
175868,
},
["Elixir de Andar sobre a Água Draenoriano"] = {
175869,
},
["Ladrão de Sangue"] = {
175875,
175877,
},
["Segredos da Alquimia Draenoriana"] = {
175880,
},
["Nova Demoníaca"] = {
175881,
},
["Destruir Troféu"] = {
175884,
},
["Vestes Flutuantes"] = {
175885,
175908,
},
["Adquirir o Mapa do Tesouro: Serra Fogofrio"] = {
175887,
},
["Pular no Fosso"] = {
175888,
},
["Adquirir Mapa do Tesouro: Vale da Lua Negra"] = {
175894,
},
["Adquirir Mapa do Tesouro: Gorgrond"] = {
175895,
},
["Adquirir Mapa do Tesouro: Talador"] = {
175896,
},
["Adquirir Mapa do Tesouro: Agulhas de Arak"] = {
175897,
},
["Adquirir Mapa do Tesouro: Nagrand"] = {
175898,
},
["Runa da Obliteração"] = {
175899,
},
["Cosmetic - Sit and Cry Breakable"] = {
175902,
},
["Assassino Fulgurante"] = {
175905,
},
["Tediômetro de Mar'gok"] = {
175907,
},
["Bomba Psíquica"] = {
175909,
175927,
302429,
302431,
},
["Apito do Capitão"] = {
175914,
},
["Conversa da Reunião Secreta"] = {
175916,
},
["Investida Despedaçadora"] = {
175917,
175918,
175919,
175923,
244307,
245718,
245719,
},
["Sopro da Aniquilação"] = {
175922,
223204,
},
["Cometa Vil"] = {
175928,
175929,
175930,
175933,
176044,
176045,
176046,
},
["Tendões Tensionados"] = {
175934,
175935,
},
["Músculos Fatigados"] = {
175936,
175937,
},
["Mega-esmagamento"] = {
175953,
},
["Evocar Nat Pagle - Pesca Draenoriana - Benefício da Guarnição"] = {
175955,
},
["Pisada Estremecedora"] = {
175956,
197816,
208730,
211186,
211190,
211193,
217733,
277599,
277734,
278595,
295741,
295742,
365961,
},
["Ping Summoner"] = {
175958,
240669,
249282,
273033,
316352,
},
["Cosmetic Axe Throw"] = {
175961,
175962,
},
["Limpar Missão"] = {
175965,
175966,
175967,
175968,
175970,
175971,
175972,
378000,
409235,
1234949,
},
["Chuva de Escória"] = {
175981,
175982,
},
["Chuva de Escória Visual"] = {
175983,
175985,
},
["Converter em Demônio"] = {
175984,
},
["Evocar Demônio Vira-Casaca"] = {
175989,
},
["Cervejão do Grobão"] = {
175990,
},
["Uivo Mortífero"] = {
175992,
},
["Força Estrondosa"] = {
175993,
},
["Vídeo Final de Fogofrio"] = {
175994,
175995,
175996,
176929,
},
["Estado de Tocado pelo Caos"] = {
175999,
},
["Veneno de Açoitadeira"] = {
176000,
},
["Gavinhas Selvagens"] = {
176001,
176004,
},
["Cosmetic Axe Throw Kill"] = {
176007,
},
["Erguer Pilares de Fogo"] = {
176008,
329419,
},
["Ira Demoníaca"] = {
176009,
176932,
177888,
193439,
193440,
386601,
386702,
},
["Cultivar Mandrágora Indômita"] = {
176013,
176014,
},
["Livro do Renascimento"] = {
176021,
},
["Ficando Nervoso"] = {
176023,
176024,
241594,
},
["Guirlanda de Lava"] = {
176025,
176027,
192571,
192631,
193353,
193354,
213212,
213216,
},
["Invisível"] = {
176026,
205900,
228525,
246274,
250873,
283126,
302332,
307195,
309353,
310407,
312017,
336317,
345820,
356741,
358960,
360824,
363704,
371124,
392191,
395375,
420556,
428208,
441757,
1214685,
},
["Zéfiro do Caos"] = {
176030,
176036,
},
["Golpe Triplo"] = {
176043,
413487,
413489,
466446,
466449,
466452,
466456,
},
["Café do Mineiro"] = {
176049,
},
["Cerveja Chique do Grobo"] = {
176057,
},
["Segredos da Alfaiataria Draenoriana"] = {
176058,
},
["Mania Descontrolada"] = {
176059,
},
["Picareta de Mineração Preservada"] = {
176061,
},
["Give Ketya Shrediron Quest Credit"] = {
176063,
},
["Esporos Sinistros"] = {
176064,
},
["Ataque da Fênix"] = {
176066,
176086,
282039,
282043,
284388,
284389,
284390,
284392,
284561,
287163,
},
["De volta no tempo: Barreira do Inferno"] = {
176068,
},
["Vigia de Vida do Jogador"] = {
176073,
},
["Seguidora: Patrulheira Sombria Velonara"] = {
176075,
},
["Alvo do Mago da Torre."] = {
176076,
},
["Lançar Clarão de Luz"] = {
176077,
},
["Lançar Impor as Mãos"] = {
176078,
},
["Partidor de Ímpeto"] = {
176079,
},
["Segredos da Joalheria Draenoriana"] = {
176087,
},
["Segredos da Couraria Draenoriana"] = {
176089,
},
["Segredos da Ferraria Draenoriana"] = {
176090,
},
["Chamas da Fênix"] = {
176098,
194466,
224637,
257541,
257542,
420182,
420183,
450463,
450506,
1251907,
1251908,
},
["Seguidora: Hulda Umbralâmina"] = {
176101,
},
["Fixar-se em Maladaar"] = {
176102,
176103,
},
["Instruções"] = {
176104,
},
["Míssil Rastreador de Não Rylak"] = {
176105,
},
["Poção de Agilidade do Brigão Draenica"] = {
176107,
},
["Poção de Intelecto Draenoriana do Brigão"] = {
176108,
},
["Poção de Força Draenoriana do Brigão"] = {
176109,
},
["Transformação: Gênio"] = {
176110,
},
["Viajando no Tempo"] = {
176111,
254169,
255152,
262016,
264606,
276824,
276827,
276950,
276954,
277427,
277430,
},
["Tônico Curativo do Brigão"] = {
176114,
230038,
},
["Durocasco"] = {
176118,
326400,
},
["Areia Cortante"] = {
176119,
176461,
177462,
},
["Rajada de Facas"] = {
176120,
176122,
176135,
},
["Fogo Volátil"] = {
176121,
176123,
230031,
},
["Tiro Venenoso"] = {
176124,
},
["Atividade Vulcânica"] = {
176130,
176132,
176149,
},
["Bico-de-grão de Floretérnia"] = {
176137,
},
["Mascote da Sentinela"] = {
176140,
},
["Escória Endurecida"] = {
176141,
},
["Matar Elemental"] = {
176143,
},
["Exposto"] = {
176145,
282055,
282056,
282057,
282058,
282059,
282060,
282062,
282063,
331989,
430199,
430240,
},
["Chuva Vulcânica"] = {
176146,
176150,
},
["Sussurros da Insanidade"] = {
176151,
385481,
},
["A Fortuna Favorece os Corajosos"] = {
176153,
176154,
},
["Marcar jogadores para fila de gratuidade"] = {
176155,
},
["Martelado"] = {
176156,
},
["Vídeo Final da Introdução de Tanaan"] = {
176159,
177078,
177079,
},
["Transformação: Fogo Cruzado"] = {
176161,
},
["Aura de Seleção de Alvo do Mago da Torre"] = {
176162,
},
["Campo Congelante"] = {
176163,
176165,
176169,
},
["Runa Anciã"] = {
176164,
176216,
176229,
},
["Evocar Arauto do Caos"] = {
176166,
1262523,
},
["Desaparecer Arauto do Caos"] = {
176167,
},
["Aura de Desaparecimento do Arauto do Caos"] = {
176168,
},
["Tempestade de Fogo Magmático"] = {
176171,
176172,
176178,
176181,
176182,
176183,
},
["Fogo Cruzado"] = {
176175,
465822,
465824,
465826,
},
["Coliseum Kill Credit"] = {
176176,
176299,
},
["Espírito Heroico de Gamon"] = {
176179,
176197,
},
["Duplicar Millhouse"] = {
176180,
176196,
},
["Esmagamento Telúrico"] = {
176186,
176187,
187032,
187035,
188160,
221126,
221127,
410219,
},
["Barril Misterioso"] = {
176199,
176202,
176203,
176205,
176206,
176209,
176212,
},
["Quest Complete Fight/Kill/Salute"] = {
176200,
},
["Evocar Mok'e"] = {
176201,
},
["Ventos Congelados"] = {
176207,
176215,
},
["Rolamento Carregado"] = {
176210,
301119,
301123,
},
["Investida Carregada"] = {
176211,
},
["Estilhaço de Gelo Cosmético de Vento Congelante"] = {
176213,
},
["Potente!"] = {
176214,
},
["Chutar Cesta"] = {
176222,
},
["Enviar Prêmio de Consolação ao Perdedor"] = {
176223,
},
["Marcar para Prêmio de Consolação"] = {
176226,
},
["Tremores Secundários"] = {
176237,
176240,
178441,
194431,
194432,
375494,
},
["Definir Gatilhos de Gladiador"] = {
176239,
},
["Teleporte: Lança de Guerra"] = {
176242,
},
["Teleporte: Escudo Tonante"] = {
176248,
},
["Punhos de Madeira"] = {
176249,
},
["Estouro Telúrico"] = {
176259,
178679,
178682,
},
["Ventos de Nortúndria"] = {
176267,
193977,
204088,
},
["Golpe Peçonhento"] = {
176271,
443397,
443401,
1302841,
1302843,
1307185,
},
["Aparição Sombria Visual"] = {
176272,
},
["Águas Revivescentes"] = {
176280,
444127,
1246664,
},
["Pena de Aviana"] = {
176282,
176286,
},
["Tiro no Joelho"] = {
176284,
},
["Controller Bunny Area Trigger"] = {
176294,
},
["Golpe Estilhaçante"] = {
176296,
177182,
391470,
},
["Abrir Portas de Bombardeio!"] = {
176298,
},
["Gêiseres em Erupção"] = {
176305,
176307,
176308,
176311,
176317,
},
["Açoite Feral"] = {
176309,
},
["Placa de Aviso de Lílian"] = {
176310,
},
["Infiltrando-se entre os Sargereis"] = {
176319,
},
["Battle for Shattrath Cinematic"] = {
176320,
176321,
176323,
176880,
},
["Chave da Jaula de Ogro"] = {
176324,
},
["Pacto Atemporal"] = {
176325,
},
["Feixe de Objetivo"] = {
176329,
},
["Criar Cerveja Cuca Nubla"] = {
176348,
},
["Pó Sufocante"] = {
176354,
176355,
176361,
176368,
176370,
},
["Investida Fulgurante"] = {
176359,
176360,
176386,
176387,
176389,
176391,
233098,
375431,
375436,
375439,
375447,
375449,
375455,
375465,
375486,
},
["Bomba-relógio"] = {
176362,
176363,
176364,
176365,
176366,
176367,
177618,
206615,
206617,
206618,
212845,
1240097,
1240099,
},
["Tem Elixir Cuca Nubla"] = {
176372,
},
["Cerveja Cuca Nubla"] = {
176375,
},
["Foggy Noggin Brew (Consume Brew)"] = {
176376,
},
["Beber Cerveja Cuca Nubla"] = {
176378,
},
["Pernil Seboso"] = {
176382,
176383,
176384,
},
["Bonus Objective Credit"] = {
176385,
176423,
176448,
176450,
},
["Segundo Caneco"] = {
176390,
},
["Bela Tenda Azul e Dourado"] = {
176392,
176397,
176399,
},
["[DND]Upgrade Ring"] = {
176394,
176906,
177059,
177068,
177072,
177073,
178030,
178031,
178032,
178033,
178034,
178035,
178036,
178037,
178038,
},
["Machados de Chama Sombria"] = {
176395,
176396,
176400,
},
["Coleira Farpada"] = {
176398,
176428,
},
["Tenda de Pele de Ferro"] = {
176401,
},
["Tenda do Proscrito"] = {
176402,
},
["Molho de Chaves"] = {
176403,
176406,
},
["Tenda do Encantador"] = {
176404,
},
["Tenda de Couro Selvagem"] = {
176405,
},
["Tenda do Arquimago"] = {
176408,
},
["Tenda do Bruto"] = {
176409,
},
["Vinhas Enredantes"] = {
176410,
178118,
207908,
284458,
284476,
362183,
387038,
},
["Tenda Robusta"] = {
176411,
},
["Tenda do Cruzado"] = {
176412,
},
["Tenda Sanguinélfica"] = {
176413,
},
["Tenda Élfica"] = {
176414,
},
["Cabana do Tecemorte"] = {
176415,
},
["Cabana de Retalhos"] = {
176416,
},
["Retiro de Eluna"] = {
176417,
},
["Domínio de Orgrimmar"] = {
176418,
},
["Tenda Simples"] = {
176420,
},
["Tenda Terrivelmente Peluda"] = {
176421,
},
["Tenda da Aliança Ornada"] = {
176422,
},
["Tenda da Horda Ornada"] = {
176424,
},
["Cabana do Feiticeiro Vodu"] = {
176425,
},
["Tenda Espinhosa do Nômade"] = {
176426,
},
["Famosa Encerada do Tristão"] = {
176438,
},
["Fim dos Tempos"] = {
176439,
},
["Pira de Chama Sombria"] = {
176440,
176441,
176442,
176445,
176446,
176449,
},
["Mundo - Sem Calças, sem Cinto, sem camisa"] = {
176443,
},
["Sopro Cáustico"] = {
176444,
176707,
298768,
298769,
},
["Garras Rançosas"] = {
176451,
176454,
},
["Limpar Auras do Objetivo Bônus de Mago"] = {
176452,
},
["Clear Bonus Priest Objective Credit"] = {
176453,
},
["Atirar Maçã"] = {
176457,
277339,
277938,
1284615,
},
["Um pulso no tempo"] = {
176459,
},
["Perseverança Tola de Kyb"] = {
176460,
},
["Ondulações no Tempo"] = {
176464,
},
["Supernova Arcana"] = {
176465,
176642,
177569,
},
["Manipulação Arcana"] = {
176466,
},
["Últimos passos - Abandonar"] = {
176477,
176478,
},
["Prisão Solar"] = {
176479,
},
["Interagir com Mesa de Desenho"] = {
176480,
176723,
},
["Enfrentando Demônios: Abandonar"] = {
176481,
},
["Combinar"] = {
176482,
176483,
176484,
176485,
176486,
176487,
176488,
176489,
176490,
176491,
176791,
176934,
220454,
1250167,
1250183,
1276358,
},
["Rede Espinhosa"] = {
176502,
},
["Pedido de Mercador Draenoriano"] = {
176513,
},
["Veneno em Erupção"] = {
176515,
},
["Gerar Chamas do Feitiço"] = {
176520,
},
["Escondidos na escuridão"] = {
176523,
176524,
},
["Sombras Crescentes"] = {
176525,
176533,
},
["Vultos Sombrios"] = {
176529,
176530,
},
["Coletar Instruções"] = {
176531,
},
["Planos de Batalha Sargerei"] = {
176532,
},
["Vulto Sombrio"] = {
176534,
176536,
176541,
},
["Abrir Códice"] = {
176535,
},
["Olhos do Abismo"] = {
176537,
},
["Indicador de alcance do Olhar"] = {
176539,
},
["Garras Sombrias"] = {
176542,
183946,
183948,
183952,
260019,
307545,
310129,
314903,
314904,
315880,
315881,
321249,
337246,
373509,
374273,
436687,
443586,
443595,
},
["Evocar Emboscador da Horda de Ferro"] = {
176547,
176557,
176558,
},
["Garrison - Invasion - Assign Score Credit - Bronze"] = {
176550,
},
["Garrison - Invasion - Assign Score Credit - Silver"] = {
176551,
},
["Garrison - Invasion - Assign Score Credit - Gold"] = {
176553,
},
["Orc Male Spawn (Emerge)"] = {
176554,
176555,
},
["Cabeça a Prêmio"] = {
176556,
176562,
176564,
272295,
272296,
},
["Prevenção de Evocar Emboscador da Horda de Ferro"] = {
176561,
},
["Spawn Smoke (Spirit Lion)"] = {
176563,
},
["Seguidor: Millhouse"] = {
176571,
},
["Cosmetic - Sit Chair Low (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
176572,
},
["Visuais de Transição"] = {
176576,
176578,
176579,
176580,
176581,
176582,
176583,
176584,
},
["Guardião da Forja"] = {
176588,
},
["Toque dos Naarus"] = {
176594,
180670,
},
["Totem Fogofúria"] = {
176595,
},
["Nova de Combustão"] = {
176605,
176608,
},
["Ácido Sulfúrico"] = {
176606,
},
["Fragmento de Ferro"] = {
176607,
},
["Fragmento Corroído"] = {
176609,
},
["Fumarola"] = {
176611,
176612,
176613,
176614,
},
["Nova Santificada"] = {
176617,
176636,
176667,
1295033,
},
["Poça de Ácido Sulfúrico"] = {
176622,
176623,
},
["Golpe Estripador"] = {
176628,
176631,
},
["Lança-chamas da Rocha Negra"] = {
176632,
176653,
176686,
177381,
177627,
177908,
},
["Brutalidade Incomparável"] = {
176633,
},
["Lacerador de Carnes"] = {
176634,
176635,
},
["Investida Santificada"] = {
176637,
176638,
},
["Consolo da Forja"] = {
176644,
},
["Atração do Éter"] = {
176646,
176647,
176684,
},
["Empurrar Cadáver para a Fase de Consequência"] = {
176650,
176651,
},
["Debug"] = {
176654,
176656,
176657,
176658,
176771,
176772,
176774,
176775,
344092,
451009,
},
["Evocar Fúria de Lava"] = {
176663,
176664,
369129,
},
["Caveira Maneira"] = {
176665,
},
["Totem das Cócegas"] = {
176668,
176669,
},
["Esfera Titânica"] = {
176674,
},
["Chuva de Orbe"] = {
176675,
176677,
176680,
},
["Olho Demoníaco"] = {
176678,
},
["Escudo dos Naarus"] = {
176679,
},
["Inalar Alma"] = {
176681,
176699,
176700,
178485,
178489,
178602,
},
["Evocar Ator de Leorajh"] = {
176682,
},
["Pisada Poderosa"] = {
176683,
296691,
336666,
336667,
336668,
336669,
},
["Esmagamento Divino"] = {
176689,
176694,
},
["Divino"] = {
176690,
},
["Cristal de Defesa de Shattrath"] = {
176692,
},
["Sistema de Defesa de Shattrath"] = {
176693,
176697,
},
["Bone Fragments"] = {
176695,
},
["Seta Fantasma"] = {
176696,
},
["Tier 1 Kill Credit"] = {
176698,
},
["Corrente Direita"] = {
176703,
},
["Corrente Esquerda"] = {
176705,
},
["Evocar Cristal de Defesa de Shattrath"] = {
176706,
},
["Estrelas de Ferro Explosivas"] = {
176714,
},
["Estrela de Ferro Explosiva"] = {
176717,
176746,
177472,
},
["Aura de Guinchado"] = {
176744,
},
["Redemoinho Negro"] = {
176750,
},
["Cristal"] = {
176751,
176752,
176754,
176757,
176769,
176770,
176861,
176862,
176863,
195987,
423967,
1243781,
1246077,
},
["A Lâmina Ardente"] = {
176755,
},
["Rolador de \"Tronco\" Goren"] = {
176759,
},
["Rolador da Estrela de Ferro"] = {
176762,
},
["Impacto!"] = {
176763,
},
["Pedra do Campeão"] = {
176764,
},
["Estouro Volátil!"] = {
176765,
},
["Reconvocação Arriscada"] = {
176766,
},
["Campo Energético"] = {
176778,
230292,
245082,
},
["ALERTA!"] = {
176781,
},
["Energia da Vida"] = {
176783,
177479,
178073,
},
["Campo de Dor"] = {
176784,
},
["Salva Alma"] = {
176785,
176787,
},
["Espelho d'Alma"] = {
176788,
176789,
},
["Portal: Ashran"] = {
176792,
},
["Energia do Rejuvenescimento"] = {
176793,
177480,
},
["Coletar Comida"] = {
176797,
},
["Bênção dos Espíritos"] = {
176798,
},
["Colisão Ígnea"] = {
176800,
176803,
176804,
},
["Quest Complete: 37318"] = {
176801,
},
["Quest Accept: 37318"] = {
176808,
},
["Cutucar"] = {
176821,
310063,
310072,
395021,
417930,
422595,
422668,
422669,
},
["Memória dos ancestrais"] = {
176832,
},
["Generic Play Temp Mono"] = {
176834,
},
["Temporizador de Música de Destino de Karabor"] = {
176835,
178705,
},
["Sem Martelo"] = {
176839,
},
["Quantidade de Recompensa de Missão de Joalheria"] = {
176844,
},
["Esporos"] = {
176847,
405648,
405649,
1294524,
},
["Spray de Esporos"] = {
176848,
333832,
},
["Batida Malefícia"] = {
176851,
176852,
176854,
176855,
},
["Hiper"] = {
176853,
},
["Vinhas Monstruosas"] = {
176856,
176857,
176858,
176860,
},
["Ira do Céu"] = {
176866,
176867,
176868,
176870,
176871,
421558,
},
["Revolta Implacável"] = {
176869,
},
["Exibir Quinta Pista"] = {
176872,
},
["Horror dos Tensores"] = {
176873,
},
["Visão do Ciclope"] = {
176876,
},
["Guarnição - Atacar - Luz Ambiente - Ogros"] = {
176877,
},
["Tum-tum"] = {
176878,
},
["Cura Cáustica"] = {
176879,
},
["Emblema Turbulento"] = {
176881,
},
["Cristal de Concentração Turbulento"] = {
176882,
},
["Frasco de Toxina Turbulento"] = {
176883,
},
["Relíquia da Falsidade Turbulento"] = {
176884,
},
["Selo do Desafio Turbulento"] = {
176885,
},
["Fixar-se em Yrel"] = {
176886,
},
["Carta Furiosa da CervaFest"] = {
176887,
},
["Tabuleiro de Hearthstone"] = {
176888,
},
["Card de Hearthstone Dourado: Lorde Jaraxxus"] = {
176889,
},
["Mão Vitoriosa"] = {
176890,
},
["Evocar Espeto"] = {
176893,
235342,
},
["Diário de Farondis"] = {
176894,
177080,
},
["Bandeira de Vitória da Aliança"] = {
176895,
},
["Bandeira da Vitória da Horda"] = {
176896,
},
["Bandeira da Vitória do Senhor da Guerra"] = {
176897,
},
["Gnomobulação"] = {
176898,
},
["Estandarte do Gladiador"] = {
176899,
176900,
},
["Estandarte do Senhor da Guerra"] = {
176901,
},
["Insensatez de Chiabangue"] = {
176903,
},
["Item - Attacks Proc Mastery [Fizzlebang's Folly]"] = {
176904,
},
["Bomba Brilhante Supergrudenta"] = {
176905,
},
["Decontamination Credit"] = {
176908,
},
["Pulseira Bajherica"] = {
176912,
},
["Item - Attacks Proc Strength [Bajheric Bangle]"] = {
176913,
},
["Hibiscos Espinhento Floreterno"] = {
176914,
},
["Item - Attacks Proc Haste [Everblooming Thorny Hibiscus]"] = {
176915,
},
["Adaga Serrilhada"] = {
176916,
},
["Quebra-cabeça Eterno de Pajeet-Nov"] = {
176917,
},
["Item - Attacks Proc Agility [Pajeet-Nov's Perpetual Puzzle]"] = {
176918,
},
["Senhor das Feras Darmac de Véu de Inverno"] = {
176919,
},
["Dobraflamas Ka'graz de Véu de Inverno"] = {
176920,
},
["O Carniceiro Feliz"] = {
176921,
},
["Comandante Tharbek de Véu de Inverno"] = {
176922,
},
["Ner'zhul de Véu de Inverno"] = {
176923,
},
["Oshir de Véu de Inverno"] = {
176924,
},
["Gug'rokk de Véu de Inverno"] = {
176925,
},
["Atalmas Nyami de Véu de Inverno"] = {
176926,
},
["Estátua de Elekk de Bronze"] = {
176928,
},
["Item - Attacks Proc Versatility [Bronzed Elekk Statue]"] = {
176930,
},
["Presa Formidável"] = {
176935,
},
["Item - Attacks Proc Mastery [Formidable Fang]"] = {
176936,
},
["Relíquia de Sangue Formidável"] = {
176937,
},
["Item - Attacks Proc Haste [Formidable Relic of Blood]"] = {
176938,
},
["Jarro da Ruína Formidável"] = {
176939,
},
["Item - Attacks Proc Mastery [Formidable Jar of Doom]"] = {
176940,
},
["Orbe de Putrescência Formidável"] = {
176941,
},
["Item - Attacks Proc Mastery [Formidable Orb of Putrescence]"] = {
176942,
},
["Incensário da Fé Formidável"] = {
176943,
},
["Item - Attacks Proc Haste [Formidable Censer of Faith]"] = {
176944,
},
["Delvar Punho de Ferro"] = {
176948,
},
["Patrulheira Kaalya"] = {
176949,
},
["Rangari Chel"] = {
176950,
},
["Roona"] = {
176951,
},
["Artífice Romuul"] = {
176952,
},
["Vindicante Onaala"] = {
176953,
},
["Artífice Andren"] = {
176954,
},
["Conchita Pakita"] = {
176955,
},
["Qiana Umbraluna"] = {
176956,
},
["Daleera Presa Lunar"] = {
176957,
},
["Rulkan"] = {
176958,
},
["Fiona"] = {
176959,
},
["Almirante Taylor"] = {
176960,
},
["Defensora Illona"] = {
176961,
},
["Almôndega"] = {
176962,
231702,
},
["Dagg"] = {
176963,
},
["Nat Pagle"] = {
176964,
},
["Arquimago Vargoth"] = {
176965,
},
["Pilarco, o Sempre-verde"] = {
176966,
},
["Aknor Trazaço"] = {
176967,
},
["Tormmok"] = {
176969,
},
["Blook"] = {
176970,
},
["Millhouse Manavento"] = {
176971,
220213,
},
["Lantresor da Lâmina"] = {
176972,
},
["Juba d'Ouro"] = {
176973,
},
["Grânulo da Montanha"] = {
176974,
},
["Abu'gar"] = {
176975,
},
["Item - Attacks Proc Versatility [Mote of the Mountain]"] = {
176976,
},
["Croman"] = {
176977,
},
["Cogumelo Vivo Imaculado"] = {
176978,
},
["Item - Attacks Proc Critical Strike [Immaculate Living Mushroom]"] = {
176979,
},
["O coração da fúria"] = {
176980,
},
["Item - Attacks Proc Haste [Heart of the Fury]"] = {
176981,
},
["Ídolo Coração de Pedra"] = {
176982,
},
["Item - Attacks Proc Critical Strike [Stoneheart Idol]"] = {
176983,
},
["Medalhão do Impositor Cordisnero"] = {
176984,
},
["Kimzi Beliscapito"] = {
176985,
},
["Kurakk"] = {
176986,
},
["Item - Attacks Proc Haste [Blackheart Enforcer's Medallion]"] = {
176987,
},
["Sacerdote da Garra Ishaal"] = {
176988,
},
["Ziri'ak"] = {
176990,
},
["Leorajh"] = {
176991,
},
["Deliciotron 8000"] = {
176992,
},
["Atalmas Tuulani"] = {
176993,
},
["Ahm"] = {
176994,
},
["Leeroy Jenkins"] = {
176996,
},
["Choluna"] = {
176997,
},
["Tessália Corvina"] = {
176998,
235500,
235501,
235502,
235503,
239109,
239110,
292100,
},
["Alexei Barov"] = {
176999,
},
["Weldon Barov"] = {
177000,
},
["Magali Xique-xique"] = {
177002,
},
["Glirin"] = {
177003,
},
["Maguula, o Pugilista"] = {
177005,
},
["Espírito de Ohrra Ossudo"] = {
177006,
},
["Rangari Erdanii"] = {
177007,
},
["Clérigo Maluuf"] = {
177008,
},
["Karg Fúria Sangrenta"] = {
177009,
},
["Professor Impacto Vil"] = {
177010,
},
["Buscalva Rukaryx"] = {
177011,
},
["Ossorriso"] = {
177012,
},
["Vindicante Heluun"] = {
177013,
},
["Patrulheira Sombria Velonara"] = {
177014,
},
["Hulda Umbralâmina"] = {
177015,
},
["Magíster Krelas"] = {
177017,
},
["Magíster Serena"] = {
177018,
},
["Vivianne"] = {
177019,
},
["Lokra"] = {
177020,
},
["Mestra de Espadas Na'Shra"] = {
177021,
},
["Caçador de Gronns Rokash"] = {
177022,
},
["Mulverick"] = {
177024,
},
["Ka'la"] = {
177025,
},
["Olin Courumbra"] = {
177027,
},
["Caçador Sombrio Rala"] = {
177028,
},
["Kaz, a Guinchadora"] = {
177029,
},
["Benjamin Colares"] = {
177030,
},
["Aeda Brilhalvo"] = {
177031,
},
["Troféu Espinha do Dragão Carnudo"] = {
177035,
},
["Item - Attacks Proc Haste [Meaty Dragonspine Trophy]"] = {
177036,
},
["Velen's Memorial [INTERNAL ONLY]"] = {
177037,
},
["Destino Equilibrado"] = {
177038,
},
["Item - Attacks Proc Mastery [Balanced Fate]"] = {
177039,
},
["Pulsação de Tectus"] = {
177040,
},
["Item - Attacks Proc Critical Strike [Tectus' Beating Heart]"] = {
177041,
},
["Espíritos Gritantes"] = {
177042,
},
["Segredos do Encantamento Draenoriano"] = {
177043,
},
["Item - Attacks Proc Mastery [Screaming Spirits]"] = {
177044,
},
["Segredos da Escrivania Draenoriana"] = {
177045,
},
["Alma Ululante"] = {
177046,
215710,
215712,
},
["Item - Attacks Proc Critical Strike [Howling Soul]"] = {
177047,
},
["Item - Attacks Proc Haste [Instability]"] = {
177052,
},
["Olho Observador"] = {
177053,
297314,
297316,
297811,
297843,
359625,
},
["Segredos da Engenharia Draenoriana"] = {
177054,
},
["Item - Attacks Proc Versatility [Gazing Eye]"] = {
177055,
},
["Fornalha Explosiva"] = {
177056,
188252,
192039,
194487,
194522,
375510,
},
["Item - Attacks Proc Mastery [Blast Furnace]"] = {
177057,
},
["Wives and Family [INTERNAL ONLY]"] = {
177058,
},
["Hisquitic Hisquic"] = {
177060,
},
["Item - Attacks Proc Spirit [Squeak Squeak]"] = {
177062,
},
["Item - Attacks Proc Critical Strike [Elemental Shield]"] = {
177064,
},
["Tier 3 Kill Credit"] = {
177069,
},
["Detonando"] = {
177070,
189132,
189134,
189135,
189137,
},
["Derramando Escória"] = {
177083,
},
["Item - Proc Mastery"] = {
177085,
177098,
},
["Desinfetando"] = {
177086,
1284159,
},
["Vapor Limpador"] = {
177087,
},
["Arremesso de Adaga Rápido"] = {
177094,
},
["Vigor do Mestre Forjador"] = {
177096,
},
["Pancadas Marteladoras"] = {
177099,
},
["Rachaduras!"] = {
177103,
},
["Special - Expansion Post-Launch Patch Quest Launch [DND] - JSB"] = {
177111,
},
["Aura de Tiro Puro"] = {
177112,
},
["Convocar Fera"] = {
177129,
177136,
178409,
261913,
261919,
},
["Pureza Divina"] = {
177146,
},
["Salto do Gladiador"] = {
177148,
177149,
177151,
},
["Grito Estrondoso"] = {
177150,
},
["Rapidez do Assolador"] = {
177153,
177156,
177162,
},
["Remédio Selvagem"] = {
177154,
},
["Chute CABULOSO!"] = {
177157,
},
["Incandescência do Arquimago"] = {
177159,
177160,
177161,
},
["Item - Efeito secundário dos ataques da Incandescência do Arquimago"] = {
177163,
},
["Bênção de Kor'lok"] = {
177164,
},
["Turbilhão de Lâmina"] = {
177165,
177167,
177465,
177473,
177547,
178795,
178796,
178797,
178798,
},
["Item - Efeito secundário dos ataques do Incandescência Maior do Arquimago"] = {
177171,
},
["Incandescência Maior do Arquimago"] = {
177172,
177175,
177176,
},
["Pisão no Tempo"] = {
177179,
},
["Lançar Quebramundo"] = {
177183,
177184,
177186,
},
["Cuspe Sulfúrico"] = {
177185,
},
["Quebramundo"] = {
177187,
},
["Técnica de Espadachim"] = {
177189,
},
["Morketh Lâmina Uivante"] = {
177190,
},
["Miall"] = {
177191,
},
["Medalhão do Defensor Sha'tari"] = {
177192,
},
["Defensora Sha'tari"] = {
177193,
177194,
177195,
},
["Gerar Cosmético de Elemental de Magma"] = {
177196,
178451,
},
["Bandeira de Provocação Contra a Aliança"] = {
177197,
},
["Bandeira de Provocação Contra a Horda"] = {
177198,
},
["Bandeira de Provocação Contra o Senhor da Guerra"] = {
177199,
},
["Bandeira de Provocação da Aliança"] = {
177200,
},
["Bandeira de Provocação da Horda"] = {
177201,
},
["Bandeira de Provocação do Senhor da Guerra"] = {
177202,
},
["Marca do Caçador de Cabeças"] = {
177203,
},
["Evocar Morcego Companheiro"] = {
177204,
},
["Criar Demolidor Sobrecarregado"] = {
177205,
},
["Caminho do Caos"] = {
177206,
},
["Camuflagem Botani"] = {
177207,
},
["Criar Máquina de Cerco Sobrecarregada"] = {
177208,
},
["Caminho das Chamas do Caos"] = {
177211,
},
["Quimerinha Albina"] = {
177212,
},
["Caminho de Chamas"] = {
177214,
201909,
210621,
},
["Filhote de Kaliri"] = {
177215,
},
["Vaca Pigmeia"] = {
177216,
},
["Tortuguito"] = {
177217,
},
["Talbuque Jovem"] = {
177218,
},
["Casquinho"] = {
177219,
},
["Luz de Netaira"] = {
177220,
184978,
},
["Zéfiro Encrenqueiro"] = {
177221,
},
["Gelíneo Brincalhão"] = {
177222,
},
["Enguiazinha Choquelisa"] = {
177223,
},
["Petríneo Gargalhante"] = {
177224,
},
["Chamas Risonhas"] = {
177225,
},
["Broto de Cardossarça"] = {
177226,
},
["Kaliri do Fogo Solar"] = {
177227,
},
["Escorpídeo Ferrão Mortal"] = {
177228,
},
["Quitino Casca-de-areia"] = {
177229,
},
["Fogucho"] = {
177230,
},
["Calopunho Falso"] = {
177231,
},
["Argi"] = {
177232,
},
["Trombalhão"] = {
177233,
},
["Grommloc"] = {
177234,
},
["Bodinho Barrancudo"] = {
177235,
},
["Aranita Teia de Chamas"] = {
177236,
},
["Rastejareia Conchalume"] = {
177237,
},
["Serpente Óssea"] = {
177238,
},
["Tintoso"] = {
177239,
},
["Polvilho"] = {
177240,
},
["Poró"] = {
177241,
},
["Barnabé"] = {
177242,
},
["Capitão Bico"] = {
177243,
},
["Pexera"] = {
177244,
},
["Chamas do Caminho de Chamas"] = {
177245,
},
["Máquina de Cerco Sobrecarregada"] = {
177246,
},
["Demolidor Sobrecarregado"] = {
177247,
},
["Soco no Estômago"] = {
177248,
},
["Abandonar missão de Cenário"] = {
177249,
},
["Sapatos de Treinamento"] = {
177250,
},
["Criar Apito"] = {
177251,
177252,
177253,
177254,
177255,
177256,
},
["Rodas de Treinamento"] = {
177257,
},
["Cabeça de Ogro Gigante"] = {
177258,
},
["Ácido Horrível"] = {
177260,
},
["Redirecionamento Mágico"] = {
177261,
284264,
},
["Cortar Alma"] = {
177262,
227070,
227293,
227294,
},
["Tecer Alma"] = {
177263,
},
["Agilidade dos Arakkoas"] = {
177265,
},
["Punhalada pelas Costas Aprimorada"] = {
177266,
319949,
},
["Proclamação Heroica"] = {
177267,
},
["Tiro Certeiro"] = {
177269,
211327,
235837,
241066,
270506,
279538,
288613,
321293,
},
["Floretérnia"] = {
177270,
392167,
1244286,
1244315,
1244331,
1244341,
1244470,
},
["Corta Membros"] = {
177271,
177577,
},
["Defesa Titânica"] = {
177272,
},
["Hidro-esmagador 10000"] = {
177275,
177276,
177277,
},
["Feitiço 1"] = {
177294,
},
["Feitiço 2"] = {
177295,
},
["Feitiço 3"] = {
177296,
},
["Reino do Caos"] = {
177297,
244061,
244620,
},
["Feitiço 5"] = {
177298,
},
["Feitiço 6"] = {
177299,
},
["Feitiço 7"] = {
177300,
},
["Usar efígie"] = {
177301,
},
["Criar Efígie"] = {
177302,
},
["Suco de Umbrósia"] = {
177304,
},
["Lanterna do Caos"] = {
177305,
},
["Canhão Anti-bicho"] = {
177309,
},
["Aura de Diálogo Ancestral"] = {
177313,
},
["AoE - Dummy - 60"] = {
177316,
},
["Camera Shake - Large"] = {
177317,
201795,
201797,
209055,
},
["Explosão de Rocha"] = {
177318,
380485,
380487,
380557,
381298,
383460,
383461,
383462,
386352,
386360,
386381,
389284,
389555,
397725,
1228449,
1228462,
1228473,
1229341,
1230365,
1230480,
1303963,
},
["Bruma da Cachoeira"] = {
177321,
},
["TEST - DND"] = {
177322,
177323,
177324,
177325,
177326,
177327,
},
["Quest Complete - Ping Questgiver"] = {
177329,
},
["Olho de Shirrak"] = {
177342,
},
["On Abandon \"On Ebon Wings\""] = {
177343,
},
["Award Loot - PvP - Skirmish - Winner"] = {
177346,
},
["Award Loot - PvP - Skirmish - Loser"] = {
177347,
},
["Evocar Cogumelo Selvagem"] = {
177348,
177349,
},
["Queima gloriosa"] = {
177354,
},
["Remover Ilusão"] = {
177355,
},
["Gatilho de Ferro Verdadeiro"] = {
177363,
},
["Estriamento da Rocha Negra"] = {
177364,
},
["Visual de geração de Dessicar"] = {
177372,
},
["Repair [DNT]"] = {
177373,
},
["Activate [DNT]"] = {
177382,
177383,
177384,
177385,
227105,
},
["Lower Crucible Ready [DNT]"] = {
177386,
177387,
},
["Blast Wave [DNT]"] = {
177388,
},
["Torment [DNT]"] = {
177389,
},
["Artefatos Coletados"] = {
177393,
},
["Loading [DNT]"] = {
177397,
},
["[DO NOT LOCALIZE] Irrefutable Challenge Test"] = {
177398,
},
["[DO NOT LOCALIZE] Irrefutable Challenge Effect"] = {
177401,
},
["No Activation [DNT]"] = {
177408,
},
["Grito 01 do Pilar de Fogo"] = {
177411,
},
["Grito 02 do Pilar de Fogo"] = {
177412,
},
["Grito 03 do Pilar de Fogo"] = {
177413,
},
["Grito Empalador"] = {
177414,
},
["Grito de Impulso Berserker"] = {
177415,
},
["_JKL Invisible test aura23"] = {
177418,
},
["Feitiço Alvejador Armadilha Congelante"] = {
177419,
},
["Forma de Corvo"] = {
177425,
187983,
229645,
},
["Guarnição - Evocar Raio, MUITOS"] = {
177426,
},
["Forma de Dragão"] = {
177428,
306556,
419117,
1240864,
},
["Feather Fall"] = {
177430,
},
["Contained [DNT]"] = {
177434,
178719,
178720,
178721,
178722,
178723,
178724,
178725,
178726,
178727,
178728,
378388,
},
["Guarnição - Remover Seguidor em Ronda"] = {
177435,
},
["Cúpula do Áugure Sombrio"] = {
177437,
},
["Assobio de Montaria em Treinamento: Talbuque"] = {
177440,
},
["Assobio de Montaria em Treinamento: Fenoceronte"] = {
177441,
},
["Assobio de Montaria em Treinamento: Javali"] = {
177442,
},
["Assobio de Montaria em Treinamento: Fera-do-rio"] = {
177443,
},
["Assobio de Montaria em Treinamento: Elekk"] = {
177444,
},
["Assobio de Montaria em Treinamento: Lobo"] = {
177445,
},
["Evocar Areias do Tempo"] = {
177447,
177448,
177463,
177620,
},
["Estudar Diagrama - Trapaça exclusiva de nível máximo"] = {
177449,
},
["Cancelar Bétulus"] = {
177450,
},
["Max Level Cheater Realm Aura - ONLY MAX LEVEL BETA (JP3)"] = {
177451,
},
["Award Loot - PvP - Battleground - Loser - Silver"] = {
177453,
},
["Respeitado pelos Elfos dos Jardins Submersos"] = {
177456,
},
["Kill Credit 1"] = {
177457,
},
["Rito Final"] = {
177459,
266207,
},
["Garrison - Attack - Summon Wounded Defender Kill Credit"] = {
177464,
},
["Kill Credit 2"] = {
177468,
},
["Kill Credit 3"] = {
177469,
},
["Cutucar Gigante com Vara Curta: Aura Guardiã do Dhow Sonolento - Sucesso"] = {
177471,
},
["Curador"] = {
177474,
230325,
},
["Loading End [DNT]"] = {
177482,
},
["Garrison - Attack - Summon Hungry Goren Kill Credit"] = {
177486,
},
["Chão Estilhaçado"] = {
177487,
},
["Tintura do Gak Mercúrio"] = {
177488,
177821,
},
["Avatar de Terokk Visual"] = {
177490,
},
["Cerveja de Gengibre de Jaluk"] = {
177491,
177841,
},
["Tracking Quest - See Qiana Moonshadow - Follower Quest (Complete Quest)"] = {
177492,
},
["Tracking Quest - See Qiana Moonshadow - Follower Quest (Clear Quest)"] = {
177493,
},
["Aguardente do Malandro"] = {
177495,
},
["Sidra Envelhecida de Grom'kar"] = {
177496,
177836,
},
["Kill Credit: Use Banner"] = {
177498,
},
["Evocar Qiana Umbraluna - Introdução da Guarnição - Completar Delegação de Draenor "] = {
177499,
},
["Trigger Multispells - Complete quest - 34692 (Delegating on Draenor)"] = {
177500,
},
["Bônus de Saque de Karrath Carpunhal"] = {
177503,
},
["Saque de Bônus do Açougueiro"] = {
177504,
},
["Saque Bônus de Tectus"] = {
177505,
},
["Saque Frondísporo"] = {
177506,
},
["Saque Bônus dos Ogrons Gêmeos"] = {
177507,
},
["Bônus de Saque de Ko'ragh"] = {
177508,
},
["Bônus de Saque do Imperador Mar'gok"] = {
177509,
},
["Bônus de Saque de Gruul"] = {
177510,
},
["Saque de Bônus de Comeferro"] = {
177511,
},
["Saque de Bônus da Fornalha Explosiva"] = {
177512,
},
["Bônus de saque de Hans'gar e Franzok"] = {
177513,
},
["Bônus de Saque da Dobraflamas Ka'graz"] = {
177515,
},
["Bônus de Saque de Kromog"] = {
177516,
},
["Saque do Bônus do Senhor das Feras Darmac"] = {
177517,
},
["Bônus de Saque do Operador Thogar"] = {
177518,
},
["Saque Bônus das Damas de Ferro"] = {
177519,
},
["Saque de Bônus de Mão Negra"] = {
177520,
},
["Bônus de Karrath Carpunhal"] = {
177521,
},
["Bônus do Açougueiro"] = {
177522,
},
["Bônus de Tectus"] = {
177523,
},
["Bônus Frondísporo"] = {
177524,
},
["Bônus dos Ogrons Gêmeos"] = {
177525,
},
["Bônus de Ko'ragh"] = {
177526,
},
["Bônus do Imperador Mar'gok"] = {
177528,
},
["Bônus de Gruul"] = {
177529,
},
["Bônus de Comeferro"] = {
177530,
},
["Bônus da Fornalha Explosiva"] = {
177531,
},
["Bônus de Hans'gar e Franzok"] = {
177533,
},
["Bônus da Dobraflamas Ka'graz"] = {
177534,
},
["Bônus de Kromog"] = {
177535,
},
["Bônus do Senhor das Feras Darmac"] = {
177536,
},
["Bônus do Operador Thogar"] = {
177537,
},
["Bônus das Damas de Ferro"] = {
177538,
},
["Bônus de Mão Negra"] = {
177539,
},
["Cutucar Gigante com Vara Curta: Evocar Dhow Sonolento - Sucesso"] = {
177540,
},
["Cultivar Fera de Gavinhas"] = {
177541,
177542,
},
["Iyun Pústula"] = {
177543,
177544,
177545,
},
["Unguento Curativo"] = {
177563,
177564,
342277,
},
["Picada Nociva"] = {
177575,
313744,
},
["Toxina  do Sangue"] = {
177576,
},
["Comer Elekk"] = {
177580,
},
["Capturar os Espíritos Revividos"] = {
177583,
},
["Capturar Espírito Revivido"] = {
177584,
},
["Espíritos Revividos Capturados"] = {
177585,
},
["Guarnição - Atacar - Som de Geração de Tanque de Chamas"] = {
177588,
},
["Magma Channeling [INTERNAL ONLY]"] = {
177589,
},
["Clareza Súbita"] = {
177594,
},
["Virada da Sorte"] = {
177597,
367464,
},
["Evocar Estilhaço de Gelo"] = {
177598,
177599,
},
["Evocar Máquina Voadora Portátil"] = {
177610,
177611,
},
["100X 99 Moeda de Devolução da Horda"] = {
177612,
},
["Areias do Tempo Inferiores"] = {
177619,
},
["Fazer desaparecer Bombas-relógio"] = {
177624,
},
["Evocar Lança-chamas"] = {
177628,
},
["Lança-chamas Superaquecido"] = {
177635,
177636,
},
["Flecha Ardente"] = {
177641,
177642,
177644,
},
["Alfa"] = {
177646,
},
["Feitiço 8"] = {
177648,
},
["Feitiço 9"] = {
177649,
},
["Estouro Nóxio"] = {
177652,
},
["Musgo Borbulhante"] = {
177653,
},
["Disfarce de Guerreira Kor'kron"] = {
177655,
},
["Disfarce de Soldado da Infantaria Kor'kron"] = {
177656,
177657,
},
["Jump Down [DNT]"] = {
177662,
177663,
1241960,
},
["Poder do Gladiador"] = {
177666,
},
["Fumigação"] = {
177669,
},
["Fumigar"] = {
177670,
},
["Submersão do Verme das Rochas"] = {
177694,
},
["Ga'nar Holds Skulls [INTERNAL ONLY]"] = {
177697,
},
["Investida da Aliança"] = {
177701,
},
["Investida da Horda"] = {
177702,
},
["Curar Árvore"] = {
177703,
},
["Guarnição - Cosmético - Humano - Acessório"] = {
177706,
},
["Lord Blastington's Scope of Doom (DND)"] = {
177707,
},
["Mirror Scope (DND)"] = {
177708,
},
["Mina de Escória Explosiva"] = {
177710,
177711,
177712,
177727,
177729,
177730,
177817,
},
["Memory A"] = {
177715,
},
["Explosive Slag Mine Kill Credit"] = {
177716,
},
["Canalização de Farondis"] = {
177720,
},
["Sem Ossos Quebrados"] = {
177721,
},
["Águas Encantadas"] = {
177722,
298347,
},
["Memory A: Triggered Scene"] = {
177723,
},
["Durotan's Discarded Axe [INTERNAL ONLY]"] = {
177724,
},
["Debug - Garrison - Push Advert - Tour Guide"] = {
177726,
},
["Memory B"] = {
177728,
},
["Água Agitada"] = {
177731,
177732,
177733,
177734,
1245333,
1245382,
},
["Bandeira da Vitória"] = {
177739,
177759,
},
["Doug Test - Script"] = {
177747,
},
["Durability Loss Reduction (Road of Glory)"] = {
177748,
},
["Awbee's Player Ping"] = {
177753,
},
["Evocar Farondis"] = {
177755,
177816,
178100,
},
["Give Iyu Quest Credit"] = {
177758,
},
["Evocar Murloc"] = {
177765,
296391,
1292066,
1292068,
},
["Ga'nar's Discarded Axe [INTERNAL ONLY]"] = {
177770,
},
["Farondis/Idri Aura Guardiã"] = {
177771,
},
["Defense [DNT]"] = {
177773,
177774,
},
["Varredor de Arena"] = {
177776,
},
["Insígnia da Lança de Vol'jin"] = {
177780,
},
["Insígnia da Vanguarda de Wrynn"] = {
177781,
},
["Ventilador de Chamas"] = {
177785,
260340,
269847,
269849,
305710,
307115,
307117,
307129,
},
["Cancel Ga'nar Invisibility [INTERNAL ONLY]"] = {
177786,
},
["Abrir Carregamento de Pelegos PNJ L1"] = {
177787,
},
["Evocar Semente de Mandrágora"] = {
177788,
},
["Memory C"] = {
177789,
},
["Memory D"] = {
177798,
},
["Posto Avançado Lança de Guerra para Bastilha Escudo Tonante"] = {
177801,
},
["Impacto de Varredor de Arena"] = {
177802,
},
["Chama da Fornalha"] = {
177806,
},
["Abrir Carregamento de Pelegos PNJ L2"] = {
177808,
},
["Abrir Carregamento de Couro PNJ L2"] = {
177809,
},
["Abrir Carregamento de Carne PNJ L2"] = {
177810,
},
["Abrir Carregamento de Couro PNJ L1"] = {
177811,
},
["Abrir Carregamento de Carne PNJ L1"] = {
177812,
},
["Evocar Hulk"] = {
177818,
},
["Encomenda de Carne 1"] = {
177827,
},
["Encomenda de Carne 2"] = {
177828,
},
["Encomenda de Peles 1"] = {
177829,
},
["Destilaria de Aguardente do Malandro"] = {
177830,
},
["Encomenda de Peles 2"] = {
177831,
},
["Encomenda de Couro 1"] = {
177832,
},
["Encomenda de Couro 2"] = {
177833,
},
["Activate Esence Font (CustomSpell01: Start)"] = {
177834,
},
["Activate Esence Font (CustomSpell01: Stop)"] = {
177835,
},
["Guarnição - Atacar - Infiltrador da Aliança"] = {
177842,
},
["Quebrar Ovo"] = {
177853,
227306,
},
["Brasas ao Vento"] = {
177854,
177855,
177856,
177858,
177859,
177860,
},
["Comer Fruta Caudacardo"] = {
177857,
},
["Sangue Sulfuroso"] = {
177866,
177873,
},
["Boss Whalebelly's in Charge: Summon Boss Whalebelly"] = {
177867,
},
["Boss Whalebelly's in Charge: Summon Bildgerudder"] = {
177868,
},
["Ritual of Siphoning [DNT]"] = {
177870,
177871,
177872,
},
["O Lobo de Ferro: Desaparecimento Fásico do Lançamento da IA"] = {
177875,
},
["Cuspir Raio"] = {
177885,
},
["Enfrentando Controle"] = {
177889,
},
["Chute da Chama Ascendente"] = {
177891,
},
["Ritual of Destruction [DNT]"] = {
177893,
177894,
177895,
177899,
},
["Destranca a Jaula de Ogro"] = {
177897,
},
["Spawn [DNT]"] = {
177903,
1227896,
1255222,
},
["Chão Elétrico"] = {
177904,
178601,
},
["Revestimento Tóxico"] = {
177905,
177906,
},
["Power Growth [DNT]"] = {
177907,
},
["Garrison - Attack - Victory Sound (Music) - Alliance"] = {
177910,
},
["Power Down [DNT]"] = {
177913,
},
["Evocar Pedroso"] = {
177914,
},
["Evocar Pedroca"] = {
177915,
},
["Evocar Pedrinho"] = {
177916,
},
["Pilar de Poder"] = {
177921,
177923,
177924,
},
["Libertar Escravos"] = {
177922,
222235,
},
["Prender com Correntes"] = {
177925,
},
["Evocar Tronco de Escravo"] = {
177926,
},
["Priest Chakra Yellow Spawn Spell Cosmetic"] = {
177927,
},
["Resíduo de Sombra"] = {
177929,
181205,
181208,
191453,
},
["Purificados pelo fogo"] = {
177930,
177933,
},
["Transmissor de Missivas"] = {
177936,
},
["Cancelar Aura de Mina de Escória"] = {
177937,
},
["Mapa Estelar"] = {
177938,
},
["Controlador de Dublagem"] = {
177947,
},
["Empower [DNT]"] = {
177948,
177953,
177954,
177955,
},
["Abrindo Porta Enferrujada da Câmara"] = {
177956,
},
["Empowered [DNT]"] = {
177957,
},
["Garrison - Attack - Ogron Intro Sound (Ogre Boss)"] = {
177961,
},
["Tropicão e Surra"] = {
177962,
177964,
177965,
},
["Superimage [DNT]"] = {
177963,
177966,
177967,
177971,
},
["Garrison - Attack - Void Intro Sound (Shadowmoon Boss)"] = {
177968,
},
["Recomposição Primeva"] = {
177969,
},
["Garrison - Attack - Infernal Intro Sound (Shadow Council Boss)"] = {
177970,
},
["Aprender Táxi: Mirante Floretérnia"] = {
177973,
},
["Garrison - Attack - Gronn Intro Sound (Breakers Boss)"] = {
177974,
},
["Visual de Feitiço de Relíquia"] = {
177977,
},
["Guarnição - Atacar - Som Introdutório de Verme Carniceiro"] = {
177979,
},
["Parada de Táxi de Ashran 04"] = {
177980,
},
["Nagrand 6.0:JP3 - Launch Quest - News for Nixxie (Alliance)"] = {
177981,
},
["Whirlwind Prototype"] = {
177982,
178962,
178979,
178980,
179086,
188933,
},
["Vault Door Knockback E"] = {
177984,
},
["Garrison - Attack - Genesaur Intro Sound (Primals Boss)"] = {
177985,
},
["Eletricidade da Porta da Câmara"] = {
177987,
},
["Garrison - Attack - Wolf Intro Sound (Iron Horde Boss)"] = {
177988,
},
["Kill Credit - Nagrand 6.0:JP3 - Broken Precipice - Brokyo's Prized Possession"] = {
177989,
},
["Forçar grupo a iniciar conversa"] = {
177995,
},
["Ashran Taxi Stop 03"] = {
177997,
},
["Ashran Taxi Stop 02"] = {
177998,
},
["Ashran Taxi Stop 01"] = {
177999,
},
["Ashran Taxi Stop 00"] = {
178000,
},
["Ashran Taxi Stop 05"] = {
178001,
},
["Ashran Taxi Stop 06"] = {
178002,
},
["Chefe do Depósito 1 Diálogo 01"] = {
178004,
},
["Chefe do Depósito 1 Diálogo 02"] = {
178005,
},
["Lava Burst Prototype"] = {
178009,
},
["Lightning Bolt Prototype"] = {
178010,
},
["Guarnição - Ataque - Som de Intro - Aldeão Aterrorizado, Homem da Horda"] = {
178014,
},
["Forçar Lançamento de Presavalha"] = {
178016,
},
["Evocar Presavalha"] = {
178017,
},
["Evento: Coletar Minério Potencializado"] = {
178019,
},
["Evento: Espíritos Revividos"] = {
178020,
},
["Evento: Chamas Ôgricas"] = {
178021,
},
["Evento: Corrida no Estádio"] = {
178022,
},
["Sem Olhos"] = {
178027,
},
["Memory D: See Azshara"] = {
178029,
},
["Kill Credit [INTERNAL ONLY]"] = {
178041,
},
["Reproduzir Conversa"] = {
178049,
334052,
349551,
},
["Arremessar Âncora"] = {
178065,
178067,
178068,
271979,
},
["Random Infection [DNT]"] = {
178066,
},
["Teleporte para Caverna dos Escravos"] = {
178078,
},
["Evocar Athissa"] = {
178079,
},
["Local 02 da Área de Ashran"] = {
178084,
},
["Local 00 da Área de Ashran"] = {
178085,
},
["Local 03 da Área de Ashran"] = {
178086,
},
["Local 04 da Área de Ashran"] = {
178087,
},
["Local 05 da Área de Ashran"] = {
178088,
},
["Local 06 da Área de Ashran"] = {
178089,
},
["Inicir Modo Desafio"] = {
178092,
},
["Pacificar Corrente"] = {
178096,
},
["Summon Naga A"] = {
178097,
},
["Summon Naga B"] = {
178098,
},
["Summon Naga C"] = {
178099,
},
["Matar Naga"] = {
178105,
},
["Cutucar Gigante com Vara Curta: Evocar Dhow Sonolento - Fracasso"] = {
178106,
},
["Cutucar Gigante com Vara Curta: Aura Guardiã do Dhow Sonolento - Fracasso"] = {
178108,
},
["Aura de Negação de Atributo - Sub 10 - Força/Intelecto"] = {
178112,
},
["Aura de Negação de Atributo - Sub 10 - Agilidade/Intelecto"] = {
178113,
},
["Mascote de Profúnduro: Evocar Okuna Presalonga"] = {
178117,
},
["Aprendizagem Acelerada"] = {
178119,
},
["Poder Acumulado"] = {
178122,
1238266,
},
["Boss Whalebelly's in Charge: Summon Brashtide Pirate"] = {
178127,
},
["Boss Whalebelly's in Charge: Summon Kul Tiras Marine Male"] = {
178133,
},
["Missão Completa - Listagem de Missão - Ver Baú Fechado - Horda - Ataque da Guarnição"] = {
178136,
},
["Boss Whalebelly's in Charge: Summon Kul Tiras Marine Female"] = {
178137,
},
["Agro de Lobo"] = {
178138,
},
["Boss Whalebelly's in Charge: Summon Vrykul Harpooner"] = {
178141,
},
["Dummy Aura - See Closed Heart of Gorgorek (Garrison Attack)"] = {
178142,
},
["Cancelar Aura Simulada - Ver Coração de Gorgorek Fechado"] = {
178143,
},
["Boss Whalebelly's in Charge: Summon Zandalaari Striker"] = {
178145,
},
["Ativar Multifeitiços - Aceitar Missão - O Coração Roubado"] = {
178146,
},
["Boss Whalebelly's in Charge: Summon Steamwheedle Rocketeer"] = {
178148,
},
["Limpeza de Abandonar Missão"] = {
178151,
178483,
178572,
179826,
},
["Canalização Cosmética do Mutagênico Botani"] = {
178171,
178172,
},
["Ilusão: Borboletas"] = {
178174,
},
["Comer Caranguejo"] = {
178181,
},
["Estouro de Experiência"] = {
178188,
223985,
227183,
227184,
227186,
227187,
227188,
227189,
227190,
227191,
227192,
227193,
227194,
227195,
227196,
227197,
227198,
227199,
227200,
233567,
241413,
286218,
287057,
1217705,
1303631,
},
["Coração da Montanha Vazio"] = {
178191,
},
["Bulbo Explosivo"] = {
178192,
},
["Redução de Dano de Tectus Médio"] = {
178193,
},
["Redução de Dano da Partícula de Tectus"] = {
178194,
},
["Criar Carregamento - Armaria"] = {
178195,
178196,
},
["Reset Morale [DNT]"] = {
178199,
},
["Cosméticos de Coruja Garretérea"] = {
178200,
},
["Check Skettis Ruins Still Active [DNT]"] = {
178203,
},
["Tambores da Fúria"] = {
178207,
178208,
},
["Peitoral de Ferro"] = {
178209,
178217,
178225,
178227,
},
["Perneiras de Ferro"] = {
178210,
178218,
178221,
178228,
},
["Luvas de Ferro"] = {
178211,
178219,
178222,
178229,
},
["Elmo de Ferro"] = {
178212,
178216,
178224,
178226,
},
["Ombreiras de Ferro"] = {
178213,
178220,
178223,
178230,
},
["Smart Alpha Fade Out (3 sec)"] = {
178233,
},
["Desvanecimento de Alfa Inteligente"] = {
178234,
178235,
},
["Tinturas de Guerra"] = {
178240,
},
["Machado Forjaférrea"] = {
178243,
},
["Entrar nas Terras Sombrias"] = {
178244,
},
["Égide Forjaférrea"] = {
178245,
},
["Tectus Mote Death [DO NOT LOCALIZE]"] = {
178246,
},
["Tarô Encantado"] = {
178248,
},
["Tarô Encantado Maior"] = {
178249,
},
["Mistura Espiritual"] = {
178251,
178252,
178253,
178254,
},
["Correria em Pânico"] = {
178256,
},
["Colisão da Pedra Ritual"] = {
178257,
178258,
},
["Primeiro Round: Crédito de Abate - Luta Iniciada"] = {
178259,
},
["Ball and Chain [DNT]"] = {
178263,
},
["Primeiro Round: Feitiço Veículo de Montaria - Profúnduro"] = {
178267,
},
["Primeiro Round: Evocar Profúnduro"] = {
178268,
},
["Vínculo com Grão-faz-tudo Mekkatorque"] = {
178270,
},
["Primeiro Round: Feitiço Assento Saída Profúnduro"] = {
178272,
},
["Mrgrgrgrgrll!"] = {
178273,
},
["Efeitos Sonoros de Gul'dan"] = {
178274,
},
["Cosmético - Incenso Nauseante"] = {
178275,
},
["Evocar Parjesh"] = {
178278,
},
["Vínculo do Vindicante Aldar"] = {
178280,
},
["Salve-se: Evocar Veículo Farondis"] = {
178283,
},
["Narrativa de Farondis"] = {
178284,
},
["Salve-se: Teleporte, Loc Inicial"] = {
178285,
},
["Vínculo do Sacerdote Sombrio Sarvis"] = {
178287,
},
["Salve-se: Evocar Doppelgänger"] = {
178288,
},
["Vínculo de Sidermar"] = {
178289,
},
["Martelo de Yrel"] = {
178290,
},
["Seguidora: Grande Mãe Geyah"] = {
178303,
},
["Seguidor: Kal'gor, o Honorável"] = {
178304,
},
["Fantasia de Orc Brado Guerreiro"] = {
178305,
178306,
178307,
},
["Ilusão: Tirania Gloriosa"] = {
178308,
217454,
},
["Ilusão: Vitória Primeva"] = {
178309,
217455,
},
["Energize Glowy Orbs [DNT]"] = {
178321,
178330,
},
["Energize Glowy Orbs - Trigger [DNT]"] = {
178322,
178331,
},
["Energize Glowy Orbs - Cover [DNT]"] = {
178324,
},
["Cosmético: Cancelar Aura do Boneco - Ver Thrall Estático 002"] = {
178325,
},
["Escolta Completa"] = {
178327,
},
["Cosmético: Cancelar Aura do Boneco - Ver Maraad Estático 002"] = {
178328,
},
["Reproduzir Cena de Cho'gall"] = {
178333,
},
["Resgate do Marinheiro"] = {
178335,
},
["Fase de Cancelamento de Escolta de Maraad"] = {
178336,
},
["Destruição de Pedregulhos"] = {
178337,
222378,
222397,
222417,
1306192,
},
["Evocar Táxi"] = {
178339,
296011,
296024,
349039,
349804,
349884,
349885,
363915,
},
["Faz desaparecer Haratha"] = {
178340,
},
["Guarnição - Supressão do Combate"] = {
178343,
},
["Verificação do Alcance da Escolta de Maraad."] = {
178344,
},
["Save Yourself: Summon Athissa A"] = {
178347,
},
["Save Yourself: Summon Parjesh A"] = {
178348,
},
["Save Yourself: Summon Athissa B"] = {
178349,
},
["Save Yourself: Summon Parjesh B"] = {
178350,
},
["Save Yourself: Summon Parjesh C"] = {
178356,
},
["Fangraal"] = {
178358,
},
["Kronus"] = {
178359,
},
["Capitão da Aliança"] = {
178360,
},
["Capitão da Horda"] = {
178361,
},
["Gladiadores da Lança de Guerra"] = {
178362,
},
["Gladiadores do Escudo Tonante"] = {
178363,
},
["Cobertura de Introdução de Evento"] = {
178370,
},
["Feitiço de Cobertura do Disparo de Canhão"] = {
178374,
178375,
178376,
},
["Kor'lok, o Rei Ogro"] = {
178380,
303877,
},
["Pulsação"] = {
178384,
260817,
271708,
},
["Teleporte para a Torre de Hadggar"] = {
178386,
},
["Olho do Arquimago"] = {
178387,
205305,
},
["Grab Cage [DNT]"] = {
178388,
},
["Put Cage Down [DNT]"] = {
178391,
},
["Uma Longa Caminhada: Evocar Aldryth"] = {
178392,
},
["Agonizar"] = {
178393,
328593,
},
["Stoke Fire [DNT]"] = {
178396,
},
["What Must Be Done: Collect Remains Item Pickup Kill Credit"] = {
178397,
},
["Caldo Morno de Iaque Tostado"] = {
178398,
},
["Stoke Fire B [DNT]"] = {
178399,
},
["O Avatar de Terokk: Engatilhar fase de cancelamento"] = {
178401,
},
["O Avatar de Terokk: Objetivo bônus de Aura Bloqueadora"] = {
178403,
},
["Queda de Pluma da Caminhada Temporal"] = {
178404,
},
["Recarga da Invasão"] = {
178438,
},
["Buraco de Goren"] = {
178443,
},
["Criar Aprimoramento de Armadura"] = {
178444,
212000,
240860,
},
["Criar Bônus de Arma"] = {
178445,
},
["Desmoronar Buraco de Goren"] = {
178446,
},
["Evocar Rolador Costácida"] = {
178449,
},
["Announcer Commentary 01"] = {
178455,
},
["Announcer Commentary 02"] = {
178457,
},
["Announcer Commentary Roar 01"] = {
178460,
},
["Raio Psiônico"] = {
178461,
},
["Announcer Commentary Roar 02"] = {
178462,
},
["Announcer Commentary Roar 03"] = {
178463,
},
["Announcer Commentary Roar 04"] = {
178464,
},
["Announcer Commentary Death 01"] = {
178465,
},
["Announcer Commentary Death 02"] = {
178466,
},
["Announcer Commentary Death 03"] = {
178467,
},
["Energia do Éter"] = {
178468,
224153,
224154,
224155,
344349,
},
["Pale Ritual [DNT]"] = {
178469,
},
["Activate Pale Ritual [DNT]"] = {
178470,
},
["Aprimorar Seguidor"] = {
178473,
},
["Solo Pale Ritual [DNT]"] = {
178474,
},
["Gororoba de Lutador"] = {
178475,
193399,
201514,
201541,
201561,
},
["Feixe de Estrelas de Ferro"] = {
178477,
},
["Barril de Bebida"] = {
178478,
},
["Fechar Portal"] = {
178481,
178482,
186272,
233382,
233383,
236505,
240522,
295931,
342311,
350941,
418521,
},
["Decreto de Superioridade"] = {
178487,
178488,
},
["Prêmio Bronze"] = {
178490,
},
["Prêmio Prata"] = {
178491,
},
["Prêmio Ouro"] = {
178492,
182787,
},
["Tinta do Ataguerras"] = {
178497,
},
["O futuro da Poçapétrea: Lançamento reverso de missão"] = {
178498,
},
["Erguer Esqueleto"] = {
178499,
288215,
},
["Cosmético de Transformação de Socrethar "] = {
178500,
},
["Luta Fracassada"] = {
178501,
},
["Ping em Si com Dano do Jogador"] = {
178502,
},
["Abandon Outside: Instantly Despawn Personal Phase"] = {
178511,
},
["Presença Assustadora"] = {
178524,
178525,
},
["Uivo das Sombras"] = {
178526,
},
["Runa do Caos"] = {
178527,
178528,
434640,
},
["Runa de Nulificação"] = {
178529,
},
["Runa de Teleporte"] = {
178530,
},
["Recompensa da Aliança"] = {
178531,
},
["Recompensa da Horda"] = {
178533,
},
["Portais dos Bruxos"] = {
178534,
178535,
},
["Cavalga-lobos"] = {
178536,
},
["Cavaleiros"] = {
178537,
},
["Portal de Mago"] = {
178538,
178539,
356697,
},
["Prisão do Rei"] = {
178540,
178546,
178547,
178548,
},
["Prêmio de Participação"] = {
178544,
},
["Guia: Tiro de Precisão"] = {
178545,
178549,
},
["Emprestar Morteiro Draenoriano"] = {
178550,
},
["Pavio Longo"] = {
178554,
},
["Bomba Volátil"] = {
178557,
271045,
271047,
271048,
271049,
271050,
},
["Detonação Volátil"] = {
178558,
310288,
351694,
367903,
389627,
1225306,
},
["Runa de Nulificação Visual da Base"] = {
178559,
},
["Final"] = {
178560,
203996,
232894,
292001,
1237180,
1247566,
1250477,
1269656,
1278213,
1281974,
1281975,
1286099,
},
["Dummy Aura - Garrison Intro - On quest \"For the Alliance\""] = {
178563,
},
["Eject Passenger 5 & Dispell"] = {
178566,
},
["Quebrador de Grilhões"] = {
178567,
},
["Force Beam [DNT]"] = {
178570,
},
["Música de As sombras acordam"] = {
178571,
},
["Detectar Jogador Próximo"] = {
178573,
},
["Corpse [DNT]"] = {
178574,
},
["Chave das Oferendas Espiródio"] = {
178575,
},
["Bombardeio Gelado"] = {
178579,
178580,
178581,
178585,
},
["Evocar Armamento Arcano"] = {
178582,
},
["Fúria Primeva: Abandonar"] = {
178587,
},
["Crédito de Morte \"Pela Aliança\""] = {
178588,
},
["Ignorar Combate 15 s"] = {
178589,
},
["Retirada Arcana"] = {
178590,
178591,
},
["Ping Self on Player Damage (Not Periodic Damage)"] = {
178592,
},
["Alvo do Assassino"] = {
178593,
},
["Aura Debilitante"] = {
178594,
178596,
},
["Cortando a Ondanegra - Aplicar Aura \"Evocar Haratha\""] = {
178595,
},
["Bombardeio Trovejante"] = {
178597,
178598,
178599,
178600,
},
["Conceder Conquista"] = {
178605,
275682,
},
["Invis do Seguidor da Guarnição"] = {
178606,
},
["Golpe de Assassinato"] = {
178610,
178611,
},
["Throw Chakram [DNT]"] = {
178612,
},
["Twister [DNT]"] = {
178617,
},
["Conjure Sun Orb [DNT]"] = {
178618,
},
["Charged [DNT]"] = {
178619,
},
["Charge [DNT]"] = {
178620,
},
["Beat Low-Born [DNT]"] = {
178635,
},
["Ferido 35%"] = {
178638,
},
["Ferido 20%"] = {
178639,
},
["Garrison - Attack - Shadowmoon Spawn in, Pre-"] = {
178645,
},
["Retorno a Realidade"] = {
178648,
296300,
},
["Reagrupando"] = {
178649,
229270,
233844,
251542,
353260,
467003,
},
["Cristal Encantado de Congelamento"] = {
178651,
178652,
},
["Cristal Encantado do Reabastecimento"] = {
178653,
},
["Apexis Pylon [DNT]"] = {
178657,
},
["Quest Abandon Cleanup [INTERNAL ONLY]"] = {
178659,
},
["Frasco Duradouro da Rapidez"] = {
178660,
},
["Controle de Dublagem"] = {
178662,
},
["Talhos de Lava Lançamento Reverso"] = {
178674,
},
["Garrison - Walla Generator - Town Hall"] = {
178675,
},
["Speed [DNT]"] = {
178681,
},
["Carregando Caixote (Orc Macho)"] = {
178683,
},
["Seguidor Ferido "] = {
178684,
},
["Sobrepor raio de interação - 20 metros"] = {
178706,
},
["A Foice das Almas: Aceitar Missão - Evocar Allari, a Devoralmas"] = {
178711,
},
["A Reativação das Proteções: Ativador Área Bunny"] = {
178712,
},
["Evocar Naga (Cobertura)"] = {
178714,
},
["Error If Too Many Players"] = {
178715,
},
["Cosmetic - Ball & Chain (Chain Breaking Sound on State Done)"] = {
178744,
},
["Introdução de Teron'gor"] = {
178749,
178880,
},
["A Foice das Almas: Evocar Allari, a Devoralmas, Mantida"] = {
178750,
},
["Almas Demoníacas: Transformação de Gema Anímica"] = {
178752,
},
["Almas Demoníacas: Míssil Espectral"] = {
178753,
},
["Toxina de Salmoura"] = {
178755,
181390,
196059,
303439,
},
["Creature - Suicide (Head Explosion)"] = {
178756,
},
["Salve-se: Arrastando Aura"] = {
178757,
},
["Salve-se: Corda A"] = {
178758,
},
["Salve-se: Evocar Jogador A"] = {
178759,
},
["Salve-se: Corda B"] = {
178760,
},
["Salve-se: Evocar Jogador B"] = {
178761,
},
["Alma Presa"] = {
178763,
312353,
312357,
},
["Cosmetic - Goblin Carrying O_Egg_05"] = {
178767,
},
["Teleporte Cambiante"] = {
178769,
},
["Queen's Reprisal Sailor: Forsaken Food Rides Mak'rana Elder Vehicle"] = {
178774,
},
["Runas de Poder"] = {
178777,
},
["Cancelar Feitiço - Desencadear Feitiços Múltiplos - Introdução da Guarnição (Evocações de Portal)"] = {
178778,
},
["Véu da Morte"] = {
178780,
178781,
},
["Falha na Missão - Posição segura"] = {
178783,
},
["Marinheiro do Vingança da Rainha: Comida de Renegado - Pedaços de Carne"] = {
178785,
},
["Gema Anímica"] = {
178787,
},
["Aura Simulada - Ver Segundo Velen - backup da missão \"Posição segura\""] = {
178788,
},
["Forçar Lançamento - Velen Back up - Força o feitiço 160856 no jogador"] = {
178790,
},
["PvP Rules Enabled for Dummy"] = {
178806,
},
["Gerar - Cosmético"] = {
178809,
},
["Com todo o respeito: Abandonar Limpeza 1"] = {
178817,
},
["Whirlwind Prototype - Visual Test - 50% - AWK"] = {
178836,
},
["Energize [DNT]"] = {
178844,
202143,
205272,
247143,
347779,
},
["Rastreamento de Missão Zerado - ver Greblin Chiadeira (Precipício Esfacelado)"] = {
178846,
},
["Bônus de Drov"] = {
178847,
},
["Saque de Bônus de Drov"] = {
178848,
},
["Bônus de Tarlna"] = {
178849,
},
["Saque de bônus de Tarlna"] = {
178850,
},
["Bônus de Rukhmar"] = {
178851,
},
["Saque de bônus de Rukhmar"] = {
178852,
},
["Rastreamento de Missão Zerado - ver Conchita Pakita (Bosque da Penumbra)"] = {
178855,
},
["Rastreamento de Missão Zerado - ver Thrall"] = {
178859,
},
["Faronaar: Evocar Kor'vas Sangrespinho"] = {
178860,
},
["Donzela Abandonar Canhão"] = {
178861,
},
["Rolamento de Saque de Vitória RBG"] = {
178867,
},
["Evocar Naga D"] = {
178884,
},
["A Reativação das Proteções: Proteção Reativada"] = {
178889,
},
["Cleanse Acog"] = {
178900,
178905,
},
["Ala do Carcereiro"] = {
178902,
},
["Bandana Estilosa"] = {
178906,
},
["Okuna Presalonga: Furtividade Cosmética"] = {
178907,
},
["Injeção de Moral: Fedentina Fedorento - Arremessar Garrafa"] = {
178908,
},
["Esporos Supurantes"] = {
178918,
},
["Enxame de Perceptores Amórficos"] = {
178921,
},
["Dark Revelations: Summon Stellagosa Ride"] = {
178923,
188358,
},
["Nowhere to Hide (NYI)"] = {
178927,
},
["Sweeping Rush (NYI)"] = {
178928,
},
["Fel Machinations: Summon Demon Hunter - Blood Elf Female"] = {
178934,
},
["Encolher Veículo"] = {
178935,
},
["Túneis"] = {
178936,
},
["Ten Thousand Years Ago: Play Scene - The Council at Val'Sharah"] = {
178938,
},
["A Foice das Almas: Feixe Foice"] = {
178939,
},
["Almas Estilhaçadas"] = {
178940,
204254,
209651,
209687,
209693,
209788,
219760,
219767,
221461,
226258,
226259,
226263,
226264,
226370,
228533,
228534,
228535,
228536,
228537,
237867,
237868,
237869,
328950,
328951,
328954,
328956,
1223445,
1223448,
1223450,
1227619,
1238732,
1238733,
1238734,
1270641,
1285387,
},
["Arrasto Fúngico"] = {
178953,
178954,
178955,
178996,
179067,
},
["Tem Cogumelos"] = {
178958,
},
["Saving Stellagosa: Summon Stellagosa"] = {
178960,
},
["Evocar Idri"] = {
178969,
},
["The Scythe of Souls: Demon Soul 1 Released Dummy"] = {
178973,
},
["Almas Demoníacas: Ping de Gema Anímica"] = {
178974,
},
["Rastreador de Bandana Estilosa"] = {
178975,
},
["Conversa Escutada"] = {
178984,
},
["Ride Vehicle [DNT]"] = {
178987,
334956,
354239,
355216,
1256079,
1281986,
},
["Golpe do Dilúvio"] = {
178988,
273394,
},
["Larry Test Summon"] = {
178989,
},
["Larry Test Maintain"] = {
178990,
},
["Larry Test Abandon"] = {
178991,
},
["Portal de Fuga"] = {
178997,
406141,
1244962,
},
["Gigante Glutão"] = {
178998,
},
["Gigante de Sombra"] = {
178999,
},
["Evocar um Barril de Bandanas"] = {
179001,
},
["Proteção Radiante"] = {
179005,
179015,
},
["Lança das Marés"] = {
179016,
179017,
179020,
179042,
},
["O Destino de Val'sharah: Jogar Cena - Memória"] = {
179022,
},
["Baiacu"] = {
179023,
179040,
179041,
218504,
218529,
220153,
299329,
299330,
299342,
301809,
},
["Bolha de Segurança"] = {
179038,
197875,
299344,
},
["Fusão Mental"] = {
179052,
231114,
232200,
277582,
},
["Marcha dos Murlocs"] = {
179062,
179063,
179064,
179066,
232451,
232453,
232455,
299362,
299363,
299365,
299366,
},
["Que Ódio dos Espiródio: Derrubar Cosmético"] = {
179070,
},
["Pilha de Armas"] = {
179071,
281937,
},
["Dominado por Oublion"] = {
179073,
},
["Clear Four Winds [DNT]"] = {
179081,
},
["Recepcionista dos Jardins Submersos"] = {
179083,
},
["Ativador de Área do Recepcionista"] = {
179084,
},
["Investida da Serpente"] = {
179089,
},
["Chame a Tempestade"] = {
179090,
224839,
224842,
224846,
224847,
224848,
224856,
224857,
224858,
224859,
},
["Runa da Vivacidade"] = {
179092,
179093,
388334,
388335,
},
["Garrison - Construct - Summon"] = {
179106,
},
["Item - LFR T17 Cloth DPS 4P Bonus"] = {
179107,
},
["Item - LFR T17 Cloth DPS 2P Bonus"] = {
179108,
},
["Item - LFR T17 Cloth Healer 2P Bonus"] = {
179110,
},
["Item - LFR T17 Cloth Healer 4P Bonus"] = {
179111,
},
["Item - LFR T17 Leather Melee DPS 2P Bonus"] = {
179114,
},
["Item - LFR T17 Leather Melee DPS 4P Bonus"] = {
179115,
},
["Item - LFR T17 Leather Caster DPS 2P Bonus"] = {
179117,
},
["Item - LFR T17 Leather Caster DPS 4P Bonus"] = {
179118,
},
["Item - LFR T17 Leather Healer 2P Bonus"] = {
179121,
},
["Item - LFR T17 Leather Healer 4P Bonus"] = {
179122,
},
["Item - LFR T17 Leather Tank 2P Bonus"] = {
179127,
},
["Item - LFR T17 Leather Tank 4P Bonus"] = {
179128,
},
["Reflexos do Adepto"] = {
179129,
},
["Item - LFR T17 Mail Agility 2P Bonus"] = {
179130,
},
["Item - LFR T17 Mail Agility 4P Bonus"] = {
179131,
},
["Espinhos Convergentes"] = {
179132,
},
["Item - LFR T17 Mail Caster 2P Bonus"] = {
179133,
},
["Item - LFR T17 Mail Caster 4P Bonus"] = {
179134,
},
["Orbe Elétrico"] = {
179135,
179136,
1289165,
1289169,
1289177,
},
["Item - LFR T17 Mail Healer 2P Bonus"] = {
179137,
},
["Item - LFR T17 Mail Healer 4P Bonus"] = {
179138,
},
["Item - LFR T17 Plate Melee 2P Bonus"] = {
179139,
},
["Item - LFR T17 Plate Melee 4P Bonus"] = {
179140,
},
["Item - LFR T17 Plate Tank 2P Bonus"] = {
179142,
},
["Item - LFR T17 Plate Tank 4P Bonus"] = {
179143,
},
["Parede de Aço"] = {
179144,
203261,
},
["Item - LFR T17 Plate Healer 2P Bonus"] = {
179145,
},
["Item - LFR T17 Plate Healer 4P Bonus"] = {
179146,
},
["Desenho Rúnico Elementar: Runa A"] = {
179151,
},
["Desenho Rúnico Elementar: Runa B"] = {
179152,
},
["Desenho Rúnico Elementar: Runa C"] = {
179153,
},
["Erupção de Fogo"] = {
179154,
413060,
},
["Erupção de Sombra"] = {
179155,
214302,
214312,
214313,
214315,
214477,
},
["Apresentação É Tudo: Missão Cumprida - Evocar Magíster Garuhod"] = {
179162,
},
["Orbe de Chamas Condensadas"] = {
179168,
179175,
},
["Capaz de Salto: Missão Cumprida"] = {
179173,
},
["Tiro de Varinha"] = {
179174,
179178,
},
["Award Honor - PvP - Battleground - Winner"] = {
179176,
},
["Award Honor - PvP - Battleground - Loser"] = {
179177,
},
["Perder Chapéu"] = {
179179,
},
["Sem Chapéu"] = {
179180,
},
["A Foice das Almas: Cancelar Aura \"Na Gema Anímica\""] = {
179182,
},
["Na Gema Anímica"] = {
179183,
},
["The Scythe of Souls: Demon Soul 2 Released Dummy"] = {
179184,
},
["Vestes da Academia de Nar'thalas"] = {
179186,
},
["Chapéu da Academia de Nar'thalas"] = {
179187,
},
["Varinha da Academia de Nar'thalas"] = {
179188,
},
["Livro da Academia de Nar'thalas"] = {
179189,
},
["Disfarce da Academia de Nar'thalas"] = {
179190,
},
["Troca de Assento de Farondis"] = {
179195,
},
["\"Combustível Nitro\" do Beliscapito"] = {
179198,
},
["Combustível Nitro do Beliscapito"] = {
179201,
},
["Vestido com Classe: Missão Cumprida"] = {
179203,
},
["Gatilho Geral 6"] = {
179206,
},
["Piloto 1 Detectado"] = {
179208,
},
["Piloto 2 Detectado"] = {
179209,
},
["Propulsor Esquerdo"] = {
179210,
},
["Propulsor Direito"] = {
179211,
},
["Expressão do chefe 1"] = {
179212,
},
["Mecanotoca Conduzida"] = {
179214,
},
["Expressão do chefe 2"] = {
179216,
},
["Obliteração Fantasmagórica"] = {
179218,
},
["Bomba Vil Fantasmagórica"] = {
179219,
181822,
},
["Portento Agourento: Raio Lunar do Olho que Tudo Vê"] = {
179221,
},
["Efflovenn"] = {
179222,
},
["Giro de Glaive"] = {
179225,
},
["Spellbar - Powermonger, Pedestrian, Basic"] = {
179231,
},
["Expressão do chefe 3"] = {
179232,
},
["Expressão do chefe 4"] = {
179233,
},
["Expressão do chefe 5"] = {
179234,
},
["Expressão do chefe 6"] = {
179235,
},
["Expressão do chefe 7"] = {
179236,
},
["Expressão do chefe 8"] = {
179237,
},
["Expressão do chefe 9"] = {
179238,
},
["Expressão do chefe 10"] = {
179239,
},
["Expressão do chefe 11"] = {
179240,
},
["Capacete de Mergulho Aquático"] = {
179241,
},
["Spellbar - Rocketeer, Pedestrian, Basic"] = {
179242,
},
["Spellbar - Wanderluster, Pedestrian, Basic"] = {
179243,
},
["Evocar Motorista"] = {
179244,
179245,
179247,
},
["Spellbar - Powermonger, Tallstrider, Basic"] = {
179246,
},
["Spellbar - Rocketeer, Mount, Basic"] = {
179248,
},
["Andarilho do Fogo"] = {
179249,
179261,
},
["Spellbar - Wanderluster, Tallstrider, Basic"] = {
179250,
},
["Plenipotente"] = {
179251,
},
["Spellbar - Powermonger, Pedestrian, Advanced"] = {
179253,
},
["Spellbar - Rocketeer, Pedestrian, Advanced"] = {
179254,
},
["Spellbar - Wanderluster, Pedestrian, Advanced"] = {
179255,
},
["Viageiro"] = {
179256,
},
["Powerup Visual - Pitstop - Wanderluster Basic"] = {
179270,
},
["Powerup Visual - Pitstop - Wanderluster Advanced"] = {
179271,
},
["Powerup Visual - Pitstop - Wanderluster, Tallstrider Standard"] = {
179272,
},
["Powerup Visual - Pitstop - Wanderluster, Mount Advanced"] = {
179273,
},
["Powerup Visual - Pitstop - Powermonger Standard"] = {
179274,
},
["Powerup Visual - Pitstop - Powermonger Advanced"] = {
179275,
},
["Powerup Visual - Pitstop - Powermonger, Mount Standard"] = {
179276,
},
["Powerup Visual - Pitstop - Powermonger, Mount Advanced"] = {
179277,
},
["Powerup Visual - Pitstop - Rocketeer Standard"] = {
179278,
},
["Powerup Visual - Pitstop - Rocketeer Advanced"] = {
179279,
},
["Powerup Visual - Pitstop - Rocketeer, Mount Standard"] = {
179280,
},
["Powerup Visual - Pitstop - Rocketeer, Mount Advanced"] = {
179281,
},
["Powerup Visual - Pitstop - Tallstrider Standard"] = {
179284,
},
["Event - AO - Score Timer"] = {
179291,
},
["Estado"] = {
179293,
},
["Raide da Forja - Damas de Ferro - LFR Bônus - Teste Avançar Missão Objetivo"] = {
179301,
},
["Raide da Forja - Damas de Ferro - LFR Bônus - Teste Completar Missão Objetivo"] = {
179302,
},
["Event - AO - Invis to Non-Racers"] = {
179303,
},
["Generic - Scale by spell points"] = {
179306,
},
["Event - AO - Player - Personal Aggro Radius"] = {
179307,
},
["Em um Desafio - Temporizador Correndo (i.e. criaturas e poderes ativados)"] = {
179308,
},
["Emissor Holográfico de Campo Draenoriano"] = {
179311,
},
["Redirecionar Energia Auxiliar"] = {
179325,
},
["Ativar Sistema Secundário de Reparo"] = {
179326,
},
["Conserto Automático de Emergência"] = {
179327,
},
["Direcionar o Laser"] = {
179328,
},
["Carregar Laser"] = {
179329,
},
["Disparar Laser"] = {
179330,
473957,
473958,
473979,
},
["Ping de Conserto Automático de Emergência"] = {
179332,
},
["Tridente Equipado"] = {
179336,
202204,
267797,
},
["Credit"] = {
179340,
179708,
179722,
179723,
179726,
179728,
179729,
179730,
179736,
179754,
179757,
179759,
179789,
179931,
179932,
179933,
179940,
180027,
180095,
180096,
180097,
187508,
198889,
227818,
228324,
228336,
272147,
273379,
274833,
274854,
276246,
276247,
276661,
276662,
280775,
444453,
452266,
452290,
452920,
1225568,
1225815,
1233576,
1252419,
1252421,
1252423,
1252424,
},
["Saia de Água"] = {
179344,
},
["Taxi: H - Garrison to Iron Docks"] = {
179346,
},
["Check Point Invis, Blue-to-End"] = {
179349,
},
["Evocar Espreitadores de Cristal"] = {
179351,
179352,
179353,
},
["Formar Cristais"] = {
179355,
},
["Chamas Espirituais"] = {
179356,
251131,
},
["Fumaça Espiritual"] = {
179357,
},
["Vapor Espiritual"] = {
179358,
},
["Aura de Espreitador de Cristal"] = {
179360,
},
["Forjar Efeito"] = {
179361,
},
["_JKL Test Mount Suppress Transform"] = {
179363,
},
["Martelando"] = {
179367,
179368,
},
["Jaula Cristalina"] = {
179369,
179372,
179373,
},
["Matando sede"] = {
179370,
179371,
},
["Comer Fenoceronte"] = {
179374,
},
["Atualização de Interação"] = {
179376,
},
["Evocar Hora de Matar a Fome"] = {
179383,
},
["Evocar Ovo de Espocagelo"] = {
179404,
},
["Saberon Espectral"] = {
179405,
},
["Desencarnado"] = {
179407,
189163,
},
["Carne Fresca"] = {
179408,
179410,
179412,
179532,
215568,
220713,
259568,
316044,
340395,
340403,
465380,
465384,
465389,
1307703,
1307921,
1307924,
},
["Emissor Holográfico de Campo Draenoriano - Efeito no Solo"] = {
179414,
},
["Rebentação"] = {
179415,
179416,
193584,
207206,
257861,
257862,
257866,
257868,
261563,
261564,
261565,
},
["Ver Pós Setas"] = {
179418,
},
["Expressão do chefe  - Volte ao Estandarte Inicial"] = {
179419,
},
["Event - AO - Achievement - DMF Starter"] = {
179420,
},
["Event - AO - Achievement - DMF 1 = Under 25"] = {
179421,
},
["Event - AO - Achievement - DMF 1 = Under 20"] = {
179422,
},
["Event - AO - Achievement - DMF 1 = Under 18"] = {
179423,
},
["Event - AO - Achievement - DMF 1 = Under 15"] = {
179424,
},
["Event - AO - Achievement - DMF 1 = Under 14"] = {
179425,
},
["Event - AO - Achievement - DMF 1 = Under 11"] = {
179426,
},
["Fenda Troante"] = {
179428,
179582,
179648,
181937,
},
["_JKL Test Visual"] = {
179430,
},
["Launch The Legend of the Ashbringer Scenario"] = {
179431,
},
["Gêiseres Vis"] = {
179443,
},
["Completion Cleanup"] = {
179444,
},
["Event - AO - Achievement - DMF 1 = Under 20 Rocketeer"] = {
179451,
},
["Event - AO - Achievement - DMF 1 = Under 18 Rocketeer"] = {
179452,
},
["Event - AO - Achievement - DMF 1 = Under 16 Rocketeer"] = {
179453,
},
["Event - AO - Achievement - DMF 1 = Under 14 Rocketeer"] = {
179454,
},
["Event - AO - Achievement - DMF 1 = Under 12 Rocketeer"] = {
179455,
},
["Event - AO - Achievement - DMF 1 = Under 11 Rocketeer"] = {
179456,
},
["Event - AO - Achievement - DMF 1 = Under 20 Powermonger"] = {
179457,
},
["Event - AO - Achievement - DMF 1 = Under 18 Powermonger"] = {
179458,
},
["Event - AO - Achievement - DMF 1 = Under 16 Powermonger"] = {
179459,
},
["Event - AO - Achievement - DMF 1 = Under 14 Powermonger"] = {
179460,
},
["Event - AO - Achievement - DMF 1 = Under 12 Powermonger"] = {
179461,
},
["Event - AO - Achievement - DMF 1 = Under 11 Powermonger"] = {
179462,
},
["Event - AO - Achievement - DMF 1 = Under 20 Wanderluster"] = {
179463,
},
["Event - AO - Achievement - DMF 1 = Under 18 Wanderluster"] = {
179464,
},
["Event - AO - Achievement - DMF 1 = Under 16 Wanderluster"] = {
179465,
},
["Event - AO - Achievement - DMF 1 = Under 14 Wanderluster"] = {
179466,
},
["Event - AO - Achievement - DMF 1 = Under 12 Wanderluster"] = {
179467,
},
["Event - AO - Achievement - DMF 1 = Under 11 Wanderluster"] = {
179468,
},
["Lançar Tridente, Cosmético"] = {
179470,
},
["Portal Solar"] = {
179471,
179486,
},
["Corda da Tartaruga"] = {
179472,
},
["Rasga-caos da Estrela Negra"] = {
179478,
},
["Evocar Portal de Impacto"] = {
179479,
},
["Dedo da Dor"] = {
179488,
192497,
192521,
194552,
194554,
},
["Frostburst Egg Area Trigger Setup"] = {
179489,
},
["Fenda de Mana"] = {
179500,
235903,
235904,
235905,
},
["Selando a Fenda"] = {
179501,
179502,
},
["Copiar Dano de Yaeger 357 para 368"] = {
179506,
180566,
},
["Linfa Gélida"] = {
179507,
},
["Feixe de Poder"] = {
179508,
1213871,
1259985,
1259986,
1259987,
},
["Transmissor Ômega"] = {
179509,
},
["Energizar Servomecanismos"] = {
179510,
},
["Batida Ômega"] = {
179511,
},
["Evocar Trabalhador das Docas de Ferro"] = {
179513,
179781,
},
["Fogo Espiritual"] = {
179515,
197928,
251129,
},
["Porta da Fissura: Rocha Flutuante"] = {
179516,
},
["Porta da Fissura: Ruínas do Meridiano"] = {
179517,
},
["Lançar a Crematória"] = {
179518,
179519,
179521,
179522,
},
["Área de Cerco"] = {
179520,
180069,
180153,
180154,
},
["Launch Voidtalon Scenario"] = {
179523,
},
["Rasga-caos de Reserva"] = {
179526,
},
["Evocar Zangão Friospinha"] = {
179528,
},
["Salto Gigante"] = {
179533,
283008,
283009,
283014,
298400,
300378,
300379,
},
["Gatilho de Proximidade"] = {
179536,
},
["Recompensa do Diário"] = {
179541,
179543,
},
["PRINT ALL OUTGOING SPELLS"] = {
179542,
},
["Selo da Crematória"] = {
179545,
179564,
},
["Do Pó ao Pó"] = {
179546,
250355,
363677,
364370,
364371,
383276,
},
["onDash - Surface Me"] = {
179548,
},
["Ira da Crematória"] = {
179560,
180765,
183649,
183862,
184323,
186945,
},
["Bomba de Ferro Verdadeira"] = {
179561,
179562,
},
["ResueMe 179563"] = {
179563,
},
["Saia de Areia"] = {
179565,
},
["Enrolado!"] = {
179569,
179578,
179630,
465611,
},
["Taxi: H - Iron Docks to Garrison"] = {
179570,
},
["Adaga - Conversa sobre Área de Cerco de Ferro"] = {
179572,
179765,
},
["Adaga - Conversa sobre Portões de Tanaan"] = {
179573,
179764,
},
["Adaga - Conversa sobre Área de Punho de Ferro"] = {
179574,
179766,
},
["Adaga - Conversa sobre Docas de Ferro"] = {
179575,
179767,
},
["Rede de Areia"] = {
179576,
},
["Ritual do Falarraiva Espiródio"] = {
179580,
},
["Fendas Troantes"] = {
179583,
179741,
},
["Infusão do Templário"] = {
179584,
179586,
179588,
179589,
},
["Start Trial, Marker 1 (purple), Long"] = {
179585,
},
["Evocar Murlocs"] = {
179587,
235774,
278462,
428088,
},
["Sopro de Poeira"] = {
179590,
179591,
},
["Esperar a Condição do Criador de Demônios"] = {
179592,
},
["Event - AO - Achievement - DMF 2 = Under 35"] = {
179593,
},
["Event - AO - Achievement - DMF 2 = Under 32"] = {
179594,
},
["Event - AO - Achievement - DMF 2 = Under 30"] = {
179595,
},
["Event - AO - Achievement - DMF 2 = Under 40"] = {
179596,
},
["Event - AO - Achievement - DMF 2 = Under 28"] = {
179597,
},
["Event - AO - Achievement - DMF 2 = Under 24"] = {
179598,
},
["Event - AO - Achievement - DMF 2 = Under 26"] = {
179599,
},
["Event - AO - Achievement - DMF 2 = Under 35 Wanderluster"] = {
179600,
},
["Event - AO - Achievement - DMF 2 = Under 32 Wanderluster"] = {
179601,
},
["Event - AO - Achievement - DMF 2 = Under 30 Wanderluster"] = {
179602,
},
["Event - AO - Achievement - DMF 2 = Under 40 Wanderluster"] = {
179603,
},
["Event - AO - Achievement - DMF 2 = Under 28 Wanderluster"] = {
179604,
},
["Event - AO - Achievement - DMF 2 = Under 26 Wanderluster"] = {
179605,
},
["Event - AO - Achievement - DMF 2 = Under 35 Rocketeer"] = {
179606,
},
["Event - AO - Achievement - DMF 2 = Under 32 Rocketeer"] = {
179607,
},
["Event - AO - Achievement - DMF 2 = Under 30 Rocketeer"] = {
179608,
},
["Event - AO - Achievement - DMF 2 = Under 40 Rocketeer"] = {
179609,
},
["Event - AO - Achievement - DMF 2 = Under 28 Rocketeer"] = {
179610,
},
["Event - AO - Achievement - DMF 2 = Under 26 Rocketeer"] = {
179611,
},
["Event - AO - Achievement - DMF 2 = Under 35 Powermonger"] = {
179612,
},
["Event - AO - Achievement - DMF 2 = Under 32 Powermonger"] = {
179613,
},
["Event - AO - Achievement - DMF 2 = Under 30 Powermonger"] = {
179614,
},
["Event - AO - Achievement - DMF 2 = Under 40 Powermonger"] = {
179615,
},
["Event - AO - Achievement - DMF 2 = Under 28 Powermonger"] = {
179616,
},
["Event - AO - Achievement - DMF 2 = Under 26 Powermonger"] = {
179617,
},
["Cristais Vis"] = {
179619,
181653,
188900,
},
["Cristal Vil"] = {
179620,
180619,
180621,
180622,
180623,
184036,
186467,
186537,
229165,
229166,
229171,
229428,
230194,
234853,
},
["Pedra de Aprimoramento de Herança"] = {
179621,
},
["Explosões Vis"] = {
179622,
179664,
179743,
},
["Explosão Vil Potencializada"] = {
179627,
179663,
},
["Pontos de Vida da Nau de Batalha"] = {
179628,
},
["Pontos de Vida do Capitão"] = {
179647,
},
["Armadilha de Feixe"] = {
179650,
},
["Investida Cega"] = {
179651,
179653,
389412,
389439,
389441,
391066,
1288933,
1288934,
1288941,
1288944,
},
["Procurar Magia"] = {
179654,
179751,
},
["Tiro Infernal"] = {
179656,
179657,
180041,
},
["Desativar TODAS as Montarias"] = {
179665,
407635,
421175,
421177,
1214501,
},
["Controlar Canhão do Porto"] = {
179666,
},
["Machado Vil"] = {
179669,
184929,
196894,
196984,
204723,
223538,
223557,
223575,
223613,
223618,
223619,
},
["Fortemente Armado"] = {
179671,
179672,
259188,
},
["Revocar Machado"] = {
179673,
179674,
179675,
184970,
},
["Efeito de Barreira"] = {
179676,
},
["Energia da Linha de Meridiano"] = {
179677,
231950,
},
["Influxo Arcano"] = {
179678,
179680,
179685,
},
["Tracking Quest - Ironhold Harbor"] = {
179679,
179904,
},
["Cobertura de Alvo de Ovo chocado"] = {
179682,
},
["Efeito de Bomba"] = {
179683,
},
["6.2 Tanaan - Launch Daily Max-Level Choice"] = {
179687,
179903,
},
["Event - AO - Test Explode"] = {
179689,
},
["Substituir Ataque Desarmado"] = {
179690,
189023,
},
["Começar Invasão de Tanaan"] = {
179693,
},
["Olho de Darkoor"] = {
179694,
},
["Piroclasma Imundo"] = {
179714,
179715,
179718,
179719,
},
["Carregando Bombas."] = {
179724,
179727,
},
["Soltar Bombas"] = {
179725,
179732,
},
["Chamas Envolventes"] = {
179737,
420501,
},
["Espreitando com Garona"] = {
179738,
},
["Diálogo - Começo do Conselho"] = {
179739,
179784,
},
["Cancelar Planandor"] = {
179740,
399677,
399679,
},
["Blindagem de Ferro Verdadeiro"] = {
179742,
},
["Força Máxima"] = {
179747,
},
["Saltar para Estandarte"] = {
179748,
},
["Powerup Visual - Pitstop - Tallstrider Advanced"] = {
179749,
},
["Imunidade Vil: Magia"] = {
179752,
},
["Correntes de Ferro"] = {
179753,
312080,
},
["Como o Vento"] = {
179768,
355119,
},
["Invasion Prototype Visual"] = {
179769,
179770,
180449,
},
["Jump to Powerup (Get Target) - Fork, Long Wider"] = {
179771,
},
["Craig's Test Area Aura"] = {
179772,
},
["Receber Bênção"] = {
179773,
179774,
179775,
179776,
243757,
243765,
243770,
247534,
247535,
247536,
252857,
252862,
252864,
252867,
252870,
252874,
370173,
399314,
1280258,
},
["Taxi: A - Garrison to Iron Docks"] = {
179777,
179790,
192029,
192030,
},
["Trenó Bomba"] = {
179786,
},
["Transferir Miall"] = {
179791,
},
["Morketh Uivagume Transferir"] = {
179797,
},
["Queimar o Corpo"] = {
179801,
},
["Saltar para Corredor"] = {
179804,
},
["Armadilha Eletrificada"] = {
179807,
},
["Saudação Inicial de Tirion"] = {
179808,
},
["Prisão Arcânica"] = {
179809,
},
["Evocar Dragonetinho"] = {
179810,
179816,
180722,
180728,
},
["Grotesco"] = {
179811,
179812,
},
["Lançamento Reverso de Dest"] = {
179814,
},
["Seguidor: Zeros"] = {
179815,
},
["Transformação de Zeros"] = {
179817,
},
["Arraia de Mana Focalizada"] = {
179818,
},
["Portal para o Santuário da Esperança da Luz"] = {
179819,
},
["Aura de Sinalizador de Mana"] = {
179820,
},
["Procurando Assassinato"] = {
179821,
},
["Tocar o Alarme"] = {
179822,
195349,
},
["Carregar Lampejo"] = {
179823,
},
["Verificação de Estátua"] = {
179824,
180517,
},
["Libertar Dragonetinhos"] = {
179825,
},
["Ajuda de Draka"] = {
179828,
179829,
179855,
},
["Abysmus"] = {
179831,
180549,
},
["Fragmento da Raiva"] = {
179832,
180639,
},
["Fragmento do Sofrimento"] = {
179833,
180640,
},
["Fragmento do Desejo"] = {
179834,
180641,
},
["Irmã da Tentação"] = {
179835,
180552,
},
["Podrescente"] = {
179836,
180554,
},
["Fogo-fátuo de Hyjal"] = {
179837,
180556,
},
["Microdefensor Gumélion"] = {
179838,
180559,
},
["Filhote do Caos"] = {
179839,
180624,
},
["Serviçal Ignóbil"] = {
179840,
180519,
},
["F'ofu"] = {
179841,
180666,
180667,
180668,
},
["Evocar Cadáver de Normantis"] = {
179842,
},
["Evocar Sobrevivente de Normantis"] = {
179843,
},
["Evocar Guarda"] = {
179845,
212830,
230903,
262825,
269454,
},
["Pedra do Reino"] = {
179849,
},
["Hadggar tem Você"] = {
179851,
182266,
182694,
},
["Destrancar Corrente"] = {
179852,
},
["Launch Wander Cloud Variable Dest (Water Surface)"] = {
179854,
},
["Cancelar Aura Reserva"] = {
179856,
},
["Caveira Visual"] = {
179857,
},
["Convocar Lady Liadrin"] = {
179859,
},
["Visões Erráticas"] = {
179860,
},
["Constructo Enferrujado"] = {
179861,
},
["Evocar Dragonetinhos"] = {
179862,
},
["Trilha Cintilante"] = {
179863,
179912,
},
["Corrupção de Sanguinávido"] = {
179867,
},
["Hadggar tem Garona"] = {
179868,
},
["Olhar de Negraluna"] = {
179869,
},
["Mecânica de Morte do Sanguinávido"] = {
179871,
},
["Pena de Arakkoa Duplamente Maldita"] = {
179872,
},
["Observador de Negraluna"] = {
179873,
},
["Observador de Negraluna Passivo"] = {
179874,
},
["Largar Cristal"] = {
179876,
},
["Cavalgar Assolador"] = {
179877,
},
["Event - AO - Error Message - No tokens"] = {
179878,
},
["Powerup - Area Trigger - Start Arch, No Game Tokens"] = {
179879,
},
["Tacar Anéis"] = {
179880,
179884,
},
["Destransformar Dragonetinho"] = {
179887,
},
["Controle de Tonque Bate-bate"] = {
179892,
},
["Event - AO - Spectators - Cheer"] = {
179893,
},
["Base de Sombra"] = {
179906,
262863,
},
["Detonador Explosivo"] = {
179911,
179921,
182629,
},
["Arremessar Cristais"] = {
179915,
179916,
},
["Cosmético - 2M Corpo a Corpo - Ataque - Com Impacto"] = {
179918,
},
["Salva Solar"] = {
179919,
179920,
179926,
},
["Grande Mãe Geyah"] = {
179922,
},
["Kal'gor, o Honorável"] = {
179923,
},
["Bruma Petralume"] = {
179925,
},
["Cosmético - 1M Corpo a Corpo - Ataque - Desarmado (Com Impacto Bloqueado)"] = {
179927,
},
["Explosão de Coletor de Mana"] = {
179935,
180254,
},
["Golpes Delirantes"] = {
179937,
179939,
},
["Investida Delirante"] = {
179938,
},
["Placa Atrativa"] = {
179942,
179944,
},
["Aura de Crédito - Soldado Ferido"] = {
179943,
},
["Tratando Ferimentos"] = {
179945,
189084,
230266,
326969,
330012,
},
["Crédito por Matar - Soldado Ferido"] = {
179946,
},
["Aura de Opressão"] = {
179947,
179949,
179951,
181683,
181718,
184990,
},
["Ampola do Come-fogo"] = {
179950,
},
["MiniZep da Corrida"] = {
179954,
},
["_JKL Area Trigger Charge Test <Effect>"] = {
179955,
},
["_JKL Area Trigger Charge Test"] = {
179956,
},
["Braseiro de Fogovil"] = {
179957,
180848,
180851,
181860,
181869,
181876,
},
["Poder Extraído"] = {
179960,
},
["Salto de Saída do Canhão"] = {
179965,
},
["Convocar Miguel Mantoforte"] = {
179966,
},
["Armadura Lubrificada"] = {
179967,
},
["Pegar Garrafa"] = {
179968,
},
["Bandeira Quadriculada"] = {
179969,
},
["Visual do Martelo de Ferreiro"] = {
179970,
},
["Canhão de Negraluna"] = {
179971,
},
["Darkmoon Cannon Fire Cosmetic"] = {
179972,
},
["Estandarte Acendedor"] = {
179974,
378156,
},
["Toque da Ruína"] = {
179977,
179978,
182170,
185062,
186872,
189434,
397911,
397936,
},
["Aura de Desprezo"] = {
179986,
179987,
180789,
180790,
180798,
180946,
180952,
355826,
355827,
1276929,
1276934,
},
["Sombras Famintas"] = {
179990,
206922,
222326,
},
["Aura de Malícia"] = {
179991,
179993,
180804,
180806,
180810,
},
["Poço da Ruína"] = {
179992,
179995,
},
["Marcadores"] = {
179994,
180103,
},
["Sifão de Mana"] = {
179996,
194050,
194617,
},
["Conversation - Draka Near Bleeding Hollow"] = {
179998,
},
["Selo da Decomposição"] = {
179999,
180000,
184985,
184986,
},
["Encontrar-se com Liadrin para Voar"] = {
180001,
},
["Garona está Triste"] = {
180002,
},
["Embellish"] = {
180003,
},
["Ofensiva do Impositor"] = {
180004,
},
["Conversation - Draka Near Cultists"] = {
180005,
},
["Morte Cosmética de Add"] = {
180006,
},
["Golpe Reverberante"] = {
180008,
182635,
224738,
244321,
248475,
254926,
257997,
343209,
},
["Garona Fala"] = {
180009,
},
["Conversation - Tharguk Shouts Near Cannon"] = {
180010,
},
["Hadggar te Leva pra Casa"] = {
180011,
},
["Anéis de Sombra"] = {
180012,
},
["Summon Victory Movie"] = {
180013,
},
["Trevas Esmagadoras"] = {
180016,
180017,
181534,
182788,
182797,
185513,
185520,
185522,
185523,
186358,
222043,
229162,
229163,
229164,
250821,
254008,
277548,
430282,
430288,
432633,
1233074,
1247719,
1247720,
1247721,
},
["Evocar Runas"] = {
180019,
180081,
},
["Runas Aura Guardiã"] = {
180020,
},
["Recomposição do Emissário"] = {
180025,
180826,
181989,
181990,
183523,
},
["Launch Broken Shore Scenario"] = {
180028,
},
["Câmara de Teleporte"] = {
180029,
191484,
},
["Algibeira de Bombas de Fragmentação"] = {
180030,
},
["Destruir o Estandarte"] = {
180031,
},
["Bafo de Cinza"] = {
180033,
},
["Carregando Tiro Infernal"] = {
180036,
},
["Proteção do Suserano"] = {
180040,
187355,
},
["Disfarce Horrendo"] = {
180042,
182533,
189608,
},
["Encontrar-se com o Arquimago Hadggar em Dalaran"] = {
180043,
},
["Conversation - Mutumba Attracts Player"] = {
180044,
},
["Carregar Canhão do Porto"] = {
180045,
},
["Conversation - Mutumba At Hub"] = {
180049,
},
["Evocar Mutumba Para Correr para o Hub"] = {
180051,
},
["Vídeo de Dalaran"] = {
180053,
},
["Objetivo bônus Desbloqueado"] = {
180056,
},
["Seguidor: Garona Meiorken"] = {
180057,
},
["Fundir Cristal"] = {
180058,
},
["Virar Ringue"] = {
180059,
180060,
180061,
},
["Verificação do Ringue"] = {
180062,
},
["Desaparecer Drones"] = {
180064,
},
["Infernal Spawn"] = {
180065,
180067,
188002,
188003,
190195,
190196,
190704,
190705,
199393,
199396,
},
["Evocar Guardião Runas"] = {
180066,
},
["Runas, o Humilhado: Conversa com Sênegos"] = {
180074,
},
["Sifão de Corrupção"] = {
180076,
187448,
187655,
190735,
},
["Tracking Quest - Temple of Sha'naar"] = {
180078,
182393,
},
["Munições de Fogovil"] = {
180079,
180145,
180147,
180226,
180230,
180236,
180264,
181431,
186016,
},
["Carregando um Tiro de Canhão"] = {
180084,
},
["Largar Tiro"] = {
180085,
},
["Gnomecanoide"] = {
180091,
},
["Drake Ride Conversation"] = {
180101,
},
["Absorver Mana"] = {
180104,
230218,
},
["Teste de Mensagem de Erro"] = {
180105,
},
["Evocar Baú de Mogor"] = {
180107,
180108,
},
["Evocar Micro Musicatrônico"] = {
180109,
},
["Conversation - Draka Off Bridge"] = {
180110,
},
["Conversation - Draka - Death of Rulkrik"] = {
180111,
},
["Conversation - Draka - Death of Magril"] = {
180112,
},
["Evocar Pilar Vil"] = {
180114,
},
["Energia Explosiva"] = {
180116,
186880,
189198,
226937,
229496,
395006,
},
["Energia Imunda"] = {
180117,
186881,
189199,
},
["Conversation - Draka at the Gates"] = {
180118,
},
["Choque Explosivo"] = {
180119,
},
["Gatilho de Glóbulo"] = {
180121,
},
["Surto de Sangue"] = {
180127,
438620,
438658,
438824,
443275,
443641,
461510,
461512,
461519,
461596,
461880,
461881,
461920,
},
["Édito da Condenação"] = {
180128,
180156,
180160,
180161,
180167,
180686,
182425,
182429,
182459,
185241,
188670,
},
["Fome de Vida"] = {
180133,
180146,
180148,
185034,
185038,
},
["Imp Spawn"] = {
180134,
212787,
},
["Potencializar Espíritos"] = {
180142,
180192,
180202,
180203,
180204,
180205,
180422,
180886,
180887,
180890,
},
["Surto de Sangue Vil"] = {
180143,
},
["Executar Missão de Morte"] = {
180144,
},
["Limpeza do Registro de Missões"] = {
180151,
180152,
180196,
},
["Justiça Partilhada"] = {
180157,
},
["Feitiço do Alvo do Martelo da Justiça Saltitante"] = {
180158,
},
["Micro Musicatrônico Aguilhoador 1"] = {
180162,
},
["Toque do Malefício"] = {
180164,
180166,
180168,
180684,
185237,
185238,
188176,
},
["Micro Musicatrônico Aguilhoador 2"] = {
180165,
},
["Micro Musicatrônico Aguilhoador 3"] = {
180169,
},
["Rúnico"] = {
180172,
},
["Ondulação"] = {
180173,
200071,
216251,
463865,
},
["Fel Machinations: Summon Demon Hunter - Night Elf Female"] = {
180174,
},
["Fel Machinations: Summon Demon Hunter - Blood Elf Male"] = {
180175,
},
["Fel Machinations: Summon Demon Hunter - Night Elf Male"] = {
180176,
},
["Esgotar"] = {
180177,
383412,
},
["Pacto de Sangue"] = {
180178,
180180,
182230,
182231,
182232,
182233,
182237,
183861,
262213,
445257,
445272,
1288480,
},
["Invasão da Legião"] = {
180179,
184190,
187092,
216776,
217514,
218273,
218285,
218336,
218337,
227520,
227521,
232186,
233539,
240622,
384604,
384664,
384666,
1240253,
},
["Coração das Chamas"] = {
180182,
},
["Ativador Extrair Poder"] = {
180186,
},
["Efeitos Assombrados"] = {
180188,
},
["Submergir ao morrer"] = {
180193,
},
["Taxi: H - From Vol'mar to Iron Front - JMC"] = {
180195,
},
["Carga de Bombas"] = {
180197,
},
["Armadura Despedaçada"] = {
180200,
410167,
},
["Evocar Sênegos A"] = {
180208,
},
["Evocar Sênegos B"] = {
180209,
},
["Gatilho de Cancelamento Periódico"] = {
180212,
},
["Algemas do Demônio do Medo"] = {
180214,
},
["Orbe Vil Volátil"] = {
180221,
182992,
189627,
},
["Canhões de Gronns Montados"] = {
180222,
184171,
},
["Impacto Vil Volátil"] = {
180223,
},
["Harmonização Vil"] = {
180227,
},
["Tocar \"Vila da Gambiarra\""] = {
180228,
},
["Tocar \"Lamento dos Altaneiros\""] = {
180229,
},
["Tocar \"Canção da Noite\""] = {
180233,
},
["Tocar \"Gnomeregan\""] = {
180235,
},
["Tocar \"Exodar\""] = {
180237,
},
["Tocar \"Maldição dos Worgens\""] = {
180239,
},
["Tocar \"Caminho do Monge\""] = {
180240,
},
["Tocar \"Canção de Liu Lang\""] = {
180241,
},
["Tocar \"Angelical\""] = {
180242,
},
["Ruptura Vil"] = {
180243,
184556,
184560,
184564,
186382,
190694,
217459,
217463,
217464,
217466,
217494,
217497,
217499,
241664,
241665,
241666,
241667,
241668,
241669,
241676,
243382,
},
["Tocar \"Fantasma\""] = {
180245,
},
["Coletar Munições de Fogovil"] = {
180247,
},
["Sangue Vil"] = {
180248,
215284,
245114,
},
["Tocar \"Selva\""] = {
180249,
},
["Tocar \"Magia\""] = {
180250,
},
["Tocar \"O Templo Negro\""] = {
180253,
},
["Tocar \"Invencível\""] = {
180255,
},
["Ataque Aniquilador"] = {
180256,
180260,
183502,
187170,
},
["Constructo é Mau"] = {
180257,
},
["Constructo é Bom"] = {
180258,
},
["Tocar \"Encrenca de Bronze\""] = {
180259,
},
["Grimório da Aceleração"] = {
180265,
},
["Glóbulo de Sombra"] = {
180270,
},
["Onda Roxa"] = {
180271,
180273,
180274,
180275,
180648,
180649,
180650,
180651,
},
["Pedra de Vida Potencializada"] = {
180272,
262031,
262080,
},
["Impacto de Fundir Cristal"] = {
180276,
},
["Coletar Cristal"] = {
180277,
},
["Evocar Lobovil"] = {
180279,
},
["Manter Evocação: Guarda Vil"] = {
180286,
},
["Manter Evocação: Diabrete"] = {
180287,
},
["Manter Evocação: Súcubo"] = {
180288,
},
["Manter Evocação: Lobo"] = {
180289,
},
["Ataque das Cinzas"] = {
180290,
193984,
193985,
193986,
193987,
},
["O Salvamento de Stellagosa: Corrente Vil"] = {
180291,
},
["Agapanthus: Conversação"] = {
180292,
},
["Rasgo Você em Pedaços"] = {
180293,
180294,
},
["Semente de Camu de Tanaan"] = {
180297,
},
["Evocar Pérola de Gaiju"] = {
180299,
},
["Tormenta Infernal"] = {
180300,
180309,
180312,
187592,
187593,
187594,
187595,
249854,
249855,
249856,
249857,
},
["Onda Laranja"] = {
180301,
180302,
180303,
180304,
180652,
180653,
180654,
180655,
},
["Onda Verde"] = {
180305,
180306,
180307,
180308,
180656,
180657,
180658,
180659,
},
["Arremessar Olho de Anzu"] = {
180310,
},
["Possessão Demoníaca"] = {
180313,
180314,
190687,
190688,
238540,
238647,
284011,
291799,
},
["Teleporte para o Estômago"] = {
180315,
},
["Teleporte para saída do Estômago"] = {
180318,
},
["Rugido de Reagrupamento"] = {
180319,
189535,
},
["Protodraco do Tornehylde Sem Cavaleiro Periódico"] = {
180320,
},
["Crematória"] = {
180322,
180323,
180324,
180620,
180690,
185075,
265170,
316992,
470128,
},
["Raio Trator"] = {
180326,
},
["Estouro de Fogovil"] = {
180328,
180329,
},
["Contrato de Seguidor: Harrison Jones"] = {
180332,
},
["Evocar Diabrete de Fogovil"] = {
180333,
180334,
180339,
},
["Evocar Hadggar - Cena de Garona Livre"] = {
180335,
},
["Evocar Fera Viscosa"] = {
180337,
180338,
180341,
},
["Evocar Trapaceiro Vil"] = {
180340,
},
["Pérola Gigante"] = {
180342,
},
["Segurar o Orbe"] = {
180344,
},
["Enfrentando Garona das Sombras [SOMENTE INTERNO]"] = {
180346,
},
["Evocar Garona das Sombras"] = {
180347,
},
["Aura de Tempo de Garona das Sombras"] = {
180348,
},
["Aura de Vitória [SOMENTE INTERNO]"] = {
180349,
},
["Detecção de Jogador"] = {
180350,
274651,
330005,
335911,
458456,
1216816,
1306371,
1322282,
},
["Tocar \"Altaforja\""] = {
180357,
},
["Tocar Música Padrão da Guarnição"] = {
180360,
180694,
},
["Rasga-peito"] = {
180361,
180372,
180387,
180389,
180410,
180413,
188929,
190555,
},
["Remover Aura de Corrupção Vil ao Puxar"] = {
180362,
},
["Tocar \"Montanhas\""] = {
180363,
},
["Summon Infernal"] = {
180364,
180365,
180478,
181322,
181323,
184352,
185469,
},
["Abrasamento Vil"] = {
180367,
252457,
},
["Golpe Fluido"] = {
180368,
180369,
180371,
201024,
204573,
},
["Criar Tabardo de Theramore"] = {
180373,
},
["Alfanjes do Terror"] = {
180374,
180376,
201027,
202040,
202049,
202182,
202183,
204086,
204087,
219653,
219654,
233404,
343142,
343143,
343145,
},
["Rede Afiada!"] = {
180380,
},
["Arremesso Pesado"] = {
180384,
180386,
182183,
182194,
182209,
182389,
182390,
424235,
},
["Felguard Passive Damage Reduction"] = {
180390,
},
["Orbe Flamavil"] = {
180391,
},
["Tocar \"Ópera de Karazhan\""] = {
180393,
},
["Summon Archmage Khadgar"] = {
180394,
182193,
199896,
},
["Maldição do Tormento"] = {
180395,
1258434,
1287484,
},
["Tocar \"O Torneio Argênteo\""] = {
180397,
},
["Tocar \"Dragoleta\""] = {
180398,
},
["Tocar \"Totens de Bocaina Velha\""] = {
180400,
},
["Tocar \"Montanhas do Trovão\""] = {
180401,
},
["Summon Dreadguard"] = {
180402,
},
["Tocar \"Carrossel de Negraluna\""] = {
180403,
},
["Summon Wrathbringer"] = {
180404,
},
["Tocar \"Ilha Shalandis\""] = {
180405,
},
["Salva de Fogovil"] = {
180417,
183449,
183452,
340793,
342532,
},
["Pena de Rukhmar Tocada pelo Sol"] = {
180420,
},
["Larry Test Polymorph Dreadlord"] = {
180427,
},
["Invasion Pre-Event Large"] = {
180428,
},
["Invasion Pre-Event Medium"] = {
180430,
},
["Invasion Pre-Event Small"] = {
180431,
},
["Gerar Invasão da Legião"] = {
180433,
216240,
216241,
220433,
231533,
},
["Dissipar Runa"] = {
180434,
},
["Talhar Alma"] = {
180435,
},
["Poço das Almas Potencializado"] = {
180438,
},
["Memória Sagrada de Rukhmar"] = {
180441,
},
["Armadilha de Rede Afiada Não Usada"] = {
180454,
},
["Armadilha de Rede Afiada"] = {
180455,
180485,
182875,
},
["Ressurreição Profana"] = {
180457,
226096,
},
["Campeão da Aliança"] = {
180458,
},
["Gerar Glóbulo de Sangue"] = {
180459,
},
["Queimar Pergaminho"] = {
180462,
},
["Dimensional Anchor Cosmetic"] = {
180465,
},
["Libertar os Dragonetinhos"] = {
180466,
},
["Chamas Dançantes HD"] = {
180468,
},
["Summon Representative"] = {
180471,
180475,
180476,
181560,
181561,
181562,
181613,
},
["Pedregulho Rolante"] = {
180472,
180474,
},
["teste de atualização ao vivo"] = {
180479,
},
["Nexus de Almas"] = {
180491,
},
["Hexágono"] = {
180492,
181127,
181214,
182025,
183983,
197569,
197861,
260979,
261235,
261236,
261287,
261288,
286206,
286207,
},
["Inferno da Legião"] = {
180493,
},
["Evocar Canalizador BH"] = {
180494,
180495,
},
["Summon Kirin Tor Mage"] = {
180496,
},
["Tracking Quest - Zeth'Gol"] = {
180499,
180501,
},
["Evocar Stellagosa"] = {
180503,
180542,
180770,
},
["Accept Quest"] = {
180505,
181058,
181059,
181060,
181061,
191185,
198604,
204814,
},
["Erguendo Gentilmente"] = {
180515,
},
["Summon Hawk (Holder of Giant Eyes)"] = {
180518,
},
["Cosmético - Expressão Comer Cristal - Mascote"] = {
180520,
},
["Spawn Attackers"] = {
180521,
180522,
},
["Fonte de Corrupção"] = {
180526,
299463,
},
["Criar Dragonetinho"] = {
180527,
},
["Arremessar Dragonetinhos"] = {
180529,
180530,
},
["Arremessar Dragonetinho"] = {
180531,
},
["Sombras Maculadas"] = {
180533,
180568,
180569,
189748,
},
["Impacto Corrompido"] = {
180534,
},
["Evocar Agapanthus"] = {
180535,
},
["Evocar Seguidor de Agapanthus A"] = {
180536,
},
["Evocar Seguidor de Agapanthus B"] = {
180537,
},
["Sono do Perscrutador"] = {
180538,
},
["Transformar em Dragão"] = {
180541,
},
["Pique-esconde!"] = {
180543,
180544,
},
["Sabre de Runa Místico"] = {
180545,
},
["Projétil Vil"] = {
180546,
194541,
194557,
},
["Força Vil"] = {
180547,
},
["Filhote de Leviatã"] = {
180548,
},
["Esteroides de Combate"] = {
180550,
},
["Cosmético - Infernal - Desfazer/Reconstruir - Mascote"] = {
180551,
},
["Cosmético - Atrair & Forçar Reação de Amor - Mascote"] = {
180553,
},
["Bomba de Fedor"] = {
180555,
},
["Cosmético - Criar uma Arvorezinha - Mascote"] = {
180557,
},
["Bênção de Aggramar"] = {
180558,
197102,
197103,
},
["Raio Vil do Microdefensor Gumélion"] = {
180560,
},
["Copiar Dano de Yaeger 357 para 369"] = {
180562,
180567,
},
["Terrie's Awesome Bloodlust Test Spell"] = {
180574,
},
["Cosmético - Aura de Fantasma Ensanguentado"] = {
180576,
},
["Clima"] = {
180577,
238513,
238514,
238516,
262869,
346701,
},
["Cosmético - Espírito de Sangue"] = {
180579,
},
["Dispositivo de Miniaturização de Guarda-costas"] = {
180580,
181639,
181640,
181641,
181642,
181644,
181645,
181646,
},
["Tocar \"Montanha Fria\""] = {
180581,
},
["Largar Livro"] = {
180582,
180583,
180584,
180585,
180586,
180587,
180588,
},
["Carregando Livro de Instruções"] = {
180589,
},
["Sono Profundo - Mascote de Batalha"] = {
180590,
},
["Freeze (no visual) - AWK"] = {
180591,
},
["Adorado - Mascote"] = {
180594,
279683,
},
["Terrie's Awesome Time Warp Test Spell"] = {
180597,
},
["Terrie's Awesome Heroism Test Spell"] = {
180598,
},
["Push Week 2 Quests"] = {
180599,
232603,
},
["Baluarte da Tirana"] = {
180600,
180602,
181692,
},
["Contagem de Espíritos <NNF>"] = {
180601,
},
["Chão Profanado"] = {
180604,
},
["Armadilha de Ferro Letal"] = {
180606,
},
["Martelete da Tirana"] = {
180608,
189489,
189493,
229037,
229038,
229039,
},
["Golpe da Morte Usado Recentemente"] = {
180612,
},
["_JKL Gato de chapéu teste"] = {
180615,
},
["Tocar \"Orgrimmar\""] = {
180616,
},
["Cristal Vil Inativo"] = {
180625,
180626,
180627,
},
["Casca de Cristal Vil"] = {
180630,
180631,
180632,
},
["Linha Inimiga Rompida"] = {
180634,
},
["Enfurecer - Mascote de Batalha"] = {
180643,
},
["Punho Cerrado"] = {
180644,
},
["Bateria do Sinalizador"] = {
180645,
224454,
},
["Sussurros do Sofrimento"] = {
180646,
},
["Trevas Crescentes"] = {
180660,
180661,
180678,
181504,
181509,
182273,
231817,
247915,
426943,
1255749,
1255750,
1261253,
},
["Summon Spirit of Renault"] = {
180673,
},
["Olhar do Guardião"] = {
180675,
183198,
294537,
},
["Push Week 3 Quests"] = {
180679,
232604,
},
["Escamas Carregadas"] = {
180681,
},
["Tocar \"Marcha de Guerra\""] = {
180682,
},
["Jogar Penhasco do Trovão"] = {
180683,
},
["Tocar \"Planície de Mulgore\""] = {
180685,
},
["Tocar \"Cidade Baixa\""] = {
180687,
},
["Jogar Vodu de Zul'Gurub"] = {
180689,
},
["Tocar \"Os Zandalari\""] = {
180691,
},
["Tocar \"Luaprata\""] = {
180692,
},
["Tocar \"O Resgate ao Chefe Guerreiro\""] = {
180693,
},
["Assombração Atormentadora"] = {
180695,
},
["Boss Health"] = {
180696,
},
["Nova de Jeremy"] = {
180697,
},
["Libera \"Lendas de Azeroth\""] = {
180698,
},
["Interação com Dragonetinho"] = {
180700,
},
["Efeitos de Tela da Costa Partida"] = {
180701,
},
["Treinar Novamente Habilidade do Seguidor"] = {
180702,
},
["Treinar Novamente Especialização do Seguidor"] = {
180703,
},
["Pedidos Urgentes Visual"] = {
180704,
},
["Portal da Legião Destruído"] = {
180705,
},
["Libera \"A Legião Ardente\""] = {
180706,
},
["Ruína da Legião"] = {
180707,
180782,
},
["Intro Conversation 1"] = {
180708,
225430,
},
["Dalaran Invisível"] = {
180710,
},
["Visual do Jukebox"] = {
180711,
},
["Visual de Reprodutor do Jukebox"] = {
180714,
},
["Surto Estelar Enredante"] = {
180716,
},
["Item - Druida WoD JxJ Equilíbrio 4P Bônus"] = {
180717,
},
["Fúria Celestial"] = {
180719,
},
["Rolha Estourando"] = {
180720,
},
["Item - Mago WoD JxJ Gelo 2P Bônus"] = {
180721,
180723,
},
["Gelo Liso"] = {
180724,
180740,
327508,
327509,
327511,
382144,
382148,
382151,
},
["Verificação da Barra de Progresso"] = {
180730,
},
["Energizar Barra de Progresso"] = {
180732,
181044,
181050,
},
["Aprimoramento"] = {
180733,
180734,
180735,
180736,
365981,
377439,
377647,
377649,
377651,
377652,
388386,
391005,
391013,
391015,
401423,
403325,
403753,
406250,
413420,
417931,
422028,
422034,
422060,
422064,
422065,
422106,
440567,
452016,
},
["Liberando Campo de Estática"] = {
180737,
},
["Item - Mago WoD JxJ Gelo 4P Bônus"] = {
180741,
},
["Item - Monk WoD PvP Windwalker 2P Bonus"] = {
180743,
},
["Ordens Perdidas da Missão"] = {
180744,
},
["Rolinho de Lula Salgado"] = {
180757,
},
["Enguia em Conserva"] = {
180758,
},
["Lobo do Mar Enorme"] = {
180759,
},
["Filé de Azorrague"] = {
180760,
},
["Esturjão Amanteigado"] = {
180761,
},
["Sushi de Pestana"] = {
180762,
},
["Traição"] = {
180763,
457030,
},
["Item - Paladino WoD JxJ Sagrado 4P Bônus"] = {
180766,
},
["Trincheira da Fé"] = {
180767,
},
["Stellagosa"] = {
180768,
},
["Larry Test Polymorph High Arakkoa Warrior"] = {
180772,
},
["Evocar Adegueiro Vudani"] = {
180773,
},
["Chamas Insuportáveis"] = {
180776,
},
["Clamor da Chama"] = {
180779,
180793,
180794,
180799,
338303,
1259712,
},
["Jardim de Eluna"] = {
180786,
},
["Teleportar para Guarnição"] = {
180791,
},
["Canal Luz da Lua"] = {
180792,
},
["Convocar Terrorasa Renegado"] = {
180797,
185582,
},
["O Canal do Oráculo"] = {
180800,
},
["Destruir Sentinela"] = {
180801,
},
["Luz da Salvação"] = {
180803,
180807,
180811,
},
["Summon Alexandros Mograine"] = {
180812,
},
["Push Week 1 Quests"] = {
180823,
},
["Esporo Sonolento"] = {
180824,
180825,
},
["Espeto Rúnico"] = {
180830,
180831,
180832,
},
["Relatório do Batedor da Guarnição"] = {
180833,
},
["Uma Mão Lava a Outra: Conversa"] = {
180835,
},
["Ascendência Ígnea"] = {
180841,
},
["Ascendência Aérea"] = {
180842,
},
["Ascendência Aquática"] = {
180843,
},
["Evocar Goren Rebentácido"] = {
180845,
180879,
},
["Death of the Eldest: Accept Conversation"] = {
180847,
},
["Enxame de Plantíneos"] = {
180849,
180856,
180858,
180902,
},
["Recuperar a Crematória"] = {
180850,
180903,
181257,
182354,
199827,
225110,
},
["Relatório de patrulha: Magnarok"] = {
180852,
},
["Ataque a Fogo do Inferno"] = {
180854,
180934,
181096,
182004,
182044,
183843,
185026,
185592,
185593,
185634,
185643,
185644,
185645,
185646,
185664,
185665,
185671,
185672,
185678,
185679,
185680,
185681,
185682,
185683,
185700,
185701,
185758,
185832,
185885,
185888,
185894,
185895,
185896,
185991,
186002,
},
["Bateria do Sinalizador Carregada"] = {
180860,
},
["Visão da Morte"] = {
180861,
180866,
181488,
181517,
182030,
182428,
182433,
184320,
184329,
185458,
189242,
},
["Veja Runas em Mana"] = {
180865,
},
["Batida Terrena"] = {
180868,
223963,
394765,
394770,
},
["Ritual de Evocação Aprimorado"] = {
180873,
},
["Transporte de Linha de Frente"] = {
180874,
},
["Garra da Corrente"] = {
180880,
},
["Summon Felguard"] = {
180891,
180892,
189810,
189811,
},
["Mácula Vil"] = {
180893,
},
["Salva Vil"] = {
180894,
182705,
192991,
199833,
200728,
200740,
200742,
200744,
200746,
211052,
211053,
222703,
222707,
235458,
241981,
241982,
242747,
258925,
258926,
388070,
400185,
},
["Estado de Borrifo do Poço das Marés"] = {
180895,
},
["Tracking Quest Complete- Aggramar's Vault"] = {
180896,
},
["Hydra Head Spawn"] = {
180897,
180898,
},
["Tracking Quest Cleared- Aggramar's Vault"] = {
180900,
},
["Remover Aura de Sombra da Morte"] = {
180901,
},
["Pedidos Urgentes: Celeiro"] = {
180905,
},
["Pedidos Urgentes: Serraria"] = {
180906,
},
["Summon Demon - Quest Razing Your Rivals"] = {
180907,
},
["Energia Incontida"] = {
180908,
180909,
181825,
189276,
307818,
},
["Reviver Fogo-fátuo"] = {
180910,
},
["Summon Demon - Quest Captured Imp"] = {
180911,
},
["Evento de Onda de Tanaan: Evocar Reshad"] = {
180912,
},
["O Fogo dos Céus"] = {
180914,
189062,
},
["Vontade dos Nathrezim"] = {
180915,
},
["Voar para a Costa Partida"] = {
180919,
183677,
183681,
184177,
193478,
195236,
195237,
197545,
197552,
197554,
197878,
197879,
197881,
197883,
199021,
201568,
202229,
202261,
209441,
209758,
216520,
227213,
227226,
227230,
232728,
233134,
233518,
233953,
},
["Alexandros Mograine vingado"] = {
180920,
},
["Quatro Cavaleiros derrotados"] = {
180921,
},
["Alexandros Mograine derrotado"] = {
180922,
180978,
},
["Summon Horde"] = {
180923,
181907,
181910,
},
["Summon Alliance"] = {
180924,
181906,
181909,
},
["Summon Paladin"] = {
180925,
181905,
181908,
},
["Propulsores Rocha Negra"] = {
180927,
},
["Forçar Item: Tomo das Sombras de Iskar"] = {
180929,
},
["Caos Giratório"] = {
180932,
180937,
},
["Despertar Druida"] = {
180935,
},
["Incunábulo do Conhecimento Vil"] = {
180938,
180941,
241545,
},
["Bomba do Caos"] = {
180939,
180940,
245903,
246026,
247175,
247176,
247180,
247197,
404027,
404033,
404035,
404040,
404042,
404046,
404048,
404059,
404060,
404062,
404167,
1220962,
1248138,
1248219,
},
["Ascensão Sombria – Abandonar Limpeza"] = {
180942,
},
["Ascensão Sombria: Abandonar Limpeza 1"] = {
180943,
},
["Nova de Cerco"] = {
180944,
180945,
180955,
181094,
187760,
188575,
188576,
188577,
188579,
188580,
189563,
189600,
},
["Meteoro Vil (Grande)"] = {
180947,
},
["Torcer a Mente"] = {
180950,
},
["Sangue de Malinoth"] = {
180953,
},
["Evento de Onda de Tanaan: Evocar Cena 2"] = {
180957,
},
["Evento de Onda de Tanaan: Cena"] = {
180958,
},
["Cura Recebida Aumentada"] = {
180959,
},
["Vida Aumentada"] = {
180960,
223762,
},
["Cura Regenerativa Aumentada"] = {
180961,
},
["Chance de Acerto Crítico Aumentada"] = {
180962,
},
["Aceleração Aumentada"] = {
180963,
},
["Dano de Acerto Crítico Aumentado"] = {
180964,
},
["Velocidade de Corrida Aumentada"] = {
180965,
},
["Dano Físico Recebido Reduzido"] = {
180966,
},
["CC Reduzido"] = {
180967,
},
["Dano Periódico Aumentado"] = {
180968,
},
["Dano às Mascotes Aumentado"] = {
180969,
},
["Poder Aumentado"] = {
180970,
},
["Demônio do Ombro"] = {
180975,
180985,
181013,
239343,
239353,
},
["Voar até o Santuário da Esperança da Luz"] = {
180977,
},
["Reconhecimento"] = {
180982,
303522,
},
["Mesa de Comando"] = {
180983,
185718,
187275,
192250,
192254,
192377,
193406,
194904,
203050,
280629,
280630,
},
["Abençoado pela Luz"] = {
180984,
245272,
},
["Phase Shift"] = {
180986,
},
["Interagindo"] = {
180999,
189245,
1286677,
},
["Evocar Cavaleiros Sangrentos"] = {
181006,
185876,
186057,
186080,
186252,
},
["Dissipar Petrificação"] = {
181007,
},
["Seguidor: Maxwell Tyrosus"] = {
181009,
},
["Evocar Eslásia"] = {
181010,
},
["Pillars of Creation Introduction"] = {
181011,
},
["Demônio do Ombro - Limpeza"] = {
181015,
},
["Summon Stones of Creation"] = {
181019,
181021,
181022,
181023,
181024,
181025,
181026,
181027,
},
["Evocar Sharazaan"] = {
181029,
},
["Evocar Tirion Fordring"] = {
181032,
},
["Não interativo"] = {
181033,
},
["Ping Daglop 1"] = {
181035,
},
["Ping Daglop 2"] = {
181036,
},
["Ping Daglop 3"] = {
181037,
},
["Ping Daglop 4"] = {
181038,
},
["Cosmetic Hearthstone"] = {
181040,
},
["Charge Prototype"] = {
181051,
},
["Coleira da Fissura"] = {
181054,
},
["Transferência da Linha de Meridiano"] = {
181055,
},
["Magia da Linha de Meridiano"] = {
181056,
},
["Fenda da Linha de Meridiano"] = {
181057,
},
["Treinamento de Batalha Máximo"] = {
181062,
370183,
},
["Convocar Lacaios"] = {
181063,
199817,
},
["Saqueador Sombrio Camuflado Visual"] = {
181064,
},
["Ver Saqueadores Sombrios"] = {
181065,
181066,
},
["Covil dos Adormecidos"] = {
181069,
},
["Preparado Volátil de Reshad"] = {
181070,
181071,
},
["Coração de Carvalho"] = {
181072,
},
["Defesa dos Reis Antigos"] = {
181074,
},
["Evocar Koda"] = {
181076,
},
["Drenar Lua Sangrenta"] = {
181077,
},
["Poça Incandescente"] = {
181080,
186559,
},
["Poça Pútrida"] = {
181081,
186560,
},
["Grande Pedra Rúnica"] = {
181083,
},
["Estandarte da Horda de Ferro Ensanguentado"] = {
181084,
},
["Tumbas"] = {
181086,
},
["Vida de Lua Sangrenta"] = {
181087,
},
["Sinalizador da Legião"] = {
181088,
254757,
},
["Evento de Encontro"] = {
181089,
},
["Relíquia Arcana do Malho Imponente"] = {
181095,
},
["Vida do Chefe de Lua Sangrenta"] = {
181097,
},
["Marca da Ruína"] = {
181099,
184073,
423583,
423584,
427216,
},
["Tracking Quest - Ruins of Kra'nak"] = {
181101,
181117,
},
["Erupção da Marca"] = {
181102,
190477,
},
["Aparecimento de Encontro"] = {
181113,
},
["Pulso de Choque Conduzido"] = {
181114,
185806,
186762,
187052,
},
["Espeto da Ruína"] = {
181116,
181119,
181122,
189717,
},
["Cosmetic Fel Storm Missile"] = {
181123,
},
["6.1 - Guarnição - Jukebox - Conclusão de Construção da Jukebox - Estado do Mundo - Definir"] = {
181124,
},
["Visual de Aparecimento de Teluur"] = {
181130,
},
["Lampejo Transfásico"] = {
181138,
1218142,
1218148,
1220674,
1220679,
1228169,
1235054,
1235101,
1235102,
},
["Visual de Aparecimento de Gaur"] = {
181139,
},
["Poder do Arco-íris"] = {
181140,
},
["Summon Fairbanks"] = {
181142,
},
["Grappling Hook"] = {
181145,
181168,
181174,
467403,
},
["Armadilha Imunda"] = {
181152,
181153,
239663,
239665,
},
["Erupção de Areia"] = {
181157,
},
["No Rastro da Pedramar: Conversa Cidadão A"] = {
181164,
},
["Areias Murmurantes"] = {
181167,
},
["Visual de Aparecimento de Gogg'nathog"] = {
181169,
},
["Areias Instáveis"] = {
181177,
393043,
},
["Grappling Hook Visual"] = {
181178,
182959,
183002,
215221,
218237,
221043,
324311,
347372,
352420,
404211,
413686,
414439,
441190,
441735,
470171,
1241670,
},
["Visual de Aparecimento de Lacerrasga"] = {
181181,
},
["Conclusão do Aparecimento de Lacerrasga"] = {
181182,
},
["Borrifo de Areia"] = {
181183,
},
["Alvejar Raio Vil Gatilho Periódico"] = {
181184,
},
["Alvejar Raio Vil"] = {
181185,
183420,
},
["Visual de Aparecimento de Aniquilon"] = {
181186,
},
["Bear Test"] = {
181187,
},
["Bear Test 2"] = {
181189,
},
["Fogo Vil do Inferno"] = {
181191,
181192,
},
["A Retomada de Faronaar: Explosão do Portal da Legião"] = {
181199,
},
["Áugure Sombrio"] = {
181207,
},
["Livre de Resíduos"] = {
181209,
},
["Grappling Hook Line"] = {
181211,
},
["Pedido Urgente: Casamata Enânica"] = {
181215,
},
["Taxi: Lion's Watch to Aktar's Post"] = {
181216,
},
["Pedido Urgente: Moinho de Guerra"] = {
181217,
},
["Portal para Azsuna"] = {
181218,
241132,
296901,
},
["Pedido Urgente: Carregamento do Jardim"] = {
181219,
181220,
},
["Pedido Urgente: Carregamento da Mina"] = {
181221,
181222,
},
["Taxi: Vol'mar to Aktar's Post"] = {
181225,
},
["Queda Trovejante"] = {
181227,
187030,
211083,
},
["Pedido Urgente: Laboratório de Alquimia"] = {
181228,
181229,
181507,
},
["Pedido Urgente: A Forja"] = {
181230,
181231,
181520,
},
["Pedido Urgente: Gabinete do Encantador"] = {
181232,
181233,
181524,
},
["Pedido Urgente: Ala de Engenharia"] = {
181234,
181235,
181525,
},
["Pedido Urgente: Ala do Escriba"] = {
181236,
181237,
181519,
},
["Pedido Urgente: Butique de Gemas"] = {
181238,
181239,
181522,
},
["Pedido Urgente: O Curtume"] = {
181240,
181241,
181518,
},
["Pedido Urgente: Ateliê de Costura"] = {
181242,
181243,
181521,
},
["Pedido Urgente: Santuário do Gladiador"] = {
181244,
},
["Pedido Urgente: Posto Comercial"] = {
181245,
181246,
},
["No Rastro da Pedramar: Conversa Chegada de Farondis"] = {
181247,
},
["Nar'thalas Caiu: Conversa do Tormento de Farondis"] = {
181248,
},
["Pedido Urgente: Geringonças Gnômicas"] = {
181249,
},
["Pedido Urgente: Oficina Goblínica"] = {
181250,
},
["Ordem de Conclusão de Missão"] = {
181253,
},
["Implosão de Diabrete Vil"] = {
181255,
229051,
229054,
237716,
},
["Fogo-fátuo da Gruta"] = {
181258,
181259,
},
["Aura Espiritual"] = {
181260,
203950,
267881,
},
["ALVEJANDO - Tem Aura de Vínculo Anímico"] = {
181262,
},
["Borrifo da Maré"] = {
181265,
181267,
181450,
181452,
},
["Criar Pedra da História"] = {
181271,
},
["Gerar Reshad"] = {
181272,
181279,
},
["Gerar Percy"] = {
181273,
181278,
},
["Desbloquear \"Ira do Lich Rei\""] = {
181277,
},
["Desbloquear \"A Ruptura\""] = {
181280,
},
["Fúria Vil"] = {
181282,
182601,
1235034,
1235048,
1235049,
},
["Arrebentar o Trem"] = {
181287,
183148,
},
["Evocar Ariok 1"] = {
181289,
},
["Crisol Etéreo"] = {
181290,
},
["The Master's Promontory: Falling Catcher Area Trigger"] = {
181291,
},
["Derramamento Vil"] = {
181292,
},
["Derramamento Vil Potencializado"] = {
181293,
},
["Digerir"] = {
181295,
189862,
},
["Runas Explosivas Potencializadas"] = {
181297,
},
["Fel Lava Pillar Cosmetic"] = {
181298,
208435,
},
["Mãos Agarradoras"] = {
181299,
319558,
319567,
319585,
319589,
319639,
333710,
333712,
333713,
333714,
342691,
},
["Mãos Arrastadoras"] = {
181300,
},
["Sabor da Pedra de Regresso"] = {
181304,
},
["Estouro Explosivo"] = {
181306,
181324,
256101,
256105,
256128,
},
["Esmagamento Imundo"] = {
181307,
181345,
},
["Portal On Visual"] = {
181308,
},
["Forma Espiritual - Aura de Seleção de alvo"] = {
181309,
},
["Push Week 1 Quests Cover"] = {
181310,
},
["Espiralando no Éter: Kayn Fúria Sombria Teleporte Backup para PC"] = {
181318,
},
["Teste de Clima"] = {
181319,
},
["Weather Test - Effect"] = {
181320,
},
["Força Íntegra"] = {
181328,
181337,
181352,
181911,
},
["Yesterday's Worlds: Illidan Stormrage's Guardian Aura"] = {
181329,
},
["Yesterday's Worlds: Summon Illidan Stormrage"] = {
181330,
},
["Evocar Óleo-Velho"] = {
181332,
181333,
181334,
},
["Evocar Ariok 2"] = {
181336,
},
["Evocar Corrupção Gosmenta"] = {
181342,
},
["Projetado Astralmente"] = {
181343,
},
["Test - Clear Spirit Targeting Aura"] = {
181344,
},
["Patada Lacerante"] = {
181346,
288516,
308938,
311748,
},
["Grapple Gun"] = {
181347,
},
["Mordida Faminta"] = {
181348,
},
["Grappling Gun"] = {
181349,
181351,
181364,
181369,
181453,
},
["Emboscada BH!"] = {
181350,
},
["Combo de Glaive"] = {
181354,
},
["Estocada de Glaive"] = {
181358,
183377,
},
["Explosão Avassaladora"] = {
181359,
183376,
263345,
365680,
365681,
365682,
369184,
369268,
},
["Evocar Emboscador"] = {
181360,
291396,
},
["Reação Volátil"] = {
181365,
181370,
181371,
240884,
252172,
252174,
252185,
},
["Summon Spirit"] = {
181368,
},
["Nota Encontrada"] = {
181373,
},
["Ruína Encontrada"] = {
181376,
},
["Altar Encontrado"] = {
181377,
},
["Pulo do Gato Instável"] = {
181378,
181379,
181380,
},
["Mortalha de Kil'jaeden"] = {
181381,
181754,
},
["A Luz Revela"] = {
181382,
181387,
181707,
},
["Presa de Mana"] = {
181383,
209515,
209516,
},
["Tomo Encontrado"] = {
181384,
},
["Beliscão na Perna"] = {
181386,
},
["Luz Reveladora"] = {
181388,
181389,
181764,
181766,
182506,
182508,
215385,
215386,
433919,
},
["Infusão da Linha de Meridiano"] = {
181392,
},
["Borrifo de Sal"] = {
181393,
228890,
},
["Chamado do Grão-lorde"] = {
181395,
},
["Fúria da Pedramar"] = {
181402,
197936,
},
["Cabeça da Cobra: Conversa Final de Farondis"] = {
181404,
},
["6.1 Pet Battles - Pet Supplies (Traveler's)"] = {
181405,
},
["Essência Polida Poderosa"] = {
181415,
},
["Essência Forjada em Aço Poderosa"] = {
181416,
},
["Essência de Vero-aço Poderosa"] = {
181417,
},
["Essência de Tramandinga Poderosa"] = {
181418,
},
["Amplificador de Taladita Poderoso"] = {
181419,
},
["Cristal de Arma Poderoso"] = {
181420,
},
["Tarô Encantado Poderoso"] = {
181421,
},
["Kit de Ajuste de Mira de Precisão"] = {
181422,
},
["Lentes Octogonais de Olhatorto"] = {
181423,
},
["Gemido Irritante"] = {
181426,
},
["Recebeu Dano"] = {
181432,
},
["Expelir Alma"] = {
181433,
213625,
213638,
213648,
272233,
272234,
272238,
288857,
288858,
288859,
290085,
319390,
319414,
319420,
319633,
},
["Tempestade Infernal Vil"] = {
181434,
181557,
181563,
181566,
181567,
181571,
181572,
181961,
},
["Mana em Excesso"] = {
181438,
181439,
},
["Ariok está aqui!"] = {
181440,
181441,
},
["Toque Ressonante"] = {
181442,
},
["Tempestade Lunar"] = {
181445,
181446,
181448,
181449,
298992,
298993,
1253732,
1253733,
1253734,
},
["Summon Treant Ally"] = {
181447,
},
["Tonque de Negraluna - Conquistas de Feitiço"] = {
181451,
},
["Tridente das Almas"] = {
181454,
},
["Remover Tridente"] = {
181456,
210231,
},
["Arremesso de Argolas"] = {
181457,
181467,
200866,
226340,
},
["Arremesso de Argola"] = {
181458,
200889,
200892,
},
["Visão de Azshara - Desaparecimento"] = {
181460,
},
["Cavitação"] = {
181461,
189009,
189964,
247415,
247416,
247417,
292079,
292083,
292084,
416154,
416157,
},
["Lágrimas Congeladas"] = {
181468,
181469,
},
["Confundir"] = {
181470,
},
["Kill Credit: Spoke with BH Ghost Chief"] = {
181472,
},
["Amaldiçoar Alma"] = {
181473,
},
["Núcleo Exposto"] = {
181477,
181479,
219102,
219104,
269898,
269899,
360409,
360412,
366514,
366556,
366608,
366609,
367224,
1224760,
1246761,
},
["Evocar Malfurion"] = {
181481,
181853,
185825,
189996,
191653,
202555,
},
["Conversation - Reshad Ruin"] = {
181482,
},
["10 Ring Toss Win Spell"] = {
181484,
},
["Cenarius' Plight: Conversation"] = {
181485,
},
["Suplício Maldito"] = {
181486,
},
["Conversation - Reshad Note"] = {
181487,
},
["Trigger Convo - Reshad Shrine"] = {
181489,
},
["Tinha uma Pedramar no Meio do Caminho: Conversa"] = {
181490,
},
["Feitiço de Gerar Olho"] = {
181493,
},
["Grappling Gun Button"] = {
181497,
},
["Rastro de Destruição"] = {
181498,
181499,
183876,
184578,
184617,
184687,
234807,
234808,
247419,
247432,
247440,
254201,
},
["Semente da Destruição"] = {
181501,
181508,
181515,
210879,
210896,
247437,
247438,
},
["Test - Inflict Shadow Damage"] = {
181514,
},
["Ataque Furioso"] = {
181516,
},
["Aprender Chegado dos Ogros"] = {
181523,
},
["Seguidor: Fen Tao"] = {
181526,
},
["Desafiando a Morte"] = {
181528,
187034,
},
["Aprender Observador de Pássaros"] = {
181529,
},
["Aprender Selvagem"] = {
181530,
},
["Aprender Aficionado por Aves Mecanoides"] = {
181531,
},
["Esmagamento da Maré"] = {
181535,
},
["Fogueteiro, Aura Básica"] = {
181537,
},
["Viageiro, Aura Básica"] = {
181538,
},
["Plenipotente, Aura Básica"] = {
181539,
},
["Khadgar Intro Convo"] = {
181544,
},
["Porto de Estágio 3"] = {
181546,
224997,
},
["Soltar"] = {
181547,
254972,
436096,
},
["Encantamento Magnífico!"] = {
181551,
},
["Tocado pelo Sha"] = {
181552,
},
["Evocar Imperatriz"] = {
181556,
},
["Evocar Goblin Esporeado"] = {
181558,
},
["Olhar de Sargeras"] = {
181559,
233457,
258068,
},
["Criar Carregamento - Torre dos Magos"] = {
181564,
181565,
181677,
},
["Destravar \"Coração de Pandária"] = {
181570,
},
["Arrastar da Âncora"] = {
181573,
},
["Destravar \"Mundos Sitiados\""] = {
181575,
},
["Destravar \"Ventobravo\""] = {
181576,
},
["Destravar \"Alto-mar\""] = {
181577,
},
["Destravar \"Altaforja\""] = {
181578,
},
["Destravar \"Montanha Gélida\""] = {
181579,
},
["Destravar \"Canção da Noite\""] = {
181580,
},
["Destravar \"Gnomeregan\""] = {
181581,
},
["Brado Ressoante"] = {
181582,
},
["Destravar \"Vila da Gambiarra\""] = {
181583,
},
["Destravar \"Exodar\""] = {
181584,
},
["Destravar \"Maldição dos Worgens\""] = {
181585,
},
["Destravar \"Orgrimmar\""] = {
181586,
},
["Destravar \"Marcha de Guerra\""] = {
181587,
},
["Destravar \"Cidade Baixa\""] = {
181588,
},
["Destravar \"Penhasco do Trovão\""] = {
181589,
},
["Destravar \"Planície de Mulgore\""] = {
181590,
},
["Destravar \"Vodu de Zul'Gurub\""] = {
181591,
},
["Destravar \"Os Zandalari\""] = {
181592,
},
["Remover Jogadores da Fase de Morte"] = {
181595,
},
["Destravar \"Luaprata\""] = {
181596,
},
["Olhar de Mannoroth"] = {
181597,
181617,
},
["Destravar \"O Resgate ao Chefe Guerreiro\""] = {
181598,
},
["Destravar \"Caminho do Monge\""] = {
181599,
},
["Destravar \"Canção de Liu Lang\""] = {
181600,
},
["Destravar \"Angelical\""] = {
181601,
},
["Destravar \"Fantasma\""] = {
181602,
},
["Destravar \"Montanhas\""] = {
181603,
},
["Destravar \"Magia\""] = {
181604,
},
["Destravar \"Templo Negro\""] = {
181605,
},
["Destravar \"Invencível\""] = {
181607,
},
["Destravar \"Ópera de Karazhan\""] = {
181609,
},
["Destravar \"O Torneio Argênteo\""] = {
181611,
},
["Vigor da Luz"] = {
181618,
181619,
181620,
},
["Curador Justo"] = {
181621,
181622,
181623,
},
["Transmutar: Fogo Enfeitiçado em Terra"] = {
181625,
},
["Evocar Espírito de Sangue"] = {
181626,
},
["Transmutar: Fogo Enfeitiçado em Ar"] = {
181627,
},
["Transmutar: Fogo Enfeitiçado em Água"] = {
181628,
},
["Transmutar: Água Enfeitiçada em Terra"] = {
181629,
},
["Transmutar: Água Enfeitiçada em Ar"] = {
181630,
},
["Transmutar: Terra Enfeitiçada em Ar"] = {
181631,
},
["Transmutar: Terra Enfeitiçada em Fogo"] = {
181632,
},
["Transmutar: Ar Enfeitiçado em Fogo"] = {
181633,
},
["Transmutar: Água Enfeitiçada em Fogo"] = {
181634,
},
["Transmutar: Terra Enfeitiçada em Água"] = {
181635,
},
["Transmutar: Ar Enfeitiçado em Água"] = {
181636,
},
["Transmutar: Ar Enfeitiçado em Terra"] = {
181637,
},
["Tomo dos Elementos Enfeitiçados"] = {
181638,
},
["Transmutar: Sangue Selvagem"] = {
181643,
},
["Pedra do Vento"] = {
181647,
},
["Pedra da Terra"] = {
181648,
},
["Pedra das Águas"] = {
181649,
},
["Pedra do Fogo"] = {
181650,
},
["Tomo das Pedras Elementais"] = {
181651,
},
["Missão de Exploração"] = {
181652,
},
["Destravar \"Lamento dos Altaneiros\""] = {
181654,
},
["Destravar \"Dragoleta\""] = {
181655,
},
["Destravar \"Totens da Bocaina Velha\""] = {
181656,
},
["Destravar \"Montanhas Trovejantes\""] = {
181657,
},
["Destravar \"Carrossel de Negraluna\""] = {
181658,
},
["Destravar \"Ilha Shalandis\""] = {
181659,
},
["Gerar Proscrito Ilusório"] = {
181660,
},
["Pydarter - Costume Scale"] = {
181661,
},
["Conversation - BH Chief Ghost On Enter"] = {
181664,
},
["Bote Vil"] = {
181670,
181674,
181675,
},
["Visões de Kilrogg"] = {
181672,
181673,
181680,
181681,
181682,
184282,
188440,
189037,
},
["Conversation - Visions of Kilrogg"] = {
181676,
},
["Stage 3 Scene Done"] = {
181678,
},
["Cancelar Cena Kilrogg"] = {
181685,
},
["Summon Scout"] = {
181686,
183448,
205485,
205487,
},
["Teleporte de Escada"] = {
181687,
244451,
},
["Kill Credit and Cleanup - Ally"] = {
181691,
},
["Resíduo Ígneo"] = {
181694,
185686,
191452,
419342,
},
["Resíduo Vil"] = {
181695,
185687,
188231,
191451,
221676,
221680,
1214079,
},
["Ritual de Despertar"] = {
181703,
181850,
1289683,
1289734,
1295124,
},
["Libertar Dragonete"] = {
181704,
},
["Disfarce de Kvaldir"] = {
181705,
193226,
},
["Fortitude Selvagem"] = {
181706,
},
["Olhar de Helira"] = {
181709,
},
["Evento - Ariok para Guarda Olhar Caverna"] = {
181713,
},
["Desbloquear Jukebox da Guarnição"] = {
181715,
},
["Cancelar Guarda-costas Ariok"] = {
181716,
},
["Evocar Ariok 4"] = {
181727,
},
["Perscrutador Vil"] = {
181735,
181736,
181738,
181792,
181793,
427688,
434404,
438973,
},
["Item - Monk WoD PvP Windwalker 4P Bonus"] = {
181742,
},
["Fortitude de Xuen"] = {
181744,
},
["Taça de Gul'dan"] = {
181745,
181761,
181763,
},
["Detonação Vil"] = {
181748,
183353,
184537,
193610,
200619,
202473,
211464,
212551,
250169,
1216538,
1290812,
},
["Evento - Ariok Vê o local do ritual"] = {
181755,
},
["Resgatar Sabrinho-da-noite"] = {
181756,
},
["Gerar Glóbulo de Sangue Vil"] = {
181757,
},
["Larry Test Polymorph - Iskar - Outcast"] = {
181762,
},
["Câmera de S.E.L.F.I.E."] = {
181765,
286166,
},
["Filtro de Esboço"] = {
181767,
},
["Iskar Transformar FX"] = {
181768,
},
["Fôlego de Sênegos FX"] = {
181769,
},
["Conversation - Ariok and Angry Spirits"] = {
181771,
},
["Filtro Preto e Branco"] = {
181773,
},
["Saquear faixa \"Fantasma\""] = {
181774,
},
["Cancelar Câmera de S.E.L.F.I.E."] = {
181775,
},
["Visual de Espírito Furioso"] = {
181776,
},
["Fúria da Crematória 2"] = {
181777,
},
["Filtro de Morte"] = {
181779,
},
["Evento de Onda de Tanaan: Evocar Cena 3"] = {
181780,
},
["Efeito do Poço Pedramar"] = {
181782,
},
["Cosmético - Visão de Reshad"] = {
181784,
},
["Chains of Despair Self Aura A"] = {
181786,
},
["Chains of Despair Self Aura B"] = {
181787,
},
["Lanterna de Helira"] = {
181790,
},
["Transform - Worthy Warrior"] = {
181794,
},
["A Retomada de Faronaar: Aura Cosmética do Senhor da Perdição"] = {
181795,
},
["Vídeo Final de Azsuna"] = {
181797,
181798,
},
["Força Sombria"] = {
181799,
181838,
181839,
181841,
181847,
181849,
182112,
213503,
213506,
261659,
308914,
331155,
331156,
419664,
},
["Responder"] = {
181800,
},
["Resplendor Fantasmagórico"] = {
181823,
},
["Corrupção Fantasmagórica"] = {
181824,
187990,
},
["Condutor Vil"] = {
181827,
181864,
184452,
185297,
185298,
187998,
188438,
190426,
190429,
190430,
},
["Adam's Hunter's Mark Aura - Double Debug"] = {
181830,
},
["Cadeia de Raios Vis"] = {
181832,
241198,
},
["Tirar Selfie"] = {
181842,
257754,
262332,
385090,
1217326,
1226560,
1231358,
},
["Evocar Draco Lazulasa"] = {
181843,
},
["Generic - Aura Blue Tall  (Large)"] = {
181846,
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
["Destruir Armamento"] = {
181858,
181859,
},
["Fel Storm"] = {
181863,
},
["Saquear faixa \"Totens da Bocaina Velha\""] = {
181866,
},
["Devorar Energia"] = {
181868,
186575,
186577,
},
["Ilusão: Infusão Sagrada"] = {
181870,
},
["_JKL Transform Suppression Test"] = {
181872,
},
["Fuga Sombria"] = {
181873,
},
["Fale com Elálrea"] = {
181877,
},
["Faminto"] = {
181878,
300947,
310204,
312327,
312328,
332787,
333726,
359958,
360408,
427602,
439599,
1275705,
1287956,
1307054,
},
["Evocar Nyandra"] = {
181879,
},
["Saída de Reshad"] = {
181882,
},
["Conjunto de Lentes de S.E.L.F.I.E."] = {
181883,
},
["Câmera de S.E.L.F.I.E. 2.0"] = {
181884,
},
["Fel Fire"] = {
181885,
},
["Canhões em Gronns Montados - Desativado"] = {
181891,
},
["Barragem de Bomba Vil"] = {
181892,
181893,
181894,
},
["Never Use This Aura"] = {
181895,
},
["Inquisição Sombria"] = {
181899,
181900,
181901,
181902,
181903,
181904,
},
["General Trigger 1 to DPS Add"] = {
181916,
},
["General Trigger 1 to Healer Add"] = {
181919,
},
["General Trigger 1 to Tank Add"] = {
181920,
},
["Explosão Imunda"] = {
181921,
},
["Fase do Chão"] = {
181923,
},
["Stage 3 Scene"] = {
181926,
},
["Rastro de Combustível"] = {
181931,
181932,
182003,
182668,
185283,
},
["Santuário Sagrado"] = {
181933,
181944,
},
["Impacto de Escória Vil"] = {
181945,
181947,
202590,
},
["Canalizar Drenagem da Alma"] = {
181946,
},
["Tempestade Infernal Vil Potencializada"] = {
181948,
181951,
181954,
189279,
189280,
189281,
},
["Vigília do Guardião"] = {
181949,
181950,
347680,
},
["Ventos Fantasmagóricos"] = {
181953,
181956,
181957,
182017,
182082,
182691,
185752,
185757,
187037,
187038,
187041,
},
["Abraço de Sargeras"] = {
181958,
181960,
},
["Talho Corruptor"] = {
181962,
},
["Alvo do Feixe Anímico"] = {
181967,
},
["Revivescência Negra"] = {
181969,
331605,
331607,
},
["Unidade de Contenção"] = {
181970,
182151,
},
["Destruir Icor"] = {
181971,
181972,
},
["Banquete de Almas"] = {
181973,
182189,
185274,
188663,
188920,
207693,
207697,
218280,
256577,
259147,
440861,
444072,
444842,
449706,
450752,
1232310,
1237270,
},
["Remover Energia da Alma"] = {
181976,
},
["Tower Destroyed 1"] = {
181978,
},
["Finale Ship VFX"] = {
181979,
},
["Bombear"] = {
181981,
182144,
287800,
310110,
},
["Restos Negros"] = {
181982,
},
["Na Arena"] = {
181983,
203793,
340413,
},
["Retaliação Duradoura"] = {
181984,
182034,
182035,
},
["Guardião Duradouro"] = {
181986,
},
["GJC"] = {
181995,
},
["Começar missão: Novos produtos"] = {
181996,
182175,
},
["Orbe Instável"] = {
182001,
185248,
185250,
187172,
303118,
303132,
},
["Olhar de Mannoroth Potencializado"] = {
182006,
182011,
},
["Bomba de Fogo Volátil"] = {
182010,
182523,
182534,
},
["Aumento de Vida Máxima"] = {
182012,
},
["Saltar para a Poça"] = {
182013,
},
["Dummy Interact (Kick)"] = {
182014,
},
["Evocar Audiofone Portátil"] = {
182015,
},
["Olho de Anzu - Movimento oculto - Força - Cancelando aura"] = {
182016,
},
["Ventos Fantasmagóricos - Limpeza"] = {
182019,
},
["Bombeando"] = {
182021,
182139,
287799,
287860,
310107,
},
["Summon Drifting Jarl"] = {
182023,
},
["Despawn Scout"] = {
182029,
},
["Sombras Curiosas"] = {
182031,
185072,
185092,
189425,
},
["Force Clear Advert"] = {
182036,
},
["Evocar Sênegos"] = {
182037,
},
["Defesas Estilhaçadas"] = {
182038,
209574,
209706,
248580,
248625,
266238,
321312,
427360,
},
["Traumatizado"] = {
182039,
},
["Perscrutador Vil Potencializado"] = {
182040,
182076,
182077,
182336,
},
["Destruir Vínculos"] = {
182046,
193480,
193637,
},
["Sombras Irruptivas"] = {
182049,
182052,
299471,
299485,
315011,
315012,
315013,
},
["Tempestade de Fogovil"] = {
182050,
182053,
},
["Investida Brasavil"] = {
182051,
182997,
184247,
190161,
},
["Investida à Toda"] = {
182055,
},
["Bola de Escória de Fogovil"] = {
182056,
},
["Ashbringer - Jailer - Floating Flavor Scene"] = {
182061,
},
["Final Aquecimento Azsuna"] = {
182064,
},
["Batida Descendente"] = {
182066,
182348,
182362,
182370,
186445,
186449,
187377,
},
["Explosão de Trocatiro"] = {
182081,
},
["Força Sombria Energizada"] = {
182084,
182085,
182086,
182088,
185080,
},
["A Mão de Gul'dan Pronta!"] = {
182087,
},
["Proteção de Força Sombria"] = {
182090,
},
["Canalização de Corrupção Vil"] = {
182091,
},
["Nova Corruptora"] = {
182092,
187638,
},
["Garras Cascudas"] = {
182096,
},
["Cavalgar Dragão"] = {
182097,
182990,
182998,
226786,
},
["Ride Dragon Cast"] = {
182101,
},
["Task 85743"] = {
182102,
182103,
},
["Destruir a Lanterna de Helira"] = {
182107,
},
["Sneak by Guarm: Remove Kvaldir Disguise"] = {
182109,
},
["Talho da Legião"] = {
182110,
182136,
182146,
},
["Bênção de Elothir"] = {
182111,
},
["Forças Perenes"] = {
182113,
},
["Ganho de Energia"] = {
182114,
185538,
193245,
200086,
201444,
223304,
244697,
280467,
280557,
280572,
382062,
396431,
404561,
408411,
408446,
409574,
409579,
422983,
440613,
445999,
464949,
1217173,
},
["Peneira de Vero-aço"] = {
182116,
},
["Despertando"] = {
182117,
185252,
203824,
210035,
221582,
226072,
280522,
295432,
295506,
295507,
295509,
295510,
295511,
295512,
325543,
379695,
381472,
381473,
381474,
381860,
383171,
415182,
1261063,
1261064,
},
["Frenesi Vil"] = {
182118,
217975,
227913,
237307,
254293,
417641,
},
["Solda Primeva"] = {
182120,
},
["Couraria Espiritual"] = {
182121,
},
["Trama Primeva"] = {
182123,
},
["Explosão de Cristal"] = {
182124,
},
["O Espírito da Guerra"] = {
182125,
},
["Cristal de Concentração Infeccioso"] = {
182126,
},
["Lapidação Primeva"] = {
182127,
},
["Vinculação Temporal"] = {
182129,
},
["Arroto de Bile"] = {
182132,
182134,
},
["Miserável"] = {
182142,
},
["Golpe Asqueroso"] = {
182145,
},
["Nuvem de Sujeira"] = {
182147,
},
["Setas Pestilentas"] = {
182150,
},
["Garras Vis"] = {
182153,
183678,
184419,
190679,
190680,
213575,
420668,
420669,
432789,
1262015,
},
["Conversation - Eredar and Teron on Enter"] = {
182163,
},
["Scene: Teron Defeated"] = {
182164,
},
["Scene: Teron Defeated - Gorefiend Summon"] = {
182165,
},
["Scene: Teron Defeated - Liadrin Summon"] = {
182166,
},
["Scene: Teron Defeated - Yrel Summon"] = {
182167,
},
["Sangue de Mannoroth"] = {
182168,
182171,
420083,
},
["Chakram Vil"] = {
182173,
182178,
182198,
182200,
182202,
182216,
182244,
184874,
184941,
},
["Mundo - Sem Sapatos"] = {
182176,
},
["Roubar Botas"] = {
182177,
},
["Escudo do Sanguinávido"] = {
182181,
},
["Passo da Distorção"] = {
182184,
},
["Cutilada da Distorção"] = {
182185,
},
["Conversation - Gorefiend Defeated"] = {
182186,
},
["Filhote Vil"] = {
182188,
184480,
},
["Cancelar Cena de Sanguinávido"] = {
182190,
},
["Labareda do Fogo do Inferno"] = {
182191,
182192,
},
["Por favor, Recicle!"] = {
182201,
},
["Portal Demoníaco Visual"] = {
182206,
},
["Salto Vil"] = {
182207,
182208,
182210,
183308,
233812,
},
["Sendo atingido por lasers"] = {
182211,
},
["Rally Prevention Aura"] = {
182213,
},
["Saída de Teron"] = {
182214,
},
["Test Grid"] = {
182215,
},
["Resíduo de Brasavil"] = {
182218,
},
["Interromper Rajada"] = {
182219,
},
["Portal para Vol'mar"] = {
182220,
},
["Gerar Gul'dan Visual"] = {
182221,
},
["Scene: Fel Cannon Explodes - Fel Cannon"] = {
182222,
},
["Scene: Fel Cannon Explodes"] = {
182223,
},
["Espira de Gul'dan Cosmético Canalizar Visual"] = {
182224,
},
["Anzol Tiraosso"] = {
182226,
},
["Portal para a Vigília do Leão"] = {
182228,
},
["Por favor, Recicle"] = {
182229,
},
["Mãos Imbuídas"] = {
182238,
182239,
182240,
},
["Levar a Luz"] = {
182241,
182242,
182243,
182479,
200294,
},
["Repelir as Sombras"] = {
182245,
182246,
182247,
},
["Alcance da Grã-lâmina"] = {
182248,
183306,
},
["Quebra-maldição"] = {
182249,
},
["Trazafúria"] = {
182250,
},
["Demand for Justice (Mostly Works)"] = {
182251,
},
["Ativar Portal"] = {
182252,
182253,
182256,
182260,
182261,
253909,
318094,
318095,
318096,
318097,
318098,
358845,
472482,
},
["Tracking Quest - W1 - Start Demon Attack"] = {
182254,
},
["Fulminar Mannoroth Visual"] = {
182258,
182259,
},
["P3 Transform"] = {
182263,
182264,
},
["Detecção de Trapaça de Foguete"] = {
182265,
},
["Dispensar Garona"] = {
182267,
},
["Limpar Peixe"] = {
182268,
},
["Quest Abandon Cleanup"] = {
182269,
},
["Scene Cancelled"] = {
182270,
},
["Poder das Cores"] = {
182274,
325856,
},
["Sleeping Sleep - Leviathan Hatchling"] = {
182277,
},
["Cosmetic - Drum Stick Hand Visual"] = {
182278,
},
["Power Released On Contact"] = {
182282,
},
["Kill Credit: Destroyed Mortar"] = {
182283,
},
["Murloc Abissal"] = {
182284,
},
["Cisão Vil"] = {
182285,
188909,
252463,
387399,
387402,
387417,
},
["Carregar Tábua"] = {
182286,
182301,
262418,
},
["Morgan Test 5"] = {
182288,
},
["Esmagamento Abissal"] = {
182289,
185764,
206886,
206887,
232305,
232306,
238648,
238649,
251969,
251971,
314943,
},
["Grande Explosão Vil"] = {
182291,
189069,
},
["Fúria da Lâmina"] = {
182294,
182296,
182505,
182507,
},
["Gancho Pronto"] = {
182299,
182300,
182602,
182637,
182638,
182655,
215262,
245477,
347381,
},
["Item - Rogue WoD PvP Combat 4P Bonus"] = {
182303,
},
["Carregar Barril de Peste"] = {
182305,
327657,
},
["Rated PvP Transform Suppression"] = {
182306,
},
["Contra o Vento"] = {
182308,
},
["Disparo de Fogo do Inferno"] = {
182309,
183813,
183919,
183920,
183947,
183955,
183957,
229997,
230005,
233881,
233882,
233952,
},
["Desatar"] = {
182313,
},
["Estocada Voraz"] = {
182314,
182315,
},
["Ritual das Trevas"] = {
182316,
253240,
306456,
306457,
306458,
308579,
309511,
309537,
309582,
309656,
309657,
322171,
322411,
322414,
455619,
455803,
455808,
1269285,
},
["6.2 - Tanaan Invasion - Boat Scene - Teleport Units"] = {
182317,
},
["Ajuda de Yrel"] = {
182318,
182319,
182320,
},
["Conversation - Yrel Off Bridge"] = {
182321,
},
["Conversation - Yrel Near Bleeding Hollow"] = {
182322,
},
["Feridas Fantasmagóricas"] = {
182323,
182324,
182325,
},
["Chains of Despair Self Aura C"] = {
182326,
},
["Mrgggrrrll!"] = {
182327,
},
["Presença Demoníaca"] = {
182335,
200382,
},
["Tracking Quest - The Fel Forge"] = {
182339,
182340,
},
["Carapaça Espinhosa"] = {
182341,
182342,
},
["Flautim do Fogo Flamejante"] = {
182346,
259875,
259892,
},
["Coral Empalador"] = {
182347,
},
["Conversation - Yrel - Death of Rulkrik"] = {
182349,
},
["Conversation - Yrel - Death of Magril"] = {
182350,
},
["Conversation - Yrel Near Cultists"] = {
182351,
},
["Conversation - Yrel at the Gates"] = {
182353,
},
["_JKL Test Anim State Kit"] = {
182361,
},
["Area Trigger Dialog"] = {
182363,
182474,
182481,
182501,
},
["Apply Aura: Trapped Soul"] = {
182364,
},
["Brasavil"] = {
182365,
183737,
215311,
},
["Poder Irresponsável"] = {
182367,
},
["Evocar Naielle Para Correr para o Hub"] = {
182368,
},
["Conversation - Naielle Attracts Player"] = {
182371,
},
["Vulnerabilidade às Chamas"] = {
182373,
376784,
},
["Conversation - Naielle At Hub"] = {
182374,
},
["Cancel Aura: Trapped Soul"] = {
182376,
},
["Summon Nightmane - 1"] = {
182377,
},
["Evocar Oldrin"] = {
182378,
},
["Evocar Elálrea"] = {
182379,
},
["Palavra de Angústia"] = {
182384,
},
["Force Cast: Summon"] = {
182385,
},
["Taxi: A - From Lion's Watch to Iron Front - JMC"] = {
182388,
},
["Nathanos Leaves Island"] = {
182411,
},
["Cosmético - Morte do Constructo Sombrio"] = {
182414,
},
["Equipamento de Treinamento"] = {
182422,
},
["Attack Me Cosmetic"] = {
182424,
},
["Nathanos Arrives on Beach"] = {
182426,
},
["Training Gear Area Trigger"] = {
182432,
},
["Beam to Portal"] = {
182435,
206576,
},
["Arganoth Combat Conversation"] = {
182441,
},
["Carregado por Valk"] = {
182460,
},
["Summon Imps"] = {
182462,
182477,
184622,
189809,
},
["Flecha Pestilenta"] = {
182463,
182465,
182466,
},
["Portal para a Guarnição"] = {
182464,
},
["Contaminar"] = {
182472,
203401,
1284257,
1284258,
1294930,
1294931,
1294932,
},
["Seta de Alma"] = {
182473,
182498,
260698,
260699,
264024,
329322,
357086,
426596,
1239732,
1247403,
1247404,
1294971,
1294972,
1311494,
1314108,
},
["Ponto do Gancho"] = {
182476,
182484,
222312,
275484,
286593,
309392,
324236,
352430,
404260,
413677,
},
["Summon Oldrin (Moonrise Cavern)"] = {
182482,
},
["Glóbulo de Sangue Lento"] = {
182500,
},
["PH Elevator Ride Down"] = {
182502,
},
["PH Elevator Ride Up"] = {
182503,
},
["Chamado da Legião"] = {
182510,
182511,
196977,
1237707,
1237710,
1242433,
1249771,
},
["Foto B.O.M.B.A."] = {
182512,
182563,
290843,
},
["Tormento Retorcido"] = {
182513,
},
["Call of the Highlord (NYI)"] = {
182514,
},
["Disfarce de Corvurso"] = {
182517,
192999,
},
["Incêndio Rápido"] = {
182522,
421326,
421456,
421461,
421462,
421467,
427299,
427319,
},
["Úlcera Supurada"] = {
182524,
182525,
182528,
183532,
183533,
186847,
186853,
},
["Evocar Lady Liadrin"] = {
182527,
182538,
185877,
186059,
186076,
186141,
186249,
186280,
187343,
222622,
},
["Aura de Alerta de Digestão"] = {
182530,
},
["Ilusões Sinistras"] = {
182535,
},
["Água do Poço Lunar"] = {
182536,
},
["Corrupção de Gul'dan"] = {
182537,
},
["Evocar Sangueroico"] = {
182539,
185878,
186060,
186077,
186250,
},
["Evocar Furiassangue"] = {
182540,
185879,
186062,
186079,
186251,
},
["Evocar Kelerun"] = {
182541,
},
["Feixe de Corrupção de Gul'dan"] = {
182542,
},
["Evocar Mehlar"] = {
182543,
},
["Feridas Maculadas"] = {
182544,
182545,
},
["Pular para Alvo Atual"] = {
182558,
237347,
},
["Chamado Aflito"] = {
182561,
},
["Intro Conversa"] = {
182564,
},
["Mordida Arcana"] = {
182566,
232971,
},
["Chamado de Odyn"] = {
182568,
},
["Nuvem Ondulante"] = {
182571,
182579,
},
["Barreira Elemental Vil"] = {
182573,
},
["Prisão Lúcida"] = {
182578,
182581,
},
["Capitã Velarrota Sai"] = {
182584,
},
["Soul Searching: Force Cast - Clone Target"] = {
182586,
},
["Maintain Summon: Drifting Jarl"] = {
182587,
},
["Incineração Fixada"] = {
182589,
},
["Trilha de Pó de Montaria"] = {
182590,
270973,
},
["Assinando Contrato"] = {
182592,
182593,
},
["Summon Darkstalker"] = {
182596,
184417,
},
["Summon Sunwalkers"] = {
182598,
182613,
182614,
182615,
182616,
182617,
182624,
182683,
182684,
182685,
182686,
182687,
182688,
186177,
186178,
186179,
186180,
},
["Ajoelhar-se Perante Helira"] = {
182599,
},
["Grapple Point Marker"] = {
182605,
182634,
182636,
},
["Area Dummy"] = {
182607,
182610,
},
["Marcador do Gancho"] = {
182612,
},
["Golem de Tumba Periódico"] = {
182625,
182626,
},
["Ira da Natureza"] = {
182627,
182654,
332350,
332351,
},
["Auxílio Cenariano"] = {
182628,
},
["Kill Credit: Oronok at Hub"] = {
182630,
},
["Grapple Marker Area Trigger"] = {
182633,
182645,
182646,
182656,
},
["Game Object Despawn Periodic"] = {
182641,
469130,
},
["Destino Negro"] = {
182644,
182659,
182664,
},
["Arganoth Death Conversation"] = {
182647,
},
["Consumir Magia"] = {
182657,
186562,
189215,
229714,
245000,
278326,
338834,
1277738,
1295135,
},
["Summon Ships Visual"] = {
182662,
},
["Aspecto de Ursol"] = {
182665,
},
["Game Object Despawn Effect"] = {
182669,
},
["Inevitável"] = {
182670,
328934,
328935,
328936,
330182,
330217,
337783,
1280658,
},
["Summon Paladins"] = {
182673,
182674,
184627,
184705,
186172,
},
["Conversation - Flightmaster Shouts At Player"] = {
182676,
},
["Destruir Cristal"] = {
182678,
},
["Cerveja Estranha"] = {
182681,
},
["Libertar"] = {
182682,
190979,
202595,
262085,
263850,
264017,
272857,
279573,
285868,
302375,
315595,
334079,
339346,
340096,
342826,
343415,
344391,
347724,
374581,
},
["Núcleo Infernal"] = {
182692,
188989,
363744,
363812,
363814,
},
["Feather Cheat Detection"] = {
182695,
},
["Portal Closer Exists"] = {
182696,
},
["Setup Portal Closer Area Trigger"] = {
182697,
},
["Romper Portal"] = {
182698,
183102,
},
["Tapa de Truta"] = {
182701,
},
["Infundir Morte"] = {
182710,
189736,
189738,
},
["Scene: Gul'dan Steals Cipher"] = {
182715,
},
["Scene: Gul'dan Steals Cipher - Gul'dan"] = {
182716,
},
["Omnibus Phantasma"] = {
182718,
},
["Enganchar Terra"] = {
182719,
218238,
347374,
470173,
1294161,
1295675,
},
["Aspecto de Shakama"] = {
182723,
},
["Aspecto de Eluna"] = {
182724,
},
["Batida de Barriga"] = {
182728,
212878,
222239,
385531,
385691,
},
["Canalização Ígnea de Gul'dan"] = {
182729,
},
["Corda Espiralada"] = {
182730,
},
["Summon Carrion Bats"] = {
182731,
},
["Investida Primeva"] = {
182732,
},
["Atordoamento Primevo"] = {
182733,
},
["Apertar a Corda"] = {
182737,
226396,
},
["Scene: Gul'dan After Cyrukh Killed"] = {
182738,
},
["Rancor"] = {
182739,
224005,
226787,
335872,
335873,
354479,
354486,
354510,
354519,
354531,
354532,
354533,
354534,
354626,
354628,
354634,
354636,
354749,
354863,
354864,
354865,
354866,
362096,
384979,
384980,
384981,
},
["Protegendo"] = {
182740,
},
["Pancada Primeva"] = {
182741,
},
["Summoning Visual"] = {
182742,
},
["Gancho para o Bunker"] = {
182745,
},
["Eu sou uma Corda Enrolada"] = {
182746,
},
["Rapel até o Chão"] = {
182748,
184301,
},
["Gorebeak Area Trigger"] = {
182750,
},
["Conversa Chegada Rasgabico"] = {
182751,
},
["Scene: Oronok Destroys Wall - H"] = {
182752,
},
["Scene: Oronok Destroys Wall - Oronok"] = {
182753,
190936,
190937,
190938,
},
["Escoltar Roark"] = {
182755,
189973,
},
["Esclarecer"] = {
182756,
},
["Dizer a Roark para Desaparecer"] = {
182757,
},
["Rampant Mandragora Area Trigger"] = {
182761,
},
["Scene: Gul'dan At Finale"] = {
182766,
},
["Scene: Gul'dan At Finale - Gul'dan"] = {
182767,
},
["Fixação Hedionda"] = {
182769,
},
["Ping Roark: Docks Flavor"] = {
182771,
},
["Ping Roark: Grapple Flavor"] = {
182772,
},
["Armamento Pesado"] = {
182773,
269040,
273322,
273710,
273715,
273716,
273718,
273720,
273721,
277965,
280933,
280934,
441960,
441990,
442362,
442421,
442440,
442452,
442531,
464212,
},
["Vanguarda de Wrynn"] = {
182775,
},
["Protótipo de Julgamento"] = {
182776,
},
["Liberando Vapor"] = {
182777,
},
["Ilusões"] = {
182778,
182780,
245050,
},
["Elune's Kiss Area Trigger"] = {
182781,
},
["Luz"] = {
182782,
1313973,
218349,
218358,
234294,
234783,
234929,
237246,
243893,
279610,
299685,
419658,
426766,
444346,
444419,
445876,
446053,
446065,
1265531,
1270211,
1284936,
},
["Infernal Drenado"] = {
182784,
},
["Corda de Roark"] = {
182785,
},
["Enviar Ping ao Roark: Usar o Gancho"] = {
182786,
},
["Rugido Primevo"] = {
182789,
305894,
355417,
355418,
397096,
},
["Evocar Vítima de Roark"] = {
182790,
},
["Judgement Credit"] = {
182792,
182793,
182796,
},
["Borrifo dos Espíritos"] = {
182794,
},
["Destroçar Primevo"] = {
182795,
},
["Teleportar para a Montanha"] = {
182799,
182800,
},
["Portão Etéreo"] = {
182802,
},
["Interrupt Credit"] = {
182803,
182804,
182805,
},
["_JKL Test Item In Spell Cast"] = {
182810,
},
["Provar Espíritos"] = {
182811,
},
["Envelhecer Espíritos"] = {
182812,
},
["Veneno Sangue Pétreo"] = {
182815,
},
["RESUE_182816"] = {
182816,
},
["Oakleaf Area Trigger"] = {
182818,
},
["Feixe de Purificação de Carvafolha"] = {
182821,
},
["Transmutar Núcleo Infernal"] = {
182825,
},
["Tayla's Rescue Trigger"] = {
182827,
},
["Soltar Ovo"] = {
182834,
303962,
305329,
1298273,
1298282,
1306390,
1306391,
1306392,
1312181,
1312195,
1316952,
},
["Sorver Energia"] = {
182835,
},
["Rasante Sangue Pétreo"] = {
182836,
},
["Extrair Mana"] = {
182837,
},
["Gêiser de Sangue Pétreo"] = {
182844,
182847,
},
["Summon Brimbil: Maintain Summon"] = {
182850,
},
["Evocar Corruptor Sátiro"] = {
182851,
},
["Serviçal Infernal Instável"] = {
182852,
},
["Evocar Castor"] = {
182858,
374884,
},
["Kill Credit: Brimbil's Journey"] = {
182859,
},
["Raiva de Sangue"] = {
182860,
},
["Essência Vil Cristalizada"] = {
182863,
182865,
},
["Seguidor: Oronok Coração-Partido"] = {
182864,
},
["Ventania Brusca"] = {
182869,
},
["Bênção do Bosque"] = {
182870,
},
["Investida Sangue Pétreo"] = {
182871,
},
["Lançar Objetivo Bônus"] = {
182873,
192414,
220051,
220065,
},
["Fixar Chama da Ruína"] = {
182879,
},
["Portal Kill Credit"] = {
182881,
},
["Summon Infectious Grubs"] = {
182884,
182897,
183086,
183087,
},
["Peteleco"] = {
182885,
},
["Infusão de Relíquia"] = {
182886,
},
["Larva Pestilenta"] = {
182893,
},
["Olhar Arcano"] = {
182894,
},
["Caminhar pelo Caos"] = {
182895,
182896,
241796,
},
["Assombração Virulenta"] = {
182900,
182901,
182925,
},
["Executar objetivo bônus das docas – Aliança"] = {
182902,
},
["Cospe Pesadelo"] = {
182906,
},
["Incunábulo do Conhecimento"] = {
182910,
},
["Explosão Nefanda"] = {
182911,
},
["Aniquilador de Açovil"] = {
182912,
},
["Grão-Lorde do Punho de Prata"] = {
182913,
},
["Illusory Cosmetic Effect"] = {
182919,
},
["Cavalgar Vethir"] = {
182921,
209076,
215846,
232855,
},
["Spawn Imp"] = {
182922,
},
["Illusory Spawn"] = {
182923,
182927,
184413,
},
["Acender Mapa da Aliança"] = {
182924,
},
["Guarda-braços de Pedra de Meridiano"] = {
182928,
182962,
182970,
},
["Cinta de Pedra de Meridiano"] = {
182929,
182963,
182971,
},
["Brafoneiras de Pedra de Meridiano"] = {
182930,
182964,
182972,
},
["Grevas de Pedra de Meridiano"] = {
182931,
182965,
191931,
},
["Elmo de Pedra de Meridiano"] = {
182932,
182966,
191929,
},
["Manoplas de Pedra de Meridiano"] = {
182933,
182967,
191930,
},
["Botas de Pedra de Meridiano"] = {
182934,
182968,
191928,
},
["Peitoral de Pedra de Meridiano"] = {
182935,
182969,
182973,
},
["Test Glowing Eye"] = {
182936,
},
["Ping Attacker"] = {
182937,
},
["7.0 Vignette PH Fake Rares"] = {
182939,
},
["Ping Attacker Bunny"] = {
182940,
},
["Evocar Ariok 3"] = {
182942,
},
["Guarda-braços de Demonaço"] = {
182944,
182974,
182982,
235159,
},
["Cinta de Demonaço"] = {
182945,
182975,
182983,
235160,
},
["Brafoneiras de Demonaço"] = {
182946,
182976,
182984,
235161,
},
["Grevas de Demonaço"] = {
182947,
182977,
182985,
235162,
},
["Elmo de Demonaço"] = {
182948,
182978,
182986,
235163,
},
["Manoplas de Demonaço"] = {
182949,
182979,
182987,
235164,
},
["Botas de Demonaço"] = {
182950,
182980,
182988,
235165,
},
["Peitoral de Demonaço"] = {
182951,
182981,
182989,
235166,
},
["Lições Severas"] = {
182952,
},
["Evocar Ilusão das Sombras"] = {
182953,
183011,
183028,
183029,
183030,
183031,
183032,
183033,
183034,
183035,
183036,
183037,
183038,
183039,
183040,
183041,
183043,
183044,
183045,
183046,
183047,
183048,
183049,
183972,
},
["Fender Alma"] = {
182954,
189247,
247957,
},
["_JKL Shadowy Red"] = {
182955,
},
["_JKL Shadowy Blue"] = {
182956,
},
["Tesouros de Trommheim"] = {
182957,
},
["Tesouros de Azsuna"] = {
182958,
},
["Disciplina Severa"] = {
182960,
},
["Ride Dragon Precast"] = {
182961,
},
["Ferraduras de Pedra de Meridiano"] = {
182993,
182999,
233044,
},
["Attacker Grapple Area Trigger"] = {
182995,
},
["Aprisionamento Vil"] = {
183020,
226382,
},
["Ejetar Alma"] = {
183022,
183023,
},
["Açoite Dilacerante"] = {
183025,
},
["Maldição da Fragilidade"] = {
183026,
288104,
},
["Liberar Fúria da Tempestade"] = {
183042,
},
["Repulsão Vil"] = {
183050,
184241,
},
["Detectar Fraqueza"] = {
183052,
},
["Scene: Oronok and Allies Inside Refuge"] = {
183053,
},
["Scene: Oronok and Allies Inside Refuge - Oronok"] = {
183055,
},
["Evento - Cifra Coletada"] = {
183056,
},
["Máquina Voadora Gnômica"] = {
183057,
},
["Mordida do Trovão"] = {
183058,
193338,
198485,
},
["Garra Incandescente"] = {
183059,
},
["Cancelar Coisas no Final"] = {
183063,
},
["Evocação da Tempestade"] = {
183065,
191761,
371986,
381558,
381560,
382622,
382627,
},
["James Shadowy Test"] = {
183071,
},
["Dano de Tormenta"] = {
183072,
},
["Tempest's Call Bunny Area Trigger"] = {
183073,
},
["6.1 - Garrison - Jukebox - Jukebox Build Completion World State Set"] = {
183082,
},
["Tempest Credit"] = {
183084,
},
["Sacerdote Corrompido - Gerar Cosmético"] = {
183085,
},
["Labareda Calcinante"] = {
183089,
183090,
185502,
185503,
245993,
245994,
245995,
246036,
},
["Fortitude Arcana"] = {
183098,
183099,
},
["Martelar"] = {
183101,
183211,
210205,
210206,
329839,
329844,
329853,
1275843,
1309608,
},
["Temperando"] = {
183104,
308468,
453118,
},
["Chutar Diabretes"] = {
183105,
183106,
},
["The Properties of Leystone: Play Scene - Explosion"] = {
183107,
},
["Terrorasa Corrompido"] = {
183117,
},
["Ping Vehicle"] = {
183118,
267295,
339176,
},
["Corrupção do Pesadelo"] = {
183119,
208931,
212886,
217427,
224942,
226451,
},
["Vigor do Áugure"] = {
183120,
},
["Executar objetivo bônus das docas – Horda"] = {
183121,
},
["Chamado Demoníaco"] = {
183122,
205145,
205146,
1276947,
},
["Inscrevendo seu nome"] = {
183124,
183133,
191440,
191539,
191544,
},
["Inscribing Your Name"] = {
183125,
183134,
},
["Virar"] = {
183136,
183137,
203928,
},
["Queda Titânica"] = {
183143,
},
["Cuspe Empesteado"] = {
183145,
183146,
183151,
183155,
184842,
},
["Usar Forja"] = {
183149,
},
["Chamado da Harpia"] = {
183150,
},
["Kill Credit and Cleanup - Horde"] = {
183152,
},
["Evocar Restos de Brasante"] = {
183154,
},
["Spawn Felguard"] = {
183157,
},
["Seta de Sangue Pétreo"] = {
183160,
188660,
},
["Drenagem do Aço Etéreo"] = {
183168,
183169,
},
["Óleo de Aço Etéreo"] = {
183170,
},
["_JKL Test Possess"] = {
183171,
},
["Garrafa Aberta"] = {
183172,
},
["Summon Dancing Sword"] = {
183179,
},
["Cerveja de Sangue de Dragão"] = {
183180,
},
["Drinking Precast"] = {
183181,
210005,
215285,
},
["JKL - ABA - Swift Dodge <Passive>"] = {
183182,
},
["JKL - ABA - Swift Dodge <Effect>"] = {
183183,
},
["Cosmetic - Void Explosion Self"] = {
183185,
},
["Barril para a Esquerda"] = {
183187,
},
["Barril para o Meio"] = {
183188,
},
["Barril para a Direita"] = {
183189,
},
["Acender Mapa da Horda"] = {
183190,
},
["Teleport - Quest - Titan Vehicle - Teleport to Start"] = {
183193,
},
["Grilhões Nefastos"] = {
183194,
185510,
409576,
409578,
409581,
409585,
413785,
413787,
},
["Tracking Quest - Throne of Kil'jaeden"] = {
183200,
183203,
},
["Talho Decrescente"] = {
183202,
},
["Pacto da Agonia"] = {
183205,
},
["Golpe Danoso"] = {
183209,
},
["Montar em Barril"] = {
183213,
},
["Batida de Fogovil"] = {
183214,
},
["Set Invasion Type World State"] = {
183215,
},
["Summon Legion Portal"] = {
183217,
183340,
},
["Mão Incapacitadora"] = {
183218,
},
["Legion Spawn"] = {
183219,
},
["Explosão Vraikal"] = {
183228,
},
["Destruir Condutor Vil"] = {
183229,
183230,
183231,
},
["Patada Sombria"] = {
183233,
239558,
1235497,
1235584,
1235585,
1235586,
1265352,
},
["Cuspe Âmbar"] = {
183234,
183235,
183238,
},
["Câmera do Tutorial"] = {
183236,
183237,
183450,
183451,
},
["Impacto do Gancho"] = {
183240,
},
["Luz Inspiradora"] = {
183242,
183244,
183338,
184769,
},
["Filhote Liberado"] = {
183245,
},
["Estouro Pestilento"] = {
183246,
183252,
224823,
327439,
1254552,
},
["Whitewater Typhoon Cosmetic"] = {
183247,
},
["Torrente Furiosa"] = {
183249,
376469,
},
["Agrar Farristas"] = {
183250,
183253,
},
["Atração das Chamas"] = {
183254,
183591,
190048,
190119,
},
["Consecrate Prototype Effect"] = {
183255,
},
["Scene: Aerial Diagnostic System"] = {
183258,
183259,
},
["Sentar no Colo"] = {
183260,
183261,
183310,
183311,
183312,
183313,
},
["Inspiração Divina"] = {
183262,
432964,
},
["Arma Poderosa"] = {
183264,
},
["Sinal de Socorro"] = {
183266,
183267,
470354,
},
["Borrasca"] = {
183274,
183277,
183290,
183292,
207778,
252159,
269926,
363895,
363897,
382171,
383944,
383951,
462486,
462488,
462603,
1252978,
},
["Mordida Cáustica"] = {
183275,
},
["Escória de Pedra de Meridiano"] = {
183278,
184181,
184308,
},
["Barra de Pedra de Meridiano"] = {
183279,
},
["Barra de Pedra de Meridiano Aquecida"] = {
183280,
},
["Guarda-punho de Pedra de Meridiano"] = {
183281,
},
["Uivo Feroz"] = {
183282,
286810,
290605,
471287,
473533,
},
["Guarda-dedos de Pedra de Meridiano"] = {
183283,
},
["Summon Felfire Imp"] = {
183286,
183287,
184292,
184294,
},
["Açoite de Sombra"] = {
183288,
243509,
312908,
430717,
},
["Especial Paviocurto"] = {
183289,
183293,
183299,
282359,
282360,
},
["Evocar Tiza Beloforja"] = {
183294,
183295,
},
["God-King Scene"] = {
183296,
183300,
183301,
},
["Evocar Irmão Samuel"] = {
183297,
183298,
},
["Explosão Paviocurto"] = {
183302,
252166,
},
["Ferrar"] = {
183315,
},
["Colocando Sensor"] = {
183320,
190825,
},
["Demanda por Justiça"] = {
183321,
183403,
},
["Super Lançamento Vil"] = {
183322,
},
["Exercer Dominância"] = {
183331,
},
["Aura de Fogo d'Alma"] = {
183334,
},
["Cannonballs Scene"] = {
183341,
},
["Natureza - Canal Cosmético"] = {
183343,
},
["Apunhalar Alma"] = {
183347,
},
["Visual de Presanegra"] = {
183351,
},
["Arrebentar as Correntes"] = {
183352,
},
["Salto Rápido"] = {
183355,
1281788,
},
["Dynamic Corpse Transform"] = {
183358,
183360,
},
["Conjunto de Armadura de Pedra de Meridiano"] = {
183359,
},
["Oferenda Vil"] = {
183361,
183362,
183371,
183372,
},
["Lançamento Reverso de Montar - Terrorasa - Largar"] = {
183364,
},
["Torrente de Sombras"] = {
183378,
207673,
217169,
217176,
233306,
277060,
277061,
},
["Queda Fraturante"] = {
183379,
},
["Viagem Titânica"] = {
183381,
},
["Quest Cleared - Titan Vehicle Bonus Objective"] = {
183384,
},
["Lâminas Retalhadoras"] = {
183390,
},
["Tribal Knowledge: Conversation"] = {
183392,
},
["Chama Ardente"] = {
183396,
183399,
},
["Forçar Ferraria"] = {
183400,
},
["Teleporte: Capela Esperança da Luz"] = {
183405,
},
["Summon Kirin Tor Magus"] = {
183406,
},
["Anteparo Arcano"] = {
183409,
197868,
},
["Tremores Vis"] = {
183410,
183412,
183413,
183414,
183419,
},
["Auras Misericordiosas"] = {
183415,
210291,
},
["Bênção do Amanhecer"] = {
183416,
210372,
210380,
210383,
333122,
337747,
385127,
462807,
463422,
1241948,
1266116,
},
["Ei, Muirn!"] = {
183421,
},
["Realocador de Pessoal B-2"] = {
183422,
},
["Voragem Estática"] = {
183423,
183424,
183427,
183434,
183453,
183469,
183478,
259997,
260006,
260007,
260013,
260014,
260020,
},
["Pesadelo Libertado"] = {
183428,
211433,
211437,
306654,
312909,
313114,
},
["Terra do Chefão"] = {
183429,
200460,
},
["Bile Viscosa"] = {
183430,
183443,
183465,
411892,
411893,
},
["Viajar de foguete"] = {
183431,
},
["Emerge Test"] = {
183437,
},
["Distress Signal Visual"] = {
183439,
},
["Obliterum"] = {
183440,
183441,
183442,
183484,
193027,
193028,
193029,
193030,
193031,
193032,
193033,
193034,
193035,
193036,
193037,
193038,
193039,
193040,
193041,
193042,
193043,
207520,
},
["Evoca o Espreitador Vil"] = {
183444,
223648,
224499,
224500,
224501,
},
["Véu de Ilusão"] = {
183447,
},
["Pernas Fracas"] = {
183456,
},
["Dano Moderado Causado -25%"] = {
183467,
},
["Terminar Voo"] = {
183471,
191803,
191804,
},
["Espada"] = {
183472,
246038,
},
["Oração Divina"] = {
183474,
},
["Capacete de Controle Mental"] = {
183481,
},
["Atrasado"] = {
183485,
},
["Portas da Morte"] = {
183486,
191056,
},
["Hora de Esmagar"] = {
183494,
},
["Poder Aperreante"] = {
183497,
},
["Orbe da Destruição"] = {
183498,
183499,
188057,
188061,
205343,
205344,
205347,
205348,
205361,
221107,
225133,
229700,
},
["Reunir Camponeses"] = {
183500,
},
["Tônico Efervescente Misterioso"] = {
183501,
183503,
183505,
},
["Liberar Ataque de Ódio Próximo"] = {
183504,
},
["Infusão Elemental"] = {
183508,
218295,
288315,
304727,
},
["Imbuir Vil: Cisão"] = {
183509,
},
["Summon Felguard Commander"] = {
183511,
},
["Anteparo Vil"] = {
183514,
250555,
},
["Manipulação Vil"] = {
183515,
},
["Imbuir Vil: Nova"] = {
183516,
},
["Proteger Morte de Cristal"] = {
183518,
},
["Tiro Chama da Ruína"] = {
183529,
},
["Larry Test Polymorph Fel Siege Cannon"] = {
183530,
},
["Maça"] = {
183534,
},
["Charge Target Dest (No Log)"] = {
183537,
},
["Língua Farpada"] = {
183538,
183539,
183540,
194846,
194851,
194852,
204136,
},
["Teleporte para Dest"] = {
183544,
},
["Atraindo o Asacruel Alfa"] = {
183546,
},
["Chamar Verme"] = {
183548,
183554,
183573,
},
["Drain Removed Test"] = {
183552,
},
["Controlador do Superchispa"] = {
183557,
},
["Poça Rançosa"] = {
183560,
183566,
193605,
320335,
},
["Manoplas de Pedra de Meridiano Artesanais"] = {
183562,
},
["Tanaan 6.2 - Fel Forge - Engineer Carrying Crate"] = {
183563,
},
["Tanaan 6.2 - Fel Forge - Engineer Drop Crate"] = {
183564,
},
["Tormento Arrasador"] = {
183568,
335685,
338665,
},
["Summon Storm Dragon - Taxi to Gatekeeper"] = {
183570,
},
["Fogo Mórbido"] = {
183571,
},
["Destruir Caixote Férreo"] = {
183572,
184470,
},
["Blindagem Forjada no Inferno"] = {
183574,
184322,
},
["Oferenda Sombria"] = {
183575,
183577,
},
["Intenção Sombria"] = {
183582,
},
["Feixe de Gavinha"] = {
183587,
183588,
317760,
},
["Condenado"] = {
183610,
259793,
317491,
},
["Marcado pelo Assombrador da Noite"] = {
183612,
192618,
},
["Ver Assombrador da Noite"] = {
183613,
},
["Pergaminho Rúnico"] = {
183614,
},
["Raiva Eredar"] = {
183617,
183636,
},
["Fulminador 9000"] = {
183621,
},
["Inferno Almavil"] = {
183623,
183673,
},
["Chamas Corrompidas"] = {
183625,
408929,
408931,
408933,
419903,
470226,
1257542,
},
["Summon Storm Dragon - Taxi to Portal"] = {
183627,
},
["Disco Dentado"] = {
183633,
},
["Carregar Pilha"] = {
183635,
},
["Rearmar"] = {
183639,
184058,
184074,
256489,
256490,
256494,
256588,
256706,
},
["Notificação de Alma Assombrante"] = {
183644,
},
["Proteção de Sargeras"] = {
183650,
},
["Imbuir Efeitos Vis"] = {
183659,
},
["Evocar o Assombrador da Noite"] = {
183664,
},
["Martelo Chamavil"] = {
183665,
183671,
},
["Hellfire Cannons Periodic 1"] = {
183675,
},
["Avançar!"] = {
183682,
},
["Kill Credit - Quest:Knocking on Valhalla's Door"] = {
183687,
},
["Summon Dragon 001 - Quest Defeat the GateKeeper"] = {
183688,
},
["Summon -  Ashildir - Quest Defeat Bloodbeard"] = {
183689,
},
["Summon Dragon 002 - Quest Defeat the GateKeeper"] = {
183690,
},
["Força do Pântano"] = {
183693,
},
["Fruta Misteriosa do Pântano"] = {
183694,
},
["Demon Threat Ping"] = {
183696,
184649,
185446,
187816,
196225,
},
["1000 Threat to Current Target"] = {
183697,
},
["Rugido Motivador"] = {
183698,
217470,
},
["Desaparecimento"] = {
183702,
263169,
264891,
287368,
296884,
297519,
298350,
298835,
299845,
299911,
299949,
300132,
307842,
309004,
309672,
310146,
311279,
314840,
314844,
317940,
319645,
322901,
332081,
336091,
337909,
346295,
352403,
354451,
418988,
422168,
1310453,
},
["Batida Eruptiva"] = {
183707,
218684,
218686,
218687,
316517,
316518,
316520,
1306017,
1306049,
1306056,
},
["Evocar Tirion"] = {
183717,
183738,
},
["Wyrmtongue Bone Kit - Tier 1"] = {
183718,
},
["Habilidade final 1"] = {
183724,
},
["Habilidade final 2"] = {
183725,
},
["Habilidade final 3"] = {
183726,
},
["Summon Gryphon Rider"] = {
183727,
},
["Mácula do Demônio"] = {
183728,
183729,
184431,
189235,
189986,
},
["Luz dos Escolhidos"] = {
183730,
250384,
},
["Portal do Caçador de Bando"] = {
183733,
183735,
183739,
},
["Atirar em Esqueleto"] = {
183736,
},
["A Legião Perdida: Concluído"] = {
183741,
},
["Nuvem de Pólen"] = {
183744,
183747,
326703,
367180,
},
["Tempestade de Estrelas"] = {
183745,
211285,
211286,
},
["Laser do espaço"] = {
183746,
},
["Ver Rhodes Capturado"] = {
183750,
},
["Estale o Chicote"] = {
183751,
},
["Destruir Fragmento Vil"] = {
183753,
},
["_JKL No Items Test"] = {
183754,
},
["Evocar Cosmético Ysera no Pesadelo"] = {
183755,
},
["Proteção de Pólen"] = {
183756,
},
["Brotovil"] = {
183759,
},
["Bônus de Cobertura A"] = {
183761,
},
["Espinhoalvo"] = {
183764,
},
["Grama da Lua"] = {
183765,
},
["Trevo do Caos"] = {
183766,
},
["Cogumelo da Ruína"] = {
183767,
270152,
270153,
270156,
327552,
327995,
328000,
330513,
415560,
415561,
1221975,
1221980,
},
["Lançar Água"] = {
183769,
192336,
192337,
322891,
331255,
},
["Summon Random Invasion Demon (Small)"] = {
183770,
},
["Summon Felspark Imp"] = {
183771,
},
["Summon Family 1 - Master"] = {
183772,
},
["Summon Family 1 - Kid"] = {
183773,
},
["Insígnia da Lua Negra Profanada"] = {
183775,
},
["Family 1: Force Credit"] = {
183777,
},
["Fúria Interruptiva"] = {
183782,
},
["Antimatéria"] = {
183786,
183799,
364885,
364904,
1243700,
1243701,
1243702,
1243703,
1243704,
1250051,
},
["Deixa um Projétil Fogo do Inferno"] = {
183792,
},
["Carregando um Projétil Fogo do Inferno"] = {
183793,
},
["Summon Felguard Captain"] = {
183796,
},
["Pacto das Sombras"] = {
183797,
202623,
207421,
249700,
},
["Summon Eredar"] = {
183798,
184418,
210085,
},
["Summon Family 2 - Wife"] = {
183807,
},
["Espírito da Retribuição"] = {
183809,
},
["Rugido Acelerador"] = {
183814,
185221,
},
["Formação Vil"] = {
183815,
},
["Destruir Portal Demoníaco"] = {
183816,
226984,
},
["Evocar Penélope"] = {
183818,
186926,
},
["Family 3: Force Credit"] = {
183819,
},
["Bocarra em Chamas"] = {
183820,
210173,
251448,
254747,
},
["Summon Charger"] = {
183822,
},
["Ímpeto Sagrado"] = {
183823,
183824,
183825,
184959,
184960,
185016,
},
["1 de Dano"] = {
183826,
},
["Mão do Grão-lorde"] = {
183827,
185269,
},
["Morte do Tanque de Cerco do Fogo do Inferno"] = {
183829,
},
["Teleporte Espreitador do Medo"] = {
183830,
186661,
},
["Golpes Santificados"] = {
183831,
183832,
183833,
},
["Chamas da Legião"] = {
183834,
213382,
225268,
225269,
225270,
},
["Caminho do Templário"] = {
183835,
},
["Revirando"] = {
183838,
},
["Portal Despawn"] = {
183842,
},
["Voz dos Naarus"] = {
183844,
184756,
184757,
},
["Vingança de Alexandros"] = {
183845,
},
["Escudo Chamavil"] = {
183847,
183849,
},
["Sede Satisfeita"] = {
183848,
},
["Transição da Lâmina Sedenta de Sangue"] = {
183850,
},
["Summon Taxi Ysera to Nightmare"] = {
183851,
},
["Toxina Volátil"] = {
183852,
},
["Detonação de Fogovil"] = {
183853,
183856,
183860,
},
["Mudar Nome"] = {
183855,
466245,
466247,
466249,
},
["Ampola de Sangue Demoníaco"] = {
183863,
},
["Devastação Demoníaca"] = {
183865,
183908,
},
["Máscara Gargaveira na Cabeça"] = {
183867,
},
["Alvo de Jubei"] = {
183869,
183877,
},
["Poison Debuff Spam Test"] = {
183871,
},
["Curse  Debuff Spam Test"] = {
183873,
},
["Disease Debuff Spam Test"] = {
183874,
},
["Nightmare 01 Kill Credit"] = {
183875,
},
["Cosmético - Grande explosão de fogo e Nova"] = {
183880,
},
["Talho Infeccionado"] = {
183881,
},
["Cosmético - Ferreiro - Impacto de Vapor d'Água - Na sua frente"] = {
183882,
},
["Uivo de Raiva"] = {
183883,
},
["Vitalidade Corrompida"] = {
183886,
},
["Mecanostruz de Guerra Cruel"] = {
183889,
},
["Cleave"] = {
183890,
},
["Negócio Sangrento"] = {
183893,
},
["Força Roubada"] = {
183901,
},
["Velocidade Roubada"] = {
183904,
},
["Maldição da Apatia"] = {
183905,
},
["Fervor Roubado"] = {
183907,
},
["Chains of Torment (NYI)"] = {
183909,
},
["Summon The Nameless King"] = {
183911,
},
["Uivo Dilacerante"] = {
183917,
186919,
189612,
216843,
},
["Desafio ao Presanegra!"] = {
183918,
183973,
183975,
},
["Signo da Estrela Negra"] = {
183924,
},
["Avançar à Fenda"] = {
183925,
},
["Semblante da Tirania"] = {
183926,
},
["Cibório Malicioso"] = {
183927,
},
["Intuição Súbita"] = {
183929,
},
["Voo de Anzu"] = {
183931,
},
["Penacho Maldito de Anzu"] = {
183932,
},
["Eles São Legião: Rei Voras Morre 02 - Conversa TH"] = {
183937,
},
["Esmagamento Infernal"] = {
183938,
192142,
192709,
245866,
251470,
},
["Backpack Cosmetic"] = {
183939,
},
["Cosmetic - Throw Spear"] = {
183940,
},
["Golpes Vorazes"] = {
183941,
332294,
332296,
},
["Fome Infinita"] = {
183942,
242536,
1222310,
},
["Combustível Limitado"] = {
183945,
250001,
},
["Raio Luz Negra"] = {
183950,
},
["Olhar Duro de Sethe"] = {
183951,
},
["Modificador de Escala -17% a -23%"] = {
183953,
},
["Evoca Guardas Reais de Guilnéas"] = {
185122,
},
["7.0 Artifact Treasure - Interact Effect - Good - Beam"] = {
183954,
},
["Evocar Infernal Brasavil"] = {
183956,
184044,
},
["Injured Druid - Credit Aura"] = {
183958,
},
["Ampola de Aqualuna"] = {
183959,
},
["Pancada Retumbante"] = {
183960,
},
["7.0 Artifact Treasure - Summon Stalker - Good"] = {
183966,
184026,
},
["Notificação de Canalizador Sombrio"] = {
183971,
},
["Imunidade Vil"] = {
183974,
},
["TEMP - DEBUG - Creature Area Trigger Test"] = {
183976,
},
["Demon Invasion Vignette Marker Test"] = {
183980,
},
["Demon Invasion Vignette Marker Test (100 Yds)"] = {
183981,
},
["Spawn Whelpling"] = {
183986,
},
["Raiva Cegante da Matriarca"] = {
183987,
},
["Stage 1 Crystal Hint"] = {
183988,
},
["Maestria: Arauto da Luz"] = {
183997,
},
["Luz do Mártir"] = {
183998,
196917,
219562,
447985,
447988,
447998,
448005,
},
["Prestando Respeito"] = {
183999,
184000,
223415,
251373,
285525,
305185,
1243274,
},
["Place Flowers: AI Cast"] = {
184002,
},
["Summon Skeleton: AI Cast"] = {
184004,
},
["Desaparecimento de Imagens"] = {
184008,
},
["Entrar Fase Combate Pesadelo"] = {
184011,
},
["Feridas Fulgurantes"] = {
184013,
184014,
184015,
184016,
},
["Barganha Vil"] = {
184017,
},
["Verificação de Abandono de Combate"] = {
184019,
184020,
},
["Puncionar Alma"] = {
184021,
},
["Detonação Cronometrada"] = {
184022,
256137,
},
["Espírito do Estômago Cosmético"] = {
184024,
},
["Pesadelo Explosivo"] = {
184029,
209471,
210048,
},
["Desarmar Bomba"] = {
184033,
470522,
470525,
470526,
470527,
470528,
470529,
},
["Fúria Protetora"] = {
184039,
},
["Ativar Estômago - Adicionar"] = {
184040,
184041,
184042,
},
["Lâmina Afiada"] = {
184046,
184050,
184759,
278734,
312415,
318001,
},
["Cuspir Corrupção"] = {
184049,
184928,
208928,
208929,
212850,
218755,
218756,
218757,
218758,
},
["_JKL GetVehiclePassengersTargetingTest"] = {
184051,
},
["Summon Maxwell Tyrosus"] = {
184052,
204822,
},
["Machado"] = {
184055,
281075,
351314,
356904,
410526,
},
["Destruir Totem"] = {
184060,
191525,
211828,
},
["Terra Tonitruante"] = {
184064,
270494,
270498,
275339,
308971,
309031,
309318,
318122,
375384,
408388,
411593,
412644,
448948,
448953,
459120,
459152,
},
["Raio de Corrupção"] = {
184065,
184072,
189598,
189599,
219807,
},
["Profecia do Medo"] = {
184066,
330471,
330473,
330474,
330477,
},
["Alvo Restrito"] = {
184068,
271242,
313020,
455439,
},
["Montar em Gavinha"] = {
184070,
},
["Nova de Ruína"] = {
184075,
},
["Esmagamento Ardente"] = {
184077,
198597,
204982,
},
["Lançamento de Gavinha"] = {
184078,
184079,
},
["Interactive Object Callout"] = {
184080,
},
["Voar para Dalaran"] = {
184082,
184083,
184084,
184213,
191715,
191718,
191720,
191723,
195171,
195270,
197572,
199693,
201016,
202105,
208341,
212060,
212065,
212073,
212077,
217082,
217083,
217088,
217089,
224109,
},
["Evocar Tirion e Tyrosus"] = {
184085,
184086,
184087,
},
["Arco Sangrento"] = {
184090,
},
["Encantar Resgate"] = {
184093,
189904,
199813,
199815,
204414,
204421,
206639,
233128,
245475,
245478,
},
["Crescimento Irrestrito"] = {
184095,
184372,
184373,
},
["Energia Residual"] = {
184096,
184101,
186534,
298220,
393605,
393606,
},
["Espreita Primeva"] = {
184097,
},
["Tracking Quest - The Iron Front"] = {
184099,
184106,
},
["Rescue Ally Area Trigger"] = {
184104,
},
["Pulo do Gato Primevo"] = {
184105,
184109,
},
["Rede Elétrica"] = {
184110,
184111,
},
["Rações do Campo de Batalha"] = {
184112,
184115,
},
["Injetores Nitrosos"] = {
184114,
},
["Dádiva dos Man'ari"] = {
184124,
184125,
},
["Teleport Self - Grove of Cenarius"] = {
184131,
},
["Seguidor: Ariok"] = {
184133,
},
["Legion Forces Kill Credit via Player"] = {
184151,
},
["Correnteza Vil"] = {
184162,
184165,
},
["Explosão Aérea do Guerragronn"] = {
184163,
184192,
},
["Summon Glaciela"] = {
184169,
},
["Alma Fragmentada"] = {
184170,
184186,
},
["Imagem da Alma"] = {
184173,
303616,
303786,
307373,
307390,
313240,
329309,
},
["Arranhão Primevo"] = {
184175,
},
["Mordida Primeva"] = {
184180,
},
["Barra de Pedra de Meridiano Dura"] = {
184182,
184309,
},
["Barra de Pedra de Meridiano Dura Aquecida"] = {
184183,
},
["Guarda-braços Gasto de Pedra de Meridiano Dura"] = {
184184,
},
["Guarda-braços de Pedra de Meridiano Dura"] = {
184185,
},
["Refeição Gosmenta"] = {
184187,
},
["THE IRON FRONT TEST"] = {
184191,
},
["Fogo Lunar Primevo"] = {
184196,
},
["Barreira Atormentada"] = {
184198,
186786,
189683,
},
["Projéteis de Curto Alcance"] = {
184202,
},
["Evocar Espírito Cosmético"] = {
184203,
184685,
},
["Fogo Estelar Primevo"] = {
184204,
},
["Ventania Chamavil"] = {
184206,
184209,
},
["Chuva Estelar Primeva"] = {
184207,
},
["Shadow Hand Cosmetic"] = {
184210,
},
["Sucata Aquecida Pequena"] = {
184214,
},
["Sucata Aquecida Média"] = {
184215,
},
["Sucata Aquecida Grande"] = {
184216,
},
["Guarda-dedos de Sucata"] = {
184217,
},
["Guarda-palma de Sucata"] = {
184218,
},
["Protetores de Mão de Sucata"] = {
184219,
},
["Guarda-punho de Sucata"] = {
184220,
},
["Bandeira Neutra"] = {
184221,
},
["Libertar Prisioneiros do Atormentador"] = {
184224,
},
["Calcinação Vil"] = {
184228,
184233,
217803,
217804,
240378,
240379,
251975,
},
["Dominador Sargerei - Notificação"] = {
184230,
},
["Ampola Ensanguentada"] = {
184231,
},
["Tenham medo!"] = {
184238,
190739,
},
["Palavra Sombria: Agonia"] = {
184239,
},
["Colher de Herborista Simples"] = {
184240,
},
["Queue for Maw of Nashal"] = {
184245,
},
["Loucura Ululante"] = {
184249,
},
["Ira de Ysera"] = {
184253,
184254,
184255,
185887,
185893,
187586,
187587,
187588,
187589,
187599,
187600,
187601,
187602,
193185,
193186,
193189,
193205,
193206,
193207,
193208,
193487,
193488,
},
["Espirro de Sangue do Lorde Abissal"] = {
184257,
},
["Runa de Proteção"] = {
184260,
},
["Evocar Grão-Cavaleiro Sangueroico"] = {
184261,
},
["Evocar Mehlar Aurolume"] = {
184262,
},
["Caos Desencadeado"] = {
184265,
186123,
186124,
},
["Alvoroço Vitorioso"] = {
184267,
},
["Ativar Final"] = {
184269,
},
["Espelho em Chamas"] = {
184270,
184271,
184272,
184273,
184274,
},
["Impulso Brasavil"] = {
184277,
184283,
184295,
185049,
},
["Rompendo Lacre"] = {
184285,
},
["Capacitor das Almas"] = {
184291,
},
["Eu sou um Mapa Goblínico"] = {
184299,
},
["Sopro Torturado"] = {
184302,
},
["Implosão Caótica"] = {
184303,
184305,
184318,
184321,
},
["Auxílio de Ysera"] = {
184304,
},
["Gancho!"] = {
184307,
351401,
351402,
352474,
352475,
352496,
352531,
354211,
},
["Fragmentos de Pedra de Meridiano"] = {
184310,
},
["Liberte Maiev"] = {
184311,
},
["Montes de Escória de Pedra de Meridiano"] = {
184312,
},
["Lingotes de Pedra de Meridiano Dura"] = {
184313,
},
["Lingote de Pedra de Meridiano Dura Aquecido"] = {
184314,
},
["Prego de Pedra de Meridiano Dura"] = {
184315,
},
["Olho da Morte"] = {
184324,
},
["Evocar Visão da Morte"] = {
184326,
184594,
},
["Descenso do Delírio"] = {
184327,
296262,
302468,
304726,
304728,
304731,
304733,
304735,
304792,
304794,
304797,
304812,
304814,
},
["Plantando Semente do Mundo"] = {
184332,
},
["Crédito pela Morte do Ponto de Captura"] = {
184333,
},
["Barra de Pedra de Meridiano Muito Quente"] = {
184336,
},
["Caneleira de Pedra de Meridiano"] = {
184337,
},
["Guarda-salto de Pedra de Meridiano"] = {
184338,
},
["Guarda-pé de Pedra de Meridiano"] = {
184339,
},
["Guarda-sola de Pedra de Meridiano"] = {
184340,
},
["Guarda-rosto de Pedra de Meridiano"] = {
184341,
},
["Domo de Pedra de Meridiano"] = {
184342,
},
["Guarda-pescoço de Pedra de Meridiano"] = {
184343,
},
["Botas de Pedra de Meridiano Feitas à Mão"] = {
184344,
},
["Elmo de Pedra de Meridiano Feito à Mão"] = {
184345,
},
["Nightmare 02 Tracking Flag Complete"] = {
184349,
},
["Machado Uivante"] = {
184350,
184369,
184370,
184379,
184392,
},
["Summon Wrathguard"] = {
184351,
},
["Regeneração Enfurecida"] = {
184364,
316474,
397410,
397411,
397412,
},
["Salto Demolidor"] = {
184365,
184366,
185379,
185384,
185584,
188562,
},
["Espírito Cosmético"] = {
184375,
184451,
},
["Picareta de Mineração Simples"] = {
184376,
},
["Consumir Espírito"] = {
184378,
422527,
1226303,
1226306,
1226355,
1226436,
1248698,
1248699,
1248701,
},
["Batida Interruptiva"] = {
184381,
},
["Black Rook Hold Ghost Visual"] = {
184387,
},
["Permanent Feign Death (25 yds AoE, Stun, Untrackable, ImmunePC, ImmuneNPC)"] = {
184390,
},
["Punhalada Sanguinária"] = {
184399,
184411,
184415,
},
["Bonus Objective:Bone"] = {
184400,
},
["Guarda-braços de Pedra de Meridiano Gravados"] = {
184403,
},
["Guarda-braços Cobertos de Enxofre"] = {
184405,
},
["Guarda-braços Incrustados de Enxofre"] = {
184407,
},
["Guarda-braços de Pedra de Meridiano Magistral"] = {
184408,
},
["Coerção"] = {
184409,
348095,
348096,
},
["Semente da Peste"] = {
184416,
1233900,
},
["Explosão Antiaérea"] = {
184420,
184427,
186304,
},
["Brittle Warrior:Ribcage"] = {
184423,
},
["Carregando Lanças"] = {
184426,
},
["Canalização Cosmética de Água Makrura"] = {
184432,
},
["Lançando Rede"] = {
184433,
},
["Limpar Cobertura"] = {
184434,
},
["Evocar Projétil"] = {
184435,
},
["Alma Instável"] = {
184437,
186634,
201521,
235117,
235125,
235133,
235138,
240170,
240209,
243275,
243276,
249912,
254062,
272248,
318893,
318894,
339639,
1249198,
1281512,
},
["Barra de Demonaço"] = {
184442,
},
["Titã de Pedra"] = {
184443,
},
["Demon Hunter: Learn New Ability Spell Visual Test"] = {
184444,
},
["Shadow Beam Cosmetic"] = {
184445,
},
["Chutar Papel"] = {
184446,
},
["Marca do Necromante"] = {
184449,
184450,
184676,
185065,
185066,
185074,
187183,
321802,
},
["Depósito de Pedra de Meridiano"] = {
184454,
184456,
184457,
},
["Gerar Explosão de Armadilha do Tesouro"] = {
184462,
},
["Summon - Soul Orb"] = {
184466,
},
["Prender Elemental da Água"] = {
184467,
},
["Feixe Titânico"] = {
184468,
184523,
},
["Espírito Fortalecido"] = {
184469,
210544,
210549,
},
["Névoa do Caos"] = {
184471,
184472,
184473,
184475,
},
["Teleporte Eredar"] = {
184474,
},
["Divine Retribution Damage Prototype"] = {
184477,
},
["Filhote de Éter Perdido"] = {
184481,
},
["Brasinha"] = {
184482,
},
["Pular para o chão Cosmético"] = {
184483,
184768,
},
["Estrato de Pedra de Meridiano"] = {
184484,
184485,
184486,
},
["Pedra de Meridiano Viva"] = {
184488,
184489,
184490,
},
["Depósito de Vilardósia"] = {
184492,
184493,
184494,
},
["Estrato de Vilardósia"] = {
184496,
184497,
184498,
},
["Vilardósia Viva"] = {
184500,
184501,
184502,
},
["Enxofre Infernal"] = {
184504,
184505,
191970,
},
["Mascote Sentar/Dormir/Dançar/Usar/Especial"] = {
184506,
},
["Soul Orb - Despawn"] = {
184509,
},
["Eu sou um Transporte da Horda de Ferro"] = {
184512,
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
["Create - Area Trigger (Soul Orb)"] = {
184516,
},
["Cooldown: Creature Special 1 (3s)"] = {
184517,
},
["Transporte Explode"] = {
184522,
},
["Meteoro Cadente"] = {
184524,
333167,
333170,
333182,
357271,
357274,
},
["Magic Burst Impact (Base / Offset up)"] = {
184536,
},
["Escudo Vil"] = {
184538,
184949,
191170,
199103,
202311,
206638,
231831,
244909,
244910,
245218,
248623,
249131,
253277,
253278,
254364,
256055,
1217415,
1217989,
},
["Evocar o Espírito da Bruxa Má"] = {
184539,
184541,
},
["Afundar"] = {
184544,
234214,
306149,
},
["O Véu"] = {
184546,
},
["O Véu - limpeza"] = {
184547,
},
["Darkwater Dryad Channel"] = {
184548,
},
["Pânico!"] = {
184549,
247279,
269278,
411635,
},
["Restos Profanados"] = {
184550,
},
["Égide Profana"] = {
184552,
184554,
},
["Portal do Pesadelo"] = {
184555,
204617,
208573,
208725,
208738,
312722,
},
["Erupção Espiritual"] = {
184559,
},
["Reverse Cast Ride Skeletal Gryphon Dropoff"] = {
184569,
},
["Executar missão de introdução às docas"] = {
184570,
184577,
},
["Nova de Cerco Arrasadora"] = {
184571,
},
["Ilusão de Aktar"] = {
184572,
184581,
},
["Imbuir em Sombras"] = {
184573,
},
["Manto Dobra-Luz"] = {
184574,
},
["Lâmina da Justiça"] = {
184575,
283580,
294072,
327981,
357784,
357786,
363971,
404358,
},
["Virar Pedra Rúnica"] = {
184579,
},
["Cancelar Aura Cosmética"] = {
184580,
},
["Evocar Pedra Rúnica"] = {
184582,
184792,
184794,
192155,
192156,
192157,
},
["Eye On the Prize: Summon Infernal Ball Bunny"] = {
184583,
},
["Pedra Rúnica Ativada"] = {
184585,
},
["Toque de Mortalidade"] = {
184586,
184587,
},
["Activate Pillars Start"] = {
184588,
},
["Desaparecer Pedra Rúnica"] = {
184589,
184796,
184797,
},
["Plantando"] = {
184593,
184604,
184605,
219448,
223210,
223213,
226504,
226505,
268950,
290794,
293884,
319376,
370892,
406701,
},
["Dicas de Colocação da Bomba de Luz"] = {
184598,
},
["Impacto do Fogo do Inferno"] = {
184607,
184608,
184621,
},
["Limpar Todas as Auras"] = {
184609,
},
["Escravizar a Mente"] = {
184614,
184615,
},
["Conquistas de Feitiço do Gnoll de Negraluna"] = {
184616,
},
["Coalescer Espíritos"] = {
184618,
},
["Detonação do Fogo do Inferno"] = {
184623,
},
["Bênção dos Reis Caídos"] = {
184624,
},
["Summon Hand of Argus"] = {
184625,
184661,
184663,
184664,
184667,
184668,
184706,
184708,
184711,
184712,
184713,
184715,
186173,
186174,
186175,
186176,
},
["Luz Maculada"] = {
184629,
},
["Confortar Mascote"] = {
184634,
},
["Morte de Ariok"] = {
184642,
},
["Val'sharah - Fall of the Awakened Scene - JSB"] = {
184643,
},
["Instigador Demoníaco"] = {
184648,
},
["Ysera (Circling) - OnSpellHit Ping - twh"] = {
184650,
},
["Face do Pesadelo"] = {
184657,
184673,
184677,
184678,
203025,
203909,
204084,
},
["Barreira Demoníaca"] = {
184658,
184660,
},
["Cosmetic Water Explosion Toss (Large)"] = {
184659,
},
["Despawn Area Trigger"] = {
184666,
},
["Forma Ilusória"] = {
184669,
},
["Emissão de Sombra Vil"] = {
184670,
},
["Infusão de Sombra Vil"] = {
184671,
},
["Horror Uivante"] = {
184679,
184680,
184681,
184683,
184684,
},
["Anel de Destruição"] = {
184690,
184697,
185426,
},
["Congelar Glaciela"] = {
184691,
},
["Copiar o nome e a aparência"] = {
184694,
},
["Ping de Morte do Jogador"] = {
184695,
184702,
},
["Clonar Aparência do Jogador"] = {
184701,
474022,
1286563,
},
["Mãos em Chamas"] = {
184703,
221502,
221504,
260573,
260575,
},
["Interrogatório do Demônio Allari: Feixe Foice"] = {
184710,
},
["Dummy Boneco Atirador"] = {
184714,
},
["Darkwater Keeper Channel"] = {
184716,
},
["Especial"] = {
184717,
184718,
184719,
184786,
},
["Mítico - Adicionar Morte"] = {
184722,
},
["Ampola de Purificação do Mal"] = {
184727,
},
["Barril"] = {
184728,
184741,
184751,
184752,
186818,
186821,
210265,
211063,
271182,
271183,
1258500,
},
["Fel Beam Cosmetic"] = {
184731,
187195,
218551,
},
["Talho do Fogo do Inferno"] = {
184734,
},
["Pedra do Firmamento"] = {
184735,
184737,
184738,
184758,
},
["Fel Hand Cosmetic"] = {
184736,
186150,
186151,
250923,
},
["Evocar Guardião do Portal"] = {
184739,
190402,
190403,
190404,
190405,
},
["Evocar Diabrete do Portal"] = {
184742,
},
["Evocar Cão do Portal"] = {
184743,
},
["Invasor Guardião Colérico Preso: Fingir de Morto Permanente c/ Continência em Congelamento do Quadro"] = {
184744,
},
["The Art of Demonsteel: Play Scene - Triple Hit"] = {
184749,
},
["Preencher Barril"] = {
184755,
396616,
396698,
396699,
},
["Olho da Morte de Kilrogg"] = {
184762,
},
["Spirit Bear (Summon)"] = {
184765,
},
["Clone Me! (Self)"] = {
184766,
},
["Decreto do Tirano"] = {
184767,
},
["Imortalidade do Tirano"] = {
184770,
},
["Vitalidade do Vindicante"] = {
184771,
},
["ForceCast - Clone Demon Creator"] = {
184772,
},
["Ao Combate: Evocar Arquimago Hadggar"] = {
184775,
},
["Ysera (Circling) - OnSpawn Periodic Aura - twh"] = {
184776,
},
["Rejuvenescimento de Ysera"] = {
184781,
},
["Temp - Cutscene"] = {
184782,
184790,
194132,
},
["Overrun and Overgrown Kill Credit"] = {
184789,
},
["Fuga de Ariok"] = {
184791,
184795,
},
["Agitar"] = {
184793,
184807,
184808,
184811,
184814,
184815,
184816,
255615,
299067,
299107,
},
["Activate Pillars Cancel"] = {
184798,
},
["Evocar Defensor Elemental"] = {
184803,
},
["Seguidor: Lady Liadrin"] = {
184818,
},
["Seguidor: Aponi Crina Clara"] = {
184819,
},
["Vulnerabilidade Impensada"] = {
184824,
},
["Seguidor: Vindicante Boros"] = {
184825,
},
["Well of Souls Cosmetic"] = {
184829,
},
["Torch Flame Visual"] = {
184830,
},
["Incense Visual"] = {
184831,
},
["Irradiar"] = {
184832,
},
["Ashen"] = {
184833,
186015,
},
["Glowing Hands"] = {
184834,
},
["Substituição da Animação de Pairar"] = {
184840,
},
["_JKL Hotfix Test - New Spell + Visual"] = {
184841,
},
["Espada Íntegra"] = {
184843,
251628,
},
["Lâmina Santificada"] = {
184848,
184849,
184850,
},
["Tempestade da Vingança"] = {
184851,
184855,
},
["Radioativo"] = {
184852,
184853,
184854,
},
["VFX Bunny -  Spirit Chain"] = {
184856,
},
["Exposição – Sombra"] = {
184858,
},
["Doença da Radiação"] = {
184861,
184888,
184889,
304802,
304803,
},
["Canalização de Runa"] = {
184862,
},
["Mod % Dano Realizado +100% (Todas as escolas de magia)"] = {
184868,
},
["Almas Distorcidas"] = {
184870,
184871,
},
["Caveira Gritadora"] = {
184872,
184873,
},
["Celeridade de Lince"] = {
184877,
},
["Guardião Impávido"] = {
184878,
185321,
334993,
1225672,
},
["Conversa de Aktar"] = {
184882,
192524,
192525,
192527,
},
["7.0 Artifact Treasure - Altar - Prayer"] = {
184883,
},
["Exposição – Fogo"] = {
184884,
},
["Exposição – Natureza"] = {
184885,
},
["Legion Structure Spawn Cosmetic"] = {
184892,
},
["Espiral Profana"] = {
184897,
184968,
},
["Obliteração Congelada"] = {
184898,
184982,
},
["Senhor das Feras"] = {
184900,
223727,
},
["Visão Longínqua"] = {
184901,
},
["Breu"] = {
184902,
},
["Arcanista Selvagem"] = {
184903,
},
["Piromania"] = {
184904,
},
["Lança Atroz"] = {
184905,
185058,
},
["Movimentos Elusivos"] = {
184906,
},
["Sol Furioso"] = {
184908,
},
["Luz Amplificadora"] = {
184909,
185100,
},
["Dádiva do Salvador"] = {
184910,
185101,
},
["Foco da Vingança"] = {
184911,
185102,
},
["Disciplina dos Naaru"] = {
184912,
185103,
},
["Fadiga Mental"] = {
184915,
185104,
},
["Mutilador Tóxico"] = {
184916,
},
["Lâmina Esvisceradora"] = {
184917,
},
["Escondidos na Escuridão"] = {
184918,
},
["Maré Baixa"] = {
184921,
185201,
429045,
1242662,
},
["Epidemia"] = {
184922,
207317,
212739,
215969,
1237172,
},
["Enxame de Gul'dan"] = {
184923,
},
["Flambado"] = {
184924,
185229,
},
["Surto Tático"] = {
184925,
186604,
},
["Fúria do Berserker"] = {
184926,
185230,
},
["Tormento Agrilhoado"] = {
184931,
184942,
184943,
184964,
185005,
},
["Percepção da Morte"] = {
184934,
469642,
},
["Controlar Servo Terrano"] = {
184935,
},
["Impacto Ocular"] = {
184936,
184939,
184940,
359359,
1243769,
1243772,
1243774,
1243777,
1246923,
},
["Evoca Magos do Kirin Tor"] = {
184950,
},
["Evoca Cavaleiros de Ventobravo"] = {
184951,
},
["7.0 Artifact Treasure - Altar - Prayer Puddle"] = {
184953,
},
["7.0 Artifact Treasure - Altar - Prayer Master"] = {
184961,
},
["7.0 Artifact Treasure - Altar - Prayer Lightning"] = {
184962,
},
["Marca do Rastreador"] = {
184969,
},
["Flag Quest"] = {
184971,
187081,
189764,
266317,
267099,
268254,
273167,
275710,
305258,
},
["Felstalker Spawn"] = {
184973,
},
["Luz de Netaira Periódica"] = {
184977,
},
["Wrathguard Spawn"] = {
184981,
},
["Amalgamação "] = {
184987,
},
["Corrente Superior Direita"] = {
184988,
264563,
},
["Corrente Superior Esquerda"] = {
184992,
264564,
},
["Corrente Inferior Direita"] = {
184993,
264565,
},
["Quebrar Espírito"] = {
184994,
185006,
305366,
305368,
305369,
1270278,
},
["Corrente Inferior Esquerda"] = {
184995,
264566,
},
["Detecção de Cura"] = {
184998,
},
["Canhão de Fogo Vil"] = {
185007,
},
["Scene: Velhari/Gorefiend Talk - Summon Velhari"] = {
185009,
},
["Postura de Sacrifício"] = {
185010,
},
["Catapult A"] = {
185012,
},
["Caos Concentrado"] = {
185014,
328438,
},
["7.0 Artifact Treasure - Detected DK/Paladin"] = {
185018,
},
["Chamado às armas!"] = {
185020,
185021,
185023,
185025,
},
["Catapult B"] = {
185022,
},
["Tyr's Hand Visual"] = {
185029,
185031,
},
["Evocando"] = {
185030,
199966,
199967,
199971,
208042,
208058,
212241,
212424,
212434,
234316,
237713,
292733,
295482,
295486,
295487,
295488,
341652,
341656,
341659,
343489,
350572,
371417,
1224126,
1250163,
1252782,
1265556,
1266479,
1287720,
},
["Vidente das Runas Confrontado"] = {
185032,
},
["Teleporte para Helheim"] = {
185033,
185037,
},
["Cosmetic - Purple Portal Glow"] = {
185040,
},
["Projétil Fogo do Inferno"] = {
185042,
185044,
185067,
},
["Um Favor para o Sr. Grilhão: Evocar Seska Presamar"] = {
185045,
},
["Start Event"] = {
185051,
240961,
},
["Kodo de Guerra Cruel"] = {
185052,
},
["Um Favor para o Sr. Grilhão: Evocar Cutila Montrovão"] = {
185054,
},
["Sino do Pesadelo"] = {
185055,
},
["Um Favor para o Sr. Grilhão: Evocar Rosh Gentil"] = {
185056,
},
["Deterioração"] = {
185057,
},
["Evocar Espírito Guerreiro"] = {
185060,
253532,
},
["Quebrar Lança"] = {
185061,
398998,
},
["Evocar Espírito Místico"] = {
185063,
},
["Evocar Espírito do Cavalgante de Dragão"] = {
185064,
},
["Crematória Purificada"] = {
185068,
198754,
199685,
},
["Vinhas Folhacardo"] = {
185069,
},
["Evocar Crematória"] = {
185070,
185078,
},
["Libertar Asaluna"] = {
185071,
225082,
234146,
},
["Um Favor para o Sr. Grilhão: Evocar Graça, a Verde"] = {
185073,
},
["Evocar Asaluna Libertado"] = {
185076,
},
["Summon Sandfury Illusion"] = {
185079,
185081,
185082,
185084,
185085,
},
["Determinação Infinita"] = {
185086,
},
["Bênção do Vigia Anciente"] = {
185088,
},
["Presença Inspiradora"] = {
185089,
185090,
192944,
320973,
320980,
327808,
327812,
335034,
343502,
382310,
1264923,
},
["Falha"] = {
185094,
219420,
259471,
261123,
261125,
271695,
382142,
412478,
419581,
419590,
1323780,
},
["Golpe Surpresa"] = {
185096,
277375,
},
["Tocha Acesa"] = {
185109,
277541,
280588,
280590,
280591,
289578,
1281488,
1281490,
1281518,
1299520,
1299521,
},
["Ping Legion Invaders"] = {
185111,
},
["Montar Juba da Noite"] = {
185112,
},
["Lançar Espinheiras"] = {
185113,
186638,
},
["Impulso Vil"] = {
185117,
185118,
188669,
192611,
195072,
197514,
197515,
197518,
197520,
197922,
197923,
199737,
200879,
202817,
202829,
205066,
208101,
223107,
223109,
239812,
239813,
290322,
290323,
290332,
344865,
346123,
389659,
394564,
418000,
418625,
427747,
427785,
427857,
427867,
427873,
427891,
427909,
429365,
429370,
429469,
429475,
429505,
1222992,
1222993,
1223034,
1223042,
1223068,
1223069,
1223076,
1223080,
1223097,
1223109,
1224987,
1225005,
1233860,
1233861,
1233863,
1233923,
1233959,
},
["Talho de Lâmina Vil"] = {
185119,
212950,
212951,
},
["Summon - Colborn the Unworthy 001"] = {
185120,
},
["Repugnância"] = {
185124,
337357,
},
["Evocar Engenhoqueiros de Gnomeregan"] = {
185125,
},
["Item - Monge T18 Tecelão da Névoa 2P Bônus"] = {
185126,
},
["Carregar Pano"] = {
185132,
},
["Holy Beam Cosmetic"] = {
185133,
},
["Arco de Energia"] = {
185144,
386135,
386141,
386240,
386242,
},
["Frenesi Rúnico"] = {
185151,
},
["Vinculação de Chamas"] = {
185152,
},
["Estender Vida"] = {
185158,
185208,
},
["Evocar Pesadelo-de-sabre"] = {
185161,
},
["Maestria: Presença Demoníaca"] = {
185164,
},
["Sea Dog Visual"] = {
185166,
},
["7.0 Val'sharah - BO: Faerie Pond - Monster - Sprite - twh"] = {
185174,
},
["Completamente Curado"] = {
185176,
},
["Force Cast - Drain Soul"] = {
185179,
},
["Torreta de Ferro"] = {
185184,
},
["Transformação do Senhor da Perdição"] = {
185192,
185193,
185194,
185196,
185198,
},
["Gossip Interact"] = {
185195,
},
["Afinidade Bestial"] = {
185202,
},
["Queda do Meridiano: Cena do Jogo - Dragão Ergue Cristal Grande"] = {
185203,
},
["Ativação de Fera Atroz"] = {
185204,
},
["Cura Misericordiosa"] = {
185207,
},
["Force Cast - Kneel Before Helira"] = {
185211,
},
["Timed Phase Update - 7 Seconds"] = {
185225,
},
["Resplendor de Anzu"] = {
185239,
},
["Evocar Ressonância Fantasmagórica"] = {
185243,
185251,
},
["General Trigger 1 to Target"] = {
185246,
},
["Drunk Sea Dog Visual"] = {
185247,
},
["Scene: Oronok Destroys Wall - Yrel"] = {
185253,
},
["Scene: Oronok Destroys Wall - Drek'thar"] = {
185254,
},
["Visual de Poder da Torre"] = {
185256,
185257,
},
["Item - Monge T18 Tecelão da Névoa 4P Bônus"] = {
185258,
},
["Grommash"] = {
185263,
185578,
190734,
},
["Summon Nightmane - 2"] = {
185264,
},
["Pela Aliança!"] = {
185265,
279533,
289062,
418047,
425720,
460680,
},
["Summon Nightmane - 3"] = {
185266,
},
["Vehicle Aura"] = {
185270,
257384,
326720,
346154,
350341,
},
["Arganoth 25% Conversation"] = {
185271,
},
["Canalização da Terra Nível 2"] = {
185272,
},
["Fel Wall Prop Breaking - Earth"] = {
185273,
},
["Tempestade de Caos"] = {
185277,
185278,
185279,
},
["Ressuscitar Elindya"] = {
185285,
},
["Scene: Oronok Destroys Wall - A"] = {
185286,
},
["Extrair Espírito"] = {
185287,
185722,
307790,
},
["7.0 - Soul Explosion"] = {
185289,
},
["Guia de Marcador de Trilha Vertical"] = {
185290,
},
["Guia de Marcador de Trilha Horizontal"] = {
185292,
},
["Item - Druida T18 Restauração 2P Bônus"] = {
185294,
},
["All-Seeing Eye"] = {
185295,
},
["Infernal Spawn v2"] = {
185302,
185303,
185309,
185310,
205266,
205267,
227657,
},
["Evocador Sátiro Demonero"] = {
185305,
},
["Summon Ashildir's Guard  001 - Quest Beat up Bloodbeard"] = {
185308,
},
["Frasco Rubro"] = {
185311,
212198,
224557,
248774,
283672,
354494,
1293149,
},
["Sombras Copiosas"] = {
185314,
197551,
197578,
212267,
213395,
213397,
213411,
213576,
213583,
216870,
216871,
216872,
216873,
216875,
226312,
1271702,
},
["Conversation - Finale Gul'dan Shouts at Player"] = {
185316,
},
["Scene: Gul'dan After Cyrukh Killed - Gul'dan"] = {
185317,
},
["Corrente Vil"] = {
185322,
202825,
202826,
214625,
216819,
216821,
230875,
},
["Golpe Ilusório"] = {
185325,
199232,
199235,
199250,
},
["Scene: Oronok and Allies Inside Refuge - Yrel"] = {
185332,
},
["Definir Vida 1 e Estado Morto"] = {
185333,
},
["Scene: Oronok and Allies Inside Refuge - Drek'thar"] = {
185336,
},
["Definir Vida 50% e Estado Morto"] = {
185341,
},
["Summon Sky-Marshal Stonebraid"] = {
185342,
},
["Riposta Sombria"] = {
185343,
185345,
185348,
185349,
},
["Recém-reforçado"] = {
185344,
},
["Doug Test - Phase Shift Spell"] = {
185346,
},
["Scene: Oronok and Allies Inside Refuge - Shamans"] = {
185351,
},
["Aura - Fragmentos Coletados"] = {
185352,
},
["No Celesfogo"] = {
185359,
},
["Shivering Ashmaw Cub Area Trigger"] = {
185363,
},
["Poder do Templário"] = {
185368,
},
["Maré de Sombras"] = {
185376,
185377,
185382,
185383,
185386,
},
["Aventureiro de Negraluna"] = {
185381,
185387,
185391,
},
["Sombra Enganadora"] = {
185385,
201885,
201892,
},
["Fúria Sanguínea"] = {
185388,
356393,
},
["Pisada Retalhadora"] = {
185389,
185395,
257767,
257768,
},
["Breu Absoluto"] = {
185394,
389783,
},
["Contador da Imagem"] = {
185396,
186956,
},
["Item - Druida T18 Restauração 4P Bônus"] = {
185397,
},
["Item - Monge T18 Mestre Cervejeiro 2P Bônus"] = {
185398,
},
["Item - Monge T18 Mestre Cervejeiro 4P Bônus"] = {
185399,
},
["Artifact Weapon Visual Copy"] = {
185402,
},
["Veneno Sangue Pétreo Oculto"] = {
185403,
},
["Ventania Tempestavil"] = {
185405,
185406,
185407,
185408,
185410,
},
["Vignette Reward - Shivering Ashmaw Cub"] = {
185412,
},
["Canalização Sagrada - Nível 2"] = {
185414,
190933,
},
["Fel Wall Prop Breaking - Holy"] = {
185418,
190929,
},
["TEST LOL"] = {
185423,
},
["Erupção Volátil"] = {
185429,
286907,
307582,
307583,
307587,
307593,
308178,
314583,
314584,
331026,
453044,
453046,
453057,
453066,
455156,
460036,
462251,
462252,
462253,
462254,
462255,
464989,
465941,
474007,
1261067,
1261069,
1261070,
1277946,
1316812,
},
["Permitir Missão Ursinho Trêmulo"] = {
185439,
},
["Ameaça aos Invasores da Legião"] = {
185441,
},
["Choque Nitroelétrico"] = {
185443,
185572,
185573,
},
["Rasgar em Pedaços"] = {
185450,
185451,
},
["Teleporte para Baixo"] = {
185453,
187745,
227246,
227247,
},
["Teleporte para o Meio"] = {
185454,
187744,
},
["Correntes do Desespero"] = {
185456,
},
["Evocação de Bruxo"] = {
185463,
},
["Fórmula da Supremacia"] = {
185464,
},
["MRN Reuse"] = {
185466,
},
["Tintura da Supremacia"] = {
185470,
},
["Fórmula de Flexibilidade"] = {
185471,
},
["Tintura de Flexibilidade"] = {
185472,
},
["Fórmula de Deflexão"] = {
185474,
},
["Tintura de Deflexão"] = {
185475,
},
["Tintura de Destreza"] = {
185476,
},
["Fórmula de Destreza"] = {
185477,
},
["Fórmula de Defesa"] = {
185478,
},
["Tintura de Defesa"] = {
185479,
},
["Fórmula de Divergência"] = {
185480,
},
["Tintura de Divergência"] = {
185481,
},
["Fórmula de Alacridade"] = {
185482,
},
["Tintura de Alacridade"] = {
185483,
},
["Fórmula de Precisão"] = {
185484,
},
["Tintura de Precisão"] = {
185485,
},
["Loop Personalizado 01"] = {
185486,
},
["Loop Personalizado 02"] = {
185487,
},
["Loop Personalizado 03"] = {
185488,
},
["Tônico Curativo de Negraluna"] = {
185490,
},
["Poção de Cura do Gladiador"] = {
185491,
},
["Mining Trap - Leystone Deposit"] = {
185496,
},
["Summon Ore Protector"] = {
185498,
185776,
},
["Ofensiva Ígnea"] = {
185500,
185501,
},
["Pesadelo Engolfante"] = {
185504,
},
["Summon Rethu A"] = {
185505,
},
["Criar Guarnição: Artefato"] = {
185506,
192190,
192191,
309389,
309390,
393759,
462901,
},
["NPC  Aggro Area Trigger Large"] = {
185507,
},
["Fogo Vil Pequeno"] = {
185511,
},
["Fogo Vil Médio"] = {
185514,
},
["Correntes do Desespero - Detector de Veículo"] = {
185516,
},
["Correntes do Desespero - Aura de Alvo A"] = {
185517,
185526,
185527,
185537,
},
["Brasavil Caótica"] = {
185518,
186082,
},
["Glóbulo de Fogo"] = {
185519,
},
["Glóbulo Pútrido"] = {
185521,
},
["Mining Trap - Leystone Seam"] = {
185528,
},
["Mining Trap - Living Leystone"] = {
185529,
},
["Summon Rethu B"] = {
185530,
},
["Summon Rethu C"] = {
185531,
},
["Cancel Quest - Machines of War"] = {
185532,
},
["Ruptura Rápida"] = {
185539,
197952,
},
["Substituir e Barrar"] = {
185540,
},
["Presença Arrebatadora"] = {
185541,
185544,
185610,
},
["Item - Bônus 2P Monge Andarilho do Vento T18"] = {
185542,
},
["Item - Bônus 4P Monge Andarilho do Vento T18"] = {
185543,
},
["Item - Bônus 2P Paladino Sagrado T18"] = {
185545,
},
["Correntes do Desespero - Aura de Alvo B"] = {
185546,
185547,
185548,
185549,
},
["Correntes do Desespero - Aura de Alvo C"] = {
185550,
185551,
185552,
185553,
},
["Frenesi Sangrento"] = {
185554,
209037,
265633,
378739,
407412,
1265063,
},
["Bicada Dilacerante"] = {
185557,
},
["Patada Poderosa"] = {
185559,
326997,
},
["Antydas Nightcaller Interaction Tracking"] = {
185560,
},
["Salvação Imorredoura"] = {
185563,
185577,
},
["Dar Motivador Nitroelétrico"] = {
185564,
},
["Faca Envenenada"] = {
185565,
291355,
},
["Conversation A"] = {
185566,
},
["Conversation B"] = {
185567,
},
["Conversation C"] = {
185568,
},
["Conversation D"] = {
185569,
},
["Conversation E"] = {
185570,
},
["Item - Bônus 4P Paladino Sagrado T18"] = {
185571,
},
["Tributo do Sinalizador"] = {
185576,
},
["Item - Bônus 2P Paladino Retribuição T18"] = {
185581,
},
["Despausar"] = {
185583,
},
["Esmurrado até virar farinha"] = {
185586,
},
["Rosquinha de Negraluna Dormida"] = {
185587,
},
["Esmurrado"] = {
185588,
},
["Caranguejo Casca-fantasma"] = {
185591,
},
["Gateway Destruction Visual"] = {
185595,
},
["Canhões de Fogo do Inferno"] = {
185596,
185597,
200461,
200463,
224955,
224957,
224959,
},
["Erupção Violenta"] = {
185598,
185599,
185600,
185602,
185608,
185612,
185617,
219913,
405375,
405383,
407507,
407775,
408992,
409004,
},
["Blorp"] = {
185601,
},
["Construir Destróier"] = {
185603,
189658,
},
["Disparo Debilitante"] = {
185605,
},
["Bomba de Porão"] = {
185606,
},
["Teleporte: Destroços do Celesfogo"] = {
185613,
},
["Maw of Nashal Alliance Outro"] = {
185614,
},
["Teleporte: Destroços da Frota Renegada"] = {
185615,
},
["Maw of Nashal Horde Outro"] = {
185616,
},
["Morte ao Valhallas"] = {
185620,
185622,
},
["Bônus da Horda"] = {
185621,
228742,
},
["Bônus da Aliança"] = {
185623,
228741,
228836,
},
["Correntes do Desespero - Dissipar"] = {
185624,
185629,
},
["Morte Fingida do Guerreiro"] = {
185627,
},
["Bombas de Malwick"] = {
185628,
186126,
},
["Esperança Abandonada"] = {
185630,
},
["Caos Abominável"] = {
185635,
207384,
314598,
314600,
314601,
1281635,
1281636,
},
["Pancada de Lança"] = {
185641,
},
["Arrastar"] = {
185642,
185651,
434006,
434010,
474682,
},
["Asas da Liberdade"] = {
185647,
239737,
239738,
1241704,
},
["Item - Bônus 4P Paladino Retribuição T18"] = {
185648,
},
["Attack Override"] = {
185654,
},
["Piloto das Asas da Liberdade"] = {
185655,
},
["Aniquilação Sombra Vil"] = {
185656,
},
["Scene: Val'kyr Rescue Player"] = {
185673,
185674,
},
["Item - Bônus 2P Paladino Proteção T18"] = {
185675,
},
["Alívio do Vingador"] = {
185676,
},
["Item - Bônus 4P Paladino Proteção T18"] = {
185677,
},
["Golpe a Esmo"] = {
185684,
221354,
221356,
},
["Bicada Furiosa"] = {
185685,
188894,
257054,
},
["Defeito de Hardware"] = {
185688,
},
["P4 Transformar"] = {
185690,
},
["Imbuir Braço"] = {
185691,
},
["Talho de Sangue"] = {
185698,
},
["Grasnido"] = {
185702,
},
["Filé com Limão e Ervas"] = {
185703,
185704,
},
["Banquete Chique de Negraluna"] = {
185705,
185706,
185707,
347524,
},
["Banquete de Frutos do Mar Açucarado"] = {
185708,
185709,
185710,
347184,
},
["Apito do Marinheiro"] = {
185712,
},
["Energização Vil"] = {
185713,
},
["Garras Lacerantes"] = {
185715,
186319,
196313,
203578,
259836,
286313,
311811,
},
["Mais Potência!"] = {
185717,
},
["Tesouros de Val'sharah"] = {
185719,
},
["Investida v2"] = {
185720,
},
["Explosão Vil Muito Grande"] = {
185725,
},
["Embalo"] = {
185729,
185741,
198099,
198108,
201362,
261515,
261518,
261519,
261522,
261523,
322331,
375541,
1290695,
1290696,
},
["Dispositivo de Transporte Improvisado"] = {
185730,
185731,
},
["Sinalizar aos Bombardeiros"] = {
185740,
185745,
185756,
},
["Evento - Próximo a Gul'dan"] = {
185744,
},
["Fixar Feixe Vil"] = {
185747,
},
["Evocar Skald"] = {
185749,
},
["Tanque - Adicional - Explorar Proteção"] = {
185753,
185754,
},
["Espirro Arcano"] = {
185755,
},
["Esmagamento de Mana"] = {
185761,
},
["Tiro de Pistola"] = {
185763,
207820,
214779,
223933,
240073,
255966,
267241,
267452,
268229,
274253,
275000,
285167,
294934,
450550,
472566,
473199,
1257324,
},
["Mana Infundido"] = {
185765,
},
["Mining Trap - Felslate Deposit"] = {
185768,
},
["Mining Trap - Felslate Seam"] = {
185769,
},
["Mining Trap - Living Felslate"] = {
185770,
},
["Summon Rin'thissa"] = {
185772,
},
["Summon Lyrelle"] = {
185774,
},
["Summon Ondri"] = {
185775,
},
["Create Shipment - Shipyard - Destroyer"] = {
185781,
},
["Soco Flamejante"] = {
185782,
270371,
},
["Barreira de Runa Vil"] = {
185783,
185784,
241082,
241083,
245939,
245940,
},
["Use Standing Aura"] = {
185787,
},
["Chamado da Selva"] = {
185789,
185791,
},
["Abandon Quest"] = {
185793,
186014,
186149,
186171,
199206,
204329,
204759,
204761,
204796,
204797,
204798,
204799,
204800,
204801,
205469,
205539,
206142,
206719,
206806,
206975,
206976,
207214,
208657,
208995,
208996,
209145,
209146,
210008,
227957,
231076,
231077,
231078,
231079,
231080,
231081,
231082,
231083,
231084,
231085,
231087,
231088,
231091,
231092,
231095,
231096,
231097,
231098,
231099,
231101,
231102,
231103,
231105,
231106,
231107,
231108,
231109,
231110,
231111,
231113,
231116,
231117,
231118,
231119,
231120,
231121,
231122,
231123,
231125,
231126,
231131,
231132,
231134,
231135,
231138,
231139,
231140,
231141,
231148,
231149,
240390,
241284,
243577,
243649,
243650,
247210,
250461,
250462,
250587,
251199,
251331,
251534,
251535,
262779,
262780,
262792,
358285,
},
["Item - Warrior T18 Protection 2P Bonus"] = {
185796,
},
["Item - Warrior T18 Protection 4P Bonus"] = {
185797,
},
["Item - Warrior T18 Fury 2P Bonus"] = {
185798,
},
["Item - Warrior T18 Fury 4P Bonus"] = {
185799,
},
["Item - Warrior T18 Arms 2P Bonus"] = {
185800,
},
["Nova Fantasmagórica"] = {
185803,
187991,
},
["Item - Warrior T18 Arms 4P Bonus"] = {
185804,
},
["Item - Druid T18 Feral 2P Bonus"] = {
185805,
},
["Fase Estomacal"] = {
185807,
},
["Item - Druid T18 Feral 4P Bonus"] = {
185811,
},
["Item - Druid T18 Guardian 2P Bonus"] = {
185813,
},
["Item - Druid T18 Guardian 4P Bonus"] = {
185814,
},
["Glutão Requintado"] = {
185815,
185833,
185834,
185837,
},
["Batida Incandescente"] = {
185819,
185823,
227097,
387277,
412928,
412963,
412995,
413011,
427432,
},
["Explosão Avassaladora Potencializada"] = {
185821,
185826,
185830,
191581,
},
["Imolado"] = {
185822,
202662,
},
["Arco Fulgurante"] = {
185827,
},
["Calcinando"] = {
185829,
225813,
},
["Estocada de Glaive Potencializada"] = {
185831,
185847,
},
["Construir Submarino"] = {
185842,
189660,
},
["Armadura das Marés"] = {
185843,
},
["Create Shipment - Shipyard - Submarine"] = {
185844,
},
["Transformar: Malfurion Cervo"] = {
185846,
},
["Esmagamento de Onda"] = {
185850,
185851,
185853,
212113,
212195,
212197,
212199,
212200,
255709,
},
["Bomba do Pesadelo"] = {
185854,
194450,
194456,
},
["Repulsão Explosiva"] = {
185859,
381991,
387654,
},
["Explosão da Cidadela Demoníaca"] = {
185860,
188746,
},
["Enter Icecrown Credit"] = {
185861,
},
["Fome de Mana"] = {
185862,
185863,
185864,
210615,
},
["Sede de Mana"] = {
185868,
},
["Teleportar para o Trono"] = {
185869,
},
["Rugido Estridente"] = {
185870,
346347,
346360,
},
["Item - Shaman T18 Enhancement 2P Bonus"] = {
185871,
},
["Item - Shaman T18 Enhancement 4P Bonus"] = {
185872,
},
["Item - Shaman T18 Restoration 2P Bonus"] = {
185873,
},
["Item - Shaman T18 Restoration 4P Bonus"] = {
185874,
},
["Item - Shaman T18 Elemental 2P Bonus"] = {
185880,
},
["Item - Shaman T18 Elemental 4P Bonus"] = {
185881,
},
["Item - Warlock T18 Affliction 2P Bonus"] = {
185882,
},
["Item - Warlock T18 Affliction 4P Bonus"] = {
185883,
},
["Item - Warlock T18 Demonology 2P Bonus"] = {
185884,
},
["Ordem de Sanguinávido"] = {
185898,
185899,
},
["Maldição Decrescente"] = {
185900,
},
["Burnt World State"] = {
185906,
},
["Insanidade 1"] = {
185908,
},
["Insanidade 2"] = {
185909,
},
["Insanidade 3"] = {
185910,
},
["Insanidade 4"] = {
185911,
},
["Estaleiro da Guarnição"] = {
185915,
186007,
},
["Braçadeiras de Tramasseda"] = {
185918,
185934,
185942,
},
["Cilha de Tramasseda"] = {
185919,
185935,
185943,
},
["Palas de Tramasseda"] = {
185920,
185936,
185944,
},
["Pantalonas de Tramasseda"] = {
185921,
185937,
186020,
208353,
},
["Capuz de Tramasseda"] = {
185922,
185938,
186023,
208351,
},
["Luvas de Tramasseda"] = {
185923,
185939,
186022,
208350,
},
["Sapatilhas de Tramasseda"] = {
185924,
185940,
186021,
208352,
},
["Veste de Tramasseda"] = {
185925,
185941,
185945,
},
["Braçadeiras de Tramasseda Imbuída"] = {
185926,
185946,
185954,
186029,
},
["Cilha de Tramasseda Imbuída"] = {
185927,
185947,
185955,
186031,
},
["Palas de Tramasseda Imbuída"] = {
185928,
185948,
185956,
186032,
},
["Pantalonas de Tramasseda Imbuída"] = {
185929,
185949,
185957,
186033,
186611,
},
["Capuz de Tramasseda Imbuída"] = {
185930,
185950,
185958,
186034,
},
["Luvas de Tramasseda Imbuída"] = {
185931,
185951,
185959,
186035,
186603,
},
["Sapatilhas de Tramasseda Imbuída"] = {
185932,
185952,
185960,
186036,
},
["Veste de Tramasseda Imbuída"] = {
185933,
185953,
185961,
186037,
186623,
},
["Tramasseda Imbuída"] = {
185962,
},
["Item - Warlock T18 Demonology 4P Bonus"] = {
185964,
},
["Item - Warlock T18 Destruction 2P Bonus"] = {
185965,
},
["Item - Warlock T18 Destruction 4P Bonus"] = {
185967,
},
["Seta de Luz"] = {
185968,
185975,
186345,
232605,
},
["Item - Mage T18 Frost 2P Bonus"] = {
185969,
},
["Correntes Dominadoras"] = {
185970,
185972,
},
["Item - Mage T18 Frost 4P Bonus"] = {
185971,
},
["Raio do Orbe de Defesa Titânico"] = {
185974,
},
["Vulnerabilidade a Bomba de Fogo"] = {
185978,
},
["Égide do Pesadelo"] = {
185981,
},
["Fortitude Kerssang"] = {
185982,
449701,
},
["Cosmetic - Citadel Vortex"] = {
185983,
},
["Tremores Cavernosos"] = {
185985,
185986,
},
["Batida Rompedora"] = {
185990,
185992,
235927,
235956,
238627,
},
["Ilusões Fantasmagóricas"] = {
185993,
},
["Docks Conversation (Horde)"] = {
185994,
},
["Arco Abençoado"] = {
185998,
},
["Black Rook Micro Boss Fight Conversation 01"] = {
186003,
},
["Digerir efeito de tela"] = {
186004,
},
["Fraqueza Expungida"] = {
186009,
},
["Descartar Archote Volátil"] = {
186010,
},
["Docks Conversation (Ally)"] = {
186011,
},
["Caos Súbito"] = {
186013,
},
["Introdução à Tramasseda"] = {
186017,
},
["Tramasseda para Iniciantes"] = {
186018,
},
["Tecelagem de Seda Intermediária"] = {
186019,
186351,
},
["Create Conversation"] = {
186024,
187071,
195372,
195397,
195428,
195430,
195432,
195433,
195434,
195435,
195444,
195445,
198029,
198831,
199582,
199662,
199689,
199690,
200808,
200810,
200836,
200838,
200839,
200840,
200841,
201108,
201214,
201224,
201328,
201582,
201586,
201673,
201677,
202023,
202389,
202417,
202683,
204302,
204864,
204865,
204956,
206510,
206519,
206637,
206771,
206857,
206873,
206874,
206991,
207037,
207045,
207085,
207091,
207110,
207113,
207122,
207207,
207268,
207423,
207676,
207762,
207870,
207941,
208376,
208383,
208388,
208391,
208459,
208460,
208468,
208469,
208471,
208472,
208473,
208475,
208972,
209468,
209473,
209800,
209801,
209802,
209803,
209804,
209805,
209806,
209807,
209808,
210388,
210492,
210494,
210498,
210639,
210646,
210720,
210789,
210790,
210791,
210825,
210831,
210848,
211016,
211017,
211018,
211019,
211028,
211029,
211032,
211034,
211046,
211097,
211113,
211220,
211256,
211354,
211566,
212118,
212119,
212250,
212251,
212252,
212253,
212254,
214412,
214469,
214522,
214524,
214525,
214526,
214527,
214614,
214632,
214636,
214731,
214732,
214734,
214750,
214832,
214875,
214895,
214896,
214897,
214898,
214899,
214900,
214901,
215098,
215100,
215101,
215102,
215103,
215104,
215105,
215109,
215110,
215268,
215271,
215380,
215399,
215402,
215425,
215780,
215781,
216445,
216446,
216499,
216500,
216694,
216710,
216711,
216712,
216991,
217008,
217032,
217033,
217036,
217478,
217509,
217674,
217860,
217861,
218941,
219078,
219079,
219101,
221221,
223397,
223463,
224342,
224343,
228522,
228529,
228573,
231653,
231656,
231692,
231694,
231744,
231929,
232541,
232542,
232543,
232544,
232545,
232547,
232548,
232551,
232552,
232553,
232554,
232555,
232556,
232601,
232609,
233110,
233135,
251251,
256380,
258698,
258855,
262648,
262655,
262713,
262735,
262865,
262880,
262889,
268084,
275604,
275740,
281319,
281320,
281324,
281326,
290663,
290664,
290674,
290675,
290676,
290677,
290678,
290679,
334179,
},
["Tramasseda Avançada"] = {
186025,
},
["Introdução à Tramasseda Imbuída"] = {
186028,
186587,
},
["Arganoth Intro Yell"] = {
186030,
},
["Tramasseda Imbuída Avançada"] = {
186038,
},
["Pórtico da Coroa de Gelo"] = {
186039,
191275,
},
["Encounter Botanist TRACKING AURA"] = {
186043,
},
["Chakram Solar"] = {
186044,
186045,
186046,
309059,
309060,
401140,
},
["Alerta de Flecha Pestilenta"] = {
186047,
},
["Sorcery and Suction Area Trigger"] = {
186050,
},
["Caos Devastador"] = {
186051,
186063,
186896,
},
["Marcando o Alvo"] = {
186052,
300618,
},
["Quebrar Garra"] = {
186054,
186055,
271482,
271483,
276165,
276771,
},
["[UNUSED]Summon Representatives"] = {
186056,
},
["Gargoyle - Kill Me"] = {
186058,
},
["Carne de Ponto de Circunferência Aleatória"] = {
186066,
},
["Random Circumference Point TJ Large Rock C03"] = {
186067,
},
["Sopro de Sênegos"] = {
186071,
186074,
186078,
186120,
},
["Queimado pelo Vilania"] = {
186073,
},
["Summon Representatives"] = {
186075,
},
["Queimar Vida"] = {
186081,
},
["Campeão de Sênegos"] = {
186083,
},
["Galho de Nordrassil"] = {
186087,
},
["Capote de Tramasseda"] = {
186091,
},
["Paramento de Tramasseda"] = {
186094,
},
["Murça de Tramasseda"] = {
186097,
},
["Clâmide de Tramasseda"] = {
186100,
},
["Beca de Tramasseda Imbuída"] = {
186106,
186107,
186108,
},
["Paramento de Tramasseda Imbuída"] = {
186109,
186110,
186111,
},
["Murça de Tramasseda Imbuída"] = {
186112,
186113,
186114,
},
["Clâmide de Tramasseda Imbuída"] = {
186115,
186116,
186117,
},
["Plague Bomb Visual"] = {
186119,
186121,
},
["Comando: Matar!"] = {
186122,
186125,
274121,
},
["Aura rastreadora de dano"] = {
186133,
},
["Maculado pela Vileza"] = {
186134,
217009,
236622,
237582,
239407,
1231982,
1293510,
1293546,
},
["Maculado pelo Caos"] = {
186135,
407430,
},
["Comando: Atacar!"] = {
186136,
186137,
186140,
199311,
216158,
216245,
216253,
216254,
216276,
},
["Cosmetic Explosion 01"] = {
186145,
186147,
},
["Cosmetic Explosion 02"] = {
186146,
},
["Evocar Paladinos"] = {
186152,
},
["Evocar Mão de Argus"] = {
186153,
186154,
186156,
186157,
},
["Expurgo Anímico"] = {
186158,
},
["Evocar Andarilhos do Sol"] = {
186159,
186161,
186162,
186163,
},
["Summon Carrion Bat"] = {
186164,
},
["Item - Mage T18 Arcane 4P Bonus"] = {
186165,
},
["Item - Mage T18 Arcane 2P Bonus"] = {
186166,
},
["Item - Mage T18 Fire 2P Bonus"] = {
186167,
},
["Item - Mage T18 Fire 4P Bonus"] = {
186168,
},
["Levante de Ícaro"] = {
186170,
},
["Conjurar Fênix"] = {
186181,
},
["Item - Rogue T18 Assassination 2P Bonus"] = {
186182,
},
["AI Brain - AI Need - Add Need (Override Points)"] = {
186184,
},
["Sacrifício Demoníaco"] = {
186185,
186187,
186188,
186197,
},
["Aquecer Cenário Templo de Eluna"] = {
186186,
},
["Guinchado Disruptor"] = {
186190,
471643,
},
["Talho Dessangrador"] = {
186191,
210013,
},
["Vision Aura"] = {
186196,
186425,
188521,
188709,
191575,
191576,
},
["Glifo de Ascendência"] = {
186199,
186200,
186201,
},
["Lâminas do Príncipe Caído"] = {
186202,
186389,
190435,
190789,
192436,
192437,
197962,
201217,
},
["Recuperando as Lâminas Gêmeas da Gélido Lamento"] = {
186203,
186209,
},
["What Could It Be This Time: Conversation"] = {
186210,
},
["DEBUG - 25 Demon Points"] = {
186212,
},
["Diabrete com uma Gema na Mão"] = {
186213,
},
["Create Shipment - Shipyard - Carrier"] = {
186219,
},
["Create Shipment - Shipyard - Transport"] = {
186220,
},
["Criar Carregamento - Estaleiro - Nau de Batalha"] = {
186221,
189228,
},
["Construir Nau de Batalha"] = {
186222,
189659,
},
["Construir Transporte"] = {
186223,
},
["Construir Porta-aeronaus"] = {
186225,
},
["Fogo Enraivecido"] = {
186227,
186237,
},
["Hiper-Investida"] = {
186229,
},
["Modificador de Escala 50-150%"] = {
186243,
1264218,
},
["Event: Apexis Marks"] = {
186255,
},
["Aspecto da Tartaruga"] = {
186265,
210761,
437461,
},
["Feixe de Perfuratriz Vil"] = {
186266,
},
["Dummy AoE"] = {
186275,
192420,
209465,
245606,
258472,
273517,
},
["Item - Rogue T18 Assassination 4P Bonus"] = {
186277,
},
["Item - Rogue T18 Subtlety 2P Bonus"] = {
186278,
},
["Item - Rogue T18 Subtlety 4P Bonus"] = {
186279,
},
["Item - Rogue T18 Combat 2P Bonus"] = {
186285,
},
["Evocar Cosmético Botânico Umbramata"] = {
186287,
},
["Item - Rogue T18 Combat 4P Bonus"] = {
186288,
},
["Aspecto da Águia"] = {
186289,
},
["The Wayward Tailor: Conversation"] = {
186291,
},
["The Wayward Tailor: Completion Conversation"] = {
186297,
},
["Item - Priest T18 Holy 2P Bonus"] = {
186298,
},
["Rajada de Penas"] = {
186301,
186303,
186306,
186307,
186308,
263916,
286315,
286316,
286317,
286319,
286320,
311812,
311813,
311814,
311815,
311816,
},
["Lobo Atroz Infernal"] = {
186305,
},
["Trabalhando"] = {
186310,
189193,
255134,
263194,
446029,
453055,
1227346,
1278125,
1297042,
},
["Veja Sojoia Kara Trabalhando"] = {
186311,
},
["Marca Apexis da Redenção"] = {
186312,
189899,
},
["Testcast Felfire"] = {
186315,
186317,
},
["Grande Mestre da Arena"] = {
186318,
},
["Andarilho do Bosque"] = {
186320,
},
["Fortitude do Campeão"] = {
186323,
},
["Toque da Natureza"] = {
186324,
186329,
186330,
186331,
},
["Diligência do Campeão"] = {
186325,
},
["Seta Salobre"] = {
186327,
228373,
228868,
257063,
272016,
278433,
356843,
},
["Botanist Darkgrove Despawn FX"] = {
186328,
},
["Guinchado Furioso"] = {
186332,
311810,
377389,
1276632,
},
["Surto Caótico"] = {
186333,
250801,
250802,
250803,
250804,
404152,
404154,
404231,
410644,
410710,
438625,
438629,
438633,
438634,
438636,
438637,
438638,
438639,
438641,
438643,
438644,
438645,
438646,
438688,
438689,
438690,
438691,
438692,
438693,
438694,
438695,
438697,
438698,
438700,
438701,
450077,
450078,
450079,
450080,
450081,
465438,
465439,
465440,
467007,
1221889,
1243637,
1243641,
1246160,
1246161,
},
["Campeão Honrado"] = {
186334,
},
["Summon Lyndras"] = {
186335,
186359,
186392,
186405,
},
["Genérico - Morte Instantânea de Si Mesmo"] = {
186336,
},
["Espírito Profano"] = {
186337,
},
["Mina de Ashran Feitiço gatilho de evento"] = {
186340,
},
["Event - Enter Combat with Gorefiend"] = {
186341,
},
["Alfanje Enferrujada"] = {
186343,
},
["Esmagamento das Marés"] = {
186344,
286992,
286994,
388540,
455277,
464761,
471181,
},
["Corrente da Âncora"] = {
186346,
},
["Ira de Gul'dan"] = {
186348,
186362,
186374,
},
["Tome of Chaos Visual"] = {
186349,
},
["Create Turnin Area Trigger"] = {
186353,
},
["Ashran Mine Event Turnin NPC Cast"] = {
186354,
},
["Celesfogo Explodindo"] = {
186355,
},
["Agarramento Vil"] = {
186357,
235784,
},
["Cosmetic Explosion 03"] = {
186361,
},
["Lâmina Acutilante"] = {
186365,
},
["Reprise da Prece"] = {
186367,
},
["Marca de Cambiante"] = {
186370,
186372,
224392,
},
["AI Brain - AI Advert - Add Advertisement (Override Points)"] = {
186373,
},
["AI Brain - AI Advert - Remove Advertisement (Override Points)"] = {
186375,
},
["Item - Priest T18 Holy 4P Bonus"] = {
186378,
},
["Preenchimento de grade do encontro com Evocador"] = {
186379,
},
["Toxina Letárgica"] = {
186380,
196058,
},
["Toxina Anestesiante"] = {
186381,
196060,
275081,
314593,
449250,
},
["Restaurar o Equilíbrio"] = {
186385,
},
["Tiro Irruptivo"] = {
186387,
205439,
224729,
238559,
256707,
},
["Algibeira de Tramasseda"] = {
186388,
186390,
186391,
},
["Brotar de G'Hanir"] = {
186393,
},
["Feixe de Pentagrama Vil"] = {
186394,
},
["Persistência"] = {
186396,
252749,
282831,
395134,
1251406,
1251407,
},
["Cosmetic - SitGround (Breakable)"] = {
186399,
},
["Signo de Apexis"] = {
186400,
},
["Signo do Escaramuçador"] = {
186401,
},
["Sementes da Vida"] = {
186402,
},
["Signo da Batalha"] = {
186403,
},
["Signo do Emissário"] = {
186404,
225788,
415451,
},
["Signo do Bicho"] = {
186406,
},
["Wrath of Gul'dan Visual"] = {
186408,
},
["Golpe Decepador"] = {
186409,
222494,
222499,
},
["Mordida Imobilizante"] = {
186410,
186647,
},
["Maintain Portal"] = {
186411,
},
["Warrior Fake Death Kill Credit"] = {
186412,
},
["Cosmetic - EmoteEat (Breakable)"] = {
186413,
},
["Flama Rodopiante"] = {
186414,
186415,
186416,
},
["Chamado do Rei sem Nome"] = {
186417,
186418,
186419,
186420,
186421,
},
["[UNUSED]Fake Warrior Death"] = {
186422,
},
["Comando da Legião: Matar!"] = {
186423,
},
["Evocar Escudeiro Argênteo"] = {
186424,
},
["Invulnerabilidade Caótica"] = {
186427,
},
["Remover Carga de Escudo"] = {
186428,
},
["Indicador de Salto"] = {
186430,
186431,
186432,
186434,
186435,
186436,
},
["Maldição sem Nome"] = {
186437,
},
["Cosmetic - EmoteWork (Breakable)"] = {
186438,
},
["Command Ship Cosmetic"] = {
186442,
},
["Fase de Ar"] = {
186443,
},
["Vômito Asqueroso"] = {
186446,
},
["Jaina Crystal Hint Conversation"] = {
186447,
},
["Rajada de Brasavil"] = {
186448,
186453,
},
["Cordana's Glaive Visual"] = {
186451,
},
["Explosão Fásica"] = {
186458,
219534,
235836,
},
["Energize Visual"] = {
186465,
},
["Tinta Pegajosa"] = {
186468,
},
["Barragem de Canhão do Celesfogo - Direita"] = {
186473,
},
["Summoned Creature - God-King Intro"] = {
186475,
},
["Rajada de Aço"] = {
186476,
277039,
},
["Item - Priest T18 Discipline 2P Bonus"] = {
186477,
},
["Reparação"] = {
186478,
373049,
},
["Cegueira Vil"] = {
186481,
205097,
},
["Permanent Feign Death (50 yds AoE, Stun, Untrackable, ImmunePC, ImmuneNPC)"] = {
186482,
},
["Barragem de Canhão do Celesfogo - Esquerda - Erro"] = {
186483,
},
["Cosmetic - Fel Fire"] = {
186484,
209797,
},
["Verificar Andamento da Missão"] = {
186487,
},
["Talho Descendente"] = {
186488,
247181,
277481,
277922,
320866,
320959,
320960,
320966,
1283402,
},
["Correntes Vis"] = {
186490,
186491,
186500,
186504,
186589,
232717,
},
["Item - Priest T18 Discipline 4P Bonus"] = {
186492,
},
["Lançadora de Glaives"] = {
186495,
},
["Tracking Quest - Complete Quest \"God King Intro\""] = {
186498,
},
["Barragem de Canhão do Celesfogo - Esquerda"] = {
186502,
},
["Barragem de Canhão do Celesfogo - Direita - Erro"] = {
186503,
},
["Detonar Carga Explosiva"] = {
186513,
203706,
241984,
},
["Conjunto de Tramasseda"] = {
186514,
},
["Interceptação com o Ombro"] = {
186516,
217030,
},
["Disparo de Balista"] = {
186519,
186520,
197012,
197025,
205754,
205767,
225910,
225913,
225955,
1266332,
1266387,
},
["Totem Petrificante"] = {
186522,
202108,
226371,
},
["Renderizar público draeneico"] = {
186525,
},
["Espeto da Ruína Explosivo"] = {
186526,
},
["Maw of Nashal Alliance Intro"] = {
186528,
},
["Ondulação Salgada"] = {
186529,
186531,
186536,
},
["Planador Capenga"] = {
186530,
},
["Orbe Vil"] = {
186532,
189951,
208275,
226219,
226220,
245266,
},
["Nuvem Petrificante"] = {
186533,
186576,
470556,
},
["Area Trigger Scale Test - MRN"] = {
186535,
},
["Lâmina Envenenada com Vileza"] = {
186541,
},
["Veneno Vil"] = {
186542,
188189,
205096,
},
["Arrotar Chamas"] = {
186545,
186883,
186887,
188101,
188103,
188888,
},
["Cavalgar Dragão Duende Folhacardo"] = {
186548,
},
["Summon Yotnar - Aggramar's Vault - Yotnar Enters Vault"] = {
186550,
},
["Maintain Summon Sylvanas"] = {
186552,
},
["Alma Nebulosa"] = {
186553,
188271,
217140,
277040,
},
["Desenterrar Relíquia"] = {
186556,
},
["Cancel Sylvanas Summon"] = {
186557,
},
["Mergulho no Medo"] = {
186558,
},
["Loom Credit"] = {
186564,
},
["Alma Vraikal"] = {
186565,
186567,
186568,
},
["Guardar Caixão"] = {
186566,
186804,
},
["Permanent Feign Death (Burned, Fel)"] = {
186571,
236130,
239512,
},
["Stun (Kneeling)"] = {
186573,
},
["Libertar Sobrevivente"] = {
186585,
},
["The Queen's Grace Loom: Completion Conversation"] = {
186586,
},
["Lançar Areia Encantada"] = {
186592,
},
["Laceração"] = {
186594,
459552,
459555,
459560,
1327340,
},
["Cosmetic - Fel Chain to demon"] = {
186595,
},
["Saltar para o meio"] = {
186597,
},
["Bottom of Cliff Conversation"] = {
186598,
},
["Impacto Putrificante"] = {
186599,
186600,
186601,
186602,
332431,
},
["Pedra Divisora"] = {
186608,
215350,
},
["Carniça Pútrida"] = {
186609,
186610,
186612,
},
["Melancolia Incapacitante"] = {
186620,
186622,
},
["Dominância de Ashran Semanal"] = {
186626,
186829,
},
["Abrindo a Pedra do Guardião"] = {
186628,
},
["Drain Summoners Visual"] = {
186632,
},
["Empower Spire Visual"] = {
186633,
},
["Mrrgrl!"] = {
186636,
},
["Grrlmmggr..."] = {
186637,
},
["Dentes Afiados e Malvados"] = {
186639,
277077,
},
["Zap Mannoroth Visual"] = {
186648,
},
["Bomba de Fogo de Pavio Curto"] = {
186652,
186660,
},
["Mítico adiciona temporizador"] = {
186659,
},
["Coração de Argus"] = {
186662,
},
["Chamas de Argus"] = {
186663,
216465,
216685,
218507,
248652,
253097,
},
["Infecção de Praga"] = {
186665,
},
["Bomba de Fogo Ardente"] = {
186666,
186667,
},
["Lighting Storm - Aggramar's Vault \"Quest Accepted\""] = {
186670,
},
["Voar até o Castelo Almavil "] = {
186671,
186709,
},
["Depositar"] = {
186672,
},
["Test Teleport"] = {
186673,
},
["Batida Treme-terra"] = {
186674,
},
["Bomba de Fogo Reativa"] = {
186676,
186684,
},
["Reativar Salto"] = {
186680,
},
["Reativar Destruição"] = {
186681,
},
["Glaives de Guerra"] = {
186685,
195304,
},
["Debilidade Maior"] = {
186687,
},
["Pássaro Predador de Pesadelos"] = {
186690,
},
["Evento de Onda de Tanaan: Evocar Cena 1"] = {
186698,
},
["Cristal Transparente"] = {
186703,
},
["Abençoado por K'ara"] = {
186708,
},
["Mochila de Praga"] = {
186725,
},
["Feridas Expostas"] = {
186730,
197381,
},
["Force Tailoring"] = {
186732,
},
["Cabum"] = {
186736,
186737,
186749,
186750,
186846,
187331,
187333,
424907,
},
["Veste de Tramasseda Artesanal"] = {
186738,
},
["Julgamento da Crematória"] = {
186742,
186743,
186744,
186753,
186759,
},
["Baú da Peste Chamejante"] = {
186745,
186746,
186747,
186748,
},
["Potencialização Elemental"] = {
186756,
263487,
303320,
303322,
},
["Play Client-Side Scene: DH Camp Explosion"] = {
186760,
},
["Veste de Tramasseda Tecida com Runas"] = {
186763,
},
["Braçadeiras de Tramasseda Tecidas com Runas"] = {
186764,
},
["Dominância de Ashran Repetível"] = {
186765,
186830,
},
["Holloway Event Tracking Aura"] = {
186769,
},
["Poço d'Almas"] = {
186770,
},
["DH Camp Explosion (Event)"] = {
186771,
},
["Influência Demoníaca"] = {
186772,
186774,
186891,
187696,
187783,
192174,
},
["Tormenta Divina"] = {
186773,
186775,
1272324,
},
["Cosméticos de Espírito Sanguinávido"] = {
186776,
},
["Renderizar público órquico"] = {
186782,
},
["Olhar Mortificador"] = {
186783,
186785,
},
["Forcecast - Summon Hawk (Holder of Giant Eyes)"] = {
186784,
},
["Eco do Grão-Lorde"] = {
186788,
186800,
186802,
186811,
186825,
186878,
186902,
},
["Ashran Kill Quest"] = {
186789,
186806,
190536,
190537,
},
["Veste de Tramasseda Básica"] = {
186799,
},
["Veste de Tramasseda Bordada"] = {
186801,
},
["Bolsa de Tramasseda Artesanal"] = {
186803,
},
["A bênção de Draenor"] = {
186809,
},
["V.O. Aura Controller"] = {
186812,
},
["Soco Duplo"] = {
186814,
324779,
324781,
351972,
351975,
},
["Aura Filtradora de Alvo"] = {
186817,
},
["Coleção de Almas"] = {
186819,
186910,
186913,
},
["Conversa"] = {
186822,
186823,
186824,
186832,
186834,
197658,
197659,
197660,
197661,
197662,
197663,
214091,
214094,
214100,
216382,
216383,
216386,
216388,
216390,
216392,
216393,
216394,
216395,
216396,
216398,
216399,
216400,
216401,
216402,
220325,
220327,
220328,
220329,
220330,
220331,
220337,
220338,
220339,
220341,
220342,
220343,
220344,
220346,
220347,
220348,
220349,
220350,
224193,
226428,
226429,
226430,
226431,
226432,
226433,
226434,
226435,
226436,
226437,
226438,
226439,
226462,
226463,
226464,
226466,
226468,
226470,
226472,
226473,
226474,
226475,
226476,
226477,
226517,
226518,
226519,
226520,
226521,
226522,
226532,
226534,
226537,
226539,
226541,
226542,
226543,
226544,
226546,
226547,
226548,
226549,
226551,
226554,
226556,
226559,
226561,
226563,
226597,
226598,
226602,
226604,
226606,
226609,
226612,
226614,
226616,
226617,
226620,
226623,
226628,
226630,
226631,
226632,
226664,
226665,
226671,
226672,
226673,
226674,
226675,
226676,
227746,
228496,
229494,
229671,
230012,
231195,
231253,
231496,
232264,
233529,
233992,
234447,
234448,
234692,
235835,
236620,
236625,
236785,
236787,
236789,
237193,
237212,
237213,
237697,
237698,
237699,
237700,
237958,
237959,
237960,
237961,
237962,
237963,
237964,
237965,
237966,
237967,
237968,
237969,
237970,
237971,
237972,
237973,
237975,
237977,
237978,
237979,
237980,
237981,
237982,
237983,
237984,
237985,
237986,
237987,
237988,
237989,
237990,
237991,
238010,
238011,
238487,
238488,
254520,
254522,
254524,
254525,
254526,
254527,
254528,
254529,
254530,
254531,
260423,
260429,
260435,
260436,
260437,
260438,
263602,
263605,
263650,
263651,
263689,
263693,
263694,
263695,
263711,
263712,
263727,
263728,
263731,
263732,
263735,
263736,
263737,
263738,
263756,
263757,
263787,
263788,
264041,
264042,
264196,
264197,
264269,
264272,
264291,
264292,
264293,
264371,
264372,
264424,
264425,
264553,
265603,
265619,
265696,
265697,
267698,
267708,
267709,
267710,
267711,
267712,
267713,
267714,
267715,
267716,
267717,
267718,
267719,
267720,
267721,
267722,
267723,
267724,
267726,
267727,
267728,
267729,
267730,
267731,
267732,
267733,
267734,
267735,
267736,
267737,
267738,
267739,
267740,
267741,
267742,
267743,
267744,
267745,
267746,
267747,
267748,
267749,
267750,
267751,
267752,
267753,
267754,
267755,
267756,
267757,
267767,
273722,
273723,
283872,
283873,
283874,
283875,
284303,
284304,
284531,
284533,
284535,
284536,
284537,
284538,
284539,
284541,
284574,
284575,
285102,
285103,
285104,
285105,
285106,
285107,
285108,
285109,
285110,
285111,
285112,
285113,
285114,
285115,
285116,
285117,
285119,
285121,
285122,
285123,
285129,
285130,
285131,
285132,
285133,
286303,
287008,
287010,
287012,
287013,
287014,
287018,
287019,
287022,
287023,
287029,
287031,
287032,
287077,
287078,
287422,
287426,
287628,
287842,
287856,
287857,
287858,
287985,
288003,
304050,
304052,
304053,
304054,
304057,
304058,
304059,
304060,
304061,
304069,
304071,
304072,
304073,
304078,
304080,
304082,
304084,
304085,
304090,
304091,
304092,
304920,
305624,
306156,
306188,
306205,
306231,
306438,
306550,
306555,
306780,
307035,
307820,
308254,
308255,
308256,
308440,
308465,
308564,
310680,
315251,
315354,
316819,
316876,
319488,
319489,
323082,
323083,
323084,
323085,
323086,
325071,
325287,
363492,
391860,
391861,
396546,
407832,
407835,
407929,
407931,
407940,
407944,
407948,
407950,
407952,
407953,
407954,
407956,
407959,
407960,
407962,
407963,
407966,
407967,
407968,
407969,
433220,
435027,
435036,
435037,
435038,
435039,
435040,
435042,
435043,
435045,
435046,
435047,
435048,
435049,
435050,
435051,
435052,
435053,
435054,
435056,
435057,
435058,
435059,
435060,
435061,
435062,
435063,
435064,
435065,
435066,
435067,
435068,
435069,
435070,
435071,
435072,
435073,
435074,
435075,
435076,
435077,
435078,
435079,
454221,
455677,
1251302,
1251431,
1251460,
1251463,
1251468,
1251469,
1251471,
1251473,
1251483,
1251484,
1251485,
1251486,
1251487,
1251488,
1251489,
1251490,
1251491,
1251492,
1264967,
1266131,
1266132,
1266135,
1266137,
1266162,
1266166,
1266167,
1266171,
1266176,
1277753,
1286383,
1299936,
1307000,
},
["Gronnídeo Sangrevil do Gladiador Primevo"] = {
186828,
},
["Cosmetic - Fel Barrier"] = {
186831,
},
["Cristal Refinador"] = {
186840,
},
["Disfarce de Plantíneo"] = {
186842,
},
["Linha Venenosa"] = {
186844,
},
["Choque de Explosão"] = {
186850,
186862,
186869,
},
["Maldição da Morte Lenta"] = {
186861,
},
["Domine o Demônio"] = {
186870,
},
["Summon Lightning Strike"] = {
186871,
},
["Fel Flame Breath"] = {
186884,
},
["Summon Frostmourne Bunny"] = {
186886,
},
["Transição da Gélido Lamento"] = {
186888,
},
["Frostmourne Aura"] = {
186892,
},
["Bradensbrook Arrival Conversation"] = {
186894,
},
["Statue Effect"] = {
186895,
187967,
},
["Borrifo Potente"] = {
186897,
},
["Voz do Lich Rei"] = {
186904,
},
["Teleporte do Conselho"] = {
186905,
},
["Aceleração Inquieta"] = {
186907,
},
["Corrupted Soul Energy Periodic"] = {
186908,
},
["Teleporte do Nexus"] = {
186909,
223413,
},
["Teleporte de Mannoroth"] = {
186911,
},
["Teleporte do Portal Negro"] = {
186912,
},
["Tirolesa"] = {
186915,
191711,
363650,
363673,
363926,
377862,
378064,
},
["1% Credit"] = {
186916,
},
["Fragmento da Gélido Lamento"] = {
186921,
},
["Teleporte de Constructo"] = {
186922,
},
["Cosmético - Feixe do Caos"] = {
186924,
},
["Fazer Justiça"] = {
186927,
},
["Graça da Luz"] = {
186930,
216327,
216328,
249891,
250290,
295706,
},
["Test Invisibility"] = {
186933,
},
["Aceitação da Luz"] = {
186934,
},
["Audiência com o Rei"] = {
186935,
200023,
241199,
273061,
},
["Liberdade da Crematória"] = {
186938,
186939,
186940,
},
["Julgamento do Grão-Lorde"] = {
186941,
231738,
231790,
383271,
383921,
449198,
},
["Protetor da Lâmina Cinzenta"] = {
186944,
},
["Frost Death Knight - Dalaran Aura"] = {
186946,
},
["Docks Built Kill Credit"] = {
186948,
},
["Verificar se as Docas já foram construídas"] = {
186949,
191500,
},
["Golpe Perverso"] = {
186950,
186979,
186993,
187969,
188180,
190605,
},
["Exílio Etéreo"] = {
186952,
186961,
186978,
},
["Plano da Morte Etérea"] = {
186954,
190798,
190799,
190802,
},
["Graça de Ashdir"] = {
186962,
187785,
},
["Forma de Sonho"] = {
186963,
189483,
},
["Vigor do Aspirante"] = {
186964,
},
["Sabedoria do Aspirante"] = {
186965,
},
["Transformar P2"] = {
186966,
},
["Poder da Aspirante"] = {
186972,
},
["Julgamento de Eyir"] = {
186973,
},
["Golpe Triturante"] = {
186974,
217238,
232209,
232210,
251096,
277273,
306377,
335097,
335098,
335100,
342395,
347221,
396752,
423431,
423432,
430113,
1215563,
1270646,
1299117,
1299144,
},
["Item - Priest T18 Shadow 2P Bonus"] = {
186980,
},
["Item - Priest T18 Shadow 4P Bonus"] = {
186981,
},
["Comungando"] = {
186982,
199767,
199768,
200655,
253767,
253814,
253817,
261758,
261759,
261763,
343370,
343374,
343375,
357016,
1258333,
1289336,
},
["Lâminas Vis"] = {
186984,
},
["Leque de Lâmina Vis"] = {
186988,
186990,
186991,
186992,
},
["Morte por Flechas Envenenadas"] = {
186989,
},
["Exclusão"] = {
186995,
},
["Capturar Dragão Duende Folhacardo"] = {
186996,
},
["Summon Thisteleaf Capture"] = {
186997,
},
["Queue for Maw of Nashal Horde"] = {
186998,
},
["Farol Alto de Nevoeiro"] = {
187001,
},
["Tubarão Adamastor Adestrado"] = {
187002,
},
["Ativar Portal Vil"] = {
187003,
190306,
},
["Ativar Portal do Caos"] = {
187006,
190307,
},
["Encarar Alvo"] = {
187007,
433280,
},
["Maintain Summon Crowley"] = {
187009,
},
["Cancel Crowley Summon"] = {
187010,
},
["Portal Vil Ativo"] = {
187012,
},
["Portal do Caos Ativo"] = {
187013,
},
["Explosão de Osso"] = {
187021,
1287854,
},
["Fazer Desaparecer Imagem"] = {
187024,
},
["Transformação de Homem Invisível"] = {
187027,
225199,
290274,
291066,
445839,
},
["Teleport Players"] = {
187031,
286090,
286114,
297567,
},
["Big Fel Add Summon Projectile"] = {
187033,
},
["Big Fel Add Summon"] = {
187036,
},
["Big Void Add Summon"] = {
187039,
},
["Big Void Add Summon Projectile"] = {
187040,
},
["Devorar Vida"] = {
187047,
},
["Peso do Caos"] = {
187048,
187049,
},
["Marca da Legião"] = {
187050,
187051,
188514,
190399,
211632,
250551,
1231981,
1234402,
1234403,
1234404,
1234405,
1234406,
},
["Tingir Tecido"] = {
187055,
187061,
},
["Pigmento Âmbar"] = {
187056,
},
["Dye Bunny Visual"] = {
187057,
187063,
},
["Forro de Capuz de Tramasseda"] = {
187058,
},
["Capuz de Tramasseda: Camada Externa"] = {
187059,
},
["Capuz de Tramasseda Artesanal"] = {
187060,
},
["Pigmento Verde Infundido em Enxofre"] = {
187062,
},
["Forro de Braçadeiras de Tramasseda"] = {
187064,
},
["Braçadeiras de Tramasseda: Camada Externa"] = {
187065,
},
["Braçadeiras de Tramasseda Magistrais"] = {
187066,
},
["Consiga Rebarbas"] = {
187067,
},
["Mítico adiciona periódico de mana"] = {
187070,
},
["Item - LFR T18 Cloth DPS 2P Bonus"] = {
187075,
},
["Mente Doentia"] = {
187076,
307785,
},
["Item - LFR T18 Cloth DPS 4P Bonus"] = {
187079,
},
["Teleporte: Azsuna"] = {
187087,
},
["TEST Undying Salvation TEST"] = {
187088,
},
["Aura Purificadora"] = {
187089,
239814,
},
["Bladesquall Cosmetics"] = {
187097,
},
["Sombras Residuais"] = {
187099,
187100,
187103,
},
["Concentrador Etéreo Destruído"] = {
187102,
},
["Citadel Kill Credit via Player"] = {
187104,
},
["Limpar base de ataque rastreando missões"] = {
187109,
},
["Rebento de Infernal Arauto da Ruína"] = {
187111,
},
["Evocar Pesadelo Elemental da Água"] = {
187116,
},
["Caldeirões Purificantes"] = {
187118,
},
["Teleporte para o Totem do Trovão"] = {
187119,
207954,
207955,
},
["Teleporte para a Base do Totem do Trovão"] = {
187120,
},
["Energias Primevas"] = {
187122,
187123,
187130,
1223479,
1223491,
},
["Purificar o Charco Morto"] = {
187125,
},
["Barreira Erigida"] = {
187128,
},
["Item - LFR T18 Cloth Healer 2P Bonus"] = {
187132,
},
["Item - LFR T18 Leather Caster DPS 2P Bonus"] = {
187133,
},
["Item - LFR T18 Leather Healer 2P Bonus"] = {
187134,
},
["Item - LFR T18 Leather Melee DPS 2P Bonus"] = {
187135,
},
["Item - LFR T18 Leather Tank 2P Bonus"] = {
187136,
},
["Item - LFR T18 Mail Agility 2P Bonus"] = {
187137,
},
["Item - LFR T18 Mail Caster 2P Bonus"] = {
187138,
},
["Item - LFR T18 Mail Healer 2P Bonus"] = {
187139,
},
["Item - LFR T18 Plate Healer 2P Bonus"] = {
187140,
},
["Item - LFR T18 Plate Melee 2P Bonus"] = {
187141,
},
["Item - LFR T18 Plate Tank 2P Bonus"] = {
187142,
},
["Item - LFR T18 Plate Tank 4P Bonus"] = {
187143,
},
["Baluarte Vil"] = {
187145,
254342,
254356,
456193,
456204,
},
["Tomo dos Segredos"] = {
187146,
},
["Ventos Vis"] = {
187147,
193906,
193907,
193908,
193909,
193910,
216681,
},
["Artifact Class Shrine Teleport Storage Aura I"] = {
187149,
},
["Joia do Fogo do Inferno"] = {
187150,
187174,
},
["Item - LFR T18 Plate Melee 4P Bonus"] = {
187151,
},
["Conversa Prefeito & Penélope"] = {
187152,
},
["Item - LFR T18 Plate Healer 4P Bonus"] = {
187155,
},
["Vilito adiciona evocação"] = {
187156,
},
["Vilito adiciona evocar projétil"] = {
187157,
},
["Item - LFR T18 Mail Healer 4P Bonus"] = {
187158,
},
["Caosito adiciona evocação"] = {
187161,
},
["Caosito adiciona evocar projétil"] = {
187163,
},
["Honra de Sangue"] = {
187175,
187177,
},
["Blood Honor: Heartbeat Ping"] = {
187176,
},
["Blood Honor: Fulfilled"] = {
187178,
},
["Demônio Ensanguentado"] = {
187179,
},
["Retroalimentação Demoníaca"] = {
187180,
187182,
189203,
},
["Luz de Argus / Amanhecer do Dia"] = {
187184,
},
["Luz de Argus"] = {
187185,
187186,
},
["Luz de Argus: Desvaneceu"] = {
187187,
},
["Bruma do Charco Morto"] = {
187189,
},
["Mão do Sacrifício"] = {
187190,
},
["Talho Brutal"] = {
187191,
202028,
218613,
236973,
274252,
283720,
292625,
473640,
},
["Kill Credit - Cleansing the Fountain"] = {
187192,
},
["Force Cast - \"Cleansing the Fountains\" [WIP]"] = {
187193,
},
["Talho Incapacitante"] = {
187194,
194584,
212755,
277479,
381519,
455865,
},
["Ciclo Elétrico Vil"] = {
187196,
235051,
},
["Amanhecer do Dia"] = {
187198,
187199,
},
["Amanhecer do Dia: Amanheceu"] = {
187200,
},
["Summon VFX - Cleansing the Fountain"] = {
187201,
},
["Proteção Devota"] = {
187202,
187215,
},
["Caos Opressor"] = {
187204,
187209,
441693,
441699,
441706,
442192,
1226952,
},
["Raio de Thorim"] = {
187207,
},
["Devout Protection: Heartbeat Ping"] = {
187211,
},
["Mente Impaciente"] = {
187213,
},
["Proteção Devota: Juramento Feito"] = {
187214,
},
["Impaciência"] = {
187216,
},
["Summon Nathanos Taxi 1"] = {
187217,
},
["Frostmourne Finale Aura"] = {
187222,
},
["Mordida de Tubarão Baleia"] = {
187224,
297429,
},
["Modo Roxo"] = {
187225,
},
["Evocar Veículo do Jogador Invisível"] = {
187227,
187280,
},
["Morto pela Lança"] = {
187234,
300998,
301170,
304956,
},
["Magnetita"] = {
187235,
187273,
},
["Lodestone Cosmetics"] = {
187236,
187992,
},
["Larry Test Swarm"] = {
187245,
},
["TEST Vision of Death"] = {
187246,
},
["Fortitude do Arquimago"] = {
187247,
},
["Despertar Ametístico"] = {
187251,
},
["Bastão Impactante"] = {
187258,
},
["Autoridade de Aegwynn"] = {
187264,
},
["Luz Vinda de Cima"] = {
187267,
187268,
},
["Felblood Fountain - Impact"] = {
187270,
},
["Wicked Strike Test"] = {
187271,
},
["Sensibilidade Etérea"] = {
187276,
},
["Evocar Theryssia"] = {
187279,
},
["Fúria de Aegwynn"] = {
187287,
},
["Regra de Três"] = {
187292,
215463,
264354,
264774,
},
["Evocar Oakin"] = {
187296,
},
["Diálogo – Observação de Reshad"] = {
187297,
},
["Jale Crina Corrente está Próximo"] = {
187298,
},
["Onipresença"] = {
187301,
},
["Barragem Torrencial"] = {
187304,
},
["Energia Crepitante"] = {
187310,
224549,
246224,
321752,
391281,
391282,
1221071,
},
["Purificação Arcana"] = {
187313,
},
["Poder dos Guardiões"] = {
187318,
},
["Ira de Aegwynn"] = {
187321,
},
["Get to High Ground - Resolve"] = {
187324,
211009,
},
["Laço de Luz"] = {
187326,
187407,
187428,
},
["Teleport: Hellfire Citadel"] = {
187328,
},
["Teleport: Tanaan Jungle (Alliance)"] = {
187329,
},
["Teleport: Tanaan Jungle (Horde)"] = {
187330,
},
["Fulminar Aparição"] = {
187334,
},
["Cremação Fantasmagórica"] = {
187344,
},
["Summon -  Ashildir - Quest Defeat Gatekeeper"] = {
187345,
},
["Combo de Glaive Potencializado"] = {
187347,
},
["Poder da Crematória"] = {
187348,
187350,
192716,
192717,
192718,
192719,
192720,
192721,
},
["Mortalha Espiritual"] = {
187349,
},
["Chutar Lanche de Folhacardo"] = {
187351,
},
["Sinalizar aos Canhões"] = {
187352,
187353,
187354,
},
["Imagem Mística"] = {
187356,
187358,
},
["Summon Cannon Bunnies"] = {
187357,
187419,
187476,
},
["Summon - Storm Dragon - \"Defeat the Gatekeeper:Awaken the Gatekeeper\""] = {
187360,
},
["Cannon Bunny Fire"] = {
187361,
187415,
187472,
},
["Cosmetic - Fel Barrier Explosion"] = {
187362,
},
["Visual - Storm Dragon Breath"] = {
187363,
},
["Summon Left Cannon Bunny"] = {
187366,
187416,
187473,
},
["Summon Right Cannon Bunny"] = {
187367,
187417,
187474,
},
["Summon Center Cannon Bunny"] = {
187368,
187418,
187475,
},
["Door Opener Test"] = {
187369,
},
["Rasgo Instável"] = {
187370,
219290,
387979,
387983,
},
["Kill Credit: Chief Lasa Skyhorn"] = {
187371,
},
["Kill Credit: Chief Ragebull Bloodtotem"] = {
187373,
},
["Kill Credit: Chief Molan Rivermane"] = {
187374,
},
["Quirósporo Brilhante"] = {
187376,
},
["Chifre de Odyn - \"Derrote o Guarda-pórtico: Desperte o Guarda-pórtico\""] = {
187378,
},
["The Invasion Begins: Quest Accept"] = {
187379,
},
["The Invasion Begins: Summon Wrath Warrior"] = {
187382,
},
["Asesporo Poeirento"] = {
187383,
},
["Filhote de Espinho Sangrento"] = {
187384,
},
["Barragem de Caos"] = {
187385,
187394,
187412,
387984,
387985,
387986,
1230298,
},
["Evocar Brutavento"] = {
187387,
},
["Disparar Gancho de Escalada"] = {
187388,
187390,
187391,
},
["Atacar Estrutura"] = {
187389,
},
["Fel Reaver Spawn Portal"] = {
187392,
},
["Fire Bunny Effect"] = {
187397,
},
["Osso Indestrutível"] = {
187399,
},
["Energias Anímicas"] = {
187400,
187402,
188452,
},
["Bradensbrook - Dead Falcon Conversation"] = {
187401,
},
["6.2 - Tanaan Invasion - Boat Scene - A - Play Scene Leaving"] = {
187403,
},
["Visual"] = {
187404,
200882,
292930,
306443,
306939,
306950,
306951,
331034,
341569,
341939,
341942,
341964,
345131,
345264,
345678,
347559,
349330,
350437,
353076,
354329,
354640,
354679,
354683,
354728,
354729,
354730,
359929,
361486,
361575,
361623,
369907,
369917,
369962,
369963,
369978,
370269,
370331,
370446,
370569,
370869,
371101,
371291,
371734,
371933,
372000,
373591,
376874,
377054,
377055,
377059,
382611,
384198,
384378,
384403,
384674,
384675,
384678,
384680,
385038,
385044,
385045,
385133,
385138,
385140,
385144,
385146,
385148,
385155,
385160,
385163,
385164,
385198,
385199,
385200,
385202,
385203,
385204,
385205,
385206,
385208,
385209,
385246,
385247,
385248,
385249,
385250,
385251,
385252,
385254,
385255,
385257,
393888,
393890,
393906,
393918,
393929,
393932,
393934,
393936,
397366,
403244,
403245,
403246,
403247,
403248,
403249,
403250,
403251,
404995,
405008,
405009,
405010,
405011,
405012,
405013,
405014,
405909,
411619,
420620,
425969,
425971,
425972,
425975,
425977,
425978,
425982,
425983,
436657,
443004,
448990,
453931,
453935,
454220,
454282,
454288,
458527,
458528,
458529,
458530,
458531,
458532,
458533,
458534,
458535,
458536,
458537,
458539,
458540,
458541,
458542,
458544,
458547,
458548,
458550,
458551,
458552,
458553,
458554,
458555,
458556,
458557,
458558,
458559,
458560,
458561,
458563,
458564,
458565,
458566,
458567,
458568,
458569,
458570,
458571,
1219737,
1238039,
1238041,
1238043,
1238044,
1238083,
1238172,
1238854,
1239096,
1240234,
1244323,
1244352,
1244358,
1244363,
1244368,
1244369,
1244370,
1244371,
1258068,
1258632,
1267005,
1268702,
1268715,
1268717,
1268720,
1268721,
1268723,
1268724,
1268726,
1268728,
1268732,
1268734,
1268736,
1268737,
1268738,
1268739,
1268743,
1268745,
1268746,
1268748,
1268751,
1268753,
1268754,
1268757,
1268758,
1268761,
1268762,
1268763,
1268765,
1268767,
1268768,
1268931,
1268934,
1268935,
1268937,
1268938,
1268940,
1268942,
1268943,
1268944,
1268945,
1285032,
1285155,
1286823,
1291361,
1291778,
1294468,
1294475,
1300789,
1300798,
1302773,
1302827,
1302832,
1302837,
1302864,
1302877,
1302883,
1302886,
1302896,
1302973,
1303045,
1304388,
1305911,
1306016,
1306019,
1306020,
1306021,
1306023,
1306026,
1306047,
1306051,
1306053,
1306054,
1306057,
1306971,
1307028,
1307031,
1307033,
1307200,
1307201,
1307203,
1307206,
1307214,
1307215,
1307216,
1307218,
1307270,
1307512,
1307513,
1307584,
1308354,
1308617,
1308618,
1308619,
1308622,
1308623,
1308626,
1308628,
1308629,
1308942,
1308943,
1308994,
1308996,
1308997,
1308999,
1309004,
1309019,
1309731,
1309732,
1309733,
1309735,
1309751,
1309778,
1309779,
1309780,
1309781,
1309783,
1310207,
1312207,
1312218,
1316858,
1316860,
1316861,
1316862,
1316863,
1316924,
1316925,
1316929,
1316930,
1317182,
},
["Evocar Dargrul"] = {
187405,
},
["O Chamado da Coroa de Gelo"] = {
187409,
},
["Salto Grandioso"] = {
187411,
187414,
},
["Começar Invasão de Tanaan 2"] = {
187413,
},
["Reaver Impact"] = {
187420,
187421,
},
["Mata-fantasma"] = {
187422,
},
["Derretimento do Grifo"] = {
187423,
187424,
},
["Rinha de Cachorro"] = {
187425,
},
["Poder Corrompido"] = {
187427,
},
["Chifre de Hrydshal"] = {
187429,
},
["Item - LFR T18 Cloth Healer 4P Bonus"] = {
187430,
},
["Erupção Folhacardo"] = {
187432,
},
["Item - LFR T18 Leather Caster DPS 4P Bonus"] = {
187435,
},
["Caos Vil"] = {
187436,
},
["Throw Nightmare Bomb Aura"] = {
187437,
},
["Evocar Nyandra Lançar Invertido"] = {
187438,
},
["Imagem de Aegwynn"] = {
187443,
},
["Poder do Artefato Alocado"] = {
187446,
187447,
191787,
191790,
},
["Crânio do Chefe Louco"] = {
187451,
},
["Ecos de Aegwynn"] = {
187452,
},
["Ruína Suprema"] = {
187466,
187471,
283548,
},
["Evocar Drago Pedra Negra"] = {
187467,
},
["Portal do Carrasco"] = {
187478,
},
["6.2 - Tanaan Invasion - Boat Scene - H - Play Scene"] = {
187479,
},
["Portal Anímico"] = {
187480,
241646,
},
["Perder Alma"] = {
187481,
},
["Estilhaçar Crânio"] = {
187486,
},
["Chutar Cogumelo"] = {
187487,
},
["Coberto de Esporos"] = {
187488,
248517,
},
["Essência Polida Potente"] = {
187489,
},
["Essência Forjada em Aço Potente"] = {
187490,
},
["Essência de Vero-aço Potente"] = {
187491,
},
["Essência de Tramandinga Potente"] = {
187492,
},
["Amplificador de Taladita Potente"] = {
187493,
},
["Cristal de Arma Potente"] = {
187494,
},
["Tarô Encantado Potente"] = {
187495,
},
["Rebimboca Avançada"] = {
187496,
},
["Redutor de Ruído Bidirecional"] = {
187497,
},
["Arco Carregado"] = {
187510,
},
["XP"] = {
187511,
187512,
},
["Essência Polida Selvagem"] = {
187513,
},
["Essência Forjada em Aço Selvagem"] = {
187514,
},
["Essência de Vero-aço Selvagem"] = {
187515,
},
["Essência de Tramandinga Selvagem"] = {
187516,
},
["Amplificador de Taladita Selvagem"] = {
187517,
},
["Cristal de Arma Selvagem"] = {
187518,
},
["Tarô Encantado Selvagem"] = {
187519,
},
["Percussor de Taladita"] = {
187520,
},
["Lentes Anti-infra-azul"] = {
187521,
},
["Descoberta"] = {
187531,
256799,
256800,
317965,
317966,
317967,
317968,
317969,
317970,
317973,
317974,
317975,
318013,
318014,
318039,
318040,
319244,
319246,
319247,
},
["Guardião do Ninho Corrompido"] = {
187532,
},
["Veículo e cavaleiro compartilham pontos de vida"] = {
187533,
},
["6.2 Pet Battles - Pet Supplies (Fel-Touched)"] = {
187534,
},
["Forma de Esquilo Mecânico"] = {
187542,
},
["Ping Passenger One"] = {
187543,
},
["Instalar Explosivos"] = {
187547,
261765,
273176,
273177,
},
["Próxima Vítima"] = {
187549,
187739,
188013,
188014,
},
["Bezerro Silvestre"] = {
187555,
},
["Desafiador"] = {
187556,
354055,
},
["Black Hole Beam Visual"] = {
187557,
},
["Resgate"] = {
187558,
188842,
190238,
200385,
210250,
239447,
252077,
268296,
272477,
272883,
273186,
273712,
283939,
284021,
284672,
286382,
286773,
288657,
297706,
308075,
308076,
321938,
328166,
334646,
337763,
354450,
354852,
355169,
358089,
358094,
367294,
370409,
370412,
370665,
370666,
370667,
374286,
383420,
383739,
397277,
411226,
420217,
421148,
425654,
435208,
439831,
455967,
1237051,
1257553,
},
["Impacto do Pesadelo"] = {
187565,
203147,
203151,
203153,
213162,
214711,
277588,
},
["Restaurar Estabilidade"] = {
187566,
187568,
187569,
187570,
187571,
187572,
187573,
187574,
187575,
187576,
187577,
187578,
187579,
187580,
187581,
187582,
187583,
187584,
188595,
188596,
188597,
188598,
188599,
188601,
188602,
188603,
188604,
},
["Pedra de Treinamento Maculada pela Vilania"] = {
187567,
},
["Collect Sample Aura"] = {
187597,
187662,
},
["Item - LFR T18 Leather Healer 4P Bonus"] = {
187604,
},
["Maalus"] = {
187605,
187615,
187620,
187623,
187626,
187806,
},
["Nithramus"] = {
187607,
187611,
187616,
187625,
},
["Thorasus"] = {
187608,
187614,
187619,
187624,
},
["Sanctus"] = {
187609,
187613,
187617,
187720,
187808,
},
["Eteralus"] = {
187610,
187612,
187618,
187805,
187807,
},
["Jogando o Jogo do Totem"] = {
187627,
},
["Influência Totêmica"] = {
187628,
},
["Tiro Vil"] = {
187630,
},
["Bocarra de Fogovil"] = {
187631,
},
["Ruína Explosiva"] = {
187632,
},
["Taladita de Acerto Crítico Imaculada"] = {
187634,
187750,
},
["Taladita de Aceleração Imaculada"] = {
187635,
187637,
187754,
187756,
},
["Taladita de Maestria Imaculada"] = {
187636,
187755,
},
["Taladita de Versatilidade Imaculada"] = {
187639,
},
["Taladita de Vigor Imaculada"] = {
187640,
187757,
},
["Criação de Ilusão"] = {
187643,
187644,
187669,
187670,
187672,
187674,
},
["Ataque Hemorrágico"] = {
187645,
187647,
},
["Recomposição Vil"] = {
187649,
},
["Cutilada de Brasavil"] = {
187653,
},
["Incendiar Lâmina Vil"] = {
187656,
187661,
233563,
},
["Bomb Collected Credit"] = {
187657,
},
["Runa Explosiva Potencializada"] = {
187658,
},
["Apexis Crystal Credit"] = {
187666,
},
["Foco de Incêndio"] = {
187673,
},
["A Flor Perfeita"] = {
187676,
},
["Ascendência de Aegwynn"] = {
187677,
187680,
210847,
},
["Evocar Constructo de Lapidação"] = {
187679,
},
["Pétala Vil"] = {
187681,
},
["Caixote de Flamavil"] = {
187682,
187683,
187692,
187721,
187722,
},
["Sylvanas Talk 01"] = {
187684,
},
["Periodic Aura"] = {
187687,
},
["Item - LFR T18 Mail Agility 4P Bonus"] = {
187688,
},
["Runa Excluída"] = {
187693,
},
["Resplendor Descontrolado"] = {
187694,
},
["Poder Descontrolado"] = {
187701,
317727,
},
["Focinheira"] = {
187707,
},
["Trinchar"] = {
187708,
197924,
220913,
231006,
270544,
272502,
277483,
285681,
315910,
315913,
321334,
},
["NLC Fight Pacing Tester"] = {
187712,
},
["Maldição da Harpia"] = {
187713,
},
["Sede Febril"] = {
187715,
},
["DH_Template_WeaponAndGlobal"] = {
187723,
},
["Summon Valkyra"] = {
187735,
},
["Sylvanas Talk 02"] = {
187736,
},
["Vinculação de Eyir"] = {
187740,
},
["Chama Caótica"] = {
187741,
187773,
},
["Fel Fire Cosmetic"] = {
187743,
},
["Evocar Val'kyr das Trevas"] = {
187746,
187747,
},
["Braseiro do Despertar"] = {
187748,
187759,
187761,
},
["Trash Event Visual"] = {
187752,
},
["Descartar evento de crescimento do Espreitador"] = {
187758,
},
["Shadow Channeling 2"] = {
187764,
},
["Soltar Vela"] = {
187765,
},
["Visões Pesadelares"] = {
187767,
218533,
218534,
218543,
218546,
},
["Summon Vrykul Ghost"] = {
187771,
},
["Eu sou a Lança do Senhor do Trovão"] = {
187772,
},
["Alma de caçadora: Missão Cumprida"] = {
187774,
},
["Míssil Atormentador"] = {
187775,
352632,
353045,
},
["Novo Despertar"] = {
187777,
212051,
274813,
274814,
},
["Item - LFR T18 Mail Caster 4P Bonus"] = {
187778,
},
["_JKL Guardian Death Bug"] = {
187779,
},
["Convicção da Aspirante"] = {
187780,
},
["Summon Spear Vehicle"] = {
187781,
},
["Cancel Aura - Area Trigger Cosmetics"] = {
187784,
},
["Neutro em relação a Kurenai"] = {
187786,
},
["Guarnição: Estaleiro, Nível 2"] = {
187787,
},
["Guarnição: Estaleiro, Nível 3"] = {
187788,
},
["Nova de Fogofrio"] = {
187789,
},
["Feixe Aprisionador"] = {
187790,
187796,
},
["Empunhando uma Lança"] = {
187792,
205449,
},
["Descongela Catapultas"] = {
187794,
},
["Event - Start Amulet Fight"] = {
187795,
},
["Event - End Amulet Fight"] = {
187799,
},
["Jump to Prot Scenario"] = {
187803,
191216,
},
["Chosen Visual"] = {
187804,
225330,
},
["Investida Furiosa"] = {
187814,
187815,
227510,
419877,
419879,
},
["Cabo de Corrente Enrolado"] = {
187817,
},
["Apertar Corrente"] = {
187818,
},
["Quebrar Panela do Poço Lunar"] = {
187820,
},
["Scene: Demon Scout at Tomb"] = {
187822,
187823,
},
["Trégua"] = {
187825,
},
["Bênção de Ashildir"] = {
187826,
},
["Evocar Ashildir"] = {
187829,
187830,
187831,
187832,
187858,
},
["Xhul'horac Spawn Visual"] = {
187836,
},
["Summon Nathanos Taxi 2"] = {
187838,
},
["Summon Levitate Bunny"] = {
187860,
192666,
192667,
},
["Shared Fate - Clear Auras"] = {
187861,
},
["Item - LFR T18 Leather Tank 4P Bonus"] = {
187862,
},
["Item - LFR T18 Leather Melee DPS 4P Bonus"] = {
187863,
},
["Play Scene"] = {
187864,
207842,
213175,
216309,
218317,
219979,
229649,
229969,
283670,
289340,
289341,
289342,
289343,
289345,
289346,
357162,
357292,
},
["Item - Death Knight T18 Unholy 2P Bonus"] = {
187865,
},
["Item - Death Knight T18 Unholy 4P Bonus"] = {
187866,
},
["Summon Nathanos Taxi 3"] = {
187867,
},
["Item - Death Knight T18 Frost 2P Bonus"] = {
187868,
},
["Cosmético de caminho do táxi"] = {
187869,
},
["Item - Death Knight T18 Frost 4P Bonus"] = {
187870,
},
["Item - Death Knight T18 Blood 2P Bonus"] = {
187872,
},
["Item - Death Knight T18 Blood 4P Bonus"] = {
187873,
},
["Raio Poderoso"] = {
187874,
187878,
193730,
195592,
217856,
242286,
333964,
420301,
451456,
1252415,
1252433,
},
["Item - Druid T18 Balance 2P Bonus"] = {
187875,
},
["Item - Druid T18 Balance 4P Bonus"] = {
187877,
},
["Ofuscamento Caótico"] = {
187879,
},
["Shadow Beam Cosmetic 2"] = {
187882,
},
["Seta Ofuscante"] = {
187892,
432989,
},
["Despertar Congelado"] = {
187894,
201142,
},
["Colapso Catastrófico"] = {
187896,
187897,
337336,
337337,
},
["Bastão Ofuscante"] = {
187935,
188095,
},
["Vault Phase Prereq"] = {
187962,
},
["Conspurcar"] = {
187964,
},
["Cosmetic Shoot"] = {
187966,
},
["Monstruosidade Enlouquecida"] = {
187970,
187981,
},
["Kill Credit: Spiritwalker Ebonhorn"] = {
187971,
},
["Ofuscado"] = {
187973,
187982,
321192,
364863,
401905,
403202,
1271299,
},
["Pontuação do Bastão Ofuscante"] = {
187974,
},
["Ready to Forge Credit"] = {
187977,
},
["Seek the Fragments - Abandon Cleanup"] = {
187978,
},
["Tamanho do Bastão Ofuscante"] = {
187980,
},
["Magnetita Carregada"] = {
187985,
187987,
187988,
280633,
280634,
404669,
},
["Diálogo introdutório de Hadggar"] = {
187989,
},
["Portal de Destróiers"] = {
187993,
},
["Destruir Vela"] = {
188001,
},
["Brado Brutal"] = {
188004,
188012,
},
["Nightmare Candle Aura"] = {
188005,
},
["Reverberação Arcana"] = {
188006,
196028,
210817,
1223800,
1223801,
},
["Summon Nathanos Taxi 4"] = {
188007,
},
["Impacto do Guarda-Runas"] = {
188009,
},
["Poção de Cura Ancestral"] = {
188016,
188297,
188299,
188300,
},
["Poção de Mana Ancestral"] = {
188017,
188301,
188302,
188303,
},
["Poção de Rejuvenescimento Ancestral"] = {
188018,
188304,
188305,
188306,
},
["Fórmula de Magia Pura"] = {
188019,
188151,
188152,
188153,
188155,
188178,
188227,
188307,
188308,
188309,
188854,
188856,
},
["Elixir Silvestre"] = {
188020,
188310,
188311,
188312,
},
["Elixir Avalanche"] = {
188021,
188313,
188314,
188315,
188414,
188416,
},
["Icecrown - Mograine Ping"] = {
188022,
},
["Poção do Passo Celeste"] = {
188024,
188319,
188320,
188321,
},
["Cosmetic - Demon Cart"] = {
188025,
},
["Pedra do Alquimista Infernal"] = {
188026,
188322,
188323,
188324,
237235,
},
["Poção da Graça Mortal"] = {
188027,
188325,
188326,
188327,
208646,
208653,
},
["Poção da Guerra Antiga"] = {
188028,
188328,
188329,
188330,
233150,
},
["Poção Irredutível"] = {
188029,
188331,
188332,
188333,
},
["Poção da Torrente Meridional"] = {
188030,
188334,
188335,
188336,
},
["Frasco do Pacto Sussurrado"] = {
188031,
188337,
188338,
188339,
},
["Cosmetic Dressing - Havi"] = {
188032,
},
["Frasco do Sétimo Demônio"] = {
188033,
188340,
188341,
188342,
},
["Frasco dos Exércitos Incontáveis"] = {
188034,
188343,
188344,
188345,
},
["Frasco de Dez Mil Cicatrizes"] = {
188035,
188346,
188347,
188348,
},
["Caldeirão Espiritual"] = {
188036,
188115,
188349,
188350,
188351,
},
["Evocar Taldath"] = {
188037,
189977,
},
["Brilho Estelar"] = {
188038,
},
["Jarra Pútrida"] = {
188039,
188040,
223799,
},
["Evocar Veículo do Jogador"] = {
188041,
},
["Bênção Telúmina"] = {
188042,
188051,
201948,
},
["Embebido em Aqualuna"] = {
188044,
},
["Míssil Feérico"] = {
188046,
},
["Derrubada do Dragão"] = {
188047,
},
["Demon Interrogation: Master Aura"] = {
188049,
},
["Evoca Cena dos Espetos"] = {
188050,
},
["Send Trial Start Event"] = {
188052,
},
["Generic Quest Zone-Specific 23 Invisibility"] = {
188055,
},
["Açoite Calcinante"] = {
188059,
188060,
188076,
188100,
189981,
190006,
190007,
190013,
190301,
},
["Tempestade de Caos Permitida"] = {
188062,
},
["Complete o Teste"] = {
188064,
},
["Encharcado em Aqualuna"] = {
188066,
},
["Tomando os Armamentos"] = {
188067,
188068,
188074,
},
["Orb of Destruction Visual"] = {
188069,
},
["Destruição Vil"] = {
188072,
204452,
204453,
204876,
204878,
220501,
},
["Estouro Dimensional"] = {
188073,
},
["Colheita de Medula"] = {
188077,
},
["Mão Agarradora"] = {
188078,
188082,
188088,
229022,
229023,
236751,
},
["Lunala Feérica"] = {
188083,
},
["Tubarão Esquerdo"] = {
188084,
188094,
188096,
},
["Infernotrama"] = {
188085,
188087,
},
["Bênção Feérica"] = {
188086,
},
["Graça Mortal"] = {
188091,
},
["Golpe Vil Potencializado"] = {
188092,
418464,
},
["Impacto do Salto Defensivo"] = {
188093,
},
["Feridas Letais"] = {
188099,
287672,
},
["Spawn - Nature Explosion"] = {
188102,
},
["Explosão Localizada"] = {
188104,
188106,
},
["Cosmetic - Wyrmtongue Pack Visual"] = {
188107,
},
["Forja Profana"] = {
188108,
},
["Estranheza Dimensional"] = {
188109,
},
["Cemitério Cristacorvo"] = {
188110,
},
["Send Demon Boss Spawn Shout Event"] = {
188111,
},
["Frasco Espiritual"] = {
188116,
},
["Tyrande Murmuréolo"] = {
188117,
},
["Demon Interrogation: Result 1"] = {
188118,
},
["Demon Interrogation: Result 2"] = {
188119,
},
["Demon Interrogation: Result 3"] = {
188120,
},
["Cena Final"] = {
188121,
239497,
239498,
239499,
240181,
277512,
322692,
322693,
},
["Demon Interrogation: Result 4"] = {
188122,
},
["Chamas dos Caídos"] = {
188154,
188161,
188167,
188170,
188171,
},
["Açoite Calcinante Bloqueado"] = {
188157,
},
["Coice de Mula"] = {
188165,
188166,
249869,
},
["Brasa Súbita"] = {
188168,
},
["Estilhaços Afiados"] = {
188169,
188207,
197920,
209718,
},
["Holofote Pessoal"] = {
188172,
188175,
},
["Bleeding Dreadlord Interact"] = {
188174,
},
["Dominar Vontade"] = {
188177,
},
["Barreira Tempestuosa"] = {
188179,
337293,
337299,
382289,
382290,
396315,
},
["Passo Sombrio"] = {
188181,
188185,
205094,
205095,
254993,
324146,
324148,
324154,
439940,
439941,
440417,
440418,
},
["Fala de Sylvana 03"] = {
188184,
},
["Controlador da Tormenta Reduzindo"] = {
188186,
},
["Redução do Poder da Tormenta"] = {
188187,
},
["Aumento do Poder da Tormenta"] = {
188188,
},
["Item - Hunter T18 Marksmanship 2P Bonus"] = {
188190,
},
["Item - Hunter T18 Marksmanship 4P Bonus"] = {
188191,
},
["Pista 3"] = {
188193,
},
["Cadeira de Cogumelo da Caverna"] = {
188194,
},
["Clue 3: Kill Credit"] = {
188195,
},
["Collision Area Trigger"] = {
188197,
200116,
200126,
},
["Item - Hunter T18 Survival 2P Bonus"] = {
188198,
},
["Item - Hunter T18 Survival 4P Bonus"] = {
188199,
},
["Item - Hunter T18 Beast Mastery 2P Bonus"] = {
188200,
},
["Item - Hunter T18 Beast Mastery 4P Bonus"] = {
188201,
},
["Security Panel Credit"] = {
188203,
},
["Medula Colhida"] = {
188209,
},
["Cauterização Vil"] = {
188213,
},
["Choque Tempestuoso"] = {
188214,
381530,
396206,
1246210,
1262602,
1278253,
},
["Jaina Proudmore"] = {
188217,
283992,
},
["Jogar Medulas"] = {
188218,
188219,
},
["Arremessar Caixote Explosivo"] = {
188221,
},
["_JKL Mushroom Test"] = {
188222,
},
["Impacto de Caixote Explosivo"] = {
188223,
},
["Feixe de Lava Vil"] = {
188225,
205118,
},
["Elminho Viking"] = {
188226,
},
["Chapéu dos Barba de Ferro."] = {
188228,
},
["Water Splash (Self)"] = {
188229,
},
["Mortalhazinha Ninja"] = {
188230,
},
["Espada da Verdade"] = {
188232,
188233,
188377,
},
["Holofote com luz moderada"] = {
188234,
},
["Modificador de Escala 125%"] = {
188236,
},
["Canal de Raios Vil"] = {
188237,
},
["Elminho de Placas"] = {
188239,
},
["Chapelinho Pirata"] = {
188241,
},
["Lançar as Glaives de Guerra do Cenário de Kil'Jaeden"] = {
188242,
},
["Saudação a Diablo"] = {
188243,
},
["Destruição do Fogo do Inferno"] = {
188248,
},
["Seguidor: Altruis, o Sofredor"] = {
188249,
},
["Reservas de Munição"] = {
188250,
},
["Radar Aéreo Automático"] = {
188251,
},
["Espaço Extra"] = {
188253,
},
["Lançador de Fumaça Vil"] = {
188254,
},
["Despensa"] = {
188255,
},
["Luneta Fantasmagórica"] = {
188256,
},
["Estabilizador Interno Giroscópico"] = {
188257,
},
["Cortador de Gelo"] = {
188258,
377105,
},
["Tanques de Nitro"] = {
188259,
},
["Minas Sonoras Q-43"] = {
188260,
},
["Tripulação Salgada"] = {
188261,
},
["Campo de Amplificação Sônica"] = {
188262,
},
["Leme de Ferro Verdadeiro"] = {
188263,
},
["Rede de Pesca Morsana"] = {
188264,
},
["Inafundável"] = {
188265,
},
["Módulo de Resgate de Naufrágio"] = {
188266,
},
["Ataque de Investida"] = {
188269,
},
["Guinchado Glacial"] = {
188270,
},
["Ghostly Cosmetic"] = {
188272,
282117,
288296,
290508,
291175,
291176,
291177,
317493,
326088,
332899,
414412,
429079,
474318,
1295163,
},
["USado por Rangari Vil Anaara paRa qUe Ela nÃo EntrE em ModO FurtIvO dE NoVo"] = {
188274,
},
["Disparo Espectral"] = {
188279,
},
["Sylvana Correventos"] = {
188280,
},
["Cura da Sacerdotisa"] = {
188285,
1307233,
},
["Príncipe Arthas Menethil"] = {
188289,
},
["Estocada Etérea"] = {
188291,
},
["Bomba de Fogo Reforçada"] = {
188293,
188294,
},
["Jorro do Charco Morto"] = {
188295,
},
["Chamar Brutavento"] = {
188296,
},
["Skaggltraggo"] = {
188316,
188317,
188318,
},
["Trave de Lenhapodre"] = {
188354,
},
["[UNUSED]Dark Revelations: Summon Stellagosa Ride"] = {
188357,
},
["Cauterização Vil - Alvo"] = {
188359,
},
["Shadow Aura"] = {
188360,
},
["Criar carregamento - Estaleiro - Transporte - Ambos - Tutorial"] = {
188361,
},
["Dispensar"] = {
188362,
207723,
223766,
223815,
223868,
235317,
},
["Shhhhhh..."] = {
188363,
},
["Armadilha de Escória"] = {
188364,
188367,
188373,
188376,
},
["Fogo Sombrio"] = {
188366,
},
["Energização da Tormenta"] = {
188372,
},
["Durotan Fala"] = {
188374,
},
["Controlador da Tormenta Aumentando"] = {
188379,
},
["Aura da Verdade"] = {
188381,
},
["Maladaar Fala"] = {
188382,
},
["Poço da Verdade"] = {
188383,
},
["Evoque Altruis, o Sofredor"] = {
188388,
188415,
},
["Bola"] = {
188390,
393253,
},
["Evoque Netrandamus"] = {
188392,
188420,
188459,
},
["Alvoroço Demente"] = {
188394,
188396,
188399,
},
["Fogueira de Chamas Vis"] = {
188401,
188409,
},
["Sopro Tempestuoso"] = {
188404,
192959,
192961,
192984,
192992,
192993,
212513,
212852,
213058,
231009,
237913,
311163,
311168,
311173,
371951,
376134,
391726,
391727,
392701,
394988,
394993,
},
["Launch The Blades of the Fallen Prince Scenario"] = {
188406,
},
["Provocar Dama Escudeira"] = {
188407,
},
["Evocar Holograma de Cristacorvo"] = {
188412,
},
["Montar no Grifo de Ataque"] = {
188417,
},
["Evocar Altruis"] = {
188418,
188419,
188458,
188460,
188472,
188522,
188710,
188825,
222350,
},
["Torso do Fogo do Inferno"] = {
188421,
},
["Manoplas do Fogo do Inferno"] = {
188422,
},
["Elmo do Fogo do Inferno"] = {
188423,
},
["Calças do Fogo do Inferno"] = {
188425,
},
["Omoplatas do Fogo do Inferno"] = {
188426,
},
["Distintivo do Fogo do Inferno"] = {
188427,
},
["Criar Diálogo"] = {
188428,
203664,
203665,
203680,
205335,
386093,
},
["Libertar Águia"] = {
188432,
},
["Buraco do Vórtice de Sombras"] = {
188433,
},
["Águia Aprisionada"] = {
188434,
},
["Allari, a Devoralmas: Raio da Foice das Almas"] = {
188437,
},
["Agitação da Realidade"] = {
188441,
},
["Beber do Rifle"] = {
188442,
},
["Garra Gigantesca"] = {
188446,
274772,
},
["Chutar Carpa"] = {
188447,
196798,
296563,
},
["Toque Vil Fulgurante"] = {
188448,
188450,
},
["Controlador do Éter"] = {
188451,
},
["Distração Esvoaçante"] = {
188453,
275769,
340674,
},
["11º Aniversário de WoW"] = {
188454,
},
["Casco Espinhoso"] = {
188456,
297292,
297304,
},
["Fragmento de Morte"] = {
188457,
},
["Liberte o Prisioneiro 3"] = {
188463,
},
["Creature: Epic Flight Form (NE)"] = {
188464,
235571,
},
["Borrifador para Insetos"] = {
188465,
188466,
190419,
190420,
204484,
},
["Poder da Lua Sangrenta"] = {
188467,
},
["Controlador do Éter Ping"] = {
188468,
},
["Tempestade de Espinhos"] = {
188470,
188471,
451273,
451277,
451362,
},
["Play Client-Side Scene: 7.0 Camera Test"] = {
188473,
189230,
},
["Infecção Vil"] = {
188479,
188482,
188483,
},
["Evocar Larvas Inimigas"] = {
188481,
188487,
190421,
},
["Doença Vil"] = {
188484,
232812,
},
["Canalização Vil"] = {
188485,
195898,
214820,
215282,
228243,
229992,
230001,
230860,
232325,
232501,
233324,
234145,
234149,
236484,
237587,
237692,
237706,
237888,
240638,
241024,
242061,
242679,
243513,
244481,
245270,
245915,
247596,
248541,
249157,
249172,
249179,
251154,
253390,
255246,
418037,
},
["Impacto Vil Pesado"] = {
188488,
},
["Cântico de Fúria"] = {
188489,
188491,
389275,
389276,
},
["Gorja Rançosa"] = {
188492,
188493,
188494,
205549,
205609,
215404,
215405,
},
["Summon Invasion Bat Taxi"] = {
188497,
188540,
},
["Visão Espectral"] = {
188501,
199461,
199490,
202688,
214175,
215725,
220239,
220243,
233028,
320379,
1251417,
1251707,
1268900,
},
["Evocar Allari"] = {
188502,
188518,
188688,
188689,
188708,
188814,
189978,
189979,
189980,
},
["Javali Vil"] = {
188507,
},
["Dispel Jarod Summon Aura"] = {
188509,
232600,
},
["Esmagamento de Graggra"] = {
188510,
188511,
188516,
},
["Peste Explosiva"] = {
188515,
188574,
},
["Lodo Vil"] = {
188517,
188520,
234619,
},
["Ofuscamento Congelante"] = {
188519,
},
["Earthquake Totem Passive"] = {
188524,
},
["Evocar Netrandamus"] = {
188525,
188707,
188717,
188824,
},
["Evocar Illidari"] = {
188527,
188528,
188529,
188690,
188691,
224838,
},
["Kick Carp Kill Credit"] = {
188532,
296564,
},
["Harpias bagateiras: Explosão da Bolsa de Bagata"] = {
188535,
},
["Meeting With the Queen: Ritual Complete"] = {
188539,
},
["Esmagador de PNJ"] = {
188549,
},
["Cosmetic - Fel Fire Channel Omni [Allow While Invisible]"] = {
188553,
},
["Evocador Eredar: Canalização Vil Omni"] = {
188560,
},
["Prisão das Almas"] = {
188567,
188568,
188573,
188609,
188873,
193125,
193166,
241207,
241208,
},
["Black Rook Micro Boss Health Dummy 01"] = {
188569,
},
["Virar!"] = {
188570,
},
["Loucura Liberada"] = {
188571,
188578,
188605,
188612,
188619,
},
["Black Rook Micro Boss Fight Dummy"] = {
188572,
},
["PNJ Ameaça Passiva - Efeito"] = {
188581,
},
["PNJ Ameaça Passiva"] = {
188582,
},
["Evocar Jale Crina Corrente"] = {
188583,
},
["Carvouro"] = {
188587,
},
["Elemental do Fogo"] = {
188592,
198067,
263819,
},
["Torreão Zan Mannoroth"] = {
188611,
},
["Proteção do Alvo"] = {
188617,
},
["Nascimento da Visão do Pesadelo"] = {
188620,
},
["Vingança Cosmética"] = {
188621,
},
["Corrompa a Natureza"] = {
188622,
},
["Velhari Cosmética"] = {
188623,
},
["Talho Profundo"] = {
188625,
189869,
257287,
257288,
257289,
257292,
279760,
279761,
279762,
279763,
303158,
398780,
1213140,
1213141,
},
["Black Rook Micro Boss Fight Conversation 02"] = {
188628,
},
["Black Rook Micro Boss Fight Conversation 03"] = {
188631,
},
["Treinamento de Escudo Vraikal"] = {
188635,
},
["Esmigalhar os ossos"] = {
188639,
},
["Força do Aspecto da Terra"] = {
188647,
},
["Surto de Chamas do Totem da Tormenta"] = {
188650,
188653,
},
["Fixar Periódico"] = {
188654,
},
["Encontrar Maiev"] = {
188657,
188684,
},
["Before We're Overrun: Brood Queen Tyranna's Teleport"] = {
188658,
},
["Seguidor: Allari, a Devoralmas"] = {
188659,
},
["6.2 - Tanaan Invasion - Boat Scene - Taxi"] = {
188661,
},
["Fome Eterna"] = {
188666,
203462,
208985,
216758,
270212,
270361,
337381,
1268903,
},
["Golpe Atormentador"] = {
188671,
205595,
224649,
},
["Blindagem Reflexiva"] = {
188672,
203234,
},
["Tormento do Pesadelo"] = {
188673,
189958,
189960,
189966,
189967,
189975,
226227,
},
["Selvágua"] = {
188674,
},
["Destilado Elemental"] = {
188676,
},
["Generic - 1s Fade In"] = {
188678,
},
["Tenacidade Implacável"] = {
188692,
},
["Estouro Vil Apocalíptico"] = {
188693,
188703,
190651,
},
["Eye On the Prize: Doomguard Eradicator's Soul"] = {
188695,
},
["Fedor Violento"] = {
188696,
},
["Sombras Mortíferas"] = {
188700,
340092,
341202,
350964,
},
["Curumim Tauren Flutuante"] = {
188702,
},
["Evocar Protetor de Plantas de Tanaan"] = {
188705,
},
["Forçar Evocar Protetor de Plantas de Tanaan"] = {
188706,
},
["Shadow Channeling 2 Large"] = {
188711,
},
["6.2 - Tanaan Invasion - Boat Scene - A - Play Scene Arriving"] = {
188712,
},
["Guarda-costas Pavio Preto"] = {
188713,
188716,
},
["Evocar Addie"] = {
188720,
194936,
194964,
194977,
},
["Addie está Próxima"] = {
188723,
194937,
194963,
194978,
},
["Evocando Diabrete"] = {
188728,
188803,
188804,
188805,
188806,
188807,
188808,
188809,
188810,
188811,
188812,
},
["Carpa"] = {
188729,
188740,
281597,
304618,
},
["Foguetes Temerários"] = {
188732,
188733,
460587,
},
["Armadura Mecânica"] = {
188739,
},
["Tesouros de Alta Montanha"] = {
188741,
},
["Carp Dummy Aura"] = {
188742,
},
["Teste de Tela Escurecida"] = {
188743,
},
["Cosmetic - Structure Explosion"] = {
188744,
216994,
},
["Bombas Loucas"] = {
188747,
188765,
},
["Verificação de Área da Carpa"] = {
188748,
262756,
},
["Cosmetic - Citadel Explosion Missiles"] = {
188751,
},
["Essência de Zanzil Destilada"] = {
188755,
188756,
},
["Cosmetic - Structure Explosion Nova"] = {
188760,
},
["Soco Desalentador"] = {
188763,
237585,
253624,
},
["Frostbolt"] = {
188764,
234014,
},
["Rastreador Ensanguentado"] = {
188767,
},
["Raio Tempestuoso"] = {
188768,
},
["Pegador de Vela"] = {
188769,
},
["Bônus de Tanaan"] = {
188772,
},
["Torpedo Afundado"] = {
188773,
188777,
},
["Poderio dos Vraikalen"] = {
188778,
188783,
189041,
189046,
},
["Premonição"] = {
188779,
428924,
443056,
450796,
},
["Eyir Visual Effect"] = {
188780,
},
["Caixa-de-céu P4"] = {
188781,
},
["Summon Gargoyle Pursuers"] = {
188785,
188786,
},
["Teleportar para a Guarnição"] = {
188792,
},
["Cancelar Marcas do Assombrador Noturno"] = {
188797,
188798,
},
["Forçar Alquimia"] = {
188799,
},
["Transmutação Selvagem"] = {
188800,
188801,
188802,
224505,
224506,
},
["Visão de Syndrelle"] = {
188817,
},
["Algemas Sombrias"] = {
188818,
237584,
253625,
},
["Summon Hunter Pet"] = {
188819,
189436,
193916,
},
["[TEMP]Inferno Peak: Fel Lava Pillar Cosmetic"] = {
188827,
},
["Busca de Tesouros"] = {
188830,
188843,
188844,
364478,
},
["Sadism [PH Effects]"] = {
188831,
},
["Rugido do Predador"] = {
188833,
},
["Megalomania [PH Effects]"] = {
188835,
},
["Efeitos Colaterais do Chá de Cogumelo"] = {
188840,
192489,
},
["Potencializando Item"] = {
188845,
189832,
189833,
},
["Masochism [PH Effects]"] = {
188846,
188848,
},
["Gerar Borrifada de Sangue"] = {
188847,
},
["Panic [PH Effects, PH Icon]"] = {
188849,
},
["Lamento Lancinante"] = {
188851,
},
["Covil de Neltharion"] = {
188860,
219727,
},
["Portal para o Mundo da Legião"] = {
188861,
},
["6.2 - Tanaan Invasion - Boat Scene - H - Play Scene Leaving"] = {
188862,
},
["Aura Fantasmagórica"] = {
188874,
227526,
230196,
236752,
1286911,
},
["Summon Theryssia: AI Cast"] = {
188877,
},
["Evocar Espreita-almas Voraz"] = {
188890,
188891,
},
["Rajada Impactante"] = {
188892,
374080,
},
["Summon Mechano-Peep"] = {
188897,
},
["Legion Ship Cosmetic"] = {
188899,
201057,
207004,
213496,
217825,
235782,
},
["Artilharia Vil"] = {
188901,
188902,
192942,
192946,
192964,
207540,
207541,
212437,
223951,
225717,
225718,
228701,
232425,
232435,
233944,
233945,
241973,
},
["Retrofit"] = {
188903,
},
["Isca de Farnesim Bocavil"] = {
188904,
},
["Critter Kill Credit"] = {
188906,
},
["Golpe Medonho"] = {
188907,
252027,
},
["Summon Harvest Watchers"] = {
188910,
},
["Fogueira dos Chifre Celeste"] = {
188911,
188914,
},
["Remove a Visão de Syndrelle"] = {
188915,
},
["Summon Harvest Watcher"] = {
188916,
188917,
},
["Segurar Arma de Fogo"] = {
188921,
188943,
},
["Teleportar para o Castelo Almavil"] = {
188922,
210920,
},
["Mordida Imoladora"] = {
188924,
},
["Seta do Tormento"] = {
188927,
},
["Catalisador do Caldeirão"] = {
188932,
188956,
188990,
188991,
188994,
189007,
},
["CastSpellAnimTest - ShaSpellPrecastBoth - ShaSpellCastBothFront"] = {
188935,
},
["Passo do Caos Volátil"] = {
188939,
224179,
},
["Cosmetic - Falling Green Motes"] = {
188940,
},
["Bomba de Caos"] = {
188944,
188945,
189054,
189119,
189120,
189122,
189642,
189643,
189644,
189702,
189703,
189704,
189712,
189716,
189719,
190205,
190234,
190263,
200819,
200820,
205726,
216812,
},
["CastSpellAnimTest - ShaSpellCastBothFront"] = {
188952,
},
["Missão Reunião Cantonegro - Evocar Maiev"] = {
188954,
},
["Missão Reunião Cantonegro - Evocar Jarod"] = {
188955,
},
["6.2 Raid Bonus Roll Loot - Boss 01"] = {
188958,
},
["6.2 Raid Bonus Roll Loot - Boss 02"] = {
188959,
},
["6.2 Raid Bonus Roll Loot - Boss 03"] = {
188960,
},
["6.2 Raid Bonus Roll Loot - Boss 04"] = {
188961,
},
["6.2 Raid Bonus Roll Loot - Boss 05"] = {
188962,
},
["6.2 Raid Bonus Roll Loot - Boss 06"] = {
188963,
},
["6.2 Raid Bonus Roll Loot - Boss 07"] = {
188964,
},
["6.2 Raid Bonus Roll Loot - Boss 08"] = {
188965,
},
["6.2 Raid Bonus Roll Loot - Boss 09"] = {
188966,
},
["6.2 Raid Bonus Roll Loot - Boss 10"] = {
188967,
},
["6.2 Raid Bonus Roll Loot - Boss 11"] = {
188968,
},
["6.2 Raid Bonus Roll Loot - Boss 12"] = {
188969,
},
["6.2 Raid Bonus Roll Loot - Boss 13"] = {
188970,
},
["6.2 Raid Bonus Roll Loot - World Boss 01"] = {
188971,
},
["6.2 Raid Bonus Roll Prompt - Boss 01"] = {
188972,
},
["6.2 Raid Bonus Roll Prompt - Boss 02"] = {
188973,
},
["6.2 Raid Bonus Roll Prompt - Boss 03"] = {
188974,
},
["6.2 Raid Bonus Roll Prompt - Boss 04"] = {
188975,
},
["6.2 Raid Bonus Roll Prompt - Boss 05"] = {
188976,
},
["6.2 Raid Bonus Roll Prompt - Boss 06"] = {
188977,
},
["6.2 Raid Bonus Roll Prompt - Boss 07"] = {
188978,
},
["6.2 Raid Bonus Roll Prompt - Boss 08"] = {
188979,
},
["6.2 Raid Bonus Roll Prompt - Boss 09"] = {
188980,
},
["6.2 Raid Bonus Roll Prompt - Boss 10"] = {
188981,
},
["6.2 Raid Bonus Roll Prompt - Boss 11"] = {
188982,
},
["6.2 Raid Bonus Roll Prompt - Boss 12"] = {
188983,
},
["6.2 Raid Bonus Roll Prompt - Boss 13"] = {
188984,
},
["6.2 Raid Bonus Roll Prompt - World Boss 01"] = {
188985,
},
["Aura da Salvaguarda do Olho"] = {
188988,
},
["Atualizar Dicas de Bomba"] = {
188992,
},
["Alma Exausta"] = {
188998,
},
["DH Camp Explosion"] = {
189002,
},
["Teleporte de Eyir"] = {
189005,
},
["Eyir Teleport Trigger"] = {
189006,
},
["Disparo de Bacamarte"] = {
189011,
189021,
},
["Verificação Greymane"] = {
189014,
},
["Verificação Sylvana"] = {
189015,
},
["Segredo da Gosma"] = {
189016,
},
["Cosmetic Main Hand"] = {
189028,
},
["Combate Greymane"] = {
189033,
},
["Ner'zhul Energiza a Gélido Lamento"] = {
189034,
},
["Alfanje Serrilhado"] = {
189035,
},
["Tampões-da-lua Purificados"] = {
189036,
},
["Armadilha Furtiva"] = {
189039,
189050,
},
["Maldição do Profanado"] = {
189040,
},
["Gronnídeo Sangrevil do Gladiador Selvagem"] = {
189043,
},
["Gronnídeo Sangrevil do Gladiador Pugnaz"] = {
189044,
},
["Scene Trigger"] = {
189045,
},
["Alteração de Fase de Sombra Vil"] = {
189047,
},
["Morte de Greymane"] = {
189051,
},
["Golpe do Esmaecimento"] = {
189052,
},
["Atirar em Greymane"] = {
189058,
190054,
},
["Escamas de Terra"] = {
189059,
189064,
203559,
},
["Desejo Vil"] = {
189061,
248479,
},
["Grito dos Esquecidos"] = {
189068,
219108,
},
["Trevas Aprisionadoras"] = {
189071,
189072,
189073,
},
["Vórtice Acumulando"] = {
189078,
},
["Rebentar e Esmagar"] = {
189079,
189282,
189284,
189788,
189791,
189793,
189798,
189801,
},
["Frio como Gelo"] = {
189080,
241554,
242100,
242151,
245025,
245026,
},
["Cosmetic - Fel Cloud"] = {
189081,
},
["Área de Impacto"] = {
189086,
1248016,
},
["Zefiricida"] = {
189089,
},
["Ambidestria"] = {
189092,
284135,
341542,
381822,
},
["Poder Exagerado"] = {
189097,
},
["Concede Pontos de Invasão de acordo com o máximo de pontos de vida"] = {
189103,
},
["Backpack Visual"] = {
189107,
219748,
243686,
344606,
},
["Talho Glacial"] = {
189108,
},
["Almas"] = {
189113,
189115,
},
["Golpe Acrobático"] = {
189116,
189121,
},
["Alma Célere"] = {
189117,
},
["Teleportar guerreiro até o Pesadelo"] = {
189125,
},
["Amuleto Pesadelo"] = {
189126,
},
["Cosmetic - Fel Crystal Explosion"] = {
189127,
229003,
},
["Cosmetic - Fel Crystal Explosion Nova"] = {
189128,
},
["Teleportar guerreiro de volta para o Amuleto"] = {
189130,
},
["Resistindo"] = {
189131,
},
["Legion Power Source Active Aura"] = {
189136,
},
["Destroy Legion Structure Test"] = {
189140,
},
["Nada Além das Botas"] = {
189144,
},
["Mau até os Ossos"] = {
189147,
},
["Criar Detonador"] = {
189152,
},
["AI Cast: Reading"] = {
189153,
},
["Gelo Dentro das Veias"] = {
189154,
},
["Uivo da Morte"] = {
189157,
194684,
},
["Paredes"] = {
189161,
},
["Aura de Proximidade de Embarcação"] = {
189162,
},
["Silêncio Mortal do Inverno"] = {
189164,
287250,
287254,
289959,
},
["Despawn Structure"] = {
189167,
},
["Vento Supressor"] = {
189168,
},
["Polymorph"] = {
189172,
240134,
246597,
255349,
255350,
259150,
},
["O Som da Inevitabilidade"] = {
189173,
},
["Disparar Barril de Peste"] = {
189176,
},
["Barra de Mortes da Legião"] = {
189177,
},
["Segurar Barril de Peste"] = {
189178,
217948,
},
["Bola Espelhada"] = {
189180,
204917,
},
["Levante-se e Sirva"] = {
189181,
},
["Totem dos Ventos"] = {
189182,
},
["Alma Congelada"] = {
189184,
204957,
204959,
},
["Espadas Cristalinas"] = {
189186,
205159,
205160,
205164,
205165,
214838,
243122,
},
["Logística Melhorada"] = {
189189,
},
["Veja o Professor Pallin Trabalhando"] = {
189191,
},
["Launch Test Faction Scenario"] = {
189195,
},
["EM BREVE!!!"] = {
189196,
189220,
},
["Lâminas Repicadoras"] = {
189200,
189216,
},
["Feixe de Proteção"] = {
189204,
189206,
189299,
189645,
200975,
291291,
},
["Tratado Comercial: Arakkoas Proscritos"] = {
189205,
},
["Erro de Portal"] = {
189207,
},
["BOT - Stats - Armor"] = {
189208,
},
["Portal para Draenor Visual"] = {
189211,
},
["Evocar Portal para Draenor"] = {
189212,
},
["Encounter Botanist TRACKING"] = {
189214,
},
["Teleportar para fora da Cobertura"] = {
189221,
},
["Fase do Vale Penapreta"] = {
189224,
},
["Criar Carregamento - Estaleiro - Submarino"] = {
189226,
},
["Ave Flamejante"] = {
189227,
},
["Visual de Alma"] = {
189229,
},
["Armadura Fantasmática"] = {
189231,
},
["World - Cancel All Camera Effects Scene"] = {
189232,
},
["Play Client-Side Scene: 7.0 Camera Test - Zoomed-Out"] = {
189240,
},
["Tiro de Besta"] = {
189241,
194155,
},
["O Chifre de Havi"] = {
189244,
},
["Criar Carregamento - Estaleiro - Destróier"] = {
189246,
},
["Rearmar Armadilha"] = {
189249,
189253,
391536,
},
["Predador da Montanha"] = {
189252,
235519,
239577,
},
["Cuspe Necrótico"] = {
189255,
332902,
332952,
332953,
332954,
332956,
343050,
},
["Epílogo"] = {
189256,
210742,
},
["Essência Torturada Cosmética"] = {
189257,
},
["Golpe Amplo de Mangual"] = {
189259,
189262,
},
["Alma Fendida"] = {
189260,
247444,
325661,
434424,
},
["Enter the Illidari: Ashtongue - Play Scene"] = {
189261,
},
["Inalação Arrasadora"] = {
189264,
},
["Obelisco Corrompido Primevo"] = {
189269,
189428,
},
["Frenesi de Greymane"] = {
189270,
189271,
189630,
},
["Summon Bat Taxi"] = {
189272,
189273,
190387,
190388,
190440,
190441,
190444,
190445,
190451,
190452,
190460,
190461,
190474,
190475,
194694,
194782,
194800,
194801,
194930,
194931,
194932,
194933,
197187,
197188,
197189,
197190,
197192,
197193,
197194,
197195,
197271,
197272,
197274,
197275,
197511,
197512,
197528,
197529,
197530,
},
["Launch The Legacy of the Icebreaker Scenario"] = {
189274,
},
["Celesfogo Caindo"] = {
189275,
},
["Aura de Controle de PNJ"] = {
189283,
},
["Destroços Infernais"] = {
189285,
189286,
},
["Fúria da Legião"] = {
189291,
},
["Príncipe Malquezaar"] = {
189296,
},
["Sátiro Illidari"] = {
189297,
},
["Cão Infernal Cruel"] = {
189298,
},
["Rei da Selva"] = {
189325,
189326,
203052,
203059,
203080,
429075,
},
["Fragmento de Cyrukh"] = {
189357,
},
["Gronnídeo Carvopunho"] = {
189364,
},
["Mente Rápida"] = {
189375,
},
["Transformar em Recursos da Guarnição"] = {
189386,
},
["Medalhão da Legião"] = {
189389,
},
["Converter em Petróleo"] = {
189419,
},
["Converter em Dominação"] = {
189420,
190471,
},
["Evocar Tentáculo do Caos"] = {
189422,
312729,
312730,
},
["[DND] Launch"] = {
189423,
},
["Onda de Impacto Avassaladora Potencializada"] = {
189424,
},
["Descriação"] = {
189426,
189427,
361448,
},
["Marcador de Mina da Guarnição"] = {
189437,
},
["Velas"] = {
189438,
},
["Evocar Esquife do Capitão"] = {
189439,
},
["Tapaguarda"] = {
189441,
},
["Saber Visual Aura"] = {
189442,
},
["Atual"] = {
189443,
189458,
},
["Summon Pet"] = {
189444,
196616,
},
["Gelo Cortante"] = {
189445,
189487,
189510,
211067,
232659,
232660,
232661,
},
["Fonte de Sonhos"] = {
189446,
210743,
210832,
},
["Legião - Gerar do Portal"] = {
189447,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
